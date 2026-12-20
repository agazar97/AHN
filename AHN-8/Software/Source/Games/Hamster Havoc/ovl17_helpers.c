#include "state.h"
void add(uint8_t x,uint8_t y,uint8_t k){if(count<N){bx[count]=x;by[count]=y;kind[count]=k;alive[count]=1;count++;}}
void preview_clear(void){uint8_t i;for(i=10;i<34;i++)sprite(i,0,0,13,0,0);}
uint8_t hamster_art(uint8_t blink){if(hamster==1)return 26+blink;if(hamster==2)return 28+blink;return blink?14:15;}
