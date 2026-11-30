#!/usr/bin/env python3
"""Independently recount timing-campaign traces before publishing any coverage."""
import argparse
from collections import Counter
import csv
import gzip
import hashlib
import json
from pathlib import Path
import struct
import shutil
from trustdrive_edge_coverage import Firmware,CONDITIONS,base,target

ROOT=Path(__file__).resolve().parents[1]
PAPER=ROOT.parent/'sensys_revision_scoped_20261018'
BASE=ROOT/'revision_artifacts/table4_coverage_20261019'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+'\n')
def rows(p):return list(csv.DictReader(p.open()))
def csvout(p,rs):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rs[0]));w.writeheader();w.writerows(rs)

def pc_edges(fw,path,checksum):
    assert sha(path)==checksum
    data=gzip.open(str(path),'rb').read();pcs=struct.unpack('<%dI'%(len(data)//4),data)
    edges=Counter()
    for a,b in zip(pcs,pcs[1:]):
        if 0xffffffff in (a,b):continue
        i=fw.instructions.get(a)
        if i and base(i) in CONDITIONS and a not in fw.predicated:
            assert b in (a+i.size,target(i)),(hex(a),hex(b))
            edges[(hex(a),hex(b))]+=1
    return edges,hashlib.sha256(data).hexdigest()

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    out=p.parse_args().out.resolve();out.mkdir(parents=True,exist_ok=False)
    rawpath=ROOT/'revision_artifacts/e1_coverage_complete_20261017/branch_outcomes.csv'
    raw=rows(rawpath);scopes={s['id']:s for s in json.loads((rawpath.parent/'scopes.json').read_text())}
    idx={(r['scope'],r['source'],r['destination']):r for r in raw}
    old=PAPER/'build/pre_table4_95_20261019/evidence'
    boundary=BASE/'boundary_audit_v2';audit=json.loads((boundary/'audit.json').read_text())
    assert audit['status']=='passed' and audit['script_sha256']==sha(ROOT/'tools/audit_table4_boundaries_20261019.py')
    exclusions=rows(old/'coverage_contract_exclusions.csv')+rows(boundary/'exclusions.csv')
    assert len(exclusions)==len({(r['scope'],r['source'],r['destination']) for r in exclusions})
    additional=rows(old/'coverage_extension_observations.csv')
    cases=rows(old/'coverage_native_model_cases.csv');witnesses={}
    native_scope=scopes['mpu6050.native.default'];fw=Firmware(ROOT/native_scope['elf'])
    native=BASE/'native_formal_v1';manifest=json.loads((native/'manifest.json').read_text())
    assert manifest['complete'] and manifest['physical_validations_added']==0
    assert manifest['script_sha256']==sha(ROOT/'tools/model_native_mpu_timing_20261019.py')
    assert manifest['dependency_sha256']==sha(ROOT/'tools/model_native_mpu6050_coverage.py')
    assert manifest['elf_sha256']==sha(ROOT/native_scope['elf'])==native_scope['elf_sha256']
    # Recount prior native traces too, so the union is built from edge sets.
    oldnative=ROOT/'revision_artifacts/mpu_native_model_20261019/formal_v1'
    om=json.loads((oldnative/'manifest.json').read_text());assert len(om['cases'])==13
    for r in om['cases']:
        path=oldnative/r['case']['label']/r['trace'];es,digest=pc_edges(fw,path,r['trace_sha256'])
        assert es=={(e['source'],e['destination']):e['count'] for e in r['edges']}
        for edge in es:witnesses.setdefault(edge,(r['case']['label'],path))
    for row in manifest['cases']:
        path=native/row['result'];rep=native/row['repeat_result']
        assert sha(path)==row['result_sha256'] and sha(rep)==row['repeat_result_sha256']
        r=json.loads(path.read_text());again=json.loads(rep.read_text());label=r['case']['label']
        es,digest=pc_edges(fw,path.parent/r['trace'],r['trace_sha256'])
        es2,digest2=pc_edges(fw,rep.parent/again['trace'],again['trace_sha256'])
        claimed={(e['source'],e['destination']):e['count'] for e in r['edges']}
        assert es==es2==claimed and digest==digest2
        assert gzip.open(str(path.parent/'mmio.json.gz'),'rb').read()==gzip.open(str(rep.parent/'mmio.json.gz'),'rb').read()
        assert r['complete'] and r['clock_monotonic'] and not r['isa_compatibility']
        assert all(a<=b for a,b in zip(r['firmware_time_reads'],r['firmware_time_reads'][1:]))
        assert r['result']==(0 if r['case']['fault']=='normal' else -5)
        assert r['result']!=0 or r['payload_oracle_match'] is True
        if r['case']['fault']=='timeout':
            assert [e['kind'] for e in r['irq_delivery']]==['rtc_timeout']
        cases.append(dict(case=label,pc_sha256=digest,sample_oracle=r['payload_oracle_match'],status=r['result']))
        for edge in es:witnesses.setdefault(edge,(label,path.parent/r['trace']))
    assert len(manifest['cases'])==8 and len(cases)==21
    native_observations=[];summaries=[];unobserved=[]
    for name in ['mpu6050.native.default','mpu6050.native.policy_union']:
        rs=[r for r in raw if r['scope']==name];assert len(rs)==344
        phys={(r['source'],r['destination']) for r in rs if r['recorded_hardware_grounded']=='True' or r['native_physical']=='True'}
        modeled={(r['source'],r['destination']) for r in rs if (r['source'],r['destination']) in witnesses}
        exc={(r['source'],r['destination']) for r in exclusions if r['scope']==name}
        union=phys|modeled;assert not exc&union
        for a,b in sorted(modeled-phys):
            r=idx[(name,a,b)];label,path=witnesses[(a,b)]
            native_observations.append(dict(scope=name,elf_sha256=r['elf_sha256'],source=a,destination=b,
                hardware_dependent=r['hardware_dependent'],evidence='M',case=label,
                trace_sha256=sha(path),trace=str(path.relative_to(ROOT))))
        h={(r['source'],r['destination']) for r in rs if r['hardware_dependent']=='True'}
        retained=344-len(exc)
        summaries.append(dict(additional_excluded=len(exc)-77,all_percent=100*len(union)/retained,
            combined_observed=len(union),evidence='P+M',h_observed=len(h&union),
            h_physical_only=len(h&phys),h_retained=len(h-exc),model_observed=len(modeled),
            new_model_outcomes=len(modeled-phys),physical_only_percent=100*len(phys)/retained,
            physical_recorded_observed=len(phys),prior_excluded=77,raw=344,retained=retained,scope=name))
        for r in rs:
            if (r['source'],r['destination']) not in exc|union:
                unobserved.append({k:r[k] for k in ['scope','source','destination','function','hardware_dependent']})
    assert all(s['combined_observed']==161 and s['retained']==168 and s['h_observed']==34 for s in summaries)

    dht=BASE/'dht_formal_v2';dm=json.loads((dht/'manifest.json').read_text());dht_checks=[]
    assert dm['complete'] and dm['script_sha256']==sha(ROOT/'tools/model_dht_timing_coverage_20261019.py')
    for kind in ['current','bridge']:
        name='dht11.'+kind+'.read';s=scopes[name];fw=Firmware(ROOT/s['elf']);assert sha(ROOT/s['elf'])==s['elf_sha256']
        rs=[r for r in raw if r['scope']==name];allowed={(r['source'],r['destination']) for r in rs}
        existing={(r['source'],r['destination']) for r in rs if r['model_observed']=='True'}
        observed={}
        if kind=='current':
            for row in dm['cases']:
                path=dht/row['model'];r=json.loads(path.read_text());assert sha(path)==row['model_sha256']
                assert r['elf_sha256']==s['elf_sha256']
                call=r['calls'][-1];trace=path.parent/call['pc_trace']
                es,digest=pc_edges(fw,trace,call['pc_trace_sha256'])
                assert es=={(e['source'],e['destination']):e['count'] for e in call['edges']}
                assert digest==call['uncompressed_pc_sha256'] and call['returned']
                for edge in es:
                    if edge in allowed:observed.setdefault(edge,(row['case']['label'],trace))
        else:
            first=json.loads((dht/'bridge_dht11/results.json').read_text())
            repeat=json.loads((dht/'bridge_dht11_repeat/results.json').read_text())
            assert first['complete'] and repeat['complete'] and first['elf_sha256']==s['elf_sha256']
            assert first['runner_sha256']==sha(ROOT/'tools/run_e1_sensor_service_coverage.py')
            ending={i.address+i.size:i.address for i in fw.instructions.values()}
            for r,rr in zip(first['cases'],repeat['cases']):
                trace=dht/'bridge_dht11'/r['trace'];trace2=dht/'bridge_dht11_repeat'/rr['trace']
                assert sha(trace)==r['trace_sha256'] and sha(trace2)==rr['trace_sha256']
                data=gzip.open(str(trace),'rb').read();assert data==gzip.open(str(trace2),'rb').read()
                triples=list(struct.iter_unpack('<III',data));es=Counter()
                for (pc,size,phase),(nxt,_,_) in zip(triples,triples[1:]):
                    edge=(hex(ending.get(pc+size,0)),hex(nxt))
                    if phase==2 and edge in allowed:es[edge]+=1
                assert es=={(hex(e['source']),hex(e['destination'])):e['count'] for e in r['edges']['read']}
                assert r['harness_status']==0 and r['read_return']==0 and r['reply_hex']==rr['reply_hex']
                source_row=next(x for x in dm['cases'] if x['case']['label']==r['case'])
                # Reply has 17 scalar words, two status slots, then the sample.
                actual=list(struct.unpack('<hh',bytes.fromhex(r['reply_hex'])[76:80]))
                assert actual==source_row['payload_oracle_actual']
                for edge in es:observed.setdefault(edge,(r['case'],trace))
        new=set(observed)-existing;assert len(new)==2,(name,new)
        exc={(r['source'],r['destination']) for r in exclusions if r['scope']==name}
        assert not exc&(existing|set(observed))
        for a,b in sorted(new):
            r=idx[(name,a,b)];label,path=observed[(a,b)]
            additional.append(dict(scope=name,elf_sha256=s['elf_sha256'],source=a,destination=b,
                hardware_dependent=r['hardware_dependent'],evidence='M',case=label,
                trace_sha256=sha(path),trace=str(path.relative_to(ROOT))))
        dht_checks.append(dict(scope=name,new_outcomes=len(new),new_h_outcomes=2,
            observed_total=len(existing|set(observed)),physical_validations_added=0,
            payload_validation_passed=False))

    for row in additional+native_observations:
        assert (row['scope'],row['source'],row['destination']) not in {
            (e['scope'],e['source'],e['destination']) for e in exclusions}
    csvout(out/'coverage_contract_exclusions.csv',exclusions)
    csvout(out/'coverage_extension_observations.csv',additional)
    csvout(out/'coverage_native_extension_observations.csv',native_observations)
    csvout(out/'coverage_native_evidence_union.csv',summaries)
    csvout(out/'coverage_native_model_cases.csv',cases)
    csvout(out/'coverage_native_unobserved.csv',unobserved)
    nrules=rows(old/'coverage_native_exclusion_rules.csv')
    for rule in audit['rules']:
        if rule['scope']=='mpu6050.native.default':nrules.append(dict(count=1,id=rule['rule'],reason=rule['reason']))
    csvout(out/'coverage_native_exclusion_rules.csv',nrules)
    result=dict(status='passed',script_sha256=sha(Path(__file__).resolve()),
        original_inventory_sha256=sha(rawpath),native_cases_total=21,native_cases_added=8,
        native_summary=summaries,dht=dht_checks,dht_model_cases_added=2,
        boundary_audit_sha256=sha(boundary/'audit.json'),
        native_manifest_sha256=sha(native/'manifest.json'),dht_manifest_sha256=sha(dht/'manifest.json'),
        pc_and_block_traces_independently_recounted=True,no_observed_outcomes_excluded=True,
        model_repeat_pc_and_mmio_match=True,physical_observations_unchanged=True,
        physical_validations_added=0,dht_payload_bug_retained=True)
    save(out/'audit.json',result)
    sources=out/'sources';sources.mkdir()
    for name in ['audit_table4_models_20261019.py','audit_table4_boundaries_20261019.py',
                 'model_native_mpu_timing_20261019.py','model_dht_timing_coverage_20261019.py']:
        shutil.copy2(str(ROOT/'tools'/name),str(sources/name))
    save(sources/'hashes.json',{p.name:sha(p) for p in sources.glob('*.py')})
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
