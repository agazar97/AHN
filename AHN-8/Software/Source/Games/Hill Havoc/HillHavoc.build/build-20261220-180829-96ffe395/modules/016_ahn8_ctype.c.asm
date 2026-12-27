; AHN-8 C relocatable module
.global c_69736C6F776572
.global c_746F7570706572
.section .bss
.section .text
__module_init:
    RET

c_69736C6F776572:
; C ctype.h:8  int islower(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C ahn8_ctype.c:2  int islower(int c){return c>='a'&&c<='z';}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_4
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_5
L_4:
    LDI16 RP0,0
L_5:
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746F7570706572:
; C ctype.h:15  int toupper(int);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_7:
; C ahn8_ctype.c:15  int toupper(int c){return islower(c)?c-32:c;}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_69736C6F776572
    ADJSP +2
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    JR L_10
L_9:
    LDXI16 RP0,[RP3+0]
L_10:
    JR L_6
L_8:
    LDI16 RP0,0
L_6:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
