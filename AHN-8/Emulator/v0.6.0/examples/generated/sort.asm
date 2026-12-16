; AHN-8 Studio 0.6.0  |  generated for ISA 1.0
.org 0
.word __boot
.equ g_data_0, 0x8000
.org 0x1000
__boot:
    LDI16 RP3,0xC000
    LDI16 RP0,0x8000
    LDI R2,0
    LDI16 RP2,12
L_1:
    STX [RP0],R2
    INC16 RP0
    DEC16 RP2
    BNE L_1
; C sort.c:4  uint8_t data[] = {42, 3, 97, 8, 8, 255, 0, 17, 128, 22, 1, 99};
    LDI16 RP0,g_data_0
    LDI16 RP1,init_0
    LDI16 RP2,12
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
    CALL fn_main_1
__stop:
    HALT
    JR __stop

fn_sort_0:
; C sort.c:6  void sort(uint8_t *p, int count)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_4:
; C sort.c:8  for (int i = 1; i < count; ++i) {
    LDI16 RP0,0x0001
    STXI16 [RP3+4],RP0
L_7:
L_8:
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_10
; C sort.c:9  uint8_t key = p[i];
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
L_12:
; C sort.c:10  int j = i;
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+7],RP0
L_13:
L_15:
; C sort.c:11  while (j > 0 && p[j - 1] > key) {
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_18
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0001
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JMP L_19
L_18:
    LDI16 RP0,0
L_19:
    OR R0,R1
    BNE +3
    JMP L_17
; C sort.c:12  p[j] = p[j - 1];
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0001
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C sort.c:13  --j;
    LDXI16 RP0,[RP3+7]
    DEC16 RP0
    STXI16 [RP3+7],RP0
L_20:
L_16:
; C sort.c:11  while (j > 0 && p[j - 1] > key) {
    JMP L_15
L_17:
L_14:
; C sort.c:15  p[j] = key;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_11:
L_9:
; C sort.c:8  for (int i = 1; i < count; ++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
    JMP L_8
L_10:
L_6:
L_5:
    LDI16 RP0,0
L_3:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_main_1:
; C sort.c:19  int main(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_22:
; C sort.c:21  sort(data, sizeof(data));
    LDI16 RP0,g_data_0
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL fn_sort_0
    ADJSP +4
; C sort.c:22  return data[11];
    LDI16 RP0,g_data_0
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    JMP L_21
L_23:
    LDI16 RP0,0
L_21:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 42,3,97,8,8,255,0,17,128,22,1,99
