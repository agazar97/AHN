#include "gui.h"
extern const uint8_t desktop_cursor[32];
void set_theme(void){
 ahn8_palette_set(0,0x111);ahn8_palette_set(1,0xFFF);ahn8_palette_set(2,dark?0x445:0xBBC);
 ahn8_palette_set(3,dark?0x223:0x667);ahn8_palette_set(4,dark?0x778:0xEEF);
 ahn8_palette_set(5,dark?0x123:0x077);ahn8_palette_set(6,dark?0x9CF:0x036);
 ahn8_palette_set(7,0x124);ahn8_palette_set(8,0xFC5);ahn8_palette_set(9,0x3B8);
 ahn8_palette_set(10,dark?0xFFF:0x112);ahn8_palette_set(11,0xC44);
}
void init_video(void){
 uint8_t i;ahn8_video_mode(0);set_theme();
 (*(volatile uint8_t*)0xF10C)=0;
 for(i=0;i<64;i++)ahn8_sprite_set(i,0,0,0,0);
 ahn8_vram_write(0x9600,desktop_cursor,32);ahn8_sprite_set(0,px,py,0x8000,1);
}
