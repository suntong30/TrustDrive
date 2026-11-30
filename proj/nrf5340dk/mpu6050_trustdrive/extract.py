#!/usr/bin/env python3

import json
import os
import re
import subprocess


ELF_SAMPLE = "./zephyr.elf"
OBJDUMP_PATH = os.environ.get(
    "TRUSTDRIVE_OBJDUMP",
    "/home/user/avatar2/Laelaps/gcc-arm-none-eabi-9-2020-q2-update/bin/arm-none-eabi-objdump",
)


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
    items = symbol_table().get(name, [])
    if not items:
        raise RuntimeError("Cannot find symbol %s in zephyr.elf" % name)
    return items[0]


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


def report():
    result = {}
    try:
        trigger = find_symbol("handle_mpu6050_drdy")
        result["trigger_symbol"] = {
            "name": "handle_mpu6050_drdy",
            "addr": hex(trigger["addr"]),
            "size": trigger["size"],
            "exit_sites": [hex(site) for site in function_exit_sites("handle_mpu6050_drdy")],
        }
    except Exception as exc:
        result["trigger_symbol_error"] = str(exc)

    try:
        result["polling_markers"] = [hex(site) for site in auxiliary_function_call_sites()]
    except Exception as exc:
        result["polling_markers_error"] = str(exc)

    try:
        polling = find_symbol("process_mpu6050")
        result["polling_symbol"] = {
            "name": "process_mpu6050",
            "addr": hex(polling["addr"]),
            "size": polling["size"],
            "exit_sites": [hex(site) for site in function_exit_sites("process_mpu6050")],
            "default_qemu_irqs": [9],
        }
    except Exception as exc:
        result["polling_symbol_error"] = str(exc)
    return result


if __name__ == "__main__":
    print(json.dumps(report(), indent=2, sort_keys=True))
