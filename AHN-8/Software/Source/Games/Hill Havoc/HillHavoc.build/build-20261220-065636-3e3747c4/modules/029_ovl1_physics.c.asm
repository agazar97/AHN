; AHN-8 C relocatable module
.extern c_61686E385F7363726F6C6C
.extern c_67726F756E64
.extern c_647261775F636F6C756D6E
.global c_70687973696373
.global c_737072696E67
.global c_77617665
.extern c_78
.extern c_79
.extern c_7678
.extern c_7679
.extern c_74696C74
.extern c_7370696E
.extern c_72656172
.extern c_66726F6E74
.extern c_63616D657261
.extern c_6675656C
.extern c_62657374
.extern c_64656164
.extern c_7570677261646573
.extern c_64726976655F706F776572
.extern c_746F705F7370656564
.extern c_67726970
.extern c_737072696E675F72617465
.extern c_726964655F686569676874
.extern c_67726176697479
.extern c_7465727261696E5F67726970
.section .bss
.section .text
__module_init:
    RET

c_70687973696373:
; C game.h:14  void physics(uint16_t p);
    LDI16 RP1,33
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
L_8:
L_9:
L_10:
L_11:
L_12:
L_13:
L_14:
L_15:
L_16:
L_17:
L_18:
L_19:
; C ovl1_physics.c:6  old=x>>3;d=wave(tilt);c=wave(tilt+32);dx=c/4;off=ride_height*c/32;
    LD16 RP0,[c_78]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    STXI16 [RP3+10],RP0
    LD16 RP0,[c_74696C74]
    PUSH16 RP0
    CALL c_77617665
    ADJSP +2
    STXI16 [RP3+14],RP0
    LD16 RP0,[c_74696C74]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_77617665
    ADJSP +2
    STXI16 [RP3+18],RP0
    LDXI16 RP0,[RP3+18]
    TEST R1,R1
    BPL L_20
    LDI16 RP1,3
    ADD16 RP0,RP1
L_20:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    STXI16 [RP3+20],RP0
    LD16 RP0,[c_726964655F686569676874]
    LDXI16 RP1,[RP3+18]
    CALL __mul
    TEST R1,R1
    BPL L_21
    LDI16 RP1,31
    ADD16 RP0,RP1
L_21:
    LDI R2,5
L_22:
    SAR R1
    RCR R0
    DEC R2
    BNE L_22
    STXI16 [RP3+22],RP0
; C ovl1_physics.c:7  a=ground(old-dx);b=ground(old+dx);
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+20]
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+10]
    LDXI16 RP1,[RP3+20]
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    STXI16 [RP3+4],RP0
; C ovl1_physics.c:8  rear=(y>>3)+off-d/4-a;front=(y>>3)+off+d/4-b;
    LD16 RP0,[c_79]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    TEST R1,R1
    BPL L_23
    LDI16 RP1,3
    ADD16 RP0,RP1
L_23:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    ST16 [c_72656172+0],RP0
    LD16 RP0,[c_79]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    TEST R1,R1
    BPL L_24
    LDI16 RP1,3
    ADD16 RP0,RP1
L_24:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+4]
    SUB16 RP0,RP1
    ST16 [c_66726F6E74+0],RP0
; C ovl1_physics.c:9  rr=spring(rear,vy-spin);fr=spring(front,vy+spin);if(c<8){rr=0;fr=0;}contact=c>=8&&(rear>=0||front>=0);
    LD16 RP0,[c_72656172]
    PUSH16 RP0
    LD16 RP0,[c_7679]
    LD16 RP1,[c_7370696E]
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_737072696E67
    ADJSP +4
    STXI16 [RP3+8],RP0
    LD16 RP0,[c_66726F6E74]
    PUSH16 RP0
    LD16 RP0,[c_7679]
    LD16 RP1,[c_7370696E]
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_737072696E67
    ADJSP +4
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+18]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_25
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+8],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_27:
L_25:
    LDXI16 RP0,[RP3+18]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLT L_28
; relaxed conditional jump
    LD16 RP0,[c_72656172]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_30
; relaxed conditional jump
    LD16 RP0,[c_66726F6E74]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_31
L_30:
    LDI16 RP0,1
L_31:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,0
L_29:
    LDI R1,0
    STXI [RP3+32],R0
; C ovl1_physics.c:10  if(contact){
    LDXI R0,[RP3+32]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_32
; C ovl1_physics.c:11  if(fuel&&(p&(AHN8_PAD_RIGHT|AHN8_PAD_A))){power=drive_power+upgrades[0]+2;if(b<a)power+=(grip+upgrades[2]*2+terrain_grip
    LD16 RP0,[c_6675656C]
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,128
    ANDI R1,1
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_38
L_37:
    LDI16 RP0,0
L_38:
    OR R0,R1
    BNE +3
    JMP L_35
    LD16 RP0,[c_64726976655F706F776572]
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    INC16 RP0
    INC16 RP0
    STXI16 [RP3+28],RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BGE L_40
; relaxed conditional jump
    LDXI16 RP0,[RP3+28]
    PUSH16 RP0
    LD16 RP0,[c_67726970]
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    INC16 RP0
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LD16 RP1,[c_7465727261696E5F67726970]
    ADD16 RP0,RP1
    LDI16 RP1,0x0005
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+28],RP0
L_40:
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_42
; relaxed conditional jump
    LDXI16 RP0,[RP3+28]
    INC16 RP0
    INC16 RP0
    STXI16 [RP3+28],RP0
L_42:
    LD16 RP0,[c_7678]
    LDXI16 RP1,[RP3+28]
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
    LD16 RP0,[c_6675656C]
    MOV16 RP2,RP0
    DEC16 RP0
    ST16 [c_6675656C+0],RP0
    MOV16 RP0,RP2
L_39:
    JR L_36
L_35:
; C ovl1_physics.c:12  else if(p&(AHN8_PAD_LEFT|AHN8_PAD_B)){if(vx>0){vx-=4;if(vx<0)vx=0;}else vx--;}
    LDXI16 RP0,[RP3+0]
    ANDI R0,65
    LDI R1,0
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_47
; relaxed conditional jump
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    ST16 [c_7678+0],RP0
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_50
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
L_50:
L_49:
    JR L_48
L_47:
    LD16 RP0,[c_7678]
    MOV16 RP2,RP0
    DEC16 RP0
    ST16 [c_7678+0],RP0
    MOV16 RP0,RP2
L_48:
L_46:
    JR L_45
L_44:
L_52:
L_45:
L_36:
; C ovl1_physics.c:14  force=(b-a)*gravity/24;if(force>3)force=3;if(force<-3)force=-3;vx+=force;target=(b-a);if(target>24)target=24;if(target<-
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    LD16 RP1,[c_67726176697479]
    CALL __mul
    LDI16 RP1,0x0018
    CALL __sdiv
    STXI16 [RP3+26],RP0
    LDXI16 RP0,[RP3+26]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLE L_53
; relaxed conditional jump
    LDI16 RP0,0x0003
    STXI16 [RP3+26],RP0
L_53:
    LDXI16 RP0,[RP3+26]
    LDI16 RP1,0xFFFD
    CMP16 RP0,RP1
    BGE L_55
; relaxed conditional jump
    LDI16 RP0,0xFFFD
    STXI16 [RP3+26],RP0
L_55:
    LD16 RP0,[c_7678]
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
    LDXI16 RP0,[RP3+4]
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    STXI16 [RP3+16],RP0
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BLE L_57
; relaxed conditional jump
    LDI16 RP0,0x0018
    STXI16 [RP3+16],RP0
L_57:
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0xFFE8
    CMP16 RP0,RP1
    BGE L_59
; relaxed conditional jump
    LDI16 RP0,0xFFE8
    STXI16 [RP3+16],RP0
L_59:
    LD16 RP0,[c_7370696E]
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    LD16 RP1,[c_74696C74]
    SUB16 RP0,RP1
    LDI16 RP1,0x0006
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_7370696E+0],RP0
    LD16 RP0,[c_7370696E]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+6]
    SUB16 RP0,RP1
    LDI16 RP1,0x000C
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_7370696E+0],RP0
    LD16 RP0,[c_7370696E]
    TEST R1,R1
    BPL L_61
    LDI16 RP1,1
    ADD16 RP0,RP1
L_61:
    SAR R1
    RCR R0
    ST16 [c_7370696E+0],RP0
    LD16 RP0,[c_7370696E]
    OR R0,R1
    BNE L_62
; relaxed conditional jump
    LDXI16 RP0,[RP3+16]
    LD16 RP1,[c_74696C74]
    SUB16 RP0,RP1
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLE L_65
; relaxed conditional jump
    LDI16 RP0,0x0001
    ST16 [c_7370696E+0],RP0
L_65:
    LDXI16 RP0,[RP3+16]
    LD16 RP1,[c_74696C74]
    SUB16 RP0,RP1
    LDI16 RP1,0xFFFD
    CMP16 RP0,RP1
    BGE L_67
; relaxed conditional jump
    LDI16 RP0,0xFFFF
    ST16 [c_7370696E+0],RP0
L_67:
L_64:
L_62:
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLE L_69
; relaxed conditional jump
    LDI16 RP0,0x0003
    ST16 [c_7370696E+0],RP0
L_69:
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0xFFFD
    CMP16 RP0,RP1
    BGE L_71
; relaxed conditional jump
    LDI16 RP0,0xFFFD
    ST16 [c_7370696E+0],RP0
L_71:
L_34:
    JMP L_33
L_32:
; C ovl1_physics.c:15  }else{if(p&AHN8_PAD_UP){if(spin>-4)spin--;}else if(p&AHN8_PAD_DOWN){if(spin<4)spin++;}else{if(spin>0)spin--;if(spin<0)sp
    LDXI16 RP0,[RP3+0]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_74
; relaxed conditional jump
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0xFFFC
    CMP16 RP0,RP1
    BLE L_77
; relaxed conditional jump
    LD16 RP0,[c_7370696E]
    MOV16 RP2,RP0
    DEC16 RP0
    ST16 [c_7370696E+0],RP0
    MOV16 RP0,RP2
L_77:
L_76:
    JR L_75
L_74:
    LDXI16 RP0,[RP3+0]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE L_82
; relaxed conditional jump
    LD16 RP0,[c_7370696E]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_7370696E+0],RP0
    MOV16 RP0,RP2
L_82:
L_81:
    JR L_80
L_79:
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_85
; relaxed conditional jump
    LD16 RP0,[c_7370696E]
    MOV16 RP2,RP0
    DEC16 RP0
    ST16 [c_7370696E+0],RP0
    MOV16 RP0,RP2
L_85:
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_87
; relaxed conditional jump
    LD16 RP0,[c_7370696E]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_7370696E+0],RP0
    MOV16 RP0,RP2
L_87:
L_84:
L_80:
L_75:
L_73:
L_33:
; C ovl1_physics.c:16  if(!(fuel&&(p&(AHN8_PAD_RIGHT|AHN8_PAD_A)))&&!(p&(AHN8_PAD_LEFT|AHN8_PAD_B))){force=1;if(contact)force=2;if(vx>0){force+
    LD16 RP0,[c_6675656C]
    OR R0,R1
    BEQ L_93
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,128
    ANDI R1,1
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_94
L_93:
    LDI16 RP0,0
L_94:
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_91
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,65
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_92
L_91:
    LDI16 RP0,0
L_92:
    OR R0,R1
    BNE +3
    JMP L_89
    LDI16 RP0,0x0001
    STXI16 [RP3+26],RP0
    LDXI R0,[RP3+32]
    LDI R1,0
    OR R0,R1
    BEQ L_96
; relaxed conditional jump
    LDI16 RP0,0x0002
    STXI16 [RP3+26],RP0
L_96:
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_98
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    PUSH16 RP0
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0018
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+26],RP0
    LD16 RP0,[c_7678]
    LDXI16 RP1,[RP3+26]
    CMP16 RP0,RP1
    BGT L_101
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
    JR L_102
L_101:
    LD16 RP0,[c_7678]
    LDXI16 RP1,[RP3+26]
    SUB16 RP0,RP1
    ST16 [c_7678+0],RP0
L_102:
L_100:
    JR L_99
L_98:
    LD16 RP0,[c_7678]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_103
; relaxed conditional jump
    LDXI16 RP0,[RP3+26]
    PUSH16 RP0
    LD16 RP0,[c_7678]
    NOT R0
    NOT R1
    INC16 RP0
    LDI16 RP1,0x0018
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+26],RP0
    LD16 RP0,[c_7678]
    NOT R0
    NOT R1
    INC16 RP0
    LDXI16 RP1,[RP3+26]
    CMP16 RP0,RP1
    BGT L_106
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
    JR L_107
L_106:
    LD16 RP0,[c_7678]
    LDXI16 RP1,[RP3+26]
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
L_107:
L_105:
L_103:
L_99:
L_95:
L_89:
; C ovl1_physics.c:17  if(vx>top_speed+upgrades[0]*4)vx=top_speed+upgrades[0]*4;if(vx<-20)vx=-20;if(spin>4)spin=4;if(spin<-4)spin=-4;
    LD16 RP0,[c_7678]
    PUSH16 RP0
    LD16 RP0,[c_746F705F7370656564]
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLE L_108
; relaxed conditional jump
    LD16 RP0,[c_746F705F7370656564]
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    LDX R0,[RP0]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    ST16 [c_7678+0],RP0
L_108:
    LD16 RP0,[c_7678]
    LDI16 RP1,0xFFEC
    CMP16 RP0,RP1
    BGE L_110
; relaxed conditional jump
    LDI16 RP0,0xFFEC
    ST16 [c_7678+0],RP0
L_110:
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLE L_112
; relaxed conditional jump
    LDI16 RP0,0x0004
    ST16 [c_7370696E+0],RP0
L_112:
    LD16 RP0,[c_7370696E]
    LDI16 RP1,0xFFFC
    CMP16 RP0,RP1
    BGE L_114
; relaxed conditional jump
    LDI16 RP0,0xFFFC
    ST16 [c_7370696E+0],RP0
L_114:
; C ovl1_physics.c:18  tilt+=spin;if(tilt>63)tilt-=128;if(tilt<-64)tilt+=128;
    LD16 RP0,[c_74696C74]
    LD16 RP1,[c_7370696E]
    ADD16 RP0,RP1
    ST16 [c_74696C74+0],RP0
    LD16 RP0,[c_74696C74]
    LDI16 RP1,0x003F
    CMP16 RP0,RP1
    BLE L_116
; relaxed conditional jump
    LD16 RP0,[c_74696C74]
    LDI16 RP1,0x0080
    SUB16 RP0,RP1
    ST16 [c_74696C74+0],RP0
L_116:
    LD16 RP0,[c_74696C74]
    LDI16 RP1,0xFFC0
    CMP16 RP0,RP1
    BGE L_118
; relaxed conditional jump
    LD16 RP0,[c_74696C74]
    LDI16 RP1,0x0080
    ADD16 RP0,RP1
    ST16 [c_74696C74+0],RP0
L_118:
; C ovl1_physics.c:19  x+=vx;if(x<160){x=160;vx=0;}if(x>30000){dead=2;return;}
    LD16 RP0,[c_78]
    LD16 RP1,[c_7678]
    ADD16 RP0,RP1
    ST16 [c_78+0],RP0
    LD16 RP0,[c_78]
    LDI16 RP1,0x00A0
    CMP16 RP0,RP1
    BGE L_120
; relaxed conditional jump
    LDI16 RP0,0x00A0
    ST16 [c_78+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
L_122:
L_120:
    LD16 RP0,[c_78]
    LDI16 RP1,0x7530
    CMP16 RP0,RP1
    BLE L_123
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_64656164+0],R0
    LDI16 RP0,0
    JMP L_1
L_125:
L_123:
; C ovl1_physics.c:20  vy+=gravity;vy-=rr+fr;if(vy>80)vy=80;if(vy<-64)vy=-64;y+=vy;
    LD16 RP0,[c_7679]
    LD16 RP1,[c_67726176697479]
    ADD16 RP0,RP1
    ST16 [c_7679+0],RP0
    LD16 RP0,[c_7679]
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    ST16 [c_7679+0],RP0
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0050
    CMP16 RP0,RP1
    BLE L_126
; relaxed conditional jump
    LDI16 RP0,0x0050
    ST16 [c_7679+0],RP0
L_126:
    LD16 RP0,[c_7679]
    LDI16 RP1,0xFFC0
    CMP16 RP0,RP1
    BGE L_128
; relaxed conditional jump
    LDI16 RP0,0xFFC0
    ST16 [c_7679+0],RP0
L_128:
    LD16 RP0,[c_79]
    LD16 RP1,[c_7679]
    ADD16 RP0,RP1
    ST16 [c_79+0],RP0
; C ovl1_physics.c:21  n=x>>3;d=wave(tilt);c=wave(tilt+32);dx=c/4;off=ride_height*c/32; a=ground(n-dx);b=ground(n+dx);
    LD16 RP0,[c_78]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    STXI16 [RP3+12],RP0
    LD16 RP0,[c_74696C74]
    PUSH16 RP0
    CALL c_77617665
    ADJSP +2
    STXI16 [RP3+14],RP0
    LD16 RP0,[c_74696C74]
    LDI16 RP1,0x0020
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_77617665
    ADJSP +2
    STXI16 [RP3+18],RP0
    LDXI16 RP0,[RP3+18]
    TEST R1,R1
    BPL L_130
    LDI16 RP1,3
    ADD16 RP0,RP1
L_130:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    STXI16 [RP3+20],RP0
    LD16 RP0,[c_726964655F686569676874]
    LDXI16 RP1,[RP3+18]
    CALL __mul
    TEST R1,R1
    BPL L_131
    LDI16 RP1,31
    ADD16 RP0,RP1
L_131:
    LDI R2,5
L_132:
    SAR R1
    RCR R0
    DEC R2
    BNE L_132
    STXI16 [RP3+22],RP0
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+20]
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+12]
    LDXI16 RP1,[RP3+20]
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    STXI16 [RP3+4],RP0
; C ovl1_physics.c:22  rear=(y>>3)+off-d/4-a;front=(y>>3)+off+d/4-b;
    LD16 RP0,[c_79]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    TEST R1,R1
    BPL L_133
    LDI16 RP1,3
    ADD16 RP0,RP1
L_133:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    LDXI16 RP1,[RP3+2]
    SUB16 RP0,RP1
    ST16 [c_72656172+0],RP0
    LD16 RP0,[c_79]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    LDXI16 RP1,[RP3+22]
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    TEST R1,R1
    BPL L_134
    LDI16 RP1,3
    ADD16 RP0,RP1
L_134:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDXI16 RP1,[RP3+4]
    SUB16 RP0,RP1
    ST16 [c_66726F6E74+0],RP0
; C ovl1_physics.c:23  if(c<8){rear=0;front=0;}
    LDXI16 RP0,[RP3+18]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BGE L_135
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_72656172+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_66726F6E74+0],RP0
L_137:
L_135:
; C ovl1_physics.c:24  roof=(y>>3)-c/4-ground(n+d/4);
    LD16 RP0,[c_79]
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    PUSH16 RP0
    LDXI16 RP0,[RP3+18]
    TEST R1,R1
    BPL L_138
    LDI16 RP1,3
    ADD16 RP0,RP1
L_138:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+12]
    PUSH16 RP0
    LDXI16 RP0,[RP3+14]
    TEST R1,R1
    BPL L_139
    LDI16 RP1,3
    ADD16 RP0,RP1
L_139:
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_67726F756E64
    ADJSP +2
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    STXI16 [RP3+24],RP0
; C ovl1_physics.c:25  if(c<0&&roof>=0){y-=roof*8;vx=0;vy=0;spin=0;dead=1;}
    LDXI16 RP0,[RP3+18]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_142
; relaxed conditional jump
    LDXI16 RP0,[RP3+24]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_143
L_142:
    LDI16 RP0,0
L_143:
    OR R0,R1
    BEQ L_140
; relaxed conditional jump
    LD16 RP0,[c_79]
    PUSH16 RP0
    LDXI16 RP0,[RP3+24]
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    ST16 [c_79+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7678+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
    LDI16 RP0,0x0000
    ST16 [c_7370696E+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_64656164+0],R0
L_144:
L_140:
; C ovl1_physics.c:26  target=rear;if(front>target)target=front;if(target>8){y-=(target-8)*8;if(vy>0)vy=0;}
    LD16 RP0,[c_72656172]
    STXI16 [RP3+16],RP0
    LD16 RP0,[c_66726F6E74]
    LDXI16 RP1,[RP3+16]
    CMP16 RP0,RP1
    BLE L_145
; relaxed conditional jump
    LD16 RP0,[c_66726F6E74]
    STXI16 [RP3+16],RP0
L_145:
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLE L_147
; relaxed conditional jump
    LD16 RP0,[c_79]
    PUSH16 RP0
    LDXI16 RP0,[RP3+16]
    LDI16 RP1,0x0008
    SUB16 RP0,RP1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    ST16 [c_79+0],RP0
    LD16 RP0,[c_7679]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_150
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_7679+0],RP0
L_150:
L_149:
L_147:
; C ovl1_physics.c:27  if(rear<0)rear=0;if(front<0)front=0;if(rear>8)rear=8;if(front>8)front=8;
    LD16 RP0,[c_72656172]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_152
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_72656172+0],RP0
L_152:
    LD16 RP0,[c_66726F6E74]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_154
; relaxed conditional jump
    LDI16 RP0,0x0000
    ST16 [c_66726F6E74+0],RP0
L_154:
    LD16 RP0,[c_72656172]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLE L_156
; relaxed conditional jump
    LDI16 RP0,0x0008
    ST16 [c_72656172+0],RP0
L_156:
    LD16 RP0,[c_66726F6E74]
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BLE L_158
; relaxed conditional jump
    LDI16 RP0,0x0008
    ST16 [c_66726F6E74+0],RP0
L_158:
; C ovl1_physics.c:28  if(n>best)best=n;
    LDXI16 RP0,[RP3+12]
    LD16 RP1,[c_62657374]
    CMP16 RP0,RP1
    BLS L_160
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    ST16 [c_62657374+0],RP0
L_160:
; C ovl1_physics.c:29  next=0;if(n>112)next=n-112;old=camera>>3;camera=next;
    LDI16 RP0,0x0000
    STXI16 [RP3+30],RP0
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0070
    CMP16 RP0,RP1
    BLE L_162
; relaxed conditional jump
    LDXI16 RP0,[RP3+12]
    LDI16 RP1,0x0070
    SUB16 RP0,RP1
    STXI16 [RP3+30],RP0
L_162:
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+30]
    ST16 [c_63616D657261+0],RP0
L_165:
; C ovl1_physics.c:30  while(old<(camera>>3)){old++;draw_column(old+40);}while(old>(camera>>3)){old--;draw_column(old);}ahn8_scroll(camera&511,
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_167
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x0028
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_647261775F636F6C756D6E
    ADJSP +2
L_168:
L_166:
    JR L_165
L_167:
L_164:
L_170:
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LD16 RP0,[c_63616D657261]
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    SHR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLS L_172
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    MOV16 RP2,RP0
    DEC16 RP0
    STXI16 [RP3+10],RP0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    CALL c_647261775F636F6C756D6E
    ADJSP +2
L_173:
L_171:
    JR L_170
L_172:
L_169:
    LD16 RP0,[c_63616D657261]
    ANDI R1,1
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F7363726F6C6C
    ADJSP +4
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,33
    ADD16 RP3,RP1
    RET

c_737072696E67:
; C ovl1_physics.c:2  int spring(int compression,int speed){int f;if(compression<0)return 0;f=compression/spring_rate+speed/(8-upgrades[1]);if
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
L_175:
L_177:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_178
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_174
L_178:
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[c_737072696E675F72617465]
    CALL __sdiv
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,0x0008
    PUSH16 RP0
    LDI16 RP0,c_7570677261646573
    INC16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CALL __sdiv
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_180
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_180:
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLE L_182
; relaxed conditional jump
    LDI16 RP0,0x0010
    STXI16 [RP3+4],RP0
L_182:
    LDXI16 RP0,[RP3+4]
    JR L_174
L_176:
    LDI16 RP0,0
L_174:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET

c_77617665:
; C ovl1_physics.c:3  int wave(int t){if(t>63)t-=128;if(t<-64)t+=128;if(t>32)t=64-t;if(t<-32)t=-64-t;return t;}
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI16 [RP3+0],RP0
L_185:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x003F
    CMP16 RP0,RP1
    BLE L_187
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0080
    SUB16 RP0,RP1
    STXI16 [RP3+0],RP0
L_187:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFC0
    CMP16 RP0,RP1
    BGE L_189
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0080
    ADD16 RP0,RP1
    STXI16 [RP3+0],RP0
L_189:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BLE L_191
; relaxed conditional jump
    LDI16 RP0,0x0040
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    STXI16 [RP3+0],RP0
L_191:
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFE0
    CMP16 RP0,RP1
    BGE L_193
; relaxed conditional jump
    LDI16 RP0,0xFFC0
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    STXI16 [RP3+0],RP0
L_193:
    LDXI16 RP0,[RP3+0]
    JR L_184
L_186:
    LDI16 RP0,0
L_184:
    LDI16 RP1,8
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
