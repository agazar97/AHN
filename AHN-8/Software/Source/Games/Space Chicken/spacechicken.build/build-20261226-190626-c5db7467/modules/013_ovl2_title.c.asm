; AHN-8 C relocatable module
.global c_67726170686963735F7469746C655F776F726473
.extern c_7469746C655F6368617273
.extern c_7469746C655F726F7773
.section .bss
.section .text
__module_init:
    RET

fn_title_word_78:
; C ovl2_title.c:8  static void title_word(uint16_t x,uint16_t y,const char *t,uint8_t color){
    LDI16 RP1,15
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
    STXI [RP3+6],R0
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
L_9:
L_10:
; C ovl2_title.c:10  while(*t){g=0;while(title_chars[g]&&title_chars[g]!=*t)g++;
    JMP L_15
L_12:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+7],R0
    JR L_21
L_18:
    LDXI R0,[RP3+7]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+7],R0
    MOV16 RP0,RP2
L_19:
L_21:
    LDI16 RP0,c_7469746C655F6368617273
    LDXI R2,[RP3+7]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,c_7469746C655F6368617273
    LDXI R2,[RP3+7]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_23
L_22:
    LDI16 RP0,0
L_23:
    OR R0,R1
    BNE L_18
; relaxed conditional jump
L_20:
L_17:
; C ovl2_title.c:11  if(title_chars[g]){for(r=0;r<7;r++){b=title_rows[g*7+r];for(k=0;k<4;k++){pos=(y+r*4+k)*160+x/2;VLO=(uint8_t)pos;VHI=(uin
    LDI16 RP0,c_7469746C655F6368617273
    LDXI R2,[RP3+7]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_24
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
    JMP L_31
L_28:
    LDI16 RP0,c_7469746C655F726F7773
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    SUB16 RP0,RP1
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+12],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
    JMP L_37
L_34:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+10]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x00A0
    CALL __mul
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+13],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+13]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+13]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
    JMP L_43
L_40:
    LDXI R0,[RP3+12]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDXI R2,[RP3+9]
    LDI R3,0
    ANDI R2,15
    BEQ L_48
L_47:
    SAR R1
    RCR R0
    DEC R2
    BNE L_47
L_48:
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    JR L_46
L_45:
    LDI16 RP0,0x0000
L_46:
    LDI R1,0
    STXI [RP3+11],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_44:
L_41:
    LDXI R0,[RP3+9]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
    MOV16 RP0,RP2
L_43:
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BGE +3
    JMP L_40
L_42:
L_39:
L_38:
L_35:
    LDXI R0,[RP3+10]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+10],R0
    MOV16 RP0,RP2
L_37:
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_34
L_36:
L_33:
L_32:
L_29:
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
L_31:
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_28
L_30:
L_27:
L_26:
L_24:
; C ovl2_title.c:12  x+=24;t++;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
L_16:
L_13:
L_15:
; C ovl2_title.c:10  while(*t){g=0;while(title_chars[g]&&title_chars[g]!=*t)g++;
    LDXI16 RP0,[RP3+4]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_12
L_14:
L_11:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,15
    ADD16 RP3,RP1
    RET

c_67726170686963735F7469746C655F776F726473:
; C ovl2_title.c:14  void graphics_title_words(void){title_word(100,48,"SPACE",4);title_word(76,84,"CHICKEN",3);}
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
L_50:
    LDI16 RP0,0x0064
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL fn_title_word_78
    ADJSP +8
    LDI16 RP0,0x004C
    PUSH16 RP0
    LDI16 RP0,0x0054
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL fn_title_word_78
    ADJSP +8
L_51:
    LDI16 RP0,0
L_49:
    LDI16 RP1,14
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
str_0:
    .byte 83,80,65,67,69,0
str_1:
    .byte 67,72,73,67,75,69,78,0
