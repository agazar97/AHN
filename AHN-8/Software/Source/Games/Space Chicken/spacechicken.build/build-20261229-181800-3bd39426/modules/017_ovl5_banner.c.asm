; AHN-8 C relocatable module
.extern c_6269746D61705F74657874
.extern c_646563696D616C
.global c_62616E6E65725F72656E646572
.extern c_6C6576656C
.extern c_737461725F64617461
.section .bss
.section .text
__module_init:
    RET

c_62616E6E65725F72656E646572:
; C ovl5_banner.c:9  void banner_render(uint8_t show){
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
L_4:
L_5:
L_6:
L_7:
L_8:
; C ovl5_banner.c:12  if(show){b[0]='L';b[1]='E';b[2]='V';b[3]='E';b[4]='L';b[5]=' ';decimal(b+6,level,2);b[8]=0;bitmap_text(136,104,b);}
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_9
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x004C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,7
    ADD16 RP0,RP3
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0045
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,7
    ADD16 RP0,RP3
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0056
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0045
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x004C
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0088
    PUSH16 RP0
    LDI16 RP0,0x0068
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6269746D61705F74657874
    ADJSP +6
L_11:
    JMP L_10
L_9:
; C ovl5_banner.c:13  else {for(r=104;r<112;r++){pos=(uint16_t)r*160+68;VLO=(uint8_t)pos;VHI=(uint8_t)(pos>>8);VINC=1;for(j=0;j<24;j++)VDATA=0
    LDI16 RP0,0x0068
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_17
L_14:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x00A0
    CALL __mul
    LDI16 RP1,0x0044
    ADD16 RP0,RP1
    STXI16 [RP3+1],RP0
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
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
    STXI [RP3+6],R0
    JR L_23
L_20:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_21:
    LDXI R0,[RP3+6]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    MOV16 RP0,RP2
L_23:
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BLT L_20
; relaxed conditional jump
L_22:
L_19:
L_18:
L_15:
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
L_17:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BGE +3
    JMP L_14
L_16:
L_13:
; C ovl5_banner.c:14  for(i=0;i<561;i+=3){pos=(uint16_t)star_data[i]|((uint16_t)star_data[i+1]<<8);if(pos>=16640&&pos<17920&&pos%160>=68&&pos%
    LDI16 RP0,0x0000
    STXI16 [RP3+3],RP0
    JMP L_28
L_25:
    LDI16 RP0,c_737461725F64617461
    LDXI16 RP1,[RP3+3]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_737461725F64617461
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+1],RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x4100
    CMP16 RP0,RP1
    BLO L_36
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x4600
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_37
L_36:
    LDI16 RP0,0
L_37:
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x00A0
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0044
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_35
L_34:
    LDI16 RP0,0
L_35:
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x00A0
    CALL __udiv
    MOV16 RP0,RP2
    LDI16 RP1,0x005C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,0
L_33:
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,c_737461725F64617461
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_38:
L_30:
L_29:
L_26:
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    STXI16 [RP3+3],RP0
L_28:
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0231
    CMP16 RP0,RP1
    BHS +3
    JMP L_25
L_27:
L_24:
L_12:
L_10:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,16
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
