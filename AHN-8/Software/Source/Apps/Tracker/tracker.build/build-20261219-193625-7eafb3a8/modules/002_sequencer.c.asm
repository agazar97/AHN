; AHN-8 C relocatable module
.global c_73657175656E6365725F7469636B
.global c_73657175656E6365725F746F67676C65
.extern c_7468656D655F6E6F7465
.extern c_6B696C6C5F766F696365
.extern c_73696C656E6365
.global c_7068617365
.global c_6175646974696F6E
.global c_706C61795F6F72646572
.extern c_6F72646572
.extern c_6F726465725F636F756E74
.extern c_656469745F7061747465726E
.extern c_706C61795F7061747465726E
.extern c_736F6E675F6D6F6465
.extern c_62706D
.extern c_706C6179696E67
.extern c_706C6179726F77
.section .bss
c_7068617365:
.space 2
c_6175646974696F6E:
.space 1
c_706C61795F6F72646572:
.space 1
.section .text
__module_init:
    RET

c_73657175656E6365725F7469636B:
; C tracker.h:11  void sequencer_tick(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
; C sequencer.c:6  void sequencer_tick(void) { uint8_t c,n; uint16_t i; if(!playing) { if(++audition>=12) { audition=0; silence(); } return
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LD R0,[c_6175646974696F6E]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6175646974696F6E+0],R0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT L_10
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6175646974696F6E+0],R0
    CALL c_73696C656E6365
L_12:
L_10:
    LDI16 RP0,0
    JMP L_1
L_9:
L_7:
    LD16 RP0,[c_7068617365]
    LD R2,[c_62706D]
    LDI R3,0
    ADD16 RP0,RP1
    ST16 [c_7068617365+0],RP0
    LD16 RP0,[c_7068617365]
    LDI16 RP1,0x0384
    CMP16 RP0,RP1
    BHS L_13
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_13:
    LD16 RP0,[c_7068617365]
    LDI16 RP1,0x0384
    SUB16 RP0,RP1
    ST16 [c_7068617365+0],RP0
    LD R0,[c_706C61795F7061747465726E]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    PUSH16 RP0
    LD R0,[c_706C6179726F77]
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
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_19
L_16:
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+2],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BNE L_21
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    JR L_22
L_21:
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_23:
L_22:
L_20:
L_17:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_19:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_16
L_18:
L_15:
    LD R0,[c_706C6179726F77]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_706C6179726F77+0],R0
    LD R0,[c_706C6179726F77]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LD R0,[c_736F6E675F6D6F6465]
    LDI R1,0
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
    LD R0,[c_706C61795F6F72646572]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_706C61795F6F72646572+0],R0
    LD R0,[c_706C61795F6F72646572]
    LDI R1,0
    LD R2,[c_6F726465725F636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_30
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C61795F6F72646572+0],R0
L_30:
    LDI16 RP0,c_6F72646572
    LD R2,[c_706C61795F6F72646572]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    ST [c_706C61795F7061747465726E+0],R0
L_29:
L_25:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_73657175656E6365725F746F67676C65:
; C tracker.h:12  void sequencer_toggle(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
L_33:
; C sequencer.c:5  void sequencer_toggle(void) { silence(); playing=!playing; playrow=0; phase=900; audition=0; play_order=0; play_pattern=
    CALL c_73696C656E6365
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_706C6179696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C6179726F77+0],R0
    LDI16 RP0,0x0384
    ST16 [c_7068617365+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6175646974696F6E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C61795F6F72646572+0],R0
    LD R0,[c_736F6E675F6D6F6465]
    LDI R1,0
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDX R0,[RP0]
    LDI R1,0
    JR L_36
L_35:
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
L_36:
    LDI R1,0
    ST [c_706C61795F7061747465726E+0],R0
L_34:
    LDI16 RP0,0
L_32:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
