#include "commander.h"
extern const char cfgname[12];
void load_settings(void){
 uint32_t cl;uint16_t pos;uint8_t lfn;
 if(find_entry(2,(const uint8_t *)cfgname,&cl,&pos,&lfn))return;
 if(read_cluster(cl))return;
 if(get32(sector+pos+28)!=6)return;cl=entry_cluster(sector+pos);
 if(cl<3||read_cluster(cl))return;
 if(sector[0]!='C'||sector[1]!='9'||sector[2]>1||sector[3]>3||sector[4]>3||sector[5]!=(sector[2]^sector[3]^sector[4]^0xA5))return;
 active=sector[2];sort_mode[0]=sector[3];sort_mode[1]=sector[4];
}
