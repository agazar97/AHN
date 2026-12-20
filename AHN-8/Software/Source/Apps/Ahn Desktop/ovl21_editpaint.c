#include "gui.h"
extern uint8_t edit_mode,confirm_delete;
extern char edit_name[13],status_text[19];
void invalidate_disk_edit(void){
 int16_t x,y,w;
 if(active>=8||win[active].kind!=DISK||win[active].hidden)return;
 x=win[active].x;y=win[active].y;w=win[active].w;
 /* This is an opaque editor strip. Draw directly, not via repaint(),
    which would redraw the desktop and every window's content. */
 if(menu||modal||drag){repaint(x+10,y+136,w-20,13);return;}
 flush_damage();
 clip(x+10,y+136,w-20,13);
 fill(x+10,y+136,w-20,13,FACE);
 if(edit_mode){
  label(x+12,y+138,edit_mode==1?"New folder:":"Rename:",INK,FACE);
  label(x+96,y+138,edit_name,BLUE,FACE);
 }else if(confirm_delete){
  label(x+12,y+138,"Delete selected? Y / N",RED,FACE);
 }else{
  label(x+12,y+138,status_text,INK,FACE);
 }
}
