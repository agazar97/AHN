#include "packet.h"
#include <stdlib.h>

Packet last;

int main(void)
{
    Packet *p = calloc(1, sizeof(Packet));
    if (!p) return -1;
    fill_packet(p, "ahn");
    Packet *q = realloc(p, sizeof(Packet) + 8);
    if (!q) {
        free(p);
        return -2;
    }
    last = *q;
    free(q);
    return packet_score(&last);
}
