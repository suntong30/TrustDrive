#!/usr/bin/env python3
"""Package review materials and the new DAC experiment, checking every ZIP member."""
import hashlib
import json
from pathlib import Path
import zipfile

ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/'revision_artifacts'
OUT=BASE/'revision_response_ready_20261017.zip'

def main():
    files=[]
    for directory in [BASE/'revision_response_ready_20261017',BASE/'dac_model_20261017',
                      ROOT/'revision_experiments/dac_model',ROOT/'revision_experiments/revision_response_ready']:
        files.extend(p for p in sorted(directory.rglob('*')) if p.is_file() and '__pycache__' not in p.parts)
    for name in ['run_revision_dac_model.py','audit_revision_dac_model.py','build_revision_response_package.py',
                 'audit_revision_response_package.py','package_revision_response.py']:
        files.append(ROOT/'tools'/name)
    members={}
    for p in files:
        name=str(p.relative_to(BASE)) if BASE in p.parents else str(p.relative_to(ROOT))
        if name in members:raise ValueError('Duplicate path: '+name)
        members[name]=p.read_bytes()
    members['licenses/RIOT_LICENSE']=(ROOT.parent/'RIOT/LICENSE').read_bytes()
    members['BUNDLE_README.txt']=('Review package: response/manuscript drafts, figures/tables, provenance, '
        'and the new DAC source experiment. Start at revision_response_ready_20261017/先读我.txt. '
        'Earlier hardware raw campaigns and the full build/debug environment remain at paths in input_manifest.json; '
        'this ZIP does not contain the entire hardware reproduction environment. run_v1 is a retained failed pilot. '
        'No manuscript has been submitted.\n').encode('utf-8')
    manifest={name:hashlib.sha256(data).hexdigest() for name,data in members.items()}
    with zipfile.ZipFile(str(OUT),'w',zipfile.ZIP_DEFLATED) as z:
        for name,data in sorted(members.items()):z.writestr(name,data)
        z.writestr('BUNDLE_MANIFEST.json',json.dumps(manifest,indent=2,sort_keys=True)+'\n')
    with zipfile.ZipFile(str(OUT)) as z:
        assert z.testzip() is None
        for name,h in manifest.items():assert hashlib.sha256(z.read(name)).hexdigest()==h
    receipt=dict(archive=OUT.name,bytes=OUT.stat().st_size,sha256=hashlib.sha256(OUT.read_bytes()).hexdigest(),
                 hashed_files=len(manifest),crc_and_hash_verified=True,
                 scope='Review materials plus new DAC experiment; historical raw physical campaigns remain in workspace.')
    (BASE/'revision_response_ready_20261017.bundle.json').write_text(json.dumps(receipt,indent=2)+'\n')
    print(json.dumps(receipt,indent=2))

if __name__=='__main__':main()
