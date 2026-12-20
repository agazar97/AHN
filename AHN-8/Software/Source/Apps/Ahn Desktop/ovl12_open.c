#include "gui.h"
void raise_window(uint8_t id){
 uint8_t i,j,prev;prev=active;if(id>=8||!win[id].kind)return;
 for(i=0;i<count;i++)if(order[i]==id)break;
 for(j=i;j+1<count;j++)order[j]=order[j+1];order[count-1]=id;
 win[id].hidden=0;active=id;focus=0;editing=0;if(ready&&prev<8&&prev!=id)dirty_window(prev);
}
void open_window(uint8_t kind){
 uint8_t i,prev;prev=active;for(i=0;i<8;i++)if(win[i].kind==kind){raise_window(i);dirty_window(i);dirty_taskbar();return;}
 for(i=0;i<8;i++)if(!win[i].kind)break;if(i==8)return;
 win[i].kind=kind;win[i].hidden=0;win[i].max=0;
 win[i].x=14;win[i].y=26;win[i].w=192;win[i].h=112;
 if(kind==DEMO){win[i].x=96;win[i].y=48;win[i].w=214;win[i].h=166;}
 if(kind==DISK){win[i].x=48;win[i].y=34;win[i].w=216;win[i].h=174;browser_open();}
 if(kind==ABOUT){win[i].x=60;win[i].y=66;win[i].w=212;win[i].h=108;}
 order[count++]=i;active=i;focus=editing=0;if(ready){if(prev<8)dirty_window(prev);dirty_window(i);dirty_taskbar();}
}
