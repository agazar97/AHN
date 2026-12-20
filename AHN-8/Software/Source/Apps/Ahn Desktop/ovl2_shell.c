#include "gui.h"
static void icon(int16_t y,uint8_t kind,const char *s){
 fill(12,y,26,18,BLACK);fill(10,y-2,26,18,WHITE);fill(12,y,22,14,NAVY);
 if(kind==DISK){fill(16,y+2,14,6,FACE);fill(20,y+10,8,2,YELLOW);}
 if(kind==DEMO){fill(14,y+2,18,10,TEAL);fill(16,y+4,14,2,WHITE);}
 if(kind==ABOUT){label(20,y+3,"i",WHITE,NAVY);}
 label(42,y+4,s,WHITE,TEAL);
}
void paint_desktop(void){
 uint8_t i,j;int16_t x;
 fill(0,0,320,240,TEAL);bevel(0,0,320,16,0);
 label(8,4,"AHN",INK,FACE);label(48,4,"Window",INK,FACE);label(104,4,"Help",INK,FACE);
 label(218,4,"Desktop 0.3.0",INK,FACE);
 icon(144,DISK,"Disk");icon(170,DEMO,"GUI");icon(196,ABOUT,"About");
 bevel(0,224,320,16,0);
 label(6,228,"F1 Menu",INK,FACE);x=62;
 for(i=0;i<count&&i<4;i++){j=order[i];bevel(x,226,60,12,win[j].hidden);
 if(win[j].kind==WELCOME)label(x+4,228,"Welcome",INK,FACE);
 if(win[j].kind==DEMO)label(x+4,228,"GUI demo",INK,FACE);
 if(win[j].kind==DISK)label(x+4,228,"Disk",INK,FACE);
 if(win[j].kind==ABOUT)label(x+4,228,"About",INK,FACE);x+=64;}
}
void paint_popup(void){
 if(menu){
  if(menu==1){
   bevel(2,16,116,76,0);label(8,22,"1 GUI demo",INK,FACE);
   label(8,36,"2 Disk",INK,FACE);label(8,50,"3 About",INK,FACE);label(8,64,"4 Exit desktop",INK,FACE);
  }else if(menu==2){
   bevel(46,16,116,86,0);label(52,22,"1 Move",INK,FACE);label(52,36,"2 Resize",INK,FACE);
   label(52,50,"3 Minimize",INK,FACE);label(52,64,"4 Max / restore",INK,FACE);label(52,78,"5 Close",INK,FACE);
  }else{
   bevel(102,16,132,34,0);label(108,22,"1 About AHN Desktop",INK,FACE);label(108,36,"2 Keyboard help",INK,FACE);
  }
 }
 if(modal){
  fill(54,80,216,88,BLACK);bevel(50,76,216,88,0);fill(54,80,208,13,BLUE);
  label(60,83,modal==2?"Keyboard help":"AHN Desktop",WHITE,BLUE);
  if(modal==2){label(60,102,"Arrows move pointer",INK,FACE);label(60,113,"Enter click / Tab focus",INK,FACE);}
  else if(modal==3){label(60,102,"Session settings applied",INK,FACE);label(60,114,"Not saved to disk.",INK,FACE);}
  else{label(60,102,"Hello from AHN Desktop!",INK,FACE);label(60,114,name,INK,FACE);}
  button(130,140,56,"OK",1);
 }
}
