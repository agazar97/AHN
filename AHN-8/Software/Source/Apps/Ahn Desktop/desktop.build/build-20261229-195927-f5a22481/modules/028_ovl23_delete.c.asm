; AHN-8 C relocatable module
.extern c_62726F777365725F7363616E
.global c_62726F777365725F64656C657465
.extern c_61686E385F66735F72656D6F76655F6174
.extern c_61686E385F66735F726D6469725F6174
.extern c_62726F777365725F737461747573
.extern c_62726F777365725F646972
.extern c_636F6E6669726D5F64656C657465
.extern c_6974656D73
.extern c_73656C6563746564
.extern c_746F74616C
.extern c_6572726F72
.extern c_6669727374
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F64656C657465:
; C gui.h:87  void browser_delete(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl23_delete.c:9  if(error||selected>=total)return;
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
; C ovl23_delete.c:10  if(!confirm_delete){confirm_delete=1;browser_status("Delete? Y / N");return;}
    LD R0,[c_636F6E6669726D5F64656C657465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_8
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_636F6E6669726D5F64656C657465+0],R0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LDI16 RP0,0
    JMP L_1
L_10:
L_8:
; C ovl23_delete.c:11  if(items[selected].attributes&AHN8_FS_DIRECTORY)error=ahn8_fs_rmdir_at(browser_dir(),items[selected].name);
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
    BEQ L_11
; relaxed conditional jump
    CALL c_62726F777365725F646972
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
    PUSH16 RP0
    CALL c_61686E385F66735F726D6469725F6174
    ADJSP +4
    ST16 [c_6572726F72+0],RP0
    JR L_12
L_11:
; C ovl23_delete.c:12  else error=ahn8_fs_remove_at(browser_dir(),items[selected].name);
    CALL c_62726F777365725F646972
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
    PUSH16 RP0
    CALL c_61686E385F66735F72656D6F76655F6174
    ADJSP +4
    ST16 [c_6572726F72+0],RP0
L_12:
; C ovl23_delete.c:13  confirm_delete=0;browser_status(error?"Delete failed":"Deleted");if(!error){first=selected=0;browser_scan();}
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6E6669726D5F64656C657465+0],R0
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_14
L_13:
    LDI16 RP0,str_2
L_14:
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    ST16 [c_6669727374+0],RP0
    CALL c_62726F777365725F7363616E
L_17:
L_15:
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
    .byte 68,101,108,101,116,101,63,32,89,32,47,32,78,0
str_1:
    .byte 68,101,108,101,116,101,32,102,97,105,108,101,100,0
str_2:
    .byte 68,101,108,101,116,101,100,0
