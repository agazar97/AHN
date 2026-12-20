#include "commander.h"
// Stage a replacement chain before publishing. source==0 reads bank 25 (editor).
uint16_t store_file(uint32_t dst,uint8_t *e,uint32_t source,uint32_t tail,uint8_t overwrite){
 uint32_t dstslot,remaining,total,oldtail=0,oldchain=0,head=0,last=0,fresh,n;
 uint16_t dp,r,cleanup,off=0,len;uint8_t lfn,exists=0,dest[32],banked=source==0;
 if(write_locked)return ERR_PROTECT;
 if(banked && get32(e+28)>4096)return ERR_LIMIT;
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
 remaining=total;
 progress(0,total);
 while(remaining){
  if(key_poll()==118){r=ERR_CANCEL;break;}
  r=allocate(&fresh);if(r)break;
  if(!head)head=fresh;
  else{r=fat_set(last,EOC,fresh);if(r){if(!write_locked)release_chain(fresh);break;}}
  last=fresh;
  if(banked){
   len=remaining>512?512:(uint16_t)remaining;bytes_zero(transfer,512);
   r=ahn8_bank_read(25,off,transfer,len);if(r)break;off+=len;n=0;
  }else{
   r=read_sector(data_start+source-2,transfer);if(r)break;
   r=fat_get(source,&n);if(r)break;
  }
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
