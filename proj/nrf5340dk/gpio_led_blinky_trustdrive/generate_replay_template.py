#!/usr/bin/env python3
# -*- coding: utf-8 -*-

import argparse
import json
import os
import re


READ_RE = re.compile(
    r"\[\+\] Read: (?P<peripheral>[^,]+), at: (?P<addr>0x[0-9a-fA-F]+)"
    r"\((?P<offset>0x[0-9a-fA-F]+)\), size: (?P<size>0x[0-9a-fA-F]+)"
    r"(?:, value: (?P<value>0x[0-9a-fA-F]+))?, pc: (?P<pc>0x[0-9a-fA-F]+)"
)
WRITE_RE = re.compile(
    r"\[\+\] Write: (?P<peripheral>[^ ]+) at: (?P<addr>0x[0-9a-fA-F]+)"
    r"\((?P<offset>0x[0-9a-fA-F]+)\), size: (?P<size>0x[0-9a-fA-F]+), "
    r"value: (?P<value>0x[0-9a-fA-F]+), pc: (?P<pc>0x[0-9a-fA-F]+)"
)
JLINK_READ_RE = re.compile(
    r"Read from jlink, ADDR:(?P<addr>0x[0-9a-fA-F]+), VALUE:(?P<value>0x[0-9a-fA-F]+)"
)


def parse_int(value):
    if value is None:
        return None
    return int(value, 16)


def parse_log(path):
    records = []
    pending_read = None

    with open(path, "r", encoding="utf-8", errors="replace") as log_file:
        for line in log_file:
            write_match = WRITE_RE.search(line)
            if write_match:
                pending_read = None
                records.append({
                    "index": len(records),
                    "op": "write",
                    "peripheral": write_match.group("peripheral"),
                    "addr": parse_int(write_match.group("addr")),
                    "offset": parse_int(write_match.group("offset")),
                    "size": parse_int(write_match.group("size")),
                    "value": parse_int(write_match.group("value")),
                    "pc": parse_int(write_match.group("pc")),
                    "value_source": "qemu",
                })
                continue

            read_match = READ_RE.search(line)
            if read_match:
                record = {
                    "index": len(records),
                    "op": "read",
                    "peripheral": read_match.group("peripheral"),
                    "addr": parse_int(read_match.group("addr")),
                    "offset": parse_int(read_match.group("offset")),
                    "size": parse_int(read_match.group("size")),
                    "value": parse_int(read_match.group("value")),
                    "pc": parse_int(read_match.group("pc")),
                    "value_source": "log" if read_match.group("value") else "missing",
                }
                records.append(record)
                pending_read = record if record["value"] is None else None
                continue

            jlink_match = JLINK_READ_RE.search(line)
            if jlink_match and pending_read is not None:
                addr = parse_int(jlink_match.group("addr"))
                if pending_read["addr"] == addr:
                    pending_read["value"] = parse_int(jlink_match.group("value"))
                    pending_read["value_source"] = "jlink"
                    pending_read = None

    return records


def write_jsonl(records, path):
    with open(path, "w", encoding="utf-8") as output:
        for record in records:
            output.write(json.dumps(record, sort_keys=True) + "\n")


def c_hex(value):
    if value is None:
        return "0x00000000u"
    return "0x%08xu" % value


def is_power_of_two(value):
    return value is not None and value != 0 and (value & (value - 1)) == 0


def bit_index(value):
    if not is_power_of_two(value):
        return None
    index = 0
    while value > 1:
        value >>= 1
        index += 1
    return index


def infer_gpio_driver(records):
    gpio_records = [record for record in records if record.get("peripheral") == "GPIO"]
    if not gpio_records:
        return None

    mask = None
    for record in gpio_records:
        if record["op"] == "write" and is_power_of_two(record.get("value")):
            mask = record["value"]
            break
    if mask is None:
        return None

    pin = bit_index(mask)
    pin_cnf_addr = None
    pin_cnf_value = None
    out_addr = None
    outset_addr = None
    outclr_addr = None
    active_addr = None
    active_value = None

    for index in range(len(gpio_records) - 1):
        first = gpio_records[index]
        second = gpio_records[index + 1]
        if (
            first["op"] == "read"
            and second["op"] == "write"
            and first["addr"] == second["addr"]
        ):
            pin_cnf_addr = first["addr"]
            pin_cnf_value = second["value"]
            break

    for index in range(len(gpio_records) - 2):
        first = gpio_records[index]
        second = gpio_records[index + 1]
        third = gpio_records[index + 2]
        if (
            first["op"] == "read"
            and second["op"] == "write"
            and third["op"] == "write"
            and second["addr"] == first["addr"] + 4
            and third["addr"] == first["addr"] + 8
        ):
            out_addr = first["addr"]
            outset_addr = second["addr"]
            outclr_addr = third["addr"]
            break

    if pin_cnf_addr is not None:
        for record in gpio_records:
            if record["op"] == "write" and record["addr"] != pin_cnf_addr and record["value"] == mask:
                active_addr = record["addr"]
                active_value = record["value"]
                break

    if pin_cnf_addr is None or pin_cnf_value is None or out_addr is None:
        return None

    return {
        "mask": mask,
        "pin": pin,
        "pin_cnf_addr": pin_cnf_addr,
        "pin_cnf_value": pin_cnf_value,
        "out_addr": out_addr,
        "outset_addr": outset_addr,
        "outclr_addr": outclr_addr,
        "active_addr": active_addr or outclr_addr,
        "active_value": active_value or mask,
    }


def generate_gpio_driver_c(records):
    gpio = infer_gpio_driver(records)
    if gpio is None:
        return []

    lines = []
    lines.append("/*")
    lines.append(" * Heuristic GPIO function-style driver.")
    lines.append(" * This is inferred from the MMIO trace plus known Zephyr/Nordic GPIO semantics.")
    lines.append(" * It is not proven by a single concrete record. Use symbolic execution or")
    lines.append(" * multiple traces to validate unobserved paths before treating it as final.")
    lines.append(" */")
    lines.append("#define TRUSTDRIVE_GPIO_LED0_PIN       %uu" % gpio["pin"])
    lines.append("#define TRUSTDRIVE_GPIO_LED0_MASK      %s" % c_hex(gpio["mask"]))
    lines.append("#define TRUSTDRIVE_GPIO_LED0_OUT       %s" % c_hex(gpio["out_addr"]))
    lines.append("#define TRUSTDRIVE_GPIO_LED0_OUTSET    %s" % c_hex(gpio["outset_addr"]))
    lines.append("#define TRUSTDRIVE_GPIO_LED0_OUTCLR    %s" % c_hex(gpio["outclr_addr"]))
    lines.append("#define TRUSTDRIVE_GPIO_LED0_PIN_CNF   %s" % c_hex(gpio["pin_cnf_addr"]))
    lines.append("#define TRUSTDRIVE_GPIO_LED0_PIN_CONF  %s" % c_hex(gpio["pin_cnf_value"]))
    lines.append("")
    lines.append("static inline int trustdrive_gpio_pin_configure_dt_output_active(void)")
    lines.append("{")
    lines.append("    uint32_t value;")
    lines.append("    trustdrive_write32(%s, %s);" % (c_hex(gpio["active_addr"]), c_hex(gpio["active_value"])))
    lines.append("    value = trustdrive_read32(TRUSTDRIVE_GPIO_LED0_PIN_CNF);")
    lines.append("    (void)value;")
    lines.append("    trustdrive_write32(TRUSTDRIVE_GPIO_LED0_PIN_CNF, TRUSTDRIVE_GPIO_LED0_PIN_CONF);")
    lines.append("    return 0;")
    lines.append("}")
    lines.append("")
    lines.append("static inline int trustdrive_gpio_pin_toggle_dt(void)")
    lines.append("{")
    lines.append("    uint32_t value = trustdrive_read32(TRUSTDRIVE_GPIO_LED0_OUT);")
    lines.append("    uint32_t set_mask = TRUSTDRIVE_GPIO_LED0_MASK & ~value;")
    lines.append("    uint32_t clear_mask = TRUSTDRIVE_GPIO_LED0_MASK & value;")
    lines.append("    trustdrive_write32(TRUSTDRIVE_GPIO_LED0_OUTSET, set_mask);")
    lines.append("    trustdrive_write32(TRUSTDRIVE_GPIO_LED0_OUTCLR, clear_mask);")
    lines.append("    return 0;")
    lines.append("}")
    lines.append("")
    lines.append("#ifdef TRUSTDRIVE_REPLACE_ZEPHYR_GPIO_API")
    lines.append("#define gpio_pin_configure_dt(spec, flags) trustdrive_gpio_pin_configure_dt_output_active()")
    lines.append("#define gpio_pin_toggle_dt(spec) trustdrive_gpio_pin_toggle_dt()")
    lines.append("#endif")
    lines.append("")
    return lines


def generate_c(records, include_inferred_driver=False):
    lines = []
    lines.append("/*")
    lines.append(" * Generated from Laelaps MMIO log.")
    lines.append(" * trustdrive_replay_all() is a linear replay of one observed execution.")
    if include_inferred_driver:
        lines.append(" * Optional function-style helpers are heuristic and not path-coverage proof.")
    lines.append(" */")
    lines.append("#include <stddef.h>")
    lines.append("#include <stdint.h>")
    lines.append("")
    lines.append("#define TRUSTDRIVE_MMIO_READ  0u")
    lines.append("#define TRUSTDRIVE_MMIO_WRITE 1u")
    lines.append("")
    lines.append("typedef struct {")
    lines.append("    uint8_t op;")
    lines.append("    uint8_t size;")
    lines.append("    uint8_t has_value;")
    lines.append("    uint8_t reserved;")
    lines.append("    uint32_t addr;")
    lines.append("    uint32_t value;")
    lines.append("    uint32_t pc;")
    lines.append("} trustdrive_mmio_record_t;")
    lines.append("")
    lines.append("static const trustdrive_mmio_record_t trustdrive_mmio_records[] = {")
    for record in records:
        op = "TRUSTDRIVE_MMIO_WRITE" if record["op"] == "write" else "TRUSTDRIVE_MMIO_READ"
        has_value = "1u" if record.get("value") is not None else "0u"
        comment = "%s %s pc=%s source=%s" % (
            record.get("peripheral", "peripheral"),
            record["op"],
            c_hex(record.get("pc")),
            record.get("value_source", "unknown"),
        )
        lines.append(
            "    { %s, %uu, %s, 0u, %s, %s, %s }, /* %s */" % (
                op,
                record["size"],
                has_value,
                c_hex(record["addr"]),
                c_hex(record.get("value")),
                c_hex(record.get("pc")),
                comment,
            )
        )
    lines.append("};")
    lines.append("")
    lines.append("#define TRUSTDRIVE_MMIO_RECORD_COUNT \\")
    lines.append("    (sizeof(trustdrive_mmio_records) / sizeof(trustdrive_mmio_records[0]))")
    lines.append("")
    lines.append("#ifndef TRUSTDRIVE_MMIO_READ8")
    lines.append("#define TRUSTDRIVE_MMIO_READ8(addr) (*(volatile uint8_t *)(uintptr_t)(addr))")
    lines.append("#endif")
    lines.append("#ifndef TRUSTDRIVE_MMIO_READ16")
    lines.append("#define TRUSTDRIVE_MMIO_READ16(addr) (*(volatile uint16_t *)(uintptr_t)(addr))")
    lines.append("#endif")
    lines.append("#ifndef TRUSTDRIVE_MMIO_READ32")
    lines.append("#define TRUSTDRIVE_MMIO_READ32(addr) (*(volatile uint32_t *)(uintptr_t)(addr))")
    lines.append("#endif")
    lines.append("#ifndef TRUSTDRIVE_MMIO_WRITE8")
    lines.append("#define TRUSTDRIVE_MMIO_WRITE8(addr, value) (*(volatile uint8_t *)(uintptr_t)(addr) = (uint8_t)(value))")
    lines.append("#endif")
    lines.append("#ifndef TRUSTDRIVE_MMIO_WRITE16")
    lines.append("#define TRUSTDRIVE_MMIO_WRITE16(addr, value) (*(volatile uint16_t *)(uintptr_t)(addr) = (uint16_t)(value))")
    lines.append("#endif")
    lines.append("#ifndef TRUSTDRIVE_MMIO_WRITE32")
    lines.append("#define TRUSTDRIVE_MMIO_WRITE32(addr, value) (*(volatile uint32_t *)(uintptr_t)(addr) = (uint32_t)(value))")
    lines.append("#endif")
    lines.append("")
    lines.append("static inline void trustdrive_mmio_barrier(void)")
    lines.append("{")
    lines.append("#if defined(__arm__) || defined(__thumb__)")
    lines.append("    __asm__ volatile(\"dsb sy\" ::: \"memory\");")
    lines.append("#else")
    lines.append("    __asm__ volatile(\"\" ::: \"memory\");")
    lines.append("#endif")
    lines.append("}")
    lines.append("")
    lines.append("static inline uint32_t trustdrive_read32(uint32_t addr)")
    lines.append("{")
    lines.append("    uint32_t value = TRUSTDRIVE_MMIO_READ32(addr);")
    lines.append("    trustdrive_mmio_barrier();")
    lines.append("    return value;")
    lines.append("}")
    lines.append("")
    lines.append("static inline void trustdrive_write32(uint32_t addr, uint32_t value)")
    lines.append("{")
    lines.append("    TRUSTDRIVE_MMIO_WRITE32(addr, value);")
    lines.append("    trustdrive_mmio_barrier();")
    lines.append("}")
    lines.append("")
    lines.append("static inline uint32_t trustdrive_mmio_read(const trustdrive_mmio_record_t *record)")
    lines.append("{")
    lines.append("#ifdef TRUSTDRIVE_USE_RECORDED_READS")
    lines.append("    return record->value;")
    lines.append("#else")
    lines.append("    uint32_t value = 0u;")
    lines.append("    if (record->size == 1u) {")
    lines.append("        value = TRUSTDRIVE_MMIO_READ8(record->addr);")
    lines.append("    } else if (record->size == 2u) {")
    lines.append("        value = TRUSTDRIVE_MMIO_READ16(record->addr);")
    lines.append("    } else {")
    lines.append("        value = TRUSTDRIVE_MMIO_READ32(record->addr);")
    lines.append("    }")
    lines.append("    trustdrive_mmio_barrier();")
    lines.append("    return value;")
    lines.append("#endif")
    lines.append("}")
    lines.append("")
    lines.append("static inline void trustdrive_mmio_write(const trustdrive_mmio_record_t *record)")
    lines.append("{")
    lines.append("    if (record->size == 1u) {")
    lines.append("        TRUSTDRIVE_MMIO_WRITE8(record->addr, record->value);")
    lines.append("    } else if (record->size == 2u) {")
    lines.append("        TRUSTDRIVE_MMIO_WRITE16(record->addr, record->value);")
    lines.append("    } else {")
    lines.append("        TRUSTDRIVE_MMIO_WRITE32(record->addr, record->value);")
    lines.append("    }")
    lines.append("    trustdrive_mmio_barrier();")
    lines.append("}")
    lines.append("")
    lines.append("static inline uint32_t trustdrive_replay_record(const trustdrive_mmio_record_t *record)")
    lines.append("{")
    lines.append("    if (record->op == TRUSTDRIVE_MMIO_WRITE) {")
    lines.append("        trustdrive_mmio_write(record);")
    lines.append("        return record->value;")
    lines.append("    }")
    lines.append("    return trustdrive_mmio_read(record);")
    lines.append("}")
    lines.append("")
    lines.append("static inline size_t trustdrive_replay_all(void)")
    lines.append("{")
    lines.append("    size_t mismatch_count = 0u;")
    lines.append("    for (size_t i = 0u; i < TRUSTDRIVE_MMIO_RECORD_COUNT; ++i) {")
    lines.append("        const trustdrive_mmio_record_t *record = &trustdrive_mmio_records[i];")
    lines.append("        uint32_t value = trustdrive_replay_record(record);")
    lines.append("#ifdef TRUSTDRIVE_COMPARE_READS")
    lines.append("        if (record->op == TRUSTDRIVE_MMIO_READ && record->has_value && value != record->value) {")
    lines.append("            ++mismatch_count;")
    lines.append("        }")
    lines.append("#else")
    lines.append("        (void)value;")
    lines.append("#endif")
    lines.append("    }")
    lines.append("    return mismatch_count;")
    lines.append("}")
    lines.append("")
    if include_inferred_driver:
        lines.extend(generate_gpio_driver_c(records))
    return "\n".join(lines)


def write_c(records, path, include_inferred_driver=False):
    with open(path, "w", encoding="utf-8") as output:
        output.write(generate_c(records, include_inferred_driver=include_inferred_driver))


def generate_report(records, include_inferred_driver=False):
    lines = []
    read_count = sum(1 for record in records if record["op"] == "read")
    write_count = sum(1 for record in records if record["op"] == "write")
    lines.append("# TrustDrive Replay Report")
    lines.append("")
    lines.append("- Records: %d" % len(records))
    lines.append("- Reads: %d" % read_count)
    lines.append("- Writes: %d" % write_count)
    lines.append("- Linear replay coverage: one observed execution path")
    lines.append("- Inferred driver emitted: %s" % ("yes, heuristic" if include_inferred_driver else "no"))
    lines.append("")

    gpio = infer_gpio_driver(records)
    if gpio is None:
        lines.append("No GPIO driver pattern was inferred from this trace.")
        return "\n".join(lines) + "\n"

    observed_out = None
    observed_set = None
    observed_clear = None
    for index, record in enumerate(records):
        if record["op"] == "read" and record["addr"] == gpio["out_addr"]:
            observed_out = record.get("value")
            if index + 2 < len(records):
                maybe_set = records[index + 1]
                maybe_clear = records[index + 2]
                if maybe_set["addr"] == gpio["outset_addr"] and maybe_clear["addr"] == gpio["outclr_addr"]:
                    observed_set = maybe_set.get("value")
                    observed_clear = maybe_clear.get("value")
            break

    lines.append("## Inferred GPIO Driver")
    lines.append("")
    if not include_inferred_driver:
        lines.append("GPIO-shaped MMIO was detected, but no function-style driver was emitted.")
        lines.append("Pass --infer-gpio-driver to generate a heuristic helper from Zephyr/Nordic semantics.")
        lines.append("")
    lines.append("- Pin: %u" % gpio["pin"])
    lines.append("- Mask: %s" % c_hex(gpio["mask"]))
    lines.append("- OUT: %s" % c_hex(gpio["out_addr"]))
    lines.append("- OUTSET: %s" % c_hex(gpio["outset_addr"]))
    lines.append("- OUTCLR: %s" % c_hex(gpio["outclr_addr"]))
    lines.append("- PIN_CNF: %s" % c_hex(gpio["pin_cnf_addr"]))
    lines.append("")
    lines.append("## Toggle Path Coverage")
    lines.append("")
    if observed_out is not None:
        observed_bit = 1 if (observed_out & gpio["mask"]) else 0
        lines.append("- Observed OUT value: %s" % c_hex(observed_out))
        lines.append("- Observed pin bit: %u" % observed_bit)
        lines.append("- Observed OUTSET write: %s" % c_hex(observed_set))
        lines.append("- Observed OUTCLR write: %s" % c_hex(observed_clear))
    else:
        lines.append("- Observed OUT value: unavailable")
    if include_inferred_driver:
        lines.append("- Heuristic pin bit 0 behavior: OUTSET=mask, OUTCLR=0")
        lines.append("- Heuristic pin bit 1 behavior: OUTSET=0, OUTCLR=mask")
    else:
        lines.append("- Unobserved opposite branch was not emitted into the default record.")
    lines.append("")
    lines.append("For path-complete driver generation, collect an additional trace with the opposite")
    lines.append("OUT bit state or run the peripheral read through symbolic execution and merge the traces.")
    return "\n".join(lines) + "\n"


def write_report(records, path, include_inferred_driver=False):
    with open(path, "w", encoding="utf-8") as output:
        output.write(generate_report(records, include_inferred_driver=include_inferred_driver))


def main():
    parser = argparse.ArgumentParser(description="Generate TF-M replay template from Laelaps MMIO log.")
    parser.add_argument("--input", default="./logfiles/laelaps.txt", help="input Laelaps MMIO log")
    parser.add_argument("--out-dir", default="./generated_replay", help="output directory")
    parser.add_argument("--prefix", default="trustdrive_mmio", help="output filename prefix")
    parser.add_argument("--peripheral", action="append", help="keep only this peripheral name; may repeat")
    parser.add_argument(
        "--infer-gpio-driver",
        action="store_true",
        help="emit heuristic GPIO function helpers inferred from trace plus known GPIO semantics",
    )
    args = parser.parse_args()

    records = parse_log(args.input)
    if args.peripheral:
        allowed = set(args.peripheral)
        records = [record for record in records if record.get("peripheral") in allowed]
        for index, record in enumerate(records):
            record["index"] = index

    os.makedirs(args.out_dir, exist_ok=True)
    jsonl_path = os.path.join(args.out_dir, args.prefix + ".jsonl")
    c_path = os.path.join(args.out_dir, args.prefix + "_replay.h")
    report_path = os.path.join(args.out_dir, args.prefix + "_report.md")
    write_jsonl(records, jsonl_path)
    write_c(records, c_path, include_inferred_driver=args.infer_gpio_driver)
    write_report(records, report_path, include_inferred_driver=args.infer_gpio_driver)

    read_count = sum(1 for record in records if record["op"] == "read")
    write_count = sum(1 for record in records if record["op"] == "write")
    print("records=%d reads=%d writes=%d" % (len(records), read_count, write_count))
    print("jsonl=%s" % jsonl_path)
    print("c_template=%s" % c_path)
    print("report=%s" % report_path)


if __name__ == "__main__":
    main()
