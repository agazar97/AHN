; AHN-8 C relocatable module
.global c_61686D5F70726570617265
.global c_61686D5F62797465
.global c_61686D5F626567696E
.global c_61686D5F66656564
.global c_61686D5F656E64
.extern c_696E737472756D656E745F6170706C79
.extern c_73696C656E6365
.extern c_6F72646572
.extern c_6F726465725F636F756E74
.extern c_6F726465725F706F73
.extern c_656469745F7061747465726E
.extern c_706C61795F7061747465726E
.extern c_736F6E675F6D6F6465
.extern c_726F77
.extern c_6368616E6E656C
.extern c_62706D
.extern c_706C6179696E67
.extern c_706C6179726F77
.extern c_696E737472756D656E7473
.section .bss
g_export_sum_0:
.space 2
g_pos_2:
.space 2
g_sum_4:
.space 2
g_expected_6:
.space 2
g_bad_8:
.space 1
g_apply_mode_9:
.space 1
g_verified_10:
.space 1
.section .text
__module_init:
    RET

c_61686D5F70726570617265:
; C project.h:10  uint16_t ahm_prepare(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
L_5:
; C project.c:35  if(playing) return AHM_BUSY;
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    BEQ L_6
; relaxed conditional jump
    LDI16 RP0,0x0003
    JMP L_1
L_6:
; C project.c:36  export_sum=0;
    LDI16 RP0,0x0000
    ST16 [g_export_sum_0+0],RP0
; C project.c:37  for(p=16;p<AHM_SIZE;++p) {
    LDI16 RP0,0x0010
    STXI16 [RP3+0],RP0
    JR L_12
L_9:
; C project.c:38  v=payload(p); if(!valid(p,v)) return AHM_INVALID;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_payload_24
    ADJSP +2
    LDI R1,0
    STXI [RP3+2],R0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_valid_25
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_1
L_14:
; C project.c:39  export_sum+=v;
    LD16 RP0,[g_export_sum_0]
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    ST16 [g_export_sum_0+0],RP0
L_13:
L_10:
; C project.c:37  for(p=16;p<AHM_SIZE;++p) {
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_12:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    BLO L_9
; relaxed conditional jump
L_11:
L_8:
; C project.c:41  return AHM_OK;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_61686D5F62797465:
; C project.h:11  uint8_t ahm_byte(uint16_t offset);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_17:
; C project.c:44  if(p>=AHM_SIZE) return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    BLO L_19
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_16
L_19:
; C project.c:45  if(p==8) return (uint8_t)export_sum;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_21
; relaxed conditional jump
    LD16 RP0,[g_export_sum_0]
    LDI R1,0
    LDI R1,0
    JR L_16
L_21:
; C project.c:46  if(p==9) return (uint8_t)(export_sum>>8);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_23
; relaxed conditional jump
    LD16 RP0,[g_export_sum_0]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    JR L_16
L_23:
; C project.c:47  if(p<16) return header(p);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BHS L_25
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_header_23
    ADJSP +2
    LDI R1,0
    JR L_16
L_25:
; C project.c:48  return payload(p);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_payload_24
    ADJSP +2
    LDI R1,0
    JR L_16
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686D5F626567696E:
; C project.h:14  void ahm_begin(uint8_t apply);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_28:
; C project.c:51  pos=0; sum=0; expected=0; bad=0; apply_mode=0;
    LDI16 RP0,0x0000
    ST16 [g_pos_2+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_sum_4+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_expected_6+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_bad_8+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_apply_mode_9+0],R0
; C project.c:52  if(apply) { if(!verified || playing) bad=1; else apply_mode=1; }
    LDXI R0,[RP3+0]
    LDI R1,0
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LD R0,[g_verified_10]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_35
; relaxed conditional jump
    LD R0,[c_706C6179696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_36
L_35:
    LDI16 RP0,1
L_36:
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_bad_8+0],R0
    JR L_34
L_33:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_apply_mode_9+0],R0
L_34:
L_32:
L_30:
; C project.c:53  verified=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_verified_10+0],R0
L_29:
    LDI16 RP0,0
L_27:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_61686D5F66656564:
; C project.h:15  void ahm_feed(uint8_t value);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_38:
L_40:
; C project.c:57  if(pos>=AHM_SIZE) { bad=1; return; }
    LD16 RP0,[g_pos_2]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    BLO L_41
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_bad_8+0],R0
    LDI16 RP0,0
    JMP L_37
L_43:
L_41:
; C project.c:58  p=pos++;
    LD16 RP0,[g_pos_2]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [g_pos_2+0],RP0
    MOV16 RP0,RP2
    STXI16 [RP3+1],RP0
; C project.c:59  if(p==8) expected=v;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_44
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    ST16 [g_expected_6+0],RP0
    JMP L_45
L_44:
; C project.c:60  else if(p==9) expected|=(uint16_t)v<<8;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_46
; relaxed conditional jump
    LD16 RP0,[g_expected_6]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    ST16 [g_expected_6+0],RP0
    JMP L_47
L_46:
; C project.c:61  else if(p<16) { if(v!=header(p)) bad=1; }
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BHS L_48
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    CALL fn_header_23
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_51
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_bad_8+0],R0
L_51:
L_50:
    JMP L_49
L_48:
; C project.c:63  sum+=v;
    LD16 RP0,[g_sum_4]
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    ST16 [g_sum_4+0],RP0
; C project.c:64  if(!valid(p,v)) bad=1;
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL fn_valid_25
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_bad_8+0],R0
L_54:
; C project.c:65  if(apply_mode && !bad) {
    LD R0,[g_apply_mode_9]
    LDI R1,0
    OR R0,R1
    BEQ L_58
; relaxed conditional jump
    LD R0,[g_bad_8]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_59
L_58:
    LDI16 RP0,0
L_59:
    OR R0,R1
    BNE +3
    JMP L_56
; C project.c:66  if(p==16) bpm=v;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BNE L_61
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_62706D+0],R0
    JMP L_62
L_61:
; C project.c:67  else if(p==17) order_count=v;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    BNE L_63
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_6F726465725F636F756E74+0],R0
    JMP L_64
L_63:
; C project.c:68  else if(p>=4208) instruments[p-4208]=v;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x1070
    CMP16 RP0,RP1
    BLO L_65
; relaxed conditional jump
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x1070
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JR L_66
L_65:
; C project.c:69  else if(p>=4144) order[p-4144]=v;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x1030
    CMP16 RP0,RP1
    BLO L_67
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x1030
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JR L_68
L_67:
; C project.c:70  else if(p>=48) patterns[p-48]=v;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLO L_69
; relaxed conditional jump
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_69:
L_68:
L_66:
L_64:
L_62:
L_60:
L_56:
L_53:
L_49:
L_47:
L_45:
L_39:
    LDI16 RP0,0
L_37:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_61686D5F656E64:
; C project.h:16  uint16_t ahm_end(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_72:
L_74:
; C project.c:76  if(bad || pos!=AHM_SIZE) return AHM_INVALID;
    LD R0,[g_bad_8]
    LDI R1,0
    OR R0,R1
    BNE L_77
; relaxed conditional jump
    LD16 RP0,[g_pos_2]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,1
L_78:
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    LDI16 RP0,0x0001
    JMP L_71
L_75:
; C project.c:77  if(sum!=expected) return AHM_CHECKSUM;
    LD16 RP0,[g_sum_4]
    LD16 RP1,[g_expected_6]
    CMP16 RP0,RP1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,0x0002
    JMP L_71
L_79:
; C project.c:78  if(!apply_mode) verified=1;
    LD R0,[g_apply_mode_9]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_verified_10+0],R0
    JMP L_82
L_81:
; C project.c:80  silence(); row=0; channel=0; order_pos=0; edit_pattern=0;
    CALL c_73696C656E6365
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
; C project.c:81  play_pattern=0; playrow=0; song_mode=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C61795F7061747465726E+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_706C6179726F77+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_736F6E675F6D6F6465+0],R0
; C project.c:82  for(c=0;c<8;++c) instrument_apply(c);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
    JR L_88
L_85:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_696E737472756D656E745F6170706C79
    ADJSP +2
L_86:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
L_88:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_85
; relaxed conditional jump
L_87:
L_84:
L_83:
L_82:
; C project.c:84  return AHM_OK;
    LDI16 RP0,0x0000
    JR L_71
L_73:
    LDI16 RP0,0
L_71:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_header_23:
; C project.c:7  static uint8_t header(uint16_t p) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_90:
; C project.c:8  if(p==0) return 65;
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BNE L_92
; relaxed conditional jump
    LDI16 RP0,0x0041
    LDI R1,0
    JMP L_89
L_92:
; C project.c:9  if(p==1) return 72;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_94
; relaxed conditional jump
    LDI16 RP0,0x0048
    LDI R1,0
    JMP L_89
L_94:
; C project.c:10  if(p==2) return 77;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_96
; relaxed conditional jump
    LDI16 RP0,0x004D
    LDI R1,0
    JR L_89
L_96:
; C project.c:11  if(p==3) return 49;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_98
; relaxed conditional jump
    LDI16 RP0,0x0031
    LDI R1,0
    JR L_89
L_98:
; C project.c:12  if(p==4) return 1;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_100
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_89
L_100:
; C project.c:13  if(p==6) return 240;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LDI16 RP0,0x00F0
    LDI R1,0
    JR L_89
L_102:
; C project.c:14  if(p==7) return 16;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BNE L_104
; relaxed conditional jump
    LDI16 RP0,0x0010
    LDI R1,0
    JR L_89
L_104:
; C project.c:15  return 0;
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_89
L_91:
    LDI16 RP0,0
L_89:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_payload_24:
; C project.c:17  static uint8_t payload(uint16_t p) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_107:
; C project.c:18  if(p==16) return bpm;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BNE L_109
; relaxed conditional jump
    LD R0,[c_62706D]
    LDI R1,0
    LDI R1,0
    JMP L_106
L_109:
; C project.c:19  if(p==17) return order_count;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    BNE L_111
; relaxed conditional jump
    LD R0,[c_6F726465725F636F756E74]
    LDI R1,0
    LDI R1,0
    JMP L_106
L_111:
; C project.c:20  if(p<48) return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BHS L_113
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    JMP L_106
L_113:
; C project.c:21  if(p<4144) return patterns[p-48];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1030
    CMP16 RP0,RP1
    BHS L_115
; relaxed conditional jump
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0030
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    JR L_106
L_115:
; C project.c:22  if(p<4208) return order[p-4144];
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1070
    CMP16 RP0,RP1
    BHS L_117
; relaxed conditional jump
    LDI16 RP0,c_6F72646572
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1030
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    JR L_106
L_117:
; C project.c:23  return instruments[p-4208];
    LDI16 RP0,c_696E737472756D656E7473
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1070
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    JR L_106
L_108:
    LDI16 RP0,0
L_106:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_valid_25:
; C project.c:25  static uint8_t valid(uint16_t p,uint8_t v) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+2],R0
L_120:
; C project.c:26  if(p==16) return v>=40 && v<=240;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BNE L_122
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BLT L_124
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_125
L_124:
    LDI16 RP0,0
L_125:
    LDI R1,0
    JMP L_119
L_122:
; C project.c:27  if(p==17) return v>=1 && v<=64;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    BNE L_126
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BLT L_128
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_129
L_128:
    LDI16 RP0,0
L_129:
    LDI R1,0
    JMP L_119
L_126:
; C project.c:28  if(p<48) return v==0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BHS L_130
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    LDI R1,0
    JMP L_119
L_130:
; C project.c:29  if(p<4144) return v<=48 || v==255;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1030
    CMP16 RP0,RP1
    BHS L_132
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLE L_134
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_135
L_134:
    LDI16 RP0,1
L_135:
    LDI R1,0
    JR L_119
L_132:
; C project.c:30  if(p<4208) return v<8;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1070
    CMP16 RP0,RP1
    BHS L_136
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    LDI R1,0
    JR L_119
L_136:
; C project.c:31  return 1;
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_119
L_121:
    LDI16 RP0,0
L_119:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
