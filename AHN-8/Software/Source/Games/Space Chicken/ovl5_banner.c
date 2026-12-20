#include "game.h"
#define VLO (*(volatile uint8_t*)0xF104)
#define VHI (*(volatile uint8_t*)0xF105)
#define VDATA (*(volatile uint8_t*)0xF106)
#define VINC (*(volatile uint8_t*)0xF107)
extern const uint8_t star_data[561];
void bitmap_text(uint16_t x,uint16_t y,const char *t);
void decimal(char *out,uint16_t value,uint8_t count);
void banner_render(uint8_t show){
 uint16_t pos,i;uint8_t r,j;char b[9];

 if(show){b[0]='L';b[1]='E';b[2]='V';b[3]='E';b[4]='L';b[5]=' ';decimal(b+6,level,2);b[8]=0;bitmap_text(136,104,b);}
 else {for(r=104;r<112;r++){pos=(uint16_t)r*160+68;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for(j=0;j<24;j++)VDATA=0;}
 for(i=0;i<561;i+=3){pos=(uint16_t)star_data[i]|((uint16_t)star_data[i+1]<<8);if(pos>=16640&&pos<17920&&pos%160>=68&&pos%160<92){VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VDATA=star_data[i+2];}}}
}
