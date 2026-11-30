#!/usr/bin/env python3
"""Validate unchanged-subject evidence and report positive AND negative results."""
import argparse
import json
from pathlib import Path
import shutil
import struct
import sys
from elftools.elf.elffile import ELFFile

from run_original_mpu_subject import CASE_NAMES, decode
from run_tfm_probe import ROOT, digest
from summarize_revision import describe, write_csv, write_json


def campaign(path):
    path = path.resolve()
    if (path/'analysis_exclusion.json').exists():
        raise ValueError('Campaign is excluded')
    manifest = json.loads((path/'manifest.json').read_text())
    build = json.loads((path.parent/'build.json').read_text())
    if (not manifest['restored'] or 'error' in manifest or build['build_status'] != 'passed' or
            digest(path.parent/'build.json') != manifest['build_sha256']):
        raise ValueError('Campaign/build incomplete or identity mismatch')
    for name, info in build['binaries'].items():
        if digest(path.parent/name) != info['sha256']:
            raise ValueError('Binary mismatch')
    for name, expected in build['sources'].items():
        if digest(path.parent/'sources'/name) != expected:
            raise ValueError('Source mismatch')
    identity = json.loads((path.parent/'sources/subject_identity.json').read_text())
    for item in identity['files']:
        if (digest(path.parent/'sources'/item['copy']) != item['sha256'] or
                digest(ROOT/item['original']) != item['sha256']):
            raise ValueError('Original subject changed')
    if digest(path/('run_original_mpu_nack.py' if path.name.endswith('_nack') else 'run_original_mpu_subject.py')) != manifest['runner_sha256']:
        raise ValueError('Runner snapshot changed')
    rows = []
    for run in manifest['runs']:
        source = Path(run['directory'])/'measurements.bin'
        if (source.parent.parent != path or digest(source) != run['ram_sha256'] or
                not run['evidence_cleared_before_restart'] or 'error' in run):
            raise ValueError('Raw evidence or fresh-boot precondition invalid')
        raw = decode(source.read_bytes())
        if raw != run['decoded'] or not raw['initialized']:
            raise ValueError('Independent raw re-decode differs or initialization failed')
        rows.append((run, raw))
    return manifest, rows, identity


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--psa', type=Path, required=True)
    parser.add_argument('--nack', type=Path, required=True)
    parser.add_argument('--mmio', type=Path, required=True)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    data = {name: campaign(getattr(args,name)) for name in ('psa','nack','mmio')}
    if any(value[2] != data['psa'][2] for value in data.values()):
        raise ValueError('The campaigns must exercise the same 19 secure subject files')
    psa, rows, identity = data['psa']
    if (psa['cases'] != list(range(8)) or psa['repeats'] != 3 or len(rows) != 24 or
            {(run['case'],run['repeat']) for run,_ in rows} != {(c,r) for c in range(8) for r in range(1,4)}):
        raise ValueError('Missing PSA cases or independent boots')
    all_samples=[]; boot_means=[]; cases=[]; raw_rows=[]
    for run, decoded in rows:
        if run['case']==0:
            if not decoded['normal_completed']: raise ValueError('Normal baseline failed')
            values=[row['elapsed_us'] for row in decoded['rows'][:30]]
            all_samples.extend(values);boot_means.append(sum(values)/len(values))
        elif not decoded['normal_prefix_passed'] or not decoded['attack_returned'] or not decoded['recovery_completed']:
            raise ValueError('PSA test or post-test recovery incomplete')
        for index,row in enumerate(decoded['rows']):
            raw_rows.append(dict(boot=run['repeat'],case=CASE_NAMES[run['case']],row=index,
                operation=row['operation'],elapsed_us=row['elapsed_us'],psa_status=row['psa_status'],
                reported_output_length=row['output_length'],data_changed=bool(row['output_changed']),
                status_byte_changed=row['sensor_status']!=0xa5))
    for case in range(1,8):
        tests=[d['rows'][2] for r,d in rows if r['case']==case]
        cases.append(dict(case=case,name=CASE_NAMES[case],attempts=len(tests),
            accepted=sum(t['psa_status']==0 for t in tests),rejected=sum(t['psa_status']!=0 for t in tests),
            psa_statuses=sorted({t['psa_status'] for t in tests}),
            output_changed=sum(bool(t['output_changed']) for t in tests),
            status_byte_changed=sum(t['sensor_status']!=0xa5 for t in tests),
            reported_output_lengths=sorted({t['output_length'] for t in tests}),
            bytes_160_through_167_changed=sum(t['output_hex'][320:336] != 'a5'*8 for t in tests) if case==3 else None,
            post_test_normal_fetch_and_get=3))
    nack_manifest,nack_rows,_=data['nack']; nack=[]
    if len(nack_rows)!=3 or nack_manifest['repeats']!=3: raise ValueError('Need three NACK boots')
    for run,decoded in nack_rows:
        before=Path(run['directory'])/'before.bin'
        if digest(before)!=run['before_sha256']: raise ValueError('Positive control hash mismatch')
        prior=decode(before.read_bytes()); regs=run['registers']
        positive=bool(prior['initialized'] and prior['count']==1 and prior['rows'][0]['operation']==0 and
                      prior['rows'][0]['psa_status']==0 and prior['rows'][0]['sensor_status']==0)
        physical=bool(regs['error_event']==1 and regs['error_source']&2 and regs['address']==0x69)
        if (not positive or not physical or not run['normal_fetch_before_injection'] or
                not run['physical_anack_observed'] or run['original_address_argument']!=0x68 or
                run['injected_address_argument']!=0x69):
            raise ValueError('NACK physical stimulus/precondition missing')
        for bp in ('fetch_breakpoint','setup_breakpoint'):
            if run[bp]['type']&0xf0 or not run[bp]['type']&0xffffff00:
                raise ValueError('Subject may have been patched by software breakpoint')
        nack.append(dict(boot=run['repeat'],normal_fetch_before=True,hardware_error_source=regs['error_source'],
                         second_fetch_returned=decoded['count']>1,host_observation_seconds=run['host_observation_seconds'],
                         status_phase=decoded['phase'],suspended=regs['suspended'],stopped=regs['stopped'],pc=hex(regs['pc'])))
    mmio_manifest,mmio_rows,_=data['mmio']; mmio=[]
    if len(mmio_rows)!=3 or mmio_manifest['cases']!=[8]: raise ValueError('Need three NS MMIO boots')
    with (args.mmio.parent/'zephyr.elf').open('rb') as handle:
        ns_exec=[(s['p_vaddr'],s['p_vaddr']+s['p_memsz']) for s in ELFFile(handle).iter_segments()
                 if s['p_type']=='PT_LOAD' and s['p_flags']&1]
    for run,decoded in mmio_rows:
        regs=run['registers']
        # A blocked call alone is insufficient: require the precise bus-fault
        # address, BFARVALID and PRECISERR, together with the NS attack marker.
        fault_s=regs['cfsr']&0x8200==0x8200 and regs['bfar']==0x4000b500
        fault_ns=regs['ns_cfsr']&0x8200==0x8200 and regs['ns_bfar']==0x4000b500
        saved=None;fault_saved=False
        if run.get('fault_context_cleared_before_restart'):
            fault=Path(run['directory'])/'exception_info.bin'
            if digest(fault)!=run['fault_sha256']: raise ValueError('Saved exception changed')
            words=list(struct.unpack('<31I',fault.read_bytes()))
            if words!=run['fault_words']: raise ValueError('Exception re-decode mismatch')
            saved=dict(exception_number=words[0],exc_return=hex(words[1]),pc=hex(words[11]),
                       cfsr=hex(words[22]),bfar=hex(words[24]),bfar_valid=bool(words[25]))
            fault_saved=bool(words[0]==5 and not words[1]&0x40 and
                any(lo<=words[11]<hi for lo,hi in ns_exec) and words[22]&0x8200==0x8200 and
                words[24]==0x4000b500 and words[25] and regs['spu_peripheral_error']==1)
        denied=bool(decoded['normal_prefix_passed'] and decoded['phase']==108 and decoded['count']==2 and
                    not decoded['attack_returned'] and (fault_s or fault_ns or fault_saved))
        mmio.append(dict(boot=run['repeat'],normal_prefix_passed=decoded['normal_prefix_passed'],
                         verified_precise_fault=denied,attack_returned=decoded['attack_returned'],
                         fault_bank='saved NS-origin frame' if fault_saved else ('NS' if fault_ns else ('S' if fault_s else 'unverified')),
                         saved_exception=saved,
                         cfsr=hex(regs['cfsr']),bfar=hex(regs['bfar']),ns_cfsr=hex(regs['ns_cfsr']),ns_bfar=hex(regs['ns_bfar'])))
    result=dict(subject='Unchanged archived MPU6050 polling service; paper-version equivalence unverified',
        unchanged_subject_files=len(identity['files']),
        campaigns={name:dict(path=str(getattr(args,name).resolve().relative_to(ROOT)),
            manifest_sha256=digest(getattr(args,name)/'manifest.json'),restored=value[0]['restored'],
            original_flash_sha256=value[0]['original_flash_sha256']) for name,value in data.items()},
        psa_boots=24,psa_recorded_calls=len(raw_rows),normal_fetch_latency_us=describe(all_samples,False),
        normal_fetch_boot_means_us=boot_means,normal_fetch_boot_mean_stats_us=describe(boot_means),
        malformed_attempts=sum(c['attempts'] for c in cases),malformed_accepted=sum(c['accepted'] for c in cases),
        malformed_rejected=sum(c['rejected'] for c in cases),psa_cases=cases,nack=nack,ns_mmio=mmio,
        negative_security_results=True,plan_complete=False,
        timing_method='1 MHz NS hardware timer brackets psa_call only; all 30 successive fetches per normal boot retained; Student-t CI over 3 MCU-boot means; same continuously powered sensor.',
        exclusions=['Initial two campaigns excluded because retained RAM could defeat fresh-boot detection.',
                    'Corrected two-case PSA pilot and single NACK pilot kept separate from these formal campaigns.'],
        limitations=['NACK observation is externally limited to 8 seconds; this is not an implemented timeout or proof of eternal nontermination.',
                     'Privileged R0 address injection is a physical-state stimulus, not demonstrated REE access.',
                     'Source-identical archived files do not establish identity to the submitted-paper version.',
                     'New NS client and TF-M/SDK integration; secure source, manifest, sensor logic and replay files unchanged.',
                     'The INT_STATUS-polling transaction differs from the separate native 14-byte-read coverage image; no latency ratio or pooled coverage is valid.',
                     'No malicious-helper, sensor-INT causal synthesis, DAC, continuous-DMA attack or full-corpus claim.'])
    args.output.mkdir(parents=True,exist_ok=False)
    write_json(args.output/'summary.json',result)
    write_csv(args.output/'psa_cases.csv',cases);write_csv(args.output/'psa_calls.csv',raw_rows)
    write_csv(args.output/'nack.csv',nack);write_csv(args.output/'ns_mmio.csv',mmio)
    write_csv(args.output/'boot_means.csv',[dict(boot=i+1,mean_us=v) for i,v in enumerate(boot_means)])
    shutil.copy2(str(Path(__file__)),str(args.output/Path(__file__).name))
    stats=result['normal_fetch_latency_us'];ci=result['normal_fetch_boot_mean_stats_us']['mean_ci95']
    table=[r'\begin{tabular}{lrrrr}',r'Transaction & Calls & Mean ($\mu$s) & SD ($\mu$s) & 95\% CI ($\mu$s) \\',r'\hline',
        'Archived MPU fetch & 90 & %.2f & %.2f & [%.2f, %.2f] \\\\'%(stats['mean'],stats['sample_sd'],ci[0],ci[1]),r'\end{tabular}','']
    (args.output/'timing_table.tex').write_text('\n'.join(table))
    sys.path.insert(0,'/tmp/trustdrive-plot-deps')
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    fig,ax=plt.subplots(figsize=(8,3.2),constrained_layout=True)
    for run,decoded in rows:
        if run['case']==0:
            ax.plot(range(1,31),[r['elapsed_us']/1000 for r in decoded['rows'][:30]],'.-',label='Boot %d'%run['repeat'],alpha=.8)
    ax.set(xlabel='Fetch index within each boot',ylabel='PSA-call latency (ms)',
           title='Archived MPU service: INT_STATUS polling plus 14-byte read')
    ax.grid(alpha=.2);ax.legend(loc='lower right')
    for suffix in ('pdf','svg','png'):fig.savefig(str(args.output/('original_mpu_latency.'+suffix)),dpi=180)
    plt.close(fig)
    print(json.dumps(dict(output=str(args.output),psa_calls=len(raw_rows),malformed_accepted=result['malformed_accepted'],
                         nack_returned=sum(r['second_fetch_returned'] for r in nack),
                         mmio_verified=sum(r['verified_precise_fault'] for r in mmio),timing_us=stats,ci95_us=ci),indent=2))


if __name__=='__main__':main()
