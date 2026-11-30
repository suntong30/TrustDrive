#!/usr/bin/env python3
"""Audit source, hardware-dependent read branches and compiled camera capability.

This inventory is independent of dynamic observations. It retains all raw
outcomes and classifies every read-transaction conditional site explicitly.
"""
import csv
import json
from pathlib import Path
from elftools.elf.elffile import ELFFile
from analyze_e1_current_scopes import BASE, verify_build, write_csv, write_json
from run_tfm_probe import ROOT, digest
from trustdrive_edge_coverage import Firmware

DHT={
 '0x278c':(False,'PSA output-size argument'),
 '0x27aa':(False,'PSA data-size argument'),
 '0x2dd0':(False,'GPIO mode argument dispatch'),
 '0x2dda':(False,'GPIO mode argument dispatch'),
 '0x2df0':(False,'GPIO mode argument dispatch'),
 '0x2e30':(False,'Requested output level argument'),
 '0x3332':(True,'RTC compare-event MMIO completion polling'),
 '0x33fe':(True,'Actual GPIO input compared with expected level'),
 '0x3406':(False,'8-bit pre_timeout counter; GPIO predicate is counted separately'),
 '0x3412':(True,'RTC counter-derived time compared with spin deadline'),
 '0x349a':(False,'Fixed 40-bit parsing loop counter'),
 '0x34a0':(False,'Configured sensor model dispatch'),
 '0x34a4':(False,'Configured sensor model dispatch'),
 '0x34da':(True,'RTC-measured input-pulse duration determines parsed bit'),
 '0x3528':(True,'Parsed input payload temperature digit range'),
 '0x353a':(True,'Parsed DHT11 payload sign'),
 '0x3560':(True,'Parsed DHT22 payload sign in the same conservative function scope'),
}

def classify(subject,row):
    fn=row['function'];line=int(row['source_line'])
    if subject=='dht11':return DHT[row['source']]
    if fn=='tfm_sensor_read':
        return (line==164,'Sensor status returned by the physical status-register read' if line==164 else 'PSA output-size argument')
    if fn=='replayer_i2c_write_read':
        return True,{270:'TWIM EVENTS_SUSPENDED polling',295:'TWIM EVENTS_STOPPED polling',305:'TWIM RXD.AMOUNT versus requested count'}[line]
    if fn=='memcpy':return False,'CPU buffer size/alignment; no hardware predicate'
    if fn in ('mpl3115a2_is_ready','mpl3115a2_read_pressure','mpl3115a2_read_temp','mag3110_is_ready','mag3110_read'):
        return False,'Transport return test; this unchanged adapter discards the transport result and returns constant zero (raw edges retained)'
    raise ValueError('Unclassified site: '+str(row))

def type_size(die):
    while 'DW_AT_byte_size' not in die.attributes:
        die=die.get_DIE_from_attribute('DW_AT_type')
    return die.attributes['DW_AT_byte_size'].value

def layout(elf,name):
    matches=[]
    for cu in elf.get_dwarf_info().iter_CUs():
        for die in cu.iter_DIEs():
            if (die.tag=='DW_TAG_structure_type' and
                die.attributes.get('DW_AT_name') and die.attributes['DW_AT_name'].value.decode()==name and
                'DW_AT_byte_size' in die.attributes):
                members=[]
                for member in die.iter_children():
                    if member.tag=='DW_TAG_member':
                        members.append((member.attributes['DW_AT_name'].value.decode(),
                            member.attributes['DW_AT_data_member_location'].value,
                            type_size(member.get_DIE_from_attribute('DW_AT_type'))))
                matches.append((die.attributes['DW_AT_byte_size'].value,members))
    if not matches or any(row!=matches[0] for row in matches):raise ValueError('Missing/ambiguous DWARF layout '+name)
    return matches[0]

def symbol_data(elf,name):
    symbols=[s for s in elf.get_section_by_name('.symtab').iter_symbols() if s.name==name]
    if len(symbols)!=1:raise ValueError('Missing/ambiguous symbol '+name)
    sym=symbols[0];sec=elf.get_section(sym['st_shndx']);offset=sym['st_value']-sec['sh_addr']
    return sym['st_value'],sec.data()[offset:offset+sym['st_size']]

def decode_fields(raw,members):
    return {name:int.from_bytes(raw[offset:offset+size],'little') for name,offset,size in members}

def main():
    summary=json.loads((BASE/'binary_scopes/summary.json').read_text())
    for path in summary['builds']:verify_build(ROOT/path)
    out=BASE/'material_audit';out.mkdir(exist_ok=True)
    annotations=[];counts=[]
    for subject in ['mpu9250','mma845x','mpl3115a2','mag3110','dht11']:
        scope=json.loads((BASE/'binary_scopes'/(subject+'_read.json')).read_text())
        rows=list(csv.DictReader((BASE/'binary_scopes'/(subject+'_read.csv')).open()))
        seen=set();classified=[]
        for row in rows:
            if row['source'] in seen:continue
            seen.add(row['source']);hardware,reason=classify(subject,row)
            classified.append(dict(subject=subject,transaction='read',elf_sha256=scope['elf_sha256'],
                site=row['source'],hardware_dependent=hardware,rationale=reason,function=row['function'],
                source_file=row['source_file'],source_line=row['source_line'],instruction=row['instruction'],
                outcomes=[r['destination'] for r in rows if r['source']==row['source']],
                source_context='current compiled implementation',contract_exclusion=False))
        if len(classified)!=scope['sites']:raise ValueError('Site inventory incomplete')
        hw=sum(row['hardware_dependent'] for row in classified)
        counts.append(dict(subject=subject,transaction='read',raw_sites=scope['sites'],raw_outcomes=scope['outcomes'],
            hardware_sites=hw,hardware_outcomes=hw*2,raw_exclusions=0,
            unresolved_transfers=len(scope['unresolved_transfers']),it_blocks=len(scope['it_blocks']),
            recorded_outcomes=None,symbolically_validated_outcomes=None,physically_witnessed_read_outcomes=None))
        annotations.extend(classified)
    write_json(out/'read_branch_annotations.json',annotations)
    write_csv(out/'read_branch_annotations.csv',annotations);write_csv(out/'read_denominators.csv',counts)
    cameras=[]
    for suffix in ('nrf','lpc'):
        builds=[ROOT/path for path in summary['builds'] if path.endswith('_native_'+suffix)]
        if len(builds)!=1:raise ValueError('Ambiguous camera build')
        build=builds[0];fw=Firmware(build/'zephyr.elf')
        with (build/'zephyr.elf').open('rb') as stream:
            elf=ELFFile(stream);api_size,api_members=layout(elf,'video_driver_api')
            api_address,raw=symbol_data(elf,'ov2640_driver_api')
            if len(raw)!=api_size:raise ValueError('API size mismatch')
            api=decode_fields(raw,api_members)
            resolved={name:dict(pointer=hex(value),symbols=fw.functions.get(value&~1,{}).get('names',[])) for name,value in api.items()}
            cap_size,cap_members=layout(elf,'video_format_cap');cap_address,raw=symbol_data(elf,'fmts')
            if len(raw)%cap_size:raise ValueError('Capability size mismatch')
            caps=[decode_fields(raw[i:i+cap_size],cap_members) for i in range(0,len(raw),cap_size)]
            if any(caps[-1].values()):raise ValueError('Missing capability sentinel')
            caps=caps[:-1]
            supported={str(size):any(c['width_min']<=size<=c['width_max'] and c['height_min']<=size<=c['height_max'] for c in caps) for size in (48,64)}
            if api['enqueue'] or api['dequeue']:raise ValueError('Camera capture callback assumption changed')
            cameras.append(dict(platform=suffix,build=str(build.relative_to(ROOT)),elf_sha256=digest(build/'zephyr.elf'),
                api_address=hex(api_address),api_layout=api_members,api=resolved,
                capability_address=hex(cap_address),capability_layout=cap_members,formats=caps,
                square_resolution_advertised=supported,enqueue_implemented=False,dequeue_implemented=False,
                conclusion='Compiled SCCB sensor-configuration driver; no buffer acquisition callbacks. A separate capture backend and actual camera are still required.'))
    write_json(out/'camera_capabilities.json',cameras)
    write_json(out/'summary.json',dict(script_sha256=digest(Path(__file__)),
        submission_identity_required=False,builds_verified=len(summary['builds']),read_transactions=counts,
        classification_method='Manual predicate data-dependency classification against compiled instructions and unchanged sources. All raw outcomes retained, including constant-adapter and model-dispatch outcomes.',
        scope_limits=['Only declared direct-callee scopes; psa_write dynamic veneer unresolved.',
            'DHT22 model-dependent branches remain in DHT11 raw scope; no assumption exclusion used.',
            'Hardware-influenced loop trip counts do not make a CPU-only counter predicate a separate hardware test.',
            'IT blocks are listed separately and are outside the conditional-branch metric.',
            'No successful capture, recorder exploration or symbolic validation follows from this static inventory.'],
        outputs={name:digest(out/name) for name in ['read_branch_annotations.json','read_branch_annotations.csv','read_denominators.csv','camera_capabilities.json']}))
    print(json.dumps(counts,indent=2));print('Camera capability tables checked in both ELFs')

if __name__=='__main__':main()
