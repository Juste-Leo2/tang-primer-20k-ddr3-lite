# tang-primer-20k-ddr3-lite

Lightweight DDR3 memory subsystem written in **SpinalHDL** for the **Sipeed Tang Primer 20K** (GW2A-LV18PG256C8/I7), driving Gowin native DDR primitives (`OSER8_MEM`, `IDES8_MEM`, `DQS`, `DLL`) through a compact, parameterized **Stream-Burst** interface (`DdrBurstPort`) without AXI4/CDC overhead.

> [!WARNING]
> Experimental hobby project, not proven in industrial environments. Bugs may still remain, so use it at your own risk (MIT "AS IS" license) and do not use it in critical production systems.

## Highlights

- **Parameterized `MemBurstConfig(wordBits, addrBits, countBits)`**:
  - `wordBits = 128` (default): native 1x DDR3 x16 BL8 burst width (zero gearbox overhead).
  - `wordBits = 64` / `32`: narrow user/host bus with automatic sub-block packing and byte strobes.
  - `wordBits = 256+` (and `Ddr3Config.dqWidth` scaling): ready for multi-chip parallel DRAM setups.
- **Simple 3-stream `DdrBurstPort`**: `cmd` (`write`, `addr`, `count`), `wdata`, and `rdata` — replacing the 5-channel multi-outstanding AXI4 bridge and `Axi4CC`.

## Hardware Highlights (128-bit @ 75.94 MHz)

Measured on Tang Primer 20K (data verified on hardware, 1215 MB/s theoretical raw DRAM bandwidth):

| Metric | Gowin IDE | Open-Source (Yosys + nextpnr) |
| --- | --- | --- |
| **Sequential 2 KiB WR / RD** (same-row) | **1106.3** / **1010.6 MB/s** (peak 1124.9 / 1049.0) | **1104.8** / **1008.8 MB/s** (peak 1133.1 / 1035.1) |
| **Sequential 2 KiB Combined** | **1056.3 MB/s** (86.9% bus eff.) | **1054.6 MB/s** (86.8% bus eff.) |
| **16 B Latency WR / RD** (same-row hit) | 3.1 cyc (41 ns) / 17.5 cyc (231 ns) | 3.1 cyc (40 ns) / 17.5 cyc (231 ns) |
| **Controller Footprint** (`TangPrimer20kDdr3`) | 2403 LUT, 108 ALU, 1522 REG, 4 BSRAM | 2677 LUT, 441 ALU, 1903 REG, 64 RAM16 |
| **Max `pclk` Frequency** (target 75.94 MHz) | 80.956 MHz (TNS 0.000) | 89.75 MHz (TNS 0.00 ns) |

Full benchmarks & resource breakdowns: [Gowin IDE Benchmarks](doc/bench-IDE.md) · [Open-Source Toolchain Benchmarks](doc/bench-oss.md)

## Documentation

- [Plug-and-Play Usage (`TangPrimer20kDdr3`)](doc/usage.md)
- [Gowin EDA Toolchain (Proprietary IDE)](doc/gowin-IDE.md)
- [Open-Source Toolchain (Yosys + nextpnr-himbaechel + Apicula)](doc/gowin-OSS.md)
- [DDR3 Hardware Design Notes](doc/design.md)

## Quick Commands (Windows)

```powershell
.\setup-dev.bat                                     # Downloads Mill + OSS CAD Suite (Verilator, openFPGALoader) + w64devkit

.\mill.bat -i ddr3.runMain ddr3.Ddr3Gen             # Generate Verilog in hw/gen/ (flags: --64 | --256, default 128-bit)
.\mill.bat -j 1 -i ddr3.test                        # Run Verilator unit tests

python eda-flow.py --preset ddr3                    # Compile + Gowin EDA PnR -> build_eda/impl/pnr/Ddr3TesterTop.fs
python eda-flow.py --preset demo --skip-compile     # Gowin EDA PnR for Ddr3UartDemoTop
```

## Acknowledgments

This project would not have been possible without:
- **[SpinalHDL](https://spinalhdl.github.io/SpinalDoc-RTD/)** for its expressive Scala-based hardware description and SpinalSim/Verilator integration.
- **[Yosys](https://yosyshq.net/yosys/)**, **[nextpnr-himbaechel](https://github.com/YosysHQ/nextpnr)**, and **[Apicula](https://github.com/YosysHQ/apicula)** for the open-source FPGA synthesis, place-and-route, and Gowin bitstream toolchain.
- **[nand2mario/ddr3-tang-primer-20k](https://github.com/nand2mario/ddr3-tang-primer-20k)** for the foundational Tang Primer 20K pin constraints, PLL setup, and reference Gowin DDR3 PHY bring-up.

<table>
  <tr>
    <td align="center" width="180">
      <a href="https://www.pcbway.com/">
        <img src="doc/pcbway.jpg" alt="PCBWay Logo" width="140" />
      </a>
    </td>
    <td>
      Supported by <a href="https://www.pcbway.com/">PCBWay</a> for upcoming custom FPGA hardware prototypes.
    </td>
  </tr>
</table>

## License

- **SpinalHDL implementation & scripts:** [MIT License](LICENSE), Léonard Adamo ([Juste-Leo2](https://github.com/Juste-Leo2))
- **PLL wrapper & board constraints (`src/`):** [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0), adapted from [nand2mario/ddr3-tang-primer-20k](https://github.com/nand2mario/ddr3-tang-primer-20k)
