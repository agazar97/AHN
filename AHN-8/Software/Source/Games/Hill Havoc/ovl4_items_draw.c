#include "game.h"
extern uint8_t taken[40];
void items_draw(void){uint8_t i,slot;int px,sx,py;slot=24;for(i=0;i<40;i++){if(taken[i])continue;px=96+i*90;sx=px-camera;if(sx<0||sx>312)continue;py=ground(px)-24;sprite(slot,sx-4,py-4, i%4==3?198:199,1,2);slot++;if(slot==35)break;}while(slot<35){sprite(slot,0,0,0,0,0);slot++;}}
