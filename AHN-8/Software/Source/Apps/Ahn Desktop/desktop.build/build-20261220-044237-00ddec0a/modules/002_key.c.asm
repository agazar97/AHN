; AHN-8 C relocatable module
.global c_6B65795F7368696674
.global c_6B65795F72656C65617365
.global c_6B65795F657874656E646564
.global c_6B65795F63617073
.global c_6B65795F6E6F726D616C
.global c_6B65795F646967697473
.section .bss
c_6B65795F7368696674:
.space 1
c_6B65795F72656C65617365:
.space 1
c_6B65795F657874656E646564:
.space 1
c_6B65795F63617073:
.space 1
c_6B65795F6E6F726D616C:
.space 128
c_6B65795F646967697473:
.space 9
.section .text
__module_init:
; C key.c:4  const uint8_t key_normal[128]={
    LDI16 RP0,c_6B65795F6E6F726D616C
    LDI16 RP1,init_0
    LDI16 RP2,128
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
; C key.c:14  const char key_digits[9]="!@#$%^&*(";
    LDI16 RP0,c_6B65795F646967697473
    LDI16 RP1,init_1
    LDI16 RP2,9
    PUSH16 RP3
L_2:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_2
    POP16 RP3
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,96,0
    .byte 0,0,0,0,0,113,49,0,0,0,122,115,97,119,50,0
    .byte 0,99,120,100,101,52,51,0,0,32,118,102,116,114,53,0
    .byte 0,110,98,104,103,121,54,0,0,0,109,106,117,55,56,0
    .byte 0,44,107,105,111,48,57,0,0,46,47,108,59,112,45,0
    .byte 0,0,39,0,91,61,0,0,0,0,0,93,0,92,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    .byte 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
init_1:
    .byte 33,64,35,36,37,94,38,42,40
