#!/usr/bin/env python3
"""Check capture timeout against the host's real monotonic clock, not model time."""
import ctypes as C
import json
from pathlib import Path
import time
from run_e1_capture_host import ROOT,Config,Source,Result,READ,NOW,digest

base=ROOT/'revision_artifacts/e1_capture_bridge_20261017'
library=base/'host_v1/capture.so'
lib=C.CDLL(str(library))
lib.e1_capture.argtypes=[C.POINTER(Config),C.POINTER(Source),C.POINTER(C.c_uint8),C.c_size_t,C.POINTER(Result)]
rows=[]
for trial in range(3):
    @READ
    def read(_,port):port[0]=0;return 0
    @NOW
    def now(_):return int(time.monotonic()*1000000)&0xffffffff
    cfg=Config(48,1000000,20000,0,1,1);src=Source(None,read,now)
    out=(C.c_uint8*8192)(*[165]*8192);result=Result();start=time.monotonic()
    status=lib.e1_capture(C.byref(cfg),C.byref(src),out,8192,C.byref(result))
    elapsed=(time.monotonic()-start)*1000000
    assert status==-110 and result.stop_reason==4 and result.elapsed_us>=20000
    assert result.samples<1000000 and result.length==0 and bytes(out[:4608])==bytes(4608)
    assert bytes(out[4608:])==b'\xa5'*(8192-4608)
    rows.append(dict(trial=trial,status=status,elapsed_us=elapsed,
                     deadline_us=20000,reported_elapsed_us=result.elapsed_us,samples=result.samples))
record=dict(evidence_class='host_real_monotonic_deadline_with_absent_frame_input',
    binary_sha256=digest(library),runner_sha256=digest(Path(__file__)),rows=rows)
(base/'host_real_deadline.json').write_text(json.dumps(record,indent=2)+'\n')
print(json.dumps(rows))
