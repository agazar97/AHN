; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F746578745F7772697465
.extern c_61686E385F6B6579
.extern c_61686E385F62616E6B5F63757272656E74
.extern c_736F6E675F696E6974
.extern c_736F6E675F6B6579
.extern c_736F6E675F64726177
.extern c_747261636B65725F696E6974
.extern c_747261636B65725F6B6579
.extern c_75695F64726177
.extern c_75695F757064617465
.extern c_73657175656E6365725F7469636B
.extern c_73657175656E6365725F746F67676C65
.extern c_766964656F5F696E6974
.extern c_746578745F6174
.extern c_707574
.extern c_6672616D655F77616974
.extern c_636C6561725F73637265656E
.extern c_73796E74685F696E6974
.extern c_73696C656E6365
.extern c_696E737472756D656E745F696E6974
.extern c_696E737472756D656E745F6B6579
.extern c_696E737472756D656E745F64726177
.extern c_66735F6D6F756E74
.extern c_66735F6C6F61645F61686D
.extern c_66735F6372656174655F61686D
.global c_6D61696E
.global c_66735F6C6F61645F726573756C74
.global c_747261636B65725F62616E6B5F6F726967696E616C
.global c_747261636B65725F62616E6B5F726573756C74
.extern c_6F726465725F636F756E74
.extern c_6F726465725F706F73
.extern c_656469745F7061747465726E
.extern c_706C61795F7061747465726E
.extern c_736F6E675F6D6F6465
.extern c_736F6E675F76696577
.extern c_726F77
.extern c_6368616E6E656C
.extern c_62706D
.extern c_706C6179696E67
.extern c_706C6179726F77
.extern c_696E737472756D656E745F6D6F6465
.extern c_66735F7265706C616365
.extern c_66735F77726974655F726573756C74
.section .bss
g_plan_name_0:
.space 11
c_66735F6C6F61645F726573756C74:
.space 2
c_747261636B65725F62616E6B5F6F726967696E616C:
.space 2
c_747261636B65725F62616E6B5F726573756C74:
.space 2
g_slot_17:
.space 1
g_pending_18:
.space 1
.section .text
__module_init:
; C main.c:11  static uint8_t plan_name[11]={84,69,83,84,32,32,32,32,65,72,77};
    LDI16 RP0,g_plan_name_0
    LDI16 RP1,init_0
    LDI16 RP2,11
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

fn_save_project_67:
; C main.c:15  static void save_project(void) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_3:
; C main.c:16  silence(); fs_write_result=fs_create_ahm(plan_name); fs_replace=0;
    CALL c_73696C656E6365
    LDI16 RP0,g_plan_name_0
    PUSH16 RP0
    CALL c_66735F6372656174655F61686D
    ADJSP +2
    ST16 [c_66735F77726974655F726573756C74+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_66735F7265706C616365+0],R0
; C main.c:17  if(fs_write_result==FS_PLAN_EXISTS) { pending=1; text_at(1,28,"OVERWRITE? Y/N         "); }
    LD16 RP0,[c_66735F77726974655F726573756C74]
    LDI16 RP1,0x7401
    CMP16 RP0,RP1
    BNE L_5
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_pending_18+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_7:
    JR L_6
L_5:
; C main.c:18  else text_at(1,28,fs_write_result==0x7704?"SAVED - CLEANUP ERROR  ":fs_write_result?"SAVE FAILED            ":"SAVE OK  
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_66735F77726974655F726573756C74]
    LDI16 RP1,0x7704
    CMP16 RP0,RP1
    BNE L_8
; relaxed conditional jump
    LDI16 RP0,str_1
    JR L_9
L_8:
    LD16 RP0,[c_66735F77726974655F726573756C74]
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,str_2
    JR L_11
L_10:
    LDI16 RP0,str_3
L_11:
L_9:
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_6:
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_slot_draw_68:
; C main.c:20  static void slot_draw(void) { text_at(1,1,"FILE "); if(!slot) text_at(6,1,"TEST.AHM "); else { text_at(6,1,"SONG0.AHM");
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_13:
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LD R0,[g_slot_17]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JR L_16
L_15:
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0030
    LD R2,[g_slot_17]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    CALL c_707574
    ADJSP +6
L_17:
L_16:
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_slot_next_69:
; C main.c:21  static void slot_next(void) { slot=(slot+1)%10; if(slot) { plan_name[0]=83; plan_name[1]=79; plan_name[2]=78; plan_name[
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_19:
    LD R0,[g_slot_17]
    LDI R1,0
    INC16 RP0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    ST [g_slot_17+0],R0
    LD R0,[g_slot_17]
    LDI R1,0
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,g_plan_name_0
    PUSH16 RP0
    LDI16 RP0,0x0053
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004F
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0047
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0030
    LD R2,[g_slot_17]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_23:
    JR L_22
L_21:
    LDI16 RP0,g_plan_name_0
    PUSH16 RP0
    LDI16 RP0,0x0054
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0045
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0053
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0054
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_plan_name_0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_24:
L_22:
    CALL fn_slot_draw_68
L_20:
    LDI16 RP0,0
L_18:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_load_project_70:
; C main.c:22  static void load_project(void) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_26:
; C main.c:23  silence(); fs_load_result=fs_load_ahm(plan_name);
    CALL c_73696C656E6365
    LDI16 RP0,g_plan_name_0
    PUSH16 RP0
    CALL c_66735F6C6F61645F61686D
    ADJSP +2
    ST16 [c_66735F6C6F61645F726573756C74+0],RP0
; C main.c:24  if(fs_load_result==0x7801) { song_init(); instrument_init(); bpm=120; order_count=1; row=0; channel=0; order_pos=0; edit
    LD16 RP0,[c_66735F6C6F61645F726573756C74]
    LDI16 RP1,0x7801
    CMP16 RP0,RP1
    BNE L_28
; relaxed conditional jump
    CALL c_736F6E675F696E6974
    CALL c_696E737472756D656E745F696E6974
    LDI16 RP0,0x0078
    LDI R1,0
    ST [c_62706D+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6F726465725F636F756E74+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_726F77+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6368616E6E656C+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6F726465725F706F73+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_656469745F7061747465726E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C61795F7061747465726E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C6179726F77+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736F6E675F6D6F6465+0],R0
L_30:
L_28:
; C main.c:25  ui_draw(); slot_draw();
    CALL c_75695F64726177
    CALL fn_slot_draw_68
; C main.c:26  text_at(1,28,fs_load_result==0x7801?"LOAD ERROR - SONG RESET":fs_load_result?"LOAD FAILED            ":"LOAD OK         
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_66735F6C6F61645F726573756C74]
    LDI16 RP1,0x7801
    CMP16 RP0,RP1
    BNE L_31
; relaxed conditional jump
    LDI16 RP0,str_7
    JR L_32
L_31:
    LD16 RP0,[c_66735F6C6F61645F726573756C74]
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDI16 RP0,str_8
    JR L_34
L_33:
    LDI16 RP0,str_9
L_34:
L_32:
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_27:
    LDI16 RP0,0
L_25:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:29  int main(void) { uint16_t k; uint8_t i,br=0,ext=0; tracker_bank_original=ahn8_bank_current(); tracker_bank_result=ahn8_b
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_36:
L_38:
L_39:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_40:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_41:
    CALL c_61686E385F62616E6B5F63757272656E74
    ST16 [c_747261636B65725F62616E6B5F6F726967696E616C+0],RP0
    LDI16 RP0,0x0018
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    ST16 [c_747261636B65725F62616E6B5F726573756C74+0],RP0
    LD16 RP0,[c_747261636B65725F62616E6B5F726573756C74]
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_61686E385F746578745F7772697465
    ADJSP +8
    LDI16 RP0,0x0001
    JMP L_35
L_44:
L_42:
    CALL c_66735F6D6F756E74
    CALL c_747261636B65725F696E6974
    CALL c_766964656F5F696E6974
    CALL c_73796E74685F696E6974
    CALL c_696E737472756D656E745F696E6974
    CALL c_75695F64726177
    CALL fn_slot_draw_68
    CALL c_75695F757064617465
    JMP L_49
L_46:
    CALL c_6672616D655F77616974
    CALL c_73657175656E6365725F7469636B
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    JMP L_55
L_52:
    CALL c_61686E385F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_57
; relaxed conditional jump
    JMP L_54
L_57:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00E0
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+4],R0
    JMP L_60
L_59:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BNE L_61
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+3],R0
    JMP L_62
L_61:
    LDXI R0,[RP3+3]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_64
    LD R0,[g_pending_18]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_67
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_72
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0035
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
    OR R0,R1
    BEQ L_70
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_pending_18+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_66735F7265706C616365+0],R0
    CALL fn_save_project_67
L_74:
    JMP L_71
L_70:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BEQ L_79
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
    JR L_80
L_79:
    LDI16 RP0,1
L_80:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,0
L_78:
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_pending_18+0],R0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001C
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_81:
L_75:
L_71:
L_69:
    JMP L_68
L_67:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0076
    CMP16 RP0,RP1
    BNE L_85
; relaxed conditional jump
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_86
L_85:
    LDI16 RP0,0
L_86:
    OR R0,R1
    BEQ L_83
; relaxed conditional jump
    CALL c_73696C656E6365
    LDI16 RP0,0xF200
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LD16 RP0,[c_747261636B65725F62616E6B5F6F726967696E616C]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    LDI16 RP0,0x0000
    JMP L_35
L_87:
L_83:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_96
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
    JR L_97
L_96:
    LDI16 RP0,0
L_97:
    OR R0,R1
    BEQ L_94
; relaxed conditional jump
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_95
L_94:
    LDI16 RP0,0
L_95:
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_93
L_92:
    LDI16 RP0,0
L_93:
    OR R0,R1
    BEQ L_90
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_91
L_90:
    LDI16 RP0,0
L_91:
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    CALL fn_save_project_67
L_98:
    JMP L_89
L_88:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_107
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0078
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_108
L_107:
    LDI16 RP0,0
L_108:
    OR R0,R1
    BEQ L_105
; relaxed conditional jump
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_106
L_105:
    LDI16 RP0,0
L_106:
    OR R0,R1
    BEQ L_103
; relaxed conditional jump
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_104
L_103:
    LDI16 RP0,0
L_104:
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_102
L_101:
    LDI16 RP0,0
L_102:
    OR R0,R1
    BEQ L_99
; relaxed conditional jump
    CALL fn_load_project_70
L_109:
    JMP L_100
L_99:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_118
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_119
L_118:
    LDI16 RP0,0
L_119:
    OR R0,R1
    BEQ L_116
; relaxed conditional jump
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_117
L_116:
    LDI16 RP0,0
L_117:
    OR R0,R1
    BEQ L_114
; relaxed conditional jump
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_115
L_114:
    LDI16 RP0,0
L_115:
    OR R0,R1
    BEQ L_112
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_113
L_112:
    LDI16 RP0,0
L_113:
    OR R0,R1
    BEQ L_110
; relaxed conditional jump
    CALL fn_slot_next_69
L_120:
    JMP L_111
L_110:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_125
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
    JR L_126
L_125:
    LDI16 RP0,1
L_126:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_124
L_123:
    LDI16 RP0,0
L_124:
    OR R0,R1
    BNE +3
    JMP L_121
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    BEQ L_128
; relaxed conditional jump
    CALL c_73657175656E6365725F746F67676C65
L_128:
    CALL c_73696C656E6365
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_130
; relaxed conditional jump
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_696E737472756D656E745F6D6F6465+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736F6E675F76696577+0],R0
L_132:
    JR L_131
L_130:
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_736F6E675F76696577+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_696E737472756D656E745F6D6F6465+0],R0
L_133:
L_131:
    CALL c_636C6561725F73637265656E
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    BEQ L_134
; relaxed conditional jump
    CALL c_696E737472756D656E745F64726177
    JR L_135
L_134:
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    BEQ L_136
; relaxed conditional jump
    CALL c_736F6E675F64726177
    JR L_137
L_136:
    CALL c_75695F64726177
    CALL fn_slot_draw_68
L_138:
L_137:
L_135:
L_127:
    JMP L_122
L_121:
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_141
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_142
L_141:
    LDI16 RP0,0
L_142:
    OR R0,R1
    BEQ L_139
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    BEQ L_144
; relaxed conditional jump
    CALL c_73657175656E6365725F746F67676C65
L_144:
L_143:
    JMP L_140
L_139:
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    BEQ L_146
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E737472756D656E745F6B6579
    ADJSP +4
    CALL c_696E737472756D656E745F64726177
L_148:
    JMP L_147
L_146:
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_149
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_156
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
    JR L_157
L_156:
    LDI16 RP0,0
L_157:
    OR R0,R1
    BEQ L_154
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_155
L_154:
    LDI16 RP0,0
L_155:
    OR R0,R1
    BEQ L_152
; relaxed conditional jump
    CALL c_73657175656E6365725F746F67676C65
    JR L_153
L_152:
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_736F6E675F6B6579
    ADJSP +4
L_153:
    CALL c_736F6E675F64726177
L_151:
    JR L_150
L_149:
    LDXI16 RP0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_747261636B65725F6B6579
    ADJSP +4
L_150:
L_147:
L_140:
L_122:
L_111:
L_100:
L_89:
L_82:
L_68:
L_66:
L_64:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_63:
L_62:
L_60:
L_56:
L_53:
    LDXI R0,[RP3+2]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
L_55:
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE +3
    JMP L_52
L_54:
L_51:
    LD R0,[c_696E737472756D656E745F6D6F6465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_160
; relaxed conditional jump
    LD R0,[c_736F6E675F76696577]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_161
L_160:
    LDI16 RP0,0
L_161:
    OR R0,R1
    BEQ L_158
; relaxed conditional jump
    CALL c_75695F757064617465
L_158:
L_50:
L_47:
L_49:
    LDI16 RP0,0x0001
    OR R0,R1
    BEQ +3
    JMP L_46
L_48:
L_45:
    LDI16 RP0,0x0000
    JR L_35
L_37:
    LDI16 RP0,0
L_35:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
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
    .byte 79,86,69,82,87,82,73,84,69,63,32,89,47,78,32,32
    .byte 32,32,32,32,32,32,32,0
str_1:
    .byte 83,65,86,69,68,32,45,32,67,76,69,65,78,85,80,32
    .byte 69,82,82,79,82,32,32,0
str_2:
    .byte 83,65,86,69,32,70,65,73,76,69,68,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,0
str_3:
    .byte 83,65,86,69,32,79,75,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,0
str_4:
    .byte 70,73,76,69,32,0
str_5:
    .byte 84,69,83,84,46,65,72,77,32,0
str_6:
    .byte 83,79,78,71,48,46,65,72,77,0
str_7:
    .byte 76,79,65,68,32,69,82,82,79,82,32,45,32,83,79,78
    .byte 71,32,82,69,83,69,84,0
str_8:
    .byte 76,79,65,68,32,70,65,73,76,69,68,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,0
str_9:
    .byte 76,79,65,68,32,79,75,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,0
str_10:
    .byte 66,65,78,75,32,83,69,76,69,67,84,32,70,65,73,76
    .byte 69,68,0
str_11:
    .byte 83,65,86,69,32,67,65,78,67,69,76,76,69,68,32,32
    .byte 32,32,32,32,32,32,32,0
init_0:
    .byte 84,69,83,84,32,32,32,32,65,72,77
