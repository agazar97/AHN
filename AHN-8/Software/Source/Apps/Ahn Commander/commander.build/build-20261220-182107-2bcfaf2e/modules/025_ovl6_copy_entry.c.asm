; AHN-8 C relocatable module
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_62797465735F636F7079
.extern c_657175616C
.extern c_726561645F636C7573746572
.extern c_76616C69646174655F66696C65
.extern c_66696E645F656E747279
.global c_636F70795F66696C65
.extern c_73746F72655F66696C65
.extern c_736563746F72
.extern c_77726974655F6C6F636B6564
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
    LDI16 RP1,72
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
; C ovl6_copy_entry.c:5  if(write_locked)return ERR_PROTECT;
    LD R0,[c_77726974655F6C6F636B6564]
    LDI R1,0
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_10:
; C ovl6_copy_entry.c:6  if(src==dst || (old[11]&16))return ERR_PROTECT;
    MOV16 RP0,RP3
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,60
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_16
    BNE L_17
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_16
    BNE L_17
    JR L_18
L_16:
    LDI16 RP0,0
    JR L_19
L_17:
    LDI16 RP0,0
    JR L_19
L_18:
    LDI16 RP0,1
L_19:
    POP16 RP3
    OR R0,R1
    BNE L_14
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
    JR L_15
L_14:
    LDI16 RP0,1
L_15:
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,0x7206
    JMP L_1
L_12:
; C ovl6_copy_entry.c:7  r=find_entry(src,old,&srcslot,&sp,&lfn);if(r)return r;
    MOV16 RP0,RP3
    LDI16 RP1,56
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
    LDI16 RP0,19
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,23
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+21],RP0
    LDXI16 RP0,[RP3+21]
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+21]
    JMP L_1
L_20:
; C ovl6_copy_entry.c:8  r=read_cluster(srcslot);if(r)return r;
    LDI16 RP0,11
    ADD16 RP0,RP3
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+21],RP0
    LDXI16 RP0,[RP3+21]
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDXI16 RP0,[RP3+21]
    JMP L_1
L_22:
; C ovl6_copy_entry.c:9  bytes_copy(sector+sp,e,32);
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+19]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
; C ovl6_copy_entry.c:10  if(!equal(e,old,12)||entry_cluster(e)!=entry_cluster(old)||get32(e+28)!=get32(old+28))return ERR_VERIFY;
    LDI16 RP0,24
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
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,56
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,60
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,60
    ADD16 RP0,RP3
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
    LDI16 RP0,1
    JR L_33
L_31:
    LDI16 RP0,1
    JR L_33
L_32:
    LDI16 RP0,0
L_33:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BEQ +3
    JMP L_26
    LDI16 RP0,64
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,64
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,68
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,68
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_34
    BNE L_35
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_34
    BNE L_35
    JR L_36
L_34:
    LDI16 RP0,1
    JR L_37
L_35:
    LDI16 RP0,1
    JR L_37
L_36:
    LDI16 RP0,0
L_37:
    POP16 RP3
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
    LDI16 RP0,0x7208
    JMP L_1
L_24:
; C ovl6_copy_entry.c:11  r=validate_file(e,&tail);if(r)return r;
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,15
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+21],RP0
    LDXI16 RP0,[RP3+21]
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDXI16 RP0,[RP3+21]
    JR L_1
L_38:
; C ovl6_copy_entry.c:12  return store_file(dst,e,entry_cluster(e),tail,overwrite);
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,56
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,60
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,60
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,15
    ADD16 RP0,RP3
    LDI16 RP1,64
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_73746F72655F66696C65
    ADJSP +16
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,72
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
