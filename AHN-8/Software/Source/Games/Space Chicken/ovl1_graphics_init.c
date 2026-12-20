#include "game.h"
#define VLO (*(volatile uint8_t*)0xF104)
#define VHI (*(volatile uint8_t*)0xF105)
#define VDATA (*(volatile uint8_t*)0xF106)
#define VINC (*(volatile uint8_t*)0xF107)
extern const uint8_t star_data[561];
const uint8_t *get_tile_bytes(void);
extern const uint8_t tile_map[76];
const uint8_t *get_power_tiles(void);
extern const uint16_t palette[16];
extern const uint8_t chicken_source[8];
extern const uint8_t chicken_colors[4];
static void clear_bg(void){
 uint16_t i;VLO=0;VHI=0;VINC=1;
 for(i=0;i<38400;i++)VDATA=0;
}
static void stars(void){
 uint16_t i,pos;
 for(i=0;i<561;i+=3){pos=(uint16_t)star_data[i]|((uint16_t)star_data[i+1]<<8);VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VDATA=star_data[i+2];}
}
static void upload_chicken_colors(void){
 uint8_t kind,i,j,b,hi,lo,color;
 uint8_t buf[32];
 const uint8_t *tile_bytes=get_tile_bytes();
 
 
 for(kind=0;kind<4;kind++){
  color=chicken_colors[kind];
  for(i=0;i<8;i++){
   for(j=0;j<32;j++){
    b=tile_bytes[(uint16_t)chicken_source[i]*32+j];hi=b>>4;lo=b&15;
    if(hi==1||hi==2)hi=color;
    if(lo==1||lo==2)lo=color;
    buf[j]=(hi<<4)|lo;
   }
   ahn8_vram_write(0x9F00+(uint16_t)kind*256+(uint16_t)i*32,buf,32);
  }
 }
}
void graphics_upload(void){
 uint8_t i,j;uint8_t buf[32];const uint8_t *tile_bytes=get_tile_bytes();const uint8_t *power_tiles=get_power_tiles();ahn8_video_mode(0);
 
 
 
 
 
 
 
 
 
 for(i=0;i<16;i++)ahn8_palette_set(i,palette[i]);
 clear_bg();stars();
 for(i=0;i<sizeof(tile_map);i+=2){for(j=0;j<32;j++)buf[j]=tile_bytes[(uint16_t)tile_map[i+1]*32+j];ahn8_vram_write(0x9600+(uint16_t)tile_map[i]*32,buf,32);}
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
  
 
 
 
 
 
 
 
 
 
 
 
 
 for(i=0;i<24;i++){for(j=0;j<32;j++)buf[j]=power_tiles[(uint16_t)i*32+j];ahn8_vram_write(0x9C00+(uint16_t)i*32,buf,32);}
 upload_chicken_colors();
 for(i=0;i<64;i++)ahn8_sprite_set(i,0,0,0,0);
 ahn8_video_mode(7);
}
