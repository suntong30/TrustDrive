#!/bin/sh
# Build the vendored QEMU fork that implements flex-m33 and m-profile-scs.
set -eu
TD_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
TD_BUILD=${1:-"$TD_ROOT/build"}
mkdir -p "$TD_BUILD"
cd "$TD_BUILD"
"$TD_ROOT/qemu-3.0.0/configure" --python="${PYTHON:-python3}" \
  --target-list=arm-softmmu --disable-vnc --disable-curses --disable-sdl \
  --disable-hax --disable-rdma --enable-debug
make -j"${JOBS:-4}"
