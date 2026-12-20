#include "commander.h"
uint8_t mailbox_mode;
void mailbox_clear(void){uint8_t z=0;ahn8_bank_write(30,0,&z,1);}
