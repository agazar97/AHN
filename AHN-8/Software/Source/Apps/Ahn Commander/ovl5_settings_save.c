#include "commander.h"
extern const char cfgname[12];
void save_settings(void){
 uint8_t e[32],data[6],lfn,overwrite=0;uint16_t pos,r;uint32_t cl;
 r=find_entry(2,(const uint8_t *)cfgname,&cl,&pos,&lfn);
 if(!r){
  if(lfn||read_cluster(cl)||get32(sector+pos+28)!=6){set_status("SETTINGS FILE COLLISION",ERR_PROTECT);return;}
  cl=entry_cluster(sector+pos);if(cl<3||read_cluster(cl)||sector[0]!='C'||sector[1]!='9'){set_status("SETTINGS FILE COLLISION",ERR_PROTECT);return;}overwrite=1;
 }else if(r!=ERR_MISSING){set_status("SETTINGS ERROR",r);return;}
 bytes_zero(e,32);bytes_copy((const uint8_t *)cfgname,e,11);e[11]=32;put16(e+24,0x5D93);put32(e+28,6);
 data[0]='C';data[1]='9';data[2]=active;data[3]=sort_mode[0];data[4]=sort_mode[1];data[5]=active^sort_mode[0]^sort_mode[1]^0xA5;
 r=ahn8_bank_write(25,0,data,6);if(!r)r=store_file(2,e,0,0,overwrite);
 refresh(0);refresh(1);set_status(r?"SETTINGS ERROR":"SETTINGS SAVED",r);
}
