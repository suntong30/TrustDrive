"""Locate recorder tools without depending on the author's home directory."""
import os
from pathlib import Path
import shutil

ROOT = Path(__file__).resolve().parents[2]


def executable(variable, relative, command):
    override = os.environ.get(variable)
    if override:
        return os.path.expanduser(override)
    bundled = ROOT / relative
    if bundled.is_file():
        return str(bundled)
    return shutil.which(command) or command


QEMU = executable('TRUSTDRIVE_QEMU', 'build/arm-softmmu/qemu-system-arm', 'qemu-system-arm')
ARM_GDB = executable('TRUSTDRIVE_GDB', 'gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-gdb', 'arm-none-eabi-gdb')
ARM_OBJCOPY = executable('TRUSTDRIVE_OBJCOPY', 'gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-objcopy', 'arm-none-eabi-objcopy')
ARM_OBJDUMP = executable('TRUSTDRIVE_OBJDUMP', 'gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-objdump', 'arm-none-eabi-objdump')
