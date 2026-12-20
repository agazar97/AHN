; AHN-8 C relocatable module
.global c_66735F706C616E5F6E6577
.global c_66735F706C616E5F64617461
.extern c_66735F6C6F6F6B7570
.extern c_66735F73645F72656164
.extern c_66735F6469725F7363616E
.extern c_61686D5F62797465
.global c_66735F706C616E5F636C757374657273
.global c_66735F706C616E5F6469725F6F6666736574
.global c_66735F706C616E5F726573756C74
.global c_66735F7265706C616365
.global c_66735F6F6C645F636C757374657273
.extern c_66735F6D6F756E745F726573756C74
.extern c_66735F666F756E645F73697A655F6C6F
.extern c_66735F666F756E645F73697A655F6869
.extern c_66735F6D62725F736563746F72
.section .bss
c_66735F706C616E5F636C757374657273:
.space 18
c_66735F706C616E5F6469725F6F6666736574:
.space 2
c_66735F706C616E5F726573756C74:
.space 2
c_66735F7265706C616365:
.space 1
c_66735F6F6C645F636C757374657273:
.space 18
g_free_map_41:
.space 16
.section .text
__module_init:
; C write_plan.c:6  uint16_t fs_plan_clusters[9],fs_plan_dir_offset,fs_plan_result=FS_PLAN_INVALID;
    LDI16 RP0,0x7405
    ST16 [c_66735F706C616E5F726573756C74+0],RP0
    RET

c_66735F706C616E5F6E6577:
; C write_plan.h:13  uint16_t fs_plan_new(const uint8_t *name);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
L_4:
; C write_plan.c:63  fs_plan_dir_offset=0xFFFF;
    LDI16 RP0,0xFFFF
    ST16 [c_66735F706C616E5F6469725F6F6666736574+0],RP0
; C write_plan.c:64  for(i=0;i<9;++i) fs_plan_clusters[i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JR L_9
L_6:
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDXI16 RP1,[RP3+2]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
L_7:
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_9:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLO L_6
; relaxed conditional jump
L_8:
L_5:
; C write_plan.c:65  fs_plan_result=plan(name);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_plan_18
    ADJSP +2
    ST16 [c_66735F706C616E5F726573756C74+0],RP0
; C write_plan.c:66  if(fs_plan_result) for(i=0;i<9;++i) fs_plan_clusters[i]=0;
    LD16 RP0,[c_66735F706C616E5F726573756C74]
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JR L_16
L_13:
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    LDXI16 RP1,[RP3+2]
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
L_14:
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_16:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BLO L_13
; relaxed conditional jump
L_15:
L_12:
L_10:
; C write_plan.c:67  return fs_plan_result;
    LD16 RP0,[c_66735F706C616E5F726573756C74]
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66735F706C616E5F64617461:
; C write_plan.h:15  uint16_t fs_plan_data(uint16_t index);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_18:
L_20:
L_21:
; C write_plan.c:71  if(fs_plan_result || index>=9) return FS_PLAN_INVALID;
    LD16 RP0,[c_66735F706C616E5F726573756C74]
    OR R0,R1
    BNE L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,1
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x7405
    JMP L_17
L_22:
; C write_plan.c:72  p=index<<9;
    LDXI16 RP0,[RP3+0]
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    STXI16 [RP3+4],RP0
; C write_plan.c:73  for(i=0;i<512;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JR L_30
L_27:
; C write_plan.c:74  if(p<AHM_SIZE) fs_mbr_sector[i]=ahm_byte(p);
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x10F0
    CMP16 RP0,RP1
    BHS L_32
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_61686D5F62797465
    ADJSP +2
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    JR L_33
L_32:
; C write_plan.c:75  else fs_mbr_sector[i]=0;
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_33:
; C write_plan.c:76  ++p;
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_31:
L_28:
; C write_plan.c:73  for(i=0;i<512;++i) {
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_30:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLO L_27
; relaxed conditional jump
L_29:
L_26:
; C write_plan.c:78  return 0;
    LDI16 RP0,0x0000
    JR L_17
L_19:
    LDI16 RP0,0
L_17:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_is_free_17:
; C write_plan.c:10  static uint16_t is_free(uint16_t p) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_35:
; C write_plan.c:11  return !fs_mbr_sector[p] && !fs_mbr_sector[p+1] && !fs_mbr_sector[p+2] && !(fs_mbr_sector[p+3]&15);
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_42
L_41:
    LDI16 RP0,0
L_42:
    OR R0,R1
    BEQ L_39
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    INC16 RP0
    INC16 RP0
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_40
L_39:
    LDI16 RP0,0
L_40:
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,15
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_38
L_37:
    LDI16 RP0,0
L_38:
    JR L_34
L_36:
    LDI16 RP0,0
L_34:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_plan_18:
; C write_plan.c:13  static uint16_t plan(const uint8_t *name) {
    LDI16 RP1,16
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_44:
L_46:
L_47:
L_48:
L_49:
; C write_plan.c:14  uint16_t i,j,p,r,n=0,base,first=0xFFFF;
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_50:
L_51:
    LDI16 RP0,0xFFFF
    STXI16 [RP3+14],RP0
L_52:
; C write_plan.c:15  if(fs_mount_result) return FS_NOT_READY;
    LD16 RP0,[c_66735F6D6F756E745F726573756C74]
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDI16 RP0,0x72FF
    JMP L_43
L_53:
; C write_plan.c:16  for(i=0;i<11;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JMP L_59
L_56:
; C write_plan.c:17  j=name[i];
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+4],RP0
; C write_plan.c:18  if(!((j>=65 && j<=90)||(j>=48 && j<=57)||j==32||j==95)) return FS_PLAN_NAME;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BLO L_69
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x005A
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_70
L_69:
    LDI16 RP0,0
L_70:
    OR R0,R1
    BNE L_67
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0030
    CMP16 RP0,RP1
    BLO L_71
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0039
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_72
L_71:
    LDI16 RP0,0
L_72:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_68
L_67:
    LDI16 RP0,1
L_68:
    OR R0,R1
    BNE L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,1
L_66:
    OR R0,R1
    BNE L_63
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x005F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_64
L_63:
    LDI16 RP0,1
L_64:
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDI16 RP0,0x7404
    JMP L_43
L_61:
L_60:
L_57:
; C write_plan.c:16  for(i=0;i<11;++i) {
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_59:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BHS +3
    JMP L_56
L_58:
L_55:
; C write_plan.c:20  if(name[0]==32 || name[8]!=65 || name[9]!=72 || name[10]!=77) return FS_PLAN_NAME;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BNE L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0009
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0048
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
    BNE L_75
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x004D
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
    BEQ L_73
; relaxed conditional jump
    LDI16 RP0,0x7404
    JMP L_43
L_73:
; C write_plan.c:21  r=fs_lookup(name);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6C6F6F6B7570
    ADJSP +2
    STXI16 [RP3+8],RP0
; C write_plan.c:22  if(!r && !fs_replace) return FS_PLAN_EXISTS;
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_83
; relaxed conditional jump
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_84
L_83:
    LDI16 RP0,0
L_84:
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDI16 RP0,0x7401
    JMP L_43
L_81:
; C write_plan.c:23  if(fs_replace) {
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
; C write_plan.c:24  if(r) return r;
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_43
L_88:
; C write_plan.c:25  if(fs_found_size_hi || fs_found_size_lo!=AHM_SIZE) return FS_PLAN_INVALID;
    LD16 RP0,[c_66735F666F756E645F73697A655F6869]
    OR R0,R1
    BNE L_92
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
    JR L_93
L_92:
    LDI16 RP0,1
L_93:
    OR R0,R1
    BEQ L_90
; relaxed conditional jump
    LDI16 RP0,0x7405
    JMP L_43
L_90:
L_87:
    JR L_86
L_85:
; C write_plan.c:26  } else if(r!=FS_NOT_FOUND) return r;
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x7203
    CMP16 RP0,RP1
    BEQ L_94
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_43
L_94:
L_86:
; C write_plan.c:27  r=fs_sd_read(1122,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0462
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_43
L_96:
; C write_plan.c:28  if(fs_replace) {
    LD R0,[c_66735F7265706C616365]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_98
; C write_plan.c:29  first=fs_dir_scan(fs_mbr_sector,name);
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6469725F7363616E
    ADJSP +4
    STXI16 [RP3+14],RP0
; C write_plan.c:30  if(first>=512 || fs_mbr_sector[first+11]!=32) return FS_PLAN_INVALID;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS L_103
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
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
    JR L_104
L_103:
    LDI16 RP0,1
L_104:
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LDI16 RP0,0x7405
    JMP L_43
L_101:
; C write_plan.c:31  if(first && fs_mbr_sector[first-32]!=229 && fs_mbr_sector[first-21]==15) return FS_PLAN_INVALID;
    LDXI16 RP0,[RP3+14]
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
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
    JR L_110
L_109:
    LDI16 RP0,0
L_110:
    OR R0,R1
    BEQ L_107
; relaxed conditional jump
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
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
    JR L_108
L_107:
    LDI16 RP0,0
L_108:
    OR R0,R1
    BEQ L_105
; relaxed conditional jump
    LDI16 RP0,0x7405
    JMP L_43
L_105:
L_100:
    JMP L_99
L_98:
; C write_plan.c:32  } else for(p=0;p<512;p+=32) {
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
    JMP L_115
L_112:
; C write_plan.c:33  if(fs_mbr_sector[p]==229 && first==0xFFFF && (!p || fs_mbr_sector[p-32]==229 || fs_mbr_sector[p-21]!=15)) first=p;
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BNE L_121
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_122
L_121:
    LDI16 RP0,0
L_122:
    OR R0,R1
    BNE +3
    JMP L_119
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_125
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
    BNE L_123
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
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_124
L_123:
    LDI16 RP0,1
L_124:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_120
L_119:
    LDI16 RP0,0
L_120:
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+14],RP0
L_117:
; C write_plan.c:34  if(!fs_mbr_sector[p]) {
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
    BNE +3
    JMP L_127
; C write_plan.c:36  if(first==0xFFFF && p<480 && !fs_mbr_sector[p+32] && (!p || fs_mbr_sector[p-32]==229 || fs_mbr_sector[p-21]!=15)) first=
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_136
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x01E0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_137
L_136:
    LDI16 RP0,0
L_137:
    OR R0,R1
    BEQ L_134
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
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_135
L_134:
    LDI16 RP0,0
L_135:
    OR R0,R1
    BNE +3
    JMP L_132
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_140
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
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_141
L_140:
    LDI16 RP0,1
L_141:
    OR R0,R1
    BNE L_138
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
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_139
L_138:
    LDI16 RP0,1
L_139:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_133
L_132:
    LDI16 RP0,0
L_133:
    OR R0,R1
    BEQ L_130
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+14],RP0
L_130:
; C write_plan.c:37  break;
    JMP L_114
L_129:
L_127:
; C write_plan.c:40  if(fs_mbr_sector[p]!=229 && fs_mbr_sector[p+11]!=15) {
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BEQ L_144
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
    LDI16 RP1,0x000F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_145
L_144:
    LDI16 RP0,0
L_145:
    OR R0,R1
    BEQ L_142
; relaxed conditional jump
; C write_plan.c:41  for(j=0;j<11;++j) if(fs_mbr_sector[p+j]!=name[j]) break;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JR L_151
L_148:
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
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
    BEQ L_152
; relaxed conditional jump
    JR L_150
L_152:
L_149:
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_151:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BLO L_148
; relaxed conditional jump
L_150:
L_147:
; C write_plan.c:42  if(j==11) return FS_PLAN_EXISTS;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BNE L_154
; relaxed conditional jump
    LDI16 RP0,0x7401
    JMP L_43
L_154:
L_146:
L_142:
L_116:
L_113:
; C write_plan.c:32  } else for(p=0;p<512;p+=32) {
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_115:
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BHS +3
    JMP L_112
L_114:
L_111:
L_99:
; C write_plan.c:45  if(first==0xFFFF) return FS_PLAN_FULL;
    LDXI16 RP0,[RP3+14]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_156
; relaxed conditional jump
    LDI16 RP0,0x7402
    JMP L_43
L_156:
; C write_plan.c:46  for(base=0;base<32;++base) {
    LDI16 RP0,0x0000
    STXI16 [RP3+12],RP0
    JMP L_162
L_159:
; C write_plan.c:47  r=fs_sd_read(96+base,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0060
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_164
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_43
L_164:
; C write_plan.c:48  for(i=0;i<16;++i) free_map[i]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JR L_170
L_167:
    LDI16 RP0,g_free_map_41
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_168:
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_170:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLO L_167
; relaxed conditional jump
L_169:
L_166:
; C write_plan.c:49  for(i=0;i<128;++i) if(is_free(i<<2)) free_map[i>>3]|=1<<(i&7);
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JR L_175
L_172:
    LDXI16 RP0,[RP3+2]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    CALL fn_is_free_17
    ADJSP +2
    OR R0,R1
    BEQ L_176
; relaxed conditional jump
    LDI16 RP0,g_free_map_41
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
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
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    ANDI R0,7
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_179
L_178:
    SHL R0
    RCL R1
    DEC R2
    BNE L_178
L_179:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_176:
L_173:
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_175:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    BLO L_172
; relaxed conditional jump
L_174:
L_171:
; C write_plan.c:50  r=fs_sd_read(609+base,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0261
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_180
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JMP L_43
L_180:
; C write_plan.c:51  for(i=0;i<128;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    JMP L_186
L_183:
; C write_plan.c:52  j=(free_map[i>>3]>>(i&7))&1;
    LDI16 RP0,g_free_map_41
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    ANDI R0,7
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ANDI R2,15
    BEQ L_189
L_188:
    SAR R1
    RCR R0
    DEC R2
    BNE L_188
L_189:
    ANDI R0,1
    LDI R1,0
    STXI16 [RP3+4],RP0
; C write_plan.c:53  if(j!=is_free(i<<2)) return FS_PLAN_MIRROR;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    CALL fn_is_free_17
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_190
; relaxed conditional jump
    LDI16 RP0,0x7403
    JMP L_43
L_190:
; C write_plan.c:54  p=(base<<7)+i;
    LDXI16 RP0,[RP3+12]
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
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
; C write_plan.c:55  if(j && p>=3 && n<9) fs_plan_clusters[n++]=p;
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_196
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_197
L_196:
    LDI16 RP0,0
L_197:
    OR R0,R1
    BEQ L_194
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_195
L_194:
    LDI16 RP0,0
L_195:
    OR R0,R1
    BEQ L_192
; relaxed conditional jump
    LDI16 RP0,c_66735F706C616E5F636C757374657273
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
L_192:
L_187:
L_184:
; C write_plan.c:51  for(i=0;i<128;++i) {
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    STXI16 [RP3+2],RP0
L_186:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    BHS +3
    JMP L_183
L_185:
L_182:
; C write_plan.c:57  if(n==9) { fs_plan_dir_offset=first; return 0; }
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0009
    CMP16 RP0,RP1
    BNE L_198
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    ST16 [c_66735F706C616E5F6469725F6F6666736574+0],RP0
    LDI16 RP0,0x0000
    JR L_43
L_200:
L_198:
L_163:
L_160:
; C write_plan.c:46  for(base=0;base<32;++base) {
    LDXI16 RP0,[RP3+12]
    INC16 RP0
    STXI16 [RP3+12],RP0
L_162:
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BHS +3
    JMP L_159
L_161:
L_158:
; C write_plan.c:59  return FS_PLAN_FULL;
    LDI16 RP0,0x7402
    JR L_43
L_45:
    LDI16 RP0,0
L_43:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
