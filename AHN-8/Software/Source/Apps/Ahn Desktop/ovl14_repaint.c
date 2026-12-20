#include "gui.h"
void draw_window(uint8_t id);
void paint_region(int16_t x,int16_t y,int16_t w,int16_t h){
 uint8_t i,id,start;clip(x,y,w,h);if(cx0>=cx1||cy0>=cy1)return;
 // A fully covering opaque window makes all lower layers unnecessary.
 start=0;for(i=count;i>0;i--){id=order[i-1];
  if(!win[id].hidden&&win[id].kind&&win[id].x<=cx0&&win[id].y<=cy0&&win[id].x+win[id].w>=cx1&&win[id].y+win[id].h>=cy1){start=i;break;}
 }
 if(!start)paint_desktop();else start--;
 for(i=start;i<count;i++)draw_window(order[i]);
 if(menu||modal)paint_popup();if(drag)frame(dx,dy,dw,dh,WHITE);
}
void redraw(void){repaint(0,0,320,240);}

void set_menu(uint8_t m){
 uint8_t prev;prev=menu;menu=m;
 if(prev==1)repaint(2,16,116,76);if(prev==2)repaint(46,16,116,86);if(prev==3)repaint(102,16,132,34);
 if(m==1)repaint(2,16,116,76);if(m==2)repaint(46,16,116,86);if(m==3)repaint(102,16,132,34);
}

void dirty_window(uint8_t id){
 if(id<8&&win[id].kind)repaint(win[id].x,win[id].y,win[id].w+4,win[id].h+4);
}
void dirty_taskbar(void){repaint(0,224,320,16);}
void dirty_transition(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t id){
 repaint(x,y,w+4,h+4);
 if(id<8&&win[id].kind)dirty_window(id);
 dirty_taskbar();
}


void dirty_modal(void){repaint(50,76,220,92);}
void dirty_outline(int16_t x,int16_t y,int16_t w,int16_t h){
 repaint(x,y,w,1);repaint(x,y+h-1,w,1);repaint(x,y,2,h);repaint(x+w-2,y,2,h);
}
