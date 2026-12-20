#include "gui.h"
void paint_content(uint8_t kind,int16_t x,int16_t y,int16_t w,int16_t h){
 uint8_t f;char pos[8];f=active<8&&win[active].kind==kind?focus:255;
 if(kind==WELCOME){
  label(x+12,y+25,"AHN DESKTOP",BLUE,FACE);
  label(x+12,y+40,"Your 8-bit workspace.",INK,FACE);
  label(x+12,y+54,"F1 Menu  Tab Focus",INK,FACE);
  label(x+12,y+66,"Arrows + Enter: pointer",INK,FACE);
  button(x+12,y+84,78,"About",0);return;
 }
 if(kind==DEMO){
  label(x+10,y+23,"Name",INK,FACE);
  bevel(x+50,y+20,w-64,15,1);label(x+54,y+24,name,INK,FACE);
  if(f==0)frame(x+52,y+22,w-68,11,BLUE);
  check(x+12,y+42,"Sound enabled",sound,f==1,0);
  label(x+12,y+62,"Theme",INK,FACE);
  check(x+58,y+60,"Classic",!dark,f==2,1);check(x+130,y+60,"Dark",dark,f==3,1);
  label(x+12,y+82,"Volume",INK,FACE);slider(x+64,y+79,90,volume,f==4);
  label(x+162,y+82,volume==0?"Mute":"Level",INK,FACE);
  label(x+12,y+102,"Scroll",INK,FACE);slider(x+64,y+99,90,scroll,f==5);
  pos[0]='I';pos[1]='t';pos[2]='e';pos[3]='m';pos[4]=' ';pos[5]=scroll<9?'0':'1';pos[6]='0'+(scroll<9?scroll+1:scroll-9);pos[7]=0;label(x+158,y+102,pos,INK,FACE);
  button(x+10,y+120,66,"Message",f==6);
  button(x+80,y+120,62,"Apply",f==7);
  button(x+146,y+120,58,"Close",f==8);
  label(x+12,y+145,editing?"Editing: Enter done":"Tab / Space: controls",INK,FACE);return;
 }
 if(kind==DISK){
  label(x+12,y+26,"SD disk workspace",BLUE,FACE);
  label(x+12,y+42,"File browser planned.",INK,FACE);
  label(x+12,y+56,"Use AHN Commander",INK,FACE);
  label(x+12,y+68,"for disk operations.",INK,FACE);return;
 }
 label(x+12,y+26,"AHN Desktop v0.3.0",BLUE,FACE);
 label(x+12,y+42,"Native A8X2 application",INK,FACE);
 label(x+12,y+56,"320 x 240 / 16 colors",INK,FACE);
 label(x+12,y+70,"AHN-8 GUI toolkit",INK,FACE);
}
