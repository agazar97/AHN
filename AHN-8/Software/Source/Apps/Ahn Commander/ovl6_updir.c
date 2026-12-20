#include "commander.h"
void updir(void){
 if(depth[active]){paths[(uint16_t)active*16+depth[active]]=0;--depth[active];refresh(active);}
}
