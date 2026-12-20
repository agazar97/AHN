#include "commander.h"
static void clear(char *s,uint8_t n){uint8_t i;for(i=0;i<n;++i)s[i]=32;s[n]=0;}
static void append(char *s,const char *t,uint8_t pos,uint8_t max){uint8_t i=0;while(t[i]&&pos<max)s[pos++]=t[i++];}
static void panel_path(uint8_t p,char *s){
 uint8_t d,i,j=0;char *n;char full[209];
 full[j++]=47;
 for(d=1;d<=depth[p];++d){
  n=path_names+((uint16_t)p*16+d)*13;
  for(i=0;n[i];++i)full[j++]=n[i];
  if(d<depth[p])full[j++]=47;
 }
 full[j]=0;
 if(j>18){s[0]='.';s[1]='.';append(s,full+j-16,2,18);}else append(s,full,0,18);
}
void draw_panel(uint8_t p){
 uint8_t x=p*20,y,j,n;uint16_t i;char line[19],name[13],num[11];uint32_t size;
 clear(line,18);panel_path(p,line);ahn8_text_write(x+1,2,p==active?1:0,line);
 clear(line,18);append(line,"NAME         SIZE",0,18);ahn8_text_write(x+1,3,2,line);
 for(y=0;y<20;++y){
  clear(line,18);i=top[p]+y;
  if(!dir_result[p] && i<counts[p] && !cache_read(p,i,entry)){
   line[0]=entry[12]?'*':' ';
   display_name(entry,name);append(line,name,1,13);
   if(entry[11]&16)append(line," DIR",14,18);
   else{
    size=get32(entry+28);
    if(size>=10000){size=(size+1023)>>10;decimal(size,num);n=0;while(num[n])++n;if(n>4)append(line," BIG",14,18);else{append(line,num,17-n,17);line[17]='K';}}
    else{decimal(size,num);n=0;while(num[n])++n;append(line,num,18-n,18);}
   }
  }
  ahn8_text_write(x+1,y+4,(!dir_result[p] && i<counts[p] && i==cursor[p] && p==active)?1:0,line);
 }
 clear(line,18);
 if(dir_result[p])append(line,"DIRECTORY ERROR",0,18);
 else{decimal(counts[p],num);append(line,num,0,18);append(line,"ENT",4,18);if(limited[p])line[3]='+';decimal(marked[p],num);append(line,num,9,18);append(line,"TAG",14,18);}
 ahn8_text_write(x+1,24,2,line);
}
