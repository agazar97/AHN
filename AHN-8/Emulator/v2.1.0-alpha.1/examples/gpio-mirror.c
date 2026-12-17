#include <stdint.h>
#define GPIO_IN (*(volatile uint8_t *)0xF800)
#define GPIO_OUT (*(volatile uint8_t *)0xF801)
#define GPIO_DIR (*(volatile uint8_t *)0xF802)
// Four switches drive four LED outputs. Pause to stop the demo.
int main(void)
{
    GPIO_OUT=0;
    GPIO_DIR=0xF0;
    while (1) GPIO_OUT=(uint8_t)((GPIO_IN&15)<<4);
    return 0;
}
