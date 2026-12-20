#include "commander.h"
extern uint32_t doc_size,doc_pos,view_top,doc_cache;
extern uint8_t doc_edit,doc_dirty;
uint8_t doc_byte(uint32_t p);
uint32_t next_line(uint32_t p){
 uint8_t col=0,c;
 while(p<doc_size && col<40){
  c=doc_byte(p++);if(c==10)break;if(c!=13)++col;
 }
 if(p<doc_size && col==40){if(doc_byte(p)==13)++p;if(p<doc_size&&doc_byte(p)==10)++p;}
 return p;
}
uint32_t line_start(uint32_t p){
 uint32_t s=p,t;
 // Bound backwards scan for files with huge unbroken lines.
 while(s && p-s<4096UL && doc_byte(s-1)!=10)--s;
 while(s<p){t=next_line(s);if(t>p||t==s)break;s=t;}
 return s;
}
uint32_t prev_line(uint32_t p){if(!p)return 0;return line_start(p-1);}
