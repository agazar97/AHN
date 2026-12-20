; AHN-8 C relocatable module
.extern c_6B65795F706F6C6C
.global c_667265655F6279746573
.extern c_6661745F726177
.extern c_6C6173745F636C7573746572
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

c_667265655F6279746573:
; C commander.h:83  uint16_t free_bytes(uint32_t *out);
    LDI16 RP1,32
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
; C ovl5_free.c:4  uint32_t c,n,free=0;uint16_t r;
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,10
    ADD16 RP1,RP3
    CALL __os_copy4
L_6:
L_7:
; C ovl5_free.c:5  for(c=3;c<=last_cluster;++c){r=fat_raw(c,&n);if(r)return r;if(!n)++free;if(!(c&127)&&key_poll()==118)return ERR_CANCEL;}
    LDI16 RP0,0x0003
    MOV16 RP2,RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,2
    ADD16 RP1,RP3
    CALL __os_copy4
L_9:
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6C6173745F636C7573746572
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_12
    BNE L_13
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_12
    BNE L_13
    JR L_14
L_12:
    LDI16 RP0,1
    JR L_15
L_13:
    LDI16 RP0,0
    JR L_15
L_14:
    LDI16 RP0,1
L_15:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_11
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,24
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6661745F726177
    ADJSP +6
    STXI16 [RP3+14],RP0
    LDXI16 RP0,[RP3+14]
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    JMP L_1
L_17:
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,24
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
    BEQ L_19
; relaxed conditional jump
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,28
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
L_19:
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,24
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI R4,[RP0+0]
    ANDI R4,127
    STXI [RP0+0],R4
    LDI R4,0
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
    BEQ L_23
; relaxed conditional jump
    CALL c_6B65795F706F6C6C
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0x7207
    JMP L_1
L_21:
L_16:
L_10:
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP1,24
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
    JMP L_9
L_11:
L_8:
; C ovl5_free.c:6  *out=free<<9;return 0;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R5,0
    LDXI R4,[RP0+2]
    STXI [RP0+3],R4
    LDXI R4,[RP0+1]
    STXI [RP0+2],R4
    LDXI R4,[RP0+0]
    STXI [RP0+1],R4
    STXI [RP0+0],R5
    LDXI R4,[RP0+0]
    SHL R4
    STXI [RP0+0],R4
    LDXI R4,[RP0+1]
    RCL R4
    STXI [RP0+1],R4
    LDXI R4,[RP0+2]
    RCL R4
    STXI [RP0+2],R4
    LDXI R4,[RP0+3]
    RCL R4
    STXI [RP0+3],R4
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,32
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
