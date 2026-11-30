# MPU6050 recorder project

This project records a real MPU6050 transaction on an nRF5340 DK through the
TrustDrive QEMU/angr/J-Link stack. The exact `zephyr.elf`, `zephyr.bin`, and
placement policy are included as evaluation inputs. `main.c` is a source
snapshot, not a complete firmware build environment.

See the repository [hardware guide](../../../docs/HARDWARE.md) and
[recorder setup](../../../docs/RECORDER.md) before running the project.

## Entry points

- `driver.py`: selects transaction boundaries from the ELF, synchronizes the
  board/RAM state, records MMIO and DMA, and saves capture metadata.
- `placement_policy.py`: TWIM1/GPIO roles, buffer synchronization and readback.
- `extract.py`: legacy firmware-boundary inspection helper.
- `download.sh`: historical author-VM copy helper; not needed for the shipped
  fixture or the portable artifact evaluation.

The included ELF uses polling plus the TWIM IRQ bridge. From this directory,
with the recorder environment, tool paths, probe serial and matching flashed
firmware already configured:

```sh
TRUSTDRIVE_CAPTURE_MODE=polling \
TRUSTDRIVE_POLLING_IRQ_BRIDGE=1 \
TRUSTDRIVE_QEMU_WAIT_S=60 \
LAELAPS_JLINK_RESET=1 \
python driver.py
```

The trace is written to `logfiles/<timestamp>/trustdrive_trace.jsonl`, or to
`TRUSTDRIVE_OUT_DIR` if set. The bridge observes real pending events and invokes
handler frames; this is not a native instruction/IRQ-race trace. Trigger mode
requires an ELF with the appropriate callback, such as `handle_mpu6050_drdy`.

For offline placement, run `python3 -m trustdrive_next` at the repository root
with `--trace` pointing to the new trace and `--policy-py` pointing to this
project's policy. A generated `trustdrive_next_out/runtime_policy.py` can be
loaded by a subsequent recording. For restricted replay generation, use the
paired campaign tools: a standalone trace lacks the native-oracle evidence
required by the generators.
