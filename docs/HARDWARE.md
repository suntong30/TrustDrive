# Hardware evaluation

The portable evaluation is self-contained. New physical measurements need the
hardware and separate build/debug environments below. Hardware experiments were
not rerun while packaging this submission; archived measurements are inputs,
not newly measured results. The local firmware builder is provided for
reproduction but was not exercised against a fresh Zephyr workspace here.

## Equipment and configuration

- Nordic nRF5340 DK, application core, with its on-board J-Link probe.
- A 3.3 V MPU6050 module at I2C address `0x68` (AD0 low), common ground,
  SDA on **P1.02**, and SCL on **P1.03**, with suitable I2C pull-ups.
- USB access to the probe and both UART interfaces. Revision runners currently
  use `/dev/ttyACM0` and `/dev/ttyACM1` at 115200 baud; adjust the paths if the
  operating system assigns different devices.
- SEGGER J-Link Commander and the Python packages in the recorder environment.
- For the SPI extension: the DK's flash interface and the pin assignments in
  `revision_runtime/extension_io.c`. The ADC extension samples internal VDD.

Use one exclusive debugger connection at a time. Board runners acquire a local
lock, save/verify application flash, and attempt restoration after each campaign.
They do program or reset the board. Keep the verified backup and logs until the
run is complete. These evaluation images intentionally expose fault tests.

Set the probe identifier explicitly (replace the example with the serial shown
by your own J-Link installation):

```sh
export TRUSTDRIVE_JLINK_SERIAL=YOUR_PROBE_SERIAL
export LAELAPS_JLINK_SERIAL="$TRUSTDRIVE_JLINK_SERIAL"
```

## Pinned firmware environment

The included build provenance records the following source revisions:

| Dependency | Revision |
| --- | --- |
| Zephyr | `9f93dede369c365c68b5618844e3d31e35327bc2` |
| Trusted Firmware-M | `a11cd27905aecc4416cfc85552bfc3b997375056` |
| Nordic HAL | `cb7600a1be4c8b177867e6d463729c07dd3f6d73` |
| Zephyr SDK | `0.17.0`, Arm compiler `12.2.0` |

The historical Zephyr and TF-M trees contained local changes. Their exact patch
logs are included under
`revision_artifacts/extensions/20261016T191120Z_onchip_dma_attacks_stop/`.
Reproduce those changes in a fresh workspace before expecting equivalent builds.
In particular, TF-M platform security attribution is part of the environment.
Some logs also include unrelated sample changes; they are retained as provenance.

Install the system dependencies and a suitable Python environment for this
Zephyr revision. The [official Zephyr setup guide](https://docs.zephyrproject.org/latest/develop/getting_started/index.html)
explains the host tools and west workflow; its current version requirements
describe current Zephyr, so use this artifact's pinned source revision rather
than silently updating to the latest source. Obtain SDK 0.17.0 from its
[official release](https://github.com/zephyrproject-rtos/sdk-ng/releases/tag/v0.17.0)
and install the `arm-zephyr-eabi` toolchain following that release's instructions.

Example source setup from an environment with west installed:

```sh
export TD_REPO="$PWD"
west init -m https://github.com/zephyrproject-rtos/zephyr \
  --mr 9f93dede369c365c68b5618844e3d31e35327bc2 ../trustdrive-zephyr
cd ../trustdrive-zephyr
west update
west zephyr-export
python -m pip install -r zephyr/scripts/requirements.txt

git -C modules/tee/tf-m/trusted-firmware-m checkout a11cd27905aecc4416cfc85552bfc3b997375056
git -C modules/hal/nordic checkout cb7600a1be4c8b177867e6d463729c07dd3f6d73

export TD_PATCHES="$TD_REPO/revision_artifacts/extensions/20261016T191120Z_onchip_dma_attacks_stop"
git -C zephyr apply --check "$TD_PATCHES/zephyr-patch.log"
git -C zephyr apply "$TD_PATCHES/zephyr-patch.log"
git -C modules/tee/tf-m/trusted-firmware-m apply --check "$TD_PATCHES/tfm-patch.log"
git -C modules/tee/tf-m/trusted-firmware-m apply "$TD_PATCHES/tfm-patch.log"

export ZEPHYR_BASE="$PWD/zephyr"
export ZEPHYR_SDK_INSTALL_DIR=/absolute/path/to/zephyr-sdk-0.17.0
cd "$TD_REPO"
```

Use a fresh workspace for the checkout/apply commands. If `git apply --check`
fails, stop and inspect the source revision; do not discard the patch or record
an unpatched build as equivalent. The full upstream SDK/module trees are not
vendored in this repository.

## Generate and build the bounded MPU service

First generate the wrapper using the root README command, producing
`artifact-results-mpu`. Then run the local builder in the Zephyr Python
environment (CMake and Ninja must be available):

```sh
python artifact/build_firmware.py \
  --source-root revision_runtime \
  --application tfm_probe \
  --generated artifact-results-mpu \
  --output artifact-results-mpu-build \
  --cmake=-DTD_MPU_SAMPLE_PROBE=ON \
  --cmake=-DTD_POINTER_PROBE=ON \
  '--cmake=-DTD_GENERATED_MPU_DIR={source}/generated'
```

The default board is `nrf5340dk/nrf5340/cpuapp/ns`. The builder copies source and
generated code into `sources/`, records upstream commits and diffs, runs CMake
and Ninja, and hashes the resulting ELF/HEX files in `build.json`. It does not
connect to a board or flash firmware. Build failures remain visible in that
manifest and the step logs.

Return to the recorder/debugger Python environment before using measurement
tools. Preflight first, without opening the probe:

```sh
python tools/run_tfm_probe.py \
  --artifacts artifact-results-mpu-build \
  --sources artifact-results-mpu-build/sources \
  --mpu-sample --pointer-probe --preflight-only
```

For an actual physical run with the stated board and wiring:

```sh
python tools/run_tfm_probe.py \
  --artifacts artifact-results-mpu-build \
  --sources artifact-results-mpu-build/sources \
  --mpu-sample --pointer-probe --repeat 3
```

Preserve the fresh run directory, its manifest, UART data, RAM evidence and
restore logs. The preflight checks source/binary provenance and expected memory
layout; it must not be bypassed to make an incompatible image run. The source
profile uses TF-M IPC with isolation level 1 and excludes crypto/storage/BL2;
this is the evaluation profile, not a production security configuration.

## Build extension and IRQ backends

After generating `artifact-results-extensions` or `artifact-results-irq` as in
the root README:

```sh
python artifact/build_firmware.py \
  --source-root revision_runtime --application tfm_extensions \
  --generated artifact-results-extensions \
  --output artifact-results-extensions-build \
  '--cmake=-DTD_GENERATED_DIR={source}/generated'

python artifact/build_firmware.py \
  --source-root revision_runtime --application tfm_irq \
  --generated artifact-results-irq \
  --output artifact-results-irq-build \
  '--cmake=-DTD_GENERATED_DIR={source}/generated'
```

`tools/run_extension_image.py` and `tools/run_irq_revision.py` consume these
build directories. Read each tool's `--help` before selecting operations or
stress counts. The IRQ CMake option `TD_IRQ_POLLING=1` selects the matched
polling ablation; build it into a separate output directory. Compile success is
not hardware validation, and the emitted normal tokens do not synthesize the
error policy or arbitrary interrupt races.

## Record a new transaction

Install/build the recorder stack as in [RECORDER.md](RECORDER.md). Use the
project's exact `zephyr.bin` and `zephyr.elf`, and ensure that the attached board
contains that same image. The campaign scripts check image identity before
crediting a recording. The shipped project firmware is the pinned evaluation
input; `main.c` alone is not a complete reconstruction of its original build.

From the repository root:

```sh
export TD_REPO="$PWD"
export TRUSTDRIVE_QEMU="$TD_REPO/build/arm-softmmu/qemu-system-arm"
export TRUSTDRIVE_GDB=/absolute/path/to/arm-none-eabi-gdb
export TRUSTDRIVE_OBJCOPY=/absolute/path/to/arm-none-eabi-objcopy
export TRUSTDRIVE_OBJDUMP=/absolute/path/to/arm-none-eabi-objdump

cd proj/nrf5340dk/mpu6050_trustdrive
TRUSTDRIVE_OUT_DIR="$TD_REPO/artifact-results-new-recording" \
TRUSTDRIVE_CAPTURE_MODE=polling \
TRUSTDRIVE_POLLING_IRQ_BRIDGE=1 \
TRUSTDRIVE_QEMU_WAIT_S=60 \
LAELAPS_JLINK_RESET=1 \
python driver.py
```

The driver resolves transaction and IRQ-handler boundaries from the ELF. The
polling bridge invokes the observed handler against physical pending events;
it is not a native instruction/IRQ-race trace. Do not use `LAELAPS_NO_JLINK=1`
and then describe the output as hardware-grounded.

The output includes `trustdrive_trace.jsonl` and capture metadata. To feed a
restricted generator, collect its required paired native/recorder case with
the appropriate campaign tool; a standalone trace is not enough to satisfy the
generator's physical-oracle checks. `tools/mpu6050_campaign.py --help` and
`tools/gpio_campaign.py --help` describe the supported case sets.
