# TrustDrive Replay Report

- Records: 6
- Reads: 2
- Writes: 4
- Linear replay coverage: one observed execution path
- Inferred driver emitted: yes, heuristic

## Inferred GPIO Driver

- Pin: 28
- Mask: 0x10000000u
- OUT: 0x50842504u
- OUTSET: 0x50842508u
- OUTCLR: 0x5084250cu
- PIN_CNF: 0x50842770u

## Toggle Path Coverage

- Observed OUT value: 0x00180000u
- Observed pin bit: 0
- Observed OUTSET write: 0x10000000u
- Observed OUTCLR write: 0x00000000u
- Heuristic pin bit 0 behavior: OUTSET=mask, OUTCLR=0
- Heuristic pin bit 1 behavior: OUTSET=0, OUTCLR=mask

For path-complete driver generation, collect an additional trace with the opposite
OUT bit state or run the peripheral read through symbolic execution and merge the traces.
