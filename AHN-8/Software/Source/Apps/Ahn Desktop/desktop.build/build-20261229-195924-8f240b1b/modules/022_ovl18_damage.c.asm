; AHN-8 C relocatable module
.extern c_72657061696E74
.global c_696E76616C69646174655F636F6E74726F6C
.global c_696E76616C69646174655F6469736B5F73656C656374696F6E
.extern c_77696E
.extern c_616374697665
.section .bss
.section .text
__module_init:
    RET

c_696E76616C69646174655F636F6E74726F6C:
; C gui.h:54  void invalidate_control(uint8_t f);
    LDI16 RP1,14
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
; C ovl18_damage.c:3  int16_t y,h;if(active>=8||win[active].kind!=DEMO)return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_8
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_9
L_8:
    LDI16 RP0,1
L_9:
    OR R0,R1
    BEQ L_6
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_6:
; C ovl18_damage.c:4  y=18;h=19;if(f==1){y=40;h=15;}if(f==2||f==3){y=58;h=16;}
    LDI16 RP0,0x0012
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0013
    STXI16 [RP3+3],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_10
; relaxed conditional jump
    LDI16 RP0,0x0028
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x000F
    STXI16 [RP3+3],RP0
L_12:
L_10:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_15
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_16
L_15:
    LDI16 RP0,1
L_16:
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDI16 RP0,0x003A
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0010
    STXI16 [RP3+3],RP0
L_17:
L_13:
; C ovl18_damage.c:5  if(f==4){y=77;h=17;}if(f==5){y=97;h=17;}if(f>=6){y=118;h=19;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_18
; relaxed conditional jump
    LDI16 RP0,0x004D
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0011
    STXI16 [RP3+3],RP0
L_20:
L_18:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_21
; relaxed conditional jump
    LDI16 RP0,0x0061
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0011
    STXI16 [RP3+3],RP0
L_23:
L_21:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BLT L_24
; relaxed conditional jump
    LDI16 RP0,0x0076
    STXI16 [RP3+1],RP0
    LDI16 RP0,0x0013
    STXI16 [RP3+3],RP0
L_26:
L_24:
; C ovl18_damage.c:6  repaint(win[active].x+8,win[active].y+y,win[active].w-16,h);
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDXI16 RP1,[RP3+1]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
; C ovl18_damage.c:7  if(f==0)repaint(win[active].x+8,win[active].y+143,win[active].w-16,12);
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_27
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x008F
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x0010
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_27:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_696E76616C69646174655F6469736B5F73656C656374696F6E:
; C gui.h:56  void invalidate_disk_selection(uint8_t before,uint8_t after);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_30:
L_32:
L_33:
L_34:
; C ovl18_damage.c:11  if(active>=8||win[active].kind!=DISK)return;
    LD R0,[c_616374697665]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_37
; relaxed conditional jump
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_38
L_37:
    LDI16 RP0,1
L_38:
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_29
L_35:
; C ovl18_damage.c:12  x=win[active].x;y=win[active].y;w=win[active].w;
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,19
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+2],RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    STXI16 [RP3+4],RP0
    LDI16 RP0,c_77696E
    LD R2,[c_616374697665]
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
    STXI16 [RP3+6],RP0
; C ovl18_damage.c:13  if(before<7)repaint(x+10,y+38+(int16_t)before*14,w-20,13);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_39
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0026
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_39:
; C ovl18_damage.c:14  if(after<7&&after!=before)repaint(x+10,y+38+(int16_t)after*14,w-20,13);
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_43
; relaxed conditional jump
    LDXI R0,[RP3+1]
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
    JR L_44
L_43:
    LDI16 RP0,0
L_44:
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0026
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x000E
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_41:
; C ovl18_damage.c:15  repaint(x+10,y+29,w-20,9);
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x001D
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0014
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0009
    PUSH16 RP0
    CALL c_72657061696E74
    ADJSP +8
L_31:
    LDI16 RP0,0
L_29:
    LDI16 RP1,14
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
