; AHN-8 C relocatable module
.global c_66735F6D6F756E74
.global c_66735F6C6F6F6B7570
.global c_66735F6C6F61645F61686D
.extern c_66735F73645F72656164
.extern c_66735F6D62725F70726F6265
.extern c_66735F6270625F636865636B
.extern c_66735F6469725F7363616E
.extern c_66735F6661745F6465636F6465
.extern c_61686D5F626567696E
.extern c_61686D5F66656564
.extern c_61686D5F656E64
.global c_66735F6469736B5F70726F6265
.global c_66735F6D62725F736563746F72
.global c_66735F6469736B5F726573756C74
.global c_66735F726561645F6279746573
.global c_66735F6D6F756E745F726573756C74
.global c_66735F6C6F6F6B75705F726573756C74
.global c_66735F666F756E645F636C7573746572
.global c_66735F666F756E645F73697A655F6C6F
.global c_66735F666F756E645F73697A655F6869
.section .bss
c_66735F6D62725F736563746F72:
.space 512
c_66735F6469736B5F726573756C74:
.space 2
c_66735F726561645F6279746573:
.space 2
c_66735F6D6F756E745F726573756C74:
.space 2
c_66735F6C6F6F6B75705F726573756C74:
.space 2
c_66735F666F756E645F636C7573746572:
.space 2
c_66735F666F756E645F73697A655F6C6F:
.space 2
c_66735F666F756E645F73697A655F6869:
.space 2
.section .text
__module_init:
; C filesystem.c:11  uint16_t fs_mount_result=FS_NOT_READY,fs_lookup_result=FS_NOT_READY;
    LDI16 RP0,0x72FF
    ST16 [c_66735F6D6F756E745F726573756C74+0],RP0
    LDI16 RP0,0x72FF
    ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
    RET

c_66735F6D6F756E74:
; C filesystem.h:14  uint16_t fs_mount(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C filesystem.c:50  fs_lookup_result=FS_NOT_READY;
    LDI16 RP0,0x72FF
    ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
; C filesystem.c:51  fs_found_cluster=0; fs_found_size_lo=0; fs_found_size_hi=0;
    LDI16 RP0,0x0000
    ST16 [c_66735F666F756E645F636C7573746572+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_66735F666F756E645F73697A655F6C6F+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_66735F666F756E645F73697A655F6869+0],RP0
; C filesystem.c:52  fs_read_bytes=0;
    LDI16 RP0,0x0000
    ST16 [c_66735F726561645F6279746573+0],RP0
; C filesystem.c:53  fs_disk_probe();
    CALL c_66735F6469736B5F70726F6265
; C filesystem.c:54  fs_mount_result=mount_profile();
    CALL fn_mount_profile_17
    ST16 [c_66735F6D6F756E745F726573756C74+0],RP0
; C filesystem.c:55  return fs_mount_result;
    LD16 RP0,[c_66735F6D6F756E745F726573756C74]
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66735F6C6F6F6B7570:
; C filesystem.h:16  uint16_t fs_lookup(const uint8_t *name);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_5:
; C filesystem.c:58  fs_found_cluster=0; fs_found_size_lo=0; fs_found_size_hi=0;
    LDI16 RP0,0x0000
    ST16 [c_66735F666F756E645F636C7573746572+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_66735F666F756E645F73697A655F6C6F+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_66735F666F756E645F73697A655F6869+0],RP0
; C filesystem.c:59  fs_read_bytes=0;
    LDI16 RP0,0x0000
    ST16 [c_66735F726561645F6279746573+0],RP0
; C filesystem.c:60  fs_lookup_result=FS_NOT_READY;
    LDI16 RP0,0x72FF
    ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
; C filesystem.c:61  if(fs_mount_result) return fs_lookup_result;
    LD16 RP0,[c_66735F6D6F756E745F726573756C74]
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LD16 RP0,[c_66735F6C6F6F6B75705F726573756C74]
    JR L_4
L_7:
; C filesystem.c:62  fs_lookup_result=lookup(name);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_lookup_19
    ADJSP +2
    ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
; C filesystem.c:63  return fs_lookup_result;
    LD16 RP0,[c_66735F6C6F6F6B75705F726573756C74]
    JR L_4
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66735F6C6F61645F61686D:
; C filesystem.h:18  uint16_t fs_load_ahm(const uint8_t *name);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_10:
L_12:
; C filesystem.c:84  r=fs_mount(); if(r) return r;
    CALL c_66735F6D6F756E74
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_9
L_13:
; C filesystem.c:85  r=fs_lookup(name); if(r) return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6C6F6F6B7570
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JMP L_9
L_15:
; C filesystem.c:86  if(fs_found_size_hi || fs_found_size_lo!=AHM_SIZE) return FS_CAPACITY;
    LD16 RP0,[c_66735F666F756E645F73697A655F6869]
    OR R0,R1
    BNE L_19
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
    JR L_20
L_19:
    LDI16 RP0,1
L_20:
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,0x7301
    JR L_9
L_17:
; C filesystem.c:87  r=feed_found(0); if(r) return r;
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_feed_found_20
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_9
L_21:
; C filesystem.c:88  r=feed_found(1); if(r) return 0x7801;
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_feed_found_20
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x7801
    JR L_9
L_23:
; C filesystem.c:89  return 0;
    LDI16 RP0,0x0000
    JR L_9
L_11:
    LDI16 RP0,0
L_9:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66735F6469736B5F70726F6265:
; C filesystem.c:6  void fs_disk_probe(void) {
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_26:
; C filesystem.c:7  fs_disk_result=fs_mbr_probe(fs_mbr_sector);
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F6D62725F70726F6265
    ADJSP +2
    ST16 [c_66735F6469736B5F726573756C74+0],RP0
L_27:
    LDI16 RP0,0
L_25:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_word_16:
; C filesystem.c:13  static uint16_t word(uint16_t i) { return fs_mbr_sector[i] | ((uint16_t)fs_mbr_sector[i+1]<<8); }
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_29:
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
    JR L_28
L_30:
    LDI16 RP0,0
L_28:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_mount_profile_17:
; C filesystem.c:14  static uint16_t mount_profile(void) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_32:
L_34:
; C filesystem.c:16  if(fs_disk_result) return fs_disk_result;
    LD16 RP0,[c_66735F6469736B5F726573756C74]
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LD16 RP0,[c_66735F6469736B5F726573756C74]
    JMP L_31
L_35:
; C filesystem.c:17  if(word(454)!=64 || word(456)!=0 || word(458)!=1058 || word(460)!=1) return FS_BAD_PROFILE;
    LDI16 RP0,0x01C6
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    BNE L_43
; relaxed conditional jump
    LDI16 RP0,0x01C8
    PUSH16 RP0
    CALL fn_word_16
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
    JR L_44
L_43:
    LDI16 RP0,1
L_44:
    OR R0,R1
    BNE L_41
; relaxed conditional jump
    LDI16 RP0,0x01CA
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    LDI16 RP1,0x0422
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
    BNE L_39
; relaxed conditional jump
    LDI16 RP0,0x01CC
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,0x7202
    JR L_31
L_37:
; C filesystem.c:18  r=fs_sd_read(64,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0040
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    JR L_31
L_45:
; C filesystem.c:19  return fs_bpb_check(fs_mbr_sector);
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F6270625F636865636B
    ADJSP +2
    JR L_31
L_33:
    LDI16 RP0,0
L_31:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_fat_next_18:
; C filesystem.c:21  static uint16_t fat_next(uint16_t cl,uint16_t *next) {
    LDI16 RP1,18
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+2]
    STXI16 [RP3+2],RP0
L_48:
L_50:
L_51:
L_52:
L_53:
L_54:
; C filesystem.c:23  if(cl<2 || cl>=4096) return FS_BAD_CHAIN;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLO L_57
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
    JR L_58
L_57:
    LDI16 RP0,1
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_47
L_55:
; C filesystem.c:24  sector=96+(cl>>7); pos=(cl&127)<<2;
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
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+0]
    ANDI R0,127
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+10],RP0
; C filesystem.c:25  r=fs_sd_read(sector,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+12]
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
    BEQ L_59
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_47
L_59:
; C filesystem.c:26  lo=word(pos); hi=word(pos+2)&0x0FFF;
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    ANDI R1,15
    STXI16 [RP3+8],RP0
; C filesystem.c:27  r=fs_sd_read(sector+513,0,fs_mbr_sector); if(r) return r;
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0201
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
    BEQ L_61
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JMP L_47
L_61:
; C filesystem.c:28  *next=fs_fat_decode(lo,hi,word(pos),word(pos+2)&0x0FFF,cl);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    ANDI R1,15
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6661745F6465636F6465
    ADJSP +10
    POP16 RP1
    STX16 [RP1],RP0
; C filesystem.c:29  if(!*next || *next==2) return FS_BAD_CHAIN;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0002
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
    BEQ L_63
; relaxed conditional jump
    LDI16 RP0,0x7204
    JR L_47
L_63:
; C filesystem.c:30  return 0;
    LDI16 RP0,0x0000
    JR L_47
L_49:
    LDI16 RP0,0
L_47:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET

fn_lookup_19:
; C filesystem.c:32  static uint16_t lookup(const uint8_t *name) {
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_68:
; C filesystem.c:33  uint16_t cl=2, i, r, pos, next;
    LDI16 RP0,0x0002
    STXI16 [RP3+2],RP0
L_70:
L_71:
L_72:
L_73:
L_74:
; C filesystem.c:34  for(i=0;i<8;++i) {
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    JMP L_79
L_76:
; C filesystem.c:35  r=fs_sd_read(1120+cl,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_81
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_67
L_81:
; C filesystem.c:36  pos=fs_dir_scan(fs_mbr_sector,name);
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_66735F6469725F7363616E
    ADJSP +4
    STXI16 [RP3+8],RP0
; C filesystem.c:37  if(pos==0xFFFF) return FS_NOT_FOUND;
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LDI16 RP0,0x7203
    JMP L_67
L_83:
; C filesystem.c:38  if(pos!=0xFFFE) {
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0xFFFE
    CMP16 RP0,RP1
    BEQ L_85
; relaxed conditional jump
; C filesystem.c:39  if(word(pos+20)) return FS_BAD_CHAIN;
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    OR R0,R1
    BEQ L_88
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_67
L_88:
; C filesystem.c:40  fs_found_cluster=word(pos+26); fs_found_size_lo=word(pos+28); fs_found_size_hi=word(pos+30);
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    ST16 [c_66735F666F756E645F636C7573746572+0],RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    ST16 [c_66735F666F756E645F73697A655F6C6F+0],RP0
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_16
    ADJSP +2
    ST16 [c_66735F666F756E645F73697A655F6869+0],RP0
; C filesystem.c:41  return 0;
    LDI16 RP0,0x0000
    JR L_67
L_87:
L_85:
; C filesystem.c:43  r=fat_next(cl,&next); if(r) return r;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_next_18
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_90
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_67
L_90:
; C filesystem.c:44  if(next==0xFFFF) return FS_NOT_FOUND;
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_92
; relaxed conditional jump
    LDI16 RP0,0x7203
    JR L_67
L_92:
; C filesystem.c:45  cl=next;
    LDXI16 RP0,[RP3+10]
    STXI16 [RP3+2],RP0
L_80:
L_77:
; C filesystem.c:34  for(i=0;i<8;++i) {
    LDXI16 RP0,[RP3+4]
    INC16 RP0
    STXI16 [RP3+4],RP0
L_79:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BHS +3
    JMP L_76
L_78:
L_75:
; C filesystem.c:47  return FS_DIRECTORY_LIMIT;
    LDI16 RP0,0x7205
    JR L_67
L_69:
    LDI16 RP0,0
L_67:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_feed_found_20:
; C filesystem.c:67  static uint16_t feed_found(uint8_t apply) {
    LDI16 RP1,13
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_95:
; C filesystem.c:68  uint16_t cl=fs_found_cluster,left=AHM_SIZE,n,r,next,i;
    LD16 RP0,[c_66735F666F756E645F636C7573746572]
    STXI16 [RP3+1],RP0
L_97:
    LDI16 RP0,0x10F0
    STXI16 [RP3+3],RP0
L_98:
L_99:
L_100:
L_101:
L_102:
; C filesystem.c:69  fs_read_bytes=0;
    LDI16 RP0,0x0000
    ST16 [c_66735F726561645F6279746573+0],RP0
; C filesystem.c:70  ahm_begin(apply);
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_61686D5F626567696E
    ADJSP +2
; C filesystem.c:71  while(left) {
    JMP L_107
L_104:
; C filesystem.c:72  if(cl<3 || cl>=4096) return FS_BAD_CHAIN;
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLO L_111
; relaxed conditional jump
    LDXI16 RP0,[RP3+1]
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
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
    LDI16 RP0,0x7204
    JMP L_94
L_109:
; C filesystem.c:73  r=fat_next(cl,&next); if(r) return r;
    LDXI16 RP0,[RP3+1]
    PUSH16 RP0
    LDI16 RP0,9
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_fat_next_18
    ADJSP +4
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_113
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    JMP L_94
L_113:
; C filesystem.c:74  if(left>512) { if(next==0xFFFF) return FS_BAD_CHAIN; n=512; }
    LDXI16 RP0,[RP3+3]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_115
; relaxed conditional jump
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_118
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_94
L_118:
    LDI16 RP0,0x0200
    STXI16 [RP3+5],RP0
L_117:
    JR L_116
L_115:
; C filesystem.c:75  else { if(next!=0xFFFF) return FS_BAD_CHAIN; n=left; }
    LDXI16 RP0,[RP3+9]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_121
; relaxed conditional jump
    LDI16 RP0,0x7204
    JMP L_94
L_121:
    LDXI16 RP0,[RP3+3]
    STXI16 [RP3+5],RP0
L_120:
L_116:
; C filesystem.c:76  r=fs_sd_read(1120+cl,0,fs_mbr_sector); if(r) return r;
    LDI16 RP0,0x0460
    LDXI16 RP1,[RP3+1]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,c_66735F6D62725F736563746F72
    PUSH16 RP0
    CALL c_66735F73645F72656164
    ADJSP +6
    STXI16 [RP3+7],RP0
    LDXI16 RP0,[RP3+7]
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
    LDXI16 RP0,[RP3+7]
    JR L_94
L_123:
; C filesystem.c:77  for(i=0;i<n;++i) ahm_feed(fs_mbr_sector[i]);
    LDI16 RP0,0x0000
    STXI16 [RP3+11],RP0
    JR L_129
L_126:
    LDI16 RP0,c_66735F6D62725F736563746F72
    LDXI16 RP1,[RP3+11]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_61686D5F66656564
    ADJSP +2
L_127:
    LDXI16 RP0,[RP3+11]
    INC16 RP0
    STXI16 [RP3+11],RP0
L_129:
    LDXI16 RP0,[RP3+11]
    LDXI16 RP1,[RP3+5]
    CMP16 RP0,RP1
    BLO L_126
; relaxed conditional jump
L_128:
L_125:
; C filesystem.c:78  left-=n; fs_read_bytes+=n; cl=next;
    LDXI16 RP0,[RP3+3]
    LDXI16 RP1,[RP3+5]
    SUB16 RP0,RP1
    STXI16 [RP3+3],RP0
    LD16 RP0,[c_66735F726561645F6279746573]
    LDXI16 RP1,[RP3+5]
    ADD16 RP0,RP1
    ST16 [c_66735F726561645F6279746573+0],RP0
    LDXI16 RP0,[RP3+9]
    STXI16 [RP3+1],RP0
L_108:
L_105:
L_107:
; C filesystem.c:71  while(left) {
    LDXI16 RP0,[RP3+3]
    OR R0,R1
    BEQ +3
    JMP L_104
L_106:
L_103:
; C filesystem.c:80  return ahm_end();
    CALL c_61686D5F656E64
    JR L_94
L_96:
    LDI16 RP0,0
L_94:
    LDI16 RP1,13
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
