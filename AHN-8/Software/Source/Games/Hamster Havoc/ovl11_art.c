#include "game.h"
#define VD (*(volatile uint8_t*)0xF106)
extern uint8_t font_rows[252],art[384];
extern const uint8_t extra_art[192],debris_art[192],material_art[64],hamster_patterns[128];
void address(uint16_t a);
void clear_sprites(void);
void art_init(void){uint16_t i;uint8_t t,y,k,b,p;uint16_t pal[16]={0,0x8CE,0x583,0x643,0x753,0xA74,0x567,0xABC,0xA63,0xFD9,0xFBA,0xFFF,0x657,0xAAB,0x9C5,0xFFF};ahn8_video_mode(0);(*(volatile uint8_t*)0xF107)=1;(*(volatile uint8_t*)0xF108)=0;(*(volatile uint8_t*)0xF109)=0;for(i=0;i<16;i++)ahn8_palette_set(i,pal[i]);address(0x9600);for(i=0;i<384;i++)VD=art[i];address(0x9780);for(i=0;i<192;i++)VD=extra_art[i];address(0x9840);for(i=0;i<192;i++)VD=debris_art[i];address(0x9900);for(i=0;i<64;i++)VD=material_art[i];address(0x9940);for(i=0;i<128;i++)VD=hamster_patterns[i];address(0x9A00);i=0;for(t=0;t<36;t++){for(y=0;y<8;y++){b=0;if(y<7)b=font_rows[i++]<<2;for(k=0;k<4;k++){p=0;if(b&128)p=0xF0;if(b&64)p|=15;VD=p;b<<=2;}}}clear_sprites();}
