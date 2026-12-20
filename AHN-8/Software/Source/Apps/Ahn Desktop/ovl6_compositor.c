#include "gui.h"
static const char *title_for(uint8_t k){
 if(k==WELCOME)return "Welcome";if(k==DEMO)return "GUI demonstration";if(k==DISK)return "Disk";return "About";
}
void draw_window(uint8_t id){
 int16_t x,y,w,h;uint8_t c;
 x=win[id].x;y=win[id].y;w=win[id].w;h=win[id].h;
 if(win[id].hidden||!win[id].kind||x+w+4<=cx0||x>=cx1||y+h+4<=cy0||y>=cy1)return;
 if(cx0>=x+4&&cx1<=x+w-4&&cy0>=y+16&&cy1<=y+h-4){
  fill(cx0,cy0,cx1-cx0,cy1-cy0,FACE);paint_content(win[id].kind,x,y,w,h);return;
 }
 fill(x+4,y+4,w,h,BLACK);bevel(x,y,w,h,0);
 c=id==active?BLUE:SHADE;fill(x+4,y+3,w-8,13,c);label(x+8,y+6,title_for(win[id].kind),WHITE,c);
 bevel(x+w-42,y+4,12,11,0);label(x+w-40,y+6,"-",INK,FACE);
 bevel(x+w-28,y+4,12,11,0);label(x+w-26,y+6,"+",INK,FACE);
 bevel(x+w-14,y+4,10,11,0);label(x+w-12,y+6,"x",INK,FACE);
 paint_content(win[id].kind,x,y,w,h);fill(x+w-8,y+h-4,4,2,SHADE);
}
