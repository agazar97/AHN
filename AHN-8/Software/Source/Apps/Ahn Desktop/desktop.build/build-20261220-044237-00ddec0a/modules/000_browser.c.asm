; AHN-8 C relocatable module
.global c_62726F777365725F63616E63656C
.extern c_61686E385F65786563
.global c_62726F777365725F737461747573
.global c_62726F777365725F646972
.global c_62726F777365725F65786563
.global c_6974656D73
.global c_666F6C64657273
.global c_6D61726B6564
.global c_746F74616C
.global c_73656C6563746564
.global c_6465707468
.global c_6D6F7265
.global c_6D6F756E746564
.global c_656469745F6D6F6465
.global c_656469745F6C656E
.global c_636F6E6669726D5F64656C657465
.global c_6D61726B5F6D6F6465
.global c_6669727374
.global c_6572726F72
.global c_656E7472795F636F756E74
.global c_6D61726B5F646972
.global c_656469745F6E616D65
.global c_7374617475735F74657874
.global c_636F70795F627566666572
.section .bss
c_6974656D73:
.space 154
c_666F6C64657273:
.space 176
c_6D61726B6564:
.space 22
c_746F74616C:
.space 1
c_73656C6563746564:
.space 1
c_6465707468:
.space 1
c_6D6F7265:
.space 1
c_6D6F756E746564:
.space 1
c_656469745F6D6F6465:
.space 1
c_656469745F6C656E:
.space 1
c_636F6E6669726D5F64656C657465:
.space 1
c_6D61726B5F6D6F6465:
.space 1
c_6669727374:
.space 2
c_6572726F72:
.space 2
c_656E7472795F636F756E74:
.space 2
c_6D61726B5F646972:
.space 2
c_656469745F6E616D65:
.space 13
c_7374617475735F74657874:
.space 19
c_636F70795F627566666572:
.space 512
.section .text
__module_init:
    RET

c_62726F777365725F63616E63656C:
; C gui.h:83  void browser_cancel(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C browser.c:12  void browser_cancel(void){edit_mode=confirm_delete=0;browser_status("Cancelled");}
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6E6669726D5F64656C657465+0],R0
    LDI R1,0
    ST [c_656469745F6D6F6465+0],R0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62726F777365725F737461747573:
; C browser.c:10  void browser_status(const char *s){uint8_t i;for(i=0;i<18&&s[i];i++)status_text[i]=s[i];status_text[i]=0;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_5:
L_7:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_9:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BGE L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_13
L_12:
    LDI16 RP0,0
L_13:
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,c_7374617475735F74657874
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_10:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_9
L_11:
L_8:
    LDI16 RP0,c_7374617475735F74657874
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62726F777365725F646972:
; C browser.c:11  uint16_t browser_dir(void){return depth?folders[depth-1].cluster_low:2;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_15:
    LD R0,[c_6465707468]
    LDI R1,0
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,c_666F6C64657273
    PUSH16 RP0
    LD R0,[c_6465707468]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,14
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    JR L_18
L_17:
    LDI16 RP0,0x0002
L_18:
    JR L_14
L_16:
    LDI16 RP0,0
L_14:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62726F777365725F65786563:
; C browser.c:13  uint16_t browser_exec(Ahn8FsEntry *e){return ahn8_exec(e);}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_20:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F65786563
    ADJSP +2
    JR L_19
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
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
    .byte 67,97,110,99,101,108,108,101,100,0
