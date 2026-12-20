#include "commander.h"
uint16_t counts[2],cursor[2],top[2],dir_result[2],marked[2];
uint8_t limited[2],active,depth[2],sort_mode[2],entry[32],selected[32];
uint32_t paths[32],marked_bytes[2];
char path_names[416],viewer_row[41];
uint16_t commander_mount_result,commander_operation_result,viewer_result;
static uint8_t prefix,release,control;
uint8_t shift_down;
uint32_t current(uint8_t p){return paths[(uint16_t)p*16+depth[p]];}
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
#define REG(a) (*(volatile uint8_t *)(a))
static void color(uint8_t bank,uint8_t index,uint16_t rgb) {
 uint16_t a=(uint16_t)bank*32+(uint16_t)index*2;
 REG(0xF110)=(uint8_t)a; REG(0xF111)=(uint8_t)(a>>8);
 REG(0xF112)=(uint8_t)rgb; REG(0xF112)=(uint8_t)(rgb>>8);
}
static void theme(void){
 color(0,0,0x008);color(0,1,0xFFF);color(1,0,0x0AA);color(1,1,0);
 color(2,0,0x008);color(2,1,0xFF5);color(3,0,0x008);color(3,1,0x5FF);
}
static void frame(uint8_t x){
 uint8_t i;
 ahn8_text_write(x,1,2,"+------------------+");
 ahn8_text_write(x,25,2,"+------------------+");
 for(i=2;i<25;++i){ahn8_text_write(x,i,2,"|");ahn8_text_write(x+19,i,2,"|");}
}
void chrome(void){
 ahn8_text_write(0,0,1," AHN COMMANDER 0.9.0          FILES     ");
 frame(0);frame(20);
 ahn8_text_write(0,27,0,"F1 HELP F2 SORT F4 EDIT F9 MENU CTRL+F  ");
 ahn8_text_write(0,29,1,"F3 VIEW F5 CPY F6 REN F7 MK F8 DEL F10 X");
}
static void enter(void){
 uint32_t c;char *n;
 if(!counts[active] || dir_result[active] || depth[active]==15)return;
 if(cache_read(active,cursor[active],entry))return;
 if(!(entry[11]&16))return;
 c=entry_cluster(entry);if(c<3||!legal(c))return;
 ++depth[active];paths[(uint16_t)active*16+depth[active]]=c;
 n=path_names+((uint16_t)active*16+depth[active])*13;display_name(entry,n);refresh(active);
}
void updir(void);
static void draw(void){draw_panel(0);draw_panel(1);draw_status();}
int main(void){
 uint16_t k;uint8_t redraw;
 ahn8_text_reset();theme();chrome();
 commander_mount_result=disk_mount();
 if(!commander_mount_result && ahn8_bank_count()<120)commander_mount_result=ERR_LIMIT;
 if(commander_mount_result){set_status("DISK/BANK MOUNT FAILED",commander_mount_result);}
 else{
  uint16_t a,b;load_settings();paths[0]=2;paths[16]=2;
  if(mailbox_read()&&mailbox_mode==0){a=cursor[0];b=cursor[1];mailbox_clear();refresh(0);refresh(1);if(a<counts[0])cursor[0]=a;if(b<counts[1])cursor[1]=b;if(cursor[0]>=20)top[0]=cursor[0]-19;if(cursor[1]>=20)top[1]=cursor[1]-19;}
  else{mailbox_clear();paths[0]=2;paths[16]=2;depth[0]=0;depth[1]=0;refresh(0);refresh(1);}
  draw();
 }
 while(1){
  k=key_wait();redraw=1;
  if(k==9||k==118){ahn8_text_reset();return 0;}
  if(commander_mount_result)continue;
  if(k==5 || k==1 || k==555){tools_menu(k);chrome();}
  else if(k==12 || k==0x231){open_tool(k==0x231?3:2);chrome();}
  else if(k==13)active=1-active;
  else if(k==373 && cursor[active])--cursor[active];
  else if(k==370 && cursor[active]+1<counts[active])++cursor[active];
  else if(k==381){if(cursor[active]>20)cursor[active]-=20;else cursor[active]=0;}
  else if(k==378 && counts[active]){cursor[active]+=20;if(cursor[active]>=counts[active])cursor[active]=counts[active]-1;}
  else if(k==364)cursor[active]=0;
  else if(k==361 && counts[active])cursor[active]=counts[active]-1;
  else if(k==90){if(counts[active]&&!cache_read(active,cursor[active],entry)&&!(entry[11]&16)){if(equal(entry+8,(const uint8_t *)"A8X",3))launch_app(entry);else open_tool(1);chrome();}else enter();}
  else if(k==102)updir();
  else if(k==557)refresh(active);
  else if(k==368 && counts[active]){mark_toggle(active,cursor[active]);if(cursor[active]+1<counts[active])++cursor[active];}
  else if(k==540)mark_all(active);
  else if(k==6){sort_mode[active]=(sort_mode[active]+1)&3;dir_result[active]=sort_panel(active);cursor[active]=0;top[active]=0;
   if(sort_mode[active]==0)set_status("SORT: NAME",0);else if(sort_mode[active]==1)set_status("SORT: EXTENSION",0);else if(sort_mode[active]==2)set_status("SORT: SIZE",0);else set_status("SORT: MODIFICATION DATE",0);}
  else if(k==3 || k==11 || k==131 || k==10){
   if(!dir_result[active]&&!dir_result[1-active]){operation(k);chrome();}
  }
  else if(k==4 && !dir_result[active] && counts[active]){
   if(!cache_read(active,cursor[active],entry) && !(entry[11]&16)){open_tool(1);chrome();}
  }else redraw=0;
  if(cursor[active]<top[active])top[active]=cursor[active];
  if(cursor[active]>=top[active]+20)top[active]=cursor[active]-19;
  if(redraw)draw();
 }
 return 0;
}
