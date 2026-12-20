; AHN-8 C relocatable module
.extern c_737072697465
.global c_616464
.global c_707265766965775F636C656172
.global c_68616D737465725F617274
.extern c_68616D73746572
.extern c_6278
.extern c_6279
.extern c_6B696E64
.extern c_616C697665
.extern c_636F756E74
.section .bss
.section .text
__module_init:
    LDI16 RP1,6
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDI16 RP1,6
    ADD16 RP3,RP1
    RET

c_616464:
; C state.h:14  void add(uint8_t x,uint8_t y,uint8_t k);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_2:
; C ovl17_helpers.c:2  void add(uint8_t x,uint8_t y,uint8_t k){if(count<N){bx[count]=x;by[count]=y;kind[count]=k;alive[count]=1;count++;}}
    LD R0,[c_636F756E74]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT +3
    JMP L_4
    LDI16 RP0,c_6278
    LD R2,[c_636F756E74]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6279
    LD R2,[c_636F756E74]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6B696E64
    LD R2,[c_636F756E74]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_616C697665
    LD R2,[c_636F756E74]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_636F756E74]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_636F756E74+0],R0
    MOV16 RP0,RP2
L_6:
L_4:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_707265766965775F636C656172:
; C state.h:20  void preview_clear(void);
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_8:
L_10:
; C ovl17_helpers.c:3  void preview_clear(void){uint8_t i;for(i=10;i<34;i++)sprite(i,0,0,13,0,0);}
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+0],R0
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0022
    CMP16 RP0,RP1
    BGE L_14
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_13:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_12
L_14:
L_11:
L_9:
    LDI16 RP0,0
L_7:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET

c_68616D737465725F617274:
; C state.h:23  uint8_t hamster_art(uint8_t blink);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_16:
; C ovl17_helpers.c:4  uint8_t hamster_art(uint8_t blink){if(hamster==1)return 26+blink;if(hamster==2)return 28+blink;return blink?14:15;}
    LD R0,[c_68616D73746572]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_18
; relaxed conditional jump
    LDI16 RP0,0x001A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    JR L_15
L_18:
    LD R0,[c_68616D73746572]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x001C
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    JR L_15
L_20:
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x000E
    JR L_23
L_22:
    LDI16 RP0,0x000F
L_23:
    LDI R1,0
    JR L_15
L_17:
    LDI16 RP0,0
L_15:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
