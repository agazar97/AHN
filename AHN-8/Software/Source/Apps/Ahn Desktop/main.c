#include "gui.h"
Window win[8];
uint8_t order[8],count,active,menu,modal,focus,dark,sound,volume,scroll,editing,drag,quit,ready;
int16_t px,py,dx,dy,dw,dh;
char name[16];
uint16_t event_serial;
static const char *title_for(uint8_t k){
 if(k==WELCOME)return "Welcome";if(k==DEMO)return "GUI demonstration";if(k==DISK)return "Disk";return "About";
}
static void draw_window(uint8_t id){
 int16_t x,y,w,h;uint8_t c;
 x=win[id].x;y=win[id].y;w=win[id].w;h=win[id].h;
 if(win[id].hidden||!win[id].kind||x+w+4<=cx0||x>=cx1||y+h+4<=cy0||y>=cy1)return;
 fill(x+4,y+4,w,h,BLACK);bevel(x,y,w,h,0);
 c=id==active?BLUE:SHADE;fill(x+4,y+3,w-8,13,c);label(x+8,y+6,title_for(win[id].kind),WHITE,c);
 bevel(x+w-42,y+4,12,11,0);label(x+w-40,y+6,"-",INK,FACE);
 bevel(x+w-28,y+4,12,11,0);label(x+w-26,y+6,"+",INK,FACE);
 bevel(x+w-14,y+4,10,11,0);label(x+w-12,y+6,"x",INK,FACE);
 paint_content(win[id].kind,x,y,w,h);fill(x+w-8,y+h-4,4,2,SHADE);
}
void repaint(int16_t x,int16_t y,int16_t w,int16_t h){
 uint8_t i;clip(x,y,w,h);if(cx0>=cx1||cy0>=cy1)return;
 paint_desktop();for(i=0;i<count;i++)draw_window(order[i]);paint_popup();
 if(drag)frame(dx,dy,dw,dh,WHITE);
}
void redraw(void){repaint(0,0,320,240);}
void invalidate_window(uint8_t id){if(id<8&&win[id].kind)repaint(win[id].x,win[id].y,win[id].w+4,win[id].h+4);}
void invalidate_control(uint8_t f){
 int16_t y,h;if(active>=8||win[active].kind!=DEMO)return;
 y=18;h=19;if(f==1){y=40;h=15;}if(f==2||f==3){y=58;h=16;}
 if(f==4){y=77;h=17;}if(f==5){y=97;h=17;}if(f>=6){y=118;h=19;}
 repaint(win[active].x+8,win[active].y+y,win[active].w-16,h);
 if(f==0)repaint(win[active].x+8,win[active].y+143,win[active].w-16,12);
}
void set_menu(uint8_t m){
 uint8_t prev;prev=menu;menu=m;
 if(prev==1)repaint(2,16,116,76);if(prev==2)repaint(46,16,116,86);if(prev==3)repaint(102,16,132,34);
 if(m){clip(0,0,320,240);paint_popup();}
}
void raise_window(uint8_t id){
 uint8_t i,j;if(id>=8||!win[id].kind)return;
 for(i=0;i<count;i++)if(order[i]==id)break;
 for(j=i;j+1<count;j++)order[j]=order[j+1];order[count-1]=id;
 win[id].hidden=0;active=id;focus=0;editing=0;
}
static void choose_active(void){
 int16_t i;active=255;for(i=count-1;i>=0;i--)if(!win[order[i]].hidden){active=order[i];break;}focus=editing=0;
}
void open_window(uint8_t kind){
 uint8_t i;for(i=0;i<8;i++)if(win[i].kind==kind){raise_window(i);redraw();return;}
 for(i=0;i<8;i++)if(!win[i].kind)break;if(i==8)return;
 win[i].kind=kind;win[i].hidden=0;win[i].max=0;
 win[i].x=14;win[i].y=26;win[i].w=192;win[i].h=112;
 if(kind==DEMO){win[i].x=96;win[i].y=48;win[i].w=214;win[i].h=166;}
 if(kind==DISK){win[i].x=48;win[i].y=62;win[i].w=216;win[i].h=110;}
 if(kind==ABOUT){win[i].x=60;win[i].y=66;win[i].w=212;win[i].h=108;}
 order[count++]=i;active=i;focus=editing=0;if(ready)redraw();
}
void close_window(uint8_t id){
 uint8_t i,j;if(id>=8||!win[id].kind)return;
 for(i=0;i<count;i++)if(order[i]==id)break;
 for(j=i;j+1<count;j++)order[j]=order[j+1];count--;win[id].kind=0;choose_active();redraw();
}
void minimize_window(uint8_t id){win[id].hidden=1;choose_active();redraw();}
void maximize_window(uint8_t id){
 if(!win[id].max){win[id].rx=win[id].x;win[id].ry=win[id].y;win[id].rw=win[id].w;win[id].rh=win[id].h;
 win[id].x=0;win[id].y=16;win[id].w=316;win[id].h=204;win[id].max=1;}
 else{win[id].x=win[id].rx;win[id].y=win[id].ry;win[id].w=win[id].rw;win[id].h=win[id].rh;win[id].max=0;}redraw();
}
void beep(void){if(sound&&volume){ahn8_tone(0,0x9000,0,volume<<3);ahn8_delay_ms(24);ahn8_note_off(0);}}
int main(void){
 uint16_t k,p,old,t;px=82;py=182;sound=1;volume=12;name[0]='A';name[1]='H';name[2]='N';name[3]='-';name[4]='8';name[5]=0;active=255;
 init_video();open_window(WELCOME);open_window(DEMO);redraw();ahn8_video_mode(7);ready=1;old=0;t=0;
 while(!quit){
  k=ahn8_console_key();if(k){key_event(k);event_serial++;}
  p=ahn8_pad(0);if(p!=65535){
   if((p&0xF0)&&((uint16_t)(ahn8_millis()-t)>70)){t=ahn8_millis();
    if(p&AHN8_PAD_LEFT)move_pointer(px-4,py);if(p&AHN8_PAD_RIGHT)move_pointer(px+4,py);
    if(p&AHN8_PAD_UP)move_pointer(px,py-4);if(p&AHN8_PAD_DOWN)move_pointer(px,py+4);}
   if((p&AHN8_PAD_A)&&!(old&AHN8_PAD_A)){click();event_serial++;}old=p;
  }
 }
 ahn8_audio_stop();ahn8_text_reset();return 0;
}
