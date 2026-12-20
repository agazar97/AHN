#include "commander.h"
uint16_t copy_file(uint32_t src,uint32_t dst,const uint8_t *old,uint8_t overwrite){
 uint32_t srcslot,dstslot,source,remaining,total,tail,oldtail=0,oldchain=0,head=0,last=0,fresh,n;
 uint16_t sp,dp,r,cleanup;uint8_t lfn,exists=0,e[32],dest[32];
 if(write_locked)return ERR_PROTECT;
 if(src==dst || (old[11]&16))return ERR_PROTECT;
 r=find_entry(src,old,&srcslot,&sp,&lfn);if(r)return r;
 r=read_cluster(srcslot);if(r)return r;
 bytes_copy(sector+sp,e,32);
 if(!equal(e,old,12)||entry_cluster(e)!=entry_cluster(old)||get32(e+28)!=get32(old+28))return ERR_VERIFY;
 r=validate_file(e,&tail);if(r)return r;
 r=find_entry(dst,e,&dstslot,&dp,&lfn);
 if(!r){
  if(!overwrite)return ERR_EXISTS;
  if(lfn)return ERR_PROTECT;
  r=read_cluster(dstslot);if(r)return r;bytes_copy(sector+dp,dest,32);
  if(dest[11]&25)return ERR_PROTECT;
  r=validate_file(dest,&oldtail);if(r)return r;
  if(tail && tail==oldtail)return ERR_CHAIN;
  oldchain=entry_cluster(dest);exists=1;
 }else if(r!=ERR_MISSING)return r;
 total=get32(e+28);r=check_space((total+511)>>9);if(r)return r;
 r=invalidate_info();if(r)return r;
 if(!exists){r=make_slot(dst,&dstslot,&dp);if(r)return r;}
 source=entry_cluster(e);remaining=total;
 progress(0,total);
 while(remaining){
  if(key_poll()==118){r=ERR_CANCEL;break;}
  r=allocate(&fresh);if(r)break;
  if(!head)head=fresh;
  else{r=fat_set(last,EOC,fresh);if(r){if(!write_locked)release_chain(fresh);break;}}
  last=fresh;
  r=read_sector(data_start+source-2,transfer);if(r)break;
  // FAT lookup will reuse sector; transfer remains intact.
  r=fat_get(source,&n);if(r)break;
  bytes_copy(transfer,sector,512);
  r=write_sector(data_start+fresh-2);if(r)break;
  source=n;if(remaining>512)remaining-=512;else remaining=0;
  if(!((total-remaining)&8191) || !remaining)progress(total-remaining,total);
 }
 if(r){
  if(head && !write_locked){cleanup=release_chain(head);if(cleanup)return cleanup;}
  return r;
 }
 set_cluster(e,head);e[11]=(e[11]&39)|32;
 if(exists){
  r=read_cluster(dstslot);if(r)return r;
  if(!equal(sector+dp,dest,32))return ERR_VERIFY;
  bytes_copy(e,sector+dp,32);r=write_sector(data_start+dstslot-2);
 }else r=publish(dstslot,dp,e);
 if(r)return r; // Never free a chain after uncertain directory publication.
 if(oldchain)return release_chain(oldchain);
 return 0;
}
