#ifndef E1_SENSOR_BRIDGE_H
#define E1_SENSOR_BRIDGE_H
#include <stdint.h>
#define E1_SENSOR_PROGRAM_MAX 150000u
#define E1_SENSOR_SID 0xfffff076u
struct e1_sensor_reply {
    int32_t harness_status, init_return, read_return;
    uint32_t events_consumed, event_count, phase, mismatch_address;
    uint32_t expected_value, actual_value, outputs[4], lengths[4];
    uint8_t init_status[4], read_status[4], data[16];
};
#endif
