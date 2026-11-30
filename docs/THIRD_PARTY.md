# Third-party notices

The repository retains the upstream directory structure so that original
licenses and copyright notices stay with the code.

| Source | Location and license |
| --- | --- |
| Laelaps | Root `LICENSE` (MIT), retaining the original author notice |
| avatar2 | `avatar2/LICENSE` and source notices |
| angr 8.19.2.4 | `angr-8.19.2.4/LICENSE` and source notices |
| QEMU 3.0.0 and its vendored components | `qemu-3.0.0/COPYING`, `COPYING.LIB`, and component notices |
| RIOT MCP47xx subset | `third_party/riot_mcp47xx/LICENSE`; original source headers |
| Copied RIOT/Zephyr driver subjects | Original per-file notices under `revision_experiments/` and `revision_artifacts/upstream/` |

The root MIT license does not relicense third-party components. QEMU is provided
as source; the legacy Arm GNU toolchain and proprietary SEGGER software must be
obtained separately under their respective distribution terms. The exact RIOT
DAC source/header bytes are pinned in `artifact/inputs.json`.
