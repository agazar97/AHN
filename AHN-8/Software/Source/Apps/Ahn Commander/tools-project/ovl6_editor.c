#include "commander.h"
extern uint32_t doc_size,doc_pos,view_top,doc_cache;
extern uint8_t doc_edit,doc_dirty;
uint16_t doc_open(uint8_t *e,uint8_t edit);
uint8_t doc_byte(uint32_t p);
uint32_t next_line(uint32_t p);
uint32_t prev_line(uint32_t p);
uint32_t line_start(uint32_t p);
uint32_t render_doc(uint8_t hex);
static uint16_t change(uint8_t insert,uint8_t c){
 uint16_t i,p,n,r;doc_cache=0xFFFFFFFFUL;p=(uint16_t)doc_pos;
 if(insert){
  if(doc_size>=4096)return ERR_LIMIT;
  i=(uint16_t)doc_size;
  while(i>p){n=i-p;if(n>512)n=512;i-=n;r=ahn8_bank_read(25,i,transfer,n);if(r)return r;r=ahn8_bank_write(25,i+1,transfer,n);if(r)return r;}
  r=ahn8_bank_write(25,p,&c,1);if(r)return r;++doc_size;++doc_pos;
 }else{
  if(doc_pos>=doc_size)return 0;
  for(i=p+1;i<(uint16_t)doc_size;i+=n){n=(uint16_t)doc_size-i;if(n>512)n=512;r=ahn8_bank_read(25,i,transfer,n);if(r)return r;r=ahn8_bank_write(25,i-1,transfer,n);if(r)return r;}
  --doc_size;
 }
 doc_dirty=1;return 0;
}
void editor_open(uint8_t create){
 uint8_t e[32],raw[11],c,newfile=create;uint16_t r,k;uint32_t end,cl;uint16_t pos;uint8_t lfn;char title[13];
 if(create){
  if(!askname(2,raw))return;
  r=find_entry(current(active),raw,&cl,&pos,&lfn);
  if(r!=ERR_MISSING){set_status("NEW FILE EXISTS / ERROR",r?r:ERR_EXISTS);return;}
  bytes_zero(e,32);bytes_copy(raw,e,11);e[11]=32;put16(e+24,0x5D93);
 }else{
  if(!counts[active]||cache_read(active,cursor[active],e)||(e[11]&16))return;
  r=find_entry(current(active),e,&cl,&pos,&lfn);if(r||lfn){set_status("EDITOR REFUSED",r?r:ERR_PROTECT);return;}
 }
 r=doc_open(e,1);if(r){set_status("EDITOR REFUSED",r);return;}
 display_name(e,title);screen_clear();ahn8_text_write(0,0,1,title);
 if(create)doc_dirty=1;
 while(1){
  if(doc_pos<view_top)view_top=line_start(doc_pos);
  end=render_doc(0);
  if(doc_pos>=end && doc_pos>view_top){view_top=line_start(doc_pos);render_doc(0);}
  ahn8_text_write(0,29,1,"F2 SAVE F4 EXIT ESC EXIT  TEXT EDITOR   ");
  ahn8_text_write(30,0,1,doc_dirty?"MODIFIED":" SAVED  ");
  k=key_wait();r=0;
  if(k==118||k==12){if(!doc_dirty||confirm("DISCARD UNSAVED CHANGES?",0))break;}
  else if(k==6||k==539){
   e[12]=0;put32(e+28,doc_size);r=store_file(current(active),e,0,0,!newfile);
   doc_cache=0xFFFFFFFFUL;
   if(!r){doc_dirty=0;newfile=0;set_status("SAVED",0);}else set_status("SAVE ERROR",r);
  }
  else if(k==363 && doc_pos)--doc_pos;
  else if(k==372 && doc_pos<doc_size)++doc_pos;
  else if(k==364)doc_pos=line_start(doc_pos);
  else if(k==361)doc_pos=next_line(line_start(doc_pos));
  else if(k==373)doc_pos=prev_line(line_start(doc_pos));
  else if(k==370)doc_pos=next_line(line_start(doc_pos));
  else if(k==368+1)r=change(0,0);
  else if(k==102&&doc_pos){--doc_pos;r=change(0,0);}
  else if(k==90)r=change(1,10);
  else if(k==13)r=change(1,9);
  else{c=key_char(k);if(c)r=change(1,c);}
  if(r)set_status("EDIT ERROR",r);
  if(viewer_result){set_status("READ ERROR",viewer_result);break;}
 }
 refresh(0);refresh(1);
}
