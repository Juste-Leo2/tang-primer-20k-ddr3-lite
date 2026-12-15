package ddr3

import spinal.core._

/** Sim-only variant (short init timeouts) for iverilog vs Micron model. */
class Ddr3ControllerSim extends Ddr3Controller(Ddr3Config.simulation())

object Ddr3Gen {
  def main(args: Array[String]): Unit = {
    val spinalConfig = SpinalConfig(
      targetDirectory = "hw/gen",
      headerWithDate = true
    )

    val envWidth = sys.env.get("DDR3_WORD_BITS")
    val wordBits =
      if (args.contains("--64") || envWidth.contains("64")) 64
      else if (args.contains("--256") || envWidth.contains("256")) 256
      else 128

    val burstConfig = Ddr3Lite.defaultBurstConfig(wordBits = wordBits)
    val hwConfig    = Ddr3Config.tangPrimer20k()

    println("Generating Ddr3Controller Verilog...")
    spinalConfig.generateVerilog(new Ddr3Controller(hwConfig))

    println(s"Generating Ddr3Lite (${wordBits}-bit burst) Verilog...")
    spinalConfig.generateVerilog(new Ddr3Lite(burstConfig, hwConfig))

    println(s"Generating TangPrimer20kDdr3 (${wordBits}-bit burst plug-and-play) Verilog...")
    spinalConfig.generateVerilog(new TangPrimer20kDdr3(burstConfig, hwConfig))

    println(s"Generating Ddr3TesterTop (${wordBits}-bit burst hardware top for Tang Primer 20K)...")
    spinalConfig.generateVerilog(new Ddr3TesterTop(burstConfig, hwConfig))

    println(s"Generating Ddr3UartDemoTop (${wordBits}-bit UART <-> DDR3 demo top)...")
    spinalConfig.generateVerilog(new Ddr3UartDemoTop(burstConfig, hwConfig))

    println("Generating Ddr3ControllerSim (iverilog sim vs Micron model, short timeouts)...")
    spinalConfig.generateVerilog(new Ddr3ControllerSim)

    println("Done! Verilog files are in hw/gen/")
  }
}
