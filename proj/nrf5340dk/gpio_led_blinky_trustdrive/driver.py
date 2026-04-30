#!/usr/bin/env python
# -*- coding: utf-8 -*-

from avatar2 import *

import sys
sys.setrecursionlimit(100000)
import logging
import importlib.util
import os
import re
import subprocess

import concolic.utils as utils
import concolic.peripheral as peripheral

import random
import time
from datetime import datetime

# 获取当前日期时间
current_datetime = datetime.now()

# 将日期时间转为字符串
datetime_str = current_datetime.strftime('%Y-%m-%d %H:%M:%S')
# proj specific settings
RAM_START = 0x20000000
RAM_SIZE = 0x80000

RAM_FILE = {'start': RAM_START, 'size': RAM_SIZE,
            'file': "/dev/shm/SHM.0." + format(RAM_SIZE, '#04x')
            }

sample = './zephyr.bin'
ELF_SAMPLE = './zephyr.elf'
OUT_DIR = f"./logfiles/{datetime_str}"
QEMU_PATH = "/home/user/avatar2/Laelaps/build/arm-softmmu/qemu-system-arm"
GDB_EXECUTABLE_PATH = "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-gdb"
OBJCOPY_PATH = "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-objcopy"
OBJDUMP_PATH = "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-objdump"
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
fh = None

ROM = bytearray()


def load_placement_policy():
    """Load the semantic placement policy for the online recorder.

    The first pass uses placement_policy.py.  A later offline trustdrive_next
    pass can emit trustdrive_next_out/runtime_policy.py, which includes
    concrete per-PC placement overrides from the observed transaction.
    """
    candidates = []
    override = os.environ.get("TRUSTDRIVE_POLICY_PY")
    if override:
        candidates.append(override)
    candidates.extend([
        "./trustdrive_next_out/runtime_policy.py",
        "./placement_policy.py",
    ])

    for policy_path in candidates:
        if not policy_path or not os.path.exists(policy_path):
            continue
        spec = importlib.util.spec_from_file_location("trustdrive_runtime_policy", policy_path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        policy = dict(module.PLACEMENT_POLICY)
        logger.debug("[+] Loaded TrustDrive placement policy: %s", policy_path)
        return policy

    logger.warning("No TrustDrive placement policy found; falling back to hardware_step")
    return {"mode": "hardware_step"}


def env_truthy(name, default=False):
    value = os.environ.get(name)
    if value is None:
        return default
    return value.strip() in {"1", "true", "True", "yes", "YES", "on", "ON"}


def end_recording_epoch(perips, reason):
    for perip in perips:
        perip.end_transaction(reason=reason)

def setup_logging(out_dir):
    os.makedirs(out_dir, exist_ok=True)
    os.makedirs("./logfiles", exist_ok=True)

    fmt = logging.Formatter(
        fmt="%(levelname)-7s | %(asctime)s | %(name)s | %(message)s"
    )

    root = logging.getLogger()
    root.setLevel(logging.DEBUG)

    # Avoid duplicate handlers if driver.py is re-run in the same interpreter.
    if not getattr(root, "_laelaps_logging_configured", False):
        has_stream = any(isinstance(h, logging.StreamHandler) for h in root.handlers)
        if not has_stream:
            sh = logging.StreamHandler()
            sh.setLevel(logging.DEBUG)
            sh.setFormatter(fmt)
            root.addHandler(sh)

        # Keep a per-run logfile so you can diff runs easily.
        global fh
        fh = logging.FileHandler(filename=os.path.join(out_dir, "run.log"), mode="a")
        fh.setLevel(logging.DEBUG)
        fh.setFormatter(fmt)
        root.addHandler(fh)

        # pylink is extremely verbose at DEBUG.
        logging.getLogger("pylink").setLevel(logging.INFO)
        logging.getLogger("pylink.jlink").setLevel(logging.INFO)
        # Avatar/QEMU GDB protocol is also very noisy at DEBUG during transfer_state().
        logging.getLogger("avatar.targets.qemu.GDBProtocol").setLevel(logging.INFO)
        logging.getLogger("avatar.targets").setLevel(logging.INFO)
        logging.getLogger("avatar").setLevel(logging.INFO)

        root._laelaps_logging_configured = True


def ensure_binary_matches_elf():
    if not os.path.exists(ELF_SAMPLE):
        return
    if os.path.exists(sample) and os.path.getmtime(sample) >= os.path.getmtime(ELF_SAMPLE):
        return
    subprocess.check_call([OBJCOPY_PATH, "-O", "binary", ELF_SAMPLE, sample])


def auxiliary_function_call_sites():
    if not os.path.exists(ELF_SAMPLE):
        return [0x00000450, 0x0000046e, 0x00000490]

    output = subprocess.check_output([OBJDUMP_PATH, "-d", ELF_SAMPLE],
                                     universal_newlines=True)
    # objdump may show the symbol as:
    #   <auxiliary_function> or <auxiliary_function+0xNN>
    call_re = re.compile(
        r"^\s*([0-9a-fA-F]+):.*\bbl(?:\.w)?\s+[0-9a-fA-F]+\s+<auxiliary_function(?:\+0x[0-9a-fA-F]+)?>"
    )
    call_sites = []
    for line in output.splitlines():
        match = call_re.match(line)
        if match:
            call_sites.append(int(match.group(1), 16))

    if not call_sites:
        raise RuntimeError("Cannot find any call site to auxiliary_function in zephyr.elf")
    return call_sites


def first_toggle_return_boundary(auxiliary_call_sites):
    """Return the instruction after the first loop gpio toggle call.

    The firmware image in this directory still contains a k_msleep() in the
    LED loop.  For TrustDrive recording we only need the bounded toggle
    transaction, so stop immediately after the function-pointer call returns.
    """
    if not os.path.exists(ELF_SAMPLE) or len(auxiliary_call_sites) < 2:
        return None

    output = subprocess.check_output([OBJDUMP_PATH, "-d", ELF_SAMPLE],
                                     universal_newlines=True)
    insn_re = re.compile(r"^\s*([0-9a-fA-F]+):\s+")
    instructions = []
    for line in output.splitlines():
        match = insn_re.match(line)
        if match:
            instructions.append((int(match.group(1), 16), line))

    after_config_marker = auxiliary_call_sites[1]
    for idx, (addr, line) in enumerate(instructions):
        if addr <= after_config_marker:
            continue
        if re.search(r"\bblx(?:\.w)?\b", line):
            if idx + 1 < len(instructions):
                return instructions[idx + 1][0]
            return None
    return None

if __name__ == "__main__":
    ensure_binary_matches_elf()
    setup_logging(OUT_DIR)
    placement_policy = load_placement_policy()
    trace_file = os.environ.get(
        "TRUSTDRIVE_TRACE_FILE",
        os.path.join(OUT_DIR, "trustdrive_trace.jsonl"),
    )
    placement_policy.setdefault("trace_file", trace_file)
    auxiliary_function_addresses = auxiliary_function_call_sites()
    toggle_return_boundary = first_toggle_return_boundary(auxiliary_function_addresses)
    logger.debug("auxiliary_function call sites: %s", [hex(addr) for addr in auxiliary_function_addresses])
    if toggle_return_boundary is not None:
        logger.debug("toggle return transaction boundary: %s", hex(toggle_return_boundary))

    no_jlink = env_truthy("LAELAPS_NO_JLINK")
    placement_mode = os.environ.get("LAELAPS_PLACEMENT_MODE", "").strip() or placement_policy.get("mode")
    keep_alive = env_truthy("LAELAPS_KEEP_ALIVE")
    gdb_port = int(os.environ.get("LAELAPS_GDB_PORT", "1236"))
    qmp_port = int(os.environ.get("LAELAPS_QMP_PORT", "33350"))

    # Create avatar instance with custom output directory
    avatar = Avatar(arch=archs.arm.ARM_CORTEX_M3, output_directory=OUT_DIR)
    # Add Jlink target
    jlink = None
    if not no_jlink:
        logger.debug("[+] Creating the JLinkTarget")
        jlink = avatar.add_target(JLinkTarget)
        jlink.serial = int(os.environ.get("LAELAPS_JLINK_SERIAL", "1050037842"))
        jlink.device = 'NRF5340_XXAA_APP'
        jlink.interface = "swd"
    else:
        logger.debug("[+] LAELAPS_NO_JLINK=1: running without hardware target")
    if placement_mode:
        placement_policy["mode"] = placement_mode
        logger.debug("[+] Placement mode: %s", placement_mode)
    logger.debug("[+] TrustDrive trace file: %s", trace_file)


    # Add QEMU target
    logger.debug("[+] Creating the QEMUTarget")
    qemu = avatar.add_target(QemuTarget, 
                              name='qemu',
                              gdb_port=gdb_port, 
                              gdb_executable=GDB_EXECUTABLE_PATH,
                              firmware=sample, 
                              cpu_model="cortex-m33",
                              qmp_port=qmp_port,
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
    # for name, addr in IgnorePeripheralList.items():
    #     _perip = avatar.add_memory_range(addr[0], addr[1], name=name, emulate=peripheral.IgnorePeripheral,
    #                             rom=ROM, rom_offset=ROM_START, stopHooks = stopHooks,
    #                             qemu_target=qemu, angr_target=angr, alg = utils.Alg_Enum.Explore_Single_Explore_All,
    #                             asserts = ASSERT_FUNC,
    #                             fixedPeriV = FIXPERIPHERALV,
    #                             debug_port=DEBUG_PORT,
    #                             forward_depth=30,
    #                             depth=20,
    #                             his=300,
    #                             jlink_target=jlink,
    #                             is_use_real=True,
    #                             permissions='rw-')
    #     perips.append(_perip)
    for name, addr in IgnorePeripheralList.items():
        _perip = avatar.add_memory_range(addr[0], addr[1], name=name, emulate=peripheral.IgnorePeripheral,
                                rom=ROM, rom_offset=ROM_START, stopHooks = stopHooks,
                                qemu_target=qemu, angr_target=angr, alg = utils.Alg_Enum.Explore_Single_Explore_All,
                                asserts = ASSERT_FUNC,
                                fixedPeriV = FIXPERIPHERALV,
                                debug_port=DEBUG_PORT,
                                forward_depth=30,
                                depth=20,
                                his=300,
                                jlink_target=jlink,
                                is_use_real=(not no_jlink),
                                placementPolicy=placement_policy,
                                placementMode=placement_mode,
                                trace_file=trace_file,
                                permissions='rw-')
        perips.append(_perip.python_peripheral)

    # start
    logger.debug("[+] Initializing the targets")
    try:
        avatar.init_targets()

        if not no_jlink:
            # Prefer doing reset via JLink; physical reset is usually unnecessary unless the board is stuck.
            try:
                jlink.reset()
            except Exception:
                logger.exception("jlink.reset failed")
                raise

            # Avatar2 may already have the target stopped after reset/init; don't fail if so.
            try:
                jlink.stop()
            except Exception as e:
                logger.debug("jlink.stop ignored: %s", e)

            # entry pointer
            jlink.set_breakpoint(auxiliary_function_addresses[0])
            jlink.cont()
            jlink.wait()

            logger.debug("[+] Sync data")
            avatar.transfer_state(jlink, qemu, synced_ranges=[ram])
            # Do not sync peripheral ranges here; forwarding them through IgnorePeripheral is more stable.
        else:
            logger.debug("[+] Skipping JLink sync (no hardware mode)")

        # Ensure QEMU starts from the same basic region; breakpoints below are at call sites.
        qemu.write_register('pc', auxiliary_function_addresses[0])

        logger.debug("[+] Running in QEMU (breakpoints at call sites)")
        qemu.set_breakpoint(auxiliary_function_addresses[0])
        qemu.cont()
        qemu.wait()
        end_recording_epoch(perips, reason="transaction_entry_%#x" % auxiliary_function_addresses[0])
        transaction_boundaries = [auxiliary_function_addresses[1]]
        if toggle_return_boundary is not None:
            transaction_boundaries.append(toggle_return_boundary)
        else:
            transaction_boundaries.extend(auxiliary_function_addresses[2:])
        for _addr in transaction_boundaries:
            logger.debug("[-] Next breakpoints: %s", hex(_addr))
            qemu.set_breakpoint(_addr)
            qemu.cont()
            qemu.wait()
            end_recording_epoch(perips, reason="transaction_boundary_%#x" % _addr)

        end_recording_epoch(perips, reason="driver_end")
        logger.debug("[+] Run complete")
        if keep_alive:
            logger.debug("[+] LAELAPS_KEEP_ALIVE=1: keeping process alive for logs (Ctrl-C to exit)")
            while True:
                time.sleep(1)
    except KeyboardInterrupt:
        logger.debug("[+] Interrupted; shutting down")
    except Exception:
        logger.exception("driver failed")
        raise
    finally:
        for perip in perips:
            try:
                perip.shutdown()
            except Exception:
                pass
        try:
            avatar.shutdown()
        except Exception:
            pass
