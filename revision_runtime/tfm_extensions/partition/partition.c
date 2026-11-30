#include <stdint.h>
#include "psa/service.h"
#include "psa_manifest/tfm_extension_partition.h"
#include "bounded_i2c.h"
#include "extension_io.h"
#include "generated_extensions.h"
#include "protocol.h"

static int mpu_status, adc_status, spi_status;

uint32_t td_ext_read(uint32_t address)
{
    uint32_t value = *(volatile uint32_t *)(uintptr_t)address;
    __asm volatile("dmb sy" ::: "memory");
    return value;
}

void td_ext_write(uint32_t address, uint32_t value)
{
    __asm volatile("dmb sy" ::: "memory");
    *(volatile uint32_t *)(uintptr_t)address = value;
}

uint32_t td_mmio_read(uint32_t offset) { return td_ext_read(0x50009000u + offset); }
void td_mmio_write(uint32_t offset, uint32_t value) { td_ext_write(0x50009000u + offset, value); }
void td_i2c_configure_pins(void)
{
    td_ext_write(0x50842a08u, 0x60c);
    td_ext_write(0x50842a0cu, 0x60c);
}

static psa_status_t handle_call(const psa_msg_t *message)
{
    uint32_t operation;
    struct td_extension_reply reply = {0};
    if (message->in_size[0] != sizeof(operation) || message->out_size[0] != sizeof(reply)) {
        return PSA_ERROR_INVALID_ARGUMENT;
    }
    for (unsigned i = 1; i < PSA_MAX_IOVEC; ++i) {
        if (message->in_size[i] || message->out_size[i]) {
            return PSA_ERROR_INVALID_ARGUMENT;
        }
    }
    if (psa_read(message->handle, 0, &operation, sizeof(operation)) != sizeof(operation)) {
        return PSA_ERROR_INVALID_ARGUMENT;
    }
    reply.length = td_generated_length(operation);
    if (!reply.length) {
        return PSA_ERROR_NOT_PERMITTED;
    }
    reply.result = operation < 5 ? mpu_status : operation == 5 ? adc_status : spi_status;
    if (!reply.result) {
        reply.result = td_generated_call(operation, reply.output, reply.length);
    }
    psa_write(message->handle, 0, &reply, sizeof(reply));
    return PSA_SUCCESS;
}

psa_status_t tfm_ext_init(void)
{
#if TD_HAS_MPU
    td_i2c_init_after_reset();
    uint8_t id = 0, power = 0;
    mpu_status = td_i2c_read_register(0x68, 0x75, &id, 1);
    if (!mpu_status) {
        mpu_status = td_i2c_read_register(0x68, 0x6b, &power, 1);
    }
    if (!mpu_status && (id != 0x68 || (power & 0x40))) {
        mpu_status = TD_I2C_IO;
    }
#endif
#if TD_HAS_ADC
    adc_status = td_adc_init_after_reset();
#endif
#if TD_HAS_SPI
    spi_status = td_spi_init_after_reset();
#endif
    for (;;) {
        psa_signal_t signals = psa_wait(PSA_WAIT_ANY, PSA_BLOCK);
        psa_msg_t message;
        if (!(signals & TFM_EXT_REVISION_SIGNAL) ||
            psa_get(TFM_EXT_REVISION_SIGNAL, &message) != PSA_SUCCESS) {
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
        }
        psa_reply(message.handle, result);
    }
}
