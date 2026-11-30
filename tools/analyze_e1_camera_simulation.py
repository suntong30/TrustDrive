#!/usr/bin/env python3
"""Independently recount OV2640 PC edges, transcript identity and register oracles."""
import argparse
from collections import Counter, defaultdict
import csv
import gzip
import hashlib
import json
from pathlib import Path
import struct
from e1_camera_emulator import CameraSubject, RGB565, sha
from trustdrive_edge_coverage import make_scope, base, target, CONDITIONS
from analyze_e1_current_scopes import SourceLines
from run_e1_camera_simulation import BASE, comparable

ROOTS=['ov2640_init_0','ov2640_set_fmt','ov2640_set_ctrl','ov2640_get_fmt',
       'ov2640_get_caps','ov2640_stream_start','ov2640_stream_stop',
       'e1_camera_configure','e1_camera_enqueue_probe']
HARDWARE_LINES={494:'I2C write return status',517:'I2C read return status',
    538:'register-table write return status',852:'PID/VER register values',
    1004:'identity-check return status',1019:'default-format I2C return status'}

def dump(path,value):path.write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')
def table(path,rows):
    with path.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def analyze(formal,out):
    out.mkdir(parents=True,exist_ok=True)
    manifest=json.loads((formal/'manifest.json').read_text());inputs={str(formal/'manifest.json'):sha(formal/'manifest.json')}
    for path,digest in manifest['tools'].items():
        if sha(path)!=digest:raise ValueError('Execution tool changed: '+path)
        inputs[path]=digest
    subjects={p:CameraSubject(v['path'],p) for p,v in manifest['subjects'].items()}
    scopes={};edge_rows=[];coverage=[];runs=[];references=[];findings=[];call_counts=Counter();observed=defaultdict(Counter)
    for p,s in subjects.items():
        if s.digest!=manifest['subjects'][p]['sha256']:raise ValueError('ELF changed')
        inputs[str(s.path)]=s.digest
        spec=dict(functions=ROOTS,excluded_functions={name:'Explicit API model boundary; underlying MCU/RTOS is not executed'
            for name in [s.bus_transfer,s.bus_configure,'z_impl_k_sleep']},indirect_targets={})
        selected,edges,unresolved=make_scope(s.fw,spec);lines=SourceLines(s.path)
        annotations={pc:lines.at(pc) for pc in selected}
        # ldr pc jump-table dispatch is retained even when old Capstone omits CS_GRP_JUMP.
        unresolved.update(pc for pc in selected if base(s.fw.instructions[pc])=='ldr'
                          and s.fw.instructions[pc].op_str.startswith('pc,')
                          and not s.fw.instructions[pc].op_str.startswith('pc, [sp]'))
        scopes[p]=(selected,edges,annotations)
        dump(out/('scope_'+p+'.json'),dict(spec=spec,elf_sha256=s.digest,sites=len(edges)//2,outcomes=len(edges),
            included_functions=[v for a,v in sorted(s.fw.functions.items()) if a in {s.fw.owner(pc) for pc in selected}],
            unresolved=[dict(pc=hex(pc),instruction=s.fw.instructions[pc].mnemonic+' '+s.fw.instructions[pc].op_str)
                        for pc in sorted(unresolved)],
            it_blocks=[hex(pc) for pc in sorted(selected) if s.fw.instructions[pc].mnemonic.startswith('it')],
            contract_exclusions=[],projection='Driver/API scope with declared bus and scheduler boundaries; not whole MCU coverage'))
    for record in manifest['runs']:
        p=record['platform'];s=subjects[p];directory=Path(record['path']);pair=[];streams=[]
        for mode in ['model','playback']:
            path=directory/mode/'result.json'
            if sha(path)!=record[mode+'_result_sha256']:raise ValueError('Result changed: '+str(path))
            inputs[str(path)]=sha(path);d=json.loads(path.read_text());pair.append(d)
            api=directory/mode/'api_trace.json.gz'
            if sha(api)!=d['api_trace_sha256']:raise ValueError('API trace changed')
            inputs[str(api)]=sha(api)
            with gzip.open(str(api),'rb') as f:events=json.load(f)
            streams.append(events)
            event_end=0;instruction_start=0
            for c in d['calls']:
                path=directory/mode/c['pc_trace'];inputs[str(path)]=sha(path)
                if inputs[str(path)]!=c['pc_trace_sha256']:raise ValueError('PC file changed')
                raw=gzip.open(str(path),'rb').read()
                if hashlib.sha256(raw).hexdigest()!=c['uncompressed_pc_sha256']:raise ValueError('PC content hash')
                if len(raw)%4:raise ValueError('Truncated PC word')
                pcs=struct.unpack('<%dI'%(len(raw)//4),raw)
                if len(pcs)!=c['instructions'] or pcs[0]!=s.fw.resolve(c['function']):raise ValueError('Invalid entry/count')
                if not c['returned'] or c['error'] is not None:raise ValueError('Incomplete call')
                recounted=Counter((a,b) for a,b in zip(pcs,pcs[1:]) if a in s.branch_sites)
                supplied=Counter({(int(x['source'],16),int(x['destination'],16)):x['count'] for x in c['edges']})
                if recounted!=supplied:raise ValueError('Edge recount mismatch')
                for (a,b) in recounted:
                    ins=s.fw.instructions[a]
                    if b not in (a+ins.size,target(ins)):raise ValueError('Impossible conditional edge')
                if c['events_begin']!=event_end:raise ValueError('Disjoint API records')
                event_end=c['events_end']
                if any(e['request']['phase']!=c['phase'] for e in events[c['events_begin']:event_end]):
                    raise ValueError('Phase lineage mismatch')
                for event in events[c['events_begin']:event_end]:
                    req=event['request'];index=req['instruction']-instruction_start-1
                    if not 0<=index<len(pcs) or pcs[index]!=req['pc']:
                        raise ValueError('API-to-instruction lineage mismatch')
                instruction_start+=len(pcs)
                if mode=='model':
                    observed[p].update(recounted);call_counts[c['function']]+=1
                    family='configure' if c['function'] in ['e1_camera_configure','ov2640_set_fmt'] else (
                           'enqueue' if c['function']=='e1_camera_enqueue_probe' else 'other')
                    observed[p+'_'+family].update(recounted)
                    st=c['sccb_state']
                    runs.append(dict(platform=p,case=d['case']['label'],group=d['case']['group'],phase=c['phase'],
                        function=c['function'],return_value=c['return_value'],instructions=c['instructions'],
                        api_events=c['events_end']-c['events_begin'],cached_format=json.dumps(c['cached_format']),
                        output_width=st['output_width'],output_height=st['output_height'],image_mode=st['image_mode'],
                        total_transfer_failures=st['failures']))
            if event_end!=len(events):raise ValueError('Unaccounted API events')
        if streams[0]!=streams[1] or [comparable(c) for c in pair[0]['calls']]!=[comparable(c) for c in pair[1]['calls']]:
            raise ValueError('Strict playback mismatch')
        d=pair[0];case=d['case'];calls=d['calls'];group=case['group'];name=case['label']
        if group=='advertised_format':
            c=calls[1];st=c['sccb_state'];fmt=case['expected_format']
            match=(c['return_value']==0 and c['cached_format']==fmt and calls[2]['get_format']==fmt and
                [st['output_width'],st['output_height']]==fmt[1:3] and st['image_mode']==(8 if fmt[0]==RGB565 else 16))
            references.append(dict(platform=p,case=name,oracle='requested dimensions and mode vs final SCCB registers',
                expected=fmt,matched=match))
        tags=[]
        if group=='unsupported_format' and calls[1]['return_value']==-134 and calls[2]['return_value']==0:
            tags.append('rejected_format_cached_and_repeat_reports_success_without_bus_io')
            if calls[2]['events_end']!=calls[2]['events_begin']:raise ValueError('Unexpected repeat bus activity')
        if name=='format_all' and calls[1]['return_value']==-1 and calls[2]['return_value']==0:
            tags.append('failed_format_cached_and_retry_skips_hardware_reconfiguration')
        if name in ['init_configure_error','init_default_table_nack','format_resolution_table'] and calls[-1]['return_value']==0:
            tags.append('lower_layer_configuration_error_not_propagated')
        if group=='control_read_fault' and calls[1]['return_value']==0:
            tags.append('exhausted_read_retries_not_propagated_by_control')
        if group=='control' and case['value']==-3 and case['control'] in ['brightness','contrast','saturation'] and calls[1]['return_value']==0:
            tags.append('minus_three_selects_register_address_row_as_data')
        if name in ['init_wrong_pid','init_wrong_version','init_persistent_nack','init_read_nack']:
            if calls[0]['return_value']==237:tags.append('negative_enodev_converted_to_uint8_237')
        if name=='wide_dimension_truncation' and calls[1]['return_value']==0:
            tags.append('uint16_dimensions_differ_from_uint32_cached_format')
        if group=='capture_interface':
            if [x['return_value'] for x in calls[1:]]!=[0,-88,0]:raise ValueError('Unexpected capture API behavior')
            tags.append('stream_stubs_succeed_but_frame_enqueue_is_unsupported')
        for tag in tags:findings.append(dict(platform=p,case=name,finding=tag,result=str(directory/'model/result.json')))
    for p,s in subjects.items():
        selected,edges,annotations=scopes[p];hw=set()
        for a,b in sorted(edges):
            src,line=annotations[a];reason=HARDWARE_LINES.get(line) if src.endswith('/ov2640.c') else None
            if reason:hw.add((a,b))
            edge_rows.append(dict(platform=p,source=hex(a),destination=hex(b),function='/'.join(s.fw.functions[s.fw.owner(a)]['names']),
                source_file=src,source_line=line,hardware_predicate=bool(reason),hardware_reason=reason or '',
                simulated_count=observed[p][(a,b)],hardware_validated_added=0,symbolic_explored_added=0,
                evidence='simulated_only' if observed[p][(a,b)] else 'unobserved'))
        coverage.append(dict(platform=p,scope='all_camera_APIs_bus_scheduler_boundary',raw_sites=len(edges)//2,
            raw_outcomes=len(edges),simulated_outcomes=len(edges&set(observed[p])),hardware_predicate_outcomes=len(hw),
            simulated_hardware_predicate_outcomes=len(hw&set(observed[p])),physical_validated_added=0))
        for family,filename in [('configure','ov2640_configure'),('enqueue','ov2640_enqueue_api')]:
            path=Path('revision_artifacts/e1_current_20261017/binary_scopes')/('native_'+p+'_'+filename+'.json')
            old=json.loads(path.read_text());inputs[str(path)]=sha(path)
            full={(int(a,16),int(b,16)) for a,b in old['edges']}
            coverage.append(dict(platform=p,scope='preserved_full_'+filename,raw_sites=old['sites'],raw_outcomes=len(full),
                simulated_outcomes=len(full&set(observed[p+'_'+family])),hardware_predicate_outcomes=None,
                simulated_hardware_predicate_outcomes=None,physical_validated_added=0))
    table(out/'calls.csv',runs);table(out/'branch_outcomes.csv',edge_rows);table(out/'coverage.csv',coverage)
    dump(out/'register_oracles.json',references);dump(out/'findings.json',findings)
    inputs[__file__]=sha(__file__)
    summary=dict(model_cases=len(manifest['runs']),strict_api_playbacks=len(manifest['runs']),
        cases_per_platform=manifest['cases_per_platform'],all_playbacks_match=True,call_count=sum(call_counts.values()),
        call_functions=dict(call_counts),coverage=coverage,advertised_format_checks=len(references),
        advertised_format_register_matches=sum(x['matched'] for x in references),findings=dict(Counter(x['finding'] for x in findings)),
        evidence_class='simulation_at_sccb_api_boundary',frames_captured=0,physical_validations_added=0,
        recorder_edges_added=0,symbolic_explorations_added=0,generated_service_deployments_added=0,
        simulation_campaign_complete=True,whole_e1_complete=False,inputs=inputs,
        boundary=['Unchanged ARM camera driver and application adapters; bus configure/transfer and sleep are API shims.',
            'No RTOS boot, MCU bus-controller execution, interrupt schedule, analog sensor, DVP/DMA or pixel generation.',
            'Strict API playback demonstrates this harness determinism, not TrustDrive recorder/template faithfulness.',
            'Selected bank/register model, not a calibrated hardware model; register-oracle success is not image-quality proof.',
            'Branch metric excludes IT-predicated instructions. Raw bus/RTOS scope is preserved separately.',
            'No elapsed-time bound is inferred from instruction counts or intercepted sleeps.'])
    dump(out/'summary.json',summary)
    print(json.dumps({k:v for k,v in summary.items() if k not in ['inputs','boundary','call_functions']},indent=2))
    return summary

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--formal',type=Path,default=BASE/'formal')
    ap.add_argument('--output',type=Path,default=BASE/'analysis');args=ap.parse_args();analyze(args.formal,args.output)
