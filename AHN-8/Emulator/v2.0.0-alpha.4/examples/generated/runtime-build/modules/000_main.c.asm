; AHN-8 C relocatable module
.extern c_7374726C656E
.extern c_66696C6C5F7061636B6574
.extern c_63616C6C6F63
.extern c_7265616C6C6F63
.extern c_66726565
.global c_6D61696E
.global c_6C617374
.section .bss
c_6C617374:
.space 20
.section .text
__module_init:
    RET

fn_packet_score_16:
; C packet.h:18  static int packet_score(const Packet *p)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C packet.h:20  return p->count + strlen(p->text);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_7374726C656E
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JMP L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:6  int main(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_5:
; C main.c:8  Packet *p = calloc(1, sizeof(Packet));
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0014
    PUSH16 RP0
    CALL c_63616C6C6F63
    ADJSP +4
    STXI16 [RP3+0],RP0
L_7:
; C main.c:9  if (!p) return -1;
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_8
    LDI16 RP0,0xFFFF
    JMP L_4
L_8:
; C main.c:10  fill_packet(p, "ahn");
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_66696C6C5F7061636B6574
    ADJSP +4
; C main.c:11  Packet *q = realloc(p, sizeof(Packet) + 8);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    CALL c_7265616C6C6F63
    ADJSP +4
    STXI16 [RP3+2],RP0
L_10:
; C main.c:12  if (!q) {
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_11
; C main.c:13  free(p);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66726565
    ADJSP +2
; C main.c:14  return -2;
    LDI16 RP0,0xFFFE
    JMP L_4
L_13:
L_11:
; C main.c:16  last = *q;
    LDI16 RP0,c_6C617374
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP3
    LDI16 RP2,20
L_14:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_14
    POP16 RP3
    POP16 RP0
; C main.c:17  free(q);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_66726565
    ADJSP +2
; C main.c:18  return packet_score(&last);
    LDI16 RP0,c_6C617374
    PUSH16 RP0
    CALL fn_packet_score_16
    ADJSP +2
    JMP L_4
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 97,104,110,0
