; AHN-8 C relocatable module
.extern c_64697274795F6F75746C696E65
.extern c_64697274795F6D6F64616C
.extern c_64697274795F77696E646F77
.extern c_696E76616C69646174655F636F6E74726F6C
.extern c_696E76616C69646174655F6469736B5F65646974
.extern c_696E76616C69646174655F6469736B5F73656C656374696F6E
.extern c_7365745F6D656E75
.extern c_636C69636B
.global c_6B65795F6576656E74
.extern c_6D6F76655F706F696E746572
.extern c_61646A757374
.extern c_616374696F6E
.extern c_6D656E755F636C69636B
.extern c_62726F777365725F72656672657368
.extern c_62726F777365725F7570
.extern c_62726F777365725F6D6F7665
.extern c_62726F777365725F6163746976617465
.extern c_62726F777365725F626567696E
.extern c_62726F777365725F63616E63656C
.extern c_62726F777365725F696E707574
.extern c_62726F777365725F6D61726B
.extern c_62726F777365725F7061737465
.extern c_62726F777365725F64656C657465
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
.extern c_6478
.extern c_6479
.extern c_6477
.extern c_6468
.extern c_6E616D65
.extern c_656469745F6D6F6465
.extern c_636F6E6669726D5F64656C657465
.extern c_73656C6563746564
.extern c_6669727374
.section .bss
.section .text
__module_init:
    RET

c_6B65795F6576656E74:
; C gui.h:64  void key_event(uint16_t k);
    LDI16 RP1,14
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
L_6:
; C ovl5_keys.c:6  if(active<8&&win[active].kind==DISK&&edit_mode){uint8_t was=edit_mode;browser_input(k);if(was&&edit_mode)invalidate_disk
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_11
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
    LDI16 RP1,0x0003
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
    LDI16 RP0,0
L_12:
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_10
L_9:
    LDI16 RP0,0
L_10:
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
L_14:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_62726F777365725F696E707574
    ADJSP +2
    LDXI R0,[RP3+6]
    LDI R1,0
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,0
L_18:
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    CALL c_696E76616C69646174655F6469736B5F65646974
    JR L_16
L_15:
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
L_16:
    LDI16 RP0,0
    JMP L_1
L_13:
L_7:
; C ovl5_keys.c:7  if(active<8&&win[active].kind==DISK&&confirm_delete){if(k=='y'||k=='Y')browser_delete();else browser_cancel();invalidate
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_23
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
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LD R0,[c_636F6E6669726D5F64656C657465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_22
L_21:
    LDI16 RP0,0
L_22:
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0079
    CMP16 RP0,RP1
    BEQ L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0059
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    CALL c_62726F777365725F64656C657465
    JR L_27
L_26:
    CALL c_62726F777365725F63616E63656C
L_27:
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_25:
L_19:
; C ovl5_keys.c:8  if(modal){if(k==10||k==27){modal=0;dirty_modal();}else if(k==AHN8_KEY_LEFT)move_pointer(px-4,py);else if(k==AHN8_KEY_RIG
    LD R0,[c_6D6F64616C]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_30
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_35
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
    JR L_36
L_35:
    LDI16 RP0,1
L_36:
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F64616C+0],R0
    CALL c_64697274795F6D6F64616C
L_37:
    JMP L_34
L_33:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BNE L_38
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    JR L_39
L_38:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BNE L_40
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    JR L_41
L_40:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BNE L_42
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
    JR L_43
L_42:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BNE L_44
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_44:
L_43:
L_41:
L_39:
L_34:
    LDI16 RP0,0
    JMP L_1
L_32:
L_30:
; C ovl5_keys.c:9  if(k==27){if(drag||menu||editing){if(drag){drag=0;dirty_outline(dx,dy,dw,dh);}if(menu)set_menu(0);if(editing){editing=0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BEQ +3
    JMP L_46
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BNE L_53
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_54
L_53:
    LDI16 RP0,1
L_54:
    OR R0,R1
    BNE L_51
; relaxed conditional jump
    LD R0,[c_65646974696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,1
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BEQ L_56
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_64726167+0],R0
    LD16 RP0,[c_6478]
    PUSH16 RP0
    LD16 RP0,[c_6479]
    PUSH16 RP0
    LD16 RP0,[c_6477]
    PUSH16 RP0
    LD16 RP0,[c_6468]
    PUSH16 RP0
    CALL c_64697274795F6F75746C696E65
    ADJSP +8
L_58:
L_56:
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
L_59:
    LD R0,[c_65646974696E67]
    LDI R1,0
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
L_63:
L_61:
L_55:
    JR L_50
L_49:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_71756974+0],R0
L_50:
    LDI16 RP0,0
    JMP L_1
L_48:
L_46:
; C ovl5_keys.c:10  if(drag){if(k==10){click();return;}if(k==AHN8_KEY_LEFT)adjust(-4,0);if(k==AHN8_KEY_RIGHT)adjust(4,0);if(k==AHN8_KEY_UP)a
    LD R0,[c_64726167]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_64
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_67
; relaxed conditional jump
    CALL c_636C69636B
    LDI16 RP0,0
    JMP L_1
L_69:
L_67:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BNE L_70
; relaxed conditional jump
    LDI16 RP0,0xFFFC
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_70:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BNE L_72
; relaxed conditional jump
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_72:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BNE L_74
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0xFFFC
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_74:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BNE L_76
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    CALL c_61646A757374
    ADJSP +4
L_76:
    LDI16 RP0,0
    JMP L_1
L_66:
L_64:
; C ovl5_keys.c:11  if(k==AHN8_KEY_F1){set_menu(menu==1?0:1);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0109
    CMP16 RP0,RP1
    BNE L_78
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_81
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_82
L_81:
    LDI16 RP0,0x0001
L_82:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_80:
L_78:
; C ovl5_keys.c:12  if(k==AHN8_KEY_F2){set_menu(menu==2?0:2);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0108
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_86
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_87
L_86:
    LDI16 RP0,0x0002
L_87:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_85:
L_83:
; C ovl5_keys.c:13  if(k==AHN8_KEY_F3){set_menu(menu==3?0:3);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x010A
    CMP16 RP0,RP1
    BNE L_88
; relaxed conditional jump
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_91
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_92
L_91:
    LDI16 RP0,0x0003
L_92:
    LDI R1,0
    PUSH16 RP0
    CALL c_7365745F6D656E75
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_90:
L_88:
; C ovl5_keys.c:14  if(menu&&k>='1'&&k<='5'){py=22+(k-'1')*14;px=menu==1?10:menu==2?52:108;move_pointer(px,py);menu_click();return;}
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BEQ L_97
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
    JR L_98
L_97:
    LDI16 RP0,0
L_98:
    OR R0,R1
    BEQ L_95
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
    JR L_96
L_95:
    LDI16 RP0,0
L_96:
    OR R0,R1
    BEQ L_93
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
    BNE L_100
; relaxed conditional jump
    LDI16 RP0,0x000A
    JR L_101
L_100:
    LD R0,[c_6D656E75]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LDI16 RP0,0x0034
    JR L_103
L_102:
    LDI16 RP0,0x006C
L_103:
L_101:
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
L_99:
L_93:
; C ovl5_keys.c:15  if(active<8&&win[active].kind==DISK&&!menu){
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_108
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
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_109
L_108:
    LDI16 RP0,0
L_109:
    OR R0,R1
    BEQ L_106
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
    JR L_107
L_106:
    LDI16 RP0,0
L_107:
    OR R0,R1
    BNE +3
    JMP L_104
; C ovl5_keys.c:16  if(k=='n'||k=='N'){browser_begin(1);invalidate_disk_edit();return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x006E
    CMP16 RP0,RP1
    BEQ L_113
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_114
L_113:
    LDI16 RP0,1
L_114:
    OR R0,R1
    BEQ L_111
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_62726F777365725F626567696E
    ADJSP +2
    CALL c_696E76616C69646174655F6469736B5F65646974
    LDI16 RP0,0
    JMP L_1
L_115:
L_111:
; C ovl5_keys.c:17  if(k==AHN8_KEY_F2){browser_begin(2);invalidate_disk_edit();return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0108
    CMP16 RP0,RP1
    BNE L_116
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_62726F777365725F626567696E
    ADJSP +2
    CALL c_696E76616C69646174655F6469736B5F65646974
    LDI16 RP0,0
    JMP L_1
L_118:
L_116:
; C ovl5_keys.c:18  if(k=='d'||k=='D'){browser_delete();invalidate_window(active);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    BEQ L_121
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0044
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_122
L_121:
    LDI16 RP0,1
L_122:
    OR R0,R1
    BEQ L_119
; relaxed conditional jump
    CALL c_62726F777365725F64656C657465
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_123:
L_119:
; C ovl5_keys.c:19  if(k=='c'||k=='C'){browser_mark(1);invalidate_disk_edit();return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0063
    CMP16 RP0,RP1
    BEQ L_126
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0043
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_127
L_126:
    LDI16 RP0,1
L_127:
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_62726F777365725F6D61726B
    ADJSP +2
    CALL c_696E76616C69646174655F6469736B5F65646974
    LDI16 RP0,0
    JMP L_1
L_128:
L_124:
; C ovl5_keys.c:20  if(k=='x'||k=='X'){browser_mark(2);invalidate_disk_edit();return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    BEQ L_131
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0058
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_132
L_131:
    LDI16 RP0,1
L_132:
    OR R0,R1
    BEQ L_129
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_62726F777365725F6D61726B
    ADJSP +2
    CALL c_696E76616C69646174655F6469736B5F65646974
    LDI16 RP0,0
    JMP L_1
L_133:
L_129:
; C ovl5_keys.c:21  if(k=='p'||k=='P'){browser_paste();invalidate_window(active);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BEQ L_136
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0050
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_137
L_136:
    LDI16 RP0,1
L_137:
    OR R0,R1
    BEQ L_134
; relaxed conditional jump
    CALL c_62726F777365725F7061737465
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_138:
L_134:
; C ovl5_keys.c:22  if(k==AHN8_KEY_UP){old=selected;old_first=first;browser_move(-1);if(old_first!=first)invalidate_window(active);else if(o
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BEQ +3
    JMP L_139
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LD16 RP0,[c_6669727374]
    STXI16 [RP3+4],RP0
    LDI16 RP0,0xFFFF
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    PUSH16 RP0
    CALL c_62726F777365725F6D6F7665
    ADJSP +2
    LDXI16 RP0,[RP3+4]
    LD16 RP1,[c_6669727374]
    CMP16 RP0,RP1
    BEQ L_142
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    JR L_143
L_142:
    LDXI R0,[RP3+3]
    LDI R1,0
    LD R2,[c_73656C6563746564]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_144
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F6469736B5F73656C656374696F6E
    ADJSP +4
L_144:
L_143:
    LDI16 RP0,0
    JMP L_1
L_141:
L_139:
; C ovl5_keys.c:23  if(k==AHN8_KEY_DOWN){old=selected;old_first=first;browser_move(1);if(old_first!=first)invalidate_window(active);else if(
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BEQ +3
    JMP L_146
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LD16 RP0,[c_6669727374]
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    PUSH16 RP0
    CALL c_62726F777365725F6D6F7665
    ADJSP +2
    LDXI16 RP0,[RP3+4]
    LD16 RP1,[c_6669727374]
    CMP16 RP0,RP1
    BEQ L_149
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    JR L_150
L_149:
    LDXI R0,[RP3+3]
    LDI R1,0
    LD R2,[c_73656C6563746564]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_151
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F6469736B5F73656C656374696F6E
    ADJSP +4
L_151:
L_150:
    LDI16 RP0,0
    JMP L_1
L_148:
L_146:
; C ovl5_keys.c:24  if(k==10||k==AHN8_KEY_RIGHT){browser_activate();invalidate_window(active);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_155
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_156
L_155:
    LDI16 RP0,1
L_156:
    OR R0,R1
    BEQ L_153
; relaxed conditional jump
    CALL c_62726F777365725F6163746976617465
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_157:
L_153:
; C ovl5_keys.c:25  if(k==8||k==AHN8_KEY_LEFT){browser_up();invalidate_window(active);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BEQ L_160
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_161
L_160:
    LDI16 RP0,1
L_161:
    OR R0,R1
    BEQ L_158
; relaxed conditional jump
    CALL c_62726F777365725F7570
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_162:
L_158:
; C ovl5_keys.c:26  if(k=='r'||k=='R'){browser_refresh();invalidate_window(active);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    BEQ L_165
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0052
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_166
L_165:
    LDI16 RP0,1
L_166:
    OR R0,R1
    BEQ L_163
; relaxed conditional jump
    CALL c_62726F777365725F72656672657368
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_167:
L_163:
L_110:
L_104:
; C ovl5_keys.c:28  if(active<8&&win[active].kind==DEMO&&!menu){
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_172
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
    JR L_173
L_172:
    LDI16 RP0,0
L_173:
    OR R0,R1
    BEQ L_170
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
    JR L_171
L_170:
    LDI16 RP0,0
L_171:
    OR R0,R1
    BNE +3
    JMP L_168
; C ovl5_keys.c:29  if(editing){for(n=0;name[n];n++);if(k==8&&n)name[n-1]=0;else if(k>=32&&k<127&&n<15){name[n]=(uint8_t)k;name[n+1]=0;}else
    LD R0,[c_65646974696E67]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_175
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_179:
    LDI16 RP0,c_6E616D65
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_181
; relaxed conditional jump
L_180:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_179
L_181:
L_178:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_184
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_185
L_184:
    LDI16 RP0,0
L_185:
    OR R0,R1
    BEQ L_182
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
    JMP L_183
L_182:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO L_190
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
    JR L_191
L_190:
    LDI16 RP0,0
L_191:
    OR R0,R1
    BEQ L_188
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
    JR L_189
L_188:
    LDI16 RP0,0
L_189:
    OR R0,R1
    BEQ L_186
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
L_192:
    JR L_187
L_186:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_193
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    JR L_194
L_193:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_195
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_666F637573+0],R0
L_197:
L_195:
L_194:
L_187:
L_183:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_198
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
L_198:
    LDI16 RP0,0
    JMP L_1
L_177:
L_175:
; C ovl5_keys.c:30  if(k==9){old=focus;focus++;if(focus>8)focus=0;invalidate_control(old);invalidate_control(focus);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_200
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
    BLE L_203
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666F637573+0],R0
L_203:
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
L_202:
L_200:
; C ovl5_keys.c:31  if(k==' '){action(focus);return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_205
; relaxed conditional jump
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_616374696F6E
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_207:
L_205:
; C ovl5_keys.c:32  if(k=='['||k==']'){if(focus==4){if(k=='['&&volume)volume--;if(k==']'&&volume<15)volume++;}if(focus==5){if(k=='['&&scroll
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BEQ L_210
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
    JR L_211
L_210:
    LDI16 RP0,1
L_211:
    OR R0,R1
    BNE +3
    JMP L_208
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ +3
    JMP L_213
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_218
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_219
L_218:
    LDI16 RP0,0
L_219:
    OR R0,R1
    BEQ L_216
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    MOV16 RP0,RP2
L_216:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_222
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
    JR L_223
L_222:
    LDI16 RP0,0
L_223:
    OR R0,R1
    BEQ L_220
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    MOV16 RP0,RP2
L_220:
L_215:
L_213:
    LD R0,[c_666F637573]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BEQ +3
    JMP L_224
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_229
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_230
L_229:
    LDI16 RP0,0
L_230:
    OR R0,R1
    BEQ L_227
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
    MOV16 RP0,RP2
L_227:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_233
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
    JR L_234
L_233:
    LDI16 RP0,0
L_234:
    OR R0,R1
    BEQ L_231
; relaxed conditional jump
    LD R0,[c_7363726F6C6C]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_7363726F6C6C+0],R0
    MOV16 RP0,RP2
L_231:
L_226:
L_224:
    LD R0,[c_666F637573]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E76616C69646174655F636F6E74726F6C
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_212:
L_208:
L_174:
L_168:
; C ovl5_keys.c:34  if(k==AHN8_KEY_LEFT)move_pointer(px-4,py);if(k==AHN8_KEY_RIGHT)move_pointer(px+4,py);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BNE L_235
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_235:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BNE L_237
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_237:
; C ovl5_keys.c:35  if(k==AHN8_KEY_UP)move_pointer(px,py-4);if(k==AHN8_KEY_DOWN)move_pointer(px,py+4);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BNE L_239
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_239:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BNE L_241
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_241:
; C ovl5_keys.c:36  if(k==10)click();
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BNE L_243
; relaxed conditional jump
    CALL c_636C69636B
L_243:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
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
