; AHN-8 C relocatable module
.extern c_726564726177
.extern c_696E76616C69646174655F636F6E74726F6C
.extern c_7365745F6D656E75
.extern c_636C69636B
.global c_6B65795F6576656E74
.extern c_6D6F76655F706F696E746572
.extern c_61646A757374
.extern c_616374696F6E
.extern c_6D656E755F636C69636B
.extern c_77696E
.extern c_616374697665
.extern c_6D656E75
.extern c_6D6F64616C
.extern c_666F637573
.extern c_766F6C756D65
.extern c_7363726F6C6C
.extern c_65646974696E67
.extern c_64726167
.extern c_71756974
.extern c_7078
.extern c_7079
.extern c_6E616D65
.section .bss
.section .text
__module_init:
    RET

c_6B65795F6576656E74:
; C gui.h:52  void key_event(uint16_t k);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
; C ovl5_keys.c:4  if(modal){if(k==10||k==27){modal=0;redraw();}else if(k==AHN8_KEY_LEFT)move_pointer(px-4,py);else if(k==AHN8_KEY_RIGHT)mo
    LD R0,[c_6D6F64616C]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_6
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_12
L_11:
    LDI16 RP0,1
L_12:
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_726564726177
L_13:
    JMP L_10
L_9:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BNE L_14
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    JR L_15
L_14:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    JR L_17
L_16:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BNE L_18
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    JR L_19
L_18:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_20:
L_19:
L_17:
L_15:
L_10:
    LDI16 RP0,0
    JMP L_1
L_8:
L_6:
; C ovl5_keys.c:5  if(k==27){if(drag||menu||editing){drag=menu=editing=0;redraw();}else quit=1;return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BEQ +3
    JMP L_22
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BNE L_29
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_30
L_29:
    LDI16 RP0,1
L_30:
    OR R0,R1
    BNE L_27
; relaxed conditional jump
    LD R0,[c_65646974696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI R1,0
    ST [c_6D656E75+0],R0
    LDI R1,0
    ST [c_64726167+0],R0
    CALL c_726564726177
L_31:
    JR L_26
L_25:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_71756974+0],R0
L_26:
    LDI16 RP0,0
    JMP L_1
L_24:
L_22:
; C ovl5_keys.c:6  if(drag){if(k==10){click();return;}if(k==AHN8_KEY_LEFT)adjust(-4,0);if(k==AHN8_KEY_RIGHT)adjust(4,0);if(k==AHN8_KEY_UP)a
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_32
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    CALL c_636C69636B
    LDI16 RP0,0
    JMP L_1
L_37:
L_35:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BNE L_38
; relaxed conditional jump
    LDI16 RP0,0xFFFC
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_38:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BNE L_40
; relaxed conditional jump
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_40:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BNE L_42
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0xFFFC
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_42:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BNE L_44
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_44:
    LDI16 RP0,0
    JMP L_1
L_34:
L_32:
; C ovl5_keys.c:7  if(k==AHN8_KEY_F1){set_menu(menu==1?0:1);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0109
    CMP16 RP0,RP1
    BNE L_46
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_50
L_49:
    LDI16 RP0,0x0001
L_50:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_48:
L_46:
; C ovl5_keys.c:8  if(k==AHN8_KEY_F2){set_menu(menu==2?0:2);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0108
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_54
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_55
L_54:
    LDI16 RP0,0x0002
L_55:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_53:
L_51:
; C ovl5_keys.c:9  if(k==AHN8_KEY_F3){set_menu(menu==3?0:3);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x010A
    CMP16 RP0,RP1
    BNE L_56
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_60
L_59:
    LDI16 RP0,0x0003
L_60:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_58:
L_56:
; C ovl5_keys.c:10  if(menu&&k>='1'&&k<='5'){py=22+(k-'1')*14;px=menu==1?10:menu==2?52:108;move_pointer(px,py);menu_click();return;}
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,0
L_66:
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_64
L_63:
    LDI16 RP0,0
L_64:
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDI16 RP0,0x0016
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0031
    SUB16 RP0,RP1
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_7079+0],RP0
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_68
; relaxed conditional jump
    LDI16 RP0,0x000A
    JR L_69
L_68:
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_70
; relaxed conditional jump
    LDI16 RP0,0x0034
    JR L_71
L_70:
    LDI16 RP0,0x006C
L_71:
L_69:
    ST16 [c_7078+0],RP0
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    CALL c_6D656E755F636C69636B
    LDI16 RP0,0
    JMP L_1
L_67:
L_61:
; C ovl5_keys.c:11  if(active<8&&win[active].kind==DEMO&&!menu){
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_76
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_77
L_76:
    LDI16 RP0,0
L_77:
    OR R0,R1
    BEQ L_74
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_75
L_74:
    LDI16 RP0,0
L_75:
    OR R0,R1
    BNE +3
    JMP L_72
; C ovl5_keys.c:12  if(editing){for(n=0;name[n];n++);if(k==8&&n)name[n-1]=0;else if(k>=32&&k<127&&n<15){name[n]=(uint8_t)k;name[n+1]=0;}else
    LD R0,[c_65646974696E67]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_79
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_83:
    LDI16 RP0,c_6E616D65
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
L_84:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_83
L_85:
L_82:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_88
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_89
L_88:
    LDI16 RP0,0
L_89:
    OR R0,R1
    BEQ L_86
; relaxed conditional jump
    LDI16 RP0,c_6E616D65
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JMP L_87
L_86:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO L_94
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_95
L_94:
    LDI16 RP0,0
L_95:
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_93
L_92:
    LDI16 RP0,0
L_93:
    OR R0,R1
    BEQ L_90
; relaxed conditional jump
    LDI16 RP0,c_6E616D65
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_96:
    JR L_91
L_90:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_97
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    JR L_98
L_97:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_99
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_666F637573+0],R0
L_101:
L_99:
L_98:
L_91:
L_87:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
L_102:
    LDI16 RP0,0
    JMP L_1
L_81:
L_79:
; C ovl5_keys.c:13  if(k==9){old=focus;focus++;if(focus>8)focus=0;invalidate_control(old);invalidate_control(focus);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_104
; relaxed conditional jump
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LD R0,[c_666F637573]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_666F637573+0],R0
    MOV16 RP0,RP2
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLE L_107
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666F637573+0],R0
L_107:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_106:
L_104:
; C ovl5_keys.c:14  if(k==' '){action(focus);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_109
; relaxed conditional jump
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_616374696F6E
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_111:
L_109:
; C ovl5_keys.c:15  if(k=='['||k==']'){if(focus==4){if(k=='['&&volume)volume--;if(k==']'&&volume<15)volume++;}if(focus==5){if(k=='['&&scroll
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BEQ L_114
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_115
L_114:
    LDI16 RP0,1
L_115:
    OR R0,R1
    BNE +3
    JMP L_112
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ +3
    JMP L_117
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_122
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_123
L_122:
    LDI16 RP0,0
L_123:
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    MOV16 RP0,RP2
L_120:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_126
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_127
L_126:
    LDI16 RP0,0
L_127:
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    MOV16 RP0,RP2
L_124:
L_119:
L_117:
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BEQ +3
    JMP L_128
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_133
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_134
L_133:
    LDI16 RP0,0
L_134:
    OR R0,R1
    BEQ L_131
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
    MOV16 RP0,RP2
L_131:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_137
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_138
L_137:
    LDI16 RP0,0
L_138:
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
    MOV16 RP0,RP2
L_135:
L_130:
L_128:
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_116:
L_112:
L_78:
L_72:
; C ovl5_keys.c:17  if(k==AHN8_KEY_LEFT)move_pointer(px-4,py);if(k==AHN8_KEY_RIGHT)move_pointer(px+4,py);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BNE L_139
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_139:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BNE L_141
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_141:
; C ovl5_keys.c:18  if(k==AHN8_KEY_UP)move_pointer(px,py-4);if(k==AHN8_KEY_DOWN)move_pointer(px,py+4);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BNE L_143
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_143:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BNE L_145
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_145:
; C ovl5_keys.c:19  if(k==10)click();
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_147
; relaxed conditional jump
    CALL c_636C69636B
L_147:
L_3:
    LDI16 RP0,0
L_1:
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
