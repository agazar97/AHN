#ifndef STATE_H
#define STATE_H
#include "game.h"
extern int16_t px,py,vx,vy;
extern uint16_t camera,coins,score;
extern uint8_t level,grounded,face,tick,done,lives;
extern uint8_t collected[16],broken[16],enemy_alive[8];
extern int16_t ex[8],ey[8];
extern uint8_t powered,invuln,checkpoint;
extern int16_t oldpy;
extern int8_t edir[8];
extern const uint8_t platforms[6][8],heights[6][8];
#endif
