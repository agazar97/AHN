#include <stdint.h>

// Insertion sort. Inspect the 12 bytes starting at 8000.
uint8_t data[] = {42, 3, 97, 8, 8, 255, 0, 17, 128, 22, 1, 99};

void sort(uint8_t *p, int count)
{
    for (int i = 1; i < count; ++i) {
        uint8_t key = p[i];
        int j = i;
        while (j > 0 && p[j - 1] > key) {
            p[j] = p[j - 1];
            --j;
        }
        p[j] = key;
    }
}

int main(void)
{
    sort(data, sizeof(data));
    return data[11];
}
