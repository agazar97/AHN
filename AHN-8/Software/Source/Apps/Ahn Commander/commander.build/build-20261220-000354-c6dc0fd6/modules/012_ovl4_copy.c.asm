; AHN-8 C relocatable module
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_7365745F636C7573746572
.extern c_62797465735F636F7079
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
.global c_636F70795F66696C65
.extern c_6B65795F706F6C6C
.extern c_70726F6772657373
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

c_636F70795F66696C65:
; C commander.h:52  uint16_t copy_file(uint32_t src,uint32_t dst,const uint8_t *old,uint8_t overwrite);
    LDI16 RP1,161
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
    STXI [RP3+10],R0
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
L_9:
; C ovl4_copy.c:3  uint32_t srcslot,dstslot,source,remaining,total,tail,oldtail=0,oldchain=0,head=0,last=0,fresh,n;
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,133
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
L_10:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,133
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
L_11:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,133
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,43
    ADD16 RP1,RP3
    CALL __os_copy4
L_12:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,133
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
L_13:
L_14:
L_15:
L_16:
L_17:
L_18:
L_19:
L_20:
; C ovl4_copy.c:4  uint16_t sp,dp,r,cleanup;uint8_t lfn,exists=0,e[32],dest[32];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+68],R0
L_21:
L_22:
L_23:
; C ovl4_copy.c:5  if(write_locked)return ERR_PROTECT;
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_24:
; C ovl4_copy.c:6  if(src==dst || (old[11]&16))return ERR_PROTECT;
    MOV16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_30
    BNE L_31
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_30
    BNE L_31
    JR L_32
L_30:
    LDI16 RP0,0
    JR L_33
L_31:
    LDI16 RP0,0
    JR L_33
L_32:
    LDI16 RP0,1
L_33:
    POP16 RP3
    OR R0,R1
    BNE L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_26:
; C ovl4_copy.c:7  r=find_entry(src,old,&srcslot,&sp,&lfn);if(r)return r;
    MOV16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,11
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,59
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,67
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_34:
; C ovl4_copy.c:8  r=read_cluster(srcslot);if(r)return r;
    LDI16 RP0,11
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_36
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_36:
; C ovl4_copy.c:9  bytes_copy(sector+sp,e,32);
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+59]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
; C ovl4_copy.c:10  if(!equal(e,old,12)||entry_cluster(e)!=entry_cluster(old)||get32(e+28)!=get32(old+28))return ERR_VERIFY;
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_42
; relaxed conditional jump
    LDI16 RP0,133
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,133
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,137
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,137
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_44
    BNE L_45
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_44
    BNE L_45
    JR L_46
L_44:
    LDI16 RP0,1
    JR L_47
L_45:
    LDI16 RP0,1
    JR L_47
L_46:
    LDI16 RP0,0
L_47:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_43
L_42:
    LDI16 RP0,1
L_43:
    OR R0,R1
    BEQ +3
    JMP L_40
    LDI16 RP0,141
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,141
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,145
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,145
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_48
    BNE L_49
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_48
    BNE L_49
    JR L_50
L_48:
    LDI16 RP0,1
    JR L_51
L_49:
    LDI16 RP0,1
    JR L_51
L_50:
    LDI16 RP0,0
L_51:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_41
L_40:
    LDI16 RP0,1
L_41:
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDI16 RP0,0x7208
    JMP L_1
L_38:
; C ovl4_copy.c:11  r=validate_file(e,&tail);if(r)return r;
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,31
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_52:
; C ovl4_copy.c:12  r=find_entry(dst,e,&dstslot,&dp,&lfn);
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,15
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,61
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,67
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+63],RP0
; C ovl4_copy.c:13  if(!r){
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_54
; C ovl4_copy.c:14  if(!overwrite)return ERR_EXISTS;
    LDXI R0,[RP3+10]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_1
L_57:
; C ovl4_copy.c:15  if(lfn)return ERR_PROTECT;
    LDXI R0,[RP3+67]
    LDI R1,0
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_59:
; C ovl4_copy.c:16  r=read_cluster(dstslot);if(r)return r;bytes_copy(sector+dp,dest,32);
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_61:
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+61]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,101
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
; C ovl4_copy.c:17  if(dest[11]&25)return ERR_PROTECT;
    LDI16 RP0,101
    ADD16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,25
    LDI R1,0
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_63:
; C ovl4_copy.c:18  r=validate_file(dest,&oldtail);if(r)return r;
    LDI16 RP0,101
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,35
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_65:
; C ovl4_copy.c:19  if(tail && tail==oldtail)return ERR_CHAIN;
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDI16 RP1,133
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
    BEQ L_69
; relaxed conditional jump
    LDI16 RP0,31
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,35
    ADD16 RP0,RP3
    LDI16 RP1,141
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_71
    BNE L_72
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_71
    BNE L_72
    JR L_73
L_71:
    LDI16 RP0,0
    JR L_74
L_72:
    LDI16 RP0,0
    JR L_74
L_73:
    LDI16 RP0,1
L_74:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_70
L_69:
    LDI16 RP0,0
L_70:
    OR R0,R1
    BEQ L_67
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_1
L_67:
; C ovl4_copy.c:20  oldchain=entry_cluster(dest);exists=1;
    LDI16 RP0,133
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,101
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,133
    ADD16 RP0,RP3
    LDI16 RP1,39
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+68],R0
L_56:
    JR L_55
L_54:
; C ovl4_copy.c:21  }else if(r!=ERR_MISSING)return r;
    LDXI16 RP0,[RP3+63]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BEQ L_75
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_75:
L_55:
; C ovl4_copy.c:22  total=get32(e+28);r=check_space((total+511)>>9);if(r)return r;
    LDI16 RP0,133
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,133
    ADD16 RP0,RP3
    LDI16 RP1,27
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,133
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
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_77:
; C ovl4_copy.c:23  r=invalidate_info();if(r)return r;
    CALL c_696E76616C69646174655F696E666F
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_79:
; C ovl4_copy.c:24  if(!exists){r=make_slot(dst,&dstslot,&dp);if(r)return r;}
    LDXI R0,[RP3+68]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,133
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
    LDI16 RP0,61
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6D616B655F736C6F74
    ADJSP +8
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_84:
L_83:
L_81:
; C ovl4_copy.c:25  source=entry_cluster(e);remaining=total;
    LDI16 RP0,133
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,133
    ADD16 RP0,RP3
    LDI16 RP1,19
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl4_copy.c:26  progress(0,total);
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,133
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
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_70726F6772657373
    ADJSP +8
L_87:
; C ovl4_copy.c:27  while(remaining){
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,133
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
    JMP L_89
; C ovl4_copy.c:28  if(key_poll()==118){r=ERR_CANCEL;break;}
    CALL c_6B65795F706F6C6C
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_91
; relaxed conditional jump
    LDI16 RP0,0x7207
    STXI16 [RP3+63],RP0
    JMP L_89
L_93:
L_91:
; C ovl4_copy.c:29  r=allocate(&fresh);if(r)break;
    LDI16 RP0,51
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_616C6C6F63617465
    ADJSP +2
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_94
; relaxed conditional jump
    JMP L_89
L_94:
; C ovl4_copy.c:30  if(!head)head=fresh;
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,137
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
    BEQ L_96
; relaxed conditional jump
    LDI16 RP0,51
    ADD16 RP0,RP3
    LDI16 RP1,141
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,43
    ADD16 RP1,RP3
    CALL __os_copy4
    JMP L_97
L_96:
; C ovl4_copy.c:31  else{r=fat_set(last,EOC,fresh);if(r){if(!write_locked)release_chain(fresh);break;}}
    LDI16 RP0,47
    ADD16 RP0,RP3
    LDI16 RP1,141
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,145
    ADD16 RP0,RP3
    LDI16 RP1,0xFFFF
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0FFF
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,51
    ADD16 RP0,RP3
    LDI16 RP1,149
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_6661745F736574
    ADJSP +12
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_99
; relaxed conditional jump
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    LDI16 RP0,51
    ADD16 RP0,RP3
    LDI16 RP1,141
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_72656C656173655F636861696E
    ADJSP +4
L_102:
    JMP L_89
L_101:
L_99:
L_98:
L_97:
; C ovl4_copy.c:32  last=fresh;
    LDI16 RP0,51
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,47
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl4_copy.c:33  r=read_sector(data_start+source-2,transfer);if(r)break;
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,141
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
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_104
; relaxed conditional jump
    JMP L_89
L_104:
; C ovl4_copy.c:35  r=fat_get(source,&n);if(r)break;
    LDI16 RP0,19
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,55
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F676574
    ADJSP +6
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_106
; relaxed conditional jump
    JMP L_89
L_106:
; C ovl4_copy.c:36  bytes_copy(transfer,sector,512);
    LDI16 RP0,c_7472616E73666572
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,0x0200
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
; C ovl4_copy.c:37  r=write_sector(data_start+fresh-2);if(r)break;
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,51
    ADD16 RP0,RP3
    LDI16 RP1,141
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
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_108
; relaxed conditional jump
    JMP L_89
L_108:
; C ovl4_copy.c:38  source=n;if(remaining>512)remaining-=512;else remaining=0;
    LDI16 RP0,55
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP1,19
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0200
    MOV16 RP2,RP0
    LDI16 RP0,141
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
    LDI16 RP0,1
    JR L_115
L_114:
    LDI16 RP0,0
L_115:
    POP16 RP3
    OR R0,R1
    BEQ L_110
; relaxed conditional jump
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,145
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
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
    JR L_111
L_110:
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,145
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,23
    ADD16 RP1,RP3
    CALL __os_copy4
L_111:
; C ovl4_copy.c:39  if(!((total-remaining)&8191) || !remaining)progress(total-remaining,total);
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,141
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
    BNE L_118
; relaxed conditional jump
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,145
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
    JR L_119
L_118:
    LDI16 RP0,1
L_119:
    OR R0,R1
    BEQ L_116
; relaxed conditional jump
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,149
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,23
    ADD16 RP0,RP3
    LDI16 RP1,153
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
    LDI16 RP0,27
    ADD16 RP0,RP3
    LDI16 RP1,157
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_70726F6772657373
    ADJSP +8
L_116:
L_90:
L_88:
; C ovl4_copy.c:27  while(remaining){
    JMP L_87
L_89:
L_86:
; C ovl4_copy.c:41  if(r){
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BNE +3
    JMP L_120
; C ovl4_copy.c:42  if(head && !write_locked){cleanup=release_chain(head);if(cleanup)return cleanup;}
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,133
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
    BEQ L_125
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
    JR L_126
L_125:
    LDI16 RP0,0
L_126:
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,137
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_72656C656173655F636861696E
    ADJSP +4
    STXI16 [RP3+65],RP0
    LDXI16 RP0,[RP3+65]
    OR R0,R1
    BEQ L_128
; relaxed conditional jump
    LDXI16 RP0,[RP3+65]
    JMP L_1
L_128:
L_127:
L_123:
; C ovl4_copy.c:43  return r;
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_122:
L_120:
; C ovl4_copy.c:45  set_cluster(e,head);e[11]=(e[11]&39)|32;
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,43
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_7365745F636C7573746572
    ADJSP +6
    LDI16 RP0,69
    ADD16 RP0,RP3
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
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
; C ovl4_copy.c:46  if(exists){
    LDXI R0,[RP3+68]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_130
; C ovl4_copy.c:47  r=read_cluster(dstslot);if(r)return r;
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+63],RP0
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JMP L_1
L_133:
; C ovl4_copy.c:48  if(!equal(sector+dp,dest,32))return ERR_VERIFY;
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+61]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,101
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
    BEQ L_135
; relaxed conditional jump
    LDI16 RP0,0x7208
    JMP L_1
L_135:
; C ovl4_copy.c:49  bytes_copy(e,sector+dp,32);r=write_sector(data_start+dstslot-2);
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+61]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,137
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
    STXI16 [RP3+63],RP0
L_132:
    JR L_131
L_130:
; C ovl4_copy.c:50  }else r=publish(dstslot,dp,e);
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,133
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+61]
    PUSH16 RP0
    LDI16 RP0,69
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_7075626C697368
    ADJSP +8
    STXI16 [RP3+63],RP0
L_131:
; C ovl4_copy.c:51  if(r)return r;
    LDXI16 RP0,[RP3+63]
    OR R0,R1
    BEQ L_137
; relaxed conditional jump
    LDXI16 RP0,[RP3+63]
    JR L_1
L_137:
; C ovl4_copy.c:52  if(oldchain)return release_chain(oldchain);
    LDI16 RP0,39
    ADD16 RP0,RP3
    LDI16 RP1,133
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
    BEQ L_139
; relaxed conditional jump
    LDI16 RP0,39
    ADD16 RP0,RP3
    LDI16 RP1,137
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
L_139:
; C ovl4_copy.c:53  return 0;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,161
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
