; AHN-8 C relocatable module
.global c_656666656374735F7265736574
.global c_656666656374735F737061776E
.global c_656666656374735F73746570
.global c_656666656374735F64726177
.extern c_67726170686963735F656666656374
.section .bss
g_fx_0:
.space 48
g_age_48:
.space 8
.section .text
__module_init:
    RET

c_656666656374735F7265736574:
; C game.h:30  void effects_reset(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C effects.c:5  void effects_reset(void){uint8_t i;for(i=0;i<FX_COUNT;i++)fx[i].active=0;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_6:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_8
; relaxed conditional jump
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_6
L_8:
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656666656374735F737061776E:
; C game.h:31  void effects_spawn(int16_t x,int16_t y,uint8_t kind);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_10:
; C effects.c:7  void effects_spawn(int16_t x,int16_t y,uint8_t kind){add(x,y,0);if(kind){add(x-8,y-6,0);add(x+8,y-6,0);}else{add(x,y,1);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_add_78
    ADJSP +6
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0006
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_add_78
    ADJSP +6
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0006
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_add_78
    ADJSP +6
L_14:
    JR L_13
L_12:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_add_78
    ADJSP +6
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL fn_add_78
    ADJSP +6
L_15:
L_13:
L_11:
    LDI16 RP0,0
L_9:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_656666656374735F73746570:
; C game.h:32  void effects_step(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_17:
L_19:
; C effects.c:8  void effects_step(void){uint8_t i;for(i=0;i<FX_COUNT;i++)if(fx[i].active){age[i]++;if(age[i]>=24)fx[i].active=0;else if(
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_21:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_23
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_24
    LDI16 RP0,g_age_48
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP2
    LDI16 RP0,g_age_48
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BLT L_27
; relaxed conditional jump
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JMP L_28
L_27:
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_29
    LDI16 RP0,g_age_48
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_32
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_35
; relaxed conditional jump
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    DEC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    MOV16 RP0,RP2
    JR L_36
L_35:
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    MOV16 RP0,RP2
L_36:
L_34:
L_32:
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
    MOV16 RP0,RP2
L_31:
L_29:
L_28:
L_26:
L_24:
L_22:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_21
L_23:
L_20:
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_656666656374735F64726177:
; C game.h:33  void effects_draw(void);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_38:
L_40:
L_41:
; C effects.c:9  void effects_draw(void){uint8_t i;uint16_t tile;for(i=0;i<FX_COUNT;i++){tile=fx[i].type?0x802C:0x8020+(age[i]>>3)*4;grap
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_43:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_45
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,0x802C
    JR L_48
L_47:
    LDI16 RP0,0x8020
    PUSH16 RP0
    LDI16 RP0,g_age_48
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
L_48:
    STXI16 [RP3+1],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+0]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_52
L_51:
    LDI16 RP0,0x0003
L_52:
    JR L_50
L_49:
    LDI16 RP0,0x0000
L_50:
    LDI R1,0
    PUSH16 RP0
    CALL c_67726170686963735F656666656374
    ADJSP +10
L_46:
L_44:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_43
L_45:
L_42:
L_39:
    LDI16 RP0,0
L_37:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_add_78:
; C effects.c:6  static void add(int16_t x,int16_t y,uint8_t type){uint8_t i;for(i=0;i<FX_COUNT;i++)if(!fx[i].active){fx[i].x=x;fx[i].y=y
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+6]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_54:
L_56:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_58:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_60
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+5]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_61
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+5]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+5]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+5]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_fx_0
    LDXI R2,[RP3+5]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_age_48
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0
    JR L_53
L_63:
L_61:
L_59:
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
    JMP L_58
L_60:
L_57:
L_55:
    LDI16 RP0,0
L_53:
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
