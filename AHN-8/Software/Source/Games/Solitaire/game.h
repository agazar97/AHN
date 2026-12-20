#ifndef GAME_H
#define GAME_H
#include <ahn8.h>
extern uint8_t cards[364], count[7], hidden[7], stock[52], waste[52], ns,nw, foundation[4];
extern uint16_t moves,score;
// Bits 0-12 identify piles changed since the last presentation.
extern uint16_t game_dirty;
uint8_t undo(void);
void deal(uint16_t seed);
void draw_stock(void);
uint8_t transfer(uint8_t src,uint8_t row,uint8_t dst);
uint8_t won(void);
uint8_t auto_foundation(uint8_t src, uint8_t row);
uint8_t auto_safe(void);
#endif
