; AHN-8 C relocatable module
.global c_696E737472756D656E745F696E6974
.global c_696E737472756D656E745F6170706C79
.global c_696E737472756D656E745F6B6579
.global c_696E737472756D656E745F64726177
.extern c_7468656D655F6E6F7465
.extern c_6B696C6C5F766F696365
.extern c_746578745F6174
.extern c_707574
.extern c_646967697473
.global c_696E737472756D656E745F6D6F6465
.global c_706172616D65746572
.global c_696E737472756D656E7473
.global c_64656661756C7473
.extern c_6368616E6E656C
.section .bss
c_696E737472756D656E745F6D6F6465:
.space 1
c_706172616D65746572:
.space 1
c_696E737472756D656E7473:
.space 128
c_64656661756C7473:
.space 16
.section .text
__module_init:
; C instrument.c:6  uint8_t defaults[16]={0,75,128,16,60,160,0,12,30,4,255,1,18,120,5,0};
    LDI16 RP0,c_64656661756C7473
    LDI16 RP1,init_0
    LDI16 RP2,16
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    RET

c_696E737472756D656E745F696E6974:
; C instrument.h:5  void instrument_init(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_3:
L_5:
L_6:
; C instrument.c:8  void instrument_init(void) { uint8_t c,i; for(c=0;c<8;++c) { for(i=0;i<16;++i) instruments[(c<<4)+i]=defaults[i]; instru
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_11
L_8:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_17
L_14:
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_64656661756C7473
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_15:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_17:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT L_14
; relaxed conditional jump
L_16:
L_13:
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0028
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0019
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x003C
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E737472756D656E745F6170706C79
    ADJSP +2
L_12:
L_9:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_11:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_8
L_10:
L_7:
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_696E737472756D656E745F6170706C79:
; C instrument.h:6  void instrument_apply(uint8_t c);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_19:
L_21:
; C instrument.c:7  void instrument_apply(uint8_t c) { uint8_t i; volatile uint8_t *p=(volatile uint8_t *)0xF214; (*(volatile uint8_t *)0xF2
    LDI16 RP0,0xF214
    STXI16 [RP3+2],RP0
L_22:
    LDI16 RP0,0xF202
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_27
L_24:
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_25:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_27:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BLT L_24
; relaxed conditional jump
L_26:
L_23:
L_20:
    LDI16 RP0,0
L_18:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_696E737472756D656E745F6B6579:
; C instrument.h:7  void instrument_key(uint8_t k,uint8_t ext);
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
L_29:
L_31:
L_32:
; C instrument.c:9  void instrument_key(uint8_t k,uint8_t ext) { uint8_t i,v; if(ext) { if(k==117 && parameter) --parameter; if(k==114 && pa
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_33
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_38
; relaxed conditional jump
    LD R0,[c_706172616D65746572]
    LDI R1,0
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
    LD R0,[c_706172616D65746572]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_706172616D65746572+0],R0
L_36:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    BNE L_42
; relaxed conditional jump
    LD R0,[c_706172616D65746572]
    LDI R1,0
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_43
L_42:
    LDI16 RP0,0
L_43:
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LD R0,[c_706172616D65746572]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [c_706172616D65746572+0],R0
L_40:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x006B
    CMP16 RP0,RP1
    BEQ L_46
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0074
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_47
L_46:
    LDI16 RP0,1
L_47:
    OR R0,R1
    BNE +3
    JMP L_44
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LD R2,[c_706172616D65746572]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_696E737472756D656E7473
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x006B
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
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
    LDXI R0,[RP3+3]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_49:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0074
    CMP16 RP0,RP1
    BNE L_55
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_53:
    LDI16 RP0,c_696E737472756D656E7473
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E737472756D656E745F6170706C79
    ADJSP +2
L_48:
L_44:
L_35:
    JMP L_34
L_33:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_57
; relaxed conditional jump
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    INC16 RP0
    ANDI R0,7
    LDI R1,0
    LDI R1,0
    ST [c_6368616E6E656C+0],R0
L_59:
    JMP L_58
L_57:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BNE L_60
; relaxed conditional jump
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6B696C6C5F766F696365
    ADJSP +2
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    CALL c_7468656D655F6E6F7465
    ADJSP +4
L_62:
    JMP L_61
L_60:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BEQ +3
    JMP L_63
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_70
L_67:
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_64656661756C7473
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_68:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_70:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BLT L_67
; relaxed conditional jump
L_69:
L_66:
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E737472756D656E745F6170706C79
    ADJSP +2
L_65:
L_63:
L_61:
L_58:
L_34:
L_30:
    LDI16 RP0,0
L_28:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_696E737472756D656E745F64726177:
; C instrument.h:8  void instrument_draw(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_72:
L_74:
L_75:
L_76:
L_77:
; C instrument.c:10  void instrument_draw(void) { uint8_t i,j,v; const char *name; text_at(1,0,"AHN TRACKER  V031  FM EDITOR"); text_at(1,2,"
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x003A
    LD R2,[c_6368616E6E656C]
    LDI R3,0
    ADD16 RP0,RP1
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_82
L_79:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BNE +3
    JMP L_85
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE +3
    JMP L_86
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE +3
    JMP L_87
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE +3
    JMP L_88
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE +3
    JMP L_89
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE +3
    JMP L_90
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE +3
    JMP L_91
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE +3
    JMP L_92
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE +3
    JMP L_93
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE +3
    JMP L_94
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE +3
    JMP L_95
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BNE +3
    JMP L_96
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BNE +3
    JMP L_97
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE +3
    JMP L_98
    JMP L_99
L_85:
    LDI16 RP0,str_2
    STXI16 [RP3+3],RP0
    JMP L_84
L_86:
    LDI16 RP0,str_3
    STXI16 [RP3+3],RP0
    JMP L_84
L_87:
    LDI16 RP0,str_4
    STXI16 [RP3+3],RP0
    JR L_84
L_88:
    LDI16 RP0,str_5
    STXI16 [RP3+3],RP0
    JR L_84
L_89:
    LDI16 RP0,str_6
    STXI16 [RP3+3],RP0
    JR L_84
L_90:
    LDI16 RP0,str_7
    STXI16 [RP3+3],RP0
    JR L_84
L_91:
    LDI16 RP0,str_8
    STXI16 [RP3+3],RP0
    JR L_84
L_92:
    LDI16 RP0,str_9
    STXI16 [RP3+3],RP0
    JR L_84
L_93:
    LDI16 RP0,str_10
    STXI16 [RP3+3],RP0
    JR L_84
L_94:
    LDI16 RP0,str_11
    STXI16 [RP3+3],RP0
    JR L_84
L_95:
    LDI16 RP0,str_12
    STXI16 [RP3+3],RP0
    JR L_84
L_96:
    LDI16 RP0,str_13
    STXI16 [RP3+3],RP0
    JR L_84
L_97:
    LDI16 RP0,str_14
    STXI16 [RP3+3],RP0
    JR L_84
L_98:
    LDI16 RP0,str_15
    STXI16 [RP3+3],RP0
    JR L_84
L_99:
    LDI16 RP0,str_16
    STXI16 [RP3+3],RP0
    JR L_84
L_84:
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LD R0,[c_6368616E6E656C]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_706172616D65746572]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_100
; relaxed conditional jump
    LDI16 RP0,0x0009
    JR L_101
L_100:
    LDI16 RP0,0x0000
L_101:
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_646967697473
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_106
L_103:
    LDI16 RP0,0x0014
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGE L_107
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_108
L_107:
    LDI16 RP0,0x0001
L_108:
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_104:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_106:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT L_103
; relaxed conditional jump
L_105:
L_102:
L_83:
L_80:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_82:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BGE +3
    JMP L_79
L_81:
L_78:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_17
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_18
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_19
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_73:
    LDI16 RP0,0
L_71:
    LDI16 RP1,12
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
str_0:
    .byte 65,72,78,32,84,82,65,67,75,69,82,32,32,86,48,51
    .byte 49,32,32,70,77,32,69,68,73,84,79,82,0
str_1:
    .byte 67,72,65,78,78,69,76,0
str_2:
    .byte 70,76,65,71,83,0
str_3:
    .byte 86,79,76,85,77,69,0
str_4:
    .byte 80,65,78,0
str_5:
    .byte 82,65,84,73,79,0
str_6:
    .byte 70,77,32,73,78,68,69,88,0
str_7:
    .byte 77,79,68,32,76,69,86,69,76,0
str_8:
    .byte 67,32,65,84,84,65,67,75,0
str_9:
    .byte 67,32,68,69,67,65,89,0
str_10:
    .byte 67,32,83,85,83,84,65,73,78,0
str_11:
    .byte 67,32,82,69,76,69,65,83,69,0
str_12:
    .byte 67,32,76,69,86,69,76,0
str_13:
    .byte 77,32,65,84,84,65,67,75,0
str_14:
    .byte 77,32,68,69,67,65,89,0
str_15:
    .byte 77,32,83,85,83,84,65,73,78,0
str_16:
    .byte 77,32,82,69,76,69,65,83,69,0
str_17:
    .byte 85,80,32,68,79,87,78,32,83,69,76,69,67,84,32,32
    .byte 76,69,70,84,32,82,73,71,72,84,32,69,68,73,84,0
str_18:
    .byte 84,65,66,32,67,72,65,78,78,69,76,32,32,83,80,65
    .byte 67,69,32,65,85,68,73,84,73,79,78,0
str_19:
    .byte 66,65,67,75,83,80,65,67,69,32,82,69,83,69,84,32
    .byte 32,70,53,32,80,65,84,84,69,82,78,0
init_0:
    .byte 0,75,128,16,60,160,0,12,30,4,255,1,18,120,5,0
