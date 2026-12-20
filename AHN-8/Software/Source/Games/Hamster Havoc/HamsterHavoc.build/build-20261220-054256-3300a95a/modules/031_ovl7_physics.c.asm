; AHN-8 C relocatable module
.extern c_737072697465
.extern c_686974
.extern c_68616D737465725F617274
.extern c_64657374726F79
.global c_70687973696373
.extern c_736574746C655F73746570
.extern c_66696E6973685F73746570
.extern c_68616D73746572
.extern c_6B696E64
.extern c_636F756E74
.extern c_666C69676874
.extern c_736574746C65
.extern c_7078
.extern c_7079
.extern c_7678
.extern c_7679
.extern c_616E696D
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

c_70687973696373:
; C state.h:28  void physics(void);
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
; C ovl7_physics.c:2  void physics(void){uint8_t i;int16_t x,y; if(flight){px+=vx;py+=vy;vy+=3;x=px>>4;y=py>>4;if(x<0||x>311||y>199){flight=0;
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_7
    LD16 RP0,[c_7078]
    LD16 RP1,[c_7678]
    ADD16 RP0,RP1
    ST16 [c_7078+0],RP0
    LD16 RP0,[c_7079]
    LD16 RP1,[c_7679]
    ADD16 RP0,RP1
    ST16 [c_7079+0],RP0
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    ST16 [c_7679+0],RP0
    LD16 RP0,[c_7078]
    LDI R2,4
L_10:
    SAR R1
    RCR R0
    DEC R2
    BNE L_10
    STXI16 [RP3+1],RP0
    LD16 RP0,[c_7079]
    LDI R2,4
L_11:
    SAR R1
    RCR R0
    DEC R2
    BNE L_11
    STXI16 [RP3+3],RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0137
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,1
L_17:
    OR R0,R1
    BNE L_14
; relaxed conditional jump
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x00C7
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_15
L_14:
    LDI16 RP0,1
L_15:
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666C69676874+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_736574746C65+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0004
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
L_18:
    JMP L_13
L_12:
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_20
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LD R0,[c_616E696D]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LDI R1,0
    PUSH16 RP0
    CALL c_68616D737465725F617274
    ADJSP +2
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_20:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_23:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_25
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_686974
    ADJSP +6
    OR R0,R1
    BNE +3
    JMP L_27
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64657374726F79
    ADJSP +2
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BEQ L_32
; relaxed conditional jump
    LD R0,[c_68616D73746572]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    LD16 RP0,[c_7678]
    TEST R1,R1
    BPL L_34
    LDI16 RP1,1
    ADD16 RP0,RP1
L_34:
    SAR R1
    RCR R0
    ST16 [c_7678+0],RP0
L_30:
    LD16 RP0,[c_7679]
    NOT R0
    NOT R1
    INC16 RP0
    LDI16 RP1,0x0003
    CALL __sdiv
    ST16 [c_7679+0],RP0
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_35
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666C69676874+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_736574746C65+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0004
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
L_37:
L_35:
    JR L_25
L_29:
L_27:
L_26:
L_24:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_23
L_25:
L_22:
L_19:
L_13:
L_9:
L_7:
; C ovl7_physics.c:3  settle_step(); finish_step();}
    CALL c_736574746C655F73746570
    CALL c_66696E6973685F73746570
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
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
