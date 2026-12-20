#include "state.h"
void number(uint8_t x,uint8_t y,uint16_t v,uint8_t digits){char b[6];uint8_t i;b[digits]=0;for(i=digits;i>0;i--){b[i-1]='0'+v%10;v=v/10;}text_at(x,y,b);}
