#include "game.h"
#define VD (*(volatile uint8_t*)0xF106)
#define MAP 0xD600
#define SPR 0xF600
extern uint8_t font_rows[252];
void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
void tile(uint8_t t) { VD=t; VD=0; }
uint8_t glyph(uint8_t c) {
    if(c>='A' && c<='Z') return (uint8_t)(32+c-'A');
    if(c>='0' && c<='9') return (uint8_t)(58+c-'0');
    return 0;
}
void text_at(uint8_t x,uint8_t y,const char *s) {
    address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1)));
    while(*s) { tile(glyph((uint8_t)*s)); ++s; }
}
void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip) {
    address((uint16_t)(SPR+((uint16_t)slot<<3)));
    VD=(uint8_t)x; VD=(uint8_t)((uint16_t)x>>8);
    VD=(uint8_t)y; VD=(uint8_t)((uint16_t)y>>8);
    VD=pat; VD=flip; VD=ctrl; VD=0;
}
void clear_sprites(void) {
    uint16_t i; address(SPR);
    for(i=0;i<512;++i) VD=0;
}

void tile_at(uint8_t x,uint8_t y,uint8_t t){address(MAP+((uint16_t)y<<7)+((uint16_t)x<<1));tile(t);}

extern void extra_init(void);

