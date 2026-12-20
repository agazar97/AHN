#include "commander.h"
extern uint32_t doc_size,doc_pos,view_top,doc_cache;
extern uint8_t doc_edit,doc_dirty;
uint8_t doc_byte(uint32_t p);
uint16_t doc_open(uint8_t *e,uint8_t edit){
 uint16_t r,off,n;uint32_t tail;
 doc_size=get32(e+28);doc_pos=0;view_top=0;doc_cache=0xFFFFFFFFUL;doc_edit=edit;doc_dirty=0;viewer_result=0;
 if(doc_size>(edit?4096UL:524288UL))return ERR_LIMIT;
 r=validate_file(e,&tail);if(r)return r;
 r=index_file(entry_cluster(e),(uint16_t)((doc_size+511)>>9));if(r)return r;
 if(edit){
  if(e[11]&25)return ERR_PROTECT;
  for(off=0;off<(uint16_t)doc_size;off+=n){
   n=(uint16_t)doc_size-off;if(n>512)n=512;
   r=indexed_read(off,sector,n);if(r)return r;
   // Refuse binary files; preserve existing CR/LF and printable ASCII.
   for(tail=0;tail<n;++tail){uint8_t c=sector[(uint16_t)tail];if(c!=9&&c!=10&&c!=13&&(c<32||c>126))return ERR_FORMAT;}
   r=ahn8_bank_write(25,off,sector,n);if(r)return r;
  }
 }
 return 0;
}
