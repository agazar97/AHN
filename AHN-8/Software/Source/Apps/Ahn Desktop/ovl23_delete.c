#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7];
extern uint8_t selected,total;
extern uint16_t error,first;
void browser_status(const char *s);
uint16_t browser_dir(void);
void browser_delete(void){
 if(error||selected>=total)return;
 if(!confirm_delete){confirm_delete=1;browser_status("Delete? Y / N");return;}
 if(items[selected].attributes&AHN8_FS_DIRECTORY)error=ahn8_fs_rmdir_at(browser_dir(),items[selected].name);
 else error=ahn8_fs_remove_at(browser_dir(),items[selected].name);
 confirm_delete=0;browser_status(error?"Delete failed":"Deleted");if(!error){first=selected=0;browser_scan();}
}
