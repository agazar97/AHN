; AHN-8 C relocatable module
.global c_62726F777365725F626567696E
.extern c_62726F777365725F737461747573
.extern c_656469745F6D6F6465
.extern c_6974656D73
.extern c_746F74616C
.extern c_73656C6563746564
.extern c_656469745F6C656E
.extern c_6572726F72
.extern c_656469745F6E616D65
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F626567696E:
; C gui.h:82  void browser_begin(uint8_t mode);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
L_4:
; C ovl11_begin.c:12  if(mode!=1&&(error||selected>=total))return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_7
; relaxed conditional jump
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    BNE L_9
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
    JR L_10
L_9:
    LDI16 RP0,1
L_10:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_8
L_7:
    LDI16 RP0,0
L_8:
    OR R0,R1
    BEQ L_5
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_5:
; C ovl11_begin.c:13  edit_mode=mode;edit_len=0;edit_name[0]=0;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_656469745F6D6F6465+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656469745F6C656E+0],R0
    LDI16 RP0,c_656469745F6E616D65
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl11_begin.c:14  if(mode==2){for(i=0;i<12&&items[selected].name[i];i++)edit_name[i]=items[selected].name[i];edit_len=i;edit_name[i]=0;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_11
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_15:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE L_18
; relaxed conditional jump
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
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_19
L_18:
    LDI16 RP0,0
L_19:
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,c_656469745F6E616D65
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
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
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_16:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_15
L_17:
L_14:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    ST [c_656469745F6C656E+0],R0
    LDI16 RP0,c_656469745F6E616D65
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_13:
L_11:
; C ovl11_begin.c:15  browser_status(mode==1?"New folder name:":"Rename to:");
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,str_0
    JR L_21
L_20:
    LDI16 RP0,str_1
L_21:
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
    .byte 78,101,119,32,102,111,108,100,101,114,32,110,97,109,101,58
    .byte 0
str_1:
    .byte 82,101,110,97,109,101,32,116,111,58,0
