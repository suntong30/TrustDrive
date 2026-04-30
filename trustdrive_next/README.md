# TrustDrive Next: Constraint-First Placement

This folder contains the new TrustDrive execution-placement layer. It does
not claim to solve a global optimum. Instead, it implements the paper story:

1. Regionize one driver transaction from the MMIO/IRQ trace.
2. Apply hard correctness constraints first.
3. Choose low-cost placements for the remaining regions.
4. Emit a transaction graph and placement plan for ablation and template work.

The default policy is conservative:

- output-tainted reads use real hardware;
- IRQ events use real hardware observation;
- start/enable/trigger writes are commit barriers;
- unknown MMIO falls back to hardware;
- config writes are batchable before barriers;
- status/control reads use bounded symbolic execution plus validation.

Example:

```sh
python3 -m trustdrive_next \
  --trace proj/nrf5340dk/gpio_led_button/logfiles/trustdrive_trace.jsonl \
  --policy-py proj/nrf5340dk/gpio_led_button/placement_policy.py \
  --out-dir proj/nrf5340dk/gpio_led_button/trustdrive_next_out
```
