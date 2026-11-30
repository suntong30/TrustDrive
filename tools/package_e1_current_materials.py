#!/usr/bin/env python3
"""Package checked current-source E1 material without claiming E1 completion."""
import hashlib
import json
from pathlib import Path
import tarfile
from analyze_e1_current_scopes import BASE, verify_build, write_csv, write_json
from run_tfm_probe import ROOT, digest

def main():
    evidence=json.loads((BASE/'evidence_analysis/summary.json').read_text())
    if not evidence['evidence_consistent'] or evidence['formal_boots_total']!=30 or evidence['whole_e1_complete']:
        raise ValueError('Evidence or completion status changed')
    if evidence['script_sha256']!=digest(ROOT/'tools/analyze_e1_current_evidence.py'):
        raise ValueError('Re-run the current evidence analyzer')
    for name,expected in evidence['input_sha256'].items():
        if digest(ROOT/name)!=expected:raise ValueError('Input changed: '+name)
    materials=json.loads((BASE/'material_audit/summary.json').read_text())
    if materials['script_sha256']!=digest(ROOT/'tools/audit_e1_current_materials.py'):
        raise ValueError('Re-run current source/capability analysis')
    scopes=json.loads((BASE/'binary_scopes/summary.json').read_text())
    builds=[ROOT/path for path in scopes['builds']]
    for build in builds:verify_build(build)
    original_files=set();copies={}
    for build in builds:
        identity=build/'sources/subject_identity.json'
        if identity.exists():
            rows=json.loads(identity.read_text())['implementation_files_copied_unchanged']
            copies[build.name.rsplit('_',1)[1]]=len(rows)
            original_files.update(ROOT/r['original'] for r in rows)
    paper=Path('/home/user/avatar2/sensys27-paper17 (4).pdf')
    expected='fcc280455e1ac95683ec25845327858f7f8bd0f709f6dd1a78f4606ab11fd673'
    if digest(paper)!=expected:raise ValueError('Original paper PDF changed')
    rows=[dict(peripheral='MPU6050',current_material='Existing native recorder and archived secure-service evidence retained separately',
        normal_observation='Existing real sensor reads, not-ready recovery and output matches',
        denominator='Native 344 outcomes; distinct secure read 18 outcomes',
        remaining='Four states remain unvalidated and disclosed; no requirement to force 100 percent coverage')]
    for r in materials['read_transactions']:
        rows.append(dict(peripheral=r['subject'].upper(),current_material='Rebuilt unchanged secure service, init/read ELF scopes, per-site hardware labels, 3 formal boots',
            normal_observation='Not established for a correct physical sensor',
            denominator='Read: %d raw / %d hardware-related outcomes'%(r['raw_outcomes'],r['hardware_outcomes']),
            remaining='Correct sensor sampling and remaining recorder/symbolic/deployed-replay validation'))
    rows.extend([
        dict(peripheral='130 DC Motor / GPIO API',current_material='nRF5340/LPC55S69 GPIO builds; 6 actual nRF GPIO calls and digital-pad observations',
            normal_observation='P0.28 configuration high and toggle high-to-low; no motor attached/verified',
            denominator='nRF configure/toggle: 296/150; LPC configure/toggle: 158/150 raw outcomes',
            remaining='Current toggle recorder/replay validation; LPC physical platform evidence; motor behavior only if claimed'),
        dict(peripheral='OV2640',current_material='Both-platform sensor-configuration builds, binary API/capability tables, 9 negative nRF API probes',
            normal_observation='No ready camera or acquired frame',
            denominator='Configuration: nRF 696 / LPC 564 raw outcomes; no capture transaction denominator',
            remaining='Actual OV2640 and capture backend for 48x48/64x64; physical/recorder/replay validation')])
    write_csv(BASE/'current_corpus_status.csv',rows)
    requirements=[
        dict(item='Current-source identity and reproducible builds',status='supplied_for_seven_builds',
            evidence=['build_index.json','binary_scopes/summary.json'],limit='Submission identity explicitly waived; sources/binaries still identified.'),
        dict(item='Transaction-scoped branch denominator and hardware predicates',status='partially_supplied',
            evidence=['binary_scopes/scopes.csv','material_audit/read_branch_annotations.csv'],
            limit='Five secure read scopes classified; native scopes retain unresolved calls. Camera capture implementation/denominator still absent.'),
        dict(item='Oracle, branch outcome provenance and state origin',status='documented_for_measured_cases',
            evidence=['evidence_analysis/startup_runs.csv','evidence_analysis/native_runs.csv','evidence_analysis/selected_native_outcomes.csv'],
            limit='Selected native witnesses are not full recorded paths or symbolic validations; init is separate from read.'),
        dict(item='Unrepresented-state runtime behavior',status='partially_measured',
            evidence=['evidence_analysis/summary.json'],
            limit='No-return I2C init, DHT error propagation and unsupported camera APIs measured. Remaining replay-runtime behavior absent.'),
        dict(item='Unreproduced states and faithfulness limits',status='documented_without_removing_outcomes',
            evidence=['e1_current_insert.tex','current_corpus_status.csv'],
            limit='No 100-percent requirement inferred; physical evidence cannot be replaced by manufactured state or device substitution.'),
        dict(item='Original technique and implementation preservation',status='verified',
            evidence=['evidence_analysis/summary.json'],limit='978 frozen files and original paper PDF unchanged; new measurement/build tooling only.')]
    audit=dict(user_instruction='你忽略投稿版本，请把缺失材料补上',submission_version_identity_required=False,
        current_source_materials_reconstructed=True,whole_e1_complete=False,
        builds_verified=7,static_transaction_scopes=18,read_scopes_with_manual_hardware_labels=5,
        archived_implementation_copy_counts=copies,formal_boots=30,pilot_boots=10,
        physical_board='nRF5340 / probe 1050037842',lpc55s69_status='build and static audit only',
        original_technique_changed=False,frozen_files_checked=978,
        original_paper=dict(path=str(paper),sha256=expected,unchanged=True),
        requirements=requirements,remaining=evidence['remaining'],
        current_corpus_status_sha256=digest(BASE/'current_corpus_status.csv'),
        manuscript_supplement=dict(file='e1_current_insert.tex',sha256=digest(BASE/'e1_current_insert.tex'),
            status='Standalone LaTeX supplement; not compiled or merged into the original PDF'),
        provenance={name:digest(BASE/name) for name in ['working_basis.json','build_index.json','binary_scopes/summary.json',
            'material_audit/summary.json','evidence_analysis/summary.json']},
        packager_sha256=digest(Path(__file__)))
    write_json(BASE/'completion_audit.json',audit)
    instructions='''CURRENT-SOURCE E1 SUPPLEMENT — 17 October 2026

This archive is an overlay supplement for the existing Laelaps checkout, not a
standalone replacement for its toolchain, frozen core, Python environment or
remote Zephyr workspace. Extract at the repository root. Source/build snapshots,
ELFs/configuration/logs, raw formal and pilot observations, independent CSV/JSON
analysis and a LaTeX insertion are included. Submission-version matching is
waived; normal missing-device measurements remain missing. See completion_audit.json.

Read first:
  revision_artifacts/revision_experiment_report_2026-10-17.md
  revision_artifacts/e1_current_20261017/completion_audit.json
  revision_artifacts/e1_current_20261017/e1_current_insert.tex

Read-only checks in the original checkout (no physical board required):
  python3 tools/audit_e1_current_materials.py
  python3 tools/analyze_e1_current_evidence.py
  python3 tools/freeze_revision_subjects.py revision_artifacts/unchanged_technique_20261016/subject_manifest.json

The evidence analyzer checks all 978 original frozen files; they are not all
duplicated in this supplement. It requires the existing checkout. The branch
extractor can be rerun with a fresh --output directory. The LaTeX supplement is
uncompiled; it requires ordinary LaTeX article/booktabs/tabularx/hyperref packages.

Hardware collection (not part of read-only reproduction) uses the existing
J-Link installation, pylink/IntelHex Python environment, probe 1050037842, board
lock and a fresh verified flash backup. The startup runner intentionally changes
MPU9250's first target address to 0x69. GPIO digital-input probing temporarily
connects INPUT and restores PIN_CNF. Do not interpret either fixture as a
compromised-REE capability. No physical LPC55S69 or successful camera/sensor
sample is claimed by compiling its application.

No debugger/host-wait interval in this supplement is a performance sample.
The original manuscript PDF, frozen implementation and default policy remain
unchanged. Existing MPU/recorder evidence referenced in the supplement is kept
in the original checkout; current captures add no recorder/symbolic coverage.
'''
    (BASE/'REPRODUCE.txt').write_text(instructions)
    roots=[BASE,ROOT/'revision_experiments/e1_current_corpus']+builds
    files=set(original_files)
    for root in roots:
        files.update(p for p in root.rglob('*') if p.is_file() and '__pycache__' not in p.parts)
    for pattern in ['*e1_current*.py']:
        files.update((ROOT/'tools').glob(pattern))
    for name in ['build_revision_image.py','freeze_revision_subjects.py','trustdrive_edge_coverage.py','check_revision_followup.py',
                 'run_tfm_probe.py','run_original_mpu_nack.py','run_original_mpu_subject.py','summarize_revision.py']:
        files.add(ROOT/'tools'/name)
    for name in ['README.md','revision_experiment_report_2026-10-17.md',
                 'revision_plan_experiments_2026-10-17.json','revision_plan_experiments_2026-10-17.csv',
                 'unchanged_technique_20261016/subject_manifest.json']:
        files.add(ROOT/'revision_artifacts'/name)
    manifest=BASE/'bundle_manifest.json';files.discard(manifest)
    hashes={str(path.relative_to(ROOT)):digest(path) for path in sorted(files)}
    write_json(manifest,dict(scope='Current-source supplement overlay; existing checkout required for full frozen-file audit.',
        files=hashes,file_count=len(hashes),self_hash_omitted=True))
    archive=ROOT/'revision_artifacts/e1_current_materials_20261017.tar.gz'
    with tarfile.open(str(archive),'w:gz',dereference=True) as bundle:
        for path in sorted(files|{manifest}):bundle.add(str(path),arcname=str(path.relative_to(ROOT)),recursive=False)
    checked=0
    with tarfile.open(str(archive),'r:gz') as bundle:
        members={m.name:m for m in bundle.getmembers()}
        if len(members)!=len(hashes)+1:raise ValueError('Unexpected archive member count')
        for name,expected in hashes.items():
            stream=bundle.extractfile(members[name]);h=hashlib.sha256()
            for block in iter(lambda:stream.read(1048576),b''):h.update(block)
            if h.hexdigest()!=expected:raise ValueError('Archive corruption: '+name)
            checked+=1
    result=dict(archive=str(archive.relative_to(ROOT)),bytes=archive.stat().st_size,
        sha256=digest(archive),files_verified=checked,whole_e1_complete=False)
    write_json(archive.with_suffix('.audit.json'),result)
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
