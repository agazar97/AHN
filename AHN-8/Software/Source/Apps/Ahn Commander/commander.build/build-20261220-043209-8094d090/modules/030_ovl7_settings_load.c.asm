; AHN-8 C relocatable module
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_726561645F636C7573746572
.extern c_66696E645F656E747279
.global c_6C6F61645F73657474696E6773
.extern c_736563746F72
.extern c_616374697665
.extern c_736F72745F6D6F6465
.extern c_6366676E616D65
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

c_6C6F61645F73657474696E6773:
; C commander.h:81  void load_settings(void);
    LDI16 RP1,20
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
; C ovl7_settings_load.c:5  if(find_entry(2,(const uint8_t *)cfgname,&cl,&pos,&lfn))return;
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_6366676E616D65
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_7:
; C ovl7_settings_load.c:6  if(read_cluster(cl))return;
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_9:
; C ovl7_settings_load.c:7  if(get32(sector+pos+28)!=6)return;cl=entry_cluster(sector+pos);
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0006
    MOV16 RP2,RP0
    LDI16 RP0,12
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
    BLO L_13
    BNE L_14
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_13
    BNE L_14
    JR L_15
L_13:
    LDI16 RP0,1
    JR L_16
L_14:
    LDI16 RP0,1
    JR L_16
L_15:
    LDI16 RP0,0
L_16:
    POP16 RP3
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_11:
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,8
    ADD16 RP0,RP3
    MOV16 RP1,RP3
    CALL __os_copy4
; C ovl7_settings_load.c:8  if(cl<3||read_cluster(cl))return;
    MOV16 RP0,RP3
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    MOV16 RP2,RP0
    LDI16 RP0,12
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
    BLO L_21
    BNE L_22
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_21
    BNE L_22
    JR L_23
L_21:
    LDI16 RP0,1
    JR L_24
L_22:
    LDI16 RP0,0
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    POP16 RP3
    OR R0,R1
    BNE L_19
; relaxed conditional jump
    MOV16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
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
    JMP L_1
L_17:
; C ovl7_settings_load.c:9  if(sector[0]!='C'||sector[1]!='9'||sector[2]>1||sector[3]>3||sector[4]>3||sector[5]!=(sector[2]^sector[3]^sector[4]^0xA5
    LDI16 RP0,c_736563746F72
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0043
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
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
    JR L_36
L_35:
    LDI16 RP0,1
L_36:
    OR R0,R1
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    INC16 RP0
    INC16 RP0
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
    JR L_34
L_33:
    LDI16 RP0,1
L_34:
    OR R0,R1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_32
L_31:
    LDI16 RP0,1
L_32:
    OR R0,R1
    BNE L_29
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_30
L_29:
    LDI16 RP0,1
L_30:
    OR R0,R1
    BNE L_27
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    INC16 RP0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    XORI R0,165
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
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,0
    JR L_1
L_25:
; C ovl7_settings_load.c:10  active=sector[2];sort_mode[0]=sector[3];sort_mode[1]=sector[4];
    LDI16 RP0,c_736563746F72
    INC16 RP0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    LDI16 RP0,c_736F72745F6D6F6465
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_736F72745F6D6F6465
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,20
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
