#include "commander.h"
uint16_t validate_file(const uint8_t *e,uint32_t *tail){
 uint32_t c=entry_cluster(e),size=get32(e+28),need,n;uint16_t r;
 *tail=0;
 if(!size)return c?ERR_CHAIN:0;
 if(size>33554432UL)return ERR_LIMIT;
 need=(size+511)>>9;
 while(need){
  if(c<3 || !legal(c))return ERR_CHAIN;
  r=fat_get(c,&n);if(r)return r;--need;
  if(!need){if(n!=EOC)return ERR_CHAIN;*tail=c;return 0;}
  c=n;
 }
 return ERR_CHAIN;
}
static uint8_t same(const uint8_t *a,const uint8_t *b){
 return equal(a,b,12) && entry_cluster(a)==entry_cluster(b) && get32(a+28)==get32(b+28);
}
uint16_t rename_entry(uint32_t dir,const uint8_t *old,const uint8_t *name){
 uint32_t c,slot;uint16_t pos,sp,r;uint8_t lfn;
 if(write_locked || (old[11]&1))return ERR_PROTECT;
 if(equal(old,name,11))return 0;
 r=find_entry(dir,name,&slot,&sp,&lfn);if(r!=ERR_MISSING)return r?r:ERR_EXISTS;
 r=find_entry(dir,old,&c,&pos,&lfn);if(r)return r;if(lfn)return ERR_PROTECT;
 r=read_cluster(c);if(r)return r;
 if(!same(sector+pos,old))return ERR_VERIFY;
 bytes_copy(name,sector+pos,11);sector[pos+12]=0;
 return write_sector(data_start+c-2);
}
uint16_t delete_entry(uint32_t dir,const uint8_t *old){
 uint32_t c,child,tail,n;uint16_t pos,r,i;uint8_t lfn;
 if(write_locked || (old[11]&1))return ERR_PROTECT;
 r=find_entry(dir,old,&c,&pos,&lfn);if(r)return r;if(lfn)return ERR_PROTECT;
 child=entry_cluster(old);
 if(old[11]&16){
  if(child<3 || child==dir || !legal(child))return ERR_CHAIN;
  for(i=0;i<32;++i)if(paths[i]==child)return ERR_PROTECT;
  r=fat_get(child,&n);if(r)return r;if(n!=EOC)return ERR_NOTEMPTY;
  r=read_cluster(child);if(r)return r;
  if(sector[0]!=46 || sector[32]!=46 || sector[33]!=46 || sector[11]!=16 || sector[43]!=16 || entry_cluster(sector)!=child)return ERR_CHAIN;
  n=entry_cluster(sector+32);if(n!=dir && !(dir==2 && !n))return ERR_CHAIN;
  for(i=64;i<512;i+=32){if(!sector[i])break;if(sector[i]!=229)return ERR_NOTEMPTY;}
 }else{r=validate_file(old,&tail);if(r)return r;}
 r=invalidate_info();if(r)return r;
 r=read_cluster(c);if(r)return r;if(!same(sector+pos,old))return ERR_VERIFY;
 sector[pos]=229;r=write_sector(data_start+c-2);if(r)return r;
 return release_chain(child);
}
