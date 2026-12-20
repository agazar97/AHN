#include "state.h"
void render(void){uint8_t i,pat,bx,by;uint16_t v;int x;pat=8;if(!grounded)pat=16;else if(vx>40||vx< -40)pat=4;else if(vx&&(tick&4))pat=12;sprite(0,(px>>4)-camera,py>>4,pat,invuln&&(tick&2)?0:3,face?32:0);for(i=0;i<8;i++){x=ex[i]-camera;if(i%3==2)pat=(tick&8)?26:27;else pat=(tick&4)?29+(i&1):20+(i&1);sprite(i+1,x,ey[i],pat,enemy_alive[i]&&x>=-8&&x<320,0);}sprite(11,(px>>4)-camera+4,(py>>4)-8-(tick&4?1:0),22,powered?1:0,0);sprite(10,944-camera,184,23,camera>624,0);
if((tick&7)==0)for(i=0;i<8;i++){bx=platforms[level][i]+2;by=heights[level][i];x=(int)bx*8-(int)camera;if(x>=-8&&x<320){if(!broken[bx/8])tile_at(bx&63,by-3,(tick&8)?0:28);if(coin_tile(bx,by-1))tile_at(bx&63,by-1,(tick&8)?1:3);}}
/* Fixed-position HUD sprites: the world tile map is horizontally scrolled. */
for(i=0;i<3;i++)sprite(12+i,8+i*8,3,32+"PTS"[i]-'A',1,0);
v=score;for(i=0;i<5;i++){sprite(19-i,40+(4-i)*8,3,58+(v%10),1,0);v/=10;}
for(i=0;i<4;i++)sprite(20+i,185+i*8,3,32+"LIFE"[i]-'A',1,0);
sprite(24,225,3,58+lives,1,0);
sprite(25,264,3,43,1,0);sprite(26,272,3,53,1,0);
sprite(27,288,3,58+level+1,1,0);
}
