; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F706164
.extern c_61686E385F6D696C6C6973
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_6172745F696E6974
.extern c_7265736574
.extern c_70687973696373
.extern c_72656E646572
.extern c_617564696F5F696E6974
.extern c_617564696F5F757064617465
.extern c_617564696F5F73687574646F776E
.extern c_6974656D735F73746570
.extern c_676172616765
.extern c_6C6F61645F676172616765
.extern c_736176655F676172616765
.global c_6D61696E
.global c_78
.global c_79
.global c_7678
.global c_7679
.global c_74696C74
.global c_7370696E
.global c_72656172
.global c_66726F6E74
.global c_63616D657261
.global c_636F696E73
.global c_6675656C
.global c_62657374
.global c_64656164
.global c_7469636B
.global c_7570677261646573
.global c_77616C6C6574
.global c_6361706163697479
.global c_70616964
.extern c_66785F70656E64696E67
.section .bss
c_78:
.space 2
c_79:
.space 2
c_7678:
.space 2
c_7679:
.space 2
c_74696C74:
.space 2
c_7370696E:
.space 2
c_72656172:
.space 2
c_66726F6E74:
.space 2
c_63616D657261:
.space 2
c_636F696E73:
.space 2
c_6675656C:
.space 2
c_62657374:
.space 2
c_64656164:
.space 1
c_7469636B:
.space 1
c_7570677261646573:
.space 4
c_77616C6C6574:
.space 2
c_6361706163697479:
.space 2
c_70616964:
.space 1
.section .text
__module_init:
    RET

c_6D61696E:
; C main.c:10  int main(void){uint16_t p,k,last,t;uint8_t gas,brake,start;art_init();load_garage();garage();reset();audio_init();last=a
    LDI16 RP1,17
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
    CALL c_6172745F696E6974
    CALL c_6C6F61645F676172616765
    CALL c_676172616765
    CALL c_7265736574
    CALL c_617564696F5F696E6974
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
L_12:
    LDI16 RP0,0x0001
    OR R0,R1
    BNE +3
    JMP L_14
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE L_16
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_16:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    BEQ L_20
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,4
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_21
L_20:
    LDI16 RP0,1
L_21:
    OR R0,R1
    BEQ L_18
; relaxed conditional jump
    JMP L_14
L_18:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    BEQ L_24
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_25
L_24:
    LDI16 RP0,1
L_25:
    OR R0,R1
    BEQ L_22
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+8],R0
L_22:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    BEQ L_28
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_29
L_28:
    LDI16 RP0,1
L_29:
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDI R1,0
    STXI [RP3+9],R0
L_26:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000A
    CMP16 RP0,RP1
    BEQ L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x000D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_35
L_34:
    LDI16 RP0,1
L_35:
    OR R0,R1
    BNE L_32
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    ANDI R0,8
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_33
L_32:
    LDI16 RP0,1
L_33:
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+10],R0
L_30:
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+6],RP0
    LDXI16 RP0,[RP3+6]
    LDXI16 RP1,[RP3+4]
    SUB16 RP0,RP1
    LDI16 RP1,0x0021
    CMP16 RP0,RP1
    BHS L_36
; relaxed conditional jump
    JMP L_13
L_36:
    LDXI16 RP0,[RP3+6]
    STXI16 [RP3+4],RP0
    LD R0,[c_7469636B]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_7469636B+0],R0
    MOV16 RP0,RP2
    LD R0,[c_64656164]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_38
    LD R0,[c_70616964]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LD16 RP0,[c_77616C6C6574]
    PUSH16 RP0
    LDI16 RP0,0xEA60
    LD16 RP1,[c_636F696E73]
    SUB16 RP0,RP1
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BHS L_44
; relaxed conditional jump
    LD16 RP0,[c_77616C6C6574]
    LD16 RP1,[c_636F696E73]
    ADD16 RP0,RP1
    ST16 [c_77616C6C6574+0],RP0
L_44:
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_70616964+0],R0
    CALL c_736176655F676172616765
L_43:
L_41:
    LDXI R0,[RP3+10]
    LDI R1,0
    OR R0,R1
    BEQ L_46
; relaxed conditional jump
    CALL c_617564696F5F73687574646F776E
    CALL c_676172616765
    CALL c_7265736574
    CALL c_617564696F5F696E6974
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+8],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+9],R0
L_48:
L_46:
L_40:
    JMP L_39
L_38:
    LDXI R0,[RP3+8]
    LDI R1,0
    OR R0,R1
    BEQ L_50
; relaxed conditional jump
    LDXI R0,[RP3+8]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+8],R0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+0]
    ORI R0,128
    STXI16 [RP3+0],RP0
L_52:
L_50:
    LDXI R0,[RP3+9]
    LDI R1,0
    OR R0,R1
    BEQ L_53
; relaxed conditional jump
    LDXI R0,[RP3+9]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+9],R0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+0]
    ORI R0,64
    STXI16 [RP3+0],RP0
L_55:
L_53:
L_57:
L_58:
L_59:
    LD16 RP0,[c_636F696E73]
    STXI16 [RP3+11],RP0
    LD16 RP0,[c_6675656C]
    STXI16 [RP3+13],RP0
    LD16 RP0,[c_7679]
    STXI16 [RP3+15],RP0
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_70687973696373
    ADJSP +2
    LD R0,[c_64656164]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_60
; relaxed conditional jump
    CALL c_6974656D735F73746570
L_60:
    LD R0,[c_64656164]
    LDI R1,0
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDI16 RP0,0x0002
    LDI R1,0
    ST [c_66785F70656E64696E67+0],R0
    JMP L_63
L_62:
    LD16 RP0,[c_6675656C]
    LDXI16 RP1,[RP3+13]
    CMP16 RP0,RP1
    BLS L_64
; relaxed conditional jump
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_66785F70656E64696E67+0],R0
    JR L_65
L_64:
    LD16 RP0,[c_636F696E73]
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BLS L_66
; relaxed conditional jump
    LDI16 RP0,0x000F
    LDI R1,0
    ST [c_66785F70656E64696E67+0],R0
    JR L_67
L_66:
    LDXI16 RP0,[RP3+15]
    LDI16 RP1,0x0023
    CMP16 RP0,RP1
    BLE L_70
; relaxed conditional jump
    LD16 RP0,[c_72656172]
    OR R0,R1
    BNE L_72
; relaxed conditional jump
    LD16 RP0,[c_66726F6E74]
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_73
L_72:
    LDI16 RP0,1
L_73:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_71
L_70:
    LDI16 RP0,0
L_71:
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_66785F70656E64696E67+0],R0
L_68:
L_67:
L_65:
L_63:
L_56:
L_49:
L_39:
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_617564696F5F757064617465
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+10],R0
    CALL c_72656E646572
L_15:
L_13:
    JMP L_12
L_14:
L_11:
    CALL c_617564696F5F73687574646F776E
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,17
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
