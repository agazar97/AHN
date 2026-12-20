#include "state.h"
void physics(void){uint8_t i;int16_t x,y; if(flight){px+=vx;py+=vy;vy+=3;x=px>>4;y=py>>4;if(x<0||x>311||y>199){flight=0;settle=12;sprite(0,0,0,4,0,0);}else{if(y>=0)sprite(0,x,y,hamster_art((anim&4)!=0),1,0);for(i=0;i<count;i++){if(hit(x,y,i)){destroy(i);if(kind[i]!=24&&hamster!=2)vx=vx/2;vy=-vy/3;if(vx<8){flight=0;settle=12;sprite(0,0,0,4,0,0);}break;}}}}
 settle_step(); finish_step();}
