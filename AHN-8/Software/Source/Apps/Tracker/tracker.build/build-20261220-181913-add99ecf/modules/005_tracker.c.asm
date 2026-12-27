; AHN-8 C relocatable module
.extern c_736F6E675F696E6974
.extern c_736F6E675F73656C656374
.global c_747261636B65725F696E6974
.global c_747261636B65725F6B6579
.extern c_73657175656E6365725F746F67676C65
.extern c_7468656D655F6E6F7465
.extern c_6B696C6C5F766F696365
.global c_726F77
.global c_6368616E6E656C
.global c_6F6374617665
.global c_62706D
.global c_706C6179696E67
.global c_706C6179726F77
.extern c_656469745F7061747465726E
.extern c_736F6E675F6D6F6465
.section .bss
c_726F77:
.space 1
c_6368616E6E656C:
.space 1
c_6F6374617665:
.space 1
c_62706D:
.space 1
c_706C6179696E67:
.space 1
c_706C6179726F77:
.space 1
.section .text
__module_init:
; C tracker.c:4  uint8_t row,channel,octave=2,bpm=120,playing,playrow;
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_6F6374617665+0],R0
    LDI16 RP0,0x0078
    LDI R1,0
    ST [c_62706D+0],R0
    RET

c_747261636B65725F696E6974:
; C tracker.h:7  void tracker_init(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C tracker.c:5  void tracker_init(void) { song_init(); }
    CALL c_736F6E675F696E6974
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_747261636B65725F6B6579:
; C tracker.h:8  void tracker_key(uint8_t k,uint8_t ext);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_5:
L_7:
L_8:
; C tracker.c:6  void tracker_key(uint8_t k,uint8_t ext) { uint8_t n; uint16_t i; if(ext) { if(k==113) { pattern[((uint16_t)row<<3)+chann
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_9
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0071
    CMP16 RP0,RP1
    BNE L_12
; relaxed conditional jump
    LDI16 RP0,0xE000
    PUSH16 RP0
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_726F77]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LD R2,[c_6368616E6E656C]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LD R0,[c_726F77]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_726F77+0],R0
L_14:
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_15
; relaxed conditional jump
    LD R0,[c_726F77]
    LDI R1,0
    LDI16 RP1,0x003F
    ADD16 RP0,RP1
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_726F77+0],R0
L_15:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    BNE L_17
; relaxed conditional jump
    LD R0,[c_726F77]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_726F77+0],R0
L_17:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x006B
    CMP16 RP0,RP1
    BNE L_19
; relaxed conditional jump
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    ANDI R0,7
    LDI R1,0
    LDI R1,0
    ST [c_6368616E6E656C+0],R0
L_19:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0074
    CMP16 RP0,RP1
    BNE L_21
; relaxed conditional jump
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    INC16 RP0
    ANDI R0,7
    LDI R1,0
    LDI R1,0
    ST [c_6368616E6E656C+0],R0
L_21:
L_11:
    JMP L_10
L_9:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BNE L_23
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736F6E675F6D6F6465+0],R0
    CALL c_73657175656E6365725F746F67676C65
L_25:
    JMP L_24
L_23:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_28
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,0
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F6E675F73656C656374
    ADJSP +2
    JMP L_27
L_26:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0083
    CMP16 RP0,RP1
    BNE L_32
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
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
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL c_736F6E675F73656C656374
    ADJSP +2
    JMP L_31
L_30:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0071
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LDI16 RP0,0xE000
    PUSH16 RP0
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_726F77]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LD R2,[c_6368616E6E656C]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LD R0,[c_726F77]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_726F77+0],R0
L_36:
    JMP L_35
L_34:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_39
; relaxed conditional jump
    LD R0,[c_6F6374617665]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_40
L_39:
    LDI16 RP0,0
L_40:
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LD R0,[c_6F6374617665]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6F6374617665+0],R0
    JMP L_38
L_37:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_43
; relaxed conditional jump
    LD R0,[c_6F6374617665]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_44
L_43:
    LDI16 RP0,0
L_44:
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LD R0,[c_6F6374617665]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_6F6374617665+0],R0
    JMP L_42
L_41:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_47
; relaxed conditional jump
    LD R0,[c_62706D]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_48
L_47:
    LDI16 RP0,0
L_48:
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LD R0,[c_62706D]
    LDI R1,0
    LDI16 RP1,0x0005
    SUB16 RP0,RP1
    LDI R1,0
    ST [c_62706D+0],R0
    JMP L_46
L_45:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LD R0,[c_62706D]
    LDI R1,0
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LD R0,[c_62706D]
    LDI R1,0
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    LDI R1,0
    ST [c_62706D+0],R0
    JMP L_50
L_49:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_53
; relaxed conditional jump
    LDI16 RP0,0xE000
    PUSH16 RP0
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_726F77]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LD R2,[c_6368616E6E656C]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LD R0,[c_726F77]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_726F77+0],R0
L_55:
    JMP L_54
L_53:
    LDI16 RP0,0x00FF
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BNE L_57
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_57:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
L_59:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0022
    CMP16 RP0,RP1
    BNE L_61
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+2],R0
L_61:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BNE L_63
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+2],R0
L_63:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0021
    CMP16 RP0,RP1
    BNE L_65
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    STXI [RP3+2],R0
L_65:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x002A
    CMP16 RP0,RP1
    BNE L_67
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    STXI [RP3+2],R0
L_67:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    BNE L_69
; relaxed conditional jump
    LDI16 RP0,0x0006
    LDI R1,0
    STXI [RP3+2],R0
L_69:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0032
    CMP16 RP0,RP1
    BNE L_71
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    STXI [RP3+2],R0
L_71:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0033
    CMP16 RP0,RP1
    BNE L_73
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+2],R0
L_73:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BNE L_75
; relaxed conditional jump
    LDI16 RP0,0x0009
    LDI R1,0
    STXI [RP3+2],R0
L_75:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x003B
    CMP16 RP0,RP1
    BNE L_77
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+2],R0
L_77:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x003A
    CMP16 RP0,RP1
    BNE L_79
; relaxed conditional jump
    LDI16 RP0,0x000B
    LDI R1,0
    STXI [RP3+2],R0
L_79:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BNE +3
    JMP L_81
    LDI16 RP0,0x0001
    PUSH16 RP0
    LD R0,[c_6F6374617665]
    LDI R1,0
    LDI16 RP1,0x000C
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LD R0,[c_726F77]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LD R2,[c_6368616E6E656C]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+3],RP0
    LDI16 RP0,0xE000
    PUSH16 RP0
    LD R0,[c_656469745F7061747465726E]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+3]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_84:
    LD R0,[c_726F77]
    LDI R1,0
    INC16 RP0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    ST [c_726F77+0],R0
L_83:
L_81:
L_56:
L_54:
L_50:
L_46:
L_42:
L_38:
L_35:
L_31:
L_27:
L_24:
L_10:
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,10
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
