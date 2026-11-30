#include <zephyr/kernel.h>
#include <hal/nrf_timer.h>
#include <string.h>
#include "protocol.h"
#ifdef CONFIG_BUILD_WITH_TFM
#include <psa/client.h>
#endif
volatile struct { uint32_t magic,gate,done,round,bad_shape;int32_t transport_status;uint32_t clock_hz,ticks,reply_size;struct rev_request request;struct rev_reply reply; } rev_evidence;
static uint32_t stamp(void) {nrf_timer_task_trigger(NRF_TIMER1,NRF_TIMER_TASK_CAPTURE0);return nrf_timer_cc_get(NRF_TIMER1,0);}
int main(void) {
#ifdef CONFIG_BUILD_WITH_TFM
 psa_handle_t service=psa_connect(REV_SID,1);if(service<=0){rev_evidence.transport_status=service;return 1;}
#endif
 nrf_timer_task_trigger(NRF_TIMER1,NRF_TIMER_TASK_STOP);nrf_timer_int_disable(NRF_TIMER1,0xffffffffu);nrf_timer_shorts_disable(NRF_TIMER1,0xffffffffu);
 nrf_timer_mode_set(NRF_TIMER1,NRF_TIMER_MODE_TIMER);nrf_timer_bit_width_set(NRF_TIMER1,NRF_TIMER_BIT_WIDTH_32);nrf_timer_prescaler_set(NRF_TIMER1,0);
 nrf_timer_task_trigger(NRF_TIMER1,NRF_TIMER_TASK_CLEAR);nrf_timer_task_trigger(NRF_TIMER1,NRF_TIMER_TASK_START);
 rev_evidence.clock_hz=16000000;rev_evidence.magic=0x52565350;
 for(;;) {
 if(!rev_evidence.gate){k_msleep(1);continue;}
 struct rev_request q=rev_evidence.request;struct rev_reply r;memset(&r,0xa5,sizeof(r));
 uint32_t begin=stamp();
#ifdef CONFIG_BUILD_WITH_TFM
 psa_invec in={&q,sizeof(q)-(rev_evidence.bad_shape==1)};
 psa_outvec out={&r,sizeof(r)-(rev_evidence.bad_shape==2)};
 rev_evidence.transport_status=psa_call(service,PSA_IPC_CALL,&in,1,&out,1);rev_evidence.reply_size=out.len;
#else
 if(rev_evidence.bad_shape)rev_evidence.transport_status=-135;
 else {rev_run(&q,&r);rev_evidence.transport_status=0;}
 rev_evidence.reply_size=rev_evidence.bad_shape?0:sizeof(r);
#endif
 rev_evidence.ticks=stamp()-begin;rev_evidence.reply=r;++rev_evidence.round;
 rev_evidence.gate=0;rev_evidence.done=0x434f4d50;
 }
}
