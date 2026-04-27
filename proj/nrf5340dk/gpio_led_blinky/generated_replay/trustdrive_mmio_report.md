# TrustDrive Replay Report

- Records: 10
- Reads: 6
- Writes: 4
- Linear replay coverage: one observed execution path
- Inferred driver emitted: no

## Inferred GPIO Driver

GPIO-shaped MMIO was detected, but no function-style driver was emitted.
Pass --infer-gpio-driver to generate a heuristic helper from Zephyr/Nordic semantics.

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
- Unobserved opposite branch was not emitted into the default record.

For path-complete driver generation, collect an additional trace with the opposite
OUT bit state or run the peripheral read through symbolic execution and merge the traces.
