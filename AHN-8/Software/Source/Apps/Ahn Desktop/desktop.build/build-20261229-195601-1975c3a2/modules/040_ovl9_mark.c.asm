; AHN-8 C relocatable module
.global c_62726F777365725F6D61726B
.extern c_62726F777365725F737461747573
.extern c_62726F777365725F646972
.extern c_6D61726B5F6D6F6465
.extern c_6974656D73
.extern c_6D61726B6564
.extern c_746F74616C
.extern c_73656C6563746564
.extern c_6572726F72
.extern c_6D61726B5F646972
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F6D61726B:
; C gui.h:85  void browser_mark(uint8_t mode);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
; C ovl9_mark.c:10  void browser_mark(uint8_t mode){if(error||selected>=total)return;if(items[selected].attributes&AHN8_FS_DIRECTORY){browse
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    BNE L_6
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LD R2,[c_746F74616C]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_7
L_6:
    LDI16 RP0,1
L_7:
    OR R0,R1
    BEQ L_4
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_4:
    LDI16 RP0,c_6974656D73
    LD R2,[c_73656C6563746564]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,13
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_8
; relaxed conditional jump
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0
    JR L_1
L_10:
L_8:
    LDI16 RP0,c_6D61726B6564
    PUSH16 RP0
    LDI16 RP0,c_6974656D73
    LD R2,[c_73656C6563746564]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP3
    LDI16 RP2,22
L_11:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_11
    POP16 RP3
    POP16 RP0
    CALL c_62726F777365725F646972
    ST16 [c_6D61726B5F646972+0],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_6D61726B5F6D6F6465+0],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_12
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_13
L_12:
    LDI16 RP0,str_2
L_13:
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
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
    .byte 70,105,108,101,115,32,111,110,108,121,0
str_1:
    .byte 67,111,112,121,58,32,110,97,118,105,103,97,116,101,44,32
    .byte 80,0
str_2:
    .byte 77,111,118,101,58,32,110,97,118,105,103,97,116,101,44,32
    .byte 80,0
