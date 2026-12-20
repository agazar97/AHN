; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F72656164
.extern c_6765743136
.global c_6D61696C626F785F72656164
.extern c_637572736F72
.extern c_616374697665
.extern c_6465707468
.extern c_736F72745F6D6F6465
.extern c_73656C6563746564
.extern c_7061746873
.extern c_706174685F6E616D6573
.extern c_6D61696C626F785F6D6F6465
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

c_6D61696C626F785F72656164:
; C commander.h:87  uint8_t mailbox_read(void);
    LDI16 RP1,30
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
; C ovl8_mail_read.c:4  r=ahn8_bank_read(30,0,h,12);
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+12],RP0
; C ovl8_mail_read.c:5  if(r||h[0]!='C'||h[1]!='9'||h[3]>1||(h[4]|h[5])>15||(h[6]|h[7])>3)return 0;
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BNE L_16
; relaxed conditional jump
    MOV16 RP0,RP3
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0043
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,1
L_17:
    OR R0,R1
    BNE L_14
; relaxed conditional jump
    MOV16 RP0,RP3
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0039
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
    LDI16 RP0,1
L_15:
    OR R0,R1
    BNE L_12
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_13
L_12:
    LDI16 RP0,1
L_13:
    OR R0,R1
    BNE L_10
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_11
L_10:
    LDI16 RP0,1
L_11:
    OR R0,R1
    BNE L_8
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_9
L_8:
    LDI16 RP0,1
L_9:
    OR R0,R1
    BEQ L_6
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_6:
; C ovl8_mail_read.c:6  r=ahn8_bank_read(30,16,(uint8_t *)paths,128);if(r)return 0;
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,c_7061746873
    PUSH16 RP0
    LDI16 RP0,0x0080
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_18:
; C ovl8_mail_read.c:7  r=ahn8_bank_read(30,144,(uint8_t *)path_names,416);if(r)return 0;
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x0090
    PUSH16 RP0
    LDI16 RP0,c_706174685F6E616D6573
    PUSH16 RP0
    LDI16 RP0,0x01A0
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_20:
; C ovl8_mail_read.c:8  r=ahn8_bank_read(30,560,selected,32);if(r)return 0;
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDI16 RP0,0x0230
    PUSH16 RP0
    LDI16 RP0,c_73656C6563746564
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F72656164
    ADJSP +8
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_22:
; C ovl8_mail_read.c:9  if(paths[0]!=2||paths[16]!=2)return 0;
    LDI16 RP0,c_7061746873
    LDI16 RP1,14
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,18
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_28
    BNE L_29
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_28
    BNE L_29
    JR L_30
L_28:
    LDI16 RP0,1
    JR L_31
L_29:
    LDI16 RP0,1
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    POP16 RP3
    OR R0,R1
    BNE L_26
; relaxed conditional jump
    LDI16 RP0,c_7061746873
    LDI16 RP1,0x0040
    ADD16 RP0,RP1
    LDI16 RP1,22
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,26
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_32
    BNE L_33
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_32
    BNE L_33
    JR L_34
L_32:
    LDI16 RP0,1
    JR L_35
L_33:
    LDI16 RP0,1
    JR L_35
L_34:
    LDI16 RP0,0
L_35:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_27
L_26:
    LDI16 RP0,1
L_27:
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_24:
; C ovl8_mail_read.c:10  active=h[3];depth[0]=h[4];depth[1]=h[5];sort_mode[0]=h[6];sort_mode[1]=h[7];cursor[0]=get16(h+8);cursor[1]=get16(h+10);m
    MOV16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    LDI16 RP0,c_6465707468
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6465707468
    INC16 RP0
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_736F72745F6D6F6465
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_736F72745F6D6F6465
    INC16 RP0
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_637572736F72
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_637572736F72
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    MOV16 RP0,RP3
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    MOV16 RP0,RP3
    INC16 RP0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    ST [c_6D61696C626F785F6D6F6465+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,30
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
