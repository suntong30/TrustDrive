#!/usr/bin/env python3
"""Package and byte-verify the new E1 extension as an existing-checkout overlay."""
import hashlib
import json
from pathlib import Path
import tarfile
from run_e1_capture_host import ROOT,digest

base=ROOT/'revision_artifacts';out=base/'e1_bridge_completion_20261017'
archive=base/'e1_capture_and_service_deployment_20261017.tar.gz'
if archive.exists():raise RuntimeError('Refusing to overwrite an existing evidence archive')
old=base/'e1_camera_and_integrated_20261017.tar.gz'
assert digest(old)=='93215dac44fc4a17b927ace5a70652cd8fcd73e56e60ed20505249875b24980c'
summary=json.loads((out/'summary.json').read_text())
sensor=json.loads((base/'e1_sensor_service_bridge_20261017/board_all_v2/manifest.json').read_text())
builds=[ROOT/v['directory'] for v in sensor['builds'].values()]
builds += [base/'extensions/20261017T140556Z_e1_capture_secure',base/'extensions/20261017T140556Z_e1_capture_lpc',
           base/'extensions/20261017T141328Z_e1_sensor_bridge_mpu9250']
roots=[base/'e1_capture_bridge_20261017',base/'e1_sensor_service_bridge_20261017',out,
       ROOT/'revision_experiments/e1_capture_bridge',ROOT/'revision_experiments/e1_sensor_service_bridge']+builds
files={p for root in roots for p in root.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
files.update([old,base/'README.md',base/'revision_experiment_report_2026-10-17.md',
    base/'revision_plan_experiments_2026-10-17.json',base/'revision_plan_experiments_2026-10-17.csv',
    base/'followup_audit_20261017/summary.json'])
for name in ['generate_e1_capture_profiles.py','generate_e1_sensor_programs.py','run_e1_capture_host.py',
    'run_e1_capture_arm.py','run_e1_capture_board.py','run_e1_sensor_service_board.py','check_e1_capture_deadline.py',
    'analyze_e1_bridges.py','build_e1_bridge_materials.py','package_e1_bridge_materials.py','check_revision_followup.py',
    'build_revision_image.py','run_tfm_probe.py','pointer_probe_evidence.py','run_original_mpu_nack.py',
    'trustdrive_edge_coverage.py','analyze_e1_sensor_simulation.py','freeze_revision_subjects.py','summarize_revision.py']:
    files.add(ROOT/'tools'/name)
manifest=out/'bundle_inventory.json'
files.discard(manifest);files.discard(out/'bundle_receipt.json')
records={str(p.relative_to(ROOT)):dict(bytes=p.stat().st_size,sha256=digest(p)) for p in sorted(files)}
manifest.write_text(json.dumps(dict(format='existing_checkout_overlay',files=records,
    includes_prior_evidence_bundle=old.name,summary_sha256=digest(out/'summary.json'),
    not_included='Zephyr/SDK installations and original checkout frozen core; prior bundle is nested.',
    packager_sha256=digest(Path(__file__))),indent=2,sort_keys=True)+'\n')
files.add(manifest)
with tarfile.open(str(archive),'w:gz') as bundle:
    for path in sorted(files):bundle.add(str(path),arcname=str(path.relative_to(ROOT)),recursive=False)
with tarfile.open(str(archive),'r:gz') as bundle:
    names=bundle.getnames();assert len(names)==len(files) and len(set(names))==len(names)
    for name,record in records.items():
        data=bundle.extractfile(name).read()
        assert len(data)==record['bytes'] and hashlib.sha256(data).hexdigest()==record['sha256']
receipt=dict(archive=str(archive.relative_to(ROOT)),bytes=archive.stat().st_size,sha256=digest(archive),
             files=len(files),all_members_verified=True)
(out/'bundle_receipt.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps(receipt),flush=True)
