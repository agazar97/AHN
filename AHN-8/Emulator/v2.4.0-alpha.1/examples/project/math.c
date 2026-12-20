#include <stdint.h>

uint16_t calls = 0;

static uint16_t multiply(uint16_t a, uint16_t b)
{
    return a * b;
}

uint16_t square(uint16_t x)
{
    ++calls;
    return multiply(x, x);
}
