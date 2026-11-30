#ifndef TD_IRQ_RUNTIME_H
#define TD_IRQ_RUNTIME_H
#include "protocol.h"
int td_irq_runtime_init(void);
void td_irq_run(uint32_t test_case, struct td_irq_reply *reply);
void td_irq_idle_signals(uint32_t signals);
#endif
