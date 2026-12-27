; AHN-8 C relocatable module
.extern c_61686E385F73645F72656164
.extern c_61686E385F73645F7772697465
.extern c_61686E385F66735F6D6F756E74
.extern c_61686E385F66735F636C6F7365
.global c_61686E385F66735F6372656174655F6174
.global c_61686E385F66735F72656E616D655F6174
.global c_61686E385F66735F72656D6F76655F6174
.global c_61686E385F66735F6D6B6469725F6174
.global c_61686E385F66735F726D6469725F6174
.extern c_61686E385F66735F636F7079
.section .bss
g_blockbuf_0:
.space 512
g_directory_512:
.space 512
g_oldname_1024:
.space 11
g_newname_1035:
.space 11
g_parent_1046:
.space 2
g_slot_1048:
.space 2
g_free_slot_1050:
.space 2
g_associated_lfn_1052:
.space 2
g_dir_cluster_1054:
.space 2
g_free_cluster_1056:
.space 2
g_tail_1058:
.space 2
g_dir_count_1060:
.space 2
g_newchain_1062:
.space 16
g_oldchain_1078:
.space 64
g_oldcount_1142:
.space 2
.section .text
__module_init:
; C ahn8_fs_write.c:8  static uint16_t parent=2;
    LDI16 RP0,0x0002
    ST16 [g_parent_1046+0],RP0
    RET

c_61686E385F66735F6372656174655F6174:
; C ahn8_fs.h:40  uint16_t ahn8_fs_create_at(uint16_t dir,const char *name,const uint8_t *data,uint16_t size);
    LDI16 RP1,14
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
L_2:
; C ahn8_fs_write.c:245  uint16_t ahn8_fs_create_at(uint16_t dir,const char *name,const uint8_t *data,uint16_t size){parent=dir;return store(name
    LDXI16 RP0,[RP3+0]
    ST16 [g_parent_1046+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_store_72
    ADJSP +8
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_61686E385F66735F72656E616D655F6174:
; C ahn8_fs.h:42  uint16_t ahn8_fs_rename_at(uint16_t dir,const char *from,const char *to);
    LDI16 RP1,14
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
    STXI16 [RP3+4],RP0
L_5:
L_7:
L_8:
L_9:
L_10:
; C ahn8_fs_write.c:253  parent=dir;r=name83(from,oldname);if(r)return r;
    LDXI16 RP0,[RP3+0]
    ST16 [g_parent_1046+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,g_oldname_1024
    PUSH16 RP0
    CALL fn_name83_66
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_4
L_11:
; C ahn8_fs_write.c:254  r=name83(to,newname);if(r)return r;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,g_newname_1035
    PUSH16 RP0
    CALL fn_name83_66
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_4
L_13:
; C ahn8_fs_write.c:255  r=profile();if(r)return r;r=find(oldname);if(r)return r;
    CALL fn_profile_65
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_4
L_15:
    LDI16 RP0,g_oldname_1024
    PUSH16 RP0
    CALL fn_find_67
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_4
L_17:
; C ahn8_fs_write.c:256  r=writable_entry();if(r)return r;p=slot;dc=dir_cluster;
    CALL fn_writable_entry_68
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_4
L_19:
    LD16 RP0,[g_slot_1048]
    STXI16 [RP3+8],RP0
    LD16 RP0,[g_dir_cluster_1054]
    STXI16 [RP3+12],RP0
; C ahn8_fs_write.c:257  r=find(newname);if(r)return r;if(slot!=512)return AHN8_FS_EXISTS;
    LDI16 RP0,g_newname_1035
    PUSH16 RP0
    CALL fn_find_67
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_4
L_21:
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x0108
    JMP L_4
L_23:
; C ahn8_fs_write.c:258  r=rd(1120+dc,directory);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_4
L_25:
; C ahn8_fs_write.c:259  for(i=0;i<11;i++)directory[p+i]=newname[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_28:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_30
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_newname_1035
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_29:
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_28
L_30:
L_27:
; C ahn8_fs_write.c:260  return wr(1120+dc,directory);
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    JR L_4
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_61686E385F66735F72656D6F76655F6174:
; C ahn8_fs.h:43  uint16_t ahn8_fs_remove_at(uint16_t dir,const char *name);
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
L_32:
; C ahn8_fs_write.c:275  uint16_t ahn8_fs_remove_at(uint16_t dir,const char *name){return remove_at(dir,name,16384);}
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x4000
    PUSH16 RP0
    CALL fn_remove_at_73
    ADJSP +6
    JR L_31
L_33:
    LDI16 RP0,0
L_31:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_61686E385F66735F6D6B6469725F6174:
; C ahn8_fs.h:44  uint16_t ahn8_fs_mkdir_at(uint16_t dir,const char *name);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_35:
; C ahn8_fs_write.c:249  uint16_t ahn8_fs_mkdir_at(uint16_t dir,const char *name){parent=dir;return store(name,0,0,2);}
    LDXI16 RP0,[RP3+0]
    ST16 [g_parent_1046+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL fn_store_72
    ADJSP +8
    JR L_34
L_36:
    LDI16 RP0,0
L_34:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_61686E385F66735F726D6469725F6174:
; C ahn8_fs.h:45  uint16_t ahn8_fs_rmdir_at(uint16_t dir,const char *name);
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_38:
L_40:
L_41:
L_42:
L_43:
L_44:
L_45:
; C ahn8_fs_write.c:281  parent=dir;r=name83(name,oldname);if(r)return r;
    LDXI16 RP0,[RP3+0]
    ST16 [g_parent_1046+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,g_oldname_1024
    PUSH16 RP0
    CALL fn_name83_66
    ADJSP +4
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_37
L_46:
; C ahn8_fs_write.c:282  r=profile();if(r)return r;r=find(oldname);if(r)return r;
    CALL fn_profile_65
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_37
L_48:
    LDI16 RP0,g_oldname_1024
    PUSH16 RP0
    CALL fn_find_67
    ADJSP +2
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_37
L_50:
; C ahn8_fs_write.c:283  if(slot==512)return AHN8_FS_NOT_FOUND;
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_52
; relaxed conditional jump
    LDI16 RP0,0x0107
    JMP L_37
L_52:
; C ahn8_fs_write.c:284  if(associated_lfn||(directory[slot+11]&0x1F)!=16||w(directory,slot+20))return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_associated_lfn_1052]
    OR R0,R1
    BNE L_58
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,31
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_59
L_58:
    LDI16 RP0,1
L_59:
    OR R0,R1
    BNE L_56
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_57
L_56:
    LDI16 RP0,1
L_57:
    OR R0,R1
    BEQ L_54
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_37
L_54:
; C ahn8_fs_write.c:285  p=slot;dc=dir_cluster;cl=w(directory,p+26);
    LD16 RP0,[g_slot_1048]
    STXI16 [RP3+8],RP0
    LD16 RP0,[g_dir_cluster_1054]
    STXI16 [RP3+10],RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    STXI16 [RP3+6],RP0
; C ahn8_fs_write.c:286  if(cl<3||cl==dir||cl>=4096)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_64
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_65
L_64:
    LDI16 RP0,1
L_65:
    OR R0,R1
    BNE L_62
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
    JR L_63
L_62:
    LDI16 RP0,1
L_63:
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_37
L_60:
; C ahn8_fs_write.c:287  oldcount=0;
    LDI16 RP0,0x0000
    ST16 [g_oldcount_1142+0],RP0
L_67:
; C ahn8_fs_write.c:290  if(oldcount==8||cl==dir)return AHN8_FS_CHAIN;
    LD16 RP0,[g_oldcount_1142]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BEQ L_73
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    BEQ L_71
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_37
L_71:
; C ahn8_fs_write.c:291  for(i=0;i<oldcount;i++)if(oldchain[i]==cl)return AHN8_FS_CHAIN;
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_76:
    LDXI16 RP0,[RP3+12]
    LD16 RP1,[g_oldcount_1142]
    CMP16 RP0,RP1
    BHS L_78
; relaxed conditional jump
    LDI16 RP0,g_oldchain_1078
    LDXI16 RP1,[RP3+12]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BNE L_79
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_37
L_79:
L_77:
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_76
L_78:
L_75:
; C ahn8_fs_write.c:292  r=fat_get(cl,&next);if(r)return r;if(!next)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_37
L_81:
    LDXI16 RP0,[RP3+14]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_83
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_37
L_83:
; C ahn8_fs_write.c:293  r=rd(1120+cl,blockbuf);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_37
L_85:
; C ahn8_fs_write.c:294  i=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
; C ahn8_fs_write.c:295  if(!oldcount)
    LD16 RP0,[g_oldcount_1142]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_87
; C ahn8_fs_write.c:297  if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,26)!=cl||
    LDI16 RP0,g_blockbuf_0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_110
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    INC16 RP0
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
    JR L_111
L_110:
    LDI16 RP0,1
L_111:
    OR R0,R1
    BNE L_108
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_109
L_108:
    LDI16 RP0,1
L_109:
    OR R0,R1
    BNE L_106
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x001A
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_107
L_106:
    LDI16 RP0,1
L_107:
    OR R0,R1
    BNE L_104
; relaxed conditional jump
; C ahn8_fs_write.c:298  blockbuf[32]!=46||blockbuf[33]!=46||blockbuf[34]!=32||blockbuf[43]!=16||
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:297  if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,26)!=cl||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_105
L_104:
    LDI16 RP0,1
L_105:
; C ahn8_fs_write.c:298  blockbuf[32]!=46||blockbuf[33]!=46||blockbuf[34]!=32||blockbuf[43]!=16||
    OR R0,R1
    BNE L_102
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x0021
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_103
L_102:
    LDI16 RP0,1
L_103:
    OR R0,R1
    BNE L_100
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x0022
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
    JR L_101
L_100:
    LDI16 RP0,1
L_101:
    OR R0,R1
    BNE L_98
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x002B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0010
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
; C ahn8_fs_write.c:299  w(blockbuf,58)!=(dir==2?0:dir)||w(blockbuf,20)||w(blockbuf,52))return AHN8_FS_CHAIN;
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x003A
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_112
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_113
L_112:
    LDXI16 RP0,[RP3+0]
L_113:
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:298  blockbuf[32]!=46||blockbuf[33]!=46||blockbuf[34]!=32||blockbuf[43]!=16||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_97
L_96:
    LDI16 RP0,1
L_97:
; C ahn8_fs_write.c:299  w(blockbuf,58)!=(dir==2?0:dir)||w(blockbuf,20)||w(blockbuf,52))return AHN8_FS_CHAIN;
    OR R0,R1
    BNE L_94
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0014
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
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
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0034
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_93
L_92:
    LDI16 RP0,1
L_93:
; C ahn8_fs_write.c:297  if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,26)!=cl||
    OR R0,R1
    BEQ L_90
; relaxed conditional jump
; C ahn8_fs_write.c:299  w(blockbuf,58)!=(dir==2?0:dir)||w(blockbuf,20)||w(blockbuf,52))return AHN8_FS_CHAIN;
    LDI16 RP0,0x0102
    JMP L_37
L_90:
; C ahn8_fs_write.c:300  i=64;
    LDI16 RP0,0x0040
    STXI16 [RP3+12],RP0
L_89:
L_87:
L_115:
; C ahn8_fs_write.c:302  for(;i<512;i+=32)if(blockbuf[i]&&blockbuf[i]!=0xE5)return AHN8_FS_NOT_EMPTY;
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_117
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+12]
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
    JR L_121
L_120:
    LDI16 RP0,0
L_121:
    OR R0,R1
    BEQ L_118
; relaxed conditional jump
    LDI16 RP0,0x010B
    JMP L_37
L_118:
L_116:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+12],RP0
    JR L_115
L_117:
L_114:
; C ahn8_fs_write.c:303  oldchain[oldcount++]=cl;
    LDI16 RP0,g_oldchain_1078
    PUSH16 RP0
    LD16 RP0,[g_oldcount_1142]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [g_oldcount_1142+0],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs_write.c:304  if(next==0xFFFF)break;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_122
; relaxed conditional jump
    JR L_69
L_122:
; C ahn8_fs_write.c:305  cl=next;
    LDXI16 RP0,[RP3+14]
    STXI16 [RP3+6],RP0
L_70:
L_68:
; C ahn8_fs_write.c:288  for(;;)
    JMP L_67
L_69:
L_66:
; C ahn8_fs_write.c:307  r=unknown_counts();if(r)return r;
    CALL fn_unknown_counts_64
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_124
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_37
L_124:
; C ahn8_fs_write.c:308  r=rd(1120+dc,directory);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_126
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_37
L_126:
; C ahn8_fs_write.c:309  directory[p]=0xE5;r=wr(1120+dc,directory);if(r)return r;
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E5
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_128
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_37
L_128:
; C ahn8_fs_write.c:310  return release_old();
    CALL fn_release_old_71
    JR L_37
L_39:
    LDI16 RP0,0
L_37:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

fn_rd_56:
; C ahn8_fs_write.c:11  static uint16_t rd(uint16_t lba,uint8_t *p){return ahn8_sd_read(lba,0,p);}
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
L_131:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F73645F72656164
    ADJSP +6
    JR L_130
L_132:
    LDI16 RP0,0
L_130:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_wr_57:
; C ahn8_fs_write.c:12  static uint16_t wr(uint16_t lba,uint8_t *p){return ahn8_sd_write(lba,0,p);}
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
L_134:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F73645F7772697465
    ADJSP +6
    JR L_133
L_135:
    LDI16 RP0,0
L_133:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_w_58:
; C ahn8_fs_write.c:13  static uint16_t w(const uint8_t *p,uint16_t i){return (uint16_t)p[i]|((uint16_t)p[i+1]<<8);}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_137:
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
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
    JR L_136
L_138:
    LDI16 RP0,0
L_136:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_sw_59:
; C ahn8_fs_write.c:14  static void sw(uint8_t *p,uint16_t i,uint16_t v){p[i]=(uint8_t)v;p[i+1]=(uint8_t)(v>>8);}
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
    STXI16 [RP3+4],RP0
L_140:
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV R0,R1
    LDI R1,0
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_141:
    LDI16 RP0,0
L_139:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_fat_lba_60:
; C ahn8_fs_write.c:15  static uint16_t fat_lba(uint16_t cl){return 96+(cl>>7);}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_143:
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_145:
    SHR R1
    RCR R0
    DEC R2
    BNE L_145
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JR L_142
L_144:
    LDI16 RP0,0
L_142:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_fat_offset_61:
; C ahn8_fs_write.c:16  static uint16_t fat_offset(uint16_t cl){return (cl&127)<<2;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_147:
    LDXI16 RP0,[RP3+0]
    ANDI R0,127
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    JR L_146
L_148:
    LDI16 RP0,0
L_146:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_fat_get_62:
; C ahn8_fs_write.c:18  static uint16_t fat_get(uint16_t cl,uint16_t *value)
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_150:
L_152:
L_153:
L_154:
L_155:
L_156:
; C ahn8_fs_write.c:21  if(cl<2||cl>=4096)return AHN8_FS_WRITE_PROFILE;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO L_159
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
    JR L_160
L_159:
    LDI16 RP0,1
L_160:
    OR R0,R1
    BEQ L_157
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_149
L_157:
; C ahn8_fs_write.c:22  at=fat_lba(cl);p=fat_offset(cl);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_fat_lba_60
    ADJSP +2
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_fat_offset_61
    ADJSP +2
    STXI16 [RP3+4],RP0
; C ahn8_fs_write.c:23  r=rd(at,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_161
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_149
L_161:
; C ahn8_fs_write.c:24  l=w(blockbuf,p);h=w(blockbuf,p+2)&0x0FFF;
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    ANDI R1,15
    STXI16 [RP3+8],RP0
; C ahn8_fs_write.c:25  r=rd(at+513,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0201
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_163
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_149
L_163:
; C ahn8_fs_write.c:26  if(l!=w(blockbuf,p)||h!=(w(blockbuf,p+2)&0x0FFF))return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_167
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    ANDI R1,15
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
    JR L_168
L_167:
    LDI16 RP0,1
L_168:
    OR R0,R1
    BEQ L_165
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_149
L_165:
; C ahn8_fs_write.c:27  if(h==0x0FFF&&l>=0xFFF8){*value=0xFFFF;return 0;}
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0FFF
    CMP16 RP0,RP1
    BNE L_171
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0xFFF8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_172
L_171:
    LDI16 RP0,0
L_172:
    OR R0,R1
    BEQ L_169
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JMP L_149
L_173:
L_169:
; C ahn8_fs_write.c:28  if(h||(l&&(l<2||l>=4096)))return AHN8_FS_WRITE_PROFILE;
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BNE L_176
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_178
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO L_180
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
    JR L_181
L_180:
    LDI16 RP0,1
L_181:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_179
L_178:
    LDI16 RP0,0
L_179:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_177
L_176:
    LDI16 RP0,1
L_177:
    OR R0,R1
    BEQ L_174
; relaxed conditional jump
    LDI16 RP0,0x010A
    JR L_149
L_174:
; C ahn8_fs_write.c:29  *value=l;return 0;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_149
L_151:
    LDI16 RP0,0
L_149:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_fat_set_63:
; C ahn8_fs_write.c:31  static uint16_t fat_set(uint16_t cl,uint16_t next)
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_183:
L_185:
L_186:
L_187:
L_188:
; C ahn8_fs_write.c:34  at=fat_lba(cl);p=fat_offset(cl);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_fat_lba_60
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_fat_offset_61
    ADJSP +2
    STXI16 [RP3+4],RP0
; C ahn8_fs_write.c:35  for(j=0;j<2;j++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_190:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO +3
    JMP L_192
; C ahn8_fs_write.c:37  r=rd(at+j*513,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0201
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_194
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_182
L_194:
; C ahn8_fs_write.c:38  sw(blockbuf,p,next);
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write.c:39  sw(blockbuf,p+2,(w(blockbuf,p+2)&0xF000)|(next==0xFFFF?0x0FFF:0));
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI R0,0
    ANDI R1,240
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_196
; relaxed conditional jump
    LDI16 RP0,0x0FFF
    JR L_197
L_196:
    LDI16 RP0,0x0000
L_197:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write.c:40  r=wr(at+j*513,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0201
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_198
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_182
L_198:
L_193:
L_191:
; C ahn8_fs_write.c:35  for(j=0;j<2;j++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JMP L_190
L_192:
L_189:
; C ahn8_fs_write.c:42  return 0;
    LDI16 RP0,0x0000
    JR L_182
L_184:
    LDI16 RP0,0
L_182:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_unknown_counts_64:
; C ahn8_fs_write.c:45  static uint16_t unknown_counts(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_201:
L_203:
L_204:
L_205:
; C ahn8_fs_write.c:48  for(at=65;at<=71;at=at+6)
    LDI16 RP0,0x0041
    STXI16 [RP3+0],RP0
L_207:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0047
    CMP16 RP0,RP1
    BLS +3
    JMP L_209
; C ahn8_fs_write.c:50  r=rd(at,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_211
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_200
L_211:
; C ahn8_fs_write.c:51  if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x5252
    CMP16 RP0,RP1
    BNE L_223
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x4161
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_224
L_223:
    LDI16 RP0,1
L_224:
    OR R0,R1
    BNE L_221
; relaxed conditional jump
; C ahn8_fs_write.c:52  w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01E4
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x7272
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:51  if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_222
L_221:
    LDI16 RP0,1
L_222:
; C ahn8_fs_write.c:52  w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
    OR R0,R1
    BNE L_219
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01E6
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x6141
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_220
L_219:
    LDI16 RP0,1
L_220:
    OR R0,R1
    BNE L_217
; relaxed conditional jump
; C ahn8_fs_write.c:53  w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01FC
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:52  w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_218
L_217:
    LDI16 RP0,1
L_218:
; C ahn8_fs_write.c:53  w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
    OR R0,R1
    BNE L_215
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01FE
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0xAA55
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_216
L_215:
    LDI16 RP0,1
L_216:
; C ahn8_fs_write.c:51  if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
    OR R0,R1
    BEQ L_213
; relaxed conditional jump
; C ahn8_fs_write.c:53  w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
    LDI16 RP0,0x0101
    JR L_200
L_213:
; C ahn8_fs_write.c:54  for(i=488;i<496;i++)blockbuf[i]=0xFF;
    LDI16 RP0,0x01E8
    STXI16 [RP3+4],RP0
L_226:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x01F0
    CMP16 RP0,RP1
    BHS L_228
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_227:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_226
L_228:
L_225:
; C ahn8_fs_write.c:55  r=wr(at,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_229
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_200
L_229:
L_210:
L_208:
; C ahn8_fs_write.c:48  for(at=65;at<=71;at=at+6)
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    JMP L_207
L_209:
L_206:
; C ahn8_fs_write.c:57  return 0;
    LDI16 RP0,0x0000
    JR L_200
L_202:
    LDI16 RP0,0
L_200:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_profile_65:
; C ahn8_fs_write.c:59  static uint16_t profile(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_232:
L_234:
; C ahn8_fs_write.c:62  r=ahn8_fs_mount();if(r)return r;
    CALL c_61686E385F66735F6D6F756E74
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_235
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_231
L_235:
; C ahn8_fs_write.c:63  ahn8_fs_close();
    CALL c_61686E385F66735F636C6F7365
; C ahn8_fs_write.c:64  r=rd(0,blockbuf);if(r)return r;
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_237
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_231
L_237:
; C ahn8_fs_write.c:65  if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01C6
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BNE L_245
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01C8
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_246
L_245:
    LDI16 RP0,1
L_246:
    OR R0,R1
    BNE L_243
; relaxed conditional jump
; C ahn8_fs_write.c:66  w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01CA
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0422
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:65  if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_244
L_243:
    LDI16 RP0,1
L_244:
; C ahn8_fs_write.c:66  w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
    OR R0,R1
    BNE L_241
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01CC
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_242
L_241:
    LDI16 RP0,1
L_242:
; C ahn8_fs_write.c:65  if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
    OR R0,R1
    BEQ L_239
; relaxed conditional jump
; C ahn8_fs_write.c:66  w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,0x010A
    JMP L_231
L_239:
; C ahn8_fs_write.c:67  r=rd(64,blockbuf);if(r)return r;
    LDI16 RP0,0x0040
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_247
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_231
L_247:
; C ahn8_fs_write.c:68  if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_269
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x000E
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BNE L_267
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_268
L_267:
    LDI16 RP0,1
L_268:
    OR R0,R1
    BNE L_265
; relaxed conditional jump
; C ahn8_fs_write.c:69  w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0422
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:68  if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_266
L_265:
    LDI16 RP0,1
L_266:
; C ahn8_fs_write.c:69  w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
    OR R0,R1
    BNE L_263
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0022
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
; C ahn8_fs_write.c:70  w(blockbuf,36)!=513||w(blockbuf,38)!=0||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0024
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0201
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:69  w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_262
L_261:
    LDI16 RP0,1
L_262:
; C ahn8_fs_write.c:70  w(blockbuf,36)!=513||w(blockbuf,38)!=0||
    OR R0,R1
    BNE L_259
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0026
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BNE L_257
; relaxed conditional jump
; C ahn8_fs_write.c:71  w(blockbuf,44)!=2||w(blockbuf,46)!=0||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x002C
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:70  w(blockbuf,36)!=513||w(blockbuf,38)!=0||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_258
L_257:
    LDI16 RP0,1
L_258:
; C ahn8_fs_write.c:71  w(blockbuf,44)!=2||w(blockbuf,46)!=0||
    OR R0,R1
    BNE L_255
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x002E
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_256
L_255:
    LDI16 RP0,1
L_256:
    OR R0,R1
    BNE L_253
; relaxed conditional jump
; C ahn8_fs_write.c:72  w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0030
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
; C ahn8_fs_write.c:71  w(blockbuf,44)!=2||w(blockbuf,46)!=0||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_254
L_253:
    LDI16 RP0,1
L_254:
; C ahn8_fs_write.c:72  w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
    OR R0,R1
    BNE L_251
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0032
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_252
L_251:
    LDI16 RP0,1
L_252:
; C ahn8_fs_write.c:68  if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
    OR R0,R1
    BEQ L_249
; relaxed conditional jump
; C ahn8_fs_write.c:72  w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,0x010A
    JMP L_231
L_249:
; C ahn8_fs_write.c:73  if(parent!=2)
    LD16 RP0,[g_parent_1046]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE +3
    JMP L_271
; C ahn8_fs_write.c:75  if(parent<3||parent>=4096)return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_parent_1046]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_276
; relaxed conditional jump
    LD16 RP0,[g_parent_1046]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_277
L_276:
    LDI16 RP0,1
L_277:
    OR R0,R1
    BEQ L_274
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_231
L_274:
; C ahn8_fs_write.c:76  r=rd(1120+parent,blockbuf);if(r)return r;
    LDI16 RP0,0x0460
    LD16 RP1,[g_parent_1046]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_278
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_231
L_278:
; C ahn8_fs_write.c:77  if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,20)||w(blockbuf,26)!=parent)return AHN8_FS_WRITE_PROFI
    LDI16 RP0,g_blockbuf_0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_288
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    INC16 RP0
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
    JR L_289
L_288:
    LDI16 RP0,1
L_289:
    OR R0,R1
    BNE L_286
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_287
L_286:
    LDI16 RP0,1
L_287:
    OR R0,R1
    BNE L_284
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0014
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_285
L_284:
    LDI16 RP0,1
L_285:
    OR R0,R1
    BNE L_282
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x001A
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LD16 RP1,[g_parent_1046]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_283
L_282:
    LDI16 RP0,1
L_283:
    OR R0,R1
    BEQ L_280
; relaxed conditional jump
    LDI16 RP0,0x010A
    JR L_231
L_280:
L_273:
L_271:
; C ahn8_fs_write.c:79  return 0;
    LDI16 RP0,0x0000
    JR L_231
L_233:
    LDI16 RP0,0
L_231:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_name83_66:
; C ahn8_fs_write.c:81  static uint16_t name83(const char *s,uint8_t *out)
    LDI16 RP1,13
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_291:
L_293:
; C ahn8_fs_write.c:83  uint16_t i,n=0,ext=0,dot=0;uint8_t c;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_294:
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_295:
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_296:
L_297:
; C ahn8_fs_write.c:84  for(i=0;i<11;i++)out[i]=32;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_299:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_301
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_300:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_299
L_301:
L_298:
L_303:
; C ahn8_fs_write.c:85  while(*s)
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_305
; C ahn8_fs_write.c:87  c=(uint8_t)*s;s++;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    LDI R1,0
    STXI [RP3+12],R0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
; C ahn8_fs_write.c:88  if(c=='.'){if(dot||!n)return AHN8_FS_FORMAT;dot=1;continue;}
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_307
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BNE L_312
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_313
L_312:
    LDI16 RP0,1
L_313:
    OR R0,R1
    BEQ L_310
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_290
L_310:
    LDI16 RP0,0x0001
    STXI16 [RP3+10],RP0
    JMP L_304
L_309:
L_307:
; C ahn8_fs_write.c:89  if(c>=97&&c<=122)c=c-32;
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_316
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x007A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_317
L_316:
    LDI16 RP0,0
L_317:
    OR R0,R1
    BEQ L_314
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+12],R0
L_314:
; C ahn8_fs_write.c:90  if(!((c>=65&&c<=90)||(c>=48&&c<=57)||c==95||c==45))return AHN8_FS_FORMAT;
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_326
; relaxed conditional jump
    LDXI R0,[RP3+12]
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
    JR L_327
L_326:
    LDI16 RP0,0
L_327:
    OR R0,R1
    BNE L_324
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_328
; relaxed conditional jump
    LDXI R0,[RP3+12]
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
    JR L_329
L_328:
    LDI16 RP0,0
L_329:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_325
L_324:
    LDI16 RP0,1
L_325:
    OR R0,R1
    BNE L_322
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x005F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_323
L_322:
    LDI16 RP0,1
L_323:
    OR R0,R1
    BNE L_320
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x002D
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
    LDI16 RP0,1
L_321:
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_318
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_290
L_318:
; C ahn8_fs_write.c:91  if(dot){if(ext==3)return AHN8_FS_FORMAT;out[8+ext]=c;ext++;}
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_330
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_333
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_290
L_333:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0008
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
L_332:
    JR L_331
L_330:
; C ahn8_fs_write.c:92  else{if(n==8)return AHN8_FS_FORMAT;out[n]=c;n++;}
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_336
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_290
L_336:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
L_335:
L_331:
L_306:
L_304:
; C ahn8_fs_write.c:85  while(*s)
    JMP L_303
L_305:
L_302:
; C ahn8_fs_write.c:94  if(!n||(dot&&!ext))return AHN8_FS_FORMAT;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_340
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_342
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_343
L_342:
    LDI16 RP0,0
L_343:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_341
L_340:
    LDI16 RP0,1
L_341:
    OR R0,R1
    BEQ L_338
; relaxed conditional jump
    LDI16 RP0,0x0101
    JR L_290
L_338:
; C ahn8_fs_write.c:95  return 0;
    LDI16 RP0,0x0000
    JR L_290
L_292:
    LDI16 RP0,0
L_290:
    LDI16 RP1,13
    ADD16 RP3,RP1
    RET

fn_find_67:
; C ahn8_fs_write.c:99  static uint16_t find(const uint8_t *name)
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_345:
L_347:
L_348:
; C ahn8_fs_write.c:101  uint16_t p,i,lfn=0,cl=parent,next,r;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_349:
    LD16 RP0,[g_parent_1046]
    STXI16 [RP3+8],RP0
L_350:
L_351:
L_352:
; C ahn8_fs_write.c:102  slot=512;free_slot=512;associated_lfn=0;dir_count=0;tail=0;
    LDI16 RP0,0x0200
    ST16 [g_slot_1048+0],RP0
    LDI16 RP0,0x0200
    ST16 [g_free_slot_1050+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_associated_lfn_1052+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_dir_count_1060+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_tail_1058+0],RP0
L_354:
; C ahn8_fs_write.c:105  if(++dir_count>8)return AHN8_FS_LIMIT;
    LD16 RP0,[g_dir_count_1060]
    INC16 RP0
    ST16 [g_dir_count_1060+0],RP0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLS L_358
; relaxed conditional jump
    LDI16 RP0,0x0104
    JMP L_344
L_358:
; C ahn8_fs_write.c:106  r=fat_get(cl,&next);if(r)return r;
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_360
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_344
L_360:
; C ahn8_fs_write.c:107  if(!next||next==cl)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_364
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_365
L_364:
    LDI16 RP0,1
L_365:
    OR R0,R1
    BEQ L_362
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_344
L_362:
; C ahn8_fs_write.c:108  r=rd(1120+cl,directory);if(r)return r;tail=cl;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_366
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_344
L_366:
    LDXI16 RP0,[RP3+8]
    ST16 [g_tail_1058+0],RP0
; C ahn8_fs_write.c:109  for(p=0;p<512;p=p+32)
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_369:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_371
; C ahn8_fs_write.c:111  if(!directory[p])
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_373
; C ahn8_fs_write.c:113  if(free_slot==512&&!lfn&&(p<480||next==0xFFFF)){free_slot=p;free_cluster=cl;}
    LD16 RP0,[g_free_slot_1050]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_380
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_381
L_380:
    LDI16 RP0,0
L_381:
    OR R0,R1
    BEQ L_378
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BLO L_382
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_383
L_382:
    LDI16 RP0,1
L_383:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_379
L_378:
    LDI16 RP0,0
L_379:
    OR R0,R1
    BEQ L_376
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    ST16 [g_free_slot_1050+0],RP0
    LDXI16 RP0,[RP3+8]
    ST16 [g_free_cluster_1056+0],RP0
L_384:
L_376:
; C ahn8_fs_write.c:114  tail=0;return 0;
    LDI16 RP0,0x0000
    ST16 [g_tail_1058+0],RP0
    LDI16 RP0,0x0000
    JMP L_344
L_375:
L_373:
; C ahn8_fs_write.c:116  if(directory[p]==0xE5){if(free_slot==512&&!lfn){free_slot=p;free_cluster=cl;}lfn=0;continue;}
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BNE L_385
; relaxed conditional jump
    LD16 RP0,[g_free_slot_1050]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_390
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_391
L_390:
    LDI16 RP0,0
L_391:
    OR R0,R1
    BEQ L_388
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    ST16 [g_free_slot_1050+0],RP0
    LDXI16 RP0,[RP3+8]
    ST16 [g_free_cluster_1056+0],RP0
L_392:
L_388:
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
    JMP L_370
L_387:
L_385:
; C ahn8_fs_write.c:117  if(directory[p+11]==0x0F){lfn=1;continue;}
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    BNE L_393
; relaxed conditional jump
    LDI16 RP0,0x0001
    STXI16 [RP3+6],RP0
    JMP L_370
L_395:
L_393:
; C ahn8_fs_write.c:118  for(i=0;i<11;i++)if(directory[p+i]!=name[i])break;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_397:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_399
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_400
; relaxed conditional jump
    JR L_399
L_400:
L_398:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_397
L_399:
L_396:
; C ahn8_fs_write.c:119  if(i==11){slot=p;dir_cluster=cl;associated_lfn=lfn;return 0;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BNE L_402
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    ST16 [g_slot_1048+0],RP0
    LDXI16 RP0,[RP3+8]
    ST16 [g_dir_cluster_1054+0],RP0
    LDXI16 RP0,[RP3+6]
    ST16 [g_associated_lfn_1052+0],RP0
    LDI16 RP0,0x0000
    JR L_344
L_404:
L_402:
; C ahn8_fs_write.c:120  lfn=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_372:
L_370:
; C ahn8_fs_write.c:109  for(p=0;p<512;p=p+32)
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    JMP L_369
L_371:
L_368:
; C ahn8_fs_write.c:122  if(next==0xFFFF){if(lfn)tail=0;return 0;}
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_405
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_408
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_tail_1058+0],RP0
L_408:
    LDI16 RP0,0x0000
    JR L_344
L_407:
L_405:
; C ahn8_fs_write.c:123  cl=next;
    LDXI16 RP0,[RP3+10]
    STXI16 [RP3+8],RP0
L_357:
L_355:
; C ahn8_fs_write.c:103  for(;;)
    JMP L_354
L_356:
L_353:
L_346:
    LDI16 RP0,0
L_344:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_writable_entry_68:
; C ahn8_fs_write.c:126  static uint16_t writable_entry(void)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_411:
; C ahn8_fs_write.c:128  if(slot==512)return AHN8_FS_NOT_FOUND;
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_413
; relaxed conditional jump
    LDI16 RP0,0x0107
    JR L_410
L_413:
; C ahn8_fs_write.c:129  if(associated_lfn||(directory[slot+11]&0x1F))return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_associated_lfn_1052]
    OR R0,R1
    BNE L_417
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,31
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_418
L_417:
    LDI16 RP0,1
L_418:
    OR R0,R1
    BEQ L_415
; relaxed conditional jump
    LDI16 RP0,0x010A
    JR L_410
L_415:
; C ahn8_fs_write.c:130  return 0;
    LDI16 RP0,0x0000
    JR L_410
L_412:
    LDI16 RP0,0
L_410:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_alloc_69:
; C ahn8_fs_write.c:134  static uint16_t alloc(uint16_t start,uint16_t *cl)
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_420:
L_422:
L_423:
L_424:
L_425:
L_426:
; C ahn8_fs_write.c:137  for(i=start>>7;i<32;i++)
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_428:
    SHR R1
    RCR R0
    DEC R2
    BNE L_428
    STXI16 [RP3+4],RP0
L_429:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO +3
    JMP L_431
; C ahn8_fs_write.c:139  r=rd(96+i,blockbuf);if(r)return r;
    LDI16 RP0,0x0060
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_433
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_419
L_433:
; C ahn8_fs_write.c:140  p=i==(start>>7)?fat_offset(start):0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_437:
    SHR R1
    RCR R0
    DEC R2
    BNE L_437
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_435
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_fat_offset_61
    ADJSP +2
    JR L_436
L_435:
    LDI16 RP0,0x0000
L_436:
    STXI16 [RP3+6],RP0
L_439:
; C ahn8_fs_write.c:141  for(;p<512;p=p+4)
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_441
; C ahn8_fs_write.c:143  if(!w(blockbuf,p)&&!(w(blockbuf,p+2)&0x0FFF))
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_445
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    ANDI R1,15
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_446
L_445:
    LDI16 RP0,0
L_446:
    OR R0,R1
    BEQ L_443
; relaxed conditional jump
; C ahn8_fs_write.c:145  j=i*128+(p>>2);r=fat_get(j,&k);if(r)return r;
    LDXI16 RP0,[RP3+4]
    LDI R2,7
L_448:
    SHL R0
    RCL R1
    DEC R2
    BNE L_448
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_449
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_419
L_449:
; C ahn8_fs_write.c:146  if(k)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_451
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_419
L_451:
; C ahn8_fs_write.c:147  *cl=j;return 0;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_419
L_447:
L_443:
L_442:
L_440:
; C ahn8_fs_write.c:141  for(;p<512;p=p+4)
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    JMP L_439
L_441:
L_438:
L_432:
L_430:
; C ahn8_fs_write.c:137  for(i=start>>7;i<32;i++)
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JMP L_429
L_431:
L_427:
; C ahn8_fs_write.c:151  return AHN8_FS_NO_SPACE;
    LDI16 RP0,0x0109
    JR L_419
L_421:
    LDI16 RP0,0
L_419:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_old_file_70:
; C ahn8_fs_write.c:154  static uint16_t old_file(uint16_t max)
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_454:
L_456:
L_457:
L_458:
L_459:
L_460:
L_461:
; C ahn8_fs_write.c:157  size=w(directory,slot+28);cl=w(directory,slot+26);
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    STXI16 [RP3+4],RP0
; C ahn8_fs_write.c:158  if(w(directory,slot+30)||w(directory,slot+20)||size>max||
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    BNE L_470
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_471
L_470:
    LDI16 RP0,1
L_471:
    OR R0,R1
    BNE L_468
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_469
L_468:
    LDI16 RP0,1
L_469:
    OR R0,R1
    BNE L_466
; relaxed conditional jump
; C ahn8_fs_write.c:159  (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_472
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_473
L_472:
    LDI16 RP0,0
L_473:
; C ahn8_fs_write.c:158  if(w(directory,slot+30)||w(directory,slot+20)||size>max||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_467
L_466:
    LDI16 RP0,1
L_467:
; C ahn8_fs_write.c:159  (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    OR R0,R1
    BNE L_464
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_474
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_476
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_477
L_476:
    LDI16 RP0,1
L_477:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_475
L_474:
    LDI16 RP0,0
L_475:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_465
L_464:
    LDI16 RP0,1
L_465:
; C ahn8_fs_write.c:158  if(w(directory,slot+30)||w(directory,slot+20)||size>max||
    OR R0,R1
    BEQ L_462
; relaxed conditional jump
; C ahn8_fs_write.c:159  (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,0x010A
    JMP L_453
L_462:
; C ahn8_fs_write.c:160  n=(size+511)>>9;oldcount=n;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x01FF
    ADD16 RP0,RP1
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    ST16 [g_oldcount_1142+0],RP0
; C ahn8_fs_write.c:161  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_479:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BLO +3
    JMP L_481
; C ahn8_fs_write.c:163  if(cl<3||cl>=4096)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_485
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_486
L_485:
    LDI16 RP0,1
L_486:
    OR R0,R1
    BEQ L_483
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_453
L_483:
; C ahn8_fs_write.c:164  oldchain[i]=cl;r=fat_get(cl,&next);if(r)return r;
    LDI16 RP0,g_oldchain_1078
    LDXI16 RP1,[RP3+10]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_487
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_453
L_487:
; C ahn8_fs_write.c:165  if(i+1==n){if(next!=0xFFFF)return AHN8_FS_CHAIN;}
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    LDXI16 RP1,[RP3+6]
    CMP16 RP0,RP1
    BNE L_489
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_492
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_453
L_492:
L_491:
    JR L_490
L_489:
; C ahn8_fs_write.c:166  else if(next<3||next>=4096)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_496
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_497
L_496:
    LDI16 RP0,1
L_497:
    OR R0,R1
    BEQ L_494
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_453
L_494:
L_490:
; C ahn8_fs_write.c:167  cl=next;
    LDXI16 RP0,[RP3+12]
    STXI16 [RP3+4],RP0
L_482:
L_480:
; C ahn8_fs_write.c:161  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JMP L_479
L_481:
L_478:
; C ahn8_fs_write.c:169  return 0;
    LDI16 RP0,0x0000
    JR L_453
L_455:
    LDI16 RP0,0
L_453:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_release_old_71:
; C ahn8_fs_write.c:171  static uint16_t release_old(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_499:
L_501:
L_502:
; C ahn8_fs_write.c:173  uint16_t i,r;for(i=0;i<oldcount;i++){r=fat_set(oldchain[i],0);if(r)return r;}return 0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_504:
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[g_oldcount_1142]
    CMP16 RP0,RP1
    BHS L_506
; relaxed conditional jump
    LDI16 RP0,g_oldchain_1078
    LDXI16 RP1,[RP3+0]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_508
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_498
L_508:
L_507:
L_505:
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    JR L_504
L_506:
L_503:
    LDI16 RP0,0x0000
    JR L_498
L_500:
    LDI16 RP0,0
L_498:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_store_72:
; C ahn8_fs_write.c:177  static uint16_t store(const char *name,const uint8_t *data,uint16_t size,uint16_t replace)
    LDI16 RP1,32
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
L_511:
L_513:
L_514:
L_515:
L_516:
L_517:
; C ahn8_fs_write.c:179  uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc;
    LDI16 RP0,0x0000
    STXI16 [RP3+18],RP0
L_518:
L_519:
    LDI16 RP0,0x0003
    STXI16 [RP3+22],RP0
L_520:
    LDI16 RP0,0x0000
    STXI16 [RP3+24],RP0
L_521:
L_522:
; C ahn8_fs_write.c:180  if(size>4096)return AHN8_FS_LIMIT;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    BLS L_523
; relaxed conditional jump
    LDI16 RP0,0x0104
    JMP L_510
L_523:
; C ahn8_fs_write.c:181  r=name83(name,newname);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_newname_1035
    PUSH16 RP0
    CALL fn_name83_66
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_525
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_525:
; C ahn8_fs_write.c:182  r=profile();if(r)return r;r=find(newname);if(r)return r;
    CALL fn_profile_65
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_527
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_527:
    LDI16 RP0,g_newname_1035
    PUSH16 RP0
    CALL fn_find_67
    ADJSP +2
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_529
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_529:
; C ahn8_fs_write.c:183  oldcount=0;
    LDI16 RP0,0x0000
    ST16 [g_oldcount_1142+0],RP0
; C ahn8_fs_write.c:184  if(slot!=512)
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BEQ L_531
; relaxed conditional jump
; C ahn8_fs_write.c:186  if(replace!=1)return AHN8_FS_EXISTS;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_534
; relaxed conditional jump
    LDI16 RP0,0x0108
    JMP L_510
L_534:
; C ahn8_fs_write.c:187  r=writable_entry();if(r)return r;r=old_file(4096);if(r)return r;
    CALL fn_writable_entry_68
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_536
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_536:
    LDI16 RP0,0x1000
    PUSH16 RP0
    CALL fn_old_file_70
    ADJSP +2
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_538
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_538:
; C ahn8_fs_write.c:188  p=slot;dc=dir_cluster;was_end=0;
    LD16 RP0,[g_slot_1048]
    STXI16 [RP3+10],RP0
    LD16 RP0,[g_dir_cluster_1054]
    STXI16 [RP3+26],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+20],RP0
L_533:
    JMP L_532
L_531:
; C ahn8_fs_write.c:192  p=free_slot;dc=free_cluster;
    LD16 RP0,[g_free_slot_1050]
    STXI16 [RP3+10],RP0
    LD16 RP0,[g_free_cluster_1056]
    STXI16 [RP3+26],RP0
; C ahn8_fs_write.c:193  if(p==512)
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BEQ +3
    JMP L_541
; C ahn8_fs_write.c:195  if(dir_count>=8)return AHN8_FS_NO_SPACE;
    LD16 RP0,[g_dir_count_1060]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLO L_544
; relaxed conditional jump
    LDI16 RP0,0x0109
    JMP L_510
L_544:
; C ahn8_fs_write.c:196  if(!tail)return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_tail_1058]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_546
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_510
L_546:
; C ahn8_fs_write.c:198  r=fat_get(tail,&j);if(r)return r;if(j!=0xFFFF)return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_tail_1058]
    PUSH16 RP0
    LDI16 RP0,14
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_548
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_548:
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_550
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_510
L_550:
; C ahn8_fs_write.c:199  r=alloc(start,&grow);if(r)return r;start=grow+1;
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_alloc_69
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_552
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_552:
    LDXI16 RP0,[RP3+24]
    INC16 RP0
    STXI16 [RP3+22],RP0
; C ahn8_fs_write.c:200  p=0;dc=grow;was_end=1;
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+24]
    STXI16 [RP3+26],RP0
    LDI16 RP0,0x0001
    STXI16 [RP3+20],RP0
L_543:
    JR L_542
L_541:
; C ahn8_fs_write.c:204  r=rd(1120+dc,directory);if(r)return r;was_end=!directory[p];
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_555
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_555:
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    STXI16 [RP3+20],RP0
L_554:
L_542:
L_540:
L_532:
; C ahn8_fs_write.c:207  n=replace==2?1:(size+511)>>9;
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_557
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_558
L_557:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x01FF
    ADD16 RP0,RP1
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
L_558:
    STXI16 [RP3+16],RP0
; C ahn8_fs_write.c:208  for(i=0;i<n;i++){r=alloc(start,&newchain[i]);if(r)return r;start=newchain[i]+1;}
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_560:
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+16]
    CMP16 RP0,RP1
    BHS L_562
; relaxed conditional jump
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+12]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_alloc_69
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_564
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_564:
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+12]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    STXI16 [RP3+22],RP0
L_563:
L_561:
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_560
L_562:
L_559:
; C ahn8_fs_write.c:209  r=unknown_counts();if(r)return r;
    CALL fn_unknown_counts_64
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_566
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_566:
; C ahn8_fs_write.c:210  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_569:
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+16]
    CMP16 RP0,RP1
    BLO +3
    JMP L_571
; C ahn8_fs_write.c:212  uint16_t off=i<<9,bytes=size-off;if(bytes>512)bytes=512;
    LDXI16 RP0,[RP3+12]
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    STXI16 [RP3+28],RP0
L_573:
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+28]
    SUB16 RP0,RP1
    STXI16 [RP3+30],RP0
L_574:
    LDXI16 RP0,[RP3+30]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_575
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+30],RP0
L_575:
; C ahn8_fs_write.c:213  ahn8_fs_copy(data+off,blockbuf,bytes);for(j=bytes;j<512;j++)blockbuf[j]=0;
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+28]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+30]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
    LDXI16 RP0,[RP3+30]
    STXI16 [RP3+14],RP0
L_578:
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_580
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_579:
    LDXI16 RP0,[RP3+14]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+14],RP0
    MOV16 RP0,RP2
    JR L_578
L_580:
L_577:
; C ahn8_fs_write.c:214  if(replace==2)
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_581
; C ahn8_fs_write.c:216  for(j=0;j<22;j++){if(j<11)blockbuf[j]=32;else blockbuf[32+j-11]=32;}
    LDI16 RP0,0x0000
    STXI16 [RP3+14],RP0
L_585:
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0016
    CMP16 RP0,RP1
    BHS L_587
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_589
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JR L_590
L_589:
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDXI16 RP1,[RP3+14]
    ADD16 RP0,RP1
    LDI16 RP1,0x000B
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_590:
L_588:
L_586:
    LDXI16 RP0,[RP3+14]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+14],RP0
    MOV16 RP0,RP2
    JR L_585
L_587:
L_584:
; C ahn8_fs_write.c:217  blockbuf[0]=46;blockbuf[32]=46;blockbuf[33]=46;
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x0021
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_fs_write.c:218  blockbuf[11]=16;blockbuf[43]=16;
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x002B
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_fs_write.c:219  sw(blockbuf,26,newchain[0]);sw(blockbuf,58,parent==2?0:parent);
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x001A
    PUSH16 RP0
    LDI16 RP0,g_newchain_1062
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x003A
    PUSH16 RP0
    LD16 RP0,[g_parent_1046]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_591
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_592
L_591:
    LD16 RP0,[g_parent_1046]
L_592:
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
L_583:
L_581:
; C ahn8_fs_write.c:221  r=wr(1120+newchain[i],blockbuf);if(r)return r;
    LDI16 RP0,0x0460
    PUSH16 RP0
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+12]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_593
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_593:
L_572:
L_570:
; C ahn8_fs_write.c:210  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JMP L_569
L_571:
L_568:
; C ahn8_fs_write.c:223  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_596:
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+16]
    CMP16 RP0,RP1
    BHS L_598
; relaxed conditional jump
; C ahn8_fs_write.c:225  j=i+1==n?0xFFFF:newchain[i+1];r=fat_set(newchain[i],j);if(r)return r;
    LDXI16 RP0,[RP3+12]
    INC16 RP0
    LDXI16 RP1,[RP3+16]
    CMP16 RP0,RP1
    BNE L_600
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    JR L_601
L_600:
    LDI16 RP0,g_newchain_1062
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
L_601:
    STXI16 [RP3+14],RP0
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+12]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_602
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_602:
L_599:
L_597:
; C ahn8_fs_write.c:223  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_596
L_598:
L_595:
; C ahn8_fs_write.c:227  if(n)cl=newchain[0];
    LDXI16 RP0,[RP3+16]
    OR R0,R1
    BEQ L_604
; relaxed conditional jump
    LDI16 RP0,g_newchain_1062
    LDX16 RP0,[RP0]
    STXI16 [RP3+18],RP0
L_604:
; C ahn8_fs_write.c:228  if(grow)
    LDXI16 RP0,[RP3+24]
    OR R0,R1
    BNE +3
    JMP L_606
; C ahn8_fs_write.c:230  for(i=0;i<512;i++)directory[i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_610:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_612
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_611:
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_610
L_612:
L_609:
; C ahn8_fs_write.c:231  r=wr(1120+grow,directory);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_613
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_613:
; C ahn8_fs_write.c:232  r=fat_set(grow,0xFFFF);if(r)return r;
    LDXI16 RP0,[RP3+24]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_615
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_615:
; C ahn8_fs_write.c:233  r=fat_set(tail,grow);if(r)return r;
    LD16 RP0,[g_tail_1058]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_617
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_617:
L_608:
    JR L_607
L_606:
; C ahn8_fs_write.c:235  else{r=rd(1120+dc,directory);if(r)return r;}
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_620
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_510
L_620:
L_619:
L_607:
; C ahn8_fs_write.c:236  for(i=0;i<32;i++)directory[p+i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_623:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BHS L_625
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_624:
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_623
L_625:
L_622:
; C ahn8_fs_write.c:237  for(i=0;i<11;i++)directory[p+i]=newname[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
L_627:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_629
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_newname_1035
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_628:
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_627
L_629:
L_626:
; C ahn8_fs_write.c:238  directory[p+11]=replace==2?16:32;
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_630
; relaxed conditional jump
    LDI16 RP0,0x0010
    JR L_631
L_630:
    LDI16 RP0,0x0020
L_631:
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_fs_write.c:239  sw(directory,p+16,0x5D91);sw(directory,p+18,0x5D91);sw(directory,p+24,0x5D91);
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0012
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write.c:240  sw(directory,p+26,cl);sw(directory,p+28,size);
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+18]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write.c:241  if(was_end&&p<480)directory[p+32]=0;
    LDXI16 RP0,[RP3+20]
    OR R0,R1
    BEQ L_634
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_635
L_634:
    LDI16 RP0,0
L_635:
    OR R0,R1
    BEQ L_632
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_632:
; C ahn8_fs_write.c:242  r=wr(1120+dc,directory);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_636
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_510
L_636:
; C ahn8_fs_write.c:243  return release_old();
    CALL fn_release_old_71
    JR L_510
L_512:
    LDI16 RP0,0
L_510:
    LDI16 RP1,32
    ADD16 RP3,RP1
    RET

fn_remove_at_73:
; C ahn8_fs_write.c:263  static uint16_t remove_at(uint16_t dir,const char *name,uint16_t max)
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
    STXI16 [RP3+4],RP0
L_639:
L_641:
L_642:
L_643:
; C ahn8_fs_write.c:266  parent=dir;r=name83(name,oldname);if(r)return r;
    LDXI16 RP0,[RP3+0]
    ST16 [g_parent_1046+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,g_oldname_1024
    PUSH16 RP0
    CALL fn_name83_66
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_644
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_638
L_644:
; C ahn8_fs_write.c:267  r=profile();if(r)return r;r=find(oldname);if(r)return r;
    CALL fn_profile_65
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_646
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_638
L_646:
    LDI16 RP0,g_oldname_1024
    PUSH16 RP0
    CALL fn_find_67
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_648
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_638
L_648:
; C ahn8_fs_write.c:268  r=writable_entry();if(r)return r;p=slot;dc=dir_cluster;
    CALL fn_writable_entry_68
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_650
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_638
L_650:
    LD16 RP0,[g_slot_1048]
    STXI16 [RP3+8],RP0
    LD16 RP0,[g_dir_cluster_1054]
    STXI16 [RP3+10],RP0
; C ahn8_fs_write.c:269  r=old_file(max);if(r)return r;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL fn_old_file_70
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_652
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_638
L_652:
; C ahn8_fs_write.c:270  r=unknown_counts();if(r)return r;
    CALL fn_unknown_counts_64
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_654
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_638
L_654:
; C ahn8_fs_write.c:271  directory[p]=0xE5;r=wr(1120+dc,directory);if(r)return r;
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00E5
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_656
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_638
L_656:
; C ahn8_fs_write.c:272  return release_old();
    CALL fn_release_old_71
    JR L_638
L_640:
    LDI16 RP0,0
L_638:
    LDI16 RP1,12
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
