#ifndef NATIVE_PSA_SHIM_H
#define NATIVE_PSA_SHIM_H
#include <stdint.h>
#include <stddef.h>
typedef int32_t psa_handle_t;
typedef int32_t psa_status_t;
typedef uint32_t psa_signal_t;
typedef struct { int32_t type; psa_handle_t handle; int32_t client_id; void *rhandle; size_t in_size[4],out_size[4]; } psa_msg_t;
typedef struct { const void *base; size_t len; } psa_invec;
typedef struct { void *base; size_t len; } psa_outvec;
#define PSA_MAX_IOVEC 4
#define PSA_SUCCESS 0
#define PSA_ERROR_INVALID_ARGUMENT -135
#define PSA_ERROR_NOT_SUPPORTED -134
#define PSA_ERROR_BAD_STATE -137
#define PSA_ERROR_SERVICE_FAILURE -144
#define PSA_IPC_CALL 0
#define PSA_IPC_CONNECT -1
#define PSA_IPC_DISCONNECT -2
#define PSA_WAIT_ANY 0xffffffffu
#define PSA_BLOCK 0xffffffffu
size_t psa_read(psa_handle_t,uint32_t,void *,size_t);
void psa_write(psa_handle_t,uint32_t,const void *,size_t);
psa_handle_t psa_connect(uint32_t,uint32_t);
psa_status_t psa_call(psa_handle_t,int32_t,const psa_invec *,size_t,psa_outvec *,size_t);
static inline psa_signal_t psa_wait(psa_signal_t s,uint32_t t) { (void)t;return s; }
static inline psa_status_t psa_get(psa_signal_t s,psa_msg_t *m) { (void)s;(void)m;return -1; }
static inline void psa_reply(psa_handle_t h,psa_status_t s) { (void)h;(void)s; }
static inline void psa_panic(void) { __builtin_trap(); }
#endif
