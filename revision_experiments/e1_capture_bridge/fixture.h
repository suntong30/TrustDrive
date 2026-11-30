#ifndef E1_CAPTURE_FIXTURE_H
#define E1_CAPTURE_FIXTURE_H
#include "capture.h"
/* Software protocol fixture only: no physical GPIO, DMA or camera access. */
enum e1_fault {
    E1_NORMAL, E1_NO_VSYNC, E1_VSYNC_STUCK, E1_NO_HREF, E1_PCLK_STUCK,
    E1_SHORT_LINE, E1_LONG_LINE, E1_EARLY_FRAME, E1_EXTRA_ROW,
    E1_NO_END_VSYNC, E1_READ_ERROR, E1_DELAYED_START, E1_FROZEN_CLOCK,
    E1_FAULT_COUNT
};
struct e1_fixture {
    uint32_t fault, seed, sample_high, href_high, vsync_high, hold;
    uint32_t cursor, clock, initial_clock;
};
int e1_fixture_read(void *, uint32_t *);
uint32_t e1_fixture_now(void *);
uint32_t e1_hash(const uint8_t *, size_t);
/* Public bridge used by the host and a real TF-M IPC test partition. */
struct e1_request {
    uint32_t profile, fault, seed, sample_high, href_high, vsync_high;
    uint32_t hold, max_samples, timeout_us, initial_clock, capacity;
};
struct e1_reply { struct e1_result capture; uint32_t hash, guards_ok; };
int e1_run(const struct e1_request *, struct e1_reply *, uint8_t *);
#endif
