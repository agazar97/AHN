#include "commander.h"
uint16_t copy_file(uint32_t src,uint32_t dst,const uint8_t *old,uint8_t overwrite){
 uint32_t srcslot,tail;
 uint16_t sp,r;uint8_t lfn,e[32];
 if(write_locked)return ERR_PROTECT;
 if(src==dst || (old[11]&16))return ERR_PROTECT;
 r=find_entry(src,old,&srcslot,&sp,&lfn);if(r)return r;
 r=read_cluster(srcslot);if(r)return r;
 bytes_copy(sector+sp,e,32);
 if(!equal(e,old,12)||entry_cluster(e)!=entry_cluster(old)||get32(e+28)!=get32(old+28))return ERR_VERIFY;
 r=validate_file(e,&tail);if(r)return r;
 return store_file(dst,e,entry_cluster(e),tail,overwrite);
}
