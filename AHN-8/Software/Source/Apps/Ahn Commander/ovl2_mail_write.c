#include "commander.h"
uint16_t mailbox_write(uint8_t mode){
 uint8_t h[12];uint16_t r;
 h[0]='C';h[1]='9';h[2]=mode;h[3]=active;h[4]=depth[0];h[5]=depth[1];h[6]=sort_mode[0];h[7]=sort_mode[1];put16(h+8,cursor[0]);put16(h+10,cursor[1]);
 r=ahn8_bank_write(30,16,(uint8_t *)paths,128);if(r)return r;
 r=ahn8_bank_write(30,144,(uint8_t *)path_names,416);if(r)return r;
 r=ahn8_bank_write(30,560,selected,32);if(r)return r;
 return ahn8_bank_write(30,0,h,12);
}
