; AHN-8 C relocatable module
.extern c_67726F756E64
.global c_6974656D735F73746570
.extern c_78
.extern c_79
.extern c_7678
.extern c_7679
.extern c_74696C74
.extern c_72656172
.extern c_66726F6E74
.extern c_636F696E73
.extern c_6675656C
.extern c_64656164
.extern c_7374756E74
.extern c_6361706163697479
.extern c_74616B656E
.extern c_726F746174696F6E
.extern c_70726576696F75735F74696C74
.extern c_616972
.section .bss
.section .text
__module_init:
    RET

c_6974656D735F73746570:
; C game.h:25  void items_step(void);
    LDI16 RP1,13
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
L_9:
L_10:
; C ovl3_items.c:5  void items_step(void){int n,px,py,dx,dy,d;uint8_t i; n=x>>3;for(i=0;i<40;i++){if(taken[i])continue;px=96+i*90;dx=n-px;if
    LD16 RP0,[c_78]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
L_12:
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BLT +3
    JMP L_14
    LDI16 RP0,c_74616B656E
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    JMP L_13
L_16:
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x005A
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0xFFEC
    CMP16 RP0,RP1
    BLT L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,1
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    JMP L_13
L_18:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    LDI16 RP1,0x0018
    SUB16 RP0,RP1
    STXI16 [RP3+4],RP0
    LD16 RP0,[c_79]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDXI16 RP1,[RP3+4]
    SUB16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0xFFEC
    CMP16 RP0,RP1
    BLT L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,1
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    JR L_13
L_22:
    LDI16 RP0,c_74616B656E
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0004
    CALL __sdiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_26
; relaxed conditional jump
    LD16 RP0,[c_6675656C]
    LDI16 RP1,0x012C
    ADD16 RP0,RP1
    ST16 [c_6675656C+0],RP0
    LD16 RP0,[c_6675656C]
    LD16 RP1,[c_6361706163697479]
    CMP16 RP0,RP1
    BLS L_29
; relaxed conditional jump
    LD16 RP0,[c_6361706163697479]
    ST16 [c_6675656C+0],RP0
L_29:
L_28:
    JR L_27
L_26:
    LD16 RP0,[c_636F696E73]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_636F696E73+0],RP0
    MOV16 RP0,RP2
L_27:
L_15:
L_13:
    LDXI R0,[RP3+12]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+12],R0
    MOV16 RP0,RP2
    JMP L_12
L_14:
L_11:
    LD16 RP0,[c_72656172]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LD16 RP0,[c_66726F6E74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_34
L_33:
    LDI16 RP0,0
L_34:
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LD R0,[c_616972]
    LDI R1,0
    LDI16 RP1,0x00FA
    CMP16 RP0,RP1
    BGE L_36
; relaxed conditional jump
    LD R0,[c_616972]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_616972+0],R0
    MOV16 RP0,RP2
L_36:
    LD16 RP0,[c_74696C74]
    LD16 RP1,[c_70726576696F75735F74696C74]
    SUB16 RP0,RP1
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BLE L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0080
    SUB16 RP0,RP1
    STXI16 [RP3+10],RP0
L_38:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFC0
    CMP16 RP0,RP1
    BGE L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0080
    ADD16 RP0,RP1
    STXI16 [RP3+10],RP0
L_40:
    LD16 RP0,[c_726F746174696F6E]
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    ST16 [c_726F746174696F6E+0],RP0
L_35:
    JMP L_32
L_31:
    LD R0,[c_616972]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT L_43
; relaxed conditional jump
    LD16 RP0,[c_7374756E74]
    PUSH16 RP0
    LD R0,[c_616972]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_7374756E74+0],RP0
    LD16 RP0,[c_726F746174696F6E]
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BGE L_48
; relaxed conditional jump
    LD16 RP0,[c_726F746174696F6E]
    LDI16 RP1,0xFF90
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_49
L_48:
    LDI16 RP0,1
L_49:
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LD16 RP0,[c_7374756E74]
    LDI16 RP1,0x0019
    ADD16 RP0,RP1
    ST16 [c_7374756E74+0],RP0
    LD16 RP0,[c_636F696E73]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    ST16 [c_636F696E73+0],RP0
L_50:
L_46:
L_45:
L_43:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_616972+0],R0
    LDI16 RP0,0x0000
    ST16 [c_726F746174696F6E+0],RP0
L_42:
L_32:
    LD16 RP0,[c_74696C74]
    ST16 [c_70726576696F75735F74696C74+0],RP0
    LD16 RP0,[c_6675656C]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LD16 RP0,[c_7679]
    LDI16 RP1,0xFFFD
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_54
L_53:
    LDI16 RP0,0
L_54:
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_64656164+0],R0
L_51:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,13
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
