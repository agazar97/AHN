#include "commander.h"
uint16_t ahn8_stage_crc(const uint8_t *src,volatile uint8_t *dst,uint16_t n,uint16_t crc);
static uint16_t record(uint16_t off,uint16_t size,uint8_t bank,uint16_t expected,uint8_t check){
 uint16_t done=0,n,r,crc=65535;
 while(done<size){
  n=size-done;if(n>512)n=512;
  r=indexed_read((uint32_t)off+done,sector,n);if(r)return r;
  r=ahn8_bank_select(check?60:bank+(done>>12));if(r)return r;
  crc=ahn8_stage_crc(sector,(volatile uint8_t *)(0xE000+(done&4095)),n,crc);done+=n;
 }
 return crc==expected?0:ERR_VERIFY;
}
// Resident-only: validate every record before overwriting any active code overlay.
uint16_t launch_file(const uint8_t *e){
 uint32_t size=get32(e+28),tail;uint16_t r,len,crc,off,expected,old;uint8_t count,i,pass;
 if(size<17||size>61472UL||(e[11]&16))return ERR_FORMAT;
 r=validate_file(e,&tail);if(r)return r;
 r=index_file(entry_cluster(e),(uint16_t)((size+511)>>9));if(r)return r;
 r=indexed_read(0,sector,16);if(r)return r;
 if(!equal(sector,(const uint8_t *)"A8X",3)||sector[5]!=1||get16(sector+10)!=0x1000||get16(sector+14))return ERR_FORMAT;
 count=sector[7];len=get16(sector+8);crc=get16(sector+12);
 if(sector[3]==49&&sector[4]==1&&sector[6]<=1&&!count){}
 else if(sector[3]==50&&sector[4]==2&&sector[6]==3&&count>=1&&count<=8&&ahn8_bios_version()>=0x103){}
 else return ERR_FORMAT;
 if(!len||len>28672||size!=(uint32_t)len+16UL+(uint32_t)count*4098UL)return ERR_FORMAT;
 old=ahn8_bank_current();
 for(pass=0;pass<2;++pass){
  r=record(16,len,0,crc,!pass);off=len+16;
  for(i=0;!r&&i<count;++i){
   r=indexed_read(off,sector,2);if(r)break;expected=get16(sector);
   r=record(off+2,4096,112+i,expected,!pass);off+=4098;
  }
  if(r){ahn8_bank_select(old);if(pass)ahn8_reboot();return r;}
 }
 ahn8_bank_select(old);
 r=ahn8_launch_staged(len,crc);
 ahn8_reboot();return r;
}
uint16_t launch_named(const uint8_t *name){
 uint32_t cl;uint16_t pos,r;uint8_t lfn,e[32];
 r=find_entry(2,name,&cl,&pos,&lfn);if(r)return r;
 r=read_cluster(cl);if(r)return r;
 bytes_copy(sector+pos,e,32);return launch_file(e);
}
