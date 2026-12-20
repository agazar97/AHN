#include "game.h"
extern uint8_t taken[40];
extern int rotation,previous_tilt;
extern uint8_t air;
void items_step(void){int n,px,py,dx,dy,d;uint8_t i; n=x>>3;for(i=0;i<40;i++){if(taken[i])continue;px=96+i*90;dx=n-px;if(dx<-20||dx>20)continue;py=ground(px)-24;dy=(y>>3)-py;if(dy<-20||dy>20)continue;taken[i]=1;if(i%4==3){fuel+=300;if(fuel>capacity)fuel=capacity;}else coins++;}if(!rear&&!front){if(air<250)air++;d=tilt-previous_tilt;if(d>64)d-=128;if(d<-64)d+=128;rotation+=d;}else{if(air>=12){stunt+=air/6;if(rotation>=112||rotation<=-112){stunt+=25;coins+=5;}}air=0;rotation=0;}previous_tilt=tilt;if(!fuel&&vx==0&&vy>=-3&&vy<=3)dead=3;}
