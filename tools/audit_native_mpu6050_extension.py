#!/usr/bin/env python3
"""Post-capture, fixed-firmware branch audit and independent model-trace check.

This is a manual binary audit with checked anchors, not an automated feasibility
proof. Rules refer to the complete original 344-outcome closure. They never use
absence from a trace as the reason for excluding an outcome.
"""
import csv
from collections import Counter
import gzip
import hashlib
import json
from pathlib import Path
import struct
from elftools.elf.elffile import ELFFile
from trustdrive_edge_coverage import Firmware, CONDITIONS, base, target

ROOT=Path(__file__).resolve().parents[1]
ELF=ROOT/'proj/nrf5340dk/mpu6050_trustdrive/zephyr.elf'
EXPECTED='f9e5ec67c958f1a537ba4b36b83b6cfeaae4e1ffb8dc6b48559ea600843985f4'
BASE=ROOT/'revision_artifacts/mpu_native_model_20261019'
OUT=BASE/'audit_v1'
SCOPES=['mpu6050.native.default','mpu6050.native.policy_union']
PAPER=ROOT.parent/'sensys_revision_scoped_20261018'

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def save(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+'\n')
def readcsv(p):return list(csv.DictReader(p.open()))
def csvout(p,rows):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

# Explicit successor lists and explanations are specified before checking traces.
# A pair denotes the excluded successor, including branches in an unreachable block.
RULES=[
('fixed_pinctrl',[(0x269c,0x27f4),(0x26b0,0x27fa),(0x26e2,0x26e4),(0x26e2,0x27a0),
 (0x26f0,0x26e4),(0x26f0,0x26f2),(0x2708,0x26e4),(0x2708,0x270a),(0x2714,0x26e4),
 (0x2714,0x2716),(0x2732,0x26ee),(0x2736,0x26e4),(0x2796,0x26e4),(0x2796,0x2798),
 (0x279e,0x2716),(0x279e,0x27a0),(0x27ce,0x26e4),(0x27ce,0x27d0),
 (0x264e,0x265a),(0x423a,0x4246),(0x68dc,0x68ea),(0x696a,0x696c),(0x6976,0x6978)],
 'Recovery reapplies state ID 0 from the single immutable state at 0x7c94. Its two '
 'pin words are 0x00300022 and 0x002c0023: P1.02/P1.03, functions 12/11, drive 0. '
 'Both TBB entries reach the TWIM pin setup at 0x272c/0x2786. Other function '
 'dispatches, invalid drive/function, disconnected pins, P0 decode and failed state '
 'lookup are impossible. GPIO input values used by recovery remain unconstrained.'),
('unready_only_main',[(0x46e0,0x46ec),(0x46f8,0x46fa),(0x46fa,0x46fc),(0x46fa,0x46fe),
 (0x4700,0x4702),(0x4706,0x4708),(0x4706,0x4712),(0x470c,0x470e),(0x470c,0x4712),
 (0x4710,0x4712),(0x4710,0x471e),(0x4714,0x471c)],
 'Only main can pend on this serialized sample transaction. It is current and '
 'queued when removed, and is the only non-idle ready thread. Removal makes the '
 'valid circular ready queue empty, selecting idle, which differs from main. '
 'Noncurrent removal, an unqueued caller and additional ready threads are impossible.'),
('ready_only_main',[(0x4732,0x47a2),(0x4736,0x47a2),(0x473c,0x47a2),(0x4754,0x4760),
 (0x476a,0x476c),(0x476a,0x47a4),(0x476e,0x4770),(0x476e,0x47a4),(0x477e,0x4782),
 (0x4780,0x4782),(0x478a,0x4796),(0x4790,0x4792),(0x4794,0x4796),(0x4794,0x47ac),
 (0x47a6,0x4756),(0x47a6,0x47a8)],
 'The completion ISR readies only a dequeued main waiter. z_unpend_first_thread '
 'clears pending and aborts its timeout before ready_thread. No other thread can '
 'occupy the ready queue, so main is inserted into an empty queue and becomes its '
 'valid head. Current is either idle or the now-unpended main; both have priority '
 '0..15 and scheduler lock zero. Both current==main and current==idle remain allowed.'),
('single_waiter',[(0x70be,0x70fa),(0x70c6,0x70dc),(0x70d8,0x70c8),(0x70d8,0x70da),
 (0x70de,0x70c8),(0x70de,0x70e0),(0x70ea,0x70d4),(0x70ea,0x70ec),
 (0x70ee,0x70d4),(0x70ee,0x70f0)],
 'The sole main caller can block only on the non-NULL completion semaphore. '
 'Its wait queue is empty until main is inserted. The transfer lock has no '
 'competing caller. NULL queues and priority insertion among other waiters '
 'cannot occur; completion and timeout races remain allowed.'),
('no_time_slicing',[(0x4c54,0x4c7c),(0x4c5a,0x4c5c),(0x4c66,0x4c68),(0x4c66,0x4c7c),
 (0x4c6c,0x4c6e),(0x4c6c,0x4c7c),(0x4cb0,0x4cb2)],
 'Main priority 0 and idle priority 15 have scheduler lock zero after boot. '
 'slice_ticks is zero-initialized BSS and no time-slice setter is linked. '
 'thread_is_sliceable therefore returns false at its slice_ticks test; the '
 'later priority/state predicates and addition of a slice timeout cannot execute.'),
('finite_completion_wait',[(0x4986,0x4996)],
 'The only blocking wait in the transaction is completion with ticks=0x4000 '
 '(high word zero at 0x24da/0x24de). The serialized transfer lock never blocks. '
 'The K_FOREVER bypass of timeout insertion cannot execute.'),
('single_relative_timeout',[(0x4e0e,0x4ece),(0x4e26,0x4e28),(0x4e48,0x4e4a),(0x4e48,0x4e4e),
 (0x4e66,0x4e84),(0x4e92,0x4e94),(0x4e92,0x4ed0),(0x4eb0,0x4ec6),(0x4eb4,0x4ec6),
 (0x4eba,0x4ec6),(0x4edc,0x4e68),(0x4edc,0x4ede)],
 'At this transaction entry main is running, its previous sleep is absent, '
 'there are no application timers or other threads, and time slicing is disabled. '
 'Only one relative completion timeout can be inserted. Its queue is empty before '
 'insertion and has exactly this node afterward. Absolute/forever arguments and '
 'insertion relative to another timeout are impossible. Insertion runs in main '
 'under BASEPRI; it is not called from sys_clock_announce, so announce_remaining=0.'),
('remove_sole_timeout',[(0x4d86,0x4da6),(0x4d8e,0x4d90),(0x4d92,0x4d94),(0x4d92,0x4da6)],
 'An active timeout is the main thread embedded completion timeout, a non-NULL '
 'sole node and hence the last node in the valid list. Inactive timeouts are '
 'rejected by z_abort_timeout before remove_timeout. No successor delta needs '
 'adjusting. Clock expiration and the completion ISR serialize their removals.'),
('bounded_next_timeout',[(0x4dd6,0x4dca),(0x4dea,0x4dca)],
 'A valid nonempty timeout list has a non-NULL head. Its sole relative '
 'completion deadline is at most 0x4000+1 ticks ahead, below INT_MAX. '
 'With the kernel clock monotonic, subtracting elapsed time cannot reach '
 'INT_MAX. Empty-list INT_MAX and expired-deadline zero remain retained.'),
('positive_recovery_delay',[(0x6fda,0x6fe0),(0x1c9c,0x1cb2)],
 'Within this transaction closure every nrfx_busy_wait is called by '
 'nrfx_twim_bus_recover with the constant 4 microseconds. Its two forwarding '
 'wrappers do not change that argument. Zero-delay early returns are impossible.'),
('reschedule_from_isr',[(0x49b2,0x49b4),(0x49bc,0x49be),(0x49bc,0x49c2)],
 'Within the transaction z_reschedule is reached by k_sem_give only when '
 'a waiter was unpended. Only the TWIM completion ISR can give the completion '
 'semaphore with a waiter. The main-thread transfer-lock give has no waiter '
 'and skips rescheduling. Thus IPSR!=0, while both saved BASEPRI keys are retained. '
 'Unrelated startup z_sched_start is outside this transaction.'),
('non_strict_compare',[(0x2da0,0x2db2),(0x2db0,0x2db2)],
 'All compare_set calls in this transaction come from sys_clock_set_timeout, '
 'which puts zero in the strict byte at stack+8 (0x2f9a,0x2fa0). Strict-error '
 'successors are unreachable. Counter overflow, late compare, error, equality '
 'and exclusive-monitor retries remain unconstrained.'),
('clock_timeout_not_forever',[(0x2f70,0x2f7e)],
 'The transaction calls sys_clock_set_timeout from z_add_timeout with the '
 'next_timeout result. That function returns a nonnegative bounded deadline '
 'or INT_MAX for an empty list, never -1. The unrelated clock-announce caller '
 'is outside the frozen direct-callee transaction closure.')]

def main():
    assert sha(ELF)==EXPECTED
    OUT.mkdir(exist_ok=False)
    fw=Firmware(ELF)
    with ELF.open('rb') as f:
        elf=ELFFile(f)
        symbols={s.name:dict(s.entry) for s in elf.get_section_by_name('.symtab').iter_symbols()}
        segments=[(s['p_vaddr'],s.data()) for s in elf.iter_segments() if s['p_type']=='PT_LOAD']
        def memory(addr,n):
            for start,data in segments:
                if start<=addr and addr+n<=start+len(data):return data[addr-start:addr-start+n]
            raise AssertionError(hex(addr))
        assert memory(0x7c88,12).hex()=='00900050947c000001000000'
        assert memory(0x7c94,8).hex()=='9c7c000002000000'
        assert memory(0x7c9c,8).hex()=='2200300023002c00'
        # TBB index = function bits; the two constant dispatches are checked.
        assert [0x26b8+2*memory(0x26b8+i,1)[0] for i in (12,11)]==[0x2786,0x272c]
        assert symbols['__static_thread_data_list_start']['st_value']==symbols['__static_thread_data_list_end']['st_value']==0x78dc
        assert symbols['slice_ticks']['st_value']==0x20000438
        assert elf.get_section(symbols['slice_ticks']['st_shndx'])['sh_type']=='SHT_NOBITS'
        assert not any(n in symbols for n in ('k_sched_time_slice_set','k_thread_time_slice_set'))
    def calls(name):
        dest=fw.resolve(name)
        return sorted(a for a,i in fw.instructions.items() if base(i) in ('b','bl','blx') and target(i)==dest)
    assert calls('z_setup_new_thread')==[0x43fe,0x4494,0x455e]
    assert calls('k_sched_lock')==[0x43b0] and calls('k_sched_unlock')==[0x43bc]
    assert calls('compare_set')==[0x2e6a,0x2faa]
    assert calls('z_reschedule')==[0x45ec,0x4a02]
    anchors={0x24da:'mov.w r2, #0x4000',0x24de:'movs r3, #0',0x2576:'movs r1, #0',
      0x257a:'bl #0x68d0',0x43bc:'bl #0x4a5c',0x43c0:'bl #0xe68',
      0x446c:'movs r2, #0xf',0x4548:'movs r3, #1',0x4550:'strd r4, r3, [sp, #0xc]',
      0x44de:'movs r4, #0',0x468a:'strb r6, [r0, #0xf]',0x466a:'movs r6, #0',
      0x4c5a:'cbz r3, #0x4c76',0x4e18:'msr basepri_max, r3',0x2f9a:'movs r0, #0',
      0x2fa0:'strd r0, r0, [sp, #4]',0x2faa:'bl #0x2ce4'}
    for pc,text in anchors.items():
        i=fw.instructions[pc];assert i.mnemonic+' '+i.op_str==text,(hex(pc),text)
    for pc in (0x42a0,0x42cc,0x42d8,0x42f4,0x4300):
        assert fw.instructions[pc].mnemonic+' '+fw.instructions[pc].op_str=='movs r0, #4'

    inventory=ROOT/'revision_artifacts/e1_coverage_complete_20261017/branch_outcomes.csv'
    raw=readcsv(inventory);idx={(r['scope'],r['source'],r['destination']):r for r in raw}
    # Snapshot is taken before adding these rules to the paper's derived evidence.
    prior_path=PAPER/'build/pre_native_all85_20261019/evidence/coverage_contract_exclusions.csv'
    prior=readcsv(prior_path)
    old={(r['scope'],r['source'],r['destination']) for r in prior}
    observed={};case_checks=[]
    primary=json.loads((BASE/'formal_v1/manifest.json').read_text())
    repeat=json.loads((BASE/'formal_repeat_v1/manifest.json').read_text())
    assert len(primary['cases'])==len(repeat['cases'])==13
    for manifest,folder in ((primary,'formal_v1'),(repeat,'formal_repeat_v1')):
        assert manifest['complete'] and manifest['elf_sha256']==EXPECTED
        assert manifest['script_sha256']==sha(ROOT/'tools/model_native_mpu6050_coverage.py')
        assert manifest['physical_validations_added']==0
        for c in manifest['cases']:
            path=BASE/folder/c['case']['label']/c['trace']
            assert sha(path)==c['trace_sha256']
            data=gzip.open(str(path),'rb').read()
            pcs=struct.unpack('<%dI'%(len(data)//4),data)
            edges=Counter()
            for a,b in zip(pcs,pcs[1:]):
                if 0xffffffff in (a,b):continue
                i=fw.instructions.get(a)
                if i is not None and base(i) in CONDITIONS and a not in fw.predicated:
                    assert b in (a+i.size,target(i)),(hex(a),hex(b))
                    edges[(hex(a),hex(b))]+=1
            claimed={(e['source'],e['destination']):e['count'] for e in c['edges']}
            assert edges==claimed and c['complete'] and not c['isa_compatibility']
            assert c['result']==(0 if c['case']['fault']=='normal' else -5)
            if c['result']==0:assert c['payload_oracle_match'] is True
            if folder=='formal_v1':
                for e in edges:observed.setdefault(e,(c['case']['label'],path))
                case_checks.append(dict(case=c['case']['label'],status=c['result'],
                    sample_oracle=c['payload_oracle_match'],pc_sha256=hashlib.sha256(data).hexdigest()))
            else:
                a=next(r for r in primary['cases'] if r['case']==c['case'])
                assert a['edges']==c['edges'] and a['irq_delivery']==c['irq_delivery']
                assert a['result']==c['result'] and a['payload_oracle_match']==c['payload_oracle_match']
                first=BASE/'formal_v1'/c['case']['label']
                assert gzip.open(str(first/c['trace']),'rb').read()==data
                assert gzip.open(str(first/'mmio.json.gz'),'rb').read()==gzip.open(str(path.parent/'mmio.json.gz'),'rb').read()
    exclusions=[];observations=[];summary=[];missing=[]
    for scope in SCOPES:
        rs=[r for r in raw if r['scope']==scope];assert len(rs)==344
        phys={(r['source'],r['destination']) for r in rs
              if r['recorded_hardware_grounded']=='True' or r['native_physical']=='True'}
        modeled={(r['source'],r['destination']) for r in rs if (r['source'],r['destination']) in observed}
        added=modeled-phys
        for a,b in sorted(added):
            r=idx[(scope,a,b)];case,path=observed[(a,b)]
            observations.append(dict(scope=scope,elf_sha256=EXPECTED,source=a,destination=b,
              hardware_dependent=r['hardware_dependent'],evidence='M',case=case,
              trace_sha256=sha(path),trace=str(path.relative_to(ROOT))))
        for rule,edges,reason in RULES:
            for a,b in edges:
                key=(scope,hex(a),hex(b));r=idx[key]
                assert key not in old and (hex(a),hex(b)) not in phys|modeled,key
                assert r['elf_sha256']==EXPECTED
                exclusions.append(dict(scope=scope,elf_sha256=EXPECTED,source=hex(a),destination=hex(b),
                    function=r['function'],hardware_dependent=r['hardware_dependent'],
                    exclusion_reason=rule+': '+reason))
        exc={(e['source'],e['destination']) for e in prior+exclusions if e['scope']==scope}
        assert len(exc)==77+sum(len(es) for _,es,_ in RULES)
        assert not exc&(phys|modeled)
        hset={(r['source'],r['destination']) for r in rs if r['hardware_dependent']=='True'}
        union=phys|modeled;retained=344-len(exc)
        summary.append(dict(scope=scope,raw=344,prior_excluded=77,additional_excluded=len(exc)-77,
          retained=retained,physical_recorded_observed=len(phys),model_observed=len(modeled),
          new_model_outcomes=len(added),combined_observed=len(union),
          all_percent=100*len(union)/retained,physical_only_percent=100*len(phys)/retained,
          h_observed=len(hset&union),h_retained=len(hset-exc),
          h_physical_only=len(hset&phys),evidence='P+M'))
        missing.extend(dict(scope=scope,source=r['source'],destination=r['destination'],
          function=r['function'],hardware_dependent=r['hardware_dependent']) for r in rs
          if (r['source'],r['destination']) not in exc|union)
    assert len({(r['scope'],r['source'],r['destination']) for r in exclusions})==len(exclusions)
    assumptions=[dict(scope_group='MPU6050 native default and policy union',
      contract_id='fixed_native_firmware_support',assumption_id=i+1,assumption=t) for i,t in enumerate([
      'Exact ELF f9e5ec67...; post-initialization sample-fetch transaction, no dynamic reconfiguration or corruption of descriptors, queues or thread state.',
      'Main and idle are the only threads. Main priority 0, idle priority 15; scheduler locks zero during the sample read. Static-thread section is empty.',
      'Single serialized MPU6050 caller. Transfer lock is uncontended; completion semaphore has at most the main waiter.',
      'Time slicing disabled (slice_ticks=0, setters absent). No application timers or unrelated timeout owners during the sample read.',
      'The sole pending deadline is relative completion, 0x4000 ticks; kernel time is monotonic. Valid circular queues and normal interrupt locking are assumed.',
      'Immutable pinctrl state ID 0: P1.02/P1.03, functions 12/11, drive 0; fixed nonzero 4-us recovery delays.',
      'Direct RTOS callees remain in the original 344-outcome closure. Asynchronous timer ISR/PendSV code outside the original scope is not added or removed.',
      'P+M is the edge-set union of existing physical/recorded witnesses and new model instructions on the SAME ELF. It is not new physical coverage.' ])]
    csvout(OUT/'exclusions.csv',exclusions);csvout(OUT/'observations.csv',observations)
    csvout(OUT/'assumptions.csv',assumptions);csvout(OUT/'unobserved.csv',missing)
    # Full function disassembly is saved so reviewers can inspect every rule's context.
    funcs={fw.owner(a) for _,es,_ in RULES for a,b in es}|{fw.owner(a) for a in anchors}
    with (OUT/'binary_context.txt').open('w') as f:
        for a in sorted(funcs):
            f.write('\n'+','.join(fw.functions[a]['names'])+'\n')
            for pc,i in sorted(fw.instructions.items()):
                if a<=pc<fw.functions[a]['end']:f.write('%08x %s %s\n'%(pc,i.mnemonic,i.op_str))
    save(OUT/'audit.json',dict(status='passed',elf_sha256=EXPECTED,
      inventory_sha256=sha(inventory),script_sha256=sha(Path(__file__)),
      campaign_manifest_sha256=sha(BASE/'formal_v1/manifest.json'),
      repeat_manifest_sha256=sha(BASE/'formal_repeat_v1/manifest.json'),
      anchors={hex(a):t for a,t in anchors.items()},
      rules=[dict(id=n,count=len(e),reason=t) for n,e,t in RULES],
      post_capture_manual_binary_audit=True,whole_program_feasibility_proof=False,
      physical_validations_added=0,no_observed_outcomes_excluded=True,
      model_traces_independently_recounted=True,repeat_pc_and_mmio_identical=True,
      cases=case_checks,summary=summary))
    print(json.dumps(summary,indent=2))

if __name__=='__main__':main()
