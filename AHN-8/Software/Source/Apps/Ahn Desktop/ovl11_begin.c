#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8],marked;
extern uint8_t total,selected,depth,edit_mode,edit_len,mark_mode;
extern uint16_t first,error,mark_dir;
extern char edit_name[13];
void browser_status(const char *s);
uint16_t browser_dir(void);
void browser_scan(void);
void browser_begin(uint8_t mode){
 uint8_t i;
 if(mode!=1&&(error||selected>=total))return;
 edit_mode=mode;edit_len=0;edit_name[0]=0;
 if(mode==2){for(i=0;i<12&&items[selected].name[i];i++)edit_name[i]=items[selected].name[i];edit_len=i;edit_name[i]=0;}
 browser_status(mode==1?"New folder name:":"Rename to:");
}
