#!/usr/bin/env python3
"""Audit existing SPI/ADC instruction traces without changing or rerunning drivers.

The static scope is explicit and post-hoc. No unobserved outcome is removed
because the three normal captures fail to exercise it. Indirect transfers and
IT predicates remain listed limitations, not invented branch observations.
"""
import argparse
import json
from pathlib import Path
import shutil

from record_extension_transactions import oracle
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json
from trustdrive_edge_coverage import Firmware, make_scope, base, report, target

BUILD=ROOT/'revision_artifacts/extensions/20261016T060245Z_native_extensions'
CAMPAIGNS=['recording_20261016T061617Z','recording_20261016T064338Z']
ELF_SHA='cd8a273e974483d89ed576e9677ff5a2a8632438cb714ef576058d784c165ca3'
SPECS={
    5:dict(name='ADC internal VDD',functions=['td_adc_read','adc_nrfx_read','saadc_irq_handler'],
           indirect_targets={'0x5b6':['adc_nrfx_read']},
           event_sites=[dict(branch_pc=0x2182,read_pc=0x217c,addresses=[0x5000e104],
                             meaning='SAADC END value is zero'),
                        dict(branch_pc=0x224a,read_pc=0x2244,addresses=[0x5000e110],
                             meaning='SAADC CALIBRATEDONE value is zero')]),
    6:dict(name='SPI flash JEDEC read',functions=['td_spi_read','spi_nrfx_transceive','nrfx_spim_4_irq_handler'],
           indirect_targets={'0x602':['spi_nrfx_transceive'],'0x5694':['event_handler@0x8d64'],
                             '0x33fc':['gpio_nrfx_port_clear_bits_raw','gpio_nrfx_port_set_bits_raw']},
           event_sites=[dict(branch_pc=0x8f9e,read_pc=0x8f9c,
                             addresses=[0x5000a104,0x5000a110,0x5000a118,0x5000a120,0x5000a14c],
                             meaning='Selected SPIM event register value is zero')]),
}


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    build=json.loads((BUILD/'build.json').read_text())
    if build['build_status']!='passed' or digest(BUILD/'zephyr.elf')!=ELF_SHA:
        raise ValueError('Wrong fixed ELF or build')
    for name,info in build['binaries'].items():
        if digest(BUILD/name)!=info['sha256']:raise ValueError('Build output changed: '+name)
    f=Firmware(BUILD/'zephyr.elf')
    # __aeabi_uldivmod has no sized STT_FUNC symbol. Preserve its mapped Thumb
    # range and recursively include its direct callees, including __udivmoddi4.
    if any(pc not in f.instructions for pc in [0x1f4,0x1f6,0x208,0x214,0x224]):
        raise ValueError('Support-code range does not match pinned disassembly')
    args.output.mkdir(parents=True,exist_ok=False)
    (args.output/'captures').mkdir()
    all_rows=[];function_rows=[];edge_rows=[];event_rows=[];proof_rows=[];unknown_rows=[]
    stats={};identities={}
    for op,original in sorted(SPECS.items()):
        spec=dict(name=original['name'],entry='0x618',exits=['0x63c'],
                  functions=original['functions'],indirect_targets=original['indirect_targets'],
                  ranges=[['0x1f4','0x228']],excluded_functions={})
        scoped=dict(elf_sha256=ELF_SHA,transactions=[spec],
            counting_rule='Explicit function/call scope; zero-sized ARM division wrapper included by mapped range. Unknown indirect transfers listed. Direct conditional branch outcomes only.',
            scope_status='Post-hoc annotation of already recorded normal captures; no contract exclusions.',
            indirect_target_basis='Pinned Zephyr device APIs; SPIM callback event_handler@0x8d64; GPIO output set/clear vtable targets. Other callbacks, switches and library indirect calls unresolved.')
        scope_path=args.output/('scope-op-%d.json'%op);write_json(scope_path,scoped)
        selected,allowed,unresolved=make_scope(f,spec)
        for site in original['event_sites']:
            pc=site['branch_pc'];ins=f.instructions[pc]
            if base(ins) not in ['beq','cbz'] or not any(src==pc for src,_ in allowed):
                raise ValueError('Event branch does not match declared zero test')
        union=set();run_sets=[];capture_count=0;validation_checks=0
        for group in CAMPAIGNS:
            campaign_path=BUILD/group
            manifest_path=campaign_path/'manifest.json'
            manifest=json.loads(manifest_path.read_text())
            if not manifest['restored'] or digest(BUILD/'build.json')!=manifest['build_sha256']:
                raise ValueError('Campaign identity/restoration invalid')
            for name,expected in manifest['sources'].items():
                if digest(campaign_path/'sources'/name)!=expected:raise ValueError('Recorder snapshot changed')
            identities[str(manifest_path.relative_to(ROOT))]=digest(manifest_path)
            candidates=[r for r in manifest['runs'] if r['operation']==op]
            if len(candidates)!=manifest['repeats']:raise ValueError('Missing operation repeats')
            for run in candidates:
                directory=Path(run['directory'])
                if directory.parent!=campaign_path:raise ValueError('Capture outside its campaign')
                rec=directory/'recorder'
                saved=json.loads((directory/'result.json').read_text())
                native=json.loads((directory/'native.json').read_text())
                fresh=oracle(rec,native,saved['recorder'],BUILD,op)
                if fresh!=saved or not fresh['passed'] or not run['passed']:
                    raise ValueError('Native/physical output oracle mismatch')
                m=json.loads((rec/'capture_manifest.json').read_text())
                if m.get('software_fault') or m['environment']['TRUSTDRIVE_ENTRY_R0']!=str(op):
                    raise ValueError('Unexpected fault model or operation')
                result=report(BUILD/'zephyr.elf',scope_path,rec)
                row=result['rows'][0];details=result['details'][0]
                if row['execution_status']!='completed' or row['completed_executions']!=1:
                    raise ValueError('Transaction window not complete')
                if result['whole_capture_validation']['recording_failures']:
                    raise ValueError('Capture failure')
                edges={tuple(int(v,0) for v in edge) for edge in details['observed_edges']}
                if not edges<=allowed:raise ValueError('Edge outside static scope')
                ident=group+'-'+directory.name
                write_json(args.output/'captures'/('op-%d-%s.json'%(op,ident)),result)
                row.update(operation=op,capture=ident)
                all_rows.append(row);union|=edges;run_sets.append((ident,edges));capture_count+=1
                validation_checks+=result['whole_capture_validation']['predicate_checks']
                identities[str((directory/'native.json').relative_to(ROOT))]=digest(directory/'native.json')
                for file in ['capture_manifest.json','trustdrive_trace.jsonl','qemu_err.txt']:
                    identities[str((rec/file).relative_to(ROOT))]=digest(rec/file)
                records=[json.loads(line) for line in (rec/'trustdrive_trace.jsonl').read_text().splitlines()]
                for site in original['event_sites']:
                    pc=site['branch_pc'];ins=f.instructions[pc];seen={e for e in edges if e[0]==pc}
                    reads=[r for r in records if r.get('kind')=='mmio_read_result' and
                           r.get('pc')==site['read_pc'] and r.get('addr') in site['addresses']]
                    if any(r.get('backend')!='hardware' for r in reads):
                        raise ValueError('Event-value result was not read from physical hardware')
                    supported={(pc,target(ins) if r['value']==0 else pc+ins.size) for r in reads}
                    if seen!=supported:raise ValueError('Physical values and observed zero-test edges disagree')
                    for r in reads:
                        proof_rows.append(dict(operation=op,capture=ident,branch_pc=hex(pc),
                            read_pc=hex(site['read_pc']),address=hex(r['addr']),value=r['value'],backend=r['backend'],
                            observed_destination=hex(target(ins) if r['value']==0 else pc+ins.size),
                            native_branch_witness=False,symbolic_validation=False))
        if capture_count!=3:raise ValueError('Expected three existing normal recordings per operation')
        for source,dest in sorted(allowed):
            owner=f.owner(source);ins=f.instructions[source]
            fn='/'.join(f.functions[owner]['names']) if owner is not None else 'ARM division wrapper (range)'
            edge_rows.append(dict(operation=op,function=fn,source=hex(source),destination=hex(dest),
                instruction=ins.mnemonic+' '+ins.op_str,instruction_hex=bytes(ins.bytes).hex(),
                observed=(source,dest) in union,recordings_observed=sum((source,dest) in e for _,e in run_sets),
                contract_excluded=False))
        for owner in sorted({f.owner(pc) for pc in selected},key=lambda x:-1 if x is None else x):
            local={e for e in allowed if f.owner(e[0])==owner}
            if local:
                function_rows.append(dict(operation=op,function='/'.join(f.functions[owner]['names']) if owner is not None else 'ARM division wrapper (range)',
                    start=hex(owner) if owner is not None else '0x1f4',outcomes=len(local),observed=len(local&union)))
        for pc in sorted(unresolved):
            ins=f.instructions[pc];owner=f.owner(pc)
            unknown_rows.append(dict(operation=op,pc=hex(pc),function='/'.join(f.functions[owner]['names']) if owner else 'unsized',
                                     instruction=ins.mnemonic+' '+ins.op_str))
        event_set={e for e in allowed if e[0] in {s['branch_pc'] for s in original['event_sites']}}
        for site in original['event_sites']:
            for edge in sorted(e for e in event_set if e[0]==site['branch_pc']):
                event_rows.append(dict(operation=op,branch_pc=hex(edge[0]),destination=hex(edge[1]),
                    meaning=site['meaning'],read_pc=hex(site['read_pc']),
                    observed=edge in union,recordings_observed=sum(edge in e for _,e in run_sets),
                    native_branch_witness=False,symbolically_validated=False,contract_excluded=False))
        stats[str(op)]=dict(name=original['name'],captures=capture_count,raw_observed=len(union),raw_outcomes=len(allowed),
            raw_coverage_pct=100*len(union)/len(allowed),raw_unobserved=len(allowed-union),
            unresolved_transfers=len(unresolved),it_instructions_excluded=sum(base(f.instructions[pc]).startswith('it') for pc in selected),
            direct_irq_event_sites=len(original['event_sites']),direct_irq_event_observed=len(event_set&union),
            direct_irq_event_outcomes=len(event_set),symbolic_predicate_checks=validation_checks,
            native_branch_witnesses=0,contract_exclusions=0,functions=original['functions'],
            scope_sha256=digest(scope_path),recorded_edges_identical_across_repeats=all(e==run_sets[0][1] for _,e in run_sets))
    summary=dict(elf_sha256=ELF_SHA,build=str(BUILD.relative_to(ROOT)),new_hardware_runs=0,
        existing_normal_recordings_analyzed=6,operations=stats,input_sha256=identities,
        analyzer_sha256=digest(Path(__file__)),implementation_changed=False,plan_complete=False,
        limitations=[
            'Only normal transactions: no new rare-state, corruption, timeout or arbitrary interrupt-race experiment.',
            'Recorder execution edges, not a complete physical CPU trace or deployed secure-service coverage.',
            'The original ISR is host-invoked after real pending events; this is not native interrupt scheduling.',
            'Static scopes and direct-event labels are post-hoc, explicit, and not automatic taint/reachability analysis.',
            'Raw scopes contain support-library/error code; unresolved indirect transfers and IT predicates prevent a whole-program completeness claim.',
            'Direct IRQ-event value checks form a named small subset, not all hardware-dependent driver logic; no per-register duplication of a shared branch site.',
            'Unobserved outcomes are retained even when the fixed normal request does not reach them; no contract exclusions.',
            'No symbolic branch gain or native branch witness is claimed; physical values support the listed local recorder decisions only.',
            'These are the new extension ELF and APIs; never merge their edges with the different original MPU/GPIO binary denominators.'])
    write_json(args.output/'summary.json',summary)
    write_csv(args.output/'per_capture.csv',all_rows);write_csv(args.output/'functions.csv',function_rows)
    write_csv(args.output/'conditional_outcomes.csv',edge_rows);write_csv(args.output/'direct_irq_event_outcomes.csv',event_rows)
    write_csv(args.output/'physical_event_decisions.csv',proof_rows);write_csv(args.output/'unresolved_transfers.csv',unknown_rows)
    shutil.copy2(str(Path(__file__)),str(args.output/Path(__file__).name))
    lines=[r'\begin{tabular}{lrrrr}',r'Transaction & Captures & Raw outcomes & Direct event outcomes & Symbolic checks \\',r'\hline']
    for name in ['5','6']:
        v=stats[name];lines.append('%s & %d & %d/%d & %d/%d & %d \\\\'%(v['name'],v['captures'],v['raw_observed'],v['raw_outcomes'],v['direct_irq_event_observed'],v['direct_irq_event_outcomes'],v['symbolic_predicate_checks']))
    lines.extend([r'\end{tabular}','% Direct-event subset is not the full hardware-dependent denominator. Unknown indirect transfers remain.',''])
    (args.output/'coverage_table.tex').write_text('\n'.join(lines))
    print(json.dumps(dict(output=str(args.output),operations=stats),indent=2))


if __name__=='__main__':main()
