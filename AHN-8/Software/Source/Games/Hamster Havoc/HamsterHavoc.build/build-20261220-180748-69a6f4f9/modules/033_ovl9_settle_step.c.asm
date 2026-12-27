; AHN-8 C relocatable module
.extern c_74696C655F6174
.extern c_736F756E64
.extern c_6275727374
.extern c_6F63637570696564
.extern c_64657374726F79
.global c_736574746C655F73746570
.extern c_6278
.extern c_6279
.extern c_6B696E64
.extern c_616C697665
.extern c_636F756E74
.extern c_666C69676874
.extern c_736574746C65
.extern c_707265766965775F6469727479
.extern c_66616C6C5F616765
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

c_736574746C655F73746570:
; C state.h:30  void settle_step(void);
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl9_settle_step.c:2  void settle_step(void){uint8_t i; if(flight||settle){uint8_t row,moved; moved=0;
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    BNE L_7
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_8
L_7:
    LDI16 RP0,1
L_8:
    OR R0,R1
    BNE +3
    JMP L_5
L_10:
L_11:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
; C ovl9_settle_step.c:3  for(row=24;row>3;row--){for(i=0;i<count;i++)if(alive[i]&&by[i]==row&&!occupied(bx[i],by[i]+1)){
    LDI16 RP0,0x0018
    LDI R1,0
    STXI [RP3+1],R0
L_13:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BGT +3
    JMP L_15
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_18:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_20
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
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
    JR L_26
L_25:
    LDI16 RP0,0
L_26:
    OR R0,R1
    BEQ L_23
; relaxed conditional jump
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_6F63637570696564
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_24
L_23:
    LDI16 RP0,0
L_24:
    OR R0,R1
    BNE +3
    JMP L_21
; C ovl9_settle_step.c:4  tile_at(bx[i],by[i],0);by[i]++;moved=1;fall_age[i]++;
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP2
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,c_66616C6C5F616765
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP2
; C ovl9_settle_step.c:5  if(kind[i]==5&&by[i]==25){destroy(i);}else tile_at(bx[i],by[i],kind[i]);
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_30
; relaxed conditional jump
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_31
L_30:
    LDI16 RP0,0
L_31:
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64657374726F79
    ADJSP +2
L_32:
    JR L_29
L_28:
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_74696C655F6174
    ADJSP +6
L_29:
L_27:
L_21:
L_19:
; C ovl9_settle_step.c:3  for(row=24;row>3;row--){for(i=0;i<count;i++)if(alive[i]&&by[i]==row&&!occupied(bx[i],by[i]+1)){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_18
L_20:
L_17:
L_16:
L_14:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
    JMP L_13
L_15:
L_12:
; C ovl9_settle_step.c:7  for(i=0;i<count;i++)if(alive[i]&&fall_age[i]&&(by[i]==25||occupied(bx[i],by[i]+1))){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_34:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_636F756E74]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_36
    LDI16 RP0,c_616C697665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BEQ L_41
; relaxed conditional jump
    LDI16 RP0,c_66616C6C5F616765
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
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
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    INC16 RP0
    LDI R1,0
    PUSH16 RP0
    CALL c_6F63637570696564
    ADJSP +4
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_44
L_43:
    LDI16 RP0,1
L_44:
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_40
L_39:
    LDI16 RP0,0
L_40:
    OR R0,R1
    BNE +3
    JMP L_37
; C ovl9_settle_step.c:8  if(fall_age[i]>=2){burst(bx[i]*8,by[i]*8,kind[i]);sound(2,3);if(kind[i]==24||(kind[i]==2&&fall_age[i]>=3)||kind[i]==25)d
    LDI16 RP0,c_66616C6C5F616765
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BGE +3
    JMP L_46
    LDI16 RP0,c_6278
    LDXI R2,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_6279
    LDXI R2,[RP3+0]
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
    PUSH16 RP0
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_6275727374
    ADJSP +6
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0003
    LDI R1,0
    PUSH16 RP0
    CALL c_736F756E64
    ADJSP +4
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BEQ L_53
; relaxed conditional jump
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BNE L_55
; relaxed conditional jump
    LDI16 RP0,c_66616C6C5F616765
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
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
    LDI16 RP0,c_6B696E64
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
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
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    PUSH16 RP0
    CALL c_64657374726F79
    ADJSP +2
L_49:
L_48:
L_46:
; C ovl9_settle_step.c:9  fall_age[i]=0;}
    LDI16 RP0,c_66616C6C5F616765
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_45:
L_37:
L_35:
; C ovl9_settle_step.c:7  for(i=0;i<count;i++)if(alive[i]&&fall_age[i]&&(by[i]==25||occupied(bx[i],by[i]+1))){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_34
L_36:
L_33:
; C ovl9_settle_step.c:10  if(!flight&&settle){if(moved)settle=12;else settle--;if(!settle)preview_dirty=1;}}
    LD R0,[c_666C69676874]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_59
; relaxed conditional jump
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_60
L_59:
    LDI16 RP0,0
L_60:
    OR R0,R1
    BEQ L_57
; relaxed conditional jump
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_62
; relaxed conditional jump
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_736574746C65+0],R0
    JR L_63
L_62:
    LD R0,[c_736574746C65]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_736574746C65+0],R0
    MOV16 RP0,RP2
L_63:
    LD R0,[c_736574746C65]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_64
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_707265766965775F6469727479+0],R0
L_64:
L_61:
L_57:
L_9:
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,12
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
