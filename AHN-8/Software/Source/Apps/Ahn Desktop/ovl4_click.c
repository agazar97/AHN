#include "gui.h"
void menu_click(void){
 uint8_t m,r;m=menu;menu=0;
 if(py<20){redraw();return;}r=(py-20)/14;
 if(m==1&&px<118){if(r==0)open_window(DEMO);else if(r==1)open_window(DISK);else if(r==2)open_window(ABOUT);else if(r==3)quit=1;else redraw();return;}
 if(m==2&&px>=46&&px<162&&active<8){if(r==0)begin_drag(1);else if(r==1)begin_drag(2);else if(r==2)minimize_window(active);else if(r==3)maximize_window(active);else if(r==4)close_window(active);else redraw();return;}
 if(m==3&&px>=102&&px<234){if(r==0)open_window(ABOUT);else {modal=2;redraw();}return;}redraw();
}
void click(void){
 int16_t i,x,y,w;uint8_t id;
 if(drag){win[active].x=dx;win[active].y=dy;win[active].w=dw;win[active].h=dh;drag=0;redraw();return;}
 if(modal){if(px>=130&&px<186&&py>=140&&py<155){modal=0;redraw();}return;}
 if(py<16){if(px<46)set_menu(menu==1?0:1);else if(px<102)set_menu(menu==2?0:2);else if(px<144)set_menu(menu==3?0:3);else set_menu(0);return;}
 if(menu){menu_click();return;}
 if(py>=224){if(px>=62){i=(px-62)/64;if(i<count){id=order[i];raise_window(id);redraw();}}return;}
 for(i=count-1;i>=0;i--){
  id=order[i];if(win[id].hidden)continue;x=px-win[id].x;y=py-win[id].y;w=win[id].w;
  if(x<0||y<0||x>=w||y>=win[id].h)continue;
  if(active!=id){raise_window(id);redraw();}
  if(y<16){if(x>=w-14)close_window(id);else if(x>=w-28)maximize_window(id);else if(x>=w-42)minimize_window(id);else begin_drag(1);return;}
  if(x>=w-10&&y>=win[id].h-8){begin_drag(2);return;}
  if(win[id].kind==WELCOME&&y>=84&&y<99&&x<90){open_window(ABOUT);return;}
  if(win[id].kind!=DEMO)return;
  editing=0;
  if(y>=20&&y<35){focus=0;action(0);return;}
  if(y>=42&&y<55){focus=1;action(1);return;}
  if(y>=60&&y<73){focus=x<130?2:3;action(focus);return;}
  if(y>=79&&y<93&&x>=64&&x<154){focus=4;volume=(x-64)>>2;if(volume>15)volume=15;invalidate_window(id);return;}
  if(y>=99&&y<113&&x>=64&&x<154){focus=5;scroll=(x-64)>>2;if(scroll>15)scroll=15;invalidate_window(id);return;}
  if(y>=120&&y<135){focus=x<78?6:(x<144?7:8);action(focus);return;}
  invalidate_window(id);return;
 }
 if(px<94){if(py>=140&&py<164)open_window(DISK);else if(py>=166&&py<190)open_window(DEMO);else if(py>=192&&py<216)open_window(ABOUT);}
}
