#include "commander.h"
extern char viewer_row[41];
#define row viewer_row
void hex4(uint8_t p,uint16_t n);
void clearrow(void);
void render(uint16_t page,uint16_t total,uint16_t tail,uint8_t mode);
static uint16_t index_file(uint32_t cl,uint16_t need) {
 uint16_t i,r; uint32_t next;
 for(i=0;i<need;++i){
  if(cl<3 || !legal(cl))return ERR_CHAIN;
  r=ahn8_bank_write(24,(uint16_t)(i<<2),(uint8_t *)&cl,4);if(r)return r;
  r=fat_get(cl,&next);if(r)return r;
  if(i==need-1 && next!=EOC)return ERR_CHAIN;
  cl=next;
 }
 return 0;
}
void viewer_open(uint8_t *e) {
 uint16_t lo,hi,need,total,tail,page=0,k; uint8_t mode=0,br=0,ext=0,i,j;
 lo=get16(e+28); hi=get16(e+30);
 // Maximum supported file is 1024 clusters (512 KiB).
 viewer_result=0; if(hi>8 || (hi==8 && lo)) viewer_result=0x7304;
 need=(hi<<7)+(lo>>9); if(lo&511) ++need;
 if(need>1024) viewer_result=0x7304;
 total=(hi<<9)+(lo>>7); tail=lo&127; if(tail) ++total; else tail=128;
 if(!viewer_result && need) viewer_result=index_file(entry_cluster(e),need);
 for(i=0;i<30;++i) { clearrow(); ahn8_text_write(0,i,0,row); }
 clearrow(); j=0; for(i=0;i<8;++i) if(e[i]!=32) row[j++]=e[i]; if(e[8]!=32) { row[j++]=46; for(i=8;i<11;++i) if(e[i]!=32) row[j++]=e[i]; }
 ahn8_text_write(0,0,1,row);
 ahn8_text_write(0,29,1," F2 TEXT/HEX  PGUP/PGDN  ESC CLOSE      ");
 if(viewer_result) { clearrow(); hex4(0,viewer_result); ahn8_text_write(0,3,2,"FILE CHAIN ERROR"); ahn8_text_write(0,4,2,row); }
 else render(page,total,tail,mode);
 while(1) {
  k=ahn8_key(); if(k==65535) continue;
  if(k==224) { ext=1; continue; } if(k==240) { br=1; continue; }
  if(!br) {
   if(!ext && (k==118 || k==9 || k==4)) return;
   if(!viewer_result) {
    if(!ext && k==6) mode=1-mode;
    else if(ext && (k==122 || k==114) && page+1<total) ++page;
    else if(ext && (k==125 || k==117) && page) --page;
    else if(ext && k==108) page=0;
    else if(ext && k==105 && total) page=total-1;
    render(page,total,tail,mode);
   }
  }
  br=0; ext=0;
 }
}
