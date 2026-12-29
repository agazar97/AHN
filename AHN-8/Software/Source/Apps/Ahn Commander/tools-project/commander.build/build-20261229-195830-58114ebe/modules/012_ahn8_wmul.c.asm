; AHN-8 C relocatable module
.global c_5F5F61686E385F776D756C
.section .bss
.section .text
__module_init:
    RET

c_5F5F61686E385F776D756C:
; C ahn8_wmul.c:2  void __ahn8_wmul(unsigned char *a, unsigned char *b, unsigned int n)
    LDI16 RP1,24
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
; C ahn8_wmul.c:4  unsigned char out[8]={0,0,0,0,0,0,0,0};
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDI16 RP1,init_0
    LDI16 RP2,8
    PUSH16 RP3
L_4:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_4
    POP16 RP3
L_5:
L_6:
L_7:
L_8:
L_9:
L_10:
; C ahn8_wmul.c:6  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+14],RP0
L_12:
    LDXI16 RP0,[RP3+14]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLO +3
    JMP L_14
; C ahn8_wmul.c:8  carry=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+20],RP0
; C ahn8_wmul.c:9  for(j=0;j<n-i;j++)
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_17:
    LDXI16 RP0,[RP3+16]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+14]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLO +3
    JMP L_19
; C ahn8_wmul.c:11  k=i+j;
    LDXI16 RP0,[RP3+14]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    STXI16 [RP3+18],RP0
; C ahn8_wmul.c:12  t=(unsigned int)a[i]*b[j]+out[k]+carry;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+18]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+20]
    ADD16 RP0,RP1
    STXI16 [RP3+22],RP0
; C ahn8_wmul.c:13  out[k]=(unsigned char)t;
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+18]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+22]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_wmul.c:14  carry=t>>8;
    LDXI16 RP0,[RP3+22]
    MOV R0,R1
    LDI R1,0
    STXI16 [RP3+20],RP0
L_20:
L_18:
; C ahn8_wmul.c:9  for(j=0;j<n-i;j++)
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+16],RP0
    MOV16 RP0,RP2
    JMP L_17
L_19:
L_16:
L_15:
L_13:
; C ahn8_wmul.c:6  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+14]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+14],RP0
    MOV16 RP0,RP2
    JMP L_12
L_14:
L_11:
; C ahn8_wmul.c:17  for(i=0;i<n;i++)a[i]=out[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+14],RP0
L_22:
    LDXI16 RP0,[RP3+14]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BHS L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_23:
    LDXI16 RP0,[RP3+14]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+14],RP0
    MOV16 RP0,RP2
    JR L_22
L_24:
L_21:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,24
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
init_0:
    .byte 0,0,0,0,0,0,0,0
