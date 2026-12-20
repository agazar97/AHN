#include "commander.h"
uint16_t counts[2],cursor[2],top[2],dir_result[2],marked[2];
uint8_t limited[2],active,depth[2],sort_mode[2],entry[32],selected[32];
uint32_t paths[32],marked_bytes[2];
char path_names[416],viewer_row[41];
uint16_t commander_mount_result,commander_operation_result,viewer_result;
static uint8_t prefix,release,control;
uint8_t shift_down;
uint32_t current(uint8_t p){return paths[(uint16_t)p*16+depth[p]];}
void refresh(uint8_t p){}
void display_name(const uint8_t *e,char *name){
 uint8_t i,j=0;
 for(i=0;i<8;++i)if(e[i]!=32)name[j++]=e[i];
 if(e[8]!=32){name[j++]=46;for(i=8;i<11;++i)if(e[i]!=32)name[j++]=e[i];}
 name[j]=0;
}
void decimal(uint32_t n,char *out){
 char tmp[11];uint8_t i=0,j;uint32_t q;
 do{q=n/10UL;tmp[i++]=48+(uint8_t)(n-q*10UL);n=q;}while(n);
 for(j=0;j<i;++j)out[j]=tmp[i-j-1];out[i]=0;
}
uint16_t key_poll(void){
 uint16_t k;
 while(1){
  k=ahn8_key();if(k==65535)return k;
  if(k==224){prefix=1;continue;}if(k==240){release=1;continue;}
  if(!prefix && (k==18 || k==89)){shift_down=!release;release=0;continue;}
  if(k==20){control=!release;prefix=0;release=0;continue;}
  if(release){prefix=0;release=0;continue;}
  if(prefix)k|=256;if(control)k|=512;prefix=0;return k;
 }
}
uint16_t key_wait(void){uint16_t k;do{k=key_poll();}while(k==65535);return k;}
void set_status(const char *s,uint16_t r){
 char h[5];uint8_t i,n;
 ahn8_text_write(0,28,2,"                                        ");
 ahn8_text_write(0,28,2,s);
 if(r){for(i=0;i<4;++i){n=(r>>((3-i)*4))&15;h[i]=n<10?48+n:55+n;}h[4]=0;ahn8_text_write(35,28,2,h);}
}
void progress(uint32_t done,uint32_t total){
 char d[11],t[11],bar[11];uint8_t i;uint32_t step=total/10UL;decimal(done,d);decimal(total,t);
 for(i=0;i<10;++i)bar[i]=(done==total || (step && done>=step*(i+1)))?35:45;bar[10]=0;
 ahn8_text_write(0,27,1,"COPY:                                   ");
 ahn8_text_write(6,27,1,d);ahn8_text_write(17,27,1,"/");ahn8_text_write(19,27,1,t);ahn8_text_write(30,27,1,bar);
 ahn8_text_write(0,28,2,"ESC CANCEL (CURRENT FILE)               ");
}

void file_info(void);
void app_menu(void);
int main(void){
 uint16_t r;
 ahn8_text_reset();
 r=disk_mount();
 if(r||!mailbox_read()||mailbox_mode<1||mailbox_mode>5){set_status("START TOOLS FROM AHN COMMANDER",r);key_wait();return 0;}
 // cache read still available; use the mailbox selection directly.
 counts[active]=cursor[active]+1;
 if(mailbox_mode==1)viewer_open(selected);else if(mailbox_mode==4)file_info();else if(mailbox_mode==5)app_menu();else editor_open(mailbox_mode==3);
 r=mailbox_write(0);if(!r)r=launch_named((const uint8_t *)"AHNCMD  A8X");
 if(r==ERR_MISSING)r=launch_named((const uint8_t *)"MYAPP   A8X");
 mailbox_clear();set_status("RETURN FAILED - REBOOT TO SHELL",r);key_wait();return 0;
}
