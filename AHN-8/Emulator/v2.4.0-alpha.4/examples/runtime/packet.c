#include "packet.h"
#include <stdlib.h>
#include <ctype.h>

void fill_packet(Packet *p, const char *text)
{
    strcpy(p->text, text);
    for (char *s = p->text; *s; ++s) {
        *s = toupper(*s);
    }
    strcat(p->text, "8");
    p->count = atoi("38");
    p->mode = MODE_TEXT;
}
