#!/usr/bin/env python3
"""Manual data-origin annotation of all pinned GPIO conditional sites.

This adds no exclusions or experiments. CPU exclusive-monitor status is kept
separate from peripheral-derived status; raw coverage remains 85/130.
"""
import csv
from collections import Counter
import json
from pathlib import Path
from e1_camera_emulator import sha
from trustdrive_edge_coverage import Firmware, base, target

BASE=Path('revision_artifacts/e1_integrated_20261017')
OLD=Path('revision_artifacts/gpio_contract_audit/final_2026-09-13')

def main():
    BASE.mkdir(exist_ok=True)
    old=json.loads((OLD/'summary.json').read_text())
    elf=Path('proj/nrf5340dk/gpio_led_blinky_trustdrive/zephyr.elf')
    if sha(elf)!=old['elf_sha256']:raise ValueError('Pinned GPIO ELF changed')
    fw=Firmware(elf);rows=list(csv.DictReader((OLD/'edge_audit.csv').open()))
    explicit={
      'api_flags': [0x1b34,0x1b36,0x1b3a,0x1b3c,0x1b3e,0x1b42,0x1b52,0x1b5e,0x1b64,0x1b6a,
                    0x1b70,0x1bf4,0x1c36],
      'device_config_and_pin_number': [0x1b7c,0x1b84,0x1b88,0x2872],
      'propagated_software_resource_result': [0x740,0x1c02,0x1c30,0x1c60,0x2bde],
      'cpu_ram_exclusive_monitor_or_concurrent_update': [0x2626,0x2630,0x2632,0x2662,0x266c,0x266e],
      'driver_ram_bookkeeping': [0x260c,0x2650,0x2974,0x2990,0x2998,0x2a30,0x2a3e,
          0x2aba,0x2ac2,0x2b06,0x2bc6,0x2bca,0x2c32,0x2c3a,0x2c4a,0x2c82,0x2d2e,0x4bc4,0x4bcc],
      'bounded_software_counter': [0x299e],
      'caller_pointer_or_pointed_configuration': [0x2ab2,0x2afa,0x2b08,0x2b24,0x2b28,0x2b3c,0x2b5e,
          0x2bbc,0x2c2a,0x2c50,0x2c7a,0x2cbe,0x4b6c,0x4b70,0x4b78,0x4b80,0x4b88]
    }
    annotations={pc:category for category,pcs in explicit.items() for pc in pcs}
    if sum(len(x) for x in explicit.values())!=len(annotations):raise ValueError('Duplicate annotation')
    sites={int(x['source'],16) for x in rows}
    if sites!=set(annotations):raise ValueError('Incomplete manual site audit: '+repr(sites^set(annotations)))
    for r in rows:
        pc=int(r['source'],16);ins=fw.instructions[pc]
        if int(r['destination'],16) not in [pc+ins.size,target(ins)]:raise ValueError('Wrong ELF edge')
        if r['instruction']!=ins.mnemonic+' '+ins.op_str:raise ValueError('Instruction annotation changed')
        r.update(predicate_origin=annotations[pc],peripheral_value_dependent=False,
                 opcode_hex=bytes(ins.bytes).hex(),new_exclusion=False)
    with (BASE/'gpio_predicate_outcomes.csv').open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
    summary=dict(raw_sites=len(sites),raw_outcomes=len(rows),paired_observed=sum(r['paired_agreement_observed']=='True' for r in rows),
        category_sites=dict(Counter(annotations.values())),peripheral_value_dependent_sites=0,
        hardware_coverage_percentage=None,new_exclusions=0,
        preserved_contract_exclusions=old['contract_excluded_manual_audit'],retained_unobserved=old['not_observed_not_excluded'],
        method='Manual backward data-origin review of all 65 conditional sites against pinned disassembly; not a whole-program taint proof.',
        scope='Fixed GPIO P0.28 configure transaction and its declared helper closure. No interrupt handler or motor-motion feedback is in this scope.',
        rationale=['MMIO reads in nrf_gpio_reconfigure and GPIOTE configuration feed read/modify/write values, not these branch predicates.',
            'Conditional branches inspect API flags, fixed device configuration, caller pointers, software driver bookkeeping, counters or CPU RAM atomic status.',
            'CPU exclusive-monitor / concurrent-update outcomes are explicitly retained as their own category, not asserted physically infeasible.',
            'A zero peripheral-predicate denominator is N/A, not 100% coverage; raw 85/130 and retained 85/89 remain the reported control-flow results.',
            'GPIO digital output observations validate register/pad effects separately. No attached motor motion or electrical loading is inferred.'],
        inputs={str(p):sha(p) for p in [elf,OLD/'summary.json',OLD/'edge_audit.csv',OLD/'scope_disassembly.txt',Path(__file__)]})
    (BASE/'gpio_predicate_summary.json').write_text(json.dumps(summary,indent=2)+'\n')
    print(json.dumps({k:v for k,v in summary.items() if k not in ['inputs','rationale']},indent=2))

if __name__=='__main__':main()
