/* New revision adapter. Test model state is explicitly supplied by the
 * trusted debugger into secure RAM, outside the REE request. Helper replies cannot change that state. This is
 * advisory-yield delegation only; it never authenticates REE data or time. */
#include "protocol.h"
#include <string.h>
extern void fixture_reset(unsigned,unsigned,unsigned,unsigned,unsigned,unsigned,unsigned);
extern int fixture_original(unsigned,uint16_t);
extern unsigned fixture_code(void),fixture_power(void),fixture_output(void),fixture_errors(void),fixture_polls(void),fixture_trace_count(void);
extern void dac_reset(uint16_t);
extern int dac_call(unsigned,uint16_t,uint16_t *);
volatile uint32_t rev_fixture_ready; /* Secure test state: initialized by trusted debugger, never by a REE request. */
static uint32_t sequence,active,token,ready,attempts;
void rev_run(const struct rev_request *q,struct rev_reply *r)
{
 memset(r,0,sizeof(*r));r->guard=0xc0decafe;
 if (q->kind<=1 || q->kind==4) {
  if (q->initial>4095 || q->pd>3 || q->value>65535 || q->fault>3 || q->dc>15 || q->busy>1 ||
      (q->kind==4 ? (q->op<1 || q->op>4) : (q->op<2 || q->op>5))) { r->status=-22;return; }
  fixture_reset(q->initial,q->pd,q->dc,q->busy,q->fault?1:0,q->fault,q->delay);
  dac_reset(q->initial<<4);uint16_t value=0;
  if(q->kind==0) { r->status=fixture_original(q->op,q->value);r->value=fixture_output(); }
  else if(q->kind==1) { r->status=dac_call(q->op,q->value,&value);r->value=value; }
  else { for(unsigned i=0;i<q->op;++i) { r->status=dac_call(i+2,q->value,&value);++r->attempts;if(r->status)break; } r->value=value; }
  r->code=fixture_code();r->power=fixture_power();r->polls=fixture_polls();r->errors=fixture_errors();r->trace_count=fixture_trace_count();return;
 }
 if(q->kind==2) {
  /* Control-only fixture input. No peripheral completion from helper payload. */
  if(q->value || q->op || q->fault || q->delay || q->initial || q->pd || q->dc || q->busy || q->cookie || q->length || q->pointer) {r->status=-22;return;}
  if(active) {r->status=-16;r->cookie=token;r->active=active;return;}
  if(sequence==0xffffffffu) {r->status=-75;return;}
  token=++sequence;active=1;ready=rev_fixture_ready;attempts=0;
  r->status=-11;r->cookie=token;r->active=1;return;
 }
 if(q->kind==3) {
  r->cookie=token;
  if(!active) {r->status=-74;return;}
  if(q->cookie!=token || q->op!=1 || q->length || q->pointer || q->value>3 ||
     (q->fault!=0 && q->fault!=(uint32_t)-5) || q->delay || q->initial || q->pd || q->dc || q->busy) {
   active=0;r->status=-22;return;
  }
  r->accepted=1;++attempts;r->attempts=attempts;
  if(q->fault) {active=0;r->status=-5;}
  else if(ready) {active=0;r->status=0;r->value=0xabc0;}
  else if(attempts>=4) {active=0;r->status=-110;}
  else r->status=-11;
  r->active=active;return;
 }
 r->status=-22;
}
