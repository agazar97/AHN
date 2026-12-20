#include "commander.h"
uint16_t dir_read(uint8_t p,uint32_t dir){
 uint32_t cl=dir,n,steps=0;uint16_t r,i;
 counts[p]=0;marked[p]=0;marked_bytes[p]=0;limited[p]=0;
 while(legal(cl)){
  if(++steps>last_cluster)return ERR_CHAIN;
  r=read_cluster(cl);if(r)return r;
  for(i=0;i<512;i+=32){
   if(!sector[i])return sort_panel(p);
   if(sector[i]==229 || (sector[i+11]&8) || sector[i]==46)continue;
   if(counts[p]==MAX_ENTRIES){limited[p]=1;return sort_panel(p);}
   // Byte 12 in cache is reserved for selection; disk entry is never written back from cache.
   sector[i+12]=0;
   r=cache_write(p,counts[p],sector+i);if(r)return r;++counts[p];
  }
  r=fat_get(cl,&n);if(r)return r;if(n==EOC)return sort_panel(p);cl=n;
 }
 return ERR_CHAIN;
}
static uint8_t after(const uint8_t *a,const uint8_t *b,uint8_t mode){
 uint8_t i;uint32_t x,y;
 if((a[11]&16)!=(b[11]&16))return !(a[11]&16);
 if(mode==1){for(i=8;i<11;++i){if(a[i]!=b[i])return a[i]>b[i];}}
 if(mode==2){x=get32(a+28);y=get32(b+28);if(x!=y)return x>y;}
 if(mode==3){x=get32(a+22);y=get32(b+22);if(x!=y){if(get16(a+24)!=get16(b+24))return get16(a+24)>get16(b+24);return get16(a+22)>get16(b+22);}}
 for(i=0;i<11;++i)if(a[i]!=b[i])return a[i]>b[i];
 return 0;
}
uint16_t sort_panel(uint8_t p){
 uint16_t gap,i,j,r;uint8_t a[32],b[32];
 // Shell sort avoids quadratic reads for large directories.
 for(gap=counts[p]>>1;gap;gap>>=1){
  for(i=gap;i<counts[p];++i){
   r=cache_read(p,i,a);if(r)return r;j=i;
   while(j>=gap){
    r=cache_read(p,j-gap,b);if(r)return r;
    if(!after(b,a,sort_mode[p]))break;
    r=cache_write(p,j,b);if(r)return r;j-=gap;
   }
   r=cache_write(p,j,a);if(r)return r;
  }
 }
 return 0;
}
void mark_toggle(uint8_t p,uint16_t i){
 if(cache_read(p,i,entry))return;
 if(entry[11]&16)return;
 if(entry[12]){entry[12]=0;--marked[p];marked_bytes[p]-=get32(entry+28);}else{entry[12]=1;++marked[p];marked_bytes[p]+=get32(entry+28);}
 cache_write(p,i,entry);
}
void mark_all(uint8_t p){
 uint16_t i;uint8_t mark=marked[p]==0;
 marked[p]=0;marked_bytes[p]=0;
 for(i=0;i<counts[p];++i){
  if(cache_read(p,i,entry))return;
  entry[12]=mark && !(entry[11]&16);
  if(entry[12]){++marked[p];marked_bytes[p]+=get32(entry+28);}
  cache_write(p,i,entry);
 }
}
