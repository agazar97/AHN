; AHN-8 C relocatable module
.global c_636C6970
.global c_66696C6C
.extern c_7370616E5F7772697465
.extern c_637830
.extern c_637930
.extern c_637831
.extern c_637931
.section .bss
.section .text
__module_init:
    RET

c_636C6970:
; C gui.h:34  void clip(int16_t x,int16_t y,int16_t w,int16_t h);
    LDI16 RP1,8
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
; C ovl13_pixels.c:5  cx0=x<0?0:x;cy0=y<0?0:y;cx1=x+w>320?320:x+w;cy1=y+h>240?240:y+h;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_4
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_5
L_4:
    LDXI16 RP0,[RP3+0]
L_5:
    ST16 [c_637830+0],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    BGE L_6
; relaxed conditional jump
    LDI16 RP0,0x0000
    JR L_7
L_6:
    LDXI16 RP0,[RP3+2]
L_7:
    ST16 [c_637930+0],RP0
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    LDI16 RP1,0x0140
    CMP16 RP0,RP1
    BLE L_8
; relaxed conditional jump
    LDI16 RP0,0x0140
    JR L_9
L_8:
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
L_9:
    ST16 [c_637831+0],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    LDI16 RP1,0x00F0
    CMP16 RP0,RP1
    BLE L_10
; relaxed conditional jump
    LDI16 RP0,0x00F0
    JR L_11
L_10:
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
L_11:
    ST16 [c_637931+0],RP0
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_66696C6C:
; C gui.h:35  void fill(int16_t x,int16_t y,int16_t w,int16_t h,uint8_t c);
    LDI16 RP1,20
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
    STXI16 [RP3+4],RP0
    LDS16 RP0,[SP+4]
    STXI16 [RP3+6],RP0
    LDS16 RP0,[SP+2]
    STXI [RP3+8],R0
L_13:
L_15:
L_16:
L_17:
L_18:
L_19:
L_20:
; C ovl13_pixels.c:9  r=x+w;b=y+h;if(x<cx0)x=cx0;if(y<cy0)y=cy0;if(r>cx1)r=cx1;if(b>cy1)b=cy1;
    LDXI16 RP0,[RP3+0]
    LDXI16 RP1,[RP3+4]
    ADD16 RP0,RP1
    STXI16 [RP3+9],RP0
    LDXI16 RP0,[RP3+2]
    LDXI16 RP1,[RP3+6]
    ADD16 RP0,RP1
    STXI16 [RP3+11],RP0
    LDXI16 RP0,[RP3+0]
    LD16 RP1,[c_637830]
    CMP16 RP0,RP1
    BGE L_21
; relaxed conditional jump
    LD16 RP0,[c_637830]
    STXI16 [RP3+0],RP0
L_21:
    LDXI16 RP0,[RP3+2]
    LD16 RP1,[c_637930]
    CMP16 RP0,RP1
    BGE L_23
; relaxed conditional jump
    LD16 RP0,[c_637930]
    STXI16 [RP3+2],RP0
L_23:
    LDXI16 RP0,[RP3+9]
    LD16 RP1,[c_637831]
    CMP16 RP0,RP1
    BLE L_25
; relaxed conditional jump
    LD16 RP0,[c_637831]
    STXI16 [RP3+9],RP0
L_25:
    LDXI16 RP0,[RP3+11]
    LD16 RP1,[c_637931]
    CMP16 RP0,RP1
    BLE L_27
; relaxed conditional jump
    LD16 RP0,[c_637931]
    STXI16 [RP3+11],RP0
L_27:
; C ovl13_pixels.c:10  if(r<=x||b<=y)return;
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+0]
    CMP16 RP0,RP1
    BLE L_31
; relaxed conditional jump
    LDXI16 RP0,[RP3+11]
    LDXI16 RP1,[RP3+2]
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
    LDI16 RP0,1
L_32:
    OR R0,R1
    BEQ L_29
; relaxed conditional jump
    LDI16 RP0,0
    JMP L_12
L_29:
; C ovl13_pixels.c:12  v=c|(c<<4);n=(r-x)>>1;if(!n)return;pos=(uint16_t)y*160+(x>>1);INC=1;
    LDXI R0,[RP3+8]
    LDI R1,0
    PUSH16 RP0
    LDXI R0,[RP3+8]
    LDI R1,0
    LDI R2,4
L_33:
    SHL R0
    RCL R1
    DEC R2
    BNE L_33
    MOV16 RP1,RP0
    POP16 RP0
    OR R0,R2
    OR R1,R3
    LDI R1,0
    STXI [RP3+19],R0
    LDXI16 RP0,[RP3+9]
    LDXI16 RP1,[RP3+0]
    SUB16 RP0,RP1
    SAR R1
    RCR R0
    STXI16 [RP3+15],RP0
    LDXI16 RP0,[RP3+15]
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDI16 RP0,0
    JR L_12
L_34:
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x00A0
    CALL __mul
    PUSH16 RP0
    LDXI16 RP0,[RP3+0]
    SAR R1
    RCR R0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    STXI16 [RP3+17],RP0
    LDI16 RP0,0xF107
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C ovl13_pixels.c:13  for(j=y;j<b;j++){span_write(pos,n,v);pos+=160;}
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+13],RP0
L_37:
    LDXI16 RP0,[RP3+13]
    LDXI16 RP1,[RP3+11]
    CMP16 RP0,RP1
    BGE L_39
; relaxed conditional jump
    LDXI16 RP0,[RP3+17]
    PUSH16 RP0
    LDXI16 RP0,[RP3+15]
    PUSH16 RP0
    LDXI R0,[RP3+19]
    LDI R1,0
    PUSH16 RP0
    CALL c_7370616E5F7772697465
    ADJSP +6
    LDXI16 RP0,[RP3+17]
    LDI16 RP1,0x00A0
    ADD16 RP0,RP1
    STXI16 [RP3+17],RP0
L_40:
L_38:
    LDXI16 RP0,[RP3+13]
    MOV16 RP2,RP0
    INC16 RP0
    STXI16 [RP3+13],RP0
    MOV16 RP0,RP2
    JR L_37
L_39:
L_36:
L_14:
    LDI16 RP0,0
L_12:
    LDI16 RP1,20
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
