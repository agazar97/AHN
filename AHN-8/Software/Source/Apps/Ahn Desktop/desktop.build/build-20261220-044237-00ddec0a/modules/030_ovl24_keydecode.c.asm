; AHN-8 C relocatable module
.extern c_61686E385F6B6579
.global c_6465736B746F705F6B6579
.extern c_6B65795F7368696674
.extern c_6B65795F72656C65617365
.extern c_6B65795F657874656E646564
.extern c_6B65795F63617073
.extern c_6B65795F6E6F726D616C
.extern c_6B65795F646967697473
.section .bss
.section .text
__module_init:
    RET

c_6465736B746F705F6B6579:
; C gui.h:65  uint16_t desktop_key(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_7:
; C ovl24_keydecode.c:8  c=ahn8_key();if(c==AHN8_EMPTY)return 0;
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_11
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_1
L_11:
; C ovl24_keydecode.c:9  if(c==0xE0){key_extended=1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_13
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6B65795F657874656E646564+0],R0
    JMP L_8
L_15:
L_13:
; C ovl24_keydecode.c:10  if(c==0xF0){key_release=1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6B65795F72656C65617365+0],R0
    JMP L_8
L_18:
L_16:
; C ovl24_keydecode.c:11  if(key_extended){key_extended=0;if(key_release){key_release=0;continue;}
    LD R0,[c_6B65795F657874656E646564]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_19
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F657874656E646564+0],R0
    LD R0,[c_6B65795F72656C65617365]
    LDI R1,0
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F72656C65617365+0],R0
    JMP L_8
L_24:
L_22:
; C ovl24_keydecode.c:12  if(c==0x6B)return AHN8_KEY_LEFT;if(c==0x74)return AHN8_KEY_RIGHT;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x006B
    CMP16 RP0,RP1
    BNE L_25
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_25:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0074
    CMP16 RP0,RP1
    BNE L_27
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_1
L_27:
; C ovl24_keydecode.c:13  if(c==0x75)return AHN8_KEY_UP;if(c==0x72)return AHN8_KEY_DOWN;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_29
; relaxed conditional jump
    LDI16 RP0,0x0103
    JMP L_1
L_29:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,0x0104
    JMP L_1
L_31:
; C ovl24_keydecode.c:14  if(c==0x5A)return 10;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,0x000A
    JMP L_1
L_33:
    JMP L_8
L_21:
L_19:
; C ovl24_keydecode.c:15  if(c==0x12||c==0x59){if(key_release)key_shift=0;else key_shift=1;key_release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BEQ L_37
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
    JR L_38
L_37:
    LDI16 RP0,1
L_38:
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LD R0,[c_6B65795F72656C65617365]
    LDI R1,0
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F7368696674+0],R0
    JR L_41
L_40:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6B65795F7368696674+0],R0
L_41:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F72656C65617365+0],R0
    JMP L_8
L_39:
L_35:
; C ovl24_keydecode.c:16  if(key_release){key_release=0;continue;}
    LD R0,[c_6B65795F72656C65617365]
    LDI R1,0
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6B65795F72656C65617365+0],R0
    JMP L_8
L_44:
L_42:
; C ovl24_keydecode.c:17  if(c==0x58){key_caps=!key_caps;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0058
    CMP16 RP0,RP1
    BNE L_45
; relaxed conditional jump
    LD R0,[c_6B65795F63617073]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_6B65795F63617073+0],R0
    JMP L_8
L_47:
L_45:
; C ovl24_keydecode.c:18  if(c==0x05)return AHN8_KEY_F1;if(c==0x06)return AHN8_KEY_F2;if(c==0x04)return AHN8_KEY_F3;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_48
; relaxed conditional jump
    LDI16 RP0,0x0109
    JMP L_1
L_48:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_50
; relaxed conditional jump
    LDI16 RP0,0x0108
    JMP L_1
L_50:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_52
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_1
L_52:
; C ovl24_keydecode.c:19  if(c==0x0D)return 9;if(c==0x5A)return 10;if(c==0x66)return 8;if(c==0x76)return 27;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_54
; relaxed conditional jump
    LDI16 RP0,0x0009
    JMP L_1
L_54:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_56
; relaxed conditional jump
    LDI16 RP0,0x000A
    JMP L_1
L_56:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_58
; relaxed conditional jump
    LDI16 RP0,0x0008
    JMP L_1
L_58:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_60
; relaxed conditional jump
    LDI16 RP0,0x001B
    JMP L_1
L_60:
; C ovl24_keydecode.c:20  if(c>=128)continue;v=key_normal[c];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    BLO L_62
; relaxed conditional jump
    JMP L_8
L_62:
    LDI16 RP0,c_6B65795F6E6F726D616C
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+2],RP0
; C ovl24_keydecode.c:21  if(v>='a'&&v<='z'){if(key_shift!=key_caps)v-=32;}
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLO L_66
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_67
L_66:
    LDI16 RP0,0
L_67:
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LD R0,[c_6B65795F7368696674]
    LDI R1,0
    LD R2,[c_6B65795F63617073]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_69
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
L_69:
L_68:
    JMP L_65
L_64:
; C ovl24_keydecode.c:22  else if(key_shift){
    LD R0,[c_6B65795F7368696674]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_71
; C ovl24_keydecode.c:23  if(v>='1'&&v<='9'){v=key_digits[v-'1'];}
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BLO L_76
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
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
    LDI16 RP0,c_6B65795F646967697473
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0031
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+2],RP0
L_78:
    JMP L_75
L_74:
; C ovl24_keydecode.c:24  else if(v=='0')v=')';else if(v=='-')v='_';else if(v=='=')v='+';
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BNE L_79
; relaxed conditional jump
    LDI16 RP0,0x0029
    STXI16 [RP3+2],RP0
    JMP L_80
L_79:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x002D
    CMP16 RP0,RP1
    BNE L_81
; relaxed conditional jump
    LDI16 RP0,0x005F
    STXI16 [RP3+2],RP0
    JMP L_82
L_81:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x003D
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LDI16 RP0,0x002B
    STXI16 [RP3+2],RP0
    JMP L_84
L_83:
; C ovl24_keydecode.c:25  else if(v=='[')v='{';else if(v==']')v='}';else if(v==';')v=':';
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_85
; relaxed conditional jump
    LDI16 RP0,0x007B
    STXI16 [RP3+2],RP0
    JR L_86
L_85:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_87
; relaxed conditional jump
    LDI16 RP0,0x007D
    STXI16 [RP3+2],RP0
    JR L_88
L_87:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x003B
    CMP16 RP0,RP1
    BNE L_89
; relaxed conditional jump
    LDI16 RP0,0x003A
    STXI16 [RP3+2],RP0
    JR L_90
L_89:
; C ovl24_keydecode.c:26  else if(v==',')v='<';else if(v=='.')v='>';else if(v=='/')v='?';
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x002C
    CMP16 RP0,RP1
    BNE L_91
; relaxed conditional jump
    LDI16 RP0,0x003C
    STXI16 [RP3+2],RP0
    JR L_92
L_91:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_93
; relaxed conditional jump
    LDI16 RP0,0x003E
    STXI16 [RP3+2],RP0
    JR L_94
L_93:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x002F
    CMP16 RP0,RP1
    BNE L_95
; relaxed conditional jump
    LDI16 RP0,0x003F
    STXI16 [RP3+2],RP0
L_95:
L_94:
L_92:
L_90:
L_88:
L_86:
L_84:
L_82:
L_80:
L_75:
L_73:
L_71:
L_65:
; C ovl24_keydecode.c:28  if(v)return v;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_97
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_1
L_97:
L_10:
L_8:
; C ovl24_keydecode.c:7  for(;;){
    JMP L_7
L_9:
L_6:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
