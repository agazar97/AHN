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
    LDI16 RP2,0x081B ; LDI16 RP2,2075
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x107B ; CALL 4219
.org 0x1060
    CALL 0x1BB3 ; CALL 7091
.org 0x1063
    CALL 0x2317 ; CALL 8983
.org 0x1066
    CALL 0x292B ; CALL 10539
.org 0x1069
    CALL 0x44BC ; CALL 17596
.org 0x106C
    CALL 0x6247 ; CALL 25159
.org 0x106F
    CALL 0x6BB9 ; CALL 27577
.org 0x1072
    CALL 0x6F07 ; CALL 28423
.org 0x1075
    CALL 0x642D ; CALL 25645
.org 0x1078
    JMP 0x0208 ; JMP 0x0208
.org 0x107B
    RET ; audio.c:17      RET
.org 0x107C
    LDI16 RP1,0x0008 ; audio.c:21      LDI16 RP1,8
.org 0x1080
    SUB16 RP3,RP1 ; audio.c:22      SUB16 RP3,RP1
.org 0x1082
    LDI16 RP1,0xA000 ; audio.c:23      LDI16 RP1,0xA000
.org 0x1086
    CMP16 RP3,RP1 ; audio.c:24      CMP16 RP3,RP1
.org 0x1088
    BHS +3 ; audio.c:25      BHS +3
.org 0x108A
    JMP 0x12B3 ; audio.c:26      JMP __frame_fault
.org 0x108D
    LDI16 RP0,0x8010 ; audio.c:29      LDI16 RP0,g_audio_state_0
.org 0x1091
    LDI16 RP1,0x0007 ; audio.c:30      LDI16 RP1,0x0007
.org 0x1095
    ADD16 RP0,RP1 ; audio.c:31      ADD16 RP0,RP1
.org 0x1097
    LDX R0,[RP0] ; audio.c:32      LDX R0,[RP0]
.org 0x1099
    LDI R1,0x00 ; audio.c:33      LDI R1,0
.org 0x109C
    LDI R1,0x00 ; audio.c:34      LDI R1,0
.org 0x109F
    JR +4 ; audio.c:35      JR L_1
.org 0x10A1
    LDI16 RP0,0x0000 ; audio.c:37      LDI16 RP0,0
.org 0x10A5
    LDI16 RP1,0x0008 ; audio.c:39      LDI16 RP1,8
.org 0x10A9
    ADD16 RP3,RP1 ; audio.c:40      ADD16 RP3,RP1
.org 0x10AB
    RET ; audio.c:41      RET
.org 0x10AC
    LDI16 RP1,0x0008 ; audio.c:45      LDI16 RP1,8
.org 0x10B0
    SUB16 RP3,RP1 ; audio.c:46      SUB16 RP3,RP1
.org 0x10B2
    LDI16 RP1,0xA000 ; audio.c:47      LDI16 RP1,0xA000
.org 0x10B6
    CMP16 RP3,RP1 ; audio.c:48      CMP16 RP3,RP1
.org 0x10B8
    BHS +3 ; audio.c:49      BHS +3
.org 0x10BA
    JMP 0x12B3 ; audio.c:50      JMP __frame_fault
.org 0x10BD
    LDI16 RP0,0x0000 ; audio.c:53      LDI16 RP0,0x0000
.org 0x10C1
    LDI R1,0x00 ; audio.c:54      LDI R1,0
.org 0x10C4
    PUSH16 RP0 ; audio.c:55      PUSH16 RP0
.org 0x10C6
    CALL 0x11A1 ; audio.c:56      CALL fn_music_start_80
.org 0x10C9
    ADJSP +2 ; audio.c:57      ADJSP +2
.org 0x10CB
    LDI16 RP0,0x0000 ; audio.c:59      LDI16 RP0,0
.org 0x10CF
    LDI16 RP1,0x0008 ; audio.c:61      LDI16 RP1,8
.org 0x10D3
    ADD16 RP3,RP1 ; audio.c:62      ADD16 RP3,RP1
.org 0x10D5
    RET ; audio.c:63      RET
.org 0x10D6
    LDI16 RP1,0x0008 ; audio.c:67      LDI16 RP1,8
.org 0x10DA
    SUB16 RP3,RP1 ; audio.c:68      SUB16 RP3,RP1
.org 0x10DC
    LDI16 RP1,0xA000 ; audio.c:69      LDI16 RP1,0xA000
.org 0x10E0
    CMP16 RP3,RP1 ; audio.c:70      CMP16 RP3,RP1
.org 0x10E2
    BHS +3 ; audio.c:71      BHS +3
.org 0x10E4
    JMP 0x12B3 ; audio.c:72      JMP __frame_fault
.org 0x10E7
    LDI16 RP0,0x0001 ; audio.c:75      LDI16 RP0,0x0001
.org 0x10EB
    LDI R1,0x00 ; audio.c:76      LDI R1,0
.org 0x10EE
    PUSH16 RP0 ; audio.c:77      PUSH16 RP0
.org 0x10F0
    CALL 0x11A1 ; audio.c:78      CALL fn_music_start_80
.org 0x10F3
    ADJSP +2 ; audio.c:79      ADJSP +2
.org 0x10F5
    LDI16 RP0,0x0000 ; audio.c:81      LDI16 RP0,0
.org 0x10F9
    LDI16 RP1,0x0008 ; audio.c:83      LDI16 RP1,8
.org 0x10FD
    ADD16 RP3,RP1 ; audio.c:84      ADD16 RP3,RP1
.org 0x10FF
    RET ; audio.c:85      RET
.org 0x1100
    LDI16 RP1,0x0008 ; audio.c:89      LDI16 RP1,8
.org 0x1104
    SUB16 RP3,RP1 ; audio.c:90      SUB16 RP3,RP1
.org 0x1106
    LDI16 RP1,0xA000 ; audio.c:91      LDI16 RP1,0xA000
.org 0x110A
    CMP16 RP3,RP1 ; audio.c:92      CMP16 RP3,RP1
.org 0x110C
    BHS +3 ; audio.c:93      BHS +3
.org 0x110E
    JMP 0x12B3 ; audio.c:94      JMP __frame_fault
.org 0x1111
    CALL 0x1309 ; audio.c:97      CALL c_617564696F5F6972715F73746F70
.org 0x1114
    CALL 0x0FA0 ; audio.c:98      CALL c_61686E385F617564696F5F73746F70
.org 0x1117
    LDI16 RP0,0x0000 ; audio.c:100      LDI16 RP0,0
.org 0x111B
    LDI16 RP1,0x0008 ; audio.c:102      LDI16 RP1,8
.org 0x111F
    ADD16 RP3,RP1 ; audio.c:103      ADD16 RP3,RP1
.org 0x1121
    RET ; audio.c:104      RET
.org 0x1122
    LDI16 RP1,0x0008 ; audio.c:108      LDI16 RP1,8
.org 0x1126
    SUB16 RP3,RP1 ; audio.c:109      SUB16 RP3,RP1
.org 0x1128
    LDI16 RP1,0xA000 ; audio.c:110      LDI16 RP1,0xA000
.org 0x112C
    CMP16 RP3,RP1 ; audio.c:111      CMP16 RP3,RP1
.org 0x112E
    BHS +3 ; audio.c:112      BHS +3
.org 0x1130
    JMP 0x12B3 ; audio.c:113      JMP __frame_fault
.org 0x1133
    LD R0,[0x814C] ; audio.c:116      LD R0,[c_6D757369635F656E61626C6564]
.org 0x1137
    LDI R1,0x00 ; audio.c:117      LDI R1,0
.org 0x113A
    OR R0,R1 ; audio.c:118      OR R0,R1
.org 0x113C
    LDI16 RP0,0x0000 ; audio.c:119      LDI16 RP0,0
.org 0x1140
    BNE +2 ; audio.c:120      BNE +2
.org 0x1142
    INC16 RP0 ; audio.c:121      INC16 RP0
.org 0x1144
    LDI R1,0x00 ; audio.c:122      LDI R1,0
.org 0x1147
    ST [0x814C],R0 ; audio.c:123      ST [c_6D757369635F656E61626C6564+0],R0
.org 0x114B
    LDI16 RP0,0x8010 ; audio.c:124      LDI16 RP0,g_audio_state_0
.org 0x114F
    INC16 RP0 ; audio.c:125      INC16 RP0
.org 0x1151
    PUSH16 RP0 ; audio.c:126      PUSH16 RP0
.org 0x1153
    LD R0,[0x814C] ; audio.c:127      LD R0,[c_6D757369635F656E61626C6564]
.org 0x1157
    LDI R1,0x00 ; audio.c:128      LDI R1,0
.org 0x115A
    LDI R1,0x00 ; audio.c:129      LDI R1,0
.org 0x115D
    POP16 RP1 ; audio.c:130      POP16 RP1
.org 0x115F
    STX [RP1],R0 ; audio.c:131      STX [RP1],R0
.org 0x1161
    LDI16 RP0,0x0000 ; audio.c:133      LDI16 RP0,0
.org 0x1165
    LDI16 RP1,0x0008 ; audio.c:135      LDI16 RP1,8
.org 0x1169
    ADD16 RP3,RP1 ; audio.c:136      ADD16 RP3,RP1
.org 0x116B
    RET ; audio.c:137      RET
.org 0x116C
    LDI16 RP1,0x0008 ; audio.c:141      LDI16 RP1,8
.org 0x1170
    SUB16 RP3,RP1 ; audio.c:142      SUB16 RP3,RP1
.org 0x1172
    LDI16 RP1,0xA000 ; audio.c:143      LDI16 RP1,0xA000
.org 0x1176
    CMP16 RP3,RP1 ; audio.c:144      CMP16 RP3,RP1
.org 0x1178
    BHS +3 ; audio.c:145      BHS +3
.org 0x117A
    JMP 0x12B3 ; audio.c:146      JMP __frame_fault
.org 0x117D
    LDS16 RP0,[SP+2] ; audio.c:147      LDS16 RP0,[SP+2]
.org 0x1180
    STXI [RP3+0],R0 ; audio.c:148      STXI [RP3+0],R0
.org 0x1183
    LDI16 RP0,0x8010 ; audio.c:151      LDI16 RP0,g_audio_state_0
.org 0x1187
    PUSH16 RP0 ; audio.c:152      PUSH16 RP0
.org 0x1189
    LDXI R0,[RP3+0] ; audio.c:153      LDXI R0,[RP3+0]
.org 0x118C
    LDI R1,0x00 ; audio.c:154      LDI R1,0
.org 0x118F
    LDI R1,0x00 ; audio.c:155      LDI R1,0
.org 0x1192
    POP16 RP1 ; audio.c:156      POP16 RP1
.org 0x1194
    STX [RP1],R0 ; audio.c:157      STX [RP1],R0
.org 0x1196
    LDI16 RP0,0x0000 ; audio.c:159      LDI16 RP0,0
.org 0x119A
    LDI16 RP1,0x0008 ; audio.c:161      LDI16 RP1,8
.org 0x119E
    ADD16 RP3,RP1 ; audio.c:162      ADD16 RP3,RP1
.org 0x11A0
    RET ; audio.c:163      RET
.org 0x11A1
    LDI16 RP1,0x0008 ; audio.c:167      LDI16 RP1,8
.org 0x11A5
    SUB16 RP3,RP1 ; audio.c:168      SUB16 RP3,RP1
.org 0x11A7
    LDI16 RP1,0xA000 ; audio.c:169      LDI16 RP1,0xA000
.org 0x11AB
    CMP16 RP3,RP1 ; audio.c:170      CMP16 RP3,RP1
.org 0x11AD
    BHS +3 ; audio.c:171      BHS +3
.org 0x11AF
    JMP 0x12B3 ; audio.c:172      JMP __frame_fault
.org 0x11B2
    LDS16 RP0,[SP+2] ; audio.c:173      LDS16 RP0,[SP+2]
.org 0x11B5
    STXI [RP3+0],R0 ; audio.c:174      STXI [RP3+0],R0
.org 0x11B8
    CALL 0x1309 ; audio.c:177      CALL c_617564696F5F6972715F73746F70
.org 0x11BB
    CALL 0x0FA0 ; audio.c:178      CALL c_61686E385F617564696F5F73746F70
.org 0x11BE
    LDI16 RP0,0x8010 ; audio.c:180      LDI16 RP0,g_audio_state_0
.org 0x11C2
    PUSH16 RP0 ; audio.c:181      PUSH16 RP0
.org 0x11C4
    LDI16 RP0,0x0000 ; audio.c:182      LDI16 RP0,0x0000
.org 0x11C8
    LDI R1,0x00 ; audio.c:183      LDI R1,0
.org 0x11CB
    POP16 RP1 ; audio.c:184      POP16 RP1
.org 0x11CD
    STX [RP1],R0 ; audio.c:185      STX [RP1],R0
.org 0x11CF
    LDI16 RP0,0x8010 ; audio.c:186      LDI16 RP0,g_audio_state_0
.org 0x11D3
    INC16 RP0 ; audio.c:187      INC16 RP0
.org 0x11D5
    PUSH16 RP0 ; audio.c:188      PUSH16 RP0
.org 0x11D7
    LD R0,[0x814C] ; audio.c:189      LD R0,[c_6D757369635F656E61626C6564]
.org 0x11DB
    LDI R1,0x00 ; audio.c:190      LDI R1,0
.org 0x11DE
    LDI R1,0x00 ; audio.c:191      LDI R1,0
.org 0x11E1
    POP16 RP1 ; audio.c:192      POP16 RP1
.org 0x11E3
    STX [RP1],R0 ; audio.c:193      STX [RP1],R0
.org 0x11E5
    LDI16 RP0,0x8010 ; audio.c:194      LDI16 RP0,g_audio_state_0
.org 0x11E9
    INC16 RP0 ; audio.c:195      INC16 RP0
.org 0x11EB
    INC16 RP0 ; audio.c:196      INC16 RP0
.org 0x11ED
    PUSH16 RP0 ; audio.c:197      PUSH16 RP0
.org 0x11EF
    LDI16 RP0,0x0000 ; audio.c:198      LDI16 RP0,0x0000
.org 0x11F3
    LDI R1,0x00 ; audio.c:199      LDI R1,0
.org 0x11F6
    POP16 RP1 ; audio.c:200      POP16 RP1
.org 0x11F8
    STX [RP1],R0 ; audio.c:201      STX [RP1],R0
.org 0x11FA
    LDI16 RP0,0x8010 ; audio.c:203      LDI16 RP0,g_audio_state_0
.org 0x11FE
    LDI16 RP1,0x0003 ; audio.c:204      LDI16 RP1,0x0003
.org 0x1202
    ADD16 RP0,RP1 ; audio.c:205      ADD16 RP0,RP1
.org 0x1204
    PUSH16 RP0 ; audio.c:206      PUSH16 RP0
.org 0x1206
    LDI16 RP0,0x0000 ; audio.c:207      LDI16 RP0,0x0000
.org 0x120A
    LDI R1,0x00 ; audio.c:208      LDI R1,0
.org 0x120D
    POP16 RP1 ; audio.c:209      POP16 RP1
.org 0x120F
    STX [RP1],R0 ; audio.c:210      STX [RP1],R0
.org 0x1211
    LDI16 RP0,0x8010 ; audio.c:211      LDI16 RP0,g_audio_state_0
.org 0x1215
    LDI16 RP1,0x0004 ; audio.c:212      LDI16 RP1,0x0004
.org 0x1219
    ADD16 RP0,RP1 ; audio.c:213      ADD16 RP0,RP1
.org 0x121B
    PUSH16 RP0 ; audio.c:214      PUSH16 RP0
.org 0x121D
    LDI16 RP0,0x0000 ; audio.c:215      LDI16 RP0,0x0000
.org 0x1221
    LDI R1,0x00 ; audio.c:216      LDI R1,0
.org 0x1224
    POP16 RP1 ; audio.c:217      POP16 RP1
.org 0x1226
    STX [RP1],R0 ; audio.c:218      STX [RP1],R0
.org 0x1228
    LDI16 RP0,0x8010 ; audio.c:219      LDI16 RP0,g_audio_state_0
.org 0x122C
    LDI16 RP1,0x0005 ; audio.c:220      LDI16 RP1,0x0005
.org 0x1230
    ADD16 RP0,RP1 ; audio.c:221      ADD16 RP0,RP1
.org 0x1232
    PUSH16 RP0 ; audio.c:222      PUSH16 RP0
.org 0x1234
    LDXI R0,[RP3+0] ; audio.c:223      LDXI R0,[RP3+0]
.org 0x1237
    LDI R1,0x00 ; audio.c:224      LDI R1,0
.org 0x123A
    LDI R1,0x00 ; audio.c:225      LDI R1,0
.org 0x123D
    POP16 RP1 ; audio.c:226      POP16 RP1
.org 0x123F
    STX [RP1],R0 ; audio.c:227      STX [RP1],R0
.org 0x1241
    LDI16 RP0,0x8010 ; audio.c:228      LDI16 RP0,g_audio_state_0
.org 0x1245
    LDI16 RP1,0x0006 ; audio.c:229      LDI16 RP1,0x0006
.org 0x1249
    ADD16 RP0,RP1 ; audio.c:230      ADD16 RP0,RP1
.org 0x124B
    PUSH16 RP0 ; audio.c:231      PUSH16 RP0
.org 0x124D
    LDI16 RP0,0x0000 ; audio.c:232      LDI16 RP0,0x0000
.org 0x1251
    LDI R1,0x00 ; audio.c:233      LDI R1,0
.org 0x1254
    POP16 RP1 ; audio.c:234      POP16 RP1
.org 0x1256
    STX [RP1],R0 ; audio.c:235      STX [RP1],R0
.org 0x1258
    LDI16 RP0,0x0007 ; audio.c:238      LDI16 RP0,0x0007
.org 0x125C
    LDI R1,0x00 ; audio.c:239      LDI R1,0
.org 0x125F
    STXI [RP3+1],R0 ; audio.c:240      STXI [RP3+1],R0
.org 0x1262
    JR +43 ; audio.c:241      JR L_28
.org 0x1264
    LDI16 RP0,0x8010 ; audio.c:243      LDI16 RP0,g_audio_state_0
.org 0x1268
    LDXI R2,[RP3+1] ; audio.c:244      LDXI R2,[RP3+1]
.org 0x126B
    LDI R3,0x00 ; audio.c:245      LDI R3,0
.org 0x126E
    ADD16 RP0,RP1 ; audio.c:246      ADD16 RP0,RP1
.org 0x1270
    PUSH16 RP0 ; audio.c:247      PUSH16 RP0
.org 0x1272
    LDI16 RP0,0x0000 ; audio.c:248      LDI16 RP0,0x0000
.org 0x1276
    LDI R1,0x00 ; audio.c:249      LDI R1,0
.org 0x1279
    POP16 RP1 ; audio.c:250      POP16 RP1
.org 0x127B
    STX [RP1],R0 ; audio.c:251      STX [RP1],R0
.org 0x127D
    LDXI R0,[RP3+1] ; audio.c:253      LDXI R0,[RP3+1]
.org 0x1280
    LDI R1,0x00 ; audio.c:254      LDI R1,0
.org 0x1283
    MOV16 RP2,RP0 ; audio.c:255      MOV16 RP2,RP0
.org 0x1285
    INC16 RP0 ; audio.c:256      INC16 RP0
.org 0x1287
    LDI R1,0x00 ; audio.c:257      LDI R1,0
.org 0x128A
    STXI [RP3+1],R0 ; audio.c:258      STXI [RP3+1],R0
.org 0x128D
    MOV16 RP0,RP2 ; audio.c:259      MOV16 RP0,RP2
.org 0x128F
    LDXI R0,[RP3+1] ; audio.c:261      LDXI R0,[RP3+1]
.org 0x1292
    LDI R1,0x00 ; audio.c:262      LDI R1,0
.org 0x1295
    LDI16 RP1,0x0018 ; audio.c:263      LDI16 RP1,0x0018
.org 0x1299
    CMP16 RP0,RP1 ; audio.c:264      CMP16 RP0,RP1
.org 0x129B
    BLT -57 ; audio.c:265      BLT L_25
.org 0x129D
    LDI16 RP0,0x8010 ; audio.c:271      LDI16 RP0,g_audio_state_0
.org 0x12A1
    PUSH16 RP0 ; audio.c:272      PUSH16 RP0
.org 0x12A3
    CALL 0x12B6 ; audio.c:273      CALL c_617564696F5F6972715F7374617274
.org 0x12A6
    ADJSP +2 ; audio.c:274      ADJSP +2
.org 0x12A8
    LDI16 RP0,0x0000 ; audio.c:276      LDI16 RP0,0
.org 0x12AC
    LDI16 RP1,0x0008 ; audio.c:278      LDI16 RP1,8
.org 0x12B0
    ADD16 RP3,RP1 ; audio.c:279      ADD16 RP3,RP1
.org 0x12B2
    RET ; audio.c:280      RET
.org 0x12B3
    HALT ; audio.c:282      HALT
.org 0x12B4
    JR -3 ; audio.c:283      JR __frame_fault
.org 0x12B6
    DI ; audio_irq.asm:6      DI
.org 0x12B7
    LDS16 RP0,[SP+2] ; audio_irq.asm:7      LDS16 RP0,[SP+2]
.org 0x12BA
    ST16 [0x1761],RP0 ; audio_irq.asm:8      ST16 [audio_state_ptr],RP0
.org 0x12BE
    LDI R0,0x00 ; audio_irq.asm:9      LDI R0,0
.org 0x12C1
    ST [0xF300],R0 ; audio_irq.asm:10      ST [0xF300],R0
.org 0x12C5
    ST [0xF382],R0 ; audio_irq.asm:11      ST [0xF382],R0
.org 0x12C9
    ST [0xF383],R0 ; audio_irq.asm:12      ST [0xF383],R0
.org 0x12CD
    ST [0xF301],R0 ; audio_irq.asm:13      ST [0xF301],R0
.org 0x12D1
    LDI16 RP0,0x2710 ; audio_irq.asm:14      LDI16 RP0,10000
.org 0x12D5
    ST16 [0xF302],RP0 ; audio_irq.asm:15      ST16 [0xF302],RP0
.org 0x12D9
    LDI R0,0x01 ; audio_irq.asm:16      LDI R0,1
.org 0x12DC
    ST [0xF306],R0 ; audio_irq.asm:17      ST [0xF306],R0
.org 0x12E0
    LDI16 RP0,0x1322 ; audio_irq.asm:18      LDI16 RP0,audio_irq_callback
.org 0x12E4
    ST16 [0x800E],RP0 ; audio_irq.asm:19      ST16 [0x800E],RP0
.org 0x12E8
    LDI R0,0x02 ; audio_irq.asm:20      LDI R0,2
.org 0x12EB
    ST [0xF382],R0 ; audio_irq.asm:21      ST [0xF382],R0
.org 0x12EF
    LDI R0,0x07 ; audio_irq.asm:22      LDI R0,7
.org 0x12F2
    ST [0xF300],R0 ; audio_irq.asm:23      ST [0xF300],R0
.org 0x12F6
    LDI R0,0xFF ; audio_irq.asm:24      LDI R0,255
.org 0x12F9
    ST [0xF201],R0 ; audio_irq.asm:25      ST [0xF201],R0
.org 0x12FD
    LDI R0,0x01 ; audio_irq.asm:26      LDI R0,1
.org 0x1300
    ST [0xF200],R0 ; audio_irq.asm:27      ST [0xF200],R0
.org 0x1304
    CALL 0x14E3 ; audio_irq.asm:28      CALL audio_patches
.org 0x1307
    EI ; audio_irq.asm:29      EI
.org 0x1308
    RET ; audio_irq.asm:30      RET
.org 0x1309
    DI ; audio_irq.asm:32      DI
.org 0x130A
    LDI16 RP0,0x0000 ; audio_irq.asm:33      LDI16 RP0,0
.org 0x130E
    ST [0xF300],R0 ; audio_irq.asm:34      ST [0xF300],R0
.org 0x1312
    ST16 [0xF382],RP0 ; audio_irq.asm:35      ST16 [0xF382],RP0
.org 0x1316
    ST16 [0x800E],RP0 ; audio_irq.asm:36      ST16 [0x800E],RP0
.org 0x131A
    LDI R0,0x01 ; audio_irq.asm:37      LDI R0,1
.org 0x131D
    ST [0xF306],R0 ; audio_irq.asm:38      ST [0xF306],R0
.org 0x1321
    RET ; audio_irq.asm:39      RET
.org 0x1322
    LD16 RP3,[0x1761] ; audio_irq.asm:41      LD16 RP3,[audio_state_ptr]
.org 0x1326
    LDXI R0,[RP3+14] ; audio_irq.asm:42      LDXI R0,[RP3+14]
.org 0x1329
    TEST R0,R0 ; audio_irq.asm:43      TEST R0,R0
.org 0x132B
    BEQ +16 ; audio_irq.asm:44      BEQ audio_clock_half
.org 0x132D
    LDI R0,0x00 ; audio_irq.asm:45      LDI R0,0
.org 0x1330
    STXI [RP3+14],R0 ; audio_irq.asm:46      STXI [RP3+14],R0
.org 0x1333
    LDXI R0,[RP3+7] ; audio_irq.asm:47      LDXI R0,[RP3+7]
.org 0x1336
    INC R0 ; audio_irq.asm:48      INC R0
.org 0x1338
    STXI [RP3+7],R0 ; audio_irq.asm:49      STXI [RP3+7],R0
.org 0x133B
    JR +6 ; audio_irq.asm:50      JR audio_clock_done
.org 0x133D
    LDI R0,0x01 ; audio_irq.asm:52      LDI R0,1
.org 0x1340
    STXI [RP3+14],R0 ; audio_irq.asm:53      STXI [RP3+14],R0
.org 0x1343
    LDXI R0,[RP3+4] ; audio_irq.asm:55      LDXI R0,[RP3+4]
.org 0x1346
    TEST R0,R0 ; audio_irq.asm:56      TEST R0,R0
.org 0x1348
    BEQ +25 ; audio_irq.asm:57      BEQ audio_check_sfx
.org 0x134A
    DEC R0 ; audio_irq.asm:58      DEC R0
.org 0x134C
    STXI [RP3+4],R0 ; audio_irq.asm:59      STXI [RP3+4],R0
.org 0x134F
    BEQ +12 ; audio_irq.asm:60      BEQ audio_sfx_end
.org 0x1351
    LDXI R1,[RP3+6] ; audio_irq.asm:61      LDXI R1,[RP3+6]
.org 0x1354
    TEST R1,R1 ; audio_irq.asm:62      TEST R1,R1
.org 0x1356
    BEQ +11 ; audio_irq.asm:63      BEQ audio_check_sfx
.org 0x1358
    CALL 0x14A5 ; audio_irq.asm:64      CALL audio_laser_sweep
.org 0x135B
    JR +6 ; audio_irq.asm:65      JR audio_check_sfx
.org 0x135D
    LDI R4,0x04 ; audio_irq.asm:67      LDI R4,4
.org 0x1360
    CALL 0x14D7 ; audio_irq.asm:68      CALL audio_off
.org 0x1363
    LDX R0,[RP3] ; audio_irq.asm:70      LDX R0,[RP3]
.org 0x1365
    TEST R0,R0 ; audio_irq.asm:71      TEST R0,R0
.org 0x1367
    BEQ +48 ; audio_irq.asm:72      BEQ audio_check_music
.org 0x1369
    LDI R1,0x00 ; audio_irq.asm:73      LDI R1,0
.org 0x136C
    STX [RP3],R1 ; audio_irq.asm:74      STX [RP3],R1
.org 0x136E
    LDI R1,0x08 ; audio_irq.asm:75      LDI R1,8
.org 0x1371
    STXI [RP3+4],R1 ; audio_irq.asm:76      STXI [RP3+4],R1
.org 0x1374
    LDI R1,0x00 ; audio_irq.asm:77      LDI R1,0
.org 0x1377
    STXI [RP3+6],R1 ; audio_irq.asm:78      STXI [RP3+6],R1
.org 0x137A
    LDI R1,0x01 ; audio_irq.asm:79      LDI R1,1
.org 0x137D
    CMP R0,R1 ; audio_irq.asm:80      CMP R0,R1
.org 0x137F
    BNE +3 ; audio_irq.asm:81      BNE audio_sfx_normal
.org 0x1381
    STXI [RP3+6],R1 ; audio_irq.asm:82      STXI [RP3+6],R1
.org 0x1384
    DEC R0 ; audio_irq.asm:84      DEC R0
.org 0x1386
    SHL R0 ; audio_irq.asm:85      SHL R0
.org 0x1388
    SHL R0 ; audio_irq.asm:86      SHL R0
.org 0x138A
    LDI R1,0x00 ; audio_irq.asm:87      LDI R1,0
.org 0x138D
    LDI16 RP1,0x18E3 ; audio_irq.asm:88      LDI16 RP1,audio_sfx_data
.org 0x1391
    ADD16 RP0,RP1 ; audio_irq.asm:89      ADD16 RP0,RP1
.org 0x1393
    LDI R4,0x04 ; audio_irq.asm:90      LDI R4,4
.org 0x1396
    CALL 0x1479 ; audio_irq.asm:91      CALL audio_note
.org 0x1399
    LDXI R0,[RP3+1] ; audio_irq.asm:93      LDXI R0,[RP3+1]
.org 0x139C
    TEST R0,R0 ; audio_irq.asm:94      TEST R0,R0
.org 0x139E
    BNE +43 ; audio_irq.asm:95      BNE audio_phase
.org 0x13A0
    LDI R4,0x00 ; audio_irq.asm:96      LDI R4,0
.org 0x13A3
    CALL 0x14D7 ; audio_irq.asm:97      CALL audio_off
.org 0x13A6
    LDI R4,0x01 ; audio_irq.asm:98      LDI R4,1
.org 0x13A9
    CALL 0x14D7 ; audio_irq.asm:99      CALL audio_off
.org 0x13AC
    LDI R4,0x02 ; audio_irq.asm:100      LDI R4,2
.org 0x13AF
    CALL 0x14D7 ; audio_irq.asm:101      CALL audio_off
.org 0x13B2
    LDI R4,0x03 ; audio_irq.asm:102      LDI R4,3
.org 0x13B5
    CALL 0x14D7 ; audio_irq.asm:103      CALL audio_off
.org 0x13B8
    LDI R4,0x05 ; audio_irq.asm:104      LDI R4,5
.org 0x13BB
    CALL 0x14D7 ; audio_irq.asm:105      CALL audio_off
.org 0x13BE
    LDI R4,0x06 ; audio_irq.asm:106      LDI R4,6
.org 0x13C1
    CALL 0x14D7 ; audio_irq.asm:107      CALL audio_off
.org 0x13C4
    LDI R0,0x00 ; audio_irq.asm:108      LDI R0,0
.org 0x13C7
    STXI [RP3+2],R0 ; audio_irq.asm:109      STXI [RP3+2],R0
.org 0x13CA
    RET ; audio_irq.asm:110      RET
.org 0x13CB
    LDXI R0,[RP3+2] ; audio_irq.asm:112      LDXI R0,[RP3+2]
.org 0x13CE
    TEST R0,R0 ; audio_irq.asm:113      TEST R0,R0
.org 0x13D0
    BEQ +39 ; audio_irq.asm:114      BEQ audio_new_beat
.org 0x13D2
    LDI R1,0x08 ; audio_irq.asm:115      LDI R1,8
.org 0x13D5
    CMP R0,R1 ; audio_irq.asm:116      CMP R0,R1
.org 0x13D7
    BNE +114 ; audio_irq.asm:117      BNE audio_advance
.org 0x13D9
    LDI R4,0x00 ; audio_irq.asm:118      LDI R4,0
.org 0x13DC
    CALL 0x14D7 ; audio_irq.asm:119      CALL audio_off
.org 0x13DF
    LDI R4,0x02 ; audio_irq.asm:120      LDI R4,2
.org 0x13E2
    CALL 0x14D7 ; audio_irq.asm:121      CALL audio_off
.org 0x13E5
    LDI R4,0x03 ; audio_irq.asm:122      LDI R4,3
.org 0x13E8
    CALL 0x14D7 ; audio_irq.asm:123      CALL audio_off
.org 0x13EB
    LDI R4,0x05 ; audio_irq.asm:124      LDI R4,5
.org 0x13EE
    CALL 0x14D7 ; audio_irq.asm:125      CALL audio_off
.org 0x13F1
    LDI R4,0x06 ; audio_irq.asm:126      LDI R4,6
.org 0x13F4
    CALL 0x14D7 ; audio_irq.asm:127      CALL audio_off
.org 0x13F7
    JR +82 ; audio_irq.asm:128      JR audio_advance
.org 0x13F9
    LDXI R0,[RP3+3] ; audio_irq.asm:130      LDXI R0,[RP3+3]
.org 0x13FC
    LDI R1,0x00 ; audio_irq.asm:131      LDI R1,0
.org 0x13FF
    ADD16 RP0,RP0 ; audio_irq.asm:132      ADD16 RP0,RP0
.org 0x1401
    PUSH16 RP0 ; audio_irq.asm:133      PUSH16 RP0
.org 0x1403
    ADD16 RP0,RP0 ; audio_irq.asm:134      ADD16 RP0,RP0
.org 0x1405
    POP16 RP1 ; audio_irq.asm:135      POP16 RP1
.org 0x1407
    ADD16 RP0,RP1 ; audio_irq.asm:136      ADD16 RP0,RP1
.org 0x1409
    LDXI R2,[RP3+5] ; audio_irq.asm:137      LDXI R2,[RP3+5]
.org 0x140C
    TEST R2,R2 ; audio_irq.asm:138      TEST R2,R2
.org 0x140E
    BEQ +6 ; audio_irq.asm:139      BEQ audio_game_song
.org 0x1410
    LDI16 RP1,0x1913 ; audio_irq.asm:140      LDI16 RP1,audio_title_data
.org 0x1414
    JR +4 ; audio_irq.asm:141      JR audio_song_selected
.org 0x1416
    LDI16 RP1,0x1763 ; audio_irq.asm:143      LDI16 RP1,audio_song_data
.org 0x141A
    ADD16 RP0,RP1 ; audio_irq.asm:145      ADD16 RP0,RP1
.org 0x141C
    LDI R4,0x00 ; audio_irq.asm:146      LDI R4,0
.org 0x141F
    CALL 0x145E ; audio_irq.asm:147      CALL audio_packed_note
.org 0x1422
    LDI R4,0x01 ; audio_irq.asm:148      LDI R4,1
.org 0x1425
    CALL 0x145E ; audio_irq.asm:149      CALL audio_packed_note
.org 0x1428
    LDI R4,0x02 ; audio_irq.asm:150      LDI R4,2
.org 0x142B
    CALL 0x145E ; audio_irq.asm:151      CALL audio_packed_note
.org 0x142E
    LDI R4,0x03 ; audio_irq.asm:152      LDI R4,3
.org 0x1431
    CALL 0x145E ; audio_irq.asm:153      CALL audio_packed_note
.org 0x1434
    LDI R4,0x05 ; audio_irq.asm:154      LDI R4,5
.org 0x1437
    CALL 0x145E ; audio_irq.asm:155      CALL audio_packed_note
.org 0x143A
    LDI R4,0x06 ; audio_irq.asm:156      LDI R4,6
.org 0x143D
    CALL 0x145E ; audio_irq.asm:157      CALL audio_packed_note
.org 0x1440
    LDXI R0,[RP3+3] ; audio_irq.asm:159      LDXI R0,[RP3+3]
.org 0x1443
    INC R0 ; audio_irq.asm:160      INC R0
.org 0x1445
    ANDI R0,0x3F ; audio_irq.asm:161      ANDI R0,63
.org 0x1448
    STXI [RP3+3],R0 ; audio_irq.asm:162      STXI [RP3+3],R0
.org 0x144B
    LDXI R0,[RP3+2] ; audio_irq.asm:164      LDXI R0,[RP3+2]
.org 0x144E
    INC R0 ; audio_irq.asm:165      INC R0
.org 0x1450
    LDI R1,0x0C ; audio_irq.asm:166      LDI R1,12
.org 0x1453
    CMP R0,R1 ; audio_irq.asm:167      CMP R0,R1
.org 0x1455
    BNE +3 ; audio_irq.asm:168      BNE audio_store_phase
.org 0x1457
    LDI R0,0x00 ; audio_irq.asm:169      LDI R0,0
.org 0x145A
    STXI [RP3+2],R0 ; audio_irq.asm:171      STXI [RP3+2],R0
.org 0x145D
    RET ; audio_irq.asm:172      RET
.org 0x145E
    LDX R2,[RP0] ; audio_irq.asm:175      LDX R2,[RP0]
.org 0x1460
    INC16 RP0 ; audio_irq.asm:176      INC16 RP0
.org 0x1462
    PUSH16 RP0 ; audio_irq.asm:177      PUSH16 RP0
.org 0x1464
    LDI R1,0x00 ; audio_irq.asm:178      LDI R1,0
.org 0x1467
    MOV R0,R2 ; audio_irq.asm:179      MOV R0,R2
.org 0x1469
    ADD16 RP0,RP0 ; audio_irq.asm:180      ADD16 RP0,RP0
.org 0x146B
    ADD16 RP0,RP0 ; audio_irq.asm:181      ADD16 RP0,RP0
.org 0x146D
    LDI16 RP1,0x1AB3 ; audio_irq.asm:182      LDI16 RP1,audio_note_dictionary
.org 0x1471
    ADD16 RP0,RP1 ; audio_irq.asm:183      ADD16 RP0,RP1
.org 0x1473
    CALL 0x1479 ; audio_irq.asm:184      CALL audio_note
.org 0x1476
    POP16 RP0 ; audio_irq.asm:185      POP16 RP0
.org 0x1478
    RET ; audio_irq.asm:186      RET
.org 0x1479
    ST [0xF202],R4 ; audio_irq.asm:189      ST [0xF202],R4
.org 0x147D
    LDX R2,[RP0] ; audio_irq.asm:190      LDX R2,[RP0]
.org 0x147F
    ST [0xF210],R2 ; audio_irq.asm:191      ST [0xF210],R2
.org 0x1483
    INC16 RP0 ; audio_irq.asm:192      INC16 RP0
.org 0x1485
    LDX R2,[RP0] ; audio_irq.asm:193      LDX R2,[RP0]
.org 0x1487
    ST [0xF211],R2 ; audio_irq.asm:194      ST [0xF211],R2
.org 0x148B
    INC16 RP0 ; audio_irq.asm:195      INC16 RP0
.org 0x148D
    LDX R2,[RP0] ; audio_irq.asm:196      LDX R2,[RP0]
.org 0x148F
    ST [0xF212],R2 ; audio_irq.asm:197      ST [0xF212],R2
.org 0x1493
    INC16 RP0 ; audio_irq.asm:198      INC16 RP0
.org 0x1495
    LDX R2,[RP0] ; audio_irq.asm:199      LDX R2,[RP0]
.org 0x1497
    ST [0xF215],R2 ; audio_irq.asm:200      ST [0xF215],R2
.org 0x149B
    INC16 RP0 ; audio_irq.asm:201      INC16 RP0
.org 0x149D
    LDI R2,0x03 ; audio_irq.asm:202      LDI R2,3
.org 0x14A0
    ST [0xF213],R2 ; audio_irq.asm:203      ST [0xF213],R2
.org 0x14A4
    RET ; audio_irq.asm:204      RET
.org 0x14A5
    SHL R0 ; audio_irq.asm:206      SHL R0
.org 0x14A7
    SHL R0 ; audio_irq.asm:207      SHL R0
.org 0x14A9
    LDI R1,0x00 ; audio_irq.asm:208      LDI R1,0
.org 0x14AC
    LDI16 RP1,0x1A93 ; audio_irq.asm:209      LDI16 RP1,audio_laser_data
.org 0x14B0
    ADD16 RP0,RP1 ; audio_irq.asm:210      ADD16 RP0,RP1
.org 0x14B2
    LDI R4,0x04 ; audio_irq.asm:211      LDI R4,4
.org 0x14B5
    ST [0xF202],R4 ; audio_irq.asm:212      ST [0xF202],R4
.org 0x14B9
    LDX R2,[RP0] ; audio_irq.asm:213      LDX R2,[RP0]
.org 0x14BB
    ST [0xF210],R2 ; audio_irq.asm:214      ST [0xF210],R2
.org 0x14BF
    INC16 RP0 ; audio_irq.asm:215      INC16 RP0
.org 0x14C1
    LDX R2,[RP0] ; audio_irq.asm:216      LDX R2,[RP0]
.org 0x14C3
    ST [0xF211],R2 ; audio_irq.asm:217      ST [0xF211],R2
.org 0x14C7
    INC16 RP0 ; audio_irq.asm:218      INC16 RP0
.org 0x14C9
    LDX R2,[RP0] ; audio_irq.asm:219      LDX R2,[RP0]
.org 0x14CB
    ST [0xF212],R2 ; audio_irq.asm:220      ST [0xF212],R2
.org 0x14CF
    LDI R2,0x01 ; audio_irq.asm:221      LDI R2,1
.org 0x14D2
    ST [0xF213],R2 ; audio_irq.asm:222      ST [0xF213],R2
.org 0x14D6
    RET ; audio_irq.asm:223      RET
.org 0x14D7
    ST [0xF202],R4 ; audio_irq.asm:225      ST [0xF202],R4
.org 0x14DB
    LDI R2,0x04 ; audio_irq.asm:226      LDI R2,4
.org 0x14DE
    ST [0xF213],R2 ; audio_irq.asm:227      ST [0xF213],R2
.org 0x14E2
    RET ; audio_irq.asm:228      RET
.org 0x14E3
    LDI R0,0x00 ; audio_irq.asm:230      LDI R0,0
.org 0x14E6
    ST [0xF202],R0 ; audio_irq.asm:231      ST [0xF202],R0
.org 0x14EA
    LDI R0,0x00 ; audio_irq.asm:232      LDI R0,0
.org 0x14ED
    ST [0xF214],R0 ; audio_irq.asm:233      ST [0xF214],R0
.org 0x14F1
    LDI R0,0x69 ; audio_irq.asm:234      LDI R0,105
.org 0x14F4
    ST [0xF216],R0 ; audio_irq.asm:235      ST [0xF216],R0
.org 0x14F8
    LDI R0,0x20 ; audio_irq.asm:236      LDI R0,32
.org 0x14FB
    ST [0xF217],R0 ; audio_irq.asm:237      ST [0xF217],R0
.org 0x14FF
    LDI R0,0x37 ; audio_irq.asm:238      LDI R0,55
.org 0x1502
    ST [0xF218],R0 ; audio_irq.asm:239      ST [0xF218],R0
.org 0x1506
    LDI R0,0x00 ; audio_irq.asm:240      LDI R0,0
.org 0x1509
    ST [0xF21A],R0 ; audio_irq.asm:241      ST [0xF21A],R0
.org 0x150D
    LDI R0,0x12 ; audio_irq.asm:242      LDI R0,18
.org 0x1510
    ST [0xF21B],R0 ; audio_irq.asm:243      ST [0xF21B],R0
.org 0x1514
    LDI R0,0x96 ; audio_irq.asm:244      LDI R0,150
.org 0x1517
    ST [0xF21C],R0 ; audio_irq.asm:245      ST [0xF21C],R0
.org 0x151B
    LDI R0,0x0C ; audio_irq.asm:246      LDI R0,12
.org 0x151E
    ST [0xF21D],R0 ; audio_irq.asm:247      ST [0xF21D],R0
.org 0x1522
    LDI R0,0x00 ; audio_irq.asm:248      LDI R0,0
.org 0x1525
    ST [0xF21F],R0 ; audio_irq.asm:249      ST [0xF21F],R0
.org 0x1529
    LDI R0,0x12 ; audio_irq.asm:250      LDI R0,18
.org 0x152C
    ST [0xF220],R0 ; audio_irq.asm:251      ST [0xF220],R0
.org 0x1530
    LDI R0,0x96 ; audio_irq.asm:252      LDI R0,150
.org 0x1533
    ST [0xF221],R0 ; audio_irq.asm:253      ST [0xF221],R0
.org 0x1537
    LDI R0,0x0C ; audio_irq.asm:254      LDI R0,12
.org 0x153A
    ST [0xF222],R0 ; audio_irq.asm:255      ST [0xF222],R0
.org 0x153E
    LDI R0,0x01 ; audio_irq.asm:256      LDI R0,1
.org 0x1541
    ST [0xF202],R0 ; audio_irq.asm:257      ST [0xF202],R0
.org 0x1545
    LDI R0,0x00 ; audio_irq.asm:258      LDI R0,0
.org 0x1548
    ST [0xF214],R0 ; audio_irq.asm:259      ST [0xF214],R0
.org 0x154C
    LDI R0,0x80 ; audio_irq.asm:260      LDI R0,128
.org 0x154F
    ST [0xF216],R0 ; audio_irq.asm:261      ST [0xF216],R0
.org 0x1553
    LDI R0,0x10 ; audio_irq.asm:262      LDI R0,16
.org 0x1556
    ST [0xF217],R0 ; audio_irq.asm:263      ST [0xF217],R0
.org 0x155A
    LDI R0,0x1E ; audio_irq.asm:264      LDI R0,30
.org 0x155D
    ST [0xF218],R0 ; audio_irq.asm:265      ST [0xF218],R0
.org 0x1561
    LDI R0,0x00 ; audio_irq.asm:266      LDI R0,0
.org 0x1564
    ST [0xF21A],R0 ; audio_irq.asm:267      ST [0xF21A],R0
.org 0x1568
    LDI R0,0x16 ; audio_irq.asm:268      LDI R0,22
.org 0x156B
    ST [0xF21B],R0 ; audio_irq.asm:269      ST [0xF21B],R0
.org 0x156F
    LDI R0,0xB4 ; audio_irq.asm:270      LDI R0,180
.org 0x1572
    ST [0xF21C],R0 ; audio_irq.asm:271      ST [0xF21C],R0
.org 0x1576
    LDI R0,0x0A ; audio_irq.asm:272      LDI R0,10
.org 0x1579
    ST [0xF21D],R0 ; audio_irq.asm:273      ST [0xF21D],R0
.org 0x157D
    LDI R0,0x00 ; audio_irq.asm:274      LDI R0,0
.org 0x1580
    ST [0xF21F],R0 ; audio_irq.asm:275      ST [0xF21F],R0
.org 0x1584
    LDI R0,0x16 ; audio_irq.asm:276      LDI R0,22
.org 0x1587
    ST [0xF220],R0 ; audio_irq.asm:277      ST [0xF220],R0
.org 0x158B
    LDI R0,0xB4 ; audio_irq.asm:278      LDI R0,180
.org 0x158E
    ST [0xF221],R0 ; audio_irq.asm:279      ST [0xF221],R0
.org 0x1592
    LDI R0,0x0A ; audio_irq.asm:280      LDI R0,10
.org 0x1595
    ST [0xF222],R0 ; audio_irq.asm:281      ST [0xF222],R0
.org 0x1599
    LDI R0,0x02 ; audio_irq.asm:282      LDI R0,2
.org 0x159C
    ST [0xF202],R0 ; audio_irq.asm:283      ST [0xF202],R0
.org 0x15A0
    LDI R0,0x00 ; audio_irq.asm:284      LDI R0,0
.org 0x15A3
    ST [0xF214],R0 ; audio_irq.asm:285      ST [0xF214],R0
.org 0x15A7
    LDI R0,0xAF ; audio_irq.asm:286      LDI R0,175
.org 0x15AA
    ST [0xF216],R0 ; audio_irq.asm:287      ST [0xF216],R0
.org 0x15AE
    LDI R0,0x30 ; audio_irq.asm:288      LDI R0,48
.org 0x15B1
    ST [0xF217],R0 ; audio_irq.asm:289      ST [0xF217],R0
.org 0x15B5
    LDI R0,0x23 ; audio_irq.asm:290      LDI R0,35
.org 0x15B8
    ST [0xF218],R0 ; audio_irq.asm:291      ST [0xF218],R0
.org 0x15BC
    LDI R0,0x00 ; audio_irq.asm:292      LDI R0,0
.org 0x15BF
    ST [0xF21A],R0 ; audio_irq.asm:293      ST [0xF21A],R0
.org 0x15C3
    LDI R0,0x0C ; audio_irq.asm:294      LDI R0,12
.org 0x15C6
    ST [0xF21B],R0 ; audio_irq.asm:295      ST [0xF21B],R0
.org 0x15CA
    LDI R0,0x41 ; audio_irq.asm:296      LDI R0,65
.org 0x15CD
    ST [0xF21C],R0 ; audio_irq.asm:297      ST [0xF21C],R0
.org 0x15D1
    LDI R0,0x0A ; audio_irq.asm:298      LDI R0,10
.org 0x15D4
    ST [0xF21D],R0 ; audio_irq.asm:299      ST [0xF21D],R0
.org 0x15D8
    LDI R0,0x00 ; audio_irq.asm:300      LDI R0,0
.org 0x15DB
    ST [0xF21F],R0 ; audio_irq.asm:301      ST [0xF21F],R0
.org 0x15DF
    LDI R0,0x0C ; audio_irq.asm:302      LDI R0,12
.org 0x15E2
    ST [0xF220],R0 ; audio_irq.asm:303      ST [0xF220],R0
.org 0x15E6
    LDI R0,0x41 ; audio_irq.asm:304      LDI R0,65
.org 0x15E9
    ST [0xF221],R0 ; audio_irq.asm:305      ST [0xF221],R0
.org 0x15ED
    LDI R0,0x0A ; audio_irq.asm:306      LDI R0,10
.org 0x15F0
    ST [0xF222],R0 ; audio_irq.asm:307      ST [0xF222],R0
.org 0x15F4
    LDI R0,0x03 ; audio_irq.asm:308      LDI R0,3
.org 0x15F7
    ST [0xF202],R0 ; audio_irq.asm:309      ST [0xF202],R0
.org 0x15FB
    LDI R0,0x00 ; audio_irq.asm:310      LDI R0,0
.org 0x15FE
    ST [0xF214],R0 ; audio_irq.asm:311      ST [0xF214],R0
.org 0x1602
    LDI R0,0x41 ; audio_irq.asm:312      LDI R0,65
.org 0x1605
    ST [0xF216],R0 ; audio_irq.asm:313      ST [0xF216],R0
.org 0x1609
    LDI R0,0x10 ; audio_irq.asm:314      LDI R0,16
.org 0x160C
    ST [0xF217],R0 ; audio_irq.asm:315      ST [0xF217],R0
.org 0x1610
    LDI R0,0x0F ; audio_irq.asm:316      LDI R0,15
.org 0x1613
    ST [0xF218],R0 ; audio_irq.asm:317      ST [0xF218],R0
.org 0x1617
    LDI R0,0x00 ; audio_irq.asm:318      LDI R0,0
.org 0x161A
    ST [0xF21A],R0 ; audio_irq.asm:319      ST [0xF21A],R0
.org 0x161E
    LDI R0,0x14 ; audio_irq.asm:320      LDI R0,20
.org 0x1621
    ST [0xF21B],R0 ; audio_irq.asm:321      ST [0xF21B],R0
.org 0x1625
    LDI R0,0x6E ; audio_irq.asm:322      LDI R0,110
.org 0x1628
    ST [0xF21C],R0 ; audio_irq.asm:323      ST [0xF21C],R0
.org 0x162C
    LDI R0,0x0F ; audio_irq.asm:324      LDI R0,15
.org 0x162F
    ST [0xF21D],R0 ; audio_irq.asm:325      ST [0xF21D],R0
.org 0x1633
    LDI R0,0x00 ; audio_irq.asm:326      LDI R0,0
.org 0x1636
    ST [0xF21F],R0 ; audio_irq.asm:327      ST [0xF21F],R0
.org 0x163A
    LDI R0,0x14 ; audio_irq.asm:328      LDI R0,20
.org 0x163D
    ST [0xF220],R0 ; audio_irq.asm:329      ST [0xF220],R0
.org 0x1641
    LDI R0,0x6E ; audio_irq.asm:330      LDI R0,110
.org 0x1644
    ST [0xF221],R0 ; audio_irq.asm:331      ST [0xF221],R0
.org 0x1648
    LDI R0,0x0F ; audio_irq.asm:332      LDI R0,15
.org 0x164B
    ST [0xF222],R0 ; audio_irq.asm:333      ST [0xF222],R0
.org 0x164F
    LDI R0,0x04 ; audio_irq.asm:334      LDI R0,4
.org 0x1652
    ST [0xF202],R0 ; audio_irq.asm:335      ST [0xF202],R0
.org 0x1656
    LDI R0,0x00 ; audio_irq.asm:336      LDI R0,0
.org 0x1659
    ST [0xF214],R0 ; audio_irq.asm:337      ST [0xF214],R0
.org 0x165D
    LDI R0,0x80 ; audio_irq.asm:338      LDI R0,128
.org 0x1660
    ST [0xF216],R0 ; audio_irq.asm:339      ST [0xF216],R0
.org 0x1664
    LDI R0,0x20 ; audio_irq.asm:340      LDI R0,32
.org 0x1667
    ST [0xF217],R0 ; audio_irq.asm:341      ST [0xF217],R0
.org 0x166B
    LDI R0,0x4B ; audio_irq.asm:342      LDI R0,75
.org 0x166E
    ST [0xF218],R0 ; audio_irq.asm:343      ST [0xF218],R0
.org 0x1672
    LDI R0,0x00 ; audio_irq.asm:344      LDI R0,0
.org 0x1675
    ST [0xF21A],R0 ; audio_irq.asm:345      ST [0xF21A],R0
.org 0x1679
    LDI R0,0x0C ; audio_irq.asm:346      LDI R0,12
.org 0x167C
    ST [0xF21B],R0 ; audio_irq.asm:347      ST [0xF21B],R0
.org 0x1680
    LDI R0,0x64 ; audio_irq.asm:348      LDI R0,100
.org 0x1683
    ST [0xF21C],R0 ; audio_irq.asm:349      ST [0xF21C],R0
.org 0x1687
    LDI R0,0x0A ; audio_irq.asm:350      LDI R0,10
.org 0x168A
    ST [0xF21D],R0 ; audio_irq.asm:351      ST [0xF21D],R0
.org 0x168E
    LDI R0,0x00 ; audio_irq.asm:352      LDI R0,0
.org 0x1691
    ST [0xF21F],R0 ; audio_irq.asm:353      ST [0xF21F],R0
.org 0x1695
    LDI R0,0x0C ; audio_irq.asm:354      LDI R0,12
.org 0x1698
    ST [0xF220],R0 ; audio_irq.asm:355      ST [0xF220],R0
.org 0x169C
    LDI R0,0x64 ; audio_irq.asm:356      LDI R0,100
.org 0x169F
    ST [0xF221],R0 ; audio_irq.asm:357      ST [0xF221],R0
.org 0x16A3
    LDI R0,0x0A ; audio_irq.asm:358      LDI R0,10
.org 0x16A6
    ST [0xF222],R0 ; audio_irq.asm:359      ST [0xF222],R0
.org 0x16AA
    LDI R0,0x05 ; audio_irq.asm:360      LDI R0,5
.org 0x16AD
    ST [0xF202],R0 ; audio_irq.asm:361      ST [0xF202],R0
.org 0x16B1
    LDI R0,0x00 ; audio_irq.asm:362      LDI R0,0
.org 0x16B4
    ST [0xF214],R0 ; audio_irq.asm:363      ST [0xF214],R0
.org 0x16B8
    LDI R0,0x80 ; audio_irq.asm:364      LDI R0,128
.org 0x16BB
    ST [0xF216],R0 ; audio_irq.asm:365      ST [0xF216],R0
.org 0x16BF
    LDI R0,0x10 ; audio_irq.asm:366      LDI R0,16
.org 0x16C2
    ST [0xF217],R0 ; audio_irq.asm:367      ST [0xF217],R0
.org 0x16C6
    LDI R0,0x5F ; audio_irq.asm:368      LDI R0,95
.org 0x16C9
    ST [0xF218],R0 ; audio_irq.asm:369      ST [0xF218],R0
.org 0x16CD
    LDI R0,0x00 ; audio_irq.asm:370      LDI R0,0
.org 0x16D0
    ST [0xF21A],R0 ; audio_irq.asm:371      ST [0xF21A],R0
.org 0x16D4
    LDI R0,0x08 ; audio_irq.asm:372      LDI R0,8
.org 0x16D7
    ST [0xF21B],R0 ; audio_irq.asm:373      ST [0xF21B],R0
.org 0x16DB
    LDI R0,0x00 ; audio_irq.asm:374      LDI R0,0
.org 0x16DE
    ST [0xF21C],R0 ; audio_irq.asm:375      ST [0xF21C],R0
.org 0x16E2
    LDI R0,0x05 ; audio_irq.asm:376      LDI R0,5
.org 0x16E5
    ST [0xF21D],R0 ; audio_irq.asm:377      ST [0xF21D],R0
.org 0x16E9
    LDI R0,0x00 ; audio_irq.asm:378      LDI R0,0
.org 0x16EC
    ST [0xF21F],R0 ; audio_irq.asm:379      ST [0xF21F],R0
.org 0x16F0
    LDI R0,0x08 ; audio_irq.asm:380      LDI R0,8
.org 0x16F3
    ST [0xF220],R0 ; audio_irq.asm:381      ST [0xF220],R0
.org 0x16F7
    LDI R0,0x00 ; audio_irq.asm:382      LDI R0,0
.org 0x16FA
    ST [0xF221],R0 ; audio_irq.asm:383      ST [0xF221],R0
.org 0x16FE
    LDI R0,0x05 ; audio_irq.asm:384      LDI R0,5
.org 0x1701
    ST [0xF222],R0 ; audio_irq.asm:385      ST [0xF222],R0
.org 0x1705
    LDI R0,0x06 ; audio_irq.asm:386      LDI R0,6
.org 0x1708
    ST [0xF202],R0 ; audio_irq.asm:387      ST [0xF202],R0
.org 0x170C
    LDI R0,0x00 ; audio_irq.asm:388      LDI R0,0
.org 0x170F
    ST [0xF214],R0 ; audio_irq.asm:389      ST [0xF214],R0
.org 0x1713
    LDI R0,0xBE ; audio_irq.asm:390      LDI R0,190
.org 0x1716
    ST [0xF216],R0 ; audio_irq.asm:391      ST [0xF216],R0
.org 0x171A
    LDI R0,0x71 ; audio_irq.asm:392      LDI R0,113
.org 0x171D
    ST [0xF217],R0 ; audio_irq.asm:393      ST [0xF217],R0
.org 0x1721
    LDI R0,0x73 ; audio_irq.asm:394      LDI R0,115
.org 0x1724
    ST [0xF218],R0 ; audio_irq.asm:395      ST [0xF218],R0
.org 0x1728
    LDI R0,0x00 ; audio_irq.asm:396      LDI R0,0
.org 0x172B
    ST [0xF21A],R0 ; audio_irq.asm:397      ST [0xF21A],R0
.org 0x172F
    LDI R0,0x05 ; audio_irq.asm:398      LDI R0,5
.org 0x1732
    ST [0xF21B],R0 ; audio_irq.asm:399      ST [0xF21B],R0
.org 0x1736
    LDI R0,0x00 ; audio_irq.asm:400      LDI R0,0
.org 0x1739
    ST [0xF21C],R0 ; audio_irq.asm:401      ST [0xF21C],R0
.org 0x173D
    LDI R0,0x04 ; audio_irq.asm:402      LDI R0,4
.org 0x1740
    ST [0xF21D],R0 ; audio_irq.asm:403      ST [0xF21D],R0
.org 0x1744
    LDI R0,0x00 ; audio_irq.asm:404      LDI R0,0
.org 0x1747
    ST [0xF21F],R0 ; audio_irq.asm:405      ST [0xF21F],R0
.org 0x174B
    LDI R0,0x05 ; audio_irq.asm:406      LDI R0,5
.org 0x174E
    ST [0xF220],R0 ; audio_irq.asm:407      ST [0xF220],R0
.org 0x1752
    LDI R0,0x00 ; audio_irq.asm:408      LDI R0,0
.org 0x1755
    ST [0xF221],R0 ; audio_irq.asm:409      ST [0xF221],R0
.org 0x1759
    LDI R0,0x04 ; audio_irq.asm:410      LDI R0,4
.org 0x175C
    ST [0xF222],R0 ; audio_irq.asm:411      ST [0xF222],R0
.org 0x1760
    RET ; audio_irq.asm:412      RET
.org 0x1761
    .byte 0x00,0x00
.org 0x1763
    .byte 0x00,0x01,0x02,0x02,0x03,0x02
.org 0x1769
    .byte 0x04,0x01,0x05,0x06,0x02,0x07
.org 0x176F
    .byte 0x08,0x09,0x02,0x02,0x02,0x02
.org 0x1775
    .byte 0x0A,0x09,0x05,0x06,0x02,0x07
.org 0x177B
    .byte 0x08,0x01,0x02,0x02,0x03,0x02
.org 0x1781
    .byte 0x04,0x01,0x05,0x06,0x02,0x07
.org 0x1787
    .byte 0x0B,0x09,0x02,0x02,0x02,0x02
.org 0x178D
    .byte 0x0C,0x09,0x05,0x06,0x02,0x07
.org 0x1793
    .byte 0x0D,0x0E,0x02,0x02,0x03,0x02
.org 0x1799
    .byte 0x0F,0x0E,0x10,0x11,0x02,0x07
.org 0x179F
    .byte 0x12,0x13,0x02,0x02,0x02,0x02
.org 0x17A5
    .byte 0x14,0x13,0x10,0x11,0x02,0x07
.org 0x17AB
    .byte 0x15,0x0E,0x02,0x02,0x03,0x02
.org 0x17B1
    .byte 0x0F,0x0E,0x10,0x11,0x02,0x07
.org 0x17B7
    .byte 0x0D,0x13,0x02,0x02,0x02,0x02
.org 0x17BD
    .byte 0x02,0x13,0x10,0x11,0x02,0x07
.org 0x17C3
    .byte 0x16,0x17,0x02,0x02,0x03,0x02
.org 0x17C9
    .byte 0x0A,0x17,0x18,0x19,0x02,0x07
.org 0x17CF
    .byte 0x12,0x01,0x02,0x02,0x02,0x02
.org 0x17D5
    .byte 0x1A,0x01,0x18,0x19,0x02,0x07
.org 0x17DB
    .byte 0x12,0x17,0x02,0x02,0x03,0x02
.org 0x17E1
    .byte 0x0A,0x17,0x18,0x19,0x02,0x07
.org 0x17E7
    .byte 0x1B,0x01,0x02,0x02,0x02,0x02
.org 0x17ED
    .byte 0x0A,0x01,0x18,0x19,0x02,0x07
.org 0x17F3
    .byte 0x08,0x1C,0x02,0x02,0x03,0x02
.org 0x17F9
    .byte 0x1D,0x1C,0x1E,0x1F,0x02,0x07
.org 0x17FF
    .byte 0x0B,0x20,0x02,0x02,0x02,0x02
.org 0x1805
    .byte 0x21,0x20,0x1E,0x1F,0x02,0x07
.org 0x180B
    .byte 0x0B,0x1C,0x02,0x02,0x03,0x02
.org 0x1811
    .byte 0x1D,0x1C,0x1E,0x1F,0x02,0x07
.org 0x1817
    .byte 0x08,0x20,0x02,0x02,0x02,0x02
.org 0x181D
    .byte 0x02,0x20,0x1E,0x1F,0x02,0x07
.org 0x1823
    .byte 0x0D,0x01,0x02,0x02,0x03,0x02
.org 0x1829
    .byte 0x22,0x01,0x05,0x06,0x02,0x07
.org 0x182F
    .byte 0x0D,0x09,0x02,0x02,0x02,0x02
.org 0x1835
    .byte 0x0F,0x09,0x05,0x06,0x02,0x07
.org 0x183B
    .byte 0x12,0x01,0x02,0x02,0x03,0x02
.org 0x1841
    .byte 0x23,0x01,0x05,0x06,0x02,0x07
.org 0x1847
    .byte 0x15,0x09,0x02,0x02,0x02,0x02
.org 0x184D
    .byte 0x0F,0x09,0x05,0x06,0x02,0x07
.org 0x1853
    .byte 0x16,0x17,0x02,0x02,0x03,0x02
.org 0x1859
    .byte 0x0A,0x17,0x18,0x19,0x02,0x07
.org 0x185F
    .byte 0x12,0x01,0x02,0x02,0x02,0x02
.org 0x1865
    .byte 0x0A,0x01,0x18,0x19,0x02,0x07
.org 0x186B
    .byte 0x16,0x17,0x02,0x02,0x03,0x02
.org 0x1871
    .byte 0x04,0x17,0x18,0x19,0x02,0x07
.org 0x1877
    .byte 0x0B,0x01,0x02,0x02,0x02,0x02
.org 0x187D
    .byte 0x02,0x01,0x18,0x19,0x02,0x07
.org 0x1883
    .byte 0x0B,0x1C,0x02,0x02,0x03,0x02
.org 0x1889
    .byte 0x1D,0x1C,0x1E,0x1F,0x02,0x07
.org 0x188F
    .byte 0x15,0x20,0x02,0x02,0x02,0x02
.org 0x1895
    .byte 0x24,0x20,0x1E,0x1F,0x02,0x07
.org 0x189B
    .byte 0x08,0x1C,0x02,0x02,0x03,0x02
.org 0x18A1
    .byte 0x1D,0x1C,0x1E,0x1F,0x02,0x07
.org 0x18A7
    .byte 0x0B,0x20,0x02,0x02,0x02,0x02
.org 0x18AD
    .byte 0x21,0x20,0x1E,0x1F,0x02,0x07
.org 0x18B3
    .byte 0x00,0x01,0x02,0x02,0x03,0x02
.org 0x18B9
    .byte 0x04,0x01,0x05,0x06,0x02,0x07
.org 0x18BF
    .byte 0x08,0x09,0x02,0x02,0x02,0x02
.org 0x18C5
    .byte 0x25,0x09,0x05,0x06,0x02,0x07
.org 0x18CB
    .byte 0x08,0x01,0x02,0x02,0x03,0x02
.org 0x18D1
    .byte 0x04,0x01,0x05,0x06,0x02,0x07
.org 0x18D7
    .byte 0x00,0x09,0x02,0x02,0x02,0x02
.org 0x18DD
    .byte 0x02,0x09,0x05,0x06,0x02,0x07
.org 0x18E3
    .byte 0xAB,0xE4,0x07,0x5F
.org 0x18E7
    .byte 0x1A,0x84,0x03,0x69
.org 0x18EB
    .byte 0x83,0x70,0x00,0x78
.org 0x18EF
    .byte 0x42,0x38,0x00,0x7D
.org 0x18F3
    .byte 0xD3,0x94,0x05,0x6E
.org 0x18F7
    .byte 0x35,0x08,0x07,0x73
.org 0x18FB
    .byte 0xD4,0x94,0x05,0x6E
.org 0x18FF
    .byte 0x7F,0xB1,0x04,0x69
.org 0x1903
    .byte 0xE7,0x21,0x03,0x64
.org 0x1907
    .byte 0x9A,0xB2,0x00,0x5F
.org 0x190B
    .byte 0x83,0x70,0x00,0x7D
.org 0x190F
    .byte 0xAB,0xE4,0x07,0x73
.org 0x1913
    .byte 0x26,0x27,0x02,0x02,0x28,0x02
.org 0x1919
    .byte 0x29,0x27,0x2A,0x2B,0x02,0x2C
.org 0x191F
    .byte 0x2D,0x2E,0x02,0x02,0x02,0x02
.org 0x1925
    .byte 0x2F,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x192B
    .byte 0x30,0x27,0x02,0x02,0x28,0x02
.org 0x1931
    .byte 0x31,0x27,0x2A,0x2B,0x02,0x2C
.org 0x1937
    .byte 0x2D,0x2E,0x02,0x02,0x02,0x02
.org 0x193D
    .byte 0x29,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x1943
    .byte 0x32,0x33,0x02,0x02,0x28,0x02
.org 0x1949
    .byte 0x34,0x33,0x35,0x36,0x02,0x2C
.org 0x194F
    .byte 0x31,0x37,0x02,0x02,0x02,0x02
.org 0x1955
    .byte 0x38,0x37,0x35,0x36,0x02,0x2C
.org 0x195B
    .byte 0x2F,0x33,0x02,0x02,0x28,0x02
.org 0x1961
    .byte 0x31,0x33,0x35,0x36,0x02,0x2C
.org 0x1967
    .byte 0x34,0x37,0x02,0x02,0x02,0x02
.org 0x196D
    .byte 0x32,0x37,0x35,0x36,0x02,0x2C
.org 0x1973
    .byte 0x39,0x09,0x02,0x02,0x28,0x02
.org 0x1979
    .byte 0x32,0x09,0x3A,0x3B,0x02,0x2C
.org 0x197F
    .byte 0x34,0x33,0x02,0x02,0x02,0x02
.org 0x1985
    .byte 0x30,0x33,0x3A,0x3B,0x02,0x2C
.org 0x198B
    .byte 0x31,0x09,0x02,0x02,0x28,0x02
.org 0x1991
    .byte 0x34,0x09,0x3A,0x3B,0x02,0x2C
.org 0x1997
    .byte 0x32,0x33,0x02,0x02,0x02,0x02
.org 0x199D
    .byte 0x39,0x33,0x3A,0x3B,0x02,0x2C
.org 0x19A3
    .byte 0x26,0x27,0x02,0x02,0x28,0x02
.org 0x19A9
    .byte 0x29,0x27,0x2A,0x2B,0x02,0x2C
.org 0x19AF
    .byte 0x2D,0x2E,0x02,0x02,0x02,0x02
.org 0x19B5
    .byte 0x2F,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x19BB
    .byte 0x2D,0x27,0x02,0x02,0x28,0x02
.org 0x19C1
    .byte 0x29,0x27,0x2A,0x2B,0x02,0x2C
.org 0x19C7
    .byte 0x32,0x2E,0x02,0x02,0x02,0x02
.org 0x19CD
    .byte 0x26,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x19D3
    .byte 0x29,0x27,0x02,0x02,0x28,0x02
.org 0x19D9
    .byte 0x2D,0x27,0x2A,0x2B,0x02,0x2C
.org 0x19DF
    .byte 0x2F,0x2E,0x02,0x02,0x02,0x02
.org 0x19E5
    .byte 0x3C,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x19EB
    .byte 0x38,0x27,0x02,0x02,0x28,0x02
.org 0x19F1
    .byte 0x2F,0x27,0x2A,0x2B,0x02,0x2C
.org 0x19F7
    .byte 0x31,0x2E,0x02,0x02,0x02,0x02
.org 0x19FD
    .byte 0x2D,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x1A03
    .byte 0x34,0x3D,0x02,0x02,0x28,0x02
.org 0x1A09
    .byte 0x31,0x3D,0x35,0x36,0x02,0x2C
.org 0x1A0F
    .byte 0x2F,0x3E,0x02,0x02,0x02,0x02
.org 0x1A15
    .byte 0x3F,0x3E,0x35,0x36,0x02,0x2C
.org 0x1A1B
    .byte 0x3C,0x3D,0x02,0x02,0x28,0x02
.org 0x1A21
    .byte 0x2F,0x3D,0x35,0x36,0x02,0x2C
.org 0x1A27
    .byte 0x31,0x3E,0x02,0x02,0x02,0x02
.org 0x1A2D
    .byte 0x34,0x3E,0x35,0x36,0x02,0x2C
.org 0x1A33
    .byte 0x2D,0x09,0x02,0x02,0x28,0x02
.org 0x1A39
    .byte 0x30,0x09,0x3A,0x3B,0x02,0x2C
.org 0x1A3F
    .byte 0x38,0x33,0x02,0x02,0x02,0x02
.org 0x1A45
    .byte 0x3F,0x33,0x3A,0x3B,0x02,0x2C
.org 0x1A4B
    .byte 0x38,0x09,0x02,0x02,0x28,0x02
.org 0x1A51
    .byte 0x30,0x09,0x3A,0x3B,0x02,0x2C
.org 0x1A57
    .byte 0x31,0x33,0x02,0x02,0x02,0x02
.org 0x1A5D
    .byte 0x34,0x33,0x3A,0x3B,0x02,0x2C
.org 0x1A63
    .byte 0x29,0x27,0x02,0x02,0x28,0x02
.org 0x1A69
    .byte 0x2D,0x27,0x2A,0x2B,0x02,0x2C
.org 0x1A6F
    .byte 0x2F,0x2E,0x02,0x02,0x02,0x02
.org 0x1A75
    .byte 0x30,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x1A7B
    .byte 0x31,0x27,0x02,0x02,0x28,0x02
.org 0x1A81
    .byte 0x2D,0x27,0x2A,0x2B,0x02,0x2C
.org 0x1A87
    .byte 0x29,0x2E,0x02,0x02,0x02,0x02
.org 0x1A8D
    .byte 0x26,0x2E,0x2A,0x2B,0x02,0x2C
.org 0x1A93
    .byte 0x7A,0xC8,0x00,0x00,0x9A,0x0B,0x01,0x00,0x35,0x65,0x01,0x00,0xD0,0xDC,0x01,0x00,0x78,0x7C,0x02,0x00,0x96,0x51,0x03,0x00,0x10,0x6E,0x04,0x00,0xCA,0xE9,0x05,0x00
.org 0x1AB3
    .byte 0x6A,0xCA,0x02,0x4C
.org 0x1AB7
    .byte 0x4D,0x59,0x00,0x41
.org 0x1ABB
    .byte 0x00,0x00,0x00,0x00
.org 0x1ABF
    .byte 0x4D,0x59,0x00,0x46
.org 0x1AC3
    .byte 0x1A,0x84,0x03,0x3E
.org 0x1AC7
    .byte 0x0D,0xC2,0x01,0x25
.org 0x1ACB
    .byte 0x34,0x17,0x02,0x20
.org 0x1ACF
    .byte 0xF0,0xF8,0x04,0x1C
.org 0x1AD3
    .byte 0x69,0x2E,0x04,0x4C
.org 0x1AD7
    .byte 0xCD,0x85,0x00,0x41
.org 0x1ADB
    .byte 0x7E,0xB1,0x04,0x3E
.org 0x1ADF
    .byte 0xE7,0x21,0x03,0x4C
.org 0x1AE3
    .byte 0x96,0x51,0x03,0x3E
.org 0x1AE7
    .byte 0x1A,0x84,0x03,0x4C
.org 0x1AEB
    .byte 0x18,0x4B,0x00,0x41
.org 0x1AEF
    .byte 0x69,0x2E,0x04,0x3E
.org 0x1AF3
    .byte 0x35,0x65,0x01,0x25
.org 0x1AF7
    .byte 0x0D,0xC2,0x01,0x20
.org 0x1AFB
    .byte 0xD3,0x94,0x05,0x4C
.org 0x1AFF
    .byte 0x83,0x70,0x00,0x41
.org 0x1B03
    .byte 0xA1,0x44,0x05,0x3E
.org 0x1B07
    .byte 0x7E,0xB1,0x04,0x4C
.org 0x1B0B
    .byte 0xA0,0xB9,0x03,0x4C
.org 0x1B0F
    .byte 0x9A,0x3B,0x00,0x41
.org 0x1B13
    .byte 0x60,0x2C,0x01,0x25
.org 0x1B17
    .byte 0x35,0x65,0x01,0x20
.org 0x1B1B
    .byte 0xCD,0x43,0x06,0x3E
.org 0x1B1F
    .byte 0x0F,0x6E,0x04,0x4C
.org 0x1B23
    .byte 0xE7,0x42,0x00,0x41
.org 0x1B27
    .byte 0xA0,0xB9,0x03,0x3E
.org 0x1B2B
    .byte 0x28,0x51,0x01,0x25
.org 0x1B2F
    .byte 0xF3,0x90,0x01,0x20
.org 0x1B33
    .byte 0x3D,0x64,0x00,0x41
.org 0x1B37
    .byte 0x51,0xA2,0x02,0x3E
.org 0x1B3B
    .byte 0x6A,0xCA,0x02,0x3E
.org 0x1B3F
    .byte 0xF0,0xF8,0x04,0x3E
.org 0x1B43
    .byte 0x0F,0x6E,0x04,0x3E
.org 0x1B47
    .byte 0xD3,0x94,0x05,0x3E
.org 0x1B4B
    .byte 0x6A,0xCA,0x02,0x4E
.org 0x1B4F
    .byte 0x9A,0xB2,0x00,0x41
.org 0x1B53
    .byte 0x4D,0x59,0x00,0x44
.org 0x1B57
    .byte 0x1B,0x84,0x03,0x4E
.org 0x1B5B
    .byte 0x0D,0xC2,0x01,0x26
.org 0x1B5F
    .byte 0x35,0x17,0x02,0x20
.org 0x1B63
    .byte 0xD4,0x94,0x05,0x19
.org 0x1B67
    .byte 0x69,0x2E,0x04,0x4E
.org 0x1B6B
    .byte 0x9A,0x0B,0x01,0x41
.org 0x1B6F
    .byte 0xD4,0x94,0x05,0x4E
.org 0x1B73
    .byte 0xA2,0x44,0x05,0x4E
.org 0x1B77
    .byte 0x7F,0xB1,0x04,0x4E
.org 0x1B7B
    .byte 0xE7,0x21,0x03,0x4E
.org 0x1B7F
    .byte 0x7A,0xC8,0x00,0x41
.org 0x1B83
    .byte 0xA1,0xB9,0x03,0x4E
.org 0x1B87
    .byte 0xD0,0xDC,0x01,0x26
.org 0x1B8B
    .byte 0xC0,0x58,0x02,0x20
.org 0x1B8F
    .byte 0x60,0x2C,0x01,0x41
.org 0x1B93
    .byte 0xCE,0x43,0x06,0x4E
.org 0x1B97
    .byte 0x51,0xA2,0x02,0x4E
.org 0x1B9B
    .byte 0x29,0x51,0x01,0x26
.org 0x1B9F
    .byte 0xF4,0x90,0x01,0x20
.org 0x1BA3
    .byte 0x36,0x08,0x07,0x4E
.org 0x1BA7
    .byte 0x68,0xEE,0x00,0x41
.org 0x1BAB
    .byte 0x35,0x65,0x01,0x41
.org 0x1BAF
    .byte 0x42,0x73,0x07,0x4E
.org 0x1BB3
    RET ; boss.c:44      RET
.org 0x1BB4
    LDI16 RP1,0x0008 ; boss.c:48      LDI16 RP1,8
.org 0x1BB8
    SUB16 RP3,RP1 ; boss.c:49      SUB16 RP3,RP1
.org 0x1BBA
    LDI16 RP1,0xA000 ; boss.c:50      LDI16 RP1,0xA000
.org 0x1BBE
    CMP16 RP3,RP1 ; boss.c:51      CMP16 RP3,RP1
.org 0x1BC0
    BHS +3 ; boss.c:52      BHS +3
.org 0x1BC2
    JMP 0x229E ; boss.c:53      JMP __frame_fault
.org 0x1BC5
    LDI16 RP0,0x0000 ; boss.c:56      LDI16 RP0,0x0000
.org 0x1BC9
    LDI R1,0x00 ; boss.c:57      LDI R1,0
.org 0x1BCC
    ST [0x8028],R0 ; boss.c:58      ST [c_626F73735F6870+0],R0
.org 0x1BD0
    LDI16 RP0,0x0000 ; boss.c:59      LDI16 RP0,0x0000
.org 0x1BD4
    LDI R1,0x00 ; boss.c:60      LDI R1,0
.org 0x1BD7
    ST [0x8029],R0 ; boss.c:61      ST [c_626F73735F6D6178+0],R0
.org 0x1BDB
    LDI16 RP0,0x0000 ; boss.c:62      LDI16 RP0,0x0000
.org 0x1BDF
    LDI R1,0x00 ; boss.c:63      LDI R1,0
.org 0x1BE2
    ST [0x802A],R0 ; boss.c:64      ST [c_626F73735F7068617365+0],R0
.org 0x1BE6
    LDI16 RP0,0x0000 ; boss.c:65      LDI16 RP0,0x0000
.org 0x1BEA
    LDI R1,0x00 ; boss.c:66      LDI R1,0
.org 0x1BED
    ST [0x802B],R0 ; boss.c:67      ST [c_626F73735F7761726E696E67+0],R0
.org 0x1BF1
    LDI16 RP0,0x0000 ; boss.c:68      LDI16 RP0,0x0000
.org 0x1BF5
    LDI R1,0x00 ; boss.c:69      LDI R1,0
.org 0x1BF8
    ST [0x802C],R0 ; boss.c:70      ST [c_626F73735F6B696E64+0],R0
.org 0x1BFC
    LD R0,[0x8146] ; boss.c:71      LD R0,[c_6C6576656C]
.org 0x1C00
    LDI R1,0x00 ; boss.c:72      LDI R1,0
.org 0x1C03
    LDI16 RP1,0x0005 ; boss.c:73      LDI16 RP1,0x0005
.org 0x1C07
    CALL 0x22BA ; boss.c:74      CALL __sdiv
.org 0x1C0A
    MOV16 RP0,RP2 ; boss.c:75      MOV16 RP0,RP2
.org 0x1C0C
    OR R0,R1 ; boss.c:76      OR R0,R1
.org 0x1C0E
    BNE +35 ; boss.c:77      BNE L_6
.org 0x1C10
    LD R0,[0x8146] ; boss.c:79      LD R0,[c_6C6576656C]
.org 0x1C14
    LDI R1,0x00 ; boss.c:80      LDI R1,0
.org 0x1C17
    LDI16 RP1,0x0019 ; boss.c:81      LDI16 RP1,0x0019
.org 0x1C1B
    CMP16 RP0,RP1 ; boss.c:82      CMP16 RP0,RP1
.org 0x1C1D
    LDI16 RP0,0x0001 ; boss.c:83      LDI16 RP0,1
.org 0x1C21
    BGT +4 ; boss.c:84      BGT +4
.org 0x1C23
    LDI16 RP0,0x0000 ; boss.c:85      LDI16 RP0,0
.org 0x1C27
    OR R0,R1 ; boss.c:86      OR R0,R1
.org 0x1C29
    LDI16 RP0,0x0000 ; boss.c:87      LDI16 RP0,0
.org 0x1C2D
    BEQ +2 ; boss.c:88      BEQ +2
.org 0x1C2F
    INC16 RP0 ; boss.c:89      INC16 RP0
.org 0x1C31
    JR +4 ; boss.c:90      JR L_7
.org 0x1C33
    LDI16 RP0,0x0001 ; boss.c:92      LDI16 RP0,1
.org 0x1C37
    OR R0,R1 ; boss.c:94      OR R0,R1
.org 0x1C39
    BEQ +6 ; boss.c:95      BEQ L_4
.org 0x1C3B
    LDI16 RP0,0x0000 ; boss.c:97      LDI16 RP0,0
.org 0x1C3F
    JR +109 ; boss.c:98      JR L_1
.org 0x1C41
    LD R0,[0x8146] ; boss.c:100      LD R0,[c_6C6576656C]
.org 0x1C45
    LDI R1,0x00 ; boss.c:101      LDI R1,0
.org 0x1C48
    LDI16 RP1,0x0005 ; boss.c:102      LDI16 RP1,0x0005
.org 0x1C4C
    CALL 0x22BA ; boss.c:103      CALL __sdiv
.org 0x1C4F
    DEC16 RP0 ; boss.c:104      DEC16 RP0
.org 0x1C51
    LDI R1,0x00 ; boss.c:105      LDI R1,0
.org 0x1C54
    ST [0x802C],R0 ; boss.c:106      ST [c_626F73735F6B696E64+0],R0
.org 0x1C58
    LDI16 RP0,0x0030 ; boss.c:107      LDI16 RP0,0x0030
.org 0x1C5C
    PUSH16 RP0 ; boss.c:108      PUSH16 RP0
.org 0x1C5E
    LD R0,[0x802C] ; boss.c:109      LD R0,[c_626F73735F6B696E64]
.org 0x1C62
    LDI R1,0x00 ; boss.c:110      LDI R1,0
.org 0x1C65
    LDI16 RP1,0x000C ; boss.c:111      LDI16 RP1,0x000C
.org 0x1C69
    CALL 0x22A1 ; boss.c:112      CALL __mul
.org 0x1C6C
    MOV16 RP1,RP0 ; boss.c:113      MOV16 RP1,RP0
.org 0x1C6E
    POP16 RP0 ; boss.c:114      POP16 RP0
.org 0x1C70
    ADD16 RP0,RP1 ; boss.c:115      ADD16 RP0,RP1
.org 0x1C72
    LDI R1,0x00 ; boss.c:116      LDI R1,0
.org 0x1C75
    ST [0x8028],R0 ; boss.c:117      ST [c_626F73735F6870+0],R0
.org 0x1C79
    LD R0,[0x8028] ; boss.c:118      LD R0,[c_626F73735F6870]
.org 0x1C7D
    LDI R1,0x00 ; boss.c:119      LDI R1,0
.org 0x1C80
    LDI R1,0x00 ; boss.c:120      LDI R1,0
.org 0x1C83
    ST [0x8029],R0 ; boss.c:121      ST [c_626F73735F6D6178+0],R0
.org 0x1C87
    LDI16 RP0,0x0090 ; boss.c:122      LDI16 RP0,0x0090
.org 0x1C8B
    ST16 [0x802D],RP0 ; boss.c:123      ST16 [c_626F73735F78+0],RP0
.org 0x1C8F
    LDI16 RP0,0x002A ; boss.c:124      LDI16 RP0,0x002A
.org 0x1C93
    ST16 [0x802F],RP0 ; boss.c:125      ST16 [c_626F73735F79+0],RP0
.org 0x1C97
    LDI16 RP0,0x0001 ; boss.c:126      LDI16 RP0,0x0001
.org 0x1C9B
    ST16 [0x8031],RP0 ; boss.c:127      ST16 [g_direction_9+0],RP0
.org 0x1C9F
    LDI16 RP0,0x0028 ; boss.c:128      LDI16 RP0,0x0028
.org 0x1CA3
    LDI R1,0x00 ; boss.c:129      LDI R1,0
.org 0x1CA6
    ST [0x8033],R0 ; boss.c:130      ST [g_cooldown_11+0],R0
.org 0x1CAA
    LDI16 RP0,0x0000 ; boss.c:132      LDI16 RP0,0
.org 0x1CAE
    LDI16 RP1,0x0008 ; boss.c:134      LDI16 RP1,8
.org 0x1CB2
    ADD16 RP3,RP1 ; boss.c:135      ADD16 RP3,RP1
.org 0x1CB4
    RET ; boss.c:136      RET
.org 0x1CB5
    LDI16 RP1,0x000A ; boss.c:140      LDI16 RP1,10
.org 0x1CB9
    SUB16 RP3,RP1 ; boss.c:141      SUB16 RP3,RP1
.org 0x1CBB
    LDI16 RP1,0xA000 ; boss.c:142      LDI16 RP1,0xA000
.org 0x1CBF
    CMP16 RP3,RP1 ; boss.c:143      CMP16 RP3,RP1
.org 0x1CC1
    BHS +3 ; boss.c:144      BHS +3
.org 0x1CC3
    JMP 0x229E ; boss.c:145      JMP __frame_fault
.org 0x1CC6
    LD R0,[0x8028] ; boss.c:148      LD R0,[c_626F73735F6870]
.org 0x1CCA
    LDI R1,0x00 ; boss.c:149      LDI R1,0
.org 0x1CCD
    OR R0,R1 ; boss.c:150      OR R0,R1
.org 0x1CCF
    LDI16 RP0,0x0000 ; boss.c:151      LDI16 RP0,0
.org 0x1CD3
    BNE +2 ; boss.c:152      BNE +2
.org 0x1CD5
    INC16 RP0 ; boss.c:153      INC16 RP0
.org 0x1CD7
    OR R0,R1 ; boss.c:154      OR R0,R1
.org 0x1CD9
    BEQ +7 ; boss.c:155      BEQ L_11
.org 0x1CDB
    LDI16 RP0,0x0000 ; boss.c:157      LDI16 RP0,0
.org 0x1CDF
    JMP 0x1F2E ; boss.c:158      JMP L_8
.org 0x1CE2
    LD R0,[0x8028] ; boss.c:161      LD R0,[c_626F73735F6870]
.org 0x1CE6
    LDI R1,0x00 ; boss.c:162      LDI R1,0
.org 0x1CE9
    PUSH16 RP0 ; boss.c:163      PUSH16 RP0
.org 0x1CEB
    LD R0,[0x8029] ; boss.c:164      LD R0,[c_626F73735F6D6178]
.org 0x1CEF
    LDI R1,0x00 ; boss.c:165      LDI R1,0
.org 0x1CF2
    LDI16 RP1,0x0003 ; boss.c:166      LDI16 RP1,0x0003
.org 0x1CF6
    CALL 0x22BA ; boss.c:167      CALL __sdiv
.org 0x1CF9
    MOV16 RP1,RP0 ; boss.c:168      MOV16 RP1,RP0
.org 0x1CFB
    POP16 RP0 ; boss.c:169      POP16 RP0
.org 0x1CFD
    CMP16 RP0,RP1 ; boss.c:170      CMP16 RP0,RP1
.org 0x1CFF
    BGT +6 ; boss.c:171      BGT L_13
.org 0x1D01
    LDI16 RP0,0x0002 ; boss.c:173      LDI16 RP0,0x0002
.org 0x1D05
    JR +45 ; boss.c:174      JR L_14
.org 0x1D07
    LD R0,[0x8028] ; boss.c:176      LD R0,[c_626F73735F6870]
.org 0x1D0B
    LDI R1,0x00 ; boss.c:177      LDI R1,0
.org 0x1D0E
    PUSH16 RP0 ; boss.c:178      PUSH16 RP0
.org 0x1D10
    LD R0,[0x8029] ; boss.c:179      LD R0,[c_626F73735F6D6178]
.org 0x1D14
    LDI R1,0x00 ; boss.c:180      LDI R1,0
.org 0x1D17
    SHL R0 ; boss.c:181      SHL R0
.org 0x1D19
    RCL R1 ; boss.c:182      RCL R1
.org 0x1D1B
    LDI16 RP1,0x0003 ; boss.c:183      LDI16 RP1,0x0003
.org 0x1D1F
    CALL 0x22BA ; boss.c:184      CALL __sdiv
.org 0x1D22
    MOV16 RP1,RP0 ; boss.c:185      MOV16 RP1,RP0
.org 0x1D24
    POP16 RP0 ; boss.c:186      POP16 RP0
.org 0x1D26
    CMP16 RP0,RP1 ; boss.c:187      CMP16 RP0,RP1
.org 0x1D28
    BGT +6 ; boss.c:188      BGT L_15
.org 0x1D2A
    LDI16 RP0,0x0001 ; boss.c:190      LDI16 RP0,0x0001
.org 0x1D2E
    JR +4 ; boss.c:191      JR L_16
.org 0x1D30
    LDI16 RP0,0x0000 ; boss.c:193      LDI16 RP0,0x0000
.org 0x1D34
    LDI R1,0x00 ; boss.c:196      LDI R1,0
.org 0x1D37
    ST [0x802A],R0 ; boss.c:197      ST [c_626F73735F7068617365+0],R0
.org 0x1D3B
    LD16 RP0,[0x814F] ; boss.c:199      LD16 RP0,[c_7469636B]
.org 0x1D3F
    ANDI R0,0x01 ; boss.c:200      ANDI R0,1
.org 0x1D42
    LDI R1,0x00 ; boss.c:201      LDI R1,0
.org 0x1D45
    OR R0,R1 ; boss.c:202      OR R0,R1
.org 0x1D47
    BNE +98 ; boss.c:203      BNE L_17
.org 0x1D49
    LD16 RP0,[0x802D] ; boss.c:205      LD16 RP0,[c_626F73735F78]
.org 0x1D4D
    PUSH16 RP0 ; boss.c:206      PUSH16 RP0
.org 0x1D4F
    LD16 RP0,[0x8031] ; boss.c:207      LD16 RP0,[g_direction_9]
.org 0x1D53
    PUSH16 RP0 ; boss.c:208      PUSH16 RP0
.org 0x1D55
    LDI16 RP0,0x0001 ; boss.c:209      LDI16 RP0,0x0001
.org 0x1D59
    LD R2,[0x802A] ; boss.c:210      LD R2,[c_626F73735F7068617365]
.org 0x1D5D
    LDI R3,0x00 ; boss.c:211      LDI R3,0
.org 0x1D60
    ADD16 RP0,RP1 ; boss.c:212      ADD16 RP0,RP1
.org 0x1D62
    MOV16 RP1,RP0 ; boss.c:213      MOV16 RP1,RP0
.org 0x1D64
    POP16 RP0 ; boss.c:214      POP16 RP0
.org 0x1D66
    CALL 0x22A1 ; boss.c:215      CALL __mul
.org 0x1D69
    MOV16 RP1,RP0 ; boss.c:216      MOV16 RP1,RP0
.org 0x1D6B
    POP16 RP0 ; boss.c:217      POP16 RP0
.org 0x1D6D
    ADD16 RP0,RP1 ; boss.c:218      ADD16 RP0,RP1
.org 0x1D6F
    ST16 [0x802D],RP0 ; boss.c:219      ST16 [c_626F73735F78+0],RP0
.org 0x1D73
    LD16 RP0,[0x802D] ; boss.c:220      LD16 RP0,[c_626F73735F78]
.org 0x1D77
    LDI16 RP1,0x0008 ; boss.c:221      LDI16 RP1,0x0008
.org 0x1D7B
    CMP16 RP0,RP1 ; boss.c:222      CMP16 RP0,RP1
.org 0x1D7D
    BGT +16 ; boss.c:223      BGT L_20
.org 0x1D7F
    LDI16 RP0,0x0008 ; boss.c:225      LDI16 RP0,0x0008
.org 0x1D83
    ST16 [0x802D],RP0 ; boss.c:226      ST16 [c_626F73735F78+0],RP0
.org 0x1D87
    LDI16 RP0,0x0001 ; boss.c:227      LDI16 RP0,0x0001
.org 0x1D8B
    ST16 [0x8031],RP0 ; boss.c:228      ST16 [g_direction_9+0],RP0
.org 0x1D8F
    LD16 RP0,[0x802D] ; boss.c:231      LD16 RP0,[c_626F73735F78]
.org 0x1D93
    LDI16 RP1,0x0118 ; boss.c:232      LDI16 RP1,0x0118
.org 0x1D97
    CMP16 RP0,RP1 ; boss.c:233      CMP16 RP0,RP1
.org 0x1D99
    BLT +16 ; boss.c:234      BLT L_23
.org 0x1D9B
    LDI16 RP0,0x0118 ; boss.c:236      LDI16 RP0,0x0118
.org 0x1D9F
    ST16 [0x802D],RP0 ; boss.c:237      ST16 [c_626F73735F78+0],RP0
.org 0x1DA3
    LDI16 RP0,0xFFFF ; boss.c:238      LDI16 RP0,0xFFFF
.org 0x1DA7
    ST16 [0x8031],RP0 ; boss.c:239      ST16 [g_direction_9+0],RP0
.org 0x1DAB
    LD R0,[0x8033] ; boss.c:245      LD R0,[g_cooldown_11]
.org 0x1DAF
    LDI R1,0x00 ; boss.c:246      LDI R1,0
.org 0x1DB2
    OR R0,R1 ; boss.c:247      OR R0,R1
.org 0x1DB4
    BEQ +20 ; boss.c:248      BEQ L_26
.org 0x1DB6
    LD R0,[0x8033] ; boss.c:250      LD R0,[g_cooldown_11]
.org 0x1DBA
    LDI R1,0x00 ; boss.c:251      LDI R1,0
.org 0x1DBD
    MOV16 RP2,RP0 ; boss.c:252      MOV16 RP2,RP0
.org 0x1DBF
    DEC16 RP0 ; boss.c:253      DEC16 RP0
.org 0x1DC1
    LDI R1,0x00 ; boss.c:254      LDI R1,0
.org 0x1DC4
    ST [0x8033],R0 ; boss.c:255      ST [g_cooldown_11+0],R0
.org 0x1DC8
    MOV16 RP0,RP2 ; boss.c:256      MOV16 RP0,RP2
.org 0x1DCA
    LD R0,[0x8033] ; boss.c:259      LD R0,[g_cooldown_11]
.org 0x1DCE
    LDI R1,0x00 ; boss.c:260      LDI R1,0
.org 0x1DD1
    LDI16 RP1,0x000A ; boss.c:261      LDI16 RP1,0x000A
.org 0x1DD5
    CMP16 RP0,RP1 ; boss.c:262      CMP16 RP0,RP1
.org 0x1DD7
    LDI16 RP0,0x0001 ; boss.c:263      LDI16 RP0,1
.org 0x1DDB
    BLE +4 ; boss.c:264      BLE +4
.org 0x1DDD
    LDI16 RP0,0x0000 ; boss.c:265      LDI16 RP0,0
.org 0x1DE1
    LDI R1,0x00 ; boss.c:266      LDI R1,0
.org 0x1DE4
    ST [0x802B],R0 ; boss.c:267      ST [c_626F73735F7761726E696E67+0],R0
.org 0x1DE8
    LD R0,[0x8033] ; boss.c:269      LD R0,[g_cooldown_11]
.org 0x1DEC
    LDI R1,0x00 ; boss.c:270      LDI R1,0
.org 0x1DEF
    OR R0,R1 ; boss.c:271      OR R0,R1
.org 0x1DF1
    LDI16 RP0,0x0000 ; boss.c:272      LDI16 RP0,0
.org 0x1DF5
    BNE +2 ; boss.c:273      BNE +2
.org 0x1DF7
    INC16 RP0 ; boss.c:274      INC16 RP0
.org 0x1DF9
    OR R0,R1 ; boss.c:275      OR R0,R1
.org 0x1DFB
    BNE +3 ; boss.c:276      BNE +3
.org 0x1DFD
    JMP 0x1F2A ; boss.c:277      JMP L_28
.org 0x1E00
    LD16 RP0,[0x802D] ; boss.c:279      LD16 RP0,[c_626F73735F78]
.org 0x1E04
    LDI16 RP1,0x0008 ; boss.c:280      LDI16 RP1,0x0008
.org 0x1E08
    ADD16 RP0,RP1 ; boss.c:281      ADD16 RP0,RP1
.org 0x1E0A
    PUSH16 RP0 ; boss.c:282      PUSH16 RP0
.org 0x1E0C
    CALL 0x215E ; boss.c:283      CALL fn_egg_78
.org 0x1E0F
    ADJSP +2 ; boss.c:284      ADJSP +2
.org 0x1E11
    LD R0,[0x802A] ; boss.c:286      LD R0,[c_626F73735F7068617365]
.org 0x1E15
    LDI R1,0x00 ; boss.c:287      LDI R1,0
.org 0x1E18
    OR R0,R1 ; boss.c:288      OR R0,R1
.org 0x1E1A
    BNE +35 ; boss.c:289      BNE L_33
.org 0x1E1C
    LD R0,[0x802C] ; boss.c:291      LD R0,[c_626F73735F6B696E64]
.org 0x1E20
    LDI R1,0x00 ; boss.c:292      LDI R1,0
.org 0x1E23
    LDI16 RP1,0x0002 ; boss.c:293      LDI16 RP1,0x0002
.org 0x1E27
    CMP16 RP0,RP1 ; boss.c:294      CMP16 RP0,RP1
.org 0x1E29
    LDI16 RP0,0x0001 ; boss.c:295      LDI16 RP0,1
.org 0x1E2D
    BGE +4 ; boss.c:296      BGE +4
.org 0x1E2F
    LDI16 RP0,0x0000 ; boss.c:297      LDI16 RP0,0
.org 0x1E33
    OR R0,R1 ; boss.c:298      OR R0,R1
.org 0x1E35
    LDI16 RP0,0x0000 ; boss.c:299      LDI16 RP0,0
.org 0x1E39
    BEQ +2 ; boss.c:300      BEQ +2
.org 0x1E3B
    INC16 RP0 ; boss.c:301      INC16 RP0
.org 0x1E3D
    JR +4 ; boss.c:302      JR L_34
.org 0x1E3F
    LDI16 RP0,0x0001 ; boss.c:304      LDI16 RP0,1
.org 0x1E43
    OR R0,R1 ; boss.c:306      OR R0,R1
.org 0x1E45
    BEQ +17 ; boss.c:307      BEQ L_31
.org 0x1E47
    LD16 RP0,[0x802D] ; boss.c:309      LD16 RP0,[c_626F73735F78]
.org 0x1E4B
    LDI16 RP1,0x0018 ; boss.c:310      LDI16 RP1,0x0018
.org 0x1E4F
    ADD16 RP0,RP1 ; boss.c:311      ADD16 RP0,RP1
.org 0x1E51
    PUSH16 RP0 ; boss.c:312      PUSH16 RP0
.org 0x1E53
    CALL 0x215E ; boss.c:313      CALL fn_egg_78
.org 0x1E56
    ADJSP +2 ; boss.c:314      ADJSP +2
.org 0x1E58
    LD R0,[0x802A] ; boss.c:317      LD R0,[c_626F73735F7068617365]
.org 0x1E5C
    LDI R1,0x00 ; boss.c:318      LDI R1,0
.org 0x1E5F
    LDI16 RP1,0x0002 ; boss.c:319      LDI16 RP1,0x0002
.org 0x1E63
    CMP16 RP0,RP1 ; boss.c:320      CMP16 RP0,RP1
.org 0x1E65
    BEQ +35 ; boss.c:321      BEQ L_39
.org 0x1E67
    LD R0,[0x802C] ; boss.c:323      LD R0,[c_626F73735F6B696E64]
.org 0x1E6B
    LDI R1,0x00 ; boss.c:324      LDI R1,0
.org 0x1E6E
    LDI16 RP1,0x0001 ; boss.c:325      LDI16 RP1,0x0001
.org 0x1E72
    CMP16 RP0,RP1 ; boss.c:326      CMP16 RP0,RP1
.org 0x1E74
    LDI16 RP0,0x0001 ; boss.c:327      LDI16 RP0,1
.org 0x1E78
    BEQ +4 ; boss.c:328      BEQ +4
.org 0x1E7A
    LDI16 RP0,0x0000 ; boss.c:329      LDI16 RP0,0
.org 0x1E7E
    OR R0,R1 ; boss.c:330      OR R0,R1
.org 0x1E80
    LDI16 RP0,0x0000 ; boss.c:331      LDI16 RP0,0
.org 0x1E84
    BEQ +2 ; boss.c:332      BEQ +2
.org 0x1E86
    INC16 RP0 ; boss.c:333      INC16 RP0
.org 0x1E88
    JR +4 ; boss.c:334      JR L_40
.org 0x1E8A
    LDI16 RP0,0x0001 ; boss.c:336      LDI16 RP0,1
.org 0x1E8E
    OR R0,R1 ; boss.c:338      OR R0,R1
.org 0x1E90
    BNE +35 ; boss.c:339      BNE L_37
.org 0x1E92
    LD R0,[0x802C] ; boss.c:341      LD R0,[c_626F73735F6B696E64]
.org 0x1E96
    LDI R1,0x00 ; boss.c:342      LDI R1,0
.org 0x1E99
    LDI16 RP1,0x0003 ; boss.c:343      LDI16 RP1,0x0003
.org 0x1E9D
    CMP16 RP0,RP1 ; boss.c:344      CMP16 RP0,RP1
.org 0x1E9F
    LDI16 RP0,0x0001 ; boss.c:345      LDI16 RP0,1
.org 0x1EA3
    BEQ +4 ; boss.c:346      BEQ +4
.org 0x1EA5
    LDI16 RP0,0x0000 ; boss.c:347      LDI16 RP0,0
.org 0x1EA9
    OR R0,R1 ; boss.c:348      OR R0,R1
.org 0x1EAB
    LDI16 RP0,0x0000 ; boss.c:349      LDI16 RP0,0
.org 0x1EAF
    BEQ +2 ; boss.c:350      BEQ +2
.org 0x1EB1
    INC16 RP0 ; boss.c:351      INC16 RP0
.org 0x1EB3
    JR +4 ; boss.c:352      JR L_38
.org 0x1EB5
    LDI16 RP0,0x0001 ; boss.c:354      LDI16 RP0,1
.org 0x1EB9
    OR R0,R1 ; boss.c:356      OR R0,R1
.org 0x1EBB
    BEQ +11 ; boss.c:357      BEQ L_35
.org 0x1EBD
    LD16 RP0,[0x8144] ; boss.c:359      LD16 RP0,[c_706C617965725F78]
.org 0x1EC1
    PUSH16 RP0 ; boss.c:360      PUSH16 RP0
.org 0x1EC3
    CALL 0x215E ; boss.c:361      CALL fn_egg_78
.org 0x1EC6
    ADJSP +2 ; boss.c:362      ADJSP +2
.org 0x1EC8
    LD R0,[0x802C] ; boss.c:365      LD R0,[c_626F73735F6B696E64]
.org 0x1ECC
    LDI R1,0x00 ; boss.c:366      LDI R1,0
.org 0x1ECF
    LDI16 RP1,0x0004 ; boss.c:367      LDI16 RP1,0x0004
.org 0x1ED3
    CMP16 RP0,RP1 ; boss.c:368      CMP16 RP0,RP1
.org 0x1ED5
    BNE +31 ; boss.c:369      BNE L_41
.org 0x1ED7
    LD16 RP0,[0x8144] ; boss.c:371      LD16 RP0,[c_706C617965725F78]
.org 0x1EDB
    LD16 RP1,[0x802D] ; boss.c:372      LD16 RP1,[c_626F73735F78]
.org 0x1EDF
    ADD16 RP0,RP1 ; boss.c:373      ADD16 RP0,RP1
.org 0x1EE1
    TEST R1,R1 ; boss.c:374      TEST R1,R1
.org 0x1EE3
    BPL +6 ; boss.c:375      BPL L_43
.org 0x1EE5
    LDI16 RP1,0x0001 ; boss.c:376      LDI16 RP1,1
.org 0x1EE9
    ADD16 RP0,RP1 ; boss.c:377      ADD16 RP0,RP1
.org 0x1EEB
    SAR R1 ; boss.c:379      SAR R1
.org 0x1EED
    RCR R0 ; boss.c:380      RCR R0
.org 0x1EEF
    PUSH16 RP0 ; boss.c:381      PUSH16 RP0
.org 0x1EF1
    CALL 0x215E ; boss.c:382      CALL fn_egg_78
.org 0x1EF4
    ADJSP +2 ; boss.c:383      ADJSP +2
.org 0x1EF6
    LDI16 RP0,0x002C ; boss.c:386      LDI16 RP0,0x002C
.org 0x1EFA
    PUSH16 RP0 ; boss.c:387      PUSH16 RP0
.org 0x1EFC
    LD R0,[0x802A] ; boss.c:388      LD R0,[c_626F73735F7068617365]
.org 0x1F00
    LDI R1,0x00 ; boss.c:389      LDI R1,0
.org 0x1F03
    LDI16 RP1,0x000C ; boss.c:390      LDI16 RP1,0x000C
.org 0x1F07
    CALL 0x22A1 ; boss.c:391      CALL __mul
.org 0x1F0A
    MOV16 RP1,RP0 ; boss.c:392      MOV16 RP1,RP0
.org 0x1F0C
    POP16 RP0 ; boss.c:393      POP16 RP0
.org 0x1F0E
    SUB16 RP0,RP1 ; boss.c:394      SUB16 RP0,RP1
.org 0x1F10
    PUSH16 RP0 ; boss.c:395      PUSH16 RP0
.org 0x1F12
    LD R0,[0x802C] ; boss.c:396      LD R0,[c_626F73735F6B696E64]
.org 0x1F16
    LDI R1,0x00 ; boss.c:397      LDI R1,0
.org 0x1F19
    SHL R0 ; boss.c:398      SHL R0
.org 0x1F1B
    RCL R1 ; boss.c:399      RCL R1
.org 0x1F1D
    MOV16 RP1,RP0 ; boss.c:400      MOV16 RP1,RP0
.org 0x1F1F
    POP16 RP0 ; boss.c:401      POP16 RP0
.org 0x1F21
    SUB16 RP0,RP1 ; boss.c:402      SUB16 RP0,RP1
.org 0x1F23
    LDI R1,0x00 ; boss.c:403      LDI R1,0
.org 0x1F26
    ST [0x8033],R0 ; boss.c:404      ST [g_cooldown_11+0],R0
.org 0x1F2A
    LDI16 RP0,0x0000 ; boss.c:408      LDI16 RP0,0
.org 0x1F2E
    LDI16 RP1,0x000A ; boss.c:410      LDI16 RP1,10
.org 0x1F32
    ADD16 RP3,RP1 ; boss.c:411      ADD16 RP3,RP1
.org 0x1F34
    RET ; boss.c:412      RET
.org 0x1F35
    LDI16 RP1,0x0008 ; boss.c:416      LDI16 RP1,8
.org 0x1F39
    SUB16 RP3,RP1 ; boss.c:417      SUB16 RP3,RP1
.org 0x1F3B
    LDI16 RP1,0xA000 ; boss.c:418      LDI16 RP1,0xA000
.org 0x1F3F
    CMP16 RP3,RP1 ; boss.c:419      CMP16 RP3,RP1
.org 0x1F41
    BHS +3 ; boss.c:420      BHS +3
.org 0x1F43
    JMP 0x229E ; boss.c:421      JMP __frame_fault
.org 0x1F46
    LDS16 RP0,[SP+4] ; boss.c:422      LDS16 RP0,[SP+4]
.org 0x1F49
    STXI16 [RP3+0],RP0 ; boss.c:423      STXI16 [RP3+0],RP0
.org 0x1F4C
    LDS16 RP0,[SP+2] ; boss.c:424      LDS16 RP0,[SP+2]
.org 0x1F4F
    STXI16 [RP3+2],RP0 ; boss.c:425      STXI16 [RP3+2],RP0
.org 0x1F52
    LD R0,[0x8028] ; boss.c:428      LD R0,[c_626F73735F6870]
.org 0x1F56
    LDI R1,0x00 ; boss.c:429      LDI R1,0
.org 0x1F59
    OR R0,R1 ; boss.c:430      OR R0,R1
.org 0x1F5B
    LDI16 RP0,0x0000 ; boss.c:431      LDI16 RP0,0
.org 0x1F5F
    BNE +2 ; boss.c:432      BNE +2
.org 0x1F61
    INC16 RP0 ; boss.c:433      INC16 RP0
.org 0x1F63
    OR R0,R1 ; boss.c:434      OR R0,R1
.org 0x1F65
    BEQ +10 ; boss.c:435      BEQ L_47
.org 0x1F67
    LDI16 RP0,0x0000 ; boss.c:437      LDI16 RP0,0x0000
.org 0x1F6B
    LDI R1,0x00 ; boss.c:438      LDI R1,0
.org 0x1F6E
    JMP 0x2039 ; boss.c:439      JMP L_44
.org 0x1F71
    LDXI16 RP0,[RP3+0] ; boss.c:442      LDXI16 RP0,[RP3+0]
.org 0x1F74
    LDI16 RP1,0x0008 ; boss.c:443      LDI16 RP1,0x0008
.org 0x1F78
    ADD16 RP0,RP1 ; boss.c:444      ADD16 RP0,RP1
.org 0x1F7A
    LD16 RP1,[0x802D] ; boss.c:445      LD16 RP1,[c_626F73735F78]
.org 0x1F7E
    CMP16 RP0,RP1 ; boss.c:446      CMP16 RP0,RP1
.org 0x1F80
    BLE +43 ; boss.c:447      BLE L_55
.org 0x1F82
    LDXI16 RP0,[RP3+0] ; boss.c:449      LDXI16 RP0,[RP3+0]
.org 0x1F85
    PUSH16 RP0 ; boss.c:450      PUSH16 RP0
.org 0x1F87
    LD16 RP0,[0x802D] ; boss.c:451      LD16 RP0,[c_626F73735F78]
.org 0x1F8B
    LDI16 RP1,0x0020 ; boss.c:452      LDI16 RP1,0x0020
.org 0x1F8F
    ADD16 RP0,RP1 ; boss.c:453      ADD16 RP0,RP1
.org 0x1F91
    MOV16 RP1,RP0 ; boss.c:454      MOV16 RP1,RP0
.org 0x1F93
    POP16 RP0 ; boss.c:455      POP16 RP0
.org 0x1F95
    CMP16 RP0,RP1 ; boss.c:456      CMP16 RP0,RP1
.org 0x1F97
    LDI16 RP0,0x0001 ; boss.c:457      LDI16 RP0,1
.org 0x1F9B
    BGE +4 ; boss.c:458      BGE +4
.org 0x1F9D
    LDI16 RP0,0x0000 ; boss.c:459      LDI16 RP0,0
.org 0x1FA1
    OR R0,R1 ; boss.c:460      OR R0,R1
.org 0x1FA3
    LDI16 RP0,0x0000 ; boss.c:461      LDI16 RP0,0
.org 0x1FA7
    BEQ +2 ; boss.c:462      BEQ +2
.org 0x1FA9
    INC16 RP0 ; boss.c:463      INC16 RP0
.org 0x1FAB
    JR +4 ; boss.c:464      JR L_56
.org 0x1FAD
    LDI16 RP0,0x0001 ; boss.c:466      LDI16 RP0,1
.org 0x1FB1
    OR R0,R1 ; boss.c:468      OR R0,R1
.org 0x1FB3
    BNE +37 ; boss.c:469      BNE L_53
.org 0x1FB5
    LDXI16 RP0,[RP3+2] ; boss.c:471      LDXI16 RP0,[RP3+2]
.org 0x1FB8
    LDI16 RP1,0x0008 ; boss.c:472      LDI16 RP1,0x0008
.org 0x1FBC
    ADD16 RP0,RP1 ; boss.c:473      ADD16 RP0,RP1
.org 0x1FBE
    LD16 RP1,[0x802F] ; boss.c:474      LD16 RP1,[c_626F73735F79]
.org 0x1FC2
    CMP16 RP0,RP1 ; boss.c:475      CMP16 RP0,RP1
.org 0x1FC4
    LDI16 RP0,0x0001 ; boss.c:476      LDI16 RP0,1
.org 0x1FC8
    BLE +4 ; boss.c:477      BLE +4
.org 0x1FCA
    LDI16 RP0,0x0000 ; boss.c:478      LDI16 RP0,0
.org 0x1FCE
    OR R0,R1 ; boss.c:479      OR R0,R1
.org 0x1FD0
    LDI16 RP0,0x0000 ; boss.c:480      LDI16 RP0,0
.org 0x1FD4
    BEQ +2 ; boss.c:481      BEQ +2
.org 0x1FD6
    INC16 RP0 ; boss.c:482      INC16 RP0
.org 0x1FD8
    JR +4 ; boss.c:483      JR L_54
.org 0x1FDA
    LDI16 RP0,0x0001 ; boss.c:485      LDI16 RP0,1
.org 0x1FDE
    OR R0,R1 ; boss.c:487      OR R0,R1
.org 0x1FE0
    BNE +43 ; boss.c:488      BNE L_51
.org 0x1FE2
    LDXI16 RP0,[RP3+2] ; boss.c:490      LDXI16 RP0,[RP3+2]
.org 0x1FE5
    PUSH16 RP0 ; boss.c:491      PUSH16 RP0
.org 0x1FE7
    LD16 RP0,[0x802F] ; boss.c:492      LD16 RP0,[c_626F73735F79]
.org 0x1FEB
    LDI16 RP1,0x0020 ; boss.c:493      LDI16 RP1,0x0020
.org 0x1FEF
    ADD16 RP0,RP1 ; boss.c:494      ADD16 RP0,RP1
.org 0x1FF1
    MOV16 RP1,RP0 ; boss.c:495      MOV16 RP1,RP0
.org 0x1FF3
    POP16 RP0 ; boss.c:496      POP16 RP0
.org 0x1FF5
    CMP16 RP0,RP1 ; boss.c:497      CMP16 RP0,RP1
.org 0x1FF7
    LDI16 RP0,0x0001 ; boss.c:498      LDI16 RP0,1
.org 0x1FFB
    BGE +4 ; boss.c:499      BGE +4
.org 0x1FFD
    LDI16 RP0,0x0000 ; boss.c:500      LDI16 RP0,0
.org 0x2001
    OR R0,R1 ; boss.c:501      OR R0,R1
.org 0x2003
    LDI16 RP0,0x0000 ; boss.c:502      LDI16 RP0,0
.org 0x2007
    BEQ +2 ; boss.c:503      BEQ +2
.org 0x2009
    INC16 RP0 ; boss.c:504      INC16 RP0
.org 0x200B
    JR +4 ; boss.c:505      JR L_52
.org 0x200D
    LDI16 RP0,0x0001 ; boss.c:507      LDI16 RP0,1
.org 0x2011
    OR R0,R1 ; boss.c:509      OR R0,R1
.org 0x2013
    BEQ +9 ; boss.c:510      BEQ L_49
.org 0x2015
    LDI16 RP0,0x0000 ; boss.c:512      LDI16 RP0,0x0000
.org 0x2019
    LDI R1,0x00 ; boss.c:513      LDI R1,0
.org 0x201C
    JR +27 ; boss.c:514      JR L_44
.org 0x201E
    LDI16 RP0,0x0001 ; boss.c:517      LDI16 RP0,0x0001
.org 0x2022
    LDI R1,0x00 ; boss.c:518      LDI R1,0
.org 0x2025
    PUSH16 RP0 ; boss.c:519      PUSH16 RP0
.org 0x2027
    CALL 0x2040 ; boss.c:520      CALL c_626F73735F64616D616765
.org 0x202A
    ADJSP +2 ; boss.c:521      ADJSP +2
.org 0x202C
    LDI16 RP0,0x0001 ; boss.c:522      LDI16 RP0,0x0001
.org 0x2030
    LDI R1,0x00 ; boss.c:523      LDI R1,0
.org 0x2033
    JR +4 ; boss.c:524      JR L_44
.org 0x2035
    LDI16 RP0,0x0000 ; boss.c:526      LDI16 RP0,0
.org 0x2039
    LDI16 RP1,0x0008 ; boss.c:528      LDI16 RP1,8
.org 0x203D
    ADD16 RP3,RP1 ; boss.c:529      ADD16 RP3,RP1
.org 0x203F
    RET ; boss.c:530      RET
.org 0x2040
    LDI16 RP1,0x000C ; boss.c:534      LDI16 RP1,12
.org 0x2044
    SUB16 RP3,RP1 ; boss.c:535      SUB16 RP3,RP1
.org 0x2046
    LDI16 RP1,0xA000 ; boss.c:536      LDI16 RP1,0xA000
.org 0x204A
    CMP16 RP3,RP1 ; boss.c:537      CMP16 RP3,RP1
.org 0x204C
    BHS +3 ; boss.c:538      BHS +3
.org 0x204E
    JMP 0x229E ; boss.c:539      JMP __frame_fault
.org 0x2051
    LDS16 RP0,[SP+2] ; boss.c:540      LDS16 RP0,[SP+2]
.org 0x2054
    STXI [RP3+0],R0 ; boss.c:541      STXI [RP3+0],R0
.org 0x2057
    LD R0,[0x8028] ; boss.c:544      LD R0,[c_626F73735F6870]
.org 0x205B
    LDI R1,0x00 ; boss.c:545      LDI R1,0
.org 0x205E
    OR R0,R1 ; boss.c:546      OR R0,R1
.org 0x2060
    LDI16 RP0,0x0000 ; boss.c:547      LDI16 RP0,0
.org 0x2064
    BNE +2 ; boss.c:548      BNE +2
.org 0x2066
    INC16 RP0 ; boss.c:549      INC16 RP0
.org 0x2068
    OR R0,R1 ; boss.c:550      OR R0,R1
.org 0x206A
    BEQ +7 ; boss.c:551      BEQ L_60
.org 0x206C
    LDI16 RP0,0x0000 ; boss.c:553      LDI16 RP0,0
.org 0x2070
    JMP 0x2157 ; boss.c:554      JMP L_57
.org 0x2073
    LDXI R0,[RP3+0] ; boss.c:557      LDXI R0,[RP3+0]
.org 0x2076
    LDI R1,0x00 ; boss.c:558      LDI R1,0
.org 0x2079
    LD R2,[0x8028] ; boss.c:559      LD R2,[c_626F73735F6870]
.org 0x207D
    LDI R3,0x00 ; boss.c:560      LDI R3,0
.org 0x2080
    CMP16 RP0,RP1 ; boss.c:561      CMP16 RP0,RP1
.org 0x2082
    BGE +3 ; boss.c:562      BGE +3
.org 0x2084
    JMP 0x212F ; boss.c:563      JMP L_62
.org 0x2087
    LDI16 RP0,0x0000 ; boss.c:564      LDI16 RP0,0x0000
.org 0x208B
    LDI R1,0x00 ; boss.c:565      LDI R1,0
.org 0x208E
    ST [0x8028],R0 ; boss.c:566      ST [c_626F73735F6870+0],R0
.org 0x2092
    LDI16 RP0,0x0000 ; boss.c:567      LDI16 RP0,0x0000
.org 0x2096
    LDI R1,0x00 ; boss.c:568      LDI R1,0
.org 0x2099
    ST [0x802B],R0 ; boss.c:569      ST [c_626F73735F7761726E696E67+0],R0
.org 0x209D
    LDI16 RP0,0x0000 ; boss.c:570      LDI16 RP0,0x0000
.org 0x20A1
    LDI R1,0x00 ; boss.c:571      LDI R1,0
.org 0x20A4
    ST [0x8148],R0 ; boss.c:572      ST [c_72656D61696E696E67+0],R0
.org 0x20A8
    LDI16 RP0,0x0006 ; boss.c:573      LDI16 RP0,0x0006
.org 0x20AC
    LDI R1,0x00 ; boss.c:574      LDI R1,0
.org 0x20AF
    ST [0x8149],R0 ; boss.c:575      ST [c_6D6F6465+0],R0
.org 0x20B3
    LDI16 RP0,0x0037 ; boss.c:576      LDI16 RP0,0x0037
.org 0x20B7
    LDI R1,0x00 ; boss.c:577      LDI R1,0
.org 0x20BA
    ST [0x8151],R0 ; boss.c:578      ST [c_7472616E736974696F6E+0],R0
.org 0x20BE
    LDI16 RP0,0x03E8 ; boss.c:579      LDI16 RP0,0x03E8
.org 0x20C2
    PUSH16 RP0 ; boss.c:580      PUSH16 RP0
.org 0x20C4
    LD R0,[0x802C] ; boss.c:581      LD R0,[c_626F73735F6B696E64]
.org 0x20C8
    LDI R1,0x00 ; boss.c:582      LDI R1,0
.org 0x20CB
    LDI16 RP1,0x00FA ; boss.c:583      LDI16 RP1,0x00FA
.org 0x20CF
    CALL 0x22A1 ; boss.c:584      CALL __mul
.org 0x20D2
    MOV16 RP1,RP0 ; boss.c:585      MOV16 RP1,RP0
.org 0x20D4
    POP16 RP0 ; boss.c:586      POP16 RP0
.org 0x20D6
    ADD16 RP0,RP1 ; boss.c:587      ADD16 RP0,RP1
.org 0x20D8
    PUSH16 RP0 ; boss.c:588      PUSH16 RP0
.org 0x20DA
    CALL 0x29F1 ; boss.c:589      CALL c_73636F72655F616464
.org 0x20DD
    ADJSP +2 ; boss.c:590      ADJSP +2
.org 0x20DF
    LD16 RP0,[0x802D] ; boss.c:591      LD16 RP0,[c_626F73735F78]
.org 0x20E3
    PUSH16 RP0 ; boss.c:592      PUSH16 RP0
.org 0x20E5
    LD16 RP0,[0x802F] ; boss.c:593      LD16 RP0,[c_626F73735F79]
.org 0x20E9
    PUSH16 RP0 ; boss.c:594      PUSH16 RP0
.org 0x20EB
    LDI16 RP0,0x0001 ; boss.c:595      LDI16 RP0,0x0001
.org 0x20EF
    LDI R1,0x00 ; boss.c:596      LDI R1,0
.org 0x20F2
    PUSH16 RP0 ; boss.c:597      PUSH16 RP0
.org 0x20F4
    CALL 0x238E ; boss.c:598      CALL c_656666656374735F737061776E
.org 0x20F7
    ADJSP +6 ; boss.c:599      ADJSP +6
.org 0x20F9
    LD16 RP0,[0x802D] ; boss.c:600      LD16 RP0,[c_626F73735F78]
.org 0x20FD
    LDI16 RP1,0x0010 ; boss.c:601      LDI16 RP1,0x0010
.org 0x2101
    ADD16 RP0,RP1 ; boss.c:602      ADD16 RP0,RP1
.org 0x2103
    PUSH16 RP0 ; boss.c:603      PUSH16 RP0
.org 0x2105
    LD16 RP0,[0x802F] ; boss.c:604      LD16 RP0,[c_626F73735F79]
.org 0x2109
    LDI16 RP1,0x0010 ; boss.c:605      LDI16 RP1,0x0010
.org 0x210D
    ADD16 RP0,RP1 ; boss.c:606      ADD16 RP0,RP1
.org 0x210F
    PUSH16 RP0 ; boss.c:607      PUSH16 RP0
.org 0x2111
    LDI16 RP0,0x0001 ; boss.c:608      LDI16 RP0,0x0001
.org 0x2115
    LDI R1,0x00 ; boss.c:609      LDI R1,0
.org 0x2118
    PUSH16 RP0 ; boss.c:610      PUSH16 RP0
.org 0x211A
    CALL 0x238E ; boss.c:611      CALL c_656666656374735F737061776E
.org 0x211D
    ADJSP +6 ; boss.c:612      ADJSP +6
.org 0x211F
    LDI16 RP0,0x000B ; boss.c:613      LDI16 RP0,0x000B
.org 0x2123
    LDI R1,0x00 ; boss.c:614      LDI R1,0
.org 0x2126
    PUSH16 RP0 ; boss.c:615      PUSH16 RP0
.org 0x2128
    CALL 0x116C ; boss.c:616      CALL c_6D757369635F736678
.org 0x212B
    ADJSP +2 ; boss.c:617      ADJSP +2
.org 0x212D
    JR +36 ; boss.c:619      JR L_63
.org 0x212F
    LD R0,[0x8028] ; boss.c:622      LD R0,[c_626F73735F6870]
.org 0x2133
    LDI R1,0x00 ; boss.c:623      LDI R1,0
.org 0x2136
    LDXI R2,[RP3+0] ; boss.c:624      LDXI R2,[RP3+0]
.org 0x2139
    LDI R3,0x00 ; boss.c:625      LDI R3,0
.org 0x213C
    SUB16 RP0,RP1 ; boss.c:626      SUB16 RP0,RP1
.org 0x213E
    LDI R1,0x00 ; boss.c:627      LDI R1,0
.org 0x2141
    ST [0x8028],R0 ; boss.c:628      ST [c_626F73735F6870+0],R0
.org 0x2145
    LDI16 RP0,0x0002 ; boss.c:629      LDI16 RP0,0x0002
.org 0x2149
    LDI R1,0x00 ; boss.c:630      LDI R1,0
.org 0x214C
    PUSH16 RP0 ; boss.c:631      PUSH16 RP0
.org 0x214E
    CALL 0x116C ; boss.c:632      CALL c_6D757369635F736678
.org 0x2151
    ADJSP +2 ; boss.c:633      ADJSP +2
.org 0x2153
    LDI16 RP0,0x0000 ; boss.c:637      LDI16 RP0,0
.org 0x2157
    LDI16 RP1,0x000C ; boss.c:639      LDI16 RP1,12
.org 0x215B
    ADD16 RP3,RP1 ; boss.c:640      ADD16 RP3,RP1
.org 0x215D
    RET ; boss.c:641      RET
.org 0x215E
    LDI16 RP1,0x0008 ; boss.c:645      LDI16 RP1,8
.org 0x2162
    SUB16 RP3,RP1 ; boss.c:646      SUB16 RP3,RP1
.org 0x2164
    LDI16 RP1,0xA000 ; boss.c:647      LDI16 RP1,0xA000
.org 0x2168
    CMP16 RP3,RP1 ; boss.c:648      CMP16 RP3,RP1
.org 0x216A
    BHS +3 ; boss.c:649      BHS +3
.org 0x216C
    JMP 0x229E ; boss.c:650      JMP __frame_fault
.org 0x216F
    LDS16 RP0,[SP+2] ; boss.c:651      LDS16 RP0,[SP+2]
.org 0x2172
    STXI16 [RP3+0],RP0 ; boss.c:652      STXI16 [RP3+0],RP0
.org 0x2175
    LDI16 RP0,0x0000 ; boss.c:655      LDI16 RP0,0x0000
.org 0x2179
    LDI R1,0x00 ; boss.c:656      LDI R1,0
.org 0x217C
    STXI [RP3+2],R0 ; boss.c:657      STXI [RP3+2],R0
.org 0x217F
    JMP 0x2282 ; boss.c:658      JMP L_74
.org 0x2182
    LDI16 RP0,0x8114 ; boss.c:660      LDI16 RP0,c_64726F7073
.org 0x2186
    LDXI R2,[RP3+2] ; boss.c:661      LDXI R2,[RP3+2]
.org 0x2189
    LDI R3,0x00 ; boss.c:662      LDI R3,0
.org 0x218C
    PUSH16 RP0 ; boss.c:663      PUSH16 RP0
.org 0x218E
    MOV16 RP0,RP1 ; boss.c:664      MOV16 RP0,RP1
.org 0x2190
    LDI16 RP1,0x0006 ; boss.c:665      LDI16 RP1,6
.org 0x2194
    CALL 0x22A1 ; boss.c:666      CALL __mul
.org 0x2197
    MOV16 RP1,RP0 ; boss.c:667      MOV16 RP1,RP0
.org 0x2199
    POP16 RP0 ; boss.c:668      POP16 RP0
.org 0x219B
    ADD16 RP0,RP1 ; boss.c:669      ADD16 RP0,RP1
.org 0x219D
    LDI16 RP1,0x0004 ; boss.c:670      LDI16 RP1,4
.org 0x21A1
    ADD16 RP0,RP1 ; boss.c:671      ADD16 RP0,RP1
.org 0x21A3
    LDX R0,[RP0] ; boss.c:672      LDX R0,[RP0]
.org 0x21A5
    LDI R1,0x00 ; boss.c:673      LDI R1,0
.org 0x21A8
    OR R0,R1 ; boss.c:674      OR R0,R1
.org 0x21AA
    LDI16 RP0,0x0000 ; boss.c:675      LDI16 RP0,0
.org 0x21AE
    BNE +2 ; boss.c:676      BNE +2
.org 0x21B0
    INC16 RP0 ; boss.c:677      INC16 RP0
.org 0x21B2
    OR R0,R1 ; boss.c:678      OR R0,R1
.org 0x21B4
    BNE +3 ; boss.c:679      BNE +3
.org 0x21B6
    JMP 0x2270 ; boss.c:680      JMP L_75
.org 0x21B9
    LDI16 RP0,0x8114 ; boss.c:681      LDI16 RP0,c_64726F7073
.org 0x21BD
    LDXI R2,[RP3+2] ; boss.c:682      LDXI R2,[RP3+2]
.org 0x21C0
    LDI R3,0x00 ; boss.c:683      LDI R3,0
.org 0x21C3
    PUSH16 RP0 ; boss.c:684      PUSH16 RP0
.org 0x21C5
    MOV16 RP0,RP1 ; boss.c:685      MOV16 RP0,RP1
.org 0x21C7
    LDI16 RP1,0x0006 ; boss.c:686      LDI16 RP1,6
.org 0x21CB
    CALL 0x22A1 ; boss.c:687      CALL __mul
.org 0x21CE
    MOV16 RP1,RP0 ; boss.c:688      MOV16 RP1,RP0
.org 0x21D0
    POP16 RP0 ; boss.c:689      POP16 RP0
.org 0x21D2
    ADD16 RP0,RP1 ; boss.c:690      ADD16 RP0,RP1
.org 0x21D4
    LDI16 RP1,0x0004 ; boss.c:691      LDI16 RP1,4
.org 0x21D8
    ADD16 RP0,RP1 ; boss.c:692      ADD16 RP0,RP1
.org 0x21DA
    PUSH16 RP0 ; boss.c:693      PUSH16 RP0
.org 0x21DC
    LDI16 RP0,0x0001 ; boss.c:694      LDI16 RP0,0x0001
.org 0x21E0
    LDI R1,0x00 ; boss.c:695      LDI R1,0
.org 0x21E3
    POP16 RP1 ; boss.c:696      POP16 RP1
.org 0x21E5
    STX [RP1],R0 ; boss.c:697      STX [RP1],R0
.org 0x21E7
    LDI16 RP0,0x8114 ; boss.c:698      LDI16 RP0,c_64726F7073
.org 0x21EB
    LDXI R2,[RP3+2] ; boss.c:699      LDXI R2,[RP3+2]
.org 0x21EE
    LDI R3,0x00 ; boss.c:700      LDI R3,0
.org 0x21F1
    PUSH16 RP0 ; boss.c:701      PUSH16 RP0
.org 0x21F3
    MOV16 RP0,RP1 ; boss.c:702      MOV16 RP0,RP1
.org 0x21F5
    LDI16 RP1,0x0006 ; boss.c:703      LDI16 RP1,6
.org 0x21F9
    CALL 0x22A1 ; boss.c:704      CALL __mul
.org 0x21FC
    MOV16 RP1,RP0 ; boss.c:705      MOV16 RP1,RP0
.org 0x21FE
    POP16 RP0 ; boss.c:706      POP16 RP0
.org 0x2200
    ADD16 RP0,RP1 ; boss.c:707      ADD16 RP0,RP1
.org 0x2202
    LDI16 RP1,0x0005 ; boss.c:708      LDI16 RP1,5
.org 0x2206
    ADD16 RP0,RP1 ; boss.c:709      ADD16 RP0,RP1
.org 0x2208
    PUSH16 RP0 ; boss.c:710      PUSH16 RP0
.org 0x220A
    LDI16 RP0,0x0000 ; boss.c:711      LDI16 RP0,0x0000
.org 0x220E
    LDI R1,0x00 ; boss.c:712      LDI R1,0
.org 0x2211
    POP16 RP1 ; boss.c:713      POP16 RP1
.org 0x2213
    STX [RP1],R0 ; boss.c:714      STX [RP1],R0
.org 0x2215
    LDI16 RP0,0x8114 ; boss.c:715      LDI16 RP0,c_64726F7073
.org 0x2219
    LDXI R2,[RP3+2] ; boss.c:716      LDXI R2,[RP3+2]
.org 0x221C
    LDI R3,0x00 ; boss.c:717      LDI R3,0
.org 0x221F
    PUSH16 RP0 ; boss.c:718      PUSH16 RP0
.org 0x2221
    MOV16 RP0,RP1 ; boss.c:719      MOV16 RP0,RP1
.org 0x2223
    LDI16 RP1,0x0006 ; boss.c:720      LDI16 RP1,6
.org 0x2227
    CALL 0x22A1 ; boss.c:721      CALL __mul
.org 0x222A
    MOV16 RP1,RP0 ; boss.c:722      MOV16 RP1,RP0
.org 0x222C
    POP16 RP0 ; boss.c:723      POP16 RP0
.org 0x222E
    ADD16 RP0,RP1 ; boss.c:724      ADD16 RP0,RP1
.org 0x2230
    PUSH16 RP0 ; boss.c:725      PUSH16 RP0
.org 0x2232
    LDXI16 RP0,[RP3+0] ; boss.c:726      LDXI16 RP0,[RP3+0]
.org 0x2235
    POP16 RP1 ; boss.c:727      POP16 RP1
.org 0x2237
    STX16 [RP1],RP0 ; boss.c:728      STX16 [RP1],RP0
.org 0x2239
    LDI16 RP0,0x8114 ; boss.c:729      LDI16 RP0,c_64726F7073
.org 0x223D
    LDXI R2,[RP3+2] ; boss.c:730      LDXI R2,[RP3+2]
.org 0x2240
    LDI R3,0x00 ; boss.c:731      LDI R3,0
.org 0x2243
    PUSH16 RP0 ; boss.c:732      PUSH16 RP0
.org 0x2245
    MOV16 RP0,RP1 ; boss.c:733      MOV16 RP0,RP1
.org 0x2247
    LDI16 RP1,0x0006 ; boss.c:734      LDI16 RP1,6
.org 0x224B
    CALL 0x22A1 ; boss.c:735      CALL __mul
.org 0x224E
    MOV16 RP1,RP0 ; boss.c:736      MOV16 RP1,RP0
.org 0x2250
    POP16 RP0 ; boss.c:737      POP16 RP0
.org 0x2252
    ADD16 RP0,RP1 ; boss.c:738      ADD16 RP0,RP1
.org 0x2254
    LDI16 RP1,0x0002 ; boss.c:739      LDI16 RP1,2
.org 0x2258
    ADD16 RP0,RP1 ; boss.c:740      ADD16 RP0,RP1
.org 0x225A
    PUSH16 RP0 ; boss.c:741      PUSH16 RP0
.org 0x225C
    LD16 RP0,[0x802F] ; boss.c:742      LD16 RP0,[c_626F73735F79]
.org 0x2260
    LDI16 RP1,0x0020 ; boss.c:743      LDI16 RP1,0x0020
.org 0x2264
    ADD16 RP0,RP1 ; boss.c:744      ADD16 RP0,RP1
.org 0x2266
    POP16 RP1 ; boss.c:745      POP16 RP1
.org 0x2268
    STX16 [RP1],RP0 ; boss.c:746      STX16 [RP1],RP0
.org 0x226A
    LDI16 RP0,0x0000 ; boss.c:747      LDI16 RP0,0
.org 0x226E
    JR +39 ; boss.c:748      JR L_66
.org 0x2270
    LDXI R0,[RP3+2] ; boss.c:752      LDXI R0,[RP3+2]
.org 0x2273
    LDI R1,0x00 ; boss.c:753      LDI R1,0
.org 0x2276
    MOV16 RP2,RP0 ; boss.c:754      MOV16 RP2,RP0
.org 0x2278
    INC16 RP0 ; boss.c:755      INC16 RP0
.org 0x227A
    LDI R1,0x00 ; boss.c:756      LDI R1,0
.org 0x227D
    STXI [RP3+2],R0 ; boss.c:757      STXI [RP3+2],R0
.org 0x2280
    MOV16 RP0,RP2 ; boss.c:758      MOV16 RP0,RP2
.org 0x2282
    LDXI R0,[RP3+2] ; boss.c:760      LDXI R0,[RP3+2]
.org 0x2285
    LDI R1,0x00 ; boss.c:761      LDI R1,0
.org 0x2288
    LDI16 RP1,0x0008 ; boss.c:762      LDI16 RP1,0x0008
.org 0x228C
    CMP16 RP0,RP1 ; boss.c:763      CMP16 RP0,RP1
.org 0x228E
    BGE +3 ; boss.c:764      BGE +3
.org 0x2290
    JMP 0x2182 ; boss.c:765      JMP L_71
.org 0x2293
    LDI16 RP0,0x0000 ; boss.c:769      LDI16 RP0,0
.org 0x2297
    LDI16 RP1,0x0008 ; boss.c:771      LDI16 RP1,8
.org 0x229B
    ADD16 RP3,RP1 ; boss.c:772      ADD16 RP3,RP1
.org 0x229D
    RET ; boss.c:773      RET
.org 0x229E
    HALT ; boss.c:775      HALT
.org 0x229F
    JR -3 ; boss.c:776      JR __frame_fault
.org 0x22A1
    LDI16 RP2,0x0000 ; boss.c:779      LDI16 RP2,0
.org 0x22A5
    SHR R3 ; boss.c:781      SHR R3
.org 0x22A7
    RCR R2 ; boss.c:782      RCR R2
.org 0x22A9
    BCC +2 ; boss.c:783      BCC __mul_next
.org 0x22AB
    ADD16 RP2,RP0 ; boss.c:784      ADD16 RP2,RP0
.org 0x22AD
    ADD16 RP0,RP0 ; boss.c:786      ADD16 RP0,RP0
.org 0x22AF
    TEST R3,R3 ; boss.c:787      TEST R3,R3
.org 0x22B1
    BNE -14 ; boss.c:788      BNE __mul_loop
.org 0x22B3
    TEST R2,R2 ; boss.c:789      TEST R2,R2
.org 0x22B5
    BNE -18 ; boss.c:790      BNE __mul_loop
.org 0x22B7
    MOV16 RP0,RP2 ; boss.c:791      MOV16 RP0,RP2
.org 0x22B9
    RET ; boss.c:792      RET
.org 0x22BA
    PUSH16 RP3 ; boss.c:797      PUSH16 RP3
.org 0x22BC
    LDI R7,0x00 ; boss.c:798      LDI R7,0
.org 0x22BF
    TEST R1,R1 ; boss.c:799      TEST R1,R1
.org 0x22C1
    BPL +9 ; boss.c:800      BPL __div_rhs
.org 0x22C3
    NOT R0 ; boss.c:801      NOT R0
.org 0x22C5
    NOT R1 ; boss.c:802      NOT R1
.org 0x22C7
    INC16 RP0 ; boss.c:803      INC16 RP0
.org 0x22C9
    LDI R7,0x03 ; boss.c:804      LDI R7,3
.org 0x22CC
    TEST R3,R3 ; boss.c:806      TEST R3,R3
.org 0x22CE
    BPL +16 ; boss.c:807      BPL __div_run
.org 0x22D0
    NOT R2 ; boss.c:808      NOT R2
.org 0x22D2
    NOT R3 ; boss.c:809      NOT R3
.org 0x22D4
    INC16 RP1 ; boss.c:810      INC16 RP1
.org 0x22D6
    XORI R7,0x01 ; boss.c:811      XORI R7,1
.org 0x22D9
    JR +5 ; boss.c:812      JR __div_run
.org 0x22DB
    PUSH16 RP3 ; boss.c:814      PUSH16 RP3
.org 0x22DD
    LDI R7,0x00 ; boss.c:815      LDI R7,0
.org 0x22E0
    MOV R6,R2 ; boss.c:817      MOV R6,R2
.org 0x22E2
    OR R6,R3 ; boss.c:818      OR R6,R3
.org 0x22E4
    BEQ +46 ; boss.c:819      BEQ __div_zero
.org 0x22E6
    LDI R6,0x10 ; boss.c:820      LDI R6,16
.org 0x22E9
    LDI16 RP2,0x0000 ; boss.c:821      LDI16 RP2,0
.org 0x22ED
    ADD16 RP0,RP0 ; boss.c:823      ADD16 RP0,RP0
.org 0x22EF
    ADC16 RP2,RP2 ; boss.c:824      ADC16 RP2,RP2
.org 0x22F1
    CMP16 RP2,RP1 ; boss.c:825      CMP16 RP2,RP1
.org 0x22F3
    BLO +4 ; boss.c:826      BLO __div_next
.org 0x22F5
    SUB16 RP2,RP1 ; boss.c:827      SUB16 RP2,RP1
.org 0x22F7
    INC16 RP0 ; boss.c:828      INC16 RP0
.org 0x22F9
    DEC R6 ; boss.c:830      DEC R6
.org 0x22FB
    BNE -16 ; boss.c:831      BNE __div_loop
.org 0x22FD
    SHR R7 ; boss.c:832      SHR R7
.org 0x22FF
    BCC +6 ; boss.c:833      BCC __div_sign_r
.org 0x2301
    NOT R0 ; boss.c:834      NOT R0
.org 0x2303
    NOT R1 ; boss.c:835      NOT R1
.org 0x2305
    INC16 RP0 ; boss.c:836      INC16 RP0
.org 0x2307
    SHR R7 ; boss.c:838      SHR R7
.org 0x2309
    BCC +6 ; boss.c:839      BCC __div_done
.org 0x230B
    NOT R4 ; boss.c:840      NOT R4
.org 0x230D
    NOT R5 ; boss.c:841      NOT R5
.org 0x230F
    INC16 RP2 ; boss.c:842      INC16 RP2
.org 0x2311
    POP16 RP3 ; boss.c:844      POP16 RP3
.org 0x2313
    RET ; boss.c:845      RET
.org 0x2314
    HALT ; boss.c:847      HALT
.org 0x2315
    JR -3 ; boss.c:848      JR __div_zero
.org 0x2317
    RET ; effects.c:14      RET
.org 0x2318
    LDI16 RP1,0x0008 ; effects.c:18      LDI16 RP1,8
.org 0x231C
    SUB16 RP3,RP1 ; effects.c:19      SUB16 RP3,RP1
.org 0x231E
    LDI16 RP1,0xA000 ; effects.c:20      LDI16 RP1,0xA000
.org 0x2322
    CMP16 RP3,RP1 ; effects.c:21      CMP16 RP3,RP1
.org 0x2324
    BHS +3 ; effects.c:22      BHS +3
.org 0x2326
    JMP 0x290F ; effects.c:23      JMP __frame_fault
.org 0x2329
    LDI16 RP0,0x0000 ; effects.c:27      LDI16 RP0,0x0000
.org 0x232D
    LDI R1,0x00 ; effects.c:28      LDI R1,0
.org 0x2330
    STXI [RP3+0],R0 ; effects.c:29      STXI [RP3+0],R0
.org 0x2333
    JR +64 ; effects.c:30      JR L_9
.org 0x2335
    LDI16 RP0,0x8034 ; effects.c:32      LDI16 RP0,g_fx_0
.org 0x2339
    LDXI R2,[RP3+0] ; effects.c:33      LDXI R2,[RP3+0]
.org 0x233C
    LDI R3,0x00 ; effects.c:34      LDI R3,0
.org 0x233F
    PUSH16 RP0 ; effects.c:35      PUSH16 RP0
.org 0x2341
    MOV16 RP0,RP1 ; effects.c:36      MOV16 RP0,RP1
.org 0x2343
    LDI16 RP1,0x0006 ; effects.c:37      LDI16 RP1,6
.org 0x2347
    CALL 0x2912 ; effects.c:38      CALL __mul
.org 0x234A
    MOV16 RP1,RP0 ; effects.c:39      MOV16 RP1,RP0
.org 0x234C
    POP16 RP0 ; effects.c:40      POP16 RP0
.org 0x234E
    ADD16 RP0,RP1 ; effects.c:41      ADD16 RP0,RP1
.org 0x2350
    LDI16 RP1,0x0004 ; effects.c:42      LDI16 RP1,4
.org 0x2354
    ADD16 RP0,RP1 ; effects.c:43      ADD16 RP0,RP1
.org 0x2356
    PUSH16 RP0 ; effects.c:44      PUSH16 RP0
.org 0x2358
    LDI16 RP0,0x0000 ; effects.c:45      LDI16 RP0,0x0000
.org 0x235C
    LDI R1,0x00 ; effects.c:46      LDI R1,0
.org 0x235F
    POP16 RP1 ; effects.c:47      POP16 RP1
.org 0x2361
    STX [RP1],R0 ; effects.c:48      STX [RP1],R0
.org 0x2363
    LDXI R0,[RP3+0] ; effects.c:50      LDXI R0,[RP3+0]
.org 0x2366
    LDI R1,0x00 ; effects.c:51      LDI R1,0
.org 0x2369
    MOV16 RP2,RP0 ; effects.c:52      MOV16 RP2,RP0
.org 0x236B
    INC16 RP0 ; effects.c:53      INC16 RP0
.org 0x236D
    LDI R1,0x00 ; effects.c:54      LDI R1,0
.org 0x2370
    STXI [RP3+0],R0 ; effects.c:55      STXI [RP3+0],R0
.org 0x2373
    MOV16 RP0,RP2 ; effects.c:56      MOV16 RP0,RP2
.org 0x2375
    LDXI R0,[RP3+0] ; effects.c:58      LDXI R0,[RP3+0]
.org 0x2378
    LDI R1,0x00 ; effects.c:59      LDI R1,0
.org 0x237B
    LDI16 RP1,0x0008 ; effects.c:60      LDI16 RP1,0x0008
.org 0x237F
    CMP16 RP0,RP1 ; effects.c:61      CMP16 RP0,RP1
.org 0x2381
    BLT -78 ; effects.c:62      BLT L_6
.org 0x2383
    LDI16 RP0,0x0000 ; effects.c:67      LDI16 RP0,0
.org 0x2387
    LDI16 RP1,0x0008 ; effects.c:69      LDI16 RP1,8
.org 0x238B
    ADD16 RP3,RP1 ; effects.c:70      ADD16 RP3,RP1
.org 0x238D
    RET ; effects.c:71      RET
.org 0x238E
    LDI16 RP1,0x000C ; effects.c:75      LDI16 RP1,12
.org 0x2392
    SUB16 RP3,RP1 ; effects.c:76      SUB16 RP3,RP1
.org 0x2394
    LDI16 RP1,0xA000 ; effects.c:77      LDI16 RP1,0xA000
.org 0x2398
    CMP16 RP3,RP1 ; effects.c:78      CMP16 RP3,RP1
.org 0x239A
    BHS +3 ; effects.c:79      BHS +3
.org 0x239C
    JMP 0x290F ; effects.c:80      JMP __frame_fault
.org 0x239F
    LDS16 RP0,[SP+6] ; effects.c:81      LDS16 RP0,[SP+6]
.org 0x23A2
    STXI16 [RP3+0],RP0 ; effects.c:82      STXI16 [RP3+0],RP0
.org 0x23A5
    LDS16 RP0,[SP+4] ; effects.c:83      LDS16 RP0,[SP+4]
.org 0x23A8
    STXI16 [RP3+2],RP0 ; effects.c:84      STXI16 [RP3+2],RP0
.org 0x23AB
    LDS16 RP0,[SP+2] ; effects.c:85      LDS16 RP0,[SP+2]
.org 0x23AE
    STXI [RP3+4],R0 ; effects.c:86      STXI [RP3+4],R0
.org 0x23B1
    LDXI16 RP0,[RP3+0] ; effects.c:89      LDXI16 RP0,[RP3+0]
.org 0x23B4
    PUSH16 RP0 ; effects.c:90      PUSH16 RP0
.org 0x23B6
    LDXI16 RP0,[RP3+2] ; effects.c:91      LDXI16 RP0,[RP3+2]
.org 0x23B9
    PUSH16 RP0 ; effects.c:92      PUSH16 RP0
.org 0x23BB
    LDI16 RP0,0x0000 ; effects.c:93      LDI16 RP0,0x0000
.org 0x23BF
    LDI R1,0x00 ; effects.c:94      LDI R1,0
.org 0x23C2
    PUSH16 RP0 ; effects.c:95      PUSH16 RP0
.org 0x23C4
    CALL 0x27AF ; effects.c:96      CALL fn_add_78
.org 0x23C7
    ADJSP +6 ; effects.c:97      ADJSP +6
.org 0x23C9
    LDXI R0,[RP3+4] ; effects.c:98      LDXI R0,[RP3+4]
.org 0x23CC
    LDI R1,0x00 ; effects.c:99      LDI R1,0
.org 0x23CF
    OR R0,R1 ; effects.c:100      OR R0,R1
.org 0x23D1
    BEQ +74 ; effects.c:101      BEQ L_13
.org 0x23D3
    LDXI16 RP0,[RP3+0] ; effects.c:103      LDXI16 RP0,[RP3+0]
.org 0x23D6
    LDI16 RP1,0x0008 ; effects.c:104      LDI16 RP1,0x0008
.org 0x23DA
    SUB16 RP0,RP1 ; effects.c:105      SUB16 RP0,RP1
.org 0x23DC
    PUSH16 RP0 ; effects.c:106      PUSH16 RP0
.org 0x23DE
    LDXI16 RP0,[RP3+2] ; effects.c:107      LDXI16 RP0,[RP3+2]
.org 0x23E1
    LDI16 RP1,0x0006 ; effects.c:108      LDI16 RP1,0x0006
.org 0x23E5
    SUB16 RP0,RP1 ; effects.c:109      SUB16 RP0,RP1
.org 0x23E7
    PUSH16 RP0 ; effects.c:110      PUSH16 RP0
.org 0x23E9
    LDI16 RP0,0x0000 ; effects.c:111      LDI16 RP0,0x0000
.org 0x23ED
    LDI R1,0x00 ; effects.c:112      LDI R1,0
.org 0x23F0
    PUSH16 RP0 ; effects.c:113      PUSH16 RP0
.org 0x23F2
    CALL 0x27AF ; effects.c:114      CALL fn_add_78
.org 0x23F5
    ADJSP +6 ; effects.c:115      ADJSP +6
.org 0x23F7
    LDXI16 RP0,[RP3+0] ; effects.c:116      LDXI16 RP0,[RP3+0]
.org 0x23FA
    LDI16 RP1,0x0008 ; effects.c:117      LDI16 RP1,0x0008
.org 0x23FE
    ADD16 RP0,RP1 ; effects.c:118      ADD16 RP0,RP1
.org 0x2400
    PUSH16 RP0 ; effects.c:119      PUSH16 RP0
.org 0x2402
    LDXI16 RP0,[RP3+2] ; effects.c:120      LDXI16 RP0,[RP3+2]
.org 0x2405
    LDI16 RP1,0x0006 ; effects.c:121      LDI16 RP1,0x0006
.org 0x2409
    SUB16 RP0,RP1 ; effects.c:122      SUB16 RP0,RP1
.org 0x240B
    PUSH16 RP0 ; effects.c:123      PUSH16 RP0
.org 0x240D
    LDI16 RP0,0x0000 ; effects.c:124      LDI16 RP0,0x0000
.org 0x2411
    LDI R1,0x00 ; effects.c:125      LDI R1,0
.org 0x2414
    PUSH16 RP0 ; effects.c:126      PUSH16 RP0
.org 0x2416
    CALL 0x27AF ; effects.c:127      CALL fn_add_78
.org 0x2419
    ADJSP +6 ; effects.c:128      ADJSP +6
.org 0x241B
    JR +54 ; effects.c:130      JR L_14
.org 0x241D
    LDXI16 RP0,[RP3+0] ; effects.c:132      LDXI16 RP0,[RP3+0]
.org 0x2420
    PUSH16 RP0 ; effects.c:133      PUSH16 RP0
.org 0x2422
    LDXI16 RP0,[RP3+2] ; effects.c:134      LDXI16 RP0,[RP3+2]
.org 0x2425
    PUSH16 RP0 ; effects.c:135      PUSH16 RP0
.org 0x2427
    LDI16 RP0,0x0001 ; effects.c:136      LDI16 RP0,0x0001
.org 0x242B
    LDI R1,0x00 ; effects.c:137      LDI R1,0
.org 0x242E
    PUSH16 RP0 ; effects.c:138      PUSH16 RP0
.org 0x2430
    CALL 0x27AF ; effects.c:139      CALL fn_add_78
.org 0x2433
    ADJSP +6 ; effects.c:140      ADJSP +6
.org 0x2435
    LDXI16 RP0,[RP3+0] ; effects.c:141      LDXI16 RP0,[RP3+0]
.org 0x2438
    LDI16 RP1,0x0008 ; effects.c:142      LDI16 RP1,0x0008
.org 0x243C
    ADD16 RP0,RP1 ; effects.c:143      ADD16 RP0,RP1
.org 0x243E
    PUSH16 RP0 ; effects.c:144      PUSH16 RP0
.org 0x2440
    LDXI16 RP0,[RP3+2] ; effects.c:145      LDXI16 RP0,[RP3+2]
.org 0x2443
    PUSH16 RP0 ; effects.c:146      PUSH16 RP0
.org 0x2445
    LDI16 RP0,0x0002 ; effects.c:147      LDI16 RP0,0x0002
.org 0x2449
    LDI R1,0x00 ; effects.c:148      LDI R1,0
.org 0x244C
    PUSH16 RP0 ; effects.c:149      PUSH16 RP0
.org 0x244E
    CALL 0x27AF ; effects.c:150      CALL fn_add_78
.org 0x2451
    ADJSP +6 ; effects.c:151      ADJSP +6
.org 0x2453
    LDI16 RP0,0x0000 ; effects.c:155      LDI16 RP0,0
.org 0x2457
    LDI16 RP1,0x000C ; effects.c:157      LDI16 RP1,12
.org 0x245B
    ADD16 RP3,RP1 ; effects.c:158      ADD16 RP3,RP1
.org 0x245D
    RET ; effects.c:159      RET
.org 0x245E
    LDI16 RP1,0x0008 ; effects.c:163      LDI16 RP1,8
.org 0x2462
    SUB16 RP3,RP1 ; effects.c:164      SUB16 RP3,RP1
.org 0x2464
    LDI16 RP1,0xA000 ; effects.c:165      LDI16 RP1,0xA000
.org 0x2468
    CMP16 RP3,RP1 ; effects.c:166      CMP16 RP3,RP1
.org 0x246A
    BHS +3 ; effects.c:167      BHS +3
.org 0x246C
    JMP 0x290F ; effects.c:168      JMP __frame_fault
.org 0x246F
    LDI16 RP0,0x0000 ; effects.c:172      LDI16 RP0,0x0000
.org 0x2473
    LDI R1,0x00 ; effects.c:173      LDI R1,0
.org 0x2476
    STXI [RP3+0],R0 ; effects.c:174      STXI [RP3+0],R0
.org 0x2479
    JMP 0x2621 ; effects.c:175      JMP L_25
.org 0x247C
    LDI16 RP0,0x8034 ; effects.c:177      LDI16 RP0,g_fx_0
.org 0x2480
    LDXI R2,[RP3+0] ; effects.c:178      LDXI R2,[RP3+0]
.org 0x2483
    LDI R3,0x00 ; effects.c:179      LDI R3,0
.org 0x2486
    PUSH16 RP0 ; effects.c:180      PUSH16 RP0
.org 0x2488
    MOV16 RP0,RP1 ; effects.c:181      MOV16 RP0,RP1
.org 0x248A
    LDI16 RP1,0x0006 ; effects.c:182      LDI16 RP1,6
.org 0x248E
    CALL 0x2912 ; effects.c:183      CALL __mul
.org 0x2491
    MOV16 RP1,RP0 ; effects.c:184      MOV16 RP1,RP0
.org 0x2493
    POP16 RP0 ; effects.c:185      POP16 RP0
.org 0x2495
    ADD16 RP0,RP1 ; effects.c:186      ADD16 RP0,RP1
.org 0x2497
    LDI16 RP1,0x0004 ; effects.c:187      LDI16 RP1,4
.org 0x249B
    ADD16 RP0,RP1 ; effects.c:188      ADD16 RP0,RP1
.org 0x249D
    LDX R0,[RP0] ; effects.c:189      LDX R0,[RP0]
.org 0x249F
    LDI R1,0x00 ; effects.c:190      LDI R1,0
.org 0x24A2
    OR R0,R1 ; effects.c:191      OR R0,R1
.org 0x24A4
    BNE +3 ; effects.c:192      BNE +3
.org 0x24A6
    JMP 0x260F ; effects.c:193      JMP L_26
.org 0x24A9
    LDI16 RP0,0x8064 ; effects.c:194      LDI16 RP0,g_age_48
.org 0x24AD
    LDXI R2,[RP3+0] ; effects.c:195      LDXI R2,[RP3+0]
.org 0x24B0
    LDI R3,0x00 ; effects.c:196      LDI R3,0
.org 0x24B3
    ADD16 RP0,RP1 ; effects.c:197      ADD16 RP0,RP1
.org 0x24B5
    PUSH16 RP0 ; effects.c:198      PUSH16 RP0
.org 0x24B7
    LDX R0,[RP0] ; effects.c:199      LDX R0,[RP0]
.org 0x24B9
    LDI R1,0x00 ; effects.c:200      LDI R1,0
.org 0x24BC
    MOV16 RP2,RP0 ; effects.c:201      MOV16 RP2,RP0
.org 0x24BE
    INC16 RP0 ; effects.c:202      INC16 RP0
.org 0x24C0
    LDI R1,0x00 ; effects.c:203      LDI R1,0
.org 0x24C3
    POP16 RP1 ; effects.c:204      POP16 RP1
.org 0x24C5
    STX [RP1],R0 ; effects.c:205      STX [RP1],R0
.org 0x24C7
    MOV16 RP0,RP2 ; effects.c:206      MOV16 RP0,RP2
.org 0x24C9
    LDI16 RP0,0x8064 ; effects.c:207      LDI16 RP0,g_age_48
.org 0x24CD
    LDXI R2,[RP3+0] ; effects.c:208      LDXI R2,[RP3+0]
.org 0x24D0
    LDI R3,0x00 ; effects.c:209      LDI R3,0
.org 0x24D3
    ADD16 RP0,RP1 ; effects.c:210      ADD16 RP0,RP1
.org 0x24D5
    LDX R0,[RP0] ; effects.c:211      LDX R0,[RP0]
.org 0x24D7
    LDI R1,0x00 ; effects.c:212      LDI R1,0
.org 0x24DA
    LDI16 RP1,0x0018 ; effects.c:213      LDI16 RP1,0x0018
.org 0x24DE
    CMP16 RP0,RP1 ; effects.c:214      CMP16 RP0,RP1
.org 0x24E0
    BLT +49 ; effects.c:215      BLT L_29
.org 0x24E2
    LDI16 RP0,0x8034 ; effects.c:217      LDI16 RP0,g_fx_0
.org 0x24E6
    LDXI R2,[RP3+0] ; effects.c:218      LDXI R2,[RP3+0]
.org 0x24E9
    LDI R3,0x00 ; effects.c:219      LDI R3,0
.org 0x24EC
    PUSH16 RP0 ; effects.c:220      PUSH16 RP0
.org 0x24EE
    MOV16 RP0,RP1 ; effects.c:221      MOV16 RP0,RP1
.org 0x24F0
    LDI16 RP1,0x0006 ; effects.c:222      LDI16 RP1,6
.org 0x24F4
    CALL 0x2912 ; effects.c:223      CALL __mul
.org 0x24F7
    MOV16 RP1,RP0 ; effects.c:224      MOV16 RP1,RP0
.org 0x24F9
    POP16 RP0 ; effects.c:225      POP16 RP0
.org 0x24FB
    ADD16 RP0,RP1 ; effects.c:226      ADD16 RP0,RP1
.org 0x24FD
    LDI16 RP1,0x0004 ; effects.c:227      LDI16 RP1,4
.org 0x2501
    ADD16 RP0,RP1 ; effects.c:228      ADD16 RP0,RP1
.org 0x2503
    PUSH16 RP0 ; effects.c:229      PUSH16 RP0
.org 0x2505
    LDI16 RP0,0x0000 ; effects.c:230      LDI16 RP0,0x0000
.org 0x2509
    LDI R1,0x00 ; effects.c:231      LDI R1,0
.org 0x250C
    POP16 RP1 ; effects.c:232      POP16 RP1
.org 0x250E
    STX [RP1],R0 ; effects.c:233      STX [RP1],R0
.org 0x2510
    JMP 0x260F ; effects.c:234      JMP L_30
.org 0x2513
    LDI16 RP0,0x8034 ; effects.c:236      LDI16 RP0,g_fx_0
.org 0x2517
    LDXI R2,[RP3+0] ; effects.c:237      LDXI R2,[RP3+0]
.org 0x251A
    LDI R3,0x00 ; effects.c:238      LDI R3,0
.org 0x251D
    PUSH16 RP0 ; effects.c:239      PUSH16 RP0
.org 0x251F
    MOV16 RP0,RP1 ; effects.c:240      MOV16 RP0,RP1
.org 0x2521
    LDI16 RP1,0x0006 ; effects.c:241      LDI16 RP1,6
.org 0x2525
    CALL 0x2912 ; effects.c:242      CALL __mul
.org 0x2528
    MOV16 RP1,RP0 ; effects.c:243      MOV16 RP1,RP0
.org 0x252A
    POP16 RP0 ; effects.c:244      POP16 RP0
.org 0x252C
    ADD16 RP0,RP1 ; effects.c:245      ADD16 RP0,RP1
.org 0x252E
    LDI16 RP1,0x0005 ; effects.c:246      LDI16 RP1,5
.org 0x2532
    ADD16 RP0,RP1 ; effects.c:247      ADD16 RP0,RP1
.org 0x2534
    LDX R0,[RP0] ; effects.c:248      LDX R0,[RP0]
.org 0x2536
    LDI R1,0x00 ; effects.c:249      LDI R1,0
.org 0x2539
    OR R0,R1 ; effects.c:250      OR R0,R1
.org 0x253B
    BNE +3 ; effects.c:251      BNE +3
.org 0x253D
    JMP 0x260F ; effects.c:252      JMP L_31
.org 0x2540
    LDI16 RP0,0x8064 ; effects.c:253      LDI16 RP0,g_age_48
.org 0x2544
    LDXI R2,[RP3+0] ; effects.c:254      LDXI R2,[RP3+0]
.org 0x2547
    LDI R3,0x00 ; effects.c:255      LDI R3,0
.org 0x254A
    ADD16 RP0,RP1 ; effects.c:256      ADD16 RP0,RP1
.org 0x254C
    LDX R0,[RP0] ; effects.c:257      LDX R0,[RP0]
.org 0x254E
    LDI R1,0x00 ; effects.c:258      LDI R1,0
.org 0x2551
    ANDI R0,0x01 ; effects.c:259      ANDI R0,1
.org 0x2554
    LDI R1,0x00 ; effects.c:260      LDI R1,0
.org 0x2557
    OR R0,R1 ; effects.c:261      OR R0,R1
.org 0x2559
    BNE +3 ; effects.c:262      BNE +3
.org 0x255B
    JMP 0x25E0 ; effects.c:263      JMP L_34
.org 0x255E
    LDI16 RP0,0x8034 ; effects.c:264      LDI16 RP0,g_fx_0
.org 0x2562
    LDXI R2,[RP3+0] ; effects.c:265      LDXI R2,[RP3+0]
.org 0x2565
    LDI R3,0x00 ; effects.c:266      LDI R3,0
.org 0x2568
    PUSH16 RP0 ; effects.c:267      PUSH16 RP0
.org 0x256A
    MOV16 RP0,RP1 ; effects.c:268      MOV16 RP0,RP1
.org 0x256C
    LDI16 RP1,0x0006 ; effects.c:269      LDI16 RP1,6
.org 0x2570
    CALL 0x2912 ; effects.c:270      CALL __mul
.org 0x2573
    MOV16 RP1,RP0 ; effects.c:271      MOV16 RP1,RP0
.org 0x2575
    POP16 RP0 ; effects.c:272      POP16 RP0
.org 0x2577
    ADD16 RP0,RP1 ; effects.c:273      ADD16 RP0,RP1
.org 0x2579
    LDI16 RP1,0x0005 ; effects.c:274      LDI16 RP1,5
.org 0x257D
    ADD16 RP0,RP1 ; effects.c:275      ADD16 RP0,RP1
.org 0x257F
    LDX R0,[RP0] ; effects.c:276      LDX R0,[RP0]
.org 0x2581
    LDI R1,0x00 ; effects.c:277      LDI R1,0
.org 0x2584
    LDI16 RP1,0x0001 ; effects.c:278      LDI16 RP1,0x0001
.org 0x2588
    CMP16 RP0,RP1 ; effects.c:279      CMP16 RP0,RP1
.org 0x258A
    BNE +43 ; effects.c:280      BNE L_37
.org 0x258C
    LDI16 RP0,0x8034 ; effects.c:282      LDI16 RP0,g_fx_0
.org 0x2590
    LDXI R2,[RP3+0] ; effects.c:283      LDXI R2,[RP3+0]
.org 0x2593
    LDI R3,0x00 ; effects.c:284      LDI R3,0
.org 0x2596
    PUSH16 RP0 ; effects.c:285      PUSH16 RP0
.org 0x2598
    MOV16 RP0,RP1 ; effects.c:286      MOV16 RP0,RP1
.org 0x259A
    LDI16 RP1,0x0006 ; effects.c:287      LDI16 RP1,6
.org 0x259E
    CALL 0x2912 ; effects.c:288      CALL __mul
.org 0x25A1
    MOV16 RP1,RP0 ; effects.c:289      MOV16 RP1,RP0
.org 0x25A3
    POP16 RP0 ; effects.c:290      POP16 RP0
.org 0x25A5
    ADD16 RP0,RP1 ; effects.c:291      ADD16 RP0,RP1
.org 0x25A7
    PUSH16 RP0 ; effects.c:292      PUSH16 RP0
.org 0x25A9
    LDX16 RP0,[RP0] ; effects.c:293      LDX16 RP0,[RP0]
.org 0x25AB
    MOV16 RP2,RP0 ; effects.c:294      MOV16 RP2,RP0
.org 0x25AD
    DEC16 RP0 ; effects.c:295      DEC16 RP0
.org 0x25AF
    POP16 RP1 ; effects.c:296      POP16 RP1
.org 0x25B1
    STX16 [RP1],RP0 ; effects.c:297      STX16 [RP1],RP0
.org 0x25B3
    MOV16 RP0,RP2 ; effects.c:298      MOV16 RP0,RP2
.org 0x25B5
    JR +41 ; effects.c:299      JR L_38
.org 0x25B7
    LDI16 RP0,0x8034 ; effects.c:301      LDI16 RP0,g_fx_0
.org 0x25BB
    LDXI R2,[RP3+0] ; effects.c:302      LDXI R2,[RP3+0]
.org 0x25BE
    LDI R3,0x00 ; effects.c:303      LDI R3,0
.org 0x25C1
    PUSH16 RP0 ; effects.c:304      PUSH16 RP0
.org 0x25C3
    MOV16 RP0,RP1 ; effects.c:305      MOV16 RP0,RP1
.org 0x25C5
    LDI16 RP1,0x0006 ; effects.c:306      LDI16 RP1,6
.org 0x25C9
    CALL 0x2912 ; effects.c:307      CALL __mul
.org 0x25CC
    MOV16 RP1,RP0 ; effects.c:308      MOV16 RP1,RP0
.org 0x25CE
    POP16 RP0 ; effects.c:309      POP16 RP0
.org 0x25D0
    ADD16 RP0,RP1 ; effects.c:310      ADD16 RP0,RP1
.org 0x25D2
    PUSH16 RP0 ; effects.c:311      PUSH16 RP0
.org 0x25D4
    LDX16 RP0,[RP0] ; effects.c:312      LDX16 RP0,[RP0]
.org 0x25D6
    MOV16 RP2,RP0 ; effects.c:313      MOV16 RP2,RP0
.org 0x25D8
    INC16 RP0 ; effects.c:314      INC16 RP0
.org 0x25DA
    POP16 RP1 ; effects.c:315      POP16 RP1
.org 0x25DC
    STX16 [RP1],RP0 ; effects.c:316      STX16 [RP1],RP0
.org 0x25DE
    MOV16 RP0,RP2 ; effects.c:317      MOV16 RP0,RP2
.org 0x25E0
    LDI16 RP0,0x8034 ; effects.c:321      LDI16 RP0,g_fx_0
.org 0x25E4
    LDXI R2,[RP3+0] ; effects.c:322      LDXI R2,[RP3+0]
.org 0x25E7
    LDI R3,0x00 ; effects.c:323      LDI R3,0
.org 0x25EA
    PUSH16 RP0 ; effects.c:324      PUSH16 RP0
.org 0x25EC
    MOV16 RP0,RP1 ; effects.c:325      MOV16 RP0,RP1
.org 0x25EE
    LDI16 RP1,0x0006 ; effects.c:326      LDI16 RP1,6
.org 0x25F2
    CALL 0x2912 ; effects.c:327      CALL __mul
.org 0x25F5
    MOV16 RP1,RP0 ; effects.c:328      MOV16 RP1,RP0
.org 0x25F7
    POP16 RP0 ; effects.c:329      POP16 RP0
.org 0x25F9
    ADD16 RP0,RP1 ; effects.c:330      ADD16 RP0,RP1
.org 0x25FB
    LDI16 RP1,0x0002 ; effects.c:331      LDI16 RP1,2
.org 0x25FF
    ADD16 RP0,RP1 ; effects.c:332      ADD16 RP0,RP1
.org 0x2601
    PUSH16 RP0 ; effects.c:333      PUSH16 RP0
.org 0x2603
    LDX16 RP0,[RP0] ; effects.c:334      LDX16 RP0,[RP0]
.org 0x2605
    MOV16 RP2,RP0 ; effects.c:335      MOV16 RP2,RP0
.org 0x2607
    INC16 RP0 ; effects.c:336      INC16 RP0
.org 0x2609
    POP16 RP1 ; effects.c:337      POP16 RP1
.org 0x260B
    STX16 [RP1],RP0 ; effects.c:338      STX16 [RP1],RP0
.org 0x260D
    MOV16 RP0,RP2 ; effects.c:339      MOV16 RP0,RP2
.org 0x260F
    LDXI R0,[RP3+0] ; effects.c:346      LDXI R0,[RP3+0]
.org 0x2612
    LDI R1,0x00 ; effects.c:347      LDI R1,0
.org 0x2615
    MOV16 RP2,RP0 ; effects.c:348      MOV16 RP2,RP0
.org 0x2617
    INC16 RP0 ; effects.c:349      INC16 RP0
.org 0x2619
    LDI R1,0x00 ; effects.c:350      LDI R1,0
.org 0x261C
    STXI [RP3+0],R0 ; effects.c:351      STXI [RP3+0],R0
.org 0x261F
    MOV16 RP0,RP2 ; effects.c:352      MOV16 RP0,RP2
.org 0x2621
    LDXI R0,[RP3+0] ; effects.c:354      LDXI R0,[RP3+0]
.org 0x2624
    LDI R1,0x00 ; effects.c:355      LDI R1,0
.org 0x2627
    LDI16 RP1,0x0008 ; effects.c:356      LDI16 RP1,0x0008
.org 0x262B
    CMP16 RP0,RP1 ; effects.c:357      CMP16 RP0,RP1
.org 0x262D
    BGE +3 ; effects.c:358      BGE +3
.org 0x262F
    JMP 0x247C ; effects.c:359      JMP L_22
.org 0x2632
    LDI16 RP0,0x0000 ; effects.c:363      LDI16 RP0,0
.org 0x2636
    LDI16 RP1,0x0008 ; effects.c:365      LDI16 RP1,8
.org 0x263A
    ADD16 RP3,RP1 ; effects.c:366      ADD16 RP3,RP1
.org 0x263C
    RET ; effects.c:367      RET
.org 0x263D
    LDI16 RP1,0x0010 ; effects.c:371      LDI16 RP1,16
.org 0x2641
    SUB16 RP3,RP1 ; effects.c:372      SUB16 RP3,RP1
.org 0x2643
    LDI16 RP1,0xA000 ; effects.c:373      LDI16 RP1,0xA000
.org 0x2647
    CMP16 RP3,RP1 ; effects.c:374      CMP16 RP3,RP1
.org 0x2649
    BHS +3 ; effects.c:375      BHS +3
.org 0x264B
    JMP 0x290F ; effects.c:376      JMP __frame_fault
.org 0x264E
    LDI16 RP0,0x0000 ; effects.c:381      LDI16 RP0,0x0000
.org 0x2652
    LDI R1,0x00 ; effects.c:382      LDI R1,0
.org 0x2655
    STXI [RP3+0],R0 ; effects.c:383      STXI [RP3+0],R0
.org 0x2658
    JMP 0x2793 ; effects.c:384      JMP L_48
.org 0x265B
    LDI16 RP0,0x8034 ; effects.c:386      LDI16 RP0,g_fx_0
.org 0x265F
    LDXI R2,[RP3+0] ; effects.c:387      LDXI R2,[RP3+0]
.org 0x2662
    LDI R3,0x00 ; effects.c:388      LDI R3,0
.org 0x2665
    PUSH16 RP0 ; effects.c:389      PUSH16 RP0
.org 0x2667
    MOV16 RP0,RP1 ; effects.c:390      MOV16 RP0,RP1
.org 0x2669
    LDI16 RP1,0x0006 ; effects.c:391      LDI16 RP1,6
.org 0x266D
    CALL 0x2912 ; effects.c:392      CALL __mul
.org 0x2670
    MOV16 RP1,RP0 ; effects.c:393      MOV16 RP1,RP0
.org 0x2672
    POP16 RP0 ; effects.c:394      POP16 RP0
.org 0x2674
    ADD16 RP0,RP1 ; effects.c:395      ADD16 RP0,RP1
.org 0x2676
    LDI16 RP1,0x0005 ; effects.c:396      LDI16 RP1,5
.org 0x267A
    ADD16 RP0,RP1 ; effects.c:397      ADD16 RP0,RP1
.org 0x267C
    LDX R0,[RP0] ; effects.c:398      LDX R0,[RP0]
.org 0x267E
    LDI R1,0x00 ; effects.c:399      LDI R1,0
.org 0x2681
    OR R0,R1 ; effects.c:400      OR R0,R1
.org 0x2683
    BEQ +6 ; effects.c:401      BEQ L_50
.org 0x2685
    LDI16 RP0,0x802C ; effects.c:403      LDI16 RP0,0x802C
.org 0x2689
    JR +49 ; effects.c:404      JR L_51
.org 0x268B
    LDI16 RP0,0x8020 ; effects.c:406      LDI16 RP0,0x8020
.org 0x268F
    PUSH16 RP0 ; effects.c:407      PUSH16 RP0
.org 0x2691
    LDI16 RP0,0x8064 ; effects.c:408      LDI16 RP0,g_age_48
.org 0x2695
    LDXI R2,[RP3+0] ; effects.c:409      LDXI R2,[RP3+0]
.org 0x2698
    LDI R3,0x00 ; effects.c:410      LDI R3,0
.org 0x269B
    ADD16 RP0,RP1 ; effects.c:411      ADD16 RP0,RP1
.org 0x269D
    LDX R0,[RP0] ; effects.c:412      LDX R0,[RP0]
.org 0x269F
    LDI R1,0x00 ; effects.c:413      LDI R1,0
.org 0x26A2
    SAR R1 ; effects.c:414      SAR R1
.org 0x26A4
    RCR R0 ; effects.c:415      RCR R0
.org 0x26A6
    SAR R1 ; effects.c:416      SAR R1
.org 0x26A8
    RCR R0 ; effects.c:417      RCR R0
.org 0x26AA
    SAR R1 ; effects.c:418      SAR R1
.org 0x26AC
    RCR R0 ; effects.c:419      RCR R0
.org 0x26AE
    SHL R0 ; effects.c:420      SHL R0
.org 0x26B0
    RCL R1 ; effects.c:421      RCL R1
.org 0x26B2
    SHL R0 ; effects.c:422      SHL R0
.org 0x26B4
    RCL R1 ; effects.c:423      RCL R1
.org 0x26B6
    MOV16 RP1,RP0 ; effects.c:424      MOV16 RP1,RP0
.org 0x26B8
    POP16 RP0 ; effects.c:425      POP16 RP0
.org 0x26BA
    ADD16 RP0,RP1 ; effects.c:426      ADD16 RP0,RP1
.org 0x26BC
    STXI16 [RP3+1],RP0 ; effects.c:428      STXI16 [RP3+1],RP0
.org 0x26BF
    LDXI R0,[RP3+0] ; effects.c:429      LDXI R0,[RP3+0]
.org 0x26C2
    LDI R1,0x00 ; effects.c:430      LDI R1,0
.org 0x26C5
    LDI R1,0x00 ; effects.c:431      LDI R1,0
.org 0x26C8
    PUSH16 RP0 ; effects.c:432      PUSH16 RP0
.org 0x26CA
    LDI16 RP0,0x8034 ; effects.c:433      LDI16 RP0,g_fx_0
.org 0x26CE
    LDXI R2,[RP3+0] ; effects.c:434      LDXI R2,[RP3+0]
.org 0x26D1
    LDI R3,0x00 ; effects.c:435      LDI R3,0
.org 0x26D4
    PUSH16 RP0 ; effects.c:436      PUSH16 RP0
.org 0x26D6
    MOV16 RP0,RP1 ; effects.c:437      MOV16 RP0,RP1
.org 0x26D8
    LDI16 RP1,0x0006 ; effects.c:438      LDI16 RP1,6
.org 0x26DC
    CALL 0x2912 ; effects.c:439      CALL __mul
.org 0x26DF
    MOV16 RP1,RP0 ; effects.c:440      MOV16 RP1,RP0
.org 0x26E1
    POP16 RP0 ; effects.c:441      POP16 RP0
.org 0x26E3
    ADD16 RP0,RP1 ; effects.c:442      ADD16 RP0,RP1
.org 0x26E5
    LDX16 RP0,[RP0] ; effects.c:443      LDX16 RP0,[RP0]
.org 0x26E7
    PUSH16 RP0 ; effects.c:444      PUSH16 RP0
.org 0x26E9
    LDI16 RP0,0x8034 ; effects.c:445      LDI16 RP0,g_fx_0
.org 0x26ED
    LDXI R2,[RP3+0] ; effects.c:446      LDXI R2,[RP3+0]
.org 0x26F0
    LDI R3,0x00 ; effects.c:447      LDI R3,0
.org 0x26F3
    PUSH16 RP0 ; effects.c:448      PUSH16 RP0
.org 0x26F5
    MOV16 RP0,RP1 ; effects.c:449      MOV16 RP0,RP1
.org 0x26F7
    LDI16 RP1,0x0006 ; effects.c:450      LDI16 RP1,6
.org 0x26FB
    CALL 0x2912 ; effects.c:451      CALL __mul
.org 0x26FE
    MOV16 RP1,RP0 ; effects.c:452      MOV16 RP1,RP0
.org 0x2700
    POP16 RP0 ; effects.c:453      POP16 RP0
.org 0x2702
    ADD16 RP0,RP1 ; effects.c:454      ADD16 RP0,RP1
.org 0x2704
    LDI16 RP1,0x0002 ; effects.c:455      LDI16 RP1,2
.org 0x2708
    ADD16 RP0,RP1 ; effects.c:456      ADD16 RP0,RP1
.org 0x270A
    LDX16 RP0,[RP0] ; effects.c:457      LDX16 RP0,[RP0]
.org 0x270C
    PUSH16 RP0 ; effects.c:458      PUSH16 RP0
.org 0x270E
    LDXI16 RP0,[RP3+1] ; effects.c:459      LDXI16 RP0,[RP3+1]
.org 0x2711
    PUSH16 RP0 ; effects.c:460      PUSH16 RP0
.org 0x2713
    LDI16 RP0,0x8034 ; effects.c:461      LDI16 RP0,g_fx_0
.org 0x2717
    LDXI R2,[RP3+0] ; effects.c:462      LDXI R2,[RP3+0]
.org 0x271A
    LDI R3,0x00 ; effects.c:463      LDI R3,0
.org 0x271D
    PUSH16 RP0 ; effects.c:464      PUSH16 RP0
.org 0x271F
    MOV16 RP0,RP1 ; effects.c:465      MOV16 RP0,RP1
.org 0x2721
    LDI16 RP1,0x0006 ; effects.c:466      LDI16 RP1,6
.org 0x2725
    CALL 0x2912 ; effects.c:467      CALL __mul
.org 0x2728
    MOV16 RP1,RP0 ; effects.c:468      MOV16 RP1,RP0
.org 0x272A
    POP16 RP0 ; effects.c:469      POP16 RP0
.org 0x272C
    ADD16 RP0,RP1 ; effects.c:470      ADD16 RP0,RP1
.org 0x272E
    LDI16 RP1,0x0004 ; effects.c:471      LDI16 RP1,4
.org 0x2732
    ADD16 RP0,RP1 ; effects.c:472      ADD16 RP0,RP1
.org 0x2734
    LDX R0,[RP0] ; effects.c:473      LDX R0,[RP0]
.org 0x2736
    LDI R1,0x00 ; effects.c:474      LDI R1,0
.org 0x2739
    OR R0,R1 ; effects.c:475      OR R0,R1
.org 0x273B
    BEQ +54 ; effects.c:476      BEQ L_52
.org 0x273D
    LDI16 RP0,0x8034 ; effects.c:478      LDI16 RP0,g_fx_0
.org 0x2741
    LDXI R2,[RP3+0] ; effects.c:479      LDXI R2,[RP3+0]
.org 0x2744
    LDI R3,0x00 ; effects.c:480      LDI R3,0
.org 0x2747
    PUSH16 RP0 ; effects.c:481      PUSH16 RP0
.org 0x2749
    MOV16 RP0,RP1 ; effects.c:482      MOV16 RP0,RP1
.org 0x274B
    LDI16 RP1,0x0006 ; effects.c:483      LDI16 RP1,6
.org 0x274F
    CALL 0x2912 ; effects.c:484      CALL __mul
.org 0x2752
    MOV16 RP1,RP0 ; effects.c:485      MOV16 RP1,RP0
.org 0x2754
    POP16 RP0 ; effects.c:486      POP16 RP0
.org 0x2756
    ADD16 RP0,RP1 ; effects.c:487      ADD16 RP0,RP1
.org 0x2758
    LDI16 RP1,0x0005 ; effects.c:488      LDI16 RP1,5
.org 0x275C
    ADD16 RP0,RP1 ; effects.c:489      ADD16 RP0,RP1
.org 0x275E
    LDX R0,[RP0] ; effects.c:490      LDX R0,[RP0]
.org 0x2760
    LDI R1,0x00 ; effects.c:491      LDI R1,0
.org 0x2763
    OR R0,R1 ; effects.c:492      OR R0,R1
.org 0x2765
    BEQ +6 ; effects.c:493      BEQ L_54
.org 0x2767
    LDI16 RP0,0x0001 ; effects.c:495      LDI16 RP0,0x0001
.org 0x276B
    JR +4 ; effects.c:496      JR L_55
.org 0x276D
    LDI16 RP0,0x0003 ; effects.c:498      LDI16 RP0,0x0003
.org 0x2771
    JR +4 ; effects.c:500      JR L_53
.org 0x2773
    LDI16 RP0,0x0000 ; effects.c:502      LDI16 RP0,0x0000
.org 0x2777
    LDI R1,0x00 ; effects.c:504      LDI R1,0
.org 0x277A
    PUSH16 RP0 ; effects.c:505      PUSH16 RP0
.org 0x277C
    CALL 0x46CF ; effects.c:506      CALL c_67726170686963735F656666656374
.org 0x277F
    ADJSP +10 ; effects.c:507      ADJSP +10
.org 0x2781
    LDXI R0,[RP3+0] ; effects.c:510      LDXI R0,[RP3+0]
.org 0x2784
    LDI R1,0x00 ; effects.c:511      LDI R1,0
.org 0x2787
    MOV16 RP2,RP0 ; effects.c:512      MOV16 RP2,RP0
.org 0x2789
    INC16 RP0 ; effects.c:513      INC16 RP0
.org 0x278B
    LDI R1,0x00 ; effects.c:514      LDI R1,0
.org 0x278E
    STXI [RP3+0],R0 ; effects.c:515      STXI [RP3+0],R0
.org 0x2791
    MOV16 RP0,RP2 ; effects.c:516      MOV16 RP0,RP2
.org 0x2793
    LDXI R0,[RP3+0] ; effects.c:518      LDXI R0,[RP3+0]
.org 0x2796
    LDI R1,0x00 ; effects.c:519      LDI R1,0
.org 0x2799
    LDI16 RP1,0x0008 ; effects.c:520      LDI16 RP1,0x0008
.org 0x279D
    CMP16 RP0,RP1 ; effects.c:521      CMP16 RP0,RP1
.org 0x279F
    BGE +3 ; effects.c:522      BGE +3
.org 0x27A1
    JMP 0x265B ; effects.c:523      JMP L_45
.org 0x27A4
    LDI16 RP0,0x0000 ; effects.c:527      LDI16 RP0,0
.org 0x27A8
    LDI16 RP1,0x0010 ; effects.c:529      LDI16 RP1,16
.org 0x27AC
    ADD16 RP3,RP1 ; effects.c:530      ADD16 RP3,RP1
.org 0x27AE
    RET ; effects.c:531      RET
.org 0x27AF
    LDI16 RP1,0x0008 ; effects.c:535      LDI16 RP1,8
.org 0x27B3
    SUB16 RP3,RP1 ; effects.c:536      SUB16 RP3,RP1
.org 0x27B5
    LDI16 RP1,0xA000 ; effects.c:537      LDI16 RP1,0xA000
.org 0x27B9
    CMP16 RP3,RP1 ; effects.c:538      CMP16 RP3,RP1
.org 0x27BB
    BHS +3 ; effects.c:539      BHS +3
.org 0x27BD
    JMP 0x290F ; effects.c:540      JMP __frame_fault
.org 0x27C0
    LDS16 RP0,[SP+6] ; effects.c:541      LDS16 RP0,[SP+6]
.org 0x27C3
    STXI16 [RP3+0],RP0 ; effects.c:542      STXI16 [RP3+0],RP0
.org 0x27C6
    LDS16 RP0,[SP+4] ; effects.c:543      LDS16 RP0,[SP+4]
.org 0x27C9
    STXI16 [RP3+2],RP0 ; effects.c:544      STXI16 [RP3+2],RP0
.org 0x27CC
    LDS16 RP0,[SP+2] ; effects.c:545      LDS16 RP0,[SP+2]
.org 0x27CF
    STXI [RP3+4],R0 ; effects.c:546      STXI [RP3+4],R0
.org 0x27D2
    LDI16 RP0,0x0000 ; effects.c:549      LDI16 RP0,0x0000
.org 0x27D6
    LDI R1,0x00 ; effects.c:550      LDI R1,0
.org 0x27D9
    STXI [RP3+5],R0 ; effects.c:551      STXI [RP3+5],R0
.org 0x27DC
    JMP 0x28F3 ; effects.c:552      JMP L_64
.org 0x27DF
    LDI16 RP0,0x8034 ; effects.c:554      LDI16 RP0,g_fx_0
.org 0x27E3
    LDXI R2,[RP3+5] ; effects.c:555      LDXI R2,[RP3+5]
.org 0x27E6
    LDI R3,0x00 ; effects.c:556      LDI R3,0
.org 0x27E9
    PUSH16 RP0 ; effects.c:557      PUSH16 RP0
.org 0x27EB
    MOV16 RP0,RP1 ; effects.c:558      MOV16 RP0,RP1
.org 0x27ED
    LDI16 RP1,0x0006 ; effects.c:559      LDI16 RP1,6
.org 0x27F1
    CALL 0x2912 ; effects.c:560      CALL __mul
.org 0x27F4
    MOV16 RP1,RP0 ; effects.c:561      MOV16 RP1,RP0
.org 0x27F6
    POP16 RP0 ; effects.c:562      POP16 RP0
.org 0x27F8
    ADD16 RP0,RP1 ; effects.c:563      ADD16 RP0,RP1
.org 0x27FA
    LDI16 RP1,0x0004 ; effects.c:564      LDI16 RP1,4
.org 0x27FE
    ADD16 RP0,RP1 ; effects.c:565      ADD16 RP0,RP1
.org 0x2800
    LDX R0,[RP0] ; effects.c:566      LDX R0,[RP0]
.org 0x2802
    LDI R1,0x00 ; effects.c:567      LDI R1,0
.org 0x2805
    OR R0,R1 ; effects.c:568      OR R0,R1
.org 0x2807
    LDI16 RP0,0x0000 ; effects.c:569      LDI16 RP0,0
.org 0x280B
    BNE +2 ; effects.c:570      BNE +2
.org 0x280D
    INC16 RP0 ; effects.c:571      INC16 RP0
.org 0x280F
    OR R0,R1 ; effects.c:572      OR R0,R1
.org 0x2811
    BNE +3 ; effects.c:573      BNE +3
.org 0x2813
    JMP 0x28E1 ; effects.c:574      JMP L_65
.org 0x2816
    LDI16 RP0,0x8034 ; effects.c:575      LDI16 RP0,g_fx_0
.org 0x281A
    LDXI R2,[RP3+5] ; effects.c:576      LDXI R2,[RP3+5]
.org 0x281D
    LDI R3,0x00 ; effects.c:577      LDI R3,0
.org 0x2820
    PUSH16 RP0 ; effects.c:578      PUSH16 RP0
.org 0x2822
    MOV16 RP0,RP1 ; effects.c:579      MOV16 RP0,RP1
.org 0x2824
    LDI16 RP1,0x0006 ; effects.c:580      LDI16 RP1,6
.org 0x2828
    CALL 0x2912 ; effects.c:581      CALL __mul
.org 0x282B
    MOV16 RP1,RP0 ; effects.c:582      MOV16 RP1,RP0
.org 0x282D
    POP16 RP0 ; effects.c:583      POP16 RP0
.org 0x282F
    ADD16 RP0,RP1 ; effects.c:584      ADD16 RP0,RP1
.org 0x2831
    PUSH16 RP0 ; effects.c:585      PUSH16 RP0
.org 0x2833
    LDXI16 RP0,[RP3+0] ; effects.c:586      LDXI16 RP0,[RP3+0]
.org 0x2836
    POP16 RP1 ; effects.c:587      POP16 RP1
.org 0x2838
    STX16 [RP1],RP0 ; effects.c:588      STX16 [RP1],RP0
.org 0x283A
    LDI16 RP0,0x8034 ; effects.c:589      LDI16 RP0,g_fx_0
.org 0x283E
    LDXI R2,[RP3+5] ; effects.c:590      LDXI R2,[RP3+5]
.org 0x2841
    LDI R3,0x00 ; effects.c:591      LDI R3,0
.org 0x2844
    PUSH16 RP0 ; effects.c:592      PUSH16 RP0
.org 0x2846
    MOV16 RP0,RP1 ; effects.c:593      MOV16 RP0,RP1
.org 0x2848
    LDI16 RP1,0x0006 ; effects.c:594      LDI16 RP1,6
.org 0x284C
    CALL 0x2912 ; effects.c:595      CALL __mul
.org 0x284F
    MOV16 RP1,RP0 ; effects.c:596      MOV16 RP1,RP0
.org 0x2851
    POP16 RP0 ; effects.c:597      POP16 RP0
.org 0x2853
    ADD16 RP0,RP1 ; effects.c:598      ADD16 RP0,RP1
.org 0x2855
    LDI16 RP1,0x0002 ; effects.c:599      LDI16 RP1,2
.org 0x2859
    ADD16 RP0,RP1 ; effects.c:600      ADD16 RP0,RP1
.org 0x285B
    PUSH16 RP0 ; effects.c:601      PUSH16 RP0
.org 0x285D
    LDXI16 RP0,[RP3+2] ; effects.c:602      LDXI16 RP0,[RP3+2]
.org 0x2860
    POP16 RP1 ; effects.c:603      POP16 RP1
.org 0x2862
    STX16 [RP1],RP0 ; effects.c:604      STX16 [RP1],RP0
.org 0x2864
    LDI16 RP0,0x8034 ; effects.c:605      LDI16 RP0,g_fx_0
.org 0x2868
    LDXI R2,[RP3+5] ; effects.c:606      LDXI R2,[RP3+5]
.org 0x286B
    LDI R3,0x00 ; effects.c:607      LDI R3,0
.org 0x286E
    PUSH16 RP0 ; effects.c:608      PUSH16 RP0
.org 0x2870
    MOV16 RP0,RP1 ; effects.c:609      MOV16 RP0,RP1
.org 0x2872
    LDI16 RP1,0x0006 ; effects.c:610      LDI16 RP1,6
.org 0x2876
    CALL 0x2912 ; effects.c:611      CALL __mul
.org 0x2879
    MOV16 RP1,RP0 ; effects.c:612      MOV16 RP1,RP0
.org 0x287B
    POP16 RP0 ; effects.c:613      POP16 RP0
.org 0x287D
    ADD16 RP0,RP1 ; effects.c:614      ADD16 RP0,RP1
.org 0x287F
    LDI16 RP1,0x0005 ; effects.c:615      LDI16 RP1,5
.org 0x2883
    ADD16 RP0,RP1 ; effects.c:616      ADD16 RP0,RP1
.org 0x2885
    PUSH16 RP0 ; effects.c:617      PUSH16 RP0
.org 0x2887
    LDXI R0,[RP3+4] ; effects.c:618      LDXI R0,[RP3+4]
.org 0x288A
    LDI R1,0x00 ; effects.c:619      LDI R1,0
.org 0x288D
    LDI R1,0x00 ; effects.c:620      LDI R1,0
.org 0x2890
    POP16 RP1 ; effects.c:621      POP16 RP1
.org 0x2892
    STX [RP1],R0 ; effects.c:622      STX [RP1],R0
.org 0x2894
    LDI16 RP0,0x8034 ; effects.c:623      LDI16 RP0,g_fx_0
.org 0x2898
    LDXI R2,[RP3+5] ; effects.c:624      LDXI R2,[RP3+5]
.org 0x289B
    LDI R3,0x00 ; effects.c:625      LDI R3,0
.org 0x289E
    PUSH16 RP0 ; effects.c:626      PUSH16 RP0
.org 0x28A0
    MOV16 RP0,RP1 ; effects.c:627      MOV16 RP0,RP1
.org 0x28A2
    LDI16 RP1,0x0006 ; effects.c:628      LDI16 RP1,6
.org 0x28A6
    CALL 0x2912 ; effects.c:629      CALL __mul
.org 0x28A9
    MOV16 RP1,RP0 ; effects.c:630      MOV16 RP1,RP0
.org 0x28AB
    POP16 RP0 ; effects.c:631      POP16 RP0
.org 0x28AD
    ADD16 RP0,RP1 ; effects.c:632      ADD16 RP0,RP1
.org 0x28AF
    LDI16 RP1,0x0004 ; effects.c:633      LDI16 RP1,4
.org 0x28B3
    ADD16 RP0,RP1 ; effects.c:634      ADD16 RP0,RP1
.org 0x28B5
    PUSH16 RP0 ; effects.c:635      PUSH16 RP0
.org 0x28B7
    LDI16 RP0,0x0001 ; effects.c:636      LDI16 RP0,0x0001
.org 0x28BB
    LDI R1,0x00 ; effects.c:637      LDI R1,0
.org 0x28BE
    POP16 RP1 ; effects.c:638      POP16 RP1
.org 0x28C0
    STX [RP1],R0 ; effects.c:639      STX [RP1],R0
.org 0x28C2
    LDI16 RP0,0x8064 ; effects.c:640      LDI16 RP0,g_age_48
.org 0x28C6
    LDXI R2,[RP3+5] ; effects.c:641      LDXI R2,[RP3+5]
.org 0x28C9
    LDI R3,0x00 ; effects.c:642      LDI R3,0
.org 0x28CC
    ADD16 RP0,RP1 ; effects.c:643      ADD16 RP0,RP1
.org 0x28CE
    PUSH16 RP0 ; effects.c:644      PUSH16 RP0
.org 0x28D0
    LDI16 RP0,0x0000 ; effects.c:645      LDI16 RP0,0x0000
.org 0x28D4
    LDI R1,0x00 ; effects.c:646      LDI R1,0
.org 0x28D7
    POP16 RP1 ; effects.c:647      POP16 RP1
.org 0x28D9
    STX [RP1],R0 ; effects.c:648      STX [RP1],R0
.org 0x28DB
    LDI16 RP0,0x0000 ; effects.c:649      LDI16 RP0,0
.org 0x28DF
    JR +39 ; effects.c:650      JR L_56
.org 0x28E1
    LDXI R0,[RP3+5] ; effects.c:654      LDXI R0,[RP3+5]
.org 0x28E4
    LDI R1,0x00 ; effects.c:655      LDI R1,0
.org 0x28E7
    MOV16 RP2,RP0 ; effects.c:656      MOV16 RP2,RP0
.org 0x28E9
    INC16 RP0 ; effects.c:657      INC16 RP0
.org 0x28EB
    LDI R1,0x00 ; effects.c:658      LDI R1,0
.org 0x28EE
    STXI [RP3+5],R0 ; effects.c:659      STXI [RP3+5],R0
.org 0x28F1
    MOV16 RP0,RP2 ; effects.c:660      MOV16 RP0,RP2
.org 0x28F3
    LDXI R0,[RP3+5] ; effects.c:662      LDXI R0,[RP3+5]
.org 0x28F6
    LDI R1,0x00 ; effects.c:663      LDI R1,0
.org 0x28F9
    LDI16 RP1,0x0008 ; effects.c:664      LDI16 RP1,0x0008
.org 0x28FD
    CMP16 RP0,RP1 ; effects.c:665      CMP16 RP0,RP1
.org 0x28FF
    BGE +3 ; effects.c:666      BGE +3
.org 0x2901
    JMP 0x27DF ; effects.c:667      JMP L_61
.org 0x2904
    LDI16 RP0,0x0000 ; effects.c:671      LDI16 RP0,0
.org 0x2908
    LDI16 RP1,0x0008 ; effects.c:673      LDI16 RP1,8
.org 0x290C
    ADD16 RP3,RP1 ; effects.c:674      ADD16 RP3,RP1
.org 0x290E
    RET ; effects.c:675      RET
.org 0x290F
    HALT ; effects.c:677      HALT
.org 0x2910
    JR -3 ; effects.c:678      JR __frame_fault
.org 0x2912
    LDI16 RP2,0x0000 ; effects.c:681      LDI16 RP2,0
.org 0x2916
    SHR R3 ; effects.c:683      SHR R3
.org 0x2918
    RCR R2 ; effects.c:684      RCR R2
.org 0x291A
    BCC +2 ; effects.c:685      BCC __mul_next
.org 0x291C
    ADD16 RP2,RP0 ; effects.c:686      ADD16 RP2,RP0
.org 0x291E
    ADD16 RP0,RP0 ; effects.c:688      ADD16 RP0,RP0
.org 0x2920
    TEST R3,R3 ; effects.c:689      TEST R3,R3
.org 0x2922
    BNE -14 ; effects.c:690      BNE __mul_loop
.org 0x2924
    TEST R2,R2 ; effects.c:691      TEST R2,R2
.org 0x2926
    BNE -18 ; effects.c:692      BNE __mul_loop
.org 0x2928
    MOV16 RP0,RP2 ; effects.c:693      MOV16 RP0,RP2
.org 0x292A
    RET ; effects.c:694      RET
.org 0x292B
    LDI16 RP0,0x0096 ; game.c:84      LDI16 RP0,0x0096
.org 0x292F
    ST16 [0x8144],RP0 ; game.c:85      ST16 [c_706C617965725F78+0],RP0
.org 0x2933
    LDI16 RP0,0x0001 ; game.c:87      LDI16 RP0,0x0001
.org 0x2937
    LDI R1,0x00 ; game.c:88      LDI R1,0
.org 0x293A
    ST [0x8146],R0 ; game.c:89      ST [c_6C6576656C+0],R0
.org 0x293E
    LDI16 RP0,0x0003 ; game.c:90      LDI16 RP0,0x0003
.org 0x2942
    LDI R1,0x00 ; game.c:91      LDI R1,0
.org 0x2945
    ST [0x8147],R0 ; game.c:92      ST [c_6C69766573+0],R0
.org 0x2949
    LDI16 RP0,0x0000 ; game.c:93      LDI16 RP0,0x0000
.org 0x294D
    LDI R1,0x00 ; game.c:94      LDI R1,0
.org 0x2950
    ST [0x8148],R0 ; game.c:95      ST [c_72656D61696E696E67+0],R0
.org 0x2954
    LDI16 RP0,0x0000 ; game.c:96      LDI16 RP0,0x0000
.org 0x2958
    LDI R1,0x00 ; game.c:97      LDI R1,0
.org 0x295B
    ST [0x8149],R0 ; game.c:98      ST [c_6D6F6465+0],R0
.org 0x295F
    LDI16 RP0,0x0000 ; game.c:99      LDI16 RP0,0x0000
.org 0x2963
    LDI R1,0x00 ; game.c:100      LDI R1,0
.org 0x2966
    ST [0x814A],R0 ; game.c:101      ST [c_696E76756C6E+0],R0
.org 0x296A
    LDI16 RP0,0x0000 ; game.c:102      LDI16 RP0,0x0000
.org 0x296E
    LDI R1,0x00 ; game.c:103      LDI R1,0
.org 0x2971
    ST [0x814B],R0 ; game.c:104      ST [c_666972655F6364+0],R0
.org 0x2975
    LDI16 RP0,0x0001 ; game.c:106      LDI16 RP0,0x0001
.org 0x2979
    LDI R1,0x00 ; game.c:107      LDI R1,0
.org 0x297C
    ST [0x814C],R0 ; game.c:108      ST [c_6D757369635F656E61626C6564+0],R0
.org 0x2980
    LDI16 RP0,0x0000 ; game.c:110      LDI16 RP0,0x0000
.org 0x2984
    ST16 [0x814D],RP0 ; game.c:111      ST16 [c_73636F7265+0],RP0
.org 0x2988
    LDI16 RP0,0x0000 ; game.c:112      LDI16 RP0,0x0000
.org 0x298C
    ST16 [0x814F],RP0 ; game.c:113      ST16 [c_7469636B+0],RP0
.org 0x2990
    LDI16 RP0,0x0000 ; game.c:115      LDI16 RP0,0x0000
.org 0x2994
    LDI R1,0x00 ; game.c:116      LDI R1,0
.org 0x2997
    ST [0x8151],R0 ; game.c:117      ST [c_7472616E736974696F6E+0],R0
.org 0x299B
    LDI16 RP0,0x0000 ; game.c:119      LDI16 RP0,0x0000
.org 0x299F
    LDI R1,0x00 ; game.c:120      LDI R1,0
.org 0x29A2
    ST [0x8152],R0 ; game.c:121      ST [c_776561706F6E+0],R0
.org 0x29A6
    LDI16 RP0,0x0000 ; game.c:122      LDI16 RP0,0x0000
.org 0x29AA
    LDI R1,0x00 ; game.c:123      LDI R1,0
.org 0x29AD
    ST [0x8153],R0 ; game.c:124      ST [c_7261706964+0],R0
.org 0x29B1
    LDI16 RP0,0x0000 ; game.c:125      LDI16 RP0,0x0000
.org 0x29B5
    LDI R1,0x00 ; game.c:126      LDI R1,0
.org 0x29B8
    ST [0x8154],R0 ; game.c:127      ST [c_736869656C64+0],R0
.org 0x29BC
    LDI16 RP0,0x0000 ; game.c:129      LDI16 RP0,0x0000
.org 0x29C0
    LDI R1,0x00 ; game.c:130      LDI R1,0
.org 0x29C3
    ST [0x8156],R0 ; game.c:131      ST [c_636F6D626F+0],R0
.org 0x29C7
    LDI16 RP0,0x0000 ; game.c:132      LDI16 RP0,0x0000
.org 0x29CB
    LDI R1,0x00 ; game.c:133      LDI R1,0
.org 0x29CE
    ST [0x8157],R0 ; game.c:134      ST [c_636F6D626F5F74696D65+0],R0
.org 0x29D2
    LDI16 RP0,0x0001 ; game.c:135      LDI16 RP0,0x0001
.org 0x29D6
    LDI R1,0x00 ; game.c:136      LDI R1,0
.org 0x29D9
    ST [0x8158],R0 ; game.c:137      ST [c_706572666563745F77617665+0],R0
.org 0x29DD
    LDI16 RP0,0x0000 ; game.c:138      LDI16 RP0,0x0000
.org 0x29E1
    LDI R1,0x00 ; game.c:139      LDI R1,0
.org 0x29E4
    ST [0x8159],R0 ; game.c:140      ST [c_626F6E75735F74696D65+0],R0
.org 0x29E8
    LDI16 RP0,0x5A91 ; game.c:142      LDI16 RP0,0x5A91
.org 0x29EC
    ST16 [0x815A],RP0 ; game.c:143      ST16 [g_rng_238+0],RP0
.org 0x29F0
    RET ; game.c:144      RET
.org 0x29F1
    LDI16 RP1,0x0008 ; game.c:148      LDI16 RP1,8
.org 0x29F5
    SUB16 RP3,RP1 ; game.c:149      SUB16 RP3,RP1
.org 0x29F7
    LDI16 RP1,0xA000 ; game.c:150      LDI16 RP1,0xA000
.org 0x29FB
    CMP16 RP3,RP1 ; game.c:151      CMP16 RP3,RP1
.org 0x29FD
    BHS +3 ; game.c:152      BHS +3
.org 0x29FF
    JMP 0x4443 ; game.c:153      JMP __frame_fault
.org 0x2A02
    LDS16 RP0,[SP+2] ; game.c:154      LDS16 RP0,[SP+2]
.org 0x2A05
    STXI16 [RP3+0],RP0 ; game.c:155      STXI16 [RP3+0],RP0
.org 0x2A08
    LDXI16 RP0,[RP3+0] ; game.c:158      LDXI16 RP0,[RP3+0]
.org 0x2A0B
    PUSH16 RP0 ; game.c:159      PUSH16 RP0
.org 0x2A0D
    LDI16 RP0,0xFFFF ; game.c:160      LDI16 RP0,0xFFFF
.org 0x2A11
    LD16 RP1,[0x814D] ; game.c:161      LD16 RP1,[c_73636F7265]
.org 0x2A15
    SUB16 RP0,RP1 ; game.c:162      SUB16 RP0,RP1
.org 0x2A17
    MOV16 RP1,RP0 ; game.c:163      MOV16 RP1,RP0
.org 0x2A19
    POP16 RP0 ; game.c:164      POP16 RP0
.org 0x2A1B
    CMP16 RP0,RP1 ; game.c:165      CMP16 RP0,RP1
.org 0x2A1D
    BLS +10 ; game.c:166      BLS L_4
.org 0x2A1F
    LDI16 RP0,0xFFFF ; game.c:168      LDI16 RP0,0xFFFF
.org 0x2A23
    ST16 [0x814D],RP0 ; game.c:169      ST16 [c_73636F7265+0],RP0
.org 0x2A27
    JR +13 ; game.c:170      JR L_5
.org 0x2A29
    LD16 RP0,[0x814D] ; game.c:172      LD16 RP0,[c_73636F7265]
.org 0x2A2D
    LDXI16 RP1,[RP3+0] ; game.c:173      LDXI16 RP1,[RP3+0]
.org 0x2A30
    ADD16 RP0,RP1 ; game.c:174      ADD16 RP0,RP1
.org 0x2A32
    ST16 [0x814D],RP0 ; game.c:175      ST16 [c_73636F7265+0],RP0
.org 0x2A36
    LDI16 RP0,0x0000 ; game.c:178      LDI16 RP0,0
.org 0x2A3A
    LDI16 RP1,0x0008 ; game.c:180      LDI16 RP1,8
.org 0x2A3E
    ADD16 RP3,RP1 ; game.c:181      ADD16 RP3,RP1
.org 0x2A40
    RET ; game.c:182      RET
.org 0x2A41
    LDI16 RP1,0x0012 ; game.c:186      LDI16 RP1,18
.org 0x2A45
    SUB16 RP3,RP1 ; game.c:187      SUB16 RP3,RP1
.org 0x2A47
    LDI16 RP1,0xA000 ; game.c:188      LDI16 RP1,0xA000
.org 0x2A4B
    CMP16 RP3,RP1 ; game.c:189      CMP16 RP3,RP1
.org 0x2A4D
    BHS +3 ; game.c:190      BHS +3
.org 0x2A4F
    JMP 0x4443 ; game.c:191      JMP __frame_fault
.org 0x2A52
    LDS16 RP0,[SP+2] ; game.c:192      LDS16 RP0,[SP+2]
.org 0x2A55
    STXI16 [RP3+0],RP0 ; game.c:193      STXI16 [RP3+0],RP0
.org 0x2A58
    LDI16 RP0,0x0000 ; game.c:199      LDI16 RP0,0x0000
.org 0x2A5C
    STXI16 [RP3+6],RP0 ; game.c:200      STXI16 [RP3+6],RP0
.org 0x2A5F
    LD R0,[0x8149] ; game.c:206      LD R0,[c_6D6F6465]
.org 0x2A63
    LDI R1,0x00 ; game.c:207      LDI R1,0
.org 0x2A66
    LDI16 RP1,0x0001 ; game.c:208      LDI16 RP1,0x0001
.org 0x2A6A
    CMP16 RP0,RP1 ; game.c:209      CMP16 RP0,RP1
.org 0x2A6C
    BEQ +7 ; game.c:210      BEQ L_16
.org 0x2A6E
    LDI16 RP0,0x0000 ; game.c:212      LDI16 RP0,0
.org 0x2A72
    JMP 0x398C ; game.c:213      JMP L_6
.org 0x2A75
    CALL 0x245E ; game.c:216      CALL c_656666656374735F73746570
.org 0x2A78
    LD R0,[0x8151] ; game.c:218      LD R0,[c_7472616E736974696F6E]
.org 0x2A7C
    LDI R1,0x00 ; game.c:219      LDI R1,0
.org 0x2A7F
    OR R0,R1 ; game.c:220      OR R0,R1
.org 0x2A81
    BEQ +27 ; game.c:221      BEQ L_18
.org 0x2A83
    LD R0,[0x8151] ; game.c:223      LD R0,[c_7472616E736974696F6E]
.org 0x2A87
    LDI R1,0x00 ; game.c:224      LDI R1,0
.org 0x2A8A
    MOV16 RP2,RP0 ; game.c:225      MOV16 RP2,RP0
.org 0x2A8C
    DEC16 RP0 ; game.c:226      DEC16 RP0
.org 0x2A8E
    LDI R1,0x00 ; game.c:227      LDI R1,0
.org 0x2A91
    ST [0x8151],R0 ; game.c:228      ST [c_7472616E736974696F6E+0],R0
.org 0x2A95
    MOV16 RP0,RP2 ; game.c:229      MOV16 RP0,RP2
.org 0x2A97
    LDI16 RP0,0x0000 ; game.c:230      LDI16 RP0,0
.org 0x2A9B
    JMP 0x398C ; game.c:231      JMP L_6
.org 0x2A9E
    LD R0,[0x8146] ; game.c:235      LD R0,[c_6C6576656C]
.org 0x2AA2
    LDI R1,0x00 ; game.c:236      LDI R1,0
.org 0x2AA5
    LDI16 RP1,0x000F ; game.c:237      LDI16 RP1,0x000F
.org 0x2AA9
    CMP16 RP0,RP1 ; game.c:238      CMP16 RP0,RP1
.org 0x2AAB
    BLE +6 ; game.c:239      BLE L_21
.org 0x2AAD
    LDI16 RP0,0x000F ; game.c:241      LDI16 RP0,0x000F
.org 0x2AB1
    JR +7 ; game.c:242      JR L_22
.org 0x2AB3
    LD R0,[0x8146] ; game.c:244      LD R0,[c_6C6576656C]
.org 0x2AB7
    LDI R1,0x00 ; game.c:245      LDI R1,0
.org 0x2ABA
    LDI R1,0x00 ; game.c:247      LDI R1,0
.org 0x2ABD
    STXI [RP3+8],R0 ; game.c:248      STXI [RP3+8],R0
.org 0x2AC0
    LDI16 RP0,0x0003 ; game.c:250      LDI16 RP0,0x0003
.org 0x2AC4
    PUSH16 RP0 ; game.c:251      PUSH16 RP0
.org 0x2AC6
    LDI16 RP0,0x0002 ; game.c:252      LDI16 RP0,0x0002
.org 0x2ACA
    LDXI R2,[RP3+8] ; game.c:253      LDXI R2,[RP3+8]
.org 0x2ACD
    LDI R3,0x00 ; game.c:254      LDI R3,0
.org 0x2AD0
    ADD16 RP0,RP1 ; game.c:255      ADD16 RP0,RP1
.org 0x2AD2
    MOV16 RP1,RP0 ; game.c:256      MOV16 RP1,RP0
.org 0x2AD4
    POP16 RP0 ; game.c:257      POP16 RP0
.org 0x2AD6
    CALL 0x4446 ; game.c:258      CALL __mul
.org 0x2AD9
    INC16 RP0 ; game.c:259      INC16 RP0
.org 0x2ADB
    TEST R1,R1 ; game.c:260      TEST R1,R1
.org 0x2ADD
    BPL +6 ; game.c:261      BPL L_23
.org 0x2ADF
    LDI16 RP1,0x0001 ; game.c:262      LDI16 RP1,1
.org 0x2AE3
    ADD16 RP0,RP1 ; game.c:263      ADD16 RP0,RP1
.org 0x2AE5
    SAR R1 ; game.c:265      SAR R1
.org 0x2AE7
    RCR R0 ; game.c:266      RCR R0
.org 0x2AE9
    LDI R1,0x00 ; game.c:267      LDI R1,0
.org 0x2AEC
    STXI [RP3+9],R0 ; game.c:268      STXI [RP3+9],R0
.org 0x2AEF
    LD16 RP0,[0x814F] ; game.c:270      LD16 RP0,[c_7469636B]
.org 0x2AF3
    MOV16 RP2,RP0 ; game.c:271      MOV16 RP2,RP0
.org 0x2AF5
    INC16 RP0 ; game.c:272      INC16 RP0
.org 0x2AF7
    ST16 [0x814F],RP0 ; game.c:273      ST16 [c_7469636B+0],RP0
.org 0x2AFB
    MOV16 RP0,RP2 ; game.c:274      MOV16 RP0,RP2
.org 0x2AFD
    LD R0,[0x8157] ; game.c:275      LD R0,[c_636F6D626F5F74696D65]
.org 0x2B01
    LDI R1,0x00 ; game.c:276      LDI R1,0
.org 0x2B04
    OR R0,R1 ; game.c:277      OR R0,R1
.org 0x2B06
    BEQ +52 ; game.c:278      BEQ L_24
.org 0x2B08
    LD R0,[0x8157] ; game.c:280      LD R0,[c_636F6D626F5F74696D65]
.org 0x2B0C
    LDI R1,0x00 ; game.c:281      LDI R1,0
.org 0x2B0F
    MOV16 RP2,RP0 ; game.c:282      MOV16 RP2,RP0
.org 0x2B11
    DEC16 RP0 ; game.c:283      DEC16 RP0
.org 0x2B13
    LDI R1,0x00 ; game.c:284      LDI R1,0
.org 0x2B16
    ST [0x8157],R0 ; game.c:285      ST [c_636F6D626F5F74696D65+0],R0
.org 0x2B1A
    MOV16 RP0,RP2 ; game.c:286      MOV16 RP0,RP2
.org 0x2B1C
    LD R0,[0x8157] ; game.c:287      LD R0,[c_636F6D626F5F74696D65]
.org 0x2B20
    LDI R1,0x00 ; game.c:288      LDI R1,0
.org 0x2B23
    OR R0,R1 ; game.c:289      OR R0,R1
.org 0x2B25
    LDI16 RP0,0x0000 ; game.c:290      LDI16 RP0,0
.org 0x2B29
    BNE +2 ; game.c:291      BNE +2
.org 0x2B2B
    INC16 RP0 ; game.c:292      INC16 RP0
.org 0x2B2D
    OR R0,R1 ; game.c:293      OR R0,R1
.org 0x2B2F
    BEQ +11 ; game.c:294      BEQ L_27
.org 0x2B31
    LDI16 RP0,0x0000 ; game.c:296      LDI16 RP0,0x0000
.org 0x2B35
    LDI R1,0x00 ; game.c:297      LDI R1,0
.org 0x2B38
    ST [0x8156],R0 ; game.c:298      ST [c_636F6D626F+0],R0
.org 0x2B3C
    LD R0,[0x8159] ; game.c:302      LD R0,[c_626F6E75735F74696D65]
.org 0x2B40
    LDI R1,0x00 ; game.c:303      LDI R1,0
.org 0x2B43
    OR R0,R1 ; game.c:304      OR R0,R1
.org 0x2B45
    BEQ +20 ; game.c:305      BEQ L_29
.org 0x2B47
    LD R0,[0x8159] ; game.c:307      LD R0,[c_626F6E75735F74696D65]
.org 0x2B4B
    LDI R1,0x00 ; game.c:308      LDI R1,0
.org 0x2B4E
    MOV16 RP2,RP0 ; game.c:309      MOV16 RP2,RP0
.org 0x2B50
    DEC16 RP0 ; game.c:310      DEC16 RP0
.org 0x2B52
    LDI R1,0x00 ; game.c:311      LDI R1,0
.org 0x2B55
    ST [0x8159],R0 ; game.c:312      ST [c_626F6E75735F74696D65+0],R0
.org 0x2B59
    MOV16 RP0,RP2 ; game.c:313      MOV16 RP0,RP2
.org 0x2B5B
    LD R0,[0x814A] ; game.c:315      LD R0,[c_696E76756C6E]
.org 0x2B5F
    LDI R1,0x00 ; game.c:316      LDI R1,0
.org 0x2B62
    OR R0,R1 ; game.c:317      OR R0,R1
.org 0x2B64
    BEQ +20 ; game.c:318      BEQ L_31
.org 0x2B66
    LD R0,[0x814A] ; game.c:320      LD R0,[c_696E76756C6E]
.org 0x2B6A
    LDI R1,0x00 ; game.c:321      LDI R1,0
.org 0x2B6D
    MOV16 RP2,RP0 ; game.c:322      MOV16 RP2,RP0
.org 0x2B6F
    DEC16 RP0 ; game.c:323      DEC16 RP0
.org 0x2B71
    LDI R1,0x00 ; game.c:324      LDI R1,0
.org 0x2B74
    ST [0x814A],R0 ; game.c:325      ST [c_696E76756C6E+0],R0
.org 0x2B78
    MOV16 RP0,RP2 ; game.c:326      MOV16 RP0,RP2
.org 0x2B7A
    LD R0,[0x814B] ; game.c:328      LD R0,[c_666972655F6364]
.org 0x2B7E
    LDI R1,0x00 ; game.c:329      LDI R1,0
.org 0x2B81
    OR R0,R1 ; game.c:330      OR R0,R1
.org 0x2B83
    BEQ +20 ; game.c:331      BEQ L_33
.org 0x2B85
    LD R0,[0x814B] ; game.c:333      LD R0,[c_666972655F6364]
.org 0x2B89
    LDI R1,0x00 ; game.c:334      LDI R1,0
.org 0x2B8C
    MOV16 RP2,RP0 ; game.c:335      MOV16 RP2,RP0
.org 0x2B8E
    DEC16 RP0 ; game.c:336      DEC16 RP0
.org 0x2B90
    LDI R1,0x00 ; game.c:337      LDI R1,0
.org 0x2B93
    ST [0x814B],R0 ; game.c:338      ST [c_666972655F6364+0],R0
.org 0x2B97
    MOV16 RP0,RP2 ; game.c:339      MOV16 RP0,RP2
.org 0x2B99
    LDXI16 RP0,[RP3+0] ; game.c:342      LDXI16 RP0,[RP3+0]
.org 0x2B9C
    ANDI R0,0x40 ; game.c:343      ANDI R0,64
.org 0x2B9F
    LDI R1,0x00 ; game.c:344      LDI R1,0
.org 0x2BA2
    OR R0,R1 ; game.c:345      OR R0,R1
.org 0x2BA4
    BEQ +12 ; game.c:346      BEQ L_35
.org 0x2BA6
    LD16 RP0,[0x8144] ; game.c:348      LD16 RP0,[c_706C617965725F78]
.org 0x2BAA
    DEC16 RP0 ; game.c:349      DEC16 RP0
.org 0x2BAC
    DEC16 RP0 ; game.c:350      DEC16 RP0
.org 0x2BAE
    ST16 [0x8144],RP0 ; game.c:351      ST16 [c_706C617965725F78+0],RP0
.org 0x2BB2
    LDXI16 RP0,[RP3+0] ; game.c:354      LDXI16 RP0,[RP3+0]
.org 0x2BB5
    ANDI R0,0x80 ; game.c:355      ANDI R0,128
.org 0x2BB8
    LDI R1,0x00 ; game.c:356      LDI R1,0
.org 0x2BBB
    OR R0,R1 ; game.c:357      OR R0,R1
.org 0x2BBD
    BEQ +12 ; game.c:358      BEQ L_37
.org 0x2BBF
    LD16 RP0,[0x8144] ; game.c:360      LD16 RP0,[c_706C617965725F78]
.org 0x2BC3
    INC16 RP0 ; game.c:361      INC16 RP0
.org 0x2BC5
    INC16 RP0 ; game.c:362      INC16 RP0
.org 0x2BC7
    ST16 [0x8144],RP0 ; game.c:363      ST16 [c_706C617965725F78+0],RP0
.org 0x2BCB
    LD16 RP0,[0x8144] ; game.c:366      LD16 RP0,[c_706C617965725F78]
.org 0x2BCF
    LDI16 RP1,0x0003 ; game.c:367      LDI16 RP1,0x0003
.org 0x2BD3
    CMP16 RP0,RP1 ; game.c:368      CMP16 RP0,RP1
.org 0x2BD5
    BGE +8 ; game.c:369      BGE L_39
.org 0x2BD7
    LDI16 RP0,0x0003 ; game.c:371      LDI16 RP0,0x0003
.org 0x2BDB
    ST16 [0x8144],RP0 ; game.c:372      ST16 [c_706C617965725F78+0],RP0
.org 0x2BDF
    LD16 RP0,[0x8144] ; game.c:374      LD16 RP0,[c_706C617965725F78]
.org 0x2BE3
    LDI16 RP1,0x012E ; game.c:375      LDI16 RP1,0x012E
.org 0x2BE7
    CMP16 RP0,RP1 ; game.c:376      CMP16 RP0,RP1
.org 0x2BE9
    BLE +8 ; game.c:377      BLE L_41
.org 0x2BEB
    LDI16 RP0,0x012E ; game.c:379      LDI16 RP0,0x012E
.org 0x2BEF
    ST16 [0x8144],RP0 ; game.c:380      ST16 [c_706C617965725F78+0],RP0
.org 0x2BF3
    LDXI16 RP0,[RP3+0] ; game.c:383      LDXI16 RP0,[RP3+0]
.org 0x2BF6
    LDI R0,0x00 ; game.c:384      LDI R0,0
.org 0x2BF9
    ANDI R1,0x01 ; game.c:385      ANDI R1,1
.org 0x2BFC
    OR R0,R1 ; game.c:386      OR R0,R1
.org 0x2BFE
    BEQ +3 ; game.c:387      BEQ L_43
.org 0x2C00
    CALL 0x3B00 ; game.c:389      CALL fn_shoot_80
.org 0x2C03
    LDI16 RP0,0x0000 ; game.c:392      LDI16 RP0,0x0000
.org 0x2C07
    LDI R1,0x00 ; game.c:393      LDI R1,0
.org 0x2C0A
    STXI [RP3+3],R0 ; game.c:394      STXI [RP3+3],R0
.org 0x2C0D
    JMP 0x2CA9 ; game.c:395      JMP L_49
.org 0x2C10
    LDI16 RP0,0x806C ; game.c:397      LDI16 RP0,c_636869636B656E73
.org 0x2C14
    LDXI R2,[RP3+3] ; game.c:398      LDXI R2,[RP3+3]
.org 0x2C17
    LDI R3,0x00 ; game.c:399      LDI R3,0
.org 0x2C1A
    ADD16 RP1,RP1 ; game.c:400      ADD16 RP1,RP1
.org 0x2C1C
    ADD16 RP1,RP1 ; game.c:401      ADD16 RP1,RP1
.org 0x2C1E
    ADD16 RP1,RP1 ; game.c:402      ADD16 RP1,RP1
.org 0x2C20
    ADD16 RP0,RP1 ; game.c:403      ADD16 RP0,RP1
.org 0x2C22
    LDI16 RP1,0x0004 ; game.c:404      LDI16 RP1,4
.org 0x2C26
    ADD16 RP0,RP1 ; game.c:405      ADD16 RP0,RP1
.org 0x2C28
    LDX R0,[RP0] ; game.c:406      LDX R0,[RP0]
.org 0x2C2A
    LDI R1,0x00 ; game.c:407      LDI R1,0
.org 0x2C2D
    OR R0,R1 ; game.c:408      OR R0,R1
.org 0x2C2F
    BEQ +59 ; game.c:409      BEQ L_52
.org 0x2C31
    LDI16 RP0,0x806C ; game.c:411      LDI16 RP0,c_636869636B656E73
.org 0x2C35
    LDXI R2,[RP3+3] ; game.c:412      LDXI R2,[RP3+3]
.org 0x2C38
    LDI R3,0x00 ; game.c:413      LDI R3,0
.org 0x2C3B
    ADD16 RP1,RP1 ; game.c:414      ADD16 RP1,RP1
.org 0x2C3D
    ADD16 RP1,RP1 ; game.c:415      ADD16 RP1,RP1
.org 0x2C3F
    ADD16 RP1,RP1 ; game.c:416      ADD16 RP1,RP1
.org 0x2C41
    ADD16 RP0,RP1 ; game.c:417      ADD16 RP0,RP1
.org 0x2C43
    LDI16 RP1,0x0002 ; game.c:418      LDI16 RP1,2
.org 0x2C47
    ADD16 RP0,RP1 ; game.c:419      ADD16 RP0,RP1
.org 0x2C49
    LDX16 RP0,[RP0] ; game.c:420      LDX16 RP0,[RP0]
.org 0x2C4B
    LDI16 RP1,0x0010 ; game.c:421      LDI16 RP1,0x0010
.org 0x2C4F
    ADD16 RP0,RP1 ; game.c:422      ADD16 RP0,RP1
.org 0x2C51
    LDXI16 RP1,[RP3+6] ; game.c:423      LDXI16 RP1,[RP3+6]
.org 0x2C54
    CMP16 RP0,RP1 ; game.c:424      CMP16 RP0,RP1
.org 0x2C56
    LDI16 RP0,0x0001 ; game.c:425      LDI16 RP0,1
.org 0x2C5A
    BGT +4 ; game.c:426      BGT +4
.org 0x2C5C
    LDI16 RP0,0x0000 ; game.c:427      LDI16 RP0,0
.org 0x2C60
    OR R0,R1 ; game.c:428      OR R0,R1
.org 0x2C62
    LDI16 RP0,0x0000 ; game.c:429      LDI16 RP0,0
.org 0x2C66
    BEQ +2 ; game.c:430      BEQ +2
.org 0x2C68
    INC16 RP0 ; game.c:431      INC16 RP0
.org 0x2C6A
    JR +4 ; game.c:432      JR L_53
.org 0x2C6C
    LDI16 RP0,0x0000 ; game.c:434      LDI16 RP0,0
.org 0x2C70
    OR R0,R1 ; game.c:436      OR R0,R1
.org 0x2C72
    BEQ +35 ; game.c:437      BEQ L_50
.org 0x2C74
    LDI16 RP0,0x806C ; game.c:439      LDI16 RP0,c_636869636B656E73
.org 0x2C78
    LDXI R2,[RP3+3] ; game.c:440      LDXI R2,[RP3+3]
.org 0x2C7B
    LDI R3,0x00 ; game.c:441      LDI R3,0
.org 0x2C7E
    ADD16 RP1,RP1 ; game.c:442      ADD16 RP1,RP1
.org 0x2C80
    ADD16 RP1,RP1 ; game.c:443      ADD16 RP1,RP1
.org 0x2C82
    ADD16 RP1,RP1 ; game.c:444      ADD16 RP1,RP1
.org 0x2C84
    ADD16 RP0,RP1 ; game.c:445      ADD16 RP0,RP1
.org 0x2C86
    LDI16 RP1,0x0002 ; game.c:446      LDI16 RP1,2
.org 0x2C8A
    ADD16 RP0,RP1 ; game.c:447      ADD16 RP0,RP1
.org 0x2C8C
    LDX16 RP0,[RP0] ; game.c:448      LDX16 RP0,[RP0]
.org 0x2C8E
    LDI16 RP1,0x0010 ; game.c:449      LDI16 RP1,0x0010
.org 0x2C92
    ADD16 RP0,RP1 ; game.c:450      ADD16 RP0,RP1
.org 0x2C94
    STXI16 [RP3+6],RP0 ; game.c:451      STXI16 [RP3+6],RP0
.org 0x2C97
    LDXI R0,[RP3+3] ; game.c:454      LDXI R0,[RP3+3]
.org 0x2C9A
    LDI R1,0x00 ; game.c:455      LDI R1,0
.org 0x2C9D
    MOV16 RP2,RP0 ; game.c:456      MOV16 RP2,RP0
.org 0x2C9F
    INC16 RP0 ; game.c:457      INC16 RP0
.org 0x2CA1
    LDI R1,0x00 ; game.c:458      LDI R1,0
.org 0x2CA4
    STXI [RP3+3],R0 ; game.c:459      STXI [RP3+3],R0
.org 0x2CA7
    MOV16 RP0,RP2 ; game.c:460      MOV16 RP0,RP2
.org 0x2CA9
    LDXI R0,[RP3+3] ; game.c:462      LDXI R0,[RP3+3]
.org 0x2CAC
    LDI R1,0x00 ; game.c:463      LDI R1,0
.org 0x2CAF
    LDI16 RP1,0x000C ; game.c:464      LDI16 RP1,0x000C
.org 0x2CB3
    CMP16 RP0,RP1 ; game.c:465      CMP16 RP0,RP1
.org 0x2CB5
    BGE +3 ; game.c:466      BGE +3
.org 0x2CB7
    JMP 0x2C10 ; game.c:467      JMP L_46
.org 0x2CBA
    LDI16 RP0,0x0000 ; game.c:471      LDI16 RP0,0x0000
.org 0x2CBE
    LDI R1,0x00 ; game.c:472      LDI R1,0
.org 0x2CC1
    STXI [RP3+2],R0 ; game.c:473      STXI [RP3+2],R0
.org 0x2CC4
    JMP 0x3023 ; game.c:474      JMP L_58
.org 0x2CC7
    LDI16 RP0,0x80CC ; game.c:476      LDI16 RP0,c_73686F7473
.org 0x2CCB
    LDXI R2,[RP3+2] ; game.c:477      LDXI R2,[RP3+2]
.org 0x2CCE
    LDI R3,0x00 ; game.c:478      LDI R3,0
.org 0x2CD1
    PUSH16 RP0 ; game.c:479      PUSH16 RP0
.org 0x2CD3
    MOV16 RP0,RP1 ; game.c:480      MOV16 RP0,RP1
.org 0x2CD5
    LDI16 RP1,0x0006 ; game.c:481      LDI16 RP1,6
.org 0x2CD9
    CALL 0x4446 ; game.c:482      CALL __mul
.org 0x2CDC
    MOV16 RP1,RP0 ; game.c:483      MOV16 RP1,RP0
.org 0x2CDE
    POP16 RP0 ; game.c:484      POP16 RP0
.org 0x2CE0
    ADD16 RP0,RP1 ; game.c:485      ADD16 RP0,RP1
.org 0x2CE2
    LDI16 RP1,0x0004 ; game.c:486      LDI16 RP1,4
.org 0x2CE6
    ADD16 RP0,RP1 ; game.c:487      ADD16 RP0,RP1
.org 0x2CE8
    LDX R0,[RP0] ; game.c:488      LDX R0,[RP0]
.org 0x2CEA
    LDI R1,0x00 ; game.c:489      LDI R1,0
.org 0x2CED
    OR R0,R1 ; game.c:490      OR R0,R1
.org 0x2CEF
    BNE +3 ; game.c:491      BNE +3
.org 0x2CF1
    JMP 0x3011 ; game.c:492      JMP L_59
.org 0x2CF4
    LDI16 RP0,0x80CC ; game.c:494      LDI16 RP0,c_73686F7473
.org 0x2CF8
    LDXI R2,[RP3+2] ; game.c:495      LDXI R2,[RP3+2]
.org 0x2CFB
    LDI R3,0x00 ; game.c:496      LDI R3,0
.org 0x2CFE
    PUSH16 RP0 ; game.c:497      PUSH16 RP0
.org 0x2D00
    MOV16 RP0,RP1 ; game.c:498      MOV16 RP0,RP1
.org 0x2D02
    LDI16 RP1,0x0006 ; game.c:499      LDI16 RP1,6
.org 0x2D06
    CALL 0x4446 ; game.c:500      CALL __mul
.org 0x2D09
    MOV16 RP1,RP0 ; game.c:501      MOV16 RP1,RP0
.org 0x2D0B
    POP16 RP0 ; game.c:502      POP16 RP0
.org 0x2D0D
    ADD16 RP0,RP1 ; game.c:503      ADD16 RP0,RP1
.org 0x2D0F
    LDI16 RP1,0x0002 ; game.c:504      LDI16 RP1,2
.org 0x2D13
    ADD16 RP0,RP1 ; game.c:505      ADD16 RP0,RP1
.org 0x2D15
    PUSH16 RP0 ; game.c:506      PUSH16 RP0
.org 0x2D17
    LDX16 RP0,[RP0] ; game.c:507      LDX16 RP0,[RP0]
.org 0x2D19
    LDI16 RP1,0x0005 ; game.c:508      LDI16 RP1,0x0005
.org 0x2D1D
    SUB16 RP0,RP1 ; game.c:509      SUB16 RP0,RP1
.org 0x2D1F
    POP16 RP1 ; game.c:510      POP16 RP1
.org 0x2D21
    STX16 [RP1],RP0 ; game.c:511      STX16 [RP1],RP0
.org 0x2D23
    LDI16 RP0,0x80CC ; game.c:512      LDI16 RP0,c_73686F7473
.org 0x2D27
    LDXI R2,[RP3+2] ; game.c:513      LDXI R2,[RP3+2]
.org 0x2D2A
    LDI R3,0x00 ; game.c:514      LDI R3,0
.org 0x2D2D
    PUSH16 RP0 ; game.c:515      PUSH16 RP0
.org 0x2D2F
    MOV16 RP0,RP1 ; game.c:516      MOV16 RP0,RP1
.org 0x2D31
    LDI16 RP1,0x0006 ; game.c:517      LDI16 RP1,6
.org 0x2D35
    CALL 0x4446 ; game.c:518      CALL __mul
.org 0x2D38
    MOV16 RP1,RP0 ; game.c:519      MOV16 RP1,RP0
.org 0x2D3A
    POP16 RP0 ; game.c:520      POP16 RP0
.org 0x2D3C
    ADD16 RP0,RP1 ; game.c:521      ADD16 RP0,RP1
.org 0x2D3E
    LDI16 RP1,0x0002 ; game.c:522      LDI16 RP1,2
.org 0x2D42
    ADD16 RP0,RP1 ; game.c:523      ADD16 RP0,RP1
.org 0x2D44
    LDX16 RP0,[RP0] ; game.c:524      LDX16 RP0,[RP0]
.org 0x2D46
    LDI16 RP1,0x0012 ; game.c:525      LDI16 RP1,0x0012
.org 0x2D4A
    CMP16 RP0,RP1 ; game.c:526      CMP16 RP0,RP1
.org 0x2D4C
    BGE +49 ; game.c:527      BGE L_62
.org 0x2D4E
    LDI16 RP0,0x80CC ; game.c:529      LDI16 RP0,c_73686F7473
.org 0x2D52
    LDXI R2,[RP3+2] ; game.c:530      LDXI R2,[RP3+2]
.org 0x2D55
    LDI R3,0x00 ; game.c:531      LDI R3,0
.org 0x2D58
    PUSH16 RP0 ; game.c:532      PUSH16 RP0
.org 0x2D5A
    MOV16 RP0,RP1 ; game.c:533      MOV16 RP0,RP1
.org 0x2D5C
    LDI16 RP1,0x0006 ; game.c:534      LDI16 RP1,6
.org 0x2D60
    CALL 0x4446 ; game.c:535      CALL __mul
.org 0x2D63
    MOV16 RP1,RP0 ; game.c:536      MOV16 RP1,RP0
.org 0x2D65
    POP16 RP0 ; game.c:537      POP16 RP0
.org 0x2D67
    ADD16 RP0,RP1 ; game.c:538      ADD16 RP0,RP1
.org 0x2D69
    LDI16 RP1,0x0004 ; game.c:539      LDI16 RP1,4
.org 0x2D6D
    ADD16 RP0,RP1 ; game.c:540      ADD16 RP0,RP1
.org 0x2D6F
    PUSH16 RP0 ; game.c:541      PUSH16 RP0
.org 0x2D71
    LDI16 RP0,0x0000 ; game.c:542      LDI16 RP0,0x0000
.org 0x2D75
    LDI R1,0x00 ; game.c:543      LDI R1,0
.org 0x2D78
    POP16 RP1 ; game.c:544      POP16 RP1
.org 0x2D7A
    STX [RP1],R0 ; game.c:545      STX [RP1],R0
.org 0x2D7C
    JMP 0x3011 ; game.c:546      JMP L_56
.org 0x2D7F
    LDI16 RP0,0x80CC ; game.c:550      LDI16 RP0,c_73686F7473
.org 0x2D83
    LDXI R2,[RP3+2] ; game.c:551      LDXI R2,[RP3+2]
.org 0x2D86
    LDI R3,0x00 ; game.c:552      LDI R3,0
.org 0x2D89
    PUSH16 RP0 ; game.c:553      PUSH16 RP0
.org 0x2D8B
    MOV16 RP0,RP1 ; game.c:554      MOV16 RP0,RP1
.org 0x2D8D
    LDI16 RP1,0x0006 ; game.c:555      LDI16 RP1,6
.org 0x2D91
    CALL 0x4446 ; game.c:556      CALL __mul
.org 0x2D94
    MOV16 RP1,RP0 ; game.c:557      MOV16 RP1,RP0
.org 0x2D96
    POP16 RP0 ; game.c:558      POP16 RP0
.org 0x2D98
    ADD16 RP0,RP1 ; game.c:559      ADD16 RP0,RP1
.org 0x2D9A
    LDX16 RP0,[RP0] ; game.c:560      LDX16 RP0,[RP0]
.org 0x2D9C
    PUSH16 RP0 ; game.c:561      PUSH16 RP0
.org 0x2D9E
    LDI16 RP0,0x80CC ; game.c:562      LDI16 RP0,c_73686F7473
.org 0x2DA2
    LDXI R2,[RP3+2] ; game.c:563      LDXI R2,[RP3+2]
.org 0x2DA5
    LDI R3,0x00 ; game.c:564      LDI R3,0
.org 0x2DA8
    PUSH16 RP0 ; game.c:565      PUSH16 RP0
.org 0x2DAA
    MOV16 RP0,RP1 ; game.c:566      MOV16 RP0,RP1
.org 0x2DAC
    LDI16 RP1,0x0006 ; game.c:567      LDI16 RP1,6
.org 0x2DB0
    CALL 0x4446 ; game.c:568      CALL __mul
.org 0x2DB3
    MOV16 RP1,RP0 ; game.c:569      MOV16 RP1,RP0
.org 0x2DB5
    POP16 RP0 ; game.c:570      POP16 RP0
.org 0x2DB7
    ADD16 RP0,RP1 ; game.c:571      ADD16 RP0,RP1
.org 0x2DB9
    LDI16 RP1,0x0002 ; game.c:572      LDI16 RP1,2
.org 0x2DBD
    ADD16 RP0,RP1 ; game.c:573      ADD16 RP0,RP1
.org 0x2DBF
    LDX16 RP0,[RP0] ; game.c:574      LDX16 RP0,[RP0]
.org 0x2DC1
    PUSH16 RP0 ; game.c:575      PUSH16 RP0
.org 0x2DC3
    CALL 0x1F35 ; game.c:576      CALL c_626F73735F686974
.org 0x2DC6
    ADJSP +4 ; game.c:577      ADJSP +4
.org 0x2DC8
    OR R0,R1 ; game.c:578      OR R0,R1
.org 0x2DCA
    BEQ +49 ; game.c:579      BEQ L_65
.org 0x2DCC
    LDI16 RP0,0x80CC ; game.c:581      LDI16 RP0,c_73686F7473
.org 0x2DD0
    LDXI R2,[RP3+2] ; game.c:582      LDXI R2,[RP3+2]
.org 0x2DD3
    LDI R3,0x00 ; game.c:583      LDI R3,0
.org 0x2DD6
    PUSH16 RP0 ; game.c:584      PUSH16 RP0
.org 0x2DD8
    MOV16 RP0,RP1 ; game.c:585      MOV16 RP0,RP1
.org 0x2DDA
    LDI16 RP1,0x0006 ; game.c:586      LDI16 RP1,6
.org 0x2DDE
    CALL 0x4446 ; game.c:587      CALL __mul
.org 0x2DE1
    MOV16 RP1,RP0 ; game.c:588      MOV16 RP1,RP0
.org 0x2DE3
    POP16 RP0 ; game.c:589      POP16 RP0
.org 0x2DE5
    ADD16 RP0,RP1 ; game.c:590      ADD16 RP0,RP1
.org 0x2DE7
    LDI16 RP1,0x0004 ; game.c:591      LDI16 RP1,4
.org 0x2DEB
    ADD16 RP0,RP1 ; game.c:592      ADD16 RP0,RP1
.org 0x2DED
    PUSH16 RP0 ; game.c:593      PUSH16 RP0
.org 0x2DEF
    LDI16 RP0,0x0000 ; game.c:594      LDI16 RP0,0x0000
.org 0x2DF3
    LDI R1,0x00 ; game.c:595      LDI R1,0
.org 0x2DF6
    POP16 RP1 ; game.c:596      POP16 RP1
.org 0x2DF8
    STX [RP1],R0 ; game.c:597      STX [RP1],R0
.org 0x2DFA
    JMP 0x3011 ; game.c:598      JMP L_56
.org 0x2DFD
    LDI16 RP0,0x80CC ; game.c:602      LDI16 RP0,c_73686F7473
.org 0x2E01
    LDXI R2,[RP3+2] ; game.c:603      LDXI R2,[RP3+2]
.org 0x2E04
    LDI R3,0x00 ; game.c:604      LDI R3,0
.org 0x2E07
    PUSH16 RP0 ; game.c:605      PUSH16 RP0
.org 0x2E09
    MOV16 RP0,RP1 ; game.c:606      MOV16 RP0,RP1
.org 0x2E0B
    LDI16 RP1,0x0006 ; game.c:607      LDI16 RP1,6
.org 0x2E0F
    CALL 0x4446 ; game.c:608      CALL __mul
.org 0x2E12
    MOV16 RP1,RP0 ; game.c:609      MOV16 RP1,RP0
.org 0x2E14
    POP16 RP0 ; game.c:610      POP16 RP0
.org 0x2E16
    ADD16 RP0,RP1 ; game.c:611      ADD16 RP0,RP1
.org 0x2E18
    LDI16 RP1,0x0002 ; game.c:612      LDI16 RP1,2
.org 0x2E1C
    ADD16 RP0,RP1 ; game.c:613      ADD16 RP0,RP1
.org 0x2E1E
    LDX16 RP0,[RP0] ; game.c:614      LDX16 RP0,[RP0]
.org 0x2E20
    LDXI16 RP1,[RP3+6] ; game.c:615      LDXI16 RP1,[RP3+6]
.org 0x2E23
    CMP16 RP0,RP1 ; game.c:616      CMP16 RP0,RP1
.org 0x2E25
    BLT +3 ; game.c:617      BLT L_68
.org 0x2E27
    JMP 0x3011 ; game.c:619      JMP L_56
.org 0x2E2A
    LDI16 RP0,0x0000 ; game.c:622      LDI16 RP0,0x0000
.org 0x2E2E
    LDI R1,0x00 ; game.c:623      LDI R1,0
.org 0x2E31
    STXI [RP3+3],R0 ; game.c:624      STXI [RP3+3],R0
.org 0x2E34
    JMP 0x3000 ; game.c:625      JMP L_74
.org 0x2E37
    LDI16 RP0,0x806C ; game.c:627      LDI16 RP0,c_636869636B656E73
.org 0x2E3B
    LDXI R2,[RP3+3] ; game.c:628      LDXI R2,[RP3+3]
.org 0x2E3E
    LDI R3,0x00 ; game.c:629      LDI R3,0
.org 0x2E41
    ADD16 RP1,RP1 ; game.c:630      ADD16 RP1,RP1
.org 0x2E43
    ADD16 RP1,RP1 ; game.c:631      ADD16 RP1,RP1
.org 0x2E45
    ADD16 RP1,RP1 ; game.c:632      ADD16 RP1,RP1
.org 0x2E47
    ADD16 RP0,RP1 ; game.c:633      ADD16 RP0,RP1
.org 0x2E49
    LDI16 RP1,0x0004 ; game.c:634      LDI16 RP1,4
.org 0x2E4D
    ADD16 RP0,RP1 ; game.c:635      ADD16 RP0,RP1
.org 0x2E4F
    LDX R0,[RP0] ; game.c:636      LDX R0,[RP0]
.org 0x2E51
    LDI R1,0x00 ; game.c:637      LDI R1,0
.org 0x2E54
    OR R0,R1 ; game.c:638      OR R0,R1
.org 0x2E56
    BNE +3 ; game.c:639      BNE +3
.org 0x2E58
    JMP 0x2EEE ; game.c:640      JMP L_77
.org 0x2E5B
    LDI16 RP0,0x80CC ; game.c:641      LDI16 RP0,c_73686F7473
.org 0x2E5F
    LDXI R2,[RP3+2] ; game.c:642      LDXI R2,[RP3+2]
.org 0x2E62
    LDI R3,0x00 ; game.c:643      LDI R3,0
.org 0x2E65
    PUSH16 RP0 ; game.c:644      PUSH16 RP0
.org 0x2E67
    MOV16 RP0,RP1 ; game.c:645      MOV16 RP0,RP1
.org 0x2E69
    LDI16 RP1,0x0006 ; game.c:646      LDI16 RP1,6
.org 0x2E6D
    CALL 0x4446 ; game.c:647      CALL __mul
.org 0x2E70
    MOV16 RP1,RP0 ; game.c:648      MOV16 RP1,RP0
.org 0x2E72
    POP16 RP0 ; game.c:649      POP16 RP0
.org 0x2E74
    ADD16 RP0,RP1 ; game.c:650      ADD16 RP0,RP1
.org 0x2E76
    LDX16 RP0,[RP0] ; game.c:651      LDX16 RP0,[RP0]
.org 0x2E78
    PUSH16 RP0 ; game.c:652      PUSH16 RP0
.org 0x2E7A
    LDI16 RP0,0x80CC ; game.c:653      LDI16 RP0,c_73686F7473
.org 0x2E7E
    LDXI R2,[RP3+2] ; game.c:654      LDXI R2,[RP3+2]
.org 0x2E81
    LDI R3,0x00 ; game.c:655      LDI R3,0
.org 0x2E84
    PUSH16 RP0 ; game.c:656      PUSH16 RP0
.org 0x2E86
    MOV16 RP0,RP1 ; game.c:657      MOV16 RP0,RP1
.org 0x2E88
    LDI16 RP1,0x0006 ; game.c:658      LDI16 RP1,6
.org 0x2E8C
    CALL 0x4446 ; game.c:659      CALL __mul
.org 0x2E8F
    MOV16 RP1,RP0 ; game.c:660      MOV16 RP1,RP0
.org 0x2E91
    POP16 RP0 ; game.c:661      POP16 RP0
.org 0x2E93
    ADD16 RP0,RP1 ; game.c:662      ADD16 RP0,RP1
.org 0x2E95
    LDI16 RP1,0x0002 ; game.c:663      LDI16 RP1,2
.org 0x2E99
    ADD16 RP0,RP1 ; game.c:664      ADD16 RP0,RP1
.org 0x2E9B
    LDX16 RP0,[RP0] ; game.c:665      LDX16 RP0,[RP0]
.org 0x2E9D
    PUSH16 RP0 ; game.c:666      PUSH16 RP0
.org 0x2E9F
    LDI16 RP0,0x806C ; game.c:667      LDI16 RP0,c_636869636B656E73
.org 0x2EA3
    LDXI R2,[RP3+3] ; game.c:668      LDXI R2,[RP3+3]
.org 0x2EA6
    LDI R3,0x00 ; game.c:669      LDI R3,0
.org 0x2EA9
    ADD16 RP1,RP1 ; game.c:670      ADD16 RP1,RP1
.org 0x2EAB
    ADD16 RP1,RP1 ; game.c:671      ADD16 RP1,RP1
.org 0x2EAD
    ADD16 RP1,RP1 ; game.c:672      ADD16 RP1,RP1
.org 0x2EAF
    ADD16 RP0,RP1 ; game.c:673      ADD16 RP0,RP1
.org 0x2EB1
    LDX16 RP0,[RP0] ; game.c:674      LDX16 RP0,[RP0]
.org 0x2EB3
    PUSH16 RP0 ; game.c:675      PUSH16 RP0
.org 0x2EB5
    LDI16 RP0,0x806C ; game.c:676      LDI16 RP0,c_636869636B656E73
.org 0x2EB9
    LDXI R2,[RP3+3] ; game.c:677      LDXI R2,[RP3+3]
.org 0x2EBC
    LDI R3,0x00 ; game.c:678      LDI R3,0
.org 0x2EBF
    ADD16 RP1,RP1 ; game.c:679      ADD16 RP1,RP1
.org 0x2EC1
    ADD16 RP1,RP1 ; game.c:680      ADD16 RP1,RP1
.org 0x2EC3
    ADD16 RP1,RP1 ; game.c:681      ADD16 RP1,RP1
.org 0x2EC5
    ADD16 RP0,RP1 ; game.c:682      ADD16 RP0,RP1
.org 0x2EC7
    LDI16 RP1,0x0002 ; game.c:683      LDI16 RP1,2
.org 0x2ECB
    ADD16 RP0,RP1 ; game.c:684      ADD16 RP0,RP1
.org 0x2ECD
    LDX16 RP0,[RP0] ; game.c:685      LDX16 RP0,[RP0]
.org 0x2ECF
    PUSH16 RP0 ; game.c:686      PUSH16 RP0
.org 0x2ED1
    LDI16 RP0,0x0010 ; game.c:687      LDI16 RP0,0x0010
.org 0x2ED5
    PUSH16 RP0 ; game.c:688      PUSH16 RP0
.org 0x2ED7
    LDI16 RP0,0x0010 ; game.c:689      LDI16 RP0,0x0010
.org 0x2EDB
    PUSH16 RP0 ; game.c:690      PUSH16 RP0
.org 0x2EDD
    CALL 0x3A21 ; game.c:691      CALL fn_hit_79
.org 0x2EE0
    ADJSP +12 ; game.c:692      ADJSP +12
.org 0x2EE2
    OR R0,R1 ; game.c:693      OR R0,R1
.org 0x2EE4
    LDI16 RP0,0x0000 ; game.c:694      LDI16 RP0,0
.org 0x2EE8
    BEQ +2 ; game.c:695      BEQ +2
.org 0x2EEA
    INC16 RP0 ; game.c:696      INC16 RP0
.org 0x2EEC
    JR +4 ; game.c:697      JR L_78
.org 0x2EEE
    LDI16 RP0,0x0000 ; game.c:699      LDI16 RP0,0
.org 0x2EF2
    OR R0,R1 ; game.c:701      OR R0,R1
.org 0x2EF4
    BNE +3 ; game.c:702      BNE +3
.org 0x2EF6
    JMP 0x2FEE ; game.c:703      JMP L_75
.org 0x2EF9
    LDI16 RP0,0x80CC ; game.c:705      LDI16 RP0,c_73686F7473
.org 0x2EFD
    LDXI R2,[RP3+2] ; game.c:706      LDXI R2,[RP3+2]
.org 0x2F00
    LDI R3,0x00 ; game.c:707      LDI R3,0
.org 0x2F03
    PUSH16 RP0 ; game.c:708      PUSH16 RP0
.org 0x2F05
    MOV16 RP0,RP1 ; game.c:709      MOV16 RP0,RP1
.org 0x2F07
    LDI16 RP1,0x0006 ; game.c:710      LDI16 RP1,6
.org 0x2F0B
    CALL 0x4446 ; game.c:711      CALL __mul
.org 0x2F0E
    MOV16 RP1,RP0 ; game.c:712      MOV16 RP1,RP0
.org 0x2F10
    POP16 RP0 ; game.c:713      POP16 RP0
.org 0x2F12
    ADD16 RP0,RP1 ; game.c:714      ADD16 RP0,RP1
.org 0x2F14
    LDI16 RP1,0x0004 ; game.c:715      LDI16 RP1,4
.org 0x2F18
    ADD16 RP0,RP1 ; game.c:716      ADD16 RP0,RP1
.org 0x2F1A
    PUSH16 RP0 ; game.c:717      PUSH16 RP0
.org 0x2F1C
    LDI16 RP0,0x0000 ; game.c:718      LDI16 RP0,0x0000
.org 0x2F20
    LDI R1,0x00 ; game.c:719      LDI R1,0
.org 0x2F23
    POP16 RP1 ; game.c:720      POP16 RP1
.org 0x2F25
    STX [RP1],R0 ; game.c:721      STX [RP1],R0
.org 0x2F27
    LDI16 RP0,0x806C ; game.c:723      LDI16 RP0,c_636869636B656E73
.org 0x2F2B
    LDXI R2,[RP3+3] ; game.c:724      LDXI R2,[RP3+3]
.org 0x2F2E
    LDI R3,0x00 ; game.c:725      LDI R3,0
.org 0x2F31
    ADD16 RP1,RP1 ; game.c:726      ADD16 RP1,RP1
.org 0x2F33
    ADD16 RP1,RP1 ; game.c:727      ADD16 RP1,RP1
.org 0x2F35
    ADD16 RP1,RP1 ; game.c:728      ADD16 RP1,RP1
.org 0x2F37
    ADD16 RP0,RP1 ; game.c:729      ADD16 RP0,RP1
.org 0x2F39
    LDI16 RP1,0x0007 ; game.c:730      LDI16 RP1,7
.org 0x2F3D
    ADD16 RP0,RP1 ; game.c:731      ADD16 RP0,RP1
.org 0x2F3F
    PUSH16 RP0 ; game.c:732      PUSH16 RP0
.org 0x2F41
    LDX R0,[RP0] ; game.c:733      LDX R0,[RP0]
.org 0x2F43
    LDI R1,0x00 ; game.c:734      LDI R1,0
.org 0x2F46
    MOV16 RP2,RP0 ; game.c:735      MOV16 RP2,RP0
.org 0x2F48
    DEC16 RP0 ; game.c:736      DEC16 RP0
.org 0x2F4A
    LDI R1,0x00 ; game.c:737      LDI R1,0
.org 0x2F4D
    POP16 RP1 ; game.c:738      POP16 RP1
.org 0x2F4F
    STX [RP1],R0 ; game.c:739      STX [RP1],R0
.org 0x2F51
    MOV16 RP0,RP2 ; game.c:740      MOV16 RP0,RP2
.org 0x2F53
    LDI16 RP0,0x806C ; game.c:742      LDI16 RP0,c_636869636B656E73
.org 0x2F57
    LDXI R2,[RP3+3] ; game.c:743      LDXI R2,[RP3+3]
.org 0x2F5A
    LDI R3,0x00 ; game.c:744      LDI R3,0
.org 0x2F5D
    ADD16 RP1,RP1 ; game.c:745      ADD16 RP1,RP1
.org 0x2F5F
    ADD16 RP1,RP1 ; game.c:746      ADD16 RP1,RP1
.org 0x2F61
    ADD16 RP1,RP1 ; game.c:747      ADD16 RP1,RP1
.org 0x2F63
    ADD16 RP0,RP1 ; game.c:748      ADD16 RP0,RP1
.org 0x2F65
    LDI16 RP1,0x0007 ; game.c:749      LDI16 RP1,7
.org 0x2F69
    ADD16 RP0,RP1 ; game.c:750      ADD16 RP0,RP1
.org 0x2F6B
    LDX R0,[RP0] ; game.c:751      LDX R0,[RP0]
.org 0x2F6D
    LDI R1,0x00 ; game.c:752      LDI R1,0
.org 0x2F70
    OR R0,R1 ; game.c:753      OR R0,R1
.org 0x2F72
    LDI16 RP0,0x0000 ; game.c:754      LDI16 RP0,0
.org 0x2F76
    BNE +2 ; game.c:755      BNE +2
.org 0x2F78
    INC16 RP0 ; game.c:756      INC16 RP0
.org 0x2F7A
    OR R0,R1 ; game.c:757      OR R0,R1
.org 0x2F7C
    BEQ +96 ; game.c:758      BEQ L_80
.org 0x2F7E
    LDI16 RP0,0x806C ; game.c:760      LDI16 RP0,c_636869636B656E73
.org 0x2F82
    LDXI R2,[RP3+3] ; game.c:761      LDXI R2,[RP3+3]
.org 0x2F85
    LDI R3,0x00 ; game.c:762      LDI R3,0
.org 0x2F88
    ADD16 RP1,RP1 ; game.c:763      ADD16 RP1,RP1
.org 0x2F8A
    ADD16 RP1,RP1 ; game.c:764      ADD16 RP1,RP1
.org 0x2F8C
    ADD16 RP1,RP1 ; game.c:765      ADD16 RP1,RP1
.org 0x2F8E
    ADD16 RP0,RP1 ; game.c:766      ADD16 RP0,RP1
.org 0x2F90
    LDX16 RP0,[RP0] ; game.c:767      LDX16 RP0,[RP0]
.org 0x2F92
    PUSH16 RP0 ; game.c:768      PUSH16 RP0
.org 0x2F94
    LDI16 RP0,0x806C ; game.c:769      LDI16 RP0,c_636869636B656E73
.org 0x2F98
    LDXI R2,[RP3+3] ; game.c:770      LDXI R2,[RP3+3]
.org 0x2F9B
    LDI R3,0x00 ; game.c:771      LDI R3,0
.org 0x2F9E
    ADD16 RP1,RP1 ; game.c:772      ADD16 RP1,RP1
.org 0x2FA0
    ADD16 RP1,RP1 ; game.c:773      ADD16 RP1,RP1
.org 0x2FA2
    ADD16 RP1,RP1 ; game.c:774      ADD16 RP1,RP1
.org 0x2FA4
    ADD16 RP0,RP1 ; game.c:775      ADD16 RP0,RP1
.org 0x2FA6
    LDI16 RP1,0x0002 ; game.c:776      LDI16 RP1,2
.org 0x2FAA
    ADD16 RP0,RP1 ; game.c:777      ADD16 RP0,RP1
.org 0x2FAC
    LDX16 RP0,[RP0] ; game.c:778      LDX16 RP0,[RP0]
.org 0x2FAE
    PUSH16 RP0 ; game.c:779      PUSH16 RP0
.org 0x2FB0
    CALL 0x3D7A ; game.c:780      CALL fn_power_drop_81
.org 0x2FB3
    ADJSP +4 ; game.c:781      ADJSP +4
.org 0x2FB5
    LDXI R0,[RP3+3] ; game.c:782      LDXI R0,[RP3+3]
.org 0x2FB8
    LDI R1,0x00 ; game.c:783      LDI R1,0
.org 0x2FBB
    LDI R1,0x00 ; game.c:784      LDI R1,0
.org 0x2FBE
    PUSH16 RP0 ; game.c:785      PUSH16 RP0
.org 0x2FC0
    LDI16 RP0,0x0001 ; game.c:786      LDI16 RP0,0x0001
.org 0x2FC4
    LDI R1,0x00 ; game.c:787      LDI R1,0
.org 0x2FC7
    PUSH16 RP0 ; game.c:788      PUSH16 RP0
.org 0x2FC9
    CALL 0x3EED ; game.c:789      CALL fn_kill_chicken_82
.org 0x2FCC
    ADJSP +4 ; game.c:790      ADJSP +4
.org 0x2FCE
    LDI16 RP0,0x0002 ; game.c:791      LDI16 RP0,0x0002
.org 0x2FD2
    LDI R1,0x00 ; game.c:792      LDI R1,0
.org 0x2FD5
    PUSH16 RP0 ; game.c:793      PUSH16 RP0
.org 0x2FD7
    CALL 0x116C ; game.c:794      CALL c_6D757369635F736678
.org 0x2FDA
    ADJSP +2 ; game.c:795      ADJSP +2
.org 0x2FDC
    JR +14 ; game.c:797      JR L_81
.org 0x2FDE
    LDI16 RP0,0x0001 ; game.c:800      LDI16 RP0,0x0001
.org 0x2FE2
    LDI R1,0x00 ; game.c:801      LDI R1,0
.org 0x2FE5
    PUSH16 RP0 ; game.c:802      PUSH16 RP0
.org 0x2FE7
    CALL 0x116C ; game.c:803      CALL c_6D757369635F736678
.org 0x2FEA
    ADJSP +2 ; game.c:804      ADJSP +2
.org 0x2FEC
    JR +35 ; game.c:807      JR L_73
.org 0x2FEE
    LDXI R0,[RP3+3] ; game.c:812      LDXI R0,[RP3+3]
.org 0x2FF1
    LDI R1,0x00 ; game.c:813      LDI R1,0
.org 0x2FF4
    MOV16 RP2,RP0 ; game.c:814      MOV16 RP2,RP0
.org 0x2FF6
    INC16 RP0 ; game.c:815      INC16 RP0
.org 0x2FF8
    LDI R1,0x00 ; game.c:816      LDI R1,0
.org 0x2FFB
    STXI [RP3+3],R0 ; game.c:817      STXI [RP3+3],R0
.org 0x2FFE
    MOV16 RP0,RP2 ; game.c:818      MOV16 RP0,RP2
.org 0x3000
    LDXI R0,[RP3+3] ; game.c:820      LDXI R0,[RP3+3]
.org 0x3003
    LDI R1,0x00 ; game.c:821      LDI R1,0
.org 0x3006
    LDI16 RP1,0x000C ; game.c:822      LDI16 RP1,0x000C
.org 0x300A
    CMP16 RP0,RP1 ; game.c:823      CMP16 RP0,RP1
.org 0x300C
    BGE +3 ; game.c:824      BGE +3
.org 0x300E
    JMP 0x2E37 ; game.c:825      JMP L_71
.org 0x3011
    LDXI R0,[RP3+2] ; game.c:832      LDXI R0,[RP3+2]
.org 0x3014
    LDI R1,0x00 ; game.c:833      LDI R1,0
.org 0x3017
    MOV16 RP2,RP0 ; game.c:834      MOV16 RP2,RP0
.org 0x3019
    INC16 RP0 ; game.c:835      INC16 RP0
.org 0x301B
    LDI R1,0x00 ; game.c:836      LDI R1,0
.org 0x301E
    STXI [RP3+2],R0 ; game.c:837      STXI [RP3+2],R0
.org 0x3021
    MOV16 RP0,RP2 ; game.c:838      MOV16 RP0,RP2
.org 0x3023
    LDXI R0,[RP3+2] ; game.c:840      LDXI R0,[RP3+2]
.org 0x3026
    LDI R1,0x00 ; game.c:841      LDI R1,0
.org 0x3029
    LDI16 RP1,0x000C ; game.c:842      LDI16 RP1,0x000C
.org 0x302D
    CMP16 RP0,RP1 ; game.c:843      CMP16 RP0,RP1
.org 0x302F
    BGE +3 ; game.c:844      BGE +3
.org 0x3031
    JMP 0x2CC7 ; game.c:845      JMP L_55
.org 0x3034
    LD R0,[0x8149] ; game.c:849      LD R0,[c_6D6F6465]
.org 0x3038
    LDI R1,0x00 ; game.c:850      LDI R1,0
.org 0x303B
    LDI16 RP1,0x0001 ; game.c:851      LDI16 RP1,0x0001
.org 0x303F
    CMP16 RP0,RP1 ; game.c:852      CMP16 RP0,RP1
.org 0x3041
    BEQ +7 ; game.c:853      BEQ L_83
.org 0x3043
    LDI16 RP0,0x0000 ; game.c:855      LDI16 RP0,0
.org 0x3047
    JMP 0x398C ; game.c:856      JMP L_6
.org 0x304A
    CALL 0x1CB5 ; game.c:859      CALL c_626F73735F73746570
.org 0x304D
    LDI16 RP0,0x0000 ; game.c:861      LDI16 RP0,0x0000
.org 0x3051
    LDI R1,0x00 ; game.c:862      LDI R1,0
.org 0x3054
    STXI [RP3+2],R0 ; game.c:863      STXI [RP3+2],R0
.org 0x3057
    JMP 0x34EB ; game.c:864      JMP L_89
.org 0x305A
    LDI16 RP0,0x806C ; game.c:866      LDI16 RP0,c_636869636B656E73
.org 0x305E
    LDXI R2,[RP3+2] ; game.c:867      LDXI R2,[RP3+2]
.org 0x3061
    LDI R3,0x00 ; game.c:868      LDI R3,0
.org 0x3064
    ADD16 RP1,RP1 ; game.c:869      ADD16 RP1,RP1
.org 0x3066
    ADD16 RP1,RP1 ; game.c:870      ADD16 RP1,RP1
.org 0x3068
    ADD16 RP1,RP1 ; game.c:871      ADD16 RP1,RP1
.org 0x306A
    ADD16 RP0,RP1 ; game.c:872      ADD16 RP0,RP1
.org 0x306C
    LDI16 RP1,0x0004 ; game.c:873      LDI16 RP1,4
.org 0x3070
    ADD16 RP0,RP1 ; game.c:874      ADD16 RP0,RP1
.org 0x3072
    LDX R0,[RP0] ; game.c:875      LDX R0,[RP0]
.org 0x3074
    LDI R1,0x00 ; game.c:876      LDI R1,0
.org 0x3077
    OR R0,R1 ; game.c:877      OR R0,R1
.org 0x3079
    BNE +3 ; game.c:878      BNE +3
.org 0x307B
    JMP 0x34D9 ; game.c:879      JMP L_90
.org 0x307E
    LD16 RP0,[0x814F] ; game.c:881      LD16 RP0,[c_7469636B]
.org 0x3082
    ANDI R0,0x03 ; game.c:882      ANDI R0,3
.org 0x3085
    LDI R1,0x00 ; game.c:883      LDI R1,0
.org 0x3088
    OR R0,R1 ; game.c:884      OR R0,R1
.org 0x308A
    BEQ +3 ; game.c:885      BEQ +3
.org 0x308C
    JMP 0x342B ; game.c:886      JMP L_93
.org 0x308F
    LD16 RP0,[0x814F] ; game.c:888      LD16 RP0,[c_7469636B]
.org 0x3093
    SHR R1 ; game.c:889      SHR R1
.org 0x3095
    RCR R0 ; game.c:890      RCR R0
.org 0x3097
    SHR R1 ; game.c:891      SHR R1
.org 0x3099
    RCR R0 ; game.c:892      RCR R0
.org 0x309B
    ANDI R0,0x3F ; game.c:893      ANDI R0,63
.org 0x309E
    LDI R1,0x00 ; game.c:894      LDI R1,0
.org 0x30A1
    LDI R1,0x00 ; game.c:895      LDI R1,0
.org 0x30A4
    STXI [RP3+10],R0 ; game.c:896      STXI [RP3+10],R0
.org 0x30A7
    LD R0,[0x8155] ; game.c:898      LD R0,[c_666F726D6174696F6E]
.org 0x30AB
    LDI R1,0x00 ; game.c:899      LDI R1,0
.org 0x30AE
    OR R0,R1 ; game.c:900      OR R0,R1
.org 0x30B0
    BNE +55 ; game.c:901      BNE L_96
.org 0x30B2
    LDXI R0,[RP3+10] ; game.c:903      LDXI R0,[RP3+10]
.org 0x30B5
    LDI R1,0x00 ; game.c:904      LDI R1,0
.org 0x30B8
    PUSH16 RP0 ; game.c:905      PUSH16 RP0
.org 0x30BA
    LDI16 RP0,0x806C ; game.c:906      LDI16 RP0,c_636869636B656E73
.org 0x30BE
    LDXI R2,[RP3+2] ; game.c:907      LDXI R2,[RP3+2]
.org 0x30C1
    LDI R3,0x00 ; game.c:908      LDI R3,0
.org 0x30C4
    ADD16 RP1,RP1 ; game.c:909      ADD16 RP1,RP1
.org 0x30C6
    ADD16 RP1,RP1 ; game.c:910      ADD16 RP1,RP1
.org 0x30C8
    ADD16 RP1,RP1 ; game.c:911      ADD16 RP1,RP1
.org 0x30CA
    ADD16 RP0,RP1 ; game.c:912      ADD16 RP0,RP1
.org 0x30CC
    LDI16 RP1,0x0005 ; game.c:913      LDI16 RP1,5
.org 0x30D0
    ADD16 RP0,RP1 ; game.c:914      ADD16 RP0,RP1
.org 0x30D2
    LDX R0,[RP0] ; game.c:915      LDX R0,[RP0]
.org 0x30D4
    LDI R1,0x00 ; game.c:916      LDI R1,0
.org 0x30D7
    MOV16 RP1,RP0 ; game.c:917      MOV16 RP1,RP0
.org 0x30D9
    POP16 RP0 ; game.c:918      POP16 RP0
.org 0x30DB
    ADD16 RP0,RP1 ; game.c:919      ADD16 RP0,RP1
.org 0x30DD
    ANDI R0,0x3F ; game.c:920      ANDI R0,63
.org 0x30E0
    LDI R1,0x00 ; game.c:921      LDI R1,0
.org 0x30E3
    LDI R1,0x00 ; game.c:922      LDI R1,0
.org 0x30E6
    STXI [RP3+10],R0 ; game.c:923      STXI [RP3+10],R0
.org 0x30E9
    LDXI R0,[RP3+10] ; game.c:926      LDXI R0,[RP3+10]
.org 0x30EC
    LDI R1,0x00 ; game.c:927      LDI R1,0
.org 0x30EF
    LDI16 RP1,0x0020 ; game.c:928      LDI16 RP1,0x0020
.org 0x30F3
    CMP16 RP0,RP1 ; game.c:929      CMP16 RP0,RP1
.org 0x30F5
    BGE +6 ; game.c:930      BGE L_98
.org 0x30F7
    LDI16 RP0,0x0001 ; game.c:932      LDI16 RP0,0x0001
.org 0x30FB
    JR +4 ; game.c:933      JR L_99
.org 0x30FD
    LDI16 RP0,0xFFFF ; game.c:935      LDI16 RP0,0xFFFF
.org 0x3101
    STXI16 [RP3+4],RP0 ; game.c:937      STXI16 [RP3+4],RP0
.org 0x3104
    LD R0,[0x8155] ; game.c:939      LD R0,[c_666F726D6174696F6E]
.org 0x3108
    LDI R1,0x00 ; game.c:940      LDI R1,0
.org 0x310B
    LDI16 RP1,0x0002 ; game.c:941      LDI16 RP1,0x0002
.org 0x310F
    CMP16 RP0,RP1 ; game.c:942      CMP16 RP0,RP1
.org 0x3111
    BNE +34 ; game.c:943      BNE L_102
.org 0x3113
    LDXI R0,[RP3+2] ; game.c:945      LDXI R0,[RP3+2]
.org 0x3116
    LDI R1,0x00 ; game.c:946      LDI R1,0
.org 0x3119
    LDI16 RP1,0x0006 ; game.c:947      LDI16 RP1,0x0006
.org 0x311D
    CMP16 RP0,RP1 ; game.c:948      CMP16 RP0,RP1
.org 0x311F
    LDI16 RP0,0x0001 ; game.c:949      LDI16 RP0,1
.org 0x3123
    BGE +4 ; game.c:950      BGE +4
.org 0x3125
    LDI16 RP0,0x0000 ; game.c:951      LDI16 RP0,0
.org 0x3129
    OR R0,R1 ; game.c:952      OR R0,R1
.org 0x312B
    LDI16 RP0,0x0000 ; game.c:953      LDI16 RP0,0
.org 0x312F
    BEQ +2 ; game.c:954      BEQ +2
.org 0x3131
    INC16 RP0 ; game.c:955      INC16 RP0
.org 0x3133
    JR +4 ; game.c:956      JR L_103
.org 0x3135
    LDI16 RP0,0x0000 ; game.c:958      LDI16 RP0,0
.org 0x3139
    OR R0,R1 ; game.c:960      OR R0,R1
.org 0x313B
    BEQ +12 ; game.c:961      BEQ L_100
.org 0x313D
    LDXI16 RP0,[RP3+4] ; game.c:963      LDXI16 RP0,[RP3+4]
.org 0x3140
    NOT R0 ; game.c:964      NOT R0
.org 0x3142
    NOT R1 ; game.c:965      NOT R1
.org 0x3144
    INC16 RP0 ; game.c:966      INC16 RP0
.org 0x3146
    STXI16 [RP3+4],RP0 ; game.c:967      STXI16 [RP3+4],RP0
.org 0x3149
    LDI16 RP0,0x806C ; game.c:970      LDI16 RP0,c_636869636B656E73
.org 0x314D
    LDXI R2,[RP3+2] ; game.c:971      LDXI R2,[RP3+2]
.org 0x3150
    LDI R3,0x00 ; game.c:972      LDI R3,0
.org 0x3153
    ADD16 RP1,RP1 ; game.c:973      ADD16 RP1,RP1
.org 0x3155
    ADD16 RP1,RP1 ; game.c:974      ADD16 RP1,RP1
.org 0x3157
    ADD16 RP1,RP1 ; game.c:975      ADD16 RP1,RP1
.org 0x3159
    ADD16 RP0,RP1 ; game.c:976      ADD16 RP0,RP1
.org 0x315B
    PUSH16 RP0 ; game.c:977      PUSH16 RP0
.org 0x315D
    LDX16 RP0,[RP0] ; game.c:978      LDX16 RP0,[RP0]
.org 0x315F
    PUSH16 RP0 ; game.c:979      PUSH16 RP0
.org 0x3161
    LDXI16 RP0,[RP3+4] ; game.c:980      LDXI16 RP0,[RP3+4]
.org 0x3164
    PUSH16 RP0 ; game.c:981      PUSH16 RP0
.org 0x3166
    LDI16 RP0,0x0001 ; game.c:982      LDI16 RP0,0x0001
.org 0x316A
    PUSH16 RP0 ; game.c:983      PUSH16 RP0
.org 0x316C
    LDXI R0,[RP3+8] ; game.c:984      LDXI R0,[RP3+8]
.org 0x316F
    LDI R1,0x00 ; game.c:985      LDI R1,0
.org 0x3172
    SAR R1 ; game.c:986      SAR R1
.org 0x3174
    RCR R0 ; game.c:987      RCR R0
.org 0x3176
    SAR R1 ; game.c:988      SAR R1
.org 0x3178
    RCR R0 ; game.c:989      RCR R0
.org 0x317A
    MOV16 RP1,RP0 ; game.c:990      MOV16 RP1,RP0
.org 0x317C
    POP16 RP0 ; game.c:991      POP16 RP0
.org 0x317E
    ADD16 RP0,RP1 ; game.c:992      ADD16 RP0,RP1
.org 0x3180
    PUSH16 RP0 ; game.c:993      PUSH16 RP0
.org 0x3182
    LDI16 RP0,0x806C ; game.c:994      LDI16 RP0,c_636869636B656E73
.org 0x3186
    LDXI R2,[RP3+2] ; game.c:995      LDXI R2,[RP3+2]
.org 0x3189
    LDI R3,0x00 ; game.c:996      LDI R3,0
.org 0x318C
    ADD16 RP1,RP1 ; game.c:997      ADD16 RP1,RP1
.org 0x318E
    ADD16 RP1,RP1 ; game.c:998      ADD16 RP1,RP1
.org 0x3190
    ADD16 RP1,RP1 ; game.c:999      ADD16 RP1,RP1
.org 0x3192
    ADD16 RP0,RP1 ; game.c:1000      ADD16 RP0,RP1
.org 0x3194
    LDI16 RP1,0x0006 ; game.c:1001      LDI16 RP1,6
.org 0x3198
    ADD16 RP0,RP1 ; game.c:1002      ADD16 RP0,RP1
.org 0x319A
    LDX R0,[RP0] ; game.c:1003      LDX R0,[RP0]
.org 0x319C
    LDI R1,0x00 ; game.c:1004      LDI R1,0
.org 0x319F
    LDI16 RP1,0x0002 ; game.c:1005      LDI16 RP1,0x0002
.org 0x31A3
    CMP16 RP0,RP1 ; game.c:1006      CMP16 RP0,RP1
.org 0x31A5
    LDI16 RP0,0x0001 ; game.c:1007      LDI16 RP0,1
.org 0x31A9
    BEQ +4 ; game.c:1008      BEQ +4
.org 0x31AB
    LDI16 RP0,0x0000 ; game.c:1009      LDI16 RP0,0
.org 0x31AF
    MOV16 RP1,RP0 ; game.c:1010      MOV16 RP1,RP0
.org 0x31B1
    POP16 RP0 ; game.c:1011      POP16 RP0
.org 0x31B3
    ADD16 RP0,RP1 ; game.c:1012      ADD16 RP0,RP1
.org 0x31B5
    MOV16 RP1,RP0 ; game.c:1013      MOV16 RP1,RP0
.org 0x31B7
    POP16 RP0 ; game.c:1014      POP16 RP0
.org 0x31B9
    CALL 0x4446 ; game.c:1015      CALL __mul
.org 0x31BC
    MOV16 RP1,RP0 ; game.c:1016      MOV16 RP1,RP0
.org 0x31BE
    POP16 RP0 ; game.c:1017      POP16 RP0
.org 0x31C0
    ADD16 RP0,RP1 ; game.c:1018      ADD16 RP0,RP1
.org 0x31C2
    POP16 RP1 ; game.c:1019      POP16 RP1
.org 0x31C4
    STX16 [RP1],RP0 ; game.c:1020      STX16 [RP1],RP0
.org 0x31C6
    LD R0,[0x8155] ; game.c:1022      LD R0,[c_666F726D6174696F6E]
.org 0x31CA
    LDI R1,0x00 ; game.c:1023      LDI R1,0
.org 0x31CD
    OR R0,R1 ; game.c:1024      OR R0,R1
.org 0x31CF
    BNE +3 ; game.c:1025      BNE +3
.org 0x31D1
    JMP 0x3285 ; game.c:1026      JMP L_104
.org 0x31D4
    LD16 RP0,[0x814F] ; game.c:1028      LD16 RP0,[c_7469636B]
.org 0x31D8
    SHR R1 ; game.c:1029      SHR R1
.org 0x31DA
    RCR R0 ; game.c:1030      RCR R0
.org 0x31DC
    SHR R1 ; game.c:1031      SHR R1
.org 0x31DE
    RCR R0 ; game.c:1032      RCR R0
.org 0x31E0
    PUSH16 RP0 ; game.c:1033      PUSH16 RP0
.org 0x31E2
    LDI16 RP0,0x806C ; game.c:1034      LDI16 RP0,c_636869636B656E73
.org 0x31E6
    LDXI R2,[RP3+2] ; game.c:1035      LDXI R2,[RP3+2]
.org 0x31E9
    LDI R3,0x00 ; game.c:1036      LDI R3,0
.org 0x31EC
    ADD16 RP1,RP1 ; game.c:1037      ADD16 RP1,RP1
.org 0x31EE
    ADD16 RP1,RP1 ; game.c:1038      ADD16 RP1,RP1
.org 0x31F0
    ADD16 RP1,RP1 ; game.c:1039      ADD16 RP1,RP1
.org 0x31F2
    ADD16 RP0,RP1 ; game.c:1040      ADD16 RP0,RP1
.org 0x31F4
    LDI16 RP1,0x0005 ; game.c:1041      LDI16 RP1,5
.org 0x31F8
    ADD16 RP0,RP1 ; game.c:1042      ADD16 RP0,RP1
.org 0x31FA
    LDX R0,[RP0] ; game.c:1043      LDX R0,[RP0]
.org 0x31FC
    LDI R1,0x00 ; game.c:1044      LDI R1,0
.org 0x31FF
    MOV16 RP1,RP0 ; game.c:1045      MOV16 RP1,RP0
.org 0x3201
    POP16 RP0 ; game.c:1046      POP16 RP0
.org 0x3203
    ADD16 RP0,RP1 ; game.c:1047      ADD16 RP0,RP1
.org 0x3205
    ANDI R0,0x3F ; game.c:1048      ANDI R0,63
.org 0x3208
    LDI R1,0x00 ; game.c:1049      LDI R1,0
.org 0x320B
    LDI R1,0x00 ; game.c:1050      LDI R1,0
.org 0x320E
    STXI [RP3+10],R0 ; game.c:1051      STXI [RP3+10],R0
.org 0x3211
    LDXI R0,[RP3+10] ; game.c:1053      LDXI R0,[RP3+10]
.org 0x3214
    LDI R1,0x00 ; game.c:1054      LDI R1,0
.org 0x3217
    LDI16 RP1,0x0020 ; game.c:1055      LDI16 RP1,0x0020
.org 0x321B
    CMP16 RP0,RP1 ; game.c:1056      CMP16 RP0,RP1
.org 0x321D
    BLT +18 ; game.c:1057      BLT L_107
.org 0x321F
    LDI16 RP0,0x003F ; game.c:1059      LDI16 RP0,0x003F
.org 0x3223
    LDXI R2,[RP3+10] ; game.c:1060      LDXI R2,[RP3+10]
.org 0x3226
    LDI R3,0x00 ; game.c:1061      LDI R3,0
.org 0x3229
    SUB16 RP0,RP1 ; game.c:1062      SUB16 RP0,RP1
.org 0x322B
    LDI R1,0x00 ; game.c:1063      LDI R1,0
.org 0x322E
    STXI [RP3+10],R0 ; game.c:1064      STXI [RP3+10],R0
.org 0x3231
    LDI16 RP0,0x806C ; game.c:1067      LDI16 RP0,c_636869636B656E73
.org 0x3235
    LDXI R2,[RP3+2] ; game.c:1068      LDXI R2,[RP3+2]
.org 0x3238
    LDI R3,0x00 ; game.c:1069      LDI R3,0
.org 0x323B
    ADD16 RP1,RP1 ; game.c:1070      ADD16 RP1,RP1
.org 0x323D
    ADD16 RP1,RP1 ; game.c:1071      ADD16 RP1,RP1
.org 0x323F
    ADD16 RP1,RP1 ; game.c:1072      ADD16 RP1,RP1
.org 0x3241
    ADD16 RP0,RP1 ; game.c:1073      ADD16 RP0,RP1
.org 0x3243
    LDI16 RP1,0x0002 ; game.c:1074      LDI16 RP1,2
.org 0x3247
    ADD16 RP0,RP1 ; game.c:1075      ADD16 RP0,RP1
.org 0x3249
    PUSH16 RP0 ; game.c:1076      PUSH16 RP0
.org 0x324B
    LDI16 RP0,0x001E ; game.c:1077      LDI16 RP0,0x001E
.org 0x324F
    PUSH16 RP0 ; game.c:1078      PUSH16 RP0
.org 0x3251
    LDXI R0,[RP3+2] ; game.c:1079      LDXI R0,[RP3+2]
.org 0x3254
    LDI R1,0x00 ; game.c:1080      LDI R1,0
.org 0x3257
    LDI16 RP1,0x0006 ; game.c:1081      LDI16 RP1,0x0006
.org 0x325B
    CMP16 RP0,RP1 ; game.c:1082      CMP16 RP0,RP1
.org 0x325D
    BLT +6 ; game.c:1083      BLT L_109
.org 0x325F
    LDI16 RP0,0x0020 ; game.c:1085      LDI16 RP0,0x0020
.org 0x3263
    JR +4 ; game.c:1086      JR L_110
.org 0x3265
    LDI16 RP0,0x0000 ; game.c:1088      LDI16 RP0,0x0000
.org 0x3269
    MOV16 RP1,RP0 ; game.c:1090      MOV16 RP1,RP0
.org 0x326B
    POP16 RP0 ; game.c:1091      POP16 RP0
.org 0x326D
    ADD16 RP0,RP1 ; game.c:1092      ADD16 RP0,RP1
.org 0x326F
    PUSH16 RP0 ; game.c:1093      PUSH16 RP0
.org 0x3271
    LDXI R0,[RP3+10] ; game.c:1094      LDXI R0,[RP3+10]
.org 0x3274
    LDI R1,0x00 ; game.c:1095      LDI R1,0
.org 0x3277
    SAR R1 ; game.c:1096      SAR R1
.org 0x3279
    RCR R0 ; game.c:1097      RCR R0
.org 0x327B
    MOV16 RP1,RP0 ; game.c:1098      MOV16 RP1,RP0
.org 0x327D
    POP16 RP0 ; game.c:1099      POP16 RP0
.org 0x327F
    ADD16 RP0,RP1 ; game.c:1100      ADD16 RP0,RP1
.org 0x3281
    POP16 RP1 ; game.c:1101      POP16 RP1
.org 0x3283
    STX16 [RP1],RP0 ; game.c:1102      STX16 [RP1],RP0
.org 0x3285
    LD R0,[0x8146] ; game.c:1106      LD R0,[c_6C6576656C]
.org 0x3289
    LDI R1,0x00 ; game.c:1107      LDI R1,0
.org 0x328C
    LDI16 RP1,0x0003 ; game.c:1108      LDI16 RP1,0x0003
.org 0x3290
    CMP16 RP0,RP1 ; game.c:1109      CMP16 RP0,RP1
.org 0x3292
    BLT +55 ; game.c:1110      BLT L_113
.org 0x3294
    LDXI R0,[RP3+2] ; game.c:1112      LDXI R0,[RP3+2]
.org 0x3297
    LDI R1,0x00 ; game.c:1113      LDI R1,0
.org 0x329A
    PUSH16 RP0 ; game.c:1114      PUSH16 RP0
.org 0x329C
    LD16 RP0,[0x814F] ; game.c:1115      LD16 RP0,[c_7469636B]
.org 0x32A0
    MOV R0,R1 ; game.c:1116      MOV R0,R1
.org 0x32A2
    LDI R1,0x00 ; game.c:1117      LDI R1,0
.org 0x32A5
    SHR R1 ; game.c:1118      SHR R1
.org 0x32A7
    RCR R0 ; game.c:1119      RCR R0
.org 0x32A9
    ANDI R0,0x07 ; game.c:1120      ANDI R0,7
.org 0x32AC
    LDI R1,0x00 ; game.c:1121      LDI R1,0
.org 0x32AF
    MOV16 RP1,RP0 ; game.c:1122      MOV16 RP1,RP0
.org 0x32B1
    POP16 RP0 ; game.c:1123      POP16 RP0
.org 0x32B3
    CMP16 RP0,RP1 ; game.c:1124      CMP16 RP0,RP1
.org 0x32B5
    LDI16 RP0,0x0001 ; game.c:1125      LDI16 RP0,1
.org 0x32B9
    BEQ +4 ; game.c:1126      BEQ +4
.org 0x32BB
    LDI16 RP0,0x0000 ; game.c:1127      LDI16 RP0,0
.org 0x32BF
    OR R0,R1 ; game.c:1128      OR R0,R1
.org 0x32C1
    LDI16 RP0,0x0000 ; game.c:1129      LDI16 RP0,0
.org 0x32C5
    BEQ +2 ; game.c:1130      BEQ +2
.org 0x32C7
    INC16 RP0 ; game.c:1131      INC16 RP0
.org 0x32C9
    JR +4 ; game.c:1132      JR L_114
.org 0x32CB
    LDI16 RP0,0x0000 ; game.c:1134      LDI16 RP0,0
.org 0x32CF
    OR R0,R1 ; game.c:1136      OR R0,R1
.org 0x32D1
    BNE +3 ; game.c:1137      BNE +3
.org 0x32D3
    JMP 0x3364 ; game.c:1138      JMP L_111
.org 0x32D6
    LD16 RP0,[0x814F] ; game.c:1140      LD16 RP0,[c_7469636B]
.org 0x32DA
    SHR R1 ; game.c:1141      SHR R1
.org 0x32DC
    RCR R0 ; game.c:1142      RCR R0
.org 0x32DE
    SHR R1 ; game.c:1143      SHR R1
.org 0x32E0
    RCR R0 ; game.c:1144      RCR R0
.org 0x32E2
    ANDI R0,0x7F ; game.c:1145      ANDI R0,127
.org 0x32E5
    LDI R1,0x00 ; game.c:1146      LDI R1,0
.org 0x32E8
    LDI R1,0x00 ; game.c:1147      LDI R1,0
.org 0x32EB
    STXI [RP3+10],R0 ; game.c:1148      STXI [RP3+10],R0
.org 0x32EE
    LDXI R0,[RP3+10] ; game.c:1150      LDXI R0,[RP3+10]
.org 0x32F1
    LDI R1,0x00 ; game.c:1151      LDI R1,0
.org 0x32F4
    LDI16 RP1,0x0040 ; game.c:1152      LDI16 RP1,0x0040
.org 0x32F8
    CMP16 RP0,RP1 ; game.c:1153      CMP16 RP0,RP1
.org 0x32FA
    BLT +18 ; game.c:1154      BLT L_116
.org 0x32FC
    LDI16 RP0,0x007F ; game.c:1156      LDI16 RP0,0x007F
.org 0x3300
    LDXI R2,[RP3+10] ; game.c:1157      LDXI R2,[RP3+10]
.org 0x3303
    LDI R3,0x00 ; game.c:1158      LDI R3,0
.org 0x3306
    SUB16 RP0,RP1 ; game.c:1159      SUB16 RP0,RP1
.org 0x3308
    LDI R1,0x00 ; game.c:1160      LDI R1,0
.org 0x330B
    STXI [RP3+10],R0 ; game.c:1161      STXI [RP3+10],R0
.org 0x330E
    LDI16 RP0,0x806C ; game.c:1164      LDI16 RP0,c_636869636B656E73
.org 0x3312
    LDXI R2,[RP3+2] ; game.c:1165      LDXI R2,[RP3+2]
.org 0x3315
    LDI R3,0x00 ; game.c:1166      LDI R3,0
.org 0x3318
    ADD16 RP1,RP1 ; game.c:1167      ADD16 RP1,RP1
.org 0x331A
    ADD16 RP1,RP1 ; game.c:1168      ADD16 RP1,RP1
.org 0x331C
    ADD16 RP1,RP1 ; game.c:1169      ADD16 RP1,RP1
.org 0x331E
    ADD16 RP0,RP1 ; game.c:1170      ADD16 RP0,RP1
.org 0x3320
    LDI16 RP1,0x0002 ; game.c:1171      LDI16 RP1,2
.org 0x3324
    ADD16 RP0,RP1 ; game.c:1172      ADD16 RP0,RP1
.org 0x3326
    PUSH16 RP0 ; game.c:1173      PUSH16 RP0
.org 0x3328
    LDI16 RP0,0x001E ; game.c:1174      LDI16 RP0,0x001E
.org 0x332C
    PUSH16 RP0 ; game.c:1175      PUSH16 RP0
.org 0x332E
    LDXI R0,[RP3+2] ; game.c:1176      LDXI R0,[RP3+2]
.org 0x3331
    LDI R1,0x00 ; game.c:1177      LDI R1,0
.org 0x3334
    LDI16 RP1,0x0006 ; game.c:1178      LDI16 RP1,0x0006
.org 0x3338
    CMP16 RP0,RP1 ; game.c:1179      CMP16 RP0,RP1
.org 0x333A
    BLT +6 ; game.c:1180      BLT L_118
.org 0x333C
    LDI16 RP0,0x0020 ; game.c:1182      LDI16 RP0,0x0020
.org 0x3340
    JR +4 ; game.c:1183      JR L_119
.org 0x3342
    LDI16 RP0,0x0000 ; game.c:1185      LDI16 RP0,0x0000
.org 0x3346
    MOV16 RP1,RP0 ; game.c:1187      MOV16 RP1,RP0
.org 0x3348
    POP16 RP0 ; game.c:1188      POP16 RP0
.org 0x334A
    ADD16 RP0,RP1 ; game.c:1189      ADD16 RP0,RP1
.org 0x334C
    PUSH16 RP0 ; game.c:1190      PUSH16 RP0
.org 0x334E
    LDXI R0,[RP3+10] ; game.c:1191      LDXI R0,[RP3+10]
.org 0x3351
    LDI R1,0x00 ; game.c:1192      LDI R1,0
.org 0x3354
    SHL R0 ; game.c:1193      SHL R0
.org 0x3356
    RCL R1 ; game.c:1194      RCL R1
.org 0x3358
    MOV16 RP1,RP0 ; game.c:1195      MOV16 RP1,RP0
.org 0x335A
    POP16 RP0 ; game.c:1196      POP16 RP0
.org 0x335C
    ADD16 RP0,RP1 ; game.c:1197      ADD16 RP0,RP1
.org 0x335E
    POP16 RP1 ; game.c:1198      POP16 RP1
.org 0x3360
    STX16 [RP1],RP0 ; game.c:1199      STX16 [RP1],RP0
.org 0x3362
    JR +87 ; game.c:1201      JR L_112
.org 0x3364
    LD R0,[0x8155] ; game.c:1204      LD R0,[c_666F726D6174696F6E]
.org 0x3368
    LDI R1,0x00 ; game.c:1205      LDI R1,0
.org 0x336B
    OR R0,R1 ; game.c:1206      OR R0,R1
.org 0x336D
    LDI16 RP0,0x0000 ; game.c:1207      LDI16 RP0,0
.org 0x3371
    BNE +2 ; game.c:1208      BNE +2
.org 0x3373
    INC16 RP0 ; game.c:1209      INC16 RP0
.org 0x3375
    OR R0,R1 ; game.c:1210      OR R0,R1
.org 0x3377
    BEQ +66 ; game.c:1211      BEQ L_120
.org 0x3379
    LDI16 RP0,0x806C ; game.c:1213      LDI16 RP0,c_636869636B656E73
.org 0x337D
    LDXI R2,[RP3+2] ; game.c:1214      LDXI R2,[RP3+2]
.org 0x3380
    LDI R3,0x00 ; game.c:1215      LDI R3,0
.org 0x3383
    ADD16 RP1,RP1 ; game.c:1216      ADD16 RP1,RP1
.org 0x3385
    ADD16 RP1,RP1 ; game.c:1217      ADD16 RP1,RP1
.org 0x3387
    ADD16 RP1,RP1 ; game.c:1218      ADD16 RP1,RP1
.org 0x3389
    ADD16 RP0,RP1 ; game.c:1219      ADD16 RP0,RP1
.org 0x338B
    LDI16 RP1,0x0002 ; game.c:1220      LDI16 RP1,2
.org 0x338F
    ADD16 RP0,RP1 ; game.c:1221      ADD16 RP0,RP1
.org 0x3391
    PUSH16 RP0 ; game.c:1222      PUSH16 RP0
.org 0x3393
    LDI16 RP0,0x001E ; game.c:1223      LDI16 RP0,0x001E
.org 0x3397
    PUSH16 RP0 ; game.c:1224      PUSH16 RP0
.org 0x3399
    LDXI R0,[RP3+2] ; game.c:1225      LDXI R0,[RP3+2]
.org 0x339C
    LDI R1,0x00 ; game.c:1226      LDI R1,0
.org 0x339F
    LDI16 RP1,0x0006 ; game.c:1227      LDI16 RP1,0x0006
.org 0x33A3
    CMP16 RP0,RP1 ; game.c:1228      CMP16 RP0,RP1
.org 0x33A5
    BLT +6 ; game.c:1229      BLT L_122
.org 0x33A7
    LDI16 RP0,0x0020 ; game.c:1231      LDI16 RP0,0x0020
.org 0x33AB
    JR +4 ; game.c:1232      JR L_123
.org 0x33AD
    LDI16 RP0,0x0000 ; game.c:1234      LDI16 RP0,0x0000
.org 0x33B1
    MOV16 RP1,RP0 ; game.c:1236      MOV16 RP1,RP0
.org 0x33B3
    POP16 RP0 ; game.c:1237      POP16 RP0
.org 0x33B5
    ADD16 RP0,RP1 ; game.c:1238      ADD16 RP0,RP1
.org 0x33B7
    POP16 RP1 ; game.c:1239      POP16 RP1
.org 0x33B9
    STX16 [RP1],RP0 ; game.c:1240      STX16 [RP1],RP0
.org 0x33BB
    LDI16 RP0,0x806C ; game.c:1244      LDI16 RP0,c_636869636B656E73
.org 0x33BF
    LDXI R2,[RP3+2] ; game.c:1245      LDXI R2,[RP3+2]
.org 0x33C2
    LDI R3,0x00 ; game.c:1246      LDI R3,0
.org 0x33C5
    ADD16 RP1,RP1 ; game.c:1247      ADD16 RP1,RP1
.org 0x33C7
    ADD16 RP1,RP1 ; game.c:1248      ADD16 RP1,RP1
.org 0x33C9
    ADD16 RP1,RP1 ; game.c:1249      ADD16 RP1,RP1
.org 0x33CB
    ADD16 RP0,RP1 ; game.c:1250      ADD16 RP0,RP1
.org 0x33CD
    LDX16 RP0,[RP0] ; game.c:1251      LDX16 RP0,[RP0]
.org 0x33CF
    LDI16 RP1,0x0002 ; game.c:1252      LDI16 RP1,0x0002
.org 0x33D3
    CMP16 RP0,RP1 ; game.c:1253      CMP16 RP0,RP1
.org 0x33D5
    BGE +28 ; game.c:1254      BGE L_124
.org 0x33D7
    LDI16 RP0,0x806C ; game.c:1256      LDI16 RP0,c_636869636B656E73
.org 0x33DB
    LDXI R2,[RP3+2] ; game.c:1257      LDXI R2,[RP3+2]
.org 0x33DE
    LDI R3,0x00 ; game.c:1258      LDI R3,0
.org 0x33E1
    ADD16 RP1,RP1 ; game.c:1259      ADD16 RP1,RP1
.org 0x33E3
    ADD16 RP1,RP1 ; game.c:1260      ADD16 RP1,RP1
.org 0x33E5
    ADD16 RP1,RP1 ; game.c:1261      ADD16 RP1,RP1
.org 0x33E7
    ADD16 RP0,RP1 ; game.c:1262      ADD16 RP0,RP1
.org 0x33E9
    PUSH16 RP0 ; game.c:1263      PUSH16 RP0
.org 0x33EB
    LDI16 RP0,0x0002 ; game.c:1264      LDI16 RP0,0x0002
.org 0x33EF
    POP16 RP1 ; game.c:1265      POP16 RP1
.org 0x33F1
    STX16 [RP1],RP0 ; game.c:1266      STX16 [RP1],RP0
.org 0x33F3
    LDI16 RP0,0x806C ; game.c:1269      LDI16 RP0,c_636869636B656E73
.org 0x33F7
    LDXI R2,[RP3+2] ; game.c:1270      LDXI R2,[RP3+2]
.org 0x33FA
    LDI R3,0x00 ; game.c:1271      LDI R3,0
.org 0x33FD
    ADD16 RP1,RP1 ; game.c:1272      ADD16 RP1,RP1
.org 0x33FF
    ADD16 RP1,RP1 ; game.c:1273      ADD16 RP1,RP1
.org 0x3401
    ADD16 RP1,RP1 ; game.c:1274      ADD16 RP1,RP1
.org 0x3403
    ADD16 RP0,RP1 ; game.c:1275      ADD16 RP0,RP1
.org 0x3405
    LDX16 RP0,[RP0] ; game.c:1276      LDX16 RP0,[RP0]
.org 0x3407
    LDI16 RP1,0x012E ; game.c:1277      LDI16 RP1,0x012E
.org 0x340B
    CMP16 RP0,RP1 ; game.c:1278      CMP16 RP0,RP1
.org 0x340D
    BLE +28 ; game.c:1279      BLE L_126
.org 0x340F
    LDI16 RP0,0x806C ; game.c:1281      LDI16 RP0,c_636869636B656E73
.org 0x3413
    LDXI R2,[RP3+2] ; game.c:1282      LDXI R2,[RP3+2]
.org 0x3416
    LDI R3,0x00 ; game.c:1283      LDI R3,0
.org 0x3419
    ADD16 RP1,RP1 ; game.c:1284      ADD16 RP1,RP1
.org 0x341B
    ADD16 RP1,RP1 ; game.c:1285      ADD16 RP1,RP1
.org 0x341D
    ADD16 RP1,RP1 ; game.c:1286      ADD16 RP1,RP1
.org 0x341F
    ADD16 RP0,RP1 ; game.c:1287      ADD16 RP0,RP1
.org 0x3421
    PUSH16 RP0 ; game.c:1288      PUSH16 RP0
.org 0x3423
    LDI16 RP0,0x012E ; game.c:1289      LDI16 RP0,0x012E
.org 0x3427
    POP16 RP1 ; game.c:1290      POP16 RP1
.org 0x3429
    STX16 [RP1],RP0 ; game.c:1291      STX16 [RP1],RP0
.org 0x342B
    LD16 RP0,[0x814F] ; game.c:1296      LD16 RP0,[c_7469636B]
.org 0x342F
    ANDI R0,0x07 ; game.c:1297      ANDI R0,7
.org 0x3432
    LDI R1,0x00 ; game.c:1298      LDI R1,0
.org 0x3435
    OR R0,R1 ; game.c:1299      OR R0,R1
.org 0x3437
    BNE +91 ; game.c:1300      BNE L_130
.org 0x3439
    CALL 0x3993 ; game.c:1302      CALL c_72616E643136
.org 0x343C
    ANDI R1,0x01 ; game.c:1303      ANDI R1,1
.org 0x343F
    PUSH16 RP0 ; game.c:1304      PUSH16 RP0
.org 0x3441
    LDI16 RP0,0x806C ; game.c:1305      LDI16 RP0,c_636869636B656E73
.org 0x3445
    LDXI R2,[RP3+2] ; game.c:1306      LDXI R2,[RP3+2]
.org 0x3448
    LDI R3,0x00 ; game.c:1307      LDI R3,0
.org 0x344B
    ADD16 RP1,RP1 ; game.c:1308      ADD16 RP1,RP1
.org 0x344D
    ADD16 RP1,RP1 ; game.c:1309      ADD16 RP1,RP1
.org 0x344F
    ADD16 RP1,RP1 ; game.c:1310      ADD16 RP1,RP1
.org 0x3451
    ADD16 RP0,RP1 ; game.c:1311      ADD16 RP0,RP1
.org 0x3453
    LDI16 RP1,0x0006 ; game.c:1312      LDI16 RP1,6
.org 0x3457
    ADD16 RP0,RP1 ; game.c:1313      ADD16 RP0,RP1
.org 0x3459
    LDX R0,[RP0] ; game.c:1314      LDX R0,[RP0]
.org 0x345B
    LDI R1,0x00 ; game.c:1315      LDI R1,0
.org 0x345E
    LDI16 RP1,0x0001 ; game.c:1316      LDI16 RP1,0x0001
.org 0x3462
    CMP16 RP0,RP1 ; game.c:1317      CMP16 RP0,RP1
.org 0x3464
    BNE +12 ; game.c:1318      BNE L_132
.org 0x3466
    LDXI R0,[RP3+9] ; game.c:1320      LDXI R0,[RP3+9]
.org 0x3469
    LDI R1,0x00 ; game.c:1321      LDI R1,0
.org 0x346C
    SHL R0 ; game.c:1322      SHL R0
.org 0x346E
    RCL R1 ; game.c:1323      RCL R1
.org 0x3470
    JR +6 ; game.c:1324      JR L_133
.org 0x3472
    LDXI R0,[RP3+9] ; game.c:1326      LDXI R0,[RP3+9]
.org 0x3475
    LDI R1,0x00 ; game.c:1327      LDI R1,0
.org 0x3478
    MOV16 RP1,RP0 ; game.c:1329      MOV16 RP1,RP0
.org 0x347A
    POP16 RP0 ; game.c:1330      POP16 RP0
.org 0x347C
    CMP16 RP0,RP1 ; game.c:1331      CMP16 RP0,RP1
.org 0x347E
    LDI16 RP0,0x0001 ; game.c:1332      LDI16 RP0,1
.org 0x3482
    BLO +4 ; game.c:1333      BLO +4
.org 0x3484
    LDI16 RP0,0x0000 ; game.c:1334      LDI16 RP0,0
.org 0x3488
    OR R0,R1 ; game.c:1335      OR R0,R1
.org 0x348A
    LDI16 RP0,0x0000 ; game.c:1336      LDI16 RP0,0
.org 0x348E
    BEQ +2 ; game.c:1337      BEQ +2
.org 0x3490
    INC16 RP0 ; game.c:1338      INC16 RP0
.org 0x3492
    JR +4 ; game.c:1339      JR L_131
.org 0x3494
    LDI16 RP0,0x0000 ; game.c:1341      LDI16 RP0,0
.org 0x3498
    OR R0,R1 ; game.c:1343      OR R0,R1
.org 0x349A
    BEQ +61 ; game.c:1344      BEQ L_128
.org 0x349C
    LDI16 RP0,0x806C ; game.c:1346      LDI16 RP0,c_636869636B656E73
.org 0x34A0
    LDXI R2,[RP3+2] ; game.c:1347      LDXI R2,[RP3+2]
.org 0x34A3
    LDI R3,0x00 ; game.c:1348      LDI R3,0
.org 0x34A6
    ADD16 RP1,RP1 ; game.c:1349      ADD16 RP1,RP1
.org 0x34A8
    ADD16 RP1,RP1 ; game.c:1350      ADD16 RP1,RP1
.org 0x34AA
    ADD16 RP1,RP1 ; game.c:1351      ADD16 RP1,RP1
.org 0x34AC
    ADD16 RP0,RP1 ; game.c:1352      ADD16 RP0,RP1
.org 0x34AE
    LDX16 RP0,[RP0] ; game.c:1353      LDX16 RP0,[RP0]
.org 0x34B0
    PUSH16 RP0 ; game.c:1354      PUSH16 RP0
.org 0x34B2
    LDI16 RP0,0x806C ; game.c:1355      LDI16 RP0,c_636869636B656E73
.org 0x34B6
    LDXI R2,[RP3+2] ; game.c:1356      LDXI R2,[RP3+2]
.org 0x34B9
    LDI R3,0x00 ; game.c:1357      LDI R3,0
.org 0x34BC
    ADD16 RP1,RP1 ; game.c:1358      ADD16 RP1,RP1
.org 0x34BE
    ADD16 RP1,RP1 ; game.c:1359      ADD16 RP1,RP1
.org 0x34C0
    ADD16 RP1,RP1 ; game.c:1360      ADD16 RP1,RP1
.org 0x34C2
    ADD16 RP0,RP1 ; game.c:1361      ADD16 RP0,RP1
.org 0x34C4
    LDI16 RP1,0x0002 ; game.c:1362      LDI16 RP1,2
.org 0x34C8
    ADD16 RP0,RP1 ; game.c:1363      ADD16 RP0,RP1
.org 0x34CA
    LDX16 RP0,[RP0] ; game.c:1364      LDX16 RP0,[RP0]
.org 0x34CC
    LDI16 RP1,0x0010 ; game.c:1365      LDI16 RP1,0x0010
.org 0x34D0
    ADD16 RP0,RP1 ; game.c:1366      ADD16 RP0,RP1
.org 0x34D2
    PUSH16 RP0 ; game.c:1367      PUSH16 RP0
.org 0x34D4
    CALL 0x42F5 ; game.c:1368      CALL fn_spawn_drop_84
.org 0x34D7
    ADJSP +4 ; game.c:1369      ADJSP +4
.org 0x34D9
    LDXI R0,[RP3+2] ; game.c:1375      LDXI R0,[RP3+2]
.org 0x34DC
    LDI R1,0x00 ; game.c:1376      LDI R1,0
.org 0x34DF
    MOV16 RP2,RP0 ; game.c:1377      MOV16 RP2,RP0
.org 0x34E1
    INC16 RP0 ; game.c:1378      INC16 RP0
.org 0x34E3
    LDI R1,0x00 ; game.c:1379      LDI R1,0
.org 0x34E6
    STXI [RP3+2],R0 ; game.c:1380      STXI [RP3+2],R0
.org 0x34E9
    MOV16 RP0,RP2 ; game.c:1381      MOV16 RP0,RP2
.org 0x34EB
    LDXI R0,[RP3+2] ; game.c:1383      LDXI R0,[RP3+2]
.org 0x34EE
    LDI R1,0x00 ; game.c:1384      LDI R1,0
.org 0x34F1
    LDI16 RP1,0x000C ; game.c:1385      LDI16 RP1,0x000C
.org 0x34F5
    CMP16 RP0,RP1 ; game.c:1386      CMP16 RP0,RP1
.org 0x34F7
    BGE +3 ; game.c:1387      BGE +3
.org 0x34F9
    JMP 0x305A ; game.c:1388      JMP L_86
.org 0x34FC
    LDI16 RP0,0x0000 ; game.c:1392      LDI16 RP0,0x0000
.org 0x3500
    LDI R1,0x00 ; game.c:1393      LDI R1,0
.org 0x3503
    STXI [RP3+2],R0 ; game.c:1394      STXI [RP3+2],R0
.org 0x3506
    JMP 0x38F6 ; game.c:1395      JMP L_138
.org 0x3509
    LDI16 RP0,0x8114 ; game.c:1397      LDI16 RP0,c_64726F7073
.org 0x350D
    LDXI R2,[RP3+2] ; game.c:1398      LDXI R2,[RP3+2]
.org 0x3510
    LDI R3,0x00 ; game.c:1399      LDI R3,0
.org 0x3513
    PUSH16 RP0 ; game.c:1400      PUSH16 RP0
.org 0x3515
    MOV16 RP0,RP1 ; game.c:1401      MOV16 RP0,RP1
.org 0x3517
    LDI16 RP1,0x0006 ; game.c:1402      LDI16 RP1,6
.org 0x351B
    CALL 0x4446 ; game.c:1403      CALL __mul
.org 0x351E
    MOV16 RP1,RP0 ; game.c:1404      MOV16 RP1,RP0
.org 0x3520
    POP16 RP0 ; game.c:1405      POP16 RP0
.org 0x3522
    ADD16 RP0,RP1 ; game.c:1406      ADD16 RP0,RP1
.org 0x3524
    LDI16 RP1,0x0004 ; game.c:1407      LDI16 RP1,4
.org 0x3528
    ADD16 RP0,RP1 ; game.c:1408      ADD16 RP0,RP1
.org 0x352A
    LDX R0,[RP0] ; game.c:1409      LDX R0,[RP0]
.org 0x352C
    LDI R1,0x00 ; game.c:1410      LDI R1,0
.org 0x352F
    OR R0,R1 ; game.c:1411      OR R0,R1
.org 0x3531
    BNE +3 ; game.c:1412      BNE +3
.org 0x3533
    JMP 0x38E4 ; game.c:1413      JMP L_139
.org 0x3536
    LD16 RP0,[0x814F] ; game.c:1415      LD16 RP0,[c_7469636B]
.org 0x353A
    ANDI R0,0x01 ; game.c:1416      ANDI R0,1
.org 0x353D
    LDI R1,0x00 ; game.c:1417      LDI R1,0
.org 0x3540
    OR R0,R1 ; game.c:1418      OR R0,R1
.org 0x3542
    BNE +75 ; game.c:1419      BNE L_142
.org 0x3544
    LDI16 RP0,0x8114 ; game.c:1421      LDI16 RP0,c_64726F7073
.org 0x3548
    LDXI R2,[RP3+2] ; game.c:1422      LDXI R2,[RP3+2]
.org 0x354B
    LDI R3,0x00 ; game.c:1423      LDI R3,0
.org 0x354E
    PUSH16 RP0 ; game.c:1424      PUSH16 RP0
.org 0x3550
    MOV16 RP0,RP1 ; game.c:1425      MOV16 RP0,RP1
.org 0x3552
    LDI16 RP1,0x0006 ; game.c:1426      LDI16 RP1,6
.org 0x3556
    CALL 0x4446 ; game.c:1427      CALL __mul
.org 0x3559
    MOV16 RP1,RP0 ; game.c:1428      MOV16 RP1,RP0
.org 0x355B
    POP16 RP0 ; game.c:1429      POP16 RP0
.org 0x355D
    ADD16 RP0,RP1 ; game.c:1430      ADD16 RP0,RP1
.org 0x355F
    LDI16 RP1,0x0002 ; game.c:1431      LDI16 RP1,2
.org 0x3563
    ADD16 RP0,RP1 ; game.c:1432      ADD16 RP0,RP1
.org 0x3565
    PUSH16 RP0 ; game.c:1433      PUSH16 RP0
.org 0x3567
    LDX16 RP0,[RP0] ; game.c:1434      LDX16 RP0,[RP0]
.org 0x3569
    PUSH16 RP0 ; game.c:1435      PUSH16 RP0
.org 0x356B
    LDI16 RP0,0x0002 ; game.c:1436      LDI16 RP0,0x0002
.org 0x356F
    PUSH16 RP0 ; game.c:1437      PUSH16 RP0
.org 0x3571
    LDXI R0,[RP3+8] ; game.c:1438      LDXI R0,[RP3+8]
.org 0x3574
    LDI R1,0x00 ; game.c:1439      LDI R1,0
.org 0x3577
    SAR R1 ; game.c:1440      SAR R1
.org 0x3579
    RCR R0 ; game.c:1441      RCR R0
.org 0x357B
    SAR R1 ; game.c:1442      SAR R1
.org 0x357D
    RCR R0 ; game.c:1443      RCR R0
.org 0x357F
    MOV16 RP1,RP0 ; game.c:1444      MOV16 RP1,RP0
.org 0x3581
    POP16 RP0 ; game.c:1445      POP16 RP0
.org 0x3583
    ADD16 RP0,RP1 ; game.c:1446      ADD16 RP0,RP1
.org 0x3585
    MOV16 RP1,RP0 ; game.c:1447      MOV16 RP1,RP0
.org 0x3587
    POP16 RP0 ; game.c:1448      POP16 RP0
.org 0x3589
    ADD16 RP0,RP1 ; game.c:1449      ADD16 RP0,RP1
.org 0x358B
    POP16 RP1 ; game.c:1450      POP16 RP1
.org 0x358D
    STX16 [RP1],RP0 ; game.c:1451      STX16 [RP1],RP0
.org 0x358F
    LDI16 RP0,0x8114 ; game.c:1454      LDI16 RP0,c_64726F7073
.org 0x3593
    LDXI R2,[RP3+2] ; game.c:1455      LDXI R2,[RP3+2]
.org 0x3596
    LDI R3,0x00 ; game.c:1456      LDI R3,0
.org 0x3599
    PUSH16 RP0 ; game.c:1457      PUSH16 RP0
.org 0x359B
    MOV16 RP0,RP1 ; game.c:1458      MOV16 RP0,RP1
.org 0x359D
    LDI16 RP1,0x0006 ; game.c:1459      LDI16 RP1,6
.org 0x35A1
    CALL 0x4446 ; game.c:1460      CALL __mul
.org 0x35A4
    MOV16 RP1,RP0 ; game.c:1461      MOV16 RP1,RP0
.org 0x35A6
    POP16 RP0 ; game.c:1462      POP16 RP0
.org 0x35A8
    ADD16 RP0,RP1 ; game.c:1463      ADD16 RP0,RP1
.org 0x35AA
    LDI16 RP1,0x0002 ; game.c:1464      LDI16 RP1,2
.org 0x35AE
    ADD16 RP0,RP1 ; game.c:1465      ADD16 RP0,RP1
.org 0x35B0
    LDX16 RP0,[RP0] ; game.c:1466      LDX16 RP0,[RP0]
.org 0x35B2
    LDI16 RP1,0x00DD ; game.c:1467      LDI16 RP1,0x00DD
.org 0x35B6
    CMP16 RP0,RP1 ; game.c:1468      CMP16 RP0,RP1
.org 0x35B8
    BLE +49 ; game.c:1469      BLE L_144
.org 0x35BA
    LDI16 RP0,0x8114 ; game.c:1471      LDI16 RP0,c_64726F7073
.org 0x35BE
    LDXI R2,[RP3+2] ; game.c:1472      LDXI R2,[RP3+2]
.org 0x35C1
    LDI R3,0x00 ; game.c:1473      LDI R3,0
.org 0x35C4
    PUSH16 RP0 ; game.c:1474      PUSH16 RP0
.org 0x35C6
    MOV16 RP0,RP1 ; game.c:1475      MOV16 RP0,RP1
.org 0x35C8
    LDI16 RP1,0x0006 ; game.c:1476      LDI16 RP1,6
.org 0x35CC
    CALL 0x4446 ; game.c:1477      CALL __mul
.org 0x35CF
    MOV16 RP1,RP0 ; game.c:1478      MOV16 RP1,RP0
.org 0x35D1
    POP16 RP0 ; game.c:1479      POP16 RP0
.org 0x35D3
    ADD16 RP0,RP1 ; game.c:1480      ADD16 RP0,RP1
.org 0x35D5
    LDI16 RP1,0x0004 ; game.c:1481      LDI16 RP1,4
.org 0x35D9
    ADD16 RP0,RP1 ; game.c:1482      ADD16 RP0,RP1
.org 0x35DB
    PUSH16 RP0 ; game.c:1483      PUSH16 RP0
.org 0x35DD
    LDI16 RP0,0x0000 ; game.c:1484      LDI16 RP0,0x0000
.org 0x35E1
    LDI R1,0x00 ; game.c:1485      LDI R1,0
.org 0x35E4
    POP16 RP1 ; game.c:1486      POP16 RP1
.org 0x35E6
    STX [RP1],R0 ; game.c:1487      STX [RP1],R0
.org 0x35E8
    JMP 0x38E4 ; game.c:1488      JMP L_136
.org 0x35EB
    LDI16 RP0,0x8114 ; game.c:1492      LDI16 RP0,c_64726F7073
.org 0x35EF
    LDXI R2,[RP3+2] ; game.c:1493      LDXI R2,[RP3+2]
.org 0x35F2
    LDI R3,0x00 ; game.c:1494      LDI R3,0
.org 0x35F5
    PUSH16 RP0 ; game.c:1495      PUSH16 RP0
.org 0x35F7
    MOV16 RP0,RP1 ; game.c:1496      MOV16 RP0,RP1
.org 0x35F9
    LDI16 RP1,0x0006 ; game.c:1497      LDI16 RP1,6
.org 0x35FD
    CALL 0x4446 ; game.c:1498      CALL __mul
.org 0x3600
    MOV16 RP1,RP0 ; game.c:1499      MOV16 RP1,RP0
.org 0x3602
    POP16 RP0 ; game.c:1500      POP16 RP0
.org 0x3604
    ADD16 RP0,RP1 ; game.c:1501      ADD16 RP0,RP1
.org 0x3606
    LDI16 RP1,0x0005 ; game.c:1502      LDI16 RP1,5
.org 0x360A
    ADD16 RP0,RP1 ; game.c:1503      ADD16 RP0,RP1
.org 0x360C
    LDX R0,[RP0] ; game.c:1504      LDX R0,[RP0]
.org 0x360E
    LDI R1,0x00 ; game.c:1505      LDI R1,0
.org 0x3611
    OR R0,R1 ; game.c:1506      OR R0,R1
.org 0x3613
    BNE +29 ; game.c:1507      BNE L_157
.org 0x3615
    LD R0,[0x814A] ; game.c:1509      LD R0,[c_696E76756C6E]
.org 0x3619
    LDI R1,0x00 ; game.c:1510      LDI R1,0
.org 0x361C
    OR R0,R1 ; game.c:1511      OR R0,R1
.org 0x361E
    LDI16 RP0,0x0000 ; game.c:1512      LDI16 RP0,0
.org 0x3622
    BNE +2 ; game.c:1513      BNE +2
.org 0x3624
    INC16 RP0 ; game.c:1514      INC16 RP0
.org 0x3626
    OR R0,R1 ; game.c:1515      OR R0,R1
.org 0x3628
    LDI16 RP0,0x0000 ; game.c:1516      LDI16 RP0,0
.org 0x362C
    BEQ +2 ; game.c:1517      BEQ +2
.org 0x362E
    INC16 RP0 ; game.c:1518      INC16 RP0
.org 0x3630
    JR +4 ; game.c:1519      JR L_158
.org 0x3632
    LDI16 RP0,0x0001 ; game.c:1521      LDI16 RP0,1
.org 0x3636
    OR R0,R1 ; game.c:1523      OR R0,R1
.org 0x3638
    BEQ +75 ; game.c:1524      BEQ L_155
.org 0x363A
    LDI16 RP0,0x8114 ; game.c:1526      LDI16 RP0,c_64726F7073
.org 0x363E
    LDXI R2,[RP3+2] ; game.c:1527      LDXI R2,[RP3+2]
.org 0x3641
    LDI R3,0x00 ; game.c:1528      LDI R3,0
.org 0x3644
    PUSH16 RP0 ; game.c:1529      PUSH16 RP0
.org 0x3646
    MOV16 RP0,RP1 ; game.c:1530      MOV16 RP0,RP1
.org 0x3648
    LDI16 RP1,0x0006 ; game.c:1531      LDI16 RP1,6
.org 0x364C
    CALL 0x4446 ; game.c:1532      CALL __mul
.org 0x364F
    MOV16 RP1,RP0 ; game.c:1533      MOV16 RP1,RP0
.org 0x3651
    POP16 RP0 ; game.c:1534      POP16 RP0
.org 0x3653
    ADD16 RP0,RP1 ; game.c:1535      ADD16 RP0,RP1
.org 0x3655
    LDX16 RP0,[RP0] ; game.c:1536      LDX16 RP0,[RP0]
.org 0x3657
    LDI16 RP1,0x0003 ; game.c:1537      LDI16 RP1,0x0003
.org 0x365B
    ADD16 RP0,RP1 ; game.c:1538      ADD16 RP0,RP1
.org 0x365D
    PUSH16 RP0 ; game.c:1539      PUSH16 RP0
.org 0x365F
    LD16 RP0,[0x8144] ; game.c:1540      LD16 RP0,[c_706C617965725F78]
.org 0x3663
    LDI16 RP1,0x000E ; game.c:1541      LDI16 RP1,0x000E
.org 0x3667
    ADD16 RP0,RP1 ; game.c:1542      ADD16 RP0,RP1
.org 0x3669
    MOV16 RP1,RP0 ; game.c:1543      MOV16 RP1,RP0
.org 0x366B
    POP16 RP0 ; game.c:1544      POP16 RP0
.org 0x366D
    CMP16 RP0,RP1 ; game.c:1545      CMP16 RP0,RP1
.org 0x366F
    LDI16 RP0,0x0001 ; game.c:1546      LDI16 RP0,1
.org 0x3673
    BLT +4 ; game.c:1547      BLT +4
.org 0x3675
    LDI16 RP0,0x0000 ; game.c:1548      LDI16 RP0,0
.org 0x3679
    OR R0,R1 ; game.c:1549      OR R0,R1
.org 0x367B
    LDI16 RP0,0x0000 ; game.c:1550      LDI16 RP0,0
.org 0x367F
    BEQ +2 ; game.c:1551      BEQ +2
.org 0x3681
    INC16 RP0 ; game.c:1552      INC16 RP0
.org 0x3683
    JR +4 ; game.c:1553      JR L_156
.org 0x3685
    LDI16 RP0,0x0000 ; game.c:1555      LDI16 RP0,0
.org 0x3689
    OR R0,R1 ; game.c:1557      OR R0,R1
.org 0x368B
    BEQ +73 ; game.c:1558      BEQ L_153
.org 0x368D
    LDI16 RP0,0x8114 ; game.c:1560      LDI16 RP0,c_64726F7073
.org 0x3691
    LDXI R2,[RP3+2] ; game.c:1561      LDXI R2,[RP3+2]
.org 0x3694
    LDI R3,0x00 ; game.c:1562      LDI R3,0
.org 0x3697
    PUSH16 RP0 ; game.c:1563      PUSH16 RP0
.org 0x3699
    MOV16 RP0,RP1 ; game.c:1564      MOV16 RP0,RP1
.org 0x369B
    LDI16 RP1,0x0006 ; game.c:1565      LDI16 RP1,6
.org 0x369F
    CALL 0x4446 ; game.c:1566      CALL __mul
.org 0x36A2
    MOV16 RP1,RP0 ; game.c:1567      MOV16 RP1,RP0
.org 0x36A4
    POP16 RP0 ; game.c:1568      POP16 RP0
.org 0x36A6
    ADD16 RP0,RP1 ; game.c:1569      ADD16 RP0,RP1
.org 0x36A8
    LDX16 RP0,[RP0] ; game.c:1570      LDX16 RP0,[RP0]
.org 0x36AA
    LDI16 RP1,0x000D ; game.c:1571      LDI16 RP1,0x000D
.org 0x36AE
    ADD16 RP0,RP1 ; game.c:1572      ADD16 RP0,RP1
.org 0x36B0
    PUSH16 RP0 ; game.c:1573      PUSH16 RP0
.org 0x36B2
    LD16 RP0,[0x8144] ; game.c:1574      LD16 RP0,[c_706C617965725F78]
.org 0x36B6
    INC16 RP0 ; game.c:1575      INC16 RP0
.org 0x36B8
    INC16 RP0 ; game.c:1576      INC16 RP0
.org 0x36BA
    MOV16 RP1,RP0 ; game.c:1577      MOV16 RP1,RP0
.org 0x36BC
    POP16 RP0 ; game.c:1578      POP16 RP0
.org 0x36BE
    CMP16 RP0,RP1 ; game.c:1579      CMP16 RP0,RP1
.org 0x36C0
    LDI16 RP0,0x0001 ; game.c:1580      LDI16 RP0,1
.org 0x36C4
    BGT +4 ; game.c:1581      BGT +4
.org 0x36C6
    LDI16 RP0,0x0000 ; game.c:1582      LDI16 RP0,0
.org 0x36CA
    OR R0,R1 ; game.c:1583      OR R0,R1
.org 0x36CC
    LDI16 RP0,0x0000 ; game.c:1584      LDI16 RP0,0
.org 0x36D0
    BEQ +2 ; game.c:1585      BEQ +2
.org 0x36D2
    INC16 RP0 ; game.c:1586      INC16 RP0
.org 0x36D4
    JR +4 ; game.c:1587      JR L_154
.org 0x36D6
    LDI16 RP0,0x0000 ; game.c:1589      LDI16 RP0,0
.org 0x36DA
    OR R0,R1 ; game.c:1591      OR R0,R1
.org 0x36DC
    BEQ +67 ; game.c:1592      BEQ L_151
.org 0x36DE
    LDI16 RP0,0x8114 ; game.c:1594      LDI16 RP0,c_64726F7073
.org 0x36E2
    LDXI R2,[RP3+2] ; game.c:1595      LDXI R2,[RP3+2]
.org 0x36E5
    LDI R3,0x00 ; game.c:1596      LDI R3,0
.org 0x36E8
    PUSH16 RP0 ; game.c:1597      PUSH16 RP0
.org 0x36EA
    MOV16 RP0,RP1 ; game.c:1598      MOV16 RP0,RP1
.org 0x36EC
    LDI16 RP1,0x0006 ; game.c:1599      LDI16 RP1,6
.org 0x36F0
    CALL 0x4446 ; game.c:1600      CALL __mul
.org 0x36F3
    MOV16 RP1,RP0 ; game.c:1601      MOV16 RP1,RP0
.org 0x36F5
    POP16 RP0 ; game.c:1602      POP16 RP0
.org 0x36F7
    ADD16 RP0,RP1 ; game.c:1603      ADD16 RP0,RP1
.org 0x36F9
    LDI16 RP1,0x0002 ; game.c:1604      LDI16 RP1,2
.org 0x36FD
    ADD16 RP0,RP1 ; game.c:1605      ADD16 RP0,RP1
.org 0x36FF
    LDX16 RP0,[RP0] ; game.c:1606      LDX16 RP0,[RP0]
.org 0x3701
    INC16 RP0 ; game.c:1607      INC16 RP0
.org 0x3703
    INC16 RP0 ; game.c:1608      INC16 RP0
.org 0x3705
    LDI16 RP1,0x00DE ; game.c:1609      LDI16 RP1,0x00DE
.org 0x3709
    CMP16 RP0,RP1 ; game.c:1610      CMP16 RP0,RP1
.org 0x370B
    LDI16 RP0,0x0001 ; game.c:1611      LDI16 RP0,1
.org 0x370F
    BLT +4 ; game.c:1612      BLT +4
.org 0x3711
    LDI16 RP0,0x0000 ; game.c:1613      LDI16 RP0,0
.org 0x3715
    OR R0,R1 ; game.c:1614      OR R0,R1
.org 0x3717
    LDI16 RP0,0x0000 ; game.c:1615      LDI16 RP0,0
.org 0x371B
    BEQ +2 ; game.c:1616      BEQ +2
.org 0x371D
    INC16 RP0 ; game.c:1617      INC16 RP0
.org 0x371F
    JR +4 ; game.c:1618      JR L_152
.org 0x3721
    LDI16 RP0,0x0000 ; game.c:1620      LDI16 RP0,0
.org 0x3725
    OR R0,R1 ; game.c:1622      OR R0,R1
.org 0x3727
    BEQ +69 ; game.c:1623      BEQ L_149
.org 0x3729
    LDI16 RP0,0x8114 ; game.c:1625      LDI16 RP0,c_64726F7073
.org 0x372D
    LDXI R2,[RP3+2] ; game.c:1626      LDXI R2,[RP3+2]
.org 0x3730
    LDI R3,0x00 ; game.c:1627      LDI R3,0
.org 0x3733
    PUSH16 RP0 ; game.c:1628      PUSH16 RP0
.org 0x3735
    MOV16 RP0,RP1 ; game.c:1629      MOV16 RP0,RP1
.org 0x3737
    LDI16 RP1,0x0006 ; game.c:1630      LDI16 RP1,6
.org 0x373B
    CALL 0x4446 ; game.c:1631      CALL __mul
.org 0x373E
    MOV16 RP1,RP0 ; game.c:1632      MOV16 RP1,RP0
.org 0x3740
    POP16 RP0 ; game.c:1633      POP16 RP0
.org 0x3742
    ADD16 RP0,RP1 ; game.c:1634      ADD16 RP0,RP1
.org 0x3744
    LDI16 RP1,0x0002 ; game.c:1635      LDI16 RP1,2
.org 0x3748
    ADD16 RP0,RP1 ; game.c:1636      ADD16 RP0,RP1
.org 0x374A
    LDX16 RP0,[RP0] ; game.c:1637      LDX16 RP0,[RP0]
.org 0x374C
    LDI16 RP1,0x000E ; game.c:1638      LDI16 RP1,0x000E
.org 0x3750
    ADD16 RP0,RP1 ; game.c:1639      ADD16 RP0,RP1
.org 0x3752
    LDI16 RP1,0x00D0 ; game.c:1640      LDI16 RP1,0x00D0
.org 0x3756
    CMP16 RP0,RP1 ; game.c:1641      CMP16 RP0,RP1
.org 0x3758
    LDI16 RP0,0x0001 ; game.c:1642      LDI16 RP0,1
.org 0x375C
    BGT +4 ; game.c:1643      BGT +4
.org 0x375E
    LDI16 RP0,0x0000 ; game.c:1644      LDI16 RP0,0
.org 0x3762
    OR R0,R1 ; game.c:1645      OR R0,R1
.org 0x3764
    LDI16 RP0,0x0000 ; game.c:1646      LDI16 RP0,0
.org 0x3768
    BEQ +2 ; game.c:1647      BEQ +2
.org 0x376A
    INC16 RP0 ; game.c:1648      INC16 RP0
.org 0x376C
    JR +4 ; game.c:1649      JR L_150
.org 0x376E
    LDI16 RP0,0x0000 ; game.c:1651      LDI16 RP0,0
.org 0x3772
    OR R0,R1 ; game.c:1653      OR R0,R1
.org 0x3774
    BNE +3 ; game.c:1654      BNE +3
.org 0x3776
    JMP 0x38E4 ; game.c:1655      JMP L_147
.org 0x3779
    LDI16 RP0,0x8114 ; game.c:1657      LDI16 RP0,c_64726F7073
.org 0x377D
    LDXI R2,[RP3+2] ; game.c:1658      LDXI R2,[RP3+2]
.org 0x3780
    LDI R3,0x00 ; game.c:1659      LDI R3,0
.org 0x3783
    PUSH16 RP0 ; game.c:1660      PUSH16 RP0
.org 0x3785
    MOV16 RP0,RP1 ; game.c:1661      MOV16 RP0,RP1
.org 0x3787
    LDI16 RP1,0x0006 ; game.c:1662      LDI16 RP1,6
.org 0x378B
    CALL 0x4446 ; game.c:1663      CALL __mul
.org 0x378E
    MOV16 RP1,RP0 ; game.c:1664      MOV16 RP1,RP0
.org 0x3790
    POP16 RP0 ; game.c:1665      POP16 RP0
.org 0x3792
    ADD16 RP0,RP1 ; game.c:1666      ADD16 RP0,RP1
.org 0x3794
    LDI16 RP1,0x0004 ; game.c:1667      LDI16 RP1,4
.org 0x3798
    ADD16 RP0,RP1 ; game.c:1668      ADD16 RP0,RP1
.org 0x379A
    PUSH16 RP0 ; game.c:1669      PUSH16 RP0
.org 0x379C
    LDI16 RP0,0x0000 ; game.c:1670      LDI16 RP0,0x0000
.org 0x37A0
    LDI R1,0x00 ; game.c:1671      LDI R1,0
.org 0x37A3
    POP16 RP1 ; game.c:1672      POP16 RP1
.org 0x37A5
    STX [RP1],R0 ; game.c:1673      STX [RP1],R0
.org 0x37A7
    LDI16 RP0,0x8114 ; game.c:1675      LDI16 RP0,c_64726F7073
.org 0x37AB
    LDXI R2,[RP3+2] ; game.c:1676      LDXI R2,[RP3+2]
.org 0x37AE
    LDI R3,0x00 ; game.c:1677      LDI R3,0
.org 0x37B1
    PUSH16 RP0 ; game.c:1678      PUSH16 RP0
.org 0x37B3
    MOV16 RP0,RP1 ; game.c:1679      MOV16 RP0,RP1
.org 0x37B5
    LDI16 RP1,0x0006 ; game.c:1680      LDI16 RP1,6
.org 0x37B9
    CALL 0x4446 ; game.c:1681      CALL __mul
.org 0x37BC
    MOV16 RP1,RP0 ; game.c:1682      MOV16 RP1,RP0
.org 0x37BE
    POP16 RP0 ; game.c:1683      POP16 RP0
.org 0x37C0
    ADD16 RP0,RP1 ; game.c:1684      ADD16 RP0,RP1
.org 0x37C2
    LDI16 RP1,0x0005 ; game.c:1685      LDI16 RP1,5
.org 0x37C6
    ADD16 RP0,RP1 ; game.c:1686      ADD16 RP0,RP1
.org 0x37C8
    LDX R0,[RP0] ; game.c:1687      LDX R0,[RP0]
.org 0x37CA
    LDI R1,0x00 ; game.c:1688      LDI R1,0
.org 0x37CD
    OR R0,R1 ; game.c:1689      OR R0,R1
.org 0x37CF
    BEQ +51 ; game.c:1690      BEQ L_160
.org 0x37D1
    LDI16 RP0,0x8114 ; game.c:1692      LDI16 RP0,c_64726F7073
.org 0x37D5
    LDXI R2,[RP3+2] ; game.c:1693      LDXI R2,[RP3+2]
.org 0x37D8
    LDI R3,0x00 ; game.c:1694      LDI R3,0
.org 0x37DB
    PUSH16 RP0 ; game.c:1695      PUSH16 RP0
.org 0x37DD
    MOV16 RP0,RP1 ; game.c:1696      MOV16 RP0,RP1
.org 0x37DF
    LDI16 RP1,0x0006 ; game.c:1697      LDI16 RP1,6
.org 0x37E3
    CALL 0x4446 ; game.c:1698      CALL __mul
.org 0x37E6
    MOV16 RP1,RP0 ; game.c:1699      MOV16 RP1,RP0
.org 0x37E8
    POP16 RP0 ; game.c:1700      POP16 RP0
.org 0x37EA
    ADD16 RP0,RP1 ; game.c:1701      ADD16 RP0,RP1
.org 0x37EC
    LDI16 RP1,0x0005 ; game.c:1702      LDI16 RP1,5
.org 0x37F0
    ADD16 RP0,RP1 ; game.c:1703      ADD16 RP0,RP1
.org 0x37F2
    LDX R0,[RP0] ; game.c:1704      LDX R0,[RP0]
.org 0x37F4
    LDI R1,0x00 ; game.c:1705      LDI R1,0
.org 0x37F7
    LDI R1,0x00 ; game.c:1706      LDI R1,0
.org 0x37FA
    PUSH16 RP0 ; game.c:1707      PUSH16 RP0
.org 0x37FC
    CALL 0x416E ; game.c:1708      CALL fn_pickup_83
.org 0x37FF
    ADJSP +2 ; game.c:1709      ADJSP +2
.org 0x3801
    JMP 0x38E4 ; game.c:1711      JMP L_161
.org 0x3804
    LD R0,[0x8154] ; game.c:1714      LD R0,[c_736869656C64]
.org 0x3808
    LDI R1,0x00 ; game.c:1715      LDI R1,0
.org 0x380B
    OR R0,R1 ; game.c:1716      OR R0,R1
.org 0x380D
    BEQ +39 ; game.c:1717      BEQ L_163
.org 0x380F
    LDI16 RP0,0x0000 ; game.c:1719      LDI16 RP0,0x0000
.org 0x3813
    LDI R1,0x00 ; game.c:1720      LDI R1,0
.org 0x3816
    ST [0x8154],R0 ; game.c:1721      ST [c_736869656C64+0],R0
.org 0x381A
    LDI16 RP0,0x0023 ; game.c:1722      LDI16 RP0,0x0023
.org 0x381E
    LDI R1,0x00 ; game.c:1723      LDI R1,0
.org 0x3821
    ST [0x814A],R0 ; game.c:1724      ST [c_696E76756C6E+0],R0
.org 0x3825
    LDI16 RP0,0x000C ; game.c:1725      LDI16 RP0,0x000C
.org 0x3829
    LDI R1,0x00 ; game.c:1726      LDI R1,0
.org 0x382C
    PUSH16 RP0 ; game.c:1727      PUSH16 RP0
.org 0x382E
    CALL 0x116C ; game.c:1728      CALL c_6D757369635F736678
.org 0x3831
    ADJSP +2 ; game.c:1729      ADJSP +2
.org 0x3833
    JMP 0x38E4 ; game.c:1731      JMP L_164
.org 0x3836
    LD R0,[0x8147] ; game.c:1734      LD R0,[c_6C69766573]
.org 0x383A
    LDI R1,0x00 ; game.c:1735      LDI R1,0
.org 0x383D
    MOV16 RP2,RP0 ; game.c:1736      MOV16 RP2,RP0
.org 0x383F
    DEC16 RP0 ; game.c:1737      DEC16 RP0
.org 0x3841
    LDI R1,0x00 ; game.c:1738      LDI R1,0
.org 0x3844
    ST [0x8147],R0 ; game.c:1739      ST [c_6C69766573+0],R0
.org 0x3848
    MOV16 RP0,RP2 ; game.c:1740      MOV16 RP0,RP2
.org 0x384A
    LDI16 RP0,0x0000 ; game.c:1741      LDI16 RP0,0x0000
.org 0x384E
    LDI R1,0x00 ; game.c:1742      LDI R1,0
.org 0x3851
    ST [0x8158],R0 ; game.c:1743      ST [c_706572666563745F77617665+0],R0
.org 0x3855
    LDI16 RP0,0x0000 ; game.c:1744      LDI16 RP0,0x0000
.org 0x3859
    LDI R1,0x00 ; game.c:1745      LDI R1,0
.org 0x385C
    ST [0x8156],R0 ; game.c:1746      ST [c_636F6D626F+0],R0
.org 0x3860
    LDI16 RP0,0x0000 ; game.c:1747      LDI16 RP0,0x0000
.org 0x3864
    LDI R1,0x00 ; game.c:1748      LDI R1,0
.org 0x3867
    ST [0x8157],R0 ; game.c:1749      ST [c_636F6D626F5F74696D65+0],R0
.org 0x386B
    LDI16 RP0,0x0000 ; game.c:1750      LDI16 RP0,0x0000
.org 0x386F
    LDI R1,0x00 ; game.c:1751      LDI R1,0
.org 0x3872
    ST [0x8152],R0 ; game.c:1752      ST [c_776561706F6E+0],R0
.org 0x3876
    LDI16 RP0,0x0000 ; game.c:1753      LDI16 RP0,0x0000
.org 0x387A
    LDI R1,0x00 ; game.c:1754      LDI R1,0
.org 0x387D
    ST [0x8153],R0 ; game.c:1755      ST [c_7261706964+0],R0
.org 0x3881
    LDI16 RP0,0x004B ; game.c:1756      LDI16 RP0,0x004B
.org 0x3885
    LDI R1,0x00 ; game.c:1757      LDI R1,0
.org 0x3888
    ST [0x814A],R0 ; game.c:1758      ST [c_696E76756C6E+0],R0
.org 0x388C
    LDI16 RP0,0x0003 ; game.c:1759      LDI16 RP0,0x0003
.org 0x3890
    LDI R1,0x00 ; game.c:1760      LDI R1,0
.org 0x3893
    PUSH16 RP0 ; game.c:1761      PUSH16 RP0
.org 0x3895
    CALL 0x116C ; game.c:1762      CALL c_6D757369635F736678
.org 0x3898
    ADJSP +2 ; game.c:1763      ADJSP +2
.org 0x389A
    LD R0,[0x8147] ; game.c:1765      LD R0,[c_6C69766573]
.org 0x389E
    LDI R1,0x00 ; game.c:1766      LDI R1,0
.org 0x38A1
    OR R0,R1 ; game.c:1767      OR R0,R1
.org 0x38A3
    LDI16 RP0,0x0000 ; game.c:1768      LDI16 RP0,0
.org 0x38A7
    BNE +2 ; game.c:1769      BNE +2
.org 0x38A9
    INC16 RP0 ; game.c:1770      INC16 RP0
.org 0x38AB
    OR R0,R1 ; game.c:1771      OR R0,R1
.org 0x38AD
    BEQ +53 ; game.c:1772      BEQ L_167
.org 0x38AF
    LD16 RP0,[0x8144] ; game.c:1774      LD16 RP0,[c_706C617965725F78]
.org 0x38B3
    PUSH16 RP0 ; game.c:1775      PUSH16 RP0
.org 0x38B5
    LDI16 RP0,0x00CE ; game.c:1776      LDI16 RP0,0x00CE
.org 0x38B9
    PUSH16 RP0 ; game.c:1777      PUSH16 RP0
.org 0x38BB
    LDI16 RP0,0x0001 ; game.c:1778      LDI16 RP0,0x0001
.org 0x38BF
    LDI R1,0x00 ; game.c:1779      LDI R1,0
.org 0x38C2
    PUSH16 RP0 ; game.c:1780      PUSH16 RP0
.org 0x38C4
    CALL 0x238E ; game.c:1781      CALL c_656666656374735F737061776E
.org 0x38C7
    ADJSP +6 ; game.c:1782      ADJSP +6
.org 0x38C9
    LDI16 RP0,0x0002 ; game.c:1783      LDI16 RP0,0x0002
.org 0x38CD
    LDI R1,0x00 ; game.c:1784      LDI R1,0
.org 0x38D0
    ST [0x8149],R0 ; game.c:1785      ST [c_6D6F6465+0],R0
.org 0x38D4
    LDI16 RP0,0x0004 ; game.c:1786      LDI16 RP0,0x0004
.org 0x38D8
    LDI R1,0x00 ; game.c:1787      LDI R1,0
.org 0x38DB
    PUSH16 RP0 ; game.c:1788      PUSH16 RP0
.org 0x38DD
    CALL 0x116C ; game.c:1789      CALL c_6D757369635F736678
.org 0x38E0
    ADJSP +2 ; game.c:1790      ADJSP +2
.org 0x38E2
    JR +35 ; game.c:1791      JR L_137
.org 0x38E4
    LDXI R0,[RP3+2] ; game.c:1803      LDXI R0,[RP3+2]
.org 0x38E7
    LDI R1,0x00 ; game.c:1804      LDI R1,0
.org 0x38EA
    MOV16 RP2,RP0 ; game.c:1805      MOV16 RP2,RP0
.org 0x38EC
    INC16 RP0 ; game.c:1806      INC16 RP0
.org 0x38EE
    LDI R1,0x00 ; game.c:1807      LDI R1,0
.org 0x38F1
    STXI [RP3+2],R0 ; game.c:1808      STXI [RP3+2],R0
.org 0x38F4
    MOV16 RP0,RP2 ; game.c:1809      MOV16 RP0,RP2
.org 0x38F6
    LDXI R0,[RP3+2] ; game.c:1811      LDXI R0,[RP3+2]
.org 0x38F9
    LDI R1,0x00 ; game.c:1812      LDI R1,0
.org 0x38FC
    LDI16 RP1,0x0008 ; game.c:1813      LDI16 RP1,0x0008
.org 0x3900
    CMP16 RP0,RP1 ; game.c:1814      CMP16 RP0,RP1
.org 0x3902
    BGE +3 ; game.c:1815      BGE +3
.org 0x3904
    JMP 0x3509 ; game.c:1816      JMP L_135
.org 0x3907
    LD R0,[0x8149] ; game.c:1820      LD R0,[c_6D6F6465]
.org 0x390B
    LDI R1,0x00 ; game.c:1821      LDI R1,0
.org 0x390E
    LDI16 RP1,0x0001 ; game.c:1822      LDI16 RP1,0x0001
.org 0x3912
    CMP16 RP0,RP1 ; game.c:1823      CMP16 RP0,RP1
.org 0x3914
    BNE +29 ; game.c:1824      BNE L_172
.org 0x3916
    LD R0,[0x8148] ; game.c:1826      LD R0,[c_72656D61696E696E67]
.org 0x391A
    LDI R1,0x00 ; game.c:1827      LDI R1,0
.org 0x391D
    OR R0,R1 ; game.c:1828      OR R0,R1
.org 0x391F
    LDI16 RP0,0x0000 ; game.c:1829      LDI16 RP0,0
.org 0x3923
    BNE +2 ; game.c:1830      BNE +2
.org 0x3925
    INC16 RP0 ; game.c:1831      INC16 RP0
.org 0x3927
    OR R0,R1 ; game.c:1832      OR R0,R1
.org 0x3929
    LDI16 RP0,0x0000 ; game.c:1833      LDI16 RP0,0
.org 0x392D
    BEQ +2 ; game.c:1834      BEQ +2
.org 0x392F
    INC16 RP0 ; game.c:1835      INC16 RP0
.org 0x3931
    JR +4 ; game.c:1836      JR L_173
.org 0x3933
    LDI16 RP0,0x0000 ; game.c:1838      LDI16 RP0,0
.org 0x3937
    OR R0,R1 ; game.c:1840      OR R0,R1
.org 0x3939
    BEQ +77 ; game.c:1841      BEQ L_170
.org 0x393B
    LD R0,[0x8158] ; game.c:1843      LD R0,[c_706572666563745F77617665]
.org 0x393F
    LDI R1,0x00 ; game.c:1844      LDI R1,0
.org 0x3942
    OR R0,R1 ; game.c:1845      OR R0,R1
.org 0x3944
    BEQ +44 ; game.c:1846      BEQ L_175
.org 0x3946
    LDI16 RP0,0x0064 ; game.c:1848      LDI16 RP0,0x0064
.org 0x394A
    PUSH16 RP0 ; game.c:1849      PUSH16 RP0
.org 0x394C
    LD R0,[0x8146] ; game.c:1850      LD R0,[c_6C6576656C]
.org 0x3950
    LDI R1,0x00 ; game.c:1851      LDI R1,0
.org 0x3953
    LDI16 RP1,0x000A ; game.c:1852      LDI16 RP1,0x000A
.org 0x3957
    CALL 0x4446 ; game.c:1853      CALL __mul
.org 0x395A
    MOV16 RP1,RP0 ; game.c:1854      MOV16 RP1,RP0
.org 0x395C
    POP16 RP0 ; game.c:1855      POP16 RP0
.org 0x395E
    ADD16 RP0,RP1 ; game.c:1856      ADD16 RP0,RP1
.org 0x3960
    PUSH16 RP0 ; game.c:1857      PUSH16 RP0
.org 0x3962
    CALL 0x29F1 ; game.c:1858      CALL c_73636F72655F616464
.org 0x3965
    ADJSP +2 ; game.c:1859      ADJSP +2
.org 0x3967
    LDI16 RP0,0x001E ; game.c:1860      LDI16 RP0,0x001E
.org 0x396B
    LDI R1,0x00 ; game.c:1861      LDI R1,0
.org 0x396E
    ST [0x8159],R0 ; game.c:1862      ST [c_626F6E75735F74696D65+0],R0
.org 0x3972
    LDI16 RP0,0x001E ; game.c:1865      LDI16 RP0,0x001E
.org 0x3976
    LDI R1,0x00 ; game.c:1866      LDI R1,0
.org 0x3979
    ST [0x8151],R0 ; game.c:1867      ST [c_7472616E736974696F6E+0],R0
.org 0x397D
    LDI16 RP0,0x0004 ; game.c:1868      LDI16 RP0,0x0004
.org 0x3981
    LDI R1,0x00 ; game.c:1869      LDI R1,0
.org 0x3984
    ST [0x8149],R0 ; game.c:1870      ST [c_6D6F6465+0],R0
.org 0x3988
    LDI16 RP0,0x0000 ; game.c:1874      LDI16 RP0,0
.org 0x398C
    LDI16 RP1,0x0012 ; game.c:1876      LDI16 RP1,18
.org 0x3990
    ADD16 RP3,RP1 ; game.c:1877      ADD16 RP3,RP1
.org 0x3992
    RET ; game.c:1878      RET
.org 0x3993
    LDI16 RP1,0x0008 ; game.c:1882      LDI16 RP1,8
.org 0x3997
    SUB16 RP3,RP1 ; game.c:1883      SUB16 RP3,RP1
.org 0x3999
    LDI16 RP1,0xA000 ; game.c:1884      LDI16 RP1,0xA000
.org 0x399D
    CMP16 RP3,RP1 ; game.c:1885      CMP16 RP3,RP1
.org 0x399F
    BHS +3 ; game.c:1886      BHS +3
.org 0x39A1
    JMP 0x4443 ; game.c:1887      JMP __frame_fault
.org 0x39A4
    LD16 RP0,[0x815A] ; game.c:1889      LD16 RP0,[g_rng_238]
.org 0x39A8
    PUSH16 RP0 ; game.c:1890      PUSH16 RP0
.org 0x39AA
    LD16 RP0,[0x815A] ; game.c:1891      LD16 RP0,[g_rng_238]
.org 0x39AE
    SHL R0 ; game.c:1892      SHL R0
.org 0x39B0
    RCL R1 ; game.c:1893      RCL R1
.org 0x39B2
    SHL R0 ; game.c:1894      SHL R0
.org 0x39B4
    RCL R1 ; game.c:1895      RCL R1
.org 0x39B6
    SHL R0 ; game.c:1896      SHL R0
.org 0x39B8
    RCL R1 ; game.c:1897      RCL R1
.org 0x39BA
    SHL R0 ; game.c:1898      SHL R0
.org 0x39BC
    RCL R1 ; game.c:1899      RCL R1
.org 0x39BE
    SHL R0 ; game.c:1900      SHL R0
.org 0x39C0
    RCL R1 ; game.c:1901      RCL R1
.org 0x39C2
    SHL R0 ; game.c:1902      SHL R0
.org 0x39C4
    RCL R1 ; game.c:1903      RCL R1
.org 0x39C6
    SHL R0 ; game.c:1904      SHL R0
.org 0x39C8
    RCL R1 ; game.c:1905      RCL R1
.org 0x39CA
    MOV16 RP1,RP0 ; game.c:1906      MOV16 RP1,RP0
.org 0x39CC
    POP16 RP0 ; game.c:1907      POP16 RP0
.org 0x39CE
    XOR R0,R2 ; game.c:1908      XOR R0,R2
.org 0x39D0
    XOR R1,R3 ; game.c:1909      XOR R1,R3
.org 0x39D2
    ST16 [0x815A],RP0 ; game.c:1910      ST16 [g_rng_238+0],RP0
.org 0x39D6
    LD16 RP0,[0x815A] ; game.c:1911      LD16 RP0,[g_rng_238]
.org 0x39DA
    PUSH16 RP0 ; game.c:1912      PUSH16 RP0
.org 0x39DC
    LD16 RP0,[0x815A] ; game.c:1913      LD16 RP0,[g_rng_238]
.org 0x39E0
    MOV R0,R1 ; game.c:1914      MOV R0,R1
.org 0x39E2
    LDI R1,0x00 ; game.c:1915      LDI R1,0
.org 0x39E5
    SHR R1 ; game.c:1916      SHR R1
.org 0x39E7
    RCR R0 ; game.c:1917      RCR R0
.org 0x39E9
    MOV16 RP1,RP0 ; game.c:1918      MOV16 RP1,RP0
.org 0x39EB
    POP16 RP0 ; game.c:1919      POP16 RP0
.org 0x39ED
    XOR R0,R2 ; game.c:1920      XOR R0,R2
.org 0x39EF
    XOR R1,R3 ; game.c:1921      XOR R1,R3
.org 0x39F1
    ST16 [0x815A],RP0 ; game.c:1922      ST16 [g_rng_238+0],RP0
.org 0x39F5
    LD16 RP0,[0x815A] ; game.c:1923      LD16 RP0,[g_rng_238]
.org 0x39F9
    PUSH16 RP0 ; game.c:1924      PUSH16 RP0
.org 0x39FB
    LD16 RP0,[0x815A] ; game.c:1925      LD16 RP0,[g_rng_238]
.org 0x39FF
    MOV R1,R0 ; game.c:1926      MOV R1,R0
.org 0x3A01
    LDI R0,0x00 ; game.c:1927      LDI R0,0
.org 0x3A04
    MOV16 RP1,RP0 ; game.c:1928      MOV16 RP1,RP0
.org 0x3A06
    POP16 RP0 ; game.c:1929      POP16 RP0
.org 0x3A08
    XOR R0,R2 ; game.c:1930      XOR R0,R2
.org 0x3A0A
    XOR R1,R3 ; game.c:1931      XOR R1,R3
.org 0x3A0C
    ST16 [0x815A],RP0 ; game.c:1932      ST16 [g_rng_238+0],RP0
.org 0x3A10
    LD16 RP0,[0x815A] ; game.c:1933      LD16 RP0,[g_rng_238]
.org 0x3A14
    JR +4 ; game.c:1934      JR L_178
.org 0x3A16
    LDI16 RP0,0x0000 ; game.c:1936      LDI16 RP0,0
.org 0x3A1A
    LDI16 RP1,0x0008 ; game.c:1938      LDI16 RP1,8
.org 0x3A1E
    ADD16 RP3,RP1 ; game.c:1939      ADD16 RP3,RP1
.org 0x3A20
    RET ; game.c:1940      RET
.org 0x3A21
    LDI16 RP1,0x000C ; game.c:1944      LDI16 RP1,12
.org 0x3A25
    SUB16 RP3,RP1 ; game.c:1945      SUB16 RP3,RP1
.org 0x3A27
    LDI16 RP1,0xA000 ; game.c:1946      LDI16 RP1,0xA000
.org 0x3A2B
    CMP16 RP3,RP1 ; game.c:1947      CMP16 RP3,RP1
.org 0x3A2D
    BHS +3 ; game.c:1948      BHS +3
.org 0x3A2F
    JMP 0x4443 ; game.c:1949      JMP __frame_fault
.org 0x3A32
    LDS16 RP0,[SP+12] ; game.c:1950      LDS16 RP0,[SP+12]
.org 0x3A35
    STXI16 [RP3+0],RP0 ; game.c:1951      STXI16 [RP3+0],RP0
.org 0x3A38
    LDS16 RP0,[SP+10] ; game.c:1952      LDS16 RP0,[SP+10]
.org 0x3A3B
    STXI16 [RP3+2],RP0 ; game.c:1953      STXI16 [RP3+2],RP0
.org 0x3A3E
    LDS16 RP0,[SP+8] ; game.c:1954      LDS16 RP0,[SP+8]
.org 0x3A41
    STXI16 [RP3+4],RP0 ; game.c:1955      STXI16 [RP3+4],RP0
.org 0x3A44
    LDS16 RP0,[SP+6] ; game.c:1956      LDS16 RP0,[SP+6]
.org 0x3A47
    STXI16 [RP3+6],RP0 ; game.c:1957      STXI16 [RP3+6],RP0
.org 0x3A4A
    LDS16 RP0,[SP+4] ; game.c:1958      LDS16 RP0,[SP+4]
.org 0x3A4D
    STXI16 [RP3+8],RP0 ; game.c:1959      STXI16 [RP3+8],RP0
.org 0x3A50
    LDS16 RP0,[SP+2] ; game.c:1960      LDS16 RP0,[SP+2]
.org 0x3A53
    STXI16 [RP3+10],RP0 ; game.c:1961      STXI16 [RP3+10],RP0
.org 0x3A56
    LDXI16 RP0,[RP3+0] ; game.c:1964      LDXI16 RP0,[RP3+0]
.org 0x3A59
    PUSH16 RP0 ; game.c:1965      PUSH16 RP0
.org 0x3A5B
    LDXI16 RP0,[RP3+4] ; game.c:1966      LDXI16 RP0,[RP3+4]
.org 0x3A5E
    LDXI16 RP1,[RP3+8] ; game.c:1967      LDXI16 RP1,[RP3+8]
.org 0x3A61
    ADD16 RP0,RP1 ; game.c:1968      ADD16 RP0,RP1
.org 0x3A63
    MOV16 RP1,RP0 ; game.c:1969      MOV16 RP1,RP0
.org 0x3A65
    POP16 RP0 ; game.c:1970      POP16 RP0
.org 0x3A67
    CMP16 RP0,RP1 ; game.c:1971      CMP16 RP0,RP1
.org 0x3A69
    BGE +36 ; game.c:1972      BGE L_188
.org 0x3A6B
    LDXI16 RP0,[RP3+0] ; game.c:1974      LDXI16 RP0,[RP3+0]
.org 0x3A6E
    LDI16 RP1,0x0008 ; game.c:1975      LDI16 RP1,0x0008
.org 0x3A72
    ADD16 RP0,RP1 ; game.c:1976      ADD16 RP0,RP1
.org 0x3A74
    LDXI16 RP1,[RP3+4] ; game.c:1977      LDXI16 RP1,[RP3+4]
.org 0x3A77
    CMP16 RP0,RP1 ; game.c:1978      CMP16 RP0,RP1
.org 0x3A79
    LDI16 RP0,0x0001 ; game.c:1979      LDI16 RP0,1
.org 0x3A7D
    BGT +4 ; game.c:1980      BGT +4
.org 0x3A7F
    LDI16 RP0,0x0000 ; game.c:1981      LDI16 RP0,0
.org 0x3A83
    OR R0,R1 ; game.c:1982      OR R0,R1
.org 0x3A85
    LDI16 RP0,0x0000 ; game.c:1983      LDI16 RP0,0
.org 0x3A89
    BEQ +2 ; game.c:1984      BEQ +2
.org 0x3A8B
    INC16 RP0 ; game.c:1985      INC16 RP0
.org 0x3A8D
    JR +4 ; game.c:1986      JR L_189
.org 0x3A8F
    LDI16 RP0,0x0000 ; game.c:1988      LDI16 RP0,0
.org 0x3A93
    OR R0,R1 ; game.c:1990      OR R0,R1
.org 0x3A95
    BEQ +41 ; game.c:1991      BEQ L_186
.org 0x3A97
    LDXI16 RP0,[RP3+2] ; game.c:1993      LDXI16 RP0,[RP3+2]
.org 0x3A9A
    PUSH16 RP0 ; game.c:1994      PUSH16 RP0
.org 0x3A9C
    LDXI16 RP0,[RP3+6] ; game.c:1995      LDXI16 RP0,[RP3+6]
.org 0x3A9F
    LDXI16 RP1,[RP3+10] ; game.c:1996      LDXI16 RP1,[RP3+10]
.org 0x3AA2
    ADD16 RP0,RP1 ; game.c:1997      ADD16 RP0,RP1
.org 0x3AA4
    MOV16 RP1,RP0 ; game.c:1998      MOV16 RP1,RP0
.org 0x3AA6
    POP16 RP0 ; game.c:1999      POP16 RP0
.org 0x3AA8
    CMP16 RP0,RP1 ; game.c:2000      CMP16 RP0,RP1
.org 0x3AAA
    LDI16 RP0,0x0001 ; game.c:2001      LDI16 RP0,1
.org 0x3AAE
    BLT +4 ; game.c:2002      BLT +4
.org 0x3AB0
    LDI16 RP0,0x0000 ; game.c:2003      LDI16 RP0,0
.org 0x3AB4
    OR R0,R1 ; game.c:2004      OR R0,R1
.org 0x3AB6
    LDI16 RP0,0x0000 ; game.c:2005      LDI16 RP0,0
.org 0x3ABA
    BEQ +2 ; game.c:2006      BEQ +2
.org 0x3ABC
    INC16 RP0 ; game.c:2007      INC16 RP0
.org 0x3ABE
    JR +4 ; game.c:2008      JR L_187
.org 0x3AC0
    LDI16 RP0,0x0000 ; game.c:2010      LDI16 RP0,0
.org 0x3AC4
    OR R0,R1 ; game.c:2012      OR R0,R1
.org 0x3AC6
    BEQ +36 ; game.c:2013      BEQ L_184
.org 0x3AC8
    LDXI16 RP0,[RP3+2] ; game.c:2015      LDXI16 RP0,[RP3+2]
.org 0x3ACB
    LDI16 RP1,0x0008 ; game.c:2016      LDI16 RP1,0x0008
.org 0x3ACF
    ADD16 RP0,RP1 ; game.c:2017      ADD16 RP0,RP1
.org 0x3AD1
    LDXI16 RP1,[RP3+6] ; game.c:2018      LDXI16 RP1,[RP3+6]
.org 0x3AD4
    CMP16 RP0,RP1 ; game.c:2019      CMP16 RP0,RP1
.org 0x3AD6
    LDI16 RP0,0x0001 ; game.c:2020      LDI16 RP0,1
.org 0x3ADA
    BGT +4 ; game.c:2021      BGT +4
.org 0x3ADC
    LDI16 RP0,0x0000 ; game.c:2022      LDI16 RP0,0
.org 0x3AE0
    OR R0,R1 ; game.c:2023      OR R0,R1
.org 0x3AE2
    LDI16 RP0,0x0000 ; game.c:2024      LDI16 RP0,0
.org 0x3AE6
    BEQ +2 ; game.c:2025      BEQ +2
.org 0x3AE8
    INC16 RP0 ; game.c:2026      INC16 RP0
.org 0x3AEA
    JR +4 ; game.c:2027      JR L_185
.org 0x3AEC
    LDI16 RP0,0x0000 ; game.c:2029      LDI16 RP0,0
.org 0x3AF0
    LDI R1,0x00 ; game.c:2031      LDI R1,0
.org 0x3AF3
    JR +4 ; game.c:2032      JR L_181
.org 0x3AF5
    LDI16 RP0,0x0000 ; game.c:2034      LDI16 RP0,0
.org 0x3AF9
    LDI16 RP1,0x000C ; game.c:2036      LDI16 RP1,12
.org 0x3AFD
    ADD16 RP3,RP1 ; game.c:2037      ADD16 RP3,RP1
.org 0x3AFF
    RET ; game.c:2038      RET
.org 0x3B00
    LDI16 RP1,0x0008 ; game.c:2042      LDI16 RP1,8
.org 0x3B04
    SUB16 RP3,RP1 ; game.c:2043      SUB16 RP3,RP1
.org 0x3B06
    LDI16 RP1,0xA000 ; game.c:2044      LDI16 RP1,0xA000
.org 0x3B0A
    CMP16 RP3,RP1 ; game.c:2045      CMP16 RP3,RP1
.org 0x3B0C
    BHS +3 ; game.c:2046      BHS +3
.org 0x3B0E
    JMP 0x4443 ; game.c:2047      JMP __frame_fault
.org 0x3B11
    LDI16 RP0,0x0000 ; game.c:2051      LDI16 RP0,0x0000
.org 0x3B15
    LDI R1,0x00 ; game.c:2052      LDI R1,0
.org 0x3B18
    STXI [RP3+1],R0 ; game.c:2053      STXI [RP3+1],R0
.org 0x3B1B
    LD R0,[0x814B] ; game.c:2058      LD R0,[c_666972655F6364]
.org 0x3B1F
    LDI R1,0x00 ; game.c:2059      LDI R1,0
.org 0x3B22
    OR R0,R1 ; game.c:2060      OR R0,R1
.org 0x3B24
    BEQ +7 ; game.c:2061      BEQ L_197
.org 0x3B26
    LDI16 RP0,0x0000 ; game.c:2063      LDI16 RP0,0
.org 0x3B2A
    JMP 0x3D73 ; game.c:2064      JMP L_190
.org 0x3B2D
    LD R0,[0x8152] ; game.c:2067      LD R0,[c_776561706F6E]
.org 0x3B31
    LDI R1,0x00 ; game.c:2068      LDI R1,0
.org 0x3B34
    INC16 RP0 ; game.c:2069      INC16 RP0
.org 0x3B36
    LDI R1,0x00 ; game.c:2070      LDI R1,0
.org 0x3B39
    STXI [RP3+2],R0 ; game.c:2071      STXI [RP3+2],R0
.org 0x3B3C
    LDI16 RP0,0x0000 ; game.c:2073      LDI16 RP0,0x0000
.org 0x3B40
    LDI R1,0x00 ; game.c:2074      LDI R1,0
.org 0x3B43
    STXI [RP3+0],R0 ; game.c:2075      STXI [RP3+0],R0
.org 0x3B46
    JR +88 ; game.c:2076      JR L_203
.org 0x3B48
    LDI16 RP0,0x80CC ; game.c:2078      LDI16 RP0,c_73686F7473
.org 0x3B4C
    LDXI R2,[RP3+0] ; game.c:2079      LDXI R2,[RP3+0]
.org 0x3B4F
    LDI R3,0x00 ; game.c:2080      LDI R3,0
.org 0x3B52
    PUSH16 RP0 ; game.c:2081      PUSH16 RP0
.org 0x3B54
    MOV16 RP0,RP1 ; game.c:2082      MOV16 RP0,RP1
.org 0x3B56
    LDI16 RP1,0x0006 ; game.c:2083      LDI16 RP1,6
.org 0x3B5A
    CALL 0x4446 ; game.c:2084      CALL __mul
.org 0x3B5D
    MOV16 RP1,RP0 ; game.c:2085      MOV16 RP1,RP0
.org 0x3B5F
    POP16 RP0 ; game.c:2086      POP16 RP0
.org 0x3B61
    ADD16 RP0,RP1 ; game.c:2087      ADD16 RP0,RP1
.org 0x3B63
    LDI16 RP1,0x0004 ; game.c:2088      LDI16 RP1,4
.org 0x3B67
    ADD16 RP0,RP1 ; game.c:2089      ADD16 RP0,RP1
.org 0x3B69
    LDX R0,[RP0] ; game.c:2090      LDX R0,[RP0]
.org 0x3B6B
    LDI R1,0x00 ; game.c:2091      LDI R1,0
.org 0x3B6E
    OR R0,R1 ; game.c:2092      OR R0,R1
.org 0x3B70
    LDI16 RP0,0x0000 ; game.c:2093      LDI16 RP0,0
.org 0x3B74
    BNE +2 ; game.c:2094      BNE +2
.org 0x3B76
    INC16 RP0 ; game.c:2095      INC16 RP0
.org 0x3B78
    OR R0,R1 ; game.c:2096      OR R0,R1
.org 0x3B7A
    BEQ +18 ; game.c:2097      BEQ L_204
.org 0x3B7C
    LDXI R0,[RP3+1] ; game.c:2099      LDXI R0,[RP3+1]
.org 0x3B7F
    LDI R1,0x00 ; game.c:2100      LDI R1,0
.org 0x3B82
    MOV16 RP2,RP0 ; game.c:2101      MOV16 RP2,RP0
.org 0x3B84
    INC16 RP0 ; game.c:2102      INC16 RP0
.org 0x3B86
    LDI R1,0x00 ; game.c:2103      LDI R1,0
.org 0x3B89
    STXI [RP3+1],R0 ; game.c:2104      STXI [RP3+1],R0
.org 0x3B8C
    MOV16 RP0,RP2 ; game.c:2105      MOV16 RP0,RP2
.org 0x3B8E
    LDXI R0,[RP3+0] ; game.c:2108      LDXI R0,[RP3+0]
.org 0x3B91
    LDI R1,0x00 ; game.c:2109      LDI R1,0
.org 0x3B94
    MOV16 RP2,RP0 ; game.c:2110      MOV16 RP2,RP0
.org 0x3B96
    INC16 RP0 ; game.c:2111      INC16 RP0
.org 0x3B98
    LDI R1,0x00 ; game.c:2112      LDI R1,0
.org 0x3B9B
    STXI [RP3+0],R0 ; game.c:2113      STXI [RP3+0],R0
.org 0x3B9E
    MOV16 RP0,RP2 ; game.c:2114      MOV16 RP0,RP2
.org 0x3BA0
    LDXI R0,[RP3+0] ; game.c:2116      LDXI R0,[RP3+0]
.org 0x3BA3
    LDI R1,0x00 ; game.c:2117      LDI R1,0
.org 0x3BA6
    LDI16 RP1,0x000C ; game.c:2118      LDI16 RP1,0x000C
.org 0x3BAA
    CMP16 RP0,RP1 ; game.c:2119      CMP16 RP0,RP1
.org 0x3BAC
    BLT -102 ; game.c:2120      BLT L_200
.org 0x3BAE
    LDXI R0,[RP3+1] ; game.c:2125      LDXI R0,[RP3+1]
.org 0x3BB1
    LDI R1,0x00 ; game.c:2126      LDI R1,0
.org 0x3BB4
    LDXI R2,[RP3+2] ; game.c:2127      LDXI R2,[RP3+2]
.org 0x3BB7
    LDI R3,0x00 ; game.c:2128      LDI R3,0
.org 0x3BBA
    CMP16 RP0,RP1 ; game.c:2129      CMP16 RP0,RP1
.org 0x3BBC
    BGE +7 ; game.c:2130      BGE L_206
.org 0x3BBE
    LDI16 RP0,0x0000 ; game.c:2132      LDI16 RP0,0
.org 0x3BC2
    JMP 0x3D73 ; game.c:2133      JMP L_190
.org 0x3BC5
    LDI16 RP0,0x0000 ; game.c:2136      LDI16 RP0,0x0000
.org 0x3BC9
    LDI R1,0x00 ; game.c:2137      LDI R1,0
.org 0x3BCC
    STXI [RP3+1],R0 ; game.c:2138      STXI [RP3+1],R0
.org 0x3BCF
    LDI16 RP0,0x0000 ; game.c:2140      LDI16 RP0,0x0000
.org 0x3BD3
    LDI R1,0x00 ; game.c:2141      LDI R1,0
.org 0x3BD6
    STXI [RP3+0],R0 ; game.c:2142      STXI [RP3+0],R0
.org 0x3BD9
    JMP 0x3D08 ; game.c:2143      JMP L_212
.org 0x3BDC
    LDI16 RP0,0x80CC ; game.c:2145      LDI16 RP0,c_73686F7473
.org 0x3BE0
    LDXI R2,[RP3+0] ; game.c:2146      LDXI R2,[RP3+0]
.org 0x3BE3
    LDI R3,0x00 ; game.c:2147      LDI R3,0
.org 0x3BE6
    PUSH16 RP0 ; game.c:2148      PUSH16 RP0
.org 0x3BE8
    MOV16 RP0,RP1 ; game.c:2149      MOV16 RP0,RP1
.org 0x3BEA
    LDI16 RP1,0x0006 ; game.c:2150      LDI16 RP1,6
.org 0x3BEE
    CALL 0x4446 ; game.c:2151      CALL __mul
.org 0x3BF1
    MOV16 RP1,RP0 ; game.c:2152      MOV16 RP1,RP0
.org 0x3BF3
    POP16 RP0 ; game.c:2153      POP16 RP0
.org 0x3BF5
    ADD16 RP0,RP1 ; game.c:2154      ADD16 RP0,RP1
.org 0x3BF7
    LDI16 RP1,0x0004 ; game.c:2155      LDI16 RP1,4
.org 0x3BFB
    ADD16 RP0,RP1 ; game.c:2156      ADD16 RP0,RP1
.org 0x3BFD
    LDX R0,[RP0] ; game.c:2157      LDX R0,[RP0]
.org 0x3BFF
    LDI R1,0x00 ; game.c:2158      LDI R1,0
.org 0x3C02
    OR R0,R1 ; game.c:2159      OR R0,R1
.org 0x3C04
    LDI16 RP0,0x0000 ; game.c:2160      LDI16 RP0,0
.org 0x3C08
    BNE +2 ; game.c:2161      BNE +2
.org 0x3C0A
    INC16 RP0 ; game.c:2162      INC16 RP0
.org 0x3C0C
    OR R0,R1 ; game.c:2163      OR R0,R1
.org 0x3C0E
    BNE +3 ; game.c:2164      BNE +3
.org 0x3C10
    JMP 0x3CF6 ; game.c:2165      JMP L_213
.org 0x3C13
    LDI16 RP0,0x0005 ; game.c:2167      LDI16 RP0,0x0005
.org 0x3C17
    STXI16 [RP3+3],RP0 ; game.c:2168      STXI16 [RP3+3],RP0
.org 0x3C1A
    LD R0,[0x8152] ; game.c:2170      LD R0,[c_776561706F6E]
.org 0x3C1E
    LDI R1,0x00 ; game.c:2171      LDI R1,0
.org 0x3C21
    LDI16 RP1,0x0001 ; game.c:2172      LDI16 RP1,0x0001
.org 0x3C25
    CMP16 RP0,RP1 ; game.c:2173      CMP16 RP0,RP1
.org 0x3C27
    BNE +23 ; game.c:2174      BNE L_216
.org 0x3C29
    LDXI R0,[RP3+1] ; game.c:2176      LDXI R0,[RP3+1]
.org 0x3C2C
    LDI R1,0x00 ; game.c:2177      LDI R1,0
.org 0x3C2F
    OR R0,R1 ; game.c:2178      OR R0,R1
.org 0x3C31
    BEQ +6 ; game.c:2179      BEQ L_218
.org 0x3C33
    LDI16 RP0,0x000A ; game.c:2181      LDI16 RP0,0x000A
.org 0x3C37
    JR +4 ; game.c:2182      JR L_219
.org 0x3C39
    LDI16 RP0,0x0000 ; game.c:2184      LDI16 RP0,0x0000
.org 0x3C3D
    STXI16 [RP3+3],RP0 ; game.c:2186      STXI16 [RP3+3],RP0
.org 0x3C40
    LD R0,[0x8152] ; game.c:2189      LD R0,[c_776561706F6E]
.org 0x3C44
    LDI R1,0x00 ; game.c:2190      LDI R1,0
.org 0x3C47
    LDI16 RP1,0x0002 ; game.c:2191      LDI16 RP1,0x0002
.org 0x3C4B
    CMP16 RP0,RP1 ; game.c:2192      CMP16 RP0,RP1
.org 0x3C4D
    BNE +18 ; game.c:2193      BNE L_220
.org 0x3C4F
    LDXI R0,[RP3+1] ; game.c:2195      LDXI R0,[RP3+1]
.org 0x3C52
    LDI R1,0x00 ; game.c:2196      LDI R1,0
.org 0x3C55
    LDI16 RP1,0x0006 ; game.c:2197      LDI16 RP1,0x0006
.org 0x3C59
    CALL 0x4446 ; game.c:2198      CALL __mul
.org 0x3C5C
    DEC16 RP0 ; game.c:2199      DEC16 RP0
.org 0x3C5E
    STXI16 [RP3+3],RP0 ; game.c:2200      STXI16 [RP3+3],RP0
.org 0x3C61
    LDI16 RP0,0x80CC ; game.c:2203      LDI16 RP0,c_73686F7473
.org 0x3C65
    LDXI R2,[RP3+0] ; game.c:2204      LDXI R2,[RP3+0]
.org 0x3C68
    LDI R3,0x00 ; game.c:2205      LDI R3,0
.org 0x3C6B
    PUSH16 RP0 ; game.c:2206      PUSH16 RP0
.org 0x3C6D
    MOV16 RP0,RP1 ; game.c:2207      MOV16 RP0,RP1
.org 0x3C6F
    LDI16 RP1,0x0006 ; game.c:2208      LDI16 RP1,6
.org 0x3C73
    CALL 0x4446 ; game.c:2209      CALL __mul
.org 0x3C76
    MOV16 RP1,RP0 ; game.c:2210      MOV16 RP1,RP0
.org 0x3C78
    POP16 RP0 ; game.c:2211      POP16 RP0
.org 0x3C7A
    ADD16 RP0,RP1 ; game.c:2212      ADD16 RP0,RP1
.org 0x3C7C
    LDI16 RP1,0x0004 ; game.c:2213      LDI16 RP1,4
.org 0x3C80
    ADD16 RP0,RP1 ; game.c:2214      ADD16 RP0,RP1
.org 0x3C82
    PUSH16 RP0 ; game.c:2215      PUSH16 RP0
.org 0x3C84
    LDI16 RP0,0x0001 ; game.c:2216      LDI16 RP0,0x0001
.org 0x3C88
    LDI R1,0x00 ; game.c:2217      LDI R1,0
.org 0x3C8B
    POP16 RP1 ; game.c:2218      POP16 RP1
.org 0x3C8D
    STX [RP1],R0 ; game.c:2219      STX [RP1],R0
.org 0x3C8F
    LDI16 RP0,0x80CC ; game.c:2220      LDI16 RP0,c_73686F7473
.org 0x3C93
    LDXI R2,[RP3+0] ; game.c:2221      LDXI R2,[RP3+0]
.org 0x3C96
    LDI R3,0x00 ; game.c:2222      LDI R3,0
.org 0x3C99
    PUSH16 RP0 ; game.c:2223      PUSH16 RP0
.org 0x3C9B
    MOV16 RP0,RP1 ; game.c:2224      MOV16 RP0,RP1
.org 0x3C9D
    LDI16 RP1,0x0006 ; game.c:2225      LDI16 RP1,6
.org 0x3CA1
    CALL 0x4446 ; game.c:2226      CALL __mul
.org 0x3CA4
    MOV16 RP1,RP0 ; game.c:2227      MOV16 RP1,RP0
.org 0x3CA6
    POP16 RP0 ; game.c:2228      POP16 RP0
.org 0x3CA8
    ADD16 RP0,RP1 ; game.c:2229      ADD16 RP0,RP1
.org 0x3CAA
    PUSH16 RP0 ; game.c:2230      PUSH16 RP0
.org 0x3CAC
    LD16 RP0,[0x8144] ; game.c:2231      LD16 RP0,[c_706C617965725F78]
.org 0x3CB0
    LDXI16 RP1,[RP3+3] ; game.c:2232      LDXI16 RP1,[RP3+3]
.org 0x3CB3
    ADD16 RP0,RP1 ; game.c:2233      ADD16 RP0,RP1
.org 0x3CB5
    POP16 RP1 ; game.c:2234      POP16 RP1
.org 0x3CB7
    STX16 [RP1],RP0 ; game.c:2235      STX16 [RP1],RP0
.org 0x3CB9
    LDI16 RP0,0x80CC ; game.c:2236      LDI16 RP0,c_73686F7473
.org 0x3CBD
    LDXI R2,[RP3+0] ; game.c:2237      LDXI R2,[RP3+0]
.org 0x3CC0
    LDI R3,0x00 ; game.c:2238      LDI R3,0
.org 0x3CC3
    PUSH16 RP0 ; game.c:2239      PUSH16 RP0
.org 0x3CC5
    MOV16 RP0,RP1 ; game.c:2240      MOV16 RP0,RP1
.org 0x3CC7
    LDI16 RP1,0x0006 ; game.c:2241      LDI16 RP1,6
.org 0x3CCB
    CALL 0x4446 ; game.c:2242      CALL __mul
.org 0x3CCE
    MOV16 RP1,RP0 ; game.c:2243      MOV16 RP1,RP0
.org 0x3CD0
    POP16 RP0 ; game.c:2244      POP16 RP0
.org 0x3CD2
    ADD16 RP0,RP1 ; game.c:2245      ADD16 RP0,RP1
.org 0x3CD4
    LDI16 RP1,0x0002 ; game.c:2246      LDI16 RP1,2
.org 0x3CD8
    ADD16 RP0,RP1 ; game.c:2247      ADD16 RP0,RP1
.org 0x3CDA
    PUSH16 RP0 ; game.c:2248      PUSH16 RP0
.org 0x3CDC
    LDI16 RP0,0x00C9 ; game.c:2249      LDI16 RP0,0x00C9
.org 0x3CE0
    POP16 RP1 ; game.c:2250      POP16 RP1
.org 0x3CE2
    STX16 [RP1],RP0 ; game.c:2251      STX16 [RP1],RP0
.org 0x3CE4
    LDXI R0,[RP3+1] ; game.c:2252      LDXI R0,[RP3+1]
.org 0x3CE7
    LDI R1,0x00 ; game.c:2253      LDI R1,0
.org 0x3CEA
    MOV16 RP2,RP0 ; game.c:2254      MOV16 RP2,RP0
.org 0x3CEC
    INC16 RP0 ; game.c:2255      INC16 RP0
.org 0x3CEE
    LDI R1,0x00 ; game.c:2256      LDI R1,0
.org 0x3CF1
    STXI [RP3+1],R0 ; game.c:2257      STXI [RP3+1],R0
.org 0x3CF4
    MOV16 RP0,RP2 ; game.c:2258      MOV16 RP0,RP2
.org 0x3CF6
    LDXI R0,[RP3+0] ; game.c:2263      LDXI R0,[RP3+0]
.org 0x3CF9
    LDI R1,0x00 ; game.c:2264      LDI R1,0
.org 0x3CFC
    MOV16 RP2,RP0 ; game.c:2265      MOV16 RP2,RP0
.org 0x3CFE
    INC16 RP0 ; game.c:2266      INC16 RP0
.org 0x3D00
    LDI R1,0x00 ; game.c:2267      LDI R1,0
.org 0x3D03
    STXI [RP3+0],R0 ; game.c:2268      STXI [RP3+0],R0
.org 0x3D06
    MOV16 RP0,RP2 ; game.c:2269      MOV16 RP0,RP2
.org 0x3D08
    LDXI R0,[RP3+0] ; game.c:2271      LDXI R0,[RP3+0]
.org 0x3D0B
    LDI R1,0x00 ; game.c:2272      LDI R1,0
.org 0x3D0E
    LDI16 RP1,0x000C ; game.c:2273      LDI16 RP1,0x000C
.org 0x3D12
    CMP16 RP0,RP1 ; game.c:2274      CMP16 RP0,RP1
.org 0x3D14
    BGE +36 ; game.c:2275      BGE L_222
.org 0x3D16
    LDXI R0,[RP3+1] ; game.c:2277      LDXI R0,[RP3+1]
.org 0x3D19
    LDI R1,0x00 ; game.c:2278      LDI R1,0
.org 0x3D1C
    LDXI R2,[RP3+2] ; game.c:2279      LDXI R2,[RP3+2]
.org 0x3D1F
    LDI R3,0x00 ; game.c:2280      LDI R3,0
.org 0x3D22
    CMP16 RP0,RP1 ; game.c:2281      CMP16 RP0,RP1
.org 0x3D24
    LDI16 RP0,0x0001 ; game.c:2282      LDI16 RP0,1
.org 0x3D28
    BLT +4 ; game.c:2283      BLT +4
.org 0x3D2A
    LDI16 RP0,0x0000 ; game.c:2284      LDI16 RP0,0
.org 0x3D2E
    OR R0,R1 ; game.c:2285      OR R0,R1
.org 0x3D30
    LDI16 RP0,0x0000 ; game.c:2286      LDI16 RP0,0
.org 0x3D34
    BEQ +2 ; game.c:2287      BEQ +2
.org 0x3D36
    INC16 RP0 ; game.c:2288      INC16 RP0
.org 0x3D38
    JR +4 ; game.c:2289      JR L_223
.org 0x3D3A
    LDI16 RP0,0x0000 ; game.c:2291      LDI16 RP0,0
.org 0x3D3E
    OR R0,R1 ; game.c:2293      OR R0,R1
.org 0x3D40
    BEQ +3 ; game.c:2294      BEQ +3
.org 0x3D42
    JMP 0x3BDC ; game.c:2295      JMP L_209
.org 0x3D45
    LD R0,[0x8153] ; game.c:2299      LD R0,[c_7261706964]
.org 0x3D49
    LDI R1,0x00 ; game.c:2300      LDI R1,0
.org 0x3D4C
    OR R0,R1 ; game.c:2301      OR R0,R1
.org 0x3D4E
    BEQ +6 ; game.c:2302      BEQ L_224
.org 0x3D50
    LDI16 RP0,0x0005 ; game.c:2304      LDI16 RP0,0x0005
.org 0x3D54
    JR +4 ; game.c:2305      JR L_225
.org 0x3D56
    LDI16 RP0,0x000A ; game.c:2307      LDI16 RP0,0x000A
.org 0x3D5A
    LDI R1,0x00 ; game.c:2309      LDI R1,0
.org 0x3D5D
    ST [0x814B],R0 ; game.c:2310      ST [c_666972655F6364+0],R0
.org 0x3D61
    LDI16 RP0,0x0001 ; game.c:2311      LDI16 RP0,0x0001
.org 0x3D65
    LDI R1,0x00 ; game.c:2312      LDI R1,0
.org 0x3D68
    PUSH16 RP0 ; game.c:2313      PUSH16 RP0
.org 0x3D6A
    CALL 0x116C ; game.c:2314      CALL c_6D757369635F736678
.org 0x3D6D
    ADJSP +2 ; game.c:2315      ADJSP +2
.org 0x3D6F
    LDI16 RP0,0x0000 ; game.c:2317      LDI16 RP0,0
.org 0x3D73
    LDI16 RP1,0x0008 ; game.c:2319      LDI16 RP1,8
.org 0x3D77
    ADD16 RP3,RP1 ; game.c:2320      ADD16 RP3,RP1
.org 0x3D79
    RET ; game.c:2321      RET
.org 0x3D7A
    LDI16 RP1,0x0008 ; game.c:2325      LDI16 RP1,8
.org 0x3D7E
    SUB16 RP3,RP1 ; game.c:2326      SUB16 RP3,RP1
.org 0x3D80
    LDI16 RP1,0xA000 ; game.c:2327      LDI16 RP1,0xA000
.org 0x3D84
    CMP16 RP3,RP1 ; game.c:2328      CMP16 RP3,RP1
.org 0x3D86
    BHS +3 ; game.c:2329      BHS +3
.org 0x3D88
    JMP 0x4443 ; game.c:2330      JMP __frame_fault
.org 0x3D8B
    LDS16 RP0,[SP+4] ; game.c:2331      LDS16 RP0,[SP+4]
.org 0x3D8E
    STXI16 [RP3+0],RP0 ; game.c:2332      STXI16 [RP3+0],RP0
.org 0x3D91
    LDS16 RP0,[SP+2] ; game.c:2333      LDS16 RP0,[SP+2]
.org 0x3D94
    STXI16 [RP3+2],RP0 ; game.c:2334      STXI16 [RP3+2],RP0
.org 0x3D97
    CALL 0x3993 ; game.c:2339      CALL c_72616E643136
.org 0x3D9A
    ANDI R0,0x07 ; game.c:2340      ANDI R0,7
.org 0x3D9D
    LDI R1,0x00 ; game.c:2341      LDI R1,0
.org 0x3DA0
    OR R0,R1 ; game.c:2342      OR R0,R1
.org 0x3DA2
    BEQ +7 ; game.c:2343      BEQ L_231
.org 0x3DA4
    LDI16 RP0,0x0000 ; game.c:2345      LDI16 RP0,0
.org 0x3DA8
    JMP 0x3EE6 ; game.c:2346      JMP L_226
.org 0x3DAB
    LDI16 RP0,0x0002 ; game.c:2349      LDI16 RP0,0x0002
.org 0x3DAF
    PUSH16 RP0 ; game.c:2350      PUSH16 RP0
.org 0x3DB1
    CALL 0x3993 ; game.c:2351      CALL c_72616E643136
.org 0x3DB4
    LDI16 RP1,0x0005 ; game.c:2352      LDI16 RP1,0x0005
.org 0x3DB8
    CALL 0x4480 ; game.c:2353      CALL __udiv
.org 0x3DBB
    MOV16 RP0,RP2 ; game.c:2354      MOV16 RP0,RP2
.org 0x3DBD
    MOV16 RP1,RP0 ; game.c:2355      MOV16 RP1,RP0
.org 0x3DBF
    POP16 RP0 ; game.c:2356      POP16 RP0
.org 0x3DC1
    ADD16 RP0,RP1 ; game.c:2357      ADD16 RP0,RP1
.org 0x3DC3
    LDI R1,0x00 ; game.c:2358      LDI R1,0
.org 0x3DC6
    STXI [RP3+5],R0 ; game.c:2359      STXI [RP3+5],R0
.org 0x3DC9
    LDI16 RP0,0x0000 ; game.c:2361      LDI16 RP0,0x0000
.org 0x3DCD
    LDI R1,0x00 ; game.c:2362      LDI R1,0
.org 0x3DD0
    STXI [RP3+4],R0 ; game.c:2363      STXI [RP3+4],R0
.org 0x3DD3
    JMP 0x3ED1 ; game.c:2364      JMP L_237
.org 0x3DD6
    LDI16 RP0,0x8114 ; game.c:2366      LDI16 RP0,c_64726F7073
.org 0x3DDA
    LDXI R2,[RP3+4] ; game.c:2367      LDXI R2,[RP3+4]
.org 0x3DDD
    LDI R3,0x00 ; game.c:2368      LDI R3,0
.org 0x3DE0
    PUSH16 RP0 ; game.c:2369      PUSH16 RP0
.org 0x3DE2
    MOV16 RP0,RP1 ; game.c:2370      MOV16 RP0,RP1
.org 0x3DE4
    LDI16 RP1,0x0006 ; game.c:2371      LDI16 RP1,6
.org 0x3DE8
    CALL 0x4446 ; game.c:2372      CALL __mul
.org 0x3DEB
    MOV16 RP1,RP0 ; game.c:2373      MOV16 RP1,RP0
.org 0x3DED
    POP16 RP0 ; game.c:2374      POP16 RP0
.org 0x3DEF
    ADD16 RP0,RP1 ; game.c:2375      ADD16 RP0,RP1
.org 0x3DF1
    LDI16 RP1,0x0004 ; game.c:2376      LDI16 RP1,4
.org 0x3DF5
    ADD16 RP0,RP1 ; game.c:2377      ADD16 RP0,RP1
.org 0x3DF7
    LDX R0,[RP0] ; game.c:2378      LDX R0,[RP0]
.org 0x3DF9
    LDI R1,0x00 ; game.c:2379      LDI R1,0
.org 0x3DFC
    OR R0,R1 ; game.c:2380      OR R0,R1
.org 0x3DFE
    LDI16 RP0,0x0000 ; game.c:2381      LDI16 RP0,0
.org 0x3E02
    BNE +2 ; game.c:2382      BNE +2
.org 0x3E04
    INC16 RP0 ; game.c:2383      INC16 RP0
.org 0x3E06
    OR R0,R1 ; game.c:2384      OR R0,R1
.org 0x3E08
    BNE +3 ; game.c:2385      BNE +3
.org 0x3E0A
    JMP 0x3EBF ; game.c:2386      JMP L_238
.org 0x3E0D
    LDI16 RP0,0x8114 ; game.c:2388      LDI16 RP0,c_64726F7073
.org 0x3E11
    LDXI R2,[RP3+4] ; game.c:2389      LDXI R2,[RP3+4]
.org 0x3E14
    LDI R3,0x00 ; game.c:2390      LDI R3,0
.org 0x3E17
    PUSH16 RP0 ; game.c:2391      PUSH16 RP0
.org 0x3E19
    MOV16 RP0,RP1 ; game.c:2392      MOV16 RP0,RP1
.org 0x3E1B
    LDI16 RP1,0x0006 ; game.c:2393      LDI16 RP1,6
.org 0x3E1F
    CALL 0x4446 ; game.c:2394      CALL __mul
.org 0x3E22
    MOV16 RP1,RP0 ; game.c:2395      MOV16 RP1,RP0
.org 0x3E24
    POP16 RP0 ; game.c:2396      POP16 RP0
.org 0x3E26
    ADD16 RP0,RP1 ; game.c:2397      ADD16 RP0,RP1
.org 0x3E28
    LDI16 RP1,0x0004 ; game.c:2398      LDI16 RP1,4
.org 0x3E2C
    ADD16 RP0,RP1 ; game.c:2399      ADD16 RP0,RP1
.org 0x3E2E
    PUSH16 RP0 ; game.c:2400      PUSH16 RP0
.org 0x3E30
    LDI16 RP0,0x0001 ; game.c:2401      LDI16 RP0,0x0001
.org 0x3E34
    LDI R1,0x00 ; game.c:2402      LDI R1,0
.org 0x3E37
    POP16 RP1 ; game.c:2403      POP16 RP1
.org 0x3E39
    STX [RP1],R0 ; game.c:2404      STX [RP1],R0
.org 0x3E3B
    LDI16 RP0,0x8114 ; game.c:2405      LDI16 RP0,c_64726F7073
.org 0x3E3F
    LDXI R2,[RP3+4] ; game.c:2406      LDXI R2,[RP3+4]
.org 0x3E42
    LDI R3,0x00 ; game.c:2407      LDI R3,0
.org 0x3E45
    PUSH16 RP0 ; game.c:2408      PUSH16 RP0
.org 0x3E47
    MOV16 RP0,RP1 ; game.c:2409      MOV16 RP0,RP1
.org 0x3E49
    LDI16 RP1,0x0006 ; game.c:2410      LDI16 RP1,6
.org 0x3E4D
    CALL 0x4446 ; game.c:2411      CALL __mul
.org 0x3E50
    MOV16 RP1,RP0 ; game.c:2412      MOV16 RP1,RP0
.org 0x3E52
    POP16 RP0 ; game.c:2413      POP16 RP0
.org 0x3E54
    ADD16 RP0,RP1 ; game.c:2414      ADD16 RP0,RP1
.org 0x3E56
    PUSH16 RP0 ; game.c:2415      PUSH16 RP0
.org 0x3E58
    LDXI16 RP0,[RP3+0] ; game.c:2416      LDXI16 RP0,[RP3+0]
.org 0x3E5B
    POP16 RP1 ; game.c:2417      POP16 RP1
.org 0x3E5D
    STX16 [RP1],RP0 ; game.c:2418      STX16 [RP1],RP0
.org 0x3E5F
    LDI16 RP0,0x8114 ; game.c:2419      LDI16 RP0,c_64726F7073
.org 0x3E63
    LDXI R2,[RP3+4] ; game.c:2420      LDXI R2,[RP3+4]
.org 0x3E66
    LDI R3,0x00 ; game.c:2421      LDI R3,0
.org 0x3E69
    PUSH16 RP0 ; game.c:2422      PUSH16 RP0
.org 0x3E6B
    MOV16 RP0,RP1 ; game.c:2423      MOV16 RP0,RP1
.org 0x3E6D
    LDI16 RP1,0x0006 ; game.c:2424      LDI16 RP1,6
.org 0x3E71
    CALL 0x4446 ; game.c:2425      CALL __mul
.org 0x3E74
    MOV16 RP1,RP0 ; game.c:2426      MOV16 RP1,RP0
.org 0x3E76
    POP16 RP0 ; game.c:2427      POP16 RP0
.org 0x3E78
    ADD16 RP0,RP1 ; game.c:2428      ADD16 RP0,RP1
.org 0x3E7A
    LDI16 RP1,0x0002 ; game.c:2429      LDI16 RP1,2
.org 0x3E7E
    ADD16 RP0,RP1 ; game.c:2430      ADD16 RP0,RP1
.org 0x3E80
    PUSH16 RP0 ; game.c:2431      PUSH16 RP0
.org 0x3E82
    LDXI16 RP0,[RP3+2] ; game.c:2432      LDXI16 RP0,[RP3+2]
.org 0x3E85
    POP16 RP1 ; game.c:2433      POP16 RP1
.org 0x3E87
    STX16 [RP1],RP0 ; game.c:2434      STX16 [RP1],RP0
.org 0x3E89
    LDI16 RP0,0x8114 ; game.c:2435      LDI16 RP0,c_64726F7073
.org 0x3E8D
    LDXI R2,[RP3+4] ; game.c:2436      LDXI R2,[RP3+4]
.org 0x3E90
    LDI R3,0x00 ; game.c:2437      LDI R3,0
.org 0x3E93
    PUSH16 RP0 ; game.c:2438      PUSH16 RP0
.org 0x3E95
    MOV16 RP0,RP1 ; game.c:2439      MOV16 RP0,RP1
.org 0x3E97
    LDI16 RP1,0x0006 ; game.c:2440      LDI16 RP1,6
.org 0x3E9B
    CALL 0x4446 ; game.c:2441      CALL __mul
.org 0x3E9E
    MOV16 RP1,RP0 ; game.c:2442      MOV16 RP1,RP0
.org 0x3EA0
    POP16 RP0 ; game.c:2443      POP16 RP0
.org 0x3EA2
    ADD16 RP0,RP1 ; game.c:2444      ADD16 RP0,RP1
.org 0x3EA4
    LDI16 RP1,0x0005 ; game.c:2445      LDI16 RP1,5
.org 0x3EA8
    ADD16 RP0,RP1 ; game.c:2446      ADD16 RP0,RP1
.org 0x3EAA
    PUSH16 RP0 ; game.c:2447      PUSH16 RP0
.org 0x3EAC
    LDXI R0,[RP3+5] ; game.c:2448      LDXI R0,[RP3+5]
.org 0x3EAF
    LDI R1,0x00 ; game.c:2449      LDI R1,0
.org 0x3EB2
    LDI R1,0x00 ; game.c:2450      LDI R1,0
.org 0x3EB5
    POP16 RP1 ; game.c:2451      POP16 RP1
.org 0x3EB7
    STX [RP1],R0 ; game.c:2452      STX [RP1],R0
.org 0x3EB9
    LDI16 RP0,0x0000 ; game.c:2453      LDI16 RP0,0
.org 0x3EBD
    JR +39 ; game.c:2454      JR L_226
.org 0x3EBF
    LDXI R0,[RP3+4] ; game.c:2459      LDXI R0,[RP3+4]
.org 0x3EC2
    LDI R1,0x00 ; game.c:2460      LDI R1,0
.org 0x3EC5
    MOV16 RP2,RP0 ; game.c:2461      MOV16 RP2,RP0
.org 0x3EC7
    INC16 RP0 ; game.c:2462      INC16 RP0
.org 0x3EC9
    LDI R1,0x00 ; game.c:2463      LDI R1,0
.org 0x3ECC
    STXI [RP3+4],R0 ; game.c:2464      STXI [RP3+4],R0
.org 0x3ECF
    MOV16 RP0,RP2 ; game.c:2465      MOV16 RP0,RP2
.org 0x3ED1
    LDXI R0,[RP3+4] ; game.c:2467      LDXI R0,[RP3+4]
.org 0x3ED4
    LDI R1,0x00 ; game.c:2468      LDI R1,0
.org 0x3ED7
    LDI16 RP1,0x0008 ; game.c:2469      LDI16 RP1,0x0008
.org 0x3EDB
    CMP16 RP0,RP1 ; game.c:2470      CMP16 RP0,RP1
.org 0x3EDD
    BGE +3 ; game.c:2471      BGE +3
.org 0x3EDF
    JMP 0x3DD6 ; game.c:2472      JMP L_234
.org 0x3EE2
    LDI16 RP0,0x0000 ; game.c:2476      LDI16 RP0,0
.org 0x3EE6
    LDI16 RP1,0x0008 ; game.c:2478      LDI16 RP1,8
.org 0x3EEA
    ADD16 RP3,RP1 ; game.c:2479      ADD16 RP3,RP1
.org 0x3EEC
    RET ; game.c:2480      RET
.org 0x3EED
    LDI16 RP1,0x000C ; game.c:2484      LDI16 RP1,12
.org 0x3EF1
    SUB16 RP3,RP1 ; game.c:2485      SUB16 RP3,RP1
.org 0x3EF3
    LDI16 RP1,0xA000 ; game.c:2486      LDI16 RP1,0xA000
.org 0x3EF7
    CMP16 RP3,RP1 ; game.c:2487      CMP16 RP3,RP1
.org 0x3EF9
    BHS +3 ; game.c:2488      BHS +3
.org 0x3EFB
    JMP 0x4443 ; game.c:2489      JMP __frame_fault
.org 0x3EFE
    LDS16 RP0,[SP+4] ; game.c:2490      LDS16 RP0,[SP+4]
.org 0x3F01
    STXI [RP3+0],R0 ; game.c:2491      STXI [RP3+0],R0
.org 0x3F04
    LDS16 RP0,[SP+2] ; game.c:2492      LDS16 RP0,[SP+2]
.org 0x3F07
    STXI [RP3+1],R0 ; game.c:2493      STXI [RP3+1],R0
.org 0x3F0A
    LDI16 RP0,0x0001 ; game.c:2497      LDI16 RP0,0x0001
.org 0x3F0E
    LDI R1,0x00 ; game.c:2498      LDI R1,0
.org 0x3F11
    STXI [RP3+4],R0 ; game.c:2499      STXI [RP3+4],R0
.org 0x3F14
    LDXI R0,[RP3+1] ; game.c:2502      LDXI R0,[RP3+1]
.org 0x3F17
    LDI R1,0x00 ; game.c:2503      LDI R1,0
.org 0x3F1A
    OR R0,R1 ; game.c:2504      OR R0,R1
.org 0x3F1C
    BEQ +80 ; game.c:2505      BEQ L_246
.org 0x3F1E
    LD R0,[0x8156] ; game.c:2507      LD R0,[c_636F6D626F]
.org 0x3F22
    LDI R1,0x00 ; game.c:2508      LDI R1,0
.org 0x3F25
    LDI16 RP1,0x000F ; game.c:2509      LDI16 RP1,0x000F
.org 0x3F29
    CMP16 RP0,RP1 ; game.c:2510      CMP16 RP0,RP1
.org 0x3F2B
    BGE +20 ; game.c:2511      BGE L_249
.org 0x3F2D
    LD R0,[0x8156] ; game.c:2513      LD R0,[c_636F6D626F]
.org 0x3F31
    LDI R1,0x00 ; game.c:2514      LDI R1,0
.org 0x3F34
    MOV16 RP2,RP0 ; game.c:2515      MOV16 RP2,RP0
.org 0x3F36
    INC16 RP0 ; game.c:2516      INC16 RP0
.org 0x3F38
    LDI R1,0x00 ; game.c:2517      LDI R1,0
.org 0x3F3B
    ST [0x8156],R0 ; game.c:2518      ST [c_636F6D626F+0],R0
.org 0x3F3F
    MOV16 RP0,RP2 ; game.c:2519      MOV16 RP0,RP2
.org 0x3F41
    LDI16 RP0,0x0064 ; game.c:2521      LDI16 RP0,0x0064
.org 0x3F45
    LDI R1,0x00 ; game.c:2522      LDI R1,0
.org 0x3F48
    ST [0x8157],R0 ; game.c:2523      ST [c_636F6D626F5F74696D65+0],R0
.org 0x3F4C
    LDI16 RP0,0x0001 ; game.c:2524      LDI16 RP0,0x0001
.org 0x3F50
    PUSH16 RP0 ; game.c:2525      PUSH16 RP0
.org 0x3F52
    LD R0,[0x8156] ; game.c:2526      LD R0,[c_636F6D626F]
.org 0x3F56
    LDI R1,0x00 ; game.c:2527      LDI R1,0
.org 0x3F59
    DEC16 RP0 ; game.c:2528      DEC16 RP0
.org 0x3F5B
    LDI16 RP1,0x0003 ; game.c:2529      LDI16 RP1,0x0003
.org 0x3F5F
    CALL 0x445F ; game.c:2530      CALL __sdiv
.org 0x3F62
    MOV16 RP1,RP0 ; game.c:2531      MOV16 RP1,RP0
.org 0x3F64
    POP16 RP0 ; game.c:2532      POP16 RP0
.org 0x3F66
    ADD16 RP0,RP1 ; game.c:2533      ADD16 RP0,RP1
.org 0x3F68
    LDI R1,0x00 ; game.c:2534      LDI R1,0
.org 0x3F6B
    STXI [RP3+4],R0 ; game.c:2535      STXI [RP3+4],R0
.org 0x3F6E
    LDI16 RP0,0x000A ; game.c:2539      LDI16 RP0,0x000A
.org 0x3F72
    PUSH16 RP0 ; game.c:2540      PUSH16 RP0
.org 0x3F74
    LD R0,[0x8146] ; game.c:2541      LD R0,[c_6C6576656C]
.org 0x3F78
    LDI R1,0x00 ; game.c:2542      LDI R1,0
.org 0x3F7B
    SHL R0 ; game.c:2543      SHL R0
.org 0x3F7D
    RCL R1 ; game.c:2544      RCL R1
.org 0x3F7F
    MOV16 RP1,RP0 ; game.c:2545      MOV16 RP1,RP0
.org 0x3F81
    POP16 RP0 ; game.c:2546      POP16 RP0
.org 0x3F83
    ADD16 RP0,RP1 ; game.c:2547      ADD16 RP0,RP1
.org 0x3F85
    STXI16 [RP3+2],RP0 ; game.c:2548      STXI16 [RP3+2],RP0
.org 0x3F88
    LDI16 RP0,0x806C ; game.c:2550      LDI16 RP0,c_636869636B656E73
.org 0x3F8C
    LDXI R2,[RP3+0] ; game.c:2551      LDXI R2,[RP3+0]
.org 0x3F8F
    LDI R3,0x00 ; game.c:2552      LDI R3,0
.org 0x3F92
    ADD16 RP1,RP1 ; game.c:2553      ADD16 RP1,RP1
.org 0x3F94
    ADD16 RP1,RP1 ; game.c:2554      ADD16 RP1,RP1
.org 0x3F96
    ADD16 RP1,RP1 ; game.c:2555      ADD16 RP1,RP1
.org 0x3F98
    ADD16 RP0,RP1 ; game.c:2556      ADD16 RP0,RP1
.org 0x3F9A
    LDI16 RP1,0x0006 ; game.c:2557      LDI16 RP1,6
.org 0x3F9E
    ADD16 RP0,RP1 ; game.c:2558      ADD16 RP0,RP1
.org 0x3FA0
    LDX R0,[RP0] ; game.c:2559      LDX R0,[RP0]
.org 0x3FA2
    LDI R1,0x00 ; game.c:2560      LDI R1,0
.org 0x3FA5
    LDI16 RP1,0x0004 ; game.c:2561      LDI16 RP1,0x0004
.org 0x3FA9
    CMP16 RP0,RP1 ; game.c:2562      CMP16 RP0,RP1
.org 0x3FAB
    BNE +12 ; game.c:2563      BNE L_251
.org 0x3FAD
    LDXI16 RP0,[RP3+2] ; game.c:2565      LDXI16 RP0,[RP3+2]
.org 0x3FB0
    LDI16 RP1,0x0064 ; game.c:2566      LDI16 RP1,0x0064
.org 0x3FB4
    ADD16 RP0,RP1 ; game.c:2567      ADD16 RP0,RP1
.org 0x3FB6
    STXI16 [RP3+2],RP0 ; game.c:2568      STXI16 [RP3+2],RP0
.org 0x3FB9
    LDI16 RP0,0x806C ; game.c:2571      LDI16 RP0,c_636869636B656E73
.org 0x3FBD
    LDXI R2,[RP3+0] ; game.c:2572      LDXI R2,[RP3+0]
.org 0x3FC0
    LDI R3,0x00 ; game.c:2573      LDI R3,0
.org 0x3FC3
    ADD16 RP1,RP1 ; game.c:2574      ADD16 RP1,RP1
.org 0x3FC5
    ADD16 RP1,RP1 ; game.c:2575      ADD16 RP1,RP1
.org 0x3FC7
    ADD16 RP1,RP1 ; game.c:2576      ADD16 RP1,RP1
.org 0x3FC9
    ADD16 RP0,RP1 ; game.c:2577      ADD16 RP0,RP1
.org 0x3FCB
    LDI16 RP1,0x0006 ; game.c:2578      LDI16 RP1,6
.org 0x3FCF
    ADD16 RP0,RP1 ; game.c:2579      ADD16 RP0,RP1
.org 0x3FD1
    LDX R0,[RP0] ; game.c:2580      LDX R0,[RP0]
.org 0x3FD3
    LDI R1,0x00 ; game.c:2581      LDI R1,0
.org 0x3FD6
    LDI16 RP1,0x0003 ; game.c:2582      LDI16 RP1,0x0003
.org 0x3FDA
    CMP16 RP0,RP1 ; game.c:2583      CMP16 RP0,RP1
.org 0x3FDC
    BNE +12 ; game.c:2584      BNE L_253
.org 0x3FDE
    LDXI16 RP0,[RP3+2] ; game.c:2586      LDXI16 RP0,[RP3+2]
.org 0x3FE1
    LDI16 RP1,0x0014 ; game.c:2587      LDI16 RP1,0x0014
.org 0x3FE5
    ADD16 RP0,RP1 ; game.c:2588      ADD16 RP0,RP1
.org 0x3FE7
    STXI16 [RP3+2],RP0 ; game.c:2589      STXI16 [RP3+2],RP0
.org 0x3FEA
    LDXI16 RP0,[RP3+2] ; game.c:2592      LDXI16 RP0,[RP3+2]
.org 0x3FED
    LDXI R2,[RP3+4] ; game.c:2593      LDXI R2,[RP3+4]
.org 0x3FF0
    LDI R3,0x00 ; game.c:2594      LDI R3,0
.org 0x3FF3
    CALL 0x4446 ; game.c:2595      CALL __mul
.org 0x3FF6
    PUSH16 RP0 ; game.c:2596      PUSH16 RP0
.org 0x3FF8
    CALL 0x29F1 ; game.c:2597      CALL c_73636F72655F616464
.org 0x3FFB
    ADJSP +2 ; game.c:2598      ADJSP +2
.org 0x3FFD
    LDI16 RP0,0x806C ; game.c:2600      LDI16 RP0,c_636869636B656E73
.org 0x4001
    LDXI R2,[RP3+0] ; game.c:2601      LDXI R2,[RP3+0]
.org 0x4004
    LDI R3,0x00 ; game.c:2602      LDI R3,0
.org 0x4007
    ADD16 RP1,RP1 ; game.c:2603      ADD16 RP1,RP1
.org 0x4009
    ADD16 RP1,RP1 ; game.c:2604      ADD16 RP1,RP1
.org 0x400B
    ADD16 RP1,RP1 ; game.c:2605      ADD16 RP1,RP1
.org 0x400D
    ADD16 RP0,RP1 ; game.c:2606      ADD16 RP0,RP1
.org 0x400F
    LDX16 RP0,[RP0] ; game.c:2607      LDX16 RP0,[RP0]
.org 0x4011
    PUSH16 RP0 ; game.c:2608      PUSH16 RP0
.org 0x4013
    LDI16 RP0,0x806C ; game.c:2609      LDI16 RP0,c_636869636B656E73
.org 0x4017
    LDXI R2,[RP3+0] ; game.c:2610      LDXI R2,[RP3+0]
.org 0x401A
    LDI R3,0x00 ; game.c:2611      LDI R3,0
.org 0x401D
    ADD16 RP1,RP1 ; game.c:2612      ADD16 RP1,RP1
.org 0x401F
    ADD16 RP1,RP1 ; game.c:2613      ADD16 RP1,RP1
.org 0x4021
    ADD16 RP1,RP1 ; game.c:2614      ADD16 RP1,RP1
.org 0x4023
    ADD16 RP0,RP1 ; game.c:2615      ADD16 RP0,RP1
.org 0x4025
    LDI16 RP1,0x0002 ; game.c:2616      LDI16 RP1,2
.org 0x4029
    ADD16 RP0,RP1 ; game.c:2617      ADD16 RP0,RP1
.org 0x402B
    LDX16 RP0,[RP0] ; game.c:2618      LDX16 RP0,[RP0]
.org 0x402D
    PUSH16 RP0 ; game.c:2619      PUSH16 RP0
.org 0x402F
    LDI16 RP0,0x0000 ; game.c:2620      LDI16 RP0,0x0000
.org 0x4033
    LDI R1,0x00 ; game.c:2621      LDI R1,0
.org 0x4036
    PUSH16 RP0 ; game.c:2622      PUSH16 RP0
.org 0x4038
    CALL 0x238E ; game.c:2623      CALL c_656666656374735F737061776E
.org 0x403B
    ADJSP +6 ; game.c:2624      ADJSP +6
.org 0x403D
    LDXI R0,[RP3+1] ; game.c:2626      LDXI R0,[RP3+1]
.org 0x4040
    LDI R1,0x00 ; game.c:2627      LDI R1,0
.org 0x4043
    OR R0,R1 ; game.c:2628      OR R0,R1
.org 0x4045
    BNE +3 ; game.c:2629      BNE +3
.org 0x4047
    JMP 0x40E2 ; game.c:2630      JMP L_257
.org 0x404A
    LD R0,[0x8156] ; game.c:2631      LD R0,[c_636F6D626F]
.org 0x404E
    LDI R1,0x00 ; game.c:2632      LDI R1,0
.org 0x4051
    LDI16 RP1,0x0004 ; game.c:2633      LDI16 RP1,0x0004
.org 0x4055
    CMP16 RP0,RP1 ; game.c:2634      CMP16 RP0,RP1
.org 0x4057
    BEQ +35 ; game.c:2635      BEQ L_263
.org 0x4059
    LD R0,[0x8156] ; game.c:2637      LD R0,[c_636F6D626F]
.org 0x405D
    LDI R1,0x00 ; game.c:2638      LDI R1,0
.org 0x4060
    LDI16 RP1,0x0007 ; game.c:2639      LDI16 RP1,0x0007
.org 0x4064
    CMP16 RP0,RP1 ; game.c:2640      CMP16 RP0,RP1
.org 0x4066
    LDI16 RP0,0x0001 ; game.c:2641      LDI16 RP0,1
.org 0x406A
    BEQ +4 ; game.c:2642      BEQ +4
.org 0x406C
    LDI16 RP0,0x0000 ; game.c:2643      LDI16 RP0,0
.org 0x4070
    OR R0,R1 ; game.c:2644      OR R0,R1
.org 0x4072
    LDI16 RP0,0x0000 ; game.c:2645      LDI16 RP0,0
.org 0x4076
    BEQ +2 ; game.c:2646      BEQ +2
.org 0x4078
    INC16 RP0 ; game.c:2647      INC16 RP0
.org 0x407A
    JR +4 ; game.c:2648      JR L_264
.org 0x407C
    LDI16 RP0,0x0001 ; game.c:2650      LDI16 RP0,1
.org 0x4080
    OR R0,R1 ; game.c:2652      OR R0,R1
.org 0x4082
    BNE +35 ; game.c:2653      BNE L_261
.org 0x4084
    LD R0,[0x8156] ; game.c:2655      LD R0,[c_636F6D626F]
.org 0x4088
    LDI R1,0x00 ; game.c:2656      LDI R1,0
.org 0x408B
    LDI16 RP1,0x000A ; game.c:2657      LDI16 RP1,0x000A
.org 0x408F
    CMP16 RP0,RP1 ; game.c:2658      CMP16 RP0,RP1
.org 0x4091
    LDI16 RP0,0x0001 ; game.c:2659      LDI16 RP0,1
.org 0x4095
    BEQ +4 ; game.c:2660      BEQ +4
.org 0x4097
    LDI16 RP0,0x0000 ; game.c:2661      LDI16 RP0,0
.org 0x409B
    OR R0,R1 ; game.c:2662      OR R0,R1
.org 0x409D
    LDI16 RP0,0x0000 ; game.c:2663      LDI16 RP0,0
.org 0x40A1
    BEQ +2 ; game.c:2664      BEQ +2
.org 0x40A3
    INC16 RP0 ; game.c:2665      INC16 RP0
.org 0x40A5
    JR +4 ; game.c:2666      JR L_262
.org 0x40A7
    LDI16 RP0,0x0001 ; game.c:2668      LDI16 RP0,1
.org 0x40AB
    OR R0,R1 ; game.c:2670      OR R0,R1
.org 0x40AD
    BNE +35 ; game.c:2671      BNE L_259
.org 0x40AF
    LD R0,[0x8156] ; game.c:2673      LD R0,[c_636F6D626F]
.org 0x40B3
    LDI R1,0x00 ; game.c:2674      LDI R1,0
.org 0x40B6
    LDI16 RP1,0x000D ; game.c:2675      LDI16 RP1,0x000D
.org 0x40BA
    CMP16 RP0,RP1 ; game.c:2676      CMP16 RP0,RP1
.org 0x40BC
    LDI16 RP0,0x0001 ; game.c:2677      LDI16 RP0,1
.org 0x40C0
    BEQ +4 ; game.c:2678      BEQ +4
.org 0x40C2
    LDI16 RP0,0x0000 ; game.c:2679      LDI16 RP0,0
.org 0x40C6
    OR R0,R1 ; game.c:2680      OR R0,R1
.org 0x40C8
    LDI16 RP0,0x0000 ; game.c:2681      LDI16 RP0,0
.org 0x40CC
    BEQ +2 ; game.c:2682      BEQ +2
.org 0x40CE
    INC16 RP0 ; game.c:2683      INC16 RP0
.org 0x40D0
    JR +4 ; game.c:2684      JR L_260
.org 0x40D2
    LDI16 RP0,0x0001 ; game.c:2686      LDI16 RP0,1
.org 0x40D6
    OR R0,R1 ; game.c:2688      OR R0,R1
.org 0x40D8
    LDI16 RP0,0x0000 ; game.c:2689      LDI16 RP0,0
.org 0x40DC
    BEQ +2 ; game.c:2690      BEQ +2
.org 0x40DE
    INC16 RP0 ; game.c:2691      INC16 RP0
.org 0x40E0
    JR +4 ; game.c:2692      JR L_258
.org 0x40E2
    LDI16 RP0,0x0000 ; game.c:2694      LDI16 RP0,0
.org 0x40E6
    OR R0,R1 ; game.c:2696      OR R0,R1
.org 0x40E8
    BEQ +64 ; game.c:2697      BEQ L_255
.org 0x40EA
    LDI16 RP0,0x806C ; game.c:2699      LDI16 RP0,c_636869636B656E73
.org 0x40EE
    LDXI R2,[RP3+0] ; game.c:2700      LDXI R2,[RP3+0]
.org 0x40F1
    LDI R3,0x00 ; game.c:2701      LDI R3,0
.org 0x40F4
    ADD16 RP1,RP1 ; game.c:2702      ADD16 RP1,RP1
.org 0x40F6
    ADD16 RP1,RP1 ; game.c:2703      ADD16 RP1,RP1
.org 0x40F8
    ADD16 RP1,RP1 ; game.c:2704      ADD16 RP1,RP1
.org 0x40FA
    ADD16 RP0,RP1 ; game.c:2705      ADD16 RP0,RP1
.org 0x40FC
    LDX16 RP0,[RP0] ; game.c:2706      LDX16 RP0,[RP0]
.org 0x40FE
    PUSH16 RP0 ; game.c:2707      PUSH16 RP0
.org 0x4100
    LDI16 RP0,0x806C ; game.c:2708      LDI16 RP0,c_636869636B656E73
.org 0x4104
    LDXI R2,[RP3+0] ; game.c:2709      LDXI R2,[RP3+0]
.org 0x4107
    LDI R3,0x00 ; game.c:2710      LDI R3,0
.org 0x410A
    ADD16 RP1,RP1 ; game.c:2711      ADD16 RP1,RP1
.org 0x410C
    ADD16 RP1,RP1 ; game.c:2712      ADD16 RP1,RP1
.org 0x410E
    ADD16 RP1,RP1 ; game.c:2713      ADD16 RP1,RP1
.org 0x4110
    ADD16 RP0,RP1 ; game.c:2714      ADD16 RP0,RP1
.org 0x4112
    LDI16 RP1,0x0002 ; game.c:2715      LDI16 RP1,2
.org 0x4116
    ADD16 RP0,RP1 ; game.c:2716      ADD16 RP0,RP1
.org 0x4118
    LDX16 RP0,[RP0] ; game.c:2717      LDX16 RP0,[RP0]
.org 0x411A
    PUSH16 RP0 ; game.c:2718      PUSH16 RP0
.org 0x411C
    LDI16 RP0,0x0001 ; game.c:2719      LDI16 RP0,0x0001
.org 0x4120
    LDI R1,0x00 ; game.c:2720      LDI R1,0
.org 0x4123
    PUSH16 RP0 ; game.c:2721      PUSH16 RP0
.org 0x4125
    CALL 0x238E ; game.c:2722      CALL c_656666656374735F737061776E
.org 0x4128
    ADJSP +6 ; game.c:2723      ADJSP +6
.org 0x412A
    LDI16 RP0,0x806C ; game.c:2726      LDI16 RP0,c_636869636B656E73
.org 0x412E
    LDXI R2,[RP3+0] ; game.c:2727      LDXI R2,[RP3+0]
.org 0x4131
    LDI R3,0x00 ; game.c:2728      LDI R3,0
.org 0x4134
    ADD16 RP1,RP1 ; game.c:2729      ADD16 RP1,RP1
.org 0x4136
    ADD16 RP1,RP1 ; game.c:2730      ADD16 RP1,RP1
.org 0x4138
    ADD16 RP1,RP1 ; game.c:2731      ADD16 RP1,RP1
.org 0x413A
    ADD16 RP0,RP1 ; game.c:2732      ADD16 RP0,RP1
.org 0x413C
    LDI16 RP1,0x0004 ; game.c:2733      LDI16 RP1,4
.org 0x4140
    ADD16 RP0,RP1 ; game.c:2734      ADD16 RP0,RP1
.org 0x4142
    PUSH16 RP0 ; game.c:2735      PUSH16 RP0
.org 0x4144
    LDI16 RP0,0x0000 ; game.c:2736      LDI16 RP0,0x0000
.org 0x4148
    LDI R1,0x00 ; game.c:2737      LDI R1,0
.org 0x414B
    POP16 RP1 ; game.c:2738      POP16 RP1
.org 0x414D
    STX [RP1],R0 ; game.c:2739      STX [RP1],R0
.org 0x414F
    LD R0,[0x8148] ; game.c:2740      LD R0,[c_72656D61696E696E67]
.org 0x4153
    LDI R1,0x00 ; game.c:2741      LDI R1,0
.org 0x4156
    MOV16 RP2,RP0 ; game.c:2742      MOV16 RP2,RP0
.org 0x4158
    DEC16 RP0 ; game.c:2743      DEC16 RP0
.org 0x415A
    LDI R1,0x00 ; game.c:2744      LDI R1,0
.org 0x415D
    ST [0x8148],R0 ; game.c:2745      ST [c_72656D61696E696E67+0],R0
.org 0x4161
    MOV16 RP0,RP2 ; game.c:2746      MOV16 RP0,RP2
.org 0x4163
    LDI16 RP0,0x0000 ; game.c:2748      LDI16 RP0,0
.org 0x4167
    LDI16 RP1,0x000C ; game.c:2750      LDI16 RP1,12
.org 0x416B
    ADD16 RP3,RP1 ; game.c:2751      ADD16 RP3,RP1
.org 0x416D
    RET ; game.c:2752      RET
.org 0x416E
    LDI16 RP1,0x000A ; game.c:2756      LDI16 RP1,10
.org 0x4172
    SUB16 RP3,RP1 ; game.c:2757      SUB16 RP3,RP1
.org 0x4174
    LDI16 RP1,0xA000 ; game.c:2758      LDI16 RP1,0xA000
.org 0x4178
    CMP16 RP3,RP1 ; game.c:2759      CMP16 RP3,RP1
.org 0x417A
    BHS +3 ; game.c:2760      BHS +3
.org 0x417C
    JMP 0x4443 ; game.c:2761      JMP __frame_fault
.org 0x417F
    LDS16 RP0,[SP+2] ; game.c:2762      LDS16 RP0,[SP+2]
.org 0x4182
    STXI [RP3+0],R0 ; game.c:2763      STXI [RP3+0],R0
.org 0x4185
    LDXI R0,[RP3+0] ; game.c:2767      LDXI R0,[RP3+0]
.org 0x4188
    LDI R1,0x00 ; game.c:2768      LDI R1,0
.org 0x418B
    LDI16 RP1,0x0001 ; game.c:2769      LDI16 RP1,0x0001
.org 0x418F
    CMP16 RP0,RP1 ; game.c:2770      CMP16 RP0,RP1
.org 0x4191
    BNE +38 ; game.c:2771      BNE L_269
.org 0x4193
    LD R0,[0x8147] ; game.c:2773      LD R0,[c_6C69766573]
.org 0x4197
    LDI R1,0x00 ; game.c:2774      LDI R1,0
.org 0x419A
    LDI16 RP1,0x0003 ; game.c:2775      LDI16 RP1,0x0003
.org 0x419E
    CMP16 RP0,RP1 ; game.c:2776      CMP16 RP0,RP1
.org 0x41A0
    BGE +20 ; game.c:2777      BGE L_272
.org 0x41A2
    LD R0,[0x8147] ; game.c:2779      LD R0,[c_6C69766573]
.org 0x41A6
    LDI R1,0x00 ; game.c:2780      LDI R1,0
.org 0x41A9
    MOV16 RP2,RP0 ; game.c:2781      MOV16 RP2,RP0
.org 0x41AB
    INC16 RP0 ; game.c:2782      INC16 RP0
.org 0x41AD
    LDI R1,0x00 ; game.c:2783      LDI R1,0
.org 0x41B0
    ST [0x8147],R0 ; game.c:2784      ST [c_6C69766573+0],R0
.org 0x41B4
    MOV16 RP0,RP2 ; game.c:2785      MOV16 RP0,RP2
.org 0x41B6
    JMP 0x42C8 ; game.c:2788      JMP L_270
.org 0x41B9
    LDXI R0,[RP3+0] ; game.c:2791      LDXI R0,[RP3+0]
.org 0x41BC
    LDI R1,0x00 ; game.c:2792      LDI R1,0
.org 0x41BF
    LDI16 RP1,0x0002 ; game.c:2793      LDI16 RP1,0x0002
.org 0x41C3
    CMP16 RP0,RP1 ; game.c:2794      CMP16 RP0,RP1
.org 0x41C5
    BNE +29 ; game.c:2795      BNE L_274
.org 0x41C7
    LD R0,[0x8152] ; game.c:2797      LD R0,[c_776561706F6E]
.org 0x41CB
    LDI R1,0x00 ; game.c:2798      LDI R1,0
.org 0x41CE
    LDI16 RP1,0x0001 ; game.c:2799      LDI16 RP1,0x0001
.org 0x41D2
    CMP16 RP0,RP1 ; game.c:2800      CMP16 RP0,RP1
.org 0x41D4
    BGE +11 ; game.c:2801      BGE L_277
.org 0x41D6
    LDI16 RP0,0x0001 ; game.c:2803      LDI16 RP0,0x0001
.org 0x41DA
    LDI R1,0x00 ; game.c:2804      LDI R1,0
.org 0x41DD
    ST [0x8152],R0 ; game.c:2805      ST [c_776561706F6E+0],R0
.org 0x41E1
    JMP 0x42C8 ; game.c:2808      JMP L_275
.org 0x41E4
    LDXI R0,[RP3+0] ; game.c:2811      LDXI R0,[RP3+0]
.org 0x41E7
    LDI R1,0x00 ; game.c:2812      LDI R1,0
.org 0x41EA
    LDI16 RP1,0x0003 ; game.c:2813      LDI16 RP1,0x0003
.org 0x41EE
    CMP16 RP0,RP1 ; game.c:2814      CMP16 RP0,RP1
.org 0x41F0
    BNE +14 ; game.c:2815      BNE L_279
.org 0x41F2
    LDI16 RP0,0x0002 ; game.c:2817      LDI16 RP0,0x0002
.org 0x41F6
    LDI R1,0x00 ; game.c:2818      LDI R1,0
.org 0x41F9
    ST [0x8152],R0 ; game.c:2819      ST [c_776561706F6E+0],R0
.org 0x41FD
    JMP 0x42C8 ; game.c:2820      JMP L_280
.org 0x4200
    LDXI R0,[RP3+0] ; game.c:2823      LDXI R0,[RP3+0]
.org 0x4203
    LDI R1,0x00 ; game.c:2824      LDI R1,0
.org 0x4206
    LDI16 RP1,0x0004 ; game.c:2825      LDI16 RP1,0x0004
.org 0x420A
    CMP16 RP0,RP1 ; game.c:2826      CMP16 RP0,RP1
.org 0x420C
    BNE +14 ; game.c:2827      BNE L_281
.org 0x420E
    LDI16 RP0,0x0001 ; game.c:2829      LDI16 RP0,0x0001
.org 0x4212
    LDI R1,0x00 ; game.c:2830      LDI R1,0
.org 0x4215
    ST [0x8153],R0 ; game.c:2831      ST [c_7261706964+0],R0
.org 0x4219
    JMP 0x42C8 ; game.c:2832      JMP L_282
.org 0x421C
    LDXI R0,[RP3+0] ; game.c:2835      LDXI R0,[RP3+0]
.org 0x421F
    LDI R1,0x00 ; game.c:2836      LDI R1,0
.org 0x4222
    LDI16 RP1,0x0005 ; game.c:2837      LDI16 RP1,0x0005
.org 0x4226
    CMP16 RP0,RP1 ; game.c:2838      CMP16 RP0,RP1
.org 0x4228
    BNE +14 ; game.c:2839      BNE L_283
.org 0x422A
    LDI16 RP0,0x0001 ; game.c:2841      LDI16 RP0,0x0001
.org 0x422E
    LDI R1,0x00 ; game.c:2842      LDI R1,0
.org 0x4231
    ST [0x8154],R0 ; game.c:2843      ST [c_736869656C64+0],R0
.org 0x4235
    JMP 0x42C8 ; game.c:2844      JMP L_284
.org 0x4238
    LDXI R0,[RP3+0] ; game.c:2847      LDXI R0,[RP3+0]
.org 0x423B
    LDI R1,0x00 ; game.c:2848      LDI R1,0
.org 0x423E
    LDI16 RP1,0x0006 ; game.c:2849      LDI16 RP1,0x0006
.org 0x4242
    CMP16 RP0,RP1 ; game.c:2850      CMP16 RP0,RP1
.org 0x4244
    BEQ +3 ; game.c:2851      BEQ +3
.org 0x4246
    JMP 0x42C8 ; game.c:2852      JMP L_285
.org 0x4249
    LD R0,[0x8028] ; game.c:2853      LD R0,[c_626F73735F6870]
.org 0x424D
    LDI R1,0x00 ; game.c:2854      LDI R1,0
.org 0x4250
    OR R0,R1 ; game.c:2855      OR R0,R1
.org 0x4252
    BEQ +14 ; game.c:2856      BEQ L_288
.org 0x4254
    LDI16 RP0,0x0008 ; game.c:2858      LDI16 RP0,0x0008
.org 0x4258
    LDI R1,0x00 ; game.c:2859      LDI R1,0
.org 0x425B
    PUSH16 RP0 ; game.c:2860      PUSH16 RP0
.org 0x425D
    CALL 0x2040 ; game.c:2861      CALL c_626F73735F64616D616765
.org 0x4260
    ADJSP +2 ; game.c:2862      ADJSP +2
.org 0x4262
    LDI16 RP0,0x0000 ; game.c:2864      LDI16 RP0,0x0000
.org 0x4266
    LDI R1,0x00 ; game.c:2865      LDI R1,0
.org 0x4269
    STXI [RP3+1],R0 ; game.c:2866      STXI [RP3+1],R0
.org 0x426C
    JR +76 ; game.c:2867      JR L_294
.org 0x426E
    LDI16 RP0,0x806C ; game.c:2869      LDI16 RP0,c_636869636B656E73
.org 0x4272
    LDXI R2,[RP3+1] ; game.c:2870      LDXI R2,[RP3+1]
.org 0x4275
    LDI R3,0x00 ; game.c:2871      LDI R3,0
.org 0x4278
    ADD16 RP1,RP1 ; game.c:2872      ADD16 RP1,RP1
.org 0x427A
    ADD16 RP1,RP1 ; game.c:2873      ADD16 RP1,RP1
.org 0x427C
    ADD16 RP1,RP1 ; game.c:2874      ADD16 RP1,RP1
.org 0x427E
    ADD16 RP0,RP1 ; game.c:2875      ADD16 RP0,RP1
.org 0x4280
    LDI16 RP1,0x0004 ; game.c:2876      LDI16 RP1,4
.org 0x4284
    ADD16 RP0,RP1 ; game.c:2877      ADD16 RP0,RP1
.org 0x4286
    LDX R0,[RP0] ; game.c:2878      LDX R0,[RP0]
.org 0x4288
    LDI R1,0x00 ; game.c:2879      LDI R1,0
.org 0x428B
    OR R0,R1 ; game.c:2880      OR R0,R1
.org 0x428D
    BEQ +25 ; game.c:2881      BEQ L_295
.org 0x428F
    LDXI R0,[RP3+1] ; game.c:2883      LDXI R0,[RP3+1]
.org 0x4292
    LDI R1,0x00 ; game.c:2884      LDI R1,0
.org 0x4295
    LDI R1,0x00 ; game.c:2885      LDI R1,0
.org 0x4298
    PUSH16 RP0 ; game.c:2886      PUSH16 RP0
.org 0x429A
    LDI16 RP0,0x0000 ; game.c:2887      LDI16 RP0,0x0000
.org 0x429E
    LDI R1,0x00 ; game.c:2888      LDI R1,0
.org 0x42A1
    PUSH16 RP0 ; game.c:2889      PUSH16 RP0
.org 0x42A3
    CALL 0x3EED ; game.c:2890      CALL fn_kill_chicken_82
.org 0x42A6
    ADJSP +4 ; game.c:2891      ADJSP +4
.org 0x42A8
    LDXI R0,[RP3+1] ; game.c:2894      LDXI R0,[RP3+1]
.org 0x42AB
    LDI R1,0x00 ; game.c:2895      LDI R1,0
.org 0x42AE
    MOV16 RP2,RP0 ; game.c:2896      MOV16 RP2,RP0
.org 0x42B0
    INC16 RP0 ; game.c:2897      INC16 RP0
.org 0x42B2
    LDI R1,0x00 ; game.c:2898      LDI R1,0
.org 0x42B5
    STXI [RP3+1],R0 ; game.c:2899      STXI [RP3+1],R0
.org 0x42B8
    MOV16 RP0,RP2 ; game.c:2900      MOV16 RP0,RP2
.org 0x42BA
    LDXI R0,[RP3+1] ; game.c:2902      LDXI R0,[RP3+1]
.org 0x42BD
    LDI R1,0x00 ; game.c:2903      LDI R1,0
.org 0x42C0
    LDI16 RP1,0x000C ; game.c:2904      LDI16 RP1,0x000C
.org 0x42C4
    CMP16 RP0,RP1 ; game.c:2905      CMP16 RP0,RP1
.org 0x42C6
    BLT -90 ; game.c:2906      BLT L_291
.org 0x42C8
    LDXI R0,[RP3+0] ; game.c:2918      LDXI R0,[RP3+0]
.org 0x42CB
    LDI R1,0x00 ; game.c:2919      LDI R1,0
.org 0x42CE
    LDI16 RP1,0x0006 ; game.c:2920      LDI16 RP1,0x0006
.org 0x42D2
    CMP16 RP0,RP1 ; game.c:2921      CMP16 RP0,RP1
.org 0x42D4
    BNE +6 ; game.c:2922      BNE L_297
.org 0x42D6
    LDI16 RP0,0x000B ; game.c:2924      LDI16 RP0,0x000B
.org 0x42DA
    JR +4 ; game.c:2925      JR L_298
.org 0x42DC
    LDI16 RP0,0x000C ; game.c:2927      LDI16 RP0,0x000C
.org 0x42E0
    LDI R1,0x00 ; game.c:2929      LDI R1,0
.org 0x42E3
    PUSH16 RP0 ; game.c:2930      PUSH16 RP0
.org 0x42E5
    CALL 0x116C ; game.c:2931      CALL c_6D757369635F736678
.org 0x42E8
    ADJSP +2 ; game.c:2932      ADJSP +2
.org 0x42EA
    LDI16 RP0,0x0000 ; game.c:2934      LDI16 RP0,0
.org 0x42EE
    LDI16 RP1,0x000A ; game.c:2936      LDI16 RP1,10
.org 0x42F2
    ADD16 RP3,RP1 ; game.c:2937      ADD16 RP3,RP1
.org 0x42F4
    RET ; game.c:2938      RET
.org 0x42F5
    LDI16 RP1,0x0008 ; game.c:2942      LDI16 RP1,8
.org 0x42F9
    SUB16 RP3,RP1 ; game.c:2943      SUB16 RP3,RP1
.org 0x42FB
    LDI16 RP1,0xA000 ; game.c:2944      LDI16 RP1,0xA000
.org 0x42FF
    CMP16 RP3,RP1 ; game.c:2945      CMP16 RP3,RP1
.org 0x4301
    BHS +3 ; game.c:2946      BHS +3
.org 0x4303
    JMP 0x4443 ; game.c:2947      JMP __frame_fault
.org 0x4306
    LDS16 RP0,[SP+4] ; game.c:2948      LDS16 RP0,[SP+4]
.org 0x4309
    STXI16 [RP3+0],RP0 ; game.c:2949      STXI16 [RP3+0],RP0
.org 0x430C
    LDS16 RP0,[SP+2] ; game.c:2950      LDS16 RP0,[SP+2]
.org 0x430F
    STXI16 [RP3+2],RP0 ; game.c:2951      STXI16 [RP3+2],RP0
.org 0x4312
    LDI16 RP0,0x0000 ; game.c:2955      LDI16 RP0,0x0000
.org 0x4316
    LDI R1,0x00 ; game.c:2956      LDI R1,0
.org 0x4319
    STXI [RP3+4],R0 ; game.c:2957      STXI [RP3+4],R0
.org 0x431C
    JMP 0x4427 ; game.c:2958      JMP L_307
.org 0x431F
    LDI16 RP0,0x8114 ; game.c:2960      LDI16 RP0,c_64726F7073
.org 0x4323
    LDXI R2,[RP3+4] ; game.c:2961      LDXI R2,[RP3+4]
.org 0x4326
    LDI R3,0x00 ; game.c:2962      LDI R3,0
.org 0x4329
    PUSH16 RP0 ; game.c:2963      PUSH16 RP0
.org 0x432B
    MOV16 RP0,RP1 ; game.c:2964      MOV16 RP0,RP1
.org 0x432D
    LDI16 RP1,0x0006 ; game.c:2965      LDI16 RP1,6
.org 0x4331
    CALL 0x4446 ; game.c:2966      CALL __mul
.org 0x4334
    MOV16 RP1,RP0 ; game.c:2967      MOV16 RP1,RP0
.org 0x4336
    POP16 RP0 ; game.c:2968      POP16 RP0
.org 0x4338
    ADD16 RP0,RP1 ; game.c:2969      ADD16 RP0,RP1
.org 0x433A
    LDI16 RP1,0x0004 ; game.c:2970      LDI16 RP1,4
.org 0x433E
    ADD16 RP0,RP1 ; game.c:2971      ADD16 RP0,RP1
.org 0x4340
    LDX R0,[RP0] ; game.c:2972      LDX R0,[RP0]
.org 0x4342
    LDI R1,0x00 ; game.c:2973      LDI R1,0
.org 0x4345
    OR R0,R1 ; game.c:2974      OR R0,R1
.org 0x4347
    LDI16 RP0,0x0000 ; game.c:2975      LDI16 RP0,0
.org 0x434B
    BNE +2 ; game.c:2976      BNE +2
.org 0x434D
    INC16 RP0 ; game.c:2977      INC16 RP0
.org 0x434F
    OR R0,R1 ; game.c:2978      OR R0,R1
.org 0x4351
    BNE +3 ; game.c:2979      BNE +3
.org 0x4353
    JMP 0x4415 ; game.c:2980      JMP L_308
.org 0x4356
    LDI16 RP0,0x8114 ; game.c:2982      LDI16 RP0,c_64726F7073
.org 0x435A
    LDXI R2,[RP3+4] ; game.c:2983      LDXI R2,[RP3+4]
.org 0x435D
    LDI R3,0x00 ; game.c:2984      LDI R3,0
.org 0x4360
    PUSH16 RP0 ; game.c:2985      PUSH16 RP0
.org 0x4362
    MOV16 RP0,RP1 ; game.c:2986      MOV16 RP0,RP1
.org 0x4364
    LDI16 RP1,0x0006 ; game.c:2987      LDI16 RP1,6
.org 0x4368
    CALL 0x4446 ; game.c:2988      CALL __mul
.org 0x436B
    MOV16 RP1,RP0 ; game.c:2989      MOV16 RP1,RP0
.org 0x436D
    POP16 RP0 ; game.c:2990      POP16 RP0
.org 0x436F
    ADD16 RP0,RP1 ; game.c:2991      ADD16 RP0,RP1
.org 0x4371
    LDI16 RP1,0x0004 ; game.c:2992      LDI16 RP1,4
.org 0x4375
    ADD16 RP0,RP1 ; game.c:2993      ADD16 RP0,RP1
.org 0x4377
    PUSH16 RP0 ; game.c:2994      PUSH16 RP0
.org 0x4379
    LDI16 RP0,0x0001 ; game.c:2995      LDI16 RP0,0x0001
.org 0x437D
    LDI R1,0x00 ; game.c:2996      LDI R1,0
.org 0x4380
    POP16 RP1 ; game.c:2997      POP16 RP1
.org 0x4382
    STX [RP1],R0 ; game.c:2998      STX [RP1],R0
.org 0x4384
    LDI16 RP0,0x8114 ; game.c:2999      LDI16 RP0,c_64726F7073
.org 0x4388
    LDXI R2,[RP3+4] ; game.c:3000      LDXI R2,[RP3+4]
.org 0x438B
    LDI R3,0x00 ; game.c:3001      LDI R3,0
.org 0x438E
    PUSH16 RP0 ; game.c:3002      PUSH16 RP0
.org 0x4390
    MOV16 RP0,RP1 ; game.c:3003      MOV16 RP0,RP1
.org 0x4392
    LDI16 RP1,0x0006 ; game.c:3004      LDI16 RP1,6
.org 0x4396
    CALL 0x4446 ; game.c:3005      CALL __mul
.org 0x4399
    MOV16 RP1,RP0 ; game.c:3006      MOV16 RP1,RP0
.org 0x439B
    POP16 RP0 ; game.c:3007      POP16 RP0
.org 0x439D
    ADD16 RP0,RP1 ; game.c:3008      ADD16 RP0,RP1
.org 0x439F
    PUSH16 RP0 ; game.c:3009      PUSH16 RP0
.org 0x43A1
    LDXI16 RP0,[RP3+0] ; game.c:3010      LDXI16 RP0,[RP3+0]
.org 0x43A4
    POP16 RP1 ; game.c:3011      POP16 RP1
.org 0x43A6
    STX16 [RP1],RP0 ; game.c:3012      STX16 [RP1],RP0
.org 0x43A8
    LDI16 RP0,0x8114 ; game.c:3013      LDI16 RP0,c_64726F7073
.org 0x43AC
    LDXI R2,[RP3+4] ; game.c:3014      LDXI R2,[RP3+4]
.org 0x43AF
    LDI R3,0x00 ; game.c:3015      LDI R3,0
.org 0x43B2
    PUSH16 RP0 ; game.c:3016      PUSH16 RP0
.org 0x43B4
    MOV16 RP0,RP1 ; game.c:3017      MOV16 RP0,RP1
.org 0x43B6
    LDI16 RP1,0x0006 ; game.c:3018      LDI16 RP1,6
.org 0x43BA
    CALL 0x4446 ; game.c:3019      CALL __mul
.org 0x43BD
    MOV16 RP1,RP0 ; game.c:3020      MOV16 RP1,RP0
.org 0x43BF
    POP16 RP0 ; game.c:3021      POP16 RP0
.org 0x43C1
    ADD16 RP0,RP1 ; game.c:3022      ADD16 RP0,RP1
.org 0x43C3
    LDI16 RP1,0x0002 ; game.c:3023      LDI16 RP1,2
.org 0x43C7
    ADD16 RP0,RP1 ; game.c:3024      ADD16 RP0,RP1
.org 0x43C9
    PUSH16 RP0 ; game.c:3025      PUSH16 RP0
.org 0x43CB
    LDXI16 RP0,[RP3+2] ; game.c:3026      LDXI16 RP0,[RP3+2]
.org 0x43CE
    POP16 RP1 ; game.c:3027      POP16 RP1
.org 0x43D0
    STX16 [RP1],RP0 ; game.c:3028      STX16 [RP1],RP0
.org 0x43D2
    LDI16 RP0,0x8114 ; game.c:3030      LDI16 RP0,c_64726F7073
.org 0x43D6
    LDXI R2,[RP3+4] ; game.c:3031      LDXI R2,[RP3+4]
.org 0x43D9
    LDI R3,0x00 ; game.c:3032      LDI R3,0
.org 0x43DC
    PUSH16 RP0 ; game.c:3033      PUSH16 RP0
.org 0x43DE
    MOV16 RP0,RP1 ; game.c:3034      MOV16 RP0,RP1
.org 0x43E0
    LDI16 RP1,0x0006 ; game.c:3035      LDI16 RP1,6
.org 0x43E4
    CALL 0x4446 ; game.c:3036      CALL __mul
.org 0x43E7
    MOV16 RP1,RP0 ; game.c:3037      MOV16 RP1,RP0
.org 0x43E9
    POP16 RP0 ; game.c:3038      POP16 RP0
.org 0x43EB
    ADD16 RP0,RP1 ; game.c:3039      ADD16 RP0,RP1
.org 0x43ED
    LDI16 RP1,0x0005 ; game.c:3040      LDI16 RP1,5
.org 0x43F1
    ADD16 RP0,RP1 ; game.c:3041      ADD16 RP0,RP1
.org 0x43F3
    PUSH16 RP0 ; game.c:3042      PUSH16 RP0
.org 0x43F5
    CALL 0x3993 ; game.c:3043      CALL c_72616E643136
.org 0x43F8
    ANDI R0,0x03 ; game.c:3044      ANDI R0,3
.org 0x43FB
    LDI R1,0x00 ; game.c:3045      LDI R1,0
.org 0x43FE
    OR R0,R1 ; game.c:3046      OR R0,R1
.org 0x4400
    BNE +6 ; game.c:3047      BNE L_311
.org 0x4402
    LDI16 RP0,0x0001 ; game.c:3049      LDI16 RP0,0x0001
.org 0x4406
    JR +4 ; game.c:3050      JR L_312
.org 0x4408
    LDI16 RP0,0x0000 ; game.c:3052      LDI16 RP0,0x0000
.org 0x440C
    LDI R1,0x00 ; game.c:3054      LDI R1,0
.org 0x440F
    POP16 RP1 ; game.c:3055      POP16 RP1
.org 0x4411
    STX [RP1],R0 ; game.c:3056      STX [RP1],R0
.org 0x4413
    JR +35 ; game.c:3057      JR L_306
.org 0x4415
    LDXI R0,[RP3+4] ; game.c:3062      LDXI R0,[RP3+4]
.org 0x4418
    LDI R1,0x00 ; game.c:3063      LDI R1,0
.org 0x441B
    MOV16 RP2,RP0 ; game.c:3064      MOV16 RP2,RP0
.org 0x441D
    INC16 RP0 ; game.c:3065      INC16 RP0
.org 0x441F
    LDI R1,0x00 ; game.c:3066      LDI R1,0
.org 0x4422
    STXI [RP3+4],R0 ; game.c:3067      STXI [RP3+4],R0
.org 0x4425
    MOV16 RP0,RP2 ; game.c:3068      MOV16 RP0,RP2
.org 0x4427
    LDXI R0,[RP3+4] ; game.c:3070      LDXI R0,[RP3+4]
.org 0x442A
    LDI R1,0x00 ; game.c:3071      LDI R1,0
.org 0x442D
    LDI16 RP1,0x0008 ; game.c:3072      LDI16 RP1,0x0008
.org 0x4431
    CMP16 RP0,RP1 ; game.c:3073      CMP16 RP0,RP1
.org 0x4433
    BGE +3 ; game.c:3074      BGE +3
.org 0x4435
    JMP 0x431F ; game.c:3075      JMP L_304
.org 0x4438
    LDI16 RP0,0x0000 ; game.c:3079      LDI16 RP0,0
.org 0x443C
    LDI16 RP1,0x0008 ; game.c:3081      LDI16 RP1,8
.org 0x4440
    ADD16 RP3,RP1 ; game.c:3082      ADD16 RP3,RP1
.org 0x4442
    RET ; game.c:3083      RET
.org 0x4443
    HALT ; game.c:3085      HALT
.org 0x4444
    JR -3 ; game.c:3086      JR __frame_fault
.org 0x4446
    LDI16 RP2,0x0000 ; game.c:3089      LDI16 RP2,0
.org 0x444A
    SHR R3 ; game.c:3091      SHR R3
.org 0x444C
    RCR R2 ; game.c:3092      RCR R2
.org 0x444E
    BCC +2 ; game.c:3093      BCC __mul_next
.org 0x4450
    ADD16 RP2,RP0 ; game.c:3094      ADD16 RP2,RP0
.org 0x4452
    ADD16 RP0,RP0 ; game.c:3096      ADD16 RP0,RP0
.org 0x4454
    TEST R3,R3 ; game.c:3097      TEST R3,R3
.org 0x4456
    BNE -14 ; game.c:3098      BNE __mul_loop
.org 0x4458
    TEST R2,R2 ; game.c:3099      TEST R2,R2
.org 0x445A
    BNE -18 ; game.c:3100      BNE __mul_loop
.org 0x445C
    MOV16 RP0,RP2 ; game.c:3101      MOV16 RP0,RP2
.org 0x445E
    RET ; game.c:3102      RET
.org 0x445F
    PUSH16 RP3 ; game.c:3107      PUSH16 RP3
.org 0x4461
    LDI R7,0x00 ; game.c:3108      LDI R7,0
.org 0x4464
    TEST R1,R1 ; game.c:3109      TEST R1,R1
.org 0x4466
    BPL +9 ; game.c:3110      BPL __div_rhs
.org 0x4468
    NOT R0 ; game.c:3111      NOT R0
.org 0x446A
    NOT R1 ; game.c:3112      NOT R1
.org 0x446C
    INC16 RP0 ; game.c:3113      INC16 RP0
.org 0x446E
    LDI R7,0x03 ; game.c:3114      LDI R7,3
.org 0x4471
    TEST R3,R3 ; game.c:3116      TEST R3,R3
.org 0x4473
    BPL +16 ; game.c:3117      BPL __div_run
.org 0x4475
    NOT R2 ; game.c:3118      NOT R2
.org 0x4477
    NOT R3 ; game.c:3119      NOT R3
.org 0x4479
    INC16 RP1 ; game.c:3120      INC16 RP1
.org 0x447B
    XORI R7,0x01 ; game.c:3121      XORI R7,1
.org 0x447E
    JR +5 ; game.c:3122      JR __div_run
.org 0x4480
    PUSH16 RP3 ; game.c:3124      PUSH16 RP3
.org 0x4482
    LDI R7,0x00 ; game.c:3125      LDI R7,0
.org 0x4485
    MOV R6,R2 ; game.c:3127      MOV R6,R2
.org 0x4487
    OR R6,R3 ; game.c:3128      OR R6,R3
.org 0x4489
    BEQ +46 ; game.c:3129      BEQ __div_zero
.org 0x448B
    LDI R6,0x10 ; game.c:3130      LDI R6,16
.org 0x448E
    LDI16 RP2,0x0000 ; game.c:3131      LDI16 RP2,0
.org 0x4492
    ADD16 RP0,RP0 ; game.c:3133      ADD16 RP0,RP0
.org 0x4494
    ADC16 RP2,RP2 ; game.c:3134      ADC16 RP2,RP2
.org 0x4496
    CMP16 RP2,RP1 ; game.c:3135      CMP16 RP2,RP1
.org 0x4498
    BLO +4 ; game.c:3136      BLO __div_next
.org 0x449A
    SUB16 RP2,RP1 ; game.c:3137      SUB16 RP2,RP1
.org 0x449C
    INC16 RP0 ; game.c:3138      INC16 RP0
.org 0x449E
    DEC R6 ; game.c:3140      DEC R6
.org 0x44A0
    BNE -16 ; game.c:3141      BNE __div_loop
.org 0x44A2
    SHR R7 ; game.c:3142      SHR R7
.org 0x44A4
    BCC +6 ; game.c:3143      BCC __div_sign_r
.org 0x44A6
    NOT R0 ; game.c:3144      NOT R0
.org 0x44A8
    NOT R1 ; game.c:3145      NOT R1
.org 0x44AA
    INC16 RP0 ; game.c:3146      INC16 RP0
.org 0x44AC
    SHR R7 ; game.c:3148      SHR R7
.org 0x44AE
    BCC +6 ; game.c:3149      BCC __div_done
.org 0x44B0
    NOT R4 ; game.c:3150      NOT R4
.org 0x44B2
    NOT R5 ; game.c:3151      NOT R5
.org 0x44B4
    INC16 RP2 ; game.c:3152      INC16 RP2
.org 0x44B6
    POP16 RP3 ; game.c:3154      POP16 RP3
.org 0x44B8
    RET ; game.c:3155      RET
.org 0x44B9
    HALT ; game.c:3157      HALT
.org 0x44BA
    JR -3 ; game.c:3158      JR __div_zero
.org 0x44BC
    LDI16 RP1,0x0008 ; graphics.c:95      LDI16 RP1,8
.org 0x44C0
    SUB16 RP3,RP1 ; graphics.c:96      SUB16 RP3,RP1
.org 0x44C2
    LDI16 RP1,0xA000 ; graphics.c:97      LDI16 RP1,0xA000
.org 0x44C6
    CMP16 RP3,RP1 ; graphics.c:98      CMP16 RP3,RP1
.org 0x44C8
    BHS +3 ; graphics.c:99      BHS +3
.org 0x44CA
    JMP 0x5CC1 ; graphics.c:100      JMP __frame_fault
.org 0x44CD
    LDI16 RP0,0x828C ; graphics.c:102      LDI16 RP0,c_737461725F64617461
.org 0x44D1
    LDI16 RP1,0x5DFB ; graphics.c:103      LDI16 RP1,init_0
.org 0x44D5
    LDI16 RP2,0x0231 ; graphics.c:104      LDI16 RP2,561
.org 0x44D9
    PUSH16 RP3 ; graphics.c:105      PUSH16 RP3
.org 0x44DB
    LDX R6,[RP1] ; graphics.c:107      LDX R6,[RP1]
.org 0x44DD
    STX [RP0],R6 ; graphics.c:108      STX [RP0],R6
.org 0x44DF
    INC16 RP0 ; graphics.c:109      INC16 RP0
.org 0x44E1
    INC16 RP1 ; graphics.c:110      INC16 RP1
.org 0x44E3
    DEC16 RP2 ; graphics.c:111      DEC16 RP2
.org 0x44E5
    BNE -12 ; graphics.c:112      BNE L_1
.org 0x44E7
    POP16 RP3 ; graphics.c:113      POP16 RP3
.org 0x44E9
    LDI16 RP0,0x84BD ; graphics.c:115      LDI16 RP0,g_glyph_chars_865
.org 0x44ED
    LDI16 RP1,0x602C ; graphics.c:116      LDI16 RP1,init_1
.org 0x44F1
    LDI16 RP2,0x0026 ; graphics.c:117      LDI16 RP2,38
.org 0x44F5
    PUSH16 RP3 ; graphics.c:118      PUSH16 RP3
.org 0x44F7
    LDX R6,[RP1] ; graphics.c:120      LDX R6,[RP1]
.org 0x44F9
    STX [RP0],R6 ; graphics.c:121      STX [RP0],R6
.org 0x44FB
    INC16 RP0 ; graphics.c:122      INC16 RP0
.org 0x44FD
    INC16 RP1 ; graphics.c:123      INC16 RP1
.org 0x44FF
    DEC16 RP2 ; graphics.c:124      DEC16 RP2
.org 0x4501
    BNE -12 ; graphics.c:125      BNE L_2
.org 0x4503
    POP16 RP3 ; graphics.c:126      POP16 RP3
.org 0x4505
    LDI16 RP0,0x84E3 ; graphics.c:128      LDI16 RP0,g_glyph_data_903
.org 0x4509
    LDI16 RP1,0x6052 ; graphics.c:129      LDI16 RP1,init_2
.org 0x450D
    LDI16 RP2,0x0128 ; graphics.c:130      LDI16 RP2,296
.org 0x4511
    PUSH16 RP3 ; graphics.c:131      PUSH16 RP3
.org 0x4513
    LDX R6,[RP1] ; graphics.c:133      LDX R6,[RP1]
.org 0x4515
    STX [RP0],R6 ; graphics.c:134      STX [RP0],R6
.org 0x4517
    INC16 RP0 ; graphics.c:135      INC16 RP0
.org 0x4519
    INC16 RP1 ; graphics.c:136      INC16 RP1
.org 0x451B
    DEC16 RP2 ; graphics.c:137      DEC16 RP2
.org 0x451D
    BNE -12 ; graphics.c:138      BNE L_3
.org 0x451F
    POP16 RP3 ; graphics.c:139      POP16 RP3
.org 0x4521
    LDI16 RP0,0x860B ; graphics.c:141      LDI16 RP0,g_pixel_pair_1199
.org 0x4525
    LDI16 RP1,0x617A ; graphics.c:142      LDI16 RP1,init_3
.org 0x4529
    LDI16 RP2,0x0004 ; graphics.c:143      LDI16 RP2,4
.org 0x452D
    PUSH16 RP3 ; graphics.c:144      PUSH16 RP3
.org 0x452F
    LDX R6,[RP1] ; graphics.c:146      LDX R6,[RP1]
.org 0x4531
    STX [RP0],R6 ; graphics.c:147      STX [RP0],R6
.org 0x4533
    INC16 RP0 ; graphics.c:148      INC16 RP0
.org 0x4535
    INC16 RP1 ; graphics.c:149      INC16 RP1
.org 0x4537
    DEC16 RP2 ; graphics.c:150      DEC16 RP2
.org 0x4539
    BNE -12 ; graphics.c:151      BNE L_4
.org 0x453B
    POP16 RP3 ; graphics.c:152      POP16 RP3
.org 0x453D
    LDI16 RP0,0x860F ; graphics.c:154      LDI16 RP0,c_74696C655F6D6170
.org 0x4541
    LDI16 RP1,0x617E ; graphics.c:155      LDI16 RP1,init_4
.org 0x4545
    LDI16 RP2,0x004C ; graphics.c:156      LDI16 RP2,76
.org 0x4549
    PUSH16 RP3 ; graphics.c:157      PUSH16 RP3
.org 0x454B
    LDX R6,[RP1] ; graphics.c:159      LDX R6,[RP1]
.org 0x454D
    STX [RP0],R6 ; graphics.c:160      STX [RP0],R6
.org 0x454F
    INC16 RP0 ; graphics.c:161      INC16 RP0
.org 0x4551
    INC16 RP1 ; graphics.c:162      INC16 RP1
.org 0x4553
    DEC16 RP2 ; graphics.c:163      DEC16 RP2
.org 0x4555
    BNE -12 ; graphics.c:164      BNE L_5
.org 0x4557
    POP16 RP3 ; graphics.c:165      POP16 RP3
.org 0x4559
    LDI16 RP0,0x865B ; graphics.c:167      LDI16 RP0,c_70616C65747465
.org 0x455D
    LDI16 RP1,0x61CA ; graphics.c:168      LDI16 RP1,init_5
.org 0x4561
    LDI16 RP2,0x0020 ; graphics.c:169      LDI16 RP2,32
.org 0x4565
    PUSH16 RP3 ; graphics.c:170      PUSH16 RP3
.org 0x4567
    LDX R6,[RP1] ; graphics.c:172      LDX R6,[RP1]
.org 0x4569
    STX [RP0],R6 ; graphics.c:173      STX [RP0],R6
.org 0x456B
    INC16 RP0 ; graphics.c:174      INC16 RP0
.org 0x456D
    INC16 RP1 ; graphics.c:175      INC16 RP1
.org 0x456F
    DEC16 RP2 ; graphics.c:176      DEC16 RP2
.org 0x4571
    BNE -12 ; graphics.c:177      BNE L_6
.org 0x4573
    POP16 RP3 ; graphics.c:178      POP16 RP3
.org 0x4575
    LDI16 RP0,0x867B ; graphics.c:180      LDI16 RP0,g_shape_1311
.org 0x4579
    LDI16 RP1,0x61EA ; graphics.c:181      LDI16 RP1,init_6
.org 0x457D
    LDI16 RP2,0x0008 ; graphics.c:182      LDI16 RP2,8
.org 0x4581
    PUSH16 RP3 ; graphics.c:183      PUSH16 RP3
.org 0x4583
    LDX R6,[RP1] ; graphics.c:185      LDX R6,[RP1]
.org 0x4585
    STX [RP0],R6 ; graphics.c:186      STX [RP0],R6
.org 0x4587
    INC16 RP0 ; graphics.c:187      INC16 RP0
.org 0x4589
    INC16 RP1 ; graphics.c:188      INC16 RP1
.org 0x458B
    DEC16 RP2 ; graphics.c:189      DEC16 RP2
.org 0x458D
    BNE -12 ; graphics.c:190      BNE L_7
.org 0x458F
    POP16 RP3 ; graphics.c:191      POP16 RP3
.org 0x4591
    LDI16 RP0,0x8683 ; graphics.c:193      LDI16 RP0,c_7469746C655F6368617273
.org 0x4595
    LDI16 RP1,0x61F2 ; graphics.c:194      LDI16 RP1,init_7
.org 0x4599
    LDI16 RP2,0x000A ; graphics.c:195      LDI16 RP2,10
.org 0x459D
    PUSH16 RP3 ; graphics.c:196      PUSH16 RP3
.org 0x459F
    LDX R6,[RP1] ; graphics.c:198      LDX R6,[RP1]
.org 0x45A1
    STX [RP0],R6 ; graphics.c:199      STX [RP0],R6
.org 0x45A3
    INC16 RP0 ; graphics.c:200      INC16 RP0
.org 0x45A5
    INC16 RP1 ; graphics.c:201      INC16 RP1
.org 0x45A7
    DEC16 RP2 ; graphics.c:202      DEC16 RP2
.org 0x45A9
    BNE -12 ; graphics.c:203      BNE L_8
.org 0x45AB
    POP16 RP3 ; graphics.c:204      POP16 RP3
.org 0x45AD
    LDI16 RP0,0x868D ; graphics.c:206      LDI16 RP0,c_7469746C655F726F7773
.org 0x45B1
    LDI16 RP1,0x61FC ; graphics.c:207      LDI16 RP1,init_8
.org 0x45B5
    LDI16 RP2,0x003F ; graphics.c:208      LDI16 RP2,63
.org 0x45B9
    PUSH16 RP3 ; graphics.c:209      PUSH16 RP3
.org 0x45BB
    LDX R6,[RP1] ; graphics.c:211      LDX R6,[RP1]
.org 0x45BD
    STX [RP0],R6 ; graphics.c:212      STX [RP0],R6
.org 0x45BF
    INC16 RP0 ; graphics.c:213      INC16 RP0
.org 0x45C1
    INC16 RP1 ; graphics.c:214      INC16 RP1
.org 0x45C3
    DEC16 RP2 ; graphics.c:215      DEC16 RP2
.org 0x45C5
    BNE -12 ; graphics.c:216      BNE L_9
.org 0x45C7
    POP16 RP3 ; graphics.c:217      POP16 RP3
.org 0x45C9
    LDI16 RP0,0x86CC ; graphics.c:219      LDI16 RP0,c_636869636B656E5F736F75726365
.org 0x45CD
    LDI16 RP1,0x623B ; graphics.c:220      LDI16 RP1,init_9
.org 0x45D1
    LDI16 RP2,0x0008 ; graphics.c:221      LDI16 RP2,8
.org 0x45D5
    PUSH16 RP3 ; graphics.c:222      PUSH16 RP3
.org 0x45D7
    LDX R6,[RP1] ; graphics.c:224      LDX R6,[RP1]
.org 0x45D9
    STX [RP0],R6 ; graphics.c:225      STX [RP0],R6
.org 0x45DB
    INC16 RP0 ; graphics.c:226      INC16 RP0
.org 0x45DD
    INC16 RP1 ; graphics.c:227      INC16 RP1
.org 0x45DF
    DEC16 RP2 ; graphics.c:228      DEC16 RP2
.org 0x45E1
    BNE -12 ; graphics.c:229      BNE L_10
.org 0x45E3
    POP16 RP3 ; graphics.c:230      POP16 RP3
.org 0x45E5
    LDI16 RP0,0x86D4 ; graphics.c:232      LDI16 RP0,c_636869636B656E5F636F6C6F7273
.org 0x45E9
    LDI16 RP1,0x6243 ; graphics.c:233      LDI16 RP1,init_10
.org 0x45ED
    LDI16 RP2,0x0004 ; graphics.c:234      LDI16 RP2,4
.org 0x45F1
    PUSH16 RP3 ; graphics.c:235      PUSH16 RP3
.org 0x45F3
    LDX R6,[RP1] ; graphics.c:237      LDX R6,[RP1]
.org 0x45F5
    STX [RP0],R6 ; graphics.c:238      STX [RP0],R6
.org 0x45F7
    INC16 RP0 ; graphics.c:239      INC16 RP0
.org 0x45F9
    INC16 RP1 ; graphics.c:240      INC16 RP1
.org 0x45FB
    DEC16 RP2 ; graphics.c:241      DEC16 RP2
.org 0x45FD
    BNE -12 ; graphics.c:242      BNE L_11
.org 0x45FF
    POP16 RP3 ; graphics.c:243      POP16 RP3
.org 0x4601
    LDI16 RP1,0x0008 ; graphics.c:244      LDI16 RP1,8
.org 0x4605
    ADD16 RP3,RP1 ; graphics.c:245      ADD16 RP3,RP1
.org 0x4607
    RET ; graphics.c:246      RET
.org 0x4608
    LDI16 RP1,0x0008 ; graphics.c:250      LDI16 RP1,8
.org 0x460C
    SUB16 RP3,RP1 ; graphics.c:251      SUB16 RP3,RP1
.org 0x460E
    LDI16 RP1,0xA000 ; graphics.c:252      LDI16 RP1,0xA000
.org 0x4612
    CMP16 RP3,RP1 ; graphics.c:253      CMP16 RP3,RP1
.org 0x4614
    BHS +3 ; graphics.c:254      BHS +3
.org 0x4616
    JMP 0x5CC1 ; graphics.c:255      JMP __frame_fault
.org 0x4619
    LDI16 RP0,0x0000 ; graphics.c:259      LDI16 RP0,0x0000
.org 0x461D
    LDI R1,0x00 ; graphics.c:260      LDI R1,0
.org 0x4620
    ST [0x8284],R0 ; graphics.c:261      ST [g_banner_on_296+0],R0
.org 0x4624
    LDI16 RP0,0x00FF ; graphics.c:262      LDI16 RP0,0x00FF
.org 0x4628
    LDI R1,0x00 ; graphics.c:263      LDI R1,0
.org 0x462B
    ST [0x8282],R0 ; graphics.c:264      ST [g_lastlevel_294+0],R0
.org 0x462F
    LDI16 RP0,0x00FF ; graphics.c:265      LDI16 RP0,0x00FF
.org 0x4633
    LDI R1,0x00 ; graphics.c:266      LDI R1,0
.org 0x4636
    ST [0x8283],R0 ; graphics.c:267      ST [g_lastlives_295+0],R0
.org 0x463A
    LDI16 RP0,0xFFFF ; graphics.c:268      LDI16 RP0,0xFFFF
.org 0x463E
    ST16 [0x8285],RP0 ; graphics.c:269      ST16 [g_lastscore_297+0],RP0
.org 0x4642
    LDI16 RP0,0x00FF ; graphics.c:270      LDI16 RP0,0x00FF
.org 0x4646
    LDI R1,0x00 ; graphics.c:271      LDI R1,0
.org 0x4649
    ST [0x8287],R0 ; graphics.c:272      ST [g_lastcombo_299+0],R0
.org 0x464D
    LDI16 RP0,0x00FF ; graphics.c:273      LDI16 RP0,0x00FF
.org 0x4651
    LDI R1,0x00 ; graphics.c:274      LDI R1,0
.org 0x4654
    ST [0x8288],R0 ; graphics.c:275      ST [g_lastmeter_300+0],R0
.org 0x4658
    LDI16 RP0,0x00FF ; graphics.c:276      LDI16 RP0,0x00FF
.org 0x465C
    LDI R1,0x00 ; graphics.c:277      LDI R1,0
.org 0x465F
    ST [0x8289],R0 ; graphics.c:278      ST [g_lastbonus_301+0],R0
.org 0x4663
    LDI16 RP0,0x0000 ; graphics.c:279      LDI16 RP0,0x0000
.org 0x4667
    LDI R1,0x00 ; graphics.c:280      LDI R1,0
.org 0x466A
    ST [0x828A],R0 ; graphics.c:281      ST [g_lastboss_302+0],R0
.org 0x466E
    LDI16 RP0,0x0000 ; graphics.c:282      LDI16 RP0,0x0000
.org 0x4672
    LDI R1,0x00 ; graphics.c:283      LDI R1,0
.org 0x4675
    ST [0x828B],R0 ; graphics.c:284      ST [g_lastwarning_303+0],R0
.org 0x4679
    LDI16 RP0,0x0000 ; graphics.c:286      LDI16 RP0,0x0000
.org 0x467D
    LDI R1,0x00 ; graphics.c:287      LDI R1,0
.org 0x4680
    STXI [RP3+0],R0 ; graphics.c:288      STXI [RP3+0],R0
.org 0x4683
    JR +43 ; graphics.c:289      JR L_20
.org 0x4685
    LDI16 RP0,0x8258 ; graphics.c:291      LDI16 RP0,g_oldon_252
.org 0x4689
    LDXI R2,[RP3+0] ; graphics.c:292      LDXI R2,[RP3+0]
.org 0x468C
    LDI R3,0x00 ; graphics.c:293      LDI R3,0
.org 0x468F
    ADD16 RP0,RP1 ; graphics.c:294      ADD16 RP0,RP1
.org 0x4691
    PUSH16 RP0 ; graphics.c:295      PUSH16 RP0
.org 0x4693
    LDI16 RP0,0x0000 ; graphics.c:296      LDI16 RP0,0x0000
.org 0x4697
    LDI R1,0x00 ; graphics.c:297      LDI R1,0
.org 0x469A
    POP16 RP1 ; graphics.c:298      POP16 RP1
.org 0x469C
    STX [RP1],R0 ; graphics.c:299      STX [RP1],R0
.org 0x469E
    LDXI R0,[RP3+0] ; graphics.c:301      LDXI R0,[RP3+0]
.org 0x46A1
    LDI R1,0x00 ; graphics.c:302      LDI R1,0
.org 0x46A4
    MOV16 RP2,RP0 ; graphics.c:303      MOV16 RP2,RP0
.org 0x46A6
    INC16 RP0 ; graphics.c:304      INC16 RP0
.org 0x46A8
    LDI R1,0x00 ; graphics.c:305      LDI R1,0
.org 0x46AB
    STXI [RP3+0],R0 ; graphics.c:306      STXI [RP3+0],R0
.org 0x46AE
    MOV16 RP0,RP2 ; graphics.c:307      MOV16 RP0,RP2
.org 0x46B0
    LDXI R0,[RP3+0] ; graphics.c:309      LDXI R0,[RP3+0]
.org 0x46B3
    LDI R1,0x00 ; graphics.c:310      LDI R1,0
.org 0x46B6
    LDI16 RP1,0x002A ; graphics.c:311      LDI16 RP1,0x002A
.org 0x46BA
    CMP16 RP0,RP1 ; graphics.c:312      CMP16 RP0,RP1
.org 0x46BC
    BLT -57 ; graphics.c:313      BLT L_17
.org 0x46BE
    CALL 0x6AFD ; graphics.c:318      CALL c_67726170686963735F75706C6F6164
.org 0x46C1
    CALL 0x6B2F ; graphics.c:319      CALL c_626F73735F75706C6F6164
.org 0x46C4
    LDI16 RP0,0x0000 ; graphics.c:321      LDI16 RP0,0
.org 0x46C8
    LDI16 RP1,0x0008 ; graphics.c:323      LDI16 RP1,8
.org 0x46CC
    ADD16 RP3,RP1 ; graphics.c:324      ADD16 RP3,RP1
.org 0x46CE
    RET ; graphics.c:325      RET
.org 0x46CF
    LDI16 RP1,0x0010 ; graphics.c:329      LDI16 RP1,16
.org 0x46D3
    SUB16 RP3,RP1 ; graphics.c:330      SUB16 RP3,RP1
.org 0x46D5
    LDI16 RP1,0xA000 ; graphics.c:331      LDI16 RP1,0xA000
.org 0x46D9
    CMP16 RP3,RP1 ; graphics.c:332      CMP16 RP3,RP1
.org 0x46DB
    BHS +3 ; graphics.c:333      BHS +3
.org 0x46DD
    JMP 0x5CC1 ; graphics.c:334      JMP __frame_fault
.org 0x46E0
    LDS16 RP0,[SP+10] ; graphics.c:335      LDS16 RP0,[SP+10]
.org 0x46E3
    STXI [RP3+0],R0 ; graphics.c:336      STXI [RP3+0],R0
.org 0x46E6
    LDS16 RP0,[SP+8] ; graphics.c:337      LDS16 RP0,[SP+8]
.org 0x46E9
    STXI16 [RP3+1],RP0 ; graphics.c:338      STXI16 [RP3+1],RP0
.org 0x46EC
    LDS16 RP0,[SP+6] ; graphics.c:339      LDS16 RP0,[SP+6]
.org 0x46EF
    STXI16 [RP3+3],RP0 ; graphics.c:340      STXI16 [RP3+3],RP0
.org 0x46F2
    LDS16 RP0,[SP+4] ; graphics.c:341      LDS16 RP0,[SP+4]
.org 0x46F5
    STXI16 [RP3+5],RP0 ; graphics.c:342      STXI16 [RP3+5],RP0
.org 0x46F8
    LDS16 RP0,[SP+2] ; graphics.c:343      LDS16 RP0,[SP+2]
.org 0x46FB
    STXI [RP3+7],R0 ; graphics.c:344      STXI [RP3+7],R0
.org 0x46FE
    LDI16 RP0,0x0021 ; graphics.c:347      LDI16 RP0,0x0021
.org 0x4702
    LDXI R2,[RP3+0] ; graphics.c:348      LDXI R2,[RP3+0]
.org 0x4705
    LDI R3,0x00 ; graphics.c:349      LDI R3,0
.org 0x4708
    ADD16 RP0,RP1 ; graphics.c:350      ADD16 RP0,RP1
.org 0x470A
    LDI R1,0x00 ; graphics.c:351      LDI R1,0
.org 0x470D
    PUSH16 RP0 ; graphics.c:352      PUSH16 RP0
.org 0x470F
    LDXI16 RP0,[RP3+1] ; graphics.c:353      LDXI16 RP0,[RP3+1]
.org 0x4712
    PUSH16 RP0 ; graphics.c:354      PUSH16 RP0
.org 0x4714
    LDXI16 RP0,[RP3+3] ; graphics.c:355      LDXI16 RP0,[RP3+3]
.org 0x4717
    PUSH16 RP0 ; graphics.c:356      PUSH16 RP0
.org 0x4719
    LDXI16 RP0,[RP3+5] ; graphics.c:357      LDXI16 RP0,[RP3+5]
.org 0x471C
    PUSH16 RP0 ; graphics.c:358      PUSH16 RP0
.org 0x471E
    LDXI R0,[RP3+7] ; graphics.c:359      LDXI R0,[RP3+7]
.org 0x4721
    LDI R1,0x00 ; graphics.c:360      LDI R1,0
.org 0x4724
    LDI R1,0x00 ; graphics.c:361      LDI R1,0
.org 0x4727
    PUSH16 RP0 ; graphics.c:362      PUSH16 RP0
.org 0x4729
    CALL 0x5111 ; graphics.c:363      CALL fn_sprite_78
.org 0x472C
    ADJSP +10 ; graphics.c:364      ADJSP +10
.org 0x472E
    LDI16 RP0,0x0000 ; graphics.c:366      LDI16 RP0,0
.org 0x4732
    LDI16 RP1,0x0010 ; graphics.c:368      LDI16 RP1,16
.org 0x4736
    ADD16 RP3,RP1 ; graphics.c:369      ADD16 RP3,RP1
.org 0x4738
    RET ; graphics.c:370      RET
.org 0x4739
    LDI16 RP1,0x0008 ; graphics.c:374      LDI16 RP1,8
.org 0x473D
    SUB16 RP3,RP1 ; graphics.c:375      SUB16 RP3,RP1
.org 0x473F
    LDI16 RP1,0xA000 ; graphics.c:376      LDI16 RP1,0xA000
.org 0x4743
    CMP16 RP3,RP1 ; graphics.c:377      CMP16 RP3,RP1
.org 0x4745
    BHS +3 ; graphics.c:378      BHS +3
.org 0x4747
    JMP 0x5CC1 ; graphics.c:379      JMP __frame_fault
.org 0x474A
    LDS16 RP0,[SP+2] ; graphics.c:380      LDS16 RP0,[SP+2]
.org 0x474D
    STXI [RP3+0],R0 ; graphics.c:381      STXI [RP3+0],R0
.org 0x4750
    LDXI R0,[RP3+0] ; graphics.c:384      LDXI R0,[RP3+0]
.org 0x4753
    LDI R1,0x00 ; graphics.c:385      LDI R1,0
.org 0x4756
    LD R2,[0x8284] ; graphics.c:386      LD R2,[g_banner_on_296]
.org 0x475A
    LDI R3,0x00 ; graphics.c:387      LDI R3,0
.org 0x475D
    CMP16 RP0,RP1 ; graphics.c:388      CMP16 RP0,RP1
.org 0x475F
    BNE +6 ; graphics.c:389      BNE L_27
.org 0x4761
    LDI16 RP0,0x0000 ; graphics.c:391      LDI16 RP0,0
.org 0x4765
    JR +33 ; graphics.c:392      JR L_24
.org 0x4767
    LDXI R0,[RP3+0] ; graphics.c:394      LDXI R0,[RP3+0]
.org 0x476A
    LDI R1,0x00 ; graphics.c:395      LDI R1,0
.org 0x476D
    LDI R1,0x00 ; graphics.c:396      LDI R1,0
.org 0x4770
    ST [0x8284],R0 ; graphics.c:397      ST [g_banner_on_296+0],R0
.org 0x4774
    LDXI R0,[RP3+0] ; graphics.c:398      LDXI R0,[RP3+0]
.org 0x4777
    LDI R1,0x00 ; graphics.c:399      LDI R1,0
.org 0x477A
    LDI R1,0x00 ; graphics.c:400      LDI R1,0
.org 0x477D
    PUSH16 RP0 ; graphics.c:401      PUSH16 RP0
.org 0x477F
    CALL 0x6B39 ; graphics.c:402      CALL c_62616E6E65725F72656E646572
.org 0x4782
    ADJSP +2 ; graphics.c:403      ADJSP +2
.org 0x4784
    LDI16 RP0,0x0000 ; graphics.c:405      LDI16 RP0,0
.org 0x4788
    LDI16 RP1,0x0008 ; graphics.c:407      LDI16 RP1,8
.org 0x478C
    ADD16 RP3,RP1 ; graphics.c:408      ADD16 RP3,RP1
.org 0x478E
    RET ; graphics.c:409      RET
.org 0x478F
    LDI16 RP1,0x0010 ; graphics.c:413      LDI16 RP1,16
.org 0x4793
    SUB16 RP3,RP1 ; graphics.c:414      SUB16 RP3,RP1
.org 0x4795
    LDI16 RP1,0xA000 ; graphics.c:415      LDI16 RP1,0xA000
.org 0x4799
    CMP16 RP3,RP1 ; graphics.c:416      CMP16 RP3,RP1
.org 0x479B
    BHS +3 ; graphics.c:417      BHS +3
.org 0x479D
    JMP 0x5CC1 ; graphics.c:418      JMP __frame_fault
.org 0x47A0
    LDI16 RP0,0x0000 ; graphics.c:423      LDI16 RP0,0x0000
.org 0x47A4
    LDI R1,0x00 ; graphics.c:424      LDI R1,0
.org 0x47A7
    STXI [RP3+0],R0 ; graphics.c:425      STXI [RP3+0],R0
.org 0x47AA
    JMP 0x4990 ; graphics.c:426      JMP L_38
.org 0x47AD
    LD R0,[0x8028] ; graphics.c:429      LD R0,[c_626F73735F6870]
.org 0x47B1
    LDI R1,0x00 ; graphics.c:430      LDI R1,0
.org 0x47B4
    OR R0,R1 ; graphics.c:431      OR R0,R1
.org 0x47B6
    BEQ +34 ; graphics.c:432      BEQ L_42
.org 0x47B8
    LDXI R0,[RP3+0] ; graphics.c:434      LDXI R0,[RP3+0]
.org 0x47BB
    LDI R1,0x00 ; graphics.c:435      LDI R1,0
.org 0x47BE
    LDI16 RP1,0x0004 ; graphics.c:436      LDI16 RP1,0x0004
.org 0x47C2
    CMP16 RP0,RP1 ; graphics.c:437      CMP16 RP0,RP1
.org 0x47C4
    LDI16 RP0,0x0001 ; graphics.c:438      LDI16 RP0,1
.org 0x47C8
    BLT +4 ; graphics.c:439      BLT +4
.org 0x47CA
    LDI16 RP0,0x0000 ; graphics.c:440      LDI16 RP0,0
.org 0x47CE
    OR R0,R1 ; graphics.c:441      OR R0,R1
.org 0x47D0
    LDI16 RP0,0x0000 ; graphics.c:442      LDI16 RP0,0
.org 0x47D4
    BEQ +2 ; graphics.c:443      BEQ +2
.org 0x47D6
    INC16 RP0 ; graphics.c:444      INC16 RP0
.org 0x47D8
    JR +4 ; graphics.c:445      JR L_43
.org 0x47DA
    LDI16 RP0,0x0000 ; graphics.c:447      LDI16 RP0,0
.org 0x47DE
    OR R0,R1 ; graphics.c:449      OR R0,R1
.org 0x47E0
    BNE +3 ; graphics.c:450      BNE +3
.org 0x47E2
    JMP 0x486F ; graphics.c:451      JMP L_40
.org 0x47E5
    LDXI R0,[RP3+0] ; graphics.c:452      LDXI R0,[RP3+0]
.org 0x47E8
    LDI R1,0x00 ; graphics.c:453      LDI R1,0
.org 0x47EB
    LDI R1,0x00 ; graphics.c:454      LDI R1,0
.org 0x47EE
    PUSH16 RP0 ; graphics.c:455      PUSH16 RP0
.org 0x47F0
    LD16 RP0,[0x802D] ; graphics.c:456      LD16 RP0,[c_626F73735F78]
.org 0x47F4
    PUSH16 RP0 ; graphics.c:457      PUSH16 RP0
.org 0x47F6
    LDXI R0,[RP3+0] ; graphics.c:458      LDXI R0,[RP3+0]
.org 0x47F9
    LDI R1,0x00 ; graphics.c:459      LDI R1,0
.org 0x47FC
    ANDI R0,0x01 ; graphics.c:460      ANDI R0,1
.org 0x47FF
    LDI R1,0x00 ; graphics.c:461      LDI R1,0
.org 0x4802
    SHL R0 ; graphics.c:462      SHL R0
.org 0x4804
    RCL R1 ; graphics.c:463      RCL R1
.org 0x4806
    SHL R0 ; graphics.c:464      SHL R0
.org 0x4808
    RCL R1 ; graphics.c:465      RCL R1
.org 0x480A
    SHL R0 ; graphics.c:466      SHL R0
.org 0x480C
    RCL R1 ; graphics.c:467      RCL R1
.org 0x480E
    SHL R0 ; graphics.c:468      SHL R0
.org 0x4810
    RCL R1 ; graphics.c:469      RCL R1
.org 0x4812
    MOV16 RP1,RP0 ; graphics.c:470      MOV16 RP1,RP0
.org 0x4814
    POP16 RP0 ; graphics.c:471      POP16 RP0
.org 0x4816
    ADD16 RP0,RP1 ; graphics.c:472      ADD16 RP0,RP1
.org 0x4818
    PUSH16 RP0 ; graphics.c:473      PUSH16 RP0
.org 0x481A
    LD16 RP0,[0x802F] ; graphics.c:474      LD16 RP0,[c_626F73735F79]
.org 0x481E
    PUSH16 RP0 ; graphics.c:475      PUSH16 RP0
.org 0x4820
    LDXI R0,[RP3+0] ; graphics.c:476      LDXI R0,[RP3+0]
.org 0x4823
    LDI R1,0x00 ; graphics.c:477      LDI R1,0
.org 0x4826
    SAR R1 ; graphics.c:478      SAR R1
.org 0x4828
    RCR R0 ; graphics.c:479      RCR R0
.org 0x482A
    SHL R0 ; graphics.c:480      SHL R0
.org 0x482C
    RCL R1 ; graphics.c:481      RCL R1
.org 0x482E
    SHL R0 ; graphics.c:482      SHL R0
.org 0x4830
    RCL R1 ; graphics.c:483      RCL R1
.org 0x4832
    SHL R0 ; graphics.c:484      SHL R0
.org 0x4834
    RCL R1 ; graphics.c:485      RCL R1
.org 0x4836
    SHL R0 ; graphics.c:486      SHL R0
.org 0x4838
    RCL R1 ; graphics.c:487      RCL R1
.org 0x483A
    MOV16 RP1,RP0 ; graphics.c:488      MOV16 RP1,RP0
.org 0x483C
    POP16 RP0 ; graphics.c:489      POP16 RP0
.org 0x483E
    ADD16 RP0,RP1 ; graphics.c:490      ADD16 RP0,RP1
.org 0x4840
    PUSH16 RP0 ; graphics.c:491      PUSH16 RP0
.org 0x4842
    LDI16 RP0,0x8068 ; graphics.c:492      LDI16 RP0,0x8068
.org 0x4846
    PUSH16 RP0 ; graphics.c:493      PUSH16 RP0
.org 0x4848
    LDXI R0,[RP3+0] ; graphics.c:494      LDXI R0,[RP3+0]
.org 0x484B
    LDI R1,0x00 ; graphics.c:495      LDI R1,0
.org 0x484E
    SHL R0 ; graphics.c:496      SHL R0
.org 0x4850
    RCL R1 ; graphics.c:497      RCL R1
.org 0x4852
    SHL R0 ; graphics.c:498      SHL R0
.org 0x4854
    RCL R1 ; graphics.c:499      RCL R1
.org 0x4856
    MOV16 RP1,RP0 ; graphics.c:500      MOV16 RP1,RP0
.org 0x4858
    POP16 RP0 ; graphics.c:501      POP16 RP0
.org 0x485A
    ADD16 RP0,RP1 ; graphics.c:502      ADD16 RP0,RP1
.org 0x485C
    PUSH16 RP0 ; graphics.c:503      PUSH16 RP0
.org 0x485E
    LDI16 RP0,0x0003 ; graphics.c:504      LDI16 RP0,0x0003
.org 0x4862
    LDI R1,0x00 ; graphics.c:505      LDI R1,0
.org 0x4865
    PUSH16 RP0 ; graphics.c:506      PUSH16 RP0
.org 0x4867
    CALL 0x5111 ; graphics.c:507      CALL fn_sprite_78
.org 0x486A
    ADJSP +10 ; graphics.c:508      ADJSP +10
.org 0x486C
    JMP 0x497E ; graphics.c:509      JMP L_36
.org 0x486F
    LDI16 RP0,0x806C ; graphics.c:513      LDI16 RP0,c_636869636B656E73
.org 0x4873
    LDXI R2,[RP3+0] ; graphics.c:514      LDXI R2,[RP3+0]
.org 0x4876
    LDI R3,0x00 ; graphics.c:515      LDI R3,0
.org 0x4879
    ADD16 RP1,RP1 ; graphics.c:516      ADD16 RP1,RP1
.org 0x487B
    ADD16 RP1,RP1 ; graphics.c:517      ADD16 RP1,RP1
.org 0x487D
    ADD16 RP1,RP1 ; graphics.c:518      ADD16 RP1,RP1
.org 0x487F
    ADD16 RP0,RP1 ; graphics.c:519      ADD16 RP0,RP1
.org 0x4881
    LDI16 RP1,0x0006 ; graphics.c:520      LDI16 RP1,6
.org 0x4885
    ADD16 RP0,RP1 ; graphics.c:521      ADD16 RP0,RP1
.org 0x4887
    LDX R0,[RP0] ; graphics.c:522      LDX R0,[RP0]
.org 0x4889
    LDI R1,0x00 ; graphics.c:523      LDI R1,0
.org 0x488C
    OR R0,R1 ; graphics.c:524      OR R0,R1
.org 0x488E
    BEQ +92 ; graphics.c:525      BEQ L_45
.org 0x4890
    LDI16 RP0,0x8048 ; graphics.c:527      LDI16 RP0,0x8048
.org 0x4894
    PUSH16 RP0 ; graphics.c:528      PUSH16 RP0
.org 0x4896
    LDI16 RP0,0x806C ; graphics.c:529      LDI16 RP0,c_636869636B656E73
.org 0x489A
    LDXI R2,[RP3+0] ; graphics.c:530      LDXI R2,[RP3+0]
.org 0x489D
    LDI R3,0x00 ; graphics.c:531      LDI R3,0
.org 0x48A0
    ADD16 RP1,RP1 ; graphics.c:532      ADD16 RP1,RP1
.org 0x48A2
    ADD16 RP1,RP1 ; graphics.c:533      ADD16 RP1,RP1
.org 0x48A4
    ADD16 RP1,RP1 ; graphics.c:534      ADD16 RP1,RP1
.org 0x48A6
    ADD16 RP0,RP1 ; graphics.c:535      ADD16 RP0,RP1
.org 0x48A8
    LDI16 RP1,0x0006 ; graphics.c:536      LDI16 RP1,6
.org 0x48AC
    ADD16 RP0,RP1 ; graphics.c:537      ADD16 RP0,RP1
.org 0x48AE
    LDX R0,[RP0] ; graphics.c:538      LDX R0,[RP0]
.org 0x48B0
    LDI R1,0x00 ; graphics.c:539      LDI R1,0
.org 0x48B3
    DEC16 RP0 ; graphics.c:540      DEC16 RP0
.org 0x48B5
    SHL R0 ; graphics.c:541      SHL R0
.org 0x48B7
    RCL R1 ; graphics.c:542      RCL R1
.org 0x48B9
    SHL R0 ; graphics.c:543      SHL R0
.org 0x48BB
    RCL R1 ; graphics.c:544      RCL R1
.org 0x48BD
    SHL R0 ; graphics.c:545      SHL R0
.org 0x48BF
    RCL R1 ; graphics.c:546      RCL R1
.org 0x48C1
    MOV16 RP1,RP0 ; graphics.c:547      MOV16 RP1,RP0
.org 0x48C3
    POP16 RP0 ; graphics.c:548      POP16 RP0
.org 0x48C5
    ADD16 RP0,RP1 ; graphics.c:549      ADD16 RP0,RP1
.org 0x48C7
    PUSH16 RP0 ; graphics.c:550      PUSH16 RP0
.org 0x48C9
    LD16 RP0,[0x814F] ; graphics.c:551      LD16 RP0,[c_7469636B]
.org 0x48CD
    ANDI R0,0x08 ; graphics.c:552      ANDI R0,8
.org 0x48D0
    LDI R1,0x00 ; graphics.c:553      LDI R1,0
.org 0x48D3
    OR R0,R1 ; graphics.c:554      OR R0,R1
.org 0x48D5
    BEQ +6 ; graphics.c:555      BEQ L_47
.org 0x48D7
    LDI16 RP0,0x0004 ; graphics.c:557      LDI16 RP0,0x0004
.org 0x48DB
    JR +4 ; graphics.c:558      JR L_48
.org 0x48DD
    LDI16 RP0,0x0000 ; graphics.c:560      LDI16 RP0,0x0000
.org 0x48E1
    MOV16 RP1,RP0 ; graphics.c:562      MOV16 RP1,RP0
.org 0x48E3
    POP16 RP0 ; graphics.c:563      POP16 RP0
.org 0x48E5
    ADD16 RP0,RP1 ; graphics.c:564      ADD16 RP0,RP1
.org 0x48E7
    STXI16 [RP3+1],RP0 ; graphics.c:565      STXI16 [RP3+1],RP0
.org 0x48EA
    JR +27 ; graphics.c:566      JR L_46
.org 0x48EC
    LD16 RP0,[0x814F] ; graphics.c:569      LD16 RP0,[c_7469636B]
.org 0x48F0
    ANDI R0,0x08 ; graphics.c:570      ANDI R0,8
.org 0x48F3
    LDI R1,0x00 ; graphics.c:571      LDI R1,0
.org 0x48F6
    OR R0,R1 ; graphics.c:572      OR R0,R1
.org 0x48F8
    BEQ +6 ; graphics.c:573      BEQ L_49
.org 0x48FA
    LDI16 RP0,0x8010 ; graphics.c:575      LDI16 RP0,0x8010
.org 0x48FE
    JR +4 ; graphics.c:576      JR L_50
.org 0x4900
    LDI16 RP0,0x8008 ; graphics.c:578      LDI16 RP0,0x8008
.org 0x4904
    STXI16 [RP3+1],RP0 ; graphics.c:580      STXI16 [RP3+1],RP0
.org 0x4907
    LDXI R0,[RP3+0] ; graphics.c:583      LDXI R0,[RP3+0]
.org 0x490A
    LDI R1,0x00 ; graphics.c:584      LDI R1,0
.org 0x490D
    LDI R1,0x00 ; graphics.c:585      LDI R1,0
.org 0x4910
    PUSH16 RP0 ; graphics.c:586      PUSH16 RP0
.org 0x4912
    LDI16 RP0,0x806C ; graphics.c:587      LDI16 RP0,c_636869636B656E73
.org 0x4916
    LDXI R2,[RP3+0] ; graphics.c:588      LDXI R2,[RP3+0]
.org 0x4919
    LDI R3,0x00 ; graphics.c:589      LDI R3,0
.org 0x491C
    ADD16 RP1,RP1 ; graphics.c:590      ADD16 RP1,RP1
.org 0x491E
    ADD16 RP1,RP1 ; graphics.c:591      ADD16 RP1,RP1
.org 0x4920
    ADD16 RP1,RP1 ; graphics.c:592      ADD16 RP1,RP1
.org 0x4922
    ADD16 RP0,RP1 ; graphics.c:593      ADD16 RP0,RP1
.org 0x4924
    LDX16 RP0,[RP0] ; graphics.c:594      LDX16 RP0,[RP0]
.org 0x4926
    PUSH16 RP0 ; graphics.c:595      PUSH16 RP0
.org 0x4928
    LDI16 RP0,0x806C ; graphics.c:596      LDI16 RP0,c_636869636B656E73
.org 0x492C
    LDXI R2,[RP3+0] ; graphics.c:597      LDXI R2,[RP3+0]
.org 0x492F
    LDI R3,0x00 ; graphics.c:598      LDI R3,0
.org 0x4932
    ADD16 RP1,RP1 ; graphics.c:599      ADD16 RP1,RP1
.org 0x4934
    ADD16 RP1,RP1 ; graphics.c:600      ADD16 RP1,RP1
.org 0x4936
    ADD16 RP1,RP1 ; graphics.c:601      ADD16 RP1,RP1
.org 0x4938
    ADD16 RP0,RP1 ; graphics.c:602      ADD16 RP0,RP1
.org 0x493A
    LDI16 RP1,0x0002 ; graphics.c:603      LDI16 RP1,2
.org 0x493E
    ADD16 RP0,RP1 ; graphics.c:604      ADD16 RP0,RP1
.org 0x4940
    LDX16 RP0,[RP0] ; graphics.c:605      LDX16 RP0,[RP0]
.org 0x4942
    PUSH16 RP0 ; graphics.c:606      PUSH16 RP0
.org 0x4944
    LDXI16 RP0,[RP3+1] ; graphics.c:607      LDXI16 RP0,[RP3+1]
.org 0x4947
    PUSH16 RP0 ; graphics.c:608      PUSH16 RP0
.org 0x4949
    LDI16 RP0,0x806C ; graphics.c:609      LDI16 RP0,c_636869636B656E73
.org 0x494D
    LDXI R2,[RP3+0] ; graphics.c:610      LDXI R2,[RP3+0]
.org 0x4950
    LDI R3,0x00 ; graphics.c:611      LDI R3,0
.org 0x4953
    ADD16 RP1,RP1 ; graphics.c:612      ADD16 RP1,RP1
.org 0x4955
    ADD16 RP1,RP1 ; graphics.c:613      ADD16 RP1,RP1
.org 0x4957
    ADD16 RP1,RP1 ; graphics.c:614      ADD16 RP1,RP1
.org 0x4959
    ADD16 RP0,RP1 ; graphics.c:615      ADD16 RP0,RP1
.org 0x495B
    LDI16 RP1,0x0004 ; graphics.c:616      LDI16 RP1,4
.org 0x495F
    ADD16 RP0,RP1 ; graphics.c:617      ADD16 RP0,RP1
.org 0x4961
    LDX R0,[RP0] ; graphics.c:618      LDX R0,[RP0]
.org 0x4963
    LDI R1,0x00 ; graphics.c:619      LDI R1,0
.org 0x4966
    OR R0,R1 ; graphics.c:620      OR R0,R1
.org 0x4968
    BEQ +6 ; graphics.c:621      BEQ L_51
.org 0x496A
    LDI16 RP0,0x0003 ; graphics.c:623      LDI16 RP0,0x0003
.org 0x496E
    JR +4 ; graphics.c:624      JR L_52
.org 0x4970
    LDI16 RP0,0x0000 ; graphics.c:626      LDI16 RP0,0x0000
.org 0x4974
    LDI R1,0x00 ; graphics.c:628      LDI R1,0
.org 0x4977
    PUSH16 RP0 ; graphics.c:629      PUSH16 RP0
.org 0x4979
    CALL 0x5111 ; graphics.c:630      CALL fn_sprite_78
.org 0x497C
    ADJSP +10 ; graphics.c:631      ADJSP +10
.org 0x497E
    LDXI R0,[RP3+0] ; graphics.c:635      LDXI R0,[RP3+0]
.org 0x4981
    LDI R1,0x00 ; graphics.c:636      LDI R1,0
.org 0x4984
    MOV16 RP2,RP0 ; graphics.c:637      MOV16 RP2,RP0
.org 0x4986
    INC16 RP0 ; graphics.c:638      INC16 RP0
.org 0x4988
    LDI R1,0x00 ; graphics.c:639      LDI R1,0
.org 0x498B
    STXI [RP3+0],R0 ; graphics.c:640      STXI [RP3+0],R0
.org 0x498E
    MOV16 RP0,RP2 ; graphics.c:641      MOV16 RP0,RP2
.org 0x4990
    LDXI R0,[RP3+0] ; graphics.c:643      LDXI R0,[RP3+0]
.org 0x4993
    LDI R1,0x00 ; graphics.c:644      LDI R1,0
.org 0x4996
    LDI16 RP1,0x000C ; graphics.c:645      LDI16 RP1,0x000C
.org 0x499A
    CMP16 RP0,RP1 ; graphics.c:646      CMP16 RP0,RP1
.org 0x499C
    BGE +3 ; graphics.c:647      BGE +3
.org 0x499E
    JMP 0x47AD ; graphics.c:648      JMP L_35
.org 0x49A1
    LDI16 RP0,0x000C ; graphics.c:652      LDI16 RP0,0x000C
.org 0x49A5
    LDI R1,0x00 ; graphics.c:653      LDI R1,0
.org 0x49A8
    PUSH16 RP0 ; graphics.c:654      PUSH16 RP0
.org 0x49AA
    LD16 RP0,[0x8144] ; graphics.c:655      LD16 RP0,[c_706C617965725F78]
.org 0x49AE
    PUSH16 RP0 ; graphics.c:656      PUSH16 RP0
.org 0x49B0
    LDI16 RP0,0x00CE ; graphics.c:657      LDI16 RP0,0x00CE
.org 0x49B4
    PUSH16 RP0 ; graphics.c:658      PUSH16 RP0
.org 0x49B6
    LD16 RP0,[0x814F] ; graphics.c:659      LD16 RP0,[c_7469636B]
.org 0x49BA
    ANDI R0,0x04 ; graphics.c:660      ANDI R0,4
.org 0x49BD
    LDI R1,0x00 ; graphics.c:661      LDI R1,0
.org 0x49C0
    OR R0,R1 ; graphics.c:662      OR R0,R1
.org 0x49C2
    BEQ +6 ; graphics.c:663      BEQ L_53
.org 0x49C4
    LDI16 RP0,0x8014 ; graphics.c:665      LDI16 RP0,0x8014
.org 0x49C8
    JR +4 ; graphics.c:666      JR L_54
.org 0x49CA
    LDI16 RP0,0x800C ; graphics.c:668      LDI16 RP0,0x800C
.org 0x49CE
    PUSH16 RP0 ; graphics.c:670      PUSH16 RP0
.org 0x49D0
    LD R0,[0x8149] ; graphics.c:671      LD R0,[c_6D6F6465]
.org 0x49D4
    LDI R1,0x00 ; graphics.c:672      LDI R1,0
.org 0x49D7
    LDI16 RP1,0x0001 ; graphics.c:673      LDI16 RP1,0x0001
.org 0x49DB
    CMP16 RP0,RP1 ; graphics.c:674      CMP16 RP0,RP1
.org 0x49DD
    BEQ +35 ; graphics.c:675      BEQ L_59
.org 0x49DF
    LD R0,[0x8149] ; graphics.c:677      LD R0,[c_6D6F6465]
.org 0x49E3
    LDI R1,0x00 ; graphics.c:678      LDI R1,0
.org 0x49E6
    LDI16 RP1,0x0004 ; graphics.c:679      LDI16 RP1,0x0004
.org 0x49EA
    CMP16 RP0,RP1 ; graphics.c:680      CMP16 RP0,RP1
.org 0x49EC
    LDI16 RP0,0x0001 ; graphics.c:681      LDI16 RP0,1
.org 0x49F0
    BEQ +4 ; graphics.c:682      BEQ +4
.org 0x49F2
    LDI16 RP0,0x0000 ; graphics.c:683      LDI16 RP0,0
.org 0x49F6
    OR R0,R1 ; graphics.c:684      OR R0,R1
.org 0x49F8
    LDI16 RP0,0x0000 ; graphics.c:685      LDI16 RP0,0
.org 0x49FC
    BEQ +2 ; graphics.c:686      BEQ +2
.org 0x49FE
    INC16 RP0 ; graphics.c:687      INC16 RP0
.org 0x4A00
    JR +4 ; graphics.c:688      JR L_60
.org 0x4A02
    LDI16 RP0,0x0001 ; graphics.c:690      LDI16 RP0,1
.org 0x4A06
    OR R0,R1 ; graphics.c:692      OR R0,R1
.org 0x4A08
    BEQ +86 ; graphics.c:693      BEQ L_57
.org 0x4A0A
    LD R0,[0x814A] ; graphics.c:695      LD R0,[c_696E76756C6E]
.org 0x4A0E
    LDI R1,0x00 ; graphics.c:696      LDI R1,0
.org 0x4A11
    OR R0,R1 ; graphics.c:697      OR R0,R1
.org 0x4A13
    LDI16 RP0,0x0000 ; graphics.c:698      LDI16 RP0,0
.org 0x4A17
    BNE +2 ; graphics.c:699      BNE +2
.org 0x4A19
    INC16 RP0 ; graphics.c:700      INC16 RP0
.org 0x4A1B
    OR R0,R1 ; graphics.c:701      OR R0,R1
.org 0x4A1D
    BNE +22 ; graphics.c:702      BNE L_63
.org 0x4A1F
    LD16 RP0,[0x814F] ; graphics.c:704      LD16 RP0,[c_7469636B]
.org 0x4A23
    ANDI R0,0x02 ; graphics.c:705      ANDI R0,2
.org 0x4A26
    LDI R1,0x00 ; graphics.c:706      LDI R1,0
.org 0x4A29
    OR R0,R1 ; graphics.c:707      OR R0,R1
.org 0x4A2B
    LDI16 RP0,0x0000 ; graphics.c:708      LDI16 RP0,0
.org 0x4A2F
    BEQ +2 ; graphics.c:709      BEQ +2
.org 0x4A31
    INC16 RP0 ; graphics.c:710      INC16 RP0
.org 0x4A33
    JR +4 ; graphics.c:711      JR L_64
.org 0x4A35
    LDI16 RP0,0x0001 ; graphics.c:713      LDI16 RP0,1
.org 0x4A39
    OR R0,R1 ; graphics.c:715      OR R0,R1
.org 0x4A3B
    BNE +19 ; graphics.c:716      BNE L_61
.org 0x4A3D
    LD R0,[0x8151] ; graphics.c:718      LD R0,[c_7472616E736974696F6E]
.org 0x4A41
    LDI R1,0x00 ; graphics.c:719      LDI R1,0
.org 0x4A44
    OR R0,R1 ; graphics.c:720      OR R0,R1
.org 0x4A46
    LDI16 RP0,0x0000 ; graphics.c:721      LDI16 RP0,0
.org 0x4A4A
    BEQ +2 ; graphics.c:722      BEQ +2
.org 0x4A4C
    INC16 RP0 ; graphics.c:723      INC16 RP0
.org 0x4A4E
    JR +4 ; graphics.c:724      JR L_62
.org 0x4A50
    LDI16 RP0,0x0001 ; graphics.c:726      LDI16 RP0,1
.org 0x4A54
    OR R0,R1 ; graphics.c:728      OR R0,R1
.org 0x4A56
    LDI16 RP0,0x0000 ; graphics.c:729      LDI16 RP0,0
.org 0x4A5A
    BEQ +2 ; graphics.c:730      BEQ +2
.org 0x4A5C
    INC16 RP0 ; graphics.c:731      INC16 RP0
.org 0x4A5E
    JR +4 ; graphics.c:732      JR L_58
.org 0x4A60
    LDI16 RP0,0x0000 ; graphics.c:734      LDI16 RP0,0
.org 0x4A64
    OR R0,R1 ; graphics.c:736      OR R0,R1
.org 0x4A66
    BEQ +6 ; graphics.c:737      BEQ L_55
.org 0x4A68
    LDI16 RP0,0x0003 ; graphics.c:739      LDI16 RP0,0x0003
.org 0x4A6C
    JR +4 ; graphics.c:740      JR L_56
.org 0x4A6E
    LDI16 RP0,0x0000 ; graphics.c:742      LDI16 RP0,0x0000
.org 0x4A72
    LDI R1,0x00 ; graphics.c:744      LDI R1,0
.org 0x4A75
    PUSH16 RP0 ; graphics.c:745      PUSH16 RP0
.org 0x4A77
    CALL 0x5111 ; graphics.c:746      CALL fn_sprite_78
.org 0x4A7A
    ADJSP +10 ; graphics.c:747      ADJSP +10
.org 0x4A7C
    LDI16 RP0,0x0000 ; graphics.c:749      LDI16 RP0,0x0000
.org 0x4A80
    LDI R1,0x00 ; graphics.c:750      LDI R1,0
.org 0x4A83
    STXI [RP3+0],R0 ; graphics.c:751      STXI [RP3+0],R0
.org 0x4A86
    JMP 0x4B34 ; graphics.c:752      JMP L_69
.org 0x4A89
    LDI16 RP0,0x000D ; graphics.c:754      LDI16 RP0,0x000D
.org 0x4A8D
    LDXI R2,[RP3+0] ; graphics.c:755      LDXI R2,[RP3+0]
.org 0x4A90
    LDI R3,0x00 ; graphics.c:756      LDI R3,0
.org 0x4A93
    ADD16 RP0,RP1 ; graphics.c:757      ADD16 RP0,RP1
.org 0x4A95
    LDI R1,0x00 ; graphics.c:758      LDI R1,0
.org 0x4A98
    PUSH16 RP0 ; graphics.c:759      PUSH16 RP0
.org 0x4A9A
    LDI16 RP0,0x80CC ; graphics.c:760      LDI16 RP0,c_73686F7473
.org 0x4A9E
    LDXI R2,[RP3+0] ; graphics.c:761      LDXI R2,[RP3+0]
.org 0x4AA1
    LDI R3,0x00 ; graphics.c:762      LDI R3,0
.org 0x4AA4
    PUSH16 RP0 ; graphics.c:763      PUSH16 RP0
.org 0x4AA6
    MOV16 RP0,RP1 ; graphics.c:764      MOV16 RP0,RP1
.org 0x4AA8
    LDI16 RP1,0x0006 ; graphics.c:765      LDI16 RP1,6
.org 0x4AAC
    CALL 0x5CC4 ; graphics.c:766      CALL __mul
.org 0x4AAF
    MOV16 RP1,RP0 ; graphics.c:767      MOV16 RP1,RP0
.org 0x4AB1
    POP16 RP0 ; graphics.c:768      POP16 RP0
.org 0x4AB3
    ADD16 RP0,RP1 ; graphics.c:769      ADD16 RP0,RP1
.org 0x4AB5
    LDX16 RP0,[RP0] ; graphics.c:770      LDX16 RP0,[RP0]
.org 0x4AB7
    PUSH16 RP0 ; graphics.c:771      PUSH16 RP0
.org 0x4AB9
    LDI16 RP0,0x80CC ; graphics.c:772      LDI16 RP0,c_73686F7473
.org 0x4ABD
    LDXI R2,[RP3+0] ; graphics.c:773      LDXI R2,[RP3+0]
.org 0x4AC0
    LDI R3,0x00 ; graphics.c:774      LDI R3,0
.org 0x4AC3
    PUSH16 RP0 ; graphics.c:775      PUSH16 RP0
.org 0x4AC5
    MOV16 RP0,RP1 ; graphics.c:776      MOV16 RP0,RP1
.org 0x4AC7
    LDI16 RP1,0x0006 ; graphics.c:777      LDI16 RP1,6
.org 0x4ACB
    CALL 0x5CC4 ; graphics.c:778      CALL __mul
.org 0x4ACE
    MOV16 RP1,RP0 ; graphics.c:779      MOV16 RP1,RP0
.org 0x4AD0
    POP16 RP0 ; graphics.c:780      POP16 RP0
.org 0x4AD2
    ADD16 RP0,RP1 ; graphics.c:781      ADD16 RP0,RP1
.org 0x4AD4
    LDI16 RP1,0x0002 ; graphics.c:782      LDI16 RP1,2
.org 0x4AD8
    ADD16 RP0,RP1 ; graphics.c:783      ADD16 RP0,RP1
.org 0x4ADA
    LDX16 RP0,[RP0] ; graphics.c:784      LDX16 RP0,[RP0]
.org 0x4ADC
    PUSH16 RP0 ; graphics.c:785      PUSH16 RP0
.org 0x4ADE
    LDI16 RP0,0x8004 ; graphics.c:786      LDI16 RP0,0x8004
.org 0x4AE2
    PUSH16 RP0 ; graphics.c:787      PUSH16 RP0
.org 0x4AE4
    LDI16 RP0,0x80CC ; graphics.c:788      LDI16 RP0,c_73686F7473
.org 0x4AE8
    LDXI R2,[RP3+0] ; graphics.c:789      LDXI R2,[RP3+0]
.org 0x4AEB
    LDI R3,0x00 ; graphics.c:790      LDI R3,0
.org 0x4AEE
    PUSH16 RP0 ; graphics.c:791      PUSH16 RP0
.org 0x4AF0
    MOV16 RP0,RP1 ; graphics.c:792      MOV16 RP0,RP1
.org 0x4AF2
    LDI16 RP1,0x0006 ; graphics.c:793      LDI16 RP1,6
.org 0x4AF6
    CALL 0x5CC4 ; graphics.c:794      CALL __mul
.org 0x4AF9
    MOV16 RP1,RP0 ; graphics.c:795      MOV16 RP1,RP0
.org 0x4AFB
    POP16 RP0 ; graphics.c:796      POP16 RP0
.org 0x4AFD
    ADD16 RP0,RP1 ; graphics.c:797      ADD16 RP0,RP1
.org 0x4AFF
    LDI16 RP1,0x0004 ; graphics.c:798      LDI16 RP1,4
.org 0x4B03
    ADD16 RP0,RP1 ; graphics.c:799      ADD16 RP0,RP1
.org 0x4B05
    LDX R0,[RP0] ; graphics.c:800      LDX R0,[RP0]
.org 0x4B07
    LDI R1,0x00 ; graphics.c:801      LDI R1,0
.org 0x4B0A
    OR R0,R1 ; graphics.c:802      OR R0,R1
.org 0x4B0C
    BEQ +6 ; graphics.c:803      BEQ L_70
.org 0x4B0E
    LDI16 RP0,0x0001 ; graphics.c:805      LDI16 RP0,0x0001
.org 0x4B12
    JR +4 ; graphics.c:806      JR L_71
.org 0x4B14
    LDI16 RP0,0x0000 ; graphics.c:808      LDI16 RP0,0x0000
.org 0x4B18
    LDI R1,0x00 ; graphics.c:810      LDI R1,0
.org 0x4B1B
    PUSH16 RP0 ; graphics.c:811      PUSH16 RP0
.org 0x4B1D
    CALL 0x5111 ; graphics.c:812      CALL fn_sprite_78
.org 0x4B20
    ADJSP +10 ; graphics.c:813      ADJSP +10
.org 0x4B22
    LDXI R0,[RP3+0] ; graphics.c:815      LDXI R0,[RP3+0]
.org 0x4B25
    LDI R1,0x00 ; graphics.c:816      LDI R1,0
.org 0x4B28
    MOV16 RP2,RP0 ; graphics.c:817      MOV16 RP2,RP0
.org 0x4B2A
    INC16 RP0 ; graphics.c:818      INC16 RP0
.org 0x4B2C
    LDI R1,0x00 ; graphics.c:819      LDI R1,0
.org 0x4B2F
    STXI [RP3+0],R0 ; graphics.c:820      STXI [RP3+0],R0
.org 0x4B32
    MOV16 RP0,RP2 ; graphics.c:821      MOV16 RP0,RP2
.org 0x4B34
    LDXI R0,[RP3+0] ; graphics.c:823      LDXI R0,[RP3+0]
.org 0x4B37
    LDI R1,0x00 ; graphics.c:824      LDI R1,0
.org 0x4B3A
    LDI16 RP1,0x000C ; graphics.c:825      LDI16 RP1,0x000C
.org 0x4B3E
    CMP16 RP0,RP1 ; graphics.c:826      CMP16 RP0,RP1
.org 0x4B40
    BGE +3 ; graphics.c:827      BGE +3
.org 0x4B42
    JMP 0x4A89 ; graphics.c:828      JMP L_66
.org 0x4B45
    LDI16 RP0,0x0000 ; graphics.c:832      LDI16 RP0,0x0000
.org 0x4B49
    LDI R1,0x00 ; graphics.c:833      LDI R1,0
.org 0x4B4C
    STXI [RP3+0],R0 ; graphics.c:834      STXI [RP3+0],R0
.org 0x4B4F
    JMP 0x4C9B ; graphics.c:835      JMP L_76
.org 0x4B52
    LDI16 RP0,0x0019 ; graphics.c:837      LDI16 RP0,0x0019
.org 0x4B56
    LDXI R2,[RP3+0] ; graphics.c:838      LDXI R2,[RP3+0]
.org 0x4B59
    LDI R3,0x00 ; graphics.c:839      LDI R3,0
.org 0x4B5C
    ADD16 RP0,RP1 ; graphics.c:840      ADD16 RP0,RP1
.org 0x4B5E
    LDI R1,0x00 ; graphics.c:841      LDI R1,0
.org 0x4B61
    PUSH16 RP0 ; graphics.c:842      PUSH16 RP0
.org 0x4B63
    LDI16 RP0,0x8114 ; graphics.c:843      LDI16 RP0,c_64726F7073
.org 0x4B67
    LDXI R2,[RP3+0] ; graphics.c:844      LDXI R2,[RP3+0]
.org 0x4B6A
    LDI R3,0x00 ; graphics.c:845      LDI R3,0
.org 0x4B6D
    PUSH16 RP0 ; graphics.c:846      PUSH16 RP0
.org 0x4B6F
    MOV16 RP0,RP1 ; graphics.c:847      MOV16 RP0,RP1
.org 0x4B71
    LDI16 RP1,0x0006 ; graphics.c:848      LDI16 RP1,6
.org 0x4B75
    CALL 0x5CC4 ; graphics.c:849      CALL __mul
.org 0x4B78
    MOV16 RP1,RP0 ; graphics.c:850      MOV16 RP1,RP0
.org 0x4B7A
    POP16 RP0 ; graphics.c:851      POP16 RP0
.org 0x4B7C
    ADD16 RP0,RP1 ; graphics.c:852      ADD16 RP0,RP1
.org 0x4B7E
    LDX16 RP0,[RP0] ; graphics.c:853      LDX16 RP0,[RP0]
.org 0x4B80
    PUSH16 RP0 ; graphics.c:854      PUSH16 RP0
.org 0x4B82
    LDI16 RP0,0x8114 ; graphics.c:855      LDI16 RP0,c_64726F7073
.org 0x4B86
    LDXI R2,[RP3+0] ; graphics.c:856      LDXI R2,[RP3+0]
.org 0x4B89
    LDI R3,0x00 ; graphics.c:857      LDI R3,0
.org 0x4B8C
    PUSH16 RP0 ; graphics.c:858      PUSH16 RP0
.org 0x4B8E
    MOV16 RP0,RP1 ; graphics.c:859      MOV16 RP0,RP1
.org 0x4B90
    LDI16 RP1,0x0006 ; graphics.c:860      LDI16 RP1,6
.org 0x4B94
    CALL 0x5CC4 ; graphics.c:861      CALL __mul
.org 0x4B97
    MOV16 RP1,RP0 ; graphics.c:862      MOV16 RP1,RP0
.org 0x4B99
    POP16 RP0 ; graphics.c:863      POP16 RP0
.org 0x4B9B
    ADD16 RP0,RP1 ; graphics.c:864      ADD16 RP0,RP1
.org 0x4B9D
    LDI16 RP1,0x0002 ; graphics.c:865      LDI16 RP1,2
.org 0x4BA1
    ADD16 RP0,RP1 ; graphics.c:866      ADD16 RP0,RP1
.org 0x4BA3
    LDX16 RP0,[RP0] ; graphics.c:867      LDX16 RP0,[RP0]
.org 0x4BA5
    PUSH16 RP0 ; graphics.c:868      PUSH16 RP0
.org 0x4BA7
    LDI16 RP0,0x8114 ; graphics.c:869      LDI16 RP0,c_64726F7073
.org 0x4BAB
    LDXI R2,[RP3+0] ; graphics.c:870      LDXI R2,[RP3+0]
.org 0x4BAE
    LDI R3,0x00 ; graphics.c:871      LDI R3,0
.org 0x4BB1
    PUSH16 RP0 ; graphics.c:872      PUSH16 RP0
.org 0x4BB3
    MOV16 RP0,RP1 ; graphics.c:873      MOV16 RP0,RP1
.org 0x4BB5
    LDI16 RP1,0x0006 ; graphics.c:874      LDI16 RP1,6
.org 0x4BB9
    CALL 0x5CC4 ; graphics.c:875      CALL __mul
.org 0x4BBC
    MOV16 RP1,RP0 ; graphics.c:876      MOV16 RP1,RP0
.org 0x4BBE
    POP16 RP0 ; graphics.c:877      POP16 RP0
.org 0x4BC0
    ADD16 RP0,RP1 ; graphics.c:878      ADD16 RP0,RP1
.org 0x4BC2
    LDI16 RP1,0x0005 ; graphics.c:879      LDI16 RP1,5
.org 0x4BC6
    ADD16 RP0,RP1 ; graphics.c:880      ADD16 RP0,RP1
.org 0x4BC8
    LDX R0,[RP0] ; graphics.c:881      LDX R0,[RP0]
.org 0x4BCA
    LDI R1,0x00 ; graphics.c:882      LDI R1,0
.org 0x4BCD
    LDI16 RP1,0x0002 ; graphics.c:883      LDI16 RP1,0x0002
.org 0x4BD1
    CMP16 RP0,RP1 ; graphics.c:884      CMP16 RP0,RP1
.org 0x4BD3
    BLT +64 ; graphics.c:885      BLT L_77
.org 0x4BD5
    LDI16 RP0,0x8030 ; graphics.c:887      LDI16 RP0,0x8030
.org 0x4BD9
    PUSH16 RP0 ; graphics.c:888      PUSH16 RP0
.org 0x4BDB
    LDI16 RP0,0x8114 ; graphics.c:889      LDI16 RP0,c_64726F7073
.org 0x4BDF
    LDXI R2,[RP3+0] ; graphics.c:890      LDXI R2,[RP3+0]
.org 0x4BE2
    LDI R3,0x00 ; graphics.c:891      LDI R3,0
.org 0x4BE5
    PUSH16 RP0 ; graphics.c:892      PUSH16 RP0
.org 0x4BE7
    MOV16 RP0,RP1 ; graphics.c:893      MOV16 RP0,RP1
.org 0x4BE9
    LDI16 RP1,0x0006 ; graphics.c:894      LDI16 RP1,6
.org 0x4BED
    CALL 0x5CC4 ; graphics.c:895      CALL __mul
.org 0x4BF0
    MOV16 RP1,RP0 ; graphics.c:896      MOV16 RP1,RP0
.org 0x4BF2
    POP16 RP0 ; graphics.c:897      POP16 RP0
.org 0x4BF4
    ADD16 RP0,RP1 ; graphics.c:898      ADD16 RP0,RP1
.org 0x4BF6
    LDI16 RP1,0x0005 ; graphics.c:899      LDI16 RP1,5
.org 0x4BFA
    ADD16 RP0,RP1 ; graphics.c:900      ADD16 RP0,RP1
.org 0x4BFC
    LDX R0,[RP0] ; graphics.c:901      LDX R0,[RP0]
.org 0x4BFE
    LDI R1,0x00 ; graphics.c:902      LDI R1,0
.org 0x4C01
    DEC16 RP0 ; graphics.c:903      DEC16 RP0
.org 0x4C03
    DEC16 RP0 ; graphics.c:904      DEC16 RP0
.org 0x4C05
    SHL R0 ; graphics.c:905      SHL R0
.org 0x4C07
    RCL R1 ; graphics.c:906      RCL R1
.org 0x4C09
    SHL R0 ; graphics.c:907      SHL R0
.org 0x4C0B
    RCL R1 ; graphics.c:908      RCL R1
.org 0x4C0D
    MOV16 RP1,RP0 ; graphics.c:909      MOV16 RP1,RP0
.org 0x4C0F
    POP16 RP0 ; graphics.c:910      POP16 RP0
.org 0x4C11
    ADD16 RP0,RP1 ; graphics.c:911      ADD16 RP0,RP1
.org 0x4C13
    JR +52 ; graphics.c:912      JR L_78
.org 0x4C15
    LDI16 RP0,0x8114 ; graphics.c:914      LDI16 RP0,c_64726F7073
.org 0x4C19
    LDXI R2,[RP3+0] ; graphics.c:915      LDXI R2,[RP3+0]
.org 0x4C1C
    LDI R3,0x00 ; graphics.c:916      LDI R3,0
.org 0x4C1F
    PUSH16 RP0 ; graphics.c:917      PUSH16 RP0
.org 0x4C21
    MOV16 RP0,RP1 ; graphics.c:918      MOV16 RP0,RP1
.org 0x4C23
    LDI16 RP1,0x0006 ; graphics.c:919      LDI16 RP1,6
.org 0x4C27
    CALL 0x5CC4 ; graphics.c:920      CALL __mul
.org 0x4C2A
    MOV16 RP1,RP0 ; graphics.c:921      MOV16 RP1,RP0
.org 0x4C2C
    POP16 RP0 ; graphics.c:922      POP16 RP0
.org 0x4C2E
    ADD16 RP0,RP1 ; graphics.c:923      ADD16 RP0,RP1
.org 0x4C30
    LDI16 RP1,0x0005 ; graphics.c:924      LDI16 RP1,5
.org 0x4C34
    ADD16 RP0,RP1 ; graphics.c:925      ADD16 RP0,RP1
.org 0x4C36
    LDX R0,[RP0] ; graphics.c:926      LDX R0,[RP0]
.org 0x4C38
    LDI R1,0x00 ; graphics.c:927      LDI R1,0
.org 0x4C3B
    OR R0,R1 ; graphics.c:928      OR R0,R1
.org 0x4C3D
    BEQ +6 ; graphics.c:929      BEQ L_79
.org 0x4C3F
    LDI16 RP0,0x801C ; graphics.c:931      LDI16 RP0,0x801C
.org 0x4C43
    JR +4 ; graphics.c:932      JR L_80
.org 0x4C45
    LDI16 RP0,0x8018 ; graphics.c:934      LDI16 RP0,0x8018
.org 0x4C49
    PUSH16 RP0 ; graphics.c:937      PUSH16 RP0
.org 0x4C4B
    LDI16 RP0,0x8114 ; graphics.c:938      LDI16 RP0,c_64726F7073
.org 0x4C4F
    LDXI R2,[RP3+0] ; graphics.c:939      LDXI R2,[RP3+0]
.org 0x4C52
    LDI R3,0x00 ; graphics.c:940      LDI R3,0
.org 0x4C55
    PUSH16 RP0 ; graphics.c:941      PUSH16 RP0
.org 0x4C57
    MOV16 RP0,RP1 ; graphics.c:942      MOV16 RP0,RP1
.org 0x4C59
    LDI16 RP1,0x0006 ; graphics.c:943      LDI16 RP1,6
.org 0x4C5D
    CALL 0x5CC4 ; graphics.c:944      CALL __mul
.org 0x4C60
    MOV16 RP1,RP0 ; graphics.c:945      MOV16 RP1,RP0
.org 0x4C62
    POP16 RP0 ; graphics.c:946      POP16 RP0
.org 0x4C64
    ADD16 RP0,RP1 ; graphics.c:947      ADD16 RP0,RP1
.org 0x4C66
    LDI16 RP1,0x0004 ; graphics.c:948      LDI16 RP1,4
.org 0x4C6A
    ADD16 RP0,RP1 ; graphics.c:949      ADD16 RP0,RP1
.org 0x4C6C
    LDX R0,[RP0] ; graphics.c:950      LDX R0,[RP0]
.org 0x4C6E
    LDI R1,0x00 ; graphics.c:951      LDI R1,0
.org 0x4C71
    OR R0,R1 ; graphics.c:952      OR R0,R1
.org 0x4C73
    BEQ +6 ; graphics.c:953      BEQ L_81
.org 0x4C75
    LDI16 RP0,0x0003 ; graphics.c:955      LDI16 RP0,0x0003
.org 0x4C79
    JR +4 ; graphics.c:956      JR L_82
.org 0x4C7B
    LDI16 RP0,0x0000 ; graphics.c:958      LDI16 RP0,0x0000
.org 0x4C7F
    LDI R1,0x00 ; graphics.c:960      LDI R1,0
.org 0x4C82
    PUSH16 RP0 ; graphics.c:961      PUSH16 RP0
.org 0x4C84
    CALL 0x5111 ; graphics.c:962      CALL fn_sprite_78
.org 0x4C87
    ADJSP +10 ; graphics.c:963      ADJSP +10
.org 0x4C89
    LDXI R0,[RP3+0] ; graphics.c:965      LDXI R0,[RP3+0]
.org 0x4C8C
    LDI R1,0x00 ; graphics.c:966      LDI R1,0
.org 0x4C8F
    MOV16 RP2,RP0 ; graphics.c:967      MOV16 RP2,RP0
.org 0x4C91
    INC16 RP0 ; graphics.c:968      INC16 RP0
.org 0x4C93
    LDI R1,0x00 ; graphics.c:969      LDI R1,0
.org 0x4C96
    STXI [RP3+0],R0 ; graphics.c:970      STXI [RP3+0],R0
.org 0x4C99
    MOV16 RP0,RP2 ; graphics.c:971      MOV16 RP0,RP2
.org 0x4C9B
    LDXI R0,[RP3+0] ; graphics.c:973      LDXI R0,[RP3+0]
.org 0x4C9E
    LDI R1,0x00 ; graphics.c:974      LDI R1,0
.org 0x4CA1
    LDI16 RP1,0x0008 ; graphics.c:975      LDI16 RP1,0x0008
.org 0x4CA5
    CMP16 RP0,RP1 ; graphics.c:976      CMP16 RP0,RP1
.org 0x4CA7
    BGE +3 ; graphics.c:977      BGE +3
.org 0x4CA9
    JMP 0x4B52 ; graphics.c:978      JMP L_73
.org 0x4CAC
    LDI16 RP0,0x0029 ; graphics.c:982      LDI16 RP0,0x0029
.org 0x4CB0
    LDI R1,0x00 ; graphics.c:983      LDI R1,0
.org 0x4CB3
    PUSH16 RP0 ; graphics.c:984      PUSH16 RP0
.org 0x4CB5
    LD16 RP0,[0x8144] ; graphics.c:985      LD16 RP0,[c_706C617965725F78]
.org 0x4CB9
    PUSH16 RP0 ; graphics.c:986      PUSH16 RP0
.org 0x4CBB
    LDI16 RP0,0x00CE ; graphics.c:987      LDI16 RP0,0x00CE
.org 0x4CBF
    PUSH16 RP0 ; graphics.c:988      PUSH16 RP0
.org 0x4CC1
    LDI16 RP0,0x8044 ; graphics.c:989      LDI16 RP0,0x8044
.org 0x4CC5
    PUSH16 RP0 ; graphics.c:990      PUSH16 RP0
.org 0x4CC7
    LD R0,[0x8154] ; graphics.c:991      LD R0,[c_736869656C64]
.org 0x4CCB
    LDI R1,0x00 ; graphics.c:992      LDI R1,0
.org 0x4CCE
    OR R0,R1 ; graphics.c:993      OR R0,R1
.org 0x4CD0
    BEQ +35 ; graphics.c:994      BEQ L_85
.org 0x4CD2
    LD R0,[0x8149] ; graphics.c:996      LD R0,[c_6D6F6465]
.org 0x4CD6
    LDI R1,0x00 ; graphics.c:997      LDI R1,0
.org 0x4CD9
    LDI16 RP1,0x0001 ; graphics.c:998      LDI16 RP1,0x0001
.org 0x4CDD
    CMP16 RP0,RP1 ; graphics.c:999      CMP16 RP0,RP1
.org 0x4CDF
    LDI16 RP0,0x0001 ; graphics.c:1000      LDI16 RP0,1
.org 0x4CE3
    BEQ +4 ; graphics.c:1001      BEQ +4
.org 0x4CE5
    LDI16 RP0,0x0000 ; graphics.c:1002      LDI16 RP0,0
.org 0x4CE9
    OR R0,R1 ; graphics.c:1003      OR R0,R1
.org 0x4CEB
    LDI16 RP0,0x0000 ; graphics.c:1004      LDI16 RP0,0
.org 0x4CEF
    BEQ +2 ; graphics.c:1005      BEQ +2
.org 0x4CF1
    INC16 RP0 ; graphics.c:1006      INC16 RP0
.org 0x4CF3
    JR +4 ; graphics.c:1007      JR L_86
.org 0x4CF5
    LDI16 RP0,0x0000 ; graphics.c:1009      LDI16 RP0,0
.org 0x4CF9
    OR R0,R1 ; graphics.c:1011      OR R0,R1
.org 0x4CFB
    BEQ +6 ; graphics.c:1012      BEQ L_83
.org 0x4CFD
    LDI16 RP0,0x0003 ; graphics.c:1014      LDI16 RP0,0x0003
.org 0x4D01
    JR +4 ; graphics.c:1015      JR L_84
.org 0x4D03
    LDI16 RP0,0x0000 ; graphics.c:1017      LDI16 RP0,0x0000
.org 0x4D07
    LDI R1,0x00 ; graphics.c:1019      LDI R1,0
.org 0x4D0A
    PUSH16 RP0 ; graphics.c:1020      PUSH16 RP0
.org 0x4D0C
    CALL 0x5111 ; graphics.c:1021      CALL fn_sprite_78
.org 0x4D0F
    ADJSP +10 ; graphics.c:1022      ADJSP +10
.org 0x4D11
    CALL 0x263D ; graphics.c:1024      CALL c_656666656374735F64726177
.org 0x4D14
    LDI16 RP0,0x0000 ; graphics.c:1026      LDI16 RP0,0
.org 0x4D18
    LDI16 RP1,0x0010 ; graphics.c:1028      LDI16 RP1,16
.org 0x4D1C
    ADD16 RP3,RP1 ; graphics.c:1029      ADD16 RP3,RP1
.org 0x4D1E
    RET ; graphics.c:1030      RET
.org 0x4D1F
    LDI16 RP1,0x0018 ; graphics.c:1034      LDI16 RP1,24
.org 0x4D23
    SUB16 RP3,RP1 ; graphics.c:1035      SUB16 RP3,RP1
.org 0x4D25
    LDI16 RP1,0xA000 ; graphics.c:1036      LDI16 RP1,0xA000
.org 0x4D29
    CMP16 RP3,RP1 ; graphics.c:1037      CMP16 RP3,RP1
.org 0x4D2B
    BHS +3 ; graphics.c:1038      BHS +3
.org 0x4D2D
    JMP 0x5CC1 ; graphics.c:1039      JMP __frame_fault
.org 0x4D30
    LD R0,[0x828B] ; graphics.c:1043      LD R0,[g_lastwarning_303]
.org 0x4D34
    LDI R1,0x00 ; graphics.c:1044      LDI R1,0
.org 0x4D37
    LD R2,[0x802B] ; graphics.c:1045      LD R2,[c_626F73735F7761726E696E67]
.org 0x4D3B
    LDI R3,0x00 ; graphics.c:1046      LDI R3,0
.org 0x4D3E
    CMP16 RP0,RP1 ; graphics.c:1047      CMP16 RP0,RP1
.org 0x4D40
    BEQ +54 ; graphics.c:1048      BEQ L_91
.org 0x4D42
    LD R0,[0x802B] ; graphics.c:1050      LD R0,[c_626F73735F7761726E696E67]
.org 0x4D46
    LDI R1,0x00 ; graphics.c:1051      LDI R1,0
.org 0x4D49
    LDI R1,0x00 ; graphics.c:1052      LDI R1,0
.org 0x4D4C
    ST [0x828B],R0 ; graphics.c:1053      ST [g_lastwarning_303+0],R0
.org 0x4D50
    LDI16 RP0,0x0060 ; graphics.c:1054      LDI16 RP0,0x0060
.org 0x4D54
    PUSH16 RP0 ; graphics.c:1055      PUSH16 RP0
.org 0x4D56
    LDI16 RP0,0x0016 ; graphics.c:1056      LDI16 RP0,0x0016
.org 0x4D5A
    PUSH16 RP0 ; graphics.c:1057      PUSH16 RP0
.org 0x4D5C
    LD R0,[0x802B] ; graphics.c:1058      LD R0,[c_626F73735F7761726E696E67]
.org 0x4D60
    LDI R1,0x00 ; graphics.c:1059      LDI R1,0
.org 0x4D63
    OR R0,R1 ; graphics.c:1060      OR R0,R1
.org 0x4D65
    BEQ +6 ; graphics.c:1061      BEQ L_94
.org 0x4D67
    LDI16 RP0,0x5DAB ; graphics.c:1063      LDI16 RP0,str_7
.org 0x4D6B
    JR +4 ; graphics.c:1064      JR L_95
.org 0x4D6D
    LDI16 RP0,0x5DBE ; graphics.c:1066      LDI16 RP0,str_8
.org 0x4D71
    PUSH16 RP0 ; graphics.c:1068      PUSH16 RP0
.org 0x4D73
    CALL 0x52EC ; graphics.c:1069      CALL c_6269746D61705F74657874
.org 0x4D76
    ADJSP +6 ; graphics.c:1070      ADJSP +6
.org 0x4D78
    CALL 0x579F ; graphics.c:1074      CALL fn_combo_hud_82
.org 0x4D7B
    LD R0,[0x8282] ; graphics.c:1076      LD R0,[g_lastlevel_294]
.org 0x4D7F
    LDI R1,0x00 ; graphics.c:1077      LDI R1,0
.org 0x4D82
    LD R2,[0x8146] ; graphics.c:1078      LD R2,[c_6C6576656C]
.org 0x4D86
    LDI R3,0x00 ; graphics.c:1079      LDI R3,0
.org 0x4D89
    CMP16 RP0,RP1 ; graphics.c:1080      CMP16 RP0,RP1
.org 0x4D8B
    BNE +38 ; graphics.c:1081      BNE L_100
.org 0x4D8D
    LD R0,[0x8283] ; graphics.c:1083      LD R0,[g_lastlives_295]
.org 0x4D91
    LDI R1,0x00 ; graphics.c:1084      LDI R1,0
.org 0x4D94
    LD R2,[0x8147] ; graphics.c:1085      LD R2,[c_6C69766573]
.org 0x4D98
    LDI R3,0x00 ; graphics.c:1086      LDI R3,0
.org 0x4D9B
    CMP16 RP0,RP1 ; graphics.c:1087      CMP16 RP0,RP1
.org 0x4D9D
    LDI16 RP0,0x0001 ; graphics.c:1088      LDI16 RP0,1
.org 0x4DA1
    BEQ +4 ; graphics.c:1089      BEQ +4
.org 0x4DA3
    LDI16 RP0,0x0000 ; graphics.c:1090      LDI16 RP0,0
.org 0x4DA7
    OR R0,R1 ; graphics.c:1091      OR R0,R1
.org 0x4DA9
    LDI16 RP0,0x0000 ; graphics.c:1092      LDI16 RP0,0
.org 0x4DAD
    BEQ +2 ; graphics.c:1093      BEQ +2
.org 0x4DAF
    INC16 RP0 ; graphics.c:1094      INC16 RP0
.org 0x4DB1
    JR +4 ; graphics.c:1095      JR L_101
.org 0x4DB3
    LDI16 RP0,0x0000 ; graphics.c:1097      LDI16 RP0,0
.org 0x4DB7
    OR R0,R1 ; graphics.c:1099      OR R0,R1
.org 0x4DB9
    BEQ +32 ; graphics.c:1100      BEQ L_98
.org 0x4DBB
    LD16 RP0,[0x8285] ; graphics.c:1102      LD16 RP0,[g_lastscore_297]
.org 0x4DBF
    LD16 RP1,[0x814D] ; graphics.c:1103      LD16 RP1,[c_73636F7265]
.org 0x4DC3
    CMP16 RP0,RP1 ; graphics.c:1104      CMP16 RP0,RP1
.org 0x4DC5
    LDI16 RP0,0x0001 ; graphics.c:1105      LDI16 RP0,1
.org 0x4DC9
    BEQ +4 ; graphics.c:1106      BEQ +4
.org 0x4DCB
    LDI16 RP0,0x0000 ; graphics.c:1107      LDI16 RP0,0
.org 0x4DCF
    OR R0,R1 ; graphics.c:1108      OR R0,R1
.org 0x4DD1
    LDI16 RP0,0x0000 ; graphics.c:1109      LDI16 RP0,0
.org 0x4DD5
    BEQ +2 ; graphics.c:1110      BEQ +2
.org 0x4DD7
    INC16 RP0 ; graphics.c:1111      INC16 RP0
.org 0x4DD9
    JR +4 ; graphics.c:1112      JR L_99
.org 0x4DDB
    LDI16 RP0,0x0000 ; graphics.c:1114      LDI16 RP0,0
.org 0x4DDF
    OR R0,R1 ; graphics.c:1116      OR R0,R1
.org 0x4DE1
    BEQ +7 ; graphics.c:1117      BEQ L_96
.org 0x4DE3
    LDI16 RP0,0x0000 ; graphics.c:1119      LDI16 RP0,0
.org 0x4DE7
    JMP 0x4F62 ; graphics.c:1120      JMP L_87
.org 0x4DEA
    LD R0,[0x8146] ; graphics.c:1123      LD R0,[c_6C6576656C]
.org 0x4DEE
    LDI R1,0x00 ; graphics.c:1124      LDI R1,0
.org 0x4DF1
    LDI R1,0x00 ; graphics.c:1125      LDI R1,0
.org 0x4DF4
    ST [0x8282],R0 ; graphics.c:1126      ST [g_lastlevel_294+0],R0
.org 0x4DF8
    LD R0,[0x8147] ; graphics.c:1127      LD R0,[c_6C69766573]
.org 0x4DFC
    LDI R1,0x00 ; graphics.c:1128      LDI R1,0
.org 0x4DFF
    LDI R1,0x00 ; graphics.c:1129      LDI R1,0
.org 0x4E02
    ST [0x8283],R0 ; graphics.c:1130      ST [g_lastlives_295+0],R0
.org 0x4E06
    LD16 RP0,[0x814D] ; graphics.c:1131      LD16 RP0,[c_73636F7265]
.org 0x4E0A
    ST16 [0x8285],RP0 ; graphics.c:1132      ST16 [g_lastscore_297+0],RP0
.org 0x4E0E
    MOV16 RP0,RP3 ; graphics.c:1134      MOV16 RP0,RP3
.org 0x4E10
    PUSH16 RP0 ; graphics.c:1135      PUSH16 RP0
.org 0x4E12
    LDI16 RP0,0x004C ; graphics.c:1136      LDI16 RP0,0x004C
.org 0x4E16
    LDI R1,0x00 ; graphics.c:1137      LDI R1,0
.org 0x4E19
    POP16 RP1 ; graphics.c:1138      POP16 RP1
.org 0x4E1B
    STX [RP1],R0 ; graphics.c:1139      STX [RP1],R0
.org 0x4E1D
    MOV16 RP0,RP3 ; graphics.c:1140      MOV16 RP0,RP3
.org 0x4E1F
    INC16 RP0 ; graphics.c:1141      INC16 RP0
.org 0x4E21
    PUSH16 RP0 ; graphics.c:1142      PUSH16 RP0
.org 0x4E23
    LDI16 RP0,0x0056 ; graphics.c:1143      LDI16 RP0,0x0056
.org 0x4E27
    LDI R1,0x00 ; graphics.c:1144      LDI R1,0
.org 0x4E2A
    POP16 RP1 ; graphics.c:1145      POP16 RP1
.org 0x4E2C
    STX [RP1],R0 ; graphics.c:1146      STX [RP1],R0
.org 0x4E2E
    MOV16 RP0,RP3 ; graphics.c:1147      MOV16 RP0,RP3
.org 0x4E30
    INC16 RP0 ; graphics.c:1148      INC16 RP0
.org 0x4E32
    INC16 RP0 ; graphics.c:1149      INC16 RP0
.org 0x4E34
    PUSH16 RP0 ; graphics.c:1150      PUSH16 RP0
.org 0x4E36
    LDI16 RP0,0x004C ; graphics.c:1151      LDI16 RP0,0x004C
.org 0x4E3A
    LDI R1,0x00 ; graphics.c:1152      LDI R1,0
.org 0x4E3D
    POP16 RP1 ; graphics.c:1153      POP16 RP1
.org 0x4E3F
    STX [RP1],R0 ; graphics.c:1154      STX [RP1],R0
.org 0x4E41
    MOV16 RP0,RP3 ; graphics.c:1155      MOV16 RP0,RP3
.org 0x4E43
    LDI16 RP1,0x0003 ; graphics.c:1156      LDI16 RP1,0x0003
.org 0x4E47
    ADD16 RP0,RP1 ; graphics.c:1157      ADD16 RP0,RP1
.org 0x4E49
    PUSH16 RP0 ; graphics.c:1158      PUSH16 RP0
.org 0x4E4B
    LDI16 RP0,0x0020 ; graphics.c:1159      LDI16 RP0,0x0020
.org 0x4E4F
    LDI R1,0x00 ; graphics.c:1160      LDI R1,0
.org 0x4E52
    POP16 RP1 ; graphics.c:1161      POP16 RP1
.org 0x4E54
    STX [RP1],R0 ; graphics.c:1162      STX [RP1],R0
.org 0x4E56
    MOV16 RP0,RP3 ; graphics.c:1163      MOV16 RP0,RP3
.org 0x4E58
    LDI16 RP1,0x0004 ; graphics.c:1164      LDI16 RP1,0x0004
.org 0x4E5C
    ADD16 RP0,RP1 ; graphics.c:1165      ADD16 RP0,RP1
.org 0x4E5E
    PUSH16 RP0 ; graphics.c:1166      PUSH16 RP0
.org 0x4E60
    LD R0,[0x8146] ; graphics.c:1167      LD R0,[c_6C6576656C]
.org 0x4E64
    LDI R1,0x00 ; graphics.c:1168      LDI R1,0
.org 0x4E67
    PUSH16 RP0 ; graphics.c:1169      PUSH16 RP0
.org 0x4E69
    LDI16 RP0,0x0002 ; graphics.c:1170      LDI16 RP0,0x0002
.org 0x4E6D
    LDI R1,0x00 ; graphics.c:1171      LDI R1,0
.org 0x4E70
    PUSH16 RP0 ; graphics.c:1172      PUSH16 RP0
.org 0x4E72
    CALL 0x571A ; graphics.c:1173      CALL c_646563696D616C
.org 0x4E75
    ADJSP +6 ; graphics.c:1174      ADJSP +6
.org 0x4E77
    MOV16 RP0,RP3 ; graphics.c:1176      MOV16 RP0,RP3
.org 0x4E79
    LDI16 RP1,0x0006 ; graphics.c:1177      LDI16 RP1,0x0006
.org 0x4E7D
    ADD16 RP0,RP1 ; graphics.c:1178      ADD16 RP0,RP1
.org 0x4E7F
    PUSH16 RP0 ; graphics.c:1179      PUSH16 RP0
.org 0x4E81
    LDI16 RP0,0x0000 ; graphics.c:1180      LDI16 RP0,0x0000
.org 0x4E85
    LDI R1,0x00 ; graphics.c:1181      LDI R1,0
.org 0x4E88
    POP16 RP1 ; graphics.c:1182      POP16 RP1
.org 0x4E8A
    STX [RP1],R0 ; graphics.c:1183      STX [RP1],R0
.org 0x4E8C
    LDI16 RP0,0x00D2 ; graphics.c:1185      LDI16 RP0,0x00D2
.org 0x4E90
    PUSH16 RP0 ; graphics.c:1186      PUSH16 RP0
.org 0x4E92
    LDI16 RP0,0x0004 ; graphics.c:1187      LDI16 RP0,0x0004
.org 0x4E96
    PUSH16 RP0 ; graphics.c:1188      PUSH16 RP0
.org 0x4E98
    MOV16 RP0,RP3 ; graphics.c:1189      MOV16 RP0,RP3
.org 0x4E9A
    PUSH16 RP0 ; graphics.c:1190      PUSH16 RP0
.org 0x4E9C
    CALL 0x52EC ; graphics.c:1191      CALL c_6269746D61705F74657874
.org 0x4E9F
    ADJSP +6 ; graphics.c:1192      ADJSP +6
.org 0x4EA1
    CALL 0x5537 ; graphics.c:1194      CALL fn_draw_hearts_80
.org 0x4EA4
    MOV16 RP0,RP3 ; graphics.c:1196      MOV16 RP0,RP3
.org 0x4EA6
    PUSH16 RP0 ; graphics.c:1197      PUSH16 RP0
.org 0x4EA8
    LDI16 RP0,0x0053 ; graphics.c:1198      LDI16 RP0,0x0053
.org 0x4EAC
    LDI R1,0x00 ; graphics.c:1199      LDI R1,0
.org 0x4EAF
    POP16 RP1 ; graphics.c:1200      POP16 RP1
.org 0x4EB1
    STX [RP1],R0 ; graphics.c:1201      STX [RP1],R0
.org 0x4EB3
    MOV16 RP0,RP3 ; graphics.c:1202      MOV16 RP0,RP3
.org 0x4EB5
    INC16 RP0 ; graphics.c:1203      INC16 RP0
.org 0x4EB7
    PUSH16 RP0 ; graphics.c:1204      PUSH16 RP0
.org 0x4EB9
    LDI16 RP0,0x0043 ; graphics.c:1205      LDI16 RP0,0x0043
.org 0x4EBD
    LDI R1,0x00 ; graphics.c:1206      LDI R1,0
.org 0x4EC0
    POP16 RP1 ; graphics.c:1207      POP16 RP1
.org 0x4EC2
    STX [RP1],R0 ; graphics.c:1208      STX [RP1],R0
.org 0x4EC4
    MOV16 RP0,RP3 ; graphics.c:1209      MOV16 RP0,RP3
.org 0x4EC6
    INC16 RP0 ; graphics.c:1210      INC16 RP0
.org 0x4EC8
    INC16 RP0 ; graphics.c:1211      INC16 RP0
.org 0x4ECA
    PUSH16 RP0 ; graphics.c:1212      PUSH16 RP0
.org 0x4ECC
    LDI16 RP0,0x004F ; graphics.c:1213      LDI16 RP0,0x004F
.org 0x4ED0
    LDI R1,0x00 ; graphics.c:1214      LDI R1,0
.org 0x4ED3
    POP16 RP1 ; graphics.c:1215      POP16 RP1
.org 0x4ED5
    STX [RP1],R0 ; graphics.c:1216      STX [RP1],R0
.org 0x4ED7
    MOV16 RP0,RP3 ; graphics.c:1217      MOV16 RP0,RP3
.org 0x4ED9
    LDI16 RP1,0x0003 ; graphics.c:1218      LDI16 RP1,0x0003
.org 0x4EDD
    ADD16 RP0,RP1 ; graphics.c:1219      ADD16 RP0,RP1
.org 0x4EDF
    PUSH16 RP0 ; graphics.c:1220      PUSH16 RP0
.org 0x4EE1
    LDI16 RP0,0x0052 ; graphics.c:1221      LDI16 RP0,0x0052
.org 0x4EE5
    LDI R1,0x00 ; graphics.c:1222      LDI R1,0
.org 0x4EE8
    POP16 RP1 ; graphics.c:1223      POP16 RP1
.org 0x4EEA
    STX [RP1],R0 ; graphics.c:1224      STX [RP1],R0
.org 0x4EEC
    MOV16 RP0,RP3 ; graphics.c:1225      MOV16 RP0,RP3
.org 0x4EEE
    LDI16 RP1,0x0004 ; graphics.c:1226      LDI16 RP1,0x0004
.org 0x4EF2
    ADD16 RP0,RP1 ; graphics.c:1227      ADD16 RP0,RP1
.org 0x4EF4
    PUSH16 RP0 ; graphics.c:1228      PUSH16 RP0
.org 0x4EF6
    LDI16 RP0,0x0045 ; graphics.c:1229      LDI16 RP0,0x0045
.org 0x4EFA
    LDI R1,0x00 ; graphics.c:1230      LDI R1,0
.org 0x4EFD
    POP16 RP1 ; graphics.c:1231      POP16 RP1
.org 0x4EFF
    STX [RP1],R0 ; graphics.c:1232      STX [RP1],R0
.org 0x4F01
    MOV16 RP0,RP3 ; graphics.c:1233      MOV16 RP0,RP3
.org 0x4F03
    LDI16 RP1,0x0005 ; graphics.c:1234      LDI16 RP1,0x0005
.org 0x4F07
    ADD16 RP0,RP1 ; graphics.c:1235      ADD16 RP0,RP1
.org 0x4F09
    PUSH16 RP0 ; graphics.c:1236      PUSH16 RP0
.org 0x4F0B
    LDI16 RP0,0x0020 ; graphics.c:1237      LDI16 RP0,0x0020
.org 0x4F0F
    LDI R1,0x00 ; graphics.c:1238      LDI R1,0
.org 0x4F12
    POP16 RP1 ; graphics.c:1239      POP16 RP1
.org 0x4F14
    STX [RP1],R0 ; graphics.c:1240      STX [RP1],R0
.org 0x4F16
    MOV16 RP0,RP3 ; graphics.c:1242      MOV16 RP0,RP3
.org 0x4F18
    LDI16 RP1,0x0006 ; graphics.c:1243      LDI16 RP1,0x0006
.org 0x4F1C
    ADD16 RP0,RP1 ; graphics.c:1244      ADD16 RP0,RP1
.org 0x4F1E
    PUSH16 RP0 ; graphics.c:1245      PUSH16 RP0
.org 0x4F20
    LD16 RP0,[0x814D] ; graphics.c:1246      LD16 RP0,[c_73636F7265]
.org 0x4F24
    PUSH16 RP0 ; graphics.c:1247      PUSH16 RP0
.org 0x4F26
    LDI16 RP0,0x0005 ; graphics.c:1248      LDI16 RP0,0x0005
.org 0x4F2A
    LDI R1,0x00 ; graphics.c:1249      LDI R1,0
.org 0x4F2D
    PUSH16 RP0 ; graphics.c:1250      PUSH16 RP0
.org 0x4F2F
    CALL 0x571A ; graphics.c:1251      CALL c_646563696D616C
.org 0x4F32
    ADJSP +6 ; graphics.c:1252      ADJSP +6
.org 0x4F34
    MOV16 RP0,RP3 ; graphics.c:1253      MOV16 RP0,RP3
.org 0x4F36
    LDI16 RP1,0x000B ; graphics.c:1254      LDI16 RP1,0x000B
.org 0x4F3A
    ADD16 RP0,RP1 ; graphics.c:1255      ADD16 RP0,RP1
.org 0x4F3C
    PUSH16 RP0 ; graphics.c:1256      PUSH16 RP0
.org 0x4F3E
    LDI16 RP0,0x0000 ; graphics.c:1257      LDI16 RP0,0x0000
.org 0x4F42
    LDI R1,0x00 ; graphics.c:1258      LDI R1,0
.org 0x4F45
    POP16 RP1 ; graphics.c:1259      POP16 RP1
.org 0x4F47
    STX [RP1],R0 ; graphics.c:1260      STX [RP1],R0
.org 0x4F49
    LDI16 RP0,0x0008 ; graphics.c:1262      LDI16 RP0,0x0008
.org 0x4F4D
    PUSH16 RP0 ; graphics.c:1263      PUSH16 RP0
.org 0x4F4F
    LDI16 RP0,0x0004 ; graphics.c:1264      LDI16 RP0,0x0004
.org 0x4F53
    PUSH16 RP0 ; graphics.c:1265      PUSH16 RP0
.org 0x4F55
    MOV16 RP0,RP3 ; graphics.c:1266      MOV16 RP0,RP3
.org 0x4F57
    PUSH16 RP0 ; graphics.c:1267      PUSH16 RP0
.org 0x4F59
    CALL 0x52EC ; graphics.c:1268      CALL c_6269746D61705F74657874
.org 0x4F5C
    ADJSP +6 ; graphics.c:1269      ADJSP +6
.org 0x4F5E
    LDI16 RP0,0x0000 ; graphics.c:1271      LDI16 RP0,0
.org 0x4F62
    LDI16 RP1,0x0018 ; graphics.c:1273      LDI16 RP1,24
.org 0x4F66
    ADD16 RP3,RP1 ; graphics.c:1274      ADD16 RP3,RP1
.org 0x4F68
    RET ; graphics.c:1275      RET
.org 0x4F69
    LDI16 RP1,0x000C ; graphics.c:1279      LDI16 RP1,12
.org 0x4F6D
    SUB16 RP3,RP1 ; graphics.c:1280      SUB16 RP3,RP1
.org 0x4F6F
    LDI16 RP1,0xA000 ; graphics.c:1281      LDI16 RP1,0xA000
.org 0x4F73
    CMP16 RP3,RP1 ; graphics.c:1282      CMP16 RP3,RP1
.org 0x4F75
    BHS +3 ; graphics.c:1283      BHS +3
.org 0x4F77
    JMP 0x5CC1 ; graphics.c:1284      JMP __frame_fault
.org 0x4F7A
    LDS16 RP0,[SP+4] ; graphics.c:1285      LDS16 RP0,[SP+4]
.org 0x4F7D
    STXI16 [RP3+0],RP0 ; graphics.c:1286      STXI16 [RP3+0],RP0
.org 0x4F80
    LDS16 RP0,[SP+2] ; graphics.c:1287      LDS16 RP0,[SP+2]
.org 0x4F83
    STXI16 [RP3+2],RP0 ; graphics.c:1288      STXI16 [RP3+2],RP0
.org 0x4F86
    LDI16 RP0,0x0084 ; graphics.c:1291      LDI16 RP0,0x0084
.org 0x4F8A
    PUSH16 RP0 ; graphics.c:1292      PUSH16 RP0
.org 0x4F8C
    LDI16 RP0,0x0068 ; graphics.c:1293      LDI16 RP0,0x0068
.org 0x4F90
    PUSH16 RP0 ; graphics.c:1294      PUSH16 RP0
.org 0x4F92
    LDXI16 RP0,[RP3+0] ; graphics.c:1295      LDXI16 RP0,[RP3+0]
.org 0x4F95
    PUSH16 RP0 ; graphics.c:1296      PUSH16 RP0
.org 0x4F97
    CALL 0x52EC ; graphics.c:1297      CALL c_6269746D61705F74657874
.org 0x4F9A
    ADJSP +6 ; graphics.c:1298      ADJSP +6
.org 0x4F9C
    LDI16 RP0,0x0064 ; graphics.c:1299      LDI16 RP0,0x0064
.org 0x4FA0
    PUSH16 RP0 ; graphics.c:1300      PUSH16 RP0
.org 0x4FA2
    LDI16 RP0,0x0078 ; graphics.c:1301      LDI16 RP0,0x0078
.org 0x4FA6
    PUSH16 RP0 ; graphics.c:1302      PUSH16 RP0
.org 0x4FA8
    LDXI16 RP0,[RP3+2] ; graphics.c:1303      LDXI16 RP0,[RP3+2]
.org 0x4FAB
    PUSH16 RP0 ; graphics.c:1304      PUSH16 RP0
.org 0x4FAD
    CALL 0x52EC ; graphics.c:1305      CALL c_6269746D61705F74657874
.org 0x4FB0
    ADJSP +6 ; graphics.c:1306      ADJSP +6
.org 0x4FB2
    LDI16 RP0,0x0000 ; graphics.c:1308      LDI16 RP0,0
.org 0x4FB6
    LDI16 RP1,0x000C ; graphics.c:1310      LDI16 RP1,12
.org 0x4FBA
    ADD16 RP3,RP1 ; graphics.c:1311      ADD16 RP3,RP1
.org 0x4FBC
    RET ; graphics.c:1312      RET
.org 0x4FBD
    LDI16 RP1,0x0010 ; graphics.c:1316      LDI16 RP1,16
.org 0x4FC1
    SUB16 RP3,RP1 ; graphics.c:1317      SUB16 RP3,RP1
.org 0x4FC3
    LDI16 RP1,0xA000 ; graphics.c:1318      LDI16 RP1,0xA000
.org 0x4FC7
    CMP16 RP3,RP1 ; graphics.c:1319      CMP16 RP3,RP1
.org 0x4FC9
    BHS +3 ; graphics.c:1320      BHS +3
.org 0x4FCB
    JMP 0x5CC1 ; graphics.c:1321      JMP __frame_fault
.org 0x4FCE
    LDS16 RP0,[SP+2] ; graphics.c:1322      LDS16 RP0,[SP+2]
.org 0x4FD1
    STXI16 [RP3+0],RP0 ; graphics.c:1323      STXI16 [RP3+0],RP0
.org 0x4FD4
    LDXI16 RP0,[RP3+0] ; graphics.c:1326      LDXI16 RP0,[RP3+0]
.org 0x4FD7
    OR R0,R1 ; graphics.c:1327      OR R0,R1
.org 0x4FD9
    LDI16 RP0,0x0000 ; graphics.c:1328      LDI16 RP0,0
.org 0x4FDD
    BNE +2 ; graphics.c:1329      BNE +2
.org 0x4FDF
    INC16 RP0 ; graphics.c:1330      INC16 RP0
.org 0x4FE1
    OR R0,R1 ; graphics.c:1331      OR R0,R1
.org 0x4FE3
    BEQ +49 ; graphics.c:1332      BEQ L_108
.org 0x4FE5
    CALL 0x6B07 ; graphics.c:1334      CALL c_67726170686963735F7469746C655F776F726473
.org 0x4FE8
    LDI16 RP0,0x0066 ; graphics.c:1335      LDI16 RP0,0x0066
.org 0x4FEC
    PUSH16 RP0 ; graphics.c:1336      PUSH16 RP0
.org 0x4FEE
    LDI16 RP0,0x00A0 ; graphics.c:1337      LDI16 RP0,0x00A0
.org 0x4FF2
    PUSH16 RP0 ; graphics.c:1338      PUSH16 RP0
.org 0x4FF4
    LDI16 RP0,0x5DD1 ; graphics.c:1339      LDI16 RP0,str_9
.org 0x4FF8
    PUSH16 RP0 ; graphics.c:1340      PUSH16 RP0
.org 0x4FFA
    CALL 0x52EC ; graphics.c:1341      CALL c_6269746D61705F74657874
.org 0x4FFD
    ADJSP +6 ; graphics.c:1342      ADJSP +6
.org 0x4FFF
    LDI16 RP0,0x0064 ; graphics.c:1343      LDI16 RP0,0x0064
.org 0x5003
    PUSH16 RP0 ; graphics.c:1344      PUSH16 RP0
.org 0x5005
    LDI16 RP0,0x00B4 ; graphics.c:1345      LDI16 RP0,0x00B4
.org 0x5009
    PUSH16 RP0 ; graphics.c:1346      PUSH16 RP0
.org 0x500B
    LDI16 RP0,0x5DE5 ; graphics.c:1347      LDI16 RP0,str_10
.org 0x500F
    PUSH16 RP0 ; graphics.c:1348      PUSH16 RP0
.org 0x5011
    CALL 0x52EC ; graphics.c:1349      CALL c_6269746D61705F74657874
.org 0x5014
    ADJSP +6 ; graphics.c:1350      ADJSP +6
.org 0x5016
    LDI16 RP0,0x0000 ; graphics.c:1354      LDI16 RP0,0x0000
.org 0x501A
    LDI R1,0x00 ; graphics.c:1355      LDI R1,0
.org 0x501D
    PUSH16 RP0 ; graphics.c:1356      PUSH16 RP0
.org 0x501F
    LDI16 RP0,0x005C ; graphics.c:1357      LDI16 RP0,0x005C
.org 0x5023
    PUSH16 RP0 ; graphics.c:1358      PUSH16 RP0
.org 0x5025
    LDI16 RP0,0x007E ; graphics.c:1359      LDI16 RP0,0x007E
.org 0x5029
    PUSH16 RP0 ; graphics.c:1360      PUSH16 RP0
.org 0x502B
    LDXI16 RP0,[RP3+0] ; graphics.c:1361      LDXI16 RP0,[RP3+0]
.org 0x502E
    ANDI R0,0x08 ; graphics.c:1362      ANDI R0,8
.org 0x5031
    LDI R1,0x00 ; graphics.c:1363      LDI R1,0
.org 0x5034
    OR R0,R1 ; graphics.c:1364      OR R0,R1
.org 0x5036
    BEQ +6 ; graphics.c:1365      BEQ L_111
.org 0x5038
    LDI16 RP0,0x8010 ; graphics.c:1367      LDI16 RP0,0x8010
.org 0x503C
    JR +4 ; graphics.c:1368      JR L_112
.org 0x503E
    LDI16 RP0,0x8008 ; graphics.c:1370      LDI16 RP0,0x8008
.org 0x5042
    PUSH16 RP0 ; graphics.c:1372      PUSH16 RP0
.org 0x5044
    LDI16 RP0,0x0003 ; graphics.c:1373      LDI16 RP0,0x0003
.org 0x5048
    LDI R1,0x00 ; graphics.c:1374      LDI R1,0
.org 0x504B
    PUSH16 RP0 ; graphics.c:1375      PUSH16 RP0
.org 0x504D
    CALL 0x5111 ; graphics.c:1376      CALL fn_sprite_78
.org 0x5050
    ADJSP +10 ; graphics.c:1377      ADJSP +10
.org 0x5052
    LDI16 RP0,0x0001 ; graphics.c:1379      LDI16 RP0,0x0001
.org 0x5056
    LDI R1,0x00 ; graphics.c:1380      LDI R1,0
.org 0x5059
    PUSH16 RP0 ; graphics.c:1381      PUSH16 RP0
.org 0x505B
    LDI16 RP0,0x0098 ; graphics.c:1382      LDI16 RP0,0x0098
.org 0x505F
    PUSH16 RP0 ; graphics.c:1383      PUSH16 RP0
.org 0x5061
    LDI16 RP0,0x007E ; graphics.c:1384      LDI16 RP0,0x007E
.org 0x5065
    PUSH16 RP0 ; graphics.c:1385      PUSH16 RP0
.org 0x5067
    LDXI16 RP0,[RP3+0] ; graphics.c:1386      LDXI16 RP0,[RP3+0]
.org 0x506A
    ANDI R0,0x08 ; graphics.c:1387      ANDI R0,8
.org 0x506D
    LDI R1,0x00 ; graphics.c:1388      LDI R1,0
.org 0x5070
    OR R0,R1 ; graphics.c:1389      OR R0,R1
.org 0x5072
    BEQ +6 ; graphics.c:1390      BEQ L_113
.org 0x5074
    LDI16 RP0,0x8008 ; graphics.c:1392      LDI16 RP0,0x8008
.org 0x5078
    JR +4 ; graphics.c:1393      JR L_114
.org 0x507A
    LDI16 RP0,0x8010 ; graphics.c:1395      LDI16 RP0,0x8010
.org 0x507E
    PUSH16 RP0 ; graphics.c:1397      PUSH16 RP0
.org 0x5080
    LDI16 RP0,0x0003 ; graphics.c:1398      LDI16 RP0,0x0003
.org 0x5084
    LDI R1,0x00 ; graphics.c:1399      LDI R1,0
.org 0x5087
    PUSH16 RP0 ; graphics.c:1400      PUSH16 RP0
.org 0x5089
    CALL 0x5111 ; graphics.c:1401      CALL fn_sprite_78
.org 0x508C
    ADJSP +10 ; graphics.c:1402      ADJSP +10
.org 0x508E
    LDI16 RP0,0x0002 ; graphics.c:1404      LDI16 RP0,0x0002
.org 0x5092
    LDI R1,0x00 ; graphics.c:1405      LDI R1,0
.org 0x5095
    PUSH16 RP0 ; graphics.c:1406      PUSH16 RP0
.org 0x5097
    LDI16 RP0,0x00D4 ; graphics.c:1407      LDI16 RP0,0x00D4
.org 0x509B
    PUSH16 RP0 ; graphics.c:1408      PUSH16 RP0
.org 0x509D
    LDI16 RP0,0x007E ; graphics.c:1409      LDI16 RP0,0x007E
.org 0x50A1
    PUSH16 RP0 ; graphics.c:1410      PUSH16 RP0
.org 0x50A3
    LDXI16 RP0,[RP3+0] ; graphics.c:1411      LDXI16 RP0,[RP3+0]
.org 0x50A6
    ANDI R0,0x08 ; graphics.c:1412      ANDI R0,8
.org 0x50A9
    LDI R1,0x00 ; graphics.c:1413      LDI R1,0
.org 0x50AC
    OR R0,R1 ; graphics.c:1414      OR R0,R1
.org 0x50AE
    BEQ +6 ; graphics.c:1415      BEQ L_115
.org 0x50B0
    LDI16 RP0,0x8010 ; graphics.c:1417      LDI16 RP0,0x8010
.org 0x50B4
    JR +4 ; graphics.c:1418      JR L_116
.org 0x50B6
    LDI16 RP0,0x8008 ; graphics.c:1420      LDI16 RP0,0x8008
.org 0x50BA
    PUSH16 RP0 ; graphics.c:1422      PUSH16 RP0
.org 0x50BC
    LDI16 RP0,0x0003 ; graphics.c:1423      LDI16 RP0,0x0003
.org 0x50C0
    LDI R1,0x00 ; graphics.c:1424      LDI R1,0
.org 0x50C3
    PUSH16 RP0 ; graphics.c:1425      PUSH16 RP0
.org 0x50C5
    CALL 0x5111 ; graphics.c:1426      CALL fn_sprite_78
.org 0x50C8
    ADJSP +10 ; graphics.c:1427      ADJSP +10
.org 0x50CA
    LDI16 RP0,0x000C ; graphics.c:1429      LDI16 RP0,0x000C
.org 0x50CE
    LDI R1,0x00 ; graphics.c:1430      LDI R1,0
.org 0x50D1
    PUSH16 RP0 ; graphics.c:1431      PUSH16 RP0
.org 0x50D3
    LDI16 RP0,0x0098 ; graphics.c:1432      LDI16 RP0,0x0098
.org 0x50D7
    PUSH16 RP0 ; graphics.c:1433      PUSH16 RP0
.org 0x50D9
    LDI16 RP0,0x00CC ; graphics.c:1434      LDI16 RP0,0x00CC
.org 0x50DD
    PUSH16 RP0 ; graphics.c:1435      PUSH16 RP0
.org 0x50DF
    LDXI16 RP0,[RP3+0] ; graphics.c:1436      LDXI16 RP0,[RP3+0]
.org 0x50E2
    ANDI R0,0x04 ; graphics.c:1437      ANDI R0,4
.org 0x50E5
    LDI R1,0x00 ; graphics.c:1438      LDI R1,0
.org 0x50E8
    OR R0,R1 ; graphics.c:1439      OR R0,R1
.org 0x50EA
    BEQ +6 ; graphics.c:1440      BEQ L_117
.org 0x50EC
    LDI16 RP0,0x8014 ; graphics.c:1442      LDI16 RP0,0x8014
.org 0x50F0
    JR +4 ; graphics.c:1443      JR L_118
.org 0x50F2
    LDI16 RP0,0x800C ; graphics.c:1445      LDI16 RP0,0x800C
.org 0x50F6
    PUSH16 RP0 ; graphics.c:1447      PUSH16 RP0
.org 0x50F8
    LDI16 RP0,0x0003 ; graphics.c:1448      LDI16 RP0,0x0003
.org 0x50FC
    LDI R1,0x00 ; graphics.c:1449      LDI R1,0
.org 0x50FF
    PUSH16 RP0 ; graphics.c:1450      PUSH16 RP0
.org 0x5101
    CALL 0x5111 ; graphics.c:1451      CALL fn_sprite_78
.org 0x5104
    ADJSP +10 ; graphics.c:1452      ADJSP +10
.org 0x5106
    LDI16 RP0,0x0000 ; graphics.c:1454      LDI16 RP0,0
.org 0x510A
    LDI16 RP1,0x0010 ; graphics.c:1456      LDI16 RP1,16
.org 0x510E
    ADD16 RP3,RP1 ; graphics.c:1457      ADD16 RP3,RP1
.org 0x5110
    RET ; graphics.c:1458      RET
.org 0x5111
    LDI16 RP1,0x0010 ; graphics.c:1462      LDI16 RP1,16
.org 0x5115
    SUB16 RP3,RP1 ; graphics.c:1463      SUB16 RP3,RP1
.org 0x5117
    LDI16 RP1,0xA000 ; graphics.c:1464      LDI16 RP1,0xA000
.org 0x511B
    CMP16 RP3,RP1 ; graphics.c:1465      CMP16 RP3,RP1
.org 0x511D
    BHS +3 ; graphics.c:1466      BHS +3
.org 0x511F
    JMP 0x5CC1 ; graphics.c:1467      JMP __frame_fault
.org 0x5122
    LDS16 RP0,[SP+10] ; graphics.c:1468      LDS16 RP0,[SP+10]
.org 0x5125
    STXI [RP3+0],R0 ; graphics.c:1469      STXI [RP3+0],R0
.org 0x5128
    LDS16 RP0,[SP+8] ; graphics.c:1470      LDS16 RP0,[SP+8]
.org 0x512B
    STXI16 [RP3+1],RP0 ; graphics.c:1471      STXI16 [RP3+1],RP0
.org 0x512E
    LDS16 RP0,[SP+6] ; graphics.c:1472      LDS16 RP0,[SP+6]
.org 0x5131
    STXI16 [RP3+3],RP0 ; graphics.c:1473      STXI16 [RP3+3],RP0
.org 0x5134
    LDS16 RP0,[SP+4] ; graphics.c:1474      LDS16 RP0,[SP+4]
.org 0x5137
    STXI16 [RP3+5],RP0 ; graphics.c:1475      STXI16 [RP3+5],RP0
.org 0x513A
    LDS16 RP0,[SP+2] ; graphics.c:1476      LDS16 RP0,[SP+2]
.org 0x513D
    STXI [RP3+7],R0 ; graphics.c:1477      STXI [RP3+7],R0
.org 0x5140
    LDXI R0,[RP3+7] ; graphics.c:1480      LDXI R0,[RP3+7]
.org 0x5143
    LDI R1,0x00 ; graphics.c:1481      LDI R1,0
.org 0x5146
    OR R0,R1 ; graphics.c:1482      OR R0,R1
.org 0x5148
    LDI16 RP0,0x0000 ; graphics.c:1483      LDI16 RP0,0
.org 0x514C
    BNE +2 ; graphics.c:1484      BNE +2
.org 0x514E
    INC16 RP0 ; graphics.c:1485      INC16 RP0
.org 0x5150
    OR R0,R1 ; graphics.c:1486      OR R0,R1
.org 0x5152
    BEQ +39 ; graphics.c:1487      BEQ L_124
.org 0x5154
    LDI16 RP0,0x8258 ; graphics.c:1489      LDI16 RP0,g_oldon_252
.org 0x5158
    LDXI R2,[RP3+0] ; graphics.c:1490      LDXI R2,[RP3+0]
.org 0x515B
    LDI R3,0x00 ; graphics.c:1491      LDI R3,0
.org 0x515E
    ADD16 RP0,RP1 ; graphics.c:1492      ADD16 RP0,RP1
.org 0x5160
    LDX R0,[RP0] ; graphics.c:1493      LDX R0,[RP0]
.org 0x5162
    LDI R1,0x00 ; graphics.c:1494      LDI R1,0
.org 0x5165
    OR R0,R1 ; graphics.c:1495      OR R0,R1
.org 0x5167
    LDI16 RP0,0x0000 ; graphics.c:1496      LDI16 RP0,0
.org 0x516B
    BNE +2 ; graphics.c:1497      BNE +2
.org 0x516D
    INC16 RP0 ; graphics.c:1498      INC16 RP0
.org 0x516F
    OR R0,R1 ; graphics.c:1499      OR R0,R1
.org 0x5171
    LDI16 RP0,0x0000 ; graphics.c:1500      LDI16 RP0,0
.org 0x5175
    BEQ +2 ; graphics.c:1501      BEQ +2
.org 0x5177
    INC16 RP0 ; graphics.c:1502      INC16 RP0
.org 0x5179
    JR +4 ; graphics.c:1503      JR L_125
.org 0x517B
    LDI16 RP0,0x0000 ; graphics.c:1505      LDI16 RP0,0
.org 0x517F
    OR R0,R1 ; graphics.c:1507      OR R0,R1
.org 0x5181
    BEQ +7 ; graphics.c:1508      BEQ L_122
.org 0x5183
    LDI16 RP0,0x0000 ; graphics.c:1510      LDI16 RP0,0
.org 0x5187
    JMP 0x52E5 ; graphics.c:1511      JMP L_119
.org 0x518A
    LDXI R0,[RP3+7] ; graphics.c:1514      LDXI R0,[RP3+7]
.org 0x518D
    LDI R1,0x00 ; graphics.c:1515      LDI R1,0
.org 0x5190
    PUSH16 RP0 ; graphics.c:1516      PUSH16 RP0
.org 0x5192
    LDI16 RP0,0x8258 ; graphics.c:1517      LDI16 RP0,g_oldon_252
.org 0x5196
    LDXI R2,[RP3+0] ; graphics.c:1518      LDXI R2,[RP3+0]
.org 0x5199
    LDI R3,0x00 ; graphics.c:1519      LDI R3,0
.org 0x519C
    ADD16 RP0,RP1 ; graphics.c:1520      ADD16 RP0,RP1
.org 0x519E
    LDX R0,[RP0] ; graphics.c:1521      LDX R0,[RP0]
.org 0x51A0
    LDI R1,0x00 ; graphics.c:1522      LDI R1,0
.org 0x51A3
    MOV16 RP1,RP0 ; graphics.c:1523      MOV16 RP1,RP0
.org 0x51A5
    POP16 RP0 ; graphics.c:1524      POP16 RP0
.org 0x51A7
    CMP16 RP0,RP1 ; graphics.c:1525      CMP16 RP0,RP1
.org 0x51A9
    BNE +49 ; graphics.c:1526      BNE L_132
.org 0x51AB
    LDXI16 RP0,[RP3+1] ; graphics.c:1528      LDXI16 RP0,[RP3+1]
.org 0x51AE
    PUSH16 RP0 ; graphics.c:1529      PUSH16 RP0
.org 0x51B0
    LDI16 RP0,0x815C ; graphics.c:1530      LDI16 RP0,g_oldx_0
.org 0x51B4
    LDXI R2,[RP3+0] ; graphics.c:1531      LDXI R2,[RP3+0]
.org 0x51B7
    LDI R3,0x00 ; graphics.c:1532      LDI R3,0
.org 0x51BA
    ADD16 RP1,RP1 ; graphics.c:1533      ADD16 RP1,RP1
.org 0x51BC
    ADD16 RP0,RP1 ; graphics.c:1534      ADD16 RP0,RP1
.org 0x51BE
    LDX16 RP0,[RP0] ; graphics.c:1535      LDX16 RP0,[RP0]
.org 0x51C0
    MOV16 RP1,RP0 ; graphics.c:1536      MOV16 RP1,RP0
.org 0x51C2
    POP16 RP0 ; graphics.c:1537      POP16 RP0
.org 0x51C4
    CMP16 RP0,RP1 ; graphics.c:1538      CMP16 RP0,RP1
.org 0x51C6
    LDI16 RP0,0x0001 ; graphics.c:1539      LDI16 RP0,1
.org 0x51CA
    BEQ +4 ; graphics.c:1540      BEQ +4
.org 0x51CC
    LDI16 RP0,0x0000 ; graphics.c:1541      LDI16 RP0,0
.org 0x51D0
    OR R0,R1 ; graphics.c:1542      OR R0,R1
.org 0x51D2
    LDI16 RP0,0x0000 ; graphics.c:1543      LDI16 RP0,0
.org 0x51D6
    BEQ +2 ; graphics.c:1544      BEQ +2
.org 0x51D8
    INC16 RP0 ; graphics.c:1545      INC16 RP0
.org 0x51DA
    JR +4 ; graphics.c:1546      JR L_133
.org 0x51DC
    LDI16 RP0,0x0000 ; graphics.c:1548      LDI16 RP0,0
.org 0x51E0
    OR R0,R1 ; graphics.c:1550      OR R0,R1
.org 0x51E2
    BEQ +49 ; graphics.c:1551      BEQ L_130
.org 0x51E4
    LDXI16 RP0,[RP3+3] ; graphics.c:1553      LDXI16 RP0,[RP3+3]
.org 0x51E7
    PUSH16 RP0 ; graphics.c:1554      PUSH16 RP0
.org 0x51E9
    LDI16 RP0,0x81B0 ; graphics.c:1555      LDI16 RP0,g_oldy_84
.org 0x51ED
    LDXI R2,[RP3+0] ; graphics.c:1556      LDXI R2,[RP3+0]
.org 0x51F0
    LDI R3,0x00 ; graphics.c:1557      LDI R3,0
.org 0x51F3
    ADD16 RP1,RP1 ; graphics.c:1558      ADD16 RP1,RP1
.org 0x51F5
    ADD16 RP0,RP1 ; graphics.c:1559      ADD16 RP0,RP1
.org 0x51F7
    LDX16 RP0,[RP0] ; graphics.c:1560      LDX16 RP0,[RP0]
.org 0x51F9
    MOV16 RP1,RP0 ; graphics.c:1561      MOV16 RP1,RP0
.org 0x51FB
    POP16 RP0 ; graphics.c:1562      POP16 RP0
.org 0x51FD
    CMP16 RP0,RP1 ; graphics.c:1563      CMP16 RP0,RP1
.org 0x51FF
    LDI16 RP0,0x0001 ; graphics.c:1564      LDI16 RP0,1
.org 0x5203
    BEQ +4 ; graphics.c:1565      BEQ +4
.org 0x5205
    LDI16 RP0,0x0000 ; graphics.c:1566      LDI16 RP0,0
.org 0x5209
    OR R0,R1 ; graphics.c:1567      OR R0,R1
.org 0x520B
    LDI16 RP0,0x0000 ; graphics.c:1568      LDI16 RP0,0
.org 0x520F
    BEQ +2 ; graphics.c:1569      BEQ +2
.org 0x5211
    INC16 RP0 ; graphics.c:1570      INC16 RP0
.org 0x5213
    JR +4 ; graphics.c:1571      JR L_131
.org 0x5215
    LDI16 RP0,0x0000 ; graphics.c:1573      LDI16 RP0,0
.org 0x5219
    OR R0,R1 ; graphics.c:1575      OR R0,R1
.org 0x521B
    BEQ +49 ; graphics.c:1576      BEQ L_128
.org 0x521D
    LDXI16 RP0,[RP3+5] ; graphics.c:1578      LDXI16 RP0,[RP3+5]
.org 0x5220
    PUSH16 RP0 ; graphics.c:1579      PUSH16 RP0
.org 0x5222
    LDI16 RP0,0x8204 ; graphics.c:1580      LDI16 RP0,g_oldtile_168
.org 0x5226
    LDXI R2,[RP3+0] ; graphics.c:1581      LDXI R2,[RP3+0]
.org 0x5229
    LDI R3,0x00 ; graphics.c:1582      LDI R3,0
.org 0x522C
    ADD16 RP1,RP1 ; graphics.c:1583      ADD16 RP1,RP1
.org 0x522E
    ADD16 RP0,RP1 ; graphics.c:1584      ADD16 RP0,RP1
.org 0x5230
    LDX16 RP0,[RP0] ; graphics.c:1585      LDX16 RP0,[RP0]
.org 0x5232
    MOV16 RP1,RP0 ; graphics.c:1586      MOV16 RP1,RP0
.org 0x5234
    POP16 RP0 ; graphics.c:1587      POP16 RP0
.org 0x5236
    CMP16 RP0,RP1 ; graphics.c:1588      CMP16 RP0,RP1
.org 0x5238
    LDI16 RP0,0x0001 ; graphics.c:1589      LDI16 RP0,1
.org 0x523C
    BEQ +4 ; graphics.c:1590      BEQ +4
.org 0x523E
    LDI16 RP0,0x0000 ; graphics.c:1591      LDI16 RP0,0
.org 0x5242
    OR R0,R1 ; graphics.c:1592      OR R0,R1
.org 0x5244
    LDI16 RP0,0x0000 ; graphics.c:1593      LDI16 RP0,0
.org 0x5248
    BEQ +2 ; graphics.c:1594      BEQ +2
.org 0x524A
    INC16 RP0 ; graphics.c:1595      INC16 RP0
.org 0x524C
    JR +4 ; graphics.c:1596      JR L_129
.org 0x524E
    LDI16 RP0,0x0000 ; graphics.c:1598      LDI16 RP0,0
.org 0x5252
    OR R0,R1 ; graphics.c:1600      OR R0,R1
.org 0x5254
    BEQ +7 ; graphics.c:1601      BEQ L_126
.org 0x5256
    LDI16 RP0,0x0000 ; graphics.c:1603      LDI16 RP0,0
.org 0x525A
    JMP 0x52E5 ; graphics.c:1604      JMP L_119
.org 0x525D
    LDXI R0,[RP3+0] ; graphics.c:1607      LDXI R0,[RP3+0]
.org 0x5260
    LDI R1,0x00 ; graphics.c:1608      LDI R1,0
.org 0x5263
    PUSH16 RP0 ; graphics.c:1609      PUSH16 RP0
.org 0x5265
    LDXI16 RP0,[RP3+1] ; graphics.c:1610      LDXI16 RP0,[RP3+1]
.org 0x5268
    PUSH16 RP0 ; graphics.c:1611      PUSH16 RP0
.org 0x526A
    LDXI16 RP0,[RP3+3] ; graphics.c:1612      LDXI16 RP0,[RP3+3]
.org 0x526D
    PUSH16 RP0 ; graphics.c:1613      PUSH16 RP0
.org 0x526F
    LDXI16 RP0,[RP3+5] ; graphics.c:1614      LDXI16 RP0,[RP3+5]
.org 0x5272
    PUSH16 RP0 ; graphics.c:1615      PUSH16 RP0
.org 0x5274
    LDXI R0,[RP3+7] ; graphics.c:1616      LDXI R0,[RP3+7]
.org 0x5277
    LDI R1,0x00 ; graphics.c:1617      LDI R1,0
.org 0x527A
    PUSH16 RP0 ; graphics.c:1618      PUSH16 RP0
.org 0x527C
    CALL 0x6D80 ; graphics.c:1619      CALL c_61686E385F7370726974655F736574
.org 0x527F
    ADJSP +10 ; graphics.c:1620      ADJSP +10
.org 0x5281
    LDI16 RP0,0x815C ; graphics.c:1622      LDI16 RP0,g_oldx_0
.org 0x5285
    LDXI R2,[RP3+0] ; graphics.c:1623      LDXI R2,[RP3+0]
.org 0x5288
    LDI R3,0x00 ; graphics.c:1624      LDI R3,0
.org 0x528B
    ADD16 RP1,RP1 ; graphics.c:1625      ADD16 RP1,RP1
.org 0x528D
    ADD16 RP0,RP1 ; graphics.c:1626      ADD16 RP0,RP1
.org 0x528F
    PUSH16 RP0 ; graphics.c:1627      PUSH16 RP0
.org 0x5291
    LDXI16 RP0,[RP3+1] ; graphics.c:1628      LDXI16 RP0,[RP3+1]
.org 0x5294
    POP16 RP1 ; graphics.c:1629      POP16 RP1
.org 0x5296
    STX16 [RP1],RP0 ; graphics.c:1630      STX16 [RP1],RP0
.org 0x5298
    LDI16 RP0,0x81B0 ; graphics.c:1631      LDI16 RP0,g_oldy_84
.org 0x529C
    LDXI R2,[RP3+0] ; graphics.c:1632      LDXI R2,[RP3+0]
.org 0x529F
    LDI R3,0x00 ; graphics.c:1633      LDI R3,0
.org 0x52A2
    ADD16 RP1,RP1 ; graphics.c:1634      ADD16 RP1,RP1
.org 0x52A4
    ADD16 RP0,RP1 ; graphics.c:1635      ADD16 RP0,RP1
.org 0x52A6
    PUSH16 RP0 ; graphics.c:1636      PUSH16 RP0
.org 0x52A8
    LDXI16 RP0,[RP3+3] ; graphics.c:1637      LDXI16 RP0,[RP3+3]
.org 0x52AB
    POP16 RP1 ; graphics.c:1638      POP16 RP1
.org 0x52AD
    STX16 [RP1],RP0 ; graphics.c:1639      STX16 [RP1],RP0
.org 0x52AF
    LDI16 RP0,0x8204 ; graphics.c:1640      LDI16 RP0,g_oldtile_168
.org 0x52B3
    LDXI R2,[RP3+0] ; graphics.c:1641      LDXI R2,[RP3+0]
.org 0x52B6
    LDI R3,0x00 ; graphics.c:1642      LDI R3,0
.org 0x52B9
    ADD16 RP1,RP1 ; graphics.c:1643      ADD16 RP1,RP1
.org 0x52BB
    ADD16 RP0,RP1 ; graphics.c:1644      ADD16 RP0,RP1
.org 0x52BD
    PUSH16 RP0 ; graphics.c:1645      PUSH16 RP0
.org 0x52BF
    LDXI16 RP0,[RP3+5] ; graphics.c:1646      LDXI16 RP0,[RP3+5]
.org 0x52C2
    POP16 RP1 ; graphics.c:1647      POP16 RP1
.org 0x52C4
    STX16 [RP1],RP0 ; graphics.c:1648      STX16 [RP1],RP0
.org 0x52C6
    LDI16 RP0,0x8258 ; graphics.c:1649      LDI16 RP0,g_oldon_252
.org 0x52CA
    LDXI R2,[RP3+0] ; graphics.c:1650      LDXI R2,[RP3+0]
.org 0x52CD
    LDI R3,0x00 ; graphics.c:1651      LDI R3,0
.org 0x52D0
    ADD16 RP0,RP1 ; graphics.c:1652      ADD16 RP0,RP1
.org 0x52D2
    PUSH16 RP0 ; graphics.c:1653      PUSH16 RP0
.org 0x52D4
    LDXI R0,[RP3+7] ; graphics.c:1654      LDXI R0,[RP3+7]
.org 0x52D7
    LDI R1,0x00 ; graphics.c:1655      LDI R1,0
.org 0x52DA
    LDI R1,0x00 ; graphics.c:1656      LDI R1,0
.org 0x52DD
    POP16 RP1 ; graphics.c:1657      POP16 RP1
.org 0x52DF
    STX [RP1],R0 ; graphics.c:1658      STX [RP1],R0
.org 0x52E1
    LDI16 RP0,0x0000 ; graphics.c:1660      LDI16 RP0,0
.org 0x52E5
    LDI16 RP1,0x0010 ; graphics.c:1662      LDI16 RP1,16
.org 0x52E9
    ADD16 RP3,RP1 ; graphics.c:1663      ADD16 RP3,RP1
.org 0x52EB
    RET ; graphics.c:1664      RET
.org 0x52EC
    LDI16 RP1,0x000D ; graphics.c:1668      LDI16 RP1,13
.org 0x52F0
    SUB16 RP3,RP1 ; graphics.c:1669      SUB16 RP3,RP1
.org 0x52F2
    LDI16 RP1,0xA000 ; graphics.c:1670      LDI16 RP1,0xA000
.org 0x52F6
    CMP16 RP3,RP1 ; graphics.c:1671      CMP16 RP3,RP1
.org 0x52F8
    BHS +3 ; graphics.c:1672      BHS +3
.org 0x52FA
    JMP 0x5CC1 ; graphics.c:1673      JMP __frame_fault
.org 0x52FD
    LDS16 RP0,[SP+6] ; graphics.c:1674      LDS16 RP0,[SP+6]
.org 0x5300
    STXI16 [RP3+0],RP0 ; graphics.c:1675      STXI16 [RP3+0],RP0
.org 0x5303
    LDS16 RP0,[SP+4] ; graphics.c:1676      LDS16 RP0,[SP+4]
.org 0x5306
    STXI16 [RP3+2],RP0 ; graphics.c:1677      STXI16 [RP3+2],RP0
.org 0x5309
    LDS16 RP0,[SP+2] ; graphics.c:1678      LDS16 RP0,[SP+2]
.org 0x530C
    STXI16 [RP3+4],RP0 ; graphics.c:1679      STXI16 [RP3+4],RP0
.org 0x530F
    JMP 0x551D ; graphics.c:1687      JMP L_146
.org 0x5312
    LDI16 RP0,0x0000 ; graphics.c:1690      LDI16 RP0,0x0000
.org 0x5316
    LDI R1,0x00 ; graphics.c:1691      LDI R1,0
.org 0x5319
    STXI [RP3+10],R0 ; graphics.c:1692      STXI [RP3+10],R0
.org 0x531C
    JR +18 ; graphics.c:1693      JR L_152
.org 0x531E
    LDXI R0,[RP3+10] ; graphics.c:1695      LDXI R0,[RP3+10]
.org 0x5321
    LDI R1,0x00 ; graphics.c:1696      LDI R1,0
.org 0x5324
    MOV16 RP2,RP0 ; graphics.c:1697      MOV16 RP2,RP0
.org 0x5326
    INC16 RP0 ; graphics.c:1698      INC16 RP0
.org 0x5328
    LDI R1,0x00 ; graphics.c:1699      LDI R1,0
.org 0x532B
    STXI [RP3+10],R0 ; graphics.c:1700      STXI [RP3+10],R0
.org 0x532E
    MOV16 RP0,RP2 ; graphics.c:1701      MOV16 RP0,RP2
.org 0x5330
    LDI16 RP0,0x84BD ; graphics.c:1704      LDI16 RP0,g_glyph_chars_865
.org 0x5334
    LDXI R2,[RP3+10] ; graphics.c:1705      LDXI R2,[RP3+10]
.org 0x5337
    LDI R3,0x00 ; graphics.c:1706      LDI R3,0
.org 0x533A
    ADD16 RP0,RP1 ; graphics.c:1707      ADD16 RP0,RP1
.org 0x533C
    LDX R0,[RP0] ; graphics.c:1708      LDX R0,[RP0]
.org 0x533E
    LDI R1,0x00 ; graphics.c:1709      LDI R1,0
.org 0x5341
    OR R0,R1 ; graphics.c:1710      OR R0,R1
.org 0x5343
    BEQ +55 ; graphics.c:1711      BEQ L_153
.org 0x5345
    LDI16 RP0,0x84BD ; graphics.c:1713      LDI16 RP0,g_glyph_chars_865
.org 0x5349
    LDXI R2,[RP3+10] ; graphics.c:1714      LDXI R2,[RP3+10]
.org 0x534C
    LDI R3,0x00 ; graphics.c:1715      LDI R3,0
.org 0x534F
    ADD16 RP0,RP1 ; graphics.c:1716      ADD16 RP0,RP1
.org 0x5351
    LDX R0,[RP0] ; graphics.c:1717      LDX R0,[RP0]
.org 0x5353
    LDI R1,0x00 ; graphics.c:1718      LDI R1,0
.org 0x5356
    PUSH16 RP0 ; graphics.c:1719      PUSH16 RP0
.org 0x5358
    LDXI16 RP0,[RP3+4] ; graphics.c:1720      LDXI16 RP0,[RP3+4]
.org 0x535B
    LDX R0,[RP0] ; graphics.c:1721      LDX R0,[RP0]
.org 0x535D
    LDI R1,0x00 ; graphics.c:1722      LDI R1,0
.org 0x5360
    MOV16 RP1,RP0 ; graphics.c:1723      MOV16 RP1,RP0
.org 0x5362
    POP16 RP0 ; graphics.c:1724      POP16 RP0
.org 0x5364
    CMP16 RP0,RP1 ; graphics.c:1725      CMP16 RP0,RP1
.org 0x5366
    LDI16 RP0,0x0001 ; graphics.c:1726      LDI16 RP0,1
.org 0x536A
    BNE +4 ; graphics.c:1727      BNE +4
.org 0x536C
    LDI16 RP0,0x0000 ; graphics.c:1728      LDI16 RP0,0
.org 0x5370
    OR R0,R1 ; graphics.c:1729      OR R0,R1
.org 0x5372
    LDI16 RP0,0x0000 ; graphics.c:1730      LDI16 RP0,0
.org 0x5376
    BEQ +2 ; graphics.c:1731      BEQ +2
.org 0x5378
    INC16 RP0 ; graphics.c:1732      INC16 RP0
.org 0x537A
    JR +4 ; graphics.c:1733      JR L_154
.org 0x537C
    LDI16 RP0,0x0000 ; graphics.c:1735      LDI16 RP0,0
.org 0x5380
    OR R0,R1 ; graphics.c:1737      OR R0,R1
.org 0x5382
    BNE -102 ; graphics.c:1738      BNE L_149
.org 0x5384
    LDI16 RP0,0x84BD ; graphics.c:1743      LDI16 RP0,g_glyph_chars_865
.org 0x5388
    LDXI R2,[RP3+10] ; graphics.c:1744      LDXI R2,[RP3+10]
.org 0x538B
    LDI R3,0x00 ; graphics.c:1745      LDI R3,0
.org 0x538E
    ADD16 RP0,RP1 ; graphics.c:1746      ADD16 RP0,RP1
.org 0x5390
    LDX R0,[RP0] ; graphics.c:1747      LDX R0,[RP0]
.org 0x5392
    LDI R1,0x00 ; graphics.c:1748      LDI R1,0
.org 0x5395
    OR R0,R1 ; graphics.c:1749      OR R0,R1
.org 0x5397
    LDI16 RP0,0x0000 ; graphics.c:1750      LDI16 RP0,0
.org 0x539B
    BNE +2 ; graphics.c:1751      BNE +2
.org 0x539D
    INC16 RP0 ; graphics.c:1752      INC16 RP0
.org 0x539F
    OR R0,R1 ; graphics.c:1753      OR R0,R1
.org 0x53A1
    BEQ +10 ; graphics.c:1754      BEQ L_155
.org 0x53A3
    LDI16 RP0,0x0024 ; graphics.c:1756      LDI16 RP0,0x0024
.org 0x53A7
    LDI R1,0x00 ; graphics.c:1757      LDI R1,0
.org 0x53AA
    STXI [RP3+10],R0 ; graphics.c:1758      STXI [RP3+10],R0
.org 0x53AD
    LDXI R0,[RP3+10] ; graphics.c:1761      LDXI R0,[RP3+10]
.org 0x53B0
    LDI R1,0x00 ; graphics.c:1762      LDI R1,0
.org 0x53B3
    SHL R0 ; graphics.c:1763      SHL R0
.org 0x53B5
    RCL R1 ; graphics.c:1764      RCL R1
.org 0x53B7
    SHL R0 ; graphics.c:1765      SHL R0
.org 0x53B9
    RCL R1 ; graphics.c:1766      RCL R1
.org 0x53BB
    SHL R0 ; graphics.c:1767      SHL R0
.org 0x53BD
    RCL R1 ; graphics.c:1768      RCL R1
.org 0x53BF
    STXI16 [RP3+8],RP0 ; graphics.c:1769      STXI16 [RP3+8],RP0
.org 0x53C2
    LDI16 RP0,0x0000 ; graphics.c:1771      LDI16 RP0,0x0000
.org 0x53C6
    LDI R1,0x00 ; graphics.c:1772      LDI R1,0
.org 0x53C9
    STXI [RP3+11],R0 ; graphics.c:1773      STXI [RP3+11],R0
.org 0x53CC
    JMP 0x54F4 ; graphics.c:1774      JMP L_161
.org 0x53CF
    LDXI16 RP0,[RP3+2] ; graphics.c:1777      LDXI16 RP0,[RP3+2]
.org 0x53D2
    LDXI R2,[RP3+11] ; graphics.c:1778      LDXI R2,[RP3+11]
.org 0x53D5
    LDI R3,0x00 ; graphics.c:1779      LDI R3,0
.org 0x53D8
    ADD16 RP0,RP1 ; graphics.c:1780      ADD16 RP0,RP1
.org 0x53DA
    LDI16 RP1,0x00A0 ; graphics.c:1781      LDI16 RP1,0x00A0
.org 0x53DE
    CALL 0x5CC4 ; graphics.c:1782      CALL __mul
.org 0x53E1
    PUSH16 RP0 ; graphics.c:1783      PUSH16 RP0
.org 0x53E3
    LDXI16 RP0,[RP3+0] ; graphics.c:1784      LDXI16 RP0,[RP3+0]
.org 0x53E6
    SHR R1 ; graphics.c:1785      SHR R1
.org 0x53E8
    RCR R0 ; graphics.c:1786      RCR R0
.org 0x53EA
    MOV16 RP1,RP0 ; graphics.c:1787      MOV16 RP1,RP0
.org 0x53EC
    POP16 RP0 ; graphics.c:1788      POP16 RP0
.org 0x53EE
    ADD16 RP0,RP1 ; graphics.c:1789      ADD16 RP0,RP1
.org 0x53F0
    STXI16 [RP3+6],RP0 ; graphics.c:1790      STXI16 [RP3+6],RP0
.org 0x53F3
    LDI16 RP0,0xF104 ; graphics.c:1791      LDI16 RP0,0xF104
.org 0x53F7
    PUSH16 RP0 ; graphics.c:1792      PUSH16 RP0
.org 0x53F9
    LDXI16 RP0,[RP3+6] ; graphics.c:1793      LDXI16 RP0,[RP3+6]
.org 0x53FC
    LDI R1,0x00 ; graphics.c:1794      LDI R1,0
.org 0x53FF
    LDI R1,0x00 ; graphics.c:1795      LDI R1,0
.org 0x5402
    POP16 RP1 ; graphics.c:1796      POP16 RP1
.org 0x5404
    STX [RP1],R0 ; graphics.c:1797      STX [RP1],R0
.org 0x5406
    LDI16 RP0,0xF105 ; graphics.c:1798      LDI16 RP0,0xF105
.org 0x540A
    PUSH16 RP0 ; graphics.c:1799      PUSH16 RP0
.org 0x540C
    LDXI16 RP0,[RP3+6] ; graphics.c:1800      LDXI16 RP0,[RP3+6]
.org 0x540F
    MOV R0,R1 ; graphics.c:1801      MOV R0,R1
.org 0x5411
    LDI R1,0x00 ; graphics.c:1802      LDI R1,0
.org 0x5414
    LDI R1,0x00 ; graphics.c:1803      LDI R1,0
.org 0x5417
    LDI R1,0x00 ; graphics.c:1804      LDI R1,0
.org 0x541A
    POP16 RP1 ; graphics.c:1805      POP16 RP1
.org 0x541C
    STX [RP1],R0 ; graphics.c:1806      STX [RP1],R0
.org 0x541E
    LDI16 RP0,0xF107 ; graphics.c:1807      LDI16 RP0,0xF107
.org 0x5422
    PUSH16 RP0 ; graphics.c:1808      PUSH16 RP0
.org 0x5424
    LDI16 RP0,0x0001 ; graphics.c:1809      LDI16 RP0,0x0001
.org 0x5428
    LDI R1,0x00 ; graphics.c:1810      LDI R1,0
.org 0x542B
    POP16 RP1 ; graphics.c:1811      POP16 RP1
.org 0x542D
    STX [RP1],R0 ; graphics.c:1812      STX [RP1],R0
.org 0x542F
    LDI16 RP0,0x84E3 ; graphics.c:1814      LDI16 RP0,g_glyph_data_903
.org 0x5433
    PUSH16 RP0 ; graphics.c:1815      PUSH16 RP0
.org 0x5435
    LDXI16 RP0,[RP3+8] ; graphics.c:1816      LDXI16 RP0,[RP3+8]
.org 0x5438
    MOV16 RP2,RP0 ; graphics.c:1817      MOV16 RP2,RP0
.org 0x543A
    INC16 RP0 ; graphics.c:1818      INC16 RP0
.org 0x543C
    STXI16 [RP3+8],RP0 ; graphics.c:1819      STXI16 [RP3+8],RP0
.org 0x543F
    MOV16 RP0,RP2 ; graphics.c:1820      MOV16 RP0,RP2
.org 0x5441
    MOV16 RP1,RP0 ; graphics.c:1821      MOV16 RP1,RP0
.org 0x5443
    POP16 RP0 ; graphics.c:1822      POP16 RP0
.org 0x5445
    ADD16 RP0,RP1 ; graphics.c:1823      ADD16 RP0,RP1
.org 0x5447
    LDX R0,[RP0] ; graphics.c:1824      LDX R0,[RP0]
.org 0x5449
    LDI R1,0x00 ; graphics.c:1825      LDI R1,0
.org 0x544C
    LDI R1,0x00 ; graphics.c:1826      LDI R1,0
.org 0x544F
    STXI [RP3+12],R0 ; graphics.c:1827      STXI [RP3+12],R0
.org 0x5452
    LDI16 RP0,0xF106 ; graphics.c:1828      LDI16 RP0,0xF106
.org 0x5456
    PUSH16 RP0 ; graphics.c:1829      PUSH16 RP0
.org 0x5458
    LDI16 RP0,0x860B ; graphics.c:1830      LDI16 RP0,g_pixel_pair_1199
.org 0x545C
    PUSH16 RP0 ; graphics.c:1831      PUSH16 RP0
.org 0x545E
    LDXI R0,[RP3+12] ; graphics.c:1832      LDXI R0,[RP3+12]
.org 0x5461
    LDI R1,0x00 ; graphics.c:1833      LDI R1,0
.org 0x5464
    SAR R1 ; graphics.c:1834      SAR R1
.org 0x5466
    RCR R0 ; graphics.c:1835      RCR R0
.org 0x5468
    SAR R1 ; graphics.c:1836      SAR R1
.org 0x546A
    RCR R0 ; graphics.c:1837      RCR R0
.org 0x546C
    SAR R1 ; graphics.c:1838      SAR R1
.org 0x546E
    RCR R0 ; graphics.c:1839      RCR R0
.org 0x5470
    SAR R1 ; graphics.c:1840      SAR R1
.org 0x5472
    RCR R0 ; graphics.c:1841      RCR R0
.org 0x5474
    MOV16 RP1,RP0 ; graphics.c:1842      MOV16 RP1,RP0
.org 0x5476
    POP16 RP0 ; graphics.c:1843      POP16 RP0
.org 0x5478
    ADD16 RP0,RP1 ; graphics.c:1844      ADD16 RP0,RP1
.org 0x547A
    LDX R0,[RP0] ; graphics.c:1845      LDX R0,[RP0]
.org 0x547C
    LDI R1,0x00 ; graphics.c:1846      LDI R1,0
.org 0x547F
    LDI R1,0x00 ; graphics.c:1847      LDI R1,0
.org 0x5482
    POP16 RP1 ; graphics.c:1848      POP16 RP1
.org 0x5484
    STX [RP1],R0 ; graphics.c:1849      STX [RP1],R0
.org 0x5486
    LDI16 RP0,0xF106 ; graphics.c:1850      LDI16 RP0,0xF106
.org 0x548A
    PUSH16 RP0 ; graphics.c:1851      PUSH16 RP0
.org 0x548C
    LDI16 RP0,0x860B ; graphics.c:1852      LDI16 RP0,g_pixel_pair_1199
.org 0x5490
    PUSH16 RP0 ; graphics.c:1853      PUSH16 RP0
.org 0x5492
    LDXI R0,[RP3+12] ; graphics.c:1854      LDXI R0,[RP3+12]
.org 0x5495
    LDI R1,0x00 ; graphics.c:1855      LDI R1,0
.org 0x5498
    SAR R1 ; graphics.c:1856      SAR R1
.org 0x549A
    RCR R0 ; graphics.c:1857      RCR R0
.org 0x549C
    SAR R1 ; graphics.c:1858      SAR R1
.org 0x549E
    RCR R0 ; graphics.c:1859      RCR R0
.org 0x54A0
    ANDI R0,0x03 ; graphics.c:1860      ANDI R0,3
.org 0x54A3
    LDI R1,0x00 ; graphics.c:1861      LDI R1,0
.org 0x54A6
    MOV16 RP1,RP0 ; graphics.c:1862      MOV16 RP1,RP0
.org 0x54A8
    POP16 RP0 ; graphics.c:1863      POP16 RP0
.org 0x54AA
    ADD16 RP0,RP1 ; graphics.c:1864      ADD16 RP0,RP1
.org 0x54AC
    LDX R0,[RP0] ; graphics.c:1865      LDX R0,[RP0]
.org 0x54AE
    LDI R1,0x00 ; graphics.c:1866      LDI R1,0
.org 0x54B1
    LDI R1,0x00 ; graphics.c:1867      LDI R1,0
.org 0x54B4
    POP16 RP1 ; graphics.c:1868      POP16 RP1
.org 0x54B6
    STX [RP1],R0 ; graphics.c:1869      STX [RP1],R0
.org 0x54B8
    LDI16 RP0,0xF106 ; graphics.c:1870      LDI16 RP0,0xF106
.org 0x54BC
    PUSH16 RP0 ; graphics.c:1871      PUSH16 RP0
.org 0x54BE
    LDI16 RP0,0x860B ; graphics.c:1872      LDI16 RP0,g_pixel_pair_1199
.org 0x54C2
    PUSH16 RP0 ; graphics.c:1873      PUSH16 RP0
.org 0x54C4
    LDXI R0,[RP3+12] ; graphics.c:1874      LDXI R0,[RP3+12]
.org 0x54C7
    LDI R1,0x00 ; graphics.c:1875      LDI R1,0
.org 0x54CA
    ANDI R0,0x03 ; graphics.c:1876      ANDI R0,3
.org 0x54CD
    LDI R1,0x00 ; graphics.c:1877      LDI R1,0
.org 0x54D0
    MOV16 RP1,RP0 ; graphics.c:1878      MOV16 RP1,RP0
.org 0x54D2
    POP16 RP0 ; graphics.c:1879      POP16 RP0
.org 0x54D4
    ADD16 RP0,RP1 ; graphics.c:1880      ADD16 RP0,RP1
.org 0x54D6
    LDX R0,[RP0] ; graphics.c:1881      LDX R0,[RP0]
.org 0x54D8
    LDI R1,0x00 ; graphics.c:1882      LDI R1,0
.org 0x54DB
    LDI R1,0x00 ; graphics.c:1883      LDI R1,0
.org 0x54DE
    POP16 RP1 ; graphics.c:1884      POP16 RP1
.org 0x54E0
    STX [RP1],R0 ; graphics.c:1885      STX [RP1],R0
.org 0x54E2
    LDXI R0,[RP3+11] ; graphics.c:1889      LDXI R0,[RP3+11]
.org 0x54E5
    LDI R1,0x00 ; graphics.c:1890      LDI R1,0
.org 0x54E8
    MOV16 RP2,RP0 ; graphics.c:1891      MOV16 RP2,RP0
.org 0x54EA
    INC16 RP0 ; graphics.c:1892      INC16 RP0
.org 0x54EC
    LDI R1,0x00 ; graphics.c:1893      LDI R1,0
.org 0x54EF
    STXI [RP3+11],R0 ; graphics.c:1894      STXI [RP3+11],R0
.org 0x54F2
    MOV16 RP0,RP2 ; graphics.c:1895      MOV16 RP0,RP2
.org 0x54F4
    LDXI R0,[RP3+11] ; graphics.c:1897      LDXI R0,[RP3+11]
.org 0x54F7
    LDI R1,0x00 ; graphics.c:1898      LDI R1,0
.org 0x54FA
    LDI16 RP1,0x0008 ; graphics.c:1899      LDI16 RP1,0x0008
.org 0x54FE
    CMP16 RP0,RP1 ; graphics.c:1900      CMP16 RP0,RP1
.org 0x5500
    BGE +3 ; graphics.c:1901      BGE +3
.org 0x5502
    JMP 0x53CF ; graphics.c:1902      JMP L_158
.org 0x5505
    LDXI16 RP0,[RP3+0] ; graphics.c:1906      LDXI16 RP0,[RP3+0]
.org 0x5508
    LDI16 RP1,0x0006 ; graphics.c:1907      LDI16 RP1,0x0006
.org 0x550C
    ADD16 RP0,RP1 ; graphics.c:1908      ADD16 RP0,RP1
.org 0x550E
    STXI16 [RP3+0],RP0 ; graphics.c:1909      STXI16 [RP3+0],RP0
.org 0x5511
    LDXI16 RP0,[RP3+4] ; graphics.c:1910      LDXI16 RP0,[RP3+4]
.org 0x5514
    MOV16 RP2,RP0 ; graphics.c:1911      MOV16 RP2,RP0
.org 0x5516
    INC16 RP0 ; graphics.c:1912      INC16 RP0
.org 0x5518
    STXI16 [RP3+4],RP0 ; graphics.c:1913      STXI16 [RP3+4],RP0
.org 0x551B
    MOV16 RP0,RP2 ; graphics.c:1914      MOV16 RP0,RP2
.org 0x551D
    LDXI16 RP0,[RP3+4] ; graphics.c:1919      LDXI16 RP0,[RP3+4]
.org 0x5520
    LDX R0,[RP0] ; graphics.c:1920      LDX R0,[RP0]
.org 0x5522
    LDI R1,0x00 ; graphics.c:1921      LDI R1,0
.org 0x5525
    OR R0,R1 ; graphics.c:1922      OR R0,R1
.org 0x5527
    BEQ +3 ; graphics.c:1923      BEQ +3
.org 0x5529
    JMP 0x5312 ; graphics.c:1924      JMP L_143
.org 0x552C
    LDI16 RP0,0x0000 ; graphics.c:1928      LDI16 RP0,0
.org 0x5530
    LDI16 RP1,0x000D ; graphics.c:1930      LDI16 RP1,13
.org 0x5534
    ADD16 RP3,RP1 ; graphics.c:1931      ADD16 RP3,RP1
.org 0x5536
    RET ; graphics.c:1932      RET
.org 0x5537
    LDI16 RP1,0x000C ; graphics.c:1936      LDI16 RP1,12
.org 0x553B
    SUB16 RP3,RP1 ; graphics.c:1937      SUB16 RP3,RP1
.org 0x553D
    LDI16 RP1,0xA000 ; graphics.c:1938      LDI16 RP1,0xA000
.org 0x5541
    CMP16 RP3,RP1 ; graphics.c:1939      CMP16 RP3,RP1
.org 0x5543
    BHS +3 ; graphics.c:1940      BHS +3
.org 0x5545
    JMP 0x5CC1 ; graphics.c:1941      JMP __frame_fault
.org 0x5548
    LDI16 RP0,0x0000 ; graphics.c:1950      LDI16 RP0,0x0000
.org 0x554C
    LDI R1,0x00 ; graphics.c:1951      LDI R1,0
.org 0x554F
    STXI [RP3+0],R0 ; graphics.c:1952      STXI [RP3+0],R0
.org 0x5552
    JMP 0x56FE ; graphics.c:1953      JMP L_176
.org 0x5555
    LDXI R0,[RP3+0] ; graphics.c:1955      LDXI R0,[RP3+0]
.org 0x5558
    LDI R1,0x00 ; graphics.c:1956      LDI R1,0
.org 0x555B
    LD R2,[0x8147] ; graphics.c:1957      LD R2,[c_6C69766573]
.org 0x555F
    LDI R3,0x00 ; graphics.c:1958      LDI R3,0
.org 0x5562
    CMP16 RP0,RP1 ; graphics.c:1959      CMP16 RP0,RP1
.org 0x5564
    BGE +6 ; graphics.c:1960      BGE L_178
.org 0x5566
    LDI16 RP0,0x0009 ; graphics.c:1962      LDI16 RP0,0x0009
.org 0x556A
    JR +4 ; graphics.c:1963      JR L_179
.org 0x556C
    LDI16 RP0,0x000B ; graphics.c:1965      LDI16 RP0,0x000B
.org 0x5570
    LDI R1,0x00 ; graphics.c:1967      LDI R1,0
.org 0x5573
    STXI [RP3+3],R0 ; graphics.c:1968      STXI [RP3+3],R0
.org 0x5576
    LDI16 RP0,0x0000 ; graphics.c:1969      LDI16 RP0,0x0000
.org 0x557A
    LDI R1,0x00 ; graphics.c:1970      LDI R1,0
.org 0x557D
    STXI [RP3+1],R0 ; graphics.c:1971      STXI [RP3+1],R0
.org 0x5580
    JMP 0x56DB ; graphics.c:1972      JMP L_184
.org 0x5583
    LDI16 RP0,0x0004 ; graphics.c:1974      LDI16 RP0,0x0004
.org 0x5587
    LDXI R2,[RP3+1] ; graphics.c:1975      LDXI R2,[RP3+1]
.org 0x558A
    LDI R3,0x00 ; graphics.c:1976      LDI R3,0
.org 0x558D
    ADD16 RP0,RP1 ; graphics.c:1977      ADD16 RP0,RP1
.org 0x558F
    LDI16 RP1,0x00A0 ; graphics.c:1978      LDI16 RP1,0x00A0
.org 0x5593
    CALL 0x5CC4 ; graphics.c:1979      CALL __mul
.org 0x5596
    LDI16 RP1,0x0084 ; graphics.c:1980      LDI16 RP1,0x0084
.org 0x559A
    ADD16 RP0,RP1 ; graphics.c:1981      ADD16 RP0,RP1
.org 0x559C
    PUSH16 RP0 ; graphics.c:1982      PUSH16 RP0
.org 0x559E
    LDXI R0,[RP3+0] ; graphics.c:1983      LDXI R0,[RP3+0]
.org 0x55A1
    LDI R1,0x00 ; graphics.c:1984      LDI R1,0
.org 0x55A4
    LDI16 RP1,0x0006 ; graphics.c:1985      LDI16 RP1,0x0006
.org 0x55A8
    CALL 0x5CC4 ; graphics.c:1986      CALL __mul
.org 0x55AB
    MOV16 RP1,RP0 ; graphics.c:1987      MOV16 RP1,RP0
.org 0x55AD
    POP16 RP0 ; graphics.c:1988      POP16 RP0
.org 0x55AF
    ADD16 RP0,RP1 ; graphics.c:1989      ADD16 RP0,RP1
.org 0x55B1
    STXI16 [RP3+4],RP0 ; graphics.c:1990      STXI16 [RP3+4],RP0
.org 0x55B4
    LDI16 RP0,0xF104 ; graphics.c:1991      LDI16 RP0,0xF104
.org 0x55B8
    PUSH16 RP0 ; graphics.c:1992      PUSH16 RP0
.org 0x55BA
    LDXI16 RP0,[RP3+4] ; graphics.c:1993      LDXI16 RP0,[RP3+4]
.org 0x55BD
    LDI R1,0x00 ; graphics.c:1994      LDI R1,0
.org 0x55C0
    LDI R1,0x00 ; graphics.c:1995      LDI R1,0
.org 0x55C3
    POP16 RP1 ; graphics.c:1996      POP16 RP1
.org 0x55C5
    STX [RP1],R0 ; graphics.c:1997      STX [RP1],R0
.org 0x55C7
    LDI16 RP0,0xF105 ; graphics.c:1998      LDI16 RP0,0xF105
.org 0x55CB
    PUSH16 RP0 ; graphics.c:1999      PUSH16 RP0
.org 0x55CD
    LDXI16 RP0,[RP3+4] ; graphics.c:2000      LDXI16 RP0,[RP3+4]
.org 0x55D0
    MOV R0,R1 ; graphics.c:2001      MOV R0,R1
.org 0x55D2
    LDI R1,0x00 ; graphics.c:2002      LDI R1,0
.org 0x55D5
    LDI R1,0x00 ; graphics.c:2003      LDI R1,0
.org 0x55D8
    LDI R1,0x00 ; graphics.c:2004      LDI R1,0
.org 0x55DB
    POP16 RP1 ; graphics.c:2005      POP16 RP1
.org 0x55DD
    STX [RP1],R0 ; graphics.c:2006      STX [RP1],R0
.org 0x55DF
    LDI16 RP0,0xF107 ; graphics.c:2007      LDI16 RP0,0xF107
.org 0x55E3
    PUSH16 RP0 ; graphics.c:2008      PUSH16 RP0
.org 0x55E5
    LDI16 RP0,0x0001 ; graphics.c:2009      LDI16 RP0,0x0001
.org 0x55E9
    LDI R1,0x00 ; graphics.c:2010      LDI R1,0
.org 0x55EC
    POP16 RP1 ; graphics.c:2011      POP16 RP1
.org 0x55EE
    STX [RP1],R0 ; graphics.c:2012      STX [RP1],R0
.org 0x55F0
    LDI16 RP0,0x0000 ; graphics.c:2013      LDI16 RP0,0x0000
.org 0x55F4
    LDI R1,0x00 ; graphics.c:2014      LDI R1,0
.org 0x55F7
    STXI [RP3+2],R0 ; graphics.c:2015      STXI [RP3+2],R0
.org 0x55FA
    JMP 0x56B8 ; graphics.c:2016      JMP L_190
.org 0x55FD
    LDI16 RP0,0xF106 ; graphics.c:2018      LDI16 RP0,0xF106
.org 0x5601
    PUSH16 RP0 ; graphics.c:2019      PUSH16 RP0
.org 0x5603
    LDI16 RP0,0x867B ; graphics.c:2020      LDI16 RP0,g_shape_1311
.org 0x5607
    LDXI R2,[RP3+1] ; graphics.c:2021      LDXI R2,[RP3+1]
.org 0x560A
    LDI R3,0x00 ; graphics.c:2022      LDI R3,0
.org 0x560D
    ADD16 RP0,RP1 ; graphics.c:2023      ADD16 RP0,RP1
.org 0x560F
    LDX R0,[RP0] ; graphics.c:2024      LDX R0,[RP0]
.org 0x5611
    LDI R1,0x00 ; graphics.c:2025      LDI R1,0
.org 0x5614
    PUSH16 RP0 ; graphics.c:2026      PUSH16 RP0
.org 0x5616
    LDI16 RP0,0x0080 ; graphics.c:2027      LDI16 RP0,0x0080
.org 0x561A
    LDXI R2,[RP3+2] ; graphics.c:2028      LDXI R2,[RP3+2]
.org 0x561D
    LDI R3,0x00 ; graphics.c:2029      LDI R3,0
.org 0x5620
    ANDI R2,0x0F ; graphics.c:2030      ANDI R2,15
.org 0x5623
    BEQ +8 ; graphics.c:2031      BEQ L_194
.org 0x5625
    SAR R1 ; graphics.c:2033      SAR R1
.org 0x5627
    RCR R0 ; graphics.c:2034      RCR R0
.org 0x5629
    DEC R2 ; graphics.c:2035      DEC R2
.org 0x562B
    BNE -8 ; graphics.c:2036      BNE L_193
.org 0x562D
    MOV16 RP1,RP0 ; graphics.c:2038      MOV16 RP1,RP0
.org 0x562F
    POP16 RP0 ; graphics.c:2039      POP16 RP0
.org 0x5631
    AND R0,R2 ; graphics.c:2040      AND R0,R2
.org 0x5633
    AND R1,R3 ; graphics.c:2041      AND R1,R3
.org 0x5635
    OR R0,R1 ; graphics.c:2042      OR R0,R1
.org 0x5637
    BEQ +24 ; graphics.c:2043      BEQ L_191
.org 0x5639
    LDXI R0,[RP3+3] ; graphics.c:2045      LDXI R0,[RP3+3]
.org 0x563C
    LDI R1,0x00 ; graphics.c:2046      LDI R1,0
.org 0x563F
    SHL R0 ; graphics.c:2047      SHL R0
.org 0x5641
    RCL R1 ; graphics.c:2048      RCL R1
.org 0x5643
    SHL R0 ; graphics.c:2049      SHL R0
.org 0x5645
    RCL R1 ; graphics.c:2050      RCL R1
.org 0x5647
    SHL R0 ; graphics.c:2051      SHL R0
.org 0x5649
    RCL R1 ; graphics.c:2052      RCL R1
.org 0x564B
    SHL R0 ; graphics.c:2053      SHL R0
.org 0x564D
    RCL R1 ; graphics.c:2054      RCL R1
.org 0x564F
    JR +4 ; graphics.c:2055      JR L_192
.org 0x5651
    LDI16 RP0,0x0000 ; graphics.c:2057      LDI16 RP0,0x0000
.org 0x5655
    PUSH16 RP0 ; graphics.c:2059      PUSH16 RP0
.org 0x5657
    LDI16 RP0,0x867B ; graphics.c:2060      LDI16 RP0,g_shape_1311
.org 0x565B
    LDXI R2,[RP3+1] ; graphics.c:2061      LDXI R2,[RP3+1]
.org 0x565E
    LDI R3,0x00 ; graphics.c:2062      LDI R3,0
.org 0x5661
    ADD16 RP0,RP1 ; graphics.c:2063      ADD16 RP0,RP1
.org 0x5663
    LDX R0,[RP0] ; graphics.c:2064      LDX R0,[RP0]
.org 0x5665
    LDI R1,0x00 ; graphics.c:2065      LDI R1,0
.org 0x5668
    PUSH16 RP0 ; graphics.c:2066      PUSH16 RP0
.org 0x566A
    LDI16 RP0,0x0040 ; graphics.c:2067      LDI16 RP0,0x0040
.org 0x566E
    LDXI R2,[RP3+2] ; graphics.c:2068      LDXI R2,[RP3+2]
.org 0x5671
    LDI R3,0x00 ; graphics.c:2069      LDI R3,0
.org 0x5674
    ANDI R2,0x0F ; graphics.c:2070      ANDI R2,15
.org 0x5677
    BEQ +8 ; graphics.c:2071      BEQ L_198
.org 0x5679
    SAR R1 ; graphics.c:2073      SAR R1
.org 0x567B
    RCR R0 ; graphics.c:2074      RCR R0
.org 0x567D
    DEC R2 ; graphics.c:2075      DEC R2
.org 0x567F
    BNE -8 ; graphics.c:2076      BNE L_197
.org 0x5681
    MOV16 RP1,RP0 ; graphics.c:2078      MOV16 RP1,RP0
.org 0x5683
    POP16 RP0 ; graphics.c:2079      POP16 RP0
.org 0x5685
    AND R0,R2 ; graphics.c:2080      AND R0,R2
.org 0x5687
    AND R1,R3 ; graphics.c:2081      AND R1,R3
.org 0x5689
    OR R0,R1 ; graphics.c:2082      OR R0,R1
.org 0x568B
    BEQ +8 ; graphics.c:2083      BEQ L_195
.org 0x568D
    LDXI R0,[RP3+3] ; graphics.c:2085      LDXI R0,[RP3+3]
.org 0x5690
    LDI R1,0x00 ; graphics.c:2086      LDI R1,0
.org 0x5693
    JR +4 ; graphics.c:2087      JR L_196
.org 0x5695
    LDI16 RP0,0x0000 ; graphics.c:2089      LDI16 RP0,0x0000
.org 0x5699
    MOV16 RP1,RP0 ; graphics.c:2091      MOV16 RP1,RP0
.org 0x569B
    POP16 RP0 ; graphics.c:2092      POP16 RP0
.org 0x569D
    OR R0,R2 ; graphics.c:2093      OR R0,R2
.org 0x569F
    OR R1,R3 ; graphics.c:2094      OR R1,R3
.org 0x56A1
    LDI R1,0x00 ; graphics.c:2095      LDI R1,0
.org 0x56A4
    POP16 RP1 ; graphics.c:2096      POP16 RP1
.org 0x56A6
    STX [RP1],R0 ; graphics.c:2097      STX [RP1],R0
.org 0x56A8
    LDXI R0,[RP3+2] ; graphics.c:2099      LDXI R0,[RP3+2]
.org 0x56AB
    LDI R1,0x00 ; graphics.c:2100      LDI R1,0
.org 0x56AE
    INC16 RP0 ; graphics.c:2101      INC16 RP0
.org 0x56B0
    INC16 RP0 ; graphics.c:2102      INC16 RP0
.org 0x56B2
    LDI R1,0x00 ; graphics.c:2103      LDI R1,0
.org 0x56B5
    STXI [RP3+2],R0 ; graphics.c:2104      STXI [RP3+2],R0
.org 0x56B8
    LDXI R0,[RP3+2] ; graphics.c:2106      LDXI R0,[RP3+2]
.org 0x56BB
    LDI R1,0x00 ; graphics.c:2107      LDI R1,0
.org 0x56BE
    LDI16 RP1,0x0008 ; graphics.c:2108      LDI16 RP1,0x0008
.org 0x56C2
    CMP16 RP0,RP1 ; graphics.c:2109      CMP16 RP0,RP1
.org 0x56C4
    BGE +3 ; graphics.c:2110      BGE +3
.org 0x56C6
    JMP 0x55FD ; graphics.c:2111      JMP L_187
.org 0x56C9
    LDXI R0,[RP3+1] ; graphics.c:2116      LDXI R0,[RP3+1]
.org 0x56CC
    LDI R1,0x00 ; graphics.c:2117      LDI R1,0
.org 0x56CF
    MOV16 RP2,RP0 ; graphics.c:2118      MOV16 RP2,RP0
.org 0x56D1
    INC16 RP0 ; graphics.c:2119      INC16 RP0
.org 0x56D3
    LDI R1,0x00 ; graphics.c:2120      LDI R1,0
.org 0x56D6
    STXI [RP3+1],R0 ; graphics.c:2121      STXI [RP3+1],R0
.org 0x56D9
    MOV16 RP0,RP2 ; graphics.c:2122      MOV16 RP0,RP2
.org 0x56DB
    LDXI R0,[RP3+1] ; graphics.c:2124      LDXI R0,[RP3+1]
.org 0x56DE
    LDI R1,0x00 ; graphics.c:2125      LDI R1,0
.org 0x56E1
    LDI16 RP1,0x0008 ; graphics.c:2126      LDI16 RP1,0x0008
.org 0x56E5
    CMP16 RP0,RP1 ; graphics.c:2127      CMP16 RP0,RP1
.org 0x56E7
    BGE +3 ; graphics.c:2128      BGE +3
.org 0x56E9
    JMP 0x5583 ; graphics.c:2129      JMP L_181
.org 0x56EC
    LDXI R0,[RP3+0] ; graphics.c:2134      LDXI R0,[RP3+0]
.org 0x56EF
    LDI R1,0x00 ; graphics.c:2135      LDI R1,0
.org 0x56F2
    MOV16 RP2,RP0 ; graphics.c:2136      MOV16 RP2,RP0
.org 0x56F4
    INC16 RP0 ; graphics.c:2137      INC16 RP0
.org 0x56F6
    LDI R1,0x00 ; graphics.c:2138      LDI R1,0
.org 0x56F9
    STXI [RP3+0],R0 ; graphics.c:2139      STXI [RP3+0],R0
.org 0x56FC
    MOV16 RP0,RP2 ; graphics.c:2140      MOV16 RP0,RP2
.org 0x56FE
    LDXI R0,[RP3+0] ; graphics.c:2142      LDXI R0,[RP3+0]
.org 0x5701
    LDI R1,0x00 ; graphics.c:2143      LDI R1,0
.org 0x5704
    LDI16 RP1,0x0003 ; graphics.c:2144      LDI16 RP1,0x0003
.org 0x5708
    CMP16 RP0,RP1 ; graphics.c:2145      CMP16 RP0,RP1
.org 0x570A
    BGE +3 ; graphics.c:2146      BGE +3
.org 0x570C
    JMP 0x5555 ; graphics.c:2147      JMP L_173
.org 0x570F
    LDI16 RP0,0x0000 ; graphics.c:2151      LDI16 RP0,0
.org 0x5713
    LDI16 RP1,0x000C ; graphics.c:2153      LDI16 RP1,12
.org 0x5717
    ADD16 RP3,RP1 ; graphics.c:2154      ADD16 RP3,RP1
.org 0x5719
    RET ; graphics.c:2155      RET
.org 0x571A
    LDI16 RP1,0x000A ; graphics.c:2159      LDI16 RP1,10
.org 0x571E
    SUB16 RP3,RP1 ; graphics.c:2160      SUB16 RP3,RP1
.org 0x5720
    LDI16 RP1,0xA000 ; graphics.c:2161      LDI16 RP1,0xA000
.org 0x5724
    CMP16 RP3,RP1 ; graphics.c:2162      CMP16 RP3,RP1
.org 0x5726
    BHS +3 ; graphics.c:2163      BHS +3
.org 0x5728
    JMP 0x5CC1 ; graphics.c:2164      JMP __frame_fault
.org 0x572B
    LDS16 RP0,[SP+6] ; graphics.c:2165      LDS16 RP0,[SP+6]
.org 0x572E
    STXI16 [RP3+0],RP0 ; graphics.c:2166      STXI16 [RP3+0],RP0
.org 0x5731
    LDS16 RP0,[SP+4] ; graphics.c:2167      LDS16 RP0,[SP+4]
.org 0x5734
    STXI16 [RP3+2],RP0 ; graphics.c:2168      STXI16 [RP3+2],RP0
.org 0x5737
    LDS16 RP0,[SP+2] ; graphics.c:2169      LDS16 RP0,[SP+2]
.org 0x573A
    STXI [RP3+4],R0 ; graphics.c:2170      STXI [RP3+4],R0
.org 0x573D
    JR +75 ; graphics.c:2173      JR L_206
.org 0x573F
    LDXI R0,[RP3+4] ; graphics.c:2175      LDXI R0,[RP3+4]
.org 0x5742
    LDI R1,0x00 ; graphics.c:2176      LDI R1,0
.org 0x5745
    MOV16 RP2,RP0 ; graphics.c:2177      MOV16 RP2,RP0
.org 0x5747
    DEC16 RP0 ; graphics.c:2178      DEC16 RP0
.org 0x5749
    LDI R1,0x00 ; graphics.c:2179      LDI R1,0
.org 0x574C
    STXI [RP3+4],R0 ; graphics.c:2180      STXI [RP3+4],R0
.org 0x574F
    MOV16 RP0,RP2 ; graphics.c:2181      MOV16 RP0,RP2
.org 0x5751
    LDXI16 RP0,[RP3+0] ; graphics.c:2182      LDXI16 RP0,[RP3+0]
.org 0x5754
    LDXI R2,[RP3+4] ; graphics.c:2183      LDXI R2,[RP3+4]
.org 0x5757
    LDI R3,0x00 ; graphics.c:2184      LDI R3,0
.org 0x575A
    ADD16 RP0,RP1 ; graphics.c:2185      ADD16 RP0,RP1
.org 0x575C
    PUSH16 RP0 ; graphics.c:2186      PUSH16 RP0
.org 0x575E
    LDI16 RP0,0x0030 ; graphics.c:2187      LDI16 RP0,0x0030
.org 0x5762
    PUSH16 RP0 ; graphics.c:2188      PUSH16 RP0
.org 0x5764
    LDXI16 RP0,[RP3+2] ; graphics.c:2189      LDXI16 RP0,[RP3+2]
.org 0x5767
    LDI16 RP1,0x000A ; graphics.c:2190      LDI16 RP1,0x000A
.org 0x576B
    CALL 0x5CFE ; graphics.c:2191      CALL __udiv
.org 0x576E
    MOV16 RP0,RP2 ; graphics.c:2192      MOV16 RP0,RP2
.org 0x5770
    MOV16 RP1,RP0 ; graphics.c:2193      MOV16 RP1,RP0
.org 0x5772
    POP16 RP0 ; graphics.c:2194      POP16 RP0
.org 0x5774
    ADD16 RP0,RP1 ; graphics.c:2195      ADD16 RP0,RP1
.org 0x5776
    LDI R1,0x00 ; graphics.c:2196      LDI R1,0
.org 0x5779
    POP16 RP1 ; graphics.c:2197      POP16 RP1
.org 0x577B
    STX [RP1],R0 ; graphics.c:2198      STX [RP1],R0
.org 0x577D
    LDXI16 RP0,[RP3+2] ; graphics.c:2199      LDXI16 RP0,[RP3+2]
.org 0x5780
    LDI16 RP1,0x000A ; graphics.c:2200      LDI16 RP1,0x000A
.org 0x5784
    CALL 0x5CFE ; graphics.c:2201      CALL __udiv
.org 0x5787
    STXI16 [RP3+2],RP0 ; graphics.c:2202      STXI16 [RP3+2],RP0
.org 0x578A
    LDXI R0,[RP3+4] ; graphics.c:2206      LDXI R0,[RP3+4]
.org 0x578D
    LDI R1,0x00 ; graphics.c:2207      LDI R1,0
.org 0x5790
    OR R0,R1 ; graphics.c:2208      OR R0,R1
.org 0x5792
    BNE -85 ; graphics.c:2209      BNE L_203
.org 0x5794
    LDI16 RP0,0x0000 ; graphics.c:2214      LDI16 RP0,0
.org 0x5798
    LDI16 RP1,0x000A ; graphics.c:2216      LDI16 RP1,10
.org 0x579C
    ADD16 RP3,RP1 ; graphics.c:2217      ADD16 RP3,RP1
.org 0x579E
    RET ; graphics.c:2218      RET
.org 0x579F
    LDI16 RP1,0x0015 ; graphics.c:2222      LDI16 RP1,21
.org 0x57A3
    SUB16 RP3,RP1 ; graphics.c:2223      SUB16 RP3,RP1
.org 0x57A5
    LDI16 RP1,0xA000 ; graphics.c:2224      LDI16 RP1,0xA000
.org 0x57A9
    CMP16 RP3,RP1 ; graphics.c:2225      CMP16 RP3,RP1
.org 0x57AB
    BHS +3 ; graphics.c:2226      BHS +3
.org 0x57AD
    JMP 0x5CC1 ; graphics.c:2227      JMP __frame_fault
.org 0x57B0
    LD R0,[0x8028] ; graphics.c:2235      LD R0,[c_626F73735F6870]
.org 0x57B4
    LDI R1,0x00 ; graphics.c:2236      LDI R1,0
.org 0x57B7
    OR R0,R1 ; graphics.c:2237      OR R0,R1
.org 0x57B9
    BNE +3 ; graphics.c:2238      BNE +3
.org 0x57BB
    JMP 0x5950 ; graphics.c:2239      JMP L_216
.org 0x57BE
    LD R0,[0x828A] ; graphics.c:2241      LD R0,[g_lastboss_302]
.org 0x57C2
    LDI R1,0x00 ; graphics.c:2242      LDI R1,0
.org 0x57C5
    LD R2,[0x8028] ; graphics.c:2243      LD R2,[c_626F73735F6870]
.org 0x57C9
    LDI R3,0x00 ; graphics.c:2244      LDI R3,0
.org 0x57CC
    CMP16 RP0,RP1 ; graphics.c:2245      CMP16 RP0,RP1
.org 0x57CE
    BNE +3 ; graphics.c:2246      BNE +3
.org 0x57D0
    JMP 0x5949 ; graphics.c:2247      JMP L_219
.org 0x57D3
    LD R0,[0x8028] ; graphics.c:2248      LD R0,[c_626F73735F6870]
.org 0x57D7
    LDI R1,0x00 ; graphics.c:2249      LDI R1,0
.org 0x57DA
    LDI R1,0x00 ; graphics.c:2250      LDI R1,0
.org 0x57DD
    ST [0x828A],R0 ; graphics.c:2251      ST [g_lastboss_302+0],R0
.org 0x57E1
    LDI16 RP0,0x005A ; graphics.c:2252      LDI16 RP0,0x005A
.org 0x57E5
    PUSH16 RP0 ; graphics.c:2253      PUSH16 RP0
.org 0x57E7
    LDI16 RP0,0x0004 ; graphics.c:2254      LDI16 RP0,0x0004
.org 0x57EB
    PUSH16 RP0 ; graphics.c:2255      PUSH16 RP0
.org 0x57ED
    LD R0,[0x802C] ; graphics.c:2256      LD R0,[c_626F73735F6B696E64]
.org 0x57F1
    LDI R1,0x00 ; graphics.c:2257      LDI R1,0
.org 0x57F4
    OR R0,R1 ; graphics.c:2258      OR R0,R1
.org 0x57F6
    BNE +6 ; graphics.c:2259      BNE L_222
.org 0x57F8
    LDI16 RP0,0x5D3A ; graphics.c:2261      LDI16 RP0,str_0
.org 0x57FC
    JR +67 ; graphics.c:2262      JR L_223
.org 0x57FE
    LD R0,[0x802C] ; graphics.c:2264      LD R0,[c_626F73735F6B696E64]
.org 0x5802
    LDI R1,0x00 ; graphics.c:2265      LDI R1,0
.org 0x5805
    LDI16 RP1,0x0001 ; graphics.c:2266      LDI16 RP1,0x0001
.org 0x5809
    CMP16 RP0,RP1 ; graphics.c:2267      CMP16 RP0,RP1
.org 0x580B
    BNE +6 ; graphics.c:2268      BNE L_224
.org 0x580D
    LDI16 RP0,0x5D4A ; graphics.c:2270      LDI16 RP0,str_1
.org 0x5811
    JR +46 ; graphics.c:2271      JR L_225
.org 0x5813
    LD R0,[0x802C] ; graphics.c:2273      LD R0,[c_626F73735F6B696E64]
.org 0x5817
    LDI R1,0x00 ; graphics.c:2274      LDI R1,0
.org 0x581A
    LDI16 RP1,0x0002 ; graphics.c:2275      LDI16 RP1,0x0002
.org 0x581E
    CMP16 RP0,RP1 ; graphics.c:2276      CMP16 RP0,RP1
.org 0x5820
    BNE +6 ; graphics.c:2277      BNE L_226
.org 0x5822
    LDI16 RP0,0x5D5A ; graphics.c:2279      LDI16 RP0,str_2
.org 0x5826
    JR +25 ; graphics.c:2280      JR L_227
.org 0x5828
    LD R0,[0x802C] ; graphics.c:2282      LD R0,[c_626F73735F6B696E64]
.org 0x582C
    LDI R1,0x00 ; graphics.c:2283      LDI R1,0
.org 0x582F
    LDI16 RP1,0x0003 ; graphics.c:2284      LDI16 RP1,0x0003
.org 0x5833
    CMP16 RP0,RP1 ; graphics.c:2285      CMP16 RP0,RP1
.org 0x5835
    BNE +6 ; graphics.c:2286      BNE L_228
.org 0x5837
    LDI16 RP0,0x5D6A ; graphics.c:2288      LDI16 RP0,str_3
.org 0x583B
    JR +4 ; graphics.c:2289      JR L_229
.org 0x583D
    LDI16 RP0,0x5D7A ; graphics.c:2291      LDI16 RP0,str_4
.org 0x5841
    PUSH16 RP0 ; graphics.c:2296      PUSH16 RP0
.org 0x5843
    CALL 0x52EC ; graphics.c:2297      CALL c_6269746D61705F74657874
.org 0x5846
    ADJSP +6 ; graphics.c:2298      ADJSP +6
.org 0x5848
    LDI16 RP0,0x000C ; graphics.c:2299      LDI16 RP0,0x000C
.org 0x584C
    LDI R1,0x00 ; graphics.c:2300      LDI R1,0
.org 0x584F
    STXI [RP3+18],R0 ; graphics.c:2301      STXI [RP3+18],R0
.org 0x5852
    JMP 0x5938 ; graphics.c:2302      JMP L_234
.org 0x5855
    LDXI R0,[RP3+18] ; graphics.c:2304      LDXI R0,[RP3+18]
.org 0x5858
    LDI R1,0x00 ; graphics.c:2305      LDI R1,0
.org 0x585B
    LDI16 RP1,0x00A0 ; graphics.c:2306      LDI16 RP1,0x00A0
.org 0x585F
    CALL 0x5CC4 ; graphics.c:2307      CALL __mul
.org 0x5862
    LDI16 RP1,0x002D ; graphics.c:2308      LDI16 RP1,0x002D
.org 0x5866
    ADD16 RP0,RP1 ; graphics.c:2309      ADD16 RP0,RP1
.org 0x5868
    STXI16 [RP3+19],RP0 ; graphics.c:2310      STXI16 [RP3+19],RP0
.org 0x586B
    LDI16 RP0,0xF104 ; graphics.c:2311      LDI16 RP0,0xF104
.org 0x586F
    PUSH16 RP0 ; graphics.c:2312      PUSH16 RP0
.org 0x5871
    LDXI16 RP0,[RP3+19] ; graphics.c:2313      LDXI16 RP0,[RP3+19]
.org 0x5874
    LDI R1,0x00 ; graphics.c:2314      LDI R1,0
.org 0x5877
    LDI R1,0x00 ; graphics.c:2315      LDI R1,0
.org 0x587A
    POP16 RP1 ; graphics.c:2316      POP16 RP1
.org 0x587C
    STX [RP1],R0 ; graphics.c:2317      STX [RP1],R0
.org 0x587E
    LDI16 RP0,0xF105 ; graphics.c:2318      LDI16 RP0,0xF105
.org 0x5882
    PUSH16 RP0 ; graphics.c:2319      PUSH16 RP0
.org 0x5884
    LDXI16 RP0,[RP3+19] ; graphics.c:2320      LDXI16 RP0,[RP3+19]
.org 0x5887
    MOV R0,R1 ; graphics.c:2321      MOV R0,R1
.org 0x5889
    LDI R1,0x00 ; graphics.c:2322      LDI R1,0
.org 0x588C
    LDI R1,0x00 ; graphics.c:2323      LDI R1,0
.org 0x588F
    LDI R1,0x00 ; graphics.c:2324      LDI R1,0
.org 0x5892
    POP16 RP1 ; graphics.c:2325      POP16 RP1
.org 0x5894
    STX [RP1],R0 ; graphics.c:2326      STX [RP1],R0
.org 0x5896
    LDI16 RP0,0xF107 ; graphics.c:2327      LDI16 RP0,0xF107
.org 0x589A
    PUSH16 RP0 ; graphics.c:2328      PUSH16 RP0
.org 0x589C
    LDI16 RP0,0x0001 ; graphics.c:2329      LDI16 RP0,0x0001
.org 0x58A0
    LDI R1,0x00 ; graphics.c:2330      LDI R1,0
.org 0x58A3
    POP16 RP1 ; graphics.c:2331      POP16 RP1
.org 0x58A5
    STX [RP1],R0 ; graphics.c:2332      STX [RP1],R0
.org 0x58A7
    LDI16 RP0,0x0000 ; graphics.c:2333      LDI16 RP0,0x0000
.org 0x58AB
    LDI R1,0x00 ; graphics.c:2334      LDI R1,0
.org 0x58AE
    STXI [RP3+17],R0 ; graphics.c:2335      STXI [RP3+17],R0
.org 0x58B1
    JR +101 ; graphics.c:2336      JR L_240
.org 0x58B3
    LDI16 RP0,0xF106 ; graphics.c:2338      LDI16 RP0,0xF106
.org 0x58B7
    PUSH16 RP0 ; graphics.c:2339      PUSH16 RP0
.org 0x58B9
    LDXI R0,[RP3+17] ; graphics.c:2340      LDXI R0,[RP3+17]
.org 0x58BC
    LDI R1,0x00 ; graphics.c:2341      LDI R1,0
.org 0x58BF
    LDI16 RP1,0x0030 ; graphics.c:2342      LDI16 RP1,0x0030
.org 0x58C3
    CALL 0x5CC4 ; graphics.c:2343      CALL __mul
.org 0x58C6
    PUSH16 RP0 ; graphics.c:2344      PUSH16 RP0
.org 0x58C8
    LD R0,[0x8028] ; graphics.c:2345      LD R0,[c_626F73735F6870]
.org 0x58CC
    LDI R1,0x00 ; graphics.c:2346      LDI R1,0
.org 0x58CF
    LDI16 RP1,0x001E ; graphics.c:2347      LDI16 RP1,0x001E
.org 0x58D3
    CALL 0x5CC4 ; graphics.c:2348      CALL __mul
.org 0x58D6
    MOV16 RP1,RP0 ; graphics.c:2349      MOV16 RP1,RP0
.org 0x58D8
    POP16 RP0 ; graphics.c:2350      POP16 RP0
.org 0x58DA
    CMP16 RP0,RP1 ; graphics.c:2351      CMP16 RP0,RP1
.org 0x58DC
    BHS +29 ; graphics.c:2352      BHS L_241
.org 0x58DE
    LD R0,[0x802C] ; graphics.c:2354      LD R0,[c_626F73735F6B696E64]
.org 0x58E2
    LDI R1,0x00 ; graphics.c:2355      LDI R1,0
.org 0x58E5
    ANDI R0,0x01 ; graphics.c:2356      ANDI R0,1
.org 0x58E8
    LDI R1,0x00 ; graphics.c:2357      LDI R1,0
.org 0x58EB
    OR R0,R1 ; graphics.c:2358      OR R0,R1
.org 0x58ED
    BEQ +6 ; graphics.c:2359      BEQ L_243
.org 0x58EF
    LDI16 RP0,0x0044 ; graphics.c:2361      LDI16 RP0,0x0044
.org 0x58F3
    JR +4 ; graphics.c:2362      JR L_244
.org 0x58F5
    LDI16 RP0,0x0099 ; graphics.c:2364      LDI16 RP0,0x0099
.org 0x58F9
    JR +4 ; graphics.c:2366      JR L_242
.org 0x58FB
    LDI16 RP0,0x0000 ; graphics.c:2368      LDI16 RP0,0x0000
.org 0x58FF
    LDI R1,0x00 ; graphics.c:2370      LDI R1,0
.org 0x5902
    POP16 RP1 ; graphics.c:2371      POP16 RP1
.org 0x5904
    STX [RP1],R0 ; graphics.c:2372      STX [RP1],R0
.org 0x5906
    LDXI R0,[RP3+17] ; graphics.c:2374      LDXI R0,[RP3+17]
.org 0x5909
    LDI R1,0x00 ; graphics.c:2375      LDI R1,0
.org 0x590C
    MOV16 RP2,RP0 ; graphics.c:2376      MOV16 RP2,RP0
.org 0x590E
    INC16 RP0 ; graphics.c:2377      INC16 RP0
.org 0x5910
    LDI R1,0x00 ; graphics.c:2378      LDI R1,0
.org 0x5913
    STXI [RP3+17],R0 ; graphics.c:2379      STXI [RP3+17],R0
.org 0x5916
    MOV16 RP0,RP2 ; graphics.c:2380      MOV16 RP0,RP2
.org 0x5918
    LDXI R0,[RP3+17] ; graphics.c:2382      LDXI R0,[RP3+17]
.org 0x591B
    LDI R1,0x00 ; graphics.c:2383      LDI R1,0
.org 0x591E
    LDI16 RP1,0x001E ; graphics.c:2384      LDI16 RP1,0x001E
.org 0x5922
    CMP16 RP0,RP1 ; graphics.c:2385      CMP16 RP0,RP1
.org 0x5924
    BLT -115 ; graphics.c:2386      BLT L_237
.org 0x5926
    LDXI R0,[RP3+18] ; graphics.c:2392      LDXI R0,[RP3+18]
.org 0x5929
    LDI R1,0x00 ; graphics.c:2393      LDI R1,0
.org 0x592C
    MOV16 RP2,RP0 ; graphics.c:2394      MOV16 RP2,RP0
.org 0x592E
    INC16 RP0 ; graphics.c:2395      INC16 RP0
.org 0x5930
    LDI R1,0x00 ; graphics.c:2396      LDI R1,0
.org 0x5933
    STXI [RP3+18],R0 ; graphics.c:2397      STXI [RP3+18],R0
.org 0x5936
    MOV16 RP0,RP2 ; graphics.c:2398      MOV16 RP0,RP2
.org 0x5938
    LDXI R0,[RP3+18] ; graphics.c:2400      LDXI R0,[RP3+18]
.org 0x593B
    LDI R1,0x00 ; graphics.c:2401      LDI R1,0
.org 0x593E
    LDI16 RP1,0x000E ; graphics.c:2402      LDI16 RP1,0x000E
.org 0x5942
    CMP16 RP0,RP1 ; graphics.c:2403      CMP16 RP0,RP1
.org 0x5944
    BGE +3 ; graphics.c:2404      BGE +3
.org 0x5946
    JMP 0x5855 ; graphics.c:2405      JMP L_231
.org 0x5949
    LDI16 RP0,0x0000 ; graphics.c:2411      LDI16 RP0,0
.org 0x594D
    JMP 0x5CBA ; graphics.c:2412      JMP L_208
.org 0x5950
    LD R0,[0x828A] ; graphics.c:2416      LD R0,[g_lastboss_302]
.org 0x5954
    LDI R1,0x00 ; graphics.c:2417      LDI R1,0
.org 0x5957
    OR R0,R1 ; graphics.c:2418      OR R0,R1
.org 0x5959
    BEQ +44 ; graphics.c:2419      BEQ L_245
.org 0x595B
    LDI16 RP0,0x0000 ; graphics.c:2421      LDI16 RP0,0x0000
.org 0x595F
    LDI R1,0x00 ; graphics.c:2422      LDI R1,0
.org 0x5962
    ST [0x828A],R0 ; graphics.c:2423      ST [g_lastboss_302+0],R0
.org 0x5966
    LDI16 RP0,0x00FF ; graphics.c:2424      LDI16 RP0,0x00FF
.org 0x596A
    LDI R1,0x00 ; graphics.c:2425      LDI R1,0
.org 0x596D
    ST [0x8287],R0 ; graphics.c:2426      ST [g_lastcombo_299+0],R0
.org 0x5971
    LDI16 RP0,0x00FF ; graphics.c:2427      LDI16 RP0,0x00FF
.org 0x5975
    LDI R1,0x00 ; graphics.c:2428      LDI R1,0
.org 0x5978
    ST [0x8288],R0 ; graphics.c:2429      ST [g_lastmeter_300+0],R0
.org 0x597C
    LDI16 RP0,0x00FF ; graphics.c:2430      LDI16 RP0,0x00FF
.org 0x5980
    LDI R1,0x00 ; graphics.c:2431      LDI R1,0
.org 0x5983
    ST [0x8289],R0 ; graphics.c:2432      ST [g_lastbonus_301+0],R0
.org 0x5987
    LD R0,[0x8157] ; graphics.c:2436      LD R0,[c_636F6D626F5F74696D65]
.org 0x598B
    LDI R1,0x00 ; graphics.c:2437      LDI R1,0
.org 0x598E
    LDI16 RP1,0x0009 ; graphics.c:2438      LDI16 RP1,0x0009
.org 0x5992
    ADD16 RP0,RP1 ; graphics.c:2439      ADD16 RP0,RP1
.org 0x5994
    LDI16 RP1,0x000A ; graphics.c:2440      LDI16 RP1,0x000A
.org 0x5998
    CALL 0x5CDD ; graphics.c:2441      CALL __sdiv
.org 0x599B
    LDI R1,0x00 ; graphics.c:2442      LDI R1,0
.org 0x599E
    STXI [RP3+16],R0 ; graphics.c:2443      STXI [RP3+16],R0
.org 0x59A1
    LD R0,[0x8287] ; graphics.c:2445      LD R0,[g_lastcombo_299]
.org 0x59A5
    LDI R1,0x00 ; graphics.c:2446      LDI R1,0
.org 0x59A8
    LD R2,[0x8156] ; graphics.c:2447      LD R2,[c_636F6D626F]
.org 0x59AC
    LDI R3,0x00 ; graphics.c:2448      LDI R3,0
.org 0x59AF
    CMP16 RP0,RP1 ; graphics.c:2449      CMP16 RP0,RP1
.org 0x59B1
    BNE +38 ; graphics.c:2450      BNE L_250
.org 0x59B3
    LD R0,[0x8289] ; graphics.c:2452      LD R0,[g_lastbonus_301]
.org 0x59B7
    LDI R1,0x00 ; graphics.c:2453      LDI R1,0
.org 0x59BA
    LD R2,[0x8159] ; graphics.c:2454      LD R2,[c_626F6E75735F74696D65]
.org 0x59BE
    LDI R3,0x00 ; graphics.c:2455      LDI R3,0
.org 0x59C1
    CMP16 RP0,RP1 ; graphics.c:2456      CMP16 RP0,RP1
.org 0x59C3
    LDI16 RP0,0x0001 ; graphics.c:2457      LDI16 RP0,1
.org 0x59C7
    BNE +4 ; graphics.c:2458      BNE +4
.org 0x59C9
    LDI16 RP0,0x0000 ; graphics.c:2459      LDI16 RP0,0
.org 0x59CD
    OR R0,R1 ; graphics.c:2460      OR R0,R1
.org 0x59CF
    LDI16 RP0,0x0000 ; graphics.c:2461      LDI16 RP0,0
.org 0x59D3
    BEQ +2 ; graphics.c:2462      BEQ +2
.org 0x59D5
    INC16 RP0 ; graphics.c:2463      INC16 RP0
.org 0x59D7
    JR +4 ; graphics.c:2464      JR L_251
.org 0x59D9
    LDI16 RP0,0x0001 ; graphics.c:2466      LDI16 RP0,1
.org 0x59DD
    OR R0,R1 ; graphics.c:2468      OR R0,R1
.org 0x59DF
    BNE +3 ; graphics.c:2469      BNE +3
.org 0x59E1
    JMP 0x5BB4 ; graphics.c:2470      JMP L_248
.org 0x59E4
    LD R0,[0x8159] ; graphics.c:2472      LD R0,[c_626F6E75735F74696D65]
.org 0x59E8
    LDI R1,0x00 ; graphics.c:2473      LDI R1,0
.org 0x59EB
    OR R0,R1 ; graphics.c:2474      OR R0,R1
.org 0x59ED
    BEQ +26 ; graphics.c:2475      BEQ L_253
.org 0x59EF
    LDI16 RP0,0x005A ; graphics.c:2477      LDI16 RP0,0x005A
.org 0x59F3
    PUSH16 RP0 ; graphics.c:2478      PUSH16 RP0
.org 0x59F5
    LDI16 RP0,0x0004 ; graphics.c:2479      LDI16 RP0,0x0004
.org 0x59F9
    PUSH16 RP0 ; graphics.c:2480      PUSH16 RP0
.org 0x59FB
    LDI16 RP0,0x5D8B ; graphics.c:2481      LDI16 RP0,str_5
.org 0x59FF
    PUSH16 RP0 ; graphics.c:2482      PUSH16 RP0
.org 0x5A01
    CALL 0x52EC ; graphics.c:2483      CALL c_6269746D61705F74657874
.org 0x5A04
    ADJSP +6 ; graphics.c:2484      ADJSP +6
.org 0x5A06
    JMP 0x5B98 ; graphics.c:2485      JMP L_254
.org 0x5A09
    LD R0,[0x8156] ; graphics.c:2488      LD R0,[c_636F6D626F]
.org 0x5A0D
    LDI R1,0x00 ; graphics.c:2489      LDI R1,0
.org 0x5A10
    OR R0,R1 ; graphics.c:2490      OR R0,R1
.org 0x5A12
    BNE +3 ; graphics.c:2491      BNE +3
.org 0x5A14
    JMP 0x5B81 ; graphics.c:2492      JMP L_255
.org 0x5A17
    MOV16 RP0,RP3 ; graphics.c:2493      MOV16 RP0,RP3
.org 0x5A19
    PUSH16 RP0 ; graphics.c:2494      PUSH16 RP0
.org 0x5A1B
    LDI16 RP0,0x0043 ; graphics.c:2495      LDI16 RP0,0x0043
.org 0x5A1F
    LDI R1,0x00 ; graphics.c:2496      LDI R1,0
.org 0x5A22
    POP16 RP1 ; graphics.c:2497      POP16 RP1
.org 0x5A24
    STX [RP1],R0 ; graphics.c:2498      STX [RP1],R0
.org 0x5A26
    MOV16 RP0,RP3 ; graphics.c:2499      MOV16 RP0,RP3
.org 0x5A28
    INC16 RP0 ; graphics.c:2500      INC16 RP0
.org 0x5A2A
    PUSH16 RP0 ; graphics.c:2501      PUSH16 RP0
.org 0x5A2C
    LDI16 RP0,0x004F ; graphics.c:2502      LDI16 RP0,0x004F
.org 0x5A30
    LDI R1,0x00 ; graphics.c:2503      LDI R1,0
.org 0x5A33
    POP16 RP1 ; graphics.c:2504      POP16 RP1
.org 0x5A35
    STX [RP1],R0 ; graphics.c:2505      STX [RP1],R0
.org 0x5A37
    MOV16 RP0,RP3 ; graphics.c:2506      MOV16 RP0,RP3
.org 0x5A39
    INC16 RP0 ; graphics.c:2507      INC16 RP0
.org 0x5A3B
    INC16 RP0 ; graphics.c:2508      INC16 RP0
.org 0x5A3D
    PUSH16 RP0 ; graphics.c:2509      PUSH16 RP0
.org 0x5A3F
    LDI16 RP0,0x004D ; graphics.c:2510      LDI16 RP0,0x004D
.org 0x5A43
    LDI R1,0x00 ; graphics.c:2511      LDI R1,0
.org 0x5A46
    POP16 RP1 ; graphics.c:2512      POP16 RP1
.org 0x5A48
    STX [RP1],R0 ; graphics.c:2513      STX [RP1],R0
.org 0x5A4A
    MOV16 RP0,RP3 ; graphics.c:2514      MOV16 RP0,RP3
.org 0x5A4C
    LDI16 RP1,0x0003 ; graphics.c:2515      LDI16 RP1,0x0003
.org 0x5A50
    ADD16 RP0,RP1 ; graphics.c:2516      ADD16 RP0,RP1
.org 0x5A52
    PUSH16 RP0 ; graphics.c:2517      PUSH16 RP0
.org 0x5A54
    LDI16 RP0,0x0042 ; graphics.c:2518      LDI16 RP0,0x0042
.org 0x5A58
    LDI R1,0x00 ; graphics.c:2519      LDI R1,0
.org 0x5A5B
    POP16 RP1 ; graphics.c:2520      POP16 RP1
.org 0x5A5D
    STX [RP1],R0 ; graphics.c:2521      STX [RP1],R0
.org 0x5A5F
    MOV16 RP0,RP3 ; graphics.c:2522      MOV16 RP0,RP3
.org 0x5A61
    LDI16 RP1,0x0004 ; graphics.c:2523      LDI16 RP1,0x0004
.org 0x5A65
    ADD16 RP0,RP1 ; graphics.c:2524      ADD16 RP0,RP1
.org 0x5A67
    PUSH16 RP0 ; graphics.c:2525      PUSH16 RP0
.org 0x5A69
    LDI16 RP0,0x004F ; graphics.c:2526      LDI16 RP0,0x004F
.org 0x5A6D
    LDI R1,0x00 ; graphics.c:2527      LDI R1,0
.org 0x5A70
    POP16 RP1 ; graphics.c:2528      POP16 RP1
.org 0x5A72
    STX [RP1],R0 ; graphics.c:2529      STX [RP1],R0
.org 0x5A74
    MOV16 RP0,RP3 ; graphics.c:2530      MOV16 RP0,RP3
.org 0x5A76
    LDI16 RP1,0x0005 ; graphics.c:2531      LDI16 RP1,0x0005
.org 0x5A7A
    ADD16 RP0,RP1 ; graphics.c:2532      ADD16 RP0,RP1
.org 0x5A7C
    PUSH16 RP0 ; graphics.c:2533      PUSH16 RP0
.org 0x5A7E
    LDI16 RP0,0x0020 ; graphics.c:2534      LDI16 RP0,0x0020
.org 0x5A82
    LDI R1,0x00 ; graphics.c:2535      LDI R1,0
.org 0x5A85
    POP16 RP1 ; graphics.c:2536      POP16 RP1
.org 0x5A87
    STX [RP1],R0 ; graphics.c:2537      STX [RP1],R0
.org 0x5A89
    MOV16 RP0,RP3 ; graphics.c:2538      MOV16 RP0,RP3
.org 0x5A8B
    LDI16 RP1,0x0006 ; graphics.c:2539      LDI16 RP1,0x0006
.org 0x5A8F
    ADD16 RP0,RP1 ; graphics.c:2540      ADD16 RP0,RP1
.org 0x5A91
    PUSH16 RP0 ; graphics.c:2541      PUSH16 RP0
.org 0x5A93
    LD R0,[0x8156] ; graphics.c:2542      LD R0,[c_636F6D626F]
.org 0x5A97
    LDI R1,0x00 ; graphics.c:2543      LDI R1,0
.org 0x5A9A
    PUSH16 RP0 ; graphics.c:2544      PUSH16 RP0
.org 0x5A9C
    LDI16 RP0,0x0002 ; graphics.c:2545      LDI16 RP0,0x0002
.org 0x5AA0
    LDI R1,0x00 ; graphics.c:2546      LDI R1,0
.org 0x5AA3
    PUSH16 RP0 ; graphics.c:2547      PUSH16 RP0
.org 0x5AA5
    CALL 0x571A ; graphics.c:2548      CALL c_646563696D616C
.org 0x5AA8
    ADJSP +6 ; graphics.c:2549      ADJSP +6
.org 0x5AAA
    MOV16 RP0,RP3 ; graphics.c:2550      MOV16 RP0,RP3
.org 0x5AAC
    LDI16 RP1,0x0008 ; graphics.c:2551      LDI16 RP1,0x0008
.org 0x5AB0
    ADD16 RP0,RP1 ; graphics.c:2552      ADD16 RP0,RP1
.org 0x5AB2
    PUSH16 RP0 ; graphics.c:2553      PUSH16 RP0
.org 0x5AB4
    LDI16 RP0,0x0020 ; graphics.c:2554      LDI16 RP0,0x0020
.org 0x5AB8
    LDI R1,0x00 ; graphics.c:2555      LDI R1,0
.org 0x5ABB
    POP16 RP1 ; graphics.c:2556      POP16 RP1
.org 0x5ABD
    STX [RP1],R0 ; graphics.c:2557      STX [RP1],R0
.org 0x5ABF
    MOV16 RP0,RP3 ; graphics.c:2558      MOV16 RP0,RP3
.org 0x5AC1
    LDI16 RP1,0x0009 ; graphics.c:2559      LDI16 RP1,0x0009
.org 0x5AC5
    ADD16 RP0,RP1 ; graphics.c:2560      ADD16 RP0,RP1
.org 0x5AC7
    PUSH16 RP0 ; graphics.c:2561      PUSH16 RP0
.org 0x5AC9
    LDI16 RP0,0x0058 ; graphics.c:2562      LDI16 RP0,0x0058
.org 0x5ACD
    LDI R1,0x00 ; graphics.c:2563      LDI R1,0
.org 0x5AD0
    POP16 RP1 ; graphics.c:2564      POP16 RP1
.org 0x5AD2
    STX [RP1],R0 ; graphics.c:2565      STX [RP1],R0
.org 0x5AD4
    MOV16 RP0,RP3 ; graphics.c:2566      MOV16 RP0,RP3
.org 0x5AD6
    LDI16 RP1,0x000A ; graphics.c:2567      LDI16 RP1,0x000A
.org 0x5ADA
    ADD16 RP0,RP1 ; graphics.c:2568      ADD16 RP0,RP1
.org 0x5ADC
    PUSH16 RP0 ; graphics.c:2569      PUSH16 RP0
.org 0x5ADE
    LDI16 RP0,0x0031 ; graphics.c:2570      LDI16 RP0,0x0031
.org 0x5AE2
    PUSH16 RP0 ; graphics.c:2571      PUSH16 RP0
.org 0x5AE4
    LD R0,[0x8156] ; graphics.c:2572      LD R0,[c_636F6D626F]
.org 0x5AE8
    LDI R1,0x00 ; graphics.c:2573      LDI R1,0
.org 0x5AEB
    DEC16 RP0 ; graphics.c:2574      DEC16 RP0
.org 0x5AED
    LDI16 RP1,0x0003 ; graphics.c:2575      LDI16 RP1,0x0003
.org 0x5AF1
    CALL 0x5CDD ; graphics.c:2576      CALL __sdiv
.org 0x5AF4
    MOV16 RP1,RP0 ; graphics.c:2577      MOV16 RP1,RP0
.org 0x5AF6
    POP16 RP0 ; graphics.c:2578      POP16 RP0
.org 0x5AF8
    ADD16 RP0,RP1 ; graphics.c:2579      ADD16 RP0,RP1
.org 0x5AFA
    LDI R1,0x00 ; graphics.c:2580      LDI R1,0
.org 0x5AFD
    POP16 RP1 ; graphics.c:2581      POP16 RP1
.org 0x5AFF
    STX [RP1],R0 ; graphics.c:2582      STX [RP1],R0
.org 0x5B01
    MOV16 RP0,RP3 ; graphics.c:2583      MOV16 RP0,RP3
.org 0x5B03
    LDI16 RP1,0x000B ; graphics.c:2584      LDI16 RP1,0x000B
.org 0x5B07
    ADD16 RP0,RP1 ; graphics.c:2585      ADD16 RP0,RP1
.org 0x5B09
    PUSH16 RP0 ; graphics.c:2586      PUSH16 RP0
.org 0x5B0B
    LDI16 RP0,0x0020 ; graphics.c:2587      LDI16 RP0,0x0020
.org 0x5B0F
    LDI R1,0x00 ; graphics.c:2588      LDI R1,0
.org 0x5B12
    POP16 RP1 ; graphics.c:2589      POP16 RP1
.org 0x5B14
    STX [RP1],R0 ; graphics.c:2590      STX [RP1],R0
.org 0x5B16
    MOV16 RP0,RP3 ; graphics.c:2591      MOV16 RP0,RP3
.org 0x5B18
    LDI16 RP1,0x000C ; graphics.c:2592      LDI16 RP1,0x000C
.org 0x5B1C
    ADD16 RP0,RP1 ; graphics.c:2593      ADD16 RP0,RP1
.org 0x5B1E
    PUSH16 RP0 ; graphics.c:2594      PUSH16 RP0
.org 0x5B20
    LDI16 RP0,0x0020 ; graphics.c:2595      LDI16 RP0,0x0020
.org 0x5B24
    LDI R1,0x00 ; graphics.c:2596      LDI R1,0
.org 0x5B27
    POP16 RP1 ; graphics.c:2597      POP16 RP1
.org 0x5B29
    STX [RP1],R0 ; graphics.c:2598      STX [RP1],R0
.org 0x5B2B
    MOV16 RP0,RP3 ; graphics.c:2599      MOV16 RP0,RP3
.org 0x5B2D
    LDI16 RP1,0x000D ; graphics.c:2600      LDI16 RP1,0x000D
.org 0x5B31
    ADD16 RP0,RP1 ; graphics.c:2601      ADD16 RP0,RP1
.org 0x5B33
    PUSH16 RP0 ; graphics.c:2602      PUSH16 RP0
.org 0x5B35
    LDI16 RP0,0x0020 ; graphics.c:2603      LDI16 RP0,0x0020
.org 0x5B39
    LDI R1,0x00 ; graphics.c:2604      LDI R1,0
.org 0x5B3C
    POP16 RP1 ; graphics.c:2605      POP16 RP1
.org 0x5B3E
    STX [RP1],R0 ; graphics.c:2606      STX [RP1],R0
.org 0x5B40
    MOV16 RP0,RP3 ; graphics.c:2607      MOV16 RP0,RP3
.org 0x5B42
    LDI16 RP1,0x000E ; graphics.c:2608      LDI16 RP1,0x000E
.org 0x5B46
    ADD16 RP0,RP1 ; graphics.c:2609      ADD16 RP0,RP1
.org 0x5B48
    PUSH16 RP0 ; graphics.c:2610      PUSH16 RP0
.org 0x5B4A
    LDI16 RP0,0x0020 ; graphics.c:2611      LDI16 RP0,0x0020
.org 0x5B4E
    LDI R1,0x00 ; graphics.c:2612      LDI R1,0
.org 0x5B51
    POP16 RP1 ; graphics.c:2613      POP16 RP1
.org 0x5B53
    STX [RP1],R0 ; graphics.c:2614      STX [RP1],R0
.org 0x5B55
    MOV16 RP0,RP3 ; graphics.c:2615      MOV16 RP0,RP3
.org 0x5B57
    LDI16 RP1,0x000F ; graphics.c:2616      LDI16 RP1,0x000F
.org 0x5B5B
    ADD16 RP0,RP1 ; graphics.c:2617      ADD16 RP0,RP1
.org 0x5B5D
    PUSH16 RP0 ; graphics.c:2618      PUSH16 RP0
.org 0x5B5F
    LDI16 RP0,0x0000 ; graphics.c:2619      LDI16 RP0,0x0000
.org 0x5B63
    LDI R1,0x00 ; graphics.c:2620      LDI R1,0
.org 0x5B66
    POP16 RP1 ; graphics.c:2621      POP16 RP1
.org 0x5B68
    STX [RP1],R0 ; graphics.c:2622      STX [RP1],R0
.org 0x5B6A
    LDI16 RP0,0x005A ; graphics.c:2623      LDI16 RP0,0x005A
.org 0x5B6E
    PUSH16 RP0 ; graphics.c:2624      PUSH16 RP0
.org 0x5B70
    LDI16 RP0,0x0004 ; graphics.c:2625      LDI16 RP0,0x0004
.org 0x5B74
    PUSH16 RP0 ; graphics.c:2626      PUSH16 RP0
.org 0x5B76
    MOV16 RP0,RP3 ; graphics.c:2627      MOV16 RP0,RP3
.org 0x5B78
    PUSH16 RP0 ; graphics.c:2628      PUSH16 RP0
.org 0x5B7A
    CALL 0x52EC ; graphics.c:2629      CALL c_6269746D61705F74657874
.org 0x5B7D
    ADJSP +6 ; graphics.c:2630      ADJSP +6
.org 0x5B7F
    JR +23 ; graphics.c:2632      JR L_256
.org 0x5B81
    LDI16 RP0,0x005A ; graphics.c:2635      LDI16 RP0,0x005A
.org 0x5B85
    PUSH16 RP0 ; graphics.c:2636      PUSH16 RP0
.org 0x5B87
    LDI16 RP0,0x0004 ; graphics.c:2637      LDI16 RP0,0x0004
.org 0x5B8B
    PUSH16 RP0 ; graphics.c:2638      PUSH16 RP0
.org 0x5B8D
    LDI16 RP0,0x5D9B ; graphics.c:2639      LDI16 RP0,str_6
.org 0x5B91
    PUSH16 RP0 ; graphics.c:2640      PUSH16 RP0
.org 0x5B93
    CALL 0x52EC ; graphics.c:2641      CALL c_6269746D61705F74657874
.org 0x5B96
    ADJSP +6 ; graphics.c:2642      ADJSP +6
.org 0x5B98
    LD R0,[0x8156] ; graphics.c:2646      LD R0,[c_636F6D626F]
.org 0x5B9C
    LDI R1,0x00 ; graphics.c:2647      LDI R1,0
.org 0x5B9F
    LDI R1,0x00 ; graphics.c:2648      LDI R1,0
.org 0x5BA2
    ST [0x8287],R0 ; graphics.c:2649      ST [g_lastcombo_299+0],R0
.org 0x5BA6
    LD R0,[0x8159] ; graphics.c:2650      LD R0,[c_626F6E75735F74696D65]
.org 0x5BAA
    LDI R1,0x00 ; graphics.c:2651      LDI R1,0
.org 0x5BAD
    LDI R1,0x00 ; graphics.c:2652      LDI R1,0
.org 0x5BB0
    ST [0x8289],R0 ; graphics.c:2653      ST [g_lastbonus_301+0],R0
.org 0x5BB4
    LD R0,[0x8288] ; graphics.c:2657      LD R0,[g_lastmeter_300]
.org 0x5BB8
    LDI R1,0x00 ; graphics.c:2658      LDI R1,0
.org 0x5BBB
    LDXI R2,[RP3+16] ; graphics.c:2659      LDXI R2,[RP3+16]
.org 0x5BBE
    LDI R3,0x00 ; graphics.c:2660      LDI R3,0
.org 0x5BC1
    CMP16 RP0,RP1 ; graphics.c:2661      CMP16 RP0,RP1
.org 0x5BC3
    BNE +3 ; graphics.c:2662      BNE +3
.org 0x5BC5
    JMP 0x5CB6 ; graphics.c:2663      JMP L_258
.org 0x5BC8
    LDXI R0,[RP3+16] ; graphics.c:2664      LDXI R0,[RP3+16]
.org 0x5BCB
    LDI R1,0x00 ; graphics.c:2665      LDI R1,0
.org 0x5BCE
    LDI R1,0x00 ; graphics.c:2666      LDI R1,0
.org 0x5BD1
    ST [0x8288],R0 ; graphics.c:2667      ST [g_lastmeter_300+0],R0
.org 0x5BD5
    LDI16 RP0,0x000C ; graphics.c:2668      LDI16 RP0,0x000C
.org 0x5BD9
    LDI R1,0x00 ; graphics.c:2669      LDI R1,0
.org 0x5BDC
    STXI [RP3+18],R0 ; graphics.c:2670      STXI [RP3+18],R0
.org 0x5BDF
    JMP 0x5CA5 ; graphics.c:2671      JMP L_265
.org 0x5BE2
    LDXI R0,[RP3+18] ; graphics.c:2673      LDXI R0,[RP3+18]
.org 0x5BE5
    LDI R1,0x00 ; graphics.c:2674      LDI R1,0
.org 0x5BE8
    LDI16 RP1,0x00A0 ; graphics.c:2675      LDI16 RP1,0x00A0
.org 0x5BEC
    CALL 0x5CC4 ; graphics.c:2676      CALL __mul
.org 0x5BEF
    LDI16 RP1,0x002D ; graphics.c:2677      LDI16 RP1,0x002D
.org 0x5BF3
    ADD16 RP0,RP1 ; graphics.c:2678      ADD16 RP0,RP1
.org 0x5BF5
    STXI16 [RP3+19],RP0 ; graphics.c:2679      STXI16 [RP3+19],RP0
.org 0x5BF8
    LDI16 RP0,0xF104 ; graphics.c:2680      LDI16 RP0,0xF104
.org 0x5BFC
    PUSH16 RP0 ; graphics.c:2681      PUSH16 RP0
.org 0x5BFE
    LDXI16 RP0,[RP3+19] ; graphics.c:2682      LDXI16 RP0,[RP3+19]
.org 0x5C01
    LDI R1,0x00 ; graphics.c:2683      LDI R1,0
.org 0x5C04
    LDI R1,0x00 ; graphics.c:2684      LDI R1,0
.org 0x5C07
    POP16 RP1 ; graphics.c:2685      POP16 RP1
.org 0x5C09
    STX [RP1],R0 ; graphics.c:2686      STX [RP1],R0
.org 0x5C0B
    LDI16 RP0,0xF105 ; graphics.c:2687      LDI16 RP0,0xF105
.org 0x5C0F
    PUSH16 RP0 ; graphics.c:2688      PUSH16 RP0
.org 0x5C11
    LDXI16 RP0,[RP3+19] ; graphics.c:2689      LDXI16 RP0,[RP3+19]
.org 0x5C14
    MOV R0,R1 ; graphics.c:2690      MOV R0,R1
.org 0x5C16
    LDI R1,0x00 ; graphics.c:2691      LDI R1,0
.org 0x5C19
    LDI R1,0x00 ; graphics.c:2692      LDI R1,0
.org 0x5C1C
    LDI R1,0x00 ; graphics.c:2693      LDI R1,0
.org 0x5C1F
    POP16 RP1 ; graphics.c:2694      POP16 RP1
.org 0x5C21
    STX [RP1],R0 ; graphics.c:2695      STX [RP1],R0
.org 0x5C23
    LDI16 RP0,0xF107 ; graphics.c:2696      LDI16 RP0,0xF107
.org 0x5C27
    PUSH16 RP0 ; graphics.c:2697      PUSH16 RP0
.org 0x5C29
    LDI16 RP0,0x0001 ; graphics.c:2698      LDI16 RP0,0x0001
.org 0x5C2D
    LDI R1,0x00 ; graphics.c:2699      LDI R1,0
.org 0x5C30
    POP16 RP1 ; graphics.c:2700      POP16 RP1
.org 0x5C32
    STX [RP1],R0 ; graphics.c:2701      STX [RP1],R0
.org 0x5C34
    LDI16 RP0,0x0000 ; graphics.c:2702      LDI16 RP0,0x0000
.org 0x5C38
    LDI R1,0x00 ; graphics.c:2703      LDI R1,0
.org 0x5C3B
    STXI [RP3+17],R0 ; graphics.c:2704      STXI [RP3+17],R0
.org 0x5C3E
    JR +69 ; graphics.c:2705      JR L_271
.org 0x5C40
    LDI16 RP0,0xF106 ; graphics.c:2707      LDI16 RP0,0xF106
.org 0x5C44
    PUSH16 RP0 ; graphics.c:2708      PUSH16 RP0
.org 0x5C46
    LDXI R0,[RP3+17] ; graphics.c:2709      LDXI R0,[RP3+17]
.org 0x5C49
    LDI R1,0x00 ; graphics.c:2710      LDI R1,0
.org 0x5C4C
    PUSH16 RP0 ; graphics.c:2711      PUSH16 RP0
.org 0x5C4E
    LDXI R0,[RP3+16] ; graphics.c:2712      LDXI R0,[RP3+16]
.org 0x5C51
    LDI R1,0x00 ; graphics.c:2713      LDI R1,0
.org 0x5C54
    MOV16 RP1,RP0 ; graphics.c:2714      MOV16 RP1,RP0
.org 0x5C56
    ADD16 RP0,RP0 ; graphics.c:2715      ADD16 RP0,RP0
.org 0x5C58
    ADD16 RP0,RP1 ; graphics.c:2716      ADD16 RP0,RP1
.org 0x5C5A
    MOV16 RP1,RP0 ; graphics.c:2717      MOV16 RP1,RP0
.org 0x5C5C
    POP16 RP0 ; graphics.c:2718      POP16 RP0
.org 0x5C5E
    CMP16 RP0,RP1 ; graphics.c:2719      CMP16 RP0,RP1
.org 0x5C60
    BGE +6 ; graphics.c:2720      BGE L_272
.org 0x5C62
    LDI16 RP0,0x00EE ; graphics.c:2722      LDI16 RP0,0x00EE
.org 0x5C66
    JR +4 ; graphics.c:2723      JR L_273
.org 0x5C68
    LDI16 RP0,0x0000 ; graphics.c:2725      LDI16 RP0,0x0000
.org 0x5C6C
    LDI R1,0x00 ; graphics.c:2727      LDI R1,0
.org 0x5C6F
    POP16 RP1 ; graphics.c:2728      POP16 RP1
.org 0x5C71
    STX [RP1],R0 ; graphics.c:2729      STX [RP1],R0
.org 0x5C73
    LDXI R0,[RP3+17] ; graphics.c:2731      LDXI R0,[RP3+17]
.org 0x5C76
    LDI R1,0x00 ; graphics.c:2732      LDI R1,0
.org 0x5C79
    MOV16 RP2,RP0 ; graphics.c:2733      MOV16 RP2,RP0
.org 0x5C7B
    INC16 RP0 ; graphics.c:2734      INC16 RP0
.org 0x5C7D
    LDI R1,0x00 ; graphics.c:2735      LDI R1,0
.org 0x5C80
    STXI [RP3+17],R0 ; graphics.c:2736      STXI [RP3+17],R0
.org 0x5C83
    MOV16 RP0,RP2 ; graphics.c:2737      MOV16 RP0,RP2
.org 0x5C85
    LDXI R0,[RP3+17] ; graphics.c:2739      LDXI R0,[RP3+17]
.org 0x5C88
    LDI R1,0x00 ; graphics.c:2740      LDI R1,0
.org 0x5C8B
    LDI16 RP1,0x001E ; graphics.c:2741      LDI16 RP1,0x001E
.org 0x5C8F
    CMP16 RP0,RP1 ; graphics.c:2742      CMP16 RP0,RP1
.org 0x5C91
    BLT -83 ; graphics.c:2743      BLT L_268
.org 0x5C93
    LDXI R0,[RP3+18] ; graphics.c:2749      LDXI R0,[RP3+18]
.org 0x5C96
    LDI R1,0x00 ; graphics.c:2750      LDI R1,0
.org 0x5C99
    MOV16 RP2,RP0 ; graphics.c:2751      MOV16 RP2,RP0
.org 0x5C9B
    INC16 RP0 ; graphics.c:2752      INC16 RP0
.org 0x5C9D
    LDI R1,0x00 ; graphics.c:2753      LDI R1,0
.org 0x5CA0
    STXI [RP3+18],R0 ; graphics.c:2754      STXI [RP3+18],R0
.org 0x5CA3
    MOV16 RP0,RP2 ; graphics.c:2755      MOV16 RP0,RP2
.org 0x5CA5
    LDXI R0,[RP3+18] ; graphics.c:2757      LDXI R0,[RP3+18]
.org 0x5CA8
    LDI R1,0x00 ; graphics.c:2758      LDI R1,0
.org 0x5CAB
    LDI16 RP1,0x000E ; graphics.c:2759      LDI16 RP1,0x000E
.org 0x5CAF
    CMP16 RP0,RP1 ; graphics.c:2760      CMP16 RP0,RP1
.org 0x5CB1
    BGE +3 ; graphics.c:2761      BGE +3
.org 0x5CB3
    JMP 0x5BE2 ; graphics.c:2762      JMP L_262
.org 0x5CB6
    LDI16 RP0,0x0000 ; graphics.c:2768      LDI16 RP0,0
.org 0x5CBA
    LDI16 RP1,0x0015 ; graphics.c:2770      LDI16 RP1,21
.org 0x5CBE
    ADD16 RP3,RP1 ; graphics.c:2771      ADD16 RP3,RP1
.org 0x5CC0
    RET ; graphics.c:2772      RET
.org 0x5CC1
    HALT ; graphics.c:2774      HALT
.org 0x5CC2
    JR -3 ; graphics.c:2775      JR __frame_fault
.org 0x5CC4
    LDI16 RP2,0x0000 ; graphics.c:2778      LDI16 RP2,0
.org 0x5CC8
    SHR R3 ; graphics.c:2780      SHR R3
.org 0x5CCA
    RCR R2 ; graphics.c:2781      RCR R2
.org 0x5CCC
    BCC +2 ; graphics.c:2782      BCC __mul_next
.org 0x5CCE
    ADD16 RP2,RP0 ; graphics.c:2783      ADD16 RP2,RP0
.org 0x5CD0
    ADD16 RP0,RP0 ; graphics.c:2785      ADD16 RP0,RP0
.org 0x5CD2
    TEST R3,R3 ; graphics.c:2786      TEST R3,R3
.org 0x5CD4
    BNE -14 ; graphics.c:2787      BNE __mul_loop
.org 0x5CD6
    TEST R2,R2 ; graphics.c:2788      TEST R2,R2
.org 0x5CD8
    BNE -18 ; graphics.c:2789      BNE __mul_loop
.org 0x5CDA
    MOV16 RP0,RP2 ; graphics.c:2790      MOV16 RP0,RP2
.org 0x5CDC
    RET ; graphics.c:2791      RET
.org 0x5CDD
    PUSH16 RP3 ; graphics.c:2796      PUSH16 RP3
.org 0x5CDF
    LDI R7,0x00 ; graphics.c:2797      LDI R7,0
.org 0x5CE2
    TEST R1,R1 ; graphics.c:2798      TEST R1,R1
.org 0x5CE4
    BPL +9 ; graphics.c:2799      BPL __div_rhs
.org 0x5CE6
    NOT R0 ; graphics.c:2800      NOT R0
.org 0x5CE8
    NOT R1 ; graphics.c:2801      NOT R1
.org 0x5CEA
    INC16 RP0 ; graphics.c:2802      INC16 RP0
.org 0x5CEC
    LDI R7,0x03 ; graphics.c:2803      LDI R7,3
.org 0x5CEF
    TEST R3,R3 ; graphics.c:2805      TEST R3,R3
.org 0x5CF1
    BPL +16 ; graphics.c:2806      BPL __div_run
.org 0x5CF3
    NOT R2 ; graphics.c:2807      NOT R2
.org 0x5CF5
    NOT R3 ; graphics.c:2808      NOT R3
.org 0x5CF7
    INC16 RP1 ; graphics.c:2809      INC16 RP1
.org 0x5CF9
    XORI R7,0x01 ; graphics.c:2810      XORI R7,1
.org 0x5CFC
    JR +5 ; graphics.c:2811      JR __div_run
.org 0x5CFE
    PUSH16 RP3 ; graphics.c:2813      PUSH16 RP3
.org 0x5D00
    LDI R7,0x00 ; graphics.c:2814      LDI R7,0
.org 0x5D03
    MOV R6,R2 ; graphics.c:2816      MOV R6,R2
.org 0x5D05
    OR R6,R3 ; graphics.c:2817      OR R6,R3
.org 0x5D07
    BEQ +46 ; graphics.c:2818      BEQ __div_zero
.org 0x5D09
    LDI R6,0x10 ; graphics.c:2819      LDI R6,16
.org 0x5D0C
    LDI16 RP2,0x0000 ; graphics.c:2820      LDI16 RP2,0
.org 0x5D10
    ADD16 RP0,RP0 ; graphics.c:2822      ADD16 RP0,RP0
.org 0x5D12
    ADC16 RP2,RP2 ; graphics.c:2823      ADC16 RP2,RP2
.org 0x5D14
    CMP16 RP2,RP1 ; graphics.c:2824      CMP16 RP2,RP1
.org 0x5D16
    BLO +4 ; graphics.c:2825      BLO __div_next
.org 0x5D18
    SUB16 RP2,RP1 ; graphics.c:2826      SUB16 RP2,RP1
.org 0x5D1A
    INC16 RP0 ; graphics.c:2827      INC16 RP0
.org 0x5D1C
    DEC R6 ; graphics.c:2829      DEC R6
.org 0x5D1E
    BNE -16 ; graphics.c:2830      BNE __div_loop
.org 0x5D20
    SHR R7 ; graphics.c:2831      SHR R7
.org 0x5D22
    BCC +6 ; graphics.c:2832      BCC __div_sign_r
.org 0x5D24
    NOT R0 ; graphics.c:2833      NOT R0
.org 0x5D26
    NOT R1 ; graphics.c:2834      NOT R1
.org 0x5D28
    INC16 RP0 ; graphics.c:2835      INC16 RP0
.org 0x5D2A
    SHR R7 ; graphics.c:2837      SHR R7
.org 0x5D2C
    BCC +6 ; graphics.c:2838      BCC __div_done
.org 0x5D2E
    NOT R4 ; graphics.c:2839      NOT R4
.org 0x5D30
    NOT R5 ; graphics.c:2840      NOT R5
.org 0x5D32
    INC16 RP2 ; graphics.c:2841      INC16 RP2
.org 0x5D34
    POP16 RP3 ; graphics.c:2843      POP16 RP3
.org 0x5D36
    RET ; graphics.c:2844      RET
.org 0x5D37
    HALT ; graphics.c:2846      HALT
.org 0x5D38
    JR -3 ; graphics.c:2847      JR __div_zero
.org 0x5D3A
    .byte 0x4D,0x4F,0x54,0x48,0x45,0x52,0x43,0x4C,0x55,0x43,0x4B,0x45,0x52,0x20,0x20,0x00
.org 0x5D4A
    .byte 0x4D,0x41,0x44,0x20,0x48,0x45,0x4E,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x5D5A
    .byte 0x51,0x55,0x45,0x45,0x4E,0x20,0x43,0x4C,0x55,0x43,0x4B,0x20,0x20,0x20,0x20,0x00
.org 0x5D6A
    .byte 0x45,0x4D,0x50,0x52,0x45,0x53,0x53,0x20,0x48,0x45,0x4E,0x20,0x20,0x20,0x20,0x00
.org 0x5D7A
    .byte 0x4F,0x4D,0x45,0x47,0x41,0x20,0x43,0x4C,0x55,0x43,0x4B,0x20,0x20,0x20,0x20,0x20
.org 0x5D8A
    .byte 0x00
.org 0x5D8B
    .byte 0x50,0x45,0x52,0x46,0x45,0x43,0x54,0x20,0x57,0x41,0x56,0x45,0x20,0x20,0x20,0x00
.org 0x5D9B
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x5DAB
    .byte 0x45,0x47,0x47,0x20,0x53,0x54,0x4F,0x52,0x4D,0x20,0x49,0x4E,0x43,0x4F,0x4D,0x49
.org 0x5DBB
    .byte 0x4E,0x47,0x00
.org 0x5DBE
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x5DCE
    .byte 0x20,0x20,0x00
.org 0x5DD1
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x53,0x54
.org 0x5DE1
    .byte 0x41,0x52,0x54,0x00
.org 0x5DE5
    .byte 0x43,0x4F,0x50,0x59,0x52,0x49,0x47,0x48,0x54,0x20,0x41,0x48,0x4D,0x45,0x44,0x20
.org 0x5DF5
    .byte 0x47,0x41,0x5A,0x41,0x52,0x00
.org 0x5DFB
    .byte 0xC3,0x0C,0xA0,0x86,0x0E,0xB0,0x25,0x0F,0x0B,0x26,0x0F,0x2B,0x77,0x0F,0xA0,0xC6
.org 0x5E0B
    .byte 0x0F,0xB0,0x8B,0x10,0x10,0xD0,0x10,0x20,0x33,0x12,0xA0,0x39,0x12,0xB0,0x9D,0x12
.org 0x5E1B
    .byte 0x0E,0xD8,0x12,0x0B,0xD9,0x12,0xBB,0x79,0x13,0xB0,0xF7,0x15,0xA0,0x2D,0x16,0xA0
.org 0x5E2B
    .byte 0x3E,0x17,0x0B,0xEE,0x17,0x0B,0x26,0x18,0x0A,0xD8,0x18,0xB0,0x6E,0x19,0xA0,0xFF
.org 0x5E3B
    .byte 0x1A,0xB0,0x6B,0x1B,0x20,0x94,0x1C,0xB0,0xAC,0x1C,0x0B,0x28,0x1E,0x02,0x84,0x1E
.org 0x5E4B
    .byte 0xB0,0x1B,0x1F,0x0E,0x2C,0x1F,0x02,0xAB,0x20,0x01,0xB0,0x21,0xB0,0x90,0x22,0xA0
.org 0x5E5B
    .byte 0x27,0x24,0x0A,0xAA,0x24,0xA0,0xB2,0x24,0xA0,0xFB,0x26,0x0A,0x18,0x28,0x0B,0x53
.org 0x5E6B
    .byte 0x28,0x0A,0xB8,0x28,0xBB,0xB9,0x28,0xB0,0xCC,0x28,0xB0,0xFA,0x28,0x0A,0x58,0x29
.org 0x5E7B
    .byte 0x0B,0x3D,0x2A,0xA0,0xB8,0x2B,0x0B,0xE2,0x2B,0xA0,0x52,0x2C,0x0B,0xF7,0x2C,0xA0
.org 0x5E8B
    .byte 0x33,0x2D,0x0A,0x08,0x2F,0xB0,0x17,0x2F,0xB0,0x98,0x2F,0x02,0xA7,0x2F,0x0B,0xA8
.org 0x5E9B
    .byte 0x2F,0xBB,0xB9,0x2F,0xA0,0xC2,0x2F,0x0B,0x48,0x30,0xB0,0xAA,0x30,0xB0,0x71,0x32
.org 0x5EAB
    .byte 0x0A,0xF0,0x32,0x0B,0x04,0x33,0xA0,0x34,0x33,0x0B,0x4F,0x33,0x0A,0xD9,0x33,0x0B
.org 0x5EBB
    .byte 0xDC,0x34,0x0E,0x25,0x36,0x20,0xB5,0x36,0xA0,0xDC,0x37,0xA0,0xE0,0x37,0xE0,0x27
.org 0x5ECB
    .byte 0x39,0x0B,0xF5,0x39,0x0B,0xED,0x3B,0xB0,0x05,0x3D,0x0B,0x3E,0x3D,0x20,0x0B,0x3E
.org 0x5EDB
    .byte 0xE0,0xAB,0x3E,0xA0,0x0E,0x3F,0x0A,0xD5,0x40,0x0B,0xC9,0x41,0xB0,0x68,0x42,0x0B
.org 0x5EEB
    .byte 0x69,0x42,0xEB,0x09,0x43,0xB0,0x0C,0x44,0x0B,0x2A,0x44,0xB0,0x3E,0x44,0xA0,0x85
.org 0x5EFB
    .byte 0x45,0x0A,0x7C,0x47,0xB0,0x36,0x48,0xA0,0x1A,0x49,0x0B,0x81,0x4C,0xE0,0xAE,0x4C
.org 0x5F0B
    .byte 0x0B,0xE3,0x4C,0x0B,0x48,0x4D,0xA0,0x83,0x4D,0xBB,0x84,0x4D,0xB0,0xA6,0x4D,0x0A
.org 0x5F1B
    .byte 0xEE,0x4D,0x10,0x23,0x4E,0x0B,0x94,0x50,0x0B,0xD0,0x50,0x0A,0x34,0x51,0xBB,0x35
.org 0x5F2B
    .byte 0x51,0xB0,0xD4,0x51,0x0B,0x37,0x53,0xB0,0x40,0x53,0xA0,0x6F,0x53,0xA0,0xB5,0x53
.org 0x5F3B
    .byte 0xA0,0x5D,0x54,0xB0,0xE2,0x55,0x01,0x66,0x56,0x10,0x09,0x57,0x0A,0x67,0x5A,0x0B
.org 0x5F4B
    .byte 0xA3,0x5A,0x10,0xD4,0x5B,0xB0,0x07,0x5D,0xA0,0x52,0x5F,0x0B,0xF2,0x5F,0xBE,0xF3
.org 0x5F5B
    .byte 0x5F,0xB0,0x1F,0x60,0x0B,0x6B,0x60,0x0B,0x92,0x60,0x0B,0x12,0x62,0xB0,0x7C,0x63
.org 0x5F6B
    .byte 0x01,0x96,0x65,0x0A,0x51,0x66,0x0B,0xBB,0x67,0x0A,0x83,0x68,0x0A,0x93,0x68,0xB0
.org 0x5F7B
    .byte 0x26,0x69,0x20,0x2A,0x69,0x0A,0xF0,0x6A,0xA0,0xE1,0x6C,0x01,0xC9,0x6D,0xA0,0xCE
.org 0x5F8B
    .byte 0x6D,0xB0,0x6A,0x6E,0x01,0x1C,0x6F,0xA0,0xDC,0x6F,0xA0,0xCE,0x70,0xA0,0x15,0x71
.org 0x5F9B
    .byte 0xA0,0x27,0x73,0xB0,0xC6,0x73,0x0B,0xC7,0x73,0xAB,0x67,0x74,0xB0,0x70,0x74,0xB0
.org 0x5FAB
    .byte 0xD8,0x74,0x01,0xDE,0x74,0xB0,0xF3,0x74,0x0B,0xF5,0x74,0x0A,0xFB,0x74,0x02,0x23
.org 0x5FBB
    .byte 0x75,0x10,0x1A,0x76,0xB0,0xEC,0x78,0xA0,0x66,0x79,0x0B,0xD8,0x79,0x0B,0x40,0x7A
.org 0x5FCB
    .byte 0xB0,0x70,0x7A,0xA0,0x93,0x7E,0x0E,0xFA,0x7E,0xA0,0xB1,0x7F,0x0A,0x8F,0x81,0x0B
.org 0x5FDB
    .byte 0x96,0x81,0x10,0xB6,0x82,0xA0,0x0E,0x83,0x20,0x7D,0x85,0x0B,0xBC,0x85,0x0B,0x08
.org 0x5FEB
    .byte 0x87,0xA0,0x4A,0x87,0x10,0xC8,0x87,0xB0,0x34,0x88,0x0A,0xD4,0x88,0xB0,0xD6,0x88
.org 0x5FFB
    .byte 0xA0,0x8F,0x89,0xB0,0x28,0x8A,0xB0,0xCC,0x8A,0xA0,0x6D,0x8C,0x0A,0x75,0x8D,0xB0
.org 0x600B
    .byte 0xE7,0x8D,0xB0,0x38,0x8E,0xA0,0x10,0x91,0xB0,0x78,0x91,0x0A,0x87,0x91,0x10,0x8B
.org 0x601B
    .byte 0x91,0xA0,0xF2,0x92,0x0B,0x17,0x93,0x0B,0x3E,0x93,0x02,0x96,0x93,0x0A,0xAF,0x94
.org 0x602B
    .byte 0x0B
.org 0x602C
    .byte 0x30,0x31,0x32,0x33,0x34,0x35,0x36,0x37,0x38,0x39,0x41,0x42,0x43,0x44,0x45,0x46
.org 0x603C
    .byte 0x47,0x48,0x49,0x4A,0x4B,0x4C,0x4D,0x4E,0x4F,0x50,0x51,0x52,0x53,0x54,0x55,0x56
.org 0x604C
    .byte 0x57,0x58,0x59,0x5A,0x20,0x00
.org 0x6052
    .byte 0x1C,0x22,0x26,0x2A,0x32,0x22,0x1C,0x00,0x08,0x18,0x08,0x08,0x08,0x08,0x1C,0x00
.org 0x6062
    .byte 0x1C,0x22,0x02,0x04,0x08,0x10,0x3E,0x00,0x3C,0x02,0x02,0x1C,0x02,0x02,0x3C,0x00
.org 0x6072
    .byte 0x04,0x0C,0x14,0x24,0x3E,0x04,0x04,0x00,0x3E,0x20,0x20,0x3C,0x02,0x02,0x3C,0x00
.org 0x6082
    .byte 0x1C,0x20,0x20,0x3C,0x22,0x22,0x1C,0x00,0x3E,0x02,0x04,0x08,0x10,0x10,0x10,0x00
.org 0x6092
    .byte 0x1C,0x22,0x22,0x1C,0x22,0x22,0x1C,0x00,0x1C,0x22,0x22,0x1E,0x02,0x02,0x1C,0x00
.org 0x60A2
    .byte 0x1C,0x22,0x22,0x3E,0x22,0x22,0x22,0x00,0x3C,0x22,0x22,0x3C,0x22,0x22,0x3C,0x00
.org 0x60B2
    .byte 0x1C,0x22,0x20,0x20,0x20,0x22,0x1C,0x00,0x3C,0x22,0x22,0x22,0x22,0x22,0x3C,0x00
.org 0x60C2
    .byte 0x3E,0x20,0x20,0x3C,0x20,0x20,0x3E,0x00,0x3E,0x20,0x20,0x3C,0x20,0x20,0x20,0x00
.org 0x60D2
    .byte 0x1C,0x22,0x20,0x2E,0x22,0x22,0x1E,0x00,0x22,0x22,0x22,0x3E,0x22,0x22,0x22,0x00
.org 0x60E2
    .byte 0x1C,0x08,0x08,0x08,0x08,0x08,0x1C,0x00,0x0E,0x04,0x04,0x04,0x24,0x24,0x18,0x00
.org 0x60F2
    .byte 0x22,0x24,0x28,0x30,0x28,0x24,0x22,0x00,0x20,0x20,0x20,0x20,0x20,0x20,0x3E,0x00
.org 0x6102
    .byte 0x22,0x36,0x2A,0x2A,0x22,0x22,0x22,0x00,0x22,0x32,0x2A,0x26,0x22,0x22,0x22,0x00
.org 0x6112
    .byte 0x1C,0x22,0x22,0x22,0x22,0x22,0x1C,0x00,0x3C,0x22,0x22,0x3C,0x20,0x20,0x20,0x00
.org 0x6122
    .byte 0x1C,0x22,0x22,0x22,0x2A,0x24,0x1A,0x00,0x3C,0x22,0x22,0x3C,0x28,0x24,0x22,0x00
.org 0x6132
    .byte 0x1E,0x20,0x20,0x1C,0x02,0x02,0x3C,0x00,0x3E,0x08,0x08,0x08,0x08,0x08,0x08,0x00
.org 0x6142
    .byte 0x22,0x22,0x22,0x22,0x22,0x22,0x1C,0x00,0x22,0x22,0x22,0x22,0x22,0x14,0x08,0x00
.org 0x6152
    .byte 0x22,0x22,0x22,0x2A,0x2A,0x36,0x22,0x00,0x22,0x22,0x14,0x08,0x14,0x22,0x22,0x00
.org 0x6162
    .byte 0x22,0x22,0x14,0x08,0x08,0x08,0x08,0x00,0x3E,0x02,0x04,0x08,0x10,0x20,0x3E,0x00
.org 0x6172
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x617A
    .byte 0x00,0x01,0x10,0x11
.org 0x617E
    .byte 0x08,0x00,0x09,0x01,0x0A,0x02,0x0B,0x03,0x0C,0x04,0x0D,0x05,0x0E,0x06,0x0F,0x07
.org 0x618E
    .byte 0x04,0x08,0x10,0x00,0x11,0x01,0x12,0x09,0x13,0x03,0x14,0x04,0x15,0x05,0x16,0x0A
.org 0x619E
    .byte 0x17,0x0B,0x18,0x0C,0x1C,0x0D,0x19,0x0E,0x1D,0x0F,0x1A,0x10,0x1E,0x11,0x1B,0x12
.org 0x61AE
    .byte 0x1F,0x13,0x20,0x14,0x21,0x15,0x22,0x16,0x23,0x17,0x24,0x18,0x25,0x19,0x26,0x1A
.org 0x61BE
    .byte 0x27,0x1B,0x28,0x1C,0x29,0x1D,0x2A,0x1E,0x2B,0x1F,0x2C,0x20
.org 0x61CA
    .byte 0x00,0x00,0xFF,0x0F,0xDE,0x0F,0x90,0x0F,0xBF,0x00,0x8A,0x00,0xFE,0x0F,0x63,0x0A
.org 0x61DA
    .byte 0x94,0x0E,0x33,0x0F,0x67,0x06,0x34,0x03,0x45,0x0F,0x57,0x06,0xFF,0x09,0x23,0x01
.org 0x61EA
    .byte 0x00,0x66,0xFF,0xFF,0x7E,0x3C,0x18,0x00
.org 0x61F2
    .byte 0x53,0x50,0x41,0x43,0x45,0x48,0x49,0x4B,0x4E,0x00
.org 0x61FC
    .byte 0x1F,0x10,0x10,0x1F,0x01,0x01,0x1F,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10,0x0E,0x11
.org 0x620C
    .byte 0x11,0x1F,0x11,0x11,0x11,0x0F,0x10,0x10,0x10,0x10,0x10,0x0F,0x1F,0x10,0x10,0x1E
.org 0x621C
    .byte 0x10,0x10,0x1F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x1F,0x04,0x04,0x04,0x04,0x04
.org 0x622C
    .byte 0x1F,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x11,0x19,0x15,0x13,0x11,0x11,0x11
.org 0x623B
    .byte 0x00,0x01,0x02,0x03,0x00,0x01,0x09,0x03
.org 0x6243
    .byte 0x09,0x04,0x0A,0x03
.org 0x6247
    RET ; main.c:32      RET
.org 0x6248
    LDI16 RP1,0x0008 ; main.c:36      LDI16 RP1,8
.org 0x624C
    SUB16 RP3,RP1 ; main.c:37      SUB16 RP3,RP1
.org 0x624E
    LDI16 RP1,0xA000 ; main.c:38      LDI16 RP1,0xA000
.org 0x6252
    CMP16 RP3,RP1 ; main.c:39      CMP16 RP3,RP1
.org 0x6254
    BHS +3 ; main.c:40      BHS +3
.org 0x6256
    JMP 0x6A2B ; main.c:41      JMP __frame_fault
.org 0x6259
    LDI16 RP0,0x0000 ; main.c:44      LDI16 RP0,0x0000
.org 0x625D
    PUSH16 RP0 ; main.c:45      PUSH16 RP0
.org 0x625F
    CALL 0x0F97 ; main.c:46      CALL c_61686E385F706164
.org 0x6262
    ADJSP +2 ; main.c:47      ADJSP +2
.org 0x6264
    STXI16 [RP3+0],RP0 ; main.c:48      STXI16 [RP3+0],RP0
.org 0x6267
    CALL 0x6F40 ; main.c:50      CALL c_61686E385F636F6E736F6C65325F6B6579
.org 0x626A
    STXI16 [RP3+2],RP0 ; main.c:51      STXI16 [RP3+2],RP0
.org 0x626D
    LDI16 RP0,0x0000 ; main.c:53      LDI16 RP0,0x0000
.org 0x6271
    STXI16 [RP3+4],RP0 ; main.c:54      STXI16 [RP3+4],RP0
.org 0x6274
    LDXI16 RP0,[RP3+0] ; main.c:57      LDXI16 RP0,[RP3+0]
.org 0x6277
    LDI16 RP1,0xFFFF ; main.c:58      LDI16 RP1,0xFFFF
.org 0x627B
    CMP16 RP0,RP1 ; main.c:59      CMP16 RP0,RP1
.org 0x627D
    BEQ +6 ; main.c:60      BEQ L_7
.org 0x627F
    LDXI16 RP0,[RP3+0] ; main.c:62      LDXI16 RP0,[RP3+0]
.org 0x6282
    STXI16 [RP3+4],RP0 ; main.c:63      STXI16 [RP3+4],RP0
.org 0x6285
    LDXI16 RP0,[RP3+2] ; main.c:66      LDXI16 RP0,[RP3+2]
.org 0x6288
    LDI16 RP1,0x0101 ; main.c:67      LDI16 RP1,0x0101
.org 0x628C
    CMP16 RP0,RP1 ; main.c:68      CMP16 RP0,RP1
.org 0x628E
    BEQ +31 ; main.c:69      BEQ L_13
.org 0x6290
    LDXI16 RP0,[RP3+2] ; main.c:71      LDXI16 RP0,[RP3+2]
.org 0x6293
    LDI16 RP1,0x0061 ; main.c:72      LDI16 RP1,0x0061
.org 0x6297
    CMP16 RP0,RP1 ; main.c:73      CMP16 RP0,RP1
.org 0x6299
    LDI16 RP0,0x0001 ; main.c:74      LDI16 RP0,1
.org 0x629D
    BEQ +4 ; main.c:75      BEQ +4
.org 0x629F
    LDI16 RP0,0x0000 ; main.c:76      LDI16 RP0,0
.org 0x62A3
    OR R0,R1 ; main.c:77      OR R0,R1
.org 0x62A5
    LDI16 RP0,0x0000 ; main.c:78      LDI16 RP0,0
.org 0x62A9
    BEQ +2 ; main.c:79      BEQ +2
.org 0x62AB
    INC16 RP0 ; main.c:80      INC16 RP0
.org 0x62AD
    JR +4 ; main.c:81      JR L_14
.org 0x62AF
    LDI16 RP0,0x0001 ; main.c:83      LDI16 RP0,1
.org 0x62B3
    OR R0,R1 ; main.c:85      OR R0,R1
.org 0x62B5
    BNE +31 ; main.c:86      BNE L_11
.org 0x62B7
    LDXI16 RP0,[RP3+2] ; main.c:88      LDXI16 RP0,[RP3+2]
.org 0x62BA
    LDI16 RP1,0x0041 ; main.c:89      LDI16 RP1,0x0041
.org 0x62BE
    CMP16 RP0,RP1 ; main.c:90      CMP16 RP0,RP1
.org 0x62C0
    LDI16 RP0,0x0001 ; main.c:91      LDI16 RP0,1
.org 0x62C4
    BEQ +4 ; main.c:92      BEQ +4
.org 0x62C6
    LDI16 RP0,0x0000 ; main.c:93      LDI16 RP0,0
.org 0x62CA
    OR R0,R1 ; main.c:94      OR R0,R1
.org 0x62CC
    LDI16 RP0,0x0000 ; main.c:95      LDI16 RP0,0
.org 0x62D0
    BEQ +2 ; main.c:96      BEQ +2
.org 0x62D2
    INC16 RP0 ; main.c:97      INC16 RP0
.org 0x62D4
    JR +4 ; main.c:98      JR L_12
.org 0x62D6
    LDI16 RP0,0x0001 ; main.c:100      LDI16 RP0,1
.org 0x62DA
    OR R0,R1 ; main.c:102      OR R0,R1
.org 0x62DC
    BEQ +9 ; main.c:103      BEQ L_9
.org 0x62DE
    LDXI16 RP0,[RP3+4] ; main.c:105      LDXI16 RP0,[RP3+4]
.org 0x62E1
    ORI R0,0x40 ; main.c:106      ORI R0,64
.org 0x62E4
    STXI16 [RP3+4],RP0 ; main.c:107      STXI16 [RP3+4],RP0
.org 0x62E7
    LDXI16 RP0,[RP3+2] ; main.c:110      LDXI16 RP0,[RP3+2]
.org 0x62EA
    LDI16 RP1,0x0102 ; main.c:111      LDI16 RP1,0x0102
.org 0x62EE
    CMP16 RP0,RP1 ; main.c:112      CMP16 RP0,RP1
.org 0x62F0
    BEQ +31 ; main.c:113      BEQ L_19
.org 0x62F2
    LDXI16 RP0,[RP3+2] ; main.c:115      LDXI16 RP0,[RP3+2]
.org 0x62F5
    LDI16 RP1,0x0064 ; main.c:116      LDI16 RP1,0x0064
.org 0x62F9
    CMP16 RP0,RP1 ; main.c:117      CMP16 RP0,RP1
.org 0x62FB
    LDI16 RP0,0x0001 ; main.c:118      LDI16 RP0,1
.org 0x62FF
    BEQ +4 ; main.c:119      BEQ +4
.org 0x6301
    LDI16 RP0,0x0000 ; main.c:120      LDI16 RP0,0
.org 0x6305
    OR R0,R1 ; main.c:121      OR R0,R1
.org 0x6307
    LDI16 RP0,0x0000 ; main.c:122      LDI16 RP0,0
.org 0x630B
    BEQ +2 ; main.c:123      BEQ +2
.org 0x630D
    INC16 RP0 ; main.c:124      INC16 RP0
.org 0x630F
    JR +4 ; main.c:125      JR L_20
.org 0x6311
    LDI16 RP0,0x0001 ; main.c:127      LDI16 RP0,1
.org 0x6315
    OR R0,R1 ; main.c:129      OR R0,R1
.org 0x6317
    BNE +31 ; main.c:130      BNE L_17
.org 0x6319
    LDXI16 RP0,[RP3+2] ; main.c:132      LDXI16 RP0,[RP3+2]
.org 0x631C
    LDI16 RP1,0x0044 ; main.c:133      LDI16 RP1,0x0044
.org 0x6320
    CMP16 RP0,RP1 ; main.c:134      CMP16 RP0,RP1
.org 0x6322
    LDI16 RP0,0x0001 ; main.c:135      LDI16 RP0,1
.org 0x6326
    BEQ +4 ; main.c:136      BEQ +4
.org 0x6328
    LDI16 RP0,0x0000 ; main.c:137      LDI16 RP0,0
.org 0x632C
    OR R0,R1 ; main.c:138      OR R0,R1
.org 0x632E
    LDI16 RP0,0x0000 ; main.c:139      LDI16 RP0,0
.org 0x6332
    BEQ +2 ; main.c:140      BEQ +2
.org 0x6334
    INC16 RP0 ; main.c:141      INC16 RP0
.org 0x6336
    JR +4 ; main.c:142      JR L_18
.org 0x6338
    LDI16 RP0,0x0001 ; main.c:144      LDI16 RP0,1
.org 0x633C
    OR R0,R1 ; main.c:146      OR R0,R1
.org 0x633E
    BEQ +9 ; main.c:147      BEQ L_15
.org 0x6340
    LDXI16 RP0,[RP3+4] ; main.c:149      LDXI16 RP0,[RP3+4]
.org 0x6343
    ORI R0,0x80 ; main.c:150      ORI R0,128
.org 0x6346
    STXI16 [RP3+4],RP0 ; main.c:151      STXI16 [RP3+4],RP0
.org 0x6349
    LDXI16 RP0,[RP3+2] ; main.c:154      LDXI16 RP0,[RP3+2]
.org 0x634C
    LDI16 RP1,0x0020 ; main.c:155      LDI16 RP1,0x0020
.org 0x6350
    CMP16 RP0,RP1 ; main.c:156      CMP16 RP0,RP1
.org 0x6352
    BEQ +31 ; main.c:157      BEQ L_23
.org 0x6354
    LDXI16 RP0,[RP3+2] ; main.c:159      LDXI16 RP0,[RP3+2]
.org 0x6357
    LDI16 RP1,0x000A ; main.c:160      LDI16 RP1,0x000A
.org 0x635B
    CMP16 RP0,RP1 ; main.c:161      CMP16 RP0,RP1
.org 0x635D
    LDI16 RP0,0x0001 ; main.c:162      LDI16 RP0,1
.org 0x6361
    BEQ +4 ; main.c:163      BEQ +4
.org 0x6363
    LDI16 RP0,0x0000 ; main.c:164      LDI16 RP0,0
.org 0x6367
    OR R0,R1 ; main.c:165      OR R0,R1
.org 0x6369
    LDI16 RP0,0x0000 ; main.c:166      LDI16 RP0,0
.org 0x636D
    BEQ +2 ; main.c:167      BEQ +2
.org 0x636F
    INC16 RP0 ; main.c:168      INC16 RP0
.org 0x6371
    JR +4 ; main.c:169      JR L_24
.org 0x6373
    LDI16 RP0,0x0001 ; main.c:171      LDI16 RP0,1
.org 0x6377
    OR R0,R1 ; main.c:173      OR R0,R1
.org 0x6379
    BEQ +9 ; main.c:174      BEQ L_21
.org 0x637B
    LDXI16 RP0,[RP3+4] ; main.c:176      LDXI16 RP0,[RP3+4]
.org 0x637E
    ORI R1,0x01 ; main.c:177      ORI R1,1
.org 0x6381
    STXI16 [RP3+4],RP0 ; main.c:178      STXI16 [RP3+4],RP0
.org 0x6384
    LDXI16 RP0,[RP3+2] ; main.c:181      LDXI16 RP0,[RP3+2]
.org 0x6387
    LDI16 RP1,0x006D ; main.c:182      LDI16 RP1,0x006D
.org 0x638B
    CMP16 RP0,RP1 ; main.c:183      CMP16 RP0,RP1
.org 0x638D
    BEQ +31 ; main.c:184      BEQ L_27
.org 0x638F
    LDXI16 RP0,[RP3+2] ; main.c:186      LDXI16 RP0,[RP3+2]
.org 0x6392
    LDI16 RP1,0x004D ; main.c:187      LDI16 RP1,0x004D
.org 0x6396
    CMP16 RP0,RP1 ; main.c:188      CMP16 RP0,RP1
.org 0x6398
    LDI16 RP0,0x0001 ; main.c:189      LDI16 RP0,1
.org 0x639C
    BEQ +4 ; main.c:190      BEQ +4
.org 0x639E
    LDI16 RP0,0x0000 ; main.c:191      LDI16 RP0,0
.org 0x63A2
    OR R0,R1 ; main.c:192      OR R0,R1
.org 0x63A4
    LDI16 RP0,0x0000 ; main.c:193      LDI16 RP0,0
.org 0x63A8
    BEQ +2 ; main.c:194      BEQ +2
.org 0x63AA
    INC16 RP0 ; main.c:195      INC16 RP0
.org 0x63AC
    JR +4 ; main.c:196      JR L_28
.org 0x63AE
    LDI16 RP0,0x0001 ; main.c:198      LDI16 RP0,1
.org 0x63B2
    OR R0,R1 ; main.c:200      OR R0,R1
.org 0x63B4
    BEQ +3 ; main.c:201      BEQ L_25
.org 0x63B6
    CALL 0x1122 ; main.c:203      CALL c_6D757369635F746F67676C65
.org 0x63B9
    LDXI16 RP0,[RP3+2] ; main.c:207      LDXI16 RP0,[RP3+2]
.org 0x63BC
    LDI16 RP1,0x0071 ; main.c:208      LDI16 RP1,0x0071
.org 0x63C0
    CMP16 RP0,RP1 ; main.c:209      CMP16 RP0,RP1
.org 0x63C2
    BEQ +31 ; main.c:210      BEQ L_34
.org 0x63C4
    LDXI16 RP0,[RP3+2] ; main.c:212      LDXI16 RP0,[RP3+2]
.org 0x63C7
    LDI16 RP1,0x0051 ; main.c:213      LDI16 RP1,0x0051
.org 0x63CB
    CMP16 RP0,RP1 ; main.c:214      CMP16 RP0,RP1
.org 0x63CD
    LDI16 RP0,0x0001 ; main.c:215      LDI16 RP0,1
.org 0x63D1
    BEQ +4 ; main.c:216      BEQ +4
.org 0x63D3
    LDI16 RP0,0x0000 ; main.c:217      LDI16 RP0,0
.org 0x63D7
    OR R0,R1 ; main.c:218      OR R0,R1
.org 0x63D9
    LDI16 RP0,0x0000 ; main.c:219      LDI16 RP0,0
.org 0x63DD
    BEQ +2 ; main.c:220      BEQ +2
.org 0x63DF
    INC16 RP0 ; main.c:221      INC16 RP0
.org 0x63E1
    JR +4 ; main.c:222      JR L_35
.org 0x63E3
    LDI16 RP0,0x0001 ; main.c:224      LDI16 RP0,1
.org 0x63E7
    OR R0,R1 ; main.c:226      OR R0,R1
.org 0x63E9
    BNE +31 ; main.c:227      BNE L_32
.org 0x63EB
    LDXI16 RP0,[RP3+2] ; main.c:229      LDXI16 RP0,[RP3+2]
.org 0x63EE
    LDI16 RP1,0x001B ; main.c:230      LDI16 RP1,0x001B
.org 0x63F2
    CMP16 RP0,RP1 ; main.c:231      CMP16 RP0,RP1
.org 0x63F4
    LDI16 RP0,0x0001 ; main.c:232      LDI16 RP0,1
.org 0x63F8
    BEQ +4 ; main.c:233      BEQ +4
.org 0x63FA
    LDI16 RP0,0x0000 ; main.c:234      LDI16 RP0,0
.org 0x63FE
    OR R0,R1 ; main.c:235      OR R0,R1
.org 0x6400
    LDI16 RP0,0x0000 ; main.c:236      LDI16 RP0,0
.org 0x6404
    BEQ +2 ; main.c:237      BEQ +2
.org 0x6406
    INC16 RP0 ; main.c:238      INC16 RP0
.org 0x6408
    JR +4 ; main.c:239      JR L_33
.org 0x640A
    LDI16 RP0,0x0001 ; main.c:241      LDI16 RP0,1
.org 0x640E
    OR R0,R1 ; main.c:243      OR R0,R1
.org 0x6410
    BEQ +11 ; main.c:244      BEQ L_30
.org 0x6412
    LDI16 RP0,0x0003 ; main.c:246      LDI16 RP0,0x0003
.org 0x6416
    LDI R1,0x00 ; main.c:247      LDI R1,0
.org 0x6419
    ST [0x8149],R0 ; main.c:248      ST [c_6D6F6465+0],R0
.org 0x641D
    LDXI16 RP0,[RP3+4] ; main.c:251      LDXI16 RP0,[RP3+4]
.org 0x6420
    JR +4 ; main.c:252      JR L_1
.org 0x6422
    LDI16 RP0,0x0000 ; main.c:254      LDI16 RP0,0
.org 0x6426
    LDI16 RP1,0x0008 ; main.c:256      LDI16 RP1,8
.org 0x642A
    ADD16 RP3,RP1 ; main.c:257      ADD16 RP3,RP1
.org 0x642C
    RET ; main.c:258      RET
.org 0x642D
    LDI16 RP1,0x000C ; main.c:262      LDI16 RP1,12
.org 0x6431
    SUB16 RP3,RP1 ; main.c:263      SUB16 RP3,RP1
.org 0x6433
    LDI16 RP1,0xA000 ; main.c:264      LDI16 RP1,0xA000
.org 0x6437
    CMP16 RP3,RP1 ; main.c:265      CMP16 RP3,RP1
.org 0x6439
    BHS +3 ; main.c:266      BHS +3
.org 0x643B
    JMP 0x6A2B ; main.c:267      JMP __frame_fault
.org 0x643E
    LDI16 RP0,0x0000 ; main.c:271      LDI16 RP0,0x0000
.org 0x6442
    LDI R1,0x00 ; main.c:272      LDI R1,0
.org 0x6445
    STXI [RP3+2],R0 ; main.c:273      STXI [RP3+2],R0
.org 0x6448
    LDI16 RP0,0x0000 ; main.c:275      LDI16 RP0,0x0000
.org 0x644C
    LDI R1,0x00 ; main.c:276      LDI R1,0
.org 0x644F
    STXI [RP3+3],R0 ; main.c:277      STXI [RP3+3],R0
.org 0x6452
    LDI16 RP0,0x0000 ; main.c:279      LDI16 RP0,0x0000
.org 0x6456
    LDI R1,0x00 ; main.c:280      LDI R1,0
.org 0x6459
    STXI [RP3+4],R0 ; main.c:281      STXI [RP3+4],R0
.org 0x645C
    CALL 0x4608 ; main.c:287      CALL c_67726170686963735F696E6974
.org 0x645F
    CALL 0x10D6 ; main.c:288      CALL c_6D757369635F7469746C65
.org 0x6462
    CALL 0x107C ; main.c:289      CALL c_67616D655F636C6F636B
.org 0x6465
    LDI R1,0x00 ; main.c:290      LDI R1,0
.org 0x6468
    STXI [RP3+5],R0 ; main.c:291      STXI [RP3+5],R0
.org 0x646B
    LDI16 RP0,0x0000 ; main.c:293      LDI16 RP0,0x0000
.org 0x646F
    LDI R1,0x00 ; main.c:294      LDI R1,0
.org 0x6472
    ST [0x8149],R0 ; main.c:295      ST [c_6D6F6465+0],R0
.org 0x6476
    LD16 RP0,[0x814F] ; main.c:296      LD16 RP0,[c_7469636B]
.org 0x647A
    MOV16 RP2,RP0 ; main.c:297      MOV16 RP2,RP0
.org 0x647C
    INC16 RP0 ; main.c:298      INC16 RP0
.org 0x647E
    ST16 [0x814F],RP0 ; main.c:299      ST16 [c_7469636B+0],RP0
.org 0x6482
    MOV16 RP0,RP2 ; main.c:300      MOV16 RP0,RP2
.org 0x6484
    PUSH16 RP0 ; main.c:301      PUSH16 RP0
.org 0x6486
    CALL 0x4FBD ; main.c:302      CALL c_67726170686963735F7469746C65
.org 0x6489
    ADJSP +2 ; main.c:303      ADJSP +2
.org 0x648B
    JR +109 ; main.c:305      JR L_50
.org 0x648D
    CALL 0x107C ; main.c:308      CALL c_67616D655F636C6F636B
.org 0x6490
    LDI R1,0x00 ; main.c:309      LDI R1,0
.org 0x6493
    STXI [RP3+6],R0 ; main.c:310      STXI [RP3+6],R0
.org 0x6496
    LDXI R0,[RP3+6] ; main.c:311      LDXI R0,[RP3+6]
.org 0x6499
    LDI R1,0x00 ; main.c:312      LDI R1,0
.org 0x649C
    LDXI R2,[RP3+5] ; main.c:313      LDXI R2,[RP3+5]
.org 0x649F
    LDI R3,0x00 ; main.c:314      LDI R3,0
.org 0x64A2
    CMP16 RP0,RP1 ; main.c:315      CMP16 RP0,RP1
.org 0x64A4
    BNE +2 ; main.c:316      BNE L_52
.org 0x64A6
    JR +82 ; main.c:318      JR L_48
.org 0x64A8
    LDXI R0,[RP3+6] ; main.c:320      LDXI R0,[RP3+6]
.org 0x64AB
    LDI R1,0x00 ; main.c:321      LDI R1,0
.org 0x64AE
    LDI R1,0x00 ; main.c:322      LDI R1,0
.org 0x64B1
    STXI [RP3+5],R0 ; main.c:323      STXI [RP3+5],R0
.org 0x64B4
    CALL 0x6248 ; main.c:325      CALL c_67616D655F696E707574
.org 0x64B7
    STXI16 [RP3+0],RP0 ; main.c:326      STXI16 [RP3+0],RP0
.org 0x64BA
    LD R0,[0x8149] ; main.c:328      LD R0,[c_6D6F6465]
.org 0x64BE
    LDI R1,0x00 ; main.c:329      LDI R1,0
.org 0x64C1
    LDI16 RP1,0x0003 ; main.c:330      LDI16 RP1,0x0003
.org 0x64C5
    CMP16 RP0,RP1 ; main.c:331      CMP16 RP0,RP1
.org 0x64C7
    BNE +2 ; main.c:332      BNE L_54
.org 0x64C9
    JR +61 ; main.c:334      JR L_49
.org 0x64CB
    LDXI16 RP0,[RP3+0] ; main.c:337      LDXI16 RP0,[RP3+0]
.org 0x64CE
    LDI R0,0x00 ; main.c:338      LDI R0,0
.org 0x64D1
    ANDI R1,0x01 ; main.c:339      ANDI R1,1
.org 0x64D4
    OR R0,R1 ; main.c:340      OR R0,R1
.org 0x64D6
    BEQ +13 ; main.c:341      BEQ L_56
.org 0x64D8
    LDI16 RP0,0x0001 ; main.c:343      LDI16 RP0,0x0001
.org 0x64DC
    LDI R1,0x00 ; main.c:344      LDI R1,0
.org 0x64DF
    ST [0x8149],R0 ; main.c:345      ST [c_6D6F6465+0],R0
.org 0x64E3
    JR +35 ; main.c:346      JR L_49
.org 0x64E5
    LD16 RP0,[0x814F] ; main.c:350      LD16 RP0,[c_7469636B]
.org 0x64E9
    MOV16 RP2,RP0 ; main.c:351      MOV16 RP2,RP0
.org 0x64EB
    INC16 RP0 ; main.c:352      INC16 RP0
.org 0x64ED
    ST16 [0x814F],RP0 ; main.c:353      ST16 [c_7469636B+0],RP0
.org 0x64F1
    MOV16 RP0,RP2 ; main.c:354      MOV16 RP0,RP2
.org 0x64F3
    PUSH16 RP0 ; main.c:355      PUSH16 RP0
.org 0x64F5
    CALL 0x4FBD ; main.c:356      CALL c_67726170686963735F7469746C65
.org 0x64F8
    ADJSP +2 ; main.c:357      ADJSP +2
.org 0x64FA
    LD R0,[0x8149] ; main.c:362      LD R0,[c_6D6F6465]
.org 0x64FE
    LDI R1,0x00 ; main.c:363      LDI R1,0
.org 0x6501
    OR R0,R1 ; main.c:364      OR R0,R1
.org 0x6503
    BNE +3 ; main.c:365      BNE +3
.org 0x6505
    JMP 0x648D ; main.c:366      JMP L_47
.org 0x6508
    LD R0,[0x8149] ; main.c:370      LD R0,[c_6D6F6465]
.org 0x650C
    LDI R1,0x00 ; main.c:371      LDI R1,0
.org 0x650F
    LDI16 RP1,0x0003 ; main.c:372      LDI16 RP1,0x0003
.org 0x6513
    CMP16 RP0,RP1 ; main.c:373      CMP16 RP0,RP1
.org 0x6515
    BEQ +9 ; main.c:374      BEQ L_59
.org 0x6517
    CALL 0x1100 ; main.c:376      CALL c_6D757369635F73687574646F776E
.org 0x651A
    CALL 0x4608 ; main.c:377      CALL c_67726170686963735F696E6974
.org 0x651D
    CALL 0x6B11 ; main.c:378      CALL c_67616D655F6E6577
.org 0x6520
    CALL 0x107C ; main.c:382      CALL c_67616D655F636C6F636B
.org 0x6523
    LDI R1,0x00 ; main.c:383      LDI R1,0
.org 0x6526
    STXI [RP3+5],R0 ; main.c:384      STXI [RP3+5],R0
.org 0x6529
    JMP 0x6A02 ; main.c:386      JMP L_66
.org 0x652C
    CALL 0x107C ; main.c:389      CALL c_67616D655F636C6F636B
.org 0x652F
    LDI R1,0x00 ; main.c:390      LDI R1,0
.org 0x6532
    STXI [RP3+6],R0 ; main.c:391      STXI [RP3+6],R0
.org 0x6535
    LDXI R0,[RP3+6] ; main.c:392      LDXI R0,[RP3+6]
.org 0x6538
    LDI R1,0x00 ; main.c:393      LDI R1,0
.org 0x653B
    LDXI R2,[RP3+5] ; main.c:394      LDXI R2,[RP3+5]
.org 0x653E
    LDI R3,0x00 ; main.c:395      LDI R3,0
.org 0x6541
    SUB16 RP0,RP1 ; main.c:396      SUB16 RP0,RP1
.org 0x6543
    LDI R1,0x00 ; main.c:397      LDI R1,0
.org 0x6546
    LDI R1,0x00 ; main.c:398      LDI R1,0
.org 0x6549
    STXI [RP3+7],R0 ; main.c:399      STXI [RP3+7],R0
.org 0x654C
    LDXI R0,[RP3+7] ; main.c:400      LDXI R0,[RP3+7]
.org 0x654F
    LDI R1,0x00 ; main.c:401      LDI R1,0
.org 0x6552
    OR R0,R1 ; main.c:402      OR R0,R1
.org 0x6554
    LDI16 RP0,0x0000 ; main.c:403      LDI16 RP0,0
.org 0x6558
    BNE +2 ; main.c:404      BNE +2
.org 0x655A
    INC16 RP0 ; main.c:405      INC16 RP0
.org 0x655C
    OR R0,R1 ; main.c:406      OR R0,R1
.org 0x655E
    BEQ +3 ; main.c:407      BEQ L_68
.org 0x6560
    JMP 0x6A02 ; main.c:409      JMP L_64
.org 0x6563
    LDXI R0,[RP3+6] ; main.c:412      LDXI R0,[RP3+6]
.org 0x6566
    LDI R1,0x00 ; main.c:413      LDI R1,0
.org 0x6569
    LDI R1,0x00 ; main.c:414      LDI R1,0
.org 0x656C
    STXI [RP3+5],R0 ; main.c:415      STXI [RP3+5],R0
.org 0x656F
    LDXI R0,[RP3+7] ; main.c:416      LDXI R0,[RP3+7]
.org 0x6572
    LDI R1,0x00 ; main.c:417      LDI R1,0
.org 0x6575
    LDI16 RP1,0x0003 ; main.c:418      LDI16 RP1,0x0003
.org 0x6579
    CMP16 RP0,RP1 ; main.c:419      CMP16 RP0,RP1
.org 0x657B
    BLE +10 ; main.c:420      BLE L_70
.org 0x657D
    LDI16 RP0,0x0003 ; main.c:422      LDI16 RP0,0x0003
.org 0x6581
    LDI R1,0x00 ; main.c:423      LDI R1,0
.org 0x6584
    STXI [RP3+7],R0 ; main.c:424      STXI [RP3+7],R0
.org 0x6587
    CALL 0x6248 ; main.c:427      CALL c_67616D655F696E707574
.org 0x658A
    STXI16 [RP3+0],RP0 ; main.c:428      STXI16 [RP3+0],RP0
.org 0x658D
    LD R0,[0x8149] ; main.c:429      LD R0,[c_6D6F6465]
.org 0x6591
    LDI R1,0x00 ; main.c:430      LDI R1,0
.org 0x6594
    LDI16 RP1,0x0003 ; main.c:431      LDI16 RP1,0x0003
.org 0x6598
    CMP16 RP0,RP1 ; main.c:432      CMP16 RP0,RP1
.org 0x659A
    BNE +3 ; main.c:433      BNE L_72
.org 0x659C
    JMP 0x6A14 ; main.c:435      JMP L_65
.org 0x659F
    JMP 0x698F ; main.c:438      JMP L_78
.org 0x65A2
    LD R0,[0x8149] ; main.c:441      LD R0,[c_6D6F6465]
.org 0x65A6
    LDI R1,0x00 ; main.c:442      LDI R1,0
.org 0x65A9
    LDI16 RP1,0x0005 ; main.c:443      LDI16 RP1,0x0005
.org 0x65AD
    CMP16 RP0,RP1 ; main.c:444      CMP16 RP0,RP1
.org 0x65AF
    BEQ +3 ; main.c:445      BEQ +3
.org 0x65B1
    JMP 0x662C ; main.c:446      JMP L_80
.org 0x65B4
    LDXI R0,[RP3+2] ; main.c:448      LDXI R0,[RP3+2]
.org 0x65B7
    LDI R1,0x00 ; main.c:449      LDI R1,0
.org 0x65BA
    OR R0,R1 ; main.c:450      OR R0,R1
.org 0x65BC
    LDI16 RP0,0x0000 ; main.c:451      LDI16 RP0,0
.org 0x65C0
    BNE +2 ; main.c:452      BNE +2
.org 0x65C2
    INC16 RP0 ; main.c:453      INC16 RP0
.org 0x65C4
    OR R0,R1 ; main.c:454      OR R0,R1
.org 0x65C6
    BEQ +33 ; main.c:455      BEQ L_83
.org 0x65C8
    CALL 0x478F ; main.c:457      CALL c_67726170686963735F6672616D65
.org 0x65CB
    CALL 0x4D1F ; main.c:458      CALL c_67726170686963735F737461747573
.org 0x65CE
    LDI16 RP0,0x6A8B ; main.c:459      LDI16 RP0,str_0
.org 0x65D2
    PUSH16 RP0 ; main.c:460      PUSH16 RP0
.org 0x65D4
    LDI16 RP0,0x6A94 ; main.c:461      LDI16 RP0,str_1
.org 0x65D8
    PUSH16 RP0 ; main.c:462      PUSH16 RP0
.org 0x65DA
    CALL 0x4F69 ; main.c:463      CALL c_67726170686963735F6D657373616765
.org 0x65DD
    ADJSP +4 ; main.c:464      ADJSP +4
.org 0x65DF
    LDI16 RP0,0x0001 ; main.c:465      LDI16 RP0,0x0001
.org 0x65E3
    LDI R1,0x00 ; main.c:466      LDI R1,0
.org 0x65E6
    STXI [RP3+2],R0 ; main.c:467      STXI [RP3+2],R0
.org 0x65E9
    LDXI16 RP0,[RP3+0] ; main.c:471      LDXI16 RP0,[RP3+0]
.org 0x65EC
    LDI R0,0x00 ; main.c:472      LDI R0,0
.org 0x65EF
    ANDI R1,0x01 ; main.c:473      ANDI R1,1
.org 0x65F2
    OR R0,R1 ; main.c:474      OR R0,R1
.org 0x65F4
    BEQ +51 ; main.c:475      BEQ L_86
.org 0x65F6
    CALL 0x0F91 ; main.c:477      CALL c_61686E385F746578745F7265736574
.org 0x65F9
    CALL 0x4608 ; main.c:478      CALL c_67726170686963735F696E6974
.org 0x65FC
    CALL 0x6B11 ; main.c:479      CALL c_67616D655F6E6577
.org 0x65FF
    LDI16 RP0,0x0000 ; main.c:480      LDI16 RP0,0x0000
.org 0x6603
    LDI R1,0x00 ; main.c:481      LDI R1,0
.org 0x6606
    STXI [RP3+2],R0 ; main.c:482      STXI [RP3+2],R0
.org 0x6609
    LDI16 RP0,0x0000 ; main.c:483      LDI16 RP0,0x0000
.org 0x660D
    LDI R1,0x00 ; main.c:484      LDI R1,0
.org 0x6610
    STXI [RP3+3],R0 ; main.c:485      STXI [RP3+3],R0
.org 0x6613
    LDI16 RP0,0x0000 ; main.c:486      LDI16 RP0,0x0000
.org 0x6617
    LDI R1,0x00 ; main.c:487      LDI R1,0
.org 0x661A
    STXI [RP3+4],R0 ; main.c:488      STXI [RP3+4],R0
.org 0x661D
    CALL 0x107C ; main.c:489      CALL c_67616D655F636C6F636B
.org 0x6620
    LDI R1,0x00 ; main.c:490      LDI R1,0
.org 0x6623
    STXI [RP3+5],R0 ; main.c:491      STXI [RP3+5],R0
.org 0x6626
    JMP 0x69A8 ; main.c:492      JMP L_77
.org 0x6629
    JMP 0x698F ; main.c:496      JMP L_81
.org 0x662C
    LD R0,[0x8149] ; main.c:499      LD R0,[c_6D6F6465]
.org 0x6630
    LDI R1,0x00 ; main.c:500      LDI R1,0
.org 0x6633
    LDI16 RP1,0x0006 ; main.c:501      LDI16 RP1,0x0006
.org 0x6637
    CMP16 RP0,RP1 ; main.c:502      CMP16 RP0,RP1
.org 0x6639
    BEQ +3 ; main.c:503      BEQ +3
.org 0x663B
    JMP 0x6737 ; main.c:504      JMP L_89
.org 0x663E
    CALL 0x245E ; main.c:506      CALL c_656666656374735F73746570
.org 0x6641
    LD R0,[0x8151] ; main.c:507      LD R0,[c_7472616E736974696F6E]
.org 0x6645
    LDI R1,0x00 ; main.c:508      LDI R1,0
.org 0x6648
    OR R0,R1 ; main.c:509      OR R0,R1
.org 0x664A
    BNE +3 ; main.c:510      BNE +3
.org 0x664C
    JMP 0x66CB ; main.c:511      JMP L_92
.org 0x664F
    LD R0,[0x8151] ; main.c:512      LD R0,[c_7472616E736974696F6E]
.org 0x6653
    LDI R1,0x00 ; main.c:513      LDI R1,0
.org 0x6656
    MOV16 RP2,RP0 ; main.c:514      MOV16 RP2,RP0
.org 0x6658
    DEC16 RP0 ; main.c:515      DEC16 RP0
.org 0x665A
    LDI R1,0x00 ; main.c:516      LDI R1,0
.org 0x665D
    ST [0x8151],R0 ; main.c:517      ST [c_7472616E736974696F6E+0],R0
.org 0x6661
    MOV16 RP0,RP2 ; main.c:518      MOV16 RP0,RP2
.org 0x6663
    LD R0,[0x8151] ; main.c:520      LD R0,[c_7472616E736974696F6E]
.org 0x6667
    LDI R1,0x00 ; main.c:521      LDI R1,0
.org 0x666A
    LDI16 RP1,0x000A ; main.c:522      LDI16 RP1,0x000A
.org 0x666E
    CALL 0x6A2E ; main.c:523      CALL __sdiv
.org 0x6671
    MOV16 RP0,RP2 ; main.c:524      MOV16 RP0,RP2
.org 0x6673
    OR R0,R1 ; main.c:525      OR R0,R1
.org 0x6675
    BNE +82 ; main.c:526      BNE L_95
.org 0x6677
    LD16 RP0,[0x802D] ; main.c:528      LD16 RP0,[c_626F73735F78]
.org 0x667B
    PUSH16 RP0 ; main.c:529      PUSH16 RP0
.org 0x667D
    LD R0,[0x8151] ; main.c:530      LD R0,[c_7472616E736974696F6E]
.org 0x6681
    LDI R1,0x00 ; main.c:531      LDI R1,0
.org 0x6684
    ANDI R0,0x10 ; main.c:532      ANDI R0,16
.org 0x6687
    LDI R1,0x00 ; main.c:533      LDI R1,0
.org 0x668A
    MOV16 RP1,RP0 ; main.c:534      MOV16 RP1,RP0
.org 0x668C
    POP16 RP0 ; main.c:535      POP16 RP0
.org 0x668E
    ADD16 RP0,RP1 ; main.c:536      ADD16 RP0,RP1
.org 0x6690
    PUSH16 RP0 ; main.c:537      PUSH16 RP0
.org 0x6692
    LD16 RP0,[0x802F] ; main.c:538      LD16 RP0,[c_626F73735F79]
.org 0x6696
    PUSH16 RP0 ; main.c:539      PUSH16 RP0
.org 0x6698
    LD R0,[0x8151] ; main.c:540      LD R0,[c_7472616E736974696F6E]
.org 0x669C
    LDI R1,0x00 ; main.c:541      LDI R1,0
.org 0x669F
    ANDI R0,0x08 ; main.c:542      ANDI R0,8
.org 0x66A2
    LDI R1,0x00 ; main.c:543      LDI R1,0
.org 0x66A5
    MOV16 RP1,RP0 ; main.c:544      MOV16 RP1,RP0
.org 0x66A7
    POP16 RP0 ; main.c:545      POP16 RP0
.org 0x66A9
    ADD16 RP0,RP1 ; main.c:546      ADD16 RP0,RP1
.org 0x66AB
    PUSH16 RP0 ; main.c:547      PUSH16 RP0
.org 0x66AD
    LDI16 RP0,0x0001 ; main.c:548      LDI16 RP0,0x0001
.org 0x66B1
    LDI R1,0x00 ; main.c:549      LDI R1,0
.org 0x66B4
    PUSH16 RP0 ; main.c:550      PUSH16 RP0
.org 0x66B6
    CALL 0x238E ; main.c:551      CALL c_656666656374735F737061776E
.org 0x66B9
    ADJSP +6 ; main.c:552      ADJSP +6
.org 0x66BB
    LDI16 RP0,0x000B ; main.c:553      LDI16 RP0,0x000B
.org 0x66BF
    LDI R1,0x00 ; main.c:554      LDI R1,0
.org 0x66C2
    PUSH16 RP0 ; main.c:555      PUSH16 RP0
.org 0x66C4
    CALL 0x116C ; main.c:556      CALL c_6D757369635F736678
.org 0x66C7
    ADJSP +2 ; main.c:557      ADJSP +2
.org 0x66C9
    JR +105 ; main.c:561      JR L_93
.org 0x66CB
    LD R0,[0x8146] ; main.c:564      LD R0,[c_6C6576656C]
.org 0x66CF
    LDI R1,0x00 ; main.c:565      LDI R1,0
.org 0x66D2
    LDI16 RP1,0x0019 ; main.c:566      LDI16 RP1,0x0019
.org 0x66D6
    CMP16 RP0,RP1 ; main.c:567      CMP16 RP0,RP1
.org 0x66D8
    BGE +36 ; main.c:568      BGE L_98
.org 0x66DA
    LDI16 RP0,0x0004 ; main.c:570      LDI16 RP0,0x0004
.org 0x66DE
    LDI R1,0x00 ; main.c:571      LDI R1,0
.org 0x66E1
    ST [0x8149],R0 ; main.c:572      ST [c_6D6F6465+0],R0
.org 0x66E5
    LDI16 RP0,0x001E ; main.c:573      LDI16 RP0,0x001E
.org 0x66E9
    LDI R1,0x00 ; main.c:574      LDI R1,0
.org 0x66EC
    ST [0x8151],R0 ; main.c:575      ST [c_7472616E736974696F6E+0],R0
.org 0x66F0
    CALL 0x107C ; main.c:576      CALL c_67616D655F636C6F636B
.org 0x66F3
    LDI R1,0x00 ; main.c:577      LDI R1,0
.org 0x66F6
    STXI [RP3+5],R0 ; main.c:578      STXI [RP3+5],R0
.org 0x66F9
    JMP 0x69A8 ; main.c:579      JMP L_77
.org 0x66FC
    JR +54 ; main.c:581      JR L_99
.org 0x66FE
    LDI16 RP0,0x0005 ; main.c:584      LDI16 RP0,0x0005
.org 0x6702
    LDI R1,0x00 ; main.c:585      LDI R1,0
.org 0x6705
    ST [0x8149],R0 ; main.c:586      ST [c_6D6F6465+0],R0
.org 0x6709
    LDI16 RP0,0x0000 ; main.c:587      LDI16 RP0,0x0000
.org 0x670D
    LDI R1,0x00 ; main.c:588      LDI R1,0
.org 0x6710
    STXI [RP3+2],R0 ; main.c:589      STXI [RP3+2],R0
.org 0x6713
    CALL 0x478F ; main.c:590      CALL c_67726170686963735F6672616D65
.org 0x6716
    CALL 0x4D1F ; main.c:591      CALL c_67726170686963735F737461747573
.org 0x6719
    LDI16 RP0,0x6AAA ; main.c:592      LDI16 RP0,str_2
.org 0x671D
    PUSH16 RP0 ; main.c:593      PUSH16 RP0
.org 0x671F
    LDI16 RP0,0x6AB3 ; main.c:594      LDI16 RP0,str_3
.org 0x6723
    PUSH16 RP0 ; main.c:595      PUSH16 RP0
.org 0x6725
    CALL 0x4F69 ; main.c:596      CALL c_67726170686963735F6D657373616765
.org 0x6728
    ADJSP +4 ; main.c:597      ADJSP +4
.org 0x672A
    LDI16 RP0,0x0001 ; main.c:598      LDI16 RP0,0x0001
.org 0x672E
    LDI R1,0x00 ; main.c:599      LDI R1,0
.org 0x6731
    STXI [RP3+2],R0 ; main.c:600      STXI [RP3+2],R0
.org 0x6734
    JMP 0x698F ; main.c:605      JMP L_90
.org 0x6737
    LD R0,[0x8149] ; main.c:608      LD R0,[c_6D6F6465]
.org 0x673B
    LDI R1,0x00 ; main.c:609      LDI R1,0
.org 0x673E
    LDI16 RP1,0x0002 ; main.c:610      LDI16 RP1,0x0002
.org 0x6742
    CMP16 RP0,RP1 ; main.c:611      CMP16 RP0,RP1
.org 0x6744
    BEQ +3 ; main.c:612      BEQ +3
.org 0x6746
    JMP 0x6854 ; main.c:613      JMP L_102
.org 0x6749
    LDXI R0,[RP3+3] ; main.c:615      LDXI R0,[RP3+3]
.org 0x674C
    LDI R1,0x00 ; main.c:616      LDI R1,0
.org 0x674F
    LDI16 RP1,0x001E ; main.c:617      LDI16 RP1,0x001E
.org 0x6753
    CMP16 RP0,RP1 ; main.c:618      CMP16 RP0,RP1
.org 0x6755
    BGE +107 ; main.c:619      BGE L_105
.org 0x6757
    CALL 0x245E ; main.c:621      CALL c_656666656374735F73746570
.org 0x675A
    LDXI R0,[RP3+3] ; main.c:623      LDXI R0,[RP3+3]
.org 0x675D
    LDI R1,0x00 ; main.c:624      LDI R1,0
.org 0x6760
    LDI16 RP1,0x0008 ; main.c:625      LDI16 RP1,0x0008
.org 0x6764
    CMP16 RP0,RP1 ; main.c:626      CMP16 RP0,RP1
.org 0x6766
    BNE +14 ; main.c:627      BNE L_108
.org 0x6768
    LDI16 RP0,0x0008 ; main.c:629      LDI16 RP0,0x0008
.org 0x676C
    LDI R1,0x00 ; main.c:630      LDI R1,0
.org 0x676F
    PUSH16 RP0 ; main.c:631      PUSH16 RP0
.org 0x6771
    CALL 0x116C ; main.c:632      CALL c_6D757369635F736678
.org 0x6774
    ADJSP +2 ; main.c:633      ADJSP +2
.org 0x6776
    LDXI R0,[RP3+3] ; main.c:635      LDXI R0,[RP3+3]
.org 0x6779
    LDI R1,0x00 ; main.c:636      LDI R1,0
.org 0x677C
    LDI16 RP1,0x0010 ; main.c:637      LDI16 RP1,0x0010
.org 0x6780
    CMP16 RP0,RP1 ; main.c:638      CMP16 RP0,RP1
.org 0x6782
    BNE +14 ; main.c:639      BNE L_110
.org 0x6784
    LDI16 RP0,0x0009 ; main.c:641      LDI16 RP0,0x0009
.org 0x6788
    LDI R1,0x00 ; main.c:642      LDI R1,0
.org 0x678B
    PUSH16 RP0 ; main.c:643      PUSH16 RP0
.org 0x678D
    CALL 0x116C ; main.c:644      CALL c_6D757369635F736678
.org 0x6790
    ADJSP +2 ; main.c:645      ADJSP +2
.org 0x6792
    LDXI R0,[RP3+3] ; main.c:647      LDXI R0,[RP3+3]
.org 0x6795
    LDI R1,0x00 ; main.c:648      LDI R1,0
.org 0x6798
    LDI16 RP1,0x0018 ; main.c:649      LDI16 RP1,0x0018
.org 0x679C
    CMP16 RP0,RP1 ; main.c:650      CMP16 RP0,RP1
.org 0x679E
    BNE +14 ; main.c:651      BNE L_112
.org 0x67A0
    LDI16 RP0,0x000A ; main.c:653      LDI16 RP0,0x000A
.org 0x67A4
    LDI R1,0x00 ; main.c:654      LDI R1,0
.org 0x67A7
    PUSH16 RP0 ; main.c:655      PUSH16 RP0
.org 0x67A9
    CALL 0x116C ; main.c:656      CALL c_6D757369635F736678
.org 0x67AC
    ADJSP +2 ; main.c:657      ADJSP +2
.org 0x67AE
    LDXI R0,[RP3+3] ; main.c:659      LDXI R0,[RP3+3]
.org 0x67B1
    LDI R1,0x00 ; main.c:660      LDI R1,0
.org 0x67B4
    MOV16 RP2,RP0 ; main.c:661      MOV16 RP2,RP0
.org 0x67B6
    INC16 RP0 ; main.c:662      INC16 RP0
.org 0x67B8
    LDI R1,0x00 ; main.c:663      LDI R1,0
.org 0x67BB
    STXI [RP3+3],R0 ; main.c:664      STXI [RP3+3],R0
.org 0x67BE
    MOV16 RP0,RP2 ; main.c:665      MOV16 RP0,RP2
.org 0x67C0
    JR +53 ; main.c:667      JR L_106
.org 0x67C2
    LDXI R0,[RP3+2] ; main.c:670      LDXI R0,[RP3+2]
.org 0x67C5
    LDI R1,0x00 ; main.c:671      LDI R1,0
.org 0x67C8
    OR R0,R1 ; main.c:672      OR R0,R1
.org 0x67CA
    LDI16 RP0,0x0000 ; main.c:673      LDI16 RP0,0
.org 0x67CE
    BNE +2 ; main.c:674      BNE +2
.org 0x67D0
    INC16 RP0 ; main.c:675      INC16 RP0
.org 0x67D2
    OR R0,R1 ; main.c:676      OR R0,R1
.org 0x67D4
    BEQ +33 ; main.c:677      BEQ L_114
.org 0x67D6
    CALL 0x478F ; main.c:679      CALL c_67726170686963735F6672616D65
.org 0x67D9
    CALL 0x4D1F ; main.c:680      CALL c_67726170686963735F737461747573
.org 0x67DC
    LDI16 RP0,0x6AC9 ; main.c:681      LDI16 RP0,str_4
.org 0x67E0
    PUSH16 RP0 ; main.c:682      PUSH16 RP0
.org 0x67E2
    LDI16 RP0,0x6AD3 ; main.c:683      LDI16 RP0,str_5
.org 0x67E6
    PUSH16 RP0 ; main.c:684      PUSH16 RP0
.org 0x67E8
    CALL 0x4F69 ; main.c:685      CALL c_67726170686963735F6D657373616765
.org 0x67EB
    ADJSP +4 ; main.c:686      ADJSP +4
.org 0x67ED
    LDI16 RP0,0x0001 ; main.c:687      LDI16 RP0,0x0001
.org 0x67F1
    LDI R1,0x00 ; main.c:688      LDI R1,0
.org 0x67F4
    STXI [RP3+2],R0 ; main.c:689      STXI [RP3+2],R0
.org 0x67F7
    LDXI R0,[RP3+2] ; main.c:694      LDXI R0,[RP3+2]
.org 0x67FA
    LDI R1,0x00 ; main.c:695      LDI R1,0
.org 0x67FD
    OR R0,R1 ; main.c:696      OR R0,R1
.org 0x67FF
    BEQ +21 ; main.c:697      BEQ L_119
.org 0x6801
    LDXI16 RP0,[RP3+0] ; main.c:699      LDXI16 RP0,[RP3+0]
.org 0x6804
    LDI R0,0x00 ; main.c:700      LDI R0,0
.org 0x6807
    ANDI R1,0x01 ; main.c:701      ANDI R1,1
.org 0x680A
    OR R0,R1 ; main.c:702      OR R0,R1
.org 0x680C
    LDI16 RP0,0x0000 ; main.c:703      LDI16 RP0,0
.org 0x6810
    BEQ +2 ; main.c:704      BEQ +2
.org 0x6812
    INC16 RP0 ; main.c:705      INC16 RP0
.org 0x6814
    JR +4 ; main.c:706      JR L_120
.org 0x6816
    LDI16 RP0,0x0000 ; main.c:708      LDI16 RP0,0
.org 0x681A
    OR R0,R1 ; main.c:710      OR R0,R1
.org 0x681C
    BEQ +51 ; main.c:711      BEQ L_117
.org 0x681E
    CALL 0x0F91 ; main.c:713      CALL c_61686E385F746578745F7265736574
.org 0x6821
    CALL 0x4608 ; main.c:714      CALL c_67726170686963735F696E6974
.org 0x6824
    CALL 0x6B11 ; main.c:715      CALL c_67616D655F6E6577
.org 0x6827
    LDI16 RP0,0x0000 ; main.c:716      LDI16 RP0,0x0000
.org 0x682B
    LDI R1,0x00 ; main.c:717      LDI R1,0
.org 0x682E
    STXI [RP3+2],R0 ; main.c:718      STXI [RP3+2],R0
.org 0x6831
    LDI16 RP0,0x0000 ; main.c:719      LDI16 RP0,0x0000
.org 0x6835
    LDI R1,0x00 ; main.c:720      LDI R1,0
.org 0x6838
    STXI [RP3+3],R0 ; main.c:721      STXI [RP3+3],R0
.org 0x683B
    LDI16 RP0,0x0000 ; main.c:722      LDI16 RP0,0x0000
.org 0x683F
    LDI R1,0x00 ; main.c:723      LDI R1,0
.org 0x6842
    STXI [RP3+4],R0 ; main.c:724      STXI [RP3+4],R0
.org 0x6845
    CALL 0x107C ; main.c:725      CALL c_67616D655F636C6F636B
.org 0x6848
    LDI R1,0x00 ; main.c:726      LDI R1,0
.org 0x684B
    STXI [RP3+5],R0 ; main.c:727      STXI [RP3+5],R0
.org 0x684E
    JMP 0x69A8 ; main.c:728      JMP L_77
.org 0x6851
    JMP 0x698F ; main.c:732      JMP L_103
.org 0x6854
    LD R0,[0x8149] ; main.c:735      LD R0,[c_6D6F6465]
.org 0x6858
    LDI R1,0x00 ; main.c:736      LDI R1,0
.org 0x685B
    LDI16 RP1,0x0004 ; main.c:737      LDI16 RP1,0x0004
.org 0x685F
    CMP16 RP0,RP1 ; main.c:738      CMP16 RP0,RP1
.org 0x6861
    BEQ +3 ; main.c:739      BEQ +3
.org 0x6863
    JMP 0x68F5 ; main.c:740      JMP L_122
.org 0x6866
    CALL 0x245E ; main.c:742      CALL c_656666656374735F73746570
.org 0x6869
    LD R0,[0x8151] ; main.c:743      LD R0,[c_7472616E736974696F6E]
.org 0x686D
    LDI R1,0x00 ; main.c:744      LDI R1,0
.org 0x6870
    OR R0,R1 ; main.c:745      OR R0,R1
.org 0x6872
    BEQ +20 ; main.c:746      BEQ L_125
.org 0x6874
    LD R0,[0x8151] ; main.c:748      LD R0,[c_7472616E736974696F6E]
.org 0x6878
    LDI R1,0x00 ; main.c:749      LDI R1,0
.org 0x687B
    MOV16 RP2,RP0 ; main.c:750      MOV16 RP2,RP0
.org 0x687D
    DEC16 RP0 ; main.c:751      DEC16 RP0
.org 0x687F
    LDI R1,0x00 ; main.c:752      LDI R1,0
.org 0x6882
    ST [0x8151],R0 ; main.c:753      ST [c_7472616E736974696F6E+0],R0
.org 0x6886
    MOV16 RP0,RP2 ; main.c:754      MOV16 RP0,RP2
.org 0x6888
    LD R0,[0x8151] ; main.c:757      LD R0,[c_7472616E736974696F6E]
.org 0x688C
    LDI R1,0x00 ; main.c:758      LDI R1,0
.org 0x688F
    OR R0,R1 ; main.c:759      OR R0,R1
.org 0x6891
    LDI16 RP0,0x0000 ; main.c:760      LDI16 RP0,0
.org 0x6895
    BNE +2 ; main.c:761      BNE +2
.org 0x6897
    INC16 RP0 ; main.c:762      INC16 RP0
.org 0x6899
    OR R0,R1 ; main.c:763      OR R0,R1
.org 0x689B
    BEQ +85 ; main.c:764      BEQ L_127
.org 0x689D
    LD R0,[0x8146] ; main.c:766      LD R0,[c_6C6576656C]
.org 0x68A1
    LDI R1,0x00 ; main.c:767      LDI R1,0
.org 0x68A4
    LDI16 RP1,0x0063 ; main.c:768      LDI16 RP1,0x0063
.org 0x68A8
    CMP16 RP0,RP1 ; main.c:769      CMP16 RP0,RP1
.org 0x68AA
    BGE +20 ; main.c:770      BGE L_130
.org 0x68AC
    LD R0,[0x8146] ; main.c:772      LD R0,[c_6C6576656C]
.org 0x68B0
    LDI R1,0x00 ; main.c:773      LDI R1,0
.org 0x68B3
    MOV16 RP2,RP0 ; main.c:774      MOV16 RP2,RP0
.org 0x68B5
    INC16 RP0 ; main.c:775      INC16 RP0
.org 0x68B7
    LDI R1,0x00 ; main.c:776      LDI R1,0
.org 0x68BA
    ST [0x8146],R0 ; main.c:777      ST [c_6C6576656C+0],R0
.org 0x68BE
    MOV16 RP0,RP2 ; main.c:778      MOV16 RP0,RP2
.org 0x68C0
    CALL 0x6B1B ; main.c:780      CALL c_67616D655F6C6576656C
.org 0x68C3
    LDI16 RP0,0x0001 ; main.c:781      LDI16 RP0,0x0001
.org 0x68C7
    LDI R1,0x00 ; main.c:782      LDI R1,0
.org 0x68CA
    ST [0x8149],R0 ; main.c:783      ST [c_6D6F6465+0],R0
.org 0x68CE
    LDI16 RP0,0x0005 ; main.c:784      LDI16 RP0,0x0005
.org 0x68D2
    LDI R1,0x00 ; main.c:785      LDI R1,0
.org 0x68D5
    PUSH16 RP0 ; main.c:786      PUSH16 RP0
.org 0x68D7
    CALL 0x116C ; main.c:787      CALL c_6D757369635F736678
.org 0x68DA
    ADJSP +2 ; main.c:788      ADJSP +2
.org 0x68DC
    LDI16 RP0,0x0001 ; main.c:789      LDI16 RP0,0x0001
.org 0x68E0
    LDI R1,0x00 ; main.c:790      LDI R1,0
.org 0x68E3
    STXI [RP3+4],R0 ; main.c:791      STXI [RP3+4],R0
.org 0x68E6
    CALL 0x107C ; main.c:792      CALL c_67616D655F636C6F636B
.org 0x68E9
    LDI R1,0x00 ; main.c:793      LDI R1,0
.org 0x68EC
    STXI [RP3+5],R0 ; main.c:794      STXI [RP3+5],R0
.org 0x68EF
    JMP 0x69A8 ; main.c:795      JMP L_77
.org 0x68F2
    JMP 0x698F ; main.c:799      JMP L_123
.org 0x68F5
    LDXI R0,[RP3+4] ; main.c:802      LDXI R0,[RP3+4]
.org 0x68F8
    LDI R1,0x00 ; main.c:803      LDI R1,0
.org 0x68FB
    OR R0,R1 ; main.c:804      OR R0,R1
.org 0x68FD
    BEQ +35 ; main.c:805      BEQ L_135
.org 0x68FF
    LD R0,[0x8151] ; main.c:807      LD R0,[c_7472616E736974696F6E]
.org 0x6903
    LDI R1,0x00 ; main.c:808      LDI R1,0
.org 0x6906
    LDI16 RP1,0x0041 ; main.c:809      LDI16 RP1,0x0041
.org 0x690A
    CMP16 RP0,RP1 ; main.c:810      CMP16 RP0,RP1
.org 0x690C
    LDI16 RP0,0x0001 ; main.c:811      LDI16 RP0,1
.org 0x6910
    BEQ +4 ; main.c:812      BEQ +4
.org 0x6912
    LDI16 RP0,0x0000 ; main.c:813      LDI16 RP0,0
.org 0x6916
    OR R0,R1 ; main.c:814      OR R0,R1
.org 0x6918
    LDI16 RP0,0x0000 ; main.c:815      LDI16 RP0,0
.org 0x691C
    BEQ +2 ; main.c:816      BEQ +2
.org 0x691E
    INC16 RP0 ; main.c:817      INC16 RP0
.org 0x6920
    JR +4 ; main.c:818      JR L_136
.org 0x6922
    LDI16 RP0,0x0000 ; main.c:820      LDI16 RP0,0
.org 0x6926
    OR R0,R1 ; main.c:822      OR R0,R1
.org 0x6928
    BEQ +14 ; main.c:823      BEQ L_133
.org 0x692A
    LDI16 RP0,0x0006 ; main.c:825      LDI16 RP0,0x0006
.org 0x692E
    LDI R1,0x00 ; main.c:826      LDI R1,0
.org 0x6931
    PUSH16 RP0 ; main.c:827      PUSH16 RP0
.org 0x6933
    CALL 0x116C ; main.c:828      CALL c_6D757369635F736678
.org 0x6936
    ADJSP +2 ; main.c:829      ADJSP +2
.org 0x6938
    LDXI R0,[RP3+4] ; main.c:832      LDXI R0,[RP3+4]
.org 0x693B
    LDI R1,0x00 ; main.c:833      LDI R1,0
.org 0x693E
    OR R0,R1 ; main.c:834      OR R0,R1
.org 0x6940
    BEQ +35 ; main.c:835      BEQ L_139
.org 0x6942
    LD R0,[0x8151] ; main.c:837      LD R0,[c_7472616E736974696F6E]
.org 0x6946
    LDI R1,0x00 ; main.c:838      LDI R1,0
.org 0x6949
    LDI16 RP1,0x0037 ; main.c:839      LDI16 RP1,0x0037
.org 0x694D
    CMP16 RP0,RP1 ; main.c:840      CMP16 RP0,RP1
.org 0x694F
    LDI16 RP0,0x0001 ; main.c:841      LDI16 RP0,1
.org 0x6953
    BEQ +4 ; main.c:842      BEQ +4
.org 0x6955
    LDI16 RP0,0x0000 ; main.c:843      LDI16 RP0,0
.org 0x6959
    OR R0,R1 ; main.c:844      OR R0,R1
.org 0x695B
    LDI16 RP0,0x0000 ; main.c:845      LDI16 RP0,0
.org 0x695F
    BEQ +2 ; main.c:846      BEQ +2
.org 0x6961
    INC16 RP0 ; main.c:847      INC16 RP0
.org 0x6963
    JR +4 ; main.c:848      JR L_140
.org 0x6965
    LDI16 RP0,0x0000 ; main.c:850      LDI16 RP0,0
.org 0x6969
    OR R0,R1 ; main.c:852      OR R0,R1
.org 0x696B
    BEQ +24 ; main.c:853      BEQ L_137
.org 0x696D
    LDI16 RP0,0x0007 ; main.c:855      LDI16 RP0,0x0007
.org 0x6971
    LDI R1,0x00 ; main.c:856      LDI R1,0
.org 0x6974
    PUSH16 RP0 ; main.c:857      PUSH16 RP0
.org 0x6976
    CALL 0x116C ; main.c:858      CALL c_6D757369635F736678
.org 0x6979
    ADJSP +2 ; main.c:859      ADJSP +2
.org 0x697B
    LDI16 RP0,0x0000 ; main.c:860      LDI16 RP0,0x0000
.org 0x697F
    LDI R1,0x00 ; main.c:861      LDI R1,0
.org 0x6982
    STXI [RP3+4],R0 ; main.c:862      STXI [RP3+4],R0
.org 0x6985
    LDXI16 RP0,[RP3+0] ; main.c:866      LDXI16 RP0,[RP3+0]
.org 0x6988
    PUSH16 RP0 ; main.c:867      PUSH16 RP0
.org 0x698A
    CALL 0x2A41 ; main.c:868      CALL c_67616D655F73746570
.org 0x698D
    ADJSP +2 ; main.c:869      ADJSP +2
.org 0x698F
    LDXI R0,[RP3+7] ; main.c:879      LDXI R0,[RP3+7]
.org 0x6992
    LDI R1,0x00 ; main.c:880      LDI R1,0
.org 0x6995
    MOV16 RP2,RP0 ; main.c:881      MOV16 RP2,RP0
.org 0x6997
    DEC16 RP0 ; main.c:882      DEC16 RP0
.org 0x6999
    LDI R1,0x00 ; main.c:883      LDI R1,0
.org 0x699C
    STXI [RP3+7],R0 ; main.c:884      STXI [RP3+7],R0
.org 0x699F
    MOV16 RP0,RP2 ; main.c:885      MOV16 RP0,RP2
.org 0x69A1
    OR R0,R1 ; main.c:886      OR R0,R1
.org 0x69A3
    BEQ +3 ; main.c:887      BEQ +3
.org 0x69A5
    JMP 0x65A2 ; main.c:888      JMP L_75
.org 0x69A8
    LDXI R0,[RP3+2] ; main.c:892      LDXI R0,[RP3+2]
.org 0x69AB
    LDI R1,0x00 ; main.c:893      LDI R1,0
.org 0x69AE
    OR R0,R1 ; main.c:894      OR R0,R1
.org 0x69B0
    LDI16 RP0,0x0000 ; main.c:895      LDI16 RP0,0
.org 0x69B4
    BNE +2 ; main.c:896      BNE +2
.org 0x69B6
    INC16 RP0 ; main.c:897      INC16 RP0
.org 0x69B8
    OR R0,R1 ; main.c:898      OR R0,R1
.org 0x69BA
    BEQ +70 ; main.c:899      BEQ L_142
.org 0x69BC
    CALL 0x478F ; main.c:901      CALL c_67726170686963735F6672616D65
.org 0x69BF
    CALL 0x4D1F ; main.c:902      CALL c_67726170686963735F737461747573
.org 0x69C2
    LD R0,[0x8149] ; main.c:903      LD R0,[c_6D6F6465]
.org 0x69C6
    LDI R1,0x00 ; main.c:904      LDI R1,0
.org 0x69C9
    LDI16 RP1,0x0001 ; main.c:905      LDI16 RP1,0x0001
.org 0x69CD
    CMP16 RP0,RP1 ; main.c:906      CMP16 RP0,RP1
.org 0x69CF
    BNE +35 ; main.c:907      BNE L_145
.org 0x69D1
    LD R0,[0x8151] ; main.c:909      LD R0,[c_7472616E736974696F6E]
.org 0x69D5
    LDI R1,0x00 ; main.c:910      LDI R1,0
.org 0x69D8
    LDI16 RP1,0x0000 ; main.c:911      LDI16 RP1,0x0000
.org 0x69DC
    CMP16 RP0,RP1 ; main.c:912      CMP16 RP0,RP1
.org 0x69DE
    LDI16 RP0,0x0001 ; main.c:913      LDI16 RP0,1
.org 0x69E2
    BNE +4 ; main.c:914      BNE +4
.org 0x69E4
    LDI16 RP0,0x0000 ; main.c:915      LDI16 RP0,0
.org 0x69E8
    OR R0,R1 ; main.c:916      OR R0,R1
.org 0x69EA
    LDI16 RP0,0x0000 ; main.c:917      LDI16 RP0,0
.org 0x69EE
    BEQ +2 ; main.c:918      BEQ +2
.org 0x69F0
    INC16 RP0 ; main.c:919      INC16 RP0
.org 0x69F2
    JR +4 ; main.c:920      JR L_146
.org 0x69F4
    LDI16 RP0,0x0000 ; main.c:922      LDI16 RP0,0
.org 0x69F8
    LDI R1,0x00 ; main.c:924      LDI R1,0
.org 0x69FB
    PUSH16 RP0 ; main.c:925      PUSH16 RP0
.org 0x69FD
    CALL 0x4739 ; main.c:926      CALL c_67726170686963735F6C6576656C5F62616E6E6572
.org 0x6A00
    ADJSP +2 ; main.c:927      ADJSP +2
.org 0x6A02
    LD R0,[0x8149] ; main.c:934      LD R0,[c_6D6F6465]
.org 0x6A06
    LDI R1,0x00 ; main.c:935      LDI R1,0
.org 0x6A09
    LDI16 RP1,0x0003 ; main.c:936      LDI16 RP1,0x0003
.org 0x6A0D
    CMP16 RP0,RP1 ; main.c:937      CMP16 RP0,RP1
.org 0x6A0F
    BEQ +3 ; main.c:938      BEQ +3
.org 0x6A11
    JMP 0x652C ; main.c:939      JMP L_63
.org 0x6A14
    CALL 0x1100 ; main.c:943      CALL c_6D757369635F73687574646F776E
.org 0x6A17
    CALL 0x0F91 ; main.c:944      CALL c_61686E385F746578745F7265736574
.org 0x6A1A
    LDI16 RP0,0x0000 ; main.c:945      LDI16 RP0,0x0000
.org 0x6A1E
    JR +4 ; main.c:946      JR L_36
.org 0x6A20
    LDI16 RP0,0x0000 ; main.c:948      LDI16 RP0,0
.org 0x6A24
    LDI16 RP1,0x000C ; main.c:950      LDI16 RP1,12
.org 0x6A28
    ADD16 RP3,RP1 ; main.c:951      ADD16 RP3,RP1
.org 0x6A2A
    RET ; main.c:952      RET
.org 0x6A2B
    HALT ; main.c:954      HALT
.org 0x6A2C
    JR -3 ; main.c:955      JR __frame_fault
.org 0x6A2E
    PUSH16 RP3 ; main.c:960      PUSH16 RP3
.org 0x6A30
    LDI R7,0x00 ; main.c:961      LDI R7,0
.org 0x6A33
    TEST R1,R1 ; main.c:962      TEST R1,R1
.org 0x6A35
    BPL +9 ; main.c:963      BPL __div_rhs
.org 0x6A37
    NOT R0 ; main.c:964      NOT R0
.org 0x6A39
    NOT R1 ; main.c:965      NOT R1
.org 0x6A3B
    INC16 RP0 ; main.c:966      INC16 RP0
.org 0x6A3D
    LDI R7,0x03 ; main.c:967      LDI R7,3
.org 0x6A40
    TEST R3,R3 ; main.c:969      TEST R3,R3
.org 0x6A42
    BPL +16 ; main.c:970      BPL __div_run
.org 0x6A44
    NOT R2 ; main.c:971      NOT R2
.org 0x6A46
    NOT R3 ; main.c:972      NOT R3
.org 0x6A48
    INC16 RP1 ; main.c:973      INC16 RP1
.org 0x6A4A
    XORI R7,0x01 ; main.c:974      XORI R7,1
.org 0x6A4D
    JR +5 ; main.c:975      JR __div_run
.org 0x6A4F
    PUSH16 RP3 ; main.c:977      PUSH16 RP3
.org 0x6A51
    LDI R7,0x00 ; main.c:978      LDI R7,0
.org 0x6A54
    MOV R6,R2 ; main.c:980      MOV R6,R2
.org 0x6A56
    OR R6,R3 ; main.c:981      OR R6,R3
.org 0x6A58
    BEQ +46 ; main.c:982      BEQ __div_zero
.org 0x6A5A
    LDI R6,0x10 ; main.c:983      LDI R6,16
.org 0x6A5D
    LDI16 RP2,0x0000 ; main.c:984      LDI16 RP2,0
.org 0x6A61
    ADD16 RP0,RP0 ; main.c:986      ADD16 RP0,RP0
.org 0x6A63
    ADC16 RP2,RP2 ; main.c:987      ADC16 RP2,RP2
.org 0x6A65
    CMP16 RP2,RP1 ; main.c:988      CMP16 RP2,RP1
.org 0x6A67
    BLO +4 ; main.c:989      BLO __div_next
.org 0x6A69
    SUB16 RP2,RP1 ; main.c:990      SUB16 RP2,RP1
.org 0x6A6B
    INC16 RP0 ; main.c:991      INC16 RP0
.org 0x6A6D
    DEC R6 ; main.c:993      DEC R6
.org 0x6A6F
    BNE -16 ; main.c:994      BNE __div_loop
.org 0x6A71
    SHR R7 ; main.c:995      SHR R7
.org 0x6A73
    BCC +6 ; main.c:996      BCC __div_sign_r
.org 0x6A75
    NOT R0 ; main.c:997      NOT R0
.org 0x6A77
    NOT R1 ; main.c:998      NOT R1
.org 0x6A79
    INC16 RP0 ; main.c:999      INC16 RP0
.org 0x6A7B
    SHR R7 ; main.c:1001      SHR R7
.org 0x6A7D
    BCC +6 ; main.c:1002      BCC __div_done
.org 0x6A7F
    NOT R4 ; main.c:1003      NOT R4
.org 0x6A81
    NOT R5 ; main.c:1004      NOT R5
.org 0x6A83
    INC16 RP2 ; main.c:1005      INC16 RP2
.org 0x6A85
    POP16 RP3 ; main.c:1007      POP16 RP3
.org 0x6A87
    RET ; main.c:1008      RET
.org 0x6A88
    HALT ; main.c:1010      HALT
.org 0x6A89
    JR -3 ; main.c:1011      JR __div_zero
.org 0x6A8B
    .byte 0x59,0x4F,0x55,0x20,0x57,0x49,0x4E,0x21,0x00
.org 0x6A94
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x52,0x45
.org 0x6AA4
    .byte 0x53,0x54,0x41,0x52,0x54,0x00
.org 0x6AAA
    .byte 0x59,0x4F,0x55,0x20,0x57,0x49,0x4E,0x21,0x00
.org 0x6AB3
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x52,0x45
.org 0x6AC3
    .byte 0x53,0x54,0x41,0x52,0x54,0x00
.org 0x6AC9
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x6AD3
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x52,0x45
.org 0x6AE3
    .byte 0x53,0x54,0x41,0x52,0x54,0x00
.org 0x6AE9
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:4   LDI16 RP0,57344
.org 0x6AED
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x6AF0
    JMP 0x6B43 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x6AF3
    LDI16 RP0,0xE425 ; __overlay_dispatch.asm:9   LDI16 RP0,58405
.org 0x6AF7
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x6AFA
    JMP 0x6B43 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x6AFD
    LDI16 RP0,0xEAB8 ; __overlay_dispatch.asm:14   LDI16 RP0,60088
.org 0x6B01
    LDI R4,0x70 ; __overlay_dispatch.asm:15   LDI R4,112
.org 0x6B04
    JMP 0x6B43 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x6B07
    LDI16 RP0,0xE299 ; __overlay_dispatch.asm:19   LDI16 RP0,58009
.org 0x6B0B
    LDI R4,0x71 ; __overlay_dispatch.asm:20   LDI R4,113
.org 0x6B0E
    JMP 0x6B43 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x6B11
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:24   LDI16 RP0,57345
.org 0x6B15
    LDI R4,0x72 ; __overlay_dispatch.asm:25   LDI R4,114
.org 0x6B18
    JMP 0x6B43 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x6B1B
    LDI16 RP0,0xE075 ; __overlay_dispatch.asm:29   LDI16 RP0,57461
.org 0x6B1F
    LDI R4,0x72 ; __overlay_dispatch.asm:30   LDI R4,114
.org 0x6B22
    JMP 0x6B43 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x6B25
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:34   LDI16 RP0,57344
.org 0x6B29
    LDI R4,0x73 ; __overlay_dispatch.asm:35   LDI R4,115
.org 0x6B2C
    JMP 0x6B43 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x6B2F
    LDI16 RP0,0xE206 ; __overlay_dispatch.asm:39   LDI16 RP0,57862
.org 0x6B33
    LDI R4,0x73 ; __overlay_dispatch.asm:40   LDI R4,115
.org 0x6B36
    JMP 0x6B43 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x6B39
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:44   LDI16 RP0,57345
.org 0x6B3D
    LDI R4,0x74 ; __overlay_dispatch.asm:45   LDI R4,116
.org 0x6B40
    JMP 0x6B43 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x6B43
    POP16 RP1 ; __overlay_dispatch.asm:52      POP16 RP1
.org 0x6B45
    PUSH16 RP0 ; __overlay_dispatch.asm:53      PUSH16 RP0
.org 0x6B47
    PUSH16 RP2 ; __overlay_dispatch.asm:54      PUSH16 RP2
.org 0x6B49
    LD R0,[0x86D8] ; __overlay_dispatch.asm:55      LD R0,[__ovl_depth]
.org 0x6B4D
    LDI R1,0x10 ; __overlay_dispatch.asm:56      LDI R1,16
.org 0x6B50
    CMP R0,R1 ; __overlay_dispatch.asm:57      CMP R0,R1
.org 0x6B52
    BLO +3 ; __overlay_dispatch.asm:58      BLO __ovl_room
.org 0x6B54
    JMP 0x6BB5 ; __overlay_dispatch.asm:59      JMP __ovl_fault
.org 0x6B57
    LDI R1,0x00 ; __overlay_dispatch.asm:61      LDI R1,0
.org 0x6B5A
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:62      ADD16 RP0,RP0
.org 0x6B5C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:63      ADD16 RP0,RP0
.org 0x6B5E
    LDI16 RP2,0x86D9 ; __overlay_dispatch.asm:64      LDI16 RP2,__ovl_records
.org 0x6B62
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:65      ADD16 RP0,RP2
.org 0x6B64
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:66      STX16 [RP0],RP1
.org 0x6B66
    INC16 RP0 ; __overlay_dispatch.asm:67      INC16 RP0
.org 0x6B68
    INC16 RP0 ; __overlay_dispatch.asm:68      INC16 RP0
.org 0x6B6A
    LD R4,[0xF000] ; __overlay_dispatch.asm:69      LD R4,[0xF000]
.org 0x6B6E
    STX [RP0],R4 ; __overlay_dispatch.asm:70      STX [RP0],R4
.org 0x6B70
    LD R0,[0x86D8] ; __overlay_dispatch.asm:71      LD R0,[__ovl_depth]
.org 0x6B74
    INC R0 ; __overlay_dispatch.asm:72      INC R0
.org 0x6B76
    ST [0x86D8],R0 ; __overlay_dispatch.asm:73      ST [__ovl_depth],R0
.org 0x6B7A
    POP16 RP2 ; __overlay_dispatch.asm:74      POP16 RP2
.org 0x6B7C
    ST [0xF000],R4 ; __overlay_dispatch.asm:75      ST [0xF000],R4
.org 0x6B80
    POP16 RP0 ; __overlay_dispatch.asm:76      POP16 RP0
.org 0x6B82
    LDI16 RP1,0x6B8B ; __overlay_dispatch.asm:77      LDI16 RP1,__ovl_return
.org 0x6B86
    PUSH16 RP1 ; __overlay_dispatch.asm:78      PUSH16 RP1
.org 0x6B88
    PUSH16 RP0 ; __overlay_dispatch.asm:79      PUSH16 RP0
.org 0x6B8A
    RET ; __overlay_dispatch.asm:80      RET
.org 0x6B8B
    PUSH16 RP0 ; __overlay_dispatch.asm:82      PUSH16 RP0
.org 0x6B8D
    LD R0,[0x86D8] ; __overlay_dispatch.asm:83      LD R0,[__ovl_depth]
.org 0x6B91
    DEC R0 ; __overlay_dispatch.asm:84      DEC R0
.org 0x6B93
    ST [0x86D8],R0 ; __overlay_dispatch.asm:85      ST [__ovl_depth],R0
.org 0x6B97
    LDI R1,0x00 ; __overlay_dispatch.asm:86      LDI R1,0
.org 0x6B9A
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:87      ADD16 RP0,RP0
.org 0x6B9C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:88      ADD16 RP0,RP0
.org 0x6B9E
    LDI16 RP2,0x86D9 ; __overlay_dispatch.asm:89      LDI16 RP2,__ovl_records
.org 0x6BA2
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:90      ADD16 RP0,RP2
.org 0x6BA4
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:91      LDX16 RP1,[RP0]
.org 0x6BA6
    INC16 RP0 ; __overlay_dispatch.asm:92      INC16 RP0
.org 0x6BA8
    INC16 RP0 ; __overlay_dispatch.asm:93      INC16 RP0
.org 0x6BAA
    LDX R4,[RP0] ; __overlay_dispatch.asm:94      LDX R4,[RP0]
.org 0x6BAC
    ST [0xF000],R4 ; __overlay_dispatch.asm:95      ST [0xF000],R4
.org 0x6BB0
    POP16 RP0 ; __overlay_dispatch.asm:96      POP16 RP0
.org 0x6BB2
    PUSH16 RP1 ; __overlay_dispatch.asm:97      PUSH16 RP1
.org 0x6BB4
    RET ; __overlay_dispatch.asm:98      RET
.org 0x6BB5
    DI ; __overlay_dispatch.asm:100      DI
.org 0x6BB6
    HALT ; __overlay_dispatch.asm:101      HALT
.org 0x6BB7
    JR -4 ; __overlay_dispatch.asm:102      JR __ovl_fault
.org 0x6BB9
    RET ; ahn8_hal.c:9      RET
.org 0x6BBA
    LDI16 RP1,0x0008 ; ahn8_hal.c:13      LDI16 RP1,8
.org 0x6BBE
    SUB16 RP3,RP1 ; ahn8_hal.c:14      SUB16 RP3,RP1
.org 0x6BC0
    LDI16 RP1,0xA000 ; ahn8_hal.c:15      LDI16 RP1,0xA000
.org 0x6BC4
    CMP16 RP3,RP1 ; ahn8_hal.c:16      CMP16 RP3,RP1
.org 0x6BC6
    BHS +3 ; ahn8_hal.c:17      BHS +3
.org 0x6BC8
    JMP 0x6F04 ; ahn8_hal.c:18      JMP __frame_fault
.org 0x6BCB
    LDS16 RP0,[SP+2] ; ahn8_hal.c:19      LDS16 RP0,[SP+2]
.org 0x6BCE
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:20      STXI16 [RP3+0],RP0
.org 0x6BD1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:23      LDXI16 RP0,[RP3+0]
.org 0x6BD4
    LDI16 RP1,0x0007 ; ahn8_hal.c:24      LDI16 RP1,0x0007
.org 0x6BD8
    CMP16 RP0,RP1 ; ahn8_hal.c:25      CMP16 RP0,RP1
.org 0x6BDA
    BLS +6 ; ahn8_hal.c:26      BLS L_4
.org 0x6BDC
    LDI16 RP0,0x0082 ; ahn8_hal.c:28      LDI16 RP0,0x0082
.org 0x6BE0
    JR +29 ; ahn8_hal.c:29      JR L_1
.org 0x6BE2
    LDI16 RP0,0xF100 ; ahn8_hal.c:32      LDI16 RP0,0xF100
.org 0x6BE6
    PUSH16 RP0 ; ahn8_hal.c:33      PUSH16 RP0
.org 0x6BE8
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:34      LDXI16 RP0,[RP3+0]
.org 0x6BEB
    LDI R1,0x00 ; ahn8_hal.c:35      LDI R1,0
.org 0x6BEE
    LDI R1,0x00 ; ahn8_hal.c:36      LDI R1,0
.org 0x6BF1
    POP16 RP1 ; ahn8_hal.c:37      POP16 RP1
.org 0x6BF3
    STX [RP1],R0 ; ahn8_hal.c:38      STX [RP1],R0
.org 0x6BF5
    LDI16 RP0,0x0000 ; ahn8_hal.c:39      LDI16 RP0,0x0000
.org 0x6BF9
    JR +4 ; ahn8_hal.c:40      JR L_1
.org 0x6BFB
    LDI16 RP0,0x0000 ; ahn8_hal.c:42      LDI16 RP0,0
.org 0x6BFF
    LDI16 RP1,0x0008 ; ahn8_hal.c:44      LDI16 RP1,8
.org 0x6C03
    ADD16 RP3,RP1 ; ahn8_hal.c:45      ADD16 RP3,RP1
.org 0x6C05
    RET ; ahn8_hal.c:46      RET
.org 0x6C06
    LDI16 RP1,0x0008 ; ahn8_hal.c:50      LDI16 RP1,8
.org 0x6C0A
    SUB16 RP3,RP1 ; ahn8_hal.c:51      SUB16 RP3,RP1
.org 0x6C0C
    LDI16 RP1,0xA000 ; ahn8_hal.c:52      LDI16 RP1,0xA000
.org 0x6C10
    CMP16 RP3,RP1 ; ahn8_hal.c:53      CMP16 RP3,RP1
.org 0x6C12
    BHS +3 ; ahn8_hal.c:54      BHS +3
.org 0x6C14
    JMP 0x6F04 ; ahn8_hal.c:55      JMP __frame_fault
.org 0x6C17
    LDS16 RP0,[SP+6] ; ahn8_hal.c:56      LDS16 RP0,[SP+6]
.org 0x6C1A
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:57      STXI16 [RP3+0],RP0
.org 0x6C1D
    LDS16 RP0,[SP+4] ; ahn8_hal.c:58      LDS16 RP0,[SP+4]
.org 0x6C20
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:59      STXI16 [RP3+2],RP0
.org 0x6C23
    LDS16 RP0,[SP+2] ; ahn8_hal.c:60      LDS16 RP0,[SP+2]
.org 0x6C26
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:61      STXI16 [RP3+4],RP0
.org 0x6C29
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:65      LDXI16 RP0,[RP3+4]
.org 0x6C2C
    OR R0,R1 ; ahn8_hal.c:66      OR R0,R1
.org 0x6C2E
    BEQ +44 ; ahn8_hal.c:67      BEQ L_12
.org 0x6C30
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:69      LDXI16 RP0,[RP3+4]
.org 0x6C33
    DEC16 RP0 ; ahn8_hal.c:70      DEC16 RP0
.org 0x6C35
    PUSH16 RP0 ; ahn8_hal.c:71      PUSH16 RP0
.org 0x6C37
    LDI16 RP0,0xFFFF ; ahn8_hal.c:72      LDI16 RP0,0xFFFF
.org 0x6C3B
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:73      LDXI16 RP1,[RP3+0]
.org 0x6C3E
    SUB16 RP0,RP1 ; ahn8_hal.c:74      SUB16 RP0,RP1
.org 0x6C40
    MOV16 RP1,RP0 ; ahn8_hal.c:75      MOV16 RP1,RP0
.org 0x6C42
    POP16 RP0 ; ahn8_hal.c:76      POP16 RP0
.org 0x6C44
    CMP16 RP0,RP1 ; ahn8_hal.c:77      CMP16 RP0,RP1
.org 0x6C46
    LDI16 RP0,0x0001 ; ahn8_hal.c:78      LDI16 RP0,1
.org 0x6C4A
    BHI +4 ; ahn8_hal.c:79      BHI +4
.org 0x6C4C
    LDI16 RP0,0x0000 ; ahn8_hal.c:80      LDI16 RP0,0
.org 0x6C50
    OR R0,R1 ; ahn8_hal.c:81      OR R0,R1
.org 0x6C52
    LDI16 RP0,0x0000 ; ahn8_hal.c:82      LDI16 RP0,0
.org 0x6C56
    BEQ +2 ; ahn8_hal.c:83      BEQ +2
.org 0x6C58
    INC16 RP0 ; ahn8_hal.c:84      INC16 RP0
.org 0x6C5A
    JR +4 ; ahn8_hal.c:85      JR L_13
.org 0x6C5C
    LDI16 RP0,0x0000 ; ahn8_hal.c:87      LDI16 RP0,0
.org 0x6C60
    OR R0,R1 ; ahn8_hal.c:89      OR R0,R1
.org 0x6C62
    BEQ +6 ; ahn8_hal.c:90      BEQ L_10
.org 0x6C64
    LDI16 RP0,0x0082 ; ahn8_hal.c:92      LDI16 RP0,0x0082
.org 0x6C68
    JR +73 ; ahn8_hal.c:93      JR L_6
.org 0x6C6A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:96      LDXI16 RP0,[RP3+0]
.org 0x6C6D
    PUSH16 RP0 ; ahn8_hal.c:97      PUSH16 RP0
.org 0x6C6F
    CALL 0x6E5C ; ahn8_hal.c:98      CALL fn_vaddr_35
.org 0x6C72
    ADJSP +2 ; ahn8_hal.c:99      ADJSP +2
.org 0x6C74
    LDI16 RP0,0x0000 ; ahn8_hal.c:101      LDI16 RP0,0x0000
.org 0x6C78
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:102      STXI16 [RP3+6],RP0
.org 0x6C7B
    JR +34 ; ahn8_hal.c:103      JR L_18
.org 0x6C7D
    LDI16 RP0,0xF106 ; ahn8_hal.c:105      LDI16 RP0,0xF106
.org 0x6C81
    PUSH16 RP0 ; ahn8_hal.c:106      PUSH16 RP0
.org 0x6C83
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:107      LDXI16 RP0,[RP3+2]
.org 0x6C86
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:108      LDXI16 RP1,[RP3+6]
.org 0x6C89
    ADD16 RP0,RP1 ; ahn8_hal.c:109      ADD16 RP0,RP1
.org 0x6C8B
    LDX R0,[RP0] ; ahn8_hal.c:110      LDX R0,[RP0]
.org 0x6C8D
    LDI R1,0x00 ; ahn8_hal.c:111      LDI R1,0
.org 0x6C90
    LDI R1,0x00 ; ahn8_hal.c:112      LDI R1,0
.org 0x6C93
    POP16 RP1 ; ahn8_hal.c:113      POP16 RP1
.org 0x6C95
    STX [RP1],R0 ; ahn8_hal.c:114      STX [RP1],R0
.org 0x6C97
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:116      LDXI16 RP0,[RP3+6]
.org 0x6C9A
    INC16 RP0 ; ahn8_hal.c:117      INC16 RP0
.org 0x6C9C
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:118      STXI16 [RP3+6],RP0
.org 0x6C9F
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:120      LDXI16 RP0,[RP3+6]
.org 0x6CA2
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:121      LDXI16 RP1,[RP3+4]
.org 0x6CA5
    CMP16 RP0,RP1 ; ahn8_hal.c:122      CMP16 RP0,RP1
.org 0x6CA7
    BLO -44 ; ahn8_hal.c:123      BLO L_15
.org 0x6CA9
    LDI16 RP0,0x0000 ; ahn8_hal.c:128      LDI16 RP0,0x0000
.org 0x6CAD
    JR +4 ; ahn8_hal.c:129      JR L_6
.org 0x6CAF
    LDI16 RP0,0x0000 ; ahn8_hal.c:131      LDI16 RP0,0
.org 0x6CB3
    LDI16 RP1,0x0008 ; ahn8_hal.c:133      LDI16 RP1,8
.org 0x6CB7
    ADD16 RP3,RP1 ; ahn8_hal.c:134      ADD16 RP3,RP1
.org 0x6CB9
    RET ; ahn8_hal.c:135      RET
.org 0x6CBA
    LDI16 RP1,0x0008 ; ahn8_hal.c:139      LDI16 RP1,8
.org 0x6CBE
    SUB16 RP3,RP1 ; ahn8_hal.c:140      SUB16 RP3,RP1
.org 0x6CC0
    LDI16 RP1,0xA000 ; ahn8_hal.c:141      LDI16 RP1,0xA000
.org 0x6CC4
    CMP16 RP3,RP1 ; ahn8_hal.c:142      CMP16 RP3,RP1
.org 0x6CC6
    BHS +3 ; ahn8_hal.c:143      BHS +3
.org 0x6CC8
    JMP 0x6F04 ; ahn8_hal.c:144      JMP __frame_fault
.org 0x6CCB
    LDS16 RP0,[SP+4] ; ahn8_hal.c:145      LDS16 RP0,[SP+4]
.org 0x6CCE
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:146      STXI16 [RP3+0],RP0
.org 0x6CD1
    LDS16 RP0,[SP+2] ; ahn8_hal.c:147      LDS16 RP0,[SP+2]
.org 0x6CD4
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:148      STXI16 [RP3+2],RP0
.org 0x6CD7
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:151      LDXI16 RP0,[RP3+0]
.org 0x6CDA
    LDI16 RP1,0x00FF ; ahn8_hal.c:152      LDI16 RP1,0x00FF
.org 0x6CDE
    CMP16 RP0,RP1 ; ahn8_hal.c:153      CMP16 RP0,RP1
.org 0x6CE0
    BHI +31 ; ahn8_hal.c:154      BHI L_24
.org 0x6CE2
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:156      LDXI16 RP0,[RP3+2]
.org 0x6CE5
    LDI16 RP1,0x0FFF ; ahn8_hal.c:157      LDI16 RP1,0x0FFF
.org 0x6CE9
    CMP16 RP0,RP1 ; ahn8_hal.c:158      CMP16 RP0,RP1
.org 0x6CEB
    LDI16 RP0,0x0001 ; ahn8_hal.c:159      LDI16 RP0,1
.org 0x6CEF
    BHI +4 ; ahn8_hal.c:160      BHI +4
.org 0x6CF1
    LDI16 RP0,0x0000 ; ahn8_hal.c:161      LDI16 RP0,0
.org 0x6CF5
    OR R0,R1 ; ahn8_hal.c:162      OR R0,R1
.org 0x6CF7
    LDI16 RP0,0x0000 ; ahn8_hal.c:163      LDI16 RP0,0
.org 0x6CFB
    BEQ +2 ; ahn8_hal.c:164      BEQ +2
.org 0x6CFD
    INC16 RP0 ; ahn8_hal.c:165      INC16 RP0
.org 0x6CFF
    JR +4 ; ahn8_hal.c:166      JR L_25
.org 0x6D01
    LDI16 RP0,0x0001 ; ahn8_hal.c:168      LDI16 RP0,1
.org 0x6D05
    OR R0,R1 ; ahn8_hal.c:170      OR R0,R1
.org 0x6D07
    BEQ +6 ; ahn8_hal.c:171      BEQ L_22
.org 0x6D09
    LDI16 RP0,0x0082 ; ahn8_hal.c:173      LDI16 RP0,0x0082
.org 0x6D0D
    JR +106 ; ahn8_hal.c:174      JR L_19
.org 0x6D0F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:177      LDXI16 RP0,[RP3+0]
.org 0x6D12
    SHL R0 ; ahn8_hal.c:178      SHL R0
.org 0x6D14
    RCL R1 ; ahn8_hal.c:179      RCL R1
.org 0x6D16
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:180      STXI16 [RP3+0],RP0
.org 0x6D19
    LDI16 RP0,0xF110 ; ahn8_hal.c:182      LDI16 RP0,0xF110
.org 0x6D1D
    PUSH16 RP0 ; ahn8_hal.c:183      PUSH16 RP0
.org 0x6D1F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:184      LDXI16 RP0,[RP3+0]
.org 0x6D22
    LDI R1,0x00 ; ahn8_hal.c:185      LDI R1,0
.org 0x6D25
    LDI R1,0x00 ; ahn8_hal.c:186      LDI R1,0
.org 0x6D28
    POP16 RP1 ; ahn8_hal.c:187      POP16 RP1
.org 0x6D2A
    STX [RP1],R0 ; ahn8_hal.c:188      STX [RP1],R0
.org 0x6D2C
    LDI16 RP0,0xF111 ; ahn8_hal.c:190      LDI16 RP0,0xF111
.org 0x6D30
    PUSH16 RP0 ; ahn8_hal.c:191      PUSH16 RP0
.org 0x6D32
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:192      LDXI16 RP0,[RP3+0]
.org 0x6D35
    MOV R0,R1 ; ahn8_hal.c:193      MOV R0,R1
.org 0x6D37
    LDI R1,0x00 ; ahn8_hal.c:194      LDI R1,0
.org 0x6D3A
    LDI R1,0x00 ; ahn8_hal.c:195      LDI R1,0
.org 0x6D3D
    LDI R1,0x00 ; ahn8_hal.c:196      LDI R1,0
.org 0x6D40
    POP16 RP1 ; ahn8_hal.c:197      POP16 RP1
.org 0x6D42
    STX [RP1],R0 ; ahn8_hal.c:198      STX [RP1],R0
.org 0x6D44
    LDI16 RP0,0xF112 ; ahn8_hal.c:200      LDI16 RP0,0xF112
.org 0x6D48
    PUSH16 RP0 ; ahn8_hal.c:201      PUSH16 RP0
.org 0x6D4A
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:202      LDXI16 RP0,[RP3+2]
.org 0x6D4D
    LDI R1,0x00 ; ahn8_hal.c:203      LDI R1,0
.org 0x6D50
    LDI R1,0x00 ; ahn8_hal.c:204      LDI R1,0
.org 0x6D53
    POP16 RP1 ; ahn8_hal.c:205      POP16 RP1
.org 0x6D55
    STX [RP1],R0 ; ahn8_hal.c:206      STX [RP1],R0
.org 0x6D57
    LDI16 RP0,0xF112 ; ahn8_hal.c:208      LDI16 RP0,0xF112
.org 0x6D5B
    PUSH16 RP0 ; ahn8_hal.c:209      PUSH16 RP0
.org 0x6D5D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:210      LDXI16 RP0,[RP3+2]
.org 0x6D60
    MOV R0,R1 ; ahn8_hal.c:211      MOV R0,R1
.org 0x6D62
    LDI R1,0x00 ; ahn8_hal.c:212      LDI R1,0
.org 0x6D65
    LDI R1,0x00 ; ahn8_hal.c:213      LDI R1,0
.org 0x6D68
    LDI R1,0x00 ; ahn8_hal.c:214      LDI R1,0
.org 0x6D6B
    POP16 RP1 ; ahn8_hal.c:215      POP16 RP1
.org 0x6D6D
    STX [RP1],R0 ; ahn8_hal.c:216      STX [RP1],R0
.org 0x6D6F
    LDI16 RP0,0x0000 ; ahn8_hal.c:218      LDI16 RP0,0x0000
.org 0x6D73
    JR +4 ; ahn8_hal.c:219      JR L_19
.org 0x6D75
    LDI16 RP0,0x0000 ; ahn8_hal.c:221      LDI16 RP0,0
.org 0x6D79
    LDI16 RP1,0x0008 ; ahn8_hal.c:223      LDI16 RP1,8
.org 0x6D7D
    ADD16 RP3,RP1 ; ahn8_hal.c:224      ADD16 RP3,RP1
.org 0x6D7F
    RET ; ahn8_hal.c:225      RET
.org 0x6D80
    LDI16 RP1,0x000A ; ahn8_hal.c:229      LDI16 RP1,10
.org 0x6D84
    SUB16 RP3,RP1 ; ahn8_hal.c:230      SUB16 RP3,RP1
.org 0x6D86
    LDI16 RP1,0xA000 ; ahn8_hal.c:231      LDI16 RP1,0xA000
.org 0x6D8A
    CMP16 RP3,RP1 ; ahn8_hal.c:232      CMP16 RP3,RP1
.org 0x6D8C
    BHS +3 ; ahn8_hal.c:233      BHS +3
.org 0x6D8E
    JMP 0x6F04 ; ahn8_hal.c:234      JMP __frame_fault
.org 0x6D91
    LDS16 RP0,[SP+10] ; ahn8_hal.c:235      LDS16 RP0,[SP+10]
.org 0x6D94
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:236      STXI16 [RP3+0],RP0
.org 0x6D97
    LDS16 RP0,[SP+8] ; ahn8_hal.c:237      LDS16 RP0,[SP+8]
.org 0x6D9A
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:238      STXI16 [RP3+2],RP0
.org 0x6D9D
    LDS16 RP0,[SP+6] ; ahn8_hal.c:239      LDS16 RP0,[SP+6]
.org 0x6DA0
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:240      STXI16 [RP3+4],RP0
.org 0x6DA3
    LDS16 RP0,[SP+4] ; ahn8_hal.c:241      LDS16 RP0,[SP+4]
.org 0x6DA6
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:242      STXI16 [RP3+6],RP0
.org 0x6DA9
    LDS16 RP0,[SP+2] ; ahn8_hal.c:243      LDS16 RP0,[SP+2]
.org 0x6DAC
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:244      STXI16 [RP3+8],RP0
.org 0x6DAF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:247      LDXI16 RP0,[RP3+0]
.org 0x6DB2
    LDI16 RP1,0x0040 ; ahn8_hal.c:248      LDI16 RP1,0x0040
.org 0x6DB6
    CMP16 RP0,RP1 ; ahn8_hal.c:249      CMP16 RP0,RP1
.org 0x6DB8
    BHS +31 ; ahn8_hal.c:250      BHS L_31
.org 0x6DBA
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:252      LDXI16 RP0,[RP3+8]
.org 0x6DBD
    LDI16 RP1,0x0003 ; ahn8_hal.c:253      LDI16 RP1,0x0003
.org 0x6DC1
    CMP16 RP0,RP1 ; ahn8_hal.c:254      CMP16 RP0,RP1
.org 0x6DC3
    LDI16 RP0,0x0001 ; ahn8_hal.c:255      LDI16 RP0,1
.org 0x6DC7
    BHI +4 ; ahn8_hal.c:256      BHI +4
.org 0x6DC9
    LDI16 RP0,0x0000 ; ahn8_hal.c:257      LDI16 RP0,0
.org 0x6DCD
    OR R0,R1 ; ahn8_hal.c:258      OR R0,R1
.org 0x6DCF
    LDI16 RP0,0x0000 ; ahn8_hal.c:259      LDI16 RP0,0
.org 0x6DD3
    BEQ +2 ; ahn8_hal.c:260      BEQ +2
.org 0x6DD5
    INC16 RP0 ; ahn8_hal.c:261      INC16 RP0
.org 0x6DD7
    JR +4 ; ahn8_hal.c:262      JR L_32
.org 0x6DD9
    LDI16 RP0,0x0001 ; ahn8_hal.c:264      LDI16 RP0,1
.org 0x6DDD
    OR R0,R1 ; ahn8_hal.c:266      OR R0,R1
.org 0x6DDF
    BEQ +6 ; ahn8_hal.c:267      BEQ L_29
.org 0x6DE1
    LDI16 RP0,0x0082 ; ahn8_hal.c:269      LDI16 RP0,0x0082
.org 0x6DE5
    JR +110 ; ahn8_hal.c:270      JR L_26
.org 0x6DE7
    LDI16 RP0,0xF600 ; ahn8_hal.c:273      LDI16 RP0,0xF600
.org 0x6DEB
    PUSH16 RP0 ; ahn8_hal.c:274      PUSH16 RP0
.org 0x6DED
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:275      LDXI16 RP0,[RP3+0]
.org 0x6DF0
    SHL R0 ; ahn8_hal.c:276      SHL R0
.org 0x6DF2
    RCL R1 ; ahn8_hal.c:277      RCL R1
.org 0x6DF4
    SHL R0 ; ahn8_hal.c:278      SHL R0
.org 0x6DF6
    RCL R1 ; ahn8_hal.c:279      RCL R1
.org 0x6DF8
    SHL R0 ; ahn8_hal.c:280      SHL R0
.org 0x6DFA
    RCL R1 ; ahn8_hal.c:281      RCL R1
.org 0x6DFC
    MOV16 RP1,RP0 ; ahn8_hal.c:282      MOV16 RP1,RP0
.org 0x6DFE
    POP16 RP0 ; ahn8_hal.c:283      POP16 RP0
.org 0x6E00
    ADD16 RP0,RP1 ; ahn8_hal.c:284      ADD16 RP0,RP1
.org 0x6E02
    PUSH16 RP0 ; ahn8_hal.c:285      PUSH16 RP0
.org 0x6E04
    CALL 0x6E5C ; ahn8_hal.c:286      CALL fn_vaddr_35
.org 0x6E07
    ADJSP +2 ; ahn8_hal.c:287      ADJSP +2
.org 0x6E09
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:288      LDXI16 RP0,[RP3+2]
.org 0x6E0C
    PUSH16 RP0 ; ahn8_hal.c:289      PUSH16 RP0
.org 0x6E0E
    CALL 0x6EBA ; ahn8_hal.c:290      CALL fn_vword_36
.org 0x6E11
    ADJSP +2 ; ahn8_hal.c:291      ADJSP +2
.org 0x6E13
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:292      LDXI16 RP0,[RP3+4]
.org 0x6E16
    PUSH16 RP0 ; ahn8_hal.c:293      PUSH16 RP0
.org 0x6E18
    CALL 0x6EBA ; ahn8_hal.c:294      CALL fn_vword_36
.org 0x6E1B
    ADJSP +2 ; ahn8_hal.c:295      ADJSP +2
.org 0x6E1D
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:297      LDXI16 RP0,[RP3+6]
.org 0x6E20
    PUSH16 RP0 ; ahn8_hal.c:298      PUSH16 RP0
.org 0x6E22
    CALL 0x6EBA ; ahn8_hal.c:299      CALL fn_vword_36
.org 0x6E25
    ADJSP +2 ; ahn8_hal.c:300      ADJSP +2
.org 0x6E27
    LDI16 RP0,0xF106 ; ahn8_hal.c:301      LDI16 RP0,0xF106
.org 0x6E2B
    PUSH16 RP0 ; ahn8_hal.c:302      PUSH16 RP0
.org 0x6E2D
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:303      LDXI16 RP0,[RP3+8]
.org 0x6E30
    LDI R1,0x00 ; ahn8_hal.c:304      LDI R1,0
.org 0x6E33
    LDI R1,0x00 ; ahn8_hal.c:305      LDI R1,0
.org 0x6E36
    POP16 RP1 ; ahn8_hal.c:306      POP16 RP1
.org 0x6E38
    STX [RP1],R0 ; ahn8_hal.c:307      STX [RP1],R0
.org 0x6E3A
    LDI16 RP0,0xF106 ; ahn8_hal.c:308      LDI16 RP0,0xF106
.org 0x6E3E
    PUSH16 RP0 ; ahn8_hal.c:309      PUSH16 RP0
.org 0x6E40
    LDI16 RP0,0x0000 ; ahn8_hal.c:310      LDI16 RP0,0x0000
.org 0x6E44
    LDI R1,0x00 ; ahn8_hal.c:311      LDI R1,0
.org 0x6E47
    POP16 RP1 ; ahn8_hal.c:312      POP16 RP1
.org 0x6E49
    STX [RP1],R0 ; ahn8_hal.c:313      STX [RP1],R0
.org 0x6E4B
    LDI16 RP0,0x0000 ; ahn8_hal.c:315      LDI16 RP0,0x0000
.org 0x6E4F
    JR +4 ; ahn8_hal.c:316      JR L_26
.org 0x6E51
    LDI16 RP0,0x0000 ; ahn8_hal.c:318      LDI16 RP0,0
.org 0x6E55
    LDI16 RP1,0x000A ; ahn8_hal.c:320      LDI16 RP1,10
.org 0x6E59
    ADD16 RP3,RP1 ; ahn8_hal.c:321      ADD16 RP3,RP1
.org 0x6E5B
    RET ; ahn8_hal.c:322      RET
.org 0x6E5C
    LDI16 RP1,0x0008 ; ahn8_hal.c:326      LDI16 RP1,8
.org 0x6E60
    SUB16 RP3,RP1 ; ahn8_hal.c:327      SUB16 RP3,RP1
.org 0x6E62
    LDI16 RP1,0xA000 ; ahn8_hal.c:328      LDI16 RP1,0xA000
.org 0x6E66
    CMP16 RP3,RP1 ; ahn8_hal.c:329      CMP16 RP3,RP1
.org 0x6E68
    BHS +3 ; ahn8_hal.c:330      BHS +3
.org 0x6E6A
    JMP 0x6F04 ; ahn8_hal.c:331      JMP __frame_fault
.org 0x6E6D
    LDS16 RP0,[SP+2] ; ahn8_hal.c:332      LDS16 RP0,[SP+2]
.org 0x6E70
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:333      STXI16 [RP3+0],RP0
.org 0x6E73
    LDI16 RP0,0xF107 ; ahn8_hal.c:336      LDI16 RP0,0xF107
.org 0x6E77
    PUSH16 RP0 ; ahn8_hal.c:337      PUSH16 RP0
.org 0x6E79
    LDI16 RP0,0x0001 ; ahn8_hal.c:338      LDI16 RP0,0x0001
.org 0x6E7D
    LDI R1,0x00 ; ahn8_hal.c:339      LDI R1,0
.org 0x6E80
    POP16 RP1 ; ahn8_hal.c:340      POP16 RP1
.org 0x6E82
    STX [RP1],R0 ; ahn8_hal.c:341      STX [RP1],R0
.org 0x6E84
    LDI16 RP0,0xF104 ; ahn8_hal.c:342      LDI16 RP0,0xF104
.org 0x6E88
    PUSH16 RP0 ; ahn8_hal.c:343      PUSH16 RP0
.org 0x6E8A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:344      LDXI16 RP0,[RP3+0]
.org 0x6E8D
    LDI R1,0x00 ; ahn8_hal.c:345      LDI R1,0
.org 0x6E90
    LDI R1,0x00 ; ahn8_hal.c:346      LDI R1,0
.org 0x6E93
    POP16 RP1 ; ahn8_hal.c:347      POP16 RP1
.org 0x6E95
    STX [RP1],R0 ; ahn8_hal.c:348      STX [RP1],R0
.org 0x6E97
    LDI16 RP0,0xF105 ; ahn8_hal.c:349      LDI16 RP0,0xF105
.org 0x6E9B
    PUSH16 RP0 ; ahn8_hal.c:350      PUSH16 RP0
.org 0x6E9D
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:351      LDXI16 RP0,[RP3+0]
.org 0x6EA0
    MOV R0,R1 ; ahn8_hal.c:352      MOV R0,R1
.org 0x6EA2
    LDI R1,0x00 ; ahn8_hal.c:353      LDI R1,0
.org 0x6EA5
    LDI R1,0x00 ; ahn8_hal.c:354      LDI R1,0
.org 0x6EA8
    LDI R1,0x00 ; ahn8_hal.c:355      LDI R1,0
.org 0x6EAB
    POP16 RP1 ; ahn8_hal.c:356      POP16 RP1
.org 0x6EAD
    STX [RP1],R0 ; ahn8_hal.c:357      STX [RP1],R0
.org 0x6EAF
    LDI16 RP0,0x0000 ; ahn8_hal.c:359      LDI16 RP0,0
.org 0x6EB3
    LDI16 RP1,0x0008 ; ahn8_hal.c:361      LDI16 RP1,8
.org 0x6EB7
    ADD16 RP3,RP1 ; ahn8_hal.c:362      ADD16 RP3,RP1
.org 0x6EB9
    RET ; ahn8_hal.c:363      RET
.org 0x6EBA
    LDI16 RP1,0x0008 ; ahn8_hal.c:367      LDI16 RP1,8
.org 0x6EBE
    SUB16 RP3,RP1 ; ahn8_hal.c:368      SUB16 RP3,RP1
.org 0x6EC0
    LDI16 RP1,0xA000 ; ahn8_hal.c:369      LDI16 RP1,0xA000
.org 0x6EC4
    CMP16 RP3,RP1 ; ahn8_hal.c:370      CMP16 RP3,RP1
.org 0x6EC6
    BLO +60 ; ahn8_hal.c:371      BLO __frame_fault
.org 0x6EC8
    LDS16 RP0,[SP+2] ; ahn8_hal.c:373      LDS16 RP0,[SP+2]
.org 0x6ECB
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:374      STXI16 [RP3+0],RP0
.org 0x6ECE
    LDI16 RP0,0xF106 ; ahn8_hal.c:377      LDI16 RP0,0xF106
.org 0x6ED2
    PUSH16 RP0 ; ahn8_hal.c:378      PUSH16 RP0
.org 0x6ED4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:379      LDXI16 RP0,[RP3+0]
.org 0x6ED7
    LDI R1,0x00 ; ahn8_hal.c:380      LDI R1,0
.org 0x6EDA
    LDI R1,0x00 ; ahn8_hal.c:381      LDI R1,0
.org 0x6EDD
    POP16 RP1 ; ahn8_hal.c:382      POP16 RP1
.org 0x6EDF
    STX [RP1],R0 ; ahn8_hal.c:383      STX [RP1],R0
.org 0x6EE1
    LDI16 RP0,0xF106 ; ahn8_hal.c:384      LDI16 RP0,0xF106
.org 0x6EE5
    PUSH16 RP0 ; ahn8_hal.c:385      PUSH16 RP0
.org 0x6EE7
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:386      LDXI16 RP0,[RP3+0]
.org 0x6EEA
    MOV R0,R1 ; ahn8_hal.c:387      MOV R0,R1
.org 0x6EEC
    LDI R1,0x00 ; ahn8_hal.c:388      LDI R1,0
.org 0x6EEF
    LDI R1,0x00 ; ahn8_hal.c:389      LDI R1,0
.org 0x6EF2
    LDI R1,0x00 ; ahn8_hal.c:390      LDI R1,0
.org 0x6EF5
    POP16 RP1 ; ahn8_hal.c:391      POP16 RP1
.org 0x6EF7
    STX [RP1],R0 ; ahn8_hal.c:392      STX [RP1],R0
.org 0x6EF9
    LDI16 RP0,0x0000 ; ahn8_hal.c:394      LDI16 RP0,0
.org 0x6EFD
    LDI16 RP1,0x0008 ; ahn8_hal.c:396      LDI16 RP1,8
.org 0x6F01
    ADD16 RP3,RP1 ; ahn8_hal.c:397      ADD16 RP3,RP1
.org 0x6F03
    RET ; ahn8_hal.c:398      RET
.org 0x6F04
    HALT ; ahn8_hal.c:400      HALT
.org 0x6F05
    JR -3 ; ahn8_hal.c:401      JR __frame_fault
.org 0x6F07
    LDI16 RP0,0x872B ; ahn8_input2.c:30      LDI16 RP0,g_normal_18
.org 0x6F0B
    LDI16 RP1,0x7C13 ; ahn8_input2.c:31      LDI16 RP1,init_0
.org 0x6F0F
    LDI16 RP2,0x0080 ; ahn8_input2.c:32      LDI16 RP2,128
.org 0x6F13
    PUSH16 RP3 ; ahn8_input2.c:33      PUSH16 RP3
.org 0x6F15
    LDX R6,[RP1] ; ahn8_input2.c:35      LDX R6,[RP1]
.org 0x6F17
    STX [RP0],R6 ; ahn8_input2.c:36      STX [RP0],R6
.org 0x6F19
    INC16 RP0 ; ahn8_input2.c:37      INC16 RP0
.org 0x6F1B
    INC16 RP1 ; ahn8_input2.c:38      INC16 RP1
.org 0x6F1D
    DEC16 RP2 ; ahn8_input2.c:39      DEC16 RP2
.org 0x6F1F
    BNE -12 ; ahn8_input2.c:40      BNE L_1
.org 0x6F21
    POP16 RP3 ; ahn8_input2.c:41      POP16 RP3
.org 0x6F23
    LDI16 RP0,0x87AB ; ahn8_input2.c:43      LDI16 RP0,g_upper_146
.org 0x6F27
    LDI16 RP1,0x7C93 ; ahn8_input2.c:44      LDI16 RP1,init_1
.org 0x6F2B
    LDI16 RP2,0x0080 ; ahn8_input2.c:45      LDI16 RP2,128
.org 0x6F2F
    PUSH16 RP3 ; ahn8_input2.c:46      PUSH16 RP3
.org 0x6F31
    LDX R6,[RP1] ; ahn8_input2.c:48      LDX R6,[RP1]
.org 0x6F33
    STX [RP0],R6 ; ahn8_input2.c:49      STX [RP0],R6
.org 0x6F35
    INC16 RP0 ; ahn8_input2.c:50      INC16 RP0
.org 0x6F37
    INC16 RP1 ; ahn8_input2.c:51      INC16 RP1
.org 0x6F39
    DEC16 RP2 ; ahn8_input2.c:52      DEC16 RP2
.org 0x6F3B
    BNE -12 ; ahn8_input2.c:53      BNE L_2
.org 0x6F3D
    POP16 RP3 ; ahn8_input2.c:54      POP16 RP3
.org 0x6F3F
    RET ; ahn8_input2.c:55      RET
.org 0x6F40
    LDI16 RP1,0x000A ; ahn8_input2.c:59      LDI16 RP1,10
.org 0x6F44
    SUB16 RP3,RP1 ; ahn8_input2.c:60      SUB16 RP3,RP1
.org 0x6F46
    LDI16 RP1,0xA000 ; ahn8_input2.c:61      LDI16 RP1,0xA000
.org 0x6F4A
    CMP16 RP3,RP1 ; ahn8_input2.c:62      CMP16 RP3,RP1
.org 0x6F4C
    BHS +3 ; ahn8_input2.c:63      BHS +3
.org 0x6F4E
    JMP 0x7C10 ; ahn8_input2.c:64      JMP __frame_fault
.org 0x6F51
    LD16 RP0,[0x8729] ; ahn8_input2.c:70      LD16 RP0,[g_queued_16]
.org 0x6F55
    OR R0,R1 ; ahn8_input2.c:71      OR R0,R1
.org 0x6F57
    BEQ +21 ; ahn8_input2.c:72      BEQ L_9
.org 0x6F59
    LD16 RP0,[0x8729] ; ahn8_input2.c:74      LD16 RP0,[g_queued_16]
.org 0x6F5D
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:75      STXI16 [RP3+2],RP0
.org 0x6F60
    LDI16 RP0,0x0000 ; ahn8_input2.c:76      LDI16 RP0,0x0000
.org 0x6F64
    ST16 [0x8729],RP0 ; ahn8_input2.c:77      ST16 [g_queued_16+0],RP0
.org 0x6F68
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:78      LDXI16 RP0,[RP3+2]
.org 0x6F6B
    JMP 0x7C09 ; ahn8_input2.c:79      JMP L_3
.org 0x6F6E
    CALL 0x0F9A ; ahn8_input2.c:84      CALL c_61686E385F6B6579
.org 0x6F71
    STXI16 [RP3+0],RP0 ; ahn8_input2.c:85      STXI16 [RP3+0],RP0
.org 0x6F74
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:86      LDXI16 RP0,[RP3+0]
.org 0x6F77
    LDI16 RP1,0xFFFF ; ahn8_input2.c:87      LDI16 RP1,0xFFFF
.org 0x6F7B
    CMP16 RP0,RP1 ; ahn8_input2.c:88      CMP16 RP0,RP1
.org 0x6F7D
    BNE +7 ; ahn8_input2.c:89      BNE L_17
.org 0x6F7F
    LDI16 RP0,0x0000 ; ahn8_input2.c:91      LDI16 RP0,0x0000
.org 0x6F83
    JMP 0x7C09 ; ahn8_input2.c:92      JMP L_3
.org 0x6F86
    LD16 RP0,[0x8721] ; ahn8_input2.c:95      LD16 RP0,[g_pause_bytes_8]
.org 0x6F8A
    OR R0,R1 ; ahn8_input2.c:96      OR R0,R1
.org 0x6F8C
    BEQ +17 ; ahn8_input2.c:97      BEQ L_19
.org 0x6F8E
    LD16 RP0,[0x8721] ; ahn8_input2.c:99      LD16 RP0,[g_pause_bytes_8]
.org 0x6F92
    MOV16 RP2,RP0 ; ahn8_input2.c:100      MOV16 RP2,RP0
.org 0x6F94
    DEC16 RP0 ; ahn8_input2.c:101      DEC16 RP0
.org 0x6F96
    ST16 [0x8721],RP0 ; ahn8_input2.c:102      ST16 [g_pause_bytes_8+0],RP0
.org 0x6F9A
    MOV16 RP0,RP2 ; ahn8_input2.c:103      MOV16 RP0,RP2
.org 0x6F9C
    JMP 0x7C02 ; ahn8_input2.c:104      JMP L_14
.org 0x6F9F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:108      LDXI16 RP0,[RP3+0]
.org 0x6FA2
    LDI16 RP1,0x00E1 ; ahn8_input2.c:109      LDI16 RP1,0x00E1
.org 0x6FA6
    CMP16 RP0,RP1 ; ahn8_input2.c:110      CMP16 RP0,RP1
.org 0x6FA8
    BNE +27 ; ahn8_input2.c:111      BNE L_22
.org 0x6FAA
    LDI16 RP0,0x0007 ; ahn8_input2.c:113      LDI16 RP0,0x0007
.org 0x6FAE
    ST16 [0x8721],RP0 ; ahn8_input2.c:114      ST16 [g_pause_bytes_8+0],RP0
.org 0x6FB2
    LDI16 RP0,0x0000 ; ahn8_input2.c:115      LDI16 RP0,0x0000
.org 0x6FB6
    ST16 [0x871B],RP0 ; ahn8_input2.c:116      ST16 [g_release_2+0],RP0
.org 0x6FBA
    LDI16 RP0,0x0000 ; ahn8_input2.c:117      LDI16 RP0,0x0000
.org 0x6FBE
    ST16 [0x871D],RP0 ; ahn8_input2.c:118      ST16 [g_extended_4+0],RP0
.org 0x6FC2
    JMP 0x7C02 ; ahn8_input2.c:119      JMP L_14
.org 0x6FC5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:123      LDXI16 RP0,[RP3+0]
.org 0x6FC8
    LDI16 RP1,0x00E0 ; ahn8_input2.c:124      LDI16 RP1,0x00E0
.org 0x6FCC
    CMP16 RP0,RP1 ; ahn8_input2.c:125      CMP16 RP0,RP1
.org 0x6FCE
    BNE +11 ; ahn8_input2.c:126      BNE L_25
.org 0x6FD0
    LDI16 RP0,0x0001 ; ahn8_input2.c:128      LDI16 RP0,0x0001
.org 0x6FD4
    ST16 [0x871D],RP0 ; ahn8_input2.c:129      ST16 [g_extended_4+0],RP0
.org 0x6FD8
    JMP 0x7C02 ; ahn8_input2.c:130      JMP L_14
.org 0x6FDB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:134      LDXI16 RP0,[RP3+0]
.org 0x6FDE
    LDI16 RP1,0x00F0 ; ahn8_input2.c:135      LDI16 RP1,0x00F0
.org 0x6FE2
    CMP16 RP0,RP1 ; ahn8_input2.c:136      CMP16 RP0,RP1
.org 0x6FE4
    BNE +11 ; ahn8_input2.c:137      BNE L_28
.org 0x6FE6
    LDI16 RP0,0x0001 ; ahn8_input2.c:139      LDI16 RP0,0x0001
.org 0x6FEA
    ST16 [0x871B],RP0 ; ahn8_input2.c:140      ST16 [g_release_2+0],RP0
.org 0x6FEE
    JMP 0x7C02 ; ahn8_input2.c:141      JMP L_14
.org 0x6FF1
    LD16 RP0,[0x871D] ; ahn8_input2.c:145      LD16 RP0,[g_extended_4]
.org 0x6FF5
    OR R0,R1 ; ahn8_input2.c:146      OR R0,R1
.org 0x6FF7
    BNE +3 ; ahn8_input2.c:147      BNE +3
.org 0x6FF9
    JMP 0x714C ; ahn8_input2.c:148      JMP L_31
.org 0x6FFC
    LDI16 RP0,0x0000 ; ahn8_input2.c:150      LDI16 RP0,0x0000
.org 0x7000
    ST16 [0x871D],RP0 ; ahn8_input2.c:151      ST16 [g_extended_4+0],RP0
.org 0x7004
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:153      LDXI16 RP0,[RP3+0]
.org 0x7007
    LDI16 RP1,0x0011 ; ahn8_input2.c:154      LDI16 RP1,0x0011
.org 0x700B
    CMP16 RP0,RP1 ; ahn8_input2.c:155      CMP16 RP0,RP1
.org 0x700D
    BNE +43 ; ahn8_input2.c:156      BNE L_34
.org 0x700F
    LD16 RP0,[0x871B] ; ahn8_input2.c:158      LD16 RP0,[g_release_2]
.org 0x7013
    OR R0,R1 ; ahn8_input2.c:159      OR R0,R1
.org 0x7015
    BEQ +13 ; ahn8_input2.c:160      BEQ L_37
.org 0x7017
    LD16 RP0,[0x8725] ; ahn8_input2.c:162      LD16 RP0,[g_mods_12]
.org 0x701B
    ANDI R0,0xEF ; ahn8_input2.c:163      ANDI R0,239
.org 0x701E
    ST16 [0x8725],RP0 ; ahn8_input2.c:164      ST16 [g_mods_12+0],RP0
.org 0x7022
    JR +11 ; ahn8_input2.c:165      JR L_38
.org 0x7024
    LD16 RP0,[0x8725] ; ahn8_input2.c:167      LD16 RP0,[g_mods_12]
.org 0x7028
    ORI R0,0x10 ; ahn8_input2.c:168      ORI R0,16
.org 0x702B
    ST16 [0x8725],RP0 ; ahn8_input2.c:169      ST16 [g_mods_12+0],RP0
.org 0x702F
    LDI16 RP0,0x0000 ; ahn8_input2.c:171      LDI16 RP0,0x0000
.org 0x7033
    ST16 [0x871B],RP0 ; ahn8_input2.c:172      ST16 [g_release_2+0],RP0
.org 0x7037
    JMP 0x7C02 ; ahn8_input2.c:173      JMP L_14
.org 0x703A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:177      LDXI16 RP0,[RP3+0]
.org 0x703D
    LDI16 RP1,0x0014 ; ahn8_input2.c:178      LDI16 RP1,0x0014
.org 0x7041
    CMP16 RP0,RP1 ; ahn8_input2.c:179      CMP16 RP0,RP1
.org 0x7043
    BNE +43 ; ahn8_input2.c:180      BNE L_39
.org 0x7045
    LD16 RP0,[0x871B] ; ahn8_input2.c:182      LD16 RP0,[g_release_2]
.org 0x7049
    OR R0,R1 ; ahn8_input2.c:183      OR R0,R1
.org 0x704B
    BEQ +13 ; ahn8_input2.c:184      BEQ L_42
.org 0x704D
    LD16 RP0,[0x8725] ; ahn8_input2.c:186      LD16 RP0,[g_mods_12]
.org 0x7051
    ANDI R0,0xFB ; ahn8_input2.c:187      ANDI R0,251
.org 0x7054
    ST16 [0x8725],RP0 ; ahn8_input2.c:188      ST16 [g_mods_12+0],RP0
.org 0x7058
    JR +11 ; ahn8_input2.c:189      JR L_43
.org 0x705A
    LD16 RP0,[0x8725] ; ahn8_input2.c:191      LD16 RP0,[g_mods_12]
.org 0x705E
    ORI R0,0x04 ; ahn8_input2.c:192      ORI R0,4
.org 0x7061
    ST16 [0x8725],RP0 ; ahn8_input2.c:193      ST16 [g_mods_12+0],RP0
.org 0x7065
    LDI16 RP0,0x0000 ; ahn8_input2.c:195      LDI16 RP0,0x0000
.org 0x7069
    ST16 [0x871B],RP0 ; ahn8_input2.c:196      ST16 [g_release_2+0],RP0
.org 0x706D
    JMP 0x7C02 ; ahn8_input2.c:197      JMP L_14
.org 0x7070
    LD16 RP0,[0x871B] ; ahn8_input2.c:201      LD16 RP0,[g_release_2]
.org 0x7074
    OR R0,R1 ; ahn8_input2.c:202      OR R0,R1
.org 0x7076
    BEQ +11 ; ahn8_input2.c:203      BEQ L_44
.org 0x7078
    LDI16 RP0,0x0000 ; ahn8_input2.c:205      LDI16 RP0,0x0000
.org 0x707C
    ST16 [0x871B],RP0 ; ahn8_input2.c:206      ST16 [g_release_2+0],RP0
.org 0x7080
    JMP 0x7C02 ; ahn8_input2.c:207      JMP L_14
.org 0x7083
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:211      LDXI16 RP0,[RP3+0]
.org 0x7086
    LDI16 RP1,0x006B ; ahn8_input2.c:212      LDI16 RP1,0x006B
.org 0x708A
    CMP16 RP0,RP1 ; ahn8_input2.c:213      CMP16 RP0,RP1
.org 0x708C
    BNE +7 ; ahn8_input2.c:214      BNE L_47
.org 0x708E
    LDI16 RP0,0x0101 ; ahn8_input2.c:216      LDI16 RP0,0x0101
.org 0x7092
    JMP 0x7C09 ; ahn8_input2.c:217      JMP L_3
.org 0x7095
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:219      LDXI16 RP0,[RP3+0]
.org 0x7098
    LDI16 RP1,0x0074 ; ahn8_input2.c:220      LDI16 RP1,0x0074
.org 0x709C
    CMP16 RP0,RP1 ; ahn8_input2.c:221      CMP16 RP0,RP1
.org 0x709E
    BNE +7 ; ahn8_input2.c:222      BNE L_49
.org 0x70A0
    LDI16 RP0,0x0102 ; ahn8_input2.c:224      LDI16 RP0,0x0102
.org 0x70A4
    JMP 0x7C09 ; ahn8_input2.c:225      JMP L_3
.org 0x70A7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:228      LDXI16 RP0,[RP3+0]
.org 0x70AA
    LDI16 RP1,0x0075 ; ahn8_input2.c:229      LDI16 RP1,0x0075
.org 0x70AE
    CMP16 RP0,RP1 ; ahn8_input2.c:230      CMP16 RP0,RP1
.org 0x70B0
    BNE +7 ; ahn8_input2.c:231      BNE L_51
.org 0x70B2
    LDI16 RP0,0x0103 ; ahn8_input2.c:233      LDI16 RP0,0x0103
.org 0x70B6
    JMP 0x7C09 ; ahn8_input2.c:234      JMP L_3
.org 0x70B9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:236      LDXI16 RP0,[RP3+0]
.org 0x70BC
    LDI16 RP1,0x0072 ; ahn8_input2.c:237      LDI16 RP1,0x0072
.org 0x70C0
    CMP16 RP0,RP1 ; ahn8_input2.c:238      CMP16 RP0,RP1
.org 0x70C2
    BNE +7 ; ahn8_input2.c:239      BNE L_53
.org 0x70C4
    LDI16 RP0,0x0104 ; ahn8_input2.c:241      LDI16 RP0,0x0104
.org 0x70C8
    JMP 0x7C09 ; ahn8_input2.c:242      JMP L_3
.org 0x70CB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:245      LDXI16 RP0,[RP3+0]
.org 0x70CE
    LDI16 RP1,0x006C ; ahn8_input2.c:246      LDI16 RP1,0x006C
.org 0x70D2
    CMP16 RP0,RP1 ; ahn8_input2.c:247      CMP16 RP0,RP1
.org 0x70D4
    BNE +7 ; ahn8_input2.c:248      BNE L_55
.org 0x70D6
    LDI16 RP0,0x0105 ; ahn8_input2.c:250      LDI16 RP0,0x0105
.org 0x70DA
    JMP 0x7C09 ; ahn8_input2.c:251      JMP L_3
.org 0x70DD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:253      LDXI16 RP0,[RP3+0]
.org 0x70E0
    LDI16 RP1,0x0069 ; ahn8_input2.c:254      LDI16 RP1,0x0069
.org 0x70E4
    CMP16 RP0,RP1 ; ahn8_input2.c:255      CMP16 RP0,RP1
.org 0x70E6
    BNE +7 ; ahn8_input2.c:256      BNE L_57
.org 0x70E8
    LDI16 RP0,0x0106 ; ahn8_input2.c:258      LDI16 RP0,0x0106
.org 0x70EC
    JMP 0x7C09 ; ahn8_input2.c:259      JMP L_3
.org 0x70EF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:262      LDXI16 RP0,[RP3+0]
.org 0x70F2
    LDI16 RP1,0x0070 ; ahn8_input2.c:263      LDI16 RP1,0x0070
.org 0x70F6
    CMP16 RP0,RP1 ; ahn8_input2.c:264      CMP16 RP0,RP1
.org 0x70F8
    BNE +7 ; ahn8_input2.c:265      BNE L_59
.org 0x70FA
    LDI16 RP0,0x010B ; ahn8_input2.c:267      LDI16 RP0,0x010B
.org 0x70FE
    JMP 0x7C09 ; ahn8_input2.c:268      JMP L_3
.org 0x7101
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:270      LDXI16 RP0,[RP3+0]
.org 0x7104
    LDI16 RP1,0x007D ; ahn8_input2.c:271      LDI16 RP1,0x007D
.org 0x7108
    CMP16 RP0,RP1 ; ahn8_input2.c:272      CMP16 RP0,RP1
.org 0x710A
    BNE +7 ; ahn8_input2.c:273      BNE L_61
.org 0x710C
    LDI16 RP0,0x010C ; ahn8_input2.c:275      LDI16 RP0,0x010C
.org 0x7110
    JMP 0x7C09 ; ahn8_input2.c:276      JMP L_3
.org 0x7113
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:278      LDXI16 RP0,[RP3+0]
.org 0x7116
    LDI16 RP1,0x007A ; ahn8_input2.c:279      LDI16 RP1,0x007A
.org 0x711A
    CMP16 RP0,RP1 ; ahn8_input2.c:280      CMP16 RP0,RP1
.org 0x711C
    BNE +7 ; ahn8_input2.c:281      BNE L_63
.org 0x711E
    LDI16 RP0,0x010D ; ahn8_input2.c:283      LDI16 RP0,0x010D
.org 0x7122
    JMP 0x7C09 ; ahn8_input2.c:284      JMP L_3
.org 0x7125
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:287      LDXI16 RP0,[RP3+0]
.org 0x7128
    LDI16 RP1,0x0071 ; ahn8_input2.c:288      LDI16 RP1,0x0071
.org 0x712C
    CMP16 RP0,RP1 ; ahn8_input2.c:289      CMP16 RP0,RP1
.org 0x712E
    BNE +7 ; ahn8_input2.c:290      BNE L_65
.org 0x7130
    LDI16 RP0,0x0107 ; ahn8_input2.c:292      LDI16 RP0,0x0107
.org 0x7134
    JMP 0x7C09 ; ahn8_input2.c:293      JMP L_3
.org 0x7137
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:295      LDXI16 RP0,[RP3+0]
.org 0x713A
    LDI16 RP1,0x005A ; ahn8_input2.c:296      LDI16 RP1,0x005A
.org 0x713E
    CMP16 RP0,RP1 ; ahn8_input2.c:297      CMP16 RP0,RP1
.org 0x7140
    BNE +7 ; ahn8_input2.c:298      BNE L_67
.org 0x7142
    LDI16 RP0,0x000A ; ahn8_input2.c:300      LDI16 RP0,0x000A
.org 0x7146
    JMP 0x7C09 ; ahn8_input2.c:301      JMP L_3
.org 0x7149
    JMP 0x7C02 ; ahn8_input2.c:304      JMP L_14
.org 0x714C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:308      LDXI16 RP0,[RP3+0]
.org 0x714F
    LDI16 RP1,0x0012 ; ahn8_input2.c:309      LDI16 RP1,0x0012
.org 0x7153
    CMP16 RP0,RP1 ; ahn8_input2.c:310      CMP16 RP0,RP1
.org 0x7155
    BEQ +31 ; ahn8_input2.c:311      BEQ L_71
.org 0x7157
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:313      LDXI16 RP0,[RP3+0]
.org 0x715A
    LDI16 RP1,0x0059 ; ahn8_input2.c:314      LDI16 RP1,0x0059
.org 0x715E
    CMP16 RP0,RP1 ; ahn8_input2.c:315      CMP16 RP0,RP1
.org 0x7160
    LDI16 RP0,0x0001 ; ahn8_input2.c:316      LDI16 RP0,1
.org 0x7164
    BEQ +4 ; ahn8_input2.c:317      BEQ +4
.org 0x7166
    LDI16 RP0,0x0000 ; ahn8_input2.c:318      LDI16 RP0,0
.org 0x716A
    OR R0,R1 ; ahn8_input2.c:319      OR R0,R1
.org 0x716C
    LDI16 RP0,0x0000 ; ahn8_input2.c:320      LDI16 RP0,0
.org 0x7170
    BEQ +2 ; ahn8_input2.c:321      BEQ +2
.org 0x7172
    INC16 RP0 ; ahn8_input2.c:322      INC16 RP0
.org 0x7174
    JR +4 ; ahn8_input2.c:323      JR L_72
.org 0x7176
    LDI16 RP0,0x0001 ; ahn8_input2.c:325      LDI16 RP0,1
.org 0x717A
    OR R0,R1 ; ahn8_input2.c:327      OR R0,R1
.org 0x717C
    BEQ +85 ; ahn8_input2.c:328      BEQ L_69
.org 0x717E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:331      LDXI16 RP0,[RP3+0]
.org 0x7181
    LDI16 RP1,0x0012 ; ahn8_input2.c:332      LDI16 RP1,0x0012
.org 0x7185
    CMP16 RP0,RP1 ; ahn8_input2.c:333      CMP16 RP0,RP1
.org 0x7187
    BNE +6 ; ahn8_input2.c:334      BNE L_74
.org 0x7189
    LDI16 RP0,0x0001 ; ahn8_input2.c:336      LDI16 RP0,0x0001
.org 0x718D
    JR +4 ; ahn8_input2.c:337      JR L_75
.org 0x718F
    LDI16 RP0,0x0002 ; ahn8_input2.c:339      LDI16 RP0,0x0002
.org 0x7193
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:341      STXI16 [RP3+2],RP0
.org 0x7196
    LD16 RP0,[0x871B] ; ahn8_input2.c:342      LD16 RP0,[g_release_2]
.org 0x719A
    OR R0,R1 ; ahn8_input2.c:343      OR R0,R1
.org 0x719C
    BEQ +27 ; ahn8_input2.c:344      BEQ L_76
.org 0x719E
    LD16 RP0,[0x8719] ; ahn8_input2.c:346      LD16 RP0,[g_shift_0]
.org 0x71A2
    PUSH16 RP0 ; ahn8_input2.c:347      PUSH16 RP0
.org 0x71A4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:348      LDXI16 RP0,[RP3+2]
.org 0x71A7
    NOT R0 ; ahn8_input2.c:349      NOT R0
.org 0x71A9
    NOT R1 ; ahn8_input2.c:350      NOT R1
.org 0x71AB
    MOV16 RP1,RP0 ; ahn8_input2.c:351      MOV16 RP1,RP0
.org 0x71AD
    POP16 RP0 ; ahn8_input2.c:352      POP16 RP0
.org 0x71AF
    AND R0,R2 ; ahn8_input2.c:353      AND R0,R2
.org 0x71B1
    AND R1,R3 ; ahn8_input2.c:354      AND R1,R3
.org 0x71B3
    ST16 [0x8719],RP0 ; ahn8_input2.c:355      ST16 [g_shift_0+0],RP0
.org 0x71B7
    JR +15 ; ahn8_input2.c:356      JR L_77
.org 0x71B9
    LD16 RP0,[0x8719] ; ahn8_input2.c:358      LD16 RP0,[g_shift_0]
.org 0x71BD
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:359      LDXI16 RP1,[RP3+2]
.org 0x71C0
    OR R0,R2 ; ahn8_input2.c:360      OR R0,R2
.org 0x71C2
    OR R1,R3 ; ahn8_input2.c:361      OR R1,R3
.org 0x71C4
    ST16 [0x8719],RP0 ; ahn8_input2.c:362      ST16 [g_shift_0+0],RP0
.org 0x71C8
    LDI16 RP0,0x0000 ; ahn8_input2.c:365      LDI16 RP0,0x0000
.org 0x71CC
    ST16 [0x871B],RP0 ; ahn8_input2.c:366      ST16 [g_release_2+0],RP0
.org 0x71D0
    JMP 0x7C02 ; ahn8_input2.c:367      JMP L_14
.org 0x71D3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:371      LDXI16 RP0,[RP3+0]
.org 0x71D6
    LDI16 RP1,0x0014 ; ahn8_input2.c:372      LDI16 RP1,0x0014
.org 0x71DA
    CMP16 RP0,RP1 ; ahn8_input2.c:373      CMP16 RP0,RP1
.org 0x71DC
    BEQ +31 ; ahn8_input2.c:374      BEQ L_80
.org 0x71DE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:376      LDXI16 RP0,[RP3+0]
.org 0x71E1
    LDI16 RP1,0x0011 ; ahn8_input2.c:377      LDI16 RP1,0x0011
.org 0x71E5
    CMP16 RP0,RP1 ; ahn8_input2.c:378      CMP16 RP0,RP1
.org 0x71E7
    LDI16 RP0,0x0001 ; ahn8_input2.c:379      LDI16 RP0,1
.org 0x71EB
    BEQ +4 ; ahn8_input2.c:380      BEQ +4
.org 0x71ED
    LDI16 RP0,0x0000 ; ahn8_input2.c:381      LDI16 RP0,0
.org 0x71F1
    OR R0,R1 ; ahn8_input2.c:382      OR R0,R1
.org 0x71F3
    LDI16 RP0,0x0000 ; ahn8_input2.c:383      LDI16 RP0,0
.org 0x71F7
    BEQ +2 ; ahn8_input2.c:384      BEQ +2
.org 0x71F9
    INC16 RP0 ; ahn8_input2.c:385      INC16 RP0
.org 0x71FB
    JR +4 ; ahn8_input2.c:386      JR L_81
.org 0x71FD
    LDI16 RP0,0x0001 ; ahn8_input2.c:388      LDI16 RP0,1
.org 0x7201
    OR R0,R1 ; ahn8_input2.c:390      OR R0,R1
.org 0x7203
    BEQ +85 ; ahn8_input2.c:391      BEQ L_78
.org 0x7205
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:393      LDXI16 RP0,[RP3+0]
.org 0x7208
    LDI16 RP1,0x0014 ; ahn8_input2.c:394      LDI16 RP1,0x0014
.org 0x720C
    CMP16 RP0,RP1 ; ahn8_input2.c:395      CMP16 RP0,RP1
.org 0x720E
    BNE +6 ; ahn8_input2.c:396      BNE L_83
.org 0x7210
    LDI16 RP0,0x0004 ; ahn8_input2.c:398      LDI16 RP0,0x0004
.org 0x7214
    JR +4 ; ahn8_input2.c:399      JR L_84
.org 0x7216
    LDI16 RP0,0x0008 ; ahn8_input2.c:401      LDI16 RP0,0x0008
.org 0x721A
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:403      STXI16 [RP3+2],RP0
.org 0x721D
    LD16 RP0,[0x871B] ; ahn8_input2.c:404      LD16 RP0,[g_release_2]
.org 0x7221
    OR R0,R1 ; ahn8_input2.c:405      OR R0,R1
.org 0x7223
    BEQ +27 ; ahn8_input2.c:406      BEQ L_85
.org 0x7225
    LD16 RP0,[0x8725] ; ahn8_input2.c:408      LD16 RP0,[g_mods_12]
.org 0x7229
    PUSH16 RP0 ; ahn8_input2.c:409      PUSH16 RP0
.org 0x722B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:410      LDXI16 RP0,[RP3+2]
.org 0x722E
    NOT R0 ; ahn8_input2.c:411      NOT R0
.org 0x7230
    NOT R1 ; ahn8_input2.c:412      NOT R1
.org 0x7232
    MOV16 RP1,RP0 ; ahn8_input2.c:413      MOV16 RP1,RP0
.org 0x7234
    POP16 RP0 ; ahn8_input2.c:414      POP16 RP0
.org 0x7236
    AND R0,R2 ; ahn8_input2.c:415      AND R0,R2
.org 0x7238
    AND R1,R3 ; ahn8_input2.c:416      AND R1,R3
.org 0x723A
    ST16 [0x8725],RP0 ; ahn8_input2.c:417      ST16 [g_mods_12+0],RP0
.org 0x723E
    JR +15 ; ahn8_input2.c:418      JR L_86
.org 0x7240
    LD16 RP0,[0x8725] ; ahn8_input2.c:420      LD16 RP0,[g_mods_12]
.org 0x7244
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:421      LDXI16 RP1,[RP3+2]
.org 0x7247
    OR R0,R2 ; ahn8_input2.c:422      OR R0,R2
.org 0x7249
    OR R1,R3 ; ahn8_input2.c:423      OR R1,R3
.org 0x724B
    ST16 [0x8725],RP0 ; ahn8_input2.c:424      ST16 [g_mods_12+0],RP0
.org 0x724F
    LDI16 RP0,0x0000 ; ahn8_input2.c:426      LDI16 RP0,0x0000
.org 0x7253
    ST16 [0x871B],RP0 ; ahn8_input2.c:427      ST16 [g_release_2+0],RP0
.org 0x7257
    JMP 0x7C02 ; ahn8_input2.c:428      JMP L_14
.org 0x725A
    LD16 RP0,[0x871B] ; ahn8_input2.c:432      LD16 RP0,[g_release_2]
.org 0x725E
    OR R0,R1 ; ahn8_input2.c:433      OR R0,R1
.org 0x7260
    BEQ +11 ; ahn8_input2.c:434      BEQ L_87
.org 0x7262
    LDI16 RP0,0x0000 ; ahn8_input2.c:436      LDI16 RP0,0x0000
.org 0x7266
    ST16 [0x871B],RP0 ; ahn8_input2.c:437      ST16 [g_release_2+0],RP0
.org 0x726A
    JMP 0x7C02 ; ahn8_input2.c:438      JMP L_14
.org 0x726D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:442      LDXI16 RP0,[RP3+0]
.org 0x7270
    LDI16 RP1,0x0058 ; ahn8_input2.c:443      LDI16 RP1,0x0058
.org 0x7274
    CMP16 RP0,RP1 ; ahn8_input2.c:444      CMP16 RP0,RP1
.org 0x7276
    BNE +21 ; ahn8_input2.c:445      BNE L_90
.org 0x7278
    LD16 RP0,[0x871F] ; ahn8_input2.c:447      LD16 RP0,[g_caps_6]
.org 0x727C
    OR R0,R1 ; ahn8_input2.c:448      OR R0,R1
.org 0x727E
    LDI16 RP0,0x0000 ; ahn8_input2.c:449      LDI16 RP0,0
.org 0x7282
    BNE +2 ; ahn8_input2.c:450      BNE +2
.org 0x7284
    INC16 RP0 ; ahn8_input2.c:451      INC16 RP0
.org 0x7286
    ST16 [0x871F],RP0 ; ahn8_input2.c:452      ST16 [g_caps_6+0],RP0
.org 0x728A
    JMP 0x7C02 ; ahn8_input2.c:453      JMP L_14
.org 0x728D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:457      LDXI16 RP0,[RP3+0]
.org 0x7290
    LDI16 RP1,0x0005 ; ahn8_input2.c:458      LDI16 RP1,0x0005
.org 0x7294
    CMP16 RP0,RP1 ; ahn8_input2.c:459      CMP16 RP0,RP1
.org 0x7296
    BNE +7 ; ahn8_input2.c:460      BNE L_93
.org 0x7298
    LDI16 RP0,0x0109 ; ahn8_input2.c:462      LDI16 RP0,0x0109
.org 0x729C
    JMP 0x7C09 ; ahn8_input2.c:463      JMP L_3
.org 0x729F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:465      LDXI16 RP0,[RP3+0]
.org 0x72A2
    LDI16 RP1,0x0004 ; ahn8_input2.c:466      LDI16 RP1,0x0004
.org 0x72A6
    CMP16 RP0,RP1 ; ahn8_input2.c:467      CMP16 RP0,RP1
.org 0x72A8
    BNE +7 ; ahn8_input2.c:468      BNE L_95
.org 0x72AA
    LDI16 RP0,0x010A ; ahn8_input2.c:470      LDI16 RP0,0x010A
.org 0x72AE
    JMP 0x7C09 ; ahn8_input2.c:471      JMP L_3
.org 0x72B1
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:474      LDXI16 RP0,[RP3+0]
.org 0x72B4
    LDI16 RP1,0x0006 ; ahn8_input2.c:475      LDI16 RP1,0x0006
.org 0x72B8
    CMP16 RP0,RP1 ; ahn8_input2.c:476      CMP16 RP0,RP1
.org 0x72BA
    BNE +7 ; ahn8_input2.c:477      BNE L_97
.org 0x72BC
    LDI16 RP0,0x0108 ; ahn8_input2.c:479      LDI16 RP0,0x0108
.org 0x72C0
    JMP 0x7C09 ; ahn8_input2.c:480      JMP L_3
.org 0x72C3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:483      LDXI16 RP0,[RP3+0]
.org 0x72C6
    LDI16 RP1,0x000D ; ahn8_input2.c:484      LDI16 RP1,0x000D
.org 0x72CA
    CMP16 RP0,RP1 ; ahn8_input2.c:485      CMP16 RP0,RP1
.org 0x72CC
    BNE +7 ; ahn8_input2.c:486      BNE L_99
.org 0x72CE
    LDI16 RP0,0x0009 ; ahn8_input2.c:488      LDI16 RP0,0x0009
.org 0x72D2
    JMP 0x7C09 ; ahn8_input2.c:489      JMP L_3
.org 0x72D5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:492      LDXI16 RP0,[RP3+0]
.org 0x72D8
    LDI16 RP1,0x005A ; ahn8_input2.c:493      LDI16 RP1,0x005A
.org 0x72DC
    CMP16 RP0,RP1 ; ahn8_input2.c:494      CMP16 RP0,RP1
.org 0x72DE
    BNE +7 ; ahn8_input2.c:495      BNE L_101
.org 0x72E0
    LDI16 RP0,0x000A ; ahn8_input2.c:497      LDI16 RP0,0x000A
.org 0x72E4
    JMP 0x7C09 ; ahn8_input2.c:498      JMP L_3
.org 0x72E7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:501      LDXI16 RP0,[RP3+0]
.org 0x72EA
    LDI16 RP1,0x0066 ; ahn8_input2.c:502      LDI16 RP1,0x0066
.org 0x72EE
    CMP16 RP0,RP1 ; ahn8_input2.c:503      CMP16 RP0,RP1
.org 0x72F0
    BNE +7 ; ahn8_input2.c:504      BNE L_103
.org 0x72F2
    LDI16 RP0,0x0008 ; ahn8_input2.c:506      LDI16 RP0,0x0008
.org 0x72F6
    JMP 0x7C09 ; ahn8_input2.c:507      JMP L_3
.org 0x72F9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:510      LDXI16 RP0,[RP3+0]
.org 0x72FC
    LDI16 RP1,0x0076 ; ahn8_input2.c:511      LDI16 RP1,0x0076
.org 0x7300
    CMP16 RP0,RP1 ; ahn8_input2.c:512      CMP16 RP0,RP1
.org 0x7302
    BNE +7 ; ahn8_input2.c:513      BNE L_105
.org 0x7304
    LDI16 RP0,0x001B ; ahn8_input2.c:515      LDI16 RP0,0x001B
.org 0x7308
    JMP 0x7C09 ; ahn8_input2.c:516      JMP L_3
.org 0x730B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:519      LDXI16 RP0,[RP3+0]
.org 0x730E
    LDI16 RP1,0x0080 ; ahn8_input2.c:520      LDI16 RP1,0x0080
.org 0x7312
    CMP16 RP0,RP1 ; ahn8_input2.c:521      CMP16 RP0,RP1
.org 0x7314
    BLO +3 ; ahn8_input2.c:522      BLO L_107
.org 0x7316
    JMP 0x7C02 ; ahn8_input2.c:524      JMP L_14
.org 0x7319
    LDI16 RP0,0x872B ; ahn8_input2.c:527      LDI16 RP0,g_normal_18
.org 0x731D
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:528      LDXI16 RP1,[RP3+0]
.org 0x7320
    ADD16 RP0,RP1 ; ahn8_input2.c:529      ADD16 RP0,RP1
.org 0x7322
    LDX R0,[RP0] ; ahn8_input2.c:530      LDX R0,[RP0]
.org 0x7324
    LDI R1,0x00 ; ahn8_input2.c:531      LDI R1,0
.org 0x7327
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:532      STXI16 [RP3+2],RP0
.org 0x732A
    LD16 RP0,[0x8723] ; ahn8_input2.c:534      LD16 RP0,[g_layout_10]
.org 0x732E
    LDI16 RP1,0x0002 ; ahn8_input2.c:535      LDI16 RP1,0x0002
.org 0x7332
    CMP16 RP0,RP1 ; ahn8_input2.c:536      CMP16 RP0,RP1
.org 0x7334
    BNE +58 ; ahn8_input2.c:537      BNE L_111
.org 0x7336
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:539      LDXI16 RP0,[RP3+0]
.org 0x7339
    LDI16 RP1,0x001A ; ahn8_input2.c:540      LDI16 RP1,0x001A
.org 0x733D
    CMP16 RP0,RP1 ; ahn8_input2.c:541      CMP16 RP0,RP1
.org 0x733F
    BEQ +31 ; ahn8_input2.c:542      BEQ L_113
.org 0x7341
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:544      LDXI16 RP0,[RP3+0]
.org 0x7344
    LDI16 RP1,0x0035 ; ahn8_input2.c:545      LDI16 RP1,0x0035
.org 0x7348
    CMP16 RP0,RP1 ; ahn8_input2.c:546      CMP16 RP0,RP1
.org 0x734A
    LDI16 RP0,0x0001 ; ahn8_input2.c:547      LDI16 RP0,1
.org 0x734E
    BEQ +4 ; ahn8_input2.c:548      BEQ +4
.org 0x7350
    LDI16 RP0,0x0000 ; ahn8_input2.c:549      LDI16 RP0,0
.org 0x7354
    OR R0,R1 ; ahn8_input2.c:550      OR R0,R1
.org 0x7356
    LDI16 RP0,0x0000 ; ahn8_input2.c:551      LDI16 RP0,0
.org 0x735A
    BEQ +2 ; ahn8_input2.c:552      BEQ +2
.org 0x735C
    INC16 RP0 ; ahn8_input2.c:553      INC16 RP0
.org 0x735E
    JR +4 ; ahn8_input2.c:554      JR L_114
.org 0x7360
    LDI16 RP0,0x0001 ; ahn8_input2.c:556      LDI16 RP0,1
.org 0x7364
    OR R0,R1 ; ahn8_input2.c:558      OR R0,R1
.org 0x7366
    LDI16 RP0,0x0000 ; ahn8_input2.c:559      LDI16 RP0,0
.org 0x736A
    BEQ +2 ; ahn8_input2.c:560      BEQ +2
.org 0x736C
    INC16 RP0 ; ahn8_input2.c:561      INC16 RP0
.org 0x736E
    JR +4 ; ahn8_input2.c:562      JR L_112
.org 0x7370
    LDI16 RP0,0x0000 ; ahn8_input2.c:564      LDI16 RP0,0
.org 0x7374
    OR R0,R1 ; ahn8_input2.c:566      OR R0,R1
.org 0x7376
    BEQ +24 ; ahn8_input2.c:567      BEQ L_109
.org 0x7378
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:569      LDXI16 RP0,[RP3+0]
.org 0x737B
    LDI16 RP1,0x001A ; ahn8_input2.c:570      LDI16 RP1,0x001A
.org 0x737F
    CMP16 RP0,RP1 ; ahn8_input2.c:571      CMP16 RP0,RP1
.org 0x7381
    BNE +6 ; ahn8_input2.c:572      BNE L_115
.org 0x7383
    LDI16 RP0,0x0079 ; ahn8_input2.c:574      LDI16 RP0,0x0079
.org 0x7387
    JR +4 ; ahn8_input2.c:575      JR L_116
.org 0x7389
    LDI16 RP0,0x007A ; ahn8_input2.c:577      LDI16 RP0,0x007A
.org 0x738D
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:579      STXI16 [RP3+2],RP0
.org 0x7390
    LD16 RP0,[0x8723] ; ahn8_input2.c:582      LD16 RP0,[g_layout_10]
.org 0x7394
    LDI16 RP1,0x0001 ; ahn8_input2.c:583      LDI16 RP1,0x0001
.org 0x7398
    CMP16 RP0,RP1 ; ahn8_input2.c:584      CMP16 RP0,RP1
.org 0x739A
    BEQ +3 ; ahn8_input2.c:585      BEQ +3
.org 0x739C
    JMP 0x7679 ; ahn8_input2.c:586      JMP L_117
.org 0x739F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:588      LDXI16 RP0,[RP3+0]
.org 0x73A2
    LDI16 RP1,0x004C ; ahn8_input2.c:589      LDI16 RP1,0x004C
.org 0x73A6
    CMP16 RP0,RP1 ; ahn8_input2.c:590      CMP16 RP0,RP1
.org 0x73A8
    BNE +41 ; ahn8_input2.c:591      BNE L_120
.org 0x73AA
    LD16 RP0,[0x8719] ; ahn8_input2.c:593      LD16 RP0,[g_shift_0]
.org 0x73AE
    LDI16 RP1,0x0000 ; ahn8_input2.c:594      LDI16 RP1,0x0000
.org 0x73B2
    CMP16 RP0,RP1 ; ahn8_input2.c:595      CMP16 RP0,RP1
.org 0x73B4
    LDI16 RP0,0x0001 ; ahn8_input2.c:596      LDI16 RP0,1
.org 0x73B8
    BNE +4 ; ahn8_input2.c:597      BNE +4
.org 0x73BA
    LDI16 RP0,0x0000 ; ahn8_input2.c:598      LDI16 RP0,0
.org 0x73BE
    LD16 RP1,[0x871F] ; ahn8_input2.c:599      LD16 RP1,[g_caps_6]
.org 0x73C2
    CMP16 RP0,RP1 ; ahn8_input2.c:600      CMP16 RP0,RP1
.org 0x73C4
    BEQ +6 ; ahn8_input2.c:601      BEQ L_122
.org 0x73C6
    LDI16 RP0,0x00D1 ; ahn8_input2.c:603      LDI16 RP0,0x00D1
.org 0x73CA
    JR +4 ; ahn8_input2.c:604      JR L_123
.org 0x73CC
    LDI16 RP0,0x00F1 ; ahn8_input2.c:606      LDI16 RP0,0x00F1
.org 0x73D0
    JMP 0x7C09 ; ahn8_input2.c:608      JMP L_3
.org 0x73D3
    LD16 RP0,[0x8725] ; ahn8_input2.c:611      LD16 RP0,[g_mods_12]
.org 0x73D7
    ANDI R0,0x10 ; ahn8_input2.c:612      ANDI R0,16
.org 0x73DA
    LDI R1,0x00 ; ahn8_input2.c:613      LDI R1,0
.org 0x73DD
    OR R0,R1 ; ahn8_input2.c:614      OR R0,R1
.org 0x73DF
    BNE +3 ; ahn8_input2.c:615      BNE +3
.org 0x73E1
    JMP 0x7474 ; ahn8_input2.c:616      JMP L_124
.org 0x73E4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:618      LDXI16 RP0,[RP3+0]
.org 0x73E7
    LDI16 RP1,0x001E ; ahn8_input2.c:619      LDI16 RP1,0x001E
.org 0x73EB
    CMP16 RP0,RP1 ; ahn8_input2.c:620      CMP16 RP0,RP1
.org 0x73ED
    BNE +7 ; ahn8_input2.c:621      BNE L_127
.org 0x73EF
    LDI16 RP0,0x0040 ; ahn8_input2.c:623      LDI16 RP0,0x0040
.org 0x73F3
    JMP 0x7C09 ; ahn8_input2.c:624      JMP L_3
.org 0x73F6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:626      LDXI16 RP0,[RP3+0]
.org 0x73F9
    LDI16 RP1,0x0026 ; ahn8_input2.c:627      LDI16 RP1,0x0026
.org 0x73FD
    CMP16 RP0,RP1 ; ahn8_input2.c:628      CMP16 RP0,RP1
.org 0x73FF
    BNE +7 ; ahn8_input2.c:629      BNE L_129
.org 0x7401
    LDI16 RP0,0x0023 ; ahn8_input2.c:631      LDI16 RP0,0x0023
.org 0x7405
    JMP 0x7C09 ; ahn8_input2.c:632      JMP L_3
.org 0x7408
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:634      LDXI16 RP0,[RP3+0]
.org 0x740B
    LDI16 RP1,0x0025 ; ahn8_input2.c:635      LDI16 RP1,0x0025
.org 0x740F
    CMP16 RP0,RP1 ; ahn8_input2.c:636      CMP16 RP0,RP1
.org 0x7411
    BNE +7 ; ahn8_input2.c:637      BNE L_131
.org 0x7413
    LDI16 RP0,0x007E ; ahn8_input2.c:639      LDI16 RP0,0x007E
.org 0x7417
    JMP 0x7C09 ; ahn8_input2.c:640      JMP L_3
.org 0x741A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:643      LDXI16 RP0,[RP3+0]
.org 0x741D
    LDI16 RP1,0x000E ; ahn8_input2.c:644      LDI16 RP1,0x000E
.org 0x7421
    CMP16 RP0,RP1 ; ahn8_input2.c:645      CMP16 RP0,RP1
.org 0x7423
    BNE +7 ; ahn8_input2.c:646      BNE L_133
.org 0x7425
    LDI16 RP0,0x005C ; ahn8_input2.c:648      LDI16 RP0,0x005C
.org 0x7429
    JMP 0x7C09 ; ahn8_input2.c:649      JMP L_3
.org 0x742C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:651      LDXI16 RP0,[RP3+0]
.org 0x742F
    LDI16 RP1,0x0054 ; ahn8_input2.c:652      LDI16 RP1,0x0054
.org 0x7433
    CMP16 RP0,RP1 ; ahn8_input2.c:653      CMP16 RP0,RP1
.org 0x7435
    BNE +7 ; ahn8_input2.c:654      BNE L_135
.org 0x7437
    LDI16 RP0,0x005B ; ahn8_input2.c:656      LDI16 RP0,0x005B
.org 0x743B
    JMP 0x7C09 ; ahn8_input2.c:657      JMP L_3
.org 0x743E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:659      LDXI16 RP0,[RP3+0]
.org 0x7441
    LDI16 RP1,0x005B ; ahn8_input2.c:660      LDI16 RP1,0x005B
.org 0x7445
    CMP16 RP0,RP1 ; ahn8_input2.c:661      CMP16 RP0,RP1
.org 0x7447
    BNE +7 ; ahn8_input2.c:662      BNE L_137
.org 0x7449
    LDI16 RP0,0x005D ; ahn8_input2.c:664      LDI16 RP0,0x005D
.org 0x744D
    JMP 0x7C09 ; ahn8_input2.c:665      JMP L_3
.org 0x7450
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:667      LDXI16 RP0,[RP3+0]
.org 0x7453
    LDI16 RP1,0x0052 ; ahn8_input2.c:668      LDI16 RP1,0x0052
.org 0x7457
    CMP16 RP0,RP1 ; ahn8_input2.c:669      CMP16 RP0,RP1
.org 0x7459
    BNE +7 ; ahn8_input2.c:670      BNE L_139
.org 0x745B
    LDI16 RP0,0x007B ; ahn8_input2.c:672      LDI16 RP0,0x007B
.org 0x745F
    JMP 0x7C09 ; ahn8_input2.c:673      JMP L_3
.org 0x7462
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:675      LDXI16 RP0,[RP3+0]
.org 0x7465
    LDI16 RP1,0x005D ; ahn8_input2.c:676      LDI16 RP1,0x005D
.org 0x7469
    CMP16 RP0,RP1 ; ahn8_input2.c:677      CMP16 RP0,RP1
.org 0x746B
    BNE +7 ; ahn8_input2.c:678      BNE L_141
.org 0x746D
    LDI16 RP0,0x007D ; ahn8_input2.c:680      LDI16 RP0,0x007D
.org 0x7471
    JMP 0x7C09 ; ahn8_input2.c:681      JMP L_3
.org 0x7474
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:686      LDXI16 RP0,[RP3+0]
.org 0x7477
    LDI16 RP1,0x0052 ; ahn8_input2.c:687      LDI16 RP1,0x0052
.org 0x747B
    CMP16 RP0,RP1 ; ahn8_input2.c:688      CMP16 RP0,RP1
.org 0x747D
    BNE +25 ; ahn8_input2.c:689      BNE L_143
.org 0x747F
    LD16 RP0,[0x8719] ; ahn8_input2.c:691      LD16 RP0,[g_shift_0]
.org 0x7483
    OR R0,R1 ; ahn8_input2.c:692      OR R0,R1
.org 0x7485
    BEQ +6 ; ahn8_input2.c:693      BEQ L_146
.org 0x7487
    LDI16 RP0,0x0002 ; ahn8_input2.c:695      LDI16 RP0,0x0002
.org 0x748B
    JR +4 ; ahn8_input2.c:696      JR L_147
.org 0x748D
    LDI16 RP0,0x0001 ; ahn8_input2.c:698      LDI16 RP0,0x0001
.org 0x7491
    ST16 [0x8727],RP0 ; ahn8_input2.c:700      ST16 [g_dead_14+0],RP0
.org 0x7495
    JMP 0x7C02 ; ahn8_input2.c:701      JMP L_14
.org 0x7498
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:705      LDXI16 RP0,[RP3+0]
.org 0x749B
    LDI16 RP1,0x0054 ; ahn8_input2.c:706      LDI16 RP1,0x0054
.org 0x749F
    CMP16 RP0,RP1 ; ahn8_input2.c:707      CMP16 RP0,RP1
.org 0x74A1
    BNE +25 ; ahn8_input2.c:708      BNE L_148
.org 0x74A3
    LD16 RP0,[0x8719] ; ahn8_input2.c:710      LD16 RP0,[g_shift_0]
.org 0x74A7
    OR R0,R1 ; ahn8_input2.c:711      OR R0,R1
.org 0x74A9
    BEQ +6 ; ahn8_input2.c:712      BEQ L_151
.org 0x74AB
    LDI16 RP0,0x0003 ; ahn8_input2.c:714      LDI16 RP0,0x0003
.org 0x74AF
    JR +4 ; ahn8_input2.c:715      JR L_152
.org 0x74B1
    LDI16 RP0,0x0004 ; ahn8_input2.c:717      LDI16 RP0,0x0004
.org 0x74B5
    ST16 [0x8727],RP0 ; ahn8_input2.c:719      ST16 [g_dead_14+0],RP0
.org 0x74B9
    JMP 0x7C02 ; ahn8_input2.c:720      JMP L_14
.org 0x74BC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:724      LDXI16 RP0,[RP3+0]
.org 0x74BF
    LDI16 RP1,0x005D ; ahn8_input2.c:725      LDI16 RP1,0x005D
.org 0x74C3
    CMP16 RP0,RP1 ; ahn8_input2.c:726      CMP16 RP0,RP1
.org 0x74C5
    BNE +41 ; ahn8_input2.c:727      BNE L_153
.org 0x74C7
    LD16 RP0,[0x8719] ; ahn8_input2.c:729      LD16 RP0,[g_shift_0]
.org 0x74CB
    LDI16 RP1,0x0000 ; ahn8_input2.c:730      LDI16 RP1,0x0000
.org 0x74CF
    CMP16 RP0,RP1 ; ahn8_input2.c:731      CMP16 RP0,RP1
.org 0x74D1
    LDI16 RP0,0x0001 ; ahn8_input2.c:732      LDI16 RP0,1
.org 0x74D5
    BNE +4 ; ahn8_input2.c:733      BNE +4
.org 0x74D7
    LDI16 RP0,0x0000 ; ahn8_input2.c:734      LDI16 RP0,0
.org 0x74DB
    LD16 RP1,[0x871F] ; ahn8_input2.c:735      LD16 RP1,[g_caps_6]
.org 0x74DF
    CMP16 RP0,RP1 ; ahn8_input2.c:736      CMP16 RP0,RP1
.org 0x74E1
    BEQ +6 ; ahn8_input2.c:737      BEQ L_155
.org 0x74E3
    LDI16 RP0,0x00C7 ; ahn8_input2.c:739      LDI16 RP0,0x00C7
.org 0x74E7
    JR +4 ; ahn8_input2.c:740      JR L_156
.org 0x74E9
    LDI16 RP0,0x00E7 ; ahn8_input2.c:742      LDI16 RP0,0x00E7
.org 0x74ED
    JMP 0x7C09 ; ahn8_input2.c:744      JMP L_3
.org 0x74F0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:747      LDXI16 RP0,[RP3+0]
.org 0x74F3
    LDI16 RP1,0x000E ; ahn8_input2.c:748      LDI16 RP1,0x000E
.org 0x74F7
    CMP16 RP0,RP1 ; ahn8_input2.c:749      CMP16 RP0,RP1
.org 0x74F9
    BNE +21 ; ahn8_input2.c:750      BNE L_157
.org 0x74FB
    LD16 RP0,[0x8719] ; ahn8_input2.c:752      LD16 RP0,[g_shift_0]
.org 0x74FF
    OR R0,R1 ; ahn8_input2.c:753      OR R0,R1
.org 0x7501
    BEQ +6 ; ahn8_input2.c:754      BEQ L_159
.org 0x7503
    LDI16 RP0,0x00AA ; ahn8_input2.c:756      LDI16 RP0,0x00AA
.org 0x7507
    JR +4 ; ahn8_input2.c:757      JR L_160
.org 0x7509
    LDI16 RP0,0x00BA ; ahn8_input2.c:759      LDI16 RP0,0x00BA
.org 0x750D
    JMP 0x7C09 ; ahn8_input2.c:761      JMP L_3
.org 0x7510
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:764      LDXI16 RP0,[RP3+0]
.org 0x7513
    LDI16 RP1,0x004E ; ahn8_input2.c:765      LDI16 RP1,0x004E
.org 0x7517
    CMP16 RP0,RP1 ; ahn8_input2.c:766      CMP16 RP0,RP1
.org 0x7519
    BNE +21 ; ahn8_input2.c:767      BNE L_161
.org 0x751B
    LD16 RP0,[0x8719] ; ahn8_input2.c:769      LD16 RP0,[g_shift_0]
.org 0x751F
    OR R0,R1 ; ahn8_input2.c:770      OR R0,R1
.org 0x7521
    BEQ +6 ; ahn8_input2.c:771      BEQ L_163
.org 0x7523
    LDI16 RP0,0x003F ; ahn8_input2.c:773      LDI16 RP0,0x003F
.org 0x7527
    JR +4 ; ahn8_input2.c:774      JR L_164
.org 0x7529
    LDI16 RP0,0x0027 ; ahn8_input2.c:776      LDI16 RP0,0x0027
.org 0x752D
    JMP 0x7C09 ; ahn8_input2.c:778      JMP L_3
.org 0x7530
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:781      LDXI16 RP0,[RP3+0]
.org 0x7533
    LDI16 RP1,0x0055 ; ahn8_input2.c:782      LDI16 RP1,0x0055
.org 0x7537
    CMP16 RP0,RP1 ; ahn8_input2.c:783      CMP16 RP0,RP1
.org 0x7539
    BNE +21 ; ahn8_input2.c:784      BNE L_165
.org 0x753B
    LD16 RP0,[0x8719] ; ahn8_input2.c:786      LD16 RP0,[g_shift_0]
.org 0x753F
    OR R0,R1 ; ahn8_input2.c:787      OR R0,R1
.org 0x7541
    BEQ +6 ; ahn8_input2.c:788      BEQ L_167
.org 0x7543
    LDI16 RP0,0x00BF ; ahn8_input2.c:790      LDI16 RP0,0x00BF
.org 0x7547
    JR +4 ; ahn8_input2.c:791      JR L_168
.org 0x7549
    LDI16 RP0,0x00A1 ; ahn8_input2.c:793      LDI16 RP0,0x00A1
.org 0x754D
    JMP 0x7C09 ; ahn8_input2.c:795      JMP L_3
.org 0x7550
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:798      LDXI16 RP0,[RP3+0]
.org 0x7553
    LDI16 RP1,0x005B ; ahn8_input2.c:799      LDI16 RP1,0x005B
.org 0x7557
    CMP16 RP0,RP1 ; ahn8_input2.c:800      CMP16 RP0,RP1
.org 0x7559
    BNE +21 ; ahn8_input2.c:801      BNE L_169
.org 0x755B
    LD16 RP0,[0x8719] ; ahn8_input2.c:803      LD16 RP0,[g_shift_0]
.org 0x755F
    OR R0,R1 ; ahn8_input2.c:804      OR R0,R1
.org 0x7561
    BEQ +6 ; ahn8_input2.c:805      BEQ L_171
.org 0x7563
    LDI16 RP0,0x002A ; ahn8_input2.c:807      LDI16 RP0,0x002A
.org 0x7567
    JR +4 ; ahn8_input2.c:808      JR L_172
.org 0x7569
    LDI16 RP0,0x002B ; ahn8_input2.c:810      LDI16 RP0,0x002B
.org 0x756D
    JMP 0x7C09 ; ahn8_input2.c:812      JMP L_3
.org 0x7570
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:815      LDXI16 RP0,[RP3+0]
.org 0x7573
    LDI16 RP1,0x0041 ; ahn8_input2.c:816      LDI16 RP1,0x0041
.org 0x7577
    CMP16 RP0,RP1 ; ahn8_input2.c:817      CMP16 RP0,RP1
.org 0x7579
    BNE +21 ; ahn8_input2.c:818      BNE L_173
.org 0x757B
    LD16 RP0,[0x8719] ; ahn8_input2.c:820      LD16 RP0,[g_shift_0]
.org 0x757F
    OR R0,R1 ; ahn8_input2.c:821      OR R0,R1
.org 0x7581
    BEQ +6 ; ahn8_input2.c:822      BEQ L_175
.org 0x7583
    LDI16 RP0,0x003B ; ahn8_input2.c:824      LDI16 RP0,0x003B
.org 0x7587
    JR +4 ; ahn8_input2.c:825      JR L_176
.org 0x7589
    LDI16 RP0,0x002C ; ahn8_input2.c:827      LDI16 RP0,0x002C
.org 0x758D
    JMP 0x7C09 ; ahn8_input2.c:829      JMP L_3
.org 0x7590
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:832      LDXI16 RP0,[RP3+0]
.org 0x7593
    LDI16 RP1,0x0049 ; ahn8_input2.c:833      LDI16 RP1,0x0049
.org 0x7597
    CMP16 RP0,RP1 ; ahn8_input2.c:834      CMP16 RP0,RP1
.org 0x7599
    BNE +21 ; ahn8_input2.c:835      BNE L_177
.org 0x759B
    LD16 RP0,[0x8719] ; ahn8_input2.c:837      LD16 RP0,[g_shift_0]
.org 0x759F
    OR R0,R1 ; ahn8_input2.c:838      OR R0,R1
.org 0x75A1
    BEQ +6 ; ahn8_input2.c:839      BEQ L_179
.org 0x75A3
    LDI16 RP0,0x003A ; ahn8_input2.c:841      LDI16 RP0,0x003A
.org 0x75A7
    JR +4 ; ahn8_input2.c:842      JR L_180
.org 0x75A9
    LDI16 RP0,0x002E ; ahn8_input2.c:844      LDI16 RP0,0x002E
.org 0x75AD
    JMP 0x7C09 ; ahn8_input2.c:846      JMP L_3
.org 0x75B0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:849      LDXI16 RP0,[RP3+0]
.org 0x75B3
    LDI16 RP1,0x004A ; ahn8_input2.c:850      LDI16 RP1,0x004A
.org 0x75B7
    CMP16 RP0,RP1 ; ahn8_input2.c:851      CMP16 RP0,RP1
.org 0x75B9
    BNE +21 ; ahn8_input2.c:852      BNE L_181
.org 0x75BB
    LD16 RP0,[0x8719] ; ahn8_input2.c:854      LD16 RP0,[g_shift_0]
.org 0x75BF
    OR R0,R1 ; ahn8_input2.c:855      OR R0,R1
.org 0x75C1
    BEQ +6 ; ahn8_input2.c:856      BEQ L_183
.org 0x75C3
    LDI16 RP0,0x005F ; ahn8_input2.c:858      LDI16 RP0,0x005F
.org 0x75C7
    JR +4 ; ahn8_input2.c:859      JR L_184
.org 0x75C9
    LDI16 RP0,0x002D ; ahn8_input2.c:861      LDI16 RP0,0x002D
.org 0x75CD
    JMP 0x7C09 ; ahn8_input2.c:863      JMP L_3
.org 0x75D0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:866      LDXI16 RP0,[RP3+0]
.org 0x75D3
    LDI16 RP1,0x0061 ; ahn8_input2.c:867      LDI16 RP1,0x0061
.org 0x75D7
    CMP16 RP0,RP1 ; ahn8_input2.c:868      CMP16 RP0,RP1
.org 0x75D9
    BNE +21 ; ahn8_input2.c:869      BNE L_185
.org 0x75DB
    LD16 RP0,[0x8719] ; ahn8_input2.c:871      LD16 RP0,[g_shift_0]
.org 0x75DF
    OR R0,R1 ; ahn8_input2.c:872      OR R0,R1
.org 0x75E1
    BEQ +6 ; ahn8_input2.c:873      BEQ L_187
.org 0x75E3
    LDI16 RP0,0x003E ; ahn8_input2.c:875      LDI16 RP0,0x003E
.org 0x75E7
    JR +4 ; ahn8_input2.c:876      JR L_188
.org 0x75E9
    LDI16 RP0,0x003C ; ahn8_input2.c:878      LDI16 RP0,0x003C
.org 0x75ED
    JMP 0x7C09 ; ahn8_input2.c:880      JMP L_3
.org 0x75F0
    LD16 RP0,[0x8719] ; ahn8_input2.c:883      LD16 RP0,[g_shift_0]
.org 0x75F4
    OR R0,R1 ; ahn8_input2.c:884      OR R0,R1
.org 0x75F6
    BNE +3 ; ahn8_input2.c:885      BNE +3
.org 0x75F8
    JMP 0x7679 ; ahn8_input2.c:886      JMP L_189
.org 0x75FB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:888      LDXI16 RP0,[RP3+0]
.org 0x75FE
    LDI16 RP1,0x001E ; ahn8_input2.c:889      LDI16 RP1,0x001E
.org 0x7602
    CMP16 RP0,RP1 ; ahn8_input2.c:890      CMP16 RP0,RP1
.org 0x7604
    BNE +7 ; ahn8_input2.c:891      BNE L_192
.org 0x7606
    LDI16 RP0,0x0022 ; ahn8_input2.c:893      LDI16 RP0,0x0022
.org 0x760A
    JMP 0x7C09 ; ahn8_input2.c:894      JMP L_3
.org 0x760D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:896      LDXI16 RP0,[RP3+0]
.org 0x7610
    LDI16 RP1,0x0026 ; ahn8_input2.c:897      LDI16 RP1,0x0026
.org 0x7614
    CMP16 RP0,RP1 ; ahn8_input2.c:898      CMP16 RP0,RP1
.org 0x7616
    BNE +7 ; ahn8_input2.c:899      BNE L_194
.org 0x7618
    LDI16 RP0,0x00B7 ; ahn8_input2.c:901      LDI16 RP0,0x00B7
.org 0x761C
    JMP 0x7C09 ; ahn8_input2.c:902      JMP L_3
.org 0x761F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:905      LDXI16 RP0,[RP3+0]
.org 0x7622
    LDI16 RP1,0x0036 ; ahn8_input2.c:906      LDI16 RP1,0x0036
.org 0x7626
    CMP16 RP0,RP1 ; ahn8_input2.c:907      CMP16 RP0,RP1
.org 0x7628
    BNE +7 ; ahn8_input2.c:908      BNE L_196
.org 0x762A
    LDI16 RP0,0x0026 ; ahn8_input2.c:910      LDI16 RP0,0x0026
.org 0x762E
    JMP 0x7C09 ; ahn8_input2.c:911      JMP L_3
.org 0x7631
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:913      LDXI16 RP0,[RP3+0]
.org 0x7634
    LDI16 RP1,0x003D ; ahn8_input2.c:914      LDI16 RP1,0x003D
.org 0x7638
    CMP16 RP0,RP1 ; ahn8_input2.c:915      CMP16 RP0,RP1
.org 0x763A
    BNE +7 ; ahn8_input2.c:916      BNE L_198
.org 0x763C
    LDI16 RP0,0x002F ; ahn8_input2.c:918      LDI16 RP0,0x002F
.org 0x7640
    JMP 0x7C09 ; ahn8_input2.c:919      JMP L_3
.org 0x7643
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:921      LDXI16 RP0,[RP3+0]
.org 0x7646
    LDI16 RP1,0x003E ; ahn8_input2.c:922      LDI16 RP1,0x003E
.org 0x764A
    CMP16 RP0,RP1 ; ahn8_input2.c:923      CMP16 RP0,RP1
.org 0x764C
    BNE +7 ; ahn8_input2.c:924      BNE L_200
.org 0x764E
    LDI16 RP0,0x0028 ; ahn8_input2.c:926      LDI16 RP0,0x0028
.org 0x7652
    JMP 0x7C09 ; ahn8_input2.c:927      JMP L_3
.org 0x7655
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:930      LDXI16 RP0,[RP3+0]
.org 0x7658
    LDI16 RP1,0x0046 ; ahn8_input2.c:931      LDI16 RP1,0x0046
.org 0x765C
    CMP16 RP0,RP1 ; ahn8_input2.c:932      CMP16 RP0,RP1
.org 0x765E
    BNE +7 ; ahn8_input2.c:933      BNE L_202
.org 0x7660
    LDI16 RP0,0x0029 ; ahn8_input2.c:935      LDI16 RP0,0x0029
.org 0x7664
    JMP 0x7C09 ; ahn8_input2.c:936      JMP L_3
.org 0x7667
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:938      LDXI16 RP0,[RP3+0]
.org 0x766A
    LDI16 RP1,0x0045 ; ahn8_input2.c:939      LDI16 RP1,0x0045
.org 0x766E
    CMP16 RP0,RP1 ; ahn8_input2.c:940      CMP16 RP0,RP1
.org 0x7670
    BNE +7 ; ahn8_input2.c:941      BNE L_204
.org 0x7672
    LDI16 RP0,0x003D ; ahn8_input2.c:943      LDI16 RP0,0x003D
.org 0x7676
    JMP 0x7C09 ; ahn8_input2.c:944      JMP L_3
.org 0x7679
    LD16 RP0,[0x8723] ; ahn8_input2.c:951      LD16 RP0,[g_layout_10]
.org 0x767D
    LDI16 RP1,0x0002 ; ahn8_input2.c:952      LDI16 RP1,0x0002
.org 0x7681
    CMP16 RP0,RP1 ; ahn8_input2.c:953      CMP16 RP0,RP1
.org 0x7683
    BEQ +3 ; ahn8_input2.c:954      BEQ +3
.org 0x7685
    JMP 0x77C5 ; ahn8_input2.c:955      JMP L_206
.org 0x7688
    LDI16 RP0,0x0000 ; ahn8_input2.c:957      LDI16 RP0,0x0000
.org 0x768C
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:958      STXI16 [RP3+6],RP0
.org 0x768F
    LDI16 RP0,0x0000 ; ahn8_input2.c:960      LDI16 RP0,0x0000
.org 0x7693
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:961      STXI16 [RP3+8],RP0
.org 0x7696
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:964      LDXI16 RP0,[RP3+0]
.org 0x7699
    LDI16 RP1,0x0061 ; ahn8_input2.c:965      LDI16 RP1,0x0061
.org 0x769D
    CMP16 RP0,RP1 ; ahn8_input2.c:966      CMP16 RP0,RP1
.org 0x769F
    BNE +14 ; ahn8_input2.c:967      BNE L_211
.org 0x76A1
    LDI16 RP0,0x00ED ; ahn8_input2.c:969      LDI16 RP0,0x00ED
.org 0x76A5
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:970      STXI16 [RP3+6],RP0
.org 0x76A8
    LDI16 RP0,0x00CD ; ahn8_input2.c:971      LDI16 RP0,0x00CD
.org 0x76AC
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:972      STXI16 [RP3+8],RP0
.org 0x76AF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:976      LDXI16 RP0,[RP3+0]
.org 0x76B2
    LDI16 RP1,0x000E ; ahn8_input2.c:977      LDI16 RP1,0x000E
.org 0x76B6
    CMP16 RP0,RP1 ; ahn8_input2.c:978      CMP16 RP0,RP1
.org 0x76B8
    BNE +21 ; ahn8_input2.c:979      BNE L_214
.org 0x76BA
    LD16 RP0,[0x8719] ; ahn8_input2.c:981      LD16 RP0,[g_shift_0]
.org 0x76BE
    OR R0,R1 ; ahn8_input2.c:982      OR R0,R1
.org 0x76C0
    BEQ +6 ; ahn8_input2.c:983      BEQ L_216
.org 0x76C2
    LDI16 RP0,0x00A7 ; ahn8_input2.c:985      LDI16 RP0,0x00A7
.org 0x76C6
    JR +4 ; ahn8_input2.c:986      JR L_217
.org 0x76C8
    LDI16 RP0,0x0030 ; ahn8_input2.c:988      LDI16 RP0,0x0030
.org 0x76CC
    JMP 0x7C09 ; ahn8_input2.c:990      JMP L_3
.org 0x76CF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:993      LDXI16 RP0,[RP3+0]
.org 0x76D2
    LDI16 RP1,0x0045 ; ahn8_input2.c:994      LDI16 RP1,0x0045
.org 0x76D6
    CMP16 RP0,RP1 ; ahn8_input2.c:995      CMP16 RP0,RP1
.org 0x76D8
    BNE +14 ; ahn8_input2.c:996      BNE L_218
.org 0x76DA
    LDI16 RP0,0x00F6 ; ahn8_input2.c:998      LDI16 RP0,0x00F6
.org 0x76DE
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:999      STXI16 [RP3+6],RP0
.org 0x76E1
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1000      LDI16 RP0,0x00D6
.org 0x76E5
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1001      STXI16 [RP3+8],RP0
.org 0x76E8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1005      LDXI16 RP0,[RP3+0]
.org 0x76EB
    LDI16 RP1,0x004E ; ahn8_input2.c:1006      LDI16 RP1,0x004E
.org 0x76EF
    CMP16 RP0,RP1 ; ahn8_input2.c:1007      CMP16 RP0,RP1
.org 0x76F1
    BNE +14 ; ahn8_input2.c:1008      BNE L_221
.org 0x76F3
    LDI16 RP0,0x00FC ; ahn8_input2.c:1010      LDI16 RP0,0x00FC
.org 0x76F7
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1011      STXI16 [RP3+6],RP0
.org 0x76FA
    LDI16 RP0,0x00DC ; ahn8_input2.c:1012      LDI16 RP0,0x00DC
.org 0x76FE
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1013      STXI16 [RP3+8],RP0
.org 0x7701
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1017      LDXI16 RP0,[RP3+0]
.org 0x7704
    LDI16 RP1,0x0055 ; ahn8_input2.c:1018      LDI16 RP1,0x0055
.org 0x7708
    CMP16 RP0,RP1 ; ahn8_input2.c:1019      CMP16 RP0,RP1
.org 0x770A
    BNE +14 ; ahn8_input2.c:1020      BNE L_224
.org 0x770C
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1022      LDI16 RP0,0x00F3
.org 0x7710
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1023      STXI16 [RP3+6],RP0
.org 0x7713
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1024      LDI16 RP0,0x00D3
.org 0x7717
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1025      STXI16 [RP3+8],RP0
.org 0x771A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1029      LDXI16 RP0,[RP3+0]
.org 0x771D
    LDI16 RP1,0x0054 ; ahn8_input2.c:1030      LDI16 RP1,0x0054
.org 0x7721
    CMP16 RP0,RP1 ; ahn8_input2.c:1031      CMP16 RP0,RP1
.org 0x7723
    BNE +14 ; ahn8_input2.c:1032      BNE L_227
.org 0x7725
    LDI16 RP0,0x0081 ; ahn8_input2.c:1034      LDI16 RP0,0x0081
.org 0x7729
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1035      STXI16 [RP3+6],RP0
.org 0x772C
    LDI16 RP0,0x0080 ; ahn8_input2.c:1036      LDI16 RP0,0x0080
.org 0x7730
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1037      STXI16 [RP3+8],RP0
.org 0x7733
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1041      LDXI16 RP0,[RP3+0]
.org 0x7736
    LDI16 RP1,0x005B ; ahn8_input2.c:1042      LDI16 RP1,0x005B
.org 0x773A
    CMP16 RP0,RP1 ; ahn8_input2.c:1043      CMP16 RP0,RP1
.org 0x773C
    BNE +14 ; ahn8_input2.c:1044      BNE L_230
.org 0x773E
    LDI16 RP0,0x00FA ; ahn8_input2.c:1046      LDI16 RP0,0x00FA
.org 0x7742
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1047      STXI16 [RP3+6],RP0
.org 0x7745
    LDI16 RP0,0x00DA ; ahn8_input2.c:1048      LDI16 RP0,0x00DA
.org 0x7749
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1049      STXI16 [RP3+8],RP0
.org 0x774C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1053      LDXI16 RP0,[RP3+0]
.org 0x774F
    LDI16 RP1,0x004C ; ahn8_input2.c:1054      LDI16 RP1,0x004C
.org 0x7753
    CMP16 RP0,RP1 ; ahn8_input2.c:1055      CMP16 RP0,RP1
.org 0x7755
    BNE +14 ; ahn8_input2.c:1056      BNE L_233
.org 0x7757
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1058      LDI16 RP0,0x00E9
.org 0x775B
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1059      STXI16 [RP3+6],RP0
.org 0x775E
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1060      LDI16 RP0,0x00C9
.org 0x7762
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1061      STXI16 [RP3+8],RP0
.org 0x7765
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1065      LDXI16 RP0,[RP3+0]
.org 0x7768
    LDI16 RP1,0x0052 ; ahn8_input2.c:1066      LDI16 RP1,0x0052
.org 0x776C
    CMP16 RP0,RP1 ; ahn8_input2.c:1067      CMP16 RP0,RP1
.org 0x776E
    BNE +14 ; ahn8_input2.c:1068      BNE L_236
.org 0x7770
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1070      LDI16 RP0,0x00E1
.org 0x7774
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1071      STXI16 [RP3+6],RP0
.org 0x7777
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1072      LDI16 RP0,0x00C1
.org 0x777B
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1073      STXI16 [RP3+8],RP0
.org 0x777E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1077      LDXI16 RP0,[RP3+0]
.org 0x7781
    LDI16 RP1,0x005D ; ahn8_input2.c:1078      LDI16 RP1,0x005D
.org 0x7785
    CMP16 RP0,RP1 ; ahn8_input2.c:1079      CMP16 RP0,RP1
.org 0x7787
    BNE +14 ; ahn8_input2.c:1080      BNE L_239
.org 0x7789
    LDI16 RP0,0x0083 ; ahn8_input2.c:1082      LDI16 RP0,0x0083
.org 0x778D
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1083      STXI16 [RP3+6],RP0
.org 0x7790
    LDI16 RP0,0x0082 ; ahn8_input2.c:1084      LDI16 RP0,0x0082
.org 0x7794
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1085      STXI16 [RP3+8],RP0
.org 0x7797
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1089      LDXI16 RP0,[RP3+6]
.org 0x779A
    OR R0,R1 ; ahn8_input2.c:1090      OR R0,R1
.org 0x779C
    BEQ +39 ; ahn8_input2.c:1091      BEQ L_242
.org 0x779E
    LD16 RP0,[0x8719] ; ahn8_input2.c:1093      LD16 RP0,[g_shift_0]
.org 0x77A2
    LDI16 RP1,0x0000 ; ahn8_input2.c:1094      LDI16 RP1,0x0000
.org 0x77A6
    CMP16 RP0,RP1 ; ahn8_input2.c:1095      CMP16 RP0,RP1
.org 0x77A8
    LDI16 RP0,0x0001 ; ahn8_input2.c:1096      LDI16 RP0,1
.org 0x77AC
    BNE +4 ; ahn8_input2.c:1097      BNE +4
.org 0x77AE
    LDI16 RP0,0x0000 ; ahn8_input2.c:1098      LDI16 RP0,0
.org 0x77B2
    LD16 RP1,[0x871F] ; ahn8_input2.c:1099      LD16 RP1,[g_caps_6]
.org 0x77B6
    CMP16 RP0,RP1 ; ahn8_input2.c:1100      CMP16 RP0,RP1
.org 0x77B8
    BEQ +5 ; ahn8_input2.c:1101      BEQ L_244
.org 0x77BA
    LDXI16 RP0,[RP3+8] ; ahn8_input2.c:1103      LDXI16 RP0,[RP3+8]
.org 0x77BD
    JR +3 ; ahn8_input2.c:1104      JR L_245
.org 0x77BF
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1106      LDXI16 RP0,[RP3+6]
.org 0x77C2
    JMP 0x7C09 ; ahn8_input2.c:1108      JMP L_3
.org 0x77C5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1113      LDXI16 RP0,[RP3+2]
.org 0x77C8
    LDI16 RP1,0x0061 ; ahn8_input2.c:1114      LDI16 RP1,0x0061
.org 0x77CC
    CMP16 RP0,RP1 ; ahn8_input2.c:1115      CMP16 RP0,RP1
.org 0x77CE
    BLO +31 ; ahn8_input2.c:1116      BLO L_248
.org 0x77D0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1118      LDXI16 RP0,[RP3+2]
.org 0x77D3
    LDI16 RP1,0x007A ; ahn8_input2.c:1119      LDI16 RP1,0x007A
.org 0x77D7
    CMP16 RP0,RP1 ; ahn8_input2.c:1120      CMP16 RP0,RP1
.org 0x77D9
    LDI16 RP0,0x0001 ; ahn8_input2.c:1121      LDI16 RP0,1
.org 0x77DD
    BLS +4 ; ahn8_input2.c:1122      BLS +4
.org 0x77DF
    LDI16 RP0,0x0000 ; ahn8_input2.c:1123      LDI16 RP0,0
.org 0x77E3
    OR R0,R1 ; ahn8_input2.c:1124      OR R0,R1
.org 0x77E5
    LDI16 RP0,0x0000 ; ahn8_input2.c:1125      LDI16 RP0,0
.org 0x77E9
    BEQ +2 ; ahn8_input2.c:1126      BEQ +2
.org 0x77EB
    INC16 RP0 ; ahn8_input2.c:1127      INC16 RP0
.org 0x77ED
    JR +4 ; ahn8_input2.c:1128      JR L_249
.org 0x77EF
    LDI16 RP0,0x0000 ; ahn8_input2.c:1130      LDI16 RP0,0
.org 0x77F3
    OR R0,R1 ; ahn8_input2.c:1132      OR R0,R1
.org 0x77F5
    BEQ +42 ; ahn8_input2.c:1133      BEQ L_246
.org 0x77F7
    LD16 RP0,[0x8719] ; ahn8_input2.c:1135      LD16 RP0,[g_shift_0]
.org 0x77FB
    LDI16 RP1,0x0000 ; ahn8_input2.c:1136      LDI16 RP1,0x0000
.org 0x77FF
    CMP16 RP0,RP1 ; ahn8_input2.c:1137      CMP16 RP0,RP1
.org 0x7801
    LDI16 RP0,0x0001 ; ahn8_input2.c:1138      LDI16 RP0,1
.org 0x7805
    BNE +4 ; ahn8_input2.c:1139      BNE +4
.org 0x7807
    LDI16 RP0,0x0000 ; ahn8_input2.c:1140      LDI16 RP0,0
.org 0x780B
    LD16 RP1,[0x871F] ; ahn8_input2.c:1141      LD16 RP1,[g_caps_6]
.org 0x780F
    CMP16 RP0,RP1 ; ahn8_input2.c:1142      CMP16 RP0,RP1
.org 0x7811
    BEQ +12 ; ahn8_input2.c:1143      BEQ L_251
.org 0x7813
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1145      LDXI16 RP0,[RP3+2]
.org 0x7816
    LDI16 RP1,0x0020 ; ahn8_input2.c:1146      LDI16 RP1,0x0020
.org 0x781A
    SUB16 RP0,RP1 ; ahn8_input2.c:1147      SUB16 RP0,RP1
.org 0x781C
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1148      STXI16 [RP3+2],RP0
.org 0x781F
    JR +25 ; ahn8_input2.c:1151      JR L_247
.org 0x7821
    LD16 RP0,[0x8719] ; ahn8_input2.c:1154      LD16 RP0,[g_shift_0]
.org 0x7825
    OR R0,R1 ; ahn8_input2.c:1155      OR R0,R1
.org 0x7827
    BEQ +17 ; ahn8_input2.c:1156      BEQ L_253
.org 0x7829
    LDI16 RP0,0x87AB ; ahn8_input2.c:1158      LDI16 RP0,g_upper_146
.org 0x782D
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:1159      LDXI16 RP1,[RP3+0]
.org 0x7830
    ADD16 RP0,RP1 ; ahn8_input2.c:1160      ADD16 RP0,RP1
.org 0x7832
    LDX R0,[RP0] ; ahn8_input2.c:1161      LDX R0,[RP0]
.org 0x7834
    LDI R1,0x00 ; ahn8_input2.c:1162      LDI R1,0
.org 0x7837
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1163      STXI16 [RP3+2],RP0
.org 0x783A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1167      LDXI16 RP0,[RP3+2]
.org 0x783D
    OR R0,R1 ; ahn8_input2.c:1168      OR R0,R1
.org 0x783F
    BEQ +16 ; ahn8_input2.c:1169      BEQ L_257
.org 0x7841
    LD16 RP0,[0x8727] ; ahn8_input2.c:1171      LD16 RP0,[g_dead_14]
.org 0x7845
    OR R0,R1 ; ahn8_input2.c:1172      OR R0,R1
.org 0x7847
    LDI16 RP0,0x0000 ; ahn8_input2.c:1173      LDI16 RP0,0
.org 0x784B
    BEQ +2 ; ahn8_input2.c:1174      BEQ +2
.org 0x784D
    INC16 RP0 ; ahn8_input2.c:1175      INC16 RP0
.org 0x784F
    JR +4 ; ahn8_input2.c:1176      JR L_258
.org 0x7851
    LDI16 RP0,0x0000 ; ahn8_input2.c:1178      LDI16 RP0,0
.org 0x7855
    OR R0,R1 ; ahn8_input2.c:1180      OR R0,R1
.org 0x7857
    BNE +3 ; ahn8_input2.c:1181      BNE +3
.org 0x7859
    JMP 0x7BF6 ; ahn8_input2.c:1182      JMP L_255
.org 0x785C
    LD16 RP0,[0x8727] ; ahn8_input2.c:1184      LD16 RP0,[g_dead_14]
.org 0x7860
    STXI16 [RP3+4],RP0 ; ahn8_input2.c:1185      STXI16 [RP3+4],RP0
.org 0x7863
    LDI16 RP0,0x0000 ; ahn8_input2.c:1186      LDI16 RP0,0x0000
.org 0x7867
    ST16 [0x8727],RP0 ; ahn8_input2.c:1187      ST16 [g_dead_14+0],RP0
.org 0x786B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1189      LDXI16 RP0,[RP3+2]
.org 0x786E
    LDI16 RP1,0x0020 ; ahn8_input2.c:1190      LDI16 RP1,0x0020
.org 0x7872
    CMP16 RP0,RP1 ; ahn8_input2.c:1191      CMP16 RP0,RP1
.org 0x7874
    BNE +58 ; ahn8_input2.c:1192      BNE L_260
.org 0x7876
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1194      LDXI16 RP0,[RP3+4]
.org 0x7879
    LDI16 RP1,0x0001 ; ahn8_input2.c:1195      LDI16 RP1,0x0001
.org 0x787D
    CMP16 RP0,RP1 ; ahn8_input2.c:1196      CMP16 RP0,RP1
.org 0x787F
    BNE +6 ; ahn8_input2.c:1197      BNE L_262
.org 0x7881
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1199      LDI16 RP0,0x00B4
.org 0x7885
    JR +38 ; ahn8_input2.c:1200      JR L_263
.org 0x7887
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1202      LDXI16 RP0,[RP3+4]
.org 0x788A
    LDI16 RP1,0x0002 ; ahn8_input2.c:1203      LDI16 RP1,0x0002
.org 0x788E
    CMP16 RP0,RP1 ; ahn8_input2.c:1204      CMP16 RP0,RP1
.org 0x7890
    BNE +6 ; ahn8_input2.c:1205      BNE L_264
.org 0x7892
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1207      LDI16 RP0,0x00A8
.org 0x7896
    JR +21 ; ahn8_input2.c:1208      JR L_265
.org 0x7898
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1210      LDXI16 RP0,[RP3+4]
.org 0x789B
    LDI16 RP1,0x0003 ; ahn8_input2.c:1211      LDI16 RP1,0x0003
.org 0x789F
    CMP16 RP0,RP1 ; ahn8_input2.c:1212      CMP16 RP0,RP1
.org 0x78A1
    BNE +6 ; ahn8_input2.c:1213      BNE L_266
.org 0x78A3
    LDI16 RP0,0x005E ; ahn8_input2.c:1215      LDI16 RP0,0x005E
.org 0x78A7
    JR +4 ; ahn8_input2.c:1216      JR L_267
.org 0x78A9
    LDI16 RP0,0x0060 ; ahn8_input2.c:1218      LDI16 RP0,0x0060
.org 0x78AD
    JMP 0x7C09 ; ahn8_input2.c:1222      JMP L_3
.org 0x78B0
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1225      LDXI16 RP0,[RP3+4]
.org 0x78B3
    LDI16 RP1,0x0001 ; ahn8_input2.c:1226      LDI16 RP1,0x0001
.org 0x78B7
    CMP16 RP0,RP1 ; ahn8_input2.c:1227      CMP16 RP0,RP1
.org 0x78B9
    BEQ +3 ; ahn8_input2.c:1228      BEQ +3
.org 0x78BB
    JMP 0x7972 ; ahn8_input2.c:1229      JMP L_268
.org 0x78BE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1231      LDXI16 RP0,[RP3+2]
.org 0x78C1
    LDI16 RP1,0x0061 ; ahn8_input2.c:1232      LDI16 RP1,0x0061
.org 0x78C5
    CMP16 RP0,RP1 ; ahn8_input2.c:1233      CMP16 RP0,RP1
.org 0x78C7
    BNE +7 ; ahn8_input2.c:1234      BNE L_271
.org 0x78C9
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1236      LDI16 RP0,0x00E1
.org 0x78CD
    JMP 0x7C09 ; ahn8_input2.c:1237      JMP L_3
.org 0x78D0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1239      LDXI16 RP0,[RP3+2]
.org 0x78D3
    LDI16 RP1,0x0065 ; ahn8_input2.c:1240      LDI16 RP1,0x0065
.org 0x78D7
    CMP16 RP0,RP1 ; ahn8_input2.c:1241      CMP16 RP0,RP1
.org 0x78D9
    BNE +7 ; ahn8_input2.c:1242      BNE L_273
.org 0x78DB
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1244      LDI16 RP0,0x00E9
.org 0x78DF
    JMP 0x7C09 ; ahn8_input2.c:1245      JMP L_3
.org 0x78E2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1247      LDXI16 RP0,[RP3+2]
.org 0x78E5
    LDI16 RP1,0x0069 ; ahn8_input2.c:1248      LDI16 RP1,0x0069
.org 0x78E9
    CMP16 RP0,RP1 ; ahn8_input2.c:1249      CMP16 RP0,RP1
.org 0x78EB
    BNE +7 ; ahn8_input2.c:1250      BNE L_275
.org 0x78ED
    LDI16 RP0,0x00ED ; ahn8_input2.c:1252      LDI16 RP0,0x00ED
.org 0x78F1
    JMP 0x7C09 ; ahn8_input2.c:1253      JMP L_3
.org 0x78F4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1255      LDXI16 RP0,[RP3+2]
.org 0x78F7
    LDI16 RP1,0x006F ; ahn8_input2.c:1256      LDI16 RP1,0x006F
.org 0x78FB
    CMP16 RP0,RP1 ; ahn8_input2.c:1257      CMP16 RP0,RP1
.org 0x78FD
    BNE +7 ; ahn8_input2.c:1258      BNE L_277
.org 0x78FF
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1260      LDI16 RP0,0x00F3
.org 0x7903
    JMP 0x7C09 ; ahn8_input2.c:1261      JMP L_3
.org 0x7906
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1263      LDXI16 RP0,[RP3+2]
.org 0x7909
    LDI16 RP1,0x0075 ; ahn8_input2.c:1264      LDI16 RP1,0x0075
.org 0x790D
    CMP16 RP0,RP1 ; ahn8_input2.c:1265      CMP16 RP0,RP1
.org 0x790F
    BNE +7 ; ahn8_input2.c:1266      BNE L_279
.org 0x7911
    LDI16 RP0,0x00FA ; ahn8_input2.c:1268      LDI16 RP0,0x00FA
.org 0x7915
    JMP 0x7C09 ; ahn8_input2.c:1269      JMP L_3
.org 0x7918
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1272      LDXI16 RP0,[RP3+2]
.org 0x791B
    LDI16 RP1,0x0041 ; ahn8_input2.c:1273      LDI16 RP1,0x0041
.org 0x791F
    CMP16 RP0,RP1 ; ahn8_input2.c:1274      CMP16 RP0,RP1
.org 0x7921
    BNE +7 ; ahn8_input2.c:1275      BNE L_281
.org 0x7923
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1277      LDI16 RP0,0x00C1
.org 0x7927
    JMP 0x7C09 ; ahn8_input2.c:1278      JMP L_3
.org 0x792A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1280      LDXI16 RP0,[RP3+2]
.org 0x792D
    LDI16 RP1,0x0045 ; ahn8_input2.c:1281      LDI16 RP1,0x0045
.org 0x7931
    CMP16 RP0,RP1 ; ahn8_input2.c:1282      CMP16 RP0,RP1
.org 0x7933
    BNE +7 ; ahn8_input2.c:1283      BNE L_283
.org 0x7935
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1285      LDI16 RP0,0x00C9
.org 0x7939
    JMP 0x7C09 ; ahn8_input2.c:1286      JMP L_3
.org 0x793C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1288      LDXI16 RP0,[RP3+2]
.org 0x793F
    LDI16 RP1,0x0049 ; ahn8_input2.c:1289      LDI16 RP1,0x0049
.org 0x7943
    CMP16 RP0,RP1 ; ahn8_input2.c:1290      CMP16 RP0,RP1
.org 0x7945
    BNE +7 ; ahn8_input2.c:1291      BNE L_285
.org 0x7947
    LDI16 RP0,0x00CD ; ahn8_input2.c:1293      LDI16 RP0,0x00CD
.org 0x794B
    JMP 0x7C09 ; ahn8_input2.c:1294      JMP L_3
.org 0x794E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1296      LDXI16 RP0,[RP3+2]
.org 0x7951
    LDI16 RP1,0x004F ; ahn8_input2.c:1297      LDI16 RP1,0x004F
.org 0x7955
    CMP16 RP0,RP1 ; ahn8_input2.c:1298      CMP16 RP0,RP1
.org 0x7957
    BNE +7 ; ahn8_input2.c:1299      BNE L_287
.org 0x7959
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1301      LDI16 RP0,0x00D3
.org 0x795D
    JMP 0x7C09 ; ahn8_input2.c:1302      JMP L_3
.org 0x7960
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1304      LDXI16 RP0,[RP3+2]
.org 0x7963
    LDI16 RP1,0x0055 ; ahn8_input2.c:1305      LDI16 RP1,0x0055
.org 0x7967
    CMP16 RP0,RP1 ; ahn8_input2.c:1306      CMP16 RP0,RP1
.org 0x7969
    BNE +7 ; ahn8_input2.c:1307      BNE L_289
.org 0x796B
    LDI16 RP0,0x00DA ; ahn8_input2.c:1309      LDI16 RP0,0x00DA
.org 0x796F
    JMP 0x7C09 ; ahn8_input2.c:1310      JMP L_3
.org 0x7972
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1315      LDXI16 RP0,[RP3+4]
.org 0x7975
    LDI16 RP1,0x0002 ; ahn8_input2.c:1316      LDI16 RP1,0x0002
.org 0x7979
    CMP16 RP0,RP1 ; ahn8_input2.c:1317      CMP16 RP0,RP1
.org 0x797B
    BEQ +3 ; ahn8_input2.c:1318      BEQ +3
.org 0x797D
    JMP 0x7A34 ; ahn8_input2.c:1319      JMP L_291
.org 0x7980
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1321      LDXI16 RP0,[RP3+2]
.org 0x7983
    LDI16 RP1,0x0061 ; ahn8_input2.c:1322      LDI16 RP1,0x0061
.org 0x7987
    CMP16 RP0,RP1 ; ahn8_input2.c:1323      CMP16 RP0,RP1
.org 0x7989
    BNE +7 ; ahn8_input2.c:1324      BNE L_294
.org 0x798B
    LDI16 RP0,0x00E4 ; ahn8_input2.c:1326      LDI16 RP0,0x00E4
.org 0x798F
    JMP 0x7C09 ; ahn8_input2.c:1327      JMP L_3
.org 0x7992
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1329      LDXI16 RP0,[RP3+2]
.org 0x7995
    LDI16 RP1,0x0065 ; ahn8_input2.c:1330      LDI16 RP1,0x0065
.org 0x7999
    CMP16 RP0,RP1 ; ahn8_input2.c:1331      CMP16 RP0,RP1
.org 0x799B
    BNE +7 ; ahn8_input2.c:1332      BNE L_296
.org 0x799D
    LDI16 RP0,0x00EB ; ahn8_input2.c:1334      LDI16 RP0,0x00EB
.org 0x79A1
    JMP 0x7C09 ; ahn8_input2.c:1335      JMP L_3
.org 0x79A4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1337      LDXI16 RP0,[RP3+2]
.org 0x79A7
    LDI16 RP1,0x0069 ; ahn8_input2.c:1338      LDI16 RP1,0x0069
.org 0x79AB
    CMP16 RP0,RP1 ; ahn8_input2.c:1339      CMP16 RP0,RP1
.org 0x79AD
    BNE +7 ; ahn8_input2.c:1340      BNE L_298
.org 0x79AF
    LDI16 RP0,0x00EF ; ahn8_input2.c:1342      LDI16 RP0,0x00EF
.org 0x79B3
    JMP 0x7C09 ; ahn8_input2.c:1343      JMP L_3
.org 0x79B6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1345      LDXI16 RP0,[RP3+2]
.org 0x79B9
    LDI16 RP1,0x006F ; ahn8_input2.c:1346      LDI16 RP1,0x006F
.org 0x79BD
    CMP16 RP0,RP1 ; ahn8_input2.c:1347      CMP16 RP0,RP1
.org 0x79BF
    BNE +7 ; ahn8_input2.c:1348      BNE L_300
.org 0x79C1
    LDI16 RP0,0x00F6 ; ahn8_input2.c:1350      LDI16 RP0,0x00F6
.org 0x79C5
    JMP 0x7C09 ; ahn8_input2.c:1351      JMP L_3
.org 0x79C8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1353      LDXI16 RP0,[RP3+2]
.org 0x79CB
    LDI16 RP1,0x0075 ; ahn8_input2.c:1354      LDI16 RP1,0x0075
.org 0x79CF
    CMP16 RP0,RP1 ; ahn8_input2.c:1355      CMP16 RP0,RP1
.org 0x79D1
    BNE +7 ; ahn8_input2.c:1356      BNE L_302
.org 0x79D3
    LDI16 RP0,0x00FC ; ahn8_input2.c:1358      LDI16 RP0,0x00FC
.org 0x79D7
    JMP 0x7C09 ; ahn8_input2.c:1359      JMP L_3
.org 0x79DA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1362      LDXI16 RP0,[RP3+2]
.org 0x79DD
    LDI16 RP1,0x0041 ; ahn8_input2.c:1363      LDI16 RP1,0x0041
.org 0x79E1
    CMP16 RP0,RP1 ; ahn8_input2.c:1364      CMP16 RP0,RP1
.org 0x79E3
    BNE +7 ; ahn8_input2.c:1365      BNE L_304
.org 0x79E5
    LDI16 RP0,0x00C4 ; ahn8_input2.c:1367      LDI16 RP0,0x00C4
.org 0x79E9
    JMP 0x7C09 ; ahn8_input2.c:1368      JMP L_3
.org 0x79EC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1370      LDXI16 RP0,[RP3+2]
.org 0x79EF
    LDI16 RP1,0x0045 ; ahn8_input2.c:1371      LDI16 RP1,0x0045
.org 0x79F3
    CMP16 RP0,RP1 ; ahn8_input2.c:1372      CMP16 RP0,RP1
.org 0x79F5
    BNE +7 ; ahn8_input2.c:1373      BNE L_306
.org 0x79F7
    LDI16 RP0,0x00CB ; ahn8_input2.c:1375      LDI16 RP0,0x00CB
.org 0x79FB
    JMP 0x7C09 ; ahn8_input2.c:1376      JMP L_3
.org 0x79FE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1378      LDXI16 RP0,[RP3+2]
.org 0x7A01
    LDI16 RP1,0x0049 ; ahn8_input2.c:1379      LDI16 RP1,0x0049
.org 0x7A05
    CMP16 RP0,RP1 ; ahn8_input2.c:1380      CMP16 RP0,RP1
.org 0x7A07
    BNE +7 ; ahn8_input2.c:1381      BNE L_308
.org 0x7A09
    LDI16 RP0,0x00CF ; ahn8_input2.c:1383      LDI16 RP0,0x00CF
.org 0x7A0D
    JMP 0x7C09 ; ahn8_input2.c:1384      JMP L_3
.org 0x7A10
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1386      LDXI16 RP0,[RP3+2]
.org 0x7A13
    LDI16 RP1,0x004F ; ahn8_input2.c:1387      LDI16 RP1,0x004F
.org 0x7A17
    CMP16 RP0,RP1 ; ahn8_input2.c:1388      CMP16 RP0,RP1
.org 0x7A19
    BNE +7 ; ahn8_input2.c:1389      BNE L_310
.org 0x7A1B
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1391      LDI16 RP0,0x00D6
.org 0x7A1F
    JMP 0x7C09 ; ahn8_input2.c:1392      JMP L_3
.org 0x7A22
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1394      LDXI16 RP0,[RP3+2]
.org 0x7A25
    LDI16 RP1,0x0055 ; ahn8_input2.c:1395      LDI16 RP1,0x0055
.org 0x7A29
    CMP16 RP0,RP1 ; ahn8_input2.c:1396      CMP16 RP0,RP1
.org 0x7A2B
    BNE +7 ; ahn8_input2.c:1397      BNE L_312
.org 0x7A2D
    LDI16 RP0,0x00DC ; ahn8_input2.c:1399      LDI16 RP0,0x00DC
.org 0x7A31
    JMP 0x7C09 ; ahn8_input2.c:1400      JMP L_3
.org 0x7A34
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1405      LDXI16 RP0,[RP3+4]
.org 0x7A37
    LDI16 RP1,0x0004 ; ahn8_input2.c:1406      LDI16 RP1,0x0004
.org 0x7A3B
    CMP16 RP0,RP1 ; ahn8_input2.c:1407      CMP16 RP0,RP1
.org 0x7A3D
    BEQ +3 ; ahn8_input2.c:1408      BEQ +3
.org 0x7A3F
    JMP 0x7AF6 ; ahn8_input2.c:1409      JMP L_314
.org 0x7A42
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1411      LDXI16 RP0,[RP3+2]
.org 0x7A45
    LDI16 RP1,0x0061 ; ahn8_input2.c:1412      LDI16 RP1,0x0061
.org 0x7A49
    CMP16 RP0,RP1 ; ahn8_input2.c:1413      CMP16 RP0,RP1
.org 0x7A4B
    BNE +7 ; ahn8_input2.c:1414      BNE L_317
.org 0x7A4D
    LDI16 RP0,0x00E0 ; ahn8_input2.c:1416      LDI16 RP0,0x00E0
.org 0x7A51
    JMP 0x7C09 ; ahn8_input2.c:1417      JMP L_3
.org 0x7A54
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1419      LDXI16 RP0,[RP3+2]
.org 0x7A57
    LDI16 RP1,0x0065 ; ahn8_input2.c:1420      LDI16 RP1,0x0065
.org 0x7A5B
    CMP16 RP0,RP1 ; ahn8_input2.c:1421      CMP16 RP0,RP1
.org 0x7A5D
    BNE +7 ; ahn8_input2.c:1422      BNE L_319
.org 0x7A5F
    LDI16 RP0,0x00E8 ; ahn8_input2.c:1424      LDI16 RP0,0x00E8
.org 0x7A63
    JMP 0x7C09 ; ahn8_input2.c:1425      JMP L_3
.org 0x7A66
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1427      LDXI16 RP0,[RP3+2]
.org 0x7A69
    LDI16 RP1,0x0069 ; ahn8_input2.c:1428      LDI16 RP1,0x0069
.org 0x7A6D
    CMP16 RP0,RP1 ; ahn8_input2.c:1429      CMP16 RP0,RP1
.org 0x7A6F
    BNE +7 ; ahn8_input2.c:1430      BNE L_321
.org 0x7A71
    LDI16 RP0,0x00EC ; ahn8_input2.c:1432      LDI16 RP0,0x00EC
.org 0x7A75
    JMP 0x7C09 ; ahn8_input2.c:1433      JMP L_3
.org 0x7A78
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1435      LDXI16 RP0,[RP3+2]
.org 0x7A7B
    LDI16 RP1,0x006F ; ahn8_input2.c:1436      LDI16 RP1,0x006F
.org 0x7A7F
    CMP16 RP0,RP1 ; ahn8_input2.c:1437      CMP16 RP0,RP1
.org 0x7A81
    BNE +7 ; ahn8_input2.c:1438      BNE L_323
.org 0x7A83
    LDI16 RP0,0x00F2 ; ahn8_input2.c:1440      LDI16 RP0,0x00F2
.org 0x7A87
    JMP 0x7C09 ; ahn8_input2.c:1441      JMP L_3
.org 0x7A8A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1443      LDXI16 RP0,[RP3+2]
.org 0x7A8D
    LDI16 RP1,0x0075 ; ahn8_input2.c:1444      LDI16 RP1,0x0075
.org 0x7A91
    CMP16 RP0,RP1 ; ahn8_input2.c:1445      CMP16 RP0,RP1
.org 0x7A93
    BNE +7 ; ahn8_input2.c:1446      BNE L_325
.org 0x7A95
    LDI16 RP0,0x00F9 ; ahn8_input2.c:1448      LDI16 RP0,0x00F9
.org 0x7A99
    JMP 0x7C09 ; ahn8_input2.c:1449      JMP L_3
.org 0x7A9C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1452      LDXI16 RP0,[RP3+2]
.org 0x7A9F
    LDI16 RP1,0x0041 ; ahn8_input2.c:1453      LDI16 RP1,0x0041
.org 0x7AA3
    CMP16 RP0,RP1 ; ahn8_input2.c:1454      CMP16 RP0,RP1
.org 0x7AA5
    BNE +7 ; ahn8_input2.c:1455      BNE L_327
.org 0x7AA7
    LDI16 RP0,0x00C0 ; ahn8_input2.c:1457      LDI16 RP0,0x00C0
.org 0x7AAB
    JMP 0x7C09 ; ahn8_input2.c:1458      JMP L_3
.org 0x7AAE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1460      LDXI16 RP0,[RP3+2]
.org 0x7AB1
    LDI16 RP1,0x0045 ; ahn8_input2.c:1461      LDI16 RP1,0x0045
.org 0x7AB5
    CMP16 RP0,RP1 ; ahn8_input2.c:1462      CMP16 RP0,RP1
.org 0x7AB7
    BNE +7 ; ahn8_input2.c:1463      BNE L_329
.org 0x7AB9
    LDI16 RP0,0x00C8 ; ahn8_input2.c:1465      LDI16 RP0,0x00C8
.org 0x7ABD
    JMP 0x7C09 ; ahn8_input2.c:1466      JMP L_3
.org 0x7AC0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1468      LDXI16 RP0,[RP3+2]
.org 0x7AC3
    LDI16 RP1,0x0049 ; ahn8_input2.c:1469      LDI16 RP1,0x0049
.org 0x7AC7
    CMP16 RP0,RP1 ; ahn8_input2.c:1470      CMP16 RP0,RP1
.org 0x7AC9
    BNE +7 ; ahn8_input2.c:1471      BNE L_331
.org 0x7ACB
    LDI16 RP0,0x00CC ; ahn8_input2.c:1473      LDI16 RP0,0x00CC
.org 0x7ACF
    JMP 0x7C09 ; ahn8_input2.c:1474      JMP L_3
.org 0x7AD2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1476      LDXI16 RP0,[RP3+2]
.org 0x7AD5
    LDI16 RP1,0x004F ; ahn8_input2.c:1477      LDI16 RP1,0x004F
.org 0x7AD9
    CMP16 RP0,RP1 ; ahn8_input2.c:1478      CMP16 RP0,RP1
.org 0x7ADB
    BNE +7 ; ahn8_input2.c:1479      BNE L_333
.org 0x7ADD
    LDI16 RP0,0x00D2 ; ahn8_input2.c:1481      LDI16 RP0,0x00D2
.org 0x7AE1
    JMP 0x7C09 ; ahn8_input2.c:1482      JMP L_3
.org 0x7AE4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1484      LDXI16 RP0,[RP3+2]
.org 0x7AE7
    LDI16 RP1,0x0055 ; ahn8_input2.c:1485      LDI16 RP1,0x0055
.org 0x7AEB
    CMP16 RP0,RP1 ; ahn8_input2.c:1486      CMP16 RP0,RP1
.org 0x7AED
    BNE +7 ; ahn8_input2.c:1487      BNE L_335
.org 0x7AEF
    LDI16 RP0,0x00D9 ; ahn8_input2.c:1489      LDI16 RP0,0x00D9
.org 0x7AF3
    JMP 0x7C09 ; ahn8_input2.c:1490      JMP L_3
.org 0x7AF6
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1495      LDXI16 RP0,[RP3+4]
.org 0x7AF9
    LDI16 RP1,0x0003 ; ahn8_input2.c:1496      LDI16 RP1,0x0003
.org 0x7AFD
    CMP16 RP0,RP1 ; ahn8_input2.c:1497      CMP16 RP0,RP1
.org 0x7AFF
    BEQ +3 ; ahn8_input2.c:1498      BEQ +3
.org 0x7B01
    JMP 0x7BB6 ; ahn8_input2.c:1499      JMP L_337
.org 0x7B04
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1501      LDXI16 RP0,[RP3+2]
.org 0x7B07
    LDI16 RP1,0x0061 ; ahn8_input2.c:1502      LDI16 RP1,0x0061
.org 0x7B0B
    CMP16 RP0,RP1 ; ahn8_input2.c:1503      CMP16 RP0,RP1
.org 0x7B0D
    BNE +7 ; ahn8_input2.c:1504      BNE L_340
.org 0x7B0F
    LDI16 RP0,0x00E2 ; ahn8_input2.c:1506      LDI16 RP0,0x00E2
.org 0x7B13
    JMP 0x7C09 ; ahn8_input2.c:1507      JMP L_3
.org 0x7B16
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1509      LDXI16 RP0,[RP3+2]
.org 0x7B19
    LDI16 RP1,0x0065 ; ahn8_input2.c:1510      LDI16 RP1,0x0065
.org 0x7B1D
    CMP16 RP0,RP1 ; ahn8_input2.c:1511      CMP16 RP0,RP1
.org 0x7B1F
    BNE +7 ; ahn8_input2.c:1512      BNE L_342
.org 0x7B21
    LDI16 RP0,0x00EA ; ahn8_input2.c:1514      LDI16 RP0,0x00EA
.org 0x7B25
    JMP 0x7C09 ; ahn8_input2.c:1515      JMP L_3
.org 0x7B28
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1517      LDXI16 RP0,[RP3+2]
.org 0x7B2B
    LDI16 RP1,0x0069 ; ahn8_input2.c:1518      LDI16 RP1,0x0069
.org 0x7B2F
    CMP16 RP0,RP1 ; ahn8_input2.c:1519      CMP16 RP0,RP1
.org 0x7B31
    BNE +7 ; ahn8_input2.c:1520      BNE L_344
.org 0x7B33
    LDI16 RP0,0x00EE ; ahn8_input2.c:1522      LDI16 RP0,0x00EE
.org 0x7B37
    JMP 0x7C09 ; ahn8_input2.c:1523      JMP L_3
.org 0x7B3A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1525      LDXI16 RP0,[RP3+2]
.org 0x7B3D
    LDI16 RP1,0x006F ; ahn8_input2.c:1526      LDI16 RP1,0x006F
.org 0x7B41
    CMP16 RP0,RP1 ; ahn8_input2.c:1527      CMP16 RP0,RP1
.org 0x7B43
    BNE +7 ; ahn8_input2.c:1528      BNE L_346
.org 0x7B45
    LDI16 RP0,0x00F4 ; ahn8_input2.c:1530      LDI16 RP0,0x00F4
.org 0x7B49
    JMP 0x7C09 ; ahn8_input2.c:1531      JMP L_3
.org 0x7B4C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1533      LDXI16 RP0,[RP3+2]
.org 0x7B4F
    LDI16 RP1,0x0075 ; ahn8_input2.c:1534      LDI16 RP1,0x0075
.org 0x7B53
    CMP16 RP0,RP1 ; ahn8_input2.c:1535      CMP16 RP0,RP1
.org 0x7B55
    BNE +7 ; ahn8_input2.c:1536      BNE L_348
.org 0x7B57
    LDI16 RP0,0x00FB ; ahn8_input2.c:1538      LDI16 RP0,0x00FB
.org 0x7B5B
    JMP 0x7C09 ; ahn8_input2.c:1539      JMP L_3
.org 0x7B5E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1542      LDXI16 RP0,[RP3+2]
.org 0x7B61
    LDI16 RP1,0x0041 ; ahn8_input2.c:1543      LDI16 RP1,0x0041
.org 0x7B65
    CMP16 RP0,RP1 ; ahn8_input2.c:1544      CMP16 RP0,RP1
.org 0x7B67
    BNE +7 ; ahn8_input2.c:1545      BNE L_350
.org 0x7B69
    LDI16 RP0,0x00C2 ; ahn8_input2.c:1547      LDI16 RP0,0x00C2
.org 0x7B6D
    JMP 0x7C09 ; ahn8_input2.c:1548      JMP L_3
.org 0x7B70
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1550      LDXI16 RP0,[RP3+2]
.org 0x7B73
    LDI16 RP1,0x0045 ; ahn8_input2.c:1551      LDI16 RP1,0x0045
.org 0x7B77
    CMP16 RP0,RP1 ; ahn8_input2.c:1552      CMP16 RP0,RP1
.org 0x7B79
    BNE +7 ; ahn8_input2.c:1553      BNE L_352
.org 0x7B7B
    LDI16 RP0,0x00CA ; ahn8_input2.c:1555      LDI16 RP0,0x00CA
.org 0x7B7F
    JMP 0x7C09 ; ahn8_input2.c:1556      JMP L_3
.org 0x7B82
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1558      LDXI16 RP0,[RP3+2]
.org 0x7B85
    LDI16 RP1,0x0049 ; ahn8_input2.c:1559      LDI16 RP1,0x0049
.org 0x7B89
    CMP16 RP0,RP1 ; ahn8_input2.c:1560      CMP16 RP0,RP1
.org 0x7B8B
    BNE +7 ; ahn8_input2.c:1561      BNE L_354
.org 0x7B8D
    LDI16 RP0,0x00CE ; ahn8_input2.c:1563      LDI16 RP0,0x00CE
.org 0x7B91
    JMP 0x7C09 ; ahn8_input2.c:1564      JMP L_3
.org 0x7B94
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1566      LDXI16 RP0,[RP3+2]
.org 0x7B97
    LDI16 RP1,0x004F ; ahn8_input2.c:1567      LDI16 RP1,0x004F
.org 0x7B9B
    CMP16 RP0,RP1 ; ahn8_input2.c:1568      CMP16 RP0,RP1
.org 0x7B9D
    BNE +6 ; ahn8_input2.c:1569      BNE L_356
.org 0x7B9F
    LDI16 RP0,0x00D4 ; ahn8_input2.c:1571      LDI16 RP0,0x00D4
.org 0x7BA3
    JR +100 ; ahn8_input2.c:1572      JR L_3
.org 0x7BA5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1574      LDXI16 RP0,[RP3+2]
.org 0x7BA8
    LDI16 RP1,0x0055 ; ahn8_input2.c:1575      LDI16 RP1,0x0055
.org 0x7BAC
    CMP16 RP0,RP1 ; ahn8_input2.c:1576      CMP16 RP0,RP1
.org 0x7BAE
    BNE +6 ; ahn8_input2.c:1577      BNE L_358
.org 0x7BB0
    LDI16 RP0,0x00DB ; ahn8_input2.c:1579      LDI16 RP0,0x00DB
.org 0x7BB4
    JR +83 ; ahn8_input2.c:1580      JR L_3
.org 0x7BB6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1585      LDXI16 RP0,[RP3+2]
.org 0x7BB9
    ST16 [0x8729],RP0 ; ahn8_input2.c:1586      ST16 [g_queued_16+0],RP0
.org 0x7BBD
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1587      LDXI16 RP0,[RP3+4]
.org 0x7BC0
    LDI16 RP1,0x0001 ; ahn8_input2.c:1588      LDI16 RP1,0x0001
.org 0x7BC4
    CMP16 RP0,RP1 ; ahn8_input2.c:1589      CMP16 RP0,RP1
.org 0x7BC6
    BNE +6 ; ahn8_input2.c:1590      BNE L_360
.org 0x7BC8
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1592      LDI16 RP0,0x00B4
.org 0x7BCC
    JR +38 ; ahn8_input2.c:1593      JR L_361
.org 0x7BCE
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1595      LDXI16 RP0,[RP3+4]
.org 0x7BD1
    LDI16 RP1,0x0002 ; ahn8_input2.c:1596      LDI16 RP1,0x0002
.org 0x7BD5
    CMP16 RP0,RP1 ; ahn8_input2.c:1597      CMP16 RP0,RP1
.org 0x7BD7
    BNE +6 ; ahn8_input2.c:1598      BNE L_362
.org 0x7BD9
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1600      LDI16 RP0,0x00A8
.org 0x7BDD
    JR +21 ; ahn8_input2.c:1601      JR L_363
.org 0x7BDF
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1603      LDXI16 RP0,[RP3+4]
.org 0x7BE2
    LDI16 RP1,0x0003 ; ahn8_input2.c:1604      LDI16 RP1,0x0003
.org 0x7BE6
    CMP16 RP0,RP1 ; ahn8_input2.c:1605      CMP16 RP0,RP1
.org 0x7BE8
    BNE +6 ; ahn8_input2.c:1606      BNE L_364
.org 0x7BEA
    LDI16 RP0,0x005E ; ahn8_input2.c:1608      LDI16 RP0,0x005E
.org 0x7BEE
    JR +4 ; ahn8_input2.c:1609      JR L_365
.org 0x7BF0
    LDI16 RP0,0x0060 ; ahn8_input2.c:1611      LDI16 RP0,0x0060
.org 0x7BF4
    JR +19 ; ahn8_input2.c:1615      JR L_3
.org 0x7BF6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1619      LDXI16 RP0,[RP3+2]
.org 0x7BF9
    OR R0,R1 ; ahn8_input2.c:1620      OR R0,R1
.org 0x7BFB
    BEQ +5 ; ahn8_input2.c:1621      BEQ L_366
.org 0x7BFD
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1623      LDXI16 RP0,[RP3+2]
.org 0x7C00
    JR +7 ; ahn8_input2.c:1624      JR L_3
.org 0x7C02
    JMP 0x6F6E ; ahn8_input2.c:1629      JMP L_13
.org 0x7C05
    LDI16 RP0,0x0000 ; ahn8_input2.c:1633      LDI16 RP0,0
.org 0x7C09
    LDI16 RP1,0x000A ; ahn8_input2.c:1635      LDI16 RP1,10
.org 0x7C0D
    ADD16 RP3,RP1 ; ahn8_input2.c:1636      ADD16 RP3,RP1
.org 0x7C0F
    RET ; ahn8_input2.c:1637      RET
.org 0x7C10
    HALT ; ahn8_input2.c:1639      HALT
.org 0x7C11
    JR -3 ; ahn8_input2.c:1640      JR __frame_fault
.org 0x7C13
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x7C23
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x7C33
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x7C43
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x7C53
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x7C63
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x7C73
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7C83
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7C93
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7E,0x00
.org 0x7CA3
    .byte 0x00,0x00,0x00,0x00,0x00,0x51,0x21,0x00,0x00,0x00,0x5A,0x53,0x41,0x57,0x40,0x00
.org 0x7CB3
    .byte 0x00,0x43,0x58,0x44,0x45,0x24,0x23,0x00,0x00,0x20,0x56,0x46,0x54,0x52,0x25,0x00
.org 0x7CC3
    .byte 0x00,0x4E,0x42,0x48,0x47,0x59,0x5E,0x00,0x00,0x00,0x4D,0x4A,0x55,0x26,0x2A,0x00
.org 0x7CD3
    .byte 0x00,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x00,0x00,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x00
.org 0x7CE3
    .byte 0x00,0x00,0x22,0x00,0x7B,0x2B,0x00,0x00,0x00,0x00,0x00,0x7D,0x00,0x7C,0x00,0x00
.org 0x7CF3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7D03
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
