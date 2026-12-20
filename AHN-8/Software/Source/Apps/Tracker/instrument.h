#ifndef INSTRUMENT_H
#define INSTRUMENT_H
#include <stdint.h>
extern uint8_t instrument_mode,parameter,instruments[128];
void instrument_init(void);
void instrument_apply(uint8_t c);
void instrument_key(uint8_t k,uint8_t ext);
void instrument_draw(void);
#endif
