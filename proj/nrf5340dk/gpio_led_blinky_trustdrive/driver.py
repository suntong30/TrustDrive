#!/usr/bin/env python
# -*- coding: utf-8 -*-
from concolic.paths import QEMU, ARM_GDB, ARM_OBJCOPY, ARM_OBJDUMP

from avatar2 import *

import sys
sys.setrecursionlimit(100000)
import logging
import importlib.util
import json
import os
import re
import subprocess

import concolic.utils as utils
import concolic.peripheral as peripheral
from concolic.capture_evidence import CaptureEvidence, file_hash, wait_stopped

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
OUT_DIR = os.environ.get("TRUSTDRIVE_OUT_DIR", f"./logfiles/{datetime_str}")
QEMU_PATH = QEMU
GDB_EXECUTABLE_PATH = ARM_GDB
OBJCOPY_PATH = ARM_OBJCOPY
OBJDUMP_PATH = ARM_OBJDUMP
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


def gpio_observation(hardware):
    if hardware is None:
        raise RuntimeError("GPIO evidence requires the physical target")
    mask = 1 << 28
    return {
        "pin": 28,
        "pin_cnf": int(hardware.read_memory(0x50842770, 4)),
        "out_bit": int(bool(hardware.read_memory(0x50842504, 4) & mask)),
        "dir_bit": int(bool(hardware.read_memory(0x50842514, 4) & mask)),
    }


def gpio_software_state(target):
    return {
        "gpiote_control_block": bytes(target.read_memory(0x2000001c, 1, 132, raw=True)).hex(),
        "gpio_p0_data": bytes(target.read_memory(0x20000394, 1, 12, raw=True)).hex(),
    }


def gpio_resources(hardware):
    return {
        "gpiote_config": hardware.read_memory(0x5000d510, 4, 8),
        "gpiote_inten": int(hardware.read_memory(0x5000d300, 4)),
    }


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
    evidence = CaptureEvidence(OUT_DIR, ELF_SAMPLE, sample, QEMU_PATH, placement_policy)
    wait_s = float(os.environ.get("TRUSTDRIVE_QEMU_WAIT_S", "90"))
    config_flags = os.environ.get("TRUSTDRIVE_GPIO_CONFIG_FLAGS")
    config_only = env_truthy("TRUSTDRIVE_GPIO_CONFIG_ONLY")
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
                              machine="flex-m33",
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
            wait_stopped(jlink, wait_s)
            evidence.verify_flash(jlink, sample)
            preparation = os.environ.get("TRUSTDRIVE_GPIO_PREPARE", "reset")
            if config_only and preparation != "reset":
                import concolic.gpio_revision as gpio_revision
                evidence.data["gpio_preparation"] = gpio_revision.prepare_gpio(
                    jlink.protocols.execution.jlink, preparation)
                evidence.data["gpio_preparation_source_sha256"] = file_hash(gpio_revision.__file__)
                wait_stopped(jlink, wait_s)
                evidence.save()

            logger.debug("[+] Sync data")
            avatar.transfer_state(jlink, qemu, synced_ranges=[ram])
            # Do not sync peripheral ranges here; forwarding them through IgnorePeripheral is more stable.
        else:
            logger.debug("[+] Skipping JLink sync (no hardware mode)")

        if config_only:
            evidence.data["qemu_cpuid"] = int(qemu.read_memory(0xe000ed00, 4))
            evidence.data["hardware_cpuid"] = int(jlink.read_memory(0xe000ed00, 4))
            if any(((evidence.data[key] >> 4) & 0xfff) != 0xd21
                   for key in ("qemu_cpuid", "hardware_cpuid")):
                raise RuntimeError("GPIO campaign requires physical and emulated Cortex-M33 CPUs")
            evidence.data["gpio_before"] = gpio_observation(jlink)
            evidence.data["gpio_software_before"] = gpio_software_state(qemu)
            evidence.data["gpio_resources_before"] = gpio_resources(jlink)
            snapshot_file = os.path.join(OUT_DIR, "entry_ram.bin")
            # GDB/MI needs an interpreter command; token-prefixed CLI is not MI.
            dump_command = 'dump binary memory %s %#x %#x' % (
                snapshot_file, RAM_START, RAM_START + RAM_SIZE)
            ok, output = qemu.protocols.memory.console_command(
                '-interpreter-exec console ' + json.dumps(dump_command))
            if not ok or not os.path.isfile(snapshot_file) or os.path.getsize(snapshot_file) != RAM_SIZE:
                raise RuntimeError("Bounded guest RAM dump failed: %s" % output)
            with open(snapshot_file, 'rb') as snapshot:
                snapshot.seek(0x1c)
                if snapshot.read(132).hex() != evidence.data["gpio_software_before"]["gpiote_control_block"]:
                    raise RuntimeError("Guest RAM snapshot does not match the stopped target")
            evidence.data["entry_ram_sha256"] = file_hash(snapshot_file)
            evidence.data["entry_registers"] = {
                reg: int(qemu.read_register(reg))
                for reg in ['r%d' % i for i in range(13)] + ['sp', 'lr', 'pc', 'cpsr']}
            evidence.save()

        # Ensure QEMU starts from the same basic region; breakpoints below are at call sites.
        qemu.write_register('pc', auxiliary_function_addresses[0])

        logger.debug("[+] Running in QEMU (breakpoints at call sites)")
        qemu.set_breakpoint(auxiliary_function_addresses[0])
        qemu.cont()
        wait_stopped(qemu, wait_s)
        evidence.boundary(qemu, "transaction_entry")
        end_recording_epoch(perips, reason="transaction_entry_%#x" % auxiliary_function_addresses[0])
        transaction_boundaries = [auxiliary_function_addresses[1]]
        if toggle_return_boundary is not None:
            transaction_boundaries.append(toggle_return_boundary)
        else:
            transaction_boundaries.extend(auxiliary_function_addresses[2:])
        if config_flags is not None:
            # Explicit transaction input mutation, not a fabricated hardware read.
            qemu.set_breakpoint(0x73c)
            qemu.cont()
            wait_stopped(qemu, wait_s)
            if evidence.boundary(qemu, "configure_argument") != 0x73c:
                raise RuntimeError("Unexpected configuration input boundary")
            if config_only and int(qemu.read_register('r1')) != 28:
                raise RuntimeError("GPIO campaign is restricted to DK pin P0.28")
            qemu.write_register('r2', int(config_flags, 0))
            evidence.data["configuration_flags"] = int(config_flags, 0)
            evidence.save()
            transaction_boundaries = [0x766]
        if config_only:
            for address in (0x742, 0x766, 0x4c36):
                qemu.set_breakpoint(address)
            qemu.cont()
            wait_stopped(qemu, wait_s)
            address = evidence.boundary(qemu, "transaction_boundary")
            if address not in (0x742, 0x766):
                raise RuntimeError("Unexpected configure return boundary")
            end_recording_epoch(perips, reason="transaction_boundary_%#x" % address)
            evidence.data["gpio_after"] = gpio_observation(jlink)
            evidence.data["gpio_software_after"] = gpio_software_state(qemu)
            evidence.data["gpio_resources_after"] = gpio_resources(jlink)
            evidence.save()
            transaction_boundaries = []
        for _addr in transaction_boundaries:
            logger.debug("[-] Next breakpoints: %s", hex(_addr))
            qemu.set_breakpoint(_addr)
            qemu.cont()
            wait_stopped(qemu, wait_s)
            if evidence.boundary(qemu, "transaction_boundary") != _addr:
                raise RuntimeError("Unexpected transaction boundary")
            end_recording_epoch(perips, reason="transaction_boundary_%#x" % _addr)

        end_recording_epoch(perips, reason="driver_end")
        evidence.finish(qemu)
        logger.debug("[+] Run complete")
        if keep_alive:
            logger.debug("[+] LAELAPS_KEEP_ALIVE=1: keeping process alive for logs (Ctrl-C to exit)")
            while True:
                time.sleep(1)
    except KeyboardInterrupt:
        evidence.fail("interrupted")
        logger.debug("[+] Interrupted; shutting down")
    except Exception as exc:
        evidence.fail(exc)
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
