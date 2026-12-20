#include "state.h"
void animate(void){uint8_t i,pat;anim++;if((anim&3)==0){drift++;if(drift>=352)drift=0;clouds(anim,drift);}if((anim&7)==0){for(i=0;i<count;i++)if(alive[i]&&kind[i]==5){pat=(anim&16)?16:17;tile_at(bx[i],by[i],pat);}}if(!flight&&!settle&&!state)sprite(0,32,184,hamster_art((anim&31)<3),1,0);}
