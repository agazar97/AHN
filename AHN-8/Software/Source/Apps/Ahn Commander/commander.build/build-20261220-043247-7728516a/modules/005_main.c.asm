; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F636F756E74
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F6B6579
.extern c_6469736B5F6D6F756E74
.extern c_656E7472795F636C7573746572
.extern c_657175616C
.extern c_6C6567616C
.extern c_63616368655F72656164
.extern c_736F72745F70616E656C
.extern c_6D61726B5F746F67676C65
.extern c_6D61726B5F616C6C
.global c_63757272656E74
.extern c_72656672657368
.extern c_646973706C61795F6E616D65
.global c_646563696D616C
.global c_6B65795F706F6C6C
.global c_6B65795F77616974
.global c_70726F6772657373
.extern c_6F7065726174696F6E
.extern c_647261775F70616E656C
.extern c_647261775F737461747573
.global c_7365745F737461747573
.global c_6368726F6D65
.extern c_746F6F6C735F6D656E75
.extern c_6C6F61645F73657474696E6773
.extern c_6C61756E63685F617070
.extern c_6D61696C626F785F72656164
.extern c_6D61696C626F785F636C656172
.extern c_6F70656E5F746F6F6C
.extern c_7570646972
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
L_6:
L_8:
; C main.c:11  char tmp[11];uint8_t i=0,j;uint32_t q;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+17],R0
L_9:
L_10:
L_11:
L_13:
; C main.c:12  do{q=n/10UL;tmp[i++]=48+(uint8_t)(n-q*10UL);n=q;}while(n);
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
L_16:
L_14:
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
    JMP L_13
L_15:
L_12:
; C main.c:13  for(j=0;j<i;++j)out[j]=tmp[i-j-1];out[i]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+18],R0
L_18:
    LDXI R0,[RP3+18]
    LDI R1,0
    LDXI R2,[RP3+17]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_20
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
L_19:
    LDXI R0,[RP3+18]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+18],R0
    JR L_18
L_20:
L_17:
    LDXI16 RP0,[RP3+4]
    LDXI R2,[RP3+17]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDI16 RP0,0
L_5:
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
L_22:
L_24:
L_26:
; C main.c:17  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_28
; C main.c:18  k=ahn8_key();if(k==65535)return k;
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_30
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_21
L_30:
; C main.c:19  if(k==224){prefix=1;continue;}if(k==240){release=1;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_32
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_prefix_690+0],R0
    JMP L_27
L_34:
L_32:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_release_691+0],R0
    JMP L_27
L_37:
L_35:
; C main.c:20  if(!prefix && (k==18 || k==89)){shift_down=!release;release=0;continue;}
    LD R0,[g_prefix_690]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BEQ L_42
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
    JR L_43
L_42:
    LDI16 RP0,1
L_43:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_41
L_40:
    LDI16 RP0,0
L_41:
    OR R0,R1
    BEQ L_38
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
    JMP L_27
L_44:
L_38:
; C main.c:21  if(k==20){control=!release;prefix=0;release=0;continue;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BNE L_45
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
    JR L_27
L_47:
L_45:
; C main.c:22  if(release){prefix=0;release=0;continue;}
    LD R0,[g_release_691]
    LDI R1,0
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_release_691+0],R0
    JR L_27
L_50:
L_48:
; C main.c:23  if(prefix)k|=256;if(control)k|=512;prefix=0;return k;
    LD R0,[g_prefix_690]
    LDI R1,0
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,1
    STXI16 [RP3+0],RP0
L_51:
    LD R0,[g_control_692]
    LDI R1,0
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ORI R1,2
    STXI16 [RP3+0],RP0
L_53:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_prefix_690+0],R0
    LDXI16 RP0,[RP3+0]
    JR L_21
L_29:
L_27:
; C main.c:17  while(1){
    JMP L_26
L_28:
L_25:
L_23:
    LDI16 RP0,0
L_21:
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
L_56:
L_58:
L_60:
; C main.c:26  uint16_t key_wait(void){uint16_t k;do{k=key_poll();}while(k==65535);return k;}
    CALL c_6B65795F706F6C6C
    STXI16 [RP3+0],RP0
L_63:
L_61:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_60
; relaxed conditional jump
L_62:
L_59:
    LDXI16 RP0,[RP3+0]
    JR L_55
L_57:
    LDI16 RP0,0
L_55:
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
L_65:
L_67:
L_68:
L_69:
L_70:
; C main.c:34  char d[11],t[11],bar[11];uint8_t i;uint32_t step=total/10UL;decimal(done,d);decimal(total,t);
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
L_71:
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
; C main.c:35  for(i=0;i<10;++i)bar[i]=(done==total || (step && done>=step*(i+1)))?35:45;bar[10]=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+41],R0
L_73:
    LDXI R0,[RP3+41]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BLT +3
    JMP L_75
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
    BLO L_80
    BNE L_81
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_80
    BNE L_81
    JR L_82
L_80:
    LDI16 RP0,0
    JR L_83
L_81:
    LDI16 RP0,0
    JR L_83
L_82:
    LDI16 RP0,1
L_83:
    POP16 RP3
    OR R0,R1
    BEQ +3
    JMP L_78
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
    JMP L_84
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
    BLO L_86
    BNE L_87
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_86
    BNE L_87
    JR L_88
L_86:
    LDI16 RP0,0
    JR L_89
L_87:
    LDI16 RP0,1
    JR L_89
L_88:
    LDI16 RP0,1
L_89:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_85
L_84:
    LDI16 RP0,0
L_85:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_79
L_78:
    LDI16 RP0,1
L_79:
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    LDI16 RP0,0x0023
    JR L_77
L_76:
    LDI16 RP0,0x002D
L_77:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_74:
    LDXI R0,[RP3+41]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+41],R0
    JMP L_73
L_75:
L_72:
    LDI16 RP0,30
    ADD16 RP0,RP3
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:36  ahn8_text_write(0,27,1,"COPY:                                   ");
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
; C main.c:37  ahn8_text_write(6,27,1,d);ahn8_text_write(17,27,1,"/");ahn8_text_write(19,27,1,t);ahn8_text_write(30,27,1,bar);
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
; C main.c:38  ahn8_text_write(0,28,2,"ESC CANCEL (CURRENT FILE)               ");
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
L_66:
    LDI16 RP0,0
L_64:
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
L_91:
L_93:
L_94:
L_95:
; C main.c:29  ahn8_text_write(0,28,2,"                                        ");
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
; C main.c:30  ahn8_text_write(0,28,2,s);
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
; C main.c:31  if(r){for(i=0;i<4;++i){n=(r>>((3-i)*4))&15;h[i]=n<10?48+n:55+n;}h[4]=0;ahn8_text_write(35,28,2,h);}
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BNE +3
    JMP L_96
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
L_100:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_102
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
    BEQ L_105
L_104:
    SHR R1
    RCR R0
    DEC R2
    BNE L_104
L_105:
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
    BGE L_106
; relaxed conditional jump
    LDI16 RP0,0x0030
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    JR L_107
L_106:
    LDI16 RP0,0x0037
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
L_107:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_103:
L_101:
    LDXI R0,[RP3+9]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
    JMP L_100
L_102:
L_99:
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
L_98:
L_96:
L_92:
    LDI16 RP0,0
L_90:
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
L_109:
; C main.c:57  ahn8_text_write(0,0,1," AHN COMMANDER 0.9.0          FILES     ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:58  frame(0);frame(20);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_frame_106
    ADJSP +2
    LDI16 RP0,0x0014
    LDI R1,0
    PUSH16 RP0
    CALL fn_frame_106
    ADJSP +2
; C main.c:59  ahn8_text_write(0,27,0,"F1 HELP F2 SORT F4 EDIT F9 MENU CTRL+F  ");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001B
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:60  ahn8_text_write(0,29,1,"F3 VIEW F5 CPY F6 REN F7 MK F8 DEL F10 X");
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x001D
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_110:
    LDI16 RP0,0
L_108:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_color_104:
; C main.c:41  static void color(uint8_t bank,uint8_t index,uint16_t rgb) {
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
L_112:
; C main.c:42  uint16_t a=(uint16_t)bank*32+(uint16_t)index*2;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R2,5
L_114:
    SHL R0
    RCL R1
    DEC R2
    BNE L_114
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_115:
; C main.c:43  REG(0xF110)=(uint8_t)a; REG(0xF111)=(uint8_t)(a>>8);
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
; C main.c:44  REG(0xF112)=(uint8_t)rgb; REG(0xF112)=(uint8_t)(rgb>>8);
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
L_113:
    LDI16 RP0,0
L_111:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_theme_105:
; C main.c:46  static void theme(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_117:
; C main.c:47  color(0,0,0x008);color(0,1,0xFFF);color(1,0,0x0AA);color(1,1,0);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0FFF
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00AA
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
; C main.c:48  color(2,0,0x008);color(2,1,0xFF5);color(3,0,0x008);color(3,1,0x5FF);
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0FF5
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x05FF
    PUSH16 RP0
    CALL fn_color_104
    ADJSP +6
L_118:
    LDI16 RP0,0
L_116:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_frame_106:
; C main.c:50  static void frame(uint8_t x){
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_120:
L_122:
; C main.c:52  ahn8_text_write(x,1,2,"+------------------+");
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:53  ahn8_text_write(x,25,2,"+------------------+");
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C main.c:54  for(i=2;i<25;++i){ahn8_text_write(x,i,2,"|");ahn8_text_write(x+19,i,2,"|");}
    LDI16 RP0,0x0002
    LDI R1,0
    STXI [RP3+1],R0
L_124:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BGE L_126
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0013
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_127:
L_125:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    JR L_124
L_126:
L_123:
L_121:
    LDI16 RP0,0
L_119:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_enter_107:
; C main.c:62  static void enter(void){
    LDI16 RP1,20
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_129:
L_131:
L_132:
; C main.c:64  if(!counts[active] || dir_result[active] || depth[active]==15)return;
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
    BNE L_137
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
    JR L_138
L_137:
    LDI16 RP0,1
L_138:
    OR R0,R1
    BNE L_135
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
    JR L_136
L_135:
    LDI16 RP0,1
L_136:
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_128
L_133:
; C main.c:65  if(cache_read(active,cursor[active],entry))return;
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
    BEQ L_139
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_128
L_139:
; C main.c:66  if(!(entry[11]&16))return;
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
    BEQ L_141
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_128
L_141:
; C main.c:67  c=entry_cluster(entry);if(c<3||!legal(c))return;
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
    BLO L_147
    BNE L_148
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_147
    BNE L_148
    JR L_149
L_147:
    LDI16 RP0,1
    JR L_150
L_148:
    LDI16 RP0,0
    JR L_150
L_149:
    LDI16 RP0,0
L_150:
    POP16 RP3
    OR R0,R1
    BNE L_145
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
    JR L_146
L_145:
    LDI16 RP0,1
L_146:
    OR R0,R1
    BEQ L_143
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_128
L_143:
; C main.c:68  ++depth[active];paths[(uint16_t)active*16+depth[active]]=c;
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
L_151:
    SHL R0
    RCL R1
    DEC R2
    BNE L_151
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
; C main.c:69  n=path_names+((uint16_t)active*16+depth[active])*13;display_name(entry,n);refresh(active);
    LDI16 RP0,c_706174685F6E616D6573
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R2,4
L_152:
    SHL R0
    RCL R1
    DEC R2
    BNE L_152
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
L_130:
    LDI16 RP0,0
L_128:
    LDI16 RP1,20
    ADD16 RP3,RP1
    RET

fn_draw_109:
; C main.c:72  static void draw(void){draw_panel(0);draw_panel(1);draw_status();}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_154:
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
L_155:
    LDI16 RP0,0
L_153:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:73  int main(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_157:
L_159:
L_160:
; C main.c:75  ahn8_text_reset();theme();chrome();
    CALL c_61686E385F746578745F7265736574
    CALL fn_theme_105
    CALL c_6368726F6D65
; C main.c:76  commander_mount_result=disk_mount();
    CALL c_6469736B5F6D6F756E74
    ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
; C main.c:77  if(!commander_mount_result && ahn8_bank_count()<120)commander_mount_result=ERR_LIMIT;
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_163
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
    JR L_164
L_163:
    LDI16 RP0,0
L_164:
    OR R0,R1
    BEQ L_161
; relaxed conditional jump
    LDI16 RP0,0x7209
    ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
L_161:
; C main.c:78  if(commander_mount_result){set_status("DISK/BANK MOUNT FAILED",commander_mount_result);}
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    OR R0,R1
    BEQ L_165
; relaxed conditional jump
    LDI16 RP0,str_11
    PUSH16 RP0
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_167:
    JMP L_166
L_165:
L_169:
L_170:
; C main.c:80  uint16_t a,b;load_settings();paths[0]=2;paths[16]=2;
    CALL c_6C6F61645F73657474696E6773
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
; C main.c:81  if(mailbox_read()&&mailbox_mode==0){a=cursor[0];b=cursor[1];mailbox_clear();refresh(0);refresh(1);if(a<counts[0])cursor[
    CALL c_6D61696C626F785F72656164
    OR R0,R1
    BEQ L_173
; relaxed conditional jump
    LD R0,[c_6D61696C626F785F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_174
L_173:
    LDI16 RP0,0
L_174:
    OR R0,R1
    BNE +3
    JMP L_171
    LDI16 RP0,c_637572736F72
    LDX16 RP0,[RP0]
    STXI16 [RP3+3],RP0
    LDI16 RP0,c_637572736F72
    INC16 RP0
    INC16 RP0
    LDX16 RP0,[RP0]
    STXI16 [RP3+5],RP0
    CALL c_6D61696C626F785F636C656172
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
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_176
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    POP16 RP1
    STX16 [RP1],RP0
L_176:
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    INC16 RP0
    INC16 RP0
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_178
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    POP16 RP1
    STX16 [RP1],RP0
L_178:
    LDI16 RP0,c_637572736F72
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLO L_180
; relaxed conditional jump
    LDI16 RP0,c_746F70
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0013
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_180:
    LDI16 RP0,c_637572736F72
    INC16 RP0
    INC16 RP0
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLO L_182
; relaxed conditional jump
    LDI16 RP0,c_746F70
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    INC16 RP0
    INC16 RP0
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0013
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_182:
L_175:
    JMP L_172
L_171:
; C main.c:82  else{mailbox_clear();paths[0]=2;paths[16]=2;depth[0]=0;depth[1]=0;refresh(0);refresh(1);}
    CALL c_6D61696C626F785F636C656172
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
    LDI16 RP0,c_6465707468
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6465707468
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
L_184:
L_172:
; C main.c:83  draw();
    CALL fn_draw_109
L_168:
L_166:
L_186:
; C main.c:85  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_188
; C main.c:86  k=key_wait();redraw=1;
    CALL c_6B65795F77616974
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
; C main.c:87  if(k==9||k==118){ahn8_text_reset();return 0;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BEQ L_192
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
    JR L_193
L_192:
    LDI16 RP0,1
L_193:
    OR R0,R1
    BEQ L_190
; relaxed conditional jump
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JMP L_156
L_194:
L_190:
; C main.c:88  if(commander_mount_result)continue;
    LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
    OR R0,R1
    BEQ L_195
; relaxed conditional jump
    JMP L_187
L_195:
; C main.c:89  if(k==5 || k==1 || k==555){tools_menu(k);chrome();}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BEQ L_201
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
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
    LDI16 RP0,1
L_202:
    OR R0,R1
    BNE L_199
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x022B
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
    LDI16 RP0,1
L_200:
    OR R0,R1
    BEQ L_197
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_746F6F6C735F6D656E75
    ADJSP +2
    CALL c_6368726F6D65
L_203:
    JMP L_198
L_197:
; C main.c:90  else if(k==12 || k==0x231){open_tool(k==0x231?3:2);chrome();}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BEQ L_206
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0231
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_207
L_206:
    LDI16 RP0,1
L_207:
    OR R0,R1
    BEQ L_204
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0231
    CMP16 RP0,RP1
    BNE L_209
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_210
L_209:
    LDI16 RP0,0x0002
L_210:
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F746F6F6C
    ADJSP +2
    CALL c_6368726F6D65
L_208:
    JMP L_205
L_204:
; C main.c:91  else if(k==13)active=1-active;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_211
; relaxed conditional jump
    LDI16 RP0,0x0001
    LD R2,[c_616374697665]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    ST [c_616374697665+0],R0
    JMP L_212
L_211:
; C main.c:92  else if(k==373 && cursor[active])--cursor[active];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0175
    CMP16 RP0,RP1
    BNE L_215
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
    JR L_216
L_215:
    LDI16 RP0,0
L_216:
    OR R0,R1
    BEQ L_213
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
    JMP L_214
L_213:
; C main.c:93  else if(k==370 && cursor[active]+1<counts[active])++cursor[active];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0172
    CMP16 RP0,RP1
    BNE L_219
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
    JR L_220
L_219:
    LDI16 RP0,0
L_220:
    OR R0,R1
    BEQ L_217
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
    JMP L_218
L_217:
; C main.c:94  else if(k==381){if(cursor[active]>20)cursor[active]-=20;else cursor[active]=0;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x017D
    CMP16 RP0,RP1
    BNE L_221
; relaxed conditional jump
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLS L_224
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
    JR L_225
L_224:
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
L_225:
L_223:
    JMP L_222
L_221:
; C main.c:95  else if(k==378 && counts[active]){cursor[active]+=20;if(cursor[active]>=counts[active])cursor[active]=counts[active]-1;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x017A
    CMP16 RP0,RP1
    BNE L_228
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
    JR L_229
L_228:
    LDI16 RP0,0
L_229:
    OR R0,R1
    BEQ L_226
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
    BLO L_231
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
L_231:
L_230:
    JMP L_227
L_226:
; C main.c:96  else if(k==364)cursor[active]=0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x016C
    CMP16 RP0,RP1
    BNE L_233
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
    JMP L_234
L_233:
; C main.c:97  else if(k==361 && counts[active])cursor[active]=counts[active]-1;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0169
    CMP16 RP0,RP1
    BNE L_237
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
    JR L_238
L_237:
    LDI16 RP0,0
L_238:
    OR R0,R1
    BEQ L_235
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
    JMP L_236
L_235:
; C main.c:98  else if(k==90){if(counts[active]&&!cache_read(active,cursor[active],entry)&&!(entry[11]&16)){if(equal(entry+8,(const uin
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    BEQ +3
    JMP L_239
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BEQ L_246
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
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_247
L_246:
    LDI16 RP0,0
L_247:
    OR R0,R1
    BEQ L_244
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
    JR L_245
L_244:
    LDI16 RP0,0
L_245:
    OR R0,R1
    BEQ L_242
; relaxed conditional jump
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    BEQ L_249
; relaxed conditional jump
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_6C61756E63685F617070
    ADJSP +2
    JR L_250
L_249:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F746F6F6C
    ADJSP +2
L_250:
    CALL c_6368726F6D65
L_248:
    JR L_243
L_242:
    CALL fn_enter_107
L_243:
L_241:
    JMP L_240
L_239:
; C main.c:99  else if(k==102)updir();
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0066
    CMP16 RP0,RP1
    BNE L_251
; relaxed conditional jump
    CALL c_7570646972
    JMP L_252
L_251:
; C main.c:100  else if(k==557)refresh(active);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x022D
    CMP16 RP0,RP1
    BNE L_253
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
    JMP L_254
L_253:
; C main.c:101  else if(k==368 && counts[active]){mark_toggle(active,cursor[active]);if(cursor[active]+1<counts[active])++cursor[active]
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0170
    CMP16 RP0,RP1
    BNE L_257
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
    JR L_258
L_257:
    LDI16 RP0,0
L_258:
    OR R0,R1
    BEQ L_255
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
    BHS L_260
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
L_260:
L_259:
    JMP L_256
L_255:
; C main.c:102  else if(k==540)mark_all(active);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x021C
    CMP16 RP0,RP1
    BNE L_262
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D61726B5F616C6C
    ADJSP +2
    JMP L_263
L_262:
; C main.c:103  else if(k==6){sort_mode[active]=(sort_mode[active]+1)&3;dir_result[active]=sort_panel(active);cursor[active]=0;top[activ
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BEQ +3
    JMP L_264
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
; C main.c:104  if(sort_mode[active]==0)set_status("SORT: NAME",0);else if(sort_mode[active]==1)set_status("SORT: EXTENSION",0);else if(
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE L_267
; relaxed conditional jump
    LDI16 RP0,str_13
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_268
L_267:
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_269
; relaxed conditional jump
    LDI16 RP0,str_14
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_270
L_269:
    LDI16 RP0,c_736F72745F6D6F6465
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_271
; relaxed conditional jump
    LDI16 RP0,str_15
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
    JR L_272
L_271:
    LDI16 RP0,str_16
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_272:
L_270:
L_268:
L_266:
    JMP L_265
L_264:
; C main.c:105  else if(k==3 || k==11 || k==131 || k==10){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_279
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
    JR L_280
L_279:
    LDI16 RP0,1
L_280:
    OR R0,R1
    BNE L_277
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
    JR L_278
L_277:
    LDI16 RP0,1
L_278:
    OR R0,R1
    BNE L_275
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
    JR L_276
L_275:
    LDI16 RP0,1
L_276:
    OR R0,R1
    BEQ L_273
; relaxed conditional jump
; C main.c:106  if(!dir_result[active]&&!dir_result[1-active]){operation(k);chrome();}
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
    BEQ L_284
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
    JR L_285
L_284:
    LDI16 RP0,0
L_285:
    OR R0,R1
    BEQ L_282
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    CALL c_6F7065726174696F6E
    ADJSP +2
    CALL c_6368726F6D65
L_286:
L_282:
L_281:
    JMP L_274
L_273:
; C main.c:108  else if(k==4 && !dir_result[active] && counts[active]){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_291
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
    JR L_292
L_291:
    LDI16 RP0,0
L_292:
    OR R0,R1
    BEQ L_289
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
    JR L_290
L_289:
    LDI16 RP0,0
L_290:
    OR R0,R1
    BNE +3
    JMP L_287
; C main.c:109  if(!cache_read(active,cursor[active],entry) && !(entry[11]&16)){open_tool(1);chrome();}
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
    BEQ L_296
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
    JR L_297
L_296:
    LDI16 RP0,0
L_297:
    OR R0,R1
    BEQ L_294
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F746F6F6C
    ADJSP +2
    CALL c_6368726F6D65
L_298:
L_294:
L_293:
    JR L_288
L_287:
; C main.c:110  }else redraw=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_288:
L_274:
L_265:
L_263:
L_256:
L_254:
L_252:
L_240:
L_236:
L_234:
L_227:
L_222:
L_218:
L_214:
L_212:
L_205:
L_198:
; C main.c:111  if(cursor[active]<top[active])top[active]=cursor[active];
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
    BHS L_299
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
L_299:
; C main.c:112  if(cursor[active]>=top[active]+20)top[active]=cursor[active]-19;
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
    BLO L_301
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
L_301:
; C main.c:113  if(redraw)draw();
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_303
; relaxed conditional jump
    CALL fn_draw_109
L_303:
L_189:
L_187:
; C main.c:85  while(1){
    JMP L_186
L_188:
L_185:
; C main.c:115  return 0;
    LDI16 RP0,0x0000
    JR L_156
L_158:
    LDI16 RP0,0
L_156:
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
    .byte 43,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
    .byte 45,45,45,43,0
str_5:
    .byte 43,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45
    .byte 45,45,45,43,0
str_6:
    .byte 124,0
str_7:
    .byte 124,0
str_8:
    .byte 32,65,72,78,32,67,79,77,77,65,78,68,69,82,32,48
    .byte 46,57,46,48,32,32,32,32,32,32,32,32,32,32,70,73
    .byte 76,69,83,32,32,32,32,32,0
str_9:
    .byte 70,49,32,72,69,76,80,32,70,50,32,83,79,82,84,32
    .byte 70,52,32,69,68,73,84,32,70,57,32,77,69,78,85,32
    .byte 67,84,82,76,43,70,32,32,0
str_10:
    .byte 70,51,32,86,73,69,87,32,70,53,32,67,80,89,32,70
    .byte 54,32,82,69,78,32,70,55,32,77,75,32,70,56,32,68
    .byte 69,76,32,70,49,48,32,88,0
str_11:
    .byte 68,73,83,75,47,66,65,78,75,32,77,79,85,78,84,32
    .byte 70,65,73,76,69,68,0
str_12:
    .byte 65,56,88,0
str_13:
    .byte 83,79,82,84,58,32,78,65,77,69,0
str_14:
    .byte 83,79,82,84,58,32,69,88,84,69,78,83,73,79,78,0
str_15:
    .byte 83,79,82,84,58,32,83,73,90,69,0
str_16:
    .byte 83,79,82,84,58,32,77,79,68,73,70,73,67,65,84,73
    .byte 79,78,32,68,65,84,69,0
