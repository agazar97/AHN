#include <math.h>

// This example deliberately uses multiple math families.
// Build with O2, O3, or Os to fit in the 28 KiB program ROM.
double angle = 0.5;
double sine, cosine, norm, logarithm, exponential;

int main(void)
{
    sine = sin(angle);
    cosine = cos(angle);
    norm = hypot(sine, cosine);
    logarithm = log(2.0 * angle);
    exponential = exp(angle);
    if (norm > 0.99999 && norm < 1.00001 &&
        logarithm == 0.0 && exponential > 1.64 && exponential < 1.65)
        return 42;
    return 1;
}
