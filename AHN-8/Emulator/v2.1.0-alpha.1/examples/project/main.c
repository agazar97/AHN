#include <stdint.h>

extern uint16_t calls;
uint16_t square(uint16_t x);

uint16_t result[5];

int main(void)
{
    for (uint16_t i = 0; i < 5; ++i) {
        result[i] = square(i + 1);
    }
    return result[4] + calls;
}
