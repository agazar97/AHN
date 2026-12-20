#ifndef GAME_H
#define GAME_H
#include <stdint.h>
#include <ahn8.h>
#include <ahn8_console.h>
void art_init(void);
void address(uint16_t a);
void landscape_tile(uint16_t x,uint8_t y);
void tile_at(uint8_t x,uint8_t y,uint8_t t);
void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip);
void clear_sprites(void);
void text_at(uint8_t x,uint8_t y,const char *s);
void audio_init(void);
void audio_shutdown(void);
void sound(uint8_t v,uint8_t note);
void draw_column(uint16_t x);
uint8_t ground_row(uint16_t x);
uint8_t terrain(uint16_t x,uint8_t y);
uint8_t coin_tile(uint16_t x,uint8_t y);
void level_init(void);
void enemies_tick(void);
void render(void);
void title_screen(void);
#endif
