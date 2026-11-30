#!/usr/bin/env python3
"""Board address-map adapter around the unchanged recording entry point.

The existing MPU adapter forwards 0x50000000..0x5001ffff. PWM0 is at
0x50021000, so this experiment extends that configured window to 0x50021fff.
No peripheral forwarding, placement, symbolic, QEMU, or synthesis algorithm is
replaced. This explicit adapter is counted as manual experiment integration.
"""
from pathlib import Path
import json
import os
import runpy
import sys
import avatar2

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/'tools'))


class PwmBoardAvatar(avatar2.Avatar):
    def add_memory_range(self, address, size, **kwargs):
        if address == 0x50000000 and size == 0x20000 and kwargs.get('name') == 'peripheral':
            size = 0x22000
        return super().add_memory_range(address, size, **kwargs)

    def shutdown(self):
        # Observe before the debug connection detaches: detaching can resume
        # the original CPU, whose next PWM call would contaminate the oracle.
        if not getattr(self, '_pwm_oracle_attempted', False):
            self._pwm_oracle_attempted = True
            out = Path(os.environ['TRUSTDRIVE_OUT_DIR'])
            try:
                from elftools.elf.elffile import ELFFile
                from record_onchip_pwm import observe
                with open('zephyr.elf','rb') as f:
                    symbols={s.name:(s['st_value'],s['st_size']) for s in ELFFile(f).get_section_by_name('.symtab').iter_symbols()}
                target=next(t for t in self.targets.values() if t.name.startswith('JLinkTarget'))
                probe=target.protocols.execution.jlink
                if not probe.halted() or probe.register_read(15)&~1 != symbols['td_transaction'][0]&~1:
                    raise RuntimeError('Physical CPU no longer at captured entry; reject contaminated output')
                result=observe(probe,symbols,int(os.environ['TRUSTDRIVE_ENTRY_R0']),out/'physical-pad.bin')
                result['before_debug_detach']=True
            except Exception as e:
                result=dict(error=str(e),before_debug_detach=False)
            (out/'physical-pad.json').write_text(json.dumps(result,indent=2)+'\n')
        return super().shutdown()


avatar2.Avatar = PwmBoardAvatar
runpy.run_path(str(ROOT/'proj/nrf5340dk/mpu6050_trustdrive/driver.py'), run_name='__main__')
