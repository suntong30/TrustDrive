#!/usr/bin/env python3
"""Additional stateful model tests of frozen E1 ARM binaries.

No firmware or branch/register overrides. All new observations are model
execution; replay equality is a reproducibility check, not a hardware oracle.
"""
import argparse
from collections import Counter
import datetime
import gzip
import hashlib
import json
from pathlib import Path
import struct

from unicorn import arm_const as A
import e1_sensor_emulator as E
from run_e1_sensor_service_coverage import run as bridge_run
from trustdrive_edge_coverage import make_scope

ROOT = Path(__file__).resolve().parents[1]

def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def save(p, v):
    Path(p).write_text(json.dumps(v, indent=2, sort_keys=True) + '\n')

def comparable(result):
    return [dict(function=c['function'],returned=c['returned'],return_value=c['return_value'],
        instructions=c['instructions'],final_pc=c['final_pc'],trace=c['uncompressed_pc_sha256'],
        outputs=c['outputs'],edges=c['edges'],error=c['error']) for c in result['calls']]

E.PROFILE['mpu6050'] = dict(address=0x68, identity_reg=0x75, identity=0x68,
                           status=0x3a, ready=1, data_size=14)

class Model(E.PeripheralModel):
    def init_payload(self):
        if self.name == 'mpu6050':
            p = self.profile
            self.bank[p['identity_reg']] = p['identity']
            self.bank[0x6b] = 0x40
            self.bank[p['status']] = p['ready']
            values = (4096, -8192, 12288, -340, 32767, -32768, -16)
            self.bank[0x3b:0x49] = struct.pack('>7h', *values)
            self.wire_samples = dict(raw_register_bytes=self.bank[0x3b:0x49].hex())
            # The archived code defines sys_be16_to_cpu(val) as (val).
            # Check its actual raw copy contract; do not claim endian correction.
            self.expected_fields = dict(raw_driver_bytes=self.bank[0x3b:0x49].hex())
        else:
            super().init_payload()
            if self.name == 'dht11' and 'wire_payload' in self.case:
                raw = list(self.case['wire_payload'])
                assert len(raw) == 4 and all(0 <= v <= 255 for v in raw)
                self.dht_payload = raw + [sum(raw) & 255]
                sign = -1 if raw[3] & 128 else 1
                self.expected_fields = dict(humidity=raw[0]*10+raw[1],
                    temperature=sign*(raw[2]*10+(raw[3]&127)))

    def transfer(self, receive):
        original = self.case['kind']
        if original == 'short_once':
            self.case['kind'] = ('short_data' if self.payload_reads == 0 else 'normal')
        try:
            super().transfer(receive)
        finally:
            self.case['kind'] = original

class Machine(E.Machine):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self.model = Model(self, self.case)

    def run_mpu(self):
        self.call('replayer_i2c_init')
        self.model.phase = 'init'
        init = self.call('mpu6050_init', budget=60000)
        assert init['returned'] and init['return_value'] == 0
        self.model.phase = 'read'
        read = self.call('mpu6050_sample_fetch', [0], budget=100000)
        assert read['returned'] and read['return_value'] == 0
        data_addr, _ = self.subject.symbols['driver_data']
        actual = (bytes(self.cpu.mem_read(data_addr, 6)) +
                  bytes(self.cpu.mem_read(data_addr+8, 8))).hex()
        assert actual == self.model.expected_fields['raw_driver_bytes'], (actual, self.model.expected_fields)
        if self.replay is not None:
            assert self.replay_pos == len(self.replay)
        result = dict(subject='mpu6050', case=self.case, elf_sha256=self.subject.digest,
            evidence_class='modeled_peripheral_execution', calls=self.calls,
            mode='strict_mmio_transcript_playback' if self.replay is not None else 'stateful_model',
            expected_fields=self.model.expected_fields, actual_raw_driver_bytes=actual,
            wire_samples=self.model.wire_samples, model_dma=self.model.dma,
            physical_validations_added=0)
        with gzip.open(str(self.directory/'mmio.json.gz'), 'wb') as f:
            f.write(json.dumps(self.events, separators=(',', ':')).encode())
        result['mmio_trace_sha256'] = sha(self.directory/'mmio.json.gz')
        save(self.directory/'result.json', result)
        return result

def cases(name):
    if name == 'mpu6050':
        return [dict(label='ready_completion_delay', kind='normal', ready_after=3,
                     completion_delay=3, stack_fill=165),
                dict(label='short_once_then_recover', kind='short_once', ready_after=1,
                     completion_delay=2, stack_fill=165)]
    out = []
    for label, payload in [('negative_temperature', [55,0,12,128]),
                           ('fractional_temperature', [55,5,24,9]),
                           ('fraction_out_of_range', [55,0,24,10])]:
        out.append(dict(label=label, kind='normal', wire_payload=payload,
                        stack_fill=165, instruction_ns=200))
    for ns in (200, 250, 500):
        out.append(dict(label='wait_poll_%dns'%ns, kind='normal',
                        stack_fill=165, instruction_ns=ns))
    return out

def make_program(result_path, out):
    result = json.loads(result_path.read_text())
    trace = result_path.parent/'mmio.json.gz'
    assert sha(trace) == result['mmio_trace_sha256']
    events = json.loads(gzip.open(str(trace),'rb').read())
    addresses = sorted({e['address'] for e in events})
    assert len(addresses) <= 64
    payload = bytearray()
    for e in events:
        assert e['size'] == 4 and not e['effects']  # DHT11 has no DMA.
        payload.extend(struct.pack('<BBI', addresses.index(e['address']) |
            (128 if e['write'] else 0), 0, e['value']))
    size = 24 + 4*len(addresses) + len(payload)
    assert size <= 150000, size
    program = struct.pack('<6I',0x45315346,len(events),len(addresses),4,4,size)
    program += struct.pack('<%dI'%len(addresses),*addresses)+payload
    target = out/('dht11_'+result['case']['label']+'.bin')
    target.write_bytes(program)
    return dict(subject='dht11', case=result['case'], program=target.name,
        program_sha256=sha(target), bytes=size, event_count=len(events),
        source=str(result_path.relative_to(ROOT)), source_sha256=sha(result_path),
        transcript_sha256=sha(trace), source_elf_sha256=result['elf_sha256'],
        expected_harness_status=0 if all(c['returned'] for c in result['calls']) else -110,
        source_calls=result['calls'],expected_fields=result['expected_fields'])

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--subject', choices=['dht11','mpu6050'], action='append')
    args=p.parse_args(); out=args.out.resolve(); out.mkdir(parents=True,exist_ok=False)
    subjects=args.subject or ['dht11','mpu6050']
    manifest=dict(created_utc=datetime.datetime.utcnow().isoformat()+'Z',complete=False,
        evidence_class='additional_simulation_only',physical_validations_added=0,cases=[],
        script_sha256={str(x.relative_to(ROOT)):sha(x) for x in
            [Path(__file__).resolve(),ROOT/'tools/e1_sensor_emulator.py',ROOT/'tools/run_e1_sensor_service_coverage.py']})
    save(out/'manifest.json',manifest)
    for name in subjects:
        if name=='dht11':
            rows=json.loads((ROOT/'revision_artifacts/e1_current_20261017/build_index.json').read_text())
            elf=ROOT/next(r['build_directory'] for r in rows if r['subject']==name)/'tfm_s.elf'
        else:
            elf=ROOT/'revision_artifacts/extensions/20261016T140940Z_unchanged_mpu_subject_its/tfm_s.elf'
        subject=E.Subject(elf,name)
        for case in cases(name):
            dest=out/name/case['label']
            machine=Machine(subject,dict(case),dest/'model')
            result=machine.run_mpu() if name=='mpu6050' else machine.run()
            replay=Machine(subject,dict(case),dest/'playback',replay=machine.events)
            repeated=replay.run_mpu() if name=='mpu6050' else replay.run()
            assert comparable(result)==comparable(repeated) and machine.events==replay.events
            row=dict(subject=name,case=case,elf_sha256=subject.digest,
                model=str((dest/'model/result.json').relative_to(out)),
                model_sha256=sha(dest/'model/result.json'),
                playback=str((dest/'playback/result.json').relative_to(out)),
                playback_sha256=sha(dest/'playback/result.json'),strict_playback_match=True)
            if name=='dht11':
                read=result['calls'][-1]
                if case['label'] in ('negative_temperature','fractional_temperature'):
                    assert read['function']=='tfm_sensor_read' and read['returned']
                    data=next(x for x in read['outputs'] if x['index']==1)
                    actual=struct.unpack('<hh',bytes.fromhex(data['payload_hex']))
                    expected=(result['expected_fields']['humidity'],result['expected_fields']['temperature'])
                    row['payload_oracle_match']=actual==expected
                    row['payload_oracle_actual']=list(actual)
                    row['payload_oracle_expected']=list(expected)
            manifest['cases'].append(row);save(out/'manifest.json',manifest)
            print(name,case['label'],'strict replay passed',flush=True)
        if name=='dht11':
            programs=out/'programs';programs.mkdir()
            generation=dict(cases=[make_program(out/r['model'],programs)
                for r in manifest['cases'] if r['subject']=='dht11'],
                evidence_class='model_MMIO_test_fixture',original_recorder_lineage=False)
            save(programs/'generation.json',generation)
            scopes=json.loads((ROOT/'revision_artifacts/e1_bridge_completion_20261017/new_sensor_scopes.json').read_text())
            scope=next(s for s in scopes if s['subject']=='dht11')
            bridge_run(scope,generation,programs,out/'bridge_dht11',0)
    manifest['complete']=True;save(out/'manifest.json',manifest)

if __name__=='__main__':main()
