#include "gui.h"
#include <ahn8_fs.h>
Ahn8FsEntry items[7],folders[8],marked;
uint8_t total,selected,depth,more,mounted,edit_mode,edit_len,confirm_delete,mark_mode;
uint16_t first;
uint16_t error,entry_count,mark_dir;
char edit_name[13],status_text[19];
/* Resident RAM is limited to 0x8010..0x9fff; keep only one sector. */
uint8_t copy_buffer[512];
void browser_status(const char *s){uint8_t i;for(i=0;i<18&&s[i];i++)status_text[i]=s[i];status_text[i]=0;}
uint16_t browser_dir(void){return depth?folders[depth-1].cluster_low:2;}
void browser_cancel(void){edit_mode=confirm_delete=0;browser_status("Cancelled");}
uint16_t browser_exec(Ahn8FsEntry *e){return ahn8_exec(e);}
