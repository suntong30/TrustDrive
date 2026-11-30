/* Revision-only negative tests. Build success is not a security test result. */
#include <zephyr/kernel.h>
#include <psa/client.h>
#include <stdint.h>
#include <string.h>
#include "protocol.h"
#include "pointer_probe.h"

volatile struct {
    uint32_t magic, version, count, failures, completed, active_case, phase;
    uint32_t rows[8][10];
} td_pointer_evidence;

static psa_status_t ping(psa_handle_t handle, struct td_reply *reply)
{
    uint32_t command = TD_PING;
    psa_invec input = {&command, sizeof(command)};
    psa_outvec output = {reply, sizeof(*reply)};
    memset(reply, 0, sizeof(*reply));
    return psa_call(handle, PSA_IPC_CALL, &input, 1, &output, 1);
}

unsigned td_run_pointer_probe(psa_handle_t handle)
{
    td_pointer_evidence.magic = 0x54445054;
    td_pointer_evidence.version = 1;
    for (unsigned kind = 0; kind < 8; ++kind) {
        uint32_t command = TD_READ_68;
        uint8_t raw_output[sizeof(struct td_reply)];
        psa_invec input = {&command, sizeof(command)};
        psa_outvec output = {raw_output, sizeof(raw_output)};
        const psa_invec *inputs = &input;
        psa_outvec *outputs = &output;
        /* Nonzero lengths throughout. No test dereferences these addresses. */
        switch (kind) {
        case 0: input.base = NULL; break;
        case 1: input.base = (const void *)(uintptr_t)0x30000000u; break;
        case 2: input.base = (const void *)(uintptr_t)0xfffffffeu; break;
        case 3: output.base = NULL; break;
        case 4: output.base = (void *)(uintptr_t)0x30000000u; break;
        case 5: output.base = (void *)(uintptr_t)0xfffffff0u; break;
        case 6: inputs = (const psa_invec *)(uintptr_t)0x30000000u; break;
        case 7: outputs = (psa_outvec *)(uintptr_t)0x30000000u; break;
        }
        memset(raw_output, 0xa5, sizeof(raw_output));
        td_pointer_evidence.active_case = kind;
        td_pointer_evidence.phase = 1; /* before liveness check */
        struct td_reply before, after;
        psa_status_t before_status = ping(handle, &before);
        td_pointer_evidence.phase = 2; /* malformed request in flight */
        psa_status_t status = psa_call(handle, PSA_IPC_CALL, inputs, 1, outputs, 1);
        td_pointer_evidence.phase = 3; /* after liveness check */
        psa_status_t after_status = ping(handle, &after);
        unsigned unchanged = 1;
        for (unsigned i = 0; i < sizeof(raw_output); ++i) {
            unchanged &= raw_output[i] == 0xa5;
        }
        unsigned passed = before_status == PSA_SUCCESS && after_status == PSA_SUCCESS
            && status == PSA_ERROR_PROGRAMMER_ERROR && unchanged
            && before.total_mmio_writes == after.total_mmio_writes
            && after.accepted_requests == before.accepted_requests + 1;
        uint32_t row[10] = {kind, (uint32_t)status, passed, unchanged,
            before.total_mmio_writes, after.total_mmio_writes,
            before.accepted_requests, after.accepted_requests,
            (uint32_t)before_status, (uint32_t)after_status};
        for (unsigned i = 0; i < 10; ++i) {
            td_pointer_evidence.rows[kind][i] = row[i];
        }
        ++td_pointer_evidence.count;
        td_pointer_evidence.failures += !passed;
        td_pointer_evidence.phase = 4; /* result persisted */
        printk("TD_POINTER,%u,%d,%u,%u,%u,%u,%u,%u,%d,%d\n", kind, status, passed,
               unchanged, before.total_mmio_writes, after.total_mmio_writes,
               before.accepted_requests, after.accepted_requests, before_status, after_status);
        k_msleep(5);
    }
    td_pointer_evidence.completed = 0x434f4d50;
    return td_pointer_evidence.failures;
}
