; AHN-8 C relocatable module
.extern c_7374726C656E
.extern c_737472637079
.extern c_737472636174
.global c_66696C6C5F7061636B6574
.extern c_61746F69
.extern c_746F7570706572
.section .bss
.section .text
__module_init:
    RET

c_66696C6C5F7061636B6574:
; C packet.h:16  void fill_packet(Packet *p, const char *text);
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
L_2:
; C packet.c:7  strcpy(p->text, text);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_737472637079
    ADJSP +4
; C packet.c:8  for (char *s = p->text; *s; ++s) {
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+4],RP0
L_5:
L_6:
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_8
; C packet.c:9  *s = toupper(*s);
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    CALL c_746F7570706572
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_9:
L_7:
; C packet.c:8  for (char *s = p->text; *s; ++s) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
    JMP L_6
L_8:
L_4:
; C packet.c:11  strcat(p->text, "8");
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_737472636174
    ADJSP +4
; C packet.c:12  p->count = atoi("38");
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,16
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_61746F69
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
; C packet.c:13  p->mode = MODE_TEXT;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    POP16 RP1
    STX16 [RP1],RP0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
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
L_11:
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
    JMP L_10
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 56,0
str_1:
    .byte 51,56,0
