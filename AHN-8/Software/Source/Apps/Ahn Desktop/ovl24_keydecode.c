#include "gui.h"
extern uint8_t key_shift,key_release,key_extended,key_caps;
extern const uint8_t key_normal[128];
extern const char key_digits[9];
uint16_t desktop_key(void){
 uint16_t c,v;
 for(;;){
  c=ahn8_key();if(c==AHN8_EMPTY)return 0;
  if(c==0xE0){key_extended=1;continue;}
  if(c==0xF0){key_release=1;continue;}
  if(key_extended){key_extended=0;if(key_release){key_release=0;continue;}
   if(c==0x6B)return AHN8_KEY_LEFT;if(c==0x74)return AHN8_KEY_RIGHT;
   if(c==0x75)return AHN8_KEY_UP;if(c==0x72)return AHN8_KEY_DOWN;
   if(c==0x5A)return 10;continue;}
  if(c==0x12||c==0x59){if(key_release)key_shift=0;else key_shift=1;key_release=0;continue;}
  if(key_release){key_release=0;continue;}
  if(c==0x58){key_caps=!key_caps;continue;}
  if(c==0x05)return AHN8_KEY_F1;if(c==0x06)return AHN8_KEY_F2;if(c==0x04)return AHN8_KEY_F3;
  if(c==0x0D)return 9;if(c==0x5A)return 10;if(c==0x66)return 8;if(c==0x76)return 27;
  if(c>=128)continue;v=key_normal[c];
  if(v>='a'&&v<='z'){if(key_shift!=key_caps)v-=32;}
  else if(key_shift){
   if(v>='1'&&v<='9'){v=key_digits[v-'1'];}
   else if(v=='0')v=')';else if(v=='-')v='_';else if(v=='=')v='+';
   else if(v=='[')v='{';else if(v==']')v='}';else if(v==';')v=':';
   else if(v==',')v='<';else if(v=='.')v='>';else if(v=='/')v='?';
  }
  if(v)return v;
 }
}
