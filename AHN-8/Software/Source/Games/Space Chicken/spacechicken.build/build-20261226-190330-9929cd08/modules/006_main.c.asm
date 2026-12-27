; AHN-8 C relocatable module
.extern c_61686E385F746578745F7265736574
.extern c_61686E385F706164
.extern c_61686E385F636F6E736F6C65325F6B6579
.extern c_67726170686963735F696E6974
.extern c_656666656374735F737061776E
.extern c_656666656374735F73746570
.extern c_67726170686963735F6C6576656C5F62616E6E6572
.extern c_67726170686963735F6672616D65
.extern c_67726170686963735F737461747573
.extern c_67726170686963735F6D657373616765
.extern c_67616D655F636C6F636B
.extern c_6D757369635F7469746C65
.extern c_67726170686963735F7469746C65
.extern c_6D757369635F73687574646F776E
.extern c_6D757369635F746F67676C65
.extern c_6D757369635F736678
.extern c_67616D655F6E6577
.extern c_67616D655F6C6576656C
.extern c_67616D655F73746570
.global c_67616D655F696E707574
.global c_6D61696E
.extern c_6C6576656C
.extern c_6D6F6465
.extern c_7469636B
.extern c_626F73735F78
.extern c_626F73735F79
.extern c_7472616E736974696F6E
.section .bss
.section .text
__module_init:
    RET

c_67616D655F696E707574:
; C game.h:50  uint16_t game_input(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C main.c:3  uint16_t p=ahn8_pad(0),k=ahn8_console_key(),r=0;
    LDI16 RP0,0x0000
    PUSH16 RP0
    CALL c_61686E385F706164
    ADJSP +2
    STXI16 [RP3+0],RP0
L_4:
    CALL c_61686E385F636F6E736F6C65325F6B6579
    STXI16 [RP3+2],RP0
L_5:
    LDI16 RP0,0x0000
    STXI16 [RP3+4],RP0
L_6:
; C main.c:4  if(p!=65535)r=p;
    LDXI16 RP0,[RP3+0]
    LDI16 RP1,0xFFFF
    CMP16 RP0,RP1
    BEQ L_7
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    STXI16 [RP3+4],RP0
L_7:
; C main.c:5  if(k==AHN8_KEY_LEFT||k=='a'||k=='A')r|=AHN8_PAD_LEFT;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0101
    CMP16 RP0,RP1
    BEQ L_13
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0061
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_14
L_13:
    LDI16 RP0,1
L_14:
    OR R0,R1
    BNE L_11
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_12
L_11:
    LDI16 RP0,1
L_12:
    OR R0,R1
    BEQ L_9
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ORI R0,64
    STXI16 [RP3+4],RP0
L_9:
; C main.c:6  if(k==AHN8_KEY_RIGHT||k=='d'||k=='D')r|=AHN8_PAD_RIGHT;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0102
    CMP16 RP0,RP1
    BEQ L_19
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0064
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_20
L_19:
    LDI16 RP0,1
L_20:
    OR R0,R1
    BNE L_17
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0044
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_18
L_17:
    LDI16 RP0,1
L_18:
    OR R0,R1
    BEQ L_15
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ORI R0,128
    STXI16 [RP3+4],RP0
L_15:
; C main.c:7  if(k==' '||k==10)r|=AHN8_PAD_A;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0020
    CMP16 RP0,RP1
    BEQ L_23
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
    JR L_24
L_23:
    LDI16 RP0,1
L_24:
    OR R0,R1
    BEQ L_21
; relaxed conditional jump
    LDXI16 RP0,[RP3+4]
    ORI R1,1
    STXI16 [RP3+4],RP0
L_21:
; C main.c:8  if(k=='m'||k=='M'){music_toggle();}
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x006D
    CMP16 RP0,RP1
    BEQ L_27
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x004D
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_28
L_27:
    LDI16 RP0,1
L_28:
    OR R0,R1
    BEQ L_25
; relaxed conditional jump
    CALL c_6D757369635F746F67676C65
L_29:
L_25:
; C main.c:9  if(k=='q'||k=='Q'||k==27)mode=3;
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0071
    CMP16 RP0,RP1
    BEQ L_34
; relaxed conditional jump
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x0051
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
    LDXI16 RP0,[RP3+2]
    LDI16 RP1,0x001B
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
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
    LDI16 RP0,0x0003
    LDI R1,0
    ST [c_6D6F6465+0],R0
L_30:
; C main.c:10  return r;
    LDXI16 RP0,[RP3+4]
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D61696E:
; C main.c:12  int main(void){
    LDI16 RP1,12
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_37:
L_39:
; C main.c:14  uint8_t shown=0,dead_wait=0,jingle=0,last,now,due;
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
L_40:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
L_41:
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_42:
L_43:
L_44:
L_45:
; C main.c:15  graphics_init();music_title();last=game_clock();
    CALL c_67726170686963735F696E6974
    CALL c_6D757369635F7469746C65
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+5],R0
; C main.c:16  mode=0;graphics_title(tick++);
    LDI16 RP0,0x0000
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LD16 RP0,[c_7469636B]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_7469636B+0],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    CALL c_67726170686963735F7469746C65
    ADJSP +2
; C main.c:17  while(mode==0){
    JR L_50
L_47:
; C main.c:18  now=game_clock();if(now==last)continue;last=now;
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDXI R2,[RP3+5]
    LDI R3,0
    CMP16 RP0,RP1
    BNE L_52
; relaxed conditional jump
    JR L_48
L_52:
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
; C main.c:19  input=game_input();
    CALL c_67616D655F696E707574
    STXI16 [RP3+0],RP0
; C main.c:20  if(mode==3)break;
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_54
; relaxed conditional jump
    JR L_49
L_54:
; C main.c:21  if(input&AHN8_PAD_A){mode=1;break;}
    LDXI16 RP0,[RP3+0]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_56
; relaxed conditional jump
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D6F6465+0],R0
    JR L_49
L_58:
L_56:
; C main.c:22  graphics_title(tick++);
    LD16 RP0,[c_7469636B]
    MOV16 RP2,RP0
    INC16 RP0
    ST16 [c_7469636B+0],RP0
    MOV16 RP0,RP2
    PUSH16 RP0
    CALL c_67726170686963735F7469746C65
    ADJSP +2
L_51:
L_48:
L_50:
; C main.c:17  while(mode==0){
    LD R0,[c_6D6F6465]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_47
L_49:
L_46:
; C main.c:24  if(mode!=3){music_shutdown();graphics_init();game_new();}
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ L_59
; relaxed conditional jump
    CALL c_6D757369635F73687574646F776E
    CALL c_67726170686963735F696E6974
    CALL c_67616D655F6E6577
L_61:
L_59:
; C main.c:25  last=game_clock();
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+5],R0
; C main.c:26  while(mode!=3){
    JMP L_66
L_63:
; C main.c:27  now=game_clock();due=(uint8_t)(now-last);if(!due)continue;
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+6],R0
    LDXI R0,[RP3+6]
    LDI R1,0
    LDXI R2,[RP3+5]
    LDI R3,0
    SUB16 RP0,RP1
    LDI R1,0
    LDI R1,0
    STXI [RP3+7],R0
    LDXI R0,[RP3+7]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_68
; relaxed conditional jump
    JMP L_64
L_68:
; C main.c:28  last=now;if(due>3)due=3;
    LDXI R0,[RP3+6]
    LDI R1,0
    LDI R1,0
    STXI [RP3+5],R0
    LDXI R0,[RP3+7]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BLE L_70
; relaxed conditional jump
    LDI16 RP0,0x0003
    LDI R1,0
    STXI [RP3+7],R0
L_70:
; C main.c:29  input=game_input();if(mode==3)break;
    CALL c_67616D655F696E707574
    STXI16 [RP3+0],RP0
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BNE L_72
; relaxed conditional jump
    JMP L_65
L_72:
; C main.c:30  while(due--){
    JMP L_78
L_75:
; C main.c:31  if(mode==5){
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0005
    CMP16 RP0,RP1
    BEQ +3
    JMP L_80
; C main.c:32  if(!shown){graphics_frame();graphics_status();graphics_message("YOU WIN!","PRESS FIRE TO RESTART");shown=1;}
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_83
; relaxed conditional jump
    CALL c_67726170686963735F6672616D65
    CALL c_67726170686963735F737461747573
    LDI16 RP0,str_0
    PUSH16 RP0
    LDI16 RP0,str_1
    PUSH16 RP0
    CALL c_67726170686963735F6D657373616765
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
L_85:
L_83:
; C main.c:33  if(input&AHN8_PAD_A){ahn8_text_reset();graphics_init();game_new();shown=0;dead_wait=0;jingle=0;last=game_clock();break;}
    LDXI16 RP0,[RP3+0]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    BEQ L_86
; relaxed conditional jump
    CALL c_61686E385F746578745F7265736574
    CALL c_67726170686963735F696E6974
    CALL c_67616D655F6E6577
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_77
L_88:
L_86:
L_82:
    JMP L_81
L_80:
; C main.c:34  }else if(mode==6){
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0006
    CMP16 RP0,RP1
    BEQ +3
    JMP L_89
; C main.c:35  effects_step();if(transition){transition--;
    CALL c_656666656374735F73746570
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    OR R0,R1
    BNE +3
    JMP L_92
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
    MOV16 RP0,RP2
; C main.c:36  if((transition%10)==0){effects_spawn(boss_x+(transition&16),boss_y+(transition&8),1);music_sfx(11);}
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    LDI16 RP1,0x000A
    CALL __sdiv
    MOV16 RP0,RP2
    OR R0,R1
    BNE L_95
; relaxed conditional jump
    LD16 RP0,[c_626F73735F78]
    PUSH16 RP0
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    ANDI R0,16
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LD16 RP0,[c_626F73735F79]
    PUSH16 RP0
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    ANDI R0,8
    LDI R1,0
    MOV16 RP1,RP0
    POP16 RP0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL c_656666656374735F737061776E
    ADJSP +6
    LDI16 RP0,0x000B
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_97:
L_95:
L_94:
    JR L_93
L_92:
; C main.c:37  }else if(level<25){mode=4;transition=30;last=game_clock();break;}
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0019
    CMP16 RP0,RP1
    BGE L_98
; relaxed conditional jump
    LDI16 RP0,0x0004
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LDI16 RP0,0x001E
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_77
L_100:
    JR L_99
L_98:
; C main.c:38  else{mode=5;shown=0;graphics_frame();graphics_status();graphics_message("YOU WIN!","PRESS FIRE TO RESTART");shown=1;}
    LDI16 RP0,0x0005
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    CALL c_67726170686963735F6672616D65
    CALL c_67726170686963735F737461747573
    LDI16 RP0,str_2
    PUSH16 RP0
    LDI16 RP0,str_3
    PUSH16 RP0
    CALL c_67726170686963735F6D657373616765
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
L_101:
L_99:
L_93:
L_91:
    JMP L_90
L_89:
; C main.c:39  }else if(mode==2){
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0002
    CMP16 RP0,RP1
    BEQ +3
    JMP L_102
; C main.c:40  if(dead_wait<30){effects_step();
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x001E
    CMP16 RP0,RP1
    BGE L_105
; relaxed conditional jump
    CALL c_656666656374735F73746570
; C main.c:41  if(dead_wait==8)music_sfx(8);if(dead_wait==16)music_sfx(9);if(dead_wait==24)music_sfx(10);dead_wait++;}
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0008
    CMP16 RP0,RP1
    BNE L_108
; relaxed conditional jump
    LDI16 RP0,0x0008
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_108:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0010
    CMP16 RP0,RP1
    BNE L_110
; relaxed conditional jump
    LDI16 RP0,0x0009
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_110:
    LDXI R0,[RP3+3]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BNE L_112
; relaxed conditional jump
    LDI16 RP0,0x000A
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_112:
    LDXI R0,[RP3+3]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+3],R0
    MOV16 RP0,RP2
L_107:
    JR L_106
L_105:
; C main.c:42  else if(!shown){graphics_frame();graphics_status();graphics_message("GAME OVER","PRESS FIRE TO RESTART");shown=1;}
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_114
; relaxed conditional jump
    CALL c_67726170686963735F6672616D65
    CALL c_67726170686963735F737461747573
    LDI16 RP0,str_4
    PUSH16 RP0
    LDI16 RP0,str_5
    PUSH16 RP0
    CALL c_67726170686963735F6D657373616765
    ADJSP +4
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+2],R0
L_116:
L_114:
L_106:
; C main.c:43  if(shown&&(input&AHN8_PAD_A)){ahn8_text_reset();graphics_init();game_new();shown=0;dead_wait=0;jingle=0;last=game_clock(
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    BEQ L_119
; relaxed conditional jump
    LDXI16 RP0,[RP3+0]
    LDI R0,0
    ANDI R1,1
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_120
L_119:
    LDI16 RP0,0
L_120:
    OR R0,R1
    BEQ L_117
; relaxed conditional jump
    CALL c_61686E385F746578745F7265736574
    CALL c_67726170686963735F696E6974
    CALL c_67616D655F6E6577
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+2],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+3],R0
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_77
L_121:
L_117:
L_104:
    JMP L_103
L_102:
; C main.c:44  }else if(mode==4){
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0004
    CMP16 RP0,RP1
    BEQ +3
    JMP L_122
; C main.c:45  effects_step();if(transition)transition--;
    CALL c_656666656374735F73746570
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    OR R0,R1
    BEQ L_125
; relaxed conditional jump
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    ST [c_7472616E736974696F6E+0],R0
    MOV16 RP0,RP2
L_125:
; C main.c:46  if(!transition){if(level<99)level++;game_level();mode=1;music_sfx(5);jingle=1;last=game_clock();break;}
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_127
; relaxed conditional jump
    LD R0,[c_6C6576656C]
    LDI R1,0
    LDI16 RP1,0x0063
    CMP16 RP0,RP1
    BGE L_130
; relaxed conditional jump
    LD R0,[c_6C6576656C]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    ST [c_6C6576656C+0],R0
    MOV16 RP0,RP2
L_130:
    CALL c_67616D655F6C6576656C
    LDI16 RP0,0x0001
    LDI R1,0
    ST [c_6D6F6465+0],R0
    LDI16 RP0,0x0005
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
    LDI16 RP0,0x0001
    LDI R1,0
    STXI [RP3+4],R0
    CALL c_67616D655F636C6F636B
    LDI R1,0
    STXI [RP3+5],R0
    JMP L_77
L_129:
L_127:
L_124:
    JMP L_123
L_122:
; C main.c:48  if(jingle&&transition==65)music_sfx(6);
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BEQ L_135
; relaxed conditional jump
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    LDI16 RP1,0x0041
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_136
L_135:
    LDI16 RP0,0
L_136:
    OR R0,R1
    BEQ L_133
; relaxed conditional jump
    LDI16 RP0,0x0006
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
L_133:
; C main.c:49  if(jingle&&transition==55){music_sfx(7);jingle=0;}
    LDXI R0,[RP3+4]
    LDI R1,0
    OR R0,R1
    BEQ L_139
; relaxed conditional jump
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    LDI16 RP1,0x0037
    CMP16 RP0,RP1
    LDI16 RP0,1
    BEQ +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_140
L_139:
    LDI16 RP0,0
L_140:
    OR R0,R1
    BEQ L_137
; relaxed conditional jump
    LDI16 RP0,0x0007
    LDI R1,0
    PUSH16 RP0
    CALL c_6D757369635F736678
    ADJSP +2
    LDI16 RP0,0x0000
    LDI R1,0
    STXI [RP3+4],R0
L_141:
L_137:
; C main.c:50  game_step(input);
    LDXI16 RP0,[RP3+0]
    PUSH16 RP0
    CALL c_67616D655F73746570
    ADJSP +2
L_132:
L_123:
L_103:
L_90:
L_81:
L_79:
L_76:
L_78:
; C main.c:30  while(due--){
    LDXI R0,[RP3+7]
    LDI R1,0
    MOV16 RP2,RP0
    DEC16 RP0
    LDI R1,0
    STXI [RP3+7],R0
    MOV16 RP0,RP2
    OR R0,R1
    BEQ +3
    JMP L_75
L_77:
L_74:
; C main.c:53  if(!shown){graphics_frame();graphics_status();graphics_level_banner(mode==1&&transition!=0);}
    LDXI R0,[RP3+2]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    OR R0,R1
    BEQ L_142
; relaxed conditional jump
    CALL c_67726170686963735F6672616D65
    CALL c_67726170686963735F737461747573
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0001
    CMP16 RP0,RP1
    BNE L_145
; relaxed conditional jump
    LD R0,[c_7472616E736974696F6E]
    LDI R1,0
    LDI16 RP1,0x0000
    CMP16 RP0,RP1
    LDI16 RP0,1
    BNE +4
    LDI16 RP0,0
    OR R0,R1
    LDI16 RP0,0
    BEQ +2
    INC16 RP0
    JR L_146
L_145:
    LDI16 RP0,0
L_146:
    LDI R1,0
    PUSH16 RP0
    CALL c_67726170686963735F6C6576656C5F62616E6E6572
    ADJSP +2
L_144:
L_142:
L_67:
L_64:
L_66:
; C main.c:26  while(mode!=3){
    LD R0,[c_6D6F6465]
    LDI R1,0
    LDI16 RP1,0x0003
    CMP16 RP0,RP1
    BEQ +3
    JMP L_63
L_65:
L_62:
; C main.c:55  music_shutdown();ahn8_text_reset();return 0;
    CALL c_6D757369635F73687574646F776E
    CALL c_61686E385F746578745F7265736574
    LDI16 RP0,0x0000
    JR L_36
L_38:
    LDI16 RP0,0
L_36:
    LDI16 RP1,12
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
    .byte 89,79,85,32,87,73,78,33,0
str_1:
    .byte 80,82,69,83,83,32,70,73,82,69,32,84,79,32,82,69
    .byte 83,84,65,82,84,0
str_2:
    .byte 89,79,85,32,87,73,78,33,0
str_3:
    .byte 80,82,69,83,83,32,70,73,82,69,32,84,79,32,82,69
    .byte 83,84,65,82,84,0
str_4:
    .byte 71,65,77,69,32,79,86,69,82,0
str_5:
    .byte 80,82,69,83,83,32,70,73,82,69,32,84,79,32,82,69
    .byte 83,84,65,82,84,0
