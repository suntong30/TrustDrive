# Source and evidence scope

This is a source artifact assembled from the available TrustDrive development
workspace. The selected fixtures are sufficient for the documented portable
evaluation and full Python regression suite. They are not a complete archive of
all historical campaigns or every dataset used by the paper.

## Implementation boundaries

| Component | What is included | Boundary |
| --- | --- | --- |
| Online recorder | Current MMIO interception, hardware observation, validation, batching, bounded symbolic execution, and board scripts | Requires the modified legacy execution stack and physical board for new recordings |
| Offline placement | Regionization, correctness constraints and local cost choices | Does not compute a global optimum; default costs are abstract |
| Historical secure replay | Available original templates and secure-source snapshots under `revision_artifacts/upstream/` | A complete historical general-purpose IRQ-causal generator has not been recovered from this workspace |
| MPU/ADC/SPI polling generation | Strict recognizers and generated wrappers with input/output provenance | Supports declared normal transaction shapes and supplied manual bounded runtimes |
| MPU IRQ tokens | Two normal physical-completion phases, source frame indices, generated constants, and TF-M runtime | Platform integration and error policy are supplied code; recorded ISR frames were host-invoked |
| Sensor/camera/DAC extensions | Current evaluation sources and selected model/CPU fixtures | Modeled inputs and CPU execution do not establish physical sensor calibration, analog behavior, or camera capture |

Successful host tests do not establish whole-driver path completeness, arbitrary
IRQ-race coverage, continuous-DMA support, or production deployment safety. The
test images include privileged fault-injection operations for evaluation.

## Evidence handling

`artifact/inputs.json` lists SHA-256 hashes of the shipped fixtures. Original
JSON metadata is preserved byte for byte, including old absolute source paths,
probe identifiers, source hashes, and outcomes. These strings describe the
recording environment. They are not prerequisites for reading the local corpus.
The extension generator relocates only a direct child of the same named
campaign and then checks the local trace, manifest, and oracle data.

Passing archived traces, negative/fault traces, and simulated results remain
distinct. Historical source hashes can differ from current submission hashes
because portable path handling, packaging, and evaluation entry points were
added. The evaluator records current code hashes; it does not rewrite old
provenance to pretend the captures were made with these edits.

Some older scripts in `tools/` reconstruct historical aggregate reports. Their
required campaigns, author VM, paper PDFs, or complete original result archives
may not be present. The supported self-contained evaluation commands are those
in the root README. No historical paper table or hardware timing result is
claimed to have been freshly reproduced by the portable suite.

## How to assess a run

1. Check `summary.json`: all steps must succeed and sanitizers must be enabled.
2. Inspect generator provenance and compare the emitted files with their hashes.
3. Inspect Python tests that mutate traces, DMA lengths, pointers, completion
   events, and validation evidence; these must be rejected.
4. Inspect the C tests' timeout, error, partial-transfer and quarantine behavior.
5. For `--dac`, inspect the exhaustive CSV and the independent audit, including
   the recorded source API failure behavior.
6. Treat new board measurements as separate runs with their own firmware,
   source, configuration, physical setup, and raw-data provenance.
