; AHN-8 C relocatable module
.extern c_61646472657373
.extern c_6C616E6473636170655F74696C65
.extern c_74696C655F6174
.global c_647261775F636F6C756D6E
.extern c_67726F756E645F726F77
.extern c_7465727261696E
.extern c_636F696E5F74696C65
.section .bss
.section .text
__module_init:
    RET

c_647261775F636F6C756D6E:
; C game.h:16  void draw_column(uint16_t x);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
L_6:
; C world_draw.c:4  void draw_column(uint16_t x){uint8_t y,t,g;g=ground_row(x);for(y=0;y<30;y++){t=terrain(x,y);if(t==1)t=y==g?24:25;else if
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_67726F756E645F726F77
    ADJSP +2
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_8:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BLT +3
    JMP L_10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7465727261696E
    ADJSP +4
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_12
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_14
; relaxed conditional jump
    LDI16 RP0,0x0018
    JR L_15
L_14:
    LDI16 RP0,0x0019
L_15:
    LDI R1,0
    STXI [RP3+3],R0
    JR L_13
L_12:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LDI16 RP0,0x001C
    LDI R1,0
    STXI [RP3+3],R0
L_16:
L_13:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_636F696E5F74696C65
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,0
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+3],R0
L_18:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    JR L_23
L_22:
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R2,7
L_25:
    SHL R0
    RCL R1
    DEC R2
    BNE L_25
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,63
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6C616E6473636170655F74696C65
    ADJSP +4
L_24:
L_23:
L_11:
L_9:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JMP L_8
L_10:
L_7:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
