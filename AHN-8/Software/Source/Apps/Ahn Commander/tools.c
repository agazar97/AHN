#include "commander.h"
const char cfgname[]="AHNCMD  CFG";
void open_tool(uint8_t mode){
 uint16_t r;
 if(mode!=3&&mode!=5){if(!counts[active]||cache_read(active,cursor[active],selected)||((selected[11]&16)&&mode!=4))return;}
 r=mailbox_write(mode);if(!r)r=launch_named((const uint8_t *)"AHNTOOLSA8X");
 mailbox_clear();set_status("TOOLS LOAD FAILED - INSTALL AHNTOOLS",r);
}
void launch_app(uint8_t *e){
 uint16_t r;
 if(!confirm("RUN APPLICATION? RETURNS TO SHELL",e))return;
 r=launch_file(e);set_status("APPLICATION LOAD FAILED",r);
}
