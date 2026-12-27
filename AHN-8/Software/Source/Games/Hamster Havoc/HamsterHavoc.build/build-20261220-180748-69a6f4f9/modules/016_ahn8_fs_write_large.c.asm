; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F73645F72656164
.extern c_61686E385F73645F7772697465
.extern c_61686E385F62616E6B5F63757272656E74
.extern c_61686E385F66735F6D6F756E74
.extern c_61686E385F66735F636C6F7365
.global c_61686E385F66735F7265706C6163655F62616E6B65645F6174
.extern c_61686E385F66735F636F7079
.global c_61686E385F66735F7265706C6163655F62616E6B6564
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
.space 64
g_oldchain_1126:
.space 64
g_oldcount_1190:
.space 2
.section .text
__module_init:
; C ahn8_fs_write_large.c:9  static uint16_t parent=2;
    LDI16 RP0,0x0002
    ST16 [g_parent_1046+0],RP0
    RET

c_61686E385F66735F7265706C6163655F62616E6B65645F6174:
; C ahn8_fs.h:46  uint16_t ahn8_fs_replace_banked_at(uint16_t dir,const char *name,uint16_t size);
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
L_2:
; C ahn8_fs_write_large.c:244  uint16_t ahn8_fs_replace_banked_at(uint16_t dir,const char *name,uint16_t size){parent=dir;return store(name,size,1);}
    LDXI16 RP0,[RP3+0]
    ST16 [g_parent_1046+0],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_store_72
    ADJSP +6
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_rd_56:
; C ahn8_fs_write_large.c:12  static uint16_t rd(uint16_t lba,uint8_t *p){return ahn8_sd_read(lba,0,p);}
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
L_5:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F73645F72656164
    ADJSP +6
    JR L_4
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_wr_57:
; C ahn8_fs_write_large.c:13  static uint16_t wr(uint16_t lba,uint8_t *p){return ahn8_sd_write(lba,0,p);}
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
L_8:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F73645F7772697465
    ADJSP +6
    JR L_7
L_9:
    LDI16 RP0,0
L_7:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_w_58:
; C ahn8_fs_write_large.c:14  static uint16_t w(const uint8_t *p,uint16_t i){return (uint16_t)p[i]|((uint16_t)p[i+1]<<8);}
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
L_11:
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
    JR L_10
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_sw_59:
; C ahn8_fs_write_large.c:15  static void sw(uint8_t *p,uint16_t i,uint16_t v){p[i]=(uint8_t)v;p[i+1]=(uint8_t)(v>>8);}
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
L_14:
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
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_fat_lba_60:
; C ahn8_fs_write_large.c:16  static uint16_t fat_lba(uint16_t cl){return 96+(cl>>7);}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_17:
    LDI16 RP0,0x0060
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_19:
    SHR R1
    RCR R0
    DEC R2
    BNE L_19
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JR L_16
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_fat_offset_61:
; C ahn8_fs_write_large.c:17  static uint16_t fat_offset(uint16_t cl){return (cl&127)<<2;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_21:
    LDXI16 RP0,[RP3+0]
    ANDI R0,127
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    JR L_20
L_22:
    LDI16 RP0,0
L_20:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_fat_get_62:
; C ahn8_fs_write_large.c:19  static uint16_t fat_get(uint16_t cl,uint16_t *value)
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
L_24:
L_26:
L_27:
L_28:
L_29:
L_30:
; C ahn8_fs_write_large.c:22  if(cl<2||cl>=4096)return AHN8_FS_WRITE_PROFILE;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO L_33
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
    JR L_34
L_33:
    LDI16 RP0,1
L_34:
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_23
L_31:
; C ahn8_fs_write_large.c:23  at=fat_lba(cl);p=fat_offset(cl);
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
; C ahn8_fs_write_large.c:24  r=rd(at,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_23
L_35:
; C ahn8_fs_write_large.c:25  l=w(blockbuf,p);h=w(blockbuf,p+2)&0x0FFF;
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
; C ahn8_fs_write_large.c:26  r=rd(at+513,blockbuf);if(r)return r;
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
    BEQ L_37
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_23
L_37:
; C ahn8_fs_write_large.c:27  if(l!=w(blockbuf,p)||h!=(w(blockbuf,p+2)&0x0FFF))return AHN8_FS_CHAIN;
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
    BNE L_41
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
    JR L_42
L_41:
    LDI16 RP0,1
L_42:
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_23
L_39:
; C ahn8_fs_write_large.c:28  if(h==0x0FFF&&l>=0xFFF8){*value=0xFFFF;return 0;}
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0FFF
    CMP16 RP0,RP1
    BNE L_45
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
    JR L_46
L_45:
    LDI16 RP0,0
L_46:
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JMP L_23
L_47:
L_43:
; C ahn8_fs_write_large.c:29  if(h||(l&&(l<2||l>=4096)))return AHN8_FS_WRITE_PROFILE;
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BNE L_50
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO L_54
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
    JR L_55
L_54:
    LDI16 RP0,1
L_55:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_53
L_52:
    LDI16 RP0,0
L_53:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_51
L_50:
    LDI16 RP0,1
L_51:
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDI16 RP0,0x010A
    JR L_23
L_48:
; C ahn8_fs_write_large.c:30  *value=l;return 0;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_23
L_25:
    LDI16 RP0,0
L_23:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_fat_set_63:
; C ahn8_fs_write_large.c:32  static uint16_t fat_set(uint16_t cl,uint16_t next)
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
L_57:
L_59:
L_60:
L_61:
L_62:
; C ahn8_fs_write_large.c:35  at=fat_lba(cl);p=fat_offset(cl);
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
; C ahn8_fs_write_large.c:36  for(j=0;j<2;j++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_64:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO +3
    JMP L_66
; C ahn8_fs_write_large.c:38  r=rd(at+j*513,blockbuf);if(r)return r;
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
    BEQ L_68
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_56
L_68:
; C ahn8_fs_write_large.c:39  sw(blockbuf,p,next);
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write_large.c:40  sw(blockbuf,p+2,(w(blockbuf,p+2)&0xF000)|(next==0xFFFF?0x0FFF:0));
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
    BNE L_70
; relaxed conditional jump
    LDI16 RP0,0x0FFF
    JR L_71
L_70:
    LDI16 RP0,0x0000
L_71:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write_large.c:41  r=wr(at+j*513,blockbuf);if(r)return r;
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
    BEQ L_72
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_56
L_72:
L_67:
L_65:
; C ahn8_fs_write_large.c:36  for(j=0;j<2;j++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JMP L_64
L_66:
L_63:
; C ahn8_fs_write_large.c:43  return 0;
    LDI16 RP0,0x0000
    JR L_56
L_58:
    LDI16 RP0,0
L_56:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_unknown_counts_64:
; C ahn8_fs_write_large.c:46  static uint16_t unknown_counts(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_75:
L_77:
L_78:
L_79:
; C ahn8_fs_write_large.c:49  for(at=65;at<=71;at=at+6)
    LDI16 RP0,0x0041
    STXI16 [RP3+0],RP0
L_81:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0047
    CMP16 RP0,RP1
    BLS +3
    JMP L_83
; C ahn8_fs_write_large.c:51  r=rd(at,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_74
L_85:
; C ahn8_fs_write_large.c:52  if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x5252
    CMP16 RP0,RP1
    BNE L_97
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
    JR L_98
L_97:
    LDI16 RP0,1
L_98:
    OR R0,R1
    BNE L_95
; relaxed conditional jump
; C ahn8_fs_write_large.c:53  w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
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
; C ahn8_fs_write_large.c:52  if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_96
L_95:
    LDI16 RP0,1
L_96:
; C ahn8_fs_write_large.c:53  w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
    OR R0,R1
    BNE L_93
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
    JR L_94
L_93:
    LDI16 RP0,1
L_94:
    OR R0,R1
    BNE L_91
; relaxed conditional jump
; C ahn8_fs_write_large.c:54  w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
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
; C ahn8_fs_write_large.c:53  w(blockbuf,484)!=0x7272||w(blockbuf,486)!=0x6141||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_92
L_91:
    LDI16 RP0,1
L_92:
; C ahn8_fs_write_large.c:54  w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
    OR R0,R1
    BNE L_89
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
    JR L_90
L_89:
    LDI16 RP0,1
L_90:
; C ahn8_fs_write_large.c:52  if(w(blockbuf,0)!=0x5252||w(blockbuf,2)!=0x4161||
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
; C ahn8_fs_write_large.c:54  w(blockbuf,508)!=0||w(blockbuf,510)!=0xAA55)return AHN8_FS_FORMAT;
    LDI16 RP0,0x0101
    JR L_74
L_87:
; C ahn8_fs_write_large.c:55  for(i=488;i<496;i++)blockbuf[i]=0xFF;
    LDI16 RP0,0x01E8
    STXI16 [RP3+4],RP0
L_100:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x01F0
    CMP16 RP0,RP1
    BHS L_102
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00FF
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_101:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_100
L_102:
L_99:
; C ahn8_fs_write_large.c:56  r=wr(at,blockbuf);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_103
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_74
L_103:
L_84:
L_82:
; C ahn8_fs_write_large.c:49  for(at=65;at<=71;at=at+6)
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    JMP L_81
L_83:
L_80:
; C ahn8_fs_write_large.c:58  return 0;
    LDI16 RP0,0x0000
    JR L_74
L_76:
    LDI16 RP0,0
L_74:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_profile_65:
; C ahn8_fs_write_large.c:60  static uint16_t profile(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_106:
L_108:
; C ahn8_fs_write_large.c:63  r=ahn8_fs_mount();if(r)return r;
    CALL c_61686E385F66735F6D6F756E74
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_105
L_109:
; C ahn8_fs_write_large.c:64  ahn8_fs_close();
    CALL c_61686E385F66735F636C6F7365
; C ahn8_fs_write_large.c:65  r=rd(0,blockbuf);if(r)return r;
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_111
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_105
L_111:
; C ahn8_fs_write_large.c:66  if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDI16 RP0,0x01C6
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BNE L_119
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
    JR L_120
L_119:
    LDI16 RP0,1
L_120:
    OR R0,R1
    BNE L_117
; relaxed conditional jump
; C ahn8_fs_write_large.c:67  w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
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
; C ahn8_fs_write_large.c:66  if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_118
L_117:
    LDI16 RP0,1
L_118:
; C ahn8_fs_write_large.c:67  w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
    OR R0,R1
    BNE L_115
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
    JR L_116
L_115:
    LDI16 RP0,1
L_116:
; C ahn8_fs_write_large.c:66  if(w(blockbuf,454)!=64||w(blockbuf,456)!=0||
    OR R0,R1
    BEQ L_113
; relaxed conditional jump
; C ahn8_fs_write_large.c:67  w(blockbuf,458)!=1058||w(blockbuf,460)!=1)return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,0x010A
    JMP L_105
L_113:
; C ahn8_fs_write_large.c:68  r=rd(64,blockbuf);if(r)return r;
    LDI16 RP0,0x0040
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_121
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_105
L_121:
; C ahn8_fs_write_large.c:69  if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
    LDI16 RP0,g_blockbuf_0
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_143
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
    JR L_144
L_143:
    LDI16 RP0,1
L_144:
    OR R0,R1
    BNE L_141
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
    JR L_142
L_141:
    LDI16 RP0,1
L_142:
    OR R0,R1
    BNE L_139
; relaxed conditional jump
; C ahn8_fs_write_large.c:70  w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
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
; C ahn8_fs_write_large.c:69  if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_140
L_139:
    LDI16 RP0,1
L_140:
; C ahn8_fs_write_large.c:70  w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
    OR R0,R1
    BNE L_137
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
    JR L_138
L_137:
    LDI16 RP0,1
L_138:
    OR R0,R1
    BNE L_135
; relaxed conditional jump
; C ahn8_fs_write_large.c:71  w(blockbuf,36)!=513||w(blockbuf,38)!=0||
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
; C ahn8_fs_write_large.c:70  w(blockbuf,32)!=1058||w(blockbuf,34)!=1||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_136
L_135:
    LDI16 RP0,1
L_136:
; C ahn8_fs_write_large.c:71  w(blockbuf,36)!=513||w(blockbuf,38)!=0||
    OR R0,R1
    BNE L_133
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
    JR L_134
L_133:
    LDI16 RP0,1
L_134:
    OR R0,R1
    BNE L_131
; relaxed conditional jump
; C ahn8_fs_write_large.c:72  w(blockbuf,44)!=2||w(blockbuf,46)!=0||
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
; C ahn8_fs_write_large.c:71  w(blockbuf,36)!=513||w(blockbuf,38)!=0||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_132
L_131:
    LDI16 RP0,1
L_132:
; C ahn8_fs_write_large.c:72  w(blockbuf,44)!=2||w(blockbuf,46)!=0||
    OR R0,R1
    BNE L_129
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
    JR L_130
L_129:
    LDI16 RP0,1
L_130:
    OR R0,R1
    BNE L_127
; relaxed conditional jump
; C ahn8_fs_write_large.c:73  w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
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
; C ahn8_fs_write_large.c:72  w(blockbuf,44)!=2||w(blockbuf,46)!=0||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_128
L_127:
    LDI16 RP0,1
L_128:
; C ahn8_fs_write_large.c:73  w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
    OR R0,R1
    BNE L_125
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
    JR L_126
L_125:
    LDI16 RP0,1
L_126:
; C ahn8_fs_write_large.c:69  if(blockbuf[13]!=1||w(blockbuf,14)!=32||blockbuf[16]!=2||
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
; C ahn8_fs_write_large.c:73  w(blockbuf,48)!=1||w(blockbuf,50)!=6)return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,0x010A
    JMP L_105
L_123:
; C ahn8_fs_write_large.c:74  if(parent!=2)
    LD16 RP0,[g_parent_1046]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE +3
    JMP L_145
; C ahn8_fs_write_large.c:76  if(parent<3||parent>=4096)return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_parent_1046]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_150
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
    JR L_151
L_150:
    LDI16 RP0,1
L_151:
    OR R0,R1
    BEQ L_148
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_105
L_148:
; C ahn8_fs_write_large.c:77  r=rd(1120+parent,blockbuf);if(r)return r;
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
    BEQ L_152
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JMP L_105
L_152:
; C ahn8_fs_write_large.c:78  if(blockbuf[0]!=46||blockbuf[1]!=32||blockbuf[11]!=16||w(blockbuf,20)||w(blockbuf,26)!=parent)return AHN8_FS_WRITE_PROFI
    LDI16 RP0,g_blockbuf_0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_162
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
    JR L_163
L_162:
    LDI16 RP0,1
L_163:
    OR R0,R1
    BNE L_160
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
    JR L_161
L_160:
    LDI16 RP0,1
L_161:
    OR R0,R1
    BNE L_158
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
    JR L_159
L_158:
    LDI16 RP0,1
L_159:
    OR R0,R1
    BNE L_156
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
    JR L_157
L_156:
    LDI16 RP0,1
L_157:
    OR R0,R1
    BEQ L_154
; relaxed conditional jump
    LDI16 RP0,0x010A
    JR L_105
L_154:
L_147:
L_145:
; C ahn8_fs_write_large.c:80  return 0;
    LDI16 RP0,0x0000
    JR L_105
L_107:
    LDI16 RP0,0
L_105:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_name83_66:
; C ahn8_fs_write_large.c:82  static uint16_t name83(const char *s,uint8_t *out)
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
L_165:
L_167:
; C ahn8_fs_write_large.c:84  uint16_t i,n=0,ext=0,dot=0;uint8_t c;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_168:
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_169:
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_170:
L_171:
; C ahn8_fs_write_large.c:85  for(i=0;i<11;i++)out[i]=32;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_173:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_175
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0020
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_174:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_173
L_175:
L_172:
L_177:
; C ahn8_fs_write_large.c:86  while(*s)
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_179
; C ahn8_fs_write_large.c:88  c=(uint8_t)*s;s++;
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
; C ahn8_fs_write_large.c:89  if(c=='.'){if(dot||!n)return AHN8_FS_FORMAT;dot=1;continue;}
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    BNE L_181
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BNE L_186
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
    JR L_187
L_186:
    LDI16 RP0,1
L_187:
    OR R0,R1
    BEQ L_184
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_164
L_184:
    LDI16 RP0,0x0001
    STXI16 [RP3+10],RP0
    JMP L_178
L_183:
L_181:
; C ahn8_fs_write_large.c:90  if(c>=97&&c<=122)c=c-32;
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BLT L_190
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
    JR L_191
L_190:
    LDI16 RP0,0
L_191:
    OR R0,R1
    BEQ L_188
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0020
    SUB16 RP0,RP1
    LDI R1,0
    STXI [RP3+12],R0
L_188:
; C ahn8_fs_write_large.c:91  if(!((c>=65&&c<=90)||(c>=48&&c<=57)||c==95||c==45))return AHN8_FS_FORMAT;
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLT L_200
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
    JR L_201
L_200:
    LDI16 RP0,0
L_201:
    OR R0,R1
    BNE L_198
; relaxed conditional jump
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLT L_202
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
    JR L_203
L_202:
    LDI16 RP0,0
L_203:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_199
L_198:
    LDI16 RP0,1
L_199:
    OR R0,R1
    BNE L_196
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
    JR L_197
L_196:
    LDI16 RP0,1
L_197:
    OR R0,R1
    BNE L_194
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
    JR L_195
L_194:
    LDI16 RP0,1
L_195:
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_192
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_164
L_192:
; C ahn8_fs_write_large.c:92  if(dot){if(ext==3)return AHN8_FS_FORMAT;out[8+ext]=c;ext++;}
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_204
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_207
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_164
L_207:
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
L_206:
    JR L_205
L_204:
; C ahn8_fs_write_large.c:93  else{if(n==8)return AHN8_FS_FORMAT;out[n]=c;n++;}
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_210
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_164
L_210:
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
L_209:
L_205:
L_180:
L_178:
; C ahn8_fs_write_large.c:86  while(*s)
    JMP L_177
L_179:
L_176:
; C ahn8_fs_write_large.c:95  if(!n||(dot&&!ext))return AHN8_FS_FORMAT;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_214
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_216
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
    JR L_217
L_216:
    LDI16 RP0,0
L_217:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_215
L_214:
    LDI16 RP0,1
L_215:
    OR R0,R1
    BEQ L_212
; relaxed conditional jump
    LDI16 RP0,0x0101
    JR L_164
L_212:
; C ahn8_fs_write_large.c:96  return 0;
    LDI16 RP0,0x0000
    JR L_164
L_166:
    LDI16 RP0,0
L_164:
    LDI16 RP1,13
    ADD16 RP3,RP1
    RET

fn_find_67:
; C ahn8_fs_write_large.c:100  static uint16_t find(const uint8_t *name)
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_219:
L_221:
L_222:
; C ahn8_fs_write_large.c:102  uint16_t p,i,lfn=0,cl=parent,next,r;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_223:
    LD16 RP0,[g_parent_1046]
    STXI16 [RP3+8],RP0
L_224:
L_225:
L_226:
; C ahn8_fs_write_large.c:103  slot=512;free_slot=512;associated_lfn=0;dir_count=0;tail=0;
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
L_228:
; C ahn8_fs_write_large.c:106  if(++dir_count>8)return AHN8_FS_LIMIT;
    LD16 RP0,[g_dir_count_1060]
    INC16 RP0
    ST16 [g_dir_count_1060+0],RP0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLS L_232
; relaxed conditional jump
    LDI16 RP0,0x0104
    JMP L_218
L_232:
; C ahn8_fs_write_large.c:107  r=fat_get(cl,&next);if(r)return r;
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
    BEQ L_234
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_218
L_234:
; C ahn8_fs_write_large.c:108  if(!next||next==cl)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_238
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
    JR L_239
L_238:
    LDI16 RP0,1
L_239:
    OR R0,R1
    BEQ L_236
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_218
L_236:
; C ahn8_fs_write_large.c:109  r=rd(1120+cl,directory);if(r)return r;tail=cl;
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
    BEQ L_240
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_218
L_240:
    LDXI16 RP0,[RP3+8]
    ST16 [g_tail_1058+0],RP0
; C ahn8_fs_write_large.c:110  for(p=0;p<512;p=p+32)
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_243:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_245
; C ahn8_fs_write_large.c:112  if(!directory[p])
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
    JMP L_247
; C ahn8_fs_write_large.c:114  if(free_slot==512&&!lfn&&(p<480||next==0xFFFF)){free_slot=p;free_cluster=cl;}
    LD16 RP0,[g_free_slot_1050]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_254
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
    JR L_255
L_254:
    LDI16 RP0,0
L_255:
    OR R0,R1
    BEQ L_252
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    BLO L_256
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
    JR L_257
L_256:
    LDI16 RP0,1
L_257:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_253
L_252:
    LDI16 RP0,0
L_253:
    OR R0,R1
    BEQ L_250
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    ST16 [g_free_slot_1050+0],RP0
    LDXI16 RP0,[RP3+8]
    ST16 [g_free_cluster_1056+0],RP0
L_258:
L_250:
; C ahn8_fs_write_large.c:115  tail=0;return 0;
    LDI16 RP0,0x0000
    ST16 [g_tail_1058+0],RP0
    LDI16 RP0,0x0000
    JMP L_218
L_249:
L_247:
; C ahn8_fs_write_large.c:117  if(directory[p]==0xE5){if(free_slot==512&&!lfn){free_slot=p;free_cluster=cl;}lfn=0;continue;}
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BNE L_259
; relaxed conditional jump
    LD16 RP0,[g_free_slot_1050]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_264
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
    JR L_265
L_264:
    LDI16 RP0,0
L_265:
    OR R0,R1
    BEQ L_262
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    ST16 [g_free_slot_1050+0],RP0
    LDXI16 RP0,[RP3+8]
    ST16 [g_free_cluster_1056+0],RP0
L_266:
L_262:
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
    JMP L_244
L_261:
L_259:
; C ahn8_fs_write_large.c:118  if(directory[p+11]==0x0F){lfn=1;continue;}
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
    BNE L_267
; relaxed conditional jump
    LDI16 RP0,0x0001
    STXI16 [RP3+6],RP0
    JMP L_244
L_269:
L_267:
; C ahn8_fs_write_large.c:119  for(i=0;i<11;i++)if(directory[p+i]!=name[i])break;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_271:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_273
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
    BEQ L_274
; relaxed conditional jump
    JR L_273
L_274:
L_272:
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JR L_271
L_273:
L_270:
; C ahn8_fs_write_large.c:120  if(i==11){slot=p;dir_cluster=cl;associated_lfn=lfn;return 0;}
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BNE L_276
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    ST16 [g_slot_1048+0],RP0
    LDXI16 RP0,[RP3+8]
    ST16 [g_dir_cluster_1054+0],RP0
    LDXI16 RP0,[RP3+6]
    ST16 [g_associated_lfn_1052+0],RP0
    LDI16 RP0,0x0000
    JR L_218
L_278:
L_276:
; C ahn8_fs_write_large.c:121  lfn=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_246:
L_244:
; C ahn8_fs_write_large.c:110  for(p=0;p<512;p=p+32)
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    JMP L_243
L_245:
L_242:
; C ahn8_fs_write_large.c:123  if(next==0xFFFF){if(lfn)tail=0;return 0;}
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_279
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_282
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_tail_1058+0],RP0
L_282:
    LDI16 RP0,0x0000
    JR L_218
L_281:
L_279:
; C ahn8_fs_write_large.c:124  cl=next;
    LDXI16 RP0,[RP3+10]
    STXI16 [RP3+8],RP0
L_231:
L_229:
; C ahn8_fs_write_large.c:104  for(;;)
    JMP L_228
L_230:
L_227:
L_220:
    LDI16 RP0,0
L_218:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_writable_entry_68:
; C ahn8_fs_write_large.c:127  static uint16_t writable_entry(void)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_285:
; C ahn8_fs_write_large.c:129  if(slot==512)return AHN8_FS_NOT_FOUND;
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_287
; relaxed conditional jump
    LDI16 RP0,0x0107
    JR L_284
L_287:
; C ahn8_fs_write_large.c:130  if(associated_lfn||(directory[slot+11]&0x1F))return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_associated_lfn_1052]
    OR R0,R1
    BNE L_291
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
    JR L_292
L_291:
    LDI16 RP0,1
L_292:
    OR R0,R1
    BEQ L_289
; relaxed conditional jump
    LDI16 RP0,0x010A
    JR L_284
L_289:
; C ahn8_fs_write_large.c:131  return 0;
    LDI16 RP0,0x0000
    JR L_284
L_286:
    LDI16 RP0,0
L_284:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_alloc_69:
; C ahn8_fs_write_large.c:135  static uint16_t alloc(uint16_t start,uint16_t *cl)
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
L_294:
L_296:
L_297:
L_298:
L_299:
L_300:
; C ahn8_fs_write_large.c:138  for(i=start>>7;i<32;i++)
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_302:
    SHR R1
    RCR R0
    DEC R2
    BNE L_302
    STXI16 [RP3+4],RP0
L_303:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLO +3
    JMP L_305
; C ahn8_fs_write_large.c:140  r=rd(96+i,blockbuf);if(r)return r;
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
    BEQ L_307
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_293
L_307:
; C ahn8_fs_write_large.c:141  p=i==(start>>7)?fat_offset(start):0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,7
L_311:
    SHR R1
    RCR R0
    DEC R2
    BNE L_311
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_309
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_fat_offset_61
    ADJSP +2
    JR L_310
L_309:
    LDI16 RP0,0x0000
L_310:
    STXI16 [RP3+6],RP0
L_313:
; C ahn8_fs_write_large.c:142  for(;p<512;p=p+4)
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO +3
    JMP L_315
; C ahn8_fs_write_large.c:144  if(!w(blockbuf,p)&&!(w(blockbuf,p+2)&0x0FFF))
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
    BEQ L_319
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
    JR L_320
L_319:
    LDI16 RP0,0
L_320:
    OR R0,R1
    BEQ L_317
; relaxed conditional jump
; C ahn8_fs_write_large.c:146  j=i*128+(p>>2);r=fat_get(j,&k);if(r)return r;
    LDXI16 RP0,[RP3+4]
    LDI R2,7
L_322:
    SHL R0
    RCL R1
    DEC R2
    BNE L_322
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
    BEQ L_323
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_293
L_323:
; C ahn8_fs_write_large.c:147  if(k)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_325
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_293
L_325:
; C ahn8_fs_write_large.c:148  *cl=j;return 0;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_293
L_321:
L_317:
L_316:
L_314:
; C ahn8_fs_write_large.c:142  for(;p<512;p=p+4)
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    JMP L_313
L_315:
L_312:
L_306:
L_304:
; C ahn8_fs_write_large.c:138  for(i=start>>7;i<32;i++)
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    JMP L_303
L_305:
L_301:
; C ahn8_fs_write_large.c:152  return AHN8_FS_NO_SPACE;
    LDI16 RP0,0x0109
    JR L_293
L_295:
    LDI16 RP0,0
L_293:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_old_file_70:
; C ahn8_fs_write_large.c:155  static uint16_t old_file(void)
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_328:
L_330:
L_331:
L_332:
L_333:
L_334:
L_335:
; C ahn8_fs_write_large.c:158  size=w(directory,slot+28);cl=w(directory,slot+26);
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    STXI16 [RP3+0],RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    STXI16 [RP3+2],RP0
; C ahn8_fs_write_large.c:159  if(w(directory,slot+30)||w(directory,slot+20)||size>16384||
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_w_58
    ADJSP +4
    OR R0,R1
    BNE L_344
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
    JR L_345
L_344:
    LDI16 RP0,1
L_345:
    OR R0,R1
    BNE L_342
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x4000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_343
L_342:
    LDI16 RP0,1
L_343:
    OR R0,R1
    BNE L_340
; relaxed conditional jump
; C ahn8_fs_write_large.c:160  (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_346
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_347
L_346:
    LDI16 RP0,0
L_347:
; C ahn8_fs_write_large.c:159  if(w(directory,slot+30)||w(directory,slot+20)||size>16384||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_341
L_340:
    LDI16 RP0,1
L_341:
; C ahn8_fs_write_large.c:160  (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    OR R0,R1
    BNE L_338
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_348
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_350
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_351
L_350:
    LDI16 RP0,1
L_351:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_349
L_348:
    LDI16 RP0,0
L_349:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_339
L_338:
    LDI16 RP0,1
L_339:
; C ahn8_fs_write_large.c:159  if(w(directory,slot+30)||w(directory,slot+20)||size>16384||
    OR R0,R1
    BEQ L_336
; relaxed conditional jump
; C ahn8_fs_write_large.c:160  (!size&&cl)||(size&&(cl<3||cl>=4096)))return AHN8_FS_WRITE_PROFILE;
    LDI16 RP0,0x010A
    JMP L_327
L_336:
; C ahn8_fs_write_large.c:161  n=(size+511)>>9;oldcount=n;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x01FF
    ADD16 RP0,RP1
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    ST16 [g_oldcount_1190+0],RP0
; C ahn8_fs_write_large.c:162  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_353:
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLO +3
    JMP L_355
; C ahn8_fs_write_large.c:164  if(cl<3||cl>=4096)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_359
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_360
L_359:
    LDI16 RP0,1
L_360:
    OR R0,R1
    BEQ L_357
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_327
L_357:
; C ahn8_fs_write_large.c:165  oldchain[i]=cl;r=fat_get(cl,&next);if(r)return r;
    LDI16 RP0,g_oldchain_1126
    LDXI16 RP1,[RP3+8]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_361
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_327
L_361:
; C ahn8_fs_write_large.c:166  if(i+1==n){if(next!=0xFFFF)return AHN8_FS_CHAIN;}
    LDXI16 RP0,[RP3+8]
    INC16 RP0
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BNE L_363
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_366
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_327
L_366:
L_365:
    JR L_364
L_363:
; C ahn8_fs_write_large.c:167  else if(next<3||next>=4096)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_370
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_371
L_370:
    LDI16 RP0,1
L_371:
    OR R0,R1
    BEQ L_368
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_327
L_368:
L_364:
; C ahn8_fs_write_large.c:168  cl=next;
    LDXI16 RP0,[RP3+10]
    STXI16 [RP3+2],RP0
L_356:
L_354:
; C ahn8_fs_write_large.c:162  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    JMP L_353
L_355:
L_352:
; C ahn8_fs_write_large.c:170  return 0;
    LDI16 RP0,0x0000
    JR L_327
L_329:
    LDI16 RP0,0
L_327:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_release_old_71:
; C ahn8_fs_write_large.c:172  static uint16_t release_old(void)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_373:
L_375:
L_376:
; C ahn8_fs_write_large.c:174  uint16_t i,r;for(i=0;i<oldcount;i++){r=fat_set(oldchain[i],0);if(r)return r;}return 0;
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_378:
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[g_oldcount_1190]
    CMP16 RP0,RP1
    BHS L_380
; relaxed conditional jump
    LDI16 RP0,g_oldchain_1126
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
    BEQ L_382
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_372
L_382:
L_381:
L_379:
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    JR L_378
L_380:
L_377:
    LDI16 RP0,0x0000
    JR L_372
L_374:
    LDI16 RP0,0
L_372:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_store_72:
; C ahn8_fs_write_large.c:178  static uint16_t store(const char *name,uint16_t size,uint16_t replace)
    LDI16 RP1,34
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
L_385:
L_387:
L_388:
L_389:
L_390:
L_391:
; C ahn8_fs_write_large.c:180  uint16_t r,p,i,j,n,cl=0,was_end,start=3,grow=0,dc,previous,bank,off;
    LDI16 RP0,0x0000
    STXI16 [RP3+16],RP0
L_392:
L_393:
    LDI16 RP0,0x0003
    STXI16 [RP3+20],RP0
L_394:
    LDI16 RP0,0x0000
    STXI16 [RP3+22],RP0
L_395:
L_396:
L_397:
L_398:
L_399:
L_400:
; C ahn8_fs_write_large.c:182  if(size>16384)return AHN8_FS_LIMIT;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x4000
    CMP16 RP0,RP1
    BLS L_401
; relaxed conditional jump
    LDI16 RP0,0x0104
    JMP L_384
L_401:
; C ahn8_fs_write_large.c:183  r=name83(name,newname);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_newname_1035
    PUSH16 RP0
    CALL fn_name83_66
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_403
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_403:
; C ahn8_fs_write_large.c:184  r=profile();if(r)return r;r=find(newname);if(r)return r;
    CALL fn_profile_65
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_405
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_405:
    LDI16 RP0,g_newname_1035
    PUSH16 RP0
    CALL fn_find_67
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_407
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_407:
; C ahn8_fs_write_large.c:185  oldcount=0;
    LDI16 RP0,0x0000
    ST16 [g_oldcount_1190+0],RP0
; C ahn8_fs_write_large.c:186  if(slot!=512)
    LD16 RP0,[g_slot_1048]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BEQ L_409
; relaxed conditional jump
; C ahn8_fs_write_large.c:188  if(!replace)return AHN8_FS_EXISTS;
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_412
; relaxed conditional jump
    LDI16 RP0,0x0108
    JMP L_384
L_412:
; C ahn8_fs_write_large.c:189  r=writable_entry();if(r)return r;r=old_file();if(r)return r;
    CALL fn_writable_entry_68
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_414
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_414:
    CALL fn_old_file_70
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_416
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_416:
; C ahn8_fs_write_large.c:190  p=slot;dc=dir_cluster;was_end=0;
    LD16 RP0,[g_slot_1048]
    STXI16 [RP3+8],RP0
    LD16 RP0,[g_dir_cluster_1054]
    STXI16 [RP3+24],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+18],RP0
L_411:
    JMP L_410
L_409:
; C ahn8_fs_write_large.c:194  p=free_slot;dc=free_cluster;
    LD16 RP0,[g_free_slot_1050]
    STXI16 [RP3+8],RP0
    LD16 RP0,[g_free_cluster_1056]
    STXI16 [RP3+24],RP0
; C ahn8_fs_write_large.c:195  if(p==512)
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BEQ +3
    JMP L_419
; C ahn8_fs_write_large.c:197  if(dir_count>=8)return AHN8_FS_NO_SPACE;
    LD16 RP0,[g_dir_count_1060]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLO L_422
; relaxed conditional jump
    LDI16 RP0,0x0109
    JMP L_384
L_422:
; C ahn8_fs_write_large.c:198  if(!tail)return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_tail_1058]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_424
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_384
L_424:
; C ahn8_fs_write_large.c:200  r=fat_get(tail,&j);if(r)return r;if(j!=0xFFFF)return AHN8_FS_WRITE_PROFILE;
    LD16 RP0,[g_tail_1058]
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_get_62
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_426
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_426:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_428
; relaxed conditional jump
    LDI16 RP0,0x010A
    JMP L_384
L_428:
; C ahn8_fs_write_large.c:201  r=alloc(start,&grow);if(r)return r;start=grow+1;
    LDXI16 RP0,[RP3+20]
    PUSH16 RP0
    LDI16 RP0,22
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_alloc_69
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_430
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_430:
    LDXI16 RP0,[RP3+22]
    INC16 RP0
    STXI16 [RP3+20],RP0
; C ahn8_fs_write_large.c:202  p=0;dc=grow;was_end=1;
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+22]
    STXI16 [RP3+24],RP0
    LDI16 RP0,0x0001
    STXI16 [RP3+18],RP0
L_421:
    JR L_420
L_419:
; C ahn8_fs_write_large.c:206  r=rd(1120+dc,directory);if(r)return r;was_end=!directory[p];
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_433
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_433:
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    STXI16 [RP3+18],RP0
L_432:
L_420:
L_418:
L_410:
; C ahn8_fs_write_large.c:209  n=(size+511)>>9;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x01FF
    ADD16 RP0,RP1
    MOV R0,R1
    LDI R1,0
    SHR R1
    RCR R0
    STXI16 [RP3+14],RP0
; C ahn8_fs_write_large.c:210  for(i=0;i<n;i++){r=alloc(start,&newchain[i]);if(r)return r;start=newchain[i]+1;}
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_436:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+14]
    CMP16 RP0,RP1
    BHS L_438
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    PUSH16 RP0
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+10]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_alloc_69
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_440
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_440:
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+10]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    STXI16 [RP3+20],RP0
L_439:
L_437:
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_436
L_438:
L_435:
; C ahn8_fs_write_large.c:211  r=unknown_counts();if(r)return r;
    CALL fn_unknown_counts_64
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_442
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_442:
; C ahn8_fs_write_large.c:212  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_445:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+14]
    CMP16 RP0,RP1
    BLO +3
    JMP L_447
; C ahn8_fs_write_large.c:214  previous=ahn8_bank_current();bank=8+(i>>3);
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+26],RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+28],RP0
; C ahn8_fs_write_large.c:215  r=ahn8_bank_select(bank);if(r)return r;
    LDXI16 RP0,[RP3+28]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_449
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_449:
; C ahn8_fs_write_large.c:216  data=(const uint8_t*)(0xE000+((i&7)<<9));
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    ANDI R0,7
    LDI R1,0
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+32],RP0
; C ahn8_fs_write_large.c:217  off=size-(i<<9);if(off>512)off=512;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+30],RP0
    LDXI16 RP0,[RP3+30]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_451
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+30],RP0
L_451:
; C ahn8_fs_write_large.c:218  ahn8_fs_copy(data,blockbuf,off);for(j=off;j<512;j++)blockbuf[j]=0;
    LDXI16 RP0,[RP3+32]
    PUSH16 RP0
    LDI16 RP0,g_blockbuf_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+30]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
    LDXI16 RP0,[RP3+30]
    STXI16 [RP3+12],RP0
L_454:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_456
; relaxed conditional jump
    LDI16 RP0,g_blockbuf_0
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_455:
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+12],RP0
    MOV16 RP0,RP2
    JR L_454
L_456:
L_453:
; C ahn8_fs_write_large.c:219  r=ahn8_bank_select(previous);if(r)return r;
    LDXI16 RP0,[RP3+26]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_457
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_457:
; C ahn8_fs_write_large.c:220  r=wr(1120+newchain[i],blockbuf);if(r)return r;
    LDI16 RP0,0x0460
    PUSH16 RP0
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+10]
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
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_459
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_459:
L_448:
L_446:
; C ahn8_fs_write_large.c:212  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JMP L_445
L_447:
L_444:
; C ahn8_fs_write_large.c:222  for(i=0;i<n;i++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_462:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+14]
    CMP16 RP0,RP1
    BHS L_464
; relaxed conditional jump
; C ahn8_fs_write_large.c:224  j=i+1==n?0xFFFF:newchain[i+1];r=fat_set(newchain[i],j);if(r)return r;
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    LDXI16 RP1,[RP3+14]
    CMP16 RP0,RP1
    BNE L_466
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    JR L_467
L_466:
    LDI16 RP0,g_newchain_1062
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
L_467:
    STXI16 [RP3+12],RP0
    LDI16 RP0,g_newchain_1062
    LDXI16 RP1,[RP3+10]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_468
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_468:
L_465:
L_463:
; C ahn8_fs_write_large.c:222  for(i=0;i<n;i++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_462
L_464:
L_461:
; C ahn8_fs_write_large.c:226  if(n)cl=newchain[0];
    LDXI16 RP0,[RP3+14]
    OR R0,R1
    BEQ L_470
; relaxed conditional jump
    LDI16 RP0,g_newchain_1062
    LDX16 RP0,[RP0]
    STXI16 [RP3+16],RP0
L_470:
; C ahn8_fs_write_large.c:227  if(grow)
    LDXI16 RP0,[RP3+22]
    OR R0,R1
    BNE +3
    JMP L_472
; C ahn8_fs_write_large.c:229  for(i=0;i<512;i++)directory[i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_476:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_478
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_477:
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_476
L_478:
L_475:
; C ahn8_fs_write_large.c:230  r=wr(1120+grow,directory);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_479
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_479:
; C ahn8_fs_write_large.c:231  r=fat_set(grow,0xFFFF);if(r)return r;
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    LDI16 RP0,0xFFFF
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_481
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_481:
; C ahn8_fs_write_large.c:232  r=fat_set(tail,grow);if(r)return r;
    LD16 RP0,[g_tail_1058]
    PUSH16 RP0
    LDXI16 RP0,[RP3+22]
    PUSH16 RP0
    CALL fn_fat_set_63
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_483
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_483:
L_474:
    JR L_473
L_472:
; C ahn8_fs_write_large.c:234  else{r=rd(1120+dc,directory);if(r)return r;}
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_rd_56
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_486
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_384
L_486:
L_485:
L_473:
; C ahn8_fs_write_large.c:235  for(i=0;i<32;i++)directory[p+i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_489:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BHS L_491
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
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_490:
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_489
L_491:
L_488:
; C ahn8_fs_write_large.c:236  for(i=0;i<11;i++)directory[p+i]=newname[i];
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_493:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS L_495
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
L_494:
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_493
L_495:
L_492:
; C ahn8_fs_write_large.c:237  directory[p+11]=0x20;
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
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
; C ahn8_fs_write_large.c:238  sw(directory,p+16,0x5D91);sw(directory,p+18,0x5D91);sw(directory,p+24,0x5D91);
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0012
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0018
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x5D91
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write_large.c:239  sw(directory,p+26,cl);sw(directory,p+28,size);
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_sw_59
    ADJSP +6
; C ahn8_fs_write_large.c:240  if(was_end&&p<480)directory[p+32]=0;
    LDXI16 RP0,[RP3+18]
    OR R0,R1
    BEQ L_498
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_499
L_498:
    LDI16 RP0,0
L_499:
    OR R0,R1
    BEQ L_496
; relaxed conditional jump
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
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
L_496:
; C ahn8_fs_write_large.c:241  r=wr(1120+dc,directory);if(r)return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+24]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_directory_512
    PUSH16 RP0
    CALL fn_wr_57
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_500
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_384
L_500:
; C ahn8_fs_write_large.c:242  return release_old();
    CALL fn_release_old_71
    JR L_384
L_386:
    LDI16 RP0,0
L_384:
    LDI16 RP1,34
    ADD16 RP3,RP1
    RET

c_61686E385F66735F7265706C6163655F62616E6B6564:
; C ahn8_fs_write_large.c:245  uint16_t ahn8_fs_replace_banked(const char *name,uint16_t size){return ahn8_fs_replace_banked_at(2,name,size);}
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BLO __frame_fault
; relaxed conditional jump
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_503:
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL c_61686E385F66735F7265706C6163655F62616E6B65645F6174
    ADJSP +6
    JR L_502
L_504:
    LDI16 RP0,0
L_502:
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
