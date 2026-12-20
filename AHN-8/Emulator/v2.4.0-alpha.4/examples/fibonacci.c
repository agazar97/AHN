#include <stdint.h>

// First 12 terms appear at 0x8000.
// RP0 holds the last term on return.
uint8_t terms[12];

int main(void)
{
    int a = 0, b = 1;

    for (int i = 0; i < 12; ++i) {
        terms[i] = a;
        int next = a + b;
        a = b;
        b = next;
    }

    return terms[11];
}
