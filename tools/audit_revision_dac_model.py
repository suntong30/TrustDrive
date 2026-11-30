#!/usr/bin/env python3
"""Independently audit retained DAC rows, faults, source identity, and ARM build."""
import argparse
import csv
import hashlib
import json
import os
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parents[1]
def digest(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('directory',type=Path)
    ap.add_argument('--arm-cc', help='Optional arm-none-eabi-gcc for Cortex-M33 compile checks')
    ap.add_argument('--arm-nm', default='arm-none-eabi-nm')
    args=ap.parse_args()
    out=args.directory.resolve();s=json.loads((out/'summary.json').read_text())
    for p,h in s['inputs'].items(): assert digest(p)==h,p
    for p,h in json.loads((out/'receipt.json').read_text())['artifacts'].items(): assert digest(out/p)==h,p
    for name in ['mcp47xx.c','mcp47xx.h']:
        assert digest(ROOT/'third_party/riot_mcp47xx'/name)==digest(out/'sources'/name)
    with (out/'exhaustive.csv').open() as f:
        rows=list(csv.DictReader(f))
    assert [int(r['input']) for r in rows]==list(range(65536))
    for r in rows:
        v=int(r['input']);code=v//16
        for field in ['expected_code','source_code','generated_code']: assert int(r[field])==code
        for field in ['source_read','generated_read']: assert int(r[field])==code*16
        assert int(r['source_pd'])==int(r['generated_pd'])==3 and r['passed']=='1'
    faults=json.loads((out/'faults.json').read_text())
    guarded=[r for r in faults if 'generated_status' in r];assert len(guarded)==12
    for r in guarded:
        assert r['generated_status']==(-110 if r['fault_kind']==2 else -5)
        assert r['generated_output']==0 and r['generated_polls']<=16
    init_ignored=[r for r in faults if r['operation']==0 and r['fault_at']==2 and r['source_return']==0]
    assert len(init_ignored)==3
    commands=[]
    for src in ([out/'generated_dac.c',out/'sources/mcp47xx.c'] if args.arm_cc else []):
        target=out/(src.stem+'_cortex_m33.o')
        cmd=[args.arm_cc,'-mcpu=cortex-m33','-mthumb','-Os','-g','-ffreestanding',
             '-I'+str(ROOT/'revision_experiments/dac_model/shim'),'-I'+str(out/'sources'),'-c',str(src),'-o',str(target)]
        proc=subprocess.run(cmd,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
        assert proc.returncode==0,proc.stdout
        commands.append(cmd)
    if args.arm_cc:
        nm=subprocess.check_output([args.arm_nm,'-S','--size-sort',str(out/'generated_dac_cortex_m33.o')]).decode()
        (out/'generated_arm_symbols.txt').write_text(nm)
    result=dict(passed=True,full_input_rows=len(rows),guarded_fault_cases=len(guarded),
                ignored_initialization_errors=len(init_ignored),original_RIOT_source_unchanged=True,
                cortex_m33_objects_compiled=bool(args.arm_cc),arm_execution_claimed=False,commands=commands,
                inputs={p.name:digest(p) for p in out.iterdir() if p.is_file() and p.name!='independent_audit.json'})
    (out/'independent_audit.json').write_text(json.dumps(result,indent=2,sort_keys=True)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k not in ['inputs','commands']},indent=2))

if __name__=='__main__':main()
