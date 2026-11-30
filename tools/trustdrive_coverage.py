#!/usr/bin/env python3
"""Summarize TrustDrive transaction control-flow and validation coverage.

The script combines three artifacts from one recorder run:

* trustdrive_trace.jsonl: MMIO roles, placement decisions, validations, fallbacks
* qemu_err.txt: QEMU ``-d in_asm`` dynamic basic-block dump for the transaction
* zephyr.elf: symbol table and disassembly used to compute branch-edge sites

It intentionally reports transaction-slice coverage, not whole-driver static
coverage. The slice defaults to every ELF function with at least one executed
instruction in the QEMU transaction log, plus any function containing a traced
MMIO PC.
"""

import argparse
import collections
import csv
import json
import os
import re
import subprocess
import sys
from pathlib import Path
from typing import Dict, Iterable, List, Optional, Sequence, Set, Tuple


REPO_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_OBJDUMP = (
    REPO_ROOT
    / "gcc-arm-none-eabi-9-2020-q2-update"
    / "bin"
    / "arm-none-eabi-objdump"
)


class FunctionSymbol:
    def __init__(self, name, addr, size):
        self.name = name
        self.addr = addr
        self.size = size

    @property
    def end(self) -> int:
        return self.addr + self.size

    def contains(self, addr: int) -> bool:
        return self.size > 0 and self.addr <= addr < self.end


class Instruction:
    def __init__(self, addr, mnemonic, operands, function):
        self.addr = addr
        self.mnemonic = mnemonic
        self.operands = operands
        self.function = function


class BranchSite:
    def __init__(self, function, addr, mnemonic, target, fallthrough):
        self.function = function
        self.addr = addr
        self.mnemonic = mnemonic
        self.target = target
        self.fallthrough = fallthrough

    @property
    def edges(self) -> List[Tuple[str, int]]:
        result = []
        if self.target is not None:
            result.append(("target", self.target))
        if self.fallthrough is not None:
            result.append(("fallthrough", self.fallthrough))
        return result


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project-dir", type=Path, help="Project directory with zephyr.elf")
    parser.add_argument("--run-dir", type=Path, help="Recorder log directory")
    parser.add_argument("--trace", type=Path, help="trustdrive_trace.jsonl path")
    parser.add_argument("--qemu-err", type=Path, help="qemu_err.txt path")
    parser.add_argument("--elf", type=Path, help="ELF path")
    parser.add_argument("--label", default=None, help="Label for the output row")
    parser.add_argument(
        "--entry-symbol",
        action="append",
        default=[],
        help="Function symbol to force into the transaction slice",
    )
    parser.add_argument(
        "--mmio-slice-only",
        action="store_true",
        help="Use only functions containing traced MMIO PCs and entry symbols",
    )
    parser.add_argument(
        "--objdump",
        default=str(DEFAULT_OBJDUMP if DEFAULT_OBJDUMP.exists() else "arm-none-eabi-objdump"),
        help="objdump executable",
    )
    parser.add_argument("--csv", type=Path, help="Write one CSV row to this path")
    parser.add_argument(
        "--details",
        action="store_true",
        help="Print slice function names and unresolved branch sites",
    )
    return parser.parse_args()


def resolve_paths(args: argparse.Namespace) -> Tuple[Path, Path, Path, str]:
    project_dir = args.project_dir.resolve() if args.project_dir else None
    run_dir = args.run_dir.resolve() if args.run_dir else None

    trace = args.trace.resolve() if args.trace else None
    qemu_err = args.qemu_err.resolve() if args.qemu_err else None
    elf = args.elf.resolve() if args.elf else None

    if run_dir:
        trace = trace or run_dir / "trustdrive_trace.jsonl"
        qemu_err = qemu_err or run_dir / "qemu_err.txt"
    if project_dir:
        elf = elf or project_dir / "zephyr.elf"

    missing = []
    for name, path in (("trace", trace), ("qemu_err", qemu_err), ("elf", elf)):
        if path is None or not path.exists():
            missing.append("%s=%s" % (name, path))
    if missing:
        raise SystemExit("Missing required artifact(s): " + ", ".join(missing))

    if args.label:
        label = args.label
    elif project_dir and run_dir:
        label = "%s/%s" % (project_dir.name, run_dir.name)
    elif run_dir:
        label = run_dir.name
    else:
        label = trace.parent.name
    return trace, qemu_err, elf, label


def run_objdump(objdump: str, elf: Path, *args: str) -> str:
    cmd = [objdump] + list(args) + [str(elf)]
    try:
        return subprocess.check_output(cmd, universal_newlines=True)
    except FileNotFoundError as exc:
        raise SystemExit("objdump not found: %s" % objdump) from exc
    except subprocess.CalledProcessError as exc:
        raise SystemExit("objdump failed: %s" % " ".join(cmd)) from exc


def parse_symbols(objdump: str, elf: Path) -> List[FunctionSymbol]:
    output = run_objdump(objdump, elf, "-t")
    symbols: List[FunctionSymbol] = []
    line_re = re.compile(
        r"^([0-9a-fA-F]+)\s+\w+\s+F\s+\.?text\s+([0-9a-fA-F]+)\s+(.+)$"
    )
    for raw in output.splitlines():
        match = line_re.match(raw.strip())
        if not match:
            continue
        addr = int(match.group(1), 16)
        size = int(match.group(2), 16)
        name = match.group(3).strip()
        if size <= 0:
            continue
        symbols.append(FunctionSymbol(name=name, addr=addr, size=size))
    symbols.sort(key=lambda item: (item.addr, item.size, item.name))
    return symbols


def build_function_lookup(symbols: Sequence[FunctionSymbol]):
    starts = sorted(symbols, key=lambda item: item.addr)

    def lookup(addr: int) -> Optional[FunctionSymbol]:
        lo = 0
        hi = len(starts)
        while lo < hi:
            mid = (lo + hi) // 2
            if starts[mid].addr <= addr:
                lo = mid + 1
            else:
                hi = mid
        for idx in range(lo - 1, max(-1, lo - 8), -1):
            sym = starts[idx]
            if sym.contains(addr):
                return sym
        return None

    return lookup


def parse_disassembly(objdump: str, elf: Path, symbols: Sequence[FunctionSymbol]) -> Dict[int, Instruction]:
    output = run_objdump(objdump, elf, "-d")
    lookup = build_function_lookup(symbols)
    insn_re = re.compile(
        r"^\s*([0-9a-fA-F]+):\s+(?:[0-9a-fA-F]{2,8}\s+)+\s*"
        r"([A-Za-z][A-Za-z0-9_.]*)\s*(.*)$"
    )
    instructions: Dict[int, Instruction] = {}
    for raw in output.splitlines():
        match = insn_re.match(raw)
        if not match:
            continue
        addr = int(match.group(1), 16)
        mnemonic = match.group(2).lower()
        operands = match.group(3).strip()
        sym = lookup(addr)
        instructions[addr] = Instruction(
            addr=addr,
            mnemonic=mnemonic,
            operands=operands,
            function=sym.name if sym else None,
        )
    return instructions


COND_BRANCHES = {
    "beq",
    "bne",
    "bcs",
    "bcc",
    "bhs",
    "blo",
    "bmi",
    "bpl",
    "bvs",
    "bvc",
    "bhi",
    "bls",
    "bge",
    "blt",
    "bgt",
    "ble",
}


def normalize_mnemonic(mnemonic: str) -> str:
    return mnemonic.split(".", 1)[0].lower()


def is_conditional_branch(mnemonic: str) -> bool:
    base = normalize_mnemonic(mnemonic)
    return base in COND_BRANCHES or base in {"cbz", "cbnz"}


def parse_branch_target(operands: str) -> Optional[int]:
    match = re.search(r"\b([0-9a-fA-F]{3,})\s+<", operands)
    if match:
        return int(match.group(1), 16)
    match = re.search(r"#?0x([0-9a-fA-F]+)", operands)
    if match:
        return int(match.group(1), 16)
    return None


def compute_branch_sites(instructions: Dict[int, Instruction]) -> List[BranchSite]:
    addrs = sorted(instructions)
    next_addr = {}
    for idx, addr in enumerate(addrs[:-1]):
        current = instructions[addr]
        nxt = instructions[addrs[idx + 1]]
        if current.function == nxt.function:
            next_addr[addr] = nxt.addr
    sites: List[BranchSite] = []
    for addr in addrs:
        insn = instructions[addr]
        if not insn.function or not is_conditional_branch(insn.mnemonic):
            continue
        sites.append(
            BranchSite(
                function=insn.function,
                addr=addr,
                mnemonic=insn.mnemonic,
                target=parse_branch_target(insn.operands),
                fallthrough=next_addr.get(addr),
            )
        )
    return sites


def parse_qemu_addresses(qemu_err: Path) -> List[int]:
    addr_re = re.compile(r"^0x([0-9a-fA-F]+):")
    addrs: List[int] = []
    with qemu_err.open("r", encoding="utf-8", errors="replace") as handle:
        for raw in handle:
            match = addr_re.match(raw.strip())
            if match:
                addrs.append(int(match.group(1), 16))
    return addrs


def parse_trace(trace: Path) -> Tuple[List[dict], Dict[str, object]]:
    records: List[dict] = []
    errors = 0
    with trace.open("r", encoding="utf-8", errors="replace") as handle:
        for raw in handle:
            line = raw.strip()
            if not line:
                continue
            try:
                records.append(json.loads(line))
            except json.JSONDecodeError:
                errors += 1
    return records, {"json_errors": errors}


def collect_ints(value) -> Iterable[int]:
    if value is None:
        return
    if isinstance(value, int):
        yield value
        return
    if isinstance(value, str):
        text = value.strip()
        if text:
            try:
                yield int(text, 0)
            except ValueError:
                pass
        return
    if isinstance(value, dict):
        for item in value.values():
            yield from collect_ints(item)
        return
    if isinstance(value, (list, tuple, set)):
        for item in value:
            yield from collect_ints(item)


def summarize_trace(records: Sequence[dict]) -> Dict[str, object]:
    kind_counts = collections.Counter(record.get("kind", "<missing>") for record in records)
    role_counts = collections.Counter()
    backend_counts = collections.Counter()
    mmio_pcs: Set[int] = set()
    symbolic_addrs: Set[int] = set()
    validation_failures = 0
    validation_ok = 0
    validation_total = 0
    validation_events = 0
    hardware_fallback_events = 0
    unresolved_events = 0
    final_stats: Dict[str, dict] = {}

    for record in records:
        kind = record.get("kind")
        role = record.get("role")
        backend = record.get("backend")
        if role:
            role_counts[str(role)] += 1
        if backend:
            backend_counts[str(backend)] += 1
        if isinstance(record.get("pc"), int):
            mmio_pcs.add(record["pc"] & ~1)
        if kind in {
            "symbolic_branch",
            "symbolic_path",
            "symbolic_input",
            "symbolic_read",
            "symbolic_solve",
        }:
            for value in collect_ints(record):
                if value < 0x50000000:
                    symbolic_addrs.add(value & ~1)
        if kind == "validate_status":
            validation_events += 1
            validation_total += 1
            if record.get("ok") is True:
                validation_ok += 1
            else:
                validation_failures += 1
        elif kind in {"validation_failure", "control_validation_fallback"}:
            validation_failures += 1
        if kind and ("fallback" in str(kind) or kind == "read_default_zero"):
            hardware_fallback_events += 1
        if kind and ("unresolved" in str(kind) or "unsupported" in str(kind)):
            unresolved_events += 1
        if kind == "stats":
            peripheral = str(record.get("peripheral", "peripheral"))
            final_stats[peripheral] = record

    stats_totals = collections.Counter()
    for stats in final_stats.values():
        for key in (
            "mmio_reads",
            "mmio_writes",
            "symbolic_reads",
            "validations",
            "validation_failures",
            "hardware_fallbacks",
            "poll_compressions",
            "batch_flushes",
        ):
            value = stats.get(key)
            if isinstance(value, int):
                stats_totals[key] += value

    validation_total = max(validation_total, stats_totals.get("validations", 0))
    validation_failures = max(
        validation_failures,
        stats_totals.get("validation_failures", 0),
    )
    hardware_fallback_events = max(
        hardware_fallback_events,
        stats_totals.get("hardware_fallbacks", 0),
    )

    return {
        "kind_counts": kind_counts,
        "role_counts": role_counts,
        "backend_counts": backend_counts,
        "mmio_pcs": mmio_pcs,
        "symbolic_addrs": symbolic_addrs,
        "validation_events": validation_events,
        "validation_total": validation_total,
        "validation_ok": validation_ok,
        "validation_failures": validation_failures,
        "hardware_fallbacks": hardware_fallback_events,
        "unresolved_events": unresolved_events,
        "stats_totals": stats_totals,
        "final_stats": final_stats,
    }


def covered_edges(sites: Sequence[BranchSite], covered_addrs: Set[int]) -> Tuple[int, int, List[BranchSite]]:
    covered = 0
    total = 0
    unresolved: List[BranchSite] = []
    for site in sites:
        site_total = 0
        site_covered = 0
        for _, dst in site.edges:
            site_total += 1
            if (dst & ~1) in covered_addrs:
                site_covered += 1
        total += site_total
        covered += site_covered
        if site_total and site_covered < site_total:
            unresolved.append(site)
    return covered, total, unresolved


def pct(value: int, total: int) -> str:
    if total <= 0:
        return "n/a"
    return "%.1f%%" % (100.0 * value / total)


def result_label(trace_summary: Dict[str, object], unresolved_edges: int) -> str:
    if trace_summary["validation_failures"]:
        return "needs review"
    if trace_summary["unresolved_events"]:
        return "unsupported"
    if unresolved_edges:
        return "synthesized+unexplored"
    return "synthesized"


def write_csv(path: Path, row: Dict[str, object]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    exists = path.exists()
    with path.open("a", newline="", encoding="utf-8") as handle:
        writer = csv.DictWriter(handle, fieldnames=list(row))
        if not exists:
            writer.writeheader()
        writer.writerow(row)


def main() -> int:
    args = parse_args()
    trace, qemu_err, elf, label = resolve_paths(args)
    symbols = parse_symbols(args.objdump, elf)
    lookup = build_function_lookup(symbols)
    instructions = parse_disassembly(args.objdump, elf, symbols)
    branch_sites = compute_branch_sites(instructions)
    qemu_addresses = parse_qemu_addresses(qemu_err)
    executed_addrs = {addr & ~1 for addr in qemu_addresses}
    records, parse_meta = parse_trace(trace)
    trace_summary = summarize_trace(records)

    executed_functions = {
        sym.name
        for addr in executed_addrs
        for sym in [lookup(addr)]
        if sym is not None
    }
    mmio_functions = {
        sym.name
        for addr in trace_summary["mmio_pcs"]
        for sym in [lookup(addr)]
        if sym is not None
    }
    entry_functions = {
        sym.name
        for name in args.entry_symbol
        for sym in symbols
        if sym.name == name
    }
    if args.mmio_slice_only:
        slice_functions = mmio_functions | entry_functions
    else:
        slice_functions = executed_functions | mmio_functions | entry_functions

    slice_sites = [site for site in branch_sites if site.function in slice_functions]
    dyn_edges, total_edges, unresolved_sites = covered_edges(slice_sites, executed_addrs)
    sym_edges, _, _ = covered_edges(slice_sites, trace_summary["symbolic_addrs"])
    unresolved_edges = total_edges - dyn_edges

    row = {
        "case": label,
        "slice_funcs": len(slice_functions),
        "cond_sites": len(slice_sites),
        "total_branch_edges": total_edges,
        "qemu_covered_edges": dyn_edges,
        "qemu_edge_cov": pct(dyn_edges, total_edges),
        "symbolic_edges": sym_edges,
        "validated_predicates": trace_summary["validation_total"],
        "validation_failures": trace_summary["validation_failures"],
        "hardware_fallbacks": trace_summary["hardware_fallbacks"],
        "unexplored_edges": unresolved_edges,
        "result": result_label(trace_summary, unresolved_edges),
    }

    headers = list(row)
    print("| " + " | ".join(headers) + " |")
    print("| " + " | ".join(["---"] * len(headers)) + " |")
    print("| " + " | ".join(str(row[key]) for key in headers) + " |")

    roles = ", ".join("%s=%d" % item for item in trace_summary["role_counts"].most_common())
    backends = ", ".join("%s=%d" % item for item in trace_summary["backend_counts"].most_common())
    stats = ", ".join("%s=%d" % item for item in trace_summary["stats_totals"].most_common())
    print()
    print("Trace events: records=%d, json_errors=%d" % (len(records), parse_meta["json_errors"]))
    print("Roles: %s" % (roles or "none"))
    print("Backends: %s" % (backends or "none"))
    print("Final stats: %s" % (stats or "none"))

    if args.details:
        print()
        print("Slice functions (%d):" % len(slice_functions))
        for name in sorted(slice_functions):
            print("- %s" % name)
        print()
        print("Unexplored conditional branch sites (%d):" % len(unresolved_sites))
        for site in unresolved_sites[:100]:
            edges = ", ".join("%s=0x%x" % edge for edge in site.edges)
            print("- %s 0x%x %s %s" % (site.function, site.addr, site.mnemonic, edges))
        if len(unresolved_sites) > 100:
            print("- ... %d more" % (len(unresolved_sites) - 100))

    if args.csv:
        write_csv(args.csv, row)
    return 0


if __name__ == "__main__":
    raise SystemExit("WITHDRAWN: this destination-membership method is invalid. "
                     "Use tools/trustdrive_edge_coverage.py with new execution logs.")
