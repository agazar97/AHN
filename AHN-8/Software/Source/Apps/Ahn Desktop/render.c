#include "gui.h"
#define LO (*(volatile uint8_t*)0xF104)
#define HI (*(volatile uint8_t*)0xF105)
#define DATA (*(volatile uint8_t*)0xF106)
#define INC (*(volatile uint8_t*)0xF107)
extern const uint8_t font[1024];
void span_write(uint16_t address,uint16_t count,uint16_t value);
int16_t cx0,cy0,cx1,cy1;
static void address(uint16_t a){LO=(uint8_t)a;HI=(uint8_t)(a>>8);}
void clip(int16_t x,int16_t y,int16_t w,int16_t h){
 cx0=x<0?0:x;cy0=y<0?0:y;cx1=x+w>320?320:x+w;cy1=y+h>240?240:y+h;
}
void fill(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c){
 int16_t r,b,j,n;uint16_t pos;uint8_t v;
 r=x+w;b=y+h;if(x<cx0)x=cx0;if(y<cy0)y=cy0;if(r>cx1)r=cx1;if(b>cy1)b=cy1;
 if(r<=x||b<=y)return;
 // Toolkit uses even X coordinates and widths; all writes are complete packed bytes.
 v=c|(c<<4);n=(r-x)>>1;if(!n)return;pos=(uint16_t)y*160+(x>>1);INC=1;
 for(j=y;j<b;j++){span_write(pos,n,v);pos+=160;}
}
void frame(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c){
 fill(x,y,w,1,c);fill(x,y+h-1,w,1,c);fill(x,y,2,h,c);fill(x+w-2,y,2,h,c);
}
void bevel(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t down){
 uint8_t a,b;a=down?SHADE:LIGHT;b=down?LIGHT:SHADE;
 fill(x,y,w,h,FACE);fill(x,y,w,1,a);fill(x,y,2,h,a);fill(x+w-2,y,2,h,b);fill(x,y+h-1,w,1,b);
}
void label(int16_t x,int16_t y,const char *s,uint8_t fg,uint8_t bg){
 uint8_t c,b,row,a,v,j;uint16_t base,pos;int16_t xx,yy;
 if(y+8<=cy0||y>=cy1)return;
 INC=1;
 while(*s&&x<cx1){
  c=(uint8_t)*s++;if(c>127)c='?';base=(uint16_t)c<<3;
  if(x+6>cx0){for(row=0;row<8;row++){
   yy=y+row;if(yy<cy0||yy>=cy1)continue;
   b=font[base+row];pos=(uint16_t)yy*160+(x>>1);
   for(j=0;j<3;j++){xx=x+(j<<1);if(xx>=cx0&&xx<cx1){
    a=(b&64)?fg:bg;v=(b&32)?fg:bg;address(pos+j);DATA=(a<<4)|v;
   }b<<=2;}
  }}
  x+=6;
 }
}
void button(int16_t x,int16_t y,int16_t w,const char *s,uint8_t selected){
 bevel(x,y,w,15,0);if(selected)frame(x+2,y+2,w-4,11,BLUE);label(x+6,y+4,s,INK,FACE);
}
void check(int16_t x,int16_t y,const char *s,uint8_t on,uint8_t selected,uint8_t radio){
 bevel(x,y,12,11,1);if(on){if(radio)fill(x+4,y+3,4,5,BLUE);else label(x+4,y+2,"x",BLUE,FACE);}
 label(x+16,y+2,s,selected?BLUE:INK,FACE);
}
void slider(int16_t x,int16_t y,int16_t w,uint8_t val,uint8_t selected){
 fill(x,y+5,w,3,SHADE);fill(x,y+8,w,1,LIGHT);bevel(x+((uint16_t)val<<2),y,10,13,0);if(selected)frame(x,y,w,13,BLUE);
}
void set_theme(void){
 ahn8_palette_set(0,0x111);ahn8_palette_set(1,0xFFF);ahn8_palette_set(2,dark?0x445:0xBBC);
 ahn8_palette_set(3,dark?0x223:0x667);ahn8_palette_set(4,dark?0x778:0xEEF);
 ahn8_palette_set(5,dark?0x123:0x077);ahn8_palette_set(6,dark?0x9CF:0x036);
 ahn8_palette_set(7,0x124);ahn8_palette_set(8,0xFC5);ahn8_palette_set(9,0x3B8);
 ahn8_palette_set(10,dark?0xFFF:0x112);ahn8_palette_set(11,0xC44);
}
static const uint8_t cursor[32]={0x11,0,0,0,0x12,0x10,0,0,0x12,0x21,0,0,0x12,0x22,0x10,0,0x12,0x22,0x21,0,0x12,0x11,0x10,0,0x11,0x01,0x20,0,0,0,0x11,0};
void init_video(void){
 uint8_t i;ahn8_video_mode(0);set_theme();
 (*(volatile uint8_t*)0xF10C)=0;
 for(i=0;i<64;i++)ahn8_sprite_set(i,0,0,0,0);
 ahn8_vram_write(0x9600,cursor,32);ahn8_sprite_set(0,px,py,0x8000,1);
}
void move_pointer(int16_t x,int16_t y){
 if(x<0)x=0;if(x>318)x=318;if(y<0)y=0;if(y>239)y=239;
 px=x;py=y;ahn8_sprite_set(0,px,py,0x8000,1);
}
