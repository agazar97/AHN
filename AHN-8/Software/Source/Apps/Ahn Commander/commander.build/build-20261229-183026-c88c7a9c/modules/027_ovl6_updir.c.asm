; AHN-8 C relocatable module
.extern c_72656672657368
.global c_7570646972
.extern c_616374697665
.extern c_6465707468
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

c_7570646972:
; C ovl6_updir.c:2  void updir(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl6_updir.c:3  if(depth[active]){paths[(uint16_t)active*16+depth[active]]=0;--depth[active];refresh(active);}
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_4
    LDI16 RP0,c_7061746873
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R2,4
L_7:
    SHL R0
    RCL R1
    DEC R2
    BNE L_7
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    POP16 RP1
    CALL __os_copy4
    LDI16 RP0,c_6465707468
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72656672657368
    ADJSP +2
L_6:
L_4:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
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
