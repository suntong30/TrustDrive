#!/usr/bin/env python3
"""Check material integrity, recompute all reported statistics, audit scope labels."""
import argparse
import csv
from collections import defaultdict
import hashlib
import json
import math
from pathlib import Path
import statistics
import subprocess

ROOT=Path(__file__).resolve().parents[1]
def digest(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def main():
    ap=argparse.ArgumentParser();ap.add_argument('directory',type=Path);args=ap.parse_args()
    out=args.directory.resolve()
    manifest=json.loads((out/'artifact_manifest.json').read_text())
    for name,h in manifest.items():assert digest(out/name)==h,name
    inputs=json.loads((out/'input_manifest.json').read_text())
    for path,h in inputs.items():assert digest(path)==h,path
    with (out/'variance_samples.csv').open() as f:samples=list(csv.DictReader(f))
    groups=defaultdict(lambda:defaultdict(list))
    for r in samples:groups[(r['family'],r['name'],r['variant'])][r['repeat']].append(float(r['value']))
    stats=json.loads((out/'variance_all.json').read_text())
    assert len(stats)==len(groups)
    for row in stats:
        selected=groups[(row['family'],row['name'],row['variant'])]
        means=[statistics.mean(values) for _,values in sorted(selected.items())]
        n=len(means);assert n==row['repeats']
        m=statistics.mean(means);sd=statistics.stdev(means)
        half={3:4.302652729911275,30:2.045229642132703}[n]*sd/math.sqrt(n)
        for actual,field in [(m,'mean'),(sd,'repeat_mean_sd'),(m-half,'ci95_low'),(m+half,'ci95_high')]:
            assert math.isclose(actual,row[field],rel_tol=1e-11,abs_tol=1e-12),(row['name'],field)
        assert sum(len(v) for v in selected.values())==row['observations']
        if row['family']=='dac_model_host':assert row['calls']==6000 and row['call_sd'] is None
    completion=json.loads((out/'completion.json').read_text())
    assert completion['review_groups_addressed']==8 and completion['work_packages_reported']==7
    assert not completion['physical_validation_is_gate'] and not completion['editable_manuscript_integrated']
    assert not completion['original_full_system_experiment_claim_verified']
    with (out/'coverage.csv').open() as f:coverage=list(csv.DictReader(f))
    assert len(coverage)==28
    for row in coverage:
        if row['scope'].startswith('capture.'):
            assert int(row['model_raw'])==78 and int(row['raw_outcomes'])==80
            assert int(row['physical_grounded_hardware_union'])==0
    # Contents must survive PDF rendering, not merely exist in source templates.
    pages={}
    for name,required in [('response_letter',['C%d.'%i for i in range(1,9)]),
                          ('manuscript_replacements',['65,536','97.5%','12/21','2.143%']),
                          ('figure_captions',['Figure 8 replacement','Figure 9 replacement','DAC host costs'])]:
        pdf=out/(name+'.pdf')
        text=subprocess.check_output(['pdftotext',str(pdf),'-']).decode('utf-8')
        for token in required:assert token in text,(name,token)
        info=subprocess.check_output(['pdfinfo',str(pdf)]).decode()
        pages[name]=int(next(line for line in info.splitlines() if line.startswith('Pages:')).split(':')[1])
    letter=(out/'response_letter.txt').read_text()
    assert 'deployed digitally modeled DAC service' in letter
    assert '120 paired' in letter and '23/40' in letter and 'advisory-helper' in letter
    assert completion['remaining_experiments_executed']
    assert '12/21 malformed' in letter and '7/15 nominal' in letter
    # The failure output is a real retained failed attempt, not erased data.
    failed=ROOT/'revision_artifacts/dac_model_20261017/run_v1'
    assert (failed/'exhaustive.csv').is_file() and not (failed/'summary.json').exists()
    result=dict(passed=True,input_files_checked=len(inputs),material_files_checked=len(manifest),
                statistics_recomputed=len(stats),variance_observations=len(samples),pdf_pages=pages,
                original_physical_claim_not_promoted=True,failed_DAC_trial_retained=True,
                frozen_implementation_files=completion['frozen_files_unchanged'],
                audit_script_sha256=digest(__file__))
    (out/'audit.json').write_text(json.dumps(result,indent=2,sort_keys=True)+'\n')
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
