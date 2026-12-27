; AHN-8 C relocatable module
.extern c_737072697465
.extern c_67726F756E64
.global c_6974656D735F64726177
.extern c_63616D657261
.extern c_74616B656E
.section .bss
.section .text
__module_init:
    RET

c_6974656D735F64726177:
; C game.h:26  void items_draw(void);
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
; C ovl4_items_draw.c:3  void items_draw(void){uint8_t i,slot;int px,sx,py;slot=24;for(i=0;i<40;i++){if(taken[i])continue;px=96+i*90;sx=px-camera
    LDI16 RP0,0x0018
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_10:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BLT +3
    JMP L_12
    LDI16 RP0,c_74616B656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    JMP L_11
L_14:
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x005A
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0138
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_19
L_18:
    LDI16 RP0,1
L_19:
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    JMP L_11
L_16:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    LDI16 RP1,0x0018
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CALL __sdiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x00C6
    JR L_21
L_20:
    LDI16 RP0,0x00C7
L_21:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BNE L_22
; relaxed conditional jump
    JR L_12
L_22:
L_13:
L_11:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_10
L_12:
L_9:
L_25:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BGE L_27
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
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
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_28:
L_26:
    JR L_25
L_27:
L_24:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,18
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
