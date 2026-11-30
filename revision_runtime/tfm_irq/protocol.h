#ifndef TD_IRQ_PROTOCOL_H
#define TD_IRQ_PROTOCOL_H
#include <stdint.h>
#define TD_IRQ_SID 0xfffff073u
enum td_irq_test {
    TD_NORMAL, TD_SPURIOUS, TD_DROP_IRQ, TD_SHORT_RX, TD_NACK,
    TD_UNEXPECTED_STOP, TD_NS_PENDING, TD_QUARANTINE, TD_AFTER_QUARANTINE
};
enum { TD_OK = 0, TD_IO = -5, TD_TIMEOUT = -110, TD_RESET_REQUIRED = -19 };
struct td_irq_reply {
    int32_t result;
    uint32_t output_length, accepted_tokens, device_signals, timer_signals;
    uint32_t ignored_signals, ack_writes, tx_amount, rx_amount, error_source;
    uint32_t quarantined, stop_seen, mmio_writes, status_at_timeout, mode, unexpected_event;
    uint8_t output[16];
};
#endif
