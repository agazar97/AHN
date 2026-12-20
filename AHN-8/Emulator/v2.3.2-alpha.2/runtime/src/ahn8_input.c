#include <ahn8_input.h>
static uint8_t extended,release,skip,mods;
uint16_t ahn8_input_poll(Ahn8KeyEvent *event)
{
    uint16_t c,scan;uint8_t bit;
    for(;;)
    {
        c=ahn8_key();if(c==AHN8_EMPTY)return 0;
        if(skip){skip--;continue;}
        if(c==0xE1){skip=7;extended=0;release=0;continue;}
        if(c==0xE0){extended=1;continue;}
        if(c==0xF0){release=1;continue;}
        scan=c|(extended?0x100:0);bit=0;
        if(scan==0x12)bit=1;if(scan==0x59)bit=2;
        if(scan==0x14)bit=4;if(scan==0x114)bit=8;
        if(scan==0x11)bit=16;if(scan==0x111)bit=32;
        if(release)mods=mods&~bit;else mods=mods|bit;
        event->scan=scan;event->pressed=!release;
        event->modifiers=(mods&3?1:0)|(mods&12?2:0)|(mods&48?4:0);
        extended=release=0;return 1;
    }
}
uint16_t ahn8_input_gamepad(uint16_t index){return ahn8_pad(index);}
