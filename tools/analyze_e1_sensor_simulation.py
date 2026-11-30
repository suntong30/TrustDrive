#!/usr/bin/env python3
"""Recompute simulation coverage from full PC traces and check independent vectors.

Successful transcript playback is not successful sensing or hardware validation.
All original static outcomes remain in the denominator, including unobserved ones.
"""
import argparse
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import struct
from analyze_e1_current_scopes import BASE, write_json, write_csv, verify_build
from run_tfm_probe import ROOT, digest


def require(condition,message):
    if not condition:raise ValueError(message)


def signed_div(a,b):return -(abs(a)//b) if a<0 else a//b


def reference(subject,vector):
    # Independently declared wire fixtures, without calling the model decoder.
    axes=[(4096,8192,12288),(-16384,0,16384),(-32768,32764,-16)][vector]
    if subject=='mpu9250':
        scaled=[signed_div(x*2000,32767) for x in axes]
        return dict(accel=scaled,gyro=list(reversed(scaled)))
    if subject=='mma845x':return dict(xyz=[signed_div(x,16) for x in axes])
    if subject=='mag3110':return dict(xyz=list(axes))
    if subject=='mpl3115a2':
        return [dict(pressure_pa=100000,temperature_deci_c=235,status=8),
            dict(pressure_pa=101325,temperature_deci_c=-105,status=8),
            dict(pressure_pa=85000,temperature_deci_c=-2,status=8)][vector]
    return [dict(humidity=550,temperature=240),dict(humidity=750,temperature=120),
        dict(humidity=300,temperature=320)][vector]


def decode(subject,payload):
    b=bytes.fromhex(payload)
    if subject=='mpu9250':
        x=struct.unpack('<6h',b);return dict(accel=list(x[:3]),gyro=list(x[3:]))
    if subject in ('mma845x','mag3110'):return dict(xyz=list(struct.unpack('<3h',b)))
    if subject=='mpl3115a2':return dict(pressure_pa=struct.unpack_from('<I',b)[0],status=b[4],
        temperature_deci_c=struct.unpack_from('<h',b,6)[0])
    h,t=struct.unpack('<HH',b);return dict(humidity=h,temperature=t)


def verify_trace(call,directory,scope):
    path=directory/call['pc_trace']
    require(digest(path)==call['pc_trace_sha256'],'Compressed trace hash mismatch')
    raw=gzip.open(str(path),'rb').read()
    require(hashlib.sha256(raw).hexdigest()==call['uncompressed_pc_sha256'],'PC sequence hash mismatch')
    require(len(raw)==4*call['instructions'],'Instruction count differs from full trace')
    pcs=[row[0] for row in struct.iter_unpack('<I',raw)]
    require(bool(pcs) and call['error'] is None,'Empty or failed CPU execution')
    # Unicorn 1.0.1 count accounting excludes some intercepted shim entries;
    # code-hook observations can exceed the requested engine count slightly.
    if not call['returned']:require(call['instructions']>=call['instruction_budget'],'Unexplained early termination')
    else:require(call['final_pc']=='0x1ff000','Invalid harness return address')
    observed=Counter()
    if scope:
        require(pcs[0]==int(scope['entry_address'],16),'Wrong entry address')
        allowed=set(tuple(int(v,16) for v in edge) for edge in scope['edges'])
        sites=set(x[0] for x in allowed)
        for a,b in zip(pcs,pcs[1:]):
            if a in sites:
                require((a,b) in allowed,'Observed successor outside frozen branch scope')
                observed[(a,b)]+=1
        saved=Counter({(int(x['source'],16),int(x['destination'],16)):x['count']
            for x in call['edges'] if int(x['source'],16) in sites})
        require(saved==observed,'Stored edge counts differ from instruction trace')
    return pcs,observed


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--campaign',type=Path,required=True)
    p.add_argument('--output',type=Path,required=True)
    args=p.parse_args();campaign=args.campaign.resolve();out=args.output.resolve();out.mkdir(parents=True,exist_ok=True)
    inputs={}
    def pin(path,expected=None):
        actual=digest(path)
        if expected is not None:require(actual==expected,'Input changed: '+str(path))
        inputs[str(path.relative_to(ROOT))]=actual
    pin(campaign/'manifest.json');manifest=json.loads((campaign/'manifest.json').read_text())
    require(manifest['complete'],'Incomplete campaign')
    for name,value in manifest['script_sha256'].items():pin(ROOT/name,value)
    pin(BASE/'build_index.json',manifest['build_index_sha256'])
    for row in json.loads((BASE/'build_index.json').read_text()):verify_build(ROOT/row['build_directory'])
    for key in ['physical_validations_added','recorder_edges_added','symbolic_validations_added','secure_template_validations_added']:
        require(manifest[key]==0,'Simulation promoted to physical/generator evidence')
    scopes={}
    for subject in manifest['subjects']:
        pin(ROOT/subject['elf'],subject['elf_sha256'])
        for phase in ['init','read']:
            path=BASE/'binary_scopes'/('%s_%s.json'%(subject['subject'],phase));pin(path)
            scope=json.loads(path.read_text());require(scope['elf_sha256']==subject['elf_sha256'],'Different ELF denominator')
            require(not scope['contract_exclusions'],'Unexpected exclusions')
            scopes[(subject['subject'],phase)]=scope
    annotation_path=BASE/'material_audit/read_branch_annotations.json';pin(annotation_path)
    annotations={(x['subject'],int(x['site'],16)):x for x in json.loads(annotation_path.read_text())}
    coverage={key:Counter() for key in scopes};witnesses={};rows=[];edge_rows=[];case_edges=[]
    for record in manifest['cases']:
        name=record['subject'];case=record['case'];label=case['label'];models=[];per_case={}
        transcripts=[]
        for mode in ['model','playback']:
            path=campaign/record[mode];pin(path,record[mode+'_result_sha256']);result=json.loads(path.read_text())
            require(result['case']==case and result['subject']==name,'Mislabeled case')
            require(result['elf_sha256']==scopes[(name,'read')]['elf_sha256'],'Mislabeled binary')
            require(result['physical_validations_added']==0,'Invalid evidence class')
            event_path=path.parent/'mmio.json.gz';pin(event_path,result['mmio_trace_sha256'])
            events=json.loads(gzip.open(str(event_path),'rb').read().decode());transcripts.append(events)
            cursor=0
            for call in result['calls']:
                scope=scopes.get((name,call['phase']))
                pcs,observed=verify_trace(call,path.parent,scope);pin(path.parent/call['pc_trace'])
                for event in events[call['mmio_begin']:call['mmio_end']]:
                    index=event['instruction']-cursor-1
                    require(0<=index<len(pcs) and event['pc']==pcs[index],'MMIO event is not linked to its executed instruction')
                    require(event['phase']==call['phase'] and event['size']==4,'MMIO phase/width mismatch')
                cursor+=len(pcs)
                if scope and mode=='model':
                    key=(name,call['phase']);coverage[key].update(observed);per_case[call['phase']]=set(observed)
                    for edge,count in observed.items():
                        witnesses.setdefault((name,call['phase'],edge),label)
                        case_edges.append(dict(subject=name,case=label,phase=call['phase'],source=hex(edge[0]),destination=hex(edge[1]),executions=count))
            models.append(result)
        first,replayed=models
        def comparable(result):
            return [dict((k,c[k]) for k in ['function','phase','returned','return_value','final_pc',
                'instruction_budget','instructions','uncompressed_pc_sha256','edges','outputs','mmio_begin','mmio_end','error']) for c in result['calls']]
        require(record['strict_playback_match'] and comparable(first)==comparable(replayed) and transcripts[0]==transcripts[1],
            'Replay differs from stateful execution')
        read=next((x for x in first['calls'] if x['phase']=='read'),None)
        payload=next((x['payload_hex'] for x in read['outputs'] if x['index']==1),None) if read else None
        status=next((struct.unpack('<i',bytes.fromhex(x['payload_hex']))[0] for x in read['outputs'] if x['index']==0),None) if read else None
        actual=decode(name,payload) if payload is not None else None;expected=reference(name,case['vector'])
        differences=[field for field in expected if actual is None or actual[field]!=expected[field]]
        applicable=case['kind'] in ('normal','ready_delay','completion_delay')
        match=bool(read and read['returned'] and read['return_value']==0 and status==0 and not differences)
        row=dict(subject=name,case=label,kind=case['kind'],vector=case['vector'],instruction_ns=case['instruction_ns'],
            init_sensor_status=first['init_sensor_status'],read_called=read is not None,
            read_returned=bool(read and read['returned']),read_psa_return=None if not read or not read['returned'] else read['return_value'],
            read_sensor_status=status,published_payload_hex=payload,
            decoded_fields=json.dumps(actual,sort_keys=True),reference_fields=json.dumps(expected,sort_keys=True),
            differing_fields=','.join(differences),reference_check_applicable=applicable,reference_fields_match=match if applicable else None,
            status_polls=first['status_register_reads'],read_instructions=read['instructions'] if read else None,
            read_raw_outcomes=len(per_case.get('read',[])),strict_playback_match=True,
            result_path=str((campaign/record['model']).relative_to(ROOT)))
        rows.append(row)
    totals=[]
    for (name,phase),scope in sorted(scopes.items()):
        edges=set(tuple(int(v,16) for v in x) for x in scope['edges']);hw=set()
        for edge in sorted(edges):
            annotation=annotations.get((name,edge[0])) if phase=='read' else None
            if annotation and annotation['hardware_dependent']:hw.add(edge)
            edge_rows.append(dict(subject=name,phase=phase,elf_sha256=scope['elf_sha256'],
                source=hex(edge[0]),destination=hex(edge[1]),hardware_dependent=annotation['hardware_dependent'] if annotation else None,
                rationale=annotation['rationale'] if annotation else '',
                simulation_observed=edge in coverage[(name,phase)],executions=coverage[(name,phase)][edge],
                first_case=witnesses.get((name,phase,edge),''),evidence_class='simulation_only',
                newly_physically_validated=False,excluded=False))
        observed=set(coverage[(name,phase)])
        totals.append(dict(subject=name,phase=phase,raw_observed=len(observed),raw_total=len(edges),
            hardware_observed=len(hw&observed) if phase=='read' else None,hardware_total=len(hw) if phase=='read' else None,
            it_blocks=len(scope['it_blocks']),unresolved_transfers=len(scope['unresolved_transfers']),excluded_outcomes=0))
    frozen=ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json';pin(frozen)
    frozen_files=json.loads(frozen.read_text())['files']
    require(all(digest(ROOT/name)==value for name,value in frozen_files.items()),'Frozen implementation changed')
    normal=[r for r in rows if r['case'] in ('normal_v0','normal_v1','normal_v2')]
    summary=dict(evidence_consistent=True,simulation_campaign_complete=True,whole_e1_complete=False,
        cases=len(rows),model_executions=len(rows),transcript_playbacks=len(rows),all_strict_playbacks_match=True,
        normal_vector_cases=len(normal),normal_reference_matches=sum(bool(r['reference_fields_match']) for r in normal),
        no_read_return=sum(not r['read_returned'] for r in rows),coverage=totals,
        normal_results=[dict(subject=r['subject'],case=r['case'],match=r['reference_fields_match'],
            differing_fields=r['differing_fields'],actual=json.loads(r['decoded_fields']),expected=json.loads(r['reference_fields'])) for r in normal],
        physical_validations_added=0,recorder_edges_added=0,symbolic_validations_added=0,secure_template_validations_added=0,
        frozen_files_checked=len(frozen_files),original_technique_changed=False,
        negative_results_retained=True,denominator_exclusions_added=0,
        simulation_boundary=['Transaction calls of unchanged secure ELFs, not full TrustZone boot or TF-M IPC.',
            'printf and psa_write are host ABI shims; all sensor and transport instructions execute unchanged.',
            'Stateful selected-register models and synthetic fault scenarios; no complete silicon model or analog accuracy.',
            'Time is instruction count times a declared quantum plus idle; no calibrated wall-clock or performance claim.',
            'Read after failed init is a deliberate diagnostic, not the guarded application control flow.',
            'Transcript playback is this test harness only, not the original recorder or generated-template replay.',
            'No-return means an external Unicorn count budget was exhausted; code-hook counts include intercepted ABI entries and can slightly exceed that budget. No firmware timeout is inferred.',
            'MPU mathematical reference uses signed full-scale normalization; MMA reference uses original ABI scale of raw16/16.'],
        inputs_sha256=inputs,analyzer_sha256=digest(Path(__file__)))
    write_csv(out/'runs.csv',rows);write_json(out/'runs.json',rows)
    write_csv(out/'coverage.csv',totals);write_csv(out/'branch_outcomes.csv',edge_rows);write_csv(out/'case_edges.csv',case_edges)
    write_json(out/'summary.json',summary)
    print(json.dumps(dict(cases=len(rows),coverage=totals,normal_reference_matches=summary['normal_reference_matches'],
        normal_vector_cases=len(normal),no_read_return=summary['no_read_return'],frozen_files=len(frozen_files)),indent=2))


if __name__=='__main__':main()
