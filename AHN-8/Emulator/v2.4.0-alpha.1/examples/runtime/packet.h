#ifndef PACKET_H
#define PACKET_H
#include <stdint.h>
#include <string.h>

typedef enum PacketMode {
    MODE_TEXT = 1, MODE_COUNT
} PacketMode;

typedef struct Packet {
    char text[16];
    uint16_t count;
    PacketMode mode;
} Packet;

void fill_packet(Packet *p, const char *text);

static int packet_score(const Packet *p)
{
    return p->count + strlen(p->text);
}
#endif
