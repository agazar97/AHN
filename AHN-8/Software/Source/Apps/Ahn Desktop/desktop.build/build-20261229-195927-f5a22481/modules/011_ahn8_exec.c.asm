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
    RET

c_61686E385F65786563:
; C ahn8_fs.h:53  uint16_t ahn8_exec(const Ahn8FsEntry *entry);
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
; C ahn8_exec.c:61  if(ahn8_bios_version()<0x101)return AHN8_FS_BIOS;
    CALL c_61686E385F62696F735F76657273696F6E
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BHS L_8
; relaxed conditional jump
    LDI16 RP0,0x010C
    JMP L_1
L_8:
; C ahn8_exec.c:62  if(entry->size_high>2||(!entry->size_high&&entry->size_low<17))return AHN8_FS_EXEC;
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
; C ahn8_exec.c:63  r=ahn8_fs_open(entry);if(r)return r;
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
; C ahn8_exec.c:64  previous=ahn8_bank_current();r=load(entry,&size,&expected);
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
; C ahn8_exec.c:65  ahn8_bank_select(previous);ahn8_fs_close();
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    CALL c_61686E385F66735F636C6F7365
; C ahn8_exec.c:66  if(r)return r;
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_1
L_18:
; C ahn8_exec.c:67  return ahn8_launch_staged(size,expected);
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
    LDI16 RP1,18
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
; C ahn8_exec.c:29  uint16_t r,count=0,index,low,high,extra;
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_60:
L_61:
L_62:
L_63:
L_64:
; C ahn8_exec.c:30  r=exact(16);if(r)return r;
    LDI16 RP0,0x0010
    PUSH16 RP0
    CALL fn_exact_57
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_56
L_65:
; C ahn8_exec.c:31  if(chunk[0]!=65||chunk[1]!=56||chunk[2]!=88||chunk[5]!=1||hword(10)!=0x1000||hword(14))
    LDI16 RP0,g_chunk_0
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    BNE L_77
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
    JR L_78
L_77:
    LDI16 RP0,1
L_78:
    OR R0,R1
    BNE L_75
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
    JR L_76
L_75:
    LDI16 RP0,1
L_76:
    OR R0,R1
    BNE L_73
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
    JR L_74
L_73:
    LDI16 RP0,1
L_74:
    OR R0,R1
    BNE L_71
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
    JR L_72
L_71:
    LDI16 RP0,1
L_72:
    OR R0,R1
    BNE L_69
; relaxed conditional jump
    LDI16 RP0,0x000E
    PUSH16 RP0
    CALL fn_hword_55
    ADJSP +2
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_70
L_69:
    LDI16 RP0,1
L_70:
    OR R0,R1
    BEQ L_67
; relaxed conditional jump
; C ahn8_exec.c:32  return AHN8_FS_EXEC;
    LDI16 RP0,0x0105
    JMP L_56
L_67:
; C ahn8_exec.c:33  if(chunk[3]==49&&chunk[4]==1&&chunk[6]<=1&&!chunk[7])count=0;
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BNE L_85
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
    JR L_86
L_85:
    LDI16 RP0,0
L_86:
    OR R0,R1
    BEQ L_83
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
    JR L_84
L_83:
    LDI16 RP0,0
L_84:
    OR R0,R1
    BEQ L_81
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
    JR L_82
L_81:
    LDI16 RP0,0
L_82:
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
    JMP L_80
L_79:
; C ahn8_exec.c:34  else if(chunk[3]==50&&chunk[4]==2&&chunk[6]==3&&chunk[7]>=1&&chunk[7]<=32)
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
; C ahn8_exec.c:36  count=chunk[7];
    LDI16 RP0,g_chunk_0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    STXI16 [RP3+8],RP0
; C ahn8_exec.c:37  if(ahn8_bios_version()<0x103)return AHN8_FS_BIOS;
    CALL c_61686E385F62696F735F76657273696F6E
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BHS L_98
; relaxed conditional jump
    LDI16 RP0,0x010C
    JMP L_56
L_98:
; C ahn8_exec.c:38  if(ahn8_bank_count()<112+count)return AHN8_FS_BANKS;
    CALL c_61686E385F62616E6B5F636F756E74
    PUSH16 RP0
    LDI16 RP0,0x0070
    LDXI16 RP1,[RP3+8]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_100
; relaxed conditional jump
    LDI16 RP0,0x010D
    JMP L_56
L_100:
L_97:
    JR L_88
L_87:
; C ahn8_exec.c:40  else return AHN8_FS_EXEC;
    LDI16 RP0,0x0105
    JMP L_56
L_88:
L_80:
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
; C ahn8_exec.c:42  if(!*size||*size>0x7000)return AHN8_FS_EXEC;
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_104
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
    JR L_105
L_104:
    LDI16 RP0,1
L_105:
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    LDI16 RP0,0x0105
    JMP L_56
L_102:
; C ahn8_exec.c:45  low=(uint16_t)(count<<12);high=count>>4;
    LDXI16 RP0,[RP3+8]
    MOV R1,R0
    LDI R0,0
    LDI R2,4
L_106:
    SHL R0
    RCL R1
    DEC R2
    BNE L_106
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+8]
    LDI R2,4
L_107:
    SHR R1
    RCR R0
    DEC R2
    BNE L_107
    STXI16 [RP3+14],RP0
; C ahn8_exec.c:46  extra=*size+16+(count<<1);
    LDXI16 RP0,[RP3+2]
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+16],RP0
; C ahn8_exec.c:47  if((uint16_t)(low+extra)<low)high++;
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+12]
    CMP16 RP0,RP1
    BHS L_108
; relaxed conditional jump
    LDXI16 RP0,[RP3+14]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+14],RP0
    MOV16 RP0,RP2
L_108:
; C ahn8_exec.c:48  low=(uint16_t)(low+extra);
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    STXI16 [RP3+12],RP0
; C ahn8_exec.c:49  if(entry->size_low!=low||entry->size_high!=high)return AHN8_FS_EXEC;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,18
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+12]
    CMP16 RP0,RP1
    BNE L_112
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,20
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+14]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_113
L_112:
    LDI16 RP0,1
L_113:
    OR R0,R1
    BEQ L_110
; relaxed conditional jump
    LDI16 RP0,0x0105
    JMP L_56
L_110:
; C ahn8_exec.c:50  r=stage(*size,0,*expected);if(r)return r;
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
    BEQ L_114
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JMP L_56
L_114:
; C ahn8_exec.c:51  for(index=0;index<count;index++)
    LDI16 RP0,0x0000
    STXI16 [RP3+10],RP0
L_117:
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    BHS L_119
; relaxed conditional jump
; C ahn8_exec.c:53  r=exact(2);if(r)return r;
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL fn_exact_57
    ADJSP +2
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    OR R0,R1
    BEQ L_121
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_56
L_121:
; C ahn8_exec.c:54  r=stage(4096,112+index,hword(0));if(r)return r;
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
    BEQ L_123
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    JR L_56
L_123:
L_120:
L_118:
; C ahn8_exec.c:51  for(index=0;index<count;index++)
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    JR L_117
L_119:
L_116:
; C ahn8_exec.c:56  return 0;
    LDI16 RP0,0x0000
    JR L_56
L_58:
    LDI16 RP0,0
L_56:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
