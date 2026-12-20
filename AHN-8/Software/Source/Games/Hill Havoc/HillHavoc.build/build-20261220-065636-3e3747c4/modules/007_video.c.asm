; AHN-8 C relocatable module
.global c_74696C655F6174
.global c_737072697465
.global c_636C6561725F73707269746573
.global c_746578745F6174
.global c_61646472657373
.global c_74696C65
.global c_676C797068
.section .bss
.section .text
__module_init:
    RET

c_74696C655F6174:
; C game.h:7  void tile_at(uint8_t x,uint8_t y,uint8_t t);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_2:
; C video.c:28  void tile_at(uint8_t x,uint8_t y,uint8_t t){address(MAP+((uint16_t)y<<7)+((uint16_t)x<<1));tile(t);}
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R2,7
L_4:
    SHL R0
    RCL R1
    DEC R2
    BNE L_4
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_737072697465:
; C game.h:8  void sprite(uint8_t slot,int x,int y,uint8_t pat,uint8_t ctrl,uint8_t flip);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+12]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+10]
    STXI16 [RP3+1],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+3],RP0
    LDS16 RP0,[SP+6]
    STXI [RP3+5],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+6],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_6:
; C video.c:18  address((uint16_t)(SPR+((uint16_t)slot<<3)));
    LDI16 RP0,0xF600
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
; C video.c:19  VD=(uint8_t)x; VD=(uint8_t)((uint16_t)x>>8);
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C video.c:20  VD=(uint8_t)y; VD=(uint8_t)((uint16_t)y>>8);
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI16 RP0,[RP3+3]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C video.c:21  VD=pat; VD=flip; VD=ctrl; VD=0;
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDI16 RP0,0
L_5:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_636C6561725F73707269746573:
; C game.h:9  void clear_sprites(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_9:
L_11:
; C video.c:24  uint16_t i; address(SPR);
    LDI16 RP0,0xF600
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
; C video.c:25  for(i=0;i<512;++i) VD=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_13:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_15
; relaxed conditional jump
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_14:
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
    JR L_13
L_15:
L_12:
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_746578745F6174:
; C game.h:10  void text_at(uint8_t x,uint8_t y,const char *s);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_17:
; C video.c:14  address((uint16_t)(MAP+((uint16_t)y<<7)+((uint16_t)x<<1)));
    LDI16 RP0,0xD600
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R2,7
L_19:
    SHL R0
    RCL R1
    DEC R2
    BNE L_19
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61646472657373
    ADJSP +2
L_21:
; C video.c:15  while(*s) { tile(glyph((uint8_t)*s)); ++s; }
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_676C797068
    ADJSP +2
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C65
    ADJSP +2
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_24:
L_22:
    JR L_21
L_23:
L_20:
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61646472657373:
; C video.c:6  void address(uint16_t a) { (*(volatile uint8_t *)0xF104)=(uint8_t)a; (*(volatile uint8_t *)0xF105)=(uint8_t)(a>>8); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_26:
    LDI16 RP0,0xF104
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF105
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_27:
    LDI16 RP0,0
L_25:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_74696C65:
; C video.c:7  void tile(uint8_t t) { VD=t; VD=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_29:
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0xF106
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_30:
    LDI16 RP0,0
L_28:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_676C797068:
; C video.c:8  uint8_t glyph(uint8_t c) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_32:
; C video.c:9  if(c>='A' && c<='Z') return (uint8_t)(32+c-'A');
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_36
; relaxed conditional jump
    LDXI R0,[RP3+0]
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
    JR L_37
L_36:
    LDI16 RP0,0
L_37:
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDI16 RP0,0x0020
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_31
L_34:
; C video.c:10  if(c>='0' && c<='9') return (uint8_t)(58+c-'0');
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_40
; relaxed conditional jump
    LDXI R0,[RP3+0]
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
    JR L_41
L_40:
    LDI16 RP0,0
L_41:
    OR R0,R1
    BEQ L_38
; relaxed conditional jump
    LDI16 RP0,0x003A
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    JR L_31
L_38:
; C video.c:11  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_31
L_33:
    LDI16 RP0,0
L_31:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
