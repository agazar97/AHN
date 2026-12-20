#include <stdint.h>

// Select Computer in Studio before running this example.
// Inspect 8000 (summary) and physical expansion banks 05 and 06.
#define BANK (*(volatile uint8_t *)0xF000)
#define MAP (*(volatile uint8_t *)0xF001)
#define COUNT_LO (*(volatile uint8_t *)0xF002)
#define WINDOW (*(volatile uint8_t *)0xE123)

uint8_t result[6];

int main(void)
{
    result[0] = COUNT_LO;
    BANK = 5;
    WINDOW = 0x5A;
    BANK = 6;
    result[1] = WINDOW;
    WINDOW = 0xA6;
    BANK = 5;
    result[2] = WINDOW;
    BANK = 6;
    result[3] = WINDOW;
    BANK = 0x80;
    WINDOW = 0x99;
    result[4] = WINDOW;
    BANK = 5;
    result[5] = WINDOW;
    return result[2] + result[3]; // 256 in Computer profile.
}
