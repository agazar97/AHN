#include "commander.h"
uint8_t askname(uint8_t rename,uint8_t *raw);
uint8_t confirm(const char *title,const uint8_t *e);
void operation(uint8_t op){
 uint8_t raw[11],p=active,batch,other=1-active;uint16_t i,r=0,done=0;uint32_t c;
 commander_operation_result=0;set_status("",0);
 if(write_locked){set_status("WRITE LOCKED - RESTART/INSPECT DISK",ERR_PROTECT);return;}
 if(limited[p] && marked[p]){set_status("TRUNCATED LIST: BATCH DISABLED",ERR_LIMIT);return;}
 if(op==131){if(askname(0,raw))r=dir_create(current(p),raw);else r=ERR_CANCEL;}
 else{
  if(!counts[p])return;
  if(cache_read(p,cursor[p],selected))return;
  if(op==11){
   if(askname(1,raw)){
    c=entry_cluster(selected);
    if(selected[11]&16){for(i=0;i<32;++i)if(paths[i]==c){r=ERR_PROTECT;break;}}
    if(!r)r=rename_entry(current(p),selected,raw);
   }else r=ERR_CANCEL;
  }else{
   batch=marked[p]!=0;
   if(op==3 && current(p)==current(other)){set_status("CHOOSE DIFFERENT DESTINATION FOLDER",ERR_PROTECT);return;}
   if(!confirm(op==3?"COPY TO OTHER PANEL?":"DELETE SELECTED?",batch?0:selected)){r=ERR_CANCEL;}
   else{
    for(i=0;i<counts[p];++i){
     if(batch){if(cache_read(p,i,selected)){r=ERR_VERIFY;break;}if(!selected[12])continue;}
     else if(i!=cursor[p])continue;
     if(key_poll()==118){r=ERR_CANCEL;break;}
     if(op==3){
      r=copy_file(current(p),current(other),selected,0);
      if(r==ERR_EXISTS){if(confirm("OVERWRITE EXISTING FILE?",selected))r=copy_file(current(p),current(other),selected,1);else r=ERR_CANCEL;}
     }else r=delete_entry(current(p),selected);
     if(r)break;++done;
    }
   }
  }
 }
 commander_operation_result=r;
 refresh(0);refresh(1);
 if(r==ERR_CANCEL)set_status(done?"CANCELLED - EARLIER FILES COMPLETE":"CANCELLED",0);
 else if(r)set_status("OPERATION STOPPED - ERROR",r);
 else set_status("OPERATION COMPLETE",0);
}
