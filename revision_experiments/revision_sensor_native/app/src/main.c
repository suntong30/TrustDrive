#include <zephyr/kernel.h>
#include <psa/client.h>
#include <string.h>
#include "protocol.h"
volatile struct {
    uint32_t magic, gate, done, round, program_size;
    int32_t transport_status;
    uint32_t clock_hz, elapsed_cycles, reply_size;
    struct e1_sensor_reply reply;
} e1_sensor_evidence;
uint8_t e1_sensor_program[E1_SENSOR_PROGRAM_MAX];
int main(void)
{
    psa_handle_t service=psa_connect(E1_SENSOR_SID,1);
    if (service<=0) { e1_sensor_evidence.transport_status=service; return 1; }
    e1_sensor_evidence.clock_hz=sys_clock_hw_cycles_per_sec();
    e1_sensor_evidence.magic=0x45315342;
    for (;;) {
        if (!e1_sensor_evidence.gate) { k_msleep(1); continue; }
        struct e1_sensor_reply reply={0};
        psa_invec input={e1_sensor_program,e1_sensor_evidence.program_size};
        psa_outvec output={&reply,sizeof(reply)};
        uint32_t start=k_cycle_get_32();
        if (input.len>sizeof(e1_sensor_program)) { e1_sensor_evidence.transport_status=-135; }
        else { e1_sensor_evidence.transport_status=psa_call(service,PSA_IPC_CALL,&input,1,&output,1); }
        e1_sensor_evidence.elapsed_cycles=k_cycle_get_32()-start;
        e1_sensor_evidence.reply=reply; e1_sensor_evidence.reply_size=output.len;
        ++e1_sensor_evidence.round; e1_sensor_evidence.gate=0;
        e1_sensor_evidence.done=0x434f4d50;
    }
}
