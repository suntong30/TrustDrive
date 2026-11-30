#!/usr/bin/env python3
"""Apply physical GPIO fault stimuli around the frozen recorder's real reads."""
import json
import os
from pathlib import Path
import runpy

from concolic.peripheral import IgnorePeripheral
from stimulus import Stimulus,GPIO,LOOP_READ,FINAL_READ

ROOT=Path(__file__).resolve().parents[2]
stimulus=Stimulus(os.environ['TRUSTDRIVE_SDA_SCENARIO'])
original_read=IgnorePeripheral._hardware_read


def observed_read(self,addr,size,pc,role,reason='manual'):
    if addr==GPIO+0x10 and size==4 and pc&~1 in (LOOP_READ,FINAL_READ):
        target=self.jlink_target
        out=Path(os.environ['TRUSTDRIVE_OUT_DIR'])/'sda-stimulus.json'
        diagnostics={}
        def observe():
            return {name:int(target.read_memory(location,4)) for name,location in (
                ('gpio_out',GPIO+4),('gpio_in',GPIO+0x10),('gpio_dir',GPIO+0x14),
                ('sda_config',GPIO+0x208),('twim_enable',0x50009500))}
        try:
            diagnostics['before']=observe()
            stimulus.before(pc&~1,lambda a:int(target.read_memory(a,4)),
                            lambda a,v:target.write_memory(a,4,v))
            value=original_read(self,addr,size,pc,role,reason=reason)
            event=stimulus.after(value)
            self._emit_trace('experimental_gpio_fault_stimulus',case=stimulus.case,**event)
            out.write_text(json.dumps(stimulus.snapshot(),indent=2)+'\n')
            return value
        except Exception as exc:
            try:diagnostics['after']=observe()
            except Exception as read_error:diagnostics['read_error']=str(read_error)
            failure=dict(stimulus.snapshot(),error=str(exc),pc=hex(pc&~1),diagnostics=diagnostics)
            out.write_text(json.dumps(failure,indent=2)+'\n')
            raise
    return original_read(self,addr,size,pc,role,reason=reason)


IgnorePeripheral._hardware_read=observed_read
runpy.run_path(str(ROOT/'proj/nrf5340dk/mpu6050_trustdrive/driver.py'),run_name='__main__')
