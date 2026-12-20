#include "gui.h"
void begin_drag(uint8_t mode){
 if(active>=8||win[active].max)return;
 dx=win[active].x;dy=win[active].y;dw=win[active].w;dh=win[active].h;drag=mode;menu=0;redraw();
}
void adjust(int16_t x,int16_t y){
 int16_t ox,oy,ow,oh,mw,mh;ox=dx;oy=dy;ow=dw;oh=dh;
 if(drag==1){dx+=x;dy+=y;if(dx<0)dx=0;if(dy<16)dy=16;if(dx+dw>316)dx=316-dw;if(dy+dh>220)dy=220-dh;}
 else {mw=win[active].kind==DEMO?214:win[active].kind==WELCOME?192:216;mh=win[active].kind==DEMO?166:112;dw+=x;dh+=y;if(dw<mw)dw=mw;if(dh<mh)dh=mh;if(dx+dw>316)dw=316-dx;if(dy+dh>220)dh=220-dy;}
 if(ox==dx&&oy==dy&&ow==dw&&oh==dh)return;
 repaint(ox,oy,ow,1);repaint(ox,oy+oh-1,ow,1);repaint(ox,oy,2,oh);repaint(ox+ow-2,oy,2,oh);
 clip(0,0,320,240);frame(dx,dy,dw,dh,WHITE);
}
void action(uint8_t f){
 if(f==0){editing=!editing;invalidate_control(f);return;}
 if(f==1)sound=!sound;
 if(f==2){dark=0;set_theme();}
 if(f==3){dark=1;set_theme();}
 if(f==4){volume=(volume+1)&15;}
 if(f==5){scroll=(scroll+1)&15;}
 if(f==6){modal=1;beep();redraw();return;}
 if(f==7){beep();modal=3;redraw();return;}
 if(f==8){close_window(active);return;}
 invalidate_control(f);
}
