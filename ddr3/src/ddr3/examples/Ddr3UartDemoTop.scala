package ddr3

import spinal.core._
import spinal.lib._

/**
 * Simple UART-to-DdrBurstPort bridge (64-bit or 128-bit user bus @ 115200 baud by default).
 *
 * Binary protocol (little-endian), compatible with demo/demo_ddr3.py:
 *   - 'P' (0x50): Ping -> replies '!' (0x21) if init_done else '?' (0x3F)
 *   - 'I' (0x49): Info -> replies wordBytes (8 for 64-bit, 16 for 128-bit)
 *   - 'W' (0x57) + addr[31:0] + len_m1[7:0] + (len_m1+1)*wordBytes bytes -> burst write -> replies 'K'
 *   - 'R' (0x52) + addr[31:0] + len_m1[7:0] -> burst read -> replies (len_m1+1)*wordBytes bytes
 *   - 'B' (0x42) + bursts_m1[7:0] -> on-chip (bursts_m1+1)*2 KiB write+read benchmark
 *   - 'M' (0x4D) + bursts_m1[7:0] + beats_m1[7:0] + flags[7:0] -> configurable workload benchmark
 *       replies 9 bytes: status ('K' or 'E') + wrCycles[31:0] + rdCycles[31:0]
 */
class Ddr3UartBridge(
  val burstConfig: MemBurstConfig = Ddr3Lite.defaultBurstConfig(wordBits = 64),
  clkFreqHz: Int = 75937500,
  baudRate: Int = 115200
) extends Component {
  require(
    burstConfig.wordBits == 64 || burstConfig.wordBits == 128,
    s"Ddr3UartBridge supports 64-bit or 128-bit user words, got ${burstConfig.wordBits}"
  )
  val wordBytes = burstConfig.wordBits / 8
  val wordShift = log2Up(wordBytes)

  val io = new Bundle {
    val init_done = in Bool()
    val bus       = master(DdrBurstPort(burstConfig))
    val uart_rxp  = in Bool()
    val uart_txp  = out Bool()
    val busy      = out Bool()
    val cmd_count = out UInt(4 bits)
  }

  val rx = new UartRx(clkFreqHz, baudRate)
  val tx = new UartTx(clkFreqHz, baudRate)
  rx.io.rxd   := io.uart_rxp
  io.uart_txp := tx.io.txd

  object S extends SpinalEnum {
    val IDLE, SEND_PING, RX_HDR,
        WR_CMD, WR_RX_WORD, WR_SEND_WORD, WR_ACK,
        RD_CMD, RD_WAIT_R, RD_TX_WORD,
        B_RX_LEN, M_RX_HDR,
        B_WR_CMD, B_WR_W, B_RD_CMD, B_RD_R, B_TX_RES = newElement()
  }

  val state      = RegInit(S.IDLE)
  val isWrite    = RegInit(False)
  val wordAddr   = Reg(UInt(burstConfig.addrBits bits)) init(0)
  val lenM1      = Reg(UInt(8 bits)) init(0)
  val hdrIdx     = Reg(UInt(3 bits)) init(0)
  val beatCnt    = Reg(UInt(8 bits)) init(0)
  val byteIdx    = Reg(UInt(4 bits)) init(0)
  val wordBuf    = Reg(Bits(burstConfig.wordBits bits)) init(0)
  val txByte     = Reg(Bits(8 bits)) init(0)
  val cmdCnt     = Reg(UInt(4 bits)) init(0)

  val bBurstsM1  = Reg(UInt(8 bits)) init(0)
  val bBeatsM1   = Reg(UInt(8 bits)) init(255)
  val bMixed     = RegInit(False)
  val bRowStride = RegInit(False)
  val bHdrIdx    = Reg(UInt(2 bits)) init(0)
  val bBurstIdx  = Reg(UInt(8 bits)) init(0)
  val bWrCycles  = Reg(UInt(32 bits)) init(0)
  val bRdCycles  = Reg(UInt(32 bits)) init(0)
  val bErr       = RegInit(False)

  // +2048 bytes = +256 (64-bit) or +128 (128-bit) words
  val bStrideWords = bRowStride ? U(2048 / wordBytes, burstConfig.addrBits bits) | (bBeatsM1.resize(burstConfig.addrBits) + 1)

  private def mkBenchWord64(burst: UInt, beat: UInt): Bits =
    B"16'hA55A" ## burst.asBits ## beat.asBits ##
      B"16'hCAFE" ## (burst ^ beat).asBits ## (~beat).asBits

  private def mkBenchWord(burst: UInt, beat: UInt): Bits =
    if (burstConfig.wordBits == 128) mkBenchWord64(burst, beat) ## mkBenchWord64(burst ^ U(0x5A, 8 bits), ~beat)
    else mkBenchWord64(burst, beat)

  val benchWord = mkBenchWord(bBurstIdx, beatCnt)

  when(state === S.B_WR_CMD || state === S.B_WR_W) {
    bWrCycles := bWrCycles + 1
  }
  when(state === S.B_RD_CMD || state === S.B_RD_R) {
    bRdCycles := bRdCycles + 1
  }

  io.busy      := (state =/= S.IDLE)
  io.cmd_count := cmdCnt

  val inBenchWr = (state === S.B_WR_CMD || state === S.B_WR_W)
  val inBenchRd = (state === S.B_RD_CMD || state === S.B_RD_R)

  io.bus.cmd.valid         := (state === S.WR_CMD || state === S.RD_CMD || state === S.B_WR_CMD || state === S.B_RD_CMD)
  io.bus.cmd.payload.write := (state === S.WR_CMD || state === S.B_WR_CMD)
  io.bus.cmd.payload.addr  := wordAddr
  io.bus.cmd.payload.count := ((inBenchWr || inBenchRd) ? bBeatsM1 | lenM1).resize(burstConfig.countBits) + 1

  io.bus.wdata.valid   := (state === S.WR_SEND_WORD || state === S.B_WR_W)
  io.bus.wdata.payload := (state === S.B_WR_W) ? benchWord | wordBuf

  io.bus.rdata.ready   := (state === S.RD_WAIT_R || state === S.B_RD_R)

  tx.io.write.valid   := False
  tx.io.write.payload := txByte

  val rxByte      = rx.io.read.payload
  val wordByteVec = wordBuf.subdivideIn(8 bits)
  val benchResBytes = Vec(
    bErr ? B(0x45, 8 bits) | B(0x4B, 8 bits),
    bWrCycles(7 downto 0).asBits,  bWrCycles(15 downto 8).asBits,
    bWrCycles(23 downto 16).asBits, bWrCycles(31 downto 24).asBits,
    bRdCycles(7 downto 0).asBits,  bRdCycles(15 downto 8).asBits,
    bRdCycles(23 downto 16).asBits, bRdCycles(31 downto 24).asBits
  )

  val rawByteAddr = Reg(UInt(32 bits)) init(0)
  val benchBaseWordAddr = U(0x00200000L >> wordShift, burstConfig.addrBits bits)

  switch(state) {
    is(S.IDLE) {
      when(rx.io.read.valid) {
        when(rxByte === 0x50) { // 'P'
          txByte := io.init_done ? B(0x21, 8 bits) | B(0x3F, 8 bits)
          state  := S.SEND_PING
        } elsewhen(rxByte === 0x49) { // 'I'
          txByte := B(wordBytes, 8 bits)
          state  := S.SEND_PING
        } elsewhen(rxByte === 0x57 || rxByte === 0x52) { // 'W' or 'R'
          isWrite := (rxByte === 0x57)
          hdrIdx  := 0
          cmdCnt  := cmdCnt + 1
          state   := S.RX_HDR
        } elsewhen(rxByte === 0x42) { // 'B'
          cmdCnt := cmdCnt + 1
          state  := S.B_RX_LEN
        } elsewhen(rxByte === 0x4D) { // 'M'
          cmdCnt  := cmdCnt + 1
          bHdrIdx := 0
          state   := S.M_RX_HDR
        }
      }
    }

    is(S.SEND_PING) {
      tx.io.write.valid := True
      when(tx.io.write.fire) { state := S.IDLE }
    }

    is(S.RX_HDR) {
      when(rx.io.read.valid) {
        switch(hdrIdx) {
          is(0) { rawByteAddr(7 downto 0)   := rxByte.asUInt }
          is(1) { rawByteAddr(15 downto 8)  := rxByte.asUInt }
          is(2) { rawByteAddr(23 downto 16) := rxByte.asUInt }
          is(3) { rawByteAddr(31 downto 24) := rxByte.asUInt }
          is(4) {
            lenM1    := rxByte.asUInt
            wordAddr := (rawByteAddr >> wordShift).resized
            beatCnt  := 0
            byteIdx  := 0
            state    := isWrite ? S.WR_CMD | S.RD_CMD
          }
        }
        hdrIdx := hdrIdx + 1
      }
    }

    is(S.WR_CMD) {
      when(io.bus.cmd.ready) { state := S.WR_RX_WORD }
    }

    is(S.WR_RX_WORD) {
      when(rx.io.read.valid) {
        for (i <- 0 until wordBytes) {
          when(byteIdx === i) { wordBuf(i * 8 + 7 downto i * 8) := rxByte }
        }
        when(byteIdx === (wordBytes - 1)) {
          state := S.WR_SEND_WORD
        } otherwise {
          byteIdx := byteIdx + 1
        }
      }
    }

    is(S.WR_SEND_WORD) {
      when(io.bus.wdata.ready) {
        when(beatCnt === lenM1) {
          txByte := B(0x4B, 8 bits) // 'K'
          state  := S.WR_ACK
        } otherwise {
          beatCnt := beatCnt + 1
          byteIdx := 0
          state   := S.WR_RX_WORD
        }
      }
    }

    is(S.WR_ACK) {
      tx.io.write.valid := True
      when(tx.io.write.fire) { state := S.IDLE }
    }

    is(S.RD_CMD) {
      when(io.bus.cmd.ready) { state := S.RD_WAIT_R }
    }

    is(S.RD_WAIT_R) {
      when(io.bus.rdata.valid) {
        wordBuf := io.bus.rdata.payload
        byteIdx := 0
        state   := S.RD_TX_WORD
      }
    }

    is(S.RD_TX_WORD) {
      tx.io.write.valid   := True
      tx.io.write.payload := wordByteVec(byteIdx(wordShift - 1 downto 0))
      when(tx.io.write.fire) {
        when(byteIdx === (wordBytes - 1)) {
          when(beatCnt === lenM1) {
            state := S.IDLE
          } otherwise {
            beatCnt := beatCnt + 1
            state   := S.RD_WAIT_R
          }
        } otherwise {
          byteIdx := byteIdx + 1
        }
      }
    }

    // --- On-chip Stream-Burst Benchmark ('B' and 'M') ---
    is(S.B_RX_LEN) {
      when(rx.io.read.valid) {
        bBurstsM1  := rxByte.asUInt
        bBeatsM1   := U((2048 / wordBytes) - 1, 8 bits)
        bMixed     := False
        bRowStride := False
        bBurstIdx  := 0
        beatCnt    := 0
        bWrCycles  := 0
        bRdCycles  := 0
        bErr       := False
        wordAddr   := benchBaseWordAddr
        state      := S.B_WR_CMD
      }
    }

    is(S.M_RX_HDR) {
      when(rx.io.read.valid) {
        switch(bHdrIdx) {
          is(0) { bBurstsM1 := rxByte.asUInt }
          is(1) { bBeatsM1  := rxByte.asUInt }
          is(2) {
            bMixed     := rxByte(0)
            bRowStride := rxByte(1)
            bBurstIdx  := 0
            beatCnt    := 0
            bWrCycles  := 0
            bRdCycles  := 0
            bErr       := False
            wordAddr   := benchBaseWordAddr
            state      := S.B_WR_CMD
          }
        }
        bHdrIdx := bHdrIdx + 1
      }
    }

    is(S.B_WR_CMD) {
      when(io.bus.cmd.ready) {
        beatCnt := 0
        state   := S.B_WR_W
      }
    }

    is(S.B_WR_W) {
      when(io.bus.wdata.ready) {
        when(beatCnt === bBeatsM1) {
          when(bMixed) {
            state := S.B_RD_CMD
          } elsewhen(bBurstIdx === bBurstsM1) {
            bBurstIdx := 0
            wordAddr  := benchBaseWordAddr
            state     := S.B_RD_CMD
          } otherwise {
            bBurstIdx := bBurstIdx + 1
            wordAddr  := wordAddr + bStrideWords
            state     := S.B_WR_CMD
          }
        } otherwise {
          beatCnt := beatCnt + 1
        }
      }
    }

    is(S.B_RD_CMD) {
      when(io.bus.cmd.ready) {
        beatCnt := 0
        state   := S.B_RD_R
      }
    }

    is(S.B_RD_R) {
      when(io.bus.rdata.valid) {
        when(io.bus.rdata.payload =/= benchWord) {
          bErr := True
        }
        when(beatCnt === bBeatsM1) {
          when(bBurstIdx === bBurstsM1) {
            byteIdx := 0
            state   := S.B_TX_RES
          } otherwise {
            bBurstIdx := bBurstIdx + 1
            wordAddr  := wordAddr + bStrideWords
            state     := bMixed ? S.B_WR_CMD | S.B_RD_CMD
          }
        } otherwise {
          beatCnt := beatCnt + 1
        }
      }
    }

    is(S.B_TX_RES) {
      tx.io.write.valid   := True
      tx.io.write.payload := benchResBytes(byteIdx)
      when(tx.io.write.fire) {
        when(byteIdx === 8) {
          state := S.IDLE
        } otherwise {
          byteIdx := byteIdx + 1
        }
      }
    }
  }
}

/**
 * Plug-and-play UART <-> DDR3 round-trip demo top for Tang Primer 20K.
 * Instantiates TangPrimer20kDdr3 (128-bit native DdrBurstPort by default) + Ddr3UartBridge.
 */
class Ddr3UartDemoTop(
  val burstConfig: MemBurstConfig = Ddr3Lite.defaultBurstConfig(wordBits = 128),
  val ddrConfig: Ddr3Config = Ddr3Config.tangPrimer20k()
) extends Component {
  noIoPrefix()

  val io = new Bundle {
    val sys_clk    = in Bool()
    val sys_resetn = in Bool()

    val led        = out Bits(8 bits)
    val led2       = out Bits(8 bits)

    val uart_txp   = out Bool()
    val uart_rxp   = in Bool()

    val DDR3_DQ     = inout(Analog(Bits(16 bits)))
    val DDR3_DQS    = inout(Analog(Bits(2 bits)))
    val DDR3_DM     = out Bits(2 bits)
    val DDR3_A      = out Bits(ddrConfig.rowWidth bits)
    val DDR3_BA     = out Bits(ddrConfig.bankWidth bits)
    val DDR3_nRAS   = out Bool()
    val DDR3_nCAS   = out Bool()
    val DDR3_nWE    = out Bool()
    val DDR3_nCS    = out Bool()
    val DDR3_CK     = out Bool()
    val DDR3_CKE    = out Bool()
    val DDR3_nRESET = out Bool()
    val DDR3_ODT    = out Bool()
  }

  val ddr3 = new TangPrimer20kDdr3(burstConfig = burstConfig, config = ddrConfig)
  ddr3.io.sys_clk    := io.sys_clk
  ddr3.io.sys_resetn := io.sys_resetn

  io.DDR3_DQ     <> ddr3.io.pad.DDR3_DQ
  io.DDR3_DQS    <> ddr3.io.pad.DDR3_DQS
  io.DDR3_DM     := ddr3.io.pad.DDR3_DM
  io.DDR3_A      := ddr3.io.pad.DDR3_A
  io.DDR3_BA     := ddr3.io.pad.DDR3_BA
  io.DDR3_nRAS   := ddr3.io.pad.DDR3_nRAS
  io.DDR3_nCAS   := ddr3.io.pad.DDR3_nCAS
  io.DDR3_nWE    := ddr3.io.pad.DDR3_nWE
  io.DDR3_nCS    := ddr3.io.pad.DDR3_nCS
  io.DDR3_CK     := ddr3.io.pad.DDR3_CK
  io.DDR3_CKE    := ddr3.io.pad.DDR3_CKE
  io.DDR3_nRESET := ddr3.io.pad.DDR3_nRESET
  io.DDR3_ODT    := ddr3.io.pad.DDR3_ODT

  val hostArea = new ClockingArea(ddr3.controllerClockDomain) {
    val uartBridge = new Ddr3UartBridge(burstConfig, clkFreqHz = ddrConfig.pclkHz, baudRate = 115200)
    uartBridge.io.init_done := ddr3.io.init_done
    uartBridge.io.bus       <> ddr3.io.bus
    uartBridge.io.uart_rxp  := io.uart_rxp
    io.uart_txp             := uartBridge.io.uart_txp

    io.led(0)          := !ddr3.io.pll_lock
    io.led(1)          := !ddr3.io.status.init_done
    io.led(2)          := !ddr3.io.status.write_level_done
    io.led(3)          := !ddr3.io.status.read_calib_done
    io.led(4)          := !uartBridge.io.busy
    io.led(7 downto 5) := ~uartBridge.io.cmd_count(2 downto 0).asBits
    io.led2            := ~ddr3.io.status.wstep
  }
}
