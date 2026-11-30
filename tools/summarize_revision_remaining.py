#!/usr/bin/env python3
"""Audit raw supplemental observations and build repeat-aware publication tables."""
import argparse
import csv
import ctypes as C
from collections import defaultdict
import hashlib
import json
import math
from pathlib import Path
import statistics as S
import sys
from run_tfm_probe import ROOT,digest
from run_revision_matched_models import Camera,Sensor
from run_e1_sensor_service_board import unpack
from run_e1_capture_host import decode,reference,fnv
from analyze_e1_sensor_simulation import decode as sensor_decode,reference as sensor_reference
from run_revision_runtime_supplement import Evidence as Runtime,Reply as RuntimeReply

BASE=ROOT/'revision_artifacts/revision_remaining_20261017'
def dump(p,d):p.write_text(json.dumps(d,indent=2,sort_keys=True)+'\n')
def csvout(p,rows):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--out',type=Path,default=BASE/'report');args=ap.parse_args()
    out=args.out.resolve();out.mkdir(parents=True,exist_ok=True);inputs={};observations=[];functional=[];campaigns={}
    def pin(p,expected=None):
        p=Path(p).resolve();h=digest(p)
        if expected is not None:assert h==expected,str(p)
        inputs[str(p)]=h;return h
    def read(p):pin(p);return json.loads(Path(p).read_text())
    def observe(family,name,variant,repeat,value,unit,evidence,source,details='',calls_per_observation=1):
        observations.append(dict(family=family,name=name,variant=variant,repeat=repeat,value=value,unit=unit,
            evidence=evidence,source=source,details=details,calls_per_observation=calls_per_observation))
    for folder,kind in [('camera_pair_v1','camera'),('sensor_pairs_v1','sensor'),('runtime_v2','runtime')]:
        directory=BASE/folder;m=read(directory/'manifest.json');assert m['restored'] and 'error' not in m
        pin(directory/'original_flash.bin',m['original_flash_sha256']);pin(directory/'restore.log')
        rows=m['rows'];campaigns[kind]=dict(calls=len(rows),manifest=str((directory/'manifest.json').relative_to(ROOT)),
            manifest_sha256=digest(directory/'manifest.json'),restored=True)
        for r in rows:
            path=directory/r['evidence'];pin(path,r['sha256']);E=dict(camera=Camera,sensor=Sensor,runtime=Runtime)[kind]
            raw=path.read_bytes();assert len(raw)==C.sizeof(E);v=E.from_buffer_copy(raw)
            assert v.done==0x434f4d50 and v.transport_status==r['transport_status']
            ticks=v.ticks if kind=='runtime' else v.elapsed_cycles
            assert ticks==r['ticks'] and v.clock_hz==r['clock_hz']
            assert math.isclose(r['elapsed_us'],ticks*1e6/v.clock_hz,rel_tol=1e-12)
            if kind=='camera':
                assert r['protocol_match'] and decode(v.reply)==r['actual']
                if v.reply.capture.status==0:
                    expected=reference((48,64)[v.request.profile],v.request.seed)
                    assert bytes(v.output[:len(expected)])==expected and v.reply.hash==fnv(expected)
                functional.append(dict(subject='camera',variant=r['variant'],repeat=r['repeat'],case=r['case'],
                    measurement=r['measurement'],protocol_match=True,functional_match=r.get('functional_match'),source=str(path.relative_to(ROOT))))
            elif kind=='sensor':
                assert r['protocol_match'] and unpack(v.reply)==r['actual']
                if 'functional_match' in r:
                    assert sensor_decode(r['subject'],bytes(v.reply.data[:v.reply.lengths[3]]).hex())==r['observed_fields']
                    assert r['functional_match']==(r['observed_fields']==r['reference_fields'])
                functional.append(dict(subject=r['subject'],variant=r['variant'],repeat=r['repeat'],case=r['case'],
                    measurement=r['measurement'],protocol_match=True,functional_match=r.get('functional_match'),source=str(path.relative_to(ROOT))))
            else:
                actual={k:getattr(v.reply,k) for k,_ in RuntimeReply._fields_};assert actual==r['actual']
                assert r['passed'] and all(r['checks'].values())
                for k,x in r['expected'].items():assert actual[k]==x
                if r['bad_shape']:assert v.transport_status==-135 and bytes(v.reply)==b'\xa5'*48
                else:assert v.transport_status==0 and v.reply.guard==0xc0decafe
                q={k:getattr(v.request,k) for k,_ in v.request._fields_}
                assert all(q[k]==x for k,x in r['request'].items())
                if r['case'].startswith('helper_begin_ready'):
                    setup=r['trusted_fixture_setup'];assert q['value']==0
                    assert setup['origin']=='privileged_debugger_not_REE'
                    assert setup['ready']==int(r['case'][-1])
                    if r['variant']=='secure':
                        assert setup['spu_ram_permission']&16
                        assert 0x20000000<=(setup['address']&~0x10000000)<0x20040000
            family='matched_'+kind if kind!='runtime' else 'runtime_'+r['category']
            name=(r.get('subject','')+':' if kind=='sensor' else '')+r['case']
            if kind=='runtime' and r['case']=='helper_begin':name+=':ready%d'%r['request']['value']
            if kind=='runtime' and r['case']=='invalid_operation':name+=':'+','.join('%s=%s'%(k,x) for k,x in sorted(r['request'].items()))
            if kind in ['camera','sensor']:name=('timing:' if r['measurement'] else 'validation:')+name
            observe(family,name,r['variant'],r['repeat'],r['elapsed_us'],'us','MCU clock with model inputs',str(path.relative_to(ROOT)),
                'Includes model and wrapper cost; numerical source errors retained. Not physical sampling latency.' if kind!='runtime' else
                'New manual service; modeled DAC; typed advisory-only helper; attempted return checks are not arbitrary helper authentication.')
        if kind in ['camera','sensor']:
            builds=m['config']
        else:builds=[dict(build=v['path']) for v in m['builds'].values()]
        for item in builds:
            build=ROOT/item['build'];bm=read(build/'build.json')
            for name,x in bm['binaries'].items():pin(build/name,x['sha256'])
            for name,h in bm['sources'].items():pin(build/'sources'/name,h)
        if kind in ['camera','sensor']:
            for subject in sorted({b['subject'] for b in builds}):
                pair={b['variant']:ROOT/b['build'] for b in builds if b['subject']==subject}
                if kind=='sensor':
                    common=read(pair['native']/'sources/native_comparison_contract.json')['common_sources']
                else:
                    common={name:digest(pair['native']/'sources'/name) for name in ['capture.c','fixture.c','capture.h','fixture.h','generated_profiles.h','app/src/main.c']}
                for name,h in common.items():
                    pin(pair['native']/'sources'/name,h);pin(pair['secure']/'sources'/name,h)
                for name in ['zephyr-version.log','compiler.log','tfm-version.log','nordic-version.log']:
                    assert digest(pair['native']/name)==digest(pair['secure']/name),(subject,name)
                    pin(pair['native']/name);pin(pair['secure']/name)
    ab=read(BASE/'ablations_v1/manifest.json');assert ab['complete'];batch_counts=[];validation=[];snapshot_cost=[]
    for item in ab['runs']:
        path=Path(item['result']);pin(path,item['sha256']);d=read(path);rep=item['repeat']
        for source,h in d['inputs'].items():pin(ROOT/source,h)
        for source,h in d['source_hashes'].items():pin(ROOT/source,h)
        for row in d['batch']:
            assert row['equivalent'];mode='batched' if row['batching'] else 'immediate'
            observe('ablation_batching','operation%d'%row['operation'],mode,rep,row['host_batch_s']*1e6/100,'us',
                'host frozen component; modeled callback',str(path.relative_to(ROOT)),
                'A sample is the mean of 100 component transactions; CI over three fresh processes; no J-Link latency model.',100)
            if row['repeat']==0:batch_counts.append(dict(repeat=rep,operation=row['operation'],variant=mode,writes=row['write_calls'],
                flushes=row['stats']['flushes'],max_batch=row['stats']['max_batch_size'],trace_sha256=row['write_trace_sha256']))
        for row in d['validation']:
            validation.append(dict(repeat=rep,case=row['name'],category=row['category'],enabled=row['validation_enabled'],
                accepted=row['accepted'],callback_calls=row['callback_calls'],model_truth=row['model_truth']))
            observe('ablation_validation',row['name'],'checked' if row['validation_enabled'] else 'skipped',rep,row['elapsed_s']*1e6,'us',
                'host frozen oracle with modeled callback',str(path.relative_to(ROOT)),'No device observations invented; lying and stale values can still pass.')
        for row in d['snapshot']['rows']:
            assert row['equivalent'];pin(path.parent/'snapshots'/row['trace'],row['trace_sha256'])
            for field in ['prepare_s','execute_s','total_s']:
                observe('ablation_snapshot',row['subject']+':'+field,row['case'],rep,row[field],'s',
                    'archived ARM ELF with peripheral model',str(path.relative_to(ROOT)),
                    'Transaction reset/init versus complete register, RAM and controller-model snapshot; includes logging and Python overhead, not full firmware boot.')
        for row in d['snapshot']['preparation']:
            snapshot_cost.append(dict(repeat=rep,**row));pin(ROOT/row['elf'],row['elf_sha256'])
            observe('snapshot_preparation',row['subject'],'one_time_seed',rep,row['elapsed_s'],'s','host model',str(path.relative_to(ROOT)),
                'Count this seed-construction cost once per initialized device state; restoring a stale physical state is not validated.')
    groups=defaultdict(lambda:defaultdict(list));metadata={}
    for r in observations:
        key=(r['family'],r['name'],r['variant']);groups[key][r['repeat']].append(r);metadata[key]=r
    stats=[];samples=[]
    for key,repeats in sorted(groups.items()):
        assert len(repeats)==3;means=[S.mean(r['value'] for r in rows) for _,rows in sorted(repeats.items())]
        mean=S.mean(means);sd=S.stdev(means);half=4.302652729911275*sd/math.sqrt(3)
        allrows=[r for _,rows in sorted(repeats.items()) for r in rows];values=[r['value'] for r in allrows];m=metadata[key]
        batched=m['calls_per_observation']>1
        stats.append(dict(family=key[0],name=key[1],variant=key[2],unit=m['unit'],repeat_unit='three warm resets' if key[0].startswith(('matched_','runtime_')) else 'three fresh host processes',
            evidence=m['evidence'],source='revision_artifacts/revision_remaining_20261017/report/input_manifest.json',details=m['details'],
            repeats=3,calls=sum(r['calls_per_observation'] for r in allrows),mean=mean,repeat_mean_sd=sd,
            call_sd=None if batched else S.stdev(values),ci95_low=mean-half,ci95_high=mean+half,observations=len(values),sample_sd=S.stdev(values)))
        for rep,rows in sorted(repeats.items()):
            for i,r in enumerate(rows,1):samples.append(dict(family=key[0],name=key[1],variant=key[2],repeat=rep,sample=i,value=r['value'],unit=r['unit'],source=r['source']))
    csvout(out/'variance_all.csv',stats);dump(out/'variance_all.json',stats);csvout(out/'variance_samples.csv',samples)
    csvout(out/'functional_results.csv',functional);csvout(out/'batching_counts.csv',batch_counts)
    csvout(out/'validation_cases.csv',validation);csvout(out/'snapshot_preparation.csv',snapshot_cost)
    m=read(BASE/'runtime_v2/manifest.json');security=[]
    for case in sorted({r['case'] for r in m['rows'] if r['category']=='helper'}):
        selected=[r for r in m['rows'] if r['category']=='helper' and r['case']==case]
        security.append(dict(case=case,observations=len(selected),secure_observations=sum(r['variant']=='secure' for r in selected),
            statuses=','.join(map(str,sorted({r['actual']['status'] for r in selected}))),
            unexpected_results=sum(not r['passed'] for r in selected),scope='new advisory-only helper interface'))
    csvout(out/'helper_results.csv',security)
    bench=[r for r in functional if r['measurement']]
    correctness=[]
    for subject in sorted({r['subject'] for r in bench}):
        for variant in ['native','secure']:
            subset=[r for r in bench if r['subject']==subject and r['variant']==variant]
            correctness.append(dict(subject=subject,variant=variant,observations=len(subset),functional_pass=sum(r['functional_match'] is True for r in subset),
                functional_fail=sum(r['functional_match'] is False for r in subset)))
    csvout(out/'nominal_correctness.csv',correctness)
    tasks=[
        ('E1','Coverage and runtime behavior','Reuse audited 28-scope table; new paired CPU calls retain independent numerical checks','e1_coverage_complete_20261017/coverage.csv'),
        ('E2','SPI extension','Complete physical recording/emission/deployment; 90 calls per variant','extensions/analysis_20261016_verified/summary.json'),
        ('E3','ADC extension','Complete internal-VDD recording/emission/deployment; 90 calls per variant','extensions/analysis_20261016_verified/summary.json'),
        ('E4','DAC extension','Add actual native and TF-M execution of original/emitted code with the digital model','revision_remaining_20261017/runtime_v2/manifest.json'),
        ('E5','Operation growth','Retain 1..5 code-size study and add stateful DAC sequences of 1..4 operations','revision_remaining_20261017/runtime_v2/manifest.json'),
        ('E6','Adversarial behavior','Add deployed advisory-helper return attacks, malformed requests and same-boot recovery; retain prior negative results','revision_remaining_20261017/report/helper_results.csv'),
        ('E7','Repeated performance and components','Add five native/secure sensor pairs, camera pair, DAC pairs, and three component interventions; retain IRQ/poll ablation','revision_remaining_20261017/report/variance_all.csv')]
    csvout(out/'experiment_completion.csv',[dict(experiment=e,task=t,status='executed_in_declared_scope',evidence=r,path=p) for e,t,r,p in tasks])
    frozen=read(ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json')
    for path,h in frozen['files'].items():pin(ROOT/path,h)
    for name in ['run_revision_matched_models.py','run_revision_runtime_supplement.py','run_revision_component_ablations.py','summarize_revision_remaining.py']:
        pin(ROOT/'tools'/name)
    pilot=read(BASE/'runtime_v1/manifest.json')
    assert pilot['restored'] and pilot.get('error')=='AssertionError()'
    assert len(pilot['rows'])==1422 and all(r['variant']=='native' for r in pilot['rows'])
    pin(BASE/'runtime_v1/restore.log')
    dump(out/'input_manifest.json',inputs)
    summary=dict(campaigns=campaigns,variance_rows=len(stats),variance_observations=len(samples),
        component_processes=3,snapshot_pairs=120,batching_conditions=6,validation_observations=len(validation),
        helper_observations=sum(r['category']=='helper' for r in m['rows']),
        helper_secure_observations=sum(r['category']=='helper' and r['variant']=='secure' for r in m['rows']),
        nominal_correctness=correctness,frozen_files_unchanged=len(frozen['files']),
        excluded_pilots=[dict(path='revision_artifacts/revision_remaining_20261017/runtime_v1',calls=1422,
            reason='Runner assumed secure-alias RAM addresses; actual TF-M ELF uses the physical secure-attributed range. Native runs complete; secure cases not started. Entire campaign repeated as runtime_v2 after normalizing alias and checking actual SPU permission.',restored=True)],
        all_campaigns_completed=True,physical_validation_is_gate=False,all_original_system_claims_verified=False,
        scope='Remaining revision experiments executed using declared model/CPU methods. New manual adapters are separate from the frozen original. General REE helper mediation, physical DAC/optical correctness and original system-wide correctness are not established.')
    dump(out/'summary.json',summary)
    artifacts={str(p.relative_to(out)):digest(p) for p in sorted(out.rglob('*')) if p.is_file() and p.name!='artifact_manifest.json'}
    dump(out/'artifact_manifest.json',artifacts)
    print(json.dumps(summary,indent=2))

if __name__=='__main__':main()
