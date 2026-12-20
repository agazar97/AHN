#include "gui.h"
#include <ahn8_fs.h>
extern uint8_t mounted,depth,selected,edit_mode,confirm_delete,mark_mode,total;
extern uint16_t first,error,entry_count;
void browser_status(const char *s);
void browser_open(void){mounted=0;depth=0;first=selected=0;edit_mode=confirm_delete=mark_mode=0;browser_status("Arrows Enter Back R");error=ahn8_fs_mount();if(!error){mounted=1;browser_scan();}}
void browser_refresh(void){if(!mounted){browser_open();return;}browser_scan();}
void browser_up(void){if(depth){depth--;first=selected=0;browser_scan();}}
void browser_move(int8_t delta){
 if(delta<0){if(selected)selected--;else if(first){first--;browser_scan();}}
 if(delta>0){if(selected+1<total)selected++;else if(first+total<entry_count){first++;browser_scan();}}
}
