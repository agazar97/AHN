; AHN-8 Studio 0.6.0  |  generated for ISA 1.0
.org 0
.word __boot
.equ g_terms_0, 0x8000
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
    CALL fn_main_0
__stop:
    HALT
    JR __stop

fn_main_0:
; C fibonacci.c:7  int main(void)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_3:
; C fibonacci.c:9  int a = 0, b = 1;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_5:
    LDI16 RP0,0x0001
    STXI16 [RP3+2],RP0
L_6:
; C fibonacci.c:11  for (int i = 0; i < 12; ++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_8:
L_9:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    BNE +3
    JMP L_11
; C fibonacci.c:12  terms[i] = a;
    LDI16 RP0,g_terms_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C fibonacci.c:13  int next = a + b;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_13:
; C fibonacci.c:14  a = b;
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+0],RP0
; C fibonacci.c:15  b = next;
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+2],RP0
L_12:
L_10:
; C fibonacci.c:11  for (int i = 0; i < 12; ++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
    JMP L_9
L_11:
L_7:
; C fibonacci.c:18  return terms[11];
    LDI16 RP0,g_terms_0
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    JMP L_2
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
