#include "gui.h"
#define INC (*(volatile uint8_t*)0xF107)
void span_write(uint16_t address,uint16_t count,uint16_t value);
void clip(int16_t x,int16_t y,int16_t w,int16_t h){
 cx0=x<0?0:x;cy0=y<0?0:y;cx1=x+w>320?320:x+w;cy1=y+h>240?240:y+h;
}
void fill(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c){
 int16_t r,b,j,n;uint16_t pos;uint8_t v;
 r=x+w;b=y+h;if(x<cx0)x=cx0;if(y<cy0)y=cy0;if(r>cx1)r=cx1;if(b>cy1)b=cy1;
 if(r<=x||b<=y)return;
 // Toolkit uses even X coordinates and widths; all writes are complete packed bytes.
 v=c|(c<<4);n=(r-x)>>1;if(!n)return;pos=(uint16_t)y*160+(x>>1);INC=1;
 for(j=y;j<b;j++){span_write(pos,n,v);pos+=160;}
}
