/* Native direct-call PSA-shaped memory shim; no security boundary. */
#include "psa/service.h"
#include <string.h>
static const uint8_t *input_base;
static size_t input_left;
static psa_outvec *out_vec;
size_t psa_read(psa_handle_t h,uint32_t i,void *p,size_t n) {
 (void)h;if (i || n>input_left) return 0;
 memcpy(p,input_base,n);input_base+=n;input_left-=n;return n;
}
void psa_write(psa_handle_t h,uint32_t i,const void *p,size_t n) {
 (void)h;if (i || n>out_vec[0].len) __builtin_trap();
 memcpy(out_vec[0].base,p,n);out_vec[0].len=n;
}
#include "../app/partition/partition.c"
psa_handle_t psa_connect(uint32_t s,uint32_t v) { (void)s;(void)v;return 1; }
psa_status_t psa_call(psa_handle_t h,int32_t t,const psa_invec *in,size_t ni,psa_outvec *out,size_t no) {
 if (ni!=1 || no!=1) return -135;
 psa_msg_t m={0};m.handle=h;m.type=t;m.in_size[0]=in[0].len;m.out_size[0]=out[0].len;
 input_base=in[0].base;input_left=in[0].len;out_vec=out;return run(&m);
}

void assert(int condition) { if (!condition) __builtin_trap(); }
