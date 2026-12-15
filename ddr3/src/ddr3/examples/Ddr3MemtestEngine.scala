package ddr3

import spinal.core._
import spinal.lib._
import spinal.lib.fsm._

/**
 * Autonomous Lite DDR3 Memtest Engine & UART Reporter.
 * Exercises `DdrBurstPort` at any configured `wordBits` (32, 64, 128, 256...):
 *  - Single-word sanity check at address 0
 *  - Bulk sequential burst write + burst read of `testWords` words
 *  - Formatted status & cycle-count reporting over UART TX (115200 baud)
 */
class Ddr3MemtestEngine(
  val burstConfig: MemBurstConfig = MemBurstConfig(),
  val testWords: Int = 1024,
  val clkFreqHz: Int = 75937500,
  val baudRate: Int = 115200
) extends Component {
  require(testWords >= 1 && testWords < (1 << burstConfig.countBits),
    s"testWords ($testWords) must fit in countBits (${burstConfig.countBits})")

  val io = new Bundle {
    val bus              = master(DdrBurstPort(burstConfig))

    val pll_lock         = in Bool()
    val init_done        = in Bool()
    val write_level_done = in Bool()
    val read_calib_done  = in Bool()
    val wstep            = in Bits(8 bits)
    val rclkpos          = in Bits(2 bits)
    val rclksel          = in Bits(3 bits)
    val best_rot         = in UInt(3 bits)
    val best_score       = in UInt(4 bits)
    val dbg_state        = in Bits(4 bits)
    val dbg_cal          = in Bits(32 bits) default(0)
    val dbg_wsweep       = in Bits(160 bits) default(0)

    val uart_tx          = out Bool()
    val test_busy        = out Bool()
    val test_pass        = out Bool()
    val test_error       = out Bool()
    val heartbeat        = out Bool()
  }

  // --- 1. UART TX & Character Streaming ---
  val uart = new UartTx(clkFreqHz, baudRate)
  io.uart_tx := uart.io.txd

  val txStream = Stream(Bits(8 bits))
  uart.io.write << txStream

  val hexAsciiRom = Vec("0123456789ABCDEF".map(c => B(c.toInt, 8 bits)))
  def nibbleToAscii(n: Bits): Bits = hexAsciiRom(n.resize(4).asUInt)

  val nextPrintValid = Bool()
  val nextPrintChar  = Bits(8 bits)
  val nextUseNib     = Bool()
  val nextPrintNib   = Bits(4 bits)
  nextPrintValid := False
  nextPrintChar  := 0
  nextUseNib     := False
  nextPrintNib   := 0

  val stageValid  = RegNext(nextPrintValid) init(False)
  val stageChar   = RegNext(nextPrintChar) init(0)
  val stageUseNib = RegNext(nextUseNib) init(False)
  val stageNib    = RegNext(nextPrintNib) init(0)

  val printValid = RegInit(False)
  val printChar  = Reg(Bits(8 bits)) init(0)

  txStream.valid   := printValid
  txStream.payload := printChar

  when(txStream.fire) { printValid := False }
  when(stageValid) {
    printChar  := stageUseNib ? nibbleToAscii(stageNib) | stageChar
    printValid := True
  }
  val canPrint = !printValid && !stageValid

  // --- 2. Test Control Registers ---
  val passCount   = Reg(UInt(16 bits)) init(0)
  val errorReg    = RegInit(False)
  val passReg     = RegInit(False)
  val errAddr     = Reg(UInt(32 bits)) init(0)
  val errExpected = Reg(Bits(64 bits)) init(0)
  val errActual   = Reg(Bits(64 bits)) init(0)
  val errActual1  = Reg(Bits(64 bits)) init(0)

  io.test_error := errorReg
  io.test_pass  := passReg

  val hbCounter = Reg(UInt(25 bits)) init(0)
  val hbReg     = RegInit(False)
  hbCounter := hbCounter + 1
  when(hbCounter === 0) { hbReg := !hbReg }
  io.heartbeat := hbReg

  // Bus defaults
  io.bus.cmd.valid         := False
  io.bus.cmd.payload.write := False
  io.bus.cmd.payload.addr  := 0
  io.bus.cmd.payload.count := 0
  io.bus.wdata.valid       := False
  io.bus.wdata.payload     := 0
  io.bus.rdata.ready       := False

  val wordIdx    = Reg(UInt(log2Up(testWords + 1) bits)) init(0)
  val wrCycleCnt = Reg(UInt(32 bits)) init(0)
  val rdCycleCnt = Reg(UInt(32 bits)) init(0)

  def wordPattern(idx: UInt): Bits = {
    val lo64    = (idx.resize(32).asBits ^ B"32'h5AA55AA5") ## (idx.resize(32) + 1).asBits
    val hi64    = (idx.resize(32).asBits ^ B"32'h12345678") ## (idx.resize(32) + 2).asBits
    val base128 = hi64 ## lo64
    if (burstConfig.wordBits <= 128) {
      base128(burstConfig.wordBits - 1 downto 0)
    } else {
      val reps = burstConfig.wordBits / 128
      Vec.tabulate(reps)(r => base128 ^ B(r * 0x11111111, 128 bits)).asBits
    }
  }

  val singlePatBig = BigInt("FEDCBA98765432100123456789ABCDEF", 16)
  val singlePat = {
    val mask = (BigInt(1) << burstConfig.wordBits) - 1
    val rep  = (singlePatBig << 128) | singlePatBig
    B(rep & mask, burstConfig.wordBits bits)
  }

  // --- 3. Main Memtest FSM ---
  val passPrefix = Vec(
    B(0x5B, 8 bits), B(0x50, 8 bits), B(0x41, 8 bits), B(0x53, 8 bits),
    B(0x53, 8 bits), B(0x5D, 8 bits), B(0x20, 8 bits)
  ) // "[PASS] "
  val failPrefix = Vec(
    B(0x5B, 8 bits), B(0x46, 8 bits), B(0x41, 8 bits), B(0x49, 8 bits),
    B(0x4C, 8 bits), B(0x5D, 8 bits), B(0x20, 8 bits), B(0x41, 8 bits),
    B(0x3D, 8 bits)
  ) // "[FAIL] A="

  val fsm = new StateMachine {
    val sBootBanner     : State = new State
    val sWaitCalib      : State = new State
    val sPrintCalib     : State = new State
    val sPrintBanner    : State = new State
    val sPrintSweep     : State = new State
    val sSingleWriteCmd : State = new State
    val sSingleWriteDat : State = new State
    val sSingleReadCmd  : State = new State
    val sSingleReadDat  : State = new State
    val sBulkWriteCmd   : State = new State
    val sBulkWriteDat   : State = new State
    val sBulkReadCmd    : State = new State
    val sBulkReadDat    : State = new State
    val sReportPass     : State = new State
    val sReportFail     : State = new State
    val sLoopDelay      : State = new State

    setEntry(sBootBanner)
    io.test_busy := !isActive(sBootBanner) && !isActive(sWaitCalib) && !isActive(sLoopDelay)

    val msgIndex     = Reg(UInt(7 bits)) init(0)
    val delayCounter = Reg(UInt(28 bits)) init(0)

    sBootBanner.whenIsActive {
      when(canPrint) {
        switch(msgIndex) {
          is(0)  { nextPrintChar := 0x0D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(1)  { nextPrintChar := 0x0A; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(2)  { nextPrintChar := 0x5B; nextPrintValid := True; msgIndex := msgIndex + 1 } // [
          is(3)  { nextPrintChar := 0x42; nextPrintValid := True; msgIndex := msgIndex + 1 } // B
          is(4)  { nextPrintChar := 0x4F; nextPrintValid := True; msgIndex := msgIndex + 1 } // O
          is(5)  { nextPrintChar := 0x4F; nextPrintValid := True; msgIndex := msgIndex + 1 } // O
          is(6)  { nextPrintChar := 0x54; nextPrintValid := True; msgIndex := msgIndex + 1 } // T
          is(7)  { nextPrintChar := 0x5D; nextPrintValid := True; msgIndex := msgIndex + 1 } // ]
          is(8)  { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(9)  { nextPrintChar := 0x44; nextPrintValid := True; msgIndex := msgIndex + 1 } // D
          is(10) { nextPrintChar := 0x44; nextPrintValid := True; msgIndex := msgIndex + 1 } // D
          is(11) { nextPrintChar := 0x52; nextPrintValid := True; msgIndex := msgIndex + 1 } // R
          is(12) { nextPrintChar := 0x33; nextPrintValid := True; msgIndex := msgIndex + 1 } // 3
          is(13) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(14) { nextPrintChar := 0x4C; nextPrintValid := True; msgIndex := msgIndex + 1 } // L
          is(15) { nextPrintChar := 0x69; nextPrintValid := True; msgIndex := msgIndex + 1 } // i
          is(16) { nextPrintChar := 0x74; nextPrintValid := True; msgIndex := msgIndex + 1 } // t
          is(17) { nextPrintChar := 0x65; nextPrintValid := True; msgIndex := msgIndex + 1 } // e
          is(18) { nextPrintChar := 0x0D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(19) { nextPrintChar := 0x0A; nextPrintValid := True; msgIndex := msgIndex + 1 }
          default {
            msgIndex := 0
            delayCounter := 0
            goto(sWaitCalib)
          }
        }
      }
    }

    sWaitCalib.whenIsActive {
      when(io.pll_lock && io.init_done && io.write_level_done && io.read_calib_done) {
        msgIndex := 0
        goto(sPrintBanner)
      } otherwise {
        delayCounter := delayCounter + 1
        when(delayCounter === (clkFreqHz / 2)) {
          delayCounter := 0
          msgIndex := 0
          goto(sPrintCalib)
        }
      }
    }

    sPrintCalib.whenIsActive {
      when(canPrint) {
        switch(msgIndex) {
          is(0)  { nextPrintChar := 0x5B; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(1)  { nextPrintChar := 0x43; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(2)  { nextPrintChar := 0x41; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(3)  { nextPrintChar := 0x4C; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(4)  { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(5)  { nextPrintChar := 0x73; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(6)  { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(7)  { nextPrintChar := nibbleToAscii(io.dbg_state); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(8)  { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(9)  { nextPrintChar := 0x57; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(10) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(11) { nextPrintChar := nibbleToAscii(io.wstep(7 downto 4)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(12) { nextPrintChar := nibbleToAscii(io.wstep(3 downto 0)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(13) { nextPrintChar := 0x0D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(14) { nextPrintChar := 0x0A; nextPrintValid := True; msgIndex := msgIndex + 1 }
          default {
            msgIndex := 0
            goto(sWaitCalib)
          }
        }
      }
    }

    sPrintBanner.whenIsActive {
      when(canPrint) {
        switch(msgIndex) {
          is(0)  { nextPrintChar := 0x0D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(1)  { nextPrintChar := 0x0A; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(2)  { nextPrintChar := 0x5B; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(3)  { nextPrintChar := 0x44; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(4)  { nextPrintChar := 0x44; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(5)  { nextPrintChar := 0x52; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(6)  { nextPrintChar := 0x33; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(7)  { nextPrintChar := 0x2D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(8)  { nextPrintChar := 0x4F; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(9)  { nextPrintChar := 0x4B; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(10) { nextPrintChar := 0x5D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(11) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(12) { nextPrintChar := 0x57; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(13) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(14) { nextPrintChar := nibbleToAscii(io.wstep(7 downto 4)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(15) { nextPrintChar := nibbleToAscii(io.wstep(3 downto 0)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(16) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(17) { nextPrintChar := 0x50; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(18) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(19) { nextPrintChar := nibbleToAscii(io.rclkpos.asBits.resized); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(20) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(21) { nextPrintChar := 0x53; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(22) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(23) { nextPrintChar := nibbleToAscii(io.rclksel.asBits.resized); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(24) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(25) { nextPrintChar := 0x52; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(26) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(27) { nextPrintChar := nibbleToAscii(io.best_rot.asBits.resized); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(28) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(29) { nextPrintChar := 0x43; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(30) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(31) { nextPrintChar := nibbleToAscii(io.best_score.asBits.resized); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(32) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(33) { nextPrintChar := 0x44; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(34) { nextPrintChar := 0x3D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(35) { nextPrintChar := nibbleToAscii(io.dbg_cal(31 downto 28)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(36) { nextPrintChar := nibbleToAscii(io.dbg_cal(27 downto 24)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(37) { nextPrintChar := nibbleToAscii(io.dbg_cal(23 downto 20)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(38) { nextPrintChar := nibbleToAscii(io.dbg_cal(19 downto 16)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(39) { nextPrintChar := nibbleToAscii(io.dbg_cal(15 downto 12)); nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(40) { nextPrintChar := nibbleToAscii(io.dbg_cal(11 downto 8));  nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(41) { nextPrintChar := nibbleToAscii(io.dbg_cal(7 downto 4));   nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(42) { nextPrintChar := nibbleToAscii(io.dbg_cal(3 downto 0));   nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(43) { nextPrintChar := 0x0D; nextPrintValid := True; msgIndex := msgIndex + 1 }
          is(44) { nextPrintChar := 0x0A; nextPrintValid := True; msgIndex := msgIndex + 1 }
          default {
            msgIndex := 0
            goto(sPrintSweep)
          }
        }
      }
    }

    val wsweepNibbles = Vec(Bits(4 bits), 40)
    for (i <- 0 until 40) {
      wsweepNibbles(i) := io.dbg_wsweep(i * 4 + 3 downto i * 4)
    }

    sPrintSweep.whenIsActive {
      when(canPrint) {
        when(msgIndex < 9) {
          switch(msgIndex) {
            is(0) { nextPrintChar := 0x5B; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(1) { nextPrintChar := 0x57; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(2) { nextPrintChar := 0x30; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(3) { nextPrintChar := 0x30; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(4) { nextPrintChar := 0x2D; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(5) { nextPrintChar := 0x33; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(6) { nextPrintChar := 0x39; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(7) { nextPrintChar := 0x5D; nextPrintValid := True; msgIndex := msgIndex + 1 }
            is(8) { nextPrintChar := 0x20; nextPrintValid := True; msgIndex := msgIndex + 1 }
          }
        } elsewhen(msgIndex < 49) {
          nextPrintChar := nibbleToAscii(wsweepNibbles((msgIndex - 9).resize(6)))
          nextPrintValid := True
          msgIndex := msgIndex + 1
        } elsewhen(msgIndex === 49) {
          nextPrintChar := 0x0D; nextPrintValid := True; msgIndex := msgIndex + 1
        } elsewhen(msgIndex === 50) {
          nextPrintChar := 0x0A; nextPrintValid := True; msgIndex := msgIndex + 1
        } otherwise {
          msgIndex := 0
          goto(sSingleWriteCmd)
        }
      }
    }

    // --- Phase 1: Single word sanity check at addr 0 ---
    sSingleWriteCmd.whenIsActive {
      io.bus.cmd.valid         := True
      io.bus.cmd.payload.write := True
      io.bus.cmd.payload.addr  := 0
      io.bus.cmd.payload.count := 1
      when(io.bus.cmd.ready) {
        goto(sSingleWriteDat)
      }
    }

    sSingleWriteDat.whenIsActive {
      io.bus.wdata.valid   := True
      io.bus.wdata.payload := singlePat
      when(io.bus.wdata.ready) {
        goto(sSingleReadCmd)
      }
    }

    sSingleReadCmd.whenIsActive {
      io.bus.cmd.valid         := True
      io.bus.cmd.payload.write := False
      io.bus.cmd.payload.addr  := 0
      io.bus.cmd.payload.count := 1
      when(io.bus.cmd.ready) {
        goto(sSingleReadDat)
      }
    }

    sSingleReadDat.whenIsActive {
      io.bus.rdata.ready := True
      when(io.bus.rdata.valid) {
        when(io.bus.rdata.payload =/= singlePat) {
          errorReg    := True
          errAddr     := 0
          errExpected := singlePat.resized
          errActual   := io.bus.rdata.payload.resized
          if (burstConfig.wordBits >= 128) {
            errActual1 := io.bus.rdata.payload(127 downto 64)
          }
          msgIndex := 0
          goto(sReportFail)
        } otherwise {
          wordIdx    := 0
          wrCycleCnt := 0
          rdCycleCnt := 0
          goto(sBulkWriteCmd)
        }
      }
    }

    // --- Phase 2: Bulk sequential write & read of testWords ---
    sBulkWriteCmd.whenIsActive {
      wrCycleCnt               := wrCycleCnt + 1
      io.bus.cmd.valid         := True
      io.bus.cmd.payload.write := True
      io.bus.cmd.payload.addr  := 0
      io.bus.cmd.payload.count := testWords
      when(io.bus.cmd.ready) {
        wordIdx := 0
        goto(sBulkWriteDat)
      }
    }

    sBulkWriteDat.whenIsActive {
      wrCycleCnt           := wrCycleCnt + 1
      io.bus.wdata.valid   := True
      io.bus.wdata.payload := wordPattern(wordIdx)
      when(io.bus.wdata.ready) {
        when(wordIdx === (testWords - 1)) {
          goto(sBulkReadCmd)
        } otherwise {
          wordIdx := wordIdx + 1
        }
      }
    }

    sBulkReadCmd.whenIsActive {
      rdCycleCnt               := rdCycleCnt + 1
      io.bus.cmd.valid         := True
      io.bus.cmd.payload.write := False
      io.bus.cmd.payload.addr  := 0
      io.bus.cmd.payload.count := testWords
      when(io.bus.cmd.ready) {
        wordIdx := 0
        goto(sBulkReadDat)
      }
    }

    sBulkReadDat.whenIsActive {
      rdCycleCnt         := rdCycleCnt + 1
      io.bus.rdata.ready := True
      when(io.bus.rdata.valid) {
        val exp = wordPattern(wordIdx)
        when(io.bus.rdata.payload =/= exp) {
          errorReg    := True
          errAddr     := wordIdx.resized
          errExpected := exp.resized
          errActual   := io.bus.rdata.payload.resized
          if (burstConfig.wordBits >= 128) {
            errActual1 := io.bus.rdata.payload(127 downto 64)
          }
          msgIndex := 0
          goto(sReportFail)
        } otherwise {
          when(wordIdx === (testWords - 1)) {
            msgIndex := 0
            goto(sReportPass)
          } otherwise {
            wordIdx := wordIdx + 1
          }
        }
      }
    }

    // --- Reporting ---
    sReportPass.whenIsActive {
      passReg := True
      val passLits = Vec(
        passPrefix ++
        Seq.fill(4)(B(0, 8 bits)) ++
        Seq(B(0x20, 8 bits), B(0x57, 8 bits), B(0x3D, 8 bits)) ++
        Seq.fill(8)(B(0, 8 bits)) ++
        Seq(B(0x20, 8 bits), B(0x52, 8 bits), B(0x3D, 8 bits)) ++
        Seq.fill(8)(B(0, 8 bits)) ++
        Seq(B(0x0D, 8 bits), B(0x0A, 8 bits))
      )
      val passNibs = Vec(
        Seq.fill(7)(B(0, 4 bits)) ++
        (0 until 4).map(i => passCount((3 - i) * 4 + 3 downto (3 - i) * 4).asBits) ++
        Seq.fill(3)(B(0, 4 bits)) ++
        (0 until 8).map(i => wrCycleCnt((7 - i) * 4 + 3 downto (7 - i) * 4).asBits) ++
        Seq.fill(3)(B(0, 4 bits)) ++
        (0 until 8).map(i => rdCycleCnt((7 - i) * 4 + 3 downto (7 - i) * 4).asBits) ++
        Seq.fill(2)(B(0, 4 bits))
      )
      val passIsNib = Vec(
        (0 until 35).map(i => Bool((i >= 7 && i < 11) || (i >= 14 && i < 22) || (i >= 25 && i < 33)))
      )
      val idx = msgIndex.resize(6)
      when(canPrint) {
        when(msgIndex < 35) {
          nextPrintChar  := passLits(idx)
          nextPrintNib   := passNibs(idx)
          nextUseNib     := passIsNib(idx)
          nextPrintValid := True
          msgIndex       := msgIndex + 1
        } otherwise {
          passCount    := passCount + 1
          delayCounter := 0
          goto(sLoopDelay)
        }
      }
    }

    sReportFail.whenIsActive {
      val failLits = Vec(
        failPrefix ++
        Seq.fill(8)(B(0, 8 bits)) ++
        Seq(B(0x20, 8 bits), B(0x45, 8 bits), B(0x3D, 8 bits)) ++
        Seq.fill(16)(B(0, 8 bits)) ++
        Seq(B(0x20, 8 bits), B(0x47, 8 bits), B(0x3D, 8 bits)) ++
        Seq.fill(16)(B(0, 8 bits)) ++
        Seq(B(0x20, 8 bits), B(0x48, 8 bits), B(0x3D, 8 bits)) ++
        Seq.fill(16)(B(0, 8 bits)) ++
        Seq(B(0x0D, 8 bits), B(0x0A, 8 bits))
      )
      val failNibs = Vec(
        Seq.fill(9)(B(0, 4 bits)) ++
        (0 until 8).map(i => errAddr((7 - i) * 4 + 3 downto (7 - i) * 4).asBits) ++
        Seq.fill(3)(B(0, 4 bits)) ++
        (0 until 16).map(i => errExpected((15 - i) * 4 + 3 downto (15 - i) * 4)) ++
        Seq.fill(3)(B(0, 4 bits)) ++
        (0 until 16).map(i => errActual((15 - i) * 4 + 3 downto (15 - i) * 4)) ++
        Seq.fill(3)(B(0, 4 bits)) ++
        (0 until 16).map(i => errActual1((15 - i) * 4 + 3 downto (15 - i) * 4)) ++
        Seq.fill(2)(B(0, 4 bits))
      )
      val failIsNib = Vec(
        (0 until 76).map(i => Bool(
          (i >= 9 && i < 17) || (i >= 20 && i < 36) || (i >= 39 && i < 55) || (i >= 58 && i < 74)
        ))
      )
      val idx = msgIndex.resize(7)
      when(canPrint) {
        when(msgIndex < 76) {
          nextPrintChar  := failLits(idx)
          nextPrintNib   := failNibs(idx)
          nextUseNib     := failIsNib(idx)
          nextPrintValid := True
          msgIndex       := msgIndex + 1
        }
      }
    }

    sLoopDelay.whenIsActive {
      delayCounter := delayCounter + 1
      when(delayCounter === (clkFreqHz / 100)) {
        wrCycleCnt := 0
        rdCycleCnt := 0
        goto(sBulkWriteCmd)
      }
    }
  }
}
