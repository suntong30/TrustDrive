# Submission validation

Validation date: **2026-11-30 UTC**.

The portable evaluation was run from an exported Git index in a fresh directory
whose name contains spaces, using `python3 -I -S`. The export contained the
submission's files, without the original worktree, downloaded toolchains,
editable package installations, or build outputs. Python's isolated mode and
disabled site loading prevented the portable subprocesses from using the
reference host's third-party Python packages.

## Executed checks

| Check | Result |
| --- | --- |
| Shipped input checksums | 1,372 files verified |
| Portable Python suite | 53 tests passed; no skips |
| Placement, MPU wrappers, extension wrappers, IRQ tokens | Generated successfully |
| Bounded I2C runtime | 16 host-model cases passed with ASan/UBSan |
| Generated MPU runtime | 15 host-model cases passed with ASan/UBSan |
| SPI/ADC runtime | Invalid-request, live-output, partial-DMA, timeout and quarantine checks passed with ASan/UBSan |
| Generated extension/IRQ C | Compiled with `-Wall -Wextra -Werror` |
| Exhaustive digital DAC model | All 65,536 values passed source/generated, readback, power-state and trace comparisons |
| Independent DAC audit | Passed; 65,536 rows and 12 guarded fault cases checked |
| Altered-input negative test | Checksum failure returned exit 1 before any evaluation step ran |
| Vendored QEMU build | Built from submitted sources on the reference host |
| Full legacy Python suite | 250 tests passed; no skips, including the QEMU SCS bridge test |

The complete portable run with DAC took approximately **3.44 seconds** on this
host. This is an evaluation wall time, not an embedded driver performance
measurement. The full legacy suite took approximately **7.29 seconds**.

Reference host: Linux x86-64, Ubuntu 18.04, Python 3.6.9, GCC 7.5.0. Legacy
tests used the reference host's installed dependency versions and the submitted
angr/avatar2/concolic source directories. IntelHex 2.3.0 and SciPy 1.5.4 were
installed into a separate test dependency directory. The legacy suite emits a
pre-existing interpreter-shutdown warning for an open debug log; no test fails.

## Retained validation output

- [Portable run summary](reference-results/portable-summary.json)
- [Portable step statuses](reference-results/portable-steps.csv)
- [Portable Python test log](reference-results/portable-python-tests.log)
- [DAC independent audit](reference-results/dac-audit.json)
- [Checksum rejection check](reference-results/tamper-check.json)
- [Full legacy Python test log](reference-results/legacy-python-tests.log)
- [QEMU build log](reference-results/qemu-build.log)
- [Expected generated C and headers](reference-results/expected-generated/)

Reference metadata retains the actual local paths of the validation run.
Fresh `generation.json` files will differ in paths and elapsed times. Compare
generated source/header bytes and their hashes, not those environment-dependent
metadata fields. New results must be generated into a separate output directory.

## Not executed during submission preparation

Docker image build/run, a fresh installation of the complete legacy environment,
a fresh Zephyr/TF-M SDK build, and new physical board measurements were not
performed. The local firmware builder's CLI/preflight interface was inspected;
its end-to-end build remains dependent on the hardware build environment.
The portable suite does not establish whole-paper reproduction, new physical
coverage, production readiness, or physical DAC/camera behavior.
