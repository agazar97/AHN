#include "commander.h"
uint16_t fat_raw(uint32_t c,uint32_t *next);
uint16_t free_bytes(uint32_t *out){
 uint32_t c,n,free=0;uint16_t r;
 for(c=3;c<=last_cluster;++c){r=fat_raw(c,&n);if(r)return r;if(!n)++free;if(!(c&127)&&key_poll()==118)return ERR_CANCEL;}
 *out=free<<9;return 0;
}
