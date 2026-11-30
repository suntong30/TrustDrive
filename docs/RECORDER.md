# Recorder environment and regression tests

The portable evaluator in the root README is the recommended starting point.
This document describes the additional legacy stack needed for online recording
and for tests that import angr/avatar2. Hardware setup is in [HARDWARE.md](HARDWARE.md).

## Reference versions

- Linux x86-64; the verified recorder host is Ubuntu 18.04.
- CPython 3.6.9 and the angr family at 8.19.2.4.
- The vendored avatar2 and concolic packages in this repository.
- Vendored QEMU 3.0.0 with the `flex-m33` machine and `m-profile-scs` QMP command.
- Arm GNU Embedded toolchain 9-2020-q2-update for firmware debug/disassembly.
- SEGGER J-Link (the archived environment used 8.22), `pylink-square` 1.4.0.

`requirements/legacy-py36.txt` pins the Python dependencies observed on the
reference host, plus IntelHex 2.3.0 and SciPy 1.5.4 used by the regression tools.
Do not install this legacy lock into the Python environment used to build modern
Zephyr. The native legacy environment was used for validation; rebuilding this
entire environment from public package indexes was not performed during packaging.

On a Python 3.6 host with development headers, libffi and a C/C++ compiler:

```sh
python3.6 -m venv .venv-recorder
. .venv-recorder/bin/activate
python -m pip install pip==21.3.1 setuptools==59.6.0 wheel==0.37.1
python -m pip install -r requirements/legacy-py36.txt
python -m pip install --no-deps --no-build-isolation \
  -e ./angr-8.19.2.4 -e ./avatar2 -e ./concolic
```

Use the vendored source packages: upstream avatar2/QEMU do not contain this
artifact's changes. The angr source already includes the change represented by
`p.patch`; do not apply it twice.

## Build the QEMU fork

On the reference Ubuntu environment:

```sh
sudo apt-get install -y build-essential pkg-config python3 \
  libglib2.0-dev libpixman-1-dev zlib1g-dev
sh artifact/build_qemu.sh
build/arm-softmmu/qemu-system-arm --version
```

The build is out of tree under `build/`. `JOBS` selects parallelism, for example
`JOBS=2 sh artifact/build_qemu.sh`. `PYTHON` selects the configure interpreter.
This build was executed successfully on the reference host. Additional optional
QEMU features depend on available development libraries; the script disables
unneeded graphical and remote-display backends.

## Run all existing Python regressions

From the repository root, with the recorder environment active:

```sh
python -m unittest discover -s tools/tests -v
```

The current suite contains 250 tests. The QEMU SCS bridge test runs the compiled
emulator through a local QMP socket and does not access a board. If the local
QEMU executable has not been built, that test is explicitly skipped. A complete
reference run should report `Ran 250 tests` and `OK`, with no skips.

The suite checks the recorder's bounded symbolic windows, physical-oracle
accounting, failed-capture handling, image-identity preflight, generated-code
input rejection, and archived evidence validators. It includes assertions about
negative outcomes; `OK` does not mean that every historical driver or firmware
run succeeded. The selected exact ELF files and relevant test data are shipped.

## Configure executable locations

The primary nRF5340 recorder entry points use the following lookup order:
explicit environment variable, expected repository-local executable, then
`PATH`.

| Variable | Executable |
| --- | --- |
| `TRUSTDRIVE_QEMU` | This repository's `qemu-system-arm` |
| `TRUSTDRIVE_GDB` | `arm-none-eabi-gdb` |
| `TRUSTDRIVE_OBJCOPY` | `arm-none-eabi-objcopy` |
| `TRUSTDRIVE_OBJDUMP` | `arm-none-eabi-objdump` |
| `TRUSTDRIVE_JLINK_SERIAL` | Probe selector for revision campaign/measurement tools |
| `LAELAPS_JLINK_SERIAL` | Probe selector for direct legacy `driver.py` entry points |

Set both probe variables to the same physical probe. Existing project policies
remain explicit Python manifests; do not apply one device's MMIO map to another.

The helper `dockerbuild.sh` is retained as an historical Laelaps setup script.
It edits system package settings and uses old download paths; the commands in
this document supersede it for this submission.
