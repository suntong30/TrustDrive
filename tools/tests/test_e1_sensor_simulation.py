"""Protocol-boundary and adversarial trace-validation tests for E1 simulation."""
import copy
import gzip
import hashlib
import json
from pathlib import Path
import struct
import sys
import tempfile
import unittest
from types import SimpleNamespace

ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'tools'))
from e1_sensor_emulator import PeripheralModel, Subject, Machine, RTC, TWIM
from analyze_e1_sensor_simulation import verify_trace, reference, decode

BASE=ROOT/'revision_artifacts/e1_simulation_20261017'


class ModelProtocolTest(unittest.TestCase):
    def fixture(self,name='dht11',kind='normal'):
        machine=SimpleNamespace(subject=SimpleNamespace(name=name),instructions=0)
        model=PeripheralModel(machine,dict(kind=kind,vector=0,instruction_ns=1000))
        return machine,model

    def test_rtc_compare_does_not_reassert_after_clearing_past_match(self):
        machine,model=self.fixture()
        model.access(RTC,True,1);model.access(RTC+0x540,True,32)
        machine.instructions=1100
        self.assertEqual(model.access(RTC+0x140,False,0),1)
        model.access(RTC+0x140,True,0)
        machine.instructions=1600
        self.assertEqual(model.access(RTC+0x140,False,0),0)
        model.access(RTC+0x540,True,64);machine.instructions=2100
        self.assertEqual(model.access(RTC+0x140,False,0),1)

    def test_dht_wire_frame_decodes_against_vendor_timing(self):
        machine,model=self.fixture();model.dht_low=0;machine.instructions=19000;model.begin_dht()
        frame=model.dht_frames[0];edges=frame['edges_ns']
        self.assertEqual((edges[1][0]-edges[0][0],edges[2][0]-edges[1][0]),(83000,87000))
        bits=[]
        for index in range(40):
            low,high,next_low=edges[2+2*index:5+2*index]
            self.assertEqual(high[0]-low[0],54000)
            width=next_low[0]-high[0]
            self.assertIn(width,[24000,71000]);bits.append(int(width>50000))
        payload=[sum(bits[8*i+j]<<(7-j) for j in range(8)) for i in range(5)]
        self.assertEqual(payload,[55,0,24,0,79]);self.assertEqual(sum(payload[:4])&255,payload[4])

    def test_invalid_host_start_has_no_sensor_response(self):
        for duration in [17000,31000]:
            machine,model=self.fixture();model.dht_low=0;machine.instructions=duration;model.begin_dht()
            self.assertEqual(model.dht_frames,[])

    def test_unmodeled_mmio_is_rejected(self):
        _,model=self.fixture()
        with self.assertRaises(ValueError):model.access(TWIM+0x600,False,0)

    def test_nack_cannot_complete_or_publish_dma(self):
        machine,model=self.fixture('mpu9250','address_nack');model.phase='read'
        model.regs.update({TWIM+0x500:6,TWIM+0x588:0x68,TWIM+0x534:0x20001000,TWIM+0x538:6})
        model.transfer(True)
        self.assertEqual(model.regs[TWIM+0x124],1);self.assertEqual(model.regs[TWIM+0x4c4],2)
        self.assertEqual(model.regs.get(TWIM+0x104,0),0);self.assertFalse(model.dma)

    def test_short_dma_has_actual_short_byte_count(self):
        machine,model=self.fixture('mpu9250','short_data');model.phase='read';model.pointer=0x3b
        effects=[];machine.effect=lambda address,data:effects.append((address,data))
        model.regs.update({TWIM+0x500:6,TWIM+0x588:0x68,TWIM+0x534:0x20001000,TWIM+0x538:6})
        model.transfer(True)
        self.assertEqual(effects,[(0x20001000,b'\x10\x00\x20\x00\x30')])
        self.assertEqual(model.regs[TWIM+0x53c],5);self.assertEqual(model.regs[TWIM+0x104],1)


class EvidenceTest(unittest.TestCase):
    def setUp(self):
        self.directory=BASE/'formal_v2/mpu9250/normal_v0/model'
        self.result=json.loads((self.directory/'result.json').read_text())
        self.call=self.result['calls'][-1]
        self.scope=json.loads((ROOT/'revision_artifacts/e1_current_20261017/binary_scopes/mpu9250_read.json').read_text())

    def test_full_original_trace_agrees_with_saved_edges(self):
        pcs,edges=verify_trace(self.call,self.directory,self.scope)
        self.assertGreater(len(pcs),1000);self.assertTrue(edges)

    def test_forged_coverage_counter_is_rejected(self):
        call=copy.deepcopy(self.call);call['edges'][0]['count']+=1
        with self.assertRaises(ValueError):verify_trace(call,self.directory,self.scope)

    def test_rehashed_impossible_branch_successor_is_rejected(self):
        call=copy.deepcopy(self.call)
        raw=bytearray(gzip.open(str(self.directory/call['pc_trace']),'rb').read())
        sites={int(edge[0],16) for edge in self.scope['edges']}
        index=next(i for i in range(len(raw)//4-1) if struct.unpack_from('<I',raw,4*i)[0] in sites)
        struct.pack_into('<I',raw,4*(index+1),0xdeadbeee)
        with tempfile.TemporaryDirectory() as tmp:
            path=Path(tmp)/call['pc_trace']
            with gzip.open(str(path),'wb') as stream:stream.write(raw)
            call['pc_trace_sha256']=hashlib.sha256(path.read_bytes()).hexdigest()
            call['uncompressed_pc_sha256']=hashlib.sha256(raw).hexdigest()
            with self.assertRaises(ValueError):verify_trace(call,Path(tmp),self.scope)

    def test_actual_negative_vector_is_not_mistaken_for_success(self):
        result=json.loads((BASE/'formal_v2/mpu9250/normal_v1/model/result.json').read_text())
        payload=next(x['payload_hex'] for x in result['calls'][-1]['outputs'] if x['index']==1)
        self.assertEqual(result['calls'][-1]['return_value'],0)
        self.assertNotEqual(decode('mpu9250',payload),reference('mpu9250',1))

    def test_strict_playback_rejects_changed_cpu_write(self):
        events=json.loads(gzip.open(str(self.directory/'mmio.json.gz'),'rb').read().decode())
        next(event for event in events if event['write'])['value']^=1
        subject=Subject(ROOT/self.scope['elf'],'mpu9250')
        with tempfile.TemporaryDirectory() as tmp:
            machine=Machine(subject,self.result['case'],Path(tmp)/'machine',replay=events)
            with self.assertRaises(RuntimeError):machine.call('replayer_i2c_init')


if __name__=='__main__':unittest.main()
