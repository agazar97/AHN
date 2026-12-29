; AHN-8 C relocatable module
.extern c_62797465735F636F7079
.extern c_62797465735F7A65726F
.extern c_657175616C
.extern c_6C6567616C
.extern c_77726974655F736563746F72
.extern c_726561645F636C7573746572
.extern c_6661745F676574
.extern c_6661745F736574
.extern c_616C6C6F63617465
.global c_66696E645F656E747279
.global c_6D616B655F736C6F74
.global c_7075626C697368
.extern c_736563746F72
.extern c_6C6173745F636C7573746572
.extern c_646174615F7374617274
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

c_66696E645F656E747279:
; C commander.h:46  uint16_t find_entry(uint32_t dir,const uint8_t *name,uint32_t *cl,uint16_t *pos,uint8_t *lfn);
    LDI16 RP1,45
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+12]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+10]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+8],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+10],RP0
L_2:
; C ovl1_slots.c:4  uint32_t c=dir,n,steps=0;uint16_t i,r;uint8_t prev=0;
    MOV16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
L_4:
L_5:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
L_6:
L_7:
L_8:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+28],R0
L_9:
; C ovl1_slots.c:5  *cl=0;*lfn=0;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_11:
; C ovl1_slots.c:6  while(legal(c)){
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,29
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
    BNE +3
    JMP L_13
; C ovl1_slots.c:7  if(++steps>last_cluster)return ERR_CHAIN;
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    PUSH16 RP0
    LDI16 RP0,c_6C6173745F636C7573746572
    LDI16 RP1,37
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_17
    BNE L_18
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_17
    BNE L_18
    JR L_19
L_17:
    LDI16 RP0,0
    JR L_20
L_18:
    LDI16 RP0,1
    JR L_20
L_19:
    LDI16 RP0,0
L_20:
    POP16 RP3
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_1
L_15:
; C ovl1_slots.c:8  r=read_cluster(c);if(r)return r;
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_1
L_21:
; C ovl1_slots.c:9  for(i=0;i<512;i+=32){
    LDI16 RP0,0x0000
    STXI16 [RP3+24],RP0
L_24:
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_26
; C ovl1_slots.c:10  if(!sector[i])return *cl?0:ERR_MISSING;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,33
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
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_31
L_30:
    LDI16 RP0,0x7203
L_31:
    JMP L_1
L_28:
; C ovl1_slots.c:11  if(sector[i]==229){prev=0;continue;}
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BNE L_32
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+28],R0
    JMP L_25
L_34:
L_32:
; C ovl1_slots.c:12  if(sector[i+11]==15){prev=1;continue;}
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+28],R0
    JMP L_25
L_37:
L_35:
; C ovl1_slots.c:13  if(equal(sector+i,name,11)){
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
; C ovl1_slots.c:14  if(*cl)return ERR_CHAIN;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,33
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
    BEQ L_41
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_1
L_41:
; C ovl1_slots.c:15  *cl=c;*pos=i;*lfn=prev;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI R0,[RP3+28]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_40:
L_38:
; C ovl1_slots.c:17  prev=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+28],R0
L_27:
L_25:
; C ovl1_slots.c:9  for(i=0;i<512;i+=32){
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+24],RP0
    JMP L_24
L_26:
L_23:
; C ovl1_slots.c:19  r=fat_get(c,&n);if(r)return r;if(n==EOC)return *cl?0:ERR_MISSING;c=n;
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_1
L_43:
    LDI16 RP0,16
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,37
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
    BLO L_47
    BNE L_48
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_47
    BNE L_48
    JR L_49
L_47:
    LDI16 RP0,0
    JR L_50
L_48:
    LDI16 RP0,0
    JR L_50
L_49:
    LDI16 RP0,1
L_50:
    POP16 RP3
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,41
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
    BEQ L_51
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_52
L_51:
    LDI16 RP0,0x7203
L_52:
    JR L_1
L_45:
    LDI16 RP0,16
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
L_14:
L_12:
; C ovl1_slots.c:6  while(legal(c)){
    JMP L_11
L_13:
L_10:
; C ovl1_slots.c:21  return ERR_CHAIN;
    LDI16 RP0,0x7202
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,45
    ADD16 RP3,RP1
    RET

c_6D616B655F736C6F74:
; C commander.h:47  uint16_t make_slot(uint32_t dir,uint32_t *cl,uint16_t *pos);
    LDI16 RP1,53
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
L_54:
; C ovl1_slots.c:24  uint32_t c=dir,n,steps=0,fresh;uint16_t i,r;uint8_t prev=0;
    MOV16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
L_56:
L_57:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
L_58:
L_59:
L_60:
L_61:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+28],R0
L_62:
; C ovl1_slots.c:25  *cl=0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
L_64:
; C ovl1_slots.c:26  while(legal(c)){
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,29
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
    BNE +3
    JMP L_66
; C ovl1_slots.c:27  if(++steps>last_cluster)return ERR_CHAIN;
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    PUSH16 RP0
    LDI16 RP0,c_6C6173745F636C7573746572
    LDI16 RP1,37
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_70
    BNE L_71
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_70
    BNE L_71
    JR L_72
L_70:
    LDI16 RP0,0
    JR L_73
L_71:
    LDI16 RP0,1
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
    POP16 RP3
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_53
L_68:
; C ovl1_slots.c:28  r=read_cluster(c);if(r)return r;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_74
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_53
L_74:
; C ovl1_slots.c:29  for(i=0;i<512;i+=32){
    LDI16 RP0,0x0000
    STXI16 [RP3+24],RP0
L_77:
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_79
; C ovl1_slots.c:30  if(!sector[i]){
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_81
; C ovl1_slots.c:31  if(*cl)return 0;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,33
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
    BEQ L_84
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_53
L_84:
; C ovl1_slots.c:33  if(i<480 && !prev && !sector[i+32]){*cl=c;*pos=i;return 0;}
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BHS L_90
; relaxed conditional jump
    LDXI R0,[RP3+28]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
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
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_89
L_88:
    LDI16 RP0,0
L_89:
    OR R0,R1
    BEQ L_86
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JMP L_53
L_92:
L_86:
; C ovl1_slots.c:34  if(i==480 && !prev){
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BNE L_95
; relaxed conditional jump
    LDXI R0,[RP3+28]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_96
L_95:
    LDI16 RP0,0
L_96:
    OR R0,R1
    BNE +3
    JMP L_93
; C ovl1_slots.c:35  r=fat_get(c,&n);if(r)return r;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_98
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_53
L_98:
; C ovl1_slots.c:36  if(n==EOC){*cl=c;*pos=i;return 0;}
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,37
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
    LDI16 RP0,0
    JR L_105
L_104:
    LDI16 RP0,1
L_105:
    POP16 RP3
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,41
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JMP L_53
L_106:
L_100:
; C ovl1_slots.c:37  r=read_cluster(n);if(r)return r;
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_107
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_53
L_107:
; C ovl1_slots.c:38  if(!sector[0]){*cl=c;*pos=i;return 0;}
    LDI16 RP0,c_736563746F72
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JMP L_53
L_111:
L_109:
L_97:
L_93:
; C ovl1_slots.c:40  return ERR_CHAIN;
    LDI16 RP0,0x7202
    JMP L_53
L_83:
L_81:
; C ovl1_slots.c:42  if(sector[i]==229){if(!prev && !*cl){*cl=c;*pos=i;}prev=0;}
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BEQ +3
    JMP L_112
    LDXI R0,[RP3+28]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,33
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
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_118
L_117:
    LDI16 RP0,0
L_118:
    OR R0,R1
    BEQ L_115
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,37
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    POP16 RP1
    STX16 [RP1],RP0
L_119:
L_115:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+28],R0
L_114:
    JR L_113
L_112:
; C ovl1_slots.c:43  else prev=sector[i+11]==15;
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    STXI [RP3+28],R0
L_113:
L_80:
L_78:
; C ovl1_slots.c:29  for(i=0;i<512;i+=32){
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+24],RP0
    JMP L_77
L_79:
L_76:
; C ovl1_slots.c:45  r=fat_get(c,&n);if(r)return r;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_53
L_120:
; C ovl1_slots.c:46  if(n==EOC){
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,37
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
    BLO L_124
    BNE L_125
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_124
    BNE L_125
    JR L_126
L_124:
    LDI16 RP0,0
    JR L_127
L_125:
    LDI16 RP0,0
    JR L_127
L_126:
    LDI16 RP0,1
L_127:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_122
; C ovl1_slots.c:47  if(*cl)return 0;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,41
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
    BEQ L_129
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_53
L_129:
; C ovl1_slots.c:48  r=allocate(&fresh);if(r)return r;
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_616C6C6F63617465
    ADJSP +2
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_131
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_53
L_131:
; C ovl1_slots.c:49  bytes_zero(sector,512);r=write_sector(data_start+fresh-2);if(r)return r;
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,0x0200
    PUSH16 RP0
    CALL c_62797465735F7A65726F
    ADJSP +4
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,41
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    LDI16 RP1,45
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    LDI16 RP2,2
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_77726974655F736563746F72
    ADJSP +4
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JMP L_53
L_133:
; C ovl1_slots.c:50  r=fat_set(c,EOC,fresh);if(r)return r;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,41
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,45
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0FFF
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,20
    ADD16 RP0,RP3
    LDI16 RP1,49
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6661745F736574
    ADJSP +12
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    JR L_53
L_135:
; C ovl1_slots.c:51  *cl=fresh;*pos=0;return 0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    LDI16 RP1,41
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_53
L_128:
L_122:
; C ovl1_slots.c:53  c=n;
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
L_67:
L_65:
; C ovl1_slots.c:26  while(legal(c)){
    JMP L_64
L_66:
L_63:
; C ovl1_slots.c:55  return ERR_CHAIN;
    LDI16 RP0,0x7202
    JR L_53
L_55:
    LDI16 RP0,0
L_53:
    LDI16 RP1,53
    ADD16 RP3,RP1
    RET

c_7075626C697368:
; C commander.h:48  uint16_t publish(uint32_t cl,uint16_t pos,const uint8_t *e);
    LDI16 RP1,18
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
L_138:
L_140:
; C ovl1_slots.c:59  r=read_cluster(cl);if(r)return r;
    MOV16 RP0,RP3
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_141
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_137
L_141:
; C ovl1_slots.c:60  if(sector[pos] && sector[pos]!=229)return ERR_EXISTS;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_145
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_146
L_145:
    LDI16 RP0,0
L_146:
    OR R0,R1
    BEQ L_143
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_137
L_143:
; C ovl1_slots.c:61  bytes_copy(e,sector+pos,32);return write_sector(data_start+cl-2);
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    LDI16 RP2,2
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_77726974655F736563746F72
    ADJSP +4
    JR L_137
L_139:
    LDI16 RP0,0
L_137:
    LDI16 RP1,18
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
