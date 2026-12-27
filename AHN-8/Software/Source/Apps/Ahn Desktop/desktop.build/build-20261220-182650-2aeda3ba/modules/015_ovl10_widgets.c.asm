; AHN-8 C relocatable module
.extern c_66696C6C
.global c_6672616D65
.global c_626576656C
.global c_736C69646572
.section .bss
.section .text
__module_init:
    RET

c_6672616D65:
; C gui.h:36  void frame(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+8],R0
L_2:
; C ovl10_widgets.c:3  fill(x,y,w,1,c);fill(x,y+h-1,w,1,c);fill(x,y,2,h,c);fill(x+w-2,y,2,h,c);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_626576656C:
; C gui.h:37  void bevel(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t down);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+8],R0
L_5:
L_7:
L_8:
; C ovl10_widgets.c:6  uint8_t a,b;a=down?SHADE:LIGHT;b=down?LIGHT:SHADE;
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDI16 RP0,0x0003
    JR L_10
L_9:
    LDI16 RP0,0x0004
L_10:
    LDI R1,0
    STXI [RP3+9],R0
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,0x0004
    JR L_12
L_11:
    LDI16 RP0,0x0003
L_12:
    LDI R1,0
    STXI [RP3+10],R0
; C ovl10_widgets.c:7  fill(x,y,w,h,FACE);fill(x,y,w,1,a);fill(x,y,2,h,a);fill(x+w-2,y,2,h,b);fill(x,y+h-1,w,1,b);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+9]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    DEC16 RP0
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    DEC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_736C69646572:
; C gui.h:41  void slider(int16_t x,int16_t y,int16_t w,uint8_t val,uint8_t selected);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI [RP3+6],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_14:
; C ovl10_widgets.c:10  fill(x,y+5,w,3,SHADE);fill(x,y+8,w,1,LIGHT);bevel(x+((uint16_t)val<<2),y,10,13,0);if(selected)frame(x,y,w,13,BLUE);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_66696C6C
    ADJSP +10
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x000A
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_626576656C
    ADJSP +10
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x000D
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_6672616D65
    ADJSP +10
L_16:
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
