; AHN-8 C relocatable module
.global c_5F5F61686E385F77646976
.section .bss
.section .text
__module_init:
    RET

fn_negate_0:
; C ahn8_wdiv.c:3  static void negate(unsigned char *p,unsigned int n)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_2:
L_4:
; C ahn8_wdiv.c:5  unsigned int i,c=1,t;
    LDI16 RP0,0x0001
    STXI16 [RP3+6],RP0
L_5:
L_6:
; C ahn8_wdiv.c:6  for(i=0;i<n;i++){t=(unsigned int)(255-p[i])+c;p[i]=(unsigned char)t;c=t>>8;}
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_8:
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BHS L_10
; relaxed conditional jump
    LDI16 RP0,0x00FF
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+8]
    MOV R0,R1
    LDI R1,0
    STXI16 [RP3+6],RP0
L_11:
L_9:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_8
L_10:
L_7:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_ge_1:
; C ahn8_wdiv.c:8  static unsigned int ge(unsigned char *a,unsigned char *b,unsigned int n)
    LDI16 RP1,8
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
L_13:
L_16:
; C ahn8_wdiv.c:10  while(n){n--;if(a[n]!=b[n])return a[n]>b[n];}
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    JR L_12
L_20:
L_19:
L_17:
    JR L_16
L_18:
L_15:
; C ahn8_wdiv.c:11  return 1;
    LDI16 RP0,0x0001
    JR L_12
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_5F5F61686E385F77646976:
; C ahn8_wdiv.c:13  unsigned int __ahn8_wdiv(unsigned char *a,unsigned char *b,unsigned int n,unsigned int mode)
    LDI16 RP1,32
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+6],RP0
L_23:
; C ahn8_wdiv.c:15  unsigned char rem[8]={0,0,0,0,0,0,0,0};
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,init_0
    LDI16 RP2,8
    PUSH16 RP3
L_25:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_25
    POP16 RP3
L_26:
L_27:
L_28:
L_29:
L_30:
L_31:
; C ahn8_wdiv.c:16  unsigned int i,k,t,c,borrow,an=0,bn=0,z=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+26],RP0
L_32:
    LDI16 RP0,0x0000
    STXI16 [RP3+28],RP0
L_33:
    LDI16 RP0,0x0000
    STXI16 [RP3+30],RP0
L_34:
; C ahn8_wdiv.c:17  for(i=0;i<n;i++)z|=b[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_36:
    LDXI16 RP0,[RP3+16]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+30]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+30],RP0
L_37:
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+16],RP0
    MOV16 RP0,RP2
    JR L_36
L_38:
L_35:
; C ahn8_wdiv.c:18  if(!z)return 1;
    LDXI16 RP0,[RP3+30]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    LDI16 RP0,0x0001
    JMP L_22
L_39:
; C ahn8_wdiv.c:19  if(mode&1)
    LDXI16 RP0,[RP3+6]
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_41
; C ahn8_wdiv.c:21  an=(a[n-1]&128)!=0;bn=(b[n-1]&128)!=0;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,128
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    STXI16 [RP3+28],RP0
; C ahn8_wdiv.c:22  if(an)negate(a,n);if(bn)negate(b,n);
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_negate_0
    ADJSP +4
L_44:
    LDXI16 RP0,[RP3+28]
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_negate_0
    ADJSP +4
L_46:
L_43:
L_41:
; C ahn8_wdiv.c:24  for(k=0;k<n*8;k++)
    LDI16 RP0,0x0000
    STXI16 [RP3+18],RP0
L_49:
    LDXI16 RP0,[RP3+18]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_51
; C ahn8_wdiv.c:26  c=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+22],RP0
; C ahn8_wdiv.c:27  for(i=0;i<n;i++){t=(unsigned int)a[i]*2+c;a[i]=(unsigned char)t;c=t>>8;}
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_54:
    LDXI16 RP0,[RP3+16]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_56
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+20]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+20]
    MOV R0,R1
    LDI R1,0
    STXI16 [RP3+22],RP0
L_57:
L_55:
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+16],RP0
    MOV16 RP0,RP2
    JR L_54
L_56:
L_53:
; C ahn8_wdiv.c:28  for(i=0;i<n;i++){t=(unsigned int)rem[i]*2+c;rem[i]=(unsigned char)t;c=t>>8;}
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_59:
    LDXI16 RP0,[RP3+16]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_61
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    STXI16 [RP3+20],RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+20]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+20]
    MOV R0,R1
    LDI R1,0
    STXI16 [RP3+22],RP0
L_62:
L_60:
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+16],RP0
    MOV16 RP0,RP2
    JR L_59
L_61:
L_58:
; C ahn8_wdiv.c:29  if(c||ge(rem,b,n))
    LDXI16 RP0,[RP3+22]
    OR R0,R1
    BNE L_65
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_ge_1
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,1
L_66:
    OR R0,R1
    BNE +3
    JMP L_63
; C ahn8_wdiv.c:31  borrow=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+24],RP0
; C ahn8_wdiv.c:32  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_69:
    LDXI16 RP0,[RP3+16]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_71
; relaxed conditional jump
; C ahn8_wdiv.c:34  t=(unsigned int)rem[i]-b[i]-borrow;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDXI16 RP1,[RP3+24]
    SUB16 RP0,RP1
    STXI16 [RP3+20],RP0
; C ahn8_wdiv.c:35  rem[i]=(unsigned char)t;borrow=(t>>8)&1;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+20]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+20]
    MOV R0,R1
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    STXI16 [RP3+24],RP0
L_72:
L_70:
; C ahn8_wdiv.c:32  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+16],RP0
    MOV16 RP0,RP2
    JR L_69
L_71:
L_68:
; C ahn8_wdiv.c:37  a[0]|=1;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    ORI R0,1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_67:
L_63:
L_52:
L_50:
; C ahn8_wdiv.c:24  for(k=0;k<n*8;k++)
    LDXI16 RP0,[RP3+18]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+18],RP0
    MOV16 RP0,RP2
    JMP L_49
L_51:
L_48:
; C ahn8_wdiv.c:40  if(mode&2)
    LDXI16 RP0,[RP3+6]
    ANDI R0,2
    LDI R1,0
    OR R0,R1
    BEQ L_73
; relaxed conditional jump
; C ahn8_wdiv.c:42  for(i=0;i<n;i++)a[i]=rem[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_77:
    LDXI16 RP0,[RP3+16]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_78:
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+16],RP0
    MOV16 RP0,RP2
    JR L_77
L_79:
L_76:
; C ahn8_wdiv.c:43  if(an)negate(a,n);
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_80
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_negate_0
    ADJSP +4
L_80:
L_75:
    JR L_74
L_73:
; C ahn8_wdiv.c:45  else if(an!=bn)negate(a,n);
    LDXI16 RP0,[RP3+26]
    LDXI16 RP1,[RP3+28]
    CMP16 RP0,RP1
    BEQ L_82
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_negate_0
    ADJSP +4
L_82:
L_74:
; C ahn8_wdiv.c:46  return 0;
    LDI16 RP0,0x0000
    JR L_22
L_24:
    LDI16 RP0,0
L_22:
    LDI16 RP1,32
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 0,0,0,0,0,0,0,0
