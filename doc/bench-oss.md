# Open-Source Toolchain (Yosys + nextpnr-himbaechel + Apicula) — Controller Stats & Hardware Benchmarks

Measured on **Sipeed Tang Primer 20K** (`GW2A-LV18PG256C8/I7`, `Yosys 0.71+243` -> `nextpnr-himbaechel` `router2` `seed=1` -> Apicula `gowin_pack`), **128-bit native `DdrBurstPort`** @ `75.94 MHz` `pclk` / `303.75 MHz` DDR3 (`1215 MB/s` theoretical raw DRAM bandwidth).  
Bitstream: [`demo/Ddr3UartDemoTop_oss.fs`](../demo/Ddr3UartDemoTop_oss.fs).

## Controller-Only Resource Utilization (`TangPrimer20kDdr3`)

Raw `synth_gowin` (`-family gw2a -run coarse:`) footprint of the standalone DDR3 subsystem (`TangPrimer20kDdr3`, excluding host test/UART logic):

| Resource | Count | Notes |
| --- | ---: | --- |
| **LUT (`LUT1`..`LUT4`)** | **2653** | `140` `LUT1` + `365` `LUT2` + `1087` `LUT3` + `1061` `LUT4` |
| **Wide LUT MUX (`MUX2_LUT5..8`)** | **254** | `227` `MUX2_LUT5` + `18` `MUX2_LUT6` + `8` `MUX2_LUT7` + `1` `MUX2_LUT8` |
| **ALU** | **441** | Carry chains (`Ddr3ControllerCore` + `Ddr3BurstBridge`) |
| **REG / DFF (`DFF*`)** | **1894** | `169` `DFF`, `132` `DFFC`, `586` `DFFCE`, `767` `DFFE`, `8` `DFFNP`, `35` `DFFP`, `12` `DFFPE`, `128` `DFFRE`, `57` `DFFSE` |
| **RAM16 (`RAM16SDP4`)** | **64** | `rFifo` (32×128) mapped to distributed SSRAM by Yosys |
| **BSRAM** | **0** | Not inferred in `synth_gowin` (vs `4` `SDPB` in Gowin EDA) |
| **DDR3 / Clock Hard Macros** | — | `1` `rPLL`, `1` `DLL`, `2` `DQS`, `16` `IDES8_MEM`, `20` `OSER8_MEM` |

### Timing Closure (`Ddr3UartDemoTop`, `nextpnr-himbaechel` `seed=1`)

| Clock | Constraint | Actual Fmax | Router2 TNS / WNS |
| --- | ---: | ---: | --- |
| `ddr3.ddr3.area_bridge.io_pclk` (`pclk`) | `75.94 MHz` | **`89.75 MHz`** | **`0.00 ns` / `0.00 ns`** (`PASS`) |
| `ddr3.ddr3.area_ctrl.io_fclk` (`fclk`) | `303.77 MHz` | **`623.83 MHz`** | `PASS` |

## Hardware `--workload` Benchmark (`COM8`, Data Verified)

Command: `python demo/demo_ddr3.py --port COM8 --workload` (`100` runs/row, `6400` scalar transactions, all payloads verified on hardware).

### Sequential & Mixed R/W Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Sequential 2 KiB bursts (same-row hits) | **1104.8** (`1133.1`) | **1008.8** (`1035.1`) | **1054.6** |
| Sequential 256 B bursts (same-row hits) | 845.0 (`852.7`) | 574.2 (`583.6`) | 683.8 |
| Short 256 B bursts (100% row-miss) | 784.6 (`792.0`) | 543.0 (`551.5`) | 641.8 |
| Short 64 B bursts (same-row hits) | 468.3 (`470.7`) | 234.6 (`236.1`) | 312.6 |
| Short 64 B bursts (100% row-miss) | 392.1 (`393.0`) | 215.4 (`216.0`) | 278.0 |
| Mixed R/W 256 B alternating (same-row) | 1057.9 (`1086.6`) | 516.5 (`525.4`) | 694.1 |
| Mixed R/W 256 B alternating (100% row-miss) | 987.7 (`993.7`) | 506.8 (`509.3`) | 669.9 |
| Mixed R/W 64 B alternating (same-row) | 880.0 (`900.3`) | 190.0 (`191.8`) | 312.5 |
| Mixed R/W 64 B alternating (100% row-miss) | 668.5 (`680.2`) | 188.0 (`189.7`) | 293.5 |

### Pipelined Matrix (128-bit Burst @ 75.94 MHz)

| Workload | WR avg (peak) MB/s | RD avg (peak) MB/s | Comb avg MB/s |
| --- | ---: | ---: | ---: |
| Pipelined 256 B bursts (same-row hits) | 845.1 (`852.7`) | 573.9 (`583.6`) | 683.6 |
| Pipelined 256 B bursts (100% row-miss) | 783.9 (`792.0`) | 543.0 (`551.5`) | 641.6 |
| Pipelined 64 B bursts (same-row hits) | 468.7 (`470.7`) | 234.7 (`236.1`) | 312.7 |
| Pipelined 64 B bursts (100% row-miss) | 392.1 (`393.0`) | 215.5 (`216.0`) | 278.1 |
| Pipelined 16 B cache-line (same-row hits) | 391.9 (`394.2`) | 69.5 (`69.6`) | 118.0 |
| Pipelined 16 B cache-line (100% row-miss) | 132.7 (`133.5`) | 62.2 (`62.3`) | 84.7 |
| Pipelined Mixed R/W 256 B (same-row, RAW) | 1056.7 (`1086.6`) | 517.1 (`525.4`) | 694.4 |
| Pipelined Mixed R/W 64 B (same-row, RAW) | 881.0 (`899.0`) | 189.9 (`191.8`) | 312.4 |
| Pipelined Mixed R/W 16 B (same-row, RAW) | 607.5 (`607.5`) | 53.6 (`53.7`) | 98.5 |
| Pipelined Mixed R/W 64 B (row-miss, RAW) | 667.8 (`680.2`) | 188.1 (`189.7`) | 293.5 |

### Scalar / Cache-Line Burst Latency (6400 txns @ 75.94 MHz)

| Transaction | WR avg (min) | RD avg (min) |
| --- | ---: | ---: |
| 16 B native word (same-row hit) | **3.1 cyc** (`40 ns`, min `3.0`) | **17.5 cyc** (`231 ns`, min `17.3`) |
| 16 B native word (100% row-miss) | 8.8 cyc (`117 ns`, min `8.6`) | 19.8 cyc (`261 ns`, min `19.7`) |
| 32 B cache-line (same-row hit) | 5.1 cyc (`67 ns`, min `4.9`) | 18.7 cyc (`246 ns`, min `18.4`) |
| 32 B cache-line (100% row-miss) | 10.1 cyc (`133 ns`, min `10.0`) | 20.8 cyc (`274 ns`, min `20.6`) |
