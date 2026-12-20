; AHN-8 C relocatable module
.extern c_61686E385F62696F735F76657273696F6E
.extern c_61686E385F62616E6B5F636F756E74
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F62616E6B5F63757272656E74
.extern c_61686E385F6C61756E63685F737461676564
.extern c_61686E385F66735F6F70656E
.extern c_61686E385F66735F72656164
.extern c_61686E385F66735F636C6F7365
.global c_61686E385F65786563
.extern c_61686E385F73746167655F637263
.section .bss
g_chunk_0:
.space 512
.section .text
__module_init:
    LDI16 RP1,6
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDI16 RP1,6
    ADD16 RP3,RP1
    RET

c_61686E385F65786563:
; C ahn8_fs.h:51  uint16_t ahn8_exec(const Ahn8FsEntry *entry);
    LDI16 RP1,12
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
L_7:
; C ahn8_exec.c:55  if(ahn8_bios_version()<0x101)return AHN8_FS_EXEC;
    CALL c_61686E385F62696F735F76657273696F6E
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BHS L_8
; relaxed conditional jump
    LDI16 RP0,0x0105
    JMP L_1
L_8:
; C ahn8_exec.c:56  if(entry->size_high>2||(!entry->size_high&&entry->size_low<17))return AHN8_FS_EXEC;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,20
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BHI L_12
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,20
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_14
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0011
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLO +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_15
L_14:
    LDI16 RP0,0
L_15:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_13
L_12:
    LDI16 RP0,1
L_13:
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0x0105
    JR L_1
L_10:
; C ahn8_exec.c:57  r=ahn8_fs_open(entry);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_61686E385F66735F6F70656E
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_1
L_16:
; C ahn8_exec.c:58  previous=ahn8_bank_current();r=load(entry,&size,&expected);
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,4
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL fn_load_59
    ADJSP +6
    STXI16 [RP3+6],RP0
; C ahn8_exec.c:59  ahn8_bank_select(previous);ahn8_fs_close();
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    CALL c_61686E385F66735F636C6F7365
; C ahn8_exec.c:60  if(r)return r;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_1
L_18:
; C ahn8_exec.c:61  return ahn8_launch_staged(size,expected);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    CALL c_61686E385F6C61756E63685F737461676564
    ADJSP +4
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_hword_55:
; C ahn8_exec.c:3  static uint16_t hword(uint16_t p){return (uint16_t)chunk[p]|((uint16_t)chunk[p+1]<<8);}
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_21:
    LDI16 RP0,g_chunk_0
    LDXI16 RP1,[RP3+0]
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,g_chunk_0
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
    JR L_20
L_22:
    LDI16 RP0,0
L_20:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_exact_57:
; C ahn8_exec.c:5  static uint16_t exact(uint16_t n)
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_24:
L_26:
; C ahn8_exec.c:7  uint16_t actual,r=ahn8_fs_read(chunk,n,&actual);
    LDI16 RP0,g_chunk_0
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_61686E385F66735F72656164
    ADJSP +6
    STXI16 [RP3+4],RP0
L_27:
; C ahn8_exec.c:8  if(r)return r;
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    JR L_23
L_28:
; C ahn8_exec.c:9  if(actual!=n)return AHN8_FS_CHAIN;
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0x0102
    JR L_23
L_30:
; C ahn8_exec.c:10  return 0;
    LDI16 RP0,0x0000
    JR L_23
L_25:
    LDI16 RP0,0
L_23:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

fn_stage_58:
; C ahn8_exec.c:13  static uint16_t stage(uint16_t size,uint16_t bank,uint16_t expected)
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
L_33:
; C ahn8_exec.c:15  uint16_t done=0,crc=0xFFFF,r,n;
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_35:
    LDI16 RP0,0xFFFF
    STXI16 [RP3+8],RP0
L_36:
L_37:
L_38:
L_40:
; C ahn8_exec.c:16  while(done<size)
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BLO +3
    JMP L_42
; C ahn8_exec.c:18  n=size-done;if(n>512)n=512;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+6]
    SUB16 RP0,RP1
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_44
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+12],RP0
L_44:
; C ahn8_exec.c:19  r=exact(n);if(r)return r;
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    CALL fn_exact_57
    ADJSP +2
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_32
L_46:
; C ahn8_exec.c:20  if(!(done&0xFFF)){r=ahn8_bank_select(bank+(done>>12));if(r)return r;}
    LDXI16 RP0,[RP3+6]
    ANDI R1,15
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_48
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    MOV R0,R1
    LDI R1,0
    LDI R2,4
L_51:
    SHR R1
    RCR R0
    DEC R2
    BNE L_51
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JR L_32
L_52:
L_50:
L_48:
; C ahn8_exec.c:21  crc=ahn8_stage_crc(chunk,(volatile uint8_t *)(0xE000+(done&0xFFF)),n,crc);
    LDI16 RP0,g_chunk_0
    PUSH16 RP0
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    ANDI R1,15
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F73746167655F637263
    ADJSP +8
    STXI16 [RP3+8],RP0
; C ahn8_exec.c:22  done=done+n;
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
L_43:
L_41:
; C ahn8_exec.c:16  while(done<size)
    JMP L_40
L_42:
L_39:
; C ahn8_exec.c:24  if(crc!=expected)return AHN8_FS_CRC;
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BEQ L_54
; relaxed conditional jump
    LDI16 RP0,0x0106
    JR L_32
L_54:
; C ahn8_exec.c:25  return 0;
    LDI16 RP0,0x0000
    JR L_32
L_34:
    LDI16 RP0,0
L_32:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

fn_load_59:
; C ahn8_exec.c:27  static uint16_t load(const Ahn8FsEntry *entry,uint16_t *size,uint16_t *expected)
    LDI16 RP1,28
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
L_57:
L_59:
; C ahn8_exec.c:29  uint16_t r,count=0,index;
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_60:
L_61:
L_62:
; C ahn8_exec.c:31  r=exact(16);if(r)return r;
    LDI16 RP0,0x0010
    PUSH16 RP0
    CALL fn_exact_57
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_63
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_56
L_63:
; C ahn8_exec.c:32  if(chunk[0]!=65||chunk[1]!=56||chunk[2]!=88||chunk[5]!=1||hword(10)!=0x1000||hword(14))
    LDI16 RP0,g_chunk_0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_75
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0038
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
    LDI16 RP0,g_chunk_0
    INC16 RP0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0058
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
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_72
L_71:
    LDI16 RP0,1
L_72:
    OR R0,R1
    BNE L_69
; relaxed conditional jump
    LDI16 RP0,0x000A
    PUSH16 RP0
    CALL fn_hword_55
    ADJSP +2
    LDI16 RP1,0x1000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_70
L_69:
    LDI16 RP0,1
L_70:
    OR R0,R1
    BNE L_67
; relaxed conditional jump
    LDI16 RP0,0x000E
    PUSH16 RP0
    CALL fn_hword_55
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_68
L_67:
    LDI16 RP0,1
L_68:
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
; C ahn8_exec.c:33  return AHN8_FS_EXEC;
    LDI16 RP0,0x0105
    JMP L_56
L_65:
; C ahn8_exec.c:34  if(chunk[3]==49&&chunk[4]==1&&chunk[6]<=1&&!chunk[7])count=0;
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BNE L_83
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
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
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_82
L_81:
    LDI16 RP0,0
L_82:
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0007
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
    JR L_80
L_79:
    LDI16 RP0,0
L_80:
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
    JMP L_78
L_77:
; C ahn8_exec.c:35  else if(chunk[3]==50&&chunk[4]==2&&chunk[6]==3&&chunk[7]>=1&&chunk[7]<=32&&ahn8_bios_version()>=0x103)
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0032
    CMP16 RP0,RP1
    BNE L_95
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_96
L_95:
    LDI16 RP0,0
L_96:
    OR R0,R1
    BEQ L_93
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_94
L_93:
    LDI16 RP0,0
L_94:
    OR R0,R1
    BEQ L_91
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_92
L_91:
    LDI16 RP0,0
L_92:
    OR R0,R1
    BEQ L_89
; relaxed conditional jump
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_90
L_89:
    LDI16 RP0,0
L_90:
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    CALL c_61686E385F62696F735F76657273696F6E
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_88
L_87:
    LDI16 RP0,0
L_88:
    OR R0,R1
    BEQ L_85
; relaxed conditional jump
; C ahn8_exec.c:37  count=chunk[7];
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+8],RP0
; C ahn8_exec.c:38  if(ahn8_bank_count()<112+count)return AHN8_FS_EXEC;
    CALL c_61686E385F62616E6B5F636F756E74
    PUSH16 RP0
    LDI16 RP0,0x0070
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_98
; relaxed conditional jump
    LDI16 RP0,0x0105
    JMP L_56
L_98:
L_97:
    JR L_86
L_85:
; C ahn8_exec.c:40  else return AHN8_FS_EXEC;
    LDI16 RP0,0x0105
    JMP L_56
L_86:
L_78:
; C ahn8_exec.c:41  *size=hword(8);*expected=hword(12);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    CALL fn_hword_55
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x000C
    PUSH16 RP0
    CALL fn_hword_55
    ADJSP +2
    POP16 RP1
    STX16 [RP1],RP0
; C ahn8_exec.c:42  total=(uint32_t)*size+16+(uint32_t)count*4098;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDI16 RP2,16
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    PUSH16 RP0
    LDI16 RP0,0x1002
    MOV16 RP2,RP0
    LDI16 RP0,24
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP0
    PUSH16 RP0
    PUSH16 RP1
    LDI16 RP0,4
    PUSH16 RP0
    CALL c_5F5F61686E385F776D756C
    ADJSP +6
    POP16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    ADD16 RP2,RP3
    STXI16 [RP0+0],RP2
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    ADC16 RP2,RP3
    STXI16 [RP0+2],RP2
    POP16 RP3
    LDI16 RP1,12
    ADD16 RP1,RP3
    CALL __os_copy4
; C ahn8_exec.c:43  if(!*size||*size>0x7000||entry->size_low!=(uint16_t)total||entry->size_high!=(uint16_t)(total>>16))return AHN8_FS_EXEC;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_106
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    LDI16 RP1,0x7000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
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
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,16
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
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
    JR L_105
L_104:
    LDI16 RP0,1
L_105:
    OR R0,R1
    BNE L_102
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,20
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    LDI16 RP1,20
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI R5,0
    LDXI R4,[RP0+2]
    STXI [RP0+0],R4
    LDXI R4,[RP0+3]
    STXI [RP0+1],R4
    STXI [RP0+2],R5
    STXI [RP0+3],R5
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
    JR L_103
L_102:
    LDI16 RP0,1
L_103:
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDI16 RP0,0x0105
    JMP L_56
L_100:
; C ahn8_exec.c:44  r=stage(*size,0,*expected);if(r)return r;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL fn_stage_58
    ADJSP +6
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_108
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_56
L_108:
; C ahn8_exec.c:45  for(index=0;index<count;index++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_111:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    BHS L_113
; relaxed conditional jump
; C ahn8_exec.c:47  r=exact(2);if(r)return r;
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL fn_exact_57
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_115
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_56
L_115:
; C ahn8_exec.c:48  r=stage(4096,112+index,hword(0));if(r)return r;
    LDI16 RP0,0x1000
    PUSH16 RP0
    LDI16 RP0,0x0070
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL fn_hword_55
    ADJSP +2
    PUSH16 RP0
    CALL fn_stage_58
    ADJSP +6
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_56
L_117:
L_114:
L_112:
; C ahn8_exec.c:45  for(index=0;index<count;index++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_111
L_113:
L_110:
; C ahn8_exec.c:50  return 0;
    LDI16 RP0,0x0000
    JR L_56
L_58:
    LDI16 RP0,0
L_56:
    LDI16 RP1,28
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
__os_copy4:
    LDXI16 RP2,[RP0+0]
    STXI16 [RP1+0],RP2
    LDXI16 RP2,[RP0+2]
    STXI16 [RP1+2],RP2
    RET
.extern c_5F5F61686E385F776D756C
