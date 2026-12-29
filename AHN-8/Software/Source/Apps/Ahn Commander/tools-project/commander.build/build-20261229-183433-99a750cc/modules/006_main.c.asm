; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F6B6579
.extern c_6469736B5F6D6F756E74
.global c_63757272656E74
.global c_72656672657368
.global c_646973706C61795F6E616D65
.global c_646563696D616C
.global c_6B65795F706F6C6C
.global c_6B65795F77616974
.global c_70726F6772657373
.extern c_7669657765725F6F70656E
.global c_7365745F737461747573
.extern c_656469746F725F6F70656E
.extern c_6C61756E63685F6E616D6564
.extern c_6D61696C626F785F7772697465
.extern c_6D61696C626F785F72656164
.extern c_6D61696C626F785F636C656172
.extern c_66696C655F696E666F
.extern c_6170705F6D656E75
.global c_6D61696E
.global c_636F756E7473
.global c_637572736F72
.global c_746F70
.global c_6469725F726573756C74
.global c_6D61726B6564
.global c_6C696D69746564
.global c_616374697665
.global c_6465707468
.global c_736F72745F6D6F6465
.global c_656E747279
.global c_73656C6563746564
.global c_7061746873
.global c_6D61726B65645F6279746573
.global c_706174685F6E616D6573
.global c_7669657765725F726F77
.global c_636F6D6D616E6465725F6D6F756E745F726573756C74
.global c_636F6D6D616E6465725F6F7065726174696F6E5F726573756C74
.global c_7669657765725F726573756C74
.global c_73686966745F646F776E
.extern c_6D61696C626F785F6D6F6465
.section .bss
c_636F756E7473:
.space 4
c_637572736F72:
.space 4
c_746F70:
.space 4
c_6469725F726573756C74:
.space 4
c_6D61726B6564:
.space 4
c_6C696D69746564:
.space 2
c_616374697665:
.space 1
c_6465707468:
.space 2
c_736F72745F6D6F6465:
.space 2
c_656E747279:
.space 32
c_73656C6563746564:
.space 32
c_7061746873:
.space 128
c_6D61726B65645F6279746573:
.space 8
c_706174685F6E616D6573:
.space 416
c_7669657765725F726F77:
.space 41
c_636F6D6D616E6465725F6D6F756E745F726573756C74:
.space 2
c_636F6D6D616E6465725F6F7065726174696F6E5F726573756C74:
.space 2
c_7669657765725F726573756C74:
.space 2
g_prefix_690:
.space 1
g_release_691:
.space 1
g_control_692:
.space 1
c_73686966745F646F776E:
.space 1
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

c_63757272656E74:
; C commander.h:59  uint32_t current(uint8_t p);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
; C main.c:9  uint32_t current(uint8_t p){return paths[(uint16_t)p*16+depth[p]];}
    LDI16 RP0,c_7061746873
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R2,4
L_4:
    SHL R0
    RCL R1
    DEC R2
    BNE L_4
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDS16 RP1,[SP+4]
    CALL __os_copy4
    JR L_1
L_3:
    LDS16 RP1,[SP+4]
    LDI16 RP0,0
    STXI16 [RP1+0],RP0
    STXI16 [RP1+2],RP0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_72656672657368:
; C commander.h:60  void refresh(uint8_t p);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_6:
L_7:
    LDI16 RP0,0
L_5:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_646973706C61795F6E616D65:
; C commander.h:61  void display_name(const uint8_t *e,char *name);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_9:
L_11:
; C main.c:12  uint8_t i,j=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_12:
; C main.c:13  for(i=0;i<8;++i)if(e[i]!=32)name[j++]=e[i];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_14:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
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
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_17:
L_15:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    JR L_14
L_16:
L_13:
; C main.c:14  if(e[8]!=32){name[j++]=46;for(i=8;i<11;++i)if(e[i]!=32)name[j++]=e[i];}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE +3
    JMP L_19
    LDXI16 RP0,[RP3+2]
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
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+4],R0
L_23:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BGE L_25
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_26
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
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
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_26:
L_24:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    JR L_23
L_25:
L_22:
L_21:
L_19:
; C main.c:15  name[j]=0;
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_646563696D616C:
; C commander.h:62  void decimal(uint32_t n,char *out);
    LDI16 RP1,35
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
L_29:
L_31:
; C main.c:18  char tmp[11];uint8_t i=0,j;uint32_t q;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_32:
L_33:
L_34:
L_36:
; C main.c:19  do{q=n/10UL;tmp[i++]=48+(uint8_t)(n-q*10UL);n=q;}while(n);
    MOV16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,0x000A
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP0
    PUSH16 RP1
    LDI16 RP0,4
    PUSH16 RP0
    LDI16 RP0,0
    PUSH16 RP0
    CALL c_5F5F61686E385F77646976
    ADJSP +8
    OR R0,R1
    BEQ +3
    JMP __div_zero
    POP16 RP0
    LDI16 RP1,19
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+17]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+17],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,27
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDI16 RP1,0x000A
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP0
    PUSH16 RP1
    LDI16 RP0,4
    PUSH16 RP0
    CALL c_5F5F61686E385F776D756C
    ADJSP +6
    POP16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    SUB16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    SBC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    LDX16 RP0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP3
    CALL __os_copy4
L_39:
L_37:
    MOV16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R4,0
    LDXI16 RP1,[RP0+0]
    OR R4,R2
    OR R4,R3
    LDXI16 RP1,[RP0+2]
    OR R4,R2
    OR R4,R3
    TEST R4,R4
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    OR R0,R1
    BEQ +3
    JMP L_36
L_38:
L_35:
; C main.c:20  for(j=0;j<i;++j)out[j]=tmp[i-j-1];out[i]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_41:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDXI R2,[RP3+17]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_43
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDXI R2,[RP3+18]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+17]
    LDI R1,0
    LDXI R2,[RP3+18]
    LDI R3,0
    SUB16 RP0,RP1
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_42:
    LDXI R0,[RP3+18]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    JR L_41
L_43:
L_40:
    LDXI16 RP0,[RP3+4]
    LDXI R2,[RP3+17]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_30:
    LDI16 RP0,0
L_28:
    LDI16 RP1,35
    ADD16 RP3,RP1
    RET

c_6B65795F706F6C6C:
; C commander.h:63  uint16_t key_poll(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_45:
L_47:
L_49:
; C main.c:24  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_51
; C main.c:25  k=ahn8_key();if(k==65535)return k;
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_53
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_44
L_53:
; C main.c:26  if(k==224){prefix=1;continue;}if(k==240){release=1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_55
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_prefix_690+0],R0
    JMP L_50
L_57:
L_55:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_58
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_release_691+0],R0
    JMP L_50
L_60:
L_58:
; C main.c:27  if(!prefix && (k==18 || k==89)){shift_down=!release;release=0;continue;}
    LD R0,[g_prefix_690]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BEQ L_65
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
    JR L_66
L_65:
    LDI16 RP0,1
L_66:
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
    LD R0,[g_release_691]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_73686966745F646F776E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_release_691+0],R0
    JMP L_50
L_67:
L_61:
; C main.c:28  if(k==20){control=!release;prefix=0;release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BNE L_68
; relaxed conditional jump
    LD R0,[g_release_691]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [g_control_692+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_release_691+0],R0
    JR L_50
L_70:
L_68:
; C main.c:29  if(release){prefix=0;release=0;continue;}
    LD R0,[g_release_691]
    LDI R1,0
    OR R0,R1
    BEQ L_71
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_release_691+0],R0
    JR L_50
L_73:
L_71:
; C main.c:30  if(prefix)k|=256;if(control)k|=512;prefix=0;return k;
    LD R0,[g_prefix_690]
    LDI R1,0
    OR R0,R1
    BEQ L_74
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,1
    STXI16 [RP3+0],RP0
L_74:
    LD R0,[g_control_692]
    LDI R1,0
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,2
    STXI16 [RP3+0],RP0
L_76:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDXI16 RP0,[RP3+0]
    JR L_44
L_52:
L_50:
; C main.c:24  while(1){
    JMP L_49
L_51:
L_48:
L_46:
    LDI16 RP0,0
L_44:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6B65795F77616974:
; C commander.h:64  uint16_t key_wait(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_79:
L_81:
L_83:
; C main.c:33  uint16_t key_wait(void){uint16_t k;do{k=key_poll();}while(k==65535);return k;}
    CALL c_6B65795F706F6C6C
    STXI16 [RP3+0],RP0
L_86:
L_84:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_83
; relaxed conditional jump
L_85:
L_82:
    LDXI16 RP0,[RP3+0]
    JR L_78
L_80:
    LDI16 RP0,0
L_78:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_70726F6772657373:
; C commander.h:65  void progress(uint32_t done,uint32_t total);
    LDI16 RP1,70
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
L_88:
L_90:
L_91:
L_92:
L_93:
; C main.c:41  char d[11],t[11],bar[11];uint8_t i;uint32_t step=total/10UL;decimal(done,d);decimal(total,t);
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,46
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,50
    ADD16 RP0,RP3
    LDI16 RP1,0x000A
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP0
    PUSH16 RP1
    LDI16 RP0,4
    PUSH16 RP0
    LDI16 RP0,0
    PUSH16 RP0
    CALL c_5F5F61686E385F77646976
    ADJSP +8
    OR R0,R1
    BEQ +3
    JMP __div_zero
    POP16 RP0
    LDI16 RP1,42
    ADD16 RP1,RP3
    CALL __os_copy4
L_94:
    MOV16 RP0,RP3
    LDI16 RP1,46
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,46
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,19
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
; C main.c:42  for(i=0;i<10;++i)bar[i]=(done==total || (step && done>=step*(i+1)))?35:45;bar[10]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+41],R0
L_96:
    LDXI R0,[RP3+41]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_98
    LDI16 RP0,30
    ADD16 RP0,RP3
    LDXI R2,[RP3+41]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,46
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,50
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_103
    BNE L_104
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_103
    BNE L_104
    JR L_105
L_103:
    LDI16 RP0,0
    JR L_106
L_104:
    LDI16 RP0,0
    JR L_106
L_105:
    LDI16 RP0,1
L_106:
    POP16 RP3
    OR R0,R1
    BEQ +3
    JMP L_101
    LDI16 RP0,42
    ADD16 RP0,RP3
    LDI16 RP1,54
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R4,0
    LDXI16 RP1,[RP0+0]
    OR R4,R2
    OR R4,R3
    LDXI16 RP1,[RP0+2]
    OR R4,R2
    OR R4,R3
    TEST R4,R4
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_107
    MOV16 RP0,RP3
    LDI16 RP1,58
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,42
    ADD16 RP0,RP3
    LDI16 RP1,62
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+41]
    LDI R1,0
    INC16 RP0
    MOV16 RP2,RP0
    LDI16 RP0,66
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP0
    PUSH16 RP1
    LDI16 RP0,4
    PUSH16 RP0
    CALL c_5F5F61686E385F776D756C
    ADJSP +6
    POP16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_109
    BNE L_110
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_109
    BNE L_110
    JR L_111
L_109:
    LDI16 RP0,0
    JR L_112
L_110:
    LDI16 RP0,1
    JR L_112
L_111:
    LDI16 RP0,1
L_112:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_108
L_107:
    LDI16 RP0,0
L_108:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_102
L_101:
    LDI16 RP0,1
L_102:
    OR R0,R1
    BEQ L_99
; relaxed conditional jump
    LDI16 RP0,0x0023
    JR L_100
L_99:
    LDI16 RP0,0x002D
L_100:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_97:
    LDXI R0,[RP3+41]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+41],R0
    JMP L_96
L_98:
L_95:
    LDI16 RP0,30
    ADD16 RP0,RP3
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:43  ahn8_text_write(0,27,1,"COPY:                                   ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:44  ahn8_text_write(6,27,1,d);ahn8_text_write(17,27,1,"/");ahn8_text_write(19,27,1,t);ahn8_text_write(30,27,1,bar);
    LDI16 RP0,0x0006
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0011
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0013
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,19
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,30
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:45  ahn8_text_write(0,28,2,"ESC CANCEL (CURRENT FILE)               ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_89:
    LDI16 RP0,0
L_87:
    LDI16 RP1,70
    ADD16 RP3,RP1
    RET

c_7365745F737461747573:
; C commander.h:70  void set_status(const char *s,uint16_t r);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_114:
L_116:
L_117:
L_118:
; C main.c:36  ahn8_text_write(0,28,2,"                                        ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:37  ahn8_text_write(0,28,2,s);
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:38  if(r){for(i=0;i<4;++i){n=(r>>((3-i)*4))&15;h[i]=n<10?48+n:55+n;}h[4]=0;ahn8_text_write(35,28,2,h);}
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BNE +3
    JMP L_119
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
L_123:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_125
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDXI R2,[RP3+9]
    LDI R3,0
    SUB16 RP0,RP1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_128
L_127:
    SHR R1
    RCR R0
    DEC R2
    BNE L_127
L_128:
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDXI R2,[RP3+9]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BGE L_129
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_130
L_129:
    LDI16 RP0,0x0037
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
L_130:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_126:
L_124:
    LDXI R0,[RP3+9]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
    JMP L_123
L_125:
L_122:
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0023
    PUSH16 RP0
    LDI16 RP0,0x001C
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_121:
L_119:
L_115:
    LDI16 RP0,0
L_113:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:50  int main(void){
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_132:
L_134:
; C main.c:52  ahn8_text_reset();
    CALL c_61686E385F746578745F7265736574
; C main.c:53  r=disk_mount();
    CALL c_6469736B5F6D6F756E74
    STXI16 [RP3+0],RP0
; C main.c:54  if(r||!mailbox_read()||mailbox_mode<1||mailbox_mode>5){set_status("START TOOLS FROM AHN COMMANDER",r);key_wait();return 
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BNE L_141
; relaxed conditional jump
    CALL c_6D61696C626F785F72656164
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_142
L_141:
    LDI16 RP0,1
L_142:
    OR R0,R1
    BNE L_139
; relaxed conditional jump
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_140
L_139:
    LDI16 RP0,1
L_140:
    OR R0,R1
    BNE L_137
; relaxed conditional jump
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_138
L_137:
    LDI16 RP0,1
L_138:
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LDI16 RP0,str_4
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    CALL c_6B65795F77616974
    LDI16 RP0,0x0000
    JMP L_131
L_143:
L_135:
; C main.c:56  counts[active]=cursor[active]+1;
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
; C main.c:57  if(mailbox_mode==1)viewer_open(selected);else if(mailbox_mode==4)file_info();else if(mailbox_mode==5)app_menu();else edi
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_144
; relaxed conditional jump
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_7669657765725F6F70656E
    ADJSP +2
    JR L_145
L_144:
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_146
; relaxed conditional jump
    CALL c_66696C655F696E666F
    JR L_147
L_146:
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_148
; relaxed conditional jump
    CALL c_6170705F6D656E75
    JR L_149
L_148:
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    PUSH16 RP0
    CALL c_656469746F725F6F70656E
    ADJSP +2
L_149:
L_147:
L_145:
; C main.c:58  r=mailbox_write(0);if(!r)r=launch_named((const uint8_t *)"AHNCMD  A8X");
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_6D61696C626F785F7772697465
    ADJSP +2
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_150
; relaxed conditional jump
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_6C61756E63685F6E616D6564
    ADJSP +2
    STXI16 [RP3+0],RP0
L_150:
; C main.c:59  if(r==ERR_MISSING)r=launch_named((const uint8_t *)"MYAPP   A8X");
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BNE L_152
; relaxed conditional jump
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_6C61756E63685F6E616D6564
    ADJSP +2
    STXI16 [RP3+0],RP0
L_152:
; C main.c:60  mailbox_clear();set_status("RETURN FAILED - REBOOT TO SHELL",r);key_wait();return 0;
    CALL c_6D61696C626F785F636C656172
    LDI16 RP0,str_7
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    CALL c_6B65795F77616974
    LDI16 RP0,0x0000
    JR L_131
L_133:
    LDI16 RP0,0
L_131:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
.extern c_5F5F61686E385F77646976
.extern c_5F5F61686E385F776D756C
str_0:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_1:
    .byte 67,79,80,89,58,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_2:
    .byte 47,0
str_3:
    .byte 69,83,67,32,67,65,78,67,69,76,32,40,67,85,82,82
    .byte 69,78,84,32,70,73,76,69,41,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_4:
    .byte 83,84,65,82,84,32,84,79,79,76,83,32,70,82,79,77
    .byte 32,65,72,78,32,67,79,77,77,65,78,68,69,82,0
str_5:
    .byte 65,72,78,67,77,68,32,32,65,56,88,0
str_6:
    .byte 77,89,65,80,80,32,32,32,65,56,88,0
str_7:
    .byte 82,69,84,85,82,78,32,70,65,73,76,69,68,32,45,32
    .byte 82,69,66,79,79,84,32,84,79,32,83,72,69,76,76,0
