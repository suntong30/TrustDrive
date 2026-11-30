# Secure runtime and TF-M evaluation sources

This directory contains the bounded runtime and revision evaluation backends.
See [the hardware guide](../docs/HARDWARE.md) for the pinned build environment,
local build commands, board setup, preflight checks and measurement commands.
The [portable evaluator](../README.md) builds and tests the host runtime without
Zephyr or a physical board.

| Source | Purpose |
| --- | --- |
| `bounded_i2c.c`, `bounded_i2c.h` | Two-phase TWIM reads, bounded polling, error exits, secure-owned buffers and quarantine |
| `extension_io.c`, `extension_io.h` | Bounded ADC and SPI operations |
| `tfm_probe/` | PSA boundary, malformed request and pointer tests, optional generated MPU wrapper |
| `tfm_extensions/` | Generated MPU/ADC/SPI wrapper integration |
| `tfm_irq/` | Two-phase MPU IRQ tokens with explicit supplied platform/error policy |
| `native_extensions/` | Corresponding native measurement application |
| `tests/` | Host MMIO models and regression checks |

The generators are `tools/generate_guarded_mpu.py`,
`tools/generate_extension_wrappers.py`, and `tools/generate_mpu_irq_tokens.py`.
Initialization, buffer ownership, bounds and error policy are supplied code.
These restricted backends are distinct from the available historical replay
source snapshots in `revision_artifacts/upstream/`.

Host model success, firmware build success, and physical deployment success are
separate evidence classes. Test images contain privileged fault commands and
are not production services. No arbitrary interrupt-race or continuous-DMA
support is implied by these tests.
