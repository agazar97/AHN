#include "commander.h"
static void clear(char *s,uint8_t n){uint8_t i;for(i=0;i<n;++i)s[i]=32;s[n]=0;}
static void append(char *s,const char *t,uint8_t pos,uint8_t max){uint8_t i=0;while(t[i]&&pos<max)s[pos++]=t[i++];}
void draw_status(void){
 char row[41],num[11],n[13];uint8_t i;uint32_t size;
 clear(row,40);
 if(marked[active]){decimal(marked[active],num);append(row,num,0,5);append(row,"TAGGED",5,15);decimal(marked_bytes[active],num);append(row,num,16,27);append(row,"BYTES",28,40);}
 else if(counts[active]&&!dir_result[active]&&!cache_read(active,cursor[active],entry)){
  display_name(entry,n);append(row,n,0,13);
  if(entry[11]&16)append(row,"DIR",14,40);
  else{decimal(get32(entry+28),num);append(row,num,14,25);}
  if(entry[11]&1)row[25]='R';if(entry[11]&2)row[26]='H';if(entry[11]&4)row[27]='S';if(entry[11]&32)row[28]='A';
  // compact FAT modification date: YYYY-MM-DD
  size=get16(entry+24);if(size){
   decimal(1980+(size>>9),num);append(row,num,30,34);row[34]='-';
   i=(size>>5)&15;row[35]=48+i/10;row[36]=48+i%10;row[37]='-';
   i=size&31;row[38]=48+i/10;row[39]=48+i%10;
  }
 }
 ahn8_text_write(0,26,0,row);
}
