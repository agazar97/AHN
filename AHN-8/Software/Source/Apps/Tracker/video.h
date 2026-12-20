#ifndef VIDEO_H
#define VIDEO_H
#include <stdint.h>
void video_init(void);
void text_at(uint8_t x,uint8_t y,const char *s);
void put(uint8_t x,uint8_t y,uint8_t t);
void frame_wait(void);
void panel(uint8_t x,uint8_t y,uint8_t w,uint8_t h);
void clear_screen(void);
void digits(uint8_t x,uint8_t y,uint8_t n);
#endif
