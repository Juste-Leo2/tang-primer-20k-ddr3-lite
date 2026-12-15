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
