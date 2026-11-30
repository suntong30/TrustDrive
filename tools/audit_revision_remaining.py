#!/usr/bin/env python3
"""Independently recompute supplemental statistics and verify evidence hashes."""
import csv
from collections import defaultdict
import json
import math
from pathlib import Path
import statistics as S
from run_tfm_probe import ROOT,digest


def main():
    out=ROOT/'revision_artifacts/revision_remaining_20261017/report'
    artifacts=json.loads((out/'artifact_manifest.json').read_text())
    for name,h in artifacts.items():assert digest(out/name)==h,name
    inputs=json.loads((out/'input_manifest.json').read_text())
    for name,h in inputs.items():assert digest(Path(name))==h,name
    with (out/'variance_samples.csv').open() as f:samples=list(csv.DictReader(f))
    groups=defaultdict(lambda:defaultdict(list))
    for row in samples:
        assert 'runtime_v1/' not in row['source']
        groups[row['family'],row['name'],row['variant']][int(row['repeat'])].append(float(row['value']))
    stats=json.loads((out/'variance_all.json').read_text());assert len(groups)==len(stats)
    for row in stats:
        selected=groups[row['family'],row['name'],row['variant']];assert set(selected)=={1,2,3}
        means=[S.mean(selected[k]) for k in [1,2,3]];flat=[x for k in [1,2,3] for x in selected[k]]
        mean=S.mean(means);sd=S.stdev(means);half=4.302652729911275*sd/math.sqrt(3)
        for key,value in dict(mean=mean,repeat_mean_sd=sd,ci95_low=mean-half,ci95_high=mean+half,sample_sd=S.stdev(flat)).items():
            assert math.isclose(row[key],value,rel_tol=1e-10,abs_tol=1e-12),(row['name'],key)
        assert row['observations']==len(flat)
        if row['family']=='ablation_batching':assert row['calls']==100*len(flat) and row['call_sd'] is None
        else:assert row['calls']==len(flat)
    total=0;helpers=0
    for folder,script in [('camera_pair_v1','run_revision_matched_models.py'),('sensor_pairs_v1','run_revision_matched_models.py'),('runtime_v2','run_revision_runtime_supplement.py')]:
        m=json.loads((out.parent/folder/'manifest.json').read_text())
        assert m['restored'] and 'error' not in m and m['runner_sha256']==digest(ROOT/'tools'/script)
        total+=len(m['rows'])
        for r in m['rows']:
            assert digest(out.parent/folder/r['evidence'])==r['sha256']
            if r.get('category')=='helper':
                helpers+=1
                if r['variant']=='secure' and r['case'].startswith('helper_begin'):
                    setup=r['trusted_fixture_setup'];assert setup['spu_ram_permission']&16 and r['request'].get('value',0)==0
    assert total==4812 and helpers==372
    summary=json.loads((out/'summary.json').read_text());assert summary['all_campaigns_completed'] and summary['frozen_files_unchanged']==978
    result=dict(passed=True,material_files=len(artifacts),input_files=len(inputs),statistics_recomputed=len(stats),
        timing_observations=len(samples),formal_MCU_calls=total,helper_observations=helpers,
        excluded_failed_pilot_preserved=True,runner_sources_match_recordings=True,
        frozen_implementation_files_unchanged=978,auditor_sha256=digest(Path(__file__)))
    (out/'audit.json').write_text(json.dumps(result,indent=2,sort_keys=True)+'\n');print(json.dumps(result,indent=2))

if __name__=='__main__':main()
