; AHN-8 C relocatable module
.extern c_61686E385F706164
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_74696C655F6174
.extern c_746578745F6174
.extern c_736176655F676172616765
.global c_76656869636C655F7365747570
.global c_76656869636C655F6D656E75
.extern c_7570677261646573
.extern c_77616C6C6574
.extern c_76656869636C65
.extern c_6F776E6564
.extern c_76656869636C655F7570677261646573
.extern c_64726976655F706F776572
.extern c_746F705F7370656564
.extern c_67726970
.extern c_737072696E675F72617465
.extern c_726964655F686569676874
.section .bss
.section .text
__module_init:
    RET

c_76656869636C655F7365747570:
; C game.h:35  void vehicle_setup(void);
    LDI16 RP1,10
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl13_vehicles.c:2  void vehicle_setup(void){uint8_t i;drive_power=2;top_speed=56;grip=6;spring_rate=2;ride_height=18;if(vehicle==1){drive_p
    LDI16 RP0,0x0002
    ST16 [c_64726976655F706F776572+0],RP0
    LDI16 RP0,0x0038
    ST16 [c_746F705F7370656564+0],RP0
    LDI16 RP0,0x0006
    ST16 [c_67726970+0],RP0
    LDI16 RP0,0x0002
    ST16 [c_737072696E675F72617465+0],RP0
    LDI16 RP0,0x0012
    ST16 [c_726964655F686569676874+0],RP0
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_5
; relaxed conditional jump
    LDI16 RP0,0x0003
    ST16 [c_64726976655F706F776572+0],RP0
    LDI16 RP0,0x0044
    ST16 [c_746F705F7370656564+0],RP0
    LDI16 RP0,0x0007
    ST16 [c_67726970+0],RP0
    LDI16 RP0,0x0003
    ST16 [c_737072696E675F72617465+0],RP0
    LDI16 RP0,0x0012
    ST16 [c_726964655F686569676874+0],RP0
L_7:
L_5:
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_8
; relaxed conditional jump
    LDI16 RP0,0x0002
    ST16 [c_64726976655F706F776572+0],RP0
    LDI16 RP0,0x002E
    ST16 [c_746F705F7370656564+0],RP0
    LDI16 RP0,0x000B
    ST16 [c_67726970+0],RP0
    LDI16 RP0,0x0001
    ST16 [c_737072696E675F72617465+0],RP0
    LDI16 RP0,0x0014
    ST16 [c_726964655F686569676874+0],RP0
L_10:
L_8:
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_11
; relaxed conditional jump
    LDI16 RP0,0x0004
    ST16 [c_64726976655F706F776572+0],RP0
    LDI16 RP0,0x0020
    ST16 [c_746F705F7370656564+0],RP0
    LDI16 RP0,0x000E
    ST16 [c_67726970+0],RP0
    LDI16 RP0,0x0003
    ST16 [c_737072696E675F72617465+0],RP0
    LDI16 RP0,0x0013
    ST16 [c_726964655F686569676874+0],RP0
L_13:
L_11:
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BNE L_14
; relaxed conditional jump
    LDI16 RP0,0x0004
    ST16 [c_64726976655F706F776572+0],RP0
    LDI16 RP0,0x0054
    ST16 [c_746F705F7370656564+0],RP0
    LDI16 RP0,0x0003
    ST16 [c_67726970+0],RP0
    LDI16 RP0,0x0004
    ST16 [c_737072696E675F72617465+0],RP0
    LDI16 RP0,0x0010
    ST16 [c_726964655F686569676874+0],RP0
L_16:
L_14:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_18:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BGE L_20
; relaxed conditional jump
    LDI16 RP0,c_7570677261646573
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_76656869636C655F7570677261646573
    PUSH16 RP0
    LD R0,[c_76656869636C65]
    LDI R1,0
    SHL R0
    RCL R1
    SHL R0
    RCL R1
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_19:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_18
L_20:
L_17:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_76656869636C655F6D656E75:
; C game.h:37  void vehicle_menu(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_22:
L_24:
L_25:
L_26:
L_27:
L_28:
L_29:
; C ovl13_vehicles.c:3  void vehicle_menu(void){uint8_t v,i;uint16_t k,p,last,cost;v=vehicle;last=0;while(1){for(i=0;i<30;i++)text_at(0,i,"     
    LD R0,[c_76656869636C65]
    LDI R1,0
    LDI R1,0
    STXI [RP3+0],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_31:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_33
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_36:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_38
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_0
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_37:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JR L_36
L_38:
L_35:
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_2
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x000D
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_4
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0010
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0013
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_6
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+1],R0
L_40:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BLT +3
    JMP L_42
    LD R0,[c_6F776E6564]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+1]
    LDI R3,0
    ANDI R2,15
    BEQ L_47
L_46:
    SHL R0
    RCL R1
    DEC R2
    BNE L_46
L_47:
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_44
; relaxed conditional jump
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_7
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JMP L_45
L_44:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_48
; relaxed conditional jump
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_8
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JMP L_49
L_48:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_50
; relaxed conditional jump
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_9
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JR L_51
L_50:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_52
; relaxed conditional jump
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_10
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    JR L_53
L_52:
    LDI16 RP0,0x0019
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_11
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_53:
L_51:
L_49:
L_45:
L_43:
L_41:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_40
L_42:
L_39:
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0007
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0003
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x002B
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0018
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_12
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x001A
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,str_13
    PUSH16 RP0
    CALL c_746578745F6174
    ADJSP +6
L_55:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_57
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+4],RP0
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_59:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0077
    CMP16 RP0,RP1
    BEQ L_63
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_65
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_66
L_65:
    LDI16 RP0,0
L_66:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_64
L_63:
    LDI16 RP0,1
L_64:
    OR R0,R1
    BEQ L_61
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDI16 RP1,0x0005
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    STXI [RP3+0],R0
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    JMP L_57
L_67:
L_61:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0073
    CMP16 RP0,RP1
    BEQ L_70
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_72
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_73
L_72:
    LDI16 RP0,0
L_73:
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
    LDXI R0,[RP3+0]
    LDI R1,0
    INC16 RP0
    LDI16 RP1,0x0005
    CALL __sdiv
    MOV16 RP0,RP2
    LDI R1,0
    STXI [RP3+0],R0
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    JMP L_57
L_74:
L_68:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0062
    CMP16 RP0,RP1
    BEQ L_77
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_79
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI R0,0
    ANDI R1,1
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
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_78
L_77:
    LDI16 RP0,1
L_78:
    OR R0,R1
    BNE +3
    JMP L_75
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0014
    CALL __mul
    STXI16 [RP3+8],RP0
    LD R0,[c_6F776E6564]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+0]
    LDI R3,0
    ANDI R2,15
    BEQ L_87
L_86:
    SHL R0
    RCL R1
    DEC R2
    BNE L_86
L_87:
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_84
; relaxed conditional jump
    LD16 RP0,[c_77616C6C6574]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHS +4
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
    BEQ L_82
; relaxed conditional jump
    LD16 RP0,[c_77616C6C6574]
    LDXI16 RP1,[RP3+8]
    SUB16 RP0,RP1
    ST16 [c_77616C6C6574+0],RP0
    LD R0,[c_6F776E6564]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+0]
    LDI R3,0
    ANDI R2,15
    BEQ L_90
L_89:
    SHL R0
    RCL R1
    DEC R2
    BNE L_89
L_90:
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    ST [c_6F776E6564+0],R0
    CALL c_736176655F676172616765
L_88:
L_82:
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
    JMP L_57
L_81:
L_75:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    BEQ L_95
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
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
    LDI16 RP0,1
L_96:
    OR R0,R1
    BNE L_93
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    BEQ L_97
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_98
L_97:
    LDI16 RP0,0
L_98:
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
    LD R0,[c_6F776E6564]
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDXI R2,[RP3+0]
    LDI R3,0
    ANDI R2,15
    BEQ L_103
L_102:
    SHL R0
    RCL R1
    DEC R2
    BNE L_102
L_103:
    MOV16 RP1,RP0
    POP16 RP0
    AND R0,R2
    AND R1,R3
    OR R0,R1
    BEQ L_100
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    ST [c_76656869636C65+0],R0
    CALL c_76656869636C655F7365747570
    CALL c_736176655F676172616765
    LDI16 RP0,0
    JR L_21
L_104:
L_100:
L_99:
L_91:
    LDXI16 RP0,[RP3+4]
    STXI16 [RP3+6],RP0
L_58:
L_56:
    JMP L_55
L_57:
L_54:
L_34:
L_32:
    JMP L_31
L_33:
L_30:
L_23:
    LDI16 RP0,0
L_21:
    LDI16 RP1,12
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
str_0:
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32
    .byte 32,32,32,32,32,32,32,32,0
str_1:
    .byte 67,72,79,79,83,69,32,89,79,85,82,32,82,73,68,69
    .byte 0
str_2:
    .byte 74,69,69,80,0
str_3:
    .byte 68,85,78,69,32,66,85,71,71,89,0
str_4:
    .byte 77,79,78,83,84,69,82,32,84,82,85,67,75,0
str_5:
    .byte 84,82,65,67,84,79,82,0
str_6:
    .byte 83,80,79,82,84,83,32,67,65,82,0
str_7:
    .byte 79,87,78,69,68,0
str_8:
    .byte 50,48,32,67,79,73,78,83,0
str_9:
    .byte 52,48,32,67,79,73,78,83,0
str_10:
    .byte 54,48,32,67,79,73,78,83,0
str_11:
    .byte 56,48,32,67,79,73,78,83,0
str_12:
    .byte 87,32,83,32,83,69,76,69,67,84,32,32,66,32,66,85
    .byte 89,0
str_13:
    .byte 69,78,84,69,82,32,67,79,78,70,73,82,77,0
