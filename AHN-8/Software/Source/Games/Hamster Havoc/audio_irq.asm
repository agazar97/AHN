.text
.global c_617564696F5F68616E646C65725F61646472657373
.extern c_66785F70656E64696E67
.extern c_6972715F646976
.extern c_6972715F62656174
.extern c_6972715F696E646578
.extern c_6972715F6761746530
.extern c_6972715F6761746531
.extern c_6972715F6761746532
c_617564696F5F68616E646C65725F61646472657373:
    LDI16 RP0,audio_irq
    RET
audio_irq:
    LDI R0,1
    ST [0xF316],R0
    LD R0,[c_6972715F6761746532]
    TEST R0,R0
    BEQ fx_check
    DEC R0
    ST [c_6972715F6761746532],R0
    BNE fx_check
    LDI R0,2
    ST [0xF202],R0
    LDI R0,4
    ST [0xF213],R0
fx_check:
    LD R2,[c_66785F70656E64696E67]
    TEST R2,R2
    BEQ music_div
    LDI R0,0
    ST [c_66785F70656E64696E67],R0
    LDI R0,2
    ST [0xF202],R0
    LDI R0,9
    ST [c_6972715F6761746532],R0
    CALL play_note
music_div:
    LD R0,[c_6972715F646976]
    INC R0
    LDI R1,3
    CMP R0,R1
    BEQ music_tick
    ST [c_6972715F646976],R0
    RET
music_tick:
    LDI R0,0
    ST [c_6972715F646976],R0
    LD R0,[c_6972715F6761746530]
    TEST R0,R0
    BEQ gate_done0
    DEC R0
    ST [c_6972715F6761746530],R0
    BNE gate_done0
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [0xF213],R0
gate_done0:
    LD R0,[c_6972715F6761746531]
    TEST R0,R0
    BEQ gate_done1
    DEC R0
    ST [c_6972715F6761746531],R0
    BNE gate_done1
    LDI R0,1
    ST [0xF202],R0
    LDI R0,4
    ST [0xF213],R0
gate_done1:
    LD R0,[c_6972715F62656174]
    TEST R0,R0
    BEQ new_beat
    DEC R0
    ST [c_6972715F62656174],R0
    RET
new_beat:
    LDI R0,5
    ST [c_6972715F62656174],R0
    LD R3,[c_6972715F696E646578]
    INC R3
    LDI R1,32
    CMP R3,R1
    BNE index_ok
    LDI R3,0
index_ok:
    ST [c_6972715F696E646578],R3
    LDI R1,1
    CMP R3,R1
    BNE step_next0
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,8
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,1
    CALL play_note
    RET
step_next0:
    LDI R1,2
    CMP R3,R1
    BNE step_next1
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,0
    CALL play_note
    RET
step_next1:
    LDI R1,3
    CMP R3,R1
    BNE step_next2
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,8
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,3
    CALL play_note
    RET
step_next2:
    LDI R1,4
    CMP R3,R1
    BNE step_next3
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,10
    CALL play_note
    RET
step_next3:
    LDI R1,5
    CMP R3,R1
    BNE step_next4
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,12
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,1
    CALL play_note
    RET
step_next4:
    LDI R1,6
    CMP R3,R1
    BNE step_next5
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,10
    CALL play_note
    RET
step_next5:
    LDI R1,7
    CMP R3,R1
    BNE step_next6
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,8
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,3
    CALL play_note
    RET
step_next6:
    LDI R1,8
    CMP R3,R1
    BNE step_next7
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,0
    CALL play_note
    RET
step_next7:
    LDI R1,9
    CMP R3,R1
    BNE step_next8
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,2
    CALL play_note
    RET
step_next8:
    LDI R1,10
    CMP R3,R1
    BNE step_next9
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,0
    CALL play_note
    RET
step_next9:
    LDI R1,11
    CMP R3,R1
    BNE step_next10
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,4
    CALL play_note
    RET
step_next10:
    LDI R1,12
    CMP R3,R1
    BNE step_next11
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    RET
step_next11:
    LDI R1,13
    CMP R3,R1
    BNE step_next12
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,13
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,2
    CALL play_note
    RET
step_next12:
    LDI R1,14
    CMP R3,R1
    BNE step_next13
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    RET
step_next13:
    LDI R1,15
    CMP R3,R1
    BNE step_next14
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,4
    CALL play_note
    RET
step_next14:
    LDI R1,16
    CMP R3,R1
    BNE step_next15
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,0
    CALL play_note
    RET
step_next15:
    LDI R1,17
    CMP R3,R1
    BNE step_next16
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,3
    CALL play_note
    RET
step_next16:
    LDI R1,18
    CMP R3,R1
    BNE step_next17
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,13
    CALL play_note
    RET
step_next17:
    LDI R1,19
    CMP R3,R1
    BNE step_next18
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,1
    CALL play_note
    RET
step_next18:
    LDI R1,20
    CMP R3,R1
    BNE step_next19
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    RET
step_next19:
    LDI R1,21
    CMP R3,R1
    BNE step_next20
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,7
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,3
    CALL play_note
    RET
step_next20:
    LDI R1,22
    CMP R3,R1
    BNE step_next21
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    RET
step_next21:
    LDI R1,23
    CMP R3,R1
    BNE step_next22
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,1
    CALL play_note
    RET
step_next22:
    LDI R1,24
    CMP R3,R1
    BNE step_next23
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,0
    CALL play_note
    RET
step_next23:
    LDI R1,25
    CMP R3,R1
    BNE step_next24
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,2
    CALL play_note
    RET
step_next24:
    LDI R1,26
    CMP R3,R1
    BNE step_next25
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    RET
step_next25:
    LDI R1,27
    CMP R3,R1
    BNE step_next26
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,3
    CALL play_note
    RET
step_next26:
    LDI R1,28
    CMP R3,R1
    BNE step_next27
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,7
    CALL play_note
    RET
step_next27:
    LDI R1,29
    CMP R3,R1
    BNE step_next28
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,1
    CALL play_note
    RET
step_next28:
    LDI R1,30
    CMP R3,R1
    BNE step_next29
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,11
    CALL play_note
    RET
step_next29:
    LDI R1,31
    CMP R3,R1
    BNE step_next30
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,9
    CALL play_note
    LDI R0,1
    ST [0xF202],R0
    LDI R0,8
    ST [c_6972715F6761746531],R0
    LDI R2,1
    CALL play_note
    RET
step_next30:
    LDI R1,0
    CMP R3,R1
    BNE step_next31
    LDI R0,0
    ST [0xF202],R0
    LDI R0,4
    ST [c_6972715F6761746530],R0
    LDI R2,0
    CALL play_note
    RET
step_next31:
    RET
play_note:
    LDI R1,0
    CMP R2,R1
    BNE note_next0
    LDI R0,4
    ST [0xF213],R0
    RET
note_next0:
    LDI R1,1
    CMP R2,R1
    BNE note_next1
    LDI R0,154
    ST [0xf210],R0
    LDI R0,178
    ST [0xf211],R0
    LDI R0,0
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next1:
    LDI R1,2
    CMP R2,R1
    BNE note_next2
    LDI R0,122
    ST [0xf210],R0
    LDI R0,200
    ST [0xf211],R0
    LDI R0,0
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next2:
    LDI R1,3
    CMP R2,R1
    BNE note_next3
    LDI R0,7
    ST [0xf210],R0
    LDI R0,225
    ST [0xf211],R0
    LDI R0,0
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next3:
    LDI R1,4
    CMP R2,R1
    BNE note_next4
    LDI R0,154
    ST [0xf210],R0
    LDI R0,11
    ST [0xf211],R0
    LDI R0,1
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next4:
    LDI R1,5
    CMP R2,R1
    BNE note_next5
    LDI R0,53
    ST [0xf210],R0
    LDI R0,101
    ST [0xf211],R0
    LDI R0,1
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next5:
    LDI R1,6
    CMP R2,R1
    BNE note_next6
    LDI R0,52
    ST [0xf210],R0
    LDI R0,23
    ST [0xf211],R0
    LDI R0,2
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next6:
    LDI R1,7
    CMP R2,R1
    BNE note_next7
    LDI R0,81
    ST [0xf210],R0
    LDI R0,162
    ST [0xf211],R0
    LDI R0,2
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next7:
    LDI R1,8
    CMP R2,R1
    BNE note_next8
    LDI R0,106
    ST [0xf210],R0
    LDI R0,202
    ST [0xf211],R0
    LDI R0,2
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next8:
    LDI R1,9
    CMP R2,R1
    BNE note_next9
    LDI R0,231
    ST [0xf210],R0
    LDI R0,33
    ST [0xf211],R0
    LDI R0,3
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next9:
    LDI R1,10
    CMP R2,R1
    BNE note_next10
    LDI R0,26
    ST [0xf210],R0
    LDI R0,132
    ST [0xf211],R0
    LDI R0,3
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next10:
    LDI R1,11
    CMP R2,R1
    BNE note_next11
    LDI R0,160
    ST [0xf210],R0
    LDI R0,185
    ST [0xf211],R0
    LDI R0,3
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next11:
    LDI R1,12
    CMP R2,R1
    BNE note_next12
    LDI R0,105
    ST [0xf210],R0
    LDI R0,46
    ST [0xf211],R0
    LDI R0,4
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next12:
    LDI R1,13
    CMP R2,R1
    BNE note_next13
    LDI R0,126
    ST [0xf210],R0
    LDI R0,177
    ST [0xf211],R0
    LDI R0,4
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next13:
    LDI R1,14
    CMP R2,R1
    BNE note_next14
    LDI R0,161
    ST [0xf210],R0
    LDI R0,68
    ST [0xf211],R0
    LDI R0,5
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next14:
    LDI R1,15
    CMP R2,R1
    BNE note_next15
    LDI R0,211
    ST [0xf210],R0
    LDI R0,148
    ST [0xf211],R0
    LDI R0,5
    ST [0xf212],R0
    LDI R0,3
    ST [0xF213],R0
    RET
note_next15:
    RET
