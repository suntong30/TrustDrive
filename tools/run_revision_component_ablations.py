#!/usr/bin/env python3
"""Isolated interventions on frozen recorder components and ARM model snapshots.

No physical execution-time or full-system boot claim follows from host times.
"""
import argparse
import copy
import hashlib
import inspect
import json
from pathlib import Path
import subprocess
import sys
import time
from concolic.peripheral import IgnorePeripheral
from concolic.placement import PendingWriteQueue, RecordingStats, PlacementPolicy
from run_oracle_fault_simulation import Callback, cases
from run_tfm_probe import ROOT, digest


class Writes:
    def __init__(self):self.calls=[]
    def write_memory(self,address,size,value,raw=False):
        self.calls.append([address,size,bytes(value).hex() if raw else value,raw])


def batch(groups,enabled):
    stats=RecordingStats(); queue=PendingWriteQueue(stats=stats); target=Writes()
    for group in groups:
        for v in group:
            queue.append(v['addr'],v['size'],bytes.fromhex(v['raw_value']) if v.get('raw') else v['value'],
                v['pc'],v['role'],source_kind=v.get('source_kind','mmio_write'),raw=v.get('raw',False))
            if not enabled:queue.flush(target,reason='immediate',is_real=True)
        queue.flush(target,reason='recorded_barrier',is_real=True)
    return target.calls,stats.to_dict()


def validate(c,enabled):
    s=IgnorePeripheral.__new__(IgnorePeripheral);s.name='revision-validation-ablation'
    s.policy=PlacementPolicy(dict(mode='trustdrive',validation_retries=2,validation_delay_s=0))
    s.is_use_real=enabled;s.jlink_target=Callback(c['values']);s.stats=RecordingStats();s.tracer=None
    s.events=[];s._emit_trace=lambda kind,**kw:s.events.append(dict(kind=kind,**kw))
    s.pending_writes=PendingWriteQueue(stats=s.stats)
    s.pending_validations=[dict(addr=0x500094c4,size=c['size'],pc=0x1000,expected=1,mask=c['mask'])]
    error=None
    try:s.end_transaction(reason='component_ablation');accepted=True
    except Exception as exc:accepted=False;error=repr(exc)
    return dict(accepted=accepted,error=error,callback_calls=len(s.jlink_target.calls),events=s.events,
        stats=s.stats.to_dict(),model_truth=c['model_truth'],category=c['category'],name=c['name'])


def snapshot_worker(out):
    from e1_sensor_emulator import Subject,Machine,PROFILE,MESSAGE,TWIM,RTC
    from run_e1_sensor_simulation import cases as sensor_cases
    from analyze_e1_current_scopes import BASE
    index=json.loads((BASE/'build_index.json').read_text());rows=[];preparation=[]
    for item in index:
        if item['subject']=='dht11':continue
        subject=Subject(ROOT/item['build_directory']/'tfm_s.elf',item['subject'])
        case=sensor_cases(subject.name)[0]
        def fresh(directory):
            m=Machine(subject,case,directory)
            addr,n=subject.symbols['params'];src,sz=subject.symbols[PROFILE[subject.name]['params']]
            assert n==sz;m.cpu.mem_write(addr,bytes(m.cpu.mem_read(src,n)))
            assert m.call('replayer_i2c_init')['returned']
            m.model.phase='init';m.message(PROFILE[subject.name]['data_size'])
            assert m.call('tfm_sensor_init',[MESSAGE],budget=250000)['returned']
            return m
        start=time.perf_counter(); seed=fresh(out/subject.name/'seed')
        regions=[(0x20000000,0x80000),(TWIM,0x1000),(RTC,0x1000),(0x50842000,0x1000)]
        memory=[(a,bytes(seed.cpu.mem_read(a,n))) for a,n in regions]
        context=seed.cpu.context_save()
        model_state=copy.deepcopy({k:v for k,v in seed.model.__dict__.items() if k!='m'})
        state={k:copy.deepcopy(getattr(seed,k)) for k in ['instructions','events','effects','shims','outputs','calls','replay_pos','ended']}
        preparation.append(dict(subject=subject.name,elapsed_s=time.perf_counter()-start,bytes=sum(len(b) for _,b in memory),
            saved_instructions=seed.instructions,elf=str(subject.path.relative_to(ROOT)),elf_sha256=subject.digest))
        signatures={}
        for repeat in range(10):
            for enabled in ([False,True] if repeat%2==0 else [True,False]):
                directory=out/subject.name/('%02d_%s'%(repeat,'snapshot' if enabled else 'reset'))
                start=time.perf_counter()
                if enabled:
                    m=seed;directory.mkdir(parents=True);m.directory=directory
                    m.cpu.context_restore(context)
                    for a,data in memory:m.cpu.mem_write(a,data)
                    for k,v in state.items():setattr(m,k,copy.deepcopy(v))
                    for k,v in model_state.items():setattr(m.model,k,copy.deepcopy(v))
                    prep_instructions=0
                else:
                    m=fresh(directory);prep_instructions=m.instructions
                prepare_s=time.perf_counter()-start
                m.model.phase='read';m.message(PROFILE[subject.name]['data_size'])
                start=time.perf_counter();call=m.call('tfm_sensor_read',[MESSAGE]);execute_s=time.perf_counter()-start
                assert call['returned'] and call['error'] is None
                signature=dict(outputs=call['outputs'],instructions=call['instructions'],trace=call['uncompressed_pc_sha256'],
                    return_value=call['return_value'],ram_sha256=hashlib.sha256(bytes(m.cpu.mem_read(0x20000000,0x80000))).hexdigest())
                if signatures:assert signature==signatures,subject.name
                else:signatures=signature
                rows.append(dict(subject=subject.name,case='snapshot' if enabled else 'full_transaction_reset',repeat=repeat,
                    prepare_s=prepare_s,execute_s=execute_s,total_s=prepare_s+execute_s,
                    prepare_instructions=prep_instructions,transaction_instructions=call['instructions'],
                    signature=signature,equivalent=True,trace=str((directory/call['pc_trace']).relative_to(out)),trace_sha256=call['pc_trace_sha256']))
        print(subject.name,'snapshot pairs passed',flush=True)
    return dict(rows=rows,preparation=preparation)


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--worker',action='store_true');a=p.parse_args();out=a.out.resolve();out.mkdir(parents=True,exist_ok=False)
    frozen=json.loads((ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json').read_text())['files']
    for name in ['concolic/concolic/peripheral.py','concolic/concolic/placement.py']:assert digest(ROOT/name)==frozen[name]
    if not a.worker:
        runs=[]
        for repeat in range(1,4):
            path=out/('process%d'%repeat)
            result=subprocess.run([sys.executable,str(Path(__file__).resolve()),'--worker','--out',str(path)],stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
            (out/('process%d.log'%repeat)).write_bytes(result.stdout)
            if result.returncode:raise RuntimeError('Worker failed: '+str(path))
            runs.append(dict(repeat=repeat,result=str(path/'results.json'),sha256=digest(path/'results.json')))
            print('component process',repeat,'passed',flush=True)
        (out/'manifest.json').write_text(json.dumps(dict(runs=runs,complete=True,runner_sha256=digest(Path(__file__)),
            scope='Host component interventions: unchanged queue/validation methods and archived ARM transaction snapshot; no original full-boot snapshot or physical timing claim.'),indent=2)+'\n');return
    batch_rows=[];inputs={}
    for op in [0,5,6]:
        path=ROOT/('revision_artifacts/extensions/20261016T060245Z_native_extensions/recording_20261016T064338Z/repeat-01-op-%d/recorder/trustdrive_trace.jsonl'%op)
        inputs[str(path.relative_to(ROOT))]=digest(path);groups=[];pending=[]
        for row in map(json.loads,path.read_text().splitlines()):
            if row['kind']=='pending_write':pending.append(row)
            elif row['kind']=='flush_begin':
                assert len(pending)==row['n'];groups.append(pending);pending=[]
        assert not pending and groups
        baseline,_=batch(groups,False)
        for repeat in range(30):
            for enabled in ([False,True] if repeat%2==0 else [True,False]):
                start=time.perf_counter()
                for _ in range(100):calls,stats=batch(groups,enabled)
                elapsed=time.perf_counter()-start;assert calls==baseline
                batch_rows.append(dict(operation=op,repeat=repeat,batching=enabled,host_batch_s=elapsed,transactions=100,
                    stats=stats,write_calls=len(calls),write_trace_sha256=hashlib.sha256(json.dumps(calls).encode()).hexdigest(),equivalent=True))
    validation=[]
    for c in cases():
        for enabled in (False,True):
            start=time.perf_counter();r=validate(c,enabled);r.update(validation_enabled=enabled,elapsed_s=time.perf_counter()-start)
            validation.append(r)
    snapshots=snapshot_worker(out/'snapshots')
    (out/'results.json').write_text(json.dumps(dict(batch=batch_rows,validation=validation,snapshot=snapshots,inputs=inputs,
        source_hashes={n:frozen[n] for n in ['concolic/concolic/peripheral.py','concolic/concolic/placement.py']},
        snapshot_scope='Transaction model reset/init vs full register/RAM/controller-model snapshot restore; creation cost separately reported; never a five-day system-boot comparison.',
        batching_scope='Real recorded write groups, unchanged queue with immediate vs barrier flush, modeled transport callback; count actual callback calls, no invented J-Link latency.'),indent=2,sort_keys=True)+'\n')

if __name__=='__main__':main()
