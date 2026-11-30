#!/usr/bin/env python3
"""Render E1 coverage tables, revision insertion, and reproducibility material."""
import csv
import hashlib
from html import escape
import json
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'revision_artifacts'
OUT = BASE / 'e1_coverage_complete_20261017'


def read(path):
    return json.loads(path.read_text())


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def save(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + '\n')


def tex(value):
    return ''.join({'\\': r'\textbackslash{}', '&': r'\&', '%': r'\%', '_': r'\_',
                    '#': r'\#', '{': r'\{', '}': r'\}'}.get(c, c) for c in str(value))


def main():
    summary = read(OUT / 'summary.json')
    rows = read(OUT / 'coverage.json')
    assert summary['coverage_reporting_complete'] and len(rows) == 28
    primary = [r for r in rows if r['group'] != 'initialization_appendix']
    original = [r for r in primary if r['group'] == 'original']
    extensions = [r for r in primary if r['group'] != 'original']
    init = [r for r in rows if r['group'] == 'initialization_appendix']
    states = read(BASE / 'e1_bridge_completion_20261017/state_oracle_runtime.json')
    save(OUT / 'state_oracle_runtime.json', states)
    shutil.copyfile(str(BASE / 'e1_bridge_completion_20261017/state_oracle_runtime.csv'), str(OUT / 'state_oracle_runtime.csv'))
    references = read(BASE / 'e1_integrated_20261017/document_data.json')['references']
    save(OUT / 'state_evidence_references.json', references)
    sections = [
        ('Declared scope and metric',
         'The revision plan (Comment 2 response, page 4) promises transaction-scoped hardware-dependent branch coverage and explicit reporting of unvalidated outcomes; it does not require 100% coverage. This completed reporting package covers all eight declared peripheral classes using current pinned builds. The table contains 18 primary rows and 10 separately reported initialization rows. These rows are different or overlapping scopes, not independent devices to be summed. Submission-version identity is waived; source/configuration/ELF identity remains mandatory. The original camera capture transaction is unsupported in the current driver and has no inferable denominator; the new capture algorithm is identified separately.'),
        ('Denominator and evidence semantics',
         'One outcome is a distinct conditional-branch source/successor pair in one ELF and declared transaction scope. H is the manually reviewed driver/transport hardware-dependent slice, including relevant hardware-derived completion/data/protocol state. API arguments, pure software counters, crop indexing, diagnostic formatting and unrelated RTOS internals are outside H; their branches remain visible in each raw scope. IT-predicated instructions and unresolved indirect transfers are listed separately in scopes.json. This is a post-hoc binary/source audit, not an automated whole-program taint or feasibility proof. The eight larger diagnostic/MCU closures are retained in auxiliary_scope_inventory.json and are not silently substituted by API projections.'),
        ('Reading the coverage tables',
         'G is the union of outcomes grounded in real MMIO observations through the original hybrid recorder or selected native physical witnesses; it is not a full native instruction trace. S is distinct symbolically selected / physically accepted-and-executed outcomes. M is model-observed outcomes. N(M) is actual native CPU branch witnesses with model input and never contributes to G. U is H minus G before contract exclusions. A zero means no credited outcome in the declared campaign; it does not prove impossibility. Symbolic exploration was attempted only for the MPU native campaign. H=0 is reported as N/A, never 100%.'),
        ('Physical and symbolic findings',
         'MPU6050 default recording remains 135/344 raw and 29/54 H. The separately declared TWIM.ENABLE hardware-placement policy produces a 139/344 union and 30/54 H. Twenty existing fixed-contract hardware exclusions yield 29/34 and 30/34 retained coverage; raw denominators stay visible. The symbolic campaign has 15 windows, 12 candidate values, 3 physical accepts, 9 rejects and 3 budget fallbacks: two selected immediate outcomes and one distinct validated outcome, already covered. Counts of candidates, accepts and service calls are not coverage numerators. The separate secure MPU scope has 3/10 selected physical H outcomes. GPIO configuration has 85/130 raw outcomes (85/89 retained) and no peripheral-value-dependent predicate, so its H ratio is N/A.'),
        ('New exact-ELF measurements',
         'All 68 sensor input programs were rerun against the exact five deployed secure ELFs. Complete phase-labelled block traces were independently reduced to branch outcomes. Every one of the 76 observed read outcomes was then witnessed on the actual nRF CPU using hardware-only FPB breakpoints and single stepping; saved registers/xPSR independently predict the observed successor. Initialization executes before each read and is reported separately. Only PSA input/output boundaries are intercepted in ARM emulation. The model interpreter, archived sensor and transport instructions execute. These witnesses validate CPU execution under the supplied test data, not physical sensors or the original synthesis route. Flash was freshly backed up, verified, and restored.'),
        ('Camera coverage completion',
         'Each unchanged camera/API ELF retains 73/78 raw and 14/14 modeled H outcomes. The new capture ELFs previously observed 65/80 raw outcomes in 42 cases each. Thirteen additional direct-call cases per ELF exercise six null-pointer boundaries, invalid side/HREF/VSYNC arguments, first-pixel sync release, frame sync with active HREF, simultaneous line/frame start, and frame sync at line end. The union is 78/80 raw per ELF. Two state-dispatch outcomes remain unobserved and are not excluded. Their state invariants are a source-level explanation, not a machine-checked reachability proof. The new algorithm consumes modeled 160x120 RGB565 and emits centered 48/64 ROIs; these are not claimed native sensor modes. The existing 246 real TF-M calls validate synthetic output bytes and error handling, without per-edge camera traces or physical optical/DVP timing validation.'),
        ('States, oracle and unrepresented runtime behavior',
         'Physical MPU readiness/completion is naturally observed; sleep/wake, address NACK and SDA recovery are actively induced and checked against status/physical DMA data. DNACK, LASTTX-on-error and OVERRUN gaps remain explicit. FIFO-empty does not apply to the evaluated direct sample-register transactions. For the other sensors, readiness, delayed completion, malformed length and stuck inputs are model stimuli; four current I2C initialization NACK edges are separately observed on physical hardware. Twelve I2C reads and two DHT initializations exhaust the supplied external execution budget. Harness -110 is not an implemented original-driver timeout. Unexpected transcript access returns harness -74; normal recovery is tested separately. The complete per-device state/observation/oracle/runtime matrix is supplied as state_oracle_runtime.csv.'),
        ('Numerical correctness and evidence limits',
         'Coverage does not establish correct sensor values. Only 7/15 nominal sensor vectors match every reference field. Signed MPU conversion, DHT pulse decoding, MPL uninitialized status/padding and short-DMA success-with-invalid-output remain recorded failures. The new source-service bridge and capture adapter are manual integration with generated test fixtures, not the original recorder-to-generated-driver lineage. Missing physical sensors/camera and LPC hardware observations receive zero physical credit. The original successful capture claim and full original synthesis/physical-system claims remain unverified. This reporting completion makes every declared coverage count, missing witness and scope boundary reviewable; it does not turn these limitations into successful experiments.'),
        ('Reproduction and audit',
         'branch_outcomes.csv provides every source/successor address, instruction bytes, predicate origin, exclusion, evidence class and witness reference. hardware_unvalidated_outcomes.csv is the complete missing-physical-witness list; model_unobserved_outcomes.csv retains the new scopes\' model gaps. summary.json pins the consumed evidence hashes, including all 978 unchanged frozen implementation files. REPRODUCE.txt gives the model, board and reporting commands. The PDF is rendered from this document_data.json; matching LaTeX source is provided uncompiled. Earlier evidence archives are retained, not rewritten.')]
    requirements = [
        dict(id='E1-A', status='reported', deliverable='Entry/exit, ELF/config, helpers/ISRs, denominator, exclusions, unresolved transfers', artifacts=['scopes.json', 'auxiliary_scope_inventory.json', 'branch_outcomes.csv', 'unsupported_transaction.json']),
        dict(id='E1-B', status='reported', deliverable='Distinct symbolic, physical-grounded, native-model, model and unvalidated outcomes', artifacts=['coverage.csv', 'branch_outcomes.csv', 'hardware_unvalidated_outcomes.csv']),
        dict(id='E1-C', status='reported', deliverable='Oracle and candidate/observation/branch evidence lineage', artifacts=['state_oracle_runtime.csv', 'sensor_native_v1/manifest.json', 'summary.json']),
        dict(id='E1-D', status='reported', deliverable='Induced/natural/unreproduced states; FIFO/readiness/delay/timeout applicability', artifacts=['state_oracle_runtime.csv', 'hardware_unvalidated_outcomes.csv']),
        dict(id='E1-E', status='reported_with_negative_results', deliverable='Actual runtime behavior and limits for absent validated paths', artifacts=['state_oracle_runtime.csv', 'unsupported_transaction.json', '结果说明.txt']),
        dict(id='E1-F', status='reported', deliverable='Replay/coverage claim bounded to evidenced transactions; no 100% promise', artifacts=['document_data.json', 'coverage.csv'])]
    save(OUT / 'requirement_completion.json', dict(coverage_reporting_complete=True,
         experimental_success_for_all_original_claims=False, requirements=requirements))
    data = dict(title='E1: transaction-scoped hardware-dependent branch coverage', date='17 October 2026',
                sections=[dict(title=t, text=p) for t, p in sections], tables=rows,
                summary_sha256=digest(OUT / 'summary.json'), requirements=requirements)
    save(OUT / 'document_data.json', data)
    render_pdf(data, original, extensions, init)
    render_tex(data, original, extensions, init)
    render_text(summary, rows)
    scripts = OUT / 'scripts'; scripts.mkdir(exist_ok=True)
    for name in ['run_e1_sensor_service_coverage.py', 'run_e1_sensor_edge_witnesses.py',
                 'run_e1_capture_edge_cases.py', 'e1_coverage_predicates.py', 'complete_e1_coverage.py',
                 'build_e1_coverage_materials.py']:
        shutil.copyfile(str(ROOT / 'tools' / name), str(scripts / name))
    save(OUT / 'materials_receipt.json', dict(document_data_sha256=digest(OUT / 'document_data.json'),
        pdf_sha256=digest(OUT / 'E1_coverage_report.pdf'), latex_sha256=digest(OUT / 'e1_coverage_insert.tex'),
        latex_compiled=False, builder_sha256=digest(Path(__file__))))


def label(row):
    scope = row['scope']
    if scope.startswith('mpu6050.native.'):
        return 'MPU6050 native ' + ('default' if scope.endswith('default') else 'policy union')
    if scope == 'mpu6050.secure.read': return 'MPU6050 secure read'
    if scope.startswith('gpio.'): return 'GPIO / motor interface'
    if scope.startswith('ov2640.'): return 'OV2640 APIs / ' + scope.split('.')[1]
    if scope.startswith('capture.'): return 'New capture / ' + scope.split('.')[1]
    return row['subject'] + (' bridge' if '.bridge.' in scope else ' current') + (' init' if scope.endswith('.init') else ' read')


def table_data(rows):
    data = [['Transaction', 'Raw', 'H', 'G/H', 'S sel/val', 'M/H', 'N(M)/H', 'U']]
    for r in rows:
        h = r['hardware_outcomes']
        ratio = lambda n: '%d/%d' % (n, h) if h else 'N/A'
        data.append([label(r), str(r['raw_outcomes']), str(h), ratio(r['physical_grounded_hardware_union']),
                     '%d/%d' % (r['symbolic_selected_hardware'], r['symbolic_validated_hardware']),
                     ratio(r['model_hardware']), ratio(r['native_model_hardware']), str(r['hardware_unvalidated_raw'])])
    return data


def render_pdf(data, original, extensions, init):
    sys.path.insert(0, '/tmp/e1_report_deps')
    from reportlab.lib import colors
    from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
    from reportlab.lib.pagesizes import A4
    from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, PageBreak
    styles = getSampleStyleSheet()
    styles.add(ParagraphStyle(name='E1Body', fontSize=9, leading=12, spaceAfter=8))
    styles.add(ParagraphStyle(name='E1Cell', fontSize=7.5, leading=9))
    story = []
    def paragraph(index):
        item = data['sections'][index]
        story.extend([Paragraph(escape(item['title']), styles['Heading2']),
                      Paragraph(escape(item['text']), styles['E1Body'])])
    def table(rows):
        cells = [[Paragraph(escape(str(c)), styles['E1Cell']) for c in row] for row in table_data(rows)]
        item = Table(cells, colWidths=[146, 35, 30, 54, 52, 54, 58, 28], repeatRows=1)
        item.setStyle(TableStyle([('BACKGROUND', (0, 0), (-1, 0), colors.HexColor('#e5edf6')),
                                 ('GRID', (0, 0), (-1, -1), .3, colors.HexColor('#a4afbb')),
                                 ('VALIGN', (0, 0), (-1, -1), 'TOP'),
                                 ('LEFTPADDING', (0, 0), (-1, -1), 4),
                                 ('RIGHTPADDING', (0, 0), (-1, -1), 4),
                                 ('TOPPADDING', (0, 0), (-1, -1), 4),
                                 ('BOTTOMPADDING', (0, 0), (-1, -1), 4)]))
        story.extend([item, Spacer(1, 10)])
    story.extend([Paragraph(escape(data['title']), styles['Title']),
                  Paragraph('17 October 2026 | Completed coverage reporting; explicit unvalidated outcomes', styles['Normal']), Spacer(1, 10)])
    paragraph(0); paragraph(2); table(original); paragraph(3)
    story.append(PageBreak())
    story.append(Paragraph('New source-service and capture measurements', styles['Title']))
    table(extensions); paragraph(4); paragraph(5)
    story.append(PageBreak())
    story.append(Paragraph('Initialization and scope audit', styles['Title']))
    table(init); paragraph(1)
    story.append(Paragraph('Initialization is a separate transaction. Its observed NACK loop outcomes do not establish successful sampling or read coverage.', styles['E1Body']))
    story.append(PageBreak())
    story.append(Paragraph('Validation, runtime behavior and reproducibility', styles['Title']))
    paragraph(6); paragraph(7); paragraph(8)
    story.append(Paragraph('Revision-plan deliverables', styles['Heading2']))
    for item in data['requirements']:
        story.append(Paragraph(escape(item['id'] + ': ' + item['deliverable'] + ' — ' + item['status']), styles['E1Body']))
    def footer(canvas, doc):
        canvas.setFont('Helvetica', 8)
        canvas.drawString(42, 23, 'G: physical-grounded | M: model | N(M): native CPU with model input | No cross-ELF pooling')
        canvas.drawRightString(A4[0] - 42, 23, str(doc.page))
    SimpleDocTemplate(str(OUT / 'E1_coverage_report.pdf'), pagesize=A4,
        leftMargin=42, rightMargin=42, topMargin=38, bottomMargin=42,
        title=data['title']).build(story, onFirstPage=footer, onLaterPages=footer)


def render_tex(data, original, extensions, init):
    lines = [r'\documentclass[10pt]{article}', r'\usepackage[margin=0.75in]{geometry}',
             r'\usepackage{booktabs,longtable,hyperref}', r'\title{' + tex(data['title']) + '}',
             r'\author{}', r'\date{17 October 2026}', r'\begin{document}', r'\maketitle']
    for i, section in enumerate(data['sections']):
        lines.extend([r'\section*{' + tex(section['title']) + '}', tex(section['text'])])
        if i in (2, 4, 5):
            rows = {2: original, 4: extensions, 5: init}[i]
            lines += [r'\begin{center}\small', r'\begin{longtable}{p{4.1cm}rrrrrrr}', r'\toprule']
            for j, row in enumerate(table_data(rows)):
                lines.append(' & '.join(tex(c) for c in row) + r' \\')
                if j == 0: lines += [r'\midrule', r'\endhead']
            lines += [r'\bottomrule', r'\end{longtable}', r'\end{center}']
    lines.append(r'\end{document}')
    (OUT / 'e1_coverage_insert.tex').write_text('\n\n'.join(lines) + '\n')
    insertion = [data['sections'][i]['text'] for i in (1, 3, 4, 5, 6, 7)]
    (OUT / 'manuscript_insert.txt').write_text('\n\n'.join(insertion) + '\n')


def render_text(summary, rows):
    text = ['E1 覆盖率统计与 revision 材料已补齐', '',
        'revision plan 第 4 页 Comment 2 要求汇报事务范围内依赖硬件的分支覆盖率，并列出符号探索、硬件验证和未验证结果；没有要求 100%。',
        '本报告覆盖原清单的 8 类外设，提供 18 个主要统计行和 10 个初始化统计行。每行绑定独立 ELF 和事务边界。相互重叠的策略行、初始化/读取、不同 ELF 不相加。', '',
        '本轮新增完成：',
        '1. 同一批已部署传感器 ELF 的 68 组 ARM 执行轨迹；五种传感器 76 个读事务分支结果全部得到 nRF 实机后继地址见证。输入是模型数据，不计入真实外设验证。',
        '2. 摄像头两份 ELF 各增加 13 个边界用例；新增取帧算法模型覆盖率由每份 65/80 提升为 78/80。两个未观察到的结果仍保留在分母中。',
        '3. 初始化和读取分开统计；摄像头配置 API 与新增取帧程序分开统计。所有分支列出地址、指令字节、硬件依赖判定、排除理由及证据。',
        '4. 1,868 条逐分支结果、未验证清单、状态/判据/运行时行为矩阵、英文正文、LaTeX 和 PDF。',
        '5. 978 个冻结实现文件未改动；新增板上实验完成后已恢复并验证原固件。', '',
        '主要硬件依赖分母与覆盖（G=真实 MMIO 支撑的记录路径或直接物理见证；M=模型；N(M)=模型输入下的真实 CPU）：',
        '事务 | H 分母 | G | 符号选择/验证 | M | N(M) | 未获物理验证']
    for r in rows:
        if r['group'] == 'initialization_appendix': continue
        text.append('%s | %d | %d | %d/%d | %d | %d | %d' %
            (label(r), r['hardware_outcomes'], r['physical_grounded_hardware_union'],
             r['symbolic_selected_hardware'], r['symbolic_validated_hardware'], r['model_hardware'],
             r['native_model_hardware'], r['hardware_unvalidated_raw']))
    text += ['', '统计解释：',
        'MPU6050 原始默认策略 29/54；显式备用策略并集 30/54。保留原有 20 项契约排除后分别为 29/34、30/34；排除没有藏进原始分母。',
        'GPIO 该事务的硬件输入依赖分母为 0，应写 N/A；原始分支覆盖 85/130 仍保留。',
        '其它外设的模型分支覆盖、真实 CPU 分支见证与真实外设验证各占独立列。没有用服务调用次数、候选数量或仿真成功次数充当覆盖率。', '',
        '完成范围：本轮要求的覆盖率补测、统计、未验证说明和 revision 材料已完成。原始系统的所有外设物理采样和生成器链路尚未全部验证；本报告没有把这些写成成功。',
        '原 OV2640 驱动无可执行采帧后端，分母为未知/不适用；新增适配器单列。采样输入 160×120，48/64 为中央 ROI。',
        '已有传感器数值缺陷与未返回情况完整保留，7/15 名义向量全部字段正确；覆盖率不等于功能正确。', '',
        '入口文件：E1_coverage_report.pdf、coverage.csv、branch_outcomes.csv、hardware_unvalidated_outcomes.csv、requirement_completion.json。']
    (OUT / '结果说明.txt').write_text('\n'.join(text) + '\n')
    (OUT / 'REPRODUCE.txt').write_text('''Run from the Laelaps checkout root. Python 3.6; Unicorn 1.0.1, Capstone 5.0.1,
pyelftools 0.31. Board tools use pylink/IntelHex in /tmp/trustdrive-deps.
The PDF renderer uses ReportLab/Pillow in /tmp/e1_report_deps.

Authoritative new campaigns:
  sensor_arm_v1: 68 cases, complete phase-labelled block traces.
  sensor_native_v1: 76 distinct read edges, actual CPU FPB/step witnesses.
  capture_extra_v2: 13 additional cases for each of the two capture ELFs.
capture_extra_v1 is a superseded 12-case pilot and is not added to formal counts.
All prior formal campaigns are imported by pinned hash, never by summing ELFs.

Read-only aggregation and document generation:
  PYTHONPATH=/tmp/trustdrive-deps:tools python3 tools/complete_e1_coverage.py
  python3 tools/build_e1_coverage_materials.py
  PYTHONPATH=/tmp/trustdrive-deps:tools python3 -m unittest discover -s tools/tests -p test_e1_coverage_report.py -v

Model reruns (choose fresh output paths; archived outputs are immutable):
  python3 tools/run_e1_sensor_service_coverage.py --out /tmp/e1_sensor_coverage_rerun
  python3 tools/run_e1_capture_edge_cases.py --out /tmp/e1_capture_edges_rerun

Physical CPU witnesses (exclusive nRF5340/J-Link 1050037842 access required):
  PYTHONPATH=/tmp/trustdrive-deps:tools python3 tools/run_e1_sensor_edge_witnesses.py --coverage revision_artifacts/e1_coverage_complete_20261017/sensor_arm_v1 --out /tmp/e1_native_edges_rerun
The runner acquires /tmp/trustdrive-revision-board.lock, backs up the actual
application flash, verifies each flashed image, and restores/verifies on exit.
It uses model inputs and hardware-only breakpoints; it does not measure latency.

Coverage keys: ELF SHA256 + scope + source/successor pair. Never pool another
ELF or init/read transaction. See scopes.json for roots, helper closure,
explicit exclusions, IT predicates and unresolved transfers. Eight full MCU
diagnostic closures remain in auxiliary_scope_inventory.json; H is not inferred
for those unevaluated projections. Original absent capture is recorded in
unsupported_transaction.json. No new exclusion is based merely on non-observation.

The standalone PDF and LaTeX derive from document_data.json. LaTeX is supplied
uncompiled. The evidence archive contains the exact pinned inputs directly,
including required earlier evidence, under Laelaps/ with the plan PDF alongside
that directory. It is not a complete SDK/toolchain installation. Extract into
an isolated directory, not over a working checkout with unsaved changes.
''')


if __name__ == '__main__':
    main()
