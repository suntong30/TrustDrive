#!/usr/bin/env python3
"""Audit the new capture and source-service deployments; keep evidence classes separate."""
import csv
import ctypes as C
import gzip
import hashlib
import json
from pathlib import Path
import struct
from run_e1_capture_host import ROOT,reference,digest
from run_e1_capture_board import Evidence as CaptureEvidence
from run_e1_sensor_service_board import Evidence as SensorEvidence
from trustdrive_edge_coverage import Firmware,make_scope

BASE=ROOT/'revision_artifacts'
CAP=BASE/'e1_capture_bridge_20261017'
SENSOR=BASE/'e1_sensor_service_bridge_20261017'
OUT=BASE/'e1_bridge_completion_20261017'
inputs={}
def pin(path,expected=None):
    value=digest(path)
    if expected is not None and value!=expected:raise ValueError('Changed input '+str(path))
    inputs[str(path.relative_to(ROOT))]=value
    return value
def read(path):pin(path);return json.loads(path.read_text())
def dump(name,data):(OUT/name).write_text(json.dumps(data,indent=2,sort_keys=True)+'\n')
def csvfile(name,rows):
    with (OUT/name).open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def audit_arm(directory):
    r=read(directory/'results.json');elf=Path(r['elf']);pin(elf,r['elf_sha256'])
    fw=Firmware(elf);lo,hi=r['scope']['range']
    _,allowed,_=make_scope(fw,dict(ranges=[[lo,hi]]));allowed={e for e in allowed if lo<=e[0]<hi}
    endings={i.address+i.size:i.address for i in fw.instructions.values()}
    union=set()
    for case in r['cases']:
        path=directory/case['trace'];pin(path,case['trace_sha256']);previous=None;edges=set();blocks=0
        with gzip.open(str(path),'rb') as f:
            while True:
                data=f.read(65536)
                if not data:break
                if len(data)%8:raise ValueError('Partial block record')
                for pc,size in struct.iter_unpack('<II',data):
                    if (previous,pc) in allowed:edges.add((previous,pc))
                    previous=endings.get(pc+size);blocks+=1
        assert edges=={tuple(e) for e in case['edges']} and blocks==case['executed_blocks']
        union.update(edges)
        if not case['actual']['status']:
            path=directory/(case['name']+'.rgb565');pin(path)
            assert path.read_bytes()==reference((48,64)[case['request']['profile']],case['request']['seed'])
    assert len(union)==r['scope']['observed'] and len(allowed)==r['scope']['raw_outcomes']
    assert r['passed']==42
    return r

def main():
    OUT.mkdir(exist_ok=True)
    host=read(CAP/'host_v1/results.json');pin(CAP/'host_v1/capture.so',host['binary_sha256']);assert host['passed']==54
    pin(CAP/'scripts/run_e1_capture_host.py',host['runner_sha256'])
    for case in host['cases']:
        if case.get('frame_sha256'):pin(CAP/'host_v1'/(case['name']+'.rgb565'),case['frame_sha256'])
    deadline=read(CAP/'host_real_deadline.json');assert len(deadline['rows'])==3
    for row in deadline['rows']:assert row['status']==-110 and row['reported_elapsed_us']>=row['deadline_us']
    arm_nrf=audit_arm(CAP/'nrf_arm_v1');print('nRF ARM traces audited',flush=True)
    pin(CAP/'scripts/run_e1_capture_arm_v1.py',arm_nrf['runner_sha256'])
    arm_lpc=audit_arm(CAP/'lpc_arm_v2');print('LPC ARM traces audited',flush=True)
    pin(CAP/'scripts/run_e1_capture_arm.py',arm_lpc['runner_sha256'])
    camera=read(CAP/'board_v1/manifest.json')
    assert len(camera['rows'])==246 and camera['restored'] and not camera.get('error')
    pin(CAP/'board_v1/original_flash.bin',camera['original_flash_sha256']);pin(CAP/'board_v1/restore.log')
    assert 'Verify successful.' in (CAP/'board_v1/restore.log').read_text()
    pin(ROOT/'tools/run_e1_capture_board.py',camera['runner_sha256'])
    for row in camera['rows']:
        path=CAP/'board_v1'/row['evidence'];pin(path,row['evidence_sha256'])
        e=CaptureEvidence.from_buffer_copy(path.read_bytes())
        assert row['passed'] and not e.transport_status and e.reply.capture.status==row['expected_status']
        assert e.reply.guards_ok and e.output_length==e.reply.capture.length
        if not e.reply.capture.status:
            expected=reference((48,64)[row['request']['profile']],row['request']['seed'])
            assert bytes(e.output[:len(expected)])==expected
        else:assert not e.output_length and bytes(e.output)==b'\xa5'*8192
    sensor=read(SENSOR/'board_all_v2/manifest.json')
    assert len(sensor['rows'])==78 and sensor['restored'] and not sensor.get('error')
    pin(SENSOR/'board_all_v2/original_flash.bin',sensor['original_flash_sha256'])
    pin(SENSOR/'board_all_v2/restore.log');assert 'Verify successful.' in (SENSOR/'board_all_v2/restore.log').read_text()
    pin(ROOT/'tools/run_e1_sensor_service_board.py',sensor['runner_sha256'])
    generation=read(SENSOR/'programs_v1/generation.json');assert len(generation['cases'])==68
    for row in generation['cases']:
        pin(SENSOR/'programs_v1'/row['program'],row['program_sha256']);pin(ROOT/row['source'],row['source_sha256'])
        pin((ROOT/row['source']).parent/'mmio.json.gz',row['transcript_sha256'])
    for row in sensor['rows']:
        path=SENSOR/'board_all_v2'/row['evidence'];pin(path,row['evidence_sha256'])
        e=SensorEvidence.from_buffer_copy(path.read_bytes())
        assert not e.transport_status and row['protocol_and_return_shape_match']
        assert e.reply.harness_status==row['reply']['harness_status']
        assert list(e.reply.data)==row['reply']['data']
        program=bytearray((SENSOR/'programs_v1'/row['program']).read_bytes())
        if row['mutation']:struct.pack_into('<I',program,24,struct.unpack_from('<I',program,24)[0]^4)
        assert hashlib.sha256(program).hexdigest()==row['actual_program_sha256']
    builds=[ROOT/camera['build']]+[ROOT/v['directory'] for v in sensor['builds'].values()]
    builds.append(Path(arm_lpc['elf']).parent)
    for build in builds:
        record=read(build/'build.json');assert record['build_status']=='passed'
        for name,v in record['binaries'].items():pin(build/name,v['sha256'])
        for name,v in record['sources'].items():pin(build/'sources'/name,v)
    sources=read(ROOT/'revision_experiments/e1_sensor_service_bridge/subject_sources.json')
    for subject,paths in sources.items():
        for relative,value in paths.items():
            pin(ROOT/'revision_experiments/e1_sensor_service_bridge/subjects'/subject/relative,value)
            pin(ROOT/'revision_experiments/e1_current_corpus'/subject/'subject'/relative,value)
    frozen=read(BASE/'unchanged_technique_20261016/subject_manifest.json')
    for path,value in frozen['files'].items():pin(ROOT/path,value)
    assert len(frozen['files'])==978
    # New ELF scopes are computed afresh; no old-ELF numerator is transferred.
    scopes=[]
    for name,b in sensor['builds'].items():
        elf=ROOT/b['directory']/'tfm_s.elf';fw=Firmware(elf)
        exclude={}
        prefixes=['replayer_read32','replayer_write32','record_write','e1_sensor_printf',
                  'e1_sensor_puts','memcpy','memset','memmove','__aeabi_memcpy','__aeabi_memclr']
        for function in fw.functions.values():
            for fn in function['names']:
                if any(fn==prefix or fn.startswith(prefix+'.') for prefix in prefixes):
                    exclude[fn]='Fixture/PSA-output interception or C library outside sensor/transport projection.'
        selected,edges,unresolved=make_scope(fw,dict(functions=['tfm_sensor_read'],excluded_functions=exclude))
        scopes.append(dict(subject=name,elf=str(elf.relative_to(ROOT)),elf_sha256=digest(elf),
            entry='tfm_sensor_read',raw_outcomes=len(edges),edges=[list(x) for x in sorted(edges)],
            unresolved_calls=sorted(unresolved),it_predicated_instructions=sorted(fw.predicated&selected),
            exclusions=exclude,observed_branch_outcomes=None,
            note='Real CPU service calls measured, no branch trace collected on these new ELFs; old model counts remain separate.'))
    dump('new_sensor_scopes.json',scopes)
    rows=[]
    for name in sources:
        cases=[r for r in sensor['rows'] if r['subject']==name]
        normal=[r for r in cases if r['case']['label'] in ('normal_v0','normal_v1','normal_v2')]
        rows.append(dict(subject=name,service_calls=len(cases),protocol_matches=sum(r['protocol_and_return_shape_match'] for r in cases),
            nominal_vectors=len(normal),nominal_all_fields_correct=sum(r.get('functional_oracle_match',False) for r in normal),
            harness_budget_exhaustions=sum(r['reply']['harness_status']==-110 for r in cases),
            unexpected_access_rejections=sum(r['reply']['harness_status']==-74 for r in cases),
            output_differences_from_old_model=sum(r.get('defined_output_matches_prior_model')==False for r in cases),
            max_service_us=max(r['elapsed_us'] for r in cases),physical_sensor_samples=0))
    csvfile('sensor_deployment.csv',rows);dump('sensor_deployment.json',rows)
    capture_rows=[dict(platform=name,elf=r['elf'],elf_sha256=r['elf_sha256'],
        algorithm='e1_capture',raw_outcomes=r['scope']['raw_outcomes'],modeled_outcomes=r['scope']['observed'],
        ARM_cases=r['passed'],physical_camera_frames=0) for name,r in [('nRF5340',arm_nrf),('LPC55S69',arm_lpc)]]
    csvfile('capture_coverage.csv',capture_rows)
    states=read(BASE/'e1_integrated_20261017/state_oracle_runtime.json')
    for row in states:
        row['new_service_evidence']='Existing evidence retained.'
        if row['subject'].lower() in sources:
            name=row['subject'].lower();info=next(r for r in rows if r['subject']==name)
            row['new_service_evidence']='%d actual TF-M calls with model MMIO transcript; %d/3 nominal vectors fully correct. Fixture exhaustion and unexpected access are harness outcomes, not repaired original driver errors.'%(info['service_calls'],info['nominal_all_fields_correct'])
        if row['subject'].startswith('OV2640'):
            row['new_service_evidence']='New manual DVP adapter: 160x120 RGB565 input -> center 48/64 ROI, 246 TF-M calls with software DVP, 84 ARM cases, explicit lengths/deadlines/error clearing. No real camera or original synthesis claim.'
    dump('state_oracle_runtime.json',states);csvfile('state_oracle_runtime.csv',states)
    manual=[]
    for directory in ['e1_capture_bridge','e1_sensor_service_bridge']:
        for p in (ROOT/'revision_experiments'/directory).rglob('*'):
            if p.is_file() and 'subjects' not in p.parts and p.suffix in ('.c','.h','.json','.yaml','.in','.txt','.conf'):
                manual.append(dict(path=str(p.relative_to(ROOT)),sha256=pin(p),lines=len(p.read_text().splitlines())))
    dump('manual_engineering.json',dict(description='Explicit new engineering, not generated by the original system.',files=manual))
    summary=dict(software_and_available_board_campaign_complete=True,whole_original_E1_claim_verified=False,
        submission_version_matching_required=False,physical_peripheral_validations_added=0,
        original_recorder_or_symbolic_validations_added=0,original_generated_service_lineage_added=0,
        camera=dict(host_checks=54,real_host_deadline_checks=3,arm_cases=84,tfm_calls=246,
            repeats=3,physical_camera_frames=0,output='48x48/64x64 center ROI from modeled 160x120 RGB565',
            coverage=capture_rows,max_fixture_service_us=max(r['elapsed_us'] for r in camera['rows'])),
        sensors=dict(generated_fixture_programs=68,tfm_calls=78,subjects=5,nominal_vectors=15,
            nominal_all_fields_correct=sum(r['nominal_all_fields_correct'] for r in rows),
            all_protocol_and_return_shapes_match=True,details=rows),
        frozen_files_unchanged=978,all_formal_flash_restorations_verified=True,
        gaps_resolved=['Missing executable bounded camera capture logic and pixel oracle under an explicit model',
            'No actual TF-M IPC/CPU deployment measurement for the five remaining source services under simulation input',
            'Missing generated test inputs, pinned builds, numerical failures and reproducible runtime materials'],
        remaining_for_original_full_claim=['Connect/calibrate actual OV2640 signals and validate the physical capture backend, timing and sensor configuration.',
            'Original recorder-to-synthesized-driver lineage is not provided by contract header or fixture program generation.',
            'Normal physical samples/model calibration for the absent sensors; LPC physical evidence for claims assigned to that platform.',
            'GPIO digital behavior is measured; no motor mechanics/feedback evidence is claimed.'],
        failed_or_partial_trials_retained=['e1_capture_bridge_20261017/lpc_arm_v1 (host wall budget)',
            'extensions/20261017T141328Z_e1_sensor_bridge_mpu9250 (link failure)',
            'e1_sensor_service_bridge_20261017/board_first_v1 (stopped at undefined short-DMA payload mismatch)'],
        requirements=[dict(id='E1-'+i,status=s) for i,s in [
            ('A','New capture denominator supplied; all earlier scopes retained; new deployment ELF scopes separately enumerated.'),
            ('B','Model, CPU deployment, hardware-peripheral, recorder and symbolic counts remain separate.'),
            ('C','Independent pixel and sensor output oracles; actual IPC evidence; physical calibration not inferred.'),
            ('D','Normal, delay, missing/short/long frame, exhausted clock/poll budget and unexpected-access cases measured.'),
            ('E','324 actual CPU/TF-M test-service calls; original synthesis lineage remains unavailable.'),
            ('F','Faithfulness limited to explicit models, source-service fixture paths and existing validated physical paths.')]],
        inputs=inputs,analyzer_sha256=digest(Path(__file__)))
    dump('summary.json',summary)
    print(json.dumps({k:v for k,v in summary.items() if k not in ('inputs','camera','sensors','requirements')}),flush=True)

if __name__=='__main__':main()
