#include "state.h"
void preview(void){int16_t x,y,dx,dy,sx,sy;uint8_t n,i,slot;preview_clear();x=32*16;y=184*16;dx=24+power*7;dy=-(slopes[angle]*(power+3));slot=10;for(n=0;n<100&&slot<34;n++){x+=dx;y+=dy;dy+=3;sx=x>>4;sy=y>>4;if(sx<0||sx>311||sy>199)break;for(i=0;i<count;i++)if(hit(sx,sy,i))break;if(i<count)break;if(sy>=32&&n%4==0){sprite(slot,sx,sy,13,1,0);slot++;}}}
