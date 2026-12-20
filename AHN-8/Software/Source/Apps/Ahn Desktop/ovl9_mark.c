#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8],marked;
extern uint8_t total,selected,depth,edit_mode,edit_len,mark_mode;
extern uint16_t first,error,mark_dir;
extern char edit_name[13];
void browser_status(const char *s);
uint16_t browser_dir(void);
void browser_scan(void);
void browser_mark(uint8_t mode){if(error||selected>=total)return;if(items[selected].attributes&AHN8_FS_DIRECTORY){browser_status("Files only");return;}marked=items[selected];mark_dir=browser_dir();mark_mode=mode;browser_status(mode==1?"Copy: navigate, P":"Move: navigate, P");}
