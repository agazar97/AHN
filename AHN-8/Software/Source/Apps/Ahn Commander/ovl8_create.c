#include "commander.h"
uint16_t dir_create(uint32_t dir,const uint8_t *name){
 uint32_t c,slot;uint16_t pos,r,i;uint8_t lfn,e[32];
 r=find_entry(dir,name,&slot,&pos,&lfn);if(r!=ERR_MISSING)return r?r:ERR_EXISTS;
 r=invalidate_info();if(r)return r;
 r=make_slot(dir,&slot,&pos);if(r)return r;
 r=allocate(&c);if(r)return r;
 bytes_zero(sector,512);
 for(i=0;i<11;++i){sector[i]=32;sector[32+i]=32;}
 sector[0]=46;sector[32]=46;sector[33]=46;sector[11]=16;sector[43]=16;
 set_cluster(sector,c);set_cluster(sector+32,dir==2?0:dir);
 put16(sector+16,0x5D93);put16(sector+24,0x5D93);put16(sector+48,0x5D93);put16(sector+56,0x5D93);
 r=write_sector(data_start+c-2);if(r)return r;
 bytes_zero(e,32);bytes_copy(name,e,11);e[11]=16;set_cluster(e,c);put16(e+16,0x5D93);put16(e+24,0x5D93);
 return publish(slot,pos,e);
}
