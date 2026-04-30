# TrustDrive Placement Report

## Summary
- `batched_mmio_writes`: 0
- `estimated_cost`: 257.0
- `flushes`: 0
- `hardware_observations`: 6
- `regions`: 8
- `symbolic_windows`: 0

## Placements
- `R0` `config_read` -> `shadow` (read from hardware-seeded shadow state)
- `R1` `config_write` -> `hardware` (lowest-cost feasible backend)
- `R2` `config_read` -> `shadow` (read from hardware-seeded shadow state)
- `R3` `config_write` -> `hardware` (lowest-cost feasible backend)
- `R4` `unknown` -> `hardware` (unknown MMIO falls back to hardware)
- `R5` `unknown` -> `hardware` (unknown MMIO falls back to hardware)
- `R6` `unknown` -> `hardware` (unknown MMIO falls back to hardware)
- `R7` `unknown` -> `hardware` (unknown MMIO falls back to hardware)
