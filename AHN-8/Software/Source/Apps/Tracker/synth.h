#ifndef SYNTH_H
#define SYNTH_H
#include <stdint.h>
void synth_init(void);
void theme_note(uint8_t v,uint8_t n);
void kill_voice(uint8_t v);
void silence(void);
#endif
