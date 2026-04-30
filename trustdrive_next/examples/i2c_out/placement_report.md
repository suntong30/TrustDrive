# TrustDrive Placement Report

## Summary
- `batched_mmio_writes`: 4
- `estimated_cost`: 326.0
- `flushes`: 1
- `hardware_observations`: 2
- `regions`: 4
- `symbolic_windows`: 1

## Placements
- `R0` `config_write` -> `batch_hardware` (batchable config writes before next barrier)
- `R1` `start_write` -> `hardware` (start/enable/trigger write is a commit barrier)
  - flush pending batch before this region
- `R2` `poll_read` -> `symbolic_validate` (control-flow MMIO read needs a branch template)
- `R3` `data_read` -> `hardware` (output/IRQ data must be hardware-backed)
