#pragma once
#include <ahn8.h>
/* 320x240 packed 4bpp bitmap. Endpoints must be in bounds; zero = success.
   Coordinates outside the framebuffer return AHN8_INVALID without writing. */
uint16_t ahn8_gfx_pixel(uint16_t x,uint16_t y,uint8_t color);
uint16_t ahn8_gfx_line(uint16_t x0,uint16_t y0,uint16_t x1,uint16_t y1,uint8_t color);
uint16_t ahn8_gfx_rect(uint16_t x,uint16_t y,uint16_t w,uint16_t h,uint8_t color);
uint16_t ahn8_gfx_fill_rect(uint16_t x,uint16_t y,uint16_t w,uint16_t h,uint8_t color);
uint16_t ahn8_gfx_circle(uint16_t x,uint16_t y,uint16_t radius,uint8_t color);
/* Source: one 4-bit palette index per byte, row-major. */
uint16_t ahn8_gfx_blit(uint16_t x,uint16_t y,uint16_t w,uint16_t h,const uint8_t *pixels);
void ahn8_gfx_load_font(void);
uint16_t ahn8_gfx_text(uint16_t x,uint16_t y,const char *text,uint8_t color);
