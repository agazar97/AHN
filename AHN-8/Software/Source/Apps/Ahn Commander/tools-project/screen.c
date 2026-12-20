#include "commander.h"
extern char viewer_row[41];
void screen_clear(void){uint8_t y;for(y=0;y<40;++y)viewer_row[y]=32;viewer_row[40]=0;for(y=0;y<30;++y)ahn8_text_write(0,y,0,viewer_row);}
