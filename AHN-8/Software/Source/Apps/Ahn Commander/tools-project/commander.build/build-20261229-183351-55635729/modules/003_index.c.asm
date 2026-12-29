; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F72656164
.extern c_61686E385F62616E6B5F7772697465
.extern c_62797465735F636F7079
.extern c_6C6567616C
.extern c_726561645F736563746F72
.extern c_6661745F676574
.global c_696E6465785F66696C65
.global c_696E64657865645F72656164
.extern c_7472616E73666572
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

c_696E6465785F66696C65:
; C commander.h:76  uint16_t index_file(uint32_t cl,uint16_t need);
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
L_2:
L_4:
L_5:
L_6:
; C index.c:4  for(i=0;i<need;++i){
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_8:
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLO +3
    JMP L_10
; C index.c:5  if(cl<3||!legal(cl))return ERR_CHAIN;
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
    BLO L_16
    BNE L_17
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_16
    BNE L_17
    JR L_18
L_16:
    LDI16 RP0,1
    JR L_19
L_17:
    LDI16 RP0,0
    JR L_19
L_18:
    LDI16 RP0,0
L_19:
    POP16 RP3
    OR R0,R1
    BNE L_14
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
    JR L_15
L_14:
    LDI16 RP0,1
L_15:
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,0x7202
    JMP L_1
L_12:
; C index.c:6  r=ahn8_bank_write(24,i<<2,(uint8_t *)&cl,4);if(r)return r;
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
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_1
L_20:
; C index.c:7  r=fat_get(cl,&next);if(r)return r;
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
    BEQ L_22
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_1
L_22:
; C index.c:8  if(i==need-1 && next!=EOC)return ERR_CHAIN;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_26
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
    LDI16 RP0,1
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_27
L_26:
    LDI16 RP0,0
L_27:
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LDI16 RP0,0x7202
    JR L_1
L_24:
; C index.c:9  cl=next;
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP3
    CALL __os_copy4
L_11:
L_9:
; C index.c:4  for(i=0;i<need;++i){
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
    JMP L_8
L_10:
L_7:
; C index.c:11  return 0;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,26
    ADD16 RP3,RP1
    RET

c_696E64657865645F72656164:
; C commander.h:77  uint16_t indexed_read(uint32_t offset,uint8_t *p,uint16_t n);
    LDI16 RP1,26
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
L_33:
L_35:
L_36:
L_37:
L_38:
L_40:
; C index.c:15  while(n){
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BNE +3
    JMP L_42
; C index.c:16  pos=(uint16_t)offset&511;take=512-pos;if(take>n)take=n;
    MOV16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    ANDI R1,1
    STXI16 [RP3+14],RP0
    LDI16 RP0,0x0200
    LDXI16 RP1,[RP3+14]
    SUB16 RP0,RP1
    STXI16 [RP3+16],RP0
    LDXI16 RP0,[RP3+16]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BLS L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+16],RP0
L_44:
; C index.c:17  r=ahn8_bank_read(24,(uint16_t)(offset>>9)<<2,(uint8_t *)&cl,4);if(r)return r;
    LDI16 RP0,0x0018
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    LDX16 RP0,[RP0]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0004
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_32
L_46:
; C index.c:18  r=read_sector(data_start+cl-2,transfer);if(r)return r;
    LDI16 RP0,c_646174615F7374617274
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDI16 RP1,22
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
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_32
L_48:
; C index.c:19  bytes_copy(transfer+pos,p,take);p+=take;offset+=take;n-=take;
    LDI16 RP0,c_7472616E73666572
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP3
    LDI16 RP1,18
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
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
    MOV16 RP1,RP3
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+16]
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
L_43:
L_41:
; C index.c:15  while(n){
    JMP L_40
L_42:
L_39:
; C index.c:21  return 0;
    LDI16 RP0,0x0000
    JR L_32
L_34:
    LDI16 RP0,0
L_32:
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
