; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_646973706C61795F6E616D65
.extern c_6B65795F77616974
.global c_6B65795F63686172
.global c_61736B6E616D65
.global c_636F6E6669726D
.global c_7175657279
.extern c_73656C6563746564
.extern c_73686966745F646F776E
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

c_6B65795F63686172:
; C commander.h:72  uint8_t key_char(uint16_t k);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C dialog.c:4  const char *map="              `      q1   zsaw2  cxde43   vftr5  nbhgy6   mju78  ,kio09  ./l;p-   ' [=     ] \\";
    LDI16 RP0,str_0
    STXI16 [RP3+2],RP0
L_4:
; C dialog.c:5  const char *upper="              ~      Q!   ZSAW@  CXDE$#   VFTR%  NBHGY^   MJU&*  <KIO)(  >?L:P_   \" {+     } |";
    LDI16 RP0,str_1
    STXI16 [RP3+4],RP0
L_5:
; C dialog.c:6  if(k>=94 || (k!=41 && map[k]==32))return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005E
    CMP16 RP0,RP1
    BHS L_8
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    BEQ L_10
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_11
L_10:
    LDI16 RP0,0
L_11:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_9
L_8:
    LDI16 RP0,1
L_9:
    OR R0,R1
    BEQ L_6
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_1
L_6:
; C dialog.c:7  return shift_down?upper[k]:map[k];
    LD R0,[c_73686966745F646F776E]
    LDI R1,0
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    JR L_13
L_12:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
L_13:
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61736B6E616D65:
; C commander.h:73  uint8_t askname(uint8_t rename,uint8_t *raw);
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
L_15:
L_17:
; C dialog.c:15  char text[13];uint8_t n=0,i,j,base,ext,c;uint16_t k;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+16],R0
L_18:
L_19:
L_20:
L_21:
L_22:
L_23:
L_24:
; C dialog.c:16  for(i=0;i<11;++i)raw[i]=32;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_26:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_28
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
L_27:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JR L_26
L_28:
L_25:
; C dialog.c:17  text[0]=0;
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dialog.c:18  if(rename==1){display_name(selected,text);while(text[n])++n;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_29
; relaxed conditional jump
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
L_33:
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+16]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+16],R0
L_34:
    JR L_33
L_35:
L_32:
L_31:
L_29:
; C dialog.c:19  ahn8_text_write(3,10,1,"                                  ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:20  ahn8_text_write(3,11,1,rename==1?"          RENAME ENTRY            ":rename==2?"          NEW TEXT FILE            ":" 
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_36
; relaxed conditional jump
    LDI16 RP0,str_3
    JR L_37
L_36:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_38
; relaxed conditional jump
    LDI16 RP0,str_4
    JR L_39
L_38:
    LDI16 RP0,str_5
L_39:
L_37:
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:21  ahn8_text_write(3,12,1,"  Short name (8.3), ENTER/ESC     ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_41:
; C dialog.c:22  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_43
; C dialog.c:23  ahn8_text_write(6,13,0,"                ");ahn8_text_write(6,13,0,text);
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_7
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
; C dialog.c:24  k=key_wait();if(k==118)return 0;
    CALL c_6B65795F77616974
    STXI16 [RP3+22],RP0
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_45
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_14
L_45:
; C dialog.c:25  if(k==102 && n){text[--n]=0;continue;}
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
    OR R0,R1
    BEQ L_47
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
    JMP L_42
L_51:
L_47:
; C dialog.c:26  base=0;ext=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+19],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+20],R0
; C dialog.c:27  for(i=0;i<n;++i){if(text[i]==46){ext=1;break;}++base;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_53:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_55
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
    BNE L_57
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+20],R0
    JR L_55
L_59:
L_57:
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
L_56:
L_54:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JR L_53
L_55:
L_52:
; C dialog.c:28  if(k==90 && base && (!ext || n>base+1))break;
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_64
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_65
L_64:
    LDI16 RP0,0
L_65:
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_66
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
    JR L_67
L_66:
    LDI16 RP0,1
L_67:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_63
L_62:
    LDI16 RP0,0
L_63:
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    JMP L_43
L_60:
; C dialog.c:29  c=letter(k);if(k==73 && rename && base && !ext)c=46;
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    CALL fn_letter_104
    ADJSP +2
    LDI R1,0
    STXI [RP3+21],R0
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_74
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_75
L_74:
    LDI16 RP0,0
L_75:
    OR R0,R1
    BEQ L_72
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
    OR R0,R1
    BEQ L_70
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
    JR L_71
L_70:
    LDI16 RP0,0
L_71:
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x002E
    LDI R1,0
    STXI [RP3+21],R0
L_68:
; C dialog.c:30  if(c && n<12 && ((!ext && (base<8 || c==46)) || (ext && n-base<4 && c!=46))){text[n++]=c;text[n]=0;}
    LDXI R0,[RP3+21]
    LDI R1,0
    OR R0,R1
    BEQ L_80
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
    JR L_81
L_80:
    LDI16 RP0,0
L_81:
    OR R0,R1
    BNE +3
    JMP L_78
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_86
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
    JR L_87
L_86:
    LDI16 RP0,1
L_87:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_85
L_84:
    LDI16 RP0,0
L_85:
    OR R0,R1
    BNE L_82
; relaxed conditional jump
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    BEQ L_90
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
    JR L_91
L_90:
    LDI16 RP0,0
L_91:
    OR R0,R1
    BEQ L_88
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
    JR L_89
L_88:
    LDI16 RP0,0
L_89:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_83
L_82:
    LDI16 RP0,1
L_83:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_79
L_78:
    LDI16 RP0,0
L_79:
    OR R0,R1
    BEQ L_76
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
L_92:
L_76:
L_44:
L_42:
; C dialog.c:22  while(1){
    JMP L_41
L_43:
L_40:
; C dialog.c:32  j=0;for(i=0;i<n;++i){if(text[i]==46){j=8;continue;}raw[j++]=text[i];}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_94:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_96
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
    BNE L_98
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+18],R0
    JR L_95
L_100:
L_98:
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
L_97:
L_95:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JMP L_94
L_96:
L_93:
; C dialog.c:33  return 1;
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_14
L_16:
    LDI16 RP0,0
L_14:
    LDI16 RP1,24
    ADD16 RP3,RP1
    RET

c_636F6E6669726D:
; C commander.h:74  uint8_t confirm(const char *title,const uint8_t *e);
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
L_102:
L_104:
L_105:
; C dialog.c:37  ahn8_text_write(3,10,1,"                                  ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:38  ahn8_text_write(3,11,1,"                                  ");ahn8_text_write(5,11,1,title);
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_9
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
; C dialog.c:39  ahn8_text_write(3,12,1,"                                  ");if(e){display_name(e,n);ahn8_text_write(5,12,1,n);}
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_106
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
L_108:
L_106:
; C dialog.c:40  ahn8_text_write(3,13,1,"        Y Confirm  N/ESC Cancel   ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_110:
; C dialog.c:41  do{k=key_wait();}while(k!=53 && k!=49 && k!=118);
    CALL c_6B65795F77616974
    STXI16 [RP3+17],RP0
L_113:
L_111:
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    BEQ L_116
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
    JR L_117
L_116:
    LDI16 RP0,0
L_117:
    OR R0,R1
    BEQ L_114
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
    JR L_115
L_114:
    LDI16 RP0,0
L_115:
    OR R0,R1
    BNE L_110
; relaxed conditional jump
L_112:
L_109:
; C dialog.c:42  return k==53;
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    JR L_101
L_103:
    LDI16 RP0,0
L_101:
    LDI16 RP1,19
    ADD16 RP3,RP1
    RET

c_7175657279:
; C commander.h:90  uint8_t query(char *out,uint8_t max,const char *label);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+3],RP0
L_119:
; C dialog.c:45  uint8_t n=0,c;uint16_t k;out[0]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_121:
L_122:
L_123:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dialog.c:46  ahn8_text_write(0,27,1,"                                        ");ahn8_text_write(0,27,1,label);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_125:
; C dialog.c:47  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_127
; C dialog.c:48  ahn8_text_write(0,28,0,"                                        ");ahn8_text_write(0,28,0,out);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_13
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C dialog.c:49  k=key_wait();if(k==118)return 0;if(k==90)return n!=0;
    CALL c_6B65795F77616974
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_129
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_118
L_129:
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_131
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LDI R1,0
    JMP L_118
L_131:
; C dialog.c:50  if(k==102){if(n)out[--n]=0;}else{c=key_char(k);if(c&&n<max){out[n++]=c;out[n]=0;}}
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_133
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    OR R0,R1
    BEQ L_136
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_136:
L_135:
    JMP L_134
L_133:
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_6B65795F63686172
    ADJSP +2
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    OR R0,R1
    BEQ L_141
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_142
L_141:
    LDI16 RP0,0
L_142:
    OR R0,R1
    BEQ L_139
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_143:
L_139:
L_138:
L_134:
L_128:
L_126:
; C dialog.c:47  while(1){
    JMP L_125
L_127:
L_124:
L_120:
    LDI16 RP0,0
L_118:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_letter_104:
; C dialog.c:9  static uint8_t letter(uint16_t k){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_145:
; C dialog.c:10  uint8_t c=key_char(k);if(c>=97 && c<=122)c-=32;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6B65795F63686172
    ADJSP +2
    LDI R1,0
    STXI [RP3+2],R0
L_147:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_150
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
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
    BEQ L_148
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
L_148:
; C dialog.c:11  if((c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='-'||c=='_')return c;
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_160
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_161
L_160:
    LDI16 RP0,0
L_161:
    OR R0,R1
    BNE L_158
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_162
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_163
L_162:
    LDI16 RP0,0
L_163:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_159
L_158:
    LDI16 RP0,1
L_159:
    OR R0,R1
    BNE L_156
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x002D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_157
L_156:
    LDI16 RP0,1
L_157:
    OR R0,R1
    BNE L_154
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x005F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_155
L_154:
    LDI16 RP0,1
L_155:
    OR R0,R1
    BEQ L_152
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    JR L_144
L_152:
; C dialog.c:12  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_144
L_146:
    LDI16 RP0,0
L_144:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,96,32
    .byte 32,32,32,32,32,113,49,32,32,32,122,115,97,119,50,32
    .byte 32,99,120,100,101,52,51,32,32,32,118,102,116,114,53,32
    .byte 32,110,98,104,103,121,54,32,32,32,109,106,117,55,56,32
    .byte 32,44,107,105,111,48,57,32,32,46,47,108,59,112,45,32
    .byte 32,32,39,32,91,61,32,32,32,32,32,93,32,92,0
str_1:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,126,32
    .byte 32,32,32,32,32,81,33,32,32,32,90,83,65,87,64,32
    .byte 32,67,88,68,69,36,35,32,32,32,86,70,84,82,37,32
    .byte 32,78,66,72,71,89,94,32,32,32,77,74,85,38,42,32
    .byte 32,60,75,73,79,41,40,32,32,62,63,76,58,80,95,32
    .byte 32,32,34,32,123,43,32,32,32,32,32,125,32,124,0
str_2:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_3:
    .byte 32,32,32,32,32,32,32,32,32,32,82,69,78,65,77,69
    .byte 32,69,78,84,82,89,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_4:
    .byte 32,32,32,32,32,32,32,32,32,32,78,69,87,32,84,69
    .byte 88,84,32,70,73,76,69,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,0
str_5:
    .byte 32,32,32,32,32,32,32,32,32,32,77,65,75,69,32,68
    .byte 73,82,69,67,84,79,82,89,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_6:
    .byte 32,32,83,104,111,114,116,32,110,97,109,101,32,40,56,46
    .byte 51,41,44,32,69,78,84,69,82,47,69,83,67,32,32,32
    .byte 32,32,0
str_7:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 0
str_8:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_9:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_10:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_11:
    .byte 32,32,32,32,32,32,32,32,89,32,67,111,110,102,105,114
    .byte 109,32,32,78,47,69,83,67,32,67,97,110,99,101,108,32
    .byte 32,32,0
str_12:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_13:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
