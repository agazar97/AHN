#include <ahn8.h>
/* Small native visual/audio demonstration; return to launcher on Start/Select. */
static uint8_t pattern[32]={
 0x11,0x22,0x33,0x44,0x11,0x22,0x33,0x44,0x22,0x33,0x44,0x11,0x22,0x33,0x44,0x11,
 0x33,0x44,0x11,0x22,0x33,0x44,0x11,0x22,0x44,0x11,0x22,0x33,0x44,0x11,0x22,0x33
};
int main(void)
{
    uint16_t x,y,phase=0,pad,previous=0,frame=0;
    ahn8_text_reset();
    ahn8_text_write(3,2,1,"C O L O R   L A B");
    ahn8_text_write(3,4,0,"REAL VDP TILE AND PALETTE DEMO");
    ahn8_text_write(3,24,1,"Z CHANGE COLORS AND PLAY TONE");
    ahn8_text_write(3,26,0,"ENTER OR TAB RETURN TO LAUNCHER");
    ahn8_vram_write(0x9600+128*32,pattern,32);
    for(y=7;y<22;y++)for(x=3;x<37;x++)ahn8_tile_set(x,y,128+3*512);
    ahn8_palette_set(49,0xF35);ahn8_palette_set(50,0x5FA);ahn8_palette_set(51,0x58F);ahn8_palette_set(52,0xFC5);
    while(ahn8_pad(0)&(AHN8_PAD_START|AHN8_PAD_SELECT|AHN8_PAD_A)){}
    (*(volatile uint8_t *)0x8000)=0x0A;
    for(;;)
    {
        ahn8_wait_vblank();pad=ahn8_pad(0);
        if(pad&(AHN8_PAD_START|AHN8_PAD_SELECT)){ahn8_audio_stop();return 0;}
        if((pad&AHN8_PAD_A)&&!(previous&AHN8_PAD_A))
        {
            phase=(phase+1)&3;ahn8_tone(0,0x58BF+(phase<<13),2,90);
            ahn8_palette_set(49,0xF35^(phase<<8));ahn8_palette_set(50,0x5FA^(phase<<4));
            ahn8_palette_set(51,0x58F^(phase<<9));ahn8_palette_set(52,0xFC5^phase);
        }
        if(!(pad&AHN8_PAD_A)&&(previous&AHN8_PAD_A))ahn8_note_off(0);
        previous=pad;frame++;
    }
}
