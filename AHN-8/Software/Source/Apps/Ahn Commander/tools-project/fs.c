#include "commander.h"
uint8_t sector[512],transfer[512],write_locked;
uint32_t last_cluster,data_start,fat_start,fat_size,alloc_hint;
static uint32_t info_lba,backup_info,cache_at;
static uint8_t fat_a[512],fat_b[512],cache_valid;
uint16_t get16(const uint8_t *p) {return p[0]|((uint16_t)p[1]<<8);}
uint32_t get32(const uint8_t *p) {return (uint32_t)get16(p)|((uint32_t)get16(p+2)<<16);}
void put16(uint8_t *p,uint16_t n){p[0]=(uint8_t)n;p[1]=(uint8_t)(n>>8);}
void put32(uint8_t *p,uint32_t n){put16(p,(uint16_t)n);put16(p+2,(uint16_t)(n>>16));}
void ahn8_fs_copy(const uint8_t *src,uint8_t *dst,uint16_t n);
void bytes_copy(const uint8_t *src,uint8_t *dst,uint16_t n){ahn8_fs_copy(src,dst,n);}
void bytes_zero(uint8_t *p,uint16_t n){uint16_t i;for(i=0;i<n;++i)p[i]=0;}
uint8_t equal(const uint8_t *a,const uint8_t *b,uint16_t n){uint16_t i;for(i=0;i<n;++i)if(a[i]!=b[i])return 0;return 1;}
uint8_t legal(uint32_t c){return c>=2 && c<=last_cluster;}
uint16_t read_sector(uint32_t lba,uint8_t *p){return ahn8_sd_read((uint16_t)lba,(uint16_t)(lba>>16),p);}
uint16_t disk_mount(void){
 uint16_t r,reserved;uint32_t part,total,cap,ps,overhead;
 write_locked=0;alloc_hint=3;cache_valid=0;
 r=ahn8_sd_init();if(r)return r;
 cap=(uint32_t)ahn8_sd_capacity(0)|((uint32_t)ahn8_sd_capacity(1)<<16);
 r=read_sector(0,sector);if(r)return r;
 if(get16(sector+510)!=0xAA55 || (sector[450]!=11 && sector[450]!=12))return ERR_FORMAT;
 part=get32(sector+454);ps=get32(sector+458);
 if(part<64 || part>=cap || ps>cap-part)return ERR_FORMAT;
 r=read_sector(part,sector);if(r)return r;
 if(get16(sector+510)!=0xAA55 || get16(sector+11)!=512 || sector[13]!=1 || sector[16]!=2 || get16(sector+17) || get16(sector+19) || get16(sector+22) || get16(sector+42) || (get16(sector+40)&128) || get32(sector+44)!=2)return ERR_FORMAT;
 reserved=get16(sector+14);fat_size=get32(sector+36);total=get32(sector+32);
 if(reserved<8 || !fat_size || fat_size>32768 || total>ps)return ERR_FORMAT;
 overhead=(uint32_t)reserved+fat_size+fat_size;
 if(total<=overhead || total-overhead<65525 || total-overhead>65536)return ERR_FORMAT;
 last_cluster=total-overhead+1;
 if(fat_size*128UL<=last_cluster)return ERR_FORMAT;
 if(get16(sector+48)!=1 || get16(sector+50)!=6)return ERR_FORMAT;
 fat_start=part+reserved;data_start=part+overhead;info_lba=part+1;backup_info=part+7;
 return 0;
}
uint16_t read_cluster(uint32_t c){if(!legal(c))return ERR_CHAIN;return read_sector(data_start+c-2,sector);}
// Verified sector writes. Lock all further mutation on uncertain I/O.
uint16_t write_sector(uint32_t lba){
 uint16_t r;uint8_t check[512];
 if(write_locked)return ERR_PROTECT;
 r=ahn8_sd_write((uint16_t)lba,(uint16_t)(lba>>16),sector);
 if(!r)r=read_sector(lba,check);
 if(!r && !equal(sector,check,512))r=ERR_VERIFY;
 if(r)write_locked=1;
 return r;
}
static uint16_t fat_raw(uint32_t c,uint32_t *next){
 uint32_t lba,a,b;uint16_t pos,r;
 if(!legal(c))return ERR_CHAIN;
 lba=fat_start+(c>>7);pos=((uint16_t)c&127)<<2;
 if(!cache_valid||cache_at!=lba){
  cache_valid=0;r=read_sector(lba,fat_a);if(r)return r;
  r=read_sector(lba+fat_size,fat_b);if(r)return r;
  cache_at=lba;cache_valid=1;
 }
 a=get32(fat_a+pos)&EOC;b=get32(fat_b+pos)&EOC;
 if(a!=b){write_locked=1;return ERR_CHAIN;}
 *next=a;return 0;
}
uint16_t fat_get(uint32_t c,uint32_t *next){
 uint16_t r;uint32_t a;
 r=fat_raw(c,&a);if(r)return r;
 if(a>=0x0FFFFFF8UL)a=EOC;
 if(a && a!=EOC && (!legal(a)||a==c))return ERR_CHAIN;
 *next=a;return 0;
}
uint16_t fat_set(uint32_t c,uint32_t expected,uint32_t value){
 uint32_t n,lba,a;uint16_t pos,r,i;
 if(write_locked)return ERR_PROTECT;
 r=fat_get(c,&n);if(r)return r;
 if(n!=expected)return ERR_CHAIN;
 cache_valid=0;lba=fat_start+(c>>7);pos=((uint16_t)c&127)<<2;
 for(i=0;i<2;++i){
  r=read_sector(lba,sector);if(r){write_locked=1;return r;}
  a=get32(sector+pos)&0xF0000000UL;put32(sector+pos,a|value);
  r=write_sector(lba);if(r)return r;lba+=fat_size;
 }
 return 0;
}
// Confirm enough free clusters before allocating a copy. Scan mirrored FAT,
 // stopping as soon as the requested capacity is established.
uint16_t check_space(uint32_t need){
 uint32_t i=alloc_hint,start=alloc_hint,n;uint16_t r;
 if(!need)return 0;
 do{
  r=fat_raw(i,&n);if(r)return r;
  if(!n){--need;if(!need)return 0;}
  ++i;if(i>last_cluster)i=3;
 }while(i!=start);
 return ERR_SPACE;
}
uint16_t allocate(uint32_t *c){
 uint32_t n,i,start;uint16_t r;
 start=alloc_hint;i=start;
 do{
  r=fat_raw(i,&n);if(r)return r;
  if(!n){r=fat_set(i,0,EOC);if(r)return r;*c=i;alloc_hint=i+1;if(alloc_hint>last_cluster)alloc_hint=3;return 0;}
  ++i;if(i>last_cluster)i=3;
 }while(i!=start);
 return ERR_SPACE;
}
uint16_t release_chain(uint32_t c){
 uint32_t n,steps=0;uint16_t r;
 while(c && c!=EOC){
  if(++steps>last_cluster)return ERR_CHAIN;
  r=fat_get(c,&n);if(r)return r;if(!n)return ERR_CHAIN;
  r=fat_set(c,n,0);if(r)return r;if(c<alloc_hint)alloc_hint=c;c=n;
 }
 return 0;
}
static uint16_t info(uint32_t lba,uint8_t update){
 uint16_t r; r=read_sector(lba,sector);if(r)return r;
 if(get32(sector)!=0x41615252UL||get32(sector+484)!=0x61417272UL||get32(sector+508)!=0xAA550000UL)return ERR_FORMAT;
 if(!update)return 0;
 put32(sector+488,0xFFFFFFFFUL);put32(sector+492,0xFFFFFFFFUL);
 return write_sector(lba);
}
uint16_t invalidate_info(void){
 uint16_t r;
 if(write_locked)return ERR_PROTECT;
 r=info(info_lba,0);if(r)return r;r=info(backup_info,0);if(r)return r;
 r=info(info_lba,1);if(r)return r;return info(backup_info,1);
}
uint16_t cache_read(uint8_t p,uint16_t i,uint8_t *e) {
 return ahn8_bank_read(16+p*2+(i>>7),(i&127)<<5,e,32);
}
uint16_t cache_write(uint8_t p,uint16_t i,const uint8_t *e) {
 return ahn8_bank_write(16+p*2+(i>>7),(i&127)<<5,e,32);
}
uint32_t entry_cluster(const uint8_t *e){return (uint32_t)get16(e+26)|((uint32_t)get16(e+20)<<16);}
void set_cluster(uint8_t *e,uint32_t c){put16(e+26,(uint16_t)c);put16(e+20,(uint16_t)(c>>16));}
uint16_t free_bytes(uint32_t *out){
 uint32_t c,n,free=0;uint16_t r;
 for(c=3;c<=last_cluster;++c){r=fat_raw(c,&n);if(r)return r;if(!n)++free;if(!(c&127)&&key_poll()==118)return ERR_CANCEL;}
 *out=free<<9;return 0;
}
