#ifndef PROJECT_H
#define PROJECT_H
#include <stdint.h>
#define AHM_SIZE 4336
#define AHM_OK 0
#define AHM_INVALID 1
#define AHM_CHECKSUM 2
#define AHM_BUSY 3
/* Stable song required throughout export. No disk I/O. */
uint16_t ahm_prepare(void);
uint8_t ahm_byte(uint16_t offset);
/* Feed all bytes in order, first with apply=0, then replay identical bytes
   with apply=1 only after validation. Caller must ensure immutable input. */
void ahm_begin(uint8_t apply);
void ahm_feed(uint8_t value);
uint16_t ahm_end(void);
#endif
