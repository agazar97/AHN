#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8];
extern uint8_t selected,total,depth;
extern uint16_t error,first;
uint16_t browser_exec(Ahn8FsEntry *e);
void browser_activate(void){
 Ahn8FsEntry *e;uint8_t i;uint16_t r;
 if(error||selected>=total)return;
 e=&items[selected];
 if(e->attributes&AHN8_FS_DIRECTORY){
  if(depth==8){error=AHN8_FS_LIMIT;return;}
  if(e->cluster_high||e->cluster_low<2){error=AHN8_FS_FORMAT;return;}
  folders[depth++]=*e;first=selected=0;browser_scan();return;
 }
 for(i=0;e->name[i];i++);
 if(i<4||e->name[i-4]!='.'||e->name[i-3]!='A'||e->name[i-2]!='8'||e->name[i-1]!='X'){
  error=AHN8_FS_EXEC;return;
 }
 r=browser_exec(e);error=r;
}
void browser_select_row(uint8_t row){if(row<total){selected=row;browser_activate();}}
