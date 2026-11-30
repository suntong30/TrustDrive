#!/usr/bin/env python3
"""Exercise the frozen recorder oracle with an explicitly simulated read callback.

The callback models a faulty/lying transport. This is neither a physical branch
validation campaign nor an attack through a deployed PSA helper interface.
"""
import argparse
import collections
import inspect
import json
import math
from pathlib import Path
import shutil
import subprocess
import sys
import time

from concolic.peripheral import IgnorePeripheral
from concolic.placement import PendingWriteQueue, PlacementPolicy, RecordingStats
from run_tfm_probe import ROOT, digest
from summarize_revision import write_csv, write_json


def cases():
    vectors = [
        ('matching', [1], 'honest', 1),
        ('not_ready', [0, 0, 0], 'honest', 0),
        ('ready_at_retry_limit', [0, 0, 1], 'honest', 1),
        ('ready_after_retry_limit', [0, 0, 0, 1], 'honest', 1),
        ('extra_status_bit', [3, 3, 3], 'honest', 3),
        ('oversized_integer', [(1 << 32) + 1], 'invalid_transport_type_or_width', None),
        ('negative_integer', [1 - (1 << 32)], 'invalid_transport_type_or_width', None),
        ('boolean', [True], 'invalid_transport_type_or_width', None),
        ('fractional_float', [1.9], 'invalid_transport_type_or_width', None),
        ('decimal_string', ['1'], 'invalid_transport_type_or_width', None),
        ('ascii_bytes', [b'1'], 'invalid_transport_type_or_width', None),
        ('hex_string', ['0x1'], 'invalid_transport_type_or_width', None),
        ('null', [None], 'invalid_transport_type_or_width', None),
        ('nan', [float('nan')], 'invalid_transport_type_or_width', None),
        ('infinity', [float('inf')], 'invalid_transport_type_or_width', None),
        ('transport_exception', [IOError('simulated transport disconnect')], 'transport_error', None),
        ('transport_exhausted', [0, 0], 'transport_error', None),
        ('forged_ready', [1], 'lying_callback', 0),
        ('stale_ready', [1], 'stale_callback', 0),
    ]
    for label, values, category, truth in vectors:
        for mask in (1, 0xffffffff):
            yield dict(name=label + ('_bit' if mask == 1 else '_word'), values=values,
                       category=category, model_truth=truth, mask=mask, size=4)
    yield dict(name='zero_mask', values=[0], category='invalid_policy', model_truth=0, mask=0, size=4)
    yield dict(name='byte_overflow', values=[257], category='invalid_transport_type_or_width',
               model_truth=None, mask=255, size=1)


class Callback:
    def __init__(self, values):
        self.values=iter(values);self.calls=[]

    def read_memory(self, address, size, raw=False):
        self.calls.append(dict(address=address, size=size, raw=raw))
        value=next(self.values)
        if isinstance(value, Exception):raise value
        return value


def run_case(case):
    subject=IgnorePeripheral.__new__(IgnorePeripheral)
    subject.name='simulated-oracle-transport';subject.address=0x50009000
    subject.policy=PlacementPolicy(dict(mode='trustdrive',validation_retries=2,validation_delay_s=0))
    subject.is_use_real=True  # Routes into the unchanged hardware-callback code; the object below is a model.
    subject.jlink_target=Callback(case['values'])
    subject.stats=RecordingStats();subject.tracer=None;subject.events=[]
    subject._emit_trace=lambda kind,**fields:subject.events.append(dict(kind=kind,**fields))
    subject.pending_writes=PendingWriteQueue(stats=subject.stats)
    subject.pending_validations=[dict(addr=0x500094c4,size=case['size'],pc=0x1000,
                                     expected=1,mask=case['mask'])]
    started=time.monotonic();accepted=False;error=None
    try:
        subject.end_transaction(reason='simulated_callback_boundary')
        accepted=True
    except Exception as exc:error=type(exc).__name__+': '+str(exc)
    result={key:value for key,value in case.items() if key!='values'}
    result.update(inputs=[dict(type=type(x).__name__,representation=repr(x)) for x in case['values']],
                  accepted=accepted,error=error,callback_calls=subject.jlink_target.calls,
                  events=subject.events,stats=subject.stats.to_dict(),elapsed_s=time.monotonic()-started,
                  pending_candidates_after=len(subject.pending_validations))
    checks=[event for event in subject.events if event['kind']=='validate_status']
    if len(checks)!=1 or checks[0]['attempts']!=len(subject.jlink_target.calls):
        raise RuntimeError('Oracle evidence accounting mismatch')
    if accepted != any(event['kind']=='stats' for event in subject.events):
        raise RuntimeError('Transaction completion event disagrees with result')
    result['completion_event_emitted']=accepted
    return result


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--output',type=Path,required=True);p.add_argument('--worker',action='store_true')
    args=p.parse_args()
    if args.worker:
        write_json(args.output,dict(evidence_class='software_simulation',cases=[run_case(c) for c in cases()]))
        return
    output=args.output.resolve();output.mkdir(parents=True,exist_ok=False)
    frozen=ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json'
    baseline=json.loads(frozen.read_text())
    subjects=[ROOT/'concolic/concolic/peripheral.py',ROOT/'concolic/concolic/placement.py']
    if Path(inspect.getsourcefile(IgnorePeripheral)).resolve()!=subjects[0]:
        raise RuntimeError('Imported a different recorder')
    for path in subjects:
        if digest(path)!=baseline['files'][str(path.relative_to(ROOT))]:raise RuntimeError('Frozen subject changed')
    shutil.copy2(str(Path(__file__)),str(output/Path(__file__).name))
    runs=[];rows=[]
    for repeat in range(1,4):
        raw=output/('process-%02d.json'%repeat)
        command=[sys.executable,str(Path(__file__).resolve()),'--worker','--output',str(raw)]
        result=subprocess.run(command,cwd=str(ROOT),stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                              universal_newlines=True,timeout=60)
        log=output/('process-%02d.log'%repeat);log.write_text(result.stdout)
        if result.returncode:raise RuntimeError('Simulation subprocess failed: '+str(log))
        data=json.loads(raw.read_text())
        runs.append(dict(repeat=repeat,path=str(raw.relative_to(ROOT)),sha256=digest(raw),
                         log_sha256=digest(log),cases=len(data['cases'])))
        for case in data['cases']:
            row=dict(repeat=repeat,name=case['name'],category=case['category'],size=case['size'],mask=case['mask'],
                     accepted=case['accepted'],attempts=len(case['callback_calls']),
                     model_truth=case['model_truth'],error=case['error'],elapsed_s=case['elapsed_s'])
            rows.append(row)
    grouped={}
    for category in sorted(set(r['category'] for r in rows)):
        selected=[r for r in rows if r['category']==category]
        grouped[category]=dict(cases_per_process=len(selected)//3,observations=len(selected),
                               accepted=sum(r['accepted'] for r in selected),rejected=sum(not r['accepted'] for r in selected))
    write_csv(output/'cases.csv',rows)
    summary=dict(evidence_class='software_simulation',processes=3,cases_per_process=len(rows)//3,
                 observations=len(rows),categories=grouped,runs=runs,
                 source_sha256={str(path.relative_to(ROOT)):digest(path) for path in subjects},
                 runner_sha256=digest(Path(__file__)),implementation_changed=False,
                 all_repeats_agree=all(len({r['accepted'] for r in rows if r['name']==name})==1
                                      for name in {r['name'] for r in rows}),
                 scope='Frozen IgnorePeripheral.end_transaction/validate_pending with modeled read_memory callback. No real device, no generated secure helper, no new hardware-validated paths.',
                 interpretation='Masked equality trusts callback provenance and coerces values with int(). Accepted faulty inputs are observations, not passing security properties. Lying/stale transport is outside a trusted-debug-interface assumption.')
    write_json(output/'summary.json',summary)
    print(json.dumps(summary,indent=2))


if __name__=='__main__':main()
