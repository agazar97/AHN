#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8],marked;
extern uint8_t total,selected,depth,edit_mode,edit_len,mark_mode;
extern uint16_t first,error,mark_dir;
extern char edit_name[13];
void browser_status(const char *s);
uint16_t browser_dir(void);
void browser_scan(void);
void browser_input(uint16_t k){
 uint8_t c;
 if(k==27){browser_cancel();return;}
 if(k==8){if(edit_len)edit_name[--edit_len]=0;return;}
 if(k==10){
  if(!edit_len){browser_cancel();return;}
  if(edit_mode==1)error=ahn8_fs_mkdir_at(browser_dir(),edit_name);
  else error=ahn8_fs_rename_at(browser_dir(),items[selected].name,edit_name);
  edit_mode=0;browser_status(error?"Operation failed":"Operation complete");if(!error){first=selected=0;browser_scan();}return;
 }
 c=(uint8_t)k;if(c>='a'&&c<='z')c=c-'a'+'A';
 if(edit_len<12&&((c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='_'||c=='-'||c=='.')){edit_name[edit_len++]=c;edit_name[edit_len]=0;}
}

