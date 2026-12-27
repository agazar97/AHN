; AHN-8 C relocatable module
.extern c_64697274795F77696E646F77
.extern c_64697274795F7461736B626172
.global c_6F70656E5F77696E646F77
.global c_72616973655F77696E646F77
.extern c_62726F777365725F6F70656E
.extern c_77696E
.extern c_6F72646572
.extern c_636F756E74
.extern c_616374697665
.extern c_666F637573
.extern c_65646974696E67
.extern c_7265616479
.section .bss
.section .text
__module_init:
    RET

c_6F70656E5F77696E646F77:
; C gui.h:58  void open_window(uint8_t kind);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_2:
L_4:
L_5:
; C ovl12_open.c:9  uint8_t i,prev;prev=active;for(i=0;i<8;i++)if(win[i].kind==kind){raise_window(i);dirty_window(i);dirty_taskbar();return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_7:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_9
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_10
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_72616973655F77696E646F77
    ADJSP +2
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    CALL c_64697274795F7461736B626172
    LDI16 RP0,0
    JMP L_1
L_12:
L_10:
L_8:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_7
L_9:
L_6:
; C ovl12_open.c:10  for(i=0;i<8;i++)if(!win[i].kind)break;if(i==8)return;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_14:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_16
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    JR L_16
L_17:
L_15:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_14
L_16:
L_13:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_19
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_19:
; C ovl12_open.c:11  win[i].kind=kind;win[i].hidden=0;win[i].max=0;
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,17
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl12_open.c:12  win[i].x=14;win[i].y=26;win[i].w=192;win[i].h=112;
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000E
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x001A
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00C0
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0070
    POP16 RP1
    STX16 [RP1],RP0
; C ovl12_open.c:13  if(kind==DEMO){win[i].x=96;win[i].y=48;win[i].w=214;win[i].h=166;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_21
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0060
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00D6
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00A6
    POP16 RP1
    STX16 [RP1],RP0
L_23:
L_21:
; C ovl12_open.c:14  if(kind==DISK){win[i].x=48;win[i].y=34;win[i].w=216;win[i].h=174;browser_open();}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_24
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0022
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00D8
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00AE
    POP16 RP1
    STX16 [RP1],RP0
    CALL c_62726F777365725F6F70656E
L_26:
L_24:
; C ovl12_open.c:15  if(kind==ABOUT){win[i].x=60;win[i].y=66;win[i].w=212;win[i].h=108;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ +3
    JMP L_27
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x003C
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0042
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00D4
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+1]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x006C
    POP16 RP1
    STX16 [RP1],RP0
L_29:
L_27:
; C ovl12_open.c:16  order[count++]=i;active=i;focus=editing=0;if(ready){if(prev<8)dirty_window(prev);dirty_window(i);dirty_taskbar();}
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LD R0,[c_636F756E74]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_636F756E74+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI R1,0
    ST [c_666F637573+0],R0
    LD R0,[c_7265616479]
    LDI R1,0
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_33
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
L_33:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
    CALL c_64697274795F7461736B626172
L_32:
L_30:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_72616973655F77696E646F77:
; C gui.h:59  void raise_window(uint8_t id);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_36:
L_38:
L_39:
L_40:
; C ovl12_open.c:3  uint8_t i,j,prev;prev=active;if(id>=8||!win[id].kind)return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_43
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_44
L_43:
    LDI16 RP0,1
L_44:
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_35
L_41:
; C ovl12_open.c:4  for(i=0;i<count;i++)if(order[i]==id)break;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_46:
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_48
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    JR L_48
L_49:
L_47:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_46
L_48:
L_45:
; C ovl12_open.c:5  for(j=i;j+1<count;j++)order[j]=order[j+1];order[count-1]=id;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_52:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_54
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_53:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_52
L_54:
L_51:
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LD R0,[c_636F756E74]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl12_open.c:6  win[id].hidden=0;active=id;focus=0;editing=0;if(ready&&prev<8&&prev!=id)dirty_window(prev);
    LDI16 RP0,c_77696E
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,17
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666F637573+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LD R0,[c_7265616479]
    LDI R1,0
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F77696E646F77
    ADJSP +2
L_55:
L_37:
    LDI16 RP0,0
L_35:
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
