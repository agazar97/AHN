; AHN-8 C relocatable module
.extern c_737072697465
.global c_6465627269735F7265736574
.global c_6275727374
.global c_6465627269735F7469636B
.extern c_6578
.extern c_6579
.extern c_657678
.extern c_657679
.extern c_6C696665
.extern c_6D6174657269616C
.extern c_637572736F72
.section .bss
.section .text
__module_init:
    RET

c_6465627269735F7265736574:
; C game.h:15  void debris_reset(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
L_4:
; C ovl12_debris.c:5  void debris_reset(void){uint8_t i;cursor=0;for(i=0;i<D;i++)life[i]=0;}
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_637572736F72+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_6:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BGE L_8
; relaxed conditional jump
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_7:
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JR L_6
L_8:
L_5:
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6275727374:
; C game.h:16  void burst(int x,int y,uint8_t k);
    LDI16 RP1,10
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
L_10:
L_12:
L_13:
; C ovl12_debris.c:6  void burst(int x,int y,uint8_t k){uint8_t j,i;for(j=0;j<4;j++){i=cursor;cursor=(cursor+1)&15;ex[i]=x*16;ey[i]=y*16;evx[i
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+5],R0
L_15:
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BLT +3
    JMP L_17
    LD R0,[c_637572736F72]
    LDI R1,0
    LDI R1,0
    STXI [RP3+6],R0
    LD R0,[c_637572736F72]
    LDI R1,0
    INC16 RP0
    ANDI R0,15
    LDI R1,0
    LDI R1,0
    ST [c_637572736F72+0],R0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    LDI R2,4
L_19:
    SHL R0
    RCL R1
    DEC R2
    BNE L_19
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    LDI R2,4
L_20:
    SHL R0
    RCL R1
    DEC R2
    BNE L_20
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_657678
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    LDI16 RP1,0x0012
    CALL __mul
    LDI16 RP1,0x001B
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_657679
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0xFFE8
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    ANDI R0,1
    LDI R1,0
    LDI16 RP1,0x000F
    CALL __mul
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0012
    PUSH16 RP0
    LDXI R0,[RP3+5]
    LDI R1,0
    SHL R0
    RCL R1
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6D6174657269616C
    LDXI R2,[RP3+6]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+4]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_18:
L_16:
    LDXI R0,[RP3+5]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+5],R0
    MOV16 RP0,RP2
    JMP L_15
L_17:
L_14:
L_11:
    LDI16 RP0,0
L_9:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET

c_6465627269735F7469636B:
; C game.h:17  void debris_tick(void);
    LDI16 RP1,18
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
; C ovl12_debris.c:7  void debris_tick(void){uint8_t i,pat;int16_t x,y;for(i=0;i<D;i++)if(life[i]){ex[i]+=evx[i];ey[i]+=evy[i];evy[i]+=4;x=ex[
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_29:
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BLT +3
    JMP L_31
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_32
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_657678
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_657679
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_657679
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_6578
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI R2,4
L_35:
    SAR R1
    RCR R0
    DEC R2
    BNE L_35
    STXI16 [RP3+2],RP0
    LDI16 RP0,c_6579
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI R2,4
L_36:
    SAR R1
    RCR R0
    DEC R2
    BNE L_36
    STXI16 [RP3+4],RP0
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDX R0,[RP0]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    MOV16 RP0,RP2
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLT L_41
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0137
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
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
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x00CF
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGT +4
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
    BEQ L_37
; relaxed conditional jump
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_37:
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE L_45
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLT +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_46
L_45:
    LDI16 RP0,1
L_46:
    OR R0,R1
    BEQ L_43
; relaxed conditional jump
    LDI16 RP0,0x0022
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0000
    PUSH16 RP0
    LDI16 RP0,0x0012
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL c_737072697465
    ADJSP +12
    JMP L_44
L_43:
    LDI16 RP0,0x0012
    PUSH16 RP0
    LDI16 RP0,c_6C696665
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    SAR R1
    RCR R0
    SAR R1
    RCR R0
    ANDI R0,1
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+1],R0
    LDI16 RP0,c_6D6174657269616C
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_48
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    INC16 RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
L_48:
    LDI16 RP0,c_6D6174657269616C
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BNE L_50
; relaxed conditional jump
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    LDI R1,0
    STXI [RP3+1],R0
L_50:
    LDI16 RP0,0x0022
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP0,RP1
    LDI R1,0
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDXI16 RP0,[RP3+4]
    PUSH16 RP0
    LDXI R0,[RP3+1]
    LDI R1,0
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
L_47:
L_44:
L_34:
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
L_23:
    LDI16 RP0,0
L_21:
    LDI16 RP1,18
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
