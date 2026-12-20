; AHN-8 C relocatable module
.global c_67726F756E64
.global c_68696C6C73
.section .bss
c_68696C6C73:
.space 64
.section .text
__module_init:
; C terrain.c:2  uint8_t hills[64]={0,0,1,2,4,7,10,14,18,22,26,29,31,32,31,29,26,22,18,14,10,7,4,2,1,0,0,2,5,9,14,20,26,32,38,43,47,50,51
    LDI16 RP0,c_68696C6C73
    LDI16 RP1,init_0
    LDI16 RP2,64
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    RET

c_67726F756E64:
; C game.h:11  int ground(int x);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_3:
L_5:
L_6:
L_7:
L_8:
; C terrain.c:3  int ground(int p){int a,b;uint8_t i,f;if(p<0)p=0;i=(p>>4)&63;f=p&15;a=hills[i];b=hills[(i+1)&63];return 211-a-((b-a)*f)/
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_9
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_9:
    LDXI16 RP0,[RP3+0]
    LDI R2,4
L_11:
    SAR R1
    RCR R0
    DEC R2
    BNE L_11
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
    LDXI16 RP0,[RP3+0]
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+7],R0
    LDI16 RP0,c_68696C6C73
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+2],RP0
    LDI16 RP0,c_68696C6C73
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x00D3
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    LDXI R2,[RP3+7]
    LDI R3,0
    CALL __mul
    TEST R1,R1
    BPL L_12
    LDI16 RP1,15
    ADD16 RP0,RP1
L_12:
    LDI R2,4
L_13:
    SAR R1
    RCR R0
    DEC R2
    BNE L_13
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    JR L_2
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; 16-bit shift and add. Return low product in RP0.
__mul:
    LDI16 RP2,0
__mul_loop:
    SHR R3
    RCR R2
    BCC __mul_next
    ADD16 RP2,RP0
__mul_next:
    ADD16 RP0,RP0
    TEST R3,R3
    BNE __mul_loop
    TEST R2,R2
    BNE __mul_loop
    MOV16 RP0,RP2
    RET
init_0:
    .byte 0,0,1,2,4,7,10,14,18,22,26,29,31,32,31,29
    .byte 26,22,18,14,10,7,4,2,1,0,0,2,5,9,14,20
    .byte 26,32,38,43,47,50,51,50,47,43,38,32,26,20,14,9
    .byte 5,2,0,0,1,3,6,9,12,14,15,14,12,9,6,3
