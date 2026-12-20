#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8],marked;
extern uint8_t total,selected,depth,more,mounted,mark_mode;
extern uint16_t first,error,entry_count,mark_dir;
extern uint8_t copy_buffer[512];
void browser_status(const char *s);
uint16_t browser_dir(void);
void browser_scan(void);
void browser_paste(void){
 uint16_t r,n=0,got=0,size,dir=browser_dir();
 if(!mark_mode)return;
 if(marked.size_high||marked.size_low>512){error=AHN8_FS_LIMIT;browser_status("Max copy 512 B");return;}
 if(mark_dir==dir&&mark_mode==2){browser_status("Choose other folder");return;}
 r=ahn8_fs_open(&marked);if(r){error=r;return;}
 size=marked.size_low;
 while(n<size){r=ahn8_fs_read(copy_buffer+n,size-n,&got);if(r||!got)break;n+=got;}
 ahn8_fs_close();if(r||n!=size){error=r?r:AHN8_FS_CHAIN;return;}
 r=ahn8_fs_create_at(dir,marked.name,copy_buffer,size);if(r){error=r;browser_status("Paste failed");return;}
 if(mark_mode==2){r=ahn8_fs_remove_at(mark_dir,marked.name);if(r){error=r;browser_status("Copied; source kept");return;}}
 mark_mode=0;browser_status("Operation complete");first=selected=0;browser_scan();
}
