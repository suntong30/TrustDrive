#!/usr/bin/env python3
"""Build response-ready materials under the explicitly declared revision scope.

Recomputes retained variance from observations; keeps old measurements and
immutable evidence packages intact. Model and physical claims stay separate.
"""
import argparse
import csv
from collections import defaultdict
import hashlib
import html
import json
import math
from pathlib import Path
import re
import shutil
import statistics
import subprocess
import sys

ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/'revision_artifacts'
TEMPLATES=ROOT/'revision_experiments/revision_response_completed'
sys.path.insert(0,'/tmp/trustdrive-plot-deps')
sys.path.insert(0,'/tmp/e1_report_deps')
from run_extension_image import decode as decode_extensions
from run_irq_revision import decode as decode_irq
from run_onchip_pwm import decode as decode_pwm

def digest(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def dump(p,d): p.write_text(json.dumps(d,indent=2,sort_keys=True)+'\n')
def write_csv(p,rows):
    with p.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def summarize(groups):
    # Groups are reset-level samples, or host batches, never heterogeneous cases.
    values=[statistics.mean(g) for g in groups]
    n=len(values);assert n in [3,30],n
    m=statistics.mean(values);sd=statistics.stdev(values)
    half={3:4.302652729911275,30:2.045229642132703}[n]*sd/math.sqrt(n)
    all_values=[v for g in groups for v in g]
    return dict(repeats=n,calls=len(all_values),mean=m,repeat_mean_sd=sd,
                call_sd=statistics.stdev(all_values),ci95_low=m-half,ci95_high=m+half)

def text_pdf(source,target,title):
    from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
    from reportlab.lib.enums import TA_LEFT
    from reportlab.lib.pagesizes import A4
    from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Preformatted
    styles=getSampleStyleSheet()
    styles.add(ParagraphStyle(name='BodySmall',fontName='Times-Roman',fontSize=10.1,leading=13.2,spaceAfter=8))
    styles.add(ParagraphStyle(name='Minor',fontName='Helvetica-Bold',fontSize=10.8,leading=14,spaceBefore=9,spaceAfter=7,keepWithNext=True))
    flow=[Paragraph(html.escape(title),styles['Title']),Spacer(1,10)]
    paragraphs=source.read_text().split('\n\n')
    for i,p in enumerate(paragraphs):
        if i==0 and len(p)<150 and len(p.splitlines())==1:continue
        heading=bool(re.match(r'^C[1-8]\. ',p)) or (len(p)<140 and len(p.splitlines())==1 and p.split(' — ')[0].isupper())
        flow.append(Paragraph(html.escape(p).replace('\n','<br/>'),styles['Minor' if heading else 'BodySmall']))
    def footer(c,doc):
        c.setFont('Helvetica',8);c.drawString(42,25,'Revision materials | explicitly scoped evidence | 17 October 2026')
        c.drawRightString(A4[0]-42,25,str(doc.page))
    SimpleDocTemplate(str(target),pagesize=A4,leftMargin=42,rightMargin=42,topMargin=38,bottomMargin=42,
                      title=title,author='TrustDrive revision materials').build(flow,onFirstPage=footer,onLaterPages=footer)

def tex_escape(t):
    return ''.join({'\\':r'\textbackslash{}','&':r'\&','%':r'\%','$':r'\$','#':r'\#','_':r'\_',
                    '{':r'\{','}':r'\}','~':r'\textasciitilde{}','^':r'\textasciicircum{}',
                    '×':r'$\times$','–':'--','—':'---'}.get(c,c) for c in t)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--remaining',type=Path,required=True);args=ap.parse_args()
    out=args.output.resolve();out.mkdir(parents=True,exist_ok=True);(out/'figures').mkdir(exist_ok=True)
    inputs={}
    def pin(p,expected=None):
        p=Path(p);h=digest(p)
        if expected is not None: assert h==expected,str(p)
        inputs[str(p)]=h;return h
    def read(relative):
        p=Path(relative)
        if not p.is_absolute():p=BASE/p
        pin(p);return json.loads(p.read_text())
    def rows_csv(relative):
        p=BASE/relative;pin(p)
        with p.open() as f:return list(csv.DictReader(f))
    plan=ROOT.parent/'SenSys27-paper17-Revision-Plan.pdf'
    pin(plan,'08a30a56233caf2e6834b045cdf2c70ced6430d11b6870d63d96b2462a1b824b')
    pin(ROOT.parent/'sensys27-paper17 (4).pdf')
    coverage=read('e1_coverage_complete_20261017/coverage.json')
    coverage_summary=read('e1_coverage_complete_20261017/summary.json')
    assert len(coverage)==28 and coverage_summary['coverage_reporting_complete']
    ext=read('extensions/analysis_20261016_verified/summary.json')
    irq=read('irq/analysis_20261016_verified/summary.json')
    costs=read('extensions/recording_cost_20261016_30emit/summary.json')
    dac=read('dac_model_20261017/run_v2/summary.json')
    dac_audit=read('dac_model_20261017/run_v2/independent_audit.json')
    assert dac_audit['passed'] and dac['counts']['values']==65536
    for name,h in dac['inputs'].items():pin(name,h)
    for name,h in dac_audit['inputs'].items():pin(BASE/'dac_model_20261017/run_v2'/name,h)
    stats=[];samples=[]
    def add(family,name,variant,unit,groups,repeat_unit,evidence,source,details=''):
        d=dict(family=family,name=name,variant=variant,unit=unit,repeat_unit=repeat_unit,evidence=evidence,
               source=source,details=details,**summarize(groups))
        d['observations']=d['calls']
        d['sample_sd']=d['call_sd']
        if family=='dac_model_host':
            d['calls']=d['repeats']*200
            d['call_sd']=None  # Only batch means retained, not individual calls.
        elif family not in ['physical_io','irq_ablation','irq_cases','camera_model_cpu','pwm_native']:
            d['calls']=None
            d['call_sd']=None
        stats.append(d)
        for rep,g in enumerate(groups,1):
            for i,v in enumerate(g,1):samples.append(dict(family=family,name=name,variant=variant,repeat=rep,
                sample=i,value=v,unit=unit,source=source))
        return d
    # Physical runtime measurements: independently decode the retained raw RAM.
    for variant in ['native','secure']:
        directory=Path(ext[variant+'_directory']);meta=read(directory/'manifest.json')
        pin(directory.parent/'build.json',meta['build_sha256']);assert meta['restored']
        decoded=[]
        for r in meta['runs']:
            raw=Path(r['directory'])/'measurements.bin';pin(raw,r['ram_sha256'])
            actual=decode_extensions(raw.read_bytes(),meta['operations'])
            assert actual==r['decoded'] and actual['passed'];decoded.append(actual['rows'])
        for op,row in enumerate(ext['latency']):
            groups=[[x['elapsed_us'] for x in r if x['operation']==op] for r in decoded]
            d=add('physical_io',row['name'],variant,'us',groups,'MCU warm reset',
                  'physical peripheral + native/TF-M CPU',str(directory/'manifest.json'),
                  '30 calls/reset; 1 MHz TIMER1; powered peripheral retained; first calls retained')
            assert math.isclose(d['mean'],row[variant+'_mean_us'],rel_tol=1e-12)
            assert math.isclose(d['ci95_low'],row[variant+'_ci95_low_us'],rel_tol=1e-10)
    # IRQ/polling and every separately named IRQ fault case, including recovery.
    for variant,campaign in irq['campaigns'].items():
        directory=ROOT/campaign['directory'];meta=read(directory/'manifest.json')
        pin(directory.parent/'build.json',meta['build_sha256']);all_rows=[]
        for r in meta['runs']:
            raw=Path(r['directory'])/'measurements.bin';pin(raw,r['ram_sha256'])
            actual=decode_irq(raw.read_bytes(),meta['polling'],meta['stress'])
            assert actual==r['decoded'] and actual['passed'];all_rows.append(actual['rows'])
        count=meta['stress'] or 30
        groups=[[x['elapsed_us'] for x in rows if x['index']<count] for rows in all_rows]
        d=add('irq_ablation','MPU normal' if variant!='stress' else 'MPU repeated stress',variant,'us',groups,
              'MCU warm reset','physical MPU + revision TF-M backend',str(directory/'manifest.json'),
              'Fixed IRQ then polling order; no utilization or energy measurement')
        assert math.isclose(d['mean'],campaign['boot_means_us']['mean'],rel_tol=1e-12)
        if variant in ['irq','poll']:
            for name in sorted({x['name'] for rows in all_rows for x in rows}):
                groups=[[x['elapsed_us'] for x in rows if x['name']==name] for rows in all_rows]
                assert all(groups)
                add('irq_cases',name,variant,'us',groups,'MCU warm reset',
                    'physical controller; privileged injections labeled in source',str(directory/'manifest.json'))
    # Camera CPU timers (not the synthetic time recorded inside the model).
    camera=read('e1_capture_bridge_20261017/board_v1/manifest.json');assert camera['restored']
    camera_source='revision_artifacts/e1_capture_bridge_20261017/board_v1/manifest.json'
    for r in camera['rows']:
        pin(BASE/'e1_capture_bridge_20261017/board_v1'/r['evidence'],r['evidence_sha256'])
        assert r['passed'] and math.isclose(r['elapsed_us'],r['elapsed_cycles']*1e6/r['clock_hz'])
    for name in sorted({r['name'] for r in camera['rows']}):
        selected=[r for r in camera['rows'] if r['name']==name]
        groups=[[r['elapsed_us']/1000 for r in selected if r['repeat']==rep] for rep in range(1,4)]
        assert [len(g) for g in groups]==[1,1,1]
        add('camera_model_cpu',name,'bounded capture service','ms',groups,'MCU warm reset',
            'real MCU/PSA elapsed time; modeled DVP inputs',camera_source,
            '32.768 kHz elapsed timer; includes fixture and service; expected status '+str(selected[0]['expected_status']))
    # PWM is native digital output. Preserve even empirical zero-width intervals.
    pwm=read('onchip_pwm_analysis_20261017_verified/summary.json')
    meta=read(ROOT/pwm['native']/'manifest.json');rawboots=[]
    for r in meta['runs']:
        raw=ROOT/r['directory']/'measurements.bin';pin(raw,r['ram_sha256'])
        d=decode_pwm(raw.read_bytes());assert d['passed'];rawboots.append(d['rows'])
    for op in range(7):
        groups=[[x['api_us'] for x in rows if x['operation']==op] for rows in rawboots]
        add('pwm_native',pwm['statistics'][str(op)]['label'],'native digital pad','us',groups,'MCU warm reset',
            'physical digital GPIO/PWM; no motor or analog measurement',str(ROOT/pwm['native']/'manifest.json'),
            '16 MHz timer; 30 calls/reset; zero repeat SD does not mean zero physical uncertainty')
    captures=rows_csv('onchip_pwm_analysis_20261017_verified/captures.csv')
    for op in range(7):
        add('pwm_recording',pwm['statistics'][str(op)]['label'],'recorder','s',
            [[float(r['recording_seconds'])] for r in captures if int(r['operation'])==op],
            'paired recording','physical digital pad with hybrid recording',
            'revision_artifacts/onchip_pwm_analysis_20261017_verified/captures.csv')
    # Offline costs are separate from runtime and compilation.
    records=rows_csv('extensions/recording_cost_20261016_30emit/recording_repetitions.csv')
    emissions=rows_csv('extensions/recording_cost_20261016_30emit/emission_repetitions.csv')
    for op in range(7):
        add('recording',ext['latency'][op]['name'],'recorder','s',
            [[float(r['seconds'])] for r in records if int(r['operation'])==op],
            'paired recording','physical I/O recording; host wall time',
            'revision_artifacts/extensions/recording_cost_20261016_30emit/recording_repetitions.csv')
    for profile in costs['growth']+costs['additional_profiles']:
        label=profile['profile'];ops=list(range(int(label[4:]))) if label.startswith('mpu-') else {'adc':[5],'spi':[6],'all-seven':list(range(7))}[label]
        groups=[[sum(float(r['seconds']) for r in records if int(r['repetition'])==rep and int(r['operation']) in ops)] for rep in range(1,4)]
        add('growth_recording',label,'recorder sum','s',groups,'matched repeat across operations',
            'physical I/O recordings; summed host wall time',
            'revision_artifacts/extensions/recording_cost_20261016_30emit/recording_repetitions.csv')
        groups=[[float(r['seconds'])] for r in emissions if r['profile']==label]
        d=add('emission',label,'restricted emitter','s',groups,'fresh host process',
            'source recognition/emission; no compilation or hardware runtime',
            'revision_artifacts/extensions/recording_cost_20261016_30emit/emission_repetitions.csv')
        assert math.isclose(d['mean'],profile['emission_mean_s'],rel_tol=1e-12)
    symbolic=rows_csv('mpu6050_symbolic_analysis_20261016/cases.csv')
    for name in sorted({r['case'] for r in symbolic}):
        add('symbolic_recording',name,'bounded symbolic recorder','s',
            [[float(r['recording_elapsed_s'])] for r in symbolic if r['case']==name],
            'paired recording','physical validation; host wall time',
            'revision_artifacts/mpu6050_symbolic_analysis_20261016/cases.csv',
            'Includes process setup/debug; not isolated solver time or causal ablation')
    batches=read('dac_model_20261017/run_v2/runtime_batches.json')
    for variant in ['source','generated']:
        for op,label in [(2,'set'),(3,'get'),(4,'poweroff'),(5,'poweron')]:
            add('dac_model_host',label,variant,'us',[[r['mean_host_us']] for r in batches if r['variant']==variant and r['operation']==op],
                'host batch mean (200 calls)','host CPU + digital peripheral model',
                'revision_artifacts/dac_model_20261017/run_v2/runtime_batches.json',
                'Includes fixture reset and ctypes; alternating variant order; not device or secure IPC latency')
    offline=read('dac_model_20261017/run_v2/offline_times.json')
    for key,values in offline.items():
        add('dac_offline',key,'restricted model emitter','s',[[v] for v in values],
            'same-process repeated host pass','host digital-model pipeline',
            'revision_artifacts/dac_model_20261017/run_v2/offline_times.json')
    remaining=args.remaining.resolve()
    supplement=read(remaining/'summary.json');assert supplement['all_campaigns_completed']
    for path,h in read(remaining/'input_manifest.json').items():pin(path,h)
    stats.extend(read(remaining/'variance_all.json'))
    pin(remaining/'variance_samples.csv')
    with (remaining/'variance_samples.csv').open() as stream:
        samples.extend(dict(r,repeat=int(r['repeat']),sample=int(r['sample']),value=float(r['value'])) for r in csv.DictReader(stream))
    for name in ['summary.json','experiment_completion.csv','实验完成清单.csv','nominal_correctness.csv','batching_counts.csv','validation_cases.csv','snapshot_preparation.csv','helper_results.csv','report.pdf','report.txt','engineering_inventory.csv']:
        path=remaining/name;pin(path);shutil.copy2(str(path),str(out/('supplement_'+name)))
    for path in (remaining/'figures').glob('*'):
        pin(path);shutil.copy2(str(path),str(out/'figures'/path.name))
    write_csv(out/'variance_all.csv',stats);dump(out/'variance_all.json',stats)
    write_csv(out/'variance_samples.csv',samples)
    # Compact coverage front table; full definitions and counts stay alongside it.
    compact=[]
    for r in coverage:
        compact.append(dict(scope=r['scope'],raw_outcomes=r['raw_outcomes'],hardware_outcomes=r['hardware_outcomes'],
            physically_grounded_H=r['physical_grounded_hardware_union'],model_H=r['model_hardware'],
            native_CPU_model_H=r['native_model_hardware'],symbolic_selected_H=r['symbolic_selected_hardware'],
            symbolic_validated_H=r['symbolic_validated_hardware'],contract_exclusions_H=r['hardware_contract_excluded'],
            hardware_unvalidated_H=r['hardware_unvalidated_raw'],group=r['group']))
    write_csv(out/'coverage_compact.csv',compact)
    for name in ['coverage.csv','scopes.json','state_oracle_runtime.csv','branch_outcomes.csv','hardware_unvalidated_outcomes.csv','model_unobserved_outcomes.csv','E1_coverage_report.pdf']:
        p=BASE/'e1_coverage_complete_20261017'/name;pin(p);shutil.copy2(str(p),str(out/name))
    engineering=read('extensions/engineering_20261016/summary.json')
    write_csv(out/'engineering_inventory.csv',[dict(category=k,**v) for k,v in sorted(engineering['totals'].items())])
    write_csv(out/'operation_growth.csv',ext['growth'])
    # All reviewers' explicit commitments, with method changes visible.
    packages=[
      ('E1','C2','coverage/oracle/runtime','Coverage reporting completed; source failures and unsupported paths reported.',
       'coverage.csv; state_oracle_runtime.csv; E1_coverage_report.pdf',
       '28 scopes; model/CPU witnesses separate from physical validation; no whole-driver correctness claim'),
      ('E2','C5','SPI','Measured restricted backend: recording, validation, source emission, deployment and variance.',
       'variance_all.csv; engineering_inventory.csv','Explicit transaction markers; shared runtime/manual policy counted'),
      ('E3','C5','ADC','Measured restricted backend: recording, validation, source emission, deployment and variance.',
       'variance_all.csv; engineering_inventory.csv','Internal VDD only; no analog-accuracy claim'),
      ('E4','C5','DAC','Digital-model recording/emission plus native and TF-M deployment, faults and repeated timing completed.',
       '../dac_model_20261017/run_v2/summary.json; variance_all.csv',
       '65536 host values; four emitted APIs deployed on MCU with model; analog output outside scope'),
      ('E5','C5','multi-operation growth','One-to-five-operation code, shared runtime, policy, size, runtime and repeated offline costs reported.',
       'operation_growth.csv; variance_all.csv','MPU code growth plus 1..4 stateful DAC sequences; no universal driver-scaling claim'),
      ('E6','C6','adversarial behavior','Request/IRQ/status/MMIO/DMA results and actual oracle callback faults reported, including failures.',
       'security_matrix.csv; response_letter.txt','New typed advisory helper deployed and attacked; arbitrary REE data/time helpers unsupported'),
      ('E7','C7','variance and figures','All retained performance estimates have repeat count, mean, SD, CI and labeled new figures.',
       'variance_all.csv; figures/; claim_changes.csv','New native/secure sensor, camera, DAC pairs and three component interventions; no invented historical variance')]
    matrix=[dict(id=e,comments=c,experiment=t,status='executed_in_declared_scope',resolution=r,evidence=p,scope_change=l) for e,c,t,r,p,l in packages]
    write_csv(out/'experiment_matrix.csv',matrix);dump(out/'experiment_matrix.json',matrix)
    stages=[
      ('MPU6050 5 read-only APIs','Explicit entry/exit/output markers','Physical paired I/O captures','Native output/transfer and shape checks','Restricted polling wrappers','1350 growth calls; 450 calls in full 7-op comparison','Manual policy, runtime and TF-M glue counted','5 overlapping operations; not entire driver'),
      ('SPI JEDEC ID','Explicit entry/exit/output markers','3 paired physical captures','Identity bytes/shape/completion checks','Restricted wrapper','90 secure + 90 native calls','Manual controller runtime and policy counted','Identity read only'),
      ('ADC internal VDD','Explicit entry/exit/output markers','3 paired physical captures','Range/physical buffer/shape/completion checks','Restricted wrapper','90 secure + 90 native calls','Manual conversion/runtime policy counted','No analog calibration'),
      ('MCP4725 DAC 4 APIs','Explicit API markers','20 source I2C probes repeated 30 times','65536 input sequences + fault/boundary oracle','New digital-model restricted emitter','Native and TF-M calls with digital model','Model, shim, emitter, service, policy and tests counted','No analog result; new restricted generator lineage'),
      ('GPIO configure','Explicit ELF transaction and arguments','85 physical native/recorder pairs','Register and resource oracle','No new secure generation result','Native/debug conformance','Manual argument/history policy','Digital GPIO; no motor dynamics'),
      ('PWM output','Explicit ELF transaction and duty','21 paired physical captures','Digital pad waveform oracle','Frozen ADC/SPI recognizers reject this shape','630 native calls; 0 secure calls','Manual PWM/DMA/fixture policy','Supplement only; no longer treated as DAC')]
    for name in ['MPU9250','MMA845X','MPL3115A2','MAG3110','DHT11']:
        stages.append((name+' source service','Explicit archived init/read entry','Modeled MMIO transcripts','Trace and independent numerical oracle; failures retained',
            'Fixture input programs only; no original generator claim','Matched native/TF-M runs, three resets per variant, with modeled input',
            'Manual service/transport adapter','Source bugs and harness bounds retained'))
    stages += [
      ('Archived nRF/LPC camera APIs','Explicit API scopes','Modeled register/API traces','Format/register oracle','No successful original capture emission','ARM model; existing API probes unsupported','Manual model and ABI boundaries','Camera identity/provenance differs from claimed original capture'),
      ('New bounded DVP adapter','Explicit new function contract','Digital input frame model','Reference pixels, lengths, errors/deadlines','Contract header and fixture generation; manual algorithm','660 new paired MCU calls plus 246 earlier TF-M calls; ARM models on 2 ELFs','Manual capture algorithm and TF-M integration','No physical DVP/optical or original-generator claim')]
    stages.append(('Typed advisory helper','Explicit request/return schema','Trusted model setup in secure RAM; REE return mutations','Field checks, protected ready state, bounded attempts and recovery','Manual wrapper; no original helper synthesis claim','Native and actual TF-M handshake execution','Typed service, fixture and attack client counted','No arbitrary REE data/time trust; withheld replies can stall caller'))
    write_csv(out/'pipeline_stage_matrix.csv',[dict(subject=a,identification=b,recording=c,validation=d,synthesis=e,deployment=f,developer_input=g,limits=h) for a,b,c,d,e,f,g,h in stages])
    dac_inventory=[]
    for directory,category in [(ROOT/'revision_experiments/dac_model','manual model/shim/contract')]:
        for p in sorted(directory.rglob('*')):
            if p.is_file():dac_inventory.append(dict(path=str(p.relative_to(ROOT)),category=category,lines=len(p.read_text().splitlines()),sha256=pin(p)))
    for name,category in [('tools/run_revision_dac_model.py','recorder/emitter/evaluation tool; full file'),('tools/audit_revision_dac_model.py','independent audit and ARM build; full file')]:
        p=ROOT/name;dac_inventory.append(dict(path=name,category=category,lines=len(p.read_text().splitlines()),sha256=pin(p)))
    p=BASE/'dac_model_20261017/run_v2/generated_dac.c'
    dac_inventory.append(dict(path=str(p.relative_to(ROOT)),category='generated operation source',lines=len(p.read_text().splitlines()),sha256=pin(p)))
    write_csv(out/'dac_engineering_inventory.csv',dac_inventory)
    comments=[
      ('C1','A,C,D,E','ablation + LDR','Drop counterfactual effort and old performance advantage; publish measured internal ablation','Sections 1, 5.1-5.3, Fig. 9, Table 2, Conclusion'),
      ('C2','A,C,D,E','oracle + coverage','ELF/outcome denominator, observation provenance, symbolic results, state/runtime matrix and failures','Sections 3.4.4, 6.1; coverage appendix'),
      ('C3','A','security guarantee','Explicit release modes; plaintext disclosure not confidential; no cryptographic measurement claim','Abstract, Sections 1, 2, 6, Conclusion'),
      ('C4','A,C','placement','Rule/pseudocode with two limited choices; remove global minimizer','Section 3.4.1, Table 1'),
      ('C5','A,B,D,E','generality + growth','SPI/ADC measured, DAC modeled; counted manual work; unsupported pattern table','Sections 5.1, 5.3, 7'),
      ('C6','B,D,E','security/availability','Empirical outcomes; DMA and bus/side-channel limits; new typed advisory-helper attacks','Sections 6, 7'),
      ('C7','A,B,C,D','variance/figures/DHT','Repeated native/secure pairs and four component ablations; DHT arithmetic corrected','Section 5, Figures 8-9, Tables 2-3'),
      ('C8','B,E','background/example/clarity','Driverlet/LDR explanation, concrete MPU example, global legacy-claim audit','Sections 1-3, 8; full claim inventory')]
    write_csv(out/'review_comment_matrix.csv',[dict(comment=c,reviewers=r,topic=t,resolution=s,locations=l,material_status='draft_ready') for c,r,t,s,l in comments])
    patterns=[
      ('Bounded I2C register read','Measured for MPU; additional source models','Identified entry/output; secure controller ownership; guards','No complete driver or universal sensor correctness claim'),
      ('SPI identity','Measured restricted polling service','Fixed JEDEC transaction and manual controller runtime','Not general storage or full SPI driver'),
      ('ADC conversion','Measured internal VDD transaction','Manual SAADC setup/attribution and bounded conversion','No external analog calibration/linearity'),
      ('DAC volatile register operations','Digital model + deployed restricted service','MCP4725 contract; no concurrent EEPROM write','No analog output claim; model-driven secure DAC deployed'),
      ('GPIO/PWM','GPIO conformance; native PWM pad/timing','Defined pins/configuration and ownership','No physical motor response or secure PWM generation'),
      ('Bounded camera capture','New manual ARM/TF-M adapter under model','160x120 RGB565 DVP; 48/64 ROI; deadline/sample bound','No optical timing or original camera-generator lineage'),
      ('Finite controller DMA','Observed in supported controller transactions','Assigned memory/master; measured completion and transfer length','Does not imply continuous DMA stream support'),
      ('Continuous DMA / network / storage / USB state','Unsupported','Requires cross-transaction state and additional validation','No general synthesis claim'),
      ('Typed advisory-yield helper','Measured new manual TF-M interface','No REE device data/time; sequence/shape/status checks; secure fixture state','Attempt budget does not prevent withheld replies'),
      ('General REE-helper redirection','Unsupported in evaluated services','Needs an implemented typed interface and security evaluation','Offline callback test is not a runtime helper test'),
      ('Opaque/proprietary/deployed device','Conditional or unavailable','Hardware/debug access for physical validation, or explicit model scope','Model outcomes do not establish physical provenance'),
      ('Complex power management / IRQ races','Not generally supported','State ownership and race validation beyond tested suite','Fixed tests are not exhaustive race exploration')]
    write_csv(out/'supported_patterns.csv',[dict(pattern=p,status=s,conditions=c,limits=l) for p,s,c,l in patterns])
    security=[
      ('Non-secure MMIO','3/3 tested accesses fault','Platform enforcement in tested configuration','No universal device attribution proof','original_mpu_analysis_20261016_verified/summary.json'),
      ('Non-secure DMA','12/12 denied; canary unchanged; all fatal','Two masters, one secure RAM region','0 same-boot recovery; availability not guaranteed','onchip_dma_analysis_20261017/summary.json'),
      ('Malformed PSA input (archive)','12/21 accepted; over-read observed','Negative result','No blanket input-sanitization or memory-safety claim','original_mpu_analysis_20261016_verified/summary.json'),
      ('Missing/error IRQ (revision)','Timeout/abort/quarantine as recorded; 222 IRQ checks','Guarded revision backend','Privileged injections distinct from REE threats; arbitrary races not exhaustive','irq/analysis_20261016_verified/summary.json'),
      ('Repeated calls','3000/3000 stress calls complete checks','One bounded MPU operation','No universal availability or long-lived protocol guarantee','irq/analysis_20261016_verified/summary.json'),
      ('Offline callback','False/stale values accepted; transport exceptions rejected','120 model observations of actual oracle','Trusted debug provenance required; not runtime helper defense','oracle_fault_simulation_20261016/summary.json'),
      ('Typed advisory helper returns','Malformed/stale replies rejected; plausible false-ready hints cannot produce data; recovery tested','New manually implemented TF-M handshake','No arbitrary data/time-helper guarantee; withheld replies can stall caller','supplement_helper_results.csv'),
      ('Bus snooping','Not addressed by MMIO attribution','Outside current scope','Off-chip signals need separate protection','manuscript_sections.txt'),
      ('Timing/power/EM/physical sensor','Not evaluated or prevented','Outside current scope','No physical authenticity or side-channel claim','manuscript_sections.txt'),
      ('Plaintext disclosure','REE receives and can read plaintext','Explicit release policy','No secrecy from receiving REE','manuscript_sections.txt'),
      ('Inherited source bugs','Observed in sensor vectors and archived service','Replay does not repair source','7/15 model vectors fully correct; waits can exceed test budget','e1_bridge_completion_20261017/summary.json')]
    write_csv(out/'security_matrix.csv',[dict(threat=t,result=r,evidence_scope=s,implication=i,source=p) for t,r,s,i,p in security])
    for name in ['original_mpu_analysis_20261016_verified/summary.json','onchip_dma_analysis_20261017/summary.json',
                 'oracle_fault_simulation_20261016/summary.json','e1_bridge_completion_20261017/summary.json']:
        read(name)
    # Legacy claims are deliberately retired, not silently assigned new data.
    changes=[
      ('17.69% / 11.83% / 33.95% / 22.49%','Drop old advantage claims','Measured internal IRQ is 2.143% slower; confidence intervals supplied','C1,C7'),
      ('25,618 LOC / over 25K manual code','Drop column and effort inference','Count actual policy, runtime, wrappers and service glue','C1'),
      ('3.47% sampling-rate overhead','Drop historical aggregate','Per-operation audited runtime; failed model outputs not counted as samples','C7'),
      ('6.35% / 14.53% camera overhead','Drop historical native/secure ratios','Matched native/secure MCU capture with three repeats and 90 nominal calls per profile/variant, no optical claim','C5,C7'),
      ('1.4x DHT11 execution overhead','Correct arithmetic and retire performance point estimate','60/25=2.4 total; 140% additional; current decoder failures disclosed','C3,C7'),
      ('Table 3 >5 days / within one hour','Retire unmatched aggregate table','Separate recording/emission and measured ARM transaction snapshot intervention; not historical full boot','C7'),
      ('No more than 30 lines developer effort','Qualify/remove total-effort inference','Include manual shared runtime, markers, policies, integration and test code','C1,C5'),
      ('Global placement minimization / lowest-cost optimizer','Replace','Correctness policy with bounded, local choices','C4'),
      ('Automatic safe fallback for any rare branch','Remove universal claim','Per-implementation reject/abort/timeout/fault/stall observations','C2,C6'),
      ('All device data confidential from compromised REE','Qualify','Plaintext authenticated disclosure is readable by the REE','C3'),
      ('Every redirected helper return sanitized','Narrow to implemented typed interface','New advisory helper attacks; original services and offline callback failures remain separate','C6'),
      ('Source-independent memory safety / universal CFI / W^X','Remove unsupported universal assertions','State actual platform assumptions and observed source failures','C6'),
      ('Original successful OV2640 capture/synthesis','Replace with artifact-specific scope','Archived camera provenance and new manual modeled DVP adapter separated','C2,C5'),
      ('Driverlet lacks hardware-assisted recording or interrupt contexts','Correct','Prior work includes both; this evaluation does not port Driverlet','C1,C8'),
      ('All eight drivers generated and near-native on two boards','Replace broad conclusion','Per-operation stage matrix; separate actual board, ARM model, and new adapters','C2,C5,C7')]
    write_csv(out/'claim_changes.csv',[dict(legacy_claim=a,action=b,replacement=c,comments=d) for a,b,c,d in changes])
    # Page-local occurrences help apply the changes throughout the original PDF.
    paper_text=subprocess.check_output(['pdftotext','-layout',str(ROOT.parent/'sensys27-paper17 (4).pdf'),'-']).decode('utf-8')
    searches=[('C1,C7',r'17\.69|11\.83|33\.95|22\.49|25,618|25K|3\.47|6\.35|14\.53|1\.4|five days|5 days|one hour|30 lines'),
              ('C1,C8',r'Driverlet|LDR'),('C4',r'minimiz|lowest.cost|optim'),
              ('C2,C6',r'sanitiz|control.flow integrity|W xor X|bounded timeout|full driver functionality'),
              ('C3,C5',r'confidential|near.native|automatically synthesizes')]
    locations=[]
    for page,text in enumerate(paper_text.split('\f'),1):
        for line_index,line in enumerate(text.splitlines(),1):
            for comments,pattern in searches:
                if re.search(pattern,line,re.I):locations.append(dict(pdf_page=page,line_on_extracted_page=line_index,comments=comments,excerpt=line.strip()))
    write_csv(out/'manuscript_edit_locations.csv',locations)
    # Source templates and exportable LaTeX, without requiring TeX installation.
    for filename in ['response_letter.txt','manuscript_sections.txt','placement_policy.txt']:
        p=TEMPLATES/filename;pin(p);shutil.copy2(str(p),str(out/filename))
    paragraphs=(out/'manuscript_sections.txt').read_text().split('\n\n')[2:]
    tex=['% Proposed replacement passages. Not yet merged into the editable manuscript.']
    for p in paragraphs:
        if len(p)<140 and len(p.splitlines())==1 and p.split(' — ')[0].isupper():tex.append('\\section*{'+tex_escape(p)+'}')
        else:tex.append(tex_escape(p))
    (out/'manuscript_replacements.tex').write_text('\n\n'.join(tex)+'\n')
    (out/'placement_policy.tex').write_text('\\begin{verbatim}\n'+(out/'placement_policy.txt').read_text()+'\\end{verbatim}\n')
    # Exact table values are generated from the same statistics used by plots.
    lines=[r'% Supplement: all statistics; units appear with each experiment.',
           r'\begin{longtable}{p{4.2cm}p{1.9cm}rrp{2.1cm}p{2.9cm}}',
           r'Experiment & Variant & Repeats & Obs. & Mean (SD) & 95\% CI \\',r'\hline']
    for r in stats:
        lines.append('%s & %s & %d & %d & %.5g (%.3g) & [%.5g, %.5g] \\\\' % (
            tex_escape(r['family']+': '+r['name']+' ('+r['unit']+')'),tex_escape(r['variant']),r['repeats'],r['observations'],
            r['mean'],r['repeat_mean_sd'],r['ci95_low'],r['ci95_high']))
    lines.append(r'\end{longtable}');(out/'variance_tables.tex').write_text('\n'.join(lines)+'\n')
    covtex=[r'\begin{longtable}{lrrrrrr}',r'Scope & Raw & H & Physical H & Model H & CPU(model) H & Symbolic H \\',r'\hline']
    for r in compact:
        covtex.append('%s & %d & %d & %d & %d & %d & %d \\\\' % (tex_escape(r['scope']),r['raw_outcomes'],r['hardware_outcomes'],
            r['physically_grounded_H'],r['model_H'],r['native_CPU_model_H'],r['symbolic_validated_H']))
    covtex.append(r'\end{longtable}');(out/'coverage_table.tex').write_text('\n'.join(covtex)+'\n')
    # Compact main-paper tables keep evidence families separate and avoid the
    # many-column audit format in the manuscript's primary presentation.
    main_tables=[r'% Main-paper tables. Values are microseconds unless labeled.',
                 r'% Mean (per-call SD); 95% CI over 3 reset means, n=90 per variant.',
                 r'\begin{tabular}{lrr}',r'Operation & Native mean (SD) [95\% CI] & Secure mean (SD) [95\% CI] \\',r'\hline']
    for r in ext['latency']:
        pair=[next(x for x in stats if x['family']=='physical_io' and x['name']==r['name'] and x['variant']==v) for v in ['native','secure']]
        cells=['%.2f (%.2f) [%.2f, %.2f]'%(x['mean'],x['call_sd'],x['ci95_low'],x['ci95_high']) for x in pair]
        main_tables.append(tex_escape(r['name'])+' & '+' & '.join(cells)+r' \\')
    main_tables += [r'\end{tabular}',r'',r'% Internal IRQ/poll ablation; n=90 per variant, 3 resets.',
                   r'\begin{tabular}{lrrr}',r'Variant & Mean & Call SD & 95\% CI \\',r'\hline']
    for v in ['poll','irq']:
        x=next(x for x in stats if x['family']=='irq_ablation' and x['variant']==v)
        main_tables.append('%s & %.3f & %.3f & [%.3f, %.3f] \\\\'%(v,x['mean'],x['call_sd'],x['ci95_low'],x['ci95_high']))
    main_tables += [r'\end{tabular}',r'',r'% Camera: modeled DVP on real CPU; n=3, milliseconds.',
                   r'\begin{tabular}{lrrr}',r'ROI & Mean (ms) & SD (ms) & 95\% CI (ms) \\',r'\hline']
    for side in [48,64]:
        x=next(x for x in stats if x['family']=='camera_model_cpu' and x['name']=='roi%d_edge0_seed0'%side)
        main_tables.append('%d x %d & %.3f & %.3f & [%.3f, %.3f] \\\\'%(side,side,x['mean'],x['repeat_mean_sd'],x['ci95_low'],x['ci95_high']))
    main_tables += [r'\end{tabular}',r'',r'% Code counts are deterministic, not sampled timing.',
                   r'\begin{tabular}{rrrr}',r'APIs & Generated functions (B) & Shared runtime (B) & Partition text (B) \\',r'\hline']
    for r in ext['growth']:
        main_tables.append('%d & %d & %d & %d \\\\'%(r['operations'],r['generated_function_bytes'],r['shared_i2c_runtime_function_bytes'],r['application_partition_text_bytes']))
    main_tables += [r'\end{tabular}','']
    (out/'paper_results_tables.tex').write_text('\n'.join(main_tables))
    # Vector figures: visible units, deterministic selection, all samples in CSV.
    import matplotlib
    matplotlib.use('Agg')
    import matplotlib.pyplot as plt
    import numpy as np
    plt.rcParams.update({'font.size':9,'pdf.fonttype':42,'svg.fonttype':'none','axes.spines.top':False,'axes.spines.right':False})
    def select(family,name=None,variant=None):
        return [r for r in stats if r['family']==family and (name is None or r['name']==name) and (variant is None or r['variant']==variant)]
    def errors(rows):return np.array([[r['mean']-r['ci95_low'] for r in rows],[r['ci95_high']-r['mean'] for r in rows]])
    def save(fig,name):
        for suffix in ['pdf','svg','png']:fig.savefig(str(out/'figures'/(name+'.'+suffix)),dpi=190,bbox_inches='tight')
        plt.close(fig)
    fig,axes=plt.subplots(1,3,figsize=(13,4.3),gridspec_kw={'width_ratios':[1.6,1,1]})
    for i,variant in enumerate(['native','secure']):
        rows=select('physical_io',variant=variant);xs=np.arange(7)+(i-.5)*.35
        axes[0].bar(xs,[r['mean'] for r in rows],.34,yerr=errors(rows),capsize=2,label=variant,color=['#547a99','#cf813b'][i])
    axes[0].set_xticks(range(7));axes[0].set_xticklabels(['MPU\nsample','MPU\nID','MPU\ntemp','MPU\naccel','MPU\ngyro','ADC\nVDD','SPI\nID'])
    axes[0].set_yscale('log');axes[0].set_ylabel('API latency (microseconds, log scale)');axes[0].legend(frameon=False)
    axes[0].set_title('(a) Physical I/O: nRF5340')
    rows=select('pwm_native')[:5]
    axes[1].bar(range(5),[r['mean'] for r in rows],yerr=errors(rows),capsize=3,color='#547a99')
    axes[1].set_xticks(range(5));axes[1].set_xticklabels([r['name'] for r in rows]);axes[1].set_xlabel('Digital PWM duty')
    axes[1].set_ylabel('Native API latency (microseconds)');axes[1].set_title('(b) Physical digital output')
    for i,variant in enumerate(['native','secure']):
        rows=[select('matched_camera','timing:roi%d_nominal'%side,variant)[0] for side in [48,64]]
        axes[2].bar(np.arange(2)+(i-.5)*.35,[r['mean']/1000 for r in rows],.34,yerr=np.array(errors(rows))/1000,capsize=3,label=variant,color=['#547a99','#cf813b'][i])
    axes[2].legend(frameon=False)
    axes[2].set_xticks(range(2));axes[2].set_xticklabels(['48 x 48 ROI','64 x 64 ROI']);axes[2].set_ylabel('MCU service latency (milliseconds)')
    axes[2].set_title('(c) Modeled DVP on real MCU')
    for ax in axes:ax.grid(axis='y',alpha=.2);ax.set_axisbelow(True)
    fig.text(.5,.01,'95% t intervals over three reset means. PWM is native only. Camera includes fixture cost; no optical frame-rate claim.',ha='center',fontsize=9)
    fig.tight_layout(rect=[0,.05,1,1]);save(fig,'figure8_revision')
    fig,ax=plt.subplots(figsize=(7,2.9))
    rows=[select('irq_ablation',variant=v)[0] for v in ['poll','irq']]
    ax.errorbar([r['mean'] for r in rows],[0,1],xerr=errors(rows),fmt='o',capsize=5,color='#365d7c')
    for y,r in enumerate(rows):ax.annotate('%.3f [%.3f, %.3f]'%(r['mean'],r['ci95_low'],r['ci95_high']),(r['mean'],y),xytext=(0,13),textcoords='offset points',ha='center')
    ax.set_yticks([0,1]);ax.set_yticklabels(['TrustDrive-Poll','TrustDrive-IRQ']);ax.set_ylim(-.45,1.6);ax.set_xlim(1730,1820)
    ax.set_xlabel('PSA-call latency (microseconds); 95% CI over 3 reset means')
    ax.set_title('MPU6050 completion ablation: 90 calls per variant');ax.grid(axis='x',alpha=.2)
    fig.tight_layout();save(fig,'figure9_revision')
    fig,axes=plt.subplots(1,2,figsize=(9,3.4))
    growth=ext['growth'];x=[r['operations'] for r in growth]
    for field,label in [('generated_function_bytes','Generated functions'),('shared_i2c_runtime_function_bytes','Shared I2C runtime'),('application_partition_text_bytes','Application partition')]:
        axes[0].plot(x,[r[field] for r in growth],'o-',label=label)
    axes[0].set_xlabel('Protected read-only MPU operations');axes[0].set_ylabel('Linked code size (bytes)');axes[0].legend(frameon=False,fontsize=8,loc='center',bbox_to_anchor=(.53,.36))
    rows=[select('growth_recording','mpu-%d'%i)[0] for i in range(1,6)]
    axes[1].errorbar(x,[r['mean'] for r in rows],yerr=errors(rows),fmt='o-',capsize=3)
    axes[1].set_xlabel('Protected read-only MPU operations');axes[1].set_ylabel('Summed recording wall time (seconds)')
    for ax in axes:ax.set_xticks(x);ax.grid(alpha=.2)
    fig.tight_layout();save(fig,'operation_growth_revision')
    fig,axes=plt.subplots(1,2,figsize=(9,3.4))
    for ax,family,scale,label in [(axes[0],'recording',1,'Recorder wall time (seconds)'),(axes[1],'emission',1000,'Recognizer/emitter time (milliseconds)')]:
        rows=select(family) if family=='recording' else [select('emission',n)[0] for n in ['mpu-1','mpu-2','mpu-3','mpu-4','mpu-5','adc','spi']]
        ax.bar(range(len(rows)),[r['mean']*scale for r in rows],yerr=errors(rows)*scale,capsize=3,color='#547a99')
        ax.set_xticks(range(len(rows)));ax.set_xticklabels(['MPU\nsample','MPU\nID','MPU\ntemp','MPU\naccel','MPU\ngyro','ADC','SPI'] if family=='recording' else ['MPU1','MPU2','MPU3','MPU4','MPU5','ADC','SPI'],rotation=25)
        ax.set_ylabel(label);ax.grid(axis='y',alpha=.2)
    fig.tight_layout();save(fig,'offline_cost_revision')
    fig,ax=plt.subplots(figsize=(7,3.4))
    for i,variant in enumerate(['source','generated']):
        rows=select('dac_model_host',variant=variant)
        ax.bar(np.arange(4)+(i-.5)*.35,[r['mean'] for r in rows],.34,yerr=errors(rows),capsize=3,label=variant,color=['#547a99','#cf813b'][i])
    ax.set_xticks(range(4));ax.set_xticklabels(['set','get','poweroff','poweron']);ax.set_ylabel('Host fixture-reset + call time (microseconds)')
    ax.set_title('MCP4725 digital model; includes ctypes; 30 batches of 200 calls');ax.legend(frameon=False);ax.grid(axis='y',alpha=.2)
    fig.tight_layout();save(fig,'dac_host_cost')
    captions='''Figure 8 replacement. (a) Physical-I/O native versus restricted secure polling backend, nRF5340, 90 calls/variant/operation across three warm resets. (b) Native GPIO/PWM digital output only, 90 calls/duty across three resets; this is neither motor motion nor analog DAC validation. (c) Matched native/TF-M elapsed time for the manual capture adapter driven by modeled DVP input, three resets and 90 timed nominal calls per profile/variant. The displayed cases use edge 0 and seed 7; all additional cases are in variance_all.csv. Error bars are 95% Student-t intervals over reset means. Values inside the model's synthetic clock are not used as MCU timings. Narrow or zero intervals do not measure timer calibration or hardware uncertainty.

Figure 9 replacement. Completion-mechanism ablation of source-identical revision variants, 90 initial normal MPU calls per variant, three resets. IRQ is 2.143% slower here. Fixed IRQ-then-poll order, one board, and no energy/utilization measurement limit the inference. No published Driverlet implementation is measured.

Operation growth. Fixed code sizes and repeated recording cost for one through five overlapping read-only MPU APIs. Image alignment can hide code growth in total flash span. Size counts are deterministic and do not receive artificial error bars.

Offline costs. Three independent paired recordings per individual operation (left); thirty fresh-process recognizer/emitter repetitions per cumulative MPU profile or individual ADC/SPI profile (right). Profiles differ between panels as labeled. Neither metric includes compilation/deployment; recording includes setup/debug overhead. They do not reproduce the historical five-day baseline.

DAC host costs. Thirty same-process batches of 200 fixture-reset plus API calls, with alternating source/generated order. The C source and generated entry points have different Python wrapper costs. These descriptive host costs are not device, secure IPC, or analog settling latency and do not support a speedup claim.
'''
    (out/'figure_captions.txt').write_text(captions)
    # Primary sources consulted for protocol and accurate prior-work framing.
    references=[dict(title='Microchip MCP4725 DS20002039E, sections 6.1.2 and 6.2',
        url='https://ww1.microchip.com/downloads/en/DeviceDoc/MCP4725-Data-Sheet-20002039E.pdf',purpose='Digital command, data, busy and don\'t-care semantics'),
        dict(title='Minimum Viable Device Drivers for ARM TrustZone (Driverlet)',url='https://arxiv.org/html/2110.08303v2',purpose='Hardware-assisted recording and interrupt contexts'),
        dict(title='LDR: Secure and Efficient Linux Driver Runtime for Embedded TEE Systems',url='https://www.ndss-symposium.org/ndss-paper/ldr-secure-and-efficient-linux-driver-runtime-for-embedded-tee-systems/',purpose='TEE function reuse and mediated normal-world subsystem calls')]
    dump(out/'references.json',references)
    (out/'references.txt').write_text('\n\n'.join(r['title']+'\n'+r['url']+'\n'+r['purpose'] for r in references)+'\n')
    text_pdf(out/'response_letter.txt',out/'response_letter.pdf','Response to the shepherd and reviewers')
    text_pdf(out/'manuscript_sections.txt',out/'manuscript_replacements.pdf','Proposed manuscript replacement passages')
    text_pdf(out/'figure_captions.txt',out/'figure_captions.pdf','Captions and measurement scope')
    readme='''本包按 2026-10-17 的新范围整理：不以新增物理验证或投稿版本复原为前提，完成 revision 的实验汇报、逐条回应和可整合正文。方法与失败结果均保留。

先读 response_letter.pdf（八组意见逐条回复），再看 experiment_matrix.csv（E1–E7）、review_comment_matrix.csv 和 manuscript_replacements.pdf。论文可编辑源文件尚未提供，所以这是完整修改材料，尚未合并原稿、编译原稿或提交回复。manuscript_replacements.tex 是正文插入文件，未在本机用 TeX 编译。

新增 DAC：未改动的 RIOT MCP47xx 驱动 + MCP4725 数字模型；65536 个输入值和四步序列、27 故障场景、43 边界检查；12 个适用生成代码故障检查；Cortex-M33 对象编译通过，随后已完成 native/TF-M 实际部署与重复测试（见 supplement_summary.json）。数字模型不是模拟电压测量。记录/发射与主机执行成本各有 30 次重复。run_v1 是被序列等价检查发现缓存更新差异的失败试验；run_v2 修正新适配器后完整通过，原驱动不变。

E1 覆盖率完整表沿用 28 个二进制范围。新摄像头算法 78/80=97.5% 是该算法的模型覆盖率，不是所有驱动的总体覆盖率。所有未覆盖结果、零物理证据和数值错误均在表内。

variance_all.csv 给出全部保留的性能结果；variance_samples.csv 保留用于计算的观察值。真实 MCU、真实 I/O 和主机模型各自标注，不能混合。Figure 8/9 的 PDF/SVG/PNG 位于 figures/。旧数据没有逐次样本的结果已在 claim_changes.csv 中列出删除/替换方案，没有补造方差。

必须随正文调整的结论：IRQ 在这次对照中慢约 2.14%；7/15 归档传感器模型向量完全正确；归档服务存在输入/超时问题；DMA 拒绝会进入 fatal handler；新部署的 helper 仅支持 advisory 返回；不宣称通用 sanitizer。这些不是继续等待硬件的任务，而是当前证据对论文保证的边界。

本轮补跑见 supplement_report.pdf：五种传感器与相机配对、DAC 部署、有状态序列、typed helper 攻击，以及 snapshot/批量写/验证分别消融。完成口径：八组意见都有实验、说明或明确删除/收窄结论的处理；不宣称全套原始系统验证成功，也不保证 shepherd 接受方法调整。尤其 DAC 的数字模型、历史性能图替换、helper 的有限接口必须明确告诉审稿人。

重建：在 Laelaps 目录运行 python3 tools/build_revision_completed_package.py --output revision_artifacts/revision_completed_20261017 --remaining revision_artifacts/revision_remaining_20261017/report 。DAC 重新执行需使用新的输出目录：python3 tools/run_revision_dac_model.py --output revision_artifacts/dac_model_20261017/reproduction 。审计可运行 python3 tools/audit_revision_dac_model.py 对应目录 。依赖使用当前 /tmp/trustdrive-plot-deps 和 /tmp/e1_report_deps；原始证据位置和 SHA256 见 input_manifest.json。
'''
    (out/'先读我.txt').write_text(readme)
    # Freeze audit and explicit completion semantics.
    frozen=read('unchanged_technique_20261016/subject_manifest.json')
    for p,h in frozen['files'].items():pin(ROOT/p,h)
    assert len(frozen['files'])==978
    pin(Path(__file__))
    dump(out/'input_manifest.json',inputs)
    completion=dict(revision_materials_ready=True,review_groups_addressed=8,work_packages_reported=7,remaining_experiments_executed=True,supplement_calls=sum(v['calls'] for v in supplement['campaigns'].values()),
        physical_validation_is_gate=False,submission_version_reconstruction_is_gate=False,
        original_full_system_experiment_claim_verified=False,editable_manuscript_integrated=False,
        response_submitted=False,method_changes_disclosed=['DAC digital model and restricted emitter deployed in new native/TF-M fixture service',
        'Archived corpus failures retained; new adapters not original generator lineage',
        'Unavailable historical performance samples retired; replace with scoped repeated observations',
        'New advisory-only typed helper deployed; general helper sanitization remains unproven'],
        coverage_rows=len(coverage),variance_rows=len(stats),variance_observations=len(samples),
        dac_exhaustive_values=65536,frozen_files_unchanged=978,
        inferential_limits='Readiness of proposed revision materials is not proof that the unchanged original system meets every earlier claim or that the shepherd will accept the scope changes.')
    dump(out/'completion.json',completion)
    shutil.copy2(str(Path(__file__)),str(out/Path(__file__).name))
    artifacts={str(p.relative_to(out)):digest(p) for p in sorted(out.rglob('*')) if p.is_file() and p.name not in ['artifact_manifest.json','audit.json']}
    dump(out/'artifact_manifest.json',artifacts)
    print(json.dumps(completion,indent=2))

if __name__=='__main__':main()
