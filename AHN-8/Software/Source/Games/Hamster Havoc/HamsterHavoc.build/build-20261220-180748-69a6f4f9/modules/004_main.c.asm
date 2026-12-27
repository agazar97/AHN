; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F706164
.extern c_61686E385F6D696C6C6973
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_6172745F696E6974
.extern c_617564696F5F696E6974
.extern c_617564696F5F73687574646F776E
.extern c_736F756E64
.extern c_6465627269735F7469636B
.extern c_726561645F73636F726573
.extern c_6D656E755F64726177
.extern c_687564
.global c_686974
.extern c_70726576696577
.extern c_616E696D617465
.extern c_6C6F6164
.global c_6F63637570696564
.extern c_70687973696373
.extern c_6C61756E6368
.global c_6D61696E
.global c_726174696E6773
.global c_70656E64696E67
.global c_6D656E75
.global c_73656C6563746564
.global c_62657374
.global c_73617665627566
.global c_68616D73746572
.global c_75736564
.global c_7374617273
.global c_73636F7265
.global c_6278
.global c_6279
.global c_6B696E64
.global c_616C697665
.global c_636F756E74
.global c_6C6576656C
.global c_73686F7473
.global c_7374617465
.global c_616E676C65
.global c_706F776572
.global c_6469727479
.global c_666C69676874
.global c_736574746C65
.global c_71756974
.global c_7078
.global c_7079
.global c_7678
.global c_7679
.global c_6C617374706164
.global c_6472696674
.global c_616E696D
.global c_707265766965775F6469727479
.global c_66616C6C5F616765
.global c_736C6F706573
.section .bss
c_726174696E6773:
.space 30
c_70656E64696E67:
.space 48
c_6D656E75:
.space 1
c_73656C6563746564:
.space 1
c_62657374:
.space 60
c_73617665627566:
.space 90
c_68616D73746572:
.space 1
c_75736564:
.space 1
c_7374617273:
.space 1
c_73636F7265:
.space 2
c_6278:
.space 48
c_6279:
.space 48
c_6B696E64:
.space 48
c_616C697665:
.space 48
c_636F756E74:
.space 1
c_6C6576656C:
.space 1
c_73686F7473:
.space 1
c_7374617465:
.space 1
c_616E676C65:
.space 1
c_706F776572:
.space 1
c_6469727479:
.space 1
c_666C69676874:
.space 1
c_736574746C65:
.space 1
c_71756974:
.space 1
c_7078:
.space 2
c_7079:
.space 2
c_7678:
.space 2
c_7679:
.space 2
c_6C617374706164:
.space 2
c_6472696674:
.space 2
c_616E696D:
.space 1
c_707265766965775F6469727479:
.space 1
c_66616C6C5F616765:
.space 48
c_736C6F706573:
.space 18
.section .text
__module_init:
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
; C main.c:3  uint8_t menu=1,selected;
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D656E75+0],R0
; C main.c:13  const int16_t slopes[9]={2,3,4,5,6,7,8,9,10};
    LDI16 RP0,c_736C6F706573
    LDI16 RP1,init_0
    LDI16 RP2,18
    PUSH16 RP3
L_1:
    LDX R6,[RP1]
    STX [RP0],R6
    INC16 RP0
    INC16 RP1
    DEC16 RP2
    BNE L_1
    POP16 RP3
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_686974:
; C state.h:21  uint8_t hit(int16_t x,int16_t y,uint8_t i);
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
    STXI [RP3+4],R0
L_3:
; C main.c:17  uint8_t hit(int16_t x,int16_t y,uint8_t i){return alive[i]&&x+7>=bx[i]*8&&x<bx[i]*8+8&&y+7>=by[i]*8&&y<by[i]*8+8;}
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6278
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_12
L_11:
    LDI16 RP0,0
L_12:
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_6278
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_10
L_9:
    LDI16 RP0,0
L_10:
    OR R0,R1
    BEQ L_7
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_8
L_7:
    LDI16 RP0,0
L_8:
    OR R0,R1
    BEQ L_5
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+4]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDI16 RP1,0x0008
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_6
L_5:
    LDI16 RP0,0
L_6:
    LDI R1,0
    JR L_2
L_4:
    LDI16 RP0,0
L_2:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6F63637570696564:
; C state.h:26  uint8_t occupied(uint8_t x,uint8_t y);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+4]
    STXI [RP3+0],R0
    LDS16 RP0,[SP+2]
    STXI [RP3+1],R0
L_14:
L_16:
; C main.c:19  uint8_t occupied(uint8_t x,uint8_t y){uint8_t i;for(i=0;i<count;i++)if(alive[i]&&bx[i]==x&&by[i]==y)return 1;return 0;}
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_18:
    LDXI R0,[RP3+2]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_20
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,c_6278
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+0]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LDI16 RP0,c_6279
    LDXI R2,[RP3+2]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDXI R2,[RP3+1]
    LDI R3,0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    JR L_13
L_21:
L_19:
    LDXI R0,[RP3+2]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    MOV16 RP0,RP2
    JMP L_18
L_20:
L_17:
    LDI16 RP0,0x0000
    LDI R1,0
    JR L_13
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:20  int main(void){uint16_t k,p,edge,t,last;art_init();read_scores();audio_init();menu_draw();last=ahn8_millis();while(!quit
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_28:
L_30:
L_31:
L_32:
L_33:
L_34:
    CALL c_6172745F696E6974
    CALL c_726561645F73636F726573
    CALL c_617564696F5F696E6974
    CALL c_6D656E755F64726177
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+8],RP0
L_36:
    LD R0,[c_71756974]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_38
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_40
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_40:
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LD16 RP0,[c_6C617374706164]
    NOT R0
    NOT R1
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+2]
    ST16 [c_6C617374706164+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BEQ L_44
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_45
L_44:
    LDI16 RP0,1
L_45:
    OR R0,R1
    BEQ L_42
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_71756974+0],R0
L_42:
    LD R0,[c_6D656E75]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_46
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BEQ L_53
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,64
    LDI R1,0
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
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_52
L_51:
    LDI16 RP0,0
L_52:
    OR R0,R1
    BEQ L_49
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    MOV16 RP0,RP2
    CALL c_6D656E755F64726177
L_55:
L_49:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BEQ L_60
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_61
L_60:
    LDI16 RP0,1
L_61:
    OR R0,R1
    BEQ L_58
; relaxed conditional jump
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI16 RP1,0x001D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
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
    LD R0,[c_73656C6563746564]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    MOV16 RP0,RP2
    CALL c_6D656E755F64726177
L_62:
L_56:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,8
    LDI R1,0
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
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D656E75+0],R0
    LD R0,[c_73656C6563746564]
    LDI R1,0
    LDI R1,0
    ST [c_6C6576656C+0],R0
    CALL c_6C6F6164
L_67:
L_63:
    JMP L_37
L_48:
L_46:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x006D
    CMP16 RP0,RP1
    BEQ L_70
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x004D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_71
L_70:
    LDI16 RP0,1
L_71:
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D656E75+0],R0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    CALL c_6D656E755F64726177
    JMP L_37
L_72:
L_68:
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    BEQ L_77
; relaxed conditional jump
    LD R0,[c_75736564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,0
L_78:
    OR R0,R1
    BEQ L_75
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_80
L_79:
    LDI16 RP0,1
L_80:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_76
L_75:
    LDI16 RP0,0
L_76:
    OR R0,R1
    BEQ L_73
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_75736564+0],R0
    LD R0,[c_68616D73746572]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_82
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000E
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_84:
L_82:
    LD R0,[c_68616D73746572]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_85
; relaxed conditional jump
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000C
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
L_87:
L_85:
L_81:
L_73:
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_88
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_93
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_94
L_93:
    LDI16 RP0,1
L_94:
    OR R0,R1
    BNE +3
    JMP L_91
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_98
; relaxed conditional jump
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x001D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_99
L_98:
    LDI16 RP0,0
L_99:
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D656E75+0],R0
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI R1,0
    ST [c_73656C6563746564+0],R0
    CALL c_6D656E755F64726177
L_100:
    JR L_97
L_96:
    LD R0,[c_7374617465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_102
; relaxed conditional jump
    LD R0,[c_6C6576656C]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6C6576656C+0],R0
    MOV16 RP0,RP2
L_102:
    CALL c_6C6F6164
L_101:
L_97:
L_95:
L_91:
L_90:
    JMP L_89
L_88:
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_106
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_107
L_106:
    LDI16 RP0,0
L_107:
    OR R0,R1
    BNE +3
    JMP L_104
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0103
    CMP16 RP0,RP1
    BEQ L_113
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_114
L_113:
    LDI16 RP0,1
L_114:
    OR R0,R1
    BEQ L_111
; relaxed conditional jump
    LD R0,[c_616E676C65]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_112
L_111:
    LDI16 RP0,0
L_112:
    OR R0,R1
    BEQ L_109
; relaxed conditional jump
    LD R0,[c_616E676C65]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_616E676C65+0],R0
    MOV16 RP0,RP2
    CALL c_687564
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
L_115:
L_109:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0104
    CMP16 RP0,RP1
    BEQ L_120
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_121
L_120:
    LDI16 RP0,1
L_121:
    OR R0,R1
    BEQ L_118
; relaxed conditional jump
    LD R0,[c_616E676C65]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_119
L_118:
    LDI16 RP0,0
L_119:
    OR R0,R1
    BEQ L_116
; relaxed conditional jump
    LD R0,[c_616E676C65]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_616E676C65+0],R0
    MOV16 RP0,RP2
    CALL c_687564
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
L_122:
L_116:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BEQ L_127
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_128
L_127:
    LDI16 RP0,1
L_128:
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LD R0,[c_706F776572]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_126
L_125:
    LDI16 RP0,0
L_126:
    OR R0,R1
    BEQ L_123
; relaxed conditional jump
    LD R0,[c_706F776572]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_706F776572+0],R0
    MOV16 RP0,RP2
    CALL c_687564
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
L_129:
L_123:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BEQ L_134
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_135
L_134:
    LDI16 RP0,1
L_135:
    OR R0,R1
    BEQ L_132
; relaxed conditional jump
    LD R0,[c_706F776572]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
    LDI16 RP0,0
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
    LD R0,[c_706F776572]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_706F776572+0],R0
    MOV16 RP0,RP2
    CALL c_687564
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
L_136:
L_130:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_139
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_140
L_139:
    LDI16 RP0,1
L_140:
    OR R0,R1
    BEQ L_137
; relaxed conditional jump
    CALL c_6C61756E6368
L_137:
L_108:
L_104:
L_89:
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+8]
    SUB16 RP0,RP1
    LDI16 RP1,0x0021
    CMP16 RP0,RP1
    BHS +3
    JMP L_141
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+8],RP0
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_144
; relaxed conditional jump
    CALL c_70687973696373
L_144:
    CALL c_6465627269735F7469636B
    CALL c_616E696D617465
    LD R0,[c_707265766965775F6469727479]
    LDI R1,0
    OR R0,R1
    BEQ L_152
; relaxed conditional jump
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_153
L_152:
    LDI16 RP0,0
L_153:
    OR R0,R1
    BEQ L_150
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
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
    LD R0,[c_7374617465]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_149
L_148:
    LDI16 RP0,0
L_149:
    OR R0,R1
    BEQ L_146
; relaxed conditional jump
    CALL c_70726576696577
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
L_154:
L_146:
L_143:
L_141:
L_39:
L_37:
    JMP L_36
L_38:
L_35:
    CALL c_617564696F5F73687574646F776E
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_27
L_29:
    LDI16 RP0,0
L_27:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
init_0:
    .byte 2,0,3,0,4,0,5,0,6,0,7,0,8,0,9,0
    .byte 10,0
