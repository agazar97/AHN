#include "gui.h"
void frame(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c){
 fill(x,y,w,1,c);fill(x,y+h-1,w,1,c);fill(x,y,2,h,c);fill(x+w-2,y,2,h,c);
}
void bevel(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t down){
 uint8_t a,b;a=down?SHADE:LIGHT;b=down?LIGHT:SHADE;
 fill(x,y,w,h,FACE);fill(x,y,w,1,a);fill(x,y,2,h,a);fill(x+w-2,y,2,h,b);fill(x,y+h-1,w,1,b);
}
void slider(int16_t x,int16_t y,int16_t w,uint8_t val,uint8_t selected){
 fill(x,y+5,w,3,SHADE);fill(x,y+8,w,1,LIGHT);bevel(x+((uint16_t)val<<2),y,10,13,0);if(selected)frame(x,y,w,13,BLUE);
}
