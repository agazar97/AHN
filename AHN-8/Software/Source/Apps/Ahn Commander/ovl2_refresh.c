#include "commander.h"
void refresh(uint8_t p){cursor[p]=0;top[p]=0;dir_result[p]=dir_read(p,current(p));}
