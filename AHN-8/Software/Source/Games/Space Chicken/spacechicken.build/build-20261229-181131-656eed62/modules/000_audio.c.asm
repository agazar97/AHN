; AHN-8 C relocatable module
.extern c_61686E385F617564696F5F73746F70
.global c_67616D655F636C6F636B
.global c_6D757369635F696E6974
.global c_6D757369635F7469746C65
.global c_6D757369635F73687574646F776E
.global c_6D757369635F746F67676C65
.global c_6D757369635F736678
.extern c_617564696F5F6972715F7374617274
.extern c_617564696F5F6972715F73746F70
.extern c_6D757369635F656E61626C6564
.section .bss
g_audio_state_0:
.space 24
.section .text
__module_init:
    RET

c_67616D655F636C6F636B:
; C game.h:40  uint8_t game_clock(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_2:
; C audio.c:19  uint8_t game_clock(void){return audio_state[7];}
    LDI16 RP0,g_audio_state_0
    LDI16 RP1,0x0007
    ADD16 RP0,RP1
    LDX R0,[RP0]
    LDI R1,0
    LDI R1,0
    JR L_1
L_3:
    LDI16 RP0,0
L_1:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D757369635F696E6974:
; C game.h:41  void music_init(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_5:
; C audio.c:13  void music_init(void){music_start(0);}
    LDI16 RP0,0x0000
    LDI R1,0
    PUSH16 RP0
    CALL fn_music_start_80
    ADJSP +2
L_6:
    LDI16 RP0,0
L_4:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D757369635F7469746C65:
; C game.h:42  void music_title(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_8:
; C audio.c:14  void music_title(void){music_start(1);}
    LDI16 RP0,0x0001
    LDI R1,0
    PUSH16 RP0
    CALL fn_music_start_80
    ADJSP +2
L_9:
    LDI16 RP0,0
L_7:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D757369635F73687574646F776E:
; C game.h:44  void music_shutdown(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_11:
; C audio.c:15  void music_shutdown(void){audio_irq_stop();ahn8_audio_stop();}
    CALL c_617564696F5F6972715F73746F70
    CALL c_61686E385F617564696F5F73746F70
L_12:
    LDI16 RP0,0
L_10:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D757369635F746F67676C65:
; C game.h:45  void music_toggle(void);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
L_14:
; C audio.c:17  void music_toggle(void){music_enabled=!music_enabled;audio_state[1]=music_enabled;}
    LD R0,[c_6D757369635F656E61626C6564]
    LDI R1,0
    OR R0,R1
    LDI16 RP0,0
    BNE +2
    INC16 RP0
    LDI R1,0
    ST [c_6D757369635F656E61626C6564+0],R0
    LDI16 RP0,g_audio_state_0
    INC16 RP0
    PUSH16 RP0
    LD R0,[c_6D757369635F656E61626C6564]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_15:
    LDI16 RP0,0
L_13:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

c_6D757369635F736678:
; C game.h:46  void music_sfx(uint8_t kind);
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_17:
; C audio.c:16  void music_sfx(uint8_t kind){audio_state[0]=kind;}
    LDI16 RP0,g_audio_state_0
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_18:
    LDI16 RP0,0
L_16:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET

fn_music_start_80:
; C audio.c:6  static void music_start(uint8_t title){
    LDI16 RP1,8
    SUB16 RP3,RP1
    LDI16 RP1,0xA000
    CMP16 RP3,RP1
    BHS +3
    JMP __frame_fault
    LDS16 RP0,[SP+2]
    STXI [RP3+0],R0
L_20:
; C audio.c:7  audio_irq_stop();ahn8_audio_stop();
    CALL c_617564696F5F6972715F73746F70
    CALL c_61686E385F617564696F5F73746F70
; C audio.c:8  audio_state[0]=0;audio_state[1]=music_enabled;audio_state[2]=0;
    LDI16 RP0,g_audio_state_0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_audio_state_0
    INC16 RP0
    PUSH16 RP0
    LD R0,[c_6D757369635F656E61626C6564]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_audio_state_0
    INC16 RP0
    INC16 RP0
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
; C audio.c:9  audio_state[3]=0;audio_state[4]=0;audio_state[5]=title;audio_state[6]=0;
    LDI16 RP0,g_audio_state_0
    LDI16 RP1,0x0003
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_audio_state_0
    LDI16 RP1,0x0004
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_audio_state_0
    LDI16 RP1,0x0005
    ADD16 RP0,RP1
    PUSH16 RP0
    LDXI R0,[RP3+0]
    LDI R1,0
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
    LDI16 RP0,g_audio_state_0
    LDI16 RP1,0x0006
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_23:
; C audio.c:10  {uint8_t i;for(i=7;i<24;i++)audio_state[i]=0;}
    LDI16 RP0,0x0007
    LDI R1,0
    STXI [RP3+1],R0
    JR L_28
L_25:
    LDI16 RP0,g_audio_state_0
    LDXI R2,[RP3+1]
    LDI R3,0
    ADD16 RP0,RP1
    PUSH16 RP0
    LDI16 RP0,0x0000
    LDI R1,0
    POP16 RP1
    STX [RP1],R0
L_26:
    LDXI R0,[RP3+1]
    LDI R1,0
    MOV16 RP2,RP0
    INC16 RP0
    LDI R1,0
    STXI [RP3+1],R0
    MOV16 RP0,RP2
L_28:
    LDXI R0,[RP3+1]
    LDI R1,0
    LDI16 RP1,0x0018
    CMP16 RP0,RP1
    BLT L_25
; relaxed conditional jump
L_27:
L_24:
L_22:
; C audio.c:11  audio_irq_start(audio_state);
    LDI16 RP0,g_audio_state_0
    PUSH16 RP0
    CALL c_617564696F5F6972715F7374617274
    ADJSP +2
L_21:
    LDI16 RP0,0
L_19:
    LDI16 RP1,8
    ADD16 RP3,RP1
    RET
__frame_fault:
    HALT
    JR __frame_fault
