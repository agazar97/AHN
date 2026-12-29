; AHN-8 C relocatable module
.extern c_61686E385F64656C61795F6D73
.extern c_61686E385F746F6E65
.extern c_61686E385F6E6F74655F6F6666
.extern c_64697274795F7472616E736974696F6E
.global c_636C6F73655F77696E646F77
.global c_6D696E696D697A655F77696E646F77
.global c_6D6178696D697A655F77696E646F77
.global c_62656570
.extern c_77696E
.extern c_6F72646572
.extern c_636F756E74
.extern c_616374697665
.extern c_666F637573
.extern c_736F756E64
.extern c_766F6C756D65
.extern c_65646974696E67
.section .bss
.section .text
__module_init:
    RET

c_636C6F73655F77696E646F77:
; C gui.h:60  void close_window(uint8_t id);
    LDI16 RP1,16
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
L_6:
L_7:
L_8:
L_9:
; C ovl17_windows.c:6  uint8_t i,j;int16_t ox,oy,ow,oh;if(id>=8||!win[id].kind)return;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_12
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
    JR L_13
L_12:
    LDI16 RP0,1
L_13:
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_10:
; C ovl17_windows.c:7  ox=win[id].x;oy=win[id].y;ow=win[id].w;oh=win[id].h;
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
    LDX16 RP0,[RP0]
    STXI16 [RP3+3],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+5],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+7],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+9],RP0
; C ovl17_windows.c:8  for(i=0;i<count;i++)if(order[i]==id)break;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_15:
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_17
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
    BNE L_18
; relaxed conditional jump
    JR L_17
L_18:
L_16:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_15
L_17:
L_14:
; C ovl17_windows.c:9  for(j=i;j+1<count;j++)order[j]=order[j+1];count--;win[id].kind=0;choose_active();dirty_transition(ox,oy,ow,oh,active);
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_21:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_23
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
L_22:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JR L_21
L_23:
L_20:
    LD R0,[c_636F756E74]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_636F756E74+0],R0
    MOV16 RP0,RP2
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    CALL fn_choose_active_104
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LDXI16 RP0,[RP3+9]
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F7472616E736974696F6E
    ADJSP +10
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6D696E696D697A655F77696E646F77:
; C gui.h:61  void minimize_window(uint8_t id);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_25:
L_27:
L_28:
L_29:
L_30:
; C ovl17_windows.c:11  void minimize_window(uint8_t id){int16_t x,y,w,h;if(id>=8)return;x=win[id].x;y=win[id].y;w=win[id].w;h=win[id].h;win[id]
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_31
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_24
L_31:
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
    LDX16 RP0,[RP0]
    STXI16 [RP3+1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+3],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+5],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+7],RP0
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
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    CALL fn_choose_active_104
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LD R0,[c_616374697665]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F7472616E736974696F6E
    ADJSP +10
L_26:
    LDI16 RP0,0
L_24:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_6D6178696D697A655F77696E646F77:
; C gui.h:62  void maximize_window(uint8_t id);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_34:
L_36:
L_37:
L_38:
L_39:
; C ovl17_windows.c:13  int16_t ox,oy,ow,oh;if(id>=8)return;ox=win[id].x;oy=win[id].y;ow=win[id].w;oh=win[id].h;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_40
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_33
L_40:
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
    LDX16 RP0,[RP0]
    STXI16 [RP3+1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+3],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+5],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+7],RP0
; C ovl17_windows.c:14  if(!win[id].max){win[id].rx=win[id].x;win[id].ry=win[id].y;win[id].rw=win[id].w;win[id].rh=win[id].h;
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_42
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
    LDI16 RP1,8
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,10
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,12
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,14
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
; C ovl17_windows.c:15  win[id].x=0;win[id].y=16;win[id].w=316;win[id].h=204;win[id].max=1;}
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0010
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x013C
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00CC
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_44:
    JMP L_43
L_42:
; C ovl17_windows.c:16  else{win[id].x=win[id].rx;win[id].y=win[id].ry;win[id].w=win[id].rw;win[id].h=win[id].rh;win[id].max=0;}dirty_transition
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
    PUSH16 RP0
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
    LDI16 RP1,8
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDI16 RP1,10
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDI16 RP1,12
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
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
    LDI16 RP1,14
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_45:
L_43:
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    LDXI16 RP0,[RP3+5]
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64697274795F7472616E736974696F6E
    ADJSP +10
L_35:
    LDI16 RP0,0
L_33:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_62656570:
; C gui.h:69  void beep(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_47:
; C ovl17_windows.c:18  void beep(void){if(sound&&volume){ahn8_tone(0,0x9000,0,volume<<3);ahn8_delay_ms(24);ahn8_note_off(0);}}
    LD R0,[c_736F756E64]
    LDI R1,0
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LD R0,[c_766F6C756D65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x9000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LD R0,[c_766F6C756D65]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    CALL c_61686E385F746F6E65
    ADJSP +8
    LDI16 RP0,0x0018
    PUSH16 RP0
    CALL c_61686E385F64656C61795F6D73
    ADJSP +2
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F6E6F74655F6F6666
    ADJSP +2
L_53:
L_49:
L_48:
    LDI16 RP0,0
L_46:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_choose_active_104:
; C ovl17_windows.c:2  static void choose_active(void){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_55:
L_57:
; C ovl17_windows.c:3  int16_t i;active=255;for(i=count-1;i>=0;i--)if(!win[order[i]].hidden){active=order[i];break;}focus=editing=0;
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [c_616374697665+0],R0
    LD R0,[c_636F756E74]
    LDI R1,0
    DEC16 RP0
    STXI16 [RP3+0],RP0
L_59:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_61
; relaxed conditional jump
    LDI16 RP0,c_77696E
    PUSH16 RP0
    LDI16 RP0,c_6F72646572
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,17
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    ST [c_616374697665+0],R0
    JR L_61
L_64:
L_62:
L_60:
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    JR L_59
L_61:
L_58:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_65646974696E67+0],R0
    LDI R1,0
    ST [c_666F637573+0],R0
L_56:
    LDI16 RP0,0
L_54:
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
