#include <stdint.h>
#include <stddef.h>
#include <string.h>
#include "psa/service.h"
#include "psa_manifest/tfm_e1sensor_partition.h"
#include "protocol.h"

static struct e1_sensor_reply result;
static intptr_t escape_buffer[5];
static psa_handle_t active_handle;
static uint32_t remaining, addresses[64], address_count, rx_pointer, tx_pointer;
static uint32_t header[6];
extern uint8_t readerBuffer[100], writeBuffer[100];

static void stop(int status)
{
    result.harness_status=status;
    __builtin_longjmp(escape_buffer,1);
}
static void consume(void *data, size_t length)
{
    if (length>remaining || psa_read(active_handle,0,data,length)!=length) { stop(-110); }
    remaining-=length;
}
static void record_write(psa_handle_t handle, uint32_t index, const void *buffer, size_t length)
{
    (void)handle;
    if (index>1 || length>16) { stop(-74); }
    unsigned slot=(result.phase==2 ? 2 : 0)+index;
    ++result.outputs[slot]; result.lengths[slot]=length;
    if (index==0 && length==4) {
        memcpy(result.phase==2 ? result.read_status : result.init_status,buffer,4);
    } else if (index==1 && result.phase==2) { memcpy(result.data,buffer,length); }
}
int e1_sensor_printf(const char *format, ...) { (void)format; return 0; }
int e1_sensor_puts(const char *text) { (void)text; return 0; }
/* The archived bytes are included unchanged; output/printf are explicit test
 * interception points. Actual external IPC happens in tfm_e1sensor_init. */
#define psa_write record_write
#include "dummy_partition.c"
#undef psa_write

static uint32_t access(uint32_t address, int writing, uint32_t value)
{
    uint8_t command[6], payload[64]; uint32_t expected;
    if (result.events_consumed>=result.event_count) { stop(-110); }
    consume(command,sizeof(command)); memcpy(&expected,command+2,4);
    uint32_t index=command[0]&63;
    result.mismatch_address=address; result.expected_value=expected; result.actual_value=value;
    if (index>=address_count || addresses[index]!=address ||
        !!(command[0]&128)!=!!writing || command[1]>sizeof(payload)) { stop(-74); }
    if (address==0x5000b534u || address==0x5000b544u) {
        uint32_t *pointer=address==0x5000b534u ? &rx_pointer : &tx_pointer;
        if (writing) {
            uint32_t base=(uint32_t)(uintptr_t)(address==0x5000b534u ? readerBuffer : writeBuffer);
            if (value<base || value>=base+100) { stop(-74); }
            *pointer=value;
        } else { expected=*pointer; }
    } else if (writing && expected!=value) { stop(-74); }
    if (command[1]) {
        uint32_t base=(uint32_t)(uintptr_t)readerBuffer;
        if (rx_pointer<base || rx_pointer>base+100-command[1]) { stop(-74); }
        consume(payload,command[1]); memcpy((void *)(uintptr_t)rx_pointer,payload,command[1]);
    }
    ++result.events_consumed;
    return expected;
}
int replayer_read32(uint32_t base, uint32_t offset, char name[], uint32_t *value)
{
    (void)name; *value=access(base+offset,0,0); return 0;
}
int replayer_write32(uint32_t base, uint32_t offset, char name[], uint32_t value)
{
    (void)name; access(base+offset,1,value); return 0;
}

static psa_status_t run(const psa_msg_t *message)
{
    if (message->in_size[0]<24 || message->in_size[0]>E1_SENSOR_PROGRAM_MAX ||
        message->out_size[0]!=sizeof(result)) { return PSA_ERROR_INVALID_ARGUMENT; }
    for (unsigned i=1;i<PSA_MAX_IOVEC;++i) {
        if (message->in_size[i] || message->out_size[i]) { return PSA_ERROR_INVALID_ARGUMENT; }
    }
    memset(&result,0,sizeof(result)); result.init_return=0x7fffffff; result.read_return=0x7fffffff;
    memset(&dev,0,sizeof(dev)); memset(readerBuffer,0,sizeof(readerBuffer));
    memset(writeBuffer,0,sizeof(writeBuffer)); rx_pointer=tx_pointer=0;
    remaining=message->in_size[0]; active_handle=message->handle;
    if (__builtin_setjmp(escape_buffer)==0) {
        consume(header,sizeof(header)); address_count=header[2]; result.event_count=header[1];
        if (header[0]!=0x45315346 || address_count>64 || header[5]!=message->in_size[0] ||
            header[3]>4 || header[4]>16 || result.event_count>25000) { stop(-22); }
        consume(addresses,address_count*4);
#if E1_SUBJECT_mpu9250
        params=mpu9x50_params[0];
#elif E1_SUBJECT_mma845x
        params=mma8x5x_params[0];
#elif E1_SUBJECT_mpl3115a2
        params=mpl3115a2_params[0];
#elif E1_SUBJECT_mag3110
        params=mag3110_params[0];
#elif E1_SUBJECT_dht11
        params=dht_params[0];
#endif
        result.phase=0;
#if E1_SUBJECT_dht11
        replayer_rtc_init();
#else
        replayer_i2c_init();
#endif
        psa_msg_t synthetic={0}; synthetic.handle=message->handle;
        synthetic.out_size[0]=4; synthetic.out_size[1]=header[4];
        result.phase=1; result.init_return=tfm_sensor_init(&synthetic);
        synthetic.out_size[0]=header[3];
        result.phase=2; result.read_return=tfm_sensor_read(&synthetic);
        if (remaining || result.events_consumed!=result.event_count) { stop(-74); }
        result.mismatch_address=0; result.expected_value=0; result.actual_value=0;
    }
    psa_write(message->handle,0,&result,sizeof(result));
    return PSA_SUCCESS;
}

psa_status_t tfm_e1sensor_init(void)
{
    for (;;) {
        psa_wait(PSA_WAIT_ANY,PSA_BLOCK); psa_msg_t message;
        if (psa_get(TFM_E1_SENSOR_SIGNAL,&message)!=PSA_SUCCESS) { psa_panic(); }
        psa_status_t status;
        switch (message.type) {
        case PSA_IPC_CONNECT:
        case PSA_IPC_DISCONNECT: status=PSA_SUCCESS; break;
        case PSA_IPC_CALL: status=run(&message); break;
        default: status=PSA_ERROR_NOT_SUPPORTED;
        }
        psa_reply(message.handle,status);
    }
}
