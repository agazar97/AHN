#include "gui.h"
#include <ahn8_fs.h>
extern Ahn8FsEntry items[7],folders[8];
extern uint8_t total,selected,depth,more;
extern uint16_t first;
extern uint16_t error,entry_count;
extern char edit_name[13],status_text[19];
void browser_paint(int16_t x,int16_t y,int16_t w,int16_t h){
 uint8_t i,j,v;uint16_t n;char text[18],hextext[5],info[19];(void)h;
 label(x+12,y+23,"SD CARD /",BLUE,FACE);
 if(depth)label(x+86,y+23,folders[depth-1].name,INK,FACE);
 if(error){
  n=error;for(i=0;i<4;i++){v=(n>>(12-i*4))&15;hextext[i]=v<10?'0'+v:'A'+v-10;}hextext[4]=0;
  label(x+12,y+43,"DISK ERROR",RED,FACE);label(x+12,y+56,hextext,INK,FACE);
  label(x+12,y+145,"R: Retry   Backspace: Up",INK,FACE);return;
 }
 for(i=0;i<7;i++){
  if(y+38+i*14>=cy1||y+51+i*14<=cy0)continue;
  j=i;
  fill(x+10,y+38+i*14,w-20,13,j==selected&&j<total?BLUE:FACE);
  if(j>=total)continue;
  text[0]=(items[j].attributes&AHN8_FS_DIRECTORY)?'>':' ';
  text[1]=' ';
  for(v=0;v<13&&items[j].name[v];v++)text[v+2]=items[j].name[v];
  text[v+2]=0;
  label(x+13,y+40+i*14,text,j==selected?WHITE:INK,j==selected?BLUE:FACE);
 }
 if(total){
  n=items[selected].size_low;
  info[0]=(items[selected].attributes&AHN8_FS_DIRECTORY)?'D':'F';info[1]=' ';
  for(i=0;i<4;i++){v=(n>>(12-i*4))&15;info[i+2]=v<10?'0'+v:'A'+v-10;}
  info[6]=' ';info[7]='#';n=first+selected+1;
  for(i=0;i<4;i++){v=(n>>(12-i*4))&15;info[8+i]=v<10?'0'+v:'A'+v-10;}
  info[12]=0;label(x+12,y+30,info,INK,FACE);
 }
 if(edit_mode){label(x+12,y+138,edit_mode==1?"New folder:":"Rename:",INK,FACE);label(x+96,y+138,edit_name,BLUE,FACE);}
 else if(confirm_delete)label(x+12,y+138,"Delete selected? Y / N",RED,FACE);
 else label(x+12,y+138,status_text,INK,FACE);
 label(x+12,y+150,"N New F2 Rename D Delete",INK,FACE);
 label(x+12,y+161,"C Copy X Move P Paste",INK,FACE);
}
