# Gowin EDA (Proprietary IDE) — Controller Stats & Hardware Benchmarks

Measured on **Sipeed Tang Primer 20K** (`GW2A-LV18PG256C8/I7`, Gowin EDA `V1.9.11.03 Education`), **128-bit native `DdrBurstPort`** @ `75.94 MHz` `pclk` / `303.75 MHz` DDR3 (`1215 MB/s` theoretical raw DRAM bandwidth).  
Bitstream: [`demo/Ddr3UartDemoTop_ide.fs`](../demo/Ddr3UartDemoTop_ide.fs).

## Controller-Only Resource Utilization (`TangPrimer20kDdr3`)

Raw synthesis/PnR footprint of the DDR3 subsystem alone (`ddr3` hierarchy, excluding host test/UART logic):

| Sub-module | LUT | ALU | REG / DFF | RAM16 (SSRAM) | BSRAM |
| --- | ---: | ---: | ---: | ---: | ---: |
| `Ddr3ControllerCore` | 2054 | 68 | 1107 | 0 | 0 |
| `GowinDdr3Phy` | 10 | 0 | 19 | 0 | 0 |
| `Ddr3BurstBridge` (incl. `rFifo` 32×128) | 310 | 40 | 380 | 0 | 4 (`SDPB`) |
| `TangPrimer20kDdr3` wrapper + `Gowin_rPLL` | 29 | 0 | 16 | 0 | 0 |
| **Total DDR3 Controller (`TangPrimer20kDdr3`)** | **2403** | **108** | **1522** | **0** | **4** |

> [!NOTE]
> Inside the `Ddr3TesterTop` preset, GowinSynthesis packs the exact same `TangPrimer20kDdr3` module slightly tighter (`2117 LUT`, `107 ALU`, `1098 REG`, `4 BSRAM`, `0 RAM16`) with `89.060 MHz` `pclk` Fmax.

### Timing Closure (`Ddr3UartDemoTop`)

| Clock | Constraint | Actual Fmax | Setup TNS | Hold TNS |
| --- | ---: | ---: | ---: | ---: |
| `pll_clkoutd` (`pclk`) | `75.942 MHz` | **`80.956 MHz`** | **`0.000`** | **`0.000`** |
| `pll_clkout` (`fclk`) | `303.767 MHz` | **`621.680 MHz`** | — | `0.000` |

## Hardware `--workload` Benchmark (`COM8`, Data Verified)

Command: `python demo/demo_ddr3.py --port COM8 --workload` (`100` runs/row, `6400` scalar transactions, all payloads verified on hardware).

### Sequential & Mixed R/W Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Sequential 2 KiB bursts (same-row hits) | **1106.3** (`1124.9`) | **1010.6** (`1049.0`) | **1056.3** |
| Sequential 256 B bursts (same-row hits) | 845.4 (`852.7`) | 574.5 (`583.8`) | 684.1 |
| Short 256 B bursts (100% row-miss) | 784.0 (`792.0`) | 543.8 (`551.5`) | 642.2 |
| Short 64 B bursts (same-row hits) | 468.0 (`470.7`) | 234.8 (`236.1`) | 312.7 |
| Short 64 B bursts (100% row-miss) | 392.1 (`393.0`) | 215.3 (`216.0`) | 278.0 |
| Mixed R/W 256 B alternating (same-row) | 1055.7 (`1086.6`) | 517.5 (`525.4`) | 694.5 |
| Mixed R/W 256 B alternating (100% row-miss) | 988.0 (`993.7`) | 506.5 (`509.3`) | 669.6 |
| Mixed R/W 64 B alternating (same-row) | 880.4 (`900.3`) | 189.9 (`191.8`) | 312.4 |
| Mixed R/W 64 B alternating (100% row-miss) | 668.5 (`680.2`) | 187.9 (`189.7`) | 293.4 |

### Pipelined Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Pipelined 256 B bursts (same-row hits) | 844.9 (`852.7`) | 574.6 (`583.6`) | 684.0 |
| Pipelined 256 B bursts (100% row-miss) | 785.6 (`792.0`) | 542.4 (`551.5`) | 641.7 |
| Pipelined 64 B bursts (same-row hits) | 468.4 (`470.7`) | 234.6 (`236.1`) | 312.7 |
| Pipelined 64 B bursts (100% row-miss) | 392.0 (`393.0`) | 215.3 (`216.0`) | 278.0 |
| Pipelined 16 B cache-line (same-row hits) | 391.4 (`396.2`) | 69.5 (`69.6`) | 118.0 |
| Pipelined 16 B cache-line (100% row-miss) | 132.7 (`133.5`) | 62.2 (`62.3`) | 84.7 |
| Pipelined Mixed R/W 256 B (same-row, RAW) | 1054.4 (`1075.3`) | 518.2 (`525.4`) | 694.9 |
| Pipelined Mixed R/W 64 B (same-row, RAW) | 878.9 (`899.0`) | 190.1 (`191.8`) | 312.5 |
| Pipelined Mixed R/W 16 B (same-row, RAW) | 607.5 (`607.5`) | 53.6 (`53.7`) | 98.5 |
| Pipelined Mixed R/W 64 B (row-miss, RAW) | 667.4 (`680.2`) | 188.3 (`189.7`) | 293.7 |

### Scalar / Cache-Line Burst Latency (6400 txns @ 75.94 MHz)

| Transaction | WR avg (min) | RD avg (min) |
| --- | ---: | ---: |
| 16 B native word (same-row hit) | **3.1 cyc** (`41 ns`, min `3.0`) | **17.5 cyc** (`231 ns`, min `17.3`) |
| 16 B native word (100% row-miss) | 8.8 cyc (`116 ns`, min `8.6`) | 19.8 cyc (`261 ns`, min `19.8`) |
| 32 B cache-line (same-row hit) | 5.1 cyc (`67 ns`, min `4.9`) | 18.6 cyc (`245 ns`, min `18.4`) |
| 32 B cache-line (100% row-miss) | 10.1 cyc (`133 ns`, min `10.0`) | 20.8 cyc (`274 ns`, min `20.6`) |
