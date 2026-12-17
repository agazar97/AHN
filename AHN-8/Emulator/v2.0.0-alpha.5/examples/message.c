#include <stdint.h>

// Read the ASCII column at 8000 after Run.
void print_at(volatile char *dst, const char *src)
{
    while (*src)
        *dst++ = *src++;
    *dst = 0;
}

int main(void)
{
    volatile char *screen = (volatile char *)0x8000;
    print_at(screen, "Hello, AHN-8!");
    print_at(screen + 16, "Compiled from C");
    return screen[0];
}
