#include "commander.h"
void save_settings(void);
static uint8_t contains(char *s,char *q){
 uint8_t i,j,c;
 for(i=0;s[i];++i){for(j=0;q[j]&&s[i+j];++j){c=q[j];if(c>=97&&c<=122)c-=32;if(s[i+j]!=c)break;}if(!q[j])return 1;}return 0;
}
static void find_file(void){
 char q[13],s[13];uint16_t i;
 if(!query(q,12,"FIND SHORT NAME IN ACTIVE PANEL"))return;
 for(i=0;i<counts[active];++i){if(cache_read(active,i,entry))break;display_name(entry,s);if(contains(s,q)){cursor[active]=i;set_status("MATCH FOUND",0);return;}}
 set_status("NO MATCH IN PANEL",0);
}
static void help(void){
 screen_clear();
 ahn8_text_write(0,0,1," AHN COMMANDER HELP");
 ahn8_text_write(0,3,0,"F2 SORT     F3 VIEW     F4 EDIT");
 ahn8_text_write(0,5,0,"F5 COPY     F6 RENAME   F7 MKDIR");
 ahn8_text_write(0,7,0,"F8 DELETE   F9 MENU     F10 EXIT");
 ahn8_text_write(0,9,0,"TAB PANEL   INS TAG     CTRL+A ALL");
 ahn8_text_write(0,11,0,"CTRL+R REFRESH    CTRL+F FIND");
 ahn8_text_write(0,13,0,"CTRL+N NEW FILE   ENTER OPEN / RUN");
 ahn8_text_write(0,16,2,"VIEW: F2 HEX / F7 FIND / F3 NEXT");
 ahn8_text_write(0,18,2,"EDIT: F2 SAVE / ESC EXIT");
 ahn8_text_write(0,29,1," PRESS ANY KEY");
 key_wait();
}
static void info(void){
 char n[13];uint32_t free;uint16_t r;
 screen_clear();ahn8_text_write(0,0,1," DISK INFORMATION");
 ahn8_text_write(0,3,0,"FAT32 CAPACITY BYTES");decimal((last_cluster-1)<<9,n);ahn8_text_write(24,3,0,n);
 ahn8_text_write(0,5,0,"SCANNING FREE SPACE - ESC CANCEL");r=free_bytes(&free);
 ahn8_text_write(0,5,0,"                                        ");
 if(!r){ahn8_text_write(0,5,0,"FREE BYTES");decimal(free,n);ahn8_text_write(24,5,0,n);}
 else set_status("SCAN CANCELLED / ERROR",r);
 ahn8_text_write(0,8,0,"BANKS");decimal(ahn8_bank_count(),n);ahn8_text_write(24,8,0,n);
 ahn8_text_write(0,10,0,write_locked?"MUTATION LOCKED":"MUTATION AVAILABLE IF MEDIA WRITABLE");
 ahn8_text_write(0,29,1," PRESS ANY KEY");key_wait();
}
void tools_menu(uint16_t k){
 if(k==555){find_file();return;}
 if(k==5){help();return;}
 screen_clear();ahn8_text_write(0,0,1," AHN COMMANDER MENU");
 ahn8_text_write(2,3,0,"1  FIND FILE (CURRENT PANEL)");
 ahn8_text_write(2,5,0,"2  NEW TEXT FILE");
 ahn8_text_write(2,7,0,"3  DISK INFORMATION");
 ahn8_text_write(2,9,0,"4  SAVE SETTINGS");
 ahn8_text_write(2,11,0,"5  USER APPLICATION MENU");
 ahn8_text_write(2,13,0,"6  SELECTED ENTRY INFORMATION");
 ahn8_text_write(0,29,1," ESC CLOSE");
 k=key_wait();
 if(k==22)find_file();else if(k==30)open_tool(3);else if(k==38)info();else if(k==37)save_settings();else if(k==46)open_tool(5);else if(k==54)open_tool(4);
}
