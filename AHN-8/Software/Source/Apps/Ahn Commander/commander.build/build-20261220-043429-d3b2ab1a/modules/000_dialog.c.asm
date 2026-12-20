; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_646973706C61795F6E616D65
.extern c_6B65795F77616974
.extern c_6B65795F63686172
.global c_61736B6E616D65
.global c_636F6E6669726D
.global c_7175657279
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
L_2:
L_4:
; C dialog.c:8  char text[13];uint8_t n=0,i,j,base,ext,c;uint16_t k;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+16],R0
L_5:
L_6:
L_7:
L_8:
L_9:
L_10:
L_11:
; C dialog.c:9  for(i=0;i<11;++i)raw[i]=32;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_13:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_15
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
L_14:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JR L_13
L_15:
L_12:
; C dialog.c:10  text[0]=0;
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dialog.c:11  if(rename==1){display_name(selected,text);while(text[n])++n;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,3
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
L_20:
    LDI16 RP0,3
    ADD16 RP0,RP3
    LDXI R2,[RP3+16]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+16],R0
L_21:
    JR L_20
L_22:
L_19:
L_18:
L_16:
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
; C dialog.c:13  ahn8_text_write(3,11,1,rename==1?"          RENAME ENTRY            ":rename==2?"          NEW TEXT FILE            ":" 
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
    BNE L_23
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_24
L_23:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_25
; relaxed conditional jump
    LDI16 RP0,str_2
    JR L_26
L_25:
    LDI16 RP0,str_3
L_26:
L_24:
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
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_28:
; C dialog.c:15  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_30
; C dialog.c:16  ahn8_text_write(6,13,0,"                ");ahn8_text_write(6,13,0,text);
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_5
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
    BNE L_32
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_32:
; C dialog.c:18  if(k==102 && n){text[--n]=0;continue;}
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_36
; relaxed conditional jump
    LDXI R0,[RP3+16]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_37
L_36:
    LDI16 RP0,0
L_37:
    OR R0,R1
    BEQ L_34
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
    JMP L_29
L_38:
L_34:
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
L_40:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_42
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
    BNE L_44
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+20],R0
    JR L_42
L_46:
L_44:
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
L_43:
L_41:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JR L_40
L_42:
L_39:
; C dialog.c:21  if(k==90 && base && (!ext || n>base+1))break;
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LDXI R0,[RP3+19]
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
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_53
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
    JR L_54
L_53:
    LDI16 RP0,1
L_54:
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
    JMP L_30
L_47:
; C dialog.c:22  c=letter(k);if(k==73 && rename && base && !ext)c=46;
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    CALL fn_letter_104
    ADJSP +2
    LDI R1,0
    STXI [RP3+21],R0
    LDXI16 RP0,[RP3+22]
    LDI16 RP1,0x0049
    CMP16 RP0,RP1
    BNE L_61
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_62
L_61:
    LDI16 RP0,0
L_62:
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_60
L_59:
    LDI16 RP0,0
L_60:
    OR R0,R1
    BEQ L_57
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
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,0x002E
    LDI R1,0
    STXI [RP3+21],R0
L_55:
; C dialog.c:23  if(c && n<12 && ((!ext && (base<8 || c==46)) || (ext && n-base<4 && c!=46))){text[n++]=c;text[n]=0;}
    LDXI R0,[RP3+21]
    LDI R1,0
    OR R0,R1
    BEQ L_67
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
    JR L_68
L_67:
    LDI16 RP0,0
L_68:
    OR R0,R1
    BNE +3
    JMP L_65
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_71
; relaxed conditional jump
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_73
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
    JR L_74
L_73:
    LDI16 RP0,1
L_74:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_72
L_71:
    LDI16 RP0,0
L_72:
    OR R0,R1
    BNE L_69
; relaxed conditional jump
    LDXI R0,[RP3+20]
    LDI R1,0
    OR R0,R1
    BEQ L_77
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
    JR L_78
L_77:
    LDI16 RP0,0
L_78:
    OR R0,R1
    BEQ L_75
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
    JR L_76
L_75:
    LDI16 RP0,0
L_76:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_70
L_69:
    LDI16 RP0,1
L_70:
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
L_79:
L_63:
L_31:
L_29:
; C dialog.c:15  while(1){
    JMP L_28
L_30:
L_27:
; C dialog.c:25  j=0;for(i=0;i<n;++i){if(text[i]==46){j=8;continue;}raw[j++]=text[i];}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_81:
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+16]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_83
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
    BNE L_85
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+18],R0
    JR L_82
L_87:
L_85:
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
L_84:
L_82:
    LDXI R0,[RP3+17]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    JMP L_81
L_83:
L_80:
; C dialog.c:26  return 1;
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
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
L_89:
L_91:
L_92:
; C dialog.c:30  ahn8_text_write(3,10,1,"                                  ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_6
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
    LDI16 RP0,str_7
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
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_93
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
L_95:
L_93:
; C dialog.c:33  ahn8_text_write(3,13,1,"        Y Confirm  N/ESC Cancel   ");
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_97:
; C dialog.c:34  do{k=key_wait();}while(k!=53 && k!=49 && k!=118);
    CALL c_6B65795F77616974
    STXI16 [RP3+17],RP0
L_100:
L_98:
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    BEQ L_103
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
    JR L_104
L_103:
    LDI16 RP0,0
L_104:
    OR R0,R1
    BEQ L_101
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
    JR L_102
L_101:
    LDI16 RP0,0
L_102:
    OR R0,R1
    BNE L_97
; relaxed conditional jump
L_99:
L_96:
; C dialog.c:35  return k==53;
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    JR L_88
L_90:
    LDI16 RP0,0
L_88:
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
L_106:
; C dialog.c:38  uint8_t n=0,c;uint16_t k;out[0]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_108:
L_109:
L_110:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C dialog.c:39  ahn8_text_write(0,27,1,"                                        ");ahn8_text_write(0,27,1,label);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_10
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
L_112:
; C dialog.c:40  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_114
; C dialog.c:41  ahn8_text_write(0,28,0,"                                        ");ahn8_text_write(0,28,0,out);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_11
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
; C dialog.c:42  k=key_wait();if(k==118)return 0;if(k==90)return n!=0;
    CALL c_6B65795F77616974
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_116
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_105
L_116:
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_118
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    LDI R1,0
    JMP L_105
L_118:
; C dialog.c:43  if(k==102){if(n)out[--n]=0;}else{c=key_char(k);if(c&&n<max){out[n++]=c;out[n]=0;}}
    LDXI16 RP0,[RP3+7]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_120
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    OR R0,R1
    BEQ L_123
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
L_123:
L_122:
    JMP L_121
L_120:
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    CALL c_6B65795F63686172
    ADJSP +2
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    OR R0,R1
    BEQ L_128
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
    JR L_129
L_128:
    LDI16 RP0,0
L_129:
    OR R0,R1
    BEQ L_126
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
L_130:
L_126:
L_125:
L_121:
L_115:
L_113:
; C dialog.c:40  while(1){
    JMP L_112
L_114:
L_111:
L_107:
    LDI16 RP0,0
L_105:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_letter_104:
; C dialog.c:2  static uint8_t letter(uint16_t k){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_132:
; C dialog.c:3  uint8_t c=key_char(k);if(c>=97 && c<=122)c-=32;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6B65795F63686172
    ADJSP +2
    LDI R1,0
    STXI [RP3+2],R0
L_134:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_137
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
    JR L_138
L_137:
    LDI16 RP0,0
L_138:
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
L_135:
; C dialog.c:4  if((c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='-'||c=='_')return c;
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_147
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
    JR L_148
L_147:
    LDI16 RP0,0
L_148:
    OR R0,R1
    BNE L_145
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_149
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
    JR L_150
L_149:
    LDI16 RP0,0
L_150:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_146
L_145:
    LDI16 RP0,1
L_146:
    OR R0,R1
    BNE L_143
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
    JR L_144
L_143:
    LDI16 RP0,1
L_144:
    OR R0,R1
    BNE L_141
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
    JR L_142
L_141:
    LDI16 RP0,1
L_142:
    OR R0,R1
    BEQ L_139
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    JR L_131
L_139:
; C dialog.c:5  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_131
L_133:
    LDI16 RP0,0
L_131:
    LDI16 RP1,8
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
    .byte 32,32,32,32,32,32,32,32,32,32,78,69,87,32,84,69
    .byte 88,84,32,70,73,76,69,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,0
str_3:
    .byte 32,32,32,32,32,32,32,32,32,32,77,65,75,69,32,68
    .byte 73,82,69,67,84,79,82,89,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_4:
    .byte 32,32,83,104,111,114,116,32,110,97,109,101,32,40,56,46
    .byte 51,41,44,32,69,78,84,69,82,47,69,83,67,32,32,32
    .byte 32,32,0
str_5:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 0
str_6:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_7:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_8:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,0
str_9:
    .byte 32,32,32,32,32,32,32,32,89,32,67,111,110,102,105,114
    .byte 109,32,32,78,47,69,83,67,32,67,97,110,99,101,108,32
    .byte 32,32,0
str_10:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_11:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
