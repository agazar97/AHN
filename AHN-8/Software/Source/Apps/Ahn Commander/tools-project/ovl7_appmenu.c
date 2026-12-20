#include "commander.h"
void app_menu(void){
 uint32_t cl=2,next,steps=0;uint16_t r,i,k;uint8_t count=0,pos=0,y,e[32],list[16*32];char name[13];
 screen_clear();
 while(legal(cl)&&count<16){
  if(++steps>last_cluster)break;
  r=read_cluster(cl);if(r)break;
  for(i=0;i<512&&count<16;i+=32){
   if(!sector[i])break;
   if(sector[i]!=229&&!(sector[i+11]&24)&&equal(sector+i+8,(const uint8_t *)"A8X",3)&&!equal(sector+i,(const uint8_t *)"AHNTOOLS",8)){
    bytes_copy(sector+i,list+count*32,32);++count;
   }
  }
  if(i<512)break;r=fat_get(cl,&next);if(r||next==EOC)break;cl=next;
 }
 while(1){
  ahn8_text_write(0,0,1," USER APPLICATION MENU (ROOT)");
  for(y=0;y<count;++y){display_name(list+y*32,name);ahn8_text_write(2,y+3,y==pos?1:0,name);}
  if(!count)ahn8_text_write(2,3,0,"NO APPLICATIONS");
  ahn8_text_write(0,29,1," UP/DOWN ENTER RUN ESC RETURN");
  k=key_wait();if(k==118)return;
  if(k==373&&pos)--pos;else if(k==370&&pos+1<count)++pos;
  else if(k==90&&count){bytes_copy(list+pos*32,e,32);if(confirm("RUN SELECTED APPLICATION?",e)){r=launch_file(e);set_status("APPLICATION LOAD FAILED",r);}}
 }
}
