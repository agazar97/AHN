; AHN-8 C relocatable module
.extern c_7363656E65
.extern c_74696C655F6174
.extern c_737072697465
.extern c_636C6F756473
.extern c_6465627269735F7265736574
.extern c_616464
.extern c_687564
.extern c_68616D737465725F617274
.global c_6C6F6164
.extern c_68616D73746572
.extern c_75736564
.extern c_73636F7265
.extern c_6278
.extern c_6279
.extern c_6B696E64
.extern c_636F756E74
.extern c_6C6576656C
.extern c_73686F7473
.extern c_7374617465
.extern c_616E676C65
.extern c_706F776572
.extern c_666C69676874
.extern c_736574746C65
.extern c_6472696674
.extern c_616E696D
.extern c_707265766965775F6469727479
.extern c_66616C6C5F616765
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

c_6C6F6164:
; C state.h:25  void load(void);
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
; C ovl5_load.c:2  void load(void){uint8_t i,j,x,h;debris_reset();for(i=0;i<N;i++)fall_age[i]=0;count=0;shots=5;score=0;hamster=0;used=0;fl
    CALL c_6465627269735F7265736574
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_9:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BGE L_11
; relaxed conditional jump
    LDI16 RP0,c_66616C6C5F616765
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_10:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_9
L_11:
L_8:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F756E74+0],R0
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_73686F7473+0],R0
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_68616D73746572+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_75736564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666C69676874+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736574746C65+0],R0
    LDI16 RP0,0x0004
    LDI R1,0
    ST [c_616E676C65+0],R0
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_706F776572+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7374617465+0],R0
    CALL c_7363656E65
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_13:
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT +3
    JMP L_15
    LDI16 RP0,0x0015
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __sdiv
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0004
    CALL __sdiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_18:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDXI R2,[RP3+3]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_20
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+1]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0005
    CALL __sdiv
    MOV16 RP0,RP2
    OR R0,R1
    BNE L_22
; relaxed conditional jump
    LDI16 RP0,0x0018
    JR L_23
L_22:
    LDI16 RP0,0x0002
L_23:
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+1]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0007
    CALL __sdiv
    MOV16 RP0,RP2
    OR R0,R1
    BNE L_24
; relaxed conditional jump
    LDI16 RP0,0x0019
    JR L_25
L_24:
    LDI16 RP0,0x0002
L_25:
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
L_21:
L_19:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_18
L_20:
L_17:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT L_26
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    DEC16 RP0
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0002
    CALL __sdiv
    MOV16 RP0,RP2
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDI16 RP0,0x0018
    JR L_29
L_28:
    LDI16 RP0,0x0019
L_29:
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
L_26:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT L_30
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_616464
    ADJSP +6
L_30:
L_16:
L_14:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_13
L_15:
L_12:
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_33:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_35
; relaxed conditional jump
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
L_34:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_33
L_35:
L_32:
    CALL c_687564
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
    LD R0,[c_616E696D]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_6472696674]
    PUSH16 RP0
    CALL c_636C6F756473
    ADJSP +4
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    LDI16 RP0,0x00B8
    PUSH16 RP0
    LDI16 RP0,0x0000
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
