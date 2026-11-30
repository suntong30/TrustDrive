#!/usr/bin/env python3
"""Cross-check physical CPU event decisions against the fixed ELF and old traces."""
import argparse
import json
from pathlib import Path
import shutil

from run_tfm_probe import ROOT,digest
from summarize_revision import write_csv,write_json
from trustdrive_edge_coverage import Firmware,base,target


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('campaign',type=Path)
    parser.add_argument('--recorded',type=Path,default=ROOT/'revision_artifacts/extension_coverage_20261016')
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();campaign=args.campaign.resolve()
    m=json.loads((campaign/'manifest.json').read_text())
    coverage=json.loads((args.recorded/'summary.json').read_text())
    build=ROOT/m['build'];b=json.loads((build/'build.json').read_text())
    if not m['restored'] or 'error' in m or m['repeat']!=3 or len(m['runs'])!=12:
        raise ValueError('Formal native campaign incomplete')
    if digest(build/'build.json')!=m['build_sha256'] or digest(build/'zephyr.elf')!=m['elf_sha256'] or m['elf_sha256']!=coverage['elf_sha256']:
        raise ValueError('Native and recorded images differ')
    for name,info in b['binaries'].items():
        if digest(build/name)!=info['sha256']:raise ValueError('Firmware changed')
    for name,expected in coverage['input_sha256'].items():
        if digest(ROOT/name)!=expected:raise ValueError('Referenced recording changed')
    if digest(campaign/'capture_extension_native_edges.py')!=m['runner_sha256']:
        raise ValueError('Runner snapshot changed')
    f=Firmware(build/'zephyr.elf')
    wanted={(op,case,repeat) for op in [5,6] for case in ['normal','idle_irq'] for repeat in range(1,4)}
    if {(r['operation'],r['case'],r['repeat']) for r in m['runs']}!=wanted:
        raise ValueError('Missing or duplicate stimulus/boot')
    edges=[];runs=[]
    for r in m['runs']:
        directory=Path(r['directory']);op=r['operation'];irq=14 if op==5 else 10
        if directory.parent!=campaign or digest(directory/'result.json')!=r['result_sha256']:
            raise ValueError('Raw witness identity mismatch')
        raw=json.loads((directory/'result.json').read_text())
        if raw!={k:v for k,v in r.items() if k not in ['directory','result_sha256']}:
            raise ValueError('Witness copy differs')
        payload=(directory/'output.bin').read_bytes()
        if digest(directory/'output.bin')!=r['output_sha256'] or payload.hex()!=r['output_hex']:
            raise ValueError('Output changed')
        for key in ['entry_breakpoint','branch_breakpoint','secondary_breakpoint','return_breakpoint']:
            if key in r and (r[key]['type']&0xf0 or not r[key]['type']&0xffffff00):
                raise ValueError('A software breakpoint could modify the subject')
        if not (r['passed'] and r['fresh_hardware_entry'] and r['return_value']==0 and r['returned_thread_mode'] and r['output_valid']):
            raise ValueError('Native completion/positive control failed')
        if r['case']=='idle_irq':
            s=r['stimulus'];mask=1<<irq
            if (s['nvic_pending_before']&mask or not s['nvic_enabled']&mask or any(s['events_before'].values()) or
                    s['writes']!=[['0xe000e200',mask]]):raise ValueError('Unexpected-event stimulus not established')
        expected_sites={0x2182,0x224a} if op==5 and r['case']=='idle_irq' else ({0x2182} if op==5 else {0x8f9e})
        if {int(e['source'],0) for e in r['edges']}!=expected_sites:raise ValueError('Missing native branch site')
        for e in r['edges']:
            source,dest=int(e['source'],0),int(e['destination'],0);ins=f.instructions[source]
            if base(ins) not in ['beq','cbz'] or bytes(ins.bytes).hex()!=e['instruction_hex']:
                raise ValueError('Witness instruction does not match fixed ELF')
            if e['active_exception']!=irq+16 or int(e['xpsr'],0)&0x1ff!=irq+16:
                raise ValueError('Not observed in actual native IRQ context')
            if e['event_value']!=e['compared_value'] or e['event_value'] not in [0,1]:
                raise ValueError('Event and compared operand differ')
            predicted=target(ins) if e['event_value']==0 else source+ins.size
            if dest!=predicted:raise ValueError('Native branch contradicts physical event')
            if base(ins)=='beq' and bool(int(e['xpsr'],0)&(1<<30))!=(e['event_value']==0):
                raise ValueError('Saved condition flags contradict zero comparison')
            edges.append(dict(operation=op,case=r['case'],repeat=r['repeat'],source=e['source'],destination=e['destination'],
                event_address=e['event_address'],physical_value=e['event_value'],active_exception=e['active_exception'],
                fault_injection='privileged NVIC pending only' if r['case']=='idle_irq' else 'none; actual device IRQ',
                returned_normally=True,raw_witness=str((directory/'result.json').relative_to(ROOT))))
        runs.append(dict(operation=op,case=r['case'],repeat=r['repeat'],output_length=r['output_length'],return_value=r['return_value'],passed=True))
    rows=[]
    import csv
    recorded=list(csv.DictReader((args.recorded/'direct_irq_event_outcomes.csv').open()))
    for old in recorded:
        witnesses=[e for e in edges if str(e['operation'])==old['operation'] and e['source']==old['branch_pc'] and e['destination']==old['destination']]
        rows.append(dict(operation=int(old['operation']),source=old['branch_pc'],destination=old['destination'],
            normal_recorder_observed=old['observed']=='True',recordings_observed=int(old['recordings_observed']),
            physical_cpu_observed=bool(witnesses),physical_boot_witnesses=len(witnesses),
            stimulus_cases=';'.join(sorted({e['case'] for e in witnesses})),symbolically_validated=False))
    result=dict(campaign=str(campaign.relative_to(ROOT)),campaign_sha256=digest(campaign/'manifest.json'),
        recorded_summary_sha256=digest(args.recorded/'summary.json'),elf_sha256=m['elf_sha256'],
        native_runs=12,passed=12,native_branch_observations=len(edges),restored=m['restored'],
        original_flash_sha256=m['original_flash_sha256'],outcomes=rows,
        direct_event_counts={str(op):dict(defined_outcomes=sum(r['operation']==op for r in rows),
            recorder_observed=sum(r['operation']==op and r['normal_recorder_observed'] for r in rows),
            native_observed=sum(r['operation']==op and r['physical_cpu_observed'] for r in rows)) for op in [5,6]},
        raw_recorded_coverage_unchanged=True,new_symbolic_validations=0,plan_complete=False,
        limitations=['Supplemental physical witnesses were collected after the existing recorder campaigns, not paired at the same instant.',
            'Idle IRQ is a debugger NVIC-pending stimulus, not a claim about compromised-REE permissions or a forged physical event value.',
            'The witnesses establish selected native edges and subsequent successful native transactions; no unrecorded edge is added to recorder/template coverage.',
            'The ADC calibration-event-present outcome remains unobserved in this subset.',
            'Debugger halts/single steps invalidate these runs for latency or arbitrary interrupt-race measurements.',
            'Native RTOS driver behavior is not deployed secure-service behavior or full-generator synthesis.'])
    args.output.mkdir(parents=True,exist_ok=False)
    write_json(args.output/'summary.json',result);write_csv(args.output/'native_edges.csv',edges)
    write_csv(args.output/'runs.csv',runs);write_csv(args.output/'recorded_vs_native_outcomes.csv',rows)
    shutil.copy2(str(Path(__file__)),str(args.output/Path(__file__).name))
    print(json.dumps({k:result[k] for k in ['native_runs','passed','native_branch_observations','direct_event_counts','restored']},indent=2))


if __name__=='__main__':main()
