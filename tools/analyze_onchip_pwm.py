#!/usr/bin/env python3
"""Audit the PWM substitution's recordings, real pad traces and native timing."""
import argparse
import json
from pathlib import Path
import shutil
import struct
import sys

from generate_extension_wrappers import normalized_shape
from record_onchip_pwm import waveform
from run_onchip_pwm import decode
from run_tfm_probe import ROOT,digest
from summarize_revision import describe,write_csv,write_json
from trustdrive_edge_coverage import Firmware,base,make_scope,report

BUILD=ROOT/'revision_artifacts/extensions/20261016T181417Z_onchip_pwm_recordable'
RECORD=BUILD/'recording_20261016T190422Z'
NATIVE=BUILD/'pwm_20261016T191731Z'
LABELS=['0%','25%','50%','75%','100%','Invalid channel','Invalid period']


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--output',type=Path,required=True)
    args=p.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name));(out/'coverage').mkdir()
    inputs={}
    def pin(path,expected=None):
        actual=digest(path)
        if expected is not None and actual!=expected:raise ValueError('Hash changed: '+str(path))
        inputs[str(path.relative_to(ROOT))]=actual
        return actual
    build=json.loads((BUILD/'build.json').read_text());pin(BUILD/'build.json')
    if build['build_status']!='passed':raise ValueError('Bad build')
    for name,metadata in build['binaries'].items():pin(BUILD/name,metadata['sha256'])
    recording=json.loads((RECORD/'manifest.json').read_text());pin(RECORD/'manifest.json')
    native=json.loads((NATIVE/'manifest.json').read_text());pin(NATIVE/'manifest.json')
    for metadata in (recording,native):
        if not metadata['restored'] or metadata['build_sha256']!=digest(BUILD/'build.json'):
            raise ValueError('Image identity/restoration failed')
    for name,expected in recording['sources'].items():
        pin(RECORD/'sources'/name.replace('/','__'),expected)
    spec=dict(name='PWM bounded output update',entry='0x17c',exits=['0x1ac'],
              functions=['td_transaction','pwm_nrfx_set_cycles'],
              indirect_targets={'0x16c':['pwm_nrfx_set_cycles']},ranges=[],excluded_functions={})
    scope=out/'scope.json';write_json(scope,dict(elf_sha256=digest(BUILD/'zephyr.elf'),transactions=[spec],
        counting_rule='Post-hoc explicit direct-call closure; fixed PWM vtable target at 0x16c. Conditional branch outcomes only; no exclusions or inferred reachability.',
        limitations='Unresolved support-library dispatches and IT predicates are listed; this is not whole-driver completeness.'))
    firmware=Firmware(BUILD/'zephyr.elf');selected,allowed,unresolved=make_scope(firmware,spec)
    union=set();per_op={op:set() for op in range(7)};captures=[];shape_probes=[];syncs=[]
    if len(recording['runs'])!=21:raise ValueError('Expected 21 paired recordings')
    for item in recording['runs']:
        directory=ROOT/item['directory'];pin(directory/'result.json',item['result_sha256'])
        result=json.loads((directory/'result.json').read_text());op=item['operation']
        if directory.parent!=RECORD or not item['passed'] or not result['passed']:raise ValueError('Incomplete pair')
        rec=directory/'recorder'
        pin(rec/'capture_manifest.json',result['capture_manifest_sha256'])
        pin(rec/'trustdrive_trace.jsonl',result['trace_sha256']);pin(rec/'qemu_err.txt')
        manifest=json.loads((rec/'capture_manifest.json').read_text())
        if not all(manifest.get(k) is True for k in ('recording_complete','hardware_image_verified','hardware_read_cache_disabled')):
            raise ValueError('Fresh hardware capture missing')
        if manifest['elf_sha256']!=digest(BUILD/'zephyr.elf') or manifest.get('software_fault'):
            raise ValueError('Wrong image or injected capture')
        expected=0 if op<5 else -22
        if manifest['application_output']['raw_value']!=struct.pack('<i',expected).hex() or result['native']['return_value']!=expected:
            raise ValueError('Native/captured return mismatch')
        for label,pad,metadata in [('native',directory/'native-pad.bin',result['native']['pad_observation']),
                                   ('recorded',rec/'physical-pad.bin',result['recorded_pad_observation'])]:
            pin(pad,metadata['raw_sha256']);fresh=waveform(pad.read_bytes(),op)
            if fresh!=metadata['waveform'] or not fresh['passed']:raise ValueError('Physical pad oracle mismatch')
        pin(rec/'physical-pad.json',result['recorded_pad_json_sha256'])
        if not result['recorded_pad_observation']['before_debug_detach']:raise ValueError('Contaminated post-detach observation')
        events=[json.loads(line) for line in (rec/'trustdrive_trace.jsonl').read_text().splitlines()]
        applied=[e for e in events if e['kind']=='buffer_sync_applied']
        if len(applied)!=(2 if op in (1,2,3) else 0):raise ValueError('Unexpected DMA source copies')
        for e in applied:
            expected_bytes=struct.pack('<4H',0x8000+4000*op,0x8000,0x8000,0x8000).hex()
            if e['raw_len']!=8 or e['size']!=8 or not e['is_real'] or e['raw_value']!=expected_bytes:
                raise ValueError('Sequence element width/source contents disagree')
            syncs.append(dict(operation=op,repeat=item['repeat'],source_addr=hex(e['source_addr']),
                              buffer_addr=hex(e['addr']),bytes=e['size'],raw_value=e['raw_value']))
        coverage=report(BUILD/'zephyr.elf',scope,rec);write_json(out/'coverage'/(directory.name+'.json'),coverage)
        row=coverage['rows'][0]
        if row['execution_status']!='completed' or row['completed_executions']!=1:raise ValueError('Invalid trace window')
        edges={tuple(int(v,0) for v in edge) for edge in coverage['details'][0]['observed_edges']}
        if not edges<=allowed:raise ValueError('Edges outside declared scope')
        union|=edges;per_op[op]|=edges
        captures.append(dict(operation=op,repeat=item['repeat'],observed_outcomes=len(edges),
            recording_seconds=result['recording']['elapsed_s'],native_high_fraction=result['native']['pad_observation']['waveform']['high_fraction'],
            recorded_high_fraction=result['recorded_pad_observation']['waveform']['high_fraction'],passed=True))
        if item['repeat']==1 and op in (1,2,3):
            for backend in (5,6):
                try:
                    normalized_shape(events,backend);accepted=True;error=None
                except (ValueError,AssertionError) as exc:accepted=False;error=str(exc)
                shape_probes.append(dict(pwm_operation=op,existing_contract='ADC' if backend==5 else 'SPI',
                                         accepted=accepted,error=error))
    calls=[]
    if len(native['runs'])!=3:raise ValueError('Expected three native boots')
    for item in native['runs']:
        directory=ROOT/item['directory'];pin(directory/'measurements.bin',item['ram_sha256'])
        pin(directory/'decoded.json',item['decoded_sha256'])
        decoded=decode((directory/'measurements.bin').read_bytes())
        if decoded!=json.loads((directory/'decoded.json').read_text()) or not decoded['passed'] or not item['uart_end_observed']:
            raise ValueError('Native raw data/oracle mismatch')
        uart=[directory/('ttyACM%d.log'%i) for i in range(2)]
        for path in uart:pin(path)
        if not any(b'TD_PWM_END,' in path.read_bytes() for path in uart):raise ValueError('Missing fresh UART end')
        calls.extend(dict(row,boot=item['boot']) for row in decoded['rows'])
    stats={}
    for op in range(7):
        samples=[r for r in calls if r['operation']==op];recorded=[r for r in captures if r['operation']==op]
        means=[sum(r['api_us'] for r in samples if r['boot']==boot)/30.0 for boot in range(1,4)]
        stats[str(op)]=dict(label=LABELS[op],native_calls=len(samples),native_passed=sum(r['passed'] for r in samples),
            api_us=describe([r['api_us'] for r in samples],False),boot_mean_api_us=describe(means),
            recording_seconds=describe([r['recording_seconds'] for r in recorded]),
            capture_observed_outcomes=len(per_op[op]),pad_high_fraction=describe([r['high_fraction'] for r in samples],False))
    edges=[]
    for source,dest in sorted(allowed):
        owner=firmware.owner(source);ins=firmware.instructions[source]
        edges.append(dict(function='/'.join(firmware.functions[owner]['names']) if owner is not None else 'unsized',
            source=hex(source),destination=hex(dest),instruction=ins.mnemonic+' '+ins.op_str,
            observed=(source,dest) in union,operations=','.join(str(op) for op in range(7) if (source,dest) in per_op[op])))
    unknown=[dict(pc=hex(pc),instruction=firmware.instructions[pc].mnemonic+' '+firmware.instructions[pc].op_str) for pc in sorted(unresolved)]
    inventory=[]
    for rel,category in [('revision_experiments/onchip_pwm_native/placement_policy.py','Manual peripheral register/DMA policy'),
                         ('revision_experiments/onchip_pwm_native/record_entry.py','Manual board map and observer adapter'),
                         ('revision_experiments/onchip_pwm_native/src/main.c','Benchmark and pad observation fixture'),
                         ('tools/record_onchip_pwm.py','Paired capture/oracle harness'),
                         ('tools/run_onchip_pwm.py','Native timing harness')]:
        path=ROOT/rel;inventory.append(dict(path=rel,category=category,physical_lines=len(path.read_text().splitlines()),
                                          bytes=path.stat().st_size,sha256=pin(path)))
    write_csv(out/'captures.csv',captures);write_csv(out/'conditional_outcomes.csv',edges)
    write_csv(out/'unresolved_transfers.csv',unknown);write_csv(out/'dma_source_copies.csv',syncs)
    write_csv(out/'manual_source_inventory.csv',inventory);write_json(out/'synthesis_compatibility_probe.json',shape_probes)
    pin(ROOT/'tools/generate_extension_wrappers.py');pin(ROOT/'tools/generate_guarded_mpu.py')
    summary=dict(build=str(BUILD.relative_to(ROOT)),recording=str(RECORD.relative_to(ROOT)),native=str(NATIVE.relative_to(ROOT)),
        elf_sha256=digest(BUILD/'zephyr.elf'),paired_recordings=21,paired_passed=21,native_calls=len(calls),
        native_passed=sum(r['passed'] for r in calls),native_boots=3,statistics=stats,
        coverage=dict(observed=len(union),outcomes=len(allowed),percent=100.0*len(union)/len(allowed),
                      unresolved_transfers=len(unresolved),excluded_it_blocks=sum(base(firmware.instructions[p]).startswith('it') for p in selected)),
        dma_source_copies=len(syncs),synthesis_status='unsupported_by_frozen_restricted_backend',secure_deployment_calls=0,
        synthesis_probe_scope='Actual ADC/SPI shape recognizers reject PWM I/O. Operation IDs are specific to that backend. This is not an attempted general PWM compiler or a deployed secure PWM service.',
        implementation_changed=False,restored=True,input_sha256=inputs,analyzer_sha256=digest(Path(__file__)),
        substitution='User-authorized on-chip programmable-output substitute for DAC. Digital duty/period observations are not analog voltage/precision measurements.',
        timing_scope='Native API only: TIMER1 16 MHz; 30 consecutive calls per operation per boot, three reset boots. No secure/native ratio. Recorder seconds include process/setup/debug/single-instruction tracing.',
        uncertainty='Student-t interval of three boot means; all boot means happen to match at timer resolution, so empirical boot SD/CI width is zero. Within-boot SD is separately retained; this is not zero physical uncertainty.',
        limits=['Explicit boundaries and counted register/map adapters. No automatic transaction inference claim.',
                'Asynchronous PWM update with a fixed first 2 ms settling exclusion, observed for a total 8 ms.',
                'No IRQ-causal completion, continuous streaming, analog reconstruction, or secure PWM synthesis claim.',
                'Raw static closure includes support/error code; unresolved transfers and IT predicates prevent a completeness claim.'])
    write_json(out/'summary.json',summary)
    sys.path.insert(0,'/tmp/trustdrive-plot-deps')
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    fig,axes=plt.subplots(1,2,figsize=(11,4))
    for axis,key,ylabel in [(axes[0],'boot_mean_api_us','Native API latency (us)'),(axes[1],'recording_seconds','Recorder wall time (s)')]:
        means=[stats[str(op)][key]['mean'] for op in range(7)]
        errors=[(stats[str(op)][key]['mean_ci95'][1]-stats[str(op)][key]['mean_ci95'][0])/2 for op in range(7)]
        axis.bar(range(7),means,yerr=errors,capsize=3,color='#28678c');axis.set_ylabel(ylabel)
        axis.set_xticks(range(7));axis.set_xticklabels(LABELS,rotation=30,ha='right');axis.grid(axis='y',alpha=.2)
    fig.suptitle('PWM output substitute: 95% CI across 3 boots / 3 captures');fig.tight_layout()
    for ext in ('png','pdf','svg'):fig.savefig(str(out/('pwm_costs.'+ext)),dpi=170)
    plt.close(fig)
    fig,axes=plt.subplots(5,1,figsize=(9,7),sharex=True)
    for op,axis in enumerate(axes):
        row=next(r for r in calls if r['boot']==1 and r['operation']==op and r['round']==0)
        xs=[0]+[v/16000.0 for v in row['edge_ticks']]+[row['observed_ticks']/16000.0]
        ys=[row['initial_level'] ^ (i%2) for i in range(len(xs)-1)];ys.append(ys[-1])
        axis.step(xs,ys,where='post',color='#28678c');axis.axvspan(0,2,color='gray',alpha=.15)
        axis.set_ylim(-.2,1.2);axis.set_yticks([0,1]);axis.set_ylabel(LABELS[op]);axis.grid(alpha=.2)
    axes[-1].set_xlabel('Time from pad observation start (ms)')
    fig.suptitle('Actual P0.28 digital pad levels; first 2 ms excluded from oracle');fig.tight_layout()
    for ext in ('png','pdf','svg'):fig.savefig(str(out/('pwm_pad_waveforms.'+ext)),dpi=170)
    plt.close(fig)
    lines=[r'\begin{tabular}{lrrrr}',r'PWM operation & Calls & Mean (us) & Call SD (us) & Record (s) \\',r'\hline']
    for op in range(7):
        s=stats[str(op)];lines.append('%s & %d & %.4f & %.4f & %.3f \\\\'%(LABELS[op].replace('%',r'\%'),s['native_calls'],s['api_us']['mean'],s['api_us']['sample_sd'],s['recording_seconds']['mean']))
    lines += [r'\end{tabular}','% Native API only; no synthesized PWM service or analog DAC claim. Boot SD is empirically zero.','']
    (out/'measured_tables.tex').write_text('\n'.join(lines))
    print(json.dumps({k:summary[k] for k in ('paired_recordings','native_calls','coverage','synthesis_status','restored')},indent=2))


if __name__=='__main__':main()
