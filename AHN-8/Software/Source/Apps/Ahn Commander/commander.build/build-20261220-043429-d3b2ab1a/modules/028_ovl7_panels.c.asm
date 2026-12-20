; AHN-8 C relocatable module
.extern c_61686E385F746578745F7772697465
.extern c_6765743332
.extern c_63616368655F72656164
.extern c_646973706C61795F6E616D65
.extern c_646563696D616C
.global c_647261775F70616E656C
.extern c_636F756E7473
.extern c_637572736F72
.extern c_746F70
.extern c_6469725F726573756C74
.extern c_6D61726B6564
.extern c_6C696D69746564
.extern c_616374697665
.extern c_6465707468
.extern c_656E747279
.extern c_706174685F6E616D6573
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

c_647261775F70616E656C:
; C commander.h:68  void draw_panel(uint8_t p);
    LDI16 RP1,66
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
; C ovl7_panels.c:16  uint8_t x=p*20,y,j,n;uint16_t i;char line[19],name[13],num[11];uint32_t size;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0014
    CALL __mul
    LDI R1,0
    STXI [RP3+1],R0
L_4:
L_5:
L_6:
L_7:
L_8:
L_9:
L_10:
L_11:
L_12:
; C ovl7_panels.c:17  clear(line,18);panel_path(p,line);ahn8_text_write(x+1,2,p==active?1:0,line);
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_clear_104
    ADJSP +4
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_panel_path_106
    ADJSP +4
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_616374697665]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_13
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_14
L_13:
    LDI16 RP0,0x0000
L_14:
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl7_panels.c:18  clear(line,18);append(line,"NAME         SIZE",0,18);ahn8_text_write(x+1,3,2,line);
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_clear_104
    ADJSP +4
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
; C ovl7_panels.c:19  for(y=0;y<20;++y){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_16:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0014
    CMP16 RP0,RP1
    BLT +3
    JMP L_18
; C ovl7_panels.c:20  clear(line,18);i=top[p]+y;
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_clear_104
    ADJSP +4
    LDI16 RP0,c_746F70
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+5],RP0
; C ovl7_panels.c:21  if(!dir_result[p] && i<counts[p] && !cache_read(p,i,entry)){
    LDI16 RP0,c_6469725F726573756C74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_25
L_24:
    LDI16 RP0,0
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    CALL c_63616368655F72656164
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_23
L_22:
    LDI16 RP0,0
L_23:
    OR R0,R1
    BNE +3
    JMP L_20
; C ovl7_panels.c:22  line[0]=entry[12]?'*':' ';
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LDI16 RP0,0x002A
    JR L_28
L_27:
    LDI16 RP0,0x0020
L_28:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_panels.c:23  display_name(entry,name);append(line,name,1,13);
    LDI16 RP0,c_656E747279
    PUSH16 RP0
    LDI16 RP0,26
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646973706C61795F6E616D65
    ADJSP +4
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,26
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
; C ovl7_panels.c:24  if(entry[11]&16)append(line," DIR",14,18);
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    JMP L_30
L_29:
; C ovl7_panels.c:26  size=get32(entry+28);
    LDI16 RP0,54
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,c_656E747279
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,54
    ADD16 RP0,RP3
    LDI16 RP1,50
    ADD16 RP1,RP3
    CALL __os_copy4
; C ovl7_panels.c:27  if(size>=10000){size=(size+1023)>>10;decimal(size,num);n=0;while(num[n])++n;if(n>4)append(line," BIG",14,18);else{append
    LDI16 RP0,50
    ADD16 RP0,RP3
    LDI16 RP1,54
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x2710
    MOV16 RP2,RP0
    LDI16 RP0,58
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
    BLO L_34
    BNE L_35
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_34
    BNE L_35
    JR L_36
L_34:
    LDI16 RP0,0
    JR L_37
L_35:
    LDI16 RP0,1
    JR L_37
L_36:
    LDI16 RP0,1
L_37:
    POP16 RP3
    OR R0,R1
    BNE +3
    JMP L_32
    LDI16 RP0,50
    ADD16 RP0,RP3
    LDI16 RP1,62
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,1023
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDI R5,0
    LDXI R4,[RP0+1]
    STXI [RP0+0],R4
    LDXI R4,[RP0+2]
    STXI [RP0+1],R4
    LDXI R4,[RP0+3]
    STXI [RP0+2],R4
    STXI [RP0+3],R5
    LDI R2,2
    ANDI R2,31
    BEQ L_40
L_39:
    LDXI R4,[RP0+3]
    SHR R4
    STXI [RP0+3],R4
    LDXI R4,[RP0+2]
    RCR R4
    STXI [RP0+2],R4
    LDXI R4,[RP0+1]
    RCR R4
    STXI [RP0+1],R4
    LDXI R4,[RP0+0]
    RCR R4
    STXI [RP0+0],R4
    DEC R2
    BNE L_39
L_40:
    LDI16 RP1,50
    ADD16 RP1,RP3
    CALL __os_copy4
    LDI16 RP0,50
    ADD16 RP0,RP3
    LDI16 RP1,62
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_42:
    LDI16 RP0,39
    ADD16 RP0,RP3
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_43:
    JR L_42
L_44:
L_41:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLE L_45
; relaxed conditional jump
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    JR L_46
L_45:
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0011
    LDXI R2,[RP3+4]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0011
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0011
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x004B
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_47:
L_46:
L_38:
    JMP L_33
L_32:
; C ovl7_panels.c:28  else{decimal(size,num);n=0;while(num[n])++n;append(line,num,18-n,18);}
    LDI16 RP0,50
    ADD16 RP0,RP3
    LDI16 RP1,62
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_50:
    LDI16 RP0,39
    ADD16 RP0,RP3
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_51:
    JR L_50
L_52:
L_49:
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDXI R2,[RP3+4]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
L_48:
L_33:
L_31:
L_30:
L_26:
L_20:
; C ovl7_panels.c:31  ahn8_text_write(x+1,y+4,(!dir_result[p] && i<counts[p] && i==cursor[p] && p==active)?1:0,line);
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6469725F726573756C74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_60
L_59:
    LDI16 RP0,0
L_60:
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDI16 RP0,c_637572736F72
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_616374697665]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_54
L_53:
    LDI16 RP0,0x0000
L_54:
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_19:
L_17:
; C ovl7_panels.c:19  for(y=0;y<20;++y){
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_16
L_18:
L_15:
; C ovl7_panels.c:33  clear(line,18);
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_clear_104
    ADJSP +4
; C ovl7_panels.c:34  if(dir_result[p])append(line,"DIRECTORY ERROR",0,18);
    LDI16 RP0,c_6469725F726573756C74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    JMP L_62
L_61:
; C ovl7_panels.c:35  else{decimal(counts[p],num);append(line,num,0,18);append(line,"ENT",4,18);if(limited[p])line[3]='+';decimal(marked[p],nu
    LDI16 RP0,c_636F756E7473
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    LDI16 RP0,54
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    LDI16 RP0,c_6C696D69746564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,7
    ADD16 RP0,RP3
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002B
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_64:
    LDI16 RP0,c_6D61726B6564
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    LDI16 RP0,54
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_646563696D616C
    ADJSP +6
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,39
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
L_63:
L_62:
; C ovl7_panels.c:36  ahn8_text_write(x+1,24,2,line);
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0018
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,7
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,66
    ADD16 RP3,RP1
    RET

fn_clear_104:
; C ovl7_panels.c:2  static void clear(char *s,uint8_t n){uint8_t i;for(i=0;i<n;++i)s[i]=32;s[n]=0;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_67:
L_69:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_71:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_73
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_72:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JR L_71
L_73:
L_70:
    LDXI16 RP0,[RP3+0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_68:
    LDI16 RP0,0
L_66:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_append_105:
; C ovl7_panels.c:3  static void append(char *s,const char *t,uint8_t pos,uint8_t max){uint8_t i=0;while(t[i]&&pos<max)s[pos++]=t[i++];}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+4]
    STXI [RP3+4],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+5],R0
L_75:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_77:
L_79:
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_82
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDXI R2,[RP3+5]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_83
L_82:
    LDI16 RP0,0
L_83:
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_80:
    JMP L_79
L_81:
L_78:
L_76:
    LDI16 RP0,0
L_74:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_panel_path_106:
; C ovl7_panels.c:4  static void panel_path(uint8_t p,char *s){
    LDI16 RP1,217
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+1],RP0
L_85:
L_87:
L_88:
; C ovl7_panels.c:5  uint8_t d,i,j=0;char *n;char full[209];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_89:
L_90:
L_91:
; C ovl7_panels.c:6  full[j++]=47;
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002F
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_panels.c:7  for(d=1;d<=depth[p];++d){
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
L_93:
    LDXI R0,[RP3+3]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLE +3
    JMP L_95
; C ovl7_panels.c:8  n=path_names+((uint16_t)p*16+d)*13;
    LDI16 RP0,c_706174685F6E616D6573
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R2,4
L_97:
    SHL R0
    RCL R1
    DEC R2
    BNE L_97
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x000D
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
; C ovl7_panels.c:9  for(i=0;n[i];++i)full[j++]=n[i];
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_99:
    LDXI16 RP0,[RP3+6]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_100:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    JR L_99
L_101:
L_98:
; C ovl7_panels.c:10  if(d<depth[p])full[j++]=47;
    LDXI R0,[RP3+3]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6465707468
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGE L_102
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002F
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_102:
L_96:
L_94:
; C ovl7_panels.c:7  for(d=1;d<=depth[p];++d){
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_93
L_95:
L_92:
; C ovl7_panels.c:12  full[j]=0;
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl7_panels.c:13  if(j>18){s[0]='.';s[1]='.';append(s,full+j-16,2,18);}else append(s,full,0,18);
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BLE L_104
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+1]
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
L_106:
    JR L_105
L_104:
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    CALL fn_append_105
    ADJSP +8
L_105:
L_86:
    LDI16 RP0,0
L_84:
    LDI16 RP1,217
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
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
str_0:
    .byte 78,65,77,69,32,32,32,32,32,32,32,32,32,83,73,90
    .byte 69,0
str_1:
    .byte 32,68,73,82,0
str_2:
    .byte 32,66,73,71,0
str_3:
    .byte 68,73,82,69,67,84,79,82,89,32,69,82,82,79,82,0
str_4:
    .byte 69,78,84,0
str_5:
    .byte 84,65,71,0
