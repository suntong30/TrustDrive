# TrustDrive

TrustDrive records embedded driver transactions by coordinating QEMU, bounded
symbolic execution, and a physical microcontroller through J-Link. It classifies
MMIO operations, preserves hardware observations and DMA outputs, and uses the
recorded transactions to construct execution-placement plans and restricted
secure replay implementations.

This repository contains the recorder, the modified QEMU/avatar2/angr sources,
placement tools, replay/runtime sources, evaluation programs, and selected
immutable captures. **Start with the portable evaluation below.** It runs offline
after cloning, needs no development board, and produces generated C, test logs,
and a machine-readable result.

## Quick start: evaluate without hardware

Requirements: an x86-64 Linux host, Python 3.6 or newer, and GCC with its C library
headers and AddressSanitizer/UndefinedBehaviorSanitizer runtimes. The reference
host uses Ubuntu 18.04, Python 3.6.9, and GCC 7.5.0. The portable profile uses only
the Python standard library; **no pip installation is required**. Allow about
1 GB of disk space and 1 GB of RAM. Its reference run takes less than one minute;
the elapsed time on your machine is recorded in the result.

On Debian/Ubuntu, install the host prerequisites if needed:

```sh
sudo apt-get update
sudo apt-get install -y python3 build-essential
```

Clone only the current source snapshot to avoid downloading historical toolchain
binaries retained in Git history:

```sh
git clone --depth 1 https://github.com/suntong30/TrustDrive.git
cd TrustDrive
python3 -I -S artifact/evaluate.py --output artifact-results
```

A successful run exits with status 0 and prints:

```text
PASS: .../artifact-results/summary.json
```

`summary.json` must contain `"passed": true`, `"sanitizers": true`, and exit code
0 for every step. The Python test log must report **53 tests, OK, with no skips**.
The bounded-I2C and generated-MPU C tests report **16** and **15** passing cases,
respectively. The SPI/ADC runtime test must also succeed. A missing fixture,
checksum mismatch, compiler error, failed assertion, sanitizer error, or timeout
causes a nonzero exit and a failed summary. Existing result directories are never
overwritten: choose a different `--output` when rerunning.

The optional DAC evaluation additionally records and generates a restricted DAC
adapter, checks **all 65,536 input values**, and independently audits the output:

```sh
python3 -I -S artifact/evaluate.py --dac --output artifact-results-dac
```

The DAC summary must report `65536` for each count in `counts`; its independent
audit must report `passed: true`, `full_input_rows: 65536`, and
`guarded_fault_cases: 12`. This is a digital peripheral model, with zero physical
DAC samples. It does not measure an analog waveform.

Equivalent Make targets are `make evaluate` and
`make evaluate-dac OUT=artifact-results-dac`.

## What the evaluation checks

| Step | Input and check | Output |
| --- | --- | --- |
| Input integrity | SHA-256 verification of the selected corpus | Verified file count in `summary.json` |
| Python regressions | Placement constraints; capture/oracle rejection; pointer evidence; DMA lengths; relocated checkout | `logs/portable-python-tests.log` |
| Placement | The illustrative I2C transaction in `trustdrive_next/examples/` | `placement/placement_plan.json`, transaction graph, and runtime policy |
| MPU generation | Archived paired normal capture, validated trace hashes and physical-completion witnesses | `generated-mpu/generated_mpu.c`, header, and `generation.json` |
| Extension generation | Seven archived MPU/ADC/SPI operation captures | `generated-extensions/` |
| IRQ token extraction | Cache-disabled paired MPU capture with two observed completion phases | `generated-irq/` |
| C runtime checks | Simulated MMIO; invalid arguments, live outputs, partial DMA, errors, bounded waits, and quarantine | Three compiled/executed host tests with ASan and UBSan |
| Emitted-code compilation | Extension wrappers and IRQ token translation units | GCC-checked object files |
| Optional DAC | Unmodified vendored RIOT source, generated adapter, full input domain and fault outcomes | `dac/exhaustive.csv`, `summary.json`, and `independent_audit.json` |

Results are written to the requested output directory. `results.csv` lists the
exit status and elapsed time of each step; `logs/` contains complete output.
`summary.json` records interpreter/platform details, source hashes, and the input
manifest hash. The runner invokes Python with `-I -S`, so it cannot accidentally
use the author's editable installations or user site packages.

The default placement costs are abstract units, not measured microseconds. The
example is an illustrative trace. Successful regeneration from a recorded
physical capture is **offline reprocessing of archived evidence**, not a new
physical measurement. The host suite does not contact, flash, or reset a board.

## Repository map

| Path | Purpose |
| --- | --- |
| `concolic/concolic/peripheral.py` | MMIO interception, hardware/symbolic execution, validation, DMA synchronization |
| `concolic/concolic/placement.py` | Online classification, placement policy, buffered writes, region tracking, trace statistics |
| `concolic/concolic/symbolic_budget.py` | Shared block/time budgets for symbolic windows |
| `trustdrive_next/` | Offline transaction regionization and constraint-first placement |
| `proj/nrf5340dk/` | Recorder entry points, board policies, source snapshots, and exact fixture firmware |
| `avatar2/`, `angr-8.19.2.4/`, `qemu-3.0.0/` | Vendored execution dependencies, including TrustDrive changes |
| `tools/generate_*.py` | Capture recognizers and restricted code/token emitters |
| `revision_runtime/` | Bounded I2C, ADC/SPI runtime, and TF-M integration sources |
| `revision_experiments/` | Additional sensor, camera, DAC, DMA, and runtime evaluation sources |
| `revision_artifacts/` | Selected original captures, firmware and evidence consumed by tests |
| `revision_artifacts/upstream/` | Archived replay templates and secure driver source snapshots |
| `tools/tests/` | Full recorder/evidence regression suite; requires the legacy Python environment |
| `artifact/` | Portable evaluator, checksum manifest, and extra artifact tests |
| `third_party/riot_mcp47xx/` | Exact RIOT DAC source subset and its license |

See [the source and evidence scope](docs/SCOPE.md) for the relationship between
the recorder, historical templates, and revision backends.

## Run individual stages

All commands below run at the repository root and require only Python:

```sh
python3 -m trustdrive_next \
  --trace trustdrive_next/examples/i2c_transaction.jsonl \
  --out-dir artifact-results-placement

python3 tools/generate_guarded_mpu.py \
  --case-dir revision_artifacts/mpu6050_campaign/20260915T082135Z/normal-r01 \
  --output-dir artifact-results-mpu

python3 tools/generate_extension_wrappers.py \
  revision_artifacts/extensions/20261016T060245Z_native_extensions/recording_20261016T061617Z \
  --output artifact-results-extensions

python3 tools/generate_mpu_irq_tokens.py \
  revision_artifacts/mpu6050_campaign/20261016T063229Z/normal-r01 \
  --output artifact-results-irq
```

The generators deliberately reject unsupported or inconsistent transactions.
They do not embed observed sensor values in the emitted implementation.
The MPU polling wrapper supports address `0x68`, register `0x3b`, and a 14-byte
read; error guards and hardware initialization are supplied runtime code.

## Live recording and hardware evaluation

The online recorder uses the legacy Python 3.6/angr 8.19.2.4 environment, this
repository's QEMU fork, the Arm toolchain, J-Link, and matching firmware on an
nRF5340 DK. Hardware rebuilding additionally needs the pinned Zephyr/TF-M source
environment and Zephyr SDK 0.17.0. These dependencies are separate from the
portable evaluation.

- [Recorder installation and full regression suite](docs/RECORDER.md)
- [Board setup, firmware builds, and hardware runs](docs/HARDWARE.md)
- [Validation performed on this submission](artifact/VALIDATION.md)

The hardware instructions document environment variables for tool locations and
probe selection. The primary recorder entry points resolve tools from this
checkout or `PATH`; they no longer require `/home/user/avatar2/Laelaps`.

## Container option

The root Dockerfile packages the portable profile, not the live recorder:

```sh
docker build -t trustdrive-artifact .
mkdir -p artifact-results-container
docker run --rm -v "$PWD/artifact-results-container:/results" \
  trustdrive-artifact --dac --output /results/run
```

Building the image needs network access to Debian and the image registry; running
the evaluator does not. Container build/execution was not exercised on the
submission host, which has no Docker installation. The native commands above
are the directly verified reproduction path.

## Troubleshooting

- **Output directory already exists:** choose a fresh `--output`; preserve the
  failed run's logs for inspection.
- **Missing or modified evaluation input:** restore that file from the same Git
  commit. Do not edit `artifact/inputs.json` to make altered evidence pass.
- **ASan or GCC unavailable:** install the compiler runtimes. `--no-sanitizers`
  can diagnose a host limitation, but records reduced validation and is not the
  reference evaluation profile.
- **Import errors in `tools/tests/`:** use the legacy environment documented in
  `docs/RECORDER.md`. The portable profile intentionally has no such dependencies.
- **Recorder fails to start QEMU:** build the vendored fork and set
  `TRUSTDRIVE_QEMU`; an upstream system QEMU lacks `flex-m33` and `m-profile-scs`.
- **Cannot connect to the board:** verify J-Link access, probe serial, USB device
  permissions, board wiring, and that the flashed binary matches the selected
  project. Do not interpret a connection failure as a validated driver result.

## Attribution and licenses

TrustDrive builds on Laelaps and avatar2. The existing [MIT license](LICENSE)
and original copyright notice are retained. Vendored dependencies and copied
driver files retain their own notices and licenses; see
[third-party notices](docs/THIRD_PARTY.md). Preinstalled compiler distributions,
Python caches, board flash backups, and private manuscript/review drafts are not
part of this source submission.
