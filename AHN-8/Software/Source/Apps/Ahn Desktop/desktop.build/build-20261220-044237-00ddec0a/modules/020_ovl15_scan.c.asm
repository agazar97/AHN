; AHN-8 C relocatable module
.global c_62726F777365725F7363616E
.extern c_61686E385F66735F726F6F74
.extern c_61686E385F66735F656E746572
.extern c_61686E385F66735F6E657874
.extern c_61686E385F66735F636C6F7365
.extern c_6974656D73
.extern c_666F6C64657273
.extern c_746F74616C
.extern c_73656C6563746564
.extern c_6465707468
.extern c_6D6F7265
.extern c_6D6F756E746564
.extern c_6669727374
.extern c_6572726F72
.extern c_656E7472795F636F756E74
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F7363616E:
; C gui.h:74  void browser_scan(void);
    LDI16 RP1,26
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl15_scan.c:11  uint16_t r,pos=0;Ahn8FsEntry e;
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_5:
L_6:
; C ovl15_scan.c:12  total=0;more=0;entry_count=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_746F74616C+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F7265+0],R0
    LDI16 RP0,0x0000
    ST16 [c_656E7472795F636F756E74+0],RP0
; C ovl15_scan.c:13  if(!mounted){error=AHN8_FS_STATE;return;}
    LD R0,[c_6D6F756E746564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDI16 RP0,0x0103
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JMP L_1
L_9:
L_7:
; C ovl15_scan.c:14  r=depth?ahn8_fs_enter(&folders[depth-1]):ahn8_fs_root();
    LD R0,[c_6465707468]
    LDI R1,0
    OR R0,R1
    BEQ L_10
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
    PUSH16 RP0
    CALL c_61686E385F66735F656E746572
    ADJSP +2
    JR L_11
L_10:
    CALL c_61686E385F66735F726F6F74
L_11:
    STXI16 [RP3+0],RP0
; C ovl15_scan.c:15  if(r){error=r;return;}
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ST16 [c_6572726F72+0],RP0
    LDI16 RP0,0
    JMP L_1
L_14:
L_12:
L_16:
; C ovl15_scan.c:16  while(1){
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_18
; C ovl15_scan.c:17  r=ahn8_fs_next(&e);
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F66735F6E657874
    ADJSP +2
    STXI16 [RP3+0],RP0
; C ovl15_scan.c:18  if(r==AHN8_FS_END){error=0;break;}
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0100
    CMP16 RP0,RP1
    BNE L_20
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_6572726F72+0],RP0
    JMP L_18
L_22:
L_20:
; C ovl15_scan.c:19  if(r){error=r;break;}
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ST16 [c_6572726F72+0],RP0
    JMP L_18
L_25:
L_23:
; C ovl15_scan.c:20  if(pos>=first&&pos<first+7)items[total++]=e;
    LDXI16 RP0,[RP3+2]
    LD16 RP1,[c_6669727374]
    CMP16 RP0,RP1
    BLO L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LD16 RP0,[c_6669727374]
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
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
    LDI16 RP0,c_6974656D73
    PUSH16 RP0
    LD R0,[c_746F74616C]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_746F74616C+0],R0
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
    LDI16 RP0,4
    ADD16 RP0,RP3
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP3
    LDI16 RP2,22
L_30:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_30
    POP16 RP3
    POP16 RP0
L_26:
; C ovl15_scan.c:21  if(pos==65535){error=AHN8_FS_LIMIT;break;}pos++;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,0x0104
    ST16 [c_6572726F72+0],RP0
    JR L_18
L_33:
L_31:
    LDXI16 RP0,[RP3+2]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+2],RP0
    MOV16 RP0,RP2
L_19:
L_17:
; C ovl15_scan.c:16  while(1){
    JMP L_16
L_18:
L_15:
; C ovl15_scan.c:23  entry_count=pos;more=pos>first+7;
    LDXI16 RP0,[RP3+2]
    ST16 [c_656E7472795F636F756E74+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LD16 RP0,[c_6669727374]
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    LDI R1,0
    ST [c_6D6F7265+0],R0
; C ovl15_scan.c:24  ahn8_fs_close();
    CALL c_61686E385F66735F636C6F7365
; C ovl15_scan.c:25  if(selected>=total)selected=total?total-1:0;
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LD R2,[c_746F74616C]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_34
; relaxed conditional jump
    LD R0,[c_746F74616C]
    LDI R1,0
    OR R0,R1
    BEQ L_36
; relaxed conditional jump
    LD R0,[c_746F74616C]
    LDI R1,0
    DEC16 RP0
    JR L_37
L_36:
    LDI16 RP0,0x0000
L_37:
    LDI R1,0
    ST [c_73656C6563746564+0],R0
L_34:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,26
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
