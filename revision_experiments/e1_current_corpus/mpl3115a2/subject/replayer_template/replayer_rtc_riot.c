
#include <stdint.h>
#include <stdlib.h>
#include "replayer_rtc_riot.h"
#include "replayer_rtc.h"

void replayer_ztimer_sleep(ZTIMER_STATUS replayer_status, uint32_t sleep_time)
{
    switch (replayer_status)
    {
    case REPLAYER_ZTIMER_SEC:
        replayer_sleep_rtc(sleep_time);
        break;
    case REPLAYER_ZTIMER_MSEC:
        replayer_sleepms_rtc(sleep_time);
        break;
    case REPLAYER_ZTIMER_USEC:
        replayer_sleepus_rtc(sleep_time);
        break;
    default:
        break;
    }
}