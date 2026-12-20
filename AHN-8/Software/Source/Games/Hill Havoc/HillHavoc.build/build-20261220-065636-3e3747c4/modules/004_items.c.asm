; AHN-8 C relocatable module
.global c_6974656D735F7265736574
.global c_74616B656E
.global c_7374756E74
.global c_726F746174696F6E
.global c_70726576696F75735F74696C74
.global c_616972
.section .bss
c_74616B656E:
.space 40
c_7374756E74:
.space 2
c_726F746174696F6E:
.space 2
c_70726576696F75735F74696C74:
.space 2
c_616972:
.space 1
.section .text
__module_init:
    RET

c_6974656D735F7265736574:
; C game.h:24  void items_reset(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
L_2:
L_4:
; C items.c:6  void items_reset(void){uint8_t i;for(i=0;i<40;i++)taken[i]=0;stunt=0;rotation=0;previous_tilt=0;air=0;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_6:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGE L_8
; relaxed conditional jump
    LDI16 RP0,c_74616B656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_6
L_8:
L_5:
    LDI16 RP0,0x0000
    ST16 [c_7374756E74+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_726F746174696F6E+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_70726576696F75735F74696C74+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_616972+0],R0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
