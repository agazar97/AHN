#include "commander.h"
uint8_t mailbox_read(void){
 uint8_t h[12];uint16_t r;
 r=ahn8_bank_read(30,0,h,12);
 if(r||h[0]!='C'||h[1]!='9'||h[3]>1||(h[4]|h[5])>15||(h[6]|h[7])>3)return 0;
 r=ahn8_bank_read(30,16,(uint8_t *)paths,128);if(r)return 0;
 r=ahn8_bank_read(30,144,(uint8_t *)path_names,416);if(r)return 0;
 r=ahn8_bank_read(30,560,selected,32);if(r)return 0;
 if(paths[0]!=2||paths[16]!=2)return 0;
 active=h[3];depth[0]=h[4];depth[1]=h[5];sort_mode[0]=h[6];sort_mode[1]=h[7];cursor[0]=get16(h+8);cursor[1]=get16(h+10);mailbox_mode=h[2];return 1;
}
