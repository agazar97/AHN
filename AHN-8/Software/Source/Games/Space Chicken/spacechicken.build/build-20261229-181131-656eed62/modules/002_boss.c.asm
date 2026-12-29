; AHN-8 C relocatable module
.global c_626F73735F696E6974
.global c_626F73735F73746570
.global c_626F73735F686974
.global c_626F73735F64616D616765
.extern c_73636F72655F616464
.extern c_656666656374735F737061776E
.extern c_6D757369635F736678
.global c_626F73735F6870
.global c_626F73735F6D6178
.global c_626F73735F7068617365
.global c_626F73735F7761726E696E67
.global c_626F73735F6B696E64
.global c_626F73735F78
.global c_626F73735F79
.extern c_64726F7073
.extern c_706C617965725F78
.extern c_6C6576656C
.extern c_72656D61696E696E67
.extern c_6D6F6465
.extern c_7469636B
.extern c_7472616E736974696F6E
.section .bss
c_626F73735F6870:
.space 1
c_626F73735F6D6178:
.space 1
c_626F73735F7068617365:
.space 1
c_626F73735F7761726E696E67:
.space 1
c_626F73735F6B696E64:
.space 1
c_626F73735F78:
.space 2
c_626F73735F79:
.space 2
g_direction_9:
.space 2
g_cooldown_11:
.space 1
.section .text
__module_init:
    RET

c_626F73735F696E6974:
; C game.h:22  void boss_init(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C boss.c:6  void boss_init(void){boss_hp=0;boss_max=0;boss_phase=0;boss_warning=0;boss_kind=0;if(level%5||level>25)return;boss_kind=
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F6870+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F6D6178+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F7068617365+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F7761726E696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F6B696E64+0],R0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0005
    CALL __sdiv
    MOV16 RP0,RP2
    OR R0,R1
    BNE L_6
; relaxed conditional jump
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_7
L_6:
    LDI16 RP0,1
L_7:
    OR R0,R1
    BEQ L_4
; relaxed conditional jump
    LDI16 RP0,0
    JR L_1
L_4:
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0005
    CALL __sdiv
    DEC16 RP0
    LDI R1,0
    ST [c_626F73735F6B696E64+0],R0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x000C
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    ST [c_626F73735F6870+0],R0
    LD R0,[c_626F73735F6870]
    LDI R1,0
    LDI R1,0
    ST [c_626F73735F6D6178+0],R0
    LDI16 RP0,0x0090
    ST16 [c_626F73735F78+0],RP0
    LDI16 RP0,0x002A
    ST16 [c_626F73735F79+0],RP0
    LDI16 RP0,0x0001
    ST16 [g_direction_9+0],RP0
    LDI16 RP0,0x0028
    LDI R1,0
    ST [g_cooldown_11+0],R0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_626F73735F73746570:
; C game.h:23  void boss_step(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_9:
; C boss.c:19  if(!boss_hp)return;
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_8
L_11:
; C boss.c:20  boss_phase=boss_hp<=boss_max/3?2:(boss_hp<=boss_max*2/3?1:0);
    LD R0,[c_626F73735F6870]
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_626F73735F6D6178]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGT L_13
; relaxed conditional jump
    LDI16 RP0,0x0002
    JR L_14
L_13:
    LD R0,[c_626F73735F6870]
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_626F73735F6D6178]
    LDI R1,0
    SHL R0
    RCL R1
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGT L_15
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_16
L_15:
    LDI16 RP0,0x0000
L_16:
L_14:
    LDI R1,0
    ST [c_626F73735F7068617365+0],R0
; C boss.c:21  if((tick&1)==0){boss_x+=direction*(1+boss_phase);if(boss_x<=8){boss_x=8;direction=1;}if(boss_x>=280){boss_x=280;directio
    LD16 RP0,[c_7469636B]
    ANDI R0,1
    LDI R1,0
    OR R0,R1
    BNE L_17
; relaxed conditional jump
    LD16 RP0,[c_626F73735F78]
    PUSH16 RP0
    LD16 RP0,[g_direction_9]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LD R2,[c_626F73735F7068617365]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_626F73735F78+0],RP0
    LD16 RP0,[c_626F73735F78]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGT L_20
; relaxed conditional jump
    LDI16 RP0,0x0008
    ST16 [c_626F73735F78+0],RP0
    LDI16 RP0,0x0001
    ST16 [g_direction_9+0],RP0
L_22:
L_20:
    LD16 RP0,[c_626F73735F78]
    LDI16 RP1,0x0118
    CMP16 RP0,RP1
    BLT L_23
; relaxed conditional jump
    LDI16 RP0,0x0118
    ST16 [c_626F73735F78+0],RP0
    LDI16 RP0,0xFFFF
    ST16 [g_direction_9+0],RP0
L_25:
L_23:
L_19:
L_17:
; C boss.c:22  if(cooldown)cooldown--;
    LD R0,[g_cooldown_11]
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LD R0,[g_cooldown_11]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [g_cooldown_11+0],R0
    MOV16 RP0,RP2
L_26:
; C boss.c:23  boss_warning=cooldown<=10;
    LD R0,[g_cooldown_11]
    LDI R1,0
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    LDI R1,0
    ST [c_626F73735F7761726E696E67+0],R0
; C boss.c:24  if(!cooldown){
    LD R0,[g_cooldown_11]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_28
; C boss.c:25  egg(boss_x+8);
    LD16 RP0,[c_626F73735F78]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_egg_78
    ADJSP +2
; C boss.c:26  if(boss_phase||boss_kind>=2)egg(boss_x+24);
    LD R0,[c_626F73735F7068617365]
    LDI R1,0
    OR R0,R1
    BNE L_33
; relaxed conditional jump
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_34
L_33:
    LDI16 RP0,1
L_34:
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LD16 RP0,[c_626F73735F78]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_egg_78
    ADJSP +2
L_31:
; C boss.c:27  if(boss_phase==2||boss_kind==1||boss_kind==3)egg(player_x);
    LD R0,[c_626F73735F7068617365]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_39
; relaxed conditional jump
    LD R0,[c_626F73735F6B696E64]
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
    JR L_40
L_39:
    LDI16 RP0,1
L_40:
    OR R0,R1
    BNE L_37
; relaxed conditional jump
    LD R0,[c_626F73735F6B696E64]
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
    JR L_38
L_37:
    LDI16 RP0,1
L_38:
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LD16 RP0,[c_706C617965725F78]
    PUSH16 RP0
    CALL fn_egg_78
    ADJSP +2
L_35:
; C boss.c:28  if(boss_kind==4)egg((player_x+boss_x)/2);
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_41
; relaxed conditional jump
    LD16 RP0,[c_706C617965725F78]
    LD16 RP1,[c_626F73735F78]
    ADD16 RP0,RP1
    TEST R1,R1
    BPL L_43
    LDI16 RP1,1
    ADD16 RP0,RP1
L_43:
    SAR R1
    RCR R0
    PUSH16 RP0
    CALL fn_egg_78
    ADJSP +2
L_41:
; C boss.c:29  cooldown=44-boss_phase*12-boss_kind*2;
    LDI16 RP0,0x002C
    PUSH16 RP0
    LD R0,[c_626F73735F7068617365]
    LDI R1,0
    LDI16 RP1,0x000C
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDI R1,0
    ST [g_cooldown_11+0],R0
L_30:
L_28:
L_10:
    LDI16 RP0,0
L_8:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_626F73735F686974:
; C game.h:24  uint8_t boss_hit(int16_t x,int16_t y);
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
L_45:
; C boss.c:13  if(!boss_hp)return 0;
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_44
L_47:
; C boss.c:14  if(x+8<=boss_x||x>=boss_x+32||y+8<=boss_y||y>=boss_y+32)return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LD16 RP1,[c_626F73735F78]
    CMP16 RP0,RP1
    BLE L_55
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LD16 RP0,[c_626F73735F78]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_56
L_55:
    LDI16 RP0,1
L_56:
    OR R0,R1
    BNE L_53
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LD16 RP1,[c_626F73735F79]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_54
L_53:
    LDI16 RP0,1
L_54:
    OR R0,R1
    BNE L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LD16 RP0,[c_626F73735F79]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,1
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_44
L_49:
; C boss.c:15  boss_damage(1);return 1;
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_626F73735F64616D616765
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_44
L_46:
    LDI16 RP0,0
L_44:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_626F73735F64616D616765:
; C game.h:25  void boss_damage(uint8_t damage);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_58:
; C boss.c:8  if(!boss_hp)return;
    LD R0,[c_626F73735F6870]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_57
L_60:
; C boss.c:9  if(damage>=boss_hp){boss_hp=0;boss_warning=0;remaining=0;mode=6;transition=55;score_add(1000+boss_kind*250);effects_spaw
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_626F73735F6870]
    LDI R3,0
    CMP16 RP0,RP1
    BGE +3
    JMP L_62
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F6870+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_626F73735F7761726E696E67+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_72656D61696E696E67+0],R0
    LDI16 RP0,0x0006
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LDI16 RP0,0x0037
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
    LDI16 RP0,0x03E8
    PUSH16 RP0
    LD R0,[c_626F73735F6B696E64]
    LDI R1,0
    LDI16 RP1,0x00FA
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_73636F72655F616464
    ADJSP +2
    LD16 RP0,[c_626F73735F78]
    PUSH16 RP0
    LD16 RP0,[c_626F73735F79]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374735F737061776E
    ADJSP +6
    LD16 RP0,[c_626F73735F78]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_626F73735F79]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374735F737061776E
    ADJSP +6
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_64:
    JR L_63
L_62:
; C boss.c:10  else {boss_hp-=damage;music_sfx(2);}
    LD R0,[c_626F73735F6870]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    ST [c_626F73735F6870+0],R0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_65:
L_63:
L_59:
    LDI16 RP0,0
L_57:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_egg_78:
; C boss.c:17  static void egg(int16_t x){uint8_t i;for(i=0;i<DROPS;i++)if(!drops[i].active){drops[i].active=1;drops[i].type=0;drops[i]
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_67:
L_69:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_74
L_71:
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
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_75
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
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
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
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    POP16 RP1
    STX16 [RP1],RP0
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
    LD16 RP0,[c_626F73735F79]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0
    JR L_66
L_77:
L_75:
L_72:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
L_74:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_71
L_73:
L_70:
L_68:
    LDI16 RP0,0
L_66:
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
