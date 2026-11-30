#!/usr/bin/env python3
"""Build the current E1 addendum from audited capture/deployment evidence."""
import csv
import hashlib
from html import escape
import json
from pathlib import Path
import shutil
import sys
from run_e1_capture_host import ROOT,digest

BASE=ROOT/'revision_artifacts';OUT=BASE/'e1_bridge_completion_20261017'
CAP=BASE/'e1_capture_bridge_20261017';SENSOR=BASE/'e1_sensor_service_bridge_20261017'
def dump(name,data):(OUT/name).write_text(json.dumps(data,indent=2,sort_keys=True)+'\n')
def tex(text):
    for a,b in [('\\',r'\textbackslash{}'),('&',r'\&'),('%',r'\%'),('_',r'\_'),('#',r'\#')]:text=text.replace(a,b)
    return text

def main():
    summary=json.loads((OUT/'summary.json').read_text())
    assert summary['software_and_available_board_campaign_complete']
    contracts=[]
    for platform in ['nrf','lpc']:
        path=BASE/'e1_camera_20261017/formal'/platform/'format_rgb565_160x120/model/result.json'
        r=json.loads(path.read_text());state=r['state']
        assert (state['output_width'],state['output_height'],state['image_mode'])==(160,120,8)
        assert all(c['returned'] and c['return_value']==0 for c in r['calls'])
        contracts.append(dict(platform=platform,source=str(path.relative_to(ROOT)),sha256=digest(path),
            width=160,height=120,image_mode=8,
            boundary='Existing SCCB configuration oracle is compatible with the new DVP fixture contract; these are separate stages, not one physical capture.'))
    dump('camera_mode_contract.json',contracts)
    sections=[
      ('What is now executable',
       'The new revision-only camera adapter consumes a complete 160x120, two-byte RGB565 DVP frame and returns a centered 48x48 or 64x64 region. It checks frame synchronization, exactly 120 lines and 320 bytes per line, input errors, capacity, a clock deadline and a sample budget. Failure clears partial image storage and exports zero valid bytes. The existing OV2640 driver remains unchanged. Its 160x120 RGB565 register oracles on both platforms are compatible with the adapter input contract; no native 48x48/64x64 sensor mode or combined physical pipeline is claimed. The adapter, fixture backend and contract-header emitter are new manual engineering, not output of the original recorder/generator.'),
      ('Capture execution and numerical oracle',
       'Fifty host fixture cases and four independent random-waveform cases pass. The random-waveform tests supply independently generated wire bytes and compare every returned pixel byte against a separate crop oracle. Both clock edges, inverted synchronization polarities, repeated levels and clock wrap are exercised. Three additional tests use the host real monotonic clock with a 20-ms deadline and absent frame input; returns occur in approximately 20.02-21.30 ms including host scheduling. These are host observations, not a hard real-time guarantee. Each of two new ARM ELFs passes 42 cases without success shims. Full basic-block traces establish 65/80 conditional outcomes in each e1_capture projection. Callback/library bodies are excluded from that projection; five indirect callback call sites and all unobserved outcomes are enumerated. No physical peripheral branch count is inferred.'),
      ('Actual camera test-service deployment',
       'The same adapter and software DVP producer run inside a new TF-M secure partition on the available nRF5340. Three cold boots each execute 82 non-secure-to-secure service calls, totaling 246. Complete ROI bytes, transport status, output lengths, buffer guards, error suppression and normal recovery after each failing case match their independent oracles. The largest observed full service latency is %.3f ms. The fixture advances its own protocol clock; this latency includes CPU/IPC/software-model work and is not camera frame rate or a physical-frame deadline. Images saved by the experiment are synthetic test pixels received through the capture code. The physical camera-frame count remains zero. Original application flash was backed up, verified and restored.'%(summary['camera']['max_fixture_service_us']/1000)),
      ('Five source services now run through real TF-M IPC',
       'All 68 earlier sensor-model MMIO transcripts are converted into explicit test programs, with input trace, original ELF, generator and program hashes. Five new secure images retain the archived sensor and transport source bytes. A new test service intercepts only the MMIO helper boundary, output recording and console printing; the old startup/SPU debug manager is not called. It relocates DMA pointer values to the current buffers and copies the recorded receive payload into those buffers. The test input is consumed through real PSA reads; the external request and result use real TF-M IPC. Each sensor also receives an unexpected-address case followed by a normal recovery call: 78 actual CPU/service calls in total. All access-sequence, return-code and output-shape checks match. TX DMA payload bytes were absent from the original MMIO trace and are not compared. This is source-service deployment with generated test fixtures, not generation of a replacement sensor driver.'),
      ('Failures are retained as experimental results',
       'Seven of fifteen nominal vectors match all independent numerical fields: MPU9250 1/3, MMA845X 3/3, MPL3115A2 0/3, MAG3110 3/3 and DHT11 0/3. Signed MPU conversion and DHT pulse-decoding defects reproduce on the actual CPU. MPL pressure and temperature still match, but its undefined status byte is now 0x4f rather than the earlier 0xdf; neither equals the supplied status 0x08. Its padding is also excluded only from defined-byte comparisons, with raw bytes retained. Three short-DMA data outputs differ from the old model: MMA845X, MPL3115A2 and MAG3110. In the archived transport a short amount returns before copying the caller buffer, while the higher adapter reports success; the caller can consequently export uninitialized data. These discrepancies remain failures, not successful sensor samples. A first strict comparison campaign stopped at this discrepancy and is preserved separately; the completed campaign reports protocol fidelity and data accuracy in separate fields.'),
      ('Bounds and unrepresented states',
       'Twelve I2C reads and two DHT initializations consume their finite supplied transcript without returning from the original callback. The new test harness aborts at exhaustion, records which phase stopped and returns -110 through IPC; this is an external execution bound, not a new timeout inside the frozen driver. Five deliberately unexpected MMIO-address inputs return -74 from the test bridge, followed by five successful normal replay calls. The camera adapter itself handles absent VSYNC/HREF, stuck PCLK, short or long lines, early frame end, extra rows, missing final sync and source read failure. Its clock callback and port callback must be nonblocking and correctly calibrated by any future physical backend. Tests with synthetic clocks and selected signal values cannot establish silicon reachability, pin timing or optical correctness.'),
      ('Earlier E1 evidence remains separate',
       'The current ledger retains all eight peripheral classes. MPU6050 default physical-grounded recording is 135/344 raw; a separately declared TWIM.ENABLE placement policy yields a 139/344 union, with 30/54 hardware/completion outcomes and 30/34 after fixed-contract exclusions. Its symbolic campaign has twelve candidates, three physical accepts, nine rejects and three budget fallbacks; only one distinct already-covered edge has full accepted-candidate/native linkage. The different secure MPU scope retains its own 18-outcome denominator and nine physical not-ready/wake runs. GPIO remains 85/130 raw, with a full 65-site predicate-origin audit and real digital-pad observations; motor motion is not measured. The unchanged five-sensor model campaign remains 68 cases plus 68 strict playbacks. The unchanged camera API campaign remains 206 cases plus 206 strict playbacks, 42/42 advertised-format register matches and 73/78 driver/API outcomes per ELF. These old numerators are never transferred to new ELFs.'),
      ('Scope of the completed supplement',
       'The missing camera software path, pixel oracle, two ARM builds, full source-service IPC deployments, generated fixture programs, source/ELF identities, fault/recovery cases and review materials are now supplied for the declared model scope. All 978 frozen implementation files remain unchanged. The new sensor images have separately enumerated static read scopes; no dynamic branch trace was collected from their actual CPU service runs. Full verification of the original claim still requires calibrated physical camera/sensor inputs and any LPC hardware claim, plus the original recorder-to-synthesized-service lineage. Header emission and test-program generation do not supply that lineage. Submission-version matching and 100% coverage are not completion conditions. The source paper PDF is unchanged; the accompanying LaTeX is a new insertion source and the standalone PDF is rendered from these same paragraphs.'),
      ('Reference and reproducibility',
       'OV2640 signal definitions follow the vendor datasheet hosted by Espressif, https://dl.espressif.com/dl/schematics/Camera_OV2640.pdf, especially digital-port timing and COM10 polarity/edge configuration. The test contract selects sampling edge explicitly and tests both; it does not infer a physical board setting from prose defaults. All authoritative paths, exact commands, excluded preliminary runs, raw frames, client memory dumps, model input programs, firmware, source snapshots, trace hashes and flash restore records are listed in REPRODUCE.txt and summary.json.')]
    dump('document_data.json',dict(title='E1 addendum: bounded camera capture and deployed source-service tests',
        sections=[dict(title=t,text=p) for t,p in sections],summary_sha256=digest(OUT/'summary.json'),
        datasheet_url='https://dl.espressif.com/dl/schematics/Camera_OV2640.pdf'))
    source=[r'\documentclass[10pt]{article}',r'\usepackage[margin=0.8in]{geometry}',r'\usepackage{hyperref}',
        r'\title{E1: bounded camera capture and deployed source-service tests}',r'\author{}',r'\date{17 October 2026}',r'\begin{document}',r'\maketitle']
    for t,p in sections:source += [r'\section*{'+tex(t)+'}',tex(p)]
    source.append(r'\end{document}');(OUT/'e1_bridge_insert.tex').write_text('\n\n'.join(source)+'\n')
    sys.path.insert(0,'/tmp/e1_report_deps')
    from reportlab.lib import colors
    from reportlab.lib.styles import getSampleStyleSheet,ParagraphStyle
    from reportlab.lib.pagesizes import A4
    from reportlab.platypus import SimpleDocTemplate,Paragraph,Spacer,Table,TableStyle,Image
    from PIL import Image as PILImage
    styles=getSampleStyleSheet();styles.add(ParagraphStyle(name='BodyE1Bridge',fontSize=9,leading=11.5,spaceAfter=7))
    story=[Paragraph('E1: bounded camera capture and deployed source-service tests',styles['Title']),
        Paragraph('17 October 2026 | Physical CPU execution with explicitly synthetic peripheral inputs',styles['Normal']),Spacer(1,10)]
    for i,(t,p) in enumerate(sections):
        story.extend([Paragraph(escape(t),styles['Heading2']),Paragraph(escape(p),styles['BodyE1Bridge'])])
        if i==1:
            images=[]
            for side,index in [(48,0),(64,41)]:
                # Select exact real-CPU output for seed=7, falling edge.
                m=json.loads((CAP/'board_v1/manifest.json').read_text())
                row=next(r for r in m['rows'] if r['repeat']==1 and r['name']=='roi%d_edge0_seed7'%side)
                from run_e1_capture_board import Evidence
                e=Evidence.from_buffer_copy((CAP/'board_v1'/row['evidence']).read_bytes())
                data=bytes(e.output[:e.output_length]);rgb=[]
                for j in range(0,len(data),2):
                    value=(data[j]<<8)|data[j+1];rgb.extend([((value>>11)&31)*255//31,((value>>5)&63)*255//63,(value&31)*255//31])
                image=PILImage.frombytes('RGB',(side,side),bytes(rgb));path=OUT/('synthetic_roi_%d.png'%side);image.save(str(path))
                images.append([Paragraph('%dx%d synthetic ROI (actual CPU output)'%(side,side),styles['BodyE1Bridge']),Image(str(path),width=110,height=110)])
            story.append(Table([[images[0][0],images[1][0]],[images[0][1],images[1][1]]],colWidths=[230,230]))
        if i==3:
            data=[['Subject','Actual IPC calls','Nominal numerical matches']]+[[r['subject'],str(r['service_calls']),str(r['nominal_all_fields_correct'])+'/3'] for r in summary['sensors']['details']]
            table=Table(data,colWidths=[155,140,170],repeatRows=1)
            table.setStyle(TableStyle([('BACKGROUND',(0,0),(-1,0),colors.HexColor('#e6edf5')),('GRID',(0,0),(-1,-1),.3,colors.grey),('BOTTOMPADDING',(0,0),(-1,-1),3)]));story.append(table)
    def footer(c,d):
        c.setFont('Helvetica',8);c.drawString(42,23,'Model inputs | Real CPU/TF-M deployment | No physical camera/sensor sample credit')
        c.drawRightString(A4[0]-42,23,str(d.page))
    SimpleDocTemplate(str(OUT/'E1_capture_and_deployment_addendum.pdf'),pagesize=A4,leftMargin=42,rightMargin=42,topMargin=40,bottomMargin=42,
        title='E1: bounded camera capture and deployed source-service tests').build(story,onFirstPage=footer,onLaterPages=footer)
    (OUT/'结果说明.txt').write_text('''本轮已完成的软件与可用开发板实验：
1. 新增有帧长度、采样预算、时钟截止和失败清零检查的 DVP 采集适配器。
   输入为 160×120 RGB565，输出为中央 48×48 或 64×64 裁剪，不冒充传感器原生分辨率。
2. 54 项主机功能验证、3 项真实单调时钟检查；两份 ARM 固件各 42 项用例通过。
   新采集函数分别观察到 65/80 个条件分支结果，保留未覆盖项。
3. nRF5340 上真实 TF-M IPC 摄像头测试 3 轮、246 次调用通过；输入像素由软件外设提供。
4. MPU9250、MMA845X、MPL3115A2、MAG3110、DHT11 共 68 份模型记录转为测试输入。
   加上 5 次未预期访问与 5 次恢复，真实安全服务共执行 78 次，访问序列/返回结构检查全部相符。
5. 数值正确性没有粉饰：15 个正常向量只有 7 个全部字段正确。3 个短 DMA 输出与旧仿真不同，保留为未初始化数据缺陷。
6. 正式实验均已核验恢复原固件，978 个冻结实现文件未改动。

本轮解决了“没有可执行抓帧代码”和“其余传感器只在模拟器边界执行、没有真实 IPC 部署测量”的软件缺口。
实际 OV2640 的引脚、像素时序、光学图像，以及缺席传感器的物理采样仍需真实设备输入。
新增的配置头生成器和测试记录转换器不等于原论文的 recorder→生成驱动链路；因此未将完整原始 E1 声明标成已验证。

入口：E1_capture_and_deployment_addendum.pdf；结果摘要：summary.json；复现：REPRODUCE.txt。
历史实验和失败试验完整保留；本 PDF 是增补文件，不修改原论文 PDF。
''')
    scripts=OUT/'scripts';scripts.mkdir(exist_ok=True)
    for name in ['analyze_e1_bridges.py','build_e1_bridge_materials.py','generate_e1_sensor_programs.py',
                 'run_e1_sensor_service_board.py','check_e1_capture_deadline.py']:
        shutil.copy2(str(ROOT/'tools'/name),str(scripts/name))
    print(str(OUT/'E1_capture_and_deployment_addendum.pdf'))

if __name__=='__main__':main()
