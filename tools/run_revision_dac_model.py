#!/usr/bin/env python3
"""Run unchanged RIOT MCP47xx source and a trace-derived, restricted DAC emitter.

Host digital-contract experiment only; no analog or TrustZone deployment claim.
Every reported observation is retained in CSV/JSON. Run in a fresh output folder.
"""
import argparse
import csv
import ctypes as C
import hashlib
import json
import math
from pathlib import Path
import platform
import shutil
import statistics
import subprocess
import time

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / 'revision_experiments/dac_model'
RIOT_SOURCE = ROOT / 'third_party/riot_mcp47xx'

def digest(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def dump(p, value):
    Path(p).write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')

def stats(values):
    n = len(values); mean = statistics.mean(values)
    sd = statistics.stdev(values) if n > 1 else None
    t = {3: 4.3026527299, 30: 2.0452296421}.get(n)
    half = t * sd / math.sqrt(n) if t else None
    return dict(n=n, mean=mean, sd=sd, ci95_low=mean-half if half is not None else None,
                ci95_high=mean+half if half is not None else None)

class Entry(C.Structure):
    _fields_ = [(n, C.c_uint32) for n in ('read', 'length', 'data', 'result')]

def load(path):
    lib = C.CDLL(str(path))
    lib.fixture_reset.argtypes = [C.c_uint]*7
    lib.fixture_original.argtypes = [C.c_uint, C.c_uint16]
    lib.fixture_trace.restype = C.POINTER(Entry)
    for n in ('code', 'power', 'output', 'cached', 'errors', 'polls', 'trace_count'):
        getattr(lib, 'fixture_'+n).restype = C.c_uint
    return lib

def reset(lib, initial=0, pd=0, dc=0, busy=0, fail_at=0, kind=0, delay=0):
    lib.fixture_reset(initial, pd, dc, busy, fail_at, kind, delay)
    if hasattr(lib, 'dac_reset'): lib.dac_reset(initial << 4)

def trace(lib):
    entries = []
    for i in range(lib.fixture_trace_count()):
        e = lib.fixture_trace()[i]
        entries.append(dict(read=e.read, length=e.length,
                           bytes=[(e.data >> (8*j)) & 255 for j in range(3)],
                           result=C.c_int32(e.result).value))
    return entries

def identify_and_record(lib):
    rows=[]
    for value in [0] + [1 << b for b in range(16)]:
        reset(lib); lib.fixture_original(2, value)
        rows.append(dict(operation='set', value=value, trace=trace(lib)))
    for op, name in [(3,'get'), (4,'poweroff'), (5,'poweron')]:
        reset(lib, initial=0xabc); lib.fixture_original(op, 0)
        rows.append(dict(operation=name, value=0xabc0, trace=trace(lib)))
    return rows

def infer(rows):
    writes = [r for r in rows if r['operation']=='set']
    if len(writes)!=17: raise ValueError('Need zero plus each input bit')
    for r in rows:
        if len(r['trace'])!=1 or r['trace'][0]['length']!=3 or r['trace'][0]['result']:
            raise ValueError('Unsupported transaction or failed observation')
    base = writes[0]['trace'][0]['bytes']
    mapping=[]
    for row in writes[1:]:
        delta=[a ^ b for a,b in zip(base,row['trace'][0]['bytes'])]
        if sum(bin(v).count('1') for v in delta)!=1:
            raise ValueError('Write binding is not an independent one-bit projection')
        mapping.append(delta)
    # Each output bit may depend on at most one input bit.
    for j in range(3):
        bits=[d[j] for d in mapping if d[j]]
        if len(set(bits))!=len(bits): raise ValueError('Overlapping byte bindings')
    modes={r['operation']:r['trace'][0] for r in rows if r['operation']!='set'}
    if not modes['get']['read'] or any(modes[n]['read'] for n in ['poweroff','poweron']):
        raise ValueError('Unexpected bus directions')
    return dict(base=base, bit_deltas=mapping,
                poweroff_command=modes['poweroff']['bytes'][0],
                poweron_command=modes['poweron']['bytes'][0])

def emit(ir):
    lines=['/* Generated from captured RIOT MCP4725 I2C transactions. */',
           '#include <stdint.h>', '#include <stddef.h>',
           'extern int dac_io(unsigned, uint8_t *, size_t, unsigned);',
           'static uint16_t cached;',
           'void dac_reset(uint16_t v) { cached = v; }',
           'int dac_call(unsigned op, uint16_t value, uint16_t *out)', '{',
           '    if (op < 2 || op > 5 || (op == 3 && !out)) return -22;',
           '    if (out) *out = 0;',
           '    if (op >= 4) value = cached;',
           '    uint8_t b[3] = {%s};' % ','.join(str(v) for v in ir['base'])]
    for bit,deltas in enumerate(ir['bit_deltas']):
        for byte,delta in enumerate(deltas):
            if delta:
                lines.append('    if (value & %du) b[%d] ^= %du;' % (1<<bit,byte,delta))
    lines += ['    if (op == 4) b[0] = %du;' % ir['poweroff_command'],
              '    if (op == 5) b[0] = %du;' % ir['poweron_command'],
              '    int r = dac_io(op == 3, b, 3, 16);',
              '    if (r) return r == -110 ? -110 : -5;',
              '    if (op == 3) { *out = ((uint16_t)b[1] << 8) | (b[2] & 0xf0); cached = *out; }',
              '    if (op == 2) cached = value;', '    return 0;', '}']
    return '\n'.join(lines)+'\n'

def call(lib, op, value=0):
    result=C.c_uint16(0xbeef)
    status=lib.dac_call(op,value,C.byref(result))
    return status,result.value

def compile_lib(out, generated=None):
    target=out/('generated.so' if generated else 'original.so')
    command=['gcc','-std=gnu11','-O2','-g','-fPIC','-shared','-Wall','-Wextra',
             '-I'+str(SOURCE/'shim'),'-I'+str(out/'sources'),
             str(out/'sources/mcp47xx.c'),str(SOURCE/'model.c')]
    if generated: command.append(str(generated))
    command += ['-o',str(target)]
    p=subprocess.run(command,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
    (out/(target.stem+'_build.log')).write_text(p.stdout)
    if p.returncode: raise RuntimeError(p.stdout)
    return target, command

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();out=args.output.resolve();out.mkdir(parents=True,exist_ok=False)
    (out/'sources').mkdir()
    for source in [RIOT_SOURCE/'mcp47xx.c',RIOT_SOURCE/'mcp47xx.h']:
        shutil.copy2(str(source),str(out/'sources'/source.name))
    original_path, command=compile_lib(out)
    original=load(original_path)
    recordings=[];record_times=[]
    for repeat in range(30):
        start=time.perf_counter();rows=identify_and_record(original);ir=infer(rows)
        record_times.append(time.perf_counter()-start);recordings.append(rows)
    assert all(r==recordings[0] for r in recordings)
    dump(out/'recordings.json',recordings)
    dump(out/'inferred_bindings.json',ir)
    source=emit(ir);(out/'generated_dac.c').write_text(source)
    generated_path,generated_command=compile_lib(out,out/'generated_dac.c')
    generated=load(generated_path)
    generated.dac_call.argtypes=[C.c_uint,C.c_uint16,C.POINTER(C.c_uint16)]
    generated.dac_reset.argtypes=[C.c_uint16]
    emission=[]
    for repeat in range(30):
        start=time.perf_counter();text=emit(infer(recordings[repeat]));assert text==source
        (out/'repeat_emission.c').write_text(text)
        emission.append(time.perf_counter()-start)
    # Full 16-bit domain, independent digital reference code=value//16.
    counts=dict(values=0,source_set_get=0,generated_set_get=0,power_cycles=0,trace_matches=0)
    with (out/'exhaustive.csv').open('w',newline='') as f:
        w=csv.writer(f);w.writerow(['input','expected_code','source_code','generated_code','source_read','generated_read','source_pd','generated_pd','passed'])
        for value in range(65536):
            reset(original);reset(generated)
            original.fixture_original(2,value);status,_=call(generated,2,value)
            a,b=original.fixture_code(),generated.fixture_code()
            assert status==0 and a==b==value//16
            original.fixture_original(3,0);status,v=call(generated,3)
            u=original.fixture_output();assert status==0 and u==v==(value//16)*16
            original.fixture_original(4,0);status,_=call(generated,4)
            p,q=original.fixture_power(),generated.fixture_power();assert status==0 and p==q==3
            original.fixture_original(5,0);status,_=call(generated,5)
            assert status==0 and original.fixture_power()==generated.fixture_power()==0
            assert original.fixture_code()==generated.fixture_code()==value//16
            assert not original.fixture_errors() and not generated.fixture_errors()
            # All four bus transactions must agree, including parameter bytes.
            assert trace(original)==trace(generated)
            for key in counts: counts[key]+=1
            w.writerow([value,value//16,a,b,u,v,p,q,1])
    failures=[]
    for op in range(7):
        for kind in [1,2,3]:
            for at in ([1,2] if op in [0,1] else [1]):
                reset(original,initial=0x123,fail_at=at,kind=kind)
                r=original.fixture_original(op,0xabc0)
                row=dict(operation=op,fault_kind=kind,fault_at=at,source_return=r,
                         source_api_void=op in [2,3,4,5],source_output=original.fixture_output(),
                         source_code=original.fixture_code(),source_trace=trace(original))
                if op in [2,3,4,5]:
                    reset(generated,initial=0x123,fail_at=at,kind=kind)
                    status,value=call(generated,op,0xabc0)
                    assert status==(-110 if kind==2 else -5) and value==0
                    assert generated.fixture_code()==0x123
                    row.update(generated_status=status,generated_output=value,generated_polls=generated.fixture_polls())
                failures.append(row)
    dump(out/'faults.json',failures)
    boundary=[]
    for delay in [0,14,15,16,1000]:
        for op in [2,3,4,5]:
            reset(generated,initial=0x123,delay=delay)
            status,value=call(generated,op,0xabc0)
            assert status==(0 if delay<16 else -110)
            assert generated.fixture_polls()<=16
            boundary.append(dict(op=op,delay=delay,status=status,polls=generated.fixture_polls()))
    for op in [0,1,6,7,0xffffffff]:
        reset(generated);status,value=call(generated,op)
        assert status==-22 and generated.fixture_trace_count()==0
        boundary.append(dict(op=op,status=status,invalid=True))
    reset(generated);assert generated.dac_call(3,0,None)==-22
    boundary.append(dict(op=3,status=-22,null_output=True))
    # Test the entire documented don't-care nibble rather than assuming zero.
    for dc in range(16):
        reset(original,initial=0xabc,dc=dc);original.fixture_original(3,0)
        reset(generated,initial=0xabc,dc=dc);status,value=call(generated,3)
        assert status==0 and value==0xabc0 and original.fixture_output()==0xabc0+dc
        boundary.append(dict(dont_care_bits=dc,source_output=original.fixture_output(),generated_output=value))
    # Busy EEPROM is explicitly outside contract, and is not silently 'passed'.
    reset(original,initial=0x123,busy=1);original.fixture_original(2,0xabc0)
    reset(generated,initial=0x123,busy=1);status,_=call(generated,2,0xabc0)
    assert status==0 and original.fixture_code()==generated.fixture_code()==0x123
    boundary.append(dict(unsupported='EEPROM busy',observed='Both write APIs complete without applying value; precondition required.',status=status))
    dump(out/'boundaries.json',boundary)
    # Regression mutations must be rejected by inference or independent oracle.
    mutant=json.loads(json.dumps(recordings[0]));mutant[1]['trace'][0]['bytes'][1]^=1
    rejected=False
    try: infer(mutant)
    except ValueError: rejected=True
    assert rejected
    # Compile and execute a byte-swap mutant; a different expected-code equation
    # must detect it. Preserve the mutant separately from the accepted emitter.
    mutant_dir=out/'byte_swap_mutant';mutant_dir.mkdir();(mutant_dir/'sources').mkdir()
    for p in (out/'sources').iterdir(): shutil.copy2(str(p),str(mutant_dir/'sources'/p.name))
    wrong=source.replace('    int r = dac_io(', '    uint8_t swap=b[1]; b[1]=b[2]; b[2]=swap;\n    int r = dac_io(')
    (mutant_dir/'mutant.c').write_text(wrong)
    mutant_path,_=compile_lib(mutant_dir,mutant_dir/'mutant.c')
    mutant_lib=load(mutant_path);mutant_lib.dac_call.argtypes=[C.c_uint,C.c_uint16,C.POINTER(C.c_uint16)]
    reset(mutant_lib);call(mutant_lib,2,0x1230)
    assert mutant_lib.fixture_code()!=0x123
    dump(out/'oracle_tests.json',dict(inconsistent_probe_rejected=True,byte_swap_detected=True,
                                    full_input_domain_checked=True,delayed_completion_boundary_checked=True))
    # Host timing only, including ctypes dispatch and the digital fixture.
    timings=[]
    for repeat in range(30):
        for variant,lib in ([('source',original),('generated',generated)] if repeat%2==0 else [('generated',generated),('source',original)]):
            for op in [2,3,4,5]:
                start=time.perf_counter()
                for i in range(200):
                    reset(lib,initial=0x123)
                    if variant=='source': lib.fixture_original(op,(i*317)&65535)
                    else: call(lib,op,(i*317)&65535)
                elapsed=(time.perf_counter()-start)*1e6/200
                timings.append(dict(repeat=repeat,variant=variant,operation=op,batch_calls=200,mean_host_us=elapsed))
    dump(out/'runtime_batches.json',timings)
    runtime=[]
    for variant in ['source','generated']:
        for op in [2,3,4,5]:
            values=[r['mean_host_us'] for r in timings if r['variant']==variant and r['operation']==op]
            runtime.append(dict(variant=variant,operation=op,unit='host microseconds per fixture-reset+call',statistics=stats(values)))
    dump(out/'offline_times.json',dict(record_and_infer_seconds=record_times,emit_and_write_seconds=emission))
    inputs={str(p):digest(p) for p in sorted(SOURCE.rglob('*')) if p.is_file()}
    inputs[str(Path(__file__).resolve())]=digest(__file__)
    for p in (out/'sources').iterdir(): inputs[str(p)]=digest(p)
    fixture_hashes=json.loads((ROOT/'artifact/inputs.json').read_text())['files']
    subject_files=['third_party/riot_mcp47xx/mcp47xx.c', 'third_party/riot_mcp47xx/mcp47xx.h']
    for p in subject_files:
        if digest(ROOT/p)!=fixture_hashes[p]:
            raise ValueError('Modified DAC source input: '+p)
    summary=dict(experiment_complete=True,evidence_class='host_execution_with_digital_peripheral_model',
        subject='unchanged RIOT MCP47xx source restricted to MCP4725',operations_generated=4,
        identified='Explicit API entry points, captured I2C boundary; not automatic whole-program discovery.',
        recorder='New I2C ABI interception fixture; not the frozen hybrid MMIO recorder.',
        oracle='Independent expected code=input//16 and read=(code<<4), bus-trace equality, PD state and failure outcome checks.',
        counts=counts,fault_cases=len(failures),boundary_cases=len(boundary),
        record_and_infer_seconds=stats(record_times),emit_and_write_seconds=stats(emission),
        runtime=runtime,generated_source_lines=len(source.splitlines()),generated_source_sha256=digest(out/'generated_dac.c'),
        model_source_lines=len((SOURCE/'model.c').read_text().splitlines()),
        manual_policy_lines=len((SOURCE/'contract.json').read_text().splitlines()),
        commands=[command,generated_command],platform=platform.platform(),python=platform.python_version(),
        compiler=subprocess.check_output(['gcc','--version']).decode().splitlines()[0],inputs=inputs,
        subject_files_verified=len(subject_files),physical_DAC_samples=0,secure_MCU_deployments=0,
        source_findings=['set/get/power APIs return void and cannot communicate I2C failure.',
                         'mcp47xx_init returns success after a failed poweroff write.',
                         'MCP4725 read passes through the low four dont-care bits without masking.',
                         'EEPROM-busy writes are ignored by the model; both APIs require no concurrent EEPROM programming.'],
        intentional_adapter_changes=['I/O errors return -5, poll-budget exhaustion returns -110; errors clear output.',
                                     'Read masks the four unspecified low bits; successful writes update the service cache.',
                                     'Guards and output bindings are manual runtime policy, not learned error-path synthesis.'],
        limits=['Digital register protocol only, no analog voltage/settling/accuracy claim.',
                'Host timings include fixture reset and ctypes; not sensor latency, secure IPC cost, or hardware speed.',
                'Only set/get/poweroff/poweron emitted; no init, EEPROM, other variants, IRQ or MMIO backend.',
                'Exhaustive input-domain validation is not whole-driver branch coverage.'])
    dump(out/'summary.json',summary)
    artifacts={p.name:digest(p) for p in out.iterdir() if p.is_file()}
    dump(out/'receipt.json',dict(artifacts=artifacts,source_pins=inputs))
    print(json.dumps(dict(output=str(out),counts=counts,fault_cases=len(failures),boundary_cases=len(boundary)),indent=2))

if __name__=='__main__': main()
