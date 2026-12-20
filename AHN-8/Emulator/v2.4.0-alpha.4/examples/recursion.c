#include <stdint.h>

// Use a breakpoint inside factorial to inspect nested calls.
// 6! = 720. The result appears as D0 02 at 8000.
uint16_t answer;

uint16_t factorial(uint16_t n)
{
    if (n <= 1)
        return 1;
    return n * factorial(n - 1);
}

int main(void)
{
    answer = factorial(6);
    return answer;
}
