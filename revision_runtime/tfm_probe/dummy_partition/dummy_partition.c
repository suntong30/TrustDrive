#include <stdint.h>
#include <string.h>
#include "psa/service.h"
#include "psa_manifest/tfm_dummy_partition.h"
#include "bounded_i2c.h"
#include "protocol.h"
#ifdef TD_GENERATED_MPU
#include "generated_mpu.h"
#endif

static uint32_t mmio_writes, accepted_requests;
#ifdef TD_MPU_SAMPLE_PROBE
static uint8_t identity, power_management;
static int startup_result;
#endif

uint32_t td_mmio_read(uint32_t offset)
{
    uint32_t value = *(volatile uint32_t *)(uintptr_t)(0x50009000u + offset);
    __asm volatile("dmb sy" ::: "memory");
    return value;
}

void td_mmio_write(uint32_t offset, uint32_t value)
{
    __asm volatile("dmb sy" ::: "memory");
    *(volatile uint32_t *)(uintptr_t)(0x50009000u + offset) = value;
    ++mmio_writes;
}

void td_i2c_configure_pins(void)
{
    *(volatile uint32_t *)0x50842a08u = 0x60cu;
    *(volatile uint32_t *)0x50842a0cu = 0x60cu;
}

static psa_status_t handle_call(const psa_msg_t *message)
{
    uint32_t command;
    struct td_reply reply = {0};
    if (message->in_size[0] != sizeof(command) || message->out_size[0] != sizeof(reply)) {
        return PSA_ERROR_INVALID_ARGUMENT;
    }
    for (unsigned i = 1; i < PSA_MAX_IOVEC; ++i) {
        if (message->in_size[i] || message->out_size[i]) {
            return PSA_ERROR_INVALID_ARGUMENT;
        }
    }
    if (psa_read(message->handle, 0, &command, sizeof(command)) != sizeof(command)) {
        return PSA_ERROR_INVALID_ARGUMENT;
    }
    if (command > TD_DISABLE_TEST) {
        return PSA_ERROR_NOT_PERMITTED;
    }
#ifndef TD_ENABLE_FAULT_TESTS
    if (command != TD_PING && command != TD_READ_68) {
        return PSA_ERROR_NOT_PERMITTED;
    }
#endif
    ++accepted_requests;
    if (command != TD_PING) {
        uint8_t address = command == TD_READ_69 ? 0x69 : command == TD_READ_77 ? 0x77 : 0x68;
#ifdef TD_ENABLE_FAULT_TESTS
        if (command == TD_DISABLE_TEST) {
            td_mmio_write(0x500, 0);
        }
#endif
#ifdef TD_MPU_SAMPLE_PROBE
#ifdef TD_GENERATED_MPU
        /* Normal and quarantined reads use the emitted artifact. Alternate
         * addresses remain explicit test-only faults, not generated templates. */
        if (address == 0x68) {
            reply.result = td_generated_mpu_sample(reply.bytes, 14);
        } else {
            reply.result = td_i2c_read_register(address, 0x3b, reply.bytes, 14);
        }
#else
        reply.result = td_i2c_read_register(address, 0x3b, reply.bytes, 14);
#endif
#else
        reply.result = td_i2c_read_register(address, 0x75, reply.bytes, 1);
#endif
        struct td_i2c_evidence details = td_i2c_last_evidence();
        reply.polls = details.polls;
        reply.error_source = details.error_source;
        reply.tx_amount = details.tx_amount;
        reply.rx_amount = details.rx_amount;
        reply.stop_ack = details.stop_acknowledged;
        reply.quarantined = details.quarantined;
    }
#ifdef TD_MPU_SAMPLE_PROBE
    else {
        reply.result = startup_result;
        reply.bytes[0] = identity;
        reply.bytes[1] = power_management;
    }
#endif
    reply.accepted_requests = accepted_requests;
    reply.total_mmio_writes = mmio_writes;
    psa_write(message->handle, 0, &reply, sizeof(reply));
    return PSA_SUCCESS;
}

psa_status_t tfm_dp_req_mngr_init(void)
{
    td_i2c_init_after_reset();
#ifdef TD_MPU_SAMPLE_PROBE
    startup_result = td_i2c_read_register(0x68, 0x75, &identity, 1);
    if (startup_result == 0) {
        startup_result = td_i2c_read_register(0x68, 0x6b, &power_management, 1);
    }
    if (startup_result == 0 && (identity != 0x68 || (power_management & 0x40u))) {
        startup_result = TD_I2C_IO;
    }
#endif
    for (;;) {
        psa_signal_t signals = psa_wait(PSA_WAIT_ANY, PSA_BLOCK);
        if (!(signals & TFM_DP_REVISION_SIGNAL)) {
            psa_panic();
        }
        psa_msg_t message;
        if (psa_get(TFM_DP_REVISION_SIGNAL, &message) != PSA_SUCCESS) {
            psa_panic();
        }
        psa_status_t result;
        switch (message.type) {
        case PSA_IPC_CONNECT:
        case PSA_IPC_DISCONNECT:
            result = PSA_SUCCESS;
            break;
        case PSA_IPC_CALL:
            result = handle_call(&message);
            break;
        default:
            result = PSA_ERROR_NOT_SUPPORTED;
            break;
        }
        psa_reply(message.handle, result);
    }
}
