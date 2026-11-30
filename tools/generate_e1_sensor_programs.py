#!/usr/bin/env python3
"""Generate bounded MMIO playback inputs from disclosed simulation transcripts.

These are test fixture programs, not synthesized sensor implementations.
DMA pointer writes are relocated; TX DMA payloads are not transcript-checked.
"""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import struct
ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/'revision_artifacts/e1_simulation_20261017/formal_v2'
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def generate(out):
    out.mkdir(parents=True,exist_ok=False);rows=[]
    for name in ['mpu9250','mma845x','mpl3115a2','mag3110','dht11']:
        for path in sorted((BASE/name).glob('*/model/result.json')):
            result=json.loads(path.read_text());trace=path.parent/'mmio.json.gz'
            if digest(trace)!=result['mmio_trace_sha256']:raise ValueError('Changed MMIO input')
            events=json.loads(gzip.open(str(trace),'rb').read());addresses=sorted({e['address'] for e in events})
            if len(addresses)>64:raise ValueError('Address dictionary overflow')
            payload=bytearray();rxptr=None
            for e in events:
                if e['size']!=4:raise ValueError('Unsupported access width')
                if e['write'] and e['address']==0x5000b534:rxptr=e['value']
                if len(e['effects'])>1:raise ValueError('Multiple DMA destinations')
                data=b''
                if e['effects']:
                    effect=e['effects'][0]
                    if effect['address']!=rxptr:raise ValueError('Non-RX-pointer memory effect')
                    data=bytes.fromhex(effect['data_hex'])
                if len(data)>64:raise ValueError('DMA fixture too long')
                payload.extend(struct.pack('<BBI',addresses.index(e['address'])| (128 if e['write'] else 0),len(data),e['value']))
                payload.extend(data)
            case=result['case'];size=dict(mpu9250=12,mma845x=6,mpl3115a2=8,mag3110=6,dht11=4)[name]
            total=24+len(addresses)*4+len(payload)
            if total>150000:raise ValueError('Program too large')
            program=struct.pack('<6I',0x45315346,len(events),len(addresses),
                0 if case['kind']=='bad_status_size' else 4,size-(case['kind']=='bad_data_size'),total)
            program+=struct.pack('<%dI'%len(addresses),*addresses)+payload
            target=out/(name+'_'+case['label']+'.bin');target.write_bytes(program)
            row=dict(subject=name,case=case,program=target.name,program_sha256=digest(target),
                bytes=total,event_count=len(events),source=str(path.relative_to(ROOT)),source_sha256=digest(path),
                transcript_sha256=digest(trace),source_elf_sha256=result['elf_sha256'],
                expected_harness_status=0 if all(c['returned'] for c in result['calls']) else -110,
                source_calls=result['calls'],expected_fields=result['expected_fields'])
            rows.append(row)
    meta=dict(evidence_class='generated_software_test_fixtures_from_model_MMIO_traces',
        generator_sha256=digest(Path(__file__)),original_recorder_lineage=False,
        limitations=['No physical sensor input','DMA pointer values relocated to current reader/write buffers',
            'TX DMA bytes are not stored in the source MMIO trace and are not compared',
            'Transcript exhaustion is an external harness bound, not an original driver timeout',
            'Source driver and transport code retained; this is not synthesis of those drivers'],cases=rows)
    (out/'generation.json').write_text(json.dumps(meta,indent=2,sort_keys=True)+'\n')
    print(json.dumps(dict(cases=len(rows),max_bytes=max(r['bytes'] for r in rows),out=str(out))))

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--out',required=True,type=Path)
    generate(p.parse_args().out.resolve())
