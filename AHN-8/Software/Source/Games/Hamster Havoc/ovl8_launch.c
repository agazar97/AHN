#include "state.h"
void launch(void){if(!shots||flight||settle)return;preview_clear();preview_dirty=0;shots--;used=0;px=32*16;py=184*16;vx=24+power*7;vy=-(slopes[angle]*(power+3));flight=1;hud();sound(2,12);}
