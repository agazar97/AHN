#include "commander.h"
uint32_t doc_size,doc_pos,view_top,doc_cache;
uint8_t doc_edit,doc_dirty;
extern char viewer_row[41];
uint8_t doc_byte(uint32_t p){
 uint32_t block=p&0xFFFFFE00UL;
 if(p>=doc_size)return 0;
 if(doc_cache!=block){
  if(doc_edit)viewer_result=ahn8_bank_read(25,(uint16_t)block,transfer,512);
  else{
   uint32_t cl;
   viewer_result=ahn8_bank_read(24,(uint16_t)(block>>9)<<2,(uint8_t *)&cl,4);
   if(!viewer_result)viewer_result=read_sector(data_start+cl-2,transfer);
  }
  doc_cache=block;
 }
 if(viewer_result)return 0;
 return transfer[(uint16_t)p&511];
}
