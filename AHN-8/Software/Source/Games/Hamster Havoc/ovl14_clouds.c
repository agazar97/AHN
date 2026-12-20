#include "game.h"
void clouds(uint8_t tick, uint16_t drift){uint8_t i,j;int x;for(i=0;i<3;i++){x=(int)((drift+i*107)%352)-16;for(j=0;j<3;j++){int xx=x+j*8;sprite(1+i*3+j,xx,40+i*13,12,(xx>=0&&xx<320)?1:0,0);}}}
