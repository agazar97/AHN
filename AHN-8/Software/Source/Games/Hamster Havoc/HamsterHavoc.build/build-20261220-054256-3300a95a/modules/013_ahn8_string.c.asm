; AHN-8 C relocatable module
.global c_737472636D70
.section .bss
.section .text
__module_init:
    RET

c_737472636D70:
; C string.h:12  int strcmp(const char *, const char *);
    LDI16 RP1,8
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
L_5:
; C ahn8_string.c:70  while(*a&&*a==*b) { ++a; ++b; }
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_8
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_9
L_8:
    LDI16 RP0,0
L_9:
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_10:
L_6:
    JR L_5
L_7:
L_4:
; C ahn8_string.c:71  return *a-*b;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
