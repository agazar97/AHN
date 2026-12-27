; AHN-8 C relocatable module
.extern c_74696C655F6174
.extern c_737072697465
.extern c_636F696E5F74696C65
.global c_72656E646572
.extern c_7078
.extern c_7079
.extern c_7678
.extern c_63616D657261
.extern c_73636F7265
.extern c_6C6576656C
.extern c_67726F756E646564
.extern c_66616365
.extern c_7469636B
.extern c_6C69766573
.extern c_62726F6B656E
.extern c_656E656D795F616C697665
.extern c_6578
.extern c_6579
.extern c_706F7765726564
.extern c_696E76756C6E
.extern c_706C6174666F726D73
.extern c_68656967687473
.section .bss
.section .text
__module_init:
    RET

c_72656E646572:
; C game.h:22  void render(void);
    LDI16 RP1,18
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
; C ovl3_render.c:2  void render(void){uint8_t i,pat,bx,by;uint16_t v;int x;pat=8;if(!grounded)pat=16;else if(vx>40||vx< -40)pat=4;else if(vx
    LDI16 RP0,0x0008
    LDI R1,0
    STXI [RP3+1],R0
    LD R0,[c_67726F756E646564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_10
; relaxed conditional jump
    LDI16 RP0,0x0010
    LDI R1,0
    STXI [RP3+1],R0
    JMP L_11
L_10:
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0028
    CMP16 RP0,RP1
    BGT L_14
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0xFFD8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_15
L_14:
    LDI16 RP0,1
L_15:
    OR R0,R1
    BEQ L_12
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    STXI [RP3+1],R0
    JR L_13
L_12:
    LD16 RP0,[c_7678]
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_19
L_18:
    LDI16 RP0,0
L_19:
    OR R0,R1
    BEQ L_16
; relaxed conditional jump
    LDI16 RP0,0x000C
    LDI R1,0
    STXI [RP3+1],R0
L_16:
L_13:
L_11:
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_7078]
    LDI R2,4
L_20:
    SAR R1
    RCR R0
    DEC R2
    BNE L_20
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI R2,4
L_21:
    SAR R1
    RCR R0
    DEC R2
    BNE L_21
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_696E76756C6E]
    LDI R1,0
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,2
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,0
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_23
L_22:
    LDI16 RP0,0x0003
L_23:
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_66616365]
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x0020
    JR L_27
L_26:
    LDI16 RP0,0x0000
L_27:
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_29:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_31
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __sdiv
    MOV16 RP0,RP2
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_33
; relaxed conditional jump
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_35
; relaxed conditional jump
    LDI16 RP0,0x001A
    JR L_36
L_35:
    LDI16 RP0,0x001B
L_36:
    LDI R1,0
    STXI [RP3+1],R0
    JR L_34
L_33:
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,0x001D
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    JR L_38
L_37:
    LDI16 RP0,0x0014
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
L_38:
    LDI R1,0
    STXI [RP3+1],R0
L_34:
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+6]
    PUSH16 RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_656E656D795F616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0xFFF8
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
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
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0140
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_40
L_39:
    LDI16 RP0,0
L_40:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_32:
L_30:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_29
L_31:
L_28:
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_7078]
    LDI R2,4
L_43:
    SAR R1
    RCR R0
    DEC R2
    BNE L_43
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI R2,4
L_44:
    SAR R1
    RCR R0
    DEC R2
    BNE L_44
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    PUSH16 RP0
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_46
L_45:
    LDI16 RP0,0x0000
L_46:
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0016
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_706F7765726564]
    LDI R1,0
    OR R0,R1
    BEQ L_47
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_48
L_47:
    LDI16 RP0,0x0000
L_48:
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x03B0
    LD16 RP1,[c_63616D657261]
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x00B8
    PUSH16 RP0
    LDI16 RP0,0x0017
    LDI R1,0
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    LDI16 RP1,0x0270
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
; C ovl3_render.c:3  if((tick&7)==0)for(i=0;i<8;i++){bx=platforms[level][i]+2;by=heights[level][i];x=(int)bx*8-(int)camera;if(x>=-8&&x<320){i
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,7
    LDI R1,0
    OR R0,R1
    BEQ +3
    JMP L_49
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_52:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT +3
    JMP L_54
    LDI16 RP0,c_706C6174666F726D73
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_68656967687473
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    STXI [RP3+3],R0
    LDXI R0,[RP3+2]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0xFFF8
    CMP16 RP0,RP1
    BLT L_58
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0140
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
    BNE +3
    JMP L_56
    LDI16 RP0,c_62726F6B656E
    PUSH16 RP0
    LDXI R0,[RP3+2]
    LDI R1,0
    TEST R1,R1
    BPL L_63
    LDI16 RP1,7
    ADD16 RP0,RP1
L_63:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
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
    BEQ L_61
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0003
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_65
L_64:
    LDI16 RP0,0x001C
L_65:
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
L_61:
    LDXI R0,[RP3+2]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_636F696E5F74696C65
    ADJSP +4
    OR R0,R1
    BEQ L_66
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    ANDI R0,63
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+3]
    LDI R1,0
    DEC16 RP0
    LDI R1,0
    PUSH16 RP0
    LD R0,[c_7469636B]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x0001
    JR L_69
L_68:
    LDI16 RP0,0x0003
L_69:
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
L_66:
L_60:
L_56:
L_55:
L_53:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_52
L_54:
L_51:
L_49:
; C ovl3_render.c:5  for(i=0;i<3;i++)sprite(12+i,8+i*8,3,32+"PTS"[i]-'A',1,0);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_71:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLT +3
    JMP L_73
    LDI16 RP0,0x000C
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    LDI16 RP0,str_0
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_72:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_71
L_73:
L_70:
; C ovl3_render.c:6  v=score;for(i=0;i<5;i++){sprite(19-i,40+(4-i)*8,3,58+(v%10),1,0);v/=10;}
    LD16 RP0,[c_73636F7265]
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_75:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BLT +3
    JMP L_77
    LDI16 RP0,0x0013
    LDXI R2,[RP3+0]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0028
    PUSH16 RP0
    LDI16 RP0,0x0004
    LDXI R2,[RP3+0]
    LDI R3,0
    SUB16 RP0,RP1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x003A
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000A
    CALL __udiv
    MOV16 RP0,RP2
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x000A
    CALL __udiv
    STXI16 [RP3+4],RP0
L_78:
L_76:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_75
L_77:
L_74:
; C ovl3_render.c:7  for(i=0;i<4;i++)sprite(20+i,185+i*8,3,32+"LIFE"[i]-'A',1,0);
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_80:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_82
    LDI16 RP0,0x0014
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00B9
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0020
    PUSH16 RP0
    LDI16 RP0,str_1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI16 RP1,0x0041
    SUB16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_81:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_80
L_82:
L_79:
; C ovl3_render.c:8  sprite(24,225,3,58+lives,1,0);
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x00E1
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x003A
    LD R2,[c_6C69766573]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
; C ovl3_render.c:9  sprite(25,264,3,43,1,0);sprite(26,272,3,53,1,0);
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0108
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x002B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
    LDI16 RP0,0x001A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0110
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x0035
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
; C ovl3_render.c:10  sprite(27,288,3,58+level+1,1,0);
    LDI16 RP0,0x001B
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0120
    PUSH16 RP0
    LDI16 RP0,0x0003
    PUSH16 RP0
    LDI16 RP0,0x003A
    LD R2,[c_6C6576656C]
    LDI R3,0
    ADD16 RP0,RP1
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,18
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
; Unsigned restoring division, with a sign wrapper.
; RP0 = quotient, RP2 = remainder. R7 bit 0 negates the quotient.
; Bit 1 negates the remainder, which follows the dividend's sign.
__sdiv:
    PUSH16 RP3
    LDI R7,0
    TEST R1,R1
    BPL __div_rhs
    NOT R0
    NOT R1
    INC16 RP0
    LDI R7,3
__div_rhs:
    TEST R3,R3
    BPL __div_run
    NOT R2
    NOT R3
    INC16 RP1
    XORI R7,1
    JR __div_run
__udiv:
    PUSH16 RP3
    LDI R7,0
__div_run:
    MOV R6,R2
    OR R6,R3
    BEQ __div_zero
    LDI R6,16
    LDI16 RP2,0
__div_loop:
    ADD16 RP0,RP0
    ADC16 RP2,RP2
    CMP16 RP2,RP1
    BLO __div_next
    SUB16 RP2,RP1
    INC16 RP0
__div_next:
    DEC R6
    BNE __div_loop
    SHR R7
    BCC __div_sign_r
    NOT R0
    NOT R1
    INC16 RP0
__div_sign_r:
    SHR R7
    BCC __div_done
    NOT R4
    NOT R5
    INC16 RP2
__div_done:
    POP16 RP3
    RET
__div_zero:
    HALT
    JR __div_zero
str_0:
    .byte 80,84,83,0
str_1:
    .byte 76,73,70,69,0
