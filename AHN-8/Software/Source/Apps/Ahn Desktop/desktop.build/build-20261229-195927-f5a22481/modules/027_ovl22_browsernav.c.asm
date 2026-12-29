; AHN-8 C relocatable module
.extern c_62726F777365725F7363616E
.global c_62726F777365725F6F70656E
.global c_62726F777365725F72656672657368
.global c_62726F777365725F7570
.global c_62726F777365725F6D6F7665
.extern c_61686E385F66735F6D6F756E74
.extern c_62726F777365725F737461747573
.extern c_656469745F6D6F6465
.extern c_636F6E6669726D5F64656C657465
.extern c_6D61726B5F6D6F6465
.extern c_6D6F756E746564
.extern c_6465707468
.extern c_73656C6563746564
.extern c_746F74616C
.extern c_6669727374
.extern c_6572726F72
.extern c_656E7472795F636F756E74
.section .bss
.section .text
__module_init:
    RET

c_62726F777365725F6F70656E:
; C gui.h:75  void browser_open(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl22_browsernav.c:6  void browser_open(void){mounted=0;depth=0;first=selected=0;edit_mode=confirm_delete=mark_mode=0;browser_status("Arrows E
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F756E746564+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6465707468+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    ST16 [c_6669727374+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D61726B5F6D6F6465+0],R0
    LDI R1,0
    ST [c_636F6E6669726D5F64656C657465+0],R0
    LDI R1,0
    ST [c_656469745F6D6F6465+0],R0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_62726F777365725F737461747573
    ADJSP +2
    CALL c_61686E385F66735F6D6F756E74
    ST16 [c_6572726F72+0],RP0
    LD16 RP0,[c_6572726F72]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_4
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D6F756E746564+0],R0
    CALL c_62726F777365725F7363616E
L_6:
L_4:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62726F777365725F72656672657368:
; C gui.h:76  void browser_refresh(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_8:
; C ovl22_browsernav.c:7  void browser_refresh(void){if(!mounted){browser_open();return;}browser_scan();}
    LD R0,[c_6D6F756E746564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    CALL c_62726F777365725F6F70656E
    LDI16 RP0,0
    JR L_7
L_12:
L_10:
    CALL c_62726F777365725F7363616E
L_9:
    LDI16 RP0,0
L_7:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62726F777365725F7570:
; C gui.h:77  void browser_up(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_14:
; C ovl22_browsernav.c:8  void browser_up(void){if(depth){depth--;first=selected=0;browser_scan();}}
    LD R0,[c_6465707468]
    LDI R1,0
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LD R0,[c_6465707468]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_6465707468+0],R0
    MOV16 RP0,RP2
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    ST16 [c_6669727374+0],RP0
    CALL c_62726F777365725F7363616E
L_18:
L_16:
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_62726F777365725F6D6F7665:
; C gui.h:78  void browser_move(int8_t delta);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_20:
; C ovl22_browsernav.c:10  if(delta<0){if(selected)selected--;else if(first){first--;browser_scan();}}
    LDXI R0,[RP3+0]
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_22
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    MOV16 RP0,RP2
    JR L_26
L_25:
    LD16 RP0,[c_6669727374]
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LD16 RP0,[c_6669727374]
    MOV16 RP2,RP0
    DEC16 RP0
    ST16 [c_6669727374+0],RP0
    MOV16 RP0,RP2
    CALL c_62726F777365725F7363616E
L_29:
L_27:
L_26:
L_24:
L_22:
; C ovl22_browsernav.c:11  if(delta>0){if(selected+1<total)selected++;else if(first+total<entry_count){first++;browser_scan();}}
    LDXI R0,[RP3+0]
    LDI R1,0
    TEST R0,R0
    BPL +3
    LDI R1,255
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_30
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    INC16 RP0
    LD R2,[c_746F74616C]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_33
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    MOV16 RP0,RP2
    JR L_34
L_33:
    LD16 RP0,[c_6669727374]
    LD R2,[c_746F74616C]
    LDI R3,0
    ADD16 RP0,RP1
    LD16 RP1,[c_656E7472795F636F756E74]
    CMP16 RP0,RP1
    BHS L_35
; relaxed conditional jump
    LD16 RP0,[c_6669727374]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_6669727374+0],RP0
    MOV16 RP0,RP2
    CALL c_62726F777365725F7363616E
L_37:
L_35:
L_34:
L_32:
L_30:
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
str_0:
    .byte 65,114,114,111,119,115,32,69,110,116,101,114,32,66,97,99
    .byte 107,32,82,0
