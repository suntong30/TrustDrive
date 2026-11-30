#include "psa/service.h"
#include "psa_manifest/tfm_revsupp_partition.h"
#include "protocol.h"
static psa_status_t call(const psa_msg_t *m) {
 if(m->in_size[0]!=sizeof(struct rev_request) || m->out_size[0]!=sizeof(struct rev_reply))return PSA_ERROR_INVALID_ARGUMENT;
 for(unsigned i=1;i<PSA_MAX_IOVEC;++i)if(m->in_size[i] || m->out_size[i])return PSA_ERROR_INVALID_ARGUMENT;
 struct rev_request q;struct rev_reply r;
 if(psa_read(m->handle,0,&q,sizeof(q))!=sizeof(q))return PSA_ERROR_INVALID_ARGUMENT;
 rev_run(&q,&r);psa_write(m->handle,0,&r,sizeof(r));return PSA_SUCCESS;
}
psa_status_t tfm_revsupp_init(void) {
 for(;;) { psa_wait(PSA_WAIT_ANY,PSA_BLOCK);psa_msg_t m;
 if(psa_get(TFM_REV_SUPP_SIGNAL,&m)!=PSA_SUCCESS)psa_panic();
 psa_status_t s;
 switch(m.type) {case PSA_IPC_CONNECT:case PSA_IPC_DISCONNECT:s=PSA_SUCCESS;break;
 case PSA_IPC_CALL:s=call(&m);break;default:s=PSA_ERROR_NOT_SUPPORTED;}
 psa_reply(m.handle,s); }
}
