#ifndef E1_CAPTURE_H
#define E1_CAPTURE_H
#include <stddef.h>
#include <stdint.h>

/* Logical port: data[7:0], PCLK[8], HREF[9], VSYNC[10]. A board backend
 * must sample these coherently and meet the sensor's setup/hold timing. */
#define E1_PCLK (1u << 8)
#define E1_HREF (1u << 9)
#define E1_VSYNC (1u << 10)
#define E1_NATIVE_WIDTH 160u
#define E1_NATIVE_HEIGHT 120u
#define E1_MAX_OUTPUT (64u * 64u * 2u)
enum { E1_OK=0, E1_IO=-5, E1_INVALID=-22, E1_FRAME=-74, E1_TIMEOUT=-110 };
struct e1_config {
    uint32_t side, max_samples, timeout_us;
    uint32_t sample_high, href_high, vsync_high;
};
struct e1_source {
    void *context;
    int (*read_port)(void *, uint32_t *);
    uint32_t (*now_us)(void *);
};
struct e1_result {
    int32_t status;
    uint32_t length, samples, rows, wire_bytes, elapsed_us, stop_reason;
};
enum { E1_DONE, E1_BAD_ARGUMENT, E1_PORT_ERROR, E1_BAD_FRAME,
       E1_TIME_LIMIT, E1_POLL_LIMIT };
int e1_capture(const struct e1_config *, const struct e1_source *,
               uint8_t *, size_t, struct e1_result *);
#endif
