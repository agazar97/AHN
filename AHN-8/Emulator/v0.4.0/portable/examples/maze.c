#include <stdint.h>

// Same map and neighbor order as the assembly version.
// Memory 8000 shows the maze. 8080 holds moves, then cells discovered.
#define START 0x11
#define GOAL  0x6E
#define FRESH 0xFF
#define WALL  0xFE

char board[128];
uint8_t moves, discovered;
uint8_t parent[128], queue[128];

const uint16_t level[] = {
    0xFFFF, 0x8401, 0xB5DD, 0x9451,
    0xD757, 0x9051, 0x87C5, 0xFFFF
};

void draw(void)
{
    for (int row = 0; row < 8; ++row) {
        uint16_t bits = level[row];
        for (int col = 0; col < 16; ++col) {
            int cell = (row << 4) + col;
            int blocked = bits & 0x8000u;
            board[cell] = blocked ? '#' : ' ';
            parent[cell] = blocked ? WALL : FRESH;
            bits <<= 1;
        }
    }
    board[START] = 'S';
    board[GOAL] = 'G';
}

// Mark at enqueue time so no cell enters the queue twice.
void visit(uint8_t from, uint8_t cell)
{
    if (cell >= 128 || parent[cell] != FRESH)
        return;
    parent[cell] = from;
    queue[discovered++] = cell;
}

int solve(void)
{
    int head = 0;
    discovered = 0;
    visit(START, START);
    while (head < discovered) {
        uint8_t cell = queue[head++];
        if (cell == GOAL) {
            int distance = 0;
            while (cell != START) {
                cell = parent[cell];
                ++distance;
                if (cell != START)
                    board[cell] = '*';
            }
            return distance;
        }
        visit(cell, cell + 1);
        visit(cell, cell + 16);
        visit(cell, cell - 1);
        visit(cell, cell - 16);
    }
    return 255;
}

int main(void)
{
    draw();
    moves = solve();
    return moves;
}

// Keep the outside border closed. Change 0x9051 to 0x9011
// to remove the wall at row 5, column 9 and get a 20-move route.
