#include <zephyr/kernel.h>
#include <string.h>
#include "fixture.h"
#ifdef CONFIG_BUILD_WITH_TFM
#include <psa/client.h>
#endif

volatile struct {
    uint32_t magic, version, gate, done, round;
    int32_t transport_status;
    uint32_t output_length, clock_hz, elapsed_cycles;
    struct e1_request request;
    struct e1_reply reply;
    uint8_t output[E1_MAX_OUTPUT];
} e1_capture_evidence;
static uint8_t frame[E1_MAX_OUTPUT];

int main(void)
{
#ifdef CONFIG_BUILD_WITH_TFM
    psa_handle_t service=psa_connect(0xfffff075u,1);
    if (service<=0) { e1_capture_evidence.transport_status=service; return 1; }
#endif
    e1_capture_evidence.version=1;
    e1_capture_evidence.clock_hz=sys_clock_hw_cycles_per_sec();
    e1_capture_evidence.magic=0x45314342u;
    for (;;) {
        if (!e1_capture_evidence.gate) { k_msleep(1); continue; }
        struct e1_request request=e1_capture_evidence.request;
        struct e1_reply reply={0};
        memset(frame,0xa5,sizeof(frame));
        uint32_t start=k_cycle_get_32();
#ifdef CONFIG_BUILD_WITH_TFM
        psa_invec input={&request,sizeof(request)};
        psa_outvec output[2]={{&reply,sizeof(reply)},{frame,sizeof(frame)}};
        e1_capture_evidence.transport_status=psa_call(service,PSA_IPC_CALL,&input,1,output,2);
        e1_capture_evidence.output_length=output[1].len;
#else
        e1_run(&request,&reply,frame);
        e1_capture_evidence.transport_status=0;
        e1_capture_evidence.output_length=reply.capture.length;
#endif
        e1_capture_evidence.elapsed_cycles=k_cycle_get_32()-start;
        e1_capture_evidence.reply=reply;
        memcpy((void *)e1_capture_evidence.output,frame,sizeof(frame));
        ++e1_capture_evidence.round;
        e1_capture_evidence.gate=0;
        e1_capture_evidence.done=0x434f4d50u;
    }
}
