#include "commander.h"
static uint8_t letter(uint16_t k){
 // scan set 2, no overlay globals (embedded literals are in code).
 if(k==28)return 'A';if(k==50)return 'B';if(k==33)return 'C';if(k==35)return 'D';if(k==36)return 'E';if(k==43)return 'F';if(k==52)return 'G';if(k==51)return 'H';if(k==67)return 'I';if(k==59)return 'J';if(k==66)return 'K';if(k==75)return 'L';if(k==58)return 'M';if(k==49)return 'N';if(k==68)return 'O';if(k==77)return 'P';if(k==21)return 'Q';if(k==45)return 'R';if(k==27)return 'S';if(k==44)return 'T';if(k==60)return 'U';if(k==42)return 'V';if(k==29)return 'W';if(k==34)return 'X';if(k==53)return 'Y';if(k==26)return 'Z';
 if(k==69)return '0';if(k==22)return '1';if(k==30)return '2';if(k==38)return '3';if(k==37)return '4';if(k==46)return '5';if(k==54)return '6';if(k==61)return '7';if(k==62)return '8';if(k==70)return '9';if(k==78)return '-';return 0;
}
uint8_t askname(uint8_t rename,uint8_t *raw){
 char text[13];uint8_t n=0,i,j,base,ext,c;uint16_t k;
 for(i=0;i<11;++i)raw[i]=32;
 text[0]=0;
 if(rename){display_name(selected,text);while(text[n])++n;}
 ahn8_text_write(3,10,1,"                                  ");
 ahn8_text_write(3,11,1,rename?"          RENAME ENTRY            ":"          MAKE DIRECTORY          ");
 ahn8_text_write(3,12,1,"  Short name (8.3), ENTER/ESC     ");
 while(1){
  ahn8_text_write(6,13,0,"                ");ahn8_text_write(6,13,0,text);
  k=key_wait();if(k==118)return 0;
  if(k==102 && n){text[--n]=0;continue;}
  base=0;ext=0;
  for(i=0;i<n;++i){if(text[i]==46){ext=1;break;}++base;}
  if(k==90 && base && (!ext || n>base+1))break;
  c=letter(k);if(k==73 && rename && base && !ext)c=46;
  if(c && n<12 && ((!ext && (base<8 || c==46)) || (ext && n-base<4 && c!=46))){text[n++]=c;text[n]=0;}
 }
 j=0;for(i=0;i<n;++i){if(text[i]==46){j=8;continue;}raw[j++]=text[i];}
 return 1;
}
uint8_t confirm(const char *title,const uint8_t *e){
 char n[13];uint16_t k;
 ahn8_text_write(3,10,1,"                                  ");
 ahn8_text_write(3,11,1,"                                  ");ahn8_text_write(5,11,1,title);
 ahn8_text_write(3,12,1,"                                  ");if(e){display_name(e,n);ahn8_text_write(5,12,1,n);}
 ahn8_text_write(3,13,1,"        Y Confirm  N/ESC Cancel   ");
 do{k=key_wait();}while(k!=53 && k!=49 && k!=118);
 return k==53;
}
