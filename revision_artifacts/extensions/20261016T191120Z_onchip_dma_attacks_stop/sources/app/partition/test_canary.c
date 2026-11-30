/* Non-secret data fixture only; not driver or service code. Kept in secure RAM
 * for actual NS-owned peripheral DMA attempts against a known pattern. */
#include <stdint.h>
__attribute__((used, aligned(4))) volatile uint16_t td_dma_canary[4] = {
    0x8fa0, 0x8123, 0x8456, 0x8789
};
