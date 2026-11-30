#!/usr/bin/env python3
"""Execute bounded ERRORSRC symbolic windows and preserve physical oracle lineage."""
import argparse
import collections
import fcntl
import json
from pathlib import Path
import shutil
import time
from concolic import mpu_revision as mpu
from check_mpu6050_connection import PROJECT, ELF_HASH, BIN_HASH
from mpu6050_campaign import native_capture, recorder_result
from run_mpu6050_revision import run_capture
from run_tfm_probe import ROOT, backup_flash, digest, jlink
from summarize_revision import write_json
from trustdrive_edge_coverage import report


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--cases',nargs='+',default=['normal','address_nack','short_rx'],
                        choices=['normal','address_nack','short_rx','receive_nack'])
    parser.add_argument('--repeat',type=int,default=1)
    parser.add_argument('--wait-for-board',action='store_true')
    args=parser.parse_args()
    if not 1<=args.repeat<=3: parser.error('One to three repeats required')
    if digest(PROJECT/'zephyr.elf')!=ELF_HASH or digest(PROJECT/'zephyr.bin')!=BIN_HASH:
        parser.error('Pinned original firmware mismatch')
    policy=ROOT/'revision_runtime/mpu_symbolic_policy.py'
    out=ROOT/'revision_artifacts/mpu6050_symbolic_campaign'/time.strftime('%Y%m%dT%H%M%SZ',time.gmtime())
    out.mkdir(parents=True)
    # Reuse the exact fixed original MPU transaction scope; never infer a new
    # denominator from the outcomes of this experimental symbolic policy.
    source_scope=ROOT/'revision_artifacts/mpu6050_campaign/20261016T063229Z/scope.json'
    shutil.copy2(str(source_scope),str(out/'scope.json'))
    sources=out/'sources';sources.mkdir()
    for source in (Path(__file__).resolve(),policy,PROJECT/'placement_policy.py',PROJECT/'driver.py',
                   ROOT/'concolic/concolic/peripheral.py',ROOT/'concolic/concolic/placement.py',
                   ROOT/'concolic/concolic/symbolic_budget.py',ROOT/'concolic/concolic/algs.py',
                   ROOT/'concolic/concolic/utils.py',
                   ROOT/'tools/run_mpu6050_revision.py',ROOT/'tools/mpu6050_campaign.py'):
        shutil.copy2(str(source),str(sources/str(source.relative_to(ROOT)).replace('/','__')))
    meta=dict(cases=args.cases,repeats=args.repeat,elf_sha256=ELF_HASH,binary_sha256=BIN_HASH,
        scope_sha256=digest(out/'scope.json'),sources={p.name:digest(p) for p in sources.iterdir()},
        restored=False,runs=[],scope='Bounded ERRORSRC exploration with full-word physical validation; no synthesized-runtime or corpus-wide completeness claim.')
    def save(): write_json(out/'manifest.json',meta)
    save()
    with open('/tmp/trustdrive-revision-board.lock','a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|(0 if args.wait_for_board else fcntl.LOCK_NB))
        backup=backup_flash(out);meta['original_flash_sha256']=digest(backup)
        try:
            flashed=jlink(['h','loadbin %s 0x0'%(PROJECT/'zephyr.bin'),
                          'verifybin %s 0x0'%(PROJECT/'zephyr.bin')],out/'flash.log')
            if 'Verify successful.' not in flashed: raise RuntimeError('Native flash check failed')
            for repeat in range(1,args.repeat+1):
                for case in args.cases:
                    directory=out/('%s-r%02d'%(case,repeat));directory.mkdir()
                    row=dict(case=case,repeat=repeat,passed=False)
                    try:
                        row['native']=native_capture(directory,case)
                        recording=directory/'recorder';recording.mkdir()
                        row['recorder']=run_capture(recording,dict(
                            TRUSTDRIVE_POLLING_SYMBOL='mpu6050_sample_fetch',TRUSTDRIVE_POLLING_EXIT_ADDRS=hex(mpu.EXIT),
                            TRUSTDRIVE_MPU_REVISION_CASE=case,TRUSTDRIVE_POLICY_PY=str(policy)))
                        trace=recording/'trustdrive_trace.jsonl'
                        events=[json.loads(line) for line in trace.read_text().splitlines()] if trace.exists() else []
                        row['trace_kinds']=dict(collections.Counter(e.get('kind') for e in events))
                        selected=[e for e in events if e.get('kind','').startswith(('symbolic','predicate','control_validation','validate_status'))]
                        write_json(directory/'symbolic_lineage.json',selected)
                        if row['recorder']['exit_code']==0:
                            rec=recorder_result(recording,case);row['recorder_oracle']=rec
                            coverage=report(PROJECT/'zephyr.elf',out/'scope.json',recording)
                            write_json(directory/'coverage.json',coverage)
                            row['passed']=bool(row['native'].get('oracle',{}).get('passed') and rec['oracle']['passed']
                                and row['recorder']['identity_verified'] and row['recorder']['recording_failures']==0
                                and mpu.driver_completion_matches(case,row['native'].get('driver_result'),rec['driver_result'],
                                                                 row['native'].get('state_preparation'),rec['state_preparation']))
                    except Exception as error: row['error']=str(error)
                    write_json(directory/'result.json',row);meta['runs'].append(row);save()
                    print('%s repeat %d: passed=%s, kinds=%s, error=%s'%(case,repeat,row['passed'],
                        {k:v for k,v in row.get('trace_kinds',{}).items() if k.startswith(('symbolic','predicate','control_validation'))},row.get('error')),flush=True)
                    if not row['passed']: raise RuntimeError('Failed physical/native oracle; retained evidence')
        except Exception as error:
            meta['error']=str(error)
        finally:
            restored=jlink(['h','loadbin %s 0x0'%backup,'verifybin %s 0x0'%backup,'r','g'],out/'restore.log')
            meta['restored']='Verify successful.' in restored;save()
    print('Evidence: '+str(out),flush=True)
    return int(not meta['restored'] or len(meta['runs'])!=args.repeat*len(args.cases) or not all(r['passed'] for r in meta['runs']))


if __name__=='__main__': raise SystemExit(main())
