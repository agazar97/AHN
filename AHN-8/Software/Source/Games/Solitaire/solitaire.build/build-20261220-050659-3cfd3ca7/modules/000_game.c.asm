; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F62616E6B5F63757272656E74
.global c_756E646F
.global c_6465616C
.global c_647261775F73746F636B
.global c_7472616E73666572
.global c_776F6E
.global c_6175746F5F666F756E646174696F6E
.global c_6175746F5F73616665
.global c_6361726473
.global c_636F756E74
.global c_68696464656E
.global c_73746F636B
.global c_7761737465
.global c_6E73
.global c_6E77
.global c_666F756E646174696F6E
.global c_6D6F766573
.global c_73636F7265
.global c_67616D655F6469727479
.section .bss
c_6361726473:
.space 364
c_636F756E74:
.space 7
c_68696464656E:
.space 7
c_73746F636B:
.space 52
c_7761737465:
.space 52
c_6E73:
.space 1
c_6E77:
.space 1
c_666F756E646174696F6E:
.space 4
c_6D6F766573:
.space 2
c_73636F7265:
.space 2
c_67616D655F6469727479:
.space 2
g_head_494:
.space 1
g_depth_495:
.space 1
g_deck_496:
.space 52
g_rng_548:
.space 2
.section .text
__module_init:
    RET

c_756E646F:
; C game.h:8  uint8_t undo(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
L_6:
L_7:
; C game.c:8  uint8_t undo(void) { volatile uint8_t *b; uint16_t old; uint8_t i,j,k=0,slot; if(!depth) return 0; slot=(head+127)&127; 
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_8:
L_9:
    LD R0,[g_depth_495]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_10:
    LD R0,[g_head_494]
    LDI R1,0
    LDI16 RP1,0x007F
    ADD16 RP0,RP1
    ANDI R0,127
    LDI R1,0
    LDI R1,0
    STXI [RP3+7],R0
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+2],RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_history_bank_43
    ADJSP +2
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_1
L_12:
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    ST [g_head_494+0],R0
    LD R0,[g_depth_495]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [g_depth_495+0],R0
    LD R0,[g_head_494]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_history_slot_42
    ADJSP +2
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_18
L_15:
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
L_19:
L_16:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_18:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_15
L_17:
L_14:
    LDXI16 RP0,[RP3+0]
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
    ST [c_6E73+0],R0
    LDXI16 RP0,[RP3+0]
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
    ST [c_6E77+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_24
L_21:
    LDI16 RP0,c_666F756E646174696F6E
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
L_22:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_24:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_21
; relaxed conditional jump
L_23:
L_20:
    LDXI16 RP0,[RP3+0]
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
    ST16 [c_6D6F766573+0],RP0
    LD16 RP0,[c_6D6F766573]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    ST16 [c_6D6F766573+0],RP0
    LDXI16 RP0,[RP3+0]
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
    ST16 [c_73636F7265+0],RP0
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_29
L_26:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JR L_34
L_31:
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
L_32:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_34:
    LDXI R0,[RP3+5]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_31
; relaxed conditional jump
L_33:
L_30:
L_27:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_29:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_26
L_28:
L_25:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_39
L_36:
    LDI16 RP0,c_73746F636B
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
L_37:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_39:
    LDXI R0,[RP3+4]
    LDI R1,0
    LD R2,[c_6E73]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_36
; relaxed conditional jump
L_38:
L_35:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_44
L_41:
    LDI16 RP0,c_7761737465
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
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
L_42:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_44:
    LDXI R0,[RP3+4]
    LDI R1,0
    LD R2,[c_6E77]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_41
; relaxed conditional jump
L_43:
L_40:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    LDI16 RP0,0x1FFF
    ST16 [c_67616D655F6469727479+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6465616C:
; C game.h:9  void deal(uint16_t seed);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_46:
L_48:
L_49:
L_50:
; C game.c:18  uint8_t i,j,t,k=0; rng=seed; if(!rng) rng=1;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_51:
    LDXI16 RP0,[RP3+0]
    ST16 [g_rng_548+0],RP0
    LD16 RP0,[g_rng_548]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDI16 RP0,0x0001
    ST16 [g_rng_548+0],RP0
L_52:
; C game.c:19  for(i=0;i<52;++i) deck[i]=i;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_58
L_55:
    LDI16 RP0,g_deck_496
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_56:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_58:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    BLT L_55
; relaxed conditional jump
L_57:
L_54:
; C game.c:20  for(i=51;i>0;--i) { j=next()%(i+1); t=deck[i]; deck[i]=deck[j]; deck[j]=t; }
    LDI16 RP0,0x0033
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_63
L_60:
    CALL fn_next_47
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CALL __udiv
    MOV16 RP0,RP2
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,g_deck_496
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,g_deck_496
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_deck_496
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_deck_496
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_64:
L_61:
    LDXI R0,[RP3+2]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_63:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE +3
    JMP L_60
L_62:
L_59:
; C game.c:21  for(i=0;i<7;++i) { count[i]=i+1; hidden[i]=i; for(j=0;j<=i;++j) cards[(uint16_t)i*52+j]=deck[k++]; }
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_69
L_66:
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JR L_75
L_72:
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    LDXI R2,[RP3+3]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_deck_496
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
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_73:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_75:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BLE L_72
; relaxed conditional jump
L_74:
L_71:
L_70:
L_67:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_69:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_66
L_68:
L_65:
; C game.c:22  ns=0; nw=0; while(k<52) stock[ns++]=deck[k++];
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6E73+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6E77+0],R0
    JR L_80
L_77:
    LDI16 RP0,c_73746F636B
    PUSH16 RP0
    LD R0,[c_6E73]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6E73+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_deck_496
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
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_78:
L_80:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    BLT L_77
; relaxed conditional jump
L_79:
L_76:
; C game.c:23  for(i=0;i<4;++i) foundation[i]=0; moves=0; score=0; head=0; depth=0; game_dirty=8191;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JR L_85
L_82:
    LDI16 RP0,c_666F756E646174696F6E
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_83:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_85:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_82
; relaxed conditional jump
L_84:
L_81:
    LDI16 RP0,0x0000
    ST16 [c_6D6F766573+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_head_494+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_depth_495+0],R0
    LDI16 RP0,0x1FFF
    ST16 [c_67616D655F6469727479+0],RP0
L_47:
    LDI16 RP0,0
L_45:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_647261775F73746F636B:
; C game.h:10  void draw_stock(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_87:
; C game.c:25  void draw_stock(void) { if(ns) { save(); waste[nw++]=stock[--ns]; ++moves; game_dirty|=384; } else if(nw) { save(); pena
    LD R0,[c_6E73]
    LDI R1,0
    OR R0,R1
    BEQ L_89
; relaxed conditional jump
    CALL fn_save_44
    LDI16 RP0,c_7761737465
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6E77+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_73746F636B
    PUSH16 RP0
    LD R0,[c_6E73]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6E73+0],R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD16 RP0,[c_6D6F766573]
    INC16 RP0
    ST16 [c_6D6F766573+0],RP0
    LD16 RP0,[c_67616D655F6469727479]
    ORI R0,128
    ORI R1,1
    ST16 [c_67616D655F6469727479+0],RP0
L_91:
    JMP L_90
L_89:
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_92
    CALL fn_save_44
    LDI16 RP0,0x0014
    LDI R1,0
    PUSH16 RP0
    CALL fn_penalty_46
    ADJSP +2
    JR L_99
L_96:
    LDI16 RP0,c_73746F636B
    PUSH16 RP0
    LD R0,[c_6E73]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6E73+0],R0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7761737465
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6E77+0],R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_97:
L_99:
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    BNE L_96
; relaxed conditional jump
L_98:
L_95:
    LD16 RP0,[c_6D6F766573]
    INC16 RP0
    ST16 [c_6D6F766573+0],RP0
    LD16 RP0,[c_67616D655F6469727479]
    ORI R0,128
    ORI R1,1
    ST16 [c_67616D655F6469727479+0],RP0
L_94:
L_92:
L_90:
L_88:
    LDI16 RP0,0
L_86:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_7472616E73666572:
; C game.h:11  uint8_t transfer(uint8_t src,uint8_t row,uint8_t dst);
    LDI16 RP1,11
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
L_101:
L_103:
; C game.c:27  uint8_t c,n=1,i,b; uint16_t a=0,d=0;
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+4],R0
L_104:
L_105:
L_106:
    LDI16 RP0,0x0000
    STXI16 [RP3+7],RP0
L_107:
    LDI16 RP0,0x0000
    STXI16 [RP3+9],RP0
L_108:
; C game.c:28  if(src==dst || dst==7 || dst==8 || dst>12) return 0;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDXI R2,[RP3+2]
    LDI R3,0
    CMP16 RP0,RP1
    BEQ L_115
; relaxed conditional jump
    LDXI R0,[RP3+2]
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
    JR L_116
L_115:
    LDI16 RP0,1
L_116:
    OR R0,R1
    BNE L_113
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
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
    LDI16 RP0,1
L_114:
    OR R0,R1
    BNE L_111
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_112
L_111:
    LDI16 RP0,1
L_112:
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_109:
; C game.c:29  if(src<7) { if(row<hidden[src] || row>=count[src]) return 0; a=(uint16_t)src*52+row; c=cards[a]; n=count[src]-row; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_117
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_122
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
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
    JR L_123
L_122:
    LDI16 RP0,1
L_123:
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_120:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    STXI16 [RP3+7],RP0
    LDI16 RP0,c_6361726473
    LDXI16 RP1,[RP3+7]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+4],R0
L_119:
    JMP L_118
L_117:
; C game.c:30  else if(src==8) { if(!nw) return 0; c=waste[nw-1]; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_124
; relaxed conditional jump
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_127:
    LDI16 RP0,c_7761737465
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
L_126:
    JMP L_125
L_124:
; C game.c:31  else if(src>=9 && src<=12) { if(!foundation[src-9]) return 0; c=(src-9)*13+foundation[src-9]-1; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLT L_131
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_132
L_131:
    LDI16 RP0,0
L_132:
    OR R0,R1
    BEQ L_129
; relaxed conditional jump
    LDI16 RP0,c_666F756E646174696F6E
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_134
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_134:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    LDI16 RP1,0x000D
    CALL __mul
    PUSH16 RP0
    LDI16 RP0,c_666F756E646174696F6E
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    DEC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_133:
    JR L_130
L_129:
; C game.c:32  else return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_130:
L_125:
L_118:
; C game.c:33  if(dst<7) { d=(uint16_t)dst*52+count[dst]; if(count[dst]) { b=cards[d-1]; if(rank(b)!=rank(c)+1 || red(b)==red(c)) retur
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_136
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_139
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI16 RP0,[RP3+9]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_rank_48
    ADJSP +2
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_rank_48
    ADJSP +2
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_144
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_red_50
    ADJSP +2
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_red_50
    ADJSP +2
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
    JR L_145
L_144:
    LDI16 RP0,1
L_145:
    OR R0,R1
    BEQ L_142
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_142:
L_141:
    JR L_140
L_139:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_rank_48
    ADJSP +2
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BEQ L_146
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_146:
L_140:
; C game.c:34  save(); if(src==8) points(5); if(src>=9) penalty(15);
    CALL fn_save_44
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_148
; relaxed conditional jump
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL fn_points_45
    ADJSP +2
L_148:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLT L_150
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    PUSH16 RP0
    CALL fn_penalty_46
    ADJSP +2
L_150:
; C game.c:35  if(src<7) { for(i=0;i<n;++i) cards[d+i]=cards[a+i]; } else cards[d]=c; count[dst]+=n;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_152
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JR L_159
L_156:
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI16 RP0,[RP3+9]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI16 RP0,[RP3+7]
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_157:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_159:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_156
; relaxed conditional jump
L_158:
L_155:
L_154:
    JR L_153
L_152:
    LDI16 RP0,c_6361726473
    LDXI16 RP1,[RP3+9]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_153:
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_138:
    JMP L_137
L_136:
; C game.c:36  } else { if(n!=1 || suit(c)!=dst-9 || rank(c)!=foundation[dst-9]) return 0; save(); points(10); ++foundation[dst-9]; }
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_165
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_suit_49
    ADJSP +2
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_166
L_165:
    LDI16 RP0,1
L_166:
    OR R0,R1
    BNE L_163
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_rank_48
    ADJSP +2
    PUSH16 RP0
    LDI16 RP0,c_666F756E646174696F6E
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_164
L_163:
    LDI16 RP0,1
L_164:
    OR R0,R1
    BEQ L_161
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_100
L_161:
    CALL fn_save_44
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    CALL fn_points_45
    ADJSP +2
    LDI16 RP0,c_666F756E646174696F6E
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_160:
L_137:
; C game.c:37  if(src<7) { count[src]=row; if(hidden[src] && hidden[src]==row) { --hidden[src]; points(5); } } else if(src==8) --nw; el
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_167
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_172
; relaxed conditional jump
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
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
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL fn_points_45
    ADJSP +2
L_174:
L_170:
L_169:
    JR L_168
L_167:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_175
; relaxed conditional jump
    LD R0,[c_6E77]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [c_6E77+0],R0
    JR L_176
L_175:
    LDI16 RP0,c_666F756E646174696F6E
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_176:
L_168:
; C game.c:38  ++moves; game_dirty|=(uint16_t)1<<src; game_dirty|=(uint16_t)1<<dst; return 1;
    LD16 RP0,[c_6D6F766573]
    INC16 RP0
    ST16 [c_6D6F766573+0],RP0
    LD16 RP0,[c_67616D655F6469727479]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+0]
    LDI R3,0
    ANDI R2,15
    BEQ L_178
L_177:
    SHL R0
    RCL R1
    DEC R2
    BNE L_177
L_178:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    ST16 [c_67616D655F6469727479+0],RP0
    LD16 RP0,[c_67616D655F6469727479]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+2]
    LDI R3,0
    ANDI R2,15
    BEQ L_180
L_179:
    SHL R0
    RCL R1
    DEC R2
    BNE L_179
L_180:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    ST16 [c_67616D655F6469727479+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_100
L_102:
    LDI16 RP0,0
L_100:
    LDI16 RP1,11
    ADD16 RP3,RP1
    RET

c_776F6E:
; C game.h:12  uint8_t won(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_182:
; C game.c:40  uint8_t won(void) { return foundation[0]+foundation[1]+foundation[2]+foundation[3]==52; }
    LDI16 RP0,c_666F756E646174696F6E
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_666F756E646174696F6E
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_666F756E646174696F6E
    INC16 RP0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_666F756E646174696F6E
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0034
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    JR L_181
L_183:
    LDI16 RP0,0
L_181:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6175746F5F666F756E646174696F6E:
; C game.h:13  uint8_t auto_foundation(uint8_t src, uint8_t row);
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
L_185:
L_187:
; C game.c:44  if(src<7) { if(!count[src] || row!=count[src]-1 || row<hidden[src]) return 0; c=cards[(uint16_t)src*52+row]; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_188
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_195
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_196
L_195:
    LDI16 RP0,1
L_196:
    OR R0,R1
    BNE L_193
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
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
    JR L_194
L_193:
    LDI16 RP0,1
L_194:
    OR R0,R1
    BEQ L_191
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_184
L_191:
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
L_190:
    JR L_189
L_188:
; C game.c:45  else if(src==8 && nw) c=waste[nw-1]; else return 0;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_199
; relaxed conditional jump
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_200
L_199:
    LDI16 RP0,0
L_200:
    OR R0,R1
    BEQ L_197
; relaxed conditional jump
    LDI16 RP0,c_7761737465
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+2],R0
    JR L_198
L_197:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_184
L_198:
L_189:
; C game.c:46  return transfer(src,row,9+suit(c));
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_suit_49
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL c_7472616E73666572
    ADJSP +6
    LDI R1,0
    JR L_184
L_186:
    LDI16 RP0,0
L_184:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_6175746F5F73616665:
; C game.h:14  uint8_t auto_safe(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_202:
L_204:
L_205:
L_206:
L_207:
L_208:
L_209:
; C game.c:49  uint8_t i,c,r,s,j,ok,total=0,changed=1;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_210:
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+7],R0
L_211:
; C game.c:50  while(changed) { changed=0;
    JMP L_216
L_213:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+7],R0
; C game.c:51  for(i=0;i<8;++i) {
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JMP L_222
L_219:
; C game.c:52  if(i==7) { if(!nw) continue; c=waste[nw-1]; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_224
; relaxed conditional jump
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_227
; relaxed conditional jump
    JMP L_220
L_227:
    LDI16 RP0,c_7761737465
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
L_226:
    JR L_225
L_224:
; C game.c:53  else { if(!count[i]) continue; c=cards[(uint16_t)i*52+count[i]-1]; }
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_230
; relaxed conditional jump
    JMP L_220
L_230:
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+1],R0
L_229:
L_225:
; C game.c:54  r=rank(c); s=suit(c); ok=1;
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_rank_48
    ADJSP +2
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_suit_49
    ADJSP +2
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+5],R0
; C game.c:55  if(r>1) { for(j=0;j<4;++j) { if((j&1)!=(s&1) && foundation[j]<r) ok=0; } }
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BGT +3
    JMP L_232
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_239
L_236:
    LDXI R0,[RP3+4]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_243
; relaxed conditional jump
    LDI16 RP0,c_666F756E646174696F6E
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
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
    JR L_244
L_243:
    LDI16 RP0,0
L_244:
    OR R0,R1
    BEQ L_241
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_241:
L_240:
L_237:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_239:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE +3
    JMP L_236
L_238:
L_235:
L_234:
L_232:
; C game.c:56  if(ok) { if(i==7) ok=auto_foundation(8,0); else ok=auto_foundation(i,count[i]-1); if(ok) { ++total; changed=1; } }
    LDXI R0,[RP3+5]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_245
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_248
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_6175746F5F666F756E646174696F6E
    ADJSP +4
    LDI R1,0
    STXI [RP3+5],R0
    JR L_249
L_248:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_6175746F5F666F756E646174696F6E
    ADJSP +4
    LDI R1,0
    STXI [RP3+5],R0
L_249:
    LDXI R0,[RP3+5]
    LDI R1,0
    OR R0,R1
    BEQ L_250
; relaxed conditional jump
    LDXI R0,[RP3+6]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+6],R0
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+7],R0
L_252:
L_250:
L_247:
L_245:
L_223:
L_220:
; C game.c:51  for(i=0;i<8;++i) {
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_222:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_219
L_221:
L_218:
L_217:
L_214:
L_216:
; C game.c:50  while(changed) { changed=0;
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_213
L_215:
L_212:
; C game.c:59  return total;
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    JR L_201
L_203:
    LDI16 RP0,0
L_201:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_history_slot_42:
; C game.c:5  static volatile uint8_t *history_slot(uint8_t slot) { return (volatile uint8_t *)(0xE000 + (uint16_t)(slot & 31)*76); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_254:
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,31
    LDI R1,0
    LDI16 RP1,0x004C
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JR L_253
L_255:
    LDI16 RP0,0
L_253:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_history_bank_43:
; C game.c:6  static uint16_t history_bank(uint8_t slot) { return 24+(slot>>5); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_257:
    LDI16 RP0,0x0018
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JR L_256
L_258:
    LDI16 RP0,0
L_256:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_save_44:
; C game.c:7  static void save(void) { volatile uint8_t *b; uint16_t old=ahn8_bank_current(); uint8_t i,j,k=0; if(ahn8_bank_select(his
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_260:
L_262:
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+2],RP0
L_263:
L_264:
L_265:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+6],R0
L_266:
    LD R0,[g_head_494]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_history_bank_43
    ADJSP +2
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    OR R0,R1
    BEQ L_267
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_depth_495+0],R0
    LDI16 RP0,0
    JMP L_259
L_269:
L_267:
    LD R0,[g_head_494]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_history_slot_42
    ADJSP +2
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_274
L_271:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_275:
L_272:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_274:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_271
L_273:
L_270:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LD R0,[c_6E73]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_280
L_277:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_666F756E646174696F6E
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_278:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_280:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_277
; relaxed conditional jump
L_279:
L_276:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LD16 RP0,[c_6D6F766573]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LD16 RP0,[c_6D6F766573]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_285
L_282:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JR L_290
L_287:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_6361726473
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0034
    CALL __mul
    LDXI R2,[RP3+5]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_288:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_290:
    LDXI R0,[RP3+5]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_287
; relaxed conditional jump
L_289:
L_286:
L_283:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_285:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE +3
    JMP L_282
L_284:
L_281:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_295
L_292:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_73746F636B
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_293:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_295:
    LDXI R0,[RP3+4]
    LDI R1,0
    LD R2,[c_6E73]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_292
; relaxed conditional jump
L_294:
L_291:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    JR L_300
L_297:
    LDXI16 RP0,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_7761737465
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_298:
    LDXI R0,[RP3+4]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+4],R0
L_300:
    LDXI R0,[RP3+4]
    LDI R1,0
    LD R2,[c_6E77]
    LDI R3,0
    CMP16 RP0,RP1
    BLT L_297
; relaxed conditional jump
L_299:
L_296:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    LD R0,[g_head_494]
    LDI R1,0
    INC16 RP0
    ANDI R0,127
    LDI R1,0
    LDI R1,0
    ST [g_head_494+0],R0
    LD R0,[g_depth_495]
    LDI R1,0
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    BGE L_301
; relaxed conditional jump
    LD R0,[g_depth_495]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [g_depth_495+0],R0
L_301:
L_261:
    LDI16 RP0,0
L_259:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_points_45:
; C game.c:9  static void points(uint8_t n) { if(score<=65535-n) score+=n; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_304:
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    LDXI R2,[RP3+0]
    LDI R3,0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHI L_306
; relaxed conditional jump
    LD16 RP0,[c_73636F7265]
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
L_306:
L_305:
    LDI16 RP0,0
L_303:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_penalty_46:
; C game.c:10  static void penalty(uint8_t n) { if(score>=n) score-=n; else score=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_309:
    LD16 RP0,[c_73636F7265]
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BLO L_311
; relaxed conditional jump
    LD16 RP0,[c_73636F7265]
    LDXI R2,[RP3+0]
    LDI R3,0
    SUB16 RP0,RP1
    ST16 [c_73636F7265+0],RP0
    JR L_312
L_311:
    LDI16 RP0,0x0000
    ST16 [c_73636F7265+0],RP0
L_312:
L_310:
    LDI16 RP0,0
L_308:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_next_47:
; C game.c:13  static uint16_t next(void) { rng ^= rng<<7; rng ^= rng>>9; rng ^= rng<<8; return rng; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_314:
    LD16 RP0,[g_rng_548]
    PUSH16 RP0
    LD16 RP0,[g_rng_548]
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
    ST16 [g_rng_548+0],RP0
    LD16 RP0,[g_rng_548]
    PUSH16 RP0
    LD16 RP0,[g_rng_548]
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    ST16 [g_rng_548+0],RP0
    LD16 RP0,[g_rng_548]
    PUSH16 RP0
    LD16 RP0,[g_rng_548]
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    XOR R0,R2
    XOR R1,R3
    ST16 [g_rng_548+0],RP0
    LD16 RP0,[g_rng_548]
    JR L_313
L_315:
    LDI16 RP0,0
L_313:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_rank_48:
; C game.c:14  static uint8_t rank(uint8_t c) { return c%13; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_317:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000D
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    JR L_316
L_318:
    LDI16 RP0,0
L_316:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_suit_49:
; C game.c:15  static uint8_t suit(uint8_t c) { return c/13; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_320:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000D
    CALL __sdiv
    LDI R1,0
    JR L_319
L_321:
    LDI16 RP0,0
L_319:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_red_50:
; C game.c:16  static uint8_t red(uint8_t c) { return suit(c)&1; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_323:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_suit_49
    ADJSP +2
    ANDI R0,1
    LDI R1,0
    LDI R1,0
    JR L_322
L_324:
    LDI16 RP0,0
L_322:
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
