#include "commander.h"
void display_name(const uint8_t *e,char *name){
 uint8_t i,j=0;
 for(i=0;i<8;++i)if(e[i]!=32)name[j++]=e[i];
 if(e[8]!=32){name[j++]=46;for(i=8;i<11;++i)if(e[i]!=32)name[j++]=e[i];}
 name[j]=0;
}
