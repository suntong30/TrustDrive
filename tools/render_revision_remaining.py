#!/usr/bin/env python3
"""Render supplemental plots and an evidence-linked revision experiment report."""
import csv
import json
from pathlib import Path
import shutil
import sys
sys.path.insert(0,'/tmp/trustdrive-plot-deps')
sys.path.insert(0,'/tmp/e1_report_deps')
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
import numpy as np
from build_revision_response_package import text_pdf,digest,dump,write_csv
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'revision_artifacts/revision_remaining_20261017/report'


def main():
    summary=json.loads((OUT/'summary.json').read_text());stats=json.loads((OUT/'variance_all.json').read_text())
    def select(family,name,variant):return next(r for r in stats if (r['family'],r['name'],r['variant'])==(family,name,variant))
    def errors(rows,scale=1):return np.array([[r['mean']-r['ci95_low'] for r in rows],[r['ci95_high']-r['mean'] for r in rows]])*scale
    figdir=OUT/'figures';figdir.mkdir(exist_ok=True)
    plt.rcParams.update({'font.size':10,'pdf.fonttype':42,'svg.fonttype':'none'})
    def save(fig,name):
        for suffix in ['pdf','svg','png']:fig.savefig(str(figdir/(name+'.'+suffix)),dpi=180,bbox_inches='tight')
        plt.close(fig)
    fig,axes=plt.subplots(1,2,figsize=(11,4))
    sensors=['mpu9250','mma845x','mpl3115a2','mag3110','dht11']
    for j,variant in enumerate(['native','secure']):
        rows=[select('matched_sensor','timing:'+s+':normal_v0',variant) for s in sensors]
        axes[0].bar(np.arange(5)+(j-.5)*.36,[r['mean']/1000 for r in rows],.35,yerr=errors(rows,.001),capsize=3,label=variant)
        rows=[select('matched_camera','timing:roi%d_nominal'%n,variant) for n in [48,64]]
        axes[1].bar(np.arange(2)+(j-.5)*.36,[r['mean']/1000 for r in rows],.35,yerr=errors(rows,.001),capsize=3,label=variant)
    axes[0].set_xticks(range(5));axes[0].set_xticklabels(['MPU9250','MMA845X','MPL3115A2*','MAG3110','DHT11*'],rotation=18)
    axes[0].set_yscale('log');axes[0].set_title('Source init + read with MMIO transcripts')
    axes[0].set_ylabel('MCU time including model (ms, log scale)')
    axes[1].set_xticks([0,1]);axes[1].set_xticklabels(['48 x 48 ROI','64 x 64 ROI']);axes[1].set_title('Bounded capture with modeled DVP')
    axes[1].set_ylabel('MCU time including model (ms)')
    for ax in axes:ax.legend(frameon=False);ax.grid(axis='y',alpha=.2);ax.set_axisbelow(True)
    fig.text(.5,-.025,'95% t CI over 3 reset means. *Nominal vector 0 fails numerical checks. These are execution costs, not physical sampling rates.',ha='center',fontsize=9)
    fig.tight_layout();save(fig,'remaining_sensor_camera_pairs')
    fig,axes=plt.subplots(1,2,figsize=(11,4))
    for j,variant in enumerate(['native','secure']):
        rows=[select('runtime_DAC','generated_op%d'%op,variant) for op in range(2,6)]
        axes[0].bar(np.arange(4)+(j-.5)*.36,[r['mean'] for r in rows],.35,yerr=errors(rows),capsize=3,label=variant)
        rows=[select('runtime_stateful_growth','stateful_%d_ops'%n,variant) for n in range(1,5)]
        axes[1].errorbar(range(1,5),[r['mean'] for r in rows],yerr=errors(rows),capsize=4,marker='o',label=variant)
    axes[0].set_xticks(range(4));axes[0].set_xticklabels(['Set','Get','Power off','Power on']);axes[0].set_title('Emitted DAC operations on MCU')
    axes[1].set_xticks(range(1,5));axes[1].set_xlabel('Stateful operations inside one call');axes[1].set_title('Set / get / off / on sequence prefixes')
    for ax in axes:ax.set_ylabel('Call time with digital model (microseconds)');ax.grid(axis='y',alpha=.2);ax.legend(frameon=False)
    fig.text(.5,-.025,'90 timed calls per point, 3 warm resets. Same digital model and emitted source. No analog settling measurement.',ha='center',fontsize=9)
    fig.tight_layout();save(fig,'remaining_dac_pairs_growth')
    fig,axes=plt.subplots(1,2,figsize=(11,4))
    for j,variant in enumerate(['full_transaction_reset','snapshot']):
        rows=[select('ablation_snapshot',s+':prepare_s',variant) for s in sensors[:4]]
        axes[0].bar(np.arange(4)+(j-.5)*.36,[r['mean']*1000 for r in rows],.35,yerr=errors(rows,1000),capsize=3,label=variant.replace('_',' '))
    axes[0].set_xticks(range(4));axes[0].set_xticklabels([s.upper() for s in sensors[:4]],rotation=15)
    axes[0].set_ylabel('Host preparation time (ms)');axes[0].set_title('ARM transaction reset vs snapshot restore')
    with (OUT/'batching_counts.csv').open() as f:counts=list(csv.DictReader(f))
    for j,variant in enumerate(['immediate','batched']):
        rows=[next(r for r in counts if r['repeat']=='1' and r['variant']==variant and r['operation']==str(op)) for op in [0,5,6]]
        axes[1].bar(np.arange(3)+(j-.5)*.36,[int(r['flushes']) for r in rows],.35,label=variant)
    axes[1].set_xticks(range(3));axes[1].set_xticklabels(['MPU sample','ADC','SPI']);axes[1].set_ylabel('Queue flush invocations / transaction')
    axes[1].set_title('Identical transport writes: 19 / 22 / 9')
    for ax in axes:ax.legend(frameon=False,loc='upper left');ax.grid(axis='y',alpha=.2);ax.set_axisbelow(True)
    fig.text(.5,-.025,'Host components. Full t intervals are shown, including any lower bound below zero (n=3). Batching does not coalesce transport calls.',ha='center',fontsize=9)
    fig.tight_layout();save(fig,'remaining_component_ablations')
    ratios={}
    for side in [48,64]:
        n=select('matched_camera','timing:roi%d_nominal'%side,'native')['mean'];s=select('matched_camera','timing:roi%d_nominal'%side,'secure')['mean']
        ratios[side]=(n,s,(s/n-1)*100)
    with (OUT/'validation_cases.csv').open() as f:validation=list(csv.DictReader(f))
    checked=[r for r in validation if r['enabled']=='True'];skipped=[r for r in validation if r['enabled']=='False']
    source_correct='; '.join('%s %s: %d/%d'%(r['subject'],r['variant'],r['functional_pass'],r['observations']) for r in summary['nominal_correctness'])
    inventory=[]
    for dirname in ['revision_sensor_native','revision_runtime_supplement']:
        base=ROOT/'revision_experiments'/dirname
        common=json.loads((base/'native_comparison_contract.json').read_text())['common_sources'] if dirname=='revision_sensor_native' else {}
        for p in sorted(base.rglob('*')):
            if not p.is_file() or '__pycache__' in p.parts:continue
            rel=str(p.relative_to(base));source_copy=rel in common or (dirname=='revision_runtime_supplement' and rel.startswith('dac/'))
            inventory.append(dict(path=str(p.relative_to(ROOT)),category='pinned prior source/model copy' if source_copy else 'new manual experiment/service/glue',
                lines=len(p.read_text().splitlines()),sha256=digest(p)))
    for name in ['run_revision_matched_models.py','run_revision_runtime_supplement.py','run_revision_component_ablations.py','summarize_revision_remaining.py','render_revision_remaining.py','build_revision_completed_package.py']:
        p=ROOT/'tools'/name;inventory.append(dict(path=str(p.relative_to(ROOT)),category='new experiment/reporting tool',lines=len(p.read_text().splitlines()),sha256=digest(p)))
    write_csv(OUT/'engineering_inventory.csv',inventory)
    text='''Remaining revision experiments — completed supplement

SCOPE AND COMPLETION

The remaining experimental work has been executed in the user-authorized model/CPU scope. E2 SPI, E3 ADC, the original E5 code-growth study, and the IRQ/poll ablation retain their previous audited measurements. This supplement adds paired source-service execution, paired bounded capture, deployed digital-model DAC operations, stateful DAC sequences, a typed advisory-helper return interface, and snapshot/write-queue/validation interventions. These are actual executions with raw outputs and provenance. New adapters are explicitly separate from the frozen original implementation. Analog accuracy, optical behavior, arbitrary REE-helper mediation, and general original-system correctness are not claimed.

MATCHED SOURCE AND CAMERA EXECUTION

Five sensor subjects use identical archived driver/transport sources and MMIO transcript programs in native and TF-M services. The native variant replaces PSA transport with a direct-call memory shim. The measured interval includes source initialization, source read and transcript interpretation; it cannot be interpreted as a sensor sampling rate. Each nominal input vector has 10 timed calls per reset and three resets; all additional fault cases remain in the records. The 32768 Hz timer quantizes measurements to about 30.5 microseconds. There are {sensor_calls} additional calls. Numerical success counts over timed calls are: {correctness}. Failed outputs remain in cost tables and are not labeled successful samples.

Camera execution uses the same capture/fixture sources in both modes. All {camera_calls} calls pass status, length, pixel/hash, guard and output-clearing checks. Each profile/variant has 90 timed nominal calls over three resets. For 48x48 output, native/secure means are {c48n:.3f}/{c48s:.3f} ms ({c48p:.3f}% additional cost); for 64x64 they are {c64n:.3f}/{c64s:.3f} ms ({c64p:.3f}%). These values include model generation and software capture, not physical camera frame time. The old 6.35%/14.53% overhead claims are not reused.

DAC DEPLOYMENT AND STATEFUL OPERATIONS

The unchanged RIOT source, digital MCP4725 model, and previously emitted four-operation C program now execute as both native MCU code and a TF-M service. The campaign contains {runtime_calls} calls including helper tests. Each source/generated operation and stateful prefix has 90 timed calls per variant over three resets. The independent register oracle checks code, power mode, readback, trace length and wait counts. Fault tests retain source API failures to propagate transport errors, low-bit read discrepancies, and unsupported EEPROM-busy behavior. Generated operations return the tested bounded errors. These checks supplement the earlier exhaustive 65,536-input host campaign; they do not repeat it on physical analog hardware.

Set/get/off/on prefixes of lengths one through four retain DAC register/cache state inside a single service call. Their bus-call count, final state and latency are checked. This supplements the existing one-through-five MPU code-size experiment; it is not evidence for arbitrary persistent driver protocols.

MALICIOUS HELPER RETURNS

A new manual typed interface requests an advisory yield and accepts its reply through actual non-secure-to-secure IPC. Trusted debugger setup writes the model's ready flag in secure RAM before the transaction; the REE begin request cannot set it. Helper messages contain no trusted device data or timestamps. Wrong opcode/token, lengths, pointers, reserved fields and unsupported status values are rejected; replay after completion is rejected. A syntactically plausible false-ready hint cannot make the protected fixture ready or release output. Four accepted not-ready hints exhaust the attempt budget. Same-boot valid calls follow rejected messages. There are {helpers} helper-related observations, including {secure_helpers} through TF-M. Request-size tests also check that rejected calls do not write output.

The helper result applies only to this explicit advisory interface. The test fixture is a model, not authenticated hardware. Withholding a helper reply can still stall an application; an attempt budget is not a time deadline. A separate unchanged offline-oracle callback still accepts lying/stale observations, as reported previously. The original archived services did not implement this helper protocol, and their security results are not retroactively changed.

THREE ADDITIONAL COMPONENT INTERVENTIONS

Snapshot seeding: four unchanged ARM sensor ELFs, 120 paired comparisons over three fresh processes. Full transaction reset/initialization is compared with restoration of CPU context, all mapped RAM and controller-model state. Every pair has identical read instruction trace, returned bytes and final RAM hash. One-time seed construction and saved initialization instructions are separately recorded. Timings include emulator/Python/logging overhead. This is not the historical five-day full-system baseline and does not establish that a snapshot represents current physical device state.

Write batching: unchanged PendingWriteQueue runs immediate and recorded-barrier flushes on three actual recording traces. Write order and bytes match. Flush counts change from 19 to 6, 22 to 2 and 9 to 3 for MPU/ADC/SPI, but actual transport-write counts remain 19, 22 and 9 in both modes. Thus the implementation batches queue commits without coalescing the underlying transport calls. Thirty 100-transaction host batches per mode/workload are measured in each of three fresh processes; no artificial debug-link delay is inserted.

Validation: the same 40 candidate/callback cases are run with validation enabled and with its check skipped, in three fresh processes. Enabled validation accepts {accepted}/{checked} observations; skipping accepts {skipaccepted}/{skipped}. Transport failures and some invalid observations are rejected with validation; matching stale/lying values can still pass. Rejection counts are observations of the actual frozen oracle, not a proof of semantic feasibility. The existing matched IRQ/polling experiment supplies the fourth component ablation and remains a 2.143% slowdown for IRQ in that workload.

STATISTICS, PROVENANCE AND INTEGRATION

The supplement contains {stats} statistical rows and {samples} stored timing observations. Means and 95% Student-t intervals use three reset/process means; within-run SD and sample counts are separate. Host batch means are not individual-call samples. Same-board warm resets, fixed mode order within a subject, small repeat counts and timer resolution limit inference. Figures carry time units and explicit scope labels. No historical variance is invented.

Raw MCU memory, inputs, firmware/build snapshots, component traces, per-case checks, source hashes, and complete statistics remain in the accompanying directories. Application flash was freshly backed up and verified after restoration for every campaign. All 978 frozen implementation files remain unchanged. The engineering inventory counts new adapters, native shims, manifests and experiment tools separately from copied source. experiment_completion.csv maps E1-E7 to evidence; the new complete response packet incorporates this supplement. Editable manuscript integration and submission remain separate tasks because the manuscript source is absent from this workspace.
'''.format(sensor_calls=summary['campaigns']['sensor']['calls'],camera_calls=summary['campaigns']['camera']['calls'],runtime_calls=summary['campaigns']['runtime']['calls'],
        correctness=source_correct,c48n=ratios[48][0]/1000,c48s=ratios[48][1]/1000,c48p=ratios[48][2],c64n=ratios[64][0]/1000,c64s=ratios[64][1]/1000,c64p=ratios[64][2],
        helpers=summary['helper_observations'],secure_helpers=summary['helper_secure_observations'],accepted=sum(r['accepted']=='True' for r in checked),checked=len(checked),
        skipaccepted=sum(r['accepted']=='True' for r in skipped),skipped=len(skipped),stats=len(stats),samples=summary['variance_observations'])
    (OUT/'report.txt').write_text(text);text_pdf(OUT/'report.txt',OUT/'report.pdf','Remaining revision experiments')
    completion=[
        dict(实验='E1 覆盖率与 oracle',完成状态='沿用已审计报告',本轮补充='配对执行继续核对数值正确性',主要结果='28 个独立范围；失败结果保留'),
        dict(实验='E2 SPI',完成状态='已完成',本轮补充='复用已有完整流水线与重复测量',主要结果='每种执行模式 90 次'),
        dict(实验='E3 ADC',完成状态='已完成',本轮补充='复用内部 VDD 测量与重复实验',主要结果='每种执行模式 90 次'),
        dict(实验='E4 DAC',完成状态='本轮补齐部署',本轮补充='native/TF-M 四接口、故障、边界',主要结果='数字模型输入；每接口每模式 90 次计时'),
        dict(实验='E5 操作扩展',完成状态='已完成并补充',本轮补充='新增 DAC 1—4 步有状态序列',主要结果='保留 MPU 1—5 接口代码增长实验'),
        dict(实验='E6 攻击实验',完成状态='本轮补齐有限 helper 接口',本轮补充='typed advisory helper 伪造返回与恢复',主要结果='%d 次观察，其中 %d 次 TF-M'%(summary['helper_observations'],summary['helper_secure_observations'])),
        dict(实验='E7 性能与消融',完成状态='本轮补齐',本轮补充='五传感器/相机配对；snapshot/批量写/验证消融',主要结果='三轮独立重复；保留 IRQ/poll 对照和 GPIO/PWM 方差')]
    write_csv(OUT/'实验完成清单.csv',completion)
    (OUT/'先读我.txt').write_text('本轮补跑已经完成，按模型/CPU证据口径汇报。先看 report.pdf 和 experiment_completion.csv；性能表 variance_all.csv，数值正确性 nominal_correctness.csv，helper 攻击 helper_results.csv，三项消融见对应 CSV 和 figures/。\n所有失败观察均保留；完成实验不等于原实现全部正确。\n')
    inputs=json.loads((OUT/'input_manifest.json').read_text())
    for row in inventory:inputs[str(ROOT/row['path'])]=row['sha256']
    dump(OUT/'input_manifest.json',inputs)
    dump(OUT/'artifact_manifest.json',{str(p.relative_to(OUT)):digest(p) for p in sorted(OUT.rglob('*')) if p.is_file() and p.name not in ['artifact_manifest.json','audit.json']})
    print('Rendered report and three vector figure sets')

if __name__=='__main__':main()
