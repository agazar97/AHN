#include "gui.h"
/* Compact foreground PS/2 set-2 decoder for the desktop's US keyboard shortcuts. */
uint8_t key_shift,key_release,key_extended,key_caps;
const uint8_t key_normal[128]={
0,0,0,0,0,0,0,0,0,0,0,0,0,0,'`',0,
0,0,0,0,0,'q','1',0,0,0,'z','s','a','w','2',0,
0,'c','x','d','e','4','3',0,0,' ','v','f','t','r','5',0,
0,'n','b','h','g','y','6',0,0,0,'m','j','u','7','8',0,
0,',','k','i','o','0','9',0,0,'.','/','l',';','p','-',0,
0,0,'\'',0,'[','=',0,0,0,0,0,']',0,'\\',0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
};
const char key_digits[9]="!@#$%^&*(";
