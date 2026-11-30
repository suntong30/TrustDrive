#!/bin/bash
set -euo pipefail

REMOTE_HOST="${TRUSTDRIVE_REMOTE_HOST:-user@192.168.235.134}"
REMOTE_BUILD_DIR="${TRUSTDRIVE_REMOTE_BUILD_DIR:-/home/user/zephyrproject/build/zephyr}"
OBJDUMP="${TRUSTDRIVE_OBJDUMP:-/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-objdump}"

rm -f zephyr.elf zephyr.bin zephyr.asm
scp "${REMOTE_HOST}:${REMOTE_BUILD_DIR}/zephyr.elf" .
scp "${REMOTE_HOST}:${REMOTE_BUILD_DIR}/zephyr.bin" .
"${OBJDUMP}" -d zephyr.elf -m arm > zephyr.asm
./extract.py
