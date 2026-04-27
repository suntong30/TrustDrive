#!/usr/bin/env python
# -*- coding: utf-8 -*-

from avatar2 import *
import time
import sys
sys.setrecursionlimit(100000)
import logging

import concolic.utils as utils
import concolic.peripheral as peripheral

import random
from datetime import datetime

# 获取当前日期时间
current_datetime = datetime.now()

# 将日期时间转换为字符串
datetime_str = current_datetime.strftime('%Y-%m-%d %H:%M:%S')
# proj specific settings
RAM_START = 0x20000000
RAM_SIZE = 0x80000
RAM_FILE = {'start': RAM_START, 'size': RAM_SIZE,
            'file': "/dev/shm/SHM.0." + format(RAM_SIZE, '#04x')
            }

sample = './zephyr.bin'
OUT_DIR = f"./logfiles/{datetime_str}"
QEMU_PATH = "/home/user/avatar2/Laelaps/build/arm-softmmu/qemu-system-arm"
GDB_EXECUTABLE_PATH = "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-gdb"
ROM_START=0x0
ROM_SIZE=0x100000
ROM_FILE = {'start': ROM_START, 'size': ROM_SIZE,
            'file': sample, 'alias': None}
# binary starts at LOAD_OFFSET
LOAD_OFFSET=0x0
RAW_BIBARY=True
# RAW_BIBARY=False

DEBUG_PORT = 0x4006a007

__aeabi_uldivmod = 0x379b
stopHooks = {__aeabi_uldivmod}


__assertion_failed = 0x22a1
ASSERT_FUNC = {__assertion_failed}

# FIXPERIPHERALV = {0x4006a004:0x80}
FIXPERIPHERALV = {}


logger = logging.getLogger('app')
logger.setLevel(logging.DEBUG)
fh = logging.FileHandler(filename="./logfiles/laelaps.txt",mode='a')

ROM = bytearray()

if __name__ == "__main__":
    # Create avatar instance with custom output directory
    avatar = Avatar(arch=archs.arm.ARM_CORTEX_M3, output_directory=OUT_DIR)
    # Add Jlink target
    logger.debug("[+] Creating the JLinkTarget")
    jlink = avatar.add_target(JLinkTarget)
    jlink.device='NRF5340_XXAA_APP'
    jlink.interface="swd"


    # Add QEMU target
    logger.debug("[+] Creating the QEMUTarget")
    qemu = avatar.add_target(QemuTarget, 
                              name='qemu',
                              gdb_port=1236, 
                              gdb_executable=GDB_EXECUTABLE_PATH,
                              firmware=sample, 
                              cpu_model="cortex-m33",
                              qmp_port=33350,
                              executable=QEMU_PATH,
                              raw=RAW_BIBARY,
                              interval = 10)

    logger.debug("[+] Creating the AngrTarget")
    angr = avatar.add_target(AngrTarget, binary=sample, ram_file=RAM_FILE, name='angr', \
            load_options={'main_opts': {'backend':'blob', 'custom_arch':'ARM', \
                                        'custom_base_addr': LOAD_OFFSET, 'custom_entry_point': 0x1001}})

    with open(sample, "rb") as binary_file:
        # Read the whole file at once
        ROM = binary_file.read()

    # add memory
    print("ROM:", ROM_FILE['start'], ROM_FILE['size'])
    print("RAM", RAM_FILE['start'], RAM_FILE['size'])
    ram  = avatar.add_memory_range(RAM_FILE['start'], RAM_FILE['size'], name='ram',
                                   permissions='rw-')
    rom  = avatar.add_memory_range(ROM_FILE['start'], ROM_FILE['size'], name='rom',
                                   file=sample,
                                   permissions='r-x', alias = ROM_FILE['alias'])

    perips = []
    IgnorePeripheralList = {
        "peripheral":            (0x50000000, 0x00020000),
        "GPIO":                  (0x50842500, 0x1000),
        "nvic":                  (0xe000e100, 0x1000),
    }
    for name, addr in IgnorePeripheralList.items():
        _perip = avatar.add_memory_range(addr[0], addr[1], name=name, emulate=peripheral.IgnorePeripheral,
                                rom=ROM, rom_offset=ROM_START, stopHooks = stopHooks,
                                qemu_target=qemu, angr_target=angr, alg = utils.Alg_Enum.Explore_Single_Explore_All,
                                asserts = ASSERT_FUNC,
                                fixedPeriV = FIXPERIPHERALV,
                                debug_port=DEBUG_PORT,
                                forward_depth=300,
                                depth=200,
                                his=3000,
                                jlink_target=jlink,
                                is_use_real=True,
                                permissions='rw-')
        perips.append(_perip)


    auxiliary_function_addresses =  ['0x00000484', '0x00000496', '0x000004bc', '0x000004cc', '0x000004dc', '0x000004ee', '0x000004fa']
    for i, _addr in enumerate(auxiliary_function_addresses):
        auxiliary_function_addresses[i] = int(_addr, 16)
    print(auxiliary_function_addresses)
    # start
    logger.debug("[-] PLEASE RESET NRF5340DK")
    time.sleep(2)
    logger.debug("[+] Initializing the targets")
    
    try:
        avatar.init_targets()
    except Exception as e:
        print(e)
        avatar.shutdown()
        exit(0)
    logger.debug("[+] CONTROL JLINK")
    
    try:
        # jlink.reset()
        jlink.stop()
        # entry pointer
        jlink.set_breakpoint(auxiliary_function_addresses[2])
        jlink.cont()
        jlink.wait()
    except Exception as e:
        print(e)
    logger.debug("[+] Sync data")
    avatar.transfer_state(jlink, qemu, synced_ranges=[ram])
    avatar.transfer_state(jlink, qemu, synced_ranges=[perips[0]])
    # avatar.transfer_state(jlink, qemu, synced_ranges=[perips[1]])
    avatar.transfer_state(jlink, qemu, synced_ranges=[perips[-1]])

    logger.debug("[+] Running in QEMU until a peripherial is accessed")
    for _addr in auxiliary_function_addresses[1:]:
        logger.debug(f"[-] Next breakpoints: {hex(_addr)}")
        qemu.set_breakpoint(_addr)
        qemu.cont()
        qemu.wait()


    while True:
        pass
    avatar.shutdown()

