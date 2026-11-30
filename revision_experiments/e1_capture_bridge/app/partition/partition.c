#include <string.h>
#include "psa/service.h"
#include "psa_manifest/tfm_e1capture_partition.h"
#include "fixture.h"

static uint8_t frame[E1_MAX_OUTPUT];
static psa_status_t capture(const psa_msg_t *message)
{
    struct e1_request request;
    struct e1_reply reply;
    if (message->in_size[0]!=sizeof(request) || message->out_size[0]!=sizeof(reply) ||
        message->out_size[1]!=sizeof(frame)) { return PSA_ERROR_INVALID_ARGUMENT; }
    for (unsigned i=1;i<PSA_MAX_IOVEC;++i) {
        if (message->in_size[i] || (i>1 && message->out_size[i])) {
            return PSA_ERROR_INVALID_ARGUMENT;
        }
    }
    if (psa_read(message->handle,0,&request,sizeof(request))!=sizeof(request)) {
        return PSA_ERROR_INVALID_ARGUMENT;
    }
    memset(frame,0,sizeof(frame));
    e1_run(&request,&reply,frame);
    psa_write(message->handle,0,&reply,sizeof(reply));
    if (reply.capture.status==E1_OK) {
        psa_write(message->handle,1,frame,reply.capture.length);
    }
    return PSA_SUCCESS;
}

psa_status_t tfm_e1capture_init(void)
{
    for (;;) {
        psa_wait(PSA_WAIT_ANY,PSA_BLOCK);
        psa_msg_t message;
        if (psa_get(TFM_E1_CAPTURE_SIGNAL,&message)!=PSA_SUCCESS) { psa_panic(); }
        psa_status_t status;
        switch (message.type) {
        case PSA_IPC_CONNECT:
        case PSA_IPC_DISCONNECT: status=PSA_SUCCESS; break;
        case PSA_IPC_CALL: status=capture(&message); break;
        default: status=PSA_ERROR_NOT_SUPPORTED;
        }
        psa_reply(message.handle,status);
    }
}
