#!/usr/bin/env python3
"""Run a declared peripheral-model campaign and strict MMIO playback per case."""
import argparse
import datetime
import hashlib
import json
from pathlib import Path
import platform
import unicorn
from e1_sensor_emulator import Subject, Machine
from analyze_e1_current_scopes import BASE, verify_build, write_json
from run_tfm_probe import ROOT, digest


def cases(subject):
    result=[]
    def add(label,kind='normal',**kwargs):
        value=dict(label=label,kind=kind,vector=0,stack_fill=165,instruction_ns=1000,
            inter_call_idle_us=2100000 if subject=='dht11' else 0)
        value.update(kwargs);result.append(value)
    for vector in range(3):add('normal_v%d'%vector,vector=vector)
    if subject!='dht11':
        add('ready_after_4','ready_delay',ready_after=4)
        add('completion_after_3','completion_delay',completion_delay=3)
        for name in ['never_ready','address_nack','missing_stop','short_data',
                     'error_with_completion','wrong_identity']:
            add(name,name)
        if subject=='mpl3115a2':
            for fill in [0,255]:add('normal_stack_%02x'%fill,stack_fill=fill)
    else:
        for name in ['bad_checksum','no_response','stuck_low','stuck_high','truncated_frame','rtc_stopped']:
            add(name,name)
        add('response_after_200us','delayed_response',response_delay_us=200)
        for quantum in [500,2000]:add('normal_instruction_%dns'%quantum,instruction_ns=quantum)
    for name in ['bad_status_size','bad_data_size']:add(name,name)
    return result


def comparable(result):
    return [dict(function=c['function'],returned=c['returned'],return_value=c['return_value'],
        instructions=c['instructions'],final_pc=c['final_pc'],trace=c['uncompressed_pc_sha256'],
        outputs=c['outputs'],edges=c['edges'],error=c['error']) for c in result['calls']]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
    scripts=['tools/e1_sensor_emulator.py','tools/run_e1_sensor_simulation.py',
        'tools/trustdrive_edge_coverage.py','tools/analyze_e1_current_scopes.py']
    manifest=dict(created_utc=datetime.datetime.utcnow().isoformat()+'Z',
        evidence_class='simulation_only',physical_validations_added=0,recorder_edges_added=0,
        symbolic_validations_added=0,secure_template_validations_added=0,
        python=platform.python_version(),unicorn=unicorn.__version__,
        script_sha256={p:digest(ROOT/p) for p in scripts},
        build_index_sha256=digest(BASE/'build_index.json'),subjects=[],cases=[],complete=False)
    write_json(out/'manifest.json',manifest)
    for row in json.loads((BASE/'build_index.json').read_text()):
        directory=ROOT/row['build_directory'];verify_build(directory)
        subject=Subject(directory/'tfm_s.elf',row['subject'])
        manifest['subjects'].append(dict(subject=subject.name,elf=str(subject.path.relative_to(ROOT)),
            elf_sha256=subject.digest,psa_message_size=subject.message_size,psa_message_fields=subject.message_fields))
        for case in cases(subject.name):
            target=out/subject.name/case['label']
            machine=Machine(subject,case,target/'model');result=machine.run()
            playback=Machine(subject,case,target/'playback',replay=machine.events);replayed=playback.run()
            same=comparable(result)==comparable(replayed) and machine.events==playback.events
            record=dict(subject=subject.name,case=case,model=str((target/'model/result.json').relative_to(out)),
                playback=str((target/'playback/result.json').relative_to(out)),
                model_result_sha256=digest(target/'model/result.json'),
                playback_result_sha256=digest(target/'playback/result.json'),strict_playback_match=same)
            manifest['cases'].append(record);write_json(out/'manifest.json',manifest)
            read=next((x for x in result['calls'] if x['phase']=='read'),None)
            print(subject.name,case['label'],'init_status',result['init_sensor_status'],
                'read_return',None if read is None or not read['returned'] else read['return_value'],
                'playback',same,flush=True)
            if not same:raise ValueError('Playback mismatch')
    if any(digest(ROOT/p)!=value for p,value in manifest['script_sha256'].items()):
        raise ValueError('Campaign scripts changed while running')
    manifest.update(complete=True,finished_utc=datetime.datetime.utcnow().isoformat()+'Z',
        modeled_runs=len(manifest['cases']),playback_runs=len(manifest['cases']))
    write_json(out/'manifest.json',manifest)
    print(json.dumps(dict(output=str(out),cases=len(manifest['cases']),complete=True)),flush=True)


if __name__=='__main__':main()
