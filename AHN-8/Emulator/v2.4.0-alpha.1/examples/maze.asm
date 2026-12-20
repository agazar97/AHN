; AHN-8 Studio v0.2.0  |  The shortest way out
; Open this file, press F5 and look at the ASCII column at 8000.
; # wall    S start    G goal    * shortest route
; R0 = moves (FF if unreachable), R1 = cells discovered, including S.
; The two bytes at 8080 also hold these results, in that order.
;
; Try setting a breakpoint at trace_path. The search is finished
; there, but the path has yet to be drawn. Step with F10.
;
; Each cell index is 0xYX, where Y is the row and X is the column.
; Example: 0x6E is row 6, column 14. Rows and columns start at zero.

.equ BOARD,      0x8000   ; 128 ASCII bytes, one 16-byte row per line
.equ REPORT,     0x8080   ; length and number of discovered cells
.equ PARENT,     0x8100   ; predecessor index for each discovered cell
.equ QUEUE,      0x8200   ; FIFO of cell indices, each queued at most once
.equ START_ID,   0x11
.equ GOAL_ID,    0x6E
.equ FRESH,      0xFF     ; no predecessor yet
.equ BLOCKED,    0xFE     ; cannot enter a wall
.equ WALL,       0x23     ; '#'
.equ SPACE,      0x20
.equ STAR,       0x2A     ; '*'

.org 0x0000
.word start

.org 0x1000
start:
    CALL    draw_maze
    CALL    search
    MOV     R1, R6          ; low byte of tail = number enqueued
    ST16    [REPORT], RP0   ; R0 first, then R1
    HALT

; Unpack 16 bytes of level data into two 128-byte tables.
; RP0 points to the next row. RP1 holds its 16 bits (R3:R2).
; RP2 uses one cell index in R4 and switches pages with R5.
draw_maze:
    LDI16   RP0, level
    LDI     R4, 0
next_row:
    LDX16   RP1, [RP0]
    INC16   RP0
    INC16   RP0
next_cell:
    SHL     R2              ; low byte's bit 7 goes into carry
    RCL     R3              ; shift it in, old bit 15 goes to carry
    BCS     make_wall
    LDI     R6, SPACE
    LDI     R7, FRESH
    JR      write_cell
make_wall:
    LDI     R6, WALL
    LDI     R7, BLOCKED
write_cell:
    LDI     R5, 0x80        ; address 0x80xx in the ASCII board
    STX     [RP2], R6
    INC     R5              ; same cell at 0x81xx in the parent table
    STX     [RP2], R7
    INC     R4
    MOV     R7, R4
    ANDI    R7, 0x0F        ; column zero starts a new row
    BNE     next_cell
    TEST    R4, R4          ; stop when the index reaches 0x80
    BPL     next_row

    LDI     R0, 0x53        ; 'S'
    ST      [BOARD+START_ID], R0
    LDI     R0, 0x47        ; 'G'
    ST      [BOARD+GOAL_ID], R0
    RET

; Breadth-first search. Every move costs one, so a FIFO visits
; cells in order of increasing distance. First discovery wins.
; R0 = current cell, R2 = candidate, R1 = scratch, RP1 = parent pointer.
; RP2 reads from the front of the queue, RP3 writes at the back.
search:
    LDI16   RP2, QUEUE
    LDI16   RP3, QUEUE
    LDI     R0, START_ID
    ST      [PARENT+START_ID], R0
    STX     [RP3], R0
    INC16   RP3

dequeue:
    CMP16   RP2, RP3
    BEQ     no_route
    LDX     R0, [RP2]
    INC16   RP2
    LDI     R1, GOAL_ID
    CMP     R0, R1
    BEQ     trace_path

    MOV     R2, R0
    INC     R2              ; east
    CALL    visit
    MOV     R2, R0
    ADDI    R2, 16          ; south
    CALL    visit
    MOV     R2, R0
    DEC     R2              ; west
    CALL    visit
    MOV     R2, R0
    SUBI    R2, 16          ; north
    CALL    visit
    JR      dequeue

no_route:
    LDI     R0, 0xFF
    RET

; Only 0xFF becomes zero on INC. This single test rejects both
; walls (FE) and cells with an assigned predecessor (00..7F).
visit:
    LDI     R3, 0x81        ; RP1 = PARENT + candidate index
    LDX     R1, [RP1]
    INC     R1
    BNE     skip
    STX     [RP1], R0       ; remember how we arrived
    STX     [RP3], R2       ; enqueue the candidate
    INC16   RP3
skip:
    RET

; Walk backwards from G. Count edges, but mark only interior cells.
; The original CALL search is still on the stack. RET returns to start.
trace_path:
    MOV     R2, R0          ; begin at the goal
    LDI     R0, 0
    LDI     R4, START_ID
    LDI     R1, STAR
backtrack:
    LDI     R3, 0x81
    LDX     R2, [RP1]       ; R2 = parent[R2]
    INC     R0
    CMP     R2, R4
    BEQ     done
    LDI     R3, 0x80
draw_step:
    STX     [RP1], R1       ; board[R2] = '*'
    JR      backtrack
done:
    RET

; EDIT THE MAZE HERE. Each word is one row, leftmost bit first.
; 1 = wall, 0 = passage. Keep the outside border closed and keep
; S and G on distinct interior passages. The border guards all moves.
; Shortcut: replace row 5 with 0b1001000000010001 and reassemble.
level:
    .word 0b1111111111111111   ; row 0
    .word 0b1000010000000001   ; row 1, start at column 1
    .word 0b1011010111011101   ; row 2
    .word 0b1001010001010001   ; row 3
    .word 0b1101011101010111   ; row 4
    .word 0b1001000001010001   ; row 5
    .word 0b1000011111000101   ; row 6, goal at column 14
    .word 0b1111111111111111   ; row 7
