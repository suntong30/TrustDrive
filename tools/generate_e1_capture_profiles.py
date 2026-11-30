#!/usr/bin/env python3
"""Generate explicit ROI contracts. This is not the original trace generator."""
import argparse
import hashlib
import json
from pathlib import Path

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def generate(root):
    spec=json.loads((root/'profiles.json').read_text())
    if (spec['schema']!=1 or spec['source_format']!='RGB565_big_endian_160x120' or
        spec['output_mode']!='center_crop_not_native_sensor_resolution'):
        raise ValueError('Unsupported capture contract')
    rows=spec['profiles']
    if [r['side'] for r in rows]!=[48,64]:
        raise ValueError('Expected explicit 48/64 ROI profiles')
    for r in rows:
        if not 0<r['max_samples']<=1000000 or not 0<r['timeout_us']<=0x7fffffff:
            raise ValueError('Unbounded contract')
    content=['/* Generated from profiles.json; manual capture helper, model evidence. */',
             '#ifndef E1_GENERATED_PROFILES_H','#define E1_GENERATED_PROFILES_H',
             '#include "capture.h"','#define E1_PROFILE_COUNT 2u',
             'static const struct e1_config e1_profiles[E1_PROFILE_COUNT] = {']
    # Edge/polarity must be supplied explicitly by a calibrated board backend.
    content += ['    {%du, %du, %du, 0, 1, 1},'%(r['side'],r['max_samples'],r['timeout_us']) for r in rows]
    content += ['};','#endif','']
    (root/'generated_profiles.h').write_text('\n'.join(content))
    record=dict(evidence_class=spec['evidence_class'],original_recorder_lineage=False,
                generation='Contract header emission; capture algorithm and fixtures are manually engineered.',
                generator_sha256=digest(Path(__file__)),input_sha256=digest(root/'profiles.json'),
                output_sha256=digest(root/'generated_profiles.h'),
                manual_sources={p.name:digest(p) for p in sorted(root.glob('*.[ch]')) if not p.name.startswith('generated')})
    (root/'generation.json').write_text(json.dumps(record,indent=2,sort_keys=True)+'\n')
    return record

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1]/'revision_experiments/e1_capture_bridge')
    print(json.dumps(generate(parser.parse_args().root),indent=2))
