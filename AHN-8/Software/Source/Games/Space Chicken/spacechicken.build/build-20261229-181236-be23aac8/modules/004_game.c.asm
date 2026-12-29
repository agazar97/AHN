; AHN-8 C relocatable module
.extern c_626F73735F73746570
.extern c_626F73735F686974
.extern c_626F73735F64616D616765
.global c_73636F72655F616464
.extern c_656666656374735F737061776E
.extern c_656666656374735F73746570
.extern c_6D757369635F736678
.global c_67616D655F73746570
.global c_72616E643136
.global c_636869636B656E73
.global c_73686F7473
.global c_64726F7073
.global c_706C617965725F78
.global c_6C6576656C
.global c_6C69766573
.global c_72656D61696E696E67
.global c_6D6F6465
.global c_696E76756C6E
.global c_666972655F6364
.global c_6D757369635F656E61626C6564
.global c_73636F7265
.global c_7469636B
.global c_7472616E736974696F6E
.global c_776561706F6E
.global c_7261706964
.global c_736869656C64
.global c_666F726D6174696F6E
.global c_636F6D626F
.global c_636F6D626F5F74696D65
.global c_706572666563745F77617665
.global c_626F6E75735F74696D65
.extern c_626F73735F6870
.section .bss
c_636869636B656E73:
.space 96
c_73686F7473:
.space 72
c_64726F7073:
.space 48
c_706C617965725F78:
.space 2
c_6C6576656C:
.space 1
c_6C69766573:
.space 1
c_72656D61696E696E67:
.space 1
c_6D6F6465:
.space 1
c_696E76756C6E:
.space 1
c_666972655F6364:
.space 1
c_6D757369635F656E61626C6564:
.space 1
c_73636F7265:
.space 2
c_7469636B:
.space 2
c_7472616E736974696F6E:
.space 1
c_776561706F6E:
.space 1
c_7261706964:
.space 1
c_736869656C64:
.space 1
c_666F726D6174696F6E:
.space 1
c_636F6D626F:
.space 1
c_636F6D626F5F74696D65:
.space 1
c_706572666563745F77617665:
.space 1
c_626F6E75735F74696D65:
.space 1
g_rng_238:
.space 2
.section .text
__module_init:
; C game.c:4  int16_t player_x=150;
    LDI16 RP0,0x0096
    ST16 [c_706C617965725F78+0],RP0
; C game.c:5  uint8_t level=1,lives=3,remaining=0,mode=0,invuln=0,fire_cd=0;
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6C6576656C+0],R0
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6C69766573+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_72656D61696E696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_696E76756C6E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_666972655F6364+0],R0
; C game.c:6  volatile uint8_t music_enabled=1;
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D757369635F656E61626C6564+0],R0
; C game.c:7  uint16_t score=0,tick=0;
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7469636B+0],RP0
; C game.c:8  uint8_t transition=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
; C game.c:9  uint8_t weapon=0,rapid=0,shield=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_776561706F6E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7261706964+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736869656C64+0],R0
; C game.c:11  uint8_t combo=0,combo_time=0,perfect_wave=1,bonus_time=0;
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
; C game.c:13  static uint16_t rng=0x5A91;
    LDI16 RP0,0x5A91
    ST16 [g_rng_238+0],RP0
    RET

c_73636F72655F616464:
; C game.h:27  void score_add(uint16_t points);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C game.c:12  void score_add(uint16_t points){if(points>65535-score)score=65535;else score+=points;}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    LD16 RP1,[c_73636F7265]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLS L_4
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    ST16 [c_73636F7265+0],RP0
    JR L_5
L_4:
    LD16 RP0,[c_73636F7265]
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_67616D655F73746570:
; C game.h:49  void game_step(uint16_t input);
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_7:
L_9:
L_10:
L_11:
; C game.c:70  uint8_t i,j;int16_t dx,lowest=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_12:
L_13:
L_14:
L_15:
; C game.c:72  if(mode!=1)return;
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_16
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_6
L_16:
; C game.c:73  effects_step();
    CALL c_656666656374735F73746570
; C game.c:74  if(transition){transition--;return;}
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
    MOV16 RP0,RP2
    LDI16 RP0,0
    JMP L_6
L_20:
L_18:
; C game.c:75  difficulty=level>15?15:level;
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BLE L_21
; relaxed conditional jump
    LDI16 RP0,0x000F
    JR L_22
L_21:
    LD R0,[c_6C6576656C]
    LDI R1,0
L_22:
    LDI R1,0
    STXI [RP3+8],R0
; C game.c:76  threshold=(3*(2+difficulty)+1)/2;
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0002
    LDXI R2,[RP3+8]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    INC16 RP0
    TEST R1,R1
    BPL L_23
    LDI16 RP1,1
    ADD16 RP0,RP1
L_23:
    SAR R1
    RCR R0
    LDI R1,0
    STXI [RP3+9],R0
; C game.c:77  tick++;if(combo_time){combo_time--;if(!combo_time)combo=0;}if(bonus_time)bonus_time--;if(invuln)invuln--;if(fire_cd)fire
    LD16 RP0,[c_7469636B]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_7469636B+0],RP0
    MOV16 RP0,RP2
    LD R0,[c_636F6D626F5F74696D65]
    LDI R1,0
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LD R0,[c_636F6D626F5F74696D65]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_636F6D626F5F74696D65+0],R0
    MOV16 RP0,RP2
    LD R0,[c_636F6D626F5F74696D65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6D626F+0],R0
L_27:
L_26:
L_24:
    LD R0,[c_626F6E75735F74696D65]
    LDI R1,0
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LD R0,[c_626F6E75735F74696D65]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_626F6E75735F74696D65+0],R0
    MOV16 RP0,RP2
L_29:
    LD R0,[c_696E76756C6E]
    LDI R1,0
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LD R0,[c_696E76756C6E]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_696E76756C6E+0],R0
    MOV16 RP0,RP2
L_31:
    LD R0,[c_666972655F6364]
    LDI R1,0
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LD R0,[c_666972655F6364]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_666972655F6364+0],R0
    MOV16 RP0,RP2
L_33:
; C game.c:78  if(input&AHN8_PAD_LEFT)player_x-=2;
    LDXI16 RP0,[RP3+0]
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LD16 RP0,[c_706C617965725F78]
    DEC16 RP0
    DEC16 RP0
    ST16 [c_706C617965725F78+0],RP0
L_35:
; C game.c:79  if(input&AHN8_PAD_RIGHT)player_x+=2;
    LDXI16 RP0,[RP3+0]
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LD16 RP0,[c_706C617965725F78]
    INC16 RP0
    INC16 RP0
    ST16 [c_706C617965725F78+0],RP0
L_37:
; C game.c:80  if(player_x<3)player_x=3;if(player_x>302)player_x=302;
    LD16 RP0,[c_706C617965725F78]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGE L_39
; relaxed conditional jump
    LDI16 RP0,0x0003
    ST16 [c_706C617965725F78+0],RP0
L_39:
    LD16 RP0,[c_706C617965725F78]
    LDI16 RP1,0x012E
    CMP16 RP0,RP1
    BLE L_41
; relaxed conditional jump
    LDI16 RP0,0x012E
    ST16 [c_706C617965725F78+0],RP0
L_41:
; C game.c:81  if(input&AHN8_PAD_A)shoot();
    LDXI16 RP0,[RP3+0]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    CALL fn_shoot_80
L_43:
; C game.c:82  for(j=0;j<CHICKENS;j++)if(chickens[j].alive&&chickens[j].y+16>lowest)lowest=chickens[j].y+16;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_49
L_46:
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_53
L_52:
    LDI16 RP0,0
L_53:
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_50:
L_47:
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
L_49:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_46
L_48:
L_45:
; C game.c:83  for(i=0;i<SHOTS;i++)if(shots[i].active){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_58
L_55:
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    JMP L_59
; C game.c:84  shots[i].y-=5;if(shots[i].y<18){shots[i].active=0;continue;}
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    LDI16 RP1,0x0005
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    LDI16 RP1,0x0012
    CMP16 RP0,RP1
    BGE L_62
; relaxed conditional jump
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    JMP L_56
L_64:
L_62:
; C game.c:85  if(boss_hit(shots[i].x,shots[i].y)){shots[i].active=0;continue;}
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    CALL c_626F73735F686974
    ADJSP +4
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    JMP L_56
L_67:
L_65:
; C game.c:86  if(shots[i].y>=lowest)continue;
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BLT L_68
; relaxed conditional jump
    JMP L_56
L_68:
; C game.c:87  for(j=0;j<CHICKENS;j++)if(chickens[j].alive&&hit(shots[i].x,shots[i].y,chickens[j].x,chickens[j].y,16,16)){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_74
L_71:
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_77
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    CALL fn_hit_79
    ADJSP +12
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,0
L_78:
    OR R0,R1
    BNE +3
    JMP L_75
; C game.c:88  shots[i].active=0;
    LDI16 RP0,c_73686F7473
    LDXI R2,[RP3+2]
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
; C game.c:89  chickens[j].hp--;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,7
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP2
; C game.c:90  if(!chickens[j].hp){power_drop(chickens[j].x,chickens[j].y);kill_chicken(j,1);music_sfx(2);}
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,7
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_80
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL fn_power_drop_81
    ADJSP +4
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_kill_chicken_82
    ADJSP +4
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_82:
    JR L_81
L_80:
; C game.c:91  else music_sfx(1);
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_81:
; C game.c:92  break;
    JR L_73
L_79:
L_75:
L_72:
; C game.c:87  for(j=0;j<CHICKENS;j++)if(chickens[j].alive&&hit(shots[i].x,shots[i].y,chickens[j].x,chickens[j].y,16,16)){
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
L_74:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_71
L_73:
L_70:
L_61:
L_59:
L_56:
; C game.c:83  for(i=0;i<SHOTS;i++)if(shots[i].active){
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
L_58:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_55
L_57:
L_54:
; C game.c:95  if(mode!=1)return;
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_83
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_6
L_83:
; C game.c:96  boss_step();
    CALL c_626F73735F73746570
; C game.c:97  for(i=0;i<CHICKENS;i++)if(chickens[i].alive){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_89
L_86:
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_90
; C game.c:98  if((tick&3)==0){
    LD16 RP0,[c_7469636B]
    ANDI R0,3
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_93
; C game.c:99  phase=(tick>>2)&63;
    LD16 RP0,[c_7469636B]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
; C game.c:100  if(formation==0)phase=(phase+chickens[i].phase)&63;
    LD R0,[c_666F726D6174696F6E]
    LDI R1,0
    OR R0,R1
    BNE L_96
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
L_96:
; C game.c:101  dx=phase<32?1:-1;
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BGE L_98
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_99
L_98:
    LDI16 RP0,0xFFFF
L_99:
    STXI16 [RP3+4],RP0
; C game.c:102  if(formation==2&&(i>=6))dx=-dx;
    LD R0,[c_666F726D6174696F6E]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_103
L_102:
    LDI16 RP0,0
L_103:
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    NOT R0
    NOT R1
    INC16 RP0
    STXI16 [RP3+4],RP0
L_100:
; C game.c:103  chickens[i].x+=dx*(1+(difficulty>>2)+(chickens[i].kind==2));
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
; C game.c:104  if(formation){
    LD R0,[c_666F726D6174696F6E]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_104
; C game.c:105  phase=((tick>>2)+chickens[i].phase)&63;
    LD16 RP0,[c_7469636B]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,5
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
; C game.c:106  if(phase>=32)phase=63-phase;
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_107
; relaxed conditional jump
    LDI16 RP0,0x003F
    LDXI R2,[RP3+10]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+10],R0
L_107:
; C game.c:107  chickens[i].y=30+(i>=6?32:0)+(phase>>1);
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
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
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BLT L_109
; relaxed conditional jump
    LDI16 RP0,0x0020
    JR L_110
L_109:
    LDI16 RP0,0x0000
L_110:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_106:
L_104:
; C game.c:109  if(level>=3&&i==((tick>>9)&7)){
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT L_113
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_7469636B]
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    ANDI R0,7
    LDI R1,0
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
    JR L_114
L_113:
    LDI16 RP0,0
L_114:
    OR R0,R1
    BNE +3
    JMP L_111
; C game.c:110  phase=(tick>>2)&127;
    LD16 RP0,[c_7469636B]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    ANDI R0,127
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
; C game.c:111  if(phase>=64)phase=127-phase;
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BLT L_116
; relaxed conditional jump
    LDI16 RP0,0x007F
    LDXI R2,[RP3+10]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+10],R0
L_116:
; C game.c:112  chickens[i].y=30+(i>=6?32:0)+phase*2;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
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
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BLT L_118
; relaxed conditional jump
    LDI16 RP0,0x0020
    JR L_119
L_118:
    LDI16 RP0,0x0000
L_119:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_115:
    JR L_112
L_111:
; C game.c:113  }else if(!formation)chickens[i].y=30+(i>=6?32:0);
    LD R0,[c_666F726D6174696F6E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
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
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BLT L_122
; relaxed conditional jump
    LDI16 RP0,0x0020
    JR L_123
L_122:
    LDI16 RP0,0x0000
L_123:
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_120:
L_112:
; C game.c:114  if(chickens[i].x<2)chickens[i].x=2;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BGE L_124
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0002
    POP16 RP1
    STX16 [RP1],RP0
L_124:
; C game.c:115  if(chickens[i].x>302)chickens[i].x=302;
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x012E
    CMP16 RP0,RP1
    BLE L_126
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x012E
    POP16 RP1
    STX16 [RP1],RP0
L_126:
L_95:
L_93:
; C game.c:117  if((tick&7)==0 && (rand16()&511)<(chickens[i].kind==1?threshold*2:threshold))spawn_drop(chickens[i].x,chickens[i].y+16);
    LD16 RP0,[c_7469636B]
    ANDI R0,7
    LDI R1,0
    OR R0,R1
    BNE L_130
; relaxed conditional jump
    CALL c_72616E643136
    ANDI R1,1
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,6
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_132
; relaxed conditional jump
    LDXI R0,[RP3+9]
    LDI R1,0
    SHL R0
    RCL R1
    JR L_133
L_132:
    LDXI R0,[RP3+9]
    LDI R1,0
L_133:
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
    JR L_131
L_130:
    LDI16 RP0,0
L_131:
    OR R0,R1
    BEQ L_128
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_spawn_drop_84
    ADJSP +4
L_128:
L_92:
L_90:
L_87:
; C game.c:97  for(i=0;i<CHICKENS;i++)if(chickens[i].alive){
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
L_89:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE +3
    JMP L_86
L_88:
L_85:
; C game.c:119  for(i=0;i<DROPS;i++)if(drops[i].active){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_138
L_135:
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    JMP L_139
; C game.c:120  if((tick&1)==0)drops[i].y+=2+(difficulty>>2);
    LD16 RP0,[c_7469636B]
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_142
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
L_142:
; C game.c:121  if(drops[i].y>221){drops[i].active=0;continue;}
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    LDI16 RP1,0x00DD
    CMP16 RP0,RP1
    BLE L_144
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    JMP L_136
L_146:
L_144:
; C game.c:122  if((drops[i].type||!invuln)&&drops[i].x+3<player_x+14&&drops[i].x+13>player_x+2&&drops[i].y+2<222&&drops[i].y+14>208){
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    BNE L_157
; relaxed conditional jump
    LD R0,[c_696E76756C6E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_158
L_157:
    LDI16 RP0,1
L_158:
    OR R0,R1
    BEQ L_155
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_706C617965725F78]
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_156
L_155:
    LDI16 RP0,0
L_156:
    OR R0,R1
    BEQ L_153
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
    LDI R3,0
    PUSH16 RP0
    MOV16 RP0,RP1
    LDI16 RP1,6
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_706C617965725F78]
    INC16 RP0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_154
L_153:
    LDI16 RP0,0
L_154:
    OR R0,R1
    BEQ L_151
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    INC16 RP0
    INC16 RP0
    LDI16 RP1,0x00DE
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_152
L_151:
    LDI16 RP0,0
L_152:
    OR R0,R1
    BEQ L_149
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    LDI16 RP1,0x00D0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_150
L_149:
    LDI16 RP0,0
L_150:
    OR R0,R1
    BNE +3
    JMP L_147
; C game.c:123  drops[i].active=0;
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
; C game.c:124  if(drops[i].type){pickup(drops[i].type);}
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    BEQ L_160
; relaxed conditional jump
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+2]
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
    LDI R1,0
    PUSH16 RP0
    CALL fn_pickup_83
    ADJSP +2
L_162:
    JMP L_161
L_160:
; C game.c:125  else if(shield){shield=0;invuln=35;music_sfx(12);}
    LD R0,[c_736869656C64]
    LDI R1,0
    OR R0,R1
    BEQ L_163
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736869656C64+0],R0
    LDI16 RP0,0x0023
    LDI R1,0
    ST [c_696E76756C6E+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_165:
    JMP L_164
L_163:
; C game.c:126  else {lives--;perfect_wave=0;combo=0;combo_time=0;weapon=0;rapid=0;invuln=75;music_sfx(3);
    LD R0,[c_6C69766573]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_6C69766573+0],R0
    MOV16 RP0,RP2
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706572666563745F77617665+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6D626F+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_636F6D626F5F74696D65+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_776561706F6E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_7261706964+0],R0
    LDI16 RP0,0x004B
    LDI R1,0
    ST [c_696E76756C6E+0],R0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
; C game.c:127  if(!lives){effects_spawn(player_x,206,1);mode=2;music_sfx(4);break;}
    LD R0,[c_6C69766573]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_167
; relaxed conditional jump
    LD16 RP0,[c_706C617965725F78]
    PUSH16 RP0
    LDI16 RP0,0x00CE
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374735F737061776E
    ADJSP +6
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
    JR L_137
L_169:
L_167:
L_166:
L_164:
L_161:
L_159:
L_147:
L_141:
L_139:
L_136:
; C game.c:119  for(i=0;i<DROPS;i++)if(drops[i].active){
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
L_138:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_135
L_137:
L_134:
; C game.c:131  if(mode==1&&!remaining){if(perfect_wave){score_add(100+level*10);bonus_time=30;}transition=30;mode=4;}
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_172
; relaxed conditional jump
    LD R0,[c_72656D61696E696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_173
L_172:
    LDI16 RP0,0
L_173:
    OR R0,R1
    BEQ L_170
; relaxed conditional jump
    LD R0,[c_706572666563745F77617665]
    LDI R1,0
    OR R0,R1
    BEQ L_175
; relaxed conditional jump
    LDI16 RP0,0x0064
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_73636F72655F616464
    ADJSP +2
    LDI16 RP0,0x001E
    LDI R1,0
    ST [c_626F6E75735F74696D65+0],R0
L_177:
L_175:
    LDI16 RP0,0x001E
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
    LDI16 RP0,0x0004
    LDI R1,0
    ST [c_6D6F6465+0],R0
L_174:
L_170:
L_8:
    LDI16 RP0,0
L_6:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET

c_72616E643136:
; C game.c:14  uint16_t rand16(void){rng^=rng<<7;rng^=rng>>9;rng^=rng<<8;return rng;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_179:
    LD16 RP0,[g_rng_238]
    PUSH16 RP0
    LD16 RP0,[g_rng_238]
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
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    ST16 [g_rng_238+0],RP0
    LD16 RP0,[g_rng_238]
    PUSH16 RP0
    LD16 RP0,[g_rng_238]
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    ST16 [g_rng_238+0],RP0
    LD16 RP0,[g_rng_238]
    PUSH16 RP0
    LD16 RP0,[g_rng_238]
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    ST16 [g_rng_238+0],RP0
    LD16 RP0,[g_rng_238]
    JR L_178
L_180:
    LDI16 RP0,0
L_178:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_hit_79:
; C game.c:15  static uint8_t hit(int16_t ax,int16_t ay,int16_t bx,int16_t by,int16_t w,int16_t h){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+12]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+10]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+8],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+10],RP0
L_182:
; C game.c:16  return ax<bx+w&&ax+8>bx&&ay<by+h&&ay+8>by;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGE L_188
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_189
L_188:
    LDI16 RP0,0
L_189:
    OR R0,R1
    BEQ L_186
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_187
L_186:
    LDI16 RP0,0
L_187:
    OR R0,R1
    BEQ L_184
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_185
L_184:
    LDI16 RP0,0
L_185:
    LDI R1,0
    JR L_181
L_183:
    LDI16 RP0,0
L_181:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_shoot_80:
; C game.c:18  static void shoot(void){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_191:
L_193:
; C game.c:19  uint8_t i,n=0,wanted;int16_t offset;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_194:
L_195:
L_196:
; C game.c:20  if(fire_cd)return;
    LD R0,[c_666972655F6364]
    LDI R1,0
    OR R0,R1
    BEQ L_197
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_190
L_197:
; C game.c:21  wanted=weapon+1;
    LD R0,[c_776561706F6E]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
; C game.c:22  for(i=0;i<SHOTS;i++)if(!shots[i].active)n++;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_203
L_200:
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
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_204
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_204:
L_201:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_203:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT L_200
; relaxed conditional jump
L_202:
L_199:
; C game.c:23  if(n<wanted)return;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_206
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_190
L_206:
; C game.c:24  n=0;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
; C game.c:25  for(i=0;i<SHOTS&&n<wanted;i++)if(!shots[i].active){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_212
L_209:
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
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_213
; C game.c:26  offset=5;
    LDI16 RP0,0x0005
    STXI16 [RP3+3],RP0
; C game.c:27  if(weapon==1)offset=n?10:0;
    LD R0,[c_776561706F6E]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_216
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BEQ L_218
; relaxed conditional jump
    LDI16 RP0,0x000A
    JR L_219
L_218:
    LDI16 RP0,0x0000
L_219:
    STXI16 [RP3+3],RP0
L_216:
; C game.c:28  if(weapon==2)offset=(int16_t)n*6-1;
    LD R0,[c_776561706F6E]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_220
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0006
    CALL __mul
    DEC16 RP0
    STXI16 [RP3+3],RP0
L_220:
; C game.c:29  shots[i].active=1;shots[i].x=player_x+offset;shots[i].y=201;n++;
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
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
    PUSH16 RP0
    LD16 RP0,[c_706C617965725F78]
    LDXI16 RP1,[RP3+3]
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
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
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00C9
    POP16 RP1
    STX16 [RP1],RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_215:
L_213:
L_210:
; C game.c:25  for(i=0;i<SHOTS&&n<wanted;i++)if(!shots[i].active){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
L_212:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE L_222
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_223
L_222:
    LDI16 RP0,0
L_223:
    OR R0,R1
    BEQ +3
    JMP L_209
L_211:
L_208:
; C game.c:31  fire_cd=rapid?5:10;music_sfx(1);
    LD R0,[c_7261706964]
    LDI R1,0
    OR R0,R1
    BEQ L_224
; relaxed conditional jump
    LDI16 RP0,0x0005
    JR L_225
L_224:
    LDI16 RP0,0x000A
L_225:
    LDI R1,0
    ST [c_666972655F6364+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_192:
    LDI16 RP0,0
L_190:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_power_drop_81:
; C game.c:33  static void power_drop(int16_t x,int16_t y){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_227:
L_229:
L_230:
; C game.c:35  if((rand16()&7)!=0)return;
    CALL c_72616E643136
    ANDI R0,7
    LDI R1,0
    OR R0,R1
    BEQ L_231
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_226
L_231:
; C game.c:36  k=2+(rand16()%5);
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL c_72616E643136
    LDI16 RP1,0x0005
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+5],R0
; C game.c:37  for(i=0;i<DROPS;i++)if(!drops[i].active){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_237
L_234:
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    JMP L_238
; C game.c:38  drops[i].active=1;drops[i].x=x;drops[i].y=y;drops[i].type=k;return;
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0
    JR L_226
L_240:
L_238:
L_235:
; C game.c:37  for(i=0;i<DROPS;i++)if(!drops[i].active){
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
L_237:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_234
L_236:
L_233:
L_228:
    LDI16 RP0,0
L_226:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_kill_chicken_82:
; C game.c:41  static void kill_chicken(uint8_t j,uint8_t laser){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_242:
L_244:
; C game.c:42  uint16_t points;uint8_t mult=1;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+4],R0
L_245:
; C game.c:43  if(laser){if(combo<15)combo++;combo_time=100;mult=1+(combo-1)/3;}
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BEQ L_246
; relaxed conditional jump
    LD R0,[c_636F6D626F]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BGE L_249
; relaxed conditional jump
    LD R0,[c_636F6D626F]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_636F6D626F+0],R0
    MOV16 RP0,RP2
L_249:
    LDI16 RP0,0x0064
    LDI R1,0
    ST [c_636F6D626F5F74696D65+0],R0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LD R0,[c_636F6D626F]
    LDI R1,0
    DEC16 RP0
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+4],R0
L_248:
L_246:
; C game.c:44  points=10+level*2;
    LDI16 RP0,0x000A
    PUSH16 RP0
    LD R0,[c_6C6576656C]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
; C game.c:45  if(chickens[j].kind==4)points+=100;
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
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_251
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0064
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
L_251:
; C game.c:46  if(chickens[j].kind==3)points+=20;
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
    BNE L_253
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
L_253:
; C game.c:47  score_add(points*mult);
    LDXI16 RP0,[RP3+2]
    LDXI R2,[RP3+4]
    LDI R3,0
    CALL __mul
    PUSH16 RP0
    CALL c_73636F72655F616464
    ADJSP +2
; C game.c:48  effects_spawn(chickens[j].x,chickens[j].y,0);
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374735F737061776E
    ADJSP +6
; C game.c:49  if(laser&&(combo==4||combo==7||combo==10||combo==13))effects_spawn(chickens[j].x,chickens[j].y,1);
    LDXI R0,[RP3+1]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_257
    LD R0,[c_636F6D626F]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ L_263
; relaxed conditional jump
    LD R0,[c_636F6D626F]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_264
L_263:
    LDI16 RP0,1
L_264:
    OR R0,R1
    BNE L_261
; relaxed conditional jump
    LD R0,[c_636F6D626F]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_262
L_261:
    LDI16 RP0,1
L_262:
    OR R0,R1
    BNE L_259
; relaxed conditional jump
    LD R0,[c_636F6D626F]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_260
L_259:
    LDI16 RP0,1
L_260:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_258
L_257:
    LDI16 RP0,0
L_258:
    OR R0,R1
    BEQ L_255
; relaxed conditional jump
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374735F737061776E
    ADJSP +6
L_255:
; C game.c:50  chickens[j].alive=0;remaining--;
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
    LD R0,[c_72656D61696E696E67]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_72656D61696E696E67+0],R0
    MOV16 RP0,RP2
L_243:
    LDI16 RP0,0
L_241:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_pickup_83:
; C game.c:52  static void pickup(uint8_t kind){
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_266:
L_268:
; C game.c:54  if(kind==1){if(lives<3)lives++;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_269
; relaxed conditional jump
    LD R0,[c_6C69766573]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGE L_272
; relaxed conditional jump
    LD R0,[c_6C69766573]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6C69766573+0],R0
    MOV16 RP0,RP2
L_272:
L_271:
    JMP L_270
L_269:
; C game.c:55  else if(kind==2){if(weapon<1)weapon=1;}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_274
; relaxed conditional jump
    LD R0,[c_776561706F6E]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BGE L_277
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_776561706F6E+0],R0
L_277:
L_276:
    JMP L_275
L_274:
; C game.c:56  else if(kind==3)weapon=2;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_279
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_776561706F6E+0],R0
    JMP L_280
L_279:
; C game.c:57  else if(kind==4)rapid=1;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_281
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7261706964+0],R0
    JMP L_282
L_281:
; C game.c:58  else if(kind==5)shield=1;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_283
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_736869656C64+0],R0
    JMP L_284
L_283:
; C game.c:59  else if(kind==6){if(boss_hp)boss_damage(8);for(j=0;j<CHICKENS;j++)if(chickens[j].alive)kill_chicken(j,0);}
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BEQ +3
    JMP L_285
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    BEQ L_288
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    CALL c_626F73735F64616D616765
    ADJSP +2
L_288:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JR L_294
L_291:
    LDI16 RP0,c_636869636B656E73
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDI16 RP1,4
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_295
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_kill_chicken_82
    ADJSP +4
L_295:
L_292:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_294:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLT L_291
; relaxed conditional jump
L_293:
L_290:
L_287:
L_285:
L_284:
L_282:
L_280:
L_275:
L_270:
; C game.c:60  music_sfx(kind==6?11:12);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_297
; relaxed conditional jump
    LDI16 RP0,0x000B
    JR L_298
L_297:
    LDI16 RP0,0x000C
L_298:
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_267:
    LDI16 RP0,0
L_265:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_spawn_drop_84:
; C game.c:62  static void spawn_drop(int16_t x,int16_t y){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_300:
L_302:
; C game.c:64  for(i=0;i<DROPS;i++)if(!drops[i].active){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_307
L_304:
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    JMP L_308
; C game.c:65  drops[i].active=1;drops[i].x=x;drops[i].y=y;
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
; C game.c:66  drops[i].type=(rand16()&3)==0?1:0;break;
    LDI16 RP0,c_64726F7073
    LDXI R2,[RP3+4]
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
    CALL c_72616E643136
    ANDI R0,3
    LDI R1,0
    OR R0,R1
    BNE L_311
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_312
L_311:
    LDI16 RP0,0x0000
L_312:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JR L_306
L_310:
L_308:
L_305:
; C game.c:64  for(i=0;i<DROPS;i++)if(!drops[i].active){
    LDXI R0,[RP3+4]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
    MOV16 RP0,RP2
L_307:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_304
L_306:
L_303:
L_301:
    LDI16 RP0,0
L_299:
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
