#include <stdint.h>

// Genuine AHN-8 arithmetic, not host-side computation.
uint32_t score = 100000UL;
uint64_t total = 10000000000ULL;
int64_t debt = -5000000000LL;
uint64_t average;
uint64_t flags;

struct Statistics {
    uint32_t samples;
    uint64_t accumulated;
    int64_t difference;
};
struct Statistics stats;

uint64_t product(uint32_t a, uint32_t b)
{
    return (uint64_t)a * b;
}
int main(void)
{
    total += product(score, 50000UL);
    average = total / 3ULL;
    flags = (uint64_t)score << 32;
    debt /= 2LL;
    stats.samples = score;
    stats.accumulated = total;
    stats.difference = debt;
    if (total == 15000000000ULL &&
        average == 5000000000ULL &&
        debt == -2500000000LL)
        return 42;
    return 1;
}
