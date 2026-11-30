#ifndef TD_REVISION_PROTOCOL_H
#define TD_REVISION_PROTOCOL_H
#include <stdint.h>
#define TD_REVISION_SID 0xfffff071u
enum { TD_PING, TD_READ_68, TD_READ_69, TD_READ_77, TD_DISABLE_TEST };
struct td_reply {
    int32_t result;
    uint32_t polls, error_source, tx_amount, rx_amount, stop_ack, quarantined;
    uint32_t accepted_requests, total_mmio_writes;
#ifdef TD_MPU_SAMPLE_PROBE
    uint8_t bytes[16];
#else
    uint8_t bytes[4];
#endif
};
#endif
