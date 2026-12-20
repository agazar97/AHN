; AHN-8 C relocatable module
.extern c_61686E385F6B6579
.global c_61686E385F636F6E736F6C65325F6B6579
.section .bss
g_shift_0:
.space 2
g_release_2:
.space 2
g_extended_4:
.space 2
g_caps_6:
.space 2
g_pause_bytes_8:
.space 2
g_layout_10:
.space 2
g_mods_12:
.space 2
g_dead_14:
.space 2
g_queued_16:
.space 2
g_normal_18:
.space 128
g_upper_146:
.space 128
.section .text
__module_init:
; C ahn8_input2.c:5  static const uint8_t normal[128]={
    LDI16 RP0,g_normal_18
    LDI16 RP1,init_0
    LDI16 RP2,128
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C ahn8_input2.c:15  static const uint8_t upper[128]={
    LDI16 RP0,g_upper_146
    LDI16 RP1,init_1
    LDI16 RP2,128
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
    RET

c_61686E385F636F6E736F6C65325F6B6579:
; C ahn8_console.h:32  uint16_t ahn8_console_key(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_4:
L_6:
L_7:
L_8:
; C ahn8_input2.c:28  if(queued){v=queued;queued=0;return v;}
    LD16 RP0,[g_queued_16]
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LD16 RP0,[g_queued_16]
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0000
    ST16 [g_queued_16+0],RP0
    LDXI16 RP0,[RP3+2]
    JMP L_3
L_11:
L_9:
L_13:
; C ahn8_input2.c:31  c=ahn8_key();if(c==AHN8_EMPTY)return 0;
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_17
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_3
L_17:
; C ahn8_input2.c:32  if(pause_bytes){pause_bytes--;continue;}
    LD16 RP0,[g_pause_bytes_8]
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    LD16 RP0,[g_pause_bytes_8]
    MOV16 RP2,RP0
    DEC16 RP0
    ST16 [g_pause_bytes_8+0],RP0
    MOV16 RP0,RP2
    JMP L_14
L_21:
L_19:
; C ahn8_input2.c:33  if(c==0xE1){pause_bytes=7;release=0;extended=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E1
    CMP16 RP0,RP1
    BNE L_22
; relaxed conditional jump
    LDI16 RP0,0x0007
    ST16 [g_pause_bytes_8+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_extended_4+0],RP0
    JMP L_14
L_24:
L_22:
; C ahn8_input2.c:34  if(c==0xE0){extended=1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_25
; relaxed conditional jump
    LDI16 RP0,0x0001
    ST16 [g_extended_4+0],RP0
    JMP L_14
L_27:
L_25:
; C ahn8_input2.c:35  if(c==0xF0){release=1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,0x0001
    ST16 [g_release_2+0],RP0
    JMP L_14
L_30:
L_28:
; C ahn8_input2.c:36  if(extended)
    LD16 RP0,[g_extended_4]
    OR R0,R1
    BNE +3
    JMP L_31
; C ahn8_input2.c:38  extended=0;
    LDI16 RP0,0x0000
    ST16 [g_extended_4+0],RP0
; C ahn8_input2.c:39  if(c==0x11){if(release)mods=mods&~16;else mods=mods|16;release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LD16 RP0,[g_release_2]
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LD16 RP0,[g_mods_12]
    ANDI R0,239
    ST16 [g_mods_12+0],RP0
    JR L_38
L_37:
    LD16 RP0,[g_mods_12]
    ORI R0,16
    ST16 [g_mods_12+0],RP0
L_38:
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    JMP L_14
L_36:
L_34:
; C ahn8_input2.c:40  if(c==0x14){if(release)mods=mods&~4;else mods=mods|4;release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BNE L_39
; relaxed conditional jump
    LD16 RP0,[g_release_2]
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LD16 RP0,[g_mods_12]
    ANDI R0,251
    ST16 [g_mods_12+0],RP0
    JR L_43
L_42:
    LD16 RP0,[g_mods_12]
    ORI R0,4
    ST16 [g_mods_12+0],RP0
L_43:
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    JMP L_14
L_41:
L_39:
; C ahn8_input2.c:41  if(release){release=0;continue;}
    LD16 RP0,[g_release_2]
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    JMP L_14
L_46:
L_44:
; C ahn8_input2.c:42  if(c==0x6B)return AHN8_KEY_LEFT;if(c==0x74)return AHN8_KEY_RIGHT;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x006B
    CMP16 RP0,RP1
    BNE L_47
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_3
L_47:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0074
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_3
L_49:
; C ahn8_input2.c:43  if(c==0x75)return AHN8_KEY_UP;if(c==0x72)return AHN8_KEY_DOWN;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LDI16 RP0,0x0103
    JMP L_3
L_51:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    BNE L_53
; relaxed conditional jump
    LDI16 RP0,0x0104
    JMP L_3
L_53:
; C ahn8_input2.c:44  if(c==0x6C)return AHN8_KEY_HOME;if(c==0x69)return AHN8_KEY_END;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x006C
    CMP16 RP0,RP1
    BNE L_55
; relaxed conditional jump
    LDI16 RP0,0x0105
    JMP L_3
L_55:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0069
    CMP16 RP0,RP1
    BNE L_57
; relaxed conditional jump
    LDI16 RP0,0x0106
    JMP L_3
L_57:
; C ahn8_input2.c:45  if(c==0x70)return AHN8_KEY_INSERT;if(c==0x7D)return AHN8_KEY_PAGEUP;if(c==0x7A)return AHN8_KEY_PAGEDOWN;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDI16 RP0,0x010B
    JMP L_3
L_59:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007D
    CMP16 RP0,RP1
    BNE L_61
; relaxed conditional jump
    LDI16 RP0,0x010C
    JMP L_3
L_61:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    BNE L_63
; relaxed conditional jump
    LDI16 RP0,0x010D
    JMP L_3
L_63:
; C ahn8_input2.c:46  if(c==0x71)return AHN8_KEY_DELETE;if(c==0x5A)return 10;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0071
    CMP16 RP0,RP1
    BNE L_65
; relaxed conditional jump
    LDI16 RP0,0x0107
    JMP L_3
L_65:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_67
; relaxed conditional jump
    LDI16 RP0,0x000A
    JMP L_3
L_67:
; C ahn8_input2.c:47  continue;
    JMP L_14
L_33:
L_31:
; C ahn8_input2.c:49  if(c==0x12||c==0x59)
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BEQ L_71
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
    JR L_72
L_71:
    LDI16 RP0,1
L_72:
    OR R0,R1
    BEQ L_69
; relaxed conditional jump
; C ahn8_input2.c:51  v=c==0x12?1:2;if(release)shift=shift&~v;else shift=shift|v;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BNE L_74
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_75
L_74:
    LDI16 RP0,0x0002
L_75:
    STXI16 [RP3+2],RP0
    LD16 RP0,[g_release_2]
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    NOT R0
    NOT R1
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    ST16 [g_shift_0+0],RP0
    JR L_77
L_76:
    LD16 RP0,[g_shift_0]
    LDXI16 RP1,[RP3+2]
    OR R0,R2
    OR R1,R3
    ST16 [g_shift_0+0],RP0
L_77:
; C ahn8_input2.c:52  release=0;continue;
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    JMP L_14
L_73:
L_69:
; C ahn8_input2.c:54  if(c==0x14||c==0x11){v=c==0x14?4:8;if(release)mods=mods&~v;else mods=mods|v;release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BEQ L_80
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_81
L_80:
    LDI16 RP0,1
L_81:
    OR R0,R1
    BEQ L_78
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LDI16 RP0,0x0004
    JR L_84
L_83:
    LDI16 RP0,0x0008
L_84:
    STXI16 [RP3+2],RP0
    LD16 RP0,[g_release_2]
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LD16 RP0,[g_mods_12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    NOT R0
    NOT R1
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    ST16 [g_mods_12+0],RP0
    JR L_86
L_85:
    LD16 RP0,[g_mods_12]
    LDXI16 RP1,[RP3+2]
    OR R0,R2
    OR R1,R3
    ST16 [g_mods_12+0],RP0
L_86:
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    JMP L_14
L_82:
L_78:
; C ahn8_input2.c:55  if(release){release=0;continue;}
    LD16 RP0,[g_release_2]
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_release_2+0],RP0
    JMP L_14
L_89:
L_87:
; C ahn8_input2.c:56  if(c==0x58){caps=!caps;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0058
    CMP16 RP0,RP1
    BNE L_90
; relaxed conditional jump
    LD16 RP0,[g_caps_6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    ST16 [g_caps_6+0],RP0
    JMP L_14
L_92:
L_90:
; C ahn8_input2.c:57  if(c==0x05)return AHN8_KEY_F1;if(c==0x04)return AHN8_KEY_F3;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_93
; relaxed conditional jump
    LDI16 RP0,0x0109
    JMP L_3
L_93:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_95
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_3
L_95:
; C ahn8_input2.c:58  if(c==0x06)return AHN8_KEY_F2;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_97
; relaxed conditional jump
    LDI16 RP0,0x0108
    JMP L_3
L_97:
; C ahn8_input2.c:59  if(c==0x0D)return 9;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_99
; relaxed conditional jump
    LDI16 RP0,0x0009
    JMP L_3
L_99:
; C ahn8_input2.c:60  if(c==0x5A)return 10;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_101
; relaxed conditional jump
    LDI16 RP0,0x000A
    JMP L_3
L_101:
; C ahn8_input2.c:61  if(c==0x66)return 8;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_103
; relaxed conditional jump
    LDI16 RP0,0x0008
    JMP L_3
L_103:
; C ahn8_input2.c:62  if(c==0x76)return 27;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_105
; relaxed conditional jump
    LDI16 RP0,0x001B
    JMP L_3
L_105:
; C ahn8_input2.c:63  if(c>=128)continue;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    BLO L_107
; relaxed conditional jump
    JMP L_14
L_107:
; C ahn8_input2.c:64  v=normal[c];
    LDI16 RP0,g_normal_18
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+2],RP0
; C ahn8_input2.c:65  if(layout==2 && (c==0x1A||c==0x35))v=c==0x1A?'y':'z';
    LD16 RP0,[g_layout_10]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_111
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BEQ L_113
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0035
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_112
L_111:
    LDI16 RP0,0
L_112:
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BNE L_115
; relaxed conditional jump
    LDI16 RP0,0x0079
    JR L_116
L_115:
    LDI16 RP0,0x007A
L_116:
    STXI16 [RP3+2],RP0
L_109:
; C ahn8_input2.c:66  if(layout==1)
    LD16 RP0,[g_layout_10]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_117
; C ahn8_input2.c:68  if(c==0x4C)return ((shift!=0)!=caps)?209:241;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004C
    CMP16 RP0,RP1
    BNE L_120
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LD16 RP1,[g_caps_6]
    CMP16 RP0,RP1
    BEQ L_122
; relaxed conditional jump
    LDI16 RP0,0x00D1
    JR L_123
L_122:
    LDI16 RP0,0x00F1
L_123:
    JMP L_3
L_120:
; C ahn8_input2.c:69  if(mods&16)
    LD16 RP0,[g_mods_12]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_124
; C ahn8_input2.c:71  if(c==0x1E)return '@';if(c==0x26)return '#';if(c==0x25)return '~';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BNE L_127
; relaxed conditional jump
    LDI16 RP0,0x0040
    JMP L_3
L_127:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0026
    CMP16 RP0,RP1
    BNE L_129
; relaxed conditional jump
    LDI16 RP0,0x0023
    JMP L_3
L_129:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CMP16 RP0,RP1
    BNE L_131
; relaxed conditional jump
    LDI16 RP0,0x007E
    JMP L_3
L_131:
; C ahn8_input2.c:72  if(c==0x0E)return 92;if(c==0x54)return '[';if(c==0x5B)return ']';if(c==0x52)return '{';if(c==0x5D)return '}';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    BNE L_133
; relaxed conditional jump
    LDI16 RP0,0x005C
    JMP L_3
L_133:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0054
    CMP16 RP0,RP1
    BNE L_135
; relaxed conditional jump
    LDI16 RP0,0x005B
    JMP L_3
L_135:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_137
; relaxed conditional jump
    LDI16 RP0,0x005D
    JMP L_3
L_137:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0052
    CMP16 RP0,RP1
    BNE L_139
; relaxed conditional jump
    LDI16 RP0,0x007B
    JMP L_3
L_139:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_141
; relaxed conditional jump
    LDI16 RP0,0x007D
    JMP L_3
L_141:
L_126:
L_124:
; C ahn8_input2.c:74  if(c==0x52){dead=shift?2:1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0052
    CMP16 RP0,RP1
    BNE L_143
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_146
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_147
L_146:
    LDI16 RP0,0x0001
L_147:
    ST16 [g_dead_14+0],RP0
    JMP L_14
L_145:
L_143:
; C ahn8_input2.c:75  if(c==0x54){dead=shift?3:4;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0054
    CMP16 RP0,RP1
    BNE L_148
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_151
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_152
L_151:
    LDI16 RP0,0x0004
L_152:
    ST16 [g_dead_14+0],RP0
    JMP L_14
L_150:
L_148:
; C ahn8_input2.c:76  if(c==0x5D)return ((shift!=0)!=caps)?199:231;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_153
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LD16 RP1,[g_caps_6]
    CMP16 RP0,RP1
    BEQ L_155
; relaxed conditional jump
    LDI16 RP0,0x00C7
    JR L_156
L_155:
    LDI16 RP0,0x00E7
L_156:
    JMP L_3
L_153:
; C ahn8_input2.c:77  if(c==0x0E)return shift?170:186;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    BNE L_157
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_159
; relaxed conditional jump
    LDI16 RP0,0x00AA
    JR L_160
L_159:
    LDI16 RP0,0x00BA
L_160:
    JMP L_3
L_157:
; C ahn8_input2.c:78  if(c==0x4E)return shift?'?':39;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004E
    CMP16 RP0,RP1
    BNE L_161
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_163
; relaxed conditional jump
    LDI16 RP0,0x003F
    JR L_164
L_163:
    LDI16 RP0,0x0027
L_164:
    JMP L_3
L_161:
; C ahn8_input2.c:79  if(c==0x55)return shift?191:161;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0055
    CMP16 RP0,RP1
    BNE L_165
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_167
; relaxed conditional jump
    LDI16 RP0,0x00BF
    JR L_168
L_167:
    LDI16 RP0,0x00A1
L_168:
    JMP L_3
L_165:
; C ahn8_input2.c:80  if(c==0x5B)return shift?'*':'+';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_169
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_171
; relaxed conditional jump
    LDI16 RP0,0x002A
    JR L_172
L_171:
    LDI16 RP0,0x002B
L_172:
    JMP L_3
L_169:
; C ahn8_input2.c:81  if(c==0x41)return shift?';':',';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_173
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_175
; relaxed conditional jump
    LDI16 RP0,0x003B
    JR L_176
L_175:
    LDI16 RP0,0x002C
L_176:
    JMP L_3
L_173:
; C ahn8_input2.c:82  if(c==0x49)return shift?':':'.';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_177
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_179
; relaxed conditional jump
    LDI16 RP0,0x003A
    JR L_180
L_179:
    LDI16 RP0,0x002E
L_180:
    JMP L_3
L_177:
; C ahn8_input2.c:83  if(c==0x4A)return shift?'_':'-';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004A
    CMP16 RP0,RP1
    BNE L_181
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_183
; relaxed conditional jump
    LDI16 RP0,0x005F
    JR L_184
L_183:
    LDI16 RP0,0x002D
L_184:
    JMP L_3
L_181:
; C ahn8_input2.c:84  if(c==0x61)return shift?'>':'<';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BNE L_185
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_187
; relaxed conditional jump
    LDI16 RP0,0x003E
    JR L_188
L_187:
    LDI16 RP0,0x003C
L_188:
    JMP L_3
L_185:
; C ahn8_input2.c:85  if(shift)
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BNE +3
    JMP L_189
; C ahn8_input2.c:87  if(c==0x1E)return '"';if(c==0x26)return 183;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BNE L_192
; relaxed conditional jump
    LDI16 RP0,0x0022
    JMP L_3
L_192:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0026
    CMP16 RP0,RP1
    BNE L_194
; relaxed conditional jump
    LDI16 RP0,0x00B7
    JMP L_3
L_194:
; C ahn8_input2.c:88  if(c==0x36)return '&';if(c==0x3D)return '/';if(c==0x3E)return '(';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0036
    CMP16 RP0,RP1
    BNE L_196
; relaxed conditional jump
    LDI16 RP0,0x0026
    JMP L_3
L_196:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003D
    CMP16 RP0,RP1
    BNE L_198
; relaxed conditional jump
    LDI16 RP0,0x002F
    JMP L_3
L_198:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003E
    CMP16 RP0,RP1
    BNE L_200
; relaxed conditional jump
    LDI16 RP0,0x0028
    JMP L_3
L_200:
; C ahn8_input2.c:89  if(c==0x46)return ')';if(c==0x45)return '=';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0046
    CMP16 RP0,RP1
    BNE L_202
; relaxed conditional jump
    LDI16 RP0,0x0029
    JMP L_3
L_202:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_204
; relaxed conditional jump
    LDI16 RP0,0x003D
    JMP L_3
L_204:
L_191:
L_189:
L_119:
L_117:
; C ahn8_input2.c:92  if(layout==2)
    LD16 RP0,[g_layout_10]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_206
; C ahn8_input2.c:94  uint16_t low=0,high=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_209:
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_210:
; C ahn8_input2.c:95  if(c==0x61){low=237;high=205;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BNE L_211
; relaxed conditional jump
    LDI16 RP0,0x00ED
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00CD
    STXI16 [RP3+8],RP0
L_213:
L_211:
; C ahn8_input2.c:96  if(c==0x0E)return shift?167:48;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000E
    CMP16 RP0,RP1
    BNE L_214
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_216
; relaxed conditional jump
    LDI16 RP0,0x00A7
    JR L_217
L_216:
    LDI16 RP0,0x0030
L_217:
    JMP L_3
L_214:
; C ahn8_input2.c:97  if(c==0x45){low=246;high=214;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_218
; relaxed conditional jump
    LDI16 RP0,0x00F6
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00D6
    STXI16 [RP3+8],RP0
L_220:
L_218:
; C ahn8_input2.c:98  if(c==0x4E){low=252;high=220;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004E
    CMP16 RP0,RP1
    BNE L_221
; relaxed conditional jump
    LDI16 RP0,0x00FC
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00DC
    STXI16 [RP3+8],RP0
L_223:
L_221:
; C ahn8_input2.c:99  if(c==0x55){low=243;high=211;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0055
    CMP16 RP0,RP1
    BNE L_224
; relaxed conditional jump
    LDI16 RP0,0x00F3
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00D3
    STXI16 [RP3+8],RP0
L_226:
L_224:
; C ahn8_input2.c:100  if(c==0x54){low=129;high=128;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0054
    CMP16 RP0,RP1
    BNE L_227
; relaxed conditional jump
    LDI16 RP0,0x0081
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x0080
    STXI16 [RP3+8],RP0
L_229:
L_227:
; C ahn8_input2.c:101  if(c==0x5B){low=250;high=218;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005B
    CMP16 RP0,RP1
    BNE L_230
; relaxed conditional jump
    LDI16 RP0,0x00FA
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00DA
    STXI16 [RP3+8],RP0
L_232:
L_230:
; C ahn8_input2.c:102  if(c==0x4C){low=233;high=201;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004C
    CMP16 RP0,RP1
    BNE L_233
; relaxed conditional jump
    LDI16 RP0,0x00E9
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00C9
    STXI16 [RP3+8],RP0
L_235:
L_233:
; C ahn8_input2.c:103  if(c==0x52){low=225;high=193;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0052
    CMP16 RP0,RP1
    BNE L_236
; relaxed conditional jump
    LDI16 RP0,0x00E1
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x00C1
    STXI16 [RP3+8],RP0
L_238:
L_236:
; C ahn8_input2.c:104  if(c==0x5D){low=131;high=130;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005D
    CMP16 RP0,RP1
    BNE L_239
; relaxed conditional jump
    LDI16 RP0,0x0083
    STXI16 [RP3+6],RP0
    LDI16 RP0,0x0082
    STXI16 [RP3+8],RP0
L_241:
L_239:
; C ahn8_input2.c:105  if(low)return ((shift!=0)!=caps)?high:low;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_242
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LD16 RP1,[g_caps_6]
    CMP16 RP0,RP1
    BEQ L_244
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_245
L_244:
    LDXI16 RP0,[RP3+6]
L_245:
    JMP L_3
L_242:
L_208:
L_206:
; C ahn8_input2.c:107  if(v>=97&&v<=122){if((shift!=0)!=caps)v=v-32;}
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLO L_248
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
    JR L_249
L_248:
    LDI16 RP0,0
L_249:
    OR R0,R1
    BEQ L_246
; relaxed conditional jump
    LD16 RP0,[g_shift_0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LD16 RP1,[g_caps_6]
    CMP16 RP0,RP1
    BEQ L_251
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
L_251:
L_250:
    JR L_247
L_246:
; C ahn8_input2.c:108  else if(shift)v=upper[c];
    LD16 RP0,[g_shift_0]
    OR R0,R1
    BEQ L_253
; relaxed conditional jump
    LDI16 RP0,g_upper_146
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+2],RP0
L_253:
L_247:
; C ahn8_input2.c:109  if(v&&dead)
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_257
; relaxed conditional jump
    LD16 RP0,[g_dead_14]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_258
L_257:
    LDI16 RP0,0
L_258:
    OR R0,R1
    BNE +3
    JMP L_255
; C ahn8_input2.c:111  accent=dead;dead=0;
    LD16 RP0,[g_dead_14]
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    ST16 [g_dead_14+0],RP0
; C ahn8_input2.c:112  if(v==' ')return accent==1?180:accent==2?168:accent==3?94:96;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_260
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_262
; relaxed conditional jump
    LDI16 RP0,0x00B4
    JR L_263
L_262:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_264
; relaxed conditional jump
    LDI16 RP0,0x00A8
    JR L_265
L_264:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_266
; relaxed conditional jump
    LDI16 RP0,0x005E
    JR L_267
L_266:
    LDI16 RP0,0x0060
L_267:
L_265:
L_263:
    JMP L_3
L_260:
; C ahn8_input2.c:113  if(accent==1)
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ +3
    JMP L_268
; C ahn8_input2.c:115  if(v=='a')return 225;if(v=='e')return 233;if(v=='i')return 237;if(v=='o')return 243;if(v=='u')return 250;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BNE L_271
; relaxed conditional jump
    LDI16 RP0,0x00E1
    JMP L_3
L_271:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0065
    CMP16 RP0,RP1
    BNE L_273
; relaxed conditional jump
    LDI16 RP0,0x00E9
    JMP L_3
L_273:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0069
    CMP16 RP0,RP1
    BNE L_275
; relaxed conditional jump
    LDI16 RP0,0x00ED
    JMP L_3
L_275:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x006F
    CMP16 RP0,RP1
    BNE L_277
; relaxed conditional jump
    LDI16 RP0,0x00F3
    JMP L_3
L_277:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_279
; relaxed conditional jump
    LDI16 RP0,0x00FA
    JMP L_3
L_279:
; C ahn8_input2.c:116  if(v=='A')return 193;if(v=='E')return 201;if(v=='I')return 205;if(v=='O')return 211;if(v=='U')return 218;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_281
; relaxed conditional jump
    LDI16 RP0,0x00C1
    JMP L_3
L_281:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_283
; relaxed conditional jump
    LDI16 RP0,0x00C9
    JMP L_3
L_283:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_285
; relaxed conditional jump
    LDI16 RP0,0x00CD
    JMP L_3
L_285:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004F
    CMP16 RP0,RP1
    BNE L_287
; relaxed conditional jump
    LDI16 RP0,0x00D3
    JMP L_3
L_287:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0055
    CMP16 RP0,RP1
    BNE L_289
; relaxed conditional jump
    LDI16 RP0,0x00DA
    JMP L_3
L_289:
L_270:
L_268:
; C ahn8_input2.c:118  if(accent==2)
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_291
; C ahn8_input2.c:120  if(v=='a')return 228;if(v=='e')return 235;if(v=='i')return 239;if(v=='o')return 246;if(v=='u')return 252;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BNE L_294
; relaxed conditional jump
    LDI16 RP0,0x00E4
    JMP L_3
L_294:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0065
    CMP16 RP0,RP1
    BNE L_296
; relaxed conditional jump
    LDI16 RP0,0x00EB
    JMP L_3
L_296:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0069
    CMP16 RP0,RP1
    BNE L_298
; relaxed conditional jump
    LDI16 RP0,0x00EF
    JMP L_3
L_298:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x006F
    CMP16 RP0,RP1
    BNE L_300
; relaxed conditional jump
    LDI16 RP0,0x00F6
    JMP L_3
L_300:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_302
; relaxed conditional jump
    LDI16 RP0,0x00FC
    JMP L_3
L_302:
; C ahn8_input2.c:121  if(v=='A')return 196;if(v=='E')return 203;if(v=='I')return 207;if(v=='O')return 214;if(v=='U')return 220;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_304
; relaxed conditional jump
    LDI16 RP0,0x00C4
    JMP L_3
L_304:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_306
; relaxed conditional jump
    LDI16 RP0,0x00CB
    JMP L_3
L_306:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_308
; relaxed conditional jump
    LDI16 RP0,0x00CF
    JMP L_3
L_308:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004F
    CMP16 RP0,RP1
    BNE L_310
; relaxed conditional jump
    LDI16 RP0,0x00D6
    JMP L_3
L_310:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0055
    CMP16 RP0,RP1
    BNE L_312
; relaxed conditional jump
    LDI16 RP0,0x00DC
    JMP L_3
L_312:
L_293:
L_291:
; C ahn8_input2.c:123  if(accent==4)
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ +3
    JMP L_314
; C ahn8_input2.c:125  if(v=='a')return 224;if(v=='e')return 232;if(v=='i')return 236;if(v=='o')return 242;if(v=='u')return 249;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BNE L_317
; relaxed conditional jump
    LDI16 RP0,0x00E0
    JMP L_3
L_317:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0065
    CMP16 RP0,RP1
    BNE L_319
; relaxed conditional jump
    LDI16 RP0,0x00E8
    JMP L_3
L_319:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0069
    CMP16 RP0,RP1
    BNE L_321
; relaxed conditional jump
    LDI16 RP0,0x00EC
    JMP L_3
L_321:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x006F
    CMP16 RP0,RP1
    BNE L_323
; relaxed conditional jump
    LDI16 RP0,0x00F2
    JMP L_3
L_323:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_325
; relaxed conditional jump
    LDI16 RP0,0x00F9
    JMP L_3
L_325:
; C ahn8_input2.c:126  if(v=='A')return 192;if(v=='E')return 200;if(v=='I')return 204;if(v=='O')return 210;if(v=='U')return 217;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_327
; relaxed conditional jump
    LDI16 RP0,0x00C0
    JMP L_3
L_327:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_329
; relaxed conditional jump
    LDI16 RP0,0x00C8
    JMP L_3
L_329:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_331
; relaxed conditional jump
    LDI16 RP0,0x00CC
    JMP L_3
L_331:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004F
    CMP16 RP0,RP1
    BNE L_333
; relaxed conditional jump
    LDI16 RP0,0x00D2
    JMP L_3
L_333:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0055
    CMP16 RP0,RP1
    BNE L_335
; relaxed conditional jump
    LDI16 RP0,0x00D9
    JMP L_3
L_335:
L_316:
L_314:
; C ahn8_input2.c:128  if(accent==3)
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_337
; C ahn8_input2.c:130  if(v=='a')return 226;if(v=='e')return 234;if(v=='i')return 238;if(v=='o')return 244;if(v=='u')return 251;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BNE L_340
; relaxed conditional jump
    LDI16 RP0,0x00E2
    JMP L_3
L_340:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0065
    CMP16 RP0,RP1
    BNE L_342
; relaxed conditional jump
    LDI16 RP0,0x00EA
    JMP L_3
L_342:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0069
    CMP16 RP0,RP1
    BNE L_344
; relaxed conditional jump
    LDI16 RP0,0x00EE
    JMP L_3
L_344:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x006F
    CMP16 RP0,RP1
    BNE L_346
; relaxed conditional jump
    LDI16 RP0,0x00F4
    JMP L_3
L_346:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    BNE L_348
; relaxed conditional jump
    LDI16 RP0,0x00FB
    JMP L_3
L_348:
; C ahn8_input2.c:131  if(v=='A')return 194;if(v=='E')return 202;if(v=='I')return 206;if(v=='O')return 212;if(v=='U')return 219;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_350
; relaxed conditional jump
    LDI16 RP0,0x00C2
    JMP L_3
L_350:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_352
; relaxed conditional jump
    LDI16 RP0,0x00CA
    JMP L_3
L_352:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_354
; relaxed conditional jump
    LDI16 RP0,0x00CE
    JMP L_3
L_354:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004F
    CMP16 RP0,RP1
    BNE L_356
; relaxed conditional jump
    LDI16 RP0,0x00D4
    JR L_3
L_356:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0055
    CMP16 RP0,RP1
    BNE L_358
; relaxed conditional jump
    LDI16 RP0,0x00DB
    JR L_3
L_358:
L_339:
L_337:
; C ahn8_input2.c:133  queued=v;return accent==1?180:accent==2?168:accent==3?94:96;
    LDXI16 RP0,[RP3+2]
    ST16 [g_queued_16+0],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_360
; relaxed conditional jump
    LDI16 RP0,0x00B4
    JR L_361
L_360:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_362
; relaxed conditional jump
    LDI16 RP0,0x00A8
    JR L_363
L_362:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_364
; relaxed conditional jump
    LDI16 RP0,0x005E
    JR L_365
L_364:
    LDI16 RP0,0x0060
L_365:
L_363:
L_361:
    JR L_3
L_259:
L_255:
; C ahn8_input2.c:135  if(v)return v;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_366
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_3
L_366:
L_16:
L_14:
; C ahn8_input2.c:29  for(;;)
    JMP L_13
L_15:
L_12:
L_5:
    LDI16 RP0,0
L_3:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,96,0
    .byte 0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0
    .byte 0,99,120,100,101,52,51,0,0,32,118,102,116,114,53,0
    .byte 0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0
    .byte 0,44,107,105,111,48,57,0,0,46,47,108,59,112,45,0
    .byte 0,0,39,0,91,61,0,0,0,0,0,93,0,92,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
init_1:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,126,0
    .byte 0,0,0,0,0,81,33,0,0,0,90,83,65,87,64,0
    .byte 0,67,88,68,69,36,35,0,0,32,86,70,84,82,37,0
    .byte 0,78,66,72,71,89,94,0,0,0,77,74,85,38,42,0
    .byte 0,60,75,73,79,41,40,0,0,62,63,76,58,80,95,0
    .byte 0,0,34,0,123,43,0,0,0,0,0,125,0,124,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
