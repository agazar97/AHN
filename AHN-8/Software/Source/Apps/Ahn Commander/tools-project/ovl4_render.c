#include "commander.h"
extern char viewer_row[41];
extern uint32_t doc_size,doc_pos,view_top;
extern uint8_t doc_edit;
uint8_t doc_byte(uint32_t p);
uint32_t next_line(uint32_t p);
#define row viewer_row
char hx(uint8_t n){return n<10?48+n:55+n;}
void hex4(uint8_t p,uint16_t n){uint8_t i;for(i=0;i<4;++i){row[p+3-i]=hx(n&15);n>>=4;}}
void clearrow(void){uint8_t i;for(i=0;i<40;++i)row[i]=32;row[40]=0;}
uint32_t render_doc(uint8_t hex){
 uint32_t p=view_top,q;uint8_t y,k,c,col,highlight,shown=0;char mark[2];
 clearrow();hex4(0,(uint16_t)(p>>16));hex4(4,(uint16_t)p);ahn8_text_write(0,1,2,row);
 for(y=3;y<27;++y){
  clearrow();highlight=255;
  if(hex){
   if(p<doc_size){hex4(0,(uint16_t)(p>>16));hex4(4,(uint16_t)p);
    for(k=0;k<8 && p<doc_size;++k){c=doc_byte(p++);row[8+k*3]=hx(c>>4);row[9+k*3]=hx(c&15);row[32+k]=(c>=32&&c<127)?c:46;}}
  }else{
   col=0;q=next_line(p);
   while(p<q && col<40){
    if(doc_edit && p==doc_pos)highlight=col;
    c=doc_byte(p++);if(c==10||c==13)continue;row[col++]=(c>=32&&c<127)?c:c==9?32:46;
   }
   if(doc_edit && p==doc_pos && col<40 && highlight==255)highlight=col;
   p=q;
  }
  ahn8_text_write(0,y,0,row);
  if(highlight<40&&!shown){shown=1;mark[0]=row[highlight];mark[1]=0;ahn8_text_write(highlight,y,1,mark);}
 }
 return p;
}
