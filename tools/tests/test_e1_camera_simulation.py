import copy
import gzip
import json
from pathlib import Path
import sys
import tempfile
import unittest
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from e1_camera_emulator import CameraSubject, CameraMachine, SCCBModel, RGB565

def write(reg,value):
    return dict(messages=[dict(write_hex=bytes([reg,value]).hex())])
def read(reg):
    return dict(messages=[dict(write_hex=bytes([reg]).hex()),dict(write_hex=None)])

class ModelTests(unittest.TestCase):
    def test_banks_identity_and_reset(self):
        m=SCCBModel({});m.transfer(write(0xff,1))
        self.assertEqual(m.transfer(read(0x0a))['read_payloads'],['26'])
        m.transfer(write(0x0a,0));self.assertEqual(m.regs[1][0x0a],0x26)
        m.transfer(write(4,123));m.transfer(write(0x12,0x80))
        self.assertEqual(m.regs[1][4],0);self.assertEqual(m.regs[1][0x0b],0x42)
    def test_failure_does_not_mutate_or_supply_read(self):
        m=SCCBModel(dict(fault='all'))
        self.assertEqual(m.transfer(write(0xff,1))['return_value'],-5)
        self.assertEqual(m.bank,0);self.assertEqual(m.transfer(read(0x0a))['read_payloads'],[])
    def test_retry_recovers_on_third_transfer(self):
        m=SCCBModel(dict(fault='first_two'))
        self.assertEqual([m.transfer(write(0xff,1))['return_value'] for _ in range(3)],[-5,-5,0])
    def test_dimensions_include_high_bits(self):
        m=SCCBModel({})
        for r,v in [(0x5a,144),(0x5b,44),(0x5c,5)]:m.transfer(write(r,v))
        self.assertEqual((m.summary()['output_width'],m.summary()['output_height']),(1600,1200))
    def test_unknown_bank_rejected(self):
        with self.assertRaises(ValueError):SCCBModel({}).transfer(write(0xff,2))

class ExecutionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.subject=CameraSubject(next(Path('revision_artifacts/extensions').glob('*_e1_current_native_nrf'))/'zephyr.elf','nrf')
    def test_rejected_configuration_is_not_a_frame(self):
        with tempfile.TemporaryDirectory() as tmp:
            case=dict(steps=[dict(operation='configure',width=48,height=48),
                             dict(operation='configure',width=48,height=48,label='repeat'),dict(operation='enqueue')])
            d=CameraMachine(self.subject,case,Path(tmp)/'run').run()
            self.assertEqual([c['return_value'] for c in d['calls']],[-134,0,-88])
            self.assertEqual(d['frames_captured'],0)
    def test_transcript_mismatch_stops_old_unicorn_callback(self):
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);case=dict(steps=[dict(operation='configure',width=48,height=48)])
            CameraMachine(self.subject,case,root/'model').run()
            with gzip.open(str(root/'model/api_trace.json.gz'),'rb') as f:events=json.load(f)
            events[0]['request']['pc']+=2
            with self.assertRaisesRegex(RuntimeError,'transcript request mismatch'):
                CameraMachine(self.subject,case,root/'bad',replay=events).run()
    def test_declared_replay_consumes_all_records(self):
        with tempfile.TemporaryDirectory() as tmp:
            root=Path(tmp);case=dict(steps=[dict(operation='enqueue')])
            with self.assertRaisesRegex(ValueError,'Unconsumed'):
                CameraMachine(self.subject,case,root/'run',replay=[{}]).run()

if __name__=='__main__':unittest.main()
