; AHN-8 C relocatable module
.extern c_61686E385F73645F696E6974
.extern c_61686E385F73645F72656164
.extern c_61686E385F73645F6361706163697479
.global c_61686E385F66735F6D6F756E74
.global c_61686E385F66735F726F6F74
.global c_61686E385F66735F656E746572
.global c_61686E385F66735F6E657874
.global c_61686E385F66735F6F70656E
.global c_61686E385F66735F72656164
.global c_61686E385F66735F636C6F7365
.extern c_61686E385F66735F636F7079
.section .bss
g_sector_0:
.space 512
g_partition_512:
.space 4
g_volume_end_516:
.space 4
g_fat_start_520:
.space 4
g_fat_size_524:
.space 4
g_data_start_528:
.space 4
g_last_cluster_532:
.space 4
g_root_536:
.space 4
g_cache_lba_540:
.space 4
g_current_544:
.space 4
g_remaining_548:
.space 4
g_spc_552:
.space 2
g_mode_554:
.space 2
g_within_556:
.space 2
g_offset_558:
.space 2
g_chain_left_560:
.space 2
g_mounted_562:
.space 1
g_cache_valid_563:
.space 1
.section .text
__module_init:
    RET

c_61686E385F66735F6D6F756E74:
; C ahn8_fs.h:26  uint16_t ahn8_fs_mount(void);
    LDI16 RP1,42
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
L_8:
L_9:
L_10:
L_11:
L_12:
L_13:
L_14:
L_15:
L_16:
; C ahn8_fs.c:64  mounted=0;mode=0;cache_valid=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_mounted_562+0],R0
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_cache_valid_563+0],R0
; C ahn8_fs.c:65  r=ahn8_sd_init();if(r)return r;
    CALL c_61686E385F73645F696E6974
    STXI16 [RP3+32],RP0
    LDXI16 RP0,[RP3+32]
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+32]
    JMP L_1
L_17:
; C ahn8_fs.c:66  set32(&capacity,ahn8_sd_capacity(0),ahn8_sd_capacity(1));
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F73645F6361706163697479
    ADJSP +2
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL c_61686E385F73645F6361706163697479
    ADJSP +2
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
; C ahn8_fs.c:67  set32(&lba,0,0);r=block(&lba);if(r)return r;
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL fn_block_67
    ADJSP +2
    STXI16 [RP3+32],RP0
    LDXI16 RP0,[RP3+32]
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    LDXI16 RP0,[RP3+32]
    JMP L_1
L_19:
; C ahn8_fs.c:68  if(word_at(510)!=0xAA55)return AHN8_FS_FORMAT;
    LDI16 RP0,0x01FE
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    LDI16 RP1,0xAA55
    CMP16 RP0,RP1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_21:
; C ahn8_fs.c:69  if(sector[450]!=0x0B&&sector[450]!=0x0C)return AHN8_FS_FORMAT;
    LDI16 RP0,g_sector_0
    LDI16 RP1,0x01C2
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,g_sector_0
    LDI16 RP1,0x01C2
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_23:
; C ahn8_fs.c:70  read32(&partition,454);read32(&part_size,458);
    LDI16 RP0,g_partition_512
    PUSH16 RP0
    LDI16 RP0,0x01C6
    PUSH16 RP0
    CALL fn_read32_57
    ADJSP +4
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x01CA
    PUSH16 RP0
    CALL fn_read32_57
    ADJSP +4
; C ahn8_fs.c:71  if(partition.hi==0&&partition.lo<64)return AHN8_FS_FORMAT;
    LDI16 RP0,g_partition_512
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_29
; relaxed conditional jump
    LDI16 RP0,g_partition_512
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0040
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_30
L_29:
    LDI16 RP0,0
L_30:
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_27:
; C ahn8_fs.c:72  if(add32(&part_end,&partition,&part_size)||lt32(&capacity,&part_end))return AHN8_FS_FORMAT;
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_partition_512
    PUSH16 RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_add32_62
    ADJSP +6
    OR R0,R1
    BNE L_33
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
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
    LDI16 RP0,0x0101
    JMP L_1
L_31:
; C ahn8_fs.c:73  r=block(&partition);if(r)return r;
    LDI16 RP0,g_partition_512
    PUSH16 RP0
    CALL fn_block_67
    ADJSP +2
    STXI16 [RP3+32],RP0
    LDXI16 RP0,[RP3+32]
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+32]
    JMP L_1
L_35:
; C ahn8_fs.c:74  if(word_at(510)!=0xAA55||word_at(11)!=512||word_at(17)!=0||word_at(19)!=0||word_at(22)!=0||word_at(42)!=0)return AHN8_FS
    LDI16 RP0,0x01FE
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    LDI16 RP1,0xAA55
    CMP16 RP0,RP1
    BNE L_47
; relaxed conditional jump
    LDI16 RP0,0x000B
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_48
L_47:
    LDI16 RP0,1
L_48:
    OR R0,R1
    BNE L_45
; relaxed conditional jump
    LDI16 RP0,0x0011
    PUSH16 RP0
    CALL fn_word_at_56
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
    JR L_46
L_45:
    LDI16 RP0,1
L_46:
    OR R0,R1
    BNE L_43
; relaxed conditional jump
    LDI16 RP0,0x0013
    PUSH16 RP0
    CALL fn_word_at_56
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
    LDI16 RP0,0x0016
    PUSH16 RP0
    CALL fn_word_at_56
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
    JR L_42
L_41:
    LDI16 RP0,1
L_42:
    OR R0,R1
    BNE L_39
; relaxed conditional jump
    LDI16 RP0,0x002A
    PUSH16 RP0
    CALL fn_word_at_56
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
    JR L_40
L_39:
    LDI16 RP0,1
L_40:
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_37:
; C ahn8_fs.c:75  spc=sector[13];if(spc==0||spc>128||(spc&(spc-1)))return AHN8_FS_FORMAT;
    LDI16 RP0,g_sector_0
    LDI16 RP1,0x000D
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ST16 [g_spc_552+0],RP0
    LD16 RP0,[g_spc_552]
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LD16 RP0,[g_spc_552]
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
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
    LD16 RP0,[g_spc_552]
    PUSH16 RP0
    LD16 RP0,[g_spc_552]
    DEC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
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
    LDI16 RP0,0x0101
    JMP L_1
L_49:
; C ahn8_fs.c:76  reserved=word_at(14);nfat=sector[16];flags=word_at(40);
    LDI16 RP0,0x000E
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    STXI16 [RP3+34],RP0
    LDI16 RP0,g_sector_0
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+36],RP0
    LDI16 RP0,0x0028
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    STXI16 [RP3+40],RP0
; C ahn8_fs.c:77  if(reserved<1||(nfat!=1&&nfat!=2)||(flags&0x80))return AHN8_FS_FORMAT;
    LDXI16 RP0,[RP3+34]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BLO L_59
; relaxed conditional jump
    LDXI16 RP0,[RP3+36]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_61
; relaxed conditional jump
    LDXI16 RP0,[RP3+36]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_62
L_61:
    LDI16 RP0,0
L_62:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_60
L_59:
    LDI16 RP0,1
L_60:
    OR R0,R1
    BNE L_57
; relaxed conditional jump
    LDXI16 RP0,[RP3+40]
    ANDI R0,128
    LDI R1,0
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
    LDI16 RP0,0x0101
    JMP L_1
L_55:
; C ahn8_fs.c:78  read32(&total,32);read32(&fat_size,36);read32(&root,44);
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL fn_read32_57
    ADJSP +4
    LDI16 RP0,g_fat_size_524
    PUSH16 RP0
    LDI16 RP0,0x0024
    PUSH16 RP0
    CALL fn_read32_57
    ADJSP +4
    LDI16 RP0,g_root_536
    PUSH16 RP0
    LDI16 RP0,0x002C
    PUSH16 RP0
    CALL fn_read32_57
    ADJSP +4
; C ahn8_fs.c:79  if((fat_size.lo==0&&fat_size.hi==0)||lt32(&part_size,&total))return AHN8_FS_FORMAT;
    LDI16 RP0,g_fat_size_524
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_67
; relaxed conditional jump
    LDI16 RP0,g_fat_size_524
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_68
L_67:
    LDI16 RP0,0
L_68:
    OR R0,R1
    BNE L_65
; relaxed conditional jump
    LDI16 RP0,8
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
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
    LDI16 RP0,0x0101
    JMP L_1
L_63:
; C ahn8_fs.c:80  if(add32(&volume_end,&partition,&total))return AHN8_FS_FORMAT;
    LDI16 RP0,g_volume_end_516
    PUSH16 RP0
    LDI16 RP0,g_partition_512
    PUSH16 RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_add32_62
    ADJSP +6
    OR R0,R1
    BEQ L_69
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_69:
; C ahn8_fs.c:81  copy32(&fat_start,&partition);if(add16(&fat_start,reserved))return AHN8_FS_FORMAT;
    LDI16 RP0,g_fat_start_520
    PUSH16 RP0
    LDI16 RP0,g_partition_512
    PUSH16 RP0
    CALL fn_copy32_59
    ADJSP +4
    LDI16 RP0,g_fat_start_520
    PUSH16 RP0
    LDXI16 RP0,[RP3+34]
    PUSH16 RP0
    CALL fn_add16_63
    ADJSP +4
    OR R0,R1
    BEQ L_71
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_71:
; C ahn8_fs.c:82  set32(&overhead,reserved,0);
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+34]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
; C ahn8_fs.c:83  for(k=0;k<nfat;k++)if(add32(&overhead,&overhead,&fat_size))return AHN8_FS_FORMAT;
    LDI16 RP0,0x0000
    STXI16 [RP3+38],RP0
L_74:
    LDXI16 RP0,[RP3+38]
    LDXI16 RP1,[RP3+36]
    CMP16 RP0,RP1
    BHS L_76
; relaxed conditional jump
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_fat_size_524
    PUSH16 RP0
    CALL fn_add32_62
    ADJSP +6
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_77:
L_75:
    LDXI16 RP0,[RP3+38]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+38],RP0
    MOV16 RP0,RP2
    JR L_74
L_76:
L_73:
; C ahn8_fs.c:84  if(!lt32(&overhead,&total)||add32(&data_start,&partition,&overhead))return AHN8_FS_FORMAT;
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_81
; relaxed conditional jump
    LDI16 RP0,g_data_start_528
    PUSH16 RP0
    LDI16 RP0,g_partition_512
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_add32_62
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_82
L_81:
    LDI16 RP0,1
L_82:
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_79:
; C ahn8_fs.c:85  sub32(&data_count,&total,&overhead);
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_sub32_64
    ADJSP +6
; C ahn8_fs.c:86  for(k=spc;k>1;k=k>>1)shr32(&data_count);
    LD16 RP0,[g_spc_552]
    STXI16 [RP3+38],RP0
L_84:
    LDXI16 RP0,[RP3+38]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BLS L_86
; relaxed conditional jump
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_shr32_65
    ADJSP +2
L_85:
    LDXI16 RP0,[RP3+38]
    SHR R1
    RCR R0
    STXI16 [RP3+38],RP0
    JR L_84
L_86:
L_83:
; C ahn8_fs.c:87  set32(&need,65525,0);
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0xFFF5
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
; C ahn8_fs.c:88  if(lt32(&data_count,&need)||data_count.hi>=0x0FF0)return AHN8_FS_FORMAT;
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
    OR R0,R1
    BNE L_89
; relaxed conditional jump
    LDI16 RP0,20
    ADD16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0FF0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_90
L_89:
    LDI16 RP0,1
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_87:
; C ahn8_fs.c:89  copy32(&last_cluster,&data_count);if(add16(&last_cluster,1)||!legal_cluster(&root))return AHN8_FS_FORMAT;
    LDI16 RP0,g_last_cluster_532
    PUSH16 RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_copy32_59
    ADJSP +4
    LDI16 RP0,g_last_cluster_532
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_add16_63
    ADJSP +4
    OR R0,R1
    BNE L_93
; relaxed conditional jump
    LDI16 RP0,g_root_536
    PUSH16 RP0
    CALL fn_legal_cluster_68
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_94
L_93:
    LDI16 RP0,1
L_94:
    OR R0,R1
    BEQ L_91
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_1
L_91:
; C ahn8_fs.c:91  copy32(&need,&last_cluster);if(add16(&need,128))return AHN8_FS_FORMAT;
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_last_cluster_532
    PUSH16 RP0
    CALL fn_copy32_59
    ADJSP +4
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0080
    PUSH16 RP0
    CALL fn_add16_63
    ADJSP +4
    OR R0,R1
    BEQ L_95
; relaxed conditional jump
    LDI16 RP0,0x0101
    JR L_1
L_95:
; C ahn8_fs.c:92  for(k=0;k<7;k++)shr32(&need);
    LDI16 RP0,0x0000
    STXI16 [RP3+38],RP0
L_98:
    LDXI16 RP0,[RP3+38]
    LDI16 RP1,0x0007
    CMP16 RP0,RP1
    BHS L_100
; relaxed conditional jump
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_shr32_65
    ADJSP +2
L_99:
    LDXI16 RP0,[RP3+38]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+38],RP0
    MOV16 RP0,RP2
    JR L_98
L_100:
L_97:
; C ahn8_fs.c:93  if(lt32(&fat_size,&need))return AHN8_FS_FORMAT;
    LDI16 RP0,g_fat_size_524
    PUSH16 RP0
    LDI16 RP0,28
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
    OR R0,R1
    BEQ L_101
; relaxed conditional jump
    LDI16 RP0,0x0101
    JR L_1
L_101:
; C ahn8_fs.c:94  mounted=1;return 0;
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_mounted_562+0],R0
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,42
    ADD16 RP3,RP1
    RET

c_61686E385F66735F726F6F74:
; C ahn8_fs.h:27  uint16_t ahn8_fs_root(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_104:
; C ahn8_fs.c:138  uint16_t ahn8_fs_root(void){return make_cursor(root.lo,root.hi,1);}
    LDI16 RP0,g_root_536
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,g_root_536
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_make_cursor_72
    ADJSP +6
    JR L_103
L_105:
    LDI16 RP0,0
L_103:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_61686E385F66735F656E746572:
; C ahn8_fs.h:28  uint16_t ahn8_fs_enter(const Ahn8FsEntry *entry);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_107:
; C ahn8_fs.c:141  if(!(entry->attributes&0x10))return AHN8_FS_FORMAT;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,13
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDI16 RP0,0x0101
    JR L_106
L_109:
; C ahn8_fs.c:142  return make_cursor(entry->cluster_low,entry->cluster_high,1);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,14
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0001
    PUSH16 RP0
    CALL fn_make_cursor_72
    ADJSP +6
    JR L_106
L_108:
    LDI16 RP0,0
L_106:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_61686E385F66735F6E657874:
; C ahn8_fs.h:29  uint16_t ahn8_fs_next(Ahn8FsEntry *entry);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_112:
L_114:
L_115:
L_116:
L_117:
L_118:
L_119:
; C ahn8_fs.c:147  if(mode!=1)return AHN8_FS_STATE;
    LD16 RP0,[g_mode_554]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BEQ L_120
; relaxed conditional jump
    LDI16 RP0,0x0103
    JMP L_111
L_120:
L_123:
; C ahn8_fs.c:150  r=cursor_block();if(r){mode=0;return r;}
    CALL fn_cursor_block_71
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDXI16 RP0,[RP3+2]
    JMP L_111
L_129:
L_127:
; C ahn8_fs.c:151  p=offset;offset=offset+32;c=sector[p];a=sector[p+11];
    LD16 RP0,[g_offset_558]
    STXI16 [RP3+4],RP0
    LD16 RP0,[g_offset_558]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    ST16 [g_offset_558+0],RP0
    LDI16 RP0,g_sector_0
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDI16 RP0,g_sector_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+11],R0
; C ahn8_fs.c:152  if(c==0){mode=0;return AHN8_FS_END;}
    LDXI R0,[RP3+10]
    LDI R1,0
    OR R0,R1
    BNE L_130
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDI16 RP0,0x0100
    JMP L_111
L_132:
L_130:
; C ahn8_fs.c:153  if(c==0xE5||c==0x2E||(a&8)||a==0x0F)continue;
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x00E5
    CMP16 RP0,RP1
    BEQ L_139
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x002E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_140
L_139:
    LDI16 RP0,1
L_140:
    OR R0,R1
    BNE L_137
; relaxed conditional jump
    LDXI R0,[RP3+11]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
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
    LDXI R0,[RP3+11]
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
    JR L_136
L_135:
    LDI16 RP0,1
L_136:
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    JMP L_124
L_133:
; C ahn8_fs.c:155  n=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
; C ahn8_fs.c:156  for(i=0;i<8;i++){c=sector[p+i];if(c==32)break;entry->name[n++]=(char)(c>=32&&c<=126?c:63);}
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_142:
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLO +3
    JMP L_144
    LDI16 RP0,g_sector_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_146
; relaxed conditional jump
    JR L_144
L_146:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_150
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x007E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_151
L_150:
    LDI16 RP0,0
L_151:
    OR R0,R1
    BEQ L_148
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    JR L_149
L_148:
    LDI16 RP0,0x003F
L_149:
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_145:
L_143:
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    JMP L_142
L_144:
L_141:
; C ahn8_fs.c:157  if(sector[p+8]!=32)
    LDI16 RP0,g_sector_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE +3
    JMP L_152
; C ahn8_fs.c:159  entry->name[n++]='.';
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_fs.c:160  for(i=8;i<11;i++){c=sector[p+i];if(c==32)break;entry->name[n++]=(char)(c>=32&&c<=126?c:63);}
    LDI16 RP0,0x0008
    STXI16 [RP3+8],RP0
L_156:
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x000B
    CMP16 RP0,RP1
    BLO +3
    JMP L_158
    LDI16 RP0,g_sector_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+10],R0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BNE L_160
; relaxed conditional jump
    JR L_158
L_160:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+6],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLT L_164
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    LDI16 RP1,0x007E
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_165
L_164:
    LDI16 RP0,0
L_165:
    OR R0,R1
    BEQ L_162
; relaxed conditional jump
    LDXI R0,[RP3+10]
    LDI R1,0
    JR L_163
L_162:
    LDI16 RP0,0x003F
L_163:
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_159:
L_157:
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+8],RP0
    MOV16 RP0,RP2
    JMP L_156
L_158:
L_155:
L_154:
L_152:
; C ahn8_fs.c:162  entry->name[n]=0;entry->attributes=a;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,13
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+11]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_fs.c:163  entry->cluster_low=word_at(p+26);entry->cluster_high=word_at(p+20)&0x0FFF;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,14
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x001A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,16
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0014
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    ANDI R1,15
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs.c:164  entry->size_low=word_at(p+28);entry->size_high=word_at(p+30);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,18
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,20
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x001E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs.c:165  return 0;
    LDI16 RP0,0x0000
    JR L_111
L_126:
L_124:
; C ahn8_fs.c:148  for(;;)
    JMP L_123
L_125:
L_122:
L_113:
    LDI16 RP0,0
L_111:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_61686E385F66735F6F70656E:
; C ahn8_fs.h:30  uint16_t ahn8_fs_open(const Ahn8FsEntry *entry);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_167:
; C ahn8_fs.c:170  if(!mounted)return AHN8_FS_STATE;
    LD R0,[g_mounted_562]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_169
; relaxed conditional jump
    LDI16 RP0,0x0103
    JMP L_166
L_169:
; C ahn8_fs.c:171  if(entry->attributes&0x18)return AHN8_FS_FORMAT;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,13
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,24
    LDI R1,0
    OR R0,R1
    BEQ L_171
; relaxed conditional jump
    LDI16 RP0,0x0101
    JMP L_166
L_171:
; C ahn8_fs.c:172  set32(&remaining,entry->size_low,entry->size_high);
    LDI16 RP0,g_remaining_548
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,20
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
; C ahn8_fs.c:173  if(!remaining.lo&&!remaining.hi){mode=2;return 0;}
    LDI16 RP0,g_remaining_548
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_175
; relaxed conditional jump
    LDI16 RP0,g_remaining_548
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_176
L_175:
    LDI16 RP0,0
L_176:
    OR R0,R1
    BEQ L_173
; relaxed conditional jump
    LDI16 RP0,0x0002
    ST16 [g_mode_554+0],RP0
    LDI16 RP0,0x0000
    JR L_166
L_177:
L_173:
; C ahn8_fs.c:174  return make_cursor(entry->cluster_low,entry->cluster_high,2);
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,14
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,16
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL fn_make_cursor_72
    ADJSP +6
    JR L_166
L_168:
    LDI16 RP0,0
L_166:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_61686E385F66735F72656164:
; C ahn8_fs.h:31  uint16_t ahn8_fs_read(uint8_t *buffer,uint16_t count,uint16_t *actual);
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
L_179:
L_181:
L_182:
L_183:
; C ahn8_fs.c:179  *actual=0;
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs.c:180  if(mode!=2)return AHN8_FS_STATE;
    LD16 RP0,[g_mode_554]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ L_184
; relaxed conditional jump
    LDI16 RP0,0x0103
    JMP L_178
L_184:
; C ahn8_fs.c:181  if(!remaining.lo&&!remaining.hi)return AHN8_FS_END;
    LDI16 RP0,g_remaining_548
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_188
; relaxed conditional jump
    LDI16 RP0,g_remaining_548
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_189
L_188:
    LDI16 RP0,0
L_189:
    OR R0,R1
    BEQ L_186
; relaxed conditional jump
    LDI16 RP0,0x0100
    JMP L_178
L_186:
L_191:
; C ahn8_fs.c:182  while(count&&(remaining.lo||remaining.hi))
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_194
; relaxed conditional jump
    LDI16 RP0,g_remaining_548
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_196
; relaxed conditional jump
    LDI16 RP0,g_remaining_548
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_197
L_196:
    LDI16 RP0,1
L_197:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_195
L_194:
    LDI16 RP0,0
L_195:
    OR R0,R1
    BNE +3
    JMP L_193
; C ahn8_fs.c:184  r=cursor_block();if(r){mode=0;return r==AHN8_FS_END?AHN8_FS_CHAIN:r;}
    CALL fn_cursor_block_71
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_199
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0100
    CMP16 RP0,RP1
    BNE L_202
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_203
L_202:
    LDXI16 RP0,[RP3+6]
L_203:
    JMP L_178
L_201:
L_199:
; C ahn8_fs.c:185  n=512-offset;if(n>count)n=count;
    LDI16 RP0,0x0200
    LD16 RP1,[g_offset_558]
    SUB16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BLS L_204
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+8],RP0
L_204:
; C ahn8_fs.c:186  if(!remaining.hi&&n>remaining.lo)n=remaining.lo;
    LDI16 RP0,g_remaining_548
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_208
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,g_remaining_548
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_209
L_208:
    LDI16 RP0,0
L_209:
    OR R0,R1
    BEQ L_206
; relaxed conditional jump
    LDI16 RP0,g_remaining_548
    LDX16 RP0,[RP0]
    STXI16 [RP3+8],RP0
L_206:
; C ahn8_fs.c:187  ahn8_fs_copy(sector+offset,buffer,n);
    LDI16 RP0,g_sector_0
    LD16 RP1,[g_offset_558]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
; C ahn8_fs.c:188  buffer=buffer+n;offset=offset+n;count=count-n;*actual=*actual+n;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
    LD16 RP0,[g_offset_558]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    ST16 [g_offset_558+0],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+8]
    SUB16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs.c:189  set32(&chunk,n,0);sub32(&remaining,&remaining,&chunk);
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
    LDI16 RP0,g_remaining_548
    PUSH16 RP0
    LDI16 RP0,g_remaining_548
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_sub32_64
    ADJSP +6
L_198:
L_192:
; C ahn8_fs.c:182  while(count&&(remaining.lo||remaining.hi))
    JMP L_191
L_193:
L_190:
; C ahn8_fs.c:192  if(!remaining.lo&&!remaining.hi)
    LDI16 RP0,g_remaining_548
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_212
; relaxed conditional jump
    LDI16 RP0,g_remaining_548
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_213
L_212:
    LDI16 RP0,0
L_213:
    OR R0,R1
    BEQ L_210
; relaxed conditional jump
; C ahn8_fs.c:194  r=next_cluster();
    CALL fn_next_cluster_70
    STXI16 [RP3+6],RP0
; C ahn8_fs.c:195  if(r!=AHN8_FS_END){mode=0;return r==0?AHN8_FS_CHAIN:r;}
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0100
    CMP16 RP0,RP1
    BEQ L_215
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BNE L_218
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_219
L_218:
    LDXI16 RP0,[RP3+6]
L_219:
    JR L_178
L_217:
L_215:
L_214:
L_210:
; C ahn8_fs.c:197  return 0;
    LDI16 RP0,0x0000
    JR L_178
L_180:
    LDI16 RP0,0
L_178:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_61686E385F66735F636C6F7365:
; C ahn8_fs.h:32  void ahn8_fs_close(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_221:
; C ahn8_fs.c:199  void ahn8_fs_close(void){mode=0;cache_valid=0;}
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_cache_valid_563+0],R0
L_222:
    LDI16 RP0,0
L_220:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_word_at_56:
; C ahn8_fs.c:10  static uint16_t word_at(uint16_t pos){return (uint16_t)sector[pos]|((uint16_t)sector[pos+1]<<8);}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_224:
    LDI16 RP0,g_sector_0
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_sector_0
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
    JR L_223
L_225:
    LDI16 RP0,0
L_223:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_read32_57:
; C ahn8_fs.c:11  static void read32(U32 *a,uint16_t pos){a->lo=word_at(pos);a->hi=word_at(pos+2);}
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
L_227:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    CALL fn_word_at_56
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
L_228:
    LDI16 RP0,0
L_226:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_set32_58:
; C ahn8_fs.c:12  static void set32(U32 *a,uint16_t low,uint16_t high){a->lo=low;a->hi=high;}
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
L_230:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    POP16 RP1
    STX16 [RP1],RP0
L_231:
    LDI16 RP0,0
L_229:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_copy32_59:
; C ahn8_fs.c:13  static void copy32(U32 *a,const U32 *b){a->lo=b->lo;a->hi=b->hi;}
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
L_233:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
L_234:
    LDI16 RP0,0
L_232:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_eq32_60:
; C ahn8_fs.c:14  static uint16_t eq32(const U32 *a,const U32 *b){return a->lo==b->lo&&a->hi==b->hi;}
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
L_236:
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_238
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_239
L_238:
    LDI16 RP0,0
L_239:
    JR L_235
L_237:
    LDI16 RP0,0
L_235:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_lt32_61:
; C ahn8_fs.c:15  static uint16_t lt32(const U32 *a,const U32 *b)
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
L_241:
; C ahn8_fs.c:17  if(a->hi!=b->hi)return a->hi<b->hi;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BEQ L_243
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    JR L_240
L_243:
; C ahn8_fs.c:18  return a->lo<b->lo;
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    JR L_240
L_242:
    LDI16 RP0,0
L_240:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_add32_62:
; C ahn8_fs.c:21  static uint16_t add32(U32 *out,const U32 *a,const U32 *b)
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
L_246:
L_248:
L_249:
L_250:
L_251:
; C ahn8_fs.c:24  lo=a->lo+b->lo;carry=lo<a->lo;hi=a->hi+b->hi;overflow=hi<a->hi;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    STXI16 [RP3+12],RP0
; C ahn8_fs.c:25  if(carry&&hi==0xFFFF)overflow=1;
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_254
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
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
    LDI16 RP0,0x0001
    STXI16 [RP3+12],RP0
L_252:
; C ahn8_fs.c:26  out->lo=lo;out->hi=hi+carry;return overflow;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+12]
    JR L_245
L_247:
    LDI16 RP0,0
L_245:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_add16_63:
; C ahn8_fs.c:28  static uint16_t add16(U32 *a,uint16_t b)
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
L_257:
; C ahn8_fs.c:30  uint16_t lo=a->lo+b;
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+2]
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
L_259:
; C ahn8_fs.c:31  if(lo<a->lo){if(a->hi==0xFFFF)return 1;a->hi=a->hi+1;}
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_260
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_263
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_256
L_263:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    INC16 RP0
    POP16 RP1
    STX16 [RP1],RP0
L_262:
L_260:
; C ahn8_fs.c:32  a->lo=lo;return 0;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_256
L_258:
    LDI16 RP0,0
L_256:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_sub32_64:
; C ahn8_fs.c:34  static void sub32(U32 *out,const U32 *a,const U32 *b)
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
L_266:
; C ahn8_fs.c:36  uint16_t lo=a->lo-b->lo,borrow=a->lo<b->lo,hi=a->hi-b->hi-borrow;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
L_268:
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    STXI16 [RP3+8],RP0
L_269:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDXI16 RP1,[RP3+8]
    SUB16 RP0,RP1
    STXI16 [RP3+10],RP0
L_270:
; C ahn8_fs.c:37  out->lo=lo;out->hi=hi;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    POP16 RP1
    STX16 [RP1],RP0
L_267:
    LDI16 RP0,0
L_265:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_shr32_65:
; C ahn8_fs.c:39  static void shr32(U32 *a){a->lo=(a->lo>>1)|(a->hi<<15);a->hi=a->hi>>1;}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_272:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    SHR R1
    RCR R0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV R1,R0
    LDI R0,0
    LDI R2,7
L_274:
    SHL R0
    RCL R1
    DEC R2
    BNE L_274
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    SHR R1
    RCR R0
    POP16 RP1
    STX16 [RP1],RP0
L_273:
    LDI16 RP0,0
L_271:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_shl32_66:
; C ahn8_fs.c:40  static uint16_t shl32(U32 *a)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_276:
; C ahn8_fs.c:42  if(a->hi&0x8000)return 1;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI R0,0
    ANDI R1,128
    OR R0,R1
    BEQ L_278
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_275
L_278:
; C ahn8_fs.c:43  a->hi=(a->hi<<1)|(a->lo>>15);a->lo=a->lo<<1;return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    SHL R0
    RCL R1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    MOV R0,R1
    LDI R1,0
    LDI R2,7
L_280:
    SHR R1
    RCR R0
    DEC R2
    BNE L_280
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    SHL R0
    RCL R1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,0x0000
    JR L_275
L_277:
    LDI16 RP0,0
L_275:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_block_67:
; C ahn8_fs.c:45  static uint16_t block(const U32 *lba)
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_282:
L_284:
; C ahn8_fs.c:48  if(cache_valid&&eq32(lba,&cache_lba))return 0;
    LD R0,[g_cache_valid_563]
    LDI R1,0
    OR R0,R1
    BEQ L_287
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_cache_lba_540
    PUSH16 RP0
    CALL fn_eq32_60
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_288
L_287:
    LDI16 RP0,0
L_288:
    OR R0,R1
    BEQ L_285
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_281
L_285:
; C ahn8_fs.c:49  cache_valid=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [g_cache_valid_563+0],R0
; C ahn8_fs.c:50  result=ahn8_sd_read(lba->lo,lba->hi,sector);
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,g_sector_0
    PUSH16 RP0
    CALL c_61686E385F73645F72656164
    ADJSP +6
    STXI16 [RP3+2],RP0
; C ahn8_fs.c:51  if(result)return result;
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BEQ L_289
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    JR L_281
L_289:
; C ahn8_fs.c:52  copy32(&cache_lba,lba);cache_valid=1;return 0;
    LDI16 RP0,g_cache_lba_540
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_copy32_59
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    ST [g_cache_valid_563+0],R0
    LDI16 RP0,0x0000
    JR L_281
L_283:
    LDI16 RP0,0
L_281:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_legal_cluster_68:
; C ahn8_fs.c:54  static uint16_t legal_cluster(const U32 *a)
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_292:
; C ahn8_fs.c:56  if(a->hi==0&&a->lo<2)return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_296
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_297
L_296:
    LDI16 RP0,0
L_297:
    OR R0,R1
    BEQ L_294
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_291
L_294:
; C ahn8_fs.c:57  if(a->hi>=0x0FF0)return 0;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0FF0
    CMP16 RP0,RP1
    BLO L_298
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_291
L_298:
; C ahn8_fs.c:58  return !lt32(&last_cluster,a);
    LDI16 RP0,g_last_cluster_532
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    JR L_291
L_293:
    LDI16 RP0,0
L_291:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_first_sector_69:
; C ahn8_fs.c:96  static uint16_t first_sector(U32 *lba)
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_301:
L_303:
L_304:
L_305:
; C ahn8_fs.c:99  if(!legal_cluster(&current))return AHN8_FS_CHAIN;
    LDI16 RP0,g_current_544
    PUSH16 RP0
    CALL fn_legal_cluster_68
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_306
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_300
L_306:
; C ahn8_fs.c:100  set32(&two,2,0);sub32(&c,&current,&two);
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_current_544
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_sub32_64
    ADJSP +6
; C ahn8_fs.c:101  for(k=spc;k>1;k=k>>1)if(shl32(&c))return AHN8_FS_CHAIN;
    LD16 RP0,[g_spc_552]
    STXI16 [RP3+10],RP0
L_309:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BLS L_311
; relaxed conditional jump
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_shl32_66
    ADJSP +2
    OR R0,R1
    BEQ L_312
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_300
L_312:
L_310:
    LDXI16 RP0,[RP3+10]
    SHR R1
    RCR R0
    STXI16 [RP3+10],RP0
    JR L_309
L_311:
L_308:
; C ahn8_fs.c:102  if(add32(lba,&data_start,&c)||add16(lba,within)||!lt32(lba,&volume_end))return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_data_start_528
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_add32_62
    ADJSP +6
    OR R0,R1
    BNE L_318
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LD16 RP0,[g_within_556]
    PUSH16 RP0
    CALL fn_add16_63
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_319
L_318:
    LDI16 RP0,1
L_319:
    OR R0,R1
    BNE L_316
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,g_volume_end_516
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_317
L_316:
    LDI16 RP0,1
L_317:
    OR R0,R1
    BEQ L_314
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_300
L_314:
; C ahn8_fs.c:103  return 0;
    LDI16 RP0,0x0000
    JR L_300
L_302:
    LDI16 RP0,0
L_300:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_next_cluster_70:
; C ahn8_fs.c:105  static uint16_t next_cluster(void)
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_321:
L_323:
L_324:
L_325:
L_326:
; C ahn8_fs.c:108  if(!legal_cluster(&current))return AHN8_FS_CHAIN;
    LDI16 RP0,g_current_544
    PUSH16 RP0
    CALL fn_legal_cluster_68
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_327
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_320
L_327:
; C ahn8_fs.c:109  index=(current.lo&127)<<2;
    LDI16 RP0,g_current_544
    LDX16 RP0,[RP0]
    ANDI R0,127
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    STXI16 [RP3+8],RP0
; C ahn8_fs.c:110  lba.lo=(current.lo>>7)|(current.hi<<9);lba.hi=current.hi>>7;
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_current_544
    LDX16 RP0,[RP0]
    LDI R2,7
L_329:
    SHR R1
    RCR R0
    DEC R2
    BNE L_329
    PUSH16 RP0
    LDI16 RP0,g_current_544
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV R1,R0
    LDI R0,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    POP16 RP1
    STX16 [RP1],RP0
    MOV16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,g_current_544
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI R2,7
L_330:
    SHR R1
    RCR R0
    DEC R2
    BNE L_330
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs.c:111  if(!lt32(&lba,&fat_size)||add32(&lba,&fat_start,&lba))return AHN8_FS_CHAIN;
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_fat_size_524
    PUSH16 RP0
    CALL fn_lt32_61
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_333
; relaxed conditional jump
    MOV16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_fat_start_520
    PUSH16 RP0
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL fn_add32_62
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_334
L_333:
    LDI16 RP0,1
L_334:
    OR R0,R1
    BEQ L_331
; relaxed conditional jump
    LDI16 RP0,0x0102
    JMP L_320
L_331:
; C ahn8_fs.c:112  r=block(&lba);if(r)return r;
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL fn_block_67
    ADJSP +2
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_335
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_320
L_335:
; C ahn8_fs.c:113  read32(&entry,index);entry.hi=entry.hi&0x0FFF;
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL fn_read32_57
    ADJSP +4
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    ANDI R1,15
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_fs.c:114  if(entry.hi==0x0FFF&&entry.lo>=0xFFF8)return AHN8_FS_END;
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0FFF
    CMP16 RP0,RP1
    BNE L_339
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    LDX16 RP0,[RP0]
    LDI16 RP1,0xFFF8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_340
L_339:
    LDI16 RP0,0
L_340:
    OR R0,R1
    BEQ L_337
; relaxed conditional jump
    LDI16 RP0,0x0100
    JMP L_320
L_337:
; C ahn8_fs.c:115  if(!legal_cluster(&entry)||eq32(&entry,&current))return AHN8_FS_CHAIN;
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_legal_cluster_68
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_343
; relaxed conditional jump
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_current_544
    PUSH16 RP0
    CALL fn_eq32_60
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_344
L_343:
    LDI16 RP0,1
L_344:
    OR R0,R1
    BEQ L_341
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_320
L_341:
; C ahn8_fs.c:116  if(chain_left==0)return AHN8_FS_LIMIT;
    LD16 RP0,[g_chain_left_560]
    OR R0,R1
    BNE L_345
; relaxed conditional jump
    LDI16 RP0,0x0104
    JR L_320
L_345:
; C ahn8_fs.c:117  chain_left=chain_left-1;
    LD16 RP0,[g_chain_left_560]
    DEC16 RP0
    ST16 [g_chain_left_560+0],RP0
; C ahn8_fs.c:118  copy32(&current,&entry);within=0;offset=0;return 0;
    LDI16 RP0,g_current_544
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_copy32_59
    ADJSP +4
    LDI16 RP0,0x0000
    ST16 [g_within_556+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_offset_558+0],RP0
    LDI16 RP0,0x0000
    JR L_320
L_322:
    LDI16 RP0,0
L_320:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_cursor_block_71:
; C ahn8_fs.c:120  static uint16_t cursor_block(void)
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_348:
L_350:
L_351:
; C ahn8_fs.c:123  if(offset==512)
    LD16 RP0,[g_offset_558]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BNE L_352
; relaxed conditional jump
; C ahn8_fs.c:125  offset=0;within=within+1;
    LDI16 RP0,0x0000
    ST16 [g_offset_558+0],RP0
    LD16 RP0,[g_within_556]
    INC16 RP0
    ST16 [g_within_556+0],RP0
; C ahn8_fs.c:126  if(within>=spc){r=next_cluster();if(r)return r;}
    LD16 RP0,[g_within_556]
    LD16 RP1,[g_spc_552]
    CMP16 RP0,RP1
    BLO L_355
; relaxed conditional jump
    CALL fn_next_cluster_70
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_358
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_347
L_358:
L_357:
L_355:
L_354:
L_352:
; C ahn8_fs.c:128  r=first_sector(&lba);if(r)return r;
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL fn_first_sector_69
    ADJSP +2
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_360
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_347
L_360:
; C ahn8_fs.c:129  return block(&lba);
    MOV16 RP0,RP3
    PUSH16 RP0
    CALL fn_block_67
    ADJSP +2
    JR L_347
L_349:
    LDI16 RP0,0
L_347:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_make_cursor_72:
; C ahn8_fs.c:131  static uint16_t make_cursor(uint16_t lo,uint16_t hi,uint16_t kind)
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
L_363:
; C ahn8_fs.c:133  if(!mounted)return AHN8_FS_STATE;
    LD R0,[g_mounted_562]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_365
; relaxed conditional jump
    LDI16 RP0,0x0103
    JR L_362
L_365:
; C ahn8_fs.c:134  set32(&current,lo,hi);
    LDI16 RP0,g_current_544
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    CALL fn_set32_58
    ADJSP +6
; C ahn8_fs.c:135  if(!legal_cluster(&current)){mode=0;return AHN8_FS_CHAIN;}
    LDI16 RP0,g_current_544
    PUSH16 RP0
    CALL fn_legal_cluster_68
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_367
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [g_mode_554+0],RP0
    LDI16 RP0,0x0102
    JR L_362
L_369:
L_367:
; C ahn8_fs.c:136  mode=kind;within=0;offset=0;chain_left=4095;return 0;
    LDXI16 RP0,[RP3+4]
    ST16 [g_mode_554+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_within_556+0],RP0
    LDI16 RP0,0x0000
    ST16 [g_offset_558+0],RP0
    LDI16 RP0,0x0FFF
    ST16 [g_chain_left_560+0],RP0
    LDI16 RP0,0x0000
    JR L_362
L_364:
    LDI16 RP0,0
L_362:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
