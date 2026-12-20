#include "commander.h"
extern uint8_t shift_down;
uint8_t key_char(uint16_t k){
 const char *map="              `      q1   zsaw2  cxde43   vftr5  nbhgy6   mju78  ,kio09  ./l;p-   ' [=     ] \\";
 const char *upper="              ~      Q!   ZSAW@  CXDE$#   VFTR%  NBHGY^   MJU&*  <KIO)(  >?L:P_   \" {+     } |";
 if(k>=94 || (k!=41 && map[k]==32))return 0;
 return shift_down?upper[k]:map[k];
}
static uint8_t letter(uint16_t k){
 uint8_t c=key_char(k);if(c>=97 && c<=122)c-=32;
 if((c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='-'||c=='_')return c;
 return 0;
}
uint8_t askname(uint8_t rename,uint8_t *raw){
 char text[13];uint8_t n=0,i,j,base,ext,c;uint16_t k;
 for(i=0;i<11;++i)raw[i]=32;
 text[0]=0;
 if(rename==1){display_name(selected,text);while(text[n])++n;}
 ahn8_text_write(3,10,1,"                                  ");
 ahn8_text_write(3,11,1,rename==1?"          RENAME ENTRY            ":rename==2?"          NEW TEXT FILE            ":"          MAKE DIRECTORY          ");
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
uint8_t query(char *out,uint8_t max,const char *label){
 uint8_t n=0,c;uint16_t k;out[0]=0;
 ahn8_text_write(0,27,1,"                                        ");ahn8_text_write(0,27,1,label);
 while(1){
  ahn8_text_write(0,28,0,"                                        ");ahn8_text_write(0,28,0,out);
  k=key_wait();if(k==118)return 0;if(k==90)return n!=0;
  if(k==102){if(n)out[--n]=0;}else{c=key_char(k);if(c&&n<max){out[n++]=c;out[n]=0;}}
 }
}
