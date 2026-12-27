; AHN-8 C relocatable module
.extern c_74696C655F6174
.extern c_67726F756E64
.global c_647261775F636F6C756D6E
.section .bss
.section .text
__module_init:
    RET

c_647261775F636F6C756D6E:
; C game.h:12  void draw_column(uint16_t x);
    LDI16 RP1,16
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
L_7:
L_8:
L_9:
L_10:
L_11:
; C ovl8_terrain.c:2  void draw_column(uint16_t c){uint8_t r,t;int h,a,b,s,m,q;h=ground(c*8+3);s=ground(c*8+7)-ground(c*8);if(s>3)s=3;if(s<-3)
    LDXI16 RP0,[RP3+0]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+0]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLE L_12
; relaxed conditional jump
    LDI16 RP0,0x0003
    STXI16 [RP3+10],RP0
L_12:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFFD
    CMP16 RP0,RP1
    BGE L_14
; relaxed conditional jump
    LDI16 RP0,0xFFFD
    STXI16 [RP3+10],RP0
L_14:
    LDI16 RP0,0x0064
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,31
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BHS L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,15
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    JR L_17
L_16:
    LDI16 RP0,0x001F
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,31
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDI16 RP1,0x0003
    CALL __mul
L_17:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+12],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_19:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BLT +3
    JMP L_21
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDI16 RP0,0x0044
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLE L_25
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x00A8
    LDI R1,0
    STXI [RP3+3],R0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_28
; relaxed conditional jump
    LDI16 RP0,0x0098
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,31
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
L_28:
L_27:
L_23:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_35
L_34:
    LDI16 RP0,0
L_35:
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,0
L_33:
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0x00AC
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
L_30:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_41
L_40:
    LDI16 RP0,0
L_41:
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_39
L_38:
    LDI16 RP0,0
L_39:
    OR R0,R1
    BEQ L_36
; relaxed conditional jump
    LDI16 RP0,0x00AE
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
L_36:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_42
; relaxed conditional jump
    LDI16 RP0,0x0058
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
L_42:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_47
L_46:
    LDI16 RP0,0
L_47:
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0007
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
L_44:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_50
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0xFFFD
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_51
L_50:
    LDI16 RP0,0
L_51:
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDI16 RP0,0x0058
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
L_48:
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
L_22:
L_20:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JMP L_19
L_21:
L_18:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,16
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
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
