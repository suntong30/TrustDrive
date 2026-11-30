import contextlib
import io
import types
import unittest
from unittest.mock import patch

from avatar2.targets.qemu_target import QemuTarget


class MachineSelectionTests(unittest.TestCase):
    def command(self, name='qemu', machine=None):
        target = types.SimpleNamespace(
            executable='/qemu', _arch=types.SimpleNamespace(qemu_name='-system-arm'),
            name=name, machine=machine, avatar=types.SimpleNamespace(output_directory='/capture'),
            QEMU_CONFIG_FILE='conf.json', gdb_port=1236, qmp_port=33350, additional_args=[])
        with patch('avatar2.targets.qemu_target.isfile', return_value=True), contextlib.redirect_stdout(io.StringIO()):
            return QemuTarget.assemble_cmd_line(target)

    def test_legacy_default_is_unchanged(self):
        command = self.command()
        self.assertEqual(command[command.index('-machine') + 1], 'flex')

    def test_panda_default_is_unchanged(self):
        command = self.command(name='panda')
        self.assertEqual(command[command.index('-machine') + 1], 'configurable')

    def test_m33_is_an_explicit_machine_not_only_json_metadata(self):
        command = self.command(machine='flex-m33')
        self.assertEqual(command.count('-machine'), 1)
        self.assertEqual(command[command.index('-machine') + 1], 'flex-m33')


if __name__ == '__main__':
    unittest.main()
