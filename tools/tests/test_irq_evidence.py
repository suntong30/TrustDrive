import struct
from pathlib import Path
import sys
import unittest
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from run_irq_revision import FIELDS, decode


class IRQEvidenceTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        root=Path(__file__).resolve().parents[2]
        cls.raw=(root/'revision_artifacts/extensions/20261016T105531Z_mpu_irq_revision_v2/20261016T105635Z/boot-01/measurements.bin').read_bytes()

    def changed(self,index,field,value):
        raw=bytearray(self.raw)
        struct.pack_into('<I',raw,28+index*92+12+4*(1+FIELDS.index(field)),value)
        return decode(raw,False)

    def test_archived_physical_suite_passes(self): self.assertTrue(decode(self.raw,False)['passed'])

    def test_output_without_irq_not_accepted(self):
        self.assertFalse(self.changed(0,'device_signals',0)['passed'])

    def test_timeout_without_timer_not_accepted(self):
        self.assertFalse(self.changed(32,'timer_signals',0)['passed'])

    def test_missing_unexpected_stop_precondition_not_accepted(self):
        self.assertFalse(self.changed(38,'unexpected_event',0)['passed'])

    def test_mmio_after_quarantine_not_accepted(self):
        self.assertFalse(self.changed(73,'mmio_writes',1)['passed'])

    def test_failed_call_releasing_data_not_accepted(self):
        raw=bytearray(self.raw)
        raw[28+32*92+76]=0
        self.assertFalse(decode(raw,False)['passed'])

    def test_wrong_backend_not_accepted(self): self.assertFalse(decode(self.raw,True)['passed'])


if __name__=='__main__': unittest.main()
