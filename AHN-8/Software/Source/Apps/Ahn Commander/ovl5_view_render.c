#include <ahn8.h>
#include "commander.h"





extern char viewer_row[41];
#define row viewer_row

char hx(uint8_t n) { if(n<10) return 48+n; return 55+n; }
void hex4(uint8_t p,uint16_t n) { uint8_t i; for(i=0;i<4;++i) { row[p+3-i]=hx(n&15); n>>=4; } }
void clearrow(void) { uint8_t i; for(i=0;i<40;++i) row[i]=32; row[40]=0; }
static uint8_t printable(uint8_t c) { if(c>=32 && c<127) return c; return 46; }
// Build a bounded cluster index. No writes to disk.
void render(uint16_t page,uint16_t total,uint16_t tail,uint8_t mode) {
 uint16_t base,off,n,i,j;uint32_t cl; uint8_t y,k,c;
 for(y=2;y<28;++y) { clearrow(); ahn8_text_write(0,y,0,row); }
 clearrow(); hex4(0,page>>9); hex4(4,page<<7); ahn8_text_write(0,1,2,row);
 if(!total) { ahn8_text_write(0,3,2,"EMPTY FILE"); return; }
 viewer_result=ahn8_bank_read(24,(page>>2)<<2,(uint8_t *)&cl,4);
 if(!viewer_result)viewer_result=read_sector(data_start+cl-2,transfer);
 if(viewer_result) { clearrow(); hex4(0,viewer_result); ahn8_text_write(0,3,2,"READ ERROR"); ahn8_text_write(0,4,2,row); return; }
 base=(page&3)<<7; n=128;
 if(page==total-1) n=tail;
 if(mode) {
  for(y=0;y<16;++y) {
   clearrow(); off=(uint16_t)y*8; if(off>=n) break;
   hex4(0,page>>9); hex4(4,(page<<7)+off);
   for(k=0;k<8;++k) if(off+k<n) { c=transfer[base+off+k]; row[8+k*3]=hx(c>>4); row[9+k*3]=hx(c&15); row[32+k]=printable(c); }
   row[40]=0; ahn8_text_write(0,y+3,0,row);
  }
 } else {
  y=3; k=0; clearrow();
  for(i=0;i<n;++i) {
   c=transfer[base+i]; if(c==13) continue;
   if(c==10 || k==40) { ahn8_text_write(0,y,0,row); ++y; k=0; clearrow(); if(y==27) { ahn8_text_write(0,27,2,"MORE LINE BREAKS: USE HEX MODE"); return; } if(c==10) continue; }
   if(c==9) c=32; row[k++]=printable(c);
  }
  ahn8_text_write(0,y,0,row);
 }
}
