#include "fixture.h"
#include "generated_profiles.h"
#include <string.h>

uint32_t e1_fixture_now(void *context)
{
    struct e1_fixture *f=context;
    return f->clock;
}

int e1_fixture_read(void *context, uint32_t *port)
{
    struct e1_fixture *f=context;
    uint32_t k=f->cursor++/f->hold, delay=f->fault==E1_DELAYED_START ? 200 : 4;
    uint32_t h=0, v=0, p=!f->sample_high, data=0;
    if (f->fault!=E1_FROZEN_CLOCK) { ++f->clock; }
    if (f->fault==E1_READ_ERROR && k>=55*644+200) { return -1; }
    if (f->fault==E1_NO_VSYNC || f->fault==E1_FROZEN_CLOCK) { goto emit; }
    if (k<delay) { goto emit; }
    if (k<delay+4 || f->fault==E1_VSYNC_STUCK) { v=1; goto emit; }
    if (f->fault==E1_NO_HREF) { goto emit; }
    k-=delay+4;
    if (f->fault==E1_PCLK_STUCK && k>=55*644) { h=1; goto emit; }
    if (f->fault==E1_EARLY_FRAME && k>=55*644) { v=1; goto emit; }
    if (k<(E1_NATIVE_HEIGHT+(f->fault==E1_EXTRA_ROW))*644) {
        uint32_t y=k/644, phase=k%644, byte=phase/2, x=byte/2;
        uint32_t pixel=(((x+f->seed)&31)<<11) |
                       (((y+f->seed)&63)<<5) | ((x+y+f->seed)&31);
        h=phase<640;
        if (f->fault==E1_SHORT_LINE && y==55 && phase>=200) { h=0; }
        if (f->fault==E1_LONG_LINE && y==55 && phase<642) { h=1; }
        if (h) {
            p=(phase&1) ? f->sample_high : !f->sample_high;
            data=(byte&1) ? pixel&255 : pixel>>8;
        }
    } else { v=f->fault!=E1_NO_END_VSYNC; }
emit:
    *port=data | (p ? E1_PCLK : 0) |
        ((h==f->href_high) ? E1_HREF : 0) |
        ((v==f->vsync_high) ? E1_VSYNC : 0);
    return 0;
}

uint32_t e1_hash(const uint8_t *data, size_t length)
{
    uint32_t h=2166136261u;
    for (size_t i=0; i<length; ++i) { h=(h^data[i])*16777619u; }
    return h;
}

int e1_run(const struct e1_request *q, struct e1_reply *reply, uint8_t *output)
{
    struct { uint8_t before[16], data[E1_MAX_OUTPUT], after[16]; } buffer;
    struct e1_fixture fixture;
    struct e1_source source;
    struct e1_config cfg;
    memset(reply, 0, sizeof(*reply));
    memset(&buffer, 0xa5, sizeof(buffer));
    if (q->profile>=E1_PROFILE_COUNT || q->fault>=E1_FAULT_COUNT ||
        !q->hold || q->hold>4 || q->capacity>E1_MAX_OUTPUT) {
        reply->capture.status=E1_INVALID;
        reply->capture.stop_reason=E1_BAD_ARGUMENT;
        return E1_INVALID;
    }
    fixture=(struct e1_fixture){q->fault,q->seed,q->sample_high,q->href_high,
        q->vsync_high,q->hold,0,q->initial_clock,q->initial_clock};
    source=(struct e1_source){&fixture,e1_fixture_read,e1_fixture_now};
    cfg=e1_profiles[q->profile];
    cfg.sample_high=q->sample_high; cfg.href_high=q->href_high;
    cfg.vsync_high=q->vsync_high; cfg.max_samples=q->max_samples;
    cfg.timeout_us=q->timeout_us;
    e1_capture(&cfg, &source, buffer.data, q->capacity, &reply->capture);
    reply->hash=e1_hash(buffer.data, reply->capture.length);
    reply->guards_ok=1;
    for (unsigned i=0; i<16; ++i) {
        reply->guards_ok &= buffer.before[i]==0xa5 && buffer.after[i]==0xa5;
    }
    if (reply->capture.status!=E1_INVALID) {
        for (unsigned i=cfg.side*cfg.side*2; i<E1_MAX_OUTPUT; ++i) {
            reply->guards_ok &= buffer.data[i]==0xa5;
        }
    }
    if (output) { memcpy(output, buffer.data, E1_MAX_OUTPUT); }
    return reply->capture.status;
}
