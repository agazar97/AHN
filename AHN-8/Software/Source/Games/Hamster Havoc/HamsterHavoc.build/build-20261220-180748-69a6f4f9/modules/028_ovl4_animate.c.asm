; AHN-8 C relocatable module
.extern c_74696C655F6174
.extern c_737072697465
.extern c_636C6F756473
.extern c_68616D737465725F617274
.global c_616E696D617465
.extern c_6278
.extern c_6279
.extern c_6B696E64
.extern c_616C697665
.extern c_636F756E74
.extern c_7374617465
.extern c_666C69676874
.extern c_736574746C65
.extern c_6472696674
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

c_616E696D617465:
; C state.h:24  void animate(void);
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
; C ovl4_animate.c:2  void animate(void){uint8_t i,pat;anim++;if((anim&3)==0){drift++;if(drift>=352)drift=0;clouds(anim,drift);}if((anim&7)==0
    LD R0,[c_616E696D]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_616E696D+0],R0
    MOV16 RP0,RP2
    LD R0,[c_616E696D]
    LDI R1,0
    ANDI R0,3
    LDI R1,0
    OR R0,R1
    BNE L_6
; relaxed conditional jump
    LD16 RP0,[c_6472696674]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_6472696674+0],RP0
    MOV16 RP0,RP2
    LD16 RP0,[c_6472696674]
    LDI16 RP1,0x0160
    CMP16 RP0,RP1
    BLO L_9
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_6472696674+0],RP0
L_9:
    LD R0,[c_616E696D]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_6472696674]
    PUSH16 RP0
    CALL c_636C6F756473
    ADJSP +4
L_8:
L_6:
    LD R0,[c_616E696D]
    LDI R1,0
    ANDI R0,7
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_11
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_15:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_17
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LD R0,[c_616E696D]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x0010
    JR L_24
L_23:
    LDI16 RP0,0x0011
L_24:
    LDI R1,0
    STXI [RP3+1],R0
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
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
L_22:
L_18:
L_16:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_15
L_17:
L_14:
L_13:
L_11:
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_30
L_29:
    LDI16 RP0,0
L_30:
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    LDI16 RP0,0x00B8
    PUSH16 RP0
    LD R0,[c_616E696D]
    LDI R1,0
    ANDI R0,31
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
L_25:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
