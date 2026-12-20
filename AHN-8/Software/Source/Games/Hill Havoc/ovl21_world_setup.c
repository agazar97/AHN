#include "game.h"
extern void world0(void);extern void world1(void);extern void world2(void);extern void world3(void);
void environment_setup(void){gravity=3;terrain_grip=0;if(environment==0)world0();if(environment==1){world1();terrain_grip=-1;}if(environment==2){world2();terrain_grip=-1;gravity=4;}if(environment==3){world3();gravity=1;terrain_grip=2;}}
