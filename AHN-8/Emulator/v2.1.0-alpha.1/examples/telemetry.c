#include <stdint.h>

typedef enum Command {
    STORE = 1, ACCUMULATE, CLEAR
} Command;

typedef struct Sample {
    uint8_t channel;
    int16_t reading;
} Sample;

Sample samples[3] = {{0, 12}, {1, -3}, {0, 20}};
int16_t history[2][3] = {{1, 2, 3}, {4, 5, 6}};
int16_t totals[2];

void dispatch(Command cmd, const Sample *s)
{
    switch (cmd) {
        case STORE:
            history[s->channel][0] = s->reading;
            break;
        case ACCUMULATE:
            totals[s->channel] += s->reading;
            break;
        case CLEAR:
            totals[s->channel] = 0;
            break;
        default:
            break;
    }
}

int main(void)
{
    for (Sample *p = samples; p != samples + 3; ++p) {
        dispatch(STORE, p);
        dispatch(ACCUMULATE, p);
    }
    Sample last = samples[2];
    return totals[0] + totals[1] + last.reading;
}
