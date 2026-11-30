#!/usr/bin/env python3
"""DHT11 timing models for frozen source and service ELFs.

The CPU can pause while polling a long RTC delay. Time, RTC compare events and
the sensor waveform advance together; firmware PCs, flags and return values
are never forced. A pause only occurs before a sensor frame, during the host
start pulse. Evidence is modeled execution, with strict transcript playback.
"""
import argparse
import gc
import json
import struct
from pathlib import Path

import e1_sensor_emulator as E
import extend_e1_coverage_20261019 as X

ROOT = Path(__file__).resolve().parents[1]

class Model(X.Model):
    def __init__(self, *args):
        super().__init__(*args)
        self.cpu_pauses = []

    def access(self, address, write, value):
        if (not write and address == E.RTC + 0x140 and self.rtc_running
                and not self.dht_wave and self.case.get('pause_in_start_delay', True)):
            distance = (self.regs.get(E.RTC + 0x540, 0) - self.count()) & 0xffffff
            # Pause only for an already programmed long compare interval.
            # Short waveform polling intervals are executed instruction by instruction.
            if 100 < distance < 100000:
                pause = ((distance + 1) * 1000000000 *
                         (self.regs.get(E.RTC + 0x508, 0) + 1) + 32767) // 32768
                before = self.now()
                self.idle_ns += pause
                self.cpu_pauses.append(dict(phase=self.phase, before_ns=before,
                    duration_ns=pause, compare=self.regs.get(E.RTC + 0x540, 0),
                    purpose='modeled CPU pause during long RTC start-signal delay'))
        return super().access(address, write, value)

class Machine(X.Machine):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.model = Model(self, self.case)

    def call(self, name, args=(), budget=60000):
        return super().call(name, args, budget=max(budget, 1500000))

def source():
    index=json.loads((ROOT/'revision_artifacts/e1_current_20261017/build_index.json').read_text())
    elf=ROOT/next(r['build_directory'] for r in index if r['subject']=='dht11')/'tfm_s.elf'
    return E.Subject(elf, 'dht11')

def explore(out):
    subject=source();rows=[];union=set()
    cases=[dict(label='stuck_high_ns%d'%ns, kind='stuck_high',instruction_ns=ns)
           for ns in (100, 150, 200)]
    cases += [dict(label='negative_ns100_offset%d'%off,kind='normal',
                   wire_payload=[55,0,12,128], instruction_ns=100,
                   inter_call_idle_us=2100000+off) for off in range(0,1000,50)]
    for case in cases:
        case['stack_fill']=165
        try:
            m=Machine(subject,case,out/case['label']);r=m.run();call=r['calls'][-1]
            edges={(e['source'],e['destination']) for e in call['edges']};union|=edges
            data=next((x for x in call['outputs'] if x['index']==1),None)
            row=dict(case=case,returned=call['returned'],edges=sorted(edges),
                events=len(m.events),pauses=m.model.cpu_pauses,
                outputs=list(struct.unpack('<hh',bytes.fromhex(data['payload_hex']))) if data else None)
            print(case['label'],'returned',call['returned'],'edges',len(edges),
                'wait',('0x3412','0x33ee') in edges,
                'negative',('0x353a','0x353c') in edges,
                'events',len(m.events),'output',row['outputs'],flush=True)
        except Exception as e:
            row=dict(case=case,error=repr(e));print(case['label'],repr(e),flush=True)
        rows.append(row);X.save(out/'progress.json',dict(cases=rows,edges=sorted(union)))
        del m;gc.collect()

def formal(out):
    subject=source();rows=[]
    cases=[dict(label='stuck_high_ns100',kind='stuck_high',instruction_ns=100),
           dict(label='negative_ns100_offset350',kind='normal',
                wire_payload=[55,0,12,128],instruction_ns=100,inter_call_idle_us=2100350)]
    for case in cases:
        case['stack_fill']=165
        dest=out/case['label']
        m=Machine(subject,dict(case),dest/'model');result=m.run()
        playback=Machine(subject,dict(case),dest/'playback',replay=m.events);repeated=playback.run()
        repeat=Machine(subject,dict(case),dest/'model_repeat');again=repeat.run()
        assert X.comparable(result)==X.comparable(repeated)==X.comparable(again)
        assert m.events==playback.events==repeat.events
        call=result['calls'][-1];assert call['returned']
        edges={(e['source'],e['destination']) for e in call['edges']}
        target=('0x3412','0x33ee') if case['kind']=='stuck_high' else ('0x353a','0x353c')
        assert target in edges
        data=next(x for x in call['outputs'] if x['index']==1)
        actual=list(struct.unpack('<hh',bytes.fromhex(data['payload_hex'])))
        expected=[result['expected_fields']['humidity'],result['expected_fields']['temperature']]
        rows.append(dict(case=case,source_elf_sha256=subject.digest,
            model=str((dest/'model/result.json').relative_to(out)),
            model_sha256=X.sha(dest/'model/result.json'),
            strict_playback_match=True,independent_repeat_match=True,
            cpu_pauses=m.model.cpu_pauses,target_edge=target,
            payload_oracle_actual=actual,payload_oracle_expected=expected,
            payload_oracle_match=(actual==expected if case['kind']=='normal' else False),
            interpretation='Observed control flow only. Preserves the disclosed RTC quantization and disabled checksum/response checks; does not claim a correct DHT reading.'))
        print(case['label'],'model/playback/repeat match; payload',actual,'expected',expected,flush=True)
        del m,playback,repeat;gc.collect()
    programs=out/'programs';programs.mkdir()
    generation=dict(cases=[X.make_program(out/r['model'],programs) for r in rows],
        evidence_class='model_MMIO_test_fixture',original_recorder_lineage=False)
    X.save(programs/'generation.json',generation)
    scopes=json.loads((ROOT/'revision_artifacts/e1_bridge_completion_20261017/new_sensor_scopes.json').read_text())
    scope=next(s for s in scopes if s['subject']=='dht11')
    X.bridge_run(scope,generation,programs,out/'bridge_dht11',0)
    X.bridge_run(scope,generation,programs,out/'bridge_dht11_repeat',0)
    X.save(out/'manifest.json',dict(complete=True,cases=rows,
        evidence_class='model_only',physical_validations_added=0,
        script_sha256=X.sha(Path(__file__).resolve()),
        dependencies={str(p.relative_to(ROOT)):X.sha(p) for p in
          [ROOT/'tools/e1_sensor_emulator.py',ROOT/'tools/extend_e1_coverage_20261019.py',
           ROOT/'tools/run_e1_sensor_service_coverage.py']},
        limitations=['No new board executions.','CPU stalls and GPIO/RTC time are modeled.',
          'Coverage observations are not successful payload validation.',
          'Bridge is separately executed; no source-ELF address transplantation.']))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',type=Path,required=True)
    p.add_argument('--formal',action='store_true')
    args=p.parse_args();args.out=args.out.resolve();args.out.mkdir(parents=True,exist_ok=False)
    (formal if args.formal else explore)(args.out)
