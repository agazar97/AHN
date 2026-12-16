; AHN-8 Studio 0.6.0  |  generated for ISA 1.0
.org 0
.word __boot
.equ g_board_0, 0x8000
.equ g_moves_128, 0x8080
.equ g_discovered_129, 0x8081
.equ g_parent_130, 0x8082
.equ g_queue_258, 0x8102
.equ g_level_386, 0x8182
.org 0x1000
__boot:
    LDI16 RP3,0xC000
    LDI16 RP0,0x8000
    LDI R2,0
    LDI16 RP2,402
L_1:
    STX [RP0],R2
    INC16 RP0
    DEC16 RP2
    BNE L_1
; C maze.c:14  const uint16_t level[] = {
    LDI16 RP0,g_level_386
    LDI16 RP1,init_0
    LDI16 RP2,16
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
    CALL fn_main_3
__stop:
    HALT
    JR __stop

fn_draw_0:
; C maze.c:19  void draw(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_4:
; C maze.c:21  for (int row = 0; row < 8; ++row) {
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_7:
L_8:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_10
; C maze.c:22  uint16_t bits = level[row];
    LDI16 RP0,g_level_386
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+2],RP0
L_12:
; C maze.c:23  for (int col = 0; col < 16; ++col) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_14:
L_15:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_17
; C maze.c:24  int cell = (row << 4) + col;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    ANDI R2,15
    BEQ L_20
L_19:
    SHL R0
    RCL R1
    DEC R2
    BNE L_19
L_20:
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_21:
; C maze.c:25  int blocked = bits & 0x8000u;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x8000
    AND R0,R2
    AND R1,R3
    STXI16 [RP3+8],RP0
L_22:
; C maze.c:26  board[cell] = blocked ? '#' : ' ';
    LDI16 RP0,g_board_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BNE +3
    JMP L_23
    LDI16 RP0,0x0023
    JMP L_24
L_23:
    LDI16 RP0,0x0020
L_24:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C maze.c:27  parent[cell] = blocked ? WALL : FRESH;
    LDI16 RP0,g_parent_130
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BNE +3
    JMP L_25
    LDI16 RP0,0x00FE
    JMP L_26
L_25:
    LDI16 RP0,0x00FF
L_26:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C maze.c:28  bits <<= 1;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0001
    ANDI R2,15
    BEQ L_28
L_27:
    SHL R0
    RCL R1
    DEC R2
    BNE L_27
L_28:
    STXI16 [RP3+2],RP0
L_18:
L_16:
; C maze.c:23  for (int col = 0; col < 16; ++col) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
    JMP L_15
L_17:
L_13:
L_11:
L_9:
; C maze.c:21  for (int row = 0; row < 8; ++row) {
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    JMP L_8
L_10:
L_6:
; C maze.c:31  board[START] = 'S';
    LDI16 RP0,g_board_0
    LDI16 RP1,0x0011
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0053
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C maze.c:32  board[GOAL] = 'G';
    LDI16 RP0,g_board_0
    LDI16 RP1,0x006E
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0047
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_5:
    LDI16 RP0,0
L_3:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_visit_1:
; C maze.c:36  void visit(uint8_t from, uint8_t cell)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_30:
; C maze.c:38  if (cell >= 128 || parent[cell] != FRESH)
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    BEQ +3
    JMP L_34
    LDI16 RP0,g_parent_130
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_35
L_34:
    LDI16 RP0,1
L_35:
    OR R0,R1
    BNE +3
    JMP L_32
; C maze.c:39  return;
    LDI16 RP0,0
    JMP L_29
L_32:
; C maze.c:40  parent[cell] = from;
    LDI16 RP0,g_parent_130
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C maze.c:41  queue[discovered++] = cell;
    LDI16 RP0,g_queue_258
    PUSH16 RP0
    LD R0,[g_discovered_129]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [g_discovered_129+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_31:
    LDI16 RP0,0
L_29:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_solve_2:
; C maze.c:44  int solve(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_37:
; C maze.c:46  int head = 0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_39:
; C maze.c:47  discovered = 0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_discovered_129+0],R0
; C maze.c:48  visit(START, START);
    LDI16 RP0,0x0011
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0011
    LDI R1,0
    PUSH16 RP0
    CALL fn_visit_1
    ADJSP +4
L_41:
; C maze.c:49  while (head < discovered) {
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LD R0,[g_discovered_129]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_43
; C maze.c:50  uint8_t cell = queue[head++];
    LDI16 RP0,g_queue_258
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_45:
; C maze.c:51  if (cell == GOAL) {
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x006E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_46
; C maze.c:52  int distance = 0;
    LDI16 RP0,0x0000
    STXI16 [RP3+3],RP0
L_49:
L_51:
; C maze.c:53  while (cell != START) {
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_53
; C maze.c:54  cell = parent[cell];
    LDI16 RP0,g_parent_130
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
; C maze.c:55  ++distance;
    LDXI16 RP0,[RP3+3]
    INC16 RP0
    STXI16 [RP3+3],RP0
; C maze.c:56  if (cell != START)
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_55
; C maze.c:57  board[cell] = '*';
    LDI16 RP0,g_board_0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002A
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_55:
L_54:
L_52:
; C maze.c:53  while (cell != START) {
    JMP L_51
L_53:
L_50:
; C maze.c:59  return distance;
    LDXI16 RP0,[RP3+3]
    JMP L_36
L_48:
L_46:
; C maze.c:61  visit(cell, cell + 1);
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0001
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL fn_visit_1
    ADJSP +4
; C maze.c:62  visit(cell, cell + 16);
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL fn_visit_1
    ADJSP +4
; C maze.c:63  visit(cell, cell - 1);
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0001
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL fn_visit_1
    ADJSP +4
; C maze.c:64  visit(cell, cell - 16);
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL fn_visit_1
    ADJSP +4
L_44:
L_42:
; C maze.c:49  while (head < discovered) {
    JMP L_41
L_43:
L_40:
; C maze.c:66  return 255;
    LDI16 RP0,0x00FF
    JMP L_36
L_38:
    LDI16 RP0,0
L_36:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_main_3:
; C maze.c:69  int main(void)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_58:
; C maze.c:71  draw();
    CALL fn_draw_0
; C maze.c:72  moves = solve();
    CALL fn_solve_2
    LDI R1,0
    ST [g_moves_128+0],R0
; C maze.c:73  return moves;
    LD R0,[g_moves_128]
    LDI R1,0
    JMP L_57
L_59:
    LDI16 RP0,0
L_57:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 255,255,1,132,221,181,81,148,87,215,81,144,197,135,255,255
