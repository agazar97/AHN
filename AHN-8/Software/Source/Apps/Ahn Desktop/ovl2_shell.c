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
 fill(0,0,320,240,TEAL);if(cy0<16){bevel(0,0,320,16,0);
 label(8,4,"AHN",INK,FACE);label(48,4,"Window",INK,FACE);label(104,4,"Help",INK,FACE);
 label(218,4,"Desktop 0.8.2.1",INK,FACE);}
 if(cx0<94){if(cy0<162&&cy1>142)icon(144,DISK,"Disk");if(cy0<188&&cy1>168)icon(170,DEMO,"GUI");if(cy0<214&&cy1>194)icon(196,ABOUT,"About");}
 if(cy1<=224)return;
 bevel(0,224,320,16,0);
 label(6,228,"F1 Menu",INK,FACE);x=62;
 for(i=0;i<count&&i<4;i++){j=order[i];bevel(x,226,60,12,win[j].hidden);
 if(win[j].kind==WELCOME)label(x+4,228,"Welcome",INK,FACE);
 if(win[j].kind==DEMO)label(x+4,228,"GUI demo",INK,FACE);
 if(win[j].kind==DISK)label(x+4,228,"Disk",INK,FACE);
 if(win[j].kind==ABOUT)label(x+4,228,"About",INK,FACE);x+=64;}
}
