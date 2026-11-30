#!/usr/bin/env python3
"""Bundle the complete revision text and all new supplement raw/build evidence."""
import hashlib
import json
from pathlib import Path
import zipfile
ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/'revision_artifacts'


def main():
    completed=BASE/'revision_completed_20261017';supp=BASE/'revision_remaining_20261017'
    assert json.loads((completed/'audit.json').read_text())['passed']
    assert json.loads((supp/'report/audit.json').read_text())['passed']
    directories=[completed,supp,BASE/'dac_model_20261017',ROOT/'revision_experiments/dac_model',
        ROOT/'revision_experiments/revision_sensor_native',ROOT/'revision_experiments/revision_runtime_supplement',
        ROOT/'revision_experiments/revision_response_completed']
    builds=set()
    for name in ['camera_pair_v1','sensor_pairs_v1']:
        m=json.loads((supp/name/'manifest.json').read_text());builds.update(ROOT/r['build'] for r in m['config'])
    m=json.loads((supp/'runtime_v2/manifest.json').read_text());builds.update(ROOT/r['path'] for r in m['builds'].values())
    directories.extend(sorted(builds));paths={}
    for directory in directories:
        for p in directory.rglob('*'):
            if p.is_file() and '__pycache__' not in p.parts:paths[str(p.relative_to(ROOT))]=p
    for p in (ROOT/'tools').glob('*.py'):paths[str(p.relative_to(ROOT))]=p
    for name in ['README.md','revision_experiment_report_2026-10-17.md','revision_plan_experiments_2026-10-17.json','revision_plan_experiments_2026-10-17.csv']:
        p=BASE/name;paths[str(p.relative_to(ROOT))]=p
    archive=BASE/'revision_completed_20261017.zip';manifest={}
    with zipfile.ZipFile(str(archive),'w',zipfile.ZIP_DEFLATED) as z:
        for name,p in sorted(paths.items()):
            data=p.read_bytes();manifest[name]=hashlib.sha256(data).hexdigest();z.writestr(name,data)
        readme=('Start at revision_artifacts/revision_completed_20261017/先读我.txt or the short Chinese experiment checklist. '
            'This bundle contains the revised response/manuscript text, figures/tables, and the full new supplement raw MCU data, '
            'component traces, exact firmware/build snapshots, source adapters, scripts, and retained failed pilot. '
            'The previous DAC host experiment is included. Historical SPI/ADC/IRQ/GPIO/DMA and E1 raw campaigns, the full Zephyr/SDK/RIOT environment, '
            'and Python/debug dependencies remain prerequisites at paths pinned in input_manifest.json; this is not a containerized reproduction environment. '
            'Extract at the Laelaps repository root. No manuscript was submitted.\n').encode('utf-8')
        z.writestr('BUNDLE_README.txt',readme);manifest['BUNDLE_README.txt']=hashlib.sha256(readme).hexdigest()
        z.writestr('BUNDLE_MANIFEST.json',json.dumps(manifest,indent=2,sort_keys=True)+'\n')
    with zipfile.ZipFile(str(archive)) as z:
        assert z.testzip() is None
        for name,h in manifest.items():assert hashlib.sha256(z.read(name)).hexdigest()==h
    receipt=dict(archive=str(archive.relative_to(ROOT)),bytes=archive.stat().st_size,
        sha256=hashlib.sha256(archive.read_bytes()).hexdigest(),hashed_files=len(manifest),builds_included=len(builds),
        crc_and_hash_verified=True,formal_supplement_MCU_calls=4812,scope='Updated materials and all new raw supplement/build evidence; historical campaigns remain workspace prerequisites.')
    (BASE/'revision_completed_20261017.bundle.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt,indent=2))

if __name__=='__main__':main()
