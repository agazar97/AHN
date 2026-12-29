; AHN-8 C relocatable module
.extern c_61686E385F62696F735F76657273696F6E
.extern c_61686E385F62616E6B5F73656C656374
.extern c_61686E385F7265626F6F74
.extern c_61686E385F62616E6B5F63757272656E74
.extern c_61686E385F6C61756E63685F737461676564
.extern c_6765743332
.extern c_656E7472795F636C7573746572
.extern c_6765743136
.extern c_62797465735F636F7079
.extern c_657175616C
.extern c_726561645F636C7573746572
.extern c_76616C69646174655F66696C65
.extern c_66696E645F656E747279
.extern c_696E6465785F66696C65
.extern c_696E64657865645F72656164
.global c_6C61756E63685F66696C65
.global c_6C61756E63685F6E616D6564
.extern c_61686E385F73746167655F637263
.extern c_736563746F72
.section .bss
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

c_6C61756E63685F66696C65:
; C commander.h:84  uint16_t launch_file(const uint8_t *e);
    LDI16 RP1,41
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_2:
; C launch.c:15  uint32_t size=get32(e+28),tail;uint16_t r,len,crc,off,expected,old;uint8_t count,i,pass;
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743332
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDI16 RP1,2
    ADD16 RP1,RP3
    CALL __os_copy4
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
; C launch.c:16  if(size<17||size>61472UL||(e[11]&16))return ERR_FORMAT;
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0011
    MOV16 RP2,RP0
    LDI16 RP0,29
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_21
    BNE L_22
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_21
    BNE L_22
    JR L_23
L_21:
    LDI16 RP0,1
    JR L_24
L_22:
    LDI16 RP0,0
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    POP16 RP3
    OR R0,R1
    BNE L_19
; relaxed conditional jump
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,33
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,37
    ADD16 RP0,RP3
    LDI16 RP1,0xF020
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
    STXI16 [RP0+2],RP1
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_25
    BNE L_26
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_25
    BNE L_26
    JR L_27
L_25:
    LDI16 RP0,0
    JR L_28
L_26:
    LDI16 RP0,1
    JR L_28
L_27:
    LDI16 RP0,0
L_28:
    POP16 RP3
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_20
L_19:
    LDI16 RP0,1
L_20:
    OR R0,R1
    BNE L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000B
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,1
L_18:
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDI16 RP0,0x7201
    JMP L_1
L_15:
; C launch.c:17  r=validate_file(e,&tail);if(r)return r;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_76616C69646174655F66696C65
    ADJSP +4
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_1
L_29:
; C launch.c:18  r=index_file(entry_cluster(e),(uint16_t)((size+511)>>9));if(r)return r;
    LDI16 RP0,25
    ADD16 RP0,RP3
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_656E7472795F636C7573746572
    ADJSP +4
    LDI16 RP0,25
    ADD16 RP0,RP3
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,29
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDI16 RP2,511
    LDXI16 RP1,[RP0+0]
    ADD16 RP1,RP2
    STXI16 [RP0+0],RP1
    LDI16 RP2,0
    LDXI16 RP1,[RP0+2]
    ADC16 RP1,RP2
    STXI16 [RP0+2],RP1
    LDI R5,0
    LDXI R4,[RP0+1]
    STXI [RP0+0],R4
    LDXI R4,[RP0+2]
    STXI [RP0+1],R4
    LDXI R4,[RP0+3]
    STXI [RP0+2],R4
    STXI [RP0+3],R5
    LDXI R4,[RP0+3]
    SHR R4
    STXI [RP0+3],R4
    LDXI R4,[RP0+2]
    RCR R4
    STXI [RP0+2],R4
    LDXI R4,[RP0+1]
    RCR R4
    STXI [RP0+1],R4
    LDXI R4,[RP0+0]
    RCR R4
    STXI [RP0+0],R4
    LDX16 RP0,[RP0]
    PUSH16 RP0
    CALL c_696E6465785F66696C65
    ADJSP +6
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_1
L_31:
; C launch.c:19  r=indexed_read(0,sector,16);if(r)return r;
    LDI16 RP0,0x0000
    MOV16 RP2,RP0
    LDI16 RP0,25
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,0x0010
    PUSH16 RP0
    CALL c_696E64657865645F72656164
    ADJSP +8
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    JMP L_1
L_33:
; C launch.c:20  if(!equal(sector,(const uint8_t *)"A8X",3)||sector[5]!=1||get16(sector+10)!=0x1000||get16(sector+14))return ERR_FORMAT;
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    CALL c_657175616C
    ADJSP +6
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_41
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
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
    JR L_42
L_41:
    LDI16 RP0,1
L_42:
    OR R0,R1
    BNE L_39
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x000A
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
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
    JR L_40
L_39:
    LDI16 RP0,1
L_40:
    OR R0,R1
    BNE L_37
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x000E
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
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
    LDI16 RP0,0x7201
    JMP L_1
L_35:
; C launch.c:21  count=sector[7];len=get16(sector+8);crc=get16(sector+12);
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+22],R0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    STXI16 [RP3+12],RP0
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x000C
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    STXI16 [RP3+14],RP0
; C launch.c:22  if(sector[3]==49&&sector[4]==1&&sector[6]<=1&&!count){}
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0031
    CMP16 RP0,RP1
    BNE L_49
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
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
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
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
    JR L_48
L_47:
    LDI16 RP0,0
L_48:
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDXI R0,[RP3+22]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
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
L_51:
    JMP L_44
L_43:
; C launch.c:23  else if(sector[3]==50&&sector[4]==2&&sector[6]==3&&count>=1&&count<=8&&ahn8_bios_version()>=0x103){}
    LDI16 RP0,c_736563746F72
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0032
    CMP16 RP0,RP1
    BNE L_62
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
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
    JR L_63
L_62:
    LDI16 RP0,0
L_63:
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    LDI16 RP0,c_736563746F72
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
    JR L_61
L_60:
    LDI16 RP0,0
L_61:
    OR R0,R1
    BEQ L_58
; relaxed conditional jump
    LDXI R0,[RP3+22]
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
    JR L_59
L_58:
    LDI16 RP0,0
L_59:
    OR R0,R1
    BEQ L_56
; relaxed conditional jump
    LDXI R0,[RP3+22]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_57
L_56:
    LDI16 RP0,0
L_57:
    OR R0,R1
    BEQ L_54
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
    JR L_55
L_54:
    LDI16 RP0,0
L_55:
    OR R0,R1
    BEQ L_52
; relaxed conditional jump
L_64:
    JR L_53
L_52:
; C launch.c:24  else return ERR_FORMAT;
    LDI16 RP0,0x7201
    JMP L_1
L_53:
L_44:
; C launch.c:25  if(!len||len>28672||size!=(uint32_t)len+16UL+(uint32_t)count*4098UL)return ERR_FORMAT;
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_69
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x7000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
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
    BEQ +3
    JMP L_67
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,25
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    MOV16 RP2,RP0
    LDI16 RP0,29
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
    LDXI R0,[RP3+22]
    LDI R1,0
    MOV16 RP2,RP0
    LDI16 RP0,33
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    PUSH16 RP0
    LDI16 RP0,37
    ADD16 RP0,RP3
    LDI16 RP1,0x1002
    STXI16 [RP0+0],RP1
    LDI16 RP1,0x0000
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
    MOV16 RP1,RP0
    POP16 RP0
    PUSH16 RP3
    LDXI16 RP2,[RP0+2]
    LDXI16 RP3,[RP1+2]
    CMP16 RP2,RP3
    BLO L_71
    BNE L_72
    LDXI16 RP2,[RP0+0]
    LDXI16 RP3,[RP1+0]
    CMP16 RP2,RP3
    BLO L_71
    BNE L_72
    JR L_73
L_71:
    LDI16 RP0,1
    JR L_74
L_72:
    LDI16 RP0,1
    JR L_74
L_73:
    LDI16 RP0,0
L_74:
    POP16 RP3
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
    LDI16 RP0,0x7201
    JMP L_1
L_65:
; C launch.c:26  old=ahn8_bank_current();
    CALL c_61686E385F62616E6B5F63757272656E74
    STXI16 [RP3+20],RP0
; C launch.c:27  for(pass=0;pass<2;++pass){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+24],R0
L_76:
    LDXI R0,[RP3+24]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BLT +3
    JMP L_78
; C launch.c:28  r=record(16,len,0,crc,!pass);off=len+16;
    LDI16 RP0,0x0010
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    PUSH16 RP0
    LDXI R0,[RP3+24]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL fn_record_105
    ADJSP +10
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0010
    ADD16 RP0,RP1
    STXI16 [RP3+16],RP0
; C launch.c:29  for(i=0;!r&&i<count;++i){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+23],R0
L_81:
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LDXI R0,[RP3+23]
    LDI R1,0
    LDXI R2,[RP3+22]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_85
L_84:
    LDI16 RP0,0
L_85:
    OR R0,R1
    BNE +3
    JMP L_83
; C launch.c:30  r=indexed_read(off,sector,2);if(r)break;expected=get16(sector);
    LDXI16 RP0,[RP3+16]
    MOV16 RP2,RP0
    LDI16 RP0,25
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,0x0002
    PUSH16 RP0
    CALL c_696E64657865645F72656164
    ADJSP +8
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_87
; relaxed conditional jump
    JR L_83
L_87:
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    CALL c_6765743136
    ADJSP +2
    STXI16 [RP3+18],RP0
; C launch.c:31  r=record(off+2,4096,112+i,expected,!pass);off+=4098;
    LDXI16 RP0,[RP3+16]
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x1000
    PUSH16 RP0
    LDI16 RP0,0x0070
    LDXI R2,[RP3+23]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+18]
    PUSH16 RP0
    LDXI R0,[RP3+24]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL fn_record_105
    ADJSP +10
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x1002
    ADD16 RP0,RP1
    STXI16 [RP3+16],RP0
L_86:
L_82:
; C launch.c:29  for(i=0;!r&&i<count;++i){
    LDXI R0,[RP3+23]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+23],R0
    JMP L_81
L_83:
L_80:
; C launch.c:33  if(r){ahn8_bank_select(old);if(pass)ahn8_reboot();return r;}
    LDXI16 RP0,[RP3+10]
    OR R0,R1
    BEQ L_89
; relaxed conditional jump
    LDXI16 RP0,[RP3+20]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    LDXI R0,[RP3+24]
    LDI R1,0
    OR R0,R1
    BEQ L_92
; relaxed conditional jump
    CALL c_61686E385F7265626F6F74
L_92:
    LDXI16 RP0,[RP3+10]
    JR L_1
L_91:
L_89:
L_79:
L_77:
; C launch.c:27  for(pass=0;pass<2;++pass){
    LDXI R0,[RP3+24]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    STXI [RP3+24],R0
    JMP L_76
L_78:
L_75:
; C launch.c:35  ahn8_bank_select(old);
    LDXI16 RP0,[RP3+20]
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
; C launch.c:36  r=ahn8_launch_staged(len,crc);
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    PUSH16 RP0
    CALL c_61686E385F6C61756E63685F737461676564
    ADJSP +4
    STXI16 [RP3+10],RP0
; C launch.c:37  ahn8_reboot();return r;
    CALL c_61686E385F7265626F6F74
    LDXI16 RP0,[RP3+10]
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,41
    ADD16 RP3,RP1
    RET

c_6C61756E63685F6E616D6564:
; C commander.h:85  uint16_t launch_named(const uint8_t *name);
    LDI16 RP1,47
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_95:
L_97:
L_98:
L_99:
L_100:
L_101:
; C launch.c:41  r=find_entry(2,name,&cl,&pos,&lfn);if(r)return r;
    LDI16 RP0,0x0002
    MOV16 RP2,RP0
    LDI16 RP0,43
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    TEST R5,R5
    BPL +4
    LDI16 RP1,65535
    STXI16 [RP0+2],RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,2
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,6
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,10
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_66696E645F656E747279
    ADJSP +12
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_102
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_94
L_102:
; C launch.c:42  r=read_cluster(cl);if(r)return r;
    LDI16 RP0,2
    ADD16 RP0,RP3
    LDI16 RP1,43
    ADD16 RP1,RP3
    CALL __os_copy4
    MOV16 RP0,RP1
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    CALL c_726561645F636C7573746572
    ADJSP +4
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+8]
    OR R0,R1
    BEQ L_104
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    JR L_94
L_104:
; C launch.c:43  bytes_copy(sector+pos,e,32);return launch_file(e);
    LDI16 RP0,c_736563746F72
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,11
    ADD16 RP0,RP3
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    CALL c_62797465735F636F7079
    ADJSP +6
    LDI16 RP0,11
    ADD16 RP0,RP3
    PUSH16 RP0
    CALL c_6C61756E63685F66696C65
    ADJSP +2
    JR L_94
L_96:
    LDI16 RP0,0
L_94:
    LDI16 RP1,47
    ADD16 RP3,RP1
    RET

fn_record_105:
; C launch.c:3  static uint16_t record(uint16_t off,uint16_t size,uint8_t bank,uint16_t expected,uint8_t check){
    LDI16 RP1,24
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+10]
    STXI16 [RP3+0],RP0
    LDS16 RP0,[SP+8]
    STXI16 [RP3+2],RP0
    LDS16 RP0,[SP+6]
    STXI [RP3+4],R0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+5],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+7],R0
L_107:
; C launch.c:4  uint16_t done=0,n,r,crc=65535;
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
L_109:
L_110:
L_111:
    LDI16 RP0,0xFFFF
    STXI16 [RP3+14],RP0
L_112:
L_114:
; C launch.c:5  while(done<size){
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BLO +3
    JMP L_116
; C launch.c:6  n=size-done;if(n>512)n=512;
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+8]
    SUB16 RP0,RP1
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0200
    CMP16 RP0,RP1
    BLS L_118
; relaxed conditional jump
    LDI16 RP0,0x0200
    STXI16 [RP3+10],RP0
L_118:
; C launch.c:7  r=indexed_read((uint32_t)off+done,sector,n);if(r)return r;
    LDXI16 RP0,[RP3+0]
    MOV16 RP2,RP0
    LDI16 RP0,16
    ADD16 RP0,RP3
    STX16 [RP0],RP2
    LDI16 RP1,0
    STXI16 [RP0+2],RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV16 RP2,RP0
    LDI16 RP0,20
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
    LDXI16 RP1,[RP0+0]
    PUSH16 RP1
    LDXI16 RP1,[RP0+2]
    PUSH16 RP1
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL c_696E64657865645F72656164
    ADJSP +8
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_120
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JMP L_106
L_120:
; C launch.c:8  r=ahn8_bank_select(check?60:bank+(done>>12));if(r)return r;
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    BEQ L_122
; relaxed conditional jump
    LDI16 RP0,0x003C
    JR L_123
L_122:
    LDXI R0,[RP3+4]
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    MOV R0,R1
    LDI R1,0
    LDI R2,4
L_124:
    SHR R1
    RCR R0
    DEC R2
    BNE L_124
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
L_123:
    PUSH16 RP0
    CALL c_61686E385F62616E6B5F73656C656374
    ADJSP +2
    STXI16 [RP3+12],RP0
    LDXI16 RP0,[RP3+12]
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    JR L_106
L_125:
; C launch.c:9  crc=ahn8_stage_crc(sector,(volatile uint8_t *)(0xE000+(done&4095)),n,crc);done+=n;
    LDI16 RP0,c_736563746F72
    PUSH16 RP0
    LDI16 RP0,0xE000
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    ANDI R1,15
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    PUSH16 RP0
    CALL c_61686E385F73746167655F637263
    ADJSP +8
    STXI16 [RP3+14],RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+10]
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
L_117:
L_115:
; C launch.c:5  while(done<size){
    JMP L_114
L_116:
L_113:
; C launch.c:11  return crc==expected?0:ERR_VERIFY;
    LDXI16 RP0,[RP3+14]
    LDXI16 RP1,[RP3+5]
    CMP16 RP0,RP1
    BNE L_127
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_128
L_127:
    LDI16 RP0,0x7208
L_128:
    JR L_106
L_108:
    LDI16 RP0,0
L_106:
    LDI16 RP1,24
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
str_0:
    .byte 65,56,88,0
