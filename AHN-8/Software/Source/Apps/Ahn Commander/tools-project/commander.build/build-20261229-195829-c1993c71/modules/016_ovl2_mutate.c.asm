; AHN-8 C relocatable module
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_62797465735F636F7079
.extern c_657175616C
.extern c_6C6567616C
.extern c_77726974655F736563746F72
.extern c_726561645F636C7573746572
.extern c_6661745F676574
.extern c_72656C656173655F636861696E
.extern c_696E76616C69646174655F696E666F
.global c_76616C69646174655F66696C65
.extern c_66696E645F656E747279
.global c_72656E616D655F656E747279
.global c_64656C6574655F656E747279
.extern c_736563746F72
.extern c_77726974655F6C6F636B6564
.extern c_646174615F7374617274
.extern c_7061746873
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

c_76616C69646174655F66696C65:
; C commander.h:45  uint16_t validate_file(const uint8_t *e,uint32_t *tail);
    LDI16 RP1,38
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
; C ovl2_mutate.c:3  uint32_t c=entry_cluster(e),size=get32(e+28),need,n;uint16_t r;
    LDI16 RP0,22
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,22
    ADD16 RP0,RP3
    LDI16 RP1,4
    ADD16 RP1,RP3
    CALL __os_copy4
L_4:
    LDI16 RP0,22
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,22
    ADD16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
L_5:
L_6:
L_7:
L_8:
; C ovl2_mutate.c:4  *tail=0;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
; C ovl2_mutate.c:5  if(!size)return c?ERR_CHAIN:0;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,22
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
    BEQ L_9
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,26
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
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,0x7202
    JR L_12
L_11:
    LDI16 RP0,0x0000
L_12:
    JMP L_1
L_9:
; C ovl2_mutate.c:6  if(size>33554432UL)return ERR_LIMIT;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,22
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,26
    ADD16 RP0,RP3
    LDI16 RP1,0x0000
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0200
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_15
    BNE L_16
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_15
    BNE L_16
    JR L_17
L_15:
    LDI16 RP0,0
    JR L_18
L_16:
    LDI16 RP0,1
    JR L_18
L_17:
    LDI16 RP0,0
L_18:
    POP16 RP3
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDI16 RP0,0x7209
    JMP L_1
L_13:
; C ovl2_mutate.c:7  need=(size+511)>>9;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,22
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,511
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDI R5,0
    LDXI R4,[RP0+1]
    STXI [RP0+0],R4
    LDXI R4,[RP0+2]
    STXI [RP0+1],R4
    LDXI R4,[RP0+3]
    STXI [RP0+2],R4
    STXI [RP0+3],R5
    LDXI R4,[RP0+3]
    SHR R4
    STXI [RP0+3],R4
    LDXI R4,[RP0+2]
    RCR R4
    STXI [RP0+2],R4
    LDXI R4,[RP0+1]
    RCR R4
    STXI [RP0+1],R4
    LDXI R4,[RP0+0]
    RCR R4
    STXI [RP0+0],R4
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
L_20:
; C ovl2_mutate.c:8  while(need){
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,22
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
    JMP L_22
; C ovl2_mutate.c:9  if(c<3 || !legal(c))return ERR_CHAIN;
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,26
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    MOV16 RP2,RP0
    LDI16 RP0,30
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
    BLO L_28
    BNE L_29
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_28
    BNE L_29
    JR L_30
L_28:
    LDI16 RP0,1
    JR L_31
L_29:
    LDI16 RP0,0
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    POP16 RP3
    OR R0,R1
    BNE L_26
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,34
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
    JR L_27
L_26:
    LDI16 RP0,1
L_27:
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_1
L_24:
; C ovl2_mutate.c:10  r=fat_get(c,&n);if(r)return r;--need;
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,26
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
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+20]
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    JMP L_1
L_32:
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,26
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
; C ovl2_mutate.c:11  if(!need){if(n!=EOC)return ERR_CHAIN;*tail=c;return 0;}
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,26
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
    BNE +3
    JMP L_34
    LDI16 RP0,16
    ADD16 RP0,RP3
    LDI16 RP1,30
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,34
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
    BLO L_39
    BNE L_40
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_39
    BNE L_40
    JR L_41
L_39:
    LDI16 RP0,1
    JR L_42
L_40:
    LDI16 RP0,1
    JR L_42
L_41:
    LDI16 RP0,0
L_42:
    POP16 RP3
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,0x7202
    JR L_1
L_37:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,30
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,0x0000
    JR L_1
L_36:
L_34:
; C ovl2_mutate.c:12  c=n;
    LDI16 RP0,16
    ADD16 RP0,RP3
    LDI16 RP1,26
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP1,RP3
    CALL __os_copy4
L_23:
L_21:
; C ovl2_mutate.c:8  while(need){
    JMP L_20
L_22:
L_19:
; C ovl2_mutate.c:14  return ERR_CHAIN;
    LDI16 RP0,0x7202
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,38
    ADD16 RP3,RP1
    RET

c_72656E616D655F656E747279:
; C commander.h:50  uint16_t rename_entry(uint32_t dir,const uint8_t *old,const uint8_t *name);
    LDI16 RP1,31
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
L_44:
L_46:
L_47:
L_48:
L_49:
L_50:
L_51:
; C ovl2_mutate.c:21  if(write_locked || (old[11]&1))return ERR_PROTECT;
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    BNE L_54
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_55
L_54:
    LDI16 RP0,1
L_55:
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_43
L_52:
; C ovl2_mutate.c:22  if(equal(old,name,11))return 0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    BEQ L_56
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_43
L_56:
; C ovl2_mutate.c:23  r=find_entry(dir,name,&slot,&sp,&lfn);if(r!=ERR_MISSING)return r?r:ERR_EXISTS;
    MOV16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,18
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+20]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BEQ L_58
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    JR L_61
L_60:
    LDI16 RP0,0x7204
L_61:
    JMP L_43
L_58:
; C ovl2_mutate.c:24  r=find_entry(dir,old,&c,&pos,&lfn);if(r)return r;if(lfn)return ERR_PROTECT;
    MOV16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+20]
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    JMP L_43
L_62:
    LDXI R0,[RP3+22]
    LDI R1,0
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_43
L_64:
; C ovl2_mutate.c:25  r=read_cluster(c);if(r)return r;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+20],RP0
    LDXI16 RP0,[RP3+20]
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    JMP L_43
L_66:
; C ovl2_mutate.c:26  if(!same(sector+pos,old))return ERR_VERIFY;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_same_104
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x7208
    JMP L_43
L_68:
; C ovl2_mutate.c:27  bytes_copy(name,sector+pos,11);sector[pos+12]=0;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000B
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl2_mutate.c:28  return write_sector(data_start+c-2);
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,27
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
    JR L_43
L_45:
    LDI16 RP0,0
L_43:
    LDI16 RP1,31
    ADD16 RP3,RP1
    RET

c_64656C6574655F656E747279:
; C commander.h:51  uint16_t delete_entry(uint32_t dir,const uint8_t *old);
    LDI16 RP1,49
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
L_71:
L_73:
L_74:
L_75:
L_76:
L_77:
L_78:
L_79:
L_80:
; C ovl2_mutate.c:32  if(write_locked || (old[11]&1))return ERR_PROTECT;
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    BNE L_83
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_84
L_83:
    LDI16 RP0,1
L_84:
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_70
L_81:
; C ovl2_mutate.c:33  r=find_entry(dir,old,&c,&pos,&lfn);if(r)return r;if(lfn)return ERR_PROTECT;
    MOV16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JMP L_70
L_85:
    LDXI R0,[RP3+28]
    LDI R1,0
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_70
L_87:
; C ovl2_mutate.c:34  child=entry_cluster(old);
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,29
    ADD16 RP0,RP3
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl2_mutate.c:35  if(old[11]&16){
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_89
; C ovl2_mutate.c:36  if(child<3 || child==dir || !legal(child))return ERR_CHAIN;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    MOV16 RP2,RP0
    LDI16 RP0,33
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
    BLO L_98
    BNE L_99
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_98
    BNE L_99
    JR L_100
L_98:
    LDI16 RP0,1
    JR L_101
L_99:
    LDI16 RP0,0
    JR L_101
L_100:
    LDI16 RP0,0
L_101:
    POP16 RP3
    OR R0,R1
    BNE L_96
; relaxed conditional jump
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,37
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,41
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_97
L_96:
    LDI16 RP0,1
L_97:
    OR R0,R1
    BNE L_94
; relaxed conditional jump
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,45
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
    JR L_95
L_94:
    LDI16 RP0,1
L_95:
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_70
L_92:
; C ovl2_mutate.c:37  for(i=0;i<32;++i)if(paths[i]==child)return ERR_PROTECT;
    LDI16 RP0,0x0000
    STXI16 [RP3+26],RP0
L_107:
    LDXI16 RP0,[RP3+26]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BHS L_109
; relaxed conditional jump
    LDI16 RP0,c_7061746873
    LDXI16 RP1,[RP3+26]
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_112
    BNE L_113
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_112
    BNE L_113
    JR L_114
L_112:
    LDI16 RP0,0
    JR L_115
L_113:
    LDI16 RP0,0
    JR L_115
L_114:
    LDI16 RP0,1
L_115:
    POP16 RP3
    OR R0,R1
    BEQ L_110
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_70
L_110:
L_108:
    LDXI16 RP0,[RP3+26]
    INC16 RP0
    STXI16 [RP3+26],RP0
    JMP L_107
L_109:
L_106:
; C ovl2_mutate.c:38  r=fat_get(child,&n);if(r)return r;if(n!=EOC)return ERR_NOTEMPTY;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,18
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_116
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JMP L_70
L_116:
    LDI16 RP0,18
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,33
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
    BLO L_120
    BNE L_121
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_120
    BNE L_121
    JR L_122
L_120:
    LDI16 RP0,1
    JR L_123
L_121:
    LDI16 RP0,1
    JR L_123
L_122:
    LDI16 RP0,0
L_123:
    POP16 RP3
    OR R0,R1
    BEQ L_118
; relaxed conditional jump
    LDI16 RP0,0x720A
    JMP L_70
L_118:
; C ovl2_mutate.c:39  r=read_cluster(child);if(r)return r;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JMP L_70
L_124:
; C ovl2_mutate.c:40  if(sector[0]!=46 || sector[32]!=46 || sector[33]!=46 || sector[11]!=16 || sector[43]!=16 || entry_cluster(sector)!=child
    LDI16 RP0,c_736563746F72
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_136
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    LDX R0,[RP0]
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
    JR L_137
L_136:
    LDI16 RP0,1
L_137:
    OR R0,R1
    BNE L_134
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0021
    ADD16 RP0,RP1
    LDX R0,[RP0]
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
    JR L_135
L_134:
    LDI16 RP0,1
L_135:
    OR R0,R1
    BNE L_132
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_133
L_132:
    LDI16 RP0,1
L_133:
    OR R0,R1
    BNE L_130
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x002B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_131
L_130:
    LDI16 RP0,1
L_131:
    OR R0,R1
    BNE L_128
; relaxed conditional jump
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_138
    BNE L_139
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_138
    BNE L_139
    JR L_140
L_138:
    LDI16 RP0,1
    JR L_141
L_139:
    LDI16 RP0,1
    JR L_141
L_140:
    LDI16 RP0,0
L_141:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_129
L_128:
    LDI16 RP0,1
L_129:
    OR R0,R1
    BEQ L_126
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_70
L_126:
; C ovl2_mutate.c:41  n=entry_cluster(sector+32);if(n!=dir && !(dir==2 && !n))return ERR_CHAIN;
    LDI16 RP0,29
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,29
    ADD16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,18
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_146
    BNE L_147
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_146
    BNE L_147
    JR L_148
L_146:
    LDI16 RP0,1
    JR L_149
L_147:
    LDI16 RP0,1
    JR L_149
L_148:
    LDI16 RP0,0
L_149:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_144
    MOV16 RP0,RP3
    LDI16 RP1,37
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,41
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
    BLO L_152
    BNE L_153
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_152
    BNE L_153
    JR L_154
L_152:
    LDI16 RP0,0
    JR L_155
L_153:
    LDI16 RP0,0
    JR L_155
L_154:
    LDI16 RP0,1
L_155:
    POP16 RP3
    OR R0,R1
    BEQ L_150
; relaxed conditional jump
    LDI16 RP0,18
    ADD16 RP0,RP3
    LDI16 RP1,45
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
    JR L_151
L_150:
    LDI16 RP0,0
L_151:
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_145
L_144:
    LDI16 RP0,0
L_145:
    OR R0,R1
    BEQ L_142
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_70
L_142:
; C ovl2_mutate.c:42  for(i=64;i<512;i+=32){if(!sector[i])break;if(sector[i]!=229)return ERR_NOTEMPTY;}
    LDI16 RP0,0x0040
    STXI16 [RP3+26],RP0
L_157:
    LDXI16 RP0,[RP3+26]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_159
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_161
; relaxed conditional jump
    JR L_159
L_161:
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BEQ L_163
; relaxed conditional jump
    LDI16 RP0,0x720A
    JMP L_70
L_163:
L_160:
L_158:
    LDXI16 RP0,[RP3+26]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+26],RP0
    JR L_157
L_159:
L_156:
L_91:
    JR L_90
L_89:
; C ovl2_mutate.c:43  }else{r=validate_file(old,&tail);if(r)return r;}
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_166
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JMP L_70
L_166:
L_165:
L_90:
; C ovl2_mutate.c:44  r=invalidate_info();if(r)return r;
    CALL c_696E76616C69646174655F696E666F
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_168
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JMP L_70
L_168:
; C ovl2_mutate.c:45  r=read_cluster(c);if(r)return r;if(!same(sector+pos,old))return ERR_VERIFY;
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_170
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JMP L_70
L_170:
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_same_104
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_172
; relaxed conditional jump
    LDI16 RP0,0x7208
    JMP L_70
L_172:
; C ovl2_mutate.c:46  sector[pos]=229;r=write_sector(data_start+c-2);if(r)return r;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E5
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,33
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
    STXI16 [RP3+24],RP0
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BEQ L_174
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    JR L_70
L_174:
; C ovl2_mutate.c:47  return release_chain(child);
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_72656C656173655F636861696E
    ADJSP +4
    JR L_70
L_72:
    LDI16 RP0,0
L_70:
    LDI16 RP1,49
    ADD16 RP3,RP1
    RET

fn_same_104:
; C ovl2_mutate.c:16  static uint8_t same(const uint8_t *a,const uint8_t *b){
    LDI16 RP1,24
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_177:
; C ovl2_mutate.c:17  return equal(a,b,12) && entry_cluster(a)==entry_cluster(b) && get32(a+28)==get32(b+28);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    BEQ L_181
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,12
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_183
    BNE L_184
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_183
    BNE L_184
    JR L_185
L_183:
    LDI16 RP0,0
    JR L_186
L_184:
    LDI16 RP0,0
    JR L_186
L_185:
    LDI16 RP0,1
L_186:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_182
L_181:
    LDI16 RP0,0
L_182:
    OR R0,R1
    BNE +3
    JMP L_179
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,20
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_187
    BNE L_188
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_187
    BNE L_188
    JR L_189
L_187:
    LDI16 RP0,0
    JR L_190
L_188:
    LDI16 RP0,0
    JR L_190
L_189:
    LDI16 RP0,1
L_190:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_180
L_179:
    LDI16 RP0,0
L_180:
    LDI R1,0
    JR L_176
L_178:
    LDI16 RP0,0
L_176:
    LDI16 RP1,24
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
