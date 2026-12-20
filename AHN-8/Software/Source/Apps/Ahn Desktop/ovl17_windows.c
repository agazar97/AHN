#include "gui.h"
static void choose_active(void){
 int16_t i;active=255;for(i=count-1;i>=0;i--)if(!win[order[i]].hidden){active=order[i];break;}focus=editing=0;
}
void close_window(uint8_t id){
 uint8_t i,j;int16_t ox,oy,ow,oh;if(id>=8||!win[id].kind)return;
 ox=win[id].x;oy=win[id].y;ow=win[id].w;oh=win[id].h;
 for(i=0;i<count;i++)if(order[i]==id)break;
 for(j=i;j+1<count;j++)order[j]=order[j+1];count--;win[id].kind=0;choose_active();dirty_transition(ox,oy,ow,oh,active);
}
void minimize_window(uint8_t id){int16_t x,y,w,h;if(id>=8)return;x=win[id].x;y=win[id].y;w=win[id].w;h=win[id].h;win[id].hidden=1;choose_active();dirty_transition(x,y,w,h,active);}
void maximize_window(uint8_t id){
 int16_t ox,oy,ow,oh;if(id>=8)return;ox=win[id].x;oy=win[id].y;ow=win[id].w;oh=win[id].h;
 if(!win[id].max){win[id].rx=win[id].x;win[id].ry=win[id].y;win[id].rw=win[id].w;win[id].rh=win[id].h;
 win[id].x=0;win[id].y=16;win[id].w=316;win[id].h=204;win[id].max=1;}
 else{win[id].x=win[id].rx;win[id].y=win[id].ry;win[id].w=win[id].rw;win[id].h=win[id].rh;win[id].max=0;}dirty_transition(ox,oy,ow,oh,id);
}
void beep(void){if(sound&&volume){ahn8_tone(0,0x9000,0,volume<<3);ahn8_delay_ms(24);ahn8_note_off(0);}}
