#ifndef TD_EXTENSION_PROTOCOL_H
#define TD_EXTENSION_PROTOCOL_H
#include <stdint.h>
#define TD_EXTENSION_SID 0xfffff072u
struct td_extension_reply {
    int32_t result;
    uint32_t length;
    uint8_t output[16];
};
#endif
