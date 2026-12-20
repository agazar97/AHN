; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_646973706C61795F6E616D65
.extern c_6B65795F77616974
.global c_61736B6E616D65
.global c_636F6E6669726D
.extern c_73656C6563746564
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

fn_letter_85:
; C dialog.c:2  static uint8_t letter(uint16_t k){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C dialog.c:4  if(k==28)return 'A';if(k==50)return 'B';if(k==33)return 'C';if(k==35)return 'D';if(k==36)return 'E';if(k==43)return 'F';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    CMP16 RP0,RP1
    BNE L_4
; relaxed conditional jump
    LDI16 RP0,0x0041
    LDI R1,0
    JMP L_1
L_4:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0032
    CMP16 RP0,RP1
    BNE L_6
; relaxed conditional jump
    LDI16 RP0,0x0042
    LDI R1,0
    JMP L_1
L_6:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0021
    CMP16 RP0,RP1
    BNE L_8
; relaxed conditional jump
    LDI16 RP0,0x0043
    LDI R1,0
    JMP L_1
L_8:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BNE L_10
; relaxed conditional jump
    LDI16 RP0,0x0044
    LDI R1,0
    JMP L_1
L_10:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0024
    CMP16 RP0,RP1
    BNE L_12
; relaxed conditional jump
    LDI16 RP0,0x0045
    LDI R1,0
    JMP L_1
L_12:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x002B
    CMP16 RP0,RP1
    BNE L_14
; relaxed conditional jump
    LDI16 RP0,0x0046
    LDI R1,0
    JMP L_1
L_14:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LDI16 RP0,0x0047
    LDI R1,0
    JMP L_1
L_16:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0033
    CMP16 RP0,RP1
    BNE L_18
; relaxed conditional jump
    LDI16 RP0,0x0048
    LDI R1,0
    JMP L_1
L_18:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0043
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x0049
    LDI R1,0
    JMP L_1
L_20:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003B
    CMP16 RP0,RP1
    BNE L_22
; relaxed conditional jump
    LDI16 RP0,0x004A
    LDI R1,0
    JMP L_1
L_22:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0042
    CMP16 RP0,RP1
    BNE L_24
; relaxed conditional jump
    LDI16 RP0,0x004B
    LDI R1,0
    JMP L_1
L_24:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004B
    CMP16 RP0,RP1
    BNE L_26
; relaxed conditional jump
    LDI16 RP0,0x004C
    LDI R1,0
    JMP L_1
L_26:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003A
    CMP16 RP0,RP1
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,0x004D
    LDI R1,0
    JMP L_1
L_28:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BNE L_30
; relaxed conditional jump
    LDI16 RP0,0x004E
    LDI R1,0
    JMP L_1
L_30:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0044
    CMP16 RP0,RP1
    BNE L_32
; relaxed conditional jump
    LDI16 RP0,0x004F
    LDI R1,0
    JMP L_1
L_32:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004D
    CMP16 RP0,RP1
    BNE L_34
; relaxed conditional jump
    LDI16 RP0,0x0050
    LDI R1,0
    JMP L_1
L_34:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0015
    CMP16 RP0,RP1
    BNE L_36
; relaxed conditional jump
    LDI16 RP0,0x0051
    LDI R1,0
    JMP L_1
L_36:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x002D
    CMP16 RP0,RP1
    BNE L_38
; relaxed conditional jump
    LDI16 RP0,0x0052
    LDI R1,0
    JMP L_1
L_38:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BNE L_40
; relaxed conditional jump
    LDI16 RP0,0x0053
    LDI R1,0
    JMP L_1
L_40:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x002C
    CMP16 RP0,RP1
    BNE L_42
; relaxed conditional jump
    LDI16 RP0,0x0054
    LDI R1,0
    JMP L_1
L_42:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003C
    CMP16 RP0,RP1
    BNE L_44
; relaxed conditional jump
    LDI16 RP0,0x0055
    LDI R1,0
    JMP L_1
L_44:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x002A
    CMP16 RP0,RP1
    BNE L_46
; relaxed conditional jump
    LDI16 RP0,0x0056
    LDI R1,0
    JMP L_1
L_46:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001D
    CMP16 RP0,RP1
    BNE L_48
; relaxed conditional jump
    LDI16 RP0,0x0057
    LDI R1,0
    JMP L_1
L_48:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0022
    CMP16 RP0,RP1
    BNE L_50
; relaxed conditional jump
    LDI16 RP0,0x0058
    LDI R1,0
    JMP L_1
L_50:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    BNE L_52
; relaxed conditional jump
    LDI16 RP0,0x0059
    LDI R1,0
    JMP L_1
L_52:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001A
    CMP16 RP0,RP1
    BNE L_54
; relaxed conditional jump
    LDI16 RP0,0x005A
    LDI R1,0
    JMP L_1
L_54:
; C dialog.c:5  if(k==69)return '0';if(k==22)return '1';if(k==30)return '2';if(k==38)return '3';if(k==37)return '4';if(k==46)return '5';
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0045
    CMP16 RP0,RP1
    BNE L_56
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDI R1,0
    JMP L_1
L_56:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0016
    CMP16 RP0,RP1
    BNE L_58
; relaxed conditional jump
    LDI16 RP0,0x0031
    LDI R1,0
    JMP L_1
L_58:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BNE L_60
; relaxed conditional jump
    LDI16 RP0,0x0032
    LDI R1,0
    JMP L_1
L_60:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0026
    CMP16 RP0,RP1
    BNE L_62
; relaxed conditional jump
    LDI16 RP0,0x0033
    LDI R1,0
    JMP L_1
L_62:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0025
    CMP16 RP0,RP1
    BNE L_64
; relaxed conditional jump
    LDI16 RP0,0x0034
    LDI R1,0
    JMP L_1
L_64:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_66
; relaxed conditional jump
    LDI16 RP0,0x0035
    LDI R1,0
    JMP L_1
L_66:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0036
    CMP16 RP0,RP1
    BNE L_68
; relaxed conditional jump
    LDI16 RP0,0x0036
    LDI R1,0
    JR L_1
L_68:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003D
    CMP16 RP0,RP1
    BNE L_70
; relaxed conditional jump
    LDI16 RP0,0x0037
    LDI R1,0
    JR L_1
L_70:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003E
    CMP16 RP0,RP1
    BNE L_72
; relaxed conditional jump
    LDI16 RP0,0x0038
    LDI R1,0
    JR L_1
L_72:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0046
    CMP16 RP0,RP1
    BNE L_74
; relaxed conditional jump
    LDI16 RP0,0x0039
    LDI R1,0
    JR L_1
L_74:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004E
    CMP16 RP0,RP1
    BNE L_76
; relaxed conditional jump
    LDI16 RP0,0x002D
    LDI R1,0
    JR L_1
L_76:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61736B6E616D65:
; C dialog.c:7  uint8_t askname(uint8_t rename,uint8_t *raw){
    LDI16 RP1,24
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+1],RP0
L_79:
L_81:
; C dialog.c:8  char text[13];uint8_t n=0,i,j,base,ext,c;uint16_t k;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+16],R0
L_82:
L_83:
L_84:
L_85:
L_86:
L_87:
L_88:
; C dialog.c:9  for(i=0;i<11;++i)raw[i]=32;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_90:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_92
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDXI R2,[RP3+17]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_91:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JR L_90
L_92:
L_89:
; C dialog.c:10  text[0]=0;
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dialog.c:11  if(rename){display_name(selected,text);while(text[n])++n;}
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_93
; relaxed conditional jump
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
L_97:
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+16]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_99
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+16],R0
L_98:
    JR L_97
L_99:
L_96:
L_95:
L_93:
; C dialog.c:12  ahn8_text_write(3,10,1,"                                  ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:13  ahn8_text_write(3,11,1,rename?"          RENAME ENTRY            ":"          MAKE DIRECTORY          ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_101
L_100:
    LDI16 RP0,str_2
L_101:
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:14  ahn8_text_write(3,12,1,"  Short name (8.3), ENTER/ESC     ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_103:
; C dialog.c:15  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_105
; C dialog.c:16  ahn8_text_write(6,13,0,"                ");ahn8_text_write(6,13,0,text);
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:17  k=key_wait();if(k==118)return 0;
    CALL c_6B65795F77616974
    STXI16 [RP3+22],RP0
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_107
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_78
L_107:
; C dialog.c:18  if(k==102 && n){text[--n]=0;continue;}
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_111
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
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
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+16],R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JMP L_104
L_113:
L_109:
; C dialog.c:19  base=0;ext=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+19],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+20],R0
; C dialog.c:20  for(i=0;i<n;++i){if(text[i]==46){ext=1;break;}++base;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_115:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_117
; relaxed conditional jump
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+17]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_119
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+20],R0
    JR L_117
L_121:
L_119:
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
L_118:
L_116:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JR L_115
L_117:
L_114:
; C dialog.c:21  if(k==90 && base && (!ext || n>base+1))break;
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_126
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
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
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_128
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_129
L_128:
    LDI16 RP0,1
L_129:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_125
L_124:
    LDI16 RP0,0
L_125:
    OR R0,R1
    BEQ L_122
; relaxed conditional jump
    JMP L_105
L_122:
; C dialog.c:22  c=letter(k);if(k==73 && rename && base && !ext)c=46;
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    CALL fn_letter_85
    ADJSP +2
    LDI R1,0
    STXI [RP3+21],R0
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_136
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_137
L_136:
    LDI16 RP0,0
L_137:
    OR R0,R1
    BEQ L_134
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_135
L_134:
    LDI16 RP0,0
L_135:
    OR R0,R1
    BEQ L_132
; relaxed conditional jump
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_133
L_132:
    LDI16 RP0,0
L_133:
    OR R0,R1
    BEQ L_130
; relaxed conditional jump
    LDI16 RP0,0x002E
    LDI R1,0
    STXI [RP3+21],R0
L_130:
; C dialog.c:23  if(c && n<12 && ((!ext && (base<8 || c==46)) || (ext && n-base<4 && c!=46))){text[n++]=c;text[n]=0;}
    LDXI R0,[RP3+21]
    LDI R1,0
    OR R0,R1
    BEQ L_142
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_143
L_142:
    LDI16 RP0,0
L_143:
    OR R0,R1
    BNE +3
    JMP L_140
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_146
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_148
; relaxed conditional jump
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_149
L_148:
    LDI16 RP0,1
L_149:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_147
L_146:
    LDI16 RP0,0
L_147:
    OR R0,R1
    BNE L_144
; relaxed conditional jump
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    BEQ L_152
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    LDXI R2,[RP3+19]
    LDI R3,0
    SUB16 RP0,RP1
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_153
L_152:
    LDI16 RP0,0
L_153:
    OR R0,R1
    BEQ L_150
; relaxed conditional jump
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_151
L_150:
    LDI16 RP0,0
L_151:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_145
L_144:
    LDI16 RP0,1
L_145:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_141
L_140:
    LDI16 RP0,0
L_141:
    OR R0,R1
    BEQ L_138
; relaxed conditional jump
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+16],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+21]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+16]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_154:
L_138:
L_106:
L_104:
; C dialog.c:15  while(1){
    JMP L_103
L_105:
L_102:
; C dialog.c:25  j=0;for(i=0;i<n;++i){if(text[i]==46){j=8;continue;}raw[j++]=text[i];}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_156:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_158
; relaxed conditional jump
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+17]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_160
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+18],R0
    JR L_157
L_162:
L_160:
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI R0,[RP3+18]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+17]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_159:
L_157:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JMP L_156
L_158:
L_155:
; C dialog.c:26  return 1;
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_78
L_80:
    LDI16 RP0,0
L_78:
    LDI16 RP1,24
    ADD16 RP3,RP1
    RET

c_636F6E6669726D:
; C dialog.c:28  uint8_t confirm(const char *title,const uint8_t *e){
    LDI16 RP1,19
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_164:
L_166:
L_167:
; C dialog.c:30  ahn8_text_write(3,10,1,"                                  ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:31  ahn8_text_write(3,11,1,"                                  ");ahn8_text_write(5,11,1,title);
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0005
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:32  ahn8_text_write(3,12,1,"                                  ");if(e){display_name(e,n);ahn8_text_write(5,12,1,n);}
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_168
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    LDI16 RP0,0x0005
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_170:
L_168:
; C dialog.c:33  ahn8_text_write(3,13,1,"        Y Confirm  N/ESC Cancel   ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_172:
; C dialog.c:34  do{k=key_wait();}while(k!=53 && k!=49 && k!=118);
    CALL c_6B65795F77616974
    STXI16 [RP3+17],RP0
L_175:
L_173:
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    BEQ L_178
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_179
L_178:
    LDI16 RP0,0
L_179:
    OR R0,R1
    BEQ L_176
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_177
L_176:
    LDI16 RP0,0
L_177:
    OR R0,R1
    BNE L_172
; relaxed conditional jump
L_174:
L_171:
; C dialog.c:35  return k==53;
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    JR L_163
L_165:
    LDI16 RP0,0
L_163:
    LDI16 RP1,19
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_1:
    .byte 32,32,32,32,32,32,32,32,32,32,82,69,78,65,77,69
    .byte 32,69,78,84,82,89,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_2:
    .byte 32,32,32,32,32,32,32,32,32,32,77,65,75,69,32,68
    .byte 73,82,69,67,84,79,82,89,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_3:
    .byte 32,32,83,104,111,114,116,32,110,97,109,101,32,40,56,46
    .byte 51,41,44,32,69,78,84,69,82,47,69,83,67,32,32,32
    .byte 32,32,0
str_4:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 0
str_5:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_6:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_7:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_8:
    .byte 32,32,32,32,32,32,32,32,89,32,67,111,110,102,105,114
    .byte 109,32,32,78,47,69,83,67,32,67,97,110,99,101,108,32
    .byte 32,32,0
