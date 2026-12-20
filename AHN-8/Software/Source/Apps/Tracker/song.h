#ifndef SONG_H
#define SONG_H
#include <stdint.h>
#define PATTERNS 8
#define PATTERN_MASK 7
#define PATTERN_BYTES 4096
#define ORDERS 64
#define patterns ((volatile uint8_t *)0xE000)
extern uint8_t order[64],order_count,order_pos,edit_pattern,play_pattern,song_mode,song_view;
void song_init(void);
void song_key(uint8_t k,uint8_t ext);
void song_draw(void);
void song_select(uint8_t n);
#endif
