; =====================================================================
; NEON ORBIT — original AHN-8 audiovisual demo for Studio v2.0.0-alpha.3
; Computer profile only. Open Video AND Audio, enable audio, Full speed.
; VDP: 320x240 tilemap, 16-color RGB444 palette, four hardware sprites.
; APU: five 2-operator FM voices + noise; 64 musical eighth-notes.
; VBlank synchronizes sprite updates and music at ~120 BPM.
; No host-side graphics/audio, external data files or new CPU opcodes.
; =====================================================================

.equ VCTRL,      0xF100
.equ VSTATUS,    0xF101
.equ VRAML,      0xF104
.equ VRAMH,      0xF105
.equ VRAMDATA,   0xF106
.equ VRAMINC,    0xF107
.equ PALLO,      0xF110
.equ PALHI,      0xF111
.equ PALDATA,    0xF112
.equ ACTRL,      0xF200
.equ MASTER,     0xF201
.equ VOICE,      0xF202
.equ PITCHLO,    0xF210
.equ PITCHMID,   0xF211
.equ PITCHHI,    0xF212
.equ COMMAND,    0xF213
.equ PATCHBASE,  0xF214
.equ NCOMMAND,   0xF237

; Fixed RAM; reset reconstructs every variable.
.equ STEP,       0x8000
.equ LEFT,       0x8001
.equ SCOREPTR,   0x8002
.equ ORBITPTR,   0x8004
.equ ORBITFRAME, 0x8006
.equ TAIL,       0x8007

.org 0
.word start
.org 0x1000

start:
    CALL init_video
    CALL init_audio
    LDI16 RP0,score_data
    ST16 [SCOREPTR],RP0
    LDI16 RP0,orbit_data
    ST16 [ORBITPTR],RP0
    LDI R6,0
    ST [STEP],R6
    ST [ORBITFRAME],R6
    LDI R6,5
    ST [VCTRL],R6       ; tile display + sprites
    CALL vblank
    CALL vblank          ; show a fully initialized frame before first note

; --- Main sequencer: 15 VBlanks per eighth-note, 64 steps ----------------
next_step:
    CALL play_step
    CALL playhead
    LD R6,[STEP]
    ANDI R6,3
    BNE no_accent
    CALL pulse_on
no_accent:
    LDI R6,15
    ST [LEFT],R6
frame_loop:
    CALL vblank
    CALL animate
    LD R6,[LEFT]
    DEC R6
    ST [LEFT],R6
    LDI R3,10
    CMP R6,R3
    BNE no_pulse_end
    CALL pulse_off
no_pulse_end:
    LD R6,[LEFT]
    LDI R3,5
    CMP R6,R3
    BNE no_note_end
    CALL release_short   ; bass, lead + percussion release at frame 10
no_note_end:
    LD R6,[LEFT]
    TEST R6,R6
    BNE frame_loop
    LD R6,[STEP]
    INC R6
    ST [STEP],R6
    LDI R3,64
    CMP R6,R3
    BNE next_step

; Fade the pad, animate through the release tail, then halt cleanly.
    LDI R7,0
    LDI R6,4
    CALL command_all
    LDI R6,24
    ST [TAIL],R6
tail_loop:
    CALL vblank
    CALL animate
    LD R6,[TAIL]
    DEC R6
    ST [TAIL],R6
    BNE tail_loop
    LDI R7,0
    LDI R6,8
    CALL command_all
    CALL vblank
    LDI16 RP0,0
    HALT

; --- Video initialisation ----------------------------------------------
init_video:
    LDI R6,0
    ST [VCTRL],R6
    ST [PALLO],R6
    ST [PALHI],R6
    LDI16 RP0,palette_data
    LDI16 RP1,32
palette_loop:
    LDX R6,[RP0]
    ST [PALDATA],R6
    INC16 RP0
    DEC16 RP1
    BNE palette_loop
    LDI R6,1
    ST [VRAMINC],R6
    LDI R6,0
    ST [VRAML],R6
    LDI R6,0x96
    ST [VRAMH],R6
    LDI16 RP0,tile_data
    LDI16 RP1,TILE_BYTES
    CALL upload

    ; Copy 40 visible tile entries per row; the hardware stride is 64.
    LDI16 RP0,map_data
    LDI16 RP2,0xD600
    LDI R7,30
map_row:
    ST [VRAML],R4
    ST [VRAMH],R5
    LDI16 RP1,80
    CALL upload
    LDI16 RP1,128
    ADD16 RP2,RP1
    DEC R7
    BNE map_row

    ; Clear all descriptors first: a warm reset may preserve old VRAM.
    LDI R6,0
    ST [VRAML],R6
    LDI R6,0xF6
    ST [VRAMH],R6
    LDI16 RP1,512
    LDI R6,0
clear_sprites:
    ST [VRAMDATA],R6
    DEC16 RP1
    BNE clear_sprites
    ST [VRAML],R6
    LDI R6,0xF6
    ST [VRAMH],R6
    LDI16 RP0,sprite_data
    LDI16 RP1,32
    CALL upload
    RET

; RP0=ROM source, RP1=number of bytes, VRAM address already selected.
upload:
    LDX R6,[RP0]
    ST [VRAMDATA],R6
    INC16 RP0
    DEC16 RP1
    BNE upload
    RET

; Full edge wait: don't count the same VBlank twice.
vblank:
wait_clear:
    LD R6,[VSTATUS]
    ANDI R6,1
    BNE wait_clear
wait_set:
    LD R6,[VSTATUS]
    ANDI R6,1
    BEQ wait_set
    RET

; --- Hardware sprites ---------------------------------------------------
; A 240-entry position table contains X/Y bytes for each of three sprites.
; Only their first four descriptor bytes change. No full-screen redraw.
animate:
    LD16 RP0,[ORBITPTR]
    LDI R4,0
    LDI R3,3
orbit_sprite:
    ST [VRAML],R4
    LDI R6,0xF6
    ST [VRAMH],R6
    LDX R6,[RP0]
    ST [VRAMDATA],R6
    LDI R6,0
    ST [VRAMDATA],R6
    INC16 RP0
    LDX R6,[RP0]
    ST [VRAMDATA],R6
    LDI R6,0
    ST [VRAMDATA],R6
    INC16 RP0
    ADDI R4,8
    DEC R3
    BNE orbit_sprite
    LD R6,[ORBITFRAME]
    INC R6
    LDI R3,240
    CMP R6,R3
    BNE save_orbit
    LDI R6,0
    LDI16 RP0,orbit_data
save_orbit:
    ST [ORBITFRAME],R6
    ST16 [ORBITPTR],RP0
    RET

; Move sprite #3 to 65 + 12*(step mod 16).
playhead:
    LD R6,[STEP]
    ANDI R6,15
    MOV R1,R6
    SHL R6
    SHL R6
    SHL R1
    SHL R1
    SHL R1
    ADD R6,R1
    ADDI R6,65
    LDI R1,0x18
    ST [VRAML],R1
    LDI R1,0xF6
    ST [VRAMH],R1
    ST [VRAMDATA],R6
    RET

; Pulse the cyan palette entry on each quarter note. Also lights stars.
pulse_on:
    LDI R3,0x0F       ; white 0xFFF
    JR palette_pulse
pulse_off:
    LDI R3,0x05       ; cyan 0x5FF
palette_pulse:
    LDI R6,18
    ST [PALLO],R6
    LDI R6,0
    ST [PALHI],R6
    LDI R6,0xFF
    ST [PALDATA],R6
    ST [PALDATA],R3
    RET

; --- FM audio -----------------------------------------------------------
init_audio:
    LDI R6,1
    ST [ACTRL],R6
    LDI R6,255
    ST [MASTER],R6

    ; Every warm reset clears the APU. Configure five 15-register patches.
    ; Each row covers F214..F222: algorithm, volume, pan, ratio, depth,
    ; modulator level/ADSR, carrier level/ADSR.
    LDI16 RP0,patches
    LDI R7,0
patch_voice:
    ST [VOICE],R7
    LDI16 RP2,PATCHBASE
    LDI R3,15
patch_register:
    LDX R6,[RP0]
    STX [RP2],R6
    INC16 RP0
    INC16 RP2
    DEC R3
    BNE patch_register
    INC R7
    LDI R3,5
    CMP R7,R3
    BNE patch_voice

    ; Noise percussion: divisor, level, pan, A/D/S/R.
    LDI R6,2
    ST [0xF230],R6
    LDI R6,125
    ST [0xF231],R6
    LDI R6,156
    ST [0xF232],R6
    LDI R6,0
    ST [0xF233],R6
    LDI R6,6
    ST [0xF234],R6
    LDI R6,0
    ST [0xF235],R6
    LDI R6,2
    ST [0xF236],R6
    RET

; Each score row: 5 little-endian 24-bit pitch increments, then noise cmd.
; 0 increment means rest/hold: no commit or key-on.
play_step:
    LD16 RP0,[SCOREPTR]
    LDI R7,0
score_voice:
    ST [VOICE],R7
    LDX R6,[RP0]
    ST [PITCHLO],R6
    MOV R2,R6
    INC16 RP0
    LDX R6,[RP0]
    ST [PITCHMID],R6
    OR R2,R6
    INC16 RP0
    LDX R6,[RP0]
    ST [PITCHHI],R6
    OR R2,R6
    INC16 RP0
    TEST R2,R2
    BEQ no_key
    LDI R6,3
    ST [COMMAND],R6     ; commit 24-bit increment + key-on
no_key:
    INC R7
    LDI R3,5
    CMP R7,R3
    BNE score_voice
    LDX R6,[RP0]
    ST [NCOMMAND],R6
    INC16 RP0
    ST16 [SCOREPTR],RP0
    RET

release_short:
    LDI R6,0
    ST [VOICE],R6
    LDI R6,4
    ST [COMMAND],R6
    LDI R3,1
    ST [VOICE],R3
    ST [COMMAND],R6
    LDI R3,4
    ST [VOICE],R3
    ST [COMMAND],R6
    ST [NCOMMAND],R6
    RET

; Apply R6 command to voices R7..4 and noise. R6 is preserved.
command_all:
    ST [VOICE],R7
    ST [COMMAND],R6
    INC R7
    LDI R3,5
    CMP R7,R3
    BNE command_all
    ST [NCOMMAND],R6
    RET

patches:
    ; ALG,VOL,PAN,RATIO,DEPTH, MOD-L,A,D,S,R,  CAR-L,A,D,S,R
    .byte 0,255,110,16,94,  230,0,10,38,3,  255,0,12,100,6  ; bass
    .byte 0,219,180,32,49,  255,1,15,65,6,  255,1,20,100,10 ; lead
    .byte 0,118,65,48,20,   230,8,30,130,22,255,8,30,155,22 ; pad L
    .byte 0,103,205,32,16,  230,8,30,130,22,255,8,30,155,22 ; pad R
    .byte 0,250,128,16,110, 255,0,4,0,1,    255,0,9,0,2    ; kick

