; AHN-8 C relocatable module
.global c_72657061696E74
.global c_666C7573685F64616D616765
.extern c_7061696E745F726567696F6E
.extern c_7178
.extern c_7179
.extern c_7172
.extern c_7162
.extern c_70656E64696E67
.extern c_64616D6167655F706173736573
.extern c_64616D6167655F726567696F6E73
.extern c_64616D6167655F66756C6C
.section .bss
.section .text
__module_init:
    RET

c_72657061696E74:
; C gui.h:45  void repaint(int16_t x,int16_t y,int16_t w,int16_t h);
    LDI16 RP1,14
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
L_2:
L_4:
L_5:
L_6:
L_7:
; C ovl27_queue.c:5  if(w<=0||h<=0)return;
    LDXI16 RP0,[RP3+4]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BLE L_10
; relaxed conditional jump
    LDXI16 RP0,[RP3+6]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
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
    LDI16 RP0,0
    JMP L_1
L_8:
; C ovl27_queue.c:6  r=x+w;b=y+h;if(x<0)x=0;if(y<0)y=0;if(r>320)r=320;if(b>240)b=240;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    STXI16 [RP3+10],RP0
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_12
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
L_12:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_14
; relaxed conditional jump
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
L_14:
    LDXI16 RP0,[RP3+8]
    LDI16 RP1,0x0140
    CMP16 RP0,RP1
    BLE L_16
; relaxed conditional jump
    LDI16 RP0,0x0140
    STXI16 [RP3+8],RP0
L_16:
    LDXI16 RP0,[RP3+10]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BLE L_18
; relaxed conditional jump
    LDI16 RP0,0x00F0
    STXI16 [RP3+10],RP0
L_18:
; C ovl27_queue.c:7  x=x&~1;r=(r+1)&~1;if(x>=r||y>=b)return;
    LDXI16 RP0,[RP3+0]
    ANDI R0,254
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+8]
    INC16 RP0
    ANDI R0,254
    STXI16 [RP3+8],RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    BGE L_22
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+10]
    CMP16 RP0,RP1
    LDI16 RP0,1
    BGE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_23
L_22:
    LDI16 RP0,1
L_23:
    OR R0,R1
    BEQ L_20
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_20:
; C ovl27_queue.c:9  i=0;while(i<pending){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
L_25:
    LDXI R0,[RP3+12]
    LDI R1,0
    LD R2,[c_70656E64696E67]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_27
; C ovl27_queue.c:10  if((x>=qx[i]&&r<=qr[i]&&y>=qy[i]&&b<=qb[i]))return;
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_7178
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BLT L_35
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,c_7172
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_36
L_35:
    LDI16 RP0,0
L_36:
    OR R0,R1
    BEQ L_33
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_34
L_33:
    LDI16 RP0,0
L_34:
    OR R0,R1
    BEQ L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,c_7162
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_32
L_31:
    LDI16 RP0,0
L_32:
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_1
L_29:
; C ovl27_queue.c:11  if((x<=qx[i]&&r>=qr[i]&&y<=qy[i]&&b>=qb[i])||
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_7178
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BGT L_47
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,c_7172
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_48
L_47:
    LDI16 RP0,0
L_48:
    OR R0,R1
    BEQ L_45
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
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
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,c_7162
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_44
L_43:
    LDI16 RP0,0
L_44:
    OR R0,R1
    BEQ +3
    JMP L_41
; C ovl27_queue.c:12  (x==qx[i]&&r==qr[i]&&y<=qb[i]&&b>=qy[i])||
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_7178
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_53
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,c_7172
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_54
L_53:
    LDI16 RP0,0
L_54:
    OR R0,R1
    BEQ L_51
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_7162
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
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
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_50
L_49:
    LDI16 RP0,0
L_50:
; C ovl27_queue.c:11  if((x<=qx[i]&&r>=qr[i]&&y<=qy[i]&&b>=qb[i])||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_42
L_41:
    LDI16 RP0,1
L_42:
; C ovl27_queue.c:12  (x==qx[i]&&r==qr[i]&&y<=qb[i]&&b>=qy[i])||
    OR R0,R1
    BEQ +3
    JMP L_39
; C ovl27_queue.c:13  (y==qy[i]&&b==qb[i]&&x<=qr[i]&&r>=qx[i])){
    LDXI16 RP0,[RP3+2]
    PUSH16 RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    BNE L_59
; relaxed conditional jump
    LDXI16 RP0,[RP3+10]
    PUSH16 RP0
    LDI16 RP0,c_7162
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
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
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    LDI16 RP0,c_7172
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BLE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_58
L_57:
    LDI16 RP0,0
L_58:
    OR R0,R1
    BEQ L_55
; relaxed conditional jump
    LDXI16 RP0,[RP3+8]
    PUSH16 RP0
    LDI16 RP0,c_7178
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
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
    JR L_56
L_55:
    LDI16 RP0,0
L_56:
; C ovl27_queue.c:12  (x==qx[i]&&r==qr[i]&&y<=qb[i]&&b>=qy[i])||
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_40
L_39:
    LDI16 RP0,1
L_40:
; C ovl27_queue.c:11  if((x<=qx[i]&&r>=qr[i]&&y<=qy[i]&&b>=qb[i])||
    OR R0,R1
    BNE +3
    JMP L_37
; C ovl27_queue.c:14  if(qx[i]<x)x=qx[i];if(qy[i]<y)y=qy[i];if(qr[i]>r)r=qr[i];if(qb[i]>b)b=qb[i];
    LDI16 RP0,c_7178
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BGE L_62
; relaxed conditional jump
    LDI16 RP0,c_7178
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+0],RP0
L_62:
    LDI16 RP0,c_7179
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+2]
    CMP16 RP0,RP1
    BGE L_64
; relaxed conditional jump
    LDI16 RP0,c_7179
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+2],RP0
L_64:
    LDI16 RP0,c_7172
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+8]
    CMP16 RP0,RP1
    BLE L_66
; relaxed conditional jump
    LDI16 RP0,c_7172
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+8],RP0
L_66:
    LDI16 RP0,c_7162
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDXI16 RP1,[RP3+10]
    CMP16 RP0,RP1
    BLE L_68
; relaxed conditional jump
    LDI16 RP0,c_7162
    LDXI R2,[RP3+12]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    STXI16 [RP3+10],RP0
L_68:
; C ovl27_queue.c:15  pending--;for(j=i;j<pending;j++){qx[j]=qx[j+1];qy[j]=qy[j+1];qr[j]=qr[j+1];qb[j]=qb[j+1];}i=0;
    LD R0,[c_70656E64696E67]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_70656E64696E67+0],R0
    MOV16 RP0,RP2
    LDXI R0,[RP3+12]
    LDI R1,0
    LDI R1,0
    STXI [RP3+13],R0
L_71:
    LDXI R0,[RP3+13]
    LDI R1,0
    LD R2,[c_70656E64696E67]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_73
    LDI16 RP0,c_7178
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7178
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7179
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_7172
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7172
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_7162
    LDXI R2,[RP3+13]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7162
    PUSH16 RP0
    LDXI R0,[RP3+13]
    LDI R1,0
    INC16 RP0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    POP16 RP1
    STX16 [RP1],RP0
L_74:
L_72:
    LDXI R0,[RP3+13]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+13],R0
    MOV16 RP0,RP2
    JMP L_71
L_73:
L_70:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+12],R0
L_61:
    JR L_38
L_37:
; C ovl27_queue.c:16  }else i++;
    LDXI R0,[RP3+12]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+12],R0
    MOV16 RP0,RP2
L_38:
L_28:
L_26:
; C ovl27_queue.c:9  i=0;while(i<pending){
    JMP L_25
L_27:
L_24:
; C ovl27_queue.c:18  if(pending==DAMAGE_MAX){pending=0;x=0;y=0;r=320;b=240;}
    LD R0,[c_70656E64696E67]
    LDI R1,0
    LDI16 RP1,0x000C
    CMP16 RP0,RP1
    BNE L_75
; relaxed conditional jump
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_70656E64696E67+0],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+0],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+2],RP0
    LDI16 RP0,0x0140
    STXI16 [RP3+8],RP0
    LDI16 RP0,0x00F0
    STXI16 [RP3+10],RP0
L_77:
L_75:
; C ovl27_queue.c:19  qx[pending]=x;qy[pending]=y;qr[pending]=r;qb[pending]=b;pending++;
    LDI16 RP0,c_7178
    LD R2,[c_70656E64696E67]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_7179
    LD R2,[c_70656E64696E67]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+2]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_7172
    LD R2,[c_70656E64696E67]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+8]
    POP16 RP1
    STX16 [RP1],RP0
    LDI16 RP0,c_7162
    LD R2,[c_70656E64696E67]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI16 RP0,[RP3+10]
    POP16 RP1
    STX16 [RP1],RP0
    LD R0,[c_70656E64696E67]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_70656E64696E67+0],R0
    MOV16 RP0,RP2
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET

c_666C7573685F64616D616765:
; C gui.h:47  void flush_damage(void);
    LDI16 RP1,14
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_79:
L_81:
; C ovl27_queue.c:22  uint8_t i;if(!pending)return;damage_passes++;
    LD R0,[c_70656E64696E67]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_82
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_78
L_82:
    LD16 RP0,[c_64616D6167655F706173736573]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_64616D6167655F706173736573+0],RP0
    MOV16 RP0,RP2
; C ovl27_queue.c:23  for(i=0;i<pending;i++){
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+0],R0
L_85:
    LDXI R0,[RP3+0]
    LDI R1,0
    LD R2,[c_70656E64696E67]
    LDI R3,0
    CMP16 RP0,RP1
    BLT +3
    JMP L_87
; C ovl27_queue.c:24  damage_regions++;if(qx[i]==0&&qy[i]==0&&qr[i]==320&&qb[i]==240)damage_full++;
    LD16 RP0,[c_64616D6167655F726567696F6E73]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_64616D6167655F726567696F6E73+0],RP0
    MOV16 RP0,RP2
    LDI16 RP0,c_7178
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    OR R0,R1
    BNE L_95
; relaxed conditional jump
    LDI16 RP0,c_7179
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0000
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
    LDI16 RP0,c_7172
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x0140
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
    LDI16 RP0,c_7162
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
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
    LD16 RP0,[c_64616D6167655F66756C6C]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_64616D6167655F66756C6C+0],RP0
    MOV16 RP0,RP2
L_89:
; C ovl27_queue.c:25  paint_region(qx[i],qy[i],qr[i]-qx[i],qb[i]-qy[i]);
    LDI16 RP0,c_7178
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_7172
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_7178
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,c_7162
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    PUSH16 RP0
    LDI16 RP0,c_7179
    LDXI R2,[RP3+0]
    LDI R3,0
    ADD16 RP1,RP1
    ADD16 RP0,RP1
    LDX16 RP0,[RP0]
    MOV16 RP1,RP0
    POP16 RP0
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_7061696E745F726567696F6E
    ADJSP +8
L_88:
L_86:
; C ovl27_queue.c:23  for(i=0;i<pending;i++){
    LDXI R0,[RP3+0]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+0],R0
    MOV16 RP0,RP2
    JMP L_85
L_87:
L_84:
; C ovl27_queue.c:27  pending=0;
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_70656E64696E67+0],R0
L_80:
    LDI16 RP0,0
L_78:
    LDI16 RP1,14
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
