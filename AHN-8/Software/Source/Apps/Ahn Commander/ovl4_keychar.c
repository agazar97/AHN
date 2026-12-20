#include "commander.h"
extern uint8_t shift_down;
uint8_t key_char(uint16_t k){
 const char *map="              `      q1   zsaw2  cxde43   vftr5  nbhgy6   mju78  ,kio09  ./l;p-   ' [=     ] \\";
 const char *upper="              ~      Q!   ZSAW@  CXDE$#   VFTR%  NBHGY^   MJU&*  <KIO)(  >?L:P_   \" {+     } |";
 if(k>=94 || (k!=41 && map[k]==32))return 0;
 return shift_down?upper[k]:map[k];
}
