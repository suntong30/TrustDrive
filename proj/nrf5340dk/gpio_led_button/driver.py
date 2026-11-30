#!/usr/bin/env python
# -*- coding: utf-8 -*-
from concolic.paths import QEMU, ARM_GDB

from avatar2 import *

import sys
sys.setrecursionlimit(100000)
import logging
import importlib.util
import os
import time

import concolic.utils as utils
import concolic.peripheral as peripheral


def load_placement_policy():
    default_policy = "./trustdrive_next_out/runtime_policy.py"
    policy_path = os.environ.get("TRUSTDRIVE_POLICY_PY", default_policy)
    if os.path.exists(policy_path):
        spec = importlib.util.spec_from_file_location("trustdrive_runtime_policy", policy_path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        return module.PLACEMENT_POLICY
    from placement_policy import PLACEMENT_POLICY
    return PLACEMENT_POLICY


PLACEMENT_POLICY = load_placement_policy()

import random
from datetime import datetime

# ��ȡ��ǰ����ʱ��
current_datetime = datetime.now()

# ������ʱ��ת��Ϊ�ַ���
datetime_str = current_datetime.strftime('%Y-%m-%d %H:%M:%S')
# proj specific settings
RAM_START = 0x20000000
RAM_SIZE = 0x80000
RAM_FILE = {'start': RAM_START, 'size': RAM_SIZE,
            'file': "/dev/shm/SHM.0." + format(RAM_SIZE, '#04x')
            }

sample = './zephyr.bin'
OUT_DIR = f"./logfiles/{datetime_str}"
TRACE_FILE = os.environ.get("TRUSTDRIVE_TRACE_FILE", os.path.join(OUT_DIR, "trustdrive_trace.jsonl"))
QEMU_PATH = QEMU
GDB_EXECUTABLE_PATH = ARM_GDB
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
PLACEMENT_POLICY = dict(PLACEMENT_POLICY)
PLACEMENT_POLICY.setdefault("trace_file", TRACE_FILE)

if __name__ == "__main__":
    # Create avatar instance with custom output directory
    avatar = Avatar(arch=archs.arm.ARM_CORTEX_M3, output_directory=OUT_DIR)
    # Add Jlink target
    logger.debug("[+] Creating the JLinkTarget")
    jlink = avatar.add_target(JLinkTarget)
    jlink.serial = int(os.environ.get("LAELAPS_JLINK_SERIAL", "1050037842"))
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
        "GPIO":                  (0x50800000, 0x01000000),
    }
    for name, addr in IgnorePeripheralList.items():
        _perip = avatar.add_memory_range(addr[0], addr[1], name=name, emulate=peripheral.IgnorePeripheral,
                                rom=ROM, rom_offset=ROM_START, stopHooks = stopHooks,
                                qemu_target=qemu, angr_target=angr, alg = utils.Alg_Enum.Explore_Single_Explore_All,
                                asserts = ASSERT_FUNC,
                                fixedPeriV = FIXPERIPHERALV,
                                debug_port=DEBUG_PORT,
                                forward_depth=30,
                                depth=20,
                                his=3000,
                                jlink_target=jlink,
                                is_use_real=True,
                                placementPolicy=PLACEMENT_POLICY,
                                trace_file=TRACE_FILE,
                                permissions='rw-')
        perips.append(_perip.python_peripheral)


    auxiliary_function_addresses = [0x00000480, 0x00000492, 0x000004a4, 0x000004cc]
    
    # start
    logger.debug("[+] Initializing the targets")
    try:
        avatar.init_targets()
    except Exception as e:
        print(e)
        avatar.shutdown()
        exit(0)
    try:
        jlink.reset(halt=True)
        # entry pointer
        jlink.set_breakpoint(auxiliary_function_addresses[0])
        jlink.cont()
        jlink.wait()
    except Exception as e:
        print(e)
    logger.debug("[+] Sync data")
    avatar.transfer_state(jlink, qemu, synced_ranges=[ram])
    qemu.write_register('pc', auxiliary_function_addresses[0])
    # avatar.transfer_state(jlink, qemu, synced_ranges=[perips[0]])

    logger.debug("[+] Running in QEMU until a peripherial is accessed")
    for _addr in auxiliary_function_addresses[1:]:
        logger.debug(f"[-] Next breakpoints: {hex(_addr)}")
        qemu.set_breakpoint(_addr)
        qemu.cont()
        qemu.wait()
        for p in perips:
            p.end_transaction(reason="breakpoint_%#x" % _addr)
    logger.debug("[+] End")
    for p in perips:
        p.end_transaction(reason="driver_end")

    if os.environ.get("LAELAPS_KEEP_ALIVE", "").strip() in {"1", "true", "True", "yes", "on"}:
        while True:
            time.sleep(1)
    avatar.shutdown()
