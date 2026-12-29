; AHN-8 C relocatable module
.extern c_62726F777365725F7363616E
.global c_62726F777365725F6163746976617465
.global c_62726F777365725F73656C6563745F726F77
.extern c_62726F777365725F65786563
.extern c_6974656D73
.extern c_666F6C64657273
.extern c_73656C6563746564
.extern c_746F74616C
.extern c_6465707468
.extern c_6572726F72
.extern c_6669727374
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F6163746976617465:
; C gui.h:79  void browser_activate(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
; C ovl26_activate.c:9  if(error||selected>=total)return;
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
    BEQ L_7
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_7:
; C ovl26_activate.c:10  e=&items[selected];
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
    STXI16 [RP3+0],RP0
; C ovl26_activate.c:11  if(e->attributes&AHN8_FS_DIRECTORY){
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,13
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_11
; C ovl26_activate.c:12  if(depth==8){error=AHN8_FS_LIMIT;return;}
    LD R0,[c_6465707468]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_14
; relaxed conditional jump
    LDI16 RP0,0x0104
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JMP L_1
L_16:
L_14:
; C ovl26_activate.c:13  if(e->cluster_high||e->cluster_low<2){error=AHN8_FS_FORMAT;return;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_19
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,14
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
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
    LDI16 RP0,0x0101
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JMP L_1
L_21:
L_17:
; C ovl26_activate.c:14  folders[depth++]=*e;first=selected=0;browser_scan();return;
    LDI16 RP0,c_666F6C64657273
    PUSH16 RP0
    LD R0,[c_6465707468]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6465707468+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,22
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP3
    LDI16 RP2,22
L_22:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_22
    POP16 RP3
    POP16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    ST16 [c_6669727374+0],RP0
    CALL c_62726F777365725F7363616E
    LDI16 RP0,0
    JMP L_1
L_13:
L_11:
; C ovl26_activate.c:16  for(i=0;e->name[i];i++);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_24:
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
L_25:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_24
L_26:
L_23:
; C ovl26_activate.c:17  if(i<4||e->name[i-4]!='.'||e->name[i-3]!='A'||e->name[i-2]!='8'||e->name[i-1]!='X'){
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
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
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0003
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0038
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0058
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BEQ L_27
; relaxed conditional jump
; C ovl26_activate.c:18  error=AHN8_FS_EXEC;return;
    LDI16 RP0,0x0105
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JR L_1
L_37:
L_27:
; C ovl26_activate.c:20  r=browser_exec(e);error=r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_62726F777365725F65786563
    ADJSP +2
    STXI16 [RP3+3],RP0
    LDXI16 RP0,[RP3+3]
    ST16 [c_6572726F72+0],RP0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_62726F777365725F73656C6563745F726F77:
; C gui.h:80  void browser_select_row(uint8_t row);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_39:
; C ovl26_activate.c:22  void browser_select_row(uint8_t row){if(row<total){selected=row;browser_activate();}}
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_746F74616C]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_41
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    CALL c_62726F777365725F6163746976617465
L_43:
L_41:
L_40:
    LDI16 RP0,0
L_38:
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
