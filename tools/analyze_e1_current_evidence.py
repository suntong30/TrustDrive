#!/usr/bin/env python3
"""Independently check the current-source E1 formal campaigns and their limits."""
import argparse
import json
from pathlib import Path
import struct
from analyze_e1_current_scopes import BASE, verify_build, write_csv, write_json
from run_tfm_probe import ROOT, digest
from run_e1_current_startup import signed
from trustdrive_edge_coverage import Firmware, make_scope


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--startup',type=Path,default=BASE/'startup_20261017T121025Z')
    parser.add_argument('--native',type=Path,default=BASE/'native_20261017T121634Z')
    parser.add_argument('--output',type=Path,default=BASE/'evidence_analysis')
    args=parser.parse_args();out=args.output.resolve();out.mkdir(exist_ok=True)
    inputs={}
    def pin(path,expected=None):
        path=path.resolve();actual=digest(path)
        if expected is not None and actual!=expected:raise ValueError('Hash mismatch: '+str(path))
        inputs[str(path.relative_to(ROOT))]=actual
        return path
    def read(path,expected=None):return json.loads(pin(path,expected).read_text())
    scopes=read(BASE/'binary_scopes/summary.json')
    for path,expected in scopes['builds'].items():
        build=ROOT/path;verify_build(build);pin(build/'build.json',expected['build_sha256'])
    materials=read(BASE/'material_audit/summary.json')
    for name,expected in materials['outputs'].items():pin(BASE/'material_audit'/name,expected)
    for manifest in (BASE/'native_source_snapshot/manifest.json',BASE/'upstream_sources/source_identity.json'):
        data=read(manifest)
        rows=data if isinstance(data,list) else data['files']
        for r in rows:pin(ROOT/r['copy'],r['sha256'])
    frozen=read(ROOT/'revision_artifacts/unchanged_technique_20261016/subject_manifest.json')
    for name,expected in frozen['files'].items():pin(ROOT/name,expected)

    def campaign(path,expected_runner):
        meta=read(path/'manifest.json')
        if meta['repeat']!=3 or len(meta['runs'])!=15 or not meta['restored'] or meta.get('error'):
            raise ValueError('Incomplete formal campaign')
        pin(path/expected_runner,meta['runner_sha256'])
        pin(path/'original_flash.bin',meta['original_flash_sha256'])
        if 'Verify successful.' not in pin(path/'restore.log').read_text():raise ValueError('Restore not verified')
        return meta

    def witness(row,fw,allowed):
        edge=tuple(int(v,0) for v in row['edge'])
        if edge not in allowed or row['before']['pc']&~1!=edge[0] or row['after']['pc']&~1!=edge[1]:
            raise ValueError('Branch witness does not match actual PCs and static edge')
        instruction=fw.instructions[edge[0]]
        if instruction.mnemonic.split('.')[0]=='bpl':
            # The selected sensor witness is a sign-test of the actual event load.
            if row['before']['xpsr']&0x80000000:raise ValueError('BPL flags disagree with loop witness')
            if row['before']['r0']&0xffffffff:raise ValueError('Completion event load was not zero')
        return edge

    start=campaign(args.startup,'run_e1_current_startup.py')
    if {(r['subject'],r['repeat']) for r in start['runs']}!={(s,n) for s in ['mpu9250','mma845x','mpl3115a2','mag3110','dht11'] for n in (1,2,3)}:
        raise ValueError('Missing/duplicated sensor cases')
    startup_rows=[];selected=[];coverage_by_scope={};firmware_cache={}
    for item in start['runs']:
        result=ROOT/item['result'];row=read(result,item['result_sha256'])
        if not row['collection_complete'] or not row['evidence_epoch_cleared'] or not row['init_entry_seen']:
            raise ValueError('Invalid sensor observation epoch')
        pin(result.parent/'client.bin',row['client_sha256']);pin(result.parent/'fault.bin',row['fault_sha256'])
        if any(row['saved_fault_words']):raise ValueError('Unexpected platform fault in nominal startup observation')
        build=ROOT/row['build'];pin(build/'tfm_s.elf',row['elf_sha256'])
        if str(build) not in firmware_cache:firmware_cache[str(build)]=Firmware(build/'tfm_s.elf')
        fw=firmware_cache[str(build)]
        scope=read(BASE/'binary_scopes'/(row['subject']+'_init.json'))
        if scope['elf_sha256']!=row['elf_sha256']:raise ValueError('Sensor scope/ELF mismatch')
        allowed={tuple(int(v,0) for v in edge) for edge in scope['edges']}
        short=dict(subject=row['subject'],repeat=row['repeat'],result_class=row['result_class'],
            init_status=row.get('init_status'),observation_seconds=row.get('observation_seconds'),
            source_result=str(result.relative_to(ROOT)),physical_read_transaction_completed=False)
        if row['subject']!='dht11':
            if row['init_returned'] or row['observation_seconds']<8:raise ValueError('No-return window is not established')
            if row['entry_state']['twim']['error'] or row['entry_state']['twim']['errorsrc']:
                raise ValueError('ANACK evidence does not start from a cleared hardware error state')
            twim=row['post_observation']['twim']
            if twim['error']!=1 or not twim['errorsrc']&2 or twim['suspended'] or twim['stopped']:
                raise ValueError('Actual ANACK/completion state mismatch')
            if row['subject']=='mpu9250':
                stimulus=row['address_stimulus']
                if (stimulus['old'],stimulus['new'],twim['address'])!=(0x68,0x69,0x69):
                    raise ValueError('MPU first-write address fixture is missing')
                origin='induced by privileged address argument 0x68 -> 0x69 before first transfer'
            else:origin='observed address NACK under original configured address/pins; no correct device established'
            edge=witness(row['selected_native_branch'],fw,allowed)
            if row['selected_native_branch']['before']['twim']['error']!=1 or not row['selected_native_branch']['before']['twim']['errorsrc']&2:
                raise ValueError('No physical ANACK at branch witness')
            scope_name=row['subject']+'_init'
            coverage_by_scope.setdefault(scope_name,set()).add(edge)
            selected.append(dict(scope=scope_name,repeat=row['repeat'],elf_sha256=row['elf_sha256'],
                source=hex(edge[0]),destination=hex(edge[1]),context='sensor initialization only',result=str(result.relative_to(ROOT))))
            short.update(physical_address=hex(twim['address']),state_origin=origin,
                         selected_native_edge=' -> '.join(hex(x) for x in edge),sensor_read_invoked=False)
        else:
            if not row['init_returned'] or row['init_status']!=-18:raise ValueError('DHT init outcome mismatch')
            if not row['bootstrap_read_entered'] or not row['bootstrap_read_returned'] or row['bootstrap_read_status']!=0:
                raise ValueError('DHT bootstrap-read result not established')
            if row['bootstrap_output_hex']!=['0000','0000']:raise ValueError('Unexpected DHT output')
            words=list(struct.unpack('<12I',pin(result.parent/'client.bin').read_bytes()[:48]))
            if words!=row['client_words'] or not row['client_ready_seen'] or not row['client_completed']:
                raise ValueError('DHT client epoch mismatch')
            if words[4]!=2 or words[5]!=0x434f4d50 or words[7]!=0 or signed(words[8])!=-18:
                raise ValueError('DHT failed-init client outcome mismatch')
            short.update(state_origin='unverified DHT input; no synthetic sensor waveform',
                bootstrap_read_status=0,bootstrap_output_hex='0000 / 0000',psa_init_status=0,
                psa_sensor_init_status=-18,psa_read_invoked=False,
                warning='Original bootstrap ignores init failure and calls read. Return 0 / zero fields are not validated temperature/humidity.')
        startup_rows.append(short)
    # Uniform CSV columns preserve explicitly unknown fields.
    columns=sorted({k for r in startup_rows for k in r})
    write_csv(out/'startup_runs.csv',[{k:r.get(k) for k in columns} for r in startup_rows])

    native=campaign(args.native,'run_e1_current_native.py')
    if {(r['case'],r['repeat']) for r in native['runs']}!={(s,n) for s in ['gpio_configure','gpio_toggle','camera_48','camera_64','camera_enqueue'] for n in (1,2,3)}:
        raise ValueError('Missing/duplicated native cases')
    build=ROOT/native['build'];fw=Firmware(build/'zephyr.elf');pin(build/'zephyr.elf',native['elf_sha256'])
    native_rows=[]
    for item in native['runs']:
        result=ROOT/item['result'];row=read(result,item['result_sha256'])
        if not row['collection_complete'] or not row['evidence_epoch_cleared']:raise ValueError('Invalid native observation epoch')
        words=list(struct.unpack('<18I',pin(result.parent/'client.bin',row['client_sha256']).read_bytes()))
        if words!=row['client_words'] or words[9]!=0x434f4d50 or signed(words[11])!=row['api_return']:
            raise ValueError('Native completion/status mismatch')
        if (words[4],words[5],words[6])!=(row['operation'],row['width'],row['height']):raise ValueError('Client request mismatch')
        expected={'gpio_configure':0,'gpio_toggle':0,'camera_48':-134,'camera_64':-134,'camera_enqueue':-88}[row['case']]
        if row['api_return']!=expected or words[10]!=0:raise ValueError('Native/camera observation differs')
        gpio=row['operation']<=1
        if gpio:
            for key in ('pad_before','pad_after'):
                pad=row[key];original=pad['original_configuration']
                if (pad['observed_configuration']!=original&~2 or pad['restored_configuration']!=original or
                    pad['original_out']!=pad['restored_out'] or pad['original_direction']!=pad['restored_direction'] or
                    pad['level']!=(pad['input_word']>>28)&1):raise ValueError('Digital input fixture invalid')
            after=row['after'];expected_level=1 if row['operation']==0 else 0
            if after['pin_cnf']!=3 or not after['direction']&(1<<28) or (after['out']>>28)&1!=expected_level or row['pad_after']['level']!=expected_level:
                raise ValueError('Digital output does not match observed drive state')
            if row['operation']==1 and row['pad_before']['level']!=1:raise ValueError('Toggle starting level missing')
        scope_name='native_nrf_'+(row['case'] if gpio else 'ov2640_enqueue_api' if row['operation']==3 else 'ov2640_configure')
        scope=read(BASE/'binary_scopes'/(scope_name+'.json'))
        if scope['elf_sha256']!=native['elf_sha256']:raise ValueError('Native scope/ELF mismatch')
        allowed={tuple(int(v,0) for v in edge) for edge in scope['edges']}
        for w in row['branch_witnesses']:
            edge=witness(w,fw,allowed);coverage_by_scope.setdefault(scope_name,set()).add(edge)
            selected.append(dict(scope=scope_name,repeat=row['repeat'],elf_sha256=native['elf_sha256'],
                source=hex(edge[0]),destination=hex(edge[1]),context=row['case']+' wrapper only',result=str(result.relative_to(ROOT))))
        native_rows.append(dict(case=row['case'],repeat=row['repeat'],status=row['api_return'],
            physical_pad_before=row['pad_before']['level'] if gpio else None,
            physical_pad_after=row['pad_after']['level'] if gpio else None,
            camera_ready=words[10],selected_wrapper_outcomes=len(row['branch_witnesses']),
            source_result=str(result.relative_to(ROOT)),successful_camera_frame=False,motor_observation=False))
    write_csv(out/'native_runs.csv',native_rows);write_csv(out/'selected_native_outcomes.csv',selected)
    summary=dict(evidence_consistent=True,submission_version_identity_required=False,
        frozen_implementation_files_checked=len(frozen['files']),frozen_implementation_unchanged=True,
        current_builds_verified=len(scopes['builds']),formal_sensor_startup_boots=len(startup_rows),
        formal_native_api_boots=len(native_rows),formal_boots_total=len(startup_rows)+len(native_rows),
        address_nack_no_init_return_within_8_seconds=12,dht_init_negative_returns=3,
        dht_bootstrap_reads_returning_zero_after_failed_init=3,dht_verified_temperature_samples=0,
        successful_gpio_calls_with_digital_pad_observation=6,camera_format_unsupported_returns=6,
        camera_enqueue_unimplemented_returns=3,successful_camera_frames=0,motor_motion_observations=0,
        lpc_physical_runs=0,new_recorder_outcomes=0,new_symbolically_validated_outcomes=0,
        selected_native_outcomes_by_scope={key:[list(map(hex,e)) for e in sorted(value)] for key,value in coverage_by_scope.items()},
        selected_native_outcome_warning='These are selected breakpoint witnesses, not full traces or per-transaction recorder coverage. Init observations are not counted as read transactions.',
        formal_campaigns=[str(args.startup.relative_to(ROOT)),str(args.native.relative_to(ROOT))],
        all_formal_campaigns_restored=True,whole_e1_complete=False,
        remaining=['Correct physical sensor operation for MPU9250, MMA845X, MPL3115A2, MAG3110 and DHT11.',
            'Actual OV2640 capture pipeline and the 48x48/64x64 capture transactions; current driver lacks enqueue/dequeue and those formats.',
            'Accessible LPC55S69 for physical validation of its rebuilt binary.',
            'Recorder/symbolic validation and deployed replay behavior for the remaining transactions, without replacing the frozen technique.',
            'Unreproduced MPU hardware states and unresolved/dynamic scope limits remain explicit.'],
        script_sha256=digest(Path(__file__)),input_sha256=inputs,
        outputs={name:digest(out/name) for name in ['startup_runs.csv','native_runs.csv','selected_native_outcomes.csv']})
    write_json(out/'summary.json',summary)
    print(json.dumps({k:v for k,v in summary.items() if k not in ['input_sha256','selected_native_outcomes_by_scope']},indent=2))

if __name__=='__main__':main()
