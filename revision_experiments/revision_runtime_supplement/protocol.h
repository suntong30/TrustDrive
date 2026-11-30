#ifndef REV_SUPPLEMENT_H
#define REV_SUPPLEMENT_H
#include <stdint.h>
#define REV_SID 0xfffff077u
struct rev_request { uint32_t kind,op,value,fault,delay,initial,pd,dc,busy,cookie,length,pointer; };
struct rev_reply { int32_t status; uint32_t value,code,power,polls,errors,cookie,active,attempts,accepted,trace_count,guard; };
void rev_run(const struct rev_request *,struct rev_reply *);
#endif
