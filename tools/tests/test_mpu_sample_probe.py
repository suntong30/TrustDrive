import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from analyze_mpu_sample_probe import payload_checks


class SamplePayloadTests(unittest.TestCase):
    def sample(self):
        return dict(command=1, iteration=0, psa_status=0, result=0, tx_amount=1,
                    rx_amount=14, error_source=0, stop_ack=1, quarantined=0, byte0=0x44)

    def test_sample_checks_full_amount_and_padding(self):
        self.assertTrue(payload_checks(self.sample(), b'\x44' + bytes(15))[1])
        self.assertFalse(payload_checks(dict(self.sample(), rx_amount=1), b'\x44' + bytes(15))[1])
        self.assertFalse(payload_checks(self.sample(), b'\x44' + bytes(14) + b'\x01')[1])

    def test_nack_rejects_a_nonzero_byte_beyond_first(self):
        call = dict(self.sample(), command=2, result=-5, error_source=2, byte0=0)
        self.assertTrue(payload_checks(call, bytes(16))[1])
        self.assertFalse(payload_checks(call, bytes(12) + b'\x01' + bytes(3))[1])

    def test_payload_identity_mismatch_rejected(self):
        with self.assertRaises(ValueError):
            payload_checks(self.sample(), bytes(16))

    def test_sleeping_sensor_not_accepted(self):
        call = dict(self.sample(), command=0, byte0=0x68)
        self.assertTrue(payload_checks(call, b'\x68\x00' + bytes(14))[1])
        self.assertFalse(payload_checks(call, b'\x68\x40' + bytes(14))[1])


if __name__ == '__main__':
    unittest.main()
