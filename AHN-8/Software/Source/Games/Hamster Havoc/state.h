#ifndef HAVOC_STATE_H
#define HAVOC_STATE_H
#include "game.h"
#include <ahn8_file.h>
#define N 48
#define LEVELS 30
extern uint8_t ratings[30],pending[48],menu,selected,savebuf[90],hamster,used,stars;
extern uint16_t best[30],score;
extern uint8_t bx[N],by[N],kind[N],alive[N],count,level,shots,state,angle,power,dirty,flight,settle,quit;
extern int16_t px,py,vx,vy;
extern uint16_t lastpad,drift;
extern uint8_t anim,preview_dirty,fall_age[N];
extern const int16_t slopes[9];
void add(uint8_t x,uint8_t y,uint8_t k);
void number(uint8_t x,uint8_t y,uint16_t v,uint8_t digits);
void read_scores(void);
void save_scores(void);
void menu_draw(void);
void hud(void);
void preview_clear(void);
uint8_t hit(int16_t x,int16_t y,uint8_t i);
void preview(void);
uint8_t hamster_art(uint8_t blink);
void animate(void);
void load(void);
uint8_t occupied(uint8_t x,uint8_t y);
void destroy(uint8_t i);
void physics(void);
void launch(void);
void settle_step(void);
void finish_step(void);
#endif
