; AHN-8 C relocatable module
.extern c_63616368655F72656164
.extern c_7365745F737461747573
.extern c_636F6E6669726D
.global c_6C61756E63685F617070
.extern c_6C61756E63685F66696C65
.extern c_6C61756E63685F6E616D6564
.extern c_6D61696C626F785F7772697465
.extern c_6D61696C626F785F636C656172
.global c_6F70656E5F746F6F6C
.global c_6366676E616D65
.extern c_636F756E7473
.extern c_637572736F72
.extern c_616374697665
.extern c_73656C6563746564
.section .bss
c_6366676E616D65:
.space 12
.section .text
__module_init:
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
; C tools.c:2  const char cfgname[]="AHNCMD  CFG";
    LDI16 RP0,c_6366676E616D65
    LDI16 RP1,init_0
    LDI16 RP2,12
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6C61756E63685F617070:
; C commander.h:82  void launch_app(uint8_t *e);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_3:
L_5:
; C tools.c:11  if(!confirm("RUN APPLICATION? RETURNS TO SHELL",e))return;
    LDI16 RP0,str_2
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_636F6E6669726D
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_6
; relaxed conditional jump
    LDI16 RP0,0
    JR L_2
L_6:
; C tools.c:12  r=launch_file(e);set_status("APPLICATION LOAD FAILED",r);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6C61756E63685F66696C65
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6F70656E5F746F6F6C:
; C commander.h:91  void open_tool(uint8_t mode);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_9:
L_11:
; C tools.c:5  if(mode!=3&&mode!=5){if(!counts[active]||cache_read(active,cursor[active],selected)||((selected[11]&16)&&mode!=4))return
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_14
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_15
L_14:
    LDI16 RP0,0
L_15:
    OR R0,R1
    BNE +3
    JMP L_12
    LDI16 RP0,c_636F756E7473
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_21
; relaxed conditional jump
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LD R2,[c_616374697665]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_22
L_21:
    LDI16 RP0,1
L_22:
    OR R0,R1
    BNE L_19
; relaxed conditional jump
    LDI16 RP0,c_73656C6563746564
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_20
L_19:
    LDI16 RP0,1
L_20:
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,0
    JR L_8
L_17:
L_16:
L_12:
; C tools.c:6  r=mailbox_write(mode);if(!r)r=launch_named((const uint8_t *)"AHNTOOLSA8X");
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6D61696C626F785F7772697465
    ADJSP +2
    STXI16 [RP3+1],RP0
    LDXI16 RP0,[RP3+1]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_6C61756E63685F6E616D6564
    ADJSP +2
    STXI16 [RP3+1],RP0
L_25:
; C tools.c:7  mailbox_clear();set_status("TOOLS LOAD FAILED - INSTALL AHNTOOLS",r);
    CALL c_6D61696C626F785F636C656172
    LDI16 RP0,str_1
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    CALL c_7365745F737461747573
    ADJSP +4
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 65,72,78,84,79,79,76,83,65,56,88,0
str_1:
    .byte 84,79,79,76,83,32,76,79,65,68,32,70,65,73,76,69
    .byte 68,32,45,32,73,78,83,84,65,76,76,32,65,72,78,84
    .byte 79,79,76,83,0
str_2:
    .byte 82,85,78,32,65,80,80,76,73,67,65,84,73,79,78,63
    .byte 32,82,69,84,85,82,78,83,32,84,79,32,83,72,69,76
    .byte 76,0
str_3:
    .byte 65,80,80,76,73,67,65,84,73,79,78,32,76,79,65,68
    .byte 32,70,65,73,76,69,68,0
init_0:
    .byte 65,72,78,67,77,68,32,32,67,70,71,0
