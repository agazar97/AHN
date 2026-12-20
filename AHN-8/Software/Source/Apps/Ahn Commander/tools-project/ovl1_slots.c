#include "commander.h"
// Search the complete directory, rejecting ambiguous aliases and invalid chains.
uint16_t find_entry(uint32_t dir,const uint8_t *name,uint32_t *cl,uint16_t *pos,uint8_t *lfn){
 uint32_t c=dir,n,steps=0;uint16_t i,r;uint8_t prev=0;
 *cl=0;*lfn=0;
 while(legal(c)){
  if(++steps>last_cluster)return ERR_CHAIN;
  r=read_cluster(c);if(r)return r;
  for(i=0;i<512;i+=32){
   if(!sector[i])return *cl?0:ERR_MISSING;
   if(sector[i]==229){prev=0;continue;}
   if(sector[i+11]==15){prev=1;continue;}
   if(equal(sector+i,name,11)){
    if(*cl)return ERR_CHAIN;
    *cl=c;*pos=i;*lfn=prev;
   }
   prev=0;
  }
  r=fat_get(c,&n);if(r)return r;if(n==EOC)return *cl?0:ERR_MISSING;c=n;
 }
 return ERR_CHAIN;
}
uint16_t make_slot(uint32_t dir,uint32_t *cl,uint16_t *pos){
 uint32_t c=dir,n,steps=0,fresh;uint16_t i,r;uint8_t prev=0;
 *cl=0;
 while(legal(c)){
  if(++steps>last_cluster)return ERR_CHAIN;
  r=read_cluster(c);if(r)return r;
  for(i=0;i<512;i+=32){
   if(!sector[i]){
    if(*cl)return 0;
    // Keep an end marker. Last slot is safe if a successor is zero/EOC.
    if(i<480 && !prev && !sector[i+32]){*cl=c;*pos=i;return 0;}
    if(i==480 && !prev){
     r=fat_get(c,&n);if(r)return r;
     if(n==EOC){*cl=c;*pos=i;return 0;}
     r=read_cluster(n);if(r)return r;
     if(!sector[0]){*cl=c;*pos=i;return 0;}
    }
    return ERR_CHAIN;
   }
   if(sector[i]==229){if(!prev && !*cl){*cl=c;*pos=i;}prev=0;}
   else prev=sector[i+11]==15;
  }
  r=fat_get(c,&n);if(r)return r;
  if(n==EOC){
   if(*cl)return 0;
   r=allocate(&fresh);if(r)return r;
   bytes_zero(sector,512);r=write_sector(data_start+fresh-2);if(r)return r;
   r=fat_set(c,EOC,fresh);if(r)return r;
   *cl=fresh;*pos=0;return 0;
  }
  c=n;
 }
 return ERR_CHAIN;
}
uint16_t publish(uint32_t cl,uint16_t pos,const uint8_t *e){
 uint16_t r;
 r=read_cluster(cl);if(r)return r;
 if(sector[pos] && sector[pos]!=229)return ERR_EXISTS;
 bytes_copy(e,sector+pos,32);return write_sector(data_start+cl-2);
}
