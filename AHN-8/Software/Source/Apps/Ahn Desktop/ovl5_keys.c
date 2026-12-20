#include "gui.h"
extern uint8_t selected;
extern uint16_t first;
void key_event(uint16_t k){
 uint8_t n,old;uint16_t old_first;
 if(active<8&&win[active].kind==DISK&&edit_mode){uint8_t was=edit_mode;browser_input(k);if(was&&edit_mode)invalidate_disk_edit();else invalidate_window(active);return;}
 if(active<8&&win[active].kind==DISK&&confirm_delete){if(k=='y'||k=='Y')browser_delete();else browser_cancel();invalidate_window(active);return;}
 if(modal){if(k==10||k==27){modal=0;dirty_modal();}else if(k==AHN8_KEY_LEFT)move_pointer(px-4,py);else if(k==AHN8_KEY_RIGHT)move_pointer(px+4,py);else if(k==AHN8_KEY_UP)move_pointer(px,py-4);else if(k==AHN8_KEY_DOWN)move_pointer(px,py+4);return;}
 if(k==27){if(drag||menu||editing){if(drag){drag=0;dirty_outline(dx,dy,dw,dh);}if(menu)set_menu(0);if(editing){editing=0;invalidate_control(0);}}else quit=1;return;}
 if(drag){if(k==10){click();return;}if(k==AHN8_KEY_LEFT)adjust(-4,0);if(k==AHN8_KEY_RIGHT)adjust(4,0);if(k==AHN8_KEY_UP)adjust(0,-4);if(k==AHN8_KEY_DOWN)adjust(0,4);return;}
 if(k==AHN8_KEY_F1){set_menu(menu==1?0:1);return;}
 if(k==AHN8_KEY_F2){set_menu(menu==2?0:2);return;}
 if(k==AHN8_KEY_F3){set_menu(menu==3?0:3);return;}
 if(menu&&k>='1'&&k<='5'){py=22+(k-'1')*14;px=menu==1?10:menu==2?52:108;move_pointer(px,py);menu_click();return;}
 if(active<8&&win[active].kind==DISK&&!menu){
  if(k=='n'||k=='N'){browser_begin(1);invalidate_disk_edit();return;}
  if(k==AHN8_KEY_F2){browser_begin(2);invalidate_disk_edit();return;}
  if(k=='d'||k=='D'){browser_delete();invalidate_window(active);return;}
  if(k=='c'||k=='C'){browser_mark(1);invalidate_disk_edit();return;}
  if(k=='x'||k=='X'){browser_mark(2);invalidate_disk_edit();return;}
  if(k=='p'||k=='P'){browser_paste();invalidate_window(active);return;}
  if(k==AHN8_KEY_UP){old=selected;old_first=first;browser_move(-1);if(old_first!=first)invalidate_window(active);else if(old!=selected)invalidate_disk_selection(old,selected);return;}
  if(k==AHN8_KEY_DOWN){old=selected;old_first=first;browser_move(1);if(old_first!=first)invalidate_window(active);else if(old!=selected)invalidate_disk_selection(old,selected);return;}
  if(k==10||k==AHN8_KEY_RIGHT){browser_activate();invalidate_window(active);return;}
  if(k==8||k==AHN8_KEY_LEFT){browser_up();invalidate_window(active);return;}
  if(k=='r'||k=='R'){browser_refresh();invalidate_window(active);return;}
 }
 if(active<8&&win[active].kind==DEMO&&!menu){
  if(editing){for(n=0;name[n];n++);if(k==8&&n)name[n-1]=0;else if(k>=32&&k<127&&n<15){name[n]=(uint8_t)k;name[n+1]=0;}else if(k==10)editing=0;else if(k==9){editing=0;focus=1;}invalidate_control(0);if(focus==1)invalidate_control(1);return;}
  if(k==9){old=focus;focus++;if(focus>8)focus=0;invalidate_control(old);invalidate_control(focus);return;}
  if(k==' '){action(focus);return;}
  if(k=='['||k==']'){if(focus==4){if(k=='['&&volume)volume--;if(k==']'&&volume<15)volume++;}if(focus==5){if(k=='['&&scroll)scroll--;if(k==']'&&scroll<15)scroll++;}invalidate_control(focus);return;}
 }
 if(k==AHN8_KEY_LEFT)move_pointer(px-4,py);if(k==AHN8_KEY_RIGHT)move_pointer(px+4,py);
 if(k==AHN8_KEY_UP)move_pointer(px,py-4);if(k==AHN8_KEY_DOWN)move_pointer(px,py+4);
 if(k==10)click();
}
