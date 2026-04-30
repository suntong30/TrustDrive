# GPIO LED Blinky TrustDrive

This project is a TrustDrive-oriented copy of `../gpio_led_blinky`.
It keeps the same firmware image, but the runner now uses the semantics-aware
placement layer:

- real board boot plus RAM snapshot into QEMU;
- policy-based MMIO classification;
- batched configuration writes before barriers;
- hardware barriers for GPIO output/start writes;
- symbolic-plus-validate handling for GPIO OUT control reads;
- hardware fallback for unknown MMIO.

Run the recorder from this directory:

```sh
./driver.py
```

The run writes a structured trace to:

```text
logfiles/<timestamp>/trustdrive_trace.jsonl
```

Build the offline placement plan from the latest trace by running from the
Laelaps repository root:

```sh
python3 -m trustdrive_next \
  --trace proj/nrf5340dk/gpio_led_blinky_trustdrive/logfiles/<timestamp>/trustdrive_trace.jsonl \
  --policy-py proj/nrf5340dk/gpio_led_blinky_trustdrive/placement_policy.py \
  --out-dir proj/nrf5340dk/gpio_led_blinky_trustdrive/trustdrive_next_out
```

The generated `trustdrive_next_out/runtime_policy.py` is automatically loaded
on the next `./driver.py` run, giving a two-pass placement workflow.

Useful environment variables:

- `LAELAPS_PLACEMENT_MODE=hardware_step`: ablation baseline that forwards every MMIO.
- `LAELAPS_PLACEMENT_MODE=trustdrive_no_batch`: disables batching but keeps policy classification.
- `LAELAPS_NO_JLINK=1`: QEMU/angr-only smoke run without hardware grounding.
- `LAELAPS_KEEP_ALIVE=1`: keep the process alive after the transaction for debugging.
- `TRUSTDRIVE_POLICY_PY=...`: load a specific policy file.
- `TRUSTDRIVE_TRACE_FILE=...`: write the structured trace to a specific file.
