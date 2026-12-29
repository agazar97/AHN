; AHN-8 C relocatable module
.extern c_62726F777365725F7363616E
.extern c_62726F777365725F63616E63656C
.global c_62726F777365725F696E707574
.extern c_61686E385F66735F72656E616D655F6174
.extern c_61686E385F66735F6D6B6469725F6174
.extern c_62726F777365725F737461747573
.extern c_62726F777365725F646972
.extern c_656469745F6D6F6465
.extern c_6974656D73
.extern c_73656C6563746564
.extern c_656469745F6C656E
.extern c_6669727374
.extern c_6572726F72
.extern c_656469745F6E616D65
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F696E707574:
; C gui.h:84  void browser_input(uint16_t key);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
; C ovl8_edit.c:12  if(k==27){browser_cancel();return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BNE L_5
; relaxed conditional jump
    CALL c_62726F777365725F63616E63656C
    LDI16 RP0,0
    JMP L_1
L_7:
L_5:
; C ovl8_edit.c:13  if(k==8){if(edit_len)edit_name[--edit_len]=0;return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_8
; relaxed conditional jump
    LD R0,[c_656469745F6C656E]
    LDI R1,0
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,c_656469745F6E616D65
    PUSH16 RP0
    LD R0,[c_656469745F6C656E]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_656469745F6C656E+0],R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_11:
    LDI16 RP0,0
    JMP L_1
L_10:
L_8:
; C ovl8_edit.c:14  if(k==10){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ +3
    JMP L_13
; C ovl8_edit.c:15  if(!edit_len){browser_cancel();return;}
    LD R0,[c_656469745F6C656E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    CALL c_62726F777365725F63616E63656C
    LDI16 RP0,0
    JMP L_1
L_18:
L_16:
; C ovl8_edit.c:16  if(edit_mode==1)error=ahn8_fs_mkdir_at(browser_dir(),edit_name);
    LD R0,[c_656469745F6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_19
; relaxed conditional jump
    CALL c_62726F777365725F646972
    PUSH16 RP0
    LDI16 RP0,c_656469745F6E616D65
    PUSH16 RP0
    CALL c_61686E385F66735F6D6B6469725F6174
    ADJSP +4
    ST16 [c_6572726F72+0],RP0
    JR L_20
L_19:
; C ovl8_edit.c:17  else error=ahn8_fs_rename_at(browser_dir(),items[selected].name,edit_name);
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
    LDI16 RP0,c_656469745F6E616D65
    PUSH16 RP0
    CALL c_61686E385F66735F72656E616D655F6174
    ADJSP +6
    ST16 [c_6572726F72+0],RP0
L_20:
; C ovl8_edit.c:18  edit_mode=0;browser_status(error?"Operation failed":"Operation complete");if(!error){first=selected=0;browser_scan();}re
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656469745F6D6F6465+0],R0
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_22
L_21:
    LDI16 RP0,str_1
L_22:
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    ST16 [c_6669727374+0],RP0
    CALL c_62726F777365725F7363616E
L_25:
L_23:
    LDI16 RP0,0
    JMP L_1
L_15:
L_13:
; C ovl8_edit.c:20  c=(uint8_t)k;if(c>='a'&&c<='z')c=c-'a'+'A';
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_28
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,0
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0061
    SUB16 RP0,RP1
    LDI16 RP1,0x0041
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
L_26:
; C ovl8_edit.c:21  if(edit_len<12&&((c>='A'&&c<='Z')||(c>='0'&&c<='9')||c=='_'||c=='-'||c=='.')){edit_name[edit_len++]=c;edit_name[edit_len
    LD R0,[c_656469745F6C656E]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT +3
    JMP L_32
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_42
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_43
L_42:
    LDI16 RP0,0
L_43:
    OR R0,R1
    BNE L_40
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_44
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_45
L_44:
    LDI16 RP0,0
L_45:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_41
L_40:
    LDI16 RP0,1
L_41:
    OR R0,R1
    BNE L_38
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x005F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_39
L_38:
    LDI16 RP0,1
L_39:
    OR R0,R1
    BNE L_36
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x002D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_37
L_36:
    LDI16 RP0,1
L_37:
    OR R0,R1
    BNE L_34
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_35
L_34:
    LDI16 RP0,1
L_35:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,0
L_33:
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,c_656469745F6E616D65
    PUSH16 RP0
    LD R0,[c_656469745F6C656E]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_656469745F6C656E+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_656469745F6E616D65
    LD R2,[c_656469745F6C656E]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_46:
L_30:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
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
    .byte 79,112,101,114,97,116,105,111,110,32,102,97,105,108,101,100
    .byte 0
str_1:
    .byte 79,112,101,114,97,116,105,111,110,32,99,111,109,112,108,101
    .byte 116,101,0
