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
    CALL 0x44AB ; CALL 17579
.org 0x106C
    CALL 0x6223 ; CALL 25123
.org 0x106F
    CALL 0x6B93 ; CALL 27539
.org 0x1072
    CALL 0x6EE1 ; CALL 28385
.org 0x1075
    CALL 0x6409 ; CALL 25609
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
    LDXI R0,[RP3+1] ; audio.c:242      LDXI R0,[RP3+1]
.org 0x1265
    LDI R1,0x00 ; audio.c:243      LDI R1,0
.org 0x1268
    LDI16 RP1,0x0018 ; audio.c:244      LDI16 RP1,0x0018
.org 0x126C
    CMP16 RP0,RP1 ; audio.c:245      CMP16 RP0,RP1
.org 0x126E
    BGE +45 ; audio.c:246      BGE L_27
.org 0x1270
    LDI16 RP0,0x8010 ; audio.c:248      LDI16 RP0,g_audio_state_0
.org 0x1274
    LDXI R2,[RP3+1] ; audio.c:249      LDXI R2,[RP3+1]
.org 0x1277
    LDI R3,0x00 ; audio.c:250      LDI R3,0
.org 0x127A
    ADD16 RP0,RP1 ; audio.c:251      ADD16 RP0,RP1
.org 0x127C
    PUSH16 RP0 ; audio.c:252      PUSH16 RP0
.org 0x127E
    LDI16 RP0,0x0000 ; audio.c:253      LDI16 RP0,0x0000
.org 0x1282
    LDI R1,0x00 ; audio.c:254      LDI R1,0
.org 0x1285
    POP16 RP1 ; audio.c:255      POP16 RP1
.org 0x1287
    STX [RP1],R0 ; audio.c:256      STX [RP1],R0
.org 0x1289
    LDXI R0,[RP3+1] ; audio.c:258      LDXI R0,[RP3+1]
.org 0x128C
    LDI R1,0x00 ; audio.c:259      LDI R1,0
.org 0x128F
    MOV16 RP2,RP0 ; audio.c:260      MOV16 RP2,RP0
.org 0x1291
    INC16 RP0 ; audio.c:261      INC16 RP0
.org 0x1293
    LDI R1,0x00 ; audio.c:262      LDI R1,0
.org 0x1296
    STXI [RP3+1],R0 ; audio.c:263      STXI [RP3+1],R0
.org 0x1299
    MOV16 RP0,RP2 ; audio.c:264      MOV16 RP0,RP2
.org 0x129B
    JR -59 ; audio.c:265      JR L_25
.org 0x129D
    LDI16 RP0,0x8010 ; audio.c:270      LDI16 RP0,g_audio_state_0
.org 0x12A1
    PUSH16 RP0 ; audio.c:271      PUSH16 RP0
.org 0x12A3
    CALL 0x12B6 ; audio.c:272      CALL c_617564696F5F6972715F7374617274
.org 0x12A6
    ADJSP +2 ; audio.c:273      ADJSP +2
.org 0x12A8
    LDI16 RP0,0x0000 ; audio.c:275      LDI16 RP0,0
.org 0x12AC
    LDI16 RP1,0x0008 ; audio.c:277      LDI16 RP1,8
.org 0x12B0
    ADD16 RP3,RP1 ; audio.c:278      ADD16 RP3,RP1
.org 0x12B2
    RET ; audio.c:279      RET
.org 0x12B3
    HALT ; audio.c:281      HALT
.org 0x12B4
    JR -3 ; audio.c:282      JR __frame_fault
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
    LDXI R0,[RP3+2] ; boss.c:659      LDXI R0,[RP3+2]
.org 0x2182
    LDI R1,0x00 ; boss.c:660      LDI R1,0
.org 0x2185
    LDI16 RP1,0x0008 ; boss.c:661      LDI16 RP1,0x0008
.org 0x2189
    CMP16 RP0,RP1 ; boss.c:662      CMP16 RP0,RP1
.org 0x218B
    BLT +3 ; boss.c:663      BLT +3
.org 0x218D
    JMP 0x2293 ; boss.c:664      JMP L_73
.org 0x2190
    LDI16 RP0,0x8114 ; boss.c:665      LDI16 RP0,c_64726F7073
.org 0x2194
    LDXI R2,[RP3+2] ; boss.c:666      LDXI R2,[RP3+2]
.org 0x2197
    LDI R3,0x00 ; boss.c:667      LDI R3,0
.org 0x219A
    PUSH16 RP0 ; boss.c:668      PUSH16 RP0
.org 0x219C
    MOV16 RP0,RP1 ; boss.c:669      MOV16 RP0,RP1
.org 0x219E
    LDI16 RP1,0x0006 ; boss.c:670      LDI16 RP1,6
.org 0x21A2
    CALL 0x22A1 ; boss.c:671      CALL __mul
.org 0x21A5
    MOV16 RP1,RP0 ; boss.c:672      MOV16 RP1,RP0
.org 0x21A7
    POP16 RP0 ; boss.c:673      POP16 RP0
.org 0x21A9
    ADD16 RP0,RP1 ; boss.c:674      ADD16 RP0,RP1
.org 0x21AB
    LDI16 RP1,0x0004 ; boss.c:675      LDI16 RP1,4
.org 0x21AF
    ADD16 RP0,RP1 ; boss.c:676      ADD16 RP0,RP1
.org 0x21B1
    LDX R0,[RP0] ; boss.c:677      LDX R0,[RP0]
.org 0x21B3
    LDI R1,0x00 ; boss.c:678      LDI R1,0
.org 0x21B6
    OR R0,R1 ; boss.c:679      OR R0,R1
.org 0x21B8
    LDI16 RP0,0x0000 ; boss.c:680      LDI16 RP0,0
.org 0x21BC
    BNE +2 ; boss.c:681      BNE +2
.org 0x21BE
    INC16 RP0 ; boss.c:682      INC16 RP0
.org 0x21C0
    OR R0,R1 ; boss.c:683      OR R0,R1
.org 0x21C2
    BNE +3 ; boss.c:684      BNE +3
.org 0x21C4
    JMP 0x227E ; boss.c:685      JMP L_74
.org 0x21C7
    LDI16 RP0,0x8114 ; boss.c:686      LDI16 RP0,c_64726F7073
.org 0x21CB
    LDXI R2,[RP3+2] ; boss.c:687      LDXI R2,[RP3+2]
.org 0x21CE
    LDI R3,0x00 ; boss.c:688      LDI R3,0
.org 0x21D1
    PUSH16 RP0 ; boss.c:689      PUSH16 RP0
.org 0x21D3
    MOV16 RP0,RP1 ; boss.c:690      MOV16 RP0,RP1
.org 0x21D5
    LDI16 RP1,0x0006 ; boss.c:691      LDI16 RP1,6
.org 0x21D9
    CALL 0x22A1 ; boss.c:692      CALL __mul
.org 0x21DC
    MOV16 RP1,RP0 ; boss.c:693      MOV16 RP1,RP0
.org 0x21DE
    POP16 RP0 ; boss.c:694      POP16 RP0
.org 0x21E0
    ADD16 RP0,RP1 ; boss.c:695      ADD16 RP0,RP1
.org 0x21E2
    LDI16 RP1,0x0004 ; boss.c:696      LDI16 RP1,4
.org 0x21E6
    ADD16 RP0,RP1 ; boss.c:697      ADD16 RP0,RP1
.org 0x21E8
    PUSH16 RP0 ; boss.c:698      PUSH16 RP0
.org 0x21EA
    LDI16 RP0,0x0001 ; boss.c:699      LDI16 RP0,0x0001
.org 0x21EE
    LDI R1,0x00 ; boss.c:700      LDI R1,0
.org 0x21F1
    POP16 RP1 ; boss.c:701      POP16 RP1
.org 0x21F3
    STX [RP1],R0 ; boss.c:702      STX [RP1],R0
.org 0x21F5
    LDI16 RP0,0x8114 ; boss.c:703      LDI16 RP0,c_64726F7073
.org 0x21F9
    LDXI R2,[RP3+2] ; boss.c:704      LDXI R2,[RP3+2]
.org 0x21FC
    LDI R3,0x00 ; boss.c:705      LDI R3,0
.org 0x21FF
    PUSH16 RP0 ; boss.c:706      PUSH16 RP0
.org 0x2201
    MOV16 RP0,RP1 ; boss.c:707      MOV16 RP0,RP1
.org 0x2203
    LDI16 RP1,0x0006 ; boss.c:708      LDI16 RP1,6
.org 0x2207
    CALL 0x22A1 ; boss.c:709      CALL __mul
.org 0x220A
    MOV16 RP1,RP0 ; boss.c:710      MOV16 RP1,RP0
.org 0x220C
    POP16 RP0 ; boss.c:711      POP16 RP0
.org 0x220E
    ADD16 RP0,RP1 ; boss.c:712      ADD16 RP0,RP1
.org 0x2210
    LDI16 RP1,0x0005 ; boss.c:713      LDI16 RP1,5
.org 0x2214
    ADD16 RP0,RP1 ; boss.c:714      ADD16 RP0,RP1
.org 0x2216
    PUSH16 RP0 ; boss.c:715      PUSH16 RP0
.org 0x2218
    LDI16 RP0,0x0000 ; boss.c:716      LDI16 RP0,0x0000
.org 0x221C
    LDI R1,0x00 ; boss.c:717      LDI R1,0
.org 0x221F
    POP16 RP1 ; boss.c:718      POP16 RP1
.org 0x2221
    STX [RP1],R0 ; boss.c:719      STX [RP1],R0
.org 0x2223
    LDI16 RP0,0x8114 ; boss.c:720      LDI16 RP0,c_64726F7073
.org 0x2227
    LDXI R2,[RP3+2] ; boss.c:721      LDXI R2,[RP3+2]
.org 0x222A
    LDI R3,0x00 ; boss.c:722      LDI R3,0
.org 0x222D
    PUSH16 RP0 ; boss.c:723      PUSH16 RP0
.org 0x222F
    MOV16 RP0,RP1 ; boss.c:724      MOV16 RP0,RP1
.org 0x2231
    LDI16 RP1,0x0006 ; boss.c:725      LDI16 RP1,6
.org 0x2235
    CALL 0x22A1 ; boss.c:726      CALL __mul
.org 0x2238
    MOV16 RP1,RP0 ; boss.c:727      MOV16 RP1,RP0
.org 0x223A
    POP16 RP0 ; boss.c:728      POP16 RP0
.org 0x223C
    ADD16 RP0,RP1 ; boss.c:729      ADD16 RP0,RP1
.org 0x223E
    PUSH16 RP0 ; boss.c:730      PUSH16 RP0
.org 0x2240
    LDXI16 RP0,[RP3+0] ; boss.c:731      LDXI16 RP0,[RP3+0]
.org 0x2243
    POP16 RP1 ; boss.c:732      POP16 RP1
.org 0x2245
    STX16 [RP1],RP0 ; boss.c:733      STX16 [RP1],RP0
.org 0x2247
    LDI16 RP0,0x8114 ; boss.c:734      LDI16 RP0,c_64726F7073
.org 0x224B
    LDXI R2,[RP3+2] ; boss.c:735      LDXI R2,[RP3+2]
.org 0x224E
    LDI R3,0x00 ; boss.c:736      LDI R3,0
.org 0x2251
    PUSH16 RP0 ; boss.c:737      PUSH16 RP0
.org 0x2253
    MOV16 RP0,RP1 ; boss.c:738      MOV16 RP0,RP1
.org 0x2255
    LDI16 RP1,0x0006 ; boss.c:739      LDI16 RP1,6
.org 0x2259
    CALL 0x22A1 ; boss.c:740      CALL __mul
.org 0x225C
    MOV16 RP1,RP0 ; boss.c:741      MOV16 RP1,RP0
.org 0x225E
    POP16 RP0 ; boss.c:742      POP16 RP0
.org 0x2260
    ADD16 RP0,RP1 ; boss.c:743      ADD16 RP0,RP1
.org 0x2262
    LDI16 RP1,0x0002 ; boss.c:744      LDI16 RP1,2
.org 0x2266
    ADD16 RP0,RP1 ; boss.c:745      ADD16 RP0,RP1
.org 0x2268
    PUSH16 RP0 ; boss.c:746      PUSH16 RP0
.org 0x226A
    LD16 RP0,[0x802F] ; boss.c:747      LD16 RP0,[c_626F73735F79]
.org 0x226E
    LDI16 RP1,0x0020 ; boss.c:748      LDI16 RP1,0x0020
.org 0x2272
    ADD16 RP0,RP1 ; boss.c:749      ADD16 RP0,RP1
.org 0x2274
    POP16 RP1 ; boss.c:750      POP16 RP1
.org 0x2276
    STX16 [RP1],RP0 ; boss.c:751      STX16 [RP1],RP0
.org 0x2278
    LDI16 RP0,0x0000 ; boss.c:752      LDI16 RP0,0
.org 0x227C
    JR +25 ; boss.c:753      JR L_66
.org 0x227E
    LDXI R0,[RP3+2] ; boss.c:757      LDXI R0,[RP3+2]
.org 0x2281
    LDI R1,0x00 ; boss.c:758      LDI R1,0
.org 0x2284
    MOV16 RP2,RP0 ; boss.c:759      MOV16 RP2,RP0
.org 0x2286
    INC16 RP0 ; boss.c:760      INC16 RP0
.org 0x2288
    LDI R1,0x00 ; boss.c:761      LDI R1,0
.org 0x228B
    STXI [RP3+2],R0 ; boss.c:762      STXI [RP3+2],R0
.org 0x228E
    MOV16 RP0,RP2 ; boss.c:763      MOV16 RP0,RP2
.org 0x2290
    JMP 0x217F ; boss.c:764      JMP L_71
.org 0x2293
    LDI16 RP0,0x0000 ; boss.c:768      LDI16 RP0,0
.org 0x2297
    LDI16 RP1,0x0008 ; boss.c:770      LDI16 RP1,8
.org 0x229B
    ADD16 RP3,RP1 ; boss.c:771      ADD16 RP3,RP1
.org 0x229D
    RET ; boss.c:772      RET
.org 0x229E
    HALT ; boss.c:774      HALT
.org 0x229F
    JR -3 ; boss.c:775      JR __frame_fault
.org 0x22A1
    LDI16 RP2,0x0000 ; boss.c:778      LDI16 RP2,0
.org 0x22A5
    SHR R3 ; boss.c:780      SHR R3
.org 0x22A7
    RCR R2 ; boss.c:781      RCR R2
.org 0x22A9
    BCC +2 ; boss.c:782      BCC __mul_next
.org 0x22AB
    ADD16 RP2,RP0 ; boss.c:783      ADD16 RP2,RP0
.org 0x22AD
    ADD16 RP0,RP0 ; boss.c:785      ADD16 RP0,RP0
.org 0x22AF
    TEST R3,R3 ; boss.c:786      TEST R3,R3
.org 0x22B1
    BNE -14 ; boss.c:787      BNE __mul_loop
.org 0x22B3
    TEST R2,R2 ; boss.c:788      TEST R2,R2
.org 0x22B5
    BNE -18 ; boss.c:789      BNE __mul_loop
.org 0x22B7
    MOV16 RP0,RP2 ; boss.c:790      MOV16 RP0,RP2
.org 0x22B9
    RET ; boss.c:791      RET
.org 0x22BA
    PUSH16 RP3 ; boss.c:796      PUSH16 RP3
.org 0x22BC
    LDI R7,0x00 ; boss.c:797      LDI R7,0
.org 0x22BF
    TEST R1,R1 ; boss.c:798      TEST R1,R1
.org 0x22C1
    BPL +9 ; boss.c:799      BPL __div_rhs
.org 0x22C3
    NOT R0 ; boss.c:800      NOT R0
.org 0x22C5
    NOT R1 ; boss.c:801      NOT R1
.org 0x22C7
    INC16 RP0 ; boss.c:802      INC16 RP0
.org 0x22C9
    LDI R7,0x03 ; boss.c:803      LDI R7,3
.org 0x22CC
    TEST R3,R3 ; boss.c:805      TEST R3,R3
.org 0x22CE
    BPL +16 ; boss.c:806      BPL __div_run
.org 0x22D0
    NOT R2 ; boss.c:807      NOT R2
.org 0x22D2
    NOT R3 ; boss.c:808      NOT R3
.org 0x22D4
    INC16 RP1 ; boss.c:809      INC16 RP1
.org 0x22D6
    XORI R7,0x01 ; boss.c:810      XORI R7,1
.org 0x22D9
    JR +5 ; boss.c:811      JR __div_run
.org 0x22DB
    PUSH16 RP3 ; boss.c:813      PUSH16 RP3
.org 0x22DD
    LDI R7,0x00 ; boss.c:814      LDI R7,0
.org 0x22E0
    MOV R6,R2 ; boss.c:816      MOV R6,R2
.org 0x22E2
    OR R6,R3 ; boss.c:817      OR R6,R3
.org 0x22E4
    BEQ +46 ; boss.c:818      BEQ __div_zero
.org 0x22E6
    LDI R6,0x10 ; boss.c:819      LDI R6,16
.org 0x22E9
    LDI16 RP2,0x0000 ; boss.c:820      LDI16 RP2,0
.org 0x22ED
    ADD16 RP0,RP0 ; boss.c:822      ADD16 RP0,RP0
.org 0x22EF
    ADC16 RP2,RP2 ; boss.c:823      ADC16 RP2,RP2
.org 0x22F1
    CMP16 RP2,RP1 ; boss.c:824      CMP16 RP2,RP1
.org 0x22F3
    BLO +4 ; boss.c:825      BLO __div_next
.org 0x22F5
    SUB16 RP2,RP1 ; boss.c:826      SUB16 RP2,RP1
.org 0x22F7
    INC16 RP0 ; boss.c:827      INC16 RP0
.org 0x22F9
    DEC R6 ; boss.c:829      DEC R6
.org 0x22FB
    BNE -16 ; boss.c:830      BNE __div_loop
.org 0x22FD
    SHR R7 ; boss.c:831      SHR R7
.org 0x22FF
    BCC +6 ; boss.c:832      BCC __div_sign_r
.org 0x2301
    NOT R0 ; boss.c:833      NOT R0
.org 0x2303
    NOT R1 ; boss.c:834      NOT R1
.org 0x2305
    INC16 RP0 ; boss.c:835      INC16 RP0
.org 0x2307
    SHR R7 ; boss.c:837      SHR R7
.org 0x2309
    BCC +6 ; boss.c:838      BCC __div_done
.org 0x230B
    NOT R4 ; boss.c:839      NOT R4
.org 0x230D
    NOT R5 ; boss.c:840      NOT R5
.org 0x230F
    INC16 RP2 ; boss.c:841      INC16 RP2
.org 0x2311
    POP16 RP3 ; boss.c:843      POP16 RP3
.org 0x2313
    RET ; boss.c:844      RET
.org 0x2314
    HALT ; boss.c:846      HALT
.org 0x2315
    JR -3 ; boss.c:847      JR __div_zero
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
    LDXI R0,[RP3+0] ; effects.c:31      LDXI R0,[RP3+0]
.org 0x2336
    LDI R1,0x00 ; effects.c:32      LDI R1,0
.org 0x2339
    LDI16 RP1,0x0008 ; effects.c:33      LDI16 RP1,0x0008
.org 0x233D
    CMP16 RP0,RP1 ; effects.c:34      CMP16 RP0,RP1
.org 0x233F
    BGE +66 ; effects.c:35      BGE L_8
.org 0x2341
    LDI16 RP0,0x8034 ; effects.c:37      LDI16 RP0,g_fx_0
.org 0x2345
    LDXI R2,[RP3+0] ; effects.c:38      LDXI R2,[RP3+0]
.org 0x2348
    LDI R3,0x00 ; effects.c:39      LDI R3,0
.org 0x234B
    PUSH16 RP0 ; effects.c:40      PUSH16 RP0
.org 0x234D
    MOV16 RP0,RP1 ; effects.c:41      MOV16 RP0,RP1
.org 0x234F
    LDI16 RP1,0x0006 ; effects.c:42      LDI16 RP1,6
.org 0x2353
    CALL 0x2912 ; effects.c:43      CALL __mul
.org 0x2356
    MOV16 RP1,RP0 ; effects.c:44      MOV16 RP1,RP0
.org 0x2358
    POP16 RP0 ; effects.c:45      POP16 RP0
.org 0x235A
    ADD16 RP0,RP1 ; effects.c:46      ADD16 RP0,RP1
.org 0x235C
    LDI16 RP1,0x0004 ; effects.c:47      LDI16 RP1,4
.org 0x2360
    ADD16 RP0,RP1 ; effects.c:48      ADD16 RP0,RP1
.org 0x2362
    PUSH16 RP0 ; effects.c:49      PUSH16 RP0
.org 0x2364
    LDI16 RP0,0x0000 ; effects.c:50      LDI16 RP0,0x0000
.org 0x2368
    LDI R1,0x00 ; effects.c:51      LDI R1,0
.org 0x236B
    POP16 RP1 ; effects.c:52      POP16 RP1
.org 0x236D
    STX [RP1],R0 ; effects.c:53      STX [RP1],R0
.org 0x236F
    LDXI R0,[RP3+0] ; effects.c:55      LDXI R0,[RP3+0]
.org 0x2372
    LDI R1,0x00 ; effects.c:56      LDI R1,0
.org 0x2375
    MOV16 RP2,RP0 ; effects.c:57      MOV16 RP2,RP0
.org 0x2377
    INC16 RP0 ; effects.c:58      INC16 RP0
.org 0x2379
    LDI R1,0x00 ; effects.c:59      LDI R1,0
.org 0x237C
    STXI [RP3+0],R0 ; effects.c:60      STXI [RP3+0],R0
.org 0x237F
    MOV16 RP0,RP2 ; effects.c:61      MOV16 RP0,RP2
.org 0x2381
    JR -80 ; effects.c:62      JR L_6
.org 0x2383
    LDI16 RP0,0x0000 ; effects.c:66      LDI16 RP0,0
.org 0x2387
    LDI16 RP1,0x0008 ; effects.c:68      LDI16 RP1,8
.org 0x238B
    ADD16 RP3,RP1 ; effects.c:69      ADD16 RP3,RP1
.org 0x238D
    RET ; effects.c:70      RET
.org 0x238E
    LDI16 RP1,0x000C ; effects.c:74      LDI16 RP1,12
.org 0x2392
    SUB16 RP3,RP1 ; effects.c:75      SUB16 RP3,RP1
.org 0x2394
    LDI16 RP1,0xA000 ; effects.c:76      LDI16 RP1,0xA000
.org 0x2398
    CMP16 RP3,RP1 ; effects.c:77      CMP16 RP3,RP1
.org 0x239A
    BHS +3 ; effects.c:78      BHS +3
.org 0x239C
    JMP 0x290F ; effects.c:79      JMP __frame_fault
.org 0x239F
    LDS16 RP0,[SP+6] ; effects.c:80      LDS16 RP0,[SP+6]
.org 0x23A2
    STXI16 [RP3+0],RP0 ; effects.c:81      STXI16 [RP3+0],RP0
.org 0x23A5
    LDS16 RP0,[SP+4] ; effects.c:82      LDS16 RP0,[SP+4]
.org 0x23A8
    STXI16 [RP3+2],RP0 ; effects.c:83      STXI16 [RP3+2],RP0
.org 0x23AB
    LDS16 RP0,[SP+2] ; effects.c:84      LDS16 RP0,[SP+2]
.org 0x23AE
    STXI [RP3+4],R0 ; effects.c:85      STXI [RP3+4],R0
.org 0x23B1
    LDXI16 RP0,[RP3+0] ; effects.c:88      LDXI16 RP0,[RP3+0]
.org 0x23B4
    PUSH16 RP0 ; effects.c:89      PUSH16 RP0
.org 0x23B6
    LDXI16 RP0,[RP3+2] ; effects.c:90      LDXI16 RP0,[RP3+2]
.org 0x23B9
    PUSH16 RP0 ; effects.c:91      PUSH16 RP0
.org 0x23BB
    LDI16 RP0,0x0000 ; effects.c:92      LDI16 RP0,0x0000
.org 0x23BF
    LDI R1,0x00 ; effects.c:93      LDI R1,0
.org 0x23C2
    PUSH16 RP0 ; effects.c:94      PUSH16 RP0
.org 0x23C4
    CALL 0x27AF ; effects.c:95      CALL fn_add_78
.org 0x23C7
    ADJSP +6 ; effects.c:96      ADJSP +6
.org 0x23C9
    LDXI R0,[RP3+4] ; effects.c:97      LDXI R0,[RP3+4]
.org 0x23CC
    LDI R1,0x00 ; effects.c:98      LDI R1,0
.org 0x23CF
    OR R0,R1 ; effects.c:99      OR R0,R1
.org 0x23D1
    BEQ +74 ; effects.c:100      BEQ L_12
.org 0x23D3
    LDXI16 RP0,[RP3+0] ; effects.c:102      LDXI16 RP0,[RP3+0]
.org 0x23D6
    LDI16 RP1,0x0008 ; effects.c:103      LDI16 RP1,0x0008
.org 0x23DA
    SUB16 RP0,RP1 ; effects.c:104      SUB16 RP0,RP1
.org 0x23DC
    PUSH16 RP0 ; effects.c:105      PUSH16 RP0
.org 0x23DE
    LDXI16 RP0,[RP3+2] ; effects.c:106      LDXI16 RP0,[RP3+2]
.org 0x23E1
    LDI16 RP1,0x0006 ; effects.c:107      LDI16 RP1,0x0006
.org 0x23E5
    SUB16 RP0,RP1 ; effects.c:108      SUB16 RP0,RP1
.org 0x23E7
    PUSH16 RP0 ; effects.c:109      PUSH16 RP0
.org 0x23E9
    LDI16 RP0,0x0000 ; effects.c:110      LDI16 RP0,0x0000
.org 0x23ED
    LDI R1,0x00 ; effects.c:111      LDI R1,0
.org 0x23F0
    PUSH16 RP0 ; effects.c:112      PUSH16 RP0
.org 0x23F2
    CALL 0x27AF ; effects.c:113      CALL fn_add_78
.org 0x23F5
    ADJSP +6 ; effects.c:114      ADJSP +6
.org 0x23F7
    LDXI16 RP0,[RP3+0] ; effects.c:115      LDXI16 RP0,[RP3+0]
.org 0x23FA
    LDI16 RP1,0x0008 ; effects.c:116      LDI16 RP1,0x0008
.org 0x23FE
    ADD16 RP0,RP1 ; effects.c:117      ADD16 RP0,RP1
.org 0x2400
    PUSH16 RP0 ; effects.c:118      PUSH16 RP0
.org 0x2402
    LDXI16 RP0,[RP3+2] ; effects.c:119      LDXI16 RP0,[RP3+2]
.org 0x2405
    LDI16 RP1,0x0006 ; effects.c:120      LDI16 RP1,0x0006
.org 0x2409
    SUB16 RP0,RP1 ; effects.c:121      SUB16 RP0,RP1
.org 0x240B
    PUSH16 RP0 ; effects.c:122      PUSH16 RP0
.org 0x240D
    LDI16 RP0,0x0000 ; effects.c:123      LDI16 RP0,0x0000
.org 0x2411
    LDI R1,0x00 ; effects.c:124      LDI R1,0
.org 0x2414
    PUSH16 RP0 ; effects.c:125      PUSH16 RP0
.org 0x2416
    CALL 0x27AF ; effects.c:126      CALL fn_add_78
.org 0x2419
    ADJSP +6 ; effects.c:127      ADJSP +6
.org 0x241B
    JR +54 ; effects.c:129      JR L_13
.org 0x241D
    LDXI16 RP0,[RP3+0] ; effects.c:131      LDXI16 RP0,[RP3+0]
.org 0x2420
    PUSH16 RP0 ; effects.c:132      PUSH16 RP0
.org 0x2422
    LDXI16 RP0,[RP3+2] ; effects.c:133      LDXI16 RP0,[RP3+2]
.org 0x2425
    PUSH16 RP0 ; effects.c:134      PUSH16 RP0
.org 0x2427
    LDI16 RP0,0x0001 ; effects.c:135      LDI16 RP0,0x0001
.org 0x242B
    LDI R1,0x00 ; effects.c:136      LDI R1,0
.org 0x242E
    PUSH16 RP0 ; effects.c:137      PUSH16 RP0
.org 0x2430
    CALL 0x27AF ; effects.c:138      CALL fn_add_78
.org 0x2433
    ADJSP +6 ; effects.c:139      ADJSP +6
.org 0x2435
    LDXI16 RP0,[RP3+0] ; effects.c:140      LDXI16 RP0,[RP3+0]
.org 0x2438
    LDI16 RP1,0x0008 ; effects.c:141      LDI16 RP1,0x0008
.org 0x243C
    ADD16 RP0,RP1 ; effects.c:142      ADD16 RP0,RP1
.org 0x243E
    PUSH16 RP0 ; effects.c:143      PUSH16 RP0
.org 0x2440
    LDXI16 RP0,[RP3+2] ; effects.c:144      LDXI16 RP0,[RP3+2]
.org 0x2443
    PUSH16 RP0 ; effects.c:145      PUSH16 RP0
.org 0x2445
    LDI16 RP0,0x0002 ; effects.c:146      LDI16 RP0,0x0002
.org 0x2449
    LDI R1,0x00 ; effects.c:147      LDI R1,0
.org 0x244C
    PUSH16 RP0 ; effects.c:148      PUSH16 RP0
.org 0x244E
    CALL 0x27AF ; effects.c:149      CALL fn_add_78
.org 0x2451
    ADJSP +6 ; effects.c:150      ADJSP +6
.org 0x2453
    LDI16 RP0,0x0000 ; effects.c:154      LDI16 RP0,0
.org 0x2457
    LDI16 RP1,0x000C ; effects.c:156      LDI16 RP1,12
.org 0x245B
    ADD16 RP3,RP1 ; effects.c:157      ADD16 RP3,RP1
.org 0x245D
    RET ; effects.c:158      RET
.org 0x245E
    LDI16 RP1,0x0008 ; effects.c:162      LDI16 RP1,8
.org 0x2462
    SUB16 RP3,RP1 ; effects.c:163      SUB16 RP3,RP1
.org 0x2464
    LDI16 RP1,0xA000 ; effects.c:164      LDI16 RP1,0xA000
.org 0x2468
    CMP16 RP3,RP1 ; effects.c:165      CMP16 RP3,RP1
.org 0x246A
    BHS +3 ; effects.c:166      BHS +3
.org 0x246C
    JMP 0x290F ; effects.c:167      JMP __frame_fault
.org 0x246F
    LDI16 RP0,0x0000 ; effects.c:171      LDI16 RP0,0x0000
.org 0x2473
    LDI R1,0x00 ; effects.c:172      LDI R1,0
.org 0x2476
    STXI [RP3+0],R0 ; effects.c:173      STXI [RP3+0],R0
.org 0x2479
    LDXI R0,[RP3+0] ; effects.c:175      LDXI R0,[RP3+0]
.org 0x247C
    LDI R1,0x00 ; effects.c:176      LDI R1,0
.org 0x247F
    LDI16 RP1,0x0008 ; effects.c:177      LDI16 RP1,0x0008
.org 0x2483
    CMP16 RP0,RP1 ; effects.c:178      CMP16 RP0,RP1
.org 0x2485
    BLT +3 ; effects.c:179      BLT +3
.org 0x2487
    JMP 0x2632 ; effects.c:180      JMP L_23
.org 0x248A
    LDI16 RP0,0x8034 ; effects.c:181      LDI16 RP0,g_fx_0
.org 0x248E
    LDXI R2,[RP3+0] ; effects.c:182      LDXI R2,[RP3+0]
.org 0x2491
    LDI R3,0x00 ; effects.c:183      LDI R3,0
.org 0x2494
    PUSH16 RP0 ; effects.c:184      PUSH16 RP0
.org 0x2496
    MOV16 RP0,RP1 ; effects.c:185      MOV16 RP0,RP1
.org 0x2498
    LDI16 RP1,0x0006 ; effects.c:186      LDI16 RP1,6
.org 0x249C
    CALL 0x2912 ; effects.c:187      CALL __mul
.org 0x249F
    MOV16 RP1,RP0 ; effects.c:188      MOV16 RP1,RP0
.org 0x24A1
    POP16 RP0 ; effects.c:189      POP16 RP0
.org 0x24A3
    ADD16 RP0,RP1 ; effects.c:190      ADD16 RP0,RP1
.org 0x24A5
    LDI16 RP1,0x0004 ; effects.c:191      LDI16 RP1,4
.org 0x24A9
    ADD16 RP0,RP1 ; effects.c:192      ADD16 RP0,RP1
.org 0x24AB
    LDX R0,[RP0] ; effects.c:193      LDX R0,[RP0]
.org 0x24AD
    LDI R1,0x00 ; effects.c:194      LDI R1,0
.org 0x24B0
    OR R0,R1 ; effects.c:195      OR R0,R1
.org 0x24B2
    BNE +3 ; effects.c:196      BNE +3
.org 0x24B4
    JMP 0x261D ; effects.c:197      JMP L_24
.org 0x24B7
    LDI16 RP0,0x8064 ; effects.c:198      LDI16 RP0,g_age_48
.org 0x24BB
    LDXI R2,[RP3+0] ; effects.c:199      LDXI R2,[RP3+0]
.org 0x24BE
    LDI R3,0x00 ; effects.c:200      LDI R3,0
.org 0x24C1
    ADD16 RP0,RP1 ; effects.c:201      ADD16 RP0,RP1
.org 0x24C3
    PUSH16 RP0 ; effects.c:202      PUSH16 RP0
.org 0x24C5
    LDX R0,[RP0] ; effects.c:203      LDX R0,[RP0]
.org 0x24C7
    LDI R1,0x00 ; effects.c:204      LDI R1,0
.org 0x24CA
    MOV16 RP2,RP0 ; effects.c:205      MOV16 RP2,RP0
.org 0x24CC
    INC16 RP0 ; effects.c:206      INC16 RP0
.org 0x24CE
    LDI R1,0x00 ; effects.c:207      LDI R1,0
.org 0x24D1
    POP16 RP1 ; effects.c:208      POP16 RP1
.org 0x24D3
    STX [RP1],R0 ; effects.c:209      STX [RP1],R0
.org 0x24D5
    MOV16 RP0,RP2 ; effects.c:210      MOV16 RP0,RP2
.org 0x24D7
    LDI16 RP0,0x8064 ; effects.c:211      LDI16 RP0,g_age_48
.org 0x24DB
    LDXI R2,[RP3+0] ; effects.c:212      LDXI R2,[RP3+0]
.org 0x24DE
    LDI R3,0x00 ; effects.c:213      LDI R3,0
.org 0x24E1
    ADD16 RP0,RP1 ; effects.c:214      ADD16 RP0,RP1
.org 0x24E3
    LDX R0,[RP0] ; effects.c:215      LDX R0,[RP0]
.org 0x24E5
    LDI R1,0x00 ; effects.c:216      LDI R1,0
.org 0x24E8
    LDI16 RP1,0x0018 ; effects.c:217      LDI16 RP1,0x0018
.org 0x24EC
    CMP16 RP0,RP1 ; effects.c:218      CMP16 RP0,RP1
.org 0x24EE
    BLT +49 ; effects.c:219      BLT L_27
.org 0x24F0
    LDI16 RP0,0x8034 ; effects.c:221      LDI16 RP0,g_fx_0
.org 0x24F4
    LDXI R2,[RP3+0] ; effects.c:222      LDXI R2,[RP3+0]
.org 0x24F7
    LDI R3,0x00 ; effects.c:223      LDI R3,0
.org 0x24FA
    PUSH16 RP0 ; effects.c:224      PUSH16 RP0
.org 0x24FC
    MOV16 RP0,RP1 ; effects.c:225      MOV16 RP0,RP1
.org 0x24FE
    LDI16 RP1,0x0006 ; effects.c:226      LDI16 RP1,6
.org 0x2502
    CALL 0x2912 ; effects.c:227      CALL __mul
.org 0x2505
    MOV16 RP1,RP0 ; effects.c:228      MOV16 RP1,RP0
.org 0x2507
    POP16 RP0 ; effects.c:229      POP16 RP0
.org 0x2509
    ADD16 RP0,RP1 ; effects.c:230      ADD16 RP0,RP1
.org 0x250B
    LDI16 RP1,0x0004 ; effects.c:231      LDI16 RP1,4
.org 0x250F
    ADD16 RP0,RP1 ; effects.c:232      ADD16 RP0,RP1
.org 0x2511
    PUSH16 RP0 ; effects.c:233      PUSH16 RP0
.org 0x2513
    LDI16 RP0,0x0000 ; effects.c:234      LDI16 RP0,0x0000
.org 0x2517
    LDI R1,0x00 ; effects.c:235      LDI R1,0
.org 0x251A
    POP16 RP1 ; effects.c:236      POP16 RP1
.org 0x251C
    STX [RP1],R0 ; effects.c:237      STX [RP1],R0
.org 0x251E
    JMP 0x261D ; effects.c:238      JMP L_28
.org 0x2521
    LDI16 RP0,0x8034 ; effects.c:240      LDI16 RP0,g_fx_0
.org 0x2525
    LDXI R2,[RP3+0] ; effects.c:241      LDXI R2,[RP3+0]
.org 0x2528
    LDI R3,0x00 ; effects.c:242      LDI R3,0
.org 0x252B
    PUSH16 RP0 ; effects.c:243      PUSH16 RP0
.org 0x252D
    MOV16 RP0,RP1 ; effects.c:244      MOV16 RP0,RP1
.org 0x252F
    LDI16 RP1,0x0006 ; effects.c:245      LDI16 RP1,6
.org 0x2533
    CALL 0x2912 ; effects.c:246      CALL __mul
.org 0x2536
    MOV16 RP1,RP0 ; effects.c:247      MOV16 RP1,RP0
.org 0x2538
    POP16 RP0 ; effects.c:248      POP16 RP0
.org 0x253A
    ADD16 RP0,RP1 ; effects.c:249      ADD16 RP0,RP1
.org 0x253C
    LDI16 RP1,0x0005 ; effects.c:250      LDI16 RP1,5
.org 0x2540
    ADD16 RP0,RP1 ; effects.c:251      ADD16 RP0,RP1
.org 0x2542
    LDX R0,[RP0] ; effects.c:252      LDX R0,[RP0]
.org 0x2544
    LDI R1,0x00 ; effects.c:253      LDI R1,0
.org 0x2547
    OR R0,R1 ; effects.c:254      OR R0,R1
.org 0x2549
    BNE +3 ; effects.c:255      BNE +3
.org 0x254B
    JMP 0x261D ; effects.c:256      JMP L_29
.org 0x254E
    LDI16 RP0,0x8064 ; effects.c:257      LDI16 RP0,g_age_48
.org 0x2552
    LDXI R2,[RP3+0] ; effects.c:258      LDXI R2,[RP3+0]
.org 0x2555
    LDI R3,0x00 ; effects.c:259      LDI R3,0
.org 0x2558
    ADD16 RP0,RP1 ; effects.c:260      ADD16 RP0,RP1
.org 0x255A
    LDX R0,[RP0] ; effects.c:261      LDX R0,[RP0]
.org 0x255C
    LDI R1,0x00 ; effects.c:262      LDI R1,0
.org 0x255F
    ANDI R0,0x01 ; effects.c:263      ANDI R0,1
.org 0x2562
    LDI R1,0x00 ; effects.c:264      LDI R1,0
.org 0x2565
    OR R0,R1 ; effects.c:265      OR R0,R1
.org 0x2567
    BNE +3 ; effects.c:266      BNE +3
.org 0x2569
    JMP 0x25EE ; effects.c:267      JMP L_32
.org 0x256C
    LDI16 RP0,0x8034 ; effects.c:268      LDI16 RP0,g_fx_0
.org 0x2570
    LDXI R2,[RP3+0] ; effects.c:269      LDXI R2,[RP3+0]
.org 0x2573
    LDI R3,0x00 ; effects.c:270      LDI R3,0
.org 0x2576
    PUSH16 RP0 ; effects.c:271      PUSH16 RP0
.org 0x2578
    MOV16 RP0,RP1 ; effects.c:272      MOV16 RP0,RP1
.org 0x257A
    LDI16 RP1,0x0006 ; effects.c:273      LDI16 RP1,6
.org 0x257E
    CALL 0x2912 ; effects.c:274      CALL __mul
.org 0x2581
    MOV16 RP1,RP0 ; effects.c:275      MOV16 RP1,RP0
.org 0x2583
    POP16 RP0 ; effects.c:276      POP16 RP0
.org 0x2585
    ADD16 RP0,RP1 ; effects.c:277      ADD16 RP0,RP1
.org 0x2587
    LDI16 RP1,0x0005 ; effects.c:278      LDI16 RP1,5
.org 0x258B
    ADD16 RP0,RP1 ; effects.c:279      ADD16 RP0,RP1
.org 0x258D
    LDX R0,[RP0] ; effects.c:280      LDX R0,[RP0]
.org 0x258F
    LDI R1,0x00 ; effects.c:281      LDI R1,0
.org 0x2592
    LDI16 RP1,0x0001 ; effects.c:282      LDI16 RP1,0x0001
.org 0x2596
    CMP16 RP0,RP1 ; effects.c:283      CMP16 RP0,RP1
.org 0x2598
    BNE +43 ; effects.c:284      BNE L_35
.org 0x259A
    LDI16 RP0,0x8034 ; effects.c:286      LDI16 RP0,g_fx_0
.org 0x259E
    LDXI R2,[RP3+0] ; effects.c:287      LDXI R2,[RP3+0]
.org 0x25A1
    LDI R3,0x00 ; effects.c:288      LDI R3,0
.org 0x25A4
    PUSH16 RP0 ; effects.c:289      PUSH16 RP0
.org 0x25A6
    MOV16 RP0,RP1 ; effects.c:290      MOV16 RP0,RP1
.org 0x25A8
    LDI16 RP1,0x0006 ; effects.c:291      LDI16 RP1,6
.org 0x25AC
    CALL 0x2912 ; effects.c:292      CALL __mul
.org 0x25AF
    MOV16 RP1,RP0 ; effects.c:293      MOV16 RP1,RP0
.org 0x25B1
    POP16 RP0 ; effects.c:294      POP16 RP0
.org 0x25B3
    ADD16 RP0,RP1 ; effects.c:295      ADD16 RP0,RP1
.org 0x25B5
    PUSH16 RP0 ; effects.c:296      PUSH16 RP0
.org 0x25B7
    LDX16 RP0,[RP0] ; effects.c:297      LDX16 RP0,[RP0]
.org 0x25B9
    MOV16 RP2,RP0 ; effects.c:298      MOV16 RP2,RP0
.org 0x25BB
    DEC16 RP0 ; effects.c:299      DEC16 RP0
.org 0x25BD
    POP16 RP1 ; effects.c:300      POP16 RP1
.org 0x25BF
    STX16 [RP1],RP0 ; effects.c:301      STX16 [RP1],RP0
.org 0x25C1
    MOV16 RP0,RP2 ; effects.c:302      MOV16 RP0,RP2
.org 0x25C3
    JR +41 ; effects.c:303      JR L_36
.org 0x25C5
    LDI16 RP0,0x8034 ; effects.c:305      LDI16 RP0,g_fx_0
.org 0x25C9
    LDXI R2,[RP3+0] ; effects.c:306      LDXI R2,[RP3+0]
.org 0x25CC
    LDI R3,0x00 ; effects.c:307      LDI R3,0
.org 0x25CF
    PUSH16 RP0 ; effects.c:308      PUSH16 RP0
.org 0x25D1
    MOV16 RP0,RP1 ; effects.c:309      MOV16 RP0,RP1
.org 0x25D3
    LDI16 RP1,0x0006 ; effects.c:310      LDI16 RP1,6
.org 0x25D7
    CALL 0x2912 ; effects.c:311      CALL __mul
.org 0x25DA
    MOV16 RP1,RP0 ; effects.c:312      MOV16 RP1,RP0
.org 0x25DC
    POP16 RP0 ; effects.c:313      POP16 RP0
.org 0x25DE
    ADD16 RP0,RP1 ; effects.c:314      ADD16 RP0,RP1
.org 0x25E0
    PUSH16 RP0 ; effects.c:315      PUSH16 RP0
.org 0x25E2
    LDX16 RP0,[RP0] ; effects.c:316      LDX16 RP0,[RP0]
.org 0x25E4
    MOV16 RP2,RP0 ; effects.c:317      MOV16 RP2,RP0
.org 0x25E6
    INC16 RP0 ; effects.c:318      INC16 RP0
.org 0x25E8
    POP16 RP1 ; effects.c:319      POP16 RP1
.org 0x25EA
    STX16 [RP1],RP0 ; effects.c:320      STX16 [RP1],RP0
.org 0x25EC
    MOV16 RP0,RP2 ; effects.c:321      MOV16 RP0,RP2
.org 0x25EE
    LDI16 RP0,0x8034 ; effects.c:325      LDI16 RP0,g_fx_0
.org 0x25F2
    LDXI R2,[RP3+0] ; effects.c:326      LDXI R2,[RP3+0]
.org 0x25F5
    LDI R3,0x00 ; effects.c:327      LDI R3,0
.org 0x25F8
    PUSH16 RP0 ; effects.c:328      PUSH16 RP0
.org 0x25FA
    MOV16 RP0,RP1 ; effects.c:329      MOV16 RP0,RP1
.org 0x25FC
    LDI16 RP1,0x0006 ; effects.c:330      LDI16 RP1,6
.org 0x2600
    CALL 0x2912 ; effects.c:331      CALL __mul
.org 0x2603
    MOV16 RP1,RP0 ; effects.c:332      MOV16 RP1,RP0
.org 0x2605
    POP16 RP0 ; effects.c:333      POP16 RP0
.org 0x2607
    ADD16 RP0,RP1 ; effects.c:334      ADD16 RP0,RP1
.org 0x2609
    LDI16 RP1,0x0002 ; effects.c:335      LDI16 RP1,2
.org 0x260D
    ADD16 RP0,RP1 ; effects.c:336      ADD16 RP0,RP1
.org 0x260F
    PUSH16 RP0 ; effects.c:337      PUSH16 RP0
.org 0x2611
    LDX16 RP0,[RP0] ; effects.c:338      LDX16 RP0,[RP0]
.org 0x2613
    MOV16 RP2,RP0 ; effects.c:339      MOV16 RP2,RP0
.org 0x2615
    INC16 RP0 ; effects.c:340      INC16 RP0
.org 0x2617
    POP16 RP1 ; effects.c:341      POP16 RP1
.org 0x2619
    STX16 [RP1],RP0 ; effects.c:342      STX16 [RP1],RP0
.org 0x261B
    MOV16 RP0,RP2 ; effects.c:343      MOV16 RP0,RP2
.org 0x261D
    LDXI R0,[RP3+0] ; effects.c:350      LDXI R0,[RP3+0]
.org 0x2620
    LDI R1,0x00 ; effects.c:351      LDI R1,0
.org 0x2623
    MOV16 RP2,RP0 ; effects.c:352      MOV16 RP2,RP0
.org 0x2625
    INC16 RP0 ; effects.c:353      INC16 RP0
.org 0x2627
    LDI R1,0x00 ; effects.c:354      LDI R1,0
.org 0x262A
    STXI [RP3+0],R0 ; effects.c:355      STXI [RP3+0],R0
.org 0x262D
    MOV16 RP0,RP2 ; effects.c:356      MOV16 RP0,RP2
.org 0x262F
    JMP 0x2479 ; effects.c:357      JMP L_21
.org 0x2632
    LDI16 RP0,0x0000 ; effects.c:361      LDI16 RP0,0
.org 0x2636
    LDI16 RP1,0x0008 ; effects.c:363      LDI16 RP1,8
.org 0x263A
    ADD16 RP3,RP1 ; effects.c:364      ADD16 RP3,RP1
.org 0x263C
    RET ; effects.c:365      RET
.org 0x263D
    LDI16 RP1,0x0010 ; effects.c:369      LDI16 RP1,16
.org 0x2641
    SUB16 RP3,RP1 ; effects.c:370      SUB16 RP3,RP1
.org 0x2643
    LDI16 RP1,0xA000 ; effects.c:371      LDI16 RP1,0xA000
.org 0x2647
    CMP16 RP3,RP1 ; effects.c:372      CMP16 RP3,RP1
.org 0x2649
    BHS +3 ; effects.c:373      BHS +3
.org 0x264B
    JMP 0x290F ; effects.c:374      JMP __frame_fault
.org 0x264E
    LDI16 RP0,0x0000 ; effects.c:379      LDI16 RP0,0x0000
.org 0x2652
    LDI R1,0x00 ; effects.c:380      LDI R1,0
.org 0x2655
    STXI [RP3+0],R0 ; effects.c:381      STXI [RP3+0],R0
.org 0x2658
    LDXI R0,[RP3+0] ; effects.c:383      LDXI R0,[RP3+0]
.org 0x265B
    LDI R1,0x00 ; effects.c:384      LDI R1,0
.org 0x265E
    LDI16 RP1,0x0008 ; effects.c:385      LDI16 RP1,0x0008
.org 0x2662
    CMP16 RP0,RP1 ; effects.c:386      CMP16 RP0,RP1
.org 0x2664
    BLT +3 ; effects.c:387      BLT +3
.org 0x2666
    JMP 0x27A4 ; effects.c:388      JMP L_45
.org 0x2669
    LDI16 RP0,0x8034 ; effects.c:389      LDI16 RP0,g_fx_0
.org 0x266D
    LDXI R2,[RP3+0] ; effects.c:390      LDXI R2,[RP3+0]
.org 0x2670
    LDI R3,0x00 ; effects.c:391      LDI R3,0
.org 0x2673
    PUSH16 RP0 ; effects.c:392      PUSH16 RP0
.org 0x2675
    MOV16 RP0,RP1 ; effects.c:393      MOV16 RP0,RP1
.org 0x2677
    LDI16 RP1,0x0006 ; effects.c:394      LDI16 RP1,6
.org 0x267B
    CALL 0x2912 ; effects.c:395      CALL __mul
.org 0x267E
    MOV16 RP1,RP0 ; effects.c:396      MOV16 RP1,RP0
.org 0x2680
    POP16 RP0 ; effects.c:397      POP16 RP0
.org 0x2682
    ADD16 RP0,RP1 ; effects.c:398      ADD16 RP0,RP1
.org 0x2684
    LDI16 RP1,0x0005 ; effects.c:399      LDI16 RP1,5
.org 0x2688
    ADD16 RP0,RP1 ; effects.c:400      ADD16 RP0,RP1
.org 0x268A
    LDX R0,[RP0] ; effects.c:401      LDX R0,[RP0]
.org 0x268C
    LDI R1,0x00 ; effects.c:402      LDI R1,0
.org 0x268F
    OR R0,R1 ; effects.c:403      OR R0,R1
.org 0x2691
    BEQ +6 ; effects.c:404      BEQ L_47
.org 0x2693
    LDI16 RP0,0x802C ; effects.c:406      LDI16 RP0,0x802C
.org 0x2697
    JR +49 ; effects.c:407      JR L_48
.org 0x2699
    LDI16 RP0,0x8020 ; effects.c:409      LDI16 RP0,0x8020
.org 0x269D
    PUSH16 RP0 ; effects.c:410      PUSH16 RP0
.org 0x269F
    LDI16 RP0,0x8064 ; effects.c:411      LDI16 RP0,g_age_48
.org 0x26A3
    LDXI R2,[RP3+0] ; effects.c:412      LDXI R2,[RP3+0]
.org 0x26A6
    LDI R3,0x00 ; effects.c:413      LDI R3,0
.org 0x26A9
    ADD16 RP0,RP1 ; effects.c:414      ADD16 RP0,RP1
.org 0x26AB
    LDX R0,[RP0] ; effects.c:415      LDX R0,[RP0]
.org 0x26AD
    LDI R1,0x00 ; effects.c:416      LDI R1,0
.org 0x26B0
    SAR R1 ; effects.c:417      SAR R1
.org 0x26B2
    RCR R0 ; effects.c:418      RCR R0
.org 0x26B4
    SAR R1 ; effects.c:419      SAR R1
.org 0x26B6
    RCR R0 ; effects.c:420      RCR R0
.org 0x26B8
    SAR R1 ; effects.c:421      SAR R1
.org 0x26BA
    RCR R0 ; effects.c:422      RCR R0
.org 0x26BC
    SHL R0 ; effects.c:423      SHL R0
.org 0x26BE
    RCL R1 ; effects.c:424      RCL R1
.org 0x26C0
    SHL R0 ; effects.c:425      SHL R0
.org 0x26C2
    RCL R1 ; effects.c:426      RCL R1
.org 0x26C4
    MOV16 RP1,RP0 ; effects.c:427      MOV16 RP1,RP0
.org 0x26C6
    POP16 RP0 ; effects.c:428      POP16 RP0
.org 0x26C8
    ADD16 RP0,RP1 ; effects.c:429      ADD16 RP0,RP1
.org 0x26CA
    STXI16 [RP3+1],RP0 ; effects.c:431      STXI16 [RP3+1],RP0
.org 0x26CD
    LDXI R0,[RP3+0] ; effects.c:432      LDXI R0,[RP3+0]
.org 0x26D0
    LDI R1,0x00 ; effects.c:433      LDI R1,0
.org 0x26D3
    LDI R1,0x00 ; effects.c:434      LDI R1,0
.org 0x26D6
    PUSH16 RP0 ; effects.c:435      PUSH16 RP0
.org 0x26D8
    LDI16 RP0,0x8034 ; effects.c:436      LDI16 RP0,g_fx_0
.org 0x26DC
    LDXI R2,[RP3+0] ; effects.c:437      LDXI R2,[RP3+0]
.org 0x26DF
    LDI R3,0x00 ; effects.c:438      LDI R3,0
.org 0x26E2
    PUSH16 RP0 ; effects.c:439      PUSH16 RP0
.org 0x26E4
    MOV16 RP0,RP1 ; effects.c:440      MOV16 RP0,RP1
.org 0x26E6
    LDI16 RP1,0x0006 ; effects.c:441      LDI16 RP1,6
.org 0x26EA
    CALL 0x2912 ; effects.c:442      CALL __mul
.org 0x26ED
    MOV16 RP1,RP0 ; effects.c:443      MOV16 RP1,RP0
.org 0x26EF
    POP16 RP0 ; effects.c:444      POP16 RP0
.org 0x26F1
    ADD16 RP0,RP1 ; effects.c:445      ADD16 RP0,RP1
.org 0x26F3
    LDX16 RP0,[RP0] ; effects.c:446      LDX16 RP0,[RP0]
.org 0x26F5
    PUSH16 RP0 ; effects.c:447      PUSH16 RP0
.org 0x26F7
    LDI16 RP0,0x8034 ; effects.c:448      LDI16 RP0,g_fx_0
.org 0x26FB
    LDXI R2,[RP3+0] ; effects.c:449      LDXI R2,[RP3+0]
.org 0x26FE
    LDI R3,0x00 ; effects.c:450      LDI R3,0
.org 0x2701
    PUSH16 RP0 ; effects.c:451      PUSH16 RP0
.org 0x2703
    MOV16 RP0,RP1 ; effects.c:452      MOV16 RP0,RP1
.org 0x2705
    LDI16 RP1,0x0006 ; effects.c:453      LDI16 RP1,6
.org 0x2709
    CALL 0x2912 ; effects.c:454      CALL __mul
.org 0x270C
    MOV16 RP1,RP0 ; effects.c:455      MOV16 RP1,RP0
.org 0x270E
    POP16 RP0 ; effects.c:456      POP16 RP0
.org 0x2710
    ADD16 RP0,RP1 ; effects.c:457      ADD16 RP0,RP1
.org 0x2712
    LDI16 RP1,0x0002 ; effects.c:458      LDI16 RP1,2
.org 0x2716
    ADD16 RP0,RP1 ; effects.c:459      ADD16 RP0,RP1
.org 0x2718
    LDX16 RP0,[RP0] ; effects.c:460      LDX16 RP0,[RP0]
.org 0x271A
    PUSH16 RP0 ; effects.c:461      PUSH16 RP0
.org 0x271C
    LDXI16 RP0,[RP3+1] ; effects.c:462      LDXI16 RP0,[RP3+1]
.org 0x271F
    PUSH16 RP0 ; effects.c:463      PUSH16 RP0
.org 0x2721
    LDI16 RP0,0x8034 ; effects.c:464      LDI16 RP0,g_fx_0
.org 0x2725
    LDXI R2,[RP3+0] ; effects.c:465      LDXI R2,[RP3+0]
.org 0x2728
    LDI R3,0x00 ; effects.c:466      LDI R3,0
.org 0x272B
    PUSH16 RP0 ; effects.c:467      PUSH16 RP0
.org 0x272D
    MOV16 RP0,RP1 ; effects.c:468      MOV16 RP0,RP1
.org 0x272F
    LDI16 RP1,0x0006 ; effects.c:469      LDI16 RP1,6
.org 0x2733
    CALL 0x2912 ; effects.c:470      CALL __mul
.org 0x2736
    MOV16 RP1,RP0 ; effects.c:471      MOV16 RP1,RP0
.org 0x2738
    POP16 RP0 ; effects.c:472      POP16 RP0
.org 0x273A
    ADD16 RP0,RP1 ; effects.c:473      ADD16 RP0,RP1
.org 0x273C
    LDI16 RP1,0x0004 ; effects.c:474      LDI16 RP1,4
.org 0x2740
    ADD16 RP0,RP1 ; effects.c:475      ADD16 RP0,RP1
.org 0x2742
    LDX R0,[RP0] ; effects.c:476      LDX R0,[RP0]
.org 0x2744
    LDI R1,0x00 ; effects.c:477      LDI R1,0
.org 0x2747
    OR R0,R1 ; effects.c:478      OR R0,R1
.org 0x2749
    BEQ +54 ; effects.c:479      BEQ L_49
.org 0x274B
    LDI16 RP0,0x8034 ; effects.c:481      LDI16 RP0,g_fx_0
.org 0x274F
    LDXI R2,[RP3+0] ; effects.c:482      LDXI R2,[RP3+0]
.org 0x2752
    LDI R3,0x00 ; effects.c:483      LDI R3,0
.org 0x2755
    PUSH16 RP0 ; effects.c:484      PUSH16 RP0
.org 0x2757
    MOV16 RP0,RP1 ; effects.c:485      MOV16 RP0,RP1
.org 0x2759
    LDI16 RP1,0x0006 ; effects.c:486      LDI16 RP1,6
.org 0x275D
    CALL 0x2912 ; effects.c:487      CALL __mul
.org 0x2760
    MOV16 RP1,RP0 ; effects.c:488      MOV16 RP1,RP0
.org 0x2762
    POP16 RP0 ; effects.c:489      POP16 RP0
.org 0x2764
    ADD16 RP0,RP1 ; effects.c:490      ADD16 RP0,RP1
.org 0x2766
    LDI16 RP1,0x0005 ; effects.c:491      LDI16 RP1,5
.org 0x276A
    ADD16 RP0,RP1 ; effects.c:492      ADD16 RP0,RP1
.org 0x276C
    LDX R0,[RP0] ; effects.c:493      LDX R0,[RP0]
.org 0x276E
    LDI R1,0x00 ; effects.c:494      LDI R1,0
.org 0x2771
    OR R0,R1 ; effects.c:495      OR R0,R1
.org 0x2773
    BEQ +6 ; effects.c:496      BEQ L_51
.org 0x2775
    LDI16 RP0,0x0001 ; effects.c:498      LDI16 RP0,0x0001
.org 0x2779
    JR +4 ; effects.c:499      JR L_52
.org 0x277B
    LDI16 RP0,0x0003 ; effects.c:501      LDI16 RP0,0x0003
.org 0x277F
    JR +4 ; effects.c:503      JR L_50
.org 0x2781
    LDI16 RP0,0x0000 ; effects.c:505      LDI16 RP0,0x0000
.org 0x2785
    LDI R1,0x00 ; effects.c:507      LDI R1,0
.org 0x2788
    PUSH16 RP0 ; effects.c:508      PUSH16 RP0
.org 0x278A
    CALL 0x46BE ; effects.c:509      CALL c_67726170686963735F656666656374
.org 0x278D
    ADJSP +10 ; effects.c:510      ADJSP +10
.org 0x278F
    LDXI R0,[RP3+0] ; effects.c:513      LDXI R0,[RP3+0]
.org 0x2792
    LDI R1,0x00 ; effects.c:514      LDI R1,0
.org 0x2795
    MOV16 RP2,RP0 ; effects.c:515      MOV16 RP2,RP0
.org 0x2797
    INC16 RP0 ; effects.c:516      INC16 RP0
.org 0x2799
    LDI R1,0x00 ; effects.c:517      LDI R1,0
.org 0x279C
    STXI [RP3+0],R0 ; effects.c:518      STXI [RP3+0],R0
.org 0x279F
    MOV16 RP0,RP2 ; effects.c:519      MOV16 RP0,RP2
.org 0x27A1
    JMP 0x2658 ; effects.c:520      JMP L_43
.org 0x27A4
    LDI16 RP0,0x0000 ; effects.c:524      LDI16 RP0,0
.org 0x27A8
    LDI16 RP1,0x0010 ; effects.c:526      LDI16 RP1,16
.org 0x27AC
    ADD16 RP3,RP1 ; effects.c:527      ADD16 RP3,RP1
.org 0x27AE
    RET ; effects.c:528      RET
.org 0x27AF
    LDI16 RP1,0x0008 ; effects.c:532      LDI16 RP1,8
.org 0x27B3
    SUB16 RP3,RP1 ; effects.c:533      SUB16 RP3,RP1
.org 0x27B5
    LDI16 RP1,0xA000 ; effects.c:534      LDI16 RP1,0xA000
.org 0x27B9
    CMP16 RP3,RP1 ; effects.c:535      CMP16 RP3,RP1
.org 0x27BB
    BHS +3 ; effects.c:536      BHS +3
.org 0x27BD
    JMP 0x290F ; effects.c:537      JMP __frame_fault
.org 0x27C0
    LDS16 RP0,[SP+6] ; effects.c:538      LDS16 RP0,[SP+6]
.org 0x27C3
    STXI16 [RP3+0],RP0 ; effects.c:539      STXI16 [RP3+0],RP0
.org 0x27C6
    LDS16 RP0,[SP+4] ; effects.c:540      LDS16 RP0,[SP+4]
.org 0x27C9
    STXI16 [RP3+2],RP0 ; effects.c:541      STXI16 [RP3+2],RP0
.org 0x27CC
    LDS16 RP0,[SP+2] ; effects.c:542      LDS16 RP0,[SP+2]
.org 0x27CF
    STXI [RP3+4],R0 ; effects.c:543      STXI [RP3+4],R0
.org 0x27D2
    LDI16 RP0,0x0000 ; effects.c:546      LDI16 RP0,0x0000
.org 0x27D6
    LDI R1,0x00 ; effects.c:547      LDI R1,0
.org 0x27D9
    STXI [RP3+5],R0 ; effects.c:548      STXI [RP3+5],R0
.org 0x27DC
    LDXI R0,[RP3+5] ; effects.c:550      LDXI R0,[RP3+5]
.org 0x27DF
    LDI R1,0x00 ; effects.c:551      LDI R1,0
.org 0x27E2
    LDI16 RP1,0x0008 ; effects.c:552      LDI16 RP1,0x0008
.org 0x27E6
    CMP16 RP0,RP1 ; effects.c:553      CMP16 RP0,RP1
.org 0x27E8
    BLT +3 ; effects.c:554      BLT +3
.org 0x27EA
    JMP 0x2904 ; effects.c:555      JMP L_60
.org 0x27ED
    LDI16 RP0,0x8034 ; effects.c:556      LDI16 RP0,g_fx_0
.org 0x27F1
    LDXI R2,[RP3+5] ; effects.c:557      LDXI R2,[RP3+5]
.org 0x27F4
    LDI R3,0x00 ; effects.c:558      LDI R3,0
.org 0x27F7
    PUSH16 RP0 ; effects.c:559      PUSH16 RP0
.org 0x27F9
    MOV16 RP0,RP1 ; effects.c:560      MOV16 RP0,RP1
.org 0x27FB
    LDI16 RP1,0x0006 ; effects.c:561      LDI16 RP1,6
.org 0x27FF
    CALL 0x2912 ; effects.c:562      CALL __mul
.org 0x2802
    MOV16 RP1,RP0 ; effects.c:563      MOV16 RP1,RP0
.org 0x2804
    POP16 RP0 ; effects.c:564      POP16 RP0
.org 0x2806
    ADD16 RP0,RP1 ; effects.c:565      ADD16 RP0,RP1
.org 0x2808
    LDI16 RP1,0x0004 ; effects.c:566      LDI16 RP1,4
.org 0x280C
    ADD16 RP0,RP1 ; effects.c:567      ADD16 RP0,RP1
.org 0x280E
    LDX R0,[RP0] ; effects.c:568      LDX R0,[RP0]
.org 0x2810
    LDI R1,0x00 ; effects.c:569      LDI R1,0
.org 0x2813
    OR R0,R1 ; effects.c:570      OR R0,R1
.org 0x2815
    LDI16 RP0,0x0000 ; effects.c:571      LDI16 RP0,0
.org 0x2819
    BNE +2 ; effects.c:572      BNE +2
.org 0x281B
    INC16 RP0 ; effects.c:573      INC16 RP0
.org 0x281D
    OR R0,R1 ; effects.c:574      OR R0,R1
.org 0x281F
    BNE +3 ; effects.c:575      BNE +3
.org 0x2821
    JMP 0x28EF ; effects.c:576      JMP L_61
.org 0x2824
    LDI16 RP0,0x8034 ; effects.c:577      LDI16 RP0,g_fx_0
.org 0x2828
    LDXI R2,[RP3+5] ; effects.c:578      LDXI R2,[RP3+5]
.org 0x282B
    LDI R3,0x00 ; effects.c:579      LDI R3,0
.org 0x282E
    PUSH16 RP0 ; effects.c:580      PUSH16 RP0
.org 0x2830
    MOV16 RP0,RP1 ; effects.c:581      MOV16 RP0,RP1
.org 0x2832
    LDI16 RP1,0x0006 ; effects.c:582      LDI16 RP1,6
.org 0x2836
    CALL 0x2912 ; effects.c:583      CALL __mul
.org 0x2839
    MOV16 RP1,RP0 ; effects.c:584      MOV16 RP1,RP0
.org 0x283B
    POP16 RP0 ; effects.c:585      POP16 RP0
.org 0x283D
    ADD16 RP0,RP1 ; effects.c:586      ADD16 RP0,RP1
.org 0x283F
    PUSH16 RP0 ; effects.c:587      PUSH16 RP0
.org 0x2841
    LDXI16 RP0,[RP3+0] ; effects.c:588      LDXI16 RP0,[RP3+0]
.org 0x2844
    POP16 RP1 ; effects.c:589      POP16 RP1
.org 0x2846
    STX16 [RP1],RP0 ; effects.c:590      STX16 [RP1],RP0
.org 0x2848
    LDI16 RP0,0x8034 ; effects.c:591      LDI16 RP0,g_fx_0
.org 0x284C
    LDXI R2,[RP3+5] ; effects.c:592      LDXI R2,[RP3+5]
.org 0x284F
    LDI R3,0x00 ; effects.c:593      LDI R3,0
.org 0x2852
    PUSH16 RP0 ; effects.c:594      PUSH16 RP0
.org 0x2854
    MOV16 RP0,RP1 ; effects.c:595      MOV16 RP0,RP1
.org 0x2856
    LDI16 RP1,0x0006 ; effects.c:596      LDI16 RP1,6
.org 0x285A
    CALL 0x2912 ; effects.c:597      CALL __mul
.org 0x285D
    MOV16 RP1,RP0 ; effects.c:598      MOV16 RP1,RP0
.org 0x285F
    POP16 RP0 ; effects.c:599      POP16 RP0
.org 0x2861
    ADD16 RP0,RP1 ; effects.c:600      ADD16 RP0,RP1
.org 0x2863
    LDI16 RP1,0x0002 ; effects.c:601      LDI16 RP1,2
.org 0x2867
    ADD16 RP0,RP1 ; effects.c:602      ADD16 RP0,RP1
.org 0x2869
    PUSH16 RP0 ; effects.c:603      PUSH16 RP0
.org 0x286B
    LDXI16 RP0,[RP3+2] ; effects.c:604      LDXI16 RP0,[RP3+2]
.org 0x286E
    POP16 RP1 ; effects.c:605      POP16 RP1
.org 0x2870
    STX16 [RP1],RP0 ; effects.c:606      STX16 [RP1],RP0
.org 0x2872
    LDI16 RP0,0x8034 ; effects.c:607      LDI16 RP0,g_fx_0
.org 0x2876
    LDXI R2,[RP3+5] ; effects.c:608      LDXI R2,[RP3+5]
.org 0x2879
    LDI R3,0x00 ; effects.c:609      LDI R3,0
.org 0x287C
    PUSH16 RP0 ; effects.c:610      PUSH16 RP0
.org 0x287E
    MOV16 RP0,RP1 ; effects.c:611      MOV16 RP0,RP1
.org 0x2880
    LDI16 RP1,0x0006 ; effects.c:612      LDI16 RP1,6
.org 0x2884
    CALL 0x2912 ; effects.c:613      CALL __mul
.org 0x2887
    MOV16 RP1,RP0 ; effects.c:614      MOV16 RP1,RP0
.org 0x2889
    POP16 RP0 ; effects.c:615      POP16 RP0
.org 0x288B
    ADD16 RP0,RP1 ; effects.c:616      ADD16 RP0,RP1
.org 0x288D
    LDI16 RP1,0x0005 ; effects.c:617      LDI16 RP1,5
.org 0x2891
    ADD16 RP0,RP1 ; effects.c:618      ADD16 RP0,RP1
.org 0x2893
    PUSH16 RP0 ; effects.c:619      PUSH16 RP0
.org 0x2895
    LDXI R0,[RP3+4] ; effects.c:620      LDXI R0,[RP3+4]
.org 0x2898
    LDI R1,0x00 ; effects.c:621      LDI R1,0
.org 0x289B
    LDI R1,0x00 ; effects.c:622      LDI R1,0
.org 0x289E
    POP16 RP1 ; effects.c:623      POP16 RP1
.org 0x28A0
    STX [RP1],R0 ; effects.c:624      STX [RP1],R0
.org 0x28A2
    LDI16 RP0,0x8034 ; effects.c:625      LDI16 RP0,g_fx_0
.org 0x28A6
    LDXI R2,[RP3+5] ; effects.c:626      LDXI R2,[RP3+5]
.org 0x28A9
    LDI R3,0x00 ; effects.c:627      LDI R3,0
.org 0x28AC
    PUSH16 RP0 ; effects.c:628      PUSH16 RP0
.org 0x28AE
    MOV16 RP0,RP1 ; effects.c:629      MOV16 RP0,RP1
.org 0x28B0
    LDI16 RP1,0x0006 ; effects.c:630      LDI16 RP1,6
.org 0x28B4
    CALL 0x2912 ; effects.c:631      CALL __mul
.org 0x28B7
    MOV16 RP1,RP0 ; effects.c:632      MOV16 RP1,RP0
.org 0x28B9
    POP16 RP0 ; effects.c:633      POP16 RP0
.org 0x28BB
    ADD16 RP0,RP1 ; effects.c:634      ADD16 RP0,RP1
.org 0x28BD
    LDI16 RP1,0x0004 ; effects.c:635      LDI16 RP1,4
.org 0x28C1
    ADD16 RP0,RP1 ; effects.c:636      ADD16 RP0,RP1
.org 0x28C3
    PUSH16 RP0 ; effects.c:637      PUSH16 RP0
.org 0x28C5
    LDI16 RP0,0x0001 ; effects.c:638      LDI16 RP0,0x0001
.org 0x28C9
    LDI R1,0x00 ; effects.c:639      LDI R1,0
.org 0x28CC
    POP16 RP1 ; effects.c:640      POP16 RP1
.org 0x28CE
    STX [RP1],R0 ; effects.c:641      STX [RP1],R0
.org 0x28D0
    LDI16 RP0,0x8064 ; effects.c:642      LDI16 RP0,g_age_48
.org 0x28D4
    LDXI R2,[RP3+5] ; effects.c:643      LDXI R2,[RP3+5]
.org 0x28D7
    LDI R3,0x00 ; effects.c:644      LDI R3,0
.org 0x28DA
    ADD16 RP0,RP1 ; effects.c:645      ADD16 RP0,RP1
.org 0x28DC
    PUSH16 RP0 ; effects.c:646      PUSH16 RP0
.org 0x28DE
    LDI16 RP0,0x0000 ; effects.c:647      LDI16 RP0,0x0000
.org 0x28E2
    LDI R1,0x00 ; effects.c:648      LDI R1,0
.org 0x28E5
    POP16 RP1 ; effects.c:649      POP16 RP1
.org 0x28E7
    STX [RP1],R0 ; effects.c:650      STX [RP1],R0
.org 0x28E9
    LDI16 RP0,0x0000 ; effects.c:651      LDI16 RP0,0
.org 0x28ED
    JR +25 ; effects.c:652      JR L_53
.org 0x28EF
    LDXI R0,[RP3+5] ; effects.c:656      LDXI R0,[RP3+5]
.org 0x28F2
    LDI R1,0x00 ; effects.c:657      LDI R1,0
.org 0x28F5
    MOV16 RP2,RP0 ; effects.c:658      MOV16 RP2,RP0
.org 0x28F7
    INC16 RP0 ; effects.c:659      INC16 RP0
.org 0x28F9
    LDI R1,0x00 ; effects.c:660      LDI R1,0
.org 0x28FC
    STXI [RP3+5],R0 ; effects.c:661      STXI [RP3+5],R0
.org 0x28FF
    MOV16 RP0,RP2 ; effects.c:662      MOV16 RP0,RP2
.org 0x2901
    JMP 0x27DC ; effects.c:663      JMP L_58
.org 0x2904
    LDI16 RP0,0x0000 ; effects.c:667      LDI16 RP0,0
.org 0x2908
    LDI16 RP1,0x0008 ; effects.c:669      LDI16 RP1,8
.org 0x290C
    ADD16 RP3,RP1 ; effects.c:670      ADD16 RP3,RP1
.org 0x290E
    RET ; effects.c:671      RET
.org 0x290F
    HALT ; effects.c:673      HALT
.org 0x2910
    JR -3 ; effects.c:674      JR __frame_fault
.org 0x2912
    LDI16 RP2,0x0000 ; effects.c:677      LDI16 RP2,0
.org 0x2916
    SHR R3 ; effects.c:679      SHR R3
.org 0x2918
    RCR R2 ; effects.c:680      RCR R2
.org 0x291A
    BCC +2 ; effects.c:681      BCC __mul_next
.org 0x291C
    ADD16 RP2,RP0 ; effects.c:682      ADD16 RP2,RP0
.org 0x291E
    ADD16 RP0,RP0 ; effects.c:684      ADD16 RP0,RP0
.org 0x2920
    TEST R3,R3 ; effects.c:685      TEST R3,R3
.org 0x2922
    BNE -14 ; effects.c:686      BNE __mul_loop
.org 0x2924
    TEST R2,R2 ; effects.c:687      TEST R2,R2
.org 0x2926
    BNE -18 ; effects.c:688      BNE __mul_loop
.org 0x2928
    MOV16 RP0,RP2 ; effects.c:689      MOV16 RP0,RP2
.org 0x292A
    RET ; effects.c:690      RET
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
    JMP 0x4432 ; game.c:153      JMP __frame_fault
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
    JMP 0x4432 ; game.c:191      JMP __frame_fault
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
    CALL 0x4435 ; game.c:258      CALL __mul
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
    CALL 0x3AEF ; game.c:389      CALL fn_shoot_80
.org 0x2C03
    LDI16 RP0,0x0000 ; game.c:392      LDI16 RP0,0x0000
.org 0x2C07
    LDI R1,0x00 ; game.c:393      LDI R1,0
.org 0x2C0A
    STXI [RP3+3],R0 ; game.c:394      STXI [RP3+3],R0
.org 0x2C0D
    LDXI R0,[RP3+3] ; game.c:396      LDXI R0,[RP3+3]
.org 0x2C10
    LDI R1,0x00 ; game.c:397      LDI R1,0
.org 0x2C13
    LDI16 RP1,0x000C ; game.c:398      LDI16 RP1,0x000C
.org 0x2C17
    CMP16 RP0,RP1 ; game.c:399      CMP16 RP0,RP1
.org 0x2C19
    BLT +3 ; game.c:400      BLT +3
.org 0x2C1B
    JMP 0x2CBA ; game.c:401      JMP L_48
.org 0x2C1E
    LDI16 RP0,0x806C ; game.c:402      LDI16 RP0,c_636869636B656E73
.org 0x2C22
    LDXI R2,[RP3+3] ; game.c:403      LDXI R2,[RP3+3]
.org 0x2C25
    LDI R3,0x00 ; game.c:404      LDI R3,0
.org 0x2C28
    ADD16 RP1,RP1 ; game.c:405      ADD16 RP1,RP1
.org 0x2C2A
    ADD16 RP1,RP1 ; game.c:406      ADD16 RP1,RP1
.org 0x2C2C
    ADD16 RP1,RP1 ; game.c:407      ADD16 RP1,RP1
.org 0x2C2E
    ADD16 RP0,RP1 ; game.c:408      ADD16 RP0,RP1
.org 0x2C30
    LDI16 RP1,0x0004 ; game.c:409      LDI16 RP1,4
.org 0x2C34
    ADD16 RP0,RP1 ; game.c:410      ADD16 RP0,RP1
.org 0x2C36
    LDX R0,[RP0] ; game.c:411      LDX R0,[RP0]
.org 0x2C38
    LDI R1,0x00 ; game.c:412      LDI R1,0
.org 0x2C3B
    OR R0,R1 ; game.c:413      OR R0,R1
.org 0x2C3D
    BEQ +59 ; game.c:414      BEQ L_51
.org 0x2C3F
    LDI16 RP0,0x806C ; game.c:416      LDI16 RP0,c_636869636B656E73
.org 0x2C43
    LDXI R2,[RP3+3] ; game.c:417      LDXI R2,[RP3+3]
.org 0x2C46
    LDI R3,0x00 ; game.c:418      LDI R3,0
.org 0x2C49
    ADD16 RP1,RP1 ; game.c:419      ADD16 RP1,RP1
.org 0x2C4B
    ADD16 RP1,RP1 ; game.c:420      ADD16 RP1,RP1
.org 0x2C4D
    ADD16 RP1,RP1 ; game.c:421      ADD16 RP1,RP1
.org 0x2C4F
    ADD16 RP0,RP1 ; game.c:422      ADD16 RP0,RP1
.org 0x2C51
    LDI16 RP1,0x0002 ; game.c:423      LDI16 RP1,2
.org 0x2C55
    ADD16 RP0,RP1 ; game.c:424      ADD16 RP0,RP1
.org 0x2C57
    LDX16 RP0,[RP0] ; game.c:425      LDX16 RP0,[RP0]
.org 0x2C59
    LDI16 RP1,0x0010 ; game.c:426      LDI16 RP1,0x0010
.org 0x2C5D
    ADD16 RP0,RP1 ; game.c:427      ADD16 RP0,RP1
.org 0x2C5F
    LDXI16 RP1,[RP3+6] ; game.c:428      LDXI16 RP1,[RP3+6]
.org 0x2C62
    CMP16 RP0,RP1 ; game.c:429      CMP16 RP0,RP1
.org 0x2C64
    LDI16 RP0,0x0001 ; game.c:430      LDI16 RP0,1
.org 0x2C68
    BGT +4 ; game.c:431      BGT +4
.org 0x2C6A
    LDI16 RP0,0x0000 ; game.c:432      LDI16 RP0,0
.org 0x2C6E
    OR R0,R1 ; game.c:433      OR R0,R1
.org 0x2C70
    LDI16 RP0,0x0000 ; game.c:434      LDI16 RP0,0
.org 0x2C74
    BEQ +2 ; game.c:435      BEQ +2
.org 0x2C76
    INC16 RP0 ; game.c:436      INC16 RP0
.org 0x2C78
    JR +4 ; game.c:437      JR L_52
.org 0x2C7A
    LDI16 RP0,0x0000 ; game.c:439      LDI16 RP0,0
.org 0x2C7E
    OR R0,R1 ; game.c:441      OR R0,R1
.org 0x2C80
    BEQ +35 ; game.c:442      BEQ L_49
.org 0x2C82
    LDI16 RP0,0x806C ; game.c:444      LDI16 RP0,c_636869636B656E73
.org 0x2C86
    LDXI R2,[RP3+3] ; game.c:445      LDXI R2,[RP3+3]
.org 0x2C89
    LDI R3,0x00 ; game.c:446      LDI R3,0
.org 0x2C8C
    ADD16 RP1,RP1 ; game.c:447      ADD16 RP1,RP1
.org 0x2C8E
    ADD16 RP1,RP1 ; game.c:448      ADD16 RP1,RP1
.org 0x2C90
    ADD16 RP1,RP1 ; game.c:449      ADD16 RP1,RP1
.org 0x2C92
    ADD16 RP0,RP1 ; game.c:450      ADD16 RP0,RP1
.org 0x2C94
    LDI16 RP1,0x0002 ; game.c:451      LDI16 RP1,2
.org 0x2C98
    ADD16 RP0,RP1 ; game.c:452      ADD16 RP0,RP1
.org 0x2C9A
    LDX16 RP0,[RP0] ; game.c:453      LDX16 RP0,[RP0]
.org 0x2C9C
    LDI16 RP1,0x0010 ; game.c:454      LDI16 RP1,0x0010
.org 0x2CA0
    ADD16 RP0,RP1 ; game.c:455      ADD16 RP0,RP1
.org 0x2CA2
    STXI16 [RP3+6],RP0 ; game.c:456      STXI16 [RP3+6],RP0
.org 0x2CA5
    LDXI R0,[RP3+3] ; game.c:459      LDXI R0,[RP3+3]
.org 0x2CA8
    LDI R1,0x00 ; game.c:460      LDI R1,0
.org 0x2CAB
    MOV16 RP2,RP0 ; game.c:461      MOV16 RP2,RP0
.org 0x2CAD
    INC16 RP0 ; game.c:462      INC16 RP0
.org 0x2CAF
    LDI R1,0x00 ; game.c:463      LDI R1,0
.org 0x2CB2
    STXI [RP3+3],R0 ; game.c:464      STXI [RP3+3],R0
.org 0x2CB5
    MOV16 RP0,RP2 ; game.c:465      MOV16 RP0,RP2
.org 0x2CB7
    JMP 0x2C0D ; game.c:466      JMP L_46
.org 0x2CBA
    LDI16 RP0,0x0000 ; game.c:470      LDI16 RP0,0x0000
.org 0x2CBE
    LDI R1,0x00 ; game.c:471      LDI R1,0
.org 0x2CC1
    STXI [RP3+2],R0 ; game.c:472      STXI [RP3+2],R0
.org 0x2CC4
    LDXI R0,[RP3+2] ; game.c:474      LDXI R0,[RP3+2]
.org 0x2CC7
    LDI R1,0x00 ; game.c:475      LDI R1,0
.org 0x2CCA
    LDI16 RP1,0x000C ; game.c:476      LDI16 RP1,0x000C
.org 0x2CCE
    CMP16 RP0,RP1 ; game.c:477      CMP16 RP0,RP1
.org 0x2CD0
    BLT +3 ; game.c:478      BLT +3
.org 0x2CD2
    JMP 0x3034 ; game.c:479      JMP L_56
.org 0x2CD5
    LDI16 RP0,0x80CC ; game.c:480      LDI16 RP0,c_73686F7473
.org 0x2CD9
    LDXI R2,[RP3+2] ; game.c:481      LDXI R2,[RP3+2]
.org 0x2CDC
    LDI R3,0x00 ; game.c:482      LDI R3,0
.org 0x2CDF
    PUSH16 RP0 ; game.c:483      PUSH16 RP0
.org 0x2CE1
    MOV16 RP0,RP1 ; game.c:484      MOV16 RP0,RP1
.org 0x2CE3
    LDI16 RP1,0x0006 ; game.c:485      LDI16 RP1,6
.org 0x2CE7
    CALL 0x4435 ; game.c:486      CALL __mul
.org 0x2CEA
    MOV16 RP1,RP0 ; game.c:487      MOV16 RP1,RP0
.org 0x2CEC
    POP16 RP0 ; game.c:488      POP16 RP0
.org 0x2CEE
    ADD16 RP0,RP1 ; game.c:489      ADD16 RP0,RP1
.org 0x2CF0
    LDI16 RP1,0x0004 ; game.c:490      LDI16 RP1,4
.org 0x2CF4
    ADD16 RP0,RP1 ; game.c:491      ADD16 RP0,RP1
.org 0x2CF6
    LDX R0,[RP0] ; game.c:492      LDX R0,[RP0]
.org 0x2CF8
    LDI R1,0x00 ; game.c:493      LDI R1,0
.org 0x2CFB
    OR R0,R1 ; game.c:494      OR R0,R1
.org 0x2CFD
    BNE +3 ; game.c:495      BNE +3
.org 0x2CFF
    JMP 0x301F ; game.c:496      JMP L_57
.org 0x2D02
    LDI16 RP0,0x80CC ; game.c:498      LDI16 RP0,c_73686F7473
.org 0x2D06
    LDXI R2,[RP3+2] ; game.c:499      LDXI R2,[RP3+2]
.org 0x2D09
    LDI R3,0x00 ; game.c:500      LDI R3,0
.org 0x2D0C
    PUSH16 RP0 ; game.c:501      PUSH16 RP0
.org 0x2D0E
    MOV16 RP0,RP1 ; game.c:502      MOV16 RP0,RP1
.org 0x2D10
    LDI16 RP1,0x0006 ; game.c:503      LDI16 RP1,6
.org 0x2D14
    CALL 0x4435 ; game.c:504      CALL __mul
.org 0x2D17
    MOV16 RP1,RP0 ; game.c:505      MOV16 RP1,RP0
.org 0x2D19
    POP16 RP0 ; game.c:506      POP16 RP0
.org 0x2D1B
    ADD16 RP0,RP1 ; game.c:507      ADD16 RP0,RP1
.org 0x2D1D
    LDI16 RP1,0x0002 ; game.c:508      LDI16 RP1,2
.org 0x2D21
    ADD16 RP0,RP1 ; game.c:509      ADD16 RP0,RP1
.org 0x2D23
    PUSH16 RP0 ; game.c:510      PUSH16 RP0
.org 0x2D25
    LDX16 RP0,[RP0] ; game.c:511      LDX16 RP0,[RP0]
.org 0x2D27
    LDI16 RP1,0x0005 ; game.c:512      LDI16 RP1,0x0005
.org 0x2D2B
    SUB16 RP0,RP1 ; game.c:513      SUB16 RP0,RP1
.org 0x2D2D
    POP16 RP1 ; game.c:514      POP16 RP1
.org 0x2D2F
    STX16 [RP1],RP0 ; game.c:515      STX16 [RP1],RP0
.org 0x2D31
    LDI16 RP0,0x80CC ; game.c:516      LDI16 RP0,c_73686F7473
.org 0x2D35
    LDXI R2,[RP3+2] ; game.c:517      LDXI R2,[RP3+2]
.org 0x2D38
    LDI R3,0x00 ; game.c:518      LDI R3,0
.org 0x2D3B
    PUSH16 RP0 ; game.c:519      PUSH16 RP0
.org 0x2D3D
    MOV16 RP0,RP1 ; game.c:520      MOV16 RP0,RP1
.org 0x2D3F
    LDI16 RP1,0x0006 ; game.c:521      LDI16 RP1,6
.org 0x2D43
    CALL 0x4435 ; game.c:522      CALL __mul
.org 0x2D46
    MOV16 RP1,RP0 ; game.c:523      MOV16 RP1,RP0
.org 0x2D48
    POP16 RP0 ; game.c:524      POP16 RP0
.org 0x2D4A
    ADD16 RP0,RP1 ; game.c:525      ADD16 RP0,RP1
.org 0x2D4C
    LDI16 RP1,0x0002 ; game.c:526      LDI16 RP1,2
.org 0x2D50
    ADD16 RP0,RP1 ; game.c:527      ADD16 RP0,RP1
.org 0x2D52
    LDX16 RP0,[RP0] ; game.c:528      LDX16 RP0,[RP0]
.org 0x2D54
    LDI16 RP1,0x0012 ; game.c:529      LDI16 RP1,0x0012
.org 0x2D58
    CMP16 RP0,RP1 ; game.c:530      CMP16 RP0,RP1
.org 0x2D5A
    BGE +49 ; game.c:531      BGE L_60
.org 0x2D5C
    LDI16 RP0,0x80CC ; game.c:533      LDI16 RP0,c_73686F7473
.org 0x2D60
    LDXI R2,[RP3+2] ; game.c:534      LDXI R2,[RP3+2]
.org 0x2D63
    LDI R3,0x00 ; game.c:535      LDI R3,0
.org 0x2D66
    PUSH16 RP0 ; game.c:536      PUSH16 RP0
.org 0x2D68
    MOV16 RP0,RP1 ; game.c:537      MOV16 RP0,RP1
.org 0x2D6A
    LDI16 RP1,0x0006 ; game.c:538      LDI16 RP1,6
.org 0x2D6E
    CALL 0x4435 ; game.c:539      CALL __mul
.org 0x2D71
    MOV16 RP1,RP0 ; game.c:540      MOV16 RP1,RP0
.org 0x2D73
    POP16 RP0 ; game.c:541      POP16 RP0
.org 0x2D75
    ADD16 RP0,RP1 ; game.c:542      ADD16 RP0,RP1
.org 0x2D77
    LDI16 RP1,0x0004 ; game.c:543      LDI16 RP1,4
.org 0x2D7B
    ADD16 RP0,RP1 ; game.c:544      ADD16 RP0,RP1
.org 0x2D7D
    PUSH16 RP0 ; game.c:545      PUSH16 RP0
.org 0x2D7F
    LDI16 RP0,0x0000 ; game.c:546      LDI16 RP0,0x0000
.org 0x2D83
    LDI R1,0x00 ; game.c:547      LDI R1,0
.org 0x2D86
    POP16 RP1 ; game.c:548      POP16 RP1
.org 0x2D88
    STX [RP1],R0 ; game.c:549      STX [RP1],R0
.org 0x2D8A
    JMP 0x301F ; game.c:550      JMP L_55
.org 0x2D8D
    LDI16 RP0,0x80CC ; game.c:554      LDI16 RP0,c_73686F7473
.org 0x2D91
    LDXI R2,[RP3+2] ; game.c:555      LDXI R2,[RP3+2]
.org 0x2D94
    LDI R3,0x00 ; game.c:556      LDI R3,0
.org 0x2D97
    PUSH16 RP0 ; game.c:557      PUSH16 RP0
.org 0x2D99
    MOV16 RP0,RP1 ; game.c:558      MOV16 RP0,RP1
.org 0x2D9B
    LDI16 RP1,0x0006 ; game.c:559      LDI16 RP1,6
.org 0x2D9F
    CALL 0x4435 ; game.c:560      CALL __mul
.org 0x2DA2
    MOV16 RP1,RP0 ; game.c:561      MOV16 RP1,RP0
.org 0x2DA4
    POP16 RP0 ; game.c:562      POP16 RP0
.org 0x2DA6
    ADD16 RP0,RP1 ; game.c:563      ADD16 RP0,RP1
.org 0x2DA8
    LDX16 RP0,[RP0] ; game.c:564      LDX16 RP0,[RP0]
.org 0x2DAA
    PUSH16 RP0 ; game.c:565      PUSH16 RP0
.org 0x2DAC
    LDI16 RP0,0x80CC ; game.c:566      LDI16 RP0,c_73686F7473
.org 0x2DB0
    LDXI R2,[RP3+2] ; game.c:567      LDXI R2,[RP3+2]
.org 0x2DB3
    LDI R3,0x00 ; game.c:568      LDI R3,0
.org 0x2DB6
    PUSH16 RP0 ; game.c:569      PUSH16 RP0
.org 0x2DB8
    MOV16 RP0,RP1 ; game.c:570      MOV16 RP0,RP1
.org 0x2DBA
    LDI16 RP1,0x0006 ; game.c:571      LDI16 RP1,6
.org 0x2DBE
    CALL 0x4435 ; game.c:572      CALL __mul
.org 0x2DC1
    MOV16 RP1,RP0 ; game.c:573      MOV16 RP1,RP0
.org 0x2DC3
    POP16 RP0 ; game.c:574      POP16 RP0
.org 0x2DC5
    ADD16 RP0,RP1 ; game.c:575      ADD16 RP0,RP1
.org 0x2DC7
    LDI16 RP1,0x0002 ; game.c:576      LDI16 RP1,2
.org 0x2DCB
    ADD16 RP0,RP1 ; game.c:577      ADD16 RP0,RP1
.org 0x2DCD
    LDX16 RP0,[RP0] ; game.c:578      LDX16 RP0,[RP0]
.org 0x2DCF
    PUSH16 RP0 ; game.c:579      PUSH16 RP0
.org 0x2DD1
    CALL 0x1F35 ; game.c:580      CALL c_626F73735F686974
.org 0x2DD4
    ADJSP +4 ; game.c:581      ADJSP +4
.org 0x2DD6
    OR R0,R1 ; game.c:582      OR R0,R1
.org 0x2DD8
    BEQ +49 ; game.c:583      BEQ L_63
.org 0x2DDA
    LDI16 RP0,0x80CC ; game.c:585      LDI16 RP0,c_73686F7473
.org 0x2DDE
    LDXI R2,[RP3+2] ; game.c:586      LDXI R2,[RP3+2]
.org 0x2DE1
    LDI R3,0x00 ; game.c:587      LDI R3,0
.org 0x2DE4
    PUSH16 RP0 ; game.c:588      PUSH16 RP0
.org 0x2DE6
    MOV16 RP0,RP1 ; game.c:589      MOV16 RP0,RP1
.org 0x2DE8
    LDI16 RP1,0x0006 ; game.c:590      LDI16 RP1,6
.org 0x2DEC
    CALL 0x4435 ; game.c:591      CALL __mul
.org 0x2DEF
    MOV16 RP1,RP0 ; game.c:592      MOV16 RP1,RP0
.org 0x2DF1
    POP16 RP0 ; game.c:593      POP16 RP0
.org 0x2DF3
    ADD16 RP0,RP1 ; game.c:594      ADD16 RP0,RP1
.org 0x2DF5
    LDI16 RP1,0x0004 ; game.c:595      LDI16 RP1,4
.org 0x2DF9
    ADD16 RP0,RP1 ; game.c:596      ADD16 RP0,RP1
.org 0x2DFB
    PUSH16 RP0 ; game.c:597      PUSH16 RP0
.org 0x2DFD
    LDI16 RP0,0x0000 ; game.c:598      LDI16 RP0,0x0000
.org 0x2E01
    LDI R1,0x00 ; game.c:599      LDI R1,0
.org 0x2E04
    POP16 RP1 ; game.c:600      POP16 RP1
.org 0x2E06
    STX [RP1],R0 ; game.c:601      STX [RP1],R0
.org 0x2E08
    JMP 0x301F ; game.c:602      JMP L_55
.org 0x2E0B
    LDI16 RP0,0x80CC ; game.c:606      LDI16 RP0,c_73686F7473
.org 0x2E0F
    LDXI R2,[RP3+2] ; game.c:607      LDXI R2,[RP3+2]
.org 0x2E12
    LDI R3,0x00 ; game.c:608      LDI R3,0
.org 0x2E15
    PUSH16 RP0 ; game.c:609      PUSH16 RP0
.org 0x2E17
    MOV16 RP0,RP1 ; game.c:610      MOV16 RP0,RP1
.org 0x2E19
    LDI16 RP1,0x0006 ; game.c:611      LDI16 RP1,6
.org 0x2E1D
    CALL 0x4435 ; game.c:612      CALL __mul
.org 0x2E20
    MOV16 RP1,RP0 ; game.c:613      MOV16 RP1,RP0
.org 0x2E22
    POP16 RP0 ; game.c:614      POP16 RP0
.org 0x2E24
    ADD16 RP0,RP1 ; game.c:615      ADD16 RP0,RP1
.org 0x2E26
    LDI16 RP1,0x0002 ; game.c:616      LDI16 RP1,2
.org 0x2E2A
    ADD16 RP0,RP1 ; game.c:617      ADD16 RP0,RP1
.org 0x2E2C
    LDX16 RP0,[RP0] ; game.c:618      LDX16 RP0,[RP0]
.org 0x2E2E
    LDXI16 RP1,[RP3+6] ; game.c:619      LDXI16 RP1,[RP3+6]
.org 0x2E31
    CMP16 RP0,RP1 ; game.c:620      CMP16 RP0,RP1
.org 0x2E33
    BLT +3 ; game.c:621      BLT L_66
.org 0x2E35
    JMP 0x301F ; game.c:623      JMP L_55
.org 0x2E38
    LDI16 RP0,0x0000 ; game.c:626      LDI16 RP0,0x0000
.org 0x2E3C
    LDI R1,0x00 ; game.c:627      LDI R1,0
.org 0x2E3F
    STXI [RP3+3],R0 ; game.c:628      STXI [RP3+3],R0
.org 0x2E42
    LDXI R0,[RP3+3] ; game.c:630      LDXI R0,[RP3+3]
.org 0x2E45
    LDI R1,0x00 ; game.c:631      LDI R1,0
.org 0x2E48
    LDI16 RP1,0x000C ; game.c:632      LDI16 RP1,0x000C
.org 0x2E4C
    CMP16 RP0,RP1 ; game.c:633      CMP16 RP0,RP1
.org 0x2E4E
    BLT +3 ; game.c:634      BLT +3
.org 0x2E50
    JMP 0x301F ; game.c:635      JMP L_71
.org 0x2E53
    LDI16 RP0,0x806C ; game.c:636      LDI16 RP0,c_636869636B656E73
.org 0x2E57
    LDXI R2,[RP3+3] ; game.c:637      LDXI R2,[RP3+3]
.org 0x2E5A
    LDI R3,0x00 ; game.c:638      LDI R3,0
.org 0x2E5D
    ADD16 RP1,RP1 ; game.c:639      ADD16 RP1,RP1
.org 0x2E5F
    ADD16 RP1,RP1 ; game.c:640      ADD16 RP1,RP1
.org 0x2E61
    ADD16 RP1,RP1 ; game.c:641      ADD16 RP1,RP1
.org 0x2E63
    ADD16 RP0,RP1 ; game.c:642      ADD16 RP0,RP1
.org 0x2E65
    LDI16 RP1,0x0004 ; game.c:643      LDI16 RP1,4
.org 0x2E69
    ADD16 RP0,RP1 ; game.c:644      ADD16 RP0,RP1
.org 0x2E6B
    LDX R0,[RP0] ; game.c:645      LDX R0,[RP0]
.org 0x2E6D
    LDI R1,0x00 ; game.c:646      LDI R1,0
.org 0x2E70
    OR R0,R1 ; game.c:647      OR R0,R1
.org 0x2E72
    BNE +3 ; game.c:648      BNE +3
.org 0x2E74
    JMP 0x2F0A ; game.c:649      JMP L_74
.org 0x2E77
    LDI16 RP0,0x80CC ; game.c:650      LDI16 RP0,c_73686F7473
.org 0x2E7B
    LDXI R2,[RP3+2] ; game.c:651      LDXI R2,[RP3+2]
.org 0x2E7E
    LDI R3,0x00 ; game.c:652      LDI R3,0
.org 0x2E81
    PUSH16 RP0 ; game.c:653      PUSH16 RP0
.org 0x2E83
    MOV16 RP0,RP1 ; game.c:654      MOV16 RP0,RP1
.org 0x2E85
    LDI16 RP1,0x0006 ; game.c:655      LDI16 RP1,6
.org 0x2E89
    CALL 0x4435 ; game.c:656      CALL __mul
.org 0x2E8C
    MOV16 RP1,RP0 ; game.c:657      MOV16 RP1,RP0
.org 0x2E8E
    POP16 RP0 ; game.c:658      POP16 RP0
.org 0x2E90
    ADD16 RP0,RP1 ; game.c:659      ADD16 RP0,RP1
.org 0x2E92
    LDX16 RP0,[RP0] ; game.c:660      LDX16 RP0,[RP0]
.org 0x2E94
    PUSH16 RP0 ; game.c:661      PUSH16 RP0
.org 0x2E96
    LDI16 RP0,0x80CC ; game.c:662      LDI16 RP0,c_73686F7473
.org 0x2E9A
    LDXI R2,[RP3+2] ; game.c:663      LDXI R2,[RP3+2]
.org 0x2E9D
    LDI R3,0x00 ; game.c:664      LDI R3,0
.org 0x2EA0
    PUSH16 RP0 ; game.c:665      PUSH16 RP0
.org 0x2EA2
    MOV16 RP0,RP1 ; game.c:666      MOV16 RP0,RP1
.org 0x2EA4
    LDI16 RP1,0x0006 ; game.c:667      LDI16 RP1,6
.org 0x2EA8
    CALL 0x4435 ; game.c:668      CALL __mul
.org 0x2EAB
    MOV16 RP1,RP0 ; game.c:669      MOV16 RP1,RP0
.org 0x2EAD
    POP16 RP0 ; game.c:670      POP16 RP0
.org 0x2EAF
    ADD16 RP0,RP1 ; game.c:671      ADD16 RP0,RP1
.org 0x2EB1
    LDI16 RP1,0x0002 ; game.c:672      LDI16 RP1,2
.org 0x2EB5
    ADD16 RP0,RP1 ; game.c:673      ADD16 RP0,RP1
.org 0x2EB7
    LDX16 RP0,[RP0] ; game.c:674      LDX16 RP0,[RP0]
.org 0x2EB9
    PUSH16 RP0 ; game.c:675      PUSH16 RP0
.org 0x2EBB
    LDI16 RP0,0x806C ; game.c:676      LDI16 RP0,c_636869636B656E73
.org 0x2EBF
    LDXI R2,[RP3+3] ; game.c:677      LDXI R2,[RP3+3]
.org 0x2EC2
    LDI R3,0x00 ; game.c:678      LDI R3,0
.org 0x2EC5
    ADD16 RP1,RP1 ; game.c:679      ADD16 RP1,RP1
.org 0x2EC7
    ADD16 RP1,RP1 ; game.c:680      ADD16 RP1,RP1
.org 0x2EC9
    ADD16 RP1,RP1 ; game.c:681      ADD16 RP1,RP1
.org 0x2ECB
    ADD16 RP0,RP1 ; game.c:682      ADD16 RP0,RP1
.org 0x2ECD
    LDX16 RP0,[RP0] ; game.c:683      LDX16 RP0,[RP0]
.org 0x2ECF
    PUSH16 RP0 ; game.c:684      PUSH16 RP0
.org 0x2ED1
    LDI16 RP0,0x806C ; game.c:685      LDI16 RP0,c_636869636B656E73
.org 0x2ED5
    LDXI R2,[RP3+3] ; game.c:686      LDXI R2,[RP3+3]
.org 0x2ED8
    LDI R3,0x00 ; game.c:687      LDI R3,0
.org 0x2EDB
    ADD16 RP1,RP1 ; game.c:688      ADD16 RP1,RP1
.org 0x2EDD
    ADD16 RP1,RP1 ; game.c:689      ADD16 RP1,RP1
.org 0x2EDF
    ADD16 RP1,RP1 ; game.c:690      ADD16 RP1,RP1
.org 0x2EE1
    ADD16 RP0,RP1 ; game.c:691      ADD16 RP0,RP1
.org 0x2EE3
    LDI16 RP1,0x0002 ; game.c:692      LDI16 RP1,2
.org 0x2EE7
    ADD16 RP0,RP1 ; game.c:693      ADD16 RP0,RP1
.org 0x2EE9
    LDX16 RP0,[RP0] ; game.c:694      LDX16 RP0,[RP0]
.org 0x2EEB
    PUSH16 RP0 ; game.c:695      PUSH16 RP0
.org 0x2EED
    LDI16 RP0,0x0010 ; game.c:696      LDI16 RP0,0x0010
.org 0x2EF1
    PUSH16 RP0 ; game.c:697      PUSH16 RP0
.org 0x2EF3
    LDI16 RP0,0x0010 ; game.c:698      LDI16 RP0,0x0010
.org 0x2EF7
    PUSH16 RP0 ; game.c:699      PUSH16 RP0
.org 0x2EF9
    CALL 0x3A10 ; game.c:700      CALL fn_hit_79
.org 0x2EFC
    ADJSP +12 ; game.c:701      ADJSP +12
.org 0x2EFE
    OR R0,R1 ; game.c:702      OR R0,R1
.org 0x2F00
    LDI16 RP0,0x0000 ; game.c:703      LDI16 RP0,0
.org 0x2F04
    BEQ +2 ; game.c:704      BEQ +2
.org 0x2F06
    INC16 RP0 ; game.c:705      INC16 RP0
.org 0x2F08
    JR +4 ; game.c:706      JR L_75
.org 0x2F0A
    LDI16 RP0,0x0000 ; game.c:708      LDI16 RP0,0
.org 0x2F0E
    OR R0,R1 ; game.c:710      OR R0,R1
.org 0x2F10
    BNE +3 ; game.c:711      BNE +3
.org 0x2F12
    JMP 0x300A ; game.c:712      JMP L_72
.org 0x2F15
    LDI16 RP0,0x80CC ; game.c:714      LDI16 RP0,c_73686F7473
.org 0x2F19
    LDXI R2,[RP3+2] ; game.c:715      LDXI R2,[RP3+2]
.org 0x2F1C
    LDI R3,0x00 ; game.c:716      LDI R3,0
.org 0x2F1F
    PUSH16 RP0 ; game.c:717      PUSH16 RP0
.org 0x2F21
    MOV16 RP0,RP1 ; game.c:718      MOV16 RP0,RP1
.org 0x2F23
    LDI16 RP1,0x0006 ; game.c:719      LDI16 RP1,6
.org 0x2F27
    CALL 0x4435 ; game.c:720      CALL __mul
.org 0x2F2A
    MOV16 RP1,RP0 ; game.c:721      MOV16 RP1,RP0
.org 0x2F2C
    POP16 RP0 ; game.c:722      POP16 RP0
.org 0x2F2E
    ADD16 RP0,RP1 ; game.c:723      ADD16 RP0,RP1
.org 0x2F30
    LDI16 RP1,0x0004 ; game.c:724      LDI16 RP1,4
.org 0x2F34
    ADD16 RP0,RP1 ; game.c:725      ADD16 RP0,RP1
.org 0x2F36
    PUSH16 RP0 ; game.c:726      PUSH16 RP0
.org 0x2F38
    LDI16 RP0,0x0000 ; game.c:727      LDI16 RP0,0x0000
.org 0x2F3C
    LDI R1,0x00 ; game.c:728      LDI R1,0
.org 0x2F3F
    POP16 RP1 ; game.c:729      POP16 RP1
.org 0x2F41
    STX [RP1],R0 ; game.c:730      STX [RP1],R0
.org 0x2F43
    LDI16 RP0,0x806C ; game.c:732      LDI16 RP0,c_636869636B656E73
.org 0x2F47
    LDXI R2,[RP3+3] ; game.c:733      LDXI R2,[RP3+3]
.org 0x2F4A
    LDI R3,0x00 ; game.c:734      LDI R3,0
.org 0x2F4D
    ADD16 RP1,RP1 ; game.c:735      ADD16 RP1,RP1
.org 0x2F4F
    ADD16 RP1,RP1 ; game.c:736      ADD16 RP1,RP1
.org 0x2F51
    ADD16 RP1,RP1 ; game.c:737      ADD16 RP1,RP1
.org 0x2F53
    ADD16 RP0,RP1 ; game.c:738      ADD16 RP0,RP1
.org 0x2F55
    LDI16 RP1,0x0007 ; game.c:739      LDI16 RP1,7
.org 0x2F59
    ADD16 RP0,RP1 ; game.c:740      ADD16 RP0,RP1
.org 0x2F5B
    PUSH16 RP0 ; game.c:741      PUSH16 RP0
.org 0x2F5D
    LDX R0,[RP0] ; game.c:742      LDX R0,[RP0]
.org 0x2F5F
    LDI R1,0x00 ; game.c:743      LDI R1,0
.org 0x2F62
    MOV16 RP2,RP0 ; game.c:744      MOV16 RP2,RP0
.org 0x2F64
    DEC16 RP0 ; game.c:745      DEC16 RP0
.org 0x2F66
    LDI R1,0x00 ; game.c:746      LDI R1,0
.org 0x2F69
    POP16 RP1 ; game.c:747      POP16 RP1
.org 0x2F6B
    STX [RP1],R0 ; game.c:748      STX [RP1],R0
.org 0x2F6D
    MOV16 RP0,RP2 ; game.c:749      MOV16 RP0,RP2
.org 0x2F6F
    LDI16 RP0,0x806C ; game.c:751      LDI16 RP0,c_636869636B656E73
.org 0x2F73
    LDXI R2,[RP3+3] ; game.c:752      LDXI R2,[RP3+3]
.org 0x2F76
    LDI R3,0x00 ; game.c:753      LDI R3,0
.org 0x2F79
    ADD16 RP1,RP1 ; game.c:754      ADD16 RP1,RP1
.org 0x2F7B
    ADD16 RP1,RP1 ; game.c:755      ADD16 RP1,RP1
.org 0x2F7D
    ADD16 RP1,RP1 ; game.c:756      ADD16 RP1,RP1
.org 0x2F7F
    ADD16 RP0,RP1 ; game.c:757      ADD16 RP0,RP1
.org 0x2F81
    LDI16 RP1,0x0007 ; game.c:758      LDI16 RP1,7
.org 0x2F85
    ADD16 RP0,RP1 ; game.c:759      ADD16 RP0,RP1
.org 0x2F87
    LDX R0,[RP0] ; game.c:760      LDX R0,[RP0]
.org 0x2F89
    LDI R1,0x00 ; game.c:761      LDI R1,0
.org 0x2F8C
    OR R0,R1 ; game.c:762      OR R0,R1
.org 0x2F8E
    LDI16 RP0,0x0000 ; game.c:763      LDI16 RP0,0
.org 0x2F92
    BNE +2 ; game.c:764      BNE +2
.org 0x2F94
    INC16 RP0 ; game.c:765      INC16 RP0
.org 0x2F96
    OR R0,R1 ; game.c:766      OR R0,R1
.org 0x2F98
    BEQ +96 ; game.c:767      BEQ L_77
.org 0x2F9A
    LDI16 RP0,0x806C ; game.c:769      LDI16 RP0,c_636869636B656E73
.org 0x2F9E
    LDXI R2,[RP3+3] ; game.c:770      LDXI R2,[RP3+3]
.org 0x2FA1
    LDI R3,0x00 ; game.c:771      LDI R3,0
.org 0x2FA4
    ADD16 RP1,RP1 ; game.c:772      ADD16 RP1,RP1
.org 0x2FA6
    ADD16 RP1,RP1 ; game.c:773      ADD16 RP1,RP1
.org 0x2FA8
    ADD16 RP1,RP1 ; game.c:774      ADD16 RP1,RP1
.org 0x2FAA
    ADD16 RP0,RP1 ; game.c:775      ADD16 RP0,RP1
.org 0x2FAC
    LDX16 RP0,[RP0] ; game.c:776      LDX16 RP0,[RP0]
.org 0x2FAE
    PUSH16 RP0 ; game.c:777      PUSH16 RP0
.org 0x2FB0
    LDI16 RP0,0x806C ; game.c:778      LDI16 RP0,c_636869636B656E73
.org 0x2FB4
    LDXI R2,[RP3+3] ; game.c:779      LDXI R2,[RP3+3]
.org 0x2FB7
    LDI R3,0x00 ; game.c:780      LDI R3,0
.org 0x2FBA
    ADD16 RP1,RP1 ; game.c:781      ADD16 RP1,RP1
.org 0x2FBC
    ADD16 RP1,RP1 ; game.c:782      ADD16 RP1,RP1
.org 0x2FBE
    ADD16 RP1,RP1 ; game.c:783      ADD16 RP1,RP1
.org 0x2FC0
    ADD16 RP0,RP1 ; game.c:784      ADD16 RP0,RP1
.org 0x2FC2
    LDI16 RP1,0x0002 ; game.c:785      LDI16 RP1,2
.org 0x2FC6
    ADD16 RP0,RP1 ; game.c:786      ADD16 RP0,RP1
.org 0x2FC8
    LDX16 RP0,[RP0] ; game.c:787      LDX16 RP0,[RP0]
.org 0x2FCA
    PUSH16 RP0 ; game.c:788      PUSH16 RP0
.org 0x2FCC
    CALL 0x3D69 ; game.c:789      CALL fn_power_drop_81
.org 0x2FCF
    ADJSP +4 ; game.c:790      ADJSP +4
.org 0x2FD1
    LDXI R0,[RP3+3] ; game.c:791      LDXI R0,[RP3+3]
.org 0x2FD4
    LDI R1,0x00 ; game.c:792      LDI R1,0
.org 0x2FD7
    LDI R1,0x00 ; game.c:793      LDI R1,0
.org 0x2FDA
    PUSH16 RP0 ; game.c:794      PUSH16 RP0
.org 0x2FDC
    LDI16 RP0,0x0001 ; game.c:795      LDI16 RP0,0x0001
.org 0x2FE0
    LDI R1,0x00 ; game.c:796      LDI R1,0
.org 0x2FE3
    PUSH16 RP0 ; game.c:797      PUSH16 RP0
.org 0x2FE5
    CALL 0x3EDC ; game.c:798      CALL fn_kill_chicken_82
.org 0x2FE8
    ADJSP +4 ; game.c:799      ADJSP +4
.org 0x2FEA
    LDI16 RP0,0x0002 ; game.c:800      LDI16 RP0,0x0002
.org 0x2FEE
    LDI R1,0x00 ; game.c:801      LDI R1,0
.org 0x2FF1
    PUSH16 RP0 ; game.c:802      PUSH16 RP0
.org 0x2FF3
    CALL 0x116C ; game.c:803      CALL c_6D757369635F736678
.org 0x2FF6
    ADJSP +2 ; game.c:804      ADJSP +2
.org 0x2FF8
    JR +14 ; game.c:806      JR L_78
.org 0x2FFA
    LDI16 RP0,0x0001 ; game.c:809      LDI16 RP0,0x0001
.org 0x2FFE
    LDI R1,0x00 ; game.c:810      LDI R1,0
.org 0x3001
    PUSH16 RP0 ; game.c:811      PUSH16 RP0
.org 0x3003
    CALL 0x116C ; game.c:812      CALL c_6D757369635F736678
.org 0x3006
    ADJSP +2 ; game.c:813      ADJSP +2
.org 0x3008
    JR +21 ; game.c:816      JR L_71
.org 0x300A
    LDXI R0,[RP3+3] ; game.c:821      LDXI R0,[RP3+3]
.org 0x300D
    LDI R1,0x00 ; game.c:822      LDI R1,0
.org 0x3010
    MOV16 RP2,RP0 ; game.c:823      MOV16 RP2,RP0
.org 0x3012
    INC16 RP0 ; game.c:824      INC16 RP0
.org 0x3014
    LDI R1,0x00 ; game.c:825      LDI R1,0
.org 0x3017
    STXI [RP3+3],R0 ; game.c:826      STXI [RP3+3],R0
.org 0x301A
    MOV16 RP0,RP2 ; game.c:827      MOV16 RP0,RP2
.org 0x301C
    JMP 0x2E42 ; game.c:828      JMP L_69
.org 0x301F
    LDXI R0,[RP3+2] ; game.c:835      LDXI R0,[RP3+2]
.org 0x3022
    LDI R1,0x00 ; game.c:836      LDI R1,0
.org 0x3025
    MOV16 RP2,RP0 ; game.c:837      MOV16 RP2,RP0
.org 0x3027
    INC16 RP0 ; game.c:838      INC16 RP0
.org 0x3029
    LDI R1,0x00 ; game.c:839      LDI R1,0
.org 0x302C
    STXI [RP3+2],R0 ; game.c:840      STXI [RP3+2],R0
.org 0x302F
    MOV16 RP0,RP2 ; game.c:841      MOV16 RP0,RP2
.org 0x3031
    JMP 0x2CC4 ; game.c:842      JMP L_54
.org 0x3034
    LD R0,[0x8149] ; game.c:846      LD R0,[c_6D6F6465]
.org 0x3038
    LDI R1,0x00 ; game.c:847      LDI R1,0
.org 0x303B
    LDI16 RP1,0x0001 ; game.c:848      LDI16 RP1,0x0001
.org 0x303F
    CMP16 RP0,RP1 ; game.c:849      CMP16 RP0,RP1
.org 0x3041
    BEQ +7 ; game.c:850      BEQ L_80
.org 0x3043
    LDI16 RP0,0x0000 ; game.c:852      LDI16 RP0,0
.org 0x3047
    JMP 0x398C ; game.c:853      JMP L_6
.org 0x304A
    CALL 0x1CB5 ; game.c:856      CALL c_626F73735F73746570
.org 0x304D
    LDI16 RP0,0x0000 ; game.c:858      LDI16 RP0,0x0000
.org 0x3051
    LDI R1,0x00 ; game.c:859      LDI R1,0
.org 0x3054
    STXI [RP3+2],R0 ; game.c:860      STXI [RP3+2],R0
.org 0x3057
    LDXI R0,[RP3+2] ; game.c:862      LDXI R0,[RP3+2]
.org 0x305A
    LDI R1,0x00 ; game.c:863      LDI R1,0
.org 0x305D
    LDI16 RP1,0x000C ; game.c:864      LDI16 RP1,0x000C
.org 0x3061
    CMP16 RP0,RP1 ; game.c:865      CMP16 RP0,RP1
.org 0x3063
    BLT +3 ; game.c:866      BLT +3
.org 0x3065
    JMP 0x34FC ; game.c:867      JMP L_85
.org 0x3068
    LDI16 RP0,0x806C ; game.c:868      LDI16 RP0,c_636869636B656E73
.org 0x306C
    LDXI R2,[RP3+2] ; game.c:869      LDXI R2,[RP3+2]
.org 0x306F
    LDI R3,0x00 ; game.c:870      LDI R3,0
.org 0x3072
    ADD16 RP1,RP1 ; game.c:871      ADD16 RP1,RP1
.org 0x3074
    ADD16 RP1,RP1 ; game.c:872      ADD16 RP1,RP1
.org 0x3076
    ADD16 RP1,RP1 ; game.c:873      ADD16 RP1,RP1
.org 0x3078
    ADD16 RP0,RP1 ; game.c:874      ADD16 RP0,RP1
.org 0x307A
    LDI16 RP1,0x0004 ; game.c:875      LDI16 RP1,4
.org 0x307E
    ADD16 RP0,RP1 ; game.c:876      ADD16 RP0,RP1
.org 0x3080
    LDX R0,[RP0] ; game.c:877      LDX R0,[RP0]
.org 0x3082
    LDI R1,0x00 ; game.c:878      LDI R1,0
.org 0x3085
    OR R0,R1 ; game.c:879      OR R0,R1
.org 0x3087
    BNE +3 ; game.c:880      BNE +3
.org 0x3089
    JMP 0x34E7 ; game.c:881      JMP L_86
.org 0x308C
    LD16 RP0,[0x814F] ; game.c:883      LD16 RP0,[c_7469636B]
.org 0x3090
    ANDI R0,0x03 ; game.c:884      ANDI R0,3
.org 0x3093
    LDI R1,0x00 ; game.c:885      LDI R1,0
.org 0x3096
    OR R0,R1 ; game.c:886      OR R0,R1
.org 0x3098
    BEQ +3 ; game.c:887      BEQ +3
.org 0x309A
    JMP 0x3439 ; game.c:888      JMP L_89
.org 0x309D
    LD16 RP0,[0x814F] ; game.c:890      LD16 RP0,[c_7469636B]
.org 0x30A1
    SHR R1 ; game.c:891      SHR R1
.org 0x30A3
    RCR R0 ; game.c:892      RCR R0
.org 0x30A5
    SHR R1 ; game.c:893      SHR R1
.org 0x30A7
    RCR R0 ; game.c:894      RCR R0
.org 0x30A9
    ANDI R0,0x3F ; game.c:895      ANDI R0,63
.org 0x30AC
    LDI R1,0x00 ; game.c:896      LDI R1,0
.org 0x30AF
    LDI R1,0x00 ; game.c:897      LDI R1,0
.org 0x30B2
    STXI [RP3+10],R0 ; game.c:898      STXI [RP3+10],R0
.org 0x30B5
    LD R0,[0x8155] ; game.c:900      LD R0,[c_666F726D6174696F6E]
.org 0x30B9
    LDI R1,0x00 ; game.c:901      LDI R1,0
.org 0x30BC
    OR R0,R1 ; game.c:902      OR R0,R1
.org 0x30BE
    BNE +55 ; game.c:903      BNE L_92
.org 0x30C0
    LDXI R0,[RP3+10] ; game.c:905      LDXI R0,[RP3+10]
.org 0x30C3
    LDI R1,0x00 ; game.c:906      LDI R1,0
.org 0x30C6
    PUSH16 RP0 ; game.c:907      PUSH16 RP0
.org 0x30C8
    LDI16 RP0,0x806C ; game.c:908      LDI16 RP0,c_636869636B656E73
.org 0x30CC
    LDXI R2,[RP3+2] ; game.c:909      LDXI R2,[RP3+2]
.org 0x30CF
    LDI R3,0x00 ; game.c:910      LDI R3,0
.org 0x30D2
    ADD16 RP1,RP1 ; game.c:911      ADD16 RP1,RP1
.org 0x30D4
    ADD16 RP1,RP1 ; game.c:912      ADD16 RP1,RP1
.org 0x30D6
    ADD16 RP1,RP1 ; game.c:913      ADD16 RP1,RP1
.org 0x30D8
    ADD16 RP0,RP1 ; game.c:914      ADD16 RP0,RP1
.org 0x30DA
    LDI16 RP1,0x0005 ; game.c:915      LDI16 RP1,5
.org 0x30DE
    ADD16 RP0,RP1 ; game.c:916      ADD16 RP0,RP1
.org 0x30E0
    LDX R0,[RP0] ; game.c:917      LDX R0,[RP0]
.org 0x30E2
    LDI R1,0x00 ; game.c:918      LDI R1,0
.org 0x30E5
    MOV16 RP1,RP0 ; game.c:919      MOV16 RP1,RP0
.org 0x30E7
    POP16 RP0 ; game.c:920      POP16 RP0
.org 0x30E9
    ADD16 RP0,RP1 ; game.c:921      ADD16 RP0,RP1
.org 0x30EB
    ANDI R0,0x3F ; game.c:922      ANDI R0,63
.org 0x30EE
    LDI R1,0x00 ; game.c:923      LDI R1,0
.org 0x30F1
    LDI R1,0x00 ; game.c:924      LDI R1,0
.org 0x30F4
    STXI [RP3+10],R0 ; game.c:925      STXI [RP3+10],R0
.org 0x30F7
    LDXI R0,[RP3+10] ; game.c:928      LDXI R0,[RP3+10]
.org 0x30FA
    LDI R1,0x00 ; game.c:929      LDI R1,0
.org 0x30FD
    LDI16 RP1,0x0020 ; game.c:930      LDI16 RP1,0x0020
.org 0x3101
    CMP16 RP0,RP1 ; game.c:931      CMP16 RP0,RP1
.org 0x3103
    BGE +6 ; game.c:932      BGE L_94
.org 0x3105
    LDI16 RP0,0x0001 ; game.c:934      LDI16 RP0,0x0001
.org 0x3109
    JR +4 ; game.c:935      JR L_95
.org 0x310B
    LDI16 RP0,0xFFFF ; game.c:937      LDI16 RP0,0xFFFF
.org 0x310F
    STXI16 [RP3+4],RP0 ; game.c:939      STXI16 [RP3+4],RP0
.org 0x3112
    LD R0,[0x8155] ; game.c:941      LD R0,[c_666F726D6174696F6E]
.org 0x3116
    LDI R1,0x00 ; game.c:942      LDI R1,0
.org 0x3119
    LDI16 RP1,0x0002 ; game.c:943      LDI16 RP1,0x0002
.org 0x311D
    CMP16 RP0,RP1 ; game.c:944      CMP16 RP0,RP1
.org 0x311F
    BNE +34 ; game.c:945      BNE L_98
.org 0x3121
    LDXI R0,[RP3+2] ; game.c:947      LDXI R0,[RP3+2]
.org 0x3124
    LDI R1,0x00 ; game.c:948      LDI R1,0
.org 0x3127
    LDI16 RP1,0x0006 ; game.c:949      LDI16 RP1,0x0006
.org 0x312B
    CMP16 RP0,RP1 ; game.c:950      CMP16 RP0,RP1
.org 0x312D
    LDI16 RP0,0x0001 ; game.c:951      LDI16 RP0,1
.org 0x3131
    BGE +4 ; game.c:952      BGE +4
.org 0x3133
    LDI16 RP0,0x0000 ; game.c:953      LDI16 RP0,0
.org 0x3137
    OR R0,R1 ; game.c:954      OR R0,R1
.org 0x3139
    LDI16 RP0,0x0000 ; game.c:955      LDI16 RP0,0
.org 0x313D
    BEQ +2 ; game.c:956      BEQ +2
.org 0x313F
    INC16 RP0 ; game.c:957      INC16 RP0
.org 0x3141
    JR +4 ; game.c:958      JR L_99
.org 0x3143
    LDI16 RP0,0x0000 ; game.c:960      LDI16 RP0,0
.org 0x3147
    OR R0,R1 ; game.c:962      OR R0,R1
.org 0x3149
    BEQ +12 ; game.c:963      BEQ L_96
.org 0x314B
    LDXI16 RP0,[RP3+4] ; game.c:965      LDXI16 RP0,[RP3+4]
.org 0x314E
    NOT R0 ; game.c:966      NOT R0
.org 0x3150
    NOT R1 ; game.c:967      NOT R1
.org 0x3152
    INC16 RP0 ; game.c:968      INC16 RP0
.org 0x3154
    STXI16 [RP3+4],RP0 ; game.c:969      STXI16 [RP3+4],RP0
.org 0x3157
    LDI16 RP0,0x806C ; game.c:972      LDI16 RP0,c_636869636B656E73
.org 0x315B
    LDXI R2,[RP3+2] ; game.c:973      LDXI R2,[RP3+2]
.org 0x315E
    LDI R3,0x00 ; game.c:974      LDI R3,0
.org 0x3161
    ADD16 RP1,RP1 ; game.c:975      ADD16 RP1,RP1
.org 0x3163
    ADD16 RP1,RP1 ; game.c:976      ADD16 RP1,RP1
.org 0x3165
    ADD16 RP1,RP1 ; game.c:977      ADD16 RP1,RP1
.org 0x3167
    ADD16 RP0,RP1 ; game.c:978      ADD16 RP0,RP1
.org 0x3169
    PUSH16 RP0 ; game.c:979      PUSH16 RP0
.org 0x316B
    LDX16 RP0,[RP0] ; game.c:980      LDX16 RP0,[RP0]
.org 0x316D
    PUSH16 RP0 ; game.c:981      PUSH16 RP0
.org 0x316F
    LDXI16 RP0,[RP3+4] ; game.c:982      LDXI16 RP0,[RP3+4]
.org 0x3172
    PUSH16 RP0 ; game.c:983      PUSH16 RP0
.org 0x3174
    LDI16 RP0,0x0001 ; game.c:984      LDI16 RP0,0x0001
.org 0x3178
    PUSH16 RP0 ; game.c:985      PUSH16 RP0
.org 0x317A
    LDXI R0,[RP3+8] ; game.c:986      LDXI R0,[RP3+8]
.org 0x317D
    LDI R1,0x00 ; game.c:987      LDI R1,0
.org 0x3180
    SAR R1 ; game.c:988      SAR R1
.org 0x3182
    RCR R0 ; game.c:989      RCR R0
.org 0x3184
    SAR R1 ; game.c:990      SAR R1
.org 0x3186
    RCR R0 ; game.c:991      RCR R0
.org 0x3188
    MOV16 RP1,RP0 ; game.c:992      MOV16 RP1,RP0
.org 0x318A
    POP16 RP0 ; game.c:993      POP16 RP0
.org 0x318C
    ADD16 RP0,RP1 ; game.c:994      ADD16 RP0,RP1
.org 0x318E
    PUSH16 RP0 ; game.c:995      PUSH16 RP0
.org 0x3190
    LDI16 RP0,0x806C ; game.c:996      LDI16 RP0,c_636869636B656E73
.org 0x3194
    LDXI R2,[RP3+2] ; game.c:997      LDXI R2,[RP3+2]
.org 0x3197
    LDI R3,0x00 ; game.c:998      LDI R3,0
.org 0x319A
    ADD16 RP1,RP1 ; game.c:999      ADD16 RP1,RP1
.org 0x319C
    ADD16 RP1,RP1 ; game.c:1000      ADD16 RP1,RP1
.org 0x319E
    ADD16 RP1,RP1 ; game.c:1001      ADD16 RP1,RP1
.org 0x31A0
    ADD16 RP0,RP1 ; game.c:1002      ADD16 RP0,RP1
.org 0x31A2
    LDI16 RP1,0x0006 ; game.c:1003      LDI16 RP1,6
.org 0x31A6
    ADD16 RP0,RP1 ; game.c:1004      ADD16 RP0,RP1
.org 0x31A8
    LDX R0,[RP0] ; game.c:1005      LDX R0,[RP0]
.org 0x31AA
    LDI R1,0x00 ; game.c:1006      LDI R1,0
.org 0x31AD
    LDI16 RP1,0x0002 ; game.c:1007      LDI16 RP1,0x0002
.org 0x31B1
    CMP16 RP0,RP1 ; game.c:1008      CMP16 RP0,RP1
.org 0x31B3
    LDI16 RP0,0x0001 ; game.c:1009      LDI16 RP0,1
.org 0x31B7
    BEQ +4 ; game.c:1010      BEQ +4
.org 0x31B9
    LDI16 RP0,0x0000 ; game.c:1011      LDI16 RP0,0
.org 0x31BD
    MOV16 RP1,RP0 ; game.c:1012      MOV16 RP1,RP0
.org 0x31BF
    POP16 RP0 ; game.c:1013      POP16 RP0
.org 0x31C1
    ADD16 RP0,RP1 ; game.c:1014      ADD16 RP0,RP1
.org 0x31C3
    MOV16 RP1,RP0 ; game.c:1015      MOV16 RP1,RP0
.org 0x31C5
    POP16 RP0 ; game.c:1016      POP16 RP0
.org 0x31C7
    CALL 0x4435 ; game.c:1017      CALL __mul
.org 0x31CA
    MOV16 RP1,RP0 ; game.c:1018      MOV16 RP1,RP0
.org 0x31CC
    POP16 RP0 ; game.c:1019      POP16 RP0
.org 0x31CE
    ADD16 RP0,RP1 ; game.c:1020      ADD16 RP0,RP1
.org 0x31D0
    POP16 RP1 ; game.c:1021      POP16 RP1
.org 0x31D2
    STX16 [RP1],RP0 ; game.c:1022      STX16 [RP1],RP0
.org 0x31D4
    LD R0,[0x8155] ; game.c:1024      LD R0,[c_666F726D6174696F6E]
.org 0x31D8
    LDI R1,0x00 ; game.c:1025      LDI R1,0
.org 0x31DB
    OR R0,R1 ; game.c:1026      OR R0,R1
.org 0x31DD
    BNE +3 ; game.c:1027      BNE +3
.org 0x31DF
    JMP 0x3293 ; game.c:1028      JMP L_100
.org 0x31E2
    LD16 RP0,[0x814F] ; game.c:1030      LD16 RP0,[c_7469636B]
.org 0x31E6
    SHR R1 ; game.c:1031      SHR R1
.org 0x31E8
    RCR R0 ; game.c:1032      RCR R0
.org 0x31EA
    SHR R1 ; game.c:1033      SHR R1
.org 0x31EC
    RCR R0 ; game.c:1034      RCR R0
.org 0x31EE
    PUSH16 RP0 ; game.c:1035      PUSH16 RP0
.org 0x31F0
    LDI16 RP0,0x806C ; game.c:1036      LDI16 RP0,c_636869636B656E73
.org 0x31F4
    LDXI R2,[RP3+2] ; game.c:1037      LDXI R2,[RP3+2]
.org 0x31F7
    LDI R3,0x00 ; game.c:1038      LDI R3,0
.org 0x31FA
    ADD16 RP1,RP1 ; game.c:1039      ADD16 RP1,RP1
.org 0x31FC
    ADD16 RP1,RP1 ; game.c:1040      ADD16 RP1,RP1
.org 0x31FE
    ADD16 RP1,RP1 ; game.c:1041      ADD16 RP1,RP1
.org 0x3200
    ADD16 RP0,RP1 ; game.c:1042      ADD16 RP0,RP1
.org 0x3202
    LDI16 RP1,0x0005 ; game.c:1043      LDI16 RP1,5
.org 0x3206
    ADD16 RP0,RP1 ; game.c:1044      ADD16 RP0,RP1
.org 0x3208
    LDX R0,[RP0] ; game.c:1045      LDX R0,[RP0]
.org 0x320A
    LDI R1,0x00 ; game.c:1046      LDI R1,0
.org 0x320D
    MOV16 RP1,RP0 ; game.c:1047      MOV16 RP1,RP0
.org 0x320F
    POP16 RP0 ; game.c:1048      POP16 RP0
.org 0x3211
    ADD16 RP0,RP1 ; game.c:1049      ADD16 RP0,RP1
.org 0x3213
    ANDI R0,0x3F ; game.c:1050      ANDI R0,63
.org 0x3216
    LDI R1,0x00 ; game.c:1051      LDI R1,0
.org 0x3219
    LDI R1,0x00 ; game.c:1052      LDI R1,0
.org 0x321C
    STXI [RP3+10],R0 ; game.c:1053      STXI [RP3+10],R0
.org 0x321F
    LDXI R0,[RP3+10] ; game.c:1055      LDXI R0,[RP3+10]
.org 0x3222
    LDI R1,0x00 ; game.c:1056      LDI R1,0
.org 0x3225
    LDI16 RP1,0x0020 ; game.c:1057      LDI16 RP1,0x0020
.org 0x3229
    CMP16 RP0,RP1 ; game.c:1058      CMP16 RP0,RP1
.org 0x322B
    BLT +18 ; game.c:1059      BLT L_103
.org 0x322D
    LDI16 RP0,0x003F ; game.c:1061      LDI16 RP0,0x003F
.org 0x3231
    LDXI R2,[RP3+10] ; game.c:1062      LDXI R2,[RP3+10]
.org 0x3234
    LDI R3,0x00 ; game.c:1063      LDI R3,0
.org 0x3237
    SUB16 RP0,RP1 ; game.c:1064      SUB16 RP0,RP1
.org 0x3239
    LDI R1,0x00 ; game.c:1065      LDI R1,0
.org 0x323C
    STXI [RP3+10],R0 ; game.c:1066      STXI [RP3+10],R0
.org 0x323F
    LDI16 RP0,0x806C ; game.c:1069      LDI16 RP0,c_636869636B656E73
.org 0x3243
    LDXI R2,[RP3+2] ; game.c:1070      LDXI R2,[RP3+2]
.org 0x3246
    LDI R3,0x00 ; game.c:1071      LDI R3,0
.org 0x3249
    ADD16 RP1,RP1 ; game.c:1072      ADD16 RP1,RP1
.org 0x324B
    ADD16 RP1,RP1 ; game.c:1073      ADD16 RP1,RP1
.org 0x324D
    ADD16 RP1,RP1 ; game.c:1074      ADD16 RP1,RP1
.org 0x324F
    ADD16 RP0,RP1 ; game.c:1075      ADD16 RP0,RP1
.org 0x3251
    LDI16 RP1,0x0002 ; game.c:1076      LDI16 RP1,2
.org 0x3255
    ADD16 RP0,RP1 ; game.c:1077      ADD16 RP0,RP1
.org 0x3257
    PUSH16 RP0 ; game.c:1078      PUSH16 RP0
.org 0x3259
    LDI16 RP0,0x001E ; game.c:1079      LDI16 RP0,0x001E
.org 0x325D
    PUSH16 RP0 ; game.c:1080      PUSH16 RP0
.org 0x325F
    LDXI R0,[RP3+2] ; game.c:1081      LDXI R0,[RP3+2]
.org 0x3262
    LDI R1,0x00 ; game.c:1082      LDI R1,0
.org 0x3265
    LDI16 RP1,0x0006 ; game.c:1083      LDI16 RP1,0x0006
.org 0x3269
    CMP16 RP0,RP1 ; game.c:1084      CMP16 RP0,RP1
.org 0x326B
    BLT +6 ; game.c:1085      BLT L_105
.org 0x326D
    LDI16 RP0,0x0020 ; game.c:1087      LDI16 RP0,0x0020
.org 0x3271
    JR +4 ; game.c:1088      JR L_106
.org 0x3273
    LDI16 RP0,0x0000 ; game.c:1090      LDI16 RP0,0x0000
.org 0x3277
    MOV16 RP1,RP0 ; game.c:1092      MOV16 RP1,RP0
.org 0x3279
    POP16 RP0 ; game.c:1093      POP16 RP0
.org 0x327B
    ADD16 RP0,RP1 ; game.c:1094      ADD16 RP0,RP1
.org 0x327D
    PUSH16 RP0 ; game.c:1095      PUSH16 RP0
.org 0x327F
    LDXI R0,[RP3+10] ; game.c:1096      LDXI R0,[RP3+10]
.org 0x3282
    LDI R1,0x00 ; game.c:1097      LDI R1,0
.org 0x3285
    SAR R1 ; game.c:1098      SAR R1
.org 0x3287
    RCR R0 ; game.c:1099      RCR R0
.org 0x3289
    MOV16 RP1,RP0 ; game.c:1100      MOV16 RP1,RP0
.org 0x328B
    POP16 RP0 ; game.c:1101      POP16 RP0
.org 0x328D
    ADD16 RP0,RP1 ; game.c:1102      ADD16 RP0,RP1
.org 0x328F
    POP16 RP1 ; game.c:1103      POP16 RP1
.org 0x3291
    STX16 [RP1],RP0 ; game.c:1104      STX16 [RP1],RP0
.org 0x3293
    LD R0,[0x8146] ; game.c:1108      LD R0,[c_6C6576656C]
.org 0x3297
    LDI R1,0x00 ; game.c:1109      LDI R1,0
.org 0x329A
    LDI16 RP1,0x0003 ; game.c:1110      LDI16 RP1,0x0003
.org 0x329E
    CMP16 RP0,RP1 ; game.c:1111      CMP16 RP0,RP1
.org 0x32A0
    BLT +55 ; game.c:1112      BLT L_109
.org 0x32A2
    LDXI R0,[RP3+2] ; game.c:1114      LDXI R0,[RP3+2]
.org 0x32A5
    LDI R1,0x00 ; game.c:1115      LDI R1,0
.org 0x32A8
    PUSH16 RP0 ; game.c:1116      PUSH16 RP0
.org 0x32AA
    LD16 RP0,[0x814F] ; game.c:1117      LD16 RP0,[c_7469636B]
.org 0x32AE
    MOV R0,R1 ; game.c:1118      MOV R0,R1
.org 0x32B0
    LDI R1,0x00 ; game.c:1119      LDI R1,0
.org 0x32B3
    SHR R1 ; game.c:1120      SHR R1
.org 0x32B5
    RCR R0 ; game.c:1121      RCR R0
.org 0x32B7
    ANDI R0,0x07 ; game.c:1122      ANDI R0,7
.org 0x32BA
    LDI R1,0x00 ; game.c:1123      LDI R1,0
.org 0x32BD
    MOV16 RP1,RP0 ; game.c:1124      MOV16 RP1,RP0
.org 0x32BF
    POP16 RP0 ; game.c:1125      POP16 RP0
.org 0x32C1
    CMP16 RP0,RP1 ; game.c:1126      CMP16 RP0,RP1
.org 0x32C3
    LDI16 RP0,0x0001 ; game.c:1127      LDI16 RP0,1
.org 0x32C7
    BEQ +4 ; game.c:1128      BEQ +4
.org 0x32C9
    LDI16 RP0,0x0000 ; game.c:1129      LDI16 RP0,0
.org 0x32CD
    OR R0,R1 ; game.c:1130      OR R0,R1
.org 0x32CF
    LDI16 RP0,0x0000 ; game.c:1131      LDI16 RP0,0
.org 0x32D3
    BEQ +2 ; game.c:1132      BEQ +2
.org 0x32D5
    INC16 RP0 ; game.c:1133      INC16 RP0
.org 0x32D7
    JR +4 ; game.c:1134      JR L_110
.org 0x32D9
    LDI16 RP0,0x0000 ; game.c:1136      LDI16 RP0,0
.org 0x32DD
    OR R0,R1 ; game.c:1138      OR R0,R1
.org 0x32DF
    BNE +3 ; game.c:1139      BNE +3
.org 0x32E1
    JMP 0x3372 ; game.c:1140      JMP L_107
.org 0x32E4
    LD16 RP0,[0x814F] ; game.c:1142      LD16 RP0,[c_7469636B]
.org 0x32E8
    SHR R1 ; game.c:1143      SHR R1
.org 0x32EA
    RCR R0 ; game.c:1144      RCR R0
.org 0x32EC
    SHR R1 ; game.c:1145      SHR R1
.org 0x32EE
    RCR R0 ; game.c:1146      RCR R0
.org 0x32F0
    ANDI R0,0x7F ; game.c:1147      ANDI R0,127
.org 0x32F3
    LDI R1,0x00 ; game.c:1148      LDI R1,0
.org 0x32F6
    LDI R1,0x00 ; game.c:1149      LDI R1,0
.org 0x32F9
    STXI [RP3+10],R0 ; game.c:1150      STXI [RP3+10],R0
.org 0x32FC
    LDXI R0,[RP3+10] ; game.c:1152      LDXI R0,[RP3+10]
.org 0x32FF
    LDI R1,0x00 ; game.c:1153      LDI R1,0
.org 0x3302
    LDI16 RP1,0x0040 ; game.c:1154      LDI16 RP1,0x0040
.org 0x3306
    CMP16 RP0,RP1 ; game.c:1155      CMP16 RP0,RP1
.org 0x3308
    BLT +18 ; game.c:1156      BLT L_112
.org 0x330A
    LDI16 RP0,0x007F ; game.c:1158      LDI16 RP0,0x007F
.org 0x330E
    LDXI R2,[RP3+10] ; game.c:1159      LDXI R2,[RP3+10]
.org 0x3311
    LDI R3,0x00 ; game.c:1160      LDI R3,0
.org 0x3314
    SUB16 RP0,RP1 ; game.c:1161      SUB16 RP0,RP1
.org 0x3316
    LDI R1,0x00 ; game.c:1162      LDI R1,0
.org 0x3319
    STXI [RP3+10],R0 ; game.c:1163      STXI [RP3+10],R0
.org 0x331C
    LDI16 RP0,0x806C ; game.c:1166      LDI16 RP0,c_636869636B656E73
.org 0x3320
    LDXI R2,[RP3+2] ; game.c:1167      LDXI R2,[RP3+2]
.org 0x3323
    LDI R3,0x00 ; game.c:1168      LDI R3,0
.org 0x3326
    ADD16 RP1,RP1 ; game.c:1169      ADD16 RP1,RP1
.org 0x3328
    ADD16 RP1,RP1 ; game.c:1170      ADD16 RP1,RP1
.org 0x332A
    ADD16 RP1,RP1 ; game.c:1171      ADD16 RP1,RP1
.org 0x332C
    ADD16 RP0,RP1 ; game.c:1172      ADD16 RP0,RP1
.org 0x332E
    LDI16 RP1,0x0002 ; game.c:1173      LDI16 RP1,2
.org 0x3332
    ADD16 RP0,RP1 ; game.c:1174      ADD16 RP0,RP1
.org 0x3334
    PUSH16 RP0 ; game.c:1175      PUSH16 RP0
.org 0x3336
    LDI16 RP0,0x001E ; game.c:1176      LDI16 RP0,0x001E
.org 0x333A
    PUSH16 RP0 ; game.c:1177      PUSH16 RP0
.org 0x333C
    LDXI R0,[RP3+2] ; game.c:1178      LDXI R0,[RP3+2]
.org 0x333F
    LDI R1,0x00 ; game.c:1179      LDI R1,0
.org 0x3342
    LDI16 RP1,0x0006 ; game.c:1180      LDI16 RP1,0x0006
.org 0x3346
    CMP16 RP0,RP1 ; game.c:1181      CMP16 RP0,RP1
.org 0x3348
    BLT +6 ; game.c:1182      BLT L_114
.org 0x334A
    LDI16 RP0,0x0020 ; game.c:1184      LDI16 RP0,0x0020
.org 0x334E
    JR +4 ; game.c:1185      JR L_115
.org 0x3350
    LDI16 RP0,0x0000 ; game.c:1187      LDI16 RP0,0x0000
.org 0x3354
    MOV16 RP1,RP0 ; game.c:1189      MOV16 RP1,RP0
.org 0x3356
    POP16 RP0 ; game.c:1190      POP16 RP0
.org 0x3358
    ADD16 RP0,RP1 ; game.c:1191      ADD16 RP0,RP1
.org 0x335A
    PUSH16 RP0 ; game.c:1192      PUSH16 RP0
.org 0x335C
    LDXI R0,[RP3+10] ; game.c:1193      LDXI R0,[RP3+10]
.org 0x335F
    LDI R1,0x00 ; game.c:1194      LDI R1,0
.org 0x3362
    SHL R0 ; game.c:1195      SHL R0
.org 0x3364
    RCL R1 ; game.c:1196      RCL R1
.org 0x3366
    MOV16 RP1,RP0 ; game.c:1197      MOV16 RP1,RP0
.org 0x3368
    POP16 RP0 ; game.c:1198      POP16 RP0
.org 0x336A
    ADD16 RP0,RP1 ; game.c:1199      ADD16 RP0,RP1
.org 0x336C
    POP16 RP1 ; game.c:1200      POP16 RP1
.org 0x336E
    STX16 [RP1],RP0 ; game.c:1201      STX16 [RP1],RP0
.org 0x3370
    JR +87 ; game.c:1203      JR L_108
.org 0x3372
    LD R0,[0x8155] ; game.c:1206      LD R0,[c_666F726D6174696F6E]
.org 0x3376
    LDI R1,0x00 ; game.c:1207      LDI R1,0
.org 0x3379
    OR R0,R1 ; game.c:1208      OR R0,R1
.org 0x337B
    LDI16 RP0,0x0000 ; game.c:1209      LDI16 RP0,0
.org 0x337F
    BNE +2 ; game.c:1210      BNE +2
.org 0x3381
    INC16 RP0 ; game.c:1211      INC16 RP0
.org 0x3383
    OR R0,R1 ; game.c:1212      OR R0,R1
.org 0x3385
    BEQ +66 ; game.c:1213      BEQ L_116
.org 0x3387
    LDI16 RP0,0x806C ; game.c:1215      LDI16 RP0,c_636869636B656E73
.org 0x338B
    LDXI R2,[RP3+2] ; game.c:1216      LDXI R2,[RP3+2]
.org 0x338E
    LDI R3,0x00 ; game.c:1217      LDI R3,0
.org 0x3391
    ADD16 RP1,RP1 ; game.c:1218      ADD16 RP1,RP1
.org 0x3393
    ADD16 RP1,RP1 ; game.c:1219      ADD16 RP1,RP1
.org 0x3395
    ADD16 RP1,RP1 ; game.c:1220      ADD16 RP1,RP1
.org 0x3397
    ADD16 RP0,RP1 ; game.c:1221      ADD16 RP0,RP1
.org 0x3399
    LDI16 RP1,0x0002 ; game.c:1222      LDI16 RP1,2
.org 0x339D
    ADD16 RP0,RP1 ; game.c:1223      ADD16 RP0,RP1
.org 0x339F
    PUSH16 RP0 ; game.c:1224      PUSH16 RP0
.org 0x33A1
    LDI16 RP0,0x001E ; game.c:1225      LDI16 RP0,0x001E
.org 0x33A5
    PUSH16 RP0 ; game.c:1226      PUSH16 RP0
.org 0x33A7
    LDXI R0,[RP3+2] ; game.c:1227      LDXI R0,[RP3+2]
.org 0x33AA
    LDI R1,0x00 ; game.c:1228      LDI R1,0
.org 0x33AD
    LDI16 RP1,0x0006 ; game.c:1229      LDI16 RP1,0x0006
.org 0x33B1
    CMP16 RP0,RP1 ; game.c:1230      CMP16 RP0,RP1
.org 0x33B3
    BLT +6 ; game.c:1231      BLT L_118
.org 0x33B5
    LDI16 RP0,0x0020 ; game.c:1233      LDI16 RP0,0x0020
.org 0x33B9
    JR +4 ; game.c:1234      JR L_119
.org 0x33BB
    LDI16 RP0,0x0000 ; game.c:1236      LDI16 RP0,0x0000
.org 0x33BF
    MOV16 RP1,RP0 ; game.c:1238      MOV16 RP1,RP0
.org 0x33C1
    POP16 RP0 ; game.c:1239      POP16 RP0
.org 0x33C3
    ADD16 RP0,RP1 ; game.c:1240      ADD16 RP0,RP1
.org 0x33C5
    POP16 RP1 ; game.c:1241      POP16 RP1
.org 0x33C7
    STX16 [RP1],RP0 ; game.c:1242      STX16 [RP1],RP0
.org 0x33C9
    LDI16 RP0,0x806C ; game.c:1246      LDI16 RP0,c_636869636B656E73
.org 0x33CD
    LDXI R2,[RP3+2] ; game.c:1247      LDXI R2,[RP3+2]
.org 0x33D0
    LDI R3,0x00 ; game.c:1248      LDI R3,0
.org 0x33D3
    ADD16 RP1,RP1 ; game.c:1249      ADD16 RP1,RP1
.org 0x33D5
    ADD16 RP1,RP1 ; game.c:1250      ADD16 RP1,RP1
.org 0x33D7
    ADD16 RP1,RP1 ; game.c:1251      ADD16 RP1,RP1
.org 0x33D9
    ADD16 RP0,RP1 ; game.c:1252      ADD16 RP0,RP1
.org 0x33DB
    LDX16 RP0,[RP0] ; game.c:1253      LDX16 RP0,[RP0]
.org 0x33DD
    LDI16 RP1,0x0002 ; game.c:1254      LDI16 RP1,0x0002
.org 0x33E1
    CMP16 RP0,RP1 ; game.c:1255      CMP16 RP0,RP1
.org 0x33E3
    BGE +28 ; game.c:1256      BGE L_120
.org 0x33E5
    LDI16 RP0,0x806C ; game.c:1258      LDI16 RP0,c_636869636B656E73
.org 0x33E9
    LDXI R2,[RP3+2] ; game.c:1259      LDXI R2,[RP3+2]
.org 0x33EC
    LDI R3,0x00 ; game.c:1260      LDI R3,0
.org 0x33EF
    ADD16 RP1,RP1 ; game.c:1261      ADD16 RP1,RP1
.org 0x33F1
    ADD16 RP1,RP1 ; game.c:1262      ADD16 RP1,RP1
.org 0x33F3
    ADD16 RP1,RP1 ; game.c:1263      ADD16 RP1,RP1
.org 0x33F5
    ADD16 RP0,RP1 ; game.c:1264      ADD16 RP0,RP1
.org 0x33F7
    PUSH16 RP0 ; game.c:1265      PUSH16 RP0
.org 0x33F9
    LDI16 RP0,0x0002 ; game.c:1266      LDI16 RP0,0x0002
.org 0x33FD
    POP16 RP1 ; game.c:1267      POP16 RP1
.org 0x33FF
    STX16 [RP1],RP0 ; game.c:1268      STX16 [RP1],RP0
.org 0x3401
    LDI16 RP0,0x806C ; game.c:1271      LDI16 RP0,c_636869636B656E73
.org 0x3405
    LDXI R2,[RP3+2] ; game.c:1272      LDXI R2,[RP3+2]
.org 0x3408
    LDI R3,0x00 ; game.c:1273      LDI R3,0
.org 0x340B
    ADD16 RP1,RP1 ; game.c:1274      ADD16 RP1,RP1
.org 0x340D
    ADD16 RP1,RP1 ; game.c:1275      ADD16 RP1,RP1
.org 0x340F
    ADD16 RP1,RP1 ; game.c:1276      ADD16 RP1,RP1
.org 0x3411
    ADD16 RP0,RP1 ; game.c:1277      ADD16 RP0,RP1
.org 0x3413
    LDX16 RP0,[RP0] ; game.c:1278      LDX16 RP0,[RP0]
.org 0x3415
    LDI16 RP1,0x012E ; game.c:1279      LDI16 RP1,0x012E
.org 0x3419
    CMP16 RP0,RP1 ; game.c:1280      CMP16 RP0,RP1
.org 0x341B
    BLE +28 ; game.c:1281      BLE L_122
.org 0x341D
    LDI16 RP0,0x806C ; game.c:1283      LDI16 RP0,c_636869636B656E73
.org 0x3421
    LDXI R2,[RP3+2] ; game.c:1284      LDXI R2,[RP3+2]
.org 0x3424
    LDI R3,0x00 ; game.c:1285      LDI R3,0
.org 0x3427
    ADD16 RP1,RP1 ; game.c:1286      ADD16 RP1,RP1
.org 0x3429
    ADD16 RP1,RP1 ; game.c:1287      ADD16 RP1,RP1
.org 0x342B
    ADD16 RP1,RP1 ; game.c:1288      ADD16 RP1,RP1
.org 0x342D
    ADD16 RP0,RP1 ; game.c:1289      ADD16 RP0,RP1
.org 0x342F
    PUSH16 RP0 ; game.c:1290      PUSH16 RP0
.org 0x3431
    LDI16 RP0,0x012E ; game.c:1291      LDI16 RP0,0x012E
.org 0x3435
    POP16 RP1 ; game.c:1292      POP16 RP1
.org 0x3437
    STX16 [RP1],RP0 ; game.c:1293      STX16 [RP1],RP0
.org 0x3439
    LD16 RP0,[0x814F] ; game.c:1298      LD16 RP0,[c_7469636B]
.org 0x343D
    ANDI R0,0x07 ; game.c:1299      ANDI R0,7
.org 0x3440
    LDI R1,0x00 ; game.c:1300      LDI R1,0
.org 0x3443
    OR R0,R1 ; game.c:1301      OR R0,R1
.org 0x3445
    BNE +91 ; game.c:1302      BNE L_126
.org 0x3447
    CALL 0x3993 ; game.c:1304      CALL c_72616E643136
.org 0x344A
    ANDI R1,0x01 ; game.c:1305      ANDI R1,1
.org 0x344D
    PUSH16 RP0 ; game.c:1306      PUSH16 RP0
.org 0x344F
    LDI16 RP0,0x806C ; game.c:1307      LDI16 RP0,c_636869636B656E73
.org 0x3453
    LDXI R2,[RP3+2] ; game.c:1308      LDXI R2,[RP3+2]
.org 0x3456
    LDI R3,0x00 ; game.c:1309      LDI R3,0
.org 0x3459
    ADD16 RP1,RP1 ; game.c:1310      ADD16 RP1,RP1
.org 0x345B
    ADD16 RP1,RP1 ; game.c:1311      ADD16 RP1,RP1
.org 0x345D
    ADD16 RP1,RP1 ; game.c:1312      ADD16 RP1,RP1
.org 0x345F
    ADD16 RP0,RP1 ; game.c:1313      ADD16 RP0,RP1
.org 0x3461
    LDI16 RP1,0x0006 ; game.c:1314      LDI16 RP1,6
.org 0x3465
    ADD16 RP0,RP1 ; game.c:1315      ADD16 RP0,RP1
.org 0x3467
    LDX R0,[RP0] ; game.c:1316      LDX R0,[RP0]
.org 0x3469
    LDI R1,0x00 ; game.c:1317      LDI R1,0
.org 0x346C
    LDI16 RP1,0x0001 ; game.c:1318      LDI16 RP1,0x0001
.org 0x3470
    CMP16 RP0,RP1 ; game.c:1319      CMP16 RP0,RP1
.org 0x3472
    BNE +12 ; game.c:1320      BNE L_128
.org 0x3474
    LDXI R0,[RP3+9] ; game.c:1322      LDXI R0,[RP3+9]
.org 0x3477
    LDI R1,0x00 ; game.c:1323      LDI R1,0
.org 0x347A
    SHL R0 ; game.c:1324      SHL R0
.org 0x347C
    RCL R1 ; game.c:1325      RCL R1
.org 0x347E
    JR +6 ; game.c:1326      JR L_129
.org 0x3480
    LDXI R0,[RP3+9] ; game.c:1328      LDXI R0,[RP3+9]
.org 0x3483
    LDI R1,0x00 ; game.c:1329      LDI R1,0
.org 0x3486
    MOV16 RP1,RP0 ; game.c:1331      MOV16 RP1,RP0
.org 0x3488
    POP16 RP0 ; game.c:1332      POP16 RP0
.org 0x348A
    CMP16 RP0,RP1 ; game.c:1333      CMP16 RP0,RP1
.org 0x348C
    LDI16 RP0,0x0001 ; game.c:1334      LDI16 RP0,1
.org 0x3490
    BLO +4 ; game.c:1335      BLO +4
.org 0x3492
    LDI16 RP0,0x0000 ; game.c:1336      LDI16 RP0,0
.org 0x3496
    OR R0,R1 ; game.c:1337      OR R0,R1
.org 0x3498
    LDI16 RP0,0x0000 ; game.c:1338      LDI16 RP0,0
.org 0x349C
    BEQ +2 ; game.c:1339      BEQ +2
.org 0x349E
    INC16 RP0 ; game.c:1340      INC16 RP0
.org 0x34A0
    JR +4 ; game.c:1341      JR L_127
.org 0x34A2
    LDI16 RP0,0x0000 ; game.c:1343      LDI16 RP0,0
.org 0x34A6
    OR R0,R1 ; game.c:1345      OR R0,R1
.org 0x34A8
    BEQ +61 ; game.c:1346      BEQ L_124
.org 0x34AA
    LDI16 RP0,0x806C ; game.c:1348      LDI16 RP0,c_636869636B656E73
.org 0x34AE
    LDXI R2,[RP3+2] ; game.c:1349      LDXI R2,[RP3+2]
.org 0x34B1
    LDI R3,0x00 ; game.c:1350      LDI R3,0
.org 0x34B4
    ADD16 RP1,RP1 ; game.c:1351      ADD16 RP1,RP1
.org 0x34B6
    ADD16 RP1,RP1 ; game.c:1352      ADD16 RP1,RP1
.org 0x34B8
    ADD16 RP1,RP1 ; game.c:1353      ADD16 RP1,RP1
.org 0x34BA
    ADD16 RP0,RP1 ; game.c:1354      ADD16 RP0,RP1
.org 0x34BC
    LDX16 RP0,[RP0] ; game.c:1355      LDX16 RP0,[RP0]
.org 0x34BE
    PUSH16 RP0 ; game.c:1356      PUSH16 RP0
.org 0x34C0
    LDI16 RP0,0x806C ; game.c:1357      LDI16 RP0,c_636869636B656E73
.org 0x34C4
    LDXI R2,[RP3+2] ; game.c:1358      LDXI R2,[RP3+2]
.org 0x34C7
    LDI R3,0x00 ; game.c:1359      LDI R3,0
.org 0x34CA
    ADD16 RP1,RP1 ; game.c:1360      ADD16 RP1,RP1
.org 0x34CC
    ADD16 RP1,RP1 ; game.c:1361      ADD16 RP1,RP1
.org 0x34CE
    ADD16 RP1,RP1 ; game.c:1362      ADD16 RP1,RP1
.org 0x34D0
    ADD16 RP0,RP1 ; game.c:1363      ADD16 RP0,RP1
.org 0x34D2
    LDI16 RP1,0x0002 ; game.c:1364      LDI16 RP1,2
.org 0x34D6
    ADD16 RP0,RP1 ; game.c:1365      ADD16 RP0,RP1
.org 0x34D8
    LDX16 RP0,[RP0] ; game.c:1366      LDX16 RP0,[RP0]
.org 0x34DA
    LDI16 RP1,0x0010 ; game.c:1367      LDI16 RP1,0x0010
.org 0x34DE
    ADD16 RP0,RP1 ; game.c:1368      ADD16 RP0,RP1
.org 0x34E0
    PUSH16 RP0 ; game.c:1369      PUSH16 RP0
.org 0x34E2
    CALL 0x42E4 ; game.c:1370      CALL fn_spawn_drop_84
.org 0x34E5
    ADJSP +4 ; game.c:1371      ADJSP +4
.org 0x34E7
    LDXI R0,[RP3+2] ; game.c:1377      LDXI R0,[RP3+2]
.org 0x34EA
    LDI R1,0x00 ; game.c:1378      LDI R1,0
.org 0x34ED
    MOV16 RP2,RP0 ; game.c:1379      MOV16 RP2,RP0
.org 0x34EF
    INC16 RP0 ; game.c:1380      INC16 RP0
.org 0x34F1
    LDI R1,0x00 ; game.c:1381      LDI R1,0
.org 0x34F4
    STXI [RP3+2],R0 ; game.c:1382      STXI [RP3+2],R0
.org 0x34F7
    MOV16 RP0,RP2 ; game.c:1383      MOV16 RP0,RP2
.org 0x34F9
    JMP 0x3057 ; game.c:1384      JMP L_83
.org 0x34FC
    LDI16 RP0,0x0000 ; game.c:1388      LDI16 RP0,0x0000
.org 0x3500
    LDI R1,0x00 ; game.c:1389      LDI R1,0
.org 0x3503
    STXI [RP3+2],R0 ; game.c:1390      STXI [RP3+2],R0
.org 0x3506
    LDXI R0,[RP3+2] ; game.c:1392      LDXI R0,[RP3+2]
.org 0x3509
    LDI R1,0x00 ; game.c:1393      LDI R1,0
.org 0x350C
    LDI16 RP1,0x0008 ; game.c:1394      LDI16 RP1,0x0008
.org 0x3510
    CMP16 RP0,RP1 ; game.c:1395      CMP16 RP0,RP1
.org 0x3512
    BLT +3 ; game.c:1396      BLT +3
.org 0x3514
    JMP 0x3907 ; game.c:1397      JMP L_133
.org 0x3517
    LDI16 RP0,0x8114 ; game.c:1398      LDI16 RP0,c_64726F7073
.org 0x351B
    LDXI R2,[RP3+2] ; game.c:1399      LDXI R2,[RP3+2]
.org 0x351E
    LDI R3,0x00 ; game.c:1400      LDI R3,0
.org 0x3521
    PUSH16 RP0 ; game.c:1401      PUSH16 RP0
.org 0x3523
    MOV16 RP0,RP1 ; game.c:1402      MOV16 RP0,RP1
.org 0x3525
    LDI16 RP1,0x0006 ; game.c:1403      LDI16 RP1,6
.org 0x3529
    CALL 0x4435 ; game.c:1404      CALL __mul
.org 0x352C
    MOV16 RP1,RP0 ; game.c:1405      MOV16 RP1,RP0
.org 0x352E
    POP16 RP0 ; game.c:1406      POP16 RP0
.org 0x3530
    ADD16 RP0,RP1 ; game.c:1407      ADD16 RP0,RP1
.org 0x3532
    LDI16 RP1,0x0004 ; game.c:1408      LDI16 RP1,4
.org 0x3536
    ADD16 RP0,RP1 ; game.c:1409      ADD16 RP0,RP1
.org 0x3538
    LDX R0,[RP0] ; game.c:1410      LDX R0,[RP0]
.org 0x353A
    LDI R1,0x00 ; game.c:1411      LDI R1,0
.org 0x353D
    OR R0,R1 ; game.c:1412      OR R0,R1
.org 0x353F
    BNE +3 ; game.c:1413      BNE +3
.org 0x3541
    JMP 0x38F2 ; game.c:1414      JMP L_134
.org 0x3544
    LD16 RP0,[0x814F] ; game.c:1416      LD16 RP0,[c_7469636B]
.org 0x3548
    ANDI R0,0x01 ; game.c:1417      ANDI R0,1
.org 0x354B
    LDI R1,0x00 ; game.c:1418      LDI R1,0
.org 0x354E
    OR R0,R1 ; game.c:1419      OR R0,R1
.org 0x3550
    BNE +75 ; game.c:1420      BNE L_137
.org 0x3552
    LDI16 RP0,0x8114 ; game.c:1422      LDI16 RP0,c_64726F7073
.org 0x3556
    LDXI R2,[RP3+2] ; game.c:1423      LDXI R2,[RP3+2]
.org 0x3559
    LDI R3,0x00 ; game.c:1424      LDI R3,0
.org 0x355C
    PUSH16 RP0 ; game.c:1425      PUSH16 RP0
.org 0x355E
    MOV16 RP0,RP1 ; game.c:1426      MOV16 RP0,RP1
.org 0x3560
    LDI16 RP1,0x0006 ; game.c:1427      LDI16 RP1,6
.org 0x3564
    CALL 0x4435 ; game.c:1428      CALL __mul
.org 0x3567
    MOV16 RP1,RP0 ; game.c:1429      MOV16 RP1,RP0
.org 0x3569
    POP16 RP0 ; game.c:1430      POP16 RP0
.org 0x356B
    ADD16 RP0,RP1 ; game.c:1431      ADD16 RP0,RP1
.org 0x356D
    LDI16 RP1,0x0002 ; game.c:1432      LDI16 RP1,2
.org 0x3571
    ADD16 RP0,RP1 ; game.c:1433      ADD16 RP0,RP1
.org 0x3573
    PUSH16 RP0 ; game.c:1434      PUSH16 RP0
.org 0x3575
    LDX16 RP0,[RP0] ; game.c:1435      LDX16 RP0,[RP0]
.org 0x3577
    PUSH16 RP0 ; game.c:1436      PUSH16 RP0
.org 0x3579
    LDI16 RP0,0x0002 ; game.c:1437      LDI16 RP0,0x0002
.org 0x357D
    PUSH16 RP0 ; game.c:1438      PUSH16 RP0
.org 0x357F
    LDXI R0,[RP3+8] ; game.c:1439      LDXI R0,[RP3+8]
.org 0x3582
    LDI R1,0x00 ; game.c:1440      LDI R1,0
.org 0x3585
    SAR R1 ; game.c:1441      SAR R1
.org 0x3587
    RCR R0 ; game.c:1442      RCR R0
.org 0x3589
    SAR R1 ; game.c:1443      SAR R1
.org 0x358B
    RCR R0 ; game.c:1444      RCR R0
.org 0x358D
    MOV16 RP1,RP0 ; game.c:1445      MOV16 RP1,RP0
.org 0x358F
    POP16 RP0 ; game.c:1446      POP16 RP0
.org 0x3591
    ADD16 RP0,RP1 ; game.c:1447      ADD16 RP0,RP1
.org 0x3593
    MOV16 RP1,RP0 ; game.c:1448      MOV16 RP1,RP0
.org 0x3595
    POP16 RP0 ; game.c:1449      POP16 RP0
.org 0x3597
    ADD16 RP0,RP1 ; game.c:1450      ADD16 RP0,RP1
.org 0x3599
    POP16 RP1 ; game.c:1451      POP16 RP1
.org 0x359B
    STX16 [RP1],RP0 ; game.c:1452      STX16 [RP1],RP0
.org 0x359D
    LDI16 RP0,0x8114 ; game.c:1455      LDI16 RP0,c_64726F7073
.org 0x35A1
    LDXI R2,[RP3+2] ; game.c:1456      LDXI R2,[RP3+2]
.org 0x35A4
    LDI R3,0x00 ; game.c:1457      LDI R3,0
.org 0x35A7
    PUSH16 RP0 ; game.c:1458      PUSH16 RP0
.org 0x35A9
    MOV16 RP0,RP1 ; game.c:1459      MOV16 RP0,RP1
.org 0x35AB
    LDI16 RP1,0x0006 ; game.c:1460      LDI16 RP1,6
.org 0x35AF
    CALL 0x4435 ; game.c:1461      CALL __mul
.org 0x35B2
    MOV16 RP1,RP0 ; game.c:1462      MOV16 RP1,RP0
.org 0x35B4
    POP16 RP0 ; game.c:1463      POP16 RP0
.org 0x35B6
    ADD16 RP0,RP1 ; game.c:1464      ADD16 RP0,RP1
.org 0x35B8
    LDI16 RP1,0x0002 ; game.c:1465      LDI16 RP1,2
.org 0x35BC
    ADD16 RP0,RP1 ; game.c:1466      ADD16 RP0,RP1
.org 0x35BE
    LDX16 RP0,[RP0] ; game.c:1467      LDX16 RP0,[RP0]
.org 0x35C0
    LDI16 RP1,0x00DD ; game.c:1468      LDI16 RP1,0x00DD
.org 0x35C4
    CMP16 RP0,RP1 ; game.c:1469      CMP16 RP0,RP1
.org 0x35C6
    BLE +49 ; game.c:1470      BLE L_139
.org 0x35C8
    LDI16 RP0,0x8114 ; game.c:1472      LDI16 RP0,c_64726F7073
.org 0x35CC
    LDXI R2,[RP3+2] ; game.c:1473      LDXI R2,[RP3+2]
.org 0x35CF
    LDI R3,0x00 ; game.c:1474      LDI R3,0
.org 0x35D2
    PUSH16 RP0 ; game.c:1475      PUSH16 RP0
.org 0x35D4
    MOV16 RP0,RP1 ; game.c:1476      MOV16 RP0,RP1
.org 0x35D6
    LDI16 RP1,0x0006 ; game.c:1477      LDI16 RP1,6
.org 0x35DA
    CALL 0x4435 ; game.c:1478      CALL __mul
.org 0x35DD
    MOV16 RP1,RP0 ; game.c:1479      MOV16 RP1,RP0
.org 0x35DF
    POP16 RP0 ; game.c:1480      POP16 RP0
.org 0x35E1
    ADD16 RP0,RP1 ; game.c:1481      ADD16 RP0,RP1
.org 0x35E3
    LDI16 RP1,0x0004 ; game.c:1482      LDI16 RP1,4
.org 0x35E7
    ADD16 RP0,RP1 ; game.c:1483      ADD16 RP0,RP1
.org 0x35E9
    PUSH16 RP0 ; game.c:1484      PUSH16 RP0
.org 0x35EB
    LDI16 RP0,0x0000 ; game.c:1485      LDI16 RP0,0x0000
.org 0x35EF
    LDI R1,0x00 ; game.c:1486      LDI R1,0
.org 0x35F2
    POP16 RP1 ; game.c:1487      POP16 RP1
.org 0x35F4
    STX [RP1],R0 ; game.c:1488      STX [RP1],R0
.org 0x35F6
    JMP 0x38F2 ; game.c:1489      JMP L_132
.org 0x35F9
    LDI16 RP0,0x8114 ; game.c:1493      LDI16 RP0,c_64726F7073
.org 0x35FD
    LDXI R2,[RP3+2] ; game.c:1494      LDXI R2,[RP3+2]
.org 0x3600
    LDI R3,0x00 ; game.c:1495      LDI R3,0
.org 0x3603
    PUSH16 RP0 ; game.c:1496      PUSH16 RP0
.org 0x3605
    MOV16 RP0,RP1 ; game.c:1497      MOV16 RP0,RP1
.org 0x3607
    LDI16 RP1,0x0006 ; game.c:1498      LDI16 RP1,6
.org 0x360B
    CALL 0x4435 ; game.c:1499      CALL __mul
.org 0x360E
    MOV16 RP1,RP0 ; game.c:1500      MOV16 RP1,RP0
.org 0x3610
    POP16 RP0 ; game.c:1501      POP16 RP0
.org 0x3612
    ADD16 RP0,RP1 ; game.c:1502      ADD16 RP0,RP1
.org 0x3614
    LDI16 RP1,0x0005 ; game.c:1503      LDI16 RP1,5
.org 0x3618
    ADD16 RP0,RP1 ; game.c:1504      ADD16 RP0,RP1
.org 0x361A
    LDX R0,[RP0] ; game.c:1505      LDX R0,[RP0]
.org 0x361C
    LDI R1,0x00 ; game.c:1506      LDI R1,0
.org 0x361F
    OR R0,R1 ; game.c:1507      OR R0,R1
.org 0x3621
    BNE +29 ; game.c:1508      BNE L_152
.org 0x3623
    LD R0,[0x814A] ; game.c:1510      LD R0,[c_696E76756C6E]
.org 0x3627
    LDI R1,0x00 ; game.c:1511      LDI R1,0
.org 0x362A
    OR R0,R1 ; game.c:1512      OR R0,R1
.org 0x362C
    LDI16 RP0,0x0000 ; game.c:1513      LDI16 RP0,0
.org 0x3630
    BNE +2 ; game.c:1514      BNE +2
.org 0x3632
    INC16 RP0 ; game.c:1515      INC16 RP0
.org 0x3634
    OR R0,R1 ; game.c:1516      OR R0,R1
.org 0x3636
    LDI16 RP0,0x0000 ; game.c:1517      LDI16 RP0,0
.org 0x363A
    BEQ +2 ; game.c:1518      BEQ +2
.org 0x363C
    INC16 RP0 ; game.c:1519      INC16 RP0
.org 0x363E
    JR +4 ; game.c:1520      JR L_153
.org 0x3640
    LDI16 RP0,0x0001 ; game.c:1522      LDI16 RP0,1
.org 0x3644
    OR R0,R1 ; game.c:1524      OR R0,R1
.org 0x3646
    BEQ +75 ; game.c:1525      BEQ L_150
.org 0x3648
    LDI16 RP0,0x8114 ; game.c:1527      LDI16 RP0,c_64726F7073
.org 0x364C
    LDXI R2,[RP3+2] ; game.c:1528      LDXI R2,[RP3+2]
.org 0x364F
    LDI R3,0x00 ; game.c:1529      LDI R3,0
.org 0x3652
    PUSH16 RP0 ; game.c:1530      PUSH16 RP0
.org 0x3654
    MOV16 RP0,RP1 ; game.c:1531      MOV16 RP0,RP1
.org 0x3656
    LDI16 RP1,0x0006 ; game.c:1532      LDI16 RP1,6
.org 0x365A
    CALL 0x4435 ; game.c:1533      CALL __mul
.org 0x365D
    MOV16 RP1,RP0 ; game.c:1534      MOV16 RP1,RP0
.org 0x365F
    POP16 RP0 ; game.c:1535      POP16 RP0
.org 0x3661
    ADD16 RP0,RP1 ; game.c:1536      ADD16 RP0,RP1
.org 0x3663
    LDX16 RP0,[RP0] ; game.c:1537      LDX16 RP0,[RP0]
.org 0x3665
    LDI16 RP1,0x0003 ; game.c:1538      LDI16 RP1,0x0003
.org 0x3669
    ADD16 RP0,RP1 ; game.c:1539      ADD16 RP0,RP1
.org 0x366B
    PUSH16 RP0 ; game.c:1540      PUSH16 RP0
.org 0x366D
    LD16 RP0,[0x8144] ; game.c:1541      LD16 RP0,[c_706C617965725F78]
.org 0x3671
    LDI16 RP1,0x000E ; game.c:1542      LDI16 RP1,0x000E
.org 0x3675
    ADD16 RP0,RP1 ; game.c:1543      ADD16 RP0,RP1
.org 0x3677
    MOV16 RP1,RP0 ; game.c:1544      MOV16 RP1,RP0
.org 0x3679
    POP16 RP0 ; game.c:1545      POP16 RP0
.org 0x367B
    CMP16 RP0,RP1 ; game.c:1546      CMP16 RP0,RP1
.org 0x367D
    LDI16 RP0,0x0001 ; game.c:1547      LDI16 RP0,1
.org 0x3681
    BLT +4 ; game.c:1548      BLT +4
.org 0x3683
    LDI16 RP0,0x0000 ; game.c:1549      LDI16 RP0,0
.org 0x3687
    OR R0,R1 ; game.c:1550      OR R0,R1
.org 0x3689
    LDI16 RP0,0x0000 ; game.c:1551      LDI16 RP0,0
.org 0x368D
    BEQ +2 ; game.c:1552      BEQ +2
.org 0x368F
    INC16 RP0 ; game.c:1553      INC16 RP0
.org 0x3691
    JR +4 ; game.c:1554      JR L_151
.org 0x3693
    LDI16 RP0,0x0000 ; game.c:1556      LDI16 RP0,0
.org 0x3697
    OR R0,R1 ; game.c:1558      OR R0,R1
.org 0x3699
    BEQ +73 ; game.c:1559      BEQ L_148
.org 0x369B
    LDI16 RP0,0x8114 ; game.c:1561      LDI16 RP0,c_64726F7073
.org 0x369F
    LDXI R2,[RP3+2] ; game.c:1562      LDXI R2,[RP3+2]
.org 0x36A2
    LDI R3,0x00 ; game.c:1563      LDI R3,0
.org 0x36A5
    PUSH16 RP0 ; game.c:1564      PUSH16 RP0
.org 0x36A7
    MOV16 RP0,RP1 ; game.c:1565      MOV16 RP0,RP1
.org 0x36A9
    LDI16 RP1,0x0006 ; game.c:1566      LDI16 RP1,6
.org 0x36AD
    CALL 0x4435 ; game.c:1567      CALL __mul
.org 0x36B0
    MOV16 RP1,RP0 ; game.c:1568      MOV16 RP1,RP0
.org 0x36B2
    POP16 RP0 ; game.c:1569      POP16 RP0
.org 0x36B4
    ADD16 RP0,RP1 ; game.c:1570      ADD16 RP0,RP1
.org 0x36B6
    LDX16 RP0,[RP0] ; game.c:1571      LDX16 RP0,[RP0]
.org 0x36B8
    LDI16 RP1,0x000D ; game.c:1572      LDI16 RP1,0x000D
.org 0x36BC
    ADD16 RP0,RP1 ; game.c:1573      ADD16 RP0,RP1
.org 0x36BE
    PUSH16 RP0 ; game.c:1574      PUSH16 RP0
.org 0x36C0
    LD16 RP0,[0x8144] ; game.c:1575      LD16 RP0,[c_706C617965725F78]
.org 0x36C4
    INC16 RP0 ; game.c:1576      INC16 RP0
.org 0x36C6
    INC16 RP0 ; game.c:1577      INC16 RP0
.org 0x36C8
    MOV16 RP1,RP0 ; game.c:1578      MOV16 RP1,RP0
.org 0x36CA
    POP16 RP0 ; game.c:1579      POP16 RP0
.org 0x36CC
    CMP16 RP0,RP1 ; game.c:1580      CMP16 RP0,RP1
.org 0x36CE
    LDI16 RP0,0x0001 ; game.c:1581      LDI16 RP0,1
.org 0x36D2
    BGT +4 ; game.c:1582      BGT +4
.org 0x36D4
    LDI16 RP0,0x0000 ; game.c:1583      LDI16 RP0,0
.org 0x36D8
    OR R0,R1 ; game.c:1584      OR R0,R1
.org 0x36DA
    LDI16 RP0,0x0000 ; game.c:1585      LDI16 RP0,0
.org 0x36DE
    BEQ +2 ; game.c:1586      BEQ +2
.org 0x36E0
    INC16 RP0 ; game.c:1587      INC16 RP0
.org 0x36E2
    JR +4 ; game.c:1588      JR L_149
.org 0x36E4
    LDI16 RP0,0x0000 ; game.c:1590      LDI16 RP0,0
.org 0x36E8
    OR R0,R1 ; game.c:1592      OR R0,R1
.org 0x36EA
    BEQ +67 ; game.c:1593      BEQ L_146
.org 0x36EC
    LDI16 RP0,0x8114 ; game.c:1595      LDI16 RP0,c_64726F7073
.org 0x36F0
    LDXI R2,[RP3+2] ; game.c:1596      LDXI R2,[RP3+2]
.org 0x36F3
    LDI R3,0x00 ; game.c:1597      LDI R3,0
.org 0x36F6
    PUSH16 RP0 ; game.c:1598      PUSH16 RP0
.org 0x36F8
    MOV16 RP0,RP1 ; game.c:1599      MOV16 RP0,RP1
.org 0x36FA
    LDI16 RP1,0x0006 ; game.c:1600      LDI16 RP1,6
.org 0x36FE
    CALL 0x4435 ; game.c:1601      CALL __mul
.org 0x3701
    MOV16 RP1,RP0 ; game.c:1602      MOV16 RP1,RP0
.org 0x3703
    POP16 RP0 ; game.c:1603      POP16 RP0
.org 0x3705
    ADD16 RP0,RP1 ; game.c:1604      ADD16 RP0,RP1
.org 0x3707
    LDI16 RP1,0x0002 ; game.c:1605      LDI16 RP1,2
.org 0x370B
    ADD16 RP0,RP1 ; game.c:1606      ADD16 RP0,RP1
.org 0x370D
    LDX16 RP0,[RP0] ; game.c:1607      LDX16 RP0,[RP0]
.org 0x370F
    INC16 RP0 ; game.c:1608      INC16 RP0
.org 0x3711
    INC16 RP0 ; game.c:1609      INC16 RP0
.org 0x3713
    LDI16 RP1,0x00DE ; game.c:1610      LDI16 RP1,0x00DE
.org 0x3717
    CMP16 RP0,RP1 ; game.c:1611      CMP16 RP0,RP1
.org 0x3719
    LDI16 RP0,0x0001 ; game.c:1612      LDI16 RP0,1
.org 0x371D
    BLT +4 ; game.c:1613      BLT +4
.org 0x371F
    LDI16 RP0,0x0000 ; game.c:1614      LDI16 RP0,0
.org 0x3723
    OR R0,R1 ; game.c:1615      OR R0,R1
.org 0x3725
    LDI16 RP0,0x0000 ; game.c:1616      LDI16 RP0,0
.org 0x3729
    BEQ +2 ; game.c:1617      BEQ +2
.org 0x372B
    INC16 RP0 ; game.c:1618      INC16 RP0
.org 0x372D
    JR +4 ; game.c:1619      JR L_147
.org 0x372F
    LDI16 RP0,0x0000 ; game.c:1621      LDI16 RP0,0
.org 0x3733
    OR R0,R1 ; game.c:1623      OR R0,R1
.org 0x3735
    BEQ +69 ; game.c:1624      BEQ L_144
.org 0x3737
    LDI16 RP0,0x8114 ; game.c:1626      LDI16 RP0,c_64726F7073
.org 0x373B
    LDXI R2,[RP3+2] ; game.c:1627      LDXI R2,[RP3+2]
.org 0x373E
    LDI R3,0x00 ; game.c:1628      LDI R3,0
.org 0x3741
    PUSH16 RP0 ; game.c:1629      PUSH16 RP0
.org 0x3743
    MOV16 RP0,RP1 ; game.c:1630      MOV16 RP0,RP1
.org 0x3745
    LDI16 RP1,0x0006 ; game.c:1631      LDI16 RP1,6
.org 0x3749
    CALL 0x4435 ; game.c:1632      CALL __mul
.org 0x374C
    MOV16 RP1,RP0 ; game.c:1633      MOV16 RP1,RP0
.org 0x374E
    POP16 RP0 ; game.c:1634      POP16 RP0
.org 0x3750
    ADD16 RP0,RP1 ; game.c:1635      ADD16 RP0,RP1
.org 0x3752
    LDI16 RP1,0x0002 ; game.c:1636      LDI16 RP1,2
.org 0x3756
    ADD16 RP0,RP1 ; game.c:1637      ADD16 RP0,RP1
.org 0x3758
    LDX16 RP0,[RP0] ; game.c:1638      LDX16 RP0,[RP0]
.org 0x375A
    LDI16 RP1,0x000E ; game.c:1639      LDI16 RP1,0x000E
.org 0x375E
    ADD16 RP0,RP1 ; game.c:1640      ADD16 RP0,RP1
.org 0x3760
    LDI16 RP1,0x00D0 ; game.c:1641      LDI16 RP1,0x00D0
.org 0x3764
    CMP16 RP0,RP1 ; game.c:1642      CMP16 RP0,RP1
.org 0x3766
    LDI16 RP0,0x0001 ; game.c:1643      LDI16 RP0,1
.org 0x376A
    BGT +4 ; game.c:1644      BGT +4
.org 0x376C
    LDI16 RP0,0x0000 ; game.c:1645      LDI16 RP0,0
.org 0x3770
    OR R0,R1 ; game.c:1646      OR R0,R1
.org 0x3772
    LDI16 RP0,0x0000 ; game.c:1647      LDI16 RP0,0
.org 0x3776
    BEQ +2 ; game.c:1648      BEQ +2
.org 0x3778
    INC16 RP0 ; game.c:1649      INC16 RP0
.org 0x377A
    JR +4 ; game.c:1650      JR L_145
.org 0x377C
    LDI16 RP0,0x0000 ; game.c:1652      LDI16 RP0,0
.org 0x3780
    OR R0,R1 ; game.c:1654      OR R0,R1
.org 0x3782
    BNE +3 ; game.c:1655      BNE +3
.org 0x3784
    JMP 0x38F2 ; game.c:1656      JMP L_142
.org 0x3787
    LDI16 RP0,0x8114 ; game.c:1658      LDI16 RP0,c_64726F7073
.org 0x378B
    LDXI R2,[RP3+2] ; game.c:1659      LDXI R2,[RP3+2]
.org 0x378E
    LDI R3,0x00 ; game.c:1660      LDI R3,0
.org 0x3791
    PUSH16 RP0 ; game.c:1661      PUSH16 RP0
.org 0x3793
    MOV16 RP0,RP1 ; game.c:1662      MOV16 RP0,RP1
.org 0x3795
    LDI16 RP1,0x0006 ; game.c:1663      LDI16 RP1,6
.org 0x3799
    CALL 0x4435 ; game.c:1664      CALL __mul
.org 0x379C
    MOV16 RP1,RP0 ; game.c:1665      MOV16 RP1,RP0
.org 0x379E
    POP16 RP0 ; game.c:1666      POP16 RP0
.org 0x37A0
    ADD16 RP0,RP1 ; game.c:1667      ADD16 RP0,RP1
.org 0x37A2
    LDI16 RP1,0x0004 ; game.c:1668      LDI16 RP1,4
.org 0x37A6
    ADD16 RP0,RP1 ; game.c:1669      ADD16 RP0,RP1
.org 0x37A8
    PUSH16 RP0 ; game.c:1670      PUSH16 RP0
.org 0x37AA
    LDI16 RP0,0x0000 ; game.c:1671      LDI16 RP0,0x0000
.org 0x37AE
    LDI R1,0x00 ; game.c:1672      LDI R1,0
.org 0x37B1
    POP16 RP1 ; game.c:1673      POP16 RP1
.org 0x37B3
    STX [RP1],R0 ; game.c:1674      STX [RP1],R0
.org 0x37B5
    LDI16 RP0,0x8114 ; game.c:1676      LDI16 RP0,c_64726F7073
.org 0x37B9
    LDXI R2,[RP3+2] ; game.c:1677      LDXI R2,[RP3+2]
.org 0x37BC
    LDI R3,0x00 ; game.c:1678      LDI R3,0
.org 0x37BF
    PUSH16 RP0 ; game.c:1679      PUSH16 RP0
.org 0x37C1
    MOV16 RP0,RP1 ; game.c:1680      MOV16 RP0,RP1
.org 0x37C3
    LDI16 RP1,0x0006 ; game.c:1681      LDI16 RP1,6
.org 0x37C7
    CALL 0x4435 ; game.c:1682      CALL __mul
.org 0x37CA
    MOV16 RP1,RP0 ; game.c:1683      MOV16 RP1,RP0
.org 0x37CC
    POP16 RP0 ; game.c:1684      POP16 RP0
.org 0x37CE
    ADD16 RP0,RP1 ; game.c:1685      ADD16 RP0,RP1
.org 0x37D0
    LDI16 RP1,0x0005 ; game.c:1686      LDI16 RP1,5
.org 0x37D4
    ADD16 RP0,RP1 ; game.c:1687      ADD16 RP0,RP1
.org 0x37D6
    LDX R0,[RP0] ; game.c:1688      LDX R0,[RP0]
.org 0x37D8
    LDI R1,0x00 ; game.c:1689      LDI R1,0
.org 0x37DB
    OR R0,R1 ; game.c:1690      OR R0,R1
.org 0x37DD
    BEQ +51 ; game.c:1691      BEQ L_155
.org 0x37DF
    LDI16 RP0,0x8114 ; game.c:1693      LDI16 RP0,c_64726F7073
.org 0x37E3
    LDXI R2,[RP3+2] ; game.c:1694      LDXI R2,[RP3+2]
.org 0x37E6
    LDI R3,0x00 ; game.c:1695      LDI R3,0
.org 0x37E9
    PUSH16 RP0 ; game.c:1696      PUSH16 RP0
.org 0x37EB
    MOV16 RP0,RP1 ; game.c:1697      MOV16 RP0,RP1
.org 0x37ED
    LDI16 RP1,0x0006 ; game.c:1698      LDI16 RP1,6
.org 0x37F1
    CALL 0x4435 ; game.c:1699      CALL __mul
.org 0x37F4
    MOV16 RP1,RP0 ; game.c:1700      MOV16 RP1,RP0
.org 0x37F6
    POP16 RP0 ; game.c:1701      POP16 RP0
.org 0x37F8
    ADD16 RP0,RP1 ; game.c:1702      ADD16 RP0,RP1
.org 0x37FA
    LDI16 RP1,0x0005 ; game.c:1703      LDI16 RP1,5
.org 0x37FE
    ADD16 RP0,RP1 ; game.c:1704      ADD16 RP0,RP1
.org 0x3800
    LDX R0,[RP0] ; game.c:1705      LDX R0,[RP0]
.org 0x3802
    LDI R1,0x00 ; game.c:1706      LDI R1,0
.org 0x3805
    LDI R1,0x00 ; game.c:1707      LDI R1,0
.org 0x3808
    PUSH16 RP0 ; game.c:1708      PUSH16 RP0
.org 0x380A
    CALL 0x415D ; game.c:1709      CALL fn_pickup_83
.org 0x380D
    ADJSP +2 ; game.c:1710      ADJSP +2
.org 0x380F
    JMP 0x38F2 ; game.c:1712      JMP L_156
.org 0x3812
    LD R0,[0x8154] ; game.c:1715      LD R0,[c_736869656C64]
.org 0x3816
    LDI R1,0x00 ; game.c:1716      LDI R1,0
.org 0x3819
    OR R0,R1 ; game.c:1717      OR R0,R1
.org 0x381B
    BEQ +39 ; game.c:1718      BEQ L_158
.org 0x381D
    LDI16 RP0,0x0000 ; game.c:1720      LDI16 RP0,0x0000
.org 0x3821
    LDI R1,0x00 ; game.c:1721      LDI R1,0
.org 0x3824
    ST [0x8154],R0 ; game.c:1722      ST [c_736869656C64+0],R0
.org 0x3828
    LDI16 RP0,0x0023 ; game.c:1723      LDI16 RP0,0x0023
.org 0x382C
    LDI R1,0x00 ; game.c:1724      LDI R1,0
.org 0x382F
    ST [0x814A],R0 ; game.c:1725      ST [c_696E76756C6E+0],R0
.org 0x3833
    LDI16 RP0,0x000C ; game.c:1726      LDI16 RP0,0x000C
.org 0x3837
    LDI R1,0x00 ; game.c:1727      LDI R1,0
.org 0x383A
    PUSH16 RP0 ; game.c:1728      PUSH16 RP0
.org 0x383C
    CALL 0x116C ; game.c:1729      CALL c_6D757369635F736678
.org 0x383F
    ADJSP +2 ; game.c:1730      ADJSP +2
.org 0x3841
    JMP 0x38F2 ; game.c:1732      JMP L_159
.org 0x3844
    LD R0,[0x8147] ; game.c:1735      LD R0,[c_6C69766573]
.org 0x3848
    LDI R1,0x00 ; game.c:1736      LDI R1,0
.org 0x384B
    MOV16 RP2,RP0 ; game.c:1737      MOV16 RP2,RP0
.org 0x384D
    DEC16 RP0 ; game.c:1738      DEC16 RP0
.org 0x384F
    LDI R1,0x00 ; game.c:1739      LDI R1,0
.org 0x3852
    ST [0x8147],R0 ; game.c:1740      ST [c_6C69766573+0],R0
.org 0x3856
    MOV16 RP0,RP2 ; game.c:1741      MOV16 RP0,RP2
.org 0x3858
    LDI16 RP0,0x0000 ; game.c:1742      LDI16 RP0,0x0000
.org 0x385C
    LDI R1,0x00 ; game.c:1743      LDI R1,0
.org 0x385F
    ST [0x8158],R0 ; game.c:1744      ST [c_706572666563745F77617665+0],R0
.org 0x3863
    LDI16 RP0,0x0000 ; game.c:1745      LDI16 RP0,0x0000
.org 0x3867
    LDI R1,0x00 ; game.c:1746      LDI R1,0
.org 0x386A
    ST [0x8156],R0 ; game.c:1747      ST [c_636F6D626F+0],R0
.org 0x386E
    LDI16 RP0,0x0000 ; game.c:1748      LDI16 RP0,0x0000
.org 0x3872
    LDI R1,0x00 ; game.c:1749      LDI R1,0
.org 0x3875
    ST [0x8157],R0 ; game.c:1750      ST [c_636F6D626F5F74696D65+0],R0
.org 0x3879
    LDI16 RP0,0x0000 ; game.c:1751      LDI16 RP0,0x0000
.org 0x387D
    LDI R1,0x00 ; game.c:1752      LDI R1,0
.org 0x3880
    ST [0x8152],R0 ; game.c:1753      ST [c_776561706F6E+0],R0
.org 0x3884
    LDI16 RP0,0x0000 ; game.c:1754      LDI16 RP0,0x0000
.org 0x3888
    LDI R1,0x00 ; game.c:1755      LDI R1,0
.org 0x388B
    ST [0x8153],R0 ; game.c:1756      ST [c_7261706964+0],R0
.org 0x388F
    LDI16 RP0,0x004B ; game.c:1757      LDI16 RP0,0x004B
.org 0x3893
    LDI R1,0x00 ; game.c:1758      LDI R1,0
.org 0x3896
    ST [0x814A],R0 ; game.c:1759      ST [c_696E76756C6E+0],R0
.org 0x389A
    LDI16 RP0,0x0003 ; game.c:1760      LDI16 RP0,0x0003
.org 0x389E
    LDI R1,0x00 ; game.c:1761      LDI R1,0
.org 0x38A1
    PUSH16 RP0 ; game.c:1762      PUSH16 RP0
.org 0x38A3
    CALL 0x116C ; game.c:1763      CALL c_6D757369635F736678
.org 0x38A6
    ADJSP +2 ; game.c:1764      ADJSP +2
.org 0x38A8
    LD R0,[0x8147] ; game.c:1766      LD R0,[c_6C69766573]
.org 0x38AC
    LDI R1,0x00 ; game.c:1767      LDI R1,0
.org 0x38AF
    OR R0,R1 ; game.c:1768      OR R0,R1
.org 0x38B1
    LDI16 RP0,0x0000 ; game.c:1769      LDI16 RP0,0
.org 0x38B5
    BNE +2 ; game.c:1770      BNE +2
.org 0x38B7
    INC16 RP0 ; game.c:1771      INC16 RP0
.org 0x38B9
    OR R0,R1 ; game.c:1772      OR R0,R1
.org 0x38BB
    BEQ +53 ; game.c:1773      BEQ L_162
.org 0x38BD
    LD16 RP0,[0x8144] ; game.c:1775      LD16 RP0,[c_706C617965725F78]
.org 0x38C1
    PUSH16 RP0 ; game.c:1776      PUSH16 RP0
.org 0x38C3
    LDI16 RP0,0x00CE ; game.c:1777      LDI16 RP0,0x00CE
.org 0x38C7
    PUSH16 RP0 ; game.c:1778      PUSH16 RP0
.org 0x38C9
    LDI16 RP0,0x0001 ; game.c:1779      LDI16 RP0,0x0001
.org 0x38CD
    LDI R1,0x00 ; game.c:1780      LDI R1,0
.org 0x38D0
    PUSH16 RP0 ; game.c:1781      PUSH16 RP0
.org 0x38D2
    CALL 0x238E ; game.c:1782      CALL c_656666656374735F737061776E
.org 0x38D5
    ADJSP +6 ; game.c:1783      ADJSP +6
.org 0x38D7
    LDI16 RP0,0x0002 ; game.c:1784      LDI16 RP0,0x0002
.org 0x38DB
    LDI R1,0x00 ; game.c:1785      LDI R1,0
.org 0x38DE
    ST [0x8149],R0 ; game.c:1786      ST [c_6D6F6465+0],R0
.org 0x38E2
    LDI16 RP0,0x0004 ; game.c:1787      LDI16 RP0,0x0004
.org 0x38E6
    LDI R1,0x00 ; game.c:1788      LDI R1,0
.org 0x38E9
    PUSH16 RP0 ; game.c:1789      PUSH16 RP0
.org 0x38EB
    CALL 0x116C ; game.c:1790      CALL c_6D757369635F736678
.org 0x38EE
    ADJSP +2 ; game.c:1791      ADJSP +2
.org 0x38F0
    JR +21 ; game.c:1792      JR L_133
.org 0x38F2
    LDXI R0,[RP3+2] ; game.c:1804      LDXI R0,[RP3+2]
.org 0x38F5
    LDI R1,0x00 ; game.c:1805      LDI R1,0
.org 0x38F8
    MOV16 RP2,RP0 ; game.c:1806      MOV16 RP2,RP0
.org 0x38FA
    INC16 RP0 ; game.c:1807      INC16 RP0
.org 0x38FC
    LDI R1,0x00 ; game.c:1808      LDI R1,0
.org 0x38FF
    STXI [RP3+2],R0 ; game.c:1809      STXI [RP3+2],R0
.org 0x3902
    MOV16 RP0,RP2 ; game.c:1810      MOV16 RP0,RP2
.org 0x3904
    JMP 0x3506 ; game.c:1811      JMP L_131
.org 0x3907
    LD R0,[0x8149] ; game.c:1815      LD R0,[c_6D6F6465]
.org 0x390B
    LDI R1,0x00 ; game.c:1816      LDI R1,0
.org 0x390E
    LDI16 RP1,0x0001 ; game.c:1817      LDI16 RP1,0x0001
.org 0x3912
    CMP16 RP0,RP1 ; game.c:1818      CMP16 RP0,RP1
.org 0x3914
    BNE +29 ; game.c:1819      BNE L_167
.org 0x3916
    LD R0,[0x8148] ; game.c:1821      LD R0,[c_72656D61696E696E67]
.org 0x391A
    LDI R1,0x00 ; game.c:1822      LDI R1,0
.org 0x391D
    OR R0,R1 ; game.c:1823      OR R0,R1
.org 0x391F
    LDI16 RP0,0x0000 ; game.c:1824      LDI16 RP0,0
.org 0x3923
    BNE +2 ; game.c:1825      BNE +2
.org 0x3925
    INC16 RP0 ; game.c:1826      INC16 RP0
.org 0x3927
    OR R0,R1 ; game.c:1827      OR R0,R1
.org 0x3929
    LDI16 RP0,0x0000 ; game.c:1828      LDI16 RP0,0
.org 0x392D
    BEQ +2 ; game.c:1829      BEQ +2
.org 0x392F
    INC16 RP0 ; game.c:1830      INC16 RP0
.org 0x3931
    JR +4 ; game.c:1831      JR L_168
.org 0x3933
    LDI16 RP0,0x0000 ; game.c:1833      LDI16 RP0,0
.org 0x3937
    OR R0,R1 ; game.c:1835      OR R0,R1
.org 0x3939
    BEQ +77 ; game.c:1836      BEQ L_165
.org 0x393B
    LD R0,[0x8158] ; game.c:1838      LD R0,[c_706572666563745F77617665]
.org 0x393F
    LDI R1,0x00 ; game.c:1839      LDI R1,0
.org 0x3942
    OR R0,R1 ; game.c:1840      OR R0,R1
.org 0x3944
    BEQ +44 ; game.c:1841      BEQ L_170
.org 0x3946
    LDI16 RP0,0x0064 ; game.c:1843      LDI16 RP0,0x0064
.org 0x394A
    PUSH16 RP0 ; game.c:1844      PUSH16 RP0
.org 0x394C
    LD R0,[0x8146] ; game.c:1845      LD R0,[c_6C6576656C]
.org 0x3950
    LDI R1,0x00 ; game.c:1846      LDI R1,0
.org 0x3953
    LDI16 RP1,0x000A ; game.c:1847      LDI16 RP1,0x000A
.org 0x3957
    CALL 0x4435 ; game.c:1848      CALL __mul
.org 0x395A
    MOV16 RP1,RP0 ; game.c:1849      MOV16 RP1,RP0
.org 0x395C
    POP16 RP0 ; game.c:1850      POP16 RP0
.org 0x395E
    ADD16 RP0,RP1 ; game.c:1851      ADD16 RP0,RP1
.org 0x3960
    PUSH16 RP0 ; game.c:1852      PUSH16 RP0
.org 0x3962
    CALL 0x29F1 ; game.c:1853      CALL c_73636F72655F616464
.org 0x3965
    ADJSP +2 ; game.c:1854      ADJSP +2
.org 0x3967
    LDI16 RP0,0x001E ; game.c:1855      LDI16 RP0,0x001E
.org 0x396B
    LDI R1,0x00 ; game.c:1856      LDI R1,0
.org 0x396E
    ST [0x8159],R0 ; game.c:1857      ST [c_626F6E75735F74696D65+0],R0
.org 0x3972
    LDI16 RP0,0x001E ; game.c:1860      LDI16 RP0,0x001E
.org 0x3976
    LDI R1,0x00 ; game.c:1861      LDI R1,0
.org 0x3979
    ST [0x8151],R0 ; game.c:1862      ST [c_7472616E736974696F6E+0],R0
.org 0x397D
    LDI16 RP0,0x0004 ; game.c:1863      LDI16 RP0,0x0004
.org 0x3981
    LDI R1,0x00 ; game.c:1864      LDI R1,0
.org 0x3984
    ST [0x8149],R0 ; game.c:1865      ST [c_6D6F6465+0],R0
.org 0x3988
    LDI16 RP0,0x0000 ; game.c:1869      LDI16 RP0,0
.org 0x398C
    LDI16 RP1,0x0012 ; game.c:1871      LDI16 RP1,18
.org 0x3990
    ADD16 RP3,RP1 ; game.c:1872      ADD16 RP3,RP1
.org 0x3992
    RET ; game.c:1873      RET
.org 0x3993
    LDI16 RP1,0x0008 ; game.c:1877      LDI16 RP1,8
.org 0x3997
    SUB16 RP3,RP1 ; game.c:1878      SUB16 RP3,RP1
.org 0x3999
    LDI16 RP1,0xA000 ; game.c:1879      LDI16 RP1,0xA000
.org 0x399D
    CMP16 RP3,RP1 ; game.c:1880      CMP16 RP3,RP1
.org 0x399F
    BHS +3 ; game.c:1881      BHS +3
.org 0x39A1
    JMP 0x4432 ; game.c:1882      JMP __frame_fault
.org 0x39A4
    LD16 RP0,[0x815A] ; game.c:1884      LD16 RP0,[g_rng_238]
.org 0x39A8
    PUSH16 RP0 ; game.c:1885      PUSH16 RP0
.org 0x39AA
    LD16 RP0,[0x815A] ; game.c:1886      LD16 RP0,[g_rng_238]
.org 0x39AE
    LDI R2,0x07 ; game.c:1887      LDI R2,7
.org 0x39B1
    SHL R0 ; game.c:1889      SHL R0
.org 0x39B3
    RCL R1 ; game.c:1890      RCL R1
.org 0x39B5
    DEC R2 ; game.c:1891      DEC R2
.org 0x39B7
    BNE -8 ; game.c:1892      BNE L_176
.org 0x39B9
    MOV16 RP1,RP0 ; game.c:1893      MOV16 RP1,RP0
.org 0x39BB
    POP16 RP0 ; game.c:1894      POP16 RP0
.org 0x39BD
    XOR R0,R2 ; game.c:1895      XOR R0,R2
.org 0x39BF
    XOR R1,R3 ; game.c:1896      XOR R1,R3
.org 0x39C1
    ST16 [0x815A],RP0 ; game.c:1897      ST16 [g_rng_238+0],RP0
.org 0x39C5
    LD16 RP0,[0x815A] ; game.c:1898      LD16 RP0,[g_rng_238]
.org 0x39C9
    PUSH16 RP0 ; game.c:1899      PUSH16 RP0
.org 0x39CB
    LD16 RP0,[0x815A] ; game.c:1900      LD16 RP0,[g_rng_238]
.org 0x39CF
    MOV R0,R1 ; game.c:1901      MOV R0,R1
.org 0x39D1
    LDI R1,0x00 ; game.c:1902      LDI R1,0
.org 0x39D4
    SHR R1 ; game.c:1903      SHR R1
.org 0x39D6
    RCR R0 ; game.c:1904      RCR R0
.org 0x39D8
    MOV16 RP1,RP0 ; game.c:1905      MOV16 RP1,RP0
.org 0x39DA
    POP16 RP0 ; game.c:1906      POP16 RP0
.org 0x39DC
    XOR R0,R2 ; game.c:1907      XOR R0,R2
.org 0x39DE
    XOR R1,R3 ; game.c:1908      XOR R1,R3
.org 0x39E0
    ST16 [0x815A],RP0 ; game.c:1909      ST16 [g_rng_238+0],RP0
.org 0x39E4
    LD16 RP0,[0x815A] ; game.c:1910      LD16 RP0,[g_rng_238]
.org 0x39E8
    PUSH16 RP0 ; game.c:1911      PUSH16 RP0
.org 0x39EA
    LD16 RP0,[0x815A] ; game.c:1912      LD16 RP0,[g_rng_238]
.org 0x39EE
    MOV R1,R0 ; game.c:1913      MOV R1,R0
.org 0x39F0
    LDI R0,0x00 ; game.c:1914      LDI R0,0
.org 0x39F3
    MOV16 RP1,RP0 ; game.c:1915      MOV16 RP1,RP0
.org 0x39F5
    POP16 RP0 ; game.c:1916      POP16 RP0
.org 0x39F7
    XOR R0,R2 ; game.c:1917      XOR R0,R2
.org 0x39F9
    XOR R1,R3 ; game.c:1918      XOR R1,R3
.org 0x39FB
    ST16 [0x815A],RP0 ; game.c:1919      ST16 [g_rng_238+0],RP0
.org 0x39FF
    LD16 RP0,[0x815A] ; game.c:1920      LD16 RP0,[g_rng_238]
.org 0x3A03
    JR +4 ; game.c:1921      JR L_173
.org 0x3A05
    LDI16 RP0,0x0000 ; game.c:1923      LDI16 RP0,0
.org 0x3A09
    LDI16 RP1,0x0008 ; game.c:1925      LDI16 RP1,8
.org 0x3A0D
    ADD16 RP3,RP1 ; game.c:1926      ADD16 RP3,RP1
.org 0x3A0F
    RET ; game.c:1927      RET
.org 0x3A10
    LDI16 RP1,0x000C ; game.c:1931      LDI16 RP1,12
.org 0x3A14
    SUB16 RP3,RP1 ; game.c:1932      SUB16 RP3,RP1
.org 0x3A16
    LDI16 RP1,0xA000 ; game.c:1933      LDI16 RP1,0xA000
.org 0x3A1A
    CMP16 RP3,RP1 ; game.c:1934      CMP16 RP3,RP1
.org 0x3A1C
    BHS +3 ; game.c:1935      BHS +3
.org 0x3A1E
    JMP 0x4432 ; game.c:1936      JMP __frame_fault
.org 0x3A21
    LDS16 RP0,[SP+12] ; game.c:1937      LDS16 RP0,[SP+12]
.org 0x3A24
    STXI16 [RP3+0],RP0 ; game.c:1938      STXI16 [RP3+0],RP0
.org 0x3A27
    LDS16 RP0,[SP+10] ; game.c:1939      LDS16 RP0,[SP+10]
.org 0x3A2A
    STXI16 [RP3+2],RP0 ; game.c:1940      STXI16 [RP3+2],RP0
.org 0x3A2D
    LDS16 RP0,[SP+8] ; game.c:1941      LDS16 RP0,[SP+8]
.org 0x3A30
    STXI16 [RP3+4],RP0 ; game.c:1942      STXI16 [RP3+4],RP0
.org 0x3A33
    LDS16 RP0,[SP+6] ; game.c:1943      LDS16 RP0,[SP+6]
.org 0x3A36
    STXI16 [RP3+6],RP0 ; game.c:1944      STXI16 [RP3+6],RP0
.org 0x3A39
    LDS16 RP0,[SP+4] ; game.c:1945      LDS16 RP0,[SP+4]
.org 0x3A3C
    STXI16 [RP3+8],RP0 ; game.c:1946      STXI16 [RP3+8],RP0
.org 0x3A3F
    LDS16 RP0,[SP+2] ; game.c:1947      LDS16 RP0,[SP+2]
.org 0x3A42
    STXI16 [RP3+10],RP0 ; game.c:1948      STXI16 [RP3+10],RP0
.org 0x3A45
    LDXI16 RP0,[RP3+0] ; game.c:1951      LDXI16 RP0,[RP3+0]
.org 0x3A48
    PUSH16 RP0 ; game.c:1952      PUSH16 RP0
.org 0x3A4A
    LDXI16 RP0,[RP3+4] ; game.c:1953      LDXI16 RP0,[RP3+4]
.org 0x3A4D
    LDXI16 RP1,[RP3+8] ; game.c:1954      LDXI16 RP1,[RP3+8]
.org 0x3A50
    ADD16 RP0,RP1 ; game.c:1955      ADD16 RP0,RP1
.org 0x3A52
    MOV16 RP1,RP0 ; game.c:1956      MOV16 RP1,RP0
.org 0x3A54
    POP16 RP0 ; game.c:1957      POP16 RP0
.org 0x3A56
    CMP16 RP0,RP1 ; game.c:1958      CMP16 RP0,RP1
.org 0x3A58
    BGE +36 ; game.c:1959      BGE L_184
.org 0x3A5A
    LDXI16 RP0,[RP3+0] ; game.c:1961      LDXI16 RP0,[RP3+0]
.org 0x3A5D
    LDI16 RP1,0x0008 ; game.c:1962      LDI16 RP1,0x0008
.org 0x3A61
    ADD16 RP0,RP1 ; game.c:1963      ADD16 RP0,RP1
.org 0x3A63
    LDXI16 RP1,[RP3+4] ; game.c:1964      LDXI16 RP1,[RP3+4]
.org 0x3A66
    CMP16 RP0,RP1 ; game.c:1965      CMP16 RP0,RP1
.org 0x3A68
    LDI16 RP0,0x0001 ; game.c:1966      LDI16 RP0,1
.org 0x3A6C
    BGT +4 ; game.c:1967      BGT +4
.org 0x3A6E
    LDI16 RP0,0x0000 ; game.c:1968      LDI16 RP0,0
.org 0x3A72
    OR R0,R1 ; game.c:1969      OR R0,R1
.org 0x3A74
    LDI16 RP0,0x0000 ; game.c:1970      LDI16 RP0,0
.org 0x3A78
    BEQ +2 ; game.c:1971      BEQ +2
.org 0x3A7A
    INC16 RP0 ; game.c:1972      INC16 RP0
.org 0x3A7C
    JR +4 ; game.c:1973      JR L_185
.org 0x3A7E
    LDI16 RP0,0x0000 ; game.c:1975      LDI16 RP0,0
.org 0x3A82
    OR R0,R1 ; game.c:1977      OR R0,R1
.org 0x3A84
    BEQ +41 ; game.c:1978      BEQ L_182
.org 0x3A86
    LDXI16 RP0,[RP3+2] ; game.c:1980      LDXI16 RP0,[RP3+2]
.org 0x3A89
    PUSH16 RP0 ; game.c:1981      PUSH16 RP0
.org 0x3A8B
    LDXI16 RP0,[RP3+6] ; game.c:1982      LDXI16 RP0,[RP3+6]
.org 0x3A8E
    LDXI16 RP1,[RP3+10] ; game.c:1983      LDXI16 RP1,[RP3+10]
.org 0x3A91
    ADD16 RP0,RP1 ; game.c:1984      ADD16 RP0,RP1
.org 0x3A93
    MOV16 RP1,RP0 ; game.c:1985      MOV16 RP1,RP0
.org 0x3A95
    POP16 RP0 ; game.c:1986      POP16 RP0
.org 0x3A97
    CMP16 RP0,RP1 ; game.c:1987      CMP16 RP0,RP1
.org 0x3A99
    LDI16 RP0,0x0001 ; game.c:1988      LDI16 RP0,1
.org 0x3A9D
    BLT +4 ; game.c:1989      BLT +4
.org 0x3A9F
    LDI16 RP0,0x0000 ; game.c:1990      LDI16 RP0,0
.org 0x3AA3
    OR R0,R1 ; game.c:1991      OR R0,R1
.org 0x3AA5
    LDI16 RP0,0x0000 ; game.c:1992      LDI16 RP0,0
.org 0x3AA9
    BEQ +2 ; game.c:1993      BEQ +2
.org 0x3AAB
    INC16 RP0 ; game.c:1994      INC16 RP0
.org 0x3AAD
    JR +4 ; game.c:1995      JR L_183
.org 0x3AAF
    LDI16 RP0,0x0000 ; game.c:1997      LDI16 RP0,0
.org 0x3AB3
    OR R0,R1 ; game.c:1999      OR R0,R1
.org 0x3AB5
    BEQ +36 ; game.c:2000      BEQ L_180
.org 0x3AB7
    LDXI16 RP0,[RP3+2] ; game.c:2002      LDXI16 RP0,[RP3+2]
.org 0x3ABA
    LDI16 RP1,0x0008 ; game.c:2003      LDI16 RP1,0x0008
.org 0x3ABE
    ADD16 RP0,RP1 ; game.c:2004      ADD16 RP0,RP1
.org 0x3AC0
    LDXI16 RP1,[RP3+6] ; game.c:2005      LDXI16 RP1,[RP3+6]
.org 0x3AC3
    CMP16 RP0,RP1 ; game.c:2006      CMP16 RP0,RP1
.org 0x3AC5
    LDI16 RP0,0x0001 ; game.c:2007      LDI16 RP0,1
.org 0x3AC9
    BGT +4 ; game.c:2008      BGT +4
.org 0x3ACB
    LDI16 RP0,0x0000 ; game.c:2009      LDI16 RP0,0
.org 0x3ACF
    OR R0,R1 ; game.c:2010      OR R0,R1
.org 0x3AD1
    LDI16 RP0,0x0000 ; game.c:2011      LDI16 RP0,0
.org 0x3AD5
    BEQ +2 ; game.c:2012      BEQ +2
.org 0x3AD7
    INC16 RP0 ; game.c:2013      INC16 RP0
.org 0x3AD9
    JR +4 ; game.c:2014      JR L_181
.org 0x3ADB
    LDI16 RP0,0x0000 ; game.c:2016      LDI16 RP0,0
.org 0x3ADF
    LDI R1,0x00 ; game.c:2018      LDI R1,0
.org 0x3AE2
    JR +4 ; game.c:2019      JR L_177
.org 0x3AE4
    LDI16 RP0,0x0000 ; game.c:2021      LDI16 RP0,0
.org 0x3AE8
    LDI16 RP1,0x000C ; game.c:2023      LDI16 RP1,12
.org 0x3AEC
    ADD16 RP3,RP1 ; game.c:2024      ADD16 RP3,RP1
.org 0x3AEE
    RET ; game.c:2025      RET
.org 0x3AEF
    LDI16 RP1,0x0008 ; game.c:2029      LDI16 RP1,8
.org 0x3AF3
    SUB16 RP3,RP1 ; game.c:2030      SUB16 RP3,RP1
.org 0x3AF5
    LDI16 RP1,0xA000 ; game.c:2031      LDI16 RP1,0xA000
.org 0x3AF9
    CMP16 RP3,RP1 ; game.c:2032      CMP16 RP3,RP1
.org 0x3AFB
    BHS +3 ; game.c:2033      BHS +3
.org 0x3AFD
    JMP 0x4432 ; game.c:2034      JMP __frame_fault
.org 0x3B00
    LDI16 RP0,0x0000 ; game.c:2038      LDI16 RP0,0x0000
.org 0x3B04
    LDI R1,0x00 ; game.c:2039      LDI R1,0
.org 0x3B07
    STXI [RP3+1],R0 ; game.c:2040      STXI [RP3+1],R0
.org 0x3B0A
    LD R0,[0x814B] ; game.c:2045      LD R0,[c_666972655F6364]
.org 0x3B0E
    LDI R1,0x00 ; game.c:2046      LDI R1,0
.org 0x3B11
    OR R0,R1 ; game.c:2047      OR R0,R1
.org 0x3B13
    BEQ +7 ; game.c:2048      BEQ L_193
.org 0x3B15
    LDI16 RP0,0x0000 ; game.c:2050      LDI16 RP0,0
.org 0x3B19
    JMP 0x3D62 ; game.c:2051      JMP L_186
.org 0x3B1C
    LD R0,[0x8152] ; game.c:2054      LD R0,[c_776561706F6E]
.org 0x3B20
    LDI R1,0x00 ; game.c:2055      LDI R1,0
.org 0x3B23
    INC16 RP0 ; game.c:2056      INC16 RP0
.org 0x3B25
    LDI R1,0x00 ; game.c:2057      LDI R1,0
.org 0x3B28
    STXI [RP3+2],R0 ; game.c:2058      STXI [RP3+2],R0
.org 0x3B2B
    LDI16 RP0,0x0000 ; game.c:2060      LDI16 RP0,0x0000
.org 0x3B2F
    LDI R1,0x00 ; game.c:2061      LDI R1,0
.org 0x3B32
    STXI [RP3+0],R0 ; game.c:2062      STXI [RP3+0],R0
.org 0x3B35
    LDXI R0,[RP3+0] ; game.c:2064      LDXI R0,[RP3+0]
.org 0x3B38
    LDI R1,0x00 ; game.c:2065      LDI R1,0
.org 0x3B3B
    LDI16 RP1,0x000C ; game.c:2066      LDI16 RP1,0x000C
.org 0x3B3F
    CMP16 RP0,RP1 ; game.c:2067      CMP16 RP0,RP1
.org 0x3B41
    BGE +90 ; game.c:2068      BGE L_198
.org 0x3B43
    LDI16 RP0,0x80CC ; game.c:2070      LDI16 RP0,c_73686F7473
.org 0x3B47
    LDXI R2,[RP3+0] ; game.c:2071      LDXI R2,[RP3+0]
.org 0x3B4A
    LDI R3,0x00 ; game.c:2072      LDI R3,0
.org 0x3B4D
    PUSH16 RP0 ; game.c:2073      PUSH16 RP0
.org 0x3B4F
    MOV16 RP0,RP1 ; game.c:2074      MOV16 RP0,RP1
.org 0x3B51
    LDI16 RP1,0x0006 ; game.c:2075      LDI16 RP1,6
.org 0x3B55
    CALL 0x4435 ; game.c:2076      CALL __mul
.org 0x3B58
    MOV16 RP1,RP0 ; game.c:2077      MOV16 RP1,RP0
.org 0x3B5A
    POP16 RP0 ; game.c:2078      POP16 RP0
.org 0x3B5C
    ADD16 RP0,RP1 ; game.c:2079      ADD16 RP0,RP1
.org 0x3B5E
    LDI16 RP1,0x0004 ; game.c:2080      LDI16 RP1,4
.org 0x3B62
    ADD16 RP0,RP1 ; game.c:2081      ADD16 RP0,RP1
.org 0x3B64
    LDX R0,[RP0] ; game.c:2082      LDX R0,[RP0]
.org 0x3B66
    LDI R1,0x00 ; game.c:2083      LDI R1,0
.org 0x3B69
    OR R0,R1 ; game.c:2084      OR R0,R1
.org 0x3B6B
    LDI16 RP0,0x0000 ; game.c:2085      LDI16 RP0,0
.org 0x3B6F
    BNE +2 ; game.c:2086      BNE +2
.org 0x3B71
    INC16 RP0 ; game.c:2087      INC16 RP0
.org 0x3B73
    OR R0,R1 ; game.c:2088      OR R0,R1
.org 0x3B75
    BEQ +18 ; game.c:2089      BEQ L_199
.org 0x3B77
    LDXI R0,[RP3+1] ; game.c:2091      LDXI R0,[RP3+1]
.org 0x3B7A
    LDI R1,0x00 ; game.c:2092      LDI R1,0
.org 0x3B7D
    MOV16 RP2,RP0 ; game.c:2093      MOV16 RP2,RP0
.org 0x3B7F
    INC16 RP0 ; game.c:2094      INC16 RP0
.org 0x3B81
    LDI R1,0x00 ; game.c:2095      LDI R1,0
.org 0x3B84
    STXI [RP3+1],R0 ; game.c:2096      STXI [RP3+1],R0
.org 0x3B87
    MOV16 RP0,RP2 ; game.c:2097      MOV16 RP0,RP2
.org 0x3B89
    LDXI R0,[RP3+0] ; game.c:2100      LDXI R0,[RP3+0]
.org 0x3B8C
    LDI R1,0x00 ; game.c:2101      LDI R1,0
.org 0x3B8F
    MOV16 RP2,RP0 ; game.c:2102      MOV16 RP2,RP0
.org 0x3B91
    INC16 RP0 ; game.c:2103      INC16 RP0
.org 0x3B93
    LDI R1,0x00 ; game.c:2104      LDI R1,0
.org 0x3B96
    STXI [RP3+0],R0 ; game.c:2105      STXI [RP3+0],R0
.org 0x3B99
    MOV16 RP0,RP2 ; game.c:2106      MOV16 RP0,RP2
.org 0x3B9B
    JR -104 ; game.c:2107      JR L_196
.org 0x3B9D
    LDXI R0,[RP3+1] ; game.c:2111      LDXI R0,[RP3+1]
.org 0x3BA0
    LDI R1,0x00 ; game.c:2112      LDI R1,0
.org 0x3BA3
    LDXI R2,[RP3+2] ; game.c:2113      LDXI R2,[RP3+2]
.org 0x3BA6
    LDI R3,0x00 ; game.c:2114      LDI R3,0
.org 0x3BA9
    CMP16 RP0,RP1 ; game.c:2115      CMP16 RP0,RP1
.org 0x3BAB
    BGE +7 ; game.c:2116      BGE L_201
.org 0x3BAD
    LDI16 RP0,0x0000 ; game.c:2118      LDI16 RP0,0
.org 0x3BB1
    JMP 0x3D62 ; game.c:2119      JMP L_186
.org 0x3BB4
    LDI16 RP0,0x0000 ; game.c:2122      LDI16 RP0,0x0000
.org 0x3BB8
    LDI R1,0x00 ; game.c:2123      LDI R1,0
.org 0x3BBB
    STXI [RP3+1],R0 ; game.c:2124      STXI [RP3+1],R0
.org 0x3BBE
    LDI16 RP0,0x0000 ; game.c:2126      LDI16 RP0,0x0000
.org 0x3BC2
    LDI R1,0x00 ; game.c:2127      LDI R1,0
.org 0x3BC5
    STXI [RP3+0],R0 ; game.c:2128      STXI [RP3+0],R0
.org 0x3BC8
    LDXI R0,[RP3+0] ; game.c:2130      LDXI R0,[RP3+0]
.org 0x3BCB
    LDI R1,0x00 ; game.c:2131      LDI R1,0
.org 0x3BCE
    LDI16 RP1,0x000C ; game.c:2132      LDI16 RP1,0x000C
.org 0x3BD2
    CMP16 RP0,RP1 ; game.c:2133      CMP16 RP0,RP1
.org 0x3BD4
    BGE +36 ; game.c:2134      BGE L_207
.org 0x3BD6
    LDXI R0,[RP3+1] ; game.c:2136      LDXI R0,[RP3+1]
.org 0x3BD9
    LDI R1,0x00 ; game.c:2137      LDI R1,0
.org 0x3BDC
    LDXI R2,[RP3+2] ; game.c:2138      LDXI R2,[RP3+2]
.org 0x3BDF
    LDI R3,0x00 ; game.c:2139      LDI R3,0
.org 0x3BE2
    CMP16 RP0,RP1 ; game.c:2140      CMP16 RP0,RP1
.org 0x3BE4
    LDI16 RP0,0x0001 ; game.c:2141      LDI16 RP0,1
.org 0x3BE8
    BLT +4 ; game.c:2142      BLT +4
.org 0x3BEA
    LDI16 RP0,0x0000 ; game.c:2143      LDI16 RP0,0
.org 0x3BEE
    OR R0,R1 ; game.c:2144      OR R0,R1
.org 0x3BF0
    LDI16 RP0,0x0000 ; game.c:2145      LDI16 RP0,0
.org 0x3BF4
    BEQ +2 ; game.c:2146      BEQ +2
.org 0x3BF6
    INC16 RP0 ; game.c:2147      INC16 RP0
.org 0x3BF8
    JR +4 ; game.c:2148      JR L_208
.org 0x3BFA
    LDI16 RP0,0x0000 ; game.c:2150      LDI16 RP0,0
.org 0x3BFE
    OR R0,R1 ; game.c:2152      OR R0,R1
.org 0x3C00
    BNE +3 ; game.c:2153      BNE +3
.org 0x3C02
    JMP 0x3D34 ; game.c:2154      JMP L_206
.org 0x3C05
    LDI16 RP0,0x80CC ; game.c:2155      LDI16 RP0,c_73686F7473
.org 0x3C09
    LDXI R2,[RP3+0] ; game.c:2156      LDXI R2,[RP3+0]
.org 0x3C0C
    LDI R3,0x00 ; game.c:2157      LDI R3,0
.org 0x3C0F
    PUSH16 RP0 ; game.c:2158      PUSH16 RP0
.org 0x3C11
    MOV16 RP0,RP1 ; game.c:2159      MOV16 RP0,RP1
.org 0x3C13
    LDI16 RP1,0x0006 ; game.c:2160      LDI16 RP1,6
.org 0x3C17
    CALL 0x4435 ; game.c:2161      CALL __mul
.org 0x3C1A
    MOV16 RP1,RP0 ; game.c:2162      MOV16 RP1,RP0
.org 0x3C1C
    POP16 RP0 ; game.c:2163      POP16 RP0
.org 0x3C1E
    ADD16 RP0,RP1 ; game.c:2164      ADD16 RP0,RP1
.org 0x3C20
    LDI16 RP1,0x0004 ; game.c:2165      LDI16 RP1,4
.org 0x3C24
    ADD16 RP0,RP1 ; game.c:2166      ADD16 RP0,RP1
.org 0x3C26
    LDX R0,[RP0] ; game.c:2167      LDX R0,[RP0]
.org 0x3C28
    LDI R1,0x00 ; game.c:2168      LDI R1,0
.org 0x3C2B
    OR R0,R1 ; game.c:2169      OR R0,R1
.org 0x3C2D
    LDI16 RP0,0x0000 ; game.c:2170      LDI16 RP0,0
.org 0x3C31
    BNE +2 ; game.c:2171      BNE +2
.org 0x3C33
    INC16 RP0 ; game.c:2172      INC16 RP0
.org 0x3C35
    OR R0,R1 ; game.c:2173      OR R0,R1
.org 0x3C37
    BNE +3 ; game.c:2174      BNE +3
.org 0x3C39
    JMP 0x3D1F ; game.c:2175      JMP L_209
.org 0x3C3C
    LDI16 RP0,0x0005 ; game.c:2177      LDI16 RP0,0x0005
.org 0x3C40
    STXI16 [RP3+3],RP0 ; game.c:2178      STXI16 [RP3+3],RP0
.org 0x3C43
    LD R0,[0x8152] ; game.c:2180      LD R0,[c_776561706F6E]
.org 0x3C47
    LDI R1,0x00 ; game.c:2181      LDI R1,0
.org 0x3C4A
    LDI16 RP1,0x0001 ; game.c:2182      LDI16 RP1,0x0001
.org 0x3C4E
    CMP16 RP0,RP1 ; game.c:2183      CMP16 RP0,RP1
.org 0x3C50
    BNE +23 ; game.c:2184      BNE L_212
.org 0x3C52
    LDXI R0,[RP3+1] ; game.c:2186      LDXI R0,[RP3+1]
.org 0x3C55
    LDI R1,0x00 ; game.c:2187      LDI R1,0
.org 0x3C58
    OR R0,R1 ; game.c:2188      OR R0,R1
.org 0x3C5A
    BEQ +6 ; game.c:2189      BEQ L_214
.org 0x3C5C
    LDI16 RP0,0x000A ; game.c:2191      LDI16 RP0,0x000A
.org 0x3C60
    JR +4 ; game.c:2192      JR L_215
.org 0x3C62
    LDI16 RP0,0x0000 ; game.c:2194      LDI16 RP0,0x0000
.org 0x3C66
    STXI16 [RP3+3],RP0 ; game.c:2196      STXI16 [RP3+3],RP0
.org 0x3C69
    LD R0,[0x8152] ; game.c:2199      LD R0,[c_776561706F6E]
.org 0x3C6D
    LDI R1,0x00 ; game.c:2200      LDI R1,0
.org 0x3C70
    LDI16 RP1,0x0002 ; game.c:2201      LDI16 RP1,0x0002
.org 0x3C74
    CMP16 RP0,RP1 ; game.c:2202      CMP16 RP0,RP1
.org 0x3C76
    BNE +18 ; game.c:2203      BNE L_216
.org 0x3C78
    LDXI R0,[RP3+1] ; game.c:2205      LDXI R0,[RP3+1]
.org 0x3C7B
    LDI R1,0x00 ; game.c:2206      LDI R1,0
.org 0x3C7E
    LDI16 RP1,0x0006 ; game.c:2207      LDI16 RP1,0x0006
.org 0x3C82
    CALL 0x4435 ; game.c:2208      CALL __mul
.org 0x3C85
    DEC16 RP0 ; game.c:2209      DEC16 RP0
.org 0x3C87
    STXI16 [RP3+3],RP0 ; game.c:2210      STXI16 [RP3+3],RP0
.org 0x3C8A
    LDI16 RP0,0x80CC ; game.c:2213      LDI16 RP0,c_73686F7473
.org 0x3C8E
    LDXI R2,[RP3+0] ; game.c:2214      LDXI R2,[RP3+0]
.org 0x3C91
    LDI R3,0x00 ; game.c:2215      LDI R3,0
.org 0x3C94
    PUSH16 RP0 ; game.c:2216      PUSH16 RP0
.org 0x3C96
    MOV16 RP0,RP1 ; game.c:2217      MOV16 RP0,RP1
.org 0x3C98
    LDI16 RP1,0x0006 ; game.c:2218      LDI16 RP1,6
.org 0x3C9C
    CALL 0x4435 ; game.c:2219      CALL __mul
.org 0x3C9F
    MOV16 RP1,RP0 ; game.c:2220      MOV16 RP1,RP0
.org 0x3CA1
    POP16 RP0 ; game.c:2221      POP16 RP0
.org 0x3CA3
    ADD16 RP0,RP1 ; game.c:2222      ADD16 RP0,RP1
.org 0x3CA5
    LDI16 RP1,0x0004 ; game.c:2223      LDI16 RP1,4
.org 0x3CA9
    ADD16 RP0,RP1 ; game.c:2224      ADD16 RP0,RP1
.org 0x3CAB
    PUSH16 RP0 ; game.c:2225      PUSH16 RP0
.org 0x3CAD
    LDI16 RP0,0x0001 ; game.c:2226      LDI16 RP0,0x0001
.org 0x3CB1
    LDI R1,0x00 ; game.c:2227      LDI R1,0
.org 0x3CB4
    POP16 RP1 ; game.c:2228      POP16 RP1
.org 0x3CB6
    STX [RP1],R0 ; game.c:2229      STX [RP1],R0
.org 0x3CB8
    LDI16 RP0,0x80CC ; game.c:2230      LDI16 RP0,c_73686F7473
.org 0x3CBC
    LDXI R2,[RP3+0] ; game.c:2231      LDXI R2,[RP3+0]
.org 0x3CBF
    LDI R3,0x00 ; game.c:2232      LDI R3,0
.org 0x3CC2
    PUSH16 RP0 ; game.c:2233      PUSH16 RP0
.org 0x3CC4
    MOV16 RP0,RP1 ; game.c:2234      MOV16 RP0,RP1
.org 0x3CC6
    LDI16 RP1,0x0006 ; game.c:2235      LDI16 RP1,6
.org 0x3CCA
    CALL 0x4435 ; game.c:2236      CALL __mul
.org 0x3CCD
    MOV16 RP1,RP0 ; game.c:2237      MOV16 RP1,RP0
.org 0x3CCF
    POP16 RP0 ; game.c:2238      POP16 RP0
.org 0x3CD1
    ADD16 RP0,RP1 ; game.c:2239      ADD16 RP0,RP1
.org 0x3CD3
    PUSH16 RP0 ; game.c:2240      PUSH16 RP0
.org 0x3CD5
    LD16 RP0,[0x8144] ; game.c:2241      LD16 RP0,[c_706C617965725F78]
.org 0x3CD9
    LDXI16 RP1,[RP3+3] ; game.c:2242      LDXI16 RP1,[RP3+3]
.org 0x3CDC
    ADD16 RP0,RP1 ; game.c:2243      ADD16 RP0,RP1
.org 0x3CDE
    POP16 RP1 ; game.c:2244      POP16 RP1
.org 0x3CE0
    STX16 [RP1],RP0 ; game.c:2245      STX16 [RP1],RP0
.org 0x3CE2
    LDI16 RP0,0x80CC ; game.c:2246      LDI16 RP0,c_73686F7473
.org 0x3CE6
    LDXI R2,[RP3+0] ; game.c:2247      LDXI R2,[RP3+0]
.org 0x3CE9
    LDI R3,0x00 ; game.c:2248      LDI R3,0
.org 0x3CEC
    PUSH16 RP0 ; game.c:2249      PUSH16 RP0
.org 0x3CEE
    MOV16 RP0,RP1 ; game.c:2250      MOV16 RP0,RP1
.org 0x3CF0
    LDI16 RP1,0x0006 ; game.c:2251      LDI16 RP1,6
.org 0x3CF4
    CALL 0x4435 ; game.c:2252      CALL __mul
.org 0x3CF7
    MOV16 RP1,RP0 ; game.c:2253      MOV16 RP1,RP0
.org 0x3CF9
    POP16 RP0 ; game.c:2254      POP16 RP0
.org 0x3CFB
    ADD16 RP0,RP1 ; game.c:2255      ADD16 RP0,RP1
.org 0x3CFD
    LDI16 RP1,0x0002 ; game.c:2256      LDI16 RP1,2
.org 0x3D01
    ADD16 RP0,RP1 ; game.c:2257      ADD16 RP0,RP1
.org 0x3D03
    PUSH16 RP0 ; game.c:2258      PUSH16 RP0
.org 0x3D05
    LDI16 RP0,0x00C9 ; game.c:2259      LDI16 RP0,0x00C9
.org 0x3D09
    POP16 RP1 ; game.c:2260      POP16 RP1
.org 0x3D0B
    STX16 [RP1],RP0 ; game.c:2261      STX16 [RP1],RP0
.org 0x3D0D
    LDXI R0,[RP3+1] ; game.c:2262      LDXI R0,[RP3+1]
.org 0x3D10
    LDI R1,0x00 ; game.c:2263      LDI R1,0
.org 0x3D13
    MOV16 RP2,RP0 ; game.c:2264      MOV16 RP2,RP0
.org 0x3D15
    INC16 RP0 ; game.c:2265      INC16 RP0
.org 0x3D17
    LDI R1,0x00 ; game.c:2266      LDI R1,0
.org 0x3D1A
    STXI [RP3+1],R0 ; game.c:2267      STXI [RP3+1],R0
.org 0x3D1D
    MOV16 RP0,RP2 ; game.c:2268      MOV16 RP0,RP2
.org 0x3D1F
    LDXI R0,[RP3+0] ; game.c:2273      LDXI R0,[RP3+0]
.org 0x3D22
    LDI R1,0x00 ; game.c:2274      LDI R1,0
.org 0x3D25
    MOV16 RP2,RP0 ; game.c:2275      MOV16 RP2,RP0
.org 0x3D27
    INC16 RP0 ; game.c:2276      INC16 RP0
.org 0x3D29
    LDI R1,0x00 ; game.c:2277      LDI R1,0
.org 0x3D2C
    STXI [RP3+0],R0 ; game.c:2278      STXI [RP3+0],R0
.org 0x3D2F
    MOV16 RP0,RP2 ; game.c:2279      MOV16 RP0,RP2
.org 0x3D31
    JMP 0x3BC8 ; game.c:2280      JMP L_204
.org 0x3D34
    LD R0,[0x8153] ; game.c:2284      LD R0,[c_7261706964]
.org 0x3D38
    LDI R1,0x00 ; game.c:2285      LDI R1,0
.org 0x3D3B
    OR R0,R1 ; game.c:2286      OR R0,R1
.org 0x3D3D
    BEQ +6 ; game.c:2287      BEQ L_218
.org 0x3D3F
    LDI16 RP0,0x0005 ; game.c:2289      LDI16 RP0,0x0005
.org 0x3D43
    JR +4 ; game.c:2290      JR L_219
.org 0x3D45
    LDI16 RP0,0x000A ; game.c:2292      LDI16 RP0,0x000A
.org 0x3D49
    LDI R1,0x00 ; game.c:2294      LDI R1,0
.org 0x3D4C
    ST [0x814B],R0 ; game.c:2295      ST [c_666972655F6364+0],R0
.org 0x3D50
    LDI16 RP0,0x0001 ; game.c:2296      LDI16 RP0,0x0001
.org 0x3D54
    LDI R1,0x00 ; game.c:2297      LDI R1,0
.org 0x3D57
    PUSH16 RP0 ; game.c:2298      PUSH16 RP0
.org 0x3D59
    CALL 0x116C ; game.c:2299      CALL c_6D757369635F736678
.org 0x3D5C
    ADJSP +2 ; game.c:2300      ADJSP +2
.org 0x3D5E
    LDI16 RP0,0x0000 ; game.c:2302      LDI16 RP0,0
.org 0x3D62
    LDI16 RP1,0x0008 ; game.c:2304      LDI16 RP1,8
.org 0x3D66
    ADD16 RP3,RP1 ; game.c:2305      ADD16 RP3,RP1
.org 0x3D68
    RET ; game.c:2306      RET
.org 0x3D69
    LDI16 RP1,0x0008 ; game.c:2310      LDI16 RP1,8
.org 0x3D6D
    SUB16 RP3,RP1 ; game.c:2311      SUB16 RP3,RP1
.org 0x3D6F
    LDI16 RP1,0xA000 ; game.c:2312      LDI16 RP1,0xA000
.org 0x3D73
    CMP16 RP3,RP1 ; game.c:2313      CMP16 RP3,RP1
.org 0x3D75
    BHS +3 ; game.c:2314      BHS +3
.org 0x3D77
    JMP 0x4432 ; game.c:2315      JMP __frame_fault
.org 0x3D7A
    LDS16 RP0,[SP+4] ; game.c:2316      LDS16 RP0,[SP+4]
.org 0x3D7D
    STXI16 [RP3+0],RP0 ; game.c:2317      STXI16 [RP3+0],RP0
.org 0x3D80
    LDS16 RP0,[SP+2] ; game.c:2318      LDS16 RP0,[SP+2]
.org 0x3D83
    STXI16 [RP3+2],RP0 ; game.c:2319      STXI16 [RP3+2],RP0
.org 0x3D86
    CALL 0x3993 ; game.c:2324      CALL c_72616E643136
.org 0x3D89
    ANDI R0,0x07 ; game.c:2325      ANDI R0,7
.org 0x3D8C
    LDI R1,0x00 ; game.c:2326      LDI R1,0
.org 0x3D8F
    OR R0,R1 ; game.c:2327      OR R0,R1
.org 0x3D91
    BEQ +7 ; game.c:2328      BEQ L_225
.org 0x3D93
    LDI16 RP0,0x0000 ; game.c:2330      LDI16 RP0,0
.org 0x3D97
    JMP 0x3ED5 ; game.c:2331      JMP L_220
.org 0x3D9A
    LDI16 RP0,0x0002 ; game.c:2334      LDI16 RP0,0x0002
.org 0x3D9E
    PUSH16 RP0 ; game.c:2335      PUSH16 RP0
.org 0x3DA0
    CALL 0x3993 ; game.c:2336      CALL c_72616E643136
.org 0x3DA3
    LDI16 RP1,0x0005 ; game.c:2337      LDI16 RP1,0x0005
.org 0x3DA7
    CALL 0x446F ; game.c:2338      CALL __udiv
.org 0x3DAA
    MOV16 RP0,RP2 ; game.c:2339      MOV16 RP0,RP2
.org 0x3DAC
    MOV16 RP1,RP0 ; game.c:2340      MOV16 RP1,RP0
.org 0x3DAE
    POP16 RP0 ; game.c:2341      POP16 RP0
.org 0x3DB0
    ADD16 RP0,RP1 ; game.c:2342      ADD16 RP0,RP1
.org 0x3DB2
    LDI R1,0x00 ; game.c:2343      LDI R1,0
.org 0x3DB5
    STXI [RP3+5],R0 ; game.c:2344      STXI [RP3+5],R0
.org 0x3DB8
    LDI16 RP0,0x0000 ; game.c:2346      LDI16 RP0,0x0000
.org 0x3DBC
    LDI R1,0x00 ; game.c:2347      LDI R1,0
.org 0x3DBF
    STXI [RP3+4],R0 ; game.c:2348      STXI [RP3+4],R0
.org 0x3DC2
    LDXI R0,[RP3+4] ; game.c:2350      LDXI R0,[RP3+4]
.org 0x3DC5
    LDI R1,0x00 ; game.c:2351      LDI R1,0
.org 0x3DC8
    LDI16 RP1,0x0008 ; game.c:2352      LDI16 RP1,0x0008
.org 0x3DCC
    CMP16 RP0,RP1 ; game.c:2353      CMP16 RP0,RP1
.org 0x3DCE
    BLT +3 ; game.c:2354      BLT +3
.org 0x3DD0
    JMP 0x3ED1 ; game.c:2355      JMP L_230
.org 0x3DD3
    LDI16 RP0,0x8114 ; game.c:2356      LDI16 RP0,c_64726F7073
.org 0x3DD7
    LDXI R2,[RP3+4] ; game.c:2357      LDXI R2,[RP3+4]
.org 0x3DDA
    LDI R3,0x00 ; game.c:2358      LDI R3,0
.org 0x3DDD
    PUSH16 RP0 ; game.c:2359      PUSH16 RP0
.org 0x3DDF
    MOV16 RP0,RP1 ; game.c:2360      MOV16 RP0,RP1
.org 0x3DE1
    LDI16 RP1,0x0006 ; game.c:2361      LDI16 RP1,6
.org 0x3DE5
    CALL 0x4435 ; game.c:2362      CALL __mul
.org 0x3DE8
    MOV16 RP1,RP0 ; game.c:2363      MOV16 RP1,RP0
.org 0x3DEA
    POP16 RP0 ; game.c:2364      POP16 RP0
.org 0x3DEC
    ADD16 RP0,RP1 ; game.c:2365      ADD16 RP0,RP1
.org 0x3DEE
    LDI16 RP1,0x0004 ; game.c:2366      LDI16 RP1,4
.org 0x3DF2
    ADD16 RP0,RP1 ; game.c:2367      ADD16 RP0,RP1
.org 0x3DF4
    LDX R0,[RP0] ; game.c:2368      LDX R0,[RP0]
.org 0x3DF6
    LDI R1,0x00 ; game.c:2369      LDI R1,0
.org 0x3DF9
    OR R0,R1 ; game.c:2370      OR R0,R1
.org 0x3DFB
    LDI16 RP0,0x0000 ; game.c:2371      LDI16 RP0,0
.org 0x3DFF
    BNE +2 ; game.c:2372      BNE +2
.org 0x3E01
    INC16 RP0 ; game.c:2373      INC16 RP0
.org 0x3E03
    OR R0,R1 ; game.c:2374      OR R0,R1
.org 0x3E05
    BNE +3 ; game.c:2375      BNE +3
.org 0x3E07
    JMP 0x3EBC ; game.c:2376      JMP L_231
.org 0x3E0A
    LDI16 RP0,0x8114 ; game.c:2378      LDI16 RP0,c_64726F7073
.org 0x3E0E
    LDXI R2,[RP3+4] ; game.c:2379      LDXI R2,[RP3+4]
.org 0x3E11
    LDI R3,0x00 ; game.c:2380      LDI R3,0
.org 0x3E14
    PUSH16 RP0 ; game.c:2381      PUSH16 RP0
.org 0x3E16
    MOV16 RP0,RP1 ; game.c:2382      MOV16 RP0,RP1
.org 0x3E18
    LDI16 RP1,0x0006 ; game.c:2383      LDI16 RP1,6
.org 0x3E1C
    CALL 0x4435 ; game.c:2384      CALL __mul
.org 0x3E1F
    MOV16 RP1,RP0 ; game.c:2385      MOV16 RP1,RP0
.org 0x3E21
    POP16 RP0 ; game.c:2386      POP16 RP0
.org 0x3E23
    ADD16 RP0,RP1 ; game.c:2387      ADD16 RP0,RP1
.org 0x3E25
    LDI16 RP1,0x0004 ; game.c:2388      LDI16 RP1,4
.org 0x3E29
    ADD16 RP0,RP1 ; game.c:2389      ADD16 RP0,RP1
.org 0x3E2B
    PUSH16 RP0 ; game.c:2390      PUSH16 RP0
.org 0x3E2D
    LDI16 RP0,0x0001 ; game.c:2391      LDI16 RP0,0x0001
.org 0x3E31
    LDI R1,0x00 ; game.c:2392      LDI R1,0
.org 0x3E34
    POP16 RP1 ; game.c:2393      POP16 RP1
.org 0x3E36
    STX [RP1],R0 ; game.c:2394      STX [RP1],R0
.org 0x3E38
    LDI16 RP0,0x8114 ; game.c:2395      LDI16 RP0,c_64726F7073
.org 0x3E3C
    LDXI R2,[RP3+4] ; game.c:2396      LDXI R2,[RP3+4]
.org 0x3E3F
    LDI R3,0x00 ; game.c:2397      LDI R3,0
.org 0x3E42
    PUSH16 RP0 ; game.c:2398      PUSH16 RP0
.org 0x3E44
    MOV16 RP0,RP1 ; game.c:2399      MOV16 RP0,RP1
.org 0x3E46
    LDI16 RP1,0x0006 ; game.c:2400      LDI16 RP1,6
.org 0x3E4A
    CALL 0x4435 ; game.c:2401      CALL __mul
.org 0x3E4D
    MOV16 RP1,RP0 ; game.c:2402      MOV16 RP1,RP0
.org 0x3E4F
    POP16 RP0 ; game.c:2403      POP16 RP0
.org 0x3E51
    ADD16 RP0,RP1 ; game.c:2404      ADD16 RP0,RP1
.org 0x3E53
    PUSH16 RP0 ; game.c:2405      PUSH16 RP0
.org 0x3E55
    LDXI16 RP0,[RP3+0] ; game.c:2406      LDXI16 RP0,[RP3+0]
.org 0x3E58
    POP16 RP1 ; game.c:2407      POP16 RP1
.org 0x3E5A
    STX16 [RP1],RP0 ; game.c:2408      STX16 [RP1],RP0
.org 0x3E5C
    LDI16 RP0,0x8114 ; game.c:2409      LDI16 RP0,c_64726F7073
.org 0x3E60
    LDXI R2,[RP3+4] ; game.c:2410      LDXI R2,[RP3+4]
.org 0x3E63
    LDI R3,0x00 ; game.c:2411      LDI R3,0
.org 0x3E66
    PUSH16 RP0 ; game.c:2412      PUSH16 RP0
.org 0x3E68
    MOV16 RP0,RP1 ; game.c:2413      MOV16 RP0,RP1
.org 0x3E6A
    LDI16 RP1,0x0006 ; game.c:2414      LDI16 RP1,6
.org 0x3E6E
    CALL 0x4435 ; game.c:2415      CALL __mul
.org 0x3E71
    MOV16 RP1,RP0 ; game.c:2416      MOV16 RP1,RP0
.org 0x3E73
    POP16 RP0 ; game.c:2417      POP16 RP0
.org 0x3E75
    ADD16 RP0,RP1 ; game.c:2418      ADD16 RP0,RP1
.org 0x3E77
    LDI16 RP1,0x0002 ; game.c:2419      LDI16 RP1,2
.org 0x3E7B
    ADD16 RP0,RP1 ; game.c:2420      ADD16 RP0,RP1
.org 0x3E7D
    PUSH16 RP0 ; game.c:2421      PUSH16 RP0
.org 0x3E7F
    LDXI16 RP0,[RP3+2] ; game.c:2422      LDXI16 RP0,[RP3+2]
.org 0x3E82
    POP16 RP1 ; game.c:2423      POP16 RP1
.org 0x3E84
    STX16 [RP1],RP0 ; game.c:2424      STX16 [RP1],RP0
.org 0x3E86
    LDI16 RP0,0x8114 ; game.c:2425      LDI16 RP0,c_64726F7073
.org 0x3E8A
    LDXI R2,[RP3+4] ; game.c:2426      LDXI R2,[RP3+4]
.org 0x3E8D
    LDI R3,0x00 ; game.c:2427      LDI R3,0
.org 0x3E90
    PUSH16 RP0 ; game.c:2428      PUSH16 RP0
.org 0x3E92
    MOV16 RP0,RP1 ; game.c:2429      MOV16 RP0,RP1
.org 0x3E94
    LDI16 RP1,0x0006 ; game.c:2430      LDI16 RP1,6
.org 0x3E98
    CALL 0x4435 ; game.c:2431      CALL __mul
.org 0x3E9B
    MOV16 RP1,RP0 ; game.c:2432      MOV16 RP1,RP0
.org 0x3E9D
    POP16 RP0 ; game.c:2433      POP16 RP0
.org 0x3E9F
    ADD16 RP0,RP1 ; game.c:2434      ADD16 RP0,RP1
.org 0x3EA1
    LDI16 RP1,0x0005 ; game.c:2435      LDI16 RP1,5
.org 0x3EA5
    ADD16 RP0,RP1 ; game.c:2436      ADD16 RP0,RP1
.org 0x3EA7
    PUSH16 RP0 ; game.c:2437      PUSH16 RP0
.org 0x3EA9
    LDXI R0,[RP3+5] ; game.c:2438      LDXI R0,[RP3+5]
.org 0x3EAC
    LDI R1,0x00 ; game.c:2439      LDI R1,0
.org 0x3EAF
    LDI R1,0x00 ; game.c:2440      LDI R1,0
.org 0x3EB2
    POP16 RP1 ; game.c:2441      POP16 RP1
.org 0x3EB4
    STX [RP1],R0 ; game.c:2442      STX [RP1],R0
.org 0x3EB6
    LDI16 RP0,0x0000 ; game.c:2443      LDI16 RP0,0
.org 0x3EBA
    JR +25 ; game.c:2444      JR L_220
.org 0x3EBC
    LDXI R0,[RP3+4] ; game.c:2449      LDXI R0,[RP3+4]
.org 0x3EBF
    LDI R1,0x00 ; game.c:2450      LDI R1,0
.org 0x3EC2
    MOV16 RP2,RP0 ; game.c:2451      MOV16 RP2,RP0
.org 0x3EC4
    INC16 RP0 ; game.c:2452      INC16 RP0
.org 0x3EC6
    LDI R1,0x00 ; game.c:2453      LDI R1,0
.org 0x3EC9
    STXI [RP3+4],R0 ; game.c:2454      STXI [RP3+4],R0
.org 0x3ECC
    MOV16 RP0,RP2 ; game.c:2455      MOV16 RP0,RP2
.org 0x3ECE
    JMP 0x3DC2 ; game.c:2456      JMP L_228
.org 0x3ED1
    LDI16 RP0,0x0000 ; game.c:2460      LDI16 RP0,0
.org 0x3ED5
    LDI16 RP1,0x0008 ; game.c:2462      LDI16 RP1,8
.org 0x3ED9
    ADD16 RP3,RP1 ; game.c:2463      ADD16 RP3,RP1
.org 0x3EDB
    RET ; game.c:2464      RET
.org 0x3EDC
    LDI16 RP1,0x000C ; game.c:2468      LDI16 RP1,12
.org 0x3EE0
    SUB16 RP3,RP1 ; game.c:2469      SUB16 RP3,RP1
.org 0x3EE2
    LDI16 RP1,0xA000 ; game.c:2470      LDI16 RP1,0xA000
.org 0x3EE6
    CMP16 RP3,RP1 ; game.c:2471      CMP16 RP3,RP1
.org 0x3EE8
    BHS +3 ; game.c:2472      BHS +3
.org 0x3EEA
    JMP 0x4432 ; game.c:2473      JMP __frame_fault
.org 0x3EED
    LDS16 RP0,[SP+4] ; game.c:2474      LDS16 RP0,[SP+4]
.org 0x3EF0
    STXI [RP3+0],R0 ; game.c:2475      STXI [RP3+0],R0
.org 0x3EF3
    LDS16 RP0,[SP+2] ; game.c:2476      LDS16 RP0,[SP+2]
.org 0x3EF6
    STXI [RP3+1],R0 ; game.c:2477      STXI [RP3+1],R0
.org 0x3EF9
    LDI16 RP0,0x0001 ; game.c:2481      LDI16 RP0,0x0001
.org 0x3EFD
    LDI R1,0x00 ; game.c:2482      LDI R1,0
.org 0x3F00
    STXI [RP3+4],R0 ; game.c:2483      STXI [RP3+4],R0
.org 0x3F03
    LDXI R0,[RP3+1] ; game.c:2486      LDXI R0,[RP3+1]
.org 0x3F06
    LDI R1,0x00 ; game.c:2487      LDI R1,0
.org 0x3F09
    OR R0,R1 ; game.c:2488      OR R0,R1
.org 0x3F0B
    BEQ +80 ; game.c:2489      BEQ L_239
.org 0x3F0D
    LD R0,[0x8156] ; game.c:2491      LD R0,[c_636F6D626F]
.org 0x3F11
    LDI R1,0x00 ; game.c:2492      LDI R1,0
.org 0x3F14
    LDI16 RP1,0x000F ; game.c:2493      LDI16 RP1,0x000F
.org 0x3F18
    CMP16 RP0,RP1 ; game.c:2494      CMP16 RP0,RP1
.org 0x3F1A
    BGE +20 ; game.c:2495      BGE L_242
.org 0x3F1C
    LD R0,[0x8156] ; game.c:2497      LD R0,[c_636F6D626F]
.org 0x3F20
    LDI R1,0x00 ; game.c:2498      LDI R1,0
.org 0x3F23
    MOV16 RP2,RP0 ; game.c:2499      MOV16 RP2,RP0
.org 0x3F25
    INC16 RP0 ; game.c:2500      INC16 RP0
.org 0x3F27
    LDI R1,0x00 ; game.c:2501      LDI R1,0
.org 0x3F2A
    ST [0x8156],R0 ; game.c:2502      ST [c_636F6D626F+0],R0
.org 0x3F2E
    MOV16 RP0,RP2 ; game.c:2503      MOV16 RP0,RP2
.org 0x3F30
    LDI16 RP0,0x0064 ; game.c:2505      LDI16 RP0,0x0064
.org 0x3F34
    LDI R1,0x00 ; game.c:2506      LDI R1,0
.org 0x3F37
    ST [0x8157],R0 ; game.c:2507      ST [c_636F6D626F5F74696D65+0],R0
.org 0x3F3B
    LDI16 RP0,0x0001 ; game.c:2508      LDI16 RP0,0x0001
.org 0x3F3F
    PUSH16 RP0 ; game.c:2509      PUSH16 RP0
.org 0x3F41
    LD R0,[0x8156] ; game.c:2510      LD R0,[c_636F6D626F]
.org 0x3F45
    LDI R1,0x00 ; game.c:2511      LDI R1,0
.org 0x3F48
    DEC16 RP0 ; game.c:2512      DEC16 RP0
.org 0x3F4A
    LDI16 RP1,0x0003 ; game.c:2513      LDI16 RP1,0x0003
.org 0x3F4E
    CALL 0x444E ; game.c:2514      CALL __sdiv
.org 0x3F51
    MOV16 RP1,RP0 ; game.c:2515      MOV16 RP1,RP0
.org 0x3F53
    POP16 RP0 ; game.c:2516      POP16 RP0
.org 0x3F55
    ADD16 RP0,RP1 ; game.c:2517      ADD16 RP0,RP1
.org 0x3F57
    LDI R1,0x00 ; game.c:2518      LDI R1,0
.org 0x3F5A
    STXI [RP3+4],R0 ; game.c:2519      STXI [RP3+4],R0
.org 0x3F5D
    LDI16 RP0,0x000A ; game.c:2523      LDI16 RP0,0x000A
.org 0x3F61
    PUSH16 RP0 ; game.c:2524      PUSH16 RP0
.org 0x3F63
    LD R0,[0x8146] ; game.c:2525      LD R0,[c_6C6576656C]
.org 0x3F67
    LDI R1,0x00 ; game.c:2526      LDI R1,0
.org 0x3F6A
    SHL R0 ; game.c:2527      SHL R0
.org 0x3F6C
    RCL R1 ; game.c:2528      RCL R1
.org 0x3F6E
    MOV16 RP1,RP0 ; game.c:2529      MOV16 RP1,RP0
.org 0x3F70
    POP16 RP0 ; game.c:2530      POP16 RP0
.org 0x3F72
    ADD16 RP0,RP1 ; game.c:2531      ADD16 RP0,RP1
.org 0x3F74
    STXI16 [RP3+2],RP0 ; game.c:2532      STXI16 [RP3+2],RP0
.org 0x3F77
    LDI16 RP0,0x806C ; game.c:2534      LDI16 RP0,c_636869636B656E73
.org 0x3F7B
    LDXI R2,[RP3+0] ; game.c:2535      LDXI R2,[RP3+0]
.org 0x3F7E
    LDI R3,0x00 ; game.c:2536      LDI R3,0
.org 0x3F81
    ADD16 RP1,RP1 ; game.c:2537      ADD16 RP1,RP1
.org 0x3F83
    ADD16 RP1,RP1 ; game.c:2538      ADD16 RP1,RP1
.org 0x3F85
    ADD16 RP1,RP1 ; game.c:2539      ADD16 RP1,RP1
.org 0x3F87
    ADD16 RP0,RP1 ; game.c:2540      ADD16 RP0,RP1
.org 0x3F89
    LDI16 RP1,0x0006 ; game.c:2541      LDI16 RP1,6
.org 0x3F8D
    ADD16 RP0,RP1 ; game.c:2542      ADD16 RP0,RP1
.org 0x3F8F
    LDX R0,[RP0] ; game.c:2543      LDX R0,[RP0]
.org 0x3F91
    LDI R1,0x00 ; game.c:2544      LDI R1,0
.org 0x3F94
    LDI16 RP1,0x0004 ; game.c:2545      LDI16 RP1,0x0004
.org 0x3F98
    CMP16 RP0,RP1 ; game.c:2546      CMP16 RP0,RP1
.org 0x3F9A
    BNE +12 ; game.c:2547      BNE L_244
.org 0x3F9C
    LDXI16 RP0,[RP3+2] ; game.c:2549      LDXI16 RP0,[RP3+2]
.org 0x3F9F
    LDI16 RP1,0x0064 ; game.c:2550      LDI16 RP1,0x0064
.org 0x3FA3
    ADD16 RP0,RP1 ; game.c:2551      ADD16 RP0,RP1
.org 0x3FA5
    STXI16 [RP3+2],RP0 ; game.c:2552      STXI16 [RP3+2],RP0
.org 0x3FA8
    LDI16 RP0,0x806C ; game.c:2555      LDI16 RP0,c_636869636B656E73
.org 0x3FAC
    LDXI R2,[RP3+0] ; game.c:2556      LDXI R2,[RP3+0]
.org 0x3FAF
    LDI R3,0x00 ; game.c:2557      LDI R3,0
.org 0x3FB2
    ADD16 RP1,RP1 ; game.c:2558      ADD16 RP1,RP1
.org 0x3FB4
    ADD16 RP1,RP1 ; game.c:2559      ADD16 RP1,RP1
.org 0x3FB6
    ADD16 RP1,RP1 ; game.c:2560      ADD16 RP1,RP1
.org 0x3FB8
    ADD16 RP0,RP1 ; game.c:2561      ADD16 RP0,RP1
.org 0x3FBA
    LDI16 RP1,0x0006 ; game.c:2562      LDI16 RP1,6
.org 0x3FBE
    ADD16 RP0,RP1 ; game.c:2563      ADD16 RP0,RP1
.org 0x3FC0
    LDX R0,[RP0] ; game.c:2564      LDX R0,[RP0]
.org 0x3FC2
    LDI R1,0x00 ; game.c:2565      LDI R1,0
.org 0x3FC5
    LDI16 RP1,0x0003 ; game.c:2566      LDI16 RP1,0x0003
.org 0x3FC9
    CMP16 RP0,RP1 ; game.c:2567      CMP16 RP0,RP1
.org 0x3FCB
    BNE +12 ; game.c:2568      BNE L_246
.org 0x3FCD
    LDXI16 RP0,[RP3+2] ; game.c:2570      LDXI16 RP0,[RP3+2]
.org 0x3FD0
    LDI16 RP1,0x0014 ; game.c:2571      LDI16 RP1,0x0014
.org 0x3FD4
    ADD16 RP0,RP1 ; game.c:2572      ADD16 RP0,RP1
.org 0x3FD6
    STXI16 [RP3+2],RP0 ; game.c:2573      STXI16 [RP3+2],RP0
.org 0x3FD9
    LDXI16 RP0,[RP3+2] ; game.c:2576      LDXI16 RP0,[RP3+2]
.org 0x3FDC
    LDXI R2,[RP3+4] ; game.c:2577      LDXI R2,[RP3+4]
.org 0x3FDF
    LDI R3,0x00 ; game.c:2578      LDI R3,0
.org 0x3FE2
    CALL 0x4435 ; game.c:2579      CALL __mul
.org 0x3FE5
    PUSH16 RP0 ; game.c:2580      PUSH16 RP0
.org 0x3FE7
    CALL 0x29F1 ; game.c:2581      CALL c_73636F72655F616464
.org 0x3FEA
    ADJSP +2 ; game.c:2582      ADJSP +2
.org 0x3FEC
    LDI16 RP0,0x806C ; game.c:2584      LDI16 RP0,c_636869636B656E73
.org 0x3FF0
    LDXI R2,[RP3+0] ; game.c:2585      LDXI R2,[RP3+0]
.org 0x3FF3
    LDI R3,0x00 ; game.c:2586      LDI R3,0
.org 0x3FF6
    ADD16 RP1,RP1 ; game.c:2587      ADD16 RP1,RP1
.org 0x3FF8
    ADD16 RP1,RP1 ; game.c:2588      ADD16 RP1,RP1
.org 0x3FFA
    ADD16 RP1,RP1 ; game.c:2589      ADD16 RP1,RP1
.org 0x3FFC
    ADD16 RP0,RP1 ; game.c:2590      ADD16 RP0,RP1
.org 0x3FFE
    LDX16 RP0,[RP0] ; game.c:2591      LDX16 RP0,[RP0]
.org 0x4000
    PUSH16 RP0 ; game.c:2592      PUSH16 RP0
.org 0x4002
    LDI16 RP0,0x806C ; game.c:2593      LDI16 RP0,c_636869636B656E73
.org 0x4006
    LDXI R2,[RP3+0] ; game.c:2594      LDXI R2,[RP3+0]
.org 0x4009
    LDI R3,0x00 ; game.c:2595      LDI R3,0
.org 0x400C
    ADD16 RP1,RP1 ; game.c:2596      ADD16 RP1,RP1
.org 0x400E
    ADD16 RP1,RP1 ; game.c:2597      ADD16 RP1,RP1
.org 0x4010
    ADD16 RP1,RP1 ; game.c:2598      ADD16 RP1,RP1
.org 0x4012
    ADD16 RP0,RP1 ; game.c:2599      ADD16 RP0,RP1
.org 0x4014
    LDI16 RP1,0x0002 ; game.c:2600      LDI16 RP1,2
.org 0x4018
    ADD16 RP0,RP1 ; game.c:2601      ADD16 RP0,RP1
.org 0x401A
    LDX16 RP0,[RP0] ; game.c:2602      LDX16 RP0,[RP0]
.org 0x401C
    PUSH16 RP0 ; game.c:2603      PUSH16 RP0
.org 0x401E
    LDI16 RP0,0x0000 ; game.c:2604      LDI16 RP0,0x0000
.org 0x4022
    LDI R1,0x00 ; game.c:2605      LDI R1,0
.org 0x4025
    PUSH16 RP0 ; game.c:2606      PUSH16 RP0
.org 0x4027
    CALL 0x238E ; game.c:2607      CALL c_656666656374735F737061776E
.org 0x402A
    ADJSP +6 ; game.c:2608      ADJSP +6
.org 0x402C
    LDXI R0,[RP3+1] ; game.c:2610      LDXI R0,[RP3+1]
.org 0x402F
    LDI R1,0x00 ; game.c:2611      LDI R1,0
.org 0x4032
    OR R0,R1 ; game.c:2612      OR R0,R1
.org 0x4034
    BNE +3 ; game.c:2613      BNE +3
.org 0x4036
    JMP 0x40D1 ; game.c:2614      JMP L_250
.org 0x4039
    LD R0,[0x8156] ; game.c:2615      LD R0,[c_636F6D626F]
.org 0x403D
    LDI R1,0x00 ; game.c:2616      LDI R1,0
.org 0x4040
    LDI16 RP1,0x0004 ; game.c:2617      LDI16 RP1,0x0004
.org 0x4044
    CMP16 RP0,RP1 ; game.c:2618      CMP16 RP0,RP1
.org 0x4046
    BEQ +35 ; game.c:2619      BEQ L_256
.org 0x4048
    LD R0,[0x8156] ; game.c:2621      LD R0,[c_636F6D626F]
.org 0x404C
    LDI R1,0x00 ; game.c:2622      LDI R1,0
.org 0x404F
    LDI16 RP1,0x0007 ; game.c:2623      LDI16 RP1,0x0007
.org 0x4053
    CMP16 RP0,RP1 ; game.c:2624      CMP16 RP0,RP1
.org 0x4055
    LDI16 RP0,0x0001 ; game.c:2625      LDI16 RP0,1
.org 0x4059
    BEQ +4 ; game.c:2626      BEQ +4
.org 0x405B
    LDI16 RP0,0x0000 ; game.c:2627      LDI16 RP0,0
.org 0x405F
    OR R0,R1 ; game.c:2628      OR R0,R1
.org 0x4061
    LDI16 RP0,0x0000 ; game.c:2629      LDI16 RP0,0
.org 0x4065
    BEQ +2 ; game.c:2630      BEQ +2
.org 0x4067
    INC16 RP0 ; game.c:2631      INC16 RP0
.org 0x4069
    JR +4 ; game.c:2632      JR L_257
.org 0x406B
    LDI16 RP0,0x0001 ; game.c:2634      LDI16 RP0,1
.org 0x406F
    OR R0,R1 ; game.c:2636      OR R0,R1
.org 0x4071
    BNE +35 ; game.c:2637      BNE L_254
.org 0x4073
    LD R0,[0x8156] ; game.c:2639      LD R0,[c_636F6D626F]
.org 0x4077
    LDI R1,0x00 ; game.c:2640      LDI R1,0
.org 0x407A
    LDI16 RP1,0x000A ; game.c:2641      LDI16 RP1,0x000A
.org 0x407E
    CMP16 RP0,RP1 ; game.c:2642      CMP16 RP0,RP1
.org 0x4080
    LDI16 RP0,0x0001 ; game.c:2643      LDI16 RP0,1
.org 0x4084
    BEQ +4 ; game.c:2644      BEQ +4
.org 0x4086
    LDI16 RP0,0x0000 ; game.c:2645      LDI16 RP0,0
.org 0x408A
    OR R0,R1 ; game.c:2646      OR R0,R1
.org 0x408C
    LDI16 RP0,0x0000 ; game.c:2647      LDI16 RP0,0
.org 0x4090
    BEQ +2 ; game.c:2648      BEQ +2
.org 0x4092
    INC16 RP0 ; game.c:2649      INC16 RP0
.org 0x4094
    JR +4 ; game.c:2650      JR L_255
.org 0x4096
    LDI16 RP0,0x0001 ; game.c:2652      LDI16 RP0,1
.org 0x409A
    OR R0,R1 ; game.c:2654      OR R0,R1
.org 0x409C
    BNE +35 ; game.c:2655      BNE L_252
.org 0x409E
    LD R0,[0x8156] ; game.c:2657      LD R0,[c_636F6D626F]
.org 0x40A2
    LDI R1,0x00 ; game.c:2658      LDI R1,0
.org 0x40A5
    LDI16 RP1,0x000D ; game.c:2659      LDI16 RP1,0x000D
.org 0x40A9
    CMP16 RP0,RP1 ; game.c:2660      CMP16 RP0,RP1
.org 0x40AB
    LDI16 RP0,0x0001 ; game.c:2661      LDI16 RP0,1
.org 0x40AF
    BEQ +4 ; game.c:2662      BEQ +4
.org 0x40B1
    LDI16 RP0,0x0000 ; game.c:2663      LDI16 RP0,0
.org 0x40B5
    OR R0,R1 ; game.c:2664      OR R0,R1
.org 0x40B7
    LDI16 RP0,0x0000 ; game.c:2665      LDI16 RP0,0
.org 0x40BB
    BEQ +2 ; game.c:2666      BEQ +2
.org 0x40BD
    INC16 RP0 ; game.c:2667      INC16 RP0
.org 0x40BF
    JR +4 ; game.c:2668      JR L_253
.org 0x40C1
    LDI16 RP0,0x0001 ; game.c:2670      LDI16 RP0,1
.org 0x40C5
    OR R0,R1 ; game.c:2672      OR R0,R1
.org 0x40C7
    LDI16 RP0,0x0000 ; game.c:2673      LDI16 RP0,0
.org 0x40CB
    BEQ +2 ; game.c:2674      BEQ +2
.org 0x40CD
    INC16 RP0 ; game.c:2675      INC16 RP0
.org 0x40CF
    JR +4 ; game.c:2676      JR L_251
.org 0x40D1
    LDI16 RP0,0x0000 ; game.c:2678      LDI16 RP0,0
.org 0x40D5
    OR R0,R1 ; game.c:2680      OR R0,R1
.org 0x40D7
    BEQ +64 ; game.c:2681      BEQ L_248
.org 0x40D9
    LDI16 RP0,0x806C ; game.c:2683      LDI16 RP0,c_636869636B656E73
.org 0x40DD
    LDXI R2,[RP3+0] ; game.c:2684      LDXI R2,[RP3+0]
.org 0x40E0
    LDI R3,0x00 ; game.c:2685      LDI R3,0
.org 0x40E3
    ADD16 RP1,RP1 ; game.c:2686      ADD16 RP1,RP1
.org 0x40E5
    ADD16 RP1,RP1 ; game.c:2687      ADD16 RP1,RP1
.org 0x40E7
    ADD16 RP1,RP1 ; game.c:2688      ADD16 RP1,RP1
.org 0x40E9
    ADD16 RP0,RP1 ; game.c:2689      ADD16 RP0,RP1
.org 0x40EB
    LDX16 RP0,[RP0] ; game.c:2690      LDX16 RP0,[RP0]
.org 0x40ED
    PUSH16 RP0 ; game.c:2691      PUSH16 RP0
.org 0x40EF
    LDI16 RP0,0x806C ; game.c:2692      LDI16 RP0,c_636869636B656E73
.org 0x40F3
    LDXI R2,[RP3+0] ; game.c:2693      LDXI R2,[RP3+0]
.org 0x40F6
    LDI R3,0x00 ; game.c:2694      LDI R3,0
.org 0x40F9
    ADD16 RP1,RP1 ; game.c:2695      ADD16 RP1,RP1
.org 0x40FB
    ADD16 RP1,RP1 ; game.c:2696      ADD16 RP1,RP1
.org 0x40FD
    ADD16 RP1,RP1 ; game.c:2697      ADD16 RP1,RP1
.org 0x40FF
    ADD16 RP0,RP1 ; game.c:2698      ADD16 RP0,RP1
.org 0x4101
    LDI16 RP1,0x0002 ; game.c:2699      LDI16 RP1,2
.org 0x4105
    ADD16 RP0,RP1 ; game.c:2700      ADD16 RP0,RP1
.org 0x4107
    LDX16 RP0,[RP0] ; game.c:2701      LDX16 RP0,[RP0]
.org 0x4109
    PUSH16 RP0 ; game.c:2702      PUSH16 RP0
.org 0x410B
    LDI16 RP0,0x0001 ; game.c:2703      LDI16 RP0,0x0001
.org 0x410F
    LDI R1,0x00 ; game.c:2704      LDI R1,0
.org 0x4112
    PUSH16 RP0 ; game.c:2705      PUSH16 RP0
.org 0x4114
    CALL 0x238E ; game.c:2706      CALL c_656666656374735F737061776E
.org 0x4117
    ADJSP +6 ; game.c:2707      ADJSP +6
.org 0x4119
    LDI16 RP0,0x806C ; game.c:2710      LDI16 RP0,c_636869636B656E73
.org 0x411D
    LDXI R2,[RP3+0] ; game.c:2711      LDXI R2,[RP3+0]
.org 0x4120
    LDI R3,0x00 ; game.c:2712      LDI R3,0
.org 0x4123
    ADD16 RP1,RP1 ; game.c:2713      ADD16 RP1,RP1
.org 0x4125
    ADD16 RP1,RP1 ; game.c:2714      ADD16 RP1,RP1
.org 0x4127
    ADD16 RP1,RP1 ; game.c:2715      ADD16 RP1,RP1
.org 0x4129
    ADD16 RP0,RP1 ; game.c:2716      ADD16 RP0,RP1
.org 0x412B
    LDI16 RP1,0x0004 ; game.c:2717      LDI16 RP1,4
.org 0x412F
    ADD16 RP0,RP1 ; game.c:2718      ADD16 RP0,RP1
.org 0x4131
    PUSH16 RP0 ; game.c:2719      PUSH16 RP0
.org 0x4133
    LDI16 RP0,0x0000 ; game.c:2720      LDI16 RP0,0x0000
.org 0x4137
    LDI R1,0x00 ; game.c:2721      LDI R1,0
.org 0x413A
    POP16 RP1 ; game.c:2722      POP16 RP1
.org 0x413C
    STX [RP1],R0 ; game.c:2723      STX [RP1],R0
.org 0x413E
    LD R0,[0x8148] ; game.c:2724      LD R0,[c_72656D61696E696E67]
.org 0x4142
    LDI R1,0x00 ; game.c:2725      LDI R1,0
.org 0x4145
    MOV16 RP2,RP0 ; game.c:2726      MOV16 RP2,RP0
.org 0x4147
    DEC16 RP0 ; game.c:2727      DEC16 RP0
.org 0x4149
    LDI R1,0x00 ; game.c:2728      LDI R1,0
.org 0x414C
    ST [0x8148],R0 ; game.c:2729      ST [c_72656D61696E696E67+0],R0
.org 0x4150
    MOV16 RP0,RP2 ; game.c:2730      MOV16 RP0,RP2
.org 0x4152
    LDI16 RP0,0x0000 ; game.c:2732      LDI16 RP0,0
.org 0x4156
    LDI16 RP1,0x000C ; game.c:2734      LDI16 RP1,12
.org 0x415A
    ADD16 RP3,RP1 ; game.c:2735      ADD16 RP3,RP1
.org 0x415C
    RET ; game.c:2736      RET
.org 0x415D
    LDI16 RP1,0x000A ; game.c:2740      LDI16 RP1,10
.org 0x4161
    SUB16 RP3,RP1 ; game.c:2741      SUB16 RP3,RP1
.org 0x4163
    LDI16 RP1,0xA000 ; game.c:2742      LDI16 RP1,0xA000
.org 0x4167
    CMP16 RP3,RP1 ; game.c:2743      CMP16 RP3,RP1
.org 0x4169
    BHS +3 ; game.c:2744      BHS +3
.org 0x416B
    JMP 0x4432 ; game.c:2745      JMP __frame_fault
.org 0x416E
    LDS16 RP0,[SP+2] ; game.c:2746      LDS16 RP0,[SP+2]
.org 0x4171
    STXI [RP3+0],R0 ; game.c:2747      STXI [RP3+0],R0
.org 0x4174
    LDXI R0,[RP3+0] ; game.c:2751      LDXI R0,[RP3+0]
.org 0x4177
    LDI R1,0x00 ; game.c:2752      LDI R1,0
.org 0x417A
    LDI16 RP1,0x0001 ; game.c:2753      LDI16 RP1,0x0001
.org 0x417E
    CMP16 RP0,RP1 ; game.c:2754      CMP16 RP0,RP1
.org 0x4180
    BNE +38 ; game.c:2755      BNE L_262
.org 0x4182
    LD R0,[0x8147] ; game.c:2757      LD R0,[c_6C69766573]
.org 0x4186
    LDI R1,0x00 ; game.c:2758      LDI R1,0
.org 0x4189
    LDI16 RP1,0x0003 ; game.c:2759      LDI16 RP1,0x0003
.org 0x418D
    CMP16 RP0,RP1 ; game.c:2760      CMP16 RP0,RP1
.org 0x418F
    BGE +20 ; game.c:2761      BGE L_265
.org 0x4191
    LD R0,[0x8147] ; game.c:2763      LD R0,[c_6C69766573]
.org 0x4195
    LDI R1,0x00 ; game.c:2764      LDI R1,0
.org 0x4198
    MOV16 RP2,RP0 ; game.c:2765      MOV16 RP2,RP0
.org 0x419A
    INC16 RP0 ; game.c:2766      INC16 RP0
.org 0x419C
    LDI R1,0x00 ; game.c:2767      LDI R1,0
.org 0x419F
    ST [0x8147],R0 ; game.c:2768      ST [c_6C69766573+0],R0
.org 0x41A3
    MOV16 RP0,RP2 ; game.c:2769      MOV16 RP0,RP2
.org 0x41A5
    JMP 0x42B7 ; game.c:2772      JMP L_263
.org 0x41A8
    LDXI R0,[RP3+0] ; game.c:2775      LDXI R0,[RP3+0]
.org 0x41AB
    LDI R1,0x00 ; game.c:2776      LDI R1,0
.org 0x41AE
    LDI16 RP1,0x0002 ; game.c:2777      LDI16 RP1,0x0002
.org 0x41B2
    CMP16 RP0,RP1 ; game.c:2778      CMP16 RP0,RP1
.org 0x41B4
    BNE +29 ; game.c:2779      BNE L_267
.org 0x41B6
    LD R0,[0x8152] ; game.c:2781      LD R0,[c_776561706F6E]
.org 0x41BA
    LDI R1,0x00 ; game.c:2782      LDI R1,0
.org 0x41BD
    LDI16 RP1,0x0001 ; game.c:2783      LDI16 RP1,0x0001
.org 0x41C1
    CMP16 RP0,RP1 ; game.c:2784      CMP16 RP0,RP1
.org 0x41C3
    BGE +11 ; game.c:2785      BGE L_270
.org 0x41C5
    LDI16 RP0,0x0001 ; game.c:2787      LDI16 RP0,0x0001
.org 0x41C9
    LDI R1,0x00 ; game.c:2788      LDI R1,0
.org 0x41CC
    ST [0x8152],R0 ; game.c:2789      ST [c_776561706F6E+0],R0
.org 0x41D0
    JMP 0x42B7 ; game.c:2792      JMP L_268
.org 0x41D3
    LDXI R0,[RP3+0] ; game.c:2795      LDXI R0,[RP3+0]
.org 0x41D6
    LDI R1,0x00 ; game.c:2796      LDI R1,0
.org 0x41D9
    LDI16 RP1,0x0003 ; game.c:2797      LDI16 RP1,0x0003
.org 0x41DD
    CMP16 RP0,RP1 ; game.c:2798      CMP16 RP0,RP1
.org 0x41DF
    BNE +14 ; game.c:2799      BNE L_272
.org 0x41E1
    LDI16 RP0,0x0002 ; game.c:2801      LDI16 RP0,0x0002
.org 0x41E5
    LDI R1,0x00 ; game.c:2802      LDI R1,0
.org 0x41E8
    ST [0x8152],R0 ; game.c:2803      ST [c_776561706F6E+0],R0
.org 0x41EC
    JMP 0x42B7 ; game.c:2804      JMP L_273
.org 0x41EF
    LDXI R0,[RP3+0] ; game.c:2807      LDXI R0,[RP3+0]
.org 0x41F2
    LDI R1,0x00 ; game.c:2808      LDI R1,0
.org 0x41F5
    LDI16 RP1,0x0004 ; game.c:2809      LDI16 RP1,0x0004
.org 0x41F9
    CMP16 RP0,RP1 ; game.c:2810      CMP16 RP0,RP1
.org 0x41FB
    BNE +14 ; game.c:2811      BNE L_274
.org 0x41FD
    LDI16 RP0,0x0001 ; game.c:2813      LDI16 RP0,0x0001
.org 0x4201
    LDI R1,0x00 ; game.c:2814      LDI R1,0
.org 0x4204
    ST [0x8153],R0 ; game.c:2815      ST [c_7261706964+0],R0
.org 0x4208
    JMP 0x42B7 ; game.c:2816      JMP L_275
.org 0x420B
    LDXI R0,[RP3+0] ; game.c:2819      LDXI R0,[RP3+0]
.org 0x420E
    LDI R1,0x00 ; game.c:2820      LDI R1,0
.org 0x4211
    LDI16 RP1,0x0005 ; game.c:2821      LDI16 RP1,0x0005
.org 0x4215
    CMP16 RP0,RP1 ; game.c:2822      CMP16 RP0,RP1
.org 0x4217
    BNE +14 ; game.c:2823      BNE L_276
.org 0x4219
    LDI16 RP0,0x0001 ; game.c:2825      LDI16 RP0,0x0001
.org 0x421D
    LDI R1,0x00 ; game.c:2826      LDI R1,0
.org 0x4220
    ST [0x8154],R0 ; game.c:2827      ST [c_736869656C64+0],R0
.org 0x4224
    JMP 0x42B7 ; game.c:2828      JMP L_277
.org 0x4227
    LDXI R0,[RP3+0] ; game.c:2831      LDXI R0,[RP3+0]
.org 0x422A
    LDI R1,0x00 ; game.c:2832      LDI R1,0
.org 0x422D
    LDI16 RP1,0x0006 ; game.c:2833      LDI16 RP1,0x0006
.org 0x4231
    CMP16 RP0,RP1 ; game.c:2834      CMP16 RP0,RP1
.org 0x4233
    BEQ +3 ; game.c:2835      BEQ +3
.org 0x4235
    JMP 0x42B7 ; game.c:2836      JMP L_278
.org 0x4238
    LD R0,[0x8028] ; game.c:2837      LD R0,[c_626F73735F6870]
.org 0x423C
    LDI R1,0x00 ; game.c:2838      LDI R1,0
.org 0x423F
    OR R0,R1 ; game.c:2839      OR R0,R1
.org 0x4241
    BEQ +14 ; game.c:2840      BEQ L_281
.org 0x4243
    LDI16 RP0,0x0008 ; game.c:2842      LDI16 RP0,0x0008
.org 0x4247
    LDI R1,0x00 ; game.c:2843      LDI R1,0
.org 0x424A
    PUSH16 RP0 ; game.c:2844      PUSH16 RP0
.org 0x424C
    CALL 0x2040 ; game.c:2845      CALL c_626F73735F64616D616765
.org 0x424F
    ADJSP +2 ; game.c:2846      ADJSP +2
.org 0x4251
    LDI16 RP0,0x0000 ; game.c:2848      LDI16 RP0,0x0000
.org 0x4255
    LDI R1,0x00 ; game.c:2849      LDI R1,0
.org 0x4258
    STXI [RP3+1],R0 ; game.c:2850      STXI [RP3+1],R0
.org 0x425B
    LDXI R0,[RP3+1] ; game.c:2852      LDXI R0,[RP3+1]
.org 0x425E
    LDI R1,0x00 ; game.c:2853      LDI R1,0
.org 0x4261
    LDI16 RP1,0x000C ; game.c:2854      LDI16 RP1,0x000C
.org 0x4265
    CMP16 RP0,RP1 ; game.c:2855      CMP16 RP0,RP1
.org 0x4267
    BGE +78 ; game.c:2856      BGE L_286
.org 0x4269
    LDI16 RP0,0x806C ; game.c:2858      LDI16 RP0,c_636869636B656E73
.org 0x426D
    LDXI R2,[RP3+1] ; game.c:2859      LDXI R2,[RP3+1]
.org 0x4270
    LDI R3,0x00 ; game.c:2860      LDI R3,0
.org 0x4273
    ADD16 RP1,RP1 ; game.c:2861      ADD16 RP1,RP1
.org 0x4275
    ADD16 RP1,RP1 ; game.c:2862      ADD16 RP1,RP1
.org 0x4277
    ADD16 RP1,RP1 ; game.c:2863      ADD16 RP1,RP1
.org 0x4279
    ADD16 RP0,RP1 ; game.c:2864      ADD16 RP0,RP1
.org 0x427B
    LDI16 RP1,0x0004 ; game.c:2865      LDI16 RP1,4
.org 0x427F
    ADD16 RP0,RP1 ; game.c:2866      ADD16 RP0,RP1
.org 0x4281
    LDX R0,[RP0] ; game.c:2867      LDX R0,[RP0]
.org 0x4283
    LDI R1,0x00 ; game.c:2868      LDI R1,0
.org 0x4286
    OR R0,R1 ; game.c:2869      OR R0,R1
.org 0x4288
    BEQ +25 ; game.c:2870      BEQ L_287
.org 0x428A
    LDXI R0,[RP3+1] ; game.c:2872      LDXI R0,[RP3+1]
.org 0x428D
    LDI R1,0x00 ; game.c:2873      LDI R1,0
.org 0x4290
    LDI R1,0x00 ; game.c:2874      LDI R1,0
.org 0x4293
    PUSH16 RP0 ; game.c:2875      PUSH16 RP0
.org 0x4295
    LDI16 RP0,0x0000 ; game.c:2876      LDI16 RP0,0x0000
.org 0x4299
    LDI R1,0x00 ; game.c:2877      LDI R1,0
.org 0x429C
    PUSH16 RP0 ; game.c:2878      PUSH16 RP0
.org 0x429E
    CALL 0x3EDC ; game.c:2879      CALL fn_kill_chicken_82
.org 0x42A1
    ADJSP +4 ; game.c:2880      ADJSP +4
.org 0x42A3
    LDXI R0,[RP3+1] ; game.c:2883      LDXI R0,[RP3+1]
.org 0x42A6
    LDI R1,0x00 ; game.c:2884      LDI R1,0
.org 0x42A9
    MOV16 RP2,RP0 ; game.c:2885      MOV16 RP2,RP0
.org 0x42AB
    INC16 RP0 ; game.c:2886      INC16 RP0
.org 0x42AD
    LDI R1,0x00 ; game.c:2887      LDI R1,0
.org 0x42B0
    STXI [RP3+1],R0 ; game.c:2888      STXI [RP3+1],R0
.org 0x42B3
    MOV16 RP0,RP2 ; game.c:2889      MOV16 RP0,RP2
.org 0x42B5
    JR -92 ; game.c:2890      JR L_284
.org 0x42B7
    LDXI R0,[RP3+0] ; game.c:2901      LDXI R0,[RP3+0]
.org 0x42BA
    LDI R1,0x00 ; game.c:2902      LDI R1,0
.org 0x42BD
    LDI16 RP1,0x0006 ; game.c:2903      LDI16 RP1,0x0006
.org 0x42C1
    CMP16 RP0,RP1 ; game.c:2904      CMP16 RP0,RP1
.org 0x42C3
    BNE +6 ; game.c:2905      BNE L_289
.org 0x42C5
    LDI16 RP0,0x000B ; game.c:2907      LDI16 RP0,0x000B
.org 0x42C9
    JR +4 ; game.c:2908      JR L_290
.org 0x42CB
    LDI16 RP0,0x000C ; game.c:2910      LDI16 RP0,0x000C
.org 0x42CF
    LDI R1,0x00 ; game.c:2912      LDI R1,0
.org 0x42D2
    PUSH16 RP0 ; game.c:2913      PUSH16 RP0
.org 0x42D4
    CALL 0x116C ; game.c:2914      CALL c_6D757369635F736678
.org 0x42D7
    ADJSP +2 ; game.c:2915      ADJSP +2
.org 0x42D9
    LDI16 RP0,0x0000 ; game.c:2917      LDI16 RP0,0
.org 0x42DD
    LDI16 RP1,0x000A ; game.c:2919      LDI16 RP1,10
.org 0x42E1
    ADD16 RP3,RP1 ; game.c:2920      ADD16 RP3,RP1
.org 0x42E3
    RET ; game.c:2921      RET
.org 0x42E4
    LDI16 RP1,0x0008 ; game.c:2925      LDI16 RP1,8
.org 0x42E8
    SUB16 RP3,RP1 ; game.c:2926      SUB16 RP3,RP1
.org 0x42EA
    LDI16 RP1,0xA000 ; game.c:2927      LDI16 RP1,0xA000
.org 0x42EE
    CMP16 RP3,RP1 ; game.c:2928      CMP16 RP3,RP1
.org 0x42F0
    BHS +3 ; game.c:2929      BHS +3
.org 0x42F2
    JMP 0x4432 ; game.c:2930      JMP __frame_fault
.org 0x42F5
    LDS16 RP0,[SP+4] ; game.c:2931      LDS16 RP0,[SP+4]
.org 0x42F8
    STXI16 [RP3+0],RP0 ; game.c:2932      STXI16 [RP3+0],RP0
.org 0x42FB
    LDS16 RP0,[SP+2] ; game.c:2933      LDS16 RP0,[SP+2]
.org 0x42FE
    STXI16 [RP3+2],RP0 ; game.c:2934      STXI16 [RP3+2],RP0
.org 0x4301
    LDI16 RP0,0x0000 ; game.c:2938      LDI16 RP0,0x0000
.org 0x4305
    LDI R1,0x00 ; game.c:2939      LDI R1,0
.org 0x4308
    STXI [RP3+4],R0 ; game.c:2940      STXI [RP3+4],R0
.org 0x430B
    LDXI R0,[RP3+4] ; game.c:2942      LDXI R0,[RP3+4]
.org 0x430E
    LDI R1,0x00 ; game.c:2943      LDI R1,0
.org 0x4311
    LDI16 RP1,0x0008 ; game.c:2944      LDI16 RP1,0x0008
.org 0x4315
    CMP16 RP0,RP1 ; game.c:2945      CMP16 RP0,RP1
.org 0x4317
    BLT +3 ; game.c:2946      BLT +3
.org 0x4319
    JMP 0x4427 ; game.c:2947      JMP L_298
.org 0x431C
    LDI16 RP0,0x8114 ; game.c:2948      LDI16 RP0,c_64726F7073
.org 0x4320
    LDXI R2,[RP3+4] ; game.c:2949      LDXI R2,[RP3+4]
.org 0x4323
    LDI R3,0x00 ; game.c:2950      LDI R3,0
.org 0x4326
    PUSH16 RP0 ; game.c:2951      PUSH16 RP0
.org 0x4328
    MOV16 RP0,RP1 ; game.c:2952      MOV16 RP0,RP1
.org 0x432A
    LDI16 RP1,0x0006 ; game.c:2953      LDI16 RP1,6
.org 0x432E
    CALL 0x4435 ; game.c:2954      CALL __mul
.org 0x4331
    MOV16 RP1,RP0 ; game.c:2955      MOV16 RP1,RP0
.org 0x4333
    POP16 RP0 ; game.c:2956      POP16 RP0
.org 0x4335
    ADD16 RP0,RP1 ; game.c:2957      ADD16 RP0,RP1
.org 0x4337
    LDI16 RP1,0x0004 ; game.c:2958      LDI16 RP1,4
.org 0x433B
    ADD16 RP0,RP1 ; game.c:2959      ADD16 RP0,RP1
.org 0x433D
    LDX R0,[RP0] ; game.c:2960      LDX R0,[RP0]
.org 0x433F
    LDI R1,0x00 ; game.c:2961      LDI R1,0
.org 0x4342
    OR R0,R1 ; game.c:2962      OR R0,R1
.org 0x4344
    LDI16 RP0,0x0000 ; game.c:2963      LDI16 RP0,0
.org 0x4348
    BNE +2 ; game.c:2964      BNE +2
.org 0x434A
    INC16 RP0 ; game.c:2965      INC16 RP0
.org 0x434C
    OR R0,R1 ; game.c:2966      OR R0,R1
.org 0x434E
    BNE +3 ; game.c:2967      BNE +3
.org 0x4350
    JMP 0x4412 ; game.c:2968      JMP L_299
.org 0x4353
    LDI16 RP0,0x8114 ; game.c:2970      LDI16 RP0,c_64726F7073
.org 0x4357
    LDXI R2,[RP3+4] ; game.c:2971      LDXI R2,[RP3+4]
.org 0x435A
    LDI R3,0x00 ; game.c:2972      LDI R3,0
.org 0x435D
    PUSH16 RP0 ; game.c:2973      PUSH16 RP0
.org 0x435F
    MOV16 RP0,RP1 ; game.c:2974      MOV16 RP0,RP1
.org 0x4361
    LDI16 RP1,0x0006 ; game.c:2975      LDI16 RP1,6
.org 0x4365
    CALL 0x4435 ; game.c:2976      CALL __mul
.org 0x4368
    MOV16 RP1,RP0 ; game.c:2977      MOV16 RP1,RP0
.org 0x436A
    POP16 RP0 ; game.c:2978      POP16 RP0
.org 0x436C
    ADD16 RP0,RP1 ; game.c:2979      ADD16 RP0,RP1
.org 0x436E
    LDI16 RP1,0x0004 ; game.c:2980      LDI16 RP1,4
.org 0x4372
    ADD16 RP0,RP1 ; game.c:2981      ADD16 RP0,RP1
.org 0x4374
    PUSH16 RP0 ; game.c:2982      PUSH16 RP0
.org 0x4376
    LDI16 RP0,0x0001 ; game.c:2983      LDI16 RP0,0x0001
.org 0x437A
    LDI R1,0x00 ; game.c:2984      LDI R1,0
.org 0x437D
    POP16 RP1 ; game.c:2985      POP16 RP1
.org 0x437F
    STX [RP1],R0 ; game.c:2986      STX [RP1],R0
.org 0x4381
    LDI16 RP0,0x8114 ; game.c:2987      LDI16 RP0,c_64726F7073
.org 0x4385
    LDXI R2,[RP3+4] ; game.c:2988      LDXI R2,[RP3+4]
.org 0x4388
    LDI R3,0x00 ; game.c:2989      LDI R3,0
.org 0x438B
    PUSH16 RP0 ; game.c:2990      PUSH16 RP0
.org 0x438D
    MOV16 RP0,RP1 ; game.c:2991      MOV16 RP0,RP1
.org 0x438F
    LDI16 RP1,0x0006 ; game.c:2992      LDI16 RP1,6
.org 0x4393
    CALL 0x4435 ; game.c:2993      CALL __mul
.org 0x4396
    MOV16 RP1,RP0 ; game.c:2994      MOV16 RP1,RP0
.org 0x4398
    POP16 RP0 ; game.c:2995      POP16 RP0
.org 0x439A
    ADD16 RP0,RP1 ; game.c:2996      ADD16 RP0,RP1
.org 0x439C
    PUSH16 RP0 ; game.c:2997      PUSH16 RP0
.org 0x439E
    LDXI16 RP0,[RP3+0] ; game.c:2998      LDXI16 RP0,[RP3+0]
.org 0x43A1
    POP16 RP1 ; game.c:2999      POP16 RP1
.org 0x43A3
    STX16 [RP1],RP0 ; game.c:3000      STX16 [RP1],RP0
.org 0x43A5
    LDI16 RP0,0x8114 ; game.c:3001      LDI16 RP0,c_64726F7073
.org 0x43A9
    LDXI R2,[RP3+4] ; game.c:3002      LDXI R2,[RP3+4]
.org 0x43AC
    LDI R3,0x00 ; game.c:3003      LDI R3,0
.org 0x43AF
    PUSH16 RP0 ; game.c:3004      PUSH16 RP0
.org 0x43B1
    MOV16 RP0,RP1 ; game.c:3005      MOV16 RP0,RP1
.org 0x43B3
    LDI16 RP1,0x0006 ; game.c:3006      LDI16 RP1,6
.org 0x43B7
    CALL 0x4435 ; game.c:3007      CALL __mul
.org 0x43BA
    MOV16 RP1,RP0 ; game.c:3008      MOV16 RP1,RP0
.org 0x43BC
    POP16 RP0 ; game.c:3009      POP16 RP0
.org 0x43BE
    ADD16 RP0,RP1 ; game.c:3010      ADD16 RP0,RP1
.org 0x43C0
    LDI16 RP1,0x0002 ; game.c:3011      LDI16 RP1,2
.org 0x43C4
    ADD16 RP0,RP1 ; game.c:3012      ADD16 RP0,RP1
.org 0x43C6
    PUSH16 RP0 ; game.c:3013      PUSH16 RP0
.org 0x43C8
    LDXI16 RP0,[RP3+2] ; game.c:3014      LDXI16 RP0,[RP3+2]
.org 0x43CB
    POP16 RP1 ; game.c:3015      POP16 RP1
.org 0x43CD
    STX16 [RP1],RP0 ; game.c:3016      STX16 [RP1],RP0
.org 0x43CF
    LDI16 RP0,0x8114 ; game.c:3018      LDI16 RP0,c_64726F7073
.org 0x43D3
    LDXI R2,[RP3+4] ; game.c:3019      LDXI R2,[RP3+4]
.org 0x43D6
    LDI R3,0x00 ; game.c:3020      LDI R3,0
.org 0x43D9
    PUSH16 RP0 ; game.c:3021      PUSH16 RP0
.org 0x43DB
    MOV16 RP0,RP1 ; game.c:3022      MOV16 RP0,RP1
.org 0x43DD
    LDI16 RP1,0x0006 ; game.c:3023      LDI16 RP1,6
.org 0x43E1
    CALL 0x4435 ; game.c:3024      CALL __mul
.org 0x43E4
    MOV16 RP1,RP0 ; game.c:3025      MOV16 RP1,RP0
.org 0x43E6
    POP16 RP0 ; game.c:3026      POP16 RP0
.org 0x43E8
    ADD16 RP0,RP1 ; game.c:3027      ADD16 RP0,RP1
.org 0x43EA
    LDI16 RP1,0x0005 ; game.c:3028      LDI16 RP1,5
.org 0x43EE
    ADD16 RP0,RP1 ; game.c:3029      ADD16 RP0,RP1
.org 0x43F0
    PUSH16 RP0 ; game.c:3030      PUSH16 RP0
.org 0x43F2
    CALL 0x3993 ; game.c:3031      CALL c_72616E643136
.org 0x43F5
    ANDI R0,0x03 ; game.c:3032      ANDI R0,3
.org 0x43F8
    LDI R1,0x00 ; game.c:3033      LDI R1,0
.org 0x43FB
    OR R0,R1 ; game.c:3034      OR R0,R1
.org 0x43FD
    BNE +6 ; game.c:3035      BNE L_302
.org 0x43FF
    LDI16 RP0,0x0001 ; game.c:3037      LDI16 RP0,0x0001
.org 0x4403
    JR +4 ; game.c:3038      JR L_303
.org 0x4405
    LDI16 RP0,0x0000 ; game.c:3040      LDI16 RP0,0x0000
.org 0x4409
    LDI R1,0x00 ; game.c:3042      LDI R1,0
.org 0x440C
    POP16 RP1 ; game.c:3043      POP16 RP1
.org 0x440E
    STX [RP1],R0 ; game.c:3044      STX [RP1],R0
.org 0x4410
    JR +21 ; game.c:3045      JR L_298
.org 0x4412
    LDXI R0,[RP3+4] ; game.c:3050      LDXI R0,[RP3+4]
.org 0x4415
    LDI R1,0x00 ; game.c:3051      LDI R1,0
.org 0x4418
    MOV16 RP2,RP0 ; game.c:3052      MOV16 RP2,RP0
.org 0x441A
    INC16 RP0 ; game.c:3053      INC16 RP0
.org 0x441C
    LDI R1,0x00 ; game.c:3054      LDI R1,0
.org 0x441F
    STXI [RP3+4],R0 ; game.c:3055      STXI [RP3+4],R0
.org 0x4422
    MOV16 RP0,RP2 ; game.c:3056      MOV16 RP0,RP2
.org 0x4424
    JMP 0x430B ; game.c:3057      JMP L_296
.org 0x4427
    LDI16 RP0,0x0000 ; game.c:3061      LDI16 RP0,0
.org 0x442B
    LDI16 RP1,0x0008 ; game.c:3063      LDI16 RP1,8
.org 0x442F
    ADD16 RP3,RP1 ; game.c:3064      ADD16 RP3,RP1
.org 0x4431
    RET ; game.c:3065      RET
.org 0x4432
    HALT ; game.c:3067      HALT
.org 0x4433
    JR -3 ; game.c:3068      JR __frame_fault
.org 0x4435
    LDI16 RP2,0x0000 ; game.c:3071      LDI16 RP2,0
.org 0x4439
    SHR R3 ; game.c:3073      SHR R3
.org 0x443B
    RCR R2 ; game.c:3074      RCR R2
.org 0x443D
    BCC +2 ; game.c:3075      BCC __mul_next
.org 0x443F
    ADD16 RP2,RP0 ; game.c:3076      ADD16 RP2,RP0
.org 0x4441
    ADD16 RP0,RP0 ; game.c:3078      ADD16 RP0,RP0
.org 0x4443
    TEST R3,R3 ; game.c:3079      TEST R3,R3
.org 0x4445
    BNE -14 ; game.c:3080      BNE __mul_loop
.org 0x4447
    TEST R2,R2 ; game.c:3081      TEST R2,R2
.org 0x4449
    BNE -18 ; game.c:3082      BNE __mul_loop
.org 0x444B
    MOV16 RP0,RP2 ; game.c:3083      MOV16 RP0,RP2
.org 0x444D
    RET ; game.c:3084      RET
.org 0x444E
    PUSH16 RP3 ; game.c:3089      PUSH16 RP3
.org 0x4450
    LDI R7,0x00 ; game.c:3090      LDI R7,0
.org 0x4453
    TEST R1,R1 ; game.c:3091      TEST R1,R1
.org 0x4455
    BPL +9 ; game.c:3092      BPL __div_rhs
.org 0x4457
    NOT R0 ; game.c:3093      NOT R0
.org 0x4459
    NOT R1 ; game.c:3094      NOT R1
.org 0x445B
    INC16 RP0 ; game.c:3095      INC16 RP0
.org 0x445D
    LDI R7,0x03 ; game.c:3096      LDI R7,3
.org 0x4460
    TEST R3,R3 ; game.c:3098      TEST R3,R3
.org 0x4462
    BPL +16 ; game.c:3099      BPL __div_run
.org 0x4464
    NOT R2 ; game.c:3100      NOT R2
.org 0x4466
    NOT R3 ; game.c:3101      NOT R3
.org 0x4468
    INC16 RP1 ; game.c:3102      INC16 RP1
.org 0x446A
    XORI R7,0x01 ; game.c:3103      XORI R7,1
.org 0x446D
    JR +5 ; game.c:3104      JR __div_run
.org 0x446F
    PUSH16 RP3 ; game.c:3106      PUSH16 RP3
.org 0x4471
    LDI R7,0x00 ; game.c:3107      LDI R7,0
.org 0x4474
    MOV R6,R2 ; game.c:3109      MOV R6,R2
.org 0x4476
    OR R6,R3 ; game.c:3110      OR R6,R3
.org 0x4478
    BEQ +46 ; game.c:3111      BEQ __div_zero
.org 0x447A
    LDI R6,0x10 ; game.c:3112      LDI R6,16
.org 0x447D
    LDI16 RP2,0x0000 ; game.c:3113      LDI16 RP2,0
.org 0x4481
    ADD16 RP0,RP0 ; game.c:3115      ADD16 RP0,RP0
.org 0x4483
    ADC16 RP2,RP2 ; game.c:3116      ADC16 RP2,RP2
.org 0x4485
    CMP16 RP2,RP1 ; game.c:3117      CMP16 RP2,RP1
.org 0x4487
    BLO +4 ; game.c:3118      BLO __div_next
.org 0x4489
    SUB16 RP2,RP1 ; game.c:3119      SUB16 RP2,RP1
.org 0x448B
    INC16 RP0 ; game.c:3120      INC16 RP0
.org 0x448D
    DEC R6 ; game.c:3122      DEC R6
.org 0x448F
    BNE -16 ; game.c:3123      BNE __div_loop
.org 0x4491
    SHR R7 ; game.c:3124      SHR R7
.org 0x4493
    BCC +6 ; game.c:3125      BCC __div_sign_r
.org 0x4495
    NOT R0 ; game.c:3126      NOT R0
.org 0x4497
    NOT R1 ; game.c:3127      NOT R1
.org 0x4499
    INC16 RP0 ; game.c:3128      INC16 RP0
.org 0x449B
    SHR R7 ; game.c:3130      SHR R7
.org 0x449D
    BCC +6 ; game.c:3131      BCC __div_done
.org 0x449F
    NOT R4 ; game.c:3132      NOT R4
.org 0x44A1
    NOT R5 ; game.c:3133      NOT R5
.org 0x44A3
    INC16 RP2 ; game.c:3134      INC16 RP2
.org 0x44A5
    POP16 RP3 ; game.c:3136      POP16 RP3
.org 0x44A7
    RET ; game.c:3137      RET
.org 0x44A8
    HALT ; game.c:3139      HALT
.org 0x44A9
    JR -3 ; game.c:3140      JR __div_zero
.org 0x44AB
    LDI16 RP1,0x0008 ; graphics.c:95      LDI16 RP1,8
.org 0x44AF
    SUB16 RP3,RP1 ; graphics.c:96      SUB16 RP3,RP1
.org 0x44B1
    LDI16 RP1,0xA000 ; graphics.c:97      LDI16 RP1,0xA000
.org 0x44B5
    CMP16 RP3,RP1 ; graphics.c:98      CMP16 RP3,RP1
.org 0x44B7
    BHS +3 ; graphics.c:99      BHS +3
.org 0x44B9
    JMP 0x5C9D ; graphics.c:100      JMP __frame_fault
.org 0x44BC
    LDI16 RP0,0x828C ; graphics.c:102      LDI16 RP0,c_737461725F64617461
.org 0x44C0
    LDI16 RP1,0x5DD7 ; graphics.c:103      LDI16 RP1,init_0
.org 0x44C4
    LDI16 RP2,0x0231 ; graphics.c:104      LDI16 RP2,561
.org 0x44C8
    PUSH16 RP3 ; graphics.c:105      PUSH16 RP3
.org 0x44CA
    LDX R6,[RP1] ; graphics.c:107      LDX R6,[RP1]
.org 0x44CC
    STX [RP0],R6 ; graphics.c:108      STX [RP0],R6
.org 0x44CE
    INC16 RP0 ; graphics.c:109      INC16 RP0
.org 0x44D0
    INC16 RP1 ; graphics.c:110      INC16 RP1
.org 0x44D2
    DEC16 RP2 ; graphics.c:111      DEC16 RP2
.org 0x44D4
    BNE -12 ; graphics.c:112      BNE L_1
.org 0x44D6
    POP16 RP3 ; graphics.c:113      POP16 RP3
.org 0x44D8
    LDI16 RP0,0x84BD ; graphics.c:115      LDI16 RP0,g_glyph_chars_865
.org 0x44DC
    LDI16 RP1,0x6008 ; graphics.c:116      LDI16 RP1,init_1
.org 0x44E0
    LDI16 RP2,0x0026 ; graphics.c:117      LDI16 RP2,38
.org 0x44E4
    PUSH16 RP3 ; graphics.c:118      PUSH16 RP3
.org 0x44E6
    LDX R6,[RP1] ; graphics.c:120      LDX R6,[RP1]
.org 0x44E8
    STX [RP0],R6 ; graphics.c:121      STX [RP0],R6
.org 0x44EA
    INC16 RP0 ; graphics.c:122      INC16 RP0
.org 0x44EC
    INC16 RP1 ; graphics.c:123      INC16 RP1
.org 0x44EE
    DEC16 RP2 ; graphics.c:124      DEC16 RP2
.org 0x44F0
    BNE -12 ; graphics.c:125      BNE L_2
.org 0x44F2
    POP16 RP3 ; graphics.c:126      POP16 RP3
.org 0x44F4
    LDI16 RP0,0x84E3 ; graphics.c:128      LDI16 RP0,g_glyph_data_903
.org 0x44F8
    LDI16 RP1,0x602E ; graphics.c:129      LDI16 RP1,init_2
.org 0x44FC
    LDI16 RP2,0x0128 ; graphics.c:130      LDI16 RP2,296
.org 0x4500
    PUSH16 RP3 ; graphics.c:131      PUSH16 RP3
.org 0x4502
    LDX R6,[RP1] ; graphics.c:133      LDX R6,[RP1]
.org 0x4504
    STX [RP0],R6 ; graphics.c:134      STX [RP0],R6
.org 0x4506
    INC16 RP0 ; graphics.c:135      INC16 RP0
.org 0x4508
    INC16 RP1 ; graphics.c:136      INC16 RP1
.org 0x450A
    DEC16 RP2 ; graphics.c:137      DEC16 RP2
.org 0x450C
    BNE -12 ; graphics.c:138      BNE L_3
.org 0x450E
    POP16 RP3 ; graphics.c:139      POP16 RP3
.org 0x4510
    LDI16 RP0,0x860B ; graphics.c:141      LDI16 RP0,g_pixel_pair_1199
.org 0x4514
    LDI16 RP1,0x6156 ; graphics.c:142      LDI16 RP1,init_3
.org 0x4518
    LDI16 RP2,0x0004 ; graphics.c:143      LDI16 RP2,4
.org 0x451C
    PUSH16 RP3 ; graphics.c:144      PUSH16 RP3
.org 0x451E
    LDX R6,[RP1] ; graphics.c:146      LDX R6,[RP1]
.org 0x4520
    STX [RP0],R6 ; graphics.c:147      STX [RP0],R6
.org 0x4522
    INC16 RP0 ; graphics.c:148      INC16 RP0
.org 0x4524
    INC16 RP1 ; graphics.c:149      INC16 RP1
.org 0x4526
    DEC16 RP2 ; graphics.c:150      DEC16 RP2
.org 0x4528
    BNE -12 ; graphics.c:151      BNE L_4
.org 0x452A
    POP16 RP3 ; graphics.c:152      POP16 RP3
.org 0x452C
    LDI16 RP0,0x860F ; graphics.c:154      LDI16 RP0,c_74696C655F6D6170
.org 0x4530
    LDI16 RP1,0x615A ; graphics.c:155      LDI16 RP1,init_4
.org 0x4534
    LDI16 RP2,0x004C ; graphics.c:156      LDI16 RP2,76
.org 0x4538
    PUSH16 RP3 ; graphics.c:157      PUSH16 RP3
.org 0x453A
    LDX R6,[RP1] ; graphics.c:159      LDX R6,[RP1]
.org 0x453C
    STX [RP0],R6 ; graphics.c:160      STX [RP0],R6
.org 0x453E
    INC16 RP0 ; graphics.c:161      INC16 RP0
.org 0x4540
    INC16 RP1 ; graphics.c:162      INC16 RP1
.org 0x4542
    DEC16 RP2 ; graphics.c:163      DEC16 RP2
.org 0x4544
    BNE -12 ; graphics.c:164      BNE L_5
.org 0x4546
    POP16 RP3 ; graphics.c:165      POP16 RP3
.org 0x4548
    LDI16 RP0,0x865B ; graphics.c:167      LDI16 RP0,c_70616C65747465
.org 0x454C
    LDI16 RP1,0x61A6 ; graphics.c:168      LDI16 RP1,init_5
.org 0x4550
    LDI16 RP2,0x0020 ; graphics.c:169      LDI16 RP2,32
.org 0x4554
    PUSH16 RP3 ; graphics.c:170      PUSH16 RP3
.org 0x4556
    LDX R6,[RP1] ; graphics.c:172      LDX R6,[RP1]
.org 0x4558
    STX [RP0],R6 ; graphics.c:173      STX [RP0],R6
.org 0x455A
    INC16 RP0 ; graphics.c:174      INC16 RP0
.org 0x455C
    INC16 RP1 ; graphics.c:175      INC16 RP1
.org 0x455E
    DEC16 RP2 ; graphics.c:176      DEC16 RP2
.org 0x4560
    BNE -12 ; graphics.c:177      BNE L_6
.org 0x4562
    POP16 RP3 ; graphics.c:178      POP16 RP3
.org 0x4564
    LDI16 RP0,0x867B ; graphics.c:180      LDI16 RP0,g_shape_1311
.org 0x4568
    LDI16 RP1,0x61C6 ; graphics.c:181      LDI16 RP1,init_6
.org 0x456C
    LDI16 RP2,0x0008 ; graphics.c:182      LDI16 RP2,8
.org 0x4570
    PUSH16 RP3 ; graphics.c:183      PUSH16 RP3
.org 0x4572
    LDX R6,[RP1] ; graphics.c:185      LDX R6,[RP1]
.org 0x4574
    STX [RP0],R6 ; graphics.c:186      STX [RP0],R6
.org 0x4576
    INC16 RP0 ; graphics.c:187      INC16 RP0
.org 0x4578
    INC16 RP1 ; graphics.c:188      INC16 RP1
.org 0x457A
    DEC16 RP2 ; graphics.c:189      DEC16 RP2
.org 0x457C
    BNE -12 ; graphics.c:190      BNE L_7
.org 0x457E
    POP16 RP3 ; graphics.c:191      POP16 RP3
.org 0x4580
    LDI16 RP0,0x8683 ; graphics.c:193      LDI16 RP0,c_7469746C655F6368617273
.org 0x4584
    LDI16 RP1,0x61CE ; graphics.c:194      LDI16 RP1,init_7
.org 0x4588
    LDI16 RP2,0x000A ; graphics.c:195      LDI16 RP2,10
.org 0x458C
    PUSH16 RP3 ; graphics.c:196      PUSH16 RP3
.org 0x458E
    LDX R6,[RP1] ; graphics.c:198      LDX R6,[RP1]
.org 0x4590
    STX [RP0],R6 ; graphics.c:199      STX [RP0],R6
.org 0x4592
    INC16 RP0 ; graphics.c:200      INC16 RP0
.org 0x4594
    INC16 RP1 ; graphics.c:201      INC16 RP1
.org 0x4596
    DEC16 RP2 ; graphics.c:202      DEC16 RP2
.org 0x4598
    BNE -12 ; graphics.c:203      BNE L_8
.org 0x459A
    POP16 RP3 ; graphics.c:204      POP16 RP3
.org 0x459C
    LDI16 RP0,0x868D ; graphics.c:206      LDI16 RP0,c_7469746C655F726F7773
.org 0x45A0
    LDI16 RP1,0x61D8 ; graphics.c:207      LDI16 RP1,init_8
.org 0x45A4
    LDI16 RP2,0x003F ; graphics.c:208      LDI16 RP2,63
.org 0x45A8
    PUSH16 RP3 ; graphics.c:209      PUSH16 RP3
.org 0x45AA
    LDX R6,[RP1] ; graphics.c:211      LDX R6,[RP1]
.org 0x45AC
    STX [RP0],R6 ; graphics.c:212      STX [RP0],R6
.org 0x45AE
    INC16 RP0 ; graphics.c:213      INC16 RP0
.org 0x45B0
    INC16 RP1 ; graphics.c:214      INC16 RP1
.org 0x45B2
    DEC16 RP2 ; graphics.c:215      DEC16 RP2
.org 0x45B4
    BNE -12 ; graphics.c:216      BNE L_9
.org 0x45B6
    POP16 RP3 ; graphics.c:217      POP16 RP3
.org 0x45B8
    LDI16 RP0,0x86CC ; graphics.c:219      LDI16 RP0,c_636869636B656E5F736F75726365
.org 0x45BC
    LDI16 RP1,0x6217 ; graphics.c:220      LDI16 RP1,init_9
.org 0x45C0
    LDI16 RP2,0x0008 ; graphics.c:221      LDI16 RP2,8
.org 0x45C4
    PUSH16 RP3 ; graphics.c:222      PUSH16 RP3
.org 0x45C6
    LDX R6,[RP1] ; graphics.c:224      LDX R6,[RP1]
.org 0x45C8
    STX [RP0],R6 ; graphics.c:225      STX [RP0],R6
.org 0x45CA
    INC16 RP0 ; graphics.c:226      INC16 RP0
.org 0x45CC
    INC16 RP1 ; graphics.c:227      INC16 RP1
.org 0x45CE
    DEC16 RP2 ; graphics.c:228      DEC16 RP2
.org 0x45D0
    BNE -12 ; graphics.c:229      BNE L_10
.org 0x45D2
    POP16 RP3 ; graphics.c:230      POP16 RP3
.org 0x45D4
    LDI16 RP0,0x86D4 ; graphics.c:232      LDI16 RP0,c_636869636B656E5F636F6C6F7273
.org 0x45D8
    LDI16 RP1,0x621F ; graphics.c:233      LDI16 RP1,init_10
.org 0x45DC
    LDI16 RP2,0x0004 ; graphics.c:234      LDI16 RP2,4
.org 0x45E0
    PUSH16 RP3 ; graphics.c:235      PUSH16 RP3
.org 0x45E2
    LDX R6,[RP1] ; graphics.c:237      LDX R6,[RP1]
.org 0x45E4
    STX [RP0],R6 ; graphics.c:238      STX [RP0],R6
.org 0x45E6
    INC16 RP0 ; graphics.c:239      INC16 RP0
.org 0x45E8
    INC16 RP1 ; graphics.c:240      INC16 RP1
.org 0x45EA
    DEC16 RP2 ; graphics.c:241      DEC16 RP2
.org 0x45EC
    BNE -12 ; graphics.c:242      BNE L_11
.org 0x45EE
    POP16 RP3 ; graphics.c:243      POP16 RP3
.org 0x45F0
    LDI16 RP1,0x0008 ; graphics.c:244      LDI16 RP1,8
.org 0x45F4
    ADD16 RP3,RP1 ; graphics.c:245      ADD16 RP3,RP1
.org 0x45F6
    RET ; graphics.c:246      RET
.org 0x45F7
    LDI16 RP1,0x0008 ; graphics.c:250      LDI16 RP1,8
.org 0x45FB
    SUB16 RP3,RP1 ; graphics.c:251      SUB16 RP3,RP1
.org 0x45FD
    LDI16 RP1,0xA000 ; graphics.c:252      LDI16 RP1,0xA000
.org 0x4601
    CMP16 RP3,RP1 ; graphics.c:253      CMP16 RP3,RP1
.org 0x4603
    BHS +3 ; graphics.c:254      BHS +3
.org 0x4605
    JMP 0x5C9D ; graphics.c:255      JMP __frame_fault
.org 0x4608
    LDI16 RP0,0x0000 ; graphics.c:259      LDI16 RP0,0x0000
.org 0x460C
    LDI R1,0x00 ; graphics.c:260      LDI R1,0
.org 0x460F
    ST [0x8284],R0 ; graphics.c:261      ST [g_banner_on_296+0],R0
.org 0x4613
    LDI16 RP0,0x00FF ; graphics.c:262      LDI16 RP0,0x00FF
.org 0x4617
    LDI R1,0x00 ; graphics.c:263      LDI R1,0
.org 0x461A
    ST [0x8282],R0 ; graphics.c:264      ST [g_lastlevel_294+0],R0
.org 0x461E
    LDI16 RP0,0x00FF ; graphics.c:265      LDI16 RP0,0x00FF
.org 0x4622
    LDI R1,0x00 ; graphics.c:266      LDI R1,0
.org 0x4625
    ST [0x8283],R0 ; graphics.c:267      ST [g_lastlives_295+0],R0
.org 0x4629
    LDI16 RP0,0xFFFF ; graphics.c:268      LDI16 RP0,0xFFFF
.org 0x462D
    ST16 [0x8285],RP0 ; graphics.c:269      ST16 [g_lastscore_297+0],RP0
.org 0x4631
    LDI16 RP0,0x00FF ; graphics.c:270      LDI16 RP0,0x00FF
.org 0x4635
    LDI R1,0x00 ; graphics.c:271      LDI R1,0
.org 0x4638
    ST [0x8287],R0 ; graphics.c:272      ST [g_lastcombo_299+0],R0
.org 0x463C
    LDI16 RP0,0x00FF ; graphics.c:273      LDI16 RP0,0x00FF
.org 0x4640
    LDI R1,0x00 ; graphics.c:274      LDI R1,0
.org 0x4643
    ST [0x8288],R0 ; graphics.c:275      ST [g_lastmeter_300+0],R0
.org 0x4647
    LDI16 RP0,0x00FF ; graphics.c:276      LDI16 RP0,0x00FF
.org 0x464B
    LDI R1,0x00 ; graphics.c:277      LDI R1,0
.org 0x464E
    ST [0x8289],R0 ; graphics.c:278      ST [g_lastbonus_301+0],R0
.org 0x4652
    LDI16 RP0,0x0000 ; graphics.c:279      LDI16 RP0,0x0000
.org 0x4656
    LDI R1,0x00 ; graphics.c:280      LDI R1,0
.org 0x4659
    ST [0x828A],R0 ; graphics.c:281      ST [g_lastboss_302+0],R0
.org 0x465D
    LDI16 RP0,0x0000 ; graphics.c:282      LDI16 RP0,0x0000
.org 0x4661
    LDI R1,0x00 ; graphics.c:283      LDI R1,0
.org 0x4664
    ST [0x828B],R0 ; graphics.c:284      ST [g_lastwarning_303+0],R0
.org 0x4668
    LDI16 RP0,0x0000 ; graphics.c:286      LDI16 RP0,0x0000
.org 0x466C
    LDI R1,0x00 ; graphics.c:287      LDI R1,0
.org 0x466F
    STXI [RP3+0],R0 ; graphics.c:288      STXI [RP3+0],R0
.org 0x4672
    LDXI R0,[RP3+0] ; graphics.c:290      LDXI R0,[RP3+0]
.org 0x4675
    LDI R1,0x00 ; graphics.c:291      LDI R1,0
.org 0x4678
    LDI16 RP1,0x002A ; graphics.c:292      LDI16 RP1,0x002A
.org 0x467C
    CMP16 RP0,RP1 ; graphics.c:293      CMP16 RP0,RP1
.org 0x467E
    BGE +45 ; graphics.c:294      BGE L_19
.org 0x4680
    LDI16 RP0,0x8258 ; graphics.c:296      LDI16 RP0,g_oldon_252
.org 0x4684
    LDXI R2,[RP3+0] ; graphics.c:297      LDXI R2,[RP3+0]
.org 0x4687
    LDI R3,0x00 ; graphics.c:298      LDI R3,0
.org 0x468A
    ADD16 RP0,RP1 ; graphics.c:299      ADD16 RP0,RP1
.org 0x468C
    PUSH16 RP0 ; graphics.c:300      PUSH16 RP0
.org 0x468E
    LDI16 RP0,0x0000 ; graphics.c:301      LDI16 RP0,0x0000
.org 0x4692
    LDI R1,0x00 ; graphics.c:302      LDI R1,0
.org 0x4695
    POP16 RP1 ; graphics.c:303      POP16 RP1
.org 0x4697
    STX [RP1],R0 ; graphics.c:304      STX [RP1],R0
.org 0x4699
    LDXI R0,[RP3+0] ; graphics.c:306      LDXI R0,[RP3+0]
.org 0x469C
    LDI R1,0x00 ; graphics.c:307      LDI R1,0
.org 0x469F
    MOV16 RP2,RP0 ; graphics.c:308      MOV16 RP2,RP0
.org 0x46A1
    INC16 RP0 ; graphics.c:309      INC16 RP0
.org 0x46A3
    LDI R1,0x00 ; graphics.c:310      LDI R1,0
.org 0x46A6
    STXI [RP3+0],R0 ; graphics.c:311      STXI [RP3+0],R0
.org 0x46A9
    MOV16 RP0,RP2 ; graphics.c:312      MOV16 RP0,RP2
.org 0x46AB
    JR -59 ; graphics.c:313      JR L_17
.org 0x46AD
    CALL 0x6AD7 ; graphics.c:317      CALL c_67726170686963735F75706C6F6164
.org 0x46B0
    CALL 0x6B09 ; graphics.c:318      CALL c_626F73735F75706C6F6164
.org 0x46B3
    LDI16 RP0,0x0000 ; graphics.c:320      LDI16 RP0,0
.org 0x46B7
    LDI16 RP1,0x0008 ; graphics.c:322      LDI16 RP1,8
.org 0x46BB
    ADD16 RP3,RP1 ; graphics.c:323      ADD16 RP3,RP1
.org 0x46BD
    RET ; graphics.c:324      RET
.org 0x46BE
    LDI16 RP1,0x0010 ; graphics.c:328      LDI16 RP1,16
.org 0x46C2
    SUB16 RP3,RP1 ; graphics.c:329      SUB16 RP3,RP1
.org 0x46C4
    LDI16 RP1,0xA000 ; graphics.c:330      LDI16 RP1,0xA000
.org 0x46C8
    CMP16 RP3,RP1 ; graphics.c:331      CMP16 RP3,RP1
.org 0x46CA
    BHS +3 ; graphics.c:332      BHS +3
.org 0x46CC
    JMP 0x5C9D ; graphics.c:333      JMP __frame_fault
.org 0x46CF
    LDS16 RP0,[SP+10] ; graphics.c:334      LDS16 RP0,[SP+10]
.org 0x46D2
    STXI [RP3+0],R0 ; graphics.c:335      STXI [RP3+0],R0
.org 0x46D5
    LDS16 RP0,[SP+8] ; graphics.c:336      LDS16 RP0,[SP+8]
.org 0x46D8
    STXI16 [RP3+1],RP0 ; graphics.c:337      STXI16 [RP3+1],RP0
.org 0x46DB
    LDS16 RP0,[SP+6] ; graphics.c:338      LDS16 RP0,[SP+6]
.org 0x46DE
    STXI16 [RP3+3],RP0 ; graphics.c:339      STXI16 [RP3+3],RP0
.org 0x46E1
    LDS16 RP0,[SP+4] ; graphics.c:340      LDS16 RP0,[SP+4]
.org 0x46E4
    STXI16 [RP3+5],RP0 ; graphics.c:341      STXI16 [RP3+5],RP0
.org 0x46E7
    LDS16 RP0,[SP+2] ; graphics.c:342      LDS16 RP0,[SP+2]
.org 0x46EA
    STXI [RP3+7],R0 ; graphics.c:343      STXI [RP3+7],R0
.org 0x46ED
    LDI16 RP0,0x0021 ; graphics.c:346      LDI16 RP0,0x0021
.org 0x46F1
    LDXI R2,[RP3+0] ; graphics.c:347      LDXI R2,[RP3+0]
.org 0x46F4
    LDI R3,0x00 ; graphics.c:348      LDI R3,0
.org 0x46F7
    ADD16 RP0,RP1 ; graphics.c:349      ADD16 RP0,RP1
.org 0x46F9
    LDI R1,0x00 ; graphics.c:350      LDI R1,0
.org 0x46FC
    PUSH16 RP0 ; graphics.c:351      PUSH16 RP0
.org 0x46FE
    LDXI16 RP0,[RP3+1] ; graphics.c:352      LDXI16 RP0,[RP3+1]
.org 0x4701
    PUSH16 RP0 ; graphics.c:353      PUSH16 RP0
.org 0x4703
    LDXI16 RP0,[RP3+3] ; graphics.c:354      LDXI16 RP0,[RP3+3]
.org 0x4706
    PUSH16 RP0 ; graphics.c:355      PUSH16 RP0
.org 0x4708
    LDXI16 RP0,[RP3+5] ; graphics.c:356      LDXI16 RP0,[RP3+5]
.org 0x470B
    PUSH16 RP0 ; graphics.c:357      PUSH16 RP0
.org 0x470D
    LDXI R0,[RP3+7] ; graphics.c:358      LDXI R0,[RP3+7]
.org 0x4710
    LDI R1,0x00 ; graphics.c:359      LDI R1,0
.org 0x4713
    LDI R1,0x00 ; graphics.c:360      LDI R1,0
.org 0x4716
    PUSH16 RP0 ; graphics.c:361      PUSH16 RP0
.org 0x4718
    CALL 0x50F6 ; graphics.c:362      CALL fn_sprite_78
.org 0x471B
    ADJSP +10 ; graphics.c:363      ADJSP +10
.org 0x471D
    LDI16 RP0,0x0000 ; graphics.c:365      LDI16 RP0,0
.org 0x4721
    LDI16 RP1,0x0010 ; graphics.c:367      LDI16 RP1,16
.org 0x4725
    ADD16 RP3,RP1 ; graphics.c:368      ADD16 RP3,RP1
.org 0x4727
    RET ; graphics.c:369      RET
.org 0x4728
    LDI16 RP1,0x0008 ; graphics.c:373      LDI16 RP1,8
.org 0x472C
    SUB16 RP3,RP1 ; graphics.c:374      SUB16 RP3,RP1
.org 0x472E
    LDI16 RP1,0xA000 ; graphics.c:375      LDI16 RP1,0xA000
.org 0x4732
    CMP16 RP3,RP1 ; graphics.c:376      CMP16 RP3,RP1
.org 0x4734
    BHS +3 ; graphics.c:377      BHS +3
.org 0x4736
    JMP 0x5C9D ; graphics.c:378      JMP __frame_fault
.org 0x4739
    LDS16 RP0,[SP+2] ; graphics.c:379      LDS16 RP0,[SP+2]
.org 0x473C
    STXI [RP3+0],R0 ; graphics.c:380      STXI [RP3+0],R0
.org 0x473F
    LDXI R0,[RP3+0] ; graphics.c:383      LDXI R0,[RP3+0]
.org 0x4742
    LDI R1,0x00 ; graphics.c:384      LDI R1,0
.org 0x4745
    LD R2,[0x8284] ; graphics.c:385      LD R2,[g_banner_on_296]
.org 0x4749
    LDI R3,0x00 ; graphics.c:386      LDI R3,0
.org 0x474C
    CMP16 RP0,RP1 ; graphics.c:387      CMP16 RP0,RP1
.org 0x474E
    BNE +6 ; graphics.c:388      BNE L_26
.org 0x4750
    LDI16 RP0,0x0000 ; graphics.c:390      LDI16 RP0,0
.org 0x4754
    JR +33 ; graphics.c:391      JR L_23
.org 0x4756
    LDXI R0,[RP3+0] ; graphics.c:393      LDXI R0,[RP3+0]
.org 0x4759
    LDI R1,0x00 ; graphics.c:394      LDI R1,0
.org 0x475C
    LDI R1,0x00 ; graphics.c:395      LDI R1,0
.org 0x475F
    ST [0x8284],R0 ; graphics.c:396      ST [g_banner_on_296+0],R0
.org 0x4763
    LDXI R0,[RP3+0] ; graphics.c:397      LDXI R0,[RP3+0]
.org 0x4766
    LDI R1,0x00 ; graphics.c:398      LDI R1,0
.org 0x4769
    LDI R1,0x00 ; graphics.c:399      LDI R1,0
.org 0x476C
    PUSH16 RP0 ; graphics.c:400      PUSH16 RP0
.org 0x476E
    CALL 0x6B13 ; graphics.c:401      CALL c_62616E6E65725F72656E646572
.org 0x4771
    ADJSP +2 ; graphics.c:402      ADJSP +2
.org 0x4773
    LDI16 RP0,0x0000 ; graphics.c:404      LDI16 RP0,0
.org 0x4777
    LDI16 RP1,0x0008 ; graphics.c:406      LDI16 RP1,8
.org 0x477B
    ADD16 RP3,RP1 ; graphics.c:407      ADD16 RP3,RP1
.org 0x477D
    RET ; graphics.c:408      RET
.org 0x477E
    LDI16 RP1,0x0010 ; graphics.c:412      LDI16 RP1,16
.org 0x4782
    SUB16 RP3,RP1 ; graphics.c:413      SUB16 RP3,RP1
.org 0x4784
    LDI16 RP1,0xA000 ; graphics.c:414      LDI16 RP1,0xA000
.org 0x4788
    CMP16 RP3,RP1 ; graphics.c:415      CMP16 RP3,RP1
.org 0x478A
    BHS +3 ; graphics.c:416      BHS +3
.org 0x478C
    JMP 0x5C9D ; graphics.c:417      JMP __frame_fault
.org 0x478F
    LDI16 RP0,0x0000 ; graphics.c:422      LDI16 RP0,0x0000
.org 0x4793
    LDI R1,0x00 ; graphics.c:423      LDI R1,0
.org 0x4796
    STXI [RP3+0],R0 ; graphics.c:424      STXI [RP3+0],R0
.org 0x4799
    LDXI R0,[RP3+0] ; graphics.c:426      LDXI R0,[RP3+0]
.org 0x479C
    LDI R1,0x00 ; graphics.c:427      LDI R1,0
.org 0x479F
    LDI16 RP1,0x000C ; graphics.c:428      LDI16 RP1,0x000C
.org 0x47A3
    CMP16 RP0,RP1 ; graphics.c:429      CMP16 RP0,RP1
.org 0x47A5
    BLT +3 ; graphics.c:430      BLT +3
.org 0x47A7
    JMP 0x4986 ; graphics.c:431      JMP L_36
.org 0x47AA
    LD R0,[0x8028] ; graphics.c:433      LD R0,[c_626F73735F6870]
.org 0x47AE
    LDI R1,0x00 ; graphics.c:434      LDI R1,0
.org 0x47B1
    OR R0,R1 ; graphics.c:435      OR R0,R1
.org 0x47B3
    BEQ +34 ; graphics.c:436      BEQ L_40
.org 0x47B5
    LDXI R0,[RP3+0] ; graphics.c:438      LDXI R0,[RP3+0]
.org 0x47B8
    LDI R1,0x00 ; graphics.c:439      LDI R1,0
.org 0x47BB
    LDI16 RP1,0x0004 ; graphics.c:440      LDI16 RP1,0x0004
.org 0x47BF
    CMP16 RP0,RP1 ; graphics.c:441      CMP16 RP0,RP1
.org 0x47C1
    LDI16 RP0,0x0001 ; graphics.c:442      LDI16 RP0,1
.org 0x47C5
    BLT +4 ; graphics.c:443      BLT +4
.org 0x47C7
    LDI16 RP0,0x0000 ; graphics.c:444      LDI16 RP0,0
.org 0x47CB
    OR R0,R1 ; graphics.c:445      OR R0,R1
.org 0x47CD
    LDI16 RP0,0x0000 ; graphics.c:446      LDI16 RP0,0
.org 0x47D1
    BEQ +2 ; graphics.c:447      BEQ +2
.org 0x47D3
    INC16 RP0 ; graphics.c:448      INC16 RP0
.org 0x47D5
    JR +4 ; graphics.c:449      JR L_41
.org 0x47D7
    LDI16 RP0,0x0000 ; graphics.c:451      LDI16 RP0,0
.org 0x47DB
    OR R0,R1 ; graphics.c:453      OR R0,R1
.org 0x47DD
    BNE +3 ; graphics.c:454      BNE +3
.org 0x47DF
    JMP 0x4862 ; graphics.c:455      JMP L_38
.org 0x47E2
    LDXI R0,[RP3+0] ; graphics.c:456      LDXI R0,[RP3+0]
.org 0x47E5
    LDI R1,0x00 ; graphics.c:457      LDI R1,0
.org 0x47E8
    LDI R1,0x00 ; graphics.c:458      LDI R1,0
.org 0x47EB
    PUSH16 RP0 ; graphics.c:459      PUSH16 RP0
.org 0x47ED
    LD16 RP0,[0x802D] ; graphics.c:460      LD16 RP0,[c_626F73735F78]
.org 0x47F1
    PUSH16 RP0 ; graphics.c:461      PUSH16 RP0
.org 0x47F3
    LDXI R0,[RP3+0] ; graphics.c:462      LDXI R0,[RP3+0]
.org 0x47F6
    LDI R1,0x00 ; graphics.c:463      LDI R1,0
.org 0x47F9
    ANDI R0,0x01 ; graphics.c:464      ANDI R0,1
.org 0x47FC
    LDI R1,0x00 ; graphics.c:465      LDI R1,0
.org 0x47FF
    LDI R2,0x04 ; graphics.c:466      LDI R2,4
.org 0x4802
    SHL R0 ; graphics.c:468      SHL R0
.org 0x4804
    RCL R1 ; graphics.c:469      RCL R1
.org 0x4806
    DEC R2 ; graphics.c:470      DEC R2
.org 0x4808
    BNE -8 ; graphics.c:471      BNE L_43
.org 0x480A
    MOV16 RP1,RP0 ; graphics.c:472      MOV16 RP1,RP0
.org 0x480C
    POP16 RP0 ; graphics.c:473      POP16 RP0
.org 0x480E
    ADD16 RP0,RP1 ; graphics.c:474      ADD16 RP0,RP1
.org 0x4810
    PUSH16 RP0 ; graphics.c:475      PUSH16 RP0
.org 0x4812
    LD16 RP0,[0x802F] ; graphics.c:476      LD16 RP0,[c_626F73735F79]
.org 0x4816
    PUSH16 RP0 ; graphics.c:477      PUSH16 RP0
.org 0x4818
    LDXI R0,[RP3+0] ; graphics.c:478      LDXI R0,[RP3+0]
.org 0x481B
    LDI R1,0x00 ; graphics.c:479      LDI R1,0
.org 0x481E
    SAR R1 ; graphics.c:480      SAR R1
.org 0x4820
    RCR R0 ; graphics.c:481      RCR R0
.org 0x4822
    LDI R2,0x04 ; graphics.c:482      LDI R2,4
.org 0x4825
    SHL R0 ; graphics.c:484      SHL R0
.org 0x4827
    RCL R1 ; graphics.c:485      RCL R1
.org 0x4829
    DEC R2 ; graphics.c:486      DEC R2
.org 0x482B
    BNE -8 ; graphics.c:487      BNE L_44
.org 0x482D
    MOV16 RP1,RP0 ; graphics.c:488      MOV16 RP1,RP0
.org 0x482F
    POP16 RP0 ; graphics.c:489      POP16 RP0
.org 0x4831
    ADD16 RP0,RP1 ; graphics.c:490      ADD16 RP0,RP1
.org 0x4833
    PUSH16 RP0 ; graphics.c:491      PUSH16 RP0
.org 0x4835
    LDI16 RP0,0x8068 ; graphics.c:492      LDI16 RP0,0x8068
.org 0x4839
    PUSH16 RP0 ; graphics.c:493      PUSH16 RP0
.org 0x483B
    LDXI R0,[RP3+0] ; graphics.c:494      LDXI R0,[RP3+0]
.org 0x483E
    LDI R1,0x00 ; graphics.c:495      LDI R1,0
.org 0x4841
    SHL R0 ; graphics.c:496      SHL R0
.org 0x4843
    RCL R1 ; graphics.c:497      RCL R1
.org 0x4845
    SHL R0 ; graphics.c:498      SHL R0
.org 0x4847
    RCL R1 ; graphics.c:499      RCL R1
.org 0x4849
    MOV16 RP1,RP0 ; graphics.c:500      MOV16 RP1,RP0
.org 0x484B
    POP16 RP0 ; graphics.c:501      POP16 RP0
.org 0x484D
    ADD16 RP0,RP1 ; graphics.c:502      ADD16 RP0,RP1
.org 0x484F
    PUSH16 RP0 ; graphics.c:503      PUSH16 RP0
.org 0x4851
    LDI16 RP0,0x0003 ; graphics.c:504      LDI16 RP0,0x0003
.org 0x4855
    LDI R1,0x00 ; graphics.c:505      LDI R1,0
.org 0x4858
    PUSH16 RP0 ; graphics.c:506      PUSH16 RP0
.org 0x485A
    CALL 0x50F6 ; graphics.c:507      CALL fn_sprite_78
.org 0x485D
    ADJSP +10 ; graphics.c:508      ADJSP +10
.org 0x485F
    JMP 0x4971 ; graphics.c:509      JMP L_35
.org 0x4862
    LDI16 RP0,0x806C ; graphics.c:513      LDI16 RP0,c_636869636B656E73
.org 0x4866
    LDXI R2,[RP3+0] ; graphics.c:514      LDXI R2,[RP3+0]
.org 0x4869
    LDI R3,0x00 ; graphics.c:515      LDI R3,0
.org 0x486C
    ADD16 RP1,RP1 ; graphics.c:516      ADD16 RP1,RP1
.org 0x486E
    ADD16 RP1,RP1 ; graphics.c:517      ADD16 RP1,RP1
.org 0x4870
    ADD16 RP1,RP1 ; graphics.c:518      ADD16 RP1,RP1
.org 0x4872
    ADD16 RP0,RP1 ; graphics.c:519      ADD16 RP0,RP1
.org 0x4874
    LDI16 RP1,0x0006 ; graphics.c:520      LDI16 RP1,6
.org 0x4878
    ADD16 RP0,RP1 ; graphics.c:521      ADD16 RP0,RP1
.org 0x487A
    LDX R0,[RP0] ; graphics.c:522      LDX R0,[RP0]
.org 0x487C
    LDI R1,0x00 ; graphics.c:523      LDI R1,0
.org 0x487F
    OR R0,R1 ; graphics.c:524      OR R0,R1
.org 0x4881
    BEQ +92 ; graphics.c:525      BEQ L_45
.org 0x4883
    LDI16 RP0,0x8048 ; graphics.c:527      LDI16 RP0,0x8048
.org 0x4887
    PUSH16 RP0 ; graphics.c:528      PUSH16 RP0
.org 0x4889
    LDI16 RP0,0x806C ; graphics.c:529      LDI16 RP0,c_636869636B656E73
.org 0x488D
    LDXI R2,[RP3+0] ; graphics.c:530      LDXI R2,[RP3+0]
.org 0x4890
    LDI R3,0x00 ; graphics.c:531      LDI R3,0
.org 0x4893
    ADD16 RP1,RP1 ; graphics.c:532      ADD16 RP1,RP1
.org 0x4895
    ADD16 RP1,RP1 ; graphics.c:533      ADD16 RP1,RP1
.org 0x4897
    ADD16 RP1,RP1 ; graphics.c:534      ADD16 RP1,RP1
.org 0x4899
    ADD16 RP0,RP1 ; graphics.c:535      ADD16 RP0,RP1
.org 0x489B
    LDI16 RP1,0x0006 ; graphics.c:536      LDI16 RP1,6
.org 0x489F
    ADD16 RP0,RP1 ; graphics.c:537      ADD16 RP0,RP1
.org 0x48A1
    LDX R0,[RP0] ; graphics.c:538      LDX R0,[RP0]
.org 0x48A3
    LDI R1,0x00 ; graphics.c:539      LDI R1,0
.org 0x48A6
    DEC16 RP0 ; graphics.c:540      DEC16 RP0
.org 0x48A8
    SHL R0 ; graphics.c:541      SHL R0
.org 0x48AA
    RCL R1 ; graphics.c:542      RCL R1
.org 0x48AC
    SHL R0 ; graphics.c:543      SHL R0
.org 0x48AE
    RCL R1 ; graphics.c:544      RCL R1
.org 0x48B0
    SHL R0 ; graphics.c:545      SHL R0
.org 0x48B2
    RCL R1 ; graphics.c:546      RCL R1
.org 0x48B4
    MOV16 RP1,RP0 ; graphics.c:547      MOV16 RP1,RP0
.org 0x48B6
    POP16 RP0 ; graphics.c:548      POP16 RP0
.org 0x48B8
    ADD16 RP0,RP1 ; graphics.c:549      ADD16 RP0,RP1
.org 0x48BA
    PUSH16 RP0 ; graphics.c:550      PUSH16 RP0
.org 0x48BC
    LD16 RP0,[0x814F] ; graphics.c:551      LD16 RP0,[c_7469636B]
.org 0x48C0
    ANDI R0,0x08 ; graphics.c:552      ANDI R0,8
.org 0x48C3
    LDI R1,0x00 ; graphics.c:553      LDI R1,0
.org 0x48C6
    OR R0,R1 ; graphics.c:554      OR R0,R1
.org 0x48C8
    BEQ +6 ; graphics.c:555      BEQ L_47
.org 0x48CA
    LDI16 RP0,0x0004 ; graphics.c:557      LDI16 RP0,0x0004
.org 0x48CE
    JR +4 ; graphics.c:558      JR L_48
.org 0x48D0
    LDI16 RP0,0x0000 ; graphics.c:560      LDI16 RP0,0x0000
.org 0x48D4
    MOV16 RP1,RP0 ; graphics.c:562      MOV16 RP1,RP0
.org 0x48D6
    POP16 RP0 ; graphics.c:563      POP16 RP0
.org 0x48D8
    ADD16 RP0,RP1 ; graphics.c:564      ADD16 RP0,RP1
.org 0x48DA
    STXI16 [RP3+1],RP0 ; graphics.c:565      STXI16 [RP3+1],RP0
.org 0x48DD
    JR +27 ; graphics.c:566      JR L_46
.org 0x48DF
    LD16 RP0,[0x814F] ; graphics.c:569      LD16 RP0,[c_7469636B]
.org 0x48E3
    ANDI R0,0x08 ; graphics.c:570      ANDI R0,8
.org 0x48E6
    LDI R1,0x00 ; graphics.c:571      LDI R1,0
.org 0x48E9
    OR R0,R1 ; graphics.c:572      OR R0,R1
.org 0x48EB
    BEQ +6 ; graphics.c:573      BEQ L_49
.org 0x48ED
    LDI16 RP0,0x8010 ; graphics.c:575      LDI16 RP0,0x8010
.org 0x48F1
    JR +4 ; graphics.c:576      JR L_50
.org 0x48F3
    LDI16 RP0,0x8008 ; graphics.c:578      LDI16 RP0,0x8008
.org 0x48F7
    STXI16 [RP3+1],RP0 ; graphics.c:580      STXI16 [RP3+1],RP0
.org 0x48FA
    LDXI R0,[RP3+0] ; graphics.c:583      LDXI R0,[RP3+0]
.org 0x48FD
    LDI R1,0x00 ; graphics.c:584      LDI R1,0
.org 0x4900
    LDI R1,0x00 ; graphics.c:585      LDI R1,0
.org 0x4903
    PUSH16 RP0 ; graphics.c:586      PUSH16 RP0
.org 0x4905
    LDI16 RP0,0x806C ; graphics.c:587      LDI16 RP0,c_636869636B656E73
.org 0x4909
    LDXI R2,[RP3+0] ; graphics.c:588      LDXI R2,[RP3+0]
.org 0x490C
    LDI R3,0x00 ; graphics.c:589      LDI R3,0
.org 0x490F
    ADD16 RP1,RP1 ; graphics.c:590      ADD16 RP1,RP1
.org 0x4911
    ADD16 RP1,RP1 ; graphics.c:591      ADD16 RP1,RP1
.org 0x4913
    ADD16 RP1,RP1 ; graphics.c:592      ADD16 RP1,RP1
.org 0x4915
    ADD16 RP0,RP1 ; graphics.c:593      ADD16 RP0,RP1
.org 0x4917
    LDX16 RP0,[RP0] ; graphics.c:594      LDX16 RP0,[RP0]
.org 0x4919
    PUSH16 RP0 ; graphics.c:595      PUSH16 RP0
.org 0x491B
    LDI16 RP0,0x806C ; graphics.c:596      LDI16 RP0,c_636869636B656E73
.org 0x491F
    LDXI R2,[RP3+0] ; graphics.c:597      LDXI R2,[RP3+0]
.org 0x4922
    LDI R3,0x00 ; graphics.c:598      LDI R3,0
.org 0x4925
    ADD16 RP1,RP1 ; graphics.c:599      ADD16 RP1,RP1
.org 0x4927
    ADD16 RP1,RP1 ; graphics.c:600      ADD16 RP1,RP1
.org 0x4929
    ADD16 RP1,RP1 ; graphics.c:601      ADD16 RP1,RP1
.org 0x492B
    ADD16 RP0,RP1 ; graphics.c:602      ADD16 RP0,RP1
.org 0x492D
    LDI16 RP1,0x0002 ; graphics.c:603      LDI16 RP1,2
.org 0x4931
    ADD16 RP0,RP1 ; graphics.c:604      ADD16 RP0,RP1
.org 0x4933
    LDX16 RP0,[RP0] ; graphics.c:605      LDX16 RP0,[RP0]
.org 0x4935
    PUSH16 RP0 ; graphics.c:606      PUSH16 RP0
.org 0x4937
    LDXI16 RP0,[RP3+1] ; graphics.c:607      LDXI16 RP0,[RP3+1]
.org 0x493A
    PUSH16 RP0 ; graphics.c:608      PUSH16 RP0
.org 0x493C
    LDI16 RP0,0x806C ; graphics.c:609      LDI16 RP0,c_636869636B656E73
.org 0x4940
    LDXI R2,[RP3+0] ; graphics.c:610      LDXI R2,[RP3+0]
.org 0x4943
    LDI R3,0x00 ; graphics.c:611      LDI R3,0
.org 0x4946
    ADD16 RP1,RP1 ; graphics.c:612      ADD16 RP1,RP1
.org 0x4948
    ADD16 RP1,RP1 ; graphics.c:613      ADD16 RP1,RP1
.org 0x494A
    ADD16 RP1,RP1 ; graphics.c:614      ADD16 RP1,RP1
.org 0x494C
    ADD16 RP0,RP1 ; graphics.c:615      ADD16 RP0,RP1
.org 0x494E
    LDI16 RP1,0x0004 ; graphics.c:616      LDI16 RP1,4
.org 0x4952
    ADD16 RP0,RP1 ; graphics.c:617      ADD16 RP0,RP1
.org 0x4954
    LDX R0,[RP0] ; graphics.c:618      LDX R0,[RP0]
.org 0x4956
    LDI R1,0x00 ; graphics.c:619      LDI R1,0
.org 0x4959
    OR R0,R1 ; graphics.c:620      OR R0,R1
.org 0x495B
    BEQ +6 ; graphics.c:621      BEQ L_51
.org 0x495D
    LDI16 RP0,0x0003 ; graphics.c:623      LDI16 RP0,0x0003
.org 0x4961
    JR +4 ; graphics.c:624      JR L_52
.org 0x4963
    LDI16 RP0,0x0000 ; graphics.c:626      LDI16 RP0,0x0000
.org 0x4967
    LDI R1,0x00 ; graphics.c:628      LDI R1,0
.org 0x496A
    PUSH16 RP0 ; graphics.c:629      PUSH16 RP0
.org 0x496C
    CALL 0x50F6 ; graphics.c:630      CALL fn_sprite_78
.org 0x496F
    ADJSP +10 ; graphics.c:631      ADJSP +10
.org 0x4971
    LDXI R0,[RP3+0] ; graphics.c:635      LDXI R0,[RP3+0]
.org 0x4974
    LDI R1,0x00 ; graphics.c:636      LDI R1,0
.org 0x4977
    MOV16 RP2,RP0 ; graphics.c:637      MOV16 RP2,RP0
.org 0x4979
    INC16 RP0 ; graphics.c:638      INC16 RP0
.org 0x497B
    LDI R1,0x00 ; graphics.c:639      LDI R1,0
.org 0x497E
    STXI [RP3+0],R0 ; graphics.c:640      STXI [RP3+0],R0
.org 0x4981
    MOV16 RP0,RP2 ; graphics.c:641      MOV16 RP0,RP2
.org 0x4983
    JMP 0x4799 ; graphics.c:642      JMP L_34
.org 0x4986
    LDI16 RP0,0x000C ; graphics.c:646      LDI16 RP0,0x000C
.org 0x498A
    LDI R1,0x00 ; graphics.c:647      LDI R1,0
.org 0x498D
    PUSH16 RP0 ; graphics.c:648      PUSH16 RP0
.org 0x498F
    LD16 RP0,[0x8144] ; graphics.c:649      LD16 RP0,[c_706C617965725F78]
.org 0x4993
    PUSH16 RP0 ; graphics.c:650      PUSH16 RP0
.org 0x4995
    LDI16 RP0,0x00CE ; graphics.c:651      LDI16 RP0,0x00CE
.org 0x4999
    PUSH16 RP0 ; graphics.c:652      PUSH16 RP0
.org 0x499B
    LD16 RP0,[0x814F] ; graphics.c:653      LD16 RP0,[c_7469636B]
.org 0x499F
    ANDI R0,0x04 ; graphics.c:654      ANDI R0,4
.org 0x49A2
    LDI R1,0x00 ; graphics.c:655      LDI R1,0
.org 0x49A5
    OR R0,R1 ; graphics.c:656      OR R0,R1
.org 0x49A7
    BEQ +6 ; graphics.c:657      BEQ L_53
.org 0x49A9
    LDI16 RP0,0x8014 ; graphics.c:659      LDI16 RP0,0x8014
.org 0x49AD
    JR +4 ; graphics.c:660      JR L_54
.org 0x49AF
    LDI16 RP0,0x800C ; graphics.c:662      LDI16 RP0,0x800C
.org 0x49B3
    PUSH16 RP0 ; graphics.c:664      PUSH16 RP0
.org 0x49B5
    LD R0,[0x8149] ; graphics.c:665      LD R0,[c_6D6F6465]
.org 0x49B9
    LDI R1,0x00 ; graphics.c:666      LDI R1,0
.org 0x49BC
    LDI16 RP1,0x0001 ; graphics.c:667      LDI16 RP1,0x0001
.org 0x49C0
    CMP16 RP0,RP1 ; graphics.c:668      CMP16 RP0,RP1
.org 0x49C2
    BEQ +35 ; graphics.c:669      BEQ L_59
.org 0x49C4
    LD R0,[0x8149] ; graphics.c:671      LD R0,[c_6D6F6465]
.org 0x49C8
    LDI R1,0x00 ; graphics.c:672      LDI R1,0
.org 0x49CB
    LDI16 RP1,0x0004 ; graphics.c:673      LDI16 RP1,0x0004
.org 0x49CF
    CMP16 RP0,RP1 ; graphics.c:674      CMP16 RP0,RP1
.org 0x49D1
    LDI16 RP0,0x0001 ; graphics.c:675      LDI16 RP0,1
.org 0x49D5
    BEQ +4 ; graphics.c:676      BEQ +4
.org 0x49D7
    LDI16 RP0,0x0000 ; graphics.c:677      LDI16 RP0,0
.org 0x49DB
    OR R0,R1 ; graphics.c:678      OR R0,R1
.org 0x49DD
    LDI16 RP0,0x0000 ; graphics.c:679      LDI16 RP0,0
.org 0x49E1
    BEQ +2 ; graphics.c:680      BEQ +2
.org 0x49E3
    INC16 RP0 ; graphics.c:681      INC16 RP0
.org 0x49E5
    JR +4 ; graphics.c:682      JR L_60
.org 0x49E7
    LDI16 RP0,0x0001 ; graphics.c:684      LDI16 RP0,1
.org 0x49EB
    OR R0,R1 ; graphics.c:686      OR R0,R1
.org 0x49ED
    BEQ +86 ; graphics.c:687      BEQ L_57
.org 0x49EF
    LD R0,[0x814A] ; graphics.c:689      LD R0,[c_696E76756C6E]
.org 0x49F3
    LDI R1,0x00 ; graphics.c:690      LDI R1,0
.org 0x49F6
    OR R0,R1 ; graphics.c:691      OR R0,R1
.org 0x49F8
    LDI16 RP0,0x0000 ; graphics.c:692      LDI16 RP0,0
.org 0x49FC
    BNE +2 ; graphics.c:693      BNE +2
.org 0x49FE
    INC16 RP0 ; graphics.c:694      INC16 RP0
.org 0x4A00
    OR R0,R1 ; graphics.c:695      OR R0,R1
.org 0x4A02
    BNE +22 ; graphics.c:696      BNE L_63
.org 0x4A04
    LD16 RP0,[0x814F] ; graphics.c:698      LD16 RP0,[c_7469636B]
.org 0x4A08
    ANDI R0,0x02 ; graphics.c:699      ANDI R0,2
.org 0x4A0B
    LDI R1,0x00 ; graphics.c:700      LDI R1,0
.org 0x4A0E
    OR R0,R1 ; graphics.c:701      OR R0,R1
.org 0x4A10
    LDI16 RP0,0x0000 ; graphics.c:702      LDI16 RP0,0
.org 0x4A14
    BEQ +2 ; graphics.c:703      BEQ +2
.org 0x4A16
    INC16 RP0 ; graphics.c:704      INC16 RP0
.org 0x4A18
    JR +4 ; graphics.c:705      JR L_64
.org 0x4A1A
    LDI16 RP0,0x0001 ; graphics.c:707      LDI16 RP0,1
.org 0x4A1E
    OR R0,R1 ; graphics.c:709      OR R0,R1
.org 0x4A20
    BNE +19 ; graphics.c:710      BNE L_61
.org 0x4A22
    LD R0,[0x8151] ; graphics.c:712      LD R0,[c_7472616E736974696F6E]
.org 0x4A26
    LDI R1,0x00 ; graphics.c:713      LDI R1,0
.org 0x4A29
    OR R0,R1 ; graphics.c:714      OR R0,R1
.org 0x4A2B
    LDI16 RP0,0x0000 ; graphics.c:715      LDI16 RP0,0
.org 0x4A2F
    BEQ +2 ; graphics.c:716      BEQ +2
.org 0x4A31
    INC16 RP0 ; graphics.c:717      INC16 RP0
.org 0x4A33
    JR +4 ; graphics.c:718      JR L_62
.org 0x4A35
    LDI16 RP0,0x0001 ; graphics.c:720      LDI16 RP0,1
.org 0x4A39
    OR R0,R1 ; graphics.c:722      OR R0,R1
.org 0x4A3B
    LDI16 RP0,0x0000 ; graphics.c:723      LDI16 RP0,0
.org 0x4A3F
    BEQ +2 ; graphics.c:724      BEQ +2
.org 0x4A41
    INC16 RP0 ; graphics.c:725      INC16 RP0
.org 0x4A43
    JR +4 ; graphics.c:726      JR L_58
.org 0x4A45
    LDI16 RP0,0x0000 ; graphics.c:728      LDI16 RP0,0
.org 0x4A49
    OR R0,R1 ; graphics.c:730      OR R0,R1
.org 0x4A4B
    BEQ +6 ; graphics.c:731      BEQ L_55
.org 0x4A4D
    LDI16 RP0,0x0003 ; graphics.c:733      LDI16 RP0,0x0003
.org 0x4A51
    JR +4 ; graphics.c:734      JR L_56
.org 0x4A53
    LDI16 RP0,0x0000 ; graphics.c:736      LDI16 RP0,0x0000
.org 0x4A57
    LDI R1,0x00 ; graphics.c:738      LDI R1,0
.org 0x4A5A
    PUSH16 RP0 ; graphics.c:739      PUSH16 RP0
.org 0x4A5C
    CALL 0x50F6 ; graphics.c:740      CALL fn_sprite_78
.org 0x4A5F
    ADJSP +10 ; graphics.c:741      ADJSP +10
.org 0x4A61
    LDI16 RP0,0x0000 ; graphics.c:743      LDI16 RP0,0x0000
.org 0x4A65
    LDI R1,0x00 ; graphics.c:744      LDI R1,0
.org 0x4A68
    STXI [RP3+0],R0 ; graphics.c:745      STXI [RP3+0],R0
.org 0x4A6B
    LDXI R0,[RP3+0] ; graphics.c:747      LDXI R0,[RP3+0]
.org 0x4A6E
    LDI R1,0x00 ; graphics.c:748      LDI R1,0
.org 0x4A71
    LDI16 RP1,0x000C ; graphics.c:749      LDI16 RP1,0x000C
.org 0x4A75
    CMP16 RP0,RP1 ; graphics.c:750      CMP16 RP0,RP1
.org 0x4A77
    BLT +3 ; graphics.c:751      BLT +3
.org 0x4A79
    JMP 0x4B2A ; graphics.c:752      JMP L_68
.org 0x4A7C
    LDI16 RP0,0x000D ; graphics.c:753      LDI16 RP0,0x000D
.org 0x4A80
    LDXI R2,[RP3+0] ; graphics.c:754      LDXI R2,[RP3+0]
.org 0x4A83
    LDI R3,0x00 ; graphics.c:755      LDI R3,0
.org 0x4A86
    ADD16 RP0,RP1 ; graphics.c:756      ADD16 RP0,RP1
.org 0x4A88
    LDI R1,0x00 ; graphics.c:757      LDI R1,0
.org 0x4A8B
    PUSH16 RP0 ; graphics.c:758      PUSH16 RP0
.org 0x4A8D
    LDI16 RP0,0x80CC ; graphics.c:759      LDI16 RP0,c_73686F7473
.org 0x4A91
    LDXI R2,[RP3+0] ; graphics.c:760      LDXI R2,[RP3+0]
.org 0x4A94
    LDI R3,0x00 ; graphics.c:761      LDI R3,0
.org 0x4A97
    PUSH16 RP0 ; graphics.c:762      PUSH16 RP0
.org 0x4A99
    MOV16 RP0,RP1 ; graphics.c:763      MOV16 RP0,RP1
.org 0x4A9B
    LDI16 RP1,0x0006 ; graphics.c:764      LDI16 RP1,6
.org 0x4A9F
    CALL 0x5CA0 ; graphics.c:765      CALL __mul
.org 0x4AA2
    MOV16 RP1,RP0 ; graphics.c:766      MOV16 RP1,RP0
.org 0x4AA4
    POP16 RP0 ; graphics.c:767      POP16 RP0
.org 0x4AA6
    ADD16 RP0,RP1 ; graphics.c:768      ADD16 RP0,RP1
.org 0x4AA8
    LDX16 RP0,[RP0] ; graphics.c:769      LDX16 RP0,[RP0]
.org 0x4AAA
    PUSH16 RP0 ; graphics.c:770      PUSH16 RP0
.org 0x4AAC
    LDI16 RP0,0x80CC ; graphics.c:771      LDI16 RP0,c_73686F7473
.org 0x4AB0
    LDXI R2,[RP3+0] ; graphics.c:772      LDXI R2,[RP3+0]
.org 0x4AB3
    LDI R3,0x00 ; graphics.c:773      LDI R3,0
.org 0x4AB6
    PUSH16 RP0 ; graphics.c:774      PUSH16 RP0
.org 0x4AB8
    MOV16 RP0,RP1 ; graphics.c:775      MOV16 RP0,RP1
.org 0x4ABA
    LDI16 RP1,0x0006 ; graphics.c:776      LDI16 RP1,6
.org 0x4ABE
    CALL 0x5CA0 ; graphics.c:777      CALL __mul
.org 0x4AC1
    MOV16 RP1,RP0 ; graphics.c:778      MOV16 RP1,RP0
.org 0x4AC3
    POP16 RP0 ; graphics.c:779      POP16 RP0
.org 0x4AC5
    ADD16 RP0,RP1 ; graphics.c:780      ADD16 RP0,RP1
.org 0x4AC7
    LDI16 RP1,0x0002 ; graphics.c:781      LDI16 RP1,2
.org 0x4ACB
    ADD16 RP0,RP1 ; graphics.c:782      ADD16 RP0,RP1
.org 0x4ACD
    LDX16 RP0,[RP0] ; graphics.c:783      LDX16 RP0,[RP0]
.org 0x4ACF
    PUSH16 RP0 ; graphics.c:784      PUSH16 RP0
.org 0x4AD1
    LDI16 RP0,0x8004 ; graphics.c:785      LDI16 RP0,0x8004
.org 0x4AD5
    PUSH16 RP0 ; graphics.c:786      PUSH16 RP0
.org 0x4AD7
    LDI16 RP0,0x80CC ; graphics.c:787      LDI16 RP0,c_73686F7473
.org 0x4ADB
    LDXI R2,[RP3+0] ; graphics.c:788      LDXI R2,[RP3+0]
.org 0x4ADE
    LDI R3,0x00 ; graphics.c:789      LDI R3,0
.org 0x4AE1
    PUSH16 RP0 ; graphics.c:790      PUSH16 RP0
.org 0x4AE3
    MOV16 RP0,RP1 ; graphics.c:791      MOV16 RP0,RP1
.org 0x4AE5
    LDI16 RP1,0x0006 ; graphics.c:792      LDI16 RP1,6
.org 0x4AE9
    CALL 0x5CA0 ; graphics.c:793      CALL __mul
.org 0x4AEC
    MOV16 RP1,RP0 ; graphics.c:794      MOV16 RP1,RP0
.org 0x4AEE
    POP16 RP0 ; graphics.c:795      POP16 RP0
.org 0x4AF0
    ADD16 RP0,RP1 ; graphics.c:796      ADD16 RP0,RP1
.org 0x4AF2
    LDI16 RP1,0x0004 ; graphics.c:797      LDI16 RP1,4
.org 0x4AF6
    ADD16 RP0,RP1 ; graphics.c:798      ADD16 RP0,RP1
.org 0x4AF8
    LDX R0,[RP0] ; graphics.c:799      LDX R0,[RP0]
.org 0x4AFA
    LDI R1,0x00 ; graphics.c:800      LDI R1,0
.org 0x4AFD
    OR R0,R1 ; graphics.c:801      OR R0,R1
.org 0x4AFF
    BEQ +6 ; graphics.c:802      BEQ L_69
.org 0x4B01
    LDI16 RP0,0x0001 ; graphics.c:804      LDI16 RP0,0x0001
.org 0x4B05
    JR +4 ; graphics.c:805      JR L_70
.org 0x4B07
    LDI16 RP0,0x0000 ; graphics.c:807      LDI16 RP0,0x0000
.org 0x4B0B
    LDI R1,0x00 ; graphics.c:809      LDI R1,0
.org 0x4B0E
    PUSH16 RP0 ; graphics.c:810      PUSH16 RP0
.org 0x4B10
    CALL 0x50F6 ; graphics.c:811      CALL fn_sprite_78
.org 0x4B13
    ADJSP +10 ; graphics.c:812      ADJSP +10
.org 0x4B15
    LDXI R0,[RP3+0] ; graphics.c:814      LDXI R0,[RP3+0]
.org 0x4B18
    LDI R1,0x00 ; graphics.c:815      LDI R1,0
.org 0x4B1B
    MOV16 RP2,RP0 ; graphics.c:816      MOV16 RP2,RP0
.org 0x4B1D
    INC16 RP0 ; graphics.c:817      INC16 RP0
.org 0x4B1F
    LDI R1,0x00 ; graphics.c:818      LDI R1,0
.org 0x4B22
    STXI [RP3+0],R0 ; graphics.c:819      STXI [RP3+0],R0
.org 0x4B25
    MOV16 RP0,RP2 ; graphics.c:820      MOV16 RP0,RP2
.org 0x4B27
    JMP 0x4A6B ; graphics.c:821      JMP L_66
.org 0x4B2A
    LDI16 RP0,0x0000 ; graphics.c:825      LDI16 RP0,0x0000
.org 0x4B2E
    LDI R1,0x00 ; graphics.c:826      LDI R1,0
.org 0x4B31
    STXI [RP3+0],R0 ; graphics.c:827      STXI [RP3+0],R0
.org 0x4B34
    LDXI R0,[RP3+0] ; graphics.c:829      LDXI R0,[RP3+0]
.org 0x4B37
    LDI R1,0x00 ; graphics.c:830      LDI R1,0
.org 0x4B3A
    LDI16 RP1,0x0008 ; graphics.c:831      LDI16 RP1,0x0008
.org 0x4B3E
    CMP16 RP0,RP1 ; graphics.c:832      CMP16 RP0,RP1
.org 0x4B40
    BLT +3 ; graphics.c:833      BLT +3
.org 0x4B42
    JMP 0x4C91 ; graphics.c:834      JMP L_74
.org 0x4B45
    LDI16 RP0,0x0019 ; graphics.c:835      LDI16 RP0,0x0019
.org 0x4B49
    LDXI R2,[RP3+0] ; graphics.c:836      LDXI R2,[RP3+0]
.org 0x4B4C
    LDI R3,0x00 ; graphics.c:837      LDI R3,0
.org 0x4B4F
    ADD16 RP0,RP1 ; graphics.c:838      ADD16 RP0,RP1
.org 0x4B51
    LDI R1,0x00 ; graphics.c:839      LDI R1,0
.org 0x4B54
    PUSH16 RP0 ; graphics.c:840      PUSH16 RP0
.org 0x4B56
    LDI16 RP0,0x8114 ; graphics.c:841      LDI16 RP0,c_64726F7073
.org 0x4B5A
    LDXI R2,[RP3+0] ; graphics.c:842      LDXI R2,[RP3+0]
.org 0x4B5D
    LDI R3,0x00 ; graphics.c:843      LDI R3,0
.org 0x4B60
    PUSH16 RP0 ; graphics.c:844      PUSH16 RP0
.org 0x4B62
    MOV16 RP0,RP1 ; graphics.c:845      MOV16 RP0,RP1
.org 0x4B64
    LDI16 RP1,0x0006 ; graphics.c:846      LDI16 RP1,6
.org 0x4B68
    CALL 0x5CA0 ; graphics.c:847      CALL __mul
.org 0x4B6B
    MOV16 RP1,RP0 ; graphics.c:848      MOV16 RP1,RP0
.org 0x4B6D
    POP16 RP0 ; graphics.c:849      POP16 RP0
.org 0x4B6F
    ADD16 RP0,RP1 ; graphics.c:850      ADD16 RP0,RP1
.org 0x4B71
    LDX16 RP0,[RP0] ; graphics.c:851      LDX16 RP0,[RP0]
.org 0x4B73
    PUSH16 RP0 ; graphics.c:852      PUSH16 RP0
.org 0x4B75
    LDI16 RP0,0x8114 ; graphics.c:853      LDI16 RP0,c_64726F7073
.org 0x4B79
    LDXI R2,[RP3+0] ; graphics.c:854      LDXI R2,[RP3+0]
.org 0x4B7C
    LDI R3,0x00 ; graphics.c:855      LDI R3,0
.org 0x4B7F
    PUSH16 RP0 ; graphics.c:856      PUSH16 RP0
.org 0x4B81
    MOV16 RP0,RP1 ; graphics.c:857      MOV16 RP0,RP1
.org 0x4B83
    LDI16 RP1,0x0006 ; graphics.c:858      LDI16 RP1,6
.org 0x4B87
    CALL 0x5CA0 ; graphics.c:859      CALL __mul
.org 0x4B8A
    MOV16 RP1,RP0 ; graphics.c:860      MOV16 RP1,RP0
.org 0x4B8C
    POP16 RP0 ; graphics.c:861      POP16 RP0
.org 0x4B8E
    ADD16 RP0,RP1 ; graphics.c:862      ADD16 RP0,RP1
.org 0x4B90
    LDI16 RP1,0x0002 ; graphics.c:863      LDI16 RP1,2
.org 0x4B94
    ADD16 RP0,RP1 ; graphics.c:864      ADD16 RP0,RP1
.org 0x4B96
    LDX16 RP0,[RP0] ; graphics.c:865      LDX16 RP0,[RP0]
.org 0x4B98
    PUSH16 RP0 ; graphics.c:866      PUSH16 RP0
.org 0x4B9A
    LDI16 RP0,0x8114 ; graphics.c:867      LDI16 RP0,c_64726F7073
.org 0x4B9E
    LDXI R2,[RP3+0] ; graphics.c:868      LDXI R2,[RP3+0]
.org 0x4BA1
    LDI R3,0x00 ; graphics.c:869      LDI R3,0
.org 0x4BA4
    PUSH16 RP0 ; graphics.c:870      PUSH16 RP0
.org 0x4BA6
    MOV16 RP0,RP1 ; graphics.c:871      MOV16 RP0,RP1
.org 0x4BA8
    LDI16 RP1,0x0006 ; graphics.c:872      LDI16 RP1,6
.org 0x4BAC
    CALL 0x5CA0 ; graphics.c:873      CALL __mul
.org 0x4BAF
    MOV16 RP1,RP0 ; graphics.c:874      MOV16 RP1,RP0
.org 0x4BB1
    POP16 RP0 ; graphics.c:875      POP16 RP0
.org 0x4BB3
    ADD16 RP0,RP1 ; graphics.c:876      ADD16 RP0,RP1
.org 0x4BB5
    LDI16 RP1,0x0005 ; graphics.c:877      LDI16 RP1,5
.org 0x4BB9
    ADD16 RP0,RP1 ; graphics.c:878      ADD16 RP0,RP1
.org 0x4BBB
    LDX R0,[RP0] ; graphics.c:879      LDX R0,[RP0]
.org 0x4BBD
    LDI R1,0x00 ; graphics.c:880      LDI R1,0
.org 0x4BC0
    LDI16 RP1,0x0002 ; graphics.c:881      LDI16 RP1,0x0002
.org 0x4BC4
    CMP16 RP0,RP1 ; graphics.c:882      CMP16 RP0,RP1
.org 0x4BC6
    BLT +64 ; graphics.c:883      BLT L_75
.org 0x4BC8
    LDI16 RP0,0x8030 ; graphics.c:885      LDI16 RP0,0x8030
.org 0x4BCC
    PUSH16 RP0 ; graphics.c:886      PUSH16 RP0
.org 0x4BCE
    LDI16 RP0,0x8114 ; graphics.c:887      LDI16 RP0,c_64726F7073
.org 0x4BD2
    LDXI R2,[RP3+0] ; graphics.c:888      LDXI R2,[RP3+0]
.org 0x4BD5
    LDI R3,0x00 ; graphics.c:889      LDI R3,0
.org 0x4BD8
    PUSH16 RP0 ; graphics.c:890      PUSH16 RP0
.org 0x4BDA
    MOV16 RP0,RP1 ; graphics.c:891      MOV16 RP0,RP1
.org 0x4BDC
    LDI16 RP1,0x0006 ; graphics.c:892      LDI16 RP1,6
.org 0x4BE0
    CALL 0x5CA0 ; graphics.c:893      CALL __mul
.org 0x4BE3
    MOV16 RP1,RP0 ; graphics.c:894      MOV16 RP1,RP0
.org 0x4BE5
    POP16 RP0 ; graphics.c:895      POP16 RP0
.org 0x4BE7
    ADD16 RP0,RP1 ; graphics.c:896      ADD16 RP0,RP1
.org 0x4BE9
    LDI16 RP1,0x0005 ; graphics.c:897      LDI16 RP1,5
.org 0x4BED
    ADD16 RP0,RP1 ; graphics.c:898      ADD16 RP0,RP1
.org 0x4BEF
    LDX R0,[RP0] ; graphics.c:899      LDX R0,[RP0]
.org 0x4BF1
    LDI R1,0x00 ; graphics.c:900      LDI R1,0
.org 0x4BF4
    DEC16 RP0 ; graphics.c:901      DEC16 RP0
.org 0x4BF6
    DEC16 RP0 ; graphics.c:902      DEC16 RP0
.org 0x4BF8
    SHL R0 ; graphics.c:903      SHL R0
.org 0x4BFA
    RCL R1 ; graphics.c:904      RCL R1
.org 0x4BFC
    SHL R0 ; graphics.c:905      SHL R0
.org 0x4BFE
    RCL R1 ; graphics.c:906      RCL R1
.org 0x4C00
    MOV16 RP1,RP0 ; graphics.c:907      MOV16 RP1,RP0
.org 0x4C02
    POP16 RP0 ; graphics.c:908      POP16 RP0
.org 0x4C04
    ADD16 RP0,RP1 ; graphics.c:909      ADD16 RP0,RP1
.org 0x4C06
    JR +52 ; graphics.c:910      JR L_76
.org 0x4C08
    LDI16 RP0,0x8114 ; graphics.c:912      LDI16 RP0,c_64726F7073
.org 0x4C0C
    LDXI R2,[RP3+0] ; graphics.c:913      LDXI R2,[RP3+0]
.org 0x4C0F
    LDI R3,0x00 ; graphics.c:914      LDI R3,0
.org 0x4C12
    PUSH16 RP0 ; graphics.c:915      PUSH16 RP0
.org 0x4C14
    MOV16 RP0,RP1 ; graphics.c:916      MOV16 RP0,RP1
.org 0x4C16
    LDI16 RP1,0x0006 ; graphics.c:917      LDI16 RP1,6
.org 0x4C1A
    CALL 0x5CA0 ; graphics.c:918      CALL __mul
.org 0x4C1D
    MOV16 RP1,RP0 ; graphics.c:919      MOV16 RP1,RP0
.org 0x4C1F
    POP16 RP0 ; graphics.c:920      POP16 RP0
.org 0x4C21
    ADD16 RP0,RP1 ; graphics.c:921      ADD16 RP0,RP1
.org 0x4C23
    LDI16 RP1,0x0005 ; graphics.c:922      LDI16 RP1,5
.org 0x4C27
    ADD16 RP0,RP1 ; graphics.c:923      ADD16 RP0,RP1
.org 0x4C29
    LDX R0,[RP0] ; graphics.c:924      LDX R0,[RP0]
.org 0x4C2B
    LDI R1,0x00 ; graphics.c:925      LDI R1,0
.org 0x4C2E
    OR R0,R1 ; graphics.c:926      OR R0,R1
.org 0x4C30
    BEQ +6 ; graphics.c:927      BEQ L_77
.org 0x4C32
    LDI16 RP0,0x801C ; graphics.c:929      LDI16 RP0,0x801C
.org 0x4C36
    JR +4 ; graphics.c:930      JR L_78
.org 0x4C38
    LDI16 RP0,0x8018 ; graphics.c:932      LDI16 RP0,0x8018
.org 0x4C3C
    PUSH16 RP0 ; graphics.c:935      PUSH16 RP0
.org 0x4C3E
    LDI16 RP0,0x8114 ; graphics.c:936      LDI16 RP0,c_64726F7073
.org 0x4C42
    LDXI R2,[RP3+0] ; graphics.c:937      LDXI R2,[RP3+0]
.org 0x4C45
    LDI R3,0x00 ; graphics.c:938      LDI R3,0
.org 0x4C48
    PUSH16 RP0 ; graphics.c:939      PUSH16 RP0
.org 0x4C4A
    MOV16 RP0,RP1 ; graphics.c:940      MOV16 RP0,RP1
.org 0x4C4C
    LDI16 RP1,0x0006 ; graphics.c:941      LDI16 RP1,6
.org 0x4C50
    CALL 0x5CA0 ; graphics.c:942      CALL __mul
.org 0x4C53
    MOV16 RP1,RP0 ; graphics.c:943      MOV16 RP1,RP0
.org 0x4C55
    POP16 RP0 ; graphics.c:944      POP16 RP0
.org 0x4C57
    ADD16 RP0,RP1 ; graphics.c:945      ADD16 RP0,RP1
.org 0x4C59
    LDI16 RP1,0x0004 ; graphics.c:946      LDI16 RP1,4
.org 0x4C5D
    ADD16 RP0,RP1 ; graphics.c:947      ADD16 RP0,RP1
.org 0x4C5F
    LDX R0,[RP0] ; graphics.c:948      LDX R0,[RP0]
.org 0x4C61
    LDI R1,0x00 ; graphics.c:949      LDI R1,0
.org 0x4C64
    OR R0,R1 ; graphics.c:950      OR R0,R1
.org 0x4C66
    BEQ +6 ; graphics.c:951      BEQ L_79
.org 0x4C68
    LDI16 RP0,0x0003 ; graphics.c:953      LDI16 RP0,0x0003
.org 0x4C6C
    JR +4 ; graphics.c:954      JR L_80
.org 0x4C6E
    LDI16 RP0,0x0000 ; graphics.c:956      LDI16 RP0,0x0000
.org 0x4C72
    LDI R1,0x00 ; graphics.c:958      LDI R1,0
.org 0x4C75
    PUSH16 RP0 ; graphics.c:959      PUSH16 RP0
.org 0x4C77
    CALL 0x50F6 ; graphics.c:960      CALL fn_sprite_78
.org 0x4C7A
    ADJSP +10 ; graphics.c:961      ADJSP +10
.org 0x4C7C
    LDXI R0,[RP3+0] ; graphics.c:963      LDXI R0,[RP3+0]
.org 0x4C7F
    LDI R1,0x00 ; graphics.c:964      LDI R1,0
.org 0x4C82
    MOV16 RP2,RP0 ; graphics.c:965      MOV16 RP2,RP0
.org 0x4C84
    INC16 RP0 ; graphics.c:966      INC16 RP0
.org 0x4C86
    LDI R1,0x00 ; graphics.c:967      LDI R1,0
.org 0x4C89
    STXI [RP3+0],R0 ; graphics.c:968      STXI [RP3+0],R0
.org 0x4C8C
    MOV16 RP0,RP2 ; graphics.c:969      MOV16 RP0,RP2
.org 0x4C8E
    JMP 0x4B34 ; graphics.c:970      JMP L_72
.org 0x4C91
    LDI16 RP0,0x0029 ; graphics.c:974      LDI16 RP0,0x0029
.org 0x4C95
    LDI R1,0x00 ; graphics.c:975      LDI R1,0
.org 0x4C98
    PUSH16 RP0 ; graphics.c:976      PUSH16 RP0
.org 0x4C9A
    LD16 RP0,[0x8144] ; graphics.c:977      LD16 RP0,[c_706C617965725F78]
.org 0x4C9E
    PUSH16 RP0 ; graphics.c:978      PUSH16 RP0
.org 0x4CA0
    LDI16 RP0,0x00CE ; graphics.c:979      LDI16 RP0,0x00CE
.org 0x4CA4
    PUSH16 RP0 ; graphics.c:980      PUSH16 RP0
.org 0x4CA6
    LDI16 RP0,0x8044 ; graphics.c:981      LDI16 RP0,0x8044
.org 0x4CAA
    PUSH16 RP0 ; graphics.c:982      PUSH16 RP0
.org 0x4CAC
    LD R0,[0x8154] ; graphics.c:983      LD R0,[c_736869656C64]
.org 0x4CB0
    LDI R1,0x00 ; graphics.c:984      LDI R1,0
.org 0x4CB3
    OR R0,R1 ; graphics.c:985      OR R0,R1
.org 0x4CB5
    BEQ +35 ; graphics.c:986      BEQ L_83
.org 0x4CB7
    LD R0,[0x8149] ; graphics.c:988      LD R0,[c_6D6F6465]
.org 0x4CBB
    LDI R1,0x00 ; graphics.c:989      LDI R1,0
.org 0x4CBE
    LDI16 RP1,0x0001 ; graphics.c:990      LDI16 RP1,0x0001
.org 0x4CC2
    CMP16 RP0,RP1 ; graphics.c:991      CMP16 RP0,RP1
.org 0x4CC4
    LDI16 RP0,0x0001 ; graphics.c:992      LDI16 RP0,1
.org 0x4CC8
    BEQ +4 ; graphics.c:993      BEQ +4
.org 0x4CCA
    LDI16 RP0,0x0000 ; graphics.c:994      LDI16 RP0,0
.org 0x4CCE
    OR R0,R1 ; graphics.c:995      OR R0,R1
.org 0x4CD0
    LDI16 RP0,0x0000 ; graphics.c:996      LDI16 RP0,0
.org 0x4CD4
    BEQ +2 ; graphics.c:997      BEQ +2
.org 0x4CD6
    INC16 RP0 ; graphics.c:998      INC16 RP0
.org 0x4CD8
    JR +4 ; graphics.c:999      JR L_84
.org 0x4CDA
    LDI16 RP0,0x0000 ; graphics.c:1001      LDI16 RP0,0
.org 0x4CDE
    OR R0,R1 ; graphics.c:1003      OR R0,R1
.org 0x4CE0
    BEQ +6 ; graphics.c:1004      BEQ L_81
.org 0x4CE2
    LDI16 RP0,0x0003 ; graphics.c:1006      LDI16 RP0,0x0003
.org 0x4CE6
    JR +4 ; graphics.c:1007      JR L_82
.org 0x4CE8
    LDI16 RP0,0x0000 ; graphics.c:1009      LDI16 RP0,0x0000
.org 0x4CEC
    LDI R1,0x00 ; graphics.c:1011      LDI R1,0
.org 0x4CEF
    PUSH16 RP0 ; graphics.c:1012      PUSH16 RP0
.org 0x4CF1
    CALL 0x50F6 ; graphics.c:1013      CALL fn_sprite_78
.org 0x4CF4
    ADJSP +10 ; graphics.c:1014      ADJSP +10
.org 0x4CF6
    CALL 0x263D ; graphics.c:1016      CALL c_656666656374735F64726177
.org 0x4CF9
    LDI16 RP0,0x0000 ; graphics.c:1018      LDI16 RP0,0
.org 0x4CFD
    LDI16 RP1,0x0010 ; graphics.c:1020      LDI16 RP1,16
.org 0x4D01
    ADD16 RP3,RP1 ; graphics.c:1021      ADD16 RP3,RP1
.org 0x4D03
    RET ; graphics.c:1022      RET
.org 0x4D04
    LDI16 RP1,0x0018 ; graphics.c:1026      LDI16 RP1,24
.org 0x4D08
    SUB16 RP3,RP1 ; graphics.c:1027      SUB16 RP3,RP1
.org 0x4D0A
    LDI16 RP1,0xA000 ; graphics.c:1028      LDI16 RP1,0xA000
.org 0x4D0E
    CMP16 RP3,RP1 ; graphics.c:1029      CMP16 RP3,RP1
.org 0x4D10
    BHS +3 ; graphics.c:1030      BHS +3
.org 0x4D12
    JMP 0x5C9D ; graphics.c:1031      JMP __frame_fault
.org 0x4D15
    LD R0,[0x828B] ; graphics.c:1035      LD R0,[g_lastwarning_303]
.org 0x4D19
    LDI R1,0x00 ; graphics.c:1036      LDI R1,0
.org 0x4D1C
    LD R2,[0x802B] ; graphics.c:1037      LD R2,[c_626F73735F7761726E696E67]
.org 0x4D20
    LDI R3,0x00 ; graphics.c:1038      LDI R3,0
.org 0x4D23
    CMP16 RP0,RP1 ; graphics.c:1039      CMP16 RP0,RP1
.org 0x4D25
    BEQ +54 ; graphics.c:1040      BEQ L_89
.org 0x4D27
    LD R0,[0x802B] ; graphics.c:1042      LD R0,[c_626F73735F7761726E696E67]
.org 0x4D2B
    LDI R1,0x00 ; graphics.c:1043      LDI R1,0
.org 0x4D2E
    LDI R1,0x00 ; graphics.c:1044      LDI R1,0
.org 0x4D31
    ST [0x828B],R0 ; graphics.c:1045      ST [g_lastwarning_303+0],R0
.org 0x4D35
    LDI16 RP0,0x0060 ; graphics.c:1046      LDI16 RP0,0x0060
.org 0x4D39
    PUSH16 RP0 ; graphics.c:1047      PUSH16 RP0
.org 0x4D3B
    LDI16 RP0,0x0016 ; graphics.c:1048      LDI16 RP0,0x0016
.org 0x4D3F
    PUSH16 RP0 ; graphics.c:1049      PUSH16 RP0
.org 0x4D41
    LD R0,[0x802B] ; graphics.c:1050      LD R0,[c_626F73735F7761726E696E67]
.org 0x4D45
    LDI R1,0x00 ; graphics.c:1051      LDI R1,0
.org 0x4D48
    OR R0,R1 ; graphics.c:1052      OR R0,R1
.org 0x4D4A
    BEQ +6 ; graphics.c:1053      BEQ L_92
.org 0x4D4C
    LDI16 RP0,0x5D87 ; graphics.c:1055      LDI16 RP0,str_7
.org 0x4D50
    JR +4 ; graphics.c:1056      JR L_93
.org 0x4D52
    LDI16 RP0,0x5D9A ; graphics.c:1058      LDI16 RP0,str_8
.org 0x4D56
    PUSH16 RP0 ; graphics.c:1060      PUSH16 RP0
.org 0x4D58
    CALL 0x52D1 ; graphics.c:1061      CALL c_6269746D61705F74657874
.org 0x4D5B
    ADJSP +6 ; graphics.c:1062      ADJSP +6
.org 0x4D5D
    CALL 0x577A ; graphics.c:1066      CALL fn_combo_hud_82
.org 0x4D60
    LD R0,[0x8282] ; graphics.c:1068      LD R0,[g_lastlevel_294]
.org 0x4D64
    LDI R1,0x00 ; graphics.c:1069      LDI R1,0
.org 0x4D67
    LD R2,[0x8146] ; graphics.c:1070      LD R2,[c_6C6576656C]
.org 0x4D6B
    LDI R3,0x00 ; graphics.c:1071      LDI R3,0
.org 0x4D6E
    CMP16 RP0,RP1 ; graphics.c:1072      CMP16 RP0,RP1
.org 0x4D70
    BNE +38 ; graphics.c:1073      BNE L_98
.org 0x4D72
    LD R0,[0x8283] ; graphics.c:1075      LD R0,[g_lastlives_295]
.org 0x4D76
    LDI R1,0x00 ; graphics.c:1076      LDI R1,0
.org 0x4D79
    LD R2,[0x8147] ; graphics.c:1077      LD R2,[c_6C69766573]
.org 0x4D7D
    LDI R3,0x00 ; graphics.c:1078      LDI R3,0
.org 0x4D80
    CMP16 RP0,RP1 ; graphics.c:1079      CMP16 RP0,RP1
.org 0x4D82
    LDI16 RP0,0x0001 ; graphics.c:1080      LDI16 RP0,1
.org 0x4D86
    BEQ +4 ; graphics.c:1081      BEQ +4
.org 0x4D88
    LDI16 RP0,0x0000 ; graphics.c:1082      LDI16 RP0,0
.org 0x4D8C
    OR R0,R1 ; graphics.c:1083      OR R0,R1
.org 0x4D8E
    LDI16 RP0,0x0000 ; graphics.c:1084      LDI16 RP0,0
.org 0x4D92
    BEQ +2 ; graphics.c:1085      BEQ +2
.org 0x4D94
    INC16 RP0 ; graphics.c:1086      INC16 RP0
.org 0x4D96
    JR +4 ; graphics.c:1087      JR L_99
.org 0x4D98
    LDI16 RP0,0x0000 ; graphics.c:1089      LDI16 RP0,0
.org 0x4D9C
    OR R0,R1 ; graphics.c:1091      OR R0,R1
.org 0x4D9E
    BEQ +32 ; graphics.c:1092      BEQ L_96
.org 0x4DA0
    LD16 RP0,[0x8285] ; graphics.c:1094      LD16 RP0,[g_lastscore_297]
.org 0x4DA4
    LD16 RP1,[0x814D] ; graphics.c:1095      LD16 RP1,[c_73636F7265]
.org 0x4DA8
    CMP16 RP0,RP1 ; graphics.c:1096      CMP16 RP0,RP1
.org 0x4DAA
    LDI16 RP0,0x0001 ; graphics.c:1097      LDI16 RP0,1
.org 0x4DAE
    BEQ +4 ; graphics.c:1098      BEQ +4
.org 0x4DB0
    LDI16 RP0,0x0000 ; graphics.c:1099      LDI16 RP0,0
.org 0x4DB4
    OR R0,R1 ; graphics.c:1100      OR R0,R1
.org 0x4DB6
    LDI16 RP0,0x0000 ; graphics.c:1101      LDI16 RP0,0
.org 0x4DBA
    BEQ +2 ; graphics.c:1102      BEQ +2
.org 0x4DBC
    INC16 RP0 ; graphics.c:1103      INC16 RP0
.org 0x4DBE
    JR +4 ; graphics.c:1104      JR L_97
.org 0x4DC0
    LDI16 RP0,0x0000 ; graphics.c:1106      LDI16 RP0,0
.org 0x4DC4
    OR R0,R1 ; graphics.c:1108      OR R0,R1
.org 0x4DC6
    BEQ +7 ; graphics.c:1109      BEQ L_94
.org 0x4DC8
    LDI16 RP0,0x0000 ; graphics.c:1111      LDI16 RP0,0
.org 0x4DCC
    JMP 0x4F47 ; graphics.c:1112      JMP L_85
.org 0x4DCF
    LD R0,[0x8146] ; graphics.c:1115      LD R0,[c_6C6576656C]
.org 0x4DD3
    LDI R1,0x00 ; graphics.c:1116      LDI R1,0
.org 0x4DD6
    LDI R1,0x00 ; graphics.c:1117      LDI R1,0
.org 0x4DD9
    ST [0x8282],R0 ; graphics.c:1118      ST [g_lastlevel_294+0],R0
.org 0x4DDD
    LD R0,[0x8147] ; graphics.c:1119      LD R0,[c_6C69766573]
.org 0x4DE1
    LDI R1,0x00 ; graphics.c:1120      LDI R1,0
.org 0x4DE4
    LDI R1,0x00 ; graphics.c:1121      LDI R1,0
.org 0x4DE7
    ST [0x8283],R0 ; graphics.c:1122      ST [g_lastlives_295+0],R0
.org 0x4DEB
    LD16 RP0,[0x814D] ; graphics.c:1123      LD16 RP0,[c_73636F7265]
.org 0x4DEF
    ST16 [0x8285],RP0 ; graphics.c:1124      ST16 [g_lastscore_297+0],RP0
.org 0x4DF3
    MOV16 RP0,RP3 ; graphics.c:1126      MOV16 RP0,RP3
.org 0x4DF5
    PUSH16 RP0 ; graphics.c:1127      PUSH16 RP0
.org 0x4DF7
    LDI16 RP0,0x004C ; graphics.c:1128      LDI16 RP0,0x004C
.org 0x4DFB
    LDI R1,0x00 ; graphics.c:1129      LDI R1,0
.org 0x4DFE
    POP16 RP1 ; graphics.c:1130      POP16 RP1
.org 0x4E00
    STX [RP1],R0 ; graphics.c:1131      STX [RP1],R0
.org 0x4E02
    MOV16 RP0,RP3 ; graphics.c:1132      MOV16 RP0,RP3
.org 0x4E04
    INC16 RP0 ; graphics.c:1133      INC16 RP0
.org 0x4E06
    PUSH16 RP0 ; graphics.c:1134      PUSH16 RP0
.org 0x4E08
    LDI16 RP0,0x0056 ; graphics.c:1135      LDI16 RP0,0x0056
.org 0x4E0C
    LDI R1,0x00 ; graphics.c:1136      LDI R1,0
.org 0x4E0F
    POP16 RP1 ; graphics.c:1137      POP16 RP1
.org 0x4E11
    STX [RP1],R0 ; graphics.c:1138      STX [RP1],R0
.org 0x4E13
    MOV16 RP0,RP3 ; graphics.c:1139      MOV16 RP0,RP3
.org 0x4E15
    INC16 RP0 ; graphics.c:1140      INC16 RP0
.org 0x4E17
    INC16 RP0 ; graphics.c:1141      INC16 RP0
.org 0x4E19
    PUSH16 RP0 ; graphics.c:1142      PUSH16 RP0
.org 0x4E1B
    LDI16 RP0,0x004C ; graphics.c:1143      LDI16 RP0,0x004C
.org 0x4E1F
    LDI R1,0x00 ; graphics.c:1144      LDI R1,0
.org 0x4E22
    POP16 RP1 ; graphics.c:1145      POP16 RP1
.org 0x4E24
    STX [RP1],R0 ; graphics.c:1146      STX [RP1],R0
.org 0x4E26
    MOV16 RP0,RP3 ; graphics.c:1147      MOV16 RP0,RP3
.org 0x4E28
    LDI16 RP1,0x0003 ; graphics.c:1148      LDI16 RP1,0x0003
.org 0x4E2C
    ADD16 RP0,RP1 ; graphics.c:1149      ADD16 RP0,RP1
.org 0x4E2E
    PUSH16 RP0 ; graphics.c:1150      PUSH16 RP0
.org 0x4E30
    LDI16 RP0,0x0020 ; graphics.c:1151      LDI16 RP0,0x0020
.org 0x4E34
    LDI R1,0x00 ; graphics.c:1152      LDI R1,0
.org 0x4E37
    POP16 RP1 ; graphics.c:1153      POP16 RP1
.org 0x4E39
    STX [RP1],R0 ; graphics.c:1154      STX [RP1],R0
.org 0x4E3B
    MOV16 RP0,RP3 ; graphics.c:1155      MOV16 RP0,RP3
.org 0x4E3D
    LDI16 RP1,0x0004 ; graphics.c:1156      LDI16 RP1,0x0004
.org 0x4E41
    ADD16 RP0,RP1 ; graphics.c:1157      ADD16 RP0,RP1
.org 0x4E43
    PUSH16 RP0 ; graphics.c:1158      PUSH16 RP0
.org 0x4E45
    LD R0,[0x8146] ; graphics.c:1159      LD R0,[c_6C6576656C]
.org 0x4E49
    LDI R1,0x00 ; graphics.c:1160      LDI R1,0
.org 0x4E4C
    PUSH16 RP0 ; graphics.c:1161      PUSH16 RP0
.org 0x4E4E
    LDI16 RP0,0x0002 ; graphics.c:1162      LDI16 RP0,0x0002
.org 0x4E52
    LDI R1,0x00 ; graphics.c:1163      LDI R1,0
.org 0x4E55
    PUSH16 RP0 ; graphics.c:1164      PUSH16 RP0
.org 0x4E57
    CALL 0x56F5 ; graphics.c:1165      CALL c_646563696D616C
.org 0x4E5A
    ADJSP +6 ; graphics.c:1166      ADJSP +6
.org 0x4E5C
    MOV16 RP0,RP3 ; graphics.c:1168      MOV16 RP0,RP3
.org 0x4E5E
    LDI16 RP1,0x0006 ; graphics.c:1169      LDI16 RP1,0x0006
.org 0x4E62
    ADD16 RP0,RP1 ; graphics.c:1170      ADD16 RP0,RP1
.org 0x4E64
    PUSH16 RP0 ; graphics.c:1171      PUSH16 RP0
.org 0x4E66
    LDI16 RP0,0x0000 ; graphics.c:1172      LDI16 RP0,0x0000
.org 0x4E6A
    LDI R1,0x00 ; graphics.c:1173      LDI R1,0
.org 0x4E6D
    POP16 RP1 ; graphics.c:1174      POP16 RP1
.org 0x4E6F
    STX [RP1],R0 ; graphics.c:1175      STX [RP1],R0
.org 0x4E71
    LDI16 RP0,0x00D2 ; graphics.c:1177      LDI16 RP0,0x00D2
.org 0x4E75
    PUSH16 RP0 ; graphics.c:1178      PUSH16 RP0
.org 0x4E77
    LDI16 RP0,0x0004 ; graphics.c:1179      LDI16 RP0,0x0004
.org 0x4E7B
    PUSH16 RP0 ; graphics.c:1180      PUSH16 RP0
.org 0x4E7D
    MOV16 RP0,RP3 ; graphics.c:1181      MOV16 RP0,RP3
.org 0x4E7F
    PUSH16 RP0 ; graphics.c:1182      PUSH16 RP0
.org 0x4E81
    CALL 0x52D1 ; graphics.c:1183      CALL c_6269746D61705F74657874
.org 0x4E84
    ADJSP +6 ; graphics.c:1184      ADJSP +6
.org 0x4E86
    CALL 0x5517 ; graphics.c:1186      CALL fn_draw_hearts_80
.org 0x4E89
    MOV16 RP0,RP3 ; graphics.c:1188      MOV16 RP0,RP3
.org 0x4E8B
    PUSH16 RP0 ; graphics.c:1189      PUSH16 RP0
.org 0x4E8D
    LDI16 RP0,0x0053 ; graphics.c:1190      LDI16 RP0,0x0053
.org 0x4E91
    LDI R1,0x00 ; graphics.c:1191      LDI R1,0
.org 0x4E94
    POP16 RP1 ; graphics.c:1192      POP16 RP1
.org 0x4E96
    STX [RP1],R0 ; graphics.c:1193      STX [RP1],R0
.org 0x4E98
    MOV16 RP0,RP3 ; graphics.c:1194      MOV16 RP0,RP3
.org 0x4E9A
    INC16 RP0 ; graphics.c:1195      INC16 RP0
.org 0x4E9C
    PUSH16 RP0 ; graphics.c:1196      PUSH16 RP0
.org 0x4E9E
    LDI16 RP0,0x0043 ; graphics.c:1197      LDI16 RP0,0x0043
.org 0x4EA2
    LDI R1,0x00 ; graphics.c:1198      LDI R1,0
.org 0x4EA5
    POP16 RP1 ; graphics.c:1199      POP16 RP1
.org 0x4EA7
    STX [RP1],R0 ; graphics.c:1200      STX [RP1],R0
.org 0x4EA9
    MOV16 RP0,RP3 ; graphics.c:1201      MOV16 RP0,RP3
.org 0x4EAB
    INC16 RP0 ; graphics.c:1202      INC16 RP0
.org 0x4EAD
    INC16 RP0 ; graphics.c:1203      INC16 RP0
.org 0x4EAF
    PUSH16 RP0 ; graphics.c:1204      PUSH16 RP0
.org 0x4EB1
    LDI16 RP0,0x004F ; graphics.c:1205      LDI16 RP0,0x004F
.org 0x4EB5
    LDI R1,0x00 ; graphics.c:1206      LDI R1,0
.org 0x4EB8
    POP16 RP1 ; graphics.c:1207      POP16 RP1
.org 0x4EBA
    STX [RP1],R0 ; graphics.c:1208      STX [RP1],R0
.org 0x4EBC
    MOV16 RP0,RP3 ; graphics.c:1209      MOV16 RP0,RP3
.org 0x4EBE
    LDI16 RP1,0x0003 ; graphics.c:1210      LDI16 RP1,0x0003
.org 0x4EC2
    ADD16 RP0,RP1 ; graphics.c:1211      ADD16 RP0,RP1
.org 0x4EC4
    PUSH16 RP0 ; graphics.c:1212      PUSH16 RP0
.org 0x4EC6
    LDI16 RP0,0x0052 ; graphics.c:1213      LDI16 RP0,0x0052
.org 0x4ECA
    LDI R1,0x00 ; graphics.c:1214      LDI R1,0
.org 0x4ECD
    POP16 RP1 ; graphics.c:1215      POP16 RP1
.org 0x4ECF
    STX [RP1],R0 ; graphics.c:1216      STX [RP1],R0
.org 0x4ED1
    MOV16 RP0,RP3 ; graphics.c:1217      MOV16 RP0,RP3
.org 0x4ED3
    LDI16 RP1,0x0004 ; graphics.c:1218      LDI16 RP1,0x0004
.org 0x4ED7
    ADD16 RP0,RP1 ; graphics.c:1219      ADD16 RP0,RP1
.org 0x4ED9
    PUSH16 RP0 ; graphics.c:1220      PUSH16 RP0
.org 0x4EDB
    LDI16 RP0,0x0045 ; graphics.c:1221      LDI16 RP0,0x0045
.org 0x4EDF
    LDI R1,0x00 ; graphics.c:1222      LDI R1,0
.org 0x4EE2
    POP16 RP1 ; graphics.c:1223      POP16 RP1
.org 0x4EE4
    STX [RP1],R0 ; graphics.c:1224      STX [RP1],R0
.org 0x4EE6
    MOV16 RP0,RP3 ; graphics.c:1225      MOV16 RP0,RP3
.org 0x4EE8
    LDI16 RP1,0x0005 ; graphics.c:1226      LDI16 RP1,0x0005
.org 0x4EEC
    ADD16 RP0,RP1 ; graphics.c:1227      ADD16 RP0,RP1
.org 0x4EEE
    PUSH16 RP0 ; graphics.c:1228      PUSH16 RP0
.org 0x4EF0
    LDI16 RP0,0x0020 ; graphics.c:1229      LDI16 RP0,0x0020
.org 0x4EF4
    LDI R1,0x00 ; graphics.c:1230      LDI R1,0
.org 0x4EF7
    POP16 RP1 ; graphics.c:1231      POP16 RP1
.org 0x4EF9
    STX [RP1],R0 ; graphics.c:1232      STX [RP1],R0
.org 0x4EFB
    MOV16 RP0,RP3 ; graphics.c:1234      MOV16 RP0,RP3
.org 0x4EFD
    LDI16 RP1,0x0006 ; graphics.c:1235      LDI16 RP1,0x0006
.org 0x4F01
    ADD16 RP0,RP1 ; graphics.c:1236      ADD16 RP0,RP1
.org 0x4F03
    PUSH16 RP0 ; graphics.c:1237      PUSH16 RP0
.org 0x4F05
    LD16 RP0,[0x814D] ; graphics.c:1238      LD16 RP0,[c_73636F7265]
.org 0x4F09
    PUSH16 RP0 ; graphics.c:1239      PUSH16 RP0
.org 0x4F0B
    LDI16 RP0,0x0005 ; graphics.c:1240      LDI16 RP0,0x0005
.org 0x4F0F
    LDI R1,0x00 ; graphics.c:1241      LDI R1,0
.org 0x4F12
    PUSH16 RP0 ; graphics.c:1242      PUSH16 RP0
.org 0x4F14
    CALL 0x56F5 ; graphics.c:1243      CALL c_646563696D616C
.org 0x4F17
    ADJSP +6 ; graphics.c:1244      ADJSP +6
.org 0x4F19
    MOV16 RP0,RP3 ; graphics.c:1245      MOV16 RP0,RP3
.org 0x4F1B
    LDI16 RP1,0x000B ; graphics.c:1246      LDI16 RP1,0x000B
.org 0x4F1F
    ADD16 RP0,RP1 ; graphics.c:1247      ADD16 RP0,RP1
.org 0x4F21
    PUSH16 RP0 ; graphics.c:1248      PUSH16 RP0
.org 0x4F23
    LDI16 RP0,0x0000 ; graphics.c:1249      LDI16 RP0,0x0000
.org 0x4F27
    LDI R1,0x00 ; graphics.c:1250      LDI R1,0
.org 0x4F2A
    POP16 RP1 ; graphics.c:1251      POP16 RP1
.org 0x4F2C
    STX [RP1],R0 ; graphics.c:1252      STX [RP1],R0
.org 0x4F2E
    LDI16 RP0,0x0008 ; graphics.c:1254      LDI16 RP0,0x0008
.org 0x4F32
    PUSH16 RP0 ; graphics.c:1255      PUSH16 RP0
.org 0x4F34
    LDI16 RP0,0x0004 ; graphics.c:1256      LDI16 RP0,0x0004
.org 0x4F38
    PUSH16 RP0 ; graphics.c:1257      PUSH16 RP0
.org 0x4F3A
    MOV16 RP0,RP3 ; graphics.c:1258      MOV16 RP0,RP3
.org 0x4F3C
    PUSH16 RP0 ; graphics.c:1259      PUSH16 RP0
.org 0x4F3E
    CALL 0x52D1 ; graphics.c:1260      CALL c_6269746D61705F74657874
.org 0x4F41
    ADJSP +6 ; graphics.c:1261      ADJSP +6
.org 0x4F43
    LDI16 RP0,0x0000 ; graphics.c:1263      LDI16 RP0,0
.org 0x4F47
    LDI16 RP1,0x0018 ; graphics.c:1265      LDI16 RP1,24
.org 0x4F4B
    ADD16 RP3,RP1 ; graphics.c:1266      ADD16 RP3,RP1
.org 0x4F4D
    RET ; graphics.c:1267      RET
.org 0x4F4E
    LDI16 RP1,0x000C ; graphics.c:1271      LDI16 RP1,12
.org 0x4F52
    SUB16 RP3,RP1 ; graphics.c:1272      SUB16 RP3,RP1
.org 0x4F54
    LDI16 RP1,0xA000 ; graphics.c:1273      LDI16 RP1,0xA000
.org 0x4F58
    CMP16 RP3,RP1 ; graphics.c:1274      CMP16 RP3,RP1
.org 0x4F5A
    BHS +3 ; graphics.c:1275      BHS +3
.org 0x4F5C
    JMP 0x5C9D ; graphics.c:1276      JMP __frame_fault
.org 0x4F5F
    LDS16 RP0,[SP+4] ; graphics.c:1277      LDS16 RP0,[SP+4]
.org 0x4F62
    STXI16 [RP3+0],RP0 ; graphics.c:1278      STXI16 [RP3+0],RP0
.org 0x4F65
    LDS16 RP0,[SP+2] ; graphics.c:1279      LDS16 RP0,[SP+2]
.org 0x4F68
    STXI16 [RP3+2],RP0 ; graphics.c:1280      STXI16 [RP3+2],RP0
.org 0x4F6B
    LDI16 RP0,0x0084 ; graphics.c:1283      LDI16 RP0,0x0084
.org 0x4F6F
    PUSH16 RP0 ; graphics.c:1284      PUSH16 RP0
.org 0x4F71
    LDI16 RP0,0x0068 ; graphics.c:1285      LDI16 RP0,0x0068
.org 0x4F75
    PUSH16 RP0 ; graphics.c:1286      PUSH16 RP0
.org 0x4F77
    LDXI16 RP0,[RP3+0] ; graphics.c:1287      LDXI16 RP0,[RP3+0]
.org 0x4F7A
    PUSH16 RP0 ; graphics.c:1288      PUSH16 RP0
.org 0x4F7C
    CALL 0x52D1 ; graphics.c:1289      CALL c_6269746D61705F74657874
.org 0x4F7F
    ADJSP +6 ; graphics.c:1290      ADJSP +6
.org 0x4F81
    LDI16 RP0,0x0064 ; graphics.c:1291      LDI16 RP0,0x0064
.org 0x4F85
    PUSH16 RP0 ; graphics.c:1292      PUSH16 RP0
.org 0x4F87
    LDI16 RP0,0x0078 ; graphics.c:1293      LDI16 RP0,0x0078
.org 0x4F8B
    PUSH16 RP0 ; graphics.c:1294      PUSH16 RP0
.org 0x4F8D
    LDXI16 RP0,[RP3+2] ; graphics.c:1295      LDXI16 RP0,[RP3+2]
.org 0x4F90
    PUSH16 RP0 ; graphics.c:1296      PUSH16 RP0
.org 0x4F92
    CALL 0x52D1 ; graphics.c:1297      CALL c_6269746D61705F74657874
.org 0x4F95
    ADJSP +6 ; graphics.c:1298      ADJSP +6
.org 0x4F97
    LDI16 RP0,0x0000 ; graphics.c:1300      LDI16 RP0,0
.org 0x4F9B
    LDI16 RP1,0x000C ; graphics.c:1302      LDI16 RP1,12
.org 0x4F9F
    ADD16 RP3,RP1 ; graphics.c:1303      ADD16 RP3,RP1
.org 0x4FA1
    RET ; graphics.c:1304      RET
.org 0x4FA2
    LDI16 RP1,0x0010 ; graphics.c:1308      LDI16 RP1,16
.org 0x4FA6
    SUB16 RP3,RP1 ; graphics.c:1309      SUB16 RP3,RP1
.org 0x4FA8
    LDI16 RP1,0xA000 ; graphics.c:1310      LDI16 RP1,0xA000
.org 0x4FAC
    CMP16 RP3,RP1 ; graphics.c:1311      CMP16 RP3,RP1
.org 0x4FAE
    BHS +3 ; graphics.c:1312      BHS +3
.org 0x4FB0
    JMP 0x5C9D ; graphics.c:1313      JMP __frame_fault
.org 0x4FB3
    LDS16 RP0,[SP+2] ; graphics.c:1314      LDS16 RP0,[SP+2]
.org 0x4FB6
    STXI16 [RP3+0],RP0 ; graphics.c:1315      STXI16 [RP3+0],RP0
.org 0x4FB9
    LDXI16 RP0,[RP3+0] ; graphics.c:1318      LDXI16 RP0,[RP3+0]
.org 0x4FBC
    OR R0,R1 ; graphics.c:1319      OR R0,R1
.org 0x4FBE
    LDI16 RP0,0x0000 ; graphics.c:1320      LDI16 RP0,0
.org 0x4FC2
    BNE +2 ; graphics.c:1321      BNE +2
.org 0x4FC4
    INC16 RP0 ; graphics.c:1322      INC16 RP0
.org 0x4FC6
    OR R0,R1 ; graphics.c:1323      OR R0,R1
.org 0x4FC8
    BEQ +49 ; graphics.c:1324      BEQ L_106
.org 0x4FCA
    CALL 0x6AE1 ; graphics.c:1326      CALL c_67726170686963735F7469746C655F776F726473
.org 0x4FCD
    LDI16 RP0,0x0066 ; graphics.c:1327      LDI16 RP0,0x0066
.org 0x4FD1
    PUSH16 RP0 ; graphics.c:1328      PUSH16 RP0
.org 0x4FD3
    LDI16 RP0,0x00A0 ; graphics.c:1329      LDI16 RP0,0x00A0
.org 0x4FD7
    PUSH16 RP0 ; graphics.c:1330      PUSH16 RP0
.org 0x4FD9
    LDI16 RP0,0x5DAD ; graphics.c:1331      LDI16 RP0,str_9
.org 0x4FDD
    PUSH16 RP0 ; graphics.c:1332      PUSH16 RP0
.org 0x4FDF
    CALL 0x52D1 ; graphics.c:1333      CALL c_6269746D61705F74657874
.org 0x4FE2
    ADJSP +6 ; graphics.c:1334      ADJSP +6
.org 0x4FE4
    LDI16 RP0,0x0064 ; graphics.c:1335      LDI16 RP0,0x0064
.org 0x4FE8
    PUSH16 RP0 ; graphics.c:1336      PUSH16 RP0
.org 0x4FEA
    LDI16 RP0,0x00B4 ; graphics.c:1337      LDI16 RP0,0x00B4
.org 0x4FEE
    PUSH16 RP0 ; graphics.c:1338      PUSH16 RP0
.org 0x4FF0
    LDI16 RP0,0x5DC1 ; graphics.c:1339      LDI16 RP0,str_10
.org 0x4FF4
    PUSH16 RP0 ; graphics.c:1340      PUSH16 RP0
.org 0x4FF6
    CALL 0x52D1 ; graphics.c:1341      CALL c_6269746D61705F74657874
.org 0x4FF9
    ADJSP +6 ; graphics.c:1342      ADJSP +6
.org 0x4FFB
    LDI16 RP0,0x0000 ; graphics.c:1346      LDI16 RP0,0x0000
.org 0x4FFF
    LDI R1,0x00 ; graphics.c:1347      LDI R1,0
.org 0x5002
    PUSH16 RP0 ; graphics.c:1348      PUSH16 RP0
.org 0x5004
    LDI16 RP0,0x005C ; graphics.c:1349      LDI16 RP0,0x005C
.org 0x5008
    PUSH16 RP0 ; graphics.c:1350      PUSH16 RP0
.org 0x500A
    LDI16 RP0,0x007E ; graphics.c:1351      LDI16 RP0,0x007E
.org 0x500E
    PUSH16 RP0 ; graphics.c:1352      PUSH16 RP0
.org 0x5010
    LDXI16 RP0,[RP3+0] ; graphics.c:1353      LDXI16 RP0,[RP3+0]
.org 0x5013
    ANDI R0,0x08 ; graphics.c:1354      ANDI R0,8
.org 0x5016
    LDI R1,0x00 ; graphics.c:1355      LDI R1,0
.org 0x5019
    OR R0,R1 ; graphics.c:1356      OR R0,R1
.org 0x501B
    BEQ +6 ; graphics.c:1357      BEQ L_109
.org 0x501D
    LDI16 RP0,0x8010 ; graphics.c:1359      LDI16 RP0,0x8010
.org 0x5021
    JR +4 ; graphics.c:1360      JR L_110
.org 0x5023
    LDI16 RP0,0x8008 ; graphics.c:1362      LDI16 RP0,0x8008
.org 0x5027
    PUSH16 RP0 ; graphics.c:1364      PUSH16 RP0
.org 0x5029
    LDI16 RP0,0x0003 ; graphics.c:1365      LDI16 RP0,0x0003
.org 0x502D
    LDI R1,0x00 ; graphics.c:1366      LDI R1,0
.org 0x5030
    PUSH16 RP0 ; graphics.c:1367      PUSH16 RP0
.org 0x5032
    CALL 0x50F6 ; graphics.c:1368      CALL fn_sprite_78
.org 0x5035
    ADJSP +10 ; graphics.c:1369      ADJSP +10
.org 0x5037
    LDI16 RP0,0x0001 ; graphics.c:1371      LDI16 RP0,0x0001
.org 0x503B
    LDI R1,0x00 ; graphics.c:1372      LDI R1,0
.org 0x503E
    PUSH16 RP0 ; graphics.c:1373      PUSH16 RP0
.org 0x5040
    LDI16 RP0,0x0098 ; graphics.c:1374      LDI16 RP0,0x0098
.org 0x5044
    PUSH16 RP0 ; graphics.c:1375      PUSH16 RP0
.org 0x5046
    LDI16 RP0,0x007E ; graphics.c:1376      LDI16 RP0,0x007E
.org 0x504A
    PUSH16 RP0 ; graphics.c:1377      PUSH16 RP0
.org 0x504C
    LDXI16 RP0,[RP3+0] ; graphics.c:1378      LDXI16 RP0,[RP3+0]
.org 0x504F
    ANDI R0,0x08 ; graphics.c:1379      ANDI R0,8
.org 0x5052
    LDI R1,0x00 ; graphics.c:1380      LDI R1,0
.org 0x5055
    OR R0,R1 ; graphics.c:1381      OR R0,R1
.org 0x5057
    BEQ +6 ; graphics.c:1382      BEQ L_111
.org 0x5059
    LDI16 RP0,0x8008 ; graphics.c:1384      LDI16 RP0,0x8008
.org 0x505D
    JR +4 ; graphics.c:1385      JR L_112
.org 0x505F
    LDI16 RP0,0x8010 ; graphics.c:1387      LDI16 RP0,0x8010
.org 0x5063
    PUSH16 RP0 ; graphics.c:1389      PUSH16 RP0
.org 0x5065
    LDI16 RP0,0x0003 ; graphics.c:1390      LDI16 RP0,0x0003
.org 0x5069
    LDI R1,0x00 ; graphics.c:1391      LDI R1,0
.org 0x506C
    PUSH16 RP0 ; graphics.c:1392      PUSH16 RP0
.org 0x506E
    CALL 0x50F6 ; graphics.c:1393      CALL fn_sprite_78
.org 0x5071
    ADJSP +10 ; graphics.c:1394      ADJSP +10
.org 0x5073
    LDI16 RP0,0x0002 ; graphics.c:1396      LDI16 RP0,0x0002
.org 0x5077
    LDI R1,0x00 ; graphics.c:1397      LDI R1,0
.org 0x507A
    PUSH16 RP0 ; graphics.c:1398      PUSH16 RP0
.org 0x507C
    LDI16 RP0,0x00D4 ; graphics.c:1399      LDI16 RP0,0x00D4
.org 0x5080
    PUSH16 RP0 ; graphics.c:1400      PUSH16 RP0
.org 0x5082
    LDI16 RP0,0x007E ; graphics.c:1401      LDI16 RP0,0x007E
.org 0x5086
    PUSH16 RP0 ; graphics.c:1402      PUSH16 RP0
.org 0x5088
    LDXI16 RP0,[RP3+0] ; graphics.c:1403      LDXI16 RP0,[RP3+0]
.org 0x508B
    ANDI R0,0x08 ; graphics.c:1404      ANDI R0,8
.org 0x508E
    LDI R1,0x00 ; graphics.c:1405      LDI R1,0
.org 0x5091
    OR R0,R1 ; graphics.c:1406      OR R0,R1
.org 0x5093
    BEQ +6 ; graphics.c:1407      BEQ L_113
.org 0x5095
    LDI16 RP0,0x8010 ; graphics.c:1409      LDI16 RP0,0x8010
.org 0x5099
    JR +4 ; graphics.c:1410      JR L_114
.org 0x509B
    LDI16 RP0,0x8008 ; graphics.c:1412      LDI16 RP0,0x8008
.org 0x509F
    PUSH16 RP0 ; graphics.c:1414      PUSH16 RP0
.org 0x50A1
    LDI16 RP0,0x0003 ; graphics.c:1415      LDI16 RP0,0x0003
.org 0x50A5
    LDI R1,0x00 ; graphics.c:1416      LDI R1,0
.org 0x50A8
    PUSH16 RP0 ; graphics.c:1417      PUSH16 RP0
.org 0x50AA
    CALL 0x50F6 ; graphics.c:1418      CALL fn_sprite_78
.org 0x50AD
    ADJSP +10 ; graphics.c:1419      ADJSP +10
.org 0x50AF
    LDI16 RP0,0x000C ; graphics.c:1421      LDI16 RP0,0x000C
.org 0x50B3
    LDI R1,0x00 ; graphics.c:1422      LDI R1,0
.org 0x50B6
    PUSH16 RP0 ; graphics.c:1423      PUSH16 RP0
.org 0x50B8
    LDI16 RP0,0x0098 ; graphics.c:1424      LDI16 RP0,0x0098
.org 0x50BC
    PUSH16 RP0 ; graphics.c:1425      PUSH16 RP0
.org 0x50BE
    LDI16 RP0,0x00CC ; graphics.c:1426      LDI16 RP0,0x00CC
.org 0x50C2
    PUSH16 RP0 ; graphics.c:1427      PUSH16 RP0
.org 0x50C4
    LDXI16 RP0,[RP3+0] ; graphics.c:1428      LDXI16 RP0,[RP3+0]
.org 0x50C7
    ANDI R0,0x04 ; graphics.c:1429      ANDI R0,4
.org 0x50CA
    LDI R1,0x00 ; graphics.c:1430      LDI R1,0
.org 0x50CD
    OR R0,R1 ; graphics.c:1431      OR R0,R1
.org 0x50CF
    BEQ +6 ; graphics.c:1432      BEQ L_115
.org 0x50D1
    LDI16 RP0,0x8014 ; graphics.c:1434      LDI16 RP0,0x8014
.org 0x50D5
    JR +4 ; graphics.c:1435      JR L_116
.org 0x50D7
    LDI16 RP0,0x800C ; graphics.c:1437      LDI16 RP0,0x800C
.org 0x50DB
    PUSH16 RP0 ; graphics.c:1439      PUSH16 RP0
.org 0x50DD
    LDI16 RP0,0x0003 ; graphics.c:1440      LDI16 RP0,0x0003
.org 0x50E1
    LDI R1,0x00 ; graphics.c:1441      LDI R1,0
.org 0x50E4
    PUSH16 RP0 ; graphics.c:1442      PUSH16 RP0
.org 0x50E6
    CALL 0x50F6 ; graphics.c:1443      CALL fn_sprite_78
.org 0x50E9
    ADJSP +10 ; graphics.c:1444      ADJSP +10
.org 0x50EB
    LDI16 RP0,0x0000 ; graphics.c:1446      LDI16 RP0,0
.org 0x50EF
    LDI16 RP1,0x0010 ; graphics.c:1448      LDI16 RP1,16
.org 0x50F3
    ADD16 RP3,RP1 ; graphics.c:1449      ADD16 RP3,RP1
.org 0x50F5
    RET ; graphics.c:1450      RET
.org 0x50F6
    LDI16 RP1,0x0010 ; graphics.c:1454      LDI16 RP1,16
.org 0x50FA
    SUB16 RP3,RP1 ; graphics.c:1455      SUB16 RP3,RP1
.org 0x50FC
    LDI16 RP1,0xA000 ; graphics.c:1456      LDI16 RP1,0xA000
.org 0x5100
    CMP16 RP3,RP1 ; graphics.c:1457      CMP16 RP3,RP1
.org 0x5102
    BHS +3 ; graphics.c:1458      BHS +3
.org 0x5104
    JMP 0x5C9D ; graphics.c:1459      JMP __frame_fault
.org 0x5107
    LDS16 RP0,[SP+10] ; graphics.c:1460      LDS16 RP0,[SP+10]
.org 0x510A
    STXI [RP3+0],R0 ; graphics.c:1461      STXI [RP3+0],R0
.org 0x510D
    LDS16 RP0,[SP+8] ; graphics.c:1462      LDS16 RP0,[SP+8]
.org 0x5110
    STXI16 [RP3+1],RP0 ; graphics.c:1463      STXI16 [RP3+1],RP0
.org 0x5113
    LDS16 RP0,[SP+6] ; graphics.c:1464      LDS16 RP0,[SP+6]
.org 0x5116
    STXI16 [RP3+3],RP0 ; graphics.c:1465      STXI16 [RP3+3],RP0
.org 0x5119
    LDS16 RP0,[SP+4] ; graphics.c:1466      LDS16 RP0,[SP+4]
.org 0x511C
    STXI16 [RP3+5],RP0 ; graphics.c:1467      STXI16 [RP3+5],RP0
.org 0x511F
    LDS16 RP0,[SP+2] ; graphics.c:1468      LDS16 RP0,[SP+2]
.org 0x5122
    STXI [RP3+7],R0 ; graphics.c:1469      STXI [RP3+7],R0
.org 0x5125
    LDXI R0,[RP3+7] ; graphics.c:1472      LDXI R0,[RP3+7]
.org 0x5128
    LDI R1,0x00 ; graphics.c:1473      LDI R1,0
.org 0x512B
    OR R0,R1 ; graphics.c:1474      OR R0,R1
.org 0x512D
    LDI16 RP0,0x0000 ; graphics.c:1475      LDI16 RP0,0
.org 0x5131
    BNE +2 ; graphics.c:1476      BNE +2
.org 0x5133
    INC16 RP0 ; graphics.c:1477      INC16 RP0
.org 0x5135
    OR R0,R1 ; graphics.c:1478      OR R0,R1
.org 0x5137
    BEQ +39 ; graphics.c:1479      BEQ L_122
.org 0x5139
    LDI16 RP0,0x8258 ; graphics.c:1481      LDI16 RP0,g_oldon_252
.org 0x513D
    LDXI R2,[RP3+0] ; graphics.c:1482      LDXI R2,[RP3+0]
.org 0x5140
    LDI R3,0x00 ; graphics.c:1483      LDI R3,0
.org 0x5143
    ADD16 RP0,RP1 ; graphics.c:1484      ADD16 RP0,RP1
.org 0x5145
    LDX R0,[RP0] ; graphics.c:1485      LDX R0,[RP0]
.org 0x5147
    LDI R1,0x00 ; graphics.c:1486      LDI R1,0
.org 0x514A
    OR R0,R1 ; graphics.c:1487      OR R0,R1
.org 0x514C
    LDI16 RP0,0x0000 ; graphics.c:1488      LDI16 RP0,0
.org 0x5150
    BNE +2 ; graphics.c:1489      BNE +2
.org 0x5152
    INC16 RP0 ; graphics.c:1490      INC16 RP0
.org 0x5154
    OR R0,R1 ; graphics.c:1491      OR R0,R1
.org 0x5156
    LDI16 RP0,0x0000 ; graphics.c:1492      LDI16 RP0,0
.org 0x515A
    BEQ +2 ; graphics.c:1493      BEQ +2
.org 0x515C
    INC16 RP0 ; graphics.c:1494      INC16 RP0
.org 0x515E
    JR +4 ; graphics.c:1495      JR L_123
.org 0x5160
    LDI16 RP0,0x0000 ; graphics.c:1497      LDI16 RP0,0
.org 0x5164
    OR R0,R1 ; graphics.c:1499      OR R0,R1
.org 0x5166
    BEQ +7 ; graphics.c:1500      BEQ L_120
.org 0x5168
    LDI16 RP0,0x0000 ; graphics.c:1502      LDI16 RP0,0
.org 0x516C
    JMP 0x52CA ; graphics.c:1503      JMP L_117
.org 0x516F
    LDXI R0,[RP3+7] ; graphics.c:1506      LDXI R0,[RP3+7]
.org 0x5172
    LDI R1,0x00 ; graphics.c:1507      LDI R1,0
.org 0x5175
    PUSH16 RP0 ; graphics.c:1508      PUSH16 RP0
.org 0x5177
    LDI16 RP0,0x8258 ; graphics.c:1509      LDI16 RP0,g_oldon_252
.org 0x517B
    LDXI R2,[RP3+0] ; graphics.c:1510      LDXI R2,[RP3+0]
.org 0x517E
    LDI R3,0x00 ; graphics.c:1511      LDI R3,0
.org 0x5181
    ADD16 RP0,RP1 ; graphics.c:1512      ADD16 RP0,RP1
.org 0x5183
    LDX R0,[RP0] ; graphics.c:1513      LDX R0,[RP0]
.org 0x5185
    LDI R1,0x00 ; graphics.c:1514      LDI R1,0
.org 0x5188
    MOV16 RP1,RP0 ; graphics.c:1515      MOV16 RP1,RP0
.org 0x518A
    POP16 RP0 ; graphics.c:1516      POP16 RP0
.org 0x518C
    CMP16 RP0,RP1 ; graphics.c:1517      CMP16 RP0,RP1
.org 0x518E
    BNE +49 ; graphics.c:1518      BNE L_130
.org 0x5190
    LDXI16 RP0,[RP3+1] ; graphics.c:1520      LDXI16 RP0,[RP3+1]
.org 0x5193
    PUSH16 RP0 ; graphics.c:1521      PUSH16 RP0
.org 0x5195
    LDI16 RP0,0x815C ; graphics.c:1522      LDI16 RP0,g_oldx_0
.org 0x5199
    LDXI R2,[RP3+0] ; graphics.c:1523      LDXI R2,[RP3+0]
.org 0x519C
    LDI R3,0x00 ; graphics.c:1524      LDI R3,0
.org 0x519F
    ADD16 RP1,RP1 ; graphics.c:1525      ADD16 RP1,RP1
.org 0x51A1
    ADD16 RP0,RP1 ; graphics.c:1526      ADD16 RP0,RP1
.org 0x51A3
    LDX16 RP0,[RP0] ; graphics.c:1527      LDX16 RP0,[RP0]
.org 0x51A5
    MOV16 RP1,RP0 ; graphics.c:1528      MOV16 RP1,RP0
.org 0x51A7
    POP16 RP0 ; graphics.c:1529      POP16 RP0
.org 0x51A9
    CMP16 RP0,RP1 ; graphics.c:1530      CMP16 RP0,RP1
.org 0x51AB
    LDI16 RP0,0x0001 ; graphics.c:1531      LDI16 RP0,1
.org 0x51AF
    BEQ +4 ; graphics.c:1532      BEQ +4
.org 0x51B1
    LDI16 RP0,0x0000 ; graphics.c:1533      LDI16 RP0,0
.org 0x51B5
    OR R0,R1 ; graphics.c:1534      OR R0,R1
.org 0x51B7
    LDI16 RP0,0x0000 ; graphics.c:1535      LDI16 RP0,0
.org 0x51BB
    BEQ +2 ; graphics.c:1536      BEQ +2
.org 0x51BD
    INC16 RP0 ; graphics.c:1537      INC16 RP0
.org 0x51BF
    JR +4 ; graphics.c:1538      JR L_131
.org 0x51C1
    LDI16 RP0,0x0000 ; graphics.c:1540      LDI16 RP0,0
.org 0x51C5
    OR R0,R1 ; graphics.c:1542      OR R0,R1
.org 0x51C7
    BEQ +49 ; graphics.c:1543      BEQ L_128
.org 0x51C9
    LDXI16 RP0,[RP3+3] ; graphics.c:1545      LDXI16 RP0,[RP3+3]
.org 0x51CC
    PUSH16 RP0 ; graphics.c:1546      PUSH16 RP0
.org 0x51CE
    LDI16 RP0,0x81B0 ; graphics.c:1547      LDI16 RP0,g_oldy_84
.org 0x51D2
    LDXI R2,[RP3+0] ; graphics.c:1548      LDXI R2,[RP3+0]
.org 0x51D5
    LDI R3,0x00 ; graphics.c:1549      LDI R3,0
.org 0x51D8
    ADD16 RP1,RP1 ; graphics.c:1550      ADD16 RP1,RP1
.org 0x51DA
    ADD16 RP0,RP1 ; graphics.c:1551      ADD16 RP0,RP1
.org 0x51DC
    LDX16 RP0,[RP0] ; graphics.c:1552      LDX16 RP0,[RP0]
.org 0x51DE
    MOV16 RP1,RP0 ; graphics.c:1553      MOV16 RP1,RP0
.org 0x51E0
    POP16 RP0 ; graphics.c:1554      POP16 RP0
.org 0x51E2
    CMP16 RP0,RP1 ; graphics.c:1555      CMP16 RP0,RP1
.org 0x51E4
    LDI16 RP0,0x0001 ; graphics.c:1556      LDI16 RP0,1
.org 0x51E8
    BEQ +4 ; graphics.c:1557      BEQ +4
.org 0x51EA
    LDI16 RP0,0x0000 ; graphics.c:1558      LDI16 RP0,0
.org 0x51EE
    OR R0,R1 ; graphics.c:1559      OR R0,R1
.org 0x51F0
    LDI16 RP0,0x0000 ; graphics.c:1560      LDI16 RP0,0
.org 0x51F4
    BEQ +2 ; graphics.c:1561      BEQ +2
.org 0x51F6
    INC16 RP0 ; graphics.c:1562      INC16 RP0
.org 0x51F8
    JR +4 ; graphics.c:1563      JR L_129
.org 0x51FA
    LDI16 RP0,0x0000 ; graphics.c:1565      LDI16 RP0,0
.org 0x51FE
    OR R0,R1 ; graphics.c:1567      OR R0,R1
.org 0x5200
    BEQ +49 ; graphics.c:1568      BEQ L_126
.org 0x5202
    LDXI16 RP0,[RP3+5] ; graphics.c:1570      LDXI16 RP0,[RP3+5]
.org 0x5205
    PUSH16 RP0 ; graphics.c:1571      PUSH16 RP0
.org 0x5207
    LDI16 RP0,0x8204 ; graphics.c:1572      LDI16 RP0,g_oldtile_168
.org 0x520B
    LDXI R2,[RP3+0] ; graphics.c:1573      LDXI R2,[RP3+0]
.org 0x520E
    LDI R3,0x00 ; graphics.c:1574      LDI R3,0
.org 0x5211
    ADD16 RP1,RP1 ; graphics.c:1575      ADD16 RP1,RP1
.org 0x5213
    ADD16 RP0,RP1 ; graphics.c:1576      ADD16 RP0,RP1
.org 0x5215
    LDX16 RP0,[RP0] ; graphics.c:1577      LDX16 RP0,[RP0]
.org 0x5217
    MOV16 RP1,RP0 ; graphics.c:1578      MOV16 RP1,RP0
.org 0x5219
    POP16 RP0 ; graphics.c:1579      POP16 RP0
.org 0x521B
    CMP16 RP0,RP1 ; graphics.c:1580      CMP16 RP0,RP1
.org 0x521D
    LDI16 RP0,0x0001 ; graphics.c:1581      LDI16 RP0,1
.org 0x5221
    BEQ +4 ; graphics.c:1582      BEQ +4
.org 0x5223
    LDI16 RP0,0x0000 ; graphics.c:1583      LDI16 RP0,0
.org 0x5227
    OR R0,R1 ; graphics.c:1584      OR R0,R1
.org 0x5229
    LDI16 RP0,0x0000 ; graphics.c:1585      LDI16 RP0,0
.org 0x522D
    BEQ +2 ; graphics.c:1586      BEQ +2
.org 0x522F
    INC16 RP0 ; graphics.c:1587      INC16 RP0
.org 0x5231
    JR +4 ; graphics.c:1588      JR L_127
.org 0x5233
    LDI16 RP0,0x0000 ; graphics.c:1590      LDI16 RP0,0
.org 0x5237
    OR R0,R1 ; graphics.c:1592      OR R0,R1
.org 0x5239
    BEQ +7 ; graphics.c:1593      BEQ L_124
.org 0x523B
    LDI16 RP0,0x0000 ; graphics.c:1595      LDI16 RP0,0
.org 0x523F
    JMP 0x52CA ; graphics.c:1596      JMP L_117
.org 0x5242
    LDXI R0,[RP3+0] ; graphics.c:1599      LDXI R0,[RP3+0]
.org 0x5245
    LDI R1,0x00 ; graphics.c:1600      LDI R1,0
.org 0x5248
    PUSH16 RP0 ; graphics.c:1601      PUSH16 RP0
.org 0x524A
    LDXI16 RP0,[RP3+1] ; graphics.c:1602      LDXI16 RP0,[RP3+1]
.org 0x524D
    PUSH16 RP0 ; graphics.c:1603      PUSH16 RP0
.org 0x524F
    LDXI16 RP0,[RP3+3] ; graphics.c:1604      LDXI16 RP0,[RP3+3]
.org 0x5252
    PUSH16 RP0 ; graphics.c:1605      PUSH16 RP0
.org 0x5254
    LDXI16 RP0,[RP3+5] ; graphics.c:1606      LDXI16 RP0,[RP3+5]
.org 0x5257
    PUSH16 RP0 ; graphics.c:1607      PUSH16 RP0
.org 0x5259
    LDXI R0,[RP3+7] ; graphics.c:1608      LDXI R0,[RP3+7]
.org 0x525C
    LDI R1,0x00 ; graphics.c:1609      LDI R1,0
.org 0x525F
    PUSH16 RP0 ; graphics.c:1610      PUSH16 RP0
.org 0x5261
    CALL 0x6D5A ; graphics.c:1611      CALL c_61686E385F7370726974655F736574
.org 0x5264
    ADJSP +10 ; graphics.c:1612      ADJSP +10
.org 0x5266
    LDI16 RP0,0x815C ; graphics.c:1614      LDI16 RP0,g_oldx_0
.org 0x526A
    LDXI R2,[RP3+0] ; graphics.c:1615      LDXI R2,[RP3+0]
.org 0x526D
    LDI R3,0x00 ; graphics.c:1616      LDI R3,0
.org 0x5270
    ADD16 RP1,RP1 ; graphics.c:1617      ADD16 RP1,RP1
.org 0x5272
    ADD16 RP0,RP1 ; graphics.c:1618      ADD16 RP0,RP1
.org 0x5274
    PUSH16 RP0 ; graphics.c:1619      PUSH16 RP0
.org 0x5276
    LDXI16 RP0,[RP3+1] ; graphics.c:1620      LDXI16 RP0,[RP3+1]
.org 0x5279
    POP16 RP1 ; graphics.c:1621      POP16 RP1
.org 0x527B
    STX16 [RP1],RP0 ; graphics.c:1622      STX16 [RP1],RP0
.org 0x527D
    LDI16 RP0,0x81B0 ; graphics.c:1623      LDI16 RP0,g_oldy_84
.org 0x5281
    LDXI R2,[RP3+0] ; graphics.c:1624      LDXI R2,[RP3+0]
.org 0x5284
    LDI R3,0x00 ; graphics.c:1625      LDI R3,0
.org 0x5287
    ADD16 RP1,RP1 ; graphics.c:1626      ADD16 RP1,RP1
.org 0x5289
    ADD16 RP0,RP1 ; graphics.c:1627      ADD16 RP0,RP1
.org 0x528B
    PUSH16 RP0 ; graphics.c:1628      PUSH16 RP0
.org 0x528D
    LDXI16 RP0,[RP3+3] ; graphics.c:1629      LDXI16 RP0,[RP3+3]
.org 0x5290
    POP16 RP1 ; graphics.c:1630      POP16 RP1
.org 0x5292
    STX16 [RP1],RP0 ; graphics.c:1631      STX16 [RP1],RP0
.org 0x5294
    LDI16 RP0,0x8204 ; graphics.c:1632      LDI16 RP0,g_oldtile_168
.org 0x5298
    LDXI R2,[RP3+0] ; graphics.c:1633      LDXI R2,[RP3+0]
.org 0x529B
    LDI R3,0x00 ; graphics.c:1634      LDI R3,0
.org 0x529E
    ADD16 RP1,RP1 ; graphics.c:1635      ADD16 RP1,RP1
.org 0x52A0
    ADD16 RP0,RP1 ; graphics.c:1636      ADD16 RP0,RP1
.org 0x52A2
    PUSH16 RP0 ; graphics.c:1637      PUSH16 RP0
.org 0x52A4
    LDXI16 RP0,[RP3+5] ; graphics.c:1638      LDXI16 RP0,[RP3+5]
.org 0x52A7
    POP16 RP1 ; graphics.c:1639      POP16 RP1
.org 0x52A9
    STX16 [RP1],RP0 ; graphics.c:1640      STX16 [RP1],RP0
.org 0x52AB
    LDI16 RP0,0x8258 ; graphics.c:1641      LDI16 RP0,g_oldon_252
.org 0x52AF
    LDXI R2,[RP3+0] ; graphics.c:1642      LDXI R2,[RP3+0]
.org 0x52B2
    LDI R3,0x00 ; graphics.c:1643      LDI R3,0
.org 0x52B5
    ADD16 RP0,RP1 ; graphics.c:1644      ADD16 RP0,RP1
.org 0x52B7
    PUSH16 RP0 ; graphics.c:1645      PUSH16 RP0
.org 0x52B9
    LDXI R0,[RP3+7] ; graphics.c:1646      LDXI R0,[RP3+7]
.org 0x52BC
    LDI R1,0x00 ; graphics.c:1647      LDI R1,0
.org 0x52BF
    LDI R1,0x00 ; graphics.c:1648      LDI R1,0
.org 0x52C2
    POP16 RP1 ; graphics.c:1649      POP16 RP1
.org 0x52C4
    STX [RP1],R0 ; graphics.c:1650      STX [RP1],R0
.org 0x52C6
    LDI16 RP0,0x0000 ; graphics.c:1652      LDI16 RP0,0
.org 0x52CA
    LDI16 RP1,0x0010 ; graphics.c:1654      LDI16 RP1,16
.org 0x52CE
    ADD16 RP3,RP1 ; graphics.c:1655      ADD16 RP3,RP1
.org 0x52D0
    RET ; graphics.c:1656      RET
.org 0x52D1
    LDI16 RP1,0x000D ; graphics.c:1660      LDI16 RP1,13
.org 0x52D5
    SUB16 RP3,RP1 ; graphics.c:1661      SUB16 RP3,RP1
.org 0x52D7
    LDI16 RP1,0xA000 ; graphics.c:1662      LDI16 RP1,0xA000
.org 0x52DB
    CMP16 RP3,RP1 ; graphics.c:1663      CMP16 RP3,RP1
.org 0x52DD
    BHS +3 ; graphics.c:1664      BHS +3
.org 0x52DF
    JMP 0x5C9D ; graphics.c:1665      JMP __frame_fault
.org 0x52E2
    LDS16 RP0,[SP+6] ; graphics.c:1666      LDS16 RP0,[SP+6]
.org 0x52E5
    STXI16 [RP3+0],RP0 ; graphics.c:1667      STXI16 [RP3+0],RP0
.org 0x52E8
    LDS16 RP0,[SP+4] ; graphics.c:1668      LDS16 RP0,[SP+4]
.org 0x52EB
    STXI16 [RP3+2],RP0 ; graphics.c:1669      STXI16 [RP3+2],RP0
.org 0x52EE
    LDS16 RP0,[SP+2] ; graphics.c:1670      LDS16 RP0,[SP+2]
.org 0x52F1
    STXI16 [RP3+4],RP0 ; graphics.c:1671      STXI16 [RP3+4],RP0
.org 0x52F4
    LDXI16 RP0,[RP3+4] ; graphics.c:1680      LDXI16 RP0,[RP3+4]
.org 0x52F7
    LDX R0,[RP0] ; graphics.c:1681      LDX R0,[RP0]
.org 0x52F9
    LDI R1,0x00 ; graphics.c:1682      LDI R1,0
.org 0x52FC
    OR R0,R1 ; graphics.c:1683      OR R0,R1
.org 0x52FE
    BNE +3 ; graphics.c:1684      BNE +3
.org 0x5300
    JMP 0x550C ; graphics.c:1685      JMP L_143
.org 0x5303
    LDI16 RP0,0x0000 ; graphics.c:1687      LDI16 RP0,0x0000
.org 0x5307
    LDI R1,0x00 ; graphics.c:1688      LDI R1,0
.org 0x530A
    STXI [RP3+10],R0 ; graphics.c:1689      STXI [RP3+10],R0
.org 0x530D
    LDI16 RP0,0x84BD ; graphics.c:1691      LDI16 RP0,g_glyph_chars_865
.org 0x5311
    LDXI R2,[RP3+10] ; graphics.c:1692      LDXI R2,[RP3+10]
.org 0x5314
    LDI R3,0x00 ; graphics.c:1693      LDI R3,0
.org 0x5317
    ADD16 RP0,RP1 ; graphics.c:1694      ADD16 RP0,RP1
.org 0x5319
    LDX R0,[RP0] ; graphics.c:1695      LDX R0,[RP0]
.org 0x531B
    LDI R1,0x00 ; graphics.c:1696      LDI R1,0
.org 0x531E
    OR R0,R1 ; graphics.c:1697      OR R0,R1
.org 0x5320
    BEQ +55 ; graphics.c:1698      BEQ L_149
.org 0x5322
    LDI16 RP0,0x84BD ; graphics.c:1700      LDI16 RP0,g_glyph_chars_865
.org 0x5326
    LDXI R2,[RP3+10] ; graphics.c:1701      LDXI R2,[RP3+10]
.org 0x5329
    LDI R3,0x00 ; graphics.c:1702      LDI R3,0
.org 0x532C
    ADD16 RP0,RP1 ; graphics.c:1703      ADD16 RP0,RP1
.org 0x532E
    LDX R0,[RP0] ; graphics.c:1704      LDX R0,[RP0]
.org 0x5330
    LDI R1,0x00 ; graphics.c:1705      LDI R1,0
.org 0x5333
    PUSH16 RP0 ; graphics.c:1706      PUSH16 RP0
.org 0x5335
    LDXI16 RP0,[RP3+4] ; graphics.c:1707      LDXI16 RP0,[RP3+4]
.org 0x5338
    LDX R0,[RP0] ; graphics.c:1708      LDX R0,[RP0]
.org 0x533A
    LDI R1,0x00 ; graphics.c:1709      LDI R1,0
.org 0x533D
    MOV16 RP1,RP0 ; graphics.c:1710      MOV16 RP1,RP0
.org 0x533F
    POP16 RP0 ; graphics.c:1711      POP16 RP0
.org 0x5341
    CMP16 RP0,RP1 ; graphics.c:1712      CMP16 RP0,RP1
.org 0x5343
    LDI16 RP0,0x0001 ; graphics.c:1713      LDI16 RP0,1
.org 0x5347
    BNE +4 ; graphics.c:1714      BNE +4
.org 0x5349
    LDI16 RP0,0x0000 ; graphics.c:1715      LDI16 RP0,0
.org 0x534D
    OR R0,R1 ; graphics.c:1716      OR R0,R1
.org 0x534F
    LDI16 RP0,0x0000 ; graphics.c:1717      LDI16 RP0,0
.org 0x5353
    BEQ +2 ; graphics.c:1718      BEQ +2
.org 0x5355
    INC16 RP0 ; graphics.c:1719      INC16 RP0
.org 0x5357
    JR +4 ; graphics.c:1720      JR L_150
.org 0x5359
    LDI16 RP0,0x0000 ; graphics.c:1722      LDI16 RP0,0
.org 0x535D
    OR R0,R1 ; graphics.c:1724      OR R0,R1
.org 0x535F
    BEQ +20 ; graphics.c:1725      BEQ L_148
.org 0x5361
    LDXI R0,[RP3+10] ; graphics.c:1727      LDXI R0,[RP3+10]
.org 0x5364
    LDI R1,0x00 ; graphics.c:1728      LDI R1,0
.org 0x5367
    MOV16 RP2,RP0 ; graphics.c:1729      MOV16 RP2,RP0
.org 0x5369
    INC16 RP0 ; graphics.c:1730      INC16 RP0
.org 0x536B
    LDI R1,0x00 ; graphics.c:1731      LDI R1,0
.org 0x536E
    STXI [RP3+10],R0 ; graphics.c:1732      STXI [RP3+10],R0
.org 0x5371
    MOV16 RP0,RP2 ; graphics.c:1733      MOV16 RP0,RP2
.org 0x5373
    JR -104 ; graphics.c:1735      JR L_146
.org 0x5375
    LDI16 RP0,0x84BD ; graphics.c:1739      LDI16 RP0,g_glyph_chars_865
.org 0x5379
    LDXI R2,[RP3+10] ; graphics.c:1740      LDXI R2,[RP3+10]
.org 0x537C
    LDI R3,0x00 ; graphics.c:1741      LDI R3,0
.org 0x537F
    ADD16 RP0,RP1 ; graphics.c:1742      ADD16 RP0,RP1
.org 0x5381
    LDX R0,[RP0] ; graphics.c:1743      LDX R0,[RP0]
.org 0x5383
    LDI R1,0x00 ; graphics.c:1744      LDI R1,0
.org 0x5386
    OR R0,R1 ; graphics.c:1745      OR R0,R1
.org 0x5388
    LDI16 RP0,0x0000 ; graphics.c:1746      LDI16 RP0,0
.org 0x538C
    BNE +2 ; graphics.c:1747      BNE +2
.org 0x538E
    INC16 RP0 ; graphics.c:1748      INC16 RP0
.org 0x5390
    OR R0,R1 ; graphics.c:1749      OR R0,R1
.org 0x5392
    BEQ +10 ; graphics.c:1750      BEQ L_151
.org 0x5394
    LDI16 RP0,0x0024 ; graphics.c:1752      LDI16 RP0,0x0024
.org 0x5398
    LDI R1,0x00 ; graphics.c:1753      LDI R1,0
.org 0x539B
    STXI [RP3+10],R0 ; graphics.c:1754      STXI [RP3+10],R0
.org 0x539E
    LDXI R0,[RP3+10] ; graphics.c:1757      LDXI R0,[RP3+10]
.org 0x53A1
    LDI R1,0x00 ; graphics.c:1758      LDI R1,0
.org 0x53A4
    SHL R0 ; graphics.c:1759      SHL R0
.org 0x53A6
    RCL R1 ; graphics.c:1760      RCL R1
.org 0x53A8
    SHL R0 ; graphics.c:1761      SHL R0
.org 0x53AA
    RCL R1 ; graphics.c:1762      RCL R1
.org 0x53AC
    SHL R0 ; graphics.c:1763      SHL R0
.org 0x53AE
    RCL R1 ; graphics.c:1764      RCL R1
.org 0x53B0
    STXI16 [RP3+8],RP0 ; graphics.c:1765      STXI16 [RP3+8],RP0
.org 0x53B3
    LDI16 RP0,0x0000 ; graphics.c:1767      LDI16 RP0,0x0000
.org 0x53B7
    LDI R1,0x00 ; graphics.c:1768      LDI R1,0
.org 0x53BA
    STXI [RP3+11],R0 ; graphics.c:1769      STXI [RP3+11],R0
.org 0x53BD
    LDXI R0,[RP3+11] ; graphics.c:1771      LDXI R0,[RP3+11]
.org 0x53C0
    LDI R1,0x00 ; graphics.c:1772      LDI R1,0
.org 0x53C3
    LDI16 RP1,0x0008 ; graphics.c:1773      LDI16 RP1,0x0008
.org 0x53C7
    CMP16 RP0,RP1 ; graphics.c:1774      CMP16 RP0,RP1
.org 0x53C9
    BLT +3 ; graphics.c:1775      BLT +3
.org 0x53CB
    JMP 0x54F1 ; graphics.c:1776      JMP L_156
.org 0x53CE
    LDXI16 RP0,[RP3+2] ; graphics.c:1778      LDXI16 RP0,[RP3+2]
.org 0x53D1
    LDXI R2,[RP3+11] ; graphics.c:1779      LDXI R2,[RP3+11]
.org 0x53D4
    LDI R3,0x00 ; graphics.c:1780      LDI R3,0
.org 0x53D7
    ADD16 RP0,RP1 ; graphics.c:1781      ADD16 RP0,RP1
.org 0x53D9
    LDI16 RP1,0x00A0 ; graphics.c:1782      LDI16 RP1,0x00A0
.org 0x53DD
    CALL 0x5CA0 ; graphics.c:1783      CALL __mul
.org 0x53E0
    PUSH16 RP0 ; graphics.c:1784      PUSH16 RP0
.org 0x53E2
    LDXI16 RP0,[RP3+0] ; graphics.c:1785      LDXI16 RP0,[RP3+0]
.org 0x53E5
    SHR R1 ; graphics.c:1786      SHR R1
.org 0x53E7
    RCR R0 ; graphics.c:1787      RCR R0
.org 0x53E9
    MOV16 RP1,RP0 ; graphics.c:1788      MOV16 RP1,RP0
.org 0x53EB
    POP16 RP0 ; graphics.c:1789      POP16 RP0
.org 0x53ED
    ADD16 RP0,RP1 ; graphics.c:1790      ADD16 RP0,RP1
.org 0x53EF
    STXI16 [RP3+6],RP0 ; graphics.c:1791      STXI16 [RP3+6],RP0
.org 0x53F2
    LDI16 RP0,0xF104 ; graphics.c:1792      LDI16 RP0,0xF104
.org 0x53F6
    PUSH16 RP0 ; graphics.c:1793      PUSH16 RP0
.org 0x53F8
    LDXI16 RP0,[RP3+6] ; graphics.c:1794      LDXI16 RP0,[RP3+6]
.org 0x53FB
    LDI R1,0x00 ; graphics.c:1795      LDI R1,0
.org 0x53FE
    LDI R1,0x00 ; graphics.c:1796      LDI R1,0
.org 0x5401
    POP16 RP1 ; graphics.c:1797      POP16 RP1
.org 0x5403
    STX [RP1],R0 ; graphics.c:1798      STX [RP1],R0
.org 0x5405
    LDI16 RP0,0xF105 ; graphics.c:1799      LDI16 RP0,0xF105
.org 0x5409
    PUSH16 RP0 ; graphics.c:1800      PUSH16 RP0
.org 0x540B
    LDXI16 RP0,[RP3+6] ; graphics.c:1801      LDXI16 RP0,[RP3+6]
.org 0x540E
    MOV R0,R1 ; graphics.c:1802      MOV R0,R1
.org 0x5410
    LDI R1,0x00 ; graphics.c:1803      LDI R1,0
.org 0x5413
    LDI R1,0x00 ; graphics.c:1804      LDI R1,0
.org 0x5416
    LDI R1,0x00 ; graphics.c:1805      LDI R1,0
.org 0x5419
    POP16 RP1 ; graphics.c:1806      POP16 RP1
.org 0x541B
    STX [RP1],R0 ; graphics.c:1807      STX [RP1],R0
.org 0x541D
    LDI16 RP0,0xF107 ; graphics.c:1808      LDI16 RP0,0xF107
.org 0x5421
    PUSH16 RP0 ; graphics.c:1809      PUSH16 RP0
.org 0x5423
    LDI16 RP0,0x0001 ; graphics.c:1810      LDI16 RP0,0x0001
.org 0x5427
    LDI R1,0x00 ; graphics.c:1811      LDI R1,0
.org 0x542A
    POP16 RP1 ; graphics.c:1812      POP16 RP1
.org 0x542C
    STX [RP1],R0 ; graphics.c:1813      STX [RP1],R0
.org 0x542E
    LDI16 RP0,0x84E3 ; graphics.c:1815      LDI16 RP0,g_glyph_data_903
.org 0x5432
    PUSH16 RP0 ; graphics.c:1816      PUSH16 RP0
.org 0x5434
    LDXI16 RP0,[RP3+8] ; graphics.c:1817      LDXI16 RP0,[RP3+8]
.org 0x5437
    MOV16 RP2,RP0 ; graphics.c:1818      MOV16 RP2,RP0
.org 0x5439
    INC16 RP0 ; graphics.c:1819      INC16 RP0
.org 0x543B
    STXI16 [RP3+8],RP0 ; graphics.c:1820      STXI16 [RP3+8],RP0
.org 0x543E
    MOV16 RP0,RP2 ; graphics.c:1821      MOV16 RP0,RP2
.org 0x5440
    MOV16 RP1,RP0 ; graphics.c:1822      MOV16 RP1,RP0
.org 0x5442
    POP16 RP0 ; graphics.c:1823      POP16 RP0
.org 0x5444
    ADD16 RP0,RP1 ; graphics.c:1824      ADD16 RP0,RP1
.org 0x5446
    LDX R0,[RP0] ; graphics.c:1825      LDX R0,[RP0]
.org 0x5448
    LDI R1,0x00 ; graphics.c:1826      LDI R1,0
.org 0x544B
    LDI R1,0x00 ; graphics.c:1827      LDI R1,0
.org 0x544E
    STXI [RP3+12],R0 ; graphics.c:1828      STXI [RP3+12],R0
.org 0x5451
    LDI16 RP0,0xF106 ; graphics.c:1829      LDI16 RP0,0xF106
.org 0x5455
    PUSH16 RP0 ; graphics.c:1830      PUSH16 RP0
.org 0x5457
    LDI16 RP0,0x860B ; graphics.c:1831      LDI16 RP0,g_pixel_pair_1199
.org 0x545B
    PUSH16 RP0 ; graphics.c:1832      PUSH16 RP0
.org 0x545D
    LDXI R0,[RP3+12] ; graphics.c:1833      LDXI R0,[RP3+12]
.org 0x5460
    LDI R1,0x00 ; graphics.c:1834      LDI R1,0
.org 0x5463
    LDI R2,0x04 ; graphics.c:1835      LDI R2,4
.org 0x5466
    SAR R1 ; graphics.c:1837      SAR R1
.org 0x5468
    RCR R0 ; graphics.c:1838      RCR R0
.org 0x546A
    DEC R2 ; graphics.c:1839      DEC R2
.org 0x546C
    BNE -8 ; graphics.c:1840      BNE L_158
.org 0x546E
    MOV16 RP1,RP0 ; graphics.c:1841      MOV16 RP1,RP0
.org 0x5470
    POP16 RP0 ; graphics.c:1842      POP16 RP0
.org 0x5472
    ADD16 RP0,RP1 ; graphics.c:1843      ADD16 RP0,RP1
.org 0x5474
    LDX R0,[RP0] ; graphics.c:1844      LDX R0,[RP0]
.org 0x5476
    LDI R1,0x00 ; graphics.c:1845      LDI R1,0
.org 0x5479
    LDI R1,0x00 ; graphics.c:1846      LDI R1,0
.org 0x547C
    POP16 RP1 ; graphics.c:1847      POP16 RP1
.org 0x547E
    STX [RP1],R0 ; graphics.c:1848      STX [RP1],R0
.org 0x5480
    LDI16 RP0,0xF106 ; graphics.c:1849      LDI16 RP0,0xF106
.org 0x5484
    PUSH16 RP0 ; graphics.c:1850      PUSH16 RP0
.org 0x5486
    LDI16 RP0,0x860B ; graphics.c:1851      LDI16 RP0,g_pixel_pair_1199
.org 0x548A
    PUSH16 RP0 ; graphics.c:1852      PUSH16 RP0
.org 0x548C
    LDXI R0,[RP3+12] ; graphics.c:1853      LDXI R0,[RP3+12]
.org 0x548F
    LDI R1,0x00 ; graphics.c:1854      LDI R1,0
.org 0x5492
    SAR R1 ; graphics.c:1855      SAR R1
.org 0x5494
    RCR R0 ; graphics.c:1856      RCR R0
.org 0x5496
    SAR R1 ; graphics.c:1857      SAR R1
.org 0x5498
    RCR R0 ; graphics.c:1858      RCR R0
.org 0x549A
    ANDI R0,0x03 ; graphics.c:1859      ANDI R0,3
.org 0x549D
    LDI R1,0x00 ; graphics.c:1860      LDI R1,0
.org 0x54A0
    MOV16 RP1,RP0 ; graphics.c:1861      MOV16 RP1,RP0
.org 0x54A2
    POP16 RP0 ; graphics.c:1862      POP16 RP0
.org 0x54A4
    ADD16 RP0,RP1 ; graphics.c:1863      ADD16 RP0,RP1
.org 0x54A6
    LDX R0,[RP0] ; graphics.c:1864      LDX R0,[RP0]
.org 0x54A8
    LDI R1,0x00 ; graphics.c:1865      LDI R1,0
.org 0x54AB
    LDI R1,0x00 ; graphics.c:1866      LDI R1,0
.org 0x54AE
    POP16 RP1 ; graphics.c:1867      POP16 RP1
.org 0x54B0
    STX [RP1],R0 ; graphics.c:1868      STX [RP1],R0
.org 0x54B2
    LDI16 RP0,0xF106 ; graphics.c:1869      LDI16 RP0,0xF106
.org 0x54B6
    PUSH16 RP0 ; graphics.c:1870      PUSH16 RP0
.org 0x54B8
    LDI16 RP0,0x860B ; graphics.c:1871      LDI16 RP0,g_pixel_pair_1199
.org 0x54BC
    PUSH16 RP0 ; graphics.c:1872      PUSH16 RP0
.org 0x54BE
    LDXI R0,[RP3+12] ; graphics.c:1873      LDXI R0,[RP3+12]
.org 0x54C1
    LDI R1,0x00 ; graphics.c:1874      LDI R1,0
.org 0x54C4
    ANDI R0,0x03 ; graphics.c:1875      ANDI R0,3
.org 0x54C7
    LDI R1,0x00 ; graphics.c:1876      LDI R1,0
.org 0x54CA
    MOV16 RP1,RP0 ; graphics.c:1877      MOV16 RP1,RP0
.org 0x54CC
    POP16 RP0 ; graphics.c:1878      POP16 RP0
.org 0x54CE
    ADD16 RP0,RP1 ; graphics.c:1879      ADD16 RP0,RP1
.org 0x54D0
    LDX R0,[RP0] ; graphics.c:1880      LDX R0,[RP0]
.org 0x54D2
    LDI R1,0x00 ; graphics.c:1881      LDI R1,0
.org 0x54D5
    LDI R1,0x00 ; graphics.c:1882      LDI R1,0
.org 0x54D8
    POP16 RP1 ; graphics.c:1883      POP16 RP1
.org 0x54DA
    STX [RP1],R0 ; graphics.c:1884      STX [RP1],R0
.org 0x54DC
    LDXI R0,[RP3+11] ; graphics.c:1888      LDXI R0,[RP3+11]
.org 0x54DF
    LDI R1,0x00 ; graphics.c:1889      LDI R1,0
.org 0x54E2
    MOV16 RP2,RP0 ; graphics.c:1890      MOV16 RP2,RP0
.org 0x54E4
    INC16 RP0 ; graphics.c:1891      INC16 RP0
.org 0x54E6
    LDI R1,0x00 ; graphics.c:1892      LDI R1,0
.org 0x54E9
    STXI [RP3+11],R0 ; graphics.c:1893      STXI [RP3+11],R0
.org 0x54EC
    MOV16 RP0,RP2 ; graphics.c:1894      MOV16 RP0,RP2
.org 0x54EE
    JMP 0x53BD ; graphics.c:1895      JMP L_154
.org 0x54F1
    LDXI16 RP0,[RP3+0] ; graphics.c:1899      LDXI16 RP0,[RP3+0]
.org 0x54F4
    LDI16 RP1,0x0006 ; graphics.c:1900      LDI16 RP1,0x0006
.org 0x54F8
    ADD16 RP0,RP1 ; graphics.c:1901      ADD16 RP0,RP1
.org 0x54FA
    STXI16 [RP3+0],RP0 ; graphics.c:1902      STXI16 [RP3+0],RP0
.org 0x54FD
    LDXI16 RP0,[RP3+4] ; graphics.c:1903      LDXI16 RP0,[RP3+4]
.org 0x5500
    MOV16 RP2,RP0 ; graphics.c:1904      MOV16 RP2,RP0
.org 0x5502
    INC16 RP0 ; graphics.c:1905      INC16 RP0
.org 0x5504
    STXI16 [RP3+4],RP0 ; graphics.c:1906      STXI16 [RP3+4],RP0
.org 0x5507
    MOV16 RP0,RP2 ; graphics.c:1907      MOV16 RP0,RP2
.org 0x5509
    JMP 0x52F4 ; graphics.c:1911      JMP L_141
.org 0x550C
    LDI16 RP0,0x0000 ; graphics.c:1915      LDI16 RP0,0
.org 0x5510
    LDI16 RP1,0x000D ; graphics.c:1917      LDI16 RP1,13
.org 0x5514
    ADD16 RP3,RP1 ; graphics.c:1918      ADD16 RP3,RP1
.org 0x5516
    RET ; graphics.c:1919      RET
.org 0x5517
    LDI16 RP1,0x000C ; graphics.c:1923      LDI16 RP1,12
.org 0x551B
    SUB16 RP3,RP1 ; graphics.c:1924      SUB16 RP3,RP1
.org 0x551D
    LDI16 RP1,0xA000 ; graphics.c:1925      LDI16 RP1,0xA000
.org 0x5521
    CMP16 RP3,RP1 ; graphics.c:1926      CMP16 RP3,RP1
.org 0x5523
    BHS +3 ; graphics.c:1927      BHS +3
.org 0x5525
    JMP 0x5C9D ; graphics.c:1928      JMP __frame_fault
.org 0x5528
    LDI16 RP0,0x0000 ; graphics.c:1937      LDI16 RP0,0x0000
.org 0x552C
    LDI R1,0x00 ; graphics.c:1938      LDI R1,0
.org 0x552F
    STXI [RP3+0],R0 ; graphics.c:1939      STXI [RP3+0],R0
.org 0x5532
    LDXI R0,[RP3+0] ; graphics.c:1941      LDXI R0,[RP3+0]
.org 0x5535
    LDI R1,0x00 ; graphics.c:1942      LDI R1,0
.org 0x5538
    LDI16 RP1,0x0003 ; graphics.c:1943      LDI16 RP1,0x0003
.org 0x553C
    CMP16 RP0,RP1 ; graphics.c:1944      CMP16 RP0,RP1
.org 0x553E
    BLT +3 ; graphics.c:1945      BLT +3
.org 0x5540
    JMP 0x56EA ; graphics.c:1946      JMP L_171
.org 0x5543
    LDXI R0,[RP3+0] ; graphics.c:1947      LDXI R0,[RP3+0]
.org 0x5546
    LDI R1,0x00 ; graphics.c:1948      LDI R1,0
.org 0x5549
    LD R2,[0x8147] ; graphics.c:1949      LD R2,[c_6C69766573]
.org 0x554D
    LDI R3,0x00 ; graphics.c:1950      LDI R3,0
.org 0x5550
    CMP16 RP0,RP1 ; graphics.c:1951      CMP16 RP0,RP1
.org 0x5552
    BGE +6 ; graphics.c:1952      BGE L_173
.org 0x5554
    LDI16 RP0,0x0009 ; graphics.c:1954      LDI16 RP0,0x0009
.org 0x5558
    JR +4 ; graphics.c:1955      JR L_174
.org 0x555A
    LDI16 RP0,0x000B ; graphics.c:1957      LDI16 RP0,0x000B
.org 0x555E
    LDI R1,0x00 ; graphics.c:1959      LDI R1,0
.org 0x5561
    STXI [RP3+3],R0 ; graphics.c:1960      STXI [RP3+3],R0
.org 0x5564
    LDI16 RP0,0x0000 ; graphics.c:1961      LDI16 RP0,0x0000
.org 0x5568
    LDI R1,0x00 ; graphics.c:1962      LDI R1,0
.org 0x556B
    STXI [RP3+1],R0 ; graphics.c:1963      STXI [RP3+1],R0
.org 0x556E
    LDXI R0,[RP3+1] ; graphics.c:1965      LDXI R0,[RP3+1]
.org 0x5571
    LDI R1,0x00 ; graphics.c:1966      LDI R1,0
.org 0x5574
    LDI16 RP1,0x0008 ; graphics.c:1967      LDI16 RP1,0x0008
.org 0x5578
    CMP16 RP0,RP1 ; graphics.c:1968      CMP16 RP0,RP1
.org 0x557A
    BLT +3 ; graphics.c:1969      BLT +3
.org 0x557C
    JMP 0x56D5 ; graphics.c:1970      JMP L_178
.org 0x557F
    LDI16 RP0,0x0004 ; graphics.c:1971      LDI16 RP0,0x0004
.org 0x5583
    LDXI R2,[RP3+1] ; graphics.c:1972      LDXI R2,[RP3+1]
.org 0x5586
    LDI R3,0x00 ; graphics.c:1973      LDI R3,0
.org 0x5589
    ADD16 RP0,RP1 ; graphics.c:1974      ADD16 RP0,RP1
.org 0x558B
    LDI16 RP1,0x00A0 ; graphics.c:1975      LDI16 RP1,0x00A0
.org 0x558F
    CALL 0x5CA0 ; graphics.c:1976      CALL __mul
.org 0x5592
    LDI16 RP1,0x0084 ; graphics.c:1977      LDI16 RP1,0x0084
.org 0x5596
    ADD16 RP0,RP1 ; graphics.c:1978      ADD16 RP0,RP1
.org 0x5598
    PUSH16 RP0 ; graphics.c:1979      PUSH16 RP0
.org 0x559A
    LDXI R0,[RP3+0] ; graphics.c:1980      LDXI R0,[RP3+0]
.org 0x559D
    LDI R1,0x00 ; graphics.c:1981      LDI R1,0
.org 0x55A0
    LDI16 RP1,0x0006 ; graphics.c:1982      LDI16 RP1,0x0006
.org 0x55A4
    CALL 0x5CA0 ; graphics.c:1983      CALL __mul
.org 0x55A7
    MOV16 RP1,RP0 ; graphics.c:1984      MOV16 RP1,RP0
.org 0x55A9
    POP16 RP0 ; graphics.c:1985      POP16 RP0
.org 0x55AB
    ADD16 RP0,RP1 ; graphics.c:1986      ADD16 RP0,RP1
.org 0x55AD
    STXI16 [RP3+4],RP0 ; graphics.c:1987      STXI16 [RP3+4],RP0
.org 0x55B0
    LDI16 RP0,0xF104 ; graphics.c:1988      LDI16 RP0,0xF104
.org 0x55B4
    PUSH16 RP0 ; graphics.c:1989      PUSH16 RP0
.org 0x55B6
    LDXI16 RP0,[RP3+4] ; graphics.c:1990      LDXI16 RP0,[RP3+4]
.org 0x55B9
    LDI R1,0x00 ; graphics.c:1991      LDI R1,0
.org 0x55BC
    LDI R1,0x00 ; graphics.c:1992      LDI R1,0
.org 0x55BF
    POP16 RP1 ; graphics.c:1993      POP16 RP1
.org 0x55C1
    STX [RP1],R0 ; graphics.c:1994      STX [RP1],R0
.org 0x55C3
    LDI16 RP0,0xF105 ; graphics.c:1995      LDI16 RP0,0xF105
.org 0x55C7
    PUSH16 RP0 ; graphics.c:1996      PUSH16 RP0
.org 0x55C9
    LDXI16 RP0,[RP3+4] ; graphics.c:1997      LDXI16 RP0,[RP3+4]
.org 0x55CC
    MOV R0,R1 ; graphics.c:1998      MOV R0,R1
.org 0x55CE
    LDI R1,0x00 ; graphics.c:1999      LDI R1,0
.org 0x55D1
    LDI R1,0x00 ; graphics.c:2000      LDI R1,0
.org 0x55D4
    LDI R1,0x00 ; graphics.c:2001      LDI R1,0
.org 0x55D7
    POP16 RP1 ; graphics.c:2002      POP16 RP1
.org 0x55D9
    STX [RP1],R0 ; graphics.c:2003      STX [RP1],R0
.org 0x55DB
    LDI16 RP0,0xF107 ; graphics.c:2004      LDI16 RP0,0xF107
.org 0x55DF
    PUSH16 RP0 ; graphics.c:2005      PUSH16 RP0
.org 0x55E1
    LDI16 RP0,0x0001 ; graphics.c:2006      LDI16 RP0,0x0001
.org 0x55E5
    LDI R1,0x00 ; graphics.c:2007      LDI R1,0
.org 0x55E8
    POP16 RP1 ; graphics.c:2008      POP16 RP1
.org 0x55EA
    STX [RP1],R0 ; graphics.c:2009      STX [RP1],R0
.org 0x55EC
    LDI16 RP0,0x0000 ; graphics.c:2010      LDI16 RP0,0x0000
.org 0x55F0
    LDI R1,0x00 ; graphics.c:2011      LDI R1,0
.org 0x55F3
    STXI [RP3+2],R0 ; graphics.c:2012      STXI [RP3+2],R0
.org 0x55F6
    LDXI R0,[RP3+2] ; graphics.c:2014      LDXI R0,[RP3+2]
.org 0x55F9
    LDI R1,0x00 ; graphics.c:2015      LDI R1,0
.org 0x55FC
    LDI16 RP1,0x0008 ; graphics.c:2016      LDI16 RP1,0x0008
.org 0x5600
    CMP16 RP0,RP1 ; graphics.c:2017      CMP16 RP0,RP1
.org 0x5602
    BLT +3 ; graphics.c:2018      BLT +3
.org 0x5604
    JMP 0x56C0 ; graphics.c:2019      JMP L_183
.org 0x5607
    LDI16 RP0,0xF106 ; graphics.c:2020      LDI16 RP0,0xF106
.org 0x560B
    PUSH16 RP0 ; graphics.c:2021      PUSH16 RP0
.org 0x560D
    LDI16 RP0,0x867B ; graphics.c:2022      LDI16 RP0,g_shape_1311
.org 0x5611
    LDXI R2,[RP3+1] ; graphics.c:2023      LDXI R2,[RP3+1]
.org 0x5614
    LDI R3,0x00 ; graphics.c:2024      LDI R3,0
.org 0x5617
    ADD16 RP0,RP1 ; graphics.c:2025      ADD16 RP0,RP1
.org 0x5619
    LDX R0,[RP0] ; graphics.c:2026      LDX R0,[RP0]
.org 0x561B
    LDI R1,0x00 ; graphics.c:2027      LDI R1,0
.org 0x561E
    PUSH16 RP0 ; graphics.c:2028      PUSH16 RP0
.org 0x5620
    LDI16 RP0,0x0080 ; graphics.c:2029      LDI16 RP0,0x0080
.org 0x5624
    LDXI R2,[RP3+2] ; graphics.c:2030      LDXI R2,[RP3+2]
.org 0x5627
    LDI R3,0x00 ; graphics.c:2031      LDI R3,0
.org 0x562A
    ANDI R2,0x0F ; graphics.c:2032      ANDI R2,15
.org 0x562D
    BEQ +8 ; graphics.c:2033      BEQ L_187
.org 0x562F
    SAR R1 ; graphics.c:2035      SAR R1
.org 0x5631
    RCR R0 ; graphics.c:2036      RCR R0
.org 0x5633
    DEC R2 ; graphics.c:2037      DEC R2
.org 0x5635
    BNE -8 ; graphics.c:2038      BNE L_186
.org 0x5637
    MOV16 RP1,RP0 ; graphics.c:2040      MOV16 RP1,RP0
.org 0x5639
    POP16 RP0 ; graphics.c:2041      POP16 RP0
.org 0x563B
    AND R0,R2 ; graphics.c:2042      AND R0,R2
.org 0x563D
    AND R1,R3 ; graphics.c:2043      AND R1,R3
.org 0x563F
    OR R0,R1 ; graphics.c:2044      OR R0,R1
.org 0x5641
    BEQ +19 ; graphics.c:2045      BEQ L_184
.org 0x5643
    LDXI R0,[RP3+3] ; graphics.c:2047      LDXI R0,[RP3+3]
.org 0x5646
    LDI R1,0x00 ; graphics.c:2048      LDI R1,0
.org 0x5649
    LDI R2,0x04 ; graphics.c:2049      LDI R2,4
.org 0x564C
    SHL R0 ; graphics.c:2051      SHL R0
.org 0x564E
    RCL R1 ; graphics.c:2052      RCL R1
.org 0x5650
    DEC R2 ; graphics.c:2053      DEC R2
.org 0x5652
    BNE -8 ; graphics.c:2054      BNE L_188
.org 0x5654
    JR +4 ; graphics.c:2055      JR L_185
.org 0x5656
    LDI16 RP0,0x0000 ; graphics.c:2057      LDI16 RP0,0x0000
.org 0x565A
    PUSH16 RP0 ; graphics.c:2059      PUSH16 RP0
.org 0x565C
    LDI16 RP0,0x867B ; graphics.c:2060      LDI16 RP0,g_shape_1311
.org 0x5660
    LDXI R2,[RP3+1] ; graphics.c:2061      LDXI R2,[RP3+1]
.org 0x5663
    LDI R3,0x00 ; graphics.c:2062      LDI R3,0
.org 0x5666
    ADD16 RP0,RP1 ; graphics.c:2063      ADD16 RP0,RP1
.org 0x5668
    LDX R0,[RP0] ; graphics.c:2064      LDX R0,[RP0]
.org 0x566A
    LDI R1,0x00 ; graphics.c:2065      LDI R1,0
.org 0x566D
    PUSH16 RP0 ; graphics.c:2066      PUSH16 RP0
.org 0x566F
    LDI16 RP0,0x0040 ; graphics.c:2067      LDI16 RP0,0x0040
.org 0x5673
    LDXI R2,[RP3+2] ; graphics.c:2068      LDXI R2,[RP3+2]
.org 0x5676
    LDI R3,0x00 ; graphics.c:2069      LDI R3,0
.org 0x5679
    ANDI R2,0x0F ; graphics.c:2070      ANDI R2,15
.org 0x567C
    BEQ +8 ; graphics.c:2071      BEQ L_192
.org 0x567E
    SAR R1 ; graphics.c:2073      SAR R1
.org 0x5680
    RCR R0 ; graphics.c:2074      RCR R0
.org 0x5682
    DEC R2 ; graphics.c:2075      DEC R2
.org 0x5684
    BNE -8 ; graphics.c:2076      BNE L_191
.org 0x5686
    MOV16 RP1,RP0 ; graphics.c:2078      MOV16 RP1,RP0
.org 0x5688
    POP16 RP0 ; graphics.c:2079      POP16 RP0
.org 0x568A
    AND R0,R2 ; graphics.c:2080      AND R0,R2
.org 0x568C
    AND R1,R3 ; graphics.c:2081      AND R1,R3
.org 0x568E
    OR R0,R1 ; graphics.c:2082      OR R0,R1
.org 0x5690
    BEQ +8 ; graphics.c:2083      BEQ L_189
.org 0x5692
    LDXI R0,[RP3+3] ; graphics.c:2085      LDXI R0,[RP3+3]
.org 0x5695
    LDI R1,0x00 ; graphics.c:2086      LDI R1,0
.org 0x5698
    JR +4 ; graphics.c:2087      JR L_190
.org 0x569A
    LDI16 RP0,0x0000 ; graphics.c:2089      LDI16 RP0,0x0000
.org 0x569E
    MOV16 RP1,RP0 ; graphics.c:2091      MOV16 RP1,RP0
.org 0x56A0
    POP16 RP0 ; graphics.c:2092      POP16 RP0
.org 0x56A2
    OR R0,R2 ; graphics.c:2093      OR R0,R2
.org 0x56A4
    OR R1,R3 ; graphics.c:2094      OR R1,R3
.org 0x56A6
    LDI R1,0x00 ; graphics.c:2095      LDI R1,0
.org 0x56A9
    POP16 RP1 ; graphics.c:2096      POP16 RP1
.org 0x56AB
    STX [RP1],R0 ; graphics.c:2097      STX [RP1],R0
.org 0x56AD
    LDXI R0,[RP3+2] ; graphics.c:2099      LDXI R0,[RP3+2]
.org 0x56B0
    LDI R1,0x00 ; graphics.c:2100      LDI R1,0
.org 0x56B3
    INC16 RP0 ; graphics.c:2101      INC16 RP0
.org 0x56B5
    INC16 RP0 ; graphics.c:2102      INC16 RP0
.org 0x56B7
    LDI R1,0x00 ; graphics.c:2103      LDI R1,0
.org 0x56BA
    STXI [RP3+2],R0 ; graphics.c:2104      STXI [RP3+2],R0
.org 0x56BD
    JMP 0x55F6 ; graphics.c:2105      JMP L_181
.org 0x56C0
    LDXI R0,[RP3+1] ; graphics.c:2110      LDXI R0,[RP3+1]
.org 0x56C3
    LDI R1,0x00 ; graphics.c:2111      LDI R1,0
.org 0x56C6
    MOV16 RP2,RP0 ; graphics.c:2112      MOV16 RP2,RP0
.org 0x56C8
    INC16 RP0 ; graphics.c:2113      INC16 RP0
.org 0x56CA
    LDI R1,0x00 ; graphics.c:2114      LDI R1,0
.org 0x56CD
    STXI [RP3+1],R0 ; graphics.c:2115      STXI [RP3+1],R0
.org 0x56D0
    MOV16 RP0,RP2 ; graphics.c:2116      MOV16 RP0,RP2
.org 0x56D2
    JMP 0x556E ; graphics.c:2117      JMP L_176
.org 0x56D5
    LDXI R0,[RP3+0] ; graphics.c:2122      LDXI R0,[RP3+0]
.org 0x56D8
    LDI R1,0x00 ; graphics.c:2123      LDI R1,0
.org 0x56DB
    MOV16 RP2,RP0 ; graphics.c:2124      MOV16 RP2,RP0
.org 0x56DD
    INC16 RP0 ; graphics.c:2125      INC16 RP0
.org 0x56DF
    LDI R1,0x00 ; graphics.c:2126      LDI R1,0
.org 0x56E2
    STXI [RP3+0],R0 ; graphics.c:2127      STXI [RP3+0],R0
.org 0x56E5
    MOV16 RP0,RP2 ; graphics.c:2128      MOV16 RP0,RP2
.org 0x56E7
    JMP 0x5532 ; graphics.c:2129      JMP L_169
.org 0x56EA
    LDI16 RP0,0x0000 ; graphics.c:2133      LDI16 RP0,0
.org 0x56EE
    LDI16 RP1,0x000C ; graphics.c:2135      LDI16 RP1,12
.org 0x56F2
    ADD16 RP3,RP1 ; graphics.c:2136      ADD16 RP3,RP1
.org 0x56F4
    RET ; graphics.c:2137      RET
.org 0x56F5
    LDI16 RP1,0x000A ; graphics.c:2141      LDI16 RP1,10
.org 0x56F9
    SUB16 RP3,RP1 ; graphics.c:2142      SUB16 RP3,RP1
.org 0x56FB
    LDI16 RP1,0xA000 ; graphics.c:2143      LDI16 RP1,0xA000
.org 0x56FF
    CMP16 RP3,RP1 ; graphics.c:2144      CMP16 RP3,RP1
.org 0x5701
    BHS +3 ; graphics.c:2145      BHS +3
.org 0x5703
    JMP 0x5C9D ; graphics.c:2146      JMP __frame_fault
.org 0x5706
    LDS16 RP0,[SP+6] ; graphics.c:2147      LDS16 RP0,[SP+6]
.org 0x5709
    STXI16 [RP3+0],RP0 ; graphics.c:2148      STXI16 [RP3+0],RP0
.org 0x570C
    LDS16 RP0,[SP+4] ; graphics.c:2149      LDS16 RP0,[SP+4]
.org 0x570F
    STXI16 [RP3+2],RP0 ; graphics.c:2150      STXI16 [RP3+2],RP0
.org 0x5712
    LDS16 RP0,[SP+2] ; graphics.c:2151      LDS16 RP0,[SP+2]
.org 0x5715
    STXI [RP3+4],R0 ; graphics.c:2152      STXI [RP3+4],R0
.org 0x5718
    LDXI R0,[RP3+4] ; graphics.c:2156      LDXI R0,[RP3+4]
.org 0x571B
    LDI R1,0x00 ; graphics.c:2157      LDI R1,0
.org 0x571E
    OR R0,R1 ; graphics.c:2158      OR R0,R1
.org 0x5720
    BEQ +77 ; graphics.c:2159      BEQ L_199
.org 0x5722
    LDXI R0,[RP3+4] ; graphics.c:2161      LDXI R0,[RP3+4]
.org 0x5725
    LDI R1,0x00 ; graphics.c:2162      LDI R1,0
.org 0x5728
    MOV16 RP2,RP0 ; graphics.c:2163      MOV16 RP2,RP0
.org 0x572A
    DEC16 RP0 ; graphics.c:2164      DEC16 RP0
.org 0x572C
    LDI R1,0x00 ; graphics.c:2165      LDI R1,0
.org 0x572F
    STXI [RP3+4],R0 ; graphics.c:2166      STXI [RP3+4],R0
.org 0x5732
    MOV16 RP0,RP2 ; graphics.c:2167      MOV16 RP0,RP2
.org 0x5734
    LDXI16 RP0,[RP3+0] ; graphics.c:2168      LDXI16 RP0,[RP3+0]
.org 0x5737
    LDXI R2,[RP3+4] ; graphics.c:2169      LDXI R2,[RP3+4]
.org 0x573A
    LDI R3,0x00 ; graphics.c:2170      LDI R3,0
.org 0x573D
    ADD16 RP0,RP1 ; graphics.c:2171      ADD16 RP0,RP1
.org 0x573F
    PUSH16 RP0 ; graphics.c:2172      PUSH16 RP0
.org 0x5741
    LDI16 RP0,0x0030 ; graphics.c:2173      LDI16 RP0,0x0030
.org 0x5745
    PUSH16 RP0 ; graphics.c:2174      PUSH16 RP0
.org 0x5747
    LDXI16 RP0,[RP3+2] ; graphics.c:2175      LDXI16 RP0,[RP3+2]
.org 0x574A
    LDI16 RP1,0x000A ; graphics.c:2176      LDI16 RP1,0x000A
.org 0x574E
    CALL 0x5CDA ; graphics.c:2177      CALL __udiv
.org 0x5751
    MOV16 RP0,RP2 ; graphics.c:2178      MOV16 RP0,RP2
.org 0x5753
    MOV16 RP1,RP0 ; graphics.c:2179      MOV16 RP1,RP0
.org 0x5755
    POP16 RP0 ; graphics.c:2180      POP16 RP0
.org 0x5757
    ADD16 RP0,RP1 ; graphics.c:2181      ADD16 RP0,RP1
.org 0x5759
    LDI R1,0x00 ; graphics.c:2182      LDI R1,0
.org 0x575C
    POP16 RP1 ; graphics.c:2183      POP16 RP1
.org 0x575E
    STX [RP1],R0 ; graphics.c:2184      STX [RP1],R0
.org 0x5760
    LDXI16 RP0,[RP3+2] ; graphics.c:2185      LDXI16 RP0,[RP3+2]
.org 0x5763
    LDI16 RP1,0x000A ; graphics.c:2186      LDI16 RP1,0x000A
.org 0x5767
    CALL 0x5CDA ; graphics.c:2187      CALL __udiv
.org 0x576A
    STXI16 [RP3+2],RP0 ; graphics.c:2188      STXI16 [RP3+2],RP0
.org 0x576D
    JR -87 ; graphics.c:2191      JR L_197
.org 0x576F
    LDI16 RP0,0x0000 ; graphics.c:2195      LDI16 RP0,0
.org 0x5773
    LDI16 RP1,0x000A ; graphics.c:2197      LDI16 RP1,10
.org 0x5777
    ADD16 RP3,RP1 ; graphics.c:2198      ADD16 RP3,RP1
.org 0x5779
    RET ; graphics.c:2199      RET
.org 0x577A
    LDI16 RP1,0x0015 ; graphics.c:2203      LDI16 RP1,21
.org 0x577E
    SUB16 RP3,RP1 ; graphics.c:2204      SUB16 RP3,RP1
.org 0x5780
    LDI16 RP1,0xA000 ; graphics.c:2205      LDI16 RP1,0xA000
.org 0x5784
    CMP16 RP3,RP1 ; graphics.c:2206      CMP16 RP3,RP1
.org 0x5786
    BHS +3 ; graphics.c:2207      BHS +3
.org 0x5788
    JMP 0x5C9D ; graphics.c:2208      JMP __frame_fault
.org 0x578B
    LD R0,[0x8028] ; graphics.c:2216      LD R0,[c_626F73735F6870]
.org 0x578F
    LDI R1,0x00 ; graphics.c:2217      LDI R1,0
.org 0x5792
    OR R0,R1 ; graphics.c:2218      OR R0,R1
.org 0x5794
    BNE +3 ; graphics.c:2219      BNE +3
.org 0x5796
    JMP 0x592B ; graphics.c:2220      JMP L_209
.org 0x5799
    LD R0,[0x828A] ; graphics.c:2222      LD R0,[g_lastboss_302]
.org 0x579D
    LDI R1,0x00 ; graphics.c:2223      LDI R1,0
.org 0x57A0
    LD R2,[0x8028] ; graphics.c:2224      LD R2,[c_626F73735F6870]
.org 0x57A4
    LDI R3,0x00 ; graphics.c:2225      LDI R3,0
.org 0x57A7
    CMP16 RP0,RP1 ; graphics.c:2226      CMP16 RP0,RP1
.org 0x57A9
    BNE +3 ; graphics.c:2227      BNE +3
.org 0x57AB
    JMP 0x5924 ; graphics.c:2228      JMP L_212
.org 0x57AE
    LD R0,[0x8028] ; graphics.c:2229      LD R0,[c_626F73735F6870]
.org 0x57B2
    LDI R1,0x00 ; graphics.c:2230      LDI R1,0
.org 0x57B5
    LDI R1,0x00 ; graphics.c:2231      LDI R1,0
.org 0x57B8
    ST [0x828A],R0 ; graphics.c:2232      ST [g_lastboss_302+0],R0
.org 0x57BC
    LDI16 RP0,0x005A ; graphics.c:2233      LDI16 RP0,0x005A
.org 0x57C0
    PUSH16 RP0 ; graphics.c:2234      PUSH16 RP0
.org 0x57C2
    LDI16 RP0,0x0004 ; graphics.c:2235      LDI16 RP0,0x0004
.org 0x57C6
    PUSH16 RP0 ; graphics.c:2236      PUSH16 RP0
.org 0x57C8
    LD R0,[0x802C] ; graphics.c:2237      LD R0,[c_626F73735F6B696E64]
.org 0x57CC
    LDI R1,0x00 ; graphics.c:2238      LDI R1,0
.org 0x57CF
    OR R0,R1 ; graphics.c:2239      OR R0,R1
.org 0x57D1
    BNE +6 ; graphics.c:2240      BNE L_215
.org 0x57D3
    LDI16 RP0,0x5D16 ; graphics.c:2242      LDI16 RP0,str_0
.org 0x57D7
    JR +67 ; graphics.c:2243      JR L_216
.org 0x57D9
    LD R0,[0x802C] ; graphics.c:2245      LD R0,[c_626F73735F6B696E64]
.org 0x57DD
    LDI R1,0x00 ; graphics.c:2246      LDI R1,0
.org 0x57E0
    LDI16 RP1,0x0001 ; graphics.c:2247      LDI16 RP1,0x0001
.org 0x57E4
    CMP16 RP0,RP1 ; graphics.c:2248      CMP16 RP0,RP1
.org 0x57E6
    BNE +6 ; graphics.c:2249      BNE L_217
.org 0x57E8
    LDI16 RP0,0x5D26 ; graphics.c:2251      LDI16 RP0,str_1
.org 0x57EC
    JR +46 ; graphics.c:2252      JR L_218
.org 0x57EE
    LD R0,[0x802C] ; graphics.c:2254      LD R0,[c_626F73735F6B696E64]
.org 0x57F2
    LDI R1,0x00 ; graphics.c:2255      LDI R1,0
.org 0x57F5
    LDI16 RP1,0x0002 ; graphics.c:2256      LDI16 RP1,0x0002
.org 0x57F9
    CMP16 RP0,RP1 ; graphics.c:2257      CMP16 RP0,RP1
.org 0x57FB
    BNE +6 ; graphics.c:2258      BNE L_219
.org 0x57FD
    LDI16 RP0,0x5D36 ; graphics.c:2260      LDI16 RP0,str_2
.org 0x5801
    JR +25 ; graphics.c:2261      JR L_220
.org 0x5803
    LD R0,[0x802C] ; graphics.c:2263      LD R0,[c_626F73735F6B696E64]
.org 0x5807
    LDI R1,0x00 ; graphics.c:2264      LDI R1,0
.org 0x580A
    LDI16 RP1,0x0003 ; graphics.c:2265      LDI16 RP1,0x0003
.org 0x580E
    CMP16 RP0,RP1 ; graphics.c:2266      CMP16 RP0,RP1
.org 0x5810
    BNE +6 ; graphics.c:2267      BNE L_221
.org 0x5812
    LDI16 RP0,0x5D46 ; graphics.c:2269      LDI16 RP0,str_3
.org 0x5816
    JR +4 ; graphics.c:2270      JR L_222
.org 0x5818
    LDI16 RP0,0x5D56 ; graphics.c:2272      LDI16 RP0,str_4
.org 0x581C
    PUSH16 RP0 ; graphics.c:2277      PUSH16 RP0
.org 0x581E
    CALL 0x52D1 ; graphics.c:2278      CALL c_6269746D61705F74657874
.org 0x5821
    ADJSP +6 ; graphics.c:2279      ADJSP +6
.org 0x5823
    LDI16 RP0,0x000C ; graphics.c:2280      LDI16 RP0,0x000C
.org 0x5827
    LDI R1,0x00 ; graphics.c:2281      LDI R1,0
.org 0x582A
    STXI [RP3+18],R0 ; graphics.c:2282      STXI [RP3+18],R0
.org 0x582D
    LDXI R0,[RP3+18] ; graphics.c:2284      LDXI R0,[RP3+18]
.org 0x5830
    LDI R1,0x00 ; graphics.c:2285      LDI R1,0
.org 0x5833
    LDI16 RP1,0x000E ; graphics.c:2286      LDI16 RP1,0x000E
.org 0x5837
    CMP16 RP0,RP1 ; graphics.c:2287      CMP16 RP0,RP1
.org 0x5839
    BLT +3 ; graphics.c:2288      BLT +3
.org 0x583B
    JMP 0x5924 ; graphics.c:2289      JMP L_226
.org 0x583E
    LDXI R0,[RP3+18] ; graphics.c:2290      LDXI R0,[RP3+18]
.org 0x5841
    LDI R1,0x00 ; graphics.c:2291      LDI R1,0
.org 0x5844
    LDI16 RP1,0x00A0 ; graphics.c:2292      LDI16 RP1,0x00A0
.org 0x5848
    CALL 0x5CA0 ; graphics.c:2293      CALL __mul
.org 0x584B
    LDI16 RP1,0x002D ; graphics.c:2294      LDI16 RP1,0x002D
.org 0x584F
    ADD16 RP0,RP1 ; graphics.c:2295      ADD16 RP0,RP1
.org 0x5851
    STXI16 [RP3+19],RP0 ; graphics.c:2296      STXI16 [RP3+19],RP0
.org 0x5854
    LDI16 RP0,0xF104 ; graphics.c:2297      LDI16 RP0,0xF104
.org 0x5858
    PUSH16 RP0 ; graphics.c:2298      PUSH16 RP0
.org 0x585A
    LDXI16 RP0,[RP3+19] ; graphics.c:2299      LDXI16 RP0,[RP3+19]
.org 0x585D
    LDI R1,0x00 ; graphics.c:2300      LDI R1,0
.org 0x5860
    LDI R1,0x00 ; graphics.c:2301      LDI R1,0
.org 0x5863
    POP16 RP1 ; graphics.c:2302      POP16 RP1
.org 0x5865
    STX [RP1],R0 ; graphics.c:2303      STX [RP1],R0
.org 0x5867
    LDI16 RP0,0xF105 ; graphics.c:2304      LDI16 RP0,0xF105
.org 0x586B
    PUSH16 RP0 ; graphics.c:2305      PUSH16 RP0
.org 0x586D
    LDXI16 RP0,[RP3+19] ; graphics.c:2306      LDXI16 RP0,[RP3+19]
.org 0x5870
    MOV R0,R1 ; graphics.c:2307      MOV R0,R1
.org 0x5872
    LDI R1,0x00 ; graphics.c:2308      LDI R1,0
.org 0x5875
    LDI R1,0x00 ; graphics.c:2309      LDI R1,0
.org 0x5878
    LDI R1,0x00 ; graphics.c:2310      LDI R1,0
.org 0x587B
    POP16 RP1 ; graphics.c:2311      POP16 RP1
.org 0x587D
    STX [RP1],R0 ; graphics.c:2312      STX [RP1],R0
.org 0x587F
    LDI16 RP0,0xF107 ; graphics.c:2313      LDI16 RP0,0xF107
.org 0x5883
    PUSH16 RP0 ; graphics.c:2314      PUSH16 RP0
.org 0x5885
    LDI16 RP0,0x0001 ; graphics.c:2315      LDI16 RP0,0x0001
.org 0x5889
    LDI R1,0x00 ; graphics.c:2316      LDI R1,0
.org 0x588C
    POP16 RP1 ; graphics.c:2317      POP16 RP1
.org 0x588E
    STX [RP1],R0 ; graphics.c:2318      STX [RP1],R0
.org 0x5890
    LDI16 RP0,0x0000 ; graphics.c:2319      LDI16 RP0,0x0000
.org 0x5894
    LDI R1,0x00 ; graphics.c:2320      LDI R1,0
.org 0x5897
    STXI [RP3+17],R0 ; graphics.c:2321      STXI [RP3+17],R0
.org 0x589A
    LDXI R0,[RP3+17] ; graphics.c:2323      LDXI R0,[RP3+17]
.org 0x589D
    LDI R1,0x00 ; graphics.c:2324      LDI R1,0
.org 0x58A0
    LDI16 RP1,0x001E ; graphics.c:2325      LDI16 RP1,0x001E
.org 0x58A4
    CMP16 RP0,RP1 ; graphics.c:2326      CMP16 RP0,RP1
.org 0x58A6
    BGE +103 ; graphics.c:2327      BGE L_231
.org 0x58A8
    LDI16 RP0,0xF106 ; graphics.c:2329      LDI16 RP0,0xF106
.org 0x58AC
    PUSH16 RP0 ; graphics.c:2330      PUSH16 RP0
.org 0x58AE
    LDXI R0,[RP3+17] ; graphics.c:2331      LDXI R0,[RP3+17]
.org 0x58B1
    LDI R1,0x00 ; graphics.c:2332      LDI R1,0
.org 0x58B4
    LDI16 RP1,0x0030 ; graphics.c:2333      LDI16 RP1,0x0030
.org 0x58B8
    CALL 0x5CA0 ; graphics.c:2334      CALL __mul
.org 0x58BB
    PUSH16 RP0 ; graphics.c:2335      PUSH16 RP0
.org 0x58BD
    LD R0,[0x8028] ; graphics.c:2336      LD R0,[c_626F73735F6870]
.org 0x58C1
    LDI R1,0x00 ; graphics.c:2337      LDI R1,0
.org 0x58C4
    LDI16 RP1,0x001E ; graphics.c:2338      LDI16 RP1,0x001E
.org 0x58C8
    CALL 0x5CA0 ; graphics.c:2339      CALL __mul
.org 0x58CB
    MOV16 RP1,RP0 ; graphics.c:2340      MOV16 RP1,RP0
.org 0x58CD
    POP16 RP0 ; graphics.c:2341      POP16 RP0
.org 0x58CF
    CMP16 RP0,RP1 ; graphics.c:2342      CMP16 RP0,RP1
.org 0x58D1
    BHS +29 ; graphics.c:2343      BHS L_232
.org 0x58D3
    LD R0,[0x802C] ; graphics.c:2345      LD R0,[c_626F73735F6B696E64]
.org 0x58D7
    LDI R1,0x00 ; graphics.c:2346      LDI R1,0
.org 0x58DA
    ANDI R0,0x01 ; graphics.c:2347      ANDI R0,1
.org 0x58DD
    LDI R1,0x00 ; graphics.c:2348      LDI R1,0
.org 0x58E0
    OR R0,R1 ; graphics.c:2349      OR R0,R1
.org 0x58E2
    BEQ +6 ; graphics.c:2350      BEQ L_234
.org 0x58E4
    LDI16 RP0,0x0044 ; graphics.c:2352      LDI16 RP0,0x0044
.org 0x58E8
    JR +4 ; graphics.c:2353      JR L_235
.org 0x58EA
    LDI16 RP0,0x0099 ; graphics.c:2355      LDI16 RP0,0x0099
.org 0x58EE
    JR +4 ; graphics.c:2357      JR L_233
.org 0x58F0
    LDI16 RP0,0x0000 ; graphics.c:2359      LDI16 RP0,0x0000
.org 0x58F4
    LDI R1,0x00 ; graphics.c:2361      LDI R1,0
.org 0x58F7
    POP16 RP1 ; graphics.c:2362      POP16 RP1
.org 0x58F9
    STX [RP1],R0 ; graphics.c:2363      STX [RP1],R0
.org 0x58FB
    LDXI R0,[RP3+17] ; graphics.c:2365      LDXI R0,[RP3+17]
.org 0x58FE
    LDI R1,0x00 ; graphics.c:2366      LDI R1,0
.org 0x5901
    MOV16 RP2,RP0 ; graphics.c:2367      MOV16 RP2,RP0
.org 0x5903
    INC16 RP0 ; graphics.c:2368      INC16 RP0
.org 0x5905
    LDI R1,0x00 ; graphics.c:2369      LDI R1,0
.org 0x5908
    STXI [RP3+17],R0 ; graphics.c:2370      STXI [RP3+17],R0
.org 0x590B
    MOV16 RP0,RP2 ; graphics.c:2371      MOV16 RP0,RP2
.org 0x590D
    JR -117 ; graphics.c:2372      JR L_229
.org 0x590F
    LDXI R0,[RP3+18] ; graphics.c:2377      LDXI R0,[RP3+18]
.org 0x5912
    LDI R1,0x00 ; graphics.c:2378      LDI R1,0
.org 0x5915
    MOV16 RP2,RP0 ; graphics.c:2379      MOV16 RP2,RP0
.org 0x5917
    INC16 RP0 ; graphics.c:2380      INC16 RP0
.org 0x5919
    LDI R1,0x00 ; graphics.c:2381      LDI R1,0
.org 0x591C
    STXI [RP3+18],R0 ; graphics.c:2382      STXI [RP3+18],R0
.org 0x591F
    MOV16 RP0,RP2 ; graphics.c:2383      MOV16 RP0,RP2
.org 0x5921
    JMP 0x582D ; graphics.c:2384      JMP L_224
.org 0x5924
    LDI16 RP0,0x0000 ; graphics.c:2390      LDI16 RP0,0
.org 0x5928
    JMP 0x5C96 ; graphics.c:2391      JMP L_201
.org 0x592B
    LD R0,[0x828A] ; graphics.c:2395      LD R0,[g_lastboss_302]
.org 0x592F
    LDI R1,0x00 ; graphics.c:2396      LDI R1,0
.org 0x5932
    OR R0,R1 ; graphics.c:2397      OR R0,R1
.org 0x5934
    BEQ +44 ; graphics.c:2398      BEQ L_236
.org 0x5936
    LDI16 RP0,0x0000 ; graphics.c:2400      LDI16 RP0,0x0000
.org 0x593A
    LDI R1,0x00 ; graphics.c:2401      LDI R1,0
.org 0x593D
    ST [0x828A],R0 ; graphics.c:2402      ST [g_lastboss_302+0],R0
.org 0x5941
    LDI16 RP0,0x00FF ; graphics.c:2403      LDI16 RP0,0x00FF
.org 0x5945
    LDI R1,0x00 ; graphics.c:2404      LDI R1,0
.org 0x5948
    ST [0x8287],R0 ; graphics.c:2405      ST [g_lastcombo_299+0],R0
.org 0x594C
    LDI16 RP0,0x00FF ; graphics.c:2406      LDI16 RP0,0x00FF
.org 0x5950
    LDI R1,0x00 ; graphics.c:2407      LDI R1,0
.org 0x5953
    ST [0x8288],R0 ; graphics.c:2408      ST [g_lastmeter_300+0],R0
.org 0x5957
    LDI16 RP0,0x00FF ; graphics.c:2409      LDI16 RP0,0x00FF
.org 0x595B
    LDI R1,0x00 ; graphics.c:2410      LDI R1,0
.org 0x595E
    ST [0x8289],R0 ; graphics.c:2411      ST [g_lastbonus_301+0],R0
.org 0x5962
    LD R0,[0x8157] ; graphics.c:2415      LD R0,[c_636F6D626F5F74696D65]
.org 0x5966
    LDI R1,0x00 ; graphics.c:2416      LDI R1,0
.org 0x5969
    LDI16 RP1,0x0009 ; graphics.c:2417      LDI16 RP1,0x0009
.org 0x596D
    ADD16 RP0,RP1 ; graphics.c:2418      ADD16 RP0,RP1
.org 0x596F
    LDI16 RP1,0x000A ; graphics.c:2419      LDI16 RP1,0x000A
.org 0x5973
    CALL 0x5CB9 ; graphics.c:2420      CALL __sdiv
.org 0x5976
    LDI R1,0x00 ; graphics.c:2421      LDI R1,0
.org 0x5979
    STXI [RP3+16],R0 ; graphics.c:2422      STXI [RP3+16],R0
.org 0x597C
    LD R0,[0x8287] ; graphics.c:2424      LD R0,[g_lastcombo_299]
.org 0x5980
    LDI R1,0x00 ; graphics.c:2425      LDI R1,0
.org 0x5983
    LD R2,[0x8156] ; graphics.c:2426      LD R2,[c_636F6D626F]
.org 0x5987
    LDI R3,0x00 ; graphics.c:2427      LDI R3,0
.org 0x598A
    CMP16 RP0,RP1 ; graphics.c:2428      CMP16 RP0,RP1
.org 0x598C
    BNE +38 ; graphics.c:2429      BNE L_241
.org 0x598E
    LD R0,[0x8289] ; graphics.c:2431      LD R0,[g_lastbonus_301]
.org 0x5992
    LDI R1,0x00 ; graphics.c:2432      LDI R1,0
.org 0x5995
    LD R2,[0x8159] ; graphics.c:2433      LD R2,[c_626F6E75735F74696D65]
.org 0x5999
    LDI R3,0x00 ; graphics.c:2434      LDI R3,0
.org 0x599C
    CMP16 RP0,RP1 ; graphics.c:2435      CMP16 RP0,RP1
.org 0x599E
    LDI16 RP0,0x0001 ; graphics.c:2436      LDI16 RP0,1
.org 0x59A2
    BNE +4 ; graphics.c:2437      BNE +4
.org 0x59A4
    LDI16 RP0,0x0000 ; graphics.c:2438      LDI16 RP0,0
.org 0x59A8
    OR R0,R1 ; graphics.c:2439      OR R0,R1
.org 0x59AA
    LDI16 RP0,0x0000 ; graphics.c:2440      LDI16 RP0,0
.org 0x59AE
    BEQ +2 ; graphics.c:2441      BEQ +2
.org 0x59B0
    INC16 RP0 ; graphics.c:2442      INC16 RP0
.org 0x59B2
    JR +4 ; graphics.c:2443      JR L_242
.org 0x59B4
    LDI16 RP0,0x0001 ; graphics.c:2445      LDI16 RP0,1
.org 0x59B8
    OR R0,R1 ; graphics.c:2447      OR R0,R1
.org 0x59BA
    BNE +3 ; graphics.c:2448      BNE +3
.org 0x59BC
    JMP 0x5B8F ; graphics.c:2449      JMP L_239
.org 0x59BF
    LD R0,[0x8159] ; graphics.c:2451      LD R0,[c_626F6E75735F74696D65]
.org 0x59C3
    LDI R1,0x00 ; graphics.c:2452      LDI R1,0
.org 0x59C6
    OR R0,R1 ; graphics.c:2453      OR R0,R1
.org 0x59C8
    BEQ +26 ; graphics.c:2454      BEQ L_244
.org 0x59CA
    LDI16 RP0,0x005A ; graphics.c:2456      LDI16 RP0,0x005A
.org 0x59CE
    PUSH16 RP0 ; graphics.c:2457      PUSH16 RP0
.org 0x59D0
    LDI16 RP0,0x0004 ; graphics.c:2458      LDI16 RP0,0x0004
.org 0x59D4
    PUSH16 RP0 ; graphics.c:2459      PUSH16 RP0
.org 0x59D6
    LDI16 RP0,0x5D67 ; graphics.c:2460      LDI16 RP0,str_5
.org 0x59DA
    PUSH16 RP0 ; graphics.c:2461      PUSH16 RP0
.org 0x59DC
    CALL 0x52D1 ; graphics.c:2462      CALL c_6269746D61705F74657874
.org 0x59DF
    ADJSP +6 ; graphics.c:2463      ADJSP +6
.org 0x59E1
    JMP 0x5B73 ; graphics.c:2464      JMP L_245
.org 0x59E4
    LD R0,[0x8156] ; graphics.c:2467      LD R0,[c_636F6D626F]
.org 0x59E8
    LDI R1,0x00 ; graphics.c:2468      LDI R1,0
.org 0x59EB
    OR R0,R1 ; graphics.c:2469      OR R0,R1
.org 0x59ED
    BNE +3 ; graphics.c:2470      BNE +3
.org 0x59EF
    JMP 0x5B5C ; graphics.c:2471      JMP L_246
.org 0x59F2
    MOV16 RP0,RP3 ; graphics.c:2472      MOV16 RP0,RP3
.org 0x59F4
    PUSH16 RP0 ; graphics.c:2473      PUSH16 RP0
.org 0x59F6
    LDI16 RP0,0x0043 ; graphics.c:2474      LDI16 RP0,0x0043
.org 0x59FA
    LDI R1,0x00 ; graphics.c:2475      LDI R1,0
.org 0x59FD
    POP16 RP1 ; graphics.c:2476      POP16 RP1
.org 0x59FF
    STX [RP1],R0 ; graphics.c:2477      STX [RP1],R0
.org 0x5A01
    MOV16 RP0,RP3 ; graphics.c:2478      MOV16 RP0,RP3
.org 0x5A03
    INC16 RP0 ; graphics.c:2479      INC16 RP0
.org 0x5A05
    PUSH16 RP0 ; graphics.c:2480      PUSH16 RP0
.org 0x5A07
    LDI16 RP0,0x004F ; graphics.c:2481      LDI16 RP0,0x004F
.org 0x5A0B
    LDI R1,0x00 ; graphics.c:2482      LDI R1,0
.org 0x5A0E
    POP16 RP1 ; graphics.c:2483      POP16 RP1
.org 0x5A10
    STX [RP1],R0 ; graphics.c:2484      STX [RP1],R0
.org 0x5A12
    MOV16 RP0,RP3 ; graphics.c:2485      MOV16 RP0,RP3
.org 0x5A14
    INC16 RP0 ; graphics.c:2486      INC16 RP0
.org 0x5A16
    INC16 RP0 ; graphics.c:2487      INC16 RP0
.org 0x5A18
    PUSH16 RP0 ; graphics.c:2488      PUSH16 RP0
.org 0x5A1A
    LDI16 RP0,0x004D ; graphics.c:2489      LDI16 RP0,0x004D
.org 0x5A1E
    LDI R1,0x00 ; graphics.c:2490      LDI R1,0
.org 0x5A21
    POP16 RP1 ; graphics.c:2491      POP16 RP1
.org 0x5A23
    STX [RP1],R0 ; graphics.c:2492      STX [RP1],R0
.org 0x5A25
    MOV16 RP0,RP3 ; graphics.c:2493      MOV16 RP0,RP3
.org 0x5A27
    LDI16 RP1,0x0003 ; graphics.c:2494      LDI16 RP1,0x0003
.org 0x5A2B
    ADD16 RP0,RP1 ; graphics.c:2495      ADD16 RP0,RP1
.org 0x5A2D
    PUSH16 RP0 ; graphics.c:2496      PUSH16 RP0
.org 0x5A2F
    LDI16 RP0,0x0042 ; graphics.c:2497      LDI16 RP0,0x0042
.org 0x5A33
    LDI R1,0x00 ; graphics.c:2498      LDI R1,0
.org 0x5A36
    POP16 RP1 ; graphics.c:2499      POP16 RP1
.org 0x5A38
    STX [RP1],R0 ; graphics.c:2500      STX [RP1],R0
.org 0x5A3A
    MOV16 RP0,RP3 ; graphics.c:2501      MOV16 RP0,RP3
.org 0x5A3C
    LDI16 RP1,0x0004 ; graphics.c:2502      LDI16 RP1,0x0004
.org 0x5A40
    ADD16 RP0,RP1 ; graphics.c:2503      ADD16 RP0,RP1
.org 0x5A42
    PUSH16 RP0 ; graphics.c:2504      PUSH16 RP0
.org 0x5A44
    LDI16 RP0,0x004F ; graphics.c:2505      LDI16 RP0,0x004F
.org 0x5A48
    LDI R1,0x00 ; graphics.c:2506      LDI R1,0
.org 0x5A4B
    POP16 RP1 ; graphics.c:2507      POP16 RP1
.org 0x5A4D
    STX [RP1],R0 ; graphics.c:2508      STX [RP1],R0
.org 0x5A4F
    MOV16 RP0,RP3 ; graphics.c:2509      MOV16 RP0,RP3
.org 0x5A51
    LDI16 RP1,0x0005 ; graphics.c:2510      LDI16 RP1,0x0005
.org 0x5A55
    ADD16 RP0,RP1 ; graphics.c:2511      ADD16 RP0,RP1
.org 0x5A57
    PUSH16 RP0 ; graphics.c:2512      PUSH16 RP0
.org 0x5A59
    LDI16 RP0,0x0020 ; graphics.c:2513      LDI16 RP0,0x0020
.org 0x5A5D
    LDI R1,0x00 ; graphics.c:2514      LDI R1,0
.org 0x5A60
    POP16 RP1 ; graphics.c:2515      POP16 RP1
.org 0x5A62
    STX [RP1],R0 ; graphics.c:2516      STX [RP1],R0
.org 0x5A64
    MOV16 RP0,RP3 ; graphics.c:2517      MOV16 RP0,RP3
.org 0x5A66
    LDI16 RP1,0x0006 ; graphics.c:2518      LDI16 RP1,0x0006
.org 0x5A6A
    ADD16 RP0,RP1 ; graphics.c:2519      ADD16 RP0,RP1
.org 0x5A6C
    PUSH16 RP0 ; graphics.c:2520      PUSH16 RP0
.org 0x5A6E
    LD R0,[0x8156] ; graphics.c:2521      LD R0,[c_636F6D626F]
.org 0x5A72
    LDI R1,0x00 ; graphics.c:2522      LDI R1,0
.org 0x5A75
    PUSH16 RP0 ; graphics.c:2523      PUSH16 RP0
.org 0x5A77
    LDI16 RP0,0x0002 ; graphics.c:2524      LDI16 RP0,0x0002
.org 0x5A7B
    LDI R1,0x00 ; graphics.c:2525      LDI R1,0
.org 0x5A7E
    PUSH16 RP0 ; graphics.c:2526      PUSH16 RP0
.org 0x5A80
    CALL 0x56F5 ; graphics.c:2527      CALL c_646563696D616C
.org 0x5A83
    ADJSP +6 ; graphics.c:2528      ADJSP +6
.org 0x5A85
    MOV16 RP0,RP3 ; graphics.c:2529      MOV16 RP0,RP3
.org 0x5A87
    LDI16 RP1,0x0008 ; graphics.c:2530      LDI16 RP1,0x0008
.org 0x5A8B
    ADD16 RP0,RP1 ; graphics.c:2531      ADD16 RP0,RP1
.org 0x5A8D
    PUSH16 RP0 ; graphics.c:2532      PUSH16 RP0
.org 0x5A8F
    LDI16 RP0,0x0020 ; graphics.c:2533      LDI16 RP0,0x0020
.org 0x5A93
    LDI R1,0x00 ; graphics.c:2534      LDI R1,0
.org 0x5A96
    POP16 RP1 ; graphics.c:2535      POP16 RP1
.org 0x5A98
    STX [RP1],R0 ; graphics.c:2536      STX [RP1],R0
.org 0x5A9A
    MOV16 RP0,RP3 ; graphics.c:2537      MOV16 RP0,RP3
.org 0x5A9C
    LDI16 RP1,0x0009 ; graphics.c:2538      LDI16 RP1,0x0009
.org 0x5AA0
    ADD16 RP0,RP1 ; graphics.c:2539      ADD16 RP0,RP1
.org 0x5AA2
    PUSH16 RP0 ; graphics.c:2540      PUSH16 RP0
.org 0x5AA4
    LDI16 RP0,0x0058 ; graphics.c:2541      LDI16 RP0,0x0058
.org 0x5AA8
    LDI R1,0x00 ; graphics.c:2542      LDI R1,0
.org 0x5AAB
    POP16 RP1 ; graphics.c:2543      POP16 RP1
.org 0x5AAD
    STX [RP1],R0 ; graphics.c:2544      STX [RP1],R0
.org 0x5AAF
    MOV16 RP0,RP3 ; graphics.c:2545      MOV16 RP0,RP3
.org 0x5AB1
    LDI16 RP1,0x000A ; graphics.c:2546      LDI16 RP1,0x000A
.org 0x5AB5
    ADD16 RP0,RP1 ; graphics.c:2547      ADD16 RP0,RP1
.org 0x5AB7
    PUSH16 RP0 ; graphics.c:2548      PUSH16 RP0
.org 0x5AB9
    LDI16 RP0,0x0031 ; graphics.c:2549      LDI16 RP0,0x0031
.org 0x5ABD
    PUSH16 RP0 ; graphics.c:2550      PUSH16 RP0
.org 0x5ABF
    LD R0,[0x8156] ; graphics.c:2551      LD R0,[c_636F6D626F]
.org 0x5AC3
    LDI R1,0x00 ; graphics.c:2552      LDI R1,0
.org 0x5AC6
    DEC16 RP0 ; graphics.c:2553      DEC16 RP0
.org 0x5AC8
    LDI16 RP1,0x0003 ; graphics.c:2554      LDI16 RP1,0x0003
.org 0x5ACC
    CALL 0x5CB9 ; graphics.c:2555      CALL __sdiv
.org 0x5ACF
    MOV16 RP1,RP0 ; graphics.c:2556      MOV16 RP1,RP0
.org 0x5AD1
    POP16 RP0 ; graphics.c:2557      POP16 RP0
.org 0x5AD3
    ADD16 RP0,RP1 ; graphics.c:2558      ADD16 RP0,RP1
.org 0x5AD5
    LDI R1,0x00 ; graphics.c:2559      LDI R1,0
.org 0x5AD8
    POP16 RP1 ; graphics.c:2560      POP16 RP1
.org 0x5ADA
    STX [RP1],R0 ; graphics.c:2561      STX [RP1],R0
.org 0x5ADC
    MOV16 RP0,RP3 ; graphics.c:2562      MOV16 RP0,RP3
.org 0x5ADE
    LDI16 RP1,0x000B ; graphics.c:2563      LDI16 RP1,0x000B
.org 0x5AE2
    ADD16 RP0,RP1 ; graphics.c:2564      ADD16 RP0,RP1
.org 0x5AE4
    PUSH16 RP0 ; graphics.c:2565      PUSH16 RP0
.org 0x5AE6
    LDI16 RP0,0x0020 ; graphics.c:2566      LDI16 RP0,0x0020
.org 0x5AEA
    LDI R1,0x00 ; graphics.c:2567      LDI R1,0
.org 0x5AED
    POP16 RP1 ; graphics.c:2568      POP16 RP1
.org 0x5AEF
    STX [RP1],R0 ; graphics.c:2569      STX [RP1],R0
.org 0x5AF1
    MOV16 RP0,RP3 ; graphics.c:2570      MOV16 RP0,RP3
.org 0x5AF3
    LDI16 RP1,0x000C ; graphics.c:2571      LDI16 RP1,0x000C
.org 0x5AF7
    ADD16 RP0,RP1 ; graphics.c:2572      ADD16 RP0,RP1
.org 0x5AF9
    PUSH16 RP0 ; graphics.c:2573      PUSH16 RP0
.org 0x5AFB
    LDI16 RP0,0x0020 ; graphics.c:2574      LDI16 RP0,0x0020
.org 0x5AFF
    LDI R1,0x00 ; graphics.c:2575      LDI R1,0
.org 0x5B02
    POP16 RP1 ; graphics.c:2576      POP16 RP1
.org 0x5B04
    STX [RP1],R0 ; graphics.c:2577      STX [RP1],R0
.org 0x5B06
    MOV16 RP0,RP3 ; graphics.c:2578      MOV16 RP0,RP3
.org 0x5B08
    LDI16 RP1,0x000D ; graphics.c:2579      LDI16 RP1,0x000D
.org 0x5B0C
    ADD16 RP0,RP1 ; graphics.c:2580      ADD16 RP0,RP1
.org 0x5B0E
    PUSH16 RP0 ; graphics.c:2581      PUSH16 RP0
.org 0x5B10
    LDI16 RP0,0x0020 ; graphics.c:2582      LDI16 RP0,0x0020
.org 0x5B14
    LDI R1,0x00 ; graphics.c:2583      LDI R1,0
.org 0x5B17
    POP16 RP1 ; graphics.c:2584      POP16 RP1
.org 0x5B19
    STX [RP1],R0 ; graphics.c:2585      STX [RP1],R0
.org 0x5B1B
    MOV16 RP0,RP3 ; graphics.c:2586      MOV16 RP0,RP3
.org 0x5B1D
    LDI16 RP1,0x000E ; graphics.c:2587      LDI16 RP1,0x000E
.org 0x5B21
    ADD16 RP0,RP1 ; graphics.c:2588      ADD16 RP0,RP1
.org 0x5B23
    PUSH16 RP0 ; graphics.c:2589      PUSH16 RP0
.org 0x5B25
    LDI16 RP0,0x0020 ; graphics.c:2590      LDI16 RP0,0x0020
.org 0x5B29
    LDI R1,0x00 ; graphics.c:2591      LDI R1,0
.org 0x5B2C
    POP16 RP1 ; graphics.c:2592      POP16 RP1
.org 0x5B2E
    STX [RP1],R0 ; graphics.c:2593      STX [RP1],R0
.org 0x5B30
    MOV16 RP0,RP3 ; graphics.c:2594      MOV16 RP0,RP3
.org 0x5B32
    LDI16 RP1,0x000F ; graphics.c:2595      LDI16 RP1,0x000F
.org 0x5B36
    ADD16 RP0,RP1 ; graphics.c:2596      ADD16 RP0,RP1
.org 0x5B38
    PUSH16 RP0 ; graphics.c:2597      PUSH16 RP0
.org 0x5B3A
    LDI16 RP0,0x0000 ; graphics.c:2598      LDI16 RP0,0x0000
.org 0x5B3E
    LDI R1,0x00 ; graphics.c:2599      LDI R1,0
.org 0x5B41
    POP16 RP1 ; graphics.c:2600      POP16 RP1
.org 0x5B43
    STX [RP1],R0 ; graphics.c:2601      STX [RP1],R0
.org 0x5B45
    LDI16 RP0,0x005A ; graphics.c:2602      LDI16 RP0,0x005A
.org 0x5B49
    PUSH16 RP0 ; graphics.c:2603      PUSH16 RP0
.org 0x5B4B
    LDI16 RP0,0x0004 ; graphics.c:2604      LDI16 RP0,0x0004
.org 0x5B4F
    PUSH16 RP0 ; graphics.c:2605      PUSH16 RP0
.org 0x5B51
    MOV16 RP0,RP3 ; graphics.c:2606      MOV16 RP0,RP3
.org 0x5B53
    PUSH16 RP0 ; graphics.c:2607      PUSH16 RP0
.org 0x5B55
    CALL 0x52D1 ; graphics.c:2608      CALL c_6269746D61705F74657874
.org 0x5B58
    ADJSP +6 ; graphics.c:2609      ADJSP +6
.org 0x5B5A
    JR +23 ; graphics.c:2611      JR L_247
.org 0x5B5C
    LDI16 RP0,0x005A ; graphics.c:2614      LDI16 RP0,0x005A
.org 0x5B60
    PUSH16 RP0 ; graphics.c:2615      PUSH16 RP0
.org 0x5B62
    LDI16 RP0,0x0004 ; graphics.c:2616      LDI16 RP0,0x0004
.org 0x5B66
    PUSH16 RP0 ; graphics.c:2617      PUSH16 RP0
.org 0x5B68
    LDI16 RP0,0x5D77 ; graphics.c:2618      LDI16 RP0,str_6
.org 0x5B6C
    PUSH16 RP0 ; graphics.c:2619      PUSH16 RP0
.org 0x5B6E
    CALL 0x52D1 ; graphics.c:2620      CALL c_6269746D61705F74657874
.org 0x5B71
    ADJSP +6 ; graphics.c:2621      ADJSP +6
.org 0x5B73
    LD R0,[0x8156] ; graphics.c:2625      LD R0,[c_636F6D626F]
.org 0x5B77
    LDI R1,0x00 ; graphics.c:2626      LDI R1,0
.org 0x5B7A
    LDI R1,0x00 ; graphics.c:2627      LDI R1,0
.org 0x5B7D
    ST [0x8287],R0 ; graphics.c:2628      ST [g_lastcombo_299+0],R0
.org 0x5B81
    LD R0,[0x8159] ; graphics.c:2629      LD R0,[c_626F6E75735F74696D65]
.org 0x5B85
    LDI R1,0x00 ; graphics.c:2630      LDI R1,0
.org 0x5B88
    LDI R1,0x00 ; graphics.c:2631      LDI R1,0
.org 0x5B8B
    ST [0x8289],R0 ; graphics.c:2632      ST [g_lastbonus_301+0],R0
.org 0x5B8F
    LD R0,[0x8288] ; graphics.c:2636      LD R0,[g_lastmeter_300]
.org 0x5B93
    LDI R1,0x00 ; graphics.c:2637      LDI R1,0
.org 0x5B96
    LDXI R2,[RP3+16] ; graphics.c:2638      LDXI R2,[RP3+16]
.org 0x5B99
    LDI R3,0x00 ; graphics.c:2639      LDI R3,0
.org 0x5B9C
    CMP16 RP0,RP1 ; graphics.c:2640      CMP16 RP0,RP1
.org 0x5B9E
    BNE +3 ; graphics.c:2641      BNE +3
.org 0x5BA0
    JMP 0x5C92 ; graphics.c:2642      JMP L_249
.org 0x5BA3
    LDXI R0,[RP3+16] ; graphics.c:2643      LDXI R0,[RP3+16]
.org 0x5BA6
    LDI R1,0x00 ; graphics.c:2644      LDI R1,0
.org 0x5BA9
    LDI R1,0x00 ; graphics.c:2645      LDI R1,0
.org 0x5BAC
    ST [0x8288],R0 ; graphics.c:2646      ST [g_lastmeter_300+0],R0
.org 0x5BB0
    LDI16 RP0,0x000C ; graphics.c:2647      LDI16 RP0,0x000C
.org 0x5BB4
    LDI R1,0x00 ; graphics.c:2648      LDI R1,0
.org 0x5BB7
    STXI [RP3+18],R0 ; graphics.c:2649      STXI [RP3+18],R0
.org 0x5BBA
    LDXI R0,[RP3+18] ; graphics.c:2651      LDXI R0,[RP3+18]
.org 0x5BBD
    LDI R1,0x00 ; graphics.c:2652      LDI R1,0
.org 0x5BC0
    LDI16 RP1,0x000E ; graphics.c:2653      LDI16 RP1,0x000E
.org 0x5BC4
    CMP16 RP0,RP1 ; graphics.c:2654      CMP16 RP0,RP1
.org 0x5BC6
    BLT +3 ; graphics.c:2655      BLT +3
.org 0x5BC8
    JMP 0x5C92 ; graphics.c:2656      JMP L_255
.org 0x5BCB
    LDXI R0,[RP3+18] ; graphics.c:2657      LDXI R0,[RP3+18]
.org 0x5BCE
    LDI R1,0x00 ; graphics.c:2658      LDI R1,0
.org 0x5BD1
    LDI16 RP1,0x00A0 ; graphics.c:2659      LDI16 RP1,0x00A0
.org 0x5BD5
    CALL 0x5CA0 ; graphics.c:2660      CALL __mul
.org 0x5BD8
    LDI16 RP1,0x002D ; graphics.c:2661      LDI16 RP1,0x002D
.org 0x5BDC
    ADD16 RP0,RP1 ; graphics.c:2662      ADD16 RP0,RP1
.org 0x5BDE
    STXI16 [RP3+19],RP0 ; graphics.c:2663      STXI16 [RP3+19],RP0
.org 0x5BE1
    LDI16 RP0,0xF104 ; graphics.c:2664      LDI16 RP0,0xF104
.org 0x5BE5
    PUSH16 RP0 ; graphics.c:2665      PUSH16 RP0
.org 0x5BE7
    LDXI16 RP0,[RP3+19] ; graphics.c:2666      LDXI16 RP0,[RP3+19]
.org 0x5BEA
    LDI R1,0x00 ; graphics.c:2667      LDI R1,0
.org 0x5BED
    LDI R1,0x00 ; graphics.c:2668      LDI R1,0
.org 0x5BF0
    POP16 RP1 ; graphics.c:2669      POP16 RP1
.org 0x5BF2
    STX [RP1],R0 ; graphics.c:2670      STX [RP1],R0
.org 0x5BF4
    LDI16 RP0,0xF105 ; graphics.c:2671      LDI16 RP0,0xF105
.org 0x5BF8
    PUSH16 RP0 ; graphics.c:2672      PUSH16 RP0
.org 0x5BFA
    LDXI16 RP0,[RP3+19] ; graphics.c:2673      LDXI16 RP0,[RP3+19]
.org 0x5BFD
    MOV R0,R1 ; graphics.c:2674      MOV R0,R1
.org 0x5BFF
    LDI R1,0x00 ; graphics.c:2675      LDI R1,0
.org 0x5C02
    LDI R1,0x00 ; graphics.c:2676      LDI R1,0
.org 0x5C05
    LDI R1,0x00 ; graphics.c:2677      LDI R1,0
.org 0x5C08
    POP16 RP1 ; graphics.c:2678      POP16 RP1
.org 0x5C0A
    STX [RP1],R0 ; graphics.c:2679      STX [RP1],R0
.org 0x5C0C
    LDI16 RP0,0xF107 ; graphics.c:2680      LDI16 RP0,0xF107
.org 0x5C10
    PUSH16 RP0 ; graphics.c:2681      PUSH16 RP0
.org 0x5C12
    LDI16 RP0,0x0001 ; graphics.c:2682      LDI16 RP0,0x0001
.org 0x5C16
    LDI R1,0x00 ; graphics.c:2683      LDI R1,0
.org 0x5C19
    POP16 RP1 ; graphics.c:2684      POP16 RP1
.org 0x5C1B
    STX [RP1],R0 ; graphics.c:2685      STX [RP1],R0
.org 0x5C1D
    LDI16 RP0,0x0000 ; graphics.c:2686      LDI16 RP0,0x0000
.org 0x5C21
    LDI R1,0x00 ; graphics.c:2687      LDI R1,0
.org 0x5C24
    STXI [RP3+17],R0 ; graphics.c:2688      STXI [RP3+17],R0
.org 0x5C27
    LDXI R0,[RP3+17] ; graphics.c:2690      LDXI R0,[RP3+17]
.org 0x5C2A
    LDI R1,0x00 ; graphics.c:2691      LDI R1,0
.org 0x5C2D
    LDI16 RP1,0x001E ; graphics.c:2692      LDI16 RP1,0x001E
.org 0x5C31
    CMP16 RP0,RP1 ; graphics.c:2693      CMP16 RP0,RP1
.org 0x5C33
    BGE +72 ; graphics.c:2694      BGE L_260
.org 0x5C35
    LDI16 RP0,0xF106 ; graphics.c:2696      LDI16 RP0,0xF106
.org 0x5C39
    PUSH16 RP0 ; graphics.c:2697      PUSH16 RP0
.org 0x5C3B
    LDXI R0,[RP3+17] ; graphics.c:2698      LDXI R0,[RP3+17]
.org 0x5C3E
    LDI R1,0x00 ; graphics.c:2699      LDI R1,0
.org 0x5C41
    PUSH16 RP0 ; graphics.c:2700      PUSH16 RP0
.org 0x5C43
    LDXI R0,[RP3+16] ; graphics.c:2701      LDXI R0,[RP3+16]
.org 0x5C46
    LDI R1,0x00 ; graphics.c:2702      LDI R1,0
.org 0x5C49
    LDI16 RP1,0x0003 ; graphics.c:2703      LDI16 RP1,0x0003
.org 0x5C4D
    CALL 0x5CA0 ; graphics.c:2704      CALL __mul
.org 0x5C50
    MOV16 RP1,RP0 ; graphics.c:2705      MOV16 RP1,RP0
.org 0x5C52
    POP16 RP0 ; graphics.c:2706      POP16 RP0
.org 0x5C54
    CMP16 RP0,RP1 ; graphics.c:2707      CMP16 RP0,RP1
.org 0x5C56
    BGE +6 ; graphics.c:2708      BGE L_261
.org 0x5C58
    LDI16 RP0,0x00EE ; graphics.c:2710      LDI16 RP0,0x00EE
.org 0x5C5C
    JR +4 ; graphics.c:2711      JR L_262
.org 0x5C5E
    LDI16 RP0,0x0000 ; graphics.c:2713      LDI16 RP0,0x0000
.org 0x5C62
    LDI R1,0x00 ; graphics.c:2715      LDI R1,0
.org 0x5C65
    POP16 RP1 ; graphics.c:2716      POP16 RP1
.org 0x5C67
    STX [RP1],R0 ; graphics.c:2717      STX [RP1],R0
.org 0x5C69
    LDXI R0,[RP3+17] ; graphics.c:2719      LDXI R0,[RP3+17]
.org 0x5C6C
    LDI R1,0x00 ; graphics.c:2720      LDI R1,0
.org 0x5C6F
    MOV16 RP2,RP0 ; graphics.c:2721      MOV16 RP2,RP0
.org 0x5C71
    INC16 RP0 ; graphics.c:2722      INC16 RP0
.org 0x5C73
    LDI R1,0x00 ; graphics.c:2723      LDI R1,0
.org 0x5C76
    STXI [RP3+17],R0 ; graphics.c:2724      STXI [RP3+17],R0
.org 0x5C79
    MOV16 RP0,RP2 ; graphics.c:2725      MOV16 RP0,RP2
.org 0x5C7B
    JR -86 ; graphics.c:2726      JR L_258
.org 0x5C7D
    LDXI R0,[RP3+18] ; graphics.c:2731      LDXI R0,[RP3+18]
.org 0x5C80
    LDI R1,0x00 ; graphics.c:2732      LDI R1,0
.org 0x5C83
    MOV16 RP2,RP0 ; graphics.c:2733      MOV16 RP2,RP0
.org 0x5C85
    INC16 RP0 ; graphics.c:2734      INC16 RP0
.org 0x5C87
    LDI R1,0x00 ; graphics.c:2735      LDI R1,0
.org 0x5C8A
    STXI [RP3+18],R0 ; graphics.c:2736      STXI [RP3+18],R0
.org 0x5C8D
    MOV16 RP0,RP2 ; graphics.c:2737      MOV16 RP0,RP2
.org 0x5C8F
    JMP 0x5BBA ; graphics.c:2738      JMP L_253
.org 0x5C92
    LDI16 RP0,0x0000 ; graphics.c:2744      LDI16 RP0,0
.org 0x5C96
    LDI16 RP1,0x0015 ; graphics.c:2746      LDI16 RP1,21
.org 0x5C9A
    ADD16 RP3,RP1 ; graphics.c:2747      ADD16 RP3,RP1
.org 0x5C9C
    RET ; graphics.c:2748      RET
.org 0x5C9D
    HALT ; graphics.c:2750      HALT
.org 0x5C9E
    JR -3 ; graphics.c:2751      JR __frame_fault
.org 0x5CA0
    LDI16 RP2,0x0000 ; graphics.c:2754      LDI16 RP2,0
.org 0x5CA4
    SHR R3 ; graphics.c:2756      SHR R3
.org 0x5CA6
    RCR R2 ; graphics.c:2757      RCR R2
.org 0x5CA8
    BCC +2 ; graphics.c:2758      BCC __mul_next
.org 0x5CAA
    ADD16 RP2,RP0 ; graphics.c:2759      ADD16 RP2,RP0
.org 0x5CAC
    ADD16 RP0,RP0 ; graphics.c:2761      ADD16 RP0,RP0
.org 0x5CAE
    TEST R3,R3 ; graphics.c:2762      TEST R3,R3
.org 0x5CB0
    BNE -14 ; graphics.c:2763      BNE __mul_loop
.org 0x5CB2
    TEST R2,R2 ; graphics.c:2764      TEST R2,R2
.org 0x5CB4
    BNE -18 ; graphics.c:2765      BNE __mul_loop
.org 0x5CB6
    MOV16 RP0,RP2 ; graphics.c:2766      MOV16 RP0,RP2
.org 0x5CB8
    RET ; graphics.c:2767      RET
.org 0x5CB9
    PUSH16 RP3 ; graphics.c:2772      PUSH16 RP3
.org 0x5CBB
    LDI R7,0x00 ; graphics.c:2773      LDI R7,0
.org 0x5CBE
    TEST R1,R1 ; graphics.c:2774      TEST R1,R1
.org 0x5CC0
    BPL +9 ; graphics.c:2775      BPL __div_rhs
.org 0x5CC2
    NOT R0 ; graphics.c:2776      NOT R0
.org 0x5CC4
    NOT R1 ; graphics.c:2777      NOT R1
.org 0x5CC6
    INC16 RP0 ; graphics.c:2778      INC16 RP0
.org 0x5CC8
    LDI R7,0x03 ; graphics.c:2779      LDI R7,3
.org 0x5CCB
    TEST R3,R3 ; graphics.c:2781      TEST R3,R3
.org 0x5CCD
    BPL +16 ; graphics.c:2782      BPL __div_run
.org 0x5CCF
    NOT R2 ; graphics.c:2783      NOT R2
.org 0x5CD1
    NOT R3 ; graphics.c:2784      NOT R3
.org 0x5CD3
    INC16 RP1 ; graphics.c:2785      INC16 RP1
.org 0x5CD5
    XORI R7,0x01 ; graphics.c:2786      XORI R7,1
.org 0x5CD8
    JR +5 ; graphics.c:2787      JR __div_run
.org 0x5CDA
    PUSH16 RP3 ; graphics.c:2789      PUSH16 RP3
.org 0x5CDC
    LDI R7,0x00 ; graphics.c:2790      LDI R7,0
.org 0x5CDF
    MOV R6,R2 ; graphics.c:2792      MOV R6,R2
.org 0x5CE1
    OR R6,R3 ; graphics.c:2793      OR R6,R3
.org 0x5CE3
    BEQ +46 ; graphics.c:2794      BEQ __div_zero
.org 0x5CE5
    LDI R6,0x10 ; graphics.c:2795      LDI R6,16
.org 0x5CE8
    LDI16 RP2,0x0000 ; graphics.c:2796      LDI16 RP2,0
.org 0x5CEC
    ADD16 RP0,RP0 ; graphics.c:2798      ADD16 RP0,RP0
.org 0x5CEE
    ADC16 RP2,RP2 ; graphics.c:2799      ADC16 RP2,RP2
.org 0x5CF0
    CMP16 RP2,RP1 ; graphics.c:2800      CMP16 RP2,RP1
.org 0x5CF2
    BLO +4 ; graphics.c:2801      BLO __div_next
.org 0x5CF4
    SUB16 RP2,RP1 ; graphics.c:2802      SUB16 RP2,RP1
.org 0x5CF6
    INC16 RP0 ; graphics.c:2803      INC16 RP0
.org 0x5CF8
    DEC R6 ; graphics.c:2805      DEC R6
.org 0x5CFA
    BNE -16 ; graphics.c:2806      BNE __div_loop
.org 0x5CFC
    SHR R7 ; graphics.c:2807      SHR R7
.org 0x5CFE
    BCC +6 ; graphics.c:2808      BCC __div_sign_r
.org 0x5D00
    NOT R0 ; graphics.c:2809      NOT R0
.org 0x5D02
    NOT R1 ; graphics.c:2810      NOT R1
.org 0x5D04
    INC16 RP0 ; graphics.c:2811      INC16 RP0
.org 0x5D06
    SHR R7 ; graphics.c:2813      SHR R7
.org 0x5D08
    BCC +6 ; graphics.c:2814      BCC __div_done
.org 0x5D0A
    NOT R4 ; graphics.c:2815      NOT R4
.org 0x5D0C
    NOT R5 ; graphics.c:2816      NOT R5
.org 0x5D0E
    INC16 RP2 ; graphics.c:2817      INC16 RP2
.org 0x5D10
    POP16 RP3 ; graphics.c:2819      POP16 RP3
.org 0x5D12
    RET ; graphics.c:2820      RET
.org 0x5D13
    HALT ; graphics.c:2822      HALT
.org 0x5D14
    JR -3 ; graphics.c:2823      JR __div_zero
.org 0x5D16
    .byte 0x4D,0x4F,0x54,0x48,0x45,0x52,0x43,0x4C,0x55,0x43,0x4B,0x45,0x52,0x20,0x20,0x00
.org 0x5D26
    .byte 0x4D,0x41,0x44,0x20,0x48,0x45,0x4E,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x5D36
    .byte 0x51,0x55,0x45,0x45,0x4E,0x20,0x43,0x4C,0x55,0x43,0x4B,0x20,0x20,0x20,0x20,0x00
.org 0x5D46
    .byte 0x45,0x4D,0x50,0x52,0x45,0x53,0x53,0x20,0x48,0x45,0x4E,0x20,0x20,0x20,0x20,0x00
.org 0x5D56
    .byte 0x4F,0x4D,0x45,0x47,0x41,0x20,0x43,0x4C,0x55,0x43,0x4B,0x20,0x20,0x20,0x20,0x20
.org 0x5D66
    .byte 0x00
.org 0x5D67
    .byte 0x50,0x45,0x52,0x46,0x45,0x43,0x54,0x20,0x57,0x41,0x56,0x45,0x20,0x20,0x20,0x00
.org 0x5D77
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x5D87
    .byte 0x45,0x47,0x47,0x20,0x53,0x54,0x4F,0x52,0x4D,0x20,0x49,0x4E,0x43,0x4F,0x4D,0x49
.org 0x5D97
    .byte 0x4E,0x47,0x00
.org 0x5D9A
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x5DAA
    .byte 0x20,0x20,0x00
.org 0x5DAD
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x53,0x54
.org 0x5DBD
    .byte 0x41,0x52,0x54,0x00
.org 0x5DC1
    .byte 0x43,0x4F,0x50,0x59,0x52,0x49,0x47,0x48,0x54,0x20,0x41,0x48,0x4D,0x45,0x44,0x20
.org 0x5DD1
    .byte 0x47,0x41,0x5A,0x41,0x52,0x00
.org 0x5DD7
    .byte 0xC3,0x0C,0xA0,0x86,0x0E,0xB0,0x25,0x0F,0x0B,0x26,0x0F,0x2B,0x77,0x0F,0xA0,0xC6
.org 0x5DE7
    .byte 0x0F,0xB0,0x8B,0x10,0x10,0xD0,0x10,0x20,0x33,0x12,0xA0,0x39,0x12,0xB0,0x9D,0x12
.org 0x5DF7
    .byte 0x0E,0xD8,0x12,0x0B,0xD9,0x12,0xBB,0x79,0x13,0xB0,0xF7,0x15,0xA0,0x2D,0x16,0xA0
.org 0x5E07
    .byte 0x3E,0x17,0x0B,0xEE,0x17,0x0B,0x26,0x18,0x0A,0xD8,0x18,0xB0,0x6E,0x19,0xA0,0xFF
.org 0x5E17
    .byte 0x1A,0xB0,0x6B,0x1B,0x20,0x94,0x1C,0xB0,0xAC,0x1C,0x0B,0x28,0x1E,0x02,0x84,0x1E
.org 0x5E27
    .byte 0xB0,0x1B,0x1F,0x0E,0x2C,0x1F,0x02,0xAB,0x20,0x01,0xB0,0x21,0xB0,0x90,0x22,0xA0
.org 0x5E37
    .byte 0x27,0x24,0x0A,0xAA,0x24,0xA0,0xB2,0x24,0xA0,0xFB,0x26,0x0A,0x18,0x28,0x0B,0x53
.org 0x5E47
    .byte 0x28,0x0A,0xB8,0x28,0xBB,0xB9,0x28,0xB0,0xCC,0x28,0xB0,0xFA,0x28,0x0A,0x58,0x29
.org 0x5E57
    .byte 0x0B,0x3D,0x2A,0xA0,0xB8,0x2B,0x0B,0xE2,0x2B,0xA0,0x52,0x2C,0x0B,0xF7,0x2C,0xA0
.org 0x5E67
    .byte 0x33,0x2D,0x0A,0x08,0x2F,0xB0,0x17,0x2F,0xB0,0x98,0x2F,0x02,0xA7,0x2F,0x0B,0xA8
.org 0x5E77
    .byte 0x2F,0xBB,0xB9,0x2F,0xA0,0xC2,0x2F,0x0B,0x48,0x30,0xB0,0xAA,0x30,0xB0,0x71,0x32
.org 0x5E87
    .byte 0x0A,0xF0,0x32,0x0B,0x04,0x33,0xA0,0x34,0x33,0x0B,0x4F,0x33,0x0A,0xD9,0x33,0x0B
.org 0x5E97
    .byte 0xDC,0x34,0x0E,0x25,0x36,0x20,0xB5,0x36,0xA0,0xDC,0x37,0xA0,0xE0,0x37,0xE0,0x27
.org 0x5EA7
    .byte 0x39,0x0B,0xF5,0x39,0x0B,0xED,0x3B,0xB0,0x05,0x3D,0x0B,0x3E,0x3D,0x20,0x0B,0x3E
.org 0x5EB7
    .byte 0xE0,0xAB,0x3E,0xA0,0x0E,0x3F,0x0A,0xD5,0x40,0x0B,0xC9,0x41,0xB0,0x68,0x42,0x0B
.org 0x5EC7
    .byte 0x69,0x42,0xEB,0x09,0x43,0xB0,0x0C,0x44,0x0B,0x2A,0x44,0xB0,0x3E,0x44,0xA0,0x85
.org 0x5ED7
    .byte 0x45,0x0A,0x7C,0x47,0xB0,0x36,0x48,0xA0,0x1A,0x49,0x0B,0x81,0x4C,0xE0,0xAE,0x4C
.org 0x5EE7
    .byte 0x0B,0xE3,0x4C,0x0B,0x48,0x4D,0xA0,0x83,0x4D,0xBB,0x84,0x4D,0xB0,0xA6,0x4D,0x0A
.org 0x5EF7
    .byte 0xEE,0x4D,0x10,0x23,0x4E,0x0B,0x94,0x50,0x0B,0xD0,0x50,0x0A,0x34,0x51,0xBB,0x35
.org 0x5F07
    .byte 0x51,0xB0,0xD4,0x51,0x0B,0x37,0x53,0xB0,0x40,0x53,0xA0,0x6F,0x53,0xA0,0xB5,0x53
.org 0x5F17
    .byte 0xA0,0x5D,0x54,0xB0,0xE2,0x55,0x01,0x66,0x56,0x10,0x09,0x57,0x0A,0x67,0x5A,0x0B
.org 0x5F27
    .byte 0xA3,0x5A,0x10,0xD4,0x5B,0xB0,0x07,0x5D,0xA0,0x52,0x5F,0x0B,0xF2,0x5F,0xBE,0xF3
.org 0x5F37
    .byte 0x5F,0xB0,0x1F,0x60,0x0B,0x6B,0x60,0x0B,0x92,0x60,0x0B,0x12,0x62,0xB0,0x7C,0x63
.org 0x5F47
    .byte 0x01,0x96,0x65,0x0A,0x51,0x66,0x0B,0xBB,0x67,0x0A,0x83,0x68,0x0A,0x93,0x68,0xB0
.org 0x5F57
    .byte 0x26,0x69,0x20,0x2A,0x69,0x0A,0xF0,0x6A,0xA0,0xE1,0x6C,0x01,0xC9,0x6D,0xA0,0xCE
.org 0x5F67
    .byte 0x6D,0xB0,0x6A,0x6E,0x01,0x1C,0x6F,0xA0,0xDC,0x6F,0xA0,0xCE,0x70,0xA0,0x15,0x71
.org 0x5F77
    .byte 0xA0,0x27,0x73,0xB0,0xC6,0x73,0x0B,0xC7,0x73,0xAB,0x67,0x74,0xB0,0x70,0x74,0xB0
.org 0x5F87
    .byte 0xD8,0x74,0x01,0xDE,0x74,0xB0,0xF3,0x74,0x0B,0xF5,0x74,0x0A,0xFB,0x74,0x02,0x23
.org 0x5F97
    .byte 0x75,0x10,0x1A,0x76,0xB0,0xEC,0x78,0xA0,0x66,0x79,0x0B,0xD8,0x79,0x0B,0x40,0x7A
.org 0x5FA7
    .byte 0xB0,0x70,0x7A,0xA0,0x93,0x7E,0x0E,0xFA,0x7E,0xA0,0xB1,0x7F,0x0A,0x8F,0x81,0x0B
.org 0x5FB7
    .byte 0x96,0x81,0x10,0xB6,0x82,0xA0,0x0E,0x83,0x20,0x7D,0x85,0x0B,0xBC,0x85,0x0B,0x08
.org 0x5FC7
    .byte 0x87,0xA0,0x4A,0x87,0x10,0xC8,0x87,0xB0,0x34,0x88,0x0A,0xD4,0x88,0xB0,0xD6,0x88
.org 0x5FD7
    .byte 0xA0,0x8F,0x89,0xB0,0x28,0x8A,0xB0,0xCC,0x8A,0xA0,0x6D,0x8C,0x0A,0x75,0x8D,0xB0
.org 0x5FE7
    .byte 0xE7,0x8D,0xB0,0x38,0x8E,0xA0,0x10,0x91,0xB0,0x78,0x91,0x0A,0x87,0x91,0x10,0x8B
.org 0x5FF7
    .byte 0x91,0xA0,0xF2,0x92,0x0B,0x17,0x93,0x0B,0x3E,0x93,0x02,0x96,0x93,0x0A,0xAF,0x94
.org 0x6007
    .byte 0x0B
.org 0x6008
    .byte 0x30,0x31,0x32,0x33,0x34,0x35,0x36,0x37,0x38,0x39,0x41,0x42,0x43,0x44,0x45,0x46
.org 0x6018
    .byte 0x47,0x48,0x49,0x4A,0x4B,0x4C,0x4D,0x4E,0x4F,0x50,0x51,0x52,0x53,0x54,0x55,0x56
.org 0x6028
    .byte 0x57,0x58,0x59,0x5A,0x20,0x00
.org 0x602E
    .byte 0x1C,0x22,0x26,0x2A,0x32,0x22,0x1C,0x00,0x08,0x18,0x08,0x08,0x08,0x08,0x1C,0x00
.org 0x603E
    .byte 0x1C,0x22,0x02,0x04,0x08,0x10,0x3E,0x00,0x3C,0x02,0x02,0x1C,0x02,0x02,0x3C,0x00
.org 0x604E
    .byte 0x04,0x0C,0x14,0x24,0x3E,0x04,0x04,0x00,0x3E,0x20,0x20,0x3C,0x02,0x02,0x3C,0x00
.org 0x605E
    .byte 0x1C,0x20,0x20,0x3C,0x22,0x22,0x1C,0x00,0x3E,0x02,0x04,0x08,0x10,0x10,0x10,0x00
.org 0x606E
    .byte 0x1C,0x22,0x22,0x1C,0x22,0x22,0x1C,0x00,0x1C,0x22,0x22,0x1E,0x02,0x02,0x1C,0x00
.org 0x607E
    .byte 0x1C,0x22,0x22,0x3E,0x22,0x22,0x22,0x00,0x3C,0x22,0x22,0x3C,0x22,0x22,0x3C,0x00
.org 0x608E
    .byte 0x1C,0x22,0x20,0x20,0x20,0x22,0x1C,0x00,0x3C,0x22,0x22,0x22,0x22,0x22,0x3C,0x00
.org 0x609E
    .byte 0x3E,0x20,0x20,0x3C,0x20,0x20,0x3E,0x00,0x3E,0x20,0x20,0x3C,0x20,0x20,0x20,0x00
.org 0x60AE
    .byte 0x1C,0x22,0x20,0x2E,0x22,0x22,0x1E,0x00,0x22,0x22,0x22,0x3E,0x22,0x22,0x22,0x00
.org 0x60BE
    .byte 0x1C,0x08,0x08,0x08,0x08,0x08,0x1C,0x00,0x0E,0x04,0x04,0x04,0x24,0x24,0x18,0x00
.org 0x60CE
    .byte 0x22,0x24,0x28,0x30,0x28,0x24,0x22,0x00,0x20,0x20,0x20,0x20,0x20,0x20,0x3E,0x00
.org 0x60DE
    .byte 0x22,0x36,0x2A,0x2A,0x22,0x22,0x22,0x00,0x22,0x32,0x2A,0x26,0x22,0x22,0x22,0x00
.org 0x60EE
    .byte 0x1C,0x22,0x22,0x22,0x22,0x22,0x1C,0x00,0x3C,0x22,0x22,0x3C,0x20,0x20,0x20,0x00
.org 0x60FE
    .byte 0x1C,0x22,0x22,0x22,0x2A,0x24,0x1A,0x00,0x3C,0x22,0x22,0x3C,0x28,0x24,0x22,0x00
.org 0x610E
    .byte 0x1E,0x20,0x20,0x1C,0x02,0x02,0x3C,0x00,0x3E,0x08,0x08,0x08,0x08,0x08,0x08,0x00
.org 0x611E
    .byte 0x22,0x22,0x22,0x22,0x22,0x22,0x1C,0x00,0x22,0x22,0x22,0x22,0x22,0x14,0x08,0x00
.org 0x612E
    .byte 0x22,0x22,0x22,0x2A,0x2A,0x36,0x22,0x00,0x22,0x22,0x14,0x08,0x14,0x22,0x22,0x00
.org 0x613E
    .byte 0x22,0x22,0x14,0x08,0x08,0x08,0x08,0x00,0x3E,0x02,0x04,0x08,0x10,0x20,0x3E,0x00
.org 0x614E
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x6156
    .byte 0x00,0x01,0x10,0x11
.org 0x615A
    .byte 0x08,0x00,0x09,0x01,0x0A,0x02,0x0B,0x03,0x0C,0x04,0x0D,0x05,0x0E,0x06,0x0F,0x07
.org 0x616A
    .byte 0x04,0x08,0x10,0x00,0x11,0x01,0x12,0x09,0x13,0x03,0x14,0x04,0x15,0x05,0x16,0x0A
.org 0x617A
    .byte 0x17,0x0B,0x18,0x0C,0x1C,0x0D,0x19,0x0E,0x1D,0x0F,0x1A,0x10,0x1E,0x11,0x1B,0x12
.org 0x618A
    .byte 0x1F,0x13,0x20,0x14,0x21,0x15,0x22,0x16,0x23,0x17,0x24,0x18,0x25,0x19,0x26,0x1A
.org 0x619A
    .byte 0x27,0x1B,0x28,0x1C,0x29,0x1D,0x2A,0x1E,0x2B,0x1F,0x2C,0x20
.org 0x61A6
    .byte 0x00,0x00,0xFF,0x0F,0xDE,0x0F,0x90,0x0F,0xBF,0x00,0x8A,0x00,0xFE,0x0F,0x63,0x0A
.org 0x61B6
    .byte 0x94,0x0E,0x33,0x0F,0x67,0x06,0x34,0x03,0x45,0x0F,0x57,0x06,0xFF,0x09,0x23,0x01
.org 0x61C6
    .byte 0x00,0x66,0xFF,0xFF,0x7E,0x3C,0x18,0x00
.org 0x61CE
    .byte 0x53,0x50,0x41,0x43,0x45,0x48,0x49,0x4B,0x4E,0x00
.org 0x61D8
    .byte 0x1F,0x10,0x10,0x1F,0x01,0x01,0x1F,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10,0x0E,0x11
.org 0x61E8
    .byte 0x11,0x1F,0x11,0x11,0x11,0x0F,0x10,0x10,0x10,0x10,0x10,0x0F,0x1F,0x10,0x10,0x1E
.org 0x61F8
    .byte 0x10,0x10,0x1F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x1F,0x04,0x04,0x04,0x04,0x04
.org 0x6208
    .byte 0x1F,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x11,0x19,0x15,0x13,0x11,0x11,0x11
.org 0x6217
    .byte 0x00,0x01,0x02,0x03,0x00,0x01,0x09,0x03
.org 0x621F
    .byte 0x09,0x04,0x0A,0x03
.org 0x6223
    RET ; main.c:32      RET
.org 0x6224
    LDI16 RP1,0x0008 ; main.c:36      LDI16 RP1,8
.org 0x6228
    SUB16 RP3,RP1 ; main.c:37      SUB16 RP3,RP1
.org 0x622A
    LDI16 RP1,0xA000 ; main.c:38      LDI16 RP1,0xA000
.org 0x622E
    CMP16 RP3,RP1 ; main.c:39      CMP16 RP3,RP1
.org 0x6230
    BHS +3 ; main.c:40      BHS +3
.org 0x6232
    JMP 0x6A05 ; main.c:41      JMP __frame_fault
.org 0x6235
    LDI16 RP0,0x0000 ; main.c:44      LDI16 RP0,0x0000
.org 0x6239
    PUSH16 RP0 ; main.c:45      PUSH16 RP0
.org 0x623B
    CALL 0x0F97 ; main.c:46      CALL c_61686E385F706164
.org 0x623E
    ADJSP +2 ; main.c:47      ADJSP +2
.org 0x6240
    STXI16 [RP3+0],RP0 ; main.c:48      STXI16 [RP3+0],RP0
.org 0x6243
    CALL 0x6F1A ; main.c:50      CALL c_61686E385F636F6E736F6C65325F6B6579
.org 0x6246
    STXI16 [RP3+2],RP0 ; main.c:51      STXI16 [RP3+2],RP0
.org 0x6249
    LDI16 RP0,0x0000 ; main.c:53      LDI16 RP0,0x0000
.org 0x624D
    STXI16 [RP3+4],RP0 ; main.c:54      STXI16 [RP3+4],RP0
.org 0x6250
    LDXI16 RP0,[RP3+0] ; main.c:57      LDXI16 RP0,[RP3+0]
.org 0x6253
    LDI16 RP1,0xFFFF ; main.c:58      LDI16 RP1,0xFFFF
.org 0x6257
    CMP16 RP0,RP1 ; main.c:59      CMP16 RP0,RP1
.org 0x6259
    BEQ +6 ; main.c:60      BEQ L_7
.org 0x625B
    LDXI16 RP0,[RP3+0] ; main.c:62      LDXI16 RP0,[RP3+0]
.org 0x625E
    STXI16 [RP3+4],RP0 ; main.c:63      STXI16 [RP3+4],RP0
.org 0x6261
    LDXI16 RP0,[RP3+2] ; main.c:66      LDXI16 RP0,[RP3+2]
.org 0x6264
    LDI16 RP1,0x0101 ; main.c:67      LDI16 RP1,0x0101
.org 0x6268
    CMP16 RP0,RP1 ; main.c:68      CMP16 RP0,RP1
.org 0x626A
    BEQ +31 ; main.c:69      BEQ L_13
.org 0x626C
    LDXI16 RP0,[RP3+2] ; main.c:71      LDXI16 RP0,[RP3+2]
.org 0x626F
    LDI16 RP1,0x0061 ; main.c:72      LDI16 RP1,0x0061
.org 0x6273
    CMP16 RP0,RP1 ; main.c:73      CMP16 RP0,RP1
.org 0x6275
    LDI16 RP0,0x0001 ; main.c:74      LDI16 RP0,1
.org 0x6279
    BEQ +4 ; main.c:75      BEQ +4
.org 0x627B
    LDI16 RP0,0x0000 ; main.c:76      LDI16 RP0,0
.org 0x627F
    OR R0,R1 ; main.c:77      OR R0,R1
.org 0x6281
    LDI16 RP0,0x0000 ; main.c:78      LDI16 RP0,0
.org 0x6285
    BEQ +2 ; main.c:79      BEQ +2
.org 0x6287
    INC16 RP0 ; main.c:80      INC16 RP0
.org 0x6289
    JR +4 ; main.c:81      JR L_14
.org 0x628B
    LDI16 RP0,0x0001 ; main.c:83      LDI16 RP0,1
.org 0x628F
    OR R0,R1 ; main.c:85      OR R0,R1
.org 0x6291
    BNE +31 ; main.c:86      BNE L_11
.org 0x6293
    LDXI16 RP0,[RP3+2] ; main.c:88      LDXI16 RP0,[RP3+2]
.org 0x6296
    LDI16 RP1,0x0041 ; main.c:89      LDI16 RP1,0x0041
.org 0x629A
    CMP16 RP0,RP1 ; main.c:90      CMP16 RP0,RP1
.org 0x629C
    LDI16 RP0,0x0001 ; main.c:91      LDI16 RP0,1
.org 0x62A0
    BEQ +4 ; main.c:92      BEQ +4
.org 0x62A2
    LDI16 RP0,0x0000 ; main.c:93      LDI16 RP0,0
.org 0x62A6
    OR R0,R1 ; main.c:94      OR R0,R1
.org 0x62A8
    LDI16 RP0,0x0000 ; main.c:95      LDI16 RP0,0
.org 0x62AC
    BEQ +2 ; main.c:96      BEQ +2
.org 0x62AE
    INC16 RP0 ; main.c:97      INC16 RP0
.org 0x62B0
    JR +4 ; main.c:98      JR L_12
.org 0x62B2
    LDI16 RP0,0x0001 ; main.c:100      LDI16 RP0,1
.org 0x62B6
    OR R0,R1 ; main.c:102      OR R0,R1
.org 0x62B8
    BEQ +9 ; main.c:103      BEQ L_9
.org 0x62BA
    LDXI16 RP0,[RP3+4] ; main.c:105      LDXI16 RP0,[RP3+4]
.org 0x62BD
    ORI R0,0x40 ; main.c:106      ORI R0,64
.org 0x62C0
    STXI16 [RP3+4],RP0 ; main.c:107      STXI16 [RP3+4],RP0
.org 0x62C3
    LDXI16 RP0,[RP3+2] ; main.c:110      LDXI16 RP0,[RP3+2]
.org 0x62C6
    LDI16 RP1,0x0102 ; main.c:111      LDI16 RP1,0x0102
.org 0x62CA
    CMP16 RP0,RP1 ; main.c:112      CMP16 RP0,RP1
.org 0x62CC
    BEQ +31 ; main.c:113      BEQ L_19
.org 0x62CE
    LDXI16 RP0,[RP3+2] ; main.c:115      LDXI16 RP0,[RP3+2]
.org 0x62D1
    LDI16 RP1,0x0064 ; main.c:116      LDI16 RP1,0x0064
.org 0x62D5
    CMP16 RP0,RP1 ; main.c:117      CMP16 RP0,RP1
.org 0x62D7
    LDI16 RP0,0x0001 ; main.c:118      LDI16 RP0,1
.org 0x62DB
    BEQ +4 ; main.c:119      BEQ +4
.org 0x62DD
    LDI16 RP0,0x0000 ; main.c:120      LDI16 RP0,0
.org 0x62E1
    OR R0,R1 ; main.c:121      OR R0,R1
.org 0x62E3
    LDI16 RP0,0x0000 ; main.c:122      LDI16 RP0,0
.org 0x62E7
    BEQ +2 ; main.c:123      BEQ +2
.org 0x62E9
    INC16 RP0 ; main.c:124      INC16 RP0
.org 0x62EB
    JR +4 ; main.c:125      JR L_20
.org 0x62ED
    LDI16 RP0,0x0001 ; main.c:127      LDI16 RP0,1
.org 0x62F1
    OR R0,R1 ; main.c:129      OR R0,R1
.org 0x62F3
    BNE +31 ; main.c:130      BNE L_17
.org 0x62F5
    LDXI16 RP0,[RP3+2] ; main.c:132      LDXI16 RP0,[RP3+2]
.org 0x62F8
    LDI16 RP1,0x0044 ; main.c:133      LDI16 RP1,0x0044
.org 0x62FC
    CMP16 RP0,RP1 ; main.c:134      CMP16 RP0,RP1
.org 0x62FE
    LDI16 RP0,0x0001 ; main.c:135      LDI16 RP0,1
.org 0x6302
    BEQ +4 ; main.c:136      BEQ +4
.org 0x6304
    LDI16 RP0,0x0000 ; main.c:137      LDI16 RP0,0
.org 0x6308
    OR R0,R1 ; main.c:138      OR R0,R1
.org 0x630A
    LDI16 RP0,0x0000 ; main.c:139      LDI16 RP0,0
.org 0x630E
    BEQ +2 ; main.c:140      BEQ +2
.org 0x6310
    INC16 RP0 ; main.c:141      INC16 RP0
.org 0x6312
    JR +4 ; main.c:142      JR L_18
.org 0x6314
    LDI16 RP0,0x0001 ; main.c:144      LDI16 RP0,1
.org 0x6318
    OR R0,R1 ; main.c:146      OR R0,R1
.org 0x631A
    BEQ +9 ; main.c:147      BEQ L_15
.org 0x631C
    LDXI16 RP0,[RP3+4] ; main.c:149      LDXI16 RP0,[RP3+4]
.org 0x631F
    ORI R0,0x80 ; main.c:150      ORI R0,128
.org 0x6322
    STXI16 [RP3+4],RP0 ; main.c:151      STXI16 [RP3+4],RP0
.org 0x6325
    LDXI16 RP0,[RP3+2] ; main.c:154      LDXI16 RP0,[RP3+2]
.org 0x6328
    LDI16 RP1,0x0020 ; main.c:155      LDI16 RP1,0x0020
.org 0x632C
    CMP16 RP0,RP1 ; main.c:156      CMP16 RP0,RP1
.org 0x632E
    BEQ +31 ; main.c:157      BEQ L_23
.org 0x6330
    LDXI16 RP0,[RP3+2] ; main.c:159      LDXI16 RP0,[RP3+2]
.org 0x6333
    LDI16 RP1,0x000A ; main.c:160      LDI16 RP1,0x000A
.org 0x6337
    CMP16 RP0,RP1 ; main.c:161      CMP16 RP0,RP1
.org 0x6339
    LDI16 RP0,0x0001 ; main.c:162      LDI16 RP0,1
.org 0x633D
    BEQ +4 ; main.c:163      BEQ +4
.org 0x633F
    LDI16 RP0,0x0000 ; main.c:164      LDI16 RP0,0
.org 0x6343
    OR R0,R1 ; main.c:165      OR R0,R1
.org 0x6345
    LDI16 RP0,0x0000 ; main.c:166      LDI16 RP0,0
.org 0x6349
    BEQ +2 ; main.c:167      BEQ +2
.org 0x634B
    INC16 RP0 ; main.c:168      INC16 RP0
.org 0x634D
    JR +4 ; main.c:169      JR L_24
.org 0x634F
    LDI16 RP0,0x0001 ; main.c:171      LDI16 RP0,1
.org 0x6353
    OR R0,R1 ; main.c:173      OR R0,R1
.org 0x6355
    BEQ +9 ; main.c:174      BEQ L_21
.org 0x6357
    LDXI16 RP0,[RP3+4] ; main.c:176      LDXI16 RP0,[RP3+4]
.org 0x635A
    ORI R1,0x01 ; main.c:177      ORI R1,1
.org 0x635D
    STXI16 [RP3+4],RP0 ; main.c:178      STXI16 [RP3+4],RP0
.org 0x6360
    LDXI16 RP0,[RP3+2] ; main.c:181      LDXI16 RP0,[RP3+2]
.org 0x6363
    LDI16 RP1,0x006D ; main.c:182      LDI16 RP1,0x006D
.org 0x6367
    CMP16 RP0,RP1 ; main.c:183      CMP16 RP0,RP1
.org 0x6369
    BEQ +31 ; main.c:184      BEQ L_27
.org 0x636B
    LDXI16 RP0,[RP3+2] ; main.c:186      LDXI16 RP0,[RP3+2]
.org 0x636E
    LDI16 RP1,0x004D ; main.c:187      LDI16 RP1,0x004D
.org 0x6372
    CMP16 RP0,RP1 ; main.c:188      CMP16 RP0,RP1
.org 0x6374
    LDI16 RP0,0x0001 ; main.c:189      LDI16 RP0,1
.org 0x6378
    BEQ +4 ; main.c:190      BEQ +4
.org 0x637A
    LDI16 RP0,0x0000 ; main.c:191      LDI16 RP0,0
.org 0x637E
    OR R0,R1 ; main.c:192      OR R0,R1
.org 0x6380
    LDI16 RP0,0x0000 ; main.c:193      LDI16 RP0,0
.org 0x6384
    BEQ +2 ; main.c:194      BEQ +2
.org 0x6386
    INC16 RP0 ; main.c:195      INC16 RP0
.org 0x6388
    JR +4 ; main.c:196      JR L_28
.org 0x638A
    LDI16 RP0,0x0001 ; main.c:198      LDI16 RP0,1
.org 0x638E
    OR R0,R1 ; main.c:200      OR R0,R1
.org 0x6390
    BEQ +3 ; main.c:201      BEQ L_25
.org 0x6392
    CALL 0x1122 ; main.c:203      CALL c_6D757369635F746F67676C65
.org 0x6395
    LDXI16 RP0,[RP3+2] ; main.c:207      LDXI16 RP0,[RP3+2]
.org 0x6398
    LDI16 RP1,0x0071 ; main.c:208      LDI16 RP1,0x0071
.org 0x639C
    CMP16 RP0,RP1 ; main.c:209      CMP16 RP0,RP1
.org 0x639E
    BEQ +31 ; main.c:210      BEQ L_34
.org 0x63A0
    LDXI16 RP0,[RP3+2] ; main.c:212      LDXI16 RP0,[RP3+2]
.org 0x63A3
    LDI16 RP1,0x0051 ; main.c:213      LDI16 RP1,0x0051
.org 0x63A7
    CMP16 RP0,RP1 ; main.c:214      CMP16 RP0,RP1
.org 0x63A9
    LDI16 RP0,0x0001 ; main.c:215      LDI16 RP0,1
.org 0x63AD
    BEQ +4 ; main.c:216      BEQ +4
.org 0x63AF
    LDI16 RP0,0x0000 ; main.c:217      LDI16 RP0,0
.org 0x63B3
    OR R0,R1 ; main.c:218      OR R0,R1
.org 0x63B5
    LDI16 RP0,0x0000 ; main.c:219      LDI16 RP0,0
.org 0x63B9
    BEQ +2 ; main.c:220      BEQ +2
.org 0x63BB
    INC16 RP0 ; main.c:221      INC16 RP0
.org 0x63BD
    JR +4 ; main.c:222      JR L_35
.org 0x63BF
    LDI16 RP0,0x0001 ; main.c:224      LDI16 RP0,1
.org 0x63C3
    OR R0,R1 ; main.c:226      OR R0,R1
.org 0x63C5
    BNE +31 ; main.c:227      BNE L_32
.org 0x63C7
    LDXI16 RP0,[RP3+2] ; main.c:229      LDXI16 RP0,[RP3+2]
.org 0x63CA
    LDI16 RP1,0x001B ; main.c:230      LDI16 RP1,0x001B
.org 0x63CE
    CMP16 RP0,RP1 ; main.c:231      CMP16 RP0,RP1
.org 0x63D0
    LDI16 RP0,0x0001 ; main.c:232      LDI16 RP0,1
.org 0x63D4
    BEQ +4 ; main.c:233      BEQ +4
.org 0x63D6
    LDI16 RP0,0x0000 ; main.c:234      LDI16 RP0,0
.org 0x63DA
    OR R0,R1 ; main.c:235      OR R0,R1
.org 0x63DC
    LDI16 RP0,0x0000 ; main.c:236      LDI16 RP0,0
.org 0x63E0
    BEQ +2 ; main.c:237      BEQ +2
.org 0x63E2
    INC16 RP0 ; main.c:238      INC16 RP0
.org 0x63E4
    JR +4 ; main.c:239      JR L_33
.org 0x63E6
    LDI16 RP0,0x0001 ; main.c:241      LDI16 RP0,1
.org 0x63EA
    OR R0,R1 ; main.c:243      OR R0,R1
.org 0x63EC
    BEQ +11 ; main.c:244      BEQ L_30
.org 0x63EE
    LDI16 RP0,0x0003 ; main.c:246      LDI16 RP0,0x0003
.org 0x63F2
    LDI R1,0x00 ; main.c:247      LDI R1,0
.org 0x63F5
    ST [0x8149],R0 ; main.c:248      ST [c_6D6F6465+0],R0
.org 0x63F9
    LDXI16 RP0,[RP3+4] ; main.c:251      LDXI16 RP0,[RP3+4]
.org 0x63FC
    JR +4 ; main.c:252      JR L_1
.org 0x63FE
    LDI16 RP0,0x0000 ; main.c:254      LDI16 RP0,0
.org 0x6402
    LDI16 RP1,0x0008 ; main.c:256      LDI16 RP1,8
.org 0x6406
    ADD16 RP3,RP1 ; main.c:257      ADD16 RP3,RP1
.org 0x6408
    RET ; main.c:258      RET
.org 0x6409
    LDI16 RP1,0x000C ; main.c:262      LDI16 RP1,12
.org 0x640D
    SUB16 RP3,RP1 ; main.c:263      SUB16 RP3,RP1
.org 0x640F
    LDI16 RP1,0xA000 ; main.c:264      LDI16 RP1,0xA000
.org 0x6413
    CMP16 RP3,RP1 ; main.c:265      CMP16 RP3,RP1
.org 0x6415
    BHS +3 ; main.c:266      BHS +3
.org 0x6417
    JMP 0x6A05 ; main.c:267      JMP __frame_fault
.org 0x641A
    LDI16 RP0,0x0000 ; main.c:271      LDI16 RP0,0x0000
.org 0x641E
    LDI R1,0x00 ; main.c:272      LDI R1,0
.org 0x6421
    STXI [RP3+2],R0 ; main.c:273      STXI [RP3+2],R0
.org 0x6424
    LDI16 RP0,0x0000 ; main.c:275      LDI16 RP0,0x0000
.org 0x6428
    LDI R1,0x00 ; main.c:276      LDI R1,0
.org 0x642B
    STXI [RP3+3],R0 ; main.c:277      STXI [RP3+3],R0
.org 0x642E
    LDI16 RP0,0x0000 ; main.c:279      LDI16 RP0,0x0000
.org 0x6432
    LDI R1,0x00 ; main.c:280      LDI R1,0
.org 0x6435
    STXI [RP3+4],R0 ; main.c:281      STXI [RP3+4],R0
.org 0x6438
    CALL 0x45F7 ; main.c:287      CALL c_67726170686963735F696E6974
.org 0x643B
    CALL 0x10D6 ; main.c:288      CALL c_6D757369635F7469746C65
.org 0x643E
    CALL 0x107C ; main.c:289      CALL c_67616D655F636C6F636B
.org 0x6441
    LDI R1,0x00 ; main.c:290      LDI R1,0
.org 0x6444
    STXI [RP3+5],R0 ; main.c:291      STXI [RP3+5],R0
.org 0x6447
    LDI16 RP0,0x0000 ; main.c:293      LDI16 RP0,0x0000
.org 0x644B
    LDI R1,0x00 ; main.c:294      LDI R1,0
.org 0x644E
    ST [0x8149],R0 ; main.c:295      ST [c_6D6F6465+0],R0
.org 0x6452
    LD16 RP0,[0x814F] ; main.c:296      LD16 RP0,[c_7469636B]
.org 0x6456
    MOV16 RP2,RP0 ; main.c:297      MOV16 RP2,RP0
.org 0x6458
    INC16 RP0 ; main.c:298      INC16 RP0
.org 0x645A
    ST16 [0x814F],RP0 ; main.c:299      ST16 [c_7469636B+0],RP0
.org 0x645E
    MOV16 RP0,RP2 ; main.c:300      MOV16 RP0,RP2
.org 0x6460
    PUSH16 RP0 ; main.c:301      PUSH16 RP0
.org 0x6462
    CALL 0x4FA2 ; main.c:302      CALL c_67726170686963735F7469746C65
.org 0x6465
    ADJSP +2 ; main.c:303      ADJSP +2
.org 0x6467
    LD R0,[0x8149] ; main.c:306      LD R0,[c_6D6F6465]
.org 0x646B
    LDI R1,0x00 ; main.c:307      LDI R1,0
.org 0x646E
    OR R0,R1 ; main.c:308      OR R0,R1
.org 0x6470
    BNE +112 ; main.c:309      BNE L_49
.org 0x6472
    CALL 0x107C ; main.c:312      CALL c_67616D655F636C6F636B
.org 0x6475
    LDI R1,0x00 ; main.c:313      LDI R1,0
.org 0x6478
    STXI [RP3+6],R0 ; main.c:314      STXI [RP3+6],R0
.org 0x647B
    LDXI R0,[RP3+6] ; main.c:315      LDXI R0,[RP3+6]
.org 0x647E
    LDI R1,0x00 ; main.c:316      LDI R1,0
.org 0x6481
    LDXI R2,[RP3+5] ; main.c:317      LDXI R2,[RP3+5]
.org 0x6484
    LDI R3,0x00 ; main.c:318      LDI R3,0
.org 0x6487
    CMP16 RP0,RP1 ; main.c:319      CMP16 RP0,RP1
.org 0x6489
    BNE +2 ; main.c:320      BNE L_51
.org 0x648B
    JR +82 ; main.c:322      JR L_48
.org 0x648D
    LDXI R0,[RP3+6] ; main.c:324      LDXI R0,[RP3+6]
.org 0x6490
    LDI R1,0x00 ; main.c:325      LDI R1,0
.org 0x6493
    LDI R1,0x00 ; main.c:326      LDI R1,0
.org 0x6496
    STXI [RP3+5],R0 ; main.c:327      STXI [RP3+5],R0
.org 0x6499
    CALL 0x6224 ; main.c:329      CALL c_67616D655F696E707574
.org 0x649C
    STXI16 [RP3+0],RP0 ; main.c:330      STXI16 [RP3+0],RP0
.org 0x649F
    LD R0,[0x8149] ; main.c:332      LD R0,[c_6D6F6465]
.org 0x64A3
    LDI R1,0x00 ; main.c:333      LDI R1,0
.org 0x64A6
    LDI16 RP1,0x0003 ; main.c:334      LDI16 RP1,0x0003
.org 0x64AA
    CMP16 RP0,RP1 ; main.c:335      CMP16 RP0,RP1
.org 0x64AC
    BNE +2 ; main.c:336      BNE L_53
.org 0x64AE
    JR +50 ; main.c:338      JR L_49
.org 0x64B0
    LDXI16 RP0,[RP3+0] ; main.c:341      LDXI16 RP0,[RP3+0]
.org 0x64B3
    LDI R0,0x00 ; main.c:342      LDI R0,0
.org 0x64B6
    ANDI R1,0x01 ; main.c:343      ANDI R1,1
.org 0x64B9
    OR R0,R1 ; main.c:344      OR R0,R1
.org 0x64BB
    BEQ +13 ; main.c:345      BEQ L_55
.org 0x64BD
    LDI16 RP0,0x0001 ; main.c:347      LDI16 RP0,0x0001
.org 0x64C1
    LDI R1,0x00 ; main.c:348      LDI R1,0
.org 0x64C4
    ST [0x8149],R0 ; main.c:349      ST [c_6D6F6465+0],R0
.org 0x64C8
    JR +24 ; main.c:350      JR L_49
.org 0x64CA
    LD16 RP0,[0x814F] ; main.c:354      LD16 RP0,[c_7469636B]
.org 0x64CE
    MOV16 RP2,RP0 ; main.c:355      MOV16 RP2,RP0
.org 0x64D0
    INC16 RP0 ; main.c:356      INC16 RP0
.org 0x64D2
    ST16 [0x814F],RP0 ; main.c:357      ST16 [c_7469636B+0],RP0
.org 0x64D6
    MOV16 RP0,RP2 ; main.c:358      MOV16 RP0,RP2
.org 0x64D8
    PUSH16 RP0 ; main.c:359      PUSH16 RP0
.org 0x64DA
    CALL 0x4FA2 ; main.c:360      CALL c_67726170686963735F7469746C65
.org 0x64DD
    ADJSP +2 ; main.c:361      ADJSP +2
.org 0x64DF
    JMP 0x6467 ; main.c:365      JMP L_47
.org 0x64E2
    LD R0,[0x8149] ; main.c:369      LD R0,[c_6D6F6465]
.org 0x64E6
    LDI R1,0x00 ; main.c:370      LDI R1,0
.org 0x64E9
    LDI16 RP1,0x0003 ; main.c:371      LDI16 RP1,0x0003
.org 0x64ED
    CMP16 RP0,RP1 ; main.c:372      CMP16 RP0,RP1
.org 0x64EF
    BEQ +9 ; main.c:373      BEQ L_58
.org 0x64F1
    CALL 0x1100 ; main.c:375      CALL c_6D757369635F73687574646F776E
.org 0x64F4
    CALL 0x45F7 ; main.c:376      CALL c_67726170686963735F696E6974
.org 0x64F7
    CALL 0x6AEB ; main.c:377      CALL c_67616D655F6E6577
.org 0x64FA
    CALL 0x107C ; main.c:381      CALL c_67616D655F636C6F636B
.org 0x64FD
    LDI R1,0x00 ; main.c:382      LDI R1,0
.org 0x6500
    STXI [RP3+5],R0 ; main.c:383      STXI [RP3+5],R0
.org 0x6503
    LD R0,[0x8149] ; main.c:386      LD R0,[c_6D6F6465]
.org 0x6507
    LDI R1,0x00 ; main.c:387      LDI R1,0
.org 0x650A
    LDI16 RP1,0x0003 ; main.c:388      LDI16 RP1,0x0003
.org 0x650E
    CMP16 RP0,RP1 ; main.c:389      CMP16 RP0,RP1
.org 0x6510
    BNE +3 ; main.c:390      BNE +3
.org 0x6512
    JMP 0x69EE ; main.c:391      JMP L_64
.org 0x6515
    CALL 0x107C ; main.c:393      CALL c_67616D655F636C6F636B
.org 0x6518
    LDI R1,0x00 ; main.c:394      LDI R1,0
.org 0x651B
    STXI [RP3+6],R0 ; main.c:395      STXI [RP3+6],R0
.org 0x651E
    LDXI R0,[RP3+6] ; main.c:396      LDXI R0,[RP3+6]
.org 0x6521
    LDI R1,0x00 ; main.c:397      LDI R1,0
.org 0x6524
    LDXI R2,[RP3+5] ; main.c:398      LDXI R2,[RP3+5]
.org 0x6527
    LDI R3,0x00 ; main.c:399      LDI R3,0
.org 0x652A
    SUB16 RP0,RP1 ; main.c:400      SUB16 RP0,RP1
.org 0x652C
    LDI R1,0x00 ; main.c:401      LDI R1,0
.org 0x652F
    LDI R1,0x00 ; main.c:402      LDI R1,0
.org 0x6532
    STXI [RP3+7],R0 ; main.c:403      STXI [RP3+7],R0
.org 0x6535
    LDXI R0,[RP3+7] ; main.c:404      LDXI R0,[RP3+7]
.org 0x6538
    LDI R1,0x00 ; main.c:405      LDI R1,0
.org 0x653B
    OR R0,R1 ; main.c:406      OR R0,R1
.org 0x653D
    LDI16 RP0,0x0000 ; main.c:407      LDI16 RP0,0
.org 0x6541
    BNE +2 ; main.c:408      BNE +2
.org 0x6543
    INC16 RP0 ; main.c:409      INC16 RP0
.org 0x6545
    OR R0,R1 ; main.c:410      OR R0,R1
.org 0x6547
    BEQ +3 ; main.c:411      BEQ L_66
.org 0x6549
    JMP 0x69EB ; main.c:413      JMP L_63
.org 0x654C
    LDXI R0,[RP3+6] ; main.c:416      LDXI R0,[RP3+6]
.org 0x654F
    LDI R1,0x00 ; main.c:417      LDI R1,0
.org 0x6552
    LDI R1,0x00 ; main.c:418      LDI R1,0
.org 0x6555
    STXI [RP3+5],R0 ; main.c:419      STXI [RP3+5],R0
.org 0x6558
    LDXI R0,[RP3+7] ; main.c:420      LDXI R0,[RP3+7]
.org 0x655B
    LDI R1,0x00 ; main.c:421      LDI R1,0
.org 0x655E
    LDI16 RP1,0x0003 ; main.c:422      LDI16 RP1,0x0003
.org 0x6562
    CMP16 RP0,RP1 ; main.c:423      CMP16 RP0,RP1
.org 0x6564
    BLE +10 ; main.c:424      BLE L_68
.org 0x6566
    LDI16 RP0,0x0003 ; main.c:426      LDI16 RP0,0x0003
.org 0x656A
    LDI R1,0x00 ; main.c:427      LDI R1,0
.org 0x656D
    STXI [RP3+7],R0 ; main.c:428      STXI [RP3+7],R0
.org 0x6570
    CALL 0x6224 ; main.c:431      CALL c_67616D655F696E707574
.org 0x6573
    STXI16 [RP3+0],RP0 ; main.c:432      STXI16 [RP3+0],RP0
.org 0x6576
    LD R0,[0x8149] ; main.c:433      LD R0,[c_6D6F6465]
.org 0x657A
    LDI R1,0x00 ; main.c:434      LDI R1,0
.org 0x657D
    LDI16 RP1,0x0003 ; main.c:435      LDI16 RP1,0x0003
.org 0x6581
    CMP16 RP0,RP1 ; main.c:436      CMP16 RP0,RP1
.org 0x6583
    BNE +3 ; main.c:437      BNE L_70
.org 0x6585
    JMP 0x69EE ; main.c:439      JMP L_64
.org 0x6588
    LDXI R0,[RP3+7] ; main.c:443      LDXI R0,[RP3+7]
.org 0x658B
    LDI R1,0x00 ; main.c:444      LDI R1,0
.org 0x658E
    MOV16 RP2,RP0 ; main.c:445      MOV16 RP2,RP0
.org 0x6590
    DEC16 RP0 ; main.c:446      DEC16 RP0
.org 0x6592
    LDI R1,0x00 ; main.c:447      LDI R1,0
.org 0x6595
    STXI [RP3+7],R0 ; main.c:448      STXI [RP3+7],R0
.org 0x6598
    MOV16 RP0,RP2 ; main.c:449      MOV16 RP0,RP2
.org 0x659A
    OR R0,R1 ; main.c:450      OR R0,R1
.org 0x659C
    BNE +3 ; main.c:451      BNE +3
.org 0x659E
    JMP 0x6991 ; main.c:452      JMP L_75
.org 0x65A1
    LD R0,[0x8149] ; main.c:454      LD R0,[c_6D6F6465]
.org 0x65A5
    LDI R1,0x00 ; main.c:455      LDI R1,0
.org 0x65A8
    LDI16 RP1,0x0005 ; main.c:456      LDI16 RP1,0x0005
.org 0x65AC
    CMP16 RP0,RP1 ; main.c:457      CMP16 RP0,RP1
.org 0x65AE
    BEQ +3 ; main.c:458      BEQ +3
.org 0x65B0
    JMP 0x662B ; main.c:459      JMP L_77
.org 0x65B3
    LDXI R0,[RP3+2] ; main.c:461      LDXI R0,[RP3+2]
.org 0x65B6
    LDI R1,0x00 ; main.c:462      LDI R1,0
.org 0x65B9
    OR R0,R1 ; main.c:463      OR R0,R1
.org 0x65BB
    LDI16 RP0,0x0000 ; main.c:464      LDI16 RP0,0
.org 0x65BF
    BNE +2 ; main.c:465      BNE +2
.org 0x65C1
    INC16 RP0 ; main.c:466      INC16 RP0
.org 0x65C3
    OR R0,R1 ; main.c:467      OR R0,R1
.org 0x65C5
    BEQ +33 ; main.c:468      BEQ L_80
.org 0x65C7
    CALL 0x477E ; main.c:470      CALL c_67726170686963735F6672616D65
.org 0x65CA
    CALL 0x4D04 ; main.c:471      CALL c_67726170686963735F737461747573
.org 0x65CD
    LDI16 RP0,0x6A65 ; main.c:472      LDI16 RP0,str_0
.org 0x65D1
    PUSH16 RP0 ; main.c:473      PUSH16 RP0
.org 0x65D3
    LDI16 RP0,0x6A6E ; main.c:474      LDI16 RP0,str_1
.org 0x65D7
    PUSH16 RP0 ; main.c:475      PUSH16 RP0
.org 0x65D9
    CALL 0x4F4E ; main.c:476      CALL c_67726170686963735F6D657373616765
.org 0x65DC
    ADJSP +4 ; main.c:477      ADJSP +4
.org 0x65DE
    LDI16 RP0,0x0001 ; main.c:478      LDI16 RP0,0x0001
.org 0x65E2
    LDI R1,0x00 ; main.c:479      LDI R1,0
.org 0x65E5
    STXI [RP3+2],R0 ; main.c:480      STXI [RP3+2],R0
.org 0x65E8
    LDXI16 RP0,[RP3+0] ; main.c:484      LDXI16 RP0,[RP3+0]
.org 0x65EB
    LDI R0,0x00 ; main.c:485      LDI R0,0
.org 0x65EE
    ANDI R1,0x01 ; main.c:486      ANDI R1,1
.org 0x65F1
    OR R0,R1 ; main.c:487      OR R0,R1
.org 0x65F3
    BEQ +51 ; main.c:488      BEQ L_83
.org 0x65F5
    CALL 0x0F91 ; main.c:490      CALL c_61686E385F746578745F7265736574
.org 0x65F8
    CALL 0x45F7 ; main.c:491      CALL c_67726170686963735F696E6974
.org 0x65FB
    CALL 0x6AEB ; main.c:492      CALL c_67616D655F6E6577
.org 0x65FE
    LDI16 RP0,0x0000 ; main.c:493      LDI16 RP0,0x0000
.org 0x6602
    LDI R1,0x00 ; main.c:494      LDI R1,0
.org 0x6605
    STXI [RP3+2],R0 ; main.c:495      STXI [RP3+2],R0
.org 0x6608
    LDI16 RP0,0x0000 ; main.c:496      LDI16 RP0,0x0000
.org 0x660C
    LDI R1,0x00 ; main.c:497      LDI R1,0
.org 0x660F
    STXI [RP3+3],R0 ; main.c:498      STXI [RP3+3],R0
.org 0x6612
    LDI16 RP0,0x0000 ; main.c:499      LDI16 RP0,0x0000
.org 0x6616
    LDI R1,0x00 ; main.c:500      LDI R1,0
.org 0x6619
    STXI [RP3+4],R0 ; main.c:501      STXI [RP3+4],R0
.org 0x661C
    CALL 0x107C ; main.c:502      CALL c_67616D655F636C6F636B
.org 0x661F
    LDI R1,0x00 ; main.c:503      LDI R1,0
.org 0x6622
    STXI [RP3+5],R0 ; main.c:504      STXI [RP3+5],R0
.org 0x6625
    JMP 0x6991 ; main.c:505      JMP L_75
.org 0x6628
    JMP 0x698E ; main.c:509      JMP L_78
.org 0x662B
    LD R0,[0x8149] ; main.c:512      LD R0,[c_6D6F6465]
.org 0x662F
    LDI R1,0x00 ; main.c:513      LDI R1,0
.org 0x6632
    LDI16 RP1,0x0006 ; main.c:514      LDI16 RP1,0x0006
.org 0x6636
    CMP16 RP0,RP1 ; main.c:515      CMP16 RP0,RP1
.org 0x6638
    BEQ +3 ; main.c:516      BEQ +3
.org 0x663A
    JMP 0x6736 ; main.c:517      JMP L_86
.org 0x663D
    CALL 0x245E ; main.c:519      CALL c_656666656374735F73746570
.org 0x6640
    LD R0,[0x8151] ; main.c:520      LD R0,[c_7472616E736974696F6E]
.org 0x6644
    LDI R1,0x00 ; main.c:521      LDI R1,0
.org 0x6647
    OR R0,R1 ; main.c:522      OR R0,R1
.org 0x6649
    BNE +3 ; main.c:523      BNE +3
.org 0x664B
    JMP 0x66CA ; main.c:524      JMP L_89
.org 0x664E
    LD R0,[0x8151] ; main.c:525      LD R0,[c_7472616E736974696F6E]
.org 0x6652
    LDI R1,0x00 ; main.c:526      LDI R1,0
.org 0x6655
    MOV16 RP2,RP0 ; main.c:527      MOV16 RP2,RP0
.org 0x6657
    DEC16 RP0 ; main.c:528      DEC16 RP0
.org 0x6659
    LDI R1,0x00 ; main.c:529      LDI R1,0
.org 0x665C
    ST [0x8151],R0 ; main.c:530      ST [c_7472616E736974696F6E+0],R0
.org 0x6660
    MOV16 RP0,RP2 ; main.c:531      MOV16 RP0,RP2
.org 0x6662
    LD R0,[0x8151] ; main.c:533      LD R0,[c_7472616E736974696F6E]
.org 0x6666
    LDI R1,0x00 ; main.c:534      LDI R1,0
.org 0x6669
    LDI16 RP1,0x000A ; main.c:535      LDI16 RP1,0x000A
.org 0x666D
    CALL 0x6A08 ; main.c:536      CALL __sdiv
.org 0x6670
    MOV16 RP0,RP2 ; main.c:537      MOV16 RP0,RP2
.org 0x6672
    OR R0,R1 ; main.c:538      OR R0,R1
.org 0x6674
    BNE +82 ; main.c:539      BNE L_92
.org 0x6676
    LD16 RP0,[0x802D] ; main.c:541      LD16 RP0,[c_626F73735F78]
.org 0x667A
    PUSH16 RP0 ; main.c:542      PUSH16 RP0
.org 0x667C
    LD R0,[0x8151] ; main.c:543      LD R0,[c_7472616E736974696F6E]
.org 0x6680
    LDI R1,0x00 ; main.c:544      LDI R1,0
.org 0x6683
    ANDI R0,0x10 ; main.c:545      ANDI R0,16
.org 0x6686
    LDI R1,0x00 ; main.c:546      LDI R1,0
.org 0x6689
    MOV16 RP1,RP0 ; main.c:547      MOV16 RP1,RP0
.org 0x668B
    POP16 RP0 ; main.c:548      POP16 RP0
.org 0x668D
    ADD16 RP0,RP1 ; main.c:549      ADD16 RP0,RP1
.org 0x668F
    PUSH16 RP0 ; main.c:550      PUSH16 RP0
.org 0x6691
    LD16 RP0,[0x802F] ; main.c:551      LD16 RP0,[c_626F73735F79]
.org 0x6695
    PUSH16 RP0 ; main.c:552      PUSH16 RP0
.org 0x6697
    LD R0,[0x8151] ; main.c:553      LD R0,[c_7472616E736974696F6E]
.org 0x669B
    LDI R1,0x00 ; main.c:554      LDI R1,0
.org 0x669E
    ANDI R0,0x08 ; main.c:555      ANDI R0,8
.org 0x66A1
    LDI R1,0x00 ; main.c:556      LDI R1,0
.org 0x66A4
    MOV16 RP1,RP0 ; main.c:557      MOV16 RP1,RP0
.org 0x66A6
    POP16 RP0 ; main.c:558      POP16 RP0
.org 0x66A8
    ADD16 RP0,RP1 ; main.c:559      ADD16 RP0,RP1
.org 0x66AA
    PUSH16 RP0 ; main.c:560      PUSH16 RP0
.org 0x66AC
    LDI16 RP0,0x0001 ; main.c:561      LDI16 RP0,0x0001
.org 0x66B0
    LDI R1,0x00 ; main.c:562      LDI R1,0
.org 0x66B3
    PUSH16 RP0 ; main.c:563      PUSH16 RP0
.org 0x66B5
    CALL 0x238E ; main.c:564      CALL c_656666656374735F737061776E
.org 0x66B8
    ADJSP +6 ; main.c:565      ADJSP +6
.org 0x66BA
    LDI16 RP0,0x000B ; main.c:566      LDI16 RP0,0x000B
.org 0x66BE
    LDI R1,0x00 ; main.c:567      LDI R1,0
.org 0x66C1
    PUSH16 RP0 ; main.c:568      PUSH16 RP0
.org 0x66C3
    CALL 0x116C ; main.c:569      CALL c_6D757369635F736678
.org 0x66C6
    ADJSP +2 ; main.c:570      ADJSP +2
.org 0x66C8
    JR +105 ; main.c:574      JR L_90
.org 0x66CA
    LD R0,[0x8146] ; main.c:577      LD R0,[c_6C6576656C]
.org 0x66CE
    LDI R1,0x00 ; main.c:578      LDI R1,0
.org 0x66D1
    LDI16 RP1,0x0019 ; main.c:579      LDI16 RP1,0x0019
.org 0x66D5
    CMP16 RP0,RP1 ; main.c:580      CMP16 RP0,RP1
.org 0x66D7
    BGE +36 ; main.c:581      BGE L_95
.org 0x66D9
    LDI16 RP0,0x0004 ; main.c:583      LDI16 RP0,0x0004
.org 0x66DD
    LDI R1,0x00 ; main.c:584      LDI R1,0
.org 0x66E0
    ST [0x8149],R0 ; main.c:585      ST [c_6D6F6465+0],R0
.org 0x66E4
    LDI16 RP0,0x001E ; main.c:586      LDI16 RP0,0x001E
.org 0x66E8
    LDI R1,0x00 ; main.c:587      LDI R1,0
.org 0x66EB
    ST [0x8151],R0 ; main.c:588      ST [c_7472616E736974696F6E+0],R0
.org 0x66EF
    CALL 0x107C ; main.c:589      CALL c_67616D655F636C6F636B
.org 0x66F2
    LDI R1,0x00 ; main.c:590      LDI R1,0
.org 0x66F5
    STXI [RP3+5],R0 ; main.c:591      STXI [RP3+5],R0
.org 0x66F8
    JMP 0x6991 ; main.c:592      JMP L_75
.org 0x66FB
    JR +54 ; main.c:594      JR L_96
.org 0x66FD
    LDI16 RP0,0x0005 ; main.c:597      LDI16 RP0,0x0005
.org 0x6701
    LDI R1,0x00 ; main.c:598      LDI R1,0
.org 0x6704
    ST [0x8149],R0 ; main.c:599      ST [c_6D6F6465+0],R0
.org 0x6708
    LDI16 RP0,0x0000 ; main.c:600      LDI16 RP0,0x0000
.org 0x670C
    LDI R1,0x00 ; main.c:601      LDI R1,0
.org 0x670F
    STXI [RP3+2],R0 ; main.c:602      STXI [RP3+2],R0
.org 0x6712
    CALL 0x477E ; main.c:603      CALL c_67726170686963735F6672616D65
.org 0x6715
    CALL 0x4D04 ; main.c:604      CALL c_67726170686963735F737461747573
.org 0x6718
    LDI16 RP0,0x6A84 ; main.c:605      LDI16 RP0,str_2
.org 0x671C
    PUSH16 RP0 ; main.c:606      PUSH16 RP0
.org 0x671E
    LDI16 RP0,0x6A8D ; main.c:607      LDI16 RP0,str_3
.org 0x6722
    PUSH16 RP0 ; main.c:608      PUSH16 RP0
.org 0x6724
    CALL 0x4F4E ; main.c:609      CALL c_67726170686963735F6D657373616765
.org 0x6727
    ADJSP +4 ; main.c:610      ADJSP +4
.org 0x6729
    LDI16 RP0,0x0001 ; main.c:611      LDI16 RP0,0x0001
.org 0x672D
    LDI R1,0x00 ; main.c:612      LDI R1,0
.org 0x6730
    STXI [RP3+2],R0 ; main.c:613      STXI [RP3+2],R0
.org 0x6733
    JMP 0x698E ; main.c:618      JMP L_87
.org 0x6736
    LD R0,[0x8149] ; main.c:621      LD R0,[c_6D6F6465]
.org 0x673A
    LDI R1,0x00 ; main.c:622      LDI R1,0
.org 0x673D
    LDI16 RP1,0x0002 ; main.c:623      LDI16 RP1,0x0002
.org 0x6741
    CMP16 RP0,RP1 ; main.c:624      CMP16 RP0,RP1
.org 0x6743
    BEQ +3 ; main.c:625      BEQ +3
.org 0x6745
    JMP 0x6853 ; main.c:626      JMP L_99
.org 0x6748
    LDXI R0,[RP3+3] ; main.c:628      LDXI R0,[RP3+3]
.org 0x674B
    LDI R1,0x00 ; main.c:629      LDI R1,0
.org 0x674E
    LDI16 RP1,0x001E ; main.c:630      LDI16 RP1,0x001E
.org 0x6752
    CMP16 RP0,RP1 ; main.c:631      CMP16 RP0,RP1
.org 0x6754
    BGE +107 ; main.c:632      BGE L_102
.org 0x6756
    CALL 0x245E ; main.c:634      CALL c_656666656374735F73746570
.org 0x6759
    LDXI R0,[RP3+3] ; main.c:636      LDXI R0,[RP3+3]
.org 0x675C
    LDI R1,0x00 ; main.c:637      LDI R1,0
.org 0x675F
    LDI16 RP1,0x0008 ; main.c:638      LDI16 RP1,0x0008
.org 0x6763
    CMP16 RP0,RP1 ; main.c:639      CMP16 RP0,RP1
.org 0x6765
    BNE +14 ; main.c:640      BNE L_105
.org 0x6767
    LDI16 RP0,0x0008 ; main.c:642      LDI16 RP0,0x0008
.org 0x676B
    LDI R1,0x00 ; main.c:643      LDI R1,0
.org 0x676E
    PUSH16 RP0 ; main.c:644      PUSH16 RP0
.org 0x6770
    CALL 0x116C ; main.c:645      CALL c_6D757369635F736678
.org 0x6773
    ADJSP +2 ; main.c:646      ADJSP +2
.org 0x6775
    LDXI R0,[RP3+3] ; main.c:648      LDXI R0,[RP3+3]
.org 0x6778
    LDI R1,0x00 ; main.c:649      LDI R1,0
.org 0x677B
    LDI16 RP1,0x0010 ; main.c:650      LDI16 RP1,0x0010
.org 0x677F
    CMP16 RP0,RP1 ; main.c:651      CMP16 RP0,RP1
.org 0x6781
    BNE +14 ; main.c:652      BNE L_107
.org 0x6783
    LDI16 RP0,0x0009 ; main.c:654      LDI16 RP0,0x0009
.org 0x6787
    LDI R1,0x00 ; main.c:655      LDI R1,0
.org 0x678A
    PUSH16 RP0 ; main.c:656      PUSH16 RP0
.org 0x678C
    CALL 0x116C ; main.c:657      CALL c_6D757369635F736678
.org 0x678F
    ADJSP +2 ; main.c:658      ADJSP +2
.org 0x6791
    LDXI R0,[RP3+3] ; main.c:660      LDXI R0,[RP3+3]
.org 0x6794
    LDI R1,0x00 ; main.c:661      LDI R1,0
.org 0x6797
    LDI16 RP1,0x0018 ; main.c:662      LDI16 RP1,0x0018
.org 0x679B
    CMP16 RP0,RP1 ; main.c:663      CMP16 RP0,RP1
.org 0x679D
    BNE +14 ; main.c:664      BNE L_109
.org 0x679F
    LDI16 RP0,0x000A ; main.c:666      LDI16 RP0,0x000A
.org 0x67A3
    LDI R1,0x00 ; main.c:667      LDI R1,0
.org 0x67A6
    PUSH16 RP0 ; main.c:668      PUSH16 RP0
.org 0x67A8
    CALL 0x116C ; main.c:669      CALL c_6D757369635F736678
.org 0x67AB
    ADJSP +2 ; main.c:670      ADJSP +2
.org 0x67AD
    LDXI R0,[RP3+3] ; main.c:672      LDXI R0,[RP3+3]
.org 0x67B0
    LDI R1,0x00 ; main.c:673      LDI R1,0
.org 0x67B3
    MOV16 RP2,RP0 ; main.c:674      MOV16 RP2,RP0
.org 0x67B5
    INC16 RP0 ; main.c:675      INC16 RP0
.org 0x67B7
    LDI R1,0x00 ; main.c:676      LDI R1,0
.org 0x67BA
    STXI [RP3+3],R0 ; main.c:677      STXI [RP3+3],R0
.org 0x67BD
    MOV16 RP0,RP2 ; main.c:678      MOV16 RP0,RP2
.org 0x67BF
    JR +53 ; main.c:680      JR L_103
.org 0x67C1
    LDXI R0,[RP3+2] ; main.c:683      LDXI R0,[RP3+2]
.org 0x67C4
    LDI R1,0x00 ; main.c:684      LDI R1,0
.org 0x67C7
    OR R0,R1 ; main.c:685      OR R0,R1
.org 0x67C9
    LDI16 RP0,0x0000 ; main.c:686      LDI16 RP0,0
.org 0x67CD
    BNE +2 ; main.c:687      BNE +2
.org 0x67CF
    INC16 RP0 ; main.c:688      INC16 RP0
.org 0x67D1
    OR R0,R1 ; main.c:689      OR R0,R1
.org 0x67D3
    BEQ +33 ; main.c:690      BEQ L_111
.org 0x67D5
    CALL 0x477E ; main.c:692      CALL c_67726170686963735F6672616D65
.org 0x67D8
    CALL 0x4D04 ; main.c:693      CALL c_67726170686963735F737461747573
.org 0x67DB
    LDI16 RP0,0x6AA3 ; main.c:694      LDI16 RP0,str_4
.org 0x67DF
    PUSH16 RP0 ; main.c:695      PUSH16 RP0
.org 0x67E1
    LDI16 RP0,0x6AAD ; main.c:696      LDI16 RP0,str_5
.org 0x67E5
    PUSH16 RP0 ; main.c:697      PUSH16 RP0
.org 0x67E7
    CALL 0x4F4E ; main.c:698      CALL c_67726170686963735F6D657373616765
.org 0x67EA
    ADJSP +4 ; main.c:699      ADJSP +4
.org 0x67EC
    LDI16 RP0,0x0001 ; main.c:700      LDI16 RP0,0x0001
.org 0x67F0
    LDI R1,0x00 ; main.c:701      LDI R1,0
.org 0x67F3
    STXI [RP3+2],R0 ; main.c:702      STXI [RP3+2],R0
.org 0x67F6
    LDXI R0,[RP3+2] ; main.c:707      LDXI R0,[RP3+2]
.org 0x67F9
    LDI R1,0x00 ; main.c:708      LDI R1,0
.org 0x67FC
    OR R0,R1 ; main.c:709      OR R0,R1
.org 0x67FE
    BEQ +21 ; main.c:710      BEQ L_116
.org 0x6800
    LDXI16 RP0,[RP3+0] ; main.c:712      LDXI16 RP0,[RP3+0]
.org 0x6803
    LDI R0,0x00 ; main.c:713      LDI R0,0
.org 0x6806
    ANDI R1,0x01 ; main.c:714      ANDI R1,1
.org 0x6809
    OR R0,R1 ; main.c:715      OR R0,R1
.org 0x680B
    LDI16 RP0,0x0000 ; main.c:716      LDI16 RP0,0
.org 0x680F
    BEQ +2 ; main.c:717      BEQ +2
.org 0x6811
    INC16 RP0 ; main.c:718      INC16 RP0
.org 0x6813
    JR +4 ; main.c:719      JR L_117
.org 0x6815
    LDI16 RP0,0x0000 ; main.c:721      LDI16 RP0,0
.org 0x6819
    OR R0,R1 ; main.c:723      OR R0,R1
.org 0x681B
    BEQ +51 ; main.c:724      BEQ L_114
.org 0x681D
    CALL 0x0F91 ; main.c:726      CALL c_61686E385F746578745F7265736574
.org 0x6820
    CALL 0x45F7 ; main.c:727      CALL c_67726170686963735F696E6974
.org 0x6823
    CALL 0x6AEB ; main.c:728      CALL c_67616D655F6E6577
.org 0x6826
    LDI16 RP0,0x0000 ; main.c:729      LDI16 RP0,0x0000
.org 0x682A
    LDI R1,0x00 ; main.c:730      LDI R1,0
.org 0x682D
    STXI [RP3+2],R0 ; main.c:731      STXI [RP3+2],R0
.org 0x6830
    LDI16 RP0,0x0000 ; main.c:732      LDI16 RP0,0x0000
.org 0x6834
    LDI R1,0x00 ; main.c:733      LDI R1,0
.org 0x6837
    STXI [RP3+3],R0 ; main.c:734      STXI [RP3+3],R0
.org 0x683A
    LDI16 RP0,0x0000 ; main.c:735      LDI16 RP0,0x0000
.org 0x683E
    LDI R1,0x00 ; main.c:736      LDI R1,0
.org 0x6841
    STXI [RP3+4],R0 ; main.c:737      STXI [RP3+4],R0
.org 0x6844
    CALL 0x107C ; main.c:738      CALL c_67616D655F636C6F636B
.org 0x6847
    LDI R1,0x00 ; main.c:739      LDI R1,0
.org 0x684A
    STXI [RP3+5],R0 ; main.c:740      STXI [RP3+5],R0
.org 0x684D
    JMP 0x6991 ; main.c:741      JMP L_75
.org 0x6850
    JMP 0x698E ; main.c:745      JMP L_100
.org 0x6853
    LD R0,[0x8149] ; main.c:748      LD R0,[c_6D6F6465]
.org 0x6857
    LDI R1,0x00 ; main.c:749      LDI R1,0
.org 0x685A
    LDI16 RP1,0x0004 ; main.c:750      LDI16 RP1,0x0004
.org 0x685E
    CMP16 RP0,RP1 ; main.c:751      CMP16 RP0,RP1
.org 0x6860
    BEQ +3 ; main.c:752      BEQ +3
.org 0x6862
    JMP 0x68F4 ; main.c:753      JMP L_119
.org 0x6865
    CALL 0x245E ; main.c:755      CALL c_656666656374735F73746570
.org 0x6868
    LD R0,[0x8151] ; main.c:756      LD R0,[c_7472616E736974696F6E]
.org 0x686C
    LDI R1,0x00 ; main.c:757      LDI R1,0
.org 0x686F
    OR R0,R1 ; main.c:758      OR R0,R1
.org 0x6871
    BEQ +20 ; main.c:759      BEQ L_122
.org 0x6873
    LD R0,[0x8151] ; main.c:761      LD R0,[c_7472616E736974696F6E]
.org 0x6877
    LDI R1,0x00 ; main.c:762      LDI R1,0
.org 0x687A
    MOV16 RP2,RP0 ; main.c:763      MOV16 RP2,RP0
.org 0x687C
    DEC16 RP0 ; main.c:764      DEC16 RP0
.org 0x687E
    LDI R1,0x00 ; main.c:765      LDI R1,0
.org 0x6881
    ST [0x8151],R0 ; main.c:766      ST [c_7472616E736974696F6E+0],R0
.org 0x6885
    MOV16 RP0,RP2 ; main.c:767      MOV16 RP0,RP2
.org 0x6887
    LD R0,[0x8151] ; main.c:770      LD R0,[c_7472616E736974696F6E]
.org 0x688B
    LDI R1,0x00 ; main.c:771      LDI R1,0
.org 0x688E
    OR R0,R1 ; main.c:772      OR R0,R1
.org 0x6890
    LDI16 RP0,0x0000 ; main.c:773      LDI16 RP0,0
.org 0x6894
    BNE +2 ; main.c:774      BNE +2
.org 0x6896
    INC16 RP0 ; main.c:775      INC16 RP0
.org 0x6898
    OR R0,R1 ; main.c:776      OR R0,R1
.org 0x689A
    BEQ +85 ; main.c:777      BEQ L_124
.org 0x689C
    LD R0,[0x8146] ; main.c:779      LD R0,[c_6C6576656C]
.org 0x68A0
    LDI R1,0x00 ; main.c:780      LDI R1,0
.org 0x68A3
    LDI16 RP1,0x0063 ; main.c:781      LDI16 RP1,0x0063
.org 0x68A7
    CMP16 RP0,RP1 ; main.c:782      CMP16 RP0,RP1
.org 0x68A9
    BGE +20 ; main.c:783      BGE L_127
.org 0x68AB
    LD R0,[0x8146] ; main.c:785      LD R0,[c_6C6576656C]
.org 0x68AF
    LDI R1,0x00 ; main.c:786      LDI R1,0
.org 0x68B2
    MOV16 RP2,RP0 ; main.c:787      MOV16 RP2,RP0
.org 0x68B4
    INC16 RP0 ; main.c:788      INC16 RP0
.org 0x68B6
    LDI R1,0x00 ; main.c:789      LDI R1,0
.org 0x68B9
    ST [0x8146],R0 ; main.c:790      ST [c_6C6576656C+0],R0
.org 0x68BD
    MOV16 RP0,RP2 ; main.c:791      MOV16 RP0,RP2
.org 0x68BF
    CALL 0x6AF5 ; main.c:793      CALL c_67616D655F6C6576656C
.org 0x68C2
    LDI16 RP0,0x0001 ; main.c:794      LDI16 RP0,0x0001
.org 0x68C6
    LDI R1,0x00 ; main.c:795      LDI R1,0
.org 0x68C9
    ST [0x8149],R0 ; main.c:796      ST [c_6D6F6465+0],R0
.org 0x68CD
    LDI16 RP0,0x0005 ; main.c:797      LDI16 RP0,0x0005
.org 0x68D1
    LDI R1,0x00 ; main.c:798      LDI R1,0
.org 0x68D4
    PUSH16 RP0 ; main.c:799      PUSH16 RP0
.org 0x68D6
    CALL 0x116C ; main.c:800      CALL c_6D757369635F736678
.org 0x68D9
    ADJSP +2 ; main.c:801      ADJSP +2
.org 0x68DB
    LDI16 RP0,0x0001 ; main.c:802      LDI16 RP0,0x0001
.org 0x68DF
    LDI R1,0x00 ; main.c:803      LDI R1,0
.org 0x68E2
    STXI [RP3+4],R0 ; main.c:804      STXI [RP3+4],R0
.org 0x68E5
    CALL 0x107C ; main.c:805      CALL c_67616D655F636C6F636B
.org 0x68E8
    LDI R1,0x00 ; main.c:806      LDI R1,0
.org 0x68EB
    STXI [RP3+5],R0 ; main.c:807      STXI [RP3+5],R0
.org 0x68EE
    JMP 0x6991 ; main.c:808      JMP L_75
.org 0x68F1
    JMP 0x698E ; main.c:812      JMP L_120
.org 0x68F4
    LDXI R0,[RP3+4] ; main.c:815      LDXI R0,[RP3+4]
.org 0x68F7
    LDI R1,0x00 ; main.c:816      LDI R1,0
.org 0x68FA
    OR R0,R1 ; main.c:817      OR R0,R1
.org 0x68FC
    BEQ +35 ; main.c:818      BEQ L_132
.org 0x68FE
    LD R0,[0x8151] ; main.c:820      LD R0,[c_7472616E736974696F6E]
.org 0x6902
    LDI R1,0x00 ; main.c:821      LDI R1,0
.org 0x6905
    LDI16 RP1,0x0041 ; main.c:822      LDI16 RP1,0x0041
.org 0x6909
    CMP16 RP0,RP1 ; main.c:823      CMP16 RP0,RP1
.org 0x690B
    LDI16 RP0,0x0001 ; main.c:824      LDI16 RP0,1
.org 0x690F
    BEQ +4 ; main.c:825      BEQ +4
.org 0x6911
    LDI16 RP0,0x0000 ; main.c:826      LDI16 RP0,0
.org 0x6915
    OR R0,R1 ; main.c:827      OR R0,R1
.org 0x6917
    LDI16 RP0,0x0000 ; main.c:828      LDI16 RP0,0
.org 0x691B
    BEQ +2 ; main.c:829      BEQ +2
.org 0x691D
    INC16 RP0 ; main.c:830      INC16 RP0
.org 0x691F
    JR +4 ; main.c:831      JR L_133
.org 0x6921
    LDI16 RP0,0x0000 ; main.c:833      LDI16 RP0,0
.org 0x6925
    OR R0,R1 ; main.c:835      OR R0,R1
.org 0x6927
    BEQ +14 ; main.c:836      BEQ L_130
.org 0x6929
    LDI16 RP0,0x0006 ; main.c:838      LDI16 RP0,0x0006
.org 0x692D
    LDI R1,0x00 ; main.c:839      LDI R1,0
.org 0x6930
    PUSH16 RP0 ; main.c:840      PUSH16 RP0
.org 0x6932
    CALL 0x116C ; main.c:841      CALL c_6D757369635F736678
.org 0x6935
    ADJSP +2 ; main.c:842      ADJSP +2
.org 0x6937
    LDXI R0,[RP3+4] ; main.c:845      LDXI R0,[RP3+4]
.org 0x693A
    LDI R1,0x00 ; main.c:846      LDI R1,0
.org 0x693D
    OR R0,R1 ; main.c:847      OR R0,R1
.org 0x693F
    BEQ +35 ; main.c:848      BEQ L_136
.org 0x6941
    LD R0,[0x8151] ; main.c:850      LD R0,[c_7472616E736974696F6E]
.org 0x6945
    LDI R1,0x00 ; main.c:851      LDI R1,0
.org 0x6948
    LDI16 RP1,0x0037 ; main.c:852      LDI16 RP1,0x0037
.org 0x694C
    CMP16 RP0,RP1 ; main.c:853      CMP16 RP0,RP1
.org 0x694E
    LDI16 RP0,0x0001 ; main.c:854      LDI16 RP0,1
.org 0x6952
    BEQ +4 ; main.c:855      BEQ +4
.org 0x6954
    LDI16 RP0,0x0000 ; main.c:856      LDI16 RP0,0
.org 0x6958
    OR R0,R1 ; main.c:857      OR R0,R1
.org 0x695A
    LDI16 RP0,0x0000 ; main.c:858      LDI16 RP0,0
.org 0x695E
    BEQ +2 ; main.c:859      BEQ +2
.org 0x6960
    INC16 RP0 ; main.c:860      INC16 RP0
.org 0x6962
    JR +4 ; main.c:861      JR L_137
.org 0x6964
    LDI16 RP0,0x0000 ; main.c:863      LDI16 RP0,0
.org 0x6968
    OR R0,R1 ; main.c:865      OR R0,R1
.org 0x696A
    BEQ +24 ; main.c:866      BEQ L_134
.org 0x696C
    LDI16 RP0,0x0007 ; main.c:868      LDI16 RP0,0x0007
.org 0x6970
    LDI R1,0x00 ; main.c:869      LDI R1,0
.org 0x6973
    PUSH16 RP0 ; main.c:870      PUSH16 RP0
.org 0x6975
    CALL 0x116C ; main.c:871      CALL c_6D757369635F736678
.org 0x6978
    ADJSP +2 ; main.c:872      ADJSP +2
.org 0x697A
    LDI16 RP0,0x0000 ; main.c:873      LDI16 RP0,0x0000
.org 0x697E
    LDI R1,0x00 ; main.c:874      LDI R1,0
.org 0x6981
    STXI [RP3+4],R0 ; main.c:875      STXI [RP3+4],R0
.org 0x6984
    LDXI16 RP0,[RP3+0] ; main.c:879      LDXI16 RP0,[RP3+0]
.org 0x6987
    PUSH16 RP0 ; main.c:880      PUSH16 RP0
.org 0x6989
    CALL 0x2A41 ; main.c:881      CALL c_67616D655F73746570
.org 0x698C
    ADJSP +2 ; main.c:882      ADJSP +2
.org 0x698E
    JMP 0x6588 ; main.c:891      JMP L_73
.org 0x6991
    LDXI R0,[RP3+2] ; main.c:895      LDXI R0,[RP3+2]
.org 0x6994
    LDI R1,0x00 ; main.c:896      LDI R1,0
.org 0x6997
    OR R0,R1 ; main.c:897      OR R0,R1
.org 0x6999
    LDI16 RP0,0x0000 ; main.c:898      LDI16 RP0,0
.org 0x699D
    BNE +2 ; main.c:899      BNE +2
.org 0x699F
    INC16 RP0 ; main.c:900      INC16 RP0
.org 0x69A1
    OR R0,R1 ; main.c:901      OR R0,R1
.org 0x69A3
    BEQ +70 ; main.c:902      BEQ L_139
.org 0x69A5
    CALL 0x477E ; main.c:904      CALL c_67726170686963735F6672616D65
.org 0x69A8
    CALL 0x4D04 ; main.c:905      CALL c_67726170686963735F737461747573
.org 0x69AB
    LD R0,[0x8149] ; main.c:906      LD R0,[c_6D6F6465]
.org 0x69AF
    LDI R1,0x00 ; main.c:907      LDI R1,0
.org 0x69B2
    LDI16 RP1,0x0001 ; main.c:908      LDI16 RP1,0x0001
.org 0x69B6
    CMP16 RP0,RP1 ; main.c:909      CMP16 RP0,RP1
.org 0x69B8
    BNE +35 ; main.c:910      BNE L_142
.org 0x69BA
    LD R0,[0x8151] ; main.c:912      LD R0,[c_7472616E736974696F6E]
.org 0x69BE
    LDI R1,0x00 ; main.c:913      LDI R1,0
.org 0x69C1
    LDI16 RP1,0x0000 ; main.c:914      LDI16 RP1,0x0000
.org 0x69C5
    CMP16 RP0,RP1 ; main.c:915      CMP16 RP0,RP1
.org 0x69C7
    LDI16 RP0,0x0001 ; main.c:916      LDI16 RP0,1
.org 0x69CB
    BNE +4 ; main.c:917      BNE +4
.org 0x69CD
    LDI16 RP0,0x0000 ; main.c:918      LDI16 RP0,0
.org 0x69D1
    OR R0,R1 ; main.c:919      OR R0,R1
.org 0x69D3
    LDI16 RP0,0x0000 ; main.c:920      LDI16 RP0,0
.org 0x69D7
    BEQ +2 ; main.c:921      BEQ +2
.org 0x69D9
    INC16 RP0 ; main.c:922      INC16 RP0
.org 0x69DB
    JR +4 ; main.c:923      JR L_143
.org 0x69DD
    LDI16 RP0,0x0000 ; main.c:925      LDI16 RP0,0
.org 0x69E1
    LDI R1,0x00 ; main.c:927      LDI R1,0
.org 0x69E4
    PUSH16 RP0 ; main.c:928      PUSH16 RP0
.org 0x69E6
    CALL 0x4728 ; main.c:929      CALL c_67726170686963735F6C6576656C5F62616E6E6572
.org 0x69E9
    ADJSP +2 ; main.c:930      ADJSP +2
.org 0x69EB
    JMP 0x6503 ; main.c:936      JMP L_62
.org 0x69EE
    CALL 0x1100 ; main.c:940      CALL c_6D757369635F73687574646F776E
.org 0x69F1
    CALL 0x0F91 ; main.c:941      CALL c_61686E385F746578745F7265736574
.org 0x69F4
    LDI16 RP0,0x0000 ; main.c:942      LDI16 RP0,0x0000
.org 0x69F8
    JR +4 ; main.c:943      JR L_36
.org 0x69FA
    LDI16 RP0,0x0000 ; main.c:945      LDI16 RP0,0
.org 0x69FE
    LDI16 RP1,0x000C ; main.c:947      LDI16 RP1,12
.org 0x6A02
    ADD16 RP3,RP1 ; main.c:948      ADD16 RP3,RP1
.org 0x6A04
    RET ; main.c:949      RET
.org 0x6A05
    HALT ; main.c:951      HALT
.org 0x6A06
    JR -3 ; main.c:952      JR __frame_fault
.org 0x6A08
    PUSH16 RP3 ; main.c:957      PUSH16 RP3
.org 0x6A0A
    LDI R7,0x00 ; main.c:958      LDI R7,0
.org 0x6A0D
    TEST R1,R1 ; main.c:959      TEST R1,R1
.org 0x6A0F
    BPL +9 ; main.c:960      BPL __div_rhs
.org 0x6A11
    NOT R0 ; main.c:961      NOT R0
.org 0x6A13
    NOT R1 ; main.c:962      NOT R1
.org 0x6A15
    INC16 RP0 ; main.c:963      INC16 RP0
.org 0x6A17
    LDI R7,0x03 ; main.c:964      LDI R7,3
.org 0x6A1A
    TEST R3,R3 ; main.c:966      TEST R3,R3
.org 0x6A1C
    BPL +16 ; main.c:967      BPL __div_run
.org 0x6A1E
    NOT R2 ; main.c:968      NOT R2
.org 0x6A20
    NOT R3 ; main.c:969      NOT R3
.org 0x6A22
    INC16 RP1 ; main.c:970      INC16 RP1
.org 0x6A24
    XORI R7,0x01 ; main.c:971      XORI R7,1
.org 0x6A27
    JR +5 ; main.c:972      JR __div_run
.org 0x6A29
    PUSH16 RP3 ; main.c:974      PUSH16 RP3
.org 0x6A2B
    LDI R7,0x00 ; main.c:975      LDI R7,0
.org 0x6A2E
    MOV R6,R2 ; main.c:977      MOV R6,R2
.org 0x6A30
    OR R6,R3 ; main.c:978      OR R6,R3
.org 0x6A32
    BEQ +46 ; main.c:979      BEQ __div_zero
.org 0x6A34
    LDI R6,0x10 ; main.c:980      LDI R6,16
.org 0x6A37
    LDI16 RP2,0x0000 ; main.c:981      LDI16 RP2,0
.org 0x6A3B
    ADD16 RP0,RP0 ; main.c:983      ADD16 RP0,RP0
.org 0x6A3D
    ADC16 RP2,RP2 ; main.c:984      ADC16 RP2,RP2
.org 0x6A3F
    CMP16 RP2,RP1 ; main.c:985      CMP16 RP2,RP1
.org 0x6A41
    BLO +4 ; main.c:986      BLO __div_next
.org 0x6A43
    SUB16 RP2,RP1 ; main.c:987      SUB16 RP2,RP1
.org 0x6A45
    INC16 RP0 ; main.c:988      INC16 RP0
.org 0x6A47
    DEC R6 ; main.c:990      DEC R6
.org 0x6A49
    BNE -16 ; main.c:991      BNE __div_loop
.org 0x6A4B
    SHR R7 ; main.c:992      SHR R7
.org 0x6A4D
    BCC +6 ; main.c:993      BCC __div_sign_r
.org 0x6A4F
    NOT R0 ; main.c:994      NOT R0
.org 0x6A51
    NOT R1 ; main.c:995      NOT R1
.org 0x6A53
    INC16 RP0 ; main.c:996      INC16 RP0
.org 0x6A55
    SHR R7 ; main.c:998      SHR R7
.org 0x6A57
    BCC +6 ; main.c:999      BCC __div_done
.org 0x6A59
    NOT R4 ; main.c:1000      NOT R4
.org 0x6A5B
    NOT R5 ; main.c:1001      NOT R5
.org 0x6A5D
    INC16 RP2 ; main.c:1002      INC16 RP2
.org 0x6A5F
    POP16 RP3 ; main.c:1004      POP16 RP3
.org 0x6A61
    RET ; main.c:1005      RET
.org 0x6A62
    HALT ; main.c:1007      HALT
.org 0x6A63
    JR -3 ; main.c:1008      JR __div_zero
.org 0x6A65
    .byte 0x59,0x4F,0x55,0x20,0x57,0x49,0x4E,0x21,0x00
.org 0x6A6E
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x52,0x45
.org 0x6A7E
    .byte 0x53,0x54,0x41,0x52,0x54,0x00
.org 0x6A84
    .byte 0x59,0x4F,0x55,0x20,0x57,0x49,0x4E,0x21,0x00
.org 0x6A8D
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x52,0x45
.org 0x6A9D
    .byte 0x53,0x54,0x41,0x52,0x54,0x00
.org 0x6AA3
    .byte 0x47,0x41,0x4D,0x45,0x20,0x4F,0x56,0x45,0x52,0x00
.org 0x6AAD
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x46,0x49,0x52,0x45,0x20,0x54,0x4F,0x20,0x52,0x45
.org 0x6ABD
    .byte 0x53,0x54,0x41,0x52,0x54,0x00
.org 0x6AC3
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:4   LDI16 RP0,57344
.org 0x6AC7
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x6ACA
    JMP 0x6B1D ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x6ACD
    LDI16 RP0,0xE425 ; __overlay_dispatch.asm:9   LDI16 RP0,58405
.org 0x6AD1
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x6AD4
    JMP 0x6B1D ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x6AD7
    LDI16 RP0,0xEA9C ; __overlay_dispatch.asm:14   LDI16 RP0,60060
.org 0x6ADB
    LDI R4,0x70 ; __overlay_dispatch.asm:15   LDI R4,112
.org 0x6ADE
    JMP 0x6B1D ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x6AE1
    LDI16 RP0,0xE28C ; __overlay_dispatch.asm:19   LDI16 RP0,57996
.org 0x6AE5
    LDI R4,0x71 ; __overlay_dispatch.asm:20   LDI R4,113
.org 0x6AE8
    JMP 0x6B1D ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x6AEB
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:24   LDI16 RP0,57345
.org 0x6AEF
    LDI R4,0x72 ; __overlay_dispatch.asm:25   LDI R4,114
.org 0x6AF2
    JMP 0x6B1D ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x6AF5
    LDI16 RP0,0xE075 ; __overlay_dispatch.asm:29   LDI16 RP0,57461
.org 0x6AF9
    LDI R4,0x72 ; __overlay_dispatch.asm:30   LDI R4,114
.org 0x6AFC
    JMP 0x6B1D ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x6AFF
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:34   LDI16 RP0,57344
.org 0x6B03
    LDI R4,0x73 ; __overlay_dispatch.asm:35   LDI R4,115
.org 0x6B06
    JMP 0x6B1D ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x6B09
    LDI16 RP0,0xE206 ; __overlay_dispatch.asm:39   LDI16 RP0,57862
.org 0x6B0D
    LDI R4,0x73 ; __overlay_dispatch.asm:40   LDI R4,115
.org 0x6B10
    JMP 0x6B1D ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x6B13
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:44   LDI16 RP0,57345
.org 0x6B17
    LDI R4,0x74 ; __overlay_dispatch.asm:45   LDI R4,116
.org 0x6B1A
    JMP 0x6B1D ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x6B1D
    POP16 RP1 ; __overlay_dispatch.asm:52      POP16 RP1
.org 0x6B1F
    PUSH16 RP0 ; __overlay_dispatch.asm:53      PUSH16 RP0
.org 0x6B21
    PUSH16 RP2 ; __overlay_dispatch.asm:54      PUSH16 RP2
.org 0x6B23
    LD R0,[0x86D8] ; __overlay_dispatch.asm:55      LD R0,[__ovl_depth]
.org 0x6B27
    LDI R1,0x10 ; __overlay_dispatch.asm:56      LDI R1,16
.org 0x6B2A
    CMP R0,R1 ; __overlay_dispatch.asm:57      CMP R0,R1
.org 0x6B2C
    BLO +3 ; __overlay_dispatch.asm:58      BLO __ovl_room
.org 0x6B2E
    JMP 0x6B8F ; __overlay_dispatch.asm:59      JMP __ovl_fault
.org 0x6B31
    LDI R1,0x00 ; __overlay_dispatch.asm:61      LDI R1,0
.org 0x6B34
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:62      ADD16 RP0,RP0
.org 0x6B36
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:63      ADD16 RP0,RP0
.org 0x6B38
    LDI16 RP2,0x86D9 ; __overlay_dispatch.asm:64      LDI16 RP2,__ovl_records
.org 0x6B3C
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:65      ADD16 RP0,RP2
.org 0x6B3E
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:66      STX16 [RP0],RP1
.org 0x6B40
    INC16 RP0 ; __overlay_dispatch.asm:67      INC16 RP0
.org 0x6B42
    INC16 RP0 ; __overlay_dispatch.asm:68      INC16 RP0
.org 0x6B44
    LD R4,[0xF000] ; __overlay_dispatch.asm:69      LD R4,[0xF000]
.org 0x6B48
    STX [RP0],R4 ; __overlay_dispatch.asm:70      STX [RP0],R4
.org 0x6B4A
    LD R0,[0x86D8] ; __overlay_dispatch.asm:71      LD R0,[__ovl_depth]
.org 0x6B4E
    INC R0 ; __overlay_dispatch.asm:72      INC R0
.org 0x6B50
    ST [0x86D8],R0 ; __overlay_dispatch.asm:73      ST [__ovl_depth],R0
.org 0x6B54
    POP16 RP2 ; __overlay_dispatch.asm:74      POP16 RP2
.org 0x6B56
    ST [0xF000],R4 ; __overlay_dispatch.asm:75      ST [0xF000],R4
.org 0x6B5A
    POP16 RP0 ; __overlay_dispatch.asm:76      POP16 RP0
.org 0x6B5C
    LDI16 RP1,0x6B65 ; __overlay_dispatch.asm:77      LDI16 RP1,__ovl_return
.org 0x6B60
    PUSH16 RP1 ; __overlay_dispatch.asm:78      PUSH16 RP1
.org 0x6B62
    PUSH16 RP0 ; __overlay_dispatch.asm:79      PUSH16 RP0
.org 0x6B64
    RET ; __overlay_dispatch.asm:80      RET
.org 0x6B65
    PUSH16 RP0 ; __overlay_dispatch.asm:82      PUSH16 RP0
.org 0x6B67
    LD R0,[0x86D8] ; __overlay_dispatch.asm:83      LD R0,[__ovl_depth]
.org 0x6B6B
    DEC R0 ; __overlay_dispatch.asm:84      DEC R0
.org 0x6B6D
    ST [0x86D8],R0 ; __overlay_dispatch.asm:85      ST [__ovl_depth],R0
.org 0x6B71
    LDI R1,0x00 ; __overlay_dispatch.asm:86      LDI R1,0
.org 0x6B74
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:87      ADD16 RP0,RP0
.org 0x6B76
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:88      ADD16 RP0,RP0
.org 0x6B78
    LDI16 RP2,0x86D9 ; __overlay_dispatch.asm:89      LDI16 RP2,__ovl_records
.org 0x6B7C
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:90      ADD16 RP0,RP2
.org 0x6B7E
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:91      LDX16 RP1,[RP0]
.org 0x6B80
    INC16 RP0 ; __overlay_dispatch.asm:92      INC16 RP0
.org 0x6B82
    INC16 RP0 ; __overlay_dispatch.asm:93      INC16 RP0
.org 0x6B84
    LDX R4,[RP0] ; __overlay_dispatch.asm:94      LDX R4,[RP0]
.org 0x6B86
    ST [0xF000],R4 ; __overlay_dispatch.asm:95      ST [0xF000],R4
.org 0x6B8A
    POP16 RP0 ; __overlay_dispatch.asm:96      POP16 RP0
.org 0x6B8C
    PUSH16 RP1 ; __overlay_dispatch.asm:97      PUSH16 RP1
.org 0x6B8E
    RET ; __overlay_dispatch.asm:98      RET
.org 0x6B8F
    DI ; __overlay_dispatch.asm:100      DI
.org 0x6B90
    HALT ; __overlay_dispatch.asm:101      HALT
.org 0x6B91
    JR -4 ; __overlay_dispatch.asm:102      JR __ovl_fault
.org 0x6B93
    RET ; ahn8_hal.c:9      RET
.org 0x6B94
    LDI16 RP1,0x0008 ; ahn8_hal.c:13      LDI16 RP1,8
.org 0x6B98
    SUB16 RP3,RP1 ; ahn8_hal.c:14      SUB16 RP3,RP1
.org 0x6B9A
    LDI16 RP1,0xA000 ; ahn8_hal.c:15      LDI16 RP1,0xA000
.org 0x6B9E
    CMP16 RP3,RP1 ; ahn8_hal.c:16      CMP16 RP3,RP1
.org 0x6BA0
    BHS +3 ; ahn8_hal.c:17      BHS +3
.org 0x6BA2
    JMP 0x6EDE ; ahn8_hal.c:18      JMP __frame_fault
.org 0x6BA5
    LDS16 RP0,[SP+2] ; ahn8_hal.c:19      LDS16 RP0,[SP+2]
.org 0x6BA8
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:20      STXI16 [RP3+0],RP0
.org 0x6BAB
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:23      LDXI16 RP0,[RP3+0]
.org 0x6BAE
    LDI16 RP1,0x0007 ; ahn8_hal.c:24      LDI16 RP1,0x0007
.org 0x6BB2
    CMP16 RP0,RP1 ; ahn8_hal.c:25      CMP16 RP0,RP1
.org 0x6BB4
    BLS +6 ; ahn8_hal.c:26      BLS L_4
.org 0x6BB6
    LDI16 RP0,0x0082 ; ahn8_hal.c:28      LDI16 RP0,0x0082
.org 0x6BBA
    JR +29 ; ahn8_hal.c:29      JR L_1
.org 0x6BBC
    LDI16 RP0,0xF100 ; ahn8_hal.c:32      LDI16 RP0,0xF100
.org 0x6BC0
    PUSH16 RP0 ; ahn8_hal.c:33      PUSH16 RP0
.org 0x6BC2
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:34      LDXI16 RP0,[RP3+0]
.org 0x6BC5
    LDI R1,0x00 ; ahn8_hal.c:35      LDI R1,0
.org 0x6BC8
    LDI R1,0x00 ; ahn8_hal.c:36      LDI R1,0
.org 0x6BCB
    POP16 RP1 ; ahn8_hal.c:37      POP16 RP1
.org 0x6BCD
    STX [RP1],R0 ; ahn8_hal.c:38      STX [RP1],R0
.org 0x6BCF
    LDI16 RP0,0x0000 ; ahn8_hal.c:39      LDI16 RP0,0x0000
.org 0x6BD3
    JR +4 ; ahn8_hal.c:40      JR L_1
.org 0x6BD5
    LDI16 RP0,0x0000 ; ahn8_hal.c:42      LDI16 RP0,0
.org 0x6BD9
    LDI16 RP1,0x0008 ; ahn8_hal.c:44      LDI16 RP1,8
.org 0x6BDD
    ADD16 RP3,RP1 ; ahn8_hal.c:45      ADD16 RP3,RP1
.org 0x6BDF
    RET ; ahn8_hal.c:46      RET
.org 0x6BE0
    LDI16 RP1,0x0008 ; ahn8_hal.c:50      LDI16 RP1,8
.org 0x6BE4
    SUB16 RP3,RP1 ; ahn8_hal.c:51      SUB16 RP3,RP1
.org 0x6BE6
    LDI16 RP1,0xA000 ; ahn8_hal.c:52      LDI16 RP1,0xA000
.org 0x6BEA
    CMP16 RP3,RP1 ; ahn8_hal.c:53      CMP16 RP3,RP1
.org 0x6BEC
    BHS +3 ; ahn8_hal.c:54      BHS +3
.org 0x6BEE
    JMP 0x6EDE ; ahn8_hal.c:55      JMP __frame_fault
.org 0x6BF1
    LDS16 RP0,[SP+6] ; ahn8_hal.c:56      LDS16 RP0,[SP+6]
.org 0x6BF4
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:57      STXI16 [RP3+0],RP0
.org 0x6BF7
    LDS16 RP0,[SP+4] ; ahn8_hal.c:58      LDS16 RP0,[SP+4]
.org 0x6BFA
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:59      STXI16 [RP3+2],RP0
.org 0x6BFD
    LDS16 RP0,[SP+2] ; ahn8_hal.c:60      LDS16 RP0,[SP+2]
.org 0x6C00
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:61      STXI16 [RP3+4],RP0
.org 0x6C03
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:65      LDXI16 RP0,[RP3+4]
.org 0x6C06
    OR R0,R1 ; ahn8_hal.c:66      OR R0,R1
.org 0x6C08
    BEQ +44 ; ahn8_hal.c:67      BEQ L_12
.org 0x6C0A
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:69      LDXI16 RP0,[RP3+4]
.org 0x6C0D
    DEC16 RP0 ; ahn8_hal.c:70      DEC16 RP0
.org 0x6C0F
    PUSH16 RP0 ; ahn8_hal.c:71      PUSH16 RP0
.org 0x6C11
    LDI16 RP0,0xFFFF ; ahn8_hal.c:72      LDI16 RP0,0xFFFF
.org 0x6C15
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:73      LDXI16 RP1,[RP3+0]
.org 0x6C18
    SUB16 RP0,RP1 ; ahn8_hal.c:74      SUB16 RP0,RP1
.org 0x6C1A
    MOV16 RP1,RP0 ; ahn8_hal.c:75      MOV16 RP1,RP0
.org 0x6C1C
    POP16 RP0 ; ahn8_hal.c:76      POP16 RP0
.org 0x6C1E
    CMP16 RP0,RP1 ; ahn8_hal.c:77      CMP16 RP0,RP1
.org 0x6C20
    LDI16 RP0,0x0001 ; ahn8_hal.c:78      LDI16 RP0,1
.org 0x6C24
    BHI +4 ; ahn8_hal.c:79      BHI +4
.org 0x6C26
    LDI16 RP0,0x0000 ; ahn8_hal.c:80      LDI16 RP0,0
.org 0x6C2A
    OR R0,R1 ; ahn8_hal.c:81      OR R0,R1
.org 0x6C2C
    LDI16 RP0,0x0000 ; ahn8_hal.c:82      LDI16 RP0,0
.org 0x6C30
    BEQ +2 ; ahn8_hal.c:83      BEQ +2
.org 0x6C32
    INC16 RP0 ; ahn8_hal.c:84      INC16 RP0
.org 0x6C34
    JR +4 ; ahn8_hal.c:85      JR L_13
.org 0x6C36
    LDI16 RP0,0x0000 ; ahn8_hal.c:87      LDI16 RP0,0
.org 0x6C3A
    OR R0,R1 ; ahn8_hal.c:89      OR R0,R1
.org 0x6C3C
    BEQ +6 ; ahn8_hal.c:90      BEQ L_10
.org 0x6C3E
    LDI16 RP0,0x0082 ; ahn8_hal.c:92      LDI16 RP0,0x0082
.org 0x6C42
    JR +73 ; ahn8_hal.c:93      JR L_6
.org 0x6C44
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:96      LDXI16 RP0,[RP3+0]
.org 0x6C47
    PUSH16 RP0 ; ahn8_hal.c:97      PUSH16 RP0
.org 0x6C49
    CALL 0x6E36 ; ahn8_hal.c:98      CALL fn_vaddr_35
.org 0x6C4C
    ADJSP +2 ; ahn8_hal.c:99      ADJSP +2
.org 0x6C4E
    LDI16 RP0,0x0000 ; ahn8_hal.c:101      LDI16 RP0,0x0000
.org 0x6C52
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:102      STXI16 [RP3+6],RP0
.org 0x6C55
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:104      LDXI16 RP0,[RP3+6]
.org 0x6C58
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:105      LDXI16 RP1,[RP3+4]
.org 0x6C5B
    CMP16 RP0,RP1 ; ahn8_hal.c:106      CMP16 RP0,RP1
.org 0x6C5D
    BHS +36 ; ahn8_hal.c:107      BHS L_17
.org 0x6C5F
    LDI16 RP0,0xF106 ; ahn8_hal.c:109      LDI16 RP0,0xF106
.org 0x6C63
    PUSH16 RP0 ; ahn8_hal.c:110      PUSH16 RP0
.org 0x6C65
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:111      LDXI16 RP0,[RP3+2]
.org 0x6C68
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:112      LDXI16 RP1,[RP3+6]
.org 0x6C6B
    ADD16 RP0,RP1 ; ahn8_hal.c:113      ADD16 RP0,RP1
.org 0x6C6D
    LDX R0,[RP0] ; ahn8_hal.c:114      LDX R0,[RP0]
.org 0x6C6F
    LDI R1,0x00 ; ahn8_hal.c:115      LDI R1,0
.org 0x6C72
    LDI R1,0x00 ; ahn8_hal.c:116      LDI R1,0
.org 0x6C75
    POP16 RP1 ; ahn8_hal.c:117      POP16 RP1
.org 0x6C77
    STX [RP1],R0 ; ahn8_hal.c:118      STX [RP1],R0
.org 0x6C79
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:120      LDXI16 RP0,[RP3+6]
.org 0x6C7C
    INC16 RP0 ; ahn8_hal.c:121      INC16 RP0
.org 0x6C7E
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:122      STXI16 [RP3+6],RP0
.org 0x6C81
    JR -46 ; ahn8_hal.c:123      JR L_15
.org 0x6C83
    LDI16 RP0,0x0000 ; ahn8_hal.c:127      LDI16 RP0,0x0000
.org 0x6C87
    JR +4 ; ahn8_hal.c:128      JR L_6
.org 0x6C89
    LDI16 RP0,0x0000 ; ahn8_hal.c:130      LDI16 RP0,0
.org 0x6C8D
    LDI16 RP1,0x0008 ; ahn8_hal.c:132      LDI16 RP1,8
.org 0x6C91
    ADD16 RP3,RP1 ; ahn8_hal.c:133      ADD16 RP3,RP1
.org 0x6C93
    RET ; ahn8_hal.c:134      RET
.org 0x6C94
    LDI16 RP1,0x0008 ; ahn8_hal.c:138      LDI16 RP1,8
.org 0x6C98
    SUB16 RP3,RP1 ; ahn8_hal.c:139      SUB16 RP3,RP1
.org 0x6C9A
    LDI16 RP1,0xA000 ; ahn8_hal.c:140      LDI16 RP1,0xA000
.org 0x6C9E
    CMP16 RP3,RP1 ; ahn8_hal.c:141      CMP16 RP3,RP1
.org 0x6CA0
    BHS +3 ; ahn8_hal.c:142      BHS +3
.org 0x6CA2
    JMP 0x6EDE ; ahn8_hal.c:143      JMP __frame_fault
.org 0x6CA5
    LDS16 RP0,[SP+4] ; ahn8_hal.c:144      LDS16 RP0,[SP+4]
.org 0x6CA8
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:145      STXI16 [RP3+0],RP0
.org 0x6CAB
    LDS16 RP0,[SP+2] ; ahn8_hal.c:146      LDS16 RP0,[SP+2]
.org 0x6CAE
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:147      STXI16 [RP3+2],RP0
.org 0x6CB1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:150      LDXI16 RP0,[RP3+0]
.org 0x6CB4
    LDI16 RP1,0x00FF ; ahn8_hal.c:151      LDI16 RP1,0x00FF
.org 0x6CB8
    CMP16 RP0,RP1 ; ahn8_hal.c:152      CMP16 RP0,RP1
.org 0x6CBA
    BHI +31 ; ahn8_hal.c:153      BHI L_23
.org 0x6CBC
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:155      LDXI16 RP0,[RP3+2]
.org 0x6CBF
    LDI16 RP1,0x0FFF ; ahn8_hal.c:156      LDI16 RP1,0x0FFF
.org 0x6CC3
    CMP16 RP0,RP1 ; ahn8_hal.c:157      CMP16 RP0,RP1
.org 0x6CC5
    LDI16 RP0,0x0001 ; ahn8_hal.c:158      LDI16 RP0,1
.org 0x6CC9
    BHI +4 ; ahn8_hal.c:159      BHI +4
.org 0x6CCB
    LDI16 RP0,0x0000 ; ahn8_hal.c:160      LDI16 RP0,0
.org 0x6CCF
    OR R0,R1 ; ahn8_hal.c:161      OR R0,R1
.org 0x6CD1
    LDI16 RP0,0x0000 ; ahn8_hal.c:162      LDI16 RP0,0
.org 0x6CD5
    BEQ +2 ; ahn8_hal.c:163      BEQ +2
.org 0x6CD7
    INC16 RP0 ; ahn8_hal.c:164      INC16 RP0
.org 0x6CD9
    JR +4 ; ahn8_hal.c:165      JR L_24
.org 0x6CDB
    LDI16 RP0,0x0001 ; ahn8_hal.c:167      LDI16 RP0,1
.org 0x6CDF
    OR R0,R1 ; ahn8_hal.c:169      OR R0,R1
.org 0x6CE1
    BEQ +6 ; ahn8_hal.c:170      BEQ L_21
.org 0x6CE3
    LDI16 RP0,0x0082 ; ahn8_hal.c:172      LDI16 RP0,0x0082
.org 0x6CE7
    JR +106 ; ahn8_hal.c:173      JR L_18
.org 0x6CE9
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:176      LDXI16 RP0,[RP3+0]
.org 0x6CEC
    SHL R0 ; ahn8_hal.c:177      SHL R0
.org 0x6CEE
    RCL R1 ; ahn8_hal.c:178      RCL R1
.org 0x6CF0
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:179      STXI16 [RP3+0],RP0
.org 0x6CF3
    LDI16 RP0,0xF110 ; ahn8_hal.c:181      LDI16 RP0,0xF110
.org 0x6CF7
    PUSH16 RP0 ; ahn8_hal.c:182      PUSH16 RP0
.org 0x6CF9
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:183      LDXI16 RP0,[RP3+0]
.org 0x6CFC
    LDI R1,0x00 ; ahn8_hal.c:184      LDI R1,0
.org 0x6CFF
    LDI R1,0x00 ; ahn8_hal.c:185      LDI R1,0
.org 0x6D02
    POP16 RP1 ; ahn8_hal.c:186      POP16 RP1
.org 0x6D04
    STX [RP1],R0 ; ahn8_hal.c:187      STX [RP1],R0
.org 0x6D06
    LDI16 RP0,0xF111 ; ahn8_hal.c:189      LDI16 RP0,0xF111
.org 0x6D0A
    PUSH16 RP0 ; ahn8_hal.c:190      PUSH16 RP0
.org 0x6D0C
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:191      LDXI16 RP0,[RP3+0]
.org 0x6D0F
    MOV R0,R1 ; ahn8_hal.c:192      MOV R0,R1
.org 0x6D11
    LDI R1,0x00 ; ahn8_hal.c:193      LDI R1,0
.org 0x6D14
    LDI R1,0x00 ; ahn8_hal.c:194      LDI R1,0
.org 0x6D17
    LDI R1,0x00 ; ahn8_hal.c:195      LDI R1,0
.org 0x6D1A
    POP16 RP1 ; ahn8_hal.c:196      POP16 RP1
.org 0x6D1C
    STX [RP1],R0 ; ahn8_hal.c:197      STX [RP1],R0
.org 0x6D1E
    LDI16 RP0,0xF112 ; ahn8_hal.c:199      LDI16 RP0,0xF112
.org 0x6D22
    PUSH16 RP0 ; ahn8_hal.c:200      PUSH16 RP0
.org 0x6D24
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:201      LDXI16 RP0,[RP3+2]
.org 0x6D27
    LDI R1,0x00 ; ahn8_hal.c:202      LDI R1,0
.org 0x6D2A
    LDI R1,0x00 ; ahn8_hal.c:203      LDI R1,0
.org 0x6D2D
    POP16 RP1 ; ahn8_hal.c:204      POP16 RP1
.org 0x6D2F
    STX [RP1],R0 ; ahn8_hal.c:205      STX [RP1],R0
.org 0x6D31
    LDI16 RP0,0xF112 ; ahn8_hal.c:207      LDI16 RP0,0xF112
.org 0x6D35
    PUSH16 RP0 ; ahn8_hal.c:208      PUSH16 RP0
.org 0x6D37
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:209      LDXI16 RP0,[RP3+2]
.org 0x6D3A
    MOV R0,R1 ; ahn8_hal.c:210      MOV R0,R1
.org 0x6D3C
    LDI R1,0x00 ; ahn8_hal.c:211      LDI R1,0
.org 0x6D3F
    LDI R1,0x00 ; ahn8_hal.c:212      LDI R1,0
.org 0x6D42
    LDI R1,0x00 ; ahn8_hal.c:213      LDI R1,0
.org 0x6D45
    POP16 RP1 ; ahn8_hal.c:214      POP16 RP1
.org 0x6D47
    STX [RP1],R0 ; ahn8_hal.c:215      STX [RP1],R0
.org 0x6D49
    LDI16 RP0,0x0000 ; ahn8_hal.c:217      LDI16 RP0,0x0000
.org 0x6D4D
    JR +4 ; ahn8_hal.c:218      JR L_18
.org 0x6D4F
    LDI16 RP0,0x0000 ; ahn8_hal.c:220      LDI16 RP0,0
.org 0x6D53
    LDI16 RP1,0x0008 ; ahn8_hal.c:222      LDI16 RP1,8
.org 0x6D57
    ADD16 RP3,RP1 ; ahn8_hal.c:223      ADD16 RP3,RP1
.org 0x6D59
    RET ; ahn8_hal.c:224      RET
.org 0x6D5A
    LDI16 RP1,0x000A ; ahn8_hal.c:228      LDI16 RP1,10
.org 0x6D5E
    SUB16 RP3,RP1 ; ahn8_hal.c:229      SUB16 RP3,RP1
.org 0x6D60
    LDI16 RP1,0xA000 ; ahn8_hal.c:230      LDI16 RP1,0xA000
.org 0x6D64
    CMP16 RP3,RP1 ; ahn8_hal.c:231      CMP16 RP3,RP1
.org 0x6D66
    BHS +3 ; ahn8_hal.c:232      BHS +3
.org 0x6D68
    JMP 0x6EDE ; ahn8_hal.c:233      JMP __frame_fault
.org 0x6D6B
    LDS16 RP0,[SP+10] ; ahn8_hal.c:234      LDS16 RP0,[SP+10]
.org 0x6D6E
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:235      STXI16 [RP3+0],RP0
.org 0x6D71
    LDS16 RP0,[SP+8] ; ahn8_hal.c:236      LDS16 RP0,[SP+8]
.org 0x6D74
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:237      STXI16 [RP3+2],RP0
.org 0x6D77
    LDS16 RP0,[SP+6] ; ahn8_hal.c:238      LDS16 RP0,[SP+6]
.org 0x6D7A
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:239      STXI16 [RP3+4],RP0
.org 0x6D7D
    LDS16 RP0,[SP+4] ; ahn8_hal.c:240      LDS16 RP0,[SP+4]
.org 0x6D80
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:241      STXI16 [RP3+6],RP0
.org 0x6D83
    LDS16 RP0,[SP+2] ; ahn8_hal.c:242      LDS16 RP0,[SP+2]
.org 0x6D86
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:243      STXI16 [RP3+8],RP0
.org 0x6D89
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:246      LDXI16 RP0,[RP3+0]
.org 0x6D8C
    LDI16 RP1,0x0040 ; ahn8_hal.c:247      LDI16 RP1,0x0040
.org 0x6D90
    CMP16 RP0,RP1 ; ahn8_hal.c:248      CMP16 RP0,RP1
.org 0x6D92
    BHS +31 ; ahn8_hal.c:249      BHS L_30
.org 0x6D94
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:251      LDXI16 RP0,[RP3+8]
.org 0x6D97
    LDI16 RP1,0x0003 ; ahn8_hal.c:252      LDI16 RP1,0x0003
.org 0x6D9B
    CMP16 RP0,RP1 ; ahn8_hal.c:253      CMP16 RP0,RP1
.org 0x6D9D
    LDI16 RP0,0x0001 ; ahn8_hal.c:254      LDI16 RP0,1
.org 0x6DA1
    BHI +4 ; ahn8_hal.c:255      BHI +4
.org 0x6DA3
    LDI16 RP0,0x0000 ; ahn8_hal.c:256      LDI16 RP0,0
.org 0x6DA7
    OR R0,R1 ; ahn8_hal.c:257      OR R0,R1
.org 0x6DA9
    LDI16 RP0,0x0000 ; ahn8_hal.c:258      LDI16 RP0,0
.org 0x6DAD
    BEQ +2 ; ahn8_hal.c:259      BEQ +2
.org 0x6DAF
    INC16 RP0 ; ahn8_hal.c:260      INC16 RP0
.org 0x6DB1
    JR +4 ; ahn8_hal.c:261      JR L_31
.org 0x6DB3
    LDI16 RP0,0x0001 ; ahn8_hal.c:263      LDI16 RP0,1
.org 0x6DB7
    OR R0,R1 ; ahn8_hal.c:265      OR R0,R1
.org 0x6DB9
    BEQ +6 ; ahn8_hal.c:266      BEQ L_28
.org 0x6DBB
    LDI16 RP0,0x0082 ; ahn8_hal.c:268      LDI16 RP0,0x0082
.org 0x6DBF
    JR +110 ; ahn8_hal.c:269      JR L_25
.org 0x6DC1
    LDI16 RP0,0xF600 ; ahn8_hal.c:272      LDI16 RP0,0xF600
.org 0x6DC5
    PUSH16 RP0 ; ahn8_hal.c:273      PUSH16 RP0
.org 0x6DC7
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:274      LDXI16 RP0,[RP3+0]
.org 0x6DCA
    SHL R0 ; ahn8_hal.c:275      SHL R0
.org 0x6DCC
    RCL R1 ; ahn8_hal.c:276      RCL R1
.org 0x6DCE
    SHL R0 ; ahn8_hal.c:277      SHL R0
.org 0x6DD0
    RCL R1 ; ahn8_hal.c:278      RCL R1
.org 0x6DD2
    SHL R0 ; ahn8_hal.c:279      SHL R0
.org 0x6DD4
    RCL R1 ; ahn8_hal.c:280      RCL R1
.org 0x6DD6
    MOV16 RP1,RP0 ; ahn8_hal.c:281      MOV16 RP1,RP0
.org 0x6DD8
    POP16 RP0 ; ahn8_hal.c:282      POP16 RP0
.org 0x6DDA
    ADD16 RP0,RP1 ; ahn8_hal.c:283      ADD16 RP0,RP1
.org 0x6DDC
    PUSH16 RP0 ; ahn8_hal.c:284      PUSH16 RP0
.org 0x6DDE
    CALL 0x6E36 ; ahn8_hal.c:285      CALL fn_vaddr_35
.org 0x6DE1
    ADJSP +2 ; ahn8_hal.c:286      ADJSP +2
.org 0x6DE3
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:287      LDXI16 RP0,[RP3+2]
.org 0x6DE6
    PUSH16 RP0 ; ahn8_hal.c:288      PUSH16 RP0
.org 0x6DE8
    CALL 0x6E94 ; ahn8_hal.c:289      CALL fn_vword_36
.org 0x6DEB
    ADJSP +2 ; ahn8_hal.c:290      ADJSP +2
.org 0x6DED
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:291      LDXI16 RP0,[RP3+4]
.org 0x6DF0
    PUSH16 RP0 ; ahn8_hal.c:292      PUSH16 RP0
.org 0x6DF2
    CALL 0x6E94 ; ahn8_hal.c:293      CALL fn_vword_36
.org 0x6DF5
    ADJSP +2 ; ahn8_hal.c:294      ADJSP +2
.org 0x6DF7
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:296      LDXI16 RP0,[RP3+6]
.org 0x6DFA
    PUSH16 RP0 ; ahn8_hal.c:297      PUSH16 RP0
.org 0x6DFC
    CALL 0x6E94 ; ahn8_hal.c:298      CALL fn_vword_36
.org 0x6DFF
    ADJSP +2 ; ahn8_hal.c:299      ADJSP +2
.org 0x6E01
    LDI16 RP0,0xF106 ; ahn8_hal.c:300      LDI16 RP0,0xF106
.org 0x6E05
    PUSH16 RP0 ; ahn8_hal.c:301      PUSH16 RP0
.org 0x6E07
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:302      LDXI16 RP0,[RP3+8]
.org 0x6E0A
    LDI R1,0x00 ; ahn8_hal.c:303      LDI R1,0
.org 0x6E0D
    LDI R1,0x00 ; ahn8_hal.c:304      LDI R1,0
.org 0x6E10
    POP16 RP1 ; ahn8_hal.c:305      POP16 RP1
.org 0x6E12
    STX [RP1],R0 ; ahn8_hal.c:306      STX [RP1],R0
.org 0x6E14
    LDI16 RP0,0xF106 ; ahn8_hal.c:307      LDI16 RP0,0xF106
.org 0x6E18
    PUSH16 RP0 ; ahn8_hal.c:308      PUSH16 RP0
.org 0x6E1A
    LDI16 RP0,0x0000 ; ahn8_hal.c:309      LDI16 RP0,0x0000
.org 0x6E1E
    LDI R1,0x00 ; ahn8_hal.c:310      LDI R1,0
.org 0x6E21
    POP16 RP1 ; ahn8_hal.c:311      POP16 RP1
.org 0x6E23
    STX [RP1],R0 ; ahn8_hal.c:312      STX [RP1],R0
.org 0x6E25
    LDI16 RP0,0x0000 ; ahn8_hal.c:314      LDI16 RP0,0x0000
.org 0x6E29
    JR +4 ; ahn8_hal.c:315      JR L_25
.org 0x6E2B
    LDI16 RP0,0x0000 ; ahn8_hal.c:317      LDI16 RP0,0
.org 0x6E2F
    LDI16 RP1,0x000A ; ahn8_hal.c:319      LDI16 RP1,10
.org 0x6E33
    ADD16 RP3,RP1 ; ahn8_hal.c:320      ADD16 RP3,RP1
.org 0x6E35
    RET ; ahn8_hal.c:321      RET
.org 0x6E36
    LDI16 RP1,0x0008 ; ahn8_hal.c:325      LDI16 RP1,8
.org 0x6E3A
    SUB16 RP3,RP1 ; ahn8_hal.c:326      SUB16 RP3,RP1
.org 0x6E3C
    LDI16 RP1,0xA000 ; ahn8_hal.c:327      LDI16 RP1,0xA000
.org 0x6E40
    CMP16 RP3,RP1 ; ahn8_hal.c:328      CMP16 RP3,RP1
.org 0x6E42
    BHS +3 ; ahn8_hal.c:329      BHS +3
.org 0x6E44
    JMP 0x6EDE ; ahn8_hal.c:330      JMP __frame_fault
.org 0x6E47
    LDS16 RP0,[SP+2] ; ahn8_hal.c:331      LDS16 RP0,[SP+2]
.org 0x6E4A
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:332      STXI16 [RP3+0],RP0
.org 0x6E4D
    LDI16 RP0,0xF107 ; ahn8_hal.c:335      LDI16 RP0,0xF107
.org 0x6E51
    PUSH16 RP0 ; ahn8_hal.c:336      PUSH16 RP0
.org 0x6E53
    LDI16 RP0,0x0001 ; ahn8_hal.c:337      LDI16 RP0,0x0001
.org 0x6E57
    LDI R1,0x00 ; ahn8_hal.c:338      LDI R1,0
.org 0x6E5A
    POP16 RP1 ; ahn8_hal.c:339      POP16 RP1
.org 0x6E5C
    STX [RP1],R0 ; ahn8_hal.c:340      STX [RP1],R0
.org 0x6E5E
    LDI16 RP0,0xF104 ; ahn8_hal.c:341      LDI16 RP0,0xF104
.org 0x6E62
    PUSH16 RP0 ; ahn8_hal.c:342      PUSH16 RP0
.org 0x6E64
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:343      LDXI16 RP0,[RP3+0]
.org 0x6E67
    LDI R1,0x00 ; ahn8_hal.c:344      LDI R1,0
.org 0x6E6A
    LDI R1,0x00 ; ahn8_hal.c:345      LDI R1,0
.org 0x6E6D
    POP16 RP1 ; ahn8_hal.c:346      POP16 RP1
.org 0x6E6F
    STX [RP1],R0 ; ahn8_hal.c:347      STX [RP1],R0
.org 0x6E71
    LDI16 RP0,0xF105 ; ahn8_hal.c:348      LDI16 RP0,0xF105
.org 0x6E75
    PUSH16 RP0 ; ahn8_hal.c:349      PUSH16 RP0
.org 0x6E77
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:350      LDXI16 RP0,[RP3+0]
.org 0x6E7A
    MOV R0,R1 ; ahn8_hal.c:351      MOV R0,R1
.org 0x6E7C
    LDI R1,0x00 ; ahn8_hal.c:352      LDI R1,0
.org 0x6E7F
    LDI R1,0x00 ; ahn8_hal.c:353      LDI R1,0
.org 0x6E82
    LDI R1,0x00 ; ahn8_hal.c:354      LDI R1,0
.org 0x6E85
    POP16 RP1 ; ahn8_hal.c:355      POP16 RP1
.org 0x6E87
    STX [RP1],R0 ; ahn8_hal.c:356      STX [RP1],R0
.org 0x6E89
    LDI16 RP0,0x0000 ; ahn8_hal.c:358      LDI16 RP0,0
.org 0x6E8D
    LDI16 RP1,0x0008 ; ahn8_hal.c:360      LDI16 RP1,8
.org 0x6E91
    ADD16 RP3,RP1 ; ahn8_hal.c:361      ADD16 RP3,RP1
.org 0x6E93
    RET ; ahn8_hal.c:362      RET
.org 0x6E94
    LDI16 RP1,0x0008 ; ahn8_hal.c:366      LDI16 RP1,8
.org 0x6E98
    SUB16 RP3,RP1 ; ahn8_hal.c:367      SUB16 RP3,RP1
.org 0x6E9A
    LDI16 RP1,0xA000 ; ahn8_hal.c:368      LDI16 RP1,0xA000
.org 0x6E9E
    CMP16 RP3,RP1 ; ahn8_hal.c:369      CMP16 RP3,RP1
.org 0x6EA0
    BLO +60 ; ahn8_hal.c:370      BLO __frame_fault
.org 0x6EA2
    LDS16 RP0,[SP+2] ; ahn8_hal.c:372      LDS16 RP0,[SP+2]
.org 0x6EA5
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:373      STXI16 [RP3+0],RP0
.org 0x6EA8
    LDI16 RP0,0xF106 ; ahn8_hal.c:376      LDI16 RP0,0xF106
.org 0x6EAC
    PUSH16 RP0 ; ahn8_hal.c:377      PUSH16 RP0
.org 0x6EAE
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:378      LDXI16 RP0,[RP3+0]
.org 0x6EB1
    LDI R1,0x00 ; ahn8_hal.c:379      LDI R1,0
.org 0x6EB4
    LDI R1,0x00 ; ahn8_hal.c:380      LDI R1,0
.org 0x6EB7
    POP16 RP1 ; ahn8_hal.c:381      POP16 RP1
.org 0x6EB9
    STX [RP1],R0 ; ahn8_hal.c:382      STX [RP1],R0
.org 0x6EBB
    LDI16 RP0,0xF106 ; ahn8_hal.c:383      LDI16 RP0,0xF106
.org 0x6EBF
    PUSH16 RP0 ; ahn8_hal.c:384      PUSH16 RP0
.org 0x6EC1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:385      LDXI16 RP0,[RP3+0]
.org 0x6EC4
    MOV R0,R1 ; ahn8_hal.c:386      MOV R0,R1
.org 0x6EC6
    LDI R1,0x00 ; ahn8_hal.c:387      LDI R1,0
.org 0x6EC9
    LDI R1,0x00 ; ahn8_hal.c:388      LDI R1,0
.org 0x6ECC
    LDI R1,0x00 ; ahn8_hal.c:389      LDI R1,0
.org 0x6ECF
    POP16 RP1 ; ahn8_hal.c:390      POP16 RP1
.org 0x6ED1
    STX [RP1],R0 ; ahn8_hal.c:391      STX [RP1],R0
.org 0x6ED3
    LDI16 RP0,0x0000 ; ahn8_hal.c:393      LDI16 RP0,0
.org 0x6ED7
    LDI16 RP1,0x0008 ; ahn8_hal.c:395      LDI16 RP1,8
.org 0x6EDB
    ADD16 RP3,RP1 ; ahn8_hal.c:396      ADD16 RP3,RP1
.org 0x6EDD
    RET ; ahn8_hal.c:397      RET
.org 0x6EDE
    HALT ; ahn8_hal.c:399      HALT
.org 0x6EDF
    JR -3 ; ahn8_hal.c:400      JR __frame_fault
.org 0x6EE1
    LDI16 RP0,0x872B ; ahn8_input2.c:30      LDI16 RP0,g_normal_18
.org 0x6EE5
    LDI16 RP1,0x7BED ; ahn8_input2.c:31      LDI16 RP1,init_0
.org 0x6EE9
    LDI16 RP2,0x0080 ; ahn8_input2.c:32      LDI16 RP2,128
.org 0x6EED
    PUSH16 RP3 ; ahn8_input2.c:33      PUSH16 RP3
.org 0x6EEF
    LDX R6,[RP1] ; ahn8_input2.c:35      LDX R6,[RP1]
.org 0x6EF1
    STX [RP0],R6 ; ahn8_input2.c:36      STX [RP0],R6
.org 0x6EF3
    INC16 RP0 ; ahn8_input2.c:37      INC16 RP0
.org 0x6EF5
    INC16 RP1 ; ahn8_input2.c:38      INC16 RP1
.org 0x6EF7
    DEC16 RP2 ; ahn8_input2.c:39      DEC16 RP2
.org 0x6EF9
    BNE -12 ; ahn8_input2.c:40      BNE L_1
.org 0x6EFB
    POP16 RP3 ; ahn8_input2.c:41      POP16 RP3
.org 0x6EFD
    LDI16 RP0,0x87AB ; ahn8_input2.c:43      LDI16 RP0,g_upper_146
.org 0x6F01
    LDI16 RP1,0x7C6D ; ahn8_input2.c:44      LDI16 RP1,init_1
.org 0x6F05
    LDI16 RP2,0x0080 ; ahn8_input2.c:45      LDI16 RP2,128
.org 0x6F09
    PUSH16 RP3 ; ahn8_input2.c:46      PUSH16 RP3
.org 0x6F0B
    LDX R6,[RP1] ; ahn8_input2.c:48      LDX R6,[RP1]
.org 0x6F0D
    STX [RP0],R6 ; ahn8_input2.c:49      STX [RP0],R6
.org 0x6F0F
    INC16 RP0 ; ahn8_input2.c:50      INC16 RP0
.org 0x6F11
    INC16 RP1 ; ahn8_input2.c:51      INC16 RP1
.org 0x6F13
    DEC16 RP2 ; ahn8_input2.c:52      DEC16 RP2
.org 0x6F15
    BNE -12 ; ahn8_input2.c:53      BNE L_2
.org 0x6F17
    POP16 RP3 ; ahn8_input2.c:54      POP16 RP3
.org 0x6F19
    RET ; ahn8_input2.c:55      RET
.org 0x6F1A
    LDI16 RP1,0x000A ; ahn8_input2.c:59      LDI16 RP1,10
.org 0x6F1E
    SUB16 RP3,RP1 ; ahn8_input2.c:60      SUB16 RP3,RP1
.org 0x6F20
    LDI16 RP1,0xA000 ; ahn8_input2.c:61      LDI16 RP1,0xA000
.org 0x6F24
    CMP16 RP3,RP1 ; ahn8_input2.c:62      CMP16 RP3,RP1
.org 0x6F26
    BHS +3 ; ahn8_input2.c:63      BHS +3
.org 0x6F28
    JMP 0x7BEA ; ahn8_input2.c:64      JMP __frame_fault
.org 0x6F2B
    LD16 RP0,[0x8729] ; ahn8_input2.c:70      LD16 RP0,[g_queued_16]
.org 0x6F2F
    OR R0,R1 ; ahn8_input2.c:71      OR R0,R1
.org 0x6F31
    BEQ +21 ; ahn8_input2.c:72      BEQ L_9
.org 0x6F33
    LD16 RP0,[0x8729] ; ahn8_input2.c:74      LD16 RP0,[g_queued_16]
.org 0x6F37
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:75      STXI16 [RP3+2],RP0
.org 0x6F3A
    LDI16 RP0,0x0000 ; ahn8_input2.c:76      LDI16 RP0,0x0000
.org 0x6F3E
    ST16 [0x8729],RP0 ; ahn8_input2.c:77      ST16 [g_queued_16+0],RP0
.org 0x6F42
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:78      LDXI16 RP0,[RP3+2]
.org 0x6F45
    JMP 0x7BE3 ; ahn8_input2.c:79      JMP L_3
.org 0x6F48
    CALL 0x0F9A ; ahn8_input2.c:84      CALL c_61686E385F6B6579
.org 0x6F4B
    STXI16 [RP3+0],RP0 ; ahn8_input2.c:85      STXI16 [RP3+0],RP0
.org 0x6F4E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:86      LDXI16 RP0,[RP3+0]
.org 0x6F51
    LDI16 RP1,0xFFFF ; ahn8_input2.c:87      LDI16 RP1,0xFFFF
.org 0x6F55
    CMP16 RP0,RP1 ; ahn8_input2.c:88      CMP16 RP0,RP1
.org 0x6F57
    BNE +7 ; ahn8_input2.c:89      BNE L_17
.org 0x6F59
    LDI16 RP0,0x0000 ; ahn8_input2.c:91      LDI16 RP0,0x0000
.org 0x6F5D
    JMP 0x7BE3 ; ahn8_input2.c:92      JMP L_3
.org 0x6F60
    LD16 RP0,[0x8721] ; ahn8_input2.c:95      LD16 RP0,[g_pause_bytes_8]
.org 0x6F64
    OR R0,R1 ; ahn8_input2.c:96      OR R0,R1
.org 0x6F66
    BEQ +17 ; ahn8_input2.c:97      BEQ L_19
.org 0x6F68
    LD16 RP0,[0x8721] ; ahn8_input2.c:99      LD16 RP0,[g_pause_bytes_8]
.org 0x6F6C
    MOV16 RP2,RP0 ; ahn8_input2.c:100      MOV16 RP2,RP0
.org 0x6F6E
    DEC16 RP0 ; ahn8_input2.c:101      DEC16 RP0
.org 0x6F70
    ST16 [0x8721],RP0 ; ahn8_input2.c:102      ST16 [g_pause_bytes_8+0],RP0
.org 0x6F74
    MOV16 RP0,RP2 ; ahn8_input2.c:103      MOV16 RP0,RP2
.org 0x6F76
    JMP 0x7BDC ; ahn8_input2.c:104      JMP L_14
.org 0x6F79
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:108      LDXI16 RP0,[RP3+0]
.org 0x6F7C
    LDI16 RP1,0x00E1 ; ahn8_input2.c:109      LDI16 RP1,0x00E1
.org 0x6F80
    CMP16 RP0,RP1 ; ahn8_input2.c:110      CMP16 RP0,RP1
.org 0x6F82
    BNE +27 ; ahn8_input2.c:111      BNE L_22
.org 0x6F84
    LDI16 RP0,0x0007 ; ahn8_input2.c:113      LDI16 RP0,0x0007
.org 0x6F88
    ST16 [0x8721],RP0 ; ahn8_input2.c:114      ST16 [g_pause_bytes_8+0],RP0
.org 0x6F8C
    LDI16 RP0,0x0000 ; ahn8_input2.c:115      LDI16 RP0,0x0000
.org 0x6F90
    ST16 [0x871B],RP0 ; ahn8_input2.c:116      ST16 [g_release_2+0],RP0
.org 0x6F94
    LDI16 RP0,0x0000 ; ahn8_input2.c:117      LDI16 RP0,0x0000
.org 0x6F98
    ST16 [0x871D],RP0 ; ahn8_input2.c:118      ST16 [g_extended_4+0],RP0
.org 0x6F9C
    JMP 0x7BDC ; ahn8_input2.c:119      JMP L_14
.org 0x6F9F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:123      LDXI16 RP0,[RP3+0]
.org 0x6FA2
    LDI16 RP1,0x00E0 ; ahn8_input2.c:124      LDI16 RP1,0x00E0
.org 0x6FA6
    CMP16 RP0,RP1 ; ahn8_input2.c:125      CMP16 RP0,RP1
.org 0x6FA8
    BNE +11 ; ahn8_input2.c:126      BNE L_25
.org 0x6FAA
    LDI16 RP0,0x0001 ; ahn8_input2.c:128      LDI16 RP0,0x0001
.org 0x6FAE
    ST16 [0x871D],RP0 ; ahn8_input2.c:129      ST16 [g_extended_4+0],RP0
.org 0x6FB2
    JMP 0x7BDC ; ahn8_input2.c:130      JMP L_14
.org 0x6FB5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:134      LDXI16 RP0,[RP3+0]
.org 0x6FB8
    LDI16 RP1,0x00F0 ; ahn8_input2.c:135      LDI16 RP1,0x00F0
.org 0x6FBC
    CMP16 RP0,RP1 ; ahn8_input2.c:136      CMP16 RP0,RP1
.org 0x6FBE
    BNE +11 ; ahn8_input2.c:137      BNE L_28
.org 0x6FC0
    LDI16 RP0,0x0001 ; ahn8_input2.c:139      LDI16 RP0,0x0001
.org 0x6FC4
    ST16 [0x871B],RP0 ; ahn8_input2.c:140      ST16 [g_release_2+0],RP0
.org 0x6FC8
    JMP 0x7BDC ; ahn8_input2.c:141      JMP L_14
.org 0x6FCB
    LD16 RP0,[0x871D] ; ahn8_input2.c:145      LD16 RP0,[g_extended_4]
.org 0x6FCF
    OR R0,R1 ; ahn8_input2.c:146      OR R0,R1
.org 0x6FD1
    BNE +3 ; ahn8_input2.c:147      BNE +3
.org 0x6FD3
    JMP 0x7126 ; ahn8_input2.c:148      JMP L_31
.org 0x6FD6
    LDI16 RP0,0x0000 ; ahn8_input2.c:150      LDI16 RP0,0x0000
.org 0x6FDA
    ST16 [0x871D],RP0 ; ahn8_input2.c:151      ST16 [g_extended_4+0],RP0
.org 0x6FDE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:153      LDXI16 RP0,[RP3+0]
.org 0x6FE1
    LDI16 RP1,0x0011 ; ahn8_input2.c:154      LDI16 RP1,0x0011
.org 0x6FE5
    CMP16 RP0,RP1 ; ahn8_input2.c:155      CMP16 RP0,RP1
.org 0x6FE7
    BNE +43 ; ahn8_input2.c:156      BNE L_34
.org 0x6FE9
    LD16 RP0,[0x871B] ; ahn8_input2.c:158      LD16 RP0,[g_release_2]
.org 0x6FED
    OR R0,R1 ; ahn8_input2.c:159      OR R0,R1
.org 0x6FEF
    BEQ +13 ; ahn8_input2.c:160      BEQ L_37
.org 0x6FF1
    LD16 RP0,[0x8725] ; ahn8_input2.c:162      LD16 RP0,[g_mods_12]
.org 0x6FF5
    ANDI R0,0xEF ; ahn8_input2.c:163      ANDI R0,239
.org 0x6FF8
    ST16 [0x8725],RP0 ; ahn8_input2.c:164      ST16 [g_mods_12+0],RP0
.org 0x6FFC
    JR +11 ; ahn8_input2.c:165      JR L_38
.org 0x6FFE
    LD16 RP0,[0x8725] ; ahn8_input2.c:167      LD16 RP0,[g_mods_12]
.org 0x7002
    ORI R0,0x10 ; ahn8_input2.c:168      ORI R0,16
.org 0x7005
    ST16 [0x8725],RP0 ; ahn8_input2.c:169      ST16 [g_mods_12+0],RP0
.org 0x7009
    LDI16 RP0,0x0000 ; ahn8_input2.c:171      LDI16 RP0,0x0000
.org 0x700D
    ST16 [0x871B],RP0 ; ahn8_input2.c:172      ST16 [g_release_2+0],RP0
.org 0x7011
    JMP 0x7BDC ; ahn8_input2.c:173      JMP L_14
.org 0x7014
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:177      LDXI16 RP0,[RP3+0]
.org 0x7017
    LDI16 RP1,0x0014 ; ahn8_input2.c:178      LDI16 RP1,0x0014
.org 0x701B
    CMP16 RP0,RP1 ; ahn8_input2.c:179      CMP16 RP0,RP1
.org 0x701D
    BNE +43 ; ahn8_input2.c:180      BNE L_39
.org 0x701F
    LD16 RP0,[0x871B] ; ahn8_input2.c:182      LD16 RP0,[g_release_2]
.org 0x7023
    OR R0,R1 ; ahn8_input2.c:183      OR R0,R1
.org 0x7025
    BEQ +13 ; ahn8_input2.c:184      BEQ L_42
.org 0x7027
    LD16 RP0,[0x8725] ; ahn8_input2.c:186      LD16 RP0,[g_mods_12]
.org 0x702B
    ANDI R0,0xFB ; ahn8_input2.c:187      ANDI R0,251
.org 0x702E
    ST16 [0x8725],RP0 ; ahn8_input2.c:188      ST16 [g_mods_12+0],RP0
.org 0x7032
    JR +11 ; ahn8_input2.c:189      JR L_43
.org 0x7034
    LD16 RP0,[0x8725] ; ahn8_input2.c:191      LD16 RP0,[g_mods_12]
.org 0x7038
    ORI R0,0x04 ; ahn8_input2.c:192      ORI R0,4
.org 0x703B
    ST16 [0x8725],RP0 ; ahn8_input2.c:193      ST16 [g_mods_12+0],RP0
.org 0x703F
    LDI16 RP0,0x0000 ; ahn8_input2.c:195      LDI16 RP0,0x0000
.org 0x7043
    ST16 [0x871B],RP0 ; ahn8_input2.c:196      ST16 [g_release_2+0],RP0
.org 0x7047
    JMP 0x7BDC ; ahn8_input2.c:197      JMP L_14
.org 0x704A
    LD16 RP0,[0x871B] ; ahn8_input2.c:201      LD16 RP0,[g_release_2]
.org 0x704E
    OR R0,R1 ; ahn8_input2.c:202      OR R0,R1
.org 0x7050
    BEQ +11 ; ahn8_input2.c:203      BEQ L_44
.org 0x7052
    LDI16 RP0,0x0000 ; ahn8_input2.c:205      LDI16 RP0,0x0000
.org 0x7056
    ST16 [0x871B],RP0 ; ahn8_input2.c:206      ST16 [g_release_2+0],RP0
.org 0x705A
    JMP 0x7BDC ; ahn8_input2.c:207      JMP L_14
.org 0x705D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:211      LDXI16 RP0,[RP3+0]
.org 0x7060
    LDI16 RP1,0x006B ; ahn8_input2.c:212      LDI16 RP1,0x006B
.org 0x7064
    CMP16 RP0,RP1 ; ahn8_input2.c:213      CMP16 RP0,RP1
.org 0x7066
    BNE +7 ; ahn8_input2.c:214      BNE L_47
.org 0x7068
    LDI16 RP0,0x0101 ; ahn8_input2.c:216      LDI16 RP0,0x0101
.org 0x706C
    JMP 0x7BE3 ; ahn8_input2.c:217      JMP L_3
.org 0x706F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:219      LDXI16 RP0,[RP3+0]
.org 0x7072
    LDI16 RP1,0x0074 ; ahn8_input2.c:220      LDI16 RP1,0x0074
.org 0x7076
    CMP16 RP0,RP1 ; ahn8_input2.c:221      CMP16 RP0,RP1
.org 0x7078
    BNE +7 ; ahn8_input2.c:222      BNE L_49
.org 0x707A
    LDI16 RP0,0x0102 ; ahn8_input2.c:224      LDI16 RP0,0x0102
.org 0x707E
    JMP 0x7BE3 ; ahn8_input2.c:225      JMP L_3
.org 0x7081
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:228      LDXI16 RP0,[RP3+0]
.org 0x7084
    LDI16 RP1,0x0075 ; ahn8_input2.c:229      LDI16 RP1,0x0075
.org 0x7088
    CMP16 RP0,RP1 ; ahn8_input2.c:230      CMP16 RP0,RP1
.org 0x708A
    BNE +7 ; ahn8_input2.c:231      BNE L_51
.org 0x708C
    LDI16 RP0,0x0103 ; ahn8_input2.c:233      LDI16 RP0,0x0103
.org 0x7090
    JMP 0x7BE3 ; ahn8_input2.c:234      JMP L_3
.org 0x7093
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:236      LDXI16 RP0,[RP3+0]
.org 0x7096
    LDI16 RP1,0x0072 ; ahn8_input2.c:237      LDI16 RP1,0x0072
.org 0x709A
    CMP16 RP0,RP1 ; ahn8_input2.c:238      CMP16 RP0,RP1
.org 0x709C
    BNE +7 ; ahn8_input2.c:239      BNE L_53
.org 0x709E
    LDI16 RP0,0x0104 ; ahn8_input2.c:241      LDI16 RP0,0x0104
.org 0x70A2
    JMP 0x7BE3 ; ahn8_input2.c:242      JMP L_3
.org 0x70A5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:245      LDXI16 RP0,[RP3+0]
.org 0x70A8
    LDI16 RP1,0x006C ; ahn8_input2.c:246      LDI16 RP1,0x006C
.org 0x70AC
    CMP16 RP0,RP1 ; ahn8_input2.c:247      CMP16 RP0,RP1
.org 0x70AE
    BNE +7 ; ahn8_input2.c:248      BNE L_55
.org 0x70B0
    LDI16 RP0,0x0105 ; ahn8_input2.c:250      LDI16 RP0,0x0105
.org 0x70B4
    JMP 0x7BE3 ; ahn8_input2.c:251      JMP L_3
.org 0x70B7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:253      LDXI16 RP0,[RP3+0]
.org 0x70BA
    LDI16 RP1,0x0069 ; ahn8_input2.c:254      LDI16 RP1,0x0069
.org 0x70BE
    CMP16 RP0,RP1 ; ahn8_input2.c:255      CMP16 RP0,RP1
.org 0x70C0
    BNE +7 ; ahn8_input2.c:256      BNE L_57
.org 0x70C2
    LDI16 RP0,0x0106 ; ahn8_input2.c:258      LDI16 RP0,0x0106
.org 0x70C6
    JMP 0x7BE3 ; ahn8_input2.c:259      JMP L_3
.org 0x70C9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:262      LDXI16 RP0,[RP3+0]
.org 0x70CC
    LDI16 RP1,0x0070 ; ahn8_input2.c:263      LDI16 RP1,0x0070
.org 0x70D0
    CMP16 RP0,RP1 ; ahn8_input2.c:264      CMP16 RP0,RP1
.org 0x70D2
    BNE +7 ; ahn8_input2.c:265      BNE L_59
.org 0x70D4
    LDI16 RP0,0x010B ; ahn8_input2.c:267      LDI16 RP0,0x010B
.org 0x70D8
    JMP 0x7BE3 ; ahn8_input2.c:268      JMP L_3
.org 0x70DB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:270      LDXI16 RP0,[RP3+0]
.org 0x70DE
    LDI16 RP1,0x007D ; ahn8_input2.c:271      LDI16 RP1,0x007D
.org 0x70E2
    CMP16 RP0,RP1 ; ahn8_input2.c:272      CMP16 RP0,RP1
.org 0x70E4
    BNE +7 ; ahn8_input2.c:273      BNE L_61
.org 0x70E6
    LDI16 RP0,0x010C ; ahn8_input2.c:275      LDI16 RP0,0x010C
.org 0x70EA
    JMP 0x7BE3 ; ahn8_input2.c:276      JMP L_3
.org 0x70ED
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:278      LDXI16 RP0,[RP3+0]
.org 0x70F0
    LDI16 RP1,0x007A ; ahn8_input2.c:279      LDI16 RP1,0x007A
.org 0x70F4
    CMP16 RP0,RP1 ; ahn8_input2.c:280      CMP16 RP0,RP1
.org 0x70F6
    BNE +7 ; ahn8_input2.c:281      BNE L_63
.org 0x70F8
    LDI16 RP0,0x010D ; ahn8_input2.c:283      LDI16 RP0,0x010D
.org 0x70FC
    JMP 0x7BE3 ; ahn8_input2.c:284      JMP L_3
.org 0x70FF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:287      LDXI16 RP0,[RP3+0]
.org 0x7102
    LDI16 RP1,0x0071 ; ahn8_input2.c:288      LDI16 RP1,0x0071
.org 0x7106
    CMP16 RP0,RP1 ; ahn8_input2.c:289      CMP16 RP0,RP1
.org 0x7108
    BNE +7 ; ahn8_input2.c:290      BNE L_65
.org 0x710A
    LDI16 RP0,0x0107 ; ahn8_input2.c:292      LDI16 RP0,0x0107
.org 0x710E
    JMP 0x7BE3 ; ahn8_input2.c:293      JMP L_3
.org 0x7111
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:295      LDXI16 RP0,[RP3+0]
.org 0x7114
    LDI16 RP1,0x005A ; ahn8_input2.c:296      LDI16 RP1,0x005A
.org 0x7118
    CMP16 RP0,RP1 ; ahn8_input2.c:297      CMP16 RP0,RP1
.org 0x711A
    BNE +7 ; ahn8_input2.c:298      BNE L_67
.org 0x711C
    LDI16 RP0,0x000A ; ahn8_input2.c:300      LDI16 RP0,0x000A
.org 0x7120
    JMP 0x7BE3 ; ahn8_input2.c:301      JMP L_3
.org 0x7123
    JMP 0x7BDC ; ahn8_input2.c:304      JMP L_14
.org 0x7126
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:308      LDXI16 RP0,[RP3+0]
.org 0x7129
    LDI16 RP1,0x0012 ; ahn8_input2.c:309      LDI16 RP1,0x0012
.org 0x712D
    CMP16 RP0,RP1 ; ahn8_input2.c:310      CMP16 RP0,RP1
.org 0x712F
    BEQ +31 ; ahn8_input2.c:311      BEQ L_71
.org 0x7131
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:313      LDXI16 RP0,[RP3+0]
.org 0x7134
    LDI16 RP1,0x0059 ; ahn8_input2.c:314      LDI16 RP1,0x0059
.org 0x7138
    CMP16 RP0,RP1 ; ahn8_input2.c:315      CMP16 RP0,RP1
.org 0x713A
    LDI16 RP0,0x0001 ; ahn8_input2.c:316      LDI16 RP0,1
.org 0x713E
    BEQ +4 ; ahn8_input2.c:317      BEQ +4
.org 0x7140
    LDI16 RP0,0x0000 ; ahn8_input2.c:318      LDI16 RP0,0
.org 0x7144
    OR R0,R1 ; ahn8_input2.c:319      OR R0,R1
.org 0x7146
    LDI16 RP0,0x0000 ; ahn8_input2.c:320      LDI16 RP0,0
.org 0x714A
    BEQ +2 ; ahn8_input2.c:321      BEQ +2
.org 0x714C
    INC16 RP0 ; ahn8_input2.c:322      INC16 RP0
.org 0x714E
    JR +4 ; ahn8_input2.c:323      JR L_72
.org 0x7150
    LDI16 RP0,0x0001 ; ahn8_input2.c:325      LDI16 RP0,1
.org 0x7154
    OR R0,R1 ; ahn8_input2.c:327      OR R0,R1
.org 0x7156
    BEQ +85 ; ahn8_input2.c:328      BEQ L_69
.org 0x7158
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:331      LDXI16 RP0,[RP3+0]
.org 0x715B
    LDI16 RP1,0x0012 ; ahn8_input2.c:332      LDI16 RP1,0x0012
.org 0x715F
    CMP16 RP0,RP1 ; ahn8_input2.c:333      CMP16 RP0,RP1
.org 0x7161
    BNE +6 ; ahn8_input2.c:334      BNE L_74
.org 0x7163
    LDI16 RP0,0x0001 ; ahn8_input2.c:336      LDI16 RP0,0x0001
.org 0x7167
    JR +4 ; ahn8_input2.c:337      JR L_75
.org 0x7169
    LDI16 RP0,0x0002 ; ahn8_input2.c:339      LDI16 RP0,0x0002
.org 0x716D
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:341      STXI16 [RP3+2],RP0
.org 0x7170
    LD16 RP0,[0x871B] ; ahn8_input2.c:342      LD16 RP0,[g_release_2]
.org 0x7174
    OR R0,R1 ; ahn8_input2.c:343      OR R0,R1
.org 0x7176
    BEQ +27 ; ahn8_input2.c:344      BEQ L_76
.org 0x7178
    LD16 RP0,[0x8719] ; ahn8_input2.c:346      LD16 RP0,[g_shift_0]
.org 0x717C
    PUSH16 RP0 ; ahn8_input2.c:347      PUSH16 RP0
.org 0x717E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:348      LDXI16 RP0,[RP3+2]
.org 0x7181
    NOT R0 ; ahn8_input2.c:349      NOT R0
.org 0x7183
    NOT R1 ; ahn8_input2.c:350      NOT R1
.org 0x7185
    MOV16 RP1,RP0 ; ahn8_input2.c:351      MOV16 RP1,RP0
.org 0x7187
    POP16 RP0 ; ahn8_input2.c:352      POP16 RP0
.org 0x7189
    AND R0,R2 ; ahn8_input2.c:353      AND R0,R2
.org 0x718B
    AND R1,R3 ; ahn8_input2.c:354      AND R1,R3
.org 0x718D
    ST16 [0x8719],RP0 ; ahn8_input2.c:355      ST16 [g_shift_0+0],RP0
.org 0x7191
    JR +15 ; ahn8_input2.c:356      JR L_77
.org 0x7193
    LD16 RP0,[0x8719] ; ahn8_input2.c:358      LD16 RP0,[g_shift_0]
.org 0x7197
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:359      LDXI16 RP1,[RP3+2]
.org 0x719A
    OR R0,R2 ; ahn8_input2.c:360      OR R0,R2
.org 0x719C
    OR R1,R3 ; ahn8_input2.c:361      OR R1,R3
.org 0x719E
    ST16 [0x8719],RP0 ; ahn8_input2.c:362      ST16 [g_shift_0+0],RP0
.org 0x71A2
    LDI16 RP0,0x0000 ; ahn8_input2.c:365      LDI16 RP0,0x0000
.org 0x71A6
    ST16 [0x871B],RP0 ; ahn8_input2.c:366      ST16 [g_release_2+0],RP0
.org 0x71AA
    JMP 0x7BDC ; ahn8_input2.c:367      JMP L_14
.org 0x71AD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:371      LDXI16 RP0,[RP3+0]
.org 0x71B0
    LDI16 RP1,0x0014 ; ahn8_input2.c:372      LDI16 RP1,0x0014
.org 0x71B4
    CMP16 RP0,RP1 ; ahn8_input2.c:373      CMP16 RP0,RP1
.org 0x71B6
    BEQ +31 ; ahn8_input2.c:374      BEQ L_80
.org 0x71B8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:376      LDXI16 RP0,[RP3+0]
.org 0x71BB
    LDI16 RP1,0x0011 ; ahn8_input2.c:377      LDI16 RP1,0x0011
.org 0x71BF
    CMP16 RP0,RP1 ; ahn8_input2.c:378      CMP16 RP0,RP1
.org 0x71C1
    LDI16 RP0,0x0001 ; ahn8_input2.c:379      LDI16 RP0,1
.org 0x71C5
    BEQ +4 ; ahn8_input2.c:380      BEQ +4
.org 0x71C7
    LDI16 RP0,0x0000 ; ahn8_input2.c:381      LDI16 RP0,0
.org 0x71CB
    OR R0,R1 ; ahn8_input2.c:382      OR R0,R1
.org 0x71CD
    LDI16 RP0,0x0000 ; ahn8_input2.c:383      LDI16 RP0,0
.org 0x71D1
    BEQ +2 ; ahn8_input2.c:384      BEQ +2
.org 0x71D3
    INC16 RP0 ; ahn8_input2.c:385      INC16 RP0
.org 0x71D5
    JR +4 ; ahn8_input2.c:386      JR L_81
.org 0x71D7
    LDI16 RP0,0x0001 ; ahn8_input2.c:388      LDI16 RP0,1
.org 0x71DB
    OR R0,R1 ; ahn8_input2.c:390      OR R0,R1
.org 0x71DD
    BEQ +85 ; ahn8_input2.c:391      BEQ L_78
.org 0x71DF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:393      LDXI16 RP0,[RP3+0]
.org 0x71E2
    LDI16 RP1,0x0014 ; ahn8_input2.c:394      LDI16 RP1,0x0014
.org 0x71E6
    CMP16 RP0,RP1 ; ahn8_input2.c:395      CMP16 RP0,RP1
.org 0x71E8
    BNE +6 ; ahn8_input2.c:396      BNE L_83
.org 0x71EA
    LDI16 RP0,0x0004 ; ahn8_input2.c:398      LDI16 RP0,0x0004
.org 0x71EE
    JR +4 ; ahn8_input2.c:399      JR L_84
.org 0x71F0
    LDI16 RP0,0x0008 ; ahn8_input2.c:401      LDI16 RP0,0x0008
.org 0x71F4
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:403      STXI16 [RP3+2],RP0
.org 0x71F7
    LD16 RP0,[0x871B] ; ahn8_input2.c:404      LD16 RP0,[g_release_2]
.org 0x71FB
    OR R0,R1 ; ahn8_input2.c:405      OR R0,R1
.org 0x71FD
    BEQ +27 ; ahn8_input2.c:406      BEQ L_85
.org 0x71FF
    LD16 RP0,[0x8725] ; ahn8_input2.c:408      LD16 RP0,[g_mods_12]
.org 0x7203
    PUSH16 RP0 ; ahn8_input2.c:409      PUSH16 RP0
.org 0x7205
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:410      LDXI16 RP0,[RP3+2]
.org 0x7208
    NOT R0 ; ahn8_input2.c:411      NOT R0
.org 0x720A
    NOT R1 ; ahn8_input2.c:412      NOT R1
.org 0x720C
    MOV16 RP1,RP0 ; ahn8_input2.c:413      MOV16 RP1,RP0
.org 0x720E
    POP16 RP0 ; ahn8_input2.c:414      POP16 RP0
.org 0x7210
    AND R0,R2 ; ahn8_input2.c:415      AND R0,R2
.org 0x7212
    AND R1,R3 ; ahn8_input2.c:416      AND R1,R3
.org 0x7214
    ST16 [0x8725],RP0 ; ahn8_input2.c:417      ST16 [g_mods_12+0],RP0
.org 0x7218
    JR +15 ; ahn8_input2.c:418      JR L_86
.org 0x721A
    LD16 RP0,[0x8725] ; ahn8_input2.c:420      LD16 RP0,[g_mods_12]
.org 0x721E
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:421      LDXI16 RP1,[RP3+2]
.org 0x7221
    OR R0,R2 ; ahn8_input2.c:422      OR R0,R2
.org 0x7223
    OR R1,R3 ; ahn8_input2.c:423      OR R1,R3
.org 0x7225
    ST16 [0x8725],RP0 ; ahn8_input2.c:424      ST16 [g_mods_12+0],RP0
.org 0x7229
    LDI16 RP0,0x0000 ; ahn8_input2.c:426      LDI16 RP0,0x0000
.org 0x722D
    ST16 [0x871B],RP0 ; ahn8_input2.c:427      ST16 [g_release_2+0],RP0
.org 0x7231
    JMP 0x7BDC ; ahn8_input2.c:428      JMP L_14
.org 0x7234
    LD16 RP0,[0x871B] ; ahn8_input2.c:432      LD16 RP0,[g_release_2]
.org 0x7238
    OR R0,R1 ; ahn8_input2.c:433      OR R0,R1
.org 0x723A
    BEQ +11 ; ahn8_input2.c:434      BEQ L_87
.org 0x723C
    LDI16 RP0,0x0000 ; ahn8_input2.c:436      LDI16 RP0,0x0000
.org 0x7240
    ST16 [0x871B],RP0 ; ahn8_input2.c:437      ST16 [g_release_2+0],RP0
.org 0x7244
    JMP 0x7BDC ; ahn8_input2.c:438      JMP L_14
.org 0x7247
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:442      LDXI16 RP0,[RP3+0]
.org 0x724A
    LDI16 RP1,0x0058 ; ahn8_input2.c:443      LDI16 RP1,0x0058
.org 0x724E
    CMP16 RP0,RP1 ; ahn8_input2.c:444      CMP16 RP0,RP1
.org 0x7250
    BNE +21 ; ahn8_input2.c:445      BNE L_90
.org 0x7252
    LD16 RP0,[0x871F] ; ahn8_input2.c:447      LD16 RP0,[g_caps_6]
.org 0x7256
    OR R0,R1 ; ahn8_input2.c:448      OR R0,R1
.org 0x7258
    LDI16 RP0,0x0000 ; ahn8_input2.c:449      LDI16 RP0,0
.org 0x725C
    BNE +2 ; ahn8_input2.c:450      BNE +2
.org 0x725E
    INC16 RP0 ; ahn8_input2.c:451      INC16 RP0
.org 0x7260
    ST16 [0x871F],RP0 ; ahn8_input2.c:452      ST16 [g_caps_6+0],RP0
.org 0x7264
    JMP 0x7BDC ; ahn8_input2.c:453      JMP L_14
.org 0x7267
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:457      LDXI16 RP0,[RP3+0]
.org 0x726A
    LDI16 RP1,0x0005 ; ahn8_input2.c:458      LDI16 RP1,0x0005
.org 0x726E
    CMP16 RP0,RP1 ; ahn8_input2.c:459      CMP16 RP0,RP1
.org 0x7270
    BNE +7 ; ahn8_input2.c:460      BNE L_93
.org 0x7272
    LDI16 RP0,0x0109 ; ahn8_input2.c:462      LDI16 RP0,0x0109
.org 0x7276
    JMP 0x7BE3 ; ahn8_input2.c:463      JMP L_3
.org 0x7279
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:465      LDXI16 RP0,[RP3+0]
.org 0x727C
    LDI16 RP1,0x0004 ; ahn8_input2.c:466      LDI16 RP1,0x0004
.org 0x7280
    CMP16 RP0,RP1 ; ahn8_input2.c:467      CMP16 RP0,RP1
.org 0x7282
    BNE +7 ; ahn8_input2.c:468      BNE L_95
.org 0x7284
    LDI16 RP0,0x010A ; ahn8_input2.c:470      LDI16 RP0,0x010A
.org 0x7288
    JMP 0x7BE3 ; ahn8_input2.c:471      JMP L_3
.org 0x728B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:474      LDXI16 RP0,[RP3+0]
.org 0x728E
    LDI16 RP1,0x0006 ; ahn8_input2.c:475      LDI16 RP1,0x0006
.org 0x7292
    CMP16 RP0,RP1 ; ahn8_input2.c:476      CMP16 RP0,RP1
.org 0x7294
    BNE +7 ; ahn8_input2.c:477      BNE L_97
.org 0x7296
    LDI16 RP0,0x0108 ; ahn8_input2.c:479      LDI16 RP0,0x0108
.org 0x729A
    JMP 0x7BE3 ; ahn8_input2.c:480      JMP L_3
.org 0x729D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:483      LDXI16 RP0,[RP3+0]
.org 0x72A0
    LDI16 RP1,0x000D ; ahn8_input2.c:484      LDI16 RP1,0x000D
.org 0x72A4
    CMP16 RP0,RP1 ; ahn8_input2.c:485      CMP16 RP0,RP1
.org 0x72A6
    BNE +7 ; ahn8_input2.c:486      BNE L_99
.org 0x72A8
    LDI16 RP0,0x0009 ; ahn8_input2.c:488      LDI16 RP0,0x0009
.org 0x72AC
    JMP 0x7BE3 ; ahn8_input2.c:489      JMP L_3
.org 0x72AF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:492      LDXI16 RP0,[RP3+0]
.org 0x72B2
    LDI16 RP1,0x005A ; ahn8_input2.c:493      LDI16 RP1,0x005A
.org 0x72B6
    CMP16 RP0,RP1 ; ahn8_input2.c:494      CMP16 RP0,RP1
.org 0x72B8
    BNE +7 ; ahn8_input2.c:495      BNE L_101
.org 0x72BA
    LDI16 RP0,0x000A ; ahn8_input2.c:497      LDI16 RP0,0x000A
.org 0x72BE
    JMP 0x7BE3 ; ahn8_input2.c:498      JMP L_3
.org 0x72C1
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:501      LDXI16 RP0,[RP3+0]
.org 0x72C4
    LDI16 RP1,0x0066 ; ahn8_input2.c:502      LDI16 RP1,0x0066
.org 0x72C8
    CMP16 RP0,RP1 ; ahn8_input2.c:503      CMP16 RP0,RP1
.org 0x72CA
    BNE +7 ; ahn8_input2.c:504      BNE L_103
.org 0x72CC
    LDI16 RP0,0x0008 ; ahn8_input2.c:506      LDI16 RP0,0x0008
.org 0x72D0
    JMP 0x7BE3 ; ahn8_input2.c:507      JMP L_3
.org 0x72D3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:510      LDXI16 RP0,[RP3+0]
.org 0x72D6
    LDI16 RP1,0x0076 ; ahn8_input2.c:511      LDI16 RP1,0x0076
.org 0x72DA
    CMP16 RP0,RP1 ; ahn8_input2.c:512      CMP16 RP0,RP1
.org 0x72DC
    BNE +7 ; ahn8_input2.c:513      BNE L_105
.org 0x72DE
    LDI16 RP0,0x001B ; ahn8_input2.c:515      LDI16 RP0,0x001B
.org 0x72E2
    JMP 0x7BE3 ; ahn8_input2.c:516      JMP L_3
.org 0x72E5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:519      LDXI16 RP0,[RP3+0]
.org 0x72E8
    LDI16 RP1,0x0080 ; ahn8_input2.c:520      LDI16 RP1,0x0080
.org 0x72EC
    CMP16 RP0,RP1 ; ahn8_input2.c:521      CMP16 RP0,RP1
.org 0x72EE
    BLO +3 ; ahn8_input2.c:522      BLO L_107
.org 0x72F0
    JMP 0x7BDC ; ahn8_input2.c:524      JMP L_14
.org 0x72F3
    LDI16 RP0,0x872B ; ahn8_input2.c:527      LDI16 RP0,g_normal_18
.org 0x72F7
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:528      LDXI16 RP1,[RP3+0]
.org 0x72FA
    ADD16 RP0,RP1 ; ahn8_input2.c:529      ADD16 RP0,RP1
.org 0x72FC
    LDX R0,[RP0] ; ahn8_input2.c:530      LDX R0,[RP0]
.org 0x72FE
    LDI R1,0x00 ; ahn8_input2.c:531      LDI R1,0
.org 0x7301
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:532      STXI16 [RP3+2],RP0
.org 0x7304
    LD16 RP0,[0x8723] ; ahn8_input2.c:534      LD16 RP0,[g_layout_10]
.org 0x7308
    LDI16 RP1,0x0002 ; ahn8_input2.c:535      LDI16 RP1,0x0002
.org 0x730C
    CMP16 RP0,RP1 ; ahn8_input2.c:536      CMP16 RP0,RP1
.org 0x730E
    BNE +58 ; ahn8_input2.c:537      BNE L_111
.org 0x7310
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:539      LDXI16 RP0,[RP3+0]
.org 0x7313
    LDI16 RP1,0x001A ; ahn8_input2.c:540      LDI16 RP1,0x001A
.org 0x7317
    CMP16 RP0,RP1 ; ahn8_input2.c:541      CMP16 RP0,RP1
.org 0x7319
    BEQ +31 ; ahn8_input2.c:542      BEQ L_113
.org 0x731B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:544      LDXI16 RP0,[RP3+0]
.org 0x731E
    LDI16 RP1,0x0035 ; ahn8_input2.c:545      LDI16 RP1,0x0035
.org 0x7322
    CMP16 RP0,RP1 ; ahn8_input2.c:546      CMP16 RP0,RP1
.org 0x7324
    LDI16 RP0,0x0001 ; ahn8_input2.c:547      LDI16 RP0,1
.org 0x7328
    BEQ +4 ; ahn8_input2.c:548      BEQ +4
.org 0x732A
    LDI16 RP0,0x0000 ; ahn8_input2.c:549      LDI16 RP0,0
.org 0x732E
    OR R0,R1 ; ahn8_input2.c:550      OR R0,R1
.org 0x7330
    LDI16 RP0,0x0000 ; ahn8_input2.c:551      LDI16 RP0,0
.org 0x7334
    BEQ +2 ; ahn8_input2.c:552      BEQ +2
.org 0x7336
    INC16 RP0 ; ahn8_input2.c:553      INC16 RP0
.org 0x7338
    JR +4 ; ahn8_input2.c:554      JR L_114
.org 0x733A
    LDI16 RP0,0x0001 ; ahn8_input2.c:556      LDI16 RP0,1
.org 0x733E
    OR R0,R1 ; ahn8_input2.c:558      OR R0,R1
.org 0x7340
    LDI16 RP0,0x0000 ; ahn8_input2.c:559      LDI16 RP0,0
.org 0x7344
    BEQ +2 ; ahn8_input2.c:560      BEQ +2
.org 0x7346
    INC16 RP0 ; ahn8_input2.c:561      INC16 RP0
.org 0x7348
    JR +4 ; ahn8_input2.c:562      JR L_112
.org 0x734A
    LDI16 RP0,0x0000 ; ahn8_input2.c:564      LDI16 RP0,0
.org 0x734E
    OR R0,R1 ; ahn8_input2.c:566      OR R0,R1
.org 0x7350
    BEQ +24 ; ahn8_input2.c:567      BEQ L_109
.org 0x7352
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:569      LDXI16 RP0,[RP3+0]
.org 0x7355
    LDI16 RP1,0x001A ; ahn8_input2.c:570      LDI16 RP1,0x001A
.org 0x7359
    CMP16 RP0,RP1 ; ahn8_input2.c:571      CMP16 RP0,RP1
.org 0x735B
    BNE +6 ; ahn8_input2.c:572      BNE L_115
.org 0x735D
    LDI16 RP0,0x0079 ; ahn8_input2.c:574      LDI16 RP0,0x0079
.org 0x7361
    JR +4 ; ahn8_input2.c:575      JR L_116
.org 0x7363
    LDI16 RP0,0x007A ; ahn8_input2.c:577      LDI16 RP0,0x007A
.org 0x7367
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:579      STXI16 [RP3+2],RP0
.org 0x736A
    LD16 RP0,[0x8723] ; ahn8_input2.c:582      LD16 RP0,[g_layout_10]
.org 0x736E
    LDI16 RP1,0x0001 ; ahn8_input2.c:583      LDI16 RP1,0x0001
.org 0x7372
    CMP16 RP0,RP1 ; ahn8_input2.c:584      CMP16 RP0,RP1
.org 0x7374
    BEQ +3 ; ahn8_input2.c:585      BEQ +3
.org 0x7376
    JMP 0x7653 ; ahn8_input2.c:586      JMP L_117
.org 0x7379
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:588      LDXI16 RP0,[RP3+0]
.org 0x737C
    LDI16 RP1,0x004C ; ahn8_input2.c:589      LDI16 RP1,0x004C
.org 0x7380
    CMP16 RP0,RP1 ; ahn8_input2.c:590      CMP16 RP0,RP1
.org 0x7382
    BNE +41 ; ahn8_input2.c:591      BNE L_120
.org 0x7384
    LD16 RP0,[0x8719] ; ahn8_input2.c:593      LD16 RP0,[g_shift_0]
.org 0x7388
    LDI16 RP1,0x0000 ; ahn8_input2.c:594      LDI16 RP1,0x0000
.org 0x738C
    CMP16 RP0,RP1 ; ahn8_input2.c:595      CMP16 RP0,RP1
.org 0x738E
    LDI16 RP0,0x0001 ; ahn8_input2.c:596      LDI16 RP0,1
.org 0x7392
    BNE +4 ; ahn8_input2.c:597      BNE +4
.org 0x7394
    LDI16 RP0,0x0000 ; ahn8_input2.c:598      LDI16 RP0,0
.org 0x7398
    LD16 RP1,[0x871F] ; ahn8_input2.c:599      LD16 RP1,[g_caps_6]
.org 0x739C
    CMP16 RP0,RP1 ; ahn8_input2.c:600      CMP16 RP0,RP1
.org 0x739E
    BEQ +6 ; ahn8_input2.c:601      BEQ L_122
.org 0x73A0
    LDI16 RP0,0x00D1 ; ahn8_input2.c:603      LDI16 RP0,0x00D1
.org 0x73A4
    JR +4 ; ahn8_input2.c:604      JR L_123
.org 0x73A6
    LDI16 RP0,0x00F1 ; ahn8_input2.c:606      LDI16 RP0,0x00F1
.org 0x73AA
    JMP 0x7BE3 ; ahn8_input2.c:608      JMP L_3
.org 0x73AD
    LD16 RP0,[0x8725] ; ahn8_input2.c:611      LD16 RP0,[g_mods_12]
.org 0x73B1
    ANDI R0,0x10 ; ahn8_input2.c:612      ANDI R0,16
.org 0x73B4
    LDI R1,0x00 ; ahn8_input2.c:613      LDI R1,0
.org 0x73B7
    OR R0,R1 ; ahn8_input2.c:614      OR R0,R1
.org 0x73B9
    BNE +3 ; ahn8_input2.c:615      BNE +3
.org 0x73BB
    JMP 0x744E ; ahn8_input2.c:616      JMP L_124
.org 0x73BE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:618      LDXI16 RP0,[RP3+0]
.org 0x73C1
    LDI16 RP1,0x001E ; ahn8_input2.c:619      LDI16 RP1,0x001E
.org 0x73C5
    CMP16 RP0,RP1 ; ahn8_input2.c:620      CMP16 RP0,RP1
.org 0x73C7
    BNE +7 ; ahn8_input2.c:621      BNE L_127
.org 0x73C9
    LDI16 RP0,0x0040 ; ahn8_input2.c:623      LDI16 RP0,0x0040
.org 0x73CD
    JMP 0x7BE3 ; ahn8_input2.c:624      JMP L_3
.org 0x73D0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:626      LDXI16 RP0,[RP3+0]
.org 0x73D3
    LDI16 RP1,0x0026 ; ahn8_input2.c:627      LDI16 RP1,0x0026
.org 0x73D7
    CMP16 RP0,RP1 ; ahn8_input2.c:628      CMP16 RP0,RP1
.org 0x73D9
    BNE +7 ; ahn8_input2.c:629      BNE L_129
.org 0x73DB
    LDI16 RP0,0x0023 ; ahn8_input2.c:631      LDI16 RP0,0x0023
.org 0x73DF
    JMP 0x7BE3 ; ahn8_input2.c:632      JMP L_3
.org 0x73E2
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:634      LDXI16 RP0,[RP3+0]
.org 0x73E5
    LDI16 RP1,0x0025 ; ahn8_input2.c:635      LDI16 RP1,0x0025
.org 0x73E9
    CMP16 RP0,RP1 ; ahn8_input2.c:636      CMP16 RP0,RP1
.org 0x73EB
    BNE +7 ; ahn8_input2.c:637      BNE L_131
.org 0x73ED
    LDI16 RP0,0x007E ; ahn8_input2.c:639      LDI16 RP0,0x007E
.org 0x73F1
    JMP 0x7BE3 ; ahn8_input2.c:640      JMP L_3
.org 0x73F4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:643      LDXI16 RP0,[RP3+0]
.org 0x73F7
    LDI16 RP1,0x000E ; ahn8_input2.c:644      LDI16 RP1,0x000E
.org 0x73FB
    CMP16 RP0,RP1 ; ahn8_input2.c:645      CMP16 RP0,RP1
.org 0x73FD
    BNE +7 ; ahn8_input2.c:646      BNE L_133
.org 0x73FF
    LDI16 RP0,0x005C ; ahn8_input2.c:648      LDI16 RP0,0x005C
.org 0x7403
    JMP 0x7BE3 ; ahn8_input2.c:649      JMP L_3
.org 0x7406
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:651      LDXI16 RP0,[RP3+0]
.org 0x7409
    LDI16 RP1,0x0054 ; ahn8_input2.c:652      LDI16 RP1,0x0054
.org 0x740D
    CMP16 RP0,RP1 ; ahn8_input2.c:653      CMP16 RP0,RP1
.org 0x740F
    BNE +7 ; ahn8_input2.c:654      BNE L_135
.org 0x7411
    LDI16 RP0,0x005B ; ahn8_input2.c:656      LDI16 RP0,0x005B
.org 0x7415
    JMP 0x7BE3 ; ahn8_input2.c:657      JMP L_3
.org 0x7418
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:659      LDXI16 RP0,[RP3+0]
.org 0x741B
    LDI16 RP1,0x005B ; ahn8_input2.c:660      LDI16 RP1,0x005B
.org 0x741F
    CMP16 RP0,RP1 ; ahn8_input2.c:661      CMP16 RP0,RP1
.org 0x7421
    BNE +7 ; ahn8_input2.c:662      BNE L_137
.org 0x7423
    LDI16 RP0,0x005D ; ahn8_input2.c:664      LDI16 RP0,0x005D
.org 0x7427
    JMP 0x7BE3 ; ahn8_input2.c:665      JMP L_3
.org 0x742A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:667      LDXI16 RP0,[RP3+0]
.org 0x742D
    LDI16 RP1,0x0052 ; ahn8_input2.c:668      LDI16 RP1,0x0052
.org 0x7431
    CMP16 RP0,RP1 ; ahn8_input2.c:669      CMP16 RP0,RP1
.org 0x7433
    BNE +7 ; ahn8_input2.c:670      BNE L_139
.org 0x7435
    LDI16 RP0,0x007B ; ahn8_input2.c:672      LDI16 RP0,0x007B
.org 0x7439
    JMP 0x7BE3 ; ahn8_input2.c:673      JMP L_3
.org 0x743C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:675      LDXI16 RP0,[RP3+0]
.org 0x743F
    LDI16 RP1,0x005D ; ahn8_input2.c:676      LDI16 RP1,0x005D
.org 0x7443
    CMP16 RP0,RP1 ; ahn8_input2.c:677      CMP16 RP0,RP1
.org 0x7445
    BNE +7 ; ahn8_input2.c:678      BNE L_141
.org 0x7447
    LDI16 RP0,0x007D ; ahn8_input2.c:680      LDI16 RP0,0x007D
.org 0x744B
    JMP 0x7BE3 ; ahn8_input2.c:681      JMP L_3
.org 0x744E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:686      LDXI16 RP0,[RP3+0]
.org 0x7451
    LDI16 RP1,0x0052 ; ahn8_input2.c:687      LDI16 RP1,0x0052
.org 0x7455
    CMP16 RP0,RP1 ; ahn8_input2.c:688      CMP16 RP0,RP1
.org 0x7457
    BNE +25 ; ahn8_input2.c:689      BNE L_143
.org 0x7459
    LD16 RP0,[0x8719] ; ahn8_input2.c:691      LD16 RP0,[g_shift_0]
.org 0x745D
    OR R0,R1 ; ahn8_input2.c:692      OR R0,R1
.org 0x745F
    BEQ +6 ; ahn8_input2.c:693      BEQ L_146
.org 0x7461
    LDI16 RP0,0x0002 ; ahn8_input2.c:695      LDI16 RP0,0x0002
.org 0x7465
    JR +4 ; ahn8_input2.c:696      JR L_147
.org 0x7467
    LDI16 RP0,0x0001 ; ahn8_input2.c:698      LDI16 RP0,0x0001
.org 0x746B
    ST16 [0x8727],RP0 ; ahn8_input2.c:700      ST16 [g_dead_14+0],RP0
.org 0x746F
    JMP 0x7BDC ; ahn8_input2.c:701      JMP L_14
.org 0x7472
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:705      LDXI16 RP0,[RP3+0]
.org 0x7475
    LDI16 RP1,0x0054 ; ahn8_input2.c:706      LDI16 RP1,0x0054
.org 0x7479
    CMP16 RP0,RP1 ; ahn8_input2.c:707      CMP16 RP0,RP1
.org 0x747B
    BNE +25 ; ahn8_input2.c:708      BNE L_148
.org 0x747D
    LD16 RP0,[0x8719] ; ahn8_input2.c:710      LD16 RP0,[g_shift_0]
.org 0x7481
    OR R0,R1 ; ahn8_input2.c:711      OR R0,R1
.org 0x7483
    BEQ +6 ; ahn8_input2.c:712      BEQ L_151
.org 0x7485
    LDI16 RP0,0x0003 ; ahn8_input2.c:714      LDI16 RP0,0x0003
.org 0x7489
    JR +4 ; ahn8_input2.c:715      JR L_152
.org 0x748B
    LDI16 RP0,0x0004 ; ahn8_input2.c:717      LDI16 RP0,0x0004
.org 0x748F
    ST16 [0x8727],RP0 ; ahn8_input2.c:719      ST16 [g_dead_14+0],RP0
.org 0x7493
    JMP 0x7BDC ; ahn8_input2.c:720      JMP L_14
.org 0x7496
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:724      LDXI16 RP0,[RP3+0]
.org 0x7499
    LDI16 RP1,0x005D ; ahn8_input2.c:725      LDI16 RP1,0x005D
.org 0x749D
    CMP16 RP0,RP1 ; ahn8_input2.c:726      CMP16 RP0,RP1
.org 0x749F
    BNE +41 ; ahn8_input2.c:727      BNE L_153
.org 0x74A1
    LD16 RP0,[0x8719] ; ahn8_input2.c:729      LD16 RP0,[g_shift_0]
.org 0x74A5
    LDI16 RP1,0x0000 ; ahn8_input2.c:730      LDI16 RP1,0x0000
.org 0x74A9
    CMP16 RP0,RP1 ; ahn8_input2.c:731      CMP16 RP0,RP1
.org 0x74AB
    LDI16 RP0,0x0001 ; ahn8_input2.c:732      LDI16 RP0,1
.org 0x74AF
    BNE +4 ; ahn8_input2.c:733      BNE +4
.org 0x74B1
    LDI16 RP0,0x0000 ; ahn8_input2.c:734      LDI16 RP0,0
.org 0x74B5
    LD16 RP1,[0x871F] ; ahn8_input2.c:735      LD16 RP1,[g_caps_6]
.org 0x74B9
    CMP16 RP0,RP1 ; ahn8_input2.c:736      CMP16 RP0,RP1
.org 0x74BB
    BEQ +6 ; ahn8_input2.c:737      BEQ L_155
.org 0x74BD
    LDI16 RP0,0x00C7 ; ahn8_input2.c:739      LDI16 RP0,0x00C7
.org 0x74C1
    JR +4 ; ahn8_input2.c:740      JR L_156
.org 0x74C3
    LDI16 RP0,0x00E7 ; ahn8_input2.c:742      LDI16 RP0,0x00E7
.org 0x74C7
    JMP 0x7BE3 ; ahn8_input2.c:744      JMP L_3
.org 0x74CA
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:747      LDXI16 RP0,[RP3+0]
.org 0x74CD
    LDI16 RP1,0x000E ; ahn8_input2.c:748      LDI16 RP1,0x000E
.org 0x74D1
    CMP16 RP0,RP1 ; ahn8_input2.c:749      CMP16 RP0,RP1
.org 0x74D3
    BNE +21 ; ahn8_input2.c:750      BNE L_157
.org 0x74D5
    LD16 RP0,[0x8719] ; ahn8_input2.c:752      LD16 RP0,[g_shift_0]
.org 0x74D9
    OR R0,R1 ; ahn8_input2.c:753      OR R0,R1
.org 0x74DB
    BEQ +6 ; ahn8_input2.c:754      BEQ L_159
.org 0x74DD
    LDI16 RP0,0x00AA ; ahn8_input2.c:756      LDI16 RP0,0x00AA
.org 0x74E1
    JR +4 ; ahn8_input2.c:757      JR L_160
.org 0x74E3
    LDI16 RP0,0x00BA ; ahn8_input2.c:759      LDI16 RP0,0x00BA
.org 0x74E7
    JMP 0x7BE3 ; ahn8_input2.c:761      JMP L_3
.org 0x74EA
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:764      LDXI16 RP0,[RP3+0]
.org 0x74ED
    LDI16 RP1,0x004E ; ahn8_input2.c:765      LDI16 RP1,0x004E
.org 0x74F1
    CMP16 RP0,RP1 ; ahn8_input2.c:766      CMP16 RP0,RP1
.org 0x74F3
    BNE +21 ; ahn8_input2.c:767      BNE L_161
.org 0x74F5
    LD16 RP0,[0x8719] ; ahn8_input2.c:769      LD16 RP0,[g_shift_0]
.org 0x74F9
    OR R0,R1 ; ahn8_input2.c:770      OR R0,R1
.org 0x74FB
    BEQ +6 ; ahn8_input2.c:771      BEQ L_163
.org 0x74FD
    LDI16 RP0,0x003F ; ahn8_input2.c:773      LDI16 RP0,0x003F
.org 0x7501
    JR +4 ; ahn8_input2.c:774      JR L_164
.org 0x7503
    LDI16 RP0,0x0027 ; ahn8_input2.c:776      LDI16 RP0,0x0027
.org 0x7507
    JMP 0x7BE3 ; ahn8_input2.c:778      JMP L_3
.org 0x750A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:781      LDXI16 RP0,[RP3+0]
.org 0x750D
    LDI16 RP1,0x0055 ; ahn8_input2.c:782      LDI16 RP1,0x0055
.org 0x7511
    CMP16 RP0,RP1 ; ahn8_input2.c:783      CMP16 RP0,RP1
.org 0x7513
    BNE +21 ; ahn8_input2.c:784      BNE L_165
.org 0x7515
    LD16 RP0,[0x8719] ; ahn8_input2.c:786      LD16 RP0,[g_shift_0]
.org 0x7519
    OR R0,R1 ; ahn8_input2.c:787      OR R0,R1
.org 0x751B
    BEQ +6 ; ahn8_input2.c:788      BEQ L_167
.org 0x751D
    LDI16 RP0,0x00BF ; ahn8_input2.c:790      LDI16 RP0,0x00BF
.org 0x7521
    JR +4 ; ahn8_input2.c:791      JR L_168
.org 0x7523
    LDI16 RP0,0x00A1 ; ahn8_input2.c:793      LDI16 RP0,0x00A1
.org 0x7527
    JMP 0x7BE3 ; ahn8_input2.c:795      JMP L_3
.org 0x752A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:798      LDXI16 RP0,[RP3+0]
.org 0x752D
    LDI16 RP1,0x005B ; ahn8_input2.c:799      LDI16 RP1,0x005B
.org 0x7531
    CMP16 RP0,RP1 ; ahn8_input2.c:800      CMP16 RP0,RP1
.org 0x7533
    BNE +21 ; ahn8_input2.c:801      BNE L_169
.org 0x7535
    LD16 RP0,[0x8719] ; ahn8_input2.c:803      LD16 RP0,[g_shift_0]
.org 0x7539
    OR R0,R1 ; ahn8_input2.c:804      OR R0,R1
.org 0x753B
    BEQ +6 ; ahn8_input2.c:805      BEQ L_171
.org 0x753D
    LDI16 RP0,0x002A ; ahn8_input2.c:807      LDI16 RP0,0x002A
.org 0x7541
    JR +4 ; ahn8_input2.c:808      JR L_172
.org 0x7543
    LDI16 RP0,0x002B ; ahn8_input2.c:810      LDI16 RP0,0x002B
.org 0x7547
    JMP 0x7BE3 ; ahn8_input2.c:812      JMP L_3
.org 0x754A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:815      LDXI16 RP0,[RP3+0]
.org 0x754D
    LDI16 RP1,0x0041 ; ahn8_input2.c:816      LDI16 RP1,0x0041
.org 0x7551
    CMP16 RP0,RP1 ; ahn8_input2.c:817      CMP16 RP0,RP1
.org 0x7553
    BNE +21 ; ahn8_input2.c:818      BNE L_173
.org 0x7555
    LD16 RP0,[0x8719] ; ahn8_input2.c:820      LD16 RP0,[g_shift_0]
.org 0x7559
    OR R0,R1 ; ahn8_input2.c:821      OR R0,R1
.org 0x755B
    BEQ +6 ; ahn8_input2.c:822      BEQ L_175
.org 0x755D
    LDI16 RP0,0x003B ; ahn8_input2.c:824      LDI16 RP0,0x003B
.org 0x7561
    JR +4 ; ahn8_input2.c:825      JR L_176
.org 0x7563
    LDI16 RP0,0x002C ; ahn8_input2.c:827      LDI16 RP0,0x002C
.org 0x7567
    JMP 0x7BE3 ; ahn8_input2.c:829      JMP L_3
.org 0x756A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:832      LDXI16 RP0,[RP3+0]
.org 0x756D
    LDI16 RP1,0x0049 ; ahn8_input2.c:833      LDI16 RP1,0x0049
.org 0x7571
    CMP16 RP0,RP1 ; ahn8_input2.c:834      CMP16 RP0,RP1
.org 0x7573
    BNE +21 ; ahn8_input2.c:835      BNE L_177
.org 0x7575
    LD16 RP0,[0x8719] ; ahn8_input2.c:837      LD16 RP0,[g_shift_0]
.org 0x7579
    OR R0,R1 ; ahn8_input2.c:838      OR R0,R1
.org 0x757B
    BEQ +6 ; ahn8_input2.c:839      BEQ L_179
.org 0x757D
    LDI16 RP0,0x003A ; ahn8_input2.c:841      LDI16 RP0,0x003A
.org 0x7581
    JR +4 ; ahn8_input2.c:842      JR L_180
.org 0x7583
    LDI16 RP0,0x002E ; ahn8_input2.c:844      LDI16 RP0,0x002E
.org 0x7587
    JMP 0x7BE3 ; ahn8_input2.c:846      JMP L_3
.org 0x758A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:849      LDXI16 RP0,[RP3+0]
.org 0x758D
    LDI16 RP1,0x004A ; ahn8_input2.c:850      LDI16 RP1,0x004A
.org 0x7591
    CMP16 RP0,RP1 ; ahn8_input2.c:851      CMP16 RP0,RP1
.org 0x7593
    BNE +21 ; ahn8_input2.c:852      BNE L_181
.org 0x7595
    LD16 RP0,[0x8719] ; ahn8_input2.c:854      LD16 RP0,[g_shift_0]
.org 0x7599
    OR R0,R1 ; ahn8_input2.c:855      OR R0,R1
.org 0x759B
    BEQ +6 ; ahn8_input2.c:856      BEQ L_183
.org 0x759D
    LDI16 RP0,0x005F ; ahn8_input2.c:858      LDI16 RP0,0x005F
.org 0x75A1
    JR +4 ; ahn8_input2.c:859      JR L_184
.org 0x75A3
    LDI16 RP0,0x002D ; ahn8_input2.c:861      LDI16 RP0,0x002D
.org 0x75A7
    JMP 0x7BE3 ; ahn8_input2.c:863      JMP L_3
.org 0x75AA
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:866      LDXI16 RP0,[RP3+0]
.org 0x75AD
    LDI16 RP1,0x0061 ; ahn8_input2.c:867      LDI16 RP1,0x0061
.org 0x75B1
    CMP16 RP0,RP1 ; ahn8_input2.c:868      CMP16 RP0,RP1
.org 0x75B3
    BNE +21 ; ahn8_input2.c:869      BNE L_185
.org 0x75B5
    LD16 RP0,[0x8719] ; ahn8_input2.c:871      LD16 RP0,[g_shift_0]
.org 0x75B9
    OR R0,R1 ; ahn8_input2.c:872      OR R0,R1
.org 0x75BB
    BEQ +6 ; ahn8_input2.c:873      BEQ L_187
.org 0x75BD
    LDI16 RP0,0x003E ; ahn8_input2.c:875      LDI16 RP0,0x003E
.org 0x75C1
    JR +4 ; ahn8_input2.c:876      JR L_188
.org 0x75C3
    LDI16 RP0,0x003C ; ahn8_input2.c:878      LDI16 RP0,0x003C
.org 0x75C7
    JMP 0x7BE3 ; ahn8_input2.c:880      JMP L_3
.org 0x75CA
    LD16 RP0,[0x8719] ; ahn8_input2.c:883      LD16 RP0,[g_shift_0]
.org 0x75CE
    OR R0,R1 ; ahn8_input2.c:884      OR R0,R1
.org 0x75D0
    BNE +3 ; ahn8_input2.c:885      BNE +3
.org 0x75D2
    JMP 0x7653 ; ahn8_input2.c:886      JMP L_189
.org 0x75D5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:888      LDXI16 RP0,[RP3+0]
.org 0x75D8
    LDI16 RP1,0x001E ; ahn8_input2.c:889      LDI16 RP1,0x001E
.org 0x75DC
    CMP16 RP0,RP1 ; ahn8_input2.c:890      CMP16 RP0,RP1
.org 0x75DE
    BNE +7 ; ahn8_input2.c:891      BNE L_192
.org 0x75E0
    LDI16 RP0,0x0022 ; ahn8_input2.c:893      LDI16 RP0,0x0022
.org 0x75E4
    JMP 0x7BE3 ; ahn8_input2.c:894      JMP L_3
.org 0x75E7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:896      LDXI16 RP0,[RP3+0]
.org 0x75EA
    LDI16 RP1,0x0026 ; ahn8_input2.c:897      LDI16 RP1,0x0026
.org 0x75EE
    CMP16 RP0,RP1 ; ahn8_input2.c:898      CMP16 RP0,RP1
.org 0x75F0
    BNE +7 ; ahn8_input2.c:899      BNE L_194
.org 0x75F2
    LDI16 RP0,0x00B7 ; ahn8_input2.c:901      LDI16 RP0,0x00B7
.org 0x75F6
    JMP 0x7BE3 ; ahn8_input2.c:902      JMP L_3
.org 0x75F9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:905      LDXI16 RP0,[RP3+0]
.org 0x75FC
    LDI16 RP1,0x0036 ; ahn8_input2.c:906      LDI16 RP1,0x0036
.org 0x7600
    CMP16 RP0,RP1 ; ahn8_input2.c:907      CMP16 RP0,RP1
.org 0x7602
    BNE +7 ; ahn8_input2.c:908      BNE L_196
.org 0x7604
    LDI16 RP0,0x0026 ; ahn8_input2.c:910      LDI16 RP0,0x0026
.org 0x7608
    JMP 0x7BE3 ; ahn8_input2.c:911      JMP L_3
.org 0x760B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:913      LDXI16 RP0,[RP3+0]
.org 0x760E
    LDI16 RP1,0x003D ; ahn8_input2.c:914      LDI16 RP1,0x003D
.org 0x7612
    CMP16 RP0,RP1 ; ahn8_input2.c:915      CMP16 RP0,RP1
.org 0x7614
    BNE +7 ; ahn8_input2.c:916      BNE L_198
.org 0x7616
    LDI16 RP0,0x002F ; ahn8_input2.c:918      LDI16 RP0,0x002F
.org 0x761A
    JMP 0x7BE3 ; ahn8_input2.c:919      JMP L_3
.org 0x761D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:921      LDXI16 RP0,[RP3+0]
.org 0x7620
    LDI16 RP1,0x003E ; ahn8_input2.c:922      LDI16 RP1,0x003E
.org 0x7624
    CMP16 RP0,RP1 ; ahn8_input2.c:923      CMP16 RP0,RP1
.org 0x7626
    BNE +7 ; ahn8_input2.c:924      BNE L_200
.org 0x7628
    LDI16 RP0,0x0028 ; ahn8_input2.c:926      LDI16 RP0,0x0028
.org 0x762C
    JMP 0x7BE3 ; ahn8_input2.c:927      JMP L_3
.org 0x762F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:930      LDXI16 RP0,[RP3+0]
.org 0x7632
    LDI16 RP1,0x0046 ; ahn8_input2.c:931      LDI16 RP1,0x0046
.org 0x7636
    CMP16 RP0,RP1 ; ahn8_input2.c:932      CMP16 RP0,RP1
.org 0x7638
    BNE +7 ; ahn8_input2.c:933      BNE L_202
.org 0x763A
    LDI16 RP0,0x0029 ; ahn8_input2.c:935      LDI16 RP0,0x0029
.org 0x763E
    JMP 0x7BE3 ; ahn8_input2.c:936      JMP L_3
.org 0x7641
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:938      LDXI16 RP0,[RP3+0]
.org 0x7644
    LDI16 RP1,0x0045 ; ahn8_input2.c:939      LDI16 RP1,0x0045
.org 0x7648
    CMP16 RP0,RP1 ; ahn8_input2.c:940      CMP16 RP0,RP1
.org 0x764A
    BNE +7 ; ahn8_input2.c:941      BNE L_204
.org 0x764C
    LDI16 RP0,0x003D ; ahn8_input2.c:943      LDI16 RP0,0x003D
.org 0x7650
    JMP 0x7BE3 ; ahn8_input2.c:944      JMP L_3
.org 0x7653
    LD16 RP0,[0x8723] ; ahn8_input2.c:951      LD16 RP0,[g_layout_10]
.org 0x7657
    LDI16 RP1,0x0002 ; ahn8_input2.c:952      LDI16 RP1,0x0002
.org 0x765B
    CMP16 RP0,RP1 ; ahn8_input2.c:953      CMP16 RP0,RP1
.org 0x765D
    BEQ +3 ; ahn8_input2.c:954      BEQ +3
.org 0x765F
    JMP 0x779F ; ahn8_input2.c:955      JMP L_206
.org 0x7662
    LDI16 RP0,0x0000 ; ahn8_input2.c:957      LDI16 RP0,0x0000
.org 0x7666
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:958      STXI16 [RP3+6],RP0
.org 0x7669
    LDI16 RP0,0x0000 ; ahn8_input2.c:960      LDI16 RP0,0x0000
.org 0x766D
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:961      STXI16 [RP3+8],RP0
.org 0x7670
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:964      LDXI16 RP0,[RP3+0]
.org 0x7673
    LDI16 RP1,0x0061 ; ahn8_input2.c:965      LDI16 RP1,0x0061
.org 0x7677
    CMP16 RP0,RP1 ; ahn8_input2.c:966      CMP16 RP0,RP1
.org 0x7679
    BNE +14 ; ahn8_input2.c:967      BNE L_211
.org 0x767B
    LDI16 RP0,0x00ED ; ahn8_input2.c:969      LDI16 RP0,0x00ED
.org 0x767F
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:970      STXI16 [RP3+6],RP0
.org 0x7682
    LDI16 RP0,0x00CD ; ahn8_input2.c:971      LDI16 RP0,0x00CD
.org 0x7686
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:972      STXI16 [RP3+8],RP0
.org 0x7689
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:976      LDXI16 RP0,[RP3+0]
.org 0x768C
    LDI16 RP1,0x000E ; ahn8_input2.c:977      LDI16 RP1,0x000E
.org 0x7690
    CMP16 RP0,RP1 ; ahn8_input2.c:978      CMP16 RP0,RP1
.org 0x7692
    BNE +21 ; ahn8_input2.c:979      BNE L_214
.org 0x7694
    LD16 RP0,[0x8719] ; ahn8_input2.c:981      LD16 RP0,[g_shift_0]
.org 0x7698
    OR R0,R1 ; ahn8_input2.c:982      OR R0,R1
.org 0x769A
    BEQ +6 ; ahn8_input2.c:983      BEQ L_216
.org 0x769C
    LDI16 RP0,0x00A7 ; ahn8_input2.c:985      LDI16 RP0,0x00A7
.org 0x76A0
    JR +4 ; ahn8_input2.c:986      JR L_217
.org 0x76A2
    LDI16 RP0,0x0030 ; ahn8_input2.c:988      LDI16 RP0,0x0030
.org 0x76A6
    JMP 0x7BE3 ; ahn8_input2.c:990      JMP L_3
.org 0x76A9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:993      LDXI16 RP0,[RP3+0]
.org 0x76AC
    LDI16 RP1,0x0045 ; ahn8_input2.c:994      LDI16 RP1,0x0045
.org 0x76B0
    CMP16 RP0,RP1 ; ahn8_input2.c:995      CMP16 RP0,RP1
.org 0x76B2
    BNE +14 ; ahn8_input2.c:996      BNE L_218
.org 0x76B4
    LDI16 RP0,0x00F6 ; ahn8_input2.c:998      LDI16 RP0,0x00F6
.org 0x76B8
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:999      STXI16 [RP3+6],RP0
.org 0x76BB
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1000      LDI16 RP0,0x00D6
.org 0x76BF
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1001      STXI16 [RP3+8],RP0
.org 0x76C2
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1005      LDXI16 RP0,[RP3+0]
.org 0x76C5
    LDI16 RP1,0x004E ; ahn8_input2.c:1006      LDI16 RP1,0x004E
.org 0x76C9
    CMP16 RP0,RP1 ; ahn8_input2.c:1007      CMP16 RP0,RP1
.org 0x76CB
    BNE +14 ; ahn8_input2.c:1008      BNE L_221
.org 0x76CD
    LDI16 RP0,0x00FC ; ahn8_input2.c:1010      LDI16 RP0,0x00FC
.org 0x76D1
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1011      STXI16 [RP3+6],RP0
.org 0x76D4
    LDI16 RP0,0x00DC ; ahn8_input2.c:1012      LDI16 RP0,0x00DC
.org 0x76D8
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1013      STXI16 [RP3+8],RP0
.org 0x76DB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1017      LDXI16 RP0,[RP3+0]
.org 0x76DE
    LDI16 RP1,0x0055 ; ahn8_input2.c:1018      LDI16 RP1,0x0055
.org 0x76E2
    CMP16 RP0,RP1 ; ahn8_input2.c:1019      CMP16 RP0,RP1
.org 0x76E4
    BNE +14 ; ahn8_input2.c:1020      BNE L_224
.org 0x76E6
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1022      LDI16 RP0,0x00F3
.org 0x76EA
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1023      STXI16 [RP3+6],RP0
.org 0x76ED
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1024      LDI16 RP0,0x00D3
.org 0x76F1
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1025      STXI16 [RP3+8],RP0
.org 0x76F4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1029      LDXI16 RP0,[RP3+0]
.org 0x76F7
    LDI16 RP1,0x0054 ; ahn8_input2.c:1030      LDI16 RP1,0x0054
.org 0x76FB
    CMP16 RP0,RP1 ; ahn8_input2.c:1031      CMP16 RP0,RP1
.org 0x76FD
    BNE +14 ; ahn8_input2.c:1032      BNE L_227
.org 0x76FF
    LDI16 RP0,0x0081 ; ahn8_input2.c:1034      LDI16 RP0,0x0081
.org 0x7703
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1035      STXI16 [RP3+6],RP0
.org 0x7706
    LDI16 RP0,0x0080 ; ahn8_input2.c:1036      LDI16 RP0,0x0080
.org 0x770A
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1037      STXI16 [RP3+8],RP0
.org 0x770D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1041      LDXI16 RP0,[RP3+0]
.org 0x7710
    LDI16 RP1,0x005B ; ahn8_input2.c:1042      LDI16 RP1,0x005B
.org 0x7714
    CMP16 RP0,RP1 ; ahn8_input2.c:1043      CMP16 RP0,RP1
.org 0x7716
    BNE +14 ; ahn8_input2.c:1044      BNE L_230
.org 0x7718
    LDI16 RP0,0x00FA ; ahn8_input2.c:1046      LDI16 RP0,0x00FA
.org 0x771C
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1047      STXI16 [RP3+6],RP0
.org 0x771F
    LDI16 RP0,0x00DA ; ahn8_input2.c:1048      LDI16 RP0,0x00DA
.org 0x7723
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1049      STXI16 [RP3+8],RP0
.org 0x7726
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1053      LDXI16 RP0,[RP3+0]
.org 0x7729
    LDI16 RP1,0x004C ; ahn8_input2.c:1054      LDI16 RP1,0x004C
.org 0x772D
    CMP16 RP0,RP1 ; ahn8_input2.c:1055      CMP16 RP0,RP1
.org 0x772F
    BNE +14 ; ahn8_input2.c:1056      BNE L_233
.org 0x7731
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1058      LDI16 RP0,0x00E9
.org 0x7735
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1059      STXI16 [RP3+6],RP0
.org 0x7738
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1060      LDI16 RP0,0x00C9
.org 0x773C
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1061      STXI16 [RP3+8],RP0
.org 0x773F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1065      LDXI16 RP0,[RP3+0]
.org 0x7742
    LDI16 RP1,0x0052 ; ahn8_input2.c:1066      LDI16 RP1,0x0052
.org 0x7746
    CMP16 RP0,RP1 ; ahn8_input2.c:1067      CMP16 RP0,RP1
.org 0x7748
    BNE +14 ; ahn8_input2.c:1068      BNE L_236
.org 0x774A
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1070      LDI16 RP0,0x00E1
.org 0x774E
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1071      STXI16 [RP3+6],RP0
.org 0x7751
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1072      LDI16 RP0,0x00C1
.org 0x7755
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1073      STXI16 [RP3+8],RP0
.org 0x7758
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1077      LDXI16 RP0,[RP3+0]
.org 0x775B
    LDI16 RP1,0x005D ; ahn8_input2.c:1078      LDI16 RP1,0x005D
.org 0x775F
    CMP16 RP0,RP1 ; ahn8_input2.c:1079      CMP16 RP0,RP1
.org 0x7761
    BNE +14 ; ahn8_input2.c:1080      BNE L_239
.org 0x7763
    LDI16 RP0,0x0083 ; ahn8_input2.c:1082      LDI16 RP0,0x0083
.org 0x7767
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1083      STXI16 [RP3+6],RP0
.org 0x776A
    LDI16 RP0,0x0082 ; ahn8_input2.c:1084      LDI16 RP0,0x0082
.org 0x776E
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1085      STXI16 [RP3+8],RP0
.org 0x7771
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1089      LDXI16 RP0,[RP3+6]
.org 0x7774
    OR R0,R1 ; ahn8_input2.c:1090      OR R0,R1
.org 0x7776
    BEQ +39 ; ahn8_input2.c:1091      BEQ L_242
.org 0x7778
    LD16 RP0,[0x8719] ; ahn8_input2.c:1093      LD16 RP0,[g_shift_0]
.org 0x777C
    LDI16 RP1,0x0000 ; ahn8_input2.c:1094      LDI16 RP1,0x0000
.org 0x7780
    CMP16 RP0,RP1 ; ahn8_input2.c:1095      CMP16 RP0,RP1
.org 0x7782
    LDI16 RP0,0x0001 ; ahn8_input2.c:1096      LDI16 RP0,1
.org 0x7786
    BNE +4 ; ahn8_input2.c:1097      BNE +4
.org 0x7788
    LDI16 RP0,0x0000 ; ahn8_input2.c:1098      LDI16 RP0,0
.org 0x778C
    LD16 RP1,[0x871F] ; ahn8_input2.c:1099      LD16 RP1,[g_caps_6]
.org 0x7790
    CMP16 RP0,RP1 ; ahn8_input2.c:1100      CMP16 RP0,RP1
.org 0x7792
    BEQ +5 ; ahn8_input2.c:1101      BEQ L_244
.org 0x7794
    LDXI16 RP0,[RP3+8] ; ahn8_input2.c:1103      LDXI16 RP0,[RP3+8]
.org 0x7797
    JR +3 ; ahn8_input2.c:1104      JR L_245
.org 0x7799
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1106      LDXI16 RP0,[RP3+6]
.org 0x779C
    JMP 0x7BE3 ; ahn8_input2.c:1108      JMP L_3
.org 0x779F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1113      LDXI16 RP0,[RP3+2]
.org 0x77A2
    LDI16 RP1,0x0061 ; ahn8_input2.c:1114      LDI16 RP1,0x0061
.org 0x77A6
    CMP16 RP0,RP1 ; ahn8_input2.c:1115      CMP16 RP0,RP1
.org 0x77A8
    BLO +31 ; ahn8_input2.c:1116      BLO L_248
.org 0x77AA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1118      LDXI16 RP0,[RP3+2]
.org 0x77AD
    LDI16 RP1,0x007A ; ahn8_input2.c:1119      LDI16 RP1,0x007A
.org 0x77B1
    CMP16 RP0,RP1 ; ahn8_input2.c:1120      CMP16 RP0,RP1
.org 0x77B3
    LDI16 RP0,0x0001 ; ahn8_input2.c:1121      LDI16 RP0,1
.org 0x77B7
    BLS +4 ; ahn8_input2.c:1122      BLS +4
.org 0x77B9
    LDI16 RP0,0x0000 ; ahn8_input2.c:1123      LDI16 RP0,0
.org 0x77BD
    OR R0,R1 ; ahn8_input2.c:1124      OR R0,R1
.org 0x77BF
    LDI16 RP0,0x0000 ; ahn8_input2.c:1125      LDI16 RP0,0
.org 0x77C3
    BEQ +2 ; ahn8_input2.c:1126      BEQ +2
.org 0x77C5
    INC16 RP0 ; ahn8_input2.c:1127      INC16 RP0
.org 0x77C7
    JR +4 ; ahn8_input2.c:1128      JR L_249
.org 0x77C9
    LDI16 RP0,0x0000 ; ahn8_input2.c:1130      LDI16 RP0,0
.org 0x77CD
    OR R0,R1 ; ahn8_input2.c:1132      OR R0,R1
.org 0x77CF
    BEQ +42 ; ahn8_input2.c:1133      BEQ L_246
.org 0x77D1
    LD16 RP0,[0x8719] ; ahn8_input2.c:1135      LD16 RP0,[g_shift_0]
.org 0x77D5
    LDI16 RP1,0x0000 ; ahn8_input2.c:1136      LDI16 RP1,0x0000
.org 0x77D9
    CMP16 RP0,RP1 ; ahn8_input2.c:1137      CMP16 RP0,RP1
.org 0x77DB
    LDI16 RP0,0x0001 ; ahn8_input2.c:1138      LDI16 RP0,1
.org 0x77DF
    BNE +4 ; ahn8_input2.c:1139      BNE +4
.org 0x77E1
    LDI16 RP0,0x0000 ; ahn8_input2.c:1140      LDI16 RP0,0
.org 0x77E5
    LD16 RP1,[0x871F] ; ahn8_input2.c:1141      LD16 RP1,[g_caps_6]
.org 0x77E9
    CMP16 RP0,RP1 ; ahn8_input2.c:1142      CMP16 RP0,RP1
.org 0x77EB
    BEQ +12 ; ahn8_input2.c:1143      BEQ L_251
.org 0x77ED
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1145      LDXI16 RP0,[RP3+2]
.org 0x77F0
    LDI16 RP1,0x0020 ; ahn8_input2.c:1146      LDI16 RP1,0x0020
.org 0x77F4
    SUB16 RP0,RP1 ; ahn8_input2.c:1147      SUB16 RP0,RP1
.org 0x77F6
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1148      STXI16 [RP3+2],RP0
.org 0x77F9
    JR +25 ; ahn8_input2.c:1151      JR L_247
.org 0x77FB
    LD16 RP0,[0x8719] ; ahn8_input2.c:1154      LD16 RP0,[g_shift_0]
.org 0x77FF
    OR R0,R1 ; ahn8_input2.c:1155      OR R0,R1
.org 0x7801
    BEQ +17 ; ahn8_input2.c:1156      BEQ L_253
.org 0x7803
    LDI16 RP0,0x87AB ; ahn8_input2.c:1158      LDI16 RP0,g_upper_146
.org 0x7807
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:1159      LDXI16 RP1,[RP3+0]
.org 0x780A
    ADD16 RP0,RP1 ; ahn8_input2.c:1160      ADD16 RP0,RP1
.org 0x780C
    LDX R0,[RP0] ; ahn8_input2.c:1161      LDX R0,[RP0]
.org 0x780E
    LDI R1,0x00 ; ahn8_input2.c:1162      LDI R1,0
.org 0x7811
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1163      STXI16 [RP3+2],RP0
.org 0x7814
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1167      LDXI16 RP0,[RP3+2]
.org 0x7817
    OR R0,R1 ; ahn8_input2.c:1168      OR R0,R1
.org 0x7819
    BEQ +16 ; ahn8_input2.c:1169      BEQ L_257
.org 0x781B
    LD16 RP0,[0x8727] ; ahn8_input2.c:1171      LD16 RP0,[g_dead_14]
.org 0x781F
    OR R0,R1 ; ahn8_input2.c:1172      OR R0,R1
.org 0x7821
    LDI16 RP0,0x0000 ; ahn8_input2.c:1173      LDI16 RP0,0
.org 0x7825
    BEQ +2 ; ahn8_input2.c:1174      BEQ +2
.org 0x7827
    INC16 RP0 ; ahn8_input2.c:1175      INC16 RP0
.org 0x7829
    JR +4 ; ahn8_input2.c:1176      JR L_258
.org 0x782B
    LDI16 RP0,0x0000 ; ahn8_input2.c:1178      LDI16 RP0,0
.org 0x782F
    OR R0,R1 ; ahn8_input2.c:1180      OR R0,R1
.org 0x7831
    BNE +3 ; ahn8_input2.c:1181      BNE +3
.org 0x7833
    JMP 0x7BD0 ; ahn8_input2.c:1182      JMP L_255
.org 0x7836
    LD16 RP0,[0x8727] ; ahn8_input2.c:1184      LD16 RP0,[g_dead_14]
.org 0x783A
    STXI16 [RP3+4],RP0 ; ahn8_input2.c:1185      STXI16 [RP3+4],RP0
.org 0x783D
    LDI16 RP0,0x0000 ; ahn8_input2.c:1186      LDI16 RP0,0x0000
.org 0x7841
    ST16 [0x8727],RP0 ; ahn8_input2.c:1187      ST16 [g_dead_14+0],RP0
.org 0x7845
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1189      LDXI16 RP0,[RP3+2]
.org 0x7848
    LDI16 RP1,0x0020 ; ahn8_input2.c:1190      LDI16 RP1,0x0020
.org 0x784C
    CMP16 RP0,RP1 ; ahn8_input2.c:1191      CMP16 RP0,RP1
.org 0x784E
    BNE +58 ; ahn8_input2.c:1192      BNE L_260
.org 0x7850
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1194      LDXI16 RP0,[RP3+4]
.org 0x7853
    LDI16 RP1,0x0001 ; ahn8_input2.c:1195      LDI16 RP1,0x0001
.org 0x7857
    CMP16 RP0,RP1 ; ahn8_input2.c:1196      CMP16 RP0,RP1
.org 0x7859
    BNE +6 ; ahn8_input2.c:1197      BNE L_262
.org 0x785B
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1199      LDI16 RP0,0x00B4
.org 0x785F
    JR +38 ; ahn8_input2.c:1200      JR L_263
.org 0x7861
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1202      LDXI16 RP0,[RP3+4]
.org 0x7864
    LDI16 RP1,0x0002 ; ahn8_input2.c:1203      LDI16 RP1,0x0002
.org 0x7868
    CMP16 RP0,RP1 ; ahn8_input2.c:1204      CMP16 RP0,RP1
.org 0x786A
    BNE +6 ; ahn8_input2.c:1205      BNE L_264
.org 0x786C
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1207      LDI16 RP0,0x00A8
.org 0x7870
    JR +21 ; ahn8_input2.c:1208      JR L_265
.org 0x7872
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1210      LDXI16 RP0,[RP3+4]
.org 0x7875
    LDI16 RP1,0x0003 ; ahn8_input2.c:1211      LDI16 RP1,0x0003
.org 0x7879
    CMP16 RP0,RP1 ; ahn8_input2.c:1212      CMP16 RP0,RP1
.org 0x787B
    BNE +6 ; ahn8_input2.c:1213      BNE L_266
.org 0x787D
    LDI16 RP0,0x005E ; ahn8_input2.c:1215      LDI16 RP0,0x005E
.org 0x7881
    JR +4 ; ahn8_input2.c:1216      JR L_267
.org 0x7883
    LDI16 RP0,0x0060 ; ahn8_input2.c:1218      LDI16 RP0,0x0060
.org 0x7887
    JMP 0x7BE3 ; ahn8_input2.c:1222      JMP L_3
.org 0x788A
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1225      LDXI16 RP0,[RP3+4]
.org 0x788D
    LDI16 RP1,0x0001 ; ahn8_input2.c:1226      LDI16 RP1,0x0001
.org 0x7891
    CMP16 RP0,RP1 ; ahn8_input2.c:1227      CMP16 RP0,RP1
.org 0x7893
    BEQ +3 ; ahn8_input2.c:1228      BEQ +3
.org 0x7895
    JMP 0x794C ; ahn8_input2.c:1229      JMP L_268
.org 0x7898
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1231      LDXI16 RP0,[RP3+2]
.org 0x789B
    LDI16 RP1,0x0061 ; ahn8_input2.c:1232      LDI16 RP1,0x0061
.org 0x789F
    CMP16 RP0,RP1 ; ahn8_input2.c:1233      CMP16 RP0,RP1
.org 0x78A1
    BNE +7 ; ahn8_input2.c:1234      BNE L_271
.org 0x78A3
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1236      LDI16 RP0,0x00E1
.org 0x78A7
    JMP 0x7BE3 ; ahn8_input2.c:1237      JMP L_3
.org 0x78AA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1239      LDXI16 RP0,[RP3+2]
.org 0x78AD
    LDI16 RP1,0x0065 ; ahn8_input2.c:1240      LDI16 RP1,0x0065
.org 0x78B1
    CMP16 RP0,RP1 ; ahn8_input2.c:1241      CMP16 RP0,RP1
.org 0x78B3
    BNE +7 ; ahn8_input2.c:1242      BNE L_273
.org 0x78B5
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1244      LDI16 RP0,0x00E9
.org 0x78B9
    JMP 0x7BE3 ; ahn8_input2.c:1245      JMP L_3
.org 0x78BC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1247      LDXI16 RP0,[RP3+2]
.org 0x78BF
    LDI16 RP1,0x0069 ; ahn8_input2.c:1248      LDI16 RP1,0x0069
.org 0x78C3
    CMP16 RP0,RP1 ; ahn8_input2.c:1249      CMP16 RP0,RP1
.org 0x78C5
    BNE +7 ; ahn8_input2.c:1250      BNE L_275
.org 0x78C7
    LDI16 RP0,0x00ED ; ahn8_input2.c:1252      LDI16 RP0,0x00ED
.org 0x78CB
    JMP 0x7BE3 ; ahn8_input2.c:1253      JMP L_3
.org 0x78CE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1255      LDXI16 RP0,[RP3+2]
.org 0x78D1
    LDI16 RP1,0x006F ; ahn8_input2.c:1256      LDI16 RP1,0x006F
.org 0x78D5
    CMP16 RP0,RP1 ; ahn8_input2.c:1257      CMP16 RP0,RP1
.org 0x78D7
    BNE +7 ; ahn8_input2.c:1258      BNE L_277
.org 0x78D9
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1260      LDI16 RP0,0x00F3
.org 0x78DD
    JMP 0x7BE3 ; ahn8_input2.c:1261      JMP L_3
.org 0x78E0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1263      LDXI16 RP0,[RP3+2]
.org 0x78E3
    LDI16 RP1,0x0075 ; ahn8_input2.c:1264      LDI16 RP1,0x0075
.org 0x78E7
    CMP16 RP0,RP1 ; ahn8_input2.c:1265      CMP16 RP0,RP1
.org 0x78E9
    BNE +7 ; ahn8_input2.c:1266      BNE L_279
.org 0x78EB
    LDI16 RP0,0x00FA ; ahn8_input2.c:1268      LDI16 RP0,0x00FA
.org 0x78EF
    JMP 0x7BE3 ; ahn8_input2.c:1269      JMP L_3
.org 0x78F2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1272      LDXI16 RP0,[RP3+2]
.org 0x78F5
    LDI16 RP1,0x0041 ; ahn8_input2.c:1273      LDI16 RP1,0x0041
.org 0x78F9
    CMP16 RP0,RP1 ; ahn8_input2.c:1274      CMP16 RP0,RP1
.org 0x78FB
    BNE +7 ; ahn8_input2.c:1275      BNE L_281
.org 0x78FD
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1277      LDI16 RP0,0x00C1
.org 0x7901
    JMP 0x7BE3 ; ahn8_input2.c:1278      JMP L_3
.org 0x7904
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1280      LDXI16 RP0,[RP3+2]
.org 0x7907
    LDI16 RP1,0x0045 ; ahn8_input2.c:1281      LDI16 RP1,0x0045
.org 0x790B
    CMP16 RP0,RP1 ; ahn8_input2.c:1282      CMP16 RP0,RP1
.org 0x790D
    BNE +7 ; ahn8_input2.c:1283      BNE L_283
.org 0x790F
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1285      LDI16 RP0,0x00C9
.org 0x7913
    JMP 0x7BE3 ; ahn8_input2.c:1286      JMP L_3
.org 0x7916
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1288      LDXI16 RP0,[RP3+2]
.org 0x7919
    LDI16 RP1,0x0049 ; ahn8_input2.c:1289      LDI16 RP1,0x0049
.org 0x791D
    CMP16 RP0,RP1 ; ahn8_input2.c:1290      CMP16 RP0,RP1
.org 0x791F
    BNE +7 ; ahn8_input2.c:1291      BNE L_285
.org 0x7921
    LDI16 RP0,0x00CD ; ahn8_input2.c:1293      LDI16 RP0,0x00CD
.org 0x7925
    JMP 0x7BE3 ; ahn8_input2.c:1294      JMP L_3
.org 0x7928
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1296      LDXI16 RP0,[RP3+2]
.org 0x792B
    LDI16 RP1,0x004F ; ahn8_input2.c:1297      LDI16 RP1,0x004F
.org 0x792F
    CMP16 RP0,RP1 ; ahn8_input2.c:1298      CMP16 RP0,RP1
.org 0x7931
    BNE +7 ; ahn8_input2.c:1299      BNE L_287
.org 0x7933
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1301      LDI16 RP0,0x00D3
.org 0x7937
    JMP 0x7BE3 ; ahn8_input2.c:1302      JMP L_3
.org 0x793A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1304      LDXI16 RP0,[RP3+2]
.org 0x793D
    LDI16 RP1,0x0055 ; ahn8_input2.c:1305      LDI16 RP1,0x0055
.org 0x7941
    CMP16 RP0,RP1 ; ahn8_input2.c:1306      CMP16 RP0,RP1
.org 0x7943
    BNE +7 ; ahn8_input2.c:1307      BNE L_289
.org 0x7945
    LDI16 RP0,0x00DA ; ahn8_input2.c:1309      LDI16 RP0,0x00DA
.org 0x7949
    JMP 0x7BE3 ; ahn8_input2.c:1310      JMP L_3
.org 0x794C
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1315      LDXI16 RP0,[RP3+4]
.org 0x794F
    LDI16 RP1,0x0002 ; ahn8_input2.c:1316      LDI16 RP1,0x0002
.org 0x7953
    CMP16 RP0,RP1 ; ahn8_input2.c:1317      CMP16 RP0,RP1
.org 0x7955
    BEQ +3 ; ahn8_input2.c:1318      BEQ +3
.org 0x7957
    JMP 0x7A0E ; ahn8_input2.c:1319      JMP L_291
.org 0x795A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1321      LDXI16 RP0,[RP3+2]
.org 0x795D
    LDI16 RP1,0x0061 ; ahn8_input2.c:1322      LDI16 RP1,0x0061
.org 0x7961
    CMP16 RP0,RP1 ; ahn8_input2.c:1323      CMP16 RP0,RP1
.org 0x7963
    BNE +7 ; ahn8_input2.c:1324      BNE L_294
.org 0x7965
    LDI16 RP0,0x00E4 ; ahn8_input2.c:1326      LDI16 RP0,0x00E4
.org 0x7969
    JMP 0x7BE3 ; ahn8_input2.c:1327      JMP L_3
.org 0x796C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1329      LDXI16 RP0,[RP3+2]
.org 0x796F
    LDI16 RP1,0x0065 ; ahn8_input2.c:1330      LDI16 RP1,0x0065
.org 0x7973
    CMP16 RP0,RP1 ; ahn8_input2.c:1331      CMP16 RP0,RP1
.org 0x7975
    BNE +7 ; ahn8_input2.c:1332      BNE L_296
.org 0x7977
    LDI16 RP0,0x00EB ; ahn8_input2.c:1334      LDI16 RP0,0x00EB
.org 0x797B
    JMP 0x7BE3 ; ahn8_input2.c:1335      JMP L_3
.org 0x797E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1337      LDXI16 RP0,[RP3+2]
.org 0x7981
    LDI16 RP1,0x0069 ; ahn8_input2.c:1338      LDI16 RP1,0x0069
.org 0x7985
    CMP16 RP0,RP1 ; ahn8_input2.c:1339      CMP16 RP0,RP1
.org 0x7987
    BNE +7 ; ahn8_input2.c:1340      BNE L_298
.org 0x7989
    LDI16 RP0,0x00EF ; ahn8_input2.c:1342      LDI16 RP0,0x00EF
.org 0x798D
    JMP 0x7BE3 ; ahn8_input2.c:1343      JMP L_3
.org 0x7990
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1345      LDXI16 RP0,[RP3+2]
.org 0x7993
    LDI16 RP1,0x006F ; ahn8_input2.c:1346      LDI16 RP1,0x006F
.org 0x7997
    CMP16 RP0,RP1 ; ahn8_input2.c:1347      CMP16 RP0,RP1
.org 0x7999
    BNE +7 ; ahn8_input2.c:1348      BNE L_300
.org 0x799B
    LDI16 RP0,0x00F6 ; ahn8_input2.c:1350      LDI16 RP0,0x00F6
.org 0x799F
    JMP 0x7BE3 ; ahn8_input2.c:1351      JMP L_3
.org 0x79A2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1353      LDXI16 RP0,[RP3+2]
.org 0x79A5
    LDI16 RP1,0x0075 ; ahn8_input2.c:1354      LDI16 RP1,0x0075
.org 0x79A9
    CMP16 RP0,RP1 ; ahn8_input2.c:1355      CMP16 RP0,RP1
.org 0x79AB
    BNE +7 ; ahn8_input2.c:1356      BNE L_302
.org 0x79AD
    LDI16 RP0,0x00FC ; ahn8_input2.c:1358      LDI16 RP0,0x00FC
.org 0x79B1
    JMP 0x7BE3 ; ahn8_input2.c:1359      JMP L_3
.org 0x79B4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1362      LDXI16 RP0,[RP3+2]
.org 0x79B7
    LDI16 RP1,0x0041 ; ahn8_input2.c:1363      LDI16 RP1,0x0041
.org 0x79BB
    CMP16 RP0,RP1 ; ahn8_input2.c:1364      CMP16 RP0,RP1
.org 0x79BD
    BNE +7 ; ahn8_input2.c:1365      BNE L_304
.org 0x79BF
    LDI16 RP0,0x00C4 ; ahn8_input2.c:1367      LDI16 RP0,0x00C4
.org 0x79C3
    JMP 0x7BE3 ; ahn8_input2.c:1368      JMP L_3
.org 0x79C6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1370      LDXI16 RP0,[RP3+2]
.org 0x79C9
    LDI16 RP1,0x0045 ; ahn8_input2.c:1371      LDI16 RP1,0x0045
.org 0x79CD
    CMP16 RP0,RP1 ; ahn8_input2.c:1372      CMP16 RP0,RP1
.org 0x79CF
    BNE +7 ; ahn8_input2.c:1373      BNE L_306
.org 0x79D1
    LDI16 RP0,0x00CB ; ahn8_input2.c:1375      LDI16 RP0,0x00CB
.org 0x79D5
    JMP 0x7BE3 ; ahn8_input2.c:1376      JMP L_3
.org 0x79D8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1378      LDXI16 RP0,[RP3+2]
.org 0x79DB
    LDI16 RP1,0x0049 ; ahn8_input2.c:1379      LDI16 RP1,0x0049
.org 0x79DF
    CMP16 RP0,RP1 ; ahn8_input2.c:1380      CMP16 RP0,RP1
.org 0x79E1
    BNE +7 ; ahn8_input2.c:1381      BNE L_308
.org 0x79E3
    LDI16 RP0,0x00CF ; ahn8_input2.c:1383      LDI16 RP0,0x00CF
.org 0x79E7
    JMP 0x7BE3 ; ahn8_input2.c:1384      JMP L_3
.org 0x79EA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1386      LDXI16 RP0,[RP3+2]
.org 0x79ED
    LDI16 RP1,0x004F ; ahn8_input2.c:1387      LDI16 RP1,0x004F
.org 0x79F1
    CMP16 RP0,RP1 ; ahn8_input2.c:1388      CMP16 RP0,RP1
.org 0x79F3
    BNE +7 ; ahn8_input2.c:1389      BNE L_310
.org 0x79F5
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1391      LDI16 RP0,0x00D6
.org 0x79F9
    JMP 0x7BE3 ; ahn8_input2.c:1392      JMP L_3
.org 0x79FC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1394      LDXI16 RP0,[RP3+2]
.org 0x79FF
    LDI16 RP1,0x0055 ; ahn8_input2.c:1395      LDI16 RP1,0x0055
.org 0x7A03
    CMP16 RP0,RP1 ; ahn8_input2.c:1396      CMP16 RP0,RP1
.org 0x7A05
    BNE +7 ; ahn8_input2.c:1397      BNE L_312
.org 0x7A07
    LDI16 RP0,0x00DC ; ahn8_input2.c:1399      LDI16 RP0,0x00DC
.org 0x7A0B
    JMP 0x7BE3 ; ahn8_input2.c:1400      JMP L_3
.org 0x7A0E
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1405      LDXI16 RP0,[RP3+4]
.org 0x7A11
    LDI16 RP1,0x0004 ; ahn8_input2.c:1406      LDI16 RP1,0x0004
.org 0x7A15
    CMP16 RP0,RP1 ; ahn8_input2.c:1407      CMP16 RP0,RP1
.org 0x7A17
    BEQ +3 ; ahn8_input2.c:1408      BEQ +3
.org 0x7A19
    JMP 0x7AD0 ; ahn8_input2.c:1409      JMP L_314
.org 0x7A1C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1411      LDXI16 RP0,[RP3+2]
.org 0x7A1F
    LDI16 RP1,0x0061 ; ahn8_input2.c:1412      LDI16 RP1,0x0061
.org 0x7A23
    CMP16 RP0,RP1 ; ahn8_input2.c:1413      CMP16 RP0,RP1
.org 0x7A25
    BNE +7 ; ahn8_input2.c:1414      BNE L_317
.org 0x7A27
    LDI16 RP0,0x00E0 ; ahn8_input2.c:1416      LDI16 RP0,0x00E0
.org 0x7A2B
    JMP 0x7BE3 ; ahn8_input2.c:1417      JMP L_3
.org 0x7A2E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1419      LDXI16 RP0,[RP3+2]
.org 0x7A31
    LDI16 RP1,0x0065 ; ahn8_input2.c:1420      LDI16 RP1,0x0065
.org 0x7A35
    CMP16 RP0,RP1 ; ahn8_input2.c:1421      CMP16 RP0,RP1
.org 0x7A37
    BNE +7 ; ahn8_input2.c:1422      BNE L_319
.org 0x7A39
    LDI16 RP0,0x00E8 ; ahn8_input2.c:1424      LDI16 RP0,0x00E8
.org 0x7A3D
    JMP 0x7BE3 ; ahn8_input2.c:1425      JMP L_3
.org 0x7A40
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1427      LDXI16 RP0,[RP3+2]
.org 0x7A43
    LDI16 RP1,0x0069 ; ahn8_input2.c:1428      LDI16 RP1,0x0069
.org 0x7A47
    CMP16 RP0,RP1 ; ahn8_input2.c:1429      CMP16 RP0,RP1
.org 0x7A49
    BNE +7 ; ahn8_input2.c:1430      BNE L_321
.org 0x7A4B
    LDI16 RP0,0x00EC ; ahn8_input2.c:1432      LDI16 RP0,0x00EC
.org 0x7A4F
    JMP 0x7BE3 ; ahn8_input2.c:1433      JMP L_3
.org 0x7A52
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1435      LDXI16 RP0,[RP3+2]
.org 0x7A55
    LDI16 RP1,0x006F ; ahn8_input2.c:1436      LDI16 RP1,0x006F
.org 0x7A59
    CMP16 RP0,RP1 ; ahn8_input2.c:1437      CMP16 RP0,RP1
.org 0x7A5B
    BNE +7 ; ahn8_input2.c:1438      BNE L_323
.org 0x7A5D
    LDI16 RP0,0x00F2 ; ahn8_input2.c:1440      LDI16 RP0,0x00F2
.org 0x7A61
    JMP 0x7BE3 ; ahn8_input2.c:1441      JMP L_3
.org 0x7A64
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1443      LDXI16 RP0,[RP3+2]
.org 0x7A67
    LDI16 RP1,0x0075 ; ahn8_input2.c:1444      LDI16 RP1,0x0075
.org 0x7A6B
    CMP16 RP0,RP1 ; ahn8_input2.c:1445      CMP16 RP0,RP1
.org 0x7A6D
    BNE +7 ; ahn8_input2.c:1446      BNE L_325
.org 0x7A6F
    LDI16 RP0,0x00F9 ; ahn8_input2.c:1448      LDI16 RP0,0x00F9
.org 0x7A73
    JMP 0x7BE3 ; ahn8_input2.c:1449      JMP L_3
.org 0x7A76
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1452      LDXI16 RP0,[RP3+2]
.org 0x7A79
    LDI16 RP1,0x0041 ; ahn8_input2.c:1453      LDI16 RP1,0x0041
.org 0x7A7D
    CMP16 RP0,RP1 ; ahn8_input2.c:1454      CMP16 RP0,RP1
.org 0x7A7F
    BNE +7 ; ahn8_input2.c:1455      BNE L_327
.org 0x7A81
    LDI16 RP0,0x00C0 ; ahn8_input2.c:1457      LDI16 RP0,0x00C0
.org 0x7A85
    JMP 0x7BE3 ; ahn8_input2.c:1458      JMP L_3
.org 0x7A88
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1460      LDXI16 RP0,[RP3+2]
.org 0x7A8B
    LDI16 RP1,0x0045 ; ahn8_input2.c:1461      LDI16 RP1,0x0045
.org 0x7A8F
    CMP16 RP0,RP1 ; ahn8_input2.c:1462      CMP16 RP0,RP1
.org 0x7A91
    BNE +7 ; ahn8_input2.c:1463      BNE L_329
.org 0x7A93
    LDI16 RP0,0x00C8 ; ahn8_input2.c:1465      LDI16 RP0,0x00C8
.org 0x7A97
    JMP 0x7BE3 ; ahn8_input2.c:1466      JMP L_3
.org 0x7A9A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1468      LDXI16 RP0,[RP3+2]
.org 0x7A9D
    LDI16 RP1,0x0049 ; ahn8_input2.c:1469      LDI16 RP1,0x0049
.org 0x7AA1
    CMP16 RP0,RP1 ; ahn8_input2.c:1470      CMP16 RP0,RP1
.org 0x7AA3
    BNE +7 ; ahn8_input2.c:1471      BNE L_331
.org 0x7AA5
    LDI16 RP0,0x00CC ; ahn8_input2.c:1473      LDI16 RP0,0x00CC
.org 0x7AA9
    JMP 0x7BE3 ; ahn8_input2.c:1474      JMP L_3
.org 0x7AAC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1476      LDXI16 RP0,[RP3+2]
.org 0x7AAF
    LDI16 RP1,0x004F ; ahn8_input2.c:1477      LDI16 RP1,0x004F
.org 0x7AB3
    CMP16 RP0,RP1 ; ahn8_input2.c:1478      CMP16 RP0,RP1
.org 0x7AB5
    BNE +7 ; ahn8_input2.c:1479      BNE L_333
.org 0x7AB7
    LDI16 RP0,0x00D2 ; ahn8_input2.c:1481      LDI16 RP0,0x00D2
.org 0x7ABB
    JMP 0x7BE3 ; ahn8_input2.c:1482      JMP L_3
.org 0x7ABE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1484      LDXI16 RP0,[RP3+2]
.org 0x7AC1
    LDI16 RP1,0x0055 ; ahn8_input2.c:1485      LDI16 RP1,0x0055
.org 0x7AC5
    CMP16 RP0,RP1 ; ahn8_input2.c:1486      CMP16 RP0,RP1
.org 0x7AC7
    BNE +7 ; ahn8_input2.c:1487      BNE L_335
.org 0x7AC9
    LDI16 RP0,0x00D9 ; ahn8_input2.c:1489      LDI16 RP0,0x00D9
.org 0x7ACD
    JMP 0x7BE3 ; ahn8_input2.c:1490      JMP L_3
.org 0x7AD0
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1495      LDXI16 RP0,[RP3+4]
.org 0x7AD3
    LDI16 RP1,0x0003 ; ahn8_input2.c:1496      LDI16 RP1,0x0003
.org 0x7AD7
    CMP16 RP0,RP1 ; ahn8_input2.c:1497      CMP16 RP0,RP1
.org 0x7AD9
    BEQ +3 ; ahn8_input2.c:1498      BEQ +3
.org 0x7ADB
    JMP 0x7B90 ; ahn8_input2.c:1499      JMP L_337
.org 0x7ADE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1501      LDXI16 RP0,[RP3+2]
.org 0x7AE1
    LDI16 RP1,0x0061 ; ahn8_input2.c:1502      LDI16 RP1,0x0061
.org 0x7AE5
    CMP16 RP0,RP1 ; ahn8_input2.c:1503      CMP16 RP0,RP1
.org 0x7AE7
    BNE +7 ; ahn8_input2.c:1504      BNE L_340
.org 0x7AE9
    LDI16 RP0,0x00E2 ; ahn8_input2.c:1506      LDI16 RP0,0x00E2
.org 0x7AED
    JMP 0x7BE3 ; ahn8_input2.c:1507      JMP L_3
.org 0x7AF0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1509      LDXI16 RP0,[RP3+2]
.org 0x7AF3
    LDI16 RP1,0x0065 ; ahn8_input2.c:1510      LDI16 RP1,0x0065
.org 0x7AF7
    CMP16 RP0,RP1 ; ahn8_input2.c:1511      CMP16 RP0,RP1
.org 0x7AF9
    BNE +7 ; ahn8_input2.c:1512      BNE L_342
.org 0x7AFB
    LDI16 RP0,0x00EA ; ahn8_input2.c:1514      LDI16 RP0,0x00EA
.org 0x7AFF
    JMP 0x7BE3 ; ahn8_input2.c:1515      JMP L_3
.org 0x7B02
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1517      LDXI16 RP0,[RP3+2]
.org 0x7B05
    LDI16 RP1,0x0069 ; ahn8_input2.c:1518      LDI16 RP1,0x0069
.org 0x7B09
    CMP16 RP0,RP1 ; ahn8_input2.c:1519      CMP16 RP0,RP1
.org 0x7B0B
    BNE +7 ; ahn8_input2.c:1520      BNE L_344
.org 0x7B0D
    LDI16 RP0,0x00EE ; ahn8_input2.c:1522      LDI16 RP0,0x00EE
.org 0x7B11
    JMP 0x7BE3 ; ahn8_input2.c:1523      JMP L_3
.org 0x7B14
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1525      LDXI16 RP0,[RP3+2]
.org 0x7B17
    LDI16 RP1,0x006F ; ahn8_input2.c:1526      LDI16 RP1,0x006F
.org 0x7B1B
    CMP16 RP0,RP1 ; ahn8_input2.c:1527      CMP16 RP0,RP1
.org 0x7B1D
    BNE +7 ; ahn8_input2.c:1528      BNE L_346
.org 0x7B1F
    LDI16 RP0,0x00F4 ; ahn8_input2.c:1530      LDI16 RP0,0x00F4
.org 0x7B23
    JMP 0x7BE3 ; ahn8_input2.c:1531      JMP L_3
.org 0x7B26
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1533      LDXI16 RP0,[RP3+2]
.org 0x7B29
    LDI16 RP1,0x0075 ; ahn8_input2.c:1534      LDI16 RP1,0x0075
.org 0x7B2D
    CMP16 RP0,RP1 ; ahn8_input2.c:1535      CMP16 RP0,RP1
.org 0x7B2F
    BNE +7 ; ahn8_input2.c:1536      BNE L_348
.org 0x7B31
    LDI16 RP0,0x00FB ; ahn8_input2.c:1538      LDI16 RP0,0x00FB
.org 0x7B35
    JMP 0x7BE3 ; ahn8_input2.c:1539      JMP L_3
.org 0x7B38
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1542      LDXI16 RP0,[RP3+2]
.org 0x7B3B
    LDI16 RP1,0x0041 ; ahn8_input2.c:1543      LDI16 RP1,0x0041
.org 0x7B3F
    CMP16 RP0,RP1 ; ahn8_input2.c:1544      CMP16 RP0,RP1
.org 0x7B41
    BNE +7 ; ahn8_input2.c:1545      BNE L_350
.org 0x7B43
    LDI16 RP0,0x00C2 ; ahn8_input2.c:1547      LDI16 RP0,0x00C2
.org 0x7B47
    JMP 0x7BE3 ; ahn8_input2.c:1548      JMP L_3
.org 0x7B4A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1550      LDXI16 RP0,[RP3+2]
.org 0x7B4D
    LDI16 RP1,0x0045 ; ahn8_input2.c:1551      LDI16 RP1,0x0045
.org 0x7B51
    CMP16 RP0,RP1 ; ahn8_input2.c:1552      CMP16 RP0,RP1
.org 0x7B53
    BNE +7 ; ahn8_input2.c:1553      BNE L_352
.org 0x7B55
    LDI16 RP0,0x00CA ; ahn8_input2.c:1555      LDI16 RP0,0x00CA
.org 0x7B59
    JMP 0x7BE3 ; ahn8_input2.c:1556      JMP L_3
.org 0x7B5C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1558      LDXI16 RP0,[RP3+2]
.org 0x7B5F
    LDI16 RP1,0x0049 ; ahn8_input2.c:1559      LDI16 RP1,0x0049
.org 0x7B63
    CMP16 RP0,RP1 ; ahn8_input2.c:1560      CMP16 RP0,RP1
.org 0x7B65
    BNE +7 ; ahn8_input2.c:1561      BNE L_354
.org 0x7B67
    LDI16 RP0,0x00CE ; ahn8_input2.c:1563      LDI16 RP0,0x00CE
.org 0x7B6B
    JMP 0x7BE3 ; ahn8_input2.c:1564      JMP L_3
.org 0x7B6E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1566      LDXI16 RP0,[RP3+2]
.org 0x7B71
    LDI16 RP1,0x004F ; ahn8_input2.c:1567      LDI16 RP1,0x004F
.org 0x7B75
    CMP16 RP0,RP1 ; ahn8_input2.c:1568      CMP16 RP0,RP1
.org 0x7B77
    BNE +6 ; ahn8_input2.c:1569      BNE L_356
.org 0x7B79
    LDI16 RP0,0x00D4 ; ahn8_input2.c:1571      LDI16 RP0,0x00D4
.org 0x7B7D
    JR +100 ; ahn8_input2.c:1572      JR L_3
.org 0x7B7F
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1574      LDXI16 RP0,[RP3+2]
.org 0x7B82
    LDI16 RP1,0x0055 ; ahn8_input2.c:1575      LDI16 RP1,0x0055
.org 0x7B86
    CMP16 RP0,RP1 ; ahn8_input2.c:1576      CMP16 RP0,RP1
.org 0x7B88
    BNE +6 ; ahn8_input2.c:1577      BNE L_358
.org 0x7B8A
    LDI16 RP0,0x00DB ; ahn8_input2.c:1579      LDI16 RP0,0x00DB
.org 0x7B8E
    JR +83 ; ahn8_input2.c:1580      JR L_3
.org 0x7B90
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1585      LDXI16 RP0,[RP3+2]
.org 0x7B93
    ST16 [0x8729],RP0 ; ahn8_input2.c:1586      ST16 [g_queued_16+0],RP0
.org 0x7B97
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1587      LDXI16 RP0,[RP3+4]
.org 0x7B9A
    LDI16 RP1,0x0001 ; ahn8_input2.c:1588      LDI16 RP1,0x0001
.org 0x7B9E
    CMP16 RP0,RP1 ; ahn8_input2.c:1589      CMP16 RP0,RP1
.org 0x7BA0
    BNE +6 ; ahn8_input2.c:1590      BNE L_360
.org 0x7BA2
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1592      LDI16 RP0,0x00B4
.org 0x7BA6
    JR +38 ; ahn8_input2.c:1593      JR L_361
.org 0x7BA8
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1595      LDXI16 RP0,[RP3+4]
.org 0x7BAB
    LDI16 RP1,0x0002 ; ahn8_input2.c:1596      LDI16 RP1,0x0002
.org 0x7BAF
    CMP16 RP0,RP1 ; ahn8_input2.c:1597      CMP16 RP0,RP1
.org 0x7BB1
    BNE +6 ; ahn8_input2.c:1598      BNE L_362
.org 0x7BB3
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1600      LDI16 RP0,0x00A8
.org 0x7BB7
    JR +21 ; ahn8_input2.c:1601      JR L_363
.org 0x7BB9
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1603      LDXI16 RP0,[RP3+4]
.org 0x7BBC
    LDI16 RP1,0x0003 ; ahn8_input2.c:1604      LDI16 RP1,0x0003
.org 0x7BC0
    CMP16 RP0,RP1 ; ahn8_input2.c:1605      CMP16 RP0,RP1
.org 0x7BC2
    BNE +6 ; ahn8_input2.c:1606      BNE L_364
.org 0x7BC4
    LDI16 RP0,0x005E ; ahn8_input2.c:1608      LDI16 RP0,0x005E
.org 0x7BC8
    JR +4 ; ahn8_input2.c:1609      JR L_365
.org 0x7BCA
    LDI16 RP0,0x0060 ; ahn8_input2.c:1611      LDI16 RP0,0x0060
.org 0x7BCE
    JR +19 ; ahn8_input2.c:1615      JR L_3
.org 0x7BD0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1619      LDXI16 RP0,[RP3+2]
.org 0x7BD3
    OR R0,R1 ; ahn8_input2.c:1620      OR R0,R1
.org 0x7BD5
    BEQ +5 ; ahn8_input2.c:1621      BEQ L_366
.org 0x7BD7
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1623      LDXI16 RP0,[RP3+2]
.org 0x7BDA
    JR +7 ; ahn8_input2.c:1624      JR L_3
.org 0x7BDC
    JMP 0x6F48 ; ahn8_input2.c:1629      JMP L_13
.org 0x7BDF
    LDI16 RP0,0x0000 ; ahn8_input2.c:1633      LDI16 RP0,0
.org 0x7BE3
    LDI16 RP1,0x000A ; ahn8_input2.c:1635      LDI16 RP1,10
.org 0x7BE7
    ADD16 RP3,RP1 ; ahn8_input2.c:1636      ADD16 RP3,RP1
.org 0x7BE9
    RET ; ahn8_input2.c:1637      RET
.org 0x7BEA
    HALT ; ahn8_input2.c:1639      HALT
.org 0x7BEB
    JR -3 ; ahn8_input2.c:1640      JR __frame_fault
.org 0x7BED
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x7BFD
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x7C0D
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x7C1D
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x7C2D
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x7C3D
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x7C4D
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7C5D
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7C6D
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7E,0x00
.org 0x7C7D
    .byte 0x00,0x00,0x00,0x00,0x00,0x51,0x21,0x00,0x00,0x00,0x5A,0x53,0x41,0x57,0x40,0x00
.org 0x7C8D
    .byte 0x00,0x43,0x58,0x44,0x45,0x24,0x23,0x00,0x00,0x20,0x56,0x46,0x54,0x52,0x25,0x00
.org 0x7C9D
    .byte 0x00,0x4E,0x42,0x48,0x47,0x59,0x5E,0x00,0x00,0x00,0x4D,0x4A,0x55,0x26,0x2A,0x00
.org 0x7CAD
    .byte 0x00,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x00,0x00,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x00
.org 0x7CBD
    .byte 0x00,0x00,0x22,0x00,0x7B,0x2B,0x00,0x00,0x00,0x00,0x00,0x7D,0x00,0x7C,0x00,0x00
.org 0x7CCD
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7CDD
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
