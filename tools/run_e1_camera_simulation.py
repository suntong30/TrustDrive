#!/usr/bin/env python3
"""Declared OV2640 API-boundary experiments; unchanged ARM drivers on two ELFs."""
import argparse
import gzip
import json
from pathlib import Path
from e1_camera_emulator import CameraSubject, CameraMachine, RGB565, JPEG, sha

BASE=Path('revision_artifacts/e1_camera_20261017')
RESOLUTIONS=[(160,120),(176,144),(240,160),(240,240),(320,240),(352,288),
             (640,480),(800,600),(1024,768),(1280,1024),(1600,1200)]
CONTROLS={'hflip':0,'vflip':1,'exposure':0x10000,'gain':0x10001,
          'brightness':0x10003,'saturation':0x10004,'white_balance':0x10005,
          'contrast':0x10006,'test_pattern':0x10007,'quality':0x10008}

def step(op,**kw):return dict(operation=op,**kw)
def format_step(pixel,w,h,**kw):return step('format',format=[pixel,w,h,2*w],**kw)

def cases():
    out=[]
    def add(label,steps,group,**kw):out.append(dict(label=label,steps=steps,group=group,**kw))
    add('init_normal',[step('init'),step('caps'),step('get_format')],'initialization')
    for label,kw in [('wrong_pid',dict(pid=0)),('wrong_version',dict(version=0)),
                     ('bus_not_ready',dict(bus_not_ready=True)),('configure_error',dict(configure_error=True)),
                     ('retry_twice',dict(fault='first_two')),('persistent_nack',dict(fault='all')),
                     ('read_nack',dict(fault='read_only')),('default_table_nack',dict(fault='default_table')),
                     ('late_nack',dict(fault='after_12'))]:
        add('init_'+label,[step('init')],'initialization',**kw)
    for pixel,pname in [(RGB565,'rgb565'),(JPEG,'jpeg')]:
        for w,h in RESOLUTIONS:
            if pixel==JPEG and w==240 and h==240:continue
            add('format_%s_%dx%d'%(pname,w,h),[step('init'),format_step(pixel,w,h),step('get_format')],
                'advertised_format',expected_format=[pixel,w,h,2*w])
    for w,h in [(48,48),(64,64),(0,0),(320,241),(65535,65535)]:
        add('unsupported_%dx%d'%(w,h),[step('init'),step('configure',width=w,height=h,label='first'),
            step('configure',width=w,height=h,label='repeat'),step('get_format')],'unsupported_format')
    add('jpeg_240_square',[step('init'),format_step(JPEG,240,240,label='first'),
        format_step(JPEG,240,240,label='repeat')],'unsupported_format')
    add('invalid_pixel',[step('init'),format_step(0xdeadbeef,320,240,label='first'),
        format_step(0xdeadbeef,320,240,label='repeat'),step('get_format')],'invalid_pixel')
    add('wide_dimension_truncation',[step('init'),format_step(RGB565,65536+320,65536+240),
        step('get_format')],'dimension_boundary')
    for fault in ['all','first_two','resolution_table']:
        add('format_'+fault,[step('init'),format_step(RGB565,320,240,fault=fault,label='first'),
            format_step(RGB565,320,240,fault='none',label='repeat'),step('get_format')],'format_fault')
    for name,cid in sorted(CONTROLS.items()):
        values=[-4,-3,-2,-1,0,1,2,3] if name in ['brightness','saturation','contrast'] else (
            [-1,0,12,255,256] if name=='quality' else [0,1])
        for value in values:
            label='control_%s_%s'%(name,str(value).replace('-','minus'))
            add(label,[step('init'),step('control',cid=cid,value=value)],'control',control=name,value=value)
    for cid in [2,0xffff,0x10002,0x10009,0xffffffff]:
        add('unknown_control_%x'%cid,[step('init'),step('control',cid=cid,value=1)],'unknown_control')
    for name in ['hflip','vflip','exposure','gain','white_balance','test_pattern']:
        add('read_nack_'+name,[step('init'),step('control',cid=CONTROLS[name],value=1,fault='read_only')],
            'control_read_fault',control=name)
    for name in ['brightness','saturation','contrast','quality','hflip']:
        add('write_nack_'+name,[step('init'),step('control',cid=CONTROLS[name],value=1,fault='all')],
            'control_write_fault',control=name)
    add('capture_interface',[step('init'),step('stream_start'),step('enqueue'),step('stream_stop')],'capture_interface')
    add('configure_retry_twice',[step('init'),step('control',cid=0,value=1,fault='first_two')],'retry')
    # Repeated calls execute in the same CPU/model state, not fresh resets.
    add('repeated_formats_32',[step('init')]+[format_step(RGB565,320 if i%2==0 else 640,240 if i%2==0 else 480,
        label='format_%02d'%i) for i in range(32)],'repetition')
    add('repeated_controls_32',[step('init')]+[step('control',cid=0,value=i%2,label='control_%02d'%i)
        for i in range(32)],'repetition')
    assert len({x['label'] for x in out})==len(out)
    return out

def comparable(call):
    return {k:v for k,v in call.items() if k not in ['pc_trace_sha256','sccb_state']}

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,default=BASE/'formal');args=ap.parse_args()
    args.output.mkdir(parents=True)
    declared=cases();(args.output/'cases.json').write_text(json.dumps(declared,indent=2)+'\n')
    subjects={p:CameraSubject(next(Path('revision_artifacts/extensions').glob('*_e1_current_native_'+p))/'zephyr.elf',p)
              for p in ['nrf','lpc']}
    rows=[]
    for platform,subject in sorted(subjects.items()):
        for case in declared:
            root=args.output/platform/case['label']
            original=CameraMachine(subject,case,root/'model').run()
            with gzip.open(str(root/'model/api_trace.json.gz'),'rb') as f:events=json.load(f)
            replay=CameraMachine(subject,case,root/'playback',replay=events).run()
            matched=([comparable(x) for x in original['calls']]==[comparable(x) for x in replay['calls']]
                     and original['shim_counts']==replay['shim_counts'])
            if not matched:raise ValueError('Playback mismatch: '+str(root))
            if not all(x['returned'] and x['error'] is None for x in original['calls']):
                raise ValueError('Incomplete call: '+str(root))
            rows.append(dict(platform=platform,case=case['label'],group=case['group'],path=str(root),
                strict_playback_match=matched,model_result_sha256=sha(root/'model/result.json'),
                playback_result_sha256=sha(root/'playback/result.json')))
        print(platform,len(declared),'model runs and strict API playbacks complete',flush=True)
    manifest=dict(cases_per_platform=len(declared),runs=rows,subjects={k:dict(path=str(v.path),sha256=v.digest,
        abi=v.layouts) for k,v in subjects.items()},tools={x:sha(x) for x in [__file__,'tools/e1_camera_emulator.py',
        'tools/trustdrive_edge_coverage.py']},evidence_class='simulation_at_sccb_api_boundary',
        physical_validations_added=0,frames_captured=0,original_technique_changed=False)
    (args.output/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
    print(json.dumps(dict(model_runs=len(rows),playbacks=len(rows),all_match=True)),flush=True)

if __name__=='__main__':main()
