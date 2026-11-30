#ifndef REPLAYER_RTC_RIOT_H
#define REPLAYER_RTC_RIOT_H
#include <stdint.h>
#include <stdlib.h>
typedef enum ZTIMER_STATUS{
    REPLAYER_ZTIMER_MSEC,
    REPLAYER_ZTIMER_USEC,
    REPLAYER_ZTIMER_SEC,
}ZTIMER_STATUS;

void replayer_ztimer_sleep(ZTIMER_STATUS replayer_status, uint32_t sleep_time);

#endif