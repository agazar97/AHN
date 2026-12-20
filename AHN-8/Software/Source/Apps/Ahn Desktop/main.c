#include "gui.h"
Window win[8];
uint8_t order[8],count,active,menu,modal,focus,dark,sound,volume,scroll,editing,drag,quit,ready;
int16_t px,py,dx,dy,dw,dh;
char name[16];
uint16_t event_serial;
int16_t qx[DAMAGE_MAX],qy[DAMAGE_MAX],qr[DAMAGE_MAX],qb[DAMAGE_MAX];
uint8_t pending;
uint16_t damage_passes,damage_regions,damage_full;
int main(void){
 uint16_t k,p,old,t;px=82;py=182;sound=1;volume=12;name[0]='A';name[1]='H';name[2]='N';name[3]='-';name[4]='8';name[5]=0;active=255;
 init_video();open_window(WELCOME);open_window(DEMO);redraw();flush_damage();ahn8_video_mode(7);ready=1;old=0;t=0;
 while(!quit){
  k=desktop_key();if(k){key_event(k);event_serial++;}
  p=ahn8_pad(0);if(p!=65535){
   if((p&0xF0)&&((uint16_t)(ahn8_millis()-t)>70)){t=ahn8_millis();
    if(p&AHN8_PAD_LEFT)move_pointer(px-4,py);if(p&AHN8_PAD_RIGHT)move_pointer(px+4,py);
    if(p&AHN8_PAD_UP)move_pointer(px,py-4);if(p&AHN8_PAD_DOWN)move_pointer(px,py+4);}
   if((p&AHN8_PAD_A)&&!(old&AHN8_PAD_A)){click();event_serial++;}old=p;
  }
  if(pending)flush_damage();
 }
 ahn8_audio_stop();ahn8_text_reset();return 0;
}
