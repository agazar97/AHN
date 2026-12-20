#include "game.h"
#define VLO (*(volatile uint8_t*)0xF104)
#define VHI (*(volatile uint8_t*)0xF105)
#define VDATA (*(volatile uint8_t*)0xF106)
#define VINC (*(volatile uint8_t*)0xF107)
extern const char title_chars[10];
extern const uint8_t title_rows[63];
static void title_word(uint16_t x,uint16_t y,const char *t,uint8_t color){
 uint8_t g,r,c,k,j,b;uint16_t pos;
 while(*t){g=0;while(title_chars[g]&&title_chars[g]!=*t)g++;
 if(title_chars[g]){for(r=0;r<7;r++){b=title_rows[g*7+r];for(k=0;k<4;k++){pos=(y+r*4+k)*160+x/2;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for(c=0;c<5;c++){j=(b&(16>>c))?color:0;VDATA=j*17;VDATA=j*17;}}}}
 x+=24;t++;}
}
void graphics_title_words(void){title_word(100,48,"SPACE",4);title_word(76,84,"CHICKEN",3);}
