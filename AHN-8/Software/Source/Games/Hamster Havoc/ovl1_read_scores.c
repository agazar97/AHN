#include "state.h"
void read_scores(void){uint16_t h,n;uint8_t i;h=ahn8_file_open("HAVOC.SAV",AHN8_FILE_READ);if(!h)return;n=0;ahn8_file_read(h,savebuf,90,&n);ahn8_file_close(h);if(n!=90)return;for(i=0;i<30;i++){if(savebuf[i]<=3)ratings[i]=savebuf[i];best[i]=savebuf[30+i*2]+((uint16_t)savebuf[31+i*2]<<8);}}
void save_scores(void){uint16_t h;uint8_t i;for(i=0;i<30;i++){savebuf[i]=ratings[i];savebuf[30+i*2]=(uint8_t)best[i];savebuf[31+i*2]=(uint8_t)(best[i]>>8);}h=ahn8_file_open("HAVOC.SAV",AHN8_FILE_WRITE);if(h){ahn8_file_write(h,savebuf,90);ahn8_file_close(h);}}
