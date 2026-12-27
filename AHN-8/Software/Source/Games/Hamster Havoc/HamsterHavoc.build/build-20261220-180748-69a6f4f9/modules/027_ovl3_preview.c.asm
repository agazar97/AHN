; AHN-8 C relocatable module
.extern c_737072697465
.extern c_707265766965775F636C656172
.extern c_686974
.global c_70726576696577
.extern c_636F756E74
.extern c_616E676C65
.extern c_706F776572
.extern c_736C6F706573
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

c_70726576696577:
; C state.h:22  void preview(void);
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
L_9:
L_10:
L_11:
L_12:
; C ovl3_preview.c:2  void preview(void){int16_t x,y,dx,dy,sx,sy;uint8_t n,i,slot;preview_clear();x=32*16;y=184*16;dx=24+power*7;dy=-(slopes[a
    CALL c_707265766965775F636C656172
    LDI16 RP0,0x0200
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0B80
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0018
    PUSH16 RP0
    LD R0,[c_706F776572]
    LDI R1,0
    LDI16 RP1,0x0007
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    LDI16 RP0,c_736C6F706573
    LD R2,[c_616E676C65]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LD R0,[c_706F776572]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+14],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
L_14:
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    BGE L_17
; relaxed conditional jump
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI16 RP1,0x0022
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,0
L_18:
    OR R0,R1
    BNE +3
    JMP L_16
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,4
L_20:
    SAR R1
    RCR R0
    DEC R2
    BNE L_20
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+2]
    LDI R2,4
L_21:
    SAR R1
    RCR R0
    DEC R2
    BNE L_21
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_26
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0137
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_27
L_26:
    LDI16 RP0,1
L_27:
    OR R0,R1
    BNE L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x00C7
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
    JMP L_16
L_22:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+13],R0
L_29:
    LDXI R0,[RP3+13]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_686974
    ADJSP +6
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    JR L_31
L_32:
L_30:
    LDXI R0,[RP3+13]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+13],R0
    MOV16 RP0,RP2
    JR L_29
L_31:
L_28:
    LDXI R0,[RP3+13]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_34
; relaxed conditional jump
    JMP L_16
L_34:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_38
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0004
    CALL __sdiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LDXI R0,[RP3+14]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,0x000D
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
    LDXI R0,[RP3+14]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+14],R0
    MOV16 RP0,RP2
L_40:
L_36:
L_19:
L_15:
    LDXI R0,[RP3+12]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+12],R0
    MOV16 RP0,RP2
    JMP L_14
L_16:
L_13:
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
