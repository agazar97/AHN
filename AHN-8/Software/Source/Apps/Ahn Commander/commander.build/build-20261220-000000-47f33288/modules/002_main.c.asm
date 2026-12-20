; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F636F756E74
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F6B6579
.extern c_6469736B5F6D6F756E74
.extern c_656E7472795F636C7573746572
.extern c_6C6567616C
.extern c_6469725F72656164
.extern c_63616368655F72656164
.extern c_736F72745F70616E656C
.extern c_6D61726B5F746F67676C65
.extern c_6D61726B5F616C6C
.global c_63757272656E74
.global c_72656672657368
.global c_646973706C61795F6E616D65
.global c_646563696D616C
.global c_6B65795F706F6C6C
.global c_6B65795F77616974
.global c_70726F6772657373
.extern c_6F7065726174696F6E
.extern c_7669657765725F6F70656E
.extern c_647261775F70616E656C
.extern c_647261775F737461747573
.global c_7365745F737461747573
.global c_6368726F6D65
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
; C main.c:8  uint32_t current(uint8_t p){return paths[(uint16_t)p*16+depth[p]];}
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
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_6:
; C main.c:9  void refresh(uint8_t p){cursor[p]=0;top[p]=0;dir_result[p]=dir_read(p,current(p));}
    LDI16 RP0,c_637572736F72
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_746F70
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6469725F726573756C74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_63757272656E74
    ADJSP +4
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6469725F72656164
    ADJSP +6
    POP16 RP1
    STX16 [RP1],RP0
L_7:
    LDI16 RP0,0
L_5:
    LDI16 RP1,14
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
; C main.c:11  uint8_t i,j=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_12:
; C main.c:12  for(i=0;i<8;++i)if(e[i]!=32)name[j++]=e[i];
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
; C main.c:13  if(e[8]!=32){name[j++]=46;for(i=8;i<11;++i)if(e[i]!=32)name[j++]=e[i];}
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
; C main.c:14  name[j]=0;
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
; C main.c:17  char tmp[11];uint8_t i=0,j;uint32_t q;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_32:
L_33:
L_34:
L_36:
; C main.c:18  do{q=n/10UL;tmp[i++]=48+(uint8_t)(n-q*10UL);n=q;}while(n);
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
; C main.c:19  for(j=0;j<i;++j)out[j]=tmp[i-j-1];out[i]=0;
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
; C main.c:23  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_51
; C main.c:24  k=ahn8_key();if(k==65535)return k;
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
; C main.c:25  if(k==224){prefix=1;continue;}if(k==240){release=1;continue;}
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
; C main.c:26  if(k==20){control=!release;prefix=0;release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BNE L_61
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
L_63:
L_61:
; C main.c:27  if(release){prefix=0;release=0;continue;}
    LD R0,[g_release_691]
    LDI R1,0
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_release_691+0],R0
    JR L_50
L_66:
L_64:
; C main.c:28  if(prefix)k|=256;if(control)k|=512;prefix=0;return k;
    LD R0,[g_prefix_690]
    LDI R1,0
    OR R0,R1
    BEQ L_67
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,1
    STXI16 [RP3+0],RP0
L_67:
    LD R0,[g_control_692]
    LDI R1,0
    OR R0,R1
    BEQ L_69
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,2
    STXI16 [RP3+0],RP0
L_69:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDXI16 RP0,[RP3+0]
    JR L_44
L_52:
L_50:
; C main.c:23  while(1){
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
L_72:
L_74:
L_76:
; C main.c:31  uint16_t key_wait(void){uint16_t k;do{k=key_poll();}while(k==65535);return k;}
    CALL c_6B65795F706F6C6C
    STXI16 [RP3+0],RP0
L_79:
L_77:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_76
; relaxed conditional jump
L_78:
L_75:
    LDXI16 RP0,[RP3+0]
    JR L_71
L_73:
    LDI16 RP0,0
L_71:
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
L_81:
L_83:
L_84:
L_85:
L_86:
; C main.c:39  char d[11],t[11],bar[11];uint8_t i;uint32_t step=total/10UL;decimal(done,d);decimal(total,t);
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
L_87:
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
; C main.c:40  for(i=0;i<10;++i)bar[i]=(done==total || (step && done>=step*(i+1)))?35:45;bar[10]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+41],R0
L_89:
    LDXI R0,[RP3+41]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_91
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
    BLO L_96
    BNE L_97
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_96
    BNE L_97
    JR L_98
L_96:
    LDI16 RP0,0
    JR L_99
L_97:
    LDI16 RP0,0
    JR L_99
L_98:
    LDI16 RP0,1
L_99:
    POP16 RP3
    OR R0,R1
    BEQ +3
    JMP L_94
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
    JMP L_100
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
    BLO L_102
    BNE L_103
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_102
    BNE L_103
    JR L_104
L_102:
    LDI16 RP0,0
    JR L_105
L_103:
    LDI16 RP0,1
    JR L_105
L_104:
    LDI16 RP0,1
L_105:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_101
L_100:
    LDI16 RP0,0
L_101:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_95
L_94:
    LDI16 RP0,1
L_95:
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDI16 RP0,0x0023
    JR L_93
L_92:
    LDI16 RP0,0x002D
L_93:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_90:
    LDXI R0,[RP3+41]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+41],R0
    JMP L_89
L_91:
L_88:
    LDI16 RP0,30
    ADD16 RP0,RP3
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:41  ahn8_text_write(0,27,1,"COPY:                                   ");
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
; C main.c:42  ahn8_text_write(6,27,1,d);ahn8_text_write(17,27,1,"/");ahn8_text_write(19,27,1,t);ahn8_text_write(30,27,1,bar);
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
; C main.c:43  ahn8_text_write(0,28,2,"ESC CANCEL (CURRENT FILE)               ");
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
L_82:
    LDI16 RP0,0
L_80:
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
L_107:
L_109:
L_110:
L_111:
; C main.c:34  ahn8_text_write(0,28,2,"                                        ");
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
; C main.c:35  ahn8_text_write(0,28,2,s);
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
; C main.c:36  if(r){for(i=0;i<4;++i){n=(r>>((3-i)*4))&15;h[i]=n<10?48+n:55+n;}h[4]=0;ahn8_text_write(35,28,2,h);}
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BNE +3
    JMP L_112
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
L_116:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_118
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
    BEQ L_121
L_120:
    SHR R1
    RCR R0
    DEC R2
    BNE L_120
L_121:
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
    BGE L_122
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_123
L_122:
    LDI16 RP0,0x0037
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
L_123:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_119:
L_117:
    LDXI R0,[RP3+9]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
    JMP L_116
L_118:
L_115:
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
L_114:
L_112:
L_108:
    LDI16 RP0,0
L_106:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_6368726F6D65:
; C commander.h:71  void chrome(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_125:
; C main.c:81  ahn8_text_write(0,0,1," AHN COMMANDER 0.6.0          FILES     ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:82  frame(0);frame(20);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_frame_89
    ADJSP +2
    LDI16 RP0,0x0014
    LDI R1,0
    PUSH16 RP0
    CALL fn_frame_89
    ADJSP +2
; C main.c:83  ahn8_text_write(0,27,0,"F2 SORT  INS TAG CTRL+A ALL CTRL+R REF  ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:84  ahn8_text_write(0,29,1,"F3 VIEW F5 CPY F6 REN F7 MK F8 DEL F10 X");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_126:
    LDI16 RP0,0
L_124:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_vaddr_85:
; C main.c:46  static void vaddr(uint16_t a) { REG(0xF104)=(uint8_t)a; REG(0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_128:
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_129:
    LDI16 RP0,0
L_127:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_color_86:
; C main.c:47  static void color(uint8_t bank,uint8_t index,uint16_t rgb) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_131:
; C main.c:48  uint16_t a=(uint16_t)bank*32+(uint16_t)index*2;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R2,5
L_133:
    SHL R0
    RCL R1
    DEC R2
    BNE L_133
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_134:
; C main.c:49  REG(0xF110)=(uint8_t)a; REG(0xF111)=(uint8_t)(a>>8);
    LDI16 RP0,0xF110
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF111
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:50  REG(0xF112)=(uint8_t)rgb; REG(0xF112)=(uint8_t)(rgb>>8);
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF112
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_132:
    LDI16 RP0,0
L_130:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_box_tile_87:
; C main.c:52  static void box_tile(uint8_t x,uint8_t y,uint8_t t) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_136:
; C main.c:53  vaddr(0xD600+((uint16_t)y<<7)+((uint16_t)x<<1));
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R2,7
L_138:
    SHL R0
    RCL R1
    DEC R2
    BNE L_138
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_vaddr_85
    ADJSP +2
; C main.c:54  REG(0xF106)=t; REG(0xF106)=7;
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_137:
    LDI16 RP0,0
L_135:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_theme_88:
; C main.c:56  static void theme(void) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_140:
L_142:
L_143:
L_144:
L_145:
L_146:
; C main.c:58  color(0,0,0x008); color(0,1,0xFFF);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0FFF
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
; C main.c:59  color(1,0,0x0AA); color(1,1,0x000);
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00AA
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
; C main.c:60  color(2,0,0x008); color(2,1,0xFF5);
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0FF5
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
; C main.c:61  color(3,0,0x008); color(3,1,0x5FF);
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x05FF
    PUSH16 RP0
    CALL fn_color_86
    ADJSP +6
; C main.c:62  REG(0xF107)=1; vaddr(0xB600);
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xB600
    PUSH16 RP0
    CALL fn_vaddr_85
    ADJSP +2
; C main.c:64  for(t=0;t<6;++t) for(y=0;y<8;++y) for(x=0;x<8;x+=2) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_148:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BLT +3
    JMP L_150
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_152:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_154
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_156:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_158
; C main.c:65  a=0; b=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
; C main.c:66  if((t==0 || (t==2 && x>=4) || (t==3 && x<=2) || (t==4 && x>=4) || (t==5 && x<=2)) && y==3) { a=1; b=1; }
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_170
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_172
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_171
L_170:
    LDI16 RP0,1
L_171:
    OR R0,R1
    BNE L_168
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_174
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_175
L_174:
    LDI16 RP0,0
L_175:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_169
L_168:
    LDI16 RP0,1
L_169:
    OR R0,R1
    BNE L_166
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_176
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_167
L_166:
    LDI16 RP0,1
L_167:
    OR R0,R1
    BNE L_164
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_178
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_165
L_164:
    LDI16 RP0,1
L_165:
    OR R0,R1
    BEQ L_162
; relaxed conditional jump
    LDXI R0,[RP3+1]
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
    JR L_163
L_162:
    LDI16 RP0,0
L_163:
    OR R0,R1
    BEQ L_160
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+4],R0
L_180:
L_160:
; C main.c:67  if((t==1 || ((t==2 || t==3) && y>=3) || ((t==4 || t==5) && y<=3)) && x==4) a=1;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_187
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_191
; relaxed conditional jump
    LDXI R0,[RP3+0]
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
    JR L_192
L_191:
    LDI16 RP0,1
L_192:
    OR R0,R1
    BEQ L_189
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_190
L_189:
    LDI16 RP0,0
L_190:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_188
L_187:
    LDI16 RP0,1
L_188:
    OR R0,R1
    BNE L_185
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ L_195
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_196
L_195:
    LDI16 RP0,1
L_196:
    OR R0,R1
    BEQ L_193
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_194
L_193:
    LDI16 RP0,0
L_194:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_186
L_185:
    LDI16 RP0,1
L_186:
    OR R0,R1
    BEQ L_183
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_184
L_183:
    LDI16 RP0,0
L_184:
    OR R0,R1
    BEQ L_181
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
L_181:
; C main.c:68  if((t==3 || t==5) && x==4 && y==3) a=1;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_203
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_204
L_203:
    LDI16 RP0,1
L_204:
    OR R0,R1
    BEQ L_201
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_202
L_201:
    LDI16 RP0,0
L_202:
    OR R0,R1
    BEQ L_199
; relaxed conditional jump
    LDXI R0,[RP3+1]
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
    JR L_200
L_199:
    LDI16 RP0,0
L_200:
    OR R0,R1
    BEQ L_197
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
L_197:
; C main.c:69  REG(0xF106)=(a<<4)|b;
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R2,4
L_205:
    SHL R0
    RCL R1
    DEC R2
    BNE L_205
    LDXI R2,[RP3+4]
    LDI R3,0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_159:
L_157:
; C main.c:64  for(t=0;t<6;++t) for(y=0;y<8;++y) for(x=0;x<8;x+=2) {
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_156
L_158:
L_155:
L_153:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_152
L_154:
L_151:
L_149:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_148
L_150:
L_147:
L_141:
    LDI16 RP0,0
L_139:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_frame_89:
; C main.c:72  static void frame(uint8_t x) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_207:
L_209:
; C main.c:74  box_tile(x,1,2); box_tile(x+19,1,3);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0013
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
; C main.c:75  box_tile(x,25,4); box_tile(x+19,25,5);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0013
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
; C main.c:76  for(i=1;i<19;++i) { box_tile(x+i,1,0); box_tile(x+i,25,0); }
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+1],R0
L_211:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0013
    CMP16 RP0,RP1
    BGE L_213
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
    LDXI R0,[RP3+0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
L_214:
L_212:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JR L_211
L_213:
L_210:
; C main.c:77  for(i=2;i<25;++i) { box_tile(x,i,1); box_tile(x+19,i,1); }
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+1],R0
L_216:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BGE L_218
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0013
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_box_tile_87
    ADJSP +6
L_219:
L_217:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JR L_216
L_218:
L_215:
L_208:
    LDI16 RP0,0
L_206:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_enter_90:
; C main.c:86  static void enter(void){
    LDI16 RP1,20
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_221:
L_223:
L_224:
; C main.c:88  if(!counts[active] || dir_result[active] || depth[active]==15)return;
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_229
; relaxed conditional jump
    LDI16 RP0,c_6469725F726573756C74
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_230
L_229:
    LDI16 RP0,1
L_230:
    OR R0,R1
    BNE L_227
; relaxed conditional jump
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_228
L_227:
    LDI16 RP0,1
L_228:
    OR R0,R1
    BEQ L_225
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_220
L_225:
; C main.c:89  if(cache_read(active,cursor[active],entry))return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    BEQ L_231
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_220
L_231:
; C main.c:90  if(!(entry[11]&16))return;
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_233
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_220
L_233:
; C main.c:91  c=entry_cluster(entry);if(c<3||!legal(c))return;
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,8
    ADD16 RP0,RP3
    MOV16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    MOV16 RP2,RP0
    LDI16 RP0,12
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
    BLO L_239
    BNE L_240
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_239
    BNE L_240
    JR L_241
L_239:
    LDI16 RP0,1
    JR L_242
L_240:
    LDI16 RP0,0
    JR L_242
L_241:
    LDI16 RP0,0
L_242:
    POP16 RP3
    OR R0,R1
    BNE L_237
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,16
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
    JR L_238
L_237:
    LDI16 RP0,1
L_238:
    OR R0,R1
    BEQ L_235
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_220
L_235:
; C main.c:92  ++depth[active];paths[(uint16_t)active*16+depth[active]]=c;
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_7061746873
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R2,4
L_243:
    SHL R0
    RCL R1
    DEC R2
    BNE L_243
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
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
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
; C main.c:93  n=path_names+((uint16_t)active*16+depth[active])*13;display_name(entry,n);refresh(active);
    LDI16 RP0,c_706174685F6E616D6573
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R2,4
L_244:
    SHL R0
    RCL R1
    DEC R2
    BNE L_244
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x000D
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
L_222:
    LDI16 RP0,0
L_220:
    LDI16 RP1,20
    ADD16 RP3,RP1
    RET

fn_updir_91:
; C main.c:95  static void updir(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_246:
; C main.c:96  if(depth[active]){paths[(uint16_t)active*16+depth[active]]=0;--depth[active];refresh(active);}
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_248
    LDI16 RP0,c_7061746873
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R2,4
L_251:
    SHL R0
    RCL R1
    DEC R2
    BNE L_251
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
L_250:
L_248:
L_247:
    LDI16 RP0,0
L_245:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_draw_92:
; C main.c:98  static void draw(void){draw_panel(0);draw_panel(1);draw_status();}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_253:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_647261775F70616E656C
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_647261775F70616E656C
    ADJSP +2
    CALL c_647261775F737461747573
L_254:
    LDI16 RP0,0
L_252:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:99  int main(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_256:
L_258:
L_259:
; C main.c:101  ahn8_text_reset();theme();chrome();
    CALL c_61686E385F746578745F7265736574
    CALL fn_theme_88
    CALL c_6368726F6D65
; C main.c:102  commander_mount_result=disk_mount();
    CALL c_6469736B5F6D6F756E74
    ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
; C main.c:103  if(!commander_mount_result && ahn8_bank_count()<120)commander_mount_result=ERR_LIMIT;
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_262
; relaxed conditional jump
    CALL c_61686E385F62616E6B5F636F756E74
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_263
L_262:
    LDI16 RP0,0
L_263:
    OR R0,R1
    BEQ L_260
; relaxed conditional jump
    LDI16 RP0,0x7209
    ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
L_260:
; C main.c:104  if(commander_mount_result){set_status("DISK/BANK MOUNT FAILED",commander_mount_result);}
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    OR R0,R1
    BEQ L_264
; relaxed conditional jump
    LDI16 RP0,str_7
    PUSH16 RP0
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_266:
    JR L_265
L_264:
; C main.c:105  else{paths[0]=2;paths[16]=2;refresh(0);refresh(1);draw();}
    LDI16 RP0,c_7061746873
    PUSH16 RP0
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,c_7061746873
    LDI16 RP1,0x0040
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
    CALL fn_draw_92
L_267:
L_265:
L_269:
; C main.c:106  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_271
; C main.c:107  k=key_wait();redraw=1;
    CALL c_6B65795F77616974
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
; C main.c:108  if(k==9||k==118){ahn8_text_reset();return 0;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BEQ L_275
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_276
L_275:
    LDI16 RP0,1
L_276:
    OR R0,R1
    BEQ L_273
; relaxed conditional jump
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JMP L_255
L_277:
L_273:
; C main.c:109  if(commander_mount_result)continue;
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    OR R0,R1
    BEQ L_278
; relaxed conditional jump
    JMP L_270
L_278:
; C main.c:110  if(k==13)active=1-active;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_280
; relaxed conditional jump
    LDI16 RP0,0x0001
    LD R2,[c_616374697665]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    ST [c_616374697665+0],R0
    JMP L_281
L_280:
; C main.c:111  else if(k==373 && cursor[active])--cursor[active];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0175
    CMP16 RP0,RP1
    BNE L_284
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_285
L_284:
    LDI16 RP0,0
L_285:
    OR R0,R1
    BEQ L_282
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    DEC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    JMP L_283
L_282:
; C main.c:112  else if(k==370 && cursor[active]+1<counts[active])++cursor[active];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0172
    CMP16 RP0,RP1
    BNE L_288
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_289
L_288:
    LDI16 RP0,0
L_289:
    OR R0,R1
    BEQ L_286
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    JMP L_287
L_286:
; C main.c:113  else if(k==381){if(cursor[active]>20)cursor[active]-=20;else cursor[active]=0;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x017D
    CMP16 RP0,RP1
    BNE L_290
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLS L_293
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    JR L_294
L_293:
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
L_294:
L_292:
    JMP L_291
L_290:
; C main.c:114  else if(k==378 && counts[active]){cursor[active]+=20;if(cursor[active]>=counts[active])cursor[active]=counts[active]-1;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x017A
    CMP16 RP0,RP1
    BNE L_297
; relaxed conditional jump
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_298
L_297:
    LDI16 RP0,0
L_298:
    OR R0,R1
    BEQ L_295
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_300
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    DEC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
L_300:
L_299:
    JMP L_296
L_295:
; C main.c:115  else if(k==364)cursor[active]=0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x016C
    CMP16 RP0,RP1
    BNE L_302
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    JMP L_303
L_302:
; C main.c:116  else if(k==361 && counts[active])cursor[active]=counts[active]-1;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0169
    CMP16 RP0,RP1
    BNE L_306
; relaxed conditional jump
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_307
L_306:
    LDI16 RP0,0
L_307:
    OR R0,R1
    BEQ L_304
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    DEC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    JMP L_305
L_304:
; C main.c:117  else if(k==90)enter();
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BNE L_308
; relaxed conditional jump
    CALL fn_enter_90
    JMP L_309
L_308:
; C main.c:118  else if(k==102)updir();
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_310
; relaxed conditional jump
    CALL fn_updir_91
    JMP L_311
L_310:
; C main.c:119  else if(k==557)refresh(active);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x022D
    CMP16 RP0,RP1
    BNE L_312
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
    JMP L_313
L_312:
; C main.c:120  else if(k==368 && counts[active]){mark_toggle(active,cursor[active]);if(cursor[active]+1<counts[active])++cursor[active]
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0170
    CMP16 RP0,RP1
    BNE L_316
; relaxed conditional jump
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_317
L_316:
    LDI16 RP0,0
L_317:
    OR R0,R1
    BEQ L_314
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_6D61726B5F746F67676C65
    ADJSP +4
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_319
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
L_319:
L_318:
    JMP L_315
L_314:
; C main.c:121  else if(k==540)mark_all(active);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x021C
    CMP16 RP0,RP1
    BNE L_321
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D61726B5F616C6C
    ADJSP +2
    JMP L_322
L_321:
; C main.c:122  else if(k==6){sort_mode[active]=(sort_mode[active]+1)&3;dir_result[active]=sort_panel(active);cursor[active]=0;top[activ
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BEQ +3
    JMP L_323
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    ANDI R0,3
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6469725F726573756C74
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F72745F70616E656C
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_746F70
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
; C main.c:123  if(sort_mode[active]==0)set_status("SORT: NAME",0);else if(sort_mode[active]==1)set_status("SORT: EXTENSION",0);else if(
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE L_326
; relaxed conditional jump
    LDI16 RP0,str_8
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_327
L_326:
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_328
; relaxed conditional jump
    LDI16 RP0,str_9
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_329
L_328:
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_330
; relaxed conditional jump
    LDI16 RP0,str_10
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_331
L_330:
    LDI16 RP0,str_11
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_331:
L_329:
L_327:
L_325:
    JMP L_324
L_323:
; C main.c:124  else if(k==3 || k==11 || k==131 || k==10){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_338
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_339
L_338:
    LDI16 RP0,1
L_339:
    OR R0,R1
    BNE L_336
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0083
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_337
L_336:
    LDI16 RP0,1
L_337:
    OR R0,R1
    BNE L_334
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_335
L_334:
    LDI16 RP0,1
L_335:
    OR R0,R1
    BEQ L_332
; relaxed conditional jump
; C main.c:125  if(!dir_result[active]&&!dir_result[1-active]){operation(k);chrome();}
    LDI16 RP0,c_6469725F726573756C74
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_343
; relaxed conditional jump
    LDI16 RP0,c_6469725F726573756C74
    PUSH16 RP0
    LDI16 RP0,0x0001
    LD R2,[c_616374697665]
    LDI R3,0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_344
L_343:
    LDI16 RP0,0
L_344:
    OR R0,R1
    BEQ L_341
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    CALL c_6F7065726174696F6E
    ADJSP +2
    CALL c_6368726F6D65
L_345:
L_341:
L_340:
    JMP L_333
L_332:
; C main.c:127  else if(k==4 && !dir_result[active] && counts[active]){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_350
; relaxed conditional jump
    LDI16 RP0,c_6469725F726573756C74
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_351
L_350:
    LDI16 RP0,0
L_351:
    OR R0,R1
    BEQ L_348
; relaxed conditional jump
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_349
L_348:
    LDI16 RP0,0
L_349:
    OR R0,R1
    BNE +3
    JMP L_346
; C main.c:128  if(!cache_read(active,cursor[active],entry) && !(entry[11]&16)){viewer_open(entry);chrome();}
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_355
; relaxed conditional jump
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_356
L_355:
    LDI16 RP0,0
L_356:
    OR R0,R1
    BEQ L_353
; relaxed conditional jump
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_7669657765725F6F70656E
    ADJSP +2
    CALL c_6368726F6D65
L_357:
L_353:
L_352:
    JR L_347
L_346:
; C main.c:129  }else redraw=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_347:
L_333:
L_324:
L_322:
L_315:
L_313:
L_311:
L_309:
L_305:
L_303:
L_296:
L_291:
L_287:
L_283:
L_281:
; C main.c:130  if(cursor[active]<top[active])top[active]=cursor[active];
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_746F70
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_358
; relaxed conditional jump
    LDI16 RP0,c_746F70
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
    POP16 RP1
    STX16 [RP1],RP0
L_358:
; C main.c:131  if(cursor[active]>=top[active]+20)top[active]=cursor[active]-19;
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_746F70
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO L_360
; relaxed conditional jump
    LDI16 RP0,c_746F70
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
    LDI16 RP1,0x0013
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_360:
; C main.c:132  if(redraw)draw();
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_362
; relaxed conditional jump
    CALL fn_draw_92
L_362:
L_272:
L_270:
; C main.c:106  while(1){
    JMP L_269
L_271:
L_268:
; C main.c:134  return 0;
    LDI16 RP0,0x0000
    JR L_255
L_257:
    LDI16 RP0,0
L_255:
    LDI16 RP1,12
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
    .byte 32,65,72,78,32,67,79,77,77,65,78,68,69,82,32,48
    .byte 46,54,46,48,32,32,32,32,32,32,32,32,32,32,70,73
    .byte 76,69,83,32,32,32,32,32,0
str_5:
    .byte 70,50,32,83,79,82,84,32,32,73,78,83,32,84,65,71
    .byte 32,67,84,82,76,43,65,32,65,76,76,32,67,84,82,76
    .byte 43,82,32,82,69,70,32,32,0
str_6:
    .byte 70,51,32,86,73,69,87,32,70,53,32,67,80,89,32,70
    .byte 54,32,82,69,78,32,70,55,32,77,75,32,70,56,32,68
    .byte 69,76,32,70,49,48,32,88,0
str_7:
    .byte 68,73,83,75,47,66,65,78,75,32,77,79,85,78,84,32
    .byte 70,65,73,76,69,68,0
str_8:
    .byte 83,79,82,84,58,32,78,65,77,69,0
str_9:
    .byte 83,79,82,84,58,32,69,88,84,69,78,83,73,79,78,0
str_10:
    .byte 83,79,82,84,58,32,83,73,90,69,0
str_11:
    .byte 83,79,82,84,58,32,77,79,68,73,70,73,67,65,84,73
    .byte 79,78,32,68,65,84,69,0
