; AHN-8 C relocatable module
.extern c_626F73735F696E6974
.extern c_656666656374735F7265736574
.extern c_6D757369635F696E6974
.global c_67616D655F6E6577
.global c_67616D655F6C6576656C
.extern c_72616E643136
.extern c_776561706F6E
.extern c_7261706964
.extern c_736869656C64
.extern c_636869636B656E73
.extern c_73686F7473
.extern c_64726F7073
.extern c_706C617965725F78
.extern c_6C6576656C
.extern c_6C69766573
.extern c_72656D61696E696E67
.extern c_6D6F6465
.extern c_696E76756C6E
.extern c_666972655F6364
.extern c_73636F7265
.extern c_7469636B
.extern c_636F6D626F
.extern c_636F6D626F5F74696D65
.extern c_706572666563745F77617665
.extern c_626F6E75735F74696D65
.extern c_626F73735F6870
.extern c_7472616E736974696F6E
.extern c_666F726D6174696F6E
.section .bss
.section .text
__module_init:
    RET

c_67616D655F6E6577:
; C game.h:47  void game_new(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C ovl3_level.c:27  void game_new(void){level=1;lives=3;weapon=0;rapid=0;shield=0;score=0;tick=0;mode=1;game_level();music_init();}
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6C69766573+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_776561706F6E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7261706964+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736869656C64+0],R0
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7469636B+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D6F6465+0],R0
    CALL c_67616D655F6C6576656C
    CALL c_6D757369635F696E6974
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_67616D655F6C6576656C:
; C game.h:48  void game_level(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_5:
L_7:
; C ovl3_level.c:6  remaining=CHICKENS;
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_72656D61696E696E67+0],R0
; C ovl3_level.c:7  combo=0;combo_time=0;perfect_wave=1;bonus_time=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6D626F+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6D626F5F74696D65+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_706572666563745F77617665+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F6E75735F74696D65+0],R0
; C ovl3_level.c:8  formation=(level-1)%3;
    LD R0,[c_6C6576656C]
    LDI R1,0
    DEC16 RP0
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    ST [c_666F726D6174696F6E+0],R0
; C ovl3_level.c:9  effects_reset();transition=75;
    CALL c_656666656374735F7265736574
    LDI16 RP0,0x004B
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
; C ovl3_level.c:10  for(i=0;i<CHICKENS;i++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_12
L_9:
; C ovl3_level.c:11  chickens[i].x=16+(i%6)*48;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __sdiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0030
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
; C ovl3_level.c:12  chickens[i].y=30+(i/6)*32;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x001E
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __sdiv
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
; C ovl3_level.c:13  chickens[i].alive=1;chickens[i].phase=(i*17)&63;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl3_level.c:14  chickens[i].kind=0;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl3_level.c:15  if(level>=2&&((i+level)&3)==0)chickens[i].kind=1;
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLT L_16
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,0
L_17:
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_14:
; C ovl3_level.c:16  if(level>=3&&((i+level)&3)==1)chickens[i].kind=2;
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT L_20
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,0
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_18:
; C ovl3_level.c:17  if(level>=4&&((i+level)&3)==2)chickens[i].kind=3;
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_24
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    ANDI R0,3
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_22:
; C ovl3_level.c:18  if(level>=2&&i==5&&(rand16()&3)==0)chickens[i].kind=4;
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLT L_30
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    CALL c_72616E643136
    ANDI R0,3
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_26:
; C ovl3_level.c:19  chickens[i].hp=chickens[i].kind==3?2:1;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,7
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_32
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_33
L_32:
    LDI16 RP0,0x0001
L_33:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_13:
L_10:
; C ovl3_level.c:10  for(i=0;i<CHICKENS;i++){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_12:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_9
L_11:
L_8:
; C ovl3_level.c:21  boss_init();
    CALL c_626F73735F696E6974
; C ovl3_level.c:22  if(boss_hp){remaining=1;for(i=0;i<CHICKENS;i++)chickens[i].alive=0;}
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_72656D61696E696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_41
L_38:
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_39:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_41:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT L_38
; relaxed conditional jump
L_40:
L_37:
L_36:
L_34:
; C ovl3_level.c:23  for(i=0;i<SHOTS;i++)shots[i].active=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_46
L_43:
    LDI16 RP0,c_73686F7473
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
L_44:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_46:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT L_43
; relaxed conditional jump
L_45:
L_42:
; C ovl3_level.c:24  for(i=0;i<DROPS;i++)drops[i].active=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_51
L_48:
    LDI16 RP0,c_64726F7073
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
L_49:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_51:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_48
; relaxed conditional jump
L_50:
L_47:
; C ovl3_level.c:25  player_x=150;fire_cd=0;invuln=35;
    LDI16 RP0,0x0096
    ST16 [c_706C617965725F78+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666972655F6364+0],R0
    LDI16 RP0,0x0023
    LDI R1,0
    ST [c_696E76756C6E+0],R0
L_6:
    LDI16 RP0,0
L_4:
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
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
