#include "commander.h"
uint16_t index_file(uint32_t cl,uint16_t need){
 uint16_t i,r;uint32_t next;
 for(i=0;i<need;++i){
  if(cl<3||!legal(cl))return ERR_CHAIN;
  r=ahn8_bank_write(24,i<<2,(uint8_t *)&cl,4);if(r)return r;
  r=fat_get(cl,&next);if(r)return r;
  if(i==need-1 && next!=EOC)return ERR_CHAIN;
  cl=next;
 }
 return 0;
}
uint16_t indexed_read(uint32_t offset,uint8_t *p,uint16_t n){
 uint32_t cl;uint16_t r,pos,take;
 while(n){
  pos=(uint16_t)offset&511;take=512-pos;if(take>n)take=n;
  r=ahn8_bank_read(24,(uint16_t)(offset>>9)<<2,(uint8_t *)&cl,4);if(r)return r;
  r=read_sector(data_start+cl-2,transfer);if(r)return r;
  bytes_copy(transfer+pos,p,take);p+=take;offset+=take;n-=take;
 }
 return 0;
}
