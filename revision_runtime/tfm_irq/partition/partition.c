#include "psa/service.h"
#include "psa_manifest/tfm_irq_partition.h"
#include "protocol.h"
#include "runtime.h"

static int startup;

static psa_status_t call(const psa_msg_t *message)
{
    uint32_t test_case;
    if (message->in_size[0] != sizeof(test_case) || message->out_size[0] != sizeof(struct td_irq_reply)) {
        return PSA_ERROR_INVALID_ARGUMENT;
    }
    for (unsigned i = 1; i < PSA_MAX_IOVEC; ++i) {
        if (message->in_size[i] || message->out_size[i]) { return PSA_ERROR_INVALID_ARGUMENT; }
    }
    if (psa_read(message->handle, 0, &test_case, sizeof(test_case)) != sizeof(test_case) ||
        test_case > TD_AFTER_QUARANTINE) { return PSA_ERROR_INVALID_ARGUMENT; }
    struct td_irq_reply reply = {0};
    if (startup) { reply.result = startup; }
    else { td_irq_run(test_case, &reply); }
    psa_write(message->handle, 0, &reply, sizeof(reply));
    return PSA_SUCCESS;
}

psa_status_t tfm_irqrev_init(void)
{
    startup = td_irq_runtime_init();
    for (;;) {
        psa_signal_t signals = psa_wait(PSA_WAIT_ANY, PSA_BLOCK);
        td_irq_idle_signals(signals);
        if (!(signals & TFM_IRQ_REVISION_SIGNAL)) { continue; }
        psa_msg_t message;
        if (psa_get(TFM_IRQ_REVISION_SIGNAL, &message) != PSA_SUCCESS) { psa_panic(); }
        psa_status_t result;
        switch (message.type) {
        case PSA_IPC_CONNECT:
        case PSA_IPC_DISCONNECT: result = PSA_SUCCESS; break;
        case PSA_IPC_CALL: result = call(&message); break;
        default: result = PSA_ERROR_NOT_SUPPORTED;
        }
        psa_reply(message.handle, result);
    }
}
