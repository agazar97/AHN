#include <stdint.h>
// A4, stereo pan, FM with 2:1 modulator, programmed through the guest bus.
void next_frame(void)
{
    while ((*(volatile uint8_t *)0xF101)&1) {}
    while (!((*(volatile uint8_t *)0xF101)&1)) {}
}
int main(void)
{
    uint8_t i;
    (*(volatile uint8_t *)0xF200)=1; (*(volatile uint8_t *)0xF201)=255; (*(volatile uint8_t *)0xF202)=0;
    (*(volatile uint8_t *)0xF210)=0xBF; (*(volatile uint8_t *)0xF211)=0x58; (*(volatile uint8_t *)0xF212)=2;
    (*(volatile uint8_t *)0xF215)=255; (*(volatile uint8_t *)0xF216)=128; (*(volatile uint8_t *)0xF217)=32;
    (*(volatile uint8_t *)0xF218)=52; (*(volatile uint8_t *)0xF21A)=1; (*(volatile uint8_t *)0xF21B)=12;
    (*(volatile uint8_t *)0xF21C)=30; (*(volatile uint8_t *)0xF21D)=12;
    (*(volatile uint8_t *)0xF21F)=1; (*(volatile uint8_t *)0xF220)=12; (*(volatile uint8_t *)0xF221)=170; (*(volatile uint8_t *)0xF222)=15;
    (*(volatile uint8_t *)0xF213)=3;
    for(i=0;i<60;++i) next_frame();
    (*(volatile uint8_t *)0xF213)=4;
    for(i=0;i<10;++i) next_frame();
    return (*(volatile uint8_t *)0xF203); // 0 once both envelopes finish.
}
