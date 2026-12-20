#include "video.h"
#define VCTRL (*(volatile uint8_t *)0xF100)
#define VSTAT (*(volatile uint8_t *)0xF101)
#define VD (*(volatile uint8_t *)0xF106)
#define MAP 0xD600
uint8_t font_rows[252]={
    14,17,17,31,17,17,17,30,17,17,30,17,17,30,14,17,
    16,16,16,17,14,30,17,17,17,17,17,30,31,16,16,30,
    16,16,31,31,16,16,30,16,16,16,14,17,16,23,17,17,
    15,17,17,17,31,17,17,17,14,4,4,4,4,4,14,7,
    2,2,2,18,18,12,17,18,20,24,20,18,17,16,16,16,
    16,16,16,31,17,27,21,21,17,17,17,17,25,21,19,17,
    17,17,14,17,17,17,17,17,14,30,17,17,30,16,16,16,
    14,17,17,17,21,18,13,30,17,17,30,20,18,17,15,16,
    16,14,1,1,30,31,4,4,4,4,4,4,17,17,17,17,
    17,17,14,17,17,17,17,17,10,4,17,17,17,21,21,27,
    17,17,17,10,4,10,17,17,17,17,10,4,4,4,4,31,
    1,2,4,8,16,31,14,17,19,21,25,17,14,4,12,4,
    4,4,4,14,14,17,1,2,4,8,31,30,1,1,14,1,
    1,30,2,6,10,18,31,2,2,31,16,16,30,1,1,30,
    14,16,16,30,17,17,14,31,1,2,4,8,8,8,14,17,
    17,14,17,17,14,14,17,17,15,1,1,14
};
void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
void tile(uint8_t t) { VD=t; VD=0; }
uint8_t glyph(uint8_t c) { if(c>='A' && c<='Z') return (uint8_t)(32+c-'A'); if(c>='0' && c<='9') return (uint8_t)(58+c-'0'); return 0; }
void text_at(uint8_t x,uint8_t y,const char *s) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); while(*s) { tile(glyph((uint8_t)*s)); ++s; } }
uint8_t colors[32]={0,0,18,1,255,5,255,14,207,8,95,2,63,15,159,4,240,15,255,15,68,4,119,7,170,10,204,12,238,14,255,15};
void put(uint8_t x,uint8_t y,uint8_t t) { address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1))); tile(t); }
void blank(void) { uint16_t i; VCTRL=0; address(MAP); for(i=0;i<1920;++i) tile(0); }
void art(void) { uint8_t t,x,y,k,bits,a,b; uint16_t i; address(0x9600); for(t=0;t<10;++t) for(y=0;y<8;++y) for(x=0;x<4;++x) { a=0; b=0; if(t) { a=t; b=t; if(y==0) { a=15; b=15; } else if(y==7) { a=1; b=1; } else { if(x==0) a=15; if(x==3) b=1; } } VD=(uint8_t)((a<<4)|b); } address(0x9A00); i=0; for(t=0;t<36;++t) for(y=0;y<8;++y) { bits=0; if(y<7) bits=font_rows[i++]; bits=(uint8_t)(bits<<2); for(k=0;k<4;++k) { a=0; if(bits&128) a=240; if(bits&64) a|=15; VD=a; bits=(uint8_t)(bits<<2); } } }
void frame_wait(void) { while(VSTAT&1) {} while(!(VSTAT&1)) {} }
void video_init(void) { uint16_t i; VCTRL=0; (*(volatile uint8_t *)0xF107)=1; (*(volatile uint8_t *)0xF108)=0; (*(volatile uint8_t *)0xF109)=0; address(0xF600); for(i=0;i<512;++i) VD=0; art(); (*(volatile uint8_t *)0xF110)=0; (*(volatile uint8_t *)0xF111)=0; for(i=0;i<32;++i) (*(volatile uint8_t *)0xF112)=colors[i]; blank(); VCTRL=5; }

void panel(uint8_t x,uint8_t y,uint8_t w,uint8_t h) { uint8_t i,j; for(i=0;i<h;++i) for(j=0;j<w;++j) if(i==0 || i==h-1 || j==0 || j==w-1) put(x+j,y+i,1); }
void clear_screen(void) { blank(); VCTRL=5; }
