#!/usr/bin/env python
# -*- coding: utf-8 -*-

from avatar2 import *

import sys

sys.setrecursionlimit(100000)

import importlib.util
import json
import logging
import os
import re
import subprocess
import time
from datetime import datetime

import concolic.peripheral as peripheral
import concolic.utils as utils
from concolic.capture_evidence import CaptureEvidence


current_datetime = datetime.now()
datetime_str = current_datetime.strftime("%Y-%m-%d %H:%M:%S")

RAM_START = 0x20000000
RAM_SIZE = 0x80000
RAM_FILE = {
    "start": RAM_START,
    "size": RAM_SIZE,
    "file": "/dev/shm/SHM.0." + format(RAM_SIZE, "#04x"),
}

sample = "./zephyr.bin"
ELF_SAMPLE = "./zephyr.elf"
OUT_DIR = os.path.abspath(os.environ.get("TRUSTDRIVE_OUT_DIR", f"./logfiles/{datetime_str}"))
QEMU_PATH = "/home/user/avatar2/Laelaps/build/arm-softmmu/qemu-system-arm"
GDB_EXECUTABLE_PATH = (
    "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/"
    "arm-none-eabi-gdb"
)
OBJCOPY_PATH = (
    "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/"
    "arm-none-eabi-objcopy"
)
OBJDUMP_PATH = (
    "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/"
    "arm-none-eabi-objdump"
)
ROM_START = 0x0
ROM_SIZE = 0x100000
ROM_FILE = {"start": ROM_START, "size": ROM_SIZE, "file": sample, "alias": None}
LOAD_OFFSET = 0x0
RAW_BIBARY = True

DEBUG_PORT = 0x4006A007

__aeabi_uldivmod = 0x379B
stopHooks = {__aeabi_uldivmod}

__assertion_failed = 0x22A1
ASSERT_FUNC = {__assertion_failed}
FIXPERIPHERALV = {}

logger = logging.getLogger("app")
logger.setLevel(logging.DEBUG)
fh = None
ROM = bytearray()


def load_placement_policy():
    override = os.environ.get("TRUSTDRIVE_POLICY_PY")
    if override:
        if not os.path.exists(override):
            raise RuntimeError("TRUSTDRIVE_POLICY_PY does not exist: %s" % override)
        return _load_policy_module(override)

    base_path = "./placement_policy.py"
    runtime_path = "./trustdrive_next_out/runtime_policy.py"

    base_policy = _load_policy_module(base_path, required=False)
    runtime_policy = _load_policy_module(runtime_path, required=False)

    if base_policy and runtime_policy:
        merged = dict(runtime_policy)
        merged.update(base_policy)
        merged["placement_overrides"] = _merge_policy_list(
            runtime_policy.get("placement_overrides"),
            base_policy.get("placement_overrides"),
        )
        logger.debug(
            "[+] Loaded TrustDrive placement policy: %s (base) + %s (runtime overlay)",
            base_path,
            runtime_path,
        )
        return merged

    if base_policy:
        return base_policy

    if runtime_policy:
        return runtime_policy

    logger.warning("No TrustDrive placement policy found; falling back to hardware_step")
    return {"mode": "hardware_step"}


def _merge_policy_list(primary, secondary):
    merged = []
    seen = set()
    for source in (primary or [], secondary or []):
        if isinstance(source, list):
            items = source
        else:
            items = [source]
        for item in items:
            marker = json.dumps(item, sort_keys=True)
            if marker in seen:
                continue
            seen.add(marker)
            merged.append(item)
    return merged


def _load_policy_module(policy_path, required=True):
    if not policy_path or not os.path.exists(policy_path):
        if required:
            raise RuntimeError("Missing TrustDrive placement policy: %s" % policy_path)
        return None
    spec = importlib.util.spec_from_file_location(
        "trustdrive_runtime_policy", policy_path
    )
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    policy = dict(module.PLACEMENT_POLICY)
    logger.debug("[+] Loaded TrustDrive placement policy module: %s", policy_path)
    return policy


def env_truthy(name, default=False):
    value = os.environ.get(name)
    if value is None:
        return default
    return value.strip() in {"1", "true", "True", "yes", "YES", "on", "ON"}


def env_float(name, default):
    value = os.environ.get(name)
    if value is None or not value.strip():
        return default
    return float(value)


def env_addr_list(name):
    value = os.environ.get(name, "")
    addrs = []
    for item in re.split(r"[\s,;:]+", value.strip()):
        if not item:
            continue
        addrs.append(int(item, 0))
    return addrs


def env_int(name, default):
    value = os.environ.get(name)
    if value is None or not value.strip():
        return default
    return int(value, 0)


def env_optional_int(name):
    value = os.environ.get(name)
    if value is None or not value.strip():
        return None
    return int(value, 0)


def resolve_symbol_or_addr(spec, default_name=None):
    value = (spec or "").strip()
    if not value:
        if not default_name:
            return None
        return find_symbol(default_name)["addr"]
    if value.startswith("0x") or value.isdigit():
        return int(value, 0)
    return find_symbol(value)["addr"]


def wait_for_target_state(
    target,
    state,
    timeout_s=None,
    poll_interval_s=0.05,
    heartbeat_s=10.0,
    description=None,
):
    start = time.time()
    next_heartbeat = start + heartbeat_s
    description = description or target.name

    while target.state != state:
        now = time.time()
        if timeout_s is not None and (now - start) >= timeout_s:
            raise TimeoutError(
                "Timed out after %.1fs while waiting for %s to reach %s"
                % (timeout_s, description, state)
            )
        if heartbeat_s and now >= next_heartbeat:
            logger.info(
                "[+] Still waiting for %s to reach %s (elapsed %.1fs)",
                description,
                state,
                now - start,
            )
            next_heartbeat = now + heartbeat_s
        time.sleep(poll_interval_s)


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

    log_path = os.path.abspath(os.path.join(out_dir, "run.log"))
    has_run_log = any(
        isinstance(handler, logging.FileHandler)
        and os.path.abspath(getattr(handler, "baseFilename", "")) == log_path
        for handler in root.handlers
    )
    if not has_run_log:
        global fh
        fh = logging.FileHandler(filename=log_path, mode="a")
        fh.setLevel(logging.DEBUG)
        fh.setFormatter(fmt)
        root.addHandler(fh)

    for handler in root.handlers:
        if isinstance(handler, logging.StreamHandler) and not isinstance(handler, logging.FileHandler):
            handler.setLevel(logging.INFO)
            handler.setFormatter(fmt)

    if not getattr(root, "_laelaps_logging_configured", False):
        has_stream = any(isinstance(h, logging.StreamHandler) for h in root.handlers)
        if not has_stream:
            sh = logging.StreamHandler()
            sh.setLevel(logging.INFO)
            sh.setFormatter(fmt)
            root.addHandler(sh)

        logging.getLogger("pylink").setLevel(logging.INFO)
        logging.getLogger("pylink.jlink").setLevel(logging.INFO)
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


def objdump_output(*args):
    return subprocess.check_output([OBJDUMP_PATH] + list(args), universal_newlines=True)


def symbol_table():
    if not os.path.exists(ELF_SAMPLE):
        raise RuntimeError("Missing zephyr.elf; run ./download.sh first")

    symbols = {}
    line_re = re.compile(
        r"^([0-9a-fA-F]+)\s+\w+\s+F\s+text\s+([0-9a-fA-F]+)\s+(\S+)$"
    )
    for line in objdump_output("-t", ELF_SAMPLE).splitlines():
        match = line_re.match(line.strip())
        if not match:
            continue
        addr = int(match.group(1), 16)
        size = int(match.group(2), 16)
        name = match.group(3)
        symbols.setdefault(name, []).append({"addr": addr, "size": size})
    return symbols


def find_symbol(name):
    symbols = symbol_table().get(name, [])
    if not symbols:
        raise RuntimeError("Cannot find symbol %s in zephyr.elf" % name)
    return symbols[0]


def has_symbol(name):
    return bool(symbol_table().get(name, []))


def object_symbol(name):
    from elftools.elf.elffile import ELFFile
    with open(ELF_SAMPLE, 'rb') as handle:
        symbols = [s for s in ELFFile(handle).get_section_by_name('.symtab').iter_symbols()
                   if s.name == name and s['st_info']['type'] == 'STT_OBJECT']
        if len(symbols) != 1:
            raise RuntimeError('Expected one ELF object: ' + name)
        return {'addr': symbols[0]['st_value'], 'size': symbols[0]['st_size']}


def function_exit_sites(name):
    symbol = find_symbol(name)
    start = symbol["addr"]
    stop = start + symbol["size"]
    output = objdump_output(
        "-d",
        "--start-address=0x%x" % start,
        "--stop-address=0x%x" % stop,
        ELF_SAMPLE,
    )
    insn_re = re.compile(r"^\s*([0-9a-fA-F]+):\s+(.*)$")
    ret_re = re.compile(
        r"(?:"
        r"\bbx(?:\.w)?\s+lr\b|"
        r"\bpop(?:\.w)?\s+\{[^}]*pc[^}]*\}|"
        r"\bldmia(?:\.w)?\s+sp!?[, ]+\{[^}]*pc[^}]*\}|"
        r"\bldr(?:\.w)?\s+pc,\s*\[sp[^\]]*\]"
        r")",
        re.IGNORECASE,
    )
    bx_re = re.compile(r"\bbx(?:\.w)?\s+([A-Za-z0-9_]+)\b", re.IGNORECASE)
    branch_re = re.compile(r"\bb(?:\.w|\.n)?\s+([0-9a-fA-F]+)\s+<", re.IGNORECASE)
    sites = set()
    for line in output.splitlines():
        match = insn_re.match(line)
        if not match:
            continue
        addr = int(match.group(1), 16)
        text = match.group(2)
        if ret_re.search(text):
            sites.add(addr)
            continue
        bx_match = bx_re.search(text)
        if bx_match and bx_match.group(1).lower() != "lr":
            sites.add(addr)
            continue
        branch_match = branch_re.search(text)
        if branch_match:
            target = int(branch_match.group(1), 16)
            if target < start or target >= stop:
                sites.add(addr)
    if not sites:
        raise RuntimeError("Cannot find any exit site for %s" % name)
    return sorted(sites)


def call_return_sites(caller_name, callee_name):
    caller = find_symbol(caller_name)
    start = caller["addr"]
    stop = start + caller["size"]
    output = objdump_output(
        "-d",
        "--start-address=0x%x" % start,
        "--stop-address=0x%x" % stop,
        ELF_SAMPLE,
    )
    insn_re = re.compile(r"^\s*([0-9a-fA-F]+):\s+")
    call_re = re.compile(
        r"\bbl(?:\.w)?\s+[0-9a-fA-F]+\s+<%s(?:\+0x[0-9a-fA-F]+)?>"
        % re.escape(callee_name)
    )
    instructions = []
    for line in output.splitlines():
        match = insn_re.match(line)
        if not match:
            continue
        instructions.append((int(match.group(1), 16), line))

    sites = []
    for idx, (_, line) in enumerate(instructions):
        if not call_re.search(line):
            continue
        if idx + 1 >= len(instructions):
            raise RuntimeError(
                "Cannot determine return site after %s -> %s"
                % (caller_name, callee_name)
            )
        sites.append(instructions[idx + 1][0])

    if not sites:
        raise RuntimeError(
            "Cannot find any call from %s to %s" % (caller_name, callee_name)
        )
    return sites


def auxiliary_function_call_sites():
    if not os.path.exists(ELF_SAMPLE):
        raise RuntimeError("Missing zephyr.elf; run ./download.sh first")

    output = objdump_output("-d", ELF_SAMPLE)
    call_re = re.compile(
        r"^\s*([0-9a-fA-F]+):.*\bbl(?:\.w)?\s+[0-9a-fA-F]+\s+<auxiliary_function(?:\+0x[0-9a-fA-F]+)?>"
    )
    call_sites = []
    for line in output.splitlines():
        match = call_re.match(line)
        if match:
            call_sites.append(int(match.group(1), 16))

    if not call_sites:
        raise RuntimeError(
            "Cannot find any call site to auxiliary_function in zephyr.elf"
        )
    return call_sites


def first_toggle_return_boundary(auxiliary_call_sites):
    if not os.path.exists(ELF_SAMPLE) or len(auxiliary_call_sites) < 2:
        return None

    output = objdump_output("-d", ELF_SAMPLE)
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


def remove_breakpoints(target, breakpoints):
    for breakpoint_id in breakpoints:
        if breakpoint_id in (None, False):
            continue
        try:
            target.remove_breakpoint(breakpoint_id)
        except Exception as exc:
            logger.debug("remove_breakpoint ignored for %s: %s", breakpoint_id, exc)


def _code_addr(addr):
    return addr & ~1


def _pc_matches(pc, addr):
    return _code_addr(pc) == _code_addr(addr)


def run_trigger_capture(qemu, perips, entry_addr, return_sites):
    logger.debug("trigger handler entry: %s", hex(entry_addr))
    logger.debug("trigger exit sites: %s", [hex(site) for site in return_sites])

    # Hardware has already stopped at entry_addr and RAM has been transferred.
    # The QEMU PC is written to entry_addr by the caller, so this is the start
    # of the transaction without needing a second synthetic entry breakpoint.
    end_recording_epoch(perips, reason="transaction_entry_%#x" % entry_addr)

    exit_bps = [qemu.set_breakpoint(site) for site in return_sites]
    qemu.cont()
    wait_for_target_state(
        qemu,
        TargetStates.STOPPED,
        timeout_s=env_float("TRUSTDRIVE_QEMU_WAIT_S", 60.0),
        description="QEMU trigger exit breakpoint",
    )
    exit_pc = qemu.read_register("pc")
    end_recording_epoch(perips, reason="transaction_exit_%#x" % exit_pc)
    remove_breakpoints(qemu, exit_bps)


def run_polling_capture(qemu, perips, auxiliary_function_addresses):
    toggle_return_boundary = first_toggle_return_boundary(auxiliary_function_addresses)
    logger.debug(
        "auxiliary_function call sites: %s",
        [hex(addr) for addr in auxiliary_function_addresses],
    )
    if toggle_return_boundary is not None:
        logger.debug(
            "toggle return transaction boundary: %s",
            hex(toggle_return_boundary),
        )

    entry_addr = auxiliary_function_addresses[0]
    entry_bp = qemu.set_breakpoint(entry_addr)
    qemu.cont()
    wait_for_target_state(
        qemu,
        TargetStates.STOPPED,
        timeout_s=env_float("TRUSTDRIVE_QEMU_WAIT_S", 60.0),
        description="QEMU polling entry breakpoint",
    )
    remove_breakpoints(qemu, [entry_bp])
    end_recording_epoch(perips, reason="transaction_entry_%#x" % entry_addr)

    transaction_boundaries = [auxiliary_function_addresses[1]]
    if toggle_return_boundary is not None:
        transaction_boundaries.append(toggle_return_boundary)
    else:
        transaction_boundaries.extend(auxiliary_function_addresses[2:])

    for boundary in transaction_boundaries:
        bp = qemu.set_breakpoint(boundary)
        qemu.cont()
        wait_for_target_state(
            qemu,
            TargetStates.STOPPED,
            timeout_s=env_float("TRUSTDRIVE_QEMU_WAIT_S", 60.0),
            description="QEMU polling transaction boundary %#x" % boundary,
        )
        end_recording_epoch(perips, reason="transaction_boundary_%#x" % boundary)
        remove_breakpoints(qemu, [bp])


def run_function_capture(qemu, perips, entry_addr, return_sites, label):
    logger.debug("%s entry: %s", label, hex(entry_addr))
    logger.debug("%s exit sites: %s", label, [hex(site) for site in return_sites])

    end_recording_epoch(perips, reason="transaction_entry_%#x" % entry_addr)
    exit_bps = [qemu.set_breakpoint(site) for site in return_sites]
    qemu.cont()
    wait_for_target_state(
        qemu,
        TargetStates.STOPPED,
        timeout_s=env_float("TRUSTDRIVE_QEMU_WAIT_S", 60.0),
        description="QEMU %s exit breakpoint" % label,
    )
    exit_pc = qemu.read_register("pc")
    end_recording_epoch(perips, reason="transaction_exit_%#x" % exit_pc)
    remove_breakpoints(qemu, exit_bps)


def _qemu_register_snapshot(qemu):
    names = ["r%d" % idx for idx in range(13)] + ["sp", "lr", "pc", "xpsr"]
    snapshot = {}
    for name in names:
        try:
            snapshot[name] = qemu.read_register(name)
        except Exception as exc:
            logger.debug("read_register(%s) ignored: %s", name, exc)
    return snapshot


def _restore_qemu_registers(qemu, snapshot):
    for name, value in snapshot.items():
        qemu.write_register(name, value)


def run_irq_handler_once(
    qemu,
    perips,
    handler_addr,
    return_addr,
    label,
    install_return_breakpoint=True,
    software_fault=None,
    evidence=None,
    hardware=None,
):
    logger.debug("%s IRQ handler entry: %s", label, hex(handler_addr))
    snapshot = _qemu_register_snapshot(qemu)
    return_bp = qemu.set_breakpoint(return_addr) if install_return_breakpoint else None
    fault_bps = {}
    try:
        if software_fault is not None and software_fault.armed:
            from concolic.mpu_software_fault import HOOK_PCS
            fault_bps = {pc: qemu.set_breakpoint(pc) for pc in HOOK_PCS}
        end_recording_epoch(perips, reason="%s_entry_%#x" % (label, handler_addr))
        qemu.write_register("lr", return_addr | 1)
        qemu.write_register("pc", handler_addr)
        resume = True
        for _ in range(100):
            if resume:
                qemu.cont()
                wait_for_target_state(qemu, TargetStates.STOPPED,
                    timeout_s=env_float("TRUSTDRIVE_QEMU_WAIT_S", 60.0),
                    description="%s IRQ handler return %#x" % (label, return_addr))
            stop_pc = qemu.read_register("pc") & ~1
            if stop_pc not in fault_bps:
                break
            qemu.remove_breakpoint(fault_bps.pop(stop_pc))
            event = software_fault.handle(stop_pc, qemu.read_register, qemu.write_register,
                qemu.step, lambda addr: int(hardware.read_memory(addr, 4)))
            fault_bps[stop_pc] = qemu.set_breakpoint(stop_pc)
            evidence.data['software_fault'] = software_fault.snapshot()
            evidence.save()
            if event:
                perips[0]._emit_trace('software_fault_injection', injection=event)
            resume = (qemu.read_register('pc') & ~1) not in fault_bps
        else:
            raise RuntimeError('Software-fault ISR stop budget exceeded')
        if not _pc_matches(stop_pc, return_addr):
            raise RuntimeError(
                "%s stopped at unexpected PC %#x while returning to %#x"
                % (label, stop_pc, return_addr)
            )
        end_recording_epoch(
            perips, reason="%s_exit_%#x" % (label, _code_addr(stop_pc))
        )
    finally:
        remove_breakpoints(qemu, list(fault_bps.values()))
        remove_breakpoints(qemu, [return_bp])
        _restore_qemu_registers(qemu, snapshot)


def run_polling_irq_bridge_capture(qemu, perips, entry_addr, return_sites, evidence=None, hardware=None):
    from concolic import mpu_revision as revision
    irq_spec = json.loads(os.environ['TRUSTDRIVE_IRQ_SPEC']) if os.environ.get('TRUSTDRIVE_IRQ_SPEC') else None

    def pending_irq():
        if irq_spec is None:
            return revision.pending_twim_irq(lambda addr: int(hardware.read_memory(addr, 4)))
        enabled = int(hardware.read_memory(irq_spec['inten'], 4))
        events = {str(address): int(hardware.read_memory(address, 4))
                  for address, mask in irq_spec['events']}
        return dict(enabled=enabled, events=events, pending=any(
            events[str(address)] and enabled & mask for address, mask in irq_spec['events']))
    bridge_addrs = env_addr_list("TRUSTDRIVE_IRQ_BRIDGE_ADDRS")
    if not bridge_addrs:
        legacy_bridge_addr = os.environ.get("TRUSTDRIVE_IRQ_BRIDGE_ADDR")
        if legacy_bridge_addr:
            bridge_addrs = [int(legacy_bridge_addr, 0)]
        else:
            bridge_caller = (
                os.environ.get(
                    "TRUSTDRIVE_IRQ_BRIDGE_CALLER", "i2c_nrfx_twim_transfer"
                ).strip()
                or "i2c_nrfx_twim_transfer"
            )
            bridge_callee = (
                os.environ.get(
                    "TRUSTDRIVE_IRQ_BRIDGE_CALLEE", "i2c_nrfx_twim_msg_transfer"
                ).strip()
                or "i2c_nrfx_twim_msg_transfer"
            )
            bridge_addrs = call_return_sites(bridge_caller, bridge_callee)
    handler_symbol = os.environ.get(
        "TRUSTDRIVE_IRQ_HANDLER_SYMBOL", "nrfx_twim_1_irq_handler"
    ).strip() or "nrfx_twim_1_irq_handler"
    handler_addr = find_symbol(handler_symbol)["addr"]
    irq_delay_s = env_float("TRUSTDRIVE_IRQ_BRIDGE_DELAY_S", 0.05)
    max_irq_rounds = env_int("TRUSTDRIVE_IRQ_BRIDGE_MAX_ROUNDS", 8)

    logger.debug("polling IRQ bridge entry: %s", hex(entry_addr))
    logger.debug("polling IRQ bridge points: %s", [hex(addr) for addr in bridge_addrs])
    logger.debug("%s: %s", handler_symbol, hex(handler_addr))
    logger.debug("polling final exit sites: %s", [hex(site) for site in return_sites])
    logger.debug("polling IRQ bridge max rounds: %d", max_irq_rounds)

    end_recording_epoch(perips, reason="transaction_entry_%#x" % entry_addr)
    bridge_bps = [qemu.set_breakpoint(site) for site in bridge_addrs]
    exit_bps = [qemu.set_breakpoint(site) for site in return_sites]
    revision_case = os.environ.get('TRUSTDRIVE_MPU_REVISION_CASE')
    software_fault = None
    if os.environ.get('TRUSTDRIVE_MPU_SOFTWARE_CASE'):
        from concolic.mpu_software_fault import SoftwareFault, EVIDENCE_CLASS
        software_fault = SoftwareFault(os.environ['TRUSTDRIVE_MPU_SOFTWARE_CASE'])
        if revision_case != software_fault.spec['base_case']:
            raise ValueError('Software fault requires its declared backing campaign case')
        evidence.data['evidence_class'] = EVIDENCE_CLASS
        evidence.data['software_fault'] = software_fault.snapshot()
    request_bp = None
    message_bp = None
    receive_mutated = False
    timeout_bp = None
    if revision_case:
        from concolic import mpu_revision as revision
        if entry_addr != revision.ENTRY or revision_case not in revision.CASES:
            raise ValueError('Revision cases require the pinned sample_fetch transaction')
        request_bp = qemu.set_breakpoint(revision.CALL)
        evidence.data['mpu_case'] = revision_case
        evidence.data['mpu_before'] = bytes(qemu.read_memory(revision.DATA, 1, 20, raw=True)).hex()
        evidence.data['mpu_hardware_events'] = []
        evidence.data['mpu_message_preparations'] = []
        if revision_case == 'receive_nack':
            message_bp = qemu.set_breakpoint(revision.MESSAGE)
        if revision_case == 'irq_timeout':
            timeout_bp = qemu.set_breakpoint(0x24e6)
        evidence.save()
    irq_round = 0
    try:
        while True:
            qemu.cont()
            if revision_case == 'irq_timeout':
                from concolic.mpu_timeout_revision import wait_with_physical_rtc
                wait_with_physical_rtc(qemu, hardware, perips,
                    set(bridge_addrs + return_sites + [revision.CALL, 0x24e6]), evidence)
            else:
                wait_for_target_state(
                    qemu, TargetStates.STOPPED,
                    timeout_s=env_float("TRUSTDRIVE_QEMU_WAIT_S", 60.0),
                    description="QEMU polling bridge/exit breakpoint")
            stop_pc = qemu.read_register("pc")

            if timeout_bp is not None and _pc_matches(stop_pc, 0x24e6):
                state = {name: int(hardware.read_memory(address, 4)) for name, address in revision.REGISTERS.items()}
                state.update(boundary_pc='0x24e6', wait_return=revision.signed(qemu.read_register('r0')))
                evidence.data['mpu_hardware_events'].append(state)
                evidence.save()
                remove_breakpoints(qemu, [timeout_bp])
                timeout_bp = None
                continue

            if message_bp is not None and _pc_matches(stop_pc, revision.MESSAGE):
                change = revision.mutate_receive_address(qemu.read_register,
                    lambda addr: int(qemu.read_memory(addr, 4)),
                    lambda addr, value: qemu.write_memory(addr, 4, value))
                receive_mutated = change['receive_mutated']
                evidence.data['mpu_message_preparations'].append(change)
                evidence.save()
                remove_breakpoints(qemu, [message_bp])
                message_bp = None
                continue

            if request_bp is not None and _pc_matches(stop_pc, revision.CALL):
                evidence.data['mpu_request'] = revision.apply_request(
                    revision_case, qemu.read_register, qemu.write_register,
                    lambda addr, count: qemu.read_memory(addr, 1, count, raw=True),
                    lambda addr: int(qemu.read_memory(addr, 4)))
                evidence.save()
                remove_breakpoints(qemu, [request_bp])
                request_bp = None
                continue

            matched_exit = next(
                (site for site in return_sites if _pc_matches(stop_pc, site)),
                None,
            )
            if matched_exit is not None:
                if revision_case:
                    evidence.data['mpu_after'] = bytes(qemu.read_memory(revision.DATA, 1, 20, raw=True)).hex()
                    evidence.data['mpu_driver_result'] = int(qemu.read_memory(revision.DRIVER_RESULT, 4))
                    if software_fault:
                        evidence.data['software_fault'] = software_fault.snapshot()
                    evidence.save()
                end_recording_epoch(
                    perips,
                    reason="transaction_exit_%#x" % _code_addr(stop_pc),
                )
                break

            matched_bridge = next(
                (site for site in bridge_addrs if _pc_matches(stop_pc, site)),
                None,
            )
            if matched_bridge is None:
                raise RuntimeError(
                    "QEMU stopped at unexpected PC %#x while waiting for bridge/exit"
                    % stop_pc
                )

            end_recording_epoch(
                perips,
                reason="transaction_bridge_%#x" % _code_addr(matched_bridge),
            )
            if irq_spec is None and revision.signed(qemu.read_register('r0')) < 0:
                evidence.data.setdefault('twim_start_failures', []).append({
                    'pc': hex(matched_bridge), 'return_value': revision.signed(qemu.read_register('r0')),
                    'pending': revision.pending_twim_irq(lambda addr: int(hardware.read_memory(addr, 4)))
                               if hardware is not None else None})
                evidence.save()
                continue
            if revision_case == 'irq_timeout':
                evidence.data['twim_irq_intentionally_masked'] = True
                evidence.save()
                continue
            irq_round += 1
            if irq_round > max_irq_rounds:
                raise RuntimeError(
                    "Exceeded TRUSTDRIVE_IRQ_BRIDGE_MAX_ROUNDS=%d before function exit"
                    % max_irq_rounds
                )
            if irq_delay_s > 0:
                time.sleep(irq_delay_s)
            while True:
                if irq_spec is not None:
                    observed = pending_irq()
                    evidence.data.setdefault('physical_irq_before', []).append(observed)
                    evidence.save()
                    if not observed['pending']:
                        raise RuntimeError('No enabled physical event at the configured IRQ bridge')
                if revision_case:
                    state = {name: int(hardware.read_memory(address, 4))
                             for name, address in revision.REGISTERS.items()}
                    if revision_case in ('short_rx', 'coalesced_nack'):
                        state.update({name: int(hardware.read_memory(address, 4))
                                      for name, address in revision.FAULT_REGISTERS.items()})
                    evidence.data['mpu_hardware_events'].append(state)
                    if software_fault and not software_fault.armed and state['error_event'] and state['address'] == 0x69:
                        from concolic.mpu_software_fault import NRFX_TYPE
                        software_fault.arm(state, int(qemu.read_memory(NRFX_TYPE, 1)))
                        evidence.data['software_fault'] = software_fault.snapshot()
                    evidence.save()
                run_irq_handler_once(qemu, perips, handler_addr, matched_bridge,
                    "transaction_irq_%d" % irq_round, install_return_breakpoint=False,
                    software_fault=software_fault, evidence=evidence, hardware=hardware)
                if hardware is None:
                    break
                pending = pending_irq()
                evidence.data.setdefault('physical_irq_drain' if irq_spec else 'twim_irq_drain', []).append(pending)
                evidence.save()
                if not pending['pending']:
                    break
                # An ERROR handler can issue STOP and leave a second real IRQ.
                # Finish that enabled event before resuming the blocked caller.
                irq_round += 1
                if irq_round > max_irq_rounds:
                    raise RuntimeError('TWIM interrupt drain exceeded its bounded budget')
            if revision_case == 'receive_nack' and not receive_mutated:
                message_bp = qemu.set_breakpoint(revision.MESSAGE)
    finally:
        remove_breakpoints(qemu, [request_bp])
        remove_breakpoints(qemu, [message_bp])
        remove_breakpoints(qemu, [timeout_bp])
        remove_breakpoints(qemu, bridge_bps + exit_bps)


if __name__ == "__main__":
    ensure_binary_matches_elf()
    setup_logging(OUT_DIR)
    if env_truthy('TRUSTDRIVE_GENERIC_ELF'):
        # Pinned legacy hook addresses cannot be reused with a different image.
        stopHooks = set()
        ASSERT_FUNC = {find_symbol('__assertion_failed')['addr'] | 1} if has_symbol('__assertion_failed') else set()

    placement_policy = load_placement_policy()
    trace_file = os.environ.get(
        "TRUSTDRIVE_TRACE_FILE",
        os.path.join(OUT_DIR, "trustdrive_trace.jsonl"),
    )
    placement_policy.setdefault("trace_file", trace_file)

    capture_mode_override = os.environ.get("TRUSTDRIVE_CAPTURE_MODE")
    if capture_mode_override is not None and capture_mode_override.strip():
        capture_mode = capture_mode_override.strip().lower()
    elif has_symbol("handle_mpu6050_drdy"):
        capture_mode = "trigger"
    else:
        capture_mode = "polling"
    if capture_mode not in {"trigger", "polling"}:
        raise RuntimeError("Unsupported TRUSTDRIVE_CAPTURE_MODE=%s" % capture_mode)

    no_jlink = env_truthy("LAELAPS_NO_JLINK")
    reset_hardware = env_truthy("LAELAPS_JLINK_RESET", False)
    placement_mode = (
        os.environ.get("LAELAPS_PLACEMENT_MODE", "").strip()
        or placement_policy.get("mode")
    )
    keep_alive = env_truthy("LAELAPS_KEEP_ALIVE")
    if os.environ.get("TRUSTDRIVE_POLLING_IRQ_BRIDGE") is None:
        polling_irq_bridge = capture_mode == "polling"
    else:
        polling_irq_bridge = env_truthy("TRUSTDRIVE_POLLING_IRQ_BRIDGE", False)
    inject_qemu_irqs = env_truthy(
        "LAELAPS_QEMU_INTERRUPT_INJECTION",
        capture_mode == "polling" and not polling_irq_bridge,
    )
    qemu_irq_interval_s = env_float(
        "LAELAPS_QEMU_IRQ_INTERVAL_S",
        0.05 if capture_mode == "polling" else 10.0,
    )
    if inject_qemu_irqs and not os.environ.get("LAELAPS_QEMU_IRQS"):
        # nRF5340 application core SERIAL1 IRQ: SPIM1/SPIS1/TWIM1/TWIS1/UARTE1.
        os.environ["LAELAPS_QEMU_IRQS"] = "9"
    gdb_port = int(os.environ.get("LAELAPS_GDB_PORT", "1236"))
    qmp_port = int(os.environ.get("LAELAPS_QMP_PORT", "33350"))
    hardware_entry_wait_s = env_float("TRUSTDRIVE_ENTRY_WAIT_S", 1200.0)
    heartbeat_s = env_float("TRUSTDRIVE_WAIT_HEARTBEAT_S", 10.0)

    trigger_symbol = None
    trigger_returns = []
    polling_symbol = None
    polling_returns = []
    auxiliary_calls = []
    trigger_symbol_name = (
        os.environ.get("TRUSTDRIVE_TRIGGER_SYMBOL", "handle_mpu6050_drdy").strip()
        or "handle_mpu6050_drdy"
    )
    polling_symbol_name = (
        os.environ.get("TRUSTDRIVE_POLLING_SYMBOL", "process_mpu6050").strip()
        or "process_mpu6050"
    )
    use_polling_markers = env_truthy("TRUSTDRIVE_POLLING_MARKERS", False)
    if capture_mode == "trigger":
        trigger_symbol = find_symbol(trigger_symbol_name)
        trigger_returns = function_exit_sites(trigger_symbol_name)
        override_returns = env_addr_list("TRUSTDRIVE_EXIT_ADDRS")
        if override_returns:
            trigger_returns = override_returns
    elif use_polling_markers:
        auxiliary_calls = auxiliary_function_call_sites()
    else:
        polling_symbol = find_symbol(polling_symbol_name)
        polling_returns = function_exit_sites(polling_symbol_name)
        override_returns = env_addr_list("TRUSTDRIVE_POLLING_EXIT_ADDRS")
        if override_returns:
            polling_returns = override_returns

    avatar = Avatar(arch=archs.arm.ARM_CORTEX_M3, output_directory=OUT_DIR)

    jlink = None
    if not no_jlink:
        logger.debug("[+] Creating the JLinkTarget")
        jlink = avatar.add_target(JLinkTarget)
        jlink.serial = int(os.environ.get("LAELAPS_JLINK_SERIAL", "1050037842"))
        jlink.device = "NRF5340_XXAA_APP"
        jlink.interface = "swd"
    else:
        logger.debug("[+] LAELAPS_NO_JLINK=1: running without hardware target")

    if placement_mode:
        placement_policy["mode"] = placement_mode
    logger.debug("[+] Placement mode: %s", placement_mode)
    logger.debug("[+] Capture mode: %s", capture_mode)
    if capture_mode == "trigger":
        logger.debug("[+] Trigger symbol: %s", trigger_symbol_name)
    elif use_polling_markers:
        logger.debug("[+] Polling marker mode: auxiliary_function call sites")
    else:
        logger.debug("[+] Polling symbol: %s", polling_symbol_name)
        logger.debug("[+] Polling IRQ bridge: %s", polling_irq_bridge)
        logger.debug("[+] QEMU IRQ injection: %s", inject_qemu_irqs)
        logger.debug("[+] QEMU IRQ list: %s", os.environ.get("LAELAPS_QEMU_IRQS", "<all-active>"))
        logger.debug("[+] QEMU IRQ interval: %.3fs", qemu_irq_interval_s)
    logger.debug("[+] TrustDrive trace file: %s", trace_file)
    logger.debug("[+] Hardware entry wait window: %.1fs", hardware_entry_wait_s)
    logger.debug("[+] Wait heartbeat interval: %.1fs", heartbeat_s)

    logger.debug("[+] Creating the QEMUTarget")
    qemu = avatar.add_target(
        QemuTarget,
        name="qemu",
        gdb_port=gdb_port,
        gdb_executable=GDB_EXECUTABLE_PATH,
        firmware=sample,
        cpu_model="cortex-m33",
        machine="flex-m33",
        qmp_port=qmp_port,
        executable=QEMU_PATH,
        raw=RAW_BIBARY,
        interval=qemu_irq_interval_s if inject_qemu_irqs else 0,
    )

    logger.debug("[+] Creating the AngrTarget")
    angr = avatar.add_target(
        AngrTarget,
        binary=sample,
        ram_file=RAM_FILE,
        name="angr",
        load_options={
            "main_opts": {
                "backend": "blob",
                "custom_arch": "ARM",
                "custom_base_addr": LOAD_OFFSET,
                "custom_entry_point": 0x1001,
            }
        },
    )

    with open(sample, "rb") as binary_file:
        ROM = binary_file.read()

    ram = avatar.add_memory_range(
        RAM_FILE["start"],
        RAM_FILE["size"],
        name="ram",
        permissions="rw-",
    )
    avatar.add_memory_range(
        ROM_FILE["start"],
        ROM_FILE["size"],
        name="rom",
        file=sample,
        permissions="r-x",
        alias=ROM_FILE["alias"],
    )

    perips = []
    ignore_peripherals = {
        "peripheral": (0x50000000, 0x00020000),
        "GPIO": (0x50800000, 0x01000000),
    }
    for name, addr in ignore_peripherals.items():
        _perip = avatar.add_memory_range(
            addr[0],
            addr[1],
            name=name,
            emulate=peripheral.IgnorePeripheral,
            rom=ROM,
            rom_offset=ROM_START,
            stopHooks=stopHooks,
            qemu_target=qemu,
            angr_target=angr,
            alg=utils.Alg_Enum.Explore_Single_Explore_All,
            asserts=ASSERT_FUNC,
            fixedPeriV=FIXPERIPHERALV,
            debug_port=DEBUG_PORT,
            forward_depth=30,
            depth=20,
            his=300,
            jlink_target=jlink,
            is_use_real=(not no_jlink),
            placementPolicy=placement_policy,
            placementMode=placement_mode,
            trace_file=trace_file,
            permissions="rw-",
        )
        perips.append(_perip.python_peripheral)

    evidence = CaptureEvidence(OUT_DIR, ELF_SAMPLE, sample, QEMU_PATH, placement_policy)
    evidence.data['capture_mode'] = capture_mode
    evidence.data['polling_irq_bridge'] = polling_irq_bridge
    evidence.data['irq_delivery_note'] = (
        'Host-invoked original ISR with bounded hardware-pending event drain; not a native IRQ race measurement.'
        if polling_irq_bridge else 'See configured QEMU IRQ mechanism.')
    evidence.save()
    logger.debug("[+] Initializing the targets")
    try:
        avatar.init_targets()
        if not no_jlink:
            # EasyDMA updates SRAM while the physical CPU is halted. SEGGER's
            # default DLL cache can otherwise return the entry snapshot again.
            cache_result = jlink.protocols.execution.jlink.exec_command('SetEnableMemCache = 0')
            # PyLink checks the DLL error buffer and raises for command errors;
            # this command's return value can be the previous setting (1).
            evidence.data['hardware_read_cache_disabled'] = True
            evidence.data['cache_command_result'] = cache_result
            evidence.save()

        entry_addr = (
            trigger_symbol["addr"]
            if capture_mode == "trigger"
            else (auxiliary_calls[0] if use_polling_markers else polling_symbol["addr"])
        )
        hardware_entry_addr = resolve_symbol_or_addr(
            os.environ.get("TRUSTDRIVE_HARDWARE_ENTRY"),
            None,
        ) or entry_addr
        entry_r0_override = env_optional_int("TRUSTDRIVE_ENTRY_R0")

        if not no_jlink:
            if reset_hardware:
                try:
                    jlink.reset()
                except Exception:
                    logger.exception("jlink.reset failed")
                    raise
            else:
                logger.debug(
                    "[+] Attaching to already-running hardware; set LAELAPS_JLINK_RESET=1 for a cold boot"
                )

            try:
                jlink.stop()
            except Exception as exc:
                logger.debug("jlink.stop ignored: %s", exc)

            jlink_entry_bp = jlink.set_breakpoint(hardware_entry_addr)
            jlink.cont()
            wait_for_target_state(
                jlink,
                TargetStates.STOPPED,
                timeout_s=hardware_entry_wait_s,
                heartbeat_s=heartbeat_s,
                description="hardware entry breakpoint %#x" % hardware_entry_addr,
            )
            if not _pc_matches(jlink.read_register("pc"), hardware_entry_addr):
                raise RuntimeError("Hardware stopped outside the requested transaction entry")
            evidence.verify_flash(jlink, sample)
            evidence.boundary(jlink, "hardware_entry")
            if os.environ.get('TRUSTDRIVE_MPU_REVISION_CASE'):
                from concolic import mpu_revision as revision
                if os.environ['TRUSTDRIVE_MPU_REVISION_CASE'] == 'held_busy':
                    evidence.data['mpu_state_preparation'] = revision.prepare_held_busy(jlink.protocols.execution.jlink)
                evidence.data['mpu_fault_setup'] = revision.prepare_fault(
                    os.environ['TRUSTDRIVE_MPU_REVISION_CASE'],
                    lambda addr: int(jlink.read_memory(addr, 4)),
                    lambda addr, value: jlink.write_memory(addr, 4, value))
                if os.environ['TRUSTDRIVE_MPU_REVISION_CASE'] == 'irq_timeout':
                    from concolic.mpu_timeout_revision import snapshot_context
                    evidence.data['mpu_timeout_context'] = snapshot_context(jlink.protocols.execution.jlink)
                evidence.save()
            remove_breakpoints(jlink, [jlink_entry_bp])

            logger.debug("[+] Sync data")
            avatar.transfer_state(jlink, qemu, synced_ranges=[ram])
            if os.environ.get('TRUSTDRIVE_MPU_REVISION_CASE') == 'irq_timeout':
                from concolic.mpu_timeout_revision import install_context
                evidence.data['mpu_context_restore'] = install_context(qemu, evidence.data['mpu_timeout_context'])
            evidence.data['hardware_cpuid'] = int(jlink.read_memory(0xe000ed00, 4))
            evidence.data['qemu_cpuid'] = int(qemu.read_memory(0xe000ed00, 4))
            if any(((evidence.data[key] >> 4) & 0xfff) != 0xd21
                   for key in ('hardware_cpuid', 'qemu_cpuid')):
                raise RuntimeError("MPU6050 recording requires physical and emulated Cortex-M33 CPUs")
            evidence.save()
        else:
            logger.debug("[+] Skipping JLink sync (no hardware mode)")

        if entry_r0_override is not None:
            qemu.write_register("r0", entry_r0_override)
        qemu.write_register("pc", entry_addr)
        evidence.boundary(qemu, "transaction_entry")

        logger.debug("[+] Running in QEMU")
        if capture_mode == "trigger":
            run_trigger_capture(qemu, perips, entry_addr, trigger_returns)
        elif use_polling_markers:
            run_polling_capture(qemu, perips, auxiliary_calls)
        elif polling_irq_bridge:
            run_polling_irq_bridge_capture(qemu, perips, entry_addr, polling_returns, evidence, jlink)
        else:
            run_function_capture(qemu, perips, entry_addr, polling_returns, "polling")

        end_recording_epoch(perips, reason="driver_end")
        if os.environ.get('TRUSTDRIVE_OUTPUT_SYMBOL'):
            output = object_symbol(os.environ['TRUSTDRIVE_OUTPUT_SYMBOL'])
            length = object_symbol(os.environ['TRUSTDRIVE_OUTPUT_LENGTH_SYMBOL'])
            count = int(qemu.read_memory(length['addr'], 4))
            if not 0 <= count <= output['size'] <= 4096:
                raise RuntimeError('Application output length exceeds its ELF object')
            evidence.data['application_output'] = dict(address=output['addr'], length=count,
                raw_value=bytes(qemu.read_memory(output['addr'], 1, count, raw=True)).hex())
        if not no_jlink:
            evidence.finish(qemu)
        logger.debug("[+] Run complete")
        if keep_alive:
            logger.debug("[+] LAELAPS_KEEP_ALIVE=1: keeping process alive for logs")
            while True:
                time.sleep(1)
    except KeyboardInterrupt:
        evidence.fail("KeyboardInterrupt")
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
