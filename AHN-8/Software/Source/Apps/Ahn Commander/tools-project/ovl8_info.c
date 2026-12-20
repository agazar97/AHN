#include "commander.h"
void file_info(void){
 char s[13];uint16_t date,time;uint8_t a=selected[11];
 screen_clear();ahn8_text_write(0,0,1," FILE INFORMATION");
 display_name(selected,s);ahn8_text_write(0,3,0,s);
 ahn8_text_write(0,5,0,(a&16)?"DIRECTORY":"FILE");
 decimal(get32(selected+28),s);ahn8_text_write(0,7,0,"BYTES");ahn8_text_write(20,7,0,s);
 decimal(entry_cluster(selected),s);ahn8_text_write(0,9,0,"FIRST CLUSTER");ahn8_text_write(20,9,0,s);
 ahn8_text_write(0,11,0,(a&1)?"READ ONLY":"WRITABLE ATTRIBUTE");
 if(a&2)ahn8_text_write(0,12,0,"HIDDEN");if(a&4)ahn8_text_write(0,13,0,"SYSTEM");if(a&32)ahn8_text_write(0,14,0,"ARCHIVE");
 date=get16(selected+24);time=get16(selected+22);
 if(date){ahn8_text_write(0,16,0,"MODIFIED Y / M / D");
  decimal(1980+(date>>9),s);ahn8_text_write(20,16,0,s);decimal((date>>5)&15,s);ahn8_text_write(26,16,0,s);decimal(date&31,s);ahn8_text_write(30,16,0,s);
  ahn8_text_write(0,18,0,"HOUR / MIN / SEC");decimal(time>>11,s);ahn8_text_write(20,18,0,s);decimal((time>>5)&63,s);ahn8_text_write(26,18,0,s);decimal((time&31)*2,s);ahn8_text_write(30,18,0,s);}
 ahn8_text_write(0,29,1," PRESS ANY KEY");key_wait();
}
