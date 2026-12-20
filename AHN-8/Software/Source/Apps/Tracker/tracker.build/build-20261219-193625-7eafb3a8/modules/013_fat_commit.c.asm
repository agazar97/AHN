; AHN-8 C relocatable module
.global c_66735F6372656174655F61686D
.extern c_66735F746573745F64617461
.extern c_66735F73645F72656164
.extern c_66735F6469725F7363616E
.extern c_66735F73645F7772697465
.extern c_66735F6D6F756E74
.extern c_66735F6C6F6F6B7570
.global c_66735F6661745F636F6D6D6974746564
.global c_66735F6661745F72656C6561736564
.global c_66735F6661745F7068617365
.extern c_66735F7265706C616365
.extern c_66735F6F6C645F636C757374657273
.extern c_66735F706C616E5F636C757374657273
.extern c_66735F706C616E5F6469725F6F6666736574
.extern c_66735F666F756E645F636C7573746572
.extern c_66735F666F756E645F73697A655F6C6F
.extern c_66735F666F756E645F73697A655F6869
.extern c_66735F6D62725F736563746F72
.section .bss
c_66735F6661745F636F6D6D6974746564:
.space 2
c_66735F6661745F72656C6561736564:
.space 2
c_66735F6661745F7068617365:
.space 2
.section .text
__module_init:
    RET

c_66735F6372656174655F61686D:
; C fat_commit.h:5  uint16_t fs_create_ahm(const uint8_t *name);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
L_5:
L_6:
; C fat_commit.c:58  fs_fat_committed=0; fs_fat_released=0; fs_fat_phase=1;
    LDI16 RP0,0x0000
    ST16 [c_66735F6661745F636F6D6D6974746564+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_66735F6661745F72656C6561736564+0],RP0
    LDI16 RP0,0x0001
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:59  if(fs_replace) {
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_7
; C fat_commit.c:60  r=fs_mount(); if(r) return r;
    CALL c_66735F6D6F756E74
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_10:
; C fat_commit.c:61  r=fs_lookup(name); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6C6F6F6B7570
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_12:
; C fat_commit.c:62  if(fs_found_size_hi || fs_found_size_lo!=AHM_SIZE) return FS_PLAN_INVALID;
    LD16 RP0,[c_66735F666F756E645F73697A655F6869]
    OR R0,R1
    BNE L_16
; relaxed conditional jump
    LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_17
L_16:
    LDI16 RP0,1
L_17:
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDI16 RP0,0x7405
    JMP L_1
L_14:
; C fat_commit.c:63  r=old_chain(); if(r) return r;
    CALL fn_old_chain_23
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_18:
L_9:
L_7:
; C fat_commit.c:65  r=fs_test_data(name); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F746573745F64617461
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_20:
; C fat_commit.c:67  r=fs_sd_read(64,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0040
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_22:
; C fat_commit.c:68  if(word(48)!=1 || word(50)!=6 || (word(40)&128)) return 0x7601;
    LDI16 RP0,0x0030
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_28
; relaxed conditional jump
    LDI16 RP0,0x0032
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BNE L_26
; relaxed conditional jump
    LDI16 RP0,0x0028
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_27
L_26:
    LDI16 RP0,1
L_27:
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LDI16 RP0,0x7601
    JMP L_1
L_24:
; C fat_commit.c:69  r=info(65,0); if(r) return r; r=info(71,0); if(r) return r;
    LDI16 RP0,0x0041
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_info_21
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_30:
    LDI16 RP0,0x0047
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_info_21
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_32:
; C fat_commit.c:70  for(i=0;i<9;++i) { r=entry(fs_plan_clusters[i],0,0,0); if(r) return r; }
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_38
L_35:
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDXI16 RP1,[RP3+4]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_entry_22
    ADJSP +8
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_40:
L_39:
L_36:
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_38:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLO L_35
; relaxed conditional jump
L_37:
L_34:
; C fat_commit.c:71  fs_fat_phase=2;
    LDI16 RP0,0x0002
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:72  r=info(65,1); if(r) return r; r=info(71,1); if(r) return r;
    LDI16 RP0,0x0041
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_info_21
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_42:
    LDI16 RP0,0x0047
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_info_21
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_44:
; C fat_commit.c:73  fs_fat_phase=3;
    LDI16 RP0,0x0003
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:74  for(i=0;i<9;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_50
L_47:
; C fat_commit.c:75  n=65535; if(i<8) n=fs_plan_clusters[i+1];
    LDI16 RP0,0xFFFF
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHS L_52
; relaxed conditional jump
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+6],RP0
L_52:
; C fat_commit.c:76  r=entry(fs_plan_clusters[i],0,n,1); if(r) return r;
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDXI16 RP1,[RP3+4]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_entry_22
    ADJSP +8
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_54:
; C fat_commit.c:77  ++fs_fat_committed;
    LD16 RP0,[c_66735F6661745F636F6D6D6974746564]
    INC16 RP0
    ST16 [c_66735F6661745F636F6D6D6974746564+0],RP0
L_51:
L_48:
; C fat_commit.c:74  for(i=0;i<9;++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_50:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BHS +3
    JMP L_47
L_49:
L_46:
; C fat_commit.c:79  fs_fat_phase=4;
    LDI16 RP0,0x0004
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:80  for(i=0;i<9;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_60
L_57:
; C fat_commit.c:81  n=65535; if(i<8) n=fs_plan_clusters[i+1];
    LDI16 RP0,0xFFFF
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHS L_62
; relaxed conditional jump
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+6],RP0
L_62:
; C fat_commit.c:82  r=entry(fs_plan_clusters[i],n,n,0); if(r) return r;
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDXI16 RP1,[RP3+4]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_entry_22
    ADJSP +8
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_64:
L_61:
L_58:
; C fat_commit.c:80  for(i=0;i<9;++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_60:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLO L_57
; relaxed conditional jump
L_59:
L_56:
; C fat_commit.c:84  fs_fat_phase=5;
    LDI16 RP0,0x0005
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:86  r=fs_lookup(name);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6C6F6F6B7570
    ADJSP +2
    STXI16 [RP3+2],RP0
; C fat_commit.c:87  if(fs_replace) {
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_66
; C fat_commit.c:88  if(r || fs_found_cluster!=fs_old_clusters[0] || fs_found_size_lo!=AHM_SIZE || fs_found_size_hi) return 0x7701;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BNE L_75
; relaxed conditional jump
    LD16 RP0,[c_66735F666F756E645F636C7573746572]
    PUSH16 RP0
    LDI16 RP0,c_66735F6F6C645F636C757374657273
    LDX16 RP0,[RP0]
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
    JR L_76
L_75:
    LDI16 RP0,1
L_76:
    OR R0,R1
    BNE L_73
; relaxed conditional jump
    LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_74
L_73:
    LDI16 RP0,1
L_74:
    OR R0,R1
    BNE L_71
; relaxed conditional jump
    LD16 RP0,[c_66735F666F756E645F73697A655F6869]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_72
L_71:
    LDI16 RP0,1
L_72:
    OR R0,R1
    BEQ L_69
; relaxed conditional jump
    LDI16 RP0,0x7701
    JMP L_1
L_69:
L_68:
    JR L_67
L_66:
; C fat_commit.c:89  } else if(r!=FS_NOT_FOUND) return 0x7701;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BEQ L_77
; relaxed conditional jump
    LDI16 RP0,0x7701
    JMP L_1
L_77:
L_67:
; C fat_commit.c:90  r=fs_sd_read(1122,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0462
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_79:
; C fat_commit.c:91  n=fs_plan_dir_offset;
    LD16 RP0,[c_66735F706C616E5F6469725F6F6666736574]
    STXI16 [RP3+6],RP0
; C fat_commit.c:92  if(n>=512 || (n&31)) return 0x7702;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_83
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,31
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_84
L_83:
    LDI16 RP0,1
L_84:
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x7702
    JMP L_1
L_81:
; C fat_commit.c:93  if(fs_replace) {
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_85
; C fat_commit.c:94  if(fs_dir_scan(fs_mbr_sector,name)!=n || fs_mbr_sector[n+11]!=32 || word(n+26)!=fs_old_clusters[0] || word(n+20) || word
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6469725F7363616E
    ADJSP +4
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BNE L_98
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_99
L_98:
    LDI16 RP0,1
L_99:
    OR R0,R1
    BNE L_96
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    PUSH16 RP0
    LDI16 RP0,c_66735F6F6C645F636C757374657273
    LDX16 RP0,[RP0]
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
    JR L_97
L_96:
    LDI16 RP0,1
L_97:
    OR R0,R1
    BNE L_94
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_95
L_94:
    LDI16 RP0,1
L_95:
    OR R0,R1
    BNE L_92
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_93
L_92:
    LDI16 RP0,1
L_93:
    OR R0,R1
    BNE L_90
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_91
L_90:
    LDI16 RP0,1
L_91:
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    LDI16 RP0,0x7702
    JMP L_1
L_88:
L_87:
    JMP L_86
L_85:
; C fat_commit.c:96  if(fs_mbr_sector[n]!=0 && fs_mbr_sector[n]!=229) return 0x7702;
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_103
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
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
    LDI16 RP0,0x7702
    JMP L_1
L_101:
; C fat_commit.c:97  if(!fs_mbr_sector[n] && (n>=480 || fs_mbr_sector[n+32])) return 0x7702;
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_107
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BHS L_109
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_110
L_109:
    LDI16 RP0,1
L_110:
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
    LDI16 RP0,0x7702
    JMP L_1
L_105:
; C fat_commit.c:98  if(n && fs_mbr_sector[n-32]!=229 && fs_mbr_sector[n-21]==15) return 0x7702;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_115
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_116
L_115:
    LDI16 RP0,0
L_116:
    OR R0,R1
    BEQ L_113
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0015
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000F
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
    BEQ L_111
; relaxed conditional jump
    LDI16 RP0,0x7702
    JMP L_1
L_111:
; C fat_commit.c:99  for(i=0;i<32;++i) fs_mbr_sector[n+i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_121
L_118:
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_119:
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_121:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO L_118
; relaxed conditional jump
L_120:
L_117:
; C fat_commit.c:100  for(i=0;i<11;++i) fs_mbr_sector[n+i]=name[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_126
L_123:
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_124:
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_126:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BLO L_123
; relaxed conditional jump
L_125:
L_122:
; C fat_commit.c:101  fs_mbr_sector[n+11]=32;
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C fat_commit.c:102  put(n+16,0x5D91); put(n+18,0x5D91); put(n+24,0x5D91);
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0012
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
L_100:
L_86:
; C fat_commit.c:104  put(n+26,fs_plan_clusters[0]); put(n+28,AHM_SIZE);
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x10F0
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
; C fat_commit.c:105  r=fs_sd_write(1122,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0462
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F7772697465
    ADJSP +6
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_127:
; C fat_commit.c:106  fs_fat_phase=6;
    LDI16 RP0,0x0006
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:107  r=fs_lookup(name); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6C6F6F6B7570
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_129
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_1
L_129:
; C fat_commit.c:108  if(fs_found_cluster!=fs_plan_clusters[0] || fs_found_size_lo!=AHM_SIZE || fs_found_size_hi) return 0x7703;
    LD16 RP0,[c_66735F666F756E645F636C7573746572]
    PUSH16 RP0
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_135
; relaxed conditional jump
    LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_136
L_135:
    LDI16 RP0,1
L_136:
    OR R0,R1
    BNE L_133
; relaxed conditional jump
    LD16 RP0,[c_66735F666F756E645F73697A655F6869]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_134
L_133:
    LDI16 RP0,1
L_134:
    OR R0,R1
    BEQ L_131
; relaxed conditional jump
    LDI16 RP0,0x7703
    JMP L_1
L_131:
; C fat_commit.c:109  fs_fat_phase=7;
    LDI16 RP0,0x0007
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:110  if(fs_replace) {
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_137
; C fat_commit.c:111  for(i=0;i<9;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_144
L_141:
; C fat_commit.c:112  n=65535; if(i<8) n=fs_old_clusters[i+1];
    LDI16 RP0,0xFFFF
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHS L_146
; relaxed conditional jump
    LDI16 RP0,c_66735F6F6C645F636C757374657273
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+6],RP0
L_146:
; C fat_commit.c:113  r=entry(fs_old_clusters[i],n,0,1); if(r) return 0x7704;
    LDI16 RP0,c_66735F6F6C645F636C757374657273
    LDXI16 RP1,[RP3+4]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_entry_22
    ADJSP +8
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_148
; relaxed conditional jump
    LDI16 RP0,0x7704
    JR L_1
L_148:
; C fat_commit.c:114  ++fs_fat_released;
    LD16 RP0,[c_66735F6661745F72656C6561736564]
    INC16 RP0
    ST16 [c_66735F6661745F72656C6561736564+0],RP0
L_145:
L_142:
; C fat_commit.c:111  for(i=0;i<9;++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_144:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BHS +3
    JMP L_141
L_143:
L_140:
L_139:
L_137:
; C fat_commit.c:117  fs_fat_phase=8;
    LDI16 RP0,0x0008
    ST16 [c_66735F6661745F7068617365+0],RP0
; C fat_commit.c:118  return 0;
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_word_19:
; C fat_commit.c:9  static uint16_t word(uint16_t p) { return fs_mbr_sector[p]|((uint16_t)fs_mbr_sector[p+1]<<8); }
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_151:
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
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
    JR L_150
L_152:
    LDI16 RP0,0
L_150:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_put_20:
; C fat_commit.c:10  static void put(uint16_t p,uint16_t v) { fs_mbr_sector[p]=(uint8_t)v; fs_mbr_sector[p+1]=(uint8_t)(v>>8); }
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
L_154:
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_155:
    LDI16 RP0,0
L_153:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_info_21:
; C fat_commit.c:11  static uint16_t info(uint16_t at,uint16_t change) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_157:
L_159:
L_160:
; C fat_commit.c:13  r=fs_sd_read(at,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_161
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_156
L_161:
; C fat_commit.c:14  if(word(0)!=0x5252 || word(2)!=0x4161 || word(484)!=0x7272 || word(486)!=0x6141 || word(508)!=0 || word(510)!=0xAA55) re
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x5252
    CMP16 RP0,RP1
    BNE L_173
; relaxed conditional jump
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x4161
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_174
L_173:
    LDI16 RP0,1
L_174:
    OR R0,R1
    BNE L_171
; relaxed conditional jump
    LDI16 RP0,0x01E4
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x7272
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_172
L_171:
    LDI16 RP0,1
L_172:
    OR R0,R1
    BNE L_169
; relaxed conditional jump
    LDI16 RP0,0x01E6
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x6141
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_170
L_169:
    LDI16 RP0,1
L_170:
    OR R0,R1
    BNE L_167
; relaxed conditional jump
    LDI16 RP0,0x01FC
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_168
L_167:
    LDI16 RP0,1
L_168:
    OR R0,R1
    BNE L_165
; relaxed conditional jump
    LDI16 RP0,0x01FE
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDI16 RP1,0xAA55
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
    BEQ L_163
; relaxed conditional jump
    LDI16 RP0,0x7601
    JMP L_156
L_163:
; C fat_commit.c:15  if(!change) return 0;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_175
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_156
L_175:
; C fat_commit.c:16  for(i=488;i<496;++i) fs_mbr_sector[i]=255;
    LDI16 RP0,0x01E8
    STXI16 [RP3+6],RP0
    JR L_181
L_178:
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_179:
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
L_181:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x01F0
    CMP16 RP0,RP1
    BLO L_178
; relaxed conditional jump
L_180:
L_177:
; C fat_commit.c:17  r=fs_sd_write(at,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F7772697465
    ADJSP +6
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_182
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_156
L_182:
; C fat_commit.c:18  r=fs_sd_read(at,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_184
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_156
L_184:
; C fat_commit.c:19  for(i=488;i<496;++i) if(fs_mbr_sector[i]!=255) return 0x7602;
    LDI16 RP0,0x01E8
    STXI16 [RP3+6],RP0
    JR L_190
L_187:
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00FF
    CMP16 RP0,RP1
    BEQ L_191
; relaxed conditional jump
    LDI16 RP0,0x7602
    JR L_156
L_191:
L_188:
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    STXI16 [RP3+6],RP0
L_190:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x01F0
    CMP16 RP0,RP1
    BLO L_187
; relaxed conditional jump
L_189:
L_186:
; C fat_commit.c:20  return 0;
    LDI16 RP0,0x0000
    JR L_156
L_158:
    LDI16 RP0,0
L_156:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_entry_22:
; C fat_commit.c:22  static uint16_t entry(uint16_t cl,uint16_t old,uint16_t next,uint16_t change) {
    LDI16 RP1,22
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+8]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+6]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+6],RP0
L_194:
L_196:
L_197:
L_198:
L_199:
L_200:
L_201:
L_202:
; C fat_commit.c:24  if(cl<3 || cl>=4096) return 0x7603;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_205
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_206
L_205:
    LDI16 RP0,1
L_206:
    OR R0,R1
    BEQ L_203
; relaxed conditional jump
    LDI16 RP0,0x7603
    JMP L_193
L_203:
; C fat_commit.c:25  at=96+(cl>>7); p=(cl&127)<<2;
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,127
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+10],RP0
; C fat_commit.c:26  oh=old==65535?4095:0; nh=next==65535?4095:0;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_207
; relaxed conditional jump
    LDI16 RP0,0x0FFF
    JR L_208
L_207:
    LDI16 RP0,0x0000
L_208:
    STXI16 [RP3+18],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_209
; relaxed conditional jump
    LDI16 RP0,0x0FFF
    JR L_210
L_209:
    LDI16 RP0,0x0000
L_210:
    STXI16 [RP3+20],RP0
; C fat_commit.c:27  for(j=0;j<2;++j) {
    LDI16 RP0,0x0000
    STXI16 [RP3+14],RP0
    JMP L_215
L_212:
; C fat_commit.c:28  r=fs_sd_read(at+j*513,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0201
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_217
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_193
L_217:
; C fat_commit.c:29  h=word(p+2);
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    STXI16 [RP3+16],RP0
; C fat_commit.c:30  if(word(p)!=old || (h&4095)!=oh) return 0x7603;
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BNE L_221
; relaxed conditional jump
    LDXI16 RP0,[RP3+16]
    ANDI R1,15
    LDXI16 RP1,[RP3+18]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_222
L_221:
    LDI16 RP0,1
L_222:
    OR R0,R1
    BEQ L_219
; relaxed conditional jump
    LDI16 RP0,0x7603
    JMP L_193
L_219:
; C fat_commit.c:31  if(change) {
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BNE +3
    JMP L_223
; C fat_commit.c:32  put(p,next); put(p+2,(h&0xF000)|nh);
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    LDI R0,0
    ANDI R1,240
    LDXI16 RP1,[RP3+20]
    OR R0,R2
    OR R1,R3
    PUSH16 RP0
    CALL fn_put_20
    ADJSP +4
; C fat_commit.c:33  r=fs_sd_write(at+j*513,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0201
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F7772697465
    ADJSP +6
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_226
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_193
L_226:
; C fat_commit.c:34  r=fs_sd_read(at+j*513,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0201
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_228
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_193
L_228:
; C fat_commit.c:35  if(word(p)!=next || word(p+2)!=((h&0xF000)|nh)) return 0x7604;
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BNE L_232
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    LDI R0,0
    ANDI R1,240
    LDXI16 RP1,[RP3+20]
    OR R0,R2
    OR R1,R3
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
    JR L_233
L_232:
    LDI16 RP0,1
L_233:
    OR R0,R1
    BEQ L_230
; relaxed conditional jump
    LDI16 RP0,0x7604
    JR L_193
L_230:
L_225:
L_223:
L_216:
L_213:
; C fat_commit.c:27  for(j=0;j<2;++j) {
    LDXI16 RP0,[RP3+14]
    INC16 RP0
    STXI16 [RP3+14],RP0
L_215:
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BHS +3
    JMP L_212
L_214:
L_211:
; C fat_commit.c:38  return 0;
    LDI16 RP0,0x0000
    JR L_193
L_195:
    LDI16 RP0,0
L_193:
    LDI16 RP1,22
    ADD16 RP3,RP1
    RET

fn_old_chain_23:
; C fat_commit.c:40  static uint16_t old_chain(void) {
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_235:
L_237:
L_238:
L_239:
L_240:
L_241:
L_242:
; C fat_commit.c:42  cl=fs_found_cluster;
    LD16 RP0,[c_66735F666F756E645F636C7573746572]
    STXI16 [RP3+6],RP0
; C fat_commit.c:43  for(i=0;i<9;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    JMP L_247
L_244:
; C fat_commit.c:44  if(cl<3 || cl>=4096) return FS_BAD_CHAIN;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_251
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_252
L_251:
    LDI16 RP0,1
L_252:
    OR R0,R1
    BEQ L_249
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_234
L_249:
; C fat_commit.c:45  for(j=0;j<i;++j) if(fs_old_clusters[j]==cl) return FS_BAD_CHAIN;
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JR L_257
L_254:
    LDI16 RP0,c_66735F6F6C645F636C757374657273
    LDXI16 RP1,[RP3+2]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BNE L_258
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_234
L_258:
L_255:
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_257:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BLO L_254
; relaxed conditional jump
L_256:
L_253:
; C fat_commit.c:46  fs_old_clusters[i]=cl;
    LDI16 RP0,c_66735F6F6C645F636C757374657273
    LDXI16 RP1,[RP3+0]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
; C fat_commit.c:47  r=fs_sd_read(96+(cl>>7),0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_260
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_234
L_260:
; C fat_commit.c:48  p=(cl&127)<<2; n=word(p);
    LDXI16 RP0,[RP3+6]
    ANDI R0,127
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL fn_word_19
    ADJSP +2
    STXI16 [RP3+8],RP0
; C fat_commit.c:49  if(i==8) { if(n!=65535) return FS_BAD_CHAIN; }
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_262
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_265
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_234
L_265:
L_264:
    JR L_263
L_262:
; C fat_commit.c:50  else if(n<3 || n>=4096) return FS_BAD_CHAIN;
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_269
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_270
L_269:
    LDI16 RP0,1
L_270:
    OR R0,R1
    BEQ L_267
; relaxed conditional jump
    LDI16 RP0,0x7204
    JR L_234
L_267:
L_263:
; C fat_commit.c:51  r=entry(cl,n,n,0); if(r) return r;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_entry_22
    ADJSP +8
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_271
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_234
L_271:
; C fat_commit.c:52  cl=n;
    LDXI16 RP0,[RP3+8]
    STXI16 [RP3+6],RP0
L_248:
L_245:
; C fat_commit.c:43  for(i=0;i<9;++i) {
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    STXI16 [RP3+0],RP0
L_247:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BHS +3
    JMP L_244
L_246:
L_243:
; C fat_commit.c:54  return 0;
    LDI16 RP0,0x0000
    JR L_234
L_236:
    LDI16 RP0,0
L_234:
    LDI16 RP1,14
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
