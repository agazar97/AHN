; AHN-8 C relocatable module
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F62616E6B5F63757272656E74
.extern c_61686E385F66735F6D6F756E74
.extern c_61686E385F66735F726F6F74
.extern c_61686E385F66735F656E746572
.extern c_61686E385F66735F6E657874
.extern c_61686E385F66735F6F70656E
.extern c_61686E385F66735F72656164
.extern c_61686E385F66735F636C6F7365
.global c_61686E385F66696C655F6F70656E
.global c_61686E385F66696C655F72656164
.global c_61686E385F66696C655F7772697465
.global c_61686E385F66696C655F636C6F7365
.extern c_737472636D70
.extern c_746F7570706572
.extern c_61686E385F66735F636F7079
.extern c_61686E385F66735F7265706C6163655F62616E6B6564
.section .bss
g_entry_0:
.space 22
g_mode_22:
.space 2
g_last_24:
.space 2
g_len_26:
.space 2
g_pos_28:
.space 4
g_filename_32:
.space 13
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

c_61686E385F66696C655F6F70656E:
; C ahn8_file.h:7  uint16_t ahn8_file_open(const char *path,uint16_t mode);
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
L_2:
L_4:
; C ahn8_file.c:28  if(mode){last=AHN8_BUSY;return 0;}
    LD16 RP0,[g_mode_22]
    OR R0,R1
    BEQ L_5
; relaxed conditional jump
    LDI16 RP0,0x0083
    ST16 [g_last_24+0],RP0
    LDI16 RP0,0x0000
    JMP L_1
L_7:
L_5:
; C ahn8_file.c:29  last=AHN8_INVALID;if(kind>1||!*path)return 0;
    LDI16 RP0,0x0082
    ST16 [g_last_24+0],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BHI L_10
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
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
    JR L_11
L_10:
    LDI16 RP0,1
L_11:
    OR R0,R1
    BEQ L_8
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_1
L_8:
; C ahn8_file.c:30  last=ahn8_fs_mount();if(last)return 0;
    CALL c_61686E385F66735F6D6F756E74
    ST16 [g_last_24+0],RP0
    LD16 RP0,[g_last_24]
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_1
L_12:
; C ahn8_file.c:31  pos=0;len=0;
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,8
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDI16 RP1,g_pos_28+0
    CALL __os_copy4
    LDI16 RP0,0x0000
    ST16 [g_len_26+0],RP0
; C ahn8_file.c:32  if(kind==0)
    LDXI16 RP0,[RP3+2]
    OR R0,R1
    BNE L_14
; relaxed conditional jump
; C ahn8_file.c:34  last=find(path);if(last)return 0;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL fn_find_99
    ADJSP +2
    ST16 [g_last_24+0],RP0
    LD16 RP0,[g_last_24]
    OR R0,R1
    BEQ L_17
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_1
L_17:
; C ahn8_file.c:35  last=ahn8_fs_open(&entry);if(last)return 0;mode=1;
    LDI16 RP0,g_entry_0
    PUSH16 RP0
    CALL c_61686E385F66735F6F70656E
    ADJSP +2
    ST16 [g_last_24+0],RP0
    LD16 RP0,[g_last_24]
    OR R0,R1
    BEQ L_19
; relaxed conditional jump
    LDI16 RP0,0x0000
    JMP L_1
L_19:
    LDI16 RP0,0x0001
    ST16 [g_mode_22+0],RP0
L_16:
    JMP L_15
L_14:
; C ahn8_file.c:39  n=0;while(*path){if(n==12||*path=='/'){last=AHN8_INVALID;return 0;}filename[n++]=(char)toupper(*path++);}filename[n]=0;
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_23:
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_25
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BEQ L_29
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002F
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_30
L_29:
    LDI16 RP0,1
L_30:
    OR R0,R1
    BEQ L_27
; relaxed conditional jump
    LDI16 RP0,0x0082
    ST16 [g_last_24+0],RP0
    LDI16 RP0,0x0000
    JR L_1
L_31:
L_27:
    LDI16 RP0,g_filename_32
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+4],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    CALL c_746F7570706572
    ADJSP +2
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_26:
L_24:
    JMP L_23
L_25:
L_22:
    LDI16 RP0,g_filename_32
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ahn8_file.c:40  mode=2;
    LDI16 RP0,0x0002
    ST16 [g_mode_22+0],RP0
L_21:
L_15:
; C ahn8_file.c:42  return 1;
    LDI16 RP0,0x0001
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_61686E385F66696C655F72656164:
; C ahn8_file.h:8  uint16_t ahn8_file_read(uint16_t handle,uint8_t *buffer,uint16_t count,uint16_t *actual);
    LDI16 RP1,16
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
L_33:
; C ahn8_file.c:46  *actual=0;if(h!=1||mode!=1)return last=AHN8_FS_STATE;
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,0x0000
    POP16 RP1
    STX16 [RP1],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_37
; relaxed conditional jump
    LD16 RP0,[g_mode_22]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_38
L_37:
    LDI16 RP0,1
L_38:
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDI16 RP0,0x0103
    ST16 [g_last_24+0],RP0
    JR L_32
L_35:
; C ahn8_file.c:47  last=ahn8_fs_read(buffer,count,actual);pos=pos+*actual;return last;
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    CALL c_61686E385F66735F72656164
    ADJSP +6
    ST16 [g_last_24+0],RP0
    LDI16 RP0,g_pos_28
    LDI16 RP1,8
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    LDX16 RP0,[RP0]
    MOV16 RP2,RP0
    LDI16 RP0,12
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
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
    LDI16 RP1,g_pos_28+0
    CALL __os_copy4
    LD16 RP0,[g_last_24]
    JR L_32
L_34:
    LDI16 RP0,0
L_32:
    LDI16 RP1,16
    ADD16 RP3,RP1
    RET

c_61686E385F66696C655F7772697465:
; C ahn8_file.h:9  uint16_t ahn8_file_write(uint16_t handle,const uint8_t *buffer,uint16_t count);
    LDI16 RP1,162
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
L_40:
L_42:
L_43:
L_44:
L_45:
L_46:
L_47:
L_48:
L_49:
L_50:
; C ahn8_file.c:53  if(h!=1||mode!=2)return last=AHN8_FS_STATE;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_53
; relaxed conditional jump
    LD16 RP0,[g_mode_22]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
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
    BEQ L_51
; relaxed conditional jump
    LDI16 RP0,0x0103
    ST16 [g_last_24+0],RP0
    JMP L_39
L_51:
; C ahn8_file.c:54  if(pos>WRITE_LIMIT||count>WRITE_LIMIT-(uint16_t)pos)return last=AHN8_FS_LIMIT;
    LDI16 RP0,g_pos_28
    LDI16 RP1,150
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x4000
    MOV16 RP2,RP0
    LDI16 RP0,154
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_59
    BNE L_60
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_59
    BNE L_60
    JR L_61
L_59:
    LDI16 RP0,0
    JR L_62
L_60:
    LDI16 RP0,1
    JR L_62
L_61:
    LDI16 RP0,0
L_62:
    POP16 RP3
    OR R0,R1
    BNE L_57
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDI16 RP0,0x4000
    PUSH16 RP0
    LDI16 RP0,g_pos_28
    LDI16 RP1,158
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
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
    JR L_58
L_57:
    LDI16 RP0,1
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDI16 RP0,0x0104
    ST16 [g_last_24+0],RP0
    JMP L_39
L_55:
; C ahn8_file.c:55  end=(uint16_t)pos+count;at=(uint16_t)pos;previous=ahn8_bank_current();
    LDI16 RP0,g_pos_28
    LDI16 RP1,150
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDI16 RP0,g_pos_28
    LDI16 RP1,150
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+10],RP0
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+8],RP0
L_64:
; C ahn8_file.c:56  while(count)
    LDXI16 RP0,[RP3+4]
    OR R0,R1
    BNE +3
    JMP L_66
; C ahn8_file.c:58  bank=8+(at>>12);within=at&4095;
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    MOV R0,R1
    LDI R1,0
    LDI R2,4
L_68:
    SHR R1
    RCR R0
    DEC R2
    BNE L_68
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+14],RP0
    LDXI16 RP0,[RP3+10]
    ANDI R1,15
    STXI16 [RP3+16],RP0
; C ahn8_file.c:59  part=4096-within;if(part>128)part=128;if(part>count)part=count;
    LDI16 RP0,0x1000
    LDXI16 RP1,[RP3+16]
    SUB16 RP0,RP1
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0080
    CMP16 RP0,RP1
    BLS L_69
; relaxed conditional jump
    LDI16 RP0,0x0080
    STXI16 [RP3+12],RP0
L_69:
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+4]
    CMP16 RP0,RP1
    BLS L_71
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+12],RP0
L_71:
; C ahn8_file.c:60  ahn8_fs_copy(buffer,scratch,part);
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
; C ahn8_file.c:61  r=ahn8_bank_select(bank);if(r)return last=r;
    LDXI16 RP0,[RP3+14]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+18],RP0
    LDXI16 RP0,[RP3+18]
    OR R0,R1
    BEQ L_73
; relaxed conditional jump
    LDXI16 RP0,[RP3+18]
    ST16 [g_last_24+0],RP0
    JMP L_39
L_73:
; C ahn8_file.c:62  dest=(volatile uint8_t*)(0xE000+within);ahn8_fs_copy(scratch,(uint8_t*)dest,part);
    LDI16 RP0,0xE000
    LDXI16 RP1,[RP3+16]
    ADD16 RP0,RP1
    LDI16 RP1,148
    ADD16 RP1,RP3
    STX16 [RP1],RP0
    LDI16 RP0,20
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,148
    ADD16 RP0,RP3
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    CALL c_61686E385F66735F636F7079
    ADJSP +6
; C ahn8_file.c:63  r=ahn8_bank_select(previous);if(r)return last=r;
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+18],RP0
    LDXI16 RP0,[RP3+18]
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    LDXI16 RP0,[RP3+18]
    ST16 [g_last_24+0],RP0
    JR L_39
L_75:
; C ahn8_file.c:64  buffer+=part;at+=part;count-=part;
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+12]
    ADD16 RP0,RP1
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+12]
    SUB16 RP0,RP1
    STXI16 [RP3+4],RP0
L_67:
L_65:
; C ahn8_file.c:56  while(count)
    JMP L_64
L_66:
L_63:
; C ahn8_file.c:66  pos=end;if(end>len)len=end;return last=0;
    LDXI16 RP0,[RP3+6]
    MOV16 RP2,RP0
    LDI16 RP0,150
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDI16 RP1,g_pos_28+0
    CALL __os_copy4
    LDXI16 RP0,[RP3+6]
    LD16 RP1,[g_len_26]
    CMP16 RP0,RP1
    BLS L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ST16 [g_len_26+0],RP0
L_77:
    LDI16 RP0,0x0000
    ST16 [g_last_24+0],RP0
    JR L_39
L_41:
    LDI16 RP0,0
L_39:
    LDI16 RP1,162
    ADD16 RP3,RP1
    RET

c_61686E385F66696C655F636C6F7365:
; C ahn8_file.h:12  uint16_t ahn8_file_close(uint16_t handle);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_80:
; C ahn8_file.c:83  if(h!=1||!mode)return last=AHN8_FS_STATE;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_84
; relaxed conditional jump
    LD16 RP0,[g_mode_22]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_85
L_84:
    LDI16 RP0,1
L_85:
    OR R0,R1
    BEQ L_82
; relaxed conditional jump
    LDI16 RP0,0x0103
    ST16 [g_last_24+0],RP0
    JR L_79
L_82:
; C ahn8_file.c:84  if(mode==2){last=ahn8_fs_replace_banked(filename,len);}
    LD16 RP0,[g_mode_22]
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_86
; relaxed conditional jump
    LDI16 RP0,g_filename_32
    PUSH16 RP0
    LD16 RP0,[g_len_26]
    PUSH16 RP0
    CALL c_61686E385F66735F7265706C6163655F62616E6B6564
    ADJSP +4
    ST16 [g_last_24+0],RP0
L_88:
    JR L_87
L_86:
; C ahn8_file.c:85  else{ahn8_fs_close();last=0;}
    CALL c_61686E385F66735F636C6F7365
    LDI16 RP0,0x0000
    ST16 [g_last_24+0],RP0
L_89:
L_87:
; C ahn8_file.c:86  mode=0;return last;
    LDI16 RP0,0x0000
    ST16 [g_mode_22+0],RP0
    LD16 RP0,[g_last_24]
    JR L_79
L_81:
    LDI16 RP0,0
L_79:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

fn_find_99:
; C ahn8_file.c:11  static uint16_t find(const char *path)
    LDI16 RP1,19
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_91:
L_93:
L_94:
L_95:
; C ahn8_file.c:14  if(*path=='/')path++;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002F
    CMP16 RP0,RP1
    BNE L_96
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
L_96:
; C ahn8_file.c:15  r=ahn8_fs_root();if(r)return r;
    CALL c_61686E385F66735F726F6F74
    STXI16 [RP3+17],RP0
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_98
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    JMP L_90
L_98:
L_101:
; C ahn8_file.c:18  n=0;while(*path&&*path!='/'){if(n>=12)return AHN8_INVALID;part[n++]=(char)toupper(*path++);}
    LDI16 RP0,0x0000
    STXI16 [RP3+15],RP0
L_106:
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x002F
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
    BEQ L_108
; relaxed conditional jump
    LDXI16 RP0,[RP3+15]
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BLO L_112
; relaxed conditional jump
    LDI16 RP0,0x0082
    JMP L_90
L_112:
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+15]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+15],RP0
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    LDX R0,[RP0]
    LDI R1,0
    PUSH16 RP0
    CALL c_746F7570706572
    ADJSP +2
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_111:
L_107:
    JMP L_106
L_108:
L_105:
; C ahn8_file.c:19  if(!n)return AHN8_INVALID;part[n]=0;
    LDXI16 RP0,[RP3+15]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_114
; relaxed conditional jump
    LDI16 RP0,0x0082
    JMP L_90
L_114:
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDXI16 RP1,[RP3+15]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_117:
; C ahn8_file.c:20  do{r=ahn8_fs_next(&entry);if(r)return r==AHN8_FS_END?AHN8_FS_NOT_FOUND:r;}while(strcmp(part,entry.name));
    LDI16 RP0,g_entry_0
    PUSH16 RP0
    CALL c_61686E385F66735F6E657874
    ADJSP +2
    STXI16 [RP3+17],RP0
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_121
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x0100
    CMP16 RP0,RP1
    BNE L_123
; relaxed conditional jump
    LDI16 RP0,0x0107
    JR L_124
L_123:
    LDXI16 RP0,[RP3+17]
L_124:
    JR L_90
L_121:
L_120:
L_118:
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,g_entry_0
    PUSH16 RP0
    CALL c_737472636D70
    ADJSP +4
    OR R0,R1
    BNE L_117
; relaxed conditional jump
L_119:
L_116:
; C ahn8_file.c:21  if(!*path)return 0;
    LDXI16 RP0,[RP3+0]
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_90
L_125:
; C ahn8_file.c:22  path++;r=ahn8_fs_enter(&entry);if(r)return r;
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+0],RP0
    MOV16 RP0,RP2
    LDI16 RP0,g_entry_0
    PUSH16 RP0
    CALL c_61686E385F66735F656E746572
    ADJSP +2
    STXI16 [RP3+17],RP0
    LDXI16 RP0,[RP3+17]
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    JR L_90
L_127:
L_104:
L_102:
; C ahn8_file.c:16  for(;;)
    JMP L_101
L_103:
L_100:
L_92:
    LDI16 RP0,0
L_90:
    LDI16 RP1,19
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
