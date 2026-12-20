#ifndef TRACKER_H
#define TRACKER_H
#include <stdint.h>
#include "song.h"
#define pattern (patterns+((uint16_t)edit_pattern<<9))
extern uint8_t row,channel,octave,bpm,playing,playrow;
void tracker_init(void);
void tracker_key(uint8_t k,uint8_t ext);
void ui_draw(void);
void ui_update(void);
void sequencer_tick(void);
void sequencer_toggle(void);
#endif
