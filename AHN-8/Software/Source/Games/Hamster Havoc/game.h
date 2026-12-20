#ifndef GAME_H
#define GAME_H
#include <stdint.h>
#include <ahn8.h>
#include <ahn8_console.h>
void art_init(void);
void scene(void);
void tile_at(uint8_t x,uint8_t y,uint8_t t);
void text_at(uint8_t x,uint8_t y,const char *s);
void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip);
void clouds(uint8_t tick,uint16_t drift);
void audio_init(void);
void audio_shutdown(void);
void sound(uint8_t v,uint8_t note);
void debris_reset(void);
void burst(int x,int y,uint8_t k);
void debris_tick(void);
#endif
