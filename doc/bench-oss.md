# Open-Source Toolchain (Yosys + nextpnr-himbaechel + Apicula) — Controller Stats & Hardware Benchmarks

Measured on Sipeed Tang Primer 20K (GW2A-LV18PG256C8/I7, Yosys 0.71+243 -> nextpnr-himbaechel router2 seed 1 -> Apicula gowin_pack), 128-bit native `DdrBurstPort` @ 75.94 MHz `pclk` / 303.75 MHz DDR3 (1215 MB/s theoretical raw DRAM bandwidth).  
Bitstream: [`demo/Ddr3UartDemoTop_oss.fs`](../demo/Ddr3UartDemoTop_oss.fs).

## Controller-Only Resource Utilization (`TangPrimer20kDdr3`)

Raw synthesis footprint of the DDR3 subsystem alone (`ddr3` hierarchy, excluding host test/UART logic):

| Sub-module | LUT | ALU | REG / DFF | RAM16 (SSRAM) | BSRAM |
| --- | ---: | ---: | ---: | ---: | ---: |
| `Ddr3ControllerCore` | 1895 | 312 | 1102 | 0 | 0 |
| `GowinDdr3Phy` | 8 | 4 | 19 | 0 | 0 |
| `Ddr3BurstBridge` (incl. `rFifo` 32x128) | 432 | 107 | 689 | 64 | 0 |
| `TangPrimer20kDdr3` wrapper + `Gowin_rPLL` | 12 | 16 | 16 | 0 | 0 |
| **Total DDR3 Controller (`TangPrimer20kDdr3`)** | **2347** | **439** | **1826** | **64** | **0** |

> [!NOTE]
> Per-module split from `synth_gowin -noflatten` (LUT1..LUT4 only; 155 `MUX2_LUT5..8` wide-LUT muxes omitted). With default flattening, Yosys reports 2389 LUT (plus 241 `MUX2_LUT5..8`), 444 ALU, 1817 REG, 64 RAM16SDP4, and 0 BSRAM.

### Timing Closure (`Ddr3UartDemoTop`)

| Clock | Constraint | Actual Fmax | Router2 TNS | Router2 WNS |
| --- | ---: | ---: | ---: | ---: |
| `ddr3.ddr3.area_bridge.io_pclk` (`pclk`) | 75.94 MHz | **100.29 MHz** | **0.00 ns** | **0.00 ns** |
| `ddr3.ddr3.area_ctrl.io_fclk` (`fclk`) | 303.77 MHz | **623.83 MHz** | — | PASS |

## Hardware `--workload` Benchmark (COM8, Data Verified)

Command: `python demo/demo_ddr3.py --port COM8 --workload` (100 runs/row, 6400 scalar transactions, all payloads verified on hardware).

### Sequential & Mixed R/W Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Sequential 2 KiB bursts (same-row hits) | **1104.9** (1124.9) | **1010.5** (1049.0) | **1055.6** |
| Sequential 256 B bursts (same-row hits) | 844.6 (852.7) | 574.9 (583.8) | 684.1 |
| Short 256 B bursts (100% row-miss) | 784.2 (792.0) | 543.4 (551.5) | 642.0 |
| Short 64 B bursts (same-row hits) | 468.2 (470.7) | 234.8 (236.1) | 312.7 |
| Short 64 B bursts (100% row-miss) | 392.0 (393.0) | 215.4 (216.0) | 278.0 |
| Mixed R/W 256 B alternating (same-row) | 1056.5 (1082.8) | 517.1 (525.4) | 694.3 |
| Mixed R/W 256 B alternating (100% row-miss) | 988.8 (993.7) | 506.5 (509.3) | 669.8 |
| Mixed R/W 64 B alternating (same-row) | 879.9 (899.0) | 190.0 (191.8) | 312.6 |
| Mixed R/W 64 B alternating (100% row-miss) | 667.3 (680.2) | 188.2 (189.7) | 293.6 |

### Pipelined Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Pipelined 256 B bursts (same-row hits) | 845.1 (852.7) | 574.3 (583.8) | 683.9 |
| Pipelined 256 B bursts (100% row-miss) | 784.6 (792.0) | 543.4 (551.5) | 642.1 |
| Pipelined 64 B bursts (same-row hits) | 468.3 (470.7) | 234.7 (236.1) | 312.7 |
| Pipelined 64 B bursts (100% row-miss) | 392.0 (393.0) | 215.4 (216.0) | 278.0 |
| Pipelined 16 B cache-line (same-row hits) | 390.1 (394.7) | 69.5 (69.6) | 118.0 |
| Pipelined 16 B cache-line (100% row-miss) | 132.7 (133.5) | 62.2 (62.3) | 84.7 |
| Pipelined Mixed R/W 256 B (same-row, RAW) | 1056.2 (1080.9) | 517.7 (525.4) | 694.8 |
| Pipelined Mixed R/W 64 B (same-row, RAW) | 881.4 (900.3) | 189.9 (191.8) | 312.4 |
| Pipelined Mixed R/W 16 B (same-row, RAW) | 607.5 (607.5) | 53.6 (53.7) | 98.5 |
| Pipelined Mixed R/W 64 B (row-miss, RAW) | 668.9 (680.2) | 187.7 (189.7) | 293.1 |

### Scalar / Cache-Line Burst Latency (6400 txns @ 75.94 MHz)

| Transaction | WR avg (min) | RD avg (min) |
| --- | ---: | ---: |
| 16 B native word (same-row hit) | **3.1 cyc** (41 ns, min 2.9) | **17.5 cyc** (231 ns, min 17.3) |
| 16 B native word (100% row-miss) | 8.9 cyc (117 ns, min 8.6) | 19.8 cyc (261 ns, min 19.8) |
| 32 B cache-line (same-row hit) | 5.1 cyc (67 ns, min 4.9) | 18.6 cyc (246 ns, min 18.4) |
| 32 B cache-line (100% row-miss) | 10.1 cyc (133 ns, min 10.0) | 20.8 cyc (274 ns, min 20.6) |
