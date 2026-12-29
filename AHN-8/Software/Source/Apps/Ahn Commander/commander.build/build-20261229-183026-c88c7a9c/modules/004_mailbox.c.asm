; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F7772697465
.global c_6D61696C626F785F636C656172
.global c_6D61696C626F785F6D6F6465
.section .bss
c_6D61696C626F785F6D6F6465:
.space 1
.section .text
__module_init:
    LDI16 RP1,6
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDI16 RP1,6
    ADD16 RP3,RP1
    RET

c_6D61696C626F785F636C656172:
; C commander.h:88  void mailbox_clear(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
L_2:
; C mailbox.c:3  void mailbox_clear(void){uint8_t z=0;ahn8_bank_write(30,0,&z,1);}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_4:
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F7772697465
    ADJSP +8
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
