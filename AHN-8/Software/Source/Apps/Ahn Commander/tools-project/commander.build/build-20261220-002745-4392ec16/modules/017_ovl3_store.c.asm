; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F72656164
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_7365745F636C7573746572
.extern c_62797465735F636F7079
.extern c_62797465735F7A65726F
.extern c_657175616C
.extern c_726561645F736563746F72
.extern c_77726974655F736563746F72
.extern c_726561645F636C7573746572
.extern c_6661745F676574
.extern c_6661745F736574
.extern c_616C6C6F63617465
.extern c_636865636B5F7370616365
.extern c_72656C656173655F636861696E
.extern c_696E76616C69646174655F696E666F
.extern c_76616C69646174655F66696C65
.extern c_66696E645F656E747279
.extern c_6D616B655F736C6F74
.extern c_7075626C697368
.extern c_6B65795F706F6C6C
.extern c_70726F6772657373
.global c_73746F72655F66696C65
.extern c_736563746F72
.extern c_7472616E73666572
.extern c_77726974655F6C6F636B6564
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

c_73746F72655F66696C65:
; C commander.h:75  uint16_t store_file(uint32_t dst,uint8_t *e,uint32_t source,uint32_t tail,uint8_t overwrite);
    LDI16 RP1,124
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+16]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+14]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+12]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+10]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+8],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+10],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+12],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+14],R0
L_2:
L_4:
L_5:
L_6:
; C ovl3_store.c:4  uint32_t dstslot,remaining,total,oldtail=0,oldchain=0,head=0,last=0,fresh,n;
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,96
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,27
    ADD16 RP1,RP3
    CALL __os_copy4
L_7:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,96
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,31
    ADD16 RP1,RP3
    CALL __os_copy4
L_8:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,96
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,35
    ADD16 RP1,RP3
    CALL __os_copy4
L_9:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,96
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,39
    ADD16 RP1,RP3
    CALL __os_copy4
L_10:
L_11:
L_12:
L_13:
L_14:
L_15:
; C ovl3_store.c:5  uint16_t dp,r,cleanup,off=0,len;uint8_t lfn,exists=0,dest[32],banked=source==0;
    LDI16 RP0,0x0000
    STXI16 [RP3+57],RP0
L_16:
L_17:
L_18:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+62],R0
L_19:
L_20:
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,100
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
    BLO L_21
    BNE L_22
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_21
    BNE L_22
    JR L_23
L_21:
    LDI16 RP0,0
    JR L_24
L_22:
    LDI16 RP0,0
    JR L_24
L_23:
    LDI16 RP0,1
L_24:
    POP16 RP3
    LDI R1,0
    STXI [RP3+95],R0
L_25:
; C ovl3_store.c:6  if(write_locked)return ERR_PROTECT;
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_26:
; C ovl3_store.c:7  if(banked && get32(e+28)>4096)return ERR_LIMIT;
    LDXI R0,[RP3+95]
    LDI R1,0
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,96
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,96
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x1000
    MOV16 RP2,RP0
    LDI16 RP0,100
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
    BLO L_32
    BNE L_33
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_32
    BNE L_33
    JR L_34
L_32:
    LDI16 RP0,0
    JR L_35
L_33:
    LDI16 RP0,1
    JR L_35
L_34:
    LDI16 RP0,0
L_35:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDI16 RP0,0x7209
    JMP L_1
L_28:
; C ovl3_store.c:8  r=find_entry(dst,e,&dstslot,&dp,&lfn);
    MOV16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,15
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,51
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,61
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+53],RP0
; C ovl3_store.c:9  if(!r){
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_36
; C ovl3_store.c:10  if(!overwrite)return ERR_EXISTS;
    LDXI R0,[RP3+14]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_1
L_39:
; C ovl3_store.c:11  if(lfn)return ERR_PROTECT;
    LDXI R0,[RP3+61]
    LDI R1,0
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_41:
; C ovl3_store.c:12  r=read_cluster(dstslot);if(r)return r;bytes_copy(sector+dp,dest,32);
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_43:
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+51]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,63
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
; C ovl3_store.c:13  if(dest[11]&25)return ERR_PROTECT;
    LDI16 RP0,63
    ADD16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,25
    LDI R1,0
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_45:
; C ovl3_store.c:14  r=validate_file(dest,&oldtail);if(r)return r;
    LDI16 RP0,63
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,27
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_47:
; C ovl3_store.c:15  if(tail && tail==oldtail)return ERR_CHAIN;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,96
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
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,104
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_53
    BNE L_54
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_53
    BNE L_54
    JR L_55
L_53:
    LDI16 RP0,0
    JR L_56
L_54:
    LDI16 RP0,0
    JR L_56
L_55:
    LDI16 RP0,1
L_56:
    POP16 RP3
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
    LDI16 RP0,0x7202
    JMP L_1
L_49:
; C ovl3_store.c:16  oldchain=entry_cluster(dest);exists=1;
    LDI16 RP0,96
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,63
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,96
    ADD16 RP0,RP3
    LDI16 RP1,31
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+62],R0
L_38:
    JR L_37
L_36:
; C ovl3_store.c:17  }else if(r!=ERR_MISSING)return r;
    LDXI16 RP0,[RP3+53]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BEQ L_57
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_57:
L_37:
; C ovl3_store.c:18  total=get32(e+28);r=check_space((total+511)>>9);if(r)return r;
    LDI16 RP0,96
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,96
    ADD16 RP0,RP3
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,96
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
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_636865636B5F7370616365
    ADJSP +4
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_59:
; C ovl3_store.c:19  r=invalidate_info();if(r)return r;
    CALL c_696E76616C69646174655F696E666F
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_61:
; C ovl3_store.c:20  if(!exists){r=make_slot(dst,&dstslot,&dp);if(r)return r;}
    LDXI R0,[RP3+62]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,15
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,51
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6D616B655F736C6F74
    ADJSP +8
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_66:
L_65:
L_63:
; C ovl3_store.c:21  remaining=total;
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,19
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl3_store.c:22  progress(0,total);
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,96
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_70726F6772657373
    ADJSP +8
L_69:
; C ovl3_store.c:23  while(remaining){
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,96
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
    JMP L_71
; C ovl3_store.c:24  if(key_poll()==118){r=ERR_CANCEL;break;}
    CALL c_6B65795F706F6C6C
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_73
; relaxed conditional jump
    LDI16 RP0,0x7207
    STXI16 [RP3+53],RP0
    JMP L_71
L_75:
L_73:
; C ovl3_store.c:25  r=allocate(&fresh);if(r)break;
    LDI16 RP0,43
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_616C6C6F63617465
    ADJSP +2
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_76
; relaxed conditional jump
    JMP L_71
L_76:
; C ovl3_store.c:26  if(!head)head=fresh;
    LDI16 RP0,35
    ADD16 RP0,RP3
    LDI16 RP1,100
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
    BEQ L_78
; relaxed conditional jump
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,104
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,35
    ADD16 RP1,RP3
    CALL __os_copy4
    JMP L_79
L_78:
; C ovl3_store.c:27  else{r=fat_set(last,EOC,fresh);if(r){if(!write_locked)release_chain(fresh);break;}}
    LDI16 RP0,39
    ADD16 RP0,RP3
    LDI16 RP1,104
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,108
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0FFF
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,112
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6661745F736574
    ADJSP +12
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,104
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_72656C656173655F636861696E
    ADJSP +4
L_84:
    JMP L_71
L_83:
L_81:
L_80:
L_79:
; C ovl3_store.c:28  last=fresh;
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,39
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl3_store.c:29  if(banked){
    LDXI R0,[RP3+95]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_86
; C ovl3_store.c:30  len=remaining>512?512:(uint16_t)remaining;bytes_zero(transfer,512);
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0200
    MOV16 RP2,RP0
    LDI16 RP0,104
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
    BLO L_91
    BNE L_92
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_91
    BNE L_92
    JR L_93
L_91:
    LDI16 RP0,0
    JR L_94
L_92:
    LDI16 RP0,1
    JR L_94
L_93:
    LDI16 RP0,0
L_94:
    POP16 RP3
    OR R0,R1
    BEQ L_89
; relaxed conditional jump
    LDI16 RP0,0x0200
    JR L_90
L_89:
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,108
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
L_90:
    STXI16 [RP3+59],RP0
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDI16 RP0,0x0200
    PUSH16 RP0
    CALL c_62797465735F7A65726F
    ADJSP +4
; C ovl3_store.c:31  r=ahn8_bank_read(25,off,transfer,len);if(r)break;off+=len;n=0;
    LDI16 RP0,0x0019
    PUSH16 RP0
    LDXI16 RP0,[RP3+57]
    PUSH16 RP0
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDXI16 RP0,[RP3+59]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_95
; relaxed conditional jump
    JMP L_71
L_95:
    LDXI16 RP0,[RP3+57]
    LDXI16 RP1,[RP3+59]
    ADD16 RP0,RP1
    STXI16 [RP3+57],RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,100
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,47
    ADD16 RP1,RP3
    CALL __os_copy4
L_88:
    JMP L_87
L_86:
; C ovl3_store.c:33  r=read_sector(data_start+source-2,transfer);if(r)break;
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,104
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
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    CALL c_726561645F736563746F72
    ADJSP +6
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_98
; relaxed conditional jump
    JMP L_71
L_98:
; C ovl3_store.c:34  r=fat_get(source,&n);if(r)break;
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,47
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    JMP L_71
L_100:
L_97:
L_87:
; C ovl3_store.c:36  bytes_copy(transfer,sector,512);
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,0x0200
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
; C ovl3_store.c:37  r=write_sector(data_start+fresh-2);if(r)break;
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,104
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
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    JMP L_71
L_102:
; C ovl3_store.c:38  source=n;if(remaining>512)remaining-=512;else remaining=0;
    LDI16 RP0,47
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0200
    MOV16 RP2,RP0
    LDI16 RP0,104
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
    BLO L_106
    BNE L_107
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_106
    BNE L_107
    JR L_108
L_106:
    LDI16 RP0,0
    JR L_109
L_107:
    LDI16 RP0,1
    JR L_109
L_108:
    LDI16 RP0,0
L_109:
    POP16 RP3
    OR R0,R1
    BEQ L_104
; relaxed conditional jump
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,108
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,512
    LDXI16 RP1,[RP0+0]
    SUB16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    SBC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDI16 RP1,19
    ADD16 RP1,RP3
    CALL __os_copy4
    JR L_105
L_104:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,108
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,19
    ADD16 RP1,RP3
    CALL __os_copy4
L_105:
; C ovl3_store.c:39  if(!((total-remaining)&8191) || !remaining)progress(total-remaining,total);
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,104
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    LDXI R4,[RP0+1]
    ANDI R4,31
    STXI [RP0+1],R4
    LDI R4,0
    STXI [RP0+2],R4
    LDI R4,0
    STXI [RP0+3],R4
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
    BNE L_112
; relaxed conditional jump
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,108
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
    JR L_113
L_112:
    LDI16 RP0,1
L_113:
    OR R0,R1
    BEQ L_110
; relaxed conditional jump
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,112
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,116
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,120
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_70726F6772657373
    ADJSP +8
L_110:
L_72:
L_70:
; C ovl3_store.c:23  while(remaining){
    JMP L_69
L_71:
L_68:
; C ovl3_store.c:41  if(r){
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BNE +3
    JMP L_114
; C ovl3_store.c:42  if(head && !write_locked){cleanup=release_chain(head);if(cleanup)return cleanup;}
    LDI16 RP0,35
    ADD16 RP0,RP3
    LDI16 RP1,96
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
    BEQ L_119
; relaxed conditional jump
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_120
L_119:
    LDI16 RP0,0
L_120:
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDI16 RP0,35
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_72656C656173655F636861696E
    ADJSP +4
    STXI16 [RP3+55],RP0
    LDXI16 RP0,[RP3+55]
    OR R0,R1
    BEQ L_122
; relaxed conditional jump
    LDXI16 RP0,[RP3+55]
    JMP L_1
L_122:
L_121:
L_117:
; C ovl3_store.c:43  return r;
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_116:
L_114:
; C ovl3_store.c:45  set_cluster(e,head);e[11]=(e[11]&39)|32;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,35
    ADD16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_7365745F636C7573746572
    ADJSP +6
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,39
    LDI R1,0
    ORI R0,32
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl3_store.c:46  if(exists){
    LDXI R0,[RP3+62]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_124
; C ovl3_store.c:47  r=read_cluster(dstslot);if(r)return r;
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+53],RP0
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JMP L_1
L_127:
; C ovl3_store.c:48  if(!equal(sector+dp,dest,32))return ERR_VERIFY;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+51]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,63
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_129
; relaxed conditional jump
    LDI16 RP0,0x7208
    JMP L_1
L_129:
; C ovl3_store.c:49  bytes_copy(e,sector+dp,32);r=write_sector(data_start+dstslot-2);
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+51]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,100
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
    STXI16 [RP3+53],RP0
L_126:
    JR L_125
L_124:
; C ovl3_store.c:50  }else r=publish(dstslot,dp,e);
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,96
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+51]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_7075626C697368
    ADJSP +8
    STXI16 [RP3+53],RP0
L_125:
; C ovl3_store.c:51  if(r)return r;
    LDXI16 RP0,[RP3+53]
    OR R0,R1
    BEQ L_131
; relaxed conditional jump
    LDXI16 RP0,[RP3+53]
    JR L_1
L_131:
; C ovl3_store.c:52  if(oldchain)return release_chain(oldchain);
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDI16 RP1,96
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
    BEQ L_133
; relaxed conditional jump
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDI16 RP1,100
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_72656C656173655F636861696E
    ADJSP +4
    JR L_1
L_133:
; C ovl3_store.c:53  return 0;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,124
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
