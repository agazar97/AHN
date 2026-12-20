; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F636F756E74
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F62616E6B5F63757272656E74
.global c_61686E385F62616E6B5F72656164
.global c_61686E385F62616E6B5F7772697465
.extern c_61686E385F66735F636F7079
.section .bss
.section .text
__module_init:
    RET

c_61686E385F62616E6B5F72656164:
; C ahn8_bank.h:7  uint16_t ahn8_bank_read(uint16_t bank,uint16_t offset,uint8_t *dst,uint16_t count);
    LDI16 RP1,14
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
L_2:
L_4:
L_5:
; C ahn8_bank.c:10  uint16_t previous,r,p=(uint16_t)dst;
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+12],RP0
L_6:
; C ahn8_bank.c:11  if(!allowed(bank,offset,count)||p<0x8010||p>=0xE000||count>0xE000-p)return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL fn_allowed_39
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x8010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_14
L_13:
    LDI16 RP0,1
L_14:
    OR R0,R1
    BNE L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0xE000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_12
L_11:
    LDI16 RP0,1
L_12:
    OR R0,R1
    BNE L_9
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0xE000
    LDXI16 RP1,[RP3+12]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_10
L_9:
    LDI16 RP0,1
L_10:
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_1
L_7:
; C ahn8_bank.c:12  if(!count)return 0;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_1
L_15:
; C ahn8_bank.c:13  previous=ahn8_bank_current();r=ahn8_bank_select(bank);if(r)return r;
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JR L_1
L_17:
; C ahn8_bank.c:14  ahn8_fs_copy((const uint8_t *)(0xE000+offset),dst,count);
    LDI16 RP0,0xE000
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
; C ahn8_bank.c:15  return ahn8_bank_select(previous);
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_61686E385F62616E6B5F7772697465:
; C ahn8_bank.h:8  uint16_t ahn8_bank_write(uint16_t bank,uint16_t offset,const uint8_t *src,uint16_t count);
    LDI16 RP1,14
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
L_20:
L_22:
L_23:
; C ahn8_bank.c:19  uint16_t previous,r,p=(uint16_t)src;
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+12],RP0
L_24:
; C ahn8_bank.c:20  if(!allowed(bank,offset,count)||p<0x1000||p>=0xE000||count>0xE000-p)return AHN8_INVALID;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL fn_allowed_39
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_32
L_31:
    LDI16 RP0,1
L_32:
    OR R0,R1
    BNE L_29
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0xE000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_30
L_29:
    LDI16 RP0,1
L_30:
    OR R0,R1
    BNE L_27
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0xE000
    LDXI16 RP1,[RP3+12]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,0x0082
    JR L_19
L_25:
; C ahn8_bank.c:21  if(!count)return 0;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_19
L_33:
; C ahn8_bank.c:22  previous=ahn8_bank_current();r=ahn8_bank_select(bank);if(r)return r;
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JR L_19
L_35:
; C ahn8_bank.c:23  ahn8_fs_copy(src,(uint8_t *)(0xE000+offset),count);
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0xE000
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
; C ahn8_bank.c:24  return ahn8_bank_select(previous);
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    JR L_19
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_allowed_39:
; C ahn8_bank.c:3  static uint16_t allowed(uint16_t bank,uint16_t offset,uint16_t count)
    LDI16 RP1,8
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
L_38:
; C ahn8_bank.c:5  if(bank<16||(bank>=112&&bank<144)||bank>=ahn8_bank_count())return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLO L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BLO L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0090
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_47
L_46:
    LDI16 RP0,0
L_47:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_45
L_44:
    LDI16 RP0,1
L_45:
    OR R0,R1
    BNE L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F636F756E74
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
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
    BEQ L_40
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_37
L_40:
; C ahn8_bank.c:6  return offset<=4096&&count<=4096-offset;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    BHI L_48
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x1000
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_49
L_48:
    LDI16 RP0,0
L_49:
    JR L_37
L_39:
    LDI16 RP0,0
L_37:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
