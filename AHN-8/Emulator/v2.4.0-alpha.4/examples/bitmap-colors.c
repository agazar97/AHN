#include <stdint.h>
// Packed 4bpp bitmap: two pixels per byte, 160 bytes per scanline.
#define CTRL (*(volatile uint8_t *)0xF100)
#define STATUS (*(volatile uint8_t *)0xF101)
#define ADDRL (*(volatile uint8_t *)0xF104)
#define ADDRH (*(volatile uint8_t *)0xF105)
#define DATA (*(volatile uint8_t *)0xF106)
#define PALLO (*(volatile uint8_t *)0xF110)
#define PALHI (*(volatile uint8_t *)0xF111)
#define PALDATA (*(volatile uint8_t *)0xF112)
void wait_blank(void)
{
    while (STATUS & 1) {}
    while (!(STATUS & 1)) {}
}
int main(void)
{
    uint8_t i;
    uint8_t y;
    uint8_t x;
    uint8_t color;
    CTRL=0;
    PALLO=0; PALHI=0;
    for(i=0;i<16;++i) {
        PALDATA=(uint8_t)((i<<4)|(15-i));
        PALDATA=i;
    }
    ADDRL=0; ADDRH=0;
    for(y=0;y<240;++y) {
        for(x=0;x<20;++x) {
            color=(uint8_t)((x+(y>>4))&15);
            color=(uint8_t)((color<<4)|color);
            DATA=color; DATA=color; DATA=color; DATA=color;
            DATA=color; DATA=color; DATA=color; DATA=color;
        }
    }
    CTRL=3;
    wait_blank(); wait_blank();
    return 16;
}
