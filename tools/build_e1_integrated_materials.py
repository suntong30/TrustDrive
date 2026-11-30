#!/usr/bin/env python3
"""Consolidate E1 evidence without pooling ELFs, models, or validation classes."""
import csv
import json
from pathlib import Path
import sys
from xml.sax.saxutils import escape
from e1_camera_emulator import sha

ROOT=Path('revision_artifacts');OUT=ROOT/'e1_integrated_20261017'
SOURCES={
 'S1':'e1_closure_20261017/sda_policy_analysis/summary.json',
 'S2':'mpu6050_symbolic_analysis_20261016/summary.json',
 'S3':'e1_closure_20261017/not_ready_analysis/summary.json',
 'S4':'gpio_contract_audit/final_2026-09-13/summary.json',
 'S5':'e1_current_20261017/evidence_analysis/summary.json',
 'S6':'e1_current_20261017/material_audit/summary.json',
 'S7':'e1_simulation_20261017/analysis_v2/summary.json',
 'S8':'e1_camera_20261017/analysis/summary.json',
 'S9':'e1_integrated_20261017/gpio_predicate_summary.json',
 'S10':'e1_closure_20261017/corpus_and_requirements.json',
 'S11':'e1_current_20261017/material_audit/camera_capabilities.json',
 'S12':'followup_audit_20261017/sda_recording_failure.json',
 'S13':'original_mpu_analysis_20261016_verified/summary.json'}

def dump(path,value):path.write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')
def table(path,rows):
    with path.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)

def tex(value):
    mapping={'\\':r'\textbackslash{}','&':r'\&','%':r'\%','$':r'\$','#':r'\#','_':r'\_',
             '{':r'\{','}':r'\}','~':r'\textasciitilde{}','^':r'\textasciicircum{}'}
    return ''.join(mapping.get(c,c) for c in str(value))

def main():
    OUT.mkdir(exist_ok=True)
    d={k:json.loads((ROOT/v).read_text()) for k,v in SOURCES.items()}
    assert d['S8']['model_cases']==206 and d['S8']['advertised_format_register_matches']==42
    assert d['S7']['model_executions']==68 and d['S7']['normal_reference_matches']==7
    assert d['S1']['union_across_declared_policies_raw_coverage']==[139,344]
    assert d['S9']['peripheral_value_dependent_sites']==0 and d['S9']['raw_sites']==65
    provenance={str(ROOT/v):sha(ROOT/v) for v in SOURCES.values()}
    for p in [Path(__file__),OUT/'hardware_access.json',ROOT/'e1_closure_20261017/references/plan-page-03.txt',
              ROOT/'e1_closure_20261017/references/plan-page-04.txt']:
        provenance[str(p)]=sha(p)
    rows=[]
    def row(subject,transaction,raw,hardware,recorded=None,native=None,simulated=None,sim_hw=None,
            symbolic_candidates=None,symbolic_validated=None,source='',limit=''):
        rows.append(dict(subject=subject,transaction=transaction,raw_outcomes=raw,peripheral_outcomes=hardware,
            recorded_physically_grounded_outcomes=recorded,selected_native_outcomes=native,
            simulated_outcomes=simulated,simulated_peripheral_outcomes=sim_hw,
            symbolically_selected_distinct_outcomes=symbolic_candidates,
            symbolically_validated_distinct_outcomes=symbolic_validated,evidence=source,limit=limit))
    row('MPU6050 native','sample read; default policy',344,54,recorded=135,symbolic_candidates=2,symbolic_validated=1,
        source='S1 S2',limit='29/54 peripheral-related recorded; 29/34 after 20 explicit exclusions. Twelve candidates are not twelve branches.')
    row('MPU6050 native','same ELF; policy union',344,54,recorded=139,source='S1',
        limit='30/54 peripheral-related recorded; 30/34 after unchanged exclusions. One manual HW rule; four retained outcomes unobserved.')
    row('MPU6050 secure','readiness and sample fetch',18,10,native=3,source='S3',
        limit='Different ELF. Selected native witnesses only; six delayed calls recover after wake; three >=8-s non-return windows.')
    row('GPIO / motor interface','pinned P0.28 configure',130,0,recorded=85,source='S4 S9',
        limit='85/89 after 41 existing exclusions; peripheral-predicate ratio N/A. CPU atomics retained; motor motion not measured.')
    for s in ['mpu9250','mma845x','mpl3115a2','mag3110','dht11']:
        c=next(x for x in d['S7']['coverage'] if x['subject']==s and x['phase']=='read')
        row(s.upper(),'secure read',c['raw_total'],c['hardware_total'],native=0,
            simulated=c['raw_observed'],sim_hw=c['hardware_observed'],symbolic_candidates=0,symbolic_validated=0,
            source='S5 S6 S7',limit='0 selected physical read-edge witnesses in these current campaigns; init observations remain separate. One unresolved PSA continuation.')
    for platform in ['nrf','lpc']:
        c=next(x for x in d['S8']['coverage'] if x['platform']==platform and x['raw_outcomes']==78)
        row('OV2640 '+platform,'camera APIs; bus/sleep boundary',78,14,native=1 if platform=='nrf' else 0,
            simulated=c['simulated_outcomes'],sim_hw=c['simulated_hardware_predicate_outcomes'],
            symbolic_candidates=0,symbolic_validated=0,source='S5 S8',
            limit='Native nRF witness is API dispatch only. No physical SCCB validation. Underlying bus/RTOS branches are outside this projection.')
        broad=next(x for x in d['S8']['coverage'] if x['platform']==platform and x['scope']=='preserved_full_ov2640_configure')
        row('OV2640 '+platform,'preserved configure/MCU scope',broad['raw_outcomes'],None,
            simulated=broad['simulated_outcomes'],source='S8',
            limit='Raw scope preserved; controller/ISR/RTOS do not execute in API model. No full hardware-predicate classification asserted.')
    row('OV2640','48x48 / 64x64 frame capture',None,None,source='S11',
        limit='Unsupported by current compiled driver; no capture backend, frame or capture-transaction denominator. OV7670 is not substituted.')
    table(OUT/'coverage_ledger.csv',rows);dump(OUT/'coverage_ledger.json',rows)
    states=[]
    def state(subject,fifo,ready,delayed,timeout,origin,oracle,runtime,evidence):
        states.append(dict(subject=subject,fifo_empty=fifo,not_ready=ready,delayed_event=delayed,timeout=timeout,
            state_origin=origin,oracle=oracle,runtime=runtime,evidence=evidence))
    state('MPU6050 native/secure','Direct sample-register reads; FIFO-empty is not part of these transactions.',
        'Secure fetch: real sleep configuration and status readback; three persistent windows.',
        'Three 250-ms windows and six total same-call wake recoveries.',
        'External >=8-s observation; no firmware timeout claimed.',
        'Physical: ready/completion natural; sleep, NACK, SDA recovery actively induced. DNACK/LASTTX/OVERRUN outcomes not reproduced.',
        'Full-word masked candidate equality plus branch linkage; physical power/status readback and actual DMA/stack payload comparison.',
        'Default SDA recording rejected for uncommitted disable. Archived secure fetch may not return in the observation window.', 'S1 S2 S3 S12 S13')
    details={'MPU9250':'Signed raw conversion differs from signed reference; init does not check injected identity.',
        'MMA845X':'Selected MMA8451 identity 0x1a; signed read vectors match; wrapper waits for readiness ==1.',
        'MPL3115A2':'Pressure and temperature match, but status 0xdf differs from 0x08; readiness error handling is not a timeout.',
        'MAG3110':'Signed raw data match; third vector exceeds physical specified range and is a word-boundary robustness case.'}
    for name,detail in details.items():
        state(name,'Selected direct data/status registers; no FIFO-empty branch claimed.',
            'Synthetic permanent not-ready and ready after four polls.',
            'Synthetic controller completion after three polls.',
            'Not-ready, NACK and missing STOP exhaust external engine budgets; no software timeout inferred.',
            'Synthetic register/event/DMA fixtures; physical init address NACK measured separately (three boots). No physical normal-sample calibration.',
            'CPU payload vs declared signed/encoded fixture; full PC/MMIO trace replay. Actual init NACK/PC selected witness kept separate.',
            detail+' Short DMA and ERROR-with-completion can return success; source service executed, not newly generated template.', 'S5 S6 S7')
    state('DHT11','No FIFO interface in this GPIO pulse transaction.',
        'Synthetic no-response, stuck high/low, delayed-response and stopped-RTC cases.',
        'Protocol pulse schedules with 500/1000/2000-ns instruction quanta; no calibrated latency.',
        'Stuck-low and stopped-RTC init exhaust engine budget; source timing units and disabled error returns limit conclusions.',
        'Physical init failure/zero bootstrap output (three boots); synthetic five-byte pulse frames. No verified physical temperature sample.',
        'Aosong timing/checksum fixture vs reported humidity/temperature; physical failure return kept separately.',
        'All three nominal decoded vectors mismatch; zero status is not valid data. Bad-checksum input alone does not prove correct decoding.', 'S5 S6 S7')
    state('GPIO / motor interface','No FIFO in configure/toggle.',
        'Driver resource/configuration states vary through valid setup APIs; no peripheral ready bit in pinned configure scope.',
        'No timed actuator event measured; CPU atomic retries remain distinct.',
        'No motor feedback/settling/timeout transaction in evaluated scope.',
        'Physical paired configuration tests and actual digital-pad observations. Motor motion not observed.',
        'Return values, register/pad and resource-state oracle; manual complete 65-site data-origin audit.',
        '85/130 recorded outcomes, four retained atomic/resource outcomes unobserved. New current-ELF configure/toggle has six successful physical calls.', 'S4 S5 S9')
    state('OV2640 nRF/LPC','Current code has no capture FIFO, enqueue/dequeue or frame completion path.',
        'Explicit post-bootstrap bus-ready flag and PID/VER fixtures; no real OV2640 ready observation.',
        'Two failing SCCB attempts followed by success; sleep calls logged, no bus timing or delayed frame modeled.',
        'Original register access retries three times; no claimed frame timeout because capture backend is absent.',
        'Stateful selected SCCB API model plus strict API playback; nRF physical unsupported API probes are separate.',
        'Requested size/format vs SCCB register fields; full ARM PC and API request/response lineage; no pixel oracle.',
        'Repeated rejected/failed format can report success without bus writes; ignored table/read errors; stream stubs return 0, enqueue -88.', 'S5 S8 S11')
    table(OUT/'state_oracle_runtime.csv',states);dump(OUT/'state_oracle_runtime.json',states)
    sections=[
      ('Scope and current status',
       'This consolidated E1 insertion supersedes the separate E1 closure, current-source and sensor-simulation drafts for the present working basis. Submission-version matching is waived by the user. Each current source, configuration and ELF is still identified; 978 frozen implementation files remain unchanged. No device-by-platform Cartesian product is assumed. The declared five-sensor and two-platform camera simulation matrices are complete. The original successful OV2640 48x48/64x64 capture claim and full end-to-end generated-service claim are not established by these materials. [S5-S11]'),
      ('Coverage definition and evidence classes',
       'An outcome is a distinct conditional branch edge within a pinned ELF, declared entry/return boundary, helper/ISR scope and contract. IT-predicated instructions and unresolved dynamic transfers are disclosed separately. Raw denominators remain visible before any contract exclusions. Recorded paths grounded in hardware observations, selected native CPU branch witnesses, accepted symbolic candidates, model executions and generated-service deployments are separate columns. A blank value is unknown or not applicable, never an inferred zero. A zero current-campaign validation count means no credited validation in that campaign. Counts from different ELFs are never pooled. No 100% coverage requirement or whole-driver completeness claim is introduced. [S1-S9]'),
      ('Physical validation oracle',
       'For a candidate v, physical observation h and declared mask m, the control-observation oracle checks (h & m) == (v & m) after the prerequisite hardware operations have committed. Logs retain the instruction/register address, mask, candidate, individual reads and retry/error results. Bounded retries can observe a later state; they cannot force an arbitrary symbolic state. Only an accepted observation linked to the executed successor supports a validated branch outcome; native witnesses provide an additional independent check where collected. A failed access, missing precondition or default-zero substitute contributes no physical validation. Sensor payload bytes are actual device observations in the physical campaigns. [S2 S3 S12]'),
      ('MPU6050 recording and symbolic results',
       'The default native recording campaign observes 135/344 raw outcomes and 29/54 manually identified hardware/completion outcomes, or 29/34 after 20 fixed-contract exclusions. The default SDA recovery capture is rejected because TWIM disable remains queued while GPIO recovery starts. One separately declared Table-1-compatible direct-hardware rule for TWIM.ENABLE passes nine paired recovery recordings. Its union with the default campaign is 139/344 raw and 30/54 hardware/completion outcomes (30/34 retained); four retained outcomes remain unobserved. This union is explicitly across two policies, with no change to the frozen default. The separate symbolic experiment has 15 windows, 12 candidate values, three physical accepts, nine rejects and three budget fallbacks. Candidates select two immediate outcomes; exactly one distinct already-covered edge has accepted-candidate, physical, recorded and native-witness linkage. Three accepts are not three distinct branches. [S1 S2 S12]'),
      ('Actual not-ready and runtime behavior',
       'A different archived secure MPU ELF polls INT_STATUS before direct sample reads. Nine physical boots comprise three awake controls, three 250-ms sleep windows and three sleep windows of at least eight seconds. The three long windows do not return; after verified physical wake, all six sleeping calls complete the same in-flight fetch. Nine outputs match actual DMA/stack payloads. This scope has 18 raw outcomes and 10 hardware/completion outcomes, with only three selected native outcomes directly witnessed. Eight seconds is an external observation window, not an implemented timeout. The native and secure MPU denominators are not interchangeable. DNACK callback, DNACK controller, LASTTX-on-error and OVERRUN outcomes remain unreproduced, not infeasible. Direct-register fetches do not exercise FIFO-empty. [S1 S3]'),
      ('GPIO coverage and output oracle',
       'The pinned P0.28 configuration corpus retains 85 paired native/recorder cases and 85/130 raw outcomes; 41 previously documented contract exclusions leave 85/89, with four resource/atomic outcomes unobserved. The new manual data-origin audit covers all 65 conditional sites. Their predicates use API flags, pointers, configuration, driver RAM state, counters and CPU RAM atomic status; peripheral register reads feed read-modify-write values rather than these predicates. Six CPU atomic/concurrent-update sites are explicitly separate. Consequently the peripheral-value-dependent branch percentage is N/A, not 100%, and raw coverage remains 85/130. Six separate current-ELF configure/toggle calls verify digital output/pad behavior; they do not prove an attached motor moved or that generated services enforce the historical contract. [S4 S5 S9]'),
      ('Remaining sensors: executed models and failures',
       'Five byte-unchanged archived secure implementations were rebuilt and executed at their transaction boundaries. Selected TWIM/GPIO/RTC models run the actual transport and sensor instructions; printf and psa_write are ABI shims, with no full TF-M boot, IPC/isolation or interrupt-scheduling proof. There are 68 cases and 68 matching strict MMIO transcript playbacks. Read coverage is 16/20 (MPU9250), 19/20 (MMA845X), 22/26 (MPL3115A2), 18/24 (MAG3110) and 23/34 (DHT11). Their simulated hardware-related subsets are 8/8, 8/8, 8/8, 8/8 and 10/14; none is a physical validation count. Every read scope retains an unresolved PSA continuation. Initialization coverage is separate. [S6 S7]'),
      ('Sensor numerical and failure oracles',
       'Only seven of fifteen nominal-transfer vectors match every declared reference field: MPU9250 1/3, MMA845X 3/3, MPL3115A2 0/3, MAG3110 3/3, DHT11 0/3. MPL pressure/temperature individually match 3/3, while status is 0xdf rather than 0x08; its source exports an uninitialized status byte. Signed MPU conversion and DHT pulse decoding mismatches remain in the results. The MAG boundary vector is not asserted physically attainable. Four short-DMA cases and four synthetic ERROR-with-completion cases return success; the short-DMA outputs are incorrect. Twelve I2C reads and two DHT initializations exhaust external engine budgets. Ten malformed output-size cases return errors. These results describe the actual frozen service code under declared model stimuli; they do not validate a new synthesis route. [S7]'),
      ('Physical startup evidence stays separate',
       'Thirty current-source physical boots include twelve real I2C address-NACK initializations with no return within eight seconds, three failed DHT initializations followed by zero bootstrap reads, six GPIO configure/toggle calls verified at the digital input, six unsupported camera-format probes and three unsupported enqueue probes. Startup NACK witnesses are not sample-read coverage. DHT zero fields are not valid temperature measurements. No new physical camera SCCB transaction or LPC55S69 run is claimed. [S5]'),
      ('OV2640: two-platform configuration campaign',
       'The unchanged nRF5340 and LPC55S69 OV2640 ELFs each run 103 declared cases: normal/wrong identity and bus readiness; retry and persistent SCCB errors; all 21 advertised RGB565/JPEG formats; unsupported formats; ten control IDs and boundary values; repeated configuration/control calls; and stream/enqueue probes. In total 206 model cases execute 606 top-level calls, followed by 206 strict API transcript playbacks. All playbacks match. All 42 advertised-format checks produce the requested final size and image-mode registers. These are register-oracle results, not captured-image results. The driver/API projection observes 73/78 raw outcomes and 14/14 selected peripheral-response outcomes on each ELF. The original broader configure scopes remain 696 and 564 outcomes; only 30 in each are observed by these configuration calls. Underlying controller/ISR/RTOS branches are not credited. [S8 S11]'),
      ('Camera failure behavior and capture limit',
       'The camera executes real ARM retry/configuration code but intercepts bus configure/transfer and sleep at the SCCB API boundary. It models selected two-bank registers, identity, reset and explicit errors, with no calibrated sensor, bus timing, DVP/DMA or pixel generation. On both ELFs an unsupported 48x48 or 64x64 request returns -134 first, then an identical request returns 0 without bus work because the rejected format was cached. A failed valid-format write also poisons the cache and can make a later retry report success without reconfiguration. Certain table/configure failures and exhausted control reads are not propagated; -3 control levels select the address-table row as data; identity failures return unsigned 237. Stream start/stop are stubs returning 0 while enqueue returns -88. Neither ELF advertises 48x48/64x64 nor implements enqueue/dequeue. No frame was captured, and the archived OV7670 implementation is not OV2640 evidence. [S8 S11]'),
      ('Representative states and claim boundary',
       'The accompanying state_oracle_runtime table explicitly distinguishes naturally observed physical operation, actively induced physical states, synthetic model states and states not reproduced. For the four new I2C services, readiness and delayed completion are declared poll schedules; missing STOPPED and short DMA are synthetic controller faults with no blanket silicon-reachability claim. DHT uses declared pulse timings and instruction quanta, with no physical timing calibration. GPIO has no peripheral-ready/FIFO feedback in this scope. Camera retry completion is modeled, whereas a frame timeout cannot be measured without a capture path. Replay faithfulness remains a claim about validated transaction paths under their contracts. Matching harness playback alone cannot establish deployment behavior for a hardware state absent from validated paths. Actual observed non-return, incorrect outputs, rejected capture and unsupported APIs remain explicit. [S1-S9]'),
      ('What remains required for the full original claim',
       'The reporting package supplies the current identities, scoped denominators, state/oracle matrix, negative results and claim limits. Full E1 sign-off remains partial because OV2640 bounded capture has no executable backend or frame evidence, and the remaining transactions lack original-recorder-to-generated-service deployment lineage and physical/model calibration. A real LPC55S69 is required only for claims assigned to that board; this is not a requirement to test every peripheral on both boards. Four retained MPU outcomes may remain disclosed as unvalidated; reaching 100% is not a closure condition. Successful OV2640 48x48/64x64 capture and universal bounded-failure claims must stay unsupported in the paper until corresponding evidence exists. Submission-version matching is not a blocker. The original paper PDF is unchanged; the supplied source is an E1 insertion and the PDF is a standalone review document.')]
    doc=dict(title='E1 consolidated evidence: coverage, validation and runtime behavior',date='17 October 2026',
        sections=[dict(title=t,text=p) for t,p in sections],coverage=rows,state_oracle_runtime=states,
        references=SOURCES,provenance=provenance)
    dump(OUT/'document_data.json',doc)
    short_rows=[['Subject / scope','Raw observed / total','Evidence class','Peripheral outcomes']]
    short_rows += [
      ['MPU6050 default','135 / 344','Physical-grounded recording','29 / 54'],
      ['MPU6050 policy union','139 / 344','Physical-grounded recording','30 / 54'],
      ['MPU6050 secure','3 / 18','Selected native witnesses','3 / 10'],
      ['GPIO configure','85 / 130','Physical paired recording','N/A; CPU state separate']]
    for r in rows:
        if r['transaction']=='secure read' or r['transaction']=='camera APIs; bus/sleep boundary':
            short_rows.append([r['subject'],str(r['simulated_outcomes'])+' / '+str(r['raw_outcomes']),
                'Simulation only',str(r['simulated_peripheral_outcomes'])+' / '+str(r['peripheral_outcomes'])])
    short_rows.append(['OV2640 frame capture','Unavailable','Unsupported current backend','Unavailable'])
    source=[r'\documentclass[10pt]{article}',r'\usepackage[T1]{fontenc}',r'\usepackage[margin=0.8in]{geometry}',
        r'\usepackage{longtable,booktabs,hyperref}',r'\title{'+tex(doc['title'])+'}',r'\author{}',r'\date{17 October 2026}',
        r'\begin{document}',r'\maketitle']
    for i,(title,p) in enumerate(sections):
        source.extend([r'\section*{'+tex(title)+'}',tex(p)])
        if i==1:
            source.append(r'\begin{longtable}{p{0.24\textwidth}p{0.17\textwidth}p{0.27\textwidth}p{0.20\textwidth}}\toprule')
            for j,r in enumerate(short_rows):
                source.append(' & '.join(tex(x) for x in r)+r' \\'+(r'\midrule' if j==0 else ''))
            source.append(r'\bottomrule\end{longtable}')
    source.append(r'\section*{Evidence references}')
    source += ['['+k+'] '+r'\path{revision_artifacts/'+v+'}'+r'\par' for k,v in sorted(SOURCES.items(),key=lambda x:int(x[0][1:]))]
    source.append(r'\end{document}');(OUT/'e1_consolidated_insert.tex').write_text('\n\n'.join(source)+'\n')
    # Standalone PDF from the same content data; explicitly not a TeX compilation.
    sys.path.insert(0,'/tmp/e1_report_deps')
    from reportlab.lib import colors
    from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
    from reportlab.lib.enums import TA_LEFT
    from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Table,TableStyle
    from reportlab.lib.pagesizes import A4
    styles=getSampleStyleSheet();styles.add(ParagraphStyle(name='BodyE1',fontName='Helvetica',fontSize=9,leading=12,spaceAfter=7))
    styles.add(ParagraphStyle(name='CellE1',fontName='Helvetica',fontSize=7.5,leading=10,wordWrap='CJK'))
    story=[Paragraph(escape(doc['title']),styles['Title']),Paragraph(doc['date'],styles['Normal']),Spacer(1,12)]
    for i,(title,p) in enumerate(sections):
        story.extend([Paragraph(escape(title),styles['Heading2']),Paragraph(escape(p),styles['BodyE1'])])
        if i==1:
            data=[[Paragraph(escape(x),styles['CellE1']) for x in r] for r in short_rows]
            t=Table(data,colWidths=[126,99,145,113],repeatRows=1,hAlign='LEFT')
            t.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e6edf5')),
                ('VALIGN',(0,0),(-1,-1),'TOP'),('LINEBELOW',(0,0),(-1,0),0.5,colors.grey),
                ('ROWBACKGROUNDS',(0,1),(-1,-1),[colors.white,colors.HexColor('#f6f8fa')]),
                ('TOPPADDING',(0,0),(-1,-1),5),('BOTTOMPADDING',(0,0),(-1,-1),5)]))
            story.extend([t,Spacer(1,10)])
    story.append(Paragraph('Evidence references',styles['Heading2']))
    for k,v in sorted(SOURCES.items(),key=lambda x:int(x[0][1:])):
        story.append(Paragraph(escape('['+k+'] revision_artifacts/'+v),styles['CellE1']))
    def page_number(canvas,document):
        canvas.setFont('Helvetica',8);canvas.drawString(42,24,'E1 working evidence - physical, model and generated results remain separate')
        canvas.drawRightString(A4[0]-42,24,str(document.page))
    SimpleDocTemplate(str(OUT/'E1_consolidated_evidence.pdf'),pagesize=A4,leftMargin=42,rightMargin=42,
        topMargin=38,bottomMargin=42,title=doc['title']).build(story,onFirstPage=page_number,onLaterPages=page_number)
    requirements=[
      dict(id='E1-A',status='supplied_for_available_transactions_capture_missing',evidence=['coverage_ledger.csv'],
           remaining='No capture implementation/denominator for OV2640 48x48/64x64; broad native scopes retain unresolved transfers.'),
      dict(id='E1-B',status='separated_counts_supplied_with_explicit_gaps',evidence=['coverage_ledger.csv'],
           remaining='Current model campaigns add zero physical/symbolic/generated coverage; missing original pipeline evidence is retained.'),
      dict(id='E1-C',status='oracles_documented_for_measured_cases',evidence=['state_oracle_runtime.csv'],
           remaining='Uncalibrated peripheral models cannot establish physical feasibility.'),
      dict(id='E1-D',status='all_eight_classes_accounted',evidence=['state_oracle_runtime.csv'],
           remaining='Unreproduced MPU conditions remain unvalidated; FIFO non-applicability is transaction-specific.'),
      dict(id='E1-E',status='actual_source_runtime_measured_generated_lineage_incomplete',evidence=['document_data.json'],
           remaining='Need original-recorder/generated-service deployment lineage for remaining subject claims; camera capture runtime absent.'),
      dict(id='E1-F',status='claim_limits_supplied',evidence=['e1_consolidated_insert.tex'],
           remaining='Source integration into the editable paper is not performed; original PDF preserved.')]
    completion=dict(whole_e1_complete=False,submission_version_identity_required=False,original_technique_changed=False,
        declared_sensor_simulation_complete=True,declared_camera_simulation_complete=True,
        total_model_cases=274,total_strict_transcript_playbacks=274,
        source_scoped_gpio_annotation_complete=True,requirements=requirements,
        report_formats=['JSON','CSV','LaTeX source','standalone PDF rendered from shared content'],
        pdf_is_original_paper=False,pdf_is_tex_compilation=False,
        not_required_for_closure=['100% branch coverage','Submission-version matching','Every peripheral on both platforms'],
        remaining_required_for_original_claim=['OV2640 bounded-capture implementation and 48x48/64x64 frame evidence.',
          'Transaction-specific original-recorder / symbolic where claimed / generated-service runtime lineage for remaining subjects.',
          'Physical normal-sample and model-calibration evidence, plus LPC55S69 physical evidence for claims assigned to that board.'],
        provenance=provenance)
    dump(OUT/'completion.json',completion)
    print(json.dumps(dict(coverage_rows=len(rows),peripheral_classes=len(states),model_cases=274,whole_e1_complete=False),indent=2))

if __name__=='__main__':main()
