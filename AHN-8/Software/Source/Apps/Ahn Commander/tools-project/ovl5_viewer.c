#include "commander.h"
extern uint32_t doc_size,doc_pos,view_top;
extern char viewer_row[41];
uint16_t doc_open(uint8_t *e,uint8_t edit);
uint8_t doc_byte(uint32_t p);
uint32_t next_line(uint32_t p);
uint32_t prev_line(uint32_t p);
uint32_t line_start(uint32_t p);
uint32_t render_doc(uint8_t hex);
uint8_t query(char *out,uint8_t max,const char *label);
static uint8_t hexval(uint8_t c){if(c>='0'&&c<='9')return c-48;if(c>='a'&&c<='f')return c-87;if(c>='A'&&c<='F')return c-55;return 255;}
static uint8_t pattern(uint8_t *pat,uint8_t hex){
 char s[25];uint8_t i,n=0,a,b;
 if(!query(s,24,hex?"HEX BYTES (E.G. 4142)":"SEARCH TEXT"))return 0;
 for(i=0;s[i];++i){
  if(!hex)pat[n++]=s[i];
  else{if(s[i]==32)continue;a=hexval(s[i]);if(!s[i+1])return 0;b=hexval(s[++i]);if(a>15||b>15)return 0;pat[n++]=(a<<4)|b;}
 }
 return n;
}
void viewer_open(uint8_t *e){
 uint32_t end,p,start;uint16_t k;uint8_t hex=0,n=0,i,pat[24];char title[13];
 display_name(e,title);viewer_result=doc_open(e,0);if(viewer_result){set_status("VIEW ERROR",viewer_result);return;}
 screen_clear();ahn8_text_write(0,0,1,title);
 while(1){
  end=render_doc(hex);
  ahn8_text_write(0,29,1,"F2 TEXT/HEX F7 FIND F3 NEXT ESC CLOSE   ");
  k=key_wait();if(k==118||k==9)return;
  if(viewer_result){set_status("READ ERROR",viewer_result);return;}
  if(k==6){hex=1-hex;n=0;}
  else if(k==370){if(hex){if(view_top+8<doc_size)view_top+=8;}else if(next_line(view_top)<doc_size)view_top=next_line(view_top);}
  else if(k==373){if(hex)view_top=view_top>=8?view_top-8:0;else view_top=prev_line(view_top);}
  else if(k==378){if(end<doc_size)view_top=end;}
  else if(k==381){for(i=0;i<24;++i){if(hex)view_top=view_top>=8?view_top-8:0;else view_top=prev_line(view_top);}}
  else if(k==364)view_top=0;
  else if(k==361&&doc_size){view_top=hex?(doc_size-1)&0xFFFFFFF8UL:line_start(doc_size-1);}
  else if(k==131||k==4){
   if(k==131)n=pattern(pat,hex);if(!n)continue;
   start=k==131?view_top:doc_pos+1;i=0;
   set_status("SEARCHING - ESC CANCEL",0);
   for(p=start;p+n<=doc_size;++p){
    if(!(p&511)&&key_poll()==118)break;
    for(i=0;i<n;++i)if(doc_byte(p+i)!=pat[i])break;
    if(i==n){doc_pos=p;view_top=hex?p:line_start(p);break;}
    if(viewer_result)break;
   }
   set_status(p+n<=doc_size&&i==n?"MATCH FOUND":"NOT FOUND / CANCELLED",0);
  }
 }
}
