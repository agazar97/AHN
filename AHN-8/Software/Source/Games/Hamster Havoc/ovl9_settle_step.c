#include "state.h"
void settle_step(void){uint8_t i; if(flight||settle){uint8_t row,moved; moved=0;
 for(row=24;row>3;row--){for(i=0;i<count;i++)if(alive[i]&&by[i]==row&&!occupied(bx[i],by[i]+1)){
 tile_at(bx[i],by[i],0);by[i]++;moved=1;fall_age[i]++;
 if(kind[i]==5&&by[i]==25){destroy(i);}else tile_at(bx[i],by[i],kind[i]);
 }}
 for(i=0;i<count;i++)if(alive[i]&&fall_age[i]&&(by[i]==25||occupied(bx[i],by[i]+1))){
 if(fall_age[i]>=2){burst(bx[i]*8,by[i]*8,kind[i]);sound(2,3);if(kind[i]==24||(kind[i]==2&&fall_age[i]>=3)||kind[i]==25)destroy(i);}
 fall_age[i]=0;}
 if(!flight&&settle){if(moved)settle=12;else settle--;if(!settle)preview_dirty=1;}}

}
