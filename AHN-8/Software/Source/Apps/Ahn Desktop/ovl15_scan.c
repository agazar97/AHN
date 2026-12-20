#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8],marked;
extern uint8_t total,selected,depth,more,mounted,mark_mode;
extern uint16_t first,error,entry_count,mark_dir;
extern uint8_t copy_buffer[512];
void browser_status(const char *s);
uint16_t browser_dir(void);
void browser_scan(void);
void browser_scan(void){
 uint16_t r,pos=0;Ahn8FsEntry e;
 total=0;more=0;entry_count=0;
 if(!mounted){error=AHN8_FS_STATE;return;}
 r=depth?ahn8_fs_enter(&folders[depth-1]):ahn8_fs_root();
 if(r){error=r;return;}
 while(1){
  r=ahn8_fs_next(&e);
  if(r==AHN8_FS_END){error=0;break;}
  if(r){error=r;break;}
  if(pos>=first&&pos<first+7)items[total++]=e;
  if(pos==65535){error=AHN8_FS_LIMIT;break;}pos++;
 }
 entry_count=pos;more=pos>first+7;
 ahn8_fs_close();
 if(selected>=total)selected=total?total-1:0;
}
