#include "gui.h"
void click(void){
 int16_t i,x,y,w;uint8_t id,prevfocus;
 if(drag){{int16_t ox=win[active].x,oy=win[active].y,ow=win[active].w,oh=win[active].h;win[active].x=dx;win[active].y=dy;win[active].w=dw;win[active].h=dh;drag=0;dirty_transition(ox,oy,ow,oh,active);}return;}
 if(modal){if(px>=130&&px<186&&py>=140&&py<155){modal=0;dirty_modal();}return;}
 if(py<16){if(px<46)set_menu(menu==1?0:1);else if(px<102)set_menu(menu==2?0:2);else if(px<144)set_menu(menu==3?0:3);else set_menu(0);return;}
 if(menu){menu_click();return;}
 if(py>=224){if(px>=62){i=(px-62)/64;if(i<count){id=order[i];raise_window(id);dirty_window(id);dirty_taskbar();}}return;}
 for(i=count-1;i>=0;i--){
  id=order[i];if(win[id].hidden)continue;x=px-win[id].x;y=py-win[id].y;w=win[id].w;
  if(x<0||y<0||x>=w||y>=win[id].h)continue;
  if(active!=id){uint8_t prev=active;raise_window(id);dirty_window(prev);dirty_window(id);dirty_taskbar();}
  if(y<16){if(x>=w-14)close_window(id);else if(x>=w-28)maximize_window(id);else if(x>=w-42)minimize_window(id);else begin_drag(1);return;}
  if(x>=w-10&&y>=win[id].h-8){begin_drag(2);return;}
  if(win[id].kind==WELCOME&&y>=84&&y<99&&x<90){open_window(ABOUT);return;}
  if(win[id].kind==DISK){
   if(y>=38&&y<136){browser_select_row((y-38)/14);invalidate_window(id);}
   else if(y>=140){if(x<44)browser_up();else browser_refresh();invalidate_window(id);}return;
  }
  if(win[id].kind!=DEMO)return;
  prevfocus=focus;editing=0;
  if(y>=20&&y<35){focus=0;action(0);return;}
  if(y>=42&&y<55){focus=1;action(1);return;}
  if(y>=60&&y<73){focus=x<130?2:3;action(focus);return;}
  if(y>=79&&y<93&&x>=64&&x<154){focus=4;volume=(x-64)>>2;if(volume>15)volume=15;invalidate_control(prevfocus);invalidate_control(4);return;}
  if(y>=99&&y<113&&x>=64&&x<154){focus=5;scroll=(x-64)>>2;if(scroll>15)scroll=15;invalidate_control(prevfocus);invalidate_control(5);return;}
  if(y>=120&&y<135){focus=x<78?6:(x<144?7:8);action(focus);return;}
  invalidate_window(id);return;
 }
 if(px<94){if(py>=140&&py<164)open_window(DISK);else if(py>=166&&py<190)open_window(DEMO);else if(py>=192&&py<216)open_window(ABOUT);}
}
