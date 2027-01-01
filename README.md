# INT8 systolic array
Parameterised N×N output-stationary systolic array in Verilog: signed 8-bit multiply-accumulate, 32-bit accumulators. Inputs must be skewed externally.

Hardened with OpenLane on SKY130 (sky130A). Typical-corner results:

| Design | Clock | Die area (mm²) | Setup slack | Power (est.) | Antenna pins/nets |
|---|---|---|---|---|---|
| PE | 10 ns | 0.034 | 2.69 ns | 2.04 mW | 0/0 |
| PE | 8 ns | 0.034 | 0.98 ns | 2.55 mW | 2/2 |
| 2×2 | 10 ns | 0.120 | 2.71 ns | 5.73 mW | 14/13 |
| 2×2 | 8 ns | 0.120 | 1.07 ns | 7.31 mW | 15/15 |
| 4×4 | 10 ns | 0.452 | 2.79 ns | 19.30 mW | 90/84 |
| 4×4 | 8 ns | 0.452 | 0.98 ns | 24.20 mW | 66/61 |

All six runs have zero Magic DRC violations and clean LVS. Antenna and electrical-limit warnings remain, so this is not full signoff. No testbench or golden model yet.
