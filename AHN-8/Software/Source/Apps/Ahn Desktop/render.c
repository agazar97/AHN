#include "gui.h"
#define LO (*(volatile uint8_t*)0xF104)
#define HI (*(volatile uint8_t*)0xF105)
#define DATA (*(volatile uint8_t*)0xF106)
#define INC (*(volatile uint8_t*)0xF107)
extern const uint8_t font[1024];
int16_t cx0,cy0,cx1,cy1;
const uint8_t desktop_cursor[32]={0x11,0,0,0,0x12,0x10,0,0,0x12,0x21,0,0,0x12,0x22,0x10,0,0x12,0x22,0x21,0,0x12,0x11,0x10,0,0x11,0x01,0x20,0,0,0,0x11,0};
void move_pointer(int16_t x,int16_t y){
 if(x<0)x=0;if(x>318)x=318;if(y<0)y=0;if(y>239)y=239;
 px=x;py=y;ahn8_sprite_set(0,px,py,0x8000,1);
}

static void address(uint16_t a){LO=(uint8_t)a;HI=(uint8_t)(a>>8);}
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
 char copy[24];uint8_t i;for(i=0;i<23&&s[i];i++)copy[i]=s[i];copy[i]=0;
 bevel(x,y,w,15,0);if(selected)frame(x+2,y+2,w-4,11,BLUE);label(x+6,y+4,copy,INK,FACE);
}
void check(int16_t x,int16_t y,const char *s,uint8_t on,uint8_t selected,uint8_t radio){
 char copy[24];uint8_t i;for(i=0;i<23&&s[i];i++)copy[i]=s[i];copy[i]=0;
 bevel(x,y,12,11,1);if(on){if(radio)fill(x+4,y+3,4,5,BLUE);else label(x+4,y+2,"x",BLUE,FACE);}
 label(x+16,y+2,copy,selected?BLUE:INK,FACE);
}
