; Linked AHN-8 image / ISA 1.0
.org 0x0000
    .byte 0x00,0x10
.org 0x1000
    DI ; DI
.org 0x1001
    SETSP 0xE000 ; SETSP 0xE000
.org 0x1004
    LD16 RP0,[0x0F80] ; LD16 RP0,[0x0F80]
.org 0x1008
    LDI16 RP1,0x3841 ; LDI16 RP1,0x3841
.org 0x100C
    CMP16 RP0,RP1 ; CMP16 RP0,RP1
.org 0x100E
    BNE +47 ; BNE __bios_fault
.org 0x1010
    LD16 RP0,[0x0F82] ; LD16 RP0,[0x0F82]
.org 0x1014
    LDI16 RP1,0x4942 ; LDI16 RP1,0x4942
.org 0x1018
    CMP16 RP0,RP1 ; CMP16 RP0,RP1
.org 0x101A
    BNE +35 ; BNE __bios_fault
.org 0x101C
    LD R0,[0x0F84] ; LD R0,[0x0F84]
.org 0x1020
    LDI R1,0x01 ; LDI R1,1
.org 0x1023
    CMP R0,R1 ; CMP R0,R1
.org 0x1025
    BNE +24 ; BNE __bios_fault
.org 0x1027
    LD R0,[0x0F86] ; LD R0,[0x0F86]
.org 0x102B
    LDI R1,0x0F ; LDI R1,15
.org 0x102E
    CMP R0,R1 ; CMP R0,R1
.org 0x1030
    BLO +13 ; BLO __bios_fault
.org 0x1032
    LD R0,[0x0F87] ; LD R0,[0x0F87]
.org 0x1036
    LDI R1,0x03 ; LDI R1,3
.org 0x1039
    CMP R0,R1 ; CMP R0,R1
.org 0x103B
    BNE +2 ; BNE __bios_fault
.org 0x103D
    JR +7 ; JR __bios_ready
.org 0x103F
    LDI16 RP0,0xE001 ; LDI16 RP0,0xE001
.org 0x1043
    HALT ; HALT
.org 0x1044
    JR -3 ; JR __bios_halt
.org 0x1046
    LDI16 RP3,0xC000 ; LDI16 RP3,0xC000
.org 0x104A
    LDI16 RP0,0x8010 ; LDI16 RP0,0x8010
.org 0x104E
    LDI R2,0x00 ; LDI R2,0
.org 0x1051
    LDI16 RP2,0x0FD5 ; LDI16 RP2,4053
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1087 ; CALL 4231
.org 0x1060
    CALL 0x1881 ; CALL 6273
.org 0x1063
    CALL 0x1885 ; CALL 6277
.org 0x1066
    CALL 0x19A1 ; CALL 6561
.org 0x1069
    CALL 0x2336 ; CALL 9014
.org 0x106C
    CALL 0x2CBF ; CALL 11455
.org 0x106F
    CALL 0x2F4E ; CALL 12110
.org 0x1072
    CALL 0x3D5A ; CALL 15706
.org 0x1075
    CALL 0x4510 ; CALL 17680
.org 0x1078
    CALL 0x45AA ; CALL 17834
.org 0x107B
    CALL 0x463D ; CALL 17981
.org 0x107E
    CALL 0x6091 ; CALL 24721
.org 0x1081
    CALL 0x1C44 ; CALL 7236
.org 0x1084
    JMP 0x0208 ; JMP 0x0208
.org 0x1087
    RET ; audio.c:30      RET
.org 0x1088
    LDI16 RP1,0x0008 ; audio.c:34      LDI16 RP1,8
.org 0x108C
    SUB16 RP3,RP1 ; audio.c:35      SUB16 RP3,RP1
.org 0x108E
    LDI16 RP1,0xA000 ; audio.c:36      LDI16 RP1,0xA000
.org 0x1092
    CMP16 RP3,RP1 ; audio.c:37      CMP16 RP3,RP1
.org 0x1094
    BLO +50 ; audio.c:38      BLO __frame_fault
.org 0x1096
    LDS16 RP0,[SP+4] ; audio.c:40      LDS16 RP0,[SP+4]
.org 0x1099
    STXI [RP3+0],R0 ; audio.c:41      STXI [RP3+0],R0
.org 0x109C
    LDS16 RP0,[SP+2] ; audio.c:42      LDS16 RP0,[SP+2]
.org 0x109F
    STXI [RP3+1],R0 ; audio.c:43      STXI [RP3+1],R0
.org 0x10A2
    LDXI R0,[RP3+0] ; audio.c:46      LDXI R0,[RP3+0]
.org 0x10A5
    LDI R1,0x00 ; audio.c:47      LDI R1,0
.org 0x10A8
    LDI16 RP1,0x0002 ; audio.c:48      LDI16 RP1,0x0002
.org 0x10AC
    CMP16 RP0,RP1 ; audio.c:49      CMP16 RP0,RP1
.org 0x10AE
    BNE +13 ; audio.c:50      BNE L_4
.org 0x10B0
    LDXI R0,[RP3+1] ; audio.c:52      LDXI R0,[RP3+1]
.org 0x10B3
    LDI R1,0x00 ; audio.c:53      LDI R1,0
.org 0x10B6
    LDI R1,0x00 ; audio.c:54      LDI R1,0
.org 0x10B9
    ST [0x8010],R0 ; audio.c:55      ST [c_66785F70656E64696E67+0],R0
.org 0x10BD
    LDI16 RP0,0x0000 ; audio.c:58      LDI16 RP0,0
.org 0x10C1
    LDI16 RP1,0x0008 ; audio.c:60      LDI16 RP1,8
.org 0x10C5
    ADD16 RP3,RP1 ; audio.c:61      ADD16 RP3,RP1
.org 0x10C7
    RET ; audio.c:62      RET
.org 0x10C8
    HALT ; audio.c:64      HALT
.org 0x10C9
    JR -3 ; audio.c:65      JR __frame_fault
.org 0x10CB
    LDI16 RP0,0x10D0 ; audio_irq.asm:11      LDI16 RP0,audio_irq
.org 0x10CF
    RET ; audio_irq.asm:12      RET
.org 0x10D0
    LDI R0,0x01 ; audio_irq.asm:14      LDI R0,1
.org 0x10D3
    ST [0xF316],R0 ; audio_irq.asm:15      ST [0xF316],R0
.org 0x10D7
    LD R0,[0x8016] ; audio_irq.asm:16      LD R0,[c_6972715F6761746532]
.org 0x10DB
    TEST R0,R0 ; audio_irq.asm:17      TEST R0,R0
.org 0x10DD
    BEQ +22 ; audio_irq.asm:18      BEQ fx_check
.org 0x10DF
    DEC R0 ; audio_irq.asm:19      DEC R0
.org 0x10E1
    ST [0x8016],R0 ; audio_irq.asm:20      ST [c_6972715F6761746532],R0
.org 0x10E5
    BNE +14 ; audio_irq.asm:21      BNE fx_check
.org 0x10E7
    LDI R0,0x02 ; audio_irq.asm:22      LDI R0,2
.org 0x10EA
    ST [0xF202],R0 ; audio_irq.asm:23      ST [0xF202],R0
.org 0x10EE
    LDI R0,0x04 ; audio_irq.asm:24      LDI R0,4
.org 0x10F1
    ST [0xF213],R0 ; audio_irq.asm:25      ST [0xF213],R0
.org 0x10F5
    LD R2,[0x8010] ; audio_irq.asm:27      LD R2,[c_66785F70656E64696E67]
.org 0x10F9
    TEST R2,R2 ; audio_irq.asm:28      TEST R2,R2
.org 0x10FB
    BEQ +24 ; audio_irq.asm:29      BEQ music_div
.org 0x10FD
    LDI R0,0x00 ; audio_irq.asm:30      LDI R0,0
.org 0x1100
    ST [0x8010],R0 ; audio_irq.asm:31      ST [c_66785F70656E64696E67],R0
.org 0x1104
    LDI R0,0x02 ; audio_irq.asm:32      LDI R0,2
.org 0x1107
    ST [0xF202],R0 ; audio_irq.asm:33      ST [0xF202],R0
.org 0x110B
    LDI R0,0x09 ; audio_irq.asm:34      LDI R0,9
.org 0x110E
    ST [0x8016],R0 ; audio_irq.asm:35      ST [c_6972715F6761746532],R0
.org 0x1112
    CALL 0x1655 ; audio_irq.asm:36      CALL play_note
.org 0x1115
    LD R0,[0x8011] ; audio_irq.asm:38      LD R0,[c_6972715F646976]
.org 0x1119
    INC R0 ; audio_irq.asm:39      INC R0
.org 0x111B
    LDI R1,0x03 ; audio_irq.asm:40      LDI R1,3
.org 0x111E
    CMP R0,R1 ; audio_irq.asm:41      CMP R0,R1
.org 0x1120
    BEQ +5 ; audio_irq.asm:42      BEQ music_tick
.org 0x1122
    ST [0x8011],R0 ; audio_irq.asm:43      ST [c_6972715F646976],R0
.org 0x1126
    RET ; audio_irq.asm:44      RET
.org 0x1127
    LDI R0,0x00 ; audio_irq.asm:46      LDI R0,0
.org 0x112A
    ST [0x8011],R0 ; audio_irq.asm:47      ST [c_6972715F646976],R0
.org 0x112E
    LD R0,[0x8014] ; audio_irq.asm:48      LD R0,[c_6972715F6761746530]
.org 0x1132
    TEST R0,R0 ; audio_irq.asm:49      TEST R0,R0
.org 0x1134
    BEQ +22 ; audio_irq.asm:50      BEQ gate_done0
.org 0x1136
    DEC R0 ; audio_irq.asm:51      DEC R0
.org 0x1138
    ST [0x8014],R0 ; audio_irq.asm:52      ST [c_6972715F6761746530],R0
.org 0x113C
    BNE +14 ; audio_irq.asm:53      BNE gate_done0
.org 0x113E
    LDI R0,0x00 ; audio_irq.asm:54      LDI R0,0
.org 0x1141
    ST [0xF202],R0 ; audio_irq.asm:55      ST [0xF202],R0
.org 0x1145
    LDI R0,0x04 ; audio_irq.asm:56      LDI R0,4
.org 0x1148
    ST [0xF213],R0 ; audio_irq.asm:57      ST [0xF213],R0
.org 0x114C
    LD R0,[0x8015] ; audio_irq.asm:59      LD R0,[c_6972715F6761746531]
.org 0x1150
    TEST R0,R0 ; audio_irq.asm:60      TEST R0,R0
.org 0x1152
    BEQ +22 ; audio_irq.asm:61      BEQ gate_done1
.org 0x1154
    DEC R0 ; audio_irq.asm:62      DEC R0
.org 0x1156
    ST [0x8015],R0 ; audio_irq.asm:63      ST [c_6972715F6761746531],R0
.org 0x115A
    BNE +14 ; audio_irq.asm:64      BNE gate_done1
.org 0x115C
    LDI R0,0x01 ; audio_irq.asm:65      LDI R0,1
.org 0x115F
    ST [0xF202],R0 ; audio_irq.asm:66      ST [0xF202],R0
.org 0x1163
    LDI R0,0x04 ; audio_irq.asm:67      LDI R0,4
.org 0x1166
    ST [0xF213],R0 ; audio_irq.asm:68      ST [0xF213],R0
.org 0x116A
    LD R0,[0x8012] ; audio_irq.asm:70      LD R0,[c_6972715F62656174]
.org 0x116E
    TEST R0,R0 ; audio_irq.asm:71      TEST R0,R0
.org 0x1170
    BEQ +7 ; audio_irq.asm:72      BEQ new_beat
.org 0x1172
    DEC R0 ; audio_irq.asm:73      DEC R0
.org 0x1174
    ST [0x8012],R0 ; audio_irq.asm:74      ST [c_6972715F62656174],R0
.org 0x1178
    RET ; audio_irq.asm:75      RET
.org 0x1179
    LDI R0,0x05 ; audio_irq.asm:77      LDI R0,5
.org 0x117C
    ST [0x8012],R0 ; audio_irq.asm:78      ST [c_6972715F62656174],R0
.org 0x1180
    LD R3,[0x8013] ; audio_irq.asm:79      LD R3,[c_6972715F696E646578]
.org 0x1184
    INC R3 ; audio_irq.asm:80      INC R3
.org 0x1186
    LDI R1,0x20 ; audio_irq.asm:81      LDI R1,32
.org 0x1189
    CMP R3,R1 ; audio_irq.asm:82      CMP R3,R1
.org 0x118B
    BNE +3 ; audio_irq.asm:83      BNE index_ok
.org 0x118D
    LDI R3,0x00 ; audio_irq.asm:84      LDI R3,0
.org 0x1190
    ST [0x8013],R3 ; audio_irq.asm:86      ST [c_6972715F696E646578],R3
.org 0x1194
    LDI R1,0x01 ; audio_irq.asm:87      LDI R1,1
.org 0x1197
    CMP R3,R1 ; audio_irq.asm:88      CMP R3,R1
.org 0x1199
    BNE +41 ; audio_irq.asm:89      BNE step_next0
.org 0x119B
    LDI R0,0x00 ; audio_irq.asm:90      LDI R0,0
.org 0x119E
    ST [0xF202],R0 ; audio_irq.asm:91      ST [0xF202],R0
.org 0x11A2
    LDI R0,0x04 ; audio_irq.asm:92      LDI R0,4
.org 0x11A5
    ST [0x8014],R0 ; audio_irq.asm:93      ST [c_6972715F6761746530],R0
.org 0x11A9
    LDI R2,0x08 ; audio_irq.asm:94      LDI R2,8
.org 0x11AC
    CALL 0x1655 ; audio_irq.asm:95      CALL play_note
.org 0x11AF
    LDI R0,0x01 ; audio_irq.asm:96      LDI R0,1
.org 0x11B2
    ST [0xF202],R0 ; audio_irq.asm:97      ST [0xF202],R0
.org 0x11B6
    LDI R0,0x08 ; audio_irq.asm:98      LDI R0,8
.org 0x11B9
    ST [0x8015],R0 ; audio_irq.asm:99      ST [c_6972715F6761746531],R0
.org 0x11BD
    LDI R2,0x01 ; audio_irq.asm:100      LDI R2,1
.org 0x11C0
    CALL 0x1655 ; audio_irq.asm:101      CALL play_note
.org 0x11C3
    RET ; audio_irq.asm:102      RET
.org 0x11C4
    LDI R1,0x02 ; audio_irq.asm:104      LDI R1,2
.org 0x11C7
    CMP R3,R1 ; audio_irq.asm:105      CMP R3,R1
.org 0x11C9
    BNE +21 ; audio_irq.asm:106      BNE step_next1
.org 0x11CB
    LDI R0,0x00 ; audio_irq.asm:107      LDI R0,0
.org 0x11CE
    ST [0xF202],R0 ; audio_irq.asm:108      ST [0xF202],R0
.org 0x11D2
    LDI R0,0x04 ; audio_irq.asm:109      LDI R0,4
.org 0x11D5
    ST [0x8014],R0 ; audio_irq.asm:110      ST [c_6972715F6761746530],R0
.org 0x11D9
    LDI R2,0x00 ; audio_irq.asm:111      LDI R2,0
.org 0x11DC
    CALL 0x1655 ; audio_irq.asm:112      CALL play_note
.org 0x11DF
    RET ; audio_irq.asm:113      RET
.org 0x11E0
    LDI R1,0x03 ; audio_irq.asm:115      LDI R1,3
.org 0x11E3
    CMP R3,R1 ; audio_irq.asm:116      CMP R3,R1
.org 0x11E5
    BNE +41 ; audio_irq.asm:117      BNE step_next2
.org 0x11E7
    LDI R0,0x00 ; audio_irq.asm:118      LDI R0,0
.org 0x11EA
    ST [0xF202],R0 ; audio_irq.asm:119      ST [0xF202],R0
.org 0x11EE
    LDI R0,0x04 ; audio_irq.asm:120      LDI R0,4
.org 0x11F1
    ST [0x8014],R0 ; audio_irq.asm:121      ST [c_6972715F6761746530],R0
.org 0x11F5
    LDI R2,0x08 ; audio_irq.asm:122      LDI R2,8
.org 0x11F8
    CALL 0x1655 ; audio_irq.asm:123      CALL play_note
.org 0x11FB
    LDI R0,0x01 ; audio_irq.asm:124      LDI R0,1
.org 0x11FE
    ST [0xF202],R0 ; audio_irq.asm:125      ST [0xF202],R0
.org 0x1202
    LDI R0,0x08 ; audio_irq.asm:126      LDI R0,8
.org 0x1205
    ST [0x8015],R0 ; audio_irq.asm:127      ST [c_6972715F6761746531],R0
.org 0x1209
    LDI R2,0x03 ; audio_irq.asm:128      LDI R2,3
.org 0x120C
    CALL 0x1655 ; audio_irq.asm:129      CALL play_note
.org 0x120F
    RET ; audio_irq.asm:130      RET
.org 0x1210
    LDI R1,0x04 ; audio_irq.asm:132      LDI R1,4
.org 0x1213
    CMP R3,R1 ; audio_irq.asm:133      CMP R3,R1
.org 0x1215
    BNE +21 ; audio_irq.asm:134      BNE step_next3
.org 0x1217
    LDI R0,0x00 ; audio_irq.asm:135      LDI R0,0
.org 0x121A
    ST [0xF202],R0 ; audio_irq.asm:136      ST [0xF202],R0
.org 0x121E
    LDI R0,0x04 ; audio_irq.asm:137      LDI R0,4
.org 0x1221
    ST [0x8014],R0 ; audio_irq.asm:138      ST [c_6972715F6761746530],R0
.org 0x1225
    LDI R2,0x0A ; audio_irq.asm:139      LDI R2,10
.org 0x1228
    CALL 0x1655 ; audio_irq.asm:140      CALL play_note
.org 0x122B
    RET ; audio_irq.asm:141      RET
.org 0x122C
    LDI R1,0x05 ; audio_irq.asm:143      LDI R1,5
.org 0x122F
    CMP R3,R1 ; audio_irq.asm:144      CMP R3,R1
.org 0x1231
    BNE +41 ; audio_irq.asm:145      BNE step_next4
.org 0x1233
    LDI R0,0x00 ; audio_irq.asm:146      LDI R0,0
.org 0x1236
    ST [0xF202],R0 ; audio_irq.asm:147      ST [0xF202],R0
.org 0x123A
    LDI R0,0x04 ; audio_irq.asm:148      LDI R0,4
.org 0x123D
    ST [0x8014],R0 ; audio_irq.asm:149      ST [c_6972715F6761746530],R0
.org 0x1241
    LDI R2,0x0C ; audio_irq.asm:150      LDI R2,12
.org 0x1244
    CALL 0x1655 ; audio_irq.asm:151      CALL play_note
.org 0x1247
    LDI R0,0x01 ; audio_irq.asm:152      LDI R0,1
.org 0x124A
    ST [0xF202],R0 ; audio_irq.asm:153      ST [0xF202],R0
.org 0x124E
    LDI R0,0x08 ; audio_irq.asm:154      LDI R0,8
.org 0x1251
    ST [0x8015],R0 ; audio_irq.asm:155      ST [c_6972715F6761746531],R0
.org 0x1255
    LDI R2,0x01 ; audio_irq.asm:156      LDI R2,1
.org 0x1258
    CALL 0x1655 ; audio_irq.asm:157      CALL play_note
.org 0x125B
    RET ; audio_irq.asm:158      RET
.org 0x125C
    LDI R1,0x06 ; audio_irq.asm:160      LDI R1,6
.org 0x125F
    CMP R3,R1 ; audio_irq.asm:161      CMP R3,R1
.org 0x1261
    BNE +21 ; audio_irq.asm:162      BNE step_next5
.org 0x1263
    LDI R0,0x00 ; audio_irq.asm:163      LDI R0,0
.org 0x1266
    ST [0xF202],R0 ; audio_irq.asm:164      ST [0xF202],R0
.org 0x126A
    LDI R0,0x04 ; audio_irq.asm:165      LDI R0,4
.org 0x126D
    ST [0x8014],R0 ; audio_irq.asm:166      ST [c_6972715F6761746530],R0
.org 0x1271
    LDI R2,0x0A ; audio_irq.asm:167      LDI R2,10
.org 0x1274
    CALL 0x1655 ; audio_irq.asm:168      CALL play_note
.org 0x1277
    RET ; audio_irq.asm:169      RET
.org 0x1278
    LDI R1,0x07 ; audio_irq.asm:171      LDI R1,7
.org 0x127B
    CMP R3,R1 ; audio_irq.asm:172      CMP R3,R1
.org 0x127D
    BNE +41 ; audio_irq.asm:173      BNE step_next6
.org 0x127F
    LDI R0,0x00 ; audio_irq.asm:174      LDI R0,0
.org 0x1282
    ST [0xF202],R0 ; audio_irq.asm:175      ST [0xF202],R0
.org 0x1286
    LDI R0,0x04 ; audio_irq.asm:176      LDI R0,4
.org 0x1289
    ST [0x8014],R0 ; audio_irq.asm:177      ST [c_6972715F6761746530],R0
.org 0x128D
    LDI R2,0x08 ; audio_irq.asm:178      LDI R2,8
.org 0x1290
    CALL 0x1655 ; audio_irq.asm:179      CALL play_note
.org 0x1293
    LDI R0,0x01 ; audio_irq.asm:180      LDI R0,1
.org 0x1296
    ST [0xF202],R0 ; audio_irq.asm:181      ST [0xF202],R0
.org 0x129A
    LDI R0,0x08 ; audio_irq.asm:182      LDI R0,8
.org 0x129D
    ST [0x8015],R0 ; audio_irq.asm:183      ST [c_6972715F6761746531],R0
.org 0x12A1
    LDI R2,0x03 ; audio_irq.asm:184      LDI R2,3
.org 0x12A4
    CALL 0x1655 ; audio_irq.asm:185      CALL play_note
.org 0x12A7
    RET ; audio_irq.asm:186      RET
.org 0x12A8
    LDI R1,0x08 ; audio_irq.asm:188      LDI R1,8
.org 0x12AB
    CMP R3,R1 ; audio_irq.asm:189      CMP R3,R1
.org 0x12AD
    BNE +21 ; audio_irq.asm:190      BNE step_next7
.org 0x12AF
    LDI R0,0x00 ; audio_irq.asm:191      LDI R0,0
.org 0x12B2
    ST [0xF202],R0 ; audio_irq.asm:192      ST [0xF202],R0
.org 0x12B6
    LDI R0,0x04 ; audio_irq.asm:193      LDI R0,4
.org 0x12B9
    ST [0x8014],R0 ; audio_irq.asm:194      ST [c_6972715F6761746530],R0
.org 0x12BD
    LDI R2,0x00 ; audio_irq.asm:195      LDI R2,0
.org 0x12C0
    CALL 0x1655 ; audio_irq.asm:196      CALL play_note
.org 0x12C3
    RET ; audio_irq.asm:197      RET
.org 0x12C4
    LDI R1,0x09 ; audio_irq.asm:199      LDI R1,9
.org 0x12C7
    CMP R3,R1 ; audio_irq.asm:200      CMP R3,R1
.org 0x12C9
    BNE +41 ; audio_irq.asm:201      BNE step_next8
.org 0x12CB
    LDI R0,0x00 ; audio_irq.asm:202      LDI R0,0
.org 0x12CE
    ST [0xF202],R0 ; audio_irq.asm:203      ST [0xF202],R0
.org 0x12D2
    LDI R0,0x04 ; audio_irq.asm:204      LDI R0,4
.org 0x12D5
    ST [0x8014],R0 ; audio_irq.asm:205      ST [c_6972715F6761746530],R0
.org 0x12D9
    LDI R2,0x09 ; audio_irq.asm:206      LDI R2,9
.org 0x12DC
    CALL 0x1655 ; audio_irq.asm:207      CALL play_note
.org 0x12DF
    LDI R0,0x01 ; audio_irq.asm:208      LDI R0,1
.org 0x12E2
    ST [0xF202],R0 ; audio_irq.asm:209      ST [0xF202],R0
.org 0x12E6
    LDI R0,0x08 ; audio_irq.asm:210      LDI R0,8
.org 0x12E9
    ST [0x8015],R0 ; audio_irq.asm:211      ST [c_6972715F6761746531],R0
.org 0x12ED
    LDI R2,0x02 ; audio_irq.asm:212      LDI R2,2
.org 0x12F0
    CALL 0x1655 ; audio_irq.asm:213      CALL play_note
.org 0x12F3
    RET ; audio_irq.asm:214      RET
.org 0x12F4
    LDI R1,0x0A ; audio_irq.asm:216      LDI R1,10
.org 0x12F7
    CMP R3,R1 ; audio_irq.asm:217      CMP R3,R1
.org 0x12F9
    BNE +21 ; audio_irq.asm:218      BNE step_next9
.org 0x12FB
    LDI R0,0x00 ; audio_irq.asm:219      LDI R0,0
.org 0x12FE
    ST [0xF202],R0 ; audio_irq.asm:220      ST [0xF202],R0
.org 0x1302
    LDI R0,0x04 ; audio_irq.asm:221      LDI R0,4
.org 0x1305
    ST [0x8014],R0 ; audio_irq.asm:222      ST [c_6972715F6761746530],R0
.org 0x1309
    LDI R2,0x00 ; audio_irq.asm:223      LDI R2,0
.org 0x130C
    CALL 0x1655 ; audio_irq.asm:224      CALL play_note
.org 0x130F
    RET ; audio_irq.asm:225      RET
.org 0x1310
    LDI R1,0x0B ; audio_irq.asm:227      LDI R1,11
.org 0x1313
    CMP R3,R1 ; audio_irq.asm:228      CMP R3,R1
.org 0x1315
    BNE +41 ; audio_irq.asm:229      BNE step_next10
.org 0x1317
    LDI R0,0x00 ; audio_irq.asm:230      LDI R0,0
.org 0x131A
    ST [0xF202],R0 ; audio_irq.asm:231      ST [0xF202],R0
.org 0x131E
    LDI R0,0x04 ; audio_irq.asm:232      LDI R0,4
.org 0x1321
    ST [0x8014],R0 ; audio_irq.asm:233      ST [c_6972715F6761746530],R0
.org 0x1325
    LDI R2,0x09 ; audio_irq.asm:234      LDI R2,9
.org 0x1328
    CALL 0x1655 ; audio_irq.asm:235      CALL play_note
.org 0x132B
    LDI R0,0x01 ; audio_irq.asm:236      LDI R0,1
.org 0x132E
    ST [0xF202],R0 ; audio_irq.asm:237      ST [0xF202],R0
.org 0x1332
    LDI R0,0x08 ; audio_irq.asm:238      LDI R0,8
.org 0x1335
    ST [0x8015],R0 ; audio_irq.asm:239      ST [c_6972715F6761746531],R0
.org 0x1339
    LDI R2,0x04 ; audio_irq.asm:240      LDI R2,4
.org 0x133C
    CALL 0x1655 ; audio_irq.asm:241      CALL play_note
.org 0x133F
    RET ; audio_irq.asm:242      RET
.org 0x1340
    LDI R1,0x0C ; audio_irq.asm:244      LDI R1,12
.org 0x1343
    CMP R3,R1 ; audio_irq.asm:245      CMP R3,R1
.org 0x1345
    BNE +21 ; audio_irq.asm:246      BNE step_next11
.org 0x1347
    LDI R0,0x00 ; audio_irq.asm:247      LDI R0,0
.org 0x134A
    ST [0xF202],R0 ; audio_irq.asm:248      ST [0xF202],R0
.org 0x134E
    LDI R0,0x04 ; audio_irq.asm:249      LDI R0,4
.org 0x1351
    ST [0x8014],R0 ; audio_irq.asm:250      ST [c_6972715F6761746530],R0
.org 0x1355
    LDI R2,0x0B ; audio_irq.asm:251      LDI R2,11
.org 0x1358
    CALL 0x1655 ; audio_irq.asm:252      CALL play_note
.org 0x135B
    RET ; audio_irq.asm:253      RET
.org 0x135C
    LDI R1,0x0D ; audio_irq.asm:255      LDI R1,13
.org 0x135F
    CMP R3,R1 ; audio_irq.asm:256      CMP R3,R1
.org 0x1361
    BNE +41 ; audio_irq.asm:257      BNE step_next12
.org 0x1363
    LDI R0,0x00 ; audio_irq.asm:258      LDI R0,0
.org 0x1366
    ST [0xF202],R0 ; audio_irq.asm:259      ST [0xF202],R0
.org 0x136A
    LDI R0,0x04 ; audio_irq.asm:260      LDI R0,4
.org 0x136D
    ST [0x8014],R0 ; audio_irq.asm:261      ST [c_6972715F6761746530],R0
.org 0x1371
    LDI R2,0x0D ; audio_irq.asm:262      LDI R2,13
.org 0x1374
    CALL 0x1655 ; audio_irq.asm:263      CALL play_note
.org 0x1377
    LDI R0,0x01 ; audio_irq.asm:264      LDI R0,1
.org 0x137A
    ST [0xF202],R0 ; audio_irq.asm:265      ST [0xF202],R0
.org 0x137E
    LDI R0,0x08 ; audio_irq.asm:266      LDI R0,8
.org 0x1381
    ST [0x8015],R0 ; audio_irq.asm:267      ST [c_6972715F6761746531],R0
.org 0x1385
    LDI R2,0x02 ; audio_irq.asm:268      LDI R2,2
.org 0x1388
    CALL 0x1655 ; audio_irq.asm:269      CALL play_note
.org 0x138B
    RET ; audio_irq.asm:270      RET
.org 0x138C
    LDI R1,0x0E ; audio_irq.asm:272      LDI R1,14
.org 0x138F
    CMP R3,R1 ; audio_irq.asm:273      CMP R3,R1
.org 0x1391
    BNE +21 ; audio_irq.asm:274      BNE step_next13
.org 0x1393
    LDI R0,0x00 ; audio_irq.asm:275      LDI R0,0
.org 0x1396
    ST [0xF202],R0 ; audio_irq.asm:276      ST [0xF202],R0
.org 0x139A
    LDI R0,0x04 ; audio_irq.asm:277      LDI R0,4
.org 0x139D
    ST [0x8014],R0 ; audio_irq.asm:278      ST [c_6972715F6761746530],R0
.org 0x13A1
    LDI R2,0x0B ; audio_irq.asm:279      LDI R2,11
.org 0x13A4
    CALL 0x1655 ; audio_irq.asm:280      CALL play_note
.org 0x13A7
    RET ; audio_irq.asm:281      RET
.org 0x13A8
    LDI R1,0x0F ; audio_irq.asm:283      LDI R1,15
.org 0x13AB
    CMP R3,R1 ; audio_irq.asm:284      CMP R3,R1
.org 0x13AD
    BNE +41 ; audio_irq.asm:285      BNE step_next14
.org 0x13AF
    LDI R0,0x00 ; audio_irq.asm:286      LDI R0,0
.org 0x13B2
    ST [0xF202],R0 ; audio_irq.asm:287      ST [0xF202],R0
.org 0x13B6
    LDI R0,0x04 ; audio_irq.asm:288      LDI R0,4
.org 0x13B9
    ST [0x8014],R0 ; audio_irq.asm:289      ST [c_6972715F6761746530],R0
.org 0x13BD
    LDI R2,0x09 ; audio_irq.asm:290      LDI R2,9
.org 0x13C0
    CALL 0x1655 ; audio_irq.asm:291      CALL play_note
.org 0x13C3
    LDI R0,0x01 ; audio_irq.asm:292      LDI R0,1
.org 0x13C6
    ST [0xF202],R0 ; audio_irq.asm:293      ST [0xF202],R0
.org 0x13CA
    LDI R0,0x08 ; audio_irq.asm:294      LDI R0,8
.org 0x13CD
    ST [0x8015],R0 ; audio_irq.asm:295      ST [c_6972715F6761746531],R0
.org 0x13D1
    LDI R2,0x04 ; audio_irq.asm:296      LDI R2,4
.org 0x13D4
    CALL 0x1655 ; audio_irq.asm:297      CALL play_note
.org 0x13D7
    RET ; audio_irq.asm:298      RET
.org 0x13D8
    LDI R1,0x10 ; audio_irq.asm:300      LDI R1,16
.org 0x13DB
    CMP R3,R1 ; audio_irq.asm:301      CMP R3,R1
.org 0x13DD
    BNE +21 ; audio_irq.asm:302      BNE step_next15
.org 0x13DF
    LDI R0,0x00 ; audio_irq.asm:303      LDI R0,0
.org 0x13E2
    ST [0xF202],R0 ; audio_irq.asm:304      ST [0xF202],R0
.org 0x13E6
    LDI R0,0x04 ; audio_irq.asm:305      LDI R0,4
.org 0x13E9
    ST [0x8014],R0 ; audio_irq.asm:306      ST [c_6972715F6761746530],R0
.org 0x13ED
    LDI R2,0x00 ; audio_irq.asm:307      LDI R2,0
.org 0x13F0
    CALL 0x1655 ; audio_irq.asm:308      CALL play_note
.org 0x13F3
    RET ; audio_irq.asm:309      RET
.org 0x13F4
    LDI R1,0x11 ; audio_irq.asm:311      LDI R1,17
.org 0x13F7
    CMP R3,R1 ; audio_irq.asm:312      CMP R3,R1
.org 0x13F9
    BNE +41 ; audio_irq.asm:313      BNE step_next16
.org 0x13FB
    LDI R0,0x00 ; audio_irq.asm:314      LDI R0,0
.org 0x13FE
    ST [0xF202],R0 ; audio_irq.asm:315      ST [0xF202],R0
.org 0x1402
    LDI R0,0x04 ; audio_irq.asm:316      LDI R0,4
.org 0x1405
    ST [0x8014],R0 ; audio_irq.asm:317      ST [c_6972715F6761746530],R0
.org 0x1409
    LDI R2,0x0B ; audio_irq.asm:318      LDI R2,11
.org 0x140C
    CALL 0x1655 ; audio_irq.asm:319      CALL play_note
.org 0x140F
    LDI R0,0x01 ; audio_irq.asm:320      LDI R0,1
.org 0x1412
    ST [0xF202],R0 ; audio_irq.asm:321      ST [0xF202],R0
.org 0x1416
    LDI R0,0x08 ; audio_irq.asm:322      LDI R0,8
.org 0x1419
    ST [0x8015],R0 ; audio_irq.asm:323      ST [c_6972715F6761746531],R0
.org 0x141D
    LDI R2,0x03 ; audio_irq.asm:324      LDI R2,3
.org 0x1420
    CALL 0x1655 ; audio_irq.asm:325      CALL play_note
.org 0x1423
    RET ; audio_irq.asm:326      RET
.org 0x1424
    LDI R1,0x12 ; audio_irq.asm:328      LDI R1,18
.org 0x1427
    CMP R3,R1 ; audio_irq.asm:329      CMP R3,R1
.org 0x1429
    BNE +21 ; audio_irq.asm:330      BNE step_next17
.org 0x142B
    LDI R0,0x00 ; audio_irq.asm:331      LDI R0,0
.org 0x142E
    ST [0xF202],R0 ; audio_irq.asm:332      ST [0xF202],R0
.org 0x1432
    LDI R0,0x04 ; audio_irq.asm:333      LDI R0,4
.org 0x1435
    ST [0x8014],R0 ; audio_irq.asm:334      ST [c_6972715F6761746530],R0
.org 0x1439
    LDI R2,0x0D ; audio_irq.asm:335      LDI R2,13
.org 0x143C
    CALL 0x1655 ; audio_irq.asm:336      CALL play_note
.org 0x143F
    RET ; audio_irq.asm:337      RET
.org 0x1440
    LDI R1,0x13 ; audio_irq.asm:339      LDI R1,19
.org 0x1443
    CMP R3,R1 ; audio_irq.asm:340      CMP R3,R1
.org 0x1445
    BNE +41 ; audio_irq.asm:341      BNE step_next18
.org 0x1447
    LDI R0,0x00 ; audio_irq.asm:342      LDI R0,0
.org 0x144A
    ST [0xF202],R0 ; audio_irq.asm:343      ST [0xF202],R0
.org 0x144E
    LDI R0,0x04 ; audio_irq.asm:344      LDI R0,4
.org 0x1451
    ST [0x8014],R0 ; audio_irq.asm:345      ST [c_6972715F6761746530],R0
.org 0x1455
    LDI R2,0x0B ; audio_irq.asm:346      LDI R2,11
.org 0x1458
    CALL 0x1655 ; audio_irq.asm:347      CALL play_note
.org 0x145B
    LDI R0,0x01 ; audio_irq.asm:348      LDI R0,1
.org 0x145E
    ST [0xF202],R0 ; audio_irq.asm:349      ST [0xF202],R0
.org 0x1462
    LDI R0,0x08 ; audio_irq.asm:350      LDI R0,8
.org 0x1465
    ST [0x8015],R0 ; audio_irq.asm:351      ST [c_6972715F6761746531],R0
.org 0x1469
    LDI R2,0x01 ; audio_irq.asm:352      LDI R2,1
.org 0x146C
    CALL 0x1655 ; audio_irq.asm:353      CALL play_note
.org 0x146F
    RET ; audio_irq.asm:354      RET
.org 0x1470
    LDI R1,0x14 ; audio_irq.asm:356      LDI R1,20
.org 0x1473
    CMP R3,R1 ; audio_irq.asm:357      CMP R3,R1
.org 0x1475
    BNE +21 ; audio_irq.asm:358      BNE step_next19
.org 0x1477
    LDI R0,0x00 ; audio_irq.asm:359      LDI R0,0
.org 0x147A
    ST [0xF202],R0 ; audio_irq.asm:360      ST [0xF202],R0
.org 0x147E
    LDI R0,0x04 ; audio_irq.asm:361      LDI R0,4
.org 0x1481
    ST [0x8014],R0 ; audio_irq.asm:362      ST [c_6972715F6761746530],R0
.org 0x1485
    LDI R2,0x09 ; audio_irq.asm:363      LDI R2,9
.org 0x1488
    CALL 0x1655 ; audio_irq.asm:364      CALL play_note
.org 0x148B
    RET ; audio_irq.asm:365      RET
.org 0x148C
    LDI R1,0x15 ; audio_irq.asm:367      LDI R1,21
.org 0x148F
    CMP R3,R1 ; audio_irq.asm:368      CMP R3,R1
.org 0x1491
    BNE +41 ; audio_irq.asm:369      BNE step_next20
.org 0x1493
    LDI R0,0x00 ; audio_irq.asm:370      LDI R0,0
.org 0x1496
    ST [0xF202],R0 ; audio_irq.asm:371      ST [0xF202],R0
.org 0x149A
    LDI R0,0x04 ; audio_irq.asm:372      LDI R0,4
.org 0x149D
    ST [0x8014],R0 ; audio_irq.asm:373      ST [c_6972715F6761746530],R0
.org 0x14A1
    LDI R2,0x07 ; audio_irq.asm:374      LDI R2,7
.org 0x14A4
    CALL 0x1655 ; audio_irq.asm:375      CALL play_note
.org 0x14A7
    LDI R0,0x01 ; audio_irq.asm:376      LDI R0,1
.org 0x14AA
    ST [0xF202],R0 ; audio_irq.asm:377      ST [0xF202],R0
.org 0x14AE
    LDI R0,0x08 ; audio_irq.asm:378      LDI R0,8
.org 0x14B1
    ST [0x8015],R0 ; audio_irq.asm:379      ST [c_6972715F6761746531],R0
.org 0x14B5
    LDI R2,0x03 ; audio_irq.asm:380      LDI R2,3
.org 0x14B8
    CALL 0x1655 ; audio_irq.asm:381      CALL play_note
.org 0x14BB
    RET ; audio_irq.asm:382      RET
.org 0x14BC
    LDI R1,0x16 ; audio_irq.asm:384      LDI R1,22
.org 0x14BF
    CMP R3,R1 ; audio_irq.asm:385      CMP R3,R1
.org 0x14C1
    BNE +21 ; audio_irq.asm:386      BNE step_next21
.org 0x14C3
    LDI R0,0x00 ; audio_irq.asm:387      LDI R0,0
.org 0x14C6
    ST [0xF202],R0 ; audio_irq.asm:388      ST [0xF202],R0
.org 0x14CA
    LDI R0,0x04 ; audio_irq.asm:389      LDI R0,4
.org 0x14CD
    ST [0x8014],R0 ; audio_irq.asm:390      ST [c_6972715F6761746530],R0
.org 0x14D1
    LDI R2,0x09 ; audio_irq.asm:391      LDI R2,9
.org 0x14D4
    CALL 0x1655 ; audio_irq.asm:392      CALL play_note
.org 0x14D7
    RET ; audio_irq.asm:393      RET
.org 0x14D8
    LDI R1,0x17 ; audio_irq.asm:395      LDI R1,23
.org 0x14DB
    CMP R3,R1 ; audio_irq.asm:396      CMP R3,R1
.org 0x14DD
    BNE +41 ; audio_irq.asm:397      BNE step_next22
.org 0x14DF
    LDI R0,0x00 ; audio_irq.asm:398      LDI R0,0
.org 0x14E2
    ST [0xF202],R0 ; audio_irq.asm:399      ST [0xF202],R0
.org 0x14E6
    LDI R0,0x04 ; audio_irq.asm:400      LDI R0,4
.org 0x14E9
    ST [0x8014],R0 ; audio_irq.asm:401      ST [c_6972715F6761746530],R0
.org 0x14ED
    LDI R2,0x0B ; audio_irq.asm:402      LDI R2,11
.org 0x14F0
    CALL 0x1655 ; audio_irq.asm:403      CALL play_note
.org 0x14F3
    LDI R0,0x01 ; audio_irq.asm:404      LDI R0,1
.org 0x14F6
    ST [0xF202],R0 ; audio_irq.asm:405      ST [0xF202],R0
.org 0x14FA
    LDI R0,0x08 ; audio_irq.asm:406      LDI R0,8
.org 0x14FD
    ST [0x8015],R0 ; audio_irq.asm:407      ST [c_6972715F6761746531],R0
.org 0x1501
    LDI R2,0x01 ; audio_irq.asm:408      LDI R2,1
.org 0x1504
    CALL 0x1655 ; audio_irq.asm:409      CALL play_note
.org 0x1507
    RET ; audio_irq.asm:410      RET
.org 0x1508
    LDI R1,0x18 ; audio_irq.asm:412      LDI R1,24
.org 0x150B
    CMP R3,R1 ; audio_irq.asm:413      CMP R3,R1
.org 0x150D
    BNE +21 ; audio_irq.asm:414      BNE step_next23
.org 0x150F
    LDI R0,0x00 ; audio_irq.asm:415      LDI R0,0
.org 0x1512
    ST [0xF202],R0 ; audio_irq.asm:416      ST [0xF202],R0
.org 0x1516
    LDI R0,0x04 ; audio_irq.asm:417      LDI R0,4
.org 0x1519
    ST [0x8014],R0 ; audio_irq.asm:418      ST [c_6972715F6761746530],R0
.org 0x151D
    LDI R2,0x00 ; audio_irq.asm:419      LDI R2,0
.org 0x1520
    CALL 0x1655 ; audio_irq.asm:420      CALL play_note
.org 0x1523
    RET ; audio_irq.asm:421      RET
.org 0x1524
    LDI R1,0x19 ; audio_irq.asm:423      LDI R1,25
.org 0x1527
    CMP R3,R1 ; audio_irq.asm:424      CMP R3,R1
.org 0x1529
    BNE +41 ; audio_irq.asm:425      BNE step_next24
.org 0x152B
    LDI R0,0x00 ; audio_irq.asm:426      LDI R0,0
.org 0x152E
    ST [0xF202],R0 ; audio_irq.asm:427      ST [0xF202],R0
.org 0x1532
    LDI R0,0x04 ; audio_irq.asm:428      LDI R0,4
.org 0x1535
    ST [0x8014],R0 ; audio_irq.asm:429      ST [c_6972715F6761746530],R0
.org 0x1539
    LDI R2,0x09 ; audio_irq.asm:430      LDI R2,9
.org 0x153C
    CALL 0x1655 ; audio_irq.asm:431      CALL play_note
.org 0x153F
    LDI R0,0x01 ; audio_irq.asm:432      LDI R0,1
.org 0x1542
    ST [0xF202],R0 ; audio_irq.asm:433      ST [0xF202],R0
.org 0x1546
    LDI R0,0x08 ; audio_irq.asm:434      LDI R0,8
.org 0x1549
    ST [0x8015],R0 ; audio_irq.asm:435      ST [c_6972715F6761746531],R0
.org 0x154D
    LDI R2,0x02 ; audio_irq.asm:436      LDI R2,2
.org 0x1550
    CALL 0x1655 ; audio_irq.asm:437      CALL play_note
.org 0x1553
    RET ; audio_irq.asm:438      RET
.org 0x1554
    LDI R1,0x1A ; audio_irq.asm:440      LDI R1,26
.org 0x1557
    CMP R3,R1 ; audio_irq.asm:441      CMP R3,R1
.org 0x1559
    BNE +21 ; audio_irq.asm:442      BNE step_next25
.org 0x155B
    LDI R0,0x00 ; audio_irq.asm:443      LDI R0,0
.org 0x155E
    ST [0xF202],R0 ; audio_irq.asm:444      ST [0xF202],R0
.org 0x1562
    LDI R0,0x04 ; audio_irq.asm:445      LDI R0,4
.org 0x1565
    ST [0x8014],R0 ; audio_irq.asm:446      ST [c_6972715F6761746530],R0
.org 0x1569
    LDI R2,0x0B ; audio_irq.asm:447      LDI R2,11
.org 0x156C
    CALL 0x1655 ; audio_irq.asm:448      CALL play_note
.org 0x156F
    RET ; audio_irq.asm:449      RET
.org 0x1570
    LDI R1,0x1B ; audio_irq.asm:451      LDI R1,27
.org 0x1573
    CMP R3,R1 ; audio_irq.asm:452      CMP R3,R1
.org 0x1575
    BNE +41 ; audio_irq.asm:453      BNE step_next26
.org 0x1577
    LDI R0,0x00 ; audio_irq.asm:454      LDI R0,0
.org 0x157A
    ST [0xF202],R0 ; audio_irq.asm:455      ST [0xF202],R0
.org 0x157E
    LDI R0,0x04 ; audio_irq.asm:456      LDI R0,4
.org 0x1581
    ST [0x8014],R0 ; audio_irq.asm:457      ST [c_6972715F6761746530],R0
.org 0x1585
    LDI R2,0x09 ; audio_irq.asm:458      LDI R2,9
.org 0x1588
    CALL 0x1655 ; audio_irq.asm:459      CALL play_note
.org 0x158B
    LDI R0,0x01 ; audio_irq.asm:460      LDI R0,1
.org 0x158E
    ST [0xF202],R0 ; audio_irq.asm:461      ST [0xF202],R0
.org 0x1592
    LDI R0,0x08 ; audio_irq.asm:462      LDI R0,8
.org 0x1595
    ST [0x8015],R0 ; audio_irq.asm:463      ST [c_6972715F6761746531],R0
.org 0x1599
    LDI R2,0x03 ; audio_irq.asm:464      LDI R2,3
.org 0x159C
    CALL 0x1655 ; audio_irq.asm:465      CALL play_note
.org 0x159F
    RET ; audio_irq.asm:466      RET
.org 0x15A0
    LDI R1,0x1C ; audio_irq.asm:468      LDI R1,28
.org 0x15A3
    CMP R3,R1 ; audio_irq.asm:469      CMP R3,R1
.org 0x15A5
    BNE +21 ; audio_irq.asm:470      BNE step_next27
.org 0x15A7
    LDI R0,0x00 ; audio_irq.asm:471      LDI R0,0
.org 0x15AA
    ST [0xF202],R0 ; audio_irq.asm:472      ST [0xF202],R0
.org 0x15AE
    LDI R0,0x04 ; audio_irq.asm:473      LDI R0,4
.org 0x15B1
    ST [0x8014],R0 ; audio_irq.asm:474      ST [c_6972715F6761746530],R0
.org 0x15B5
    LDI R2,0x07 ; audio_irq.asm:475      LDI R2,7
.org 0x15B8
    CALL 0x1655 ; audio_irq.asm:476      CALL play_note
.org 0x15BB
    RET ; audio_irq.asm:477      RET
.org 0x15BC
    LDI R1,0x1D ; audio_irq.asm:479      LDI R1,29
.org 0x15BF
    CMP R3,R1 ; audio_irq.asm:480      CMP R3,R1
.org 0x15C1
    BNE +41 ; audio_irq.asm:481      BNE step_next28
.org 0x15C3
    LDI R0,0x00 ; audio_irq.asm:482      LDI R0,0
.org 0x15C6
    ST [0xF202],R0 ; audio_irq.asm:483      ST [0xF202],R0
.org 0x15CA
    LDI R0,0x04 ; audio_irq.asm:484      LDI R0,4
.org 0x15CD
    ST [0x8014],R0 ; audio_irq.asm:485      ST [c_6972715F6761746530],R0
.org 0x15D1
    LDI R2,0x09 ; audio_irq.asm:486      LDI R2,9
.org 0x15D4
    CALL 0x1655 ; audio_irq.asm:487      CALL play_note
.org 0x15D7
    LDI R0,0x01 ; audio_irq.asm:488      LDI R0,1
.org 0x15DA
    ST [0xF202],R0 ; audio_irq.asm:489      ST [0xF202],R0
.org 0x15DE
    LDI R0,0x08 ; audio_irq.asm:490      LDI R0,8
.org 0x15E1
    ST [0x8015],R0 ; audio_irq.asm:491      ST [c_6972715F6761746531],R0
.org 0x15E5
    LDI R2,0x01 ; audio_irq.asm:492      LDI R2,1
.org 0x15E8
    CALL 0x1655 ; audio_irq.asm:493      CALL play_note
.org 0x15EB
    RET ; audio_irq.asm:494      RET
.org 0x15EC
    LDI R1,0x1E ; audio_irq.asm:496      LDI R1,30
.org 0x15EF
    CMP R3,R1 ; audio_irq.asm:497      CMP R3,R1
.org 0x15F1
    BNE +21 ; audio_irq.asm:498      BNE step_next29
.org 0x15F3
    LDI R0,0x00 ; audio_irq.asm:499      LDI R0,0
.org 0x15F6
    ST [0xF202],R0 ; audio_irq.asm:500      ST [0xF202],R0
.org 0x15FA
    LDI R0,0x04 ; audio_irq.asm:501      LDI R0,4
.org 0x15FD
    ST [0x8014],R0 ; audio_irq.asm:502      ST [c_6972715F6761746530],R0
.org 0x1601
    LDI R2,0x0B ; audio_irq.asm:503      LDI R2,11
.org 0x1604
    CALL 0x1655 ; audio_irq.asm:504      CALL play_note
.org 0x1607
    RET ; audio_irq.asm:505      RET
.org 0x1608
    LDI R1,0x1F ; audio_irq.asm:507      LDI R1,31
.org 0x160B
    CMP R3,R1 ; audio_irq.asm:508      CMP R3,R1
.org 0x160D
    BNE +41 ; audio_irq.asm:509      BNE step_next30
.org 0x160F
    LDI R0,0x00 ; audio_irq.asm:510      LDI R0,0
.org 0x1612
    ST [0xF202],R0 ; audio_irq.asm:511      ST [0xF202],R0
.org 0x1616
    LDI R0,0x04 ; audio_irq.asm:512      LDI R0,4
.org 0x1619
    ST [0x8014],R0 ; audio_irq.asm:513      ST [c_6972715F6761746530],R0
.org 0x161D
    LDI R2,0x09 ; audio_irq.asm:514      LDI R2,9
.org 0x1620
    CALL 0x1655 ; audio_irq.asm:515      CALL play_note
.org 0x1623
    LDI R0,0x01 ; audio_irq.asm:516      LDI R0,1
.org 0x1626
    ST [0xF202],R0 ; audio_irq.asm:517      ST [0xF202],R0
.org 0x162A
    LDI R0,0x08 ; audio_irq.asm:518      LDI R0,8
.org 0x162D
    ST [0x8015],R0 ; audio_irq.asm:519      ST [c_6972715F6761746531],R0
.org 0x1631
    LDI R2,0x01 ; audio_irq.asm:520      LDI R2,1
.org 0x1634
    CALL 0x1655 ; audio_irq.asm:521      CALL play_note
.org 0x1637
    RET ; audio_irq.asm:522      RET
.org 0x1638
    LDI R1,0x00 ; audio_irq.asm:524      LDI R1,0
.org 0x163B
    CMP R3,R1 ; audio_irq.asm:525      CMP R3,R1
.org 0x163D
    BNE +21 ; audio_irq.asm:526      BNE step_next31
.org 0x163F
    LDI R0,0x00 ; audio_irq.asm:527      LDI R0,0
.org 0x1642
    ST [0xF202],R0 ; audio_irq.asm:528      ST [0xF202],R0
.org 0x1646
    LDI R0,0x04 ; audio_irq.asm:529      LDI R0,4
.org 0x1649
    ST [0x8014],R0 ; audio_irq.asm:530      ST [c_6972715F6761746530],R0
.org 0x164D
    LDI R2,0x00 ; audio_irq.asm:531      LDI R2,0
.org 0x1650
    CALL 0x1655 ; audio_irq.asm:532      CALL play_note
.org 0x1653
    RET ; audio_irq.asm:533      RET
.org 0x1654
    RET ; audio_irq.asm:535      RET
.org 0x1655
    LDI R1,0x00 ; audio_irq.asm:537      LDI R1,0
.org 0x1658
    CMP R2,R1 ; audio_irq.asm:538      CMP R2,R1
.org 0x165A
    BNE +8 ; audio_irq.asm:539      BNE note_next0
.org 0x165C
    LDI R0,0x04 ; audio_irq.asm:540      LDI R0,4
.org 0x165F
    ST [0xF213],R0 ; audio_irq.asm:541      ST [0xF213],R0
.org 0x1663
    RET ; audio_irq.asm:542      RET
.org 0x1664
    LDI R1,0x01 ; audio_irq.asm:544      LDI R1,1
.org 0x1667
    CMP R2,R1 ; audio_irq.asm:545      CMP R2,R1
.org 0x1669
    BNE +29 ; audio_irq.asm:546      BNE note_next1
.org 0x166B
    LDI R0,0x9A ; audio_irq.asm:547      LDI R0,154
.org 0x166E
    ST [0xF210],R0 ; audio_irq.asm:548      ST [0xf210],R0
.org 0x1672
    LDI R0,0xB2 ; audio_irq.asm:549      LDI R0,178
.org 0x1675
    ST [0xF211],R0 ; audio_irq.asm:550      ST [0xf211],R0
.org 0x1679
    LDI R0,0x00 ; audio_irq.asm:551      LDI R0,0
.org 0x167C
    ST [0xF212],R0 ; audio_irq.asm:552      ST [0xf212],R0
.org 0x1680
    LDI R0,0x03 ; audio_irq.asm:553      LDI R0,3
.org 0x1683
    ST [0xF213],R0 ; audio_irq.asm:554      ST [0xF213],R0
.org 0x1687
    RET ; audio_irq.asm:555      RET
.org 0x1688
    LDI R1,0x02 ; audio_irq.asm:557      LDI R1,2
.org 0x168B
    CMP R2,R1 ; audio_irq.asm:558      CMP R2,R1
.org 0x168D
    BNE +29 ; audio_irq.asm:559      BNE note_next2
.org 0x168F
    LDI R0,0x7A ; audio_irq.asm:560      LDI R0,122
.org 0x1692
    ST [0xF210],R0 ; audio_irq.asm:561      ST [0xf210],R0
.org 0x1696
    LDI R0,0xC8 ; audio_irq.asm:562      LDI R0,200
.org 0x1699
    ST [0xF211],R0 ; audio_irq.asm:563      ST [0xf211],R0
.org 0x169D
    LDI R0,0x00 ; audio_irq.asm:564      LDI R0,0
.org 0x16A0
    ST [0xF212],R0 ; audio_irq.asm:565      ST [0xf212],R0
.org 0x16A4
    LDI R0,0x03 ; audio_irq.asm:566      LDI R0,3
.org 0x16A7
    ST [0xF213],R0 ; audio_irq.asm:567      ST [0xF213],R0
.org 0x16AB
    RET ; audio_irq.asm:568      RET
.org 0x16AC
    LDI R1,0x03 ; audio_irq.asm:570      LDI R1,3
.org 0x16AF
    CMP R2,R1 ; audio_irq.asm:571      CMP R2,R1
.org 0x16B1
    BNE +29 ; audio_irq.asm:572      BNE note_next3
.org 0x16B3
    LDI R0,0x07 ; audio_irq.asm:573      LDI R0,7
.org 0x16B6
    ST [0xF210],R0 ; audio_irq.asm:574      ST [0xf210],R0
.org 0x16BA
    LDI R0,0xE1 ; audio_irq.asm:575      LDI R0,225
.org 0x16BD
    ST [0xF211],R0 ; audio_irq.asm:576      ST [0xf211],R0
.org 0x16C1
    LDI R0,0x00 ; audio_irq.asm:577      LDI R0,0
.org 0x16C4
    ST [0xF212],R0 ; audio_irq.asm:578      ST [0xf212],R0
.org 0x16C8
    LDI R0,0x03 ; audio_irq.asm:579      LDI R0,3
.org 0x16CB
    ST [0xF213],R0 ; audio_irq.asm:580      ST [0xF213],R0
.org 0x16CF
    RET ; audio_irq.asm:581      RET
.org 0x16D0
    LDI R1,0x04 ; audio_irq.asm:583      LDI R1,4
.org 0x16D3
    CMP R2,R1 ; audio_irq.asm:584      CMP R2,R1
.org 0x16D5
    BNE +29 ; audio_irq.asm:585      BNE note_next4
.org 0x16D7
    LDI R0,0x9A ; audio_irq.asm:586      LDI R0,154
.org 0x16DA
    ST [0xF210],R0 ; audio_irq.asm:587      ST [0xf210],R0
.org 0x16DE
    LDI R0,0x0B ; audio_irq.asm:588      LDI R0,11
.org 0x16E1
    ST [0xF211],R0 ; audio_irq.asm:589      ST [0xf211],R0
.org 0x16E5
    LDI R0,0x01 ; audio_irq.asm:590      LDI R0,1
.org 0x16E8
    ST [0xF212],R0 ; audio_irq.asm:591      ST [0xf212],R0
.org 0x16EC
    LDI R0,0x03 ; audio_irq.asm:592      LDI R0,3
.org 0x16EF
    ST [0xF213],R0 ; audio_irq.asm:593      ST [0xF213],R0
.org 0x16F3
    RET ; audio_irq.asm:594      RET
.org 0x16F4
    LDI R1,0x05 ; audio_irq.asm:596      LDI R1,5
.org 0x16F7
    CMP R2,R1 ; audio_irq.asm:597      CMP R2,R1
.org 0x16F9
    BNE +29 ; audio_irq.asm:598      BNE note_next5
.org 0x16FB
    LDI R0,0x35 ; audio_irq.asm:599      LDI R0,53
.org 0x16FE
    ST [0xF210],R0 ; audio_irq.asm:600      ST [0xf210],R0
.org 0x1702
    LDI R0,0x65 ; audio_irq.asm:601      LDI R0,101
.org 0x1705
    ST [0xF211],R0 ; audio_irq.asm:602      ST [0xf211],R0
.org 0x1709
    LDI R0,0x01 ; audio_irq.asm:603      LDI R0,1
.org 0x170C
    ST [0xF212],R0 ; audio_irq.asm:604      ST [0xf212],R0
.org 0x1710
    LDI R0,0x03 ; audio_irq.asm:605      LDI R0,3
.org 0x1713
    ST [0xF213],R0 ; audio_irq.asm:606      ST [0xF213],R0
.org 0x1717
    RET ; audio_irq.asm:607      RET
.org 0x1718
    LDI R1,0x06 ; audio_irq.asm:609      LDI R1,6
.org 0x171B
    CMP R2,R1 ; audio_irq.asm:610      CMP R2,R1
.org 0x171D
    BNE +29 ; audio_irq.asm:611      BNE note_next6
.org 0x171F
    LDI R0,0x34 ; audio_irq.asm:612      LDI R0,52
.org 0x1722
    ST [0xF210],R0 ; audio_irq.asm:613      ST [0xf210],R0
.org 0x1726
    LDI R0,0x17 ; audio_irq.asm:614      LDI R0,23
.org 0x1729
    ST [0xF211],R0 ; audio_irq.asm:615      ST [0xf211],R0
.org 0x172D
    LDI R0,0x02 ; audio_irq.asm:616      LDI R0,2
.org 0x1730
    ST [0xF212],R0 ; audio_irq.asm:617      ST [0xf212],R0
.org 0x1734
    LDI R0,0x03 ; audio_irq.asm:618      LDI R0,3
.org 0x1737
    ST [0xF213],R0 ; audio_irq.asm:619      ST [0xF213],R0
.org 0x173B
    RET ; audio_irq.asm:620      RET
.org 0x173C
    LDI R1,0x07 ; audio_irq.asm:622      LDI R1,7
.org 0x173F
    CMP R2,R1 ; audio_irq.asm:623      CMP R2,R1
.org 0x1741
    BNE +29 ; audio_irq.asm:624      BNE note_next7
.org 0x1743
    LDI R0,0x51 ; audio_irq.asm:625      LDI R0,81
.org 0x1746
    ST [0xF210],R0 ; audio_irq.asm:626      ST [0xf210],R0
.org 0x174A
    LDI R0,0xA2 ; audio_irq.asm:627      LDI R0,162
.org 0x174D
    ST [0xF211],R0 ; audio_irq.asm:628      ST [0xf211],R0
.org 0x1751
    LDI R0,0x02 ; audio_irq.asm:629      LDI R0,2
.org 0x1754
    ST [0xF212],R0 ; audio_irq.asm:630      ST [0xf212],R0
.org 0x1758
    LDI R0,0x03 ; audio_irq.asm:631      LDI R0,3
.org 0x175B
    ST [0xF213],R0 ; audio_irq.asm:632      ST [0xF213],R0
.org 0x175F
    RET ; audio_irq.asm:633      RET
.org 0x1760
    LDI R1,0x08 ; audio_irq.asm:635      LDI R1,8
.org 0x1763
    CMP R2,R1 ; audio_irq.asm:636      CMP R2,R1
.org 0x1765
    BNE +29 ; audio_irq.asm:637      BNE note_next8
.org 0x1767
    LDI R0,0x6A ; audio_irq.asm:638      LDI R0,106
.org 0x176A
    ST [0xF210],R0 ; audio_irq.asm:639      ST [0xf210],R0
.org 0x176E
    LDI R0,0xCA ; audio_irq.asm:640      LDI R0,202
.org 0x1771
    ST [0xF211],R0 ; audio_irq.asm:641      ST [0xf211],R0
.org 0x1775
    LDI R0,0x02 ; audio_irq.asm:642      LDI R0,2
.org 0x1778
    ST [0xF212],R0 ; audio_irq.asm:643      ST [0xf212],R0
.org 0x177C
    LDI R0,0x03 ; audio_irq.asm:644      LDI R0,3
.org 0x177F
    ST [0xF213],R0 ; audio_irq.asm:645      ST [0xF213],R0
.org 0x1783
    RET ; audio_irq.asm:646      RET
.org 0x1784
    LDI R1,0x09 ; audio_irq.asm:648      LDI R1,9
.org 0x1787
    CMP R2,R1 ; audio_irq.asm:649      CMP R2,R1
.org 0x1789
    BNE +29 ; audio_irq.asm:650      BNE note_next9
.org 0x178B
    LDI R0,0xE7 ; audio_irq.asm:651      LDI R0,231
.org 0x178E
    ST [0xF210],R0 ; audio_irq.asm:652      ST [0xf210],R0
.org 0x1792
    LDI R0,0x21 ; audio_irq.asm:653      LDI R0,33
.org 0x1795
    ST [0xF211],R0 ; audio_irq.asm:654      ST [0xf211],R0
.org 0x1799
    LDI R0,0x03 ; audio_irq.asm:655      LDI R0,3
.org 0x179C
    ST [0xF212],R0 ; audio_irq.asm:656      ST [0xf212],R0
.org 0x17A0
    LDI R0,0x03 ; audio_irq.asm:657      LDI R0,3
.org 0x17A3
    ST [0xF213],R0 ; audio_irq.asm:658      ST [0xF213],R0
.org 0x17A7
    RET ; audio_irq.asm:659      RET
.org 0x17A8
    LDI R1,0x0A ; audio_irq.asm:661      LDI R1,10
.org 0x17AB
    CMP R2,R1 ; audio_irq.asm:662      CMP R2,R1
.org 0x17AD
    BNE +29 ; audio_irq.asm:663      BNE note_next10
.org 0x17AF
    LDI R0,0x1A ; audio_irq.asm:664      LDI R0,26
.org 0x17B2
    ST [0xF210],R0 ; audio_irq.asm:665      ST [0xf210],R0
.org 0x17B6
    LDI R0,0x84 ; audio_irq.asm:666      LDI R0,132
.org 0x17B9
    ST [0xF211],R0 ; audio_irq.asm:667      ST [0xf211],R0
.org 0x17BD
    LDI R0,0x03 ; audio_irq.asm:668      LDI R0,3
.org 0x17C0
    ST [0xF212],R0 ; audio_irq.asm:669      ST [0xf212],R0
.org 0x17C4
    LDI R0,0x03 ; audio_irq.asm:670      LDI R0,3
.org 0x17C7
    ST [0xF213],R0 ; audio_irq.asm:671      ST [0xF213],R0
.org 0x17CB
    RET ; audio_irq.asm:672      RET
.org 0x17CC
    LDI R1,0x0B ; audio_irq.asm:674      LDI R1,11
.org 0x17CF
    CMP R2,R1 ; audio_irq.asm:675      CMP R2,R1
.org 0x17D1
    BNE +29 ; audio_irq.asm:676      BNE note_next11
.org 0x17D3
    LDI R0,0xA0 ; audio_irq.asm:677      LDI R0,160
.org 0x17D6
    ST [0xF210],R0 ; audio_irq.asm:678      ST [0xf210],R0
.org 0x17DA
    LDI R0,0xB9 ; audio_irq.asm:679      LDI R0,185
.org 0x17DD
    ST [0xF211],R0 ; audio_irq.asm:680      ST [0xf211],R0
.org 0x17E1
    LDI R0,0x03 ; audio_irq.asm:681      LDI R0,3
.org 0x17E4
    ST [0xF212],R0 ; audio_irq.asm:682      ST [0xf212],R0
.org 0x17E8
    LDI R0,0x03 ; audio_irq.asm:683      LDI R0,3
.org 0x17EB
    ST [0xF213],R0 ; audio_irq.asm:684      ST [0xF213],R0
.org 0x17EF
    RET ; audio_irq.asm:685      RET
.org 0x17F0
    LDI R1,0x0C ; audio_irq.asm:687      LDI R1,12
.org 0x17F3
    CMP R2,R1 ; audio_irq.asm:688      CMP R2,R1
.org 0x17F5
    BNE +29 ; audio_irq.asm:689      BNE note_next12
.org 0x17F7
    LDI R0,0x69 ; audio_irq.asm:690      LDI R0,105
.org 0x17FA
    ST [0xF210],R0 ; audio_irq.asm:691      ST [0xf210],R0
.org 0x17FE
    LDI R0,0x2E ; audio_irq.asm:692      LDI R0,46
.org 0x1801
    ST [0xF211],R0 ; audio_irq.asm:693      ST [0xf211],R0
.org 0x1805
    LDI R0,0x04 ; audio_irq.asm:694      LDI R0,4
.org 0x1808
    ST [0xF212],R0 ; audio_irq.asm:695      ST [0xf212],R0
.org 0x180C
    LDI R0,0x03 ; audio_irq.asm:696      LDI R0,3
.org 0x180F
    ST [0xF213],R0 ; audio_irq.asm:697      ST [0xF213],R0
.org 0x1813
    RET ; audio_irq.asm:698      RET
.org 0x1814
    LDI R1,0x0D ; audio_irq.asm:700      LDI R1,13
.org 0x1817
    CMP R2,R1 ; audio_irq.asm:701      CMP R2,R1
.org 0x1819
    BNE +29 ; audio_irq.asm:702      BNE note_next13
.org 0x181B
    LDI R0,0x7E ; audio_irq.asm:703      LDI R0,126
.org 0x181E
    ST [0xF210],R0 ; audio_irq.asm:704      ST [0xf210],R0
.org 0x1822
    LDI R0,0xB1 ; audio_irq.asm:705      LDI R0,177
.org 0x1825
    ST [0xF211],R0 ; audio_irq.asm:706      ST [0xf211],R0
.org 0x1829
    LDI R0,0x04 ; audio_irq.asm:707      LDI R0,4
.org 0x182C
    ST [0xF212],R0 ; audio_irq.asm:708      ST [0xf212],R0
.org 0x1830
    LDI R0,0x03 ; audio_irq.asm:709      LDI R0,3
.org 0x1833
    ST [0xF213],R0 ; audio_irq.asm:710      ST [0xF213],R0
.org 0x1837
    RET ; audio_irq.asm:711      RET
.org 0x1838
    LDI R1,0x0E ; audio_irq.asm:713      LDI R1,14
.org 0x183B
    CMP R2,R1 ; audio_irq.asm:714      CMP R2,R1
.org 0x183D
    BNE +29 ; audio_irq.asm:715      BNE note_next14
.org 0x183F
    LDI R0,0xA1 ; audio_irq.asm:716      LDI R0,161
.org 0x1842
    ST [0xF210],R0 ; audio_irq.asm:717      ST [0xf210],R0
.org 0x1846
    LDI R0,0x44 ; audio_irq.asm:718      LDI R0,68
.org 0x1849
    ST [0xF211],R0 ; audio_irq.asm:719      ST [0xf211],R0
.org 0x184D
    LDI R0,0x05 ; audio_irq.asm:720      LDI R0,5
.org 0x1850
    ST [0xF212],R0 ; audio_irq.asm:721      ST [0xf212],R0
.org 0x1854
    LDI R0,0x03 ; audio_irq.asm:722      LDI R0,3
.org 0x1857
    ST [0xF213],R0 ; audio_irq.asm:723      ST [0xF213],R0
.org 0x185B
    RET ; audio_irq.asm:724      RET
.org 0x185C
    LDI R1,0x0F ; audio_irq.asm:726      LDI R1,15
.org 0x185F
    CMP R2,R1 ; audio_irq.asm:727      CMP R2,R1
.org 0x1861
    BNE +29 ; audio_irq.asm:728      BNE note_next15
.org 0x1863
    LDI R0,0xD3 ; audio_irq.asm:729      LDI R0,211
.org 0x1866
    ST [0xF210],R0 ; audio_irq.asm:730      ST [0xf210],R0
.org 0x186A
    LDI R0,0x94 ; audio_irq.asm:731      LDI R0,148
.org 0x186D
    ST [0xF211],R0 ; audio_irq.asm:732      ST [0xf211],R0
.org 0x1871
    LDI R0,0x05 ; audio_irq.asm:733      LDI R0,5
.org 0x1874
    ST [0xF212],R0 ; audio_irq.asm:734      ST [0xf212],R0
.org 0x1878
    LDI R0,0x03 ; audio_irq.asm:735      LDI R0,3
.org 0x187B
    ST [0xF213],R0 ; audio_irq.asm:736      ST [0xF213],R0
.org 0x187F
    RET ; audio_irq.asm:737      RET
.org 0x1880
    RET ; audio_irq.asm:739      RET
.org 0x1881
    RET ; debris.c:26      RET
.org 0x1882
    HALT ; debris.c:28      HALT
.org 0x1883
    JR -3 ; debris.c:29      JR __frame_fault
.org 0x1885
    LDI16 RP0,0x80C8 ; font.c:9      LDI16 RP0,c_666F6E745F726F7773
.org 0x1889
    LDI16 RP1,0x18A5 ; font.c:10      LDI16 RP1,init_0
.org 0x188D
    LDI16 RP2,0x00FC ; font.c:11      LDI16 RP2,252
.org 0x1891
    PUSH16 RP3 ; font.c:12      PUSH16 RP3
.org 0x1893
    LDX R6,[RP1] ; font.c:14      LDX R6,[RP1]
.org 0x1895
    STX [RP0],R6 ; font.c:15      STX [RP0],R6
.org 0x1897
    INC16 RP0 ; font.c:16      INC16 RP0
.org 0x1899
    INC16 RP1 ; font.c:17      INC16 RP1
.org 0x189B
    DEC16 RP2 ; font.c:18      DEC16 RP2
.org 0x189D
    BNE -12 ; font.c:19      BNE L_1
.org 0x189F
    POP16 RP3 ; font.c:20      POP16 RP3
.org 0x18A1
    RET ; font.c:21      RET
.org 0x18A2
    HALT ; font.c:23      HALT
.org 0x18A3
    JR -3 ; font.c:24      JR __frame_fault
.org 0x18A5
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x18B5
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x18C5
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x18D5
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x18E5
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x18F5
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x1905
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x1915
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x1925
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x1935
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x1945
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x1955
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x1965
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x1975
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x1985
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x1995
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x19A1
    LDI16 RP1,0x0008 ; main.c:127      LDI16 RP1,8
.org 0x19A5
    SUB16 RP3,RP1 ; main.c:128      SUB16 RP3,RP1
.org 0x19A7
    LDI16 RP1,0xA000 ; main.c:129      LDI16 RP1,0xA000
.org 0x19AB
    CMP16 RP3,RP1 ; main.c:130      CMP16 RP3,RP1
.org 0x19AD
    BHS +3 ; main.c:131      BHS +3
.org 0x19AF
    JMP 0x2321 ; main.c:132      JMP __frame_fault
.org 0x19B2
    LDI16 RP0,0x0001 ; main.c:134      LDI16 RP0,0x0001
.org 0x19B6
    LDI R1,0x00 ; main.c:135      LDI R1,0
.org 0x19B9
    ST [0x8212],R0 ; main.c:136      ST [c_6D656E75+0],R0
.org 0x19BD
    LDI16 RP0,0x83B7 ; main.c:138      LDI16 RP0,c_736C6F706573
.org 0x19C1
    LDI16 RP1,0x2324 ; main.c:139      LDI16 RP1,init_0
.org 0x19C5
    LDI16 RP2,0x0012 ; main.c:140      LDI16 RP2,18
.org 0x19C9
    PUSH16 RP3 ; main.c:141      PUSH16 RP3
.org 0x19CB
    LDX R6,[RP1] ; main.c:143      LDX R6,[RP1]
.org 0x19CD
    STX [RP0],R6 ; main.c:144      STX [RP0],R6
.org 0x19CF
    INC16 RP0 ; main.c:145      INC16 RP0
.org 0x19D1
    INC16 RP1 ; main.c:146      INC16 RP1
.org 0x19D3
    DEC16 RP2 ; main.c:147      DEC16 RP2
.org 0x19D5
    BNE -12 ; main.c:148      BNE L_1
.org 0x19D7
    POP16 RP3 ; main.c:149      POP16 RP3
.org 0x19D9
    LDI16 RP1,0x0008 ; main.c:150      LDI16 RP1,8
.org 0x19DD
    ADD16 RP3,RP1 ; main.c:151      ADD16 RP3,RP1
.org 0x19DF
    RET ; main.c:152      RET
.org 0x19E0
    LDI16 RP1,0x0008 ; main.c:156      LDI16 RP1,8
.org 0x19E4
    SUB16 RP3,RP1 ; main.c:157      SUB16 RP3,RP1
.org 0x19E6
    LDI16 RP1,0xA000 ; main.c:158      LDI16 RP1,0xA000
.org 0x19EA
    CMP16 RP3,RP1 ; main.c:159      CMP16 RP3,RP1
.org 0x19EC
    BHS +3 ; main.c:160      BHS +3
.org 0x19EE
    JMP 0x2321 ; main.c:161      JMP __frame_fault
.org 0x19F1
    LDS16 RP0,[SP+6] ; main.c:162      LDS16 RP0,[SP+6]
.org 0x19F4
    STXI16 [RP3+0],RP0 ; main.c:163      STXI16 [RP3+0],RP0
.org 0x19F7
    LDS16 RP0,[SP+4] ; main.c:164      LDS16 RP0,[SP+4]
.org 0x19FA
    STXI16 [RP3+2],RP0 ; main.c:165      STXI16 [RP3+2],RP0
.org 0x19FD
    LDS16 RP0,[SP+2] ; main.c:166      LDS16 RP0,[SP+2]
.org 0x1A00
    STXI [RP3+4],R0 ; main.c:167      STXI [RP3+4],R0
.org 0x1A03
    LDI16 RP0,0x833F ; main.c:170      LDI16 RP0,c_616C697665
.org 0x1A07
    LDXI R2,[RP3+4] ; main.c:171      LDXI R2,[RP3+4]
.org 0x1A0A
    LDI R3,0x00 ; main.c:172      LDI R3,0
.org 0x1A0D
    ADD16 RP0,RP1 ; main.c:173      ADD16 RP0,RP1
.org 0x1A0F
    LDX R0,[RP0] ; main.c:174      LDX R0,[RP0]
.org 0x1A11
    LDI R1,0x00 ; main.c:175      LDI R1,0
.org 0x1A14
    OR R0,R1 ; main.c:176      OR R0,R1
.org 0x1A16
    BEQ +68 ; main.c:177      BEQ L_11
.org 0x1A18
    LDXI16 RP0,[RP3+0] ; main.c:179      LDXI16 RP0,[RP3+0]
.org 0x1A1B
    LDI16 RP1,0x0007 ; main.c:180      LDI16 RP1,0x0007
.org 0x1A1F
    ADD16 RP0,RP1 ; main.c:181      ADD16 RP0,RP1
.org 0x1A21
    PUSH16 RP0 ; main.c:182      PUSH16 RP0
.org 0x1A23
    LDI16 RP0,0x82AF ; main.c:183      LDI16 RP0,c_6278
.org 0x1A27
    LDXI R2,[RP3+4] ; main.c:184      LDXI R2,[RP3+4]
.org 0x1A2A
    LDI R3,0x00 ; main.c:185      LDI R3,0
.org 0x1A2D
    ADD16 RP0,RP1 ; main.c:186      ADD16 RP0,RP1
.org 0x1A2F
    LDX R0,[RP0] ; main.c:187      LDX R0,[RP0]
.org 0x1A31
    LDI R1,0x00 ; main.c:188      LDI R1,0
.org 0x1A34
    SHL R0 ; main.c:189      SHL R0
.org 0x1A36
    RCL R1 ; main.c:190      RCL R1
.org 0x1A38
    SHL R0 ; main.c:191      SHL R0
.org 0x1A3A
    RCL R1 ; main.c:192      RCL R1
.org 0x1A3C
    SHL R0 ; main.c:193      SHL R0
.org 0x1A3E
    RCL R1 ; main.c:194      RCL R1
.org 0x1A40
    MOV16 RP1,RP0 ; main.c:195      MOV16 RP1,RP0
.org 0x1A42
    POP16 RP0 ; main.c:196      POP16 RP0
.org 0x1A44
    CMP16 RP0,RP1 ; main.c:197      CMP16 RP0,RP1
.org 0x1A46
    LDI16 RP0,0x0001 ; main.c:198      LDI16 RP0,1
.org 0x1A4A
    BGE +4 ; main.c:199      BGE +4
.org 0x1A4C
    LDI16 RP0,0x0000 ; main.c:200      LDI16 RP0,0
.org 0x1A50
    OR R0,R1 ; main.c:201      OR R0,R1
.org 0x1A52
    LDI16 RP0,0x0000 ; main.c:202      LDI16 RP0,0
.org 0x1A56
    BEQ +2 ; main.c:203      BEQ +2
.org 0x1A58
    INC16 RP0 ; main.c:204      INC16 RP0
.org 0x1A5A
    JR +4 ; main.c:205      JR L_12
.org 0x1A5C
    LDI16 RP0,0x0000 ; main.c:207      LDI16 RP0,0
.org 0x1A60
    OR R0,R1 ; main.c:209      OR R0,R1
.org 0x1A62
    BEQ +68 ; main.c:210      BEQ L_9
.org 0x1A64
    LDXI16 RP0,[RP3+0] ; main.c:212      LDXI16 RP0,[RP3+0]
.org 0x1A67
    PUSH16 RP0 ; main.c:213      PUSH16 RP0
.org 0x1A69
    LDI16 RP0,0x82AF ; main.c:214      LDI16 RP0,c_6278
.org 0x1A6D
    LDXI R2,[RP3+4] ; main.c:215      LDXI R2,[RP3+4]
.org 0x1A70
    LDI R3,0x00 ; main.c:216      LDI R3,0
.org 0x1A73
    ADD16 RP0,RP1 ; main.c:217      ADD16 RP0,RP1
.org 0x1A75
    LDX R0,[RP0] ; main.c:218      LDX R0,[RP0]
.org 0x1A77
    LDI R1,0x00 ; main.c:219      LDI R1,0
.org 0x1A7A
    SHL R0 ; main.c:220      SHL R0
.org 0x1A7C
    RCL R1 ; main.c:221      RCL R1
.org 0x1A7E
    SHL R0 ; main.c:222      SHL R0
.org 0x1A80
    RCL R1 ; main.c:223      RCL R1
.org 0x1A82
    SHL R0 ; main.c:224      SHL R0
.org 0x1A84
    RCL R1 ; main.c:225      RCL R1
.org 0x1A86
    LDI16 RP1,0x0008 ; main.c:226      LDI16 RP1,0x0008
.org 0x1A8A
    ADD16 RP0,RP1 ; main.c:227      ADD16 RP0,RP1
.org 0x1A8C
    MOV16 RP1,RP0 ; main.c:228      MOV16 RP1,RP0
.org 0x1A8E
    POP16 RP0 ; main.c:229      POP16 RP0
.org 0x1A90
    CMP16 RP0,RP1 ; main.c:230      CMP16 RP0,RP1
.org 0x1A92
    LDI16 RP0,0x0001 ; main.c:231      LDI16 RP0,1
.org 0x1A96
    BLT +4 ; main.c:232      BLT +4
.org 0x1A98
    LDI16 RP0,0x0000 ; main.c:233      LDI16 RP0,0
.org 0x1A9C
    OR R0,R1 ; main.c:234      OR R0,R1
.org 0x1A9E
    LDI16 RP0,0x0000 ; main.c:235      LDI16 RP0,0
.org 0x1AA2
    BEQ +2 ; main.c:236      BEQ +2
.org 0x1AA4
    INC16 RP0 ; main.c:237      INC16 RP0
.org 0x1AA6
    JR +4 ; main.c:238      JR L_10
.org 0x1AA8
    LDI16 RP0,0x0000 ; main.c:240      LDI16 RP0,0
.org 0x1AAC
    OR R0,R1 ; main.c:242      OR R0,R1
.org 0x1AAE
    BEQ +68 ; main.c:243      BEQ L_7
.org 0x1AB0
    LDXI16 RP0,[RP3+2] ; main.c:245      LDXI16 RP0,[RP3+2]
.org 0x1AB3
    LDI16 RP1,0x0007 ; main.c:246      LDI16 RP1,0x0007
.org 0x1AB7
    ADD16 RP0,RP1 ; main.c:247      ADD16 RP0,RP1
.org 0x1AB9
    PUSH16 RP0 ; main.c:248      PUSH16 RP0
.org 0x1ABB
    LDI16 RP0,0x82DF ; main.c:249      LDI16 RP0,c_6279
.org 0x1ABF
    LDXI R2,[RP3+4] ; main.c:250      LDXI R2,[RP3+4]
.org 0x1AC2
    LDI R3,0x00 ; main.c:251      LDI R3,0
.org 0x1AC5
    ADD16 RP0,RP1 ; main.c:252      ADD16 RP0,RP1
.org 0x1AC7
    LDX R0,[RP0] ; main.c:253      LDX R0,[RP0]
.org 0x1AC9
    LDI R1,0x00 ; main.c:254      LDI R1,0
.org 0x1ACC
    SHL R0 ; main.c:255      SHL R0
.org 0x1ACE
    RCL R1 ; main.c:256      RCL R1
.org 0x1AD0
    SHL R0 ; main.c:257      SHL R0
.org 0x1AD2
    RCL R1 ; main.c:258      RCL R1
.org 0x1AD4
    SHL R0 ; main.c:259      SHL R0
.org 0x1AD6
    RCL R1 ; main.c:260      RCL R1
.org 0x1AD8
    MOV16 RP1,RP0 ; main.c:261      MOV16 RP1,RP0
.org 0x1ADA
    POP16 RP0 ; main.c:262      POP16 RP0
.org 0x1ADC
    CMP16 RP0,RP1 ; main.c:263      CMP16 RP0,RP1
.org 0x1ADE
    LDI16 RP0,0x0001 ; main.c:264      LDI16 RP0,1
.org 0x1AE2
    BGE +4 ; main.c:265      BGE +4
.org 0x1AE4
    LDI16 RP0,0x0000 ; main.c:266      LDI16 RP0,0
.org 0x1AE8
    OR R0,R1 ; main.c:267      OR R0,R1
.org 0x1AEA
    LDI16 RP0,0x0000 ; main.c:268      LDI16 RP0,0
.org 0x1AEE
    BEQ +2 ; main.c:269      BEQ +2
.org 0x1AF0
    INC16 RP0 ; main.c:270      INC16 RP0
.org 0x1AF2
    JR +4 ; main.c:271      JR L_8
.org 0x1AF4
    LDI16 RP0,0x0000 ; main.c:273      LDI16 RP0,0
.org 0x1AF8
    OR R0,R1 ; main.c:275      OR R0,R1
.org 0x1AFA
    BEQ +68 ; main.c:276      BEQ L_5
.org 0x1AFC
    LDXI16 RP0,[RP3+2] ; main.c:278      LDXI16 RP0,[RP3+2]
.org 0x1AFF
    PUSH16 RP0 ; main.c:279      PUSH16 RP0
.org 0x1B01
    LDI16 RP0,0x82DF ; main.c:280      LDI16 RP0,c_6279
.org 0x1B05
    LDXI R2,[RP3+4] ; main.c:281      LDXI R2,[RP3+4]
.org 0x1B08
    LDI R3,0x00 ; main.c:282      LDI R3,0
.org 0x1B0B
    ADD16 RP0,RP1 ; main.c:283      ADD16 RP0,RP1
.org 0x1B0D
    LDX R0,[RP0] ; main.c:284      LDX R0,[RP0]
.org 0x1B0F
    LDI R1,0x00 ; main.c:285      LDI R1,0
.org 0x1B12
    SHL R0 ; main.c:286      SHL R0
.org 0x1B14
    RCL R1 ; main.c:287      RCL R1
.org 0x1B16
    SHL R0 ; main.c:288      SHL R0
.org 0x1B18
    RCL R1 ; main.c:289      RCL R1
.org 0x1B1A
    SHL R0 ; main.c:290      SHL R0
.org 0x1B1C
    RCL R1 ; main.c:291      RCL R1
.org 0x1B1E
    LDI16 RP1,0x0008 ; main.c:292      LDI16 RP1,0x0008
.org 0x1B22
    ADD16 RP0,RP1 ; main.c:293      ADD16 RP0,RP1
.org 0x1B24
    MOV16 RP1,RP0 ; main.c:294      MOV16 RP1,RP0
.org 0x1B26
    POP16 RP0 ; main.c:295      POP16 RP0
.org 0x1B28
    CMP16 RP0,RP1 ; main.c:296      CMP16 RP0,RP1
.org 0x1B2A
    LDI16 RP0,0x0001 ; main.c:297      LDI16 RP0,1
.org 0x1B2E
    BLT +4 ; main.c:298      BLT +4
.org 0x1B30
    LDI16 RP0,0x0000 ; main.c:299      LDI16 RP0,0
.org 0x1B34
    OR R0,R1 ; main.c:300      OR R0,R1
.org 0x1B36
    LDI16 RP0,0x0000 ; main.c:301      LDI16 RP0,0
.org 0x1B3A
    BEQ +2 ; main.c:302      BEQ +2
.org 0x1B3C
    INC16 RP0 ; main.c:303      INC16 RP0
.org 0x1B3E
    JR +4 ; main.c:304      JR L_6
.org 0x1B40
    LDI16 RP0,0x0000 ; main.c:306      LDI16 RP0,0
.org 0x1B44
    LDI R1,0x00 ; main.c:308      LDI R1,0
.org 0x1B47
    JR +4 ; main.c:309      JR L_2
.org 0x1B49
    LDI16 RP0,0x0000 ; main.c:311      LDI16 RP0,0
.org 0x1B4D
    LDI16 RP1,0x0008 ; main.c:313      LDI16 RP1,8
.org 0x1B51
    ADD16 RP3,RP1 ; main.c:314      ADD16 RP3,RP1
.org 0x1B53
    RET ; main.c:315      RET
.org 0x1B54
    LDI16 RP1,0x0008 ; main.c:319      LDI16 RP1,8
.org 0x1B58
    SUB16 RP3,RP1 ; main.c:320      SUB16 RP3,RP1
.org 0x1B5A
    LDI16 RP1,0xA000 ; main.c:321      LDI16 RP1,0xA000
.org 0x1B5E
    CMP16 RP3,RP1 ; main.c:322      CMP16 RP3,RP1
.org 0x1B60
    BHS +3 ; main.c:323      BHS +3
.org 0x1B62
    JMP 0x2321 ; main.c:324      JMP __frame_fault
.org 0x1B65
    LDS16 RP0,[SP+4] ; main.c:325      LDS16 RP0,[SP+4]
.org 0x1B68
    STXI [RP3+0],R0 ; main.c:326      STXI [RP3+0],R0
.org 0x1B6B
    LDS16 RP0,[SP+2] ; main.c:327      LDS16 RP0,[SP+2]
.org 0x1B6E
    STXI [RP3+1],R0 ; main.c:328      STXI [RP3+1],R0
.org 0x1B71
    LDI16 RP0,0x0000 ; main.c:332      LDI16 RP0,0x0000
.org 0x1B75
    LDI R1,0x00 ; main.c:333      LDI R1,0
.org 0x1B78
    STXI [RP3+2],R0 ; main.c:334      STXI [RP3+2],R0
.org 0x1B7B
    LDXI R0,[RP3+2] ; main.c:336      LDXI R0,[RP3+2]
.org 0x1B7E
    LDI R1,0x00 ; main.c:337      LDI R1,0
.org 0x1B81
    LD R2,[0x836F] ; main.c:338      LD R2,[c_636F756E74]
.org 0x1B85
    LDI R3,0x00 ; main.c:339      LDI R3,0
.org 0x1B88
    CMP16 RP0,RP1 ; main.c:340      CMP16 RP0,RP1
.org 0x1B8A
    BLT +3 ; main.c:341      BLT +3
.org 0x1B8C
    JMP 0x1C30 ; main.c:342      JMP L_20
.org 0x1B8F
    LDI16 RP0,0x833F ; main.c:343      LDI16 RP0,c_616C697665
.org 0x1B93
    LDXI R2,[RP3+2] ; main.c:344      LDXI R2,[RP3+2]
.org 0x1B96
    LDI R3,0x00 ; main.c:345      LDI R3,0
.org 0x1B99
    ADD16 RP0,RP1 ; main.c:346      ADD16 RP0,RP1
.org 0x1B9B
    LDX R0,[RP0] ; main.c:347      LDX R0,[RP0]
.org 0x1B9D
    LDI R1,0x00 ; main.c:348      LDI R1,0
.org 0x1BA0
    OR R0,R1 ; main.c:349      OR R0,R1
.org 0x1BA2
    BEQ +47 ; main.c:350      BEQ L_25
.org 0x1BA4
    LDI16 RP0,0x82AF ; main.c:352      LDI16 RP0,c_6278
.org 0x1BA8
    LDXI R2,[RP3+2] ; main.c:353      LDXI R2,[RP3+2]
.org 0x1BAB
    LDI R3,0x00 ; main.c:354      LDI R3,0
.org 0x1BAE
    ADD16 RP0,RP1 ; main.c:355      ADD16 RP0,RP1
.org 0x1BB0
    LDX R0,[RP0] ; main.c:356      LDX R0,[RP0]
.org 0x1BB2
    LDI R1,0x00 ; main.c:357      LDI R1,0
.org 0x1BB5
    LDXI R2,[RP3+0] ; main.c:358      LDXI R2,[RP3+0]
.org 0x1BB8
    LDI R3,0x00 ; main.c:359      LDI R3,0
.org 0x1BBB
    CMP16 RP0,RP1 ; main.c:360      CMP16 RP0,RP1
.org 0x1BBD
    LDI16 RP0,0x0001 ; main.c:361      LDI16 RP0,1
.org 0x1BC1
    BEQ +4 ; main.c:362      BEQ +4
.org 0x1BC3
    LDI16 RP0,0x0000 ; main.c:363      LDI16 RP0,0
.org 0x1BC7
    OR R0,R1 ; main.c:364      OR R0,R1
.org 0x1BC9
    LDI16 RP0,0x0000 ; main.c:365      LDI16 RP0,0
.org 0x1BCD
    BEQ +2 ; main.c:366      BEQ +2
.org 0x1BCF
    INC16 RP0 ; main.c:367      INC16 RP0
.org 0x1BD1
    JR +4 ; main.c:368      JR L_26
.org 0x1BD3
    LDI16 RP0,0x0000 ; main.c:370      LDI16 RP0,0
.org 0x1BD7
    OR R0,R1 ; main.c:372      OR R0,R1
.org 0x1BD9
    BEQ +47 ; main.c:373      BEQ L_23
.org 0x1BDB
    LDI16 RP0,0x82DF ; main.c:375      LDI16 RP0,c_6279
.org 0x1BDF
    LDXI R2,[RP3+2] ; main.c:376      LDXI R2,[RP3+2]
.org 0x1BE2
    LDI R3,0x00 ; main.c:377      LDI R3,0
.org 0x1BE5
    ADD16 RP0,RP1 ; main.c:378      ADD16 RP0,RP1
.org 0x1BE7
    LDX R0,[RP0] ; main.c:379      LDX R0,[RP0]
.org 0x1BE9
    LDI R1,0x00 ; main.c:380      LDI R1,0
.org 0x1BEC
    LDXI R2,[RP3+1] ; main.c:381      LDXI R2,[RP3+1]
.org 0x1BEF
    LDI R3,0x00 ; main.c:382      LDI R3,0
.org 0x1BF2
    CMP16 RP0,RP1 ; main.c:383      CMP16 RP0,RP1
.org 0x1BF4
    LDI16 RP0,0x0001 ; main.c:384      LDI16 RP0,1
.org 0x1BF8
    BEQ +4 ; main.c:385      BEQ +4
.org 0x1BFA
    LDI16 RP0,0x0000 ; main.c:386      LDI16 RP0,0
.org 0x1BFE
    OR R0,R1 ; main.c:387      OR R0,R1
.org 0x1C00
    LDI16 RP0,0x0000 ; main.c:388      LDI16 RP0,0
.org 0x1C04
    BEQ +2 ; main.c:389      BEQ +2
.org 0x1C06
    INC16 RP0 ; main.c:390      INC16 RP0
.org 0x1C08
    JR +4 ; main.c:391      JR L_24
.org 0x1C0A
    LDI16 RP0,0x0000 ; main.c:393      LDI16 RP0,0
.org 0x1C0E
    OR R0,R1 ; main.c:395      OR R0,R1
.org 0x1C10
    BEQ +9 ; main.c:396      BEQ L_21
.org 0x1C12
    LDI16 RP0,0x0001 ; main.c:398      LDI16 RP0,0x0001
.org 0x1C16
    LDI R1,0x00 ; main.c:399      LDI R1,0
.org 0x1C19
    JR +34 ; main.c:400      JR L_13
.org 0x1C1B
    LDXI R0,[RP3+2] ; main.c:403      LDXI R0,[RP3+2]
.org 0x1C1E
    LDI R1,0x00 ; main.c:404      LDI R1,0
.org 0x1C21
    MOV16 RP2,RP0 ; main.c:405      MOV16 RP2,RP0
.org 0x1C23
    INC16 RP0 ; main.c:406      INC16 RP0
.org 0x1C25
    LDI R1,0x00 ; main.c:407      LDI R1,0
.org 0x1C28
    STXI [RP3+2],R0 ; main.c:408      STXI [RP3+2],R0
.org 0x1C2B
    MOV16 RP0,RP2 ; main.c:409      MOV16 RP0,RP2
.org 0x1C2D
    JMP 0x1B7B ; main.c:410      JMP L_18
.org 0x1C30
    LDI16 RP0,0x0000 ; main.c:413      LDI16 RP0,0x0000
.org 0x1C34
    LDI R1,0x00 ; main.c:414      LDI R1,0
.org 0x1C37
    JR +4 ; main.c:415      JR L_13
.org 0x1C39
    LDI16 RP0,0x0000 ; main.c:417      LDI16 RP0,0
.org 0x1C3D
    LDI16 RP1,0x0008 ; main.c:419      LDI16 RP1,8
.org 0x1C41
    ADD16 RP3,RP1 ; main.c:420      ADD16 RP3,RP1
.org 0x1C43
    RET ; main.c:421      RET
.org 0x1C44
    LDI16 RP1,0x000A ; main.c:425      LDI16 RP1,10
.org 0x1C48
    SUB16 RP3,RP1 ; main.c:426      SUB16 RP3,RP1
.org 0x1C4A
    LDI16 RP1,0xA000 ; main.c:427      LDI16 RP1,0xA000
.org 0x1C4E
    CMP16 RP3,RP1 ; main.c:428      CMP16 RP3,RP1
.org 0x1C50
    BHS +3 ; main.c:429      BHS +3
.org 0x1C52
    JMP 0x2321 ; main.c:430      JMP __frame_fault
.org 0x1C55
    CALL 0x2BC3 ; main.c:437      CALL c_6172745F696E6974
.org 0x1C58
    CALL 0x2B4B ; main.c:438      CALL c_726561645F73636F726573
.org 0x1C5B
    CALL 0x2C09 ; main.c:439      CALL c_617564696F5F696E6974
.org 0x1C5E
    CALL 0x2B5F ; main.c:440      CALL c_6D656E755F64726177
.org 0x1C61
    CALL 0x0F9D ; main.c:441      CALL c_61686E385F6D696C6C6973
.org 0x1C64
    STXI16 [RP3+8],RP0 ; main.c:442      STXI16 [RP3+8],RP0
.org 0x1C67
    LD R0,[0x8378] ; main.c:444      LD R0,[c_71756974]
.org 0x1C6B
    LDI R1,0x00 ; main.c:445      LDI R1,0
.org 0x1C6E
    OR R0,R1 ; main.c:446      OR R0,R1
.org 0x1C70
    LDI16 RP0,0x0000 ; main.c:447      LDI16 RP0,0
.org 0x1C74
    BNE +2 ; main.c:448      BNE +2
.org 0x1C76
    INC16 RP0 ; main.c:449      INC16 RP0
.org 0x1C78
    OR R0,R1 ; main.c:450      OR R0,R1
.org 0x1C7A
    BNE +3 ; main.c:451      BNE +3
.org 0x1C7C
    JMP 0x230A ; main.c:452      JMP L_38
.org 0x1C7F
    CALL 0x2F87 ; main.c:453      CALL c_61686E385F636F6E736F6C65325F6B6579
.org 0x1C82
    STXI16 [RP3+0],RP0 ; main.c:454      STXI16 [RP3+0],RP0
.org 0x1C85
    LDI16 RP0,0x0000 ; main.c:455      LDI16 RP0,0x0000
.org 0x1C89
    PUSH16 RP0 ; main.c:456      PUSH16 RP0
.org 0x1C8B
    CALL 0x0F97 ; main.c:457      CALL c_61686E385F706164
.org 0x1C8E
    ADJSP +2 ; main.c:458      ADJSP +2
.org 0x1C90
    STXI16 [RP3+2],RP0 ; main.c:459      STXI16 [RP3+2],RP0
.org 0x1C93
    LDXI16 RP0,[RP3+2] ; main.c:460      LDXI16 RP0,[RP3+2]
.org 0x1C96
    LDI16 RP1,0xFFFF ; main.c:461      LDI16 RP1,0xFFFF
.org 0x1C9A
    CMP16 RP0,RP1 ; main.c:462      CMP16 RP0,RP1
.org 0x1C9C
    BNE +7 ; main.c:463      BNE L_40
.org 0x1C9E
    LDI16 RP0,0x0000 ; main.c:465      LDI16 RP0,0x0000
.org 0x1CA2
    STXI16 [RP3+2],RP0 ; main.c:466      STXI16 [RP3+2],RP0
.org 0x1CA5
    LDXI16 RP0,[RP3+2] ; main.c:468      LDXI16 RP0,[RP3+2]
.org 0x1CA8
    PUSH16 RP0 ; main.c:469      PUSH16 RP0
.org 0x1CAA
    LD16 RP0,[0x8381] ; main.c:470      LD16 RP0,[c_6C617374706164]
.org 0x1CAE
    NOT R0 ; main.c:471      NOT R0
.org 0x1CB0
    NOT R1 ; main.c:472      NOT R1
.org 0x1CB2
    MOV16 RP1,RP0 ; main.c:473      MOV16 RP1,RP0
.org 0x1CB4
    POP16 RP0 ; main.c:474      POP16 RP0
.org 0x1CB6
    AND R0,R2 ; main.c:475      AND R0,R2
.org 0x1CB8
    AND R1,R3 ; main.c:476      AND R1,R3
.org 0x1CBA
    STXI16 [RP3+4],RP0 ; main.c:477      STXI16 [RP3+4],RP0
.org 0x1CBD
    LDXI16 RP0,[RP3+2] ; main.c:478      LDXI16 RP0,[RP3+2]
.org 0x1CC0
    ST16 [0x8381],RP0 ; main.c:479      ST16 [c_6C617374706164+0],RP0
.org 0x1CC4
    LDXI16 RP0,[RP3+0] ; main.c:480      LDXI16 RP0,[RP3+0]
.org 0x1CC7
    LDI16 RP1,0x001B ; main.c:481      LDI16 RP1,0x001B
.org 0x1CCB
    CMP16 RP0,RP1 ; main.c:482      CMP16 RP0,RP1
.org 0x1CCD
    BEQ +21 ; main.c:483      BEQ L_44
.org 0x1CCF
    LDXI16 RP0,[RP3+4] ; main.c:485      LDXI16 RP0,[RP3+4]
.org 0x1CD2
    ANDI R0,0x04 ; main.c:486      ANDI R0,4
.org 0x1CD5
    LDI R1,0x00 ; main.c:487      LDI R1,0
.org 0x1CD8
    OR R0,R1 ; main.c:488      OR R0,R1
.org 0x1CDA
    LDI16 RP0,0x0000 ; main.c:489      LDI16 RP0,0
.org 0x1CDE
    BEQ +2 ; main.c:490      BEQ +2
.org 0x1CE0
    INC16 RP0 ; main.c:491      INC16 RP0
.org 0x1CE2
    JR +4 ; main.c:492      JR L_45
.org 0x1CE4
    LDI16 RP0,0x0001 ; main.c:494      LDI16 RP0,1
.org 0x1CE8
    OR R0,R1 ; main.c:496      OR R0,R1
.org 0x1CEA
    BEQ +11 ; main.c:497      BEQ L_42
.org 0x1CEC
    LDI16 RP0,0x0001 ; main.c:499      LDI16 RP0,0x0001
.org 0x1CF0
    LDI R1,0x00 ; main.c:500      LDI R1,0
.org 0x1CF3
    ST [0x8378],R0 ; main.c:501      ST [c_71756974+0],R0
.org 0x1CF7
    LD R0,[0x8212] ; main.c:503      LD R0,[c_6D656E75]
.org 0x1CFB
    LDI R1,0x00 ; main.c:504      LDI R1,0
.org 0x1CFE
    OR R0,R1 ; main.c:505      OR R0,R1
.org 0x1D00
    BNE +3 ; main.c:506      BNE +3
.org 0x1D02
    JMP 0x1E20 ; main.c:507      JMP L_46
.org 0x1D05
    LDXI16 RP0,[RP3+0] ; main.c:508      LDXI16 RP0,[RP3+0]
.org 0x1D08
    LDI16 RP1,0x0101 ; main.c:509      LDI16 RP1,0x0101
.org 0x1D0C
    CMP16 RP0,RP1 ; main.c:510      CMP16 RP0,RP1
.org 0x1D0E
    BEQ +21 ; main.c:511      BEQ L_53
.org 0x1D10
    LDXI16 RP0,[RP3+4] ; main.c:513      LDXI16 RP0,[RP3+4]
.org 0x1D13
    ANDI R0,0x40 ; main.c:514      ANDI R0,64
.org 0x1D16
    LDI R1,0x00 ; main.c:515      LDI R1,0
.org 0x1D19
    OR R0,R1 ; main.c:516      OR R0,R1
.org 0x1D1B
    LDI16 RP0,0x0000 ; main.c:517      LDI16 RP0,0
.org 0x1D1F
    BEQ +2 ; main.c:518      BEQ +2
.org 0x1D21
    INC16 RP0 ; main.c:519      INC16 RP0
.org 0x1D23
    JR +4 ; main.c:520      JR L_54
.org 0x1D25
    LDI16 RP0,0x0001 ; main.c:522      LDI16 RP0,1
.org 0x1D29
    OR R0,R1 ; main.c:524      OR R0,R1
.org 0x1D2B
    BEQ +35 ; main.c:525      BEQ L_51
.org 0x1D2D
    LD R0,[0x8213] ; main.c:527      LD R0,[c_73656C6563746564]
.org 0x1D31
    LDI R1,0x00 ; main.c:528      LDI R1,0
.org 0x1D34
    LDI16 RP1,0x0000 ; main.c:529      LDI16 RP1,0x0000
.org 0x1D38
    CMP16 RP0,RP1 ; main.c:530      CMP16 RP0,RP1
.org 0x1D3A
    LDI16 RP0,0x0001 ; main.c:531      LDI16 RP0,1
.org 0x1D3E
    BGT +4 ; main.c:532      BGT +4
.org 0x1D40
    LDI16 RP0,0x0000 ; main.c:533      LDI16 RP0,0
.org 0x1D44
    OR R0,R1 ; main.c:534      OR R0,R1
.org 0x1D46
    LDI16 RP0,0x0000 ; main.c:535      LDI16 RP0,0
.org 0x1D4A
    BEQ +2 ; main.c:536      BEQ +2
.org 0x1D4C
    INC16 RP0 ; main.c:537      INC16 RP0
.org 0x1D4E
    JR +4 ; main.c:538      JR L_52
.org 0x1D50
    LDI16 RP0,0x0000 ; main.c:540      LDI16 RP0,0
.org 0x1D54
    OR R0,R1 ; main.c:542      OR R0,R1
.org 0x1D56
    BEQ +23 ; main.c:543      BEQ L_49
.org 0x1D58
    LD R0,[0x8213] ; main.c:545      LD R0,[c_73656C6563746564]
.org 0x1D5C
    LDI R1,0x00 ; main.c:546      LDI R1,0
.org 0x1D5F
    MOV16 RP2,RP0 ; main.c:547      MOV16 RP2,RP0
.org 0x1D61
    DEC16 RP0 ; main.c:548      DEC16 RP0
.org 0x1D63
    LDI R1,0x00 ; main.c:549      LDI R1,0
.org 0x1D66
    ST [0x8213],R0 ; main.c:550      ST [c_73656C6563746564+0],R0
.org 0x1D6A
    MOV16 RP0,RP2 ; main.c:551      MOV16 RP0,RP2
.org 0x1D6C
    CALL 0x2B5F ; main.c:552      CALL c_6D656E755F64726177
.org 0x1D6F
    LDXI16 RP0,[RP3+0] ; main.c:555      LDXI16 RP0,[RP3+0]
.org 0x1D72
    LDI16 RP1,0x0102 ; main.c:556      LDI16 RP1,0x0102
.org 0x1D76
    CMP16 RP0,RP1 ; main.c:557      CMP16 RP0,RP1
.org 0x1D78
    BEQ +21 ; main.c:558      BEQ L_60
.org 0x1D7A
    LDXI16 RP0,[RP3+4] ; main.c:560      LDXI16 RP0,[RP3+4]
.org 0x1D7D
    ANDI R0,0x80 ; main.c:561      ANDI R0,128
.org 0x1D80
    LDI R1,0x00 ; main.c:562      LDI R1,0
.org 0x1D83
    OR R0,R1 ; main.c:563      OR R0,R1
.org 0x1D85
    LDI16 RP0,0x0000 ; main.c:564      LDI16 RP0,0
.org 0x1D89
    BEQ +2 ; main.c:565      BEQ +2
.org 0x1D8B
    INC16 RP0 ; main.c:566      INC16 RP0
.org 0x1D8D
    JR +4 ; main.c:567      JR L_61
.org 0x1D8F
    LDI16 RP0,0x0001 ; main.c:569      LDI16 RP0,1
.org 0x1D93
    OR R0,R1 ; main.c:571      OR R0,R1
.org 0x1D95
    BEQ +35 ; main.c:572      BEQ L_58
.org 0x1D97
    LD R0,[0x8213] ; main.c:574      LD R0,[c_73656C6563746564]
.org 0x1D9B
    LDI R1,0x00 ; main.c:575      LDI R1,0
.org 0x1D9E
    LDI16 RP1,0x001D ; main.c:576      LDI16 RP1,0x001D
.org 0x1DA2
    CMP16 RP0,RP1 ; main.c:577      CMP16 RP0,RP1
.org 0x1DA4
    LDI16 RP0,0x0001 ; main.c:578      LDI16 RP0,1
.org 0x1DA8
    BLT +4 ; main.c:579      BLT +4
.org 0x1DAA
    LDI16 RP0,0x0000 ; main.c:580      LDI16 RP0,0
.org 0x1DAE
    OR R0,R1 ; main.c:581      OR R0,R1
.org 0x1DB0
    LDI16 RP0,0x0000 ; main.c:582      LDI16 RP0,0
.org 0x1DB4
    BEQ +2 ; main.c:583      BEQ +2
.org 0x1DB6
    INC16 RP0 ; main.c:584      INC16 RP0
.org 0x1DB8
    JR +4 ; main.c:585      JR L_59
.org 0x1DBA
    LDI16 RP0,0x0000 ; main.c:587      LDI16 RP0,0
.org 0x1DBE
    OR R0,R1 ; main.c:589      OR R0,R1
.org 0x1DC0
    BEQ +23 ; main.c:590      BEQ L_56
.org 0x1DC2
    LD R0,[0x8213] ; main.c:592      LD R0,[c_73656C6563746564]
.org 0x1DC6
    LDI R1,0x00 ; main.c:593      LDI R1,0
.org 0x1DC9
    MOV16 RP2,RP0 ; main.c:594      MOV16 RP2,RP0
.org 0x1DCB
    INC16 RP0 ; main.c:595      INC16 RP0
.org 0x1DCD
    LDI R1,0x00 ; main.c:596      LDI R1,0
.org 0x1DD0
    ST [0x8213],R0 ; main.c:597      ST [c_73656C6563746564+0],R0
.org 0x1DD4
    MOV16 RP0,RP2 ; main.c:598      MOV16 RP0,RP2
.org 0x1DD6
    CALL 0x2B5F ; main.c:599      CALL c_6D656E755F64726177
.org 0x1DD9
    LDXI16 RP0,[RP3+0] ; main.c:602      LDXI16 RP0,[RP3+0]
.org 0x1DDC
    LDI16 RP1,0x000A ; main.c:603      LDI16 RP1,0x000A
.org 0x1DE0
    CMP16 RP0,RP1 ; main.c:604      CMP16 RP0,RP1
.org 0x1DE2
    BEQ +21 ; main.c:605      BEQ L_65
.org 0x1DE4
    LDXI16 RP0,[RP3+4] ; main.c:607      LDXI16 RP0,[RP3+4]
.org 0x1DE7
    ANDI R0,0x08 ; main.c:608      ANDI R0,8
.org 0x1DEA
    LDI R1,0x00 ; main.c:609      LDI R1,0
.org 0x1DED
    OR R0,R1 ; main.c:610      OR R0,R1
.org 0x1DEF
    LDI16 RP0,0x0000 ; main.c:611      LDI16 RP0,0
.org 0x1DF3
    BEQ +2 ; main.c:612      BEQ +2
.org 0x1DF5
    INC16 RP0 ; main.c:613      INC16 RP0
.org 0x1DF7
    JR +4 ; main.c:614      JR L_66
.org 0x1DF9
    LDI16 RP0,0x0001 ; main.c:616      LDI16 RP0,1
.org 0x1DFD
    OR R0,R1 ; main.c:618      OR R0,R1
.org 0x1DFF
    BEQ +28 ; main.c:619      BEQ L_63
.org 0x1E01
    LDI16 RP0,0x0000 ; main.c:621      LDI16 RP0,0x0000
.org 0x1E05
    LDI R1,0x00 ; main.c:622      LDI R1,0
.org 0x1E08
    ST [0x8212],R0 ; main.c:623      ST [c_6D656E75+0],R0
.org 0x1E0C
    LD R0,[0x8213] ; main.c:624      LD R0,[c_73656C6563746564]
.org 0x1E10
    LDI R1,0x00 ; main.c:625      LDI R1,0
.org 0x1E13
    LDI R1,0x00 ; main.c:626      LDI R1,0
.org 0x1E16
    ST [0x8370],R0 ; main.c:627      ST [c_6C6576656C+0],R0
.org 0x1E1A
    CALL 0x2B87 ; main.c:628      CALL c_6C6F6164
.org 0x1E1D
    JMP 0x2307 ; main.c:631      JMP L_37
.org 0x1E20
    LDXI16 RP0,[RP3+0] ; main.c:634      LDXI16 RP0,[RP3+0]
.org 0x1E23
    LDI16 RP1,0x006D ; main.c:635      LDI16 RP1,0x006D
.org 0x1E27
    CMP16 RP0,RP1 ; main.c:636      CMP16 RP0,RP1
.org 0x1E29
    BEQ +31 ; main.c:637      BEQ L_70
.org 0x1E2B
    LDXI16 RP0,[RP3+0] ; main.c:639      LDXI16 RP0,[RP3+0]
.org 0x1E2E
    LDI16 RP1,0x004D ; main.c:640      LDI16 RP1,0x004D
.org 0x1E32
    CMP16 RP0,RP1 ; main.c:641      CMP16 RP0,RP1
.org 0x1E34
    LDI16 RP0,0x0001 ; main.c:642      LDI16 RP0,1
.org 0x1E38
    BEQ +4 ; main.c:643      BEQ +4
.org 0x1E3A
    LDI16 RP0,0x0000 ; main.c:644      LDI16 RP0,0
.org 0x1E3E
    OR R0,R1 ; main.c:645      OR R0,R1
.org 0x1E40
    LDI16 RP0,0x0000 ; main.c:646      LDI16 RP0,0
.org 0x1E44
    BEQ +2 ; main.c:647      BEQ +2
.org 0x1E46
    INC16 RP0 ; main.c:648      INC16 RP0
.org 0x1E48
    JR +4 ; main.c:649      JR L_71
.org 0x1E4A
    LDI16 RP0,0x0001 ; main.c:651      LDI16 RP0,1
.org 0x1E4E
    OR R0,R1 ; main.c:653      OR R0,R1
.org 0x1E50
    BEQ +31 ; main.c:654      BEQ L_68
.org 0x1E52
    LDI16 RP0,0x0001 ; main.c:656      LDI16 RP0,0x0001
.org 0x1E56
    LDI R1,0x00 ; main.c:657      LDI R1,0
.org 0x1E59
    ST [0x8212],R0 ; main.c:658      ST [c_6D656E75+0],R0
.org 0x1E5D
    LD R0,[0x8370] ; main.c:659      LD R0,[c_6C6576656C]
.org 0x1E61
    LDI R1,0x00 ; main.c:660      LDI R1,0
.org 0x1E64
    LDI R1,0x00 ; main.c:661      LDI R1,0
.org 0x1E67
    ST [0x8213],R0 ; main.c:662      ST [c_73656C6563746564+0],R0
.org 0x1E6B
    CALL 0x2B5F ; main.c:663      CALL c_6D656E755F64726177
.org 0x1E6E
    JMP 0x2307 ; main.c:664      JMP L_37
.org 0x1E71
    LD R0,[0x8376] ; main.c:667      LD R0,[c_666C69676874]
.org 0x1E75
    LDI R1,0x00 ; main.c:668      LDI R1,0
.org 0x1E78
    OR R0,R1 ; main.c:669      OR R0,R1
.org 0x1E7A
    BEQ +29 ; main.c:670      BEQ L_77
.org 0x1E7C
    LD R0,[0x82AB] ; main.c:672      LD R0,[c_75736564]
.org 0x1E80
    LDI R1,0x00 ; main.c:673      LDI R1,0
.org 0x1E83
    OR R0,R1 ; main.c:674      OR R0,R1
.org 0x1E85
    LDI16 RP0,0x0000 ; main.c:675      LDI16 RP0,0
.org 0x1E89
    BNE +2 ; main.c:676      BNE +2
.org 0x1E8B
    INC16 RP0 ; main.c:677      INC16 RP0
.org 0x1E8D
    OR R0,R1 ; main.c:678      OR R0,R1
.org 0x1E8F
    LDI16 RP0,0x0000 ; main.c:679      LDI16 RP0,0
.org 0x1E93
    BEQ +2 ; main.c:680      BEQ +2
.org 0x1E95
    INC16 RP0 ; main.c:681      INC16 RP0
.org 0x1E97
    JR +4 ; main.c:682      JR L_78
.org 0x1E99
    LDI16 RP0,0x0000 ; main.c:684      LDI16 RP0,0
.org 0x1E9D
    OR R0,R1 ; main.c:686      OR R0,R1
.org 0x1E9F
    BEQ +48 ; main.c:687      BEQ L_75
.org 0x1EA1
    LDXI16 RP0,[RP3+0] ; main.c:689      LDXI16 RP0,[RP3+0]
.org 0x1EA4
    LDI16 RP1,0x0020 ; main.c:690      LDI16 RP1,0x0020
.org 0x1EA8
    CMP16 RP0,RP1 ; main.c:691      CMP16 RP0,RP1
.org 0x1EAA
    BEQ +21 ; main.c:692      BEQ L_79
.org 0x1EAC
    LDXI16 RP0,[RP3+4] ; main.c:694      LDXI16 RP0,[RP3+4]
.org 0x1EAF
    LDI R0,0x00 ; main.c:695      LDI R0,0
.org 0x1EB2
    ANDI R1,0x01 ; main.c:696      ANDI R1,1
.org 0x1EB5
    OR R0,R1 ; main.c:697      OR R0,R1
.org 0x1EB7
    LDI16 RP0,0x0000 ; main.c:698      LDI16 RP0,0
.org 0x1EBB
    BEQ +2 ; main.c:699      BEQ +2
.org 0x1EBD
    INC16 RP0 ; main.c:700      INC16 RP0
.org 0x1EBF
    JR +4 ; main.c:701      JR L_80
.org 0x1EC1
    LDI16 RP0,0x0001 ; main.c:703      LDI16 RP0,1
.org 0x1EC5
    OR R0,R1 ; main.c:705      OR R0,R1
.org 0x1EC7
    LDI16 RP0,0x0000 ; main.c:706      LDI16 RP0,0
.org 0x1ECB
    BEQ +2 ; main.c:707      BEQ +2
.org 0x1ECD
    INC16 RP0 ; main.c:708      INC16 RP0
.org 0x1ECF
    JR +4 ; main.c:709      JR L_76
.org 0x1ED1
    LDI16 RP0,0x0000 ; main.c:711      LDI16 RP0,0
.org 0x1ED5
    OR R0,R1 ; main.c:713      OR R0,R1
.org 0x1ED7
    BEQ +115 ; main.c:714      BEQ L_73
.org 0x1ED9
    LDI16 RP0,0x0001 ; main.c:716      LDI16 RP0,0x0001
.org 0x1EDD
    LDI R1,0x00 ; main.c:717      LDI R1,0
.org 0x1EE0
    ST [0x82AB],R0 ; main.c:718      ST [c_75736564+0],R0
.org 0x1EE4
    LD R0,[0x82AA] ; main.c:719      LD R0,[c_68616D73746572]
.org 0x1EE8
    LDI R1,0x00 ; main.c:720      LDI R1,0
.org 0x1EEB
    LDI16 RP1,0x0001 ; main.c:721      LDI16 RP1,0x0001
.org 0x1EEF
    CMP16 RP0,RP1 ; main.c:722      CMP16 RP0,RP1
.org 0x1EF1
    BNE +37 ; main.c:723      BNE L_82
.org 0x1EF3
    LD16 RP0,[0x837D] ; main.c:725      LD16 RP0,[c_7678]
.org 0x1EF7
    LDI16 RP1,0x0020 ; main.c:726      LDI16 RP1,0x0020
.org 0x1EFB
    ADD16 RP0,RP1 ; main.c:727      ADD16 RP0,RP1
.org 0x1EFD
    ST16 [0x837D],RP0 ; main.c:728      ST16 [c_7678+0],RP0
.org 0x1F01
    LDI16 RP0,0x0002 ; main.c:729      LDI16 RP0,0x0002
.org 0x1F05
    LDI R1,0x00 ; main.c:730      LDI R1,0
.org 0x1F08
    PUSH16 RP0 ; main.c:731      PUSH16 RP0
.org 0x1F0A
    LDI16 RP0,0x000E ; main.c:732      LDI16 RP0,0x000E
.org 0x1F0E
    LDI R1,0x00 ; main.c:733      LDI R1,0
.org 0x1F11
    PUSH16 RP0 ; main.c:734      PUSH16 RP0
.org 0x1F13
    CALL 0x1088 ; main.c:735      CALL c_736F756E64
.org 0x1F16
    ADJSP +4 ; main.c:736      ADJSP +4
.org 0x1F18
    LD R0,[0x82AA] ; main.c:739      LD R0,[c_68616D73746572]
.org 0x1F1C
    LDI R1,0x00 ; main.c:740      LDI R1,0
.org 0x1F1F
    LDI16 RP1,0x0002 ; main.c:741      LDI16 RP1,0x0002
.org 0x1F23
    CMP16 RP0,RP1 ; main.c:742      CMP16 RP0,RP1
.org 0x1F25
    BNE +37 ; main.c:743      BNE L_85
.org 0x1F27
    LD16 RP0,[0x837F] ; main.c:745      LD16 RP0,[c_7679]
.org 0x1F2B
    LDI16 RP1,0x0020 ; main.c:746      LDI16 RP1,0x0020
.org 0x1F2F
    ADD16 RP0,RP1 ; main.c:747      ADD16 RP0,RP1
.org 0x1F31
    ST16 [0x837F],RP0 ; main.c:748      ST16 [c_7679+0],RP0
.org 0x1F35
    LDI16 RP0,0x0002 ; main.c:749      LDI16 RP0,0x0002
.org 0x1F39
    LDI R1,0x00 ; main.c:750      LDI R1,0
.org 0x1F3C
    PUSH16 RP0 ; main.c:751      PUSH16 RP0
.org 0x1F3E
    LDI16 RP0,0x000C ; main.c:752      LDI16 RP0,0x000C
.org 0x1F42
    LDI R1,0x00 ; main.c:753      LDI R1,0
.org 0x1F45
    PUSH16 RP0 ; main.c:754      PUSH16 RP0
.org 0x1F47
    CALL 0x1088 ; main.c:755      CALL c_736F756E64
.org 0x1F4A
    ADJSP +4 ; main.c:756      ADJSP +4
.org 0x1F4C
    LD R0,[0x8372] ; main.c:761      LD R0,[c_7374617465]
.org 0x1F50
    LDI R1,0x00 ; main.c:762      LDI R1,0
.org 0x1F53
    OR R0,R1 ; main.c:763      OR R0,R1
.org 0x1F55
    BNE +3 ; main.c:764      BNE +3
.org 0x1F57
    JMP 0x2006 ; main.c:765      JMP L_88
.org 0x1F5A
    LDXI16 RP0,[RP3+0] ; main.c:766      LDXI16 RP0,[RP3+0]
.org 0x1F5D
    LDI16 RP1,0x000A ; main.c:767      LDI16 RP1,0x000A
.org 0x1F61
    CMP16 RP0,RP1 ; main.c:768      CMP16 RP0,RP1
.org 0x1F63
    BEQ +21 ; main.c:769      BEQ L_93
.org 0x1F65
    LDXI16 RP0,[RP3+4] ; main.c:771      LDXI16 RP0,[RP3+4]
.org 0x1F68
    ANDI R0,0x08 ; main.c:772      ANDI R0,8
.org 0x1F6B
    LDI R1,0x00 ; main.c:773      LDI R1,0
.org 0x1F6E
    OR R0,R1 ; main.c:774      OR R0,R1
.org 0x1F70
    LDI16 RP0,0x0000 ; main.c:775      LDI16 RP0,0
.org 0x1F74
    BEQ +2 ; main.c:776      BEQ +2
.org 0x1F76
    INC16 RP0 ; main.c:777      INC16 RP0
.org 0x1F78
    JR +4 ; main.c:778      JR L_94
.org 0x1F7A
    LDI16 RP0,0x0001 ; main.c:780      LDI16 RP0,1
.org 0x1F7E
    OR R0,R1 ; main.c:782      OR R0,R1
.org 0x1F80
    BNE +3 ; main.c:783      BNE +3
.org 0x1F82
    JMP 0x2003 ; main.c:784      JMP L_91
.org 0x1F85
    LD R0,[0x8372] ; main.c:785      LD R0,[c_7374617465]
.org 0x1F89
    LDI R1,0x00 ; main.c:786      LDI R1,0
.org 0x1F8C
    LDI16 RP1,0x0001 ; main.c:787      LDI16 RP1,0x0001
.org 0x1F90
    CMP16 RP0,RP1 ; main.c:788      CMP16 RP0,RP1
.org 0x1F92
    BNE +35 ; main.c:789      BNE L_98
.org 0x1F94
    LD R0,[0x8370] ; main.c:791      LD R0,[c_6C6576656C]
.org 0x1F98
    LDI R1,0x00 ; main.c:792      LDI R1,0
.org 0x1F9B
    LDI16 RP1,0x001D ; main.c:793      LDI16 RP1,0x001D
.org 0x1F9F
    CMP16 RP0,RP1 ; main.c:794      CMP16 RP0,RP1
.org 0x1FA1
    LDI16 RP0,0x0001 ; main.c:795      LDI16 RP0,1
.org 0x1FA5
    BEQ +4 ; main.c:796      BEQ +4
.org 0x1FA7
    LDI16 RP0,0x0000 ; main.c:797      LDI16 RP0,0
.org 0x1FAB
    OR R0,R1 ; main.c:798      OR R0,R1
.org 0x1FAD
    LDI16 RP0,0x0000 ; main.c:799      LDI16 RP0,0
.org 0x1FB1
    BEQ +2 ; main.c:800      BEQ +2
.org 0x1FB3
    INC16 RP0 ; main.c:801      INC16 RP0
.org 0x1FB5
    JR +4 ; main.c:802      JR L_99
.org 0x1FB7
    LDI16 RP0,0x0000 ; main.c:804      LDI16 RP0,0
.org 0x1FBB
    OR R0,R1 ; main.c:806      OR R0,R1
.org 0x1FBD
    BEQ +30 ; main.c:807      BEQ L_96
.org 0x1FBF
    LDI16 RP0,0x0001 ; main.c:809      LDI16 RP0,0x0001
.org 0x1FC3
    LDI R1,0x00 ; main.c:810      LDI R1,0
.org 0x1FC6
    ST [0x8212],R0 ; main.c:811      ST [c_6D656E75+0],R0
.org 0x1FCA
    LD R0,[0x8370] ; main.c:812      LD R0,[c_6C6576656C]
.org 0x1FCE
    LDI R1,0x00 ; main.c:813      LDI R1,0
.org 0x1FD1
    LDI R1,0x00 ; main.c:814      LDI R1,0
.org 0x1FD4
    ST [0x8213],R0 ; main.c:815      ST [c_73656C6563746564+0],R0
.org 0x1FD8
    CALL 0x2B5F ; main.c:816      CALL c_6D656E755F64726177
.org 0x1FDB
    JR +38 ; main.c:818      JR L_97
.org 0x1FDD
    LD R0,[0x8372] ; main.c:820      LD R0,[c_7374617465]
.org 0x1FE1
    LDI R1,0x00 ; main.c:821      LDI R1,0
.org 0x1FE4
    LDI16 RP1,0x0001 ; main.c:822      LDI16 RP1,0x0001
.org 0x1FE8
    CMP16 RP0,RP1 ; main.c:823      CMP16 RP0,RP1
.org 0x1FEA
    BNE +20 ; main.c:824      BNE L_102
.org 0x1FEC
    LD R0,[0x8370] ; main.c:826      LD R0,[c_6C6576656C]
.org 0x1FF0
    LDI R1,0x00 ; main.c:827      LDI R1,0
.org 0x1FF3
    MOV16 RP2,RP0 ; main.c:828      MOV16 RP2,RP0
.org 0x1FF5
    INC16 RP0 ; main.c:829      INC16 RP0
.org 0x1FF7
    LDI R1,0x00 ; main.c:830      LDI R1,0
.org 0x1FFA
    ST [0x8370],R0 ; main.c:831      ST [c_6C6576656C+0],R0
.org 0x1FFE
    MOV16 RP0,RP2 ; main.c:832      MOV16 RP0,RP2
.org 0x2000
    CALL 0x2B87 ; main.c:834      CALL c_6C6F6164
.org 0x2003
    JMP 0x2242 ; main.c:840      JMP L_89
.org 0x2006
    LD R0,[0x8376] ; main.c:842      LD R0,[c_666C69676874]
.org 0x200A
    LDI R1,0x00 ; main.c:843      LDI R1,0
.org 0x200D
    OR R0,R1 ; main.c:844      OR R0,R1
.org 0x200F
    LDI16 RP0,0x0000 ; main.c:845      LDI16 RP0,0
.org 0x2013
    BNE +2 ; main.c:846      BNE +2
.org 0x2015
    INC16 RP0 ; main.c:847      INC16 RP0
.org 0x2017
    OR R0,R1 ; main.c:848      OR R0,R1
.org 0x2019
    BEQ +29 ; main.c:849      BEQ L_106
.org 0x201B
    LD R0,[0x8377] ; main.c:851      LD R0,[c_736574746C65]
.org 0x201F
    LDI R1,0x00 ; main.c:852      LDI R1,0
.org 0x2022
    OR R0,R1 ; main.c:853      OR R0,R1
.org 0x2024
    LDI16 RP0,0x0000 ; main.c:854      LDI16 RP0,0
.org 0x2028
    BNE +2 ; main.c:855      BNE +2
.org 0x202A
    INC16 RP0 ; main.c:856      INC16 RP0
.org 0x202C
    OR R0,R1 ; main.c:857      OR R0,R1
.org 0x202E
    LDI16 RP0,0x0000 ; main.c:858      LDI16 RP0,0
.org 0x2032
    BEQ +2 ; main.c:859      BEQ +2
.org 0x2034
    INC16 RP0 ; main.c:860      INC16 RP0
.org 0x2036
    JR +4 ; main.c:861      JR L_107
.org 0x2038
    LDI16 RP0,0x0000 ; main.c:863      LDI16 RP0,0
.org 0x203C
    OR R0,R1 ; main.c:865      OR R0,R1
.org 0x203E
    BNE +3 ; main.c:866      BNE +3
.org 0x2040
    JMP 0x2242 ; main.c:867      JMP L_104
.org 0x2043
    LDXI16 RP0,[RP3+0] ; main.c:868      LDXI16 RP0,[RP3+0]
.org 0x2046
    LDI16 RP1,0x0103 ; main.c:869      LDI16 RP1,0x0103
.org 0x204A
    CMP16 RP0,RP1 ; main.c:870      CMP16 RP0,RP1
.org 0x204C
    BEQ +21 ; main.c:871      BEQ L_113
.org 0x204E
    LDXI16 RP0,[RP3+4] ; main.c:873      LDXI16 RP0,[RP3+4]
.org 0x2051
    ANDI R0,0x10 ; main.c:874      ANDI R0,16
.org 0x2054
    LDI R1,0x00 ; main.c:875      LDI R1,0
.org 0x2057
    OR R0,R1 ; main.c:876      OR R0,R1
.org 0x2059
    LDI16 RP0,0x0000 ; main.c:877      LDI16 RP0,0
.org 0x205D
    BEQ +2 ; main.c:878      BEQ +2
.org 0x205F
    INC16 RP0 ; main.c:879      INC16 RP0
.org 0x2061
    JR +4 ; main.c:880      JR L_114
.org 0x2063
    LDI16 RP0,0x0001 ; main.c:882      LDI16 RP0,1
.org 0x2067
    OR R0,R1 ; main.c:884      OR R0,R1
.org 0x2069
    BEQ +35 ; main.c:885      BEQ L_111
.org 0x206B
    LD R0,[0x8373] ; main.c:887      LD R0,[c_616E676C65]
.org 0x206F
    LDI R1,0x00 ; main.c:888      LDI R1,0
.org 0x2072
    LDI16 RP1,0x0008 ; main.c:889      LDI16 RP1,0x0008
.org 0x2076
    CMP16 RP0,RP1 ; main.c:890      CMP16 RP0,RP1
.org 0x2078
    LDI16 RP0,0x0001 ; main.c:891      LDI16 RP0,1
.org 0x207C
    BLT +4 ; main.c:892      BLT +4
.org 0x207E
    LDI16 RP0,0x0000 ; main.c:893      LDI16 RP0,0
.org 0x2082
    OR R0,R1 ; main.c:894      OR R0,R1
.org 0x2084
    LDI16 RP0,0x0000 ; main.c:895      LDI16 RP0,0
.org 0x2088
    BEQ +2 ; main.c:896      BEQ +2
.org 0x208A
    INC16 RP0 ; main.c:897      INC16 RP0
.org 0x208C
    JR +4 ; main.c:898      JR L_112
.org 0x208E
    LDI16 RP0,0x0000 ; main.c:900      LDI16 RP0,0
.org 0x2092
    OR R0,R1 ; main.c:902      OR R0,R1
.org 0x2094
    BEQ +34 ; main.c:903      BEQ L_109
.org 0x2096
    LD R0,[0x8373] ; main.c:905      LD R0,[c_616E676C65]
.org 0x209A
    LDI R1,0x00 ; main.c:906      LDI R1,0
.org 0x209D
    MOV16 RP2,RP0 ; main.c:907      MOV16 RP2,RP0
.org 0x209F
    INC16 RP0 ; main.c:908      INC16 RP0
.org 0x20A1
    LDI R1,0x00 ; main.c:909      LDI R1,0
.org 0x20A4
    ST [0x8373],R0 ; main.c:910      ST [c_616E676C65+0],R0
.org 0x20A8
    MOV16 RP0,RP2 ; main.c:911      MOV16 RP0,RP2
.org 0x20AA
    CALL 0x2B69 ; main.c:912      CALL c_687564
.org 0x20AD
    LDI16 RP0,0x0001 ; main.c:913      LDI16 RP0,0x0001
.org 0x20B1
    LDI R1,0x00 ; main.c:914      LDI R1,0
.org 0x20B4
    ST [0x8386],R0 ; main.c:915      ST [c_707265766965775F6469727479+0],R0
.org 0x20B8
    LDXI16 RP0,[RP3+0] ; main.c:918      LDXI16 RP0,[RP3+0]
.org 0x20BB
    LDI16 RP1,0x0104 ; main.c:919      LDI16 RP1,0x0104
.org 0x20BF
    CMP16 RP0,RP1 ; main.c:920      CMP16 RP0,RP1
.org 0x20C1
    BEQ +21 ; main.c:921      BEQ L_120
.org 0x20C3
    LDXI16 RP0,[RP3+4] ; main.c:923      LDXI16 RP0,[RP3+4]
.org 0x20C6
    ANDI R0,0x20 ; main.c:924      ANDI R0,32
.org 0x20C9
    LDI R1,0x00 ; main.c:925      LDI R1,0
.org 0x20CC
    OR R0,R1 ; main.c:926      OR R0,R1
.org 0x20CE
    LDI16 RP0,0x0000 ; main.c:927      LDI16 RP0,0
.org 0x20D2
    BEQ +2 ; main.c:928      BEQ +2
.org 0x20D4
    INC16 RP0 ; main.c:929      INC16 RP0
.org 0x20D6
    JR +4 ; main.c:930      JR L_121
.org 0x20D8
    LDI16 RP0,0x0001 ; main.c:932      LDI16 RP0,1
.org 0x20DC
    OR R0,R1 ; main.c:934      OR R0,R1
.org 0x20DE
    BEQ +35 ; main.c:935      BEQ L_118
.org 0x20E0
    LD R0,[0x8373] ; main.c:937      LD R0,[c_616E676C65]
.org 0x20E4
    LDI R1,0x00 ; main.c:938      LDI R1,0
.org 0x20E7
    LDI16 RP1,0x0000 ; main.c:939      LDI16 RP1,0x0000
.org 0x20EB
    CMP16 RP0,RP1 ; main.c:940      CMP16 RP0,RP1
.org 0x20ED
    LDI16 RP0,0x0001 ; main.c:941      LDI16 RP0,1
.org 0x20F1
    BGT +4 ; main.c:942      BGT +4
.org 0x20F3
    LDI16 RP0,0x0000 ; main.c:943      LDI16 RP0,0
.org 0x20F7
    OR R0,R1 ; main.c:944      OR R0,R1
.org 0x20F9
    LDI16 RP0,0x0000 ; main.c:945      LDI16 RP0,0
.org 0x20FD
    BEQ +2 ; main.c:946      BEQ +2
.org 0x20FF
    INC16 RP0 ; main.c:947      INC16 RP0
.org 0x2101
    JR +4 ; main.c:948      JR L_119
.org 0x2103
    LDI16 RP0,0x0000 ; main.c:950      LDI16 RP0,0
.org 0x2107
    OR R0,R1 ; main.c:952      OR R0,R1
.org 0x2109
    BEQ +34 ; main.c:953      BEQ L_116
.org 0x210B
    LD R0,[0x8373] ; main.c:955      LD R0,[c_616E676C65]
.org 0x210F
    LDI R1,0x00 ; main.c:956      LDI R1,0
.org 0x2112
    MOV16 RP2,RP0 ; main.c:957      MOV16 RP2,RP0
.org 0x2114
    DEC16 RP0 ; main.c:958      DEC16 RP0
.org 0x2116
    LDI R1,0x00 ; main.c:959      LDI R1,0
.org 0x2119
    ST [0x8373],R0 ; main.c:960      ST [c_616E676C65+0],R0
.org 0x211D
    MOV16 RP0,RP2 ; main.c:961      MOV16 RP0,RP2
.org 0x211F
    CALL 0x2B69 ; main.c:962      CALL c_687564
.org 0x2122
    LDI16 RP0,0x0001 ; main.c:963      LDI16 RP0,0x0001
.org 0x2126
    LDI R1,0x00 ; main.c:964      LDI R1,0
.org 0x2129
    ST [0x8386],R0 ; main.c:965      ST [c_707265766965775F6469727479+0],R0
.org 0x212D
    LDXI16 RP0,[RP3+0] ; main.c:968      LDXI16 RP0,[RP3+0]
.org 0x2130
    LDI16 RP1,0x0102 ; main.c:969      LDI16 RP1,0x0102
.org 0x2134
    CMP16 RP0,RP1 ; main.c:970      CMP16 RP0,RP1
.org 0x2136
    BEQ +21 ; main.c:971      BEQ L_127
.org 0x2138
    LDXI16 RP0,[RP3+4] ; main.c:973      LDXI16 RP0,[RP3+4]
.org 0x213B
    ANDI R0,0x80 ; main.c:974      ANDI R0,128
.org 0x213E
    LDI R1,0x00 ; main.c:975      LDI R1,0
.org 0x2141
    OR R0,R1 ; main.c:976      OR R0,R1
.org 0x2143
    LDI16 RP0,0x0000 ; main.c:977      LDI16 RP0,0
.org 0x2147
    BEQ +2 ; main.c:978      BEQ +2
.org 0x2149
    INC16 RP0 ; main.c:979      INC16 RP0
.org 0x214B
    JR +4 ; main.c:980      JR L_128
.org 0x214D
    LDI16 RP0,0x0001 ; main.c:982      LDI16 RP0,1
.org 0x2151
    OR R0,R1 ; main.c:984      OR R0,R1
.org 0x2153
    BEQ +35 ; main.c:985      BEQ L_125
.org 0x2155
    LD R0,[0x8374] ; main.c:987      LD R0,[c_706F776572]
.org 0x2159
    LDI R1,0x00 ; main.c:988      LDI R1,0
.org 0x215C
    LDI16 RP1,0x0008 ; main.c:989      LDI16 RP1,0x0008
.org 0x2160
    CMP16 RP0,RP1 ; main.c:990      CMP16 RP0,RP1
.org 0x2162
    LDI16 RP0,0x0001 ; main.c:991      LDI16 RP0,1
.org 0x2166
    BLT +4 ; main.c:992      BLT +4
.org 0x2168
    LDI16 RP0,0x0000 ; main.c:993      LDI16 RP0,0
.org 0x216C
    OR R0,R1 ; main.c:994      OR R0,R1
.org 0x216E
    LDI16 RP0,0x0000 ; main.c:995      LDI16 RP0,0
.org 0x2172
    BEQ +2 ; main.c:996      BEQ +2
.org 0x2174
    INC16 RP0 ; main.c:997      INC16 RP0
.org 0x2176
    JR +4 ; main.c:998      JR L_126
.org 0x2178
    LDI16 RP0,0x0000 ; main.c:1000      LDI16 RP0,0
.org 0x217C
    OR R0,R1 ; main.c:1002      OR R0,R1
.org 0x217E
    BEQ +34 ; main.c:1003      BEQ L_123
.org 0x2180
    LD R0,[0x8374] ; main.c:1005      LD R0,[c_706F776572]
.org 0x2184
    LDI R1,0x00 ; main.c:1006      LDI R1,0
.org 0x2187
    MOV16 RP2,RP0 ; main.c:1007      MOV16 RP2,RP0
.org 0x2189
    INC16 RP0 ; main.c:1008      INC16 RP0
.org 0x218B
    LDI R1,0x00 ; main.c:1009      LDI R1,0
.org 0x218E
    ST [0x8374],R0 ; main.c:1010      ST [c_706F776572+0],R0
.org 0x2192
    MOV16 RP0,RP2 ; main.c:1011      MOV16 RP0,RP2
.org 0x2194
    CALL 0x2B69 ; main.c:1012      CALL c_687564
.org 0x2197
    LDI16 RP0,0x0001 ; main.c:1013      LDI16 RP0,0x0001
.org 0x219B
    LDI R1,0x00 ; main.c:1014      LDI R1,0
.org 0x219E
    ST [0x8386],R0 ; main.c:1015      ST [c_707265766965775F6469727479+0],R0
.org 0x21A2
    LDXI16 RP0,[RP3+0] ; main.c:1018      LDXI16 RP0,[RP3+0]
.org 0x21A5
    LDI16 RP1,0x0101 ; main.c:1019      LDI16 RP1,0x0101
.org 0x21A9
    CMP16 RP0,RP1 ; main.c:1020      CMP16 RP0,RP1
.org 0x21AB
    BEQ +21 ; main.c:1021      BEQ L_134
.org 0x21AD
    LDXI16 RP0,[RP3+4] ; main.c:1023      LDXI16 RP0,[RP3+4]
.org 0x21B0
    ANDI R0,0x40 ; main.c:1024      ANDI R0,64
.org 0x21B3
    LDI R1,0x00 ; main.c:1025      LDI R1,0
.org 0x21B6
    OR R0,R1 ; main.c:1026      OR R0,R1
.org 0x21B8
    LDI16 RP0,0x0000 ; main.c:1027      LDI16 RP0,0
.org 0x21BC
    BEQ +2 ; main.c:1028      BEQ +2
.org 0x21BE
    INC16 RP0 ; main.c:1029      INC16 RP0
.org 0x21C0
    JR +4 ; main.c:1030      JR L_135
.org 0x21C2
    LDI16 RP0,0x0001 ; main.c:1032      LDI16 RP0,1
.org 0x21C6
    OR R0,R1 ; main.c:1034      OR R0,R1
.org 0x21C8
    BEQ +35 ; main.c:1035      BEQ L_132
.org 0x21CA
    LD R0,[0x8374] ; main.c:1037      LD R0,[c_706F776572]
.org 0x21CE
    LDI R1,0x00 ; main.c:1038      LDI R1,0
.org 0x21D1
    LDI16 RP1,0x0000 ; main.c:1039      LDI16 RP1,0x0000
.org 0x21D5
    CMP16 RP0,RP1 ; main.c:1040      CMP16 RP0,RP1
.org 0x21D7
    LDI16 RP0,0x0001 ; main.c:1041      LDI16 RP0,1
.org 0x21DB
    BGT +4 ; main.c:1042      BGT +4
.org 0x21DD
    LDI16 RP0,0x0000 ; main.c:1043      LDI16 RP0,0
.org 0x21E1
    OR R0,R1 ; main.c:1044      OR R0,R1
.org 0x21E3
    LDI16 RP0,0x0000 ; main.c:1045      LDI16 RP0,0
.org 0x21E7
    BEQ +2 ; main.c:1046      BEQ +2
.org 0x21E9
    INC16 RP0 ; main.c:1047      INC16 RP0
.org 0x21EB
    JR +4 ; main.c:1048      JR L_133
.org 0x21ED
    LDI16 RP0,0x0000 ; main.c:1050      LDI16 RP0,0
.org 0x21F1
    OR R0,R1 ; main.c:1052      OR R0,R1
.org 0x21F3
    BEQ +34 ; main.c:1053      BEQ L_130
.org 0x21F5
    LD R0,[0x8374] ; main.c:1055      LD R0,[c_706F776572]
.org 0x21F9
    LDI R1,0x00 ; main.c:1056      LDI R1,0
.org 0x21FC
    MOV16 RP2,RP0 ; main.c:1057      MOV16 RP2,RP0
.org 0x21FE
    DEC16 RP0 ; main.c:1058      DEC16 RP0
.org 0x2200
    LDI R1,0x00 ; main.c:1059      LDI R1,0
.org 0x2203
    ST [0x8374],R0 ; main.c:1060      ST [c_706F776572+0],R0
.org 0x2207
    MOV16 RP0,RP2 ; main.c:1061      MOV16 RP0,RP2
.org 0x2209
    CALL 0x2B69 ; main.c:1062      CALL c_687564
.org 0x220C
    LDI16 RP0,0x0001 ; main.c:1063      LDI16 RP0,0x0001
.org 0x2210
    LDI R1,0x00 ; main.c:1064      LDI R1,0
.org 0x2213
    ST [0x8386],R0 ; main.c:1065      ST [c_707265766965775F6469727479+0],R0
.org 0x2217
    LDXI16 RP0,[RP3+0] ; main.c:1068      LDXI16 RP0,[RP3+0]
.org 0x221A
    LDI16 RP1,0x0020 ; main.c:1069      LDI16 RP1,0x0020
.org 0x221E
    CMP16 RP0,RP1 ; main.c:1070      CMP16 RP0,RP1
.org 0x2220
    BEQ +21 ; main.c:1071      BEQ L_139
.org 0x2222
    LDXI16 RP0,[RP3+4] ; main.c:1073      LDXI16 RP0,[RP3+4]
.org 0x2225
    LDI R0,0x00 ; main.c:1074      LDI R0,0
.org 0x2228
    ANDI R1,0x01 ; main.c:1075      ANDI R1,1
.org 0x222B
    OR R0,R1 ; main.c:1076      OR R0,R1
.org 0x222D
    LDI16 RP0,0x0000 ; main.c:1077      LDI16 RP0,0
.org 0x2231
    BEQ +2 ; main.c:1078      BEQ +2
.org 0x2233
    INC16 RP0 ; main.c:1079      INC16 RP0
.org 0x2235
    JR +4 ; main.c:1080      JR L_140
.org 0x2237
    LDI16 RP0,0x0001 ; main.c:1082      LDI16 RP0,1
.org 0x223B
    OR R0,R1 ; main.c:1084      OR R0,R1
.org 0x223D
    BEQ +3 ; main.c:1085      BEQ L_137
.org 0x223F
    CALL 0x2BA5 ; main.c:1087      CALL c_6C61756E6368
.org 0x2242
    CALL 0x0F9D ; main.c:1092      CALL c_61686E385F6D696C6C6973
.org 0x2245
    STXI16 [RP3+6],RP0 ; main.c:1093      STXI16 [RP3+6],RP0
.org 0x2248
    LDXI16 RP0,[RP3+6] ; main.c:1094      LDXI16 RP0,[RP3+6]
.org 0x224B
    LDXI16 RP1,[RP3+8] ; main.c:1095      LDXI16 RP1,[RP3+8]
.org 0x224E
    SUB16 RP0,RP1 ; main.c:1096      SUB16 RP0,RP1
.org 0x2250
    LDI16 RP1,0x0021 ; main.c:1097      LDI16 RP1,0x0021
.org 0x2254
    CMP16 RP0,RP1 ; main.c:1098      CMP16 RP0,RP1
.org 0x2256
    BHS +3 ; main.c:1099      BHS +3
.org 0x2258
    JMP 0x2307 ; main.c:1100      JMP L_141
.org 0x225B
    LDXI16 RP0,[RP3+6] ; main.c:1101      LDXI16 RP0,[RP3+6]
.org 0x225E
    STXI16 [RP3+8],RP0 ; main.c:1102      STXI16 [RP3+8],RP0
.org 0x2261
    LD R0,[0x8372] ; main.c:1103      LD R0,[c_7374617465]
.org 0x2265
    LDI R1,0x00 ; main.c:1104      LDI R1,0
.org 0x2268
    OR R0,R1 ; main.c:1105      OR R0,R1
.org 0x226A
    LDI16 RP0,0x0000 ; main.c:1106      LDI16 RP0,0
.org 0x226E
    BNE +2 ; main.c:1107      BNE +2
.org 0x2270
    INC16 RP0 ; main.c:1108      INC16 RP0
.org 0x2272
    OR R0,R1 ; main.c:1109      OR R0,R1
.org 0x2274
    BEQ +3 ; main.c:1110      BEQ L_144
.org 0x2276
    CALL 0x2B9B ; main.c:1112      CALL c_70687973696373
.org 0x2279
    CALL 0x2BE1 ; main.c:1114      CALL c_6465627269735F7469636B
.org 0x227C
    CALL 0x2B7D ; main.c:1115      CALL c_616E696D617465
.org 0x227F
    LD R0,[0x8386] ; main.c:1116      LD R0,[c_707265766965775F6469727479]
.org 0x2283
    LDI R1,0x00 ; main.c:1117      LDI R1,0
.org 0x2286
    OR R0,R1 ; main.c:1118      OR R0,R1
.org 0x2288
    BEQ +29 ; main.c:1119      BEQ L_152
.org 0x228A
    LD R0,[0x8376] ; main.c:1121      LD R0,[c_666C69676874]
.org 0x228E
    LDI R1,0x00 ; main.c:1122      LDI R1,0
.org 0x2291
    OR R0,R1 ; main.c:1123      OR R0,R1
.org 0x2293
    LDI16 RP0,0x0000 ; main.c:1124      LDI16 RP0,0
.org 0x2297
    BNE +2 ; main.c:1125      BNE +2
.org 0x2299
    INC16 RP0 ; main.c:1126      INC16 RP0
.org 0x229B
    OR R0,R1 ; main.c:1127      OR R0,R1
.org 0x229D
    LDI16 RP0,0x0000 ; main.c:1128      LDI16 RP0,0
.org 0x22A1
    BEQ +2 ; main.c:1129      BEQ +2
.org 0x22A3
    INC16 RP0 ; main.c:1130      INC16 RP0
.org 0x22A5
    JR +4 ; main.c:1131      JR L_153
.org 0x22A7
    LDI16 RP0,0x0000 ; main.c:1133      LDI16 RP0,0
.org 0x22AB
    OR R0,R1 ; main.c:1135      OR R0,R1
.org 0x22AD
    BEQ +29 ; main.c:1136      BEQ L_150
.org 0x22AF
    LD R0,[0x8377] ; main.c:1138      LD R0,[c_736574746C65]
.org 0x22B3
    LDI R1,0x00 ; main.c:1139      LDI R1,0
.org 0x22B6
    OR R0,R1 ; main.c:1140      OR R0,R1
.org 0x22B8
    LDI16 RP0,0x0000 ; main.c:1141      LDI16 RP0,0
.org 0x22BC
    BNE +2 ; main.c:1142      BNE +2
.org 0x22BE
    INC16 RP0 ; main.c:1143      INC16 RP0
.org 0x22C0
    OR R0,R1 ; main.c:1144      OR R0,R1
.org 0x22C2
    LDI16 RP0,0x0000 ; main.c:1145      LDI16 RP0,0
.org 0x22C6
    BEQ +2 ; main.c:1146      BEQ +2
.org 0x22C8
    INC16 RP0 ; main.c:1147      INC16 RP0
.org 0x22CA
    JR +4 ; main.c:1148      JR L_151
.org 0x22CC
    LDI16 RP0,0x0000 ; main.c:1150      LDI16 RP0,0
.org 0x22D0
    OR R0,R1 ; main.c:1152      OR R0,R1
.org 0x22D2
    BEQ +29 ; main.c:1153      BEQ L_148
.org 0x22D4
    LD R0,[0x8372] ; main.c:1155      LD R0,[c_7374617465]
.org 0x22D8
    LDI R1,0x00 ; main.c:1156      LDI R1,0
.org 0x22DB
    OR R0,R1 ; main.c:1157      OR R0,R1
.org 0x22DD
    LDI16 RP0,0x0000 ; main.c:1158      LDI16 RP0,0
.org 0x22E1
    BNE +2 ; main.c:1159      BNE +2
.org 0x22E3
    INC16 RP0 ; main.c:1160      INC16 RP0
.org 0x22E5
    OR R0,R1 ; main.c:1161      OR R0,R1
.org 0x22E7
    LDI16 RP0,0x0000 ; main.c:1162      LDI16 RP0,0
.org 0x22EB
    BEQ +2 ; main.c:1163      BEQ +2
.org 0x22ED
    INC16 RP0 ; main.c:1164      INC16 RP0
.org 0x22EF
    JR +4 ; main.c:1165      JR L_149
.org 0x22F1
    LDI16 RP0,0x0000 ; main.c:1167      LDI16 RP0,0
.org 0x22F5
    OR R0,R1 ; main.c:1169      OR R0,R1
.org 0x22F7
    BEQ +14 ; main.c:1170      BEQ L_146
.org 0x22F9
    CALL 0x2B73 ; main.c:1172      CALL c_70726576696577
.org 0x22FC
    LDI16 RP0,0x0000 ; main.c:1173      LDI16 RP0,0x0000
.org 0x2300
    LDI R1,0x00 ; main.c:1174      LDI R1,0
.org 0x2303
    ST [0x8386],R0 ; main.c:1175      ST [c_707265766965775F6469727479+0],R0
.org 0x2307
    JMP 0x1C67 ; main.c:1182      JMP L_36
.org 0x230A
    CALL 0x2C13 ; main.c:1185      CALL c_617564696F5F73687574646F776E
.org 0x230D
    CALL 0x0F91 ; main.c:1186      CALL c_61686E385F746578745F7265736574
.org 0x2310
    LDI16 RP0,0x0000 ; main.c:1187      LDI16 RP0,0x0000
.org 0x2314
    JR +4 ; main.c:1188      JR L_27
.org 0x2316
    LDI16 RP0,0x0000 ; main.c:1190      LDI16 RP0,0
.org 0x231A
    LDI16 RP1,0x000A ; main.c:1192      LDI16 RP1,10
.org 0x231E
    ADD16 RP3,RP1 ; main.c:1193      ADD16 RP3,RP1
.org 0x2320
    RET ; main.c:1194      RET
.org 0x2321
    HALT ; main.c:1196      HALT
.org 0x2322
    JR -3 ; main.c:1197      JR __frame_fault
.org 0x2324
    .byte 0x02,0x00,0x03,0x00,0x04,0x00,0x05,0x00,0x06,0x00,0x07,0x00,0x08,0x00,0x09,0x00
.org 0x2334
    .byte 0x0A,0x00
.org 0x2336
    LDI16 RP0,0x83C9 ; video.c:28      LDI16 RP0,c_617274
.org 0x233A
    LDI16 RP1,0x278B ; video.c:29      LDI16 RP1,init_0
.org 0x233E
    LDI16 RP2,0x0180 ; video.c:30      LDI16 RP2,384
.org 0x2342
    PUSH16 RP3 ; video.c:31      PUSH16 RP3
.org 0x2344
    LDX R6,[RP1] ; video.c:33      LDX R6,[RP1]
.org 0x2346
    STX [RP0],R6 ; video.c:34      STX [RP0],R6
.org 0x2348
    INC16 RP0 ; video.c:35      INC16 RP0
.org 0x234A
    INC16 RP1 ; video.c:36      INC16 RP1
.org 0x234C
    DEC16 RP2 ; video.c:37      DEC16 RP2
.org 0x234E
    BNE -12 ; video.c:38      BNE L_1
.org 0x2350
    POP16 RP3 ; video.c:39      POP16 RP3
.org 0x2352
    LDI16 RP0,0x8549 ; video.c:41      LDI16 RP0,c_65787472615F617274
.org 0x2356
    LDI16 RP1,0x290B ; video.c:42      LDI16 RP1,init_1
.org 0x235A
    LDI16 RP2,0x00C0 ; video.c:43      LDI16 RP2,192
.org 0x235E
    PUSH16 RP3 ; video.c:44      PUSH16 RP3
.org 0x2360
    LDX R6,[RP1] ; video.c:46      LDX R6,[RP1]
.org 0x2362
    STX [RP0],R6 ; video.c:47      STX [RP0],R6
.org 0x2364
    INC16 RP0 ; video.c:48      INC16 RP0
.org 0x2366
    INC16 RP1 ; video.c:49      INC16 RP1
.org 0x2368
    DEC16 RP2 ; video.c:50      DEC16 RP2
.org 0x236A
    BNE -12 ; video.c:51      BNE L_2
.org 0x236C
    POP16 RP3 ; video.c:52      POP16 RP3
.org 0x236E
    LDI16 RP0,0x8609 ; video.c:54      LDI16 RP0,c_6465627269735F617274
.org 0x2372
    LDI16 RP1,0x29CB ; video.c:55      LDI16 RP1,init_2
.org 0x2376
    LDI16 RP2,0x00C0 ; video.c:56      LDI16 RP2,192
.org 0x237A
    PUSH16 RP3 ; video.c:57      PUSH16 RP3
.org 0x237C
    LDX R6,[RP1] ; video.c:59      LDX R6,[RP1]
.org 0x237E
    STX [RP0],R6 ; video.c:60      STX [RP0],R6
.org 0x2380
    INC16 RP0 ; video.c:61      INC16 RP0
.org 0x2382
    INC16 RP1 ; video.c:62      INC16 RP1
.org 0x2384
    DEC16 RP2 ; video.c:63      DEC16 RP2
.org 0x2386
    BNE -12 ; video.c:64      BNE L_3
.org 0x2388
    POP16 RP3 ; video.c:65      POP16 RP3
.org 0x238A
    LDI16 RP0,0x86C9 ; video.c:67      LDI16 RP0,c_6D6174657269616C5F617274
.org 0x238E
    LDI16 RP1,0x2A8B ; video.c:68      LDI16 RP1,init_3
.org 0x2392
    LDI16 RP2,0x0040 ; video.c:69      LDI16 RP2,64
.org 0x2396
    PUSH16 RP3 ; video.c:70      PUSH16 RP3
.org 0x2398
    LDX R6,[RP1] ; video.c:72      LDX R6,[RP1]
.org 0x239A
    STX [RP0],R6 ; video.c:73      STX [RP0],R6
.org 0x239C
    INC16 RP0 ; video.c:74      INC16 RP0
.org 0x239E
    INC16 RP1 ; video.c:75      INC16 RP1
.org 0x23A0
    DEC16 RP2 ; video.c:76      DEC16 RP2
.org 0x23A2
    BNE -12 ; video.c:77      BNE L_4
.org 0x23A4
    POP16 RP3 ; video.c:78      POP16 RP3
.org 0x23A6
    LDI16 RP0,0x8709 ; video.c:80      LDI16 RP0,c_68616D737465725F7061747465726E73
.org 0x23AA
    LDI16 RP1,0x2ACB ; video.c:81      LDI16 RP1,init_4
.org 0x23AE
    LDI16 RP2,0x0080 ; video.c:82      LDI16 RP2,128
.org 0x23B2
    PUSH16 RP3 ; video.c:83      PUSH16 RP3
.org 0x23B4
    LDX R6,[RP1] ; video.c:85      LDX R6,[RP1]
.org 0x23B6
    STX [RP0],R6 ; video.c:86      STX [RP0],R6
.org 0x23B8
    INC16 RP0 ; video.c:87      INC16 RP0
.org 0x23BA
    INC16 RP1 ; video.c:88      INC16 RP1
.org 0x23BC
    DEC16 RP2 ; video.c:89      DEC16 RP2
.org 0x23BE
    BNE -12 ; video.c:90      BNE L_5
.org 0x23C0
    POP16 RP3 ; video.c:91      POP16 RP3
.org 0x23C2
    RET ; video.c:92      RET
.org 0x23C3
    LDI16 RP1,0x0008 ; video.c:96      LDI16 RP1,8
.org 0x23C7
    SUB16 RP3,RP1 ; video.c:97      SUB16 RP3,RP1
.org 0x23C9
    LDI16 RP1,0xA000 ; video.c:98      LDI16 RP1,0xA000
.org 0x23CD
    CMP16 RP3,RP1 ; video.c:99      CMP16 RP3,RP1
.org 0x23CF
    BHS +3 ; video.c:100      BHS +3
.org 0x23D1
    JMP 0x2788 ; video.c:101      JMP __frame_fault
.org 0x23D4
    LDS16 RP0,[SP+6] ; video.c:102      LDS16 RP0,[SP+6]
.org 0x23D7
    STXI [RP3+0],R0 ; video.c:103      STXI [RP3+0],R0
.org 0x23DA
    LDS16 RP0,[SP+4] ; video.c:104      LDS16 RP0,[SP+4]
.org 0x23DD
    STXI [RP3+1],R0 ; video.c:105      STXI [RP3+1],R0
.org 0x23E0
    LDS16 RP0,[SP+2] ; video.c:106      LDS16 RP0,[SP+2]
.org 0x23E3
    STXI [RP3+2],R0 ; video.c:107      STXI [RP3+2],R0
.org 0x23E6
    LDI16 RP0,0xD600 ; video.c:110      LDI16 RP0,0xD600
.org 0x23EA
    PUSH16 RP0 ; video.c:111      PUSH16 RP0
.org 0x23EC
    LDXI R0,[RP3+1] ; video.c:112      LDXI R0,[RP3+1]
.org 0x23EF
    LDI R1,0x00 ; video.c:113      LDI R1,0
.org 0x23F2
    LDI R2,0x07 ; video.c:114      LDI R2,7
.org 0x23F5
    SHL R0 ; video.c:116      SHL R0
.org 0x23F7
    RCL R1 ; video.c:117      RCL R1
.org 0x23F9
    DEC R2 ; video.c:118      DEC R2
.org 0x23FB
    BNE -8 ; video.c:119      BNE L_9
.org 0x23FD
    MOV16 RP1,RP0 ; video.c:120      MOV16 RP1,RP0
.org 0x23FF
    POP16 RP0 ; video.c:121      POP16 RP0
.org 0x2401
    ADD16 RP0,RP1 ; video.c:122      ADD16 RP0,RP1
.org 0x2403
    PUSH16 RP0 ; video.c:123      PUSH16 RP0
.org 0x2405
    LDXI R0,[RP3+0] ; video.c:124      LDXI R0,[RP3+0]
.org 0x2408
    LDI R1,0x00 ; video.c:125      LDI R1,0
.org 0x240B
    SHL R0 ; video.c:126      SHL R0
.org 0x240D
    RCL R1 ; video.c:127      RCL R1
.org 0x240F
    MOV16 RP1,RP0 ; video.c:128      MOV16 RP1,RP0
.org 0x2411
    POP16 RP0 ; video.c:129      POP16 RP0
.org 0x2413
    ADD16 RP0,RP1 ; video.c:130      ADD16 RP0,RP1
.org 0x2415
    PUSH16 RP0 ; video.c:131      PUSH16 RP0
.org 0x2417
    CALL 0x25D5 ; video.c:132      CALL c_61646472657373
.org 0x241A
    ADJSP +2 ; video.c:133      ADJSP +2
.org 0x241C
    LDXI R0,[RP3+2] ; video.c:134      LDXI R0,[RP3+2]
.org 0x241F
    LDI R1,0x00 ; video.c:135      LDI R1,0
.org 0x2422
    LDI R1,0x00 ; video.c:136      LDI R1,0
.org 0x2425
    PUSH16 RP0 ; video.c:137      PUSH16 RP0
.org 0x2427
    CALL 0x2622 ; video.c:138      CALL c_74696C65
.org 0x242A
    ADJSP +2 ; video.c:139      ADJSP +2
.org 0x242C
    LDI16 RP0,0x0000 ; video.c:141      LDI16 RP0,0
.org 0x2430
    LDI16 RP1,0x0008 ; video.c:143      LDI16 RP1,8
.org 0x2434
    ADD16 RP3,RP1 ; video.c:144      ADD16 RP3,RP1
.org 0x2436
    RET ; video.c:145      RET
.org 0x2437
    LDI16 RP1,0x0008 ; video.c:149      LDI16 RP1,8
.org 0x243B
    SUB16 RP3,RP1 ; video.c:150      SUB16 RP3,RP1
.org 0x243D
    LDI16 RP1,0xA000 ; video.c:151      LDI16 RP1,0xA000
.org 0x2441
    CMP16 RP3,RP1 ; video.c:152      CMP16 RP3,RP1
.org 0x2443
    BHS +3 ; video.c:153      BHS +3
.org 0x2445
    JMP 0x2788 ; video.c:154      JMP __frame_fault
.org 0x2448
    LDS16 RP0,[SP+6] ; video.c:155      LDS16 RP0,[SP+6]
.org 0x244B
    STXI [RP3+0],R0 ; video.c:156      STXI [RP3+0],R0
.org 0x244E
    LDS16 RP0,[SP+4] ; video.c:157      LDS16 RP0,[SP+4]
.org 0x2451
    STXI [RP3+1],R0 ; video.c:158      STXI [RP3+1],R0
.org 0x2454
    LDS16 RP0,[SP+2] ; video.c:159      LDS16 RP0,[SP+2]
.org 0x2457
    STXI16 [RP3+2],RP0 ; video.c:160      STXI16 [RP3+2],RP0
.org 0x245A
    LDI16 RP0,0xD600 ; video.c:163      LDI16 RP0,0xD600
.org 0x245E
    PUSH16 RP0 ; video.c:164      PUSH16 RP0
.org 0x2460
    LDXI R0,[RP3+1] ; video.c:165      LDXI R0,[RP3+1]
.org 0x2463
    LDI R1,0x00 ; video.c:166      LDI R1,0
.org 0x2466
    LDI R2,0x07 ; video.c:167      LDI R2,7
.org 0x2469
    SHL R0 ; video.c:169      SHL R0
.org 0x246B
    RCL R1 ; video.c:170      RCL R1
.org 0x246D
    DEC R2 ; video.c:171      DEC R2
.org 0x246F
    BNE -8 ; video.c:172      BNE L_13
.org 0x2471
    MOV16 RP1,RP0 ; video.c:173      MOV16 RP1,RP0
.org 0x2473
    POP16 RP0 ; video.c:174      POP16 RP0
.org 0x2475
    ADD16 RP0,RP1 ; video.c:175      ADD16 RP0,RP1
.org 0x2477
    PUSH16 RP0 ; video.c:176      PUSH16 RP0
.org 0x2479
    LDXI R0,[RP3+0] ; video.c:177      LDXI R0,[RP3+0]
.org 0x247C
    LDI R1,0x00 ; video.c:178      LDI R1,0
.org 0x247F
    SHL R0 ; video.c:179      SHL R0
.org 0x2481
    RCL R1 ; video.c:180      RCL R1
.org 0x2483
    MOV16 RP1,RP0 ; video.c:181      MOV16 RP1,RP0
.org 0x2485
    POP16 RP0 ; video.c:182      POP16 RP0
.org 0x2487
    ADD16 RP0,RP1 ; video.c:183      ADD16 RP0,RP1
.org 0x2489
    PUSH16 RP0 ; video.c:184      PUSH16 RP0
.org 0x248B
    CALL 0x25D5 ; video.c:185      CALL c_61646472657373
.org 0x248E
    ADJSP +2 ; video.c:186      ADJSP +2
.org 0x2490
    LDXI16 RP0,[RP3+2] ; video.c:189      LDXI16 RP0,[RP3+2]
.org 0x2493
    LDX R0,[RP0] ; video.c:190      LDX R0,[RP0]
.org 0x2495
    LDI R1,0x00 ; video.c:191      LDI R1,0
.org 0x2498
    OR R0,R1 ; video.c:192      OR R0,R1
.org 0x249A
    BEQ +41 ; video.c:193      BEQ L_17
.org 0x249C
    LDXI16 RP0,[RP3+2] ; video.c:195      LDXI16 RP0,[RP3+2]
.org 0x249F
    LDX R0,[RP0] ; video.c:196      LDX R0,[RP0]
.org 0x24A1
    LDI R1,0x00 ; video.c:197      LDI R1,0
.org 0x24A4
    LDI R1,0x00 ; video.c:198      LDI R1,0
.org 0x24A7
    LDI R1,0x00 ; video.c:199      LDI R1,0
.org 0x24AA
    PUSH16 RP0 ; video.c:200      PUSH16 RP0
.org 0x24AC
    CALL 0x2668 ; video.c:201      CALL c_676C797068
.org 0x24AF
    ADJSP +2 ; video.c:202      ADJSP +2
.org 0x24B1
    LDI R1,0x00 ; video.c:203      LDI R1,0
.org 0x24B4
    PUSH16 RP0 ; video.c:204      PUSH16 RP0
.org 0x24B6
    CALL 0x2622 ; video.c:205      CALL c_74696C65
.org 0x24B9
    ADJSP +2 ; video.c:206      ADJSP +2
.org 0x24BB
    LDXI16 RP0,[RP3+2] ; video.c:207      LDXI16 RP0,[RP3+2]
.org 0x24BE
    INC16 RP0 ; video.c:208      INC16 RP0
.org 0x24C0
    STXI16 [RP3+2],RP0 ; video.c:209      STXI16 [RP3+2],RP0
.org 0x24C3
    JR -53 ; video.c:212      JR L_15
.org 0x24C5
    LDI16 RP0,0x0000 ; video.c:216      LDI16 RP0,0
.org 0x24C9
    LDI16 RP1,0x0008 ; video.c:218      LDI16 RP1,8
.org 0x24CD
    ADD16 RP3,RP1 ; video.c:219      ADD16 RP3,RP1
.org 0x24CF
    RET ; video.c:220      RET
.org 0x24D0
    LDI16 RP1,0x0008 ; video.c:224      LDI16 RP1,8
.org 0x24D4
    SUB16 RP3,RP1 ; video.c:225      SUB16 RP3,RP1
.org 0x24D6
    LDI16 RP1,0xA000 ; video.c:226      LDI16 RP1,0xA000
.org 0x24DA
    CMP16 RP3,RP1 ; video.c:227      CMP16 RP3,RP1
.org 0x24DC
    BHS +3 ; video.c:228      BHS +3
.org 0x24DE
    JMP 0x2788 ; video.c:229      JMP __frame_fault
.org 0x24E1
    LDS16 RP0,[SP+12] ; video.c:230      LDS16 RP0,[SP+12]
.org 0x24E4
    STXI [RP3+0],R0 ; video.c:231      STXI [RP3+0],R0
.org 0x24E7
    LDS16 RP0,[SP+10] ; video.c:232      LDS16 RP0,[SP+10]
.org 0x24EA
    STXI16 [RP3+1],RP0 ; video.c:233      STXI16 [RP3+1],RP0
.org 0x24ED
    LDS16 RP0,[SP+8] ; video.c:234      LDS16 RP0,[SP+8]
.org 0x24F0
    STXI16 [RP3+3],RP0 ; video.c:235      STXI16 [RP3+3],RP0
.org 0x24F3
    LDS16 RP0,[SP+6] ; video.c:236      LDS16 RP0,[SP+6]
.org 0x24F6
    STXI [RP3+5],R0 ; video.c:237      STXI [RP3+5],R0
.org 0x24F9
    LDS16 RP0,[SP+4] ; video.c:238      LDS16 RP0,[SP+4]
.org 0x24FC
    STXI [RP3+6],R0 ; video.c:239      STXI [RP3+6],R0
.org 0x24FF
    LDS16 RP0,[SP+2] ; video.c:240      LDS16 RP0,[SP+2]
.org 0x2502
    STXI [RP3+7],R0 ; video.c:241      STXI [RP3+7],R0
.org 0x2505
    LDI16 RP0,0xF600 ; video.c:244      LDI16 RP0,0xF600
.org 0x2509
    PUSH16 RP0 ; video.c:245      PUSH16 RP0
.org 0x250B
    LDXI R0,[RP3+0] ; video.c:246      LDXI R0,[RP3+0]
.org 0x250E
    LDI R1,0x00 ; video.c:247      LDI R1,0
.org 0x2511
    SHL R0 ; video.c:248      SHL R0
.org 0x2513
    RCL R1 ; video.c:249      RCL R1
.org 0x2515
    SHL R0 ; video.c:250      SHL R0
.org 0x2517
    RCL R1 ; video.c:251      RCL R1
.org 0x2519
    SHL R0 ; video.c:252      SHL R0
.org 0x251B
    RCL R1 ; video.c:253      RCL R1
.org 0x251D
    MOV16 RP1,RP0 ; video.c:254      MOV16 RP1,RP0
.org 0x251F
    POP16 RP0 ; video.c:255      POP16 RP0
.org 0x2521
    ADD16 RP0,RP1 ; video.c:256      ADD16 RP0,RP1
.org 0x2523
    PUSH16 RP0 ; video.c:257      PUSH16 RP0
.org 0x2525
    CALL 0x25D5 ; video.c:258      CALL c_61646472657373
.org 0x2528
    ADJSP +2 ; video.c:259      ADJSP +2
.org 0x252A
    LDI16 RP0,0xF106 ; video.c:261      LDI16 RP0,0xF106
.org 0x252E
    PUSH16 RP0 ; video.c:262      PUSH16 RP0
.org 0x2530
    LDXI16 RP0,[RP3+1] ; video.c:263      LDXI16 RP0,[RP3+1]
.org 0x2533
    LDI R1,0x00 ; video.c:264      LDI R1,0
.org 0x2536
    LDI R1,0x00 ; video.c:265      LDI R1,0
.org 0x2539
    POP16 RP1 ; video.c:266      POP16 RP1
.org 0x253B
    STX [RP1],R0 ; video.c:267      STX [RP1],R0
.org 0x253D
    LDI16 RP0,0xF106 ; video.c:268      LDI16 RP0,0xF106
.org 0x2541
    PUSH16 RP0 ; video.c:269      PUSH16 RP0
.org 0x2543
    LDXI16 RP0,[RP3+1] ; video.c:270      LDXI16 RP0,[RP3+1]
.org 0x2546
    MOV R0,R1 ; video.c:271      MOV R0,R1
.org 0x2548
    LDI R1,0x00 ; video.c:272      LDI R1,0
.org 0x254B
    LDI R1,0x00 ; video.c:273      LDI R1,0
.org 0x254E
    LDI R1,0x00 ; video.c:274      LDI R1,0
.org 0x2551
    POP16 RP1 ; video.c:275      POP16 RP1
.org 0x2553
    STX [RP1],R0 ; video.c:276      STX [RP1],R0
.org 0x2555
    LDI16 RP0,0xF106 ; video.c:278      LDI16 RP0,0xF106
.org 0x2559
    PUSH16 RP0 ; video.c:279      PUSH16 RP0
.org 0x255B
    LDXI16 RP0,[RP3+3] ; video.c:280      LDXI16 RP0,[RP3+3]
.org 0x255E
    LDI R1,0x00 ; video.c:281      LDI R1,0
.org 0x2561
    LDI R1,0x00 ; video.c:282      LDI R1,0
.org 0x2564
    POP16 RP1 ; video.c:283      POP16 RP1
.org 0x2566
    STX [RP1],R0 ; video.c:284      STX [RP1],R0
.org 0x2568
    LDI16 RP0,0xF106 ; video.c:285      LDI16 RP0,0xF106
.org 0x256C
    PUSH16 RP0 ; video.c:286      PUSH16 RP0
.org 0x256E
    LDXI16 RP0,[RP3+3] ; video.c:287      LDXI16 RP0,[RP3+3]
.org 0x2571
    MOV R0,R1 ; video.c:288      MOV R0,R1
.org 0x2573
    LDI R1,0x00 ; video.c:289      LDI R1,0
.org 0x2576
    LDI R1,0x00 ; video.c:290      LDI R1,0
.org 0x2579
    LDI R1,0x00 ; video.c:291      LDI R1,0
.org 0x257C
    POP16 RP1 ; video.c:292      POP16 RP1
.org 0x257E
    STX [RP1],R0 ; video.c:293      STX [RP1],R0
.org 0x2580
    LDI16 RP0,0xF106 ; video.c:295      LDI16 RP0,0xF106
.org 0x2584
    PUSH16 RP0 ; video.c:296      PUSH16 RP0
.org 0x2586
    LDXI R0,[RP3+5] ; video.c:297      LDXI R0,[RP3+5]
.org 0x2589
    LDI R1,0x00 ; video.c:298      LDI R1,0
.org 0x258C
    LDI R1,0x00 ; video.c:299      LDI R1,0
.org 0x258F
    POP16 RP1 ; video.c:300      POP16 RP1
.org 0x2591
    STX [RP1],R0 ; video.c:301      STX [RP1],R0
.org 0x2593
    LDI16 RP0,0xF106 ; video.c:302      LDI16 RP0,0xF106
.org 0x2597
    PUSH16 RP0 ; video.c:303      PUSH16 RP0
.org 0x2599
    LDXI R0,[RP3+7] ; video.c:304      LDXI R0,[RP3+7]
.org 0x259C
    LDI R1,0x00 ; video.c:305      LDI R1,0
.org 0x259F
    LDI R1,0x00 ; video.c:306      LDI R1,0
.org 0x25A2
    POP16 RP1 ; video.c:307      POP16 RP1
.org 0x25A4
    STX [RP1],R0 ; video.c:308      STX [RP1],R0
.org 0x25A6
    LDI16 RP0,0xF106 ; video.c:309      LDI16 RP0,0xF106
.org 0x25AA
    PUSH16 RP0 ; video.c:310      PUSH16 RP0
.org 0x25AC
    LDXI R0,[RP3+6] ; video.c:311      LDXI R0,[RP3+6]
.org 0x25AF
    LDI R1,0x00 ; video.c:312      LDI R1,0
.org 0x25B2
    LDI R1,0x00 ; video.c:313      LDI R1,0
.org 0x25B5
    POP16 RP1 ; video.c:314      POP16 RP1
.org 0x25B7
    STX [RP1],R0 ; video.c:315      STX [RP1],R0
.org 0x25B9
    LDI16 RP0,0xF106 ; video.c:316      LDI16 RP0,0xF106
.org 0x25BD
    PUSH16 RP0 ; video.c:317      PUSH16 RP0
.org 0x25BF
    LDI16 RP0,0x0000 ; video.c:318      LDI16 RP0,0x0000
.org 0x25C3
    LDI R1,0x00 ; video.c:319      LDI R1,0
.org 0x25C6
    POP16 RP1 ; video.c:320      POP16 RP1
.org 0x25C8
    STX [RP1],R0 ; video.c:321      STX [RP1],R0
.org 0x25CA
    LDI16 RP0,0x0000 ; video.c:323      LDI16 RP0,0
.org 0x25CE
    LDI16 RP1,0x0008 ; video.c:325      LDI16 RP1,8
.org 0x25D2
    ADD16 RP3,RP1 ; video.c:326      ADD16 RP3,RP1
.org 0x25D4
    RET ; video.c:327      RET
.org 0x25D5
    LDI16 RP1,0x0008 ; video.c:331      LDI16 RP1,8
.org 0x25D9
    SUB16 RP3,RP1 ; video.c:332      SUB16 RP3,RP1
.org 0x25DB
    LDI16 RP1,0xA000 ; video.c:333      LDI16 RP1,0xA000
.org 0x25DF
    CMP16 RP3,RP1 ; video.c:334      CMP16 RP3,RP1
.org 0x25E1
    BHS +3 ; video.c:335      BHS +3
.org 0x25E3
    JMP 0x2788 ; video.c:336      JMP __frame_fault
.org 0x25E6
    LDS16 RP0,[SP+2] ; video.c:337      LDS16 RP0,[SP+2]
.org 0x25E9
    STXI16 [RP3+0],RP0 ; video.c:338      STXI16 [RP3+0],RP0
.org 0x25EC
    LDI16 RP0,0xF104 ; video.c:340      LDI16 RP0,0xF104
.org 0x25F0
    PUSH16 RP0 ; video.c:341      PUSH16 RP0
.org 0x25F2
    LDXI16 RP0,[RP3+0] ; video.c:342      LDXI16 RP0,[RP3+0]
.org 0x25F5
    LDI R1,0x00 ; video.c:343      LDI R1,0
.org 0x25F8
    LDI R1,0x00 ; video.c:344      LDI R1,0
.org 0x25FB
    POP16 RP1 ; video.c:345      POP16 RP1
.org 0x25FD
    STX [RP1],R0 ; video.c:346      STX [RP1],R0
.org 0x25FF
    LDI16 RP0,0xF105 ; video.c:347      LDI16 RP0,0xF105
.org 0x2603
    PUSH16 RP0 ; video.c:348      PUSH16 RP0
.org 0x2605
    LDXI16 RP0,[RP3+0] ; video.c:349      LDXI16 RP0,[RP3+0]
.org 0x2608
    MOV R0,R1 ; video.c:350      MOV R0,R1
.org 0x260A
    LDI R1,0x00 ; video.c:351      LDI R1,0
.org 0x260D
    LDI R1,0x00 ; video.c:352      LDI R1,0
.org 0x2610
    LDI R1,0x00 ; video.c:353      LDI R1,0
.org 0x2613
    POP16 RP1 ; video.c:354      POP16 RP1
.org 0x2615
    STX [RP1],R0 ; video.c:355      STX [RP1],R0
.org 0x2617
    LDI16 RP0,0x0000 ; video.c:357      LDI16 RP0,0
.org 0x261B
    LDI16 RP1,0x0008 ; video.c:359      LDI16 RP1,8
.org 0x261F
    ADD16 RP3,RP1 ; video.c:360      ADD16 RP3,RP1
.org 0x2621
    RET ; video.c:361      RET
.org 0x2622
    LDI16 RP1,0x0008 ; video.c:365      LDI16 RP1,8
.org 0x2626
    SUB16 RP3,RP1 ; video.c:366      SUB16 RP3,RP1
.org 0x2628
    LDI16 RP1,0xA000 ; video.c:367      LDI16 RP1,0xA000
.org 0x262C
    CMP16 RP3,RP1 ; video.c:368      CMP16 RP3,RP1
.org 0x262E
    BHS +3 ; video.c:369      BHS +3
.org 0x2630
    JMP 0x2788 ; video.c:370      JMP __frame_fault
.org 0x2633
    LDS16 RP0,[SP+2] ; video.c:371      LDS16 RP0,[SP+2]
.org 0x2636
    STXI [RP3+0],R0 ; video.c:372      STXI [RP3+0],R0
.org 0x2639
    LDI16 RP0,0xF106 ; video.c:374      LDI16 RP0,0xF106
.org 0x263D
    PUSH16 RP0 ; video.c:375      PUSH16 RP0
.org 0x263F
    LDXI R0,[RP3+0] ; video.c:376      LDXI R0,[RP3+0]
.org 0x2642
    LDI R1,0x00 ; video.c:377      LDI R1,0
.org 0x2645
    LDI R1,0x00 ; video.c:378      LDI R1,0
.org 0x2648
    POP16 RP1 ; video.c:379      POP16 RP1
.org 0x264A
    STX [RP1],R0 ; video.c:380      STX [RP1],R0
.org 0x264C
    LDI16 RP0,0xF106 ; video.c:381      LDI16 RP0,0xF106
.org 0x2650
    PUSH16 RP0 ; video.c:382      PUSH16 RP0
.org 0x2652
    LDI16 RP0,0x0000 ; video.c:383      LDI16 RP0,0x0000
.org 0x2656
    LDI R1,0x00 ; video.c:384      LDI R1,0
.org 0x2659
    POP16 RP1 ; video.c:385      POP16 RP1
.org 0x265B
    STX [RP1],R0 ; video.c:386      STX [RP1],R0
.org 0x265D
    LDI16 RP0,0x0000 ; video.c:388      LDI16 RP0,0
.org 0x2661
    LDI16 RP1,0x0008 ; video.c:390      LDI16 RP1,8
.org 0x2665
    ADD16 RP3,RP1 ; video.c:391      ADD16 RP3,RP1
.org 0x2667
    RET ; video.c:392      RET
.org 0x2668
    LDI16 RP1,0x0008 ; video.c:396      LDI16 RP1,8
.org 0x266C
    SUB16 RP3,RP1 ; video.c:397      SUB16 RP3,RP1
.org 0x266E
    LDI16 RP1,0xA000 ; video.c:398      LDI16 RP1,0xA000
.org 0x2672
    CMP16 RP3,RP1 ; video.c:399      CMP16 RP3,RP1
.org 0x2674
    BHS +3 ; video.c:400      BHS +3
.org 0x2676
    JMP 0x2788 ; video.c:401      JMP __frame_fault
.org 0x2679
    LDS16 RP0,[SP+2] ; video.c:402      LDS16 RP0,[SP+2]
.org 0x267C
    STXI [RP3+0],R0 ; video.c:403      STXI [RP3+0],R0
.org 0x267F
    LDXI R0,[RP3+0] ; video.c:406      LDXI R0,[RP3+0]
.org 0x2682
    LDI R1,0x00 ; video.c:407      LDI R1,0
.org 0x2685
    LDI16 RP1,0x0041 ; video.c:408      LDI16 RP1,0x0041
.org 0x2689
    CMP16 RP0,RP1 ; video.c:409      CMP16 RP0,RP1
.org 0x268B
    BLT +34 ; video.c:410      BLT L_33
.org 0x268D
    LDXI R0,[RP3+0] ; video.c:412      LDXI R0,[RP3+0]
.org 0x2690
    LDI R1,0x00 ; video.c:413      LDI R1,0
.org 0x2693
    LDI16 RP1,0x005A ; video.c:414      LDI16 RP1,0x005A
.org 0x2697
    CMP16 RP0,RP1 ; video.c:415      CMP16 RP0,RP1
.org 0x2699
    LDI16 RP0,0x0001 ; video.c:416      LDI16 RP0,1
.org 0x269D
    BLE +4 ; video.c:417      BLE +4
.org 0x269F
    LDI16 RP0,0x0000 ; video.c:418      LDI16 RP0,0
.org 0x26A3
    OR R0,R1 ; video.c:419      OR R0,R1
.org 0x26A5
    LDI16 RP0,0x0000 ; video.c:420      LDI16 RP0,0
.org 0x26A9
    BEQ +2 ; video.c:421      BEQ +2
.org 0x26AB
    INC16 RP0 ; video.c:422      INC16 RP0
.org 0x26AD
    JR +4 ; video.c:423      JR L_34
.org 0x26AF
    LDI16 RP0,0x0000 ; video.c:425      LDI16 RP0,0
.org 0x26B3
    OR R0,R1 ; video.c:427      OR R0,R1
.org 0x26B5
    BEQ +26 ; video.c:428      BEQ L_31
.org 0x26B7
    LDI16 RP0,0x0020 ; video.c:430      LDI16 RP0,0x0020
.org 0x26BB
    LDXI R2,[RP3+0] ; video.c:431      LDXI R2,[RP3+0]
.org 0x26BE
    LDI R3,0x00 ; video.c:432      LDI R3,0
.org 0x26C1
    ADD16 RP0,RP1 ; video.c:433      ADD16 RP0,RP1
.org 0x26C3
    LDI16 RP1,0x0041 ; video.c:434      LDI16 RP1,0x0041
.org 0x26C7
    SUB16 RP0,RP1 ; video.c:435      SUB16 RP0,RP1
.org 0x26C9
    LDI R1,0x00 ; video.c:436      LDI R1,0
.org 0x26CC
    LDI R1,0x00 ; video.c:437      LDI R1,0
.org 0x26CF
    JR +95 ; video.c:438      JR L_28
.org 0x26D1
    LDXI R0,[RP3+0] ; video.c:441      LDXI R0,[RP3+0]
.org 0x26D4
    LDI R1,0x00 ; video.c:442      LDI R1,0
.org 0x26D7
    LDI16 RP1,0x0030 ; video.c:443      LDI16 RP1,0x0030
.org 0x26DB
    CMP16 RP0,RP1 ; video.c:444      CMP16 RP0,RP1
.org 0x26DD
    BLT +34 ; video.c:445      BLT L_37
.org 0x26DF
    LDXI R0,[RP3+0] ; video.c:447      LDXI R0,[RP3+0]
.org 0x26E2
    LDI R1,0x00 ; video.c:448      LDI R1,0
.org 0x26E5
    LDI16 RP1,0x0039 ; video.c:449      LDI16 RP1,0x0039
.org 0x26E9
    CMP16 RP0,RP1 ; video.c:450      CMP16 RP0,RP1
.org 0x26EB
    LDI16 RP0,0x0001 ; video.c:451      LDI16 RP0,1
.org 0x26EF
    BLE +4 ; video.c:452      BLE +4
.org 0x26F1
    LDI16 RP0,0x0000 ; video.c:453      LDI16 RP0,0
.org 0x26F5
    OR R0,R1 ; video.c:454      OR R0,R1
.org 0x26F7
    LDI16 RP0,0x0000 ; video.c:455      LDI16 RP0,0
.org 0x26FB
    BEQ +2 ; video.c:456      BEQ +2
.org 0x26FD
    INC16 RP0 ; video.c:457      INC16 RP0
.org 0x26FF
    JR +4 ; video.c:458      JR L_38
.org 0x2701
    LDI16 RP0,0x0000 ; video.c:460      LDI16 RP0,0
.org 0x2705
    OR R0,R1 ; video.c:462      OR R0,R1
.org 0x2707
    BEQ +26 ; video.c:463      BEQ L_35
.org 0x2709
    LDI16 RP0,0x003A ; video.c:465      LDI16 RP0,0x003A
.org 0x270D
    LDXI R2,[RP3+0] ; video.c:466      LDXI R2,[RP3+0]
.org 0x2710
    LDI R3,0x00 ; video.c:467      LDI R3,0
.org 0x2713
    ADD16 RP0,RP1 ; video.c:468      ADD16 RP0,RP1
.org 0x2715
    LDI16 RP1,0x0030 ; video.c:469      LDI16 RP1,0x0030
.org 0x2719
    SUB16 RP0,RP1 ; video.c:470      SUB16 RP0,RP1
.org 0x271B
    LDI R1,0x00 ; video.c:471      LDI R1,0
.org 0x271E
    LDI R1,0x00 ; video.c:472      LDI R1,0
.org 0x2721
    JR +13 ; video.c:473      JR L_28
.org 0x2723
    LDI16 RP0,0x0000 ; video.c:476      LDI16 RP0,0x0000
.org 0x2727
    LDI R1,0x00 ; video.c:477      LDI R1,0
.org 0x272A
    JR +4 ; video.c:478      JR L_28
.org 0x272C
    LDI16 RP0,0x0000 ; video.c:480      LDI16 RP0,0
.org 0x2730
    LDI16 RP1,0x0008 ; video.c:482      LDI16 RP1,8
.org 0x2734
    ADD16 RP3,RP1 ; video.c:483      ADD16 RP3,RP1
.org 0x2736
    RET ; video.c:484      RET
.org 0x2737
    LDI16 RP1,0x0008 ; video.c:488      LDI16 RP1,8
.org 0x273B
    SUB16 RP3,RP1 ; video.c:489      SUB16 RP3,RP1
.org 0x273D
    LDI16 RP1,0xA000 ; video.c:490      LDI16 RP1,0xA000
.org 0x2741
    CMP16 RP3,RP1 ; video.c:491      CMP16 RP3,RP1
.org 0x2743
    BLO +67 ; video.c:492      BLO __frame_fault
.org 0x2745
    LDI16 RP0,0xF600 ; video.c:497      LDI16 RP0,0xF600
.org 0x2749
    PUSH16 RP0 ; video.c:498      PUSH16 RP0
.org 0x274B
    CALL 0x25D5 ; video.c:499      CALL c_61646472657373
.org 0x274E
    ADJSP +2 ; video.c:500      ADJSP +2
.org 0x2750
    LDI16 RP0,0x0000 ; video.c:502      LDI16 RP0,0x0000
.org 0x2754
    STXI16 [RP3+0],RP0 ; video.c:503      STXI16 [RP3+0],RP0
.org 0x2757
    LDXI16 RP0,[RP3+0] ; video.c:505      LDXI16 RP0,[RP3+0]
.org 0x275A
    LDI16 RP1,0x0200 ; video.c:506      LDI16 RP1,0x0200
.org 0x275E
    CMP16 RP0,RP1 ; video.c:507      CMP16 RP0,RP1
.org 0x2760
    BHS +27 ; video.c:508      BHS L_46
.org 0x2762
    LDI16 RP0,0xF106 ; video.c:510      LDI16 RP0,0xF106
.org 0x2766
    PUSH16 RP0 ; video.c:511      PUSH16 RP0
.org 0x2768
    LDI16 RP0,0x0000 ; video.c:512      LDI16 RP0,0x0000
.org 0x276C
    LDI R1,0x00 ; video.c:513      LDI R1,0
.org 0x276F
    POP16 RP1 ; video.c:514      POP16 RP1
.org 0x2771
    STX [RP1],R0 ; video.c:515      STX [RP1],R0
.org 0x2773
    LDXI16 RP0,[RP3+0] ; video.c:517      LDXI16 RP0,[RP3+0]
.org 0x2776
    INC16 RP0 ; video.c:518      INC16 RP0
.org 0x2778
    STXI16 [RP3+0],RP0 ; video.c:519      STXI16 [RP3+0],RP0
.org 0x277B
    JR -38 ; video.c:520      JR L_44
.org 0x277D
    LDI16 RP0,0x0000 ; video.c:524      LDI16 RP0,0
.org 0x2781
    LDI16 RP1,0x0008 ; video.c:526      LDI16 RP1,8
.org 0x2785
    ADD16 RP3,RP1 ; video.c:527      ADD16 RP3,RP1
.org 0x2787
    RET ; video.c:528      RET
.org 0x2788
    HALT ; video.c:530      HALT
.org 0x2789
    JR -3 ; video.c:531      JR __frame_fault
.org 0x278B
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x279B
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x27AB
    .byte 0x22,0x22,0x22,0x22,0x2E,0x22,0xE2,0x22,0xEE,0xEE,0xEE,0xEE,0x55,0x53,0x55,0x55
.org 0x27BB
    .byte 0x55,0x35,0x55,0x35,0x35,0x55,0x55,0x55,0x55,0x53,0x55,0x53,0x55,0x55,0x55,0x55
.org 0x27CB
    .byte 0x33,0x33,0x33,0x33,0x38,0x88,0x88,0x83,0x38,0x55,0x58,0x83,0x38,0x88,0x85,0x83
.org 0x27DB
    .byte 0x38,0x58,0x88,0x83,0x38,0x88,0x58,0x83,0x38,0x88,0x88,0x83,0x33,0x33,0x33,0x33
.org 0x27EB
    .byte 0x66,0x66,0x66,0x66,0x67,0x77,0x77,0x76,0x67,0x66,0x67,0x76,0x67,0x77,0x77,0x76
.org 0x27FB
    .byte 0x67,0x76,0x67,0x76,0x67,0x77,0x77,0x76,0x67,0x67,0x77,0x76,0x66,0x66,0x66,0x66
.org 0x280B
    .byte 0x08,0x80,0x08,0x80,0x89,0x98,0x89,0x98,0x9F,0xF9,0xFF,0x98,0x9F,0x09,0xF0,0x98
.org 0x281B
    .byte 0x9A,0xAA,0xAA,0xA8,0x9A,0xBB,0xBB,0xA8,0x89,0x9B,0xB9,0x98,0x08,0x88,0x88,0x80
.org 0x282B
    .byte 0x0C,0x00,0x00,0xC0,0xCD,0xDC,0xCD,0xDC,0xDF,0xFD,0xDF,0xFD,0xDF,0x0D,0xF0,0xDD
.org 0x283B
    .byte 0xDD,0xDD,0xDD,0xDD,0xDD,0xAA,0xAD,0xDD,0x0D,0xDD,0xDD,0xD0,0x00,0xCC,0xCC,0x00
.org 0x284B
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x1F,0x11,0x11
.org 0x285B
    .byte 0x11,0xFF,0xF1,0x11,0x11,0x1F,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x286B
    .byte 0x33,0x11,0x11,0x33,0x83,0x11,0x11,0x38,0x18,0x31,0x13,0x81,0x11,0x83,0x38,0x11
.org 0x287B
    .byte 0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11
.org 0x288B
    .byte 0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11
.org 0x289B
    .byte 0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11,0x11,0x18,0x81,0x11
.org 0x28AB
    .byte 0x11,0x11,0x11,0x11,0x11,0x1F,0xF1,0x11,0x11,0xFF,0xFF,0x11,0x1F,0xFF,0xFF,0xF1
.org 0x28BB
    .byte 0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0xFF,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x28CB
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x28DB
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x28EB
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x28FB
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x290B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x0F,0xF0,0x00,0x00,0xFF,0xFF,0x00
.org 0x291B
    .byte 0x0F,0xFF,0xFF,0xF0,0xFF,0xFF,0xFF,0xFF,0x0F,0xFF,0xFF,0xF0,0x00,0x00,0x00,0x00
.org 0x292B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x0F,0xF0,0x00
.org 0x293B
    .byte 0x00,0x0F,0xF0,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x294B
    .byte 0x08,0x80,0x08,0x80,0x89,0x98,0x89,0x98,0x99,0x99,0x99,0x98,0x90,0x09,0x90,0x98
.org 0x295B
    .byte 0x9A,0xAA,0xAA,0xA8,0x9A,0xBB,0xBB,0xA8,0x89,0xBB,0xBB,0x98,0x08,0x88,0x88,0x80
.org 0x296B
    .byte 0x08,0x80,0x08,0x80,0x89,0x98,0x89,0x98,0x9F,0x9F,0x99,0x98,0x90,0x90,0x99,0x98
.org 0x297B
    .byte 0x9A,0xAA,0xAA,0xA8,0x9A,0xBB,0xBB,0xA8,0x89,0xBB,0xBB,0x98,0x08,0x88,0x88,0x80
.org 0x298B
    .byte 0x1C,0x11,0x11,0xC1,0xCD,0xDC,0xCD,0xDC,0xDD,0xDD,0xDD,0xDD,0xD0,0xDD,0xD0,0xDD
.org 0x299B
    .byte 0xDD,0xDD,0xDD,0xDD,0xDD,0xDA,0xAD,0xDD,0x1D,0xDD,0xDD,0xD1,0x11,0xCC,0xCC,0x11
.org 0x29AB
    .byte 0x1C,0x11,0x11,0xC1,0xCD,0xDC,0xCD,0xDC,0xDF,0xDF,0xDD,0xDD,0xD0,0xD0,0xDD,0xDD
.org 0x29BB
    .byte 0xDD,0xDD,0xDD,0xDD,0xDD,0xDA,0xAD,0xDD,0x1D,0xDD,0xDD,0xD1,0x11,0xCC,0xCC,0x11
.org 0x29CB
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x55,0x00,0x00,0x05,0x55,0x00,0x00,0x55,0x50,0x00
.org 0x29DB
    .byte 0x05,0x55,0x00,0x00,0x05,0x50,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x29EB
    .byte 0x00,0x00,0x00,0x00,0x05,0x50,0x00,0x00,0x05,0x55,0x00,0x00,0x00,0x55,0x50,0x00
.org 0x29FB
    .byte 0x00,0x05,0x55,0x00,0x00,0x00,0x55,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x2A0B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x77,0x00,0x00,0x07,0x77,0x00,0x00,0x77,0x70,0x00
.org 0x2A1B
    .byte 0x07,0x77,0x00,0x00,0x07,0x70,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x2A2B
    .byte 0x00,0x00,0x00,0x00,0x07,0x70,0x00,0x00,0x07,0x77,0x00,0x00,0x00,0x77,0x70,0x00
.org 0x2A3B
    .byte 0x00,0x07,0x77,0x00,0x00,0x00,0x77,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x2A4B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0xDD,0x00,0x00,0x0D,0xDD,0x00,0x00,0xDD,0xD0,0x00
.org 0x2A5B
    .byte 0x0D,0xDD,0x00,0x00,0x0D,0xD0,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x2A6B
    .byte 0x00,0x00,0x00,0x00,0x0D,0xD0,0x00,0x00,0x0D,0xDD,0x00,0x00,0x00,0xDD,0xD0,0x00
.org 0x2A7B
    .byte 0x00,0x0D,0xDD,0x00,0x00,0x00,0xDD,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x2A8B
    .byte 0x77,0x77,0x77,0x77,0x7F,0xFF,0xFF,0xF7,0x7F,0x11,0x11,0xF7,0x7F,0x1F,0x11,0xF7
.org 0x2A9B
    .byte 0x7F,0x11,0xF1,0xF7,0x7F,0x11,0x11,0xF7,0x7F,0xFF,0xFF,0xF7,0x77,0x77,0x77,0x77
.org 0x2AAB
    .byte 0x33,0x33,0x33,0x33,0x38,0x88,0x88,0x83,0x38,0xFF,0xFF,0x83,0x38,0xF8,0x8F,0x83
.org 0x2ABB
    .byte 0x38,0xFF,0xFF,0x83,0x38,0x88,0x88,0x83,0x38,0xFF,0xFF,0x83,0x33,0x33,0x33,0x33
.org 0x2ACB
    .byte 0x08,0x80,0x08,0x80,0x8E,0xE8,0x8E,0xE8,0xEE,0xEE,0xEE,0xE8,0xE0,0x0E,0xE0,0xE8
.org 0x2ADB
    .byte 0xEA,0xAA,0xAA,0xA8,0xEA,0xBB,0xBB,0xA8,0x8E,0xBB,0xBB,0xE8,0x08,0x88,0x88,0x80
.org 0x2AEB
    .byte 0x08,0x80,0x08,0x80,0x8E,0xE8,0x8E,0xE8,0xEF,0xEF,0xEE,0xE8,0xE0,0xE0,0xEE,0xE8
.org 0x2AFB
    .byte 0xEA,0xAA,0xAA,0xA8,0xEA,0xBB,0xBB,0xA8,0x8E,0xBB,0xBB,0xE8,0x08,0x88,0x88,0x80
.org 0x2B0B
    .byte 0x08,0x80,0x08,0x80,0x85,0x58,0x85,0x58,0x55,0x55,0x55,0x58,0x50,0x05,0x50,0x58
.org 0x2B1B
    .byte 0x5A,0xAA,0xAA,0xA8,0x5A,0xBB,0xBB,0xA8,0x85,0xBB,0xBB,0x58,0x08,0x88,0x88,0x80
.org 0x2B2B
    .byte 0x08,0x80,0x08,0x80,0x85,0x58,0x85,0x58,0x5F,0x5F,0x55,0x58,0x50,0x50,0x55,0x58
.org 0x2B3B
    .byte 0x5A,0xAA,0xAA,0xA8,0x5A,0xBB,0xBB,0xA8,0x85,0xBB,0xBB,0x58,0x08,0x88,0x88,0x80
.org 0x2B4B
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:4   LDI16 RP0,57368
.org 0x2B4F
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x2B52
    JMP 0x2C45 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x2B55
    LDI16 RP0,0xE17F ; __overlay_dispatch.asm:9   LDI16 RP0,57727
.org 0x2B59
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x2B5C
    JMP 0x2C45 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x2B5F
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:14   LDI16 RP0,57368
.org 0x2B63
    LDI R4,0x71 ; __overlay_dispatch.asm:15   LDI R4,113
.org 0x2B66
    JMP 0x2C45 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x2B69
    LDI16 RP0,0xE1AC ; __overlay_dispatch.asm:19   LDI16 RP0,57772
.org 0x2B6D
    LDI R4,0x71 ; __overlay_dispatch.asm:20   LDI R4,113
.org 0x2B70
    JMP 0x2C45 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x2B73
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:24   LDI16 RP0,57368
.org 0x2B77
    LDI R4,0x72 ; __overlay_dispatch.asm:25   LDI R4,114
.org 0x2B7A
    JMP 0x2C45 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x2B7D
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:29   LDI16 RP0,57368
.org 0x2B81
    LDI R4,0x73 ; __overlay_dispatch.asm:30   LDI R4,115
.org 0x2B84
    JMP 0x2C45 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x2B87
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:34   LDI16 RP0,57368
.org 0x2B8B
    LDI R4,0x74 ; __overlay_dispatch.asm:35   LDI R4,116
.org 0x2B8E
    JMP 0x2C45 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x2B91
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:39   LDI16 RP0,57368
.org 0x2B95
    LDI R4,0x75 ; __overlay_dispatch.asm:40   LDI R4,117
.org 0x2B98
    JMP 0x2C45 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x2B9B
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:44   LDI16 RP0,57368
.org 0x2B9F
    LDI R4,0x76 ; __overlay_dispatch.asm:45   LDI R4,118
.org 0x2BA2
    JMP 0x2C45 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x2BA5
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:49   LDI16 RP0,57368
.org 0x2BA9
    LDI R4,0x77 ; __overlay_dispatch.asm:50   LDI R4,119
.org 0x2BAC
    JMP 0x2C45 ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x2BAF
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:54   LDI16 RP0,57368
.org 0x2BB3
    LDI R4,0x78 ; __overlay_dispatch.asm:55   LDI R4,120
.org 0x2BB6
    JMP 0x2C45 ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x2BB9
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:59   LDI16 RP0,57368
.org 0x2BBD
    LDI R4,0x79 ; __overlay_dispatch.asm:60   LDI R4,121
.org 0x2BC0
    JMP 0x2C45 ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x2BC3
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:64   LDI16 RP0,57345
.org 0x2BC7
    LDI R4,0x7A ; __overlay_dispatch.asm:65   LDI R4,122
.org 0x2BCA
    JMP 0x2C45 ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x2BCD
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:69   LDI16 RP0,57345
.org 0x2BD1
    LDI R4,0x7B ; __overlay_dispatch.asm:70   LDI R4,123
.org 0x2BD4
    JMP 0x2C45 ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x2BD7
    LDI16 RP0,0xE06D ; __overlay_dispatch.asm:74   LDI16 RP0,57453
.org 0x2BDB
    LDI R4,0x7B ; __overlay_dispatch.asm:75   LDI R4,123
.org 0x2BDE
    JMP 0x2C45 ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x2BE1
    LDI16 RP0,0xE1D2 ; __overlay_dispatch.asm:79   LDI16 RP0,57810
.org 0x2BE5
    LDI R4,0x7B ; __overlay_dispatch.asm:80   LDI R4,123
.org 0x2BE8
    JMP 0x2C45 ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x2BEB
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:84   LDI16 RP0,57345
.org 0x2BEF
    LDI R4,0x7C ; __overlay_dispatch.asm:85   LDI R4,124
.org 0x2BF2
    JMP 0x2C45 ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x2BF5
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:89   LDI16 RP0,57345
.org 0x2BF9
    LDI R4,0x7D ; __overlay_dispatch.asm:90   LDI R4,125
.org 0x2BFC
    JMP 0x2C45 ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x2BFF
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:94   LDI16 RP0,57368
.org 0x2C03
    LDI R4,0x7E ; __overlay_dispatch.asm:95   LDI R4,126
.org 0x2C06
    JMP 0x2C45 ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x2C09
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:99   LDI16 RP0,57345
.org 0x2C0D
    LDI R4,0x7F ; __overlay_dispatch.asm:100   LDI R4,127
.org 0x2C10
    JMP 0x2C45 ; __overlay_dispatch.asm:101   JMP __ovl_enter
.org 0x2C13
    LDI16 RP0,0xE16E ; __overlay_dispatch.asm:104   LDI16 RP0,57710
.org 0x2C17
    LDI R4,0x7F ; __overlay_dispatch.asm:105   LDI R4,127
.org 0x2C1A
    JMP 0x2C45 ; __overlay_dispatch.asm:106   JMP __ovl_enter
.org 0x2C1D
    LDI16 RP0,0xE1C8 ; __overlay_dispatch.asm:109   LDI16 RP0,57800
.org 0x2C21
    LDI R4,0x7F ; __overlay_dispatch.asm:110   LDI R4,127
.org 0x2C24
    JMP 0x2C45 ; __overlay_dispatch.asm:111   JMP __ovl_enter
.org 0x2C27
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:114   LDI16 RP0,57368
.org 0x2C2B
    LDI R4,0x80 ; __overlay_dispatch.asm:115   LDI R4,128
.org 0x2C2E
    JMP 0x2C45 ; __overlay_dispatch.asm:116   JMP __ovl_enter
.org 0x2C31
    LDI16 RP0,0xE0DA ; __overlay_dispatch.asm:119   LDI16 RP0,57562
.org 0x2C35
    LDI R4,0x80 ; __overlay_dispatch.asm:120   LDI R4,128
.org 0x2C38
    JMP 0x2C45 ; __overlay_dispatch.asm:121   JMP __ovl_enter
.org 0x2C3B
    LDI16 RP0,0xE159 ; __overlay_dispatch.asm:124   LDI16 RP0,57689
.org 0x2C3F
    LDI R4,0x80 ; __overlay_dispatch.asm:125   LDI R4,128
.org 0x2C42
    JMP 0x2C45 ; __overlay_dispatch.asm:126   JMP __ovl_enter
.org 0x2C45
    POP16 RP1 ; __overlay_dispatch.asm:139      POP16 RP1
.org 0x2C47
    PUSH16 RP0 ; __overlay_dispatch.asm:140      PUSH16 RP0
.org 0x2C49
    PUSH16 RP2 ; __overlay_dispatch.asm:141      PUSH16 RP2
.org 0x2C4B
    LD R0,[0x8789] ; __overlay_dispatch.asm:142      LD R0,[__ovl_depth]
.org 0x2C4F
    LDI R1,0x10 ; __overlay_dispatch.asm:143      LDI R1,16
.org 0x2C52
    CMP R0,R1 ; __overlay_dispatch.asm:144      CMP R0,R1
.org 0x2C54
    BLO +3 ; __overlay_dispatch.asm:145      BLO __ovl_room
.org 0x2C56
    JMP 0x2CB7 ; __overlay_dispatch.asm:146      JMP __ovl_fault
.org 0x2C59
    LDI R1,0x00 ; __overlay_dispatch.asm:148      LDI R1,0
.org 0x2C5C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:149      ADD16 RP0,RP0
.org 0x2C5E
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:150      ADD16 RP0,RP0
.org 0x2C60
    LDI16 RP2,0x878A ; __overlay_dispatch.asm:151      LDI16 RP2,__ovl_records
.org 0x2C64
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:152      ADD16 RP0,RP2
.org 0x2C66
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:153      STX16 [RP0],RP1
.org 0x2C68
    INC16 RP0 ; __overlay_dispatch.asm:154      INC16 RP0
.org 0x2C6A
    INC16 RP0 ; __overlay_dispatch.asm:155      INC16 RP0
.org 0x2C6C
    LD R4,[0xF000] ; __overlay_dispatch.asm:156      LD R4,[0xF000]
.org 0x2C70
    STX [RP0],R4 ; __overlay_dispatch.asm:157      STX [RP0],R4
.org 0x2C72
    LD R0,[0x8789] ; __overlay_dispatch.asm:158      LD R0,[__ovl_depth]
.org 0x2C76
    INC R0 ; __overlay_dispatch.asm:159      INC R0
.org 0x2C78
    ST [0x8789],R0 ; __overlay_dispatch.asm:160      ST [__ovl_depth],R0
.org 0x2C7C
    POP16 RP2 ; __overlay_dispatch.asm:161      POP16 RP2
.org 0x2C7E
    ST [0xF000],R4 ; __overlay_dispatch.asm:162      ST [0xF000],R4
.org 0x2C82
    POP16 RP0 ; __overlay_dispatch.asm:163      POP16 RP0
.org 0x2C84
    LDI16 RP1,0x2C8D ; __overlay_dispatch.asm:164      LDI16 RP1,__ovl_return
.org 0x2C88
    PUSH16 RP1 ; __overlay_dispatch.asm:165      PUSH16 RP1
.org 0x2C8A
    PUSH16 RP0 ; __overlay_dispatch.asm:166      PUSH16 RP0
.org 0x2C8C
    RET ; __overlay_dispatch.asm:167      RET
.org 0x2C8D
    PUSH16 RP0 ; __overlay_dispatch.asm:169      PUSH16 RP0
.org 0x2C8F
    LD R0,[0x8789] ; __overlay_dispatch.asm:170      LD R0,[__ovl_depth]
.org 0x2C93
    DEC R0 ; __overlay_dispatch.asm:171      DEC R0
.org 0x2C95
    ST [0x8789],R0 ; __overlay_dispatch.asm:172      ST [__ovl_depth],R0
.org 0x2C99
    LDI R1,0x00 ; __overlay_dispatch.asm:173      LDI R1,0
.org 0x2C9C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:174      ADD16 RP0,RP0
.org 0x2C9E
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:175      ADD16 RP0,RP0
.org 0x2CA0
    LDI16 RP2,0x878A ; __overlay_dispatch.asm:176      LDI16 RP2,__ovl_records
.org 0x2CA4
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:177      ADD16 RP0,RP2
.org 0x2CA6
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:178      LDX16 RP1,[RP0]
.org 0x2CA8
    INC16 RP0 ; __overlay_dispatch.asm:179      INC16 RP0
.org 0x2CAA
    INC16 RP0 ; __overlay_dispatch.asm:180      INC16 RP0
.org 0x2CAC
    LDX R4,[RP0] ; __overlay_dispatch.asm:181      LDX R4,[RP0]
.org 0x2CAE
    ST [0xF000],R4 ; __overlay_dispatch.asm:182      ST [0xF000],R4
.org 0x2CB2
    POP16 RP0 ; __overlay_dispatch.asm:183      POP16 RP0
.org 0x2CB4
    PUSH16 RP1 ; __overlay_dispatch.asm:184      PUSH16 RP1
.org 0x2CB6
    RET ; __overlay_dispatch.asm:185      RET
.org 0x2CB7
    DI ; __overlay_dispatch.asm:187      DI
.org 0x2CB8
    HALT ; __overlay_dispatch.asm:188      HALT
.org 0x2CB9
    JR -4 ; __overlay_dispatch.asm:189      JR __ovl_fault
.org 0x2CBB
    DI ; ahn8_irq.asm:5      DI
.org 0x2CBC
    RET ; ahn8_irq.asm:6      RET
.org 0x2CBD
    EI ; ahn8_irq.asm:9      EI
.org 0x2CBE
    RET ; ahn8_irq.asm:10      RET
.org 0x2CBF
    RET ; ahn8_hal.c:10      RET
.org 0x2CC0
    LDI16 RP1,0x0008 ; ahn8_hal.c:14      LDI16 RP1,8
.org 0x2CC4
    SUB16 RP3,RP1 ; ahn8_hal.c:15      SUB16 RP3,RP1
.org 0x2CC6
    LDI16 RP1,0xA000 ; ahn8_hal.c:16      LDI16 RP1,0xA000
.org 0x2CCA
    CMP16 RP3,RP1 ; ahn8_hal.c:17      CMP16 RP3,RP1
.org 0x2CCC
    BHS +3 ; ahn8_hal.c:18      BHS +3
.org 0x2CCE
    JMP 0x2F4B ; ahn8_hal.c:19      JMP __frame_fault
.org 0x2CD1
    LDS16 RP0,[SP+2] ; ahn8_hal.c:20      LDS16 RP0,[SP+2]
.org 0x2CD4
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:21      STXI16 [RP3+0],RP0
.org 0x2CD7
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:24      LDXI16 RP0,[RP3+0]
.org 0x2CDA
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:25      STXI16 [RP3+2],RP0
.org 0x2CDD
    CALL 0x0F88 ; ahn8_hal.c:30      CALL c_61686E385F62696F735F76657273696F6E
.org 0x2CE0
    LDI16 RP1,0x0103 ; ahn8_hal.c:31      LDI16 RP1,0x0103
.org 0x2CE4
    CMP16 RP0,RP1 ; ahn8_hal.c:32      CMP16 RP0,RP1
.org 0x2CE6
    BHS +7 ; ahn8_hal.c:33      BHS L_7
.org 0x2CE8
    LDI16 RP0,0x0082 ; ahn8_hal.c:35      LDI16 RP0,0x0082
.org 0x2CEC
    JMP 0x2DD5 ; ahn8_hal.c:36      JMP L_1
.org 0x2CEF
    LDI16 RP0,0xF382 ; ahn8_hal.c:39      LDI16 RP0,0xF382
.org 0x2CF3
    LDX16 RP0,[RP0] ; ahn8_hal.c:40      LDX16 RP0,[RP0]
.org 0x2CF5
    OR R0,R1 ; ahn8_hal.c:41      OR R0,R1
.org 0x2CF7
    BEQ +7 ; ahn8_hal.c:42      BEQ L_9
.org 0x2CF9
    LDI16 RP0,0x0083 ; ahn8_hal.c:44      LDI16 RP0,0x0083
.org 0x2CFD
    JMP 0x2DD5 ; ahn8_hal.c:45      JMP L_1
.org 0x2D00
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:48      LDXI16 RP0,[RP3+2]
.org 0x2D03
    OR R0,R1 ; ahn8_hal.c:49      OR R0,R1
.org 0x2D05
    BNE +3 ; ahn8_hal.c:50      BNE +3
.org 0x2D07
    JMP 0x2DBE ; ahn8_hal.c:51      JMP L_11
.org 0x2D0A
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:53      LDXI16 RP0,[RP3+2]
.org 0x2D0D
    LDI16 RP1,0x8010 ; ahn8_hal.c:54      LDI16 RP1,0x8010
.org 0x2D11
    CMP16 RP0,RP1 ; ahn8_hal.c:55      CMP16 RP0,RP1
.org 0x2D13
    BLO +31 ; ahn8_hal.c:56      BLO L_16
.org 0x2D15
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:58      LDXI16 RP0,[RP3+2]
.org 0x2D18
    LDI16 RP1,0x9FF0 ; ahn8_hal.c:59      LDI16 RP1,0x9FF0
.org 0x2D1C
    CMP16 RP0,RP1 ; ahn8_hal.c:60      CMP16 RP0,RP1
.org 0x2D1E
    LDI16 RP0,0x0001 ; ahn8_hal.c:61      LDI16 RP0,1
.org 0x2D22
    BHI +4 ; ahn8_hal.c:62      BHI +4
.org 0x2D24
    LDI16 RP0,0x0000 ; ahn8_hal.c:63      LDI16 RP0,0
.org 0x2D28
    OR R0,R1 ; ahn8_hal.c:64      OR R0,R1
.org 0x2D2A
    LDI16 RP0,0x0000 ; ahn8_hal.c:65      LDI16 RP0,0
.org 0x2D2E
    BEQ +2 ; ahn8_hal.c:66      BEQ +2
.org 0x2D30
    INC16 RP0 ; ahn8_hal.c:67      INC16 RP0
.org 0x2D32
    JR +4 ; ahn8_hal.c:68      JR L_17
.org 0x2D34
    LDI16 RP0,0x0001 ; ahn8_hal.c:70      LDI16 RP0,1
.org 0x2D38
    OR R0,R1 ; ahn8_hal.c:72      OR R0,R1
.org 0x2D3A
    BEQ +7 ; ahn8_hal.c:73      BEQ L_14
.org 0x2D3C
    LDI16 RP0,0x0082 ; ahn8_hal.c:75      LDI16 RP0,0x0082
.org 0x2D40
    JMP 0x2DD5 ; ahn8_hal.c:76      JMP L_1
.org 0x2D43
    LDI16 RP0,0x0000 ; ahn8_hal.c:79      LDI16 RP0,0x0000
.org 0x2D47
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:80      STXI16 [RP3+4],RP0
.org 0x2D4A
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:82      LDXI16 RP0,[RP3+4]
.org 0x2D4D
    LDI16 RP1,0x0008 ; ahn8_hal.c:83      LDI16 RP1,0x0008
.org 0x2D51
    CMP16 RP0,RP1 ; ahn8_hal.c:84      CMP16 RP0,RP1
.org 0x2D53
    BHS +105 ; ahn8_hal.c:85      BHS L_21
.org 0x2D55
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:88      LDXI16 RP0,[RP3+0]
.org 0x2D58
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:89      LDXI16 RP1,[RP3+4]
.org 0x2D5B
    ADD16 RP1,RP1 ; ahn8_hal.c:90      ADD16 RP1,RP1
.org 0x2D5D
    ADD16 RP0,RP1 ; ahn8_hal.c:91      ADD16 RP0,RP1
.org 0x2D5F
    LDX16 RP0,[RP0] ; ahn8_hal.c:92      LDX16 RP0,[RP0]
.org 0x2D61
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:93      STXI16 [RP3+6],RP0
.org 0x2D64
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:95      LDXI16 RP0,[RP3+6]
.org 0x2D67
    OR R0,R1 ; ahn8_hal.c:96      OR R0,R1
.org 0x2D69
    BEQ +58 ; ahn8_hal.c:97      BEQ L_25
.org 0x2D6B
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:99      LDXI16 RP0,[RP3+6]
.org 0x2D6E
    LDI16 RP1,0x1000 ; ahn8_hal.c:100      LDI16 RP1,0x1000
.org 0x2D72
    CMP16 RP0,RP1 ; ahn8_hal.c:101      CMP16 RP0,RP1
.org 0x2D74
    BLO +31 ; ahn8_hal.c:102      BLO L_27
.org 0x2D76
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:104      LDXI16 RP0,[RP3+6]
.org 0x2D79
    LDI16 RP1,0x8000 ; ahn8_hal.c:105      LDI16 RP1,0x8000
.org 0x2D7D
    CMP16 RP0,RP1 ; ahn8_hal.c:106      CMP16 RP0,RP1
.org 0x2D7F
    LDI16 RP0,0x0001 ; ahn8_hal.c:107      LDI16 RP0,1
.org 0x2D83
    BHS +4 ; ahn8_hal.c:108      BHS +4
.org 0x2D85
    LDI16 RP0,0x0000 ; ahn8_hal.c:109      LDI16 RP0,0
.org 0x2D89
    OR R0,R1 ; ahn8_hal.c:110      OR R0,R1
.org 0x2D8B
    LDI16 RP0,0x0000 ; ahn8_hal.c:111      LDI16 RP0,0
.org 0x2D8F
    BEQ +2 ; ahn8_hal.c:112      BEQ +2
.org 0x2D91
    INC16 RP0 ; ahn8_hal.c:113      INC16 RP0
.org 0x2D93
    JR +4 ; ahn8_hal.c:114      JR L_28
.org 0x2D95
    LDI16 RP0,0x0001 ; ahn8_hal.c:116      LDI16 RP0,1
.org 0x2D99
    OR R0,R1 ; ahn8_hal.c:118      OR R0,R1
.org 0x2D9B
    LDI16 RP0,0x0000 ; ahn8_hal.c:119      LDI16 RP0,0
.org 0x2D9F
    BEQ +2 ; ahn8_hal.c:120      BEQ +2
.org 0x2DA1
    INC16 RP0 ; ahn8_hal.c:121      INC16 RP0
.org 0x2DA3
    JR +4 ; ahn8_hal.c:122      JR L_26
.org 0x2DA5
    LDI16 RP0,0x0000 ; ahn8_hal.c:124      LDI16 RP0,0
.org 0x2DA9
    OR R0,R1 ; ahn8_hal.c:126      OR R0,R1
.org 0x2DAB
    BEQ +6 ; ahn8_hal.c:127      BEQ L_23
.org 0x2DAD
    LDI16 RP0,0x0082 ; ahn8_hal.c:129      LDI16 RP0,0x0082
.org 0x2DB1
    JR +34 ; ahn8_hal.c:130      JR L_1
.org 0x2DB3
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:135      LDXI16 RP0,[RP3+4]
.org 0x2DB6
    INC16 RP0 ; ahn8_hal.c:136      INC16 RP0
.org 0x2DB8
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:137      STXI16 [RP3+4],RP0
.org 0x2DBB
    JMP 0x2D4A ; ahn8_hal.c:138      JMP L_19
.org 0x2DBE
    LDI16 RP0,0x800E ; ahn8_hal.c:144      LDI16 RP0,0x800E
.org 0x2DC2
    PUSH16 RP0 ; ahn8_hal.c:145      PUSH16 RP0
.org 0x2DC4
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:146      LDXI16 RP0,[RP3+2]
.org 0x2DC7
    POP16 RP1 ; ahn8_hal.c:147      POP16 RP1
.org 0x2DC9
    STX16 [RP1],RP0 ; ahn8_hal.c:148      STX16 [RP1],RP0
.org 0x2DCB
    LDI16 RP0,0x0000 ; ahn8_hal.c:150      LDI16 RP0,0x0000
.org 0x2DCF
    JR +4 ; ahn8_hal.c:151      JR L_1
.org 0x2DD1
    LDI16 RP0,0x0000 ; ahn8_hal.c:153      LDI16 RP0,0
.org 0x2DD5
    LDI16 RP1,0x0008 ; ahn8_hal.c:155      LDI16 RP1,8
.org 0x2DD9
    ADD16 RP3,RP1 ; ahn8_hal.c:156      ADD16 RP3,RP1
.org 0x2DDB
    RET ; ahn8_hal.c:157      RET
.org 0x2DDC
    LDI16 RP1,0x0008 ; ahn8_hal.c:161      LDI16 RP1,8
.org 0x2DE0
    SUB16 RP3,RP1 ; ahn8_hal.c:162      SUB16 RP3,RP1
.org 0x2DE2
    LDI16 RP1,0xA000 ; ahn8_hal.c:163      LDI16 RP1,0xA000
.org 0x2DE6
    CMP16 RP3,RP1 ; ahn8_hal.c:164      CMP16 RP3,RP1
.org 0x2DE8
    BHS +3 ; ahn8_hal.c:165      BHS +3
.org 0x2DEA
    JMP 0x2F4B ; ahn8_hal.c:166      JMP __frame_fault
.org 0x2DED
    LDS16 RP0,[SP+2] ; ahn8_hal.c:167      LDS16 RP0,[SP+2]
.org 0x2DF0
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:168      STXI16 [RP3+0],RP0
.org 0x2DF3
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:171      LDXI16 RP0,[RP3+0]
.org 0x2DF6
    LDI16 RP1,0x00FF ; ahn8_hal.c:172      LDI16 RP1,0x00FF
.org 0x2DFA
    CMP16 RP0,RP1 ; ahn8_hal.c:173      CMP16 RP0,RP1
.org 0x2DFC
    BLS +6 ; ahn8_hal.c:174      BLS L_32
.org 0x2DFE
    LDI16 RP0,0x0082 ; ahn8_hal.c:176      LDI16 RP0,0x0082
.org 0x2E02
    JR +46 ; ahn8_hal.c:177      JR L_29
.org 0x2E04
    LDI16 RP0,0xF383 ; ahn8_hal.c:180      LDI16 RP0,0xF383
.org 0x2E08
    PUSH16 RP0 ; ahn8_hal.c:181      PUSH16 RP0
.org 0x2E0A
    LDI16 RP0,0x0000 ; ahn8_hal.c:182      LDI16 RP0,0x0000
.org 0x2E0E
    LDI R1,0x00 ; ahn8_hal.c:183      LDI R1,0
.org 0x2E11
    POP16 RP1 ; ahn8_hal.c:184      POP16 RP1
.org 0x2E13
    STX [RP1],R0 ; ahn8_hal.c:185      STX [RP1],R0
.org 0x2E15
    LDI16 RP0,0xF382 ; ahn8_hal.c:187      LDI16 RP0,0xF382
.org 0x2E19
    PUSH16 RP0 ; ahn8_hal.c:188      PUSH16 RP0
.org 0x2E1B
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:189      LDXI16 RP0,[RP3+0]
.org 0x2E1E
    LDI R1,0x00 ; ahn8_hal.c:190      LDI R1,0
.org 0x2E21
    LDI R1,0x00 ; ahn8_hal.c:191      LDI R1,0
.org 0x2E24
    POP16 RP1 ; ahn8_hal.c:192      POP16 RP1
.org 0x2E26
    STX [RP1],R0 ; ahn8_hal.c:193      STX [RP1],R0
.org 0x2E28
    LDI16 RP0,0x0000 ; ahn8_hal.c:195      LDI16 RP0,0x0000
.org 0x2E2C
    JR +4 ; ahn8_hal.c:196      JR L_29
.org 0x2E2E
    LDI16 RP0,0x0000 ; ahn8_hal.c:198      LDI16 RP0,0
.org 0x2E32
    LDI16 RP1,0x0008 ; ahn8_hal.c:200      LDI16 RP1,8
.org 0x2E36
    ADD16 RP3,RP1 ; ahn8_hal.c:201      ADD16 RP3,RP1
.org 0x2E38
    RET ; ahn8_hal.c:202      RET
.org 0x2E39
    LDI16 RP1,0x0008 ; ahn8_hal.c:206      LDI16 RP1,8
.org 0x2E3D
    SUB16 RP3,RP1 ; ahn8_hal.c:207      SUB16 RP3,RP1
.org 0x2E3F
    LDI16 RP1,0xA000 ; ahn8_hal.c:208      LDI16 RP1,0xA000
.org 0x2E43
    CMP16 RP3,RP1 ; ahn8_hal.c:209      CMP16 RP3,RP1
.org 0x2E45
    BHS +3 ; ahn8_hal.c:210      BHS +3
.org 0x2E47
    JMP 0x2F4B ; ahn8_hal.c:211      JMP __frame_fault
.org 0x2E4A
    LDS16 RP0,[SP+2] ; ahn8_hal.c:212      LDS16 RP0,[SP+2]
.org 0x2E4D
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:213      STXI16 [RP3+0],RP0
.org 0x2E50
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:216      LDXI16 RP0,[RP3+0]
.org 0x2E53
    LDI16 RP1,0x0007 ; ahn8_hal.c:217      LDI16 RP1,0x0007
.org 0x2E57
    CMP16 RP0,RP1 ; ahn8_hal.c:218      CMP16 RP0,RP1
.org 0x2E59
    BLS +6 ; ahn8_hal.c:219      BLS L_37
.org 0x2E5B
    LDI16 RP0,0x0082 ; ahn8_hal.c:221      LDI16 RP0,0x0082
.org 0x2E5F
    JR +29 ; ahn8_hal.c:222      JR L_34
.org 0x2E61
    LDI16 RP0,0xF100 ; ahn8_hal.c:225      LDI16 RP0,0xF100
.org 0x2E65
    PUSH16 RP0 ; ahn8_hal.c:226      PUSH16 RP0
.org 0x2E67
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:227      LDXI16 RP0,[RP3+0]
.org 0x2E6A
    LDI R1,0x00 ; ahn8_hal.c:228      LDI R1,0
.org 0x2E6D
    LDI R1,0x00 ; ahn8_hal.c:229      LDI R1,0
.org 0x2E70
    POP16 RP1 ; ahn8_hal.c:230      POP16 RP1
.org 0x2E72
    STX [RP1],R0 ; ahn8_hal.c:231      STX [RP1],R0
.org 0x2E74
    LDI16 RP0,0x0000 ; ahn8_hal.c:232      LDI16 RP0,0x0000
.org 0x2E78
    JR +4 ; ahn8_hal.c:233      JR L_34
.org 0x2E7A
    LDI16 RP0,0x0000 ; ahn8_hal.c:235      LDI16 RP0,0
.org 0x2E7E
    LDI16 RP1,0x0008 ; ahn8_hal.c:237      LDI16 RP1,8
.org 0x2E82
    ADD16 RP3,RP1 ; ahn8_hal.c:238      ADD16 RP3,RP1
.org 0x2E84
    RET ; ahn8_hal.c:239      RET
.org 0x2E85
    LDI16 RP1,0x0008 ; ahn8_hal.c:243      LDI16 RP1,8
.org 0x2E89
    SUB16 RP3,RP1 ; ahn8_hal.c:244      SUB16 RP3,RP1
.org 0x2E8B
    LDI16 RP1,0xA000 ; ahn8_hal.c:245      LDI16 RP1,0xA000
.org 0x2E8F
    CMP16 RP3,RP1 ; ahn8_hal.c:246      CMP16 RP3,RP1
.org 0x2E91
    BHS +3 ; ahn8_hal.c:247      BHS +3
.org 0x2E93
    JMP 0x2F4B ; ahn8_hal.c:248      JMP __frame_fault
.org 0x2E96
    LDS16 RP0,[SP+4] ; ahn8_hal.c:249      LDS16 RP0,[SP+4]
.org 0x2E99
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:250      STXI16 [RP3+0],RP0
.org 0x2E9C
    LDS16 RP0,[SP+2] ; ahn8_hal.c:251      LDS16 RP0,[SP+2]
.org 0x2E9F
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:252      STXI16 [RP3+2],RP0
.org 0x2EA2
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:255      LDXI16 RP0,[RP3+0]
.org 0x2EA5
    LDI16 RP1,0x00FF ; ahn8_hal.c:256      LDI16 RP1,0x00FF
.org 0x2EA9
    CMP16 RP0,RP1 ; ahn8_hal.c:257      CMP16 RP0,RP1
.org 0x2EAB
    BHI +31 ; ahn8_hal.c:258      BHI L_44
.org 0x2EAD
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:260      LDXI16 RP0,[RP3+2]
.org 0x2EB0
    LDI16 RP1,0x0FFF ; ahn8_hal.c:261      LDI16 RP1,0x0FFF
.org 0x2EB4
    CMP16 RP0,RP1 ; ahn8_hal.c:262      CMP16 RP0,RP1
.org 0x2EB6
    LDI16 RP0,0x0001 ; ahn8_hal.c:263      LDI16 RP0,1
.org 0x2EBA
    BHI +4 ; ahn8_hal.c:264      BHI +4
.org 0x2EBC
    LDI16 RP0,0x0000 ; ahn8_hal.c:265      LDI16 RP0,0
.org 0x2EC0
    OR R0,R1 ; ahn8_hal.c:266      OR R0,R1
.org 0x2EC2
    LDI16 RP0,0x0000 ; ahn8_hal.c:267      LDI16 RP0,0
.org 0x2EC6
    BEQ +2 ; ahn8_hal.c:268      BEQ +2
.org 0x2EC8
    INC16 RP0 ; ahn8_hal.c:269      INC16 RP0
.org 0x2ECA
    JR +4 ; ahn8_hal.c:270      JR L_45
.org 0x2ECC
    LDI16 RP0,0x0001 ; ahn8_hal.c:272      LDI16 RP0,1
.org 0x2ED0
    OR R0,R1 ; ahn8_hal.c:274      OR R0,R1
.org 0x2ED2
    BEQ +6 ; ahn8_hal.c:275      BEQ L_42
.org 0x2ED4
    LDI16 RP0,0x0082 ; ahn8_hal.c:277      LDI16 RP0,0x0082
.org 0x2ED8
    JR +106 ; ahn8_hal.c:278      JR L_39
.org 0x2EDA
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:281      LDXI16 RP0,[RP3+0]
.org 0x2EDD
    SHL R0 ; ahn8_hal.c:282      SHL R0
.org 0x2EDF
    RCL R1 ; ahn8_hal.c:283      RCL R1
.org 0x2EE1
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:284      STXI16 [RP3+0],RP0
.org 0x2EE4
    LDI16 RP0,0xF110 ; ahn8_hal.c:286      LDI16 RP0,0xF110
.org 0x2EE8
    PUSH16 RP0 ; ahn8_hal.c:287      PUSH16 RP0
.org 0x2EEA
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:288      LDXI16 RP0,[RP3+0]
.org 0x2EED
    LDI R1,0x00 ; ahn8_hal.c:289      LDI R1,0
.org 0x2EF0
    LDI R1,0x00 ; ahn8_hal.c:290      LDI R1,0
.org 0x2EF3
    POP16 RP1 ; ahn8_hal.c:291      POP16 RP1
.org 0x2EF5
    STX [RP1],R0 ; ahn8_hal.c:292      STX [RP1],R0
.org 0x2EF7
    LDI16 RP0,0xF111 ; ahn8_hal.c:294      LDI16 RP0,0xF111
.org 0x2EFB
    PUSH16 RP0 ; ahn8_hal.c:295      PUSH16 RP0
.org 0x2EFD
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:296      LDXI16 RP0,[RP3+0]
.org 0x2F00
    MOV R0,R1 ; ahn8_hal.c:297      MOV R0,R1
.org 0x2F02
    LDI R1,0x00 ; ahn8_hal.c:298      LDI R1,0
.org 0x2F05
    LDI R1,0x00 ; ahn8_hal.c:299      LDI R1,0
.org 0x2F08
    LDI R1,0x00 ; ahn8_hal.c:300      LDI R1,0
.org 0x2F0B
    POP16 RP1 ; ahn8_hal.c:301      POP16 RP1
.org 0x2F0D
    STX [RP1],R0 ; ahn8_hal.c:302      STX [RP1],R0
.org 0x2F0F
    LDI16 RP0,0xF112 ; ahn8_hal.c:304      LDI16 RP0,0xF112
.org 0x2F13
    PUSH16 RP0 ; ahn8_hal.c:305      PUSH16 RP0
.org 0x2F15
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:306      LDXI16 RP0,[RP3+2]
.org 0x2F18
    LDI R1,0x00 ; ahn8_hal.c:307      LDI R1,0
.org 0x2F1B
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x2F1E
    POP16 RP1 ; ahn8_hal.c:309      POP16 RP1
.org 0x2F20
    STX [RP1],R0 ; ahn8_hal.c:310      STX [RP1],R0
.org 0x2F22
    LDI16 RP0,0xF112 ; ahn8_hal.c:312      LDI16 RP0,0xF112
.org 0x2F26
    PUSH16 RP0 ; ahn8_hal.c:313      PUSH16 RP0
.org 0x2F28
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:314      LDXI16 RP0,[RP3+2]
.org 0x2F2B
    MOV R0,R1 ; ahn8_hal.c:315      MOV R0,R1
.org 0x2F2D
    LDI R1,0x00 ; ahn8_hal.c:316      LDI R1,0
.org 0x2F30
    LDI R1,0x00 ; ahn8_hal.c:317      LDI R1,0
.org 0x2F33
    LDI R1,0x00 ; ahn8_hal.c:318      LDI R1,0
.org 0x2F36
    POP16 RP1 ; ahn8_hal.c:319      POP16 RP1
.org 0x2F38
    STX [RP1],R0 ; ahn8_hal.c:320      STX [RP1],R0
.org 0x2F3A
    LDI16 RP0,0x0000 ; ahn8_hal.c:322      LDI16 RP0,0x0000
.org 0x2F3E
    JR +4 ; ahn8_hal.c:323      JR L_39
.org 0x2F40
    LDI16 RP0,0x0000 ; ahn8_hal.c:325      LDI16 RP0,0
.org 0x2F44
    LDI16 RP1,0x0008 ; ahn8_hal.c:327      LDI16 RP1,8
.org 0x2F48
    ADD16 RP3,RP1 ; ahn8_hal.c:328      ADD16 RP3,RP1
.org 0x2F4A
    RET ; ahn8_hal.c:329      RET
.org 0x2F4B
    HALT ; ahn8_hal.c:331      HALT
.org 0x2F4C
    JR -3 ; ahn8_hal.c:332      JR __frame_fault
.org 0x2F4E
    LDI16 RP0,0x87DC ; ahn8_input2.c:30      LDI16 RP0,g_normal_18
.org 0x2F52
    LDI16 RP1,0x3C5A ; ahn8_input2.c:31      LDI16 RP1,init_0
.org 0x2F56
    LDI16 RP2,0x0080 ; ahn8_input2.c:32      LDI16 RP2,128
.org 0x2F5A
    PUSH16 RP3 ; ahn8_input2.c:33      PUSH16 RP3
.org 0x2F5C
    LDX R6,[RP1] ; ahn8_input2.c:35      LDX R6,[RP1]
.org 0x2F5E
    STX [RP0],R6 ; ahn8_input2.c:36      STX [RP0],R6
.org 0x2F60
    INC16 RP0 ; ahn8_input2.c:37      INC16 RP0
.org 0x2F62
    INC16 RP1 ; ahn8_input2.c:38      INC16 RP1
.org 0x2F64
    DEC16 RP2 ; ahn8_input2.c:39      DEC16 RP2
.org 0x2F66
    BNE -12 ; ahn8_input2.c:40      BNE L_1
.org 0x2F68
    POP16 RP3 ; ahn8_input2.c:41      POP16 RP3
.org 0x2F6A
    LDI16 RP0,0x885C ; ahn8_input2.c:43      LDI16 RP0,g_upper_146
.org 0x2F6E
    LDI16 RP1,0x3CDA ; ahn8_input2.c:44      LDI16 RP1,init_1
.org 0x2F72
    LDI16 RP2,0x0080 ; ahn8_input2.c:45      LDI16 RP2,128
.org 0x2F76
    PUSH16 RP3 ; ahn8_input2.c:46      PUSH16 RP3
.org 0x2F78
    LDX R6,[RP1] ; ahn8_input2.c:48      LDX R6,[RP1]
.org 0x2F7A
    STX [RP0],R6 ; ahn8_input2.c:49      STX [RP0],R6
.org 0x2F7C
    INC16 RP0 ; ahn8_input2.c:50      INC16 RP0
.org 0x2F7E
    INC16 RP1 ; ahn8_input2.c:51      INC16 RP1
.org 0x2F80
    DEC16 RP2 ; ahn8_input2.c:52      DEC16 RP2
.org 0x2F82
    BNE -12 ; ahn8_input2.c:53      BNE L_2
.org 0x2F84
    POP16 RP3 ; ahn8_input2.c:54      POP16 RP3
.org 0x2F86
    RET ; ahn8_input2.c:55      RET
.org 0x2F87
    LDI16 RP1,0x000A ; ahn8_input2.c:59      LDI16 RP1,10
.org 0x2F8B
    SUB16 RP3,RP1 ; ahn8_input2.c:60      SUB16 RP3,RP1
.org 0x2F8D
    LDI16 RP1,0xA000 ; ahn8_input2.c:61      LDI16 RP1,0xA000
.org 0x2F91
    CMP16 RP3,RP1 ; ahn8_input2.c:62      CMP16 RP3,RP1
.org 0x2F93
    BHS +3 ; ahn8_input2.c:63      BHS +3
.org 0x2F95
    JMP 0x3C57 ; ahn8_input2.c:64      JMP __frame_fault
.org 0x2F98
    LD16 RP0,[0x87DA] ; ahn8_input2.c:70      LD16 RP0,[g_queued_16]
.org 0x2F9C
    OR R0,R1 ; ahn8_input2.c:71      OR R0,R1
.org 0x2F9E
    BEQ +21 ; ahn8_input2.c:72      BEQ L_9
.org 0x2FA0
    LD16 RP0,[0x87DA] ; ahn8_input2.c:74      LD16 RP0,[g_queued_16]
.org 0x2FA4
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:75      STXI16 [RP3+2],RP0
.org 0x2FA7
    LDI16 RP0,0x0000 ; ahn8_input2.c:76      LDI16 RP0,0x0000
.org 0x2FAB
    ST16 [0x87DA],RP0 ; ahn8_input2.c:77      ST16 [g_queued_16+0],RP0
.org 0x2FAF
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:78      LDXI16 RP0,[RP3+2]
.org 0x2FB2
    JMP 0x3C50 ; ahn8_input2.c:79      JMP L_3
.org 0x2FB5
    CALL 0x0F9A ; ahn8_input2.c:84      CALL c_61686E385F6B6579
.org 0x2FB8
    STXI16 [RP3+0],RP0 ; ahn8_input2.c:85      STXI16 [RP3+0],RP0
.org 0x2FBB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:86      LDXI16 RP0,[RP3+0]
.org 0x2FBE
    LDI16 RP1,0xFFFF ; ahn8_input2.c:87      LDI16 RP1,0xFFFF
.org 0x2FC2
    CMP16 RP0,RP1 ; ahn8_input2.c:88      CMP16 RP0,RP1
.org 0x2FC4
    BNE +7 ; ahn8_input2.c:89      BNE L_17
.org 0x2FC6
    LDI16 RP0,0x0000 ; ahn8_input2.c:91      LDI16 RP0,0x0000
.org 0x2FCA
    JMP 0x3C50 ; ahn8_input2.c:92      JMP L_3
.org 0x2FCD
    LD16 RP0,[0x87D2] ; ahn8_input2.c:95      LD16 RP0,[g_pause_bytes_8]
.org 0x2FD1
    OR R0,R1 ; ahn8_input2.c:96      OR R0,R1
.org 0x2FD3
    BEQ +17 ; ahn8_input2.c:97      BEQ L_19
.org 0x2FD5
    LD16 RP0,[0x87D2] ; ahn8_input2.c:99      LD16 RP0,[g_pause_bytes_8]
.org 0x2FD9
    MOV16 RP2,RP0 ; ahn8_input2.c:100      MOV16 RP2,RP0
.org 0x2FDB
    DEC16 RP0 ; ahn8_input2.c:101      DEC16 RP0
.org 0x2FDD
    ST16 [0x87D2],RP0 ; ahn8_input2.c:102      ST16 [g_pause_bytes_8+0],RP0
.org 0x2FE1
    MOV16 RP0,RP2 ; ahn8_input2.c:103      MOV16 RP0,RP2
.org 0x2FE3
    JMP 0x3C49 ; ahn8_input2.c:104      JMP L_14
.org 0x2FE6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:108      LDXI16 RP0,[RP3+0]
.org 0x2FE9
    LDI16 RP1,0x00E1 ; ahn8_input2.c:109      LDI16 RP1,0x00E1
.org 0x2FED
    CMP16 RP0,RP1 ; ahn8_input2.c:110      CMP16 RP0,RP1
.org 0x2FEF
    BNE +27 ; ahn8_input2.c:111      BNE L_22
.org 0x2FF1
    LDI16 RP0,0x0007 ; ahn8_input2.c:113      LDI16 RP0,0x0007
.org 0x2FF5
    ST16 [0x87D2],RP0 ; ahn8_input2.c:114      ST16 [g_pause_bytes_8+0],RP0
.org 0x2FF9
    LDI16 RP0,0x0000 ; ahn8_input2.c:115      LDI16 RP0,0x0000
.org 0x2FFD
    ST16 [0x87CC],RP0 ; ahn8_input2.c:116      ST16 [g_release_2+0],RP0
.org 0x3001
    LDI16 RP0,0x0000 ; ahn8_input2.c:117      LDI16 RP0,0x0000
.org 0x3005
    ST16 [0x87CE],RP0 ; ahn8_input2.c:118      ST16 [g_extended_4+0],RP0
.org 0x3009
    JMP 0x3C49 ; ahn8_input2.c:119      JMP L_14
.org 0x300C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:123      LDXI16 RP0,[RP3+0]
.org 0x300F
    LDI16 RP1,0x00E0 ; ahn8_input2.c:124      LDI16 RP1,0x00E0
.org 0x3013
    CMP16 RP0,RP1 ; ahn8_input2.c:125      CMP16 RP0,RP1
.org 0x3015
    BNE +11 ; ahn8_input2.c:126      BNE L_25
.org 0x3017
    LDI16 RP0,0x0001 ; ahn8_input2.c:128      LDI16 RP0,0x0001
.org 0x301B
    ST16 [0x87CE],RP0 ; ahn8_input2.c:129      ST16 [g_extended_4+0],RP0
.org 0x301F
    JMP 0x3C49 ; ahn8_input2.c:130      JMP L_14
.org 0x3022
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:134      LDXI16 RP0,[RP3+0]
.org 0x3025
    LDI16 RP1,0x00F0 ; ahn8_input2.c:135      LDI16 RP1,0x00F0
.org 0x3029
    CMP16 RP0,RP1 ; ahn8_input2.c:136      CMP16 RP0,RP1
.org 0x302B
    BNE +11 ; ahn8_input2.c:137      BNE L_28
.org 0x302D
    LDI16 RP0,0x0001 ; ahn8_input2.c:139      LDI16 RP0,0x0001
.org 0x3031
    ST16 [0x87CC],RP0 ; ahn8_input2.c:140      ST16 [g_release_2+0],RP0
.org 0x3035
    JMP 0x3C49 ; ahn8_input2.c:141      JMP L_14
.org 0x3038
    LD16 RP0,[0x87CE] ; ahn8_input2.c:145      LD16 RP0,[g_extended_4]
.org 0x303C
    OR R0,R1 ; ahn8_input2.c:146      OR R0,R1
.org 0x303E
    BNE +3 ; ahn8_input2.c:147      BNE +3
.org 0x3040
    JMP 0x3193 ; ahn8_input2.c:148      JMP L_31
.org 0x3043
    LDI16 RP0,0x0000 ; ahn8_input2.c:150      LDI16 RP0,0x0000
.org 0x3047
    ST16 [0x87CE],RP0 ; ahn8_input2.c:151      ST16 [g_extended_4+0],RP0
.org 0x304B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:153      LDXI16 RP0,[RP3+0]
.org 0x304E
    LDI16 RP1,0x0011 ; ahn8_input2.c:154      LDI16 RP1,0x0011
.org 0x3052
    CMP16 RP0,RP1 ; ahn8_input2.c:155      CMP16 RP0,RP1
.org 0x3054
    BNE +43 ; ahn8_input2.c:156      BNE L_34
.org 0x3056
    LD16 RP0,[0x87CC] ; ahn8_input2.c:158      LD16 RP0,[g_release_2]
.org 0x305A
    OR R0,R1 ; ahn8_input2.c:159      OR R0,R1
.org 0x305C
    BEQ +13 ; ahn8_input2.c:160      BEQ L_37
.org 0x305E
    LD16 RP0,[0x87D6] ; ahn8_input2.c:162      LD16 RP0,[g_mods_12]
.org 0x3062
    ANDI R0,0xEF ; ahn8_input2.c:163      ANDI R0,239
.org 0x3065
    ST16 [0x87D6],RP0 ; ahn8_input2.c:164      ST16 [g_mods_12+0],RP0
.org 0x3069
    JR +11 ; ahn8_input2.c:165      JR L_38
.org 0x306B
    LD16 RP0,[0x87D6] ; ahn8_input2.c:167      LD16 RP0,[g_mods_12]
.org 0x306F
    ORI R0,0x10 ; ahn8_input2.c:168      ORI R0,16
.org 0x3072
    ST16 [0x87D6],RP0 ; ahn8_input2.c:169      ST16 [g_mods_12+0],RP0
.org 0x3076
    LDI16 RP0,0x0000 ; ahn8_input2.c:171      LDI16 RP0,0x0000
.org 0x307A
    ST16 [0x87CC],RP0 ; ahn8_input2.c:172      ST16 [g_release_2+0],RP0
.org 0x307E
    JMP 0x3C49 ; ahn8_input2.c:173      JMP L_14
.org 0x3081
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:177      LDXI16 RP0,[RP3+0]
.org 0x3084
    LDI16 RP1,0x0014 ; ahn8_input2.c:178      LDI16 RP1,0x0014
.org 0x3088
    CMP16 RP0,RP1 ; ahn8_input2.c:179      CMP16 RP0,RP1
.org 0x308A
    BNE +43 ; ahn8_input2.c:180      BNE L_39
.org 0x308C
    LD16 RP0,[0x87CC] ; ahn8_input2.c:182      LD16 RP0,[g_release_2]
.org 0x3090
    OR R0,R1 ; ahn8_input2.c:183      OR R0,R1
.org 0x3092
    BEQ +13 ; ahn8_input2.c:184      BEQ L_42
.org 0x3094
    LD16 RP0,[0x87D6] ; ahn8_input2.c:186      LD16 RP0,[g_mods_12]
.org 0x3098
    ANDI R0,0xFB ; ahn8_input2.c:187      ANDI R0,251
.org 0x309B
    ST16 [0x87D6],RP0 ; ahn8_input2.c:188      ST16 [g_mods_12+0],RP0
.org 0x309F
    JR +11 ; ahn8_input2.c:189      JR L_43
.org 0x30A1
    LD16 RP0,[0x87D6] ; ahn8_input2.c:191      LD16 RP0,[g_mods_12]
.org 0x30A5
    ORI R0,0x04 ; ahn8_input2.c:192      ORI R0,4
.org 0x30A8
    ST16 [0x87D6],RP0 ; ahn8_input2.c:193      ST16 [g_mods_12+0],RP0
.org 0x30AC
    LDI16 RP0,0x0000 ; ahn8_input2.c:195      LDI16 RP0,0x0000
.org 0x30B0
    ST16 [0x87CC],RP0 ; ahn8_input2.c:196      ST16 [g_release_2+0],RP0
.org 0x30B4
    JMP 0x3C49 ; ahn8_input2.c:197      JMP L_14
.org 0x30B7
    LD16 RP0,[0x87CC] ; ahn8_input2.c:201      LD16 RP0,[g_release_2]
.org 0x30BB
    OR R0,R1 ; ahn8_input2.c:202      OR R0,R1
.org 0x30BD
    BEQ +11 ; ahn8_input2.c:203      BEQ L_44
.org 0x30BF
    LDI16 RP0,0x0000 ; ahn8_input2.c:205      LDI16 RP0,0x0000
.org 0x30C3
    ST16 [0x87CC],RP0 ; ahn8_input2.c:206      ST16 [g_release_2+0],RP0
.org 0x30C7
    JMP 0x3C49 ; ahn8_input2.c:207      JMP L_14
.org 0x30CA
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:211      LDXI16 RP0,[RP3+0]
.org 0x30CD
    LDI16 RP1,0x006B ; ahn8_input2.c:212      LDI16 RP1,0x006B
.org 0x30D1
    CMP16 RP0,RP1 ; ahn8_input2.c:213      CMP16 RP0,RP1
.org 0x30D3
    BNE +7 ; ahn8_input2.c:214      BNE L_47
.org 0x30D5
    LDI16 RP0,0x0101 ; ahn8_input2.c:216      LDI16 RP0,0x0101
.org 0x30D9
    JMP 0x3C50 ; ahn8_input2.c:217      JMP L_3
.org 0x30DC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:219      LDXI16 RP0,[RP3+0]
.org 0x30DF
    LDI16 RP1,0x0074 ; ahn8_input2.c:220      LDI16 RP1,0x0074
.org 0x30E3
    CMP16 RP0,RP1 ; ahn8_input2.c:221      CMP16 RP0,RP1
.org 0x30E5
    BNE +7 ; ahn8_input2.c:222      BNE L_49
.org 0x30E7
    LDI16 RP0,0x0102 ; ahn8_input2.c:224      LDI16 RP0,0x0102
.org 0x30EB
    JMP 0x3C50 ; ahn8_input2.c:225      JMP L_3
.org 0x30EE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:228      LDXI16 RP0,[RP3+0]
.org 0x30F1
    LDI16 RP1,0x0075 ; ahn8_input2.c:229      LDI16 RP1,0x0075
.org 0x30F5
    CMP16 RP0,RP1 ; ahn8_input2.c:230      CMP16 RP0,RP1
.org 0x30F7
    BNE +7 ; ahn8_input2.c:231      BNE L_51
.org 0x30F9
    LDI16 RP0,0x0103 ; ahn8_input2.c:233      LDI16 RP0,0x0103
.org 0x30FD
    JMP 0x3C50 ; ahn8_input2.c:234      JMP L_3
.org 0x3100
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:236      LDXI16 RP0,[RP3+0]
.org 0x3103
    LDI16 RP1,0x0072 ; ahn8_input2.c:237      LDI16 RP1,0x0072
.org 0x3107
    CMP16 RP0,RP1 ; ahn8_input2.c:238      CMP16 RP0,RP1
.org 0x3109
    BNE +7 ; ahn8_input2.c:239      BNE L_53
.org 0x310B
    LDI16 RP0,0x0104 ; ahn8_input2.c:241      LDI16 RP0,0x0104
.org 0x310F
    JMP 0x3C50 ; ahn8_input2.c:242      JMP L_3
.org 0x3112
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:245      LDXI16 RP0,[RP3+0]
.org 0x3115
    LDI16 RP1,0x006C ; ahn8_input2.c:246      LDI16 RP1,0x006C
.org 0x3119
    CMP16 RP0,RP1 ; ahn8_input2.c:247      CMP16 RP0,RP1
.org 0x311B
    BNE +7 ; ahn8_input2.c:248      BNE L_55
.org 0x311D
    LDI16 RP0,0x0105 ; ahn8_input2.c:250      LDI16 RP0,0x0105
.org 0x3121
    JMP 0x3C50 ; ahn8_input2.c:251      JMP L_3
.org 0x3124
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:253      LDXI16 RP0,[RP3+0]
.org 0x3127
    LDI16 RP1,0x0069 ; ahn8_input2.c:254      LDI16 RP1,0x0069
.org 0x312B
    CMP16 RP0,RP1 ; ahn8_input2.c:255      CMP16 RP0,RP1
.org 0x312D
    BNE +7 ; ahn8_input2.c:256      BNE L_57
.org 0x312F
    LDI16 RP0,0x0106 ; ahn8_input2.c:258      LDI16 RP0,0x0106
.org 0x3133
    JMP 0x3C50 ; ahn8_input2.c:259      JMP L_3
.org 0x3136
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:262      LDXI16 RP0,[RP3+0]
.org 0x3139
    LDI16 RP1,0x0070 ; ahn8_input2.c:263      LDI16 RP1,0x0070
.org 0x313D
    CMP16 RP0,RP1 ; ahn8_input2.c:264      CMP16 RP0,RP1
.org 0x313F
    BNE +7 ; ahn8_input2.c:265      BNE L_59
.org 0x3141
    LDI16 RP0,0x010B ; ahn8_input2.c:267      LDI16 RP0,0x010B
.org 0x3145
    JMP 0x3C50 ; ahn8_input2.c:268      JMP L_3
.org 0x3148
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:270      LDXI16 RP0,[RP3+0]
.org 0x314B
    LDI16 RP1,0x007D ; ahn8_input2.c:271      LDI16 RP1,0x007D
.org 0x314F
    CMP16 RP0,RP1 ; ahn8_input2.c:272      CMP16 RP0,RP1
.org 0x3151
    BNE +7 ; ahn8_input2.c:273      BNE L_61
.org 0x3153
    LDI16 RP0,0x010C ; ahn8_input2.c:275      LDI16 RP0,0x010C
.org 0x3157
    JMP 0x3C50 ; ahn8_input2.c:276      JMP L_3
.org 0x315A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:278      LDXI16 RP0,[RP3+0]
.org 0x315D
    LDI16 RP1,0x007A ; ahn8_input2.c:279      LDI16 RP1,0x007A
.org 0x3161
    CMP16 RP0,RP1 ; ahn8_input2.c:280      CMP16 RP0,RP1
.org 0x3163
    BNE +7 ; ahn8_input2.c:281      BNE L_63
.org 0x3165
    LDI16 RP0,0x010D ; ahn8_input2.c:283      LDI16 RP0,0x010D
.org 0x3169
    JMP 0x3C50 ; ahn8_input2.c:284      JMP L_3
.org 0x316C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:287      LDXI16 RP0,[RP3+0]
.org 0x316F
    LDI16 RP1,0x0071 ; ahn8_input2.c:288      LDI16 RP1,0x0071
.org 0x3173
    CMP16 RP0,RP1 ; ahn8_input2.c:289      CMP16 RP0,RP1
.org 0x3175
    BNE +7 ; ahn8_input2.c:290      BNE L_65
.org 0x3177
    LDI16 RP0,0x0107 ; ahn8_input2.c:292      LDI16 RP0,0x0107
.org 0x317B
    JMP 0x3C50 ; ahn8_input2.c:293      JMP L_3
.org 0x317E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:295      LDXI16 RP0,[RP3+0]
.org 0x3181
    LDI16 RP1,0x005A ; ahn8_input2.c:296      LDI16 RP1,0x005A
.org 0x3185
    CMP16 RP0,RP1 ; ahn8_input2.c:297      CMP16 RP0,RP1
.org 0x3187
    BNE +7 ; ahn8_input2.c:298      BNE L_67
.org 0x3189
    LDI16 RP0,0x000A ; ahn8_input2.c:300      LDI16 RP0,0x000A
.org 0x318D
    JMP 0x3C50 ; ahn8_input2.c:301      JMP L_3
.org 0x3190
    JMP 0x3C49 ; ahn8_input2.c:304      JMP L_14
.org 0x3193
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:308      LDXI16 RP0,[RP3+0]
.org 0x3196
    LDI16 RP1,0x0012 ; ahn8_input2.c:309      LDI16 RP1,0x0012
.org 0x319A
    CMP16 RP0,RP1 ; ahn8_input2.c:310      CMP16 RP0,RP1
.org 0x319C
    BEQ +31 ; ahn8_input2.c:311      BEQ L_71
.org 0x319E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:313      LDXI16 RP0,[RP3+0]
.org 0x31A1
    LDI16 RP1,0x0059 ; ahn8_input2.c:314      LDI16 RP1,0x0059
.org 0x31A5
    CMP16 RP0,RP1 ; ahn8_input2.c:315      CMP16 RP0,RP1
.org 0x31A7
    LDI16 RP0,0x0001 ; ahn8_input2.c:316      LDI16 RP0,1
.org 0x31AB
    BEQ +4 ; ahn8_input2.c:317      BEQ +4
.org 0x31AD
    LDI16 RP0,0x0000 ; ahn8_input2.c:318      LDI16 RP0,0
.org 0x31B1
    OR R0,R1 ; ahn8_input2.c:319      OR R0,R1
.org 0x31B3
    LDI16 RP0,0x0000 ; ahn8_input2.c:320      LDI16 RP0,0
.org 0x31B7
    BEQ +2 ; ahn8_input2.c:321      BEQ +2
.org 0x31B9
    INC16 RP0 ; ahn8_input2.c:322      INC16 RP0
.org 0x31BB
    JR +4 ; ahn8_input2.c:323      JR L_72
.org 0x31BD
    LDI16 RP0,0x0001 ; ahn8_input2.c:325      LDI16 RP0,1
.org 0x31C1
    OR R0,R1 ; ahn8_input2.c:327      OR R0,R1
.org 0x31C3
    BEQ +85 ; ahn8_input2.c:328      BEQ L_69
.org 0x31C5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:331      LDXI16 RP0,[RP3+0]
.org 0x31C8
    LDI16 RP1,0x0012 ; ahn8_input2.c:332      LDI16 RP1,0x0012
.org 0x31CC
    CMP16 RP0,RP1 ; ahn8_input2.c:333      CMP16 RP0,RP1
.org 0x31CE
    BNE +6 ; ahn8_input2.c:334      BNE L_74
.org 0x31D0
    LDI16 RP0,0x0001 ; ahn8_input2.c:336      LDI16 RP0,0x0001
.org 0x31D4
    JR +4 ; ahn8_input2.c:337      JR L_75
.org 0x31D6
    LDI16 RP0,0x0002 ; ahn8_input2.c:339      LDI16 RP0,0x0002
.org 0x31DA
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:341      STXI16 [RP3+2],RP0
.org 0x31DD
    LD16 RP0,[0x87CC] ; ahn8_input2.c:342      LD16 RP0,[g_release_2]
.org 0x31E1
    OR R0,R1 ; ahn8_input2.c:343      OR R0,R1
.org 0x31E3
    BEQ +27 ; ahn8_input2.c:344      BEQ L_76
.org 0x31E5
    LD16 RP0,[0x87CA] ; ahn8_input2.c:346      LD16 RP0,[g_shift_0]
.org 0x31E9
    PUSH16 RP0 ; ahn8_input2.c:347      PUSH16 RP0
.org 0x31EB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:348      LDXI16 RP0,[RP3+2]
.org 0x31EE
    NOT R0 ; ahn8_input2.c:349      NOT R0
.org 0x31F0
    NOT R1 ; ahn8_input2.c:350      NOT R1
.org 0x31F2
    MOV16 RP1,RP0 ; ahn8_input2.c:351      MOV16 RP1,RP0
.org 0x31F4
    POP16 RP0 ; ahn8_input2.c:352      POP16 RP0
.org 0x31F6
    AND R0,R2 ; ahn8_input2.c:353      AND R0,R2
.org 0x31F8
    AND R1,R3 ; ahn8_input2.c:354      AND R1,R3
.org 0x31FA
    ST16 [0x87CA],RP0 ; ahn8_input2.c:355      ST16 [g_shift_0+0],RP0
.org 0x31FE
    JR +15 ; ahn8_input2.c:356      JR L_77
.org 0x3200
    LD16 RP0,[0x87CA] ; ahn8_input2.c:358      LD16 RP0,[g_shift_0]
.org 0x3204
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:359      LDXI16 RP1,[RP3+2]
.org 0x3207
    OR R0,R2 ; ahn8_input2.c:360      OR R0,R2
.org 0x3209
    OR R1,R3 ; ahn8_input2.c:361      OR R1,R3
.org 0x320B
    ST16 [0x87CA],RP0 ; ahn8_input2.c:362      ST16 [g_shift_0+0],RP0
.org 0x320F
    LDI16 RP0,0x0000 ; ahn8_input2.c:365      LDI16 RP0,0x0000
.org 0x3213
    ST16 [0x87CC],RP0 ; ahn8_input2.c:366      ST16 [g_release_2+0],RP0
.org 0x3217
    JMP 0x3C49 ; ahn8_input2.c:367      JMP L_14
.org 0x321A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:371      LDXI16 RP0,[RP3+0]
.org 0x321D
    LDI16 RP1,0x0014 ; ahn8_input2.c:372      LDI16 RP1,0x0014
.org 0x3221
    CMP16 RP0,RP1 ; ahn8_input2.c:373      CMP16 RP0,RP1
.org 0x3223
    BEQ +31 ; ahn8_input2.c:374      BEQ L_80
.org 0x3225
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:376      LDXI16 RP0,[RP3+0]
.org 0x3228
    LDI16 RP1,0x0011 ; ahn8_input2.c:377      LDI16 RP1,0x0011
.org 0x322C
    CMP16 RP0,RP1 ; ahn8_input2.c:378      CMP16 RP0,RP1
.org 0x322E
    LDI16 RP0,0x0001 ; ahn8_input2.c:379      LDI16 RP0,1
.org 0x3232
    BEQ +4 ; ahn8_input2.c:380      BEQ +4
.org 0x3234
    LDI16 RP0,0x0000 ; ahn8_input2.c:381      LDI16 RP0,0
.org 0x3238
    OR R0,R1 ; ahn8_input2.c:382      OR R0,R1
.org 0x323A
    LDI16 RP0,0x0000 ; ahn8_input2.c:383      LDI16 RP0,0
.org 0x323E
    BEQ +2 ; ahn8_input2.c:384      BEQ +2
.org 0x3240
    INC16 RP0 ; ahn8_input2.c:385      INC16 RP0
.org 0x3242
    JR +4 ; ahn8_input2.c:386      JR L_81
.org 0x3244
    LDI16 RP0,0x0001 ; ahn8_input2.c:388      LDI16 RP0,1
.org 0x3248
    OR R0,R1 ; ahn8_input2.c:390      OR R0,R1
.org 0x324A
    BEQ +85 ; ahn8_input2.c:391      BEQ L_78
.org 0x324C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:393      LDXI16 RP0,[RP3+0]
.org 0x324F
    LDI16 RP1,0x0014 ; ahn8_input2.c:394      LDI16 RP1,0x0014
.org 0x3253
    CMP16 RP0,RP1 ; ahn8_input2.c:395      CMP16 RP0,RP1
.org 0x3255
    BNE +6 ; ahn8_input2.c:396      BNE L_83
.org 0x3257
    LDI16 RP0,0x0004 ; ahn8_input2.c:398      LDI16 RP0,0x0004
.org 0x325B
    JR +4 ; ahn8_input2.c:399      JR L_84
.org 0x325D
    LDI16 RP0,0x0008 ; ahn8_input2.c:401      LDI16 RP0,0x0008
.org 0x3261
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:403      STXI16 [RP3+2],RP0
.org 0x3264
    LD16 RP0,[0x87CC] ; ahn8_input2.c:404      LD16 RP0,[g_release_2]
.org 0x3268
    OR R0,R1 ; ahn8_input2.c:405      OR R0,R1
.org 0x326A
    BEQ +27 ; ahn8_input2.c:406      BEQ L_85
.org 0x326C
    LD16 RP0,[0x87D6] ; ahn8_input2.c:408      LD16 RP0,[g_mods_12]
.org 0x3270
    PUSH16 RP0 ; ahn8_input2.c:409      PUSH16 RP0
.org 0x3272
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:410      LDXI16 RP0,[RP3+2]
.org 0x3275
    NOT R0 ; ahn8_input2.c:411      NOT R0
.org 0x3277
    NOT R1 ; ahn8_input2.c:412      NOT R1
.org 0x3279
    MOV16 RP1,RP0 ; ahn8_input2.c:413      MOV16 RP1,RP0
.org 0x327B
    POP16 RP0 ; ahn8_input2.c:414      POP16 RP0
.org 0x327D
    AND R0,R2 ; ahn8_input2.c:415      AND R0,R2
.org 0x327F
    AND R1,R3 ; ahn8_input2.c:416      AND R1,R3
.org 0x3281
    ST16 [0x87D6],RP0 ; ahn8_input2.c:417      ST16 [g_mods_12+0],RP0
.org 0x3285
    JR +15 ; ahn8_input2.c:418      JR L_86
.org 0x3287
    LD16 RP0,[0x87D6] ; ahn8_input2.c:420      LD16 RP0,[g_mods_12]
.org 0x328B
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:421      LDXI16 RP1,[RP3+2]
.org 0x328E
    OR R0,R2 ; ahn8_input2.c:422      OR R0,R2
.org 0x3290
    OR R1,R3 ; ahn8_input2.c:423      OR R1,R3
.org 0x3292
    ST16 [0x87D6],RP0 ; ahn8_input2.c:424      ST16 [g_mods_12+0],RP0
.org 0x3296
    LDI16 RP0,0x0000 ; ahn8_input2.c:426      LDI16 RP0,0x0000
.org 0x329A
    ST16 [0x87CC],RP0 ; ahn8_input2.c:427      ST16 [g_release_2+0],RP0
.org 0x329E
    JMP 0x3C49 ; ahn8_input2.c:428      JMP L_14
.org 0x32A1
    LD16 RP0,[0x87CC] ; ahn8_input2.c:432      LD16 RP0,[g_release_2]
.org 0x32A5
    OR R0,R1 ; ahn8_input2.c:433      OR R0,R1
.org 0x32A7
    BEQ +11 ; ahn8_input2.c:434      BEQ L_87
.org 0x32A9
    LDI16 RP0,0x0000 ; ahn8_input2.c:436      LDI16 RP0,0x0000
.org 0x32AD
    ST16 [0x87CC],RP0 ; ahn8_input2.c:437      ST16 [g_release_2+0],RP0
.org 0x32B1
    JMP 0x3C49 ; ahn8_input2.c:438      JMP L_14
.org 0x32B4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:442      LDXI16 RP0,[RP3+0]
.org 0x32B7
    LDI16 RP1,0x0058 ; ahn8_input2.c:443      LDI16 RP1,0x0058
.org 0x32BB
    CMP16 RP0,RP1 ; ahn8_input2.c:444      CMP16 RP0,RP1
.org 0x32BD
    BNE +21 ; ahn8_input2.c:445      BNE L_90
.org 0x32BF
    LD16 RP0,[0x87D0] ; ahn8_input2.c:447      LD16 RP0,[g_caps_6]
.org 0x32C3
    OR R0,R1 ; ahn8_input2.c:448      OR R0,R1
.org 0x32C5
    LDI16 RP0,0x0000 ; ahn8_input2.c:449      LDI16 RP0,0
.org 0x32C9
    BNE +2 ; ahn8_input2.c:450      BNE +2
.org 0x32CB
    INC16 RP0 ; ahn8_input2.c:451      INC16 RP0
.org 0x32CD
    ST16 [0x87D0],RP0 ; ahn8_input2.c:452      ST16 [g_caps_6+0],RP0
.org 0x32D1
    JMP 0x3C49 ; ahn8_input2.c:453      JMP L_14
.org 0x32D4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:457      LDXI16 RP0,[RP3+0]
.org 0x32D7
    LDI16 RP1,0x0005 ; ahn8_input2.c:458      LDI16 RP1,0x0005
.org 0x32DB
    CMP16 RP0,RP1 ; ahn8_input2.c:459      CMP16 RP0,RP1
.org 0x32DD
    BNE +7 ; ahn8_input2.c:460      BNE L_93
.org 0x32DF
    LDI16 RP0,0x0109 ; ahn8_input2.c:462      LDI16 RP0,0x0109
.org 0x32E3
    JMP 0x3C50 ; ahn8_input2.c:463      JMP L_3
.org 0x32E6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:465      LDXI16 RP0,[RP3+0]
.org 0x32E9
    LDI16 RP1,0x0004 ; ahn8_input2.c:466      LDI16 RP1,0x0004
.org 0x32ED
    CMP16 RP0,RP1 ; ahn8_input2.c:467      CMP16 RP0,RP1
.org 0x32EF
    BNE +7 ; ahn8_input2.c:468      BNE L_95
.org 0x32F1
    LDI16 RP0,0x010A ; ahn8_input2.c:470      LDI16 RP0,0x010A
.org 0x32F5
    JMP 0x3C50 ; ahn8_input2.c:471      JMP L_3
.org 0x32F8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:474      LDXI16 RP0,[RP3+0]
.org 0x32FB
    LDI16 RP1,0x0006 ; ahn8_input2.c:475      LDI16 RP1,0x0006
.org 0x32FF
    CMP16 RP0,RP1 ; ahn8_input2.c:476      CMP16 RP0,RP1
.org 0x3301
    BNE +7 ; ahn8_input2.c:477      BNE L_97
.org 0x3303
    LDI16 RP0,0x0108 ; ahn8_input2.c:479      LDI16 RP0,0x0108
.org 0x3307
    JMP 0x3C50 ; ahn8_input2.c:480      JMP L_3
.org 0x330A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:483      LDXI16 RP0,[RP3+0]
.org 0x330D
    LDI16 RP1,0x000D ; ahn8_input2.c:484      LDI16 RP1,0x000D
.org 0x3311
    CMP16 RP0,RP1 ; ahn8_input2.c:485      CMP16 RP0,RP1
.org 0x3313
    BNE +7 ; ahn8_input2.c:486      BNE L_99
.org 0x3315
    LDI16 RP0,0x0009 ; ahn8_input2.c:488      LDI16 RP0,0x0009
.org 0x3319
    JMP 0x3C50 ; ahn8_input2.c:489      JMP L_3
.org 0x331C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:492      LDXI16 RP0,[RP3+0]
.org 0x331F
    LDI16 RP1,0x005A ; ahn8_input2.c:493      LDI16 RP1,0x005A
.org 0x3323
    CMP16 RP0,RP1 ; ahn8_input2.c:494      CMP16 RP0,RP1
.org 0x3325
    BNE +7 ; ahn8_input2.c:495      BNE L_101
.org 0x3327
    LDI16 RP0,0x000A ; ahn8_input2.c:497      LDI16 RP0,0x000A
.org 0x332B
    JMP 0x3C50 ; ahn8_input2.c:498      JMP L_3
.org 0x332E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:501      LDXI16 RP0,[RP3+0]
.org 0x3331
    LDI16 RP1,0x0066 ; ahn8_input2.c:502      LDI16 RP1,0x0066
.org 0x3335
    CMP16 RP0,RP1 ; ahn8_input2.c:503      CMP16 RP0,RP1
.org 0x3337
    BNE +7 ; ahn8_input2.c:504      BNE L_103
.org 0x3339
    LDI16 RP0,0x0008 ; ahn8_input2.c:506      LDI16 RP0,0x0008
.org 0x333D
    JMP 0x3C50 ; ahn8_input2.c:507      JMP L_3
.org 0x3340
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:510      LDXI16 RP0,[RP3+0]
.org 0x3343
    LDI16 RP1,0x0076 ; ahn8_input2.c:511      LDI16 RP1,0x0076
.org 0x3347
    CMP16 RP0,RP1 ; ahn8_input2.c:512      CMP16 RP0,RP1
.org 0x3349
    BNE +7 ; ahn8_input2.c:513      BNE L_105
.org 0x334B
    LDI16 RP0,0x001B ; ahn8_input2.c:515      LDI16 RP0,0x001B
.org 0x334F
    JMP 0x3C50 ; ahn8_input2.c:516      JMP L_3
.org 0x3352
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:519      LDXI16 RP0,[RP3+0]
.org 0x3355
    LDI16 RP1,0x0080 ; ahn8_input2.c:520      LDI16 RP1,0x0080
.org 0x3359
    CMP16 RP0,RP1 ; ahn8_input2.c:521      CMP16 RP0,RP1
.org 0x335B
    BLO +3 ; ahn8_input2.c:522      BLO L_107
.org 0x335D
    JMP 0x3C49 ; ahn8_input2.c:524      JMP L_14
.org 0x3360
    LDI16 RP0,0x87DC ; ahn8_input2.c:527      LDI16 RP0,g_normal_18
.org 0x3364
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:528      LDXI16 RP1,[RP3+0]
.org 0x3367
    ADD16 RP0,RP1 ; ahn8_input2.c:529      ADD16 RP0,RP1
.org 0x3369
    LDX R0,[RP0] ; ahn8_input2.c:530      LDX R0,[RP0]
.org 0x336B
    LDI R1,0x00 ; ahn8_input2.c:531      LDI R1,0
.org 0x336E
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:532      STXI16 [RP3+2],RP0
.org 0x3371
    LD16 RP0,[0x87D4] ; ahn8_input2.c:534      LD16 RP0,[g_layout_10]
.org 0x3375
    LDI16 RP1,0x0002 ; ahn8_input2.c:535      LDI16 RP1,0x0002
.org 0x3379
    CMP16 RP0,RP1 ; ahn8_input2.c:536      CMP16 RP0,RP1
.org 0x337B
    BNE +58 ; ahn8_input2.c:537      BNE L_111
.org 0x337D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:539      LDXI16 RP0,[RP3+0]
.org 0x3380
    LDI16 RP1,0x001A ; ahn8_input2.c:540      LDI16 RP1,0x001A
.org 0x3384
    CMP16 RP0,RP1 ; ahn8_input2.c:541      CMP16 RP0,RP1
.org 0x3386
    BEQ +31 ; ahn8_input2.c:542      BEQ L_113
.org 0x3388
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:544      LDXI16 RP0,[RP3+0]
.org 0x338B
    LDI16 RP1,0x0035 ; ahn8_input2.c:545      LDI16 RP1,0x0035
.org 0x338F
    CMP16 RP0,RP1 ; ahn8_input2.c:546      CMP16 RP0,RP1
.org 0x3391
    LDI16 RP0,0x0001 ; ahn8_input2.c:547      LDI16 RP0,1
.org 0x3395
    BEQ +4 ; ahn8_input2.c:548      BEQ +4
.org 0x3397
    LDI16 RP0,0x0000 ; ahn8_input2.c:549      LDI16 RP0,0
.org 0x339B
    OR R0,R1 ; ahn8_input2.c:550      OR R0,R1
.org 0x339D
    LDI16 RP0,0x0000 ; ahn8_input2.c:551      LDI16 RP0,0
.org 0x33A1
    BEQ +2 ; ahn8_input2.c:552      BEQ +2
.org 0x33A3
    INC16 RP0 ; ahn8_input2.c:553      INC16 RP0
.org 0x33A5
    JR +4 ; ahn8_input2.c:554      JR L_114
.org 0x33A7
    LDI16 RP0,0x0001 ; ahn8_input2.c:556      LDI16 RP0,1
.org 0x33AB
    OR R0,R1 ; ahn8_input2.c:558      OR R0,R1
.org 0x33AD
    LDI16 RP0,0x0000 ; ahn8_input2.c:559      LDI16 RP0,0
.org 0x33B1
    BEQ +2 ; ahn8_input2.c:560      BEQ +2
.org 0x33B3
    INC16 RP0 ; ahn8_input2.c:561      INC16 RP0
.org 0x33B5
    JR +4 ; ahn8_input2.c:562      JR L_112
.org 0x33B7
    LDI16 RP0,0x0000 ; ahn8_input2.c:564      LDI16 RP0,0
.org 0x33BB
    OR R0,R1 ; ahn8_input2.c:566      OR R0,R1
.org 0x33BD
    BEQ +24 ; ahn8_input2.c:567      BEQ L_109
.org 0x33BF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:569      LDXI16 RP0,[RP3+0]
.org 0x33C2
    LDI16 RP1,0x001A ; ahn8_input2.c:570      LDI16 RP1,0x001A
.org 0x33C6
    CMP16 RP0,RP1 ; ahn8_input2.c:571      CMP16 RP0,RP1
.org 0x33C8
    BNE +6 ; ahn8_input2.c:572      BNE L_115
.org 0x33CA
    LDI16 RP0,0x0079 ; ahn8_input2.c:574      LDI16 RP0,0x0079
.org 0x33CE
    JR +4 ; ahn8_input2.c:575      JR L_116
.org 0x33D0
    LDI16 RP0,0x007A ; ahn8_input2.c:577      LDI16 RP0,0x007A
.org 0x33D4
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:579      STXI16 [RP3+2],RP0
.org 0x33D7
    LD16 RP0,[0x87D4] ; ahn8_input2.c:582      LD16 RP0,[g_layout_10]
.org 0x33DB
    LDI16 RP1,0x0001 ; ahn8_input2.c:583      LDI16 RP1,0x0001
.org 0x33DF
    CMP16 RP0,RP1 ; ahn8_input2.c:584      CMP16 RP0,RP1
.org 0x33E1
    BEQ +3 ; ahn8_input2.c:585      BEQ +3
.org 0x33E3
    JMP 0x36C0 ; ahn8_input2.c:586      JMP L_117
.org 0x33E6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:588      LDXI16 RP0,[RP3+0]
.org 0x33E9
    LDI16 RP1,0x004C ; ahn8_input2.c:589      LDI16 RP1,0x004C
.org 0x33ED
    CMP16 RP0,RP1 ; ahn8_input2.c:590      CMP16 RP0,RP1
.org 0x33EF
    BNE +41 ; ahn8_input2.c:591      BNE L_120
.org 0x33F1
    LD16 RP0,[0x87CA] ; ahn8_input2.c:593      LD16 RP0,[g_shift_0]
.org 0x33F5
    LDI16 RP1,0x0000 ; ahn8_input2.c:594      LDI16 RP1,0x0000
.org 0x33F9
    CMP16 RP0,RP1 ; ahn8_input2.c:595      CMP16 RP0,RP1
.org 0x33FB
    LDI16 RP0,0x0001 ; ahn8_input2.c:596      LDI16 RP0,1
.org 0x33FF
    BNE +4 ; ahn8_input2.c:597      BNE +4
.org 0x3401
    LDI16 RP0,0x0000 ; ahn8_input2.c:598      LDI16 RP0,0
.org 0x3405
    LD16 RP1,[0x87D0] ; ahn8_input2.c:599      LD16 RP1,[g_caps_6]
.org 0x3409
    CMP16 RP0,RP1 ; ahn8_input2.c:600      CMP16 RP0,RP1
.org 0x340B
    BEQ +6 ; ahn8_input2.c:601      BEQ L_122
.org 0x340D
    LDI16 RP0,0x00D1 ; ahn8_input2.c:603      LDI16 RP0,0x00D1
.org 0x3411
    JR +4 ; ahn8_input2.c:604      JR L_123
.org 0x3413
    LDI16 RP0,0x00F1 ; ahn8_input2.c:606      LDI16 RP0,0x00F1
.org 0x3417
    JMP 0x3C50 ; ahn8_input2.c:608      JMP L_3
.org 0x341A
    LD16 RP0,[0x87D6] ; ahn8_input2.c:611      LD16 RP0,[g_mods_12]
.org 0x341E
    ANDI R0,0x10 ; ahn8_input2.c:612      ANDI R0,16
.org 0x3421
    LDI R1,0x00 ; ahn8_input2.c:613      LDI R1,0
.org 0x3424
    OR R0,R1 ; ahn8_input2.c:614      OR R0,R1
.org 0x3426
    BNE +3 ; ahn8_input2.c:615      BNE +3
.org 0x3428
    JMP 0x34BB ; ahn8_input2.c:616      JMP L_124
.org 0x342B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:618      LDXI16 RP0,[RP3+0]
.org 0x342E
    LDI16 RP1,0x001E ; ahn8_input2.c:619      LDI16 RP1,0x001E
.org 0x3432
    CMP16 RP0,RP1 ; ahn8_input2.c:620      CMP16 RP0,RP1
.org 0x3434
    BNE +7 ; ahn8_input2.c:621      BNE L_127
.org 0x3436
    LDI16 RP0,0x0040 ; ahn8_input2.c:623      LDI16 RP0,0x0040
.org 0x343A
    JMP 0x3C50 ; ahn8_input2.c:624      JMP L_3
.org 0x343D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:626      LDXI16 RP0,[RP3+0]
.org 0x3440
    LDI16 RP1,0x0026 ; ahn8_input2.c:627      LDI16 RP1,0x0026
.org 0x3444
    CMP16 RP0,RP1 ; ahn8_input2.c:628      CMP16 RP0,RP1
.org 0x3446
    BNE +7 ; ahn8_input2.c:629      BNE L_129
.org 0x3448
    LDI16 RP0,0x0023 ; ahn8_input2.c:631      LDI16 RP0,0x0023
.org 0x344C
    JMP 0x3C50 ; ahn8_input2.c:632      JMP L_3
.org 0x344F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:634      LDXI16 RP0,[RP3+0]
.org 0x3452
    LDI16 RP1,0x0025 ; ahn8_input2.c:635      LDI16 RP1,0x0025
.org 0x3456
    CMP16 RP0,RP1 ; ahn8_input2.c:636      CMP16 RP0,RP1
.org 0x3458
    BNE +7 ; ahn8_input2.c:637      BNE L_131
.org 0x345A
    LDI16 RP0,0x007E ; ahn8_input2.c:639      LDI16 RP0,0x007E
.org 0x345E
    JMP 0x3C50 ; ahn8_input2.c:640      JMP L_3
.org 0x3461
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:643      LDXI16 RP0,[RP3+0]
.org 0x3464
    LDI16 RP1,0x000E ; ahn8_input2.c:644      LDI16 RP1,0x000E
.org 0x3468
    CMP16 RP0,RP1 ; ahn8_input2.c:645      CMP16 RP0,RP1
.org 0x346A
    BNE +7 ; ahn8_input2.c:646      BNE L_133
.org 0x346C
    LDI16 RP0,0x005C ; ahn8_input2.c:648      LDI16 RP0,0x005C
.org 0x3470
    JMP 0x3C50 ; ahn8_input2.c:649      JMP L_3
.org 0x3473
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:651      LDXI16 RP0,[RP3+0]
.org 0x3476
    LDI16 RP1,0x0054 ; ahn8_input2.c:652      LDI16 RP1,0x0054
.org 0x347A
    CMP16 RP0,RP1 ; ahn8_input2.c:653      CMP16 RP0,RP1
.org 0x347C
    BNE +7 ; ahn8_input2.c:654      BNE L_135
.org 0x347E
    LDI16 RP0,0x005B ; ahn8_input2.c:656      LDI16 RP0,0x005B
.org 0x3482
    JMP 0x3C50 ; ahn8_input2.c:657      JMP L_3
.org 0x3485
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:659      LDXI16 RP0,[RP3+0]
.org 0x3488
    LDI16 RP1,0x005B ; ahn8_input2.c:660      LDI16 RP1,0x005B
.org 0x348C
    CMP16 RP0,RP1 ; ahn8_input2.c:661      CMP16 RP0,RP1
.org 0x348E
    BNE +7 ; ahn8_input2.c:662      BNE L_137
.org 0x3490
    LDI16 RP0,0x005D ; ahn8_input2.c:664      LDI16 RP0,0x005D
.org 0x3494
    JMP 0x3C50 ; ahn8_input2.c:665      JMP L_3
.org 0x3497
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:667      LDXI16 RP0,[RP3+0]
.org 0x349A
    LDI16 RP1,0x0052 ; ahn8_input2.c:668      LDI16 RP1,0x0052
.org 0x349E
    CMP16 RP0,RP1 ; ahn8_input2.c:669      CMP16 RP0,RP1
.org 0x34A0
    BNE +7 ; ahn8_input2.c:670      BNE L_139
.org 0x34A2
    LDI16 RP0,0x007B ; ahn8_input2.c:672      LDI16 RP0,0x007B
.org 0x34A6
    JMP 0x3C50 ; ahn8_input2.c:673      JMP L_3
.org 0x34A9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:675      LDXI16 RP0,[RP3+0]
.org 0x34AC
    LDI16 RP1,0x005D ; ahn8_input2.c:676      LDI16 RP1,0x005D
.org 0x34B0
    CMP16 RP0,RP1 ; ahn8_input2.c:677      CMP16 RP0,RP1
.org 0x34B2
    BNE +7 ; ahn8_input2.c:678      BNE L_141
.org 0x34B4
    LDI16 RP0,0x007D ; ahn8_input2.c:680      LDI16 RP0,0x007D
.org 0x34B8
    JMP 0x3C50 ; ahn8_input2.c:681      JMP L_3
.org 0x34BB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:686      LDXI16 RP0,[RP3+0]
.org 0x34BE
    LDI16 RP1,0x0052 ; ahn8_input2.c:687      LDI16 RP1,0x0052
.org 0x34C2
    CMP16 RP0,RP1 ; ahn8_input2.c:688      CMP16 RP0,RP1
.org 0x34C4
    BNE +25 ; ahn8_input2.c:689      BNE L_143
.org 0x34C6
    LD16 RP0,[0x87CA] ; ahn8_input2.c:691      LD16 RP0,[g_shift_0]
.org 0x34CA
    OR R0,R1 ; ahn8_input2.c:692      OR R0,R1
.org 0x34CC
    BEQ +6 ; ahn8_input2.c:693      BEQ L_146
.org 0x34CE
    LDI16 RP0,0x0002 ; ahn8_input2.c:695      LDI16 RP0,0x0002
.org 0x34D2
    JR +4 ; ahn8_input2.c:696      JR L_147
.org 0x34D4
    LDI16 RP0,0x0001 ; ahn8_input2.c:698      LDI16 RP0,0x0001
.org 0x34D8
    ST16 [0x87D8],RP0 ; ahn8_input2.c:700      ST16 [g_dead_14+0],RP0
.org 0x34DC
    JMP 0x3C49 ; ahn8_input2.c:701      JMP L_14
.org 0x34DF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:705      LDXI16 RP0,[RP3+0]
.org 0x34E2
    LDI16 RP1,0x0054 ; ahn8_input2.c:706      LDI16 RP1,0x0054
.org 0x34E6
    CMP16 RP0,RP1 ; ahn8_input2.c:707      CMP16 RP0,RP1
.org 0x34E8
    BNE +25 ; ahn8_input2.c:708      BNE L_148
.org 0x34EA
    LD16 RP0,[0x87CA] ; ahn8_input2.c:710      LD16 RP0,[g_shift_0]
.org 0x34EE
    OR R0,R1 ; ahn8_input2.c:711      OR R0,R1
.org 0x34F0
    BEQ +6 ; ahn8_input2.c:712      BEQ L_151
.org 0x34F2
    LDI16 RP0,0x0003 ; ahn8_input2.c:714      LDI16 RP0,0x0003
.org 0x34F6
    JR +4 ; ahn8_input2.c:715      JR L_152
.org 0x34F8
    LDI16 RP0,0x0004 ; ahn8_input2.c:717      LDI16 RP0,0x0004
.org 0x34FC
    ST16 [0x87D8],RP0 ; ahn8_input2.c:719      ST16 [g_dead_14+0],RP0
.org 0x3500
    JMP 0x3C49 ; ahn8_input2.c:720      JMP L_14
.org 0x3503
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:724      LDXI16 RP0,[RP3+0]
.org 0x3506
    LDI16 RP1,0x005D ; ahn8_input2.c:725      LDI16 RP1,0x005D
.org 0x350A
    CMP16 RP0,RP1 ; ahn8_input2.c:726      CMP16 RP0,RP1
.org 0x350C
    BNE +41 ; ahn8_input2.c:727      BNE L_153
.org 0x350E
    LD16 RP0,[0x87CA] ; ahn8_input2.c:729      LD16 RP0,[g_shift_0]
.org 0x3512
    LDI16 RP1,0x0000 ; ahn8_input2.c:730      LDI16 RP1,0x0000
.org 0x3516
    CMP16 RP0,RP1 ; ahn8_input2.c:731      CMP16 RP0,RP1
.org 0x3518
    LDI16 RP0,0x0001 ; ahn8_input2.c:732      LDI16 RP0,1
.org 0x351C
    BNE +4 ; ahn8_input2.c:733      BNE +4
.org 0x351E
    LDI16 RP0,0x0000 ; ahn8_input2.c:734      LDI16 RP0,0
.org 0x3522
    LD16 RP1,[0x87D0] ; ahn8_input2.c:735      LD16 RP1,[g_caps_6]
.org 0x3526
    CMP16 RP0,RP1 ; ahn8_input2.c:736      CMP16 RP0,RP1
.org 0x3528
    BEQ +6 ; ahn8_input2.c:737      BEQ L_155
.org 0x352A
    LDI16 RP0,0x00C7 ; ahn8_input2.c:739      LDI16 RP0,0x00C7
.org 0x352E
    JR +4 ; ahn8_input2.c:740      JR L_156
.org 0x3530
    LDI16 RP0,0x00E7 ; ahn8_input2.c:742      LDI16 RP0,0x00E7
.org 0x3534
    JMP 0x3C50 ; ahn8_input2.c:744      JMP L_3
.org 0x3537
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:747      LDXI16 RP0,[RP3+0]
.org 0x353A
    LDI16 RP1,0x000E ; ahn8_input2.c:748      LDI16 RP1,0x000E
.org 0x353E
    CMP16 RP0,RP1 ; ahn8_input2.c:749      CMP16 RP0,RP1
.org 0x3540
    BNE +21 ; ahn8_input2.c:750      BNE L_157
.org 0x3542
    LD16 RP0,[0x87CA] ; ahn8_input2.c:752      LD16 RP0,[g_shift_0]
.org 0x3546
    OR R0,R1 ; ahn8_input2.c:753      OR R0,R1
.org 0x3548
    BEQ +6 ; ahn8_input2.c:754      BEQ L_159
.org 0x354A
    LDI16 RP0,0x00AA ; ahn8_input2.c:756      LDI16 RP0,0x00AA
.org 0x354E
    JR +4 ; ahn8_input2.c:757      JR L_160
.org 0x3550
    LDI16 RP0,0x00BA ; ahn8_input2.c:759      LDI16 RP0,0x00BA
.org 0x3554
    JMP 0x3C50 ; ahn8_input2.c:761      JMP L_3
.org 0x3557
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:764      LDXI16 RP0,[RP3+0]
.org 0x355A
    LDI16 RP1,0x004E ; ahn8_input2.c:765      LDI16 RP1,0x004E
.org 0x355E
    CMP16 RP0,RP1 ; ahn8_input2.c:766      CMP16 RP0,RP1
.org 0x3560
    BNE +21 ; ahn8_input2.c:767      BNE L_161
.org 0x3562
    LD16 RP0,[0x87CA] ; ahn8_input2.c:769      LD16 RP0,[g_shift_0]
.org 0x3566
    OR R0,R1 ; ahn8_input2.c:770      OR R0,R1
.org 0x3568
    BEQ +6 ; ahn8_input2.c:771      BEQ L_163
.org 0x356A
    LDI16 RP0,0x003F ; ahn8_input2.c:773      LDI16 RP0,0x003F
.org 0x356E
    JR +4 ; ahn8_input2.c:774      JR L_164
.org 0x3570
    LDI16 RP0,0x0027 ; ahn8_input2.c:776      LDI16 RP0,0x0027
.org 0x3574
    JMP 0x3C50 ; ahn8_input2.c:778      JMP L_3
.org 0x3577
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:781      LDXI16 RP0,[RP3+0]
.org 0x357A
    LDI16 RP1,0x0055 ; ahn8_input2.c:782      LDI16 RP1,0x0055
.org 0x357E
    CMP16 RP0,RP1 ; ahn8_input2.c:783      CMP16 RP0,RP1
.org 0x3580
    BNE +21 ; ahn8_input2.c:784      BNE L_165
.org 0x3582
    LD16 RP0,[0x87CA] ; ahn8_input2.c:786      LD16 RP0,[g_shift_0]
.org 0x3586
    OR R0,R1 ; ahn8_input2.c:787      OR R0,R1
.org 0x3588
    BEQ +6 ; ahn8_input2.c:788      BEQ L_167
.org 0x358A
    LDI16 RP0,0x00BF ; ahn8_input2.c:790      LDI16 RP0,0x00BF
.org 0x358E
    JR +4 ; ahn8_input2.c:791      JR L_168
.org 0x3590
    LDI16 RP0,0x00A1 ; ahn8_input2.c:793      LDI16 RP0,0x00A1
.org 0x3594
    JMP 0x3C50 ; ahn8_input2.c:795      JMP L_3
.org 0x3597
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:798      LDXI16 RP0,[RP3+0]
.org 0x359A
    LDI16 RP1,0x005B ; ahn8_input2.c:799      LDI16 RP1,0x005B
.org 0x359E
    CMP16 RP0,RP1 ; ahn8_input2.c:800      CMP16 RP0,RP1
.org 0x35A0
    BNE +21 ; ahn8_input2.c:801      BNE L_169
.org 0x35A2
    LD16 RP0,[0x87CA] ; ahn8_input2.c:803      LD16 RP0,[g_shift_0]
.org 0x35A6
    OR R0,R1 ; ahn8_input2.c:804      OR R0,R1
.org 0x35A8
    BEQ +6 ; ahn8_input2.c:805      BEQ L_171
.org 0x35AA
    LDI16 RP0,0x002A ; ahn8_input2.c:807      LDI16 RP0,0x002A
.org 0x35AE
    JR +4 ; ahn8_input2.c:808      JR L_172
.org 0x35B0
    LDI16 RP0,0x002B ; ahn8_input2.c:810      LDI16 RP0,0x002B
.org 0x35B4
    JMP 0x3C50 ; ahn8_input2.c:812      JMP L_3
.org 0x35B7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:815      LDXI16 RP0,[RP3+0]
.org 0x35BA
    LDI16 RP1,0x0041 ; ahn8_input2.c:816      LDI16 RP1,0x0041
.org 0x35BE
    CMP16 RP0,RP1 ; ahn8_input2.c:817      CMP16 RP0,RP1
.org 0x35C0
    BNE +21 ; ahn8_input2.c:818      BNE L_173
.org 0x35C2
    LD16 RP0,[0x87CA] ; ahn8_input2.c:820      LD16 RP0,[g_shift_0]
.org 0x35C6
    OR R0,R1 ; ahn8_input2.c:821      OR R0,R1
.org 0x35C8
    BEQ +6 ; ahn8_input2.c:822      BEQ L_175
.org 0x35CA
    LDI16 RP0,0x003B ; ahn8_input2.c:824      LDI16 RP0,0x003B
.org 0x35CE
    JR +4 ; ahn8_input2.c:825      JR L_176
.org 0x35D0
    LDI16 RP0,0x002C ; ahn8_input2.c:827      LDI16 RP0,0x002C
.org 0x35D4
    JMP 0x3C50 ; ahn8_input2.c:829      JMP L_3
.org 0x35D7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:832      LDXI16 RP0,[RP3+0]
.org 0x35DA
    LDI16 RP1,0x0049 ; ahn8_input2.c:833      LDI16 RP1,0x0049
.org 0x35DE
    CMP16 RP0,RP1 ; ahn8_input2.c:834      CMP16 RP0,RP1
.org 0x35E0
    BNE +21 ; ahn8_input2.c:835      BNE L_177
.org 0x35E2
    LD16 RP0,[0x87CA] ; ahn8_input2.c:837      LD16 RP0,[g_shift_0]
.org 0x35E6
    OR R0,R1 ; ahn8_input2.c:838      OR R0,R1
.org 0x35E8
    BEQ +6 ; ahn8_input2.c:839      BEQ L_179
.org 0x35EA
    LDI16 RP0,0x003A ; ahn8_input2.c:841      LDI16 RP0,0x003A
.org 0x35EE
    JR +4 ; ahn8_input2.c:842      JR L_180
.org 0x35F0
    LDI16 RP0,0x002E ; ahn8_input2.c:844      LDI16 RP0,0x002E
.org 0x35F4
    JMP 0x3C50 ; ahn8_input2.c:846      JMP L_3
.org 0x35F7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:849      LDXI16 RP0,[RP3+0]
.org 0x35FA
    LDI16 RP1,0x004A ; ahn8_input2.c:850      LDI16 RP1,0x004A
.org 0x35FE
    CMP16 RP0,RP1 ; ahn8_input2.c:851      CMP16 RP0,RP1
.org 0x3600
    BNE +21 ; ahn8_input2.c:852      BNE L_181
.org 0x3602
    LD16 RP0,[0x87CA] ; ahn8_input2.c:854      LD16 RP0,[g_shift_0]
.org 0x3606
    OR R0,R1 ; ahn8_input2.c:855      OR R0,R1
.org 0x3608
    BEQ +6 ; ahn8_input2.c:856      BEQ L_183
.org 0x360A
    LDI16 RP0,0x005F ; ahn8_input2.c:858      LDI16 RP0,0x005F
.org 0x360E
    JR +4 ; ahn8_input2.c:859      JR L_184
.org 0x3610
    LDI16 RP0,0x002D ; ahn8_input2.c:861      LDI16 RP0,0x002D
.org 0x3614
    JMP 0x3C50 ; ahn8_input2.c:863      JMP L_3
.org 0x3617
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:866      LDXI16 RP0,[RP3+0]
.org 0x361A
    LDI16 RP1,0x0061 ; ahn8_input2.c:867      LDI16 RP1,0x0061
.org 0x361E
    CMP16 RP0,RP1 ; ahn8_input2.c:868      CMP16 RP0,RP1
.org 0x3620
    BNE +21 ; ahn8_input2.c:869      BNE L_185
.org 0x3622
    LD16 RP0,[0x87CA] ; ahn8_input2.c:871      LD16 RP0,[g_shift_0]
.org 0x3626
    OR R0,R1 ; ahn8_input2.c:872      OR R0,R1
.org 0x3628
    BEQ +6 ; ahn8_input2.c:873      BEQ L_187
.org 0x362A
    LDI16 RP0,0x003E ; ahn8_input2.c:875      LDI16 RP0,0x003E
.org 0x362E
    JR +4 ; ahn8_input2.c:876      JR L_188
.org 0x3630
    LDI16 RP0,0x003C ; ahn8_input2.c:878      LDI16 RP0,0x003C
.org 0x3634
    JMP 0x3C50 ; ahn8_input2.c:880      JMP L_3
.org 0x3637
    LD16 RP0,[0x87CA] ; ahn8_input2.c:883      LD16 RP0,[g_shift_0]
.org 0x363B
    OR R0,R1 ; ahn8_input2.c:884      OR R0,R1
.org 0x363D
    BNE +3 ; ahn8_input2.c:885      BNE +3
.org 0x363F
    JMP 0x36C0 ; ahn8_input2.c:886      JMP L_189
.org 0x3642
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:888      LDXI16 RP0,[RP3+0]
.org 0x3645
    LDI16 RP1,0x001E ; ahn8_input2.c:889      LDI16 RP1,0x001E
.org 0x3649
    CMP16 RP0,RP1 ; ahn8_input2.c:890      CMP16 RP0,RP1
.org 0x364B
    BNE +7 ; ahn8_input2.c:891      BNE L_192
.org 0x364D
    LDI16 RP0,0x0022 ; ahn8_input2.c:893      LDI16 RP0,0x0022
.org 0x3651
    JMP 0x3C50 ; ahn8_input2.c:894      JMP L_3
.org 0x3654
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:896      LDXI16 RP0,[RP3+0]
.org 0x3657
    LDI16 RP1,0x0026 ; ahn8_input2.c:897      LDI16 RP1,0x0026
.org 0x365B
    CMP16 RP0,RP1 ; ahn8_input2.c:898      CMP16 RP0,RP1
.org 0x365D
    BNE +7 ; ahn8_input2.c:899      BNE L_194
.org 0x365F
    LDI16 RP0,0x00B7 ; ahn8_input2.c:901      LDI16 RP0,0x00B7
.org 0x3663
    JMP 0x3C50 ; ahn8_input2.c:902      JMP L_3
.org 0x3666
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:905      LDXI16 RP0,[RP3+0]
.org 0x3669
    LDI16 RP1,0x0036 ; ahn8_input2.c:906      LDI16 RP1,0x0036
.org 0x366D
    CMP16 RP0,RP1 ; ahn8_input2.c:907      CMP16 RP0,RP1
.org 0x366F
    BNE +7 ; ahn8_input2.c:908      BNE L_196
.org 0x3671
    LDI16 RP0,0x0026 ; ahn8_input2.c:910      LDI16 RP0,0x0026
.org 0x3675
    JMP 0x3C50 ; ahn8_input2.c:911      JMP L_3
.org 0x3678
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:913      LDXI16 RP0,[RP3+0]
.org 0x367B
    LDI16 RP1,0x003D ; ahn8_input2.c:914      LDI16 RP1,0x003D
.org 0x367F
    CMP16 RP0,RP1 ; ahn8_input2.c:915      CMP16 RP0,RP1
.org 0x3681
    BNE +7 ; ahn8_input2.c:916      BNE L_198
.org 0x3683
    LDI16 RP0,0x002F ; ahn8_input2.c:918      LDI16 RP0,0x002F
.org 0x3687
    JMP 0x3C50 ; ahn8_input2.c:919      JMP L_3
.org 0x368A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:921      LDXI16 RP0,[RP3+0]
.org 0x368D
    LDI16 RP1,0x003E ; ahn8_input2.c:922      LDI16 RP1,0x003E
.org 0x3691
    CMP16 RP0,RP1 ; ahn8_input2.c:923      CMP16 RP0,RP1
.org 0x3693
    BNE +7 ; ahn8_input2.c:924      BNE L_200
.org 0x3695
    LDI16 RP0,0x0028 ; ahn8_input2.c:926      LDI16 RP0,0x0028
.org 0x3699
    JMP 0x3C50 ; ahn8_input2.c:927      JMP L_3
.org 0x369C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:930      LDXI16 RP0,[RP3+0]
.org 0x369F
    LDI16 RP1,0x0046 ; ahn8_input2.c:931      LDI16 RP1,0x0046
.org 0x36A3
    CMP16 RP0,RP1 ; ahn8_input2.c:932      CMP16 RP0,RP1
.org 0x36A5
    BNE +7 ; ahn8_input2.c:933      BNE L_202
.org 0x36A7
    LDI16 RP0,0x0029 ; ahn8_input2.c:935      LDI16 RP0,0x0029
.org 0x36AB
    JMP 0x3C50 ; ahn8_input2.c:936      JMP L_3
.org 0x36AE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:938      LDXI16 RP0,[RP3+0]
.org 0x36B1
    LDI16 RP1,0x0045 ; ahn8_input2.c:939      LDI16 RP1,0x0045
.org 0x36B5
    CMP16 RP0,RP1 ; ahn8_input2.c:940      CMP16 RP0,RP1
.org 0x36B7
    BNE +7 ; ahn8_input2.c:941      BNE L_204
.org 0x36B9
    LDI16 RP0,0x003D ; ahn8_input2.c:943      LDI16 RP0,0x003D
.org 0x36BD
    JMP 0x3C50 ; ahn8_input2.c:944      JMP L_3
.org 0x36C0
    LD16 RP0,[0x87D4] ; ahn8_input2.c:951      LD16 RP0,[g_layout_10]
.org 0x36C4
    LDI16 RP1,0x0002 ; ahn8_input2.c:952      LDI16 RP1,0x0002
.org 0x36C8
    CMP16 RP0,RP1 ; ahn8_input2.c:953      CMP16 RP0,RP1
.org 0x36CA
    BEQ +3 ; ahn8_input2.c:954      BEQ +3
.org 0x36CC
    JMP 0x380C ; ahn8_input2.c:955      JMP L_206
.org 0x36CF
    LDI16 RP0,0x0000 ; ahn8_input2.c:957      LDI16 RP0,0x0000
.org 0x36D3
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:958      STXI16 [RP3+6],RP0
.org 0x36D6
    LDI16 RP0,0x0000 ; ahn8_input2.c:960      LDI16 RP0,0x0000
.org 0x36DA
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:961      STXI16 [RP3+8],RP0
.org 0x36DD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:964      LDXI16 RP0,[RP3+0]
.org 0x36E0
    LDI16 RP1,0x0061 ; ahn8_input2.c:965      LDI16 RP1,0x0061
.org 0x36E4
    CMP16 RP0,RP1 ; ahn8_input2.c:966      CMP16 RP0,RP1
.org 0x36E6
    BNE +14 ; ahn8_input2.c:967      BNE L_211
.org 0x36E8
    LDI16 RP0,0x00ED ; ahn8_input2.c:969      LDI16 RP0,0x00ED
.org 0x36EC
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:970      STXI16 [RP3+6],RP0
.org 0x36EF
    LDI16 RP0,0x00CD ; ahn8_input2.c:971      LDI16 RP0,0x00CD
.org 0x36F3
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:972      STXI16 [RP3+8],RP0
.org 0x36F6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:976      LDXI16 RP0,[RP3+0]
.org 0x36F9
    LDI16 RP1,0x000E ; ahn8_input2.c:977      LDI16 RP1,0x000E
.org 0x36FD
    CMP16 RP0,RP1 ; ahn8_input2.c:978      CMP16 RP0,RP1
.org 0x36FF
    BNE +21 ; ahn8_input2.c:979      BNE L_214
.org 0x3701
    LD16 RP0,[0x87CA] ; ahn8_input2.c:981      LD16 RP0,[g_shift_0]
.org 0x3705
    OR R0,R1 ; ahn8_input2.c:982      OR R0,R1
.org 0x3707
    BEQ +6 ; ahn8_input2.c:983      BEQ L_216
.org 0x3709
    LDI16 RP0,0x00A7 ; ahn8_input2.c:985      LDI16 RP0,0x00A7
.org 0x370D
    JR +4 ; ahn8_input2.c:986      JR L_217
.org 0x370F
    LDI16 RP0,0x0030 ; ahn8_input2.c:988      LDI16 RP0,0x0030
.org 0x3713
    JMP 0x3C50 ; ahn8_input2.c:990      JMP L_3
.org 0x3716
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:993      LDXI16 RP0,[RP3+0]
.org 0x3719
    LDI16 RP1,0x0045 ; ahn8_input2.c:994      LDI16 RP1,0x0045
.org 0x371D
    CMP16 RP0,RP1 ; ahn8_input2.c:995      CMP16 RP0,RP1
.org 0x371F
    BNE +14 ; ahn8_input2.c:996      BNE L_218
.org 0x3721
    LDI16 RP0,0x00F6 ; ahn8_input2.c:998      LDI16 RP0,0x00F6
.org 0x3725
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:999      STXI16 [RP3+6],RP0
.org 0x3728
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1000      LDI16 RP0,0x00D6
.org 0x372C
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1001      STXI16 [RP3+8],RP0
.org 0x372F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1005      LDXI16 RP0,[RP3+0]
.org 0x3732
    LDI16 RP1,0x004E ; ahn8_input2.c:1006      LDI16 RP1,0x004E
.org 0x3736
    CMP16 RP0,RP1 ; ahn8_input2.c:1007      CMP16 RP0,RP1
.org 0x3738
    BNE +14 ; ahn8_input2.c:1008      BNE L_221
.org 0x373A
    LDI16 RP0,0x00FC ; ahn8_input2.c:1010      LDI16 RP0,0x00FC
.org 0x373E
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1011      STXI16 [RP3+6],RP0
.org 0x3741
    LDI16 RP0,0x00DC ; ahn8_input2.c:1012      LDI16 RP0,0x00DC
.org 0x3745
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1013      STXI16 [RP3+8],RP0
.org 0x3748
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1017      LDXI16 RP0,[RP3+0]
.org 0x374B
    LDI16 RP1,0x0055 ; ahn8_input2.c:1018      LDI16 RP1,0x0055
.org 0x374F
    CMP16 RP0,RP1 ; ahn8_input2.c:1019      CMP16 RP0,RP1
.org 0x3751
    BNE +14 ; ahn8_input2.c:1020      BNE L_224
.org 0x3753
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1022      LDI16 RP0,0x00F3
.org 0x3757
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1023      STXI16 [RP3+6],RP0
.org 0x375A
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1024      LDI16 RP0,0x00D3
.org 0x375E
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1025      STXI16 [RP3+8],RP0
.org 0x3761
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1029      LDXI16 RP0,[RP3+0]
.org 0x3764
    LDI16 RP1,0x0054 ; ahn8_input2.c:1030      LDI16 RP1,0x0054
.org 0x3768
    CMP16 RP0,RP1 ; ahn8_input2.c:1031      CMP16 RP0,RP1
.org 0x376A
    BNE +14 ; ahn8_input2.c:1032      BNE L_227
.org 0x376C
    LDI16 RP0,0x0081 ; ahn8_input2.c:1034      LDI16 RP0,0x0081
.org 0x3770
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1035      STXI16 [RP3+6],RP0
.org 0x3773
    LDI16 RP0,0x0080 ; ahn8_input2.c:1036      LDI16 RP0,0x0080
.org 0x3777
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1037      STXI16 [RP3+8],RP0
.org 0x377A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1041      LDXI16 RP0,[RP3+0]
.org 0x377D
    LDI16 RP1,0x005B ; ahn8_input2.c:1042      LDI16 RP1,0x005B
.org 0x3781
    CMP16 RP0,RP1 ; ahn8_input2.c:1043      CMP16 RP0,RP1
.org 0x3783
    BNE +14 ; ahn8_input2.c:1044      BNE L_230
.org 0x3785
    LDI16 RP0,0x00FA ; ahn8_input2.c:1046      LDI16 RP0,0x00FA
.org 0x3789
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1047      STXI16 [RP3+6],RP0
.org 0x378C
    LDI16 RP0,0x00DA ; ahn8_input2.c:1048      LDI16 RP0,0x00DA
.org 0x3790
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1049      STXI16 [RP3+8],RP0
.org 0x3793
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1053      LDXI16 RP0,[RP3+0]
.org 0x3796
    LDI16 RP1,0x004C ; ahn8_input2.c:1054      LDI16 RP1,0x004C
.org 0x379A
    CMP16 RP0,RP1 ; ahn8_input2.c:1055      CMP16 RP0,RP1
.org 0x379C
    BNE +14 ; ahn8_input2.c:1056      BNE L_233
.org 0x379E
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1058      LDI16 RP0,0x00E9
.org 0x37A2
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1059      STXI16 [RP3+6],RP0
.org 0x37A5
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1060      LDI16 RP0,0x00C9
.org 0x37A9
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1061      STXI16 [RP3+8],RP0
.org 0x37AC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1065      LDXI16 RP0,[RP3+0]
.org 0x37AF
    LDI16 RP1,0x0052 ; ahn8_input2.c:1066      LDI16 RP1,0x0052
.org 0x37B3
    CMP16 RP0,RP1 ; ahn8_input2.c:1067      CMP16 RP0,RP1
.org 0x37B5
    BNE +14 ; ahn8_input2.c:1068      BNE L_236
.org 0x37B7
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1070      LDI16 RP0,0x00E1
.org 0x37BB
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1071      STXI16 [RP3+6],RP0
.org 0x37BE
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1072      LDI16 RP0,0x00C1
.org 0x37C2
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1073      STXI16 [RP3+8],RP0
.org 0x37C5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1077      LDXI16 RP0,[RP3+0]
.org 0x37C8
    LDI16 RP1,0x005D ; ahn8_input2.c:1078      LDI16 RP1,0x005D
.org 0x37CC
    CMP16 RP0,RP1 ; ahn8_input2.c:1079      CMP16 RP0,RP1
.org 0x37CE
    BNE +14 ; ahn8_input2.c:1080      BNE L_239
.org 0x37D0
    LDI16 RP0,0x0083 ; ahn8_input2.c:1082      LDI16 RP0,0x0083
.org 0x37D4
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1083      STXI16 [RP3+6],RP0
.org 0x37D7
    LDI16 RP0,0x0082 ; ahn8_input2.c:1084      LDI16 RP0,0x0082
.org 0x37DB
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1085      STXI16 [RP3+8],RP0
.org 0x37DE
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1089      LDXI16 RP0,[RP3+6]
.org 0x37E1
    OR R0,R1 ; ahn8_input2.c:1090      OR R0,R1
.org 0x37E3
    BEQ +39 ; ahn8_input2.c:1091      BEQ L_242
.org 0x37E5
    LD16 RP0,[0x87CA] ; ahn8_input2.c:1093      LD16 RP0,[g_shift_0]
.org 0x37E9
    LDI16 RP1,0x0000 ; ahn8_input2.c:1094      LDI16 RP1,0x0000
.org 0x37ED
    CMP16 RP0,RP1 ; ahn8_input2.c:1095      CMP16 RP0,RP1
.org 0x37EF
    LDI16 RP0,0x0001 ; ahn8_input2.c:1096      LDI16 RP0,1
.org 0x37F3
    BNE +4 ; ahn8_input2.c:1097      BNE +4
.org 0x37F5
    LDI16 RP0,0x0000 ; ahn8_input2.c:1098      LDI16 RP0,0
.org 0x37F9
    LD16 RP1,[0x87D0] ; ahn8_input2.c:1099      LD16 RP1,[g_caps_6]
.org 0x37FD
    CMP16 RP0,RP1 ; ahn8_input2.c:1100      CMP16 RP0,RP1
.org 0x37FF
    BEQ +5 ; ahn8_input2.c:1101      BEQ L_244
.org 0x3801
    LDXI16 RP0,[RP3+8] ; ahn8_input2.c:1103      LDXI16 RP0,[RP3+8]
.org 0x3804
    JR +3 ; ahn8_input2.c:1104      JR L_245
.org 0x3806
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1106      LDXI16 RP0,[RP3+6]
.org 0x3809
    JMP 0x3C50 ; ahn8_input2.c:1108      JMP L_3
.org 0x380C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1113      LDXI16 RP0,[RP3+2]
.org 0x380F
    LDI16 RP1,0x0061 ; ahn8_input2.c:1114      LDI16 RP1,0x0061
.org 0x3813
    CMP16 RP0,RP1 ; ahn8_input2.c:1115      CMP16 RP0,RP1
.org 0x3815
    BLO +31 ; ahn8_input2.c:1116      BLO L_248
.org 0x3817
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1118      LDXI16 RP0,[RP3+2]
.org 0x381A
    LDI16 RP1,0x007A ; ahn8_input2.c:1119      LDI16 RP1,0x007A
.org 0x381E
    CMP16 RP0,RP1 ; ahn8_input2.c:1120      CMP16 RP0,RP1
.org 0x3820
    LDI16 RP0,0x0001 ; ahn8_input2.c:1121      LDI16 RP0,1
.org 0x3824
    BLS +4 ; ahn8_input2.c:1122      BLS +4
.org 0x3826
    LDI16 RP0,0x0000 ; ahn8_input2.c:1123      LDI16 RP0,0
.org 0x382A
    OR R0,R1 ; ahn8_input2.c:1124      OR R0,R1
.org 0x382C
    LDI16 RP0,0x0000 ; ahn8_input2.c:1125      LDI16 RP0,0
.org 0x3830
    BEQ +2 ; ahn8_input2.c:1126      BEQ +2
.org 0x3832
    INC16 RP0 ; ahn8_input2.c:1127      INC16 RP0
.org 0x3834
    JR +4 ; ahn8_input2.c:1128      JR L_249
.org 0x3836
    LDI16 RP0,0x0000 ; ahn8_input2.c:1130      LDI16 RP0,0
.org 0x383A
    OR R0,R1 ; ahn8_input2.c:1132      OR R0,R1
.org 0x383C
    BEQ +42 ; ahn8_input2.c:1133      BEQ L_246
.org 0x383E
    LD16 RP0,[0x87CA] ; ahn8_input2.c:1135      LD16 RP0,[g_shift_0]
.org 0x3842
    LDI16 RP1,0x0000 ; ahn8_input2.c:1136      LDI16 RP1,0x0000
.org 0x3846
    CMP16 RP0,RP1 ; ahn8_input2.c:1137      CMP16 RP0,RP1
.org 0x3848
    LDI16 RP0,0x0001 ; ahn8_input2.c:1138      LDI16 RP0,1
.org 0x384C
    BNE +4 ; ahn8_input2.c:1139      BNE +4
.org 0x384E
    LDI16 RP0,0x0000 ; ahn8_input2.c:1140      LDI16 RP0,0
.org 0x3852
    LD16 RP1,[0x87D0] ; ahn8_input2.c:1141      LD16 RP1,[g_caps_6]
.org 0x3856
    CMP16 RP0,RP1 ; ahn8_input2.c:1142      CMP16 RP0,RP1
.org 0x3858
    BEQ +12 ; ahn8_input2.c:1143      BEQ L_251
.org 0x385A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1145      LDXI16 RP0,[RP3+2]
.org 0x385D
    LDI16 RP1,0x0020 ; ahn8_input2.c:1146      LDI16 RP1,0x0020
.org 0x3861
    SUB16 RP0,RP1 ; ahn8_input2.c:1147      SUB16 RP0,RP1
.org 0x3863
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1148      STXI16 [RP3+2],RP0
.org 0x3866
    JR +25 ; ahn8_input2.c:1151      JR L_247
.org 0x3868
    LD16 RP0,[0x87CA] ; ahn8_input2.c:1154      LD16 RP0,[g_shift_0]
.org 0x386C
    OR R0,R1 ; ahn8_input2.c:1155      OR R0,R1
.org 0x386E
    BEQ +17 ; ahn8_input2.c:1156      BEQ L_253
.org 0x3870
    LDI16 RP0,0x885C ; ahn8_input2.c:1158      LDI16 RP0,g_upper_146
.org 0x3874
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:1159      LDXI16 RP1,[RP3+0]
.org 0x3877
    ADD16 RP0,RP1 ; ahn8_input2.c:1160      ADD16 RP0,RP1
.org 0x3879
    LDX R0,[RP0] ; ahn8_input2.c:1161      LDX R0,[RP0]
.org 0x387B
    LDI R1,0x00 ; ahn8_input2.c:1162      LDI R1,0
.org 0x387E
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1163      STXI16 [RP3+2],RP0
.org 0x3881
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1167      LDXI16 RP0,[RP3+2]
.org 0x3884
    OR R0,R1 ; ahn8_input2.c:1168      OR R0,R1
.org 0x3886
    BEQ +16 ; ahn8_input2.c:1169      BEQ L_257
.org 0x3888
    LD16 RP0,[0x87D8] ; ahn8_input2.c:1171      LD16 RP0,[g_dead_14]
.org 0x388C
    OR R0,R1 ; ahn8_input2.c:1172      OR R0,R1
.org 0x388E
    LDI16 RP0,0x0000 ; ahn8_input2.c:1173      LDI16 RP0,0
.org 0x3892
    BEQ +2 ; ahn8_input2.c:1174      BEQ +2
.org 0x3894
    INC16 RP0 ; ahn8_input2.c:1175      INC16 RP0
.org 0x3896
    JR +4 ; ahn8_input2.c:1176      JR L_258
.org 0x3898
    LDI16 RP0,0x0000 ; ahn8_input2.c:1178      LDI16 RP0,0
.org 0x389C
    OR R0,R1 ; ahn8_input2.c:1180      OR R0,R1
.org 0x389E
    BNE +3 ; ahn8_input2.c:1181      BNE +3
.org 0x38A0
    JMP 0x3C3D ; ahn8_input2.c:1182      JMP L_255
.org 0x38A3
    LD16 RP0,[0x87D8] ; ahn8_input2.c:1184      LD16 RP0,[g_dead_14]
.org 0x38A7
    STXI16 [RP3+4],RP0 ; ahn8_input2.c:1185      STXI16 [RP3+4],RP0
.org 0x38AA
    LDI16 RP0,0x0000 ; ahn8_input2.c:1186      LDI16 RP0,0x0000
.org 0x38AE
    ST16 [0x87D8],RP0 ; ahn8_input2.c:1187      ST16 [g_dead_14+0],RP0
.org 0x38B2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1189      LDXI16 RP0,[RP3+2]
.org 0x38B5
    LDI16 RP1,0x0020 ; ahn8_input2.c:1190      LDI16 RP1,0x0020
.org 0x38B9
    CMP16 RP0,RP1 ; ahn8_input2.c:1191      CMP16 RP0,RP1
.org 0x38BB
    BNE +58 ; ahn8_input2.c:1192      BNE L_260
.org 0x38BD
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1194      LDXI16 RP0,[RP3+4]
.org 0x38C0
    LDI16 RP1,0x0001 ; ahn8_input2.c:1195      LDI16 RP1,0x0001
.org 0x38C4
    CMP16 RP0,RP1 ; ahn8_input2.c:1196      CMP16 RP0,RP1
.org 0x38C6
    BNE +6 ; ahn8_input2.c:1197      BNE L_262
.org 0x38C8
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1199      LDI16 RP0,0x00B4
.org 0x38CC
    JR +38 ; ahn8_input2.c:1200      JR L_263
.org 0x38CE
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1202      LDXI16 RP0,[RP3+4]
.org 0x38D1
    LDI16 RP1,0x0002 ; ahn8_input2.c:1203      LDI16 RP1,0x0002
.org 0x38D5
    CMP16 RP0,RP1 ; ahn8_input2.c:1204      CMP16 RP0,RP1
.org 0x38D7
    BNE +6 ; ahn8_input2.c:1205      BNE L_264
.org 0x38D9
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1207      LDI16 RP0,0x00A8
.org 0x38DD
    JR +21 ; ahn8_input2.c:1208      JR L_265
.org 0x38DF
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1210      LDXI16 RP0,[RP3+4]
.org 0x38E2
    LDI16 RP1,0x0003 ; ahn8_input2.c:1211      LDI16 RP1,0x0003
.org 0x38E6
    CMP16 RP0,RP1 ; ahn8_input2.c:1212      CMP16 RP0,RP1
.org 0x38E8
    BNE +6 ; ahn8_input2.c:1213      BNE L_266
.org 0x38EA
    LDI16 RP0,0x005E ; ahn8_input2.c:1215      LDI16 RP0,0x005E
.org 0x38EE
    JR +4 ; ahn8_input2.c:1216      JR L_267
.org 0x38F0
    LDI16 RP0,0x0060 ; ahn8_input2.c:1218      LDI16 RP0,0x0060
.org 0x38F4
    JMP 0x3C50 ; ahn8_input2.c:1222      JMP L_3
.org 0x38F7
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1225      LDXI16 RP0,[RP3+4]
.org 0x38FA
    LDI16 RP1,0x0001 ; ahn8_input2.c:1226      LDI16 RP1,0x0001
.org 0x38FE
    CMP16 RP0,RP1 ; ahn8_input2.c:1227      CMP16 RP0,RP1
.org 0x3900
    BEQ +3 ; ahn8_input2.c:1228      BEQ +3
.org 0x3902
    JMP 0x39B9 ; ahn8_input2.c:1229      JMP L_268
.org 0x3905
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1231      LDXI16 RP0,[RP3+2]
.org 0x3908
    LDI16 RP1,0x0061 ; ahn8_input2.c:1232      LDI16 RP1,0x0061
.org 0x390C
    CMP16 RP0,RP1 ; ahn8_input2.c:1233      CMP16 RP0,RP1
.org 0x390E
    BNE +7 ; ahn8_input2.c:1234      BNE L_271
.org 0x3910
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1236      LDI16 RP0,0x00E1
.org 0x3914
    JMP 0x3C50 ; ahn8_input2.c:1237      JMP L_3
.org 0x3917
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1239      LDXI16 RP0,[RP3+2]
.org 0x391A
    LDI16 RP1,0x0065 ; ahn8_input2.c:1240      LDI16 RP1,0x0065
.org 0x391E
    CMP16 RP0,RP1 ; ahn8_input2.c:1241      CMP16 RP0,RP1
.org 0x3920
    BNE +7 ; ahn8_input2.c:1242      BNE L_273
.org 0x3922
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1244      LDI16 RP0,0x00E9
.org 0x3926
    JMP 0x3C50 ; ahn8_input2.c:1245      JMP L_3
.org 0x3929
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1247      LDXI16 RP0,[RP3+2]
.org 0x392C
    LDI16 RP1,0x0069 ; ahn8_input2.c:1248      LDI16 RP1,0x0069
.org 0x3930
    CMP16 RP0,RP1 ; ahn8_input2.c:1249      CMP16 RP0,RP1
.org 0x3932
    BNE +7 ; ahn8_input2.c:1250      BNE L_275
.org 0x3934
    LDI16 RP0,0x00ED ; ahn8_input2.c:1252      LDI16 RP0,0x00ED
.org 0x3938
    JMP 0x3C50 ; ahn8_input2.c:1253      JMP L_3
.org 0x393B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1255      LDXI16 RP0,[RP3+2]
.org 0x393E
    LDI16 RP1,0x006F ; ahn8_input2.c:1256      LDI16 RP1,0x006F
.org 0x3942
    CMP16 RP0,RP1 ; ahn8_input2.c:1257      CMP16 RP0,RP1
.org 0x3944
    BNE +7 ; ahn8_input2.c:1258      BNE L_277
.org 0x3946
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1260      LDI16 RP0,0x00F3
.org 0x394A
    JMP 0x3C50 ; ahn8_input2.c:1261      JMP L_3
.org 0x394D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1263      LDXI16 RP0,[RP3+2]
.org 0x3950
    LDI16 RP1,0x0075 ; ahn8_input2.c:1264      LDI16 RP1,0x0075
.org 0x3954
    CMP16 RP0,RP1 ; ahn8_input2.c:1265      CMP16 RP0,RP1
.org 0x3956
    BNE +7 ; ahn8_input2.c:1266      BNE L_279
.org 0x3958
    LDI16 RP0,0x00FA ; ahn8_input2.c:1268      LDI16 RP0,0x00FA
.org 0x395C
    JMP 0x3C50 ; ahn8_input2.c:1269      JMP L_3
.org 0x395F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1272      LDXI16 RP0,[RP3+2]
.org 0x3962
    LDI16 RP1,0x0041 ; ahn8_input2.c:1273      LDI16 RP1,0x0041
.org 0x3966
    CMP16 RP0,RP1 ; ahn8_input2.c:1274      CMP16 RP0,RP1
.org 0x3968
    BNE +7 ; ahn8_input2.c:1275      BNE L_281
.org 0x396A
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1277      LDI16 RP0,0x00C1
.org 0x396E
    JMP 0x3C50 ; ahn8_input2.c:1278      JMP L_3
.org 0x3971
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1280      LDXI16 RP0,[RP3+2]
.org 0x3974
    LDI16 RP1,0x0045 ; ahn8_input2.c:1281      LDI16 RP1,0x0045
.org 0x3978
    CMP16 RP0,RP1 ; ahn8_input2.c:1282      CMP16 RP0,RP1
.org 0x397A
    BNE +7 ; ahn8_input2.c:1283      BNE L_283
.org 0x397C
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1285      LDI16 RP0,0x00C9
.org 0x3980
    JMP 0x3C50 ; ahn8_input2.c:1286      JMP L_3
.org 0x3983
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1288      LDXI16 RP0,[RP3+2]
.org 0x3986
    LDI16 RP1,0x0049 ; ahn8_input2.c:1289      LDI16 RP1,0x0049
.org 0x398A
    CMP16 RP0,RP1 ; ahn8_input2.c:1290      CMP16 RP0,RP1
.org 0x398C
    BNE +7 ; ahn8_input2.c:1291      BNE L_285
.org 0x398E
    LDI16 RP0,0x00CD ; ahn8_input2.c:1293      LDI16 RP0,0x00CD
.org 0x3992
    JMP 0x3C50 ; ahn8_input2.c:1294      JMP L_3
.org 0x3995
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1296      LDXI16 RP0,[RP3+2]
.org 0x3998
    LDI16 RP1,0x004F ; ahn8_input2.c:1297      LDI16 RP1,0x004F
.org 0x399C
    CMP16 RP0,RP1 ; ahn8_input2.c:1298      CMP16 RP0,RP1
.org 0x399E
    BNE +7 ; ahn8_input2.c:1299      BNE L_287
.org 0x39A0
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1301      LDI16 RP0,0x00D3
.org 0x39A4
    JMP 0x3C50 ; ahn8_input2.c:1302      JMP L_3
.org 0x39A7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1304      LDXI16 RP0,[RP3+2]
.org 0x39AA
    LDI16 RP1,0x0055 ; ahn8_input2.c:1305      LDI16 RP1,0x0055
.org 0x39AE
    CMP16 RP0,RP1 ; ahn8_input2.c:1306      CMP16 RP0,RP1
.org 0x39B0
    BNE +7 ; ahn8_input2.c:1307      BNE L_289
.org 0x39B2
    LDI16 RP0,0x00DA ; ahn8_input2.c:1309      LDI16 RP0,0x00DA
.org 0x39B6
    JMP 0x3C50 ; ahn8_input2.c:1310      JMP L_3
.org 0x39B9
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1315      LDXI16 RP0,[RP3+4]
.org 0x39BC
    LDI16 RP1,0x0002 ; ahn8_input2.c:1316      LDI16 RP1,0x0002
.org 0x39C0
    CMP16 RP0,RP1 ; ahn8_input2.c:1317      CMP16 RP0,RP1
.org 0x39C2
    BEQ +3 ; ahn8_input2.c:1318      BEQ +3
.org 0x39C4
    JMP 0x3A7B ; ahn8_input2.c:1319      JMP L_291
.org 0x39C7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1321      LDXI16 RP0,[RP3+2]
.org 0x39CA
    LDI16 RP1,0x0061 ; ahn8_input2.c:1322      LDI16 RP1,0x0061
.org 0x39CE
    CMP16 RP0,RP1 ; ahn8_input2.c:1323      CMP16 RP0,RP1
.org 0x39D0
    BNE +7 ; ahn8_input2.c:1324      BNE L_294
.org 0x39D2
    LDI16 RP0,0x00E4 ; ahn8_input2.c:1326      LDI16 RP0,0x00E4
.org 0x39D6
    JMP 0x3C50 ; ahn8_input2.c:1327      JMP L_3
.org 0x39D9
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1329      LDXI16 RP0,[RP3+2]
.org 0x39DC
    LDI16 RP1,0x0065 ; ahn8_input2.c:1330      LDI16 RP1,0x0065
.org 0x39E0
    CMP16 RP0,RP1 ; ahn8_input2.c:1331      CMP16 RP0,RP1
.org 0x39E2
    BNE +7 ; ahn8_input2.c:1332      BNE L_296
.org 0x39E4
    LDI16 RP0,0x00EB ; ahn8_input2.c:1334      LDI16 RP0,0x00EB
.org 0x39E8
    JMP 0x3C50 ; ahn8_input2.c:1335      JMP L_3
.org 0x39EB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1337      LDXI16 RP0,[RP3+2]
.org 0x39EE
    LDI16 RP1,0x0069 ; ahn8_input2.c:1338      LDI16 RP1,0x0069
.org 0x39F2
    CMP16 RP0,RP1 ; ahn8_input2.c:1339      CMP16 RP0,RP1
.org 0x39F4
    BNE +7 ; ahn8_input2.c:1340      BNE L_298
.org 0x39F6
    LDI16 RP0,0x00EF ; ahn8_input2.c:1342      LDI16 RP0,0x00EF
.org 0x39FA
    JMP 0x3C50 ; ahn8_input2.c:1343      JMP L_3
.org 0x39FD
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1345      LDXI16 RP0,[RP3+2]
.org 0x3A00
    LDI16 RP1,0x006F ; ahn8_input2.c:1346      LDI16 RP1,0x006F
.org 0x3A04
    CMP16 RP0,RP1 ; ahn8_input2.c:1347      CMP16 RP0,RP1
.org 0x3A06
    BNE +7 ; ahn8_input2.c:1348      BNE L_300
.org 0x3A08
    LDI16 RP0,0x00F6 ; ahn8_input2.c:1350      LDI16 RP0,0x00F6
.org 0x3A0C
    JMP 0x3C50 ; ahn8_input2.c:1351      JMP L_3
.org 0x3A0F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1353      LDXI16 RP0,[RP3+2]
.org 0x3A12
    LDI16 RP1,0x0075 ; ahn8_input2.c:1354      LDI16 RP1,0x0075
.org 0x3A16
    CMP16 RP0,RP1 ; ahn8_input2.c:1355      CMP16 RP0,RP1
.org 0x3A18
    BNE +7 ; ahn8_input2.c:1356      BNE L_302
.org 0x3A1A
    LDI16 RP0,0x00FC ; ahn8_input2.c:1358      LDI16 RP0,0x00FC
.org 0x3A1E
    JMP 0x3C50 ; ahn8_input2.c:1359      JMP L_3
.org 0x3A21
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1362      LDXI16 RP0,[RP3+2]
.org 0x3A24
    LDI16 RP1,0x0041 ; ahn8_input2.c:1363      LDI16 RP1,0x0041
.org 0x3A28
    CMP16 RP0,RP1 ; ahn8_input2.c:1364      CMP16 RP0,RP1
.org 0x3A2A
    BNE +7 ; ahn8_input2.c:1365      BNE L_304
.org 0x3A2C
    LDI16 RP0,0x00C4 ; ahn8_input2.c:1367      LDI16 RP0,0x00C4
.org 0x3A30
    JMP 0x3C50 ; ahn8_input2.c:1368      JMP L_3
.org 0x3A33
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1370      LDXI16 RP0,[RP3+2]
.org 0x3A36
    LDI16 RP1,0x0045 ; ahn8_input2.c:1371      LDI16 RP1,0x0045
.org 0x3A3A
    CMP16 RP0,RP1 ; ahn8_input2.c:1372      CMP16 RP0,RP1
.org 0x3A3C
    BNE +7 ; ahn8_input2.c:1373      BNE L_306
.org 0x3A3E
    LDI16 RP0,0x00CB ; ahn8_input2.c:1375      LDI16 RP0,0x00CB
.org 0x3A42
    JMP 0x3C50 ; ahn8_input2.c:1376      JMP L_3
.org 0x3A45
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1378      LDXI16 RP0,[RP3+2]
.org 0x3A48
    LDI16 RP1,0x0049 ; ahn8_input2.c:1379      LDI16 RP1,0x0049
.org 0x3A4C
    CMP16 RP0,RP1 ; ahn8_input2.c:1380      CMP16 RP0,RP1
.org 0x3A4E
    BNE +7 ; ahn8_input2.c:1381      BNE L_308
.org 0x3A50
    LDI16 RP0,0x00CF ; ahn8_input2.c:1383      LDI16 RP0,0x00CF
.org 0x3A54
    JMP 0x3C50 ; ahn8_input2.c:1384      JMP L_3
.org 0x3A57
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1386      LDXI16 RP0,[RP3+2]
.org 0x3A5A
    LDI16 RP1,0x004F ; ahn8_input2.c:1387      LDI16 RP1,0x004F
.org 0x3A5E
    CMP16 RP0,RP1 ; ahn8_input2.c:1388      CMP16 RP0,RP1
.org 0x3A60
    BNE +7 ; ahn8_input2.c:1389      BNE L_310
.org 0x3A62
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1391      LDI16 RP0,0x00D6
.org 0x3A66
    JMP 0x3C50 ; ahn8_input2.c:1392      JMP L_3
.org 0x3A69
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1394      LDXI16 RP0,[RP3+2]
.org 0x3A6C
    LDI16 RP1,0x0055 ; ahn8_input2.c:1395      LDI16 RP1,0x0055
.org 0x3A70
    CMP16 RP0,RP1 ; ahn8_input2.c:1396      CMP16 RP0,RP1
.org 0x3A72
    BNE +7 ; ahn8_input2.c:1397      BNE L_312
.org 0x3A74
    LDI16 RP0,0x00DC ; ahn8_input2.c:1399      LDI16 RP0,0x00DC
.org 0x3A78
    JMP 0x3C50 ; ahn8_input2.c:1400      JMP L_3
.org 0x3A7B
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1405      LDXI16 RP0,[RP3+4]
.org 0x3A7E
    LDI16 RP1,0x0004 ; ahn8_input2.c:1406      LDI16 RP1,0x0004
.org 0x3A82
    CMP16 RP0,RP1 ; ahn8_input2.c:1407      CMP16 RP0,RP1
.org 0x3A84
    BEQ +3 ; ahn8_input2.c:1408      BEQ +3
.org 0x3A86
    JMP 0x3B3D ; ahn8_input2.c:1409      JMP L_314
.org 0x3A89
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1411      LDXI16 RP0,[RP3+2]
.org 0x3A8C
    LDI16 RP1,0x0061 ; ahn8_input2.c:1412      LDI16 RP1,0x0061
.org 0x3A90
    CMP16 RP0,RP1 ; ahn8_input2.c:1413      CMP16 RP0,RP1
.org 0x3A92
    BNE +7 ; ahn8_input2.c:1414      BNE L_317
.org 0x3A94
    LDI16 RP0,0x00E0 ; ahn8_input2.c:1416      LDI16 RP0,0x00E0
.org 0x3A98
    JMP 0x3C50 ; ahn8_input2.c:1417      JMP L_3
.org 0x3A9B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1419      LDXI16 RP0,[RP3+2]
.org 0x3A9E
    LDI16 RP1,0x0065 ; ahn8_input2.c:1420      LDI16 RP1,0x0065
.org 0x3AA2
    CMP16 RP0,RP1 ; ahn8_input2.c:1421      CMP16 RP0,RP1
.org 0x3AA4
    BNE +7 ; ahn8_input2.c:1422      BNE L_319
.org 0x3AA6
    LDI16 RP0,0x00E8 ; ahn8_input2.c:1424      LDI16 RP0,0x00E8
.org 0x3AAA
    JMP 0x3C50 ; ahn8_input2.c:1425      JMP L_3
.org 0x3AAD
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1427      LDXI16 RP0,[RP3+2]
.org 0x3AB0
    LDI16 RP1,0x0069 ; ahn8_input2.c:1428      LDI16 RP1,0x0069
.org 0x3AB4
    CMP16 RP0,RP1 ; ahn8_input2.c:1429      CMP16 RP0,RP1
.org 0x3AB6
    BNE +7 ; ahn8_input2.c:1430      BNE L_321
.org 0x3AB8
    LDI16 RP0,0x00EC ; ahn8_input2.c:1432      LDI16 RP0,0x00EC
.org 0x3ABC
    JMP 0x3C50 ; ahn8_input2.c:1433      JMP L_3
.org 0x3ABF
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1435      LDXI16 RP0,[RP3+2]
.org 0x3AC2
    LDI16 RP1,0x006F ; ahn8_input2.c:1436      LDI16 RP1,0x006F
.org 0x3AC6
    CMP16 RP0,RP1 ; ahn8_input2.c:1437      CMP16 RP0,RP1
.org 0x3AC8
    BNE +7 ; ahn8_input2.c:1438      BNE L_323
.org 0x3ACA
    LDI16 RP0,0x00F2 ; ahn8_input2.c:1440      LDI16 RP0,0x00F2
.org 0x3ACE
    JMP 0x3C50 ; ahn8_input2.c:1441      JMP L_3
.org 0x3AD1
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1443      LDXI16 RP0,[RP3+2]
.org 0x3AD4
    LDI16 RP1,0x0075 ; ahn8_input2.c:1444      LDI16 RP1,0x0075
.org 0x3AD8
    CMP16 RP0,RP1 ; ahn8_input2.c:1445      CMP16 RP0,RP1
.org 0x3ADA
    BNE +7 ; ahn8_input2.c:1446      BNE L_325
.org 0x3ADC
    LDI16 RP0,0x00F9 ; ahn8_input2.c:1448      LDI16 RP0,0x00F9
.org 0x3AE0
    JMP 0x3C50 ; ahn8_input2.c:1449      JMP L_3
.org 0x3AE3
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1452      LDXI16 RP0,[RP3+2]
.org 0x3AE6
    LDI16 RP1,0x0041 ; ahn8_input2.c:1453      LDI16 RP1,0x0041
.org 0x3AEA
    CMP16 RP0,RP1 ; ahn8_input2.c:1454      CMP16 RP0,RP1
.org 0x3AEC
    BNE +7 ; ahn8_input2.c:1455      BNE L_327
.org 0x3AEE
    LDI16 RP0,0x00C0 ; ahn8_input2.c:1457      LDI16 RP0,0x00C0
.org 0x3AF2
    JMP 0x3C50 ; ahn8_input2.c:1458      JMP L_3
.org 0x3AF5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1460      LDXI16 RP0,[RP3+2]
.org 0x3AF8
    LDI16 RP1,0x0045 ; ahn8_input2.c:1461      LDI16 RP1,0x0045
.org 0x3AFC
    CMP16 RP0,RP1 ; ahn8_input2.c:1462      CMP16 RP0,RP1
.org 0x3AFE
    BNE +7 ; ahn8_input2.c:1463      BNE L_329
.org 0x3B00
    LDI16 RP0,0x00C8 ; ahn8_input2.c:1465      LDI16 RP0,0x00C8
.org 0x3B04
    JMP 0x3C50 ; ahn8_input2.c:1466      JMP L_3
.org 0x3B07
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1468      LDXI16 RP0,[RP3+2]
.org 0x3B0A
    LDI16 RP1,0x0049 ; ahn8_input2.c:1469      LDI16 RP1,0x0049
.org 0x3B0E
    CMP16 RP0,RP1 ; ahn8_input2.c:1470      CMP16 RP0,RP1
.org 0x3B10
    BNE +7 ; ahn8_input2.c:1471      BNE L_331
.org 0x3B12
    LDI16 RP0,0x00CC ; ahn8_input2.c:1473      LDI16 RP0,0x00CC
.org 0x3B16
    JMP 0x3C50 ; ahn8_input2.c:1474      JMP L_3
.org 0x3B19
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1476      LDXI16 RP0,[RP3+2]
.org 0x3B1C
    LDI16 RP1,0x004F ; ahn8_input2.c:1477      LDI16 RP1,0x004F
.org 0x3B20
    CMP16 RP0,RP1 ; ahn8_input2.c:1478      CMP16 RP0,RP1
.org 0x3B22
    BNE +7 ; ahn8_input2.c:1479      BNE L_333
.org 0x3B24
    LDI16 RP0,0x00D2 ; ahn8_input2.c:1481      LDI16 RP0,0x00D2
.org 0x3B28
    JMP 0x3C50 ; ahn8_input2.c:1482      JMP L_3
.org 0x3B2B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1484      LDXI16 RP0,[RP3+2]
.org 0x3B2E
    LDI16 RP1,0x0055 ; ahn8_input2.c:1485      LDI16 RP1,0x0055
.org 0x3B32
    CMP16 RP0,RP1 ; ahn8_input2.c:1486      CMP16 RP0,RP1
.org 0x3B34
    BNE +7 ; ahn8_input2.c:1487      BNE L_335
.org 0x3B36
    LDI16 RP0,0x00D9 ; ahn8_input2.c:1489      LDI16 RP0,0x00D9
.org 0x3B3A
    JMP 0x3C50 ; ahn8_input2.c:1490      JMP L_3
.org 0x3B3D
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1495      LDXI16 RP0,[RP3+4]
.org 0x3B40
    LDI16 RP1,0x0003 ; ahn8_input2.c:1496      LDI16 RP1,0x0003
.org 0x3B44
    CMP16 RP0,RP1 ; ahn8_input2.c:1497      CMP16 RP0,RP1
.org 0x3B46
    BEQ +3 ; ahn8_input2.c:1498      BEQ +3
.org 0x3B48
    JMP 0x3BFD ; ahn8_input2.c:1499      JMP L_337
.org 0x3B4B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1501      LDXI16 RP0,[RP3+2]
.org 0x3B4E
    LDI16 RP1,0x0061 ; ahn8_input2.c:1502      LDI16 RP1,0x0061
.org 0x3B52
    CMP16 RP0,RP1 ; ahn8_input2.c:1503      CMP16 RP0,RP1
.org 0x3B54
    BNE +7 ; ahn8_input2.c:1504      BNE L_340
.org 0x3B56
    LDI16 RP0,0x00E2 ; ahn8_input2.c:1506      LDI16 RP0,0x00E2
.org 0x3B5A
    JMP 0x3C50 ; ahn8_input2.c:1507      JMP L_3
.org 0x3B5D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1509      LDXI16 RP0,[RP3+2]
.org 0x3B60
    LDI16 RP1,0x0065 ; ahn8_input2.c:1510      LDI16 RP1,0x0065
.org 0x3B64
    CMP16 RP0,RP1 ; ahn8_input2.c:1511      CMP16 RP0,RP1
.org 0x3B66
    BNE +7 ; ahn8_input2.c:1512      BNE L_342
.org 0x3B68
    LDI16 RP0,0x00EA ; ahn8_input2.c:1514      LDI16 RP0,0x00EA
.org 0x3B6C
    JMP 0x3C50 ; ahn8_input2.c:1515      JMP L_3
.org 0x3B6F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1517      LDXI16 RP0,[RP3+2]
.org 0x3B72
    LDI16 RP1,0x0069 ; ahn8_input2.c:1518      LDI16 RP1,0x0069
.org 0x3B76
    CMP16 RP0,RP1 ; ahn8_input2.c:1519      CMP16 RP0,RP1
.org 0x3B78
    BNE +7 ; ahn8_input2.c:1520      BNE L_344
.org 0x3B7A
    LDI16 RP0,0x00EE ; ahn8_input2.c:1522      LDI16 RP0,0x00EE
.org 0x3B7E
    JMP 0x3C50 ; ahn8_input2.c:1523      JMP L_3
.org 0x3B81
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1525      LDXI16 RP0,[RP3+2]
.org 0x3B84
    LDI16 RP1,0x006F ; ahn8_input2.c:1526      LDI16 RP1,0x006F
.org 0x3B88
    CMP16 RP0,RP1 ; ahn8_input2.c:1527      CMP16 RP0,RP1
.org 0x3B8A
    BNE +7 ; ahn8_input2.c:1528      BNE L_346
.org 0x3B8C
    LDI16 RP0,0x00F4 ; ahn8_input2.c:1530      LDI16 RP0,0x00F4
.org 0x3B90
    JMP 0x3C50 ; ahn8_input2.c:1531      JMP L_3
.org 0x3B93
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1533      LDXI16 RP0,[RP3+2]
.org 0x3B96
    LDI16 RP1,0x0075 ; ahn8_input2.c:1534      LDI16 RP1,0x0075
.org 0x3B9A
    CMP16 RP0,RP1 ; ahn8_input2.c:1535      CMP16 RP0,RP1
.org 0x3B9C
    BNE +7 ; ahn8_input2.c:1536      BNE L_348
.org 0x3B9E
    LDI16 RP0,0x00FB ; ahn8_input2.c:1538      LDI16 RP0,0x00FB
.org 0x3BA2
    JMP 0x3C50 ; ahn8_input2.c:1539      JMP L_3
.org 0x3BA5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1542      LDXI16 RP0,[RP3+2]
.org 0x3BA8
    LDI16 RP1,0x0041 ; ahn8_input2.c:1543      LDI16 RP1,0x0041
.org 0x3BAC
    CMP16 RP0,RP1 ; ahn8_input2.c:1544      CMP16 RP0,RP1
.org 0x3BAE
    BNE +7 ; ahn8_input2.c:1545      BNE L_350
.org 0x3BB0
    LDI16 RP0,0x00C2 ; ahn8_input2.c:1547      LDI16 RP0,0x00C2
.org 0x3BB4
    JMP 0x3C50 ; ahn8_input2.c:1548      JMP L_3
.org 0x3BB7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1550      LDXI16 RP0,[RP3+2]
.org 0x3BBA
    LDI16 RP1,0x0045 ; ahn8_input2.c:1551      LDI16 RP1,0x0045
.org 0x3BBE
    CMP16 RP0,RP1 ; ahn8_input2.c:1552      CMP16 RP0,RP1
.org 0x3BC0
    BNE +7 ; ahn8_input2.c:1553      BNE L_352
.org 0x3BC2
    LDI16 RP0,0x00CA ; ahn8_input2.c:1555      LDI16 RP0,0x00CA
.org 0x3BC6
    JMP 0x3C50 ; ahn8_input2.c:1556      JMP L_3
.org 0x3BC9
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1558      LDXI16 RP0,[RP3+2]
.org 0x3BCC
    LDI16 RP1,0x0049 ; ahn8_input2.c:1559      LDI16 RP1,0x0049
.org 0x3BD0
    CMP16 RP0,RP1 ; ahn8_input2.c:1560      CMP16 RP0,RP1
.org 0x3BD2
    BNE +7 ; ahn8_input2.c:1561      BNE L_354
.org 0x3BD4
    LDI16 RP0,0x00CE ; ahn8_input2.c:1563      LDI16 RP0,0x00CE
.org 0x3BD8
    JMP 0x3C50 ; ahn8_input2.c:1564      JMP L_3
.org 0x3BDB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1566      LDXI16 RP0,[RP3+2]
.org 0x3BDE
    LDI16 RP1,0x004F ; ahn8_input2.c:1567      LDI16 RP1,0x004F
.org 0x3BE2
    CMP16 RP0,RP1 ; ahn8_input2.c:1568      CMP16 RP0,RP1
.org 0x3BE4
    BNE +6 ; ahn8_input2.c:1569      BNE L_356
.org 0x3BE6
    LDI16 RP0,0x00D4 ; ahn8_input2.c:1571      LDI16 RP0,0x00D4
.org 0x3BEA
    JR +100 ; ahn8_input2.c:1572      JR L_3
.org 0x3BEC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1574      LDXI16 RP0,[RP3+2]
.org 0x3BEF
    LDI16 RP1,0x0055 ; ahn8_input2.c:1575      LDI16 RP1,0x0055
.org 0x3BF3
    CMP16 RP0,RP1 ; ahn8_input2.c:1576      CMP16 RP0,RP1
.org 0x3BF5
    BNE +6 ; ahn8_input2.c:1577      BNE L_358
.org 0x3BF7
    LDI16 RP0,0x00DB ; ahn8_input2.c:1579      LDI16 RP0,0x00DB
.org 0x3BFB
    JR +83 ; ahn8_input2.c:1580      JR L_3
.org 0x3BFD
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1585      LDXI16 RP0,[RP3+2]
.org 0x3C00
    ST16 [0x87DA],RP0 ; ahn8_input2.c:1586      ST16 [g_queued_16+0],RP0
.org 0x3C04
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1587      LDXI16 RP0,[RP3+4]
.org 0x3C07
    LDI16 RP1,0x0001 ; ahn8_input2.c:1588      LDI16 RP1,0x0001
.org 0x3C0B
    CMP16 RP0,RP1 ; ahn8_input2.c:1589      CMP16 RP0,RP1
.org 0x3C0D
    BNE +6 ; ahn8_input2.c:1590      BNE L_360
.org 0x3C0F
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1592      LDI16 RP0,0x00B4
.org 0x3C13
    JR +38 ; ahn8_input2.c:1593      JR L_361
.org 0x3C15
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1595      LDXI16 RP0,[RP3+4]
.org 0x3C18
    LDI16 RP1,0x0002 ; ahn8_input2.c:1596      LDI16 RP1,0x0002
.org 0x3C1C
    CMP16 RP0,RP1 ; ahn8_input2.c:1597      CMP16 RP0,RP1
.org 0x3C1E
    BNE +6 ; ahn8_input2.c:1598      BNE L_362
.org 0x3C20
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1600      LDI16 RP0,0x00A8
.org 0x3C24
    JR +21 ; ahn8_input2.c:1601      JR L_363
.org 0x3C26
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1603      LDXI16 RP0,[RP3+4]
.org 0x3C29
    LDI16 RP1,0x0003 ; ahn8_input2.c:1604      LDI16 RP1,0x0003
.org 0x3C2D
    CMP16 RP0,RP1 ; ahn8_input2.c:1605      CMP16 RP0,RP1
.org 0x3C2F
    BNE +6 ; ahn8_input2.c:1606      BNE L_364
.org 0x3C31
    LDI16 RP0,0x005E ; ahn8_input2.c:1608      LDI16 RP0,0x005E
.org 0x3C35
    JR +4 ; ahn8_input2.c:1609      JR L_365
.org 0x3C37
    LDI16 RP0,0x0060 ; ahn8_input2.c:1611      LDI16 RP0,0x0060
.org 0x3C3B
    JR +19 ; ahn8_input2.c:1615      JR L_3
.org 0x3C3D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1619      LDXI16 RP0,[RP3+2]
.org 0x3C40
    OR R0,R1 ; ahn8_input2.c:1620      OR R0,R1
.org 0x3C42
    BEQ +5 ; ahn8_input2.c:1621      BEQ L_366
.org 0x3C44
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1623      LDXI16 RP0,[RP3+2]
.org 0x3C47
    JR +7 ; ahn8_input2.c:1624      JR L_3
.org 0x3C49
    JMP 0x2FB5 ; ahn8_input2.c:1629      JMP L_13
.org 0x3C4C
    LDI16 RP0,0x0000 ; ahn8_input2.c:1633      LDI16 RP0,0
.org 0x3C50
    LDI16 RP1,0x000A ; ahn8_input2.c:1635      LDI16 RP1,10
.org 0x3C54
    ADD16 RP3,RP1 ; ahn8_input2.c:1636      ADD16 RP3,RP1
.org 0x3C56
    RET ; ahn8_input2.c:1637      RET
.org 0x3C57
    HALT ; ahn8_input2.c:1639      HALT
.org 0x3C58
    JR -3 ; ahn8_input2.c:1640      JR __frame_fault
.org 0x3C5A
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x3C6A
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x3C7A
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x3C8A
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x3C9A
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x3CAA
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x3CBA
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3CCA
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3CDA
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7E,0x00
.org 0x3CEA
    .byte 0x00,0x00,0x00,0x00,0x00,0x51,0x21,0x00,0x00,0x00,0x5A,0x53,0x41,0x57,0x40,0x00
.org 0x3CFA
    .byte 0x00,0x43,0x58,0x44,0x45,0x24,0x23,0x00,0x00,0x20,0x56,0x46,0x54,0x52,0x25,0x00
.org 0x3D0A
    .byte 0x00,0x4E,0x42,0x48,0x47,0x59,0x5E,0x00,0x00,0x00,0x4D,0x4A,0x55,0x26,0x2A,0x00
.org 0x3D1A
    .byte 0x00,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x00,0x00,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x00
.org 0x3D2A
    .byte 0x00,0x00,0x22,0x00,0x7B,0x2B,0x00,0x00,0x00,0x00,0x00,0x7D,0x00,0x7C,0x00,0x00
.org 0x3D3A
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3D4A
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3D5A
    LDI16 RP1,0x0006 ; ahn8_file.c:34      LDI16 RP1,6
.org 0x3D5E
    SUB16 RP3,RP1 ; ahn8_file.c:35      SUB16 RP3,RP1
.org 0x3D60
    LDI16 RP1,0xA000 ; ahn8_file.c:36      LDI16 RP1,0xA000
.org 0x3D64
    CMP16 RP3,RP1 ; ahn8_file.c:37      CMP16 RP3,RP1
.org 0x3D66
    BHS +3 ; ahn8_file.c:38      BHS +3
.org 0x3D68
    JMP 0x44DE ; ahn8_file.c:39      JMP __frame_fault
.org 0x3D6B
    LDI16 RP1,0x0006 ; ahn8_file.c:40      LDI16 RP1,6
.org 0x3D6F
    ADD16 RP3,RP1 ; ahn8_file.c:41      ADD16 RP3,RP1
.org 0x3D71
    RET ; ahn8_file.c:42      RET
.org 0x3D72
    LDI16 RP1,0x000C ; ahn8_file.c:46      LDI16 RP1,12
.org 0x3D76
    SUB16 RP3,RP1 ; ahn8_file.c:47      SUB16 RP3,RP1
.org 0x3D78
    LDI16 RP1,0xA000 ; ahn8_file.c:48      LDI16 RP1,0xA000
.org 0x3D7C
    CMP16 RP3,RP1 ; ahn8_file.c:49      CMP16 RP3,RP1
.org 0x3D7E
    BHS +3 ; ahn8_file.c:50      BHS +3
.org 0x3D80
    JMP 0x44DE ; ahn8_file.c:51      JMP __frame_fault
.org 0x3D83
    LDS16 RP0,[SP+4] ; ahn8_file.c:52      LDS16 RP0,[SP+4]
.org 0x3D86
    STXI16 [RP3+0],RP0 ; ahn8_file.c:53      STXI16 [RP3+0],RP0
.org 0x3D89
    LDS16 RP0,[SP+2] ; ahn8_file.c:54      LDS16 RP0,[SP+2]
.org 0x3D8C
    STXI16 [RP3+2],RP0 ; ahn8_file.c:55      STXI16 [RP3+2],RP0
.org 0x3D8F
    LD16 RP0,[0x88F2] ; ahn8_file.c:59      LD16 RP0,[g_mode_22]
.org 0x3D93
    OR R0,R1 ; ahn8_file.c:60      OR R0,R1
.org 0x3D95
    BEQ +15 ; ahn8_file.c:61      BEQ L_5
.org 0x3D97
    LDI16 RP0,0x0083 ; ahn8_file.c:63      LDI16 RP0,0x0083
.org 0x3D9B
    ST16 [0x88F4],RP0 ; ahn8_file.c:64      ST16 [g_last_24+0],RP0
.org 0x3D9F
    LDI16 RP0,0x0000 ; ahn8_file.c:65      LDI16 RP0,0x0000
.org 0x3DA3
    JMP 0x3F37 ; ahn8_file.c:66      JMP L_1
.org 0x3DA6
    LDI16 RP0,0x0082 ; ahn8_file.c:70      LDI16 RP0,0x0082
.org 0x3DAA
    ST16 [0x88F4],RP0 ; ahn8_file.c:71      ST16 [g_last_24+0],RP0
.org 0x3DAE
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:72      LDXI16 RP0,[RP3+2]
.org 0x3DB1
    LDI16 RP1,0x0001 ; ahn8_file.c:73      LDI16 RP1,0x0001
.org 0x3DB5
    CMP16 RP0,RP1 ; ahn8_file.c:74      CMP16 RP0,RP1
.org 0x3DB7
    BHI +30 ; ahn8_file.c:75      BHI L_10
.org 0x3DB9
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:77      LDXI16 RP0,[RP3+0]
.org 0x3DBC
    LDX R0,[RP0] ; ahn8_file.c:78      LDX R0,[RP0]
.org 0x3DBE
    LDI R1,0x00 ; ahn8_file.c:79      LDI R1,0
.org 0x3DC1
    OR R0,R1 ; ahn8_file.c:80      OR R0,R1
.org 0x3DC3
    LDI16 RP0,0x0000 ; ahn8_file.c:81      LDI16 RP0,0
.org 0x3DC7
    BNE +2 ; ahn8_file.c:82      BNE +2
.org 0x3DC9
    INC16 RP0 ; ahn8_file.c:83      INC16 RP0
.org 0x3DCB
    OR R0,R1 ; ahn8_file.c:84      OR R0,R1
.org 0x3DCD
    LDI16 RP0,0x0000 ; ahn8_file.c:85      LDI16 RP0,0
.org 0x3DD1
    BEQ +2 ; ahn8_file.c:86      BEQ +2
.org 0x3DD3
    INC16 RP0 ; ahn8_file.c:87      INC16 RP0
.org 0x3DD5
    JR +4 ; ahn8_file.c:88      JR L_11
.org 0x3DD7
    LDI16 RP0,0x0001 ; ahn8_file.c:90      LDI16 RP0,1
.org 0x3DDB
    OR R0,R1 ; ahn8_file.c:92      OR R0,R1
.org 0x3DDD
    BEQ +7 ; ahn8_file.c:93      BEQ L_8
.org 0x3DDF
    LDI16 RP0,0x0000 ; ahn8_file.c:95      LDI16 RP0,0x0000
.org 0x3DE3
    JMP 0x3F37 ; ahn8_file.c:96      JMP L_1
.org 0x3DE6
    CALL 0x463E ; ahn8_file.c:99      CALL c_61686E385F66735F6D6F756E74
.org 0x3DE9
    ST16 [0x88F4],RP0 ; ahn8_file.c:100      ST16 [g_last_24+0],RP0
.org 0x3DED
    LD16 RP0,[0x88F4] ; ahn8_file.c:101      LD16 RP0,[g_last_24]
.org 0x3DF1
    OR R0,R1 ; ahn8_file.c:102      OR R0,R1
.org 0x3DF3
    BEQ +7 ; ahn8_file.c:103      BEQ L_12
.org 0x3DF5
    LDI16 RP0,0x0000 ; ahn8_file.c:105      LDI16 RP0,0x0000
.org 0x3DF9
    JMP 0x3F37 ; ahn8_file.c:106      JMP L_1
.org 0x3DFC
    LDI16 RP0,0x0000 ; ahn8_file.c:109      LDI16 RP0,0x0000
.org 0x3E00
    MOV16 RP2,RP0 ; ahn8_file.c:110      MOV16 RP2,RP0
.org 0x3E02
    LDI16 RP0,0x0008 ; ahn8_file.c:111      LDI16 RP0,8
.org 0x3E06
    ADD16 RP0,RP3 ; ahn8_file.c:112      ADD16 RP0,RP3
.org 0x3E08
    STX16 [RP0],RP2 ; ahn8_file.c:113      STX16 [RP0],RP2
.org 0x3E0A
    LDI16 RP1,0x0000 ; ahn8_file.c:114      LDI16 RP1,0
.org 0x3E0E
    TEST R5,R5 ; ahn8_file.c:115      TEST R5,R5
.org 0x3E10
    BPL +4 ; ahn8_file.c:116      BPL +4
.org 0x3E12
    LDI16 RP1,0xFFFF ; ahn8_file.c:117      LDI16 RP1,65535
.org 0x3E16
    STXI16 [RP0+2],RP1 ; ahn8_file.c:118      STXI16 [RP0+2],RP1
.org 0x3E19
    LDI16 RP1,0x88F8 ; ahn8_file.c:119      LDI16 RP1,g_pos_28+0
.org 0x3E1D
    CALL 0x44E1 ; ahn8_file.c:120      CALL __os_copy4
.org 0x3E20
    LDI16 RP0,0x0000 ; ahn8_file.c:121      LDI16 RP0,0x0000
.org 0x3E24
    ST16 [0x88F6],RP0 ; ahn8_file.c:122      ST16 [g_len_26+0],RP0
.org 0x3E28
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:124      LDXI16 RP0,[RP3+2]
.org 0x3E2B
    OR R0,R1 ; ahn8_file.c:125      OR R0,R1
.org 0x3E2D
    BNE +70 ; ahn8_file.c:126      BNE L_14
.org 0x3E2F
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:129      LDXI16 RP0,[RP3+0]
.org 0x3E32
    PUSH16 RP0 ; ahn8_file.c:130      PUSH16 RP0
.org 0x3E34
    CALL 0x4344 ; ahn8_file.c:131      CALL fn_find_99
.org 0x3E37
    ADJSP +2 ; ahn8_file.c:132      ADJSP +2
.org 0x3E39
    ST16 [0x88F4],RP0 ; ahn8_file.c:133      ST16 [g_last_24+0],RP0
.org 0x3E3D
    LD16 RP0,[0x88F4] ; ahn8_file.c:134      LD16 RP0,[g_last_24]
.org 0x3E41
    OR R0,R1 ; ahn8_file.c:135      OR R0,R1
.org 0x3E43
    BEQ +7 ; ahn8_file.c:136      BEQ L_17
.org 0x3E45
    LDI16 RP0,0x0000 ; ahn8_file.c:138      LDI16 RP0,0x0000
.org 0x3E49
    JMP 0x3F37 ; ahn8_file.c:139      JMP L_1
.org 0x3E4C
    LDI16 RP0,0x88DC ; ahn8_file.c:142      LDI16 RP0,g_entry_0
.org 0x3E50
    PUSH16 RP0 ; ahn8_file.c:143      PUSH16 RP0
.org 0x3E52
    CALL 0x51C9 ; ahn8_file.c:144      CALL c_61686E385F66735F6F70656E
.org 0x3E55
    ADJSP +2 ; ahn8_file.c:145      ADJSP +2
.org 0x3E57
    ST16 [0x88F4],RP0 ; ahn8_file.c:146      ST16 [g_last_24+0],RP0
.org 0x3E5B
    LD16 RP0,[0x88F4] ; ahn8_file.c:147      LD16 RP0,[g_last_24]
.org 0x3E5F
    OR R0,R1 ; ahn8_file.c:148      OR R0,R1
.org 0x3E61
    BEQ +7 ; ahn8_file.c:149      BEQ L_19
.org 0x3E63
    LDI16 RP0,0x0000 ; ahn8_file.c:151      LDI16 RP0,0x0000
.org 0x3E67
    JMP 0x3F37 ; ahn8_file.c:152      JMP L_1
.org 0x3E6A
    LDI16 RP0,0x0001 ; ahn8_file.c:154      LDI16 RP0,0x0001
.org 0x3E6E
    ST16 [0x88F2],RP0 ; ahn8_file.c:155      ST16 [g_mode_22+0],RP0
.org 0x3E72
    JMP 0x3F2D ; ahn8_file.c:157      JMP L_15
.org 0x3E75
    LDI16 RP0,0x0000 ; ahn8_file.c:160      LDI16 RP0,0x0000
.org 0x3E79
    STXI16 [RP3+4],RP0 ; ahn8_file.c:161      STXI16 [RP3+4],RP0
.org 0x3E7C
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:163      LDXI16 RP0,[RP3+0]
.org 0x3E7F
    LDX R0,[RP0] ; ahn8_file.c:164      LDX R0,[RP0]
.org 0x3E81
    LDI R1,0x00 ; ahn8_file.c:165      LDI R1,0
.org 0x3E84
    OR R0,R1 ; ahn8_file.c:166      OR R0,R1
.org 0x3E86
    BNE +3 ; ahn8_file.c:167      BNE +3
.org 0x3E88
    JMP 0x3F0F ; ahn8_file.c:168      JMP L_25
.org 0x3E8B
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:169      LDXI16 RP0,[RP3+4]
.org 0x3E8E
    LDI16 RP1,0x000C ; ahn8_file.c:170      LDI16 RP1,0x000C
.org 0x3E92
    CMP16 RP0,RP1 ; ahn8_file.c:171      CMP16 RP0,RP1
.org 0x3E94
    BEQ +36 ; ahn8_file.c:172      BEQ L_29
.org 0x3E96
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:174      LDXI16 RP0,[RP3+0]
.org 0x3E99
    LDX R0,[RP0] ; ahn8_file.c:175      LDX R0,[RP0]
.org 0x3E9B
    LDI R1,0x00 ; ahn8_file.c:176      LDI R1,0
.org 0x3E9E
    LDI16 RP1,0x002F ; ahn8_file.c:177      LDI16 RP1,0x002F
.org 0x3EA2
    CMP16 RP0,RP1 ; ahn8_file.c:178      CMP16 RP0,RP1
.org 0x3EA4
    LDI16 RP0,0x0001 ; ahn8_file.c:179      LDI16 RP0,1
.org 0x3EA8
    BEQ +4 ; ahn8_file.c:180      BEQ +4
.org 0x3EAA
    LDI16 RP0,0x0000 ; ahn8_file.c:181      LDI16 RP0,0
.org 0x3EAE
    OR R0,R1 ; ahn8_file.c:182      OR R0,R1
.org 0x3EB0
    LDI16 RP0,0x0000 ; ahn8_file.c:183      LDI16 RP0,0
.org 0x3EB4
    BEQ +2 ; ahn8_file.c:184      BEQ +2
.org 0x3EB6
    INC16 RP0 ; ahn8_file.c:185      INC16 RP0
.org 0x3EB8
    JR +4 ; ahn8_file.c:186      JR L_30
.org 0x3EBA
    LDI16 RP0,0x0001 ; ahn8_file.c:188      LDI16 RP0,1
.org 0x3EBE
    OR R0,R1 ; ahn8_file.c:190      OR R0,R1
.org 0x3EC0
    BEQ +14 ; ahn8_file.c:191      BEQ L_27
.org 0x3EC2
    LDI16 RP0,0x0082 ; ahn8_file.c:193      LDI16 RP0,0x0082
.org 0x3EC6
    ST16 [0x88F4],RP0 ; ahn8_file.c:194      ST16 [g_last_24+0],RP0
.org 0x3ECA
    LDI16 RP0,0x0000 ; ahn8_file.c:195      LDI16 RP0,0x0000
.org 0x3ECE
    JR +103 ; ahn8_file.c:196      JR L_1
.org 0x3ED0
    LDI16 RP0,0x88FC ; ahn8_file.c:199      LDI16 RP0,g_filename_32
.org 0x3ED4
    PUSH16 RP0 ; ahn8_file.c:200      PUSH16 RP0
.org 0x3ED6
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:201      LDXI16 RP0,[RP3+4]
.org 0x3ED9
    MOV16 RP2,RP0 ; ahn8_file.c:202      MOV16 RP2,RP0
.org 0x3EDB
    INC16 RP0 ; ahn8_file.c:203      INC16 RP0
.org 0x3EDD
    STXI16 [RP3+4],RP0 ; ahn8_file.c:204      STXI16 [RP3+4],RP0
.org 0x3EE0
    MOV16 RP0,RP2 ; ahn8_file.c:205      MOV16 RP0,RP2
.org 0x3EE2
    MOV16 RP1,RP0 ; ahn8_file.c:206      MOV16 RP1,RP0
.org 0x3EE4
    POP16 RP0 ; ahn8_file.c:207      POP16 RP0
.org 0x3EE6
    ADD16 RP0,RP1 ; ahn8_file.c:208      ADD16 RP0,RP1
.org 0x3EE8
    PUSH16 RP0 ; ahn8_file.c:209      PUSH16 RP0
.org 0x3EEA
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:210      LDXI16 RP0,[RP3+0]
.org 0x3EED
    MOV16 RP2,RP0 ; ahn8_file.c:211      MOV16 RP2,RP0
.org 0x3EEF
    INC16 RP0 ; ahn8_file.c:212      INC16 RP0
.org 0x3EF1
    STXI16 [RP3+0],RP0 ; ahn8_file.c:213      STXI16 [RP3+0],RP0
.org 0x3EF4
    MOV16 RP0,RP2 ; ahn8_file.c:214      MOV16 RP0,RP2
.org 0x3EF6
    LDX R0,[RP0] ; ahn8_file.c:215      LDX R0,[RP0]
.org 0x3EF8
    LDI R1,0x00 ; ahn8_file.c:216      LDI R1,0
.org 0x3EFB
    PUSH16 RP0 ; ahn8_file.c:217      PUSH16 RP0
.org 0x3EFD
    CALL 0x45FD ; ahn8_file.c:218      CALL c_746F7570706572
.org 0x3F00
    ADJSP +2 ; ahn8_file.c:219      ADJSP +2
.org 0x3F02
    LDI R1,0x00 ; ahn8_file.c:220      LDI R1,0
.org 0x3F05
    LDI R1,0x00 ; ahn8_file.c:221      LDI R1,0
.org 0x3F08
    POP16 RP1 ; ahn8_file.c:222      POP16 RP1
.org 0x3F0A
    STX [RP1],R0 ; ahn8_file.c:223      STX [RP1],R0
.org 0x3F0C
    JMP 0x3E7C ; ahn8_file.c:226      JMP L_23
.org 0x3F0F
    LDI16 RP0,0x88FC ; ahn8_file.c:229      LDI16 RP0,g_filename_32
.org 0x3F13
    LDXI16 RP1,[RP3+4] ; ahn8_file.c:230      LDXI16 RP1,[RP3+4]
.org 0x3F16
    ADD16 RP0,RP1 ; ahn8_file.c:231      ADD16 RP0,RP1
.org 0x3F18
    PUSH16 RP0 ; ahn8_file.c:232      PUSH16 RP0
.org 0x3F1A
    LDI16 RP0,0x0000 ; ahn8_file.c:233      LDI16 RP0,0x0000
.org 0x3F1E
    LDI R1,0x00 ; ahn8_file.c:234      LDI R1,0
.org 0x3F21
    POP16 RP1 ; ahn8_file.c:235      POP16 RP1
.org 0x3F23
    STX [RP1],R0 ; ahn8_file.c:236      STX [RP1],R0
.org 0x3F25
    LDI16 RP0,0x0002 ; ahn8_file.c:238      LDI16 RP0,0x0002
.org 0x3F29
    ST16 [0x88F2],RP0 ; ahn8_file.c:239      ST16 [g_mode_22+0],RP0
.org 0x3F2D
    LDI16 RP0,0x0001 ; ahn8_file.c:243      LDI16 RP0,0x0001
.org 0x3F31
    JR +4 ; ahn8_file.c:244      JR L_1
.org 0x3F33
    LDI16 RP0,0x0000 ; ahn8_file.c:246      LDI16 RP0,0
.org 0x3F37
    LDI16 RP1,0x000C ; ahn8_file.c:248      LDI16 RP1,12
.org 0x3F3B
    ADD16 RP3,RP1 ; ahn8_file.c:249      ADD16 RP3,RP1
.org 0x3F3D
    RET ; ahn8_file.c:250      RET
.org 0x3F3E
    LDI16 RP1,0x0010 ; ahn8_file.c:254      LDI16 RP1,16
.org 0x3F42
    SUB16 RP3,RP1 ; ahn8_file.c:255      SUB16 RP3,RP1
.org 0x3F44
    LDI16 RP1,0xA000 ; ahn8_file.c:256      LDI16 RP1,0xA000
.org 0x3F48
    CMP16 RP3,RP1 ; ahn8_file.c:257      CMP16 RP3,RP1
.org 0x3F4A
    BHS +3 ; ahn8_file.c:258      BHS +3
.org 0x3F4C
    JMP 0x44DE ; ahn8_file.c:259      JMP __frame_fault
.org 0x3F4F
    LDS16 RP0,[SP+8] ; ahn8_file.c:260      LDS16 RP0,[SP+8]
.org 0x3F52
    STXI16 [RP3+0],RP0 ; ahn8_file.c:261      STXI16 [RP3+0],RP0
.org 0x3F55
    LDS16 RP0,[SP+6] ; ahn8_file.c:262      LDS16 RP0,[SP+6]
.org 0x3F58
    STXI16 [RP3+2],RP0 ; ahn8_file.c:263      STXI16 [RP3+2],RP0
.org 0x3F5B
    LDS16 RP0,[SP+4] ; ahn8_file.c:264      LDS16 RP0,[SP+4]
.org 0x3F5E
    STXI16 [RP3+4],RP0 ; ahn8_file.c:265      STXI16 [RP3+4],RP0
.org 0x3F61
    LDS16 RP0,[SP+2] ; ahn8_file.c:266      LDS16 RP0,[SP+2]
.org 0x3F64
    STXI16 [RP3+6],RP0 ; ahn8_file.c:267      STXI16 [RP3+6],RP0
.org 0x3F67
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:270      LDXI16 RP0,[RP3+6]
.org 0x3F6A
    PUSH16 RP0 ; ahn8_file.c:271      PUSH16 RP0
.org 0x3F6C
    LDI16 RP0,0x0000 ; ahn8_file.c:272      LDI16 RP0,0x0000
.org 0x3F70
    POP16 RP1 ; ahn8_file.c:273      POP16 RP1
.org 0x3F72
    STX16 [RP1],RP0 ; ahn8_file.c:274      STX16 [RP1],RP0
.org 0x3F74
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:275      LDXI16 RP0,[RP3+0]
.org 0x3F77
    LDI16 RP1,0x0001 ; ahn8_file.c:276      LDI16 RP1,0x0001
.org 0x3F7B
    CMP16 RP0,RP1 ; ahn8_file.c:277      CMP16 RP0,RP1
.org 0x3F7D
    BNE +32 ; ahn8_file.c:278      BNE L_37
.org 0x3F7F
    LD16 RP0,[0x88F2] ; ahn8_file.c:280      LD16 RP0,[g_mode_22]
.org 0x3F83
    LDI16 RP1,0x0001 ; ahn8_file.c:281      LDI16 RP1,0x0001
.org 0x3F87
    CMP16 RP0,RP1 ; ahn8_file.c:282      CMP16 RP0,RP1
.org 0x3F89
    LDI16 RP0,0x0001 ; ahn8_file.c:283      LDI16 RP0,1
.org 0x3F8D
    BNE +4 ; ahn8_file.c:284      BNE +4
.org 0x3F8F
    LDI16 RP0,0x0000 ; ahn8_file.c:285      LDI16 RP0,0
.org 0x3F93
    OR R0,R1 ; ahn8_file.c:286      OR R0,R1
.org 0x3F95
    LDI16 RP0,0x0000 ; ahn8_file.c:287      LDI16 RP0,0
.org 0x3F99
    BEQ +2 ; ahn8_file.c:288      BEQ +2
.org 0x3F9B
    INC16 RP0 ; ahn8_file.c:289      INC16 RP0
.org 0x3F9D
    JR +4 ; ahn8_file.c:290      JR L_38
.org 0x3F9F
    LDI16 RP0,0x0001 ; ahn8_file.c:292      LDI16 RP0,1
.org 0x3FA3
    OR R0,R1 ; ahn8_file.c:294      OR R0,R1
.org 0x3FA5
    BEQ +10 ; ahn8_file.c:295      BEQ L_35
.org 0x3FA7
    LDI16 RP0,0x0103 ; ahn8_file.c:297      LDI16 RP0,0x0103
.org 0x3FAB
    ST16 [0x88F4],RP0 ; ahn8_file.c:298      ST16 [g_last_24+0],RP0
.org 0x3FAF
    JR +110 ; ahn8_file.c:299      JR L_32
.org 0x3FB1
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:302      LDXI16 RP0,[RP3+2]
.org 0x3FB4
    PUSH16 RP0 ; ahn8_file.c:303      PUSH16 RP0
.org 0x3FB6
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:304      LDXI16 RP0,[RP3+4]
.org 0x3FB9
    PUSH16 RP0 ; ahn8_file.c:305      PUSH16 RP0
.org 0x3FBB
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:306      LDXI16 RP0,[RP3+6]
.org 0x3FBE
    PUSH16 RP0 ; ahn8_file.c:307      PUSH16 RP0
.org 0x3FC0
    CALL 0x52BE ; ahn8_file.c:308      CALL c_61686E385F66735F72656164
.org 0x3FC3
    ADJSP +6 ; ahn8_file.c:309      ADJSP +6
.org 0x3FC5
    ST16 [0x88F4],RP0 ; ahn8_file.c:310      ST16 [g_last_24+0],RP0
.org 0x3FC9
    LDI16 RP0,0x88F8 ; ahn8_file.c:311      LDI16 RP0,g_pos_28
.org 0x3FCD
    LDI16 RP1,0x0008 ; ahn8_file.c:312      LDI16 RP1,8
.org 0x3FD1
    ADD16 RP1,RP3 ; ahn8_file.c:313      ADD16 RP1,RP3
.org 0x3FD3
    CALL 0x44E1 ; ahn8_file.c:314      CALL __os_copy4
.org 0x3FD6
    MOV16 RP0,RP1 ; ahn8_file.c:315      MOV16 RP0,RP1
.org 0x3FD8
    PUSH16 RP0 ; ahn8_file.c:316      PUSH16 RP0
.org 0x3FDA
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:317      LDXI16 RP0,[RP3+6]
.org 0x3FDD
    LDX16 RP0,[RP0] ; ahn8_file.c:318      LDX16 RP0,[RP0]
.org 0x3FDF
    MOV16 RP2,RP0 ; ahn8_file.c:319      MOV16 RP2,RP0
.org 0x3FE1
    LDI16 RP0,0x000C ; ahn8_file.c:320      LDI16 RP0,12
.org 0x3FE5
    ADD16 RP0,RP3 ; ahn8_file.c:321      ADD16 RP0,RP3
.org 0x3FE7
    STX16 [RP0],RP2 ; ahn8_file.c:322      STX16 [RP0],RP2
.org 0x3FE9
    LDI16 RP1,0x0000 ; ahn8_file.c:323      LDI16 RP1,0
.org 0x3FED
    STXI16 [RP0+2],RP1 ; ahn8_file.c:324      STXI16 [RP0+2],RP1
.org 0x3FF0
    MOV16 RP1,RP0 ; ahn8_file.c:325      MOV16 RP1,RP0
.org 0x3FF2
    POP16 RP0 ; ahn8_file.c:326      POP16 RP0
.org 0x3FF4
    PUSH16 RP3 ; ahn8_file.c:327      PUSH16 RP3
.org 0x3FF6
    LDXI16 RP2,[RP0+0] ; ahn8_file.c:328      LDXI16 RP2,[RP0+0]
.org 0x3FF9
    LDXI16 RP3,[RP1+0] ; ahn8_file.c:329      LDXI16 RP3,[RP1+0]
.org 0x3FFC
    ADD16 RP2,RP3 ; ahn8_file.c:330      ADD16 RP2,RP3
.org 0x3FFE
    STXI16 [RP0+0],RP2 ; ahn8_file.c:331      STXI16 [RP0+0],RP2
.org 0x4001
    LDXI16 RP2,[RP0+2] ; ahn8_file.c:332      LDXI16 RP2,[RP0+2]
.org 0x4004
    LDXI16 RP3,[RP1+2] ; ahn8_file.c:333      LDXI16 RP3,[RP1+2]
.org 0x4007
    ADC16 RP2,RP3 ; ahn8_file.c:334      ADC16 RP2,RP3
.org 0x4009
    STXI16 [RP0+2],RP2 ; ahn8_file.c:335      STXI16 [RP0+2],RP2
.org 0x400C
    POP16 RP3 ; ahn8_file.c:336      POP16 RP3
.org 0x400E
    LDI16 RP1,0x88F8 ; ahn8_file.c:337      LDI16 RP1,g_pos_28+0
.org 0x4012
    CALL 0x44E1 ; ahn8_file.c:338      CALL __os_copy4
.org 0x4015
    LD16 RP0,[0x88F4] ; ahn8_file.c:339      LD16 RP0,[g_last_24]
.org 0x4019
    JR +4 ; ahn8_file.c:340      JR L_32
.org 0x401B
    LDI16 RP0,0x0000 ; ahn8_file.c:342      LDI16 RP0,0
.org 0x401F
    LDI16 RP1,0x0010 ; ahn8_file.c:344      LDI16 RP1,16
.org 0x4023
    ADD16 RP3,RP1 ; ahn8_file.c:345      ADD16 RP3,RP1
.org 0x4025
    RET ; ahn8_file.c:346      RET
.org 0x4026
    LDI16 RP1,0x00A2 ; ahn8_file.c:350      LDI16 RP1,162
.org 0x402A
    SUB16 RP3,RP1 ; ahn8_file.c:351      SUB16 RP3,RP1
.org 0x402C
    LDI16 RP1,0xA000 ; ahn8_file.c:352      LDI16 RP1,0xA000
.org 0x4030
    CMP16 RP3,RP1 ; ahn8_file.c:353      CMP16 RP3,RP1
.org 0x4032
    BHS +3 ; ahn8_file.c:354      BHS +3
.org 0x4034
    JMP 0x44DE ; ahn8_file.c:355      JMP __frame_fault
.org 0x4037
    LDS16 RP0,[SP+6] ; ahn8_file.c:356      LDS16 RP0,[SP+6]
.org 0x403A
    STXI16 [RP3+0],RP0 ; ahn8_file.c:357      STXI16 [RP3+0],RP0
.org 0x403D
    LDS16 RP0,[SP+4] ; ahn8_file.c:358      LDS16 RP0,[SP+4]
.org 0x4040
    STXI16 [RP3+2],RP0 ; ahn8_file.c:359      STXI16 [RP3+2],RP0
.org 0x4043
    LDS16 RP0,[SP+2] ; ahn8_file.c:360      LDS16 RP0,[SP+2]
.org 0x4046
    STXI16 [RP3+4],RP0 ; ahn8_file.c:361      STXI16 [RP3+4],RP0
.org 0x4049
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:373      LDXI16 RP0,[RP3+0]
.org 0x404C
    LDI16 RP1,0x0001 ; ahn8_file.c:374      LDI16 RP1,0x0001
.org 0x4050
    CMP16 RP0,RP1 ; ahn8_file.c:375      CMP16 RP0,RP1
.org 0x4052
    BNE +32 ; ahn8_file.c:376      BNE L_53
.org 0x4054
    LD16 RP0,[0x88F2] ; ahn8_file.c:378      LD16 RP0,[g_mode_22]
.org 0x4058
    LDI16 RP1,0x0002 ; ahn8_file.c:379      LDI16 RP1,0x0002
.org 0x405C
    CMP16 RP0,RP1 ; ahn8_file.c:380      CMP16 RP0,RP1
.org 0x405E
    LDI16 RP0,0x0001 ; ahn8_file.c:381      LDI16 RP0,1
.org 0x4062
    BNE +4 ; ahn8_file.c:382      BNE +4
.org 0x4064
    LDI16 RP0,0x0000 ; ahn8_file.c:383      LDI16 RP0,0
.org 0x4068
    OR R0,R1 ; ahn8_file.c:384      OR R0,R1
.org 0x406A
    LDI16 RP0,0x0000 ; ahn8_file.c:385      LDI16 RP0,0
.org 0x406E
    BEQ +2 ; ahn8_file.c:386      BEQ +2
.org 0x4070
    INC16 RP0 ; ahn8_file.c:387      INC16 RP0
.org 0x4072
    JR +4 ; ahn8_file.c:388      JR L_54
.org 0x4074
    LDI16 RP0,0x0001 ; ahn8_file.c:390      LDI16 RP0,1
.org 0x4078
    OR R0,R1 ; ahn8_file.c:392      OR R0,R1
.org 0x407A
    BEQ +11 ; ahn8_file.c:393      BEQ L_51
.org 0x407C
    LDI16 RP0,0x0103 ; ahn8_file.c:395      LDI16 RP0,0x0103
.org 0x4080
    ST16 [0x88F4],RP0 ; ahn8_file.c:396      ST16 [g_last_24+0],RP0
.org 0x4084
    JMP 0x42A8 ; ahn8_file.c:397      JMP L_39
.org 0x4087
    LDI16 RP0,0x88F8 ; ahn8_file.c:400      LDI16 RP0,g_pos_28
.org 0x408B
    LDI16 RP1,0x0096 ; ahn8_file.c:401      LDI16 RP1,150
.org 0x408F
    ADD16 RP1,RP3 ; ahn8_file.c:402      ADD16 RP1,RP3
.org 0x4091
    CALL 0x44E1 ; ahn8_file.c:403      CALL __os_copy4
.org 0x4094
    MOV16 RP0,RP1 ; ahn8_file.c:404      MOV16 RP0,RP1
.org 0x4096
    PUSH16 RP0 ; ahn8_file.c:405      PUSH16 RP0
.org 0x4098
    LDI16 RP0,0x4000 ; ahn8_file.c:406      LDI16 RP0,0x4000
.org 0x409C
    MOV16 RP2,RP0 ; ahn8_file.c:407      MOV16 RP2,RP0
.org 0x409E
    LDI16 RP0,0x009A ; ahn8_file.c:408      LDI16 RP0,154
.org 0x40A2
    ADD16 RP0,RP3 ; ahn8_file.c:409      ADD16 RP0,RP3
.org 0x40A4
    STX16 [RP0],RP2 ; ahn8_file.c:410      STX16 [RP0],RP2
.org 0x40A6
    LDI16 RP1,0x0000 ; ahn8_file.c:411      LDI16 RP1,0
.org 0x40AA
    STXI16 [RP0+2],RP1 ; ahn8_file.c:412      STXI16 [RP0+2],RP1
.org 0x40AD
    MOV16 RP1,RP0 ; ahn8_file.c:413      MOV16 RP1,RP0
.org 0x40AF
    POP16 RP0 ; ahn8_file.c:414      POP16 RP0
.org 0x40B1
    PUSH16 RP3 ; ahn8_file.c:415      PUSH16 RP3
.org 0x40B3
    LDXI16 RP2,[RP0+2] ; ahn8_file.c:416      LDXI16 RP2,[RP0+2]
.org 0x40B6
    LDXI16 RP3,[RP1+2] ; ahn8_file.c:417      LDXI16 RP3,[RP1+2]
.org 0x40B9
    CMP16 RP2,RP3 ; ahn8_file.c:418      CMP16 RP2,RP3
.org 0x40BB
    BLO +16 ; ahn8_file.c:419      BLO L_59
.org 0x40BD
    BNE +20 ; ahn8_file.c:420      BNE L_60
.org 0x40BF
    LDXI16 RP2,[RP0+0] ; ahn8_file.c:421      LDXI16 RP2,[RP0+0]
.org 0x40C2
    LDXI16 RP3,[RP1+0] ; ahn8_file.c:422      LDXI16 RP3,[RP1+0]
.org 0x40C5
    CMP16 RP2,RP3 ; ahn8_file.c:423      CMP16 RP2,RP3
.org 0x40C7
    BLO +4 ; ahn8_file.c:424      BLO L_59
.org 0x40C9
    BNE +8 ; ahn8_file.c:425      BNE L_60
.org 0x40CB
    JR +12 ; ahn8_file.c:426      JR L_61
.org 0x40CD
    LDI16 RP0,0x0000 ; ahn8_file.c:428      LDI16 RP0,0
.org 0x40D1
    JR +10 ; ahn8_file.c:429      JR L_62
.org 0x40D3
    LDI16 RP0,0x0001 ; ahn8_file.c:431      LDI16 RP0,1
.org 0x40D7
    JR +4 ; ahn8_file.c:432      JR L_62
.org 0x40D9
    LDI16 RP0,0x0000 ; ahn8_file.c:434      LDI16 RP0,0
.org 0x40DD
    POP16 RP3 ; ahn8_file.c:436      POP16 RP3
.org 0x40DF
    OR R0,R1 ; ahn8_file.c:437      OR R0,R1
.org 0x40E1
    BNE +62 ; ahn8_file.c:438      BNE L_57
.org 0x40E3
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:440      LDXI16 RP0,[RP3+4]
.org 0x40E6
    PUSH16 RP0 ; ahn8_file.c:441      PUSH16 RP0
.org 0x40E8
    LDI16 RP0,0x4000 ; ahn8_file.c:442      LDI16 RP0,0x4000
.org 0x40EC
    PUSH16 RP0 ; ahn8_file.c:443      PUSH16 RP0
.org 0x40EE
    LDI16 RP0,0x88F8 ; ahn8_file.c:444      LDI16 RP0,g_pos_28
.org 0x40F2
    LDI16 RP1,0x009E ; ahn8_file.c:445      LDI16 RP1,158
.org 0x40F6
    ADD16 RP1,RP3 ; ahn8_file.c:446      ADD16 RP1,RP3
.org 0x40F8
    CALL 0x44E1 ; ahn8_file.c:447      CALL __os_copy4
.org 0x40FB
    MOV16 RP0,RP1 ; ahn8_file.c:448      MOV16 RP0,RP1
.org 0x40FD
    LDX16 RP0,[RP0] ; ahn8_file.c:449      LDX16 RP0,[RP0]
.org 0x40FF
    MOV16 RP1,RP0 ; ahn8_file.c:450      MOV16 RP1,RP0
.org 0x4101
    POP16 RP0 ; ahn8_file.c:451      POP16 RP0
.org 0x4103
    SUB16 RP0,RP1 ; ahn8_file.c:452      SUB16 RP0,RP1
.org 0x4105
    MOV16 RP1,RP0 ; ahn8_file.c:453      MOV16 RP1,RP0
.org 0x4107
    POP16 RP0 ; ahn8_file.c:454      POP16 RP0
.org 0x4109
    CMP16 RP0,RP1 ; ahn8_file.c:455      CMP16 RP0,RP1
.org 0x410B
    LDI16 RP0,0x0001 ; ahn8_file.c:456      LDI16 RP0,1
.org 0x410F
    BHI +4 ; ahn8_file.c:457      BHI +4
.org 0x4111
    LDI16 RP0,0x0000 ; ahn8_file.c:458      LDI16 RP0,0
.org 0x4115
    OR R0,R1 ; ahn8_file.c:459      OR R0,R1
.org 0x4117
    LDI16 RP0,0x0000 ; ahn8_file.c:460      LDI16 RP0,0
.org 0x411B
    BEQ +2 ; ahn8_file.c:461      BEQ +2
.org 0x411D
    INC16 RP0 ; ahn8_file.c:462      INC16 RP0
.org 0x411F
    JR +4 ; ahn8_file.c:463      JR L_58
.org 0x4121
    LDI16 RP0,0x0001 ; ahn8_file.c:465      LDI16 RP0,1
.org 0x4125
    OR R0,R1 ; ahn8_file.c:467      OR R0,R1
.org 0x4127
    BEQ +11 ; ahn8_file.c:468      BEQ L_55
.org 0x4129
    LDI16 RP0,0x0104 ; ahn8_file.c:470      LDI16 RP0,0x0104
.org 0x412D
    ST16 [0x88F4],RP0 ; ahn8_file.c:471      ST16 [g_last_24+0],RP0
.org 0x4131
    JMP 0x42A8 ; ahn8_file.c:472      JMP L_39
.org 0x4134
    LDI16 RP0,0x88F8 ; ahn8_file.c:475      LDI16 RP0,g_pos_28
.org 0x4138
    LDI16 RP1,0x0096 ; ahn8_file.c:476      LDI16 RP1,150
.org 0x413C
    ADD16 RP1,RP3 ; ahn8_file.c:477      ADD16 RP1,RP3
.org 0x413E
    CALL 0x44E1 ; ahn8_file.c:478      CALL __os_copy4
.org 0x4141
    MOV16 RP0,RP1 ; ahn8_file.c:479      MOV16 RP0,RP1
.org 0x4143
    LDX16 RP0,[RP0] ; ahn8_file.c:480      LDX16 RP0,[RP0]
.org 0x4145
    LDXI16 RP1,[RP3+4] ; ahn8_file.c:481      LDXI16 RP1,[RP3+4]
.org 0x4148
    ADD16 RP0,RP1 ; ahn8_file.c:482      ADD16 RP0,RP1
.org 0x414A
    STXI16 [RP3+6],RP0 ; ahn8_file.c:483      STXI16 [RP3+6],RP0
.org 0x414D
    LDI16 RP0,0x88F8 ; ahn8_file.c:484      LDI16 RP0,g_pos_28
.org 0x4151
    LDI16 RP1,0x0096 ; ahn8_file.c:485      LDI16 RP1,150
.org 0x4155
    ADD16 RP1,RP3 ; ahn8_file.c:486      ADD16 RP1,RP3
.org 0x4157
    CALL 0x44E1 ; ahn8_file.c:487      CALL __os_copy4
.org 0x415A
    MOV16 RP0,RP1 ; ahn8_file.c:488      MOV16 RP0,RP1
.org 0x415C
    LDX16 RP0,[RP0] ; ahn8_file.c:489      LDX16 RP0,[RP0]
.org 0x415E
    STXI16 [RP3+10],RP0 ; ahn8_file.c:490      STXI16 [RP3+10],RP0
.org 0x4161
    CALL 0x0FB2 ; ahn8_file.c:491      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x4164
    STXI16 [RP3+8],RP0 ; ahn8_file.c:492      STXI16 [RP3+8],RP0
.org 0x4167
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:495      LDXI16 RP0,[RP3+4]
.org 0x416A
    OR R0,R1 ; ahn8_file.c:496      OR R0,R1
.org 0x416C
    BNE +3 ; ahn8_file.c:497      BNE +3
.org 0x416E
    JMP 0x426D ; ahn8_file.c:498      JMP L_66
.org 0x4171
    LDI16 RP0,0x0008 ; ahn8_file.c:500      LDI16 RP0,0x0008
.org 0x4175
    PUSH16 RP0 ; ahn8_file.c:501      PUSH16 RP0
.org 0x4177
    LDXI16 RP0,[RP3+10] ; ahn8_file.c:502      LDXI16 RP0,[RP3+10]
.org 0x417A
    MOV R0,R1 ; ahn8_file.c:503      MOV R0,R1
.org 0x417C
    LDI R1,0x00 ; ahn8_file.c:504      LDI R1,0
.org 0x417F
    LDI R2,0x04 ; ahn8_file.c:505      LDI R2,4
.org 0x4182
    SHR R1 ; ahn8_file.c:507      SHR R1
.org 0x4184
    RCR R0 ; ahn8_file.c:508      RCR R0
.org 0x4186
    DEC R2 ; ahn8_file.c:509      DEC R2
.org 0x4188
    BNE -8 ; ahn8_file.c:510      BNE L_68
.org 0x418A
    MOV16 RP1,RP0 ; ahn8_file.c:511      MOV16 RP1,RP0
.org 0x418C
    POP16 RP0 ; ahn8_file.c:512      POP16 RP0
.org 0x418E
    ADD16 RP0,RP1 ; ahn8_file.c:513      ADD16 RP0,RP1
.org 0x4190
    STXI16 [RP3+14],RP0 ; ahn8_file.c:514      STXI16 [RP3+14],RP0
.org 0x4193
    LDXI16 RP0,[RP3+10] ; ahn8_file.c:515      LDXI16 RP0,[RP3+10]
.org 0x4196
    ANDI R1,0x0F ; ahn8_file.c:516      ANDI R1,15
.org 0x4199
    STXI16 [RP3+16],RP0 ; ahn8_file.c:517      STXI16 [RP3+16],RP0
.org 0x419C
    LDI16 RP0,0x1000 ; ahn8_file.c:519      LDI16 RP0,0x1000
.org 0x41A0
    LDXI16 RP1,[RP3+16] ; ahn8_file.c:520      LDXI16 RP1,[RP3+16]
.org 0x41A3
    SUB16 RP0,RP1 ; ahn8_file.c:521      SUB16 RP0,RP1
.org 0x41A5
    STXI16 [RP3+12],RP0 ; ahn8_file.c:522      STXI16 [RP3+12],RP0
.org 0x41A8
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:523      LDXI16 RP0,[RP3+12]
.org 0x41AB
    LDI16 RP1,0x0080 ; ahn8_file.c:524      LDI16 RP1,0x0080
.org 0x41AF
    CMP16 RP0,RP1 ; ahn8_file.c:525      CMP16 RP0,RP1
.org 0x41B1
    BLS +7 ; ahn8_file.c:526      BLS L_69
.org 0x41B3
    LDI16 RP0,0x0080 ; ahn8_file.c:528      LDI16 RP0,0x0080
.org 0x41B7
    STXI16 [RP3+12],RP0 ; ahn8_file.c:529      STXI16 [RP3+12],RP0
.org 0x41BA
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:531      LDXI16 RP0,[RP3+12]
.org 0x41BD
    LDXI16 RP1,[RP3+4] ; ahn8_file.c:532      LDXI16 RP1,[RP3+4]
.org 0x41C0
    CMP16 RP0,RP1 ; ahn8_file.c:533      CMP16 RP0,RP1
.org 0x41C2
    BLS +6 ; ahn8_file.c:534      BLS L_71
.org 0x41C4
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:536      LDXI16 RP0,[RP3+4]
.org 0x41C7
    STXI16 [RP3+12],RP0 ; ahn8_file.c:537      STXI16 [RP3+12],RP0
.org 0x41CA
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:540      LDXI16 RP0,[RP3+2]
.org 0x41CD
    PUSH16 RP0 ; ahn8_file.c:541      PUSH16 RP0
.org 0x41CF
    LDI16 RP0,0x0014 ; ahn8_file.c:542      LDI16 RP0,20
.org 0x41D3
    ADD16 RP0,RP3 ; ahn8_file.c:543      ADD16 RP0,RP3
.org 0x41D5
    PUSH16 RP0 ; ahn8_file.c:544      PUSH16 RP0
.org 0x41D7
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:545      LDXI16 RP0,[RP3+12]
.org 0x41DA
    PUSH16 RP0 ; ahn8_file.c:546      PUSH16 RP0
.org 0x41DC
    CALL 0x44EE ; ahn8_file.c:547      CALL c_61686E385F66735F636F7079
.org 0x41DF
    ADJSP +6 ; ahn8_file.c:548      ADJSP +6
.org 0x41E1
    LDXI16 RP0,[RP3+14] ; ahn8_file.c:550      LDXI16 RP0,[RP3+14]
.org 0x41E4
    PUSH16 RP0 ; ahn8_file.c:551      PUSH16 RP0
.org 0x41E6
    CALL 0x0F8E ; ahn8_file.c:552      CALL c_61686E385F62616E6B5F73656C656374
.org 0x41E9
    ADJSP +2 ; ahn8_file.c:553      ADJSP +2
.org 0x41EB
    STXI16 [RP3+18],RP0 ; ahn8_file.c:554      STXI16 [RP3+18],RP0
.org 0x41EE
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:555      LDXI16 RP0,[RP3+18]
.org 0x41F1
    OR R0,R1 ; ahn8_file.c:556      OR R0,R1
.org 0x41F3
    BEQ +10 ; ahn8_file.c:557      BEQ L_73
.org 0x41F5
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:559      LDXI16 RP0,[RP3+18]
.org 0x41F8
    ST16 [0x88F4],RP0 ; ahn8_file.c:560      ST16 [g_last_24+0],RP0
.org 0x41FC
    JMP 0x42A8 ; ahn8_file.c:561      JMP L_39
.org 0x41FF
    LDI16 RP0,0xE000 ; ahn8_file.c:564      LDI16 RP0,0xE000
.org 0x4203
    LDXI16 RP1,[RP3+16] ; ahn8_file.c:565      LDXI16 RP1,[RP3+16]
.org 0x4206
    ADD16 RP0,RP1 ; ahn8_file.c:566      ADD16 RP0,RP1
.org 0x4208
    LDI16 RP1,0x0094 ; ahn8_file.c:567      LDI16 RP1,148
.org 0x420C
    ADD16 RP1,RP3 ; ahn8_file.c:568      ADD16 RP1,RP3
.org 0x420E
    STX16 [RP1],RP0 ; ahn8_file.c:569      STX16 [RP1],RP0
.org 0x4210
    LDI16 RP0,0x0014 ; ahn8_file.c:570      LDI16 RP0,20
.org 0x4214
    ADD16 RP0,RP3 ; ahn8_file.c:571      ADD16 RP0,RP3
.org 0x4216
    PUSH16 RP0 ; ahn8_file.c:572      PUSH16 RP0
.org 0x4218
    LDI16 RP0,0x0094 ; ahn8_file.c:573      LDI16 RP0,148
.org 0x421C
    ADD16 RP0,RP3 ; ahn8_file.c:574      ADD16 RP0,RP3
.org 0x421E
    LDX16 RP0,[RP0] ; ahn8_file.c:575      LDX16 RP0,[RP0]
.org 0x4220
    PUSH16 RP0 ; ahn8_file.c:576      PUSH16 RP0
.org 0x4222
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:577      LDXI16 RP0,[RP3+12]
.org 0x4225
    PUSH16 RP0 ; ahn8_file.c:578      PUSH16 RP0
.org 0x4227
    CALL 0x44EE ; ahn8_file.c:579      CALL c_61686E385F66735F636F7079
.org 0x422A
    ADJSP +6 ; ahn8_file.c:580      ADJSP +6
.org 0x422C
    LDXI16 RP0,[RP3+8] ; ahn8_file.c:582      LDXI16 RP0,[RP3+8]
.org 0x422F
    PUSH16 RP0 ; ahn8_file.c:583      PUSH16 RP0
.org 0x4231
    CALL 0x0F8E ; ahn8_file.c:584      CALL c_61686E385F62616E6B5F73656C656374
.org 0x4234
    ADJSP +2 ; ahn8_file.c:585      ADJSP +2
.org 0x4236
    STXI16 [RP3+18],RP0 ; ahn8_file.c:586      STXI16 [RP3+18],RP0
.org 0x4239
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:587      LDXI16 RP0,[RP3+18]
.org 0x423C
    OR R0,R1 ; ahn8_file.c:588      OR R0,R1
.org 0x423E
    BEQ +9 ; ahn8_file.c:589      BEQ L_75
.org 0x4240
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:591      LDXI16 RP0,[RP3+18]
.org 0x4243
    ST16 [0x88F4],RP0 ; ahn8_file.c:592      ST16 [g_last_24+0],RP0
.org 0x4247
    JR +95 ; ahn8_file.c:593      JR L_39
.org 0x4249
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:596      LDXI16 RP0,[RP3+2]
.org 0x424C
    LDXI16 RP1,[RP3+12] ; ahn8_file.c:597      LDXI16 RP1,[RP3+12]
.org 0x424F
    ADD16 RP0,RP1 ; ahn8_file.c:598      ADD16 RP0,RP1
.org 0x4251
    STXI16 [RP3+2],RP0 ; ahn8_file.c:599      STXI16 [RP3+2],RP0
.org 0x4254
    LDXI16 RP0,[RP3+10] ; ahn8_file.c:600      LDXI16 RP0,[RP3+10]
.org 0x4257
    LDXI16 RP1,[RP3+12] ; ahn8_file.c:601      LDXI16 RP1,[RP3+12]
.org 0x425A
    ADD16 RP0,RP1 ; ahn8_file.c:602      ADD16 RP0,RP1
.org 0x425C
    STXI16 [RP3+10],RP0 ; ahn8_file.c:603      STXI16 [RP3+10],RP0
.org 0x425F
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:604      LDXI16 RP0,[RP3+4]
.org 0x4262
    LDXI16 RP1,[RP3+12] ; ahn8_file.c:605      LDXI16 RP1,[RP3+12]
.org 0x4265
    SUB16 RP0,RP1 ; ahn8_file.c:606      SUB16 RP0,RP1
.org 0x4267
    STXI16 [RP3+4],RP0 ; ahn8_file.c:607      STXI16 [RP3+4],RP0
.org 0x426A
    JMP 0x4167 ; ahn8_file.c:611      JMP L_64
.org 0x426D
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:615      LDXI16 RP0,[RP3+6]
.org 0x4270
    MOV16 RP2,RP0 ; ahn8_file.c:616      MOV16 RP2,RP0
.org 0x4272
    LDI16 RP0,0x0096 ; ahn8_file.c:617      LDI16 RP0,150
.org 0x4276
    ADD16 RP0,RP3 ; ahn8_file.c:618      ADD16 RP0,RP3
.org 0x4278
    STX16 [RP0],RP2 ; ahn8_file.c:619      STX16 [RP0],RP2
.org 0x427A
    LDI16 RP1,0x0000 ; ahn8_file.c:620      LDI16 RP1,0
.org 0x427E
    STXI16 [RP0+2],RP1 ; ahn8_file.c:621      STXI16 [RP0+2],RP1
.org 0x4281
    LDI16 RP1,0x88F8 ; ahn8_file.c:622      LDI16 RP1,g_pos_28+0
.org 0x4285
    CALL 0x44E1 ; ahn8_file.c:623      CALL __os_copy4
.org 0x4288
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:624      LDXI16 RP0,[RP3+6]
.org 0x428B
    LD16 RP1,[0x88F6] ; ahn8_file.c:625      LD16 RP1,[g_len_26]
.org 0x428F
    CMP16 RP0,RP1 ; ahn8_file.c:626      CMP16 RP0,RP1
.org 0x4291
    BLS +7 ; ahn8_file.c:627      BLS L_77
.org 0x4293
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:629      LDXI16 RP0,[RP3+6]
.org 0x4296
    ST16 [0x88F6],RP0 ; ahn8_file.c:630      ST16 [g_len_26+0],RP0
.org 0x429A
    LDI16 RP0,0x0000 ; ahn8_file.c:632      LDI16 RP0,0x0000
.org 0x429E
    ST16 [0x88F4],RP0 ; ahn8_file.c:633      ST16 [g_last_24+0],RP0
.org 0x42A2
    JR +4 ; ahn8_file.c:634      JR L_39
.org 0x42A4
    LDI16 RP0,0x0000 ; ahn8_file.c:636      LDI16 RP0,0
.org 0x42A8
    LDI16 RP1,0x00A2 ; ahn8_file.c:638      LDI16 RP1,162
.org 0x42AC
    ADD16 RP3,RP1 ; ahn8_file.c:639      ADD16 RP3,RP1
.org 0x42AE
    RET ; ahn8_file.c:640      RET
.org 0x42AF
    LDI16 RP1,0x000A ; ahn8_file.c:644      LDI16 RP1,10
.org 0x42B3
    SUB16 RP3,RP1 ; ahn8_file.c:645      SUB16 RP3,RP1
.org 0x42B5
    LDI16 RP1,0xA000 ; ahn8_file.c:646      LDI16 RP1,0xA000
.org 0x42B9
    CMP16 RP3,RP1 ; ahn8_file.c:647      CMP16 RP3,RP1
.org 0x42BB
    BHS +3 ; ahn8_file.c:648      BHS +3
.org 0x42BD
    JMP 0x44DE ; ahn8_file.c:649      JMP __frame_fault
.org 0x42C0
    LDS16 RP0,[SP+2] ; ahn8_file.c:650      LDS16 RP0,[SP+2]
.org 0x42C3
    STXI16 [RP3+0],RP0 ; ahn8_file.c:651      STXI16 [RP3+0],RP0
.org 0x42C6
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:654      LDXI16 RP0,[RP3+0]
.org 0x42C9
    LDI16 RP1,0x0001 ; ahn8_file.c:655      LDI16 RP1,0x0001
.org 0x42CD
    CMP16 RP0,RP1 ; ahn8_file.c:656      CMP16 RP0,RP1
.org 0x42CF
    BNE +26 ; ahn8_file.c:657      BNE L_84
.org 0x42D1
    LD16 RP0,[0x88F2] ; ahn8_file.c:659      LD16 RP0,[g_mode_22]
.org 0x42D5
    OR R0,R1 ; ahn8_file.c:660      OR R0,R1
.org 0x42D7
    LDI16 RP0,0x0000 ; ahn8_file.c:661      LDI16 RP0,0
.org 0x42DB
    BNE +2 ; ahn8_file.c:662      BNE +2
.org 0x42DD
    INC16 RP0 ; ahn8_file.c:663      INC16 RP0
.org 0x42DF
    OR R0,R1 ; ahn8_file.c:664      OR R0,R1
.org 0x42E1
    LDI16 RP0,0x0000 ; ahn8_file.c:665      LDI16 RP0,0
.org 0x42E5
    BEQ +2 ; ahn8_file.c:666      BEQ +2
.org 0x42E7
    INC16 RP0 ; ahn8_file.c:667      INC16 RP0
.org 0x42E9
    JR +4 ; ahn8_file.c:668      JR L_85
.org 0x42EB
    LDI16 RP0,0x0001 ; ahn8_file.c:670      LDI16 RP0,1
.org 0x42EF
    OR R0,R1 ; ahn8_file.c:672      OR R0,R1
.org 0x42F1
    BEQ +10 ; ahn8_file.c:673      BEQ L_82
.org 0x42F3
    LDI16 RP0,0x0103 ; ahn8_file.c:675      LDI16 RP0,0x0103
.org 0x42F7
    ST16 [0x88F4],RP0 ; ahn8_file.c:676      ST16 [g_last_24+0],RP0
.org 0x42FB
    JR +64 ; ahn8_file.c:677      JR L_79
.org 0x42FD
    LD16 RP0,[0x88F2] ; ahn8_file.c:680      LD16 RP0,[g_mode_22]
.org 0x4301
    LDI16 RP1,0x0002 ; ahn8_file.c:681      LDI16 RP1,0x0002
.org 0x4305
    CMP16 RP0,RP1 ; ahn8_file.c:682      CMP16 RP0,RP1
.org 0x4307
    BNE +23 ; ahn8_file.c:683      BNE L_86
.org 0x4309
    LDI16 RP0,0x88FC ; ahn8_file.c:685      LDI16 RP0,g_filename_32
.org 0x430D
    PUSH16 RP0 ; ahn8_file.c:686      PUSH16 RP0
.org 0x430F
    LD16 RP0,[0x88F6] ; ahn8_file.c:687      LD16 RP0,[g_len_26]
.org 0x4313
    PUSH16 RP0 ; ahn8_file.c:688      PUSH16 RP0
.org 0x4315
    CALL 0x7DF4 ; ahn8_file.c:689      CALL c_61686E385F66735F7265706C6163655F62616E6B6564
.org 0x4318
    ADJSP +4 ; ahn8_file.c:690      ADJSP +4
.org 0x431A
    ST16 [0x88F4],RP0 ; ahn8_file.c:691      ST16 [g_last_24+0],RP0
.org 0x431E
    JR +11 ; ahn8_file.c:693      JR L_87
.org 0x4320
    CALL 0x5524 ; ahn8_file.c:696      CALL c_61686E385F66735F636C6F7365
.org 0x4323
    LDI16 RP0,0x0000 ; ahn8_file.c:697      LDI16 RP0,0x0000
.org 0x4327
    ST16 [0x88F4],RP0 ; ahn8_file.c:698      ST16 [g_last_24+0],RP0
.org 0x432B
    LDI16 RP0,0x0000 ; ahn8_file.c:702      LDI16 RP0,0x0000
.org 0x432F
    ST16 [0x88F2],RP0 ; ahn8_file.c:703      ST16 [g_mode_22+0],RP0
.org 0x4333
    LD16 RP0,[0x88F4] ; ahn8_file.c:704      LD16 RP0,[g_last_24]
.org 0x4337
    JR +4 ; ahn8_file.c:705      JR L_79
.org 0x4339
    LDI16 RP0,0x0000 ; ahn8_file.c:707      LDI16 RP0,0
.org 0x433D
    LDI16 RP1,0x000A ; ahn8_file.c:709      LDI16 RP1,10
.org 0x4341
    ADD16 RP3,RP1 ; ahn8_file.c:710      ADD16 RP3,RP1
.org 0x4343
    RET ; ahn8_file.c:711      RET
.org 0x4344
    LDI16 RP1,0x0013 ; ahn8_file.c:715      LDI16 RP1,19
.org 0x4348
    SUB16 RP3,RP1 ; ahn8_file.c:716      SUB16 RP3,RP1
.org 0x434A
    LDI16 RP1,0xA000 ; ahn8_file.c:717      LDI16 RP1,0xA000
.org 0x434E
    CMP16 RP3,RP1 ; ahn8_file.c:718      CMP16 RP3,RP1
.org 0x4350
    BHS +3 ; ahn8_file.c:719      BHS +3
.org 0x4352
    JMP 0x44DE ; ahn8_file.c:720      JMP __frame_fault
.org 0x4355
    LDS16 RP0,[SP+2] ; ahn8_file.c:721      LDS16 RP0,[SP+2]
.org 0x4358
    STXI16 [RP3+0],RP0 ; ahn8_file.c:722      STXI16 [RP3+0],RP0
.org 0x435B
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:728      LDXI16 RP0,[RP3+0]
.org 0x435E
    LDX R0,[RP0] ; ahn8_file.c:729      LDX R0,[RP0]
.org 0x4360
    LDI R1,0x00 ; ahn8_file.c:730      LDI R1,0
.org 0x4363
    LDI16 RP1,0x002F ; ahn8_file.c:731      LDI16 RP1,0x002F
.org 0x4367
    CMP16 RP0,RP1 ; ahn8_file.c:732      CMP16 RP0,RP1
.org 0x4369
    BNE +12 ; ahn8_file.c:733      BNE L_96
.org 0x436B
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:735      LDXI16 RP0,[RP3+0]
.org 0x436E
    MOV16 RP2,RP0 ; ahn8_file.c:736      MOV16 RP2,RP0
.org 0x4370
    INC16 RP0 ; ahn8_file.c:737      INC16 RP0
.org 0x4372
    STXI16 [RP3+0],RP0 ; ahn8_file.c:738      STXI16 [RP3+0],RP0
.org 0x4375
    MOV16 RP0,RP2 ; ahn8_file.c:739      MOV16 RP0,RP2
.org 0x4377
    CALL 0x4D69 ; ahn8_file.c:742      CALL c_61686E385F66735F726F6F74
.org 0x437A
    STXI16 [RP3+17],RP0 ; ahn8_file.c:743      STXI16 [RP3+17],RP0
.org 0x437D
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:744      LDXI16 RP0,[RP3+17]
.org 0x4380
    OR R0,R1 ; ahn8_file.c:745      OR R0,R1
.org 0x4382
    BEQ +6 ; ahn8_file.c:746      BEQ L_98
.org 0x4384
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:748      LDXI16 RP0,[RP3+17]
.org 0x4387
    JMP 0x44D7 ; ahn8_file.c:749      JMP L_90
.org 0x438A
    LDI16 RP0,0x0000 ; ahn8_file.c:753      LDI16 RP0,0x0000
.org 0x438E
    STXI16 [RP3+15],RP0 ; ahn8_file.c:754      STXI16 [RP3+15],RP0
.org 0x4391
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:756      LDXI16 RP0,[RP3+0]
.org 0x4394
    LDX R0,[RP0] ; ahn8_file.c:757      LDX R0,[RP0]
.org 0x4396
    LDI R1,0x00 ; ahn8_file.c:758      LDI R1,0
.org 0x4399
    OR R0,R1 ; ahn8_file.c:759      OR R0,R1
.org 0x439B
    BEQ +36 ; ahn8_file.c:760      BEQ L_109
.org 0x439D
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:762      LDXI16 RP0,[RP3+0]
.org 0x43A0
    LDX R0,[RP0] ; ahn8_file.c:763      LDX R0,[RP0]
.org 0x43A2
    LDI R1,0x00 ; ahn8_file.c:764      LDI R1,0
.org 0x43A5
    LDI16 RP1,0x002F ; ahn8_file.c:765      LDI16 RP1,0x002F
.org 0x43A9
    CMP16 RP0,RP1 ; ahn8_file.c:766      CMP16 RP0,RP1
.org 0x43AB
    LDI16 RP0,0x0001 ; ahn8_file.c:767      LDI16 RP0,1
.org 0x43AF
    BNE +4 ; ahn8_file.c:768      BNE +4
.org 0x43B1
    LDI16 RP0,0x0000 ; ahn8_file.c:769      LDI16 RP0,0
.org 0x43B5
    OR R0,R1 ; ahn8_file.c:770      OR R0,R1
.org 0x43B7
    LDI16 RP0,0x0000 ; ahn8_file.c:771      LDI16 RP0,0
.org 0x43BB
    BEQ +2 ; ahn8_file.c:772      BEQ +2
.org 0x43BD
    INC16 RP0 ; ahn8_file.c:773      INC16 RP0
.org 0x43BF
    JR +4 ; ahn8_file.c:774      JR L_110
.org 0x43C1
    LDI16 RP0,0x0000 ; ahn8_file.c:776      LDI16 RP0,0
.org 0x43C5
    OR R0,R1 ; ahn8_file.c:778      OR R0,R1
.org 0x43C7
    BEQ +83 ; ahn8_file.c:779      BEQ L_108
.org 0x43C9
    LDXI16 RP0,[RP3+15] ; ahn8_file.c:781      LDXI16 RP0,[RP3+15]
.org 0x43CC
    LDI16 RP1,0x000C ; ahn8_file.c:782      LDI16 RP1,0x000C
.org 0x43D0
    CMP16 RP0,RP1 ; ahn8_file.c:783      CMP16 RP0,RP1
.org 0x43D2
    BLO +7 ; ahn8_file.c:784      BLO L_112
.org 0x43D4
    LDI16 RP0,0x0082 ; ahn8_file.c:786      LDI16 RP0,0x0082
.org 0x43D8
    JMP 0x44D7 ; ahn8_file.c:787      JMP L_90
.org 0x43DB
    LDI16 RP0,0x0002 ; ahn8_file.c:789      LDI16 RP0,2
.org 0x43DF
    ADD16 RP0,RP3 ; ahn8_file.c:790      ADD16 RP0,RP3
.org 0x43E1
    PUSH16 RP0 ; ahn8_file.c:791      PUSH16 RP0
.org 0x43E3
    LDXI16 RP0,[RP3+15] ; ahn8_file.c:792      LDXI16 RP0,[RP3+15]
.org 0x43E6
    MOV16 RP2,RP0 ; ahn8_file.c:793      MOV16 RP2,RP0
.org 0x43E8
    INC16 RP0 ; ahn8_file.c:794      INC16 RP0
.org 0x43EA
    STXI16 [RP3+15],RP0 ; ahn8_file.c:795      STXI16 [RP3+15],RP0
.org 0x43ED
    MOV16 RP0,RP2 ; ahn8_file.c:796      MOV16 RP0,RP2
.org 0x43EF
    MOV16 RP1,RP0 ; ahn8_file.c:797      MOV16 RP1,RP0
.org 0x43F1
    POP16 RP0 ; ahn8_file.c:798      POP16 RP0
.org 0x43F3
    ADD16 RP0,RP1 ; ahn8_file.c:799      ADD16 RP0,RP1
.org 0x43F5
    PUSH16 RP0 ; ahn8_file.c:800      PUSH16 RP0
.org 0x43F7
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:801      LDXI16 RP0,[RP3+0]
.org 0x43FA
    MOV16 RP2,RP0 ; ahn8_file.c:802      MOV16 RP2,RP0
.org 0x43FC
    INC16 RP0 ; ahn8_file.c:803      INC16 RP0
.org 0x43FE
    STXI16 [RP3+0],RP0 ; ahn8_file.c:804      STXI16 [RP3+0],RP0
.org 0x4401
    MOV16 RP0,RP2 ; ahn8_file.c:805      MOV16 RP0,RP2
.org 0x4403
    LDX R0,[RP0] ; ahn8_file.c:806      LDX R0,[RP0]
.org 0x4405
    LDI R1,0x00 ; ahn8_file.c:807      LDI R1,0
.org 0x4408
    PUSH16 RP0 ; ahn8_file.c:808      PUSH16 RP0
.org 0x440A
    CALL 0x45FD ; ahn8_file.c:809      CALL c_746F7570706572
.org 0x440D
    ADJSP +2 ; ahn8_file.c:810      ADJSP +2
.org 0x440F
    LDI R1,0x00 ; ahn8_file.c:811      LDI R1,0
.org 0x4412
    LDI R1,0x00 ; ahn8_file.c:812      LDI R1,0
.org 0x4415
    POP16 RP1 ; ahn8_file.c:813      POP16 RP1
.org 0x4417
    STX [RP1],R0 ; ahn8_file.c:814      STX [RP1],R0
.org 0x4419
    JMP 0x4391 ; ahn8_file.c:817      JMP L_106
.org 0x441C
    LDXI16 RP0,[RP3+15] ; ahn8_file.c:821      LDXI16 RP0,[RP3+15]
.org 0x441F
    OR R0,R1 ; ahn8_file.c:822      OR R0,R1
.org 0x4421
    LDI16 RP0,0x0000 ; ahn8_file.c:823      LDI16 RP0,0
.org 0x4425
    BNE +2 ; ahn8_file.c:824      BNE +2
.org 0x4427
    INC16 RP0 ; ahn8_file.c:825      INC16 RP0
.org 0x4429
    OR R0,R1 ; ahn8_file.c:826      OR R0,R1
.org 0x442B
    BEQ +7 ; ahn8_file.c:827      BEQ L_114
.org 0x442D
    LDI16 RP0,0x0082 ; ahn8_file.c:829      LDI16 RP0,0x0082
.org 0x4431
    JMP 0x44D7 ; ahn8_file.c:830      JMP L_90
.org 0x4434
    LDI16 RP0,0x0002 ; ahn8_file.c:832      LDI16 RP0,2
.org 0x4438
    ADD16 RP0,RP3 ; ahn8_file.c:833      ADD16 RP0,RP3
.org 0x443A
    LDXI16 RP1,[RP3+15] ; ahn8_file.c:834      LDXI16 RP1,[RP3+15]
.org 0x443D
    ADD16 RP0,RP1 ; ahn8_file.c:835      ADD16 RP0,RP1
.org 0x443F
    PUSH16 RP0 ; ahn8_file.c:836      PUSH16 RP0
.org 0x4441
    LDI16 RP0,0x0000 ; ahn8_file.c:837      LDI16 RP0,0x0000
.org 0x4445
    LDI R1,0x00 ; ahn8_file.c:838      LDI R1,0
.org 0x4448
    POP16 RP1 ; ahn8_file.c:839      POP16 RP1
.org 0x444A
    STX [RP1],R0 ; ahn8_file.c:840      STX [RP1],R0
.org 0x444C
    LDI16 RP0,0x88DC ; ahn8_file.c:843      LDI16 RP0,g_entry_0
.org 0x4450
    PUSH16 RP0 ; ahn8_file.c:844      PUSH16 RP0
.org 0x4452
    CALL 0x4E19 ; ahn8_file.c:845      CALL c_61686E385F66735F6E657874
.org 0x4455
    ADJSP +2 ; ahn8_file.c:846      ADJSP +2
.org 0x4457
    STXI16 [RP3+17],RP0 ; ahn8_file.c:847      STXI16 [RP3+17],RP0
.org 0x445A
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:848      LDXI16 RP0,[RP3+17]
.org 0x445D
    OR R0,R1 ; ahn8_file.c:849      OR R0,R1
.org 0x445F
    BEQ +22 ; ahn8_file.c:850      BEQ L_121
.org 0x4461
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:852      LDXI16 RP0,[RP3+17]
.org 0x4464
    LDI16 RP1,0x0100 ; ahn8_file.c:853      LDI16 RP1,0x0100
.org 0x4468
    CMP16 RP0,RP1 ; ahn8_file.c:854      CMP16 RP0,RP1
.org 0x446A
    BNE +6 ; ahn8_file.c:855      BNE L_123
.org 0x446C
    LDI16 RP0,0x0107 ; ahn8_file.c:857      LDI16 RP0,0x0107
.org 0x4470
    JR +3 ; ahn8_file.c:858      JR L_124
.org 0x4472
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:860      LDXI16 RP0,[RP3+17]
.org 0x4475
    JR +96 ; ahn8_file.c:862      JR L_90
.org 0x4477
    LDI16 RP0,0x0002 ; ahn8_file.c:866      LDI16 RP0,2
.org 0x447B
    ADD16 RP0,RP3 ; ahn8_file.c:867      ADD16 RP0,RP3
.org 0x447D
    PUSH16 RP0 ; ahn8_file.c:868      PUSH16 RP0
.org 0x447F
    LDI16 RP0,0x88DC ; ahn8_file.c:869      LDI16 RP0,g_entry_0
.org 0x4483
    PUSH16 RP0 ; ahn8_file.c:870      PUSH16 RP0
.org 0x4485
    CALL 0x4511 ; ahn8_file.c:871      CALL c_737472636D70
.org 0x4488
    ADJSP +4 ; ahn8_file.c:872      ADJSP +4
.org 0x448A
    OR R0,R1 ; ahn8_file.c:873      OR R0,R1
.org 0x448C
    BNE -66 ; ahn8_file.c:874      BNE L_117
.org 0x448E
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:879      LDXI16 RP0,[RP3+0]
.org 0x4491
    LDX R0,[RP0] ; ahn8_file.c:880      LDX R0,[RP0]
.org 0x4493
    LDI R1,0x00 ; ahn8_file.c:881      LDI R1,0
.org 0x4496
    OR R0,R1 ; ahn8_file.c:882      OR R0,R1
.org 0x4498
    LDI16 RP0,0x0000 ; ahn8_file.c:883      LDI16 RP0,0
.org 0x449C
    BNE +2 ; ahn8_file.c:884      BNE +2
.org 0x449E
    INC16 RP0 ; ahn8_file.c:885      INC16 RP0
.org 0x44A0
    OR R0,R1 ; ahn8_file.c:886      OR R0,R1
.org 0x44A2
    BEQ +6 ; ahn8_file.c:887      BEQ L_125
.org 0x44A4
    LDI16 RP0,0x0000 ; ahn8_file.c:889      LDI16 RP0,0x0000
.org 0x44A8
    JR +45 ; ahn8_file.c:890      JR L_90
.org 0x44AA
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:893      LDXI16 RP0,[RP3+0]
.org 0x44AD
    MOV16 RP2,RP0 ; ahn8_file.c:894      MOV16 RP2,RP0
.org 0x44AF
    INC16 RP0 ; ahn8_file.c:895      INC16 RP0
.org 0x44B1
    STXI16 [RP3+0],RP0 ; ahn8_file.c:896      STXI16 [RP3+0],RP0
.org 0x44B4
    MOV16 RP0,RP2 ; ahn8_file.c:897      MOV16 RP0,RP2
.org 0x44B6
    LDI16 RP0,0x88DC ; ahn8_file.c:898      LDI16 RP0,g_entry_0
.org 0x44BA
    PUSH16 RP0 ; ahn8_file.c:899      PUSH16 RP0
.org 0x44BC
    CALL 0x4DA8 ; ahn8_file.c:900      CALL c_61686E385F66735F656E746572
.org 0x44BF
    ADJSP +2 ; ahn8_file.c:901      ADJSP +2
.org 0x44C1
    STXI16 [RP3+17],RP0 ; ahn8_file.c:902      STXI16 [RP3+17],RP0
.org 0x44C4
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:903      LDXI16 RP0,[RP3+17]
.org 0x44C7
    OR R0,R1 ; ahn8_file.c:904      OR R0,R1
.org 0x44C9
    BEQ +5 ; ahn8_file.c:905      BEQ L_127
.org 0x44CB
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:907      LDXI16 RP0,[RP3+17]
.org 0x44CE
    JR +7 ; ahn8_file.c:908      JR L_90
.org 0x44D0
    JMP 0x438A ; ahn8_file.c:913      JMP L_101
.org 0x44D3
    LDI16 RP0,0x0000 ; ahn8_file.c:917      LDI16 RP0,0
.org 0x44D7
    LDI16 RP1,0x0013 ; ahn8_file.c:919      LDI16 RP1,19
.org 0x44DB
    ADD16 RP3,RP1 ; ahn8_file.c:920      ADD16 RP3,RP1
.org 0x44DD
    RET ; ahn8_file.c:921      RET
.org 0x44DE
    HALT ; ahn8_file.c:923      HALT
.org 0x44DF
    JR -3 ; ahn8_file.c:924      JR __frame_fault
.org 0x44E1
    LDXI16 RP2,[RP0+0] ; ahn8_file.c:926      LDXI16 RP2,[RP0+0]
.org 0x44E4
    STXI16 [RP1+0],RP2 ; ahn8_file.c:927      STXI16 [RP1+0],RP2
.org 0x44E7
    LDXI16 RP2,[RP0+2] ; ahn8_file.c:928      LDXI16 RP2,[RP0+2]
.org 0x44EA
    STXI16 [RP1+2],RP2 ; ahn8_file.c:929      STXI16 [RP1+2],RP2
.org 0x44ED
    RET ; ahn8_file.c:930      RET
.org 0x44EE
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x44F0
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x44F3
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x44F6
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x44F9
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x44FD
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x44FF
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x4501
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x4503
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x4505
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x4507
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x4509
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x450B
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x450D
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x450F
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x4510
    RET ; ahn8_string.c:6      RET
.org 0x4511
    LDI16 RP1,0x0008 ; ahn8_string.c:10      LDI16 RP1,8
.org 0x4515
    SUB16 RP3,RP1 ; ahn8_string.c:11      SUB16 RP3,RP1
.org 0x4517
    LDI16 RP1,0xA000 ; ahn8_string.c:12      LDI16 RP1,0xA000
.org 0x451B
    CMP16 RP3,RP1 ; ahn8_string.c:13      CMP16 RP3,RP1
.org 0x451D
    BHS +3 ; ahn8_string.c:14      BHS +3
.org 0x451F
    JMP 0x45A7 ; ahn8_string.c:15      JMP __frame_fault
.org 0x4522
    LDS16 RP0,[SP+4] ; ahn8_string.c:16      LDS16 RP0,[SP+4]
.org 0x4525
    STXI16 [RP3+0],RP0 ; ahn8_string.c:17      STXI16 [RP3+0],RP0
.org 0x4528
    LDS16 RP0,[SP+2] ; ahn8_string.c:18      LDS16 RP0,[SP+2]
.org 0x452B
    STXI16 [RP3+2],RP0 ; ahn8_string.c:19      STXI16 [RP3+2],RP0
.org 0x452E
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:23      LDXI16 RP0,[RP3+0]
.org 0x4531
    LDX R0,[RP0] ; ahn8_string.c:24      LDX R0,[RP0]
.org 0x4533
    LDI R1,0x00 ; ahn8_string.c:25      LDI R1,0
.org 0x4536
    OR R0,R1 ; ahn8_string.c:26      OR R0,R1
.org 0x4538
    BEQ +46 ; ahn8_string.c:27      BEQ L_8
.org 0x453A
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:29      LDXI16 RP0,[RP3+0]
.org 0x453D
    LDX R0,[RP0] ; ahn8_string.c:30      LDX R0,[RP0]
.org 0x453F
    LDI R1,0x00 ; ahn8_string.c:31      LDI R1,0
.org 0x4542
    PUSH16 RP0 ; ahn8_string.c:32      PUSH16 RP0
.org 0x4544
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:33      LDXI16 RP0,[RP3+2]
.org 0x4547
    LDX R0,[RP0] ; ahn8_string.c:34      LDX R0,[RP0]
.org 0x4549
    LDI R1,0x00 ; ahn8_string.c:35      LDI R1,0
.org 0x454C
    MOV16 RP1,RP0 ; ahn8_string.c:36      MOV16 RP1,RP0
.org 0x454E
    POP16 RP0 ; ahn8_string.c:37      POP16 RP0
.org 0x4550
    CMP16 RP0,RP1 ; ahn8_string.c:38      CMP16 RP0,RP1
.org 0x4552
    LDI16 RP0,0x0001 ; ahn8_string.c:39      LDI16 RP0,1
.org 0x4556
    BEQ +4 ; ahn8_string.c:40      BEQ +4
.org 0x4558
    LDI16 RP0,0x0000 ; ahn8_string.c:41      LDI16 RP0,0
.org 0x455C
    OR R0,R1 ; ahn8_string.c:42      OR R0,R1
.org 0x455E
    LDI16 RP0,0x0000 ; ahn8_string.c:43      LDI16 RP0,0
.org 0x4562
    BEQ +2 ; ahn8_string.c:44      BEQ +2
.org 0x4564
    INC16 RP0 ; ahn8_string.c:45      INC16 RP0
.org 0x4566
    JR +4 ; ahn8_string.c:46      JR L_9
.org 0x4568
    LDI16 RP0,0x0000 ; ahn8_string.c:48      LDI16 RP0,0
.org 0x456C
    OR R0,R1 ; ahn8_string.c:50      OR R0,R1
.org 0x456E
    BEQ +18 ; ahn8_string.c:51      BEQ L_7
.org 0x4570
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:53      LDXI16 RP0,[RP3+0]
.org 0x4573
    INC16 RP0 ; ahn8_string.c:54      INC16 RP0
.org 0x4575
    STXI16 [RP3+0],RP0 ; ahn8_string.c:55      STXI16 [RP3+0],RP0
.org 0x4578
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:56      LDXI16 RP0,[RP3+2]
.org 0x457B
    INC16 RP0 ; ahn8_string.c:57      INC16 RP0
.org 0x457D
    STXI16 [RP3+2],RP0 ; ahn8_string.c:58      STXI16 [RP3+2],RP0
.org 0x4580
    JR -84 ; ahn8_string.c:61      JR L_5
.org 0x4582
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:65      LDXI16 RP0,[RP3+0]
.org 0x4585
    LDX R0,[RP0] ; ahn8_string.c:66      LDX R0,[RP0]
.org 0x4587
    LDI R1,0x00 ; ahn8_string.c:67      LDI R1,0
.org 0x458A
    PUSH16 RP0 ; ahn8_string.c:68      PUSH16 RP0
.org 0x458C
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:69      LDXI16 RP0,[RP3+2]
.org 0x458F
    LDX R0,[RP0] ; ahn8_string.c:70      LDX R0,[RP0]
.org 0x4591
    LDI R1,0x00 ; ahn8_string.c:71      LDI R1,0
.org 0x4594
    MOV16 RP1,RP0 ; ahn8_string.c:72      MOV16 RP1,RP0
.org 0x4596
    POP16 RP0 ; ahn8_string.c:73      POP16 RP0
.org 0x4598
    SUB16 RP0,RP1 ; ahn8_string.c:74      SUB16 RP0,RP1
.org 0x459A
    JR +4 ; ahn8_string.c:75      JR L_1
.org 0x459C
    LDI16 RP0,0x0000 ; ahn8_string.c:77      LDI16 RP0,0
.org 0x45A0
    LDI16 RP1,0x0008 ; ahn8_string.c:79      LDI16 RP1,8
.org 0x45A4
    ADD16 RP3,RP1 ; ahn8_string.c:80      ADD16 RP3,RP1
.org 0x45A6
    RET ; ahn8_string.c:81      RET
.org 0x45A7
    HALT ; ahn8_string.c:83      HALT
.org 0x45A8
    JR -3 ; ahn8_string.c:84      JR __frame_fault
.org 0x45AA
    RET ; ahn8_ctype.c:7      RET
.org 0x45AB
    LDI16 RP1,0x0008 ; ahn8_ctype.c:11      LDI16 RP1,8
.org 0x45AF
    SUB16 RP3,RP1 ; ahn8_ctype.c:12      SUB16 RP3,RP1
.org 0x45B1
    LDI16 RP1,0xA000 ; ahn8_ctype.c:13      LDI16 RP1,0xA000
.org 0x45B5
    CMP16 RP3,RP1 ; ahn8_ctype.c:14      CMP16 RP3,RP1
.org 0x45B7
    BHS +3 ; ahn8_ctype.c:15      BHS +3
.org 0x45B9
    JMP 0x463A ; ahn8_ctype.c:16      JMP __frame_fault
.org 0x45BC
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:17      LDS16 RP0,[SP+2]
.org 0x45BF
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:18      STXI16 [RP3+0],RP0
.org 0x45C2
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:21      LDXI16 RP0,[RP3+0]
.org 0x45C5
    LDI16 RP1,0x0061 ; ahn8_ctype.c:22      LDI16 RP1,0x0061
.org 0x45C9
    CMP16 RP0,RP1 ; ahn8_ctype.c:23      CMP16 RP0,RP1
.org 0x45CB
    BLT +31 ; ahn8_ctype.c:24      BLT L_4
.org 0x45CD
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:26      LDXI16 RP0,[RP3+0]
.org 0x45D0
    LDI16 RP1,0x007A ; ahn8_ctype.c:27      LDI16 RP1,0x007A
.org 0x45D4
    CMP16 RP0,RP1 ; ahn8_ctype.c:28      CMP16 RP0,RP1
.org 0x45D6
    LDI16 RP0,0x0001 ; ahn8_ctype.c:29      LDI16 RP0,1
.org 0x45DA
    BLE +4 ; ahn8_ctype.c:30      BLE +4
.org 0x45DC
    LDI16 RP0,0x0000 ; ahn8_ctype.c:31      LDI16 RP0,0
.org 0x45E0
    OR R0,R1 ; ahn8_ctype.c:32      OR R0,R1
.org 0x45E2
    LDI16 RP0,0x0000 ; ahn8_ctype.c:33      LDI16 RP0,0
.org 0x45E6
    BEQ +2 ; ahn8_ctype.c:34      BEQ +2
.org 0x45E8
    INC16 RP0 ; ahn8_ctype.c:35      INC16 RP0
.org 0x45EA
    JR +4 ; ahn8_ctype.c:36      JR L_5
.org 0x45EC
    LDI16 RP0,0x0000 ; ahn8_ctype.c:38      LDI16 RP0,0
.org 0x45F0
    JR +4 ; ahn8_ctype.c:40      JR L_1
.org 0x45F2
    LDI16 RP0,0x0000 ; ahn8_ctype.c:42      LDI16 RP0,0
.org 0x45F6
    LDI16 RP1,0x0008 ; ahn8_ctype.c:44      LDI16 RP1,8
.org 0x45FA
    ADD16 RP3,RP1 ; ahn8_ctype.c:45      ADD16 RP3,RP1
.org 0x45FC
    RET ; ahn8_ctype.c:46      RET
.org 0x45FD
    LDI16 RP1,0x0008 ; ahn8_ctype.c:50      LDI16 RP1,8
.org 0x4601
    SUB16 RP3,RP1 ; ahn8_ctype.c:51      SUB16 RP3,RP1
.org 0x4603
    LDI16 RP1,0xA000 ; ahn8_ctype.c:52      LDI16 RP1,0xA000
.org 0x4607
    CMP16 RP3,RP1 ; ahn8_ctype.c:53      CMP16 RP3,RP1
.org 0x4609
    BLO +47 ; ahn8_ctype.c:54      BLO __frame_fault
.org 0x460B
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:56      LDS16 RP0,[SP+2]
.org 0x460E
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:57      STXI16 [RP3+0],RP0
.org 0x4611
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:60      LDXI16 RP0,[RP3+0]
.org 0x4614
    PUSH16 RP0 ; ahn8_ctype.c:61      PUSH16 RP0
.org 0x4616
    CALL 0x45AB ; ahn8_ctype.c:62      CALL c_69736C6F776572
.org 0x4619
    ADJSP +2 ; ahn8_ctype.c:63      ADJSP +2
.org 0x461B
    OR R0,R1 ; ahn8_ctype.c:64      OR R0,R1
.org 0x461D
    BEQ +11 ; ahn8_ctype.c:65      BEQ L_9
.org 0x461F
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:67      LDXI16 RP0,[RP3+0]
.org 0x4622
    LDI16 RP1,0x0020 ; ahn8_ctype.c:68      LDI16 RP1,0x0020
.org 0x4626
    SUB16 RP0,RP1 ; ahn8_ctype.c:69      SUB16 RP0,RP1
.org 0x4628
    JR +3 ; ahn8_ctype.c:70      JR L_10
.org 0x462A
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:72      LDXI16 RP0,[RP3+0]
.org 0x462D
    JR +4 ; ahn8_ctype.c:74      JR L_6
.org 0x462F
    LDI16 RP0,0x0000 ; ahn8_ctype.c:76      LDI16 RP0,0
.org 0x4633
    LDI16 RP1,0x0008 ; ahn8_ctype.c:78      LDI16 RP1,8
.org 0x4637
    ADD16 RP3,RP1 ; ahn8_ctype.c:79      ADD16 RP3,RP1
.org 0x4639
    RET ; ahn8_ctype.c:80      RET
.org 0x463A
    HALT ; ahn8_ctype.c:82      HALT
.org 0x463B
    JR -3 ; ahn8_ctype.c:83      JR __frame_fault
.org 0x463D
    RET ; ahn8_fs.c:52      RET
.org 0x463E
    LDI16 RP1,0x002A ; ahn8_fs.c:56      LDI16 RP1,42
.org 0x4642
    SUB16 RP3,RP1 ; ahn8_fs.c:57      SUB16 RP3,RP1
.org 0x4644
    LDI16 RP1,0xA000 ; ahn8_fs.c:58      LDI16 RP1,0xA000
.org 0x4648
    CMP16 RP3,RP1 ; ahn8_fs.c:59      CMP16 RP3,RP1
.org 0x464A
    BHS +3 ; ahn8_fs.c:60      BHS +3
.org 0x464C
    JMP 0x608E ; ahn8_fs.c:61      JMP __frame_fault
.org 0x464F
    LDI16 RP0,0x0000 ; ahn8_fs.c:77      LDI16 RP0,0x0000
.org 0x4653
    LDI R1,0x00 ; ahn8_fs.c:78      LDI R1,0
.org 0x4656
    ST [0x8B3B],R0 ; ahn8_fs.c:79      ST [g_mounted_562+0],R0
.org 0x465A
    LDI16 RP0,0x0000 ; ahn8_fs.c:80      LDI16 RP0,0x0000
.org 0x465E
    ST16 [0x8B33],RP0 ; ahn8_fs.c:81      ST16 [g_mode_554+0],RP0
.org 0x4662
    LDI16 RP0,0x0000 ; ahn8_fs.c:82      LDI16 RP0,0x0000
.org 0x4666
    LDI R1,0x00 ; ahn8_fs.c:83      LDI R1,0
.org 0x4669
    ST [0x8B3C],R0 ; ahn8_fs.c:84      ST [g_cache_valid_563+0],R0
.org 0x466D
    CALL 0x0FA3 ; ahn8_fs.c:86      CALL c_61686E385F73645F696E6974
.org 0x4670
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:87      STXI16 [RP3+32],RP0
.org 0x4673
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:88      LDXI16 RP0,[RP3+32]
.org 0x4676
    OR R0,R1 ; ahn8_fs.c:89      OR R0,R1
.org 0x4678
    BEQ +6 ; ahn8_fs.c:90      BEQ L_17
.org 0x467A
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:92      LDXI16 RP0,[RP3+32]
.org 0x467D
    JMP 0x4D62 ; ahn8_fs.c:93      JMP L_1
.org 0x4680
    LDI16 RP0,0x0004 ; ahn8_fs.c:96      LDI16 RP0,4
.org 0x4684
    ADD16 RP0,RP3 ; ahn8_fs.c:97      ADD16 RP0,RP3
.org 0x4686
    PUSH16 RP0 ; ahn8_fs.c:98      PUSH16 RP0
.org 0x4688
    LDI16 RP0,0x0000 ; ahn8_fs.c:99      LDI16 RP0,0x0000
.org 0x468C
    PUSH16 RP0 ; ahn8_fs.c:100      PUSH16 RP0
.org 0x468E
    CALL 0x0FAC ; ahn8_fs.c:101      CALL c_61686E385F73645F6361706163697479
.org 0x4691
    ADJSP +2 ; ahn8_fs.c:102      ADJSP +2
.org 0x4693
    PUSH16 RP0 ; ahn8_fs.c:103      PUSH16 RP0
.org 0x4695
    LDI16 RP0,0x0001 ; ahn8_fs.c:104      LDI16 RP0,0x0001
.org 0x4699
    PUSH16 RP0 ; ahn8_fs.c:105      PUSH16 RP0
.org 0x469B
    CALL 0x0FAC ; ahn8_fs.c:106      CALL c_61686E385F73645F6361706163697479
.org 0x469E
    ADJSP +2 ; ahn8_fs.c:107      ADJSP +2
.org 0x46A0
    PUSH16 RP0 ; ahn8_fs.c:108      PUSH16 RP0
.org 0x46A2
    CALL 0x5602 ; ahn8_fs.c:109      CALL fn_set32_58
.org 0x46A5
    ADJSP +6 ; ahn8_fs.c:110      ADJSP +6
.org 0x46A7
    MOV16 RP0,RP3 ; ahn8_fs.c:112      MOV16 RP0,RP3
.org 0x46A9
    PUSH16 RP0 ; ahn8_fs.c:113      PUSH16 RP0
.org 0x46AB
    LDI16 RP0,0x0000 ; ahn8_fs.c:114      LDI16 RP0,0x0000
.org 0x46AF
    PUSH16 RP0 ; ahn8_fs.c:115      PUSH16 RP0
.org 0x46B1
    LDI16 RP0,0x0000 ; ahn8_fs.c:116      LDI16 RP0,0x0000
.org 0x46B5
    PUSH16 RP0 ; ahn8_fs.c:117      PUSH16 RP0
.org 0x46B7
    CALL 0x5602 ; ahn8_fs.c:118      CALL fn_set32_58
.org 0x46BA
    ADJSP +6 ; ahn8_fs.c:119      ADJSP +6
.org 0x46BC
    MOV16 RP0,RP3 ; ahn8_fs.c:120      MOV16 RP0,RP3
.org 0x46BE
    PUSH16 RP0 ; ahn8_fs.c:121      PUSH16 RP0
.org 0x46C0
    CALL 0x5AE2 ; ahn8_fs.c:122      CALL fn_block_67
.org 0x46C3
    ADJSP +2 ; ahn8_fs.c:123      ADJSP +2
.org 0x46C5
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:124      STXI16 [RP3+32],RP0
.org 0x46C8
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:125      LDXI16 RP0,[RP3+32]
.org 0x46CB
    OR R0,R1 ; ahn8_fs.c:126      OR R0,R1
.org 0x46CD
    BEQ +6 ; ahn8_fs.c:127      BEQ L_19
.org 0x46CF
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:129      LDXI16 RP0,[RP3+32]
.org 0x46D2
    JMP 0x4D62 ; ahn8_fs.c:130      JMP L_1
.org 0x46D5
    LDI16 RP0,0x01FE ; ahn8_fs.c:133      LDI16 RP0,0x01FE
.org 0x46D9
    PUSH16 RP0 ; ahn8_fs.c:134      PUSH16 RP0
.org 0x46DB
    CALL 0x5553 ; ahn8_fs.c:135      CALL fn_word_at_56
.org 0x46DE
    ADJSP +2 ; ahn8_fs.c:136      ADJSP +2
.org 0x46E0
    LDI16 RP1,0xAA55 ; ahn8_fs.c:137      LDI16 RP1,0xAA55
.org 0x46E4
    CMP16 RP0,RP1 ; ahn8_fs.c:138      CMP16 RP0,RP1
.org 0x46E6
    BEQ +7 ; ahn8_fs.c:139      BEQ L_21
.org 0x46E8
    LDI16 RP0,0x0101 ; ahn8_fs.c:141      LDI16 RP0,0x0101
.org 0x46EC
    JMP 0x4D62 ; ahn8_fs.c:142      JMP L_1
.org 0x46EF
    LDI16 RP0,0x8909 ; ahn8_fs.c:145      LDI16 RP0,g_sector_0
.org 0x46F3
    LDI16 RP1,0x01C2 ; ahn8_fs.c:146      LDI16 RP1,0x01C2
.org 0x46F7
    ADD16 RP0,RP1 ; ahn8_fs.c:147      ADD16 RP0,RP1
.org 0x46F9
    LDX R0,[RP0] ; ahn8_fs.c:148      LDX R0,[RP0]
.org 0x46FB
    LDI R1,0x00 ; ahn8_fs.c:149      LDI R1,0
.org 0x46FE
    LDI16 RP1,0x000B ; ahn8_fs.c:150      LDI16 RP1,0x000B
.org 0x4702
    CMP16 RP0,RP1 ; ahn8_fs.c:151      CMP16 RP0,RP1
.org 0x4704
    BEQ +43 ; ahn8_fs.c:152      BEQ L_25
.org 0x4706
    LDI16 RP0,0x8909 ; ahn8_fs.c:154      LDI16 RP0,g_sector_0
.org 0x470A
    LDI16 RP1,0x01C2 ; ahn8_fs.c:155      LDI16 RP1,0x01C2
.org 0x470E
    ADD16 RP0,RP1 ; ahn8_fs.c:156      ADD16 RP0,RP1
.org 0x4710
    LDX R0,[RP0] ; ahn8_fs.c:157      LDX R0,[RP0]
.org 0x4712
    LDI R1,0x00 ; ahn8_fs.c:158      LDI R1,0
.org 0x4715
    LDI16 RP1,0x000C ; ahn8_fs.c:159      LDI16 RP1,0x000C
.org 0x4719
    CMP16 RP0,RP1 ; ahn8_fs.c:160      CMP16 RP0,RP1
.org 0x471B
    LDI16 RP0,0x0001 ; ahn8_fs.c:161      LDI16 RP0,1
.org 0x471F
    BNE +4 ; ahn8_fs.c:162      BNE +4
.org 0x4721
    LDI16 RP0,0x0000 ; ahn8_fs.c:163      LDI16 RP0,0
.org 0x4725
    OR R0,R1 ; ahn8_fs.c:164      OR R0,R1
.org 0x4727
    LDI16 RP0,0x0000 ; ahn8_fs.c:165      LDI16 RP0,0
.org 0x472B
    BEQ +2 ; ahn8_fs.c:166      BEQ +2
.org 0x472D
    INC16 RP0 ; ahn8_fs.c:167      INC16 RP0
.org 0x472F
    JR +4 ; ahn8_fs.c:168      JR L_26
.org 0x4731
    LDI16 RP0,0x0000 ; ahn8_fs.c:170      LDI16 RP0,0
.org 0x4735
    OR R0,R1 ; ahn8_fs.c:172      OR R0,R1
.org 0x4737
    BEQ +7 ; ahn8_fs.c:173      BEQ L_23
.org 0x4739
    LDI16 RP0,0x0101 ; ahn8_fs.c:175      LDI16 RP0,0x0101
.org 0x473D
    JMP 0x4D62 ; ahn8_fs.c:176      JMP L_1
.org 0x4740
    LDI16 RP0,0x8B09 ; ahn8_fs.c:179      LDI16 RP0,g_partition_512
.org 0x4744
    PUSH16 RP0 ; ahn8_fs.c:180      PUSH16 RP0
.org 0x4746
    LDI16 RP0,0x01C6 ; ahn8_fs.c:181      LDI16 RP0,0x01C6
.org 0x474A
    PUSH16 RP0 ; ahn8_fs.c:182      PUSH16 RP0
.org 0x474C
    CALL 0x55AA ; ahn8_fs.c:183      CALL fn_read32_57
.org 0x474F
    ADJSP +4 ; ahn8_fs.c:184      ADJSP +4
.org 0x4751
    LDI16 RP0,0x0008 ; ahn8_fs.c:185      LDI16 RP0,8
.org 0x4755
    ADD16 RP0,RP3 ; ahn8_fs.c:186      ADD16 RP0,RP3
.org 0x4757
    PUSH16 RP0 ; ahn8_fs.c:187      PUSH16 RP0
.org 0x4759
    LDI16 RP0,0x01CA ; ahn8_fs.c:188      LDI16 RP0,0x01CA
.org 0x475D
    PUSH16 RP0 ; ahn8_fs.c:189      PUSH16 RP0
.org 0x475F
    CALL 0x55AA ; ahn8_fs.c:190      CALL fn_read32_57
.org 0x4762
    ADJSP +4 ; ahn8_fs.c:191      ADJSP +4
.org 0x4764
    LDI16 RP0,0x8B09 ; ahn8_fs.c:193      LDI16 RP0,g_partition_512
.org 0x4768
    LDI16 RP1,0x0002 ; ahn8_fs.c:194      LDI16 RP1,2
.org 0x476C
    ADD16 RP0,RP1 ; ahn8_fs.c:195      ADD16 RP0,RP1
.org 0x476E
    LDX16 RP0,[RP0] ; ahn8_fs.c:196      LDX16 RP0,[RP0]
.org 0x4770
    OR R0,R1 ; ahn8_fs.c:197      OR R0,R1
.org 0x4772
    BNE +34 ; ahn8_fs.c:198      BNE L_29
.org 0x4774
    LDI16 RP0,0x8B09 ; ahn8_fs.c:200      LDI16 RP0,g_partition_512
.org 0x4778
    LDX16 RP0,[RP0] ; ahn8_fs.c:201      LDX16 RP0,[RP0]
.org 0x477A
    LDI16 RP1,0x0040 ; ahn8_fs.c:202      LDI16 RP1,0x0040
.org 0x477E
    CMP16 RP0,RP1 ; ahn8_fs.c:203      CMP16 RP0,RP1
.org 0x4780
    LDI16 RP0,0x0001 ; ahn8_fs.c:204      LDI16 RP0,1
.org 0x4784
    BLO +4 ; ahn8_fs.c:205      BLO +4
.org 0x4786
    LDI16 RP0,0x0000 ; ahn8_fs.c:206      LDI16 RP0,0
.org 0x478A
    OR R0,R1 ; ahn8_fs.c:207      OR R0,R1
.org 0x478C
    LDI16 RP0,0x0000 ; ahn8_fs.c:208      LDI16 RP0,0
.org 0x4790
    BEQ +2 ; ahn8_fs.c:209      BEQ +2
.org 0x4792
    INC16 RP0 ; ahn8_fs.c:210      INC16 RP0
.org 0x4794
    JR +4 ; ahn8_fs.c:211      JR L_30
.org 0x4796
    LDI16 RP0,0x0000 ; ahn8_fs.c:213      LDI16 RP0,0
.org 0x479A
    OR R0,R1 ; ahn8_fs.c:215      OR R0,R1
.org 0x479C
    BEQ +7 ; ahn8_fs.c:216      BEQ L_27
.org 0x479E
    LDI16 RP0,0x0101 ; ahn8_fs.c:218      LDI16 RP0,0x0101
.org 0x47A2
    JMP 0x4D62 ; ahn8_fs.c:219      JMP L_1
.org 0x47A5
    LDI16 RP0,0x000C ; ahn8_fs.c:222      LDI16 RP0,12
.org 0x47A9
    ADD16 RP0,RP3 ; ahn8_fs.c:223      ADD16 RP0,RP3
.org 0x47AB
    PUSH16 RP0 ; ahn8_fs.c:224      PUSH16 RP0
.org 0x47AD
    LDI16 RP0,0x8B09 ; ahn8_fs.c:225      LDI16 RP0,g_partition_512
.org 0x47B1
    PUSH16 RP0 ; ahn8_fs.c:226      PUSH16 RP0
.org 0x47B3
    LDI16 RP0,0x0008 ; ahn8_fs.c:227      LDI16 RP0,8
.org 0x47B7
    ADD16 RP0,RP3 ; ahn8_fs.c:228      ADD16 RP0,RP3
.org 0x47B9
    PUSH16 RP0 ; ahn8_fs.c:229      PUSH16 RP0
.org 0x47BB
    CALL 0x57A4 ; ahn8_fs.c:230      CALL fn_add32_62
.org 0x47BE
    ADJSP +6 ; ahn8_fs.c:231      ADJSP +6
.org 0x47C0
    OR R0,R1 ; ahn8_fs.c:232      OR R0,R1
.org 0x47C2
    BNE +33 ; ahn8_fs.c:233      BNE L_33
.org 0x47C4
    LDI16 RP0,0x0004 ; ahn8_fs.c:235      LDI16 RP0,4
.org 0x47C8
    ADD16 RP0,RP3 ; ahn8_fs.c:236      ADD16 RP0,RP3
.org 0x47CA
    PUSH16 RP0 ; ahn8_fs.c:237      PUSH16 RP0
.org 0x47CC
    LDI16 RP0,0x000C ; ahn8_fs.c:238      LDI16 RP0,12
.org 0x47D0
    ADD16 RP0,RP3 ; ahn8_fs.c:239      ADD16 RP0,RP3
.org 0x47D2
    PUSH16 RP0 ; ahn8_fs.c:240      PUSH16 RP0
.org 0x47D4
    CALL 0x5714 ; ahn8_fs.c:241      CALL fn_lt32_61
.org 0x47D7
    ADJSP +4 ; ahn8_fs.c:242      ADJSP +4
.org 0x47D9
    OR R0,R1 ; ahn8_fs.c:243      OR R0,R1
.org 0x47DB
    LDI16 RP0,0x0000 ; ahn8_fs.c:244      LDI16 RP0,0
.org 0x47DF
    BEQ +2 ; ahn8_fs.c:245      BEQ +2
.org 0x47E1
    INC16 RP0 ; ahn8_fs.c:246      INC16 RP0
.org 0x47E3
    JR +4 ; ahn8_fs.c:247      JR L_34
.org 0x47E5
    LDI16 RP0,0x0001 ; ahn8_fs.c:249      LDI16 RP0,1
.org 0x47E9
    OR R0,R1 ; ahn8_fs.c:251      OR R0,R1
.org 0x47EB
    BEQ +7 ; ahn8_fs.c:252      BEQ L_31
.org 0x47ED
    LDI16 RP0,0x0101 ; ahn8_fs.c:254      LDI16 RP0,0x0101
.org 0x47F1
    JMP 0x4D62 ; ahn8_fs.c:255      JMP L_1
.org 0x47F4
    LDI16 RP0,0x8B09 ; ahn8_fs.c:258      LDI16 RP0,g_partition_512
.org 0x47F8
    PUSH16 RP0 ; ahn8_fs.c:259      PUSH16 RP0
.org 0x47FA
    CALL 0x5AE2 ; ahn8_fs.c:260      CALL fn_block_67
.org 0x47FD
    ADJSP +2 ; ahn8_fs.c:261      ADJSP +2
.org 0x47FF
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:262      STXI16 [RP3+32],RP0
.org 0x4802
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:263      LDXI16 RP0,[RP3+32]
.org 0x4805
    OR R0,R1 ; ahn8_fs.c:264      OR R0,R1
.org 0x4807
    BEQ +6 ; ahn8_fs.c:265      BEQ L_35
.org 0x4809
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:267      LDXI16 RP0,[RP3+32]
.org 0x480C
    JMP 0x4D62 ; ahn8_fs.c:268      JMP L_1
.org 0x480F
    LDI16 RP0,0x01FE ; ahn8_fs.c:271      LDI16 RP0,0x01FE
.org 0x4813
    PUSH16 RP0 ; ahn8_fs.c:272      PUSH16 RP0
.org 0x4815
    CALL 0x5553 ; ahn8_fs.c:273      CALL fn_word_at_56
.org 0x4818
    ADJSP +2 ; ahn8_fs.c:274      ADJSP +2
.org 0x481A
    LDI16 RP1,0xAA55 ; ahn8_fs.c:275      LDI16 RP1,0xAA55
.org 0x481E
    CMP16 RP0,RP1 ; ahn8_fs.c:276      CMP16 RP0,RP1
.org 0x4820
    BNE +39 ; ahn8_fs.c:277      BNE L_47
.org 0x4822
    LDI16 RP0,0x000B ; ahn8_fs.c:279      LDI16 RP0,0x000B
.org 0x4826
    PUSH16 RP0 ; ahn8_fs.c:280      PUSH16 RP0
.org 0x4828
    CALL 0x5553 ; ahn8_fs.c:281      CALL fn_word_at_56
.org 0x482B
    ADJSP +2 ; ahn8_fs.c:282      ADJSP +2
.org 0x482D
    LDI16 RP1,0x0200 ; ahn8_fs.c:283      LDI16 RP1,0x0200
.org 0x4831
    CMP16 RP0,RP1 ; ahn8_fs.c:284      CMP16 RP0,RP1
.org 0x4833
    LDI16 RP0,0x0001 ; ahn8_fs.c:285      LDI16 RP0,1
.org 0x4837
    BNE +4 ; ahn8_fs.c:286      BNE +4
.org 0x4839
    LDI16 RP0,0x0000 ; ahn8_fs.c:287      LDI16 RP0,0
.org 0x483D
    OR R0,R1 ; ahn8_fs.c:288      OR R0,R1
.org 0x483F
    LDI16 RP0,0x0000 ; ahn8_fs.c:289      LDI16 RP0,0
.org 0x4843
    BEQ +2 ; ahn8_fs.c:290      BEQ +2
.org 0x4845
    INC16 RP0 ; ahn8_fs.c:291      INC16 RP0
.org 0x4847
    JR +4 ; ahn8_fs.c:292      JR L_48
.org 0x4849
    LDI16 RP0,0x0001 ; ahn8_fs.c:294      LDI16 RP0,1
.org 0x484D
    OR R0,R1 ; ahn8_fs.c:296      OR R0,R1
.org 0x484F
    BNE +39 ; ahn8_fs.c:297      BNE L_45
.org 0x4851
    LDI16 RP0,0x0011 ; ahn8_fs.c:299      LDI16 RP0,0x0011
.org 0x4855
    PUSH16 RP0 ; ahn8_fs.c:300      PUSH16 RP0
.org 0x4857
    CALL 0x5553 ; ahn8_fs.c:301      CALL fn_word_at_56
.org 0x485A
    ADJSP +2 ; ahn8_fs.c:302      ADJSP +2
.org 0x485C
    LDI16 RP1,0x0000 ; ahn8_fs.c:303      LDI16 RP1,0x0000
.org 0x4860
    CMP16 RP0,RP1 ; ahn8_fs.c:304      CMP16 RP0,RP1
.org 0x4862
    LDI16 RP0,0x0001 ; ahn8_fs.c:305      LDI16 RP0,1
.org 0x4866
    BNE +4 ; ahn8_fs.c:306      BNE +4
.org 0x4868
    LDI16 RP0,0x0000 ; ahn8_fs.c:307      LDI16 RP0,0
.org 0x486C
    OR R0,R1 ; ahn8_fs.c:308      OR R0,R1
.org 0x486E
    LDI16 RP0,0x0000 ; ahn8_fs.c:309      LDI16 RP0,0
.org 0x4872
    BEQ +2 ; ahn8_fs.c:310      BEQ +2
.org 0x4874
    INC16 RP0 ; ahn8_fs.c:311      INC16 RP0
.org 0x4876
    JR +4 ; ahn8_fs.c:312      JR L_46
.org 0x4878
    LDI16 RP0,0x0001 ; ahn8_fs.c:314      LDI16 RP0,1
.org 0x487C
    OR R0,R1 ; ahn8_fs.c:316      OR R0,R1
.org 0x487E
    BNE +39 ; ahn8_fs.c:317      BNE L_43
.org 0x4880
    LDI16 RP0,0x0013 ; ahn8_fs.c:319      LDI16 RP0,0x0013
.org 0x4884
    PUSH16 RP0 ; ahn8_fs.c:320      PUSH16 RP0
.org 0x4886
    CALL 0x5553 ; ahn8_fs.c:321      CALL fn_word_at_56
.org 0x4889
    ADJSP +2 ; ahn8_fs.c:322      ADJSP +2
.org 0x488B
    LDI16 RP1,0x0000 ; ahn8_fs.c:323      LDI16 RP1,0x0000
.org 0x488F
    CMP16 RP0,RP1 ; ahn8_fs.c:324      CMP16 RP0,RP1
.org 0x4891
    LDI16 RP0,0x0001 ; ahn8_fs.c:325      LDI16 RP0,1
.org 0x4895
    BNE +4 ; ahn8_fs.c:326      BNE +4
.org 0x4897
    LDI16 RP0,0x0000 ; ahn8_fs.c:327      LDI16 RP0,0
.org 0x489B
    OR R0,R1 ; ahn8_fs.c:328      OR R0,R1
.org 0x489D
    LDI16 RP0,0x0000 ; ahn8_fs.c:329      LDI16 RP0,0
.org 0x48A1
    BEQ +2 ; ahn8_fs.c:330      BEQ +2
.org 0x48A3
    INC16 RP0 ; ahn8_fs.c:331      INC16 RP0
.org 0x48A5
    JR +4 ; ahn8_fs.c:332      JR L_44
.org 0x48A7
    LDI16 RP0,0x0001 ; ahn8_fs.c:334      LDI16 RP0,1
.org 0x48AB
    OR R0,R1 ; ahn8_fs.c:336      OR R0,R1
.org 0x48AD
    BNE +39 ; ahn8_fs.c:337      BNE L_41
.org 0x48AF
    LDI16 RP0,0x0016 ; ahn8_fs.c:339      LDI16 RP0,0x0016
.org 0x48B3
    PUSH16 RP0 ; ahn8_fs.c:340      PUSH16 RP0
.org 0x48B5
    CALL 0x5553 ; ahn8_fs.c:341      CALL fn_word_at_56
.org 0x48B8
    ADJSP +2 ; ahn8_fs.c:342      ADJSP +2
.org 0x48BA
    LDI16 RP1,0x0000 ; ahn8_fs.c:343      LDI16 RP1,0x0000
.org 0x48BE
    CMP16 RP0,RP1 ; ahn8_fs.c:344      CMP16 RP0,RP1
.org 0x48C0
    LDI16 RP0,0x0001 ; ahn8_fs.c:345      LDI16 RP0,1
.org 0x48C4
    BNE +4 ; ahn8_fs.c:346      BNE +4
.org 0x48C6
    LDI16 RP0,0x0000 ; ahn8_fs.c:347      LDI16 RP0,0
.org 0x48CA
    OR R0,R1 ; ahn8_fs.c:348      OR R0,R1
.org 0x48CC
    LDI16 RP0,0x0000 ; ahn8_fs.c:349      LDI16 RP0,0
.org 0x48D0
    BEQ +2 ; ahn8_fs.c:350      BEQ +2
.org 0x48D2
    INC16 RP0 ; ahn8_fs.c:351      INC16 RP0
.org 0x48D4
    JR +4 ; ahn8_fs.c:352      JR L_42
.org 0x48D6
    LDI16 RP0,0x0001 ; ahn8_fs.c:354      LDI16 RP0,1
.org 0x48DA
    OR R0,R1 ; ahn8_fs.c:356      OR R0,R1
.org 0x48DC
    BNE +39 ; ahn8_fs.c:357      BNE L_39
.org 0x48DE
    LDI16 RP0,0x002A ; ahn8_fs.c:359      LDI16 RP0,0x002A
.org 0x48E2
    PUSH16 RP0 ; ahn8_fs.c:360      PUSH16 RP0
.org 0x48E4
    CALL 0x5553 ; ahn8_fs.c:361      CALL fn_word_at_56
.org 0x48E7
    ADJSP +2 ; ahn8_fs.c:362      ADJSP +2
.org 0x48E9
    LDI16 RP1,0x0000 ; ahn8_fs.c:363      LDI16 RP1,0x0000
.org 0x48ED
    CMP16 RP0,RP1 ; ahn8_fs.c:364      CMP16 RP0,RP1
.org 0x48EF
    LDI16 RP0,0x0001 ; ahn8_fs.c:365      LDI16 RP0,1
.org 0x48F3
    BNE +4 ; ahn8_fs.c:366      BNE +4
.org 0x48F5
    LDI16 RP0,0x0000 ; ahn8_fs.c:367      LDI16 RP0,0
.org 0x48F9
    OR R0,R1 ; ahn8_fs.c:368      OR R0,R1
.org 0x48FB
    LDI16 RP0,0x0000 ; ahn8_fs.c:369      LDI16 RP0,0
.org 0x48FF
    BEQ +2 ; ahn8_fs.c:370      BEQ +2
.org 0x4901
    INC16 RP0 ; ahn8_fs.c:371      INC16 RP0
.org 0x4903
    JR +4 ; ahn8_fs.c:372      JR L_40
.org 0x4905
    LDI16 RP0,0x0001 ; ahn8_fs.c:374      LDI16 RP0,1
.org 0x4909
    OR R0,R1 ; ahn8_fs.c:376      OR R0,R1
.org 0x490B
    BEQ +7 ; ahn8_fs.c:377      BEQ L_37
.org 0x490D
    LDI16 RP0,0x0101 ; ahn8_fs.c:379      LDI16 RP0,0x0101
.org 0x4911
    JMP 0x4D62 ; ahn8_fs.c:380      JMP L_1
.org 0x4914
    LDI16 RP0,0x8909 ; ahn8_fs.c:383      LDI16 RP0,g_sector_0
.org 0x4918
    LDI16 RP1,0x000D ; ahn8_fs.c:384      LDI16 RP1,0x000D
.org 0x491C
    ADD16 RP0,RP1 ; ahn8_fs.c:385      ADD16 RP0,RP1
.org 0x491E
    LDX R0,[RP0] ; ahn8_fs.c:386      LDX R0,[RP0]
.org 0x4920
    LDI R1,0x00 ; ahn8_fs.c:387      LDI R1,0
.org 0x4923
    ST16 [0x8B31],RP0 ; ahn8_fs.c:388      ST16 [g_spc_552+0],RP0
.org 0x4927
    LD16 RP0,[0x8B31] ; ahn8_fs.c:389      LD16 RP0,[g_spc_552]
.org 0x492B
    OR R0,R1 ; ahn8_fs.c:390      OR R0,R1
.org 0x492D
    BEQ +32 ; ahn8_fs.c:391      BEQ L_53
.org 0x492F
    LD16 RP0,[0x8B31] ; ahn8_fs.c:393      LD16 RP0,[g_spc_552]
.org 0x4933
    LDI16 RP1,0x0080 ; ahn8_fs.c:394      LDI16 RP1,0x0080
.org 0x4937
    CMP16 RP0,RP1 ; ahn8_fs.c:395      CMP16 RP0,RP1
.org 0x4939
    LDI16 RP0,0x0001 ; ahn8_fs.c:396      LDI16 RP0,1
.org 0x493D
    BHI +4 ; ahn8_fs.c:397      BHI +4
.org 0x493F
    LDI16 RP0,0x0000 ; ahn8_fs.c:398      LDI16 RP0,0
.org 0x4943
    OR R0,R1 ; ahn8_fs.c:399      OR R0,R1
.org 0x4945
    LDI16 RP0,0x0000 ; ahn8_fs.c:400      LDI16 RP0,0
.org 0x4949
    BEQ +2 ; ahn8_fs.c:401      BEQ +2
.org 0x494B
    INC16 RP0 ; ahn8_fs.c:402      INC16 RP0
.org 0x494D
    JR +4 ; ahn8_fs.c:403      JR L_54
.org 0x494F
    LDI16 RP0,0x0001 ; ahn8_fs.c:405      LDI16 RP0,1
.org 0x4953
    OR R0,R1 ; ahn8_fs.c:407      OR R0,R1
.org 0x4955
    BNE +32 ; ahn8_fs.c:408      BNE L_51
.org 0x4957
    LD16 RP0,[0x8B31] ; ahn8_fs.c:410      LD16 RP0,[g_spc_552]
.org 0x495B
    PUSH16 RP0 ; ahn8_fs.c:411      PUSH16 RP0
.org 0x495D
    LD16 RP0,[0x8B31] ; ahn8_fs.c:412      LD16 RP0,[g_spc_552]
.org 0x4961
    DEC16 RP0 ; ahn8_fs.c:413      DEC16 RP0
.org 0x4963
    MOV16 RP1,RP0 ; ahn8_fs.c:414      MOV16 RP1,RP0
.org 0x4965
    POP16 RP0 ; ahn8_fs.c:415      POP16 RP0
.org 0x4967
    AND R0,R2 ; ahn8_fs.c:416      AND R0,R2
.org 0x4969
    AND R1,R3 ; ahn8_fs.c:417      AND R1,R3
.org 0x496B
    OR R0,R1 ; ahn8_fs.c:418      OR R0,R1
.org 0x496D
    LDI16 RP0,0x0000 ; ahn8_fs.c:419      LDI16 RP0,0
.org 0x4971
    BEQ +2 ; ahn8_fs.c:420      BEQ +2
.org 0x4973
    INC16 RP0 ; ahn8_fs.c:421      INC16 RP0
.org 0x4975
    JR +4 ; ahn8_fs.c:422      JR L_52
.org 0x4977
    LDI16 RP0,0x0001 ; ahn8_fs.c:424      LDI16 RP0,1
.org 0x497B
    OR R0,R1 ; ahn8_fs.c:426      OR R0,R1
.org 0x497D
    BEQ +7 ; ahn8_fs.c:427      BEQ L_49
.org 0x497F
    LDI16 RP0,0x0101 ; ahn8_fs.c:429      LDI16 RP0,0x0101
.org 0x4983
    JMP 0x4D62 ; ahn8_fs.c:430      JMP L_1
.org 0x4986
    LDI16 RP0,0x000E ; ahn8_fs.c:433      LDI16 RP0,0x000E
.org 0x498A
    PUSH16 RP0 ; ahn8_fs.c:434      PUSH16 RP0
.org 0x498C
    CALL 0x5553 ; ahn8_fs.c:435      CALL fn_word_at_56
.org 0x498F
    ADJSP +2 ; ahn8_fs.c:436      ADJSP +2
.org 0x4991
    STXI16 [RP3+34],RP0 ; ahn8_fs.c:437      STXI16 [RP3+34],RP0
.org 0x4994
    LDI16 RP0,0x8909 ; ahn8_fs.c:438      LDI16 RP0,g_sector_0
.org 0x4998
    LDI16 RP1,0x0010 ; ahn8_fs.c:439      LDI16 RP1,0x0010
.org 0x499C
    ADD16 RP0,RP1 ; ahn8_fs.c:440      ADD16 RP0,RP1
.org 0x499E
    LDX R0,[RP0] ; ahn8_fs.c:441      LDX R0,[RP0]
.org 0x49A0
    LDI R1,0x00 ; ahn8_fs.c:442      LDI R1,0
.org 0x49A3
    STXI16 [RP3+36],RP0 ; ahn8_fs.c:443      STXI16 [RP3+36],RP0
.org 0x49A6
    LDI16 RP0,0x0028 ; ahn8_fs.c:444      LDI16 RP0,0x0028
.org 0x49AA
    PUSH16 RP0 ; ahn8_fs.c:445      PUSH16 RP0
.org 0x49AC
    CALL 0x5553 ; ahn8_fs.c:446      CALL fn_word_at_56
.org 0x49AF
    ADJSP +2 ; ahn8_fs.c:447      ADJSP +2
.org 0x49B1
    STXI16 [RP3+40],RP0 ; ahn8_fs.c:448      STXI16 [RP3+40],RP0
.org 0x49B4
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:450      LDXI16 RP0,[RP3+34]
.org 0x49B7
    LDI16 RP1,0x0001 ; ahn8_fs.c:451      LDI16 RP1,0x0001
.org 0x49BB
    CMP16 RP0,RP1 ; ahn8_fs.c:452      CMP16 RP0,RP1
.org 0x49BD
    BLO +58 ; ahn8_fs.c:453      BLO L_59
.org 0x49BF
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:455      LDXI16 RP0,[RP3+36]
.org 0x49C2
    LDI16 RP1,0x0001 ; ahn8_fs.c:456      LDI16 RP1,0x0001
.org 0x49C6
    CMP16 RP0,RP1 ; ahn8_fs.c:457      CMP16 RP0,RP1
.org 0x49C8
    BEQ +31 ; ahn8_fs.c:458      BEQ L_61
.org 0x49CA
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:460      LDXI16 RP0,[RP3+36]
.org 0x49CD
    LDI16 RP1,0x0002 ; ahn8_fs.c:461      LDI16 RP1,0x0002
.org 0x49D1
    CMP16 RP0,RP1 ; ahn8_fs.c:462      CMP16 RP0,RP1
.org 0x49D3
    LDI16 RP0,0x0001 ; ahn8_fs.c:463      LDI16 RP0,1
.org 0x49D7
    BNE +4 ; ahn8_fs.c:464      BNE +4
.org 0x49D9
    LDI16 RP0,0x0000 ; ahn8_fs.c:465      LDI16 RP0,0
.org 0x49DD
    OR R0,R1 ; ahn8_fs.c:466      OR R0,R1
.org 0x49DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:467      LDI16 RP0,0
.org 0x49E3
    BEQ +2 ; ahn8_fs.c:468      BEQ +2
.org 0x49E5
    INC16 RP0 ; ahn8_fs.c:469      INC16 RP0
.org 0x49E7
    JR +4 ; ahn8_fs.c:470      JR L_62
.org 0x49E9
    LDI16 RP0,0x0000 ; ahn8_fs.c:472      LDI16 RP0,0
.org 0x49ED
    OR R0,R1 ; ahn8_fs.c:474      OR R0,R1
.org 0x49EF
    LDI16 RP0,0x0000 ; ahn8_fs.c:475      LDI16 RP0,0
.org 0x49F3
    BEQ +2 ; ahn8_fs.c:476      BEQ +2
.org 0x49F5
    INC16 RP0 ; ahn8_fs.c:477      INC16 RP0
.org 0x49F7
    JR +4 ; ahn8_fs.c:478      JR L_60
.org 0x49F9
    LDI16 RP0,0x0001 ; ahn8_fs.c:480      LDI16 RP0,1
.org 0x49FD
    OR R0,R1 ; ahn8_fs.c:482      OR R0,R1
.org 0x49FF
    BNE +21 ; ahn8_fs.c:483      BNE L_57
.org 0x4A01
    LDXI16 RP0,[RP3+40] ; ahn8_fs.c:485      LDXI16 RP0,[RP3+40]
.org 0x4A04
    ANDI R0,0x80 ; ahn8_fs.c:486      ANDI R0,128
.org 0x4A07
    LDI R1,0x00 ; ahn8_fs.c:487      LDI R1,0
.org 0x4A0A
    OR R0,R1 ; ahn8_fs.c:488      OR R0,R1
.org 0x4A0C
    LDI16 RP0,0x0000 ; ahn8_fs.c:489      LDI16 RP0,0
.org 0x4A10
    BEQ +2 ; ahn8_fs.c:490      BEQ +2
.org 0x4A12
    INC16 RP0 ; ahn8_fs.c:491      INC16 RP0
.org 0x4A14
    JR +4 ; ahn8_fs.c:492      JR L_58
.org 0x4A16
    LDI16 RP0,0x0001 ; ahn8_fs.c:494      LDI16 RP0,1
.org 0x4A1A
    OR R0,R1 ; ahn8_fs.c:496      OR R0,R1
.org 0x4A1C
    BEQ +7 ; ahn8_fs.c:497      BEQ L_55
.org 0x4A1E
    LDI16 RP0,0x0101 ; ahn8_fs.c:499      LDI16 RP0,0x0101
.org 0x4A22
    JMP 0x4D62 ; ahn8_fs.c:500      JMP L_1
.org 0x4A25
    LDI16 RP0,0x0010 ; ahn8_fs.c:503      LDI16 RP0,16
.org 0x4A29
    ADD16 RP0,RP3 ; ahn8_fs.c:504      ADD16 RP0,RP3
.org 0x4A2B
    PUSH16 RP0 ; ahn8_fs.c:505      PUSH16 RP0
.org 0x4A2D
    LDI16 RP0,0x0020 ; ahn8_fs.c:506      LDI16 RP0,0x0020
.org 0x4A31
    PUSH16 RP0 ; ahn8_fs.c:507      PUSH16 RP0
.org 0x4A33
    CALL 0x55AA ; ahn8_fs.c:508      CALL fn_read32_57
.org 0x4A36
    ADJSP +4 ; ahn8_fs.c:509      ADJSP +4
.org 0x4A38
    LDI16 RP0,0x8B15 ; ahn8_fs.c:510      LDI16 RP0,g_fat_size_524
.org 0x4A3C
    PUSH16 RP0 ; ahn8_fs.c:511      PUSH16 RP0
.org 0x4A3E
    LDI16 RP0,0x0024 ; ahn8_fs.c:512      LDI16 RP0,0x0024
.org 0x4A42
    PUSH16 RP0 ; ahn8_fs.c:513      PUSH16 RP0
.org 0x4A44
    CALL 0x55AA ; ahn8_fs.c:514      CALL fn_read32_57
.org 0x4A47
    ADJSP +4 ; ahn8_fs.c:515      ADJSP +4
.org 0x4A49
    LDI16 RP0,0x8B21 ; ahn8_fs.c:516      LDI16 RP0,g_root_536
.org 0x4A4D
    PUSH16 RP0 ; ahn8_fs.c:517      PUSH16 RP0
.org 0x4A4F
    LDI16 RP0,0x002C ; ahn8_fs.c:518      LDI16 RP0,0x002C
.org 0x4A53
    PUSH16 RP0 ; ahn8_fs.c:519      PUSH16 RP0
.org 0x4A55
    CALL 0x55AA ; ahn8_fs.c:520      CALL fn_read32_57
.org 0x4A58
    ADJSP +4 ; ahn8_fs.c:521      ADJSP +4
.org 0x4A5A
    LDI16 RP0,0x8B15 ; ahn8_fs.c:523      LDI16 RP0,g_fat_size_524
.org 0x4A5E
    LDX16 RP0,[RP0] ; ahn8_fs.c:524      LDX16 RP0,[RP0]
.org 0x4A60
    OR R0,R1 ; ahn8_fs.c:525      OR R0,R1
.org 0x4A62
    BNE +40 ; ahn8_fs.c:526      BNE L_67
.org 0x4A64
    LDI16 RP0,0x8B15 ; ahn8_fs.c:528      LDI16 RP0,g_fat_size_524
.org 0x4A68
    LDI16 RP1,0x0002 ; ahn8_fs.c:529      LDI16 RP1,2
.org 0x4A6C
    ADD16 RP0,RP1 ; ahn8_fs.c:530      ADD16 RP0,RP1
.org 0x4A6E
    LDX16 RP0,[RP0] ; ahn8_fs.c:531      LDX16 RP0,[RP0]
.org 0x4A70
    LDI16 RP1,0x0000 ; ahn8_fs.c:532      LDI16 RP1,0x0000
.org 0x4A74
    CMP16 RP0,RP1 ; ahn8_fs.c:533      CMP16 RP0,RP1
.org 0x4A76
    LDI16 RP0,0x0001 ; ahn8_fs.c:534      LDI16 RP0,1
.org 0x4A7A
    BEQ +4 ; ahn8_fs.c:535      BEQ +4
.org 0x4A7C
    LDI16 RP0,0x0000 ; ahn8_fs.c:536      LDI16 RP0,0
.org 0x4A80
    OR R0,R1 ; ahn8_fs.c:537      OR R0,R1
.org 0x4A82
    LDI16 RP0,0x0000 ; ahn8_fs.c:538      LDI16 RP0,0
.org 0x4A86
    BEQ +2 ; ahn8_fs.c:539      BEQ +2
.org 0x4A88
    INC16 RP0 ; ahn8_fs.c:540      INC16 RP0
.org 0x4A8A
    JR +4 ; ahn8_fs.c:541      JR L_68
.org 0x4A8C
    LDI16 RP0,0x0000 ; ahn8_fs.c:543      LDI16 RP0,0
.org 0x4A90
    OR R0,R1 ; ahn8_fs.c:545      OR R0,R1
.org 0x4A92
    BNE +33 ; ahn8_fs.c:546      BNE L_65
.org 0x4A94
    LDI16 RP0,0x0008 ; ahn8_fs.c:548      LDI16 RP0,8
.org 0x4A98
    ADD16 RP0,RP3 ; ahn8_fs.c:549      ADD16 RP0,RP3
.org 0x4A9A
    PUSH16 RP0 ; ahn8_fs.c:550      PUSH16 RP0
.org 0x4A9C
    LDI16 RP0,0x0010 ; ahn8_fs.c:551      LDI16 RP0,16
.org 0x4AA0
    ADD16 RP0,RP3 ; ahn8_fs.c:552      ADD16 RP0,RP3
.org 0x4AA2
    PUSH16 RP0 ; ahn8_fs.c:553      PUSH16 RP0
.org 0x4AA4
    CALL 0x5714 ; ahn8_fs.c:554      CALL fn_lt32_61
.org 0x4AA7
    ADJSP +4 ; ahn8_fs.c:555      ADJSP +4
.org 0x4AA9
    OR R0,R1 ; ahn8_fs.c:556      OR R0,R1
.org 0x4AAB
    LDI16 RP0,0x0000 ; ahn8_fs.c:557      LDI16 RP0,0
.org 0x4AAF
    BEQ +2 ; ahn8_fs.c:558      BEQ +2
.org 0x4AB1
    INC16 RP0 ; ahn8_fs.c:559      INC16 RP0
.org 0x4AB3
    JR +4 ; ahn8_fs.c:560      JR L_66
.org 0x4AB5
    LDI16 RP0,0x0001 ; ahn8_fs.c:562      LDI16 RP0,1
.org 0x4AB9
    OR R0,R1 ; ahn8_fs.c:564      OR R0,R1
.org 0x4ABB
    BEQ +7 ; ahn8_fs.c:565      BEQ L_63
.org 0x4ABD
    LDI16 RP0,0x0101 ; ahn8_fs.c:567      LDI16 RP0,0x0101
.org 0x4AC1
    JMP 0x4D62 ; ahn8_fs.c:568      JMP L_1
.org 0x4AC4
    LDI16 RP0,0x8B0D ; ahn8_fs.c:571      LDI16 RP0,g_volume_end_516
.org 0x4AC8
    PUSH16 RP0 ; ahn8_fs.c:572      PUSH16 RP0
.org 0x4ACA
    LDI16 RP0,0x8B09 ; ahn8_fs.c:573      LDI16 RP0,g_partition_512
.org 0x4ACE
    PUSH16 RP0 ; ahn8_fs.c:574      PUSH16 RP0
.org 0x4AD0
    LDI16 RP0,0x0010 ; ahn8_fs.c:575      LDI16 RP0,16
.org 0x4AD4
    ADD16 RP0,RP3 ; ahn8_fs.c:576      ADD16 RP0,RP3
.org 0x4AD6
    PUSH16 RP0 ; ahn8_fs.c:577      PUSH16 RP0
.org 0x4AD8
    CALL 0x57A4 ; ahn8_fs.c:578      CALL fn_add32_62
.org 0x4ADB
    ADJSP +6 ; ahn8_fs.c:579      ADJSP +6
.org 0x4ADD
    OR R0,R1 ; ahn8_fs.c:580      OR R0,R1
.org 0x4ADF
    BEQ +7 ; ahn8_fs.c:581      BEQ L_69
.org 0x4AE1
    LDI16 RP0,0x0101 ; ahn8_fs.c:583      LDI16 RP0,0x0101
.org 0x4AE5
    JMP 0x4D62 ; ahn8_fs.c:584      JMP L_1
.org 0x4AE8
    LDI16 RP0,0x8B11 ; ahn8_fs.c:587      LDI16 RP0,g_fat_start_520
.org 0x4AEC
    PUSH16 RP0 ; ahn8_fs.c:588      PUSH16 RP0
.org 0x4AEE
    LDI16 RP0,0x8B09 ; ahn8_fs.c:589      LDI16 RP0,g_partition_512
.org 0x4AF2
    PUSH16 RP0 ; ahn8_fs.c:590      PUSH16 RP0
.org 0x4AF4
    CALL 0x564E ; ahn8_fs.c:591      CALL fn_copy32_59
.org 0x4AF7
    ADJSP +4 ; ahn8_fs.c:592      ADJSP +4
.org 0x4AF9
    LDI16 RP0,0x8B11 ; ahn8_fs.c:593      LDI16 RP0,g_fat_start_520
.org 0x4AFD
    PUSH16 RP0 ; ahn8_fs.c:594      PUSH16 RP0
.org 0x4AFF
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:595      LDXI16 RP0,[RP3+34]
.org 0x4B02
    PUSH16 RP0 ; ahn8_fs.c:596      PUSH16 RP0
.org 0x4B04
    CALL 0x58A5 ; ahn8_fs.c:597      CALL fn_add16_63
.org 0x4B07
    ADJSP +4 ; ahn8_fs.c:598      ADJSP +4
.org 0x4B09
    OR R0,R1 ; ahn8_fs.c:599      OR R0,R1
.org 0x4B0B
    BEQ +7 ; ahn8_fs.c:600      BEQ L_71
.org 0x4B0D
    LDI16 RP0,0x0101 ; ahn8_fs.c:602      LDI16 RP0,0x0101
.org 0x4B11
    JMP 0x4D62 ; ahn8_fs.c:603      JMP L_1
.org 0x4B14
    LDI16 RP0,0x0018 ; ahn8_fs.c:606      LDI16 RP0,24
.org 0x4B18
    ADD16 RP0,RP3 ; ahn8_fs.c:607      ADD16 RP0,RP3
.org 0x4B1A
    PUSH16 RP0 ; ahn8_fs.c:608      PUSH16 RP0
.org 0x4B1C
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:609      LDXI16 RP0,[RP3+34]
.org 0x4B1F
    PUSH16 RP0 ; ahn8_fs.c:610      PUSH16 RP0
.org 0x4B21
    LDI16 RP0,0x0000 ; ahn8_fs.c:611      LDI16 RP0,0x0000
.org 0x4B25
    PUSH16 RP0 ; ahn8_fs.c:612      PUSH16 RP0
.org 0x4B27
    CALL 0x5602 ; ahn8_fs.c:613      CALL fn_set32_58
.org 0x4B2A
    ADJSP +6 ; ahn8_fs.c:614      ADJSP +6
.org 0x4B2C
    LDI16 RP0,0x0000 ; ahn8_fs.c:616      LDI16 RP0,0x0000
.org 0x4B30
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:617      STXI16 [RP3+38],RP0
.org 0x4B33
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:619      LDXI16 RP0,[RP3+38]
.org 0x4B36
    LDXI16 RP1,[RP3+36] ; ahn8_fs.c:620      LDXI16 RP1,[RP3+36]
.org 0x4B39
    CMP16 RP0,RP1 ; ahn8_fs.c:621      CMP16 RP0,RP1
.org 0x4B3B
    BHS +52 ; ahn8_fs.c:622      BHS L_76
.org 0x4B3D
    LDI16 RP0,0x0018 ; ahn8_fs.c:624      LDI16 RP0,24
.org 0x4B41
    ADD16 RP0,RP3 ; ahn8_fs.c:625      ADD16 RP0,RP3
.org 0x4B43
    PUSH16 RP0 ; ahn8_fs.c:626      PUSH16 RP0
.org 0x4B45
    LDI16 RP0,0x0018 ; ahn8_fs.c:627      LDI16 RP0,24
.org 0x4B49
    ADD16 RP0,RP3 ; ahn8_fs.c:628      ADD16 RP0,RP3
.org 0x4B4B
    PUSH16 RP0 ; ahn8_fs.c:629      PUSH16 RP0
.org 0x4B4D
    LDI16 RP0,0x8B15 ; ahn8_fs.c:630      LDI16 RP0,g_fat_size_524
.org 0x4B51
    PUSH16 RP0 ; ahn8_fs.c:631      PUSH16 RP0
.org 0x4B53
    CALL 0x57A4 ; ahn8_fs.c:632      CALL fn_add32_62
.org 0x4B56
    ADJSP +6 ; ahn8_fs.c:633      ADJSP +6
.org 0x4B58
    OR R0,R1 ; ahn8_fs.c:634      OR R0,R1
.org 0x4B5A
    BEQ +7 ; ahn8_fs.c:635      BEQ L_77
.org 0x4B5C
    LDI16 RP0,0x0101 ; ahn8_fs.c:637      LDI16 RP0,0x0101
.org 0x4B60
    JMP 0x4D62 ; ahn8_fs.c:638      JMP L_1
.org 0x4B63
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:641      LDXI16 RP0,[RP3+38]
.org 0x4B66
    MOV16 RP2,RP0 ; ahn8_fs.c:642      MOV16 RP2,RP0
.org 0x4B68
    INC16 RP0 ; ahn8_fs.c:643      INC16 RP0
.org 0x4B6A
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:644      STXI16 [RP3+38],RP0
.org 0x4B6D
    MOV16 RP0,RP2 ; ahn8_fs.c:645      MOV16 RP0,RP2
.org 0x4B6F
    JR -62 ; ahn8_fs.c:646      JR L_74
.org 0x4B71
    LDI16 RP0,0x0018 ; ahn8_fs.c:650      LDI16 RP0,24
.org 0x4B75
    ADD16 RP0,RP3 ; ahn8_fs.c:651      ADD16 RP0,RP3
.org 0x4B77
    PUSH16 RP0 ; ahn8_fs.c:652      PUSH16 RP0
.org 0x4B79
    LDI16 RP0,0x0010 ; ahn8_fs.c:653      LDI16 RP0,16
.org 0x4B7D
    ADD16 RP0,RP3 ; ahn8_fs.c:654      ADD16 RP0,RP3
.org 0x4B7F
    PUSH16 RP0 ; ahn8_fs.c:655      PUSH16 RP0
.org 0x4B81
    CALL 0x5714 ; ahn8_fs.c:656      CALL fn_lt32_61
.org 0x4B84
    ADJSP +4 ; ahn8_fs.c:657      ADJSP +4
.org 0x4B86
    OR R0,R1 ; ahn8_fs.c:658      OR R0,R1
.org 0x4B88
    LDI16 RP0,0x0000 ; ahn8_fs.c:659      LDI16 RP0,0
.org 0x4B8C
    BNE +2 ; ahn8_fs.c:660      BNE +2
.org 0x4B8E
    INC16 RP0 ; ahn8_fs.c:661      INC16 RP0
.org 0x4B90
    OR R0,R1 ; ahn8_fs.c:662      OR R0,R1
.org 0x4B92
    BNE +37 ; ahn8_fs.c:663      BNE L_81
.org 0x4B94
    LDI16 RP0,0x8B19 ; ahn8_fs.c:665      LDI16 RP0,g_data_start_528
.org 0x4B98
    PUSH16 RP0 ; ahn8_fs.c:666      PUSH16 RP0
.org 0x4B9A
    LDI16 RP0,0x8B09 ; ahn8_fs.c:667      LDI16 RP0,g_partition_512
.org 0x4B9E
    PUSH16 RP0 ; ahn8_fs.c:668      PUSH16 RP0
.org 0x4BA0
    LDI16 RP0,0x0018 ; ahn8_fs.c:669      LDI16 RP0,24
.org 0x4BA4
    ADD16 RP0,RP3 ; ahn8_fs.c:670      ADD16 RP0,RP3
.org 0x4BA6
    PUSH16 RP0 ; ahn8_fs.c:671      PUSH16 RP0
.org 0x4BA8
    CALL 0x57A4 ; ahn8_fs.c:672      CALL fn_add32_62
.org 0x4BAB
    ADJSP +6 ; ahn8_fs.c:673      ADJSP +6
.org 0x4BAD
    OR R0,R1 ; ahn8_fs.c:674      OR R0,R1
.org 0x4BAF
    LDI16 RP0,0x0000 ; ahn8_fs.c:675      LDI16 RP0,0
.org 0x4BB3
    BEQ +2 ; ahn8_fs.c:676      BEQ +2
.org 0x4BB5
    INC16 RP0 ; ahn8_fs.c:677      INC16 RP0
.org 0x4BB7
    JR +4 ; ahn8_fs.c:678      JR L_82
.org 0x4BB9
    LDI16 RP0,0x0001 ; ahn8_fs.c:680      LDI16 RP0,1
.org 0x4BBD
    OR R0,R1 ; ahn8_fs.c:682      OR R0,R1
.org 0x4BBF
    BEQ +7 ; ahn8_fs.c:683      BEQ L_79
.org 0x4BC1
    LDI16 RP0,0x0101 ; ahn8_fs.c:685      LDI16 RP0,0x0101
.org 0x4BC5
    JMP 0x4D62 ; ahn8_fs.c:686      JMP L_1
.org 0x4BC8
    LDI16 RP0,0x0014 ; ahn8_fs.c:689      LDI16 RP0,20
.org 0x4BCC
    ADD16 RP0,RP3 ; ahn8_fs.c:690      ADD16 RP0,RP3
.org 0x4BCE
    PUSH16 RP0 ; ahn8_fs.c:691      PUSH16 RP0
.org 0x4BD0
    LDI16 RP0,0x0010 ; ahn8_fs.c:692      LDI16 RP0,16
.org 0x4BD4
    ADD16 RP0,RP3 ; ahn8_fs.c:693      ADD16 RP0,RP3
.org 0x4BD6
    PUSH16 RP0 ; ahn8_fs.c:694      PUSH16 RP0
.org 0x4BD8
    LDI16 RP0,0x0018 ; ahn8_fs.c:695      LDI16 RP0,24
.org 0x4BDC
    ADD16 RP0,RP3 ; ahn8_fs.c:696      ADD16 RP0,RP3
.org 0x4BDE
    PUSH16 RP0 ; ahn8_fs.c:697      PUSH16 RP0
.org 0x4BE0
    CALL 0x5933 ; ahn8_fs.c:698      CALL fn_sub32_64
.org 0x4BE3
    ADJSP +6 ; ahn8_fs.c:699      ADJSP +6
.org 0x4BE5
    LD16 RP0,[0x8B31] ; ahn8_fs.c:701      LD16 RP0,[g_spc_552]
.org 0x4BE9
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:702      STXI16 [RP3+38],RP0
.org 0x4BEC
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:704      LDXI16 RP0,[RP3+38]
.org 0x4BEF
    LDI16 RP1,0x0001 ; ahn8_fs.c:705      LDI16 RP1,0x0001
.org 0x4BF3
    CMP16 RP0,RP1 ; ahn8_fs.c:706      CMP16 RP0,RP1
.org 0x4BF5
    BLS +25 ; ahn8_fs.c:707      BLS L_86
.org 0x4BF7
    LDI16 RP0,0x0014 ; ahn8_fs.c:709      LDI16 RP0,20
.org 0x4BFB
    ADD16 RP0,RP3 ; ahn8_fs.c:710      ADD16 RP0,RP3
.org 0x4BFD
    PUSH16 RP0 ; ahn8_fs.c:711      PUSH16 RP0
.org 0x4BFF
    CALL 0x59D9 ; ahn8_fs.c:712      CALL fn_shr32_65
.org 0x4C02
    ADJSP +2 ; ahn8_fs.c:713      ADJSP +2
.org 0x4C04
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:715      LDXI16 RP0,[RP3+38]
.org 0x4C07
    SHR R1 ; ahn8_fs.c:716      SHR R1
.org 0x4C09
    RCR R0 ; ahn8_fs.c:717      RCR R0
.org 0x4C0B
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:718      STXI16 [RP3+38],RP0
.org 0x4C0E
    JR -36 ; ahn8_fs.c:719      JR L_84
.org 0x4C10
    LDI16 RP0,0x001C ; ahn8_fs.c:723      LDI16 RP0,28
.org 0x4C14
    ADD16 RP0,RP3 ; ahn8_fs.c:724      ADD16 RP0,RP3
.org 0x4C16
    PUSH16 RP0 ; ahn8_fs.c:725      PUSH16 RP0
.org 0x4C18
    LDI16 RP0,0xFFF5 ; ahn8_fs.c:726      LDI16 RP0,0xFFF5
.org 0x4C1C
    PUSH16 RP0 ; ahn8_fs.c:727      PUSH16 RP0
.org 0x4C1E
    LDI16 RP0,0x0000 ; ahn8_fs.c:728      LDI16 RP0,0x0000
.org 0x4C22
    PUSH16 RP0 ; ahn8_fs.c:729      PUSH16 RP0
.org 0x4C24
    CALL 0x5602 ; ahn8_fs.c:730      CALL fn_set32_58
.org 0x4C27
    ADJSP +6 ; ahn8_fs.c:731      ADJSP +6
.org 0x4C29
    LDI16 RP0,0x0014 ; ahn8_fs.c:733      LDI16 RP0,20
.org 0x4C2D
    ADD16 RP0,RP3 ; ahn8_fs.c:734      ADD16 RP0,RP3
.org 0x4C2F
    PUSH16 RP0 ; ahn8_fs.c:735      PUSH16 RP0
.org 0x4C31
    LDI16 RP0,0x001C ; ahn8_fs.c:736      LDI16 RP0,28
.org 0x4C35
    ADD16 RP0,RP3 ; ahn8_fs.c:737      ADD16 RP0,RP3
.org 0x4C37
    PUSH16 RP0 ; ahn8_fs.c:738      PUSH16 RP0
.org 0x4C39
    CALL 0x5714 ; ahn8_fs.c:739      CALL fn_lt32_61
.org 0x4C3C
    ADJSP +4 ; ahn8_fs.c:740      ADJSP +4
.org 0x4C3E
    OR R0,R1 ; ahn8_fs.c:741      OR R0,R1
.org 0x4C40
    BNE +42 ; ahn8_fs.c:742      BNE L_89
.org 0x4C42
    LDI16 RP0,0x0014 ; ahn8_fs.c:744      LDI16 RP0,20
.org 0x4C46
    ADD16 RP0,RP3 ; ahn8_fs.c:745      ADD16 RP0,RP3
.org 0x4C48
    LDI16 RP1,0x0002 ; ahn8_fs.c:746      LDI16 RP1,2
.org 0x4C4C
    ADD16 RP0,RP1 ; ahn8_fs.c:747      ADD16 RP0,RP1
.org 0x4C4E
    LDX16 RP0,[RP0] ; ahn8_fs.c:748      LDX16 RP0,[RP0]
.org 0x4C50
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:749      LDI16 RP1,0x0FF0
.org 0x4C54
    CMP16 RP0,RP1 ; ahn8_fs.c:750      CMP16 RP0,RP1
.org 0x4C56
    LDI16 RP0,0x0001 ; ahn8_fs.c:751      LDI16 RP0,1
.org 0x4C5A
    BHS +4 ; ahn8_fs.c:752      BHS +4
.org 0x4C5C
    LDI16 RP0,0x0000 ; ahn8_fs.c:753      LDI16 RP0,0
.org 0x4C60
    OR R0,R1 ; ahn8_fs.c:754      OR R0,R1
.org 0x4C62
    LDI16 RP0,0x0000 ; ahn8_fs.c:755      LDI16 RP0,0
.org 0x4C66
    BEQ +2 ; ahn8_fs.c:756      BEQ +2
.org 0x4C68
    INC16 RP0 ; ahn8_fs.c:757      INC16 RP0
.org 0x4C6A
    JR +4 ; ahn8_fs.c:758      JR L_90
.org 0x4C6C
    LDI16 RP0,0x0001 ; ahn8_fs.c:760      LDI16 RP0,1
.org 0x4C70
    OR R0,R1 ; ahn8_fs.c:762      OR R0,R1
.org 0x4C72
    BEQ +7 ; ahn8_fs.c:763      BEQ L_87
.org 0x4C74
    LDI16 RP0,0x0101 ; ahn8_fs.c:765      LDI16 RP0,0x0101
.org 0x4C78
    JMP 0x4D62 ; ahn8_fs.c:766      JMP L_1
.org 0x4C7B
    LDI16 RP0,0x8B1D ; ahn8_fs.c:769      LDI16 RP0,g_last_cluster_532
.org 0x4C7F
    PUSH16 RP0 ; ahn8_fs.c:770      PUSH16 RP0
.org 0x4C81
    LDI16 RP0,0x0014 ; ahn8_fs.c:771      LDI16 RP0,20
.org 0x4C85
    ADD16 RP0,RP3 ; ahn8_fs.c:772      ADD16 RP0,RP3
.org 0x4C87
    PUSH16 RP0 ; ahn8_fs.c:773      PUSH16 RP0
.org 0x4C89
    CALL 0x564E ; ahn8_fs.c:774      CALL fn_copy32_59
.org 0x4C8C
    ADJSP +4 ; ahn8_fs.c:775      ADJSP +4
.org 0x4C8E
    LDI16 RP0,0x8B1D ; ahn8_fs.c:776      LDI16 RP0,g_last_cluster_532
.org 0x4C92
    PUSH16 RP0 ; ahn8_fs.c:777      PUSH16 RP0
.org 0x4C94
    LDI16 RP0,0x0001 ; ahn8_fs.c:778      LDI16 RP0,0x0001
.org 0x4C98
    PUSH16 RP0 ; ahn8_fs.c:779      PUSH16 RP0
.org 0x4C9A
    CALL 0x58A5 ; ahn8_fs.c:780      CALL fn_add16_63
.org 0x4C9D
    ADJSP +4 ; ahn8_fs.c:781      ADJSP +4
.org 0x4C9F
    OR R0,R1 ; ahn8_fs.c:782      OR R0,R1
.org 0x4CA1
    BNE +33 ; ahn8_fs.c:783      BNE L_93
.org 0x4CA3
    LDI16 RP0,0x8B21 ; ahn8_fs.c:785      LDI16 RP0,g_root_536
.org 0x4CA7
    PUSH16 RP0 ; ahn8_fs.c:786      PUSH16 RP0
.org 0x4CA9
    CALL 0x5B93 ; ahn8_fs.c:787      CALL fn_legal_cluster_68
.org 0x4CAC
    ADJSP +2 ; ahn8_fs.c:788      ADJSP +2
.org 0x4CAE
    OR R0,R1 ; ahn8_fs.c:789      OR R0,R1
.org 0x4CB0
    LDI16 RP0,0x0000 ; ahn8_fs.c:790      LDI16 RP0,0
.org 0x4CB4
    BNE +2 ; ahn8_fs.c:791      BNE +2
.org 0x4CB6
    INC16 RP0 ; ahn8_fs.c:792      INC16 RP0
.org 0x4CB8
    OR R0,R1 ; ahn8_fs.c:793      OR R0,R1
.org 0x4CBA
    LDI16 RP0,0x0000 ; ahn8_fs.c:794      LDI16 RP0,0
.org 0x4CBE
    BEQ +2 ; ahn8_fs.c:795      BEQ +2
.org 0x4CC0
    INC16 RP0 ; ahn8_fs.c:796      INC16 RP0
.org 0x4CC2
    JR +4 ; ahn8_fs.c:797      JR L_94
.org 0x4CC4
    LDI16 RP0,0x0001 ; ahn8_fs.c:799      LDI16 RP0,1
.org 0x4CC8
    OR R0,R1 ; ahn8_fs.c:801      OR R0,R1
.org 0x4CCA
    BEQ +7 ; ahn8_fs.c:802      BEQ L_91
.org 0x4CCC
    LDI16 RP0,0x0101 ; ahn8_fs.c:804      LDI16 RP0,0x0101
.org 0x4CD0
    JMP 0x4D62 ; ahn8_fs.c:805      JMP L_1
.org 0x4CD3
    LDI16 RP0,0x001C ; ahn8_fs.c:808      LDI16 RP0,28
.org 0x4CD7
    ADD16 RP0,RP3 ; ahn8_fs.c:809      ADD16 RP0,RP3
.org 0x4CD9
    PUSH16 RP0 ; ahn8_fs.c:810      PUSH16 RP0
.org 0x4CDB
    LDI16 RP0,0x8B1D ; ahn8_fs.c:811      LDI16 RP0,g_last_cluster_532
.org 0x4CDF
    PUSH16 RP0 ; ahn8_fs.c:812      PUSH16 RP0
.org 0x4CE1
    CALL 0x564E ; ahn8_fs.c:813      CALL fn_copy32_59
.org 0x4CE4
    ADJSP +4 ; ahn8_fs.c:814      ADJSP +4
.org 0x4CE6
    LDI16 RP0,0x001C ; ahn8_fs.c:815      LDI16 RP0,28
.org 0x4CEA
    ADD16 RP0,RP3 ; ahn8_fs.c:816      ADD16 RP0,RP3
.org 0x4CEC
    PUSH16 RP0 ; ahn8_fs.c:817      PUSH16 RP0
.org 0x4CEE
    LDI16 RP0,0x0080 ; ahn8_fs.c:818      LDI16 RP0,0x0080
.org 0x4CF2
    PUSH16 RP0 ; ahn8_fs.c:819      PUSH16 RP0
.org 0x4CF4
    CALL 0x58A5 ; ahn8_fs.c:820      CALL fn_add16_63
.org 0x4CF7
    ADJSP +4 ; ahn8_fs.c:821      ADJSP +4
.org 0x4CF9
    OR R0,R1 ; ahn8_fs.c:822      OR R0,R1
.org 0x4CFB
    BEQ +6 ; ahn8_fs.c:823      BEQ L_95
.org 0x4CFD
    LDI16 RP0,0x0101 ; ahn8_fs.c:825      LDI16 RP0,0x0101
.org 0x4D01
    JR +95 ; ahn8_fs.c:826      JR L_1
.org 0x4D03
    LDI16 RP0,0x0000 ; ahn8_fs.c:829      LDI16 RP0,0x0000
.org 0x4D07
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:830      STXI16 [RP3+38],RP0
.org 0x4D0A
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:832      LDXI16 RP0,[RP3+38]
.org 0x4D0D
    LDI16 RP1,0x0007 ; ahn8_fs.c:833      LDI16 RP1,0x0007
.org 0x4D11
    CMP16 RP0,RP1 ; ahn8_fs.c:834      CMP16 RP0,RP1
.org 0x4D13
    BHS +27 ; ahn8_fs.c:835      BHS L_100
.org 0x4D15
    LDI16 RP0,0x001C ; ahn8_fs.c:837      LDI16 RP0,28
.org 0x4D19
    ADD16 RP0,RP3 ; ahn8_fs.c:838      ADD16 RP0,RP3
.org 0x4D1B
    PUSH16 RP0 ; ahn8_fs.c:839      PUSH16 RP0
.org 0x4D1D
    CALL 0x59D9 ; ahn8_fs.c:840      CALL fn_shr32_65
.org 0x4D20
    ADJSP +2 ; ahn8_fs.c:841      ADJSP +2
.org 0x4D22
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:843      LDXI16 RP0,[RP3+38]
.org 0x4D25
    MOV16 RP2,RP0 ; ahn8_fs.c:844      MOV16 RP2,RP0
.org 0x4D27
    INC16 RP0 ; ahn8_fs.c:845      INC16 RP0
.org 0x4D29
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:846      STXI16 [RP3+38],RP0
.org 0x4D2C
    MOV16 RP0,RP2 ; ahn8_fs.c:847      MOV16 RP0,RP2
.org 0x4D2E
    JR -38 ; ahn8_fs.c:848      JR L_98
.org 0x4D30
    LDI16 RP0,0x8B15 ; ahn8_fs.c:852      LDI16 RP0,g_fat_size_524
.org 0x4D34
    PUSH16 RP0 ; ahn8_fs.c:853      PUSH16 RP0
.org 0x4D36
    LDI16 RP0,0x001C ; ahn8_fs.c:854      LDI16 RP0,28
.org 0x4D3A
    ADD16 RP0,RP3 ; ahn8_fs.c:855      ADD16 RP0,RP3
.org 0x4D3C
    PUSH16 RP0 ; ahn8_fs.c:856      PUSH16 RP0
.org 0x4D3E
    CALL 0x5714 ; ahn8_fs.c:857      CALL fn_lt32_61
.org 0x4D41
    ADJSP +4 ; ahn8_fs.c:858      ADJSP +4
.org 0x4D43
    OR R0,R1 ; ahn8_fs.c:859      OR R0,R1
.org 0x4D45
    BEQ +6 ; ahn8_fs.c:860      BEQ L_101
.org 0x4D47
    LDI16 RP0,0x0101 ; ahn8_fs.c:862      LDI16 RP0,0x0101
.org 0x4D4B
    JR +21 ; ahn8_fs.c:863      JR L_1
.org 0x4D4D
    LDI16 RP0,0x0001 ; ahn8_fs.c:866      LDI16 RP0,0x0001
.org 0x4D51
    LDI R1,0x00 ; ahn8_fs.c:867      LDI R1,0
.org 0x4D54
    ST [0x8B3B],R0 ; ahn8_fs.c:868      ST [g_mounted_562+0],R0
.org 0x4D58
    LDI16 RP0,0x0000 ; ahn8_fs.c:869      LDI16 RP0,0x0000
.org 0x4D5C
    JR +4 ; ahn8_fs.c:870      JR L_1
.org 0x4D5E
    LDI16 RP0,0x0000 ; ahn8_fs.c:872      LDI16 RP0,0
.org 0x4D62
    LDI16 RP1,0x002A ; ahn8_fs.c:874      LDI16 RP1,42
.org 0x4D66
    ADD16 RP3,RP1 ; ahn8_fs.c:875      ADD16 RP3,RP1
.org 0x4D68
    RET ; ahn8_fs.c:876      RET
.org 0x4D69
    LDI16 RP1,0x000C ; ahn8_fs.c:880      LDI16 RP1,12
.org 0x4D6D
    SUB16 RP3,RP1 ; ahn8_fs.c:881      SUB16 RP3,RP1
.org 0x4D6F
    LDI16 RP1,0xA000 ; ahn8_fs.c:882      LDI16 RP1,0xA000
.org 0x4D73
    CMP16 RP3,RP1 ; ahn8_fs.c:883      CMP16 RP3,RP1
.org 0x4D75
    BHS +3 ; ahn8_fs.c:884      BHS +3
.org 0x4D77
    JMP 0x608E ; ahn8_fs.c:885      JMP __frame_fault
.org 0x4D7A
    LDI16 RP0,0x8B21 ; ahn8_fs.c:888      LDI16 RP0,g_root_536
.org 0x4D7E
    LDX16 RP0,[RP0] ; ahn8_fs.c:889      LDX16 RP0,[RP0]
.org 0x4D80
    PUSH16 RP0 ; ahn8_fs.c:890      PUSH16 RP0
.org 0x4D82
    LDI16 RP0,0x8B21 ; ahn8_fs.c:891      LDI16 RP0,g_root_536
.org 0x4D86
    LDI16 RP1,0x0002 ; ahn8_fs.c:892      LDI16 RP1,2
.org 0x4D8A
    ADD16 RP0,RP1 ; ahn8_fs.c:893      ADD16 RP0,RP1
.org 0x4D8C
    LDX16 RP0,[RP0] ; ahn8_fs.c:894      LDX16 RP0,[RP0]
.org 0x4D8E
    PUSH16 RP0 ; ahn8_fs.c:895      PUSH16 RP0
.org 0x4D90
    LDI16 RP0,0x0001 ; ahn8_fs.c:896      LDI16 RP0,0x0001
.org 0x4D94
    PUSH16 RP0 ; ahn8_fs.c:897      PUSH16 RP0
.org 0x4D96
    CALL 0x5FE4 ; ahn8_fs.c:898      CALL fn_make_cursor_72
.org 0x4D99
    ADJSP +6 ; ahn8_fs.c:899      ADJSP +6
.org 0x4D9B
    JR +4 ; ahn8_fs.c:900      JR L_103
.org 0x4D9D
    LDI16 RP0,0x0000 ; ahn8_fs.c:902      LDI16 RP0,0
.org 0x4DA1
    LDI16 RP1,0x000C ; ahn8_fs.c:904      LDI16 RP1,12
.org 0x4DA5
    ADD16 RP3,RP1 ; ahn8_fs.c:905      ADD16 RP3,RP1
.org 0x4DA7
    RET ; ahn8_fs.c:906      RET
.org 0x4DA8
    LDI16 RP1,0x000C ; ahn8_fs.c:910      LDI16 RP1,12
.org 0x4DAC
    SUB16 RP3,RP1 ; ahn8_fs.c:911      SUB16 RP3,RP1
.org 0x4DAE
    LDI16 RP1,0xA000 ; ahn8_fs.c:912      LDI16 RP1,0xA000
.org 0x4DB2
    CMP16 RP3,RP1 ; ahn8_fs.c:913      CMP16 RP3,RP1
.org 0x4DB4
    BHS +3 ; ahn8_fs.c:914      BHS +3
.org 0x4DB6
    JMP 0x608E ; ahn8_fs.c:915      JMP __frame_fault
.org 0x4DB9
    LDS16 RP0,[SP+2] ; ahn8_fs.c:916      LDS16 RP0,[SP+2]
.org 0x4DBC
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:917      STXI16 [RP3+0],RP0
.org 0x4DBF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:920      LDXI16 RP0,[RP3+0]
.org 0x4DC2
    LDI16 RP1,0x000D ; ahn8_fs.c:921      LDI16 RP1,13
.org 0x4DC6
    ADD16 RP0,RP1 ; ahn8_fs.c:922      ADD16 RP0,RP1
.org 0x4DC8
    LDX R0,[RP0] ; ahn8_fs.c:923      LDX R0,[RP0]
.org 0x4DCA
    LDI R1,0x00 ; ahn8_fs.c:924      LDI R1,0
.org 0x4DCD
    ANDI R0,0x10 ; ahn8_fs.c:925      ANDI R0,16
.org 0x4DD0
    LDI R1,0x00 ; ahn8_fs.c:926      LDI R1,0
.org 0x4DD3
    OR R0,R1 ; ahn8_fs.c:927      OR R0,R1
.org 0x4DD5
    LDI16 RP0,0x0000 ; ahn8_fs.c:928      LDI16 RP0,0
.org 0x4DD9
    BNE +2 ; ahn8_fs.c:929      BNE +2
.org 0x4DDB
    INC16 RP0 ; ahn8_fs.c:930      INC16 RP0
.org 0x4DDD
    OR R0,R1 ; ahn8_fs.c:931      OR R0,R1
.org 0x4DDF
    BEQ +6 ; ahn8_fs.c:932      BEQ L_109
.org 0x4DE1
    LDI16 RP0,0x0101 ; ahn8_fs.c:934      LDI16 RP0,0x0101
.org 0x4DE5
    JR +43 ; ahn8_fs.c:935      JR L_106
.org 0x4DE7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:938      LDXI16 RP0,[RP3+0]
.org 0x4DEA
    LDI16 RP1,0x000E ; ahn8_fs.c:939      LDI16 RP1,14
.org 0x4DEE
    ADD16 RP0,RP1 ; ahn8_fs.c:940      ADD16 RP0,RP1
.org 0x4DF0
    LDX16 RP0,[RP0] ; ahn8_fs.c:941      LDX16 RP0,[RP0]
.org 0x4DF2
    PUSH16 RP0 ; ahn8_fs.c:942      PUSH16 RP0
.org 0x4DF4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:943      LDXI16 RP0,[RP3+0]
.org 0x4DF7
    LDI16 RP1,0x0010 ; ahn8_fs.c:944      LDI16 RP1,16
.org 0x4DFB
    ADD16 RP0,RP1 ; ahn8_fs.c:945      ADD16 RP0,RP1
.org 0x4DFD
    LDX16 RP0,[RP0] ; ahn8_fs.c:946      LDX16 RP0,[RP0]
.org 0x4DFF
    PUSH16 RP0 ; ahn8_fs.c:947      PUSH16 RP0
.org 0x4E01
    LDI16 RP0,0x0001 ; ahn8_fs.c:948      LDI16 RP0,0x0001
.org 0x4E05
    PUSH16 RP0 ; ahn8_fs.c:949      PUSH16 RP0
.org 0x4E07
    CALL 0x5FE4 ; ahn8_fs.c:950      CALL fn_make_cursor_72
.org 0x4E0A
    ADJSP +6 ; ahn8_fs.c:951      ADJSP +6
.org 0x4E0C
    JR +4 ; ahn8_fs.c:952      JR L_106
.org 0x4E0E
    LDI16 RP0,0x0000 ; ahn8_fs.c:954      LDI16 RP0,0
.org 0x4E12
    LDI16 RP1,0x000C ; ahn8_fs.c:956      LDI16 RP1,12
.org 0x4E16
    ADD16 RP3,RP1 ; ahn8_fs.c:957      ADD16 RP3,RP1
.org 0x4E18
    RET ; ahn8_fs.c:958      RET
.org 0x4E19
    LDI16 RP1,0x000C ; ahn8_fs.c:962      LDI16 RP1,12
.org 0x4E1D
    SUB16 RP3,RP1 ; ahn8_fs.c:963      SUB16 RP3,RP1
.org 0x4E1F
    LDI16 RP1,0xA000 ; ahn8_fs.c:964      LDI16 RP1,0xA000
.org 0x4E23
    CMP16 RP3,RP1 ; ahn8_fs.c:965      CMP16 RP3,RP1
.org 0x4E25
    BHS +3 ; ahn8_fs.c:966      BHS +3
.org 0x4E27
    JMP 0x608E ; ahn8_fs.c:967      JMP __frame_fault
.org 0x4E2A
    LDS16 RP0,[SP+2] ; ahn8_fs.c:968      LDS16 RP0,[SP+2]
.org 0x4E2D
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:969      STXI16 [RP3+0],RP0
.org 0x4E30
    LD16 RP0,[0x8B33] ; ahn8_fs.c:978      LD16 RP0,[g_mode_554]
.org 0x4E34
    LDI16 RP1,0x0001 ; ahn8_fs.c:979      LDI16 RP1,0x0001
.org 0x4E38
    CMP16 RP0,RP1 ; ahn8_fs.c:980      CMP16 RP0,RP1
.org 0x4E3A
    BEQ +7 ; ahn8_fs.c:981      BEQ L_120
.org 0x4E3C
    LDI16 RP0,0x0103 ; ahn8_fs.c:983      LDI16 RP0,0x0103
.org 0x4E40
    JMP 0x51C2 ; ahn8_fs.c:984      JMP L_111
.org 0x4E43
    CALL 0x5F69 ; ahn8_fs.c:988      CALL fn_cursor_block_71
.org 0x4E46
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:989      STXI16 [RP3+2],RP0
.org 0x4E49
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:990      LDXI16 RP0,[RP3+2]
.org 0x4E4C
    OR R0,R1 ; ahn8_fs.c:991      OR R0,R1
.org 0x4E4E
    BEQ +14 ; ahn8_fs.c:992      BEQ L_127
.org 0x4E50
    LDI16 RP0,0x0000 ; ahn8_fs.c:994      LDI16 RP0,0x0000
.org 0x4E54
    ST16 [0x8B33],RP0 ; ahn8_fs.c:995      ST16 [g_mode_554+0],RP0
.org 0x4E58
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:996      LDXI16 RP0,[RP3+2]
.org 0x4E5B
    JMP 0x51C2 ; ahn8_fs.c:997      JMP L_111
.org 0x4E5E
    LD16 RP0,[0x8B37] ; ahn8_fs.c:1001      LD16 RP0,[g_offset_558]
.org 0x4E62
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1002      STXI16 [RP3+4],RP0
.org 0x4E65
    LD16 RP0,[0x8B37] ; ahn8_fs.c:1003      LD16 RP0,[g_offset_558]
.org 0x4E69
    LDI16 RP1,0x0020 ; ahn8_fs.c:1004      LDI16 RP1,0x0020
.org 0x4E6D
    ADD16 RP0,RP1 ; ahn8_fs.c:1005      ADD16 RP0,RP1
.org 0x4E6F
    ST16 [0x8B37],RP0 ; ahn8_fs.c:1006      ST16 [g_offset_558+0],RP0
.org 0x4E73
    LDI16 RP0,0x8909 ; ahn8_fs.c:1007      LDI16 RP0,g_sector_0
.org 0x4E77
    LDXI16 RP1,[RP3+4] ; ahn8_fs.c:1008      LDXI16 RP1,[RP3+4]
.org 0x4E7A
    ADD16 RP0,RP1 ; ahn8_fs.c:1009      ADD16 RP0,RP1
.org 0x4E7C
    LDX R0,[RP0] ; ahn8_fs.c:1010      LDX R0,[RP0]
.org 0x4E7E
    LDI R1,0x00 ; ahn8_fs.c:1011      LDI R1,0
.org 0x4E81
    LDI R1,0x00 ; ahn8_fs.c:1012      LDI R1,0
.org 0x4E84
    STXI [RP3+10],R0 ; ahn8_fs.c:1013      STXI [RP3+10],R0
.org 0x4E87
    LDI16 RP0,0x8909 ; ahn8_fs.c:1014      LDI16 RP0,g_sector_0
.org 0x4E8B
    PUSH16 RP0 ; ahn8_fs.c:1015      PUSH16 RP0
.org 0x4E8D
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1016      LDXI16 RP0,[RP3+4]
.org 0x4E90
    LDI16 RP1,0x000B ; ahn8_fs.c:1017      LDI16 RP1,0x000B
.org 0x4E94
    ADD16 RP0,RP1 ; ahn8_fs.c:1018      ADD16 RP0,RP1
.org 0x4E96
    MOV16 RP1,RP0 ; ahn8_fs.c:1019      MOV16 RP1,RP0
.org 0x4E98
    POP16 RP0 ; ahn8_fs.c:1020      POP16 RP0
.org 0x4E9A
    ADD16 RP0,RP1 ; ahn8_fs.c:1021      ADD16 RP0,RP1
.org 0x4E9C
    LDX R0,[RP0] ; ahn8_fs.c:1022      LDX R0,[RP0]
.org 0x4E9E
    LDI R1,0x00 ; ahn8_fs.c:1023      LDI R1,0
.org 0x4EA1
    LDI R1,0x00 ; ahn8_fs.c:1024      LDI R1,0
.org 0x4EA4
    STXI [RP3+11],R0 ; ahn8_fs.c:1025      STXI [RP3+11],R0
.org 0x4EA7
    LDXI R0,[RP3+10] ; ahn8_fs.c:1027      LDXI R0,[RP3+10]
.org 0x4EAA
    LDI R1,0x00 ; ahn8_fs.c:1028      LDI R1,0
.org 0x4EAD
    OR R0,R1 ; ahn8_fs.c:1029      OR R0,R1
.org 0x4EAF
    BNE +15 ; ahn8_fs.c:1030      BNE L_130
.org 0x4EB1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1032      LDI16 RP0,0x0000
.org 0x4EB5
    ST16 [0x8B33],RP0 ; ahn8_fs.c:1033      ST16 [g_mode_554+0],RP0
.org 0x4EB9
    LDI16 RP0,0x0100 ; ahn8_fs.c:1034      LDI16 RP0,0x0100
.org 0x4EBD
    JMP 0x51C2 ; ahn8_fs.c:1035      JMP L_111
.org 0x4EC0
    LDXI R0,[RP3+10] ; ahn8_fs.c:1039      LDXI R0,[RP3+10]
.org 0x4EC3
    LDI R1,0x00 ; ahn8_fs.c:1040      LDI R1,0
.org 0x4EC6
    LDI16 RP1,0x00E5 ; ahn8_fs.c:1041      LDI16 RP1,0x00E5
.org 0x4ECA
    CMP16 RP0,RP1 ; ahn8_fs.c:1042      CMP16 RP0,RP1
.org 0x4ECC
    BEQ +34 ; ahn8_fs.c:1043      BEQ L_139
.org 0x4ECE
    LDXI R0,[RP3+10] ; ahn8_fs.c:1045      LDXI R0,[RP3+10]
.org 0x4ED1
    LDI R1,0x00 ; ahn8_fs.c:1046      LDI R1,0
.org 0x4ED4
    LDI16 RP1,0x002E ; ahn8_fs.c:1047      LDI16 RP1,0x002E
.org 0x4ED8
    CMP16 RP0,RP1 ; ahn8_fs.c:1048      CMP16 RP0,RP1
.org 0x4EDA
    LDI16 RP0,0x0001 ; ahn8_fs.c:1049      LDI16 RP0,1
.org 0x4EDE
    BEQ +4 ; ahn8_fs.c:1050      BEQ +4
.org 0x4EE0
    LDI16 RP0,0x0000 ; ahn8_fs.c:1051      LDI16 RP0,0
.org 0x4EE4
    OR R0,R1 ; ahn8_fs.c:1052      OR R0,R1
.org 0x4EE6
    LDI16 RP0,0x0000 ; ahn8_fs.c:1053      LDI16 RP0,0
.org 0x4EEA
    BEQ +2 ; ahn8_fs.c:1054      BEQ +2
.org 0x4EEC
    INC16 RP0 ; ahn8_fs.c:1055      INC16 RP0
.org 0x4EEE
    JR +4 ; ahn8_fs.c:1056      JR L_140
.org 0x4EF0
    LDI16 RP0,0x0001 ; ahn8_fs.c:1058      LDI16 RP0,1
.org 0x4EF4
    OR R0,R1 ; ahn8_fs.c:1060      OR R0,R1
.org 0x4EF6
    BNE +24 ; ahn8_fs.c:1061      BNE L_137
.org 0x4EF8
    LDXI R0,[RP3+11] ; ahn8_fs.c:1063      LDXI R0,[RP3+11]
.org 0x4EFB
    LDI R1,0x00 ; ahn8_fs.c:1064      LDI R1,0
.org 0x4EFE
    ANDI R0,0x08 ; ahn8_fs.c:1065      ANDI R0,8
.org 0x4F01
    LDI R1,0x00 ; ahn8_fs.c:1066      LDI R1,0
.org 0x4F04
    OR R0,R1 ; ahn8_fs.c:1067      OR R0,R1
.org 0x4F06
    LDI16 RP0,0x0000 ; ahn8_fs.c:1068      LDI16 RP0,0
.org 0x4F0A
    BEQ +2 ; ahn8_fs.c:1069      BEQ +2
.org 0x4F0C
    INC16 RP0 ; ahn8_fs.c:1070      INC16 RP0
.org 0x4F0E
    JR +4 ; ahn8_fs.c:1071      JR L_138
.org 0x4F10
    LDI16 RP0,0x0001 ; ahn8_fs.c:1073      LDI16 RP0,1
.org 0x4F14
    OR R0,R1 ; ahn8_fs.c:1075      OR R0,R1
.org 0x4F16
    BNE +34 ; ahn8_fs.c:1076      BNE L_135
.org 0x4F18
    LDXI R0,[RP3+11] ; ahn8_fs.c:1078      LDXI R0,[RP3+11]
.org 0x4F1B
    LDI R1,0x00 ; ahn8_fs.c:1079      LDI R1,0
.org 0x4F1E
    LDI16 RP1,0x000F ; ahn8_fs.c:1080      LDI16 RP1,0x000F
.org 0x4F22
    CMP16 RP0,RP1 ; ahn8_fs.c:1081      CMP16 RP0,RP1
.org 0x4F24
    LDI16 RP0,0x0001 ; ahn8_fs.c:1082      LDI16 RP0,1
.org 0x4F28
    BEQ +4 ; ahn8_fs.c:1083      BEQ +4
.org 0x4F2A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1084      LDI16 RP0,0
.org 0x4F2E
    OR R0,R1 ; ahn8_fs.c:1085      OR R0,R1
.org 0x4F30
    LDI16 RP0,0x0000 ; ahn8_fs.c:1086      LDI16 RP0,0
.org 0x4F34
    BEQ +2 ; ahn8_fs.c:1087      BEQ +2
.org 0x4F36
    INC16 RP0 ; ahn8_fs.c:1088      INC16 RP0
.org 0x4F38
    JR +4 ; ahn8_fs.c:1089      JR L_136
.org 0x4F3A
    LDI16 RP0,0x0001 ; ahn8_fs.c:1091      LDI16 RP0,1
.org 0x4F3E
    OR R0,R1 ; ahn8_fs.c:1093      OR R0,R1
.org 0x4F40
    BEQ +3 ; ahn8_fs.c:1094      BEQ L_133
.org 0x4F42
    JMP 0x51BB ; ahn8_fs.c:1096      JMP L_124
.org 0x4F45
    LDI16 RP0,0x0000 ; ahn8_fs.c:1099      LDI16 RP0,0x0000
.org 0x4F49
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1100      STXI16 [RP3+6],RP0
.org 0x4F4C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1102      LDI16 RP0,0x0000
.org 0x4F50
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1103      STXI16 [RP3+8],RP0
.org 0x4F53
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1105      LDXI16 RP0,[RP3+8]
.org 0x4F56
    LDI16 RP1,0x0008 ; ahn8_fs.c:1106      LDI16 RP1,0x0008
.org 0x4F5A
    CMP16 RP0,RP1 ; ahn8_fs.c:1107      CMP16 RP0,RP1
.org 0x4F5C
    BLO +3 ; ahn8_fs.c:1108      BLO +3
.org 0x4F5E
    JMP 0x5006 ; ahn8_fs.c:1109      JMP L_144
.org 0x4F61
    LDI16 RP0,0x8909 ; ahn8_fs.c:1110      LDI16 RP0,g_sector_0
.org 0x4F65
    PUSH16 RP0 ; ahn8_fs.c:1111      PUSH16 RP0
.org 0x4F67
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1112      LDXI16 RP0,[RP3+4]
.org 0x4F6A
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1113      LDXI16 RP1,[RP3+8]
.org 0x4F6D
    ADD16 RP0,RP1 ; ahn8_fs.c:1114      ADD16 RP0,RP1
.org 0x4F6F
    MOV16 RP1,RP0 ; ahn8_fs.c:1115      MOV16 RP1,RP0
.org 0x4F71
    POP16 RP0 ; ahn8_fs.c:1116      POP16 RP0
.org 0x4F73
    ADD16 RP0,RP1 ; ahn8_fs.c:1117      ADD16 RP0,RP1
.org 0x4F75
    LDX R0,[RP0] ; ahn8_fs.c:1118      LDX R0,[RP0]
.org 0x4F77
    LDI R1,0x00 ; ahn8_fs.c:1119      LDI R1,0
.org 0x4F7A
    LDI R1,0x00 ; ahn8_fs.c:1120      LDI R1,0
.org 0x4F7D
    STXI [RP3+10],R0 ; ahn8_fs.c:1121      STXI [RP3+10],R0
.org 0x4F80
    LDXI R0,[RP3+10] ; ahn8_fs.c:1122      LDXI R0,[RP3+10]
.org 0x4F83
    LDI R1,0x00 ; ahn8_fs.c:1123      LDI R1,0
.org 0x4F86
    LDI16 RP1,0x0020 ; ahn8_fs.c:1124      LDI16 RP1,0x0020
.org 0x4F8A
    CMP16 RP0,RP1 ; ahn8_fs.c:1125      CMP16 RP0,RP1
.org 0x4F8C
    BNE +2 ; ahn8_fs.c:1126      BNE L_146
.org 0x4F8E
    JR +118 ; ahn8_fs.c:1128      JR L_144
.org 0x4F90
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1130      LDXI16 RP0,[RP3+0]
.org 0x4F93
    PUSH16 RP0 ; ahn8_fs.c:1131      PUSH16 RP0
.org 0x4F95
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1132      LDXI16 RP0,[RP3+6]
.org 0x4F98
    MOV16 RP2,RP0 ; ahn8_fs.c:1133      MOV16 RP2,RP0
.org 0x4F9A
    INC16 RP0 ; ahn8_fs.c:1134      INC16 RP0
.org 0x4F9C
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1135      STXI16 [RP3+6],RP0
.org 0x4F9F
    MOV16 RP0,RP2 ; ahn8_fs.c:1136      MOV16 RP0,RP2
.org 0x4FA1
    MOV16 RP1,RP0 ; ahn8_fs.c:1137      MOV16 RP1,RP0
.org 0x4FA3
    POP16 RP0 ; ahn8_fs.c:1138      POP16 RP0
.org 0x4FA5
    ADD16 RP0,RP1 ; ahn8_fs.c:1139      ADD16 RP0,RP1
.org 0x4FA7
    PUSH16 RP0 ; ahn8_fs.c:1140      PUSH16 RP0
.org 0x4FA9
    LDXI R0,[RP3+10] ; ahn8_fs.c:1141      LDXI R0,[RP3+10]
.org 0x4FAC
    LDI R1,0x00 ; ahn8_fs.c:1142      LDI R1,0
.org 0x4FAF
    LDI16 RP1,0x0020 ; ahn8_fs.c:1143      LDI16 RP1,0x0020
.org 0x4FB3
    CMP16 RP0,RP1 ; ahn8_fs.c:1144      CMP16 RP0,RP1
.org 0x4FB5
    BLT +34 ; ahn8_fs.c:1145      BLT L_150
.org 0x4FB7
    LDXI R0,[RP3+10] ; ahn8_fs.c:1147      LDXI R0,[RP3+10]
.org 0x4FBA
    LDI R1,0x00 ; ahn8_fs.c:1148      LDI R1,0
.org 0x4FBD
    LDI16 RP1,0x007E ; ahn8_fs.c:1149      LDI16 RP1,0x007E
.org 0x4FC1
    CMP16 RP0,RP1 ; ahn8_fs.c:1150      CMP16 RP0,RP1
.org 0x4FC3
    LDI16 RP0,0x0001 ; ahn8_fs.c:1151      LDI16 RP0,1
.org 0x4FC7
    BLE +4 ; ahn8_fs.c:1152      BLE +4
.org 0x4FC9
    LDI16 RP0,0x0000 ; ahn8_fs.c:1153      LDI16 RP0,0
.org 0x4FCD
    OR R0,R1 ; ahn8_fs.c:1154      OR R0,R1
.org 0x4FCF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1155      LDI16 RP0,0
.org 0x4FD3
    BEQ +2 ; ahn8_fs.c:1156      BEQ +2
.org 0x4FD5
    INC16 RP0 ; ahn8_fs.c:1157      INC16 RP0
.org 0x4FD7
    JR +4 ; ahn8_fs.c:1158      JR L_151
.org 0x4FD9
    LDI16 RP0,0x0000 ; ahn8_fs.c:1160      LDI16 RP0,0
.org 0x4FDD
    OR R0,R1 ; ahn8_fs.c:1162      OR R0,R1
.org 0x4FDF
    BEQ +8 ; ahn8_fs.c:1163      BEQ L_148
.org 0x4FE1
    LDXI R0,[RP3+10] ; ahn8_fs.c:1165      LDXI R0,[RP3+10]
.org 0x4FE4
    LDI R1,0x00 ; ahn8_fs.c:1166      LDI R1,0
.org 0x4FE7
    JR +4 ; ahn8_fs.c:1167      JR L_149
.org 0x4FE9
    LDI16 RP0,0x003F ; ahn8_fs.c:1169      LDI16 RP0,0x003F
.org 0x4FED
    LDI R1,0x00 ; ahn8_fs.c:1171      LDI R1,0
.org 0x4FF0
    LDI R1,0x00 ; ahn8_fs.c:1172      LDI R1,0
.org 0x4FF3
    POP16 RP1 ; ahn8_fs.c:1173      POP16 RP1
.org 0x4FF5
    STX [RP1],R0 ; ahn8_fs.c:1174      STX [RP1],R0
.org 0x4FF7
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1177      LDXI16 RP0,[RP3+8]
.org 0x4FFA
    MOV16 RP2,RP0 ; ahn8_fs.c:1178      MOV16 RP2,RP0
.org 0x4FFC
    INC16 RP0 ; ahn8_fs.c:1179      INC16 RP0
.org 0x4FFE
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1180      STXI16 [RP3+8],RP0
.org 0x5001
    MOV16 RP0,RP2 ; ahn8_fs.c:1181      MOV16 RP0,RP2
.org 0x5003
    JMP 0x4F53 ; ahn8_fs.c:1182      JMP L_142
.org 0x5006
    LDI16 RP0,0x8909 ; ahn8_fs.c:1186      LDI16 RP0,g_sector_0
.org 0x500A
    PUSH16 RP0 ; ahn8_fs.c:1187      PUSH16 RP0
.org 0x500C
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1188      LDXI16 RP0,[RP3+4]
.org 0x500F
    LDI16 RP1,0x0008 ; ahn8_fs.c:1189      LDI16 RP1,0x0008
.org 0x5013
    ADD16 RP0,RP1 ; ahn8_fs.c:1190      ADD16 RP0,RP1
.org 0x5015
    MOV16 RP1,RP0 ; ahn8_fs.c:1191      MOV16 RP1,RP0
.org 0x5017
    POP16 RP0 ; ahn8_fs.c:1192      POP16 RP0
.org 0x5019
    ADD16 RP0,RP1 ; ahn8_fs.c:1193      ADD16 RP0,RP1
.org 0x501B
    LDX R0,[RP0] ; ahn8_fs.c:1194      LDX R0,[RP0]
.org 0x501D
    LDI R1,0x00 ; ahn8_fs.c:1195      LDI R1,0
.org 0x5020
    LDI16 RP1,0x0020 ; ahn8_fs.c:1196      LDI16 RP1,0x0020
.org 0x5024
    CMP16 RP0,RP1 ; ahn8_fs.c:1197      CMP16 RP0,RP1
.org 0x5026
    BNE +3 ; ahn8_fs.c:1198      BNE +3
.org 0x5028
    JMP 0x5109 ; ahn8_fs.c:1199      JMP L_152
.org 0x502B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1201      LDXI16 RP0,[RP3+0]
.org 0x502E
    PUSH16 RP0 ; ahn8_fs.c:1202      PUSH16 RP0
.org 0x5030
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1203      LDXI16 RP0,[RP3+6]
.org 0x5033
    MOV16 RP2,RP0 ; ahn8_fs.c:1204      MOV16 RP2,RP0
.org 0x5035
    INC16 RP0 ; ahn8_fs.c:1205      INC16 RP0
.org 0x5037
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1206      STXI16 [RP3+6],RP0
.org 0x503A
    MOV16 RP0,RP2 ; ahn8_fs.c:1207      MOV16 RP0,RP2
.org 0x503C
    MOV16 RP1,RP0 ; ahn8_fs.c:1208      MOV16 RP1,RP0
.org 0x503E
    POP16 RP0 ; ahn8_fs.c:1209      POP16 RP0
.org 0x5040
    ADD16 RP0,RP1 ; ahn8_fs.c:1210      ADD16 RP0,RP1
.org 0x5042
    PUSH16 RP0 ; ahn8_fs.c:1211      PUSH16 RP0
.org 0x5044
    LDI16 RP0,0x002E ; ahn8_fs.c:1212      LDI16 RP0,0x002E
.org 0x5048
    LDI R1,0x00 ; ahn8_fs.c:1213      LDI R1,0
.org 0x504B
    POP16 RP1 ; ahn8_fs.c:1214      POP16 RP1
.org 0x504D
    STX [RP1],R0 ; ahn8_fs.c:1215      STX [RP1],R0
.org 0x504F
    LDI16 RP0,0x0008 ; ahn8_fs.c:1217      LDI16 RP0,0x0008
.org 0x5053
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1218      STXI16 [RP3+8],RP0
.org 0x5056
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1220      LDXI16 RP0,[RP3+8]
.org 0x5059
    LDI16 RP1,0x000B ; ahn8_fs.c:1221      LDI16 RP1,0x000B
.org 0x505D
    CMP16 RP0,RP1 ; ahn8_fs.c:1222      CMP16 RP0,RP1
.org 0x505F
    BLO +3 ; ahn8_fs.c:1223      BLO +3
.org 0x5061
    JMP 0x5109 ; ahn8_fs.c:1224      JMP L_158
.org 0x5064
    LDI16 RP0,0x8909 ; ahn8_fs.c:1225      LDI16 RP0,g_sector_0
.org 0x5068
    PUSH16 RP0 ; ahn8_fs.c:1226      PUSH16 RP0
.org 0x506A
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1227      LDXI16 RP0,[RP3+4]
.org 0x506D
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1228      LDXI16 RP1,[RP3+8]
.org 0x5070
    ADD16 RP0,RP1 ; ahn8_fs.c:1229      ADD16 RP0,RP1
.org 0x5072
    MOV16 RP1,RP0 ; ahn8_fs.c:1230      MOV16 RP1,RP0
.org 0x5074
    POP16 RP0 ; ahn8_fs.c:1231      POP16 RP0
.org 0x5076
    ADD16 RP0,RP1 ; ahn8_fs.c:1232      ADD16 RP0,RP1
.org 0x5078
    LDX R0,[RP0] ; ahn8_fs.c:1233      LDX R0,[RP0]
.org 0x507A
    LDI R1,0x00 ; ahn8_fs.c:1234      LDI R1,0
.org 0x507D
    LDI R1,0x00 ; ahn8_fs.c:1235      LDI R1,0
.org 0x5080
    STXI [RP3+10],R0 ; ahn8_fs.c:1236      STXI [RP3+10],R0
.org 0x5083
    LDXI R0,[RP3+10] ; ahn8_fs.c:1237      LDXI R0,[RP3+10]
.org 0x5086
    LDI R1,0x00 ; ahn8_fs.c:1238      LDI R1,0
.org 0x5089
    LDI16 RP1,0x0020 ; ahn8_fs.c:1239      LDI16 RP1,0x0020
.org 0x508D
    CMP16 RP0,RP1 ; ahn8_fs.c:1240      CMP16 RP0,RP1
.org 0x508F
    BNE +2 ; ahn8_fs.c:1241      BNE L_160
.org 0x5091
    JR +118 ; ahn8_fs.c:1243      JR L_158
.org 0x5093
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1245      LDXI16 RP0,[RP3+0]
.org 0x5096
    PUSH16 RP0 ; ahn8_fs.c:1246      PUSH16 RP0
.org 0x5098
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1247      LDXI16 RP0,[RP3+6]
.org 0x509B
    MOV16 RP2,RP0 ; ahn8_fs.c:1248      MOV16 RP2,RP0
.org 0x509D
    INC16 RP0 ; ahn8_fs.c:1249      INC16 RP0
.org 0x509F
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1250      STXI16 [RP3+6],RP0
.org 0x50A2
    MOV16 RP0,RP2 ; ahn8_fs.c:1251      MOV16 RP0,RP2
.org 0x50A4
    MOV16 RP1,RP0 ; ahn8_fs.c:1252      MOV16 RP1,RP0
.org 0x50A6
    POP16 RP0 ; ahn8_fs.c:1253      POP16 RP0
.org 0x50A8
    ADD16 RP0,RP1 ; ahn8_fs.c:1254      ADD16 RP0,RP1
.org 0x50AA
    PUSH16 RP0 ; ahn8_fs.c:1255      PUSH16 RP0
.org 0x50AC
    LDXI R0,[RP3+10] ; ahn8_fs.c:1256      LDXI R0,[RP3+10]
.org 0x50AF
    LDI R1,0x00 ; ahn8_fs.c:1257      LDI R1,0
.org 0x50B2
    LDI16 RP1,0x0020 ; ahn8_fs.c:1258      LDI16 RP1,0x0020
.org 0x50B6
    CMP16 RP0,RP1 ; ahn8_fs.c:1259      CMP16 RP0,RP1
.org 0x50B8
    BLT +34 ; ahn8_fs.c:1260      BLT L_164
.org 0x50BA
    LDXI R0,[RP3+10] ; ahn8_fs.c:1262      LDXI R0,[RP3+10]
.org 0x50BD
    LDI R1,0x00 ; ahn8_fs.c:1263      LDI R1,0
.org 0x50C0
    LDI16 RP1,0x007E ; ahn8_fs.c:1264      LDI16 RP1,0x007E
.org 0x50C4
    CMP16 RP0,RP1 ; ahn8_fs.c:1265      CMP16 RP0,RP1
.org 0x50C6
    LDI16 RP0,0x0001 ; ahn8_fs.c:1266      LDI16 RP0,1
.org 0x50CA
    BLE +4 ; ahn8_fs.c:1267      BLE +4
.org 0x50CC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1268      LDI16 RP0,0
.org 0x50D0
    OR R0,R1 ; ahn8_fs.c:1269      OR R0,R1
.org 0x50D2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1270      LDI16 RP0,0
.org 0x50D6
    BEQ +2 ; ahn8_fs.c:1271      BEQ +2
.org 0x50D8
    INC16 RP0 ; ahn8_fs.c:1272      INC16 RP0
.org 0x50DA
    JR +4 ; ahn8_fs.c:1273      JR L_165
.org 0x50DC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1275      LDI16 RP0,0
.org 0x50E0
    OR R0,R1 ; ahn8_fs.c:1277      OR R0,R1
.org 0x50E2
    BEQ +8 ; ahn8_fs.c:1278      BEQ L_162
.org 0x50E4
    LDXI R0,[RP3+10] ; ahn8_fs.c:1280      LDXI R0,[RP3+10]
.org 0x50E7
    LDI R1,0x00 ; ahn8_fs.c:1281      LDI R1,0
.org 0x50EA
    JR +4 ; ahn8_fs.c:1282      JR L_163
.org 0x50EC
    LDI16 RP0,0x003F ; ahn8_fs.c:1284      LDI16 RP0,0x003F
.org 0x50F0
    LDI R1,0x00 ; ahn8_fs.c:1286      LDI R1,0
.org 0x50F3
    LDI R1,0x00 ; ahn8_fs.c:1287      LDI R1,0
.org 0x50F6
    POP16 RP1 ; ahn8_fs.c:1288      POP16 RP1
.org 0x50F8
    STX [RP1],R0 ; ahn8_fs.c:1289      STX [RP1],R0
.org 0x50FA
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1292      LDXI16 RP0,[RP3+8]
.org 0x50FD
    MOV16 RP2,RP0 ; ahn8_fs.c:1293      MOV16 RP2,RP0
.org 0x50FF
    INC16 RP0 ; ahn8_fs.c:1294      INC16 RP0
.org 0x5101
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1295      STXI16 [RP3+8],RP0
.org 0x5104
    MOV16 RP0,RP2 ; ahn8_fs.c:1296      MOV16 RP0,RP2
.org 0x5106
    JMP 0x5056 ; ahn8_fs.c:1297      JMP L_156
.org 0x5109
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1303      LDXI16 RP0,[RP3+0]
.org 0x510C
    LDXI16 RP1,[RP3+6] ; ahn8_fs.c:1304      LDXI16 RP1,[RP3+6]
.org 0x510F
    ADD16 RP0,RP1 ; ahn8_fs.c:1305      ADD16 RP0,RP1
.org 0x5111
    PUSH16 RP0 ; ahn8_fs.c:1306      PUSH16 RP0
.org 0x5113
    LDI16 RP0,0x0000 ; ahn8_fs.c:1307      LDI16 RP0,0x0000
.org 0x5117
    LDI R1,0x00 ; ahn8_fs.c:1308      LDI R1,0
.org 0x511A
    POP16 RP1 ; ahn8_fs.c:1309      POP16 RP1
.org 0x511C
    STX [RP1],R0 ; ahn8_fs.c:1310      STX [RP1],R0
.org 0x511E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1311      LDXI16 RP0,[RP3+0]
.org 0x5121
    LDI16 RP1,0x000D ; ahn8_fs.c:1312      LDI16 RP1,13
.org 0x5125
    ADD16 RP0,RP1 ; ahn8_fs.c:1313      ADD16 RP0,RP1
.org 0x5127
    PUSH16 RP0 ; ahn8_fs.c:1314      PUSH16 RP0
.org 0x5129
    LDXI R0,[RP3+11] ; ahn8_fs.c:1315      LDXI R0,[RP3+11]
.org 0x512C
    LDI R1,0x00 ; ahn8_fs.c:1316      LDI R1,0
.org 0x512F
    LDI R1,0x00 ; ahn8_fs.c:1317      LDI R1,0
.org 0x5132
    POP16 RP1 ; ahn8_fs.c:1318      POP16 RP1
.org 0x5134
    STX [RP1],R0 ; ahn8_fs.c:1319      STX [RP1],R0
.org 0x5136
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1321      LDXI16 RP0,[RP3+0]
.org 0x5139
    LDI16 RP1,0x000E ; ahn8_fs.c:1322      LDI16 RP1,14
.org 0x513D
    ADD16 RP0,RP1 ; ahn8_fs.c:1323      ADD16 RP0,RP1
.org 0x513F
    PUSH16 RP0 ; ahn8_fs.c:1324      PUSH16 RP0
.org 0x5141
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1325      LDXI16 RP0,[RP3+4]
.org 0x5144
    LDI16 RP1,0x001A ; ahn8_fs.c:1326      LDI16 RP1,0x001A
.org 0x5148
    ADD16 RP0,RP1 ; ahn8_fs.c:1327      ADD16 RP0,RP1
.org 0x514A
    PUSH16 RP0 ; ahn8_fs.c:1328      PUSH16 RP0
.org 0x514C
    CALL 0x5553 ; ahn8_fs.c:1329      CALL fn_word_at_56
.org 0x514F
    ADJSP +2 ; ahn8_fs.c:1330      ADJSP +2
.org 0x5151
    POP16 RP1 ; ahn8_fs.c:1331      POP16 RP1
.org 0x5153
    STX16 [RP1],RP0 ; ahn8_fs.c:1332      STX16 [RP1],RP0
.org 0x5155
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1333      LDXI16 RP0,[RP3+0]
.org 0x5158
    LDI16 RP1,0x0010 ; ahn8_fs.c:1334      LDI16 RP1,16
.org 0x515C
    ADD16 RP0,RP1 ; ahn8_fs.c:1335      ADD16 RP0,RP1
.org 0x515E
    PUSH16 RP0 ; ahn8_fs.c:1336      PUSH16 RP0
.org 0x5160
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1337      LDXI16 RP0,[RP3+4]
.org 0x5163
    LDI16 RP1,0x0014 ; ahn8_fs.c:1338      LDI16 RP1,0x0014
.org 0x5167
    ADD16 RP0,RP1 ; ahn8_fs.c:1339      ADD16 RP0,RP1
.org 0x5169
    PUSH16 RP0 ; ahn8_fs.c:1340      PUSH16 RP0
.org 0x516B
    CALL 0x5553 ; ahn8_fs.c:1341      CALL fn_word_at_56
.org 0x516E
    ADJSP +2 ; ahn8_fs.c:1342      ADJSP +2
.org 0x5170
    ANDI R1,0x0F ; ahn8_fs.c:1343      ANDI R1,15
.org 0x5173
    POP16 RP1 ; ahn8_fs.c:1344      POP16 RP1
.org 0x5175
    STX16 [RP1],RP0 ; ahn8_fs.c:1345      STX16 [RP1],RP0
.org 0x5177
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1347      LDXI16 RP0,[RP3+0]
.org 0x517A
    LDI16 RP1,0x0012 ; ahn8_fs.c:1348      LDI16 RP1,18
.org 0x517E
    ADD16 RP0,RP1 ; ahn8_fs.c:1349      ADD16 RP0,RP1
.org 0x5180
    PUSH16 RP0 ; ahn8_fs.c:1350      PUSH16 RP0
.org 0x5182
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1351      LDXI16 RP0,[RP3+4]
.org 0x5185
    LDI16 RP1,0x001C ; ahn8_fs.c:1352      LDI16 RP1,0x001C
.org 0x5189
    ADD16 RP0,RP1 ; ahn8_fs.c:1353      ADD16 RP0,RP1
.org 0x518B
    PUSH16 RP0 ; ahn8_fs.c:1354      PUSH16 RP0
.org 0x518D
    CALL 0x5553 ; ahn8_fs.c:1355      CALL fn_word_at_56
.org 0x5190
    ADJSP +2 ; ahn8_fs.c:1356      ADJSP +2
.org 0x5192
    POP16 RP1 ; ahn8_fs.c:1357      POP16 RP1
.org 0x5194
    STX16 [RP1],RP0 ; ahn8_fs.c:1358      STX16 [RP1],RP0
.org 0x5196
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1359      LDXI16 RP0,[RP3+0]
.org 0x5199
    LDI16 RP1,0x0014 ; ahn8_fs.c:1360      LDI16 RP1,20
.org 0x519D
    ADD16 RP0,RP1 ; ahn8_fs.c:1361      ADD16 RP0,RP1
.org 0x519F
    PUSH16 RP0 ; ahn8_fs.c:1362      PUSH16 RP0
.org 0x51A1
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1363      LDXI16 RP0,[RP3+4]
.org 0x51A4
    LDI16 RP1,0x001E ; ahn8_fs.c:1364      LDI16 RP1,0x001E
.org 0x51A8
    ADD16 RP0,RP1 ; ahn8_fs.c:1365      ADD16 RP0,RP1
.org 0x51AA
    PUSH16 RP0 ; ahn8_fs.c:1366      PUSH16 RP0
.org 0x51AC
    CALL 0x5553 ; ahn8_fs.c:1367      CALL fn_word_at_56
.org 0x51AF
    ADJSP +2 ; ahn8_fs.c:1368      ADJSP +2
.org 0x51B1
    POP16 RP1 ; ahn8_fs.c:1369      POP16 RP1
.org 0x51B3
    STX16 [RP1],RP0 ; ahn8_fs.c:1370      STX16 [RP1],RP0
.org 0x51B5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1372      LDI16 RP0,0x0000
.org 0x51B9
    JR +7 ; ahn8_fs.c:1373      JR L_111
.org 0x51BB
    JMP 0x4E43 ; ahn8_fs.c:1377      JMP L_123
.org 0x51BE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1381      LDI16 RP0,0
.org 0x51C2
    LDI16 RP1,0x000C ; ahn8_fs.c:1383      LDI16 RP1,12
.org 0x51C6
    ADD16 RP3,RP1 ; ahn8_fs.c:1384      ADD16 RP3,RP1
.org 0x51C8
    RET ; ahn8_fs.c:1385      RET
.org 0x51C9
    LDI16 RP1,0x000C ; ahn8_fs.c:1389      LDI16 RP1,12
.org 0x51CD
    SUB16 RP3,RP1 ; ahn8_fs.c:1390      SUB16 RP3,RP1
.org 0x51CF
    LDI16 RP1,0xA000 ; ahn8_fs.c:1391      LDI16 RP1,0xA000
.org 0x51D3
    CMP16 RP3,RP1 ; ahn8_fs.c:1392      CMP16 RP3,RP1
.org 0x51D5
    BHS +3 ; ahn8_fs.c:1393      BHS +3
.org 0x51D7
    JMP 0x608E ; ahn8_fs.c:1394      JMP __frame_fault
.org 0x51DA
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1395      LDS16 RP0,[SP+2]
.org 0x51DD
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1396      STXI16 [RP3+0],RP0
.org 0x51E0
    LD R0,[0x8B3B] ; ahn8_fs.c:1399      LD R0,[g_mounted_562]
.org 0x51E4
    LDI R1,0x00 ; ahn8_fs.c:1400      LDI R1,0
.org 0x51E7
    OR R0,R1 ; ahn8_fs.c:1401      OR R0,R1
.org 0x51E9
    LDI16 RP0,0x0000 ; ahn8_fs.c:1402      LDI16 RP0,0
.org 0x51ED
    BNE +2 ; ahn8_fs.c:1403      BNE +2
.org 0x51EF
    INC16 RP0 ; ahn8_fs.c:1404      INC16 RP0
.org 0x51F1
    OR R0,R1 ; ahn8_fs.c:1405      OR R0,R1
.org 0x51F3
    BEQ +7 ; ahn8_fs.c:1406      BEQ L_169
.org 0x51F5
    LDI16 RP0,0x0103 ; ahn8_fs.c:1408      LDI16 RP0,0x0103
.org 0x51F9
    JMP 0x52B7 ; ahn8_fs.c:1409      JMP L_166
.org 0x51FC
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1412      LDXI16 RP0,[RP3+0]
.org 0x51FF
    LDI16 RP1,0x000D ; ahn8_fs.c:1413      LDI16 RP1,13
.org 0x5203
    ADD16 RP0,RP1 ; ahn8_fs.c:1414      ADD16 RP0,RP1
.org 0x5205
    LDX R0,[RP0] ; ahn8_fs.c:1415      LDX R0,[RP0]
.org 0x5207
    LDI R1,0x00 ; ahn8_fs.c:1416      LDI R1,0
.org 0x520A
    ANDI R0,0x18 ; ahn8_fs.c:1417      ANDI R0,24
.org 0x520D
    LDI R1,0x00 ; ahn8_fs.c:1418      LDI R1,0
.org 0x5210
    OR R0,R1 ; ahn8_fs.c:1419      OR R0,R1
.org 0x5212
    BEQ +7 ; ahn8_fs.c:1420      BEQ L_171
.org 0x5214
    LDI16 RP0,0x0101 ; ahn8_fs.c:1422      LDI16 RP0,0x0101
.org 0x5218
    JMP 0x52B7 ; ahn8_fs.c:1423      JMP L_166
.org 0x521B
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1426      LDI16 RP0,g_remaining_548
.org 0x521F
    PUSH16 RP0 ; ahn8_fs.c:1427      PUSH16 RP0
.org 0x5221
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1428      LDXI16 RP0,[RP3+0]
.org 0x5224
    LDI16 RP1,0x0012 ; ahn8_fs.c:1429      LDI16 RP1,18
.org 0x5228
    ADD16 RP0,RP1 ; ahn8_fs.c:1430      ADD16 RP0,RP1
.org 0x522A
    LDX16 RP0,[RP0] ; ahn8_fs.c:1431      LDX16 RP0,[RP0]
.org 0x522C
    PUSH16 RP0 ; ahn8_fs.c:1432      PUSH16 RP0
.org 0x522E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1433      LDXI16 RP0,[RP3+0]
.org 0x5231
    LDI16 RP1,0x0014 ; ahn8_fs.c:1434      LDI16 RP1,20
.org 0x5235
    ADD16 RP0,RP1 ; ahn8_fs.c:1435      ADD16 RP0,RP1
.org 0x5237
    LDX16 RP0,[RP0] ; ahn8_fs.c:1436      LDX16 RP0,[RP0]
.org 0x5239
    PUSH16 RP0 ; ahn8_fs.c:1437      PUSH16 RP0
.org 0x523B
    CALL 0x5602 ; ahn8_fs.c:1438      CALL fn_set32_58
.org 0x523E
    ADJSP +6 ; ahn8_fs.c:1439      ADJSP +6
.org 0x5240
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1441      LDI16 RP0,g_remaining_548
.org 0x5244
    LDX16 RP0,[RP0] ; ahn8_fs.c:1442      LDX16 RP0,[RP0]
.org 0x5246
    OR R0,R1 ; ahn8_fs.c:1443      OR R0,R1
.org 0x5248
    LDI16 RP0,0x0000 ; ahn8_fs.c:1444      LDI16 RP0,0
.org 0x524C
    BNE +2 ; ahn8_fs.c:1445      BNE +2
.org 0x524E
    INC16 RP0 ; ahn8_fs.c:1446      INC16 RP0
.org 0x5250
    OR R0,R1 ; ahn8_fs.c:1447      OR R0,R1
.org 0x5252
    BEQ +34 ; ahn8_fs.c:1448      BEQ L_175
.org 0x5254
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1450      LDI16 RP0,g_remaining_548
.org 0x5258
    LDI16 RP1,0x0002 ; ahn8_fs.c:1451      LDI16 RP1,2
.org 0x525C
    ADD16 RP0,RP1 ; ahn8_fs.c:1452      ADD16 RP0,RP1
.org 0x525E
    LDX16 RP0,[RP0] ; ahn8_fs.c:1453      LDX16 RP0,[RP0]
.org 0x5260
    OR R0,R1 ; ahn8_fs.c:1454      OR R0,R1
.org 0x5262
    LDI16 RP0,0x0000 ; ahn8_fs.c:1455      LDI16 RP0,0
.org 0x5266
    BNE +2 ; ahn8_fs.c:1456      BNE +2
.org 0x5268
    INC16 RP0 ; ahn8_fs.c:1457      INC16 RP0
.org 0x526A
    OR R0,R1 ; ahn8_fs.c:1458      OR R0,R1
.org 0x526C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1459      LDI16 RP0,0
.org 0x5270
    BEQ +2 ; ahn8_fs.c:1460      BEQ +2
.org 0x5272
    INC16 RP0 ; ahn8_fs.c:1461      INC16 RP0
.org 0x5274
    JR +4 ; ahn8_fs.c:1462      JR L_176
.org 0x5276
    LDI16 RP0,0x0000 ; ahn8_fs.c:1464      LDI16 RP0,0
.org 0x527A
    OR R0,R1 ; ahn8_fs.c:1466      OR R0,R1
.org 0x527C
    BEQ +14 ; ahn8_fs.c:1467      BEQ L_173
.org 0x527E
    LDI16 RP0,0x0002 ; ahn8_fs.c:1469      LDI16 RP0,0x0002
.org 0x5282
    ST16 [0x8B33],RP0 ; ahn8_fs.c:1470      ST16 [g_mode_554+0],RP0
.org 0x5286
    LDI16 RP0,0x0000 ; ahn8_fs.c:1471      LDI16 RP0,0x0000
.org 0x528A
    JR +43 ; ahn8_fs.c:1472      JR L_166
.org 0x528C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1476      LDXI16 RP0,[RP3+0]
.org 0x528F
    LDI16 RP1,0x000E ; ahn8_fs.c:1477      LDI16 RP1,14
.org 0x5293
    ADD16 RP0,RP1 ; ahn8_fs.c:1478      ADD16 RP0,RP1
.org 0x5295
    LDX16 RP0,[RP0] ; ahn8_fs.c:1479      LDX16 RP0,[RP0]
.org 0x5297
    PUSH16 RP0 ; ahn8_fs.c:1480      PUSH16 RP0
.org 0x5299
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1481      LDXI16 RP0,[RP3+0]
.org 0x529C
    LDI16 RP1,0x0010 ; ahn8_fs.c:1482      LDI16 RP1,16
.org 0x52A0
    ADD16 RP0,RP1 ; ahn8_fs.c:1483      ADD16 RP0,RP1
.org 0x52A2
    LDX16 RP0,[RP0] ; ahn8_fs.c:1484      LDX16 RP0,[RP0]
.org 0x52A4
    PUSH16 RP0 ; ahn8_fs.c:1485      PUSH16 RP0
.org 0x52A6
    LDI16 RP0,0x0002 ; ahn8_fs.c:1486      LDI16 RP0,0x0002
.org 0x52AA
    PUSH16 RP0 ; ahn8_fs.c:1487      PUSH16 RP0
.org 0x52AC
    CALL 0x5FE4 ; ahn8_fs.c:1488      CALL fn_make_cursor_72
.org 0x52AF
    ADJSP +6 ; ahn8_fs.c:1489      ADJSP +6
.org 0x52B1
    JR +4 ; ahn8_fs.c:1490      JR L_166
.org 0x52B3
    LDI16 RP0,0x0000 ; ahn8_fs.c:1492      LDI16 RP0,0
.org 0x52B7
    LDI16 RP1,0x000C ; ahn8_fs.c:1494      LDI16 RP1,12
.org 0x52BB
    ADD16 RP3,RP1 ; ahn8_fs.c:1495      ADD16 RP3,RP1
.org 0x52BD
    RET ; ahn8_fs.c:1496      RET
.org 0x52BE
    LDI16 RP1,0x000E ; ahn8_fs.c:1500      LDI16 RP1,14
.org 0x52C2
    SUB16 RP3,RP1 ; ahn8_fs.c:1501      SUB16 RP3,RP1
.org 0x52C4
    LDI16 RP1,0xA000 ; ahn8_fs.c:1502      LDI16 RP1,0xA000
.org 0x52C8
    CMP16 RP3,RP1 ; ahn8_fs.c:1503      CMP16 RP3,RP1
.org 0x52CA
    BHS +3 ; ahn8_fs.c:1504      BHS +3
.org 0x52CC
    JMP 0x608E ; ahn8_fs.c:1505      JMP __frame_fault
.org 0x52CF
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1506      LDS16 RP0,[SP+6]
.org 0x52D2
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1507      STXI16 [RP3+0],RP0
.org 0x52D5
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1508      LDS16 RP0,[SP+4]
.org 0x52D8
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1509      STXI16 [RP3+2],RP0
.org 0x52DB
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1510      LDS16 RP0,[SP+2]
.org 0x52DE
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1511      STXI16 [RP3+4],RP0
.org 0x52E1
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1517      LDXI16 RP0,[RP3+4]
.org 0x52E4
    PUSH16 RP0 ; ahn8_fs.c:1518      PUSH16 RP0
.org 0x52E6
    LDI16 RP0,0x0000 ; ahn8_fs.c:1519      LDI16 RP0,0x0000
.org 0x52EA
    POP16 RP1 ; ahn8_fs.c:1520      POP16 RP1
.org 0x52EC
    STX16 [RP1],RP0 ; ahn8_fs.c:1521      STX16 [RP1],RP0
.org 0x52EE
    LD16 RP0,[0x8B33] ; ahn8_fs.c:1523      LD16 RP0,[g_mode_554]
.org 0x52F2
    LDI16 RP1,0x0002 ; ahn8_fs.c:1524      LDI16 RP1,0x0002
.org 0x52F6
    CMP16 RP0,RP1 ; ahn8_fs.c:1525      CMP16 RP0,RP1
.org 0x52F8
    BEQ +7 ; ahn8_fs.c:1526      BEQ L_184
.org 0x52FA
    LDI16 RP0,0x0103 ; ahn8_fs.c:1528      LDI16 RP0,0x0103
.org 0x52FE
    JMP 0x551D ; ahn8_fs.c:1529      JMP L_178
.org 0x5301
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1532      LDI16 RP0,g_remaining_548
.org 0x5305
    LDX16 RP0,[RP0] ; ahn8_fs.c:1533      LDX16 RP0,[RP0]
.org 0x5307
    OR R0,R1 ; ahn8_fs.c:1534      OR R0,R1
.org 0x5309
    LDI16 RP0,0x0000 ; ahn8_fs.c:1535      LDI16 RP0,0
.org 0x530D
    BNE +2 ; ahn8_fs.c:1536      BNE +2
.org 0x530F
    INC16 RP0 ; ahn8_fs.c:1537      INC16 RP0
.org 0x5311
    OR R0,R1 ; ahn8_fs.c:1538      OR R0,R1
.org 0x5313
    BEQ +34 ; ahn8_fs.c:1539      BEQ L_188
.org 0x5315
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1541      LDI16 RP0,g_remaining_548
.org 0x5319
    LDI16 RP1,0x0002 ; ahn8_fs.c:1542      LDI16 RP1,2
.org 0x531D
    ADD16 RP0,RP1 ; ahn8_fs.c:1543      ADD16 RP0,RP1
.org 0x531F
    LDX16 RP0,[RP0] ; ahn8_fs.c:1544      LDX16 RP0,[RP0]
.org 0x5321
    OR R0,R1 ; ahn8_fs.c:1545      OR R0,R1
.org 0x5323
    LDI16 RP0,0x0000 ; ahn8_fs.c:1546      LDI16 RP0,0
.org 0x5327
    BNE +2 ; ahn8_fs.c:1547      BNE +2
.org 0x5329
    INC16 RP0 ; ahn8_fs.c:1548      INC16 RP0
.org 0x532B
    OR R0,R1 ; ahn8_fs.c:1549      OR R0,R1
.org 0x532D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1550      LDI16 RP0,0
.org 0x5331
    BEQ +2 ; ahn8_fs.c:1551      BEQ +2
.org 0x5333
    INC16 RP0 ; ahn8_fs.c:1552      INC16 RP0
.org 0x5335
    JR +4 ; ahn8_fs.c:1553      JR L_189
.org 0x5337
    LDI16 RP0,0x0000 ; ahn8_fs.c:1555      LDI16 RP0,0
.org 0x533B
    OR R0,R1 ; ahn8_fs.c:1557      OR R0,R1
.org 0x533D
    BEQ +7 ; ahn8_fs.c:1558      BEQ L_186
.org 0x533F
    LDI16 RP0,0x0100 ; ahn8_fs.c:1560      LDI16 RP0,0x0100
.org 0x5343
    JMP 0x551D ; ahn8_fs.c:1561      JMP L_178
.org 0x5346
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1565      LDXI16 RP0,[RP3+2]
.org 0x5349
    OR R0,R1 ; ahn8_fs.c:1566      OR R0,R1
.org 0x534B
    BEQ +50 ; ahn8_fs.c:1567      BEQ L_194
.org 0x534D
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1569      LDI16 RP0,g_remaining_548
.org 0x5351
    LDX16 RP0,[RP0] ; ahn8_fs.c:1570      LDX16 RP0,[RP0]
.org 0x5353
    OR R0,R1 ; ahn8_fs.c:1571      OR R0,R1
.org 0x5355
    BNE +24 ; ahn8_fs.c:1572      BNE L_196
.org 0x5357
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1574      LDI16 RP0,g_remaining_548
.org 0x535B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1575      LDI16 RP1,2
.org 0x535F
    ADD16 RP0,RP1 ; ahn8_fs.c:1576      ADD16 RP0,RP1
.org 0x5361
    LDX16 RP0,[RP0] ; ahn8_fs.c:1577      LDX16 RP0,[RP0]
.org 0x5363
    OR R0,R1 ; ahn8_fs.c:1578      OR R0,R1
.org 0x5365
    LDI16 RP0,0x0000 ; ahn8_fs.c:1579      LDI16 RP0,0
.org 0x5369
    BEQ +2 ; ahn8_fs.c:1580      BEQ +2
.org 0x536B
    INC16 RP0 ; ahn8_fs.c:1581      INC16 RP0
.org 0x536D
    JR +4 ; ahn8_fs.c:1582      JR L_197
.org 0x536F
    LDI16 RP0,0x0001 ; ahn8_fs.c:1584      LDI16 RP0,1
.org 0x5373
    OR R0,R1 ; ahn8_fs.c:1586      OR R0,R1
.org 0x5375
    LDI16 RP0,0x0000 ; ahn8_fs.c:1587      LDI16 RP0,0
.org 0x5379
    BEQ +2 ; ahn8_fs.c:1588      BEQ +2
.org 0x537B
    INC16 RP0 ; ahn8_fs.c:1589      INC16 RP0
.org 0x537D
    JR +4 ; ahn8_fs.c:1590      JR L_195
.org 0x537F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1592      LDI16 RP0,0
.org 0x5383
    OR R0,R1 ; ahn8_fs.c:1594      OR R0,R1
.org 0x5385
    BNE +3 ; ahn8_fs.c:1595      BNE +3
.org 0x5387
    JMP 0x54AA ; ahn8_fs.c:1596      JMP L_193
.org 0x538A
    CALL 0x5F69 ; ahn8_fs.c:1598      CALL fn_cursor_block_71
.org 0x538D
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1599      STXI16 [RP3+6],RP0
.org 0x5390
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1600      LDXI16 RP0,[RP3+6]
.org 0x5393
    OR R0,R1 ; ahn8_fs.c:1601      OR R0,R1
.org 0x5395
    BEQ +31 ; ahn8_fs.c:1602      BEQ L_199
.org 0x5397
    LDI16 RP0,0x0000 ; ahn8_fs.c:1604      LDI16 RP0,0x0000
.org 0x539B
    ST16 [0x8B33],RP0 ; ahn8_fs.c:1605      ST16 [g_mode_554+0],RP0
.org 0x539F
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1606      LDXI16 RP0,[RP3+6]
.org 0x53A2
    LDI16 RP1,0x0100 ; ahn8_fs.c:1607      LDI16 RP1,0x0100
.org 0x53A6
    CMP16 RP0,RP1 ; ahn8_fs.c:1608      CMP16 RP0,RP1
.org 0x53A8
    BNE +6 ; ahn8_fs.c:1609      BNE L_202
.org 0x53AA
    LDI16 RP0,0x0102 ; ahn8_fs.c:1611      LDI16 RP0,0x0102
.org 0x53AE
    JR +3 ; ahn8_fs.c:1612      JR L_203
.org 0x53B0
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1614      LDXI16 RP0,[RP3+6]
.org 0x53B3
    JMP 0x551D ; ahn8_fs.c:1616      JMP L_178
.org 0x53B6
    LDI16 RP0,0x0200 ; ahn8_fs.c:1620      LDI16 RP0,0x0200
.org 0x53BA
    LD16 RP1,[0x8B37] ; ahn8_fs.c:1621      LD16 RP1,[g_offset_558]
.org 0x53BE
    SUB16 RP0,RP1 ; ahn8_fs.c:1622      SUB16 RP0,RP1
.org 0x53C0
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1623      STXI16 [RP3+8],RP0
.org 0x53C3
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1624      LDXI16 RP0,[RP3+8]
.org 0x53C6
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:1625      LDXI16 RP1,[RP3+2]
.org 0x53C9
    CMP16 RP0,RP1 ; ahn8_fs.c:1626      CMP16 RP0,RP1
.org 0x53CB
    BLS +6 ; ahn8_fs.c:1627      BLS L_204
.org 0x53CD
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1629      LDXI16 RP0,[RP3+2]
.org 0x53D0
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1630      STXI16 [RP3+8],RP0
.org 0x53D3
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1633      LDI16 RP0,g_remaining_548
.org 0x53D7
    LDI16 RP1,0x0002 ; ahn8_fs.c:1634      LDI16 RP1,2
.org 0x53DB
    ADD16 RP0,RP1 ; ahn8_fs.c:1635      ADD16 RP0,RP1
.org 0x53DD
    LDX16 RP0,[RP0] ; ahn8_fs.c:1636      LDX16 RP0,[RP0]
.org 0x53DF
    OR R0,R1 ; ahn8_fs.c:1637      OR R0,R1
.org 0x53E1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1638      LDI16 RP0,0
.org 0x53E5
    BNE +2 ; ahn8_fs.c:1639      BNE +2
.org 0x53E7
    INC16 RP0 ; ahn8_fs.c:1640      INC16 RP0
.org 0x53E9
    OR R0,R1 ; ahn8_fs.c:1641      OR R0,R1
.org 0x53EB
    BEQ +39 ; ahn8_fs.c:1642      BEQ L_208
.org 0x53ED
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1644      LDXI16 RP0,[RP3+8]
.org 0x53F0
    PUSH16 RP0 ; ahn8_fs.c:1645      PUSH16 RP0
.org 0x53F2
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1646      LDI16 RP0,g_remaining_548
.org 0x53F6
    LDX16 RP0,[RP0] ; ahn8_fs.c:1647      LDX16 RP0,[RP0]
.org 0x53F8
    MOV16 RP1,RP0 ; ahn8_fs.c:1648      MOV16 RP1,RP0
.org 0x53FA
    POP16 RP0 ; ahn8_fs.c:1649      POP16 RP0
.org 0x53FC
    CMP16 RP0,RP1 ; ahn8_fs.c:1650      CMP16 RP0,RP1
.org 0x53FE
    LDI16 RP0,0x0001 ; ahn8_fs.c:1651      LDI16 RP0,1
.org 0x5402
    BHI +4 ; ahn8_fs.c:1652      BHI +4
.org 0x5404
    LDI16 RP0,0x0000 ; ahn8_fs.c:1653      LDI16 RP0,0
.org 0x5408
    OR R0,R1 ; ahn8_fs.c:1654      OR R0,R1
.org 0x540A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1655      LDI16 RP0,0
.org 0x540E
    BEQ +2 ; ahn8_fs.c:1656      BEQ +2
.org 0x5410
    INC16 RP0 ; ahn8_fs.c:1657      INC16 RP0
.org 0x5412
    JR +4 ; ahn8_fs.c:1658      JR L_209
.org 0x5414
    LDI16 RP0,0x0000 ; ahn8_fs.c:1660      LDI16 RP0,0
.org 0x5418
    OR R0,R1 ; ahn8_fs.c:1662      OR R0,R1
.org 0x541A
    BEQ +9 ; ahn8_fs.c:1663      BEQ L_206
.org 0x541C
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1665      LDI16 RP0,g_remaining_548
.org 0x5420
    LDX16 RP0,[RP0] ; ahn8_fs.c:1666      LDX16 RP0,[RP0]
.org 0x5422
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1667      STXI16 [RP3+8],RP0
.org 0x5425
    LDI16 RP0,0x8909 ; ahn8_fs.c:1670      LDI16 RP0,g_sector_0
.org 0x5429
    LD16 RP1,[0x8B37] ; ahn8_fs.c:1671      LD16 RP1,[g_offset_558]
.org 0x542D
    ADD16 RP0,RP1 ; ahn8_fs.c:1672      ADD16 RP0,RP1
.org 0x542F
    PUSH16 RP0 ; ahn8_fs.c:1673      PUSH16 RP0
.org 0x5431
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1674      LDXI16 RP0,[RP3+0]
.org 0x5434
    PUSH16 RP0 ; ahn8_fs.c:1675      PUSH16 RP0
.org 0x5436
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1676      LDXI16 RP0,[RP3+8]
.org 0x5439
    PUSH16 RP0 ; ahn8_fs.c:1677      PUSH16 RP0
.org 0x543B
    CALL 0x44EE ; ahn8_fs.c:1678      CALL c_61686E385F66735F636F7079
.org 0x543E
    ADJSP +6 ; ahn8_fs.c:1679      ADJSP +6
.org 0x5440
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1681      LDXI16 RP0,[RP3+0]
.org 0x5443
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1682      LDXI16 RP1,[RP3+8]
.org 0x5446
    ADD16 RP0,RP1 ; ahn8_fs.c:1683      ADD16 RP0,RP1
.org 0x5448
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1684      STXI16 [RP3+0],RP0
.org 0x544B
    LD16 RP0,[0x8B37] ; ahn8_fs.c:1685      LD16 RP0,[g_offset_558]
.org 0x544F
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1686      LDXI16 RP1,[RP3+8]
.org 0x5452
    ADD16 RP0,RP1 ; ahn8_fs.c:1687      ADD16 RP0,RP1
.org 0x5454
    ST16 [0x8B37],RP0 ; ahn8_fs.c:1688      ST16 [g_offset_558+0],RP0
.org 0x5458
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1689      LDXI16 RP0,[RP3+2]
.org 0x545B
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1690      LDXI16 RP1,[RP3+8]
.org 0x545E
    SUB16 RP0,RP1 ; ahn8_fs.c:1691      SUB16 RP0,RP1
.org 0x5460
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1692      STXI16 [RP3+2],RP0
.org 0x5463
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1693      LDXI16 RP0,[RP3+4]
.org 0x5466
    PUSH16 RP0 ; ahn8_fs.c:1694      PUSH16 RP0
.org 0x5468
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1695      LDXI16 RP0,[RP3+4]
.org 0x546B
    LDX16 RP0,[RP0] ; ahn8_fs.c:1696      LDX16 RP0,[RP0]
.org 0x546D
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1697      LDXI16 RP1,[RP3+8]
.org 0x5470
    ADD16 RP0,RP1 ; ahn8_fs.c:1698      ADD16 RP0,RP1
.org 0x5472
    POP16 RP1 ; ahn8_fs.c:1699      POP16 RP1
.org 0x5474
    STX16 [RP1],RP0 ; ahn8_fs.c:1700      STX16 [RP1],RP0
.org 0x5476
    LDI16 RP0,0x000A ; ahn8_fs.c:1702      LDI16 RP0,10
.org 0x547A
    ADD16 RP0,RP3 ; ahn8_fs.c:1703      ADD16 RP0,RP3
.org 0x547C
    PUSH16 RP0 ; ahn8_fs.c:1704      PUSH16 RP0
.org 0x547E
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1705      LDXI16 RP0,[RP3+8]
.org 0x5481
    PUSH16 RP0 ; ahn8_fs.c:1706      PUSH16 RP0
.org 0x5483
    LDI16 RP0,0x0000 ; ahn8_fs.c:1707      LDI16 RP0,0x0000
.org 0x5487
    PUSH16 RP0 ; ahn8_fs.c:1708      PUSH16 RP0
.org 0x5489
    CALL 0x5602 ; ahn8_fs.c:1709      CALL fn_set32_58
.org 0x548C
    ADJSP +6 ; ahn8_fs.c:1710      ADJSP +6
.org 0x548E
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1711      LDI16 RP0,g_remaining_548
.org 0x5492
    PUSH16 RP0 ; ahn8_fs.c:1712      PUSH16 RP0
.org 0x5494
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1713      LDI16 RP0,g_remaining_548
.org 0x5498
    PUSH16 RP0 ; ahn8_fs.c:1714      PUSH16 RP0
.org 0x549A
    LDI16 RP0,0x000A ; ahn8_fs.c:1715      LDI16 RP0,10
.org 0x549E
    ADD16 RP0,RP3 ; ahn8_fs.c:1716      ADD16 RP0,RP3
.org 0x54A0
    PUSH16 RP0 ; ahn8_fs.c:1717      PUSH16 RP0
.org 0x54A2
    CALL 0x5933 ; ahn8_fs.c:1718      CALL fn_sub32_64
.org 0x54A5
    ADJSP +6 ; ahn8_fs.c:1719      ADJSP +6
.org 0x54A7
    JMP 0x5346 ; ahn8_fs.c:1723      JMP L_191
.org 0x54AA
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1727      LDI16 RP0,g_remaining_548
.org 0x54AE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1728      LDX16 RP0,[RP0]
.org 0x54B0
    OR R0,R1 ; ahn8_fs.c:1729      OR R0,R1
.org 0x54B2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1730      LDI16 RP0,0
.org 0x54B6
    BNE +2 ; ahn8_fs.c:1731      BNE +2
.org 0x54B8
    INC16 RP0 ; ahn8_fs.c:1732      INC16 RP0
.org 0x54BA
    OR R0,R1 ; ahn8_fs.c:1733      OR R0,R1
.org 0x54BC
    BEQ +34 ; ahn8_fs.c:1734      BEQ L_212
.org 0x54BE
    LDI16 RP0,0x8B2D ; ahn8_fs.c:1736      LDI16 RP0,g_remaining_548
.org 0x54C2
    LDI16 RP1,0x0002 ; ahn8_fs.c:1737      LDI16 RP1,2
.org 0x54C6
    ADD16 RP0,RP1 ; ahn8_fs.c:1738      ADD16 RP0,RP1
.org 0x54C8
    LDX16 RP0,[RP0] ; ahn8_fs.c:1739      LDX16 RP0,[RP0]
.org 0x54CA
    OR R0,R1 ; ahn8_fs.c:1740      OR R0,R1
.org 0x54CC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1741      LDI16 RP0,0
.org 0x54D0
    BNE +2 ; ahn8_fs.c:1742      BNE +2
.org 0x54D2
    INC16 RP0 ; ahn8_fs.c:1743      INC16 RP0
.org 0x54D4
    OR R0,R1 ; ahn8_fs.c:1744      OR R0,R1
.org 0x54D6
    LDI16 RP0,0x0000 ; ahn8_fs.c:1745      LDI16 RP0,0
.org 0x54DA
    BEQ +2 ; ahn8_fs.c:1746      BEQ +2
.org 0x54DC
    INC16 RP0 ; ahn8_fs.c:1747      INC16 RP0
.org 0x54DE
    JR +4 ; ahn8_fs.c:1748      JR L_213
.org 0x54E0
    LDI16 RP0,0x0000 ; ahn8_fs.c:1750      LDI16 RP0,0
.org 0x54E4
    OR R0,R1 ; ahn8_fs.c:1752      OR R0,R1
.org 0x54E6
    BEQ +43 ; ahn8_fs.c:1753      BEQ L_210
.org 0x54E8
    CALL 0x5D4E ; ahn8_fs.c:1756      CALL fn_next_cluster_70
.org 0x54EB
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1757      STXI16 [RP3+6],RP0
.org 0x54EE
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1759      LDXI16 RP0,[RP3+6]
.org 0x54F1
    LDI16 RP1,0x0100 ; ahn8_fs.c:1760      LDI16 RP1,0x0100
.org 0x54F5
    CMP16 RP0,RP1 ; ahn8_fs.c:1761      CMP16 RP0,RP1
.org 0x54F7
    BEQ +26 ; ahn8_fs.c:1762      BEQ L_215
.org 0x54F9
    LDI16 RP0,0x0000 ; ahn8_fs.c:1764      LDI16 RP0,0x0000
.org 0x54FD
    ST16 [0x8B33],RP0 ; ahn8_fs.c:1765      ST16 [g_mode_554+0],RP0
.org 0x5501
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1766      LDXI16 RP0,[RP3+6]
.org 0x5504
    OR R0,R1 ; ahn8_fs.c:1767      OR R0,R1
.org 0x5506
    BNE +6 ; ahn8_fs.c:1768      BNE L_218
.org 0x5508
    LDI16 RP0,0x0102 ; ahn8_fs.c:1770      LDI16 RP0,0x0102
.org 0x550C
    JR +3 ; ahn8_fs.c:1771      JR L_219
.org 0x550E
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1773      LDXI16 RP0,[RP3+6]
.org 0x5511
    JR +10 ; ahn8_fs.c:1775      JR L_178
.org 0x5513
    LDI16 RP0,0x0000 ; ahn8_fs.c:1781      LDI16 RP0,0x0000
.org 0x5517
    JR +4 ; ahn8_fs.c:1782      JR L_178
.org 0x5519
    LDI16 RP0,0x0000 ; ahn8_fs.c:1784      LDI16 RP0,0
.org 0x551D
    LDI16 RP1,0x000E ; ahn8_fs.c:1786      LDI16 RP1,14
.org 0x5521
    ADD16 RP3,RP1 ; ahn8_fs.c:1787      ADD16 RP3,RP1
.org 0x5523
    RET ; ahn8_fs.c:1788      RET
.org 0x5524
    LDI16 RP1,0x0008 ; ahn8_fs.c:1792      LDI16 RP1,8
.org 0x5528
    SUB16 RP3,RP1 ; ahn8_fs.c:1793      SUB16 RP3,RP1
.org 0x552A
    LDI16 RP1,0xA000 ; ahn8_fs.c:1794      LDI16 RP1,0xA000
.org 0x552E
    CMP16 RP3,RP1 ; ahn8_fs.c:1795      CMP16 RP3,RP1
.org 0x5530
    BHS +3 ; ahn8_fs.c:1796      BHS +3
.org 0x5532
    JMP 0x608E ; ahn8_fs.c:1797      JMP __frame_fault
.org 0x5535
    LDI16 RP0,0x0000 ; ahn8_fs.c:1800      LDI16 RP0,0x0000
.org 0x5539
    ST16 [0x8B33],RP0 ; ahn8_fs.c:1801      ST16 [g_mode_554+0],RP0
.org 0x553D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1802      LDI16 RP0,0x0000
.org 0x5541
    LDI R1,0x00 ; ahn8_fs.c:1803      LDI R1,0
.org 0x5544
    ST [0x8B3C],R0 ; ahn8_fs.c:1804      ST [g_cache_valid_563+0],R0
.org 0x5548
    LDI16 RP0,0x0000 ; ahn8_fs.c:1806      LDI16 RP0,0
.org 0x554C
    LDI16 RP1,0x0008 ; ahn8_fs.c:1808      LDI16 RP1,8
.org 0x5550
    ADD16 RP3,RP1 ; ahn8_fs.c:1809      ADD16 RP3,RP1
.org 0x5552
    RET ; ahn8_fs.c:1810      RET
.org 0x5553
    LDI16 RP1,0x000A ; ahn8_fs.c:1814      LDI16 RP1,10
.org 0x5557
    SUB16 RP3,RP1 ; ahn8_fs.c:1815      SUB16 RP3,RP1
.org 0x5559
    LDI16 RP1,0xA000 ; ahn8_fs.c:1816      LDI16 RP1,0xA000
.org 0x555D
    CMP16 RP3,RP1 ; ahn8_fs.c:1817      CMP16 RP3,RP1
.org 0x555F
    BHS +3 ; ahn8_fs.c:1818      BHS +3
.org 0x5561
    JMP 0x608E ; ahn8_fs.c:1819      JMP __frame_fault
.org 0x5564
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1820      LDS16 RP0,[SP+2]
.org 0x5567
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1821      STXI16 [RP3+0],RP0
.org 0x556A
    LDI16 RP0,0x8909 ; ahn8_fs.c:1823      LDI16 RP0,g_sector_0
.org 0x556E
    LDXI16 RP1,[RP3+0] ; ahn8_fs.c:1824      LDXI16 RP1,[RP3+0]
.org 0x5571
    ADD16 RP0,RP1 ; ahn8_fs.c:1825      ADD16 RP0,RP1
.org 0x5573
    LDX R0,[RP0] ; ahn8_fs.c:1826      LDX R0,[RP0]
.org 0x5575
    LDI R1,0x00 ; ahn8_fs.c:1827      LDI R1,0
.org 0x5578
    PUSH16 RP0 ; ahn8_fs.c:1828      PUSH16 RP0
.org 0x557A
    LDI16 RP0,0x8909 ; ahn8_fs.c:1829      LDI16 RP0,g_sector_0
.org 0x557E
    PUSH16 RP0 ; ahn8_fs.c:1830      PUSH16 RP0
.org 0x5580
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1831      LDXI16 RP0,[RP3+0]
.org 0x5583
    INC16 RP0 ; ahn8_fs.c:1832      INC16 RP0
.org 0x5585
    MOV16 RP1,RP0 ; ahn8_fs.c:1833      MOV16 RP1,RP0
.org 0x5587
    POP16 RP0 ; ahn8_fs.c:1834      POP16 RP0
.org 0x5589
    ADD16 RP0,RP1 ; ahn8_fs.c:1835      ADD16 RP0,RP1
.org 0x558B
    LDX R0,[RP0] ; ahn8_fs.c:1836      LDX R0,[RP0]
.org 0x558D
    LDI R1,0x00 ; ahn8_fs.c:1837      LDI R1,0
.org 0x5590
    MOV R1,R0 ; ahn8_fs.c:1838      MOV R1,R0
.org 0x5592
    LDI R0,0x00 ; ahn8_fs.c:1839      LDI R0,0
.org 0x5595
    MOV16 RP1,RP0 ; ahn8_fs.c:1840      MOV16 RP1,RP0
.org 0x5597
    POP16 RP0 ; ahn8_fs.c:1841      POP16 RP0
.org 0x5599
    OR R0,R2 ; ahn8_fs.c:1842      OR R0,R2
.org 0x559B
    OR R1,R3 ; ahn8_fs.c:1843      OR R1,R3
.org 0x559D
    JR +4 ; ahn8_fs.c:1844      JR L_223
.org 0x559F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1846      LDI16 RP0,0
.org 0x55A3
    LDI16 RP1,0x000A ; ahn8_fs.c:1848      LDI16 RP1,10
.org 0x55A7
    ADD16 RP3,RP1 ; ahn8_fs.c:1849      ADD16 RP3,RP1
.org 0x55A9
    RET ; ahn8_fs.c:1850      RET
.org 0x55AA
    LDI16 RP1,0x000A ; ahn8_fs.c:1854      LDI16 RP1,10
.org 0x55AE
    SUB16 RP3,RP1 ; ahn8_fs.c:1855      SUB16 RP3,RP1
.org 0x55B0
    LDI16 RP1,0xA000 ; ahn8_fs.c:1856      LDI16 RP1,0xA000
.org 0x55B4
    CMP16 RP3,RP1 ; ahn8_fs.c:1857      CMP16 RP3,RP1
.org 0x55B6
    BHS +3 ; ahn8_fs.c:1858      BHS +3
.org 0x55B8
    JMP 0x608E ; ahn8_fs.c:1859      JMP __frame_fault
.org 0x55BB
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1860      LDS16 RP0,[SP+4]
.org 0x55BE
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1861      STXI16 [RP3+0],RP0
.org 0x55C1
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1862      LDS16 RP0,[SP+2]
.org 0x55C4
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1863      STXI16 [RP3+2],RP0
.org 0x55C7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1865      LDXI16 RP0,[RP3+0]
.org 0x55CA
    PUSH16 RP0 ; ahn8_fs.c:1866      PUSH16 RP0
.org 0x55CC
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1867      LDXI16 RP0,[RP3+2]
.org 0x55CF
    PUSH16 RP0 ; ahn8_fs.c:1868      PUSH16 RP0
.org 0x55D1
    CALL 0x5553 ; ahn8_fs.c:1869      CALL fn_word_at_56
.org 0x55D4
    ADJSP +2 ; ahn8_fs.c:1870      ADJSP +2
.org 0x55D6
    POP16 RP1 ; ahn8_fs.c:1871      POP16 RP1
.org 0x55D8
    STX16 [RP1],RP0 ; ahn8_fs.c:1872      STX16 [RP1],RP0
.org 0x55DA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1873      LDXI16 RP0,[RP3+0]
.org 0x55DD
    LDI16 RP1,0x0002 ; ahn8_fs.c:1874      LDI16 RP1,2
.org 0x55E1
    ADD16 RP0,RP1 ; ahn8_fs.c:1875      ADD16 RP0,RP1
.org 0x55E3
    PUSH16 RP0 ; ahn8_fs.c:1876      PUSH16 RP0
.org 0x55E5
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1877      LDXI16 RP0,[RP3+2]
.org 0x55E8
    INC16 RP0 ; ahn8_fs.c:1878      INC16 RP0
.org 0x55EA
    INC16 RP0 ; ahn8_fs.c:1879      INC16 RP0
.org 0x55EC
    PUSH16 RP0 ; ahn8_fs.c:1880      PUSH16 RP0
.org 0x55EE
    CALL 0x5553 ; ahn8_fs.c:1881      CALL fn_word_at_56
.org 0x55F1
    ADJSP +2 ; ahn8_fs.c:1882      ADJSP +2
.org 0x55F3
    POP16 RP1 ; ahn8_fs.c:1883      POP16 RP1
.org 0x55F5
    STX16 [RP1],RP0 ; ahn8_fs.c:1884      STX16 [RP1],RP0
.org 0x55F7
    LDI16 RP0,0x0000 ; ahn8_fs.c:1886      LDI16 RP0,0
.org 0x55FB
    LDI16 RP1,0x000A ; ahn8_fs.c:1888      LDI16 RP1,10
.org 0x55FF
    ADD16 RP3,RP1 ; ahn8_fs.c:1889      ADD16 RP3,RP1
.org 0x5601
    RET ; ahn8_fs.c:1890      RET
.org 0x5602
    LDI16 RP1,0x0008 ; ahn8_fs.c:1894      LDI16 RP1,8
.org 0x5606
    SUB16 RP3,RP1 ; ahn8_fs.c:1895      SUB16 RP3,RP1
.org 0x5608
    LDI16 RP1,0xA000 ; ahn8_fs.c:1896      LDI16 RP1,0xA000
.org 0x560C
    CMP16 RP3,RP1 ; ahn8_fs.c:1897      CMP16 RP3,RP1
.org 0x560E
    BHS +3 ; ahn8_fs.c:1898      BHS +3
.org 0x5610
    JMP 0x608E ; ahn8_fs.c:1899      JMP __frame_fault
.org 0x5613
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1900      LDS16 RP0,[SP+6]
.org 0x5616
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1901      STXI16 [RP3+0],RP0
.org 0x5619
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1902      LDS16 RP0,[SP+4]
.org 0x561C
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1903      STXI16 [RP3+2],RP0
.org 0x561F
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1904      LDS16 RP0,[SP+2]
.org 0x5622
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1905      STXI16 [RP3+4],RP0
.org 0x5625
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1907      LDXI16 RP0,[RP3+0]
.org 0x5628
    PUSH16 RP0 ; ahn8_fs.c:1908      PUSH16 RP0
.org 0x562A
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1909      LDXI16 RP0,[RP3+2]
.org 0x562D
    POP16 RP1 ; ahn8_fs.c:1910      POP16 RP1
.org 0x562F
    STX16 [RP1],RP0 ; ahn8_fs.c:1911      STX16 [RP1],RP0
.org 0x5631
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1912      LDXI16 RP0,[RP3+0]
.org 0x5634
    LDI16 RP1,0x0002 ; ahn8_fs.c:1913      LDI16 RP1,2
.org 0x5638
    ADD16 RP0,RP1 ; ahn8_fs.c:1914      ADD16 RP0,RP1
.org 0x563A
    PUSH16 RP0 ; ahn8_fs.c:1915      PUSH16 RP0
.org 0x563C
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1916      LDXI16 RP0,[RP3+4]
.org 0x563F
    POP16 RP1 ; ahn8_fs.c:1917      POP16 RP1
.org 0x5641
    STX16 [RP1],RP0 ; ahn8_fs.c:1918      STX16 [RP1],RP0
.org 0x5643
    LDI16 RP0,0x0000 ; ahn8_fs.c:1920      LDI16 RP0,0
.org 0x5647
    LDI16 RP1,0x0008 ; ahn8_fs.c:1922      LDI16 RP1,8
.org 0x564B
    ADD16 RP3,RP1 ; ahn8_fs.c:1923      ADD16 RP3,RP1
.org 0x564D
    RET ; ahn8_fs.c:1924      RET
.org 0x564E
    LDI16 RP1,0x0008 ; ahn8_fs.c:1928      LDI16 RP1,8
.org 0x5652
    SUB16 RP3,RP1 ; ahn8_fs.c:1929      SUB16 RP3,RP1
.org 0x5654
    LDI16 RP1,0xA000 ; ahn8_fs.c:1930      LDI16 RP1,0xA000
.org 0x5658
    CMP16 RP3,RP1 ; ahn8_fs.c:1931      CMP16 RP3,RP1
.org 0x565A
    BHS +3 ; ahn8_fs.c:1932      BHS +3
.org 0x565C
    JMP 0x608E ; ahn8_fs.c:1933      JMP __frame_fault
.org 0x565F
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1934      LDS16 RP0,[SP+4]
.org 0x5662
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1935      STXI16 [RP3+0],RP0
.org 0x5665
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1936      LDS16 RP0,[SP+2]
.org 0x5668
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1937      STXI16 [RP3+2],RP0
.org 0x566B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1939      LDXI16 RP0,[RP3+0]
.org 0x566E
    PUSH16 RP0 ; ahn8_fs.c:1940      PUSH16 RP0
.org 0x5670
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1941      LDXI16 RP0,[RP3+2]
.org 0x5673
    LDX16 RP0,[RP0] ; ahn8_fs.c:1942      LDX16 RP0,[RP0]
.org 0x5675
    POP16 RP1 ; ahn8_fs.c:1943      POP16 RP1
.org 0x5677
    STX16 [RP1],RP0 ; ahn8_fs.c:1944      STX16 [RP1],RP0
.org 0x5679
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1945      LDXI16 RP0,[RP3+0]
.org 0x567C
    LDI16 RP1,0x0002 ; ahn8_fs.c:1946      LDI16 RP1,2
.org 0x5680
    ADD16 RP0,RP1 ; ahn8_fs.c:1947      ADD16 RP0,RP1
.org 0x5682
    PUSH16 RP0 ; ahn8_fs.c:1948      PUSH16 RP0
.org 0x5684
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1949      LDXI16 RP0,[RP3+2]
.org 0x5687
    LDI16 RP1,0x0002 ; ahn8_fs.c:1950      LDI16 RP1,2
.org 0x568B
    ADD16 RP0,RP1 ; ahn8_fs.c:1951      ADD16 RP0,RP1
.org 0x568D
    LDX16 RP0,[RP0] ; ahn8_fs.c:1952      LDX16 RP0,[RP0]
.org 0x568F
    POP16 RP1 ; ahn8_fs.c:1953      POP16 RP1
.org 0x5691
    STX16 [RP1],RP0 ; ahn8_fs.c:1954      STX16 [RP1],RP0
.org 0x5693
    LDI16 RP0,0x0000 ; ahn8_fs.c:1956      LDI16 RP0,0
.org 0x5697
    LDI16 RP1,0x0008 ; ahn8_fs.c:1958      LDI16 RP1,8
.org 0x569B
    ADD16 RP3,RP1 ; ahn8_fs.c:1959      ADD16 RP3,RP1
.org 0x569D
    RET ; ahn8_fs.c:1960      RET
.org 0x569E
    LDI16 RP1,0x0008 ; ahn8_fs.c:1964      LDI16 RP1,8
.org 0x56A2
    SUB16 RP3,RP1 ; ahn8_fs.c:1965      SUB16 RP3,RP1
.org 0x56A4
    LDI16 RP1,0xA000 ; ahn8_fs.c:1966      LDI16 RP1,0xA000
.org 0x56A8
    CMP16 RP3,RP1 ; ahn8_fs.c:1967      CMP16 RP3,RP1
.org 0x56AA
    BHS +3 ; ahn8_fs.c:1968      BHS +3
.org 0x56AC
    JMP 0x608E ; ahn8_fs.c:1969      JMP __frame_fault
.org 0x56AF
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1970      LDS16 RP0,[SP+4]
.org 0x56B2
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1971      STXI16 [RP3+0],RP0
.org 0x56B5
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1972      LDS16 RP0,[SP+2]
.org 0x56B8
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1973      STXI16 [RP3+2],RP0
.org 0x56BB
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1975      LDXI16 RP0,[RP3+0]
.org 0x56BE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1976      LDX16 RP0,[RP0]
.org 0x56C0
    PUSH16 RP0 ; ahn8_fs.c:1977      PUSH16 RP0
.org 0x56C2
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1978      LDXI16 RP0,[RP3+2]
.org 0x56C5
    LDX16 RP0,[RP0] ; ahn8_fs.c:1979      LDX16 RP0,[RP0]
.org 0x56C7
    MOV16 RP1,RP0 ; ahn8_fs.c:1980      MOV16 RP1,RP0
.org 0x56C9
    POP16 RP0 ; ahn8_fs.c:1981      POP16 RP0
.org 0x56CB
    CMP16 RP0,RP1 ; ahn8_fs.c:1982      CMP16 RP0,RP1
.org 0x56CD
    BNE +52 ; ahn8_fs.c:1983      BNE L_238
.org 0x56CF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1985      LDXI16 RP0,[RP3+0]
.org 0x56D2
    LDI16 RP1,0x0002 ; ahn8_fs.c:1986      LDI16 RP1,2
.org 0x56D6
    ADD16 RP0,RP1 ; ahn8_fs.c:1987      ADD16 RP0,RP1
.org 0x56D8
    LDX16 RP0,[RP0] ; ahn8_fs.c:1988      LDX16 RP0,[RP0]
.org 0x56DA
    PUSH16 RP0 ; ahn8_fs.c:1989      PUSH16 RP0
.org 0x56DC
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1990      LDXI16 RP0,[RP3+2]
.org 0x56DF
    LDI16 RP1,0x0002 ; ahn8_fs.c:1991      LDI16 RP1,2
.org 0x56E3
    ADD16 RP0,RP1 ; ahn8_fs.c:1992      ADD16 RP0,RP1
.org 0x56E5
    LDX16 RP0,[RP0] ; ahn8_fs.c:1993      LDX16 RP0,[RP0]
.org 0x56E7
    MOV16 RP1,RP0 ; ahn8_fs.c:1994      MOV16 RP1,RP0
.org 0x56E9
    POP16 RP0 ; ahn8_fs.c:1995      POP16 RP0
.org 0x56EB
    CMP16 RP0,RP1 ; ahn8_fs.c:1996      CMP16 RP0,RP1
.org 0x56ED
    LDI16 RP0,0x0001 ; ahn8_fs.c:1997      LDI16 RP0,1
.org 0x56F1
    BEQ +4 ; ahn8_fs.c:1998      BEQ +4
.org 0x56F3
    LDI16 RP0,0x0000 ; ahn8_fs.c:1999      LDI16 RP0,0
.org 0x56F7
    OR R0,R1 ; ahn8_fs.c:2000      OR R0,R1
.org 0x56F9
    LDI16 RP0,0x0000 ; ahn8_fs.c:2001      LDI16 RP0,0
.org 0x56FD
    BEQ +2 ; ahn8_fs.c:2002      BEQ +2
.org 0x56FF
    INC16 RP0 ; ahn8_fs.c:2003      INC16 RP0
.org 0x5701
    JR +4 ; ahn8_fs.c:2004      JR L_239
.org 0x5703
    LDI16 RP0,0x0000 ; ahn8_fs.c:2006      LDI16 RP0,0
.org 0x5707
    JR +4 ; ahn8_fs.c:2008      JR L_235
.org 0x5709
    LDI16 RP0,0x0000 ; ahn8_fs.c:2010      LDI16 RP0,0
.org 0x570D
    LDI16 RP1,0x0008 ; ahn8_fs.c:2012      LDI16 RP1,8
.org 0x5711
    ADD16 RP3,RP1 ; ahn8_fs.c:2013      ADD16 RP3,RP1
.org 0x5713
    RET ; ahn8_fs.c:2014      RET
.org 0x5714
    LDI16 RP1,0x0008 ; ahn8_fs.c:2018      LDI16 RP1,8
.org 0x5718
    SUB16 RP3,RP1 ; ahn8_fs.c:2019      SUB16 RP3,RP1
.org 0x571A
    LDI16 RP1,0xA000 ; ahn8_fs.c:2020      LDI16 RP1,0xA000
.org 0x571E
    CMP16 RP3,RP1 ; ahn8_fs.c:2021      CMP16 RP3,RP1
.org 0x5720
    BHS +3 ; ahn8_fs.c:2022      BHS +3
.org 0x5722
    JMP 0x608E ; ahn8_fs.c:2023      JMP __frame_fault
.org 0x5725
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2024      LDS16 RP0,[SP+4]
.org 0x5728
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2025      STXI16 [RP3+0],RP0
.org 0x572B
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2026      LDS16 RP0,[SP+2]
.org 0x572E
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2027      STXI16 [RP3+2],RP0
.org 0x5731
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2030      LDXI16 RP0,[RP3+0]
.org 0x5734
    LDI16 RP1,0x0002 ; ahn8_fs.c:2031      LDI16 RP1,2
.org 0x5738
    ADD16 RP0,RP1 ; ahn8_fs.c:2032      ADD16 RP0,RP1
.org 0x573A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2033      LDX16 RP0,[RP0]
.org 0x573C
    PUSH16 RP0 ; ahn8_fs.c:2034      PUSH16 RP0
.org 0x573E
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2035      LDXI16 RP0,[RP3+2]
.org 0x5741
    LDI16 RP1,0x0002 ; ahn8_fs.c:2036      LDI16 RP1,2
.org 0x5745
    ADD16 RP0,RP1 ; ahn8_fs.c:2037      ADD16 RP0,RP1
.org 0x5747
    LDX16 RP0,[RP0] ; ahn8_fs.c:2038      LDX16 RP0,[RP0]
.org 0x5749
    MOV16 RP1,RP0 ; ahn8_fs.c:2039      MOV16 RP1,RP0
.org 0x574B
    POP16 RP0 ; ahn8_fs.c:2040      POP16 RP0
.org 0x574D
    CMP16 RP0,RP1 ; ahn8_fs.c:2041      CMP16 RP0,RP1
.org 0x574F
    BEQ +42 ; ahn8_fs.c:2042      BEQ L_243
.org 0x5751
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2044      LDXI16 RP0,[RP3+0]
.org 0x5754
    LDI16 RP1,0x0002 ; ahn8_fs.c:2045      LDI16 RP1,2
.org 0x5758
    ADD16 RP0,RP1 ; ahn8_fs.c:2046      ADD16 RP0,RP1
.org 0x575A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2047      LDX16 RP0,[RP0]
.org 0x575C
    PUSH16 RP0 ; ahn8_fs.c:2048      PUSH16 RP0
.org 0x575E
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2049      LDXI16 RP0,[RP3+2]
.org 0x5761
    LDI16 RP1,0x0002 ; ahn8_fs.c:2050      LDI16 RP1,2
.org 0x5765
    ADD16 RP0,RP1 ; ahn8_fs.c:2051      ADD16 RP0,RP1
.org 0x5767
    LDX16 RP0,[RP0] ; ahn8_fs.c:2052      LDX16 RP0,[RP0]
.org 0x5769
    MOV16 RP1,RP0 ; ahn8_fs.c:2053      MOV16 RP1,RP0
.org 0x576B
    POP16 RP0 ; ahn8_fs.c:2054      POP16 RP0
.org 0x576D
    CMP16 RP0,RP1 ; ahn8_fs.c:2055      CMP16 RP0,RP1
.org 0x576F
    LDI16 RP0,0x0001 ; ahn8_fs.c:2056      LDI16 RP0,1
.org 0x5773
    BLO +4 ; ahn8_fs.c:2057      BLO +4
.org 0x5775
    LDI16 RP0,0x0000 ; ahn8_fs.c:2058      LDI16 RP0,0
.org 0x5779
    JR +34 ; ahn8_fs.c:2059      JR L_240
.org 0x577B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2062      LDXI16 RP0,[RP3+0]
.org 0x577E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2063      LDX16 RP0,[RP0]
.org 0x5780
    PUSH16 RP0 ; ahn8_fs.c:2064      PUSH16 RP0
.org 0x5782
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2065      LDXI16 RP0,[RP3+2]
.org 0x5785
    LDX16 RP0,[RP0] ; ahn8_fs.c:2066      LDX16 RP0,[RP0]
.org 0x5787
    MOV16 RP1,RP0 ; ahn8_fs.c:2067      MOV16 RP1,RP0
.org 0x5789
    POP16 RP0 ; ahn8_fs.c:2068      POP16 RP0
.org 0x578B
    CMP16 RP0,RP1 ; ahn8_fs.c:2069      CMP16 RP0,RP1
.org 0x578D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2070      LDI16 RP0,1
.org 0x5791
    BLO +4 ; ahn8_fs.c:2071      BLO +4
.org 0x5793
    LDI16 RP0,0x0000 ; ahn8_fs.c:2072      LDI16 RP0,0
.org 0x5797
    JR +4 ; ahn8_fs.c:2073      JR L_240
.org 0x5799
    LDI16 RP0,0x0000 ; ahn8_fs.c:2075      LDI16 RP0,0
.org 0x579D
    LDI16 RP1,0x0008 ; ahn8_fs.c:2077      LDI16 RP1,8
.org 0x57A1
    ADD16 RP3,RP1 ; ahn8_fs.c:2078      ADD16 RP3,RP1
.org 0x57A3
    RET ; ahn8_fs.c:2079      RET
.org 0x57A4
    LDI16 RP1,0x000E ; ahn8_fs.c:2083      LDI16 RP1,14
.org 0x57A8
    SUB16 RP3,RP1 ; ahn8_fs.c:2084      SUB16 RP3,RP1
.org 0x57AA
    LDI16 RP1,0xA000 ; ahn8_fs.c:2085      LDI16 RP1,0xA000
.org 0x57AE
    CMP16 RP3,RP1 ; ahn8_fs.c:2086      CMP16 RP3,RP1
.org 0x57B0
    BHS +3 ; ahn8_fs.c:2087      BHS +3
.org 0x57B2
    JMP 0x608E ; ahn8_fs.c:2088      JMP __frame_fault
.org 0x57B5
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2089      LDS16 RP0,[SP+6]
.org 0x57B8
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2090      STXI16 [RP3+0],RP0
.org 0x57BB
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2091      LDS16 RP0,[SP+4]
.org 0x57BE
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2092      STXI16 [RP3+2],RP0
.org 0x57C1
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2093      LDS16 RP0,[SP+2]
.org 0x57C4
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2094      STXI16 [RP3+4],RP0
.org 0x57C7
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2101      LDXI16 RP0,[RP3+2]
.org 0x57CA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2102      LDX16 RP0,[RP0]
.org 0x57CC
    PUSH16 RP0 ; ahn8_fs.c:2103      PUSH16 RP0
.org 0x57CE
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2104      LDXI16 RP0,[RP3+4]
.org 0x57D1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2105      LDX16 RP0,[RP0]
.org 0x57D3
    MOV16 RP1,RP0 ; ahn8_fs.c:2106      MOV16 RP1,RP0
.org 0x57D5
    POP16 RP0 ; ahn8_fs.c:2107      POP16 RP0
.org 0x57D7
    ADD16 RP0,RP1 ; ahn8_fs.c:2108      ADD16 RP0,RP1
.org 0x57D9
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2109      STXI16 [RP3+6],RP0
.org 0x57DC
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2110      LDXI16 RP0,[RP3+6]
.org 0x57DF
    PUSH16 RP0 ; ahn8_fs.c:2111      PUSH16 RP0
.org 0x57E1
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2112      LDXI16 RP0,[RP3+2]
.org 0x57E4
    LDX16 RP0,[RP0] ; ahn8_fs.c:2113      LDX16 RP0,[RP0]
.org 0x57E6
    MOV16 RP1,RP0 ; ahn8_fs.c:2114      MOV16 RP1,RP0
.org 0x57E8
    POP16 RP0 ; ahn8_fs.c:2115      POP16 RP0
.org 0x57EA
    CMP16 RP0,RP1 ; ahn8_fs.c:2116      CMP16 RP0,RP1
.org 0x57EC
    LDI16 RP0,0x0001 ; ahn8_fs.c:2117      LDI16 RP0,1
.org 0x57F0
    BLO +4 ; ahn8_fs.c:2118      BLO +4
.org 0x57F2
    LDI16 RP0,0x0000 ; ahn8_fs.c:2119      LDI16 RP0,0
.org 0x57F6
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2120      STXI16 [RP3+10],RP0
.org 0x57F9
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2121      LDXI16 RP0,[RP3+2]
.org 0x57FC
    LDI16 RP1,0x0002 ; ahn8_fs.c:2122      LDI16 RP1,2
.org 0x5800
    ADD16 RP0,RP1 ; ahn8_fs.c:2123      ADD16 RP0,RP1
.org 0x5802
    LDX16 RP0,[RP0] ; ahn8_fs.c:2124      LDX16 RP0,[RP0]
.org 0x5804
    PUSH16 RP0 ; ahn8_fs.c:2125      PUSH16 RP0
.org 0x5806
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2126      LDXI16 RP0,[RP3+4]
.org 0x5809
    LDI16 RP1,0x0002 ; ahn8_fs.c:2127      LDI16 RP1,2
.org 0x580D
    ADD16 RP0,RP1 ; ahn8_fs.c:2128      ADD16 RP0,RP1
.org 0x580F
    LDX16 RP0,[RP0] ; ahn8_fs.c:2129      LDX16 RP0,[RP0]
.org 0x5811
    MOV16 RP1,RP0 ; ahn8_fs.c:2130      MOV16 RP1,RP0
.org 0x5813
    POP16 RP0 ; ahn8_fs.c:2131      POP16 RP0
.org 0x5815
    ADD16 RP0,RP1 ; ahn8_fs.c:2132      ADD16 RP0,RP1
.org 0x5817
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2133      STXI16 [RP3+8],RP0
.org 0x581A
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2134      LDXI16 RP0,[RP3+8]
.org 0x581D
    PUSH16 RP0 ; ahn8_fs.c:2135      PUSH16 RP0
.org 0x581F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2136      LDXI16 RP0,[RP3+2]
.org 0x5822
    LDI16 RP1,0x0002 ; ahn8_fs.c:2137      LDI16 RP1,2
.org 0x5826
    ADD16 RP0,RP1 ; ahn8_fs.c:2138      ADD16 RP0,RP1
.org 0x5828
    LDX16 RP0,[RP0] ; ahn8_fs.c:2139      LDX16 RP0,[RP0]
.org 0x582A
    MOV16 RP1,RP0 ; ahn8_fs.c:2140      MOV16 RP1,RP0
.org 0x582C
    POP16 RP0 ; ahn8_fs.c:2141      POP16 RP0
.org 0x582E
    CMP16 RP0,RP1 ; ahn8_fs.c:2142      CMP16 RP0,RP1
.org 0x5830
    LDI16 RP0,0x0001 ; ahn8_fs.c:2143      LDI16 RP0,1
.org 0x5834
    BLO +4 ; ahn8_fs.c:2144      BLO +4
.org 0x5836
    LDI16 RP0,0x0000 ; ahn8_fs.c:2145      LDI16 RP0,0
.org 0x583A
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2146      STXI16 [RP3+12],RP0
.org 0x583D
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2148      LDXI16 RP0,[RP3+10]
.org 0x5840
    OR R0,R1 ; ahn8_fs.c:2149      OR R0,R1
.org 0x5842
    BEQ +31 ; ahn8_fs.c:2150      BEQ L_254
.org 0x5844
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2152      LDXI16 RP0,[RP3+8]
.org 0x5847
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2153      LDI16 RP1,0xFFFF
.org 0x584B
    CMP16 RP0,RP1 ; ahn8_fs.c:2154      CMP16 RP0,RP1
.org 0x584D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2155      LDI16 RP0,1
.org 0x5851
    BEQ +4 ; ahn8_fs.c:2156      BEQ +4
.org 0x5853
    LDI16 RP0,0x0000 ; ahn8_fs.c:2157      LDI16 RP0,0
.org 0x5857
    OR R0,R1 ; ahn8_fs.c:2158      OR R0,R1
.org 0x5859
    LDI16 RP0,0x0000 ; ahn8_fs.c:2159      LDI16 RP0,0
.org 0x585D
    BEQ +2 ; ahn8_fs.c:2160      BEQ +2
.org 0x585F
    INC16 RP0 ; ahn8_fs.c:2161      INC16 RP0
.org 0x5861
    JR +4 ; ahn8_fs.c:2162      JR L_255
.org 0x5863
    LDI16 RP0,0x0000 ; ahn8_fs.c:2164      LDI16 RP0,0
.org 0x5867
    OR R0,R1 ; ahn8_fs.c:2166      OR R0,R1
.org 0x5869
    BEQ +7 ; ahn8_fs.c:2167      BEQ L_252
.org 0x586B
    LDI16 RP0,0x0001 ; ahn8_fs.c:2169      LDI16 RP0,0x0001
.org 0x586F
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2170      STXI16 [RP3+12],RP0
.org 0x5872
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2173      LDXI16 RP0,[RP3+0]
.org 0x5875
    PUSH16 RP0 ; ahn8_fs.c:2174      PUSH16 RP0
.org 0x5877
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2175      LDXI16 RP0,[RP3+6]
.org 0x587A
    POP16 RP1 ; ahn8_fs.c:2176      POP16 RP1
.org 0x587C
    STX16 [RP1],RP0 ; ahn8_fs.c:2177      STX16 [RP1],RP0
.org 0x587E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2178      LDXI16 RP0,[RP3+0]
.org 0x5881
    LDI16 RP1,0x0002 ; ahn8_fs.c:2179      LDI16 RP1,2
.org 0x5885
    ADD16 RP0,RP1 ; ahn8_fs.c:2180      ADD16 RP0,RP1
.org 0x5887
    PUSH16 RP0 ; ahn8_fs.c:2181      PUSH16 RP0
.org 0x5889
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2182      LDXI16 RP0,[RP3+8]
.org 0x588C
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:2183      LDXI16 RP1,[RP3+10]
.org 0x588F
    ADD16 RP0,RP1 ; ahn8_fs.c:2184      ADD16 RP0,RP1
.org 0x5891
    POP16 RP1 ; ahn8_fs.c:2185      POP16 RP1
.org 0x5893
    STX16 [RP1],RP0 ; ahn8_fs.c:2186      STX16 [RP1],RP0
.org 0x5895
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2187      LDXI16 RP0,[RP3+12]
.org 0x5898
    JR +4 ; ahn8_fs.c:2188      JR L_245
.org 0x589A
    LDI16 RP0,0x0000 ; ahn8_fs.c:2190      LDI16 RP0,0
.org 0x589E
    LDI16 RP1,0x000E ; ahn8_fs.c:2192      LDI16 RP1,14
.org 0x58A2
    ADD16 RP3,RP1 ; ahn8_fs.c:2193      ADD16 RP3,RP1
.org 0x58A4
    RET ; ahn8_fs.c:2194      RET
.org 0x58A5
    LDI16 RP1,0x0008 ; ahn8_fs.c:2198      LDI16 RP1,8
.org 0x58A9
    SUB16 RP3,RP1 ; ahn8_fs.c:2199      SUB16 RP3,RP1
.org 0x58AB
    LDI16 RP1,0xA000 ; ahn8_fs.c:2200      LDI16 RP1,0xA000
.org 0x58AF
    CMP16 RP3,RP1 ; ahn8_fs.c:2201      CMP16 RP3,RP1
.org 0x58B1
    BHS +3 ; ahn8_fs.c:2202      BHS +3
.org 0x58B3
    JMP 0x608E ; ahn8_fs.c:2203      JMP __frame_fault
.org 0x58B6
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2204      LDS16 RP0,[SP+4]
.org 0x58B9
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2205      STXI16 [RP3+0],RP0
.org 0x58BC
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2206      LDS16 RP0,[SP+2]
.org 0x58BF
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2207      STXI16 [RP3+2],RP0
.org 0x58C2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2210      LDXI16 RP0,[RP3+0]
.org 0x58C5
    LDX16 RP0,[RP0] ; ahn8_fs.c:2211      LDX16 RP0,[RP0]
.org 0x58C7
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:2212      LDXI16 RP1,[RP3+2]
.org 0x58CA
    ADD16 RP0,RP1 ; ahn8_fs.c:2213      ADD16 RP0,RP1
.org 0x58CC
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2214      STXI16 [RP3+4],RP0
.org 0x58CF
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2217      LDXI16 RP0,[RP3+4]
.org 0x58D2
    PUSH16 RP0 ; ahn8_fs.c:2218      PUSH16 RP0
.org 0x58D4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2219      LDXI16 RP0,[RP3+0]
.org 0x58D7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2220      LDX16 RP0,[RP0]
.org 0x58D9
    MOV16 RP1,RP0 ; ahn8_fs.c:2221      MOV16 RP1,RP0
.org 0x58DB
    POP16 RP0 ; ahn8_fs.c:2222      POP16 RP0
.org 0x58DD
    CMP16 RP0,RP1 ; ahn8_fs.c:2223      CMP16 RP0,RP1
.org 0x58DF
    BHS +53 ; ahn8_fs.c:2224      BHS L_260
.org 0x58E1
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2226      LDXI16 RP0,[RP3+0]
.org 0x58E4
    LDI16 RP1,0x0002 ; ahn8_fs.c:2227      LDI16 RP1,2
.org 0x58E8
    ADD16 RP0,RP1 ; ahn8_fs.c:2228      ADD16 RP0,RP1
.org 0x58EA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2229      LDX16 RP0,[RP0]
.org 0x58EC
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2230      LDI16 RP1,0xFFFF
.org 0x58F0
    CMP16 RP0,RP1 ; ahn8_fs.c:2231      CMP16 RP0,RP1
.org 0x58F2
    BNE +6 ; ahn8_fs.c:2232      BNE L_263
.org 0x58F4
    LDI16 RP0,0x0001 ; ahn8_fs.c:2234      LDI16 RP0,0x0001
.org 0x58F8
    JR +50 ; ahn8_fs.c:2235      JR L_256
.org 0x58FA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2237      LDXI16 RP0,[RP3+0]
.org 0x58FD
    LDI16 RP1,0x0002 ; ahn8_fs.c:2238      LDI16 RP1,2
.org 0x5901
    ADD16 RP0,RP1 ; ahn8_fs.c:2239      ADD16 RP0,RP1
.org 0x5903
    PUSH16 RP0 ; ahn8_fs.c:2240      PUSH16 RP0
.org 0x5905
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2241      LDXI16 RP0,[RP3+0]
.org 0x5908
    LDI16 RP1,0x0002 ; ahn8_fs.c:2242      LDI16 RP1,2
.org 0x590C
    ADD16 RP0,RP1 ; ahn8_fs.c:2243      ADD16 RP0,RP1
.org 0x590E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2244      LDX16 RP0,[RP0]
.org 0x5910
    INC16 RP0 ; ahn8_fs.c:2245      INC16 RP0
.org 0x5912
    POP16 RP1 ; ahn8_fs.c:2246      POP16 RP1
.org 0x5914
    STX16 [RP1],RP0 ; ahn8_fs.c:2247      STX16 [RP1],RP0
.org 0x5916
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2251      LDXI16 RP0,[RP3+0]
.org 0x5919
    PUSH16 RP0 ; ahn8_fs.c:2252      PUSH16 RP0
.org 0x591B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2253      LDXI16 RP0,[RP3+4]
.org 0x591E
    POP16 RP1 ; ahn8_fs.c:2254      POP16 RP1
.org 0x5920
    STX16 [RP1],RP0 ; ahn8_fs.c:2255      STX16 [RP1],RP0
.org 0x5922
    LDI16 RP0,0x0000 ; ahn8_fs.c:2256      LDI16 RP0,0x0000
.org 0x5926
    JR +4 ; ahn8_fs.c:2257      JR L_256
.org 0x5928
    LDI16 RP0,0x0000 ; ahn8_fs.c:2259      LDI16 RP0,0
.org 0x592C
    LDI16 RP1,0x0008 ; ahn8_fs.c:2261      LDI16 RP1,8
.org 0x5930
    ADD16 RP3,RP1 ; ahn8_fs.c:2262      ADD16 RP3,RP1
.org 0x5932
    RET ; ahn8_fs.c:2263      RET
.org 0x5933
    LDI16 RP1,0x000C ; ahn8_fs.c:2267      LDI16 RP1,12
.org 0x5937
    SUB16 RP3,RP1 ; ahn8_fs.c:2268      SUB16 RP3,RP1
.org 0x5939
    LDI16 RP1,0xA000 ; ahn8_fs.c:2269      LDI16 RP1,0xA000
.org 0x593D
    CMP16 RP3,RP1 ; ahn8_fs.c:2270      CMP16 RP3,RP1
.org 0x593F
    BHS +3 ; ahn8_fs.c:2271      BHS +3
.org 0x5941
    JMP 0x608E ; ahn8_fs.c:2272      JMP __frame_fault
.org 0x5944
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2273      LDS16 RP0,[SP+6]
.org 0x5947
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2274      STXI16 [RP3+0],RP0
.org 0x594A
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2275      LDS16 RP0,[SP+4]
.org 0x594D
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2276      STXI16 [RP3+2],RP0
.org 0x5950
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2277      LDS16 RP0,[SP+2]
.org 0x5953
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2278      STXI16 [RP3+4],RP0
.org 0x5956
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2281      LDXI16 RP0,[RP3+2]
.org 0x5959
    LDX16 RP0,[RP0] ; ahn8_fs.c:2282      LDX16 RP0,[RP0]
.org 0x595B
    PUSH16 RP0 ; ahn8_fs.c:2283      PUSH16 RP0
.org 0x595D
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2284      LDXI16 RP0,[RP3+4]
.org 0x5960
    LDX16 RP0,[RP0] ; ahn8_fs.c:2285      LDX16 RP0,[RP0]
.org 0x5962
    MOV16 RP1,RP0 ; ahn8_fs.c:2286      MOV16 RP1,RP0
.org 0x5964
    POP16 RP0 ; ahn8_fs.c:2287      POP16 RP0
.org 0x5966
    SUB16 RP0,RP1 ; ahn8_fs.c:2288      SUB16 RP0,RP1
.org 0x5968
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2289      STXI16 [RP3+6],RP0
.org 0x596B
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2291      LDXI16 RP0,[RP3+2]
.org 0x596E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2292      LDX16 RP0,[RP0]
.org 0x5970
    PUSH16 RP0 ; ahn8_fs.c:2293      PUSH16 RP0
.org 0x5972
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2294      LDXI16 RP0,[RP3+4]
.org 0x5975
    LDX16 RP0,[RP0] ; ahn8_fs.c:2295      LDX16 RP0,[RP0]
.org 0x5977
    MOV16 RP1,RP0 ; ahn8_fs.c:2296      MOV16 RP1,RP0
.org 0x5979
    POP16 RP0 ; ahn8_fs.c:2297      POP16 RP0
.org 0x597B
    CMP16 RP0,RP1 ; ahn8_fs.c:2298      CMP16 RP0,RP1
.org 0x597D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2299      LDI16 RP0,1
.org 0x5981
    BLO +4 ; ahn8_fs.c:2300      BLO +4
.org 0x5983
    LDI16 RP0,0x0000 ; ahn8_fs.c:2301      LDI16 RP0,0
.org 0x5987
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2302      STXI16 [RP3+8],RP0
.org 0x598A
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2304      LDXI16 RP0,[RP3+2]
.org 0x598D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2305      LDI16 RP1,2
.org 0x5991
    ADD16 RP0,RP1 ; ahn8_fs.c:2306      ADD16 RP0,RP1
.org 0x5993
    LDX16 RP0,[RP0] ; ahn8_fs.c:2307      LDX16 RP0,[RP0]
.org 0x5995
    PUSH16 RP0 ; ahn8_fs.c:2308      PUSH16 RP0
.org 0x5997
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2309      LDXI16 RP0,[RP3+4]
.org 0x599A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2310      LDI16 RP1,2
.org 0x599E
    ADD16 RP0,RP1 ; ahn8_fs.c:2311      ADD16 RP0,RP1
.org 0x59A0
    LDX16 RP0,[RP0] ; ahn8_fs.c:2312      LDX16 RP0,[RP0]
.org 0x59A2
    MOV16 RP1,RP0 ; ahn8_fs.c:2313      MOV16 RP1,RP0
.org 0x59A4
    POP16 RP0 ; ahn8_fs.c:2314      POP16 RP0
.org 0x59A6
    SUB16 RP0,RP1 ; ahn8_fs.c:2315      SUB16 RP0,RP1
.org 0x59A8
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:2316      LDXI16 RP1,[RP3+8]
.org 0x59AB
    SUB16 RP0,RP1 ; ahn8_fs.c:2317      SUB16 RP0,RP1
.org 0x59AD
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2318      STXI16 [RP3+10],RP0
.org 0x59B0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2321      LDXI16 RP0,[RP3+0]
.org 0x59B3
    PUSH16 RP0 ; ahn8_fs.c:2322      PUSH16 RP0
.org 0x59B5
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2323      LDXI16 RP0,[RP3+6]
.org 0x59B8
    POP16 RP1 ; ahn8_fs.c:2324      POP16 RP1
.org 0x59BA
    STX16 [RP1],RP0 ; ahn8_fs.c:2325      STX16 [RP1],RP0
.org 0x59BC
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2326      LDXI16 RP0,[RP3+0]
.org 0x59BF
    LDI16 RP1,0x0002 ; ahn8_fs.c:2327      LDI16 RP1,2
.org 0x59C3
    ADD16 RP0,RP1 ; ahn8_fs.c:2328      ADD16 RP0,RP1
.org 0x59C5
    PUSH16 RP0 ; ahn8_fs.c:2329      PUSH16 RP0
.org 0x59C7
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2330      LDXI16 RP0,[RP3+10]
.org 0x59CA
    POP16 RP1 ; ahn8_fs.c:2331      POP16 RP1
.org 0x59CC
    STX16 [RP1],RP0 ; ahn8_fs.c:2332      STX16 [RP1],RP0
.org 0x59CE
    LDI16 RP0,0x0000 ; ahn8_fs.c:2334      LDI16 RP0,0
.org 0x59D2
    LDI16 RP1,0x000C ; ahn8_fs.c:2336      LDI16 RP1,12
.org 0x59D6
    ADD16 RP3,RP1 ; ahn8_fs.c:2337      ADD16 RP3,RP1
.org 0x59D8
    RET ; ahn8_fs.c:2338      RET
.org 0x59D9
    LDI16 RP1,0x000A ; ahn8_fs.c:2342      LDI16 RP1,10
.org 0x59DD
    SUB16 RP3,RP1 ; ahn8_fs.c:2343      SUB16 RP3,RP1
.org 0x59DF
    LDI16 RP1,0xA000 ; ahn8_fs.c:2344      LDI16 RP1,0xA000
.org 0x59E3
    CMP16 RP3,RP1 ; ahn8_fs.c:2345      CMP16 RP3,RP1
.org 0x59E5
    BHS +3 ; ahn8_fs.c:2346      BHS +3
.org 0x59E7
    JMP 0x608E ; ahn8_fs.c:2347      JMP __frame_fault
.org 0x59EA
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2348      LDS16 RP0,[SP+2]
.org 0x59ED
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2349      STXI16 [RP3+0],RP0
.org 0x59F0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2351      LDXI16 RP0,[RP3+0]
.org 0x59F3
    PUSH16 RP0 ; ahn8_fs.c:2352      PUSH16 RP0
.org 0x59F5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2353      LDXI16 RP0,[RP3+0]
.org 0x59F8
    LDX16 RP0,[RP0] ; ahn8_fs.c:2354      LDX16 RP0,[RP0]
.org 0x59FA
    SHR R1 ; ahn8_fs.c:2355      SHR R1
.org 0x59FC
    RCR R0 ; ahn8_fs.c:2356      RCR R0
.org 0x59FE
    PUSH16 RP0 ; ahn8_fs.c:2357      PUSH16 RP0
.org 0x5A00
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2358      LDXI16 RP0,[RP3+0]
.org 0x5A03
    LDI16 RP1,0x0002 ; ahn8_fs.c:2359      LDI16 RP1,2
.org 0x5A07
    ADD16 RP0,RP1 ; ahn8_fs.c:2360      ADD16 RP0,RP1
.org 0x5A09
    LDX16 RP0,[RP0] ; ahn8_fs.c:2361      LDX16 RP0,[RP0]
.org 0x5A0B
    MOV R1,R0 ; ahn8_fs.c:2362      MOV R1,R0
.org 0x5A0D
    LDI R0,0x00 ; ahn8_fs.c:2363      LDI R0,0
.org 0x5A10
    LDI R2,0x07 ; ahn8_fs.c:2364      LDI R2,7
.org 0x5A13
    SHL R0 ; ahn8_fs.c:2366      SHL R0
.org 0x5A15
    RCL R1 ; ahn8_fs.c:2367      RCL R1
.org 0x5A17
    DEC R2 ; ahn8_fs.c:2368      DEC R2
.org 0x5A19
    BNE -8 ; ahn8_fs.c:2369      BNE L_274
.org 0x5A1B
    MOV16 RP1,RP0 ; ahn8_fs.c:2370      MOV16 RP1,RP0
.org 0x5A1D
    POP16 RP0 ; ahn8_fs.c:2371      POP16 RP0
.org 0x5A1F
    OR R0,R2 ; ahn8_fs.c:2372      OR R0,R2
.org 0x5A21
    OR R1,R3 ; ahn8_fs.c:2373      OR R1,R3
.org 0x5A23
    POP16 RP1 ; ahn8_fs.c:2374      POP16 RP1
.org 0x5A25
    STX16 [RP1],RP0 ; ahn8_fs.c:2375      STX16 [RP1],RP0
.org 0x5A27
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2376      LDXI16 RP0,[RP3+0]
.org 0x5A2A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2377      LDI16 RP1,2
.org 0x5A2E
    ADD16 RP0,RP1 ; ahn8_fs.c:2378      ADD16 RP0,RP1
.org 0x5A30
    PUSH16 RP0 ; ahn8_fs.c:2379      PUSH16 RP0
.org 0x5A32
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2380      LDXI16 RP0,[RP3+0]
.org 0x5A35
    LDI16 RP1,0x0002 ; ahn8_fs.c:2381      LDI16 RP1,2
.org 0x5A39
    ADD16 RP0,RP1 ; ahn8_fs.c:2382      ADD16 RP0,RP1
.org 0x5A3B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2383      LDX16 RP0,[RP0]
.org 0x5A3D
    SHR R1 ; ahn8_fs.c:2384      SHR R1
.org 0x5A3F
    RCR R0 ; ahn8_fs.c:2385      RCR R0
.org 0x5A41
    POP16 RP1 ; ahn8_fs.c:2386      POP16 RP1
.org 0x5A43
    STX16 [RP1],RP0 ; ahn8_fs.c:2387      STX16 [RP1],RP0
.org 0x5A45
    LDI16 RP0,0x0000 ; ahn8_fs.c:2389      LDI16 RP0,0
.org 0x5A49
    LDI16 RP1,0x000A ; ahn8_fs.c:2391      LDI16 RP1,10
.org 0x5A4D
    ADD16 RP3,RP1 ; ahn8_fs.c:2392      ADD16 RP3,RP1
.org 0x5A4F
    RET ; ahn8_fs.c:2393      RET
.org 0x5A50
    LDI16 RP1,0x000A ; ahn8_fs.c:2397      LDI16 RP1,10
.org 0x5A54
    SUB16 RP3,RP1 ; ahn8_fs.c:2398      SUB16 RP3,RP1
.org 0x5A56
    LDI16 RP1,0xA000 ; ahn8_fs.c:2399      LDI16 RP1,0xA000
.org 0x5A5A
    CMP16 RP3,RP1 ; ahn8_fs.c:2400      CMP16 RP3,RP1
.org 0x5A5C
    BHS +3 ; ahn8_fs.c:2401      BHS +3
.org 0x5A5E
    JMP 0x608E ; ahn8_fs.c:2402      JMP __frame_fault
.org 0x5A61
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2403      LDS16 RP0,[SP+2]
.org 0x5A64
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2404      STXI16 [RP3+0],RP0
.org 0x5A67
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2407      LDXI16 RP0,[RP3+0]
.org 0x5A6A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2408      LDI16 RP1,2
.org 0x5A6E
    ADD16 RP0,RP1 ; ahn8_fs.c:2409      ADD16 RP0,RP1
.org 0x5A70
    LDX16 RP0,[RP0] ; ahn8_fs.c:2410      LDX16 RP0,[RP0]
.org 0x5A72
    LDI R0,0x00 ; ahn8_fs.c:2411      LDI R0,0
.org 0x5A75
    ANDI R1,0x80 ; ahn8_fs.c:2412      ANDI R1,128
.org 0x5A78
    OR R0,R1 ; ahn8_fs.c:2413      OR R0,R1
.org 0x5A7A
    BEQ +6 ; ahn8_fs.c:2414      BEQ L_278
.org 0x5A7C
    LDI16 RP0,0x0001 ; ahn8_fs.c:2416      LDI16 RP0,0x0001
.org 0x5A80
    JR +89 ; ahn8_fs.c:2417      JR L_275
.org 0x5A82
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2420      LDXI16 RP0,[RP3+0]
.org 0x5A85
    LDI16 RP1,0x0002 ; ahn8_fs.c:2421      LDI16 RP1,2
.org 0x5A89
    ADD16 RP0,RP1 ; ahn8_fs.c:2422      ADD16 RP0,RP1
.org 0x5A8B
    PUSH16 RP0 ; ahn8_fs.c:2423      PUSH16 RP0
.org 0x5A8D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2424      LDXI16 RP0,[RP3+0]
.org 0x5A90
    LDI16 RP1,0x0002 ; ahn8_fs.c:2425      LDI16 RP1,2
.org 0x5A94
    ADD16 RP0,RP1 ; ahn8_fs.c:2426      ADD16 RP0,RP1
.org 0x5A96
    LDX16 RP0,[RP0] ; ahn8_fs.c:2427      LDX16 RP0,[RP0]
.org 0x5A98
    SHL R0 ; ahn8_fs.c:2428      SHL R0
.org 0x5A9A
    RCL R1 ; ahn8_fs.c:2429      RCL R1
.org 0x5A9C
    PUSH16 RP0 ; ahn8_fs.c:2430      PUSH16 RP0
.org 0x5A9E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2431      LDXI16 RP0,[RP3+0]
.org 0x5AA1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2432      LDX16 RP0,[RP0]
.org 0x5AA3
    MOV R0,R1 ; ahn8_fs.c:2433      MOV R0,R1
.org 0x5AA5
    LDI R1,0x00 ; ahn8_fs.c:2434      LDI R1,0
.org 0x5AA8
    LDI R2,0x07 ; ahn8_fs.c:2435      LDI R2,7
.org 0x5AAB
    SHR R1 ; ahn8_fs.c:2437      SHR R1
.org 0x5AAD
    RCR R0 ; ahn8_fs.c:2438      RCR R0
.org 0x5AAF
    DEC R2 ; ahn8_fs.c:2439      DEC R2
.org 0x5AB1
    BNE -8 ; ahn8_fs.c:2440      BNE L_280
.org 0x5AB3
    MOV16 RP1,RP0 ; ahn8_fs.c:2441      MOV16 RP1,RP0
.org 0x5AB5
    POP16 RP0 ; ahn8_fs.c:2442      POP16 RP0
.org 0x5AB7
    OR R0,R2 ; ahn8_fs.c:2443      OR R0,R2
.org 0x5AB9
    OR R1,R3 ; ahn8_fs.c:2444      OR R1,R3
.org 0x5ABB
    POP16 RP1 ; ahn8_fs.c:2445      POP16 RP1
.org 0x5ABD
    STX16 [RP1],RP0 ; ahn8_fs.c:2446      STX16 [RP1],RP0
.org 0x5ABF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2447      LDXI16 RP0,[RP3+0]
.org 0x5AC2
    PUSH16 RP0 ; ahn8_fs.c:2448      PUSH16 RP0
.org 0x5AC4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2449      LDXI16 RP0,[RP3+0]
.org 0x5AC7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2450      LDX16 RP0,[RP0]
.org 0x5AC9
    SHL R0 ; ahn8_fs.c:2451      SHL R0
.org 0x5ACB
    RCL R1 ; ahn8_fs.c:2452      RCL R1
.org 0x5ACD
    POP16 RP1 ; ahn8_fs.c:2453      POP16 RP1
.org 0x5ACF
    STX16 [RP1],RP0 ; ahn8_fs.c:2454      STX16 [RP1],RP0
.org 0x5AD1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2455      LDI16 RP0,0x0000
.org 0x5AD5
    JR +4 ; ahn8_fs.c:2456      JR L_275
.org 0x5AD7
    LDI16 RP0,0x0000 ; ahn8_fs.c:2458      LDI16 RP0,0
.org 0x5ADB
    LDI16 RP1,0x000A ; ahn8_fs.c:2460      LDI16 RP1,10
.org 0x5ADF
    ADD16 RP3,RP1 ; ahn8_fs.c:2461      ADD16 RP3,RP1
.org 0x5AE1
    RET ; ahn8_fs.c:2462      RET
.org 0x5AE2
    LDI16 RP1,0x000C ; ahn8_fs.c:2466      LDI16 RP1,12
.org 0x5AE6
    SUB16 RP3,RP1 ; ahn8_fs.c:2467      SUB16 RP3,RP1
.org 0x5AE8
    LDI16 RP1,0xA000 ; ahn8_fs.c:2468      LDI16 RP1,0xA000
.org 0x5AEC
    CMP16 RP3,RP1 ; ahn8_fs.c:2469      CMP16 RP3,RP1
.org 0x5AEE
    BHS +3 ; ahn8_fs.c:2470      BHS +3
.org 0x5AF0
    JMP 0x608E ; ahn8_fs.c:2471      JMP __frame_fault
.org 0x5AF3
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2472      LDS16 RP0,[SP+2]
.org 0x5AF6
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2473      STXI16 [RP3+0],RP0
.org 0x5AF9
    LD R0,[0x8B3C] ; ahn8_fs.c:2477      LD R0,[g_cache_valid_563]
.org 0x5AFD
    LDI R1,0x00 ; ahn8_fs.c:2478      LDI R1,0
.org 0x5B00
    OR R0,R1 ; ahn8_fs.c:2479      OR R0,R1
.org 0x5B02
    BEQ +28 ; ahn8_fs.c:2480      BEQ L_287
.org 0x5B04
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2482      LDXI16 RP0,[RP3+0]
.org 0x5B07
    PUSH16 RP0 ; ahn8_fs.c:2483      PUSH16 RP0
.org 0x5B09
    LDI16 RP0,0x8B25 ; ahn8_fs.c:2484      LDI16 RP0,g_cache_lba_540
.org 0x5B0D
    PUSH16 RP0 ; ahn8_fs.c:2485      PUSH16 RP0
.org 0x5B0F
    CALL 0x569E ; ahn8_fs.c:2486      CALL fn_eq32_60
.org 0x5B12
    ADJSP +4 ; ahn8_fs.c:2487      ADJSP +4
.org 0x5B14
    OR R0,R1 ; ahn8_fs.c:2488      OR R0,R1
.org 0x5B16
    LDI16 RP0,0x0000 ; ahn8_fs.c:2489      LDI16 RP0,0
.org 0x5B1A
    BEQ +2 ; ahn8_fs.c:2490      BEQ +2
.org 0x5B1C
    INC16 RP0 ; ahn8_fs.c:2491      INC16 RP0
.org 0x5B1E
    JR +4 ; ahn8_fs.c:2492      JR L_288
.org 0x5B20
    LDI16 RP0,0x0000 ; ahn8_fs.c:2494      LDI16 RP0,0
.org 0x5B24
    OR R0,R1 ; ahn8_fs.c:2496      OR R0,R1
.org 0x5B26
    BEQ +6 ; ahn8_fs.c:2497      BEQ L_285
.org 0x5B28
    LDI16 RP0,0x0000 ; ahn8_fs.c:2499      LDI16 RP0,0x0000
.org 0x5B2C
    JR +94 ; ahn8_fs.c:2500      JR L_281
.org 0x5B2E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2503      LDI16 RP0,0x0000
.org 0x5B32
    LDI R1,0x00 ; ahn8_fs.c:2504      LDI R1,0
.org 0x5B35
    ST [0x8B3C],R0 ; ahn8_fs.c:2505      ST [g_cache_valid_563+0],R0
.org 0x5B39
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2507      LDXI16 RP0,[RP3+0]
.org 0x5B3C
    LDX16 RP0,[RP0] ; ahn8_fs.c:2508      LDX16 RP0,[RP0]
.org 0x5B3E
    PUSH16 RP0 ; ahn8_fs.c:2509      PUSH16 RP0
.org 0x5B40
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2510      LDXI16 RP0,[RP3+0]
.org 0x5B43
    LDI16 RP1,0x0002 ; ahn8_fs.c:2511      LDI16 RP1,2
.org 0x5B47
    ADD16 RP0,RP1 ; ahn8_fs.c:2512      ADD16 RP0,RP1
.org 0x5B49
    LDX16 RP0,[RP0] ; ahn8_fs.c:2513      LDX16 RP0,[RP0]
.org 0x5B4B
    PUSH16 RP0 ; ahn8_fs.c:2514      PUSH16 RP0
.org 0x5B4D
    LDI16 RP0,0x8909 ; ahn8_fs.c:2515      LDI16 RP0,g_sector_0
.org 0x5B51
    PUSH16 RP0 ; ahn8_fs.c:2516      PUSH16 RP0
.org 0x5B53
    CALL 0x0FA6 ; ahn8_fs.c:2517      CALL c_61686E385F73645F72656164
.org 0x5B56
    ADJSP +6 ; ahn8_fs.c:2518      ADJSP +6
.org 0x5B58
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2519      STXI16 [RP3+2],RP0
.org 0x5B5B
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2521      LDXI16 RP0,[RP3+2]
.org 0x5B5E
    OR R0,R1 ; ahn8_fs.c:2522      OR R0,R1
.org 0x5B60
    BEQ +5 ; ahn8_fs.c:2523      BEQ L_289
.org 0x5B62
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2525      LDXI16 RP0,[RP3+2]
.org 0x5B65
    JR +37 ; ahn8_fs.c:2526      JR L_281
.org 0x5B67
    LDI16 RP0,0x8B25 ; ahn8_fs.c:2529      LDI16 RP0,g_cache_lba_540
.org 0x5B6B
    PUSH16 RP0 ; ahn8_fs.c:2530      PUSH16 RP0
.org 0x5B6D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2531      LDXI16 RP0,[RP3+0]
.org 0x5B70
    PUSH16 RP0 ; ahn8_fs.c:2532      PUSH16 RP0
.org 0x5B72
    CALL 0x564E ; ahn8_fs.c:2533      CALL fn_copy32_59
.org 0x5B75
    ADJSP +4 ; ahn8_fs.c:2534      ADJSP +4
.org 0x5B77
    LDI16 RP0,0x0001 ; ahn8_fs.c:2535      LDI16 RP0,0x0001
.org 0x5B7B
    LDI R1,0x00 ; ahn8_fs.c:2536      LDI R1,0
.org 0x5B7E
    ST [0x8B3C],R0 ; ahn8_fs.c:2537      ST [g_cache_valid_563+0],R0
.org 0x5B82
    LDI16 RP0,0x0000 ; ahn8_fs.c:2538      LDI16 RP0,0x0000
.org 0x5B86
    JR +4 ; ahn8_fs.c:2539      JR L_281
.org 0x5B88
    LDI16 RP0,0x0000 ; ahn8_fs.c:2541      LDI16 RP0,0
.org 0x5B8C
    LDI16 RP1,0x000C ; ahn8_fs.c:2543      LDI16 RP1,12
.org 0x5B90
    ADD16 RP3,RP1 ; ahn8_fs.c:2544      ADD16 RP3,RP1
.org 0x5B92
    RET ; ahn8_fs.c:2545      RET
.org 0x5B93
    LDI16 RP1,0x000A ; ahn8_fs.c:2549      LDI16 RP1,10
.org 0x5B97
    SUB16 RP3,RP1 ; ahn8_fs.c:2550      SUB16 RP3,RP1
.org 0x5B99
    LDI16 RP1,0xA000 ; ahn8_fs.c:2551      LDI16 RP1,0xA000
.org 0x5B9D
    CMP16 RP3,RP1 ; ahn8_fs.c:2552      CMP16 RP3,RP1
.org 0x5B9F
    BHS +3 ; ahn8_fs.c:2553      BHS +3
.org 0x5BA1
    JMP 0x608E ; ahn8_fs.c:2554      JMP __frame_fault
.org 0x5BA4
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2555      LDS16 RP0,[SP+2]
.org 0x5BA7
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2556      STXI16 [RP3+0],RP0
.org 0x5BAA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2559      LDXI16 RP0,[RP3+0]
.org 0x5BAD
    LDI16 RP1,0x0002 ; ahn8_fs.c:2560      LDI16 RP1,2
.org 0x5BB1
    ADD16 RP0,RP1 ; ahn8_fs.c:2561      ADD16 RP0,RP1
.org 0x5BB3
    LDX16 RP0,[RP0] ; ahn8_fs.c:2562      LDX16 RP0,[RP0]
.org 0x5BB5
    OR R0,R1 ; ahn8_fs.c:2563      OR R0,R1
.org 0x5BB7
    BNE +33 ; ahn8_fs.c:2564      BNE L_296
.org 0x5BB9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2566      LDXI16 RP0,[RP3+0]
.org 0x5BBC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2567      LDX16 RP0,[RP0]
.org 0x5BBE
    LDI16 RP1,0x0002 ; ahn8_fs.c:2568      LDI16 RP1,0x0002
.org 0x5BC2
    CMP16 RP0,RP1 ; ahn8_fs.c:2569      CMP16 RP0,RP1
.org 0x5BC4
    LDI16 RP0,0x0001 ; ahn8_fs.c:2570      LDI16 RP0,1
.org 0x5BC8
    BLO +4 ; ahn8_fs.c:2571      BLO +4
.org 0x5BCA
    LDI16 RP0,0x0000 ; ahn8_fs.c:2572      LDI16 RP0,0
.org 0x5BCE
    OR R0,R1 ; ahn8_fs.c:2573      OR R0,R1
.org 0x5BD0
    LDI16 RP0,0x0000 ; ahn8_fs.c:2574      LDI16 RP0,0
.org 0x5BD4
    BEQ +2 ; ahn8_fs.c:2575      BEQ +2
.org 0x5BD6
    INC16 RP0 ; ahn8_fs.c:2576      INC16 RP0
.org 0x5BD8
    JR +4 ; ahn8_fs.c:2577      JR L_297
.org 0x5BDA
    LDI16 RP0,0x0000 ; ahn8_fs.c:2579      LDI16 RP0,0
.org 0x5BDE
    OR R0,R1 ; ahn8_fs.c:2581      OR R0,R1
.org 0x5BE0
    BEQ +6 ; ahn8_fs.c:2582      BEQ L_294
.org 0x5BE2
    LDI16 RP0,0x0000 ; ahn8_fs.c:2584      LDI16 RP0,0x0000
.org 0x5BE6
    JR +57 ; ahn8_fs.c:2585      JR L_291
.org 0x5BE8
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2588      LDXI16 RP0,[RP3+0]
.org 0x5BEB
    LDI16 RP1,0x0002 ; ahn8_fs.c:2589      LDI16 RP1,2
.org 0x5BEF
    ADD16 RP0,RP1 ; ahn8_fs.c:2590      ADD16 RP0,RP1
.org 0x5BF1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2591      LDX16 RP0,[RP0]
.org 0x5BF3
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:2592      LDI16 RP1,0x0FF0
.org 0x5BF7
    CMP16 RP0,RP1 ; ahn8_fs.c:2593      CMP16 RP0,RP1
.org 0x5BF9
    BLO +6 ; ahn8_fs.c:2594      BLO L_298
.org 0x5BFB
    LDI16 RP0,0x0000 ; ahn8_fs.c:2596      LDI16 RP0,0x0000
.org 0x5BFF
    JR +32 ; ahn8_fs.c:2597      JR L_291
.org 0x5C01
    LDI16 RP0,0x8B1D ; ahn8_fs.c:2600      LDI16 RP0,g_last_cluster_532
.org 0x5C05
    PUSH16 RP0 ; ahn8_fs.c:2601      PUSH16 RP0
.org 0x5C07
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2602      LDXI16 RP0,[RP3+0]
.org 0x5C0A
    PUSH16 RP0 ; ahn8_fs.c:2603      PUSH16 RP0
.org 0x5C0C
    CALL 0x5714 ; ahn8_fs.c:2604      CALL fn_lt32_61
.org 0x5C0F
    ADJSP +4 ; ahn8_fs.c:2605      ADJSP +4
.org 0x5C11
    OR R0,R1 ; ahn8_fs.c:2606      OR R0,R1
.org 0x5C13
    LDI16 RP0,0x0000 ; ahn8_fs.c:2607      LDI16 RP0,0
.org 0x5C17
    BNE +2 ; ahn8_fs.c:2608      BNE +2
.org 0x5C19
    INC16 RP0 ; ahn8_fs.c:2609      INC16 RP0
.org 0x5C1B
    JR +4 ; ahn8_fs.c:2610      JR L_291
.org 0x5C1D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2612      LDI16 RP0,0
.org 0x5C21
    LDI16 RP1,0x000A ; ahn8_fs.c:2614      LDI16 RP1,10
.org 0x5C25
    ADD16 RP3,RP1 ; ahn8_fs.c:2615      ADD16 RP3,RP1
.org 0x5C27
    RET ; ahn8_fs.c:2616      RET
.org 0x5C28
    LDI16 RP1,0x000C ; ahn8_fs.c:2620      LDI16 RP1,12
.org 0x5C2C
    SUB16 RP3,RP1 ; ahn8_fs.c:2621      SUB16 RP3,RP1
.org 0x5C2E
    LDI16 RP1,0xA000 ; ahn8_fs.c:2622      LDI16 RP1,0xA000
.org 0x5C32
    CMP16 RP3,RP1 ; ahn8_fs.c:2623      CMP16 RP3,RP1
.org 0x5C34
    BHS +3 ; ahn8_fs.c:2624      BHS +3
.org 0x5C36
    JMP 0x608E ; ahn8_fs.c:2625      JMP __frame_fault
.org 0x5C39
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2626      LDS16 RP0,[SP+2]
.org 0x5C3C
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2627      STXI16 [RP3+0],RP0
.org 0x5C3F
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2633      LDI16 RP0,g_current_544
.org 0x5C43
    PUSH16 RP0 ; ahn8_fs.c:2634      PUSH16 RP0
.org 0x5C45
    CALL 0x5B93 ; ahn8_fs.c:2635      CALL fn_legal_cluster_68
.org 0x5C48
    ADJSP +2 ; ahn8_fs.c:2636      ADJSP +2
.org 0x5C4A
    OR R0,R1 ; ahn8_fs.c:2637      OR R0,R1
.org 0x5C4C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2638      LDI16 RP0,0
.org 0x5C50
    BNE +2 ; ahn8_fs.c:2639      BNE +2
.org 0x5C52
    INC16 RP0 ; ahn8_fs.c:2640      INC16 RP0
.org 0x5C54
    OR R0,R1 ; ahn8_fs.c:2641      OR R0,R1
.org 0x5C56
    BEQ +7 ; ahn8_fs.c:2642      BEQ L_306
.org 0x5C58
    LDI16 RP0,0x0102 ; ahn8_fs.c:2644      LDI16 RP0,0x0102
.org 0x5C5C
    JMP 0x5D47 ; ahn8_fs.c:2645      JMP L_300
.org 0x5C5F
    LDI16 RP0,0x0006 ; ahn8_fs.c:2648      LDI16 RP0,6
.org 0x5C63
    ADD16 RP0,RP3 ; ahn8_fs.c:2649      ADD16 RP0,RP3
.org 0x5C65
    PUSH16 RP0 ; ahn8_fs.c:2650      PUSH16 RP0
.org 0x5C67
    LDI16 RP0,0x0002 ; ahn8_fs.c:2651      LDI16 RP0,0x0002
.org 0x5C6B
    PUSH16 RP0 ; ahn8_fs.c:2652      PUSH16 RP0
.org 0x5C6D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2653      LDI16 RP0,0x0000
.org 0x5C71
    PUSH16 RP0 ; ahn8_fs.c:2654      PUSH16 RP0
.org 0x5C73
    CALL 0x5602 ; ahn8_fs.c:2655      CALL fn_set32_58
.org 0x5C76
    ADJSP +6 ; ahn8_fs.c:2656      ADJSP +6
.org 0x5C78
    LDI16 RP0,0x0002 ; ahn8_fs.c:2657      LDI16 RP0,2
.org 0x5C7C
    ADD16 RP0,RP3 ; ahn8_fs.c:2658      ADD16 RP0,RP3
.org 0x5C7E
    PUSH16 RP0 ; ahn8_fs.c:2659      PUSH16 RP0
.org 0x5C80
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2660      LDI16 RP0,g_current_544
.org 0x5C84
    PUSH16 RP0 ; ahn8_fs.c:2661      PUSH16 RP0
.org 0x5C86
    LDI16 RP0,0x0006 ; ahn8_fs.c:2662      LDI16 RP0,6
.org 0x5C8A
    ADD16 RP0,RP3 ; ahn8_fs.c:2663      ADD16 RP0,RP3
.org 0x5C8C
    PUSH16 RP0 ; ahn8_fs.c:2664      PUSH16 RP0
.org 0x5C8E
    CALL 0x5933 ; ahn8_fs.c:2665      CALL fn_sub32_64
.org 0x5C91
    ADJSP +6 ; ahn8_fs.c:2666      ADJSP +6
.org 0x5C93
    LD16 RP0,[0x8B31] ; ahn8_fs.c:2668      LD16 RP0,[g_spc_552]
.org 0x5C97
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2669      STXI16 [RP3+10],RP0
.org 0x5C9A
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2671      LDXI16 RP0,[RP3+10]
.org 0x5C9D
    LDI16 RP1,0x0001 ; ahn8_fs.c:2672      LDI16 RP1,0x0001
.org 0x5CA1
    CMP16 RP0,RP1 ; ahn8_fs.c:2673      CMP16 RP0,RP1
.org 0x5CA3
    BLS +36 ; ahn8_fs.c:2674      BLS L_311
.org 0x5CA5
    LDI16 RP0,0x0002 ; ahn8_fs.c:2676      LDI16 RP0,2
.org 0x5CA9
    ADD16 RP0,RP3 ; ahn8_fs.c:2677      ADD16 RP0,RP3
.org 0x5CAB
    PUSH16 RP0 ; ahn8_fs.c:2678      PUSH16 RP0
.org 0x5CAD
    CALL 0x5A50 ; ahn8_fs.c:2679      CALL fn_shl32_66
.org 0x5CB0
    ADJSP +2 ; ahn8_fs.c:2680      ADJSP +2
.org 0x5CB2
    OR R0,R1 ; ahn8_fs.c:2681      OR R0,R1
.org 0x5CB4
    BEQ +7 ; ahn8_fs.c:2682      BEQ L_312
.org 0x5CB6
    LDI16 RP0,0x0102 ; ahn8_fs.c:2684      LDI16 RP0,0x0102
.org 0x5CBA
    JMP 0x5D47 ; ahn8_fs.c:2685      JMP L_300
.org 0x5CBD
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2688      LDXI16 RP0,[RP3+10]
.org 0x5CC0
    SHR R1 ; ahn8_fs.c:2689      SHR R1
.org 0x5CC2
    RCR R0 ; ahn8_fs.c:2690      RCR R0
.org 0x5CC4
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2691      STXI16 [RP3+10],RP0
.org 0x5CC7
    JR -47 ; ahn8_fs.c:2692      JR L_309
.org 0x5CC9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2696      LDXI16 RP0,[RP3+0]
.org 0x5CCC
    PUSH16 RP0 ; ahn8_fs.c:2697      PUSH16 RP0
.org 0x5CCE
    LDI16 RP0,0x8B19 ; ahn8_fs.c:2698      LDI16 RP0,g_data_start_528
.org 0x5CD2
    PUSH16 RP0 ; ahn8_fs.c:2699      PUSH16 RP0
.org 0x5CD4
    LDI16 RP0,0x0002 ; ahn8_fs.c:2700      LDI16 RP0,2
.org 0x5CD8
    ADD16 RP0,RP3 ; ahn8_fs.c:2701      ADD16 RP0,RP3
.org 0x5CDA
    PUSH16 RP0 ; ahn8_fs.c:2702      PUSH16 RP0
.org 0x5CDC
    CALL 0x57A4 ; ahn8_fs.c:2703      CALL fn_add32_62
.org 0x5CDF
    ADJSP +6 ; ahn8_fs.c:2704      ADJSP +6
.org 0x5CE1
    OR R0,R1 ; ahn8_fs.c:2705      OR R0,R1
.org 0x5CE3
    BNE +28 ; ahn8_fs.c:2706      BNE L_318
.org 0x5CE5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2708      LDXI16 RP0,[RP3+0]
.org 0x5CE8
    PUSH16 RP0 ; ahn8_fs.c:2709      PUSH16 RP0
.org 0x5CEA
    LD16 RP0,[0x8B35] ; ahn8_fs.c:2710      LD16 RP0,[g_within_556]
.org 0x5CEE
    PUSH16 RP0 ; ahn8_fs.c:2711      PUSH16 RP0
.org 0x5CF0
    CALL 0x58A5 ; ahn8_fs.c:2712      CALL fn_add16_63
.org 0x5CF3
    ADJSP +4 ; ahn8_fs.c:2713      ADJSP +4
.org 0x5CF5
    OR R0,R1 ; ahn8_fs.c:2714      OR R0,R1
.org 0x5CF7
    LDI16 RP0,0x0000 ; ahn8_fs.c:2715      LDI16 RP0,0
.org 0x5CFB
    BEQ +2 ; ahn8_fs.c:2716      BEQ +2
.org 0x5CFD
    INC16 RP0 ; ahn8_fs.c:2717      INC16 RP0
.org 0x5CFF
    JR +4 ; ahn8_fs.c:2718      JR L_319
.org 0x5D01
    LDI16 RP0,0x0001 ; ahn8_fs.c:2720      LDI16 RP0,1
.org 0x5D05
    OR R0,R1 ; ahn8_fs.c:2722      OR R0,R1
.org 0x5D07
    BNE +38 ; ahn8_fs.c:2723      BNE L_316
.org 0x5D09
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2725      LDXI16 RP0,[RP3+0]
.org 0x5D0C
    PUSH16 RP0 ; ahn8_fs.c:2726      PUSH16 RP0
.org 0x5D0E
    LDI16 RP0,0x8B0D ; ahn8_fs.c:2727      LDI16 RP0,g_volume_end_516
.org 0x5D12
    PUSH16 RP0 ; ahn8_fs.c:2728      PUSH16 RP0
.org 0x5D14
    CALL 0x5714 ; ahn8_fs.c:2729      CALL fn_lt32_61
.org 0x5D17
    ADJSP +4 ; ahn8_fs.c:2730      ADJSP +4
.org 0x5D19
    OR R0,R1 ; ahn8_fs.c:2731      OR R0,R1
.org 0x5D1B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2732      LDI16 RP0,0
.org 0x5D1F
    BNE +2 ; ahn8_fs.c:2733      BNE +2
.org 0x5D21
    INC16 RP0 ; ahn8_fs.c:2734      INC16 RP0
.org 0x5D23
    OR R0,R1 ; ahn8_fs.c:2735      OR R0,R1
.org 0x5D25
    LDI16 RP0,0x0000 ; ahn8_fs.c:2736      LDI16 RP0,0
.org 0x5D29
    BEQ +2 ; ahn8_fs.c:2737      BEQ +2
.org 0x5D2B
    INC16 RP0 ; ahn8_fs.c:2738      INC16 RP0
.org 0x5D2D
    JR +4 ; ahn8_fs.c:2739      JR L_317
.org 0x5D2F
    LDI16 RP0,0x0001 ; ahn8_fs.c:2741      LDI16 RP0,1
.org 0x5D33
    OR R0,R1 ; ahn8_fs.c:2743      OR R0,R1
.org 0x5D35
    BEQ +6 ; ahn8_fs.c:2744      BEQ L_314
.org 0x5D37
    LDI16 RP0,0x0102 ; ahn8_fs.c:2746      LDI16 RP0,0x0102
.org 0x5D3B
    JR +10 ; ahn8_fs.c:2747      JR L_300
.org 0x5D3D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2750      LDI16 RP0,0x0000
.org 0x5D41
    JR +4 ; ahn8_fs.c:2751      JR L_300
.org 0x5D43
    LDI16 RP0,0x0000 ; ahn8_fs.c:2753      LDI16 RP0,0
.org 0x5D47
    LDI16 RP1,0x000C ; ahn8_fs.c:2755      LDI16 RP1,12
.org 0x5D4B
    ADD16 RP3,RP1 ; ahn8_fs.c:2756      ADD16 RP3,RP1
.org 0x5D4D
    RET ; ahn8_fs.c:2757      RET
.org 0x5D4E
    LDI16 RP1,0x000C ; ahn8_fs.c:2761      LDI16 RP1,12
.org 0x5D52
    SUB16 RP3,RP1 ; ahn8_fs.c:2762      SUB16 RP3,RP1
.org 0x5D54
    LDI16 RP1,0xA000 ; ahn8_fs.c:2763      LDI16 RP1,0xA000
.org 0x5D58
    CMP16 RP3,RP1 ; ahn8_fs.c:2764      CMP16 RP3,RP1
.org 0x5D5A
    BHS +3 ; ahn8_fs.c:2765      BHS +3
.org 0x5D5C
    JMP 0x608E ; ahn8_fs.c:2766      JMP __frame_fault
.org 0x5D5F
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2773      LDI16 RP0,g_current_544
.org 0x5D63
    PUSH16 RP0 ; ahn8_fs.c:2774      PUSH16 RP0
.org 0x5D65
    CALL 0x5B93 ; ahn8_fs.c:2775      CALL fn_legal_cluster_68
.org 0x5D68
    ADJSP +2 ; ahn8_fs.c:2776      ADJSP +2
.org 0x5D6A
    OR R0,R1 ; ahn8_fs.c:2777      OR R0,R1
.org 0x5D6C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2778      LDI16 RP0,0
.org 0x5D70
    BNE +2 ; ahn8_fs.c:2779      BNE +2
.org 0x5D72
    INC16 RP0 ; ahn8_fs.c:2780      INC16 RP0
.org 0x5D74
    OR R0,R1 ; ahn8_fs.c:2781      OR R0,R1
.org 0x5D76
    BEQ +7 ; ahn8_fs.c:2782      BEQ L_327
.org 0x5D78
    LDI16 RP0,0x0102 ; ahn8_fs.c:2784      LDI16 RP0,0x0102
.org 0x5D7C
    JMP 0x5F62 ; ahn8_fs.c:2785      JMP L_320
.org 0x5D7F
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2788      LDI16 RP0,g_current_544
.org 0x5D83
    LDX16 RP0,[RP0] ; ahn8_fs.c:2789      LDX16 RP0,[RP0]
.org 0x5D85
    ANDI R0,0x7F ; ahn8_fs.c:2790      ANDI R0,127
.org 0x5D88
    LDI R1,0x00 ; ahn8_fs.c:2791      LDI R1,0
.org 0x5D8B
    SHL R0 ; ahn8_fs.c:2792      SHL R0
.org 0x5D8D
    RCL R1 ; ahn8_fs.c:2793      RCL R1
.org 0x5D8F
    SHL R0 ; ahn8_fs.c:2794      SHL R0
.org 0x5D91
    RCL R1 ; ahn8_fs.c:2795      RCL R1
.org 0x5D93
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2796      STXI16 [RP3+8],RP0
.org 0x5D96
    MOV16 RP0,RP3 ; ahn8_fs.c:2798      MOV16 RP0,RP3
.org 0x5D98
    PUSH16 RP0 ; ahn8_fs.c:2799      PUSH16 RP0
.org 0x5D9A
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2800      LDI16 RP0,g_current_544
.org 0x5D9E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2801      LDX16 RP0,[RP0]
.org 0x5DA0
    LDI R2,0x07 ; ahn8_fs.c:2802      LDI R2,7
.org 0x5DA3
    SHR R1 ; ahn8_fs.c:2804      SHR R1
.org 0x5DA5
    RCR R0 ; ahn8_fs.c:2805      RCR R0
.org 0x5DA7
    DEC R2 ; ahn8_fs.c:2806      DEC R2
.org 0x5DA9
    BNE -8 ; ahn8_fs.c:2807      BNE L_329
.org 0x5DAB
    PUSH16 RP0 ; ahn8_fs.c:2808      PUSH16 RP0
.org 0x5DAD
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2809      LDI16 RP0,g_current_544
.org 0x5DB1
    LDI16 RP1,0x0002 ; ahn8_fs.c:2810      LDI16 RP1,2
.org 0x5DB5
    ADD16 RP0,RP1 ; ahn8_fs.c:2811      ADD16 RP0,RP1
.org 0x5DB7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2812      LDX16 RP0,[RP0]
.org 0x5DB9
    MOV R1,R0 ; ahn8_fs.c:2813      MOV R1,R0
.org 0x5DBB
    LDI R0,0x00 ; ahn8_fs.c:2814      LDI R0,0
.org 0x5DBE
    SHL R0 ; ahn8_fs.c:2815      SHL R0
.org 0x5DC0
    RCL R1 ; ahn8_fs.c:2816      RCL R1
.org 0x5DC2
    MOV16 RP1,RP0 ; ahn8_fs.c:2817      MOV16 RP1,RP0
.org 0x5DC4
    POP16 RP0 ; ahn8_fs.c:2818      POP16 RP0
.org 0x5DC6
    OR R0,R2 ; ahn8_fs.c:2819      OR R0,R2
.org 0x5DC8
    OR R1,R3 ; ahn8_fs.c:2820      OR R1,R3
.org 0x5DCA
    POP16 RP1 ; ahn8_fs.c:2821      POP16 RP1
.org 0x5DCC
    STX16 [RP1],RP0 ; ahn8_fs.c:2822      STX16 [RP1],RP0
.org 0x5DCE
    MOV16 RP0,RP3 ; ahn8_fs.c:2823      MOV16 RP0,RP3
.org 0x5DD0
    LDI16 RP1,0x0002 ; ahn8_fs.c:2824      LDI16 RP1,2
.org 0x5DD4
    ADD16 RP0,RP1 ; ahn8_fs.c:2825      ADD16 RP0,RP1
.org 0x5DD6
    PUSH16 RP0 ; ahn8_fs.c:2826      PUSH16 RP0
.org 0x5DD8
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2827      LDI16 RP0,g_current_544
.org 0x5DDC
    LDI16 RP1,0x0002 ; ahn8_fs.c:2828      LDI16 RP1,2
.org 0x5DE0
    ADD16 RP0,RP1 ; ahn8_fs.c:2829      ADD16 RP0,RP1
.org 0x5DE2
    LDX16 RP0,[RP0] ; ahn8_fs.c:2830      LDX16 RP0,[RP0]
.org 0x5DE4
    LDI R2,0x07 ; ahn8_fs.c:2831      LDI R2,7
.org 0x5DE7
    SHR R1 ; ahn8_fs.c:2833      SHR R1
.org 0x5DE9
    RCR R0 ; ahn8_fs.c:2834      RCR R0
.org 0x5DEB
    DEC R2 ; ahn8_fs.c:2835      DEC R2
.org 0x5DED
    BNE -8 ; ahn8_fs.c:2836      BNE L_330
.org 0x5DEF
    POP16 RP1 ; ahn8_fs.c:2837      POP16 RP1
.org 0x5DF1
    STX16 [RP1],RP0 ; ahn8_fs.c:2838      STX16 [RP1],RP0
.org 0x5DF3
    MOV16 RP0,RP3 ; ahn8_fs.c:2840      MOV16 RP0,RP3
.org 0x5DF5
    PUSH16 RP0 ; ahn8_fs.c:2841      PUSH16 RP0
.org 0x5DF7
    LDI16 RP0,0x8B15 ; ahn8_fs.c:2842      LDI16 RP0,g_fat_size_524
.org 0x5DFB
    PUSH16 RP0 ; ahn8_fs.c:2843      PUSH16 RP0
.org 0x5DFD
    CALL 0x5714 ; ahn8_fs.c:2844      CALL fn_lt32_61
.org 0x5E00
    ADJSP +4 ; ahn8_fs.c:2845      ADJSP +4
.org 0x5E02
    OR R0,R1 ; ahn8_fs.c:2846      OR R0,R1
.org 0x5E04
    LDI16 RP0,0x0000 ; ahn8_fs.c:2847      LDI16 RP0,0
.org 0x5E08
    BNE +2 ; ahn8_fs.c:2848      BNE +2
.org 0x5E0A
    INC16 RP0 ; ahn8_fs.c:2849      INC16 RP0
.org 0x5E0C
    OR R0,R1 ; ahn8_fs.c:2850      OR R0,R1
.org 0x5E0E
    BNE +31 ; ahn8_fs.c:2851      BNE L_333
.org 0x5E10
    MOV16 RP0,RP3 ; ahn8_fs.c:2853      MOV16 RP0,RP3
.org 0x5E12
    PUSH16 RP0 ; ahn8_fs.c:2854      PUSH16 RP0
.org 0x5E14
    LDI16 RP0,0x8B11 ; ahn8_fs.c:2855      LDI16 RP0,g_fat_start_520
.org 0x5E18
    PUSH16 RP0 ; ahn8_fs.c:2856      PUSH16 RP0
.org 0x5E1A
    MOV16 RP0,RP3 ; ahn8_fs.c:2857      MOV16 RP0,RP3
.org 0x5E1C
    PUSH16 RP0 ; ahn8_fs.c:2858      PUSH16 RP0
.org 0x5E1E
    CALL 0x57A4 ; ahn8_fs.c:2859      CALL fn_add32_62
.org 0x5E21
    ADJSP +6 ; ahn8_fs.c:2860      ADJSP +6
.org 0x5E23
    OR R0,R1 ; ahn8_fs.c:2861      OR R0,R1
.org 0x5E25
    LDI16 RP0,0x0000 ; ahn8_fs.c:2862      LDI16 RP0,0
.org 0x5E29
    BEQ +2 ; ahn8_fs.c:2863      BEQ +2
.org 0x5E2B
    INC16 RP0 ; ahn8_fs.c:2864      INC16 RP0
.org 0x5E2D
    JR +4 ; ahn8_fs.c:2865      JR L_334
.org 0x5E2F
    LDI16 RP0,0x0001 ; ahn8_fs.c:2867      LDI16 RP0,1
.org 0x5E33
    OR R0,R1 ; ahn8_fs.c:2869      OR R0,R1
.org 0x5E35
    BEQ +7 ; ahn8_fs.c:2870      BEQ L_331
.org 0x5E37
    LDI16 RP0,0x0102 ; ahn8_fs.c:2872      LDI16 RP0,0x0102
.org 0x5E3B
    JMP 0x5F62 ; ahn8_fs.c:2873      JMP L_320
.org 0x5E3E
    MOV16 RP0,RP3 ; ahn8_fs.c:2876      MOV16 RP0,RP3
.org 0x5E40
    PUSH16 RP0 ; ahn8_fs.c:2877      PUSH16 RP0
.org 0x5E42
    CALL 0x5AE2 ; ahn8_fs.c:2878      CALL fn_block_67
.org 0x5E45
    ADJSP +2 ; ahn8_fs.c:2879      ADJSP +2
.org 0x5E47
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2880      STXI16 [RP3+10],RP0
.org 0x5E4A
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2881      LDXI16 RP0,[RP3+10]
.org 0x5E4D
    OR R0,R1 ; ahn8_fs.c:2882      OR R0,R1
.org 0x5E4F
    BEQ +6 ; ahn8_fs.c:2883      BEQ L_335
.org 0x5E51
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2885      LDXI16 RP0,[RP3+10]
.org 0x5E54
    JMP 0x5F62 ; ahn8_fs.c:2886      JMP L_320
.org 0x5E57
    LDI16 RP0,0x0004 ; ahn8_fs.c:2889      LDI16 RP0,4
.org 0x5E5B
    ADD16 RP0,RP3 ; ahn8_fs.c:2890      ADD16 RP0,RP3
.org 0x5E5D
    PUSH16 RP0 ; ahn8_fs.c:2891      PUSH16 RP0
.org 0x5E5F
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2892      LDXI16 RP0,[RP3+8]
.org 0x5E62
    PUSH16 RP0 ; ahn8_fs.c:2893      PUSH16 RP0
.org 0x5E64
    CALL 0x55AA ; ahn8_fs.c:2894      CALL fn_read32_57
.org 0x5E67
    ADJSP +4 ; ahn8_fs.c:2895      ADJSP +4
.org 0x5E69
    LDI16 RP0,0x0004 ; ahn8_fs.c:2896      LDI16 RP0,4
.org 0x5E6D
    ADD16 RP0,RP3 ; ahn8_fs.c:2897      ADD16 RP0,RP3
.org 0x5E6F
    LDI16 RP1,0x0002 ; ahn8_fs.c:2898      LDI16 RP1,2
.org 0x5E73
    ADD16 RP0,RP1 ; ahn8_fs.c:2899      ADD16 RP0,RP1
.org 0x5E75
    PUSH16 RP0 ; ahn8_fs.c:2900      PUSH16 RP0
.org 0x5E77
    LDI16 RP0,0x0004 ; ahn8_fs.c:2901      LDI16 RP0,4
.org 0x5E7B
    ADD16 RP0,RP3 ; ahn8_fs.c:2902      ADD16 RP0,RP3
.org 0x5E7D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2903      LDI16 RP1,2
.org 0x5E81
    ADD16 RP0,RP1 ; ahn8_fs.c:2904      ADD16 RP0,RP1
.org 0x5E83
    LDX16 RP0,[RP0] ; ahn8_fs.c:2905      LDX16 RP0,[RP0]
.org 0x5E85
    ANDI R1,0x0F ; ahn8_fs.c:2906      ANDI R1,15
.org 0x5E88
    POP16 RP1 ; ahn8_fs.c:2907      POP16 RP1
.org 0x5E8A
    STX16 [RP1],RP0 ; ahn8_fs.c:2908      STX16 [RP1],RP0
.org 0x5E8C
    LDI16 RP0,0x0004 ; ahn8_fs.c:2910      LDI16 RP0,4
.org 0x5E90
    ADD16 RP0,RP3 ; ahn8_fs.c:2911      ADD16 RP0,RP3
.org 0x5E92
    LDI16 RP1,0x0002 ; ahn8_fs.c:2912      LDI16 RP1,2
.org 0x5E96
    ADD16 RP0,RP1 ; ahn8_fs.c:2913      ADD16 RP0,RP1
.org 0x5E98
    LDX16 RP0,[RP0] ; ahn8_fs.c:2914      LDX16 RP0,[RP0]
.org 0x5E9A
    LDI16 RP1,0x0FFF ; ahn8_fs.c:2915      LDI16 RP1,0x0FFF
.org 0x5E9E
    CMP16 RP0,RP1 ; ahn8_fs.c:2916      CMP16 RP0,RP1
.org 0x5EA0
    BNE +36 ; ahn8_fs.c:2917      BNE L_339
.org 0x5EA2
    LDI16 RP0,0x0004 ; ahn8_fs.c:2919      LDI16 RP0,4
.org 0x5EA6
    ADD16 RP0,RP3 ; ahn8_fs.c:2920      ADD16 RP0,RP3
.org 0x5EA8
    LDX16 RP0,[RP0] ; ahn8_fs.c:2921      LDX16 RP0,[RP0]
.org 0x5EAA
    LDI16 RP1,0xFFF8 ; ahn8_fs.c:2922      LDI16 RP1,0xFFF8
.org 0x5EAE
    CMP16 RP0,RP1 ; ahn8_fs.c:2923      CMP16 RP0,RP1
.org 0x5EB0
    LDI16 RP0,0x0001 ; ahn8_fs.c:2924      LDI16 RP0,1
.org 0x5EB4
    BHS +4 ; ahn8_fs.c:2925      BHS +4
.org 0x5EB6
    LDI16 RP0,0x0000 ; ahn8_fs.c:2926      LDI16 RP0,0
.org 0x5EBA
    OR R0,R1 ; ahn8_fs.c:2927      OR R0,R1
.org 0x5EBC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2928      LDI16 RP0,0
.org 0x5EC0
    BEQ +2 ; ahn8_fs.c:2929      BEQ +2
.org 0x5EC2
    INC16 RP0 ; ahn8_fs.c:2930      INC16 RP0
.org 0x5EC4
    JR +4 ; ahn8_fs.c:2931      JR L_340
.org 0x5EC6
    LDI16 RP0,0x0000 ; ahn8_fs.c:2933      LDI16 RP0,0
.org 0x5ECA
    OR R0,R1 ; ahn8_fs.c:2935      OR R0,R1
.org 0x5ECC
    BEQ +7 ; ahn8_fs.c:2936      BEQ L_337
.org 0x5ECE
    LDI16 RP0,0x0100 ; ahn8_fs.c:2938      LDI16 RP0,0x0100
.org 0x5ED2
    JMP 0x5F62 ; ahn8_fs.c:2939      JMP L_320
.org 0x5ED5
    LDI16 RP0,0x0004 ; ahn8_fs.c:2942      LDI16 RP0,4
.org 0x5ED9
    ADD16 RP0,RP3 ; ahn8_fs.c:2943      ADD16 RP0,RP3
.org 0x5EDB
    PUSH16 RP0 ; ahn8_fs.c:2944      PUSH16 RP0
.org 0x5EDD
    CALL 0x5B93 ; ahn8_fs.c:2945      CALL fn_legal_cluster_68
.org 0x5EE0
    ADJSP +2 ; ahn8_fs.c:2946      ADJSP +2
.org 0x5EE2
    OR R0,R1 ; ahn8_fs.c:2947      OR R0,R1
.org 0x5EE4
    LDI16 RP0,0x0000 ; ahn8_fs.c:2948      LDI16 RP0,0
.org 0x5EE8
    BNE +2 ; ahn8_fs.c:2949      BNE +2
.org 0x5EEA
    INC16 RP0 ; ahn8_fs.c:2950      INC16 RP0
.org 0x5EEC
    OR R0,R1 ; ahn8_fs.c:2951      OR R0,R1
.org 0x5EEE
    BNE +31 ; ahn8_fs.c:2952      BNE L_343
.org 0x5EF0
    LDI16 RP0,0x0004 ; ahn8_fs.c:2954      LDI16 RP0,4
.org 0x5EF4
    ADD16 RP0,RP3 ; ahn8_fs.c:2955      ADD16 RP0,RP3
.org 0x5EF6
    PUSH16 RP0 ; ahn8_fs.c:2956      PUSH16 RP0
.org 0x5EF8
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2957      LDI16 RP0,g_current_544
.org 0x5EFC
    PUSH16 RP0 ; ahn8_fs.c:2958      PUSH16 RP0
.org 0x5EFE
    CALL 0x569E ; ahn8_fs.c:2959      CALL fn_eq32_60
.org 0x5F01
    ADJSP +4 ; ahn8_fs.c:2960      ADJSP +4
.org 0x5F03
    OR R0,R1 ; ahn8_fs.c:2961      OR R0,R1
.org 0x5F05
    LDI16 RP0,0x0000 ; ahn8_fs.c:2962      LDI16 RP0,0
.org 0x5F09
    BEQ +2 ; ahn8_fs.c:2963      BEQ +2
.org 0x5F0B
    INC16 RP0 ; ahn8_fs.c:2964      INC16 RP0
.org 0x5F0D
    JR +4 ; ahn8_fs.c:2965      JR L_344
.org 0x5F0F
    LDI16 RP0,0x0001 ; ahn8_fs.c:2967      LDI16 RP0,1
.org 0x5F13
    OR R0,R1 ; ahn8_fs.c:2969      OR R0,R1
.org 0x5F15
    BEQ +6 ; ahn8_fs.c:2970      BEQ L_341
.org 0x5F17
    LDI16 RP0,0x0102 ; ahn8_fs.c:2972      LDI16 RP0,0x0102
.org 0x5F1B
    JR +69 ; ahn8_fs.c:2973      JR L_320
.org 0x5F1D
    LD16 RP0,[0x8B39] ; ahn8_fs.c:2976      LD16 RP0,[g_chain_left_560]
.org 0x5F21
    OR R0,R1 ; ahn8_fs.c:2977      OR R0,R1
.org 0x5F23
    BNE +6 ; ahn8_fs.c:2978      BNE L_345
.org 0x5F25
    LDI16 RP0,0x0104 ; ahn8_fs.c:2980      LDI16 RP0,0x0104
.org 0x5F29
    JR +55 ; ahn8_fs.c:2981      JR L_320
.org 0x5F2B
    LD16 RP0,[0x8B39] ; ahn8_fs.c:2984      LD16 RP0,[g_chain_left_560]
.org 0x5F2F
    DEC16 RP0 ; ahn8_fs.c:2985      DEC16 RP0
.org 0x5F31
    ST16 [0x8B39],RP0 ; ahn8_fs.c:2986      ST16 [g_chain_left_560+0],RP0
.org 0x5F35
    LDI16 RP0,0x8B29 ; ahn8_fs.c:2988      LDI16 RP0,g_current_544
.org 0x5F39
    PUSH16 RP0 ; ahn8_fs.c:2989      PUSH16 RP0
.org 0x5F3B
    LDI16 RP0,0x0004 ; ahn8_fs.c:2990      LDI16 RP0,4
.org 0x5F3F
    ADD16 RP0,RP3 ; ahn8_fs.c:2991      ADD16 RP0,RP3
.org 0x5F41
    PUSH16 RP0 ; ahn8_fs.c:2992      PUSH16 RP0
.org 0x5F43
    CALL 0x564E ; ahn8_fs.c:2993      CALL fn_copy32_59
.org 0x5F46
    ADJSP +4 ; ahn8_fs.c:2994      ADJSP +4
.org 0x5F48
    LDI16 RP0,0x0000 ; ahn8_fs.c:2995      LDI16 RP0,0x0000
.org 0x5F4C
    ST16 [0x8B35],RP0 ; ahn8_fs.c:2996      ST16 [g_within_556+0],RP0
.org 0x5F50
    LDI16 RP0,0x0000 ; ahn8_fs.c:2997      LDI16 RP0,0x0000
.org 0x5F54
    ST16 [0x8B37],RP0 ; ahn8_fs.c:2998      ST16 [g_offset_558+0],RP0
.org 0x5F58
    LDI16 RP0,0x0000 ; ahn8_fs.c:2999      LDI16 RP0,0x0000
.org 0x5F5C
    JR +4 ; ahn8_fs.c:3000      JR L_320
.org 0x5F5E
    LDI16 RP0,0x0000 ; ahn8_fs.c:3002      LDI16 RP0,0
.org 0x5F62
    LDI16 RP1,0x000C ; ahn8_fs.c:3004      LDI16 RP1,12
.org 0x5F66
    ADD16 RP3,RP1 ; ahn8_fs.c:3005      ADD16 RP3,RP1
.org 0x5F68
    RET ; ahn8_fs.c:3006      RET
.org 0x5F69
    LDI16 RP1,0x0008 ; ahn8_fs.c:3010      LDI16 RP1,8
.org 0x5F6D
    SUB16 RP3,RP1 ; ahn8_fs.c:3011      SUB16 RP3,RP1
.org 0x5F6F
    LDI16 RP1,0xA000 ; ahn8_fs.c:3012      LDI16 RP1,0xA000
.org 0x5F73
    CMP16 RP3,RP1 ; ahn8_fs.c:3013      CMP16 RP3,RP1
.org 0x5F75
    BHS +3 ; ahn8_fs.c:3014      BHS +3
.org 0x5F77
    JMP 0x608E ; ahn8_fs.c:3015      JMP __frame_fault
.org 0x5F7A
    LD16 RP0,[0x8B37] ; ahn8_fs.c:3020      LD16 RP0,[g_offset_558]
.org 0x5F7E
    LDI16 RP1,0x0200 ; ahn8_fs.c:3021      LDI16 RP1,0x0200
.org 0x5F82
    CMP16 RP0,RP1 ; ahn8_fs.c:3022      CMP16 RP0,RP1
.org 0x5F84
    BNE +48 ; ahn8_fs.c:3023      BNE L_352
.org 0x5F86
    LDI16 RP0,0x0000 ; ahn8_fs.c:3026      LDI16 RP0,0x0000
.org 0x5F8A
    ST16 [0x8B37],RP0 ; ahn8_fs.c:3027      ST16 [g_offset_558+0],RP0
.org 0x5F8E
    LD16 RP0,[0x8B35] ; ahn8_fs.c:3028      LD16 RP0,[g_within_556]
.org 0x5F92
    INC16 RP0 ; ahn8_fs.c:3029      INC16 RP0
.org 0x5F94
    ST16 [0x8B35],RP0 ; ahn8_fs.c:3030      ST16 [g_within_556+0],RP0
.org 0x5F98
    LD16 RP0,[0x8B35] ; ahn8_fs.c:3032      LD16 RP0,[g_within_556]
.org 0x5F9C
    LD16 RP1,[0x8B31] ; ahn8_fs.c:3033      LD16 RP1,[g_spc_552]
.org 0x5FA0
    CMP16 RP0,RP1 ; ahn8_fs.c:3034      CMP16 RP0,RP1
.org 0x5FA2
    BLO +18 ; ahn8_fs.c:3035      BLO L_355
.org 0x5FA4
    CALL 0x5D4E ; ahn8_fs.c:3037      CALL fn_next_cluster_70
.org 0x5FA7
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3038      STXI16 [RP3+4],RP0
.org 0x5FAA
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3039      LDXI16 RP0,[RP3+4]
.org 0x5FAD
    OR R0,R1 ; ahn8_fs.c:3040      OR R0,R1
.org 0x5FAF
    BEQ +5 ; ahn8_fs.c:3041      BEQ L_358
.org 0x5FB1
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3043      LDXI16 RP0,[RP3+4]
.org 0x5FB4
    JR +39 ; ahn8_fs.c:3044      JR L_347
.org 0x5FB6
    MOV16 RP0,RP3 ; ahn8_fs.c:3051      MOV16 RP0,RP3
.org 0x5FB8
    PUSH16 RP0 ; ahn8_fs.c:3052      PUSH16 RP0
.org 0x5FBA
    CALL 0x5C28 ; ahn8_fs.c:3053      CALL fn_first_sector_69
.org 0x5FBD
    ADJSP +2 ; ahn8_fs.c:3054      ADJSP +2
.org 0x5FBF
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3055      STXI16 [RP3+4],RP0
.org 0x5FC2
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3056      LDXI16 RP0,[RP3+4]
.org 0x5FC5
    OR R0,R1 ; ahn8_fs.c:3057      OR R0,R1
.org 0x5FC7
    BEQ +5 ; ahn8_fs.c:3058      BEQ L_360
.org 0x5FC9
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3060      LDXI16 RP0,[RP3+4]
.org 0x5FCC
    JR +15 ; ahn8_fs.c:3061      JR L_347
.org 0x5FCE
    MOV16 RP0,RP3 ; ahn8_fs.c:3064      MOV16 RP0,RP3
.org 0x5FD0
    PUSH16 RP0 ; ahn8_fs.c:3065      PUSH16 RP0
.org 0x5FD2
    CALL 0x5AE2 ; ahn8_fs.c:3066      CALL fn_block_67
.org 0x5FD5
    ADJSP +2 ; ahn8_fs.c:3067      ADJSP +2
.org 0x5FD7
    JR +4 ; ahn8_fs.c:3068      JR L_347
.org 0x5FD9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3070      LDI16 RP0,0
.org 0x5FDD
    LDI16 RP1,0x0008 ; ahn8_fs.c:3072      LDI16 RP1,8
.org 0x5FE1
    ADD16 RP3,RP1 ; ahn8_fs.c:3073      ADD16 RP3,RP1
.org 0x5FE3
    RET ; ahn8_fs.c:3074      RET
.org 0x5FE4
    LDI16 RP1,0x000C ; ahn8_fs.c:3078      LDI16 RP1,12
.org 0x5FE8
    SUB16 RP3,RP1 ; ahn8_fs.c:3079      SUB16 RP3,RP1
.org 0x5FEA
    LDI16 RP1,0xA000 ; ahn8_fs.c:3080      LDI16 RP1,0xA000
.org 0x5FEE
    CMP16 RP3,RP1 ; ahn8_fs.c:3081      CMP16 RP3,RP1
.org 0x5FF0
    BHS +3 ; ahn8_fs.c:3082      BHS +3
.org 0x5FF2
    JMP 0x608E ; ahn8_fs.c:3083      JMP __frame_fault
.org 0x5FF5
    LDS16 RP0,[SP+6] ; ahn8_fs.c:3084      LDS16 RP0,[SP+6]
.org 0x5FF8
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:3085      STXI16 [RP3+0],RP0
.org 0x5FFB
    LDS16 RP0,[SP+4] ; ahn8_fs.c:3086      LDS16 RP0,[SP+4]
.org 0x5FFE
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:3087      STXI16 [RP3+2],RP0
.org 0x6001
    LDS16 RP0,[SP+2] ; ahn8_fs.c:3088      LDS16 RP0,[SP+2]
.org 0x6004
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3089      STXI16 [RP3+4],RP0
.org 0x6007
    LD R0,[0x8B3B] ; ahn8_fs.c:3092      LD R0,[g_mounted_562]
.org 0x600B
    LDI R1,0x00 ; ahn8_fs.c:3093      LDI R1,0
.org 0x600E
    OR R0,R1 ; ahn8_fs.c:3094      OR R0,R1
.org 0x6010
    LDI16 RP0,0x0000 ; ahn8_fs.c:3095      LDI16 RP0,0
.org 0x6014
    BNE +2 ; ahn8_fs.c:3096      BNE +2
.org 0x6016
    INC16 RP0 ; ahn8_fs.c:3097      INC16 RP0
.org 0x6018
    OR R0,R1 ; ahn8_fs.c:3098      OR R0,R1
.org 0x601A
    BEQ +6 ; ahn8_fs.c:3099      BEQ L_365
.org 0x601C
    LDI16 RP0,0x0103 ; ahn8_fs.c:3101      LDI16 RP0,0x0103
.org 0x6020
    JR +101 ; ahn8_fs.c:3102      JR L_362
.org 0x6022
    LDI16 RP0,0x8B29 ; ahn8_fs.c:3105      LDI16 RP0,g_current_544
.org 0x6026
    PUSH16 RP0 ; ahn8_fs.c:3106      PUSH16 RP0
.org 0x6028
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:3107      LDXI16 RP0,[RP3+0]
.org 0x602B
    PUSH16 RP0 ; ahn8_fs.c:3108      PUSH16 RP0
.org 0x602D
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:3109      LDXI16 RP0,[RP3+2]
.org 0x6030
    PUSH16 RP0 ; ahn8_fs.c:3110      PUSH16 RP0
.org 0x6032
    CALL 0x5602 ; ahn8_fs.c:3111      CALL fn_set32_58
.org 0x6035
    ADJSP +6 ; ahn8_fs.c:3112      ADJSP +6
.org 0x6037
    LDI16 RP0,0x8B29 ; ahn8_fs.c:3114      LDI16 RP0,g_current_544
.org 0x603B
    PUSH16 RP0 ; ahn8_fs.c:3115      PUSH16 RP0
.org 0x603D
    CALL 0x5B93 ; ahn8_fs.c:3116      CALL fn_legal_cluster_68
.org 0x6040
    ADJSP +2 ; ahn8_fs.c:3117      ADJSP +2
.org 0x6042
    OR R0,R1 ; ahn8_fs.c:3118      OR R0,R1
.org 0x6044
    LDI16 RP0,0x0000 ; ahn8_fs.c:3119      LDI16 RP0,0
.org 0x6048
    BNE +2 ; ahn8_fs.c:3120      BNE +2
.org 0x604A
    INC16 RP0 ; ahn8_fs.c:3121      INC16 RP0
.org 0x604C
    OR R0,R1 ; ahn8_fs.c:3122      OR R0,R1
.org 0x604E
    BEQ +14 ; ahn8_fs.c:3123      BEQ L_367
.org 0x6050
    LDI16 RP0,0x0000 ; ahn8_fs.c:3125      LDI16 RP0,0x0000
.org 0x6054
    ST16 [0x8B33],RP0 ; ahn8_fs.c:3126      ST16 [g_mode_554+0],RP0
.org 0x6058
    LDI16 RP0,0x0102 ; ahn8_fs.c:3127      LDI16 RP0,0x0102
.org 0x605C
    JR +41 ; ahn8_fs.c:3128      JR L_362
.org 0x605E
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3132      LDXI16 RP0,[RP3+4]
.org 0x6061
    ST16 [0x8B33],RP0 ; ahn8_fs.c:3133      ST16 [g_mode_554+0],RP0
.org 0x6065
    LDI16 RP0,0x0000 ; ahn8_fs.c:3134      LDI16 RP0,0x0000
.org 0x6069
    ST16 [0x8B35],RP0 ; ahn8_fs.c:3135      ST16 [g_within_556+0],RP0
.org 0x606D
    LDI16 RP0,0x0000 ; ahn8_fs.c:3136      LDI16 RP0,0x0000
.org 0x6071
    ST16 [0x8B37],RP0 ; ahn8_fs.c:3137      ST16 [g_offset_558+0],RP0
.org 0x6075
    LDI16 RP0,0x0FFF ; ahn8_fs.c:3138      LDI16 RP0,0x0FFF
.org 0x6079
    ST16 [0x8B39],RP0 ; ahn8_fs.c:3139      ST16 [g_chain_left_560+0],RP0
.org 0x607D
    LDI16 RP0,0x0000 ; ahn8_fs.c:3140      LDI16 RP0,0x0000
.org 0x6081
    JR +4 ; ahn8_fs.c:3141      JR L_362
.org 0x6083
    LDI16 RP0,0x0000 ; ahn8_fs.c:3143      LDI16 RP0,0
.org 0x6087
    LDI16 RP1,0x000C ; ahn8_fs.c:3145      LDI16 RP1,12
.org 0x608B
    ADD16 RP3,RP1 ; ahn8_fs.c:3146      ADD16 RP3,RP1
.org 0x608D
    RET ; ahn8_fs.c:3147      RET
.org 0x608E
    HALT ; ahn8_fs.c:3149      HALT
.org 0x608F
    JR -3 ; ahn8_fs.c:3150      JR __frame_fault
.org 0x6091
    LDI16 RP0,0x0002 ; ahn8_fs_write_large.c:45      LDI16 RP0,0x0002
.org 0x6095
    ST16 [0x8F53],RP0 ; ahn8_fs_write_large.c:46      ST16 [g_parent_1046+0],RP0
.org 0x6099
    RET ; ahn8_fs_write_large.c:47      RET
.org 0x609A
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:51      LDI16 RP1,12
.org 0x609E
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:52      SUB16 RP3,RP1
.org 0x60A0
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:53      LDI16 RP1,0xA000
.org 0x60A4
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:54      CMP16 RP3,RP1
.org 0x60A6
    BHS +3 ; ahn8_fs_write_large.c:55      BHS +3
.org 0x60A8
    JMP 0x7E30 ; ahn8_fs_write_large.c:56      JMP __frame_fault
.org 0x60AB
    LDS16 RP0,[SP+6] ; ahn8_fs_write_large.c:57      LDS16 RP0,[SP+6]
.org 0x60AE
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:58      STXI16 [RP3+0],RP0
.org 0x60B1
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:59      LDS16 RP0,[SP+4]
.org 0x60B4
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:60      STXI16 [RP3+2],RP0
.org 0x60B7
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:61      LDS16 RP0,[SP+2]
.org 0x60BA
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:62      STXI16 [RP3+4],RP0
.org 0x60BD
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:65      LDXI16 RP0,[RP3+0]
.org 0x60C0
    ST16 [0x8F53],RP0 ; ahn8_fs_write_large.c:66      ST16 [g_parent_1046+0],RP0
.org 0x60C4
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:67      LDXI16 RP0,[RP3+2]
.org 0x60C7
    PUSH16 RP0 ; ahn8_fs_write_large.c:68      PUSH16 RP0
.org 0x60C9
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:69      LDXI16 RP0,[RP3+4]
.org 0x60CC
    PUSH16 RP0 ; ahn8_fs_write_large.c:70      PUSH16 RP0
.org 0x60CE
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:71      LDI16 RP0,0x0001
.org 0x60D2
    PUSH16 RP0 ; ahn8_fs_write_large.c:72      PUSH16 RP0
.org 0x60D4
    CALL 0x771F ; ahn8_fs_write_large.c:73      CALL fn_store_72
.org 0x60D7
    ADJSP +6 ; ahn8_fs_write_large.c:74      ADJSP +6
.org 0x60D9
    JR +4 ; ahn8_fs_write_large.c:75      JR L_1
.org 0x60DB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:77      LDI16 RP0,0
.org 0x60DF
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:79      LDI16 RP1,12
.org 0x60E3
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:80      ADD16 RP3,RP1
.org 0x60E5
    RET ; ahn8_fs_write_large.c:81      RET
.org 0x60E6
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:85      LDI16 RP1,12
.org 0x60EA
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:86      SUB16 RP3,RP1
.org 0x60EC
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:87      LDI16 RP1,0xA000
.org 0x60F0
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:88      CMP16 RP3,RP1
.org 0x60F2
    BHS +3 ; ahn8_fs_write_large.c:89      BHS +3
.org 0x60F4
    JMP 0x7E30 ; ahn8_fs_write_large.c:90      JMP __frame_fault
.org 0x60F7
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:91      LDS16 RP0,[SP+4]
.org 0x60FA
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:92      STXI16 [RP3+0],RP0
.org 0x60FD
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:93      LDS16 RP0,[SP+2]
.org 0x6100
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:94      STXI16 [RP3+2],RP0
.org 0x6103
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:96      LDXI16 RP0,[RP3+0]
.org 0x6106
    PUSH16 RP0 ; ahn8_fs_write_large.c:97      PUSH16 RP0
.org 0x6108
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:98      LDI16 RP0,0x0000
.org 0x610C
    PUSH16 RP0 ; ahn8_fs_write_large.c:99      PUSH16 RP0
.org 0x610E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:100      LDXI16 RP0,[RP3+2]
.org 0x6111
    PUSH16 RP0 ; ahn8_fs_write_large.c:101      PUSH16 RP0
.org 0x6113
    CALL 0x0FA6 ; ahn8_fs_write_large.c:102      CALL c_61686E385F73645F72656164
.org 0x6116
    ADJSP +6 ; ahn8_fs_write_large.c:103      ADJSP +6
.org 0x6118
    JR +4 ; ahn8_fs_write_large.c:104      JR L_4
.org 0x611A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:106      LDI16 RP0,0
.org 0x611E
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:108      LDI16 RP1,12
.org 0x6122
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:109      ADD16 RP3,RP1
.org 0x6124
    RET ; ahn8_fs_write_large.c:110      RET
.org 0x6125
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:114      LDI16 RP1,12
.org 0x6129
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:115      SUB16 RP3,RP1
.org 0x612B
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:116      LDI16 RP1,0xA000
.org 0x612F
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:117      CMP16 RP3,RP1
.org 0x6131
    BHS +3 ; ahn8_fs_write_large.c:118      BHS +3
.org 0x6133
    JMP 0x7E30 ; ahn8_fs_write_large.c:119      JMP __frame_fault
.org 0x6136
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:120      LDS16 RP0,[SP+4]
.org 0x6139
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:121      STXI16 [RP3+0],RP0
.org 0x613C
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:122      LDS16 RP0,[SP+2]
.org 0x613F
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:123      STXI16 [RP3+2],RP0
.org 0x6142
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:125      LDXI16 RP0,[RP3+0]
.org 0x6145
    PUSH16 RP0 ; ahn8_fs_write_large.c:126      PUSH16 RP0
.org 0x6147
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:127      LDI16 RP0,0x0000
.org 0x614B
    PUSH16 RP0 ; ahn8_fs_write_large.c:128      PUSH16 RP0
.org 0x614D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:129      LDXI16 RP0,[RP3+2]
.org 0x6150
    PUSH16 RP0 ; ahn8_fs_write_large.c:130      PUSH16 RP0
.org 0x6152
    CALL 0x0FA9 ; ahn8_fs_write_large.c:131      CALL c_61686E385F73645F7772697465
.org 0x6155
    ADJSP +6 ; ahn8_fs_write_large.c:132      ADJSP +6
.org 0x6157
    JR +4 ; ahn8_fs_write_large.c:133      JR L_7
.org 0x6159
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:135      LDI16 RP0,0
.org 0x615D
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:137      LDI16 RP1,12
.org 0x6161
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:138      ADD16 RP3,RP1
.org 0x6163
    RET ; ahn8_fs_write_large.c:139      RET
.org 0x6164
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:143      LDI16 RP1,10
.org 0x6168
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:144      SUB16 RP3,RP1
.org 0x616A
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:145      LDI16 RP1,0xA000
.org 0x616E
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:146      CMP16 RP3,RP1
.org 0x6170
    BHS +3 ; ahn8_fs_write_large.c:147      BHS +3
.org 0x6172
    JMP 0x7E30 ; ahn8_fs_write_large.c:148      JMP __frame_fault
.org 0x6175
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:149      LDS16 RP0,[SP+4]
.org 0x6178
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:150      STXI16 [RP3+0],RP0
.org 0x617B
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:151      LDS16 RP0,[SP+2]
.org 0x617E
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:152      STXI16 [RP3+2],RP0
.org 0x6181
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:154      LDXI16 RP0,[RP3+0]
.org 0x6184
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:155      LDXI16 RP1,[RP3+2]
.org 0x6187
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:156      ADD16 RP0,RP1
.org 0x6189
    LDX R0,[RP0] ; ahn8_fs_write_large.c:157      LDX R0,[RP0]
.org 0x618B
    LDI R1,0x00 ; ahn8_fs_write_large.c:158      LDI R1,0
.org 0x618E
    PUSH16 RP0 ; ahn8_fs_write_large.c:159      PUSH16 RP0
.org 0x6190
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:160      LDXI16 RP0,[RP3+0]
.org 0x6193
    PUSH16 RP0 ; ahn8_fs_write_large.c:161      PUSH16 RP0
.org 0x6195
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:162      LDXI16 RP0,[RP3+2]
.org 0x6198
    INC16 RP0 ; ahn8_fs_write_large.c:163      INC16 RP0
.org 0x619A
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:164      MOV16 RP1,RP0
.org 0x619C
    POP16 RP0 ; ahn8_fs_write_large.c:165      POP16 RP0
.org 0x619E
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:166      ADD16 RP0,RP1
.org 0x61A0
    LDX R0,[RP0] ; ahn8_fs_write_large.c:167      LDX R0,[RP0]
.org 0x61A2
    LDI R1,0x00 ; ahn8_fs_write_large.c:168      LDI R1,0
.org 0x61A5
    MOV R1,R0 ; ahn8_fs_write_large.c:169      MOV R1,R0
.org 0x61A7
    LDI R0,0x00 ; ahn8_fs_write_large.c:170      LDI R0,0
.org 0x61AA
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:171      MOV16 RP1,RP0
.org 0x61AC
    POP16 RP0 ; ahn8_fs_write_large.c:172      POP16 RP0
.org 0x61AE
    OR R0,R2 ; ahn8_fs_write_large.c:173      OR R0,R2
.org 0x61B0
    OR R1,R3 ; ahn8_fs_write_large.c:174      OR R1,R3
.org 0x61B2
    JR +4 ; ahn8_fs_write_large.c:175      JR L_10
.org 0x61B4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:177      LDI16 RP0,0
.org 0x61B8
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:179      LDI16 RP1,10
.org 0x61BC
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:180      ADD16 RP3,RP1
.org 0x61BE
    RET ; ahn8_fs_write_large.c:181      RET
.org 0x61BF
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:185      LDI16 RP1,8
.org 0x61C3
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:186      SUB16 RP3,RP1
.org 0x61C5
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:187      LDI16 RP1,0xA000
.org 0x61C9
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:188      CMP16 RP3,RP1
.org 0x61CB
    BHS +3 ; ahn8_fs_write_large.c:189      BHS +3
.org 0x61CD
    JMP 0x7E30 ; ahn8_fs_write_large.c:190      JMP __frame_fault
.org 0x61D0
    LDS16 RP0,[SP+6] ; ahn8_fs_write_large.c:191      LDS16 RP0,[SP+6]
.org 0x61D3
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:192      STXI16 [RP3+0],RP0
.org 0x61D6
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:193      LDS16 RP0,[SP+4]
.org 0x61D9
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:194      STXI16 [RP3+2],RP0
.org 0x61DC
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:195      LDS16 RP0,[SP+2]
.org 0x61DF
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:196      STXI16 [RP3+4],RP0
.org 0x61E2
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:198      LDXI16 RP0,[RP3+0]
.org 0x61E5
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:199      LDXI16 RP1,[RP3+2]
.org 0x61E8
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:200      ADD16 RP0,RP1
.org 0x61EA
    PUSH16 RP0 ; ahn8_fs_write_large.c:201      PUSH16 RP0
.org 0x61EC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:202      LDXI16 RP0,[RP3+4]
.org 0x61EF
    LDI R1,0x00 ; ahn8_fs_write_large.c:203      LDI R1,0
.org 0x61F2
    LDI R1,0x00 ; ahn8_fs_write_large.c:204      LDI R1,0
.org 0x61F5
    POP16 RP1 ; ahn8_fs_write_large.c:205      POP16 RP1
.org 0x61F7
    STX [RP1],R0 ; ahn8_fs_write_large.c:206      STX [RP1],R0
.org 0x61F9
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:207      LDXI16 RP0,[RP3+0]
.org 0x61FC
    PUSH16 RP0 ; ahn8_fs_write_large.c:208      PUSH16 RP0
.org 0x61FE
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:209      LDXI16 RP0,[RP3+2]
.org 0x6201
    INC16 RP0 ; ahn8_fs_write_large.c:210      INC16 RP0
.org 0x6203
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:211      MOV16 RP1,RP0
.org 0x6205
    POP16 RP0 ; ahn8_fs_write_large.c:212      POP16 RP0
.org 0x6207
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:213      ADD16 RP0,RP1
.org 0x6209
    PUSH16 RP0 ; ahn8_fs_write_large.c:214      PUSH16 RP0
.org 0x620B
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:215      LDXI16 RP0,[RP3+4]
.org 0x620E
    MOV R0,R1 ; ahn8_fs_write_large.c:216      MOV R0,R1
.org 0x6210
    LDI R1,0x00 ; ahn8_fs_write_large.c:217      LDI R1,0
.org 0x6213
    LDI R1,0x00 ; ahn8_fs_write_large.c:218      LDI R1,0
.org 0x6216
    LDI R1,0x00 ; ahn8_fs_write_large.c:219      LDI R1,0
.org 0x6219
    POP16 RP1 ; ahn8_fs_write_large.c:220      POP16 RP1
.org 0x621B
    STX [RP1],R0 ; ahn8_fs_write_large.c:221      STX [RP1],R0
.org 0x621D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:223      LDI16 RP0,0
.org 0x6221
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:225      LDI16 RP1,8
.org 0x6225
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:226      ADD16 RP3,RP1
.org 0x6227
    RET ; ahn8_fs_write_large.c:227      RET
.org 0x6228
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:231      LDI16 RP1,8
.org 0x622C
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:232      SUB16 RP3,RP1
.org 0x622E
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:233      LDI16 RP1,0xA000
.org 0x6232
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:234      CMP16 RP3,RP1
.org 0x6234
    BHS +3 ; ahn8_fs_write_large.c:235      BHS +3
.org 0x6236
    JMP 0x7E30 ; ahn8_fs_write_large.c:236      JMP __frame_fault
.org 0x6239
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:237      LDS16 RP0,[SP+2]
.org 0x623C
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:238      STXI16 [RP3+0],RP0
.org 0x623F
    LDI16 RP0,0x0060 ; ahn8_fs_write_large.c:240      LDI16 RP0,0x0060
.org 0x6243
    PUSH16 RP0 ; ahn8_fs_write_large.c:241      PUSH16 RP0
.org 0x6245
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:242      LDXI16 RP0,[RP3+0]
.org 0x6248
    LDI R2,0x07 ; ahn8_fs_write_large.c:243      LDI R2,7
.org 0x624B
    SHR R1 ; ahn8_fs_write_large.c:245      SHR R1
.org 0x624D
    RCR R0 ; ahn8_fs_write_large.c:246      RCR R0
.org 0x624F
    DEC R2 ; ahn8_fs_write_large.c:247      DEC R2
.org 0x6251
    BNE -8 ; ahn8_fs_write_large.c:248      BNE L_19
.org 0x6253
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:249      MOV16 RP1,RP0
.org 0x6255
    POP16 RP0 ; ahn8_fs_write_large.c:250      POP16 RP0
.org 0x6257
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:251      ADD16 RP0,RP1
.org 0x6259
    JR +4 ; ahn8_fs_write_large.c:252      JR L_16
.org 0x625B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:254      LDI16 RP0,0
.org 0x625F
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:256      LDI16 RP1,8
.org 0x6263
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:257      ADD16 RP3,RP1
.org 0x6265
    RET ; ahn8_fs_write_large.c:258      RET
.org 0x6266
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:262      LDI16 RP1,8
.org 0x626A
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:263      SUB16 RP3,RP1
.org 0x626C
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:264      LDI16 RP1,0xA000
.org 0x6270
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:265      CMP16 RP3,RP1
.org 0x6272
    BHS +3 ; ahn8_fs_write_large.c:266      BHS +3
.org 0x6274
    JMP 0x7E30 ; ahn8_fs_write_large.c:267      JMP __frame_fault
.org 0x6277
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:268      LDS16 RP0,[SP+2]
.org 0x627A
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:269      STXI16 [RP3+0],RP0
.org 0x627D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:271      LDXI16 RP0,[RP3+0]
.org 0x6280
    ANDI R0,0x7F ; ahn8_fs_write_large.c:272      ANDI R0,127
.org 0x6283
    LDI R1,0x00 ; ahn8_fs_write_large.c:273      LDI R1,0
.org 0x6286
    SHL R0 ; ahn8_fs_write_large.c:274      SHL R0
.org 0x6288
    RCL R1 ; ahn8_fs_write_large.c:275      RCL R1
.org 0x628A
    SHL R0 ; ahn8_fs_write_large.c:276      SHL R0
.org 0x628C
    RCL R1 ; ahn8_fs_write_large.c:277      RCL R1
.org 0x628E
    JR +4 ; ahn8_fs_write_large.c:278      JR L_20
.org 0x6290
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:280      LDI16 RP0,0
.org 0x6294
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:282      LDI16 RP1,8
.org 0x6298
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:283      ADD16 RP3,RP1
.org 0x629A
    RET ; ahn8_fs_write_large.c:284      RET
.org 0x629B
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:288      LDI16 RP1,14
.org 0x629F
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:289      SUB16 RP3,RP1
.org 0x62A1
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:290      LDI16 RP1,0xA000
.org 0x62A5
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:291      CMP16 RP3,RP1
.org 0x62A7
    BHS +3 ; ahn8_fs_write_large.c:292      BHS +3
.org 0x62A9
    JMP 0x7E30 ; ahn8_fs_write_large.c:293      JMP __frame_fault
.org 0x62AC
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:294      LDS16 RP0,[SP+4]
.org 0x62AF
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:295      STXI16 [RP3+0],RP0
.org 0x62B2
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:296      LDS16 RP0,[SP+2]
.org 0x62B5
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:297      STXI16 [RP3+2],RP0
.org 0x62B8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:305      LDXI16 RP0,[RP3+0]
.org 0x62BB
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:306      LDI16 RP1,0x0002
.org 0x62BF
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:307      CMP16 RP0,RP1
.org 0x62C1
    BLO +31 ; ahn8_fs_write_large.c:308      BLO L_33
.org 0x62C3
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:310      LDXI16 RP0,[RP3+0]
.org 0x62C6
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:311      LDI16 RP1,0x1000
.org 0x62CA
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:312      CMP16 RP0,RP1
.org 0x62CC
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:313      LDI16 RP0,1
.org 0x62D0
    BHS +4 ; ahn8_fs_write_large.c:314      BHS +4
.org 0x62D2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:315      LDI16 RP0,0
.org 0x62D6
    OR R0,R1 ; ahn8_fs_write_large.c:316      OR R0,R1
.org 0x62D8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:317      LDI16 RP0,0
.org 0x62DC
    BEQ +2 ; ahn8_fs_write_large.c:318      BEQ +2
.org 0x62DE
    INC16 RP0 ; ahn8_fs_write_large.c:319      INC16 RP0
.org 0x62E0
    JR +4 ; ahn8_fs_write_large.c:320      JR L_34
.org 0x62E2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:322      LDI16 RP0,1
.org 0x62E6
    OR R0,R1 ; ahn8_fs_write_large.c:324      OR R0,R1
.org 0x62E8
    BEQ +7 ; ahn8_fs_write_large.c:325      BEQ L_31
.org 0x62EA
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:327      LDI16 RP0,0x010A
.org 0x62EE
    JMP 0x64A4 ; ahn8_fs_write_large.c:328      JMP L_23
.org 0x62F1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:331      LDXI16 RP0,[RP3+0]
.org 0x62F4
    PUSH16 RP0 ; ahn8_fs_write_large.c:332      PUSH16 RP0
.org 0x62F6
    CALL 0x6228 ; ahn8_fs_write_large.c:333      CALL fn_fat_lba_60
.org 0x62F9
    ADJSP +2 ; ahn8_fs_write_large.c:334      ADJSP +2
.org 0x62FB
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:335      STXI16 [RP3+12],RP0
.org 0x62FE
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:336      LDXI16 RP0,[RP3+0]
.org 0x6301
    PUSH16 RP0 ; ahn8_fs_write_large.c:337      PUSH16 RP0
.org 0x6303
    CALL 0x6266 ; ahn8_fs_write_large.c:338      CALL fn_fat_offset_61
.org 0x6306
    ADJSP +2 ; ahn8_fs_write_large.c:339      ADJSP +2
.org 0x6308
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:340      STXI16 [RP3+4],RP0
.org 0x630B
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:342      LDXI16 RP0,[RP3+12]
.org 0x630E
    PUSH16 RP0 ; ahn8_fs_write_large.c:343      PUSH16 RP0
.org 0x6310
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:344      LDI16 RP0,g_blockbuf_0
.org 0x6314
    PUSH16 RP0 ; ahn8_fs_write_large.c:345      PUSH16 RP0
.org 0x6316
    CALL 0x60E6 ; ahn8_fs_write_large.c:346      CALL fn_rd_56
.org 0x6319
    ADJSP +4 ; ahn8_fs_write_large.c:347      ADJSP +4
.org 0x631B
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:348      STXI16 [RP3+10],RP0
.org 0x631E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:349      LDXI16 RP0,[RP3+10]
.org 0x6321
    OR R0,R1 ; ahn8_fs_write_large.c:350      OR R0,R1
.org 0x6323
    BEQ +6 ; ahn8_fs_write_large.c:351      BEQ L_35
.org 0x6325
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:353      LDXI16 RP0,[RP3+10]
.org 0x6328
    JMP 0x64A4 ; ahn8_fs_write_large.c:354      JMP L_23
.org 0x632B
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:357      LDI16 RP0,g_blockbuf_0
.org 0x632F
    PUSH16 RP0 ; ahn8_fs_write_large.c:358      PUSH16 RP0
.org 0x6331
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:359      LDXI16 RP0,[RP3+4]
.org 0x6334
    PUSH16 RP0 ; ahn8_fs_write_large.c:360      PUSH16 RP0
.org 0x6336
    CALL 0x6164 ; ahn8_fs_write_large.c:361      CALL fn_w_58
.org 0x6339
    ADJSP +4 ; ahn8_fs_write_large.c:362      ADJSP +4
.org 0x633B
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:363      STXI16 [RP3+6],RP0
.org 0x633E
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:364      LDI16 RP0,g_blockbuf_0
.org 0x6342
    PUSH16 RP0 ; ahn8_fs_write_large.c:365      PUSH16 RP0
.org 0x6344
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:366      LDXI16 RP0,[RP3+4]
.org 0x6347
    INC16 RP0 ; ahn8_fs_write_large.c:367      INC16 RP0
.org 0x6349
    INC16 RP0 ; ahn8_fs_write_large.c:368      INC16 RP0
.org 0x634B
    PUSH16 RP0 ; ahn8_fs_write_large.c:369      PUSH16 RP0
.org 0x634D
    CALL 0x6164 ; ahn8_fs_write_large.c:370      CALL fn_w_58
.org 0x6350
    ADJSP +4 ; ahn8_fs_write_large.c:371      ADJSP +4
.org 0x6352
    ANDI R1,0x0F ; ahn8_fs_write_large.c:372      ANDI R1,15
.org 0x6355
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:373      STXI16 [RP3+8],RP0
.org 0x6358
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:375      LDXI16 RP0,[RP3+12]
.org 0x635B
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:376      LDI16 RP1,0x0201
.org 0x635F
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:377      ADD16 RP0,RP1
.org 0x6361
    PUSH16 RP0 ; ahn8_fs_write_large.c:378      PUSH16 RP0
.org 0x6363
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:379      LDI16 RP0,g_blockbuf_0
.org 0x6367
    PUSH16 RP0 ; ahn8_fs_write_large.c:380      PUSH16 RP0
.org 0x6369
    CALL 0x60E6 ; ahn8_fs_write_large.c:381      CALL fn_rd_56
.org 0x636C
    ADJSP +4 ; ahn8_fs_write_large.c:382      ADJSP +4
.org 0x636E
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:383      STXI16 [RP3+10],RP0
.org 0x6371
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:384      LDXI16 RP0,[RP3+10]
.org 0x6374
    OR R0,R1 ; ahn8_fs_write_large.c:385      OR R0,R1
.org 0x6376
    BEQ +6 ; ahn8_fs_write_large.c:386      BEQ L_37
.org 0x6378
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:388      LDXI16 RP0,[RP3+10]
.org 0x637B
    JMP 0x64A4 ; ahn8_fs_write_large.c:389      JMP L_23
.org 0x637E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:392      LDXI16 RP0,[RP3+6]
.org 0x6381
    PUSH16 RP0 ; ahn8_fs_write_large.c:393      PUSH16 RP0
.org 0x6383
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:394      LDI16 RP0,g_blockbuf_0
.org 0x6387
    PUSH16 RP0 ; ahn8_fs_write_large.c:395      PUSH16 RP0
.org 0x6389
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:396      LDXI16 RP0,[RP3+4]
.org 0x638C
    PUSH16 RP0 ; ahn8_fs_write_large.c:397      PUSH16 RP0
.org 0x638E
    CALL 0x6164 ; ahn8_fs_write_large.c:398      CALL fn_w_58
.org 0x6391
    ADJSP +4 ; ahn8_fs_write_large.c:399      ADJSP +4
.org 0x6393
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:400      MOV16 RP1,RP0
.org 0x6395
    POP16 RP0 ; ahn8_fs_write_large.c:401      POP16 RP0
.org 0x6397
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:402      CMP16 RP0,RP1
.org 0x6399
    BNE +56 ; ahn8_fs_write_large.c:403      BNE L_41
.org 0x639B
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:405      LDXI16 RP0,[RP3+8]
.org 0x639E
    PUSH16 RP0 ; ahn8_fs_write_large.c:406      PUSH16 RP0
.org 0x63A0
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:407      LDI16 RP0,g_blockbuf_0
.org 0x63A4
    PUSH16 RP0 ; ahn8_fs_write_large.c:408      PUSH16 RP0
.org 0x63A6
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:409      LDXI16 RP0,[RP3+4]
.org 0x63A9
    INC16 RP0 ; ahn8_fs_write_large.c:410      INC16 RP0
.org 0x63AB
    INC16 RP0 ; ahn8_fs_write_large.c:411      INC16 RP0
.org 0x63AD
    PUSH16 RP0 ; ahn8_fs_write_large.c:412      PUSH16 RP0
.org 0x63AF
    CALL 0x6164 ; ahn8_fs_write_large.c:413      CALL fn_w_58
.org 0x63B2
    ADJSP +4 ; ahn8_fs_write_large.c:414      ADJSP +4
.org 0x63B4
    ANDI R1,0x0F ; ahn8_fs_write_large.c:415      ANDI R1,15
.org 0x63B7
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:416      MOV16 RP1,RP0
.org 0x63B9
    POP16 RP0 ; ahn8_fs_write_large.c:417      POP16 RP0
.org 0x63BB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:418      CMP16 RP0,RP1
.org 0x63BD
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:419      LDI16 RP0,1
.org 0x63C1
    BNE +4 ; ahn8_fs_write_large.c:420      BNE +4
.org 0x63C3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:421      LDI16 RP0,0
.org 0x63C7
    OR R0,R1 ; ahn8_fs_write_large.c:422      OR R0,R1
.org 0x63C9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:423      LDI16 RP0,0
.org 0x63CD
    BEQ +2 ; ahn8_fs_write_large.c:424      BEQ +2
.org 0x63CF
    INC16 RP0 ; ahn8_fs_write_large.c:425      INC16 RP0
.org 0x63D1
    JR +4 ; ahn8_fs_write_large.c:426      JR L_42
.org 0x63D3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:428      LDI16 RP0,1
.org 0x63D7
    OR R0,R1 ; ahn8_fs_write_large.c:430      OR R0,R1
.org 0x63D9
    BEQ +7 ; ahn8_fs_write_large.c:431      BEQ L_39
.org 0x63DB
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:433      LDI16 RP0,0x0102
.org 0x63DF
    JMP 0x64A4 ; ahn8_fs_write_large.c:434      JMP L_23
.org 0x63E2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:437      LDXI16 RP0,[RP3+8]
.org 0x63E5
    LDI16 RP1,0x0FFF ; ahn8_fs_write_large.c:438      LDI16 RP1,0x0FFF
.org 0x63E9
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:439      CMP16 RP0,RP1
.org 0x63EB
    BNE +31 ; ahn8_fs_write_large.c:440      BNE L_45
.org 0x63ED
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:442      LDXI16 RP0,[RP3+6]
.org 0x63F0
    LDI16 RP1,0xFFF8 ; ahn8_fs_write_large.c:443      LDI16 RP1,0xFFF8
.org 0x63F4
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:444      CMP16 RP0,RP1
.org 0x63F6
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:445      LDI16 RP0,1
.org 0x63FA
    BHS +4 ; ahn8_fs_write_large.c:446      BHS +4
.org 0x63FC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:447      LDI16 RP0,0
.org 0x6400
    OR R0,R1 ; ahn8_fs_write_large.c:448      OR R0,R1
.org 0x6402
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:449      LDI16 RP0,0
.org 0x6406
    BEQ +2 ; ahn8_fs_write_large.c:450      BEQ +2
.org 0x6408
    INC16 RP0 ; ahn8_fs_write_large.c:451      INC16 RP0
.org 0x640A
    JR +4 ; ahn8_fs_write_large.c:452      JR L_46
.org 0x640C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:454      LDI16 RP0,0
.org 0x6410
    OR R0,R1 ; ahn8_fs_write_large.c:456      OR R0,R1
.org 0x6412
    BEQ +20 ; ahn8_fs_write_large.c:457      BEQ L_43
.org 0x6414
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:459      LDXI16 RP0,[RP3+2]
.org 0x6417
    PUSH16 RP0 ; ahn8_fs_write_large.c:460      PUSH16 RP0
.org 0x6419
    LDI16 RP0,0xFFFF ; ahn8_fs_write_large.c:461      LDI16 RP0,0xFFFF
.org 0x641D
    POP16 RP1 ; ahn8_fs_write_large.c:462      POP16 RP1
.org 0x641F
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:463      STX16 [RP1],RP0
.org 0x6421
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:464      LDI16 RP0,0x0000
.org 0x6425
    JMP 0x64A4 ; ahn8_fs_write_large.c:465      JMP L_23
.org 0x6428
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:469      LDXI16 RP0,[RP3+8]
.org 0x642B
    OR R0,R1 ; ahn8_fs_write_large.c:470      OR R0,R1
.org 0x642D
    BNE +81 ; ahn8_fs_write_large.c:471      BNE L_50
.org 0x642F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:473      LDXI16 RP0,[RP3+6]
.org 0x6432
    OR R0,R1 ; ahn8_fs_write_large.c:474      OR R0,R1
.org 0x6434
    BEQ +58 ; ahn8_fs_write_large.c:475      BEQ L_52
.org 0x6436
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:477      LDXI16 RP0,[RP3+6]
.org 0x6439
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:478      LDI16 RP1,0x0002
.org 0x643D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:479      CMP16 RP0,RP1
.org 0x643F
    BLO +31 ; ahn8_fs_write_large.c:480      BLO L_54
.org 0x6441
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:482      LDXI16 RP0,[RP3+6]
.org 0x6444
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:483      LDI16 RP1,0x1000
.org 0x6448
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:484      CMP16 RP0,RP1
.org 0x644A
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:485      LDI16 RP0,1
.org 0x644E
    BHS +4 ; ahn8_fs_write_large.c:486      BHS +4
.org 0x6450
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:487      LDI16 RP0,0
.org 0x6454
    OR R0,R1 ; ahn8_fs_write_large.c:488      OR R0,R1
.org 0x6456
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:489      LDI16 RP0,0
.org 0x645A
    BEQ +2 ; ahn8_fs_write_large.c:490      BEQ +2
.org 0x645C
    INC16 RP0 ; ahn8_fs_write_large.c:491      INC16 RP0
.org 0x645E
    JR +4 ; ahn8_fs_write_large.c:492      JR L_55
.org 0x6460
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:494      LDI16 RP0,1
.org 0x6464
    OR R0,R1 ; ahn8_fs_write_large.c:496      OR R0,R1
.org 0x6466
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:497      LDI16 RP0,0
.org 0x646A
    BEQ +2 ; ahn8_fs_write_large.c:498      BEQ +2
.org 0x646C
    INC16 RP0 ; ahn8_fs_write_large.c:499      INC16 RP0
.org 0x646E
    JR +4 ; ahn8_fs_write_large.c:500      JR L_53
.org 0x6470
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:502      LDI16 RP0,0
.org 0x6474
    OR R0,R1 ; ahn8_fs_write_large.c:504      OR R0,R1
.org 0x6476
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:505      LDI16 RP0,0
.org 0x647A
    BEQ +2 ; ahn8_fs_write_large.c:506      BEQ +2
.org 0x647C
    INC16 RP0 ; ahn8_fs_write_large.c:507      INC16 RP0
.org 0x647E
    JR +4 ; ahn8_fs_write_large.c:508      JR L_51
.org 0x6480
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:510      LDI16 RP0,1
.org 0x6484
    OR R0,R1 ; ahn8_fs_write_large.c:512      OR R0,R1
.org 0x6486
    BEQ +6 ; ahn8_fs_write_large.c:513      BEQ L_48
.org 0x6488
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:515      LDI16 RP0,0x010A
.org 0x648C
    JR +22 ; ahn8_fs_write_large.c:516      JR L_23
.org 0x648E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:519      LDXI16 RP0,[RP3+2]
.org 0x6491
    PUSH16 RP0 ; ahn8_fs_write_large.c:520      PUSH16 RP0
.org 0x6493
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:521      LDXI16 RP0,[RP3+6]
.org 0x6496
    POP16 RP1 ; ahn8_fs_write_large.c:522      POP16 RP1
.org 0x6498
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:523      STX16 [RP1],RP0
.org 0x649A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:524      LDI16 RP0,0x0000
.org 0x649E
    JR +4 ; ahn8_fs_write_large.c:525      JR L_23
.org 0x64A0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:527      LDI16 RP0,0
.org 0x64A4
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:529      LDI16 RP1,14
.org 0x64A8
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:530      ADD16 RP3,RP1
.org 0x64AA
    RET ; ahn8_fs_write_large.c:531      RET
.org 0x64AB
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:535      LDI16 RP1,14
.org 0x64AF
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:536      SUB16 RP3,RP1
.org 0x64B1
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:537      LDI16 RP1,0xA000
.org 0x64B5
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:538      CMP16 RP3,RP1
.org 0x64B7
    BHS +3 ; ahn8_fs_write_large.c:539      BHS +3
.org 0x64B9
    JMP 0x7E30 ; ahn8_fs_write_large.c:540      JMP __frame_fault
.org 0x64BC
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:541      LDS16 RP0,[SP+4]
.org 0x64BF
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:542      STXI16 [RP3+0],RP0
.org 0x64C2
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:543      LDS16 RP0,[SP+2]
.org 0x64C5
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:544      STXI16 [RP3+2],RP0
.org 0x64C8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:551      LDXI16 RP0,[RP3+0]
.org 0x64CB
    PUSH16 RP0 ; ahn8_fs_write_large.c:552      PUSH16 RP0
.org 0x64CD
    CALL 0x6228 ; ahn8_fs_write_large.c:553      CALL fn_fat_lba_60
.org 0x64D0
    ADJSP +2 ; ahn8_fs_write_large.c:554      ADJSP +2
.org 0x64D2
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:555      STXI16 [RP3+6],RP0
.org 0x64D5
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:556      LDXI16 RP0,[RP3+0]
.org 0x64D8
    PUSH16 RP0 ; ahn8_fs_write_large.c:557      PUSH16 RP0
.org 0x64DA
    CALL 0x6266 ; ahn8_fs_write_large.c:558      CALL fn_fat_offset_61
.org 0x64DD
    ADJSP +2 ; ahn8_fs_write_large.c:559      ADJSP +2
.org 0x64DF
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:560      STXI16 [RP3+4],RP0
.org 0x64E2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:562      LDI16 RP0,0x0000
.org 0x64E6
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:563      STXI16 [RP3+10],RP0
.org 0x64E9
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:565      LDXI16 RP0,[RP3+10]
.org 0x64EC
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:566      LDI16 RP1,0x0002
.org 0x64F0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:567      CMP16 RP0,RP1
.org 0x64F2
    BLO +3 ; ahn8_fs_write_large.c:568      BLO +3
.org 0x64F4
    JMP 0x65CD ; ahn8_fs_write_large.c:569      JMP L_66
.org 0x64F7
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:571      LDXI16 RP0,[RP3+6]
.org 0x64FA
    PUSH16 RP0 ; ahn8_fs_write_large.c:572      PUSH16 RP0
.org 0x64FC
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:573      LDXI16 RP0,[RP3+10]
.org 0x64FF
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:574      LDI16 RP1,0x0201
.org 0x6503
    CALL 0x7E33 ; ahn8_fs_write_large.c:575      CALL __mul
.org 0x6506
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:576      MOV16 RP1,RP0
.org 0x6508
    POP16 RP0 ; ahn8_fs_write_large.c:577      POP16 RP0
.org 0x650A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:578      ADD16 RP0,RP1
.org 0x650C
    PUSH16 RP0 ; ahn8_fs_write_large.c:579      PUSH16 RP0
.org 0x650E
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:580      LDI16 RP0,g_blockbuf_0
.org 0x6512
    PUSH16 RP0 ; ahn8_fs_write_large.c:581      PUSH16 RP0
.org 0x6514
    CALL 0x60E6 ; ahn8_fs_write_large.c:582      CALL fn_rd_56
.org 0x6517
    ADJSP +4 ; ahn8_fs_write_large.c:583      ADJSP +4
.org 0x6519
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:584      STXI16 [RP3+8],RP0
.org 0x651C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:585      LDXI16 RP0,[RP3+8]
.org 0x651F
    OR R0,R1 ; ahn8_fs_write_large.c:586      OR R0,R1
.org 0x6521
    BEQ +6 ; ahn8_fs_write_large.c:587      BEQ L_68
.org 0x6523
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:589      LDXI16 RP0,[RP3+8]
.org 0x6526
    JMP 0x65D7 ; ahn8_fs_write_large.c:590      JMP L_56
.org 0x6529
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:593      LDI16 RP0,g_blockbuf_0
.org 0x652D
    PUSH16 RP0 ; ahn8_fs_write_large.c:594      PUSH16 RP0
.org 0x652F
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:595      LDXI16 RP0,[RP3+4]
.org 0x6532
    PUSH16 RP0 ; ahn8_fs_write_large.c:596      PUSH16 RP0
.org 0x6534
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:597      LDXI16 RP0,[RP3+2]
.org 0x6537
    PUSH16 RP0 ; ahn8_fs_write_large.c:598      PUSH16 RP0
.org 0x6539
    CALL 0x61BF ; ahn8_fs_write_large.c:599      CALL fn_sw_59
.org 0x653C
    ADJSP +6 ; ahn8_fs_write_large.c:600      ADJSP +6
.org 0x653E
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:602      LDI16 RP0,g_blockbuf_0
.org 0x6542
    PUSH16 RP0 ; ahn8_fs_write_large.c:603      PUSH16 RP0
.org 0x6544
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:604      LDXI16 RP0,[RP3+4]
.org 0x6547
    INC16 RP0 ; ahn8_fs_write_large.c:605      INC16 RP0
.org 0x6549
    INC16 RP0 ; ahn8_fs_write_large.c:606      INC16 RP0
.org 0x654B
    PUSH16 RP0 ; ahn8_fs_write_large.c:607      PUSH16 RP0
.org 0x654D
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:608      LDI16 RP0,g_blockbuf_0
.org 0x6551
    PUSH16 RP0 ; ahn8_fs_write_large.c:609      PUSH16 RP0
.org 0x6553
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:610      LDXI16 RP0,[RP3+4]
.org 0x6556
    INC16 RP0 ; ahn8_fs_write_large.c:611      INC16 RP0
.org 0x6558
    INC16 RP0 ; ahn8_fs_write_large.c:612      INC16 RP0
.org 0x655A
    PUSH16 RP0 ; ahn8_fs_write_large.c:613      PUSH16 RP0
.org 0x655C
    CALL 0x6164 ; ahn8_fs_write_large.c:614      CALL fn_w_58
.org 0x655F
    ADJSP +4 ; ahn8_fs_write_large.c:615      ADJSP +4
.org 0x6561
    LDI R0,0x00 ; ahn8_fs_write_large.c:616      LDI R0,0
.org 0x6564
    ANDI R1,0xF0 ; ahn8_fs_write_large.c:617      ANDI R1,240
.org 0x6567
    PUSH16 RP0 ; ahn8_fs_write_large.c:618      PUSH16 RP0
.org 0x6569
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:619      LDXI16 RP0,[RP3+2]
.org 0x656C
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:620      LDI16 RP1,0xFFFF
.org 0x6570
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:621      CMP16 RP0,RP1
.org 0x6572
    BNE +6 ; ahn8_fs_write_large.c:622      BNE L_70
.org 0x6574
    LDI16 RP0,0x0FFF ; ahn8_fs_write_large.c:624      LDI16 RP0,0x0FFF
.org 0x6578
    JR +4 ; ahn8_fs_write_large.c:625      JR L_71
.org 0x657A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:627      LDI16 RP0,0x0000
.org 0x657E
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:629      MOV16 RP1,RP0
.org 0x6580
    POP16 RP0 ; ahn8_fs_write_large.c:630      POP16 RP0
.org 0x6582
    OR R0,R2 ; ahn8_fs_write_large.c:631      OR R0,R2
.org 0x6584
    OR R1,R3 ; ahn8_fs_write_large.c:632      OR R1,R3
.org 0x6586
    PUSH16 RP0 ; ahn8_fs_write_large.c:633      PUSH16 RP0
.org 0x6588
    CALL 0x61BF ; ahn8_fs_write_large.c:634      CALL fn_sw_59
.org 0x658B
    ADJSP +6 ; ahn8_fs_write_large.c:635      ADJSP +6
.org 0x658D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:637      LDXI16 RP0,[RP3+6]
.org 0x6590
    PUSH16 RP0 ; ahn8_fs_write_large.c:638      PUSH16 RP0
.org 0x6592
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:639      LDXI16 RP0,[RP3+10]
.org 0x6595
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:640      LDI16 RP1,0x0201
.org 0x6599
    CALL 0x7E33 ; ahn8_fs_write_large.c:641      CALL __mul
.org 0x659C
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:642      MOV16 RP1,RP0
.org 0x659E
    POP16 RP0 ; ahn8_fs_write_large.c:643      POP16 RP0
.org 0x65A0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:644      ADD16 RP0,RP1
.org 0x65A2
    PUSH16 RP0 ; ahn8_fs_write_large.c:645      PUSH16 RP0
.org 0x65A4
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:646      LDI16 RP0,g_blockbuf_0
.org 0x65A8
    PUSH16 RP0 ; ahn8_fs_write_large.c:647      PUSH16 RP0
.org 0x65AA
    CALL 0x6125 ; ahn8_fs_write_large.c:648      CALL fn_wr_57
.org 0x65AD
    ADJSP +4 ; ahn8_fs_write_large.c:649      ADJSP +4
.org 0x65AF
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:650      STXI16 [RP3+8],RP0
.org 0x65B2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:651      LDXI16 RP0,[RP3+8]
.org 0x65B5
    OR R0,R1 ; ahn8_fs_write_large.c:652      OR R0,R1
.org 0x65B7
    BEQ +5 ; ahn8_fs_write_large.c:653      BEQ L_72
.org 0x65B9
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:655      LDXI16 RP0,[RP3+8]
.org 0x65BC
    JR +25 ; ahn8_fs_write_large.c:656      JR L_56
.org 0x65BE
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:661      LDXI16 RP0,[RP3+10]
.org 0x65C1
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:662      MOV16 RP2,RP0
.org 0x65C3
    INC16 RP0 ; ahn8_fs_write_large.c:663      INC16 RP0
.org 0x65C5
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:664      STXI16 [RP3+10],RP0
.org 0x65C8
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:665      MOV16 RP0,RP2
.org 0x65CA
    JMP 0x64E9 ; ahn8_fs_write_large.c:666      JMP L_64
.org 0x65CD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:670      LDI16 RP0,0x0000
.org 0x65D1
    JR +4 ; ahn8_fs_write_large.c:671      JR L_56
.org 0x65D3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:673      LDI16 RP0,0
.org 0x65D7
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:675      LDI16 RP1,14
.org 0x65DB
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:676      ADD16 RP3,RP1
.org 0x65DD
    RET ; ahn8_fs_write_large.c:677      RET
.org 0x65DE
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:681      LDI16 RP1,10
.org 0x65E2
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:682      SUB16 RP3,RP1
.org 0x65E4
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:683      LDI16 RP1,0xA000
.org 0x65E8
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:684      CMP16 RP3,RP1
.org 0x65EA
    BHS +3 ; ahn8_fs_write_large.c:685      BHS +3
.org 0x65EC
    JMP 0x7E30 ; ahn8_fs_write_large.c:686      JMP __frame_fault
.org 0x65EF
    LDI16 RP0,0x0041 ; ahn8_fs_write_large.c:692      LDI16 RP0,0x0041
.org 0x65F3
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:693      STXI16 [RP3+0],RP0
.org 0x65F6
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:695      LDXI16 RP0,[RP3+0]
.org 0x65F9
    LDI16 RP1,0x0047 ; ahn8_fs_write_large.c:696      LDI16 RP1,0x0047
.org 0x65FD
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:697      CMP16 RP0,RP1
.org 0x65FF
    BLS +3 ; ahn8_fs_write_large.c:698      BLS +3
.org 0x6601
    JMP 0x67B0 ; ahn8_fs_write_large.c:699      JMP L_83
.org 0x6604
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:701      LDXI16 RP0,[RP3+0]
.org 0x6607
    PUSH16 RP0 ; ahn8_fs_write_large.c:702      PUSH16 RP0
.org 0x6609
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:703      LDI16 RP0,g_blockbuf_0
.org 0x660D
    PUSH16 RP0 ; ahn8_fs_write_large.c:704      PUSH16 RP0
.org 0x660F
    CALL 0x60E6 ; ahn8_fs_write_large.c:705      CALL fn_rd_56
.org 0x6612
    ADJSP +4 ; ahn8_fs_write_large.c:706      ADJSP +4
.org 0x6614
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:707      STXI16 [RP3+2],RP0
.org 0x6617
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:708      LDXI16 RP0,[RP3+2]
.org 0x661A
    OR R0,R1 ; ahn8_fs_write_large.c:709      OR R0,R1
.org 0x661C
    BEQ +6 ; ahn8_fs_write_large.c:710      BEQ L_85
.org 0x661E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:712      LDXI16 RP0,[RP3+2]
.org 0x6621
    JMP 0x67BA ; ahn8_fs_write_large.c:713      JMP L_74
.org 0x6624
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:716      LDI16 RP0,g_blockbuf_0
.org 0x6628
    PUSH16 RP0 ; ahn8_fs_write_large.c:717      PUSH16 RP0
.org 0x662A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:718      LDI16 RP0,0x0000
.org 0x662E
    PUSH16 RP0 ; ahn8_fs_write_large.c:719      PUSH16 RP0
.org 0x6630
    CALL 0x6164 ; ahn8_fs_write_large.c:720      CALL fn_w_58
.org 0x6633
    ADJSP +4 ; ahn8_fs_write_large.c:721      ADJSP +4
.org 0x6635
    LDI16 RP1,0x5252 ; ahn8_fs_write_large.c:722      LDI16 RP1,0x5252
.org 0x6639
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:723      CMP16 RP0,RP1
.org 0x663B
    BNE +45 ; ahn8_fs_write_large.c:724      BNE L_97
.org 0x663D
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:726      LDI16 RP0,g_blockbuf_0
.org 0x6641
    PUSH16 RP0 ; ahn8_fs_write_large.c:727      PUSH16 RP0
.org 0x6643
    LDI16 RP0,0x0002 ; ahn8_fs_write_large.c:728      LDI16 RP0,0x0002
.org 0x6647
    PUSH16 RP0 ; ahn8_fs_write_large.c:729      PUSH16 RP0
.org 0x6649
    CALL 0x6164 ; ahn8_fs_write_large.c:730      CALL fn_w_58
.org 0x664C
    ADJSP +4 ; ahn8_fs_write_large.c:731      ADJSP +4
.org 0x664E
    LDI16 RP1,0x4161 ; ahn8_fs_write_large.c:732      LDI16 RP1,0x4161
.org 0x6652
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:733      CMP16 RP0,RP1
.org 0x6654
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:734      LDI16 RP0,1
.org 0x6658
    BNE +4 ; ahn8_fs_write_large.c:735      BNE +4
.org 0x665A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:736      LDI16 RP0,0
.org 0x665E
    OR R0,R1 ; ahn8_fs_write_large.c:737      OR R0,R1
.org 0x6660
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:738      LDI16 RP0,0
.org 0x6664
    BEQ +2 ; ahn8_fs_write_large.c:739      BEQ +2
.org 0x6666
    INC16 RP0 ; ahn8_fs_write_large.c:740      INC16 RP0
.org 0x6668
    JR +4 ; ahn8_fs_write_large.c:741      JR L_98
.org 0x666A
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:743      LDI16 RP0,1
.org 0x666E
    OR R0,R1 ; ahn8_fs_write_large.c:745      OR R0,R1
.org 0x6670
    BNE +45 ; ahn8_fs_write_large.c:746      BNE L_95
.org 0x6672
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:749      LDI16 RP0,g_blockbuf_0
.org 0x6676
    PUSH16 RP0 ; ahn8_fs_write_large.c:750      PUSH16 RP0
.org 0x6678
    LDI16 RP0,0x01E4 ; ahn8_fs_write_large.c:751      LDI16 RP0,0x01E4
.org 0x667C
    PUSH16 RP0 ; ahn8_fs_write_large.c:752      PUSH16 RP0
.org 0x667E
    CALL 0x6164 ; ahn8_fs_write_large.c:753      CALL fn_w_58
.org 0x6681
    ADJSP +4 ; ahn8_fs_write_large.c:754      ADJSP +4
.org 0x6683
    LDI16 RP1,0x7272 ; ahn8_fs_write_large.c:755      LDI16 RP1,0x7272
.org 0x6687
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:756      CMP16 RP0,RP1
.org 0x6689
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:757      LDI16 RP0,1
.org 0x668D
    BNE +4 ; ahn8_fs_write_large.c:758      BNE +4
.org 0x668F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:759      LDI16 RP0,0
.org 0x6693
    OR R0,R1 ; ahn8_fs_write_large.c:761      OR R0,R1
.org 0x6695
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:762      LDI16 RP0,0
.org 0x6699
    BEQ +2 ; ahn8_fs_write_large.c:763      BEQ +2
.org 0x669B
    INC16 RP0 ; ahn8_fs_write_large.c:764      INC16 RP0
.org 0x669D
    JR +4 ; ahn8_fs_write_large.c:765      JR L_96
.org 0x669F
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:767      LDI16 RP0,1
.org 0x66A3
    OR R0,R1 ; ahn8_fs_write_large.c:770      OR R0,R1
.org 0x66A5
    BNE +45 ; ahn8_fs_write_large.c:771      BNE L_93
.org 0x66A7
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:773      LDI16 RP0,g_blockbuf_0
.org 0x66AB
    PUSH16 RP0 ; ahn8_fs_write_large.c:774      PUSH16 RP0
.org 0x66AD
    LDI16 RP0,0x01E6 ; ahn8_fs_write_large.c:775      LDI16 RP0,0x01E6
.org 0x66B1
    PUSH16 RP0 ; ahn8_fs_write_large.c:776      PUSH16 RP0
.org 0x66B3
    CALL 0x6164 ; ahn8_fs_write_large.c:777      CALL fn_w_58
.org 0x66B6
    ADJSP +4 ; ahn8_fs_write_large.c:778      ADJSP +4
.org 0x66B8
    LDI16 RP1,0x6141 ; ahn8_fs_write_large.c:779      LDI16 RP1,0x6141
.org 0x66BC
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:780      CMP16 RP0,RP1
.org 0x66BE
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:781      LDI16 RP0,1
.org 0x66C2
    BNE +4 ; ahn8_fs_write_large.c:782      BNE +4
.org 0x66C4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:783      LDI16 RP0,0
.org 0x66C8
    OR R0,R1 ; ahn8_fs_write_large.c:784      OR R0,R1
.org 0x66CA
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:785      LDI16 RP0,0
.org 0x66CE
    BEQ +2 ; ahn8_fs_write_large.c:786      BEQ +2
.org 0x66D0
    INC16 RP0 ; ahn8_fs_write_large.c:787      INC16 RP0
.org 0x66D2
    JR +4 ; ahn8_fs_write_large.c:788      JR L_94
.org 0x66D4
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:790      LDI16 RP0,1
.org 0x66D8
    OR R0,R1 ; ahn8_fs_write_large.c:792      OR R0,R1
.org 0x66DA
    BNE +45 ; ahn8_fs_write_large.c:793      BNE L_91
.org 0x66DC
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:796      LDI16 RP0,g_blockbuf_0
.org 0x66E0
    PUSH16 RP0 ; ahn8_fs_write_large.c:797      PUSH16 RP0
.org 0x66E2
    LDI16 RP0,0x01FC ; ahn8_fs_write_large.c:798      LDI16 RP0,0x01FC
.org 0x66E6
    PUSH16 RP0 ; ahn8_fs_write_large.c:799      PUSH16 RP0
.org 0x66E8
    CALL 0x6164 ; ahn8_fs_write_large.c:800      CALL fn_w_58
.org 0x66EB
    ADJSP +4 ; ahn8_fs_write_large.c:801      ADJSP +4
.org 0x66ED
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:802      LDI16 RP1,0x0000
.org 0x66F1
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:803      CMP16 RP0,RP1
.org 0x66F3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:804      LDI16 RP0,1
.org 0x66F7
    BNE +4 ; ahn8_fs_write_large.c:805      BNE +4
.org 0x66F9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:806      LDI16 RP0,0
.org 0x66FD
    OR R0,R1 ; ahn8_fs_write_large.c:808      OR R0,R1
.org 0x66FF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:809      LDI16 RP0,0
.org 0x6703
    BEQ +2 ; ahn8_fs_write_large.c:810      BEQ +2
.org 0x6705
    INC16 RP0 ; ahn8_fs_write_large.c:811      INC16 RP0
.org 0x6707
    JR +4 ; ahn8_fs_write_large.c:812      JR L_92
.org 0x6709
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:814      LDI16 RP0,1
.org 0x670D
    OR R0,R1 ; ahn8_fs_write_large.c:817      OR R0,R1
.org 0x670F
    BNE +45 ; ahn8_fs_write_large.c:818      BNE L_89
.org 0x6711
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:820      LDI16 RP0,g_blockbuf_0
.org 0x6715
    PUSH16 RP0 ; ahn8_fs_write_large.c:821      PUSH16 RP0
.org 0x6717
    LDI16 RP0,0x01FE ; ahn8_fs_write_large.c:822      LDI16 RP0,0x01FE
.org 0x671B
    PUSH16 RP0 ; ahn8_fs_write_large.c:823      PUSH16 RP0
.org 0x671D
    CALL 0x6164 ; ahn8_fs_write_large.c:824      CALL fn_w_58
.org 0x6720
    ADJSP +4 ; ahn8_fs_write_large.c:825      ADJSP +4
.org 0x6722
    LDI16 RP1,0xAA55 ; ahn8_fs_write_large.c:826      LDI16 RP1,0xAA55
.org 0x6726
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:827      CMP16 RP0,RP1
.org 0x6728
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:828      LDI16 RP0,1
.org 0x672C
    BNE +4 ; ahn8_fs_write_large.c:829      BNE +4
.org 0x672E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:830      LDI16 RP0,0
.org 0x6732
    OR R0,R1 ; ahn8_fs_write_large.c:831      OR R0,R1
.org 0x6734
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:832      LDI16 RP0,0
.org 0x6738
    BEQ +2 ; ahn8_fs_write_large.c:833      BEQ +2
.org 0x673A
    INC16 RP0 ; ahn8_fs_write_large.c:834      INC16 RP0
.org 0x673C
    JR +4 ; ahn8_fs_write_large.c:835      JR L_90
.org 0x673E
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:837      LDI16 RP0,1
.org 0x6742
    OR R0,R1 ; ahn8_fs_write_large.c:840      OR R0,R1
.org 0x6744
    BEQ +6 ; ahn8_fs_write_large.c:841      BEQ L_87
.org 0x6746
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:844      LDI16 RP0,0x0101
.org 0x674A
    JR +110 ; ahn8_fs_write_large.c:845      JR L_74
.org 0x674C
    LDI16 RP0,0x01E8 ; ahn8_fs_write_large.c:848      LDI16 RP0,0x01E8
.org 0x6750
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:849      STXI16 [RP3+4],RP0
.org 0x6753
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:851      LDXI16 RP0,[RP3+4]
.org 0x6756
    LDI16 RP1,0x01F0 ; ahn8_fs_write_large.c:852      LDI16 RP1,0x01F0
.org 0x675A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:853      CMP16 RP0,RP1
.org 0x675C
    BHS +36 ; ahn8_fs_write_large.c:854      BHS L_102
.org 0x675E
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:856      LDI16 RP0,g_blockbuf_0
.org 0x6762
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:857      LDXI16 RP1,[RP3+4]
.org 0x6765
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:858      ADD16 RP0,RP1
.org 0x6767
    PUSH16 RP0 ; ahn8_fs_write_large.c:859      PUSH16 RP0
.org 0x6769
    LDI16 RP0,0x00FF ; ahn8_fs_write_large.c:860      LDI16 RP0,0x00FF
.org 0x676D
    LDI R1,0x00 ; ahn8_fs_write_large.c:861      LDI R1,0
.org 0x6770
    POP16 RP1 ; ahn8_fs_write_large.c:862      POP16 RP1
.org 0x6772
    STX [RP1],R0 ; ahn8_fs_write_large.c:863      STX [RP1],R0
.org 0x6774
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:865      LDXI16 RP0,[RP3+4]
.org 0x6777
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:866      MOV16 RP2,RP0
.org 0x6779
    INC16 RP0 ; ahn8_fs_write_large.c:867      INC16 RP0
.org 0x677B
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:868      STXI16 [RP3+4],RP0
.org 0x677E
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:869      MOV16 RP0,RP2
.org 0x6780
    JR -47 ; ahn8_fs_write_large.c:870      JR L_100
.org 0x6782
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:874      LDXI16 RP0,[RP3+0]
.org 0x6785
    PUSH16 RP0 ; ahn8_fs_write_large.c:875      PUSH16 RP0
.org 0x6787
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:876      LDI16 RP0,g_blockbuf_0
.org 0x678B
    PUSH16 RP0 ; ahn8_fs_write_large.c:877      PUSH16 RP0
.org 0x678D
    CALL 0x6125 ; ahn8_fs_write_large.c:878      CALL fn_wr_57
.org 0x6790
    ADJSP +4 ; ahn8_fs_write_large.c:879      ADJSP +4
.org 0x6792
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:880      STXI16 [RP3+2],RP0
.org 0x6795
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:881      LDXI16 RP0,[RP3+2]
.org 0x6798
    OR R0,R1 ; ahn8_fs_write_large.c:882      OR R0,R1
.org 0x679A
    BEQ +5 ; ahn8_fs_write_large.c:883      BEQ L_103
.org 0x679C
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:885      LDXI16 RP0,[RP3+2]
.org 0x679F
    JR +25 ; ahn8_fs_write_large.c:886      JR L_74
.org 0x67A1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:891      LDXI16 RP0,[RP3+0]
.org 0x67A4
    LDI16 RP1,0x0006 ; ahn8_fs_write_large.c:892      LDI16 RP1,0x0006
.org 0x67A8
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:893      ADD16 RP0,RP1
.org 0x67AA
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:894      STXI16 [RP3+0],RP0
.org 0x67AD
    JMP 0x65F6 ; ahn8_fs_write_large.c:895      JMP L_81
.org 0x67B0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:899      LDI16 RP0,0x0000
.org 0x67B4
    JR +4 ; ahn8_fs_write_large.c:900      JR L_74
.org 0x67B6
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:902      LDI16 RP0,0
.org 0x67BA
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:904      LDI16 RP1,10
.org 0x67BE
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:905      ADD16 RP3,RP1
.org 0x67C0
    RET ; ahn8_fs_write_large.c:906      RET
.org 0x67C1
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:910      LDI16 RP1,10
.org 0x67C5
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:911      SUB16 RP3,RP1
.org 0x67C7
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:912      LDI16 RP1,0xA000
.org 0x67CB
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:913      CMP16 RP3,RP1
.org 0x67CD
    BHS +3 ; ahn8_fs_write_large.c:914      BHS +3
.org 0x67CF
    JMP 0x7E30 ; ahn8_fs_write_large.c:915      JMP __frame_fault
.org 0x67D2
    CALL 0x463E ; ahn8_fs_write_large.c:919      CALL c_61686E385F66735F6D6F756E74
.org 0x67D5
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:920      STXI16 [RP3+0],RP0
.org 0x67D8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:921      LDXI16 RP0,[RP3+0]
.org 0x67DB
    OR R0,R1 ; ahn8_fs_write_large.c:922      OR R0,R1
.org 0x67DD
    BEQ +6 ; ahn8_fs_write_large.c:923      BEQ L_109
.org 0x67DF
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:925      LDXI16 RP0,[RP3+0]
.org 0x67E2
    JMP 0x6C65 ; ahn8_fs_write_large.c:926      JMP L_105
.org 0x67E5
    CALL 0x5524 ; ahn8_fs_write_large.c:929      CALL c_61686E385F66735F636C6F7365
.org 0x67E8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:931      LDI16 RP0,0x0000
.org 0x67EC
    PUSH16 RP0 ; ahn8_fs_write_large.c:932      PUSH16 RP0
.org 0x67EE
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:933      LDI16 RP0,g_blockbuf_0
.org 0x67F2
    PUSH16 RP0 ; ahn8_fs_write_large.c:934      PUSH16 RP0
.org 0x67F4
    CALL 0x60E6 ; ahn8_fs_write_large.c:935      CALL fn_rd_56
.org 0x67F7
    ADJSP +4 ; ahn8_fs_write_large.c:936      ADJSP +4
.org 0x67F9
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:937      STXI16 [RP3+0],RP0
.org 0x67FC
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:938      LDXI16 RP0,[RP3+0]
.org 0x67FF
    OR R0,R1 ; ahn8_fs_write_large.c:939      OR R0,R1
.org 0x6801
    BEQ +6 ; ahn8_fs_write_large.c:940      BEQ L_111
.org 0x6803
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:942      LDXI16 RP0,[RP3+0]
.org 0x6806
    JMP 0x6C65 ; ahn8_fs_write_large.c:943      JMP L_105
.org 0x6809
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:946      LDI16 RP0,g_blockbuf_0
.org 0x680D
    PUSH16 RP0 ; ahn8_fs_write_large.c:947      PUSH16 RP0
.org 0x680F
    LDI16 RP0,0x01C6 ; ahn8_fs_write_large.c:948      LDI16 RP0,0x01C6
.org 0x6813
    PUSH16 RP0 ; ahn8_fs_write_large.c:949      PUSH16 RP0
.org 0x6815
    CALL 0x6164 ; ahn8_fs_write_large.c:950      CALL fn_w_58
.org 0x6818
    ADJSP +4 ; ahn8_fs_write_large.c:951      ADJSP +4
.org 0x681A
    LDI16 RP1,0x0040 ; ahn8_fs_write_large.c:952      LDI16 RP1,0x0040
.org 0x681E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:953      CMP16 RP0,RP1
.org 0x6820
    BNE +45 ; ahn8_fs_write_large.c:954      BNE L_119
.org 0x6822
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:956      LDI16 RP0,g_blockbuf_0
.org 0x6826
    PUSH16 RP0 ; ahn8_fs_write_large.c:957      PUSH16 RP0
.org 0x6828
    LDI16 RP0,0x01C8 ; ahn8_fs_write_large.c:958      LDI16 RP0,0x01C8
.org 0x682C
    PUSH16 RP0 ; ahn8_fs_write_large.c:959      PUSH16 RP0
.org 0x682E
    CALL 0x6164 ; ahn8_fs_write_large.c:960      CALL fn_w_58
.org 0x6831
    ADJSP +4 ; ahn8_fs_write_large.c:961      ADJSP +4
.org 0x6833
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:962      LDI16 RP1,0x0000
.org 0x6837
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:963      CMP16 RP0,RP1
.org 0x6839
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:964      LDI16 RP0,1
.org 0x683D
    BNE +4 ; ahn8_fs_write_large.c:965      BNE +4
.org 0x683F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:966      LDI16 RP0,0
.org 0x6843
    OR R0,R1 ; ahn8_fs_write_large.c:967      OR R0,R1
.org 0x6845
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:968      LDI16 RP0,0
.org 0x6849
    BEQ +2 ; ahn8_fs_write_large.c:969      BEQ +2
.org 0x684B
    INC16 RP0 ; ahn8_fs_write_large.c:970      INC16 RP0
.org 0x684D
    JR +4 ; ahn8_fs_write_large.c:971      JR L_120
.org 0x684F
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:973      LDI16 RP0,1
.org 0x6853
    OR R0,R1 ; ahn8_fs_write_large.c:975      OR R0,R1
.org 0x6855
    BNE +45 ; ahn8_fs_write_large.c:976      BNE L_117
.org 0x6857
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:979      LDI16 RP0,g_blockbuf_0
.org 0x685B
    PUSH16 RP0 ; ahn8_fs_write_large.c:980      PUSH16 RP0
.org 0x685D
    LDI16 RP0,0x01CA ; ahn8_fs_write_large.c:981      LDI16 RP0,0x01CA
.org 0x6861
    PUSH16 RP0 ; ahn8_fs_write_large.c:982      PUSH16 RP0
.org 0x6863
    CALL 0x6164 ; ahn8_fs_write_large.c:983      CALL fn_w_58
.org 0x6866
    ADJSP +4 ; ahn8_fs_write_large.c:984      ADJSP +4
.org 0x6868
    LDI16 RP1,0x0422 ; ahn8_fs_write_large.c:985      LDI16 RP1,0x0422
.org 0x686C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:986      CMP16 RP0,RP1
.org 0x686E
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:987      LDI16 RP0,1
.org 0x6872
    BNE +4 ; ahn8_fs_write_large.c:988      BNE +4
.org 0x6874
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:989      LDI16 RP0,0
.org 0x6878
    OR R0,R1 ; ahn8_fs_write_large.c:991      OR R0,R1
.org 0x687A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:992      LDI16 RP0,0
.org 0x687E
    BEQ +2 ; ahn8_fs_write_large.c:993      BEQ +2
.org 0x6880
    INC16 RP0 ; ahn8_fs_write_large.c:994      INC16 RP0
.org 0x6882
    JR +4 ; ahn8_fs_write_large.c:995      JR L_118
.org 0x6884
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:997      LDI16 RP0,1
.org 0x6888
    OR R0,R1 ; ahn8_fs_write_large.c:1000      OR R0,R1
.org 0x688A
    BNE +45 ; ahn8_fs_write_large.c:1001      BNE L_115
.org 0x688C
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1003      LDI16 RP0,g_blockbuf_0
.org 0x6890
    PUSH16 RP0 ; ahn8_fs_write_large.c:1004      PUSH16 RP0
.org 0x6892
    LDI16 RP0,0x01CC ; ahn8_fs_write_large.c:1005      LDI16 RP0,0x01CC
.org 0x6896
    PUSH16 RP0 ; ahn8_fs_write_large.c:1006      PUSH16 RP0
.org 0x6898
    CALL 0x6164 ; ahn8_fs_write_large.c:1007      CALL fn_w_58
.org 0x689B
    ADJSP +4 ; ahn8_fs_write_large.c:1008      ADJSP +4
.org 0x689D
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1009      LDI16 RP1,0x0001
.org 0x68A1
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1010      CMP16 RP0,RP1
.org 0x68A3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1011      LDI16 RP0,1
.org 0x68A7
    BNE +4 ; ahn8_fs_write_large.c:1012      BNE +4
.org 0x68A9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1013      LDI16 RP0,0
.org 0x68AD
    OR R0,R1 ; ahn8_fs_write_large.c:1014      OR R0,R1
.org 0x68AF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1015      LDI16 RP0,0
.org 0x68B3
    BEQ +2 ; ahn8_fs_write_large.c:1016      BEQ +2
.org 0x68B5
    INC16 RP0 ; ahn8_fs_write_large.c:1017      INC16 RP0
.org 0x68B7
    JR +4 ; ahn8_fs_write_large.c:1018      JR L_116
.org 0x68B9
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1020      LDI16 RP0,1
.org 0x68BD
    OR R0,R1 ; ahn8_fs_write_large.c:1023      OR R0,R1
.org 0x68BF
    BEQ +7 ; ahn8_fs_write_large.c:1024      BEQ L_113
.org 0x68C1
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1027      LDI16 RP0,0x010A
.org 0x68C5
    JMP 0x6C65 ; ahn8_fs_write_large.c:1028      JMP L_105
.org 0x68C8
    LDI16 RP0,0x0040 ; ahn8_fs_write_large.c:1031      LDI16 RP0,0x0040
.org 0x68CC
    PUSH16 RP0 ; ahn8_fs_write_large.c:1032      PUSH16 RP0
.org 0x68CE
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1033      LDI16 RP0,g_blockbuf_0
.org 0x68D2
    PUSH16 RP0 ; ahn8_fs_write_large.c:1034      PUSH16 RP0
.org 0x68D4
    CALL 0x60E6 ; ahn8_fs_write_large.c:1035      CALL fn_rd_56
.org 0x68D7
    ADJSP +4 ; ahn8_fs_write_large.c:1036      ADJSP +4
.org 0x68D9
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1037      STXI16 [RP3+0],RP0
.org 0x68DC
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1038      LDXI16 RP0,[RP3+0]
.org 0x68DF
    OR R0,R1 ; ahn8_fs_write_large.c:1039      OR R0,R1
.org 0x68E1
    BEQ +6 ; ahn8_fs_write_large.c:1040      BEQ L_121
.org 0x68E3
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1042      LDXI16 RP0,[RP3+0]
.org 0x68E6
    JMP 0x6C65 ; ahn8_fs_write_large.c:1043      JMP L_105
.org 0x68E9
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1046      LDI16 RP0,g_blockbuf_0
.org 0x68ED
    LDI16 RP1,0x000D ; ahn8_fs_write_large.c:1047      LDI16 RP1,0x000D
.org 0x68F1
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1048      ADD16 RP0,RP1
.org 0x68F3
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1049      LDX R0,[RP0]
.org 0x68F5
    LDI R1,0x00 ; ahn8_fs_write_large.c:1050      LDI R1,0
.org 0x68F8
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1051      LDI16 RP1,0x0001
.org 0x68FC
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1052      CMP16 RP0,RP1
.org 0x68FE
    BNE +45 ; ahn8_fs_write_large.c:1053      BNE L_143
.org 0x6900
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1055      LDI16 RP0,g_blockbuf_0
.org 0x6904
    PUSH16 RP0 ; ahn8_fs_write_large.c:1056      PUSH16 RP0
.org 0x6906
    LDI16 RP0,0x000E ; ahn8_fs_write_large.c:1057      LDI16 RP0,0x000E
.org 0x690A
    PUSH16 RP0 ; ahn8_fs_write_large.c:1058      PUSH16 RP0
.org 0x690C
    CALL 0x6164 ; ahn8_fs_write_large.c:1059      CALL fn_w_58
.org 0x690F
    ADJSP +4 ; ahn8_fs_write_large.c:1060      ADJSP +4
.org 0x6911
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:1061      LDI16 RP1,0x0020
.org 0x6915
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1062      CMP16 RP0,RP1
.org 0x6917
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1063      LDI16 RP0,1
.org 0x691B
    BNE +4 ; ahn8_fs_write_large.c:1064      BNE +4
.org 0x691D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1065      LDI16 RP0,0
.org 0x6921
    OR R0,R1 ; ahn8_fs_write_large.c:1066      OR R0,R1
.org 0x6923
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1067      LDI16 RP0,0
.org 0x6927
    BEQ +2 ; ahn8_fs_write_large.c:1068      BEQ +2
.org 0x6929
    INC16 RP0 ; ahn8_fs_write_large.c:1069      INC16 RP0
.org 0x692B
    JR +4 ; ahn8_fs_write_large.c:1070      JR L_144
.org 0x692D
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1072      LDI16 RP0,1
.org 0x6931
    OR R0,R1 ; ahn8_fs_write_large.c:1074      OR R0,R1
.org 0x6933
    BNE +43 ; ahn8_fs_write_large.c:1075      BNE L_141
.org 0x6935
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1077      LDI16 RP0,g_blockbuf_0
.org 0x6939
    LDI16 RP1,0x0010 ; ahn8_fs_write_large.c:1078      LDI16 RP1,0x0010
.org 0x693D
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1079      ADD16 RP0,RP1
.org 0x693F
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1080      LDX R0,[RP0]
.org 0x6941
    LDI R1,0x00 ; ahn8_fs_write_large.c:1081      LDI R1,0
.org 0x6944
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:1082      LDI16 RP1,0x0002
.org 0x6948
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1083      CMP16 RP0,RP1
.org 0x694A
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1084      LDI16 RP0,1
.org 0x694E
    BNE +4 ; ahn8_fs_write_large.c:1085      BNE +4
.org 0x6950
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1086      LDI16 RP0,0
.org 0x6954
    OR R0,R1 ; ahn8_fs_write_large.c:1087      OR R0,R1
.org 0x6956
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1088      LDI16 RP0,0
.org 0x695A
    BEQ +2 ; ahn8_fs_write_large.c:1089      BEQ +2
.org 0x695C
    INC16 RP0 ; ahn8_fs_write_large.c:1090      INC16 RP0
.org 0x695E
    JR +4 ; ahn8_fs_write_large.c:1091      JR L_142
.org 0x6960
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1093      LDI16 RP0,1
.org 0x6964
    OR R0,R1 ; ahn8_fs_write_large.c:1095      OR R0,R1
.org 0x6966
    BNE +45 ; ahn8_fs_write_large.c:1096      BNE L_139
.org 0x6968
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1099      LDI16 RP0,g_blockbuf_0
.org 0x696C
    PUSH16 RP0 ; ahn8_fs_write_large.c:1100      PUSH16 RP0
.org 0x696E
    LDI16 RP0,0x0020 ; ahn8_fs_write_large.c:1101      LDI16 RP0,0x0020
.org 0x6972
    PUSH16 RP0 ; ahn8_fs_write_large.c:1102      PUSH16 RP0
.org 0x6974
    CALL 0x6164 ; ahn8_fs_write_large.c:1103      CALL fn_w_58
.org 0x6977
    ADJSP +4 ; ahn8_fs_write_large.c:1104      ADJSP +4
.org 0x6979
    LDI16 RP1,0x0422 ; ahn8_fs_write_large.c:1105      LDI16 RP1,0x0422
.org 0x697D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1106      CMP16 RP0,RP1
.org 0x697F
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1107      LDI16 RP0,1
.org 0x6983
    BNE +4 ; ahn8_fs_write_large.c:1108      BNE +4
.org 0x6985
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1109      LDI16 RP0,0
.org 0x6989
    OR R0,R1 ; ahn8_fs_write_large.c:1111      OR R0,R1
.org 0x698B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1112      LDI16 RP0,0
.org 0x698F
    BEQ +2 ; ahn8_fs_write_large.c:1113      BEQ +2
.org 0x6991
    INC16 RP0 ; ahn8_fs_write_large.c:1114      INC16 RP0
.org 0x6993
    JR +4 ; ahn8_fs_write_large.c:1115      JR L_140
.org 0x6995
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1117      LDI16 RP0,1
.org 0x6999
    OR R0,R1 ; ahn8_fs_write_large.c:1120      OR R0,R1
.org 0x699B
    BNE +45 ; ahn8_fs_write_large.c:1121      BNE L_137
.org 0x699D
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1123      LDI16 RP0,g_blockbuf_0
.org 0x69A1
    PUSH16 RP0 ; ahn8_fs_write_large.c:1124      PUSH16 RP0
.org 0x69A3
    LDI16 RP0,0x0022 ; ahn8_fs_write_large.c:1125      LDI16 RP0,0x0022
.org 0x69A7
    PUSH16 RP0 ; ahn8_fs_write_large.c:1126      PUSH16 RP0
.org 0x69A9
    CALL 0x6164 ; ahn8_fs_write_large.c:1127      CALL fn_w_58
.org 0x69AC
    ADJSP +4 ; ahn8_fs_write_large.c:1128      ADJSP +4
.org 0x69AE
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1129      LDI16 RP1,0x0001
.org 0x69B2
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1130      CMP16 RP0,RP1
.org 0x69B4
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1131      LDI16 RP0,1
.org 0x69B8
    BNE +4 ; ahn8_fs_write_large.c:1132      BNE +4
.org 0x69BA
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1133      LDI16 RP0,0
.org 0x69BE
    OR R0,R1 ; ahn8_fs_write_large.c:1134      OR R0,R1
.org 0x69C0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1135      LDI16 RP0,0
.org 0x69C4
    BEQ +2 ; ahn8_fs_write_large.c:1136      BEQ +2
.org 0x69C6
    INC16 RP0 ; ahn8_fs_write_large.c:1137      INC16 RP0
.org 0x69C8
    JR +4 ; ahn8_fs_write_large.c:1138      JR L_138
.org 0x69CA
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1140      LDI16 RP0,1
.org 0x69CE
    OR R0,R1 ; ahn8_fs_write_large.c:1142      OR R0,R1
.org 0x69D0
    BNE +45 ; ahn8_fs_write_large.c:1143      BNE L_135
.org 0x69D2
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1146      LDI16 RP0,g_blockbuf_0
.org 0x69D6
    PUSH16 RP0 ; ahn8_fs_write_large.c:1147      PUSH16 RP0
.org 0x69D8
    LDI16 RP0,0x0024 ; ahn8_fs_write_large.c:1148      LDI16 RP0,0x0024
.org 0x69DC
    PUSH16 RP0 ; ahn8_fs_write_large.c:1149      PUSH16 RP0
.org 0x69DE
    CALL 0x6164 ; ahn8_fs_write_large.c:1150      CALL fn_w_58
.org 0x69E1
    ADJSP +4 ; ahn8_fs_write_large.c:1151      ADJSP +4
.org 0x69E3
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:1152      LDI16 RP1,0x0201
.org 0x69E7
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1153      CMP16 RP0,RP1
.org 0x69E9
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1154      LDI16 RP0,1
.org 0x69ED
    BNE +4 ; ahn8_fs_write_large.c:1155      BNE +4
.org 0x69EF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1156      LDI16 RP0,0
.org 0x69F3
    OR R0,R1 ; ahn8_fs_write_large.c:1158      OR R0,R1
.org 0x69F5
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1159      LDI16 RP0,0
.org 0x69F9
    BEQ +2 ; ahn8_fs_write_large.c:1160      BEQ +2
.org 0x69FB
    INC16 RP0 ; ahn8_fs_write_large.c:1161      INC16 RP0
.org 0x69FD
    JR +4 ; ahn8_fs_write_large.c:1162      JR L_136
.org 0x69FF
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1164      LDI16 RP0,1
.org 0x6A03
    OR R0,R1 ; ahn8_fs_write_large.c:1167      OR R0,R1
.org 0x6A05
    BNE +45 ; ahn8_fs_write_large.c:1168      BNE L_133
.org 0x6A07
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1170      LDI16 RP0,g_blockbuf_0
.org 0x6A0B
    PUSH16 RP0 ; ahn8_fs_write_large.c:1171      PUSH16 RP0
.org 0x6A0D
    LDI16 RP0,0x0026 ; ahn8_fs_write_large.c:1172      LDI16 RP0,0x0026
.org 0x6A11
    PUSH16 RP0 ; ahn8_fs_write_large.c:1173      PUSH16 RP0
.org 0x6A13
    CALL 0x6164 ; ahn8_fs_write_large.c:1174      CALL fn_w_58
.org 0x6A16
    ADJSP +4 ; ahn8_fs_write_large.c:1175      ADJSP +4
.org 0x6A18
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:1176      LDI16 RP1,0x0000
.org 0x6A1C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1177      CMP16 RP0,RP1
.org 0x6A1E
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1178      LDI16 RP0,1
.org 0x6A22
    BNE +4 ; ahn8_fs_write_large.c:1179      BNE +4
.org 0x6A24
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1180      LDI16 RP0,0
.org 0x6A28
    OR R0,R1 ; ahn8_fs_write_large.c:1181      OR R0,R1
.org 0x6A2A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1182      LDI16 RP0,0
.org 0x6A2E
    BEQ +2 ; ahn8_fs_write_large.c:1183      BEQ +2
.org 0x6A30
    INC16 RP0 ; ahn8_fs_write_large.c:1184      INC16 RP0
.org 0x6A32
    JR +4 ; ahn8_fs_write_large.c:1185      JR L_134
.org 0x6A34
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1187      LDI16 RP0,1
.org 0x6A38
    OR R0,R1 ; ahn8_fs_write_large.c:1189      OR R0,R1
.org 0x6A3A
    BNE +45 ; ahn8_fs_write_large.c:1190      BNE L_131
.org 0x6A3C
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1193      LDI16 RP0,g_blockbuf_0
.org 0x6A40
    PUSH16 RP0 ; ahn8_fs_write_large.c:1194      PUSH16 RP0
.org 0x6A42
    LDI16 RP0,0x002C ; ahn8_fs_write_large.c:1195      LDI16 RP0,0x002C
.org 0x6A46
    PUSH16 RP0 ; ahn8_fs_write_large.c:1196      PUSH16 RP0
.org 0x6A48
    CALL 0x6164 ; ahn8_fs_write_large.c:1197      CALL fn_w_58
.org 0x6A4B
    ADJSP +4 ; ahn8_fs_write_large.c:1198      ADJSP +4
.org 0x6A4D
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:1199      LDI16 RP1,0x0002
.org 0x6A51
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1200      CMP16 RP0,RP1
.org 0x6A53
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1201      LDI16 RP0,1
.org 0x6A57
    BNE +4 ; ahn8_fs_write_large.c:1202      BNE +4
.org 0x6A59
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1203      LDI16 RP0,0
.org 0x6A5D
    OR R0,R1 ; ahn8_fs_write_large.c:1205      OR R0,R1
.org 0x6A5F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1206      LDI16 RP0,0
.org 0x6A63
    BEQ +2 ; ahn8_fs_write_large.c:1207      BEQ +2
.org 0x6A65
    INC16 RP0 ; ahn8_fs_write_large.c:1208      INC16 RP0
.org 0x6A67
    JR +4 ; ahn8_fs_write_large.c:1209      JR L_132
.org 0x6A69
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1211      LDI16 RP0,1
.org 0x6A6D
    OR R0,R1 ; ahn8_fs_write_large.c:1214      OR R0,R1
.org 0x6A6F
    BNE +45 ; ahn8_fs_write_large.c:1215      BNE L_129
.org 0x6A71
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1217      LDI16 RP0,g_blockbuf_0
.org 0x6A75
    PUSH16 RP0 ; ahn8_fs_write_large.c:1218      PUSH16 RP0
.org 0x6A77
    LDI16 RP0,0x002E ; ahn8_fs_write_large.c:1219      LDI16 RP0,0x002E
.org 0x6A7B
    PUSH16 RP0 ; ahn8_fs_write_large.c:1220      PUSH16 RP0
.org 0x6A7D
    CALL 0x6164 ; ahn8_fs_write_large.c:1221      CALL fn_w_58
.org 0x6A80
    ADJSP +4 ; ahn8_fs_write_large.c:1222      ADJSP +4
.org 0x6A82
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:1223      LDI16 RP1,0x0000
.org 0x6A86
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1224      CMP16 RP0,RP1
.org 0x6A88
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1225      LDI16 RP0,1
.org 0x6A8C
    BNE +4 ; ahn8_fs_write_large.c:1226      BNE +4
.org 0x6A8E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1227      LDI16 RP0,0
.org 0x6A92
    OR R0,R1 ; ahn8_fs_write_large.c:1228      OR R0,R1
.org 0x6A94
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1229      LDI16 RP0,0
.org 0x6A98
    BEQ +2 ; ahn8_fs_write_large.c:1230      BEQ +2
.org 0x6A9A
    INC16 RP0 ; ahn8_fs_write_large.c:1231      INC16 RP0
.org 0x6A9C
    JR +4 ; ahn8_fs_write_large.c:1232      JR L_130
.org 0x6A9E
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1234      LDI16 RP0,1
.org 0x6AA2
    OR R0,R1 ; ahn8_fs_write_large.c:1236      OR R0,R1
.org 0x6AA4
    BNE +45 ; ahn8_fs_write_large.c:1237      BNE L_127
.org 0x6AA6
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1240      LDI16 RP0,g_blockbuf_0
.org 0x6AAA
    PUSH16 RP0 ; ahn8_fs_write_large.c:1241      PUSH16 RP0
.org 0x6AAC
    LDI16 RP0,0x0030 ; ahn8_fs_write_large.c:1242      LDI16 RP0,0x0030
.org 0x6AB0
    PUSH16 RP0 ; ahn8_fs_write_large.c:1243      PUSH16 RP0
.org 0x6AB2
    CALL 0x6164 ; ahn8_fs_write_large.c:1244      CALL fn_w_58
.org 0x6AB5
    ADJSP +4 ; ahn8_fs_write_large.c:1245      ADJSP +4
.org 0x6AB7
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1246      LDI16 RP1,0x0001
.org 0x6ABB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1247      CMP16 RP0,RP1
.org 0x6ABD
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1248      LDI16 RP0,1
.org 0x6AC1
    BNE +4 ; ahn8_fs_write_large.c:1249      BNE +4
.org 0x6AC3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1250      LDI16 RP0,0
.org 0x6AC7
    OR R0,R1 ; ahn8_fs_write_large.c:1252      OR R0,R1
.org 0x6AC9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1253      LDI16 RP0,0
.org 0x6ACD
    BEQ +2 ; ahn8_fs_write_large.c:1254      BEQ +2
.org 0x6ACF
    INC16 RP0 ; ahn8_fs_write_large.c:1255      INC16 RP0
.org 0x6AD1
    JR +4 ; ahn8_fs_write_large.c:1256      JR L_128
.org 0x6AD3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1258      LDI16 RP0,1
.org 0x6AD7
    OR R0,R1 ; ahn8_fs_write_large.c:1261      OR R0,R1
.org 0x6AD9
    BNE +45 ; ahn8_fs_write_large.c:1262      BNE L_125
.org 0x6ADB
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1264      LDI16 RP0,g_blockbuf_0
.org 0x6ADF
    PUSH16 RP0 ; ahn8_fs_write_large.c:1265      PUSH16 RP0
.org 0x6AE1
    LDI16 RP0,0x0032 ; ahn8_fs_write_large.c:1266      LDI16 RP0,0x0032
.org 0x6AE5
    PUSH16 RP0 ; ahn8_fs_write_large.c:1267      PUSH16 RP0
.org 0x6AE7
    CALL 0x6164 ; ahn8_fs_write_large.c:1268      CALL fn_w_58
.org 0x6AEA
    ADJSP +4 ; ahn8_fs_write_large.c:1269      ADJSP +4
.org 0x6AEC
    LDI16 RP1,0x0006 ; ahn8_fs_write_large.c:1270      LDI16 RP1,0x0006
.org 0x6AF0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1271      CMP16 RP0,RP1
.org 0x6AF2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1272      LDI16 RP0,1
.org 0x6AF6
    BNE +4 ; ahn8_fs_write_large.c:1273      BNE +4
.org 0x6AF8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1274      LDI16 RP0,0
.org 0x6AFC
    OR R0,R1 ; ahn8_fs_write_large.c:1275      OR R0,R1
.org 0x6AFE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1276      LDI16 RP0,0
.org 0x6B02
    BEQ +2 ; ahn8_fs_write_large.c:1277      BEQ +2
.org 0x6B04
    INC16 RP0 ; ahn8_fs_write_large.c:1278      INC16 RP0
.org 0x6B06
    JR +4 ; ahn8_fs_write_large.c:1279      JR L_126
.org 0x6B08
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1281      LDI16 RP0,1
.org 0x6B0C
    OR R0,R1 ; ahn8_fs_write_large.c:1284      OR R0,R1
.org 0x6B0E
    BEQ +7 ; ahn8_fs_write_large.c:1285      BEQ L_123
.org 0x6B10
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1288      LDI16 RP0,0x010A
.org 0x6B14
    JMP 0x6C65 ; ahn8_fs_write_large.c:1289      JMP L_105
.org 0x6B17
    LD16 RP0,[0x8F53] ; ahn8_fs_write_large.c:1292      LD16 RP0,[g_parent_1046]
.org 0x6B1B
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:1293      LDI16 RP1,0x0002
.org 0x6B1F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1294      CMP16 RP0,RP1
.org 0x6B21
    BNE +3 ; ahn8_fs_write_large.c:1295      BNE +3
.org 0x6B23
    JMP 0x6C5B ; ahn8_fs_write_large.c:1296      JMP L_145
.org 0x6B26
    LD16 RP0,[0x8F53] ; ahn8_fs_write_large.c:1298      LD16 RP0,[g_parent_1046]
.org 0x6B2A
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:1299      LDI16 RP1,0x0003
.org 0x6B2E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1300      CMP16 RP0,RP1
.org 0x6B30
    BLO +32 ; ahn8_fs_write_large.c:1301      BLO L_150
.org 0x6B32
    LD16 RP0,[0x8F53] ; ahn8_fs_write_large.c:1303      LD16 RP0,[g_parent_1046]
.org 0x6B36
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:1304      LDI16 RP1,0x1000
.org 0x6B3A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1305      CMP16 RP0,RP1
.org 0x6B3C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1306      LDI16 RP0,1
.org 0x6B40
    BHS +4 ; ahn8_fs_write_large.c:1307      BHS +4
.org 0x6B42
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1308      LDI16 RP0,0
.org 0x6B46
    OR R0,R1 ; ahn8_fs_write_large.c:1309      OR R0,R1
.org 0x6B48
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1310      LDI16 RP0,0
.org 0x6B4C
    BEQ +2 ; ahn8_fs_write_large.c:1311      BEQ +2
.org 0x6B4E
    INC16 RP0 ; ahn8_fs_write_large.c:1312      INC16 RP0
.org 0x6B50
    JR +4 ; ahn8_fs_write_large.c:1313      JR L_151
.org 0x6B52
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1315      LDI16 RP0,1
.org 0x6B56
    OR R0,R1 ; ahn8_fs_write_large.c:1317      OR R0,R1
.org 0x6B58
    BEQ +7 ; ahn8_fs_write_large.c:1318      BEQ L_148
.org 0x6B5A
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1320      LDI16 RP0,0x010A
.org 0x6B5E
    JMP 0x6C65 ; ahn8_fs_write_large.c:1321      JMP L_105
.org 0x6B61
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:1324      LDI16 RP0,0x0460
.org 0x6B65
    LD16 RP1,[0x8F53] ; ahn8_fs_write_large.c:1325      LD16 RP1,[g_parent_1046]
.org 0x6B69
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1326      ADD16 RP0,RP1
.org 0x6B6B
    PUSH16 RP0 ; ahn8_fs_write_large.c:1327      PUSH16 RP0
.org 0x6B6D
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1328      LDI16 RP0,g_blockbuf_0
.org 0x6B71
    PUSH16 RP0 ; ahn8_fs_write_large.c:1329      PUSH16 RP0
.org 0x6B73
    CALL 0x60E6 ; ahn8_fs_write_large.c:1330      CALL fn_rd_56
.org 0x6B76
    ADJSP +4 ; ahn8_fs_write_large.c:1331      ADJSP +4
.org 0x6B78
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1332      STXI16 [RP3+0],RP0
.org 0x6B7B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1333      LDXI16 RP0,[RP3+0]
.org 0x6B7E
    OR R0,R1 ; ahn8_fs_write_large.c:1334      OR R0,R1
.org 0x6B80
    BEQ +6 ; ahn8_fs_write_large.c:1335      BEQ L_152
.org 0x6B82
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1337      LDXI16 RP0,[RP3+0]
.org 0x6B85
    JMP 0x6C65 ; ahn8_fs_write_large.c:1338      JMP L_105
.org 0x6B88
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1341      LDI16 RP0,g_blockbuf_0
.org 0x6B8C
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1342      LDX R0,[RP0]
.org 0x6B8E
    LDI R1,0x00 ; ahn8_fs_write_large.c:1343      LDI R1,0
.org 0x6B91
    LDI16 RP1,0x002E ; ahn8_fs_write_large.c:1344      LDI16 RP1,0x002E
.org 0x6B95
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1345      CMP16 RP0,RP1
.org 0x6B97
    BNE +39 ; ahn8_fs_write_large.c:1346      BNE L_162
.org 0x6B99
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1348      LDI16 RP0,g_blockbuf_0
.org 0x6B9D
    INC16 RP0 ; ahn8_fs_write_large.c:1349      INC16 RP0
.org 0x6B9F
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1350      LDX R0,[RP0]
.org 0x6BA1
    LDI R1,0x00 ; ahn8_fs_write_large.c:1351      LDI R1,0
.org 0x6BA4
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:1352      LDI16 RP1,0x0020
.org 0x6BA8
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1353      CMP16 RP0,RP1
.org 0x6BAA
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1354      LDI16 RP0,1
.org 0x6BAE
    BNE +4 ; ahn8_fs_write_large.c:1355      BNE +4
.org 0x6BB0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1356      LDI16 RP0,0
.org 0x6BB4
    OR R0,R1 ; ahn8_fs_write_large.c:1357      OR R0,R1
.org 0x6BB6
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1358      LDI16 RP0,0
.org 0x6BBA
    BEQ +2 ; ahn8_fs_write_large.c:1359      BEQ +2
.org 0x6BBC
    INC16 RP0 ; ahn8_fs_write_large.c:1360      INC16 RP0
.org 0x6BBE
    JR +4 ; ahn8_fs_write_large.c:1361      JR L_163
.org 0x6BC0
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1363      LDI16 RP0,1
.org 0x6BC4
    OR R0,R1 ; ahn8_fs_write_large.c:1365      OR R0,R1
.org 0x6BC6
    BNE +43 ; ahn8_fs_write_large.c:1366      BNE L_160
.org 0x6BC8
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1368      LDI16 RP0,g_blockbuf_0
.org 0x6BCC
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:1369      LDI16 RP1,0x000B
.org 0x6BD0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1370      ADD16 RP0,RP1
.org 0x6BD2
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1371      LDX R0,[RP0]
.org 0x6BD4
    LDI R1,0x00 ; ahn8_fs_write_large.c:1372      LDI R1,0
.org 0x6BD7
    LDI16 RP1,0x0010 ; ahn8_fs_write_large.c:1373      LDI16 RP1,0x0010
.org 0x6BDB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1374      CMP16 RP0,RP1
.org 0x6BDD
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1375      LDI16 RP0,1
.org 0x6BE1
    BNE +4 ; ahn8_fs_write_large.c:1376      BNE +4
.org 0x6BE3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1377      LDI16 RP0,0
.org 0x6BE7
    OR R0,R1 ; ahn8_fs_write_large.c:1378      OR R0,R1
.org 0x6BE9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1379      LDI16 RP0,0
.org 0x6BED
    BEQ +2 ; ahn8_fs_write_large.c:1380      BEQ +2
.org 0x6BEF
    INC16 RP0 ; ahn8_fs_write_large.c:1381      INC16 RP0
.org 0x6BF1
    JR +4 ; ahn8_fs_write_large.c:1382      JR L_161
.org 0x6BF3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1384      LDI16 RP0,1
.org 0x6BF7
    OR R0,R1 ; ahn8_fs_write_large.c:1386      OR R0,R1
.org 0x6BF9
    BNE +29 ; ahn8_fs_write_large.c:1387      BNE L_158
.org 0x6BFB
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1389      LDI16 RP0,g_blockbuf_0
.org 0x6BFF
    PUSH16 RP0 ; ahn8_fs_write_large.c:1390      PUSH16 RP0
.org 0x6C01
    LDI16 RP0,0x0014 ; ahn8_fs_write_large.c:1391      LDI16 RP0,0x0014
.org 0x6C05
    PUSH16 RP0 ; ahn8_fs_write_large.c:1392      PUSH16 RP0
.org 0x6C07
    CALL 0x6164 ; ahn8_fs_write_large.c:1393      CALL fn_w_58
.org 0x6C0A
    ADJSP +4 ; ahn8_fs_write_large.c:1394      ADJSP +4
.org 0x6C0C
    OR R0,R1 ; ahn8_fs_write_large.c:1395      OR R0,R1
.org 0x6C0E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1396      LDI16 RP0,0
.org 0x6C12
    BEQ +2 ; ahn8_fs_write_large.c:1397      BEQ +2
.org 0x6C14
    INC16 RP0 ; ahn8_fs_write_large.c:1398      INC16 RP0
.org 0x6C16
    JR +4 ; ahn8_fs_write_large.c:1399      JR L_159
.org 0x6C18
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1401      LDI16 RP0,1
.org 0x6C1C
    OR R0,R1 ; ahn8_fs_write_large.c:1403      OR R0,R1
.org 0x6C1E
    BNE +45 ; ahn8_fs_write_large.c:1404      BNE L_156
.org 0x6C20
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:1406      LDI16 RP0,g_blockbuf_0
.org 0x6C24
    PUSH16 RP0 ; ahn8_fs_write_large.c:1407      PUSH16 RP0
.org 0x6C26
    LDI16 RP0,0x001A ; ahn8_fs_write_large.c:1408      LDI16 RP0,0x001A
.org 0x6C2A
    PUSH16 RP0 ; ahn8_fs_write_large.c:1409      PUSH16 RP0
.org 0x6C2C
    CALL 0x6164 ; ahn8_fs_write_large.c:1410      CALL fn_w_58
.org 0x6C2F
    ADJSP +4 ; ahn8_fs_write_large.c:1411      ADJSP +4
.org 0x6C31
    LD16 RP1,[0x8F53] ; ahn8_fs_write_large.c:1412      LD16 RP1,[g_parent_1046]
.org 0x6C35
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1413      CMP16 RP0,RP1
.org 0x6C37
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1414      LDI16 RP0,1
.org 0x6C3B
    BNE +4 ; ahn8_fs_write_large.c:1415      BNE +4
.org 0x6C3D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1416      LDI16 RP0,0
.org 0x6C41
    OR R0,R1 ; ahn8_fs_write_large.c:1417      OR R0,R1
.org 0x6C43
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1418      LDI16 RP0,0
.org 0x6C47
    BEQ +2 ; ahn8_fs_write_large.c:1419      BEQ +2
.org 0x6C49
    INC16 RP0 ; ahn8_fs_write_large.c:1420      INC16 RP0
.org 0x6C4B
    JR +4 ; ahn8_fs_write_large.c:1421      JR L_157
.org 0x6C4D
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1423      LDI16 RP0,1
.org 0x6C51
    OR R0,R1 ; ahn8_fs_write_large.c:1425      OR R0,R1
.org 0x6C53
    BEQ +6 ; ahn8_fs_write_large.c:1426      BEQ L_154
.org 0x6C55
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1428      LDI16 RP0,0x010A
.org 0x6C59
    JR +10 ; ahn8_fs_write_large.c:1429      JR L_105
.org 0x6C5B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1434      LDI16 RP0,0x0000
.org 0x6C5F
    JR +4 ; ahn8_fs_write_large.c:1435      JR L_105
.org 0x6C61
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1437      LDI16 RP0,0
.org 0x6C65
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:1439      LDI16 RP1,10
.org 0x6C69
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:1440      ADD16 RP3,RP1
.org 0x6C6B
    RET ; ahn8_fs_write_large.c:1441      RET
.org 0x6C6C
    LDI16 RP1,0x000D ; ahn8_fs_write_large.c:1445      LDI16 RP1,13
.org 0x6C70
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:1446      SUB16 RP3,RP1
.org 0x6C72
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:1447      LDI16 RP1,0xA000
.org 0x6C76
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:1448      CMP16 RP3,RP1
.org 0x6C78
    BHS +3 ; ahn8_fs_write_large.c:1449      BHS +3
.org 0x6C7A
    JMP 0x7E30 ; ahn8_fs_write_large.c:1450      JMP __frame_fault
.org 0x6C7D
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:1451      LDS16 RP0,[SP+4]
.org 0x6C80
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1452      STXI16 [RP3+0],RP0
.org 0x6C83
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:1453      LDS16 RP0,[SP+2]
.org 0x6C86
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:1454      STXI16 [RP3+2],RP0
.org 0x6C89
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1458      LDI16 RP0,0x0000
.org 0x6C8D
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:1459      STXI16 [RP3+6],RP0
.org 0x6C90
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1461      LDI16 RP0,0x0000
.org 0x6C94
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:1462      STXI16 [RP3+8],RP0
.org 0x6C97
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1464      LDI16 RP0,0x0000
.org 0x6C9B
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:1465      STXI16 [RP3+10],RP0
.org 0x6C9E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1469      LDI16 RP0,0x0000
.org 0x6CA2
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:1470      STXI16 [RP3+4],RP0
.org 0x6CA5
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:1472      LDXI16 RP0,[RP3+4]
.org 0x6CA8
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:1473      LDI16 RP1,0x000B
.org 0x6CAC
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1474      CMP16 RP0,RP1
.org 0x6CAE
    BHS +35 ; ahn8_fs_write_large.c:1475      BHS L_175
.org 0x6CB0
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1477      LDXI16 RP0,[RP3+2]
.org 0x6CB3
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:1478      LDXI16 RP1,[RP3+4]
.org 0x6CB6
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1479      ADD16 RP0,RP1
.org 0x6CB8
    PUSH16 RP0 ; ahn8_fs_write_large.c:1480      PUSH16 RP0
.org 0x6CBA
    LDI16 RP0,0x0020 ; ahn8_fs_write_large.c:1481      LDI16 RP0,0x0020
.org 0x6CBE
    LDI R1,0x00 ; ahn8_fs_write_large.c:1482      LDI R1,0
.org 0x6CC1
    POP16 RP1 ; ahn8_fs_write_large.c:1483      POP16 RP1
.org 0x6CC3
    STX [RP1],R0 ; ahn8_fs_write_large.c:1484      STX [RP1],R0
.org 0x6CC5
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:1486      LDXI16 RP0,[RP3+4]
.org 0x6CC8
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1487      MOV16 RP2,RP0
.org 0x6CCA
    INC16 RP0 ; ahn8_fs_write_large.c:1488      INC16 RP0
.org 0x6CCC
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:1489      STXI16 [RP3+4],RP0
.org 0x6CCF
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1490      MOV16 RP0,RP2
.org 0x6CD1
    JR -46 ; ahn8_fs_write_large.c:1491      JR L_173
.org 0x6CD3
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1496      LDXI16 RP0,[RP3+0]
.org 0x6CD6
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1497      LDX R0,[RP0]
.org 0x6CD8
    LDI R1,0x00 ; ahn8_fs_write_large.c:1498      LDI R1,0
.org 0x6CDB
    OR R0,R1 ; ahn8_fs_write_large.c:1499      OR R0,R1
.org 0x6CDD
    BNE +3 ; ahn8_fs_write_large.c:1500      BNE +3
.org 0x6CDF
    JMP 0x6EF7 ; ahn8_fs_write_large.c:1501      JMP L_179
.org 0x6CE2
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1503      LDXI16 RP0,[RP3+0]
.org 0x6CE5
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1504      LDX R0,[RP0]
.org 0x6CE7
    LDI R1,0x00 ; ahn8_fs_write_large.c:1505      LDI R1,0
.org 0x6CEA
    LDI R1,0x00 ; ahn8_fs_write_large.c:1506      LDI R1,0
.org 0x6CED
    LDI R1,0x00 ; ahn8_fs_write_large.c:1507      LDI R1,0
.org 0x6CF0
    STXI [RP3+12],R0 ; ahn8_fs_write_large.c:1508      STXI [RP3+12],R0
.org 0x6CF3
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1509      LDXI16 RP0,[RP3+0]
.org 0x6CF6
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1510      MOV16 RP2,RP0
.org 0x6CF8
    INC16 RP0 ; ahn8_fs_write_large.c:1511      INC16 RP0
.org 0x6CFA
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1512      STXI16 [RP3+0],RP0
.org 0x6CFD
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1513      MOV16 RP0,RP2
.org 0x6CFF
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1515      LDXI R0,[RP3+12]
.org 0x6D02
    LDI R1,0x00 ; ahn8_fs_write_large.c:1516      LDI R1,0
.org 0x6D05
    LDI16 RP1,0x002E ; ahn8_fs_write_large.c:1517      LDI16 RP1,0x002E
.org 0x6D09
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1518      CMP16 RP0,RP1
.org 0x6D0B
    BNE +57 ; ahn8_fs_write_large.c:1519      BNE L_181
.org 0x6D0D
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1521      LDXI16 RP0,[RP3+10]
.org 0x6D10
    OR R0,R1 ; ahn8_fs_write_large.c:1522      OR R0,R1
.org 0x6D12
    BNE +25 ; ahn8_fs_write_large.c:1523      BNE L_186
.org 0x6D14
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1525      LDXI16 RP0,[RP3+6]
.org 0x6D17
    OR R0,R1 ; ahn8_fs_write_large.c:1526      OR R0,R1
.org 0x6D19
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1527      LDI16 RP0,0
.org 0x6D1D
    BNE +2 ; ahn8_fs_write_large.c:1528      BNE +2
.org 0x6D1F
    INC16 RP0 ; ahn8_fs_write_large.c:1529      INC16 RP0
.org 0x6D21
    OR R0,R1 ; ahn8_fs_write_large.c:1530      OR R0,R1
.org 0x6D23
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1531      LDI16 RP0,0
.org 0x6D27
    BEQ +2 ; ahn8_fs_write_large.c:1532      BEQ +2
.org 0x6D29
    INC16 RP0 ; ahn8_fs_write_large.c:1533      INC16 RP0
.org 0x6D2B
    JR +4 ; ahn8_fs_write_large.c:1534      JR L_187
.org 0x6D2D
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1536      LDI16 RP0,1
.org 0x6D31
    OR R0,R1 ; ahn8_fs_write_large.c:1538      OR R0,R1
.org 0x6D33
    BEQ +7 ; ahn8_fs_write_large.c:1539      BEQ L_184
.org 0x6D35
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1541      LDI16 RP0,0x0101
.org 0x6D39
    JMP 0x6F50 ; ahn8_fs_write_large.c:1542      JMP L_164
.org 0x6D3C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1544      LDI16 RP0,0x0001
.org 0x6D40
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:1545      STXI16 [RP3+10],RP0
.org 0x6D43
    JMP 0x6EF4 ; ahn8_fs_write_large.c:1546      JMP L_178
.org 0x6D46
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1550      LDXI R0,[RP3+12]
.org 0x6D49
    LDI R1,0x00 ; ahn8_fs_write_large.c:1551      LDI R1,0
.org 0x6D4C
    LDI16 RP1,0x0061 ; ahn8_fs_write_large.c:1552      LDI16 RP1,0x0061
.org 0x6D50
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1553      CMP16 RP0,RP1
.org 0x6D52
    BLT +34 ; ahn8_fs_write_large.c:1554      BLT L_190
.org 0x6D54
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1556      LDXI R0,[RP3+12]
.org 0x6D57
    LDI R1,0x00 ; ahn8_fs_write_large.c:1557      LDI R1,0
.org 0x6D5A
    LDI16 RP1,0x007A ; ahn8_fs_write_large.c:1558      LDI16 RP1,0x007A
.org 0x6D5E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1559      CMP16 RP0,RP1
.org 0x6D60
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1560      LDI16 RP0,1
.org 0x6D64
    BLE +4 ; ahn8_fs_write_large.c:1561      BLE +4
.org 0x6D66
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1562      LDI16 RP0,0
.org 0x6D6A
    OR R0,R1 ; ahn8_fs_write_large.c:1563      OR R0,R1
.org 0x6D6C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1564      LDI16 RP0,0
.org 0x6D70
    BEQ +2 ; ahn8_fs_write_large.c:1565      BEQ +2
.org 0x6D72
    INC16 RP0 ; ahn8_fs_write_large.c:1566      INC16 RP0
.org 0x6D74
    JR +4 ; ahn8_fs_write_large.c:1567      JR L_191
.org 0x6D76
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1569      LDI16 RP0,0
.org 0x6D7A
    OR R0,R1 ; ahn8_fs_write_large.c:1571      OR R0,R1
.org 0x6D7C
    BEQ +18 ; ahn8_fs_write_large.c:1572      BEQ L_188
.org 0x6D7E
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1574      LDXI R0,[RP3+12]
.org 0x6D81
    LDI R1,0x00 ; ahn8_fs_write_large.c:1575      LDI R1,0
.org 0x6D84
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:1576      LDI16 RP1,0x0020
.org 0x6D88
    SUB16 RP0,RP1 ; ahn8_fs_write_large.c:1577      SUB16 RP0,RP1
.org 0x6D8A
    LDI R1,0x00 ; ahn8_fs_write_large.c:1578      LDI R1,0
.org 0x6D8D
    STXI [RP3+12],R0 ; ahn8_fs_write_large.c:1579      STXI [RP3+12],R0
.org 0x6D90
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1582      LDXI R0,[RP3+12]
.org 0x6D93
    LDI R1,0x00 ; ahn8_fs_write_large.c:1583      LDI R1,0
.org 0x6D96
    LDI16 RP1,0x0041 ; ahn8_fs_write_large.c:1584      LDI16 RP1,0x0041
.org 0x6D9A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1585      CMP16 RP0,RP1
.org 0x6D9C
    BLT +34 ; ahn8_fs_write_large.c:1586      BLT L_200
.org 0x6D9E
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1588      LDXI R0,[RP3+12]
.org 0x6DA1
    LDI R1,0x00 ; ahn8_fs_write_large.c:1589      LDI R1,0
.org 0x6DA4
    LDI16 RP1,0x005A ; ahn8_fs_write_large.c:1590      LDI16 RP1,0x005A
.org 0x6DA8
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1591      CMP16 RP0,RP1
.org 0x6DAA
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1592      LDI16 RP0,1
.org 0x6DAE
    BLE +4 ; ahn8_fs_write_large.c:1593      BLE +4
.org 0x6DB0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1594      LDI16 RP0,0
.org 0x6DB4
    OR R0,R1 ; ahn8_fs_write_large.c:1595      OR R0,R1
.org 0x6DB6
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1596      LDI16 RP0,0
.org 0x6DBA
    BEQ +2 ; ahn8_fs_write_large.c:1597      BEQ +2
.org 0x6DBC
    INC16 RP0 ; ahn8_fs_write_large.c:1598      INC16 RP0
.org 0x6DBE
    JR +4 ; ahn8_fs_write_large.c:1599      JR L_201
.org 0x6DC0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1601      LDI16 RP0,0
.org 0x6DC4
    OR R0,R1 ; ahn8_fs_write_large.c:1603      OR R0,R1
.org 0x6DC6
    BNE +64 ; ahn8_fs_write_large.c:1604      BNE L_198
.org 0x6DC8
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1606      LDXI R0,[RP3+12]
.org 0x6DCB
    LDI R1,0x00 ; ahn8_fs_write_large.c:1607      LDI R1,0
.org 0x6DCE
    LDI16 RP1,0x0030 ; ahn8_fs_write_large.c:1608      LDI16 RP1,0x0030
.org 0x6DD2
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1609      CMP16 RP0,RP1
.org 0x6DD4
    BLT +34 ; ahn8_fs_write_large.c:1610      BLT L_202
.org 0x6DD6
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1612      LDXI R0,[RP3+12]
.org 0x6DD9
    LDI R1,0x00 ; ahn8_fs_write_large.c:1613      LDI R1,0
.org 0x6DDC
    LDI16 RP1,0x0039 ; ahn8_fs_write_large.c:1614      LDI16 RP1,0x0039
.org 0x6DE0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1615      CMP16 RP0,RP1
.org 0x6DE2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1616      LDI16 RP0,1
.org 0x6DE6
    BLE +4 ; ahn8_fs_write_large.c:1617      BLE +4
.org 0x6DE8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1618      LDI16 RP0,0
.org 0x6DEC
    OR R0,R1 ; ahn8_fs_write_large.c:1619      OR R0,R1
.org 0x6DEE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1620      LDI16 RP0,0
.org 0x6DF2
    BEQ +2 ; ahn8_fs_write_large.c:1621      BEQ +2
.org 0x6DF4
    INC16 RP0 ; ahn8_fs_write_large.c:1622      INC16 RP0
.org 0x6DF6
    JR +4 ; ahn8_fs_write_large.c:1623      JR L_203
.org 0x6DF8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1625      LDI16 RP0,0
.org 0x6DFC
    OR R0,R1 ; ahn8_fs_write_large.c:1627      OR R0,R1
.org 0x6DFE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1628      LDI16 RP0,0
.org 0x6E02
    BEQ +2 ; ahn8_fs_write_large.c:1629      BEQ +2
.org 0x6E04
    INC16 RP0 ; ahn8_fs_write_large.c:1630      INC16 RP0
.org 0x6E06
    JR +4 ; ahn8_fs_write_large.c:1631      JR L_199
.org 0x6E08
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1633      LDI16 RP0,1
.org 0x6E0C
    OR R0,R1 ; ahn8_fs_write_large.c:1635      OR R0,R1
.org 0x6E0E
    BNE +34 ; ahn8_fs_write_large.c:1636      BNE L_196
.org 0x6E10
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1638      LDXI R0,[RP3+12]
.org 0x6E13
    LDI R1,0x00 ; ahn8_fs_write_large.c:1639      LDI R1,0
.org 0x6E16
    LDI16 RP1,0x005F ; ahn8_fs_write_large.c:1640      LDI16 RP1,0x005F
.org 0x6E1A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1641      CMP16 RP0,RP1
.org 0x6E1C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1642      LDI16 RP0,1
.org 0x6E20
    BEQ +4 ; ahn8_fs_write_large.c:1643      BEQ +4
.org 0x6E22
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1644      LDI16 RP0,0
.org 0x6E26
    OR R0,R1 ; ahn8_fs_write_large.c:1645      OR R0,R1
.org 0x6E28
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1646      LDI16 RP0,0
.org 0x6E2C
    BEQ +2 ; ahn8_fs_write_large.c:1647      BEQ +2
.org 0x6E2E
    INC16 RP0 ; ahn8_fs_write_large.c:1648      INC16 RP0
.org 0x6E30
    JR +4 ; ahn8_fs_write_large.c:1649      JR L_197
.org 0x6E32
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1651      LDI16 RP0,1
.org 0x6E36
    OR R0,R1 ; ahn8_fs_write_large.c:1653      OR R0,R1
.org 0x6E38
    BNE +34 ; ahn8_fs_write_large.c:1654      BNE L_194
.org 0x6E3A
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1656      LDXI R0,[RP3+12]
.org 0x6E3D
    LDI R1,0x00 ; ahn8_fs_write_large.c:1657      LDI R1,0
.org 0x6E40
    LDI16 RP1,0x002D ; ahn8_fs_write_large.c:1658      LDI16 RP1,0x002D
.org 0x6E44
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1659      CMP16 RP0,RP1
.org 0x6E46
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1660      LDI16 RP0,1
.org 0x6E4A
    BEQ +4 ; ahn8_fs_write_large.c:1661      BEQ +4
.org 0x6E4C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1662      LDI16 RP0,0
.org 0x6E50
    OR R0,R1 ; ahn8_fs_write_large.c:1663      OR R0,R1
.org 0x6E52
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1664      LDI16 RP0,0
.org 0x6E56
    BEQ +2 ; ahn8_fs_write_large.c:1665      BEQ +2
.org 0x6E58
    INC16 RP0 ; ahn8_fs_write_large.c:1666      INC16 RP0
.org 0x6E5A
    JR +4 ; ahn8_fs_write_large.c:1667      JR L_195
.org 0x6E5C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1669      LDI16 RP0,1
.org 0x6E60
    OR R0,R1 ; ahn8_fs_write_large.c:1671      OR R0,R1
.org 0x6E62
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1672      LDI16 RP0,0
.org 0x6E66
    BNE +2 ; ahn8_fs_write_large.c:1673      BNE +2
.org 0x6E68
    INC16 RP0 ; ahn8_fs_write_large.c:1674      INC16 RP0
.org 0x6E6A
    OR R0,R1 ; ahn8_fs_write_large.c:1675      OR R0,R1
.org 0x6E6C
    BEQ +7 ; ahn8_fs_write_large.c:1676      BEQ L_192
.org 0x6E6E
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1678      LDI16 RP0,0x0101
.org 0x6E72
    JMP 0x6F50 ; ahn8_fs_write_large.c:1679      JMP L_164
.org 0x6E75
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1682      LDXI16 RP0,[RP3+10]
.org 0x6E78
    OR R0,R1 ; ahn8_fs_write_large.c:1683      OR R0,R1
.org 0x6E7A
    BEQ +67 ; ahn8_fs_write_large.c:1684      BEQ L_204
.org 0x6E7C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1686      LDXI16 RP0,[RP3+8]
.org 0x6E7F
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:1687      LDI16 RP1,0x0003
.org 0x6E83
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1688      CMP16 RP0,RP1
.org 0x6E85
    BNE +7 ; ahn8_fs_write_large.c:1689      BNE L_207
.org 0x6E87
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1691      LDI16 RP0,0x0101
.org 0x6E8B
    JMP 0x6F50 ; ahn8_fs_write_large.c:1692      JMP L_164
.org 0x6E8E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1694      LDXI16 RP0,[RP3+2]
.org 0x6E91
    PUSH16 RP0 ; ahn8_fs_write_large.c:1695      PUSH16 RP0
.org 0x6E93
    LDI16 RP0,0x0008 ; ahn8_fs_write_large.c:1696      LDI16 RP0,0x0008
.org 0x6E97
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:1697      LDXI16 RP1,[RP3+8]
.org 0x6E9A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1698      ADD16 RP0,RP1
.org 0x6E9C
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:1699      MOV16 RP1,RP0
.org 0x6E9E
    POP16 RP0 ; ahn8_fs_write_large.c:1700      POP16 RP0
.org 0x6EA0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1701      ADD16 RP0,RP1
.org 0x6EA2
    PUSH16 RP0 ; ahn8_fs_write_large.c:1702      PUSH16 RP0
.org 0x6EA4
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1703      LDXI R0,[RP3+12]
.org 0x6EA7
    LDI R1,0x00 ; ahn8_fs_write_large.c:1704      LDI R1,0
.org 0x6EAA
    LDI R1,0x00 ; ahn8_fs_write_large.c:1705      LDI R1,0
.org 0x6EAD
    POP16 RP1 ; ahn8_fs_write_large.c:1706      POP16 RP1
.org 0x6EAF
    STX [RP1],R0 ; ahn8_fs_write_large.c:1707      STX [RP1],R0
.org 0x6EB1
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1708      LDXI16 RP0,[RP3+8]
.org 0x6EB4
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1709      MOV16 RP2,RP0
.org 0x6EB6
    INC16 RP0 ; ahn8_fs_write_large.c:1710      INC16 RP0
.org 0x6EB8
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:1711      STXI16 [RP3+8],RP0
.org 0x6EBB
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1712      MOV16 RP0,RP2
.org 0x6EBD
    JR +53 ; ahn8_fs_write_large.c:1714      JR L_205
.org 0x6EBF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1717      LDXI16 RP0,[RP3+6]
.org 0x6EC2
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:1718      LDI16 RP1,0x0008
.org 0x6EC6
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1719      CMP16 RP0,RP1
.org 0x6EC8
    BNE +7 ; ahn8_fs_write_large.c:1720      BNE L_210
.org 0x6ECA
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1722      LDI16 RP0,0x0101
.org 0x6ECE
    JMP 0x6F50 ; ahn8_fs_write_large.c:1723      JMP L_164
.org 0x6ED1
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1725      LDXI16 RP0,[RP3+2]
.org 0x6ED4
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write_large.c:1726      LDXI16 RP1,[RP3+6]
.org 0x6ED7
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1727      ADD16 RP0,RP1
.org 0x6ED9
    PUSH16 RP0 ; ahn8_fs_write_large.c:1728      PUSH16 RP0
.org 0x6EDB
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1729      LDXI R0,[RP3+12]
.org 0x6EDE
    LDI R1,0x00 ; ahn8_fs_write_large.c:1730      LDI R1,0
.org 0x6EE1
    LDI R1,0x00 ; ahn8_fs_write_large.c:1731      LDI R1,0
.org 0x6EE4
    POP16 RP1 ; ahn8_fs_write_large.c:1732      POP16 RP1
.org 0x6EE6
    STX [RP1],R0 ; ahn8_fs_write_large.c:1733      STX [RP1],R0
.org 0x6EE8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1734      LDXI16 RP0,[RP3+6]
.org 0x6EEB
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1735      MOV16 RP2,RP0
.org 0x6EED
    INC16 RP0 ; ahn8_fs_write_large.c:1736      INC16 RP0
.org 0x6EEF
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:1737      STXI16 [RP3+6],RP0
.org 0x6EF2
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1738      MOV16 RP0,RP2
.org 0x6EF4
    JMP 0x6CD3 ; ahn8_fs_write_large.c:1744      JMP L_177
.org 0x6EF7
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1748      LDXI16 RP0,[RP3+6]
.org 0x6EFA
    OR R0,R1 ; ahn8_fs_write_large.c:1749      OR R0,R1
.org 0x6EFC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1750      LDI16 RP0,0
.org 0x6F00
    BNE +2 ; ahn8_fs_write_large.c:1751      BNE +2
.org 0x6F02
    INC16 RP0 ; ahn8_fs_write_large.c:1752      INC16 RP0
.org 0x6F04
    OR R0,R1 ; ahn8_fs_write_large.c:1753      OR R0,R1
.org 0x6F06
    BNE +48 ; ahn8_fs_write_large.c:1754      BNE L_214
.org 0x6F08
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1756      LDXI16 RP0,[RP3+10]
.org 0x6F0B
    OR R0,R1 ; ahn8_fs_write_large.c:1757      OR R0,R1
.org 0x6F0D
    BEQ +25 ; ahn8_fs_write_large.c:1758      BEQ L_216
.org 0x6F0F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1760      LDXI16 RP0,[RP3+8]
.org 0x6F12
    OR R0,R1 ; ahn8_fs_write_large.c:1761      OR R0,R1
.org 0x6F14
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1762      LDI16 RP0,0
.org 0x6F18
    BNE +2 ; ahn8_fs_write_large.c:1763      BNE +2
.org 0x6F1A
    INC16 RP0 ; ahn8_fs_write_large.c:1764      INC16 RP0
.org 0x6F1C
    OR R0,R1 ; ahn8_fs_write_large.c:1765      OR R0,R1
.org 0x6F1E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1766      LDI16 RP0,0
.org 0x6F22
    BEQ +2 ; ahn8_fs_write_large.c:1767      BEQ +2
.org 0x6F24
    INC16 RP0 ; ahn8_fs_write_large.c:1768      INC16 RP0
.org 0x6F26
    JR +4 ; ahn8_fs_write_large.c:1769      JR L_217
.org 0x6F28
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1771      LDI16 RP0,0
.org 0x6F2C
    OR R0,R1 ; ahn8_fs_write_large.c:1773      OR R0,R1
.org 0x6F2E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1774      LDI16 RP0,0
.org 0x6F32
    BEQ +2 ; ahn8_fs_write_large.c:1775      BEQ +2
.org 0x6F34
    INC16 RP0 ; ahn8_fs_write_large.c:1776      INC16 RP0
.org 0x6F36
    JR +4 ; ahn8_fs_write_large.c:1777      JR L_215
.org 0x6F38
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1779      LDI16 RP0,1
.org 0x6F3C
    OR R0,R1 ; ahn8_fs_write_large.c:1781      OR R0,R1
.org 0x6F3E
    BEQ +6 ; ahn8_fs_write_large.c:1782      BEQ L_212
.org 0x6F40
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1784      LDI16 RP0,0x0101
.org 0x6F44
    JR +10 ; ahn8_fs_write_large.c:1785      JR L_164
.org 0x6F46
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1788      LDI16 RP0,0x0000
.org 0x6F4A
    JR +4 ; ahn8_fs_write_large.c:1789      JR L_164
.org 0x6F4C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1791      LDI16 RP0,0
.org 0x6F50
    LDI16 RP1,0x000D ; ahn8_fs_write_large.c:1793      LDI16 RP1,13
.org 0x6F54
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:1794      ADD16 RP3,RP1
.org 0x6F56
    RET ; ahn8_fs_write_large.c:1795      RET
.org 0x6F57
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:1799      LDI16 RP1,14
.org 0x6F5B
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:1800      SUB16 RP3,RP1
.org 0x6F5D
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:1801      LDI16 RP1,0xA000
.org 0x6F61
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:1802      CMP16 RP3,RP1
.org 0x6F63
    BHS +3 ; ahn8_fs_write_large.c:1803      BHS +3
.org 0x6F65
    JMP 0x7E30 ; ahn8_fs_write_large.c:1804      JMP __frame_fault
.org 0x6F68
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:1805      LDS16 RP0,[SP+2]
.org 0x6F6B
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1806      STXI16 [RP3+0],RP0
.org 0x6F6E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1811      LDI16 RP0,0x0000
.org 0x6F72
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:1812      STXI16 [RP3+6],RP0
.org 0x6F75
    LD16 RP0,[0x8F53] ; ahn8_fs_write_large.c:1814      LD16 RP0,[g_parent_1046]
.org 0x6F79
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:1815      STXI16 [RP3+8],RP0
.org 0x6F7C
    LDI16 RP0,0x0200 ; ahn8_fs_write_large.c:1820      LDI16 RP0,0x0200
.org 0x6F80
    ST16 [0x8F55],RP0 ; ahn8_fs_write_large.c:1821      ST16 [g_slot_1048+0],RP0
.org 0x6F84
    LDI16 RP0,0x0200 ; ahn8_fs_write_large.c:1822      LDI16 RP0,0x0200
.org 0x6F88
    ST16 [0x8F57],RP0 ; ahn8_fs_write_large.c:1823      ST16 [g_free_slot_1050+0],RP0
.org 0x6F8C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1824      LDI16 RP0,0x0000
.org 0x6F90
    ST16 [0x8F59],RP0 ; ahn8_fs_write_large.c:1825      ST16 [g_associated_lfn_1052+0],RP0
.org 0x6F94
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1826      LDI16 RP0,0x0000
.org 0x6F98
    ST16 [0x8F61],RP0 ; ahn8_fs_write_large.c:1827      ST16 [g_dir_count_1060+0],RP0
.org 0x6F9C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1828      LDI16 RP0,0x0000
.org 0x6FA0
    ST16 [0x8F5F],RP0 ; ahn8_fs_write_large.c:1829      ST16 [g_tail_1058+0],RP0
.org 0x6FA4
    LD16 RP0,[0x8F61] ; ahn8_fs_write_large.c:1832      LD16 RP0,[g_dir_count_1060]
.org 0x6FA8
    INC16 RP0 ; ahn8_fs_write_large.c:1833      INC16 RP0
.org 0x6FAA
    ST16 [0x8F61],RP0 ; ahn8_fs_write_large.c:1834      ST16 [g_dir_count_1060+0],RP0
.org 0x6FAE
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:1835      LDI16 RP1,0x0008
.org 0x6FB2
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1836      CMP16 RP0,RP1
.org 0x6FB4
    BLS +7 ; ahn8_fs_write_large.c:1837      BLS L_232
.org 0x6FB6
    LDI16 RP0,0x0104 ; ahn8_fs_write_large.c:1839      LDI16 RP0,0x0104
.org 0x6FBA
    JMP 0x724C ; ahn8_fs_write_large.c:1840      JMP L_218
.org 0x6FBD
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1843      LDXI16 RP0,[RP3+8]
.org 0x6FC0
    PUSH16 RP0 ; ahn8_fs_write_large.c:1844      PUSH16 RP0
.org 0x6FC2
    LDI16 RP0,0x000A ; ahn8_fs_write_large.c:1845      LDI16 RP0,10
.org 0x6FC6
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:1846      ADD16 RP0,RP3
.org 0x6FC8
    PUSH16 RP0 ; ahn8_fs_write_large.c:1847      PUSH16 RP0
.org 0x6FCA
    CALL 0x629B ; ahn8_fs_write_large.c:1848      CALL fn_fat_get_62
.org 0x6FCD
    ADJSP +4 ; ahn8_fs_write_large.c:1849      ADJSP +4
.org 0x6FCF
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:1850      STXI16 [RP3+12],RP0
.org 0x6FD2
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1851      LDXI16 RP0,[RP3+12]
.org 0x6FD5
    OR R0,R1 ; ahn8_fs_write_large.c:1852      OR R0,R1
.org 0x6FD7
    BEQ +6 ; ahn8_fs_write_large.c:1853      BEQ L_234
.org 0x6FD9
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1855      LDXI16 RP0,[RP3+12]
.org 0x6FDC
    JMP 0x724C ; ahn8_fs_write_large.c:1856      JMP L_218
.org 0x6FDF
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1859      LDXI16 RP0,[RP3+10]
.org 0x6FE2
    OR R0,R1 ; ahn8_fs_write_large.c:1860      OR R0,R1
.org 0x6FE4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1861      LDI16 RP0,0
.org 0x6FE8
    BNE +2 ; ahn8_fs_write_large.c:1862      BNE +2
.org 0x6FEA
    INC16 RP0 ; ahn8_fs_write_large.c:1863      INC16 RP0
.org 0x6FEC
    OR R0,R1 ; ahn8_fs_write_large.c:1864      OR R0,R1
.org 0x6FEE
    BNE +30 ; ahn8_fs_write_large.c:1865      BNE L_238
.org 0x6FF0
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1867      LDXI16 RP0,[RP3+10]
.org 0x6FF3
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:1868      LDXI16 RP1,[RP3+8]
.org 0x6FF6
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1869      CMP16 RP0,RP1
.org 0x6FF8
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1870      LDI16 RP0,1
.org 0x6FFC
    BEQ +4 ; ahn8_fs_write_large.c:1871      BEQ +4
.org 0x6FFE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1872      LDI16 RP0,0
.org 0x7002
    OR R0,R1 ; ahn8_fs_write_large.c:1873      OR R0,R1
.org 0x7004
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1874      LDI16 RP0,0
.org 0x7008
    BEQ +2 ; ahn8_fs_write_large.c:1875      BEQ +2
.org 0x700A
    INC16 RP0 ; ahn8_fs_write_large.c:1876      INC16 RP0
.org 0x700C
    JR +4 ; ahn8_fs_write_large.c:1877      JR L_239
.org 0x700E
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1879      LDI16 RP0,1
.org 0x7012
    OR R0,R1 ; ahn8_fs_write_large.c:1881      OR R0,R1
.org 0x7014
    BEQ +7 ; ahn8_fs_write_large.c:1882      BEQ L_236
.org 0x7016
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:1884      LDI16 RP0,0x0102
.org 0x701A
    JMP 0x724C ; ahn8_fs_write_large.c:1885      JMP L_218
.org 0x701D
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:1888      LDI16 RP0,0x0460
.org 0x7021
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:1889      LDXI16 RP1,[RP3+8]
.org 0x7024
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1890      ADD16 RP0,RP1
.org 0x7026
    PUSH16 RP0 ; ahn8_fs_write_large.c:1891      PUSH16 RP0
.org 0x7028
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:1892      LDI16 RP0,g_directory_512
.org 0x702C
    PUSH16 RP0 ; ahn8_fs_write_large.c:1893      PUSH16 RP0
.org 0x702E
    CALL 0x60E6 ; ahn8_fs_write_large.c:1894      CALL fn_rd_56
.org 0x7031
    ADJSP +4 ; ahn8_fs_write_large.c:1895      ADJSP +4
.org 0x7033
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:1896      STXI16 [RP3+12],RP0
.org 0x7036
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1897      LDXI16 RP0,[RP3+12]
.org 0x7039
    OR R0,R1 ; ahn8_fs_write_large.c:1898      OR R0,R1
.org 0x703B
    BEQ +6 ; ahn8_fs_write_large.c:1899      BEQ L_240
.org 0x703D
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1901      LDXI16 RP0,[RP3+12]
.org 0x7040
    JMP 0x724C ; ahn8_fs_write_large.c:1902      JMP L_218
.org 0x7043
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1904      LDXI16 RP0,[RP3+8]
.org 0x7046
    ST16 [0x8F5F],RP0 ; ahn8_fs_write_large.c:1905      ST16 [g_tail_1058+0],RP0
.org 0x704A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1907      LDI16 RP0,0x0000
.org 0x704E
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:1908      STXI16 [RP3+2],RP0
.org 0x7051
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1910      LDXI16 RP0,[RP3+2]
.org 0x7054
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:1911      LDI16 RP1,0x0200
.org 0x7058
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1912      CMP16 RP0,RP1
.org 0x705A
    BLO +3 ; ahn8_fs_write_large.c:1913      BLO +3
.org 0x705C
    JMP 0x721F ; ahn8_fs_write_large.c:1914      JMP L_245
.org 0x705F
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:1916      LDI16 RP0,g_directory_512
.org 0x7063
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:1917      LDXI16 RP1,[RP3+2]
.org 0x7066
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1918      ADD16 RP0,RP1
.org 0x7068
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1919      LDX R0,[RP0]
.org 0x706A
    LDI R1,0x00 ; ahn8_fs_write_large.c:1920      LDI R1,0
.org 0x706D
    OR R0,R1 ; ahn8_fs_write_large.c:1921      OR R0,R1
.org 0x706F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1922      LDI16 RP0,0
.org 0x7073
    BNE +2 ; ahn8_fs_write_large.c:1923      BNE +2
.org 0x7075
    INC16 RP0 ; ahn8_fs_write_large.c:1924      INC16 RP0
.org 0x7077
    OR R0,R1 ; ahn8_fs_write_large.c:1925      OR R0,R1
.org 0x7079
    BNE +3 ; ahn8_fs_write_large.c:1926      BNE +3
.org 0x707B
    JMP 0x710A ; ahn8_fs_write_large.c:1927      JMP L_247
.org 0x707E
    LD16 RP0,[0x8F57] ; ahn8_fs_write_large.c:1929      LD16 RP0,[g_free_slot_1050]
.org 0x7082
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:1930      LDI16 RP1,0x0200
.org 0x7086
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1931      CMP16 RP0,RP1
.org 0x7088
    BNE +25 ; ahn8_fs_write_large.c:1932      BNE L_254
.org 0x708A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1934      LDXI16 RP0,[RP3+6]
.org 0x708D
    OR R0,R1 ; ahn8_fs_write_large.c:1935      OR R0,R1
.org 0x708F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1936      LDI16 RP0,0
.org 0x7093
    BNE +2 ; ahn8_fs_write_large.c:1937      BNE +2
.org 0x7095
    INC16 RP0 ; ahn8_fs_write_large.c:1938      INC16 RP0
.org 0x7097
    OR R0,R1 ; ahn8_fs_write_large.c:1939      OR R0,R1
.org 0x7099
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1940      LDI16 RP0,0
.org 0x709D
    BEQ +2 ; ahn8_fs_write_large.c:1941      BEQ +2
.org 0x709F
    INC16 RP0 ; ahn8_fs_write_large.c:1942      INC16 RP0
.org 0x70A1
    JR +4 ; ahn8_fs_write_large.c:1943      JR L_255
.org 0x70A3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1945      LDI16 RP0,0
.org 0x70A7
    OR R0,R1 ; ahn8_fs_write_large.c:1947      OR R0,R1
.org 0x70A9
    BEQ +58 ; ahn8_fs_write_large.c:1948      BEQ L_252
.org 0x70AB
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1950      LDXI16 RP0,[RP3+2]
.org 0x70AE
    LDI16 RP1,0x01E0 ; ahn8_fs_write_large.c:1951      LDI16 RP1,0x01E0
.org 0x70B2
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1952      CMP16 RP0,RP1
.org 0x70B4
    BLO +31 ; ahn8_fs_write_large.c:1953      BLO L_256
.org 0x70B6
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1955      LDXI16 RP0,[RP3+10]
.org 0x70B9
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:1956      LDI16 RP1,0xFFFF
.org 0x70BD
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1957      CMP16 RP0,RP1
.org 0x70BF
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1958      LDI16 RP0,1
.org 0x70C3
    BEQ +4 ; ahn8_fs_write_large.c:1959      BEQ +4
.org 0x70C5
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1960      LDI16 RP0,0
.org 0x70C9
    OR R0,R1 ; ahn8_fs_write_large.c:1961      OR R0,R1
.org 0x70CB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1962      LDI16 RP0,0
.org 0x70CF
    BEQ +2 ; ahn8_fs_write_large.c:1963      BEQ +2
.org 0x70D1
    INC16 RP0 ; ahn8_fs_write_large.c:1964      INC16 RP0
.org 0x70D3
    JR +4 ; ahn8_fs_write_large.c:1965      JR L_257
.org 0x70D5
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1967      LDI16 RP0,1
.org 0x70D9
    OR R0,R1 ; ahn8_fs_write_large.c:1969      OR R0,R1
.org 0x70DB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1970      LDI16 RP0,0
.org 0x70DF
    BEQ +2 ; ahn8_fs_write_large.c:1971      BEQ +2
.org 0x70E1
    INC16 RP0 ; ahn8_fs_write_large.c:1972      INC16 RP0
.org 0x70E3
    JR +4 ; ahn8_fs_write_large.c:1973      JR L_253
.org 0x70E5
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1975      LDI16 RP0,0
.org 0x70E9
    OR R0,R1 ; ahn8_fs_write_large.c:1977      OR R0,R1
.org 0x70EB
    BEQ +14 ; ahn8_fs_write_large.c:1978      BEQ L_250
.org 0x70ED
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1980      LDXI16 RP0,[RP3+2]
.org 0x70F0
    ST16 [0x8F57],RP0 ; ahn8_fs_write_large.c:1981      ST16 [g_free_slot_1050+0],RP0
.org 0x70F4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1982      LDXI16 RP0,[RP3+8]
.org 0x70F7
    ST16 [0x8F5D],RP0 ; ahn8_fs_write_large.c:1983      ST16 [g_free_cluster_1056+0],RP0
.org 0x70FB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1987      LDI16 RP0,0x0000
.org 0x70FF
    ST16 [0x8F5F],RP0 ; ahn8_fs_write_large.c:1988      ST16 [g_tail_1058+0],RP0
.org 0x7103
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1989      LDI16 RP0,0x0000
.org 0x7107
    JMP 0x724C ; ahn8_fs_write_large.c:1990      JMP L_218
.org 0x710A
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:1994      LDI16 RP0,g_directory_512
.org 0x710E
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:1995      LDXI16 RP1,[RP3+2]
.org 0x7111
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1996      ADD16 RP0,RP1
.org 0x7113
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1997      LDX R0,[RP0]
.org 0x7115
    LDI R1,0x00 ; ahn8_fs_write_large.c:1998      LDI R1,0
.org 0x7118
    LDI16 RP1,0x00E5 ; ahn8_fs_write_large.c:1999      LDI16 RP1,0x00E5
.org 0x711C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2000      CMP16 RP0,RP1
.org 0x711E
    BNE +69 ; ahn8_fs_write_large.c:2001      BNE L_259
.org 0x7120
    LD16 RP0,[0x8F57] ; ahn8_fs_write_large.c:2003      LD16 RP0,[g_free_slot_1050]
.org 0x7124
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2004      LDI16 RP1,0x0200
.org 0x7128
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2005      CMP16 RP0,RP1
.org 0x712A
    BNE +25 ; ahn8_fs_write_large.c:2006      BNE L_264
.org 0x712C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2008      LDXI16 RP0,[RP3+6]
.org 0x712F
    OR R0,R1 ; ahn8_fs_write_large.c:2009      OR R0,R1
.org 0x7131
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2010      LDI16 RP0,0
.org 0x7135
    BNE +2 ; ahn8_fs_write_large.c:2011      BNE +2
.org 0x7137
    INC16 RP0 ; ahn8_fs_write_large.c:2012      INC16 RP0
.org 0x7139
    OR R0,R1 ; ahn8_fs_write_large.c:2013      OR R0,R1
.org 0x713B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2014      LDI16 RP0,0
.org 0x713F
    BEQ +2 ; ahn8_fs_write_large.c:2015      BEQ +2
.org 0x7141
    INC16 RP0 ; ahn8_fs_write_large.c:2016      INC16 RP0
.org 0x7143
    JR +4 ; ahn8_fs_write_large.c:2017      JR L_265
.org 0x7145
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2019      LDI16 RP0,0
.org 0x7149
    OR R0,R1 ; ahn8_fs_write_large.c:2021      OR R0,R1
.org 0x714B
    BEQ +14 ; ahn8_fs_write_large.c:2022      BEQ L_262
.org 0x714D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2024      LDXI16 RP0,[RP3+2]
.org 0x7150
    ST16 [0x8F57],RP0 ; ahn8_fs_write_large.c:2025      ST16 [g_free_slot_1050+0],RP0
.org 0x7154
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2026      LDXI16 RP0,[RP3+8]
.org 0x7157
    ST16 [0x8F5D],RP0 ; ahn8_fs_write_large.c:2027      ST16 [g_free_cluster_1056+0],RP0
.org 0x715B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2030      LDI16 RP0,0x0000
.org 0x715F
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2031      STXI16 [RP3+6],RP0
.org 0x7162
    JMP 0x7210 ; ahn8_fs_write_large.c:2032      JMP L_244
.org 0x7165
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2036      LDI16 RP0,g_directory_512
.org 0x7169
    PUSH16 RP0 ; ahn8_fs_write_large.c:2037      PUSH16 RP0
.org 0x716B
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2038      LDXI16 RP0,[RP3+2]
.org 0x716E
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2039      LDI16 RP1,0x000B
.org 0x7172
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2040      ADD16 RP0,RP1
.org 0x7174
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2041      MOV16 RP1,RP0
.org 0x7176
    POP16 RP0 ; ahn8_fs_write_large.c:2042      POP16 RP0
.org 0x7178
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2043      ADD16 RP0,RP1
.org 0x717A
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2044      LDX R0,[RP0]
.org 0x717C
    LDI R1,0x00 ; ahn8_fs_write_large.c:2045      LDI R1,0
.org 0x717F
    LDI16 RP1,0x000F ; ahn8_fs_write_large.c:2046      LDI16 RP1,0x000F
.org 0x7183
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2047      CMP16 RP0,RP1
.org 0x7185
    BNE +10 ; ahn8_fs_write_large.c:2048      BNE L_267
.org 0x7187
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2050      LDI16 RP0,0x0001
.org 0x718B
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2051      STXI16 [RP3+6],RP0
.org 0x718E
    JMP 0x7210 ; ahn8_fs_write_large.c:2052      JMP L_244
.org 0x7191
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2056      LDI16 RP0,0x0000
.org 0x7195
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2057      STXI16 [RP3+4],RP0
.org 0x7198
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2059      LDXI16 RP0,[RP3+4]
.org 0x719B
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2060      LDI16 RP1,0x000B
.org 0x719F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2061      CMP16 RP0,RP1
.org 0x71A1
    BHS +64 ; ahn8_fs_write_large.c:2062      BHS L_273
.org 0x71A3
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2064      LDI16 RP0,g_directory_512
.org 0x71A7
    PUSH16 RP0 ; ahn8_fs_write_large.c:2065      PUSH16 RP0
.org 0x71A9
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2066      LDXI16 RP0,[RP3+2]
.org 0x71AC
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2067      LDXI16 RP1,[RP3+4]
.org 0x71AF
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2068      ADD16 RP0,RP1
.org 0x71B1
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2069      MOV16 RP1,RP0
.org 0x71B3
    POP16 RP0 ; ahn8_fs_write_large.c:2070      POP16 RP0
.org 0x71B5
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2071      ADD16 RP0,RP1
.org 0x71B7
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2072      LDX R0,[RP0]
.org 0x71B9
    LDI R1,0x00 ; ahn8_fs_write_large.c:2073      LDI R1,0
.org 0x71BC
    PUSH16 RP0 ; ahn8_fs_write_large.c:2074      PUSH16 RP0
.org 0x71BE
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2075      LDXI16 RP0,[RP3+0]
.org 0x71C1
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2076      LDXI16 RP1,[RP3+4]
.org 0x71C4
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2077      ADD16 RP0,RP1
.org 0x71C6
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2078      LDX R0,[RP0]
.org 0x71C8
    LDI R1,0x00 ; ahn8_fs_write_large.c:2079      LDI R1,0
.org 0x71CB
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2080      MOV16 RP1,RP0
.org 0x71CD
    POP16 RP0 ; ahn8_fs_write_large.c:2081      POP16 RP0
.org 0x71CF
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2082      CMP16 RP0,RP1
.org 0x71D1
    BEQ +2 ; ahn8_fs_write_large.c:2083      BEQ L_274
.org 0x71D3
    JR +14 ; ahn8_fs_write_large.c:2085      JR L_273
.org 0x71D5
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2088      LDXI16 RP0,[RP3+4]
.org 0x71D8
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2089      MOV16 RP2,RP0
.org 0x71DA
    INC16 RP0 ; ahn8_fs_write_large.c:2090      INC16 RP0
.org 0x71DC
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2091      STXI16 [RP3+4],RP0
.org 0x71DF
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2092      MOV16 RP0,RP2
.org 0x71E1
    JR -75 ; ahn8_fs_write_large.c:2093      JR L_271
.org 0x71E3
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2097      LDXI16 RP0,[RP3+4]
.org 0x71E6
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2098      LDI16 RP1,0x000B
.org 0x71EA
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2099      CMP16 RP0,RP1
.org 0x71EC
    BNE +27 ; ahn8_fs_write_large.c:2100      BNE L_276
.org 0x71EE
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2102      LDXI16 RP0,[RP3+2]
.org 0x71F1
    ST16 [0x8F55],RP0 ; ahn8_fs_write_large.c:2103      ST16 [g_slot_1048+0],RP0
.org 0x71F5
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2104      LDXI16 RP0,[RP3+8]
.org 0x71F8
    ST16 [0x8F5B],RP0 ; ahn8_fs_write_large.c:2105      ST16 [g_dir_cluster_1054+0],RP0
.org 0x71FC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2106      LDXI16 RP0,[RP3+6]
.org 0x71FF
    ST16 [0x8F59],RP0 ; ahn8_fs_write_large.c:2107      ST16 [g_associated_lfn_1052+0],RP0
.org 0x7203
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2108      LDI16 RP0,0x0000
.org 0x7207
    JR +67 ; ahn8_fs_write_large.c:2109      JR L_218
.org 0x7209
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2113      LDI16 RP0,0x0000
.org 0x720D
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2114      STXI16 [RP3+6],RP0
.org 0x7210
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2118      LDXI16 RP0,[RP3+2]
.org 0x7213
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:2119      LDI16 RP1,0x0020
.org 0x7217
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2120      ADD16 RP0,RP1
.org 0x7219
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2121      STXI16 [RP3+2],RP0
.org 0x721C
    JMP 0x7051 ; ahn8_fs_write_large.c:2122      JMP L_243
.org 0x721F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2126      LDXI16 RP0,[RP3+10]
.org 0x7222
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:2127      LDI16 RP1,0xFFFF
.org 0x7226
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2128      CMP16 RP0,RP1
.org 0x7228
    BNE +21 ; ahn8_fs_write_large.c:2129      BNE L_279
.org 0x722A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2131      LDXI16 RP0,[RP3+6]
.org 0x722D
    OR R0,R1 ; ahn8_fs_write_large.c:2132      OR R0,R1
.org 0x722F
    BEQ +8 ; ahn8_fs_write_large.c:2133      BEQ L_282
.org 0x7231
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2135      LDI16 RP0,0x0000
.org 0x7235
    ST16 [0x8F5F],RP0 ; ahn8_fs_write_large.c:2136      ST16 [g_tail_1058+0],RP0
.org 0x7239
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2138      LDI16 RP0,0x0000
.org 0x723D
    JR +13 ; ahn8_fs_write_large.c:2139      JR L_218
.org 0x723F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2143      LDXI16 RP0,[RP3+10]
.org 0x7242
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2144      STXI16 [RP3+8],RP0
.org 0x7245
    JMP 0x6FA4 ; ahn8_fs_write_large.c:2148      JMP L_228
.org 0x7248
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2152      LDI16 RP0,0
.org 0x724C
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:2154      LDI16 RP1,14
.org 0x7250
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2155      ADD16 RP3,RP1
.org 0x7252
    RET ; ahn8_fs_write_large.c:2156      RET
.org 0x7253
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:2160      LDI16 RP1,8
.org 0x7257
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2161      SUB16 RP3,RP1
.org 0x7259
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2162      LDI16 RP1,0xA000
.org 0x725D
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2163      CMP16 RP3,RP1
.org 0x725F
    BHS +3 ; ahn8_fs_write_large.c:2164      BHS +3
.org 0x7261
    JMP 0x7E30 ; ahn8_fs_write_large.c:2165      JMP __frame_fault
.org 0x7264
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2168      LD16 RP0,[g_slot_1048]
.org 0x7268
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2169      LDI16 RP1,0x0200
.org 0x726C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2170      CMP16 RP0,RP1
.org 0x726E
    BNE +6 ; ahn8_fs_write_large.c:2171      BNE L_287
.org 0x7270
    LDI16 RP0,0x0107 ; ahn8_fs_write_large.c:2173      LDI16 RP0,0x0107
.org 0x7274
    JR +77 ; ahn8_fs_write_large.c:2174      JR L_284
.org 0x7276
    LD16 RP0,[0x8F59] ; ahn8_fs_write_large.c:2177      LD16 RP0,[g_associated_lfn_1052]
.org 0x727A
    OR R0,R1 ; ahn8_fs_write_large.c:2178      OR R0,R1
.org 0x727C
    BNE +45 ; ahn8_fs_write_large.c:2179      BNE L_291
.org 0x727E
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2181      LDI16 RP0,g_directory_512
.org 0x7282
    PUSH16 RP0 ; ahn8_fs_write_large.c:2182      PUSH16 RP0
.org 0x7284
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2183      LD16 RP0,[g_slot_1048]
.org 0x7288
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2184      LDI16 RP1,0x000B
.org 0x728C
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2185      ADD16 RP0,RP1
.org 0x728E
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2186      MOV16 RP1,RP0
.org 0x7290
    POP16 RP0 ; ahn8_fs_write_large.c:2187      POP16 RP0
.org 0x7292
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2188      ADD16 RP0,RP1
.org 0x7294
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2189      LDX R0,[RP0]
.org 0x7296
    LDI R1,0x00 ; ahn8_fs_write_large.c:2190      LDI R1,0
.org 0x7299
    ANDI R0,0x1F ; ahn8_fs_write_large.c:2191      ANDI R0,31
.org 0x729C
    LDI R1,0x00 ; ahn8_fs_write_large.c:2192      LDI R1,0
.org 0x729F
    OR R0,R1 ; ahn8_fs_write_large.c:2193      OR R0,R1
.org 0x72A1
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2194      LDI16 RP0,0
.org 0x72A5
    BEQ +2 ; ahn8_fs_write_large.c:2195      BEQ +2
.org 0x72A7
    INC16 RP0 ; ahn8_fs_write_large.c:2196      INC16 RP0
.org 0x72A9
    JR +4 ; ahn8_fs_write_large.c:2197      JR L_292
.org 0x72AB
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2199      LDI16 RP0,1
.org 0x72AF
    OR R0,R1 ; ahn8_fs_write_large.c:2201      OR R0,R1
.org 0x72B1
    BEQ +6 ; ahn8_fs_write_large.c:2202      BEQ L_289
.org 0x72B3
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2204      LDI16 RP0,0x010A
.org 0x72B7
    JR +10 ; ahn8_fs_write_large.c:2205      JR L_284
.org 0x72B9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2208      LDI16 RP0,0x0000
.org 0x72BD
    JR +4 ; ahn8_fs_write_large.c:2209      JR L_284
.org 0x72BF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2211      LDI16 RP0,0
.org 0x72C3
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:2213      LDI16 RP1,8
.org 0x72C7
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2214      ADD16 RP3,RP1
.org 0x72C9
    RET ; ahn8_fs_write_large.c:2215      RET
.org 0x72CA
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:2219      LDI16 RP1,14
.org 0x72CE
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2220      SUB16 RP3,RP1
.org 0x72D0
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2221      LDI16 RP1,0xA000
.org 0x72D4
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2222      CMP16 RP3,RP1
.org 0x72D6
    BHS +3 ; ahn8_fs_write_large.c:2223      BHS +3
.org 0x72D8
    JMP 0x7E30 ; ahn8_fs_write_large.c:2224      JMP __frame_fault
.org 0x72DB
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:2225      LDS16 RP0,[SP+4]
.org 0x72DE
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2226      STXI16 [RP3+0],RP0
.org 0x72E1
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:2227      LDS16 RP0,[SP+2]
.org 0x72E4
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2228      STXI16 [RP3+2],RP0
.org 0x72E7
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2236      LDXI16 RP0,[RP3+0]
.org 0x72EA
    LDI R2,0x07 ; ahn8_fs_write_large.c:2237      LDI R2,7
.org 0x72ED
    SHR R1 ; ahn8_fs_write_large.c:2239      SHR R1
.org 0x72EF
    RCR R0 ; ahn8_fs_write_large.c:2240      RCR R0
.org 0x72F1
    DEC R2 ; ahn8_fs_write_large.c:2241      DEC R2
.org 0x72F3
    BNE -8 ; ahn8_fs_write_large.c:2242      BNE L_302
.org 0x72F5
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2243      STXI16 [RP3+4],RP0
.org 0x72F8
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2245      LDXI16 RP0,[RP3+4]
.org 0x72FB
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:2246      LDI16 RP1,0x0020
.org 0x72FF
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2247      CMP16 RP0,RP1
.org 0x7301
    BLO +3 ; ahn8_fs_write_large.c:2248      BLO +3
.org 0x7303
    JMP 0x743D ; ahn8_fs_write_large.c:2249      JMP L_305
.org 0x7306
    LDI16 RP0,0x0060 ; ahn8_fs_write_large.c:2251      LDI16 RP0,0x0060
.org 0x730A
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2252      LDXI16 RP1,[RP3+4]
.org 0x730D
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2253      ADD16 RP0,RP1
.org 0x730F
    PUSH16 RP0 ; ahn8_fs_write_large.c:2254      PUSH16 RP0
.org 0x7311
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:2255      LDI16 RP0,g_blockbuf_0
.org 0x7315
    PUSH16 RP0 ; ahn8_fs_write_large.c:2256      PUSH16 RP0
.org 0x7317
    CALL 0x60E6 ; ahn8_fs_write_large.c:2257      CALL fn_rd_56
.org 0x731A
    ADJSP +4 ; ahn8_fs_write_large.c:2258      ADJSP +4
.org 0x731C
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2259      STXI16 [RP3+8],RP0
.org 0x731F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2260      LDXI16 RP0,[RP3+8]
.org 0x7322
    OR R0,R1 ; ahn8_fs_write_large.c:2261      OR R0,R1
.org 0x7324
    BEQ +6 ; ahn8_fs_write_large.c:2262      BEQ L_307
.org 0x7326
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2264      LDXI16 RP0,[RP3+8]
.org 0x7329
    JMP 0x7447 ; ahn8_fs_write_large.c:2265      JMP L_293
.org 0x732C
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2268      LDXI16 RP0,[RP3+4]
.org 0x732F
    PUSH16 RP0 ; ahn8_fs_write_large.c:2269      PUSH16 RP0
.org 0x7331
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2270      LDXI16 RP0,[RP3+0]
.org 0x7334
    LDI R2,0x07 ; ahn8_fs_write_large.c:2271      LDI R2,7
.org 0x7337
    SHR R1 ; ahn8_fs_write_large.c:2273      SHR R1
.org 0x7339
    RCR R0 ; ahn8_fs_write_large.c:2274      RCR R0
.org 0x733B
    DEC R2 ; ahn8_fs_write_large.c:2275      DEC R2
.org 0x733D
    BNE -8 ; ahn8_fs_write_large.c:2276      BNE L_311
.org 0x733F
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2277      MOV16 RP1,RP0
.org 0x7341
    POP16 RP0 ; ahn8_fs_write_large.c:2278      POP16 RP0
.org 0x7343
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2279      CMP16 RP0,RP1
.org 0x7345
    BNE +12 ; ahn8_fs_write_large.c:2280      BNE L_309
.org 0x7347
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2282      LDXI16 RP0,[RP3+0]
.org 0x734A
    PUSH16 RP0 ; ahn8_fs_write_large.c:2283      PUSH16 RP0
.org 0x734C
    CALL 0x6266 ; ahn8_fs_write_large.c:2284      CALL fn_fat_offset_61
.org 0x734F
    ADJSP +2 ; ahn8_fs_write_large.c:2285      ADJSP +2
.org 0x7351
    JR +4 ; ahn8_fs_write_large.c:2286      JR L_310
.org 0x7353
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2288      LDI16 RP0,0x0000
.org 0x7357
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2290      STXI16 [RP3+6],RP0
.org 0x735A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2293      LDXI16 RP0,[RP3+6]
.org 0x735D
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2294      LDI16 RP1,0x0200
.org 0x7361
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2295      CMP16 RP0,RP1
.org 0x7363
    BLO +3 ; ahn8_fs_write_large.c:2296      BLO +3
.org 0x7365
    JMP 0x742E ; ahn8_fs_write_large.c:2297      JMP L_315
.org 0x7368
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:2299      LDI16 RP0,g_blockbuf_0
.org 0x736C
    PUSH16 RP0 ; ahn8_fs_write_large.c:2300      PUSH16 RP0
.org 0x736E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2301      LDXI16 RP0,[RP3+6]
.org 0x7371
    PUSH16 RP0 ; ahn8_fs_write_large.c:2302      PUSH16 RP0
.org 0x7373
    CALL 0x6164 ; ahn8_fs_write_large.c:2303      CALL fn_w_58
.org 0x7376
    ADJSP +4 ; ahn8_fs_write_large.c:2304      ADJSP +4
.org 0x7378
    OR R0,R1 ; ahn8_fs_write_large.c:2305      OR R0,R1
.org 0x737A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2306      LDI16 RP0,0
.org 0x737E
    BNE +2 ; ahn8_fs_write_large.c:2307      BNE +2
.org 0x7380
    INC16 RP0 ; ahn8_fs_write_large.c:2308      INC16 RP0
.org 0x7382
    OR R0,R1 ; ahn8_fs_write_large.c:2309      OR R0,R1
.org 0x7384
    BEQ +45 ; ahn8_fs_write_large.c:2310      BEQ L_319
.org 0x7386
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:2312      LDI16 RP0,g_blockbuf_0
.org 0x738A
    PUSH16 RP0 ; ahn8_fs_write_large.c:2313      PUSH16 RP0
.org 0x738C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2314      LDXI16 RP0,[RP3+6]
.org 0x738F
    INC16 RP0 ; ahn8_fs_write_large.c:2315      INC16 RP0
.org 0x7391
    INC16 RP0 ; ahn8_fs_write_large.c:2316      INC16 RP0
.org 0x7393
    PUSH16 RP0 ; ahn8_fs_write_large.c:2317      PUSH16 RP0
.org 0x7395
    CALL 0x6164 ; ahn8_fs_write_large.c:2318      CALL fn_w_58
.org 0x7398
    ADJSP +4 ; ahn8_fs_write_large.c:2319      ADJSP +4
.org 0x739A
    ANDI R1,0x0F ; ahn8_fs_write_large.c:2320      ANDI R1,15
.org 0x739D
    OR R0,R1 ; ahn8_fs_write_large.c:2321      OR R0,R1
.org 0x739F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2322      LDI16 RP0,0
.org 0x73A3
    BNE +2 ; ahn8_fs_write_large.c:2323      BNE +2
.org 0x73A5
    INC16 RP0 ; ahn8_fs_write_large.c:2324      INC16 RP0
.org 0x73A7
    OR R0,R1 ; ahn8_fs_write_large.c:2325      OR R0,R1
.org 0x73A9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2326      LDI16 RP0,0
.org 0x73AD
    BEQ +2 ; ahn8_fs_write_large.c:2327      BEQ +2
.org 0x73AF
    INC16 RP0 ; ahn8_fs_write_large.c:2328      INC16 RP0
.org 0x73B1
    JR +4 ; ahn8_fs_write_large.c:2329      JR L_320
.org 0x73B3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2331      LDI16 RP0,0
.org 0x73B7
    OR R0,R1 ; ahn8_fs_write_large.c:2333      OR R0,R1
.org 0x73B9
    BEQ +100 ; ahn8_fs_write_large.c:2334      BEQ L_317
.org 0x73BB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2337      LDXI16 RP0,[RP3+4]
.org 0x73BE
    LDI R2,0x07 ; ahn8_fs_write_large.c:2338      LDI R2,7
.org 0x73C1
    SHL R0 ; ahn8_fs_write_large.c:2340      SHL R0
.org 0x73C3
    RCL R1 ; ahn8_fs_write_large.c:2341      RCL R1
.org 0x73C5
    DEC R2 ; ahn8_fs_write_large.c:2342      DEC R2
.org 0x73C7
    BNE -8 ; ahn8_fs_write_large.c:2343      BNE L_322
.org 0x73C9
    PUSH16 RP0 ; ahn8_fs_write_large.c:2344      PUSH16 RP0
.org 0x73CB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2345      LDXI16 RP0,[RP3+6]
.org 0x73CE
    SHR R1 ; ahn8_fs_write_large.c:2346      SHR R1
.org 0x73D0
    RCR R0 ; ahn8_fs_write_large.c:2347      RCR R0
.org 0x73D2
    SHR R1 ; ahn8_fs_write_large.c:2348      SHR R1
.org 0x73D4
    RCR R0 ; ahn8_fs_write_large.c:2349      RCR R0
.org 0x73D6
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2350      MOV16 RP1,RP0
.org 0x73D8
    POP16 RP0 ; ahn8_fs_write_large.c:2351      POP16 RP0
.org 0x73DA
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2352      ADD16 RP0,RP1
.org 0x73DC
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:2353      STXI16 [RP3+12],RP0
.org 0x73DF
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:2354      LDXI16 RP0,[RP3+12]
.org 0x73E2
    PUSH16 RP0 ; ahn8_fs_write_large.c:2355      PUSH16 RP0
.org 0x73E4
    LDI16 RP0,0x000A ; ahn8_fs_write_large.c:2356      LDI16 RP0,10
.org 0x73E8
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2357      ADD16 RP0,RP3
.org 0x73EA
    PUSH16 RP0 ; ahn8_fs_write_large.c:2358      PUSH16 RP0
.org 0x73EC
    CALL 0x629B ; ahn8_fs_write_large.c:2359      CALL fn_fat_get_62
.org 0x73EF
    ADJSP +4 ; ahn8_fs_write_large.c:2360      ADJSP +4
.org 0x73F1
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2361      STXI16 [RP3+8],RP0
.org 0x73F4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2362      LDXI16 RP0,[RP3+8]
.org 0x73F7
    OR R0,R1 ; ahn8_fs_write_large.c:2363      OR R0,R1
.org 0x73F9
    BEQ +5 ; ahn8_fs_write_large.c:2364      BEQ L_323
.org 0x73FB
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2366      LDXI16 RP0,[RP3+8]
.org 0x73FE
    JR +71 ; ahn8_fs_write_large.c:2367      JR L_293
.org 0x7400
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2370      LDXI16 RP0,[RP3+10]
.org 0x7403
    OR R0,R1 ; ahn8_fs_write_large.c:2371      OR R0,R1
.org 0x7405
    BEQ +6 ; ahn8_fs_write_large.c:2372      BEQ L_325
.org 0x7407
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2374      LDI16 RP0,0x0102
.org 0x740B
    JR +58 ; ahn8_fs_write_large.c:2375      JR L_293
.org 0x740D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2378      LDXI16 RP0,[RP3+2]
.org 0x7410
    PUSH16 RP0 ; ahn8_fs_write_large.c:2379      PUSH16 RP0
.org 0x7412
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:2380      LDXI16 RP0,[RP3+12]
.org 0x7415
    POP16 RP1 ; ahn8_fs_write_large.c:2381      POP16 RP1
.org 0x7417
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:2382      STX16 [RP1],RP0
.org 0x7419
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2383      LDI16 RP0,0x0000
.org 0x741D
    JR +40 ; ahn8_fs_write_large.c:2384      JR L_293
.org 0x741F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2390      LDXI16 RP0,[RP3+6]
.org 0x7422
    LDI16 RP1,0x0004 ; ahn8_fs_write_large.c:2391      LDI16 RP1,0x0004
.org 0x7426
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2392      ADD16 RP0,RP1
.org 0x7428
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2393      STXI16 [RP3+6],RP0
.org 0x742B
    JMP 0x735A ; ahn8_fs_write_large.c:2394      JMP L_313
.org 0x742E
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2400      LDXI16 RP0,[RP3+4]
.org 0x7431
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2401      MOV16 RP2,RP0
.org 0x7433
    INC16 RP0 ; ahn8_fs_write_large.c:2402      INC16 RP0
.org 0x7435
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2403      STXI16 [RP3+4],RP0
.org 0x7438
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2404      MOV16 RP0,RP2
.org 0x743A
    JMP 0x72F8 ; ahn8_fs_write_large.c:2405      JMP L_303
.org 0x743D
    LDI16 RP0,0x0109 ; ahn8_fs_write_large.c:2409      LDI16 RP0,0x0109
.org 0x7441
    JR +4 ; ahn8_fs_write_large.c:2410      JR L_293
.org 0x7443
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2412      LDI16 RP0,0
.org 0x7447
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:2414      LDI16 RP1,14
.org 0x744B
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2415      ADD16 RP3,RP1
.org 0x744D
    RET ; ahn8_fs_write_large.c:2416      RET
.org 0x744E
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:2420      LDI16 RP1,12
.org 0x7452
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2421      SUB16 RP3,RP1
.org 0x7454
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2422      LDI16 RP1,0xA000
.org 0x7458
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2423      CMP16 RP3,RP1
.org 0x745A
    BHS +3 ; ahn8_fs_write_large.c:2424      BHS +3
.org 0x745C
    JMP 0x7E30 ; ahn8_fs_write_large.c:2425      JMP __frame_fault
.org 0x745F
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2434      LDI16 RP0,g_directory_512
.org 0x7463
    PUSH16 RP0 ; ahn8_fs_write_large.c:2435      PUSH16 RP0
.org 0x7465
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2436      LD16 RP0,[g_slot_1048]
.org 0x7469
    LDI16 RP1,0x001C ; ahn8_fs_write_large.c:2437      LDI16 RP1,0x001C
.org 0x746D
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2438      ADD16 RP0,RP1
.org 0x746F
    PUSH16 RP0 ; ahn8_fs_write_large.c:2439      PUSH16 RP0
.org 0x7471
    CALL 0x6164 ; ahn8_fs_write_large.c:2440      CALL fn_w_58
.org 0x7474
    ADJSP +4 ; ahn8_fs_write_large.c:2441      ADJSP +4
.org 0x7476
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2442      STXI16 [RP3+0],RP0
.org 0x7479
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2443      LDI16 RP0,g_directory_512
.org 0x747D
    PUSH16 RP0 ; ahn8_fs_write_large.c:2444      PUSH16 RP0
.org 0x747F
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2445      LD16 RP0,[g_slot_1048]
.org 0x7483
    LDI16 RP1,0x001A ; ahn8_fs_write_large.c:2446      LDI16 RP1,0x001A
.org 0x7487
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2447      ADD16 RP0,RP1
.org 0x7489
    PUSH16 RP0 ; ahn8_fs_write_large.c:2448      PUSH16 RP0
.org 0x748B
    CALL 0x6164 ; ahn8_fs_write_large.c:2449      CALL fn_w_58
.org 0x748E
    ADJSP +4 ; ahn8_fs_write_large.c:2450      ADJSP +4
.org 0x7490
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2451      STXI16 [RP3+2],RP0
.org 0x7493
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2453      LDI16 RP0,g_directory_512
.org 0x7497
    PUSH16 RP0 ; ahn8_fs_write_large.c:2454      PUSH16 RP0
.org 0x7499
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2455      LD16 RP0,[g_slot_1048]
.org 0x749D
    LDI16 RP1,0x001E ; ahn8_fs_write_large.c:2456      LDI16 RP1,0x001E
.org 0x74A1
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2457      ADD16 RP0,RP1
.org 0x74A3
    PUSH16 RP0 ; ahn8_fs_write_large.c:2458      PUSH16 RP0
.org 0x74A5
    CALL 0x6164 ; ahn8_fs_write_large.c:2459      CALL fn_w_58
.org 0x74A8
    ADJSP +4 ; ahn8_fs_write_large.c:2460      ADJSP +4
.org 0x74AA
    OR R0,R1 ; ahn8_fs_write_large.c:2461      OR R0,R1
.org 0x74AC
    BNE +35 ; ahn8_fs_write_large.c:2462      BNE L_344
.org 0x74AE
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2464      LDI16 RP0,g_directory_512
.org 0x74B2
    PUSH16 RP0 ; ahn8_fs_write_large.c:2465      PUSH16 RP0
.org 0x74B4
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2466      LD16 RP0,[g_slot_1048]
.org 0x74B8
    LDI16 RP1,0x0014 ; ahn8_fs_write_large.c:2467      LDI16 RP1,0x0014
.org 0x74BC
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2468      ADD16 RP0,RP1
.org 0x74BE
    PUSH16 RP0 ; ahn8_fs_write_large.c:2469      PUSH16 RP0
.org 0x74C0
    CALL 0x6164 ; ahn8_fs_write_large.c:2470      CALL fn_w_58
.org 0x74C3
    ADJSP +4 ; ahn8_fs_write_large.c:2471      ADJSP +4
.org 0x74C5
    OR R0,R1 ; ahn8_fs_write_large.c:2472      OR R0,R1
.org 0x74C7
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2473      LDI16 RP0,0
.org 0x74CB
    BEQ +2 ; ahn8_fs_write_large.c:2474      BEQ +2
.org 0x74CD
    INC16 RP0 ; ahn8_fs_write_large.c:2475      INC16 RP0
.org 0x74CF
    JR +4 ; ahn8_fs_write_large.c:2476      JR L_345
.org 0x74D1
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2478      LDI16 RP0,1
.org 0x74D5
    OR R0,R1 ; ahn8_fs_write_large.c:2480      OR R0,R1
.org 0x74D7
    BNE +31 ; ahn8_fs_write_large.c:2481      BNE L_342
.org 0x74D9
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2483      LDXI16 RP0,[RP3+0]
.org 0x74DC
    LDI16 RP1,0x4000 ; ahn8_fs_write_large.c:2484      LDI16 RP1,0x4000
.org 0x74E0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2485      CMP16 RP0,RP1
.org 0x74E2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2486      LDI16 RP0,1
.org 0x74E6
    BHI +4 ; ahn8_fs_write_large.c:2487      BHI +4
.org 0x74E8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2488      LDI16 RP0,0
.org 0x74EC
    OR R0,R1 ; ahn8_fs_write_large.c:2489      OR R0,R1
.org 0x74EE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2490      LDI16 RP0,0
.org 0x74F2
    BEQ +2 ; ahn8_fs_write_large.c:2491      BEQ +2
.org 0x74F4
    INC16 RP0 ; ahn8_fs_write_large.c:2492      INC16 RP0
.org 0x74F6
    JR +4 ; ahn8_fs_write_large.c:2493      JR L_343
.org 0x74F8
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2495      LDI16 RP0,1
.org 0x74FC
    OR R0,R1 ; ahn8_fs_write_large.c:2497      OR R0,R1
.org 0x74FE
    BNE +48 ; ahn8_fs_write_large.c:2498      BNE L_340
.org 0x7500
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2501      LDXI16 RP0,[RP3+0]
.org 0x7503
    OR R0,R1 ; ahn8_fs_write_large.c:2502      OR R0,R1
.org 0x7505
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2503      LDI16 RP0,0
.org 0x7509
    BNE +2 ; ahn8_fs_write_large.c:2504      BNE +2
.org 0x750B
    INC16 RP0 ; ahn8_fs_write_large.c:2505      INC16 RP0
.org 0x750D
    OR R0,R1 ; ahn8_fs_write_large.c:2506      OR R0,R1
.org 0x750F
    BEQ +15 ; ahn8_fs_write_large.c:2507      BEQ L_346
.org 0x7511
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2509      LDXI16 RP0,[RP3+2]
.org 0x7514
    OR R0,R1 ; ahn8_fs_write_large.c:2510      OR R0,R1
.org 0x7516
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2511      LDI16 RP0,0
.org 0x751A
    BEQ +2 ; ahn8_fs_write_large.c:2512      BEQ +2
.org 0x751C
    INC16 RP0 ; ahn8_fs_write_large.c:2513      INC16 RP0
.org 0x751E
    JR +4 ; ahn8_fs_write_large.c:2514      JR L_347
.org 0x7520
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2516      LDI16 RP0,0
.org 0x7524
    OR R0,R1 ; ahn8_fs_write_large.c:2519      OR R0,R1
.org 0x7526
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2520      LDI16 RP0,0
.org 0x752A
    BEQ +2 ; ahn8_fs_write_large.c:2521      BEQ +2
.org 0x752C
    INC16 RP0 ; ahn8_fs_write_large.c:2522      INC16 RP0
.org 0x752E
    JR +4 ; ahn8_fs_write_large.c:2523      JR L_341
.org 0x7530
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2525      LDI16 RP0,1
.org 0x7534
    OR R0,R1 ; ahn8_fs_write_large.c:2528      OR R0,R1
.org 0x7536
    BNE +81 ; ahn8_fs_write_large.c:2529      BNE L_338
.org 0x7538
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2531      LDXI16 RP0,[RP3+0]
.org 0x753B
    OR R0,R1 ; ahn8_fs_write_large.c:2532      OR R0,R1
.org 0x753D
    BEQ +58 ; ahn8_fs_write_large.c:2533      BEQ L_348
.org 0x753F
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2535      LDXI16 RP0,[RP3+2]
.org 0x7542
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:2536      LDI16 RP1,0x0003
.org 0x7546
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2537      CMP16 RP0,RP1
.org 0x7548
    BLO +31 ; ahn8_fs_write_large.c:2538      BLO L_350
.org 0x754A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2540      LDXI16 RP0,[RP3+2]
.org 0x754D
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:2541      LDI16 RP1,0x1000
.org 0x7551
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2542      CMP16 RP0,RP1
.org 0x7553
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2543      LDI16 RP0,1
.org 0x7557
    BHS +4 ; ahn8_fs_write_large.c:2544      BHS +4
.org 0x7559
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2545      LDI16 RP0,0
.org 0x755D
    OR R0,R1 ; ahn8_fs_write_large.c:2546      OR R0,R1
.org 0x755F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2547      LDI16 RP0,0
.org 0x7563
    BEQ +2 ; ahn8_fs_write_large.c:2548      BEQ +2
.org 0x7565
    INC16 RP0 ; ahn8_fs_write_large.c:2549      INC16 RP0
.org 0x7567
    JR +4 ; ahn8_fs_write_large.c:2550      JR L_351
.org 0x7569
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2552      LDI16 RP0,1
.org 0x756D
    OR R0,R1 ; ahn8_fs_write_large.c:2554      OR R0,R1
.org 0x756F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2555      LDI16 RP0,0
.org 0x7573
    BEQ +2 ; ahn8_fs_write_large.c:2556      BEQ +2
.org 0x7575
    INC16 RP0 ; ahn8_fs_write_large.c:2557      INC16 RP0
.org 0x7577
    JR +4 ; ahn8_fs_write_large.c:2558      JR L_349
.org 0x7579
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2560      LDI16 RP0,0
.org 0x757D
    OR R0,R1 ; ahn8_fs_write_large.c:2562      OR R0,R1
.org 0x757F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2563      LDI16 RP0,0
.org 0x7583
    BEQ +2 ; ahn8_fs_write_large.c:2564      BEQ +2
.org 0x7585
    INC16 RP0 ; ahn8_fs_write_large.c:2565      INC16 RP0
.org 0x7587
    JR +4 ; ahn8_fs_write_large.c:2566      JR L_339
.org 0x7589
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2568      LDI16 RP0,1
.org 0x758D
    OR R0,R1 ; ahn8_fs_write_large.c:2571      OR R0,R1
.org 0x758F
    BEQ +7 ; ahn8_fs_write_large.c:2572      BEQ L_336
.org 0x7591
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2575      LDI16 RP0,0x010A
.org 0x7595
    JMP 0x76AD ; ahn8_fs_write_large.c:2576      JMP L_327
.org 0x7598
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2579      LDXI16 RP0,[RP3+0]
.org 0x759B
    LDI16 RP1,0x01FF ; ahn8_fs_write_large.c:2580      LDI16 RP1,0x01FF
.org 0x759F
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2581      ADD16 RP0,RP1
.org 0x75A1
    MOV R0,R1 ; ahn8_fs_write_large.c:2582      MOV R0,R1
.org 0x75A3
    LDI R1,0x00 ; ahn8_fs_write_large.c:2583      LDI R1,0
.org 0x75A6
    SHR R1 ; ahn8_fs_write_large.c:2584      SHR R1
.org 0x75A8
    RCR R0 ; ahn8_fs_write_large.c:2585      RCR R0
.org 0x75AA
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2586      STXI16 [RP3+4],RP0
.org 0x75AD
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2587      LDXI16 RP0,[RP3+4]
.org 0x75B0
    ST16 [0x8FE3],RP0 ; ahn8_fs_write_large.c:2588      ST16 [g_oldcount_1190+0],RP0
.org 0x75B4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2590      LDI16 RP0,0x0000
.org 0x75B8
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2591      STXI16 [RP3+8],RP0
.org 0x75BB
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2593      LDXI16 RP0,[RP3+8]
.org 0x75BE
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2594      LDXI16 RP1,[RP3+4]
.org 0x75C1
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2595      CMP16 RP0,RP1
.org 0x75C3
    BLO +3 ; ahn8_fs_write_large.c:2596      BLO +3
.org 0x75C5
    JMP 0x76A3 ; ahn8_fs_write_large.c:2597      JMP L_355
.org 0x75C8
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2599      LDXI16 RP0,[RP3+2]
.org 0x75CB
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:2600      LDI16 RP1,0x0003
.org 0x75CF
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2601      CMP16 RP0,RP1
.org 0x75D1
    BLO +31 ; ahn8_fs_write_large.c:2602      BLO L_359
.org 0x75D3
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2604      LDXI16 RP0,[RP3+2]
.org 0x75D6
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:2605      LDI16 RP1,0x1000
.org 0x75DA
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2606      CMP16 RP0,RP1
.org 0x75DC
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2607      LDI16 RP0,1
.org 0x75E0
    BHS +4 ; ahn8_fs_write_large.c:2608      BHS +4
.org 0x75E2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2609      LDI16 RP0,0
.org 0x75E6
    OR R0,R1 ; ahn8_fs_write_large.c:2610      OR R0,R1
.org 0x75E8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2611      LDI16 RP0,0
.org 0x75EC
    BEQ +2 ; ahn8_fs_write_large.c:2612      BEQ +2
.org 0x75EE
    INC16 RP0 ; ahn8_fs_write_large.c:2613      INC16 RP0
.org 0x75F0
    JR +4 ; ahn8_fs_write_large.c:2614      JR L_360
.org 0x75F2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2616      LDI16 RP0,1
.org 0x75F6
    OR R0,R1 ; ahn8_fs_write_large.c:2618      OR R0,R1
.org 0x75F8
    BEQ +7 ; ahn8_fs_write_large.c:2619      BEQ L_357
.org 0x75FA
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2621      LDI16 RP0,0x0102
.org 0x75FE
    JMP 0x76AD ; ahn8_fs_write_large.c:2622      JMP L_327
.org 0x7601
    LDI16 RP0,0x8FA3 ; ahn8_fs_write_large.c:2625      LDI16 RP0,g_oldchain_1126
.org 0x7605
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:2626      LDXI16 RP1,[RP3+8]
.org 0x7608
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:2627      ADD16 RP1,RP1
.org 0x760A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2628      ADD16 RP0,RP1
.org 0x760C
    PUSH16 RP0 ; ahn8_fs_write_large.c:2629      PUSH16 RP0
.org 0x760E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2630      LDXI16 RP0,[RP3+2]
.org 0x7611
    POP16 RP1 ; ahn8_fs_write_large.c:2631      POP16 RP1
.org 0x7613
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:2632      STX16 [RP1],RP0
.org 0x7615
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2633      LDXI16 RP0,[RP3+2]
.org 0x7618
    PUSH16 RP0 ; ahn8_fs_write_large.c:2634      PUSH16 RP0
.org 0x761A
    LDI16 RP0,0x000A ; ahn8_fs_write_large.c:2635      LDI16 RP0,10
.org 0x761E
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2636      ADD16 RP0,RP3
.org 0x7620
    PUSH16 RP0 ; ahn8_fs_write_large.c:2637      PUSH16 RP0
.org 0x7622
    CALL 0x629B ; ahn8_fs_write_large.c:2638      CALL fn_fat_get_62
.org 0x7625
    ADJSP +4 ; ahn8_fs_write_large.c:2639      ADJSP +4
.org 0x7627
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2640      STXI16 [RP3+6],RP0
.org 0x762A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2641      LDXI16 RP0,[RP3+6]
.org 0x762D
    OR R0,R1 ; ahn8_fs_write_large.c:2642      OR R0,R1
.org 0x762F
    BEQ +6 ; ahn8_fs_write_large.c:2643      BEQ L_361
.org 0x7631
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2645      LDXI16 RP0,[RP3+6]
.org 0x7634
    JMP 0x76AD ; ahn8_fs_write_large.c:2646      JMP L_327
.org 0x7637
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2649      LDXI16 RP0,[RP3+8]
.org 0x763A
    INC16 RP0 ; ahn8_fs_write_large.c:2650      INC16 RP0
.org 0x763C
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2651      LDXI16 RP1,[RP3+4]
.org 0x763F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2652      CMP16 RP0,RP1
.org 0x7641
    BNE +19 ; ahn8_fs_write_large.c:2653      BNE L_363
.org 0x7643
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2655      LDXI16 RP0,[RP3+10]
.org 0x7646
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:2656      LDI16 RP1,0xFFFF
.org 0x764A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2657      CMP16 RP0,RP1
.org 0x764C
    BEQ +6 ; ahn8_fs_write_large.c:2658      BEQ L_366
.org 0x764E
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2660      LDI16 RP0,0x0102
.org 0x7652
    JR +89 ; ahn8_fs_write_large.c:2661      JR L_327
.org 0x7654
    JR +56 ; ahn8_fs_write_large.c:2664      JR L_364
.org 0x7656
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2667      LDXI16 RP0,[RP3+10]
.org 0x7659
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:2668      LDI16 RP1,0x0003
.org 0x765D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2669      CMP16 RP0,RP1
.org 0x765F
    BLO +31 ; ahn8_fs_write_large.c:2670      BLO L_370
.org 0x7661
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2672      LDXI16 RP0,[RP3+10]
.org 0x7664
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:2673      LDI16 RP1,0x1000
.org 0x7668
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2674      CMP16 RP0,RP1
.org 0x766A
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2675      LDI16 RP0,1
.org 0x766E
    BHS +4 ; ahn8_fs_write_large.c:2676      BHS +4
.org 0x7670
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2677      LDI16 RP0,0
.org 0x7674
    OR R0,R1 ; ahn8_fs_write_large.c:2678      OR R0,R1
.org 0x7676
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2679      LDI16 RP0,0
.org 0x767A
    BEQ +2 ; ahn8_fs_write_large.c:2680      BEQ +2
.org 0x767C
    INC16 RP0 ; ahn8_fs_write_large.c:2681      INC16 RP0
.org 0x767E
    JR +4 ; ahn8_fs_write_large.c:2682      JR L_371
.org 0x7680
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2684      LDI16 RP0,1
.org 0x7684
    OR R0,R1 ; ahn8_fs_write_large.c:2686      OR R0,R1
.org 0x7686
    BEQ +6 ; ahn8_fs_write_large.c:2687      BEQ L_368
.org 0x7688
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2689      LDI16 RP0,0x0102
.org 0x768C
    JR +31 ; ahn8_fs_write_large.c:2690      JR L_327
.org 0x768E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2694      LDXI16 RP0,[RP3+10]
.org 0x7691
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2695      STXI16 [RP3+2],RP0
.org 0x7694
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2699      LDXI16 RP0,[RP3+8]
.org 0x7697
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2700      MOV16 RP2,RP0
.org 0x7699
    INC16 RP0 ; ahn8_fs_write_large.c:2701      INC16 RP0
.org 0x769B
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2702      STXI16 [RP3+8],RP0
.org 0x769E
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2703      MOV16 RP0,RP2
.org 0x76A0
    JMP 0x75BB ; ahn8_fs_write_large.c:2704      JMP L_353
.org 0x76A3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2708      LDI16 RP0,0x0000
.org 0x76A7
    JR +4 ; ahn8_fs_write_large.c:2709      JR L_327
.org 0x76A9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2711      LDI16 RP0,0
.org 0x76AD
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:2713      LDI16 RP1,12
.org 0x76B1
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2714      ADD16 RP3,RP1
.org 0x76B3
    RET ; ahn8_fs_write_large.c:2715      RET
.org 0x76B4
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:2719      LDI16 RP1,10
.org 0x76B8
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2720      SUB16 RP3,RP1
.org 0x76BA
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2721      LDI16 RP1,0xA000
.org 0x76BE
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2722      CMP16 RP3,RP1
.org 0x76C0
    BHS +3 ; ahn8_fs_write_large.c:2723      BHS +3
.org 0x76C2
    JMP 0x7E30 ; ahn8_fs_write_large.c:2724      JMP __frame_fault
.org 0x76C5
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2729      LDI16 RP0,0x0000
.org 0x76C9
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2730      STXI16 [RP3+0],RP0
.org 0x76CC
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2732      LDXI16 RP0,[RP3+0]
.org 0x76CF
    LD16 RP1,[0x8FE3] ; ahn8_fs_write_large.c:2733      LD16 RP1,[g_oldcount_1190]
.org 0x76D3
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2734      CMP16 RP0,RP1
.org 0x76D5
    BHS +55 ; ahn8_fs_write_large.c:2735      BHS L_380
.org 0x76D7
    LDI16 RP0,0x8FA3 ; ahn8_fs_write_large.c:2737      LDI16 RP0,g_oldchain_1126
.org 0x76DB
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write_large.c:2738      LDXI16 RP1,[RP3+0]
.org 0x76DE
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:2739      ADD16 RP1,RP1
.org 0x76E0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2740      ADD16 RP0,RP1
.org 0x76E2
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:2741      LDX16 RP0,[RP0]
.org 0x76E4
    PUSH16 RP0 ; ahn8_fs_write_large.c:2742      PUSH16 RP0
.org 0x76E6
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2743      LDI16 RP0,0x0000
.org 0x76EA
    PUSH16 RP0 ; ahn8_fs_write_large.c:2744      PUSH16 RP0
.org 0x76EC
    CALL 0x64AB ; ahn8_fs_write_large.c:2745      CALL fn_fat_set_63
.org 0x76EF
    ADJSP +4 ; ahn8_fs_write_large.c:2746      ADJSP +4
.org 0x76F1
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2747      STXI16 [RP3+2],RP0
.org 0x76F4
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2748      LDXI16 RP0,[RP3+2]
.org 0x76F7
    OR R0,R1 ; ahn8_fs_write_large.c:2749      OR R0,R1
.org 0x76F9
    BEQ +5 ; ahn8_fs_write_large.c:2750      BEQ L_382
.org 0x76FB
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2752      LDXI16 RP0,[RP3+2]
.org 0x76FE
    JR +24 ; ahn8_fs_write_large.c:2753      JR L_372
.org 0x7700
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2757      LDXI16 RP0,[RP3+0]
.org 0x7703
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2758      MOV16 RP2,RP0
.org 0x7705
    INC16 RP0 ; ahn8_fs_write_large.c:2759      INC16 RP0
.org 0x7707
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2760      STXI16 [RP3+0],RP0
.org 0x770A
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2761      MOV16 RP0,RP2
.org 0x770C
    JR -66 ; ahn8_fs_write_large.c:2762      JR L_378
.org 0x770E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2765      LDI16 RP0,0x0000
.org 0x7712
    JR +4 ; ahn8_fs_write_large.c:2766      JR L_372
.org 0x7714
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2768      LDI16 RP0,0
.org 0x7718
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:2770      LDI16 RP1,10
.org 0x771C
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2771      ADD16 RP3,RP1
.org 0x771E
    RET ; ahn8_fs_write_large.c:2772      RET
.org 0x771F
    LDI16 RP1,0x0022 ; ahn8_fs_write_large.c:2776      LDI16 RP1,34
.org 0x7723
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2777      SUB16 RP3,RP1
.org 0x7725
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2778      LDI16 RP1,0xA000
.org 0x7729
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2779      CMP16 RP3,RP1
.org 0x772B
    BHS +3 ; ahn8_fs_write_large.c:2780      BHS +3
.org 0x772D
    JMP 0x7E30 ; ahn8_fs_write_large.c:2781      JMP __frame_fault
.org 0x7730
    LDS16 RP0,[SP+6] ; ahn8_fs_write_large.c:2782      LDS16 RP0,[SP+6]
.org 0x7733
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2783      STXI16 [RP3+0],RP0
.org 0x7736
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:2784      LDS16 RP0,[SP+4]
.org 0x7739
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2785      STXI16 [RP3+2],RP0
.org 0x773C
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:2786      LDS16 RP0,[SP+2]
.org 0x773F
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2787      STXI16 [RP3+4],RP0
.org 0x7742
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2795      LDI16 RP0,0x0000
.org 0x7746
    STXI16 [RP3+16],RP0 ; ahn8_fs_write_large.c:2796      STXI16 [RP3+16],RP0
.org 0x7749
    LDI16 RP0,0x0003 ; ahn8_fs_write_large.c:2799      LDI16 RP0,0x0003
.org 0x774D
    STXI16 [RP3+20],RP0 ; ahn8_fs_write_large.c:2800      STXI16 [RP3+20],RP0
.org 0x7750
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2802      LDI16 RP0,0x0000
.org 0x7754
    STXI16 [RP3+22],RP0 ; ahn8_fs_write_large.c:2803      STXI16 [RP3+22],RP0
.org 0x7757
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2811      LDXI16 RP0,[RP3+2]
.org 0x775A
    LDI16 RP1,0x4000 ; ahn8_fs_write_large.c:2812      LDI16 RP1,0x4000
.org 0x775E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2813      CMP16 RP0,RP1
.org 0x7760
    BLS +7 ; ahn8_fs_write_large.c:2814      BLS L_401
.org 0x7762
    LDI16 RP0,0x0104 ; ahn8_fs_write_large.c:2816      LDI16 RP0,0x0104
.org 0x7766
    JMP 0x7DED ; ahn8_fs_write_large.c:2817      JMP L_384
.org 0x7769
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2820      LDXI16 RP0,[RP3+0]
.org 0x776C
    PUSH16 RP0 ; ahn8_fs_write_large.c:2821      PUSH16 RP0
.org 0x776E
    LDI16 RP0,0x8F48 ; ahn8_fs_write_large.c:2822      LDI16 RP0,g_newname_1035
.org 0x7772
    PUSH16 RP0 ; ahn8_fs_write_large.c:2823      PUSH16 RP0
.org 0x7774
    CALL 0x6C6C ; ahn8_fs_write_large.c:2824      CALL fn_name83_66
.org 0x7777
    ADJSP +4 ; ahn8_fs_write_large.c:2825      ADJSP +4
.org 0x7779
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2826      STXI16 [RP3+6],RP0
.org 0x777C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2827      LDXI16 RP0,[RP3+6]
.org 0x777F
    OR R0,R1 ; ahn8_fs_write_large.c:2828      OR R0,R1
.org 0x7781
    BEQ +6 ; ahn8_fs_write_large.c:2829      BEQ L_403
.org 0x7783
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2831      LDXI16 RP0,[RP3+6]
.org 0x7786
    JMP 0x7DED ; ahn8_fs_write_large.c:2832      JMP L_384
.org 0x7789
    CALL 0x67C1 ; ahn8_fs_write_large.c:2835      CALL fn_profile_65
.org 0x778C
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2836      STXI16 [RP3+6],RP0
.org 0x778F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2837      LDXI16 RP0,[RP3+6]
.org 0x7792
    OR R0,R1 ; ahn8_fs_write_large.c:2838      OR R0,R1
.org 0x7794
    BEQ +6 ; ahn8_fs_write_large.c:2839      BEQ L_405
.org 0x7796
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2841      LDXI16 RP0,[RP3+6]
.org 0x7799
    JMP 0x7DED ; ahn8_fs_write_large.c:2842      JMP L_384
.org 0x779C
    LDI16 RP0,0x8F48 ; ahn8_fs_write_large.c:2844      LDI16 RP0,g_newname_1035
.org 0x77A0
    PUSH16 RP0 ; ahn8_fs_write_large.c:2845      PUSH16 RP0
.org 0x77A2
    CALL 0x6F57 ; ahn8_fs_write_large.c:2846      CALL fn_find_67
.org 0x77A5
    ADJSP +2 ; ahn8_fs_write_large.c:2847      ADJSP +2
.org 0x77A7
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2848      STXI16 [RP3+6],RP0
.org 0x77AA
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2849      LDXI16 RP0,[RP3+6]
.org 0x77AD
    OR R0,R1 ; ahn8_fs_write_large.c:2850      OR R0,R1
.org 0x77AF
    BEQ +6 ; ahn8_fs_write_large.c:2851      BEQ L_407
.org 0x77B1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2853      LDXI16 RP0,[RP3+6]
.org 0x77B4
    JMP 0x7DED ; ahn8_fs_write_large.c:2854      JMP L_384
.org 0x77B7
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2857      LDI16 RP0,0x0000
.org 0x77BB
    ST16 [0x8FE3],RP0 ; ahn8_fs_write_large.c:2858      ST16 [g_oldcount_1190+0],RP0
.org 0x77BF
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2860      LD16 RP0,[g_slot_1048]
.org 0x77C3
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2861      LDI16 RP1,0x0200
.org 0x77C7
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2862      CMP16 RP0,RP1
.org 0x77C9
    BEQ +86 ; ahn8_fs_write_large.c:2863      BEQ L_409
.org 0x77CB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2866      LDXI16 RP0,[RP3+4]
.org 0x77CE
    OR R0,R1 ; ahn8_fs_write_large.c:2867      OR R0,R1
.org 0x77D0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2868      LDI16 RP0,0
.org 0x77D4
    BNE +2 ; ahn8_fs_write_large.c:2869      BNE +2
.org 0x77D6
    INC16 RP0 ; ahn8_fs_write_large.c:2870      INC16 RP0
.org 0x77D8
    OR R0,R1 ; ahn8_fs_write_large.c:2871      OR R0,R1
.org 0x77DA
    BEQ +7 ; ahn8_fs_write_large.c:2872      BEQ L_412
.org 0x77DC
    LDI16 RP0,0x0108 ; ahn8_fs_write_large.c:2874      LDI16 RP0,0x0108
.org 0x77E0
    JMP 0x7DED ; ahn8_fs_write_large.c:2875      JMP L_384
.org 0x77E3
    CALL 0x7253 ; ahn8_fs_write_large.c:2878      CALL fn_writable_entry_68
.org 0x77E6
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2879      STXI16 [RP3+6],RP0
.org 0x77E9
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2880      LDXI16 RP0,[RP3+6]
.org 0x77EC
    OR R0,R1 ; ahn8_fs_write_large.c:2881      OR R0,R1
.org 0x77EE
    BEQ +6 ; ahn8_fs_write_large.c:2882      BEQ L_414
.org 0x77F0
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2884      LDXI16 RP0,[RP3+6]
.org 0x77F3
    JMP 0x7DED ; ahn8_fs_write_large.c:2885      JMP L_384
.org 0x77F6
    CALL 0x744E ; ahn8_fs_write_large.c:2887      CALL fn_old_file_70
.org 0x77F9
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2888      STXI16 [RP3+6],RP0
.org 0x77FC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2889      LDXI16 RP0,[RP3+6]
.org 0x77FF
    OR R0,R1 ; ahn8_fs_write_large.c:2890      OR R0,R1
.org 0x7801
    BEQ +6 ; ahn8_fs_write_large.c:2891      BEQ L_416
.org 0x7803
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2893      LDXI16 RP0,[RP3+6]
.org 0x7806
    JMP 0x7DED ; ahn8_fs_write_large.c:2894      JMP L_384
.org 0x7809
    LD16 RP0,[0x8F55] ; ahn8_fs_write_large.c:2897      LD16 RP0,[g_slot_1048]
.org 0x780D
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2898      STXI16 [RP3+8],RP0
.org 0x7810
    LD16 RP0,[0x8F5B] ; ahn8_fs_write_large.c:2899      LD16 RP0,[g_dir_cluster_1054]
.org 0x7814
    STXI16 [RP3+24],RP0 ; ahn8_fs_write_large.c:2900      STXI16 [RP3+24],RP0
.org 0x7817
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2901      LDI16 RP0,0x0000
.org 0x781B
    STXI16 [RP3+18],RP0 ; ahn8_fs_write_large.c:2902      STXI16 [RP3+18],RP0
.org 0x781E
    JMP 0x791F ; ahn8_fs_write_large.c:2904      JMP L_410
.org 0x7821
    LD16 RP0,[0x8F57] ; ahn8_fs_write_large.c:2907      LD16 RP0,[g_free_slot_1050]
.org 0x7825
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2908      STXI16 [RP3+8],RP0
.org 0x7828
    LD16 RP0,[0x8F5D] ; ahn8_fs_write_large.c:2909      LD16 RP0,[g_free_cluster_1056]
.org 0x782C
    STXI16 [RP3+24],RP0 ; ahn8_fs_write_large.c:2910      STXI16 [RP3+24],RP0
.org 0x782F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2912      LDXI16 RP0,[RP3+8]
.org 0x7832
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2913      LDI16 RP1,0x0200
.org 0x7836
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2914      CMP16 RP0,RP1
.org 0x7838
    BEQ +3 ; ahn8_fs_write_large.c:2915      BEQ +3
.org 0x783A
    JMP 0x78DE ; ahn8_fs_write_large.c:2916      JMP L_419
.org 0x783D
    LD16 RP0,[0x8F61] ; ahn8_fs_write_large.c:2918      LD16 RP0,[g_dir_count_1060]
.org 0x7841
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:2919      LDI16 RP1,0x0008
.org 0x7845
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2920      CMP16 RP0,RP1
.org 0x7847
    BLO +7 ; ahn8_fs_write_large.c:2921      BLO L_422
.org 0x7849
    LDI16 RP0,0x0109 ; ahn8_fs_write_large.c:2923      LDI16 RP0,0x0109
.org 0x784D
    JMP 0x7DED ; ahn8_fs_write_large.c:2924      JMP L_384
.org 0x7850
    LD16 RP0,[0x8F5F] ; ahn8_fs_write_large.c:2927      LD16 RP0,[g_tail_1058]
.org 0x7854
    OR R0,R1 ; ahn8_fs_write_large.c:2928      OR R0,R1
.org 0x7856
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2929      LDI16 RP0,0
.org 0x785A
    BNE +2 ; ahn8_fs_write_large.c:2930      BNE +2
.org 0x785C
    INC16 RP0 ; ahn8_fs_write_large.c:2931      INC16 RP0
.org 0x785E
    OR R0,R1 ; ahn8_fs_write_large.c:2932      OR R0,R1
.org 0x7860
    BEQ +7 ; ahn8_fs_write_large.c:2933      BEQ L_424
.org 0x7862
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2935      LDI16 RP0,0x010A
.org 0x7866
    JMP 0x7DED ; ahn8_fs_write_large.c:2936      JMP L_384
.org 0x7869
    LD16 RP0,[0x8F5F] ; ahn8_fs_write_large.c:2939      LD16 RP0,[g_tail_1058]
.org 0x786D
    PUSH16 RP0 ; ahn8_fs_write_large.c:2940      PUSH16 RP0
.org 0x786F
    LDI16 RP0,0x000C ; ahn8_fs_write_large.c:2941      LDI16 RP0,12
.org 0x7873
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2942      ADD16 RP0,RP3
.org 0x7875
    PUSH16 RP0 ; ahn8_fs_write_large.c:2943      PUSH16 RP0
.org 0x7877
    CALL 0x629B ; ahn8_fs_write_large.c:2944      CALL fn_fat_get_62
.org 0x787A
    ADJSP +4 ; ahn8_fs_write_large.c:2945      ADJSP +4
.org 0x787C
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2946      STXI16 [RP3+6],RP0
.org 0x787F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2947      LDXI16 RP0,[RP3+6]
.org 0x7882
    OR R0,R1 ; ahn8_fs_write_large.c:2948      OR R0,R1
.org 0x7884
    BEQ +6 ; ahn8_fs_write_large.c:2949      BEQ L_426
.org 0x7886
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2951      LDXI16 RP0,[RP3+6]
.org 0x7889
    JMP 0x7DED ; ahn8_fs_write_large.c:2952      JMP L_384
.org 0x788C
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:2954      LDXI16 RP0,[RP3+12]
.org 0x788F
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:2955      LDI16 RP1,0xFFFF
.org 0x7893
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2956      CMP16 RP0,RP1
.org 0x7895
    BEQ +7 ; ahn8_fs_write_large.c:2957      BEQ L_428
.org 0x7897
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2959      LDI16 RP0,0x010A
.org 0x789B
    JMP 0x7DED ; ahn8_fs_write_large.c:2960      JMP L_384
.org 0x789E
    LDXI16 RP0,[RP3+20] ; ahn8_fs_write_large.c:2963      LDXI16 RP0,[RP3+20]
.org 0x78A1
    PUSH16 RP0 ; ahn8_fs_write_large.c:2964      PUSH16 RP0
.org 0x78A3
    LDI16 RP0,0x0016 ; ahn8_fs_write_large.c:2965      LDI16 RP0,22
.org 0x78A7
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2966      ADD16 RP0,RP3
.org 0x78A9
    PUSH16 RP0 ; ahn8_fs_write_large.c:2967      PUSH16 RP0
.org 0x78AB
    CALL 0x72CA ; ahn8_fs_write_large.c:2968      CALL fn_alloc_69
.org 0x78AE
    ADJSP +4 ; ahn8_fs_write_large.c:2969      ADJSP +4
.org 0x78B0
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2970      STXI16 [RP3+6],RP0
.org 0x78B3
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2971      LDXI16 RP0,[RP3+6]
.org 0x78B6
    OR R0,R1 ; ahn8_fs_write_large.c:2972      OR R0,R1
.org 0x78B8
    BEQ +6 ; ahn8_fs_write_large.c:2973      BEQ L_430
.org 0x78BA
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2975      LDXI16 RP0,[RP3+6]
.org 0x78BD
    JMP 0x7DED ; ahn8_fs_write_large.c:2976      JMP L_384
.org 0x78C0
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:2978      LDXI16 RP0,[RP3+22]
.org 0x78C3
    INC16 RP0 ; ahn8_fs_write_large.c:2979      INC16 RP0
.org 0x78C5
    STXI16 [RP3+20],RP0 ; ahn8_fs_write_large.c:2980      STXI16 [RP3+20],RP0
.org 0x78C8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2982      LDI16 RP0,0x0000
.org 0x78CC
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2983      STXI16 [RP3+8],RP0
.org 0x78CF
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:2984      LDXI16 RP0,[RP3+22]
.org 0x78D2
    STXI16 [RP3+24],RP0 ; ahn8_fs_write_large.c:2985      STXI16 [RP3+24],RP0
.org 0x78D5
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2986      LDI16 RP0,0x0001
.org 0x78D9
    STXI16 [RP3+18],RP0 ; ahn8_fs_write_large.c:2987      STXI16 [RP3+18],RP0
.org 0x78DC
    JR +65 ; ahn8_fs_write_large.c:2989      JR L_420
.org 0x78DE
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:2992      LDI16 RP0,0x0460
.org 0x78E2
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write_large.c:2993      LDXI16 RP1,[RP3+24]
.org 0x78E5
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2994      ADD16 RP0,RP1
.org 0x78E7
    PUSH16 RP0 ; ahn8_fs_write_large.c:2995      PUSH16 RP0
.org 0x78E9
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:2996      LDI16 RP0,g_directory_512
.org 0x78ED
    PUSH16 RP0 ; ahn8_fs_write_large.c:2997      PUSH16 RP0
.org 0x78EF
    CALL 0x60E6 ; ahn8_fs_write_large.c:2998      CALL fn_rd_56
.org 0x78F2
    ADJSP +4 ; ahn8_fs_write_large.c:2999      ADJSP +4
.org 0x78F4
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3000      STXI16 [RP3+6],RP0
.org 0x78F7
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3001      LDXI16 RP0,[RP3+6]
.org 0x78FA
    OR R0,R1 ; ahn8_fs_write_large.c:3002      OR R0,R1
.org 0x78FC
    BEQ +6 ; ahn8_fs_write_large.c:3003      BEQ L_433
.org 0x78FE
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3005      LDXI16 RP0,[RP3+6]
.org 0x7901
    JMP 0x7DED ; ahn8_fs_write_large.c:3006      JMP L_384
.org 0x7904
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3008      LDI16 RP0,g_directory_512
.org 0x7908
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:3009      LDXI16 RP1,[RP3+8]
.org 0x790B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3010      ADD16 RP0,RP1
.org 0x790D
    LDX R0,[RP0] ; ahn8_fs_write_large.c:3011      LDX R0,[RP0]
.org 0x790F
    LDI R1,0x00 ; ahn8_fs_write_large.c:3012      LDI R1,0
.org 0x7912
    OR R0,R1 ; ahn8_fs_write_large.c:3013      OR R0,R1
.org 0x7914
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3014      LDI16 RP0,0
.org 0x7918
    BNE +2 ; ahn8_fs_write_large.c:3015      BNE +2
.org 0x791A
    INC16 RP0 ; ahn8_fs_write_large.c:3016      INC16 RP0
.org 0x791C
    STXI16 [RP3+18],RP0 ; ahn8_fs_write_large.c:3017      STXI16 [RP3+18],RP0
.org 0x791F
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3023      LDXI16 RP0,[RP3+2]
.org 0x7922
    LDI16 RP1,0x01FF ; ahn8_fs_write_large.c:3024      LDI16 RP1,0x01FF
.org 0x7926
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3025      ADD16 RP0,RP1
.org 0x7928
    MOV R0,R1 ; ahn8_fs_write_large.c:3026      MOV R0,R1
.org 0x792A
    LDI R1,0x00 ; ahn8_fs_write_large.c:3027      LDI R1,0
.org 0x792D
    SHR R1 ; ahn8_fs_write_large.c:3028      SHR R1
.org 0x792F
    RCR R0 ; ahn8_fs_write_large.c:3029      RCR R0
.org 0x7931
    STXI16 [RP3+14],RP0 ; ahn8_fs_write_large.c:3030      STXI16 [RP3+14],RP0
.org 0x7934
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3032      LDI16 RP0,0x0000
.org 0x7938
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3033      STXI16 [RP3+10],RP0
.org 0x793B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3035      LDXI16 RP0,[RP3+10]
.org 0x793E
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3036      LDXI16 RP1,[RP3+14]
.org 0x7941
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3037      CMP16 RP0,RP1
.org 0x7943
    BHS +71 ; ahn8_fs_write_large.c:3038      BHS L_438
.org 0x7945
    LDXI16 RP0,[RP3+20] ; ahn8_fs_write_large.c:3040      LDXI16 RP0,[RP3+20]
.org 0x7948
    PUSH16 RP0 ; ahn8_fs_write_large.c:3041      PUSH16 RP0
.org 0x794A
    LDI16 RP0,0x8F63 ; ahn8_fs_write_large.c:3042      LDI16 RP0,g_newchain_1062
.org 0x794E
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3043      LDXI16 RP1,[RP3+10]
.org 0x7951
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3044      ADD16 RP1,RP1
.org 0x7953
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3045      ADD16 RP0,RP1
.org 0x7955
    PUSH16 RP0 ; ahn8_fs_write_large.c:3046      PUSH16 RP0
.org 0x7957
    CALL 0x72CA ; ahn8_fs_write_large.c:3047      CALL fn_alloc_69
.org 0x795A
    ADJSP +4 ; ahn8_fs_write_large.c:3048      ADJSP +4
.org 0x795C
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3049      STXI16 [RP3+6],RP0
.org 0x795F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3050      LDXI16 RP0,[RP3+6]
.org 0x7962
    OR R0,R1 ; ahn8_fs_write_large.c:3051      OR R0,R1
.org 0x7964
    BEQ +6 ; ahn8_fs_write_large.c:3052      BEQ L_440
.org 0x7966
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3054      LDXI16 RP0,[RP3+6]
.org 0x7969
    JMP 0x7DED ; ahn8_fs_write_large.c:3055      JMP L_384
.org 0x796C
    LDI16 RP0,0x8F63 ; ahn8_fs_write_large.c:3057      LDI16 RP0,g_newchain_1062
.org 0x7970
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3058      LDXI16 RP1,[RP3+10]
.org 0x7973
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3059      ADD16 RP1,RP1
.org 0x7975
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3060      ADD16 RP0,RP1
.org 0x7977
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3061      LDX16 RP0,[RP0]
.org 0x7979
    INC16 RP0 ; ahn8_fs_write_large.c:3062      INC16 RP0
.org 0x797B
    STXI16 [RP3+20],RP0 ; ahn8_fs_write_large.c:3063      STXI16 [RP3+20],RP0
.org 0x797E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3066      LDXI16 RP0,[RP3+10]
.org 0x7981
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3067      MOV16 RP2,RP0
.org 0x7983
    INC16 RP0 ; ahn8_fs_write_large.c:3068      INC16 RP0
.org 0x7985
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3069      STXI16 [RP3+10],RP0
.org 0x7988
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3070      MOV16 RP0,RP2
.org 0x798A
    JR -81 ; ahn8_fs_write_large.c:3071      JR L_436
.org 0x798C
    CALL 0x65DE ; ahn8_fs_write_large.c:3075      CALL fn_unknown_counts_64
.org 0x798F
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3076      STXI16 [RP3+6],RP0
.org 0x7992
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3077      LDXI16 RP0,[RP3+6]
.org 0x7995
    OR R0,R1 ; ahn8_fs_write_large.c:3078      OR R0,R1
.org 0x7997
    BEQ +6 ; ahn8_fs_write_large.c:3079      BEQ L_442
.org 0x7999
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3081      LDXI16 RP0,[RP3+6]
.org 0x799C
    JMP 0x7DED ; ahn8_fs_write_large.c:3082      JMP L_384
.org 0x799F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3085      LDI16 RP0,0x0000
.org 0x79A3
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3086      STXI16 [RP3+10],RP0
.org 0x79A6
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3088      LDXI16 RP0,[RP3+10]
.org 0x79A9
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3089      LDXI16 RP1,[RP3+14]
.org 0x79AC
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3090      CMP16 RP0,RP1
.org 0x79AE
    BLO +3 ; ahn8_fs_write_large.c:3091      BLO +3
.org 0x79B0
    JMP 0x7AE7 ; ahn8_fs_write_large.c:3092      JMP L_447
.org 0x79B3
    CALL 0x0FB2 ; ahn8_fs_write_large.c:3094      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x79B6
    STXI16 [RP3+26],RP0 ; ahn8_fs_write_large.c:3095      STXI16 [RP3+26],RP0
.org 0x79B9
    LDI16 RP0,0x0008 ; ahn8_fs_write_large.c:3096      LDI16 RP0,0x0008
.org 0x79BD
    PUSH16 RP0 ; ahn8_fs_write_large.c:3097      PUSH16 RP0
.org 0x79BF
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3098      LDXI16 RP0,[RP3+10]
.org 0x79C2
    SHR R1 ; ahn8_fs_write_large.c:3099      SHR R1
.org 0x79C4
    RCR R0 ; ahn8_fs_write_large.c:3100      RCR R0
.org 0x79C6
    SHR R1 ; ahn8_fs_write_large.c:3101      SHR R1
.org 0x79C8
    RCR R0 ; ahn8_fs_write_large.c:3102      RCR R0
.org 0x79CA
    SHR R1 ; ahn8_fs_write_large.c:3103      SHR R1
.org 0x79CC
    RCR R0 ; ahn8_fs_write_large.c:3104      RCR R0
.org 0x79CE
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3105      MOV16 RP1,RP0
.org 0x79D0
    POP16 RP0 ; ahn8_fs_write_large.c:3106      POP16 RP0
.org 0x79D2
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3107      ADD16 RP0,RP1
.org 0x79D4
    STXI16 [RP3+28],RP0 ; ahn8_fs_write_large.c:3108      STXI16 [RP3+28],RP0
.org 0x79D7
    LDXI16 RP0,[RP3+28] ; ahn8_fs_write_large.c:3110      LDXI16 RP0,[RP3+28]
.org 0x79DA
    PUSH16 RP0 ; ahn8_fs_write_large.c:3111      PUSH16 RP0
.org 0x79DC
    CALL 0x0F8E ; ahn8_fs_write_large.c:3112      CALL c_61686E385F62616E6B5F73656C656374
.org 0x79DF
    ADJSP +2 ; ahn8_fs_write_large.c:3113      ADJSP +2
.org 0x79E1
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3114      STXI16 [RP3+6],RP0
.org 0x79E4
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3115      LDXI16 RP0,[RP3+6]
.org 0x79E7
    OR R0,R1 ; ahn8_fs_write_large.c:3116      OR R0,R1
.org 0x79E9
    BEQ +6 ; ahn8_fs_write_large.c:3117      BEQ L_449
.org 0x79EB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3119      LDXI16 RP0,[RP3+6]
.org 0x79EE
    JMP 0x7DED ; ahn8_fs_write_large.c:3120      JMP L_384
.org 0x79F1
    LDI16 RP0,0xE000 ; ahn8_fs_write_large.c:3123      LDI16 RP0,0xE000
.org 0x79F5
    PUSH16 RP0 ; ahn8_fs_write_large.c:3124      PUSH16 RP0
.org 0x79F7
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3125      LDXI16 RP0,[RP3+10]
.org 0x79FA
    ANDI R0,0x07 ; ahn8_fs_write_large.c:3126      ANDI R0,7
.org 0x79FD
    LDI R1,0x00 ; ahn8_fs_write_large.c:3127      LDI R1,0
.org 0x7A00
    MOV R1,R0 ; ahn8_fs_write_large.c:3128      MOV R1,R0
.org 0x7A02
    LDI R0,0x00 ; ahn8_fs_write_large.c:3129      LDI R0,0
.org 0x7A05
    SHL R0 ; ahn8_fs_write_large.c:3130      SHL R0
.org 0x7A07
    RCL R1 ; ahn8_fs_write_large.c:3131      RCL R1
.org 0x7A09
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3132      MOV16 RP1,RP0
.org 0x7A0B
    POP16 RP0 ; ahn8_fs_write_large.c:3133      POP16 RP0
.org 0x7A0D
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3134      ADD16 RP0,RP1
.org 0x7A0F
    STXI16 [RP3+32],RP0 ; ahn8_fs_write_large.c:3135      STXI16 [RP3+32],RP0
.org 0x7A12
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3137      LDXI16 RP0,[RP3+2]
.org 0x7A15
    PUSH16 RP0 ; ahn8_fs_write_large.c:3138      PUSH16 RP0
.org 0x7A17
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3139      LDXI16 RP0,[RP3+10]
.org 0x7A1A
    MOV R1,R0 ; ahn8_fs_write_large.c:3140      MOV R1,R0
.org 0x7A1C
    LDI R0,0x00 ; ahn8_fs_write_large.c:3141      LDI R0,0
.org 0x7A1F
    SHL R0 ; ahn8_fs_write_large.c:3142      SHL R0
.org 0x7A21
    RCL R1 ; ahn8_fs_write_large.c:3143      RCL R1
.org 0x7A23
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3144      MOV16 RP1,RP0
.org 0x7A25
    POP16 RP0 ; ahn8_fs_write_large.c:3145      POP16 RP0
.org 0x7A27
    SUB16 RP0,RP1 ; ahn8_fs_write_large.c:3146      SUB16 RP0,RP1
.org 0x7A29
    STXI16 [RP3+30],RP0 ; ahn8_fs_write_large.c:3147      STXI16 [RP3+30],RP0
.org 0x7A2C
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write_large.c:3148      LDXI16 RP0,[RP3+30]
.org 0x7A2F
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:3149      LDI16 RP1,0x0200
.org 0x7A33
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3150      CMP16 RP0,RP1
.org 0x7A35
    BLS +7 ; ahn8_fs_write_large.c:3151      BLS L_451
.org 0x7A37
    LDI16 RP0,0x0200 ; ahn8_fs_write_large.c:3153      LDI16 RP0,0x0200
.org 0x7A3B
    STXI16 [RP3+30],RP0 ; ahn8_fs_write_large.c:3154      STXI16 [RP3+30],RP0
.org 0x7A3E
    LDXI16 RP0,[RP3+32] ; ahn8_fs_write_large.c:3157      LDXI16 RP0,[RP3+32]
.org 0x7A41
    PUSH16 RP0 ; ahn8_fs_write_large.c:3158      PUSH16 RP0
.org 0x7A43
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:3159      LDI16 RP0,g_blockbuf_0
.org 0x7A47
    PUSH16 RP0 ; ahn8_fs_write_large.c:3160      PUSH16 RP0
.org 0x7A49
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write_large.c:3161      LDXI16 RP0,[RP3+30]
.org 0x7A4C
    PUSH16 RP0 ; ahn8_fs_write_large.c:3162      PUSH16 RP0
.org 0x7A4E
    CALL 0x44EE ; ahn8_fs_write_large.c:3163      CALL c_61686E385F66735F636F7079
.org 0x7A51
    ADJSP +6 ; ahn8_fs_write_large.c:3164      ADJSP +6
.org 0x7A53
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write_large.c:3165      LDXI16 RP0,[RP3+30]
.org 0x7A56
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:3166      STXI16 [RP3+12],RP0
.org 0x7A59
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:3168      LDXI16 RP0,[RP3+12]
.org 0x7A5C
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:3169      LDI16 RP1,0x0200
.org 0x7A60
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3170      CMP16 RP0,RP1
.org 0x7A62
    BHS +36 ; ahn8_fs_write_large.c:3171      BHS L_456
.org 0x7A64
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:3173      LDI16 RP0,g_blockbuf_0
.org 0x7A68
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write_large.c:3174      LDXI16 RP1,[RP3+12]
.org 0x7A6B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3175      ADD16 RP0,RP1
.org 0x7A6D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3176      PUSH16 RP0
.org 0x7A6F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3177      LDI16 RP0,0x0000
.org 0x7A73
    LDI R1,0x00 ; ahn8_fs_write_large.c:3178      LDI R1,0
.org 0x7A76
    POP16 RP1 ; ahn8_fs_write_large.c:3179      POP16 RP1
.org 0x7A78
    STX [RP1],R0 ; ahn8_fs_write_large.c:3180      STX [RP1],R0
.org 0x7A7A
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:3182      LDXI16 RP0,[RP3+12]
.org 0x7A7D
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3183      MOV16 RP2,RP0
.org 0x7A7F
    INC16 RP0 ; ahn8_fs_write_large.c:3184      INC16 RP0
.org 0x7A81
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:3185      STXI16 [RP3+12],RP0
.org 0x7A84
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3186      MOV16 RP0,RP2
.org 0x7A86
    JR -47 ; ahn8_fs_write_large.c:3187      JR L_454
.org 0x7A88
    LDXI16 RP0,[RP3+26] ; ahn8_fs_write_large.c:3191      LDXI16 RP0,[RP3+26]
.org 0x7A8B
    PUSH16 RP0 ; ahn8_fs_write_large.c:3192      PUSH16 RP0
.org 0x7A8D
    CALL 0x0F8E ; ahn8_fs_write_large.c:3193      CALL c_61686E385F62616E6B5F73656C656374
.org 0x7A90
    ADJSP +2 ; ahn8_fs_write_large.c:3194      ADJSP +2
.org 0x7A92
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3195      STXI16 [RP3+6],RP0
.org 0x7A95
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3196      LDXI16 RP0,[RP3+6]
.org 0x7A98
    OR R0,R1 ; ahn8_fs_write_large.c:3197      OR R0,R1
.org 0x7A9A
    BEQ +6 ; ahn8_fs_write_large.c:3198      BEQ L_457
.org 0x7A9C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3200      LDXI16 RP0,[RP3+6]
.org 0x7A9F
    JMP 0x7DED ; ahn8_fs_write_large.c:3201      JMP L_384
.org 0x7AA2
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3204      LDI16 RP0,0x0460
.org 0x7AA6
    PUSH16 RP0 ; ahn8_fs_write_large.c:3205      PUSH16 RP0
.org 0x7AA8
    LDI16 RP0,0x8F63 ; ahn8_fs_write_large.c:3206      LDI16 RP0,g_newchain_1062
.org 0x7AAC
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3207      LDXI16 RP1,[RP3+10]
.org 0x7AAF
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3208      ADD16 RP1,RP1
.org 0x7AB1
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3209      ADD16 RP0,RP1
.org 0x7AB3
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3210      LDX16 RP0,[RP0]
.org 0x7AB5
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3211      MOV16 RP1,RP0
.org 0x7AB7
    POP16 RP0 ; ahn8_fs_write_large.c:3212      POP16 RP0
.org 0x7AB9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3213      ADD16 RP0,RP1
.org 0x7ABB
    PUSH16 RP0 ; ahn8_fs_write_large.c:3214      PUSH16 RP0
.org 0x7ABD
    LDI16 RP0,0x8B3D ; ahn8_fs_write_large.c:3215      LDI16 RP0,g_blockbuf_0
.org 0x7AC1
    PUSH16 RP0 ; ahn8_fs_write_large.c:3216      PUSH16 RP0
.org 0x7AC3
    CALL 0x6125 ; ahn8_fs_write_large.c:3217      CALL fn_wr_57
.org 0x7AC6
    ADJSP +4 ; ahn8_fs_write_large.c:3218      ADJSP +4
.org 0x7AC8
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3219      STXI16 [RP3+6],RP0
.org 0x7ACB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3220      LDXI16 RP0,[RP3+6]
.org 0x7ACE
    OR R0,R1 ; ahn8_fs_write_large.c:3221      OR R0,R1
.org 0x7AD0
    BEQ +6 ; ahn8_fs_write_large.c:3222      BEQ L_459
.org 0x7AD2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3224      LDXI16 RP0,[RP3+6]
.org 0x7AD5
    JMP 0x7DED ; ahn8_fs_write_large.c:3225      JMP L_384
.org 0x7AD8
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3230      LDXI16 RP0,[RP3+10]
.org 0x7ADB
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3231      MOV16 RP2,RP0
.org 0x7ADD
    INC16 RP0 ; ahn8_fs_write_large.c:3232      INC16 RP0
.org 0x7ADF
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3233      STXI16 [RP3+10],RP0
.org 0x7AE2
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3234      MOV16 RP0,RP2
.org 0x7AE4
    JMP 0x79A6 ; ahn8_fs_write_large.c:3235      JMP L_445
.org 0x7AE7
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3239      LDI16 RP0,0x0000
.org 0x7AEB
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3240      STXI16 [RP3+10],RP0
.org 0x7AEE
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3242      LDXI16 RP0,[RP3+10]
.org 0x7AF1
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3243      LDXI16 RP1,[RP3+14]
.org 0x7AF4
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3244      CMP16 RP0,RP1
.org 0x7AF6
    BHS +97 ; ahn8_fs_write_large.c:3245      BHS L_464
.org 0x7AF8
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3248      LDXI16 RP0,[RP3+10]
.org 0x7AFB
    INC16 RP0 ; ahn8_fs_write_large.c:3249      INC16 RP0
.org 0x7AFD
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3250      LDXI16 RP1,[RP3+14]
.org 0x7B00
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3251      CMP16 RP0,RP1
.org 0x7B02
    BNE +6 ; ahn8_fs_write_large.c:3252      BNE L_466
.org 0x7B04
    LDI16 RP0,0xFFFF ; ahn8_fs_write_large.c:3254      LDI16 RP0,0xFFFF
.org 0x7B08
    JR +21 ; ahn8_fs_write_large.c:3255      JR L_467
.org 0x7B0A
    LDI16 RP0,0x8F63 ; ahn8_fs_write_large.c:3257      LDI16 RP0,g_newchain_1062
.org 0x7B0E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3258      PUSH16 RP0
.org 0x7B10
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3259      LDXI16 RP0,[RP3+10]
.org 0x7B13
    INC16 RP0 ; ahn8_fs_write_large.c:3260      INC16 RP0
.org 0x7B15
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3261      MOV16 RP1,RP0
.org 0x7B17
    POP16 RP0 ; ahn8_fs_write_large.c:3262      POP16 RP0
.org 0x7B19
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3263      ADD16 RP1,RP1
.org 0x7B1B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3264      ADD16 RP0,RP1
.org 0x7B1D
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3265      LDX16 RP0,[RP0]
.org 0x7B1F
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:3267      STXI16 [RP3+12],RP0
.org 0x7B22
    LDI16 RP0,0x8F63 ; ahn8_fs_write_large.c:3268      LDI16 RP0,g_newchain_1062
.org 0x7B26
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3269      LDXI16 RP1,[RP3+10]
.org 0x7B29
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3270      ADD16 RP1,RP1
.org 0x7B2B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3271      ADD16 RP0,RP1
.org 0x7B2D
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3272      LDX16 RP0,[RP0]
.org 0x7B2F
    PUSH16 RP0 ; ahn8_fs_write_large.c:3273      PUSH16 RP0
.org 0x7B31
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:3274      LDXI16 RP0,[RP3+12]
.org 0x7B34
    PUSH16 RP0 ; ahn8_fs_write_large.c:3275      PUSH16 RP0
.org 0x7B36
    CALL 0x64AB ; ahn8_fs_write_large.c:3276      CALL fn_fat_set_63
.org 0x7B39
    ADJSP +4 ; ahn8_fs_write_large.c:3277      ADJSP +4
.org 0x7B3B
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3278      STXI16 [RP3+6],RP0
.org 0x7B3E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3279      LDXI16 RP0,[RP3+6]
.org 0x7B41
    OR R0,R1 ; ahn8_fs_write_large.c:3280      OR R0,R1
.org 0x7B43
    BEQ +6 ; ahn8_fs_write_large.c:3281      BEQ L_468
.org 0x7B45
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3283      LDXI16 RP0,[RP3+6]
.org 0x7B48
    JMP 0x7DED ; ahn8_fs_write_large.c:3284      JMP L_384
.org 0x7B4B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3289      LDXI16 RP0,[RP3+10]
.org 0x7B4E
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3290      MOV16 RP2,RP0
.org 0x7B50
    INC16 RP0 ; ahn8_fs_write_large.c:3291      INC16 RP0
.org 0x7B52
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3292      STXI16 [RP3+10],RP0
.org 0x7B55
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3293      MOV16 RP0,RP2
.org 0x7B57
    JR -107 ; ahn8_fs_write_large.c:3294      JR L_462
.org 0x7B59
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write_large.c:3298      LDXI16 RP0,[RP3+14]
.org 0x7B5C
    OR R0,R1 ; ahn8_fs_write_large.c:3299      OR R0,R1
.org 0x7B5E
    BEQ +9 ; ahn8_fs_write_large.c:3300      BEQ L_470
.org 0x7B60
    LDI16 RP0,0x8F63 ; ahn8_fs_write_large.c:3302      LDI16 RP0,g_newchain_1062
.org 0x7B64
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3303      LDX16 RP0,[RP0]
.org 0x7B66
    STXI16 [RP3+16],RP0 ; ahn8_fs_write_large.c:3304      STXI16 [RP3+16],RP0
.org 0x7B69
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:3307      LDXI16 RP0,[RP3+22]
.org 0x7B6C
    OR R0,R1 ; ahn8_fs_write_large.c:3308      OR R0,R1
.org 0x7B6E
    BNE +3 ; ahn8_fs_write_large.c:3309      BNE +3
.org 0x7B70
    JMP 0x7C11 ; ahn8_fs_write_large.c:3310      JMP L_472
.org 0x7B73
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3312      LDI16 RP0,0x0000
.org 0x7B77
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3313      STXI16 [RP3+10],RP0
.org 0x7B7A
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3315      LDXI16 RP0,[RP3+10]
.org 0x7B7D
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:3316      LDI16 RP1,0x0200
.org 0x7B81
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3317      CMP16 RP0,RP1
.org 0x7B83
    BHS +36 ; ahn8_fs_write_large.c:3318      BHS L_478
.org 0x7B85
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3320      LDI16 RP0,g_directory_512
.org 0x7B89
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3321      LDXI16 RP1,[RP3+10]
.org 0x7B8C
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3322      ADD16 RP0,RP1
.org 0x7B8E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3323      PUSH16 RP0
.org 0x7B90
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3324      LDI16 RP0,0x0000
.org 0x7B94
    LDI R1,0x00 ; ahn8_fs_write_large.c:3325      LDI R1,0
.org 0x7B97
    POP16 RP1 ; ahn8_fs_write_large.c:3326      POP16 RP1
.org 0x7B99
    STX [RP1],R0 ; ahn8_fs_write_large.c:3327      STX [RP1],R0
.org 0x7B9B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3329      LDXI16 RP0,[RP3+10]
.org 0x7B9E
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3330      MOV16 RP2,RP0
.org 0x7BA0
    INC16 RP0 ; ahn8_fs_write_large.c:3331      INC16 RP0
.org 0x7BA2
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3332      STXI16 [RP3+10],RP0
.org 0x7BA5
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3333      MOV16 RP0,RP2
.org 0x7BA7
    JR -47 ; ahn8_fs_write_large.c:3334      JR L_476
.org 0x7BA9
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3338      LDI16 RP0,0x0460
.org 0x7BAD
    LDXI16 RP1,[RP3+22] ; ahn8_fs_write_large.c:3339      LDXI16 RP1,[RP3+22]
.org 0x7BB0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3340      ADD16 RP0,RP1
.org 0x7BB2
    PUSH16 RP0 ; ahn8_fs_write_large.c:3341      PUSH16 RP0
.org 0x7BB4
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3342      LDI16 RP0,g_directory_512
.org 0x7BB8
    PUSH16 RP0 ; ahn8_fs_write_large.c:3343      PUSH16 RP0
.org 0x7BBA
    CALL 0x6125 ; ahn8_fs_write_large.c:3344      CALL fn_wr_57
.org 0x7BBD
    ADJSP +4 ; ahn8_fs_write_large.c:3345      ADJSP +4
.org 0x7BBF
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3346      STXI16 [RP3+6],RP0
.org 0x7BC2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3347      LDXI16 RP0,[RP3+6]
.org 0x7BC5
    OR R0,R1 ; ahn8_fs_write_large.c:3348      OR R0,R1
.org 0x7BC7
    BEQ +6 ; ahn8_fs_write_large.c:3349      BEQ L_479
.org 0x7BC9
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3351      LDXI16 RP0,[RP3+6]
.org 0x7BCC
    JMP 0x7DED ; ahn8_fs_write_large.c:3352      JMP L_384
.org 0x7BCF
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:3355      LDXI16 RP0,[RP3+22]
.org 0x7BD2
    PUSH16 RP0 ; ahn8_fs_write_large.c:3356      PUSH16 RP0
.org 0x7BD4
    LDI16 RP0,0xFFFF ; ahn8_fs_write_large.c:3357      LDI16 RP0,0xFFFF
.org 0x7BD8
    PUSH16 RP0 ; ahn8_fs_write_large.c:3358      PUSH16 RP0
.org 0x7BDA
    CALL 0x64AB ; ahn8_fs_write_large.c:3359      CALL fn_fat_set_63
.org 0x7BDD
    ADJSP +4 ; ahn8_fs_write_large.c:3360      ADJSP +4
.org 0x7BDF
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3361      STXI16 [RP3+6],RP0
.org 0x7BE2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3362      LDXI16 RP0,[RP3+6]
.org 0x7BE5
    OR R0,R1 ; ahn8_fs_write_large.c:3363      OR R0,R1
.org 0x7BE7
    BEQ +6 ; ahn8_fs_write_large.c:3364      BEQ L_481
.org 0x7BE9
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3366      LDXI16 RP0,[RP3+6]
.org 0x7BEC
    JMP 0x7DED ; ahn8_fs_write_large.c:3367      JMP L_384
.org 0x7BEF
    LD16 RP0,[0x8F5F] ; ahn8_fs_write_large.c:3370      LD16 RP0,[g_tail_1058]
.org 0x7BF3
    PUSH16 RP0 ; ahn8_fs_write_large.c:3371      PUSH16 RP0
.org 0x7BF5
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:3372      LDXI16 RP0,[RP3+22]
.org 0x7BF8
    PUSH16 RP0 ; ahn8_fs_write_large.c:3373      PUSH16 RP0
.org 0x7BFA
    CALL 0x64AB ; ahn8_fs_write_large.c:3374      CALL fn_fat_set_63
.org 0x7BFD
    ADJSP +4 ; ahn8_fs_write_large.c:3375      ADJSP +4
.org 0x7BFF
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3376      STXI16 [RP3+6],RP0
.org 0x7C02
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3377      LDXI16 RP0,[RP3+6]
.org 0x7C05
    OR R0,R1 ; ahn8_fs_write_large.c:3378      OR R0,R1
.org 0x7C07
    BEQ +6 ; ahn8_fs_write_large.c:3379      BEQ L_483
.org 0x7C09
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3381      LDXI16 RP0,[RP3+6]
.org 0x7C0C
    JMP 0x7DED ; ahn8_fs_write_large.c:3382      JMP L_384
.org 0x7C0F
    JR +38 ; ahn8_fs_write_large.c:3385      JR L_473
.org 0x7C11
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3388      LDI16 RP0,0x0460
.org 0x7C15
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write_large.c:3389      LDXI16 RP1,[RP3+24]
.org 0x7C18
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3390      ADD16 RP0,RP1
.org 0x7C1A
    PUSH16 RP0 ; ahn8_fs_write_large.c:3391      PUSH16 RP0
.org 0x7C1C
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3392      LDI16 RP0,g_directory_512
.org 0x7C20
    PUSH16 RP0 ; ahn8_fs_write_large.c:3393      PUSH16 RP0
.org 0x7C22
    CALL 0x60E6 ; ahn8_fs_write_large.c:3394      CALL fn_rd_56
.org 0x7C25
    ADJSP +4 ; ahn8_fs_write_large.c:3395      ADJSP +4
.org 0x7C27
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3396      STXI16 [RP3+6],RP0
.org 0x7C2A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3397      LDXI16 RP0,[RP3+6]
.org 0x7C2D
    OR R0,R1 ; ahn8_fs_write_large.c:3398      OR R0,R1
.org 0x7C2F
    BEQ +6 ; ahn8_fs_write_large.c:3399      BEQ L_486
.org 0x7C31
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3401      LDXI16 RP0,[RP3+6]
.org 0x7C34
    JMP 0x7DED ; ahn8_fs_write_large.c:3402      JMP L_384
.org 0x7C37
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3407      LDI16 RP0,0x0000
.org 0x7C3B
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3408      STXI16 [RP3+10],RP0
.org 0x7C3E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3410      LDXI16 RP0,[RP3+10]
.org 0x7C41
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:3411      LDI16 RP1,0x0020
.org 0x7C45
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3412      CMP16 RP0,RP1
.org 0x7C47
    BHS +47 ; ahn8_fs_write_large.c:3413      BHS L_491
.org 0x7C49
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3415      LDI16 RP0,g_directory_512
.org 0x7C4D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3416      PUSH16 RP0
.org 0x7C4F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3417      LDXI16 RP0,[RP3+8]
.org 0x7C52
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3418      LDXI16 RP1,[RP3+10]
.org 0x7C55
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3419      ADD16 RP0,RP1
.org 0x7C57
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3420      MOV16 RP1,RP0
.org 0x7C59
    POP16 RP0 ; ahn8_fs_write_large.c:3421      POP16 RP0
.org 0x7C5B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3422      ADD16 RP0,RP1
.org 0x7C5D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3423      PUSH16 RP0
.org 0x7C5F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3424      LDI16 RP0,0x0000
.org 0x7C63
    LDI R1,0x00 ; ahn8_fs_write_large.c:3425      LDI R1,0
.org 0x7C66
    POP16 RP1 ; ahn8_fs_write_large.c:3426      POP16 RP1
.org 0x7C68
    STX [RP1],R0 ; ahn8_fs_write_large.c:3427      STX [RP1],R0
.org 0x7C6A
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3429      LDXI16 RP0,[RP3+10]
.org 0x7C6D
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3430      MOV16 RP2,RP0
.org 0x7C6F
    INC16 RP0 ; ahn8_fs_write_large.c:3431      INC16 RP0
.org 0x7C71
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3432      STXI16 [RP3+10],RP0
.org 0x7C74
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3433      MOV16 RP0,RP2
.org 0x7C76
    JR -58 ; ahn8_fs_write_large.c:3434      JR L_489
.org 0x7C78
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3438      LDI16 RP0,0x0000
.org 0x7C7C
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3439      STXI16 [RP3+10],RP0
.org 0x7C7F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3441      LDXI16 RP0,[RP3+10]
.org 0x7C82
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:3442      LDI16 RP1,0x000B
.org 0x7C86
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3443      CMP16 RP0,RP1
.org 0x7C88
    BHS +57 ; ahn8_fs_write_large.c:3444      BHS L_495
.org 0x7C8A
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3446      LDI16 RP0,g_directory_512
.org 0x7C8E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3447      PUSH16 RP0
.org 0x7C90
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3448      LDXI16 RP0,[RP3+8]
.org 0x7C93
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3449      LDXI16 RP1,[RP3+10]
.org 0x7C96
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3450      ADD16 RP0,RP1
.org 0x7C98
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3451      MOV16 RP1,RP0
.org 0x7C9A
    POP16 RP0 ; ahn8_fs_write_large.c:3452      POP16 RP0
.org 0x7C9C
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3453      ADD16 RP0,RP1
.org 0x7C9E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3454      PUSH16 RP0
.org 0x7CA0
    LDI16 RP0,0x8F48 ; ahn8_fs_write_large.c:3455      LDI16 RP0,g_newname_1035
.org 0x7CA4
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3456      LDXI16 RP1,[RP3+10]
.org 0x7CA7
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3457      ADD16 RP0,RP1
.org 0x7CA9
    LDX R0,[RP0] ; ahn8_fs_write_large.c:3458      LDX R0,[RP0]
.org 0x7CAB
    LDI R1,0x00 ; ahn8_fs_write_large.c:3459      LDI R1,0
.org 0x7CAE
    LDI R1,0x00 ; ahn8_fs_write_large.c:3460      LDI R1,0
.org 0x7CB1
    POP16 RP1 ; ahn8_fs_write_large.c:3461      POP16 RP1
.org 0x7CB3
    STX [RP1],R0 ; ahn8_fs_write_large.c:3462      STX [RP1],R0
.org 0x7CB5
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3464      LDXI16 RP0,[RP3+10]
.org 0x7CB8
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3465      MOV16 RP2,RP0
.org 0x7CBA
    INC16 RP0 ; ahn8_fs_write_large.c:3466      INC16 RP0
.org 0x7CBC
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3467      STXI16 [RP3+10],RP0
.org 0x7CBF
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3468      MOV16 RP0,RP2
.org 0x7CC1
    JR -68 ; ahn8_fs_write_large.c:3469      JR L_493
.org 0x7CC3
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3473      LDI16 RP0,g_directory_512
.org 0x7CC7
    PUSH16 RP0 ; ahn8_fs_write_large.c:3474      PUSH16 RP0
.org 0x7CC9
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3475      LDXI16 RP0,[RP3+8]
.org 0x7CCC
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:3476      LDI16 RP1,0x000B
.org 0x7CD0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3477      ADD16 RP0,RP1
.org 0x7CD2
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3478      MOV16 RP1,RP0
.org 0x7CD4
    POP16 RP0 ; ahn8_fs_write_large.c:3479      POP16 RP0
.org 0x7CD6
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3480      ADD16 RP0,RP1
.org 0x7CD8
    PUSH16 RP0 ; ahn8_fs_write_large.c:3481      PUSH16 RP0
.org 0x7CDA
    LDI16 RP0,0x0020 ; ahn8_fs_write_large.c:3482      LDI16 RP0,0x0020
.org 0x7CDE
    LDI R1,0x00 ; ahn8_fs_write_large.c:3483      LDI R1,0
.org 0x7CE1
    POP16 RP1 ; ahn8_fs_write_large.c:3484      POP16 RP1
.org 0x7CE3
    STX [RP1],R0 ; ahn8_fs_write_large.c:3485      STX [RP1],R0
.org 0x7CE5
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3487      LDI16 RP0,g_directory_512
.org 0x7CE9
    PUSH16 RP0 ; ahn8_fs_write_large.c:3488      PUSH16 RP0
.org 0x7CEB
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3489      LDXI16 RP0,[RP3+8]
.org 0x7CEE
    LDI16 RP1,0x0010 ; ahn8_fs_write_large.c:3490      LDI16 RP1,0x0010
.org 0x7CF2
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3491      ADD16 RP0,RP1
.org 0x7CF4
    PUSH16 RP0 ; ahn8_fs_write_large.c:3492      PUSH16 RP0
.org 0x7CF6
    LDI16 RP0,0x5D91 ; ahn8_fs_write_large.c:3493      LDI16 RP0,0x5D91
.org 0x7CFA
    PUSH16 RP0 ; ahn8_fs_write_large.c:3494      PUSH16 RP0
.org 0x7CFC
    CALL 0x61BF ; ahn8_fs_write_large.c:3495      CALL fn_sw_59
.org 0x7CFF
    ADJSP +6 ; ahn8_fs_write_large.c:3496      ADJSP +6
.org 0x7D01
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3497      LDI16 RP0,g_directory_512
.org 0x7D05
    PUSH16 RP0 ; ahn8_fs_write_large.c:3498      PUSH16 RP0
.org 0x7D07
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3499      LDXI16 RP0,[RP3+8]
.org 0x7D0A
    LDI16 RP1,0x0012 ; ahn8_fs_write_large.c:3500      LDI16 RP1,0x0012
.org 0x7D0E
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3501      ADD16 RP0,RP1
.org 0x7D10
    PUSH16 RP0 ; ahn8_fs_write_large.c:3502      PUSH16 RP0
.org 0x7D12
    LDI16 RP0,0x5D91 ; ahn8_fs_write_large.c:3503      LDI16 RP0,0x5D91
.org 0x7D16
    PUSH16 RP0 ; ahn8_fs_write_large.c:3504      PUSH16 RP0
.org 0x7D18
    CALL 0x61BF ; ahn8_fs_write_large.c:3505      CALL fn_sw_59
.org 0x7D1B
    ADJSP +6 ; ahn8_fs_write_large.c:3506      ADJSP +6
.org 0x7D1D
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3507      LDI16 RP0,g_directory_512
.org 0x7D21
    PUSH16 RP0 ; ahn8_fs_write_large.c:3508      PUSH16 RP0
.org 0x7D23
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3509      LDXI16 RP0,[RP3+8]
.org 0x7D26
    LDI16 RP1,0x0018 ; ahn8_fs_write_large.c:3510      LDI16 RP1,0x0018
.org 0x7D2A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3511      ADD16 RP0,RP1
.org 0x7D2C
    PUSH16 RP0 ; ahn8_fs_write_large.c:3512      PUSH16 RP0
.org 0x7D2E
    LDI16 RP0,0x5D91 ; ahn8_fs_write_large.c:3513      LDI16 RP0,0x5D91
.org 0x7D32
    PUSH16 RP0 ; ahn8_fs_write_large.c:3514      PUSH16 RP0
.org 0x7D34
    CALL 0x61BF ; ahn8_fs_write_large.c:3515      CALL fn_sw_59
.org 0x7D37
    ADJSP +6 ; ahn8_fs_write_large.c:3516      ADJSP +6
.org 0x7D39
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3518      LDI16 RP0,g_directory_512
.org 0x7D3D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3519      PUSH16 RP0
.org 0x7D3F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3520      LDXI16 RP0,[RP3+8]
.org 0x7D42
    LDI16 RP1,0x001A ; ahn8_fs_write_large.c:3521      LDI16 RP1,0x001A
.org 0x7D46
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3522      ADD16 RP0,RP1
.org 0x7D48
    PUSH16 RP0 ; ahn8_fs_write_large.c:3523      PUSH16 RP0
.org 0x7D4A
    LDXI16 RP0,[RP3+16] ; ahn8_fs_write_large.c:3524      LDXI16 RP0,[RP3+16]
.org 0x7D4D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3525      PUSH16 RP0
.org 0x7D4F
    CALL 0x61BF ; ahn8_fs_write_large.c:3526      CALL fn_sw_59
.org 0x7D52
    ADJSP +6 ; ahn8_fs_write_large.c:3527      ADJSP +6
.org 0x7D54
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3528      LDI16 RP0,g_directory_512
.org 0x7D58
    PUSH16 RP0 ; ahn8_fs_write_large.c:3529      PUSH16 RP0
.org 0x7D5A
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3530      LDXI16 RP0,[RP3+8]
.org 0x7D5D
    LDI16 RP1,0x001C ; ahn8_fs_write_large.c:3531      LDI16 RP1,0x001C
.org 0x7D61
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3532      ADD16 RP0,RP1
.org 0x7D63
    PUSH16 RP0 ; ahn8_fs_write_large.c:3533      PUSH16 RP0
.org 0x7D65
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3534      LDXI16 RP0,[RP3+2]
.org 0x7D68
    PUSH16 RP0 ; ahn8_fs_write_large.c:3535      PUSH16 RP0
.org 0x7D6A
    CALL 0x61BF ; ahn8_fs_write_large.c:3536      CALL fn_sw_59
.org 0x7D6D
    ADJSP +6 ; ahn8_fs_write_large.c:3537      ADJSP +6
.org 0x7D6F
    LDXI16 RP0,[RP3+18] ; ahn8_fs_write_large.c:3539      LDXI16 RP0,[RP3+18]
.org 0x7D72
    OR R0,R1 ; ahn8_fs_write_large.c:3540      OR R0,R1
.org 0x7D74
    BEQ +31 ; ahn8_fs_write_large.c:3541      BEQ L_498
.org 0x7D76
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3543      LDXI16 RP0,[RP3+8]
.org 0x7D79
    LDI16 RP1,0x01E0 ; ahn8_fs_write_large.c:3544      LDI16 RP1,0x01E0
.org 0x7D7D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3545      CMP16 RP0,RP1
.org 0x7D7F
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:3546      LDI16 RP0,1
.org 0x7D83
    BLO +4 ; ahn8_fs_write_large.c:3547      BLO +4
.org 0x7D85
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3548      LDI16 RP0,0
.org 0x7D89
    OR R0,R1 ; ahn8_fs_write_large.c:3549      OR R0,R1
.org 0x7D8B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3550      LDI16 RP0,0
.org 0x7D8F
    BEQ +2 ; ahn8_fs_write_large.c:3551      BEQ +2
.org 0x7D91
    INC16 RP0 ; ahn8_fs_write_large.c:3552      INC16 RP0
.org 0x7D93
    JR +4 ; ahn8_fs_write_large.c:3553      JR L_499
.org 0x7D95
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3555      LDI16 RP0,0
.org 0x7D99
    OR R0,R1 ; ahn8_fs_write_large.c:3557      OR R0,R1
.org 0x7D9B
    BEQ +34 ; ahn8_fs_write_large.c:3558      BEQ L_496
.org 0x7D9D
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3560      LDI16 RP0,g_directory_512
.org 0x7DA1
    PUSH16 RP0 ; ahn8_fs_write_large.c:3561      PUSH16 RP0
.org 0x7DA3
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3562      LDXI16 RP0,[RP3+8]
.org 0x7DA6
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:3563      LDI16 RP1,0x0020
.org 0x7DAA
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3564      ADD16 RP0,RP1
.org 0x7DAC
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3565      MOV16 RP1,RP0
.org 0x7DAE
    POP16 RP0 ; ahn8_fs_write_large.c:3566      POP16 RP0
.org 0x7DB0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3567      ADD16 RP0,RP1
.org 0x7DB2
    PUSH16 RP0 ; ahn8_fs_write_large.c:3568      PUSH16 RP0
.org 0x7DB4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3569      LDI16 RP0,0x0000
.org 0x7DB8
    LDI R1,0x00 ; ahn8_fs_write_large.c:3570      LDI R1,0
.org 0x7DBB
    POP16 RP1 ; ahn8_fs_write_large.c:3571      POP16 RP1
.org 0x7DBD
    STX [RP1],R0 ; ahn8_fs_write_large.c:3572      STX [RP1],R0
.org 0x7DBF
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3575      LDI16 RP0,0x0460
.org 0x7DC3
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write_large.c:3576      LDXI16 RP1,[RP3+24]
.org 0x7DC6
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3577      ADD16 RP0,RP1
.org 0x7DC8
    PUSH16 RP0 ; ahn8_fs_write_large.c:3578      PUSH16 RP0
.org 0x7DCA
    LDI16 RP0,0x8D3D ; ahn8_fs_write_large.c:3579      LDI16 RP0,g_directory_512
.org 0x7DCE
    PUSH16 RP0 ; ahn8_fs_write_large.c:3580      PUSH16 RP0
.org 0x7DD0
    CALL 0x6125 ; ahn8_fs_write_large.c:3581      CALL fn_wr_57
.org 0x7DD3
    ADJSP +4 ; ahn8_fs_write_large.c:3582      ADJSP +4
.org 0x7DD5
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3583      STXI16 [RP3+6],RP0
.org 0x7DD8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3584      LDXI16 RP0,[RP3+6]
.org 0x7DDB
    OR R0,R1 ; ahn8_fs_write_large.c:3585      OR R0,R1
.org 0x7DDD
    BEQ +5 ; ahn8_fs_write_large.c:3586      BEQ L_500
.org 0x7DDF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3588      LDXI16 RP0,[RP3+6]
.org 0x7DE2
    JR +9 ; ahn8_fs_write_large.c:3589      JR L_384
.org 0x7DE4
    CALL 0x76B4 ; ahn8_fs_write_large.c:3592      CALL fn_release_old_71
.org 0x7DE7
    JR +4 ; ahn8_fs_write_large.c:3593      JR L_384
.org 0x7DE9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3595      LDI16 RP0,0
.org 0x7DED
    LDI16 RP1,0x0022 ; ahn8_fs_write_large.c:3597      LDI16 RP1,34
.org 0x7DF1
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:3598      ADD16 RP3,RP1
.org 0x7DF3
    RET ; ahn8_fs_write_large.c:3599      RET
.org 0x7DF4
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:3603      LDI16 RP1,12
.org 0x7DF8
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:3604      SUB16 RP3,RP1
.org 0x7DFA
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:3605      LDI16 RP1,0xA000
.org 0x7DFE
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:3606      CMP16 RP3,RP1
.org 0x7E00
    BLO +46 ; ahn8_fs_write_large.c:3607      BLO __frame_fault
.org 0x7E02
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:3609      LDS16 RP0,[SP+4]
.org 0x7E05
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:3610      STXI16 [RP3+0],RP0
.org 0x7E08
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:3611      LDS16 RP0,[SP+2]
.org 0x7E0B
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:3612      STXI16 [RP3+2],RP0
.org 0x7E0E
    LDI16 RP0,0x0002 ; ahn8_fs_write_large.c:3614      LDI16 RP0,0x0002
.org 0x7E12
    PUSH16 RP0 ; ahn8_fs_write_large.c:3615      PUSH16 RP0
.org 0x7E14
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:3616      LDXI16 RP0,[RP3+0]
.org 0x7E17
    PUSH16 RP0 ; ahn8_fs_write_large.c:3617      PUSH16 RP0
.org 0x7E19
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3618      LDXI16 RP0,[RP3+2]
.org 0x7E1C
    PUSH16 RP0 ; ahn8_fs_write_large.c:3619      PUSH16 RP0
.org 0x7E1E
    CALL 0x609A ; ahn8_fs_write_large.c:3620      CALL c_61686E385F66735F7265706C6163655F62616E6B65645F6174
.org 0x7E21
    ADJSP +6 ; ahn8_fs_write_large.c:3621      ADJSP +6
.org 0x7E23
    JR +4 ; ahn8_fs_write_large.c:3622      JR L_502
.org 0x7E25
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3624      LDI16 RP0,0
.org 0x7E29
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:3626      LDI16 RP1,12
.org 0x7E2D
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:3627      ADD16 RP3,RP1
.org 0x7E2F
    RET ; ahn8_fs_write_large.c:3628      RET
.org 0x7E30
    HALT ; ahn8_fs_write_large.c:3630      HALT
.org 0x7E31
    JR -3 ; ahn8_fs_write_large.c:3631      JR __frame_fault
.org 0x7E33
    LDI16 RP2,0x0000 ; ahn8_fs_write_large.c:3634      LDI16 RP2,0
.org 0x7E37
    SHR R3 ; ahn8_fs_write_large.c:3636      SHR R3
.org 0x7E39
    RCR R2 ; ahn8_fs_write_large.c:3637      RCR R2
.org 0x7E3B
    BCC +2 ; ahn8_fs_write_large.c:3638      BCC __mul_next
.org 0x7E3D
    ADD16 RP2,RP0 ; ahn8_fs_write_large.c:3639      ADD16 RP2,RP0
.org 0x7E3F
    ADD16 RP0,RP0 ; ahn8_fs_write_large.c:3641      ADD16 RP0,RP0
.org 0x7E41
    TEST R3,R3 ; ahn8_fs_write_large.c:3642      TEST R3,R3
.org 0x7E43
    BNE -14 ; ahn8_fs_write_large.c:3643      BNE __mul_loop
.org 0x7E45
    TEST R2,R2 ; ahn8_fs_write_large.c:3644      TEST R2,R2
.org 0x7E47
    BNE -18 ; ahn8_fs_write_large.c:3645      BNE __mul_loop
.org 0x7E49
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3646      MOV16 RP0,RP2
.org 0x7E4B
    RET ; ahn8_fs_write_large.c:3647      RET
