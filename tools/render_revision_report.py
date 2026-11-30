#!/usr/bin/env python3
"""Render a standalone evidence report from checked measurements and plan status."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import textwrap

sys.path.insert(0,'/tmp/trustdrive-plot-deps')
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.backends.backend_pdf import PdfPages

ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT/'revision_artifacts'


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args()
    summary_path=BASE/'original_mpu_analysis_20261016_verified/summary.json'
    plan_path=BASE/'revision_plan_experiments_2026-10-16.json'
    summary=json.loads(summary_path.read_text());plan=json.loads(plan_path.read_text())
    coverage_path=BASE/'extension_coverage_20261016/summary.json'
    native_path=BASE/'extension_native_edges_20261016_verified/summary.json'
    coverage=json.loads(coverage_path.read_text());native=json.loads(native_path.read_text())
    if native['native_runs']!=12 or native['passed']!=12 or not native['restored']:
        raise ValueError('Native branch follow-up must be complete and restored')
    if not summary['negative_security_results'] or summary['plan_complete']:
        raise ValueError('Report must retain negative findings and incomplete plan')
    if sum(r['verified_precise_fault'] for r in summary['ns_mmio'])!=3:
        raise ValueError('MMIO report requires saved precise-fault evidence')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    if args.output.exists():raise ValueError('Do not overwrite a rendered report')
    navy='#14334b';gray='#485560';accent='#b34425'
    with PdfPages(str(args.output)) as pdf:
        def page(title,subtitle=''):
            fig=plt.figure(figsize=(8.27,11.69));ax=fig.add_axes([.08,.07,.84,.86]);ax.axis('off')
            fig.text(.08,.963,'TRUSTDRIVE / REVISION EVIDENCE',fontsize=9,color=navy,weight='bold')
            fig.text(.08,.925,title,fontsize=20,color=navy,weight='bold')
            if subtitle:fig.text(.08,.897,subtitle,fontsize=10,color=gray)
            fig.text(.08,.035,'16 October 2026 | Version-scoped measurements | Full plan remains incomplete',fontsize=8,color=gray)
            fig.text(.91,.035,str(pdf.get_pagecount()+1),fontsize=8,ha='right',color=gray)
            return fig,ax
        def paragraph(ax,y,body,size=10,width=93,color=gray):
            lines=[]
            for part in body.split('\n'):
                lines.extend(textwrap.wrap(part,width=width) or [''])
            ax.text(0,y,'\n'.join(lines),va='top',fontsize=size,color=color,linespacing=1.5,transform=ax.transAxes)
            return y-len(lines)*.022-0.018
        def heading(ax,y,value):
            ax.text(0,y,value,va='top',fontsize=12,color=navy,weight='bold',transform=ax.transAxes)
            return y-.035
        def table(ax,top,columns,rows,widths,heights=.055,size=9):
            height=heights*(len(rows)+1)
            tab=ax.table(cellText=rows,colLabels=columns,colWidths=widths,cellLoc='left',
                         loc='upper left',bbox=[0,top-height,1,height])
            tab.auto_set_font_size(False);tab.set_fontsize(size)
            for (r,c),cell in tab.get_celld().items():
                cell.set_edgecolor('#dae1e7');cell.set_linewidth(.5)
                if r==0:cell.set_facecolor(navy);cell.set_text_props(color='white',weight='bold')
                else:cell.set_facecolor('#f1f5f7' if r%2 else 'white')
            return top-height-.035
        def save(fig):pdf.savefig(fig);plt.close(fig)

        fig,ax=page('Revision experiment report','Approved-plan checklist and measured results')
        y=paragraph(ax,.94,'The approved revision plan has seven execution work packages. This report records completed measurements, negative results, and remaining evidence. Shepherd approval of the plan is not experimental acceptance.',color=navy)
        y=heading(ax,y,'Current disposition')
        rows=[['E1','Coverage / oracle','Partial; remaining transactions and 5 MPU outcomes'],
              ['E2','SPI extension','Measured with restricted polling backend'],
              ['E3','ADC extension','Measured with restricted polling backend'],
              ['E4','DAC extension','Not measured; physical output setup unavailable'],
              ['E5','Operation growth','Measured for 1 to 5 overlapping read APIs'],
              ['E6','Adversarial tests','Partial; archived-service failures observed'],
              ['E7','Repeated performance','New data complete; historical corpus incomplete']]
        y=table(ax,y,['ID','Commitment','Status'],rows,[.07,.25,.68],.052,8.5)
        y=heading(ax,y,'Unchanged archived MPU service: new findings')
        y=paragraph(ax,y,'19 secure-source/manifest files remain byte-identical. Across three repeats of each malformed class, 12 of 21 requests are accepted. Three physical address NACKs leave fetch without a return throughout an external eight-second observation. Three real non-secure TWIM2 reads produce verified precise hardware faults.',color=accent)
        y=paragraph(ax,y,'These results belong to the recovered archived service. Its equivalence to the submitted-paper version is unverified. Passing tests of the separately guarded revision backend do not establish safety of the archived implementation.')
        paragraph(ax,y,'No runtime fix was added to turn these failures into passes. The current task freezes 978 existing source/binary files; new work consists of measurement clients, SDK integration, collection/analysis scripts and reports.')
        save(fig)

        fig,ax=page('Subject identity and measurement','nRF5340 + MPU6050, address 0x68, SDA P1.02 / SCL P1.03')
        y=paragraph(ax,.94,'The archived service uses TWIM2 at secure base 0x5000B000. It first polls MPU INT_STATUS (0x3A), then reads the 14-byte data block at 0x3B. It differs from the fixed native direct-read transaction used by the separate coverage campaign. Do not pool coverage or compute a latency ratio across these versions.')
        y=paragraph(ax,y,'TF-M isolation level 1; unchanged service, sensor driver, replay files and service manifest. The NS benchmark and build integration are new. Each boot starts from cleared evidence with debugger memory caching disabled. Every formal campaign restores and verifies its fresh 1 MiB application-flash backup.')
        y=heading(ax,y,'Normal fetch latency')
        s=summary['normal_fetch_latency_us'];b=summary['normal_fetch_boot_mean_stats_us'];ci=b['mean_ci95']
        y=table(ax,y,['Metric','Measured value'],[
            ['Calls / MCU boots','90 / 3'],['Mean','%.2f us'%s['mean']],['Per-call sample SD','%.2f us'%s['sample_sd']],
            ['SD of the three boot means','%.2f us'%b['sample_sd']],['95% CI, boot means','[%.2f, %.2f] us'%(ci[0],ci[1])],
            ['Minimum / maximum','%d / %d us'%(s['min'],s['max'])]],[.54,.46],.038)
        y=paragraph(ax,y,'A 1 MHz NS TIMER1 brackets psa_call only. All 30 successive fetches per boot are retained, including the faster first call. The 95% interval uses Student-t over three boot means. The sensor remains powered across MCU resets; this is not device-to-device variation.',size=9,width=103)
        image=plt.imread(str(summary_path.parent/'original_mpu_latency.png'))
        pic=fig.add_axes([.09,.10,.82,.25]);pic.imshow(image);pic.axis('off')
        save(fig)

        fig,ax=page('Malformed PSA requests','24 fresh-boot scenarios; 198 recorded PSA calls, excluding initialization')
        labels=['reg input length 2','count input length 2','21 elements / 168 bytes','7-byte output','Secure input pointer','Missing input vectors','Missing output vectors']
        rows=[]
        for label,c in zip(labels,summary['psa_cases']):
            rows.append([label,str(c['attempts']),str(c['accepted']),str(c['psa_statuses'][0]),
                         '%d / %d'%(c['output_changed'],c['status_byte_changed'])])
        y=table(ax,.94,['Request','Runs','Accepted','PSA status','Data/status\nchanged'],rows,[.39,.09,.12,.15,.25],.055,8.5)
        y=heading(ax,y,'Interpretation of failures')
        y=paragraph(ax,y,'12/21 malformed requests are accepted, covering four of the seven classes. The two scalar inputs have one-byte destinations, but the service forwards caller-supplied lengths to psa_read. It does not reject absent inputs before using the resulting local variables. Observed success is not evidence of safe or defined behavior.',color=accent)
        y=paragraph(ax,y,'The count-21 request returns 168 bytes from a local array declared as 20 eight-byte elements. Bytes 160 through 167 overwrite the NS sentinel in all three repeats. This demonstrates return beyond the source object boundary in this build; it does not demonstrate a particular stolen key or arbitrary code execution. Raw stack bytes are not reproduced in this report.')
        y=paragraph(ax,y,'The seven-byte output is rejected (-135), but the service has already written its status byte. Secure input pointers are rejected (-129) with unchanged output sentinels. Missing outputs return -137. The three status numbers are reported as observed rather than recast as equivalent service-level validation.')
        paragraph(ax,y,'All 21 adversarial requests return, and each is followed by successful normal fetch/get calls. This is recovery under these stimuli, not proof that memory corruption, other sizes, or repeated attacks are harmless.')
        save(fig)

        fig,ax=page('Physical NACK and MMIO isolation','Same secure subject; distinct fault stimuli and evidence requirements')
        y=heading(ax,.94,'Physical address NACK: three fresh boots')
        y=paragraph(ax,y,'After one successful fetch in the same boot, hardware-only breakpoints change the next I2C setup argument from address 0x68 to 0x69. No instruction or MMIO status value is patched. This is privileged debugger fault injection, not an established REE capability.')
        rows=[[str(r['boot']),str(r['hardware_error_source']),'No' if not r['second_fetch_returned'] else 'Yes',
               '%.3f s'%r['host_observation_seconds']] for r in summary['nack']]
        y=table(ax,y,['Boot','ERRORSRC','Fetch returned','External observation'],rows,[.12,.25,.28,.35],.043)
        y=paragraph(ax,y,'All three runs observe ERROR event 1, ADDRESS 0x69, and no SUSPENDED or STOPPED completion. The source waits for completion without a deadline. The debugger ends observation after at least eight seconds; this is not a service timeout. A finite observation does not prove eternal nontermination.',color=accent)
        y=heading(ax,y,'Real non-secure MMIO read: three fresh boots')
        y=paragraph(ax,y,'Each boot first completes a normal fetch/get. The NS client then reads 0x4000B500. All three reads produce a saved NS-origin BusFault: exception 5, EXC_RETURN 0xFFFFFFBD, fault PC 0x503DA, CFSR 0x8200, BFAR 0x4000B500, BFARVALID set, and SPU peripheral-access error 1.')
        y=paragraph(ax,y,'TF-M clears the live fault registers; the final campaign therefore captures the pre-existing saved exception frame. The preliminary live-register-only capture is retained as insufficient diagnostic evidence and is not pooled into six verified faults.')
        paragraph(ax,y,'The observed access is denied, after which the existing system halt path requires a reset. This establishes the tested TWIM2 alias boundary only. It does not establish all-register isolation, DMA-master containment, side-channel resistance or availability.')
        save(fig)

        fig,ax=page('Other completed measurements','Preserve backend, transaction and denominator boundaries')
        items=[
            ('Control-flow coverage','MPU: 21 paired captures; raw 135/344 (39.24%). Manual hardware/completion classification: 29/54 before 20 fixed-contract exclusions, 29/34 afterward (85.29%), with five unvalidated outcomes. Driver/ISR subset: 70/77. GPIO: 85 paired captures, raw 85/130. No whole-driver completeness claim.'),
            ('Symbolic oracle','Nine paired captures, 15 windows, 12 candidates: three physical accepts, nine rejects, three budget fallbacks. One immediate ANACK edge has candidate/physical/execution/native-witness linkage. It was already covered; combined raw MPU coverage stays 135/344.'),
            ('SPI, ADC and operation growth','Seven operations: 630 native and 630 secure timing calls. Real SPI JEDEC read is 1.578x native latency; internal-VDD ADC is 2.171x. Five cumulative MPU read-operation builds execute 1,350 calls. Shared I2C functions: 722 B; generated functions: 52 to 182 B; app partition: 1,120 to 1,248 B.'),
            ('Restricted IRQ/polling ablation','Source-identical new IRQ and tight-polling variants each execute 222 checks. Normal timing uses 90 calls per variant over three boots: 1,795.01 versus 1,757.36 us. IRQ is 2.143% slower. A separate IRQ campaign executes 3,000 calls with 6,000 accepted completion signals.'),
            ('Offline cost and engineering input','Three physical-reset recordings per operation; eight operation sets each repeat recognition/emission in 30 fresh processes (240 repetitions). Tables separate generated wrappers, manual runtime, platform integration, policies and test code. Current measurements do not reproduce the historical Table 3.')]
        y=.94
        for title,body in items:
            y=heading(ax,y,title);y=paragraph(ax,y,body,size=9.5,width=98)
        save(fig)

        fig,ax=page('Remaining obligations and audit trail','The plan stays open; negative findings are valid experiment results')
        y=.94
        for title,body in [
            ('DAC and remaining devices','No accessible DAC and independently measured analog output have been established. The remaining original peripherals and LPC55S69 setup are needed for corpus-wide coverage and matched performance reruns. A successful bus write does not validate DAC output.'),
            ('Historical implementation and helper interface','The recovered converter documents I2C/GPIO-write support and rejects IRQ conversion. Its separate archived IRQ example uses GPIOTE pin 17 and a 50-sample completion condition. The original complete transaction/IRQ generator has not been recovered. The tested service performs local secure MMIO; no real redirected helper-return interface was located.'),
            ('Original figures and manuscript','Complete Figure 8/9 and Table 3 samples, original plot sources and editable manuscript sources remain unavailable. New revision data must not replace unmatched historical measurements. The approximate DHT11 60/25 ratio is 2.4x total time (140% additional), but exact correction and error bars require the actual data.'),
            ('Audit and exclusions','Two early PSA pilots have invalid fresh-boot detection and are excluded. Corrected pilots remain separate. Formal raw RAM, saved faults, source snapshots, binaries, build logs, runner copies, hashes and restoration logs are retained. The analyzer independently re-decodes the captures and verifies identity before producing tables.')]:
            y=heading(ax,y,title);y=paragraph(ax,y,body,size=9.5,width=98)
        y=heading(ax,y,'Workspace artifacts')
        y=paragraph(ax,y,'revision_artifacts/revision_experiment_report_2026-10-16.md\nrevision_artifacts/original_mpu_unchanged_2026-10-16.md\nrevision_artifacts/original_mpu_analysis_20261016_verified/\nrevision_artifacts/revision_plan_experiments_2026-10-16.json',size=8,width=106)
        paragraph(ax,y,'This report is generated evidence for revision work. It is not a claim that the submitted manuscript has been revised or that the shepherd has accepted the experimental results.',size=9,color=navy)
        save(fig)

        fig,ax=page('SPI/ADC control-flow follow-up','Six existing recordings audited; 12 additional physical CPU runs')
        y=paragraph(ax,.94,'The extension ELF, recorder and runtime remain unchanged. Existing normal captures are rechecked using actual single-instruction execution dispatches and physical output oracles. Static scopes are explicit post-hoc annotations; no unobserved outcome is removed by contract exclusion.')
        rows=[]
        for op,label in [('5','ADC internal VDD'),('6','SPI JEDEC read')]:
            v=coverage['operations'][op]
            rows.append([label,str(v['captures']),'%d / %d'%(v['raw_observed'],v['raw_outcomes']),str(v['unresolved_transfers'])])
        y=table(ax,y,['Transaction','Captures','Enumerated outcomes','Unresolved\ntransfers'],rows,[.31,.16,.30,.23],.052,9)
        y=paragraph(ax,y,'The raw scopes contain RTOS, assertion and support-library code. Unknown indirect transfers and excluded IT predicates prevent a whole-program completeness claim. Repeating normal requests three times yields the same observed edge set, without an increase in coverage.')
        y=heading(ax,y,'Selected physical CPU event decisions')
        y=paragraph(ax,y,'Each protocol is tested under normal completion and an idle IRQ, with three MCU resets per case. The idle stimulus writes NVIC pending only after checking actual event values are zero. Hardware breakpoints and CPU single steps record event values, operand/condition flags, source/target PC, and the corresponding native IRQ exception context.')
        rows=[]
        for op,label in [('5','ADC: two event checks'),('6','SPI: one shared event check')]:
            v=native['direct_event_counts'][op]
            rows.append([label,'%d / %d'%(v['recorder_observed'],v['defined_outcomes']),
                         '%d / %d'%(v['native_observed'],v['defined_outcomes'])])
        y=table(ax,y,['Explicit direct-event subset','Normal recorder','Native witnesses'],rows,[.48,.25,.27],.050,9)
        y=paragraph(ax,y,'All 12 native runs subsequently return successful transactions; 15 selected branch observations are verified. ADC END-present, END-absent and CALIBRATEDONE-absent are witnessed. SPI event-present and event-absent are witnessed. ADC CALIBRATEDONE-present remains unobserved.')
        y=paragraph(ax,y,'Native-only idle-IRQ outcomes do not enter recorder or generated-template coverage. The direct-event subset is not all hardware-dependent logic. These later witnesses are not same-instant paired path traces, secure-service attack tests, arbitrary interrupt-race tests, or performance samples.',color=accent)
        paragraph(ax,y,'Full evidence and per-edge tables: revision_artifacts/extension_control_flow_2026-10-16.md; extension_coverage_20261016/; extension_native_edges_20261016_verified/. No symbolic validation gain is claimed.',size=9,width=103)
        save(fig)
        page_count=pdf.get_pagecount()
        metadata=pdf.infodict();metadata['Title']='TrustDrive revision experiments - measured evidence and remaining obligations'
        metadata['Subject']='Unchanged archived MPU experiments and approved-plan status, 2026-10-16'
    record=dict(pdf_sha256=hashlib.sha256(args.output.read_bytes()).hexdigest(),pages=page_count,
        summary_sha256=hashlib.sha256(summary_path.read_bytes()).hexdigest(),
        plan_sha256=hashlib.sha256(plan_path.read_bytes()).hexdigest(),
        extension_coverage_sha256=hashlib.sha256(coverage_path.read_bytes()).hexdigest(),
        extension_native_witness_sha256=hashlib.sha256(native_path.read_bytes()).hexdigest(),
        generator_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    args.output.with_suffix('.provenance.json').write_text(json.dumps(record,indent=2,sort_keys=True)+'\n')
    print(str(args.output))


if __name__=='__main__':main()
