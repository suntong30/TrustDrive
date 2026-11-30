.syntax unified
.cpu cortex-m33
.thumb
.text
.global restore_context
.thumb_func
restore_context:
    msr msp, r0
    msr psp, r1
    msr control, r2
    msr basepri, r3
    msr primask, r4
    msr faultmask, r5
    isb
    mrs r0, msp
    mrs r1, psp
    mrs r2, control
    mrs r3, basepri
    mrs r4, primask
    mrs r5, faultmask
    bkpt #0
