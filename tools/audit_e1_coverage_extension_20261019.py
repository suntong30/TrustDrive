#!/usr/bin/env python3
"""Audit additional observations and fixed-contract exclusions, without pooling ELFs."""
import csv
import hashlib
import json
from pathlib import Path
from e1_sensor_emulator import Subject
from trustdrive_edge_coverage import Firmware

ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'revision_artifacts/e1_coverage_extension_20261019/audit'
CAMPAIGN=OUT.parent/'formal_v2'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+'\n')
def csvout(p,rows):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def main():
    OUT.mkdir(exist_ok=False)
    path=ROOT/'revision_artifacts/e1_coverage_complete_20261017/branch_outcomes.csv'
    original=list(csv.DictReader(path.open()))
    index={(r['scope'],r['source'],r['destination']):r for r in original}
    scopes=json.loads((ROOT/'revision_artifacts/e1_bridge_completion_20261017/new_sensor_scopes.json').read_text())
    manifest=json.loads((CAMPAIGN/'manifest.json').read_text())
    assert manifest['complete']
    for p,h in manifest['script_sha256'].items():assert sha(ROOT/p)==h
    excluded=[];anchors={}
    def rule(scope,elf,edges,reason,instructions):
        fw=Firmware(elf);digest=sha(elf)
        for pc,text in instructions.items():
            i=fw.instructions[pc]
            assert i.mnemonic+' '+i.op_str==text,(hex(pc),i.mnemonic,i.op_str)
        anchors[scope]=dict(elf=str(elf.relative_to(ROOT)),elf_sha256=digest,
            instructions={hex(pc):text for pc,text in instructions.items()})
        for a,b in edges:
            r=index[(scope,hex(a),hex(b))]
            assert r['elf_sha256']==digest
            assert all(r[k]!='True' for k in ('model_observed','native_physical','recorded_hardware_grounded'))
            excluded.append(dict(scope=scope,elf_sha256=digest,source=hex(a),destination=hex(b),
                function=r['function'],hardware_dependent=r['hardware_dependent'],exclusion_reason=reason))
    mpl=next(s for s in scopes if s['subject']=='mpl3115a2')
    rule('mpl3115a2.bridge.read',ROOT/mpl['elf'],[(0xbc6,0xbc8),(0xc0c,0xc0e),(0xc66,0xc68)],
        'The unchanged i2c_read_regs adapter unconditionally returns zero after transport returns. '
        'Each caller compares that zero against zero; its negative-return successor is unreachable. '
        'A blocked transport does not reach either return successor. Valid ABI and uncorrupted state assumed.',
        {0xca4:'movs r0, #0',0xca6:'pop {r3, pc}',0xbc2:'cmp r0, #0',0xbc6:'bge #0xbd4',
         0xbee:'movs r5, #0',0xc08:'cmp r0, r5',0xc0c:'bge #0xc1a',0xc62:'cmp r0, #0',0xc66:'bge #0xc74'})
    dht=next(s for s in scopes if s['subject']=='dht11')
    rule('dht11.bridge.read',ROOT/dht['elf'],[(0x728,0x742),(0x732,0x74a),(0x748,0x734),(0x748,0x74a),
        (0xe3e,0xe40),(0xe42,0xe44),(0xe42,0xee2),(0xefe,0xeda),(0xefe,0xf00)],
        'The fixed DHT11 transaction calls GPIO configuration only with mode 0 or 3 and retains '
        'initialized device type DHT11=0. Other GPIO modes, the dispatch to DHT22/unknown types and '
        'both DHT22-only sign successors cannot execute. Pin/device state is not corrupted or '
        'concurrently rewritten. The DHT11 payload sign and RTC timeout successors remain in scope.',
        {0xdb8:'movs r1, #3',0xdbc:'bl #0x724',0xdd8:'movs r1, #0',0xddc:'bl #0x724',
         0x728:'bhi #0x742',0x732:'bpl #0x74a',0x748:'beq #0x734',
         0xe3a:'ldrb r3, [r4, #1]',0xe3c:'cmp r3, #1',0xe3e:'bls #0xe9c',
         0xe42:'beq #0xee2',0xefe:'bmi #0xeda'})
    elf=ROOT/'revision_artifacts/extensions/20261016T140940Z_unchanged_mpu_subject_its/tfm_s.elf'
    subject=Subject(elf,'mpu6050')
    assert subject.symbols['readerBuffer'][0]%4==subject.symbols['writeBuffer'][0]%4==3
    # Exhaust all memcpy byte-loop states for the three statically fixed call shapes.
    # Stack offsets are modulo four; ABI stack alignment is at least four bytes.
    shapes=[dict(name='TX register',src=3,dst=3,length=1),
            dict(name='RX status',src=3,dst=3,length=1),
            dict(name='RX sample',src=3,dst=0,length=14)]
    for c in shapes:
        for offset in range(c['length']):
            assert ((c['src']+offset)|(c['dst']+offset))&3
    rule('mpu6050.secure.read',elf,[(0x129ae,0x129b0),(0x129b4,0x129b6),
        (0x129b4,0x129d6),(0x129c6,0x129e2)],
        'Fixed sample-fetch memcpy calls copy one TX-register byte, one status byte or fourteen '
        'sample bytes. Both fixed buffers have address residue 3 modulo 4. One-byte copies exhaust '
        'their length after one unaligned iteration; sample RX has destination residue 0 and source '
        'residue 3, which cannot become aligned together. Thus the aligned-copy block and nonzero '
        'tail successor are unreachable. Requires valid ABI stack alignment and unchanged buffers/arguments.',
        {0x2d60:'movs r3, #1',0x2d66:'add.w r2, sp, #7',0x2d7e:'movs r3, #0xe',
         0x2d84:'add r2, sp, #8',0x313a:'movs r6, #1',0x3148:'add.w r1, sp, #7',
         0x3156:'mov r2, r6',0x315c:'bl #0x129a0',0x32a0:'mov r2, r4',0x32a6:'bl #0x129a0',
         0x129a4:'cbz r2, #0x129b6',0x129ae:'bne #0x129ca',0x129c0:'and r2, r2, #3',
         0x129c6:'bne #0x129e2',0x129ce:'subs r2, #1',0x129d4:'b #0x129a4'})
    new={}
    def observe(scope,source,dest,case,trace,elf_digest):
        key=(scope,hex(source),hex(dest));r=index.get(key)
        if r is None:return
        assert r['elf_sha256']==elf_digest
        assert key not in {(e['scope'],e['source'],e['destination']) for e in excluded}
        if r['model_observed']=='True':return
        new.setdefault(key,dict(scope=scope,elf_sha256=elf_digest,source=hex(source),destination=hex(dest),
            hardware_dependent=r['hardware_dependent'],evidence='M',case=case,
            trace_sha256=sha(trace),trace=str(trace.relative_to(ROOT))))
    bridge=json.loads((CAMPAIGN/'bridge_dht11/results.json').read_text())
    assert bridge['complete'] and bridge['elf_sha256']==dht['elf_sha256']
    for case in bridge['cases']:
        trace=CAMPAIGN/'bridge_dht11'/case['trace'];assert sha(trace)==case['trace_sha256']
        for e in case['edges']['read']:
            observe('dht11.bridge.read',e['source'],e['destination'],case['case'],trace,bridge['elf_sha256'])
    for rec in manifest['cases']:
        assert rec['strict_playback_match'] and sha(CAMPAIGN/rec['model'])==rec['model_sha256']
        assert sha(CAMPAIGN/rec['playback'])==rec['playback_sha256']
        if rec['subject']!='mpu6050':continue
        path=CAMPAIGN/rec['model'];result=json.loads(path.read_text());call=result['calls'][-1]
        assert call['function']=='mpu6050_sample_fetch' and call['returned']
        assert result['actual_raw_driver_bytes']==result['expected_fields']['raw_driver_bytes']
        trace=path.parent/call['pc_trace'];assert sha(trace)==call['pc_trace_sha256']
        for e in call['edges']:
            observe('mpu6050.secure.read',int(e['source'],16),int(e['destination'],16),rec['case']['label'],trace,result['elf_sha256'])
    assumptions=[dict(scope_group='MPL3115A2 bridge read',contract_id='fixed_zero_return_adapter',
        assumption_id=1,assumption='Unchanged i2c_read_regs adapter, valid call/return ABI, uncorrupted state. Negative transport outcomes are not assumed absent; their return value is discarded by this adapter.'),
      dict(scope_group='DHT11 bridge read',contract_id='fixed_DHT11_and_GPIO_modes',assumption_id=1,
        assumption='Device type remains initialized DHT11=0; this read calls GPIO configure only with 0 and 3. No memory corruption/concurrent parameter changes. Sensor data, sign and timing faults remain unconstrained.'),
      dict(scope_group='MPU6050 archived secure read',contract_id='fixed_memcpy_lengths_alignment',assumption_id=1,
        assumption='Original sample-fetch entry and closure, valid ABI stack, unchanged fixed buffer addresses. TX copy length 1; RX lengths 1 and 14. No buffer/descriptor corruption. Short transfer, readiness and completion delays are retained.')]
    csvout(OUT/'exclusions.csv',excluded);csvout(OUT/'observations.csv',list(new.values()));csvout(OUT/'assumptions.csv',assumptions)
    summary=[]
    for scope in ('mpu6050.secure.read','mpl3115a2.bridge.read','dht11.bridge.read'):
        rs=[r for r in original if r['scope']==scope];ex=[e for e in excluded if e['scope']==scope]
        observed={(r['source'],r['destination']) for r in rs if r['model_observed']=='True'}
        observed|={(r['source'],r['destination']) for r in new.values() if r['scope']==scope}
        h=sum(r['hardware_dependent']=='True' and (r['source'],r['destination']) in observed for r in rs)
        hr=sum(r['hardware_dependent']=='True' for r in rs)-sum(e['hardware_dependent']=='True' for e in ex)
        summary.append(dict(scope=scope,raw=len(rs),excluded=len(ex),retained=len(rs)-len(ex),
            model_observed=len(observed),percent=100*len(observed)/(len(rs)-len(ex)),h_observed=h,h_retained=hr))
    save(OUT/'audit.json',dict(status='passed',campaign=str(CAMPAIGN.relative_to(ROOT)),
        campaign_manifest_sha256=sha(CAMPAIGN/'manifest.json'),inventory_sha256=sha(ROOT/'revision_artifacts/e1_coverage_complete_20261017/branch_outcomes.csv'),
        rules_are_post_capture_manual_binary_audits=True,whole_program_feasibility_proof=False,
        no_observed_outcomes_excluded=True,physical_validations_added=0,anchors=anchors,memcpy_shapes=shapes,
        summary=summary,payload_oracle_failures=[r for r in manifest['cases'] if r.get('payload_oracle_match') is False]))
    print(json.dumps(summary,indent=2))

if __name__=='__main__':main()
