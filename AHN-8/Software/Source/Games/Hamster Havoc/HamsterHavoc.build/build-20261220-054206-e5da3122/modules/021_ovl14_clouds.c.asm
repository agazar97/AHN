; AHN-8 C relocatable module
.extern c_737072697465
.global c_636C6F756473
.section .bss
.section .text
__module_init:
    RET

c_636C6F756473:
; C game.h:11  void clouds(uint8_t tick,uint16_t drift);
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+1],RP0
L_2:
L_4:
L_5:
L_6:
; C ovl14_clouds.c:2  void clouds(uint8_t tick, uint16_t drift){uint8_t i,j;int x;for(i=0;i<3;i++){x=(int)((drift+i*107)%352)-16;for(j=0;j<3;j
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_8:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT +3
    JMP L_10
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x006B
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0160
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    STXI16 [RP3+5],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_13:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT +3
    JMP L_15
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
L_17:
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LDI16 RP0,0x0028
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x000D
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0140
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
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
    LDI16 RP0,0x0001
    JR L_19
L_18:
    LDI16 RP0,0x0000
L_19:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_16:
L_14:
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
    JMP L_13
L_15:
L_12:
L_11:
L_9:
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
    JMP L_8
L_10:
L_7:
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
