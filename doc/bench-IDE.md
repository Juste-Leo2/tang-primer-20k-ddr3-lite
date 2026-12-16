# Gowin EDA (Proprietary IDE) — Controller Stats & Hardware Benchmarks

Measured on Sipeed Tang Primer 20K (GW2A-LV18PG256C8/I7, Gowin EDA V1.9.11.03 Education), 128-bit native `DdrBurstPort` @ 75.94 MHz `pclk` / 303.75 MHz DDR3 (1215 MB/s theoretical raw DRAM bandwidth).  
Bitstream: [`demo/Ddr3UartDemoTop_ide.fs`](../demo/Ddr3UartDemoTop_ide.fs).

## Controller-Only Resource Utilization (`TangPrimer20kDdr3`)

Raw synthesis footprint of the DDR3 subsystem alone (`ddr3` hierarchy, excluding host test/UART logic):

| Sub-module | LUT | ALU | REG / DFF | RAM16 (SSRAM) | BSRAM |
| --- | ---: | ---: | ---: | ---: | ---: |
| `Ddr3ControllerCore` | 1912 | 71 | 1043 | 0 | 0 |
| `GowinDdr3Phy` | 10 | 0 | 19 | 0 | 0 |
| `Ddr3BurstBridge` (incl. `rFifo` 32x128) | 306 | 40 | 380 | 0 | 4 (SDPB) |
| `TangPrimer20kDdr3` wrapper + `Gowin_rPLL` | 30 | 0 | 16 | 0 | 0 |
| **Total DDR3 Controller (`TangPrimer20kDdr3`)** | **2258** | **111** | **1458** | **0** | **4** |

### Timing Closure (`Ddr3UartDemoTop`)

| Clock | Constraint | Actual Fmax | Setup TNS | Hold TNS |
| --- | ---: | ---: | ---: | ---: |
| `pll_clkoutd` (`pclk`) | 75.942 MHz | **78.416 MHz** | **0.000** | **0.000** |
| `pll_clkout` (`fclk`) | 303.767 MHz | **621.680 MHz** | — | 0.000 |

## Hardware `--workload` Benchmark (COM8, Data Verified)

Command: `python demo/demo_ddr3.py --port COM8 --workload` (100 runs/row, 6400 scalar transactions, all payloads verified on hardware).

### Sequential & Mixed R/W Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Sequential 2 KiB bursts (same-row hits) | **1104.5** (1133.1) | **1011.0** (1049.0) | **1055.7** |
| Sequential 256 B bursts (same-row hits) | 845.0 (852.7) | 574.6 (583.8) | 684.1 |
| Short 256 B bursts (100% row-miss) | 784.0 (792.0) | 543.2 (551.5) | 641.8 |
| Short 64 B bursts (same-row hits) | 467.9 (470.7) | 234.7 (236.1) | 312.6 |
| Short 64 B bursts (100% row-miss) | 391.9 (393.0) | 215.4 (216.0) | 278.0 |
| Mixed R/W 256 B alternating (same-row) | 1058.2 (1086.6) | 516.7 (525.4) | 694.4 |
| Mixed R/W 256 B alternating (100% row-miss) | 989.5 (993.7) | 506.4 (508.0) | 670.0 |
| Mixed R/W 64 B alternating (same-row) | 881.0 (900.3) | 189.9 (191.8) | 312.5 |
| Mixed R/W 64 B alternating (100% row-miss) | 667.3 (680.2) | 188.2 (189.7) | 293.6 |

### Pipelined Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Pipelined 256 B bursts (same-row hits) | 845.5 (852.7) | 574.4 (583.8) | 684.0 |
| Pipelined 256 B bursts (100% row-miss) | 784.9 (792.0) | 543.0 (551.5) | 641.9 |
| Pipelined 64 B bursts (same-row hits) | 468.1 (470.7) | 234.8 (236.1) | 312.7 |
| Pipelined 64 B bursts (100% row-miss) | 392.2 (393.0) | 215.3 (216.0) | 278.0 |
| Pipelined 16 B cache-line (same-row hits) | 391.2 (394.2) | 69.5 (69.6) | 118.0 |
| Pipelined 16 B cache-line (100% row-miss) | 132.7 (133.5) | 62.2 (62.3) | 84.7 |
| Pipelined Mixed R/W 256 B (same-row, RAW) | 1055.6 (1099.1) | 517.7 (525.4) | 694.7 |
| Pipelined Mixed R/W 64 B (same-row, RAW) | 881.1 (899.0) | 189.9 (191.8) | 312.4 |
| Pipelined Mixed R/W 16 B (same-row, RAW) | 607.5 (607.5) | 53.6 (53.7) | 98.5 |
| Pipelined Mixed R/W 64 B (row-miss, RAW) | 668.6 (680.2) | 187.9 (189.7) | 293.4 |

### Scalar / Cache-Line Burst Latency (6400 txns @ 75.94 MHz)

| Transaction | WR avg (min) | RD avg (min) |
| --- | ---: | ---: |
| 16 B native word (same-row hit) | **3.1 cyc** (40 ns, min 3.0) | **17.5 cyc** (231 ns, min 17.3) |
| 16 B native word (100% row-miss) | 8.8 cyc (116 ns, min 8.6) | 19.8 cyc (261 ns, min 19.7) |
| 32 B cache-line (same-row hit) | 5.1 cyc (67 ns, min 4.9) | 18.6 cyc (245 ns, min 18.3) |
| 32 B cache-line (100% row-miss) | 10.1 cyc (133 ns, min 10.0) | 20.8 cyc (274 ns, min 20.6) |
