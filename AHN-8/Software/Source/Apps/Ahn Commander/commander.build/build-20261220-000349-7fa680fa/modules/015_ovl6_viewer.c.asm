; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F6B6579
.extern c_61686E385F62616E6B5F7772697465
.extern c_656E7472795F636C7573746572
.extern c_6765743136
.extern c_6C6567616C
.extern c_6661745F676574
.global c_7669657765725F6F70656E
.extern c_68657834
.extern c_636C656172726F77
.extern c_72656E646572
.extern c_7669657765725F726573756C74
.extern c_7669657765725F726F77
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

c_7669657765725F6F70656E:
; C commander.h:67  void viewer_open(uint8_t *e);
    LDI16 RP1,25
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
L_7:
L_8:
; C ovl6_viewer.c:19  uint16_t lo,hi,need,total,tail,page=0,k; uint8_t mode=0,br=0,ext=0,i,j;
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_9:
L_10:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+16],R0
L_11:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_12:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_13:
L_14:
L_15:
; C ovl6_viewer.c:20  lo=get16(e+28); hi=get16(e+30);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    STXI16 [RP3+4],RP0
; C ovl6_viewer.c:22  viewer_result=0; if(hi>8 || (hi==8 && lo)) viewer_result=0x7304;
    LDI16 RP0,0x0000
    ST16 [c_7669657765725F726573756C74+0],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHI L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,0
L_21:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_19
L_18:
    LDI16 RP0,1
L_19:
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDI16 RP0,0x7304
    ST16 [c_7669657765725F726573756C74+0],RP0
L_16:
; C ovl6_viewer.c:23  need=(hi<<7)+(lo>>9); if(lo&511) ++need;
    LDXI16 RP0,[RP3+4]
    LDI R2,7
L_22:
    SHL R0
    RCL R1
    DEC R2
    BNE L_22
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+2]
    ANDI R1,1
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
L_23:
; C ovl6_viewer.c:24  if(need>1024) viewer_result=0x7304;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0400
    CMP16 RP0,RP1
    BLS L_25
; relaxed conditional jump
    LDI16 RP0,0x7304
    ST16 [c_7669657765725F726573756C74+0],RP0
L_25:
; C ovl6_viewer.c:25  total=(hi<<9)+(lo>>7); tail=lo&127; if(tail) ++total; else tail=128;
    LDXI16 RP0,[RP3+4]
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R2,7
L_27:
    SHR R1
    RCR R0
    DEC R2
    BNE L_27
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+2]
    ANDI R0,127
    LDI R1,0
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    INC16 RP0
    STXI16 [RP3+8],RP0
    JR L_29
L_28:
    LDI16 RP0,0x0080
    STXI16 [RP3+10],RP0
L_29:
; C ovl6_viewer.c:26  if(!viewer_result && need) viewer_result=index_file(entry_cluster(e),need);
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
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
    LDI16 RP0,21
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,21
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL fn_index_file_88
    ADJSP +6
    ST16 [c_7669657765725F726573756C74+0],RP0
L_30:
; C ovl6_viewer.c:27  for(i=0;i<30;++i) { clearrow(); ahn8_text_write(0,i,0,row); }
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+19],R0
L_35:
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_37
; relaxed conditional jump
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI R0,[RP3+19]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_38:
L_36:
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
    JR L_35
L_37:
L_34:
; C ovl6_viewer.c:28  clearrow(); j=0; for(i=0;i<8;++i) if(e[i]!=32) row[j++]=e[i]; if(e[8]!=32) { row[j++]=46; for(i=8;i<11;++i) if(e[i]!=32)
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+20],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+19],R0
L_40:
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+19]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDXI R0,[RP3+20]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+20],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+19]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_43:
L_41:
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
    JR L_40
L_42:
L_39:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE +3
    JMP L_45
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDXI R0,[RP3+20]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+20],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+19],R0
L_49:
    LDXI R0,[RP3+19]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+19]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_52
; relaxed conditional jump
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    LDXI R0,[RP3+20]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+20],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+19]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_52:
L_50:
    LDXI R0,[RP3+19]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+19],R0
    JR L_49
L_51:
L_48:
L_47:
L_45:
; C ovl6_viewer.c:29  ahn8_text_write(0,0,1,row);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl6_viewer.c:30  ahn8_text_write(0,29,1," F2 TEXT/HEX  PGUP/PGDN  ESC CLOSE      ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl6_viewer.c:31  if(viewer_result) { clearrow(); hex4(0,viewer_result); ahn8_text_write(0,3,2,"FILE CHAIN ERROR"); ahn8_text_write(0,4,2,
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    CALL c_636C656172726F77
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_7669657765725F726573756C74]
    PUSH16 RP0
    CALL c_68657834
    ADJSP +4
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,c_7669657765725F726F77
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_56:
    JR L_55
L_54:
; C ovl6_viewer.c:32  else render(page,total,tail,mode);
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656E646572
    ADJSP +8
L_55:
L_58:
; C ovl6_viewer.c:33  while(1) {
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_60
; C ovl6_viewer.c:34  k=ahn8_key(); if(k==65535) continue;
    CALL c_61686E385F6B6579
    STXI16 [RP3+14],RP0
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_62
; relaxed conditional jump
    JMP L_59
L_62:
; C ovl6_viewer.c:35  if(k==224) { ext=1; continue; } if(k==240) { br=1; continue; }
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_64
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+18],R0
    JMP L_59
L_66:
L_64:
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_67
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+17],R0
    JMP L_59
L_69:
L_67:
; C ovl6_viewer.c:36  if(!br) {
    LDXI R0,[RP3+17]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_70
; C ovl6_viewer.c:37  if(!ext && (k==118 || k==9 || k==4)) return;
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BEQ L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_80
L_79:
    LDI16 RP0,1
L_80:
    OR R0,R1
    BNE L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,1
L_78:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_76
L_75:
    LDI16 RP0,0
L_76:
    OR R0,R1
    BEQ L_73
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_73:
; C ovl6_viewer.c:38  if(!viewer_result) {
    LD16 RP0,[c_7669657765725F726573756C74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_81
; C ovl6_viewer.c:39  if(!ext && k==6) mode=1-mode;
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_86
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0006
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
    LDI16 RP0,0
L_87:
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDXI R2,[RP3+16]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+16],R0
    JMP L_85
L_84:
; C ovl6_viewer.c:40  else if(ext && (k==122 || k==114) && page+1<total) ++page;
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    BEQ L_94
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_95
L_94:
    LDI16 RP0,1
L_95:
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
    LDXI16 RP0,[RP3+12]
    INC16 RP0
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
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
    LDXI16 RP0,[RP3+12]
    INC16 RP0
    STXI16 [RP3+12],RP0
    JMP L_89
L_88:
; C ovl6_viewer.c:41  else if(ext && (k==125 || k==117) && page) --page;
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x007D
    CMP16 RP0,RP1
    BEQ L_102
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_103
L_102:
    LDI16 RP0,1
L_103:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_101
L_100:
    LDI16 RP0,0
L_101:
    OR R0,R1
    BEQ L_98
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_99
L_98:
    LDI16 RP0,0
L_99:
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    DEC16 RP0
    STXI16 [RP3+12],RP0
    JMP L_97
L_96:
; C ovl6_viewer.c:42  else if(ext && k==108) page=0;
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    BEQ L_106
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x006C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_107
L_106:
    LDI16 RP0,0
L_107:
    OR R0,R1
    BEQ L_104
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
    JR L_105
L_104:
; C ovl6_viewer.c:43  else if(ext && k==105 && total) page=total-1;
    LDXI R0,[RP3+18]
    LDI R1,0
    OR R0,R1
    BEQ L_112
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0069
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_113
L_112:
    LDI16 RP0,0
L_113:
    OR R0,R1
    BEQ L_110
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_111
L_110:
    LDI16 RP0,0
L_111:
    OR R0,R1
    BEQ L_108
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    DEC16 RP0
    STXI16 [RP3+12],RP0
L_108:
L_105:
L_97:
L_89:
L_85:
; C ovl6_viewer.c:44  render(page,total,tail,mode);
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI R0,[RP3+16]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656E646572
    ADJSP +8
L_83:
L_81:
L_72:
L_70:
; C ovl6_viewer.c:47  br=0; ext=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_61:
L_59:
; C ovl6_viewer.c:33  while(1) {
    JMP L_58
L_60:
L_57:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,25
    ADD16 RP3,RP1
    RET

fn_index_file_88:
; C ovl6_viewer.c:7  static uint16_t index_file(uint32_t cl,uint16_t need) {
    LDI16 RP1,26
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+4],RP0
L_115:
L_117:
L_118:
L_119:
; C ovl6_viewer.c:9  for(i=0;i<need;++i){
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_121:
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLO +3
    JMP L_123
; C ovl6_viewer.c:10  if(cl<3 || !legal(cl))return ERR_CHAIN;
    MOV16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    MOV16 RP2,RP0
    LDI16 RP0,18
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_129
    BNE L_130
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_129
    BNE L_130
    JR L_131
L_129:
    LDI16 RP0,1
    JR L_132
L_130:
    LDI16 RP0,0
    JR L_132
L_131:
    LDI16 RP0,0
L_132:
    POP16 RP3
    OR R0,R1
    BNE L_127
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,22
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6C6567616C
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_128
L_127:
    LDI16 RP0,1
L_128:
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_114
L_125:
; C ovl6_viewer.c:11  r=ahn8_bank_write(24,(uint16_t)(i<<2),(uint8_t *)&cl,4);if(r)return r;
    LDI16 RP0,0x0018
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F7772697465
    ADJSP +8
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_114
L_133:
; C ovl6_viewer.c:12  r=fat_get(cl,&next);if(r)return r;
    MOV16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_114
L_135:
; C ovl6_viewer.c:13  if(i==need-1 && next!=EOC)return ERR_CHAIN;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_139
; relaxed conditional jump
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,18
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0FFF
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_141
    BNE L_142
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_141
    BNE L_142
    JR L_143
L_141:
    LDI16 RP0,1
    JR L_144
L_142:
    LDI16 RP0,1
    JR L_144
L_143:
    LDI16 RP0,0
L_144:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_140
L_139:
    LDI16 RP0,0
L_140:
    OR R0,R1
    BEQ L_137
; relaxed conditional jump
    LDI16 RP0,0x7202
    JR L_114
L_137:
; C ovl6_viewer.c:14  cl=next;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP3
    CALL __os_copy4
L_124:
L_122:
; C ovl6_viewer.c:9  for(i=0;i<need;++i){
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
    JMP L_121
L_123:
L_120:
; C ovl6_viewer.c:16  return 0;
    LDI16 RP0,0x0000
    JR L_114
L_116:
    LDI16 RP0,0
L_114:
    LDI16 RP1,26
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
str_0:
    .byte 32,70,50,32,84,69,88,84,47,72,69,88,32,32,80,71
    .byte 85,80,47,80,71,68,78,32,32,69,83,67,32,67,76,79
    .byte 83,69,32,32,32,32,32,32,0
str_1:
    .byte 70,73,76,69,32,67,72,65,73,78,32,69,82,82,79,82
    .byte 0
