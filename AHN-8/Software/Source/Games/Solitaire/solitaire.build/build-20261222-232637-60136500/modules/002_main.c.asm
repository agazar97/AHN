; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F6D696C6C6973
.extern c_756E646F
.extern c_6465616C
.extern c_647261775F73746F636B
.extern c_7472616E73666572
.extern c_776F6E
.extern c_6175746F5F666F756E646174696F6E
.extern c_6175746F5F73616665
.extern c_6766785F696E6974
.extern c_6766785F626567696E
.extern c_6766785F74657874
.extern c_6766785F70726573656E74
.extern c_6766785F636C6561725F726567696F6E
.extern c_6766785F70726573656E745F726567696F6E
.extern c_6766785F63617264
.extern c_6766785F73756974
.extern c_6D757369635F696E6974
.extern c_6D757369635F7265736574
.extern c_6D757369635F746F67676C65
.extern c_6D757369635F766963746F7279
.extern c_6D757369635F73746F70
.extern c_6B65795F6972715F706F70
.global c_6D61696E
.extern c_6361726473
.extern c_636F756E74
.extern c_68696464656E
.extern c_7761737465
.extern c_6E73
.extern c_6E77
.extern c_666F756E646174696F6E
.extern c_6D6F766573
.extern c_73636F7265
.extern c_67616D655F6469727479
.section .bss
g_focus_0:
.space 1
g_row_1:
.space 1
g_source_2:
.space 1
g_source_row_3:
.space 1
g_seed_4:
.space 2
g_notice_6:
.space 1
g_column_7:
.space 1
g_pile_height_8:
.space 13
g_last_ms_21:
.space 2
g_elapsed_23:
.space 2
g_remainder_25:
.space 2
g_stats_27:
.space 39
.section .text
__module_init:
; C main.c:6  static uint8_t focus=7,row=0,source=255,source_row=0;
    LDI16 RP0,0x0007
    LDI R1,0
    ST [g_focus_0+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_row_1+0],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_source_row_3+0],R0
; C main.c:7  static uint16_t seed=1;
    LDI16 RP0,0x0001
    ST16 [g_seed_4+0],RP0
; C main.c:8  static uint8_t notice=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_notice_6+0],R0
; C main.c:9  static uint8_t column=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_column_7+0],R0
; C main.c:12  static char stats[39]="SCORE 00000  MOVES 00000  TIME 00000 S";
    LDI16 RP0,g_stats_27
    LDI16 RP1,init_0
    LDI16 RP2,39
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    RET

fn_digits_56:
; C main.c:13  static void digits(uint8_t pos,uint16_t n) { uint8_t i; for(i=0;i<5;++i) { stats[pos+4-i]=48+n%10; n/=10; } }
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+1],RP0
L_3:
L_5:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JR L_10
L_7:
    LDI16 RP0,g_stats_27
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDXI R2,[RP3+3]
    LDI R3,0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x000A
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x000A
    CALL __udiv
    STXI16 [RP3+1],RP0
L_11:
L_8:
    LDXI R0,[RP3+3]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
L_10:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BLT L_7
; relaxed conditional jump
L_9:
L_6:
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_stats_draw_57:
; C main.c:14  static void stats_draw(void) { digits(6,score); digits(19,moves); digits(31,elapsed); gfx_text(0,1,0,stats); }
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_13:
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    CALL fn_digits_56
    ADJSP +4
    LDI16 RP0,0x0013
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_6D6F766573]
    PUSH16 RP0
    CALL fn_digits_56
    ADJSP +4
    LDI16 RP0,0x001F
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[g_elapsed_23]
    PUSH16 RP0
    CALL fn_digits_56
    ADJSP +4
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_stats_27
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_clock_reset_58:
; C main.c:15  static void clock_reset(void) { last_ms=ahn8_millis(); elapsed=0; remainder=0; }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_16:
    CALL c_61686E385F6D696C6C6973
    ST16 [g_last_ms_21+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_elapsed_23+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_remainder_25+0],RP0
L_17:
    LDI16 RP0,0
L_15:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_clock_poll_59:
; C main.c:16  static void clock_poll(void) { uint16_t now=ahn8_millis(),delta,old=elapsed; delta=now-last_ms; if(delta<100) return; la
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_19:
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+0],RP0
L_21:
L_22:
    LD16 RP0,[g_elapsed_23]
    STXI16 [RP3+4],RP0
L_23:
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[g_last_ms_21]
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    BHS L_24
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_18
L_24:
    LDXI16 RP0,[RP3+0]
    ST16 [g_last_ms_21+0],RP0
    CALL c_776F6E
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_18
L_26:
    JR L_32
L_29:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x03E8
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
    LD16 RP0,[g_elapsed_23]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BHS L_34
; relaxed conditional jump
    LD16 RP0,[g_elapsed_23]
    INC16 RP0
    ST16 [g_elapsed_23+0],RP0
L_34:
L_33:
L_30:
L_32:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x03E8
    CMP16 RP0,RP1
    BHS L_29
; relaxed conditional jump
L_31:
L_28:
    LD16 RP0,[g_remainder_25]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    ST16 [g_remainder_25+0],RP0
    LD16 RP0,[g_remainder_25]
    LDI16 RP1,0x03E8
    CMP16 RP0,RP1
    BLO L_36
; relaxed conditional jump
    LD16 RP0,[g_remainder_25]
    LDI16 RP1,0x03E8
    SUB16 RP0,RP1
    ST16 [g_remainder_25+0],RP0
    LD16 RP0,[g_elapsed_23]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BHS L_39
; relaxed conditional jump
    LD16 RP0,[g_elapsed_23]
    INC16 RP0
    ST16 [g_elapsed_23+0],RP0
L_39:
L_38:
L_36:
    LDXI16 RP0,[RP3+4]
    LD16 RP1,[g_elapsed_23]
    CMP16 RP0,RP1
    BEQ L_41
; relaxed conditional jump
    LDI16 RP0,0x001F
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[g_elapsed_23]
    PUSH16 RP0
    CALL fn_digits_56
    ADJSP +4
    LDI16 RP0,0x001F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_stats_27
    LDI16 RP1,0x001F
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    LDI16 RP0,0x001F
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F70726573656E745F726567696F6E
    ADJSP +8
L_43:
L_41:
L_20:
    LDI16 RP0,0
L_18:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_marked_60:
; C main.c:18  static uint8_t marked(uint8_t p,uint8_t r) { return (focus==p && row==r)||(source==p && source_row==r); }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_45:
    LD R0,[g_focus_0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    LD R0,[g_row_1]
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
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
    OR R0,R1
    BNE L_47
; relaxed conditional jump
    LD R0,[g_source_2]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_51
; relaxed conditional jump
    LD R0,[g_source_row_3]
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
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_48
L_47:
    LDI16 RP0,1
L_48:
    LDI R1,0
    JR L_44
L_46:
    LDI16 RP0,0
L_44:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_pile_61:
; C main.c:19  static uint8_t pile(uint8_t i) { uint8_t j,y,c,x;
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_54:
L_56:
L_57:
L_58:
L_59:
; C main.c:20  if(i<7) { x=1+i*5; y=9; if(!count[i]) gfx_card(x,9,255,marked(i,0),1); for(j=0;j<count[i];++j) { y=9+j; if(count[i]>17) 
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_60
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+4],R0
    LDI16 RP0,0x0009
    LDI R1,0
    STXI [RP3+2],R0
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
    BEQ L_63
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_marked_60
    ADJSP +4
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F63617264
    ADJSP +10
L_63:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_69
L_66:
    LDI16 RP0,0x0009
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_636F756E74
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    BGT +3
    JMP L_71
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
    BGE L_74
; relaxed conditional jump
    LDI16 RP0,0x0009
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    TEST R1,R1
    BPL L_76
    LDI16 RP1,1
    ADD16 RP0,RP1
L_76:
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
    JR L_75
L_74:
    LDI16 RP0,0x0009
    PUSH16 RP0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    TEST R1,R1
    BPL L_77
    LDI16 RP1,1
    ADD16 RP0,RP1
L_77:
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_68696464656E
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+2],R0
L_75:
L_73:
L_71:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BLE L_78
; relaxed conditional jump
    LDI16 RP0,0x0019
    LDI R1,0
    STXI [RP3+2],R0
L_78:
    LDI16 RP0,0x00FE
    LDI R1,0
    STXI [RP3+3],R0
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
    BLT L_80
; relaxed conditional jump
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
    STXI [RP3+3],R0
L_80:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_marked_60
    ADJSP +4
    LDI R1,0
    PUSH16 RP0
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
    BNE L_82
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_83
L_82:
    LDI16 RP0,0
L_83:
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F63617264
    ADJSP +10
L_70:
L_67:
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_69:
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
    BGE +3
    JMP L_66
L_68:
L_65:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BGE L_84
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0006
    SUB16 RP0,RP1
    JR L_85
L_84:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
L_85:
    LDI R1,0
    JMP L_53
L_62:
    JMP L_61
L_60:
; C main.c:21  else if(i==7) gfx_card(1,3,ns?254:255,marked(7,0),1);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_86
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6E73]
    LDI R1,0
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    LDI16 RP0,0x00FE
    JR L_89
L_88:
    LDI16 RP0,0x00FF
L_89:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_marked_60
    ADJSP +4
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F63617264
    ADJSP +10
    JMP L_87
L_86:
; C main.c:22  else if(i==8) gfx_card(7,3,nw?waste[nw-1]:255,marked(8,0),1);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_90
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    BEQ L_92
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
    JR L_93
L_92:
    LDI16 RP0,0x00FF
L_93:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_marked_60
    ADJSP +4
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F63617264
    ADJSP +10
    JMP L_91
L_90:
; C main.c:23  else { c=255; if(foundation[i-9]) c=(i-9)*13+foundation[i-9]-1; gfx_card(17+(i-9)*5,3,c,marked(i,0),1); }
    LDI16 RP0,0x00FF
    LDI R1,0
    STXI [RP3+3],R0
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
    BEQ L_95
; relaxed conditional jump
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
L_95:
    LDI16 RP0,0x0011
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_marked_60
    ADJSP +4
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F63617264
    ADJSP +10
L_94:
L_91:
L_87:
L_61:
; C main.c:24  return 3;
    LDI16 RP0,0x0003
    LDI R1,0
    JR L_53
L_55:
    LDI16 RP0,0
L_53:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_status_62:
; C main.c:26  static void status(void) { if(won()) gfx_text(0,27,0,"YOU WIN! F2 NEW GAME"); else if(notice==1) gfx_text(0,27,0,"NO LEG
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_98:
    CALL c_776F6E
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JMP L_101
L_100:
    LD R0,[g_notice_6]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JMP L_103
L_102:
    LD R0,[g_notice_6]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_104
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JMP L_105
L_104:
    LD R0,[g_notice_6]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_106
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JMP L_107
L_106:
    LD R0,[g_notice_6]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_108
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JMP L_109
L_108:
    LD R0,[g_notice_6]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_110
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JR L_111
L_110:
    LD R0,[g_source_2]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BEQ L_112
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    JR L_113
L_112:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
L_113:
L_111:
L_109:
L_107:
L_105:
L_103:
L_101:
L_99:
    LDI16 RP0,0
L_97:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_render_63:
; C main.c:27  static void render(void) { uint8_t i; gfx_begin(); gfx_text(0,0,0," AHN SOLITAIRE 0.5.7 / KLONDIKE"); stats_draw(); for(
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_115:
L_117:
    CALL c_6766785F626567696E
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    CALL fn_stats_draw_57
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_122
L_119:
    LDI16 RP0,g_pile_height_8
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_pile_61
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_120:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_122:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BLT L_119
; relaxed conditional jump
L_121:
L_118:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_127
L_124:
    LDI16 RP0,0x0012
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F73756974
    ADJSP +6
L_125:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_127:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT L_124
; relaxed conditional jump
L_126:
L_123:
    CALL fn_status_62
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
    CALL c_6766785F70726573656E74
    LDI16 RP0,0x0000
    ST16 [c_67616D655F6469727479+0],RP0
L_116:
    LDI16 RP0,0
L_114:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_refresh_pile_64:
; C main.c:29  static void refresh_pile(uint8_t i) {
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_129:
L_131:
L_132:
L_133:
; C main.c:30  uint8_t x,y,h,old=pile_height[i];
    LDI16 RP0,g_pile_height_8
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
L_134:
; C main.c:31  if(i<7) { x=1+i*5; y=9; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_135
; relaxed conditional jump
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,0x0009
    LDI R1,0
    STXI [RP3+2],R0
L_137:
    JR L_136
L_135:
; C main.c:32  else { y=3; if(i==7) x=1; else if(i==8) x=7; else x=17+(i-9)*5; }
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+2],R0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_139
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+1],R0
    JR L_140
L_139:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_141
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    STXI [RP3+1],R0
    JR L_142
L_141:
    LDI16 RP0,0x0011
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0009
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+1],R0
L_142:
L_140:
L_138:
L_136:
; C main.c:33  gfx_clear_region(x,y,4,old);
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F636C6561725F726567696F6E
    ADJSP +8
; C main.c:34  h=pile(i); pile_height[i]=h;
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_pile_61
    ADJSP +2
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,g_pile_height_8
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C main.c:35  if(h<old) h=old;
    LDXI R0,[RP3+3]
    LDI R1,0
    LDXI R2,[RP3+4]
    LDI R3,0
    CMP16 RP0,RP1
    BGE L_143
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
L_143:
; C main.c:36  gfx_present_region(x,y,4,h);
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F70726573656E745F726567696F6E
    ADJSP +8
L_130:
    LDI16 RP0,0
L_128:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_refresh_65:
; C main.c:38  static void refresh(uint8_t of,uint8_t orow,uint8_t os,uint8_t osrow,uint8_t on) {
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+8]
    STXI [RP3+1],R0
    LDS16 RP0,[SP+6]
    STXI [RP3+2],R0
    LDS16 RP0,[SP+4]
    STXI [RP3+3],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+4],R0
L_146:
L_148:
; C main.c:39  uint8_t i; uint16_t bit=1,changed=game_dirty,dirty=changed;
    LDI16 RP0,0x0001
    STXI16 [RP3+6],RP0
L_149:
    LD16 RP0,[c_67616D655F6469727479]
    STXI16 [RP3+8],RP0
L_150:
    LDXI16 RP0,[RP3+8]
    STXI16 [RP3+10],RP0
L_151:
; C main.c:40  game_dirty=0;
    LDI16 RP0,0x0000
    ST16 [c_67616D655F6469727479+0],RP0
; C main.c:42  if(of!=focus || orow!=row) { dirty|=(uint16_t)1<<of; dirty|=(uint16_t)1<<focus; }
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[g_focus_0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_154
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LD R2,[g_row_1]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_155
L_154:
    LDI16 RP0,1
L_155:
    OR R0,R1
    BEQ L_152
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+0]
    LDI R3,0
    ANDI R2,15
    BEQ L_158
L_157:
    SHL R0
    RCL R1
    DEC R2
    BNE L_157
L_158:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LD R2,[g_focus_0]
    LDI R3,0
    ANDI R2,15
    BEQ L_160
L_159:
    SHL R0
    RCL R1
    DEC R2
    BNE L_159
L_160:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+10],RP0
L_156:
L_152:
; C main.c:43  if(os!=source || osrow!=source_row) {
    LDXI R0,[RP3+2]
    LDI R1,0
    LD R2,[g_source_2]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_163
; relaxed conditional jump
    LDXI R0,[RP3+3]
    LDI R1,0
    LD R2,[g_source_row_3]
    LDI R3,0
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
; C main.c:44  if(os<13) dirty|=(uint16_t)1<<os;
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BGE L_166
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+2]
    LDI R3,0
    ANDI R2,15
    BEQ L_169
L_168:
    SHL R0
    RCL R1
    DEC R2
    BNE L_168
L_169:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+10],RP0
L_166:
; C main.c:45  if(source<13) dirty|=(uint16_t)1<<source;
    LD R0,[g_source_2]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BGE L_170
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,0x0001
    LD R2,[g_source_2]
    LDI R3,0
    ANDI R2,15
    BEQ L_173
L_172:
    SHL R0
    RCL R1
    DEC R2
    BNE L_172
L_173:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    STXI16 [RP3+10],RP0
L_170:
L_165:
L_161:
; C main.c:47  for(i=0;i<13;++i) { if(dirty&bit) refresh_pile(i); bit<<=1; }
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
    JR L_178
L_175:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+6]
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_180
; relaxed conditional jump
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_refresh_pile_64
    ADJSP +2
L_180:
    LDXI16 RP0,[RP3+6]
    SHL R0
    RCL R1
    STXI16 [RP3+6],RP0
L_179:
L_176:
    LDXI R0,[RP3+5]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
L_178:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BLT L_175
; relaxed conditional jump
L_177:
L_174:
; C main.c:48  if(changed) {
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BNE +3
    JMP L_182
; C main.c:50  digits(6,score); digits(19,moves); gfx_text(6,1,0,stats+6);
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_73636F7265]
    PUSH16 RP0
    CALL fn_digits_56
    ADJSP +4
    LDI16 RP0,0x0013
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_6D6F766573]
    PUSH16 RP0
    CALL fn_digits_56
    ADJSP +4
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_stats_27
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6766785F74657874
    ADJSP +8
; C main.c:51  gfx_present_region(6,1,18,1);
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F70726573656E745F726567696F6E
    ADJSP +8
L_184:
L_182:
; C main.c:53  if(on!=notice || os!=source || changed) {
    LDXI R0,[RP3+4]
    LDI R1,0
    LD R2,[g_notice_6]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_189
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LD R2,[g_source_2]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_190
L_189:
    LDI16 RP0,1
L_190:
    OR R0,R1
    BNE L_187
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_188
L_187:
    LDI16 RP0,1
L_188:
    OR R0,R1
    BEQ L_185
; relaxed conditional jump
; C main.c:54  gfx_clear_region(0,27,40,1); status(); gfx_present_region(0,27,40,1);
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F636C6561725F726567696F6E
    ADJSP +8
    CALL fn_status_62
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0028
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6766785F70726573656E745F726567696F6E
    ADJSP +8
L_191:
L_185:
L_147:
    LDI16 RP0,0
L_145:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_setrow_66:
; C main.c:57  static void setrow(void) { row=0; if(focus<7) { column=focus; if(count[focus]) row=count[focus]-1; } }
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_193:
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_row_1+0],R0
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_195
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    LDI R1,0
    ST [g_column_7+0],R0
    LDI16 RP0,c_636F756E74
    LD R2,[g_focus_0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_198
; relaxed conditional jump
    LDI16 RP0,c_636F756E74
    LD R2,[g_focus_0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [g_row_1+0],R0
L_198:
L_197:
L_195:
L_194:
    LDI16 RP0,0
L_192:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_horizontal_67:
; C main.c:58  static void horizontal(uint8_t right) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_201:
; C main.c:59  if(focus<7) { if(right) { if(focus<6) ++focus; } else if(focus) --focus; }
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_203
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_206
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BGE L_209
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [g_focus_0+0],R0
L_209:
L_208:
    JR L_207
L_206:
    LD R0,[g_focus_0]
    LDI R1,0
    OR R0,R1
    BEQ L_211
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [g_focus_0+0],R0
L_211:
L_207:
L_205:
    JR L_204
L_203:
; C main.c:60  else { if(right) { if(focus<12) ++focus; } else if(focus>7) --focus; }
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_214
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BGE L_217
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [g_focus_0+0],R0
L_217:
L_216:
    JR L_215
L_214:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLE L_219
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [g_focus_0+0],R0
L_219:
L_215:
L_213:
L_204:
; C main.c:61  setrow();
    CALL fn_setrow_66
L_202:
    LDI16 RP0,0
L_200:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_vertical_68:
; C main.c:63  static void vertical(uint8_t down) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_222:
; C main.c:64  if(focus<7) {
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BLT +3
    JMP L_224
; C main.c:65  if(down) { if(row+1<count[focus]) ++row; }
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_227
; relaxed conditional jump
    LD R0,[g_row_1]
    LDI R1,0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,c_636F756E74
    LD R2,[g_focus_0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGE L_230
; relaxed conditional jump
    LD R0,[g_row_1]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [g_row_1+0],R0
L_230:
L_229:
    JMP L_228
L_227:
; C main.c:66  else if(source==255 && row>hidden[focus]) --row;
    LD R0,[g_source_2]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BNE L_234
; relaxed conditional jump
    LD R0,[g_row_1]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_68696464656E
    LD R2,[g_focus_0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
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
    JR L_235
L_234:
    LDI16 RP0,0
L_235:
    OR R0,R1
    BEQ L_232
; relaxed conditional jump
    LD R0,[g_row_1]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    ST [g_row_1+0],R0
    JMP L_233
L_232:
; C main.c:67  else { column=focus; if(focus==0) focus=7; else if(focus==1) focus=8; else if(focus<4) focus=9; else focus=focus+6; setr
    LD R0,[g_focus_0]
    LDI R1,0
    LDI R1,0
    ST [g_column_7+0],R0
    LD R0,[g_focus_0]
    LDI R1,0
    OR R0,R1
    BNE L_237
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    ST [g_focus_0+0],R0
    JR L_238
L_237:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_239
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    ST [g_focus_0+0],R0
    JR L_240
L_239:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE L_241
; relaxed conditional jump
    LDI16 RP0,0x0009
    LDI R1,0
    ST [g_focus_0+0],R0
    JR L_242
L_241:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LDI R1,0
    ST [g_focus_0+0],R0
L_242:
L_240:
L_238:
    CALL fn_setrow_66
L_236:
L_233:
L_228:
L_226:
    JMP L_225
L_224:
; C main.c:68  } else if(down) { if(focus==7) focus=0; else if(focus==8) focus=1; else if(focus==9) { focus=3; if(column==2) focus=2; }
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_243
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_246
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_focus_0+0],R0
    JR L_247
L_246:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_248
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_focus_0+0],R0
    JR L_249
L_248:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_250
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    ST [g_focus_0+0],R0
    LD R0,[g_column_7]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_253
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [g_focus_0+0],R0
L_253:
L_252:
    JR L_251
L_250:
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0006
    SUB16 RP0,RP1
    LDI R1,0
    ST [g_focus_0+0],R0
L_251:
L_249:
L_247:
    CALL fn_setrow_66
L_245:
L_243:
L_225:
L_223:
    LDI16 RP0,0
L_221:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:70  int main(void) { uint16_t k; uint8_t ext=0,br=0,of,orow,os,osrow,on,full; ahn8_text_reset(); gfx_init(); deal(seed); clo
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_256:
L_258:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_259:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_260:
L_261:
L_262:
L_263:
L_264:
L_265:
L_266:
    CALL c_61686E385F746578745F7265736574
    CALL c_6766785F696E6974
    LD16 RP0,[g_seed_4]
    PUSH16 RP0
    CALL c_6465616C
    ADJSP +2
    CALL fn_clock_reset_58
    CALL fn_render_63
    CALL c_6D757369635F696E6974
    JMP L_271
L_268:
    CALL c_6B65795F6972715F706F70
    STXI16 [RP3+0],RP0
    CALL fn_clock_poll_59
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFE
    CMP16 RP0,RP1
    BNE L_273
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_269
L_275:
L_273:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_276
; relaxed conditional jump
    LD16 RP0,[g_seed_4]
    INC16 RP0
    ST16 [g_seed_4+0],RP0
    JMP L_269
L_278:
L_276:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_279
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_269
L_281:
L_279:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_282
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_269
L_284:
L_282:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_285
    LD R0,[g_focus_0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+4],R0
    LD R0,[g_row_1]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LD R0,[g_source_2]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
    LD R0,[g_source_row_3]
    LDI R1,0
    LDI R1,0
    STXI [RP3+7],R0
    LD R0,[g_notice_6]
    LDI R1,0
    LDI R1,0
    STXI [RP3+8],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_notice_6+0],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_290
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_291
L_290:
    LDI16 RP0,0
L_291:
    OR R0,R1
    BEQ L_288
; relaxed conditional jump
    JMP L_270
L_288:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_294
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_295
L_294:
    LDI16 RP0,0
L_295:
    OR R0,R1
    BEQ L_292
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+9],R0
    LD16 RP0,[g_seed_4]
    PUSH16 RP0
    CALL c_6465616C
    ADJSP +2
    CALL fn_clock_reset_58
    CALL c_6D757369635F7265736574
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    LDI16 RP0,0x0007
    LDI R1,0
    ST [g_focus_0+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_row_1+0],R0
L_296:
    JMP L_293
L_292:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_299
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_300
L_299:
    LDI16 RP0,0
L_300:
    OR R0,R1
    BEQ L_297
; relaxed conditional jump
    CALL c_6D757369635F746F67676C65
    JMP L_298
L_297:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_303
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_304
L_303:
    LDI16 RP0,0
L_304:
    OR R0,R1
    BEQ L_301
; relaxed conditional jump
    CALL c_756E646F
    OR R0,R1
    BEQ L_306
; relaxed conditional jump
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    CALL fn_setrow_66
    LDI16 RP0,0x0004
    LDI R1,0
    ST [g_notice_6+0],R0
L_308:
    JR L_307
L_306:
    LDI16 RP0,0x0005
    LDI R1,0
    ST [g_notice_6+0],R0
L_307:
L_305:
    JMP L_302
L_301:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_311
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_312
L_311:
    LDI16 RP0,0
L_312:
    OR R0,R1
    BEQ L_309
; relaxed conditional jump
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    JMP L_310
L_309:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_315
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0029
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_316
L_315:
    LDI16 RP0,0
L_316:
    OR R0,R1
    BEQ L_313
; relaxed conditional jump
    CALL c_647261775F73746F636B
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    CALL fn_setrow_66
L_317:
    JMP L_314
L_313:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_320
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_321
L_320:
    LDI16 RP0,0
L_321:
    OR R0,R1
    BEQ L_318
; relaxed conditional jump
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    LD R0,[g_focus_0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[g_row_1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6175746F5F666F756E646174696F6E
    ADJSP +4
    OR R0,R1
    BEQ L_323
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [g_notice_6+0],R0
    JR L_324
L_323:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_notice_6+0],R0
L_324:
    CALL fn_setrow_66
L_322:
    JMP L_319
L_318:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_327
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_328
L_327:
    LDI16 RP0,0
L_328:
    OR R0,R1
    BEQ L_325
; relaxed conditional jump
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    CALL c_6175746F5F73616665
    OR R0,R1
    BEQ L_330
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [g_notice_6+0],R0
    JR L_331
L_330:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_notice_6+0],R0
L_331:
    CALL fn_setrow_66
L_329:
    JMP L_326
L_325:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_334
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_335
L_334:
    LDI16 RP0,0
L_335:
    OR R0,R1
    BEQ L_332
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    ST [g_focus_0+0],R0
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BNE L_337
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_focus_0+0],R0
L_337:
    CALL fn_setrow_66
L_336:
    JMP L_333
L_332:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_341
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x006B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_342
L_341:
    LDI16 RP0,0
L_342:
    OR R0,R1
    BEQ L_339
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_horizontal_67
    ADJSP +2
    JMP L_340
L_339:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_345
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0074
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_346
L_345:
    LDI16 RP0,0
L_346:
    OR R0,R1
    BEQ L_343
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_horizontal_67
    ADJSP +2
    JMP L_344
L_343:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_349
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0075
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_350
L_349:
    LDI16 RP0,0
L_350:
    OR R0,R1
    BEQ L_347
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_vertical_68
    ADJSP +2
    JMP L_348
L_347:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_353
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0072
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_354
L_353:
    LDI16 RP0,0
L_354:
    OR R0,R1
    BEQ L_351
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_vertical_68
    ADJSP +2
    JMP L_352
L_351:
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_357
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_358
L_357:
    LDI16 RP0,0
L_358:
    OR R0,R1
    BNE +3
    JMP L_355
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_360
; relaxed conditional jump
    CALL c_647261775F73746F636B
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
L_362:
    JMP L_361
L_360:
    LD R0,[g_source_2]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BEQ +3
    JMP L_363
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BGE L_372
; relaxed conditional jump
    LDI16 RP0,c_636F756E74
    LD R2,[g_focus_0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_373
L_372:
    LDI16 RP0,0
L_373:
    OR R0,R1
    BNE L_370
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_374
; relaxed conditional jump
    LD R0,[c_6E77]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_375
L_374:
    LDI16 RP0,0
L_375:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_371
L_370:
    LDI16 RP0,1
L_371:
    OR R0,R1
    BNE L_368
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLT L_376
; relaxed conditional jump
    LDI16 RP0,c_666F756E646174696F6E
    PUSH16 RP0
    LD R0,[g_focus_0]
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
    BEQ +2
    INC16 RP0
    JR L_377
L_376:
    LDI16 RP0,0
L_377:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_369
L_368:
    LDI16 RP0,1
L_369:
    OR R0,R1
    BEQ L_366
; relaxed conditional jump
    LD R0,[g_focus_0]
    LDI R1,0
    LDI R1,0
    ST [g_source_2+0],R0
    LD R0,[g_row_1]
    LDI R1,0
    LDI R1,0
    ST [g_source_row_3+0],R0
L_378:
L_366:
L_365:
    JR L_364
L_363:
    LD R0,[g_source_2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[g_source_row_3]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[g_focus_0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_7472616E73666572
    ADJSP +6
    OR R0,R1
    BEQ L_380
; relaxed conditional jump
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    CALL fn_setrow_66
L_382:
    JR L_381
L_380:
    LD R0,[g_source_2]
    LDI R1,0
    LD R2,[g_focus_0]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_383
; relaxed conditional jump
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [g_source_2+0],R0
    JR L_384
L_383:
    LDI16 RP0,0x0003
    LDI R1,0
    ST [g_notice_6+0],R0
L_384:
L_381:
L_379:
L_364:
L_361:
L_359:
L_355:
L_352:
L_348:
L_344:
L_340:
L_333:
L_326:
L_319:
L_314:
L_310:
L_302:
L_298:
L_293:
    CALL c_776F6E
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F766963746F7279
    ADJSP +2
    LDXI R0,[RP3+9]
    LDI R1,0
    OR R0,R1
    BEQ L_385
; relaxed conditional jump
    CALL fn_render_63
    JR L_386
L_385:
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_refresh_65
    ADJSP +10
L_386:
L_287:
L_285:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_272:
L_269:
L_271:
    LDI16 RP0,0x0001
    OR R0,R1
    BEQ +3
    JMP L_268
L_270:
L_267:
    CALL c_6D757369635F73746F70
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_255
L_257:
    LDI16 RP0,0
L_255:
    LDI16 RP1,16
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
str_0:
    .byte 89,79,85,32,87,73,78,33,32,70,50,32,78,69,87,32
    .byte 71,65,77,69,0
str_1:
    .byte 78,79,32,76,69,71,65,76,32,70,79,85,78,68,65,84
    .byte 73,79,78,32,77,79,86,69,0
str_2:
    .byte 70,79,85,78,68,65,84,73,79,78,32,77,79,86,69,32
    .byte 67,79,77,80,76,69,84,69,0
str_3:
    .byte 77,79,86,69,32,85,78,68,79,78,69,0
str_4:
    .byte 78,79,32,77,79,86,69,83,32,84,79,32,85,78,68,79
    .byte 0
str_5:
    .byte 73,78,86,65,76,73,68,32,77,79,86,69,32,45,32,84
    .byte 82,89,32,65,78,79,84,72,69,82,32,80,73,76,69,0
str_6:
    .byte 83,69,76,69,67,84,32,68,69,83,84,73,78,65,84,73
    .byte 79,78,32,45,32,69,78,84,69,82,32,84,79,32,77,79
    .byte 86,69,0
str_7:
    .byte 65,82,82,79,87,83,32,83,69,76,69,67,84,32,47,32
    .byte 69,78,84,69,82,32,80,73,67,75,32,79,82,32,68,82
    .byte 65,87,0
str_8:
    .byte 32,65,72,78,32,83,79,76,73,84,65,73,82,69,32,48
    .byte 46,53,46,55,32,47,32,75,76,79,78,68,73,75,69,0
str_9:
    .byte 83,84,75,32,32,32,87,83,84,0
str_10:
    .byte 84,65,66,32,78,69,88,84,32,83,80,65,67,69,32,68
    .byte 82,65,87,32,70,54,32,77,85,83,73,67,32,69,83,67
    .byte 32,67,65,78,67,69,76,0
str_11:
    .byte 70,50,32,78,69,87,32,70,51,32,65,85,84,79,32,70
    .byte 52,32,83,65,70,69,32,70,53,32,85,78,68,79,32,70
    .byte 49,48,32,69,88,73,84,0
init_0:
    .byte 83,67,79,82,69,32,48,48,48,48,48,32,32,77,79,86
    .byte 69,83,32,48,48,48,48,48,32,32,84,73,77,69,32,48
    .byte 48,48,48,48,32,83,0
