#!/usr/bin/env python

from avatar2 import *
import sys
sys.setrecursionlimit(100000)
import logging
import concolic.utils as utils
import concolic.peripheral as peripheral

import random

RAM_START = 0x20000000
RAM_SIZE = 0x80000
RAM_FILE = {'start': RAM_START, 'size': RAM_SIZE,
            'file': "/dev/shm/SHM.2." + format(RAM_SIZE, '#04x')
            }

sample = './zephyr.bin'
name = "nrf5340_blink"
OUT_DIR = f"./logfiles_{name}/myavatar"
QEMU_PATH = "/home/user/avatar2/Laelaps/build/arm-softmmu/qemu-system-arm"
GDB_EXECUTABLE_PATH = "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-gdb"
ROM_START=0x0
# ROM_SIZE= 0x100000
ROM_SIZE= 1024 * 1024
ROM_FILE = {'start': ROM_START, 'size': ROM_SIZE,
            'file': sample, 'alias': None}
# binary starts at LOAD_OFFSET
LOAD_OFFSET=0x0
RAW_BIBARY=False
# RAW_BIBARY=True

DEBUG_PORT = 0x4006a007

logger = logging.getLogger('app')
logger.setLevel(logging.DEBUG)

stopHooks = {}

__assertion_failed = 0x6fd
ASSERT_FUNC = {__assertion_failed}
FIXPERIPHERALV = {
        0x50005000 + 0x614:0x1
        }
from os.path import abspath 
from avatar2.peripherals import AvatarPeripheral

ROM = bytearray()

def test():
    import pylink
    device = "NRF5340_XXAA_APP"
    interface = "swd"
    jlink = pylink.JLink()
    jlink.open(serial_no=None)
    jlink.set_tif(pylink.enums.JLinkInterfaces.SWD)
    jlink.connect(device, verbose=True)
    jlink.ir_len()
    

if __name__ == "__main__":
    firmware = abspath('./zephyr.bin')
    
    avatar = Avatar(arch=ARM_CORTEX_M3, output_directory=OUT_DIR)

    logger.info("[+] Creating the QEMUTarget")
    jlink_test = avatar.add_target(JLinkTarget)
    jlink_test.device='NRF5340_XXAA_APP'
    jlink_test.interface="swd"
    # avatar.load_plugin("arm.armv7m_interrupts")
    qemu = avatar.add_target(QemuTarget, 
                             gdb_port=1236, 
                             gdb_executable=GDB_EXECUTABLE_PATH, 
                             executable=QEMU_PATH, 
                             cpu_model="cortex-m33",
                             entry_address=0x00000164,
                             qmp_port=33350,
                             name='qemu',
                             firmware=sample,
                             raw = RAW_BIBARY,
                             interval = 10
                             )

    logger.info("[+] Creating the AngrTarget")
    angr = avatar.add_target(AngrTarget, binary=sample, ram_file=RAM_FILE, name='angr', \
            load_options={'main_opts': {'backend':'blob', 'custom_arch':'ARM', \
                                        'custom_base_addr': LOAD_OFFSET, 'custom_entry_point': 0x1001}})
    with open(sample, "rb") as binary_file:
        # Read the whole file at once
        ROM = binary_file.read()

    # add memory
    print(ROM_FILE['start'], ROM_FILE['size'])
    print(RAM_FILE['start'], RAM_FILE['size'])
    rom  = avatar.add_memory_range(ROM_FILE['start'], ROM_FILE['size'], name='flash', file=firmware, permissions='rwx')
    ram  = avatar.add_memory_range(RAM_FILE['start'], RAM_FILE['size'], name='ram', permissions='rwx')
    network_flash = 0x01000000
    network_flash_size = 256 * 1024
    network_raw = 0x21000000
    network_raw_size = 64 * 1024

    perips = []
    IgnorePeripheralList = {
            # "user_information":      (0x20080000, 0x1000),
            "peripheral":            (0x50000000, 0x00020000),
            "GPIO":                  (0x50800000, 0x01000000),
    }
    print(IgnorePeripheralList)
    for name, addr in IgnorePeripheralList.items():
        _perip = avatar.add_memory_range(addr[0], addr[1], name=name, emulate=peripheral.IgnorePeripheral,
                        rom=ROM, rom_offset=ROM_START, stopHooks = stopHooks,
                        qemu_target=qemu, angr_target=angr, alg = utils.Alg_Enum.Explore_Single_Explore_All,
                        asserts = ASSERT_FUNC,
                        fixedPeriV = FIXPERIPHERALV,
                        debug_port=DEBUG_PORT,
                        forward_depth=10,
                        depth=5,
                        his =30,
                        jlink_target=jlink_test,
                        is_use_real=True,
                        permissions='rw-')
        perips.append(_perip)

    try:
        avatar.init_targets()
    except Exception as e:
        print(e)
        avatar.shutdown()
        print("HELLO WORLD")
        exit(0)
    try:
        jlink_test.stop()
    except:
        pass
    # jlink_test.set_breakpoint(0x000002d4)
    jlink_test.cont()
    # jlink_test.wait()
    # jlink_test.step()
    
    print("HHHHH")
    while True:
        # jlink_test.step()
        print(jlink_test.status)
        data = jlink_test.read_memory(0xe000e100 + 0x200, 4, 1)
        print("IRQ:", data)
