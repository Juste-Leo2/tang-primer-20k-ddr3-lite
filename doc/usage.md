# Plug-and-Play Usage (`TangPrimer20kDdr3`)

Instantiate [`TangPrimer20kDdr3`](../ddr3/src/ddr3/board/TangPrimer20kDdr3.scala) to get the Gowin rPLL (303.75 MHz CK / 75.94 MHz controller `pclk`), Power-On-Reset, DDR3 controller, and a parameterized **`DdrBurstPort`** (`wordBits` = 64, 128 [default], 256...):

```scala
// Native 128-bit burst port in controllerClockDomain (75.94 MHz, zero gearbox overhead)
val ddr3 = TangPrimer20kDdr3(wordBits = 128)
ddr3.io.sys_clk    := io.sys_clk
ddr3.io.sys_resetn := io.sys_resetn
ddr3.io.pad        <> io.pad

val userLogic = new ClockingArea(ddr3.controllerClockDomain) {
  myMaster <> ddr3.io.bus
}
```

## `DdrBurstPort` Contract

- `cmd : Stream(DdrBurstCmd)`: `{ write: Bool, addr: UInt, count: UInt }` — transfers `count` sequential words of `wordBits` bits starting at word index `addr`.
- `wdata : Stream(Bits(wordBits bits))`: write payload stream (1 beat per word when `write = True`).
- `rdata : Stream(Bits(wordBits bits))`: read payload stream (1 beat per word when `write = False`, buffered by a 16-entry distributed LUTRAM FIFO).
