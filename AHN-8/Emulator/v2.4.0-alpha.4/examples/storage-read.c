#include <stdint.h>
#define CMD (*(volatile uint8_t *)0xF500)
#define STATUS (*(volatile uint8_t *)0xF501)
#define ERROR (*(volatile uint8_t *)0xF503)
#define LBA0 (*(volatile uint8_t *)0xF504)
#define LBA1 (*(volatile uint8_t *)0xF505)
#define LBA2 (*(volatile uint8_t *)0xF506)
#define LBA3 (*(volatile uint8_t *)0xF507)
// Read only: returns sector zero checksum (0..255), or a negative error.
uint8_t wait_done(void) { while (STATUS & 1) {} return STATUS; }
int main(void)
{
    uint16_t i;
    uint8_t sum=0;
    volatile uint8_t *sector=(volatile uint8_t *)0xF600;
    CMD=1;
    if (wait_done() & 8) return -ERROR;
    LBA0=0; LBA1=0; LBA2=0; LBA3=0;
    CMD=2;
    if (wait_done() & 8) return -ERROR;
    for (i=0;i<512;++i) sum=(uint8_t)(sum+sector[i]);
    return sum;
}
