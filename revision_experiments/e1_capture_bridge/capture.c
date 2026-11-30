#include "capture.h"
#include <string.h>

int e1_capture(const struct e1_config *cfg, const struct e1_source *source,
               uint8_t *out, size_t capacity, struct e1_result *r)
{
    uint32_t start, previous=0, row=0, col=0, state=0, left, top, bytes;
    if (!r) { return E1_INVALID; }
    memset(r, 0, sizeof(*r));
    r->status=E1_INVALID; r->stop_reason=E1_BAD_ARGUMENT;
    if (!cfg || !source || !source->read_port || !source->now_us || !out ||
        (cfg->side!=48 && cfg->side!=64) || !cfg->max_samples ||
        !cfg->timeout_us || cfg->timeout_us>0x7fffffffu ||
        cfg->sample_high>1 || cfg->href_high>1 || cfg->vsync_high>1) {
        return r->status;
    }
    bytes=cfg->side*cfg->side*2;
    if (capacity<bytes) { return r->status; }
    left=(E1_NATIVE_WIDTH-cfg->side)/2;
    top=(E1_NATIVE_HEIGHT-cfg->side)/2;
    start=source->now_us(source->context);
    r->status=E1_TIMEOUT; r->stop_reason=E1_POLL_LIMIT;
    while (r->samples<cfg->max_samples) {
        uint32_t port, clock, href, vsync, edge;
        r->elapsed_us=source->now_us(source->context)-start;
        if (r->elapsed_us>=cfg->timeout_us) {
            r->stop_reason=E1_TIME_LIMIT; break;
        }
        ++r->samples;
        if (source->read_port(source->context, &port)) {
            r->status=E1_IO; r->stop_reason=E1_PORT_ERROR; break;
        }
        clock=!!(port&E1_PCLK);
        href=(!!(port&E1_HREF)==cfg->href_high);
        vsync=(!!(port&E1_VSYNC)==cfg->vsync_high);
        edge=(clock!=previous && clock==cfg->sample_high);
        previous=clock;
        if (state==0) { if (vsync) { state=1; } continue; }
        if (state==1) { if (!vsync) { state=2; } else { continue; } }
        /* Finish a line before considering an adjacent frame-sync edge. */
        if (state==3 && !href) {
            if (col!=E1_NATIVE_WIDTH*2) { goto bad_frame; }
            ++row; r->rows=row; state=2;
        }
        if (vsync) {
            if (href || state!=2 || row!=E1_NATIVE_HEIGHT) { goto bad_frame; }
            r->length=bytes; r->status=E1_OK; r->stop_reason=E1_DONE;
            r->elapsed_us=source->now_us(source->context)-start;
            return E1_OK;
        }
        if (state==2 && href) {
            if (row>=E1_NATIVE_HEIGHT) { goto bad_frame; }
            state=3; col=0;
        }
        if (state==3 && edge) {
            if (col>=E1_NATIVE_WIDTH*2) { goto bad_frame; }
            if (row>=top && row<top+cfg->side && col>=left*2 &&
                col<(left+cfg->side)*2) {
                out[((row-top)*cfg->side*2)+(col-left*2)]=(uint8_t)port;
            }
            ++col; ++r->wire_bytes;
        }
    }
    goto failed;
bad_frame:
    r->status=E1_FRAME; r->stop_reason=E1_BAD_FRAME;
failed:
    r->elapsed_us=source->now_us(source->context)-start;
    memset(out, 0, bytes); /* A partial image must never be advertised. */
    return r->status;
}
