#ifndef TD_MPU_IRQ_GENERATED_H
#define TD_MPU_IRQ_GENERATED_H
#include <stdint.h>
struct td_mpu_token { uint32_t irq, trigger_offset, enable_mask, event_offset, clear_offset, expected_count; };
extern const struct td_mpu_token td_mpu_tokens[2];
#define TD_MPU_REG 0x3bu
#define TD_MPU_BYTES 14u
#endif
