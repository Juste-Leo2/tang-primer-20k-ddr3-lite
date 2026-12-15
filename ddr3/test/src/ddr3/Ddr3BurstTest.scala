package ddr3

import org.scalatest.funsuite.AnyFunSuite
import spinal.core._
import spinal.core.sim._
import spinal.lib._

class Ddr3BurstSimHarness(val burstConfig: MemBurstConfig, val config: Ddr3Config) extends Component {
  val io = new Bundle {
    val bus       = slave(DdrBurstPort(burstConfig))
    val busy      = out Bool()
    val init_done = out Bool()
  }

  val bridge = new Ddr3BurstBridge(burstConfig, config)
  val core   = new Ddr3ControllerCore(config)

  bridge.io.bus       <> io.bus
  bridge.io.init_done := core.io.init_done
  io.busy             := bridge.io.busy
  core.io.req         <> bridge.io.req
  bridge.io.rsp       <> core.io.rsp
  io.init_done        := core.io.init_done

  // Autonomous PHY Emulation + 128-bit memory loopback
  core.io.phy.dlllock    := True
  core.io.phy.rst_lock_n := True

  val wlTimer = Reg(UInt(4 bits)) init(0)
  when(core.io.phy.dqs_out === 0xAA || core.io.phy.dqs_out === 0x55) {
    wlTimer := 12
  } elsewhen(wlTimer > 0) {
    wlTimer := wlTimer - 1
  }
  core.io.phy.dq_raw := (wlTimer > 0) ? B"16'h0101" | B"16'h0000"
  core.io.phy.rburst := (core.io.phy.dqs_read === 0x0F) ? B"2'b11" | B"2'b00"

  val mem = Mem(Bits(128 bits), 2048)
  val curWord = mem.readAsync(core.io.req.payload.addr(10 downto 0))
  val nextWord = Bits(128 bits)
  for (byteIdx <- 0 until 16) {
    nextWord(byteIdx * 8 + 7 downto byteIdx * 8) :=
      core.io.req.payload.wstrb(byteIdx) ?
        core.io.req.payload.wdata(byteIdx * 8 + 7 downto byteIdx * 8) |
        curWord(byteIdx * 8 + 7 downto byteIdx * 8)
  }
  when(core.io.req.fire && core.io.req.payload.write) {
    mem.write(core.io.req.payload.addr(10 downto 0), nextWord)
  }

  val simRdFifo = new StreamFifo(Bits(128 bits), 64)
  simRdFifo.io.push.valid   := core.io.req.fire && !core.io.req.payload.write
  simRdFifo.io.push.payload := curWord
  simRdFifo.io.pop.ready    := core.io.rsp.valid
  val readData = simRdFifo.io.pop.valid ? simRdFifo.io.pop.payload | B(0, 128 bits)

  for (i <- 0 until 8) {
    core.io.phy.dq_in(i) := readData(i * 16 + 15 downto i * 16)
  }
}

class Ddr3BurstTest extends AnyFunSuite {
  private def runBurstSuite(wordBits: Int): Unit = {
    val burstCfg = Ddr3Lite.defaultBurstConfig(wordBits = wordBits)
    SimConfig.compile(new Ddr3BurstSimHarness(burstCfg, Ddr3Config(isSimulation = true))).doSim { dut =>
      dut.clockDomain.forkStimulus(period = 10)
      dut.io.bus.cmd.valid   #= false
      dut.io.bus.wdata.valid #= false
      dut.io.bus.rdata.ready #= true

      dut.clockDomain.waitSamplingWhere(120000)(dut.io.init_done.toBoolean)
      assert(dut.io.init_done.toBoolean, s"Ddr3Burst ($wordBits b) failed to initialize")

      def sendCmd(write: Boolean, addr: Int, count: Int): Unit = {
        var cyc = 0
        var fired = false
        while (!fired && cyc < 10000) {
          dut.io.bus.cmd.valid #= true
          dut.io.bus.cmd.write #= write
          dut.io.bus.cmd.addr  #= addr
          dut.io.bus.cmd.count #= count
          dut.clockDomain.waitFallingEdge()
          fired = dut.io.bus.cmd.ready.toBoolean
          dut.clockDomain.waitSampling()
          cyc += 1
        }
        dut.io.bus.cmd.valid #= false
        assert(fired, s"Timeout waiting for cmd.ready ($wordBits b)")
      }

      def writeWords(addr: Int, words: Seq[BigInt], stallEach: Boolean = false): Unit = {
        sendCmd(write = true, addr, words.length)
        var sent = 0
        var cyc  = 0
        while (sent < words.length && cyc < 20000) {
          val canDrive = !stallEach || ((cyc & 1) == 0)
          dut.io.bus.wdata.valid   #= canDrive
          dut.io.bus.wdata.payload #= words(sent)
          dut.clockDomain.waitFallingEdge()
          val fired = canDrive && dut.io.bus.wdata.ready.toBoolean
          dut.clockDomain.waitSampling()
          if (fired) sent += 1
          cyc += 1
        }
        dut.io.bus.wdata.valid #= false
        assert(sent == words.length, s"Timeout writing word $sent/${words.length} ($wordBits b)")
      }

      def readWords(addr: Int, count: Int, slowSink: Boolean = false): Seq[BigInt] = {
        dut.io.bus.rdata.ready #= false
        sendCmd(write = false, addr, count)

        val out = scala.collection.mutable.ArrayBuffer[BigInt]()
        var cyc = 0
        while (out.length < count && cyc < 20000) {
          val sinkReady = !slowSink || ((cyc % 3) == 0)
          dut.io.bus.rdata.ready #= sinkReady
          dut.clockDomain.waitFallingEdge()
          val fired = dut.io.bus.rdata.valid.toBoolean && sinkReady
          val v     = if (fired) dut.io.bus.rdata.payload.toBigInt else BigInt(0)
          dut.clockDomain.waitSampling()
          if (fired) out += v
          cyc += 1
        }
        dut.io.bus.rdata.ready #= true
        assert(out.length == count, s"Timeout reading $count words ($wordBits b): got ${out.length}")
        out.toSeq
      }

      val mask = (BigInt(1) << wordBits) - 1
      def mkWord(k: Int): BigInt = {
        val base = BigInt(0xA55A0000L + k) | (BigInt(0xCAFE0000L ^ k) << 32) |
          (BigInt(0x13579BDFL + k) << 64) | (BigInt(0x2468ACE0L + k) << 96) |
          (BigInt(0xFEEDFACEL + k) << 128) | (BigInt(0xDEADBEEFL + k) << 192)
        base & mask
      }

      // 1. Sequential 48-word burst (exceeds single 32-block controller stream window)
      val w48 = (0 until 48).map(mkWord)
      writeWords(0, w48)
      val r48 = readWords(0, 48)
      assert(r48 == w48, s"48-word burst mismatch at ${wordBits}b")

      // 2. Unaligned / odd-count burst + partial overwrite (sub-block strobe test on 64b)
      val w5 = (100 until 105).map(mkWord)
      writeWords(3, w5, stallEach = true)
      val r5 = readWords(3, 5, slowSink = true)
      assert(r5 == w5, s"Unaligned/backpressured 5-word burst mismatch at ${wordBits}b")

      // Verify untouched neighbor word at addr 2 (same 128b block when wordBits=64)
      val r2 = readWords(2, 1)
      assert(r2.head == w48(2), s"Sub-block write clobbered neighbor word 2 at ${wordBits}b")

      // 3. Cross-row boundary burst (row boundary at block 128 for colWidth=10)
      val rowStart = if (wordBits == 64) 250 else if (wordBits == 256) 60 else 124
      val wRow = (200 until 216).map(mkWord)
      writeWords(rowStart, wRow)
      val rRow = readWords(rowStart, 16)
      assert(rRow == wRow, s"Cross-row burst mismatch at ${wordBits}b")

      println(s"[SIM BURST ${wordBits}b] 48-word stream + unaligned/backpressure + cross-row PASSED!")
    }
  }

  test("Ddr3BurstBridge + Core full suite (64-bit)") { runBurstSuite(64) }
  test("Ddr3BurstBridge + Core full suite (128-bit native)") { runBurstSuite(128) }
  test("Ddr3BurstBridge + Core full suite (256-bit wide)") { runBurstSuite(256) }
}
