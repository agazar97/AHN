#include <stdint.h>

// Select O0, O1, O2, O3 or Os, rebuild, and inspect Stats after Run.
uint16_t checksum;
uint64_t state = 0x123456789ABCDEF0ULL;
uint16_t iterations = 120;

static uint16_t unused_helper(uint16_t x)
{
    // O2/O3/Os may remove this unreferenced private function.
    return (x * 37 + 19) / 7;
}

int main(void)
{
    for (uint16_t i = 0; i < iterations; ++i)
    {
        checksum = (checksum + i * 9 + i * 17 + (i + 4096) % 256) & 65535u;
        state = (state << 8) ^ ((uint64_t)checksum << 32) ^ (state >> 13);
    }
    if (checksum == 61708u && state == 0x556961E8737D8755ULL)
        return 42;
    return 1;
}
