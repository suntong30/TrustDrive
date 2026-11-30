#!/usr/bin/env python3
"""Explicit post-capture contract audit, preserving the original 844 outcomes.

Manual source/binary reasoning with checked identities, not a whole-program
reachability proof. Absence from traces never supplies an exclusion rule.
"""
import argparse,csv,gzip,json,struct
from collections import Counter
from pathlib import Path
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware,base,CONDITIONS,make_scope
import model_spi_coverage_20261019 as S
M=S.M;ROOT=M.ROOT;BASE=ROOT/'revision_artifacts/spi_coverage_20261019'
RAW=ROOT/'revision_artifacts/extension_coverage_20261016'
SCOPE='mx25r6435f.native.jedec'

def readcsv(p):return list(csv.DictReader(p.open()))
def csvout(p,rows):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',type=Path,required=True)
    p.add_argument('--primary',default='formal_v1');p.add_argument('--repeat',default='formal_repeat_v1')
    args=p.parse_args();args.out.mkdir(parents=True,exist_ok=False)
    assert M.sha(M.ELF)==M.EXPECTED
    fw=Firmware(M.ELF)
    raw=[r for r in readcsv(RAW/'conditional_outcomes.csv') if r['operation']=='6']
    edges={(int(r['source'],16),int(r['destination'],16)):r for r in raw}
    spec=json.loads((RAW/'scope-op-6.json').read_text())['transactions'][0]
    selected,allowed,unresolved=make_scope(fw,spec)
    assert set(edges)==allowed and len(edges)==844 and len(unresolved)==14
    physical={e for e,r in edges.items() if r['observed']=='True'}
    assert len(physical)==100
    old_union=set()
    for path in sorted((RAW/'captures').glob('op-6-*.json')):
        capture=json.loads(path.read_text())
        old_union|={tuple(int(v,0) for v in e) for e in capture['details'][0]['observed_edges']}
    assert old_union==physical
    observed=set(physical);model=set();witness={};cases=[]
    manifests=[json.loads((BASE/d/'manifest.json').read_text()) for d in (args.primary,args.repeat)]
    for m in manifests:
        assert m['complete'] and m['elf_sha256']==M.EXPECTED and m['physical_validations_added']==0
        assert m['script_sha256']==M.sha(Path(S.__file__))
        assert m['base_script_sha256']==M.sha(Path(M.__file__))
        for name,digest in m['dependencies'].items():assert M.sha(ROOT/name)==digest
    assert len(manifests[0]['cases'])==len(manifests[1]['cases'])==23
    for a,b in zip(*[m['cases'] for m in manifests]):
        assert a['case']==b['case']
        name=a['case']['label'];paths=[BASE/d/name for d in (args.primary,args.repeat)]
        data=[]
        for row,path in zip((a,b),paths):
            assert row==json.loads((path/'result.json').read_text())
            assert row['complete'] and row['model_oracle_match'] and row['physical_validations_added']==0
            assert M.sha(path/'read.pc.gz')==row['trace_sha256']
            assert M.sha(path/'mmio.json.gz')==row['mmio_sha256']
            blob=gzip.open(str(path/'read.pc.gz'),'rb').read();data.append(blob)
            pcs=struct.unpack('<%dI'%(len(blob)//4),blob);seen=Counter()
            for x,y in zip(pcs,pcs[1:]):
                if 0xffffffff in (x,y):continue
                ins=fw.instructions.get(x)
                if ins and base(ins) in CONDITIONS and x not in fw.predicated:seen[(x,y)]+=1
            assert seen=={(int(e['source'],16),int(e['destination'],16)):e['count'] for e in row['edges']}
            if path==paths[0]:
                for e in set(seen)&allowed:
                    model.add(e);witness.setdefault(e,dict(case=name,trace=str((path/'read.pc.gz').relative_to(ROOT)),trace_sha256=row['trace_sha256']))
        assert data[0]==data[1]
        assert gzip.open(str(paths[0]/'mmio.json.gz'),'rb').read()==gzip.open(str(paths[1]/'mmio.json.gz'),'rb').read()
        cases.append(dict(case=name,result=a['result'],jedec_oracle_match=a['jedec_oracle_match'],instructions=a['instructions'],repeat_pc_and_mmio_identical=True))
    observed|=model

    # Binary anchors: immutable 1 MHz, mode 0/master/8-bit, GPIO P0.18 CS,
    # no HOLD/LOCK, wake absent, maximum chunk >=4, pin setup delegated to pinctrl.
    with M.ELF.open('rb') as f:
        elf=ELFFile(f);segments=[(s['p_vaddr'],s.data()) for s in elf.iter_segments() if s['p_type']=='PT_LOAD']
        symbols={s.name:s.entry for s in elf.get_section_by_name('.symtab').iter_symbols()}
        def mem(a,n):
            for start,data in segments:
                if start<=a and a+n<=start+len(data):return data[a-start:a-start+n]
            raise AssertionError(hex(a))
        assert mem(0x9718,24).hex()=='a494000040420f0000010000549400001200010000000000'
        assert mem(0x98f4,4)==struct.pack('<I',S.SPIM)
        assert mem(0x98f4+0x40,4)==b'\xff'*4
        assert int.from_bytes(mem(0x98f4+0x38,2),'little')>=4
        assert symbols['__static_thread_data_list_start']['st_value']==symbols['__static_thread_data_list_end']['st_value']
        assert elf.get_section(symbols['slice_ticks']['st_shndx'])['sh_type']=='SHT_NOBITS'
        assert not any(n in symbols for n in ('k_sched_time_slice_set','k_thread_time_slice_set'))
    excluded={};rules=[]
    def rule(name,pairs,reason):
        pairs=set(pairs)
        assert pairs<=allowed,(name,pairs-allowed)
        assert not pairs&observed,(name,'excludes executed edges',pairs&observed)
        for e in pairs:
            assert e not in excluded,(name,e)
            excluded[e]=(name,reason)
        rules.append(dict(rule=name,outcomes=len(pairs),reason=reason))
    def exact(name,text,reason):
        pairs=[tuple(int(x,16) for x in e.split('>')) for e in text.split()]
        rule(name,pairs,reason)
    def region(name,regions,reason):
        rule(name,[e for e in allowed if any(lo<=e[0]<hi for lo,hi in regions)],reason)
    region('prepared_configuration_and_absent_wake',[(0x154c,0x1568),(0x335c,0x33b8),
        (0x3678,0x378c),(0x3882,0x3894),(0x3978,0x3ab8),(0x4518,0x4580),
        (0x4580,0x459f),(0x4714,0x4785),(0x4c24,0x4d20),(0x4ed4,0x5364),
        (0x8e3e,0x8f86)],
        'Single prepared JEDEC transaction after successful prepare_spi; initialized/config pointer '
        'equals immutable flash.config at 0x971c. No reconfiguration or second transaction after '
        'failure in this scope. SPI_LOCK_ON/HOLD are clear; wake_pin is 0xffffffff. Thus configure, '
        'wake/GPIOTE and their pin helpers are unreachable. Timeout uninit remains included; '
        'skip_gpio_cfg is set by the immutable nrfx default configuration, so it never uninitializes pins.')
    # Exact constant division is a small, deterministic bit-vector subproblem.
    # The numerator is ((max remaining bytes * 8000 / 1000000)+200)*32768+999.
    # Remaining bytes are 0 or 4, so integer division contributes zero in both cases.
    d=S.Machine(dict(delivery='before_wait'),args.out/'constant_division')
    d.phase='read';quotient=d.invoke('0x1f4',[6554599,0,1000,0]);assert quotient==6554
    division={e for e in allowed if 0x1f4<=e[0]<0x4d0}
    div_seen=set(d.edges)&division
    assert len(div_seen)==8
    rule('constant_completion_timeout_division',division-div_seen,
         'For immutable 1 MHz four-byte buffers, remaining bytes are 0 or 4 and integer '
         '(bytes*8000)/1000000 is zero. Both numerator words and divisor words at 0x3844 '
         'are therefore exactly (6554599,0)/(1000,0). Original deterministic ARM division '
         'executes with these arguments and quotient 6554; other operand-dependent paths '
         'cannot occur. The formal model asserts these arguments at every measured call.')
    exact('fixed_transfer_shape',
        '0x3644>0x3882 0x366c>0x3678 0x3674>0x3678 0x3798>0x379a '
        '0x37a6>0x37aa 0x37c8>0x37cc 0x38c6>0x38d2 0x38ee>0x37ae 0x3900>0x37ce '
        '0x3572>0x3574 0x3584>0x359c 0x3588>0x359c 0x3592>0x3594 '
        '0x35a2>0x35ac 0x35b0>0x35ba 0x35e6>0x3614 0x35f6>0x3582 0x3600>0x3602 '
        '0x8ca6>0x8cb0 0x33c8>0x33ca 0x8cc2>0x8cfc 0x8cc6>0x8cfc '
        '0x8cde>0x8ce6 0x8ce4>0x8cfc',
        'td_spi_read creates one non-NULL 4-byte TX buffer on RAM stack and one 4-byte '
        'RX buffer at td_output in RAM. One chunk consumes both; no RAM bounce, absent buffer, '
        'zero-size buffer or additional chunk. CS is a valid P0.18 GPIO, configured pointer '
        'non-NULL, delay=0 and HOLD/LOCK clear. All calls use force=false. GPIO assertion '
        'failure, forced CS and unsupported buffer layouts are outside this immutable API.')
    exact('nrfx_fixed_initialized_async_configuration',
        '0x5432>0x5434 0x544e>0x5450 0x5452>0x5454 0x5452>0x5468 '
        '0x546c>0x546e 0x546e>0x5470 0x546e>0x5488 0x5486>0x548c 0x548a>0x548c '
        '0x54a4>0x54a6 0x54b0>0x54b2 0x54b0>0x54c6 0x54d0>0x5608 '
        '0x54d6>0x54e2 0x54f8>0x54fa 0x54fe>0x5500 0x54fe>0x5536 '
        '0x550a>0x5516 0x5514>0x5524 0x5518>0x553c 0x5522>0x5524 '
        '0x558a>0x55c8 0x5592>0x5594 0x559a>0x5594 0x559a>0x559c '
        '0x55ae>0x55b0 0x55b4>0x55b6 0x55b4>0x55de 0x55ca>0x55cc '
        '0x55ca>0x55f6 0x55d0>0x55c4 0x55d0>0x55d2 0x55d6>0x55d8 '
        '0x55d6>0x55f0 0x55e2>0x55e4 0x55e2>0x55ea '
        '0x35ca>0x35cc 0x3928>0x392a 0x5376>0x5378 0x539c>0x53b4 0x53cc>0x53ce '
        '0x5650>0x5652 0x566e>0x5670 0x5674>0x5676 0x5674>0x5696 0x567c>0x5686',
        'Prepared nrfx state is initialized, not busy; one caller and valid RAM buffers '
        'length 4 fit EasyDMA MAXCNT. Flags=0, callback=original event_handler, hardware SS '
        'not used, skip_gpio_cfg=true. No other caller or direct nrfx user changes this '
        'state. These facts exclude parameter/assert/busy failures, polling mode, repeated/held '
        'transfers and hardware-SS paths. END ISR runs only after start while in_progress=true; '
        'empty IRQ exits before this test. Stop delays/failure and late completion remain modeled.')
    exact('fixed_callback_buffers',
        '0x8d6c>0x8e14 0x8d84>0x8d98 0x8d88>0x8d98 0x8d8c>0x8d98 0x8d90>0x8d92 '
        '0x8d9c>0x8dc6 0x8da0>0x8dc6 0x8da6>0x8dfc 0x8dc8>0x8df2 '
        '0x8dcc>0x8df2 0x8dd2>0x8e08 0x8e00>0x8dc6 0x8e00>0x8e02 '
        '0x8e0c>0x8df2 0x8e0c>0x8e0e 0x385c>0x385e',
        'Original nrfx callback reports DONE with the unchanged requested buffer descriptor '
        '(not hardware AMOUNT). Nonzero chunk is exactly 4 and equals both remaining lengths; '
        'RX pointer equals original td_output, so no bounce copy or partial-chunk update. '
        'Zero chunk after timeout stays retained. A callback status -ETIMEDOUT requires '
        'main already observed the failed wait and set chunk_len=0, so it cannot be the '
        'first successful wait result tested at 0x385c in this single transaction.')
    exact('fixed_event_masks','0x8fea>0x9028 0x8fec>0x8fee 0x9002>0x9004 '
        '0x9008>0x900a 0x9008>0x9012 0x900a>0x900c 0x900a>0x9012 '
        '0x900c>0x900e 0x900c>0x9012',
        'Original ISR passes mask END=0x40 and a non-NULL descriptor; abort passes '
        'mask STOPPED=2 and NULL descriptor. END and STOPPED cannot both be selected '
        'in one invocation. ENDRX (0x110) is never selected. These mask-dependent '
        'outcomes are impossible even if the corresponding peripheral event latches.')
    exact('valid_kernel_locks','0x63c8>0x63ca 0x63fe>0x6400 0x6458>0x645a '
        '0x64b4>0x64b6 0x64ba>0x64bc 0x64ba>0x64d6 0x64ea>0x64ec 0x651a>0x651c '
        '0x6554>0x651c 0x6554>0x6556 0x65b6>0x65b8 0x65f2>0x65f4 '
        '0x6740>0x6742 0x6770>0x6772 0x6770>0x678a 0x6824>0x6826 0x687c>0x687e '
        '0x6ba8>0x6baa 0x6bd8>0x6bda 0x6e1a>0x6e1c 0x6e48>0x6e4a '
        '0x6e96>0x6e98 0x6eba>0x6ebc 0x6fc0>0x6fc2 0x6ff2>0x6ff4 '
        '0x78aa>0x78ac 0x78d8>0x78e8 0x79da>0x79dc 0x7a0c>0x7a0e '
        '0x7ada>0x7adc 0x7b64>0x7b66 0x7b9a>0x7b9c',
        'Valid initialized Zephyr kernel with single application caller, no thread abort '
        'or memory corruption. spinlocks are acquired/released by their owner with '
        'BASEPRI protecting shared state; no recursion on the same lock. Sem_take '
        'runs only in thread mode. Main/idle pointers are valid and main is not idle. '
        'These are invariant/assert failure paths, including the unreachable NO_WAIT '
        'unlock block; unavailable IRQ timing is not used as an exclusion.')
    exact('single_main_waiter','0x6374>0x6376 0x6420>0x6446 0x654a>0x654c '
        '0x6610>0x6612 0x6612>0x6614 0x6612>0x662e '
        '0x6734>0x675a 0x6766>0x6768 0x6768>0x676a 0x6768>0x676c '
        '0x676e>0x6770 0x678e>0x6790 0x678e>0x679a 0x6794>0x6796 '
        '0x6794>0x679a 0x6798>0x679a 0x6798>0x67a6 0x679c>0x67a4 '
        '0x680e>0x68ba 0x6812>0x68ba 0x6818>0x68ba 0x684a>0x6856 '
        '0x6860>0x6862 0x6860>0x6896 0x6864>0x6866 0x6864>0x6896 '
        '0x6874>0x6878 0x6876>0x6878 0x6898>0x684c 0x6898>0x689a '
        '0x68a2>0x68ae 0x68a8>0x68aa 0x68ac>0x68ae 0x68ac>0x68bc '
        '0x6e80>0x6e90 0x6fba>0x6fbc 0x6fc0>0x6fe2 '
        '0x9230>0x926c 0x9238>0x924e 0x924a>0x923a 0x924a>0x924c '
        '0x9250>0x923a 0x9250>0x9252 0x925c>0x9246 0x925c>0x925e '
        '0x9260>0x9246 0x9260>0x9262',
        'Only main can wait on completion; transfer lock has no competitor. Main is '
        'queued/current when removed, leaving idle; its valid wait queue is initially '
        'empty and its sole node non-NULL. Ready main has pending/timeout cleared and '
        'is inserted into an empty ready queue. Main/idle priorities 0/15, unlocked; '
        'both current main and idle remain possible. Reset follows timeout after main '
        'was removed from the wait queue. Completion wait is finite 6554 ticks; '
        'NO_WAIT/FOREVER and rescheduling another ready thread are impossible.')
    exact('no_time_slicing','0x7758>0x7780 0x775e>0x7760 0x776a>0x776c '
        '0x776a>0x7780 0x7770>0x7772 0x7770>0x7780 0x77b4>0x77b6',
        'Main/idle priorities are 0/15 with no scheduler lock. slice_ticks is zero '
        'BSS, with no time-slice setter in this ELF. Thus no slice timeout or later '
        'sliceability state checks are reachable.')
    exact('single_relative_completion_deadline','0x7938>0x793e '
        '0x794a>0x796a 0x7952>0x7954 0x7956>0x7958 0x7956>0x796a '
        '0x7988>0x798a 0x799a>0x798e 0x79ae>0x798e '
        '0x79d4>0x7b12 0x7a36>0x7a38 0x7a5a>0x7a5c 0x7a5a>0x7a60 '
        '0x7a72>0x7a96 0x7aa4>0x7aa6 0x7aa4>0x7af8 '
        '0x7abe>0x7ad4 0x7ac2>0x7ad4 0x7ac8>0x7ad4 '
        '0x7b04>0x7a74 0x7b04>0x7b06 0x3dd2>0x3de0',
        'No other application timers, sleeping main or timeslice at entry. The only '
        'inserted timeout is main completion, relative 6554 ticks, into an empty list. '
        'next_timeout is called after insertion with its sole non-NULL node and '
        'bounded delta, never INT_MAX overflow or -1. Active removal removes the '
        'sole last node. No SPI-closure helper executes from sys_clock_announce; '
        'the original RTC ISR runs for state but its full call stack is out of scope.')
    exact('fixed_irq_and_delay','0x156c>0x1588 0x1dc0>0x1dd6',
        'SPIM4 IRQ number is nonnegative 10; only abort polling calls arch_busy_wait '
        'with constant 1 us. Zero CS delay exits in z_impl_k_busy_wait before arch call.')
    region('unreachable_assert_formatting_and_bounce_copy',[(0x803c,0x8610),(0x92ba,0x92d4),(0x92e4,0x9394)],
        'All printf entry calls in the frozen direct closure are assert failure '
        'paths excluded by valid caller/kernel/configuration rules above. strnlen '
        'and integer-formatting helpers have no other reachable callers. memcpy '
        'is used only for RAM bounce buffers or reconfiguration, both absent here. '
        'Application printk outside the JEDEC transaction is not part of this scope.')
    # Preserve untested exclusive failures and unspecified timing states, even
    # if the narrow model cannot produce them. They remain in both denominators.
    # H = manual backward dependence on peripheral event/counter or on state
    # changed by their interrupt. Constants, buffer parameters and fixed masks
    # are not hardware-dependent; all classifications are exported per outcome.
    H={0x3854,0x385c,0x3928,0x3b1c,0x3b2a,0x3c4e,0x3c5e,0x3c6c,
       0x3caa,0x3cb0,0x3cc0,0x3df2,0x5646,0x641e,0x650e,0x7b8a,
       0x8d72,0x8f9e,0x8fe4,0x9042,0x904c}
    assert H<={e[0] for e in allowed},H-{e[0] for e in allowed}
    inventory=[];ex=[];added=[];left=[]
    for e,r in sorted(edges.items()):
        h=e[0] in H;x=excluded.get(e)
        basis=('RTC counter/deadline dependence' if 0x3b00<=e[0]<0x3e00 else
               'Peripheral completion/timeout changes semaphore or callback state' if e[0] in {0x3854,0x385c,0x3928,0x641e,0x650e,0x7b8a,0x8d72} else
               'SPIM event value or propagation into event/stop-loop return') if h else ''
        row=dict(scope=SCOPE,elf_sha256=M.EXPECTED,function=r['function'],source=hex(e[0]),destination=hex(e[1]),
            hardware_dependent=h,recorded=e in physical,model=e in model,contract_excluded=bool(x),
            hardware_dependency_basis=basis,
            exclusion_rule=x[0] if x else '',exclusion_reason=x[1] if x else '')
        inventory.append(row)
        if x:ex.append({k:row[k] for k in ['scope','elf_sha256','source','destination','function','hardware_dependent','exclusion_reason']})
        elif e not in observed:left.append(row)
        if e in model-physical:
            added.append(dict(scope=SCOPE,elf_sha256=M.EXPECTED,source=hex(e[0]),destination=hex(e[1]),hardware_dependent=h,evidence='M',**witness[e]))
    retained=allowed-set(excluded);hraw={e for e in allowed if e[0] in H};hret=hraw-set(excluded)
    summary=dict(scope=SCOPE,elf_sha256=M.EXPECTED,cases=len(cases),repeats=2,physical_recorded_observed=len(physical),
        model_observed=len(model),new_model_outcomes=len(model-physical),combined_observed=len(observed),
        raw_outcomes=len(allowed),excluded=len(excluded),retained=len(retained),coverage_percent=100*len(observed)/len(retained),
        h_raw=len(hraw),h_excluded=len(hraw-hret),h_recorded=len(hraw&physical),h_observed=len(hret&observed),h_retained=len(hret),
        h_percent=100*len(hret&observed)/len(hret),remaining=len(retained-observed),unresolved_transfers=len(unresolved),
        it_instructions_excluded=sum(base(fw.instructions[pc]).startswith('it') for pc in selected),new_physical_runs=0,
        audit_type='Post-capture manual source/binary contract audit; not automated feasibility proof',
        script_sha256=M.sha(Path(__file__)),model_sha256=M.sha(Path(S.__file__)),rules=rules,
        inputs={str(p.relative_to(ROOT)):M.sha(p) for p in
            [RAW/'conditional_outcomes.csv',RAW/'scope-op-6.json',BASE/args.primary/'manifest.json',BASE/args.repeat/'manifest.json']+
            sorted((BASE/'sources').glob('*'))},
        contract='One prepared, serialized 1 MHz mode-0 master 8-bit four-byte JEDEC-ID transaction; fixed GPIO CS; valid initialized kernel, main/idle only, no other timeout, no memory corruption. Peripheral timing/data faults retained. Reinitialization after failure and competing bus clients outside scope.')
    M.save(args.out/'summary.json',summary)
    csvout(args.out/'branch_outcomes.csv',inventory);csvout(args.out/'exclusions.csv',ex)
    csvout(args.out/'observations.csv',added);csvout(args.out/'cases.csv',cases)
    if left:csvout(args.out/'unobserved.csv',left)
    M.save(args.out/'division_argument_proof.json',dict(numerator=6554599,denominator=1000,quotient=quotient,allowed_edges=[[hex(a),hex(b)] for a,b in sorted(div_seen)]))
    print(json.dumps({k:v for k,v in summary.items() if k not in ('rules','contract')},indent=2))

if __name__=='__main__':main()
