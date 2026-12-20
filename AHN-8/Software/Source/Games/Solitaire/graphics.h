#ifndef GRAPHICS_H
#define GRAPHICS_H
#include <ahn8.h>
void gfx_init(void);
void gfx_begin(void);
void gfx_text(uint8_t x,uint8_t y,uint8_t p,const char *s);
void gfx_present(void);
void gfx_clear_region(uint8_t x,uint8_t y,uint8_t w,uint8_t h);
void gfx_present_region(uint8_t x,uint8_t y,uint8_t w,uint8_t h);
void gfx_card(uint8_t x,uint8_t y,uint8_t c,uint8_t mark,uint8_t full);
void gfx_suit(uint8_t x,uint8_t y,uint8_t suit);
#endif
