#include "game.h"
#define VD (*(volatile uint8_t*)0xF106)
extern uint8_t font_rows[252];
extern void base_art_upload(void);
extern void address(uint16_t a);
extern void extra_init(void);
void art_init(void){uint16_t i;uint8_t t,y,k,b,p;uint16_t pal[16]={0,0x9CD,0xBDE,0xD43,0x6A3,0x496,0x875,0xA86,0xC98,0x789,0x89A,0x347,0xEEF,0xAAB,0x9C5,0xFFF};ahn8_video_mode(0);(*(volatile uint8_t*)0xF107)=1;for(i=0;i<16;i++)ahn8_palette_set(i,pal[i]);ahn8_palette_set(17,0x223);ahn8_palette_set(18,0x522);ahn8_palette_set(19,0xB43);ahn8_palette_set(20,0xF75);ahn8_palette_set(21,0xFC3);ahn8_palette_set(22,0x667);ahn8_palette_set(23,0x889);ahn8_palette_set(25,0xACE);ahn8_palette_set(26,0x689);ahn8_palette_set(28,0xFFF);base_art_upload();address(0x9A00);i=0;for(t=0;t<36;t++){for(y=0;y<8;y++){b=0;if(y<7)b=font_rows[i++]<<2;for(k=0;k<4;k++){p=0;if(b&128)p=0xF0;if(b&64)p|=15;VD=p;b<<=2;}}}extra_init();clear_sprites();}
