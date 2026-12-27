; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F706164
.extern c_61686E385F6D696C6C6973
.extern c_61686E385F617564696F5F73746F70
.extern c_61686E385F766964656F5F6D6F6465
.extern c_726564726177
.extern c_666C7573685F64616D616765
.extern c_6F70656E5F77696E646F77
.extern c_636C69636B
.extern c_6B65795F6576656E74
.extern c_6465736B746F705F6B6579
.extern c_6D6F76655F706F696E746572
.extern c_696E69745F766964656F
.global c_6D61696E
.global c_77696E
.global c_6F72646572
.global c_636F756E74
.global c_616374697665
.global c_6D656E75
.global c_6D6F64616C
.global c_666F637573
.global c_6461726B
.global c_736F756E64
.global c_766F6C756D65
.global c_7363726F6C6C
.global c_65646974696E67
.global c_64726167
.global c_71756974
.global c_7265616479
.global c_7078
.global c_7079
.global c_6478
.global c_6479
.global c_6477
.global c_6468
.global c_6E616D65
.global c_6576656E745F73657269616C
.global c_7178
.global c_7179
.global c_7172
.global c_7162
.global c_70656E64696E67
.global c_64616D6167655F706173736573
.global c_64616D6167655F726567696F6E73
.global c_64616D6167655F66756C6C
.section .bss
c_77696E:
.space 152
c_6F72646572:
.space 8
c_636F756E74:
.space 1
c_616374697665:
.space 1
c_6D656E75:
.space 1
c_6D6F64616C:
.space 1
c_666F637573:
.space 1
c_6461726B:
.space 1
c_736F756E64:
.space 1
c_766F6C756D65:
.space 1
c_7363726F6C6C:
.space 1
c_65646974696E67:
.space 1
c_64726167:
.space 1
c_71756974:
.space 1
c_7265616479:
.space 1
c_7078:
.space 2
c_7079:
.space 2
c_6478:
.space 2
c_6479:
.space 2
c_6477:
.space 2
c_6468:
.space 2
c_6E616D65:
.space 16
c_6576656E745F73657269616C:
.space 2
c_7178:
.space 24
c_7179:
.space 24
c_7172:
.space 24
c_7162:
.space 24
c_70656E64696E67:
.space 1
c_64616D6167655F706173736573:
.space 2
c_64616D6167655F726567696F6E73:
.space 2
c_64616D6167655F66756C6C:
.space 2
.section .text
__module_init:
    RET

c_6D61696E:
; C main.c:10  int main(void){
    LDI16 RP1,10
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
; C main.c:11  uint16_t k,p,old,t;px=82;py=182;sound=1;volume=12;name[0]='A';name[1]='H';name[2]='N';name[3]='-';name[4]='8';name[5]=0;
    LDI16 RP0,0x0052
    ST16 [c_7078+0],RP0
    LDI16 RP0,0x00B6
    ST16 [c_7079+0],RP0
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_736F756E64+0],R0
    LDI16 RP0,0x000C
    LDI R1,0
    ST [c_766F6C756D65+0],R0
    LDI16 RP0,c_6E616D65
    PUSH16 RP0
    LDI16 RP0,0x0041
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0048
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x004E
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x002D
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0038
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,c_6E616D65
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,0x00FF
    LDI R1,0
    ST [c_616374697665+0],R0
; C main.c:12  init_video();open_window(WELCOME);open_window(DEMO);redraw();flush_damage();ahn8_video_mode(7);ready=1;old=0;t=0;
    CALL c_696E69745F766964656F
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    LDI16 RP0,0x0002
    LDI R1,0
    PUSH16 RP0
    CALL c_6F70656E5F77696E646F77
    ADJSP +2
    CALL c_726564726177
    CALL c_666C7573685F64616D616765
    LDI16 RP0,0x0007
    PUSH16 RP0
    CALL c_61686E385F766964656F5F6D6F6465
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_7265616479+0],R0
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
    LDI16 RP0,0x0000
    STXI16 [RP3+6],RP0
L_9:
; C main.c:13  while(!quit){
    LD R0,[c_71756974]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BNE +3
    JMP L_11
; C main.c:14  k=desktop_key();if(k){key_event(k);event_serial++;}
    CALL c_6465736B746F705F6B6579
    STXI16 [RP3+0],RP0
    LDXI16 RP0,[RP3+0]
    OR R0,R1
    BEQ L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_6B65795F6576656E74
    ADJSP +2
    LD16 RP0,[c_6576656E745F73657269616C]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_6576656E745F73657269616C+0],RP0
    MOV16 RP0,RP2
L_15:
L_13:
; C main.c:15  p=ahn8_pad(0);if(p!=65535){
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+2],RP0
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BNE +3
    JMP L_16
; C main.c:16  if((p&0xF0)&&((uint16_t)(ahn8_millis()-t)>70)){t=ahn8_millis();
    LDXI16 RP0,[RP3+2]
    ANDI R0,240
    LDI R1,0
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    CALL c_61686E385F6D696C6C6973
    LDXI16 RP1,[RP3+6]
    SUB16 RP0,RP1
    LDI16 RP1,0x0046
    CMP16 RP0,RP1
    LDI16 RP0,1
    BHI +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_22
L_21:
    LDI16 RP0,0
L_22:
    OR R0,R1
    BNE +3
    JMP L_19
    CALL c_61686E385F6D696C6C6973
    STXI16 [RP3+6],RP0
; C main.c:17  if(p&AHN8_PAD_LEFT)move_pointer(px-4,py);if(p&AHN8_PAD_RIGHT)move_pointer(px+4,py);
    LDXI16 RP0,[RP3+2]
    ANDI R0,64
    LDI R1,0
    OR R0,R1
    BEQ L_24
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_24:
    LDXI16 RP0,[RP3+2]
    ANDI R0,128
    LDI R1,0
    OR R0,R1
    BEQ L_26
; relaxed conditional jump
    LD16 RP0,[c_7078]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_7079]
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_26:
; C main.c:18  if(p&AHN8_PAD_UP)move_pointer(px,py-4);if(p&AHN8_PAD_DOWN)move_pointer(px,py+4);}
    LDXI16 RP0,[RP3+2]
    ANDI R0,16
    LDI R1,0
    OR R0,R1
    BEQ L_28
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    SUB16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_28:
    LDXI16 RP0,[RP3+2]
    ANDI R0,32
    LDI R1,0
    OR R0,R1
    BEQ L_30
; relaxed conditional jump
    LD16 RP0,[c_7078]
    PUSH16 RP0
    LD16 RP0,[c_7079]
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    CALL c_6D6F76655F706F696E746572
    ADJSP +4
L_30:
L_23:
L_19:
; C main.c:19  if((p&AHN8_PAD_A)&&!(old&AHN8_PAD_A)){click();event_serial++;}old=p;
    LDXI16 RP0,[RP3+2]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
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
    JR L_35
L_34:
    LDI16 RP0,0
L_35:
    OR R0,R1
    BEQ L_32
; relaxed conditional jump
    CALL c_636C69636B
    LD16 RP0,[c_6576656E745F73657269616C]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_6576656E745F73657269616C+0],RP0
    MOV16 RP0,RP2
L_36:
L_32:
    LDXI16 RP0,[RP3+2]
    STXI16 [RP3+4],RP0
L_18:
L_16:
; C main.c:21  if(pending)flush_damage();
    LD R0,[c_70656E64696E67]
    LDI R1,0
    OR R0,R1
    BEQ L_37
; relaxed conditional jump
    CALL c_666C7573685F64616D616765
L_37:
L_12:
L_10:
; C main.c:13  while(!quit){
    JMP L_9
L_11:
L_8:
; C main.c:23  ahn8_audio_stop();ahn8_text_reset();return 0;
    CALL c_61686E385F617564696F5F73746F70
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,10
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
