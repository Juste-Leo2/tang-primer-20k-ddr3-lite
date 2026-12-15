package ddr3

import spinal.core._
import spinal.lib._

/**
 * Top-level hardware test module for Tang Primer 20K (Gowin GW2A-LV18PG256C8/I7).
 * Instantiates TangPrimer20kDdr3 (PLL + POR + Ddr3Lite) wired to Ddr3MemtestEngine
 * over a native 128-bit DdrBurstPort in controllerClockDomain (75.94 MHz).
 */
class Ddr3TesterTop(
  val burstConfig: MemBurstConfig = Ddr3Lite.defaultBurstConfig(wordBits = 128),
  val ddrConfig: Ddr3Config = Ddr3Config.tangPrimer20k(enableDebug = true),
  val testWords: Int = 1024
) extends Component {
  noIoPrefix()

  val io = new Bundle {
    val sys_clk    = in Bool()
    val sys_resetn = in Bool()

    val led        = out Bits(8 bits)
    val led2       = out Bits(8 bits)

    val uart_txp   = out Bool()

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

  val ddr3 = new TangPrimer20kDdr3(
    burstConfig = burstConfig,
    config      = ddrConfig
  )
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
    val engine = new Ddr3MemtestEngine(burstConfig, testWords, clkFreqHz = ddrConfig.pclkHz)
    engine.io.bus <> ddr3.io.bus

    engine.io.pll_lock         := ddr3.io.pll_lock
    engine.io.init_done        := ddr3.io.status.init_done
    engine.io.write_level_done := ddr3.io.status.write_level_done
    engine.io.read_calib_done  := ddr3.io.status.read_calib_done
    engine.io.wstep            := ddr3.io.status.wstep
    engine.io.rclkpos          := ddr3.io.status.rclkpos
    engine.io.rclksel          := ddr3.io.status.rclksel
    engine.io.best_rot         := ddr3.io.status.best_rot
    engine.io.best_score       := ddr3.io.status.best_score
    engine.io.dbg_state        := ddr3.io.status.dbg_state
    engine.io.dbg_cal          := ddr3.io.status.dbg_cal
    engine.io.dbg_wsweep       := ddr3.io.status.dbg_wsweep

    io.uart_txp := engine.io.uart_tx

    io.led(0) := !ddr3.io.pll_lock
    io.led(1) := !ddr3.io.status.init_done
    io.led(2) := !ddr3.io.status.write_level_done
    io.led(3) := !ddr3.io.status.read_calib_done
    io.led(4) := !engine.io.test_busy
    io.led(5) := !engine.io.test_pass
    io.led(6) := !engine.io.test_error
    io.led(7) := !engine.io.heartbeat

    io.led2 := ~ddr3.io.status.wstep
  }
}
