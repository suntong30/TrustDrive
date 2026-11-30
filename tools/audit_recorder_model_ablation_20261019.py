#!/usr/bin/env python3
"""Independent trace recount and no-recorder reference for the paired study."""
import argparse
from collections import Counter
import gzip
import hashlib
import json
import math
from pathlib import Path
import statistics
import struct
import model_native_mpu6050_coverage as M
from trustdrive_edge_coverage import CONDITIONS, base


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory',type=Path)
    a=parser.parse_args();out=a.directory.resolve()
    rows=json.loads((out/'runs.json').read_text())
    summary=json.loads((out/'summary.json').read_text())
    assert len(rows)==27 and summary['complete']
    for name,h in json.loads((out/'source_manifest.json').read_text()).items():
        assert M.sha(M.ROOT/name)==h,name
    reference=out/'independent_reference';reference.mkdir(exist_ok=False)
    references={}
    for fault in ('normal','anack','short'):
        m=M.Machine(dict(name=fault,fault=fault,delivery='after_pend'),reference/fault)
        r=m.run();pointer=m.read(0x76a0+16)
        output=(bytes(m.cpu.mem_read(pointer,6))+bytes(m.cpu.mem_read(pointer+8,8))).hex()
        references[fault]=(r['result'],output,hashlib.sha256(struct.pack('<%dI'%len(m.trace),*m.trace)).hexdigest())
    candidates=accepted=rejected=0
    firmware=M.Firmware(M.ELF)
    for row in rows:
        directory=out/row['path']
        raw=gzip.open(str(directory/'read.pc.gz'),'rb').read()
        pcs=struct.unpack('<%dI'%(len(raw)//4),raw)
        counts=Counter()
        for x,y in zip(pcs,pcs[1:]):
            if x==0xffffffff or y==0xffffffff:continue
            ins=firmware.instructions.get(x)
            if ins and base(ins) in CONDITIONS and x not in firmware.predicated:counts[x,y]+=1
        expected={(int(r['source'],16),int(r['destination'],16)):r['count'] for r in row['edges']}
        assert dict(counts)==expected
        assert hashlib.sha256(raw).hexdigest()==row['raw_pc_sha256']
        assert (row['result'],row['output_bytes'],row['raw_pc_sha256'])==references[row['fault']]
        assert M.sha(directory/'recorder.jsonl')==row['recorder_sha256']
        events=[json.loads(s) for s in (directory/'recorder.jsonl').read_text().splitlines()]
        assert dict(Counter(e['kind'] for e in events))==row['kinds']
        checks=[e for e in events if e['kind']=='validate_status']
        candidates+=len(checks)
        for check in checks:
            # The stored event's exact flag is inspected, rather than assuming
            # every selected symbolic value was validated by the oracle.
            assert 'ok' in check,check
            accepted+=int(check['ok']);rejected+=int(not check['ok'])
        for p,h in row['frozen_sources'].items():assert M.sha(M.ROOT/p)==h
    for stats in summary['statistics']:
        values=[r['transaction_s'] for r in rows if r['fault']==stats['fault'] and r['variant']==stats['variant']]
        mean=statistics.mean(values);sd=statistics.stdev(values);half=4.302652729911275*sd/math.sqrt(len(values))
        for key,value in [('mean_s',mean),('sd_s',sd),('ci95_low_s',mean-half),('ci95_high_s',mean+half)]:
            assert math.isclose(stats[key],value,rel_tol=1e-12,abs_tol=1e-12)
    result=dict(passed=True,independent_reference_runs=3,recorder_runs=27,
        source_implementation_unchanged=True,pc_traces_recounted=27,
        reference_pc_output_and_return_matches=27,statistics_recomputed=9,
        symbolic_candidates=candidates,accepted=accepted,rejected=rejected,
        physical_validations_added=0,audit_source_sha256=M.sha(Path(__file__)))
    M.save(out/'independent_audit.json',result)
    M.save(out/'artifact_manifest.json',{str(p.relative_to(out)):M.sha(p) for p in out.rglob('*')
        if p.is_file() and p.name!='artifact_manifest.json'})
    print(json.dumps(result,indent=2))


if __name__=='__main__':main()
