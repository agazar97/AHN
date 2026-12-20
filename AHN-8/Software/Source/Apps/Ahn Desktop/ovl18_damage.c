#include "gui.h"
void invalidate_control(uint8_t f){
 int16_t y,h;if(active>=8||win[active].kind!=DEMO)return;
 y=18;h=19;if(f==1){y=40;h=15;}if(f==2||f==3){y=58;h=16;}
 if(f==4){y=77;h=17;}if(f==5){y=97;h=17;}if(f>=6){y=118;h=19;}
 repaint(win[active].x+8,win[active].y+y,win[active].w-16,h);
 if(f==0)repaint(win[active].x+8,win[active].y+143,win[active].w-16,12);
}
void invalidate_disk_selection(uint8_t before,uint8_t after){
 int16_t x,y,w;
 if(active>=8||win[active].kind!=DISK)return;
 x=win[active].x;y=win[active].y;w=win[active].w;
 if(before<7)repaint(x+10,y+38+(int16_t)before*14,w-20,13);
 if(after<7&&after!=before)repaint(x+10,y+38+(int16_t)after*14,w-20,13);
 repaint(x+10,y+29,w-20,9);
}
