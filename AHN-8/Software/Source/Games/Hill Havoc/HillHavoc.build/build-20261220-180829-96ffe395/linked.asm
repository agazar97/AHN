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
    LDI16 RP2,0x0A42 ; LDI16 RP2,2626
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x108D ; CALL 4237
.org 0x1060
    CALL 0x181C ; CALL 6172
.org 0x1063
    CALL 0x1938 ; CALL 6456
.org 0x1066
    CALL 0x194F ; CALL 6479
.org 0x1069
    CALL 0x19D4 ; CALL 6612
.org 0x106C
    CALL 0x1D47 ; CALL 7495
.org 0x106F
    CALL 0x1E8C ; CALL 7820
.org 0x1072
    CALL 0x241C ; CALL 9244
.org 0x1075
    CALL 0x2767 ; CALL 10087
.org 0x1078
    CALL 0x3573 ; CALL 13683
.org 0x107B
    CALL 0x3D29 ; CALL 15657
.org 0x107E
    CALL 0x3DC3 ; CALL 15811
.org 0x1081
    CALL 0x3E56 ; CALL 15958
.org 0x1084
    CALL 0x58AA ; CALL 22698
.org 0x1087
    CALL 0x19D5 ; CALL 6613
.org 0x108A
    JMP 0x0208 ; JMP 0x0208
.org 0x108D
    RET ; audio.c:44      RET
.org 0x108E
    LDI16 RP1,0x0008 ; audio.c:48      LDI16 RP1,8
.org 0x1092
    SUB16 RP3,RP1 ; audio.c:49      SUB16 RP3,RP1
.org 0x1094
    LDI16 RP1,0xA000 ; audio.c:50      LDI16 RP1,0xA000
.org 0x1098
    CMP16 RP3,RP1 ; audio.c:51      CMP16 RP3,RP1
.org 0x109A
    BHS +3 ; audio.c:52      BHS +3
.org 0x109C
    JMP 0x12F7 ; audio.c:53      JMP __frame_fault
.org 0x109F
    LDS16 RP0,[SP+2] ; audio.c:54      LDS16 RP0,[SP+2]
.org 0x10A2
    STXI16 [RP3+0],RP0 ; audio.c:55      STXI16 [RP3+0],RP0
.org 0x10A5
    LD16 RP0,[0x8197] ; audio.c:60      LD16 RP0,[c_7678]
.org 0x10A9
    STXI16 [RP3+2],RP0 ; audio.c:61      STXI16 [RP3+2],RP0
.org 0x10AC
    LDXI16 RP0,[RP3+2] ; audio.c:62      LDXI16 RP0,[RP3+2]
.org 0x10AF
    LDI16 RP1,0x0000 ; audio.c:63      LDI16 RP1,0x0000
.org 0x10B3
    CMP16 RP0,RP1 ; audio.c:64      CMP16 RP0,RP1
.org 0x10B5
    BGE +12 ; audio.c:65      BGE L_6
.org 0x10B7
    LDXI16 RP0,[RP3+2] ; audio.c:67      LDXI16 RP0,[RP3+2]
.org 0x10BA
    NOT R0 ; audio.c:68      NOT R0
.org 0x10BC
    NOT R1 ; audio.c:69      NOT R1
.org 0x10BE
    INC16 RP0 ; audio.c:70      INC16 RP0
.org 0x10C0
    STXI16 [RP3+2],RP0 ; audio.c:71      STXI16 [RP3+2],RP0
.org 0x10C3
    LDI16 RP0,0x003A ; audio.c:73      LDI16 RP0,0x003A
.org 0x10C7
    PUSH16 RP0 ; audio.c:74      PUSH16 RP0
.org 0x10C9
    LDXI16 RP0,[RP3+2] ; audio.c:75      LDXI16 RP0,[RP3+2]
.org 0x10CC
    TEST R1,R1 ; audio.c:76      TEST R1,R1
.org 0x10CE
    BPL +6 ; audio.c:77      BPL L_8
.org 0x10D0
    LDI16 RP1,0x0001 ; audio.c:78      LDI16 RP1,1
.org 0x10D4
    ADD16 RP0,RP1 ; audio.c:79      ADD16 RP0,RP1
.org 0x10D6
    SAR R1 ; audio.c:81      SAR R1
.org 0x10D8
    RCR R0 ; audio.c:82      RCR R0
.org 0x10DA
    MOV16 RP1,RP0 ; audio.c:83      MOV16 RP1,RP0
.org 0x10DC
    POP16 RP0 ; audio.c:84      POP16 RP0
.org 0x10DE
    ADD16 RP0,RP1 ; audio.c:85      ADD16 RP0,RP1
.org 0x10E0
    STXI16 [RP3+4],RP0 ; audio.c:86      STXI16 [RP3+4],RP0
.org 0x10E3
    LDXI16 RP0,[RP3+0] ; audio.c:87      LDXI16 RP0,[RP3+0]
.org 0x10E6
    ANDI R0,0x80 ; audio.c:88      ANDI R0,128
.org 0x10E9
    ANDI R1,0x01 ; audio.c:89      ANDI R1,1
.org 0x10EC
    OR R0,R1 ; audio.c:90      OR R0,R1
.org 0x10EE
    BEQ +12 ; audio.c:91      BEQ L_9
.org 0x10F0
    LDXI16 RP0,[RP3+4] ; audio.c:93      LDXI16 RP0,[RP3+4]
.org 0x10F3
    LDI16 RP1,0x000C ; audio.c:94      LDI16 RP1,0x000C
.org 0x10F7
    ADD16 RP0,RP1 ; audio.c:95      ADD16 RP0,RP1
.org 0x10F9
    STXI16 [RP3+4],RP0 ; audio.c:96      STXI16 [RP3+4],RP0
.org 0x10FC
    LD16 RP0,[0x819F] ; audio.c:98      LD16 RP0,[c_72656172]
.org 0x1100
    OR R0,R1 ; audio.c:99      OR R0,R1
.org 0x1102
    LDI16 RP0,0x0000 ; audio.c:100      LDI16 RP0,0
.org 0x1106
    BNE +2 ; audio.c:101      BNE +2
.org 0x1108
    INC16 RP0 ; audio.c:102      INC16 RP0
.org 0x110A
    OR R0,R1 ; audio.c:103      OR R0,R1
.org 0x110C
    BEQ +26 ; audio.c:104      BEQ L_13
.org 0x110E
    LD16 RP0,[0x81A1] ; audio.c:106      LD16 RP0,[c_66726F6E74]
.org 0x1112
    OR R0,R1 ; audio.c:107      OR R0,R1
.org 0x1114
    LDI16 RP0,0x0000 ; audio.c:108      LDI16 RP0,0
.org 0x1118
    BNE +2 ; audio.c:109      BNE +2
.org 0x111A
    INC16 RP0 ; audio.c:110      INC16 RP0
.org 0x111C
    OR R0,R1 ; audio.c:111      OR R0,R1
.org 0x111E
    LDI16 RP0,0x0000 ; audio.c:112      LDI16 RP0,0
.org 0x1122
    BEQ +2 ; audio.c:113      BEQ +2
.org 0x1124
    INC16 RP0 ; audio.c:114      INC16 RP0
.org 0x1126
    JR +4 ; audio.c:115      JR L_14
.org 0x1128
    LDI16 RP0,0x0000 ; audio.c:117      LDI16 RP0,0
.org 0x112C
    OR R0,R1 ; audio.c:119      OR R0,R1
.org 0x112E
    BEQ +12 ; audio.c:120      BEQ L_11
.org 0x1130
    LDXI16 RP0,[RP3+4] ; audio.c:122      LDXI16 RP0,[RP3+4]
.org 0x1133
    LDI16 RP1,0x000A ; audio.c:123      LDI16 RP1,0x000A
.org 0x1137
    ADD16 RP0,RP1 ; audio.c:124      ADD16 RP0,RP1
.org 0x1139
    STXI16 [RP3+4],RP0 ; audio.c:125      STXI16 [RP3+4],RP0
.org 0x113C
    LD R0,[0x8017] ; audio.c:127      LD R0,[c_656E67696E655F7069746368]
.org 0x1140
    LDI R1,0x00 ; audio.c:128      LDI R1,0
.org 0x1143
    LDXI16 RP1,[RP3+4] ; audio.c:129      LDXI16 RP1,[RP3+4]
.org 0x1146
    CMP16 RP0,RP1 ; audio.c:130      CMP16 RP0,RP1
.org 0x1148
    BGE +20 ; audio.c:131      BGE L_15
.org 0x114A
    LD R0,[0x8017] ; audio.c:133      LD R0,[c_656E67696E655F7069746368]
.org 0x114E
    LDI R1,0x00 ; audio.c:134      LDI R1,0
.org 0x1151
    MOV16 RP2,RP0 ; audio.c:135      MOV16 RP2,RP0
.org 0x1153
    INC16 RP0 ; audio.c:136      INC16 RP0
.org 0x1155
    LDI R1,0x00 ; audio.c:137      LDI R1,0
.org 0x1158
    ST [0x8017],R0 ; audio.c:138      ST [c_656E67696E655F7069746368+0],R0
.org 0x115C
    MOV16 RP0,RP2 ; audio.c:139      MOV16 RP0,RP2
.org 0x115E
    LD R0,[0x8017] ; audio.c:141      LD R0,[c_656E67696E655F7069746368]
.org 0x1162
    LDI R1,0x00 ; audio.c:142      LDI R1,0
.org 0x1165
    LDXI16 RP1,[RP3+4] ; audio.c:143      LDXI16 RP1,[RP3+4]
.org 0x1168
    CMP16 RP0,RP1 ; audio.c:144      CMP16 RP0,RP1
.org 0x116A
    BLE +20 ; audio.c:145      BLE L_17
.org 0x116C
    LD R0,[0x8017] ; audio.c:147      LD R0,[c_656E67696E655F7069746368]
.org 0x1170
    LDI R1,0x00 ; audio.c:148      LDI R1,0
.org 0x1173
    MOV16 RP2,RP0 ; audio.c:149      MOV16 RP2,RP0
.org 0x1175
    DEC16 RP0 ; audio.c:150      DEC16 RP0
.org 0x1177
    LDI R1,0x00 ; audio.c:151      LDI R1,0
.org 0x117A
    ST [0x8017],R0 ; audio.c:152      ST [c_656E67696E655F7069746368+0],R0
.org 0x117E
    MOV16 RP0,RP2 ; audio.c:153      MOV16 RP0,RP2
.org 0x1180
    LD R0,[0x81AB] ; audio.c:155      LD R0,[c_64656164]
.org 0x1184
    LDI R1,0x00 ; audio.c:156      LDI R1,0
.org 0x1187
    OR R0,R1 ; audio.c:157      OR R0,R1
.org 0x1189
    LDI16 RP0,0x0000 ; audio.c:158      LDI16 RP0,0
.org 0x118D
    BNE +2 ; audio.c:159      BNE +2
.org 0x118F
    INC16 RP0 ; audio.c:160      INC16 RP0
.org 0x1191
    LDI R1,0x00 ; audio.c:161      LDI R1,0
.org 0x1194
    ST [0x8018],R0 ; audio.c:162      ST [c_656E67696E655F6F6E+0],R0
.org 0x1198
    LDI16 RP0,0x0000 ; audio.c:164      LDI16 RP0,0
.org 0x119C
    LDI16 RP1,0x0008 ; audio.c:166      LDI16 RP1,8
.org 0x11A0
    ADD16 RP3,RP1 ; audio.c:167      ADD16 RP3,RP1
.org 0x11A2
    RET ; audio.c:168      RET
.org 0x11A3
    LDI16 RP1,0x0008 ; audio.c:172      LDI16 RP1,8
.org 0x11A7
    SUB16 RP3,RP1 ; audio.c:173      SUB16 RP3,RP1
.org 0x11A9
    LDI16 RP1,0xA000 ; audio.c:174      LDI16 RP1,0xA000
.org 0x11AD
    CMP16 RP3,RP1 ; audio.c:175      CMP16 RP3,RP1
.org 0x11AF
    BHS +3 ; audio.c:176      BHS +3
.org 0x11B1
    JMP 0x12F7 ; audio.c:177      JMP __frame_fault
.org 0x11B4
    LDS16 RP0,[SP+10] ; audio.c:178      LDS16 RP0,[SP+10]
.org 0x11B7
    STXI [RP3+0],R0 ; audio.c:179      STXI [RP3+0],R0
.org 0x11BA
    LDS16 RP0,[SP+8] ; audio.c:180      LDS16 RP0,[SP+8]
.org 0x11BD
    STXI [RP3+1],R0 ; audio.c:181      STXI [RP3+1],R0
.org 0x11C0
    LDS16 RP0,[SP+6] ; audio.c:182      LDS16 RP0,[SP+6]
.org 0x11C3
    STXI [RP3+2],R0 ; audio.c:183      STXI [RP3+2],R0
.org 0x11C6
    LDS16 RP0,[SP+4] ; audio.c:184      LDS16 RP0,[SP+4]
.org 0x11C9
    STXI [RP3+3],R0 ; audio.c:185      STXI [RP3+3],R0
.org 0x11CC
    LDS16 RP0,[SP+2] ; audio.c:186      LDS16 RP0,[SP+2]
.org 0x11CF
    STXI [RP3+4],R0 ; audio.c:187      STXI [RP3+4],R0
.org 0x11D2
    LDI16 RP0,0xF202 ; audio.c:190      LDI16 RP0,0xF202
.org 0x11D6
    PUSH16 RP0 ; audio.c:191      PUSH16 RP0
.org 0x11D8
    LDXI R0,[RP3+0] ; audio.c:192      LDXI R0,[RP3+0]
.org 0x11DB
    LDI R1,0x00 ; audio.c:193      LDI R1,0
.org 0x11DE
    LDI R1,0x00 ; audio.c:194      LDI R1,0
.org 0x11E1
    POP16 RP1 ; audio.c:195      POP16 RP1
.org 0x11E3
    STX [RP1],R0 ; audio.c:196      STX [RP1],R0
.org 0x11E5
    LDI16 RP0,0xF214 ; audio.c:197      LDI16 RP0,0xF214
.org 0x11E9
    PUSH16 RP0 ; audio.c:198      PUSH16 RP0
.org 0x11EB
    LDI16 RP0,0x0000 ; audio.c:199      LDI16 RP0,0x0000
.org 0x11EF
    LDI R1,0x00 ; audio.c:200      LDI R1,0
.org 0x11F2
    POP16 RP1 ; audio.c:201      POP16 RP1
.org 0x11F4
    STX [RP1],R0 ; audio.c:202      STX [RP1],R0
.org 0x11F6
    LDI16 RP0,0xF215 ; audio.c:203      LDI16 RP0,0xF215
.org 0x11FA
    PUSH16 RP0 ; audio.c:204      PUSH16 RP0
.org 0x11FC
    LDXI R0,[RP3+1] ; audio.c:205      LDXI R0,[RP3+1]
.org 0x11FF
    LDI R1,0x00 ; audio.c:206      LDI R1,0
.org 0x1202
    LDI R1,0x00 ; audio.c:207      LDI R1,0
.org 0x1205
    POP16 RP1 ; audio.c:208      POP16 RP1
.org 0x1207
    STX [RP1],R0 ; audio.c:209      STX [RP1],R0
.org 0x1209
    LDI16 RP0,0xF216 ; audio.c:210      LDI16 RP0,0xF216
.org 0x120D
    PUSH16 RP0 ; audio.c:211      PUSH16 RP0
.org 0x120F
    LDXI R0,[RP3+2] ; audio.c:212      LDXI R0,[RP3+2]
.org 0x1212
    LDI R1,0x00 ; audio.c:213      LDI R1,0
.org 0x1215
    LDI R1,0x00 ; audio.c:214      LDI R1,0
.org 0x1218
    POP16 RP1 ; audio.c:215      POP16 RP1
.org 0x121A
    STX [RP1],R0 ; audio.c:216      STX [RP1],R0
.org 0x121C
    LDI16 RP0,0xF217 ; audio.c:218      LDI16 RP0,0xF217
.org 0x1220
    PUSH16 RP0 ; audio.c:219      PUSH16 RP0
.org 0x1222
    LDXI R0,[RP3+3] ; audio.c:220      LDXI R0,[RP3+3]
.org 0x1225
    LDI R1,0x00 ; audio.c:221      LDI R1,0
.org 0x1228
    LDI R1,0x00 ; audio.c:222      LDI R1,0
.org 0x122B
    POP16 RP1 ; audio.c:223      POP16 RP1
.org 0x122D
    STX [RP1],R0 ; audio.c:224      STX [RP1],R0
.org 0x122F
    LDI16 RP0,0xF218 ; audio.c:225      LDI16 RP0,0xF218
.org 0x1233
    PUSH16 RP0 ; audio.c:226      PUSH16 RP0
.org 0x1235
    LDXI R0,[RP3+4] ; audio.c:227      LDXI R0,[RP3+4]
.org 0x1238
    LDI R1,0x00 ; audio.c:228      LDI R1,0
.org 0x123B
    LDI R1,0x00 ; audio.c:229      LDI R1,0
.org 0x123E
    POP16 RP1 ; audio.c:230      POP16 RP1
.org 0x1240
    STX [RP1],R0 ; audio.c:231      STX [RP1],R0
.org 0x1242
    LDI16 RP0,0xF219 ; audio.c:232      LDI16 RP0,0xF219
.org 0x1246
    PUSH16 RP0 ; audio.c:233      PUSH16 RP0
.org 0x1248
    LDI16 RP0,0x00A0 ; audio.c:234      LDI16 RP0,0x00A0
.org 0x124C
    LDI R1,0x00 ; audio.c:235      LDI R1,0
.org 0x124F
    POP16 RP1 ; audio.c:236      POP16 RP1
.org 0x1251
    STX [RP1],R0 ; audio.c:237      STX [RP1],R0
.org 0x1253
    LDI16 RP0,0xF21A ; audio.c:239      LDI16 RP0,0xF21A
.org 0x1257
    PUSH16 RP0 ; audio.c:240      PUSH16 RP0
.org 0x1259
    LDI16 RP0,0x0000 ; audio.c:241      LDI16 RP0,0x0000
.org 0x125D
    LDI R1,0x00 ; audio.c:242      LDI R1,0
.org 0x1260
    POP16 RP1 ; audio.c:243      POP16 RP1
.org 0x1262
    STX [RP1],R0 ; audio.c:244      STX [RP1],R0
.org 0x1264
    LDI16 RP0,0xF21B ; audio.c:245      LDI16 RP0,0xF21B
.org 0x1268
    PUSH16 RP0 ; audio.c:246      PUSH16 RP0
.org 0x126A
    LDI16 RP0,0x0012 ; audio.c:247      LDI16 RP0,0x0012
.org 0x126E
    LDI R1,0x00 ; audio.c:248      LDI R1,0
.org 0x1271
    POP16 RP1 ; audio.c:249      POP16 RP1
.org 0x1273
    STX [RP1],R0 ; audio.c:250      STX [RP1],R0
.org 0x1275
    LDI16 RP0,0xF21C ; audio.c:251      LDI16 RP0,0xF21C
.org 0x1279
    PUSH16 RP0 ; audio.c:252      PUSH16 RP0
.org 0x127B
    LDI16 RP0,0x0064 ; audio.c:253      LDI16 RP0,0x0064
.org 0x127F
    LDI R1,0x00 ; audio.c:254      LDI R1,0
.org 0x1282
    POP16 RP1 ; audio.c:255      POP16 RP1
.org 0x1284
    STX [RP1],R0 ; audio.c:256      STX [RP1],R0
.org 0x1286
    LDI16 RP0,0xF21D ; audio.c:257      LDI16 RP0,0xF21D
.org 0x128A
    PUSH16 RP0 ; audio.c:258      PUSH16 RP0
.org 0x128C
    LDI16 RP0,0x0004 ; audio.c:259      LDI16 RP0,0x0004
.org 0x1290
    LDI R1,0x00 ; audio.c:260      LDI R1,0
.org 0x1293
    POP16 RP1 ; audio.c:261      POP16 RP1
.org 0x1295
    STX [RP1],R0 ; audio.c:262      STX [RP1],R0
.org 0x1297
    LDI16 RP0,0xF21E ; audio.c:264      LDI16 RP0,0xF21E
.org 0x129B
    PUSH16 RP0 ; audio.c:265      PUSH16 RP0
.org 0x129D
    LDI16 RP0,0x00FF ; audio.c:266      LDI16 RP0,0x00FF
.org 0x12A1
    LDI R1,0x00 ; audio.c:267      LDI R1,0
.org 0x12A4
    POP16 RP1 ; audio.c:268      POP16 RP1
.org 0x12A6
    STX [RP1],R0 ; audio.c:269      STX [RP1],R0
.org 0x12A8
    LDI16 RP0,0xF21F ; audio.c:270      LDI16 RP0,0xF21F
.org 0x12AC
    PUSH16 RP0 ; audio.c:271      PUSH16 RP0
.org 0x12AE
    LDI16 RP0,0x0002 ; audio.c:272      LDI16 RP0,0x0002
.org 0x12B2
    LDI R1,0x00 ; audio.c:273      LDI R1,0
.org 0x12B5
    POP16 RP1 ; audio.c:274      POP16 RP1
.org 0x12B7
    STX [RP1],R0 ; audio.c:275      STX [RP1],R0
.org 0x12B9
    LDI16 RP0,0xF220 ; audio.c:276      LDI16 RP0,0xF220
.org 0x12BD
    PUSH16 RP0 ; audio.c:277      PUSH16 RP0
.org 0x12BF
    LDI16 RP0,0x0010 ; audio.c:278      LDI16 RP0,0x0010
.org 0x12C3
    LDI R1,0x00 ; audio.c:279      LDI R1,0
.org 0x12C6
    POP16 RP1 ; audio.c:280      POP16 RP1
.org 0x12C8
    STX [RP1],R0 ; audio.c:281      STX [RP1],R0
.org 0x12CA
    LDI16 RP0,0xF221 ; audio.c:282      LDI16 RP0,0xF221
.org 0x12CE
    PUSH16 RP0 ; audio.c:283      PUSH16 RP0
.org 0x12D0
    LDI16 RP0,0x0078 ; audio.c:284      LDI16 RP0,0x0078
.org 0x12D4
    LDI R1,0x00 ; audio.c:285      LDI R1,0
.org 0x12D7
    POP16 RP1 ; audio.c:286      POP16 RP1
.org 0x12D9
    STX [RP1],R0 ; audio.c:287      STX [RP1],R0
.org 0x12DB
    LDI16 RP0,0xF222 ; audio.c:288      LDI16 RP0,0xF222
.org 0x12DF
    PUSH16 RP0 ; audio.c:289      PUSH16 RP0
.org 0x12E1
    LDI16 RP0,0x000C ; audio.c:290      LDI16 RP0,0x000C
.org 0x12E5
    LDI R1,0x00 ; audio.c:291      LDI R1,0
.org 0x12E8
    POP16 RP1 ; audio.c:292      POP16 RP1
.org 0x12EA
    STX [RP1],R0 ; audio.c:293      STX [RP1],R0
.org 0x12EC
    LDI16 RP0,0x0000 ; audio.c:295      LDI16 RP0,0
.org 0x12F0
    LDI16 RP1,0x0008 ; audio.c:297      LDI16 RP1,8
.org 0x12F4
    ADD16 RP3,RP1 ; audio.c:298      ADD16 RP3,RP1
.org 0x12F6
    RET ; audio.c:299      RET
.org 0x12F7
    HALT ; audio.c:301      HALT
.org 0x12F8
    JR -3 ; audio.c:302      JR __frame_fault
.org 0x12FA
    LDI16 RP0,0x12FF ; audio_irq.asm:11      LDI16 RP0,audio_irq
.org 0x12FE
    RET ; audio_irq.asm:12      RET
.org 0x12FF
    LDI R0,0x01 ; audio_irq.asm:17      LDI R0,1
.org 0x1302
    ST [0xF316],R0 ; audio_irq.asm:18      ST [0xF316],R0
.org 0x1306
    LDI R0,0x01 ; audio_irq.asm:19      LDI R0,1
.org 0x1309
    ST [0xF202],R0 ; audio_irq.asm:20      ST [0xF202],R0
.org 0x130D
    LD R0,[0x8018] ; audio_irq.asm:21      LD R0,[c_656E67696E655F6F6E]
.org 0x1311
    TEST R0,R0 ; audio_irq.asm:22      TEST R0,R0
.org 0x1313
    BEQ +57 ; audio_irq.asm:23      BEQ engine_stop
.org 0x1315
    LDI R0,0x00 ; audio_irq.asm:24      LDI R0,0
.org 0x1318
    ST [0xF210],R0 ; audio_irq.asm:25      ST [0xF210],R0
.org 0x131C
    LD R0,[0x8017] ; audio_irq.asm:26      LD R0,[c_656E67696E655F7069746368]
.org 0x1320
    ST [0xF211],R0 ; audio_irq.asm:27      ST [0xF211],R0
.org 0x1324
    LDI R0,0x00 ; audio_irq.asm:28      LDI R0,0
.org 0x1327
    ST [0xF212],R0 ; audio_irq.asm:29      ST [0xF212],R0
.org 0x132B
    LD R0,[0x8019] ; audio_irq.asm:30      LD R0,[c_656E67696E655F67617465]
.org 0x132F
    TEST R0,R0 ; audio_irq.asm:31      TEST R0,R0
.org 0x1331
    BNE +17 ; audio_irq.asm:32      BNE engine_commit
.org 0x1333
    LDI R0,0x01 ; audio_irq.asm:33      LDI R0,1
.org 0x1336
    ST [0x8019],R0 ; audio_irq.asm:34      ST [c_656E67696E655F67617465],R0
.org 0x133A
    LDI R0,0x03 ; audio_irq.asm:35      LDI R0,3
.org 0x133D
    ST [0xF213],R0 ; audio_irq.asm:36      ST [0xF213],R0
.org 0x1341
    JMP 0x135C ; audio_irq.asm:37      JMP engine_done
.org 0x1344
    LDI R0,0x01 ; audio_irq.asm:39      LDI R0,1
.org 0x1347
    ST [0xF213],R0 ; audio_irq.asm:40      ST [0xF213],R0
.org 0x134B
    JMP 0x135C ; audio_irq.asm:41      JMP engine_done
.org 0x134E
    LDI R0,0x00 ; audio_irq.asm:43      LDI R0,0
.org 0x1351
    ST [0x8019],R0 ; audio_irq.asm:44      ST [c_656E67696E655F67617465],R0
.org 0x1355
    LDI R0,0x04 ; audio_irq.asm:45      LDI R0,4
.org 0x1358
    ST [0xF213],R0 ; audio_irq.asm:46      ST [0xF213],R0
.org 0x135C
    LD R0,[0x8016] ; audio_irq.asm:48      LD R0,[c_6972715F6761746532]
.org 0x1360
    TEST R0,R0 ; audio_irq.asm:49      TEST R0,R0
.org 0x1362
    BEQ +22 ; audio_irq.asm:50      BEQ fx_check
.org 0x1364
    DEC R0 ; audio_irq.asm:51      DEC R0
.org 0x1366
    ST [0x8016],R0 ; audio_irq.asm:52      ST [c_6972715F6761746532],R0
.org 0x136A
    BNE +14 ; audio_irq.asm:53      BNE fx_check
.org 0x136C
    LDI R0,0x02 ; audio_irq.asm:54      LDI R0,2
.org 0x136F
    ST [0xF202],R0 ; audio_irq.asm:55      ST [0xF202],R0
.org 0x1373
    LDI R0,0x04 ; audio_irq.asm:56      LDI R0,4
.org 0x1376
    ST [0xF213],R0 ; audio_irq.asm:57      ST [0xF213],R0
.org 0x137A
    LD R2,[0x8010] ; audio_irq.asm:59      LD R2,[c_66785F70656E64696E67]
.org 0x137E
    TEST R2,R2 ; audio_irq.asm:60      TEST R2,R2
.org 0x1380
    BEQ +24 ; audio_irq.asm:61      BEQ music_div
.org 0x1382
    LDI R0,0x00 ; audio_irq.asm:62      LDI R0,0
.org 0x1385
    ST [0x8010],R0 ; audio_irq.asm:63      ST [c_66785F70656E64696E67],R0
.org 0x1389
    LDI R0,0x02 ; audio_irq.asm:64      LDI R0,2
.org 0x138C
    ST [0xF202],R0 ; audio_irq.asm:65      ST [0xF202],R0
.org 0x1390
    LDI R0,0x0F ; audio_irq.asm:66      LDI R0,15
.org 0x1393
    ST [0x8016],R0 ; audio_irq.asm:67      ST [c_6972715F6761746532],R0
.org 0x1397
    CALL 0x176F ; audio_irq.asm:68      CALL play_note
.org 0x139A
    LD R0,[0x8011] ; audio_irq.asm:70      LD R0,[c_6972715F646976]
.org 0x139E
    INC R0 ; audio_irq.asm:71      INC R0
.org 0x13A0
    LDI R1,0x03 ; audio_irq.asm:72      LDI R1,3
.org 0x13A3
    CMP R0,R1 ; audio_irq.asm:73      CMP R0,R1
.org 0x13A5
    BEQ +5 ; audio_irq.asm:74      BEQ music_tick
.org 0x13A7
    ST [0x8011],R0 ; audio_irq.asm:75      ST [c_6972715F646976],R0
.org 0x13AB
    RET ; audio_irq.asm:76      RET
.org 0x13AC
    LDI R0,0x00 ; audio_irq.asm:78      LDI R0,0
.org 0x13AF
    ST [0x8011],R0 ; audio_irq.asm:79      ST [c_6972715F646976],R0
.org 0x13B3
    LD R0,[0x8012] ; audio_irq.asm:80      LD R0,[c_6972715F62656174]
.org 0x13B7
    TEST R0,R0 ; audio_irq.asm:81      TEST R0,R0
.org 0x13B9
    BEQ +7 ; audio_irq.asm:82      BEQ new_beat
.org 0x13BB
    DEC R0 ; audio_irq.asm:83      DEC R0
.org 0x13BD
    ST [0x8012],R0 ; audio_irq.asm:84      ST [c_6972715F62656174],R0
.org 0x13C1
    RET ; audio_irq.asm:85      RET
.org 0x13C2
    LDI R0,0x06 ; audio_irq.asm:87      LDI R0,6
.org 0x13C5
    ST [0x8012],R0 ; audio_irq.asm:88      ST [c_6972715F62656174],R0
.org 0x13C9
    LD R3,[0x8013] ; audio_irq.asm:89      LD R3,[c_6972715F696E646578]
.org 0x13CD
    INC R3 ; audio_irq.asm:90      INC R3
.org 0x13CF
    LDI R1,0x40 ; audio_irq.asm:91      LDI R1,64
.org 0x13D2
    CMP R3,R1 ; audio_irq.asm:92      CMP R3,R1
.org 0x13D4
    BNE +3 ; audio_irq.asm:93      BNE index_ok
.org 0x13D6
    LDI R3,0x00 ; audio_irq.asm:94      LDI R3,0
.org 0x13D9
    ST [0x8013],R3 ; audio_irq.asm:96      ST [c_6972715F696E646578],R3
.org 0x13DD
    LDI R0,0x00 ; audio_irq.asm:97      LDI R0,0
.org 0x13E0
    LDI R1,0x00 ; audio_irq.asm:98      LDI R1,0
.org 0x13E3
    MOV R0,R3 ; audio_irq.asm:99      MOV R0,R3
.org 0x13E5
    LDI16 RP2,0x0000 ; audio_irq.asm:100      LDI16 RP2,0
.org 0x13E9
    MOV R4,R3 ; audio_irq.asm:101      MOV R4,R3
.org 0x13EB
    ADD16 RP0,RP0 ; audio_irq.asm:102      ADD16 RP0,RP0
.org 0x13ED
    ADD16 RP0,RP2 ; audio_irq.asm:103      ADD16 RP0,RP2
.org 0x13EF
    ADD16 RP0,RP0 ; audio_irq.asm:104      ADD16 RP0,RP0
.org 0x13F1
    ADD16 RP0,RP0 ; audio_irq.asm:105      ADD16 RP0,RP0
.org 0x13F3
    LDI16 RP1,0x146F ; audio_irq.asm:106      LDI16 RP1,music_table
.org 0x13F7
    ADD16 RP0,RP1 ; audio_irq.asm:107      ADD16 RP0,RP1
.org 0x13F9
    LDI R5,0x00 ; audio_irq.asm:108      LDI R5,0
.org 0x13FC
    ST [0xF202],R5 ; audio_irq.asm:109      ST [0xF202],R5
.org 0x1400
    LDX R4,[RP0] ; audio_irq.asm:110      LDX R4,[RP0]
.org 0x1402
    ST [0xF210],R4 ; audio_irq.asm:111      ST [0xF210],R4
.org 0x1406
    INC16 RP0 ; audio_irq.asm:112      INC16 RP0
.org 0x1408
    LDX R4,[RP0] ; audio_irq.asm:113      LDX R4,[RP0]
.org 0x140A
    ST [0xF211],R4 ; audio_irq.asm:114      ST [0xF211],R4
.org 0x140E
    INC16 RP0 ; audio_irq.asm:115      INC16 RP0
.org 0x1410
    LDX R4,[RP0] ; audio_irq.asm:116      LDX R4,[RP0]
.org 0x1412
    ST [0xF212],R4 ; audio_irq.asm:117      ST [0xF212],R4
.org 0x1416
    INC16 RP0 ; audio_irq.asm:118      INC16 RP0
.org 0x1418
    LDX R4,[RP0] ; audio_irq.asm:119      LDX R4,[RP0]
.org 0x141A
    ST [0xF213],R4 ; audio_irq.asm:120      ST [0xF213],R4
.org 0x141E
    INC16 RP0 ; audio_irq.asm:121      INC16 RP0
.org 0x1420
    LDI R5,0x03 ; audio_irq.asm:122      LDI R5,3
.org 0x1423
    ST [0xF202],R5 ; audio_irq.asm:123      ST [0xF202],R5
.org 0x1427
    LDX R4,[RP0] ; audio_irq.asm:124      LDX R4,[RP0]
.org 0x1429
    ST [0xF210],R4 ; audio_irq.asm:125      ST [0xF210],R4
.org 0x142D
    INC16 RP0 ; audio_irq.asm:126      INC16 RP0
.org 0x142F
    LDX R4,[RP0] ; audio_irq.asm:127      LDX R4,[RP0]
.org 0x1431
    ST [0xF211],R4 ; audio_irq.asm:128      ST [0xF211],R4
.org 0x1435
    INC16 RP0 ; audio_irq.asm:129      INC16 RP0
.org 0x1437
    LDX R4,[RP0] ; audio_irq.asm:130      LDX R4,[RP0]
.org 0x1439
    ST [0xF212],R4 ; audio_irq.asm:131      ST [0xF212],R4
.org 0x143D
    INC16 RP0 ; audio_irq.asm:132      INC16 RP0
.org 0x143F
    LDX R4,[RP0] ; audio_irq.asm:133      LDX R4,[RP0]
.org 0x1441
    ST [0xF213],R4 ; audio_irq.asm:134      ST [0xF213],R4
.org 0x1445
    INC16 RP0 ; audio_irq.asm:135      INC16 RP0
.org 0x1447
    LDI R5,0x04 ; audio_irq.asm:136      LDI R5,4
.org 0x144A
    ST [0xF202],R5 ; audio_irq.asm:137      ST [0xF202],R5
.org 0x144E
    LDX R4,[RP0] ; audio_irq.asm:138      LDX R4,[RP0]
.org 0x1450
    ST [0xF210],R4 ; audio_irq.asm:139      ST [0xF210],R4
.org 0x1454
    INC16 RP0 ; audio_irq.asm:140      INC16 RP0
.org 0x1456
    LDX R4,[RP0] ; audio_irq.asm:141      LDX R4,[RP0]
.org 0x1458
    ST [0xF211],R4 ; audio_irq.asm:142      ST [0xF211],R4
.org 0x145C
    INC16 RP0 ; audio_irq.asm:143      INC16 RP0
.org 0x145E
    LDX R4,[RP0] ; audio_irq.asm:144      LDX R4,[RP0]
.org 0x1460
    ST [0xF212],R4 ; audio_irq.asm:145      ST [0xF212],R4
.org 0x1464
    INC16 RP0 ; audio_irq.asm:146      INC16 RP0
.org 0x1466
    LDX R4,[RP0] ; audio_irq.asm:147      LDX R4,[RP0]
.org 0x1468
    ST [0xF213],R4 ; audio_irq.asm:148      ST [0xF213],R4
.org 0x146C
    INC16 RP0 ; audio_irq.asm:149      INC16 RP0
.org 0x146E
    RET ; audio_irq.asm:150      RET
.org 0x146F
    .byte 0x0D,0xC2,0x01,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x147B
    .byte 0x07,0x37,0x02,0x03,0x06,0xE1,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1487
    .byte 0x50,0xA2,0x02,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1493
    .byte 0x1A,0x84,0x03,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x149F
    .byte 0x50,0xA2,0x02,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x14AB
    .byte 0x07,0x37,0x02,0x03,0xC2,0x8D,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x14B7
    .byte 0x2A,0xF9,0x01,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x14C3
    .byte 0x07,0x37,0x02,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x14CF
    .byte 0xBF,0x58,0x02,0x03,0x30,0x96,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x14DB
    .byte 0xE4,0xF4,0x02,0x03,0x5F,0x2C,0x01,0x03,0x72,0x7A,0x01,0x03
.org 0x14E7
    .byte 0x1A,0x84,0x03,0x03,0x06,0xE1,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x14F3
    .byte 0x7E,0xB1,0x04,0x03,0x5F,0x2C,0x01,0x03,0x0D,0xC2,0x01,0x03
.org 0x14FF
    .byte 0x1A,0x84,0x03,0x03,0x30,0x96,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x150B
    .byte 0xE4,0xF4,0x02,0x03,0x39,0xBD,0x00,0x03,0x72,0x7A,0x01,0x03
.org 0x1517
    .byte 0x50,0xA2,0x02,0x03,0x06,0xE1,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1523
    .byte 0xE4,0xF4,0x02,0x03,0x5F,0x2C,0x01,0x03,0x0D,0xC2,0x01,0x03
.org 0x152F
    .byte 0x50,0xA2,0x02,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x153B
    .byte 0x07,0x37,0x02,0x03,0x06,0xE1,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1547
    .byte 0x0D,0xC2,0x01,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1553
    .byte 0x07,0x37,0x02,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x155F
    .byte 0x50,0xA2,0x02,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x156B
    .byte 0x1A,0x84,0x03,0x03,0xC2,0x8D,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1577
    .byte 0x54,0xF2,0x03,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1583
    .byte 0x1A,0x84,0x03,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x158F
    .byte 0x95,0x51,0x03,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x159B
    .byte 0x54,0xF2,0x03,0x03,0x28,0x51,0x01,0x03,0xCB,0xA8,0x01,0x03
.org 0x15A7
    .byte 0xA1,0x44,0x05,0x03,0x95,0xFC,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x15B3
    .byte 0x54,0xF2,0x03,0x03,0x28,0x51,0x01,0x03,0x2A,0xF9,0x01,0x03
.org 0x15BF
    .byte 0x95,0x51,0x03,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x15CB
    .byte 0xE4,0xF4,0x02,0x03,0x65,0xD4,0x00,0x03,0xCB,0xA8,0x01,0x03
.org 0x15D7
    .byte 0x50,0xA2,0x02,0x03,0x95,0xFC,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x15E3
    .byte 0x00,0x00,0x00,0x04,0x28,0x51,0x01,0x03,0x2A,0xF9,0x01,0x03
.org 0x15EF
    .byte 0x1A,0x84,0x03,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x15FB
    .byte 0x1A,0x84,0x03,0x03,0x06,0xE1,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1607
    .byte 0x50,0xA2,0x02,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1613
    .byte 0x07,0x37,0x02,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x161F
    .byte 0x50,0xA2,0x02,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x162B
    .byte 0x07,0x37,0x02,0x03,0xC2,0x8D,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1637
    .byte 0x0D,0xC2,0x01,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1643
    .byte 0x2A,0xF9,0x01,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x164F
    .byte 0xBF,0x58,0x02,0x03,0x30,0x96,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x165B
    .byte 0xE4,0xF4,0x02,0x03,0x5F,0x2C,0x01,0x03,0x72,0x7A,0x01,0x03
.org 0x1667
    .byte 0x1A,0x84,0x03,0x03,0x06,0xE1,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1673
    .byte 0xE4,0xF4,0x02,0x03,0x5F,0x2C,0x01,0x03,0x0D,0xC2,0x01,0x03
.org 0x167F
    .byte 0x7E,0xB1,0x04,0x03,0x30,0x96,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x168B
    .byte 0x1A,0x84,0x03,0x03,0x39,0xBD,0x00,0x03,0x72,0x7A,0x01,0x03
.org 0x1697
    .byte 0xE4,0xF4,0x02,0x03,0x06,0xE1,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x16A3
    .byte 0x50,0xA2,0x02,0x03,0x5F,0x2C,0x01,0x03,0x0D,0xC2,0x01,0x03
.org 0x16AF
    .byte 0x50,0xA2,0x02,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x16BB
    .byte 0x95,0x51,0x03,0x03,0x28,0x51,0x01,0x03,0xCB,0xA8,0x01,0x03
.org 0x16C7
    .byte 0x54,0xF2,0x03,0x03,0x95,0xFC,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x16D3
    .byte 0x7E,0xB1,0x04,0x03,0x28,0x51,0x01,0x03,0x2A,0xF9,0x01,0x03
.org 0x16DF
    .byte 0x54,0xF2,0x03,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x16EB
    .byte 0x95,0x51,0x03,0x03,0x65,0xD4,0x00,0x03,0xCB,0xA8,0x01,0x03
.org 0x16F7
    .byte 0xE4,0xF4,0x02,0x03,0x95,0xFC,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1703
    .byte 0x50,0xA2,0x02,0x03,0x28,0x51,0x01,0x03,0x2A,0xF9,0x01,0x03
.org 0x170F
    .byte 0x1A,0x84,0x03,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x171B
    .byte 0x50,0xA2,0x02,0x03,0x06,0xE1,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1727
    .byte 0x07,0x37,0x02,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1733
    .byte 0x2A,0xF9,0x01,0x03,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x173F
    .byte 0x0D,0xC2,0x01,0x03,0x83,0x70,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x174B
    .byte 0x07,0x37,0x02,0x03,0xC2,0x8D,0x00,0x03,0x84,0x1B,0x01,0x03
.org 0x1757
    .byte 0x0D,0xC2,0x01,0x03,0x94,0xA8,0x00,0x03,0x00,0x00,0x00,0x04
.org 0x1763
    .byte 0x00,0x00,0x00,0x04,0x06,0xE1,0x00,0x03,0x28,0x51,0x01,0x03
.org 0x176F
    LDI R1,0x02 ; audio_irq.asm:218      LDI R1,2
.org 0x1772
    CMP R2,R1 ; audio_irq.asm:219      CMP R2,R1
.org 0x1774
    BNE +36 ; audio_irq.asm:220      BNE fx1
.org 0x1776
    LDI R0,0x02 ; audio_irq.asm:221      LDI R0,2
.org 0x1779
    ST [0xF202],R0 ; audio_irq.asm:222      ST [0xF202],R0
.org 0x177D
    LDI R0,0xE1 ; audio_irq.asm:223      LDI R0,225
.org 0x1780
    ST [0xF210],R0 ; audio_irq.asm:224      ST [0xF210],R0
.org 0x1784
    LDI R0,0x46 ; audio_irq.asm:225      LDI R0,70
.org 0x1787
    ST [0xF211],R0 ; audio_irq.asm:226      ST [0xF211],R0
.org 0x178B
    LDI R0,0x00 ; audio_irq.asm:227      LDI R0,0
.org 0x178E
    ST [0xF212],R0 ; audio_irq.asm:228      ST [0xF212],R0
.org 0x1792
    LDI R0,0x03 ; audio_irq.asm:229      LDI R0,3
.org 0x1795
    ST [0xF213],R0 ; audio_irq.asm:230      ST [0xF213],R0
.org 0x1799
    RET ; audio_irq.asm:231      RET
.org 0x179A
    LDI R1,0x03 ; audio_irq.asm:233      LDI R1,3
.org 0x179D
    CMP R2,R1 ; audio_irq.asm:234      CMP R2,R1
.org 0x179F
    BNE +36 ; audio_irq.asm:235      BNE fx2
.org 0x17A1
    LDI R0,0x02 ; audio_irq.asm:236      LDI R0,2
.org 0x17A4
    ST [0xF202],R0 ; audio_irq.asm:237      ST [0xF202],R0
.org 0x17A8
    LDI R0,0xCD ; audio_irq.asm:238      LDI R0,205
.org 0x17AB
    ST [0xF210],R0 ; audio_irq.asm:239      ST [0xF210],R0
.org 0x17AF
    LDI R0,0x85 ; audio_irq.asm:240      LDI R0,133
.org 0x17B2
    ST [0xF211],R0 ; audio_irq.asm:241      ST [0xF211],R0
.org 0x17B6
    LDI R0,0x00 ; audio_irq.asm:242      LDI R0,0
.org 0x17B9
    ST [0xF212],R0 ; audio_irq.asm:243      ST [0xF212],R0
.org 0x17BD
    LDI R0,0x03 ; audio_irq.asm:244      LDI R0,3
.org 0x17C0
    ST [0xF213],R0 ; audio_irq.asm:245      ST [0xF213],R0
.org 0x17C4
    RET ; audio_irq.asm:246      RET
.org 0x17C5
    LDI R1,0x0C ; audio_irq.asm:248      LDI R1,12
.org 0x17C8
    CMP R2,R1 ; audio_irq.asm:249      CMP R2,R1
.org 0x17CA
    BNE +36 ; audio_irq.asm:250      BNE fx3
.org 0x17CC
    LDI R0,0x02 ; audio_irq.asm:251      LDI R0,2
.org 0x17CF
    ST [0xF202],R0 ; audio_irq.asm:252      ST [0xF202],R0
.org 0x17D3
    LDI R0,0x1A ; audio_irq.asm:253      LDI R0,26
.org 0x17D6
    ST [0xF210],R0 ; audio_irq.asm:254      ST [0xF210],R0
.org 0x17DA
    LDI R0,0x84 ; audio_irq.asm:255      LDI R0,132
.org 0x17DD
    ST [0xF211],R0 ; audio_irq.asm:256      ST [0xF211],R0
.org 0x17E1
    LDI R0,0x03 ; audio_irq.asm:257      LDI R0,3
.org 0x17E4
    ST [0xF212],R0 ; audio_irq.asm:258      ST [0xF212],R0
.org 0x17E8
    LDI R0,0x03 ; audio_irq.asm:259      LDI R0,3
.org 0x17EB
    ST [0xF213],R0 ; audio_irq.asm:260      ST [0xF213],R0
.org 0x17EF
    RET ; audio_irq.asm:261      RET
.org 0x17F0
    LDI R1,0x0F ; audio_irq.asm:263      LDI R1,15
.org 0x17F3
    CMP R2,R1 ; audio_irq.asm:264      CMP R2,R1
.org 0x17F5
    BNE +36 ; audio_irq.asm:265      BNE fx4
.org 0x17F7
    LDI R0,0x02 ; audio_irq.asm:266      LDI R0,2
.org 0x17FA
    ST [0xF202],R0 ; audio_irq.asm:267      ST [0xF202],R0
.org 0x17FE
    LDI R0,0xD3 ; audio_irq.asm:268      LDI R0,211
.org 0x1801
    ST [0xF210],R0 ; audio_irq.asm:269      ST [0xF210],R0
.org 0x1805
    LDI R0,0x94 ; audio_irq.asm:270      LDI R0,148
.org 0x1808
    ST [0xF211],R0 ; audio_irq.asm:271      ST [0xF211],R0
.org 0x180C
    LDI R0,0x05 ; audio_irq.asm:272      LDI R0,5
.org 0x180F
    ST [0xF212],R0 ; audio_irq.asm:273      ST [0xF212],R0
.org 0x1813
    LDI R0,0x03 ; audio_irq.asm:274      LDI R0,3
.org 0x1816
    ST [0xF213],R0 ; audio_irq.asm:275      ST [0xF213],R0
.org 0x181A
    RET ; audio_irq.asm:276      RET
.org 0x181B
    RET ; audio_irq.asm:278      RET
.org 0x181C
    LDI16 RP0,0x802A ; font.c:9      LDI16 RP0,c_666F6E745F726F7773
.org 0x1820
    LDI16 RP1,0x183C ; font.c:10      LDI16 RP1,init_0
.org 0x1824
    LDI16 RP2,0x00FC ; font.c:11      LDI16 RP2,252
.org 0x1828
    PUSH16 RP3 ; font.c:12      PUSH16 RP3
.org 0x182A
    LDX R6,[RP1] ; font.c:14      LDX R6,[RP1]
.org 0x182C
    STX [RP0],R6 ; font.c:15      STX [RP0],R6
.org 0x182E
    INC16 RP0 ; font.c:16      INC16 RP0
.org 0x1830
    INC16 RP1 ; font.c:17      INC16 RP1
.org 0x1832
    DEC16 RP2 ; font.c:18      DEC16 RP2
.org 0x1834
    BNE -12 ; font.c:19      BNE L_1
.org 0x1836
    POP16 RP3 ; font.c:20      POP16 RP3
.org 0x1838
    RET ; font.c:21      RET
.org 0x1839
    HALT ; font.c:23      HALT
.org 0x183A
    JR -3 ; font.c:24      JR __frame_fault
.org 0x183C
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x184C
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x185C
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x186C
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x187C
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x188C
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x189C
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x18AC
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x18BC
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x18CC
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x18DC
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x18EC
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x18FC
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x190C
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x191C
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x192C
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x1938
    LDI16 RP0,0x0001 ; garage_data.c:42      LDI16 RP0,0x0001
.org 0x193C
    LDI R1,0x00 ; garage_data.c:43      LDI R1,0
.org 0x193F
    ST [0x8140],R0 ; garage_data.c:44      ST [c_6F776E6564+0],R0
.org 0x1943
    LDI16 RP0,0x0003 ; garage_data.c:46      LDI16 RP0,0x0003
.org 0x1947
    ST16 [0x8156],RP0 ; garage_data.c:47      ST16 [c_67726176697479+0],RP0
.org 0x194B
    RET ; garage_data.c:48      RET
.org 0x194C
    HALT ; garage_data.c:50      HALT
.org 0x194D
    JR -3 ; garage_data.c:51      JR __frame_fault
.org 0x194F
    RET ; items.c:21      RET
.org 0x1950
    LDI16 RP1,0x0008 ; items.c:25      LDI16 RP1,8
.org 0x1954
    SUB16 RP3,RP1 ; items.c:26      SUB16 RP3,RP1
.org 0x1956
    LDI16 RP1,0xA000 ; items.c:27      LDI16 RP1,0xA000
.org 0x195A
    CMP16 RP3,RP1 ; items.c:28      CMP16 RP3,RP1
.org 0x195C
    BLO +115 ; items.c:29      BLO __frame_fault
.org 0x195E
    LDI16 RP0,0x0000 ; items.c:34      LDI16 RP0,0x0000
.org 0x1962
    LDI R1,0x00 ; items.c:35      LDI R1,0
.org 0x1965
    STXI [RP3+0],R0 ; items.c:36      STXI [RP3+0],R0
.org 0x1968
    LDXI R0,[RP3+0] ; items.c:38      LDXI R0,[RP3+0]
.org 0x196B
    LDI R1,0x00 ; items.c:39      LDI R1,0
.org 0x196E
    LDI16 RP1,0x0028 ; items.c:40      LDI16 RP1,0x0028
.org 0x1972
    CMP16 RP0,RP1 ; items.c:41      CMP16 RP0,RP1
.org 0x1974
    BGE +45 ; items.c:42      BGE L_8
.org 0x1976
    LDI16 RP0,0x8164 ; items.c:44      LDI16 RP0,c_74616B656E
.org 0x197A
    LDXI R2,[RP3+0] ; items.c:45      LDXI R2,[RP3+0]
.org 0x197D
    LDI R3,0x00 ; items.c:46      LDI R3,0
.org 0x1980
    ADD16 RP0,RP1 ; items.c:47      ADD16 RP0,RP1
.org 0x1982
    PUSH16 RP0 ; items.c:48      PUSH16 RP0
.org 0x1984
    LDI16 RP0,0x0000 ; items.c:49      LDI16 RP0,0x0000
.org 0x1988
    LDI R1,0x00 ; items.c:50      LDI R1,0
.org 0x198B
    POP16 RP1 ; items.c:51      POP16 RP1
.org 0x198D
    STX [RP1],R0 ; items.c:52      STX [RP1],R0
.org 0x198F
    LDXI R0,[RP3+0] ; items.c:54      LDXI R0,[RP3+0]
.org 0x1992
    LDI R1,0x00 ; items.c:55      LDI R1,0
.org 0x1995
    MOV16 RP2,RP0 ; items.c:56      MOV16 RP2,RP0
.org 0x1997
    INC16 RP0 ; items.c:57      INC16 RP0
.org 0x1999
    LDI R1,0x00 ; items.c:58      LDI R1,0
.org 0x199C
    STXI [RP3+0],R0 ; items.c:59      STXI [RP3+0],R0
.org 0x199F
    MOV16 RP0,RP2 ; items.c:60      MOV16 RP0,RP2
.org 0x19A1
    JR -59 ; items.c:61      JR L_6
.org 0x19A3
    LDI16 RP0,0x0000 ; items.c:64      LDI16 RP0,0x0000
.org 0x19A7
    ST16 [0x818C],RP0 ; items.c:65      ST16 [c_7374756E74+0],RP0
.org 0x19AB
    LDI16 RP0,0x0000 ; items.c:66      LDI16 RP0,0x0000
.org 0x19AF
    ST16 [0x818E],RP0 ; items.c:67      ST16 [c_726F746174696F6E+0],RP0
.org 0x19B3
    LDI16 RP0,0x0000 ; items.c:68      LDI16 RP0,0x0000
.org 0x19B7
    ST16 [0x8190],RP0 ; items.c:69      ST16 [c_70726576696F75735F74696C74+0],RP0
.org 0x19BB
    LDI16 RP0,0x0000 ; items.c:70      LDI16 RP0,0x0000
.org 0x19BF
    LDI R1,0x00 ; items.c:71      LDI R1,0
.org 0x19C2
    ST [0x8192],R0 ; items.c:72      ST [c_616972+0],R0
.org 0x19C6
    LDI16 RP0,0x0000 ; items.c:74      LDI16 RP0,0
.org 0x19CA
    LDI16 RP1,0x0008 ; items.c:76      LDI16 RP1,8
.org 0x19CE
    ADD16 RP3,RP1 ; items.c:77      ADD16 RP3,RP1
.org 0x19D0
    RET ; items.c:78      RET
.org 0x19D1
    HALT ; items.c:80      HALT
.org 0x19D2
    JR -3 ; items.c:81      JR __frame_fault
.org 0x19D4
    RET ; main.c:76      RET
.org 0x19D5
    LDI16 RP1,0x0011 ; main.c:80      LDI16 RP1,17
.org 0x19D9
    SUB16 RP3,RP1 ; main.c:81      SUB16 RP3,RP1
.org 0x19DB
    LDI16 RP1,0xA000 ; main.c:82      LDI16 RP1,0xA000
.org 0x19DF
    CMP16 RP3,RP1 ; main.c:83      CMP16 RP3,RP1
.org 0x19E1
    BHS +3 ; main.c:84      BHS +3
.org 0x19E3
    JMP 0x1D44 ; main.c:85      JMP __frame_fault
.org 0x19E6
    CALL 0x22E4 ; main.c:94      CALL c_6172745F696E6974
.org 0x19E9
    CALL 0x229E ; main.c:95      CALL c_6C6F61645F676172616765
.org 0x19EC
    CALL 0x22B2 ; main.c:96      CALL c_676172616765
.org 0x19EF
    CALL 0x22D0 ; main.c:97      CALL c_7265736574
.org 0x19F2
    CALL 0x22EE ; main.c:98      CALL c_617564696F5F696E6974
.org 0x19F5
    CALL 0x0F9D ; main.c:99      CALL c_61686E385F6D696C6C6973
.org 0x19F8
    STXI16 [RP3+4],RP0 ; main.c:100      STXI16 [RP3+4],RP0
.org 0x19FB
    LDI16 RP0,0x0000 ; main.c:101      LDI16 RP0,0x0000
.org 0x19FF
    LDI R1,0x00 ; main.c:102      LDI R1,0
.org 0x1A02
    STXI [RP3+8],R0 ; main.c:103      STXI [RP3+8],R0
.org 0x1A05
    LDI16 RP0,0x0000 ; main.c:104      LDI16 RP0,0x0000
.org 0x1A09
    LDI R1,0x00 ; main.c:105      LDI R1,0
.org 0x1A0C
    STXI [RP3+9],R0 ; main.c:106      STXI [RP3+9],R0
.org 0x1A0F
    LDI16 RP0,0x0000 ; main.c:107      LDI16 RP0,0x0000
.org 0x1A13
    LDI R1,0x00 ; main.c:108      LDI R1,0
.org 0x1A16
    STXI [RP3+10],R0 ; main.c:109      STXI [RP3+10],R0
.org 0x1A19
    LDI16 RP0,0x0001 ; main.c:111      LDI16 RP0,0x0001
.org 0x1A1D
    OR R0,R1 ; main.c:112      OR R0,R1
.org 0x1A1F
    BNE +3 ; main.c:113      BNE +3
.org 0x1A21
    JMP 0x1D2D ; main.c:114      JMP L_14
.org 0x1A24
    CALL 0x27A0 ; main.c:115      CALL c_61686E385F636F6E736F6C65325F6B6579
.org 0x1A27
    STXI16 [RP3+2],RP0 ; main.c:116      STXI16 [RP3+2],RP0
.org 0x1A2A
    LDI16 RP0,0x0000 ; main.c:117      LDI16 RP0,0x0000
.org 0x1A2E
    PUSH16 RP0 ; main.c:118      PUSH16 RP0
.org 0x1A30
    CALL 0x0F97 ; main.c:119      CALL c_61686E385F706164
.org 0x1A33
    ADJSP +2 ; main.c:120      ADJSP +2
.org 0x1A35
    STXI16 [RP3+0],RP0 ; main.c:121      STXI16 [RP3+0],RP0
.org 0x1A38
    LDXI16 RP0,[RP3+0] ; main.c:122      LDXI16 RP0,[RP3+0]
.org 0x1A3B
    LDI16 RP1,0xFFFF ; main.c:123      LDI16 RP1,0xFFFF
.org 0x1A3F
    CMP16 RP0,RP1 ; main.c:124      CMP16 RP0,RP1
.org 0x1A41
    BNE +7 ; main.c:125      BNE L_16
.org 0x1A43
    LDI16 RP0,0x0000 ; main.c:127      LDI16 RP0,0x0000
.org 0x1A47
    STXI16 [RP3+0],RP0 ; main.c:128      STXI16 [RP3+0],RP0
.org 0x1A4A
    LDXI16 RP0,[RP3+2] ; main.c:130      LDXI16 RP0,[RP3+2]
.org 0x1A4D
    LDI16 RP1,0x001B ; main.c:131      LDI16 RP1,0x001B
.org 0x1A51
    CMP16 RP0,RP1 ; main.c:132      CMP16 RP0,RP1
.org 0x1A53
    BEQ +21 ; main.c:133      BEQ L_20
.org 0x1A55
    LDXI16 RP0,[RP3+0] ; main.c:135      LDXI16 RP0,[RP3+0]
.org 0x1A58
    ANDI R0,0x04 ; main.c:136      ANDI R0,4
.org 0x1A5B
    LDI R1,0x00 ; main.c:137      LDI R1,0
.org 0x1A5E
    OR R0,R1 ; main.c:138      OR R0,R1
.org 0x1A60
    LDI16 RP0,0x0000 ; main.c:139      LDI16 RP0,0
.org 0x1A64
    BEQ +2 ; main.c:140      BEQ +2
.org 0x1A66
    INC16 RP0 ; main.c:141      INC16 RP0
.org 0x1A68
    JR +4 ; main.c:142      JR L_21
.org 0x1A6A
    LDI16 RP0,0x0001 ; main.c:144      LDI16 RP0,1
.org 0x1A6E
    OR R0,R1 ; main.c:146      OR R0,R1
.org 0x1A70
    BEQ +3 ; main.c:147      BEQ L_18
.org 0x1A72
    JMP 0x1D2D ; main.c:149      JMP L_14
.org 0x1A75
    LDXI16 RP0,[RP3+2] ; main.c:151      LDXI16 RP0,[RP3+2]
.org 0x1A78
    LDI16 RP1,0x0064 ; main.c:152      LDI16 RP1,0x0064
.org 0x1A7C
    CMP16 RP0,RP1 ; main.c:153      CMP16 RP0,RP1
.org 0x1A7E
    BEQ +31 ; main.c:154      BEQ L_24
.org 0x1A80
    LDXI16 RP0,[RP3+2] ; main.c:156      LDXI16 RP0,[RP3+2]
.org 0x1A83
    LDI16 RP1,0x0102 ; main.c:157      LDI16 RP1,0x0102
.org 0x1A87
    CMP16 RP0,RP1 ; main.c:158      CMP16 RP0,RP1
.org 0x1A89
    LDI16 RP0,0x0001 ; main.c:159      LDI16 RP0,1
.org 0x1A8D
    BEQ +4 ; main.c:160      BEQ +4
.org 0x1A8F
    LDI16 RP0,0x0000 ; main.c:161      LDI16 RP0,0
.org 0x1A93
    OR R0,R1 ; main.c:162      OR R0,R1
.org 0x1A95
    LDI16 RP0,0x0000 ; main.c:163      LDI16 RP0,0
.org 0x1A99
    BEQ +2 ; main.c:164      BEQ +2
.org 0x1A9B
    INC16 RP0 ; main.c:165      INC16 RP0
.org 0x1A9D
    JR +4 ; main.c:166      JR L_25
.org 0x1A9F
    LDI16 RP0,0x0001 ; main.c:168      LDI16 RP0,1
.org 0x1AA3
    OR R0,R1 ; main.c:170      OR R0,R1
.org 0x1AA5
    BEQ +10 ; main.c:171      BEQ L_22
.org 0x1AA7
    LDI16 RP0,0x000A ; main.c:173      LDI16 RP0,0x000A
.org 0x1AAB
    LDI R1,0x00 ; main.c:174      LDI R1,0
.org 0x1AAE
    STXI [RP3+8],R0 ; main.c:175      STXI [RP3+8],R0
.org 0x1AB1
    LDXI16 RP0,[RP3+2] ; main.c:177      LDXI16 RP0,[RP3+2]
.org 0x1AB4
    LDI16 RP1,0x0061 ; main.c:178      LDI16 RP1,0x0061
.org 0x1AB8
    CMP16 RP0,RP1 ; main.c:179      CMP16 RP0,RP1
.org 0x1ABA
    BEQ +31 ; main.c:180      BEQ L_28
.org 0x1ABC
    LDXI16 RP0,[RP3+2] ; main.c:182      LDXI16 RP0,[RP3+2]
.org 0x1ABF
    LDI16 RP1,0x0101 ; main.c:183      LDI16 RP1,0x0101
.org 0x1AC3
    CMP16 RP0,RP1 ; main.c:184      CMP16 RP0,RP1
.org 0x1AC5
    LDI16 RP0,0x0001 ; main.c:185      LDI16 RP0,1
.org 0x1AC9
    BEQ +4 ; main.c:186      BEQ +4
.org 0x1ACB
    LDI16 RP0,0x0000 ; main.c:187      LDI16 RP0,0
.org 0x1ACF
    OR R0,R1 ; main.c:188      OR R0,R1
.org 0x1AD1
    LDI16 RP0,0x0000 ; main.c:189      LDI16 RP0,0
.org 0x1AD5
    BEQ +2 ; main.c:190      BEQ +2
.org 0x1AD7
    INC16 RP0 ; main.c:191      INC16 RP0
.org 0x1AD9
    JR +4 ; main.c:192      JR L_29
.org 0x1ADB
    LDI16 RP0,0x0001 ; main.c:194      LDI16 RP0,1
.org 0x1ADF
    OR R0,R1 ; main.c:196      OR R0,R1
.org 0x1AE1
    BEQ +10 ; main.c:197      BEQ L_26
.org 0x1AE3
    LDI16 RP0,0x000A ; main.c:199      LDI16 RP0,0x000A
.org 0x1AE7
    LDI R1,0x00 ; main.c:200      LDI R1,0
.org 0x1AEA
    STXI [RP3+9],R0 ; main.c:201      STXI [RP3+9],R0
.org 0x1AED
    LDXI16 RP0,[RP3+2] ; main.c:203      LDXI16 RP0,[RP3+2]
.org 0x1AF0
    LDI16 RP1,0x000A ; main.c:204      LDI16 RP1,0x000A
.org 0x1AF4
    CMP16 RP0,RP1 ; main.c:205      CMP16 RP0,RP1
.org 0x1AF6
    BEQ +31 ; main.c:206      BEQ L_34
.org 0x1AF8
    LDXI16 RP0,[RP3+2] ; main.c:208      LDXI16 RP0,[RP3+2]
.org 0x1AFB
    LDI16 RP1,0x000D ; main.c:209      LDI16 RP1,0x000D
.org 0x1AFF
    CMP16 RP0,RP1 ; main.c:210      CMP16 RP0,RP1
.org 0x1B01
    LDI16 RP0,0x0001 ; main.c:211      LDI16 RP0,1
.org 0x1B05
    BEQ +4 ; main.c:212      BEQ +4
.org 0x1B07
    LDI16 RP0,0x0000 ; main.c:213      LDI16 RP0,0
.org 0x1B0B
    OR R0,R1 ; main.c:214      OR R0,R1
.org 0x1B0D
    LDI16 RP0,0x0000 ; main.c:215      LDI16 RP0,0
.org 0x1B11
    BEQ +2 ; main.c:216      BEQ +2
.org 0x1B13
    INC16 RP0 ; main.c:217      INC16 RP0
.org 0x1B15
    JR +4 ; main.c:218      JR L_35
.org 0x1B17
    LDI16 RP0,0x0001 ; main.c:220      LDI16 RP0,1
.org 0x1B1B
    OR R0,R1 ; main.c:222      OR R0,R1
.org 0x1B1D
    BNE +21 ; main.c:223      BNE L_32
.org 0x1B1F
    LDXI16 RP0,[RP3+0] ; main.c:225      LDXI16 RP0,[RP3+0]
.org 0x1B22
    ANDI R0,0x08 ; main.c:226      ANDI R0,8
.org 0x1B25
    LDI R1,0x00 ; main.c:227      LDI R1,0
.org 0x1B28
    OR R0,R1 ; main.c:228      OR R0,R1
.org 0x1B2A
    LDI16 RP0,0x0000 ; main.c:229      LDI16 RP0,0
.org 0x1B2E
    BEQ +2 ; main.c:230      BEQ +2
.org 0x1B30
    INC16 RP0 ; main.c:231      INC16 RP0
.org 0x1B32
    JR +4 ; main.c:232      JR L_33
.org 0x1B34
    LDI16 RP0,0x0001 ; main.c:234      LDI16 RP0,1
.org 0x1B38
    OR R0,R1 ; main.c:236      OR R0,R1
.org 0x1B3A
    BEQ +10 ; main.c:237      BEQ L_30
.org 0x1B3C
    LDI16 RP0,0x0001 ; main.c:239      LDI16 RP0,0x0001
.org 0x1B40
    LDI R1,0x00 ; main.c:240      LDI R1,0
.org 0x1B43
    STXI [RP3+10],R0 ; main.c:241      STXI [RP3+10],R0
.org 0x1B46
    CALL 0x0F9D ; main.c:243      CALL c_61686E385F6D696C6C6973
.org 0x1B49
    STXI16 [RP3+6],RP0 ; main.c:244      STXI16 [RP3+6],RP0
.org 0x1B4C
    LDXI16 RP0,[RP3+6] ; main.c:245      LDXI16 RP0,[RP3+6]
.org 0x1B4F
    LDXI16 RP1,[RP3+4] ; main.c:246      LDXI16 RP1,[RP3+4]
.org 0x1B52
    SUB16 RP0,RP1 ; main.c:247      SUB16 RP0,RP1
.org 0x1B54
    LDI16 RP1,0x0021 ; main.c:248      LDI16 RP1,0x0021
.org 0x1B58
    CMP16 RP0,RP1 ; main.c:249      CMP16 RP0,RP1
.org 0x1B5A
    BHS +3 ; main.c:250      BHS L_36
.org 0x1B5C
    JMP 0x1D2A ; main.c:252      JMP L_13
.org 0x1B5F
    LDXI16 RP0,[RP3+6] ; main.c:254      LDXI16 RP0,[RP3+6]
.org 0x1B62
    STXI16 [RP3+4],RP0 ; main.c:255      STXI16 [RP3+4],RP0
.org 0x1B65
    LD R0,[0x81AC] ; main.c:256      LD R0,[c_7469636B]
.org 0x1B69
    LDI R1,0x00 ; main.c:257      LDI R1,0
.org 0x1B6C
    MOV16 RP2,RP0 ; main.c:258      MOV16 RP2,RP0
.org 0x1B6E
    INC16 RP0 ; main.c:259      INC16 RP0
.org 0x1B70
    LDI R1,0x00 ; main.c:260      LDI R1,0
.org 0x1B73
    ST [0x81AC],R0 ; main.c:261      ST [c_7469636B+0],R0
.org 0x1B77
    MOV16 RP0,RP2 ; main.c:262      MOV16 RP0,RP2
.org 0x1B79
    LD R0,[0x81AB] ; main.c:263      LD R0,[c_64656164]
.org 0x1B7D
    LDI R1,0x00 ; main.c:264      LDI R1,0
.org 0x1B80
    OR R0,R1 ; main.c:265      OR R0,R1
.org 0x1B82
    BNE +3 ; main.c:266      BNE +3
.org 0x1B84
    JMP 0x1C03 ; main.c:267      JMP L_38
.org 0x1B87
    LD R0,[0x81B5] ; main.c:268      LD R0,[c_70616964]
.org 0x1B8B
    LDI R1,0x00 ; main.c:269      LDI R1,0
.org 0x1B8E
    OR R0,R1 ; main.c:270      OR R0,R1
.org 0x1B90
    LDI16 RP0,0x0000 ; main.c:271      LDI16 RP0,0
.org 0x1B94
    BNE +2 ; main.c:272      BNE +2
.org 0x1B96
    INC16 RP0 ; main.c:273      INC16 RP0
.org 0x1B98
    OR R0,R1 ; main.c:274      OR R0,R1
.org 0x1B9A
    BEQ +52 ; main.c:275      BEQ L_41
.org 0x1B9C
    LD16 RP0,[0x81B1] ; main.c:277      LD16 RP0,[c_77616C6C6574]
.org 0x1BA0
    PUSH16 RP0 ; main.c:278      PUSH16 RP0
.org 0x1BA2
    LDI16 RP0,0xEA60 ; main.c:279      LDI16 RP0,0xEA60
.org 0x1BA6
    LD16 RP1,[0x81A5] ; main.c:280      LD16 RP1,[c_636F696E73]
.org 0x1BAA
    SUB16 RP0,RP1 ; main.c:281      SUB16 RP0,RP1
.org 0x1BAC
    MOV16 RP1,RP0 ; main.c:282      MOV16 RP1,RP0
.org 0x1BAE
    POP16 RP0 ; main.c:283      POP16 RP0
.org 0x1BB0
    CMP16 RP0,RP1 ; main.c:284      CMP16 RP0,RP1
.org 0x1BB2
    BHS +14 ; main.c:285      BHS L_44
.org 0x1BB4
    LD16 RP0,[0x81B1] ; main.c:287      LD16 RP0,[c_77616C6C6574]
.org 0x1BB8
    LD16 RP1,[0x81A5] ; main.c:288      LD16 RP1,[c_636F696E73]
.org 0x1BBC
    ADD16 RP0,RP1 ; main.c:289      ADD16 RP0,RP1
.org 0x1BBE
    ST16 [0x81B1],RP0 ; main.c:290      ST16 [c_77616C6C6574+0],RP0
.org 0x1BC2
    LDI16 RP0,0x0001 ; main.c:292      LDI16 RP0,0x0001
.org 0x1BC6
    LDI R1,0x00 ; main.c:293      LDI R1,0
.org 0x1BC9
    ST [0x81B5],R0 ; main.c:294      ST [c_70616964+0],R0
.org 0x1BCD
    CALL 0x22A8 ; main.c:295      CALL c_736176655F676172616765
.org 0x1BD0
    LDXI R0,[RP3+10] ; main.c:298      LDXI R0,[RP3+10]
.org 0x1BD3
    LDI R1,0x00 ; main.c:299      LDI R1,0
.org 0x1BD6
    OR R0,R1 ; main.c:300      OR R0,R1
.org 0x1BD8
    BEQ +38 ; main.c:301      BEQ L_46
.org 0x1BDA
    CALL 0x22F8 ; main.c:303      CALL c_617564696F5F73687574646F776E
.org 0x1BDD
    CALL 0x22B2 ; main.c:304      CALL c_676172616765
.org 0x1BE0
    CALL 0x22D0 ; main.c:305      CALL c_7265736574
.org 0x1BE3
    CALL 0x22EE ; main.c:306      CALL c_617564696F5F696E6974
.org 0x1BE6
    CALL 0x0F9D ; main.c:307      CALL c_61686E385F6D696C6C6973
.org 0x1BE9
    STXI16 [RP3+4],RP0 ; main.c:308      STXI16 [RP3+4],RP0
.org 0x1BEC
    LDI16 RP0,0x0000 ; main.c:309      LDI16 RP0,0x0000
.org 0x1BF0
    LDI R1,0x00 ; main.c:310      LDI R1,0
.org 0x1BF3
    STXI [RP3+8],R0 ; main.c:311      STXI [RP3+8],R0
.org 0x1BF6
    LDI16 RP0,0x0000 ; main.c:312      LDI16 RP0,0x0000
.org 0x1BFA
    LDI R1,0x00 ; main.c:313      LDI R1,0
.org 0x1BFD
    STXI [RP3+9],R0 ; main.c:314      STXI [RP3+9],R0
.org 0x1C00
    JMP 0x1D13 ; main.c:318      JMP L_39
.org 0x1C03
    LDXI R0,[RP3+8] ; main.c:320      LDXI R0,[RP3+8]
.org 0x1C06
    LDI R1,0x00 ; main.c:321      LDI R1,0
.org 0x1C09
    OR R0,R1 ; main.c:322      OR R0,R1
.org 0x1C0B
    BEQ +27 ; main.c:323      BEQ L_50
.org 0x1C0D
    LDXI R0,[RP3+8] ; main.c:325      LDXI R0,[RP3+8]
.org 0x1C10
    LDI R1,0x00 ; main.c:326      LDI R1,0
.org 0x1C13
    MOV16 RP2,RP0 ; main.c:327      MOV16 RP2,RP0
.org 0x1C15
    DEC16 RP0 ; main.c:328      DEC16 RP0
.org 0x1C17
    LDI R1,0x00 ; main.c:329      LDI R1,0
.org 0x1C1A
    STXI [RP3+8],R0 ; main.c:330      STXI [RP3+8],R0
.org 0x1C1D
    MOV16 RP0,RP2 ; main.c:331      MOV16 RP0,RP2
.org 0x1C1F
    LDXI16 RP0,[RP3+0] ; main.c:332      LDXI16 RP0,[RP3+0]
.org 0x1C22
    ORI R0,0x80 ; main.c:333      ORI R0,128
.org 0x1C25
    STXI16 [RP3+0],RP0 ; main.c:334      STXI16 [RP3+0],RP0
.org 0x1C28
    LDXI R0,[RP3+9] ; main.c:337      LDXI R0,[RP3+9]
.org 0x1C2B
    LDI R1,0x00 ; main.c:338      LDI R1,0
.org 0x1C2E
    OR R0,R1 ; main.c:339      OR R0,R1
.org 0x1C30
    BEQ +27 ; main.c:340      BEQ L_53
.org 0x1C32
    LDXI R0,[RP3+9] ; main.c:342      LDXI R0,[RP3+9]
.org 0x1C35
    LDI R1,0x00 ; main.c:343      LDI R1,0
.org 0x1C38
    MOV16 RP2,RP0 ; main.c:344      MOV16 RP2,RP0
.org 0x1C3A
    DEC16 RP0 ; main.c:345      DEC16 RP0
.org 0x1C3C
    LDI R1,0x00 ; main.c:346      LDI R1,0
.org 0x1C3F
    STXI [RP3+9],R0 ; main.c:347      STXI [RP3+9],R0
.org 0x1C42
    MOV16 RP0,RP2 ; main.c:348      MOV16 RP0,RP2
.org 0x1C44
    LDXI16 RP0,[RP3+0] ; main.c:349      LDXI16 RP0,[RP3+0]
.org 0x1C47
    ORI R0,0x40 ; main.c:350      ORI R0,64
.org 0x1C4A
    STXI16 [RP3+0],RP0 ; main.c:351      STXI16 [RP3+0],RP0
.org 0x1C4D
    LD16 RP0,[0x81A5] ; main.c:357      LD16 RP0,[c_636F696E73]
.org 0x1C51
    STXI16 [RP3+11],RP0 ; main.c:358      STXI16 [RP3+11],RP0
.org 0x1C54
    LD16 RP0,[0x81A7] ; main.c:359      LD16 RP0,[c_6675656C]
.org 0x1C58
    STXI16 [RP3+13],RP0 ; main.c:360      STXI16 [RP3+13],RP0
.org 0x1C5B
    LD16 RP0,[0x8199] ; main.c:361      LD16 RP0,[c_7679]
.org 0x1C5F
    STXI16 [RP3+15],RP0 ; main.c:362      STXI16 [RP3+15],RP0
.org 0x1C62
    LDXI16 RP0,[RP3+0] ; main.c:363      LDXI16 RP0,[RP3+0]
.org 0x1C65
    PUSH16 RP0 ; main.c:364      PUSH16 RP0
.org 0x1C67
    CALL 0x2258 ; main.c:365      CALL c_70687973696373
.org 0x1C6A
    ADJSP +2 ; main.c:366      ADJSP +2
.org 0x1C6C
    LD R0,[0x81AB] ; main.c:367      LD R0,[c_64656164]
.org 0x1C70
    LDI R1,0x00 ; main.c:368      LDI R1,0
.org 0x1C73
    OR R0,R1 ; main.c:369      OR R0,R1
.org 0x1C75
    LDI16 RP0,0x0000 ; main.c:370      LDI16 RP0,0
.org 0x1C79
    BNE +2 ; main.c:371      BNE +2
.org 0x1C7B
    INC16 RP0 ; main.c:372      INC16 RP0
.org 0x1C7D
    OR R0,R1 ; main.c:373      OR R0,R1
.org 0x1C7F
    BEQ +3 ; main.c:374      BEQ L_60
.org 0x1C81
    CALL 0x228A ; main.c:376      CALL c_6974656D735F73746570
.org 0x1C84
    LD R0,[0x81AB] ; main.c:378      LD R0,[c_64656164]
.org 0x1C88
    LDI R1,0x00 ; main.c:379      LDI R1,0
.org 0x1C8B
    OR R0,R1 ; main.c:380      OR R0,R1
.org 0x1C8D
    BEQ +14 ; main.c:381      BEQ L_62
.org 0x1C8F
    LDI16 RP0,0x0002 ; main.c:383      LDI16 RP0,0x0002
.org 0x1C93
    LDI R1,0x00 ; main.c:384      LDI R1,0
.org 0x1C96
    ST [0x8010],R0 ; main.c:385      ST [c_66785F70656E64696E67+0],R0
.org 0x1C9A
    JMP 0x1D13 ; main.c:386      JMP L_63
.org 0x1C9D
    LD16 RP0,[0x81A7] ; main.c:388      LD16 RP0,[c_6675656C]
.org 0x1CA1
    LDXI16 RP1,[RP3+13] ; main.c:389      LDXI16 RP1,[RP3+13]
.org 0x1CA4
    CMP16 RP0,RP1 ; main.c:390      CMP16 RP0,RP1
.org 0x1CA6
    BLS +13 ; main.c:391      BLS L_64
.org 0x1CA8
    LDI16 RP0,0x000C ; main.c:393      LDI16 RP0,0x000C
.org 0x1CAC
    LDI R1,0x00 ; main.c:394      LDI R1,0
.org 0x1CAF
    ST [0x8010],R0 ; main.c:395      ST [c_66785F70656E64696E67+0],R0
.org 0x1CB3
    JR +94 ; main.c:396      JR L_65
.org 0x1CB5
    LD16 RP0,[0x81A5] ; main.c:398      LD16 RP0,[c_636F696E73]
.org 0x1CB9
    LDXI16 RP1,[RP3+11] ; main.c:399      LDXI16 RP1,[RP3+11]
.org 0x1CBC
    CMP16 RP0,RP1 ; main.c:400      CMP16 RP0,RP1
.org 0x1CBE
    BLS +13 ; main.c:401      BLS L_66
.org 0x1CC0
    LDI16 RP0,0x000F ; main.c:403      LDI16 RP0,0x000F
.org 0x1CC4
    LDI R1,0x00 ; main.c:404      LDI R1,0
.org 0x1CC7
    ST [0x8010],R0 ; main.c:405      ST [c_66785F70656E64696E67+0],R0
.org 0x1CCB
    JR +70 ; main.c:406      JR L_67
.org 0x1CCD
    LDXI16 RP0,[RP3+15] ; main.c:408      LDXI16 RP0,[RP3+15]
.org 0x1CD0
    LDI16 RP1,0x0023 ; main.c:409      LDI16 RP1,0x0023
.org 0x1CD4
    CMP16 RP0,RP1 ; main.c:410      CMP16 RP0,RP1
.org 0x1CD6
    BLE +40 ; main.c:411      BLE L_70
.org 0x1CD8
    LD16 RP0,[0x819F] ; main.c:413      LD16 RP0,[c_72656172]
.org 0x1CDC
    OR R0,R1 ; main.c:414      OR R0,R1
.org 0x1CDE
    BNE +16 ; main.c:415      BNE L_72
.org 0x1CE0
    LD16 RP0,[0x81A1] ; main.c:417      LD16 RP0,[c_66726F6E74]
.org 0x1CE4
    OR R0,R1 ; main.c:418      OR R0,R1
.org 0x1CE6
    LDI16 RP0,0x0000 ; main.c:419      LDI16 RP0,0
.org 0x1CEA
    BEQ +2 ; main.c:420      BEQ +2
.org 0x1CEC
    INC16 RP0 ; main.c:421      INC16 RP0
.org 0x1CEE
    JR +4 ; main.c:422      JR L_73
.org 0x1CF0
    LDI16 RP0,0x0001 ; main.c:424      LDI16 RP0,1
.org 0x1CF4
    OR R0,R1 ; main.c:426      OR R0,R1
.org 0x1CF6
    LDI16 RP0,0x0000 ; main.c:427      LDI16 RP0,0
.org 0x1CFA
    BEQ +2 ; main.c:428      BEQ +2
.org 0x1CFC
    INC16 RP0 ; main.c:429      INC16 RP0
.org 0x1CFE
    JR +4 ; main.c:430      JR L_71
.org 0x1D00
    LDI16 RP0,0x0000 ; main.c:432      LDI16 RP0,0
.org 0x1D04
    OR R0,R1 ; main.c:434      OR R0,R1
.org 0x1D06
    BEQ +11 ; main.c:435      BEQ L_68
.org 0x1D08
    LDI16 RP0,0x0003 ; main.c:437      LDI16 RP0,0x0003
.org 0x1D0C
    LDI R1,0x00 ; main.c:438      LDI R1,0
.org 0x1D0F
    ST [0x8010],R0 ; main.c:439      ST [c_66785F70656E64696E67+0],R0
.org 0x1D13
    LDXI16 RP0,[RP3+0] ; main.c:447      LDXI16 RP0,[RP3+0]
.org 0x1D16
    PUSH16 RP0 ; main.c:448      PUSH16 RP0
.org 0x1D18
    CALL 0x108E ; main.c:449      CALL c_617564696F5F757064617465
.org 0x1D1B
    ADJSP +2 ; main.c:450      ADJSP +2
.org 0x1D1D
    LDI16 RP0,0x0000 ; main.c:451      LDI16 RP0,0x0000
.org 0x1D21
    LDI R1,0x00 ; main.c:452      LDI R1,0
.org 0x1D24
    STXI [RP3+10],R0 ; main.c:453      STXI [RP3+10],R0
.org 0x1D27
    CALL 0x2276 ; main.c:454      CALL c_72656E646572
.org 0x1D2A
    JMP 0x1A19 ; main.c:457      JMP L_12
.org 0x1D2D
    CALL 0x22F8 ; main.c:460      CALL c_617564696F5F73687574646F776E
.org 0x1D30
    CALL 0x0F91 ; main.c:461      CALL c_61686E385F746578745F7265736574
.org 0x1D33
    LDI16 RP0,0x0000 ; main.c:462      LDI16 RP0,0x0000
.org 0x1D37
    JR +4 ; main.c:463      JR L_1
.org 0x1D39
    LDI16 RP0,0x0000 ; main.c:465      LDI16 RP0,0
.org 0x1D3D
    LDI16 RP1,0x0011 ; main.c:467      LDI16 RP1,17
.org 0x1D41
    ADD16 RP3,RP1 ; main.c:468      ADD16 RP3,RP1
.org 0x1D43
    RET ; main.c:469      RET
.org 0x1D44
    HALT ; main.c:471      HALT
.org 0x1D45
    JR -3 ; main.c:472      JR __frame_fault
.org 0x1D47
    LDI16 RP0,0x81B6 ; terrain.c:10      LDI16 RP0,c_68696C6C73
.org 0x1D4B
    LDI16 RP1,0x1E4C ; terrain.c:11      LDI16 RP1,init_0
.org 0x1D4F
    LDI16 RP2,0x0040 ; terrain.c:12      LDI16 RP2,64
.org 0x1D53
    PUSH16 RP3 ; terrain.c:13      PUSH16 RP3
.org 0x1D55
    LDX R6,[RP1] ; terrain.c:15      LDX R6,[RP1]
.org 0x1D57
    STX [RP0],R6 ; terrain.c:16      STX [RP0],R6
.org 0x1D59
    INC16 RP0 ; terrain.c:17      INC16 RP0
.org 0x1D5B
    INC16 RP1 ; terrain.c:18      INC16 RP1
.org 0x1D5D
    DEC16 RP2 ; terrain.c:19      DEC16 RP2
.org 0x1D5F
    BNE -12 ; terrain.c:20      BNE L_1
.org 0x1D61
    POP16 RP3 ; terrain.c:21      POP16 RP3
.org 0x1D63
    RET ; terrain.c:22      RET
.org 0x1D64
    LDI16 RP1,0x0008 ; terrain.c:26      LDI16 RP1,8
.org 0x1D68
    SUB16 RP3,RP1 ; terrain.c:27      SUB16 RP3,RP1
.org 0x1D6A
    LDI16 RP1,0xA000 ; terrain.c:28      LDI16 RP1,0xA000
.org 0x1D6E
    CMP16 RP3,RP1 ; terrain.c:29      CMP16 RP3,RP1
.org 0x1D70
    BHS +3 ; terrain.c:30      BHS +3
.org 0x1D72
    JMP 0x1E30 ; terrain.c:31      JMP __frame_fault
.org 0x1D75
    LDS16 RP0,[SP+2] ; terrain.c:32      LDS16 RP0,[SP+2]
.org 0x1D78
    STXI16 [RP3+0],RP0 ; terrain.c:33      STXI16 [RP3+0],RP0
.org 0x1D7B
    LDXI16 RP0,[RP3+0] ; terrain.c:40      LDXI16 RP0,[RP3+0]
.org 0x1D7E
    LDI16 RP1,0x0000 ; terrain.c:41      LDI16 RP1,0x0000
.org 0x1D82
    CMP16 RP0,RP1 ; terrain.c:42      CMP16 RP0,RP1
.org 0x1D84
    BGE +7 ; terrain.c:43      BGE L_9
.org 0x1D86
    LDI16 RP0,0x0000 ; terrain.c:45      LDI16 RP0,0x0000
.org 0x1D8A
    STXI16 [RP3+0],RP0 ; terrain.c:46      STXI16 [RP3+0],RP0
.org 0x1D8D
    LDXI16 RP0,[RP3+0] ; terrain.c:48      LDXI16 RP0,[RP3+0]
.org 0x1D90
    LDI R2,0x04 ; terrain.c:49      LDI R2,4
.org 0x1D93
    SAR R1 ; terrain.c:51      SAR R1
.org 0x1D95
    RCR R0 ; terrain.c:52      RCR R0
.org 0x1D97
    DEC R2 ; terrain.c:53      DEC R2
.org 0x1D99
    BNE -8 ; terrain.c:54      BNE L_11
.org 0x1D9B
    ANDI R0,0x3F ; terrain.c:55      ANDI R0,63
.org 0x1D9E
    LDI R1,0x00 ; terrain.c:56      LDI R1,0
.org 0x1DA1
    LDI R1,0x00 ; terrain.c:57      LDI R1,0
.org 0x1DA4
    STXI [RP3+6],R0 ; terrain.c:58      STXI [RP3+6],R0
.org 0x1DA7
    LDXI16 RP0,[RP3+0] ; terrain.c:59      LDXI16 RP0,[RP3+0]
.org 0x1DAA
    ANDI R0,0x0F ; terrain.c:60      ANDI R0,15
.org 0x1DAD
    LDI R1,0x00 ; terrain.c:61      LDI R1,0
.org 0x1DB0
    LDI R1,0x00 ; terrain.c:62      LDI R1,0
.org 0x1DB3
    STXI [RP3+7],R0 ; terrain.c:63      STXI [RP3+7],R0
.org 0x1DB6
    LDI16 RP0,0x81B6 ; terrain.c:64      LDI16 RP0,c_68696C6C73
.org 0x1DBA
    LDXI R2,[RP3+6] ; terrain.c:65      LDXI R2,[RP3+6]
.org 0x1DBD
    LDI R3,0x00 ; terrain.c:66      LDI R3,0
.org 0x1DC0
    ADD16 RP0,RP1 ; terrain.c:67      ADD16 RP0,RP1
.org 0x1DC2
    LDX R0,[RP0] ; terrain.c:68      LDX R0,[RP0]
.org 0x1DC4
    LDI R1,0x00 ; terrain.c:69      LDI R1,0
.org 0x1DC7
    STXI16 [RP3+2],RP0 ; terrain.c:70      STXI16 [RP3+2],RP0
.org 0x1DCA
    LDI16 RP0,0x81B6 ; terrain.c:71      LDI16 RP0,c_68696C6C73
.org 0x1DCE
    PUSH16 RP0 ; terrain.c:72      PUSH16 RP0
.org 0x1DD0
    LDXI R0,[RP3+6] ; terrain.c:73      LDXI R0,[RP3+6]
.org 0x1DD3
    LDI R1,0x00 ; terrain.c:74      LDI R1,0
.org 0x1DD6
    INC16 RP0 ; terrain.c:75      INC16 RP0
.org 0x1DD8
    ANDI R0,0x3F ; terrain.c:76      ANDI R0,63
.org 0x1DDB
    LDI R1,0x00 ; terrain.c:77      LDI R1,0
.org 0x1DDE
    MOV16 RP1,RP0 ; terrain.c:78      MOV16 RP1,RP0
.org 0x1DE0
    POP16 RP0 ; terrain.c:79      POP16 RP0
.org 0x1DE2
    ADD16 RP0,RP1 ; terrain.c:80      ADD16 RP0,RP1
.org 0x1DE4
    LDX R0,[RP0] ; terrain.c:81      LDX R0,[RP0]
.org 0x1DE6
    LDI R1,0x00 ; terrain.c:82      LDI R1,0
.org 0x1DE9
    STXI16 [RP3+4],RP0 ; terrain.c:83      STXI16 [RP3+4],RP0
.org 0x1DEC
    LDI16 RP0,0x00D3 ; terrain.c:84      LDI16 RP0,0x00D3
.org 0x1DF0
    LDXI16 RP1,[RP3+2] ; terrain.c:85      LDXI16 RP1,[RP3+2]
.org 0x1DF3
    SUB16 RP0,RP1 ; terrain.c:86      SUB16 RP0,RP1
.org 0x1DF5
    PUSH16 RP0 ; terrain.c:87      PUSH16 RP0
.org 0x1DF7
    LDXI16 RP0,[RP3+4] ; terrain.c:88      LDXI16 RP0,[RP3+4]
.org 0x1DFA
    LDXI16 RP1,[RP3+2] ; terrain.c:89      LDXI16 RP1,[RP3+2]
.org 0x1DFD
    SUB16 RP0,RP1 ; terrain.c:90      SUB16 RP0,RP1
.org 0x1DFF
    LDXI R2,[RP3+7] ; terrain.c:91      LDXI R2,[RP3+7]
.org 0x1E02
    LDI R3,0x00 ; terrain.c:92      LDI R3,0
.org 0x1E05
    CALL 0x1E33 ; terrain.c:93      CALL __mul
.org 0x1E08
    TEST R1,R1 ; terrain.c:94      TEST R1,R1
.org 0x1E0A
    BPL +6 ; terrain.c:95      BPL L_12
.org 0x1E0C
    LDI16 RP1,0x000F ; terrain.c:96      LDI16 RP1,15
.org 0x1E10
    ADD16 RP0,RP1 ; terrain.c:97      ADD16 RP0,RP1
.org 0x1E12
    LDI R2,0x04 ; terrain.c:99      LDI R2,4
.org 0x1E15
    SAR R1 ; terrain.c:101      SAR R1
.org 0x1E17
    RCR R0 ; terrain.c:102      RCR R0
.org 0x1E19
    DEC R2 ; terrain.c:103      DEC R2
.org 0x1E1B
    BNE -8 ; terrain.c:104      BNE L_13
.org 0x1E1D
    MOV16 RP1,RP0 ; terrain.c:105      MOV16 RP1,RP0
.org 0x1E1F
    POP16 RP0 ; terrain.c:106      POP16 RP0
.org 0x1E21
    SUB16 RP0,RP1 ; terrain.c:107      SUB16 RP0,RP1
.org 0x1E23
    JR +4 ; terrain.c:108      JR L_2
.org 0x1E25
    LDI16 RP0,0x0000 ; terrain.c:110      LDI16 RP0,0
.org 0x1E29
    LDI16 RP1,0x0008 ; terrain.c:112      LDI16 RP1,8
.org 0x1E2D
    ADD16 RP3,RP1 ; terrain.c:113      ADD16 RP3,RP1
.org 0x1E2F
    RET ; terrain.c:114      RET
.org 0x1E30
    HALT ; terrain.c:116      HALT
.org 0x1E31
    JR -3 ; terrain.c:117      JR __frame_fault
.org 0x1E33
    LDI16 RP2,0x0000 ; terrain.c:120      LDI16 RP2,0
.org 0x1E37
    SHR R3 ; terrain.c:122      SHR R3
.org 0x1E39
    RCR R2 ; terrain.c:123      RCR R2
.org 0x1E3B
    BCC +2 ; terrain.c:124      BCC __mul_next
.org 0x1E3D
    ADD16 RP2,RP0 ; terrain.c:125      ADD16 RP2,RP0
.org 0x1E3F
    ADD16 RP0,RP0 ; terrain.c:127      ADD16 RP0,RP0
.org 0x1E41
    TEST R3,R3 ; terrain.c:128      TEST R3,R3
.org 0x1E43
    BNE -14 ; terrain.c:129      BNE __mul_loop
.org 0x1E45
    TEST R2,R2 ; terrain.c:130      TEST R2,R2
.org 0x1E47
    BNE -18 ; terrain.c:131      BNE __mul_loop
.org 0x1E49
    MOV16 RP0,RP2 ; terrain.c:132      MOV16 RP0,RP2
.org 0x1E4B
    RET ; terrain.c:133      RET
.org 0x1E4C
    .byte 0x00,0x00,0x01,0x02,0x04,0x07,0x0A,0x0E,0x12,0x16,0x1A,0x1D,0x1F,0x20,0x1F,0x1D
.org 0x1E5C
    .byte 0x1A,0x16,0x12,0x0E,0x0A,0x07,0x04,0x02,0x01,0x00,0x00,0x02,0x05,0x09,0x0E,0x14
.org 0x1E6C
    .byte 0x1A,0x20,0x26,0x2B,0x2F,0x32,0x33,0x32,0x2F,0x2B,0x26,0x20,0x1A,0x14,0x0E,0x09
.org 0x1E7C
    .byte 0x05,0x02,0x00,0x00,0x01,0x03,0x06,0x09,0x0C,0x0E,0x0F,0x0E,0x0C,0x09,0x06,0x03
.org 0x1E8C
    RET ; video.c:12      RET
.org 0x1E8D
    LDI16 RP1,0x0008 ; video.c:16      LDI16 RP1,8
.org 0x1E91
    SUB16 RP3,RP1 ; video.c:17      SUB16 RP3,RP1
.org 0x1E93
    LDI16 RP1,0xA000 ; video.c:18      LDI16 RP1,0xA000
.org 0x1E97
    CMP16 RP3,RP1 ; video.c:19      CMP16 RP3,RP1
.org 0x1E99
    BHS +3 ; video.c:20      BHS +3
.org 0x1E9B
    JMP 0x2255 ; video.c:21      JMP __frame_fault
.org 0x1E9E
    LDS16 RP0,[SP+6] ; video.c:22      LDS16 RP0,[SP+6]
.org 0x1EA1
    STXI [RP3+0],R0 ; video.c:23      STXI [RP3+0],R0
.org 0x1EA4
    LDS16 RP0,[SP+4] ; video.c:24      LDS16 RP0,[SP+4]
.org 0x1EA7
    STXI [RP3+1],R0 ; video.c:25      STXI [RP3+1],R0
.org 0x1EAA
    LDS16 RP0,[SP+2] ; video.c:26      LDS16 RP0,[SP+2]
.org 0x1EAD
    STXI [RP3+2],R0 ; video.c:27      STXI [RP3+2],R0
.org 0x1EB0
    LDI16 RP0,0xD600 ; video.c:30      LDI16 RP0,0xD600
.org 0x1EB4
    PUSH16 RP0 ; video.c:31      PUSH16 RP0
.org 0x1EB6
    LDXI R0,[RP3+1] ; video.c:32      LDXI R0,[RP3+1]
.org 0x1EB9
    LDI R1,0x00 ; video.c:33      LDI R1,0
.org 0x1EBC
    LDI R2,0x07 ; video.c:34      LDI R2,7
.org 0x1EBF
    SHL R0 ; video.c:36      SHL R0
.org 0x1EC1
    RCL R1 ; video.c:37      RCL R1
.org 0x1EC3
    DEC R2 ; video.c:38      DEC R2
.org 0x1EC5
    BNE -8 ; video.c:39      BNE L_4
.org 0x1EC7
    MOV16 RP1,RP0 ; video.c:40      MOV16 RP1,RP0
.org 0x1EC9
    POP16 RP0 ; video.c:41      POP16 RP0
.org 0x1ECB
    ADD16 RP0,RP1 ; video.c:42      ADD16 RP0,RP1
.org 0x1ECD
    PUSH16 RP0 ; video.c:43      PUSH16 RP0
.org 0x1ECF
    LDXI R0,[RP3+0] ; video.c:44      LDXI R0,[RP3+0]
.org 0x1ED2
    LDI R1,0x00 ; video.c:45      LDI R1,0
.org 0x1ED5
    SHL R0 ; video.c:46      SHL R0
.org 0x1ED7
    RCL R1 ; video.c:47      RCL R1
.org 0x1ED9
    MOV16 RP1,RP0 ; video.c:48      MOV16 RP1,RP0
.org 0x1EDB
    POP16 RP0 ; video.c:49      POP16 RP0
.org 0x1EDD
    ADD16 RP0,RP1 ; video.c:50      ADD16 RP0,RP1
.org 0x1EDF
    PUSH16 RP0 ; video.c:51      PUSH16 RP0
.org 0x1EE1
    CALL 0x20F3 ; video.c:52      CALL c_61646472657373
.org 0x1EE4
    ADJSP +2 ; video.c:53      ADJSP +2
.org 0x1EE6
    LDXI R0,[RP3+2] ; video.c:54      LDXI R0,[RP3+2]
.org 0x1EE9
    LDI R1,0x00 ; video.c:55      LDI R1,0
.org 0x1EEC
    LDI R1,0x00 ; video.c:56      LDI R1,0
.org 0x1EEF
    PUSH16 RP0 ; video.c:57      PUSH16 RP0
.org 0x1EF1
    CALL 0x2140 ; video.c:58      CALL c_74696C65
.org 0x1EF4
    ADJSP +2 ; video.c:59      ADJSP +2
.org 0x1EF6
    LDI16 RP0,0x0000 ; video.c:61      LDI16 RP0,0
.org 0x1EFA
    LDI16 RP1,0x0008 ; video.c:63      LDI16 RP1,8
.org 0x1EFE
    ADD16 RP3,RP1 ; video.c:64      ADD16 RP3,RP1
.org 0x1F00
    RET ; video.c:65      RET
.org 0x1F01
    LDI16 RP1,0x0008 ; video.c:69      LDI16 RP1,8
.org 0x1F05
    SUB16 RP3,RP1 ; video.c:70      SUB16 RP3,RP1
.org 0x1F07
    LDI16 RP1,0xA000 ; video.c:71      LDI16 RP1,0xA000
.org 0x1F0B
    CMP16 RP3,RP1 ; video.c:72      CMP16 RP3,RP1
.org 0x1F0D
    BHS +3 ; video.c:73      BHS +3
.org 0x1F0F
    JMP 0x2255 ; video.c:74      JMP __frame_fault
.org 0x1F12
    LDS16 RP0,[SP+12] ; video.c:75      LDS16 RP0,[SP+12]
.org 0x1F15
    STXI [RP3+0],R0 ; video.c:76      STXI [RP3+0],R0
.org 0x1F18
    LDS16 RP0,[SP+10] ; video.c:77      LDS16 RP0,[SP+10]
.org 0x1F1B
    STXI16 [RP3+1],RP0 ; video.c:78      STXI16 [RP3+1],RP0
.org 0x1F1E
    LDS16 RP0,[SP+8] ; video.c:79      LDS16 RP0,[SP+8]
.org 0x1F21
    STXI16 [RP3+3],RP0 ; video.c:80      STXI16 [RP3+3],RP0
.org 0x1F24
    LDS16 RP0,[SP+6] ; video.c:81      LDS16 RP0,[SP+6]
.org 0x1F27
    STXI [RP3+5],R0 ; video.c:82      STXI [RP3+5],R0
.org 0x1F2A
    LDS16 RP0,[SP+4] ; video.c:83      LDS16 RP0,[SP+4]
.org 0x1F2D
    STXI [RP3+6],R0 ; video.c:84      STXI [RP3+6],R0
.org 0x1F30
    LDS16 RP0,[SP+2] ; video.c:85      LDS16 RP0,[SP+2]
.org 0x1F33
    STXI [RP3+7],R0 ; video.c:86      STXI [RP3+7],R0
.org 0x1F36
    LDI16 RP0,0xF600 ; video.c:89      LDI16 RP0,0xF600
.org 0x1F3A
    PUSH16 RP0 ; video.c:90      PUSH16 RP0
.org 0x1F3C
    LDXI R0,[RP3+0] ; video.c:91      LDXI R0,[RP3+0]
.org 0x1F3F
    LDI R1,0x00 ; video.c:92      LDI R1,0
.org 0x1F42
    SHL R0 ; video.c:93      SHL R0
.org 0x1F44
    RCL R1 ; video.c:94      RCL R1
.org 0x1F46
    SHL R0 ; video.c:95      SHL R0
.org 0x1F48
    RCL R1 ; video.c:96      RCL R1
.org 0x1F4A
    SHL R0 ; video.c:97      SHL R0
.org 0x1F4C
    RCL R1 ; video.c:98      RCL R1
.org 0x1F4E
    MOV16 RP1,RP0 ; video.c:99      MOV16 RP1,RP0
.org 0x1F50
    POP16 RP0 ; video.c:100      POP16 RP0
.org 0x1F52
    ADD16 RP0,RP1 ; video.c:101      ADD16 RP0,RP1
.org 0x1F54
    PUSH16 RP0 ; video.c:102      PUSH16 RP0
.org 0x1F56
    CALL 0x20F3 ; video.c:103      CALL c_61646472657373
.org 0x1F59
    ADJSP +2 ; video.c:104      ADJSP +2
.org 0x1F5B
    LDI16 RP0,0xF106 ; video.c:106      LDI16 RP0,0xF106
.org 0x1F5F
    PUSH16 RP0 ; video.c:107      PUSH16 RP0
.org 0x1F61
    LDXI16 RP0,[RP3+1] ; video.c:108      LDXI16 RP0,[RP3+1]
.org 0x1F64
    LDI R1,0x00 ; video.c:109      LDI R1,0
.org 0x1F67
    LDI R1,0x00 ; video.c:110      LDI R1,0
.org 0x1F6A
    POP16 RP1 ; video.c:111      POP16 RP1
.org 0x1F6C
    STX [RP1],R0 ; video.c:112      STX [RP1],R0
.org 0x1F6E
    LDI16 RP0,0xF106 ; video.c:113      LDI16 RP0,0xF106
.org 0x1F72
    PUSH16 RP0 ; video.c:114      PUSH16 RP0
.org 0x1F74
    LDXI16 RP0,[RP3+1] ; video.c:115      LDXI16 RP0,[RP3+1]
.org 0x1F77
    MOV R0,R1 ; video.c:116      MOV R0,R1
.org 0x1F79
    LDI R1,0x00 ; video.c:117      LDI R1,0
.org 0x1F7C
    LDI R1,0x00 ; video.c:118      LDI R1,0
.org 0x1F7F
    LDI R1,0x00 ; video.c:119      LDI R1,0
.org 0x1F82
    POP16 RP1 ; video.c:120      POP16 RP1
.org 0x1F84
    STX [RP1],R0 ; video.c:121      STX [RP1],R0
.org 0x1F86
    LDI16 RP0,0xF106 ; video.c:123      LDI16 RP0,0xF106
.org 0x1F8A
    PUSH16 RP0 ; video.c:124      PUSH16 RP0
.org 0x1F8C
    LDXI16 RP0,[RP3+3] ; video.c:125      LDXI16 RP0,[RP3+3]
.org 0x1F8F
    LDI R1,0x00 ; video.c:126      LDI R1,0
.org 0x1F92
    LDI R1,0x00 ; video.c:127      LDI R1,0
.org 0x1F95
    POP16 RP1 ; video.c:128      POP16 RP1
.org 0x1F97
    STX [RP1],R0 ; video.c:129      STX [RP1],R0
.org 0x1F99
    LDI16 RP0,0xF106 ; video.c:130      LDI16 RP0,0xF106
.org 0x1F9D
    PUSH16 RP0 ; video.c:131      PUSH16 RP0
.org 0x1F9F
    LDXI16 RP0,[RP3+3] ; video.c:132      LDXI16 RP0,[RP3+3]
.org 0x1FA2
    MOV R0,R1 ; video.c:133      MOV R0,R1
.org 0x1FA4
    LDI R1,0x00 ; video.c:134      LDI R1,0
.org 0x1FA7
    LDI R1,0x00 ; video.c:135      LDI R1,0
.org 0x1FAA
    LDI R1,0x00 ; video.c:136      LDI R1,0
.org 0x1FAD
    POP16 RP1 ; video.c:137      POP16 RP1
.org 0x1FAF
    STX [RP1],R0 ; video.c:138      STX [RP1],R0
.org 0x1FB1
    LDI16 RP0,0xF106 ; video.c:140      LDI16 RP0,0xF106
.org 0x1FB5
    PUSH16 RP0 ; video.c:141      PUSH16 RP0
.org 0x1FB7
    LDXI R0,[RP3+5] ; video.c:142      LDXI R0,[RP3+5]
.org 0x1FBA
    LDI R1,0x00 ; video.c:143      LDI R1,0
.org 0x1FBD
    LDI R1,0x00 ; video.c:144      LDI R1,0
.org 0x1FC0
    POP16 RP1 ; video.c:145      POP16 RP1
.org 0x1FC2
    STX [RP1],R0 ; video.c:146      STX [RP1],R0
.org 0x1FC4
    LDI16 RP0,0xF106 ; video.c:147      LDI16 RP0,0xF106
.org 0x1FC8
    PUSH16 RP0 ; video.c:148      PUSH16 RP0
.org 0x1FCA
    LDXI R0,[RP3+7] ; video.c:149      LDXI R0,[RP3+7]
.org 0x1FCD
    LDI R1,0x00 ; video.c:150      LDI R1,0
.org 0x1FD0
    LDI R1,0x00 ; video.c:151      LDI R1,0
.org 0x1FD3
    POP16 RP1 ; video.c:152      POP16 RP1
.org 0x1FD5
    STX [RP1],R0 ; video.c:153      STX [RP1],R0
.org 0x1FD7
    LDI16 RP0,0xF106 ; video.c:154      LDI16 RP0,0xF106
.org 0x1FDB
    PUSH16 RP0 ; video.c:155      PUSH16 RP0
.org 0x1FDD
    LDXI R0,[RP3+6] ; video.c:156      LDXI R0,[RP3+6]
.org 0x1FE0
    LDI R1,0x00 ; video.c:157      LDI R1,0
.org 0x1FE3
    LDI R1,0x00 ; video.c:158      LDI R1,0
.org 0x1FE6
    POP16 RP1 ; video.c:159      POP16 RP1
.org 0x1FE8
    STX [RP1],R0 ; video.c:160      STX [RP1],R0
.org 0x1FEA
    LDI16 RP0,0xF106 ; video.c:161      LDI16 RP0,0xF106
.org 0x1FEE
    PUSH16 RP0 ; video.c:162      PUSH16 RP0
.org 0x1FF0
    LDI16 RP0,0x0000 ; video.c:163      LDI16 RP0,0x0000
.org 0x1FF4
    LDI R1,0x00 ; video.c:164      LDI R1,0
.org 0x1FF7
    POP16 RP1 ; video.c:165      POP16 RP1
.org 0x1FF9
    STX [RP1],R0 ; video.c:166      STX [RP1],R0
.org 0x1FFB
    LDI16 RP0,0x0000 ; video.c:168      LDI16 RP0,0
.org 0x1FFF
    LDI16 RP1,0x0008 ; video.c:170      LDI16 RP1,8
.org 0x2003
    ADD16 RP3,RP1 ; video.c:171      ADD16 RP3,RP1
.org 0x2005
    RET ; video.c:172      RET
.org 0x2006
    LDI16 RP1,0x0008 ; video.c:176      LDI16 RP1,8
.org 0x200A
    SUB16 RP3,RP1 ; video.c:177      SUB16 RP3,RP1
.org 0x200C
    LDI16 RP1,0xA000 ; video.c:178      LDI16 RP1,0xA000
.org 0x2010
    CMP16 RP3,RP1 ; video.c:179      CMP16 RP3,RP1
.org 0x2012
    BHS +3 ; video.c:180      BHS +3
.org 0x2014
    JMP 0x2255 ; video.c:181      JMP __frame_fault
.org 0x2017
    LDI16 RP0,0xF600 ; video.c:185      LDI16 RP0,0xF600
.org 0x201B
    PUSH16 RP0 ; video.c:186      PUSH16 RP0
.org 0x201D
    CALL 0x20F3 ; video.c:187      CALL c_61646472657373
.org 0x2020
    ADJSP +2 ; video.c:188      ADJSP +2
.org 0x2022
    LDI16 RP0,0x0000 ; video.c:190      LDI16 RP0,0x0000
.org 0x2026
    STXI16 [RP3+0],RP0 ; video.c:191      STXI16 [RP3+0],RP0
.org 0x2029
    LDXI16 RP0,[RP3+0] ; video.c:193      LDXI16 RP0,[RP3+0]
.org 0x202C
    LDI16 RP1,0x0200 ; video.c:194      LDI16 RP1,0x0200
.org 0x2030
    CMP16 RP0,RP1 ; video.c:195      CMP16 RP0,RP1
.org 0x2032
    BHS +27 ; video.c:196      BHS L_15
.org 0x2034
    LDI16 RP0,0xF106 ; video.c:198      LDI16 RP0,0xF106
.org 0x2038
    PUSH16 RP0 ; video.c:199      PUSH16 RP0
.org 0x203A
    LDI16 RP0,0x0000 ; video.c:200      LDI16 RP0,0x0000
.org 0x203E
    LDI R1,0x00 ; video.c:201      LDI R1,0
.org 0x2041
    POP16 RP1 ; video.c:202      POP16 RP1
.org 0x2043
    STX [RP1],R0 ; video.c:203      STX [RP1],R0
.org 0x2045
    LDXI16 RP0,[RP3+0] ; video.c:205      LDXI16 RP0,[RP3+0]
.org 0x2048
    INC16 RP0 ; video.c:206      INC16 RP0
.org 0x204A
    STXI16 [RP3+0],RP0 ; video.c:207      STXI16 [RP3+0],RP0
.org 0x204D
    JR -38 ; video.c:208      JR L_13
.org 0x204F
    LDI16 RP0,0x0000 ; video.c:212      LDI16 RP0,0
.org 0x2053
    LDI16 RP1,0x0008 ; video.c:214      LDI16 RP1,8
.org 0x2057
    ADD16 RP3,RP1 ; video.c:215      ADD16 RP3,RP1
.org 0x2059
    RET ; video.c:216      RET
.org 0x205A
    LDI16 RP1,0x0008 ; video.c:220      LDI16 RP1,8
.org 0x205E
    SUB16 RP3,RP1 ; video.c:221      SUB16 RP3,RP1
.org 0x2060
    LDI16 RP1,0xA000 ; video.c:222      LDI16 RP1,0xA000
.org 0x2064
    CMP16 RP3,RP1 ; video.c:223      CMP16 RP3,RP1
.org 0x2066
    BHS +3 ; video.c:224      BHS +3
.org 0x2068
    JMP 0x2255 ; video.c:225      JMP __frame_fault
.org 0x206B
    LDS16 RP0,[SP+6] ; video.c:226      LDS16 RP0,[SP+6]
.org 0x206E
    STXI [RP3+0],R0 ; video.c:227      STXI [RP3+0],R0
.org 0x2071
    LDS16 RP0,[SP+4] ; video.c:228      LDS16 RP0,[SP+4]
.org 0x2074
    STXI [RP3+1],R0 ; video.c:229      STXI [RP3+1],R0
.org 0x2077
    LDS16 RP0,[SP+2] ; video.c:230      LDS16 RP0,[SP+2]
.org 0x207A
    STXI16 [RP3+2],RP0 ; video.c:231      STXI16 [RP3+2],RP0
.org 0x207D
    LDI16 RP0,0xD600 ; video.c:234      LDI16 RP0,0xD600
.org 0x2081
    PUSH16 RP0 ; video.c:235      PUSH16 RP0
.org 0x2083
    LDXI R0,[RP3+1] ; video.c:236      LDXI R0,[RP3+1]
.org 0x2086
    LDI R1,0x00 ; video.c:237      LDI R1,0
.org 0x2089
    LDI R2,0x07 ; video.c:238      LDI R2,7
.org 0x208C
    SHL R0 ; video.c:240      SHL R0
.org 0x208E
    RCL R1 ; video.c:241      RCL R1
.org 0x2090
    DEC R2 ; video.c:242      DEC R2
.org 0x2092
    BNE -8 ; video.c:243      BNE L_19
.org 0x2094
    MOV16 RP1,RP0 ; video.c:244      MOV16 RP1,RP0
.org 0x2096
    POP16 RP0 ; video.c:245      POP16 RP0
.org 0x2098
    ADD16 RP0,RP1 ; video.c:246      ADD16 RP0,RP1
.org 0x209A
    PUSH16 RP0 ; video.c:247      PUSH16 RP0
.org 0x209C
    LDXI R0,[RP3+0] ; video.c:248      LDXI R0,[RP3+0]
.org 0x209F
    LDI R1,0x00 ; video.c:249      LDI R1,0
.org 0x20A2
    SHL R0 ; video.c:250      SHL R0
.org 0x20A4
    RCL R1 ; video.c:251      RCL R1
.org 0x20A6
    MOV16 RP1,RP0 ; video.c:252      MOV16 RP1,RP0
.org 0x20A8
    POP16 RP0 ; video.c:253      POP16 RP0
.org 0x20AA
    ADD16 RP0,RP1 ; video.c:254      ADD16 RP0,RP1
.org 0x20AC
    PUSH16 RP0 ; video.c:255      PUSH16 RP0
.org 0x20AE
    CALL 0x20F3 ; video.c:256      CALL c_61646472657373
.org 0x20B1
    ADJSP +2 ; video.c:257      ADJSP +2
.org 0x20B3
    LDXI16 RP0,[RP3+2] ; video.c:260      LDXI16 RP0,[RP3+2]
.org 0x20B6
    LDX R0,[RP0] ; video.c:261      LDX R0,[RP0]
.org 0x20B8
    LDI R1,0x00 ; video.c:262      LDI R1,0
.org 0x20BB
    OR R0,R1 ; video.c:263      OR R0,R1
.org 0x20BD
    BEQ +41 ; video.c:264      BEQ L_23
.org 0x20BF
    LDXI16 RP0,[RP3+2] ; video.c:266      LDXI16 RP0,[RP3+2]
.org 0x20C2
    LDX R0,[RP0] ; video.c:267      LDX R0,[RP0]
.org 0x20C4
    LDI R1,0x00 ; video.c:268      LDI R1,0
.org 0x20C7
    LDI R1,0x00 ; video.c:269      LDI R1,0
.org 0x20CA
    LDI R1,0x00 ; video.c:270      LDI R1,0
.org 0x20CD
    PUSH16 RP0 ; video.c:271      PUSH16 RP0
.org 0x20CF
    CALL 0x2186 ; video.c:272      CALL c_676C797068
.org 0x20D2
    ADJSP +2 ; video.c:273      ADJSP +2
.org 0x20D4
    LDI R1,0x00 ; video.c:274      LDI R1,0
.org 0x20D7
    PUSH16 RP0 ; video.c:275      PUSH16 RP0
.org 0x20D9
    CALL 0x2140 ; video.c:276      CALL c_74696C65
.org 0x20DC
    ADJSP +2 ; video.c:277      ADJSP +2
.org 0x20DE
    LDXI16 RP0,[RP3+2] ; video.c:278      LDXI16 RP0,[RP3+2]
.org 0x20E1
    INC16 RP0 ; video.c:279      INC16 RP0
.org 0x20E3
    STXI16 [RP3+2],RP0 ; video.c:280      STXI16 [RP3+2],RP0
.org 0x20E6
    JR -53 ; video.c:283      JR L_21
.org 0x20E8
    LDI16 RP0,0x0000 ; video.c:287      LDI16 RP0,0
.org 0x20EC
    LDI16 RP1,0x0008 ; video.c:289      LDI16 RP1,8
.org 0x20F0
    ADD16 RP3,RP1 ; video.c:290      ADD16 RP3,RP1
.org 0x20F2
    RET ; video.c:291      RET
.org 0x20F3
    LDI16 RP1,0x0008 ; video.c:295      LDI16 RP1,8
.org 0x20F7
    SUB16 RP3,RP1 ; video.c:296      SUB16 RP3,RP1
.org 0x20F9
    LDI16 RP1,0xA000 ; video.c:297      LDI16 RP1,0xA000
.org 0x20FD
    CMP16 RP3,RP1 ; video.c:298      CMP16 RP3,RP1
.org 0x20FF
    BHS +3 ; video.c:299      BHS +3
.org 0x2101
    JMP 0x2255 ; video.c:300      JMP __frame_fault
.org 0x2104
    LDS16 RP0,[SP+2] ; video.c:301      LDS16 RP0,[SP+2]
.org 0x2107
    STXI16 [RP3+0],RP0 ; video.c:302      STXI16 [RP3+0],RP0
.org 0x210A
    LDI16 RP0,0xF104 ; video.c:304      LDI16 RP0,0xF104
.org 0x210E
    PUSH16 RP0 ; video.c:305      PUSH16 RP0
.org 0x2110
    LDXI16 RP0,[RP3+0] ; video.c:306      LDXI16 RP0,[RP3+0]
.org 0x2113
    LDI R1,0x00 ; video.c:307      LDI R1,0
.org 0x2116
    LDI R1,0x00 ; video.c:308      LDI R1,0
.org 0x2119
    POP16 RP1 ; video.c:309      POP16 RP1
.org 0x211B
    STX [RP1],R0 ; video.c:310      STX [RP1],R0
.org 0x211D
    LDI16 RP0,0xF105 ; video.c:311      LDI16 RP0,0xF105
.org 0x2121
    PUSH16 RP0 ; video.c:312      PUSH16 RP0
.org 0x2123
    LDXI16 RP0,[RP3+0] ; video.c:313      LDXI16 RP0,[RP3+0]
.org 0x2126
    MOV R0,R1 ; video.c:314      MOV R0,R1
.org 0x2128
    LDI R1,0x00 ; video.c:315      LDI R1,0
.org 0x212B
    LDI R1,0x00 ; video.c:316      LDI R1,0
.org 0x212E
    LDI R1,0x00 ; video.c:317      LDI R1,0
.org 0x2131
    POP16 RP1 ; video.c:318      POP16 RP1
.org 0x2133
    STX [RP1],R0 ; video.c:319      STX [RP1],R0
.org 0x2135
    LDI16 RP0,0x0000 ; video.c:321      LDI16 RP0,0
.org 0x2139
    LDI16 RP1,0x0008 ; video.c:323      LDI16 RP1,8
.org 0x213D
    ADD16 RP3,RP1 ; video.c:324      ADD16 RP3,RP1
.org 0x213F
    RET ; video.c:325      RET
.org 0x2140
    LDI16 RP1,0x0008 ; video.c:329      LDI16 RP1,8
.org 0x2144
    SUB16 RP3,RP1 ; video.c:330      SUB16 RP3,RP1
.org 0x2146
    LDI16 RP1,0xA000 ; video.c:331      LDI16 RP1,0xA000
.org 0x214A
    CMP16 RP3,RP1 ; video.c:332      CMP16 RP3,RP1
.org 0x214C
    BHS +3 ; video.c:333      BHS +3
.org 0x214E
    JMP 0x2255 ; video.c:334      JMP __frame_fault
.org 0x2151
    LDS16 RP0,[SP+2] ; video.c:335      LDS16 RP0,[SP+2]
.org 0x2154
    STXI [RP3+0],R0 ; video.c:336      STXI [RP3+0],R0
.org 0x2157
    LDI16 RP0,0xF106 ; video.c:338      LDI16 RP0,0xF106
.org 0x215B
    PUSH16 RP0 ; video.c:339      PUSH16 RP0
.org 0x215D
    LDXI R0,[RP3+0] ; video.c:340      LDXI R0,[RP3+0]
.org 0x2160
    LDI R1,0x00 ; video.c:341      LDI R1,0
.org 0x2163
    LDI R1,0x00 ; video.c:342      LDI R1,0
.org 0x2166
    POP16 RP1 ; video.c:343      POP16 RP1
.org 0x2168
    STX [RP1],R0 ; video.c:344      STX [RP1],R0
.org 0x216A
    LDI16 RP0,0xF106 ; video.c:345      LDI16 RP0,0xF106
.org 0x216E
    PUSH16 RP0 ; video.c:346      PUSH16 RP0
.org 0x2170
    LDI16 RP0,0x0000 ; video.c:347      LDI16 RP0,0x0000
.org 0x2174
    LDI R1,0x00 ; video.c:348      LDI R1,0
.org 0x2177
    POP16 RP1 ; video.c:349      POP16 RP1
.org 0x2179
    STX [RP1],R0 ; video.c:350      STX [RP1],R0
.org 0x217B
    LDI16 RP0,0x0000 ; video.c:352      LDI16 RP0,0
.org 0x217F
    LDI16 RP1,0x0008 ; video.c:354      LDI16 RP1,8
.org 0x2183
    ADD16 RP3,RP1 ; video.c:355      ADD16 RP3,RP1
.org 0x2185
    RET ; video.c:356      RET
.org 0x2186
    LDI16 RP1,0x0008 ; video.c:360      LDI16 RP1,8
.org 0x218A
    SUB16 RP3,RP1 ; video.c:361      SUB16 RP3,RP1
.org 0x218C
    LDI16 RP1,0xA000 ; video.c:362      LDI16 RP1,0xA000
.org 0x2190
    CMP16 RP3,RP1 ; video.c:363      CMP16 RP3,RP1
.org 0x2192
    BHS +3 ; video.c:364      BHS +3
.org 0x2194
    JMP 0x2255 ; video.c:365      JMP __frame_fault
.org 0x2197
    LDS16 RP0,[SP+2] ; video.c:366      LDS16 RP0,[SP+2]
.org 0x219A
    STXI [RP3+0],R0 ; video.c:367      STXI [RP3+0],R0
.org 0x219D
    LDXI R0,[RP3+0] ; video.c:370      LDXI R0,[RP3+0]
.org 0x21A0
    LDI R1,0x00 ; video.c:371      LDI R1,0
.org 0x21A3
    LDI16 RP1,0x0041 ; video.c:372      LDI16 RP1,0x0041
.org 0x21A7
    CMP16 RP0,RP1 ; video.c:373      CMP16 RP0,RP1
.org 0x21A9
    BLT +34 ; video.c:374      BLT L_36
.org 0x21AB
    LDXI R0,[RP3+0] ; video.c:376      LDXI R0,[RP3+0]
.org 0x21AE
    LDI R1,0x00 ; video.c:377      LDI R1,0
.org 0x21B1
    LDI16 RP1,0x005A ; video.c:378      LDI16 RP1,0x005A
.org 0x21B5
    CMP16 RP0,RP1 ; video.c:379      CMP16 RP0,RP1
.org 0x21B7
    LDI16 RP0,0x0001 ; video.c:380      LDI16 RP0,1
.org 0x21BB
    BLE +4 ; video.c:381      BLE +4
.org 0x21BD
    LDI16 RP0,0x0000 ; video.c:382      LDI16 RP0,0
.org 0x21C1
    OR R0,R1 ; video.c:383      OR R0,R1
.org 0x21C3
    LDI16 RP0,0x0000 ; video.c:384      LDI16 RP0,0
.org 0x21C7
    BEQ +2 ; video.c:385      BEQ +2
.org 0x21C9
    INC16 RP0 ; video.c:386      INC16 RP0
.org 0x21CB
    JR +4 ; video.c:387      JR L_37
.org 0x21CD
    LDI16 RP0,0x0000 ; video.c:389      LDI16 RP0,0
.org 0x21D1
    OR R0,R1 ; video.c:391      OR R0,R1
.org 0x21D3
    BEQ +26 ; video.c:392      BEQ L_34
.org 0x21D5
    LDI16 RP0,0x0020 ; video.c:394      LDI16 RP0,0x0020
.org 0x21D9
    LDXI R2,[RP3+0] ; video.c:395      LDXI R2,[RP3+0]
.org 0x21DC
    LDI R3,0x00 ; video.c:396      LDI R3,0
.org 0x21DF
    ADD16 RP0,RP1 ; video.c:397      ADD16 RP0,RP1
.org 0x21E1
    LDI16 RP1,0x0041 ; video.c:398      LDI16 RP1,0x0041
.org 0x21E5
    SUB16 RP0,RP1 ; video.c:399      SUB16 RP0,RP1
.org 0x21E7
    LDI R1,0x00 ; video.c:400      LDI R1,0
.org 0x21EA
    LDI R1,0x00 ; video.c:401      LDI R1,0
.org 0x21ED
    JR +95 ; video.c:402      JR L_31
.org 0x21EF
    LDXI R0,[RP3+0] ; video.c:405      LDXI R0,[RP3+0]
.org 0x21F2
    LDI R1,0x00 ; video.c:406      LDI R1,0
.org 0x21F5
    LDI16 RP1,0x0030 ; video.c:407      LDI16 RP1,0x0030
.org 0x21F9
    CMP16 RP0,RP1 ; video.c:408      CMP16 RP0,RP1
.org 0x21FB
    BLT +34 ; video.c:409      BLT L_40
.org 0x21FD
    LDXI R0,[RP3+0] ; video.c:411      LDXI R0,[RP3+0]
.org 0x2200
    LDI R1,0x00 ; video.c:412      LDI R1,0
.org 0x2203
    LDI16 RP1,0x0039 ; video.c:413      LDI16 RP1,0x0039
.org 0x2207
    CMP16 RP0,RP1 ; video.c:414      CMP16 RP0,RP1
.org 0x2209
    LDI16 RP0,0x0001 ; video.c:415      LDI16 RP0,1
.org 0x220D
    BLE +4 ; video.c:416      BLE +4
.org 0x220F
    LDI16 RP0,0x0000 ; video.c:417      LDI16 RP0,0
.org 0x2213
    OR R0,R1 ; video.c:418      OR R0,R1
.org 0x2215
    LDI16 RP0,0x0000 ; video.c:419      LDI16 RP0,0
.org 0x2219
    BEQ +2 ; video.c:420      BEQ +2
.org 0x221B
    INC16 RP0 ; video.c:421      INC16 RP0
.org 0x221D
    JR +4 ; video.c:422      JR L_41
.org 0x221F
    LDI16 RP0,0x0000 ; video.c:424      LDI16 RP0,0
.org 0x2223
    OR R0,R1 ; video.c:426      OR R0,R1
.org 0x2225
    BEQ +26 ; video.c:427      BEQ L_38
.org 0x2227
    LDI16 RP0,0x003A ; video.c:429      LDI16 RP0,0x003A
.org 0x222B
    LDXI R2,[RP3+0] ; video.c:430      LDXI R2,[RP3+0]
.org 0x222E
    LDI R3,0x00 ; video.c:431      LDI R3,0
.org 0x2231
    ADD16 RP0,RP1 ; video.c:432      ADD16 RP0,RP1
.org 0x2233
    LDI16 RP1,0x0030 ; video.c:433      LDI16 RP1,0x0030
.org 0x2237
    SUB16 RP0,RP1 ; video.c:434      SUB16 RP0,RP1
.org 0x2239
    LDI R1,0x00 ; video.c:435      LDI R1,0
.org 0x223C
    LDI R1,0x00 ; video.c:436      LDI R1,0
.org 0x223F
    JR +13 ; video.c:437      JR L_31
.org 0x2241
    LDI16 RP0,0x0000 ; video.c:440      LDI16 RP0,0x0000
.org 0x2245
    LDI R1,0x00 ; video.c:441      LDI R1,0
.org 0x2248
    JR +4 ; video.c:442      JR L_31
.org 0x224A
    LDI16 RP0,0x0000 ; video.c:444      LDI16 RP0,0
.org 0x224E
    LDI16 RP1,0x0008 ; video.c:446      LDI16 RP1,8
.org 0x2252
    ADD16 RP3,RP1 ; video.c:447      ADD16 RP3,RP1
.org 0x2254
    RET ; video.c:448      RET
.org 0x2255
    HALT ; video.c:450      HALT
.org 0x2256
    JR -3 ; video.c:451      JR __frame_fault
.org 0x2258
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:4   LDI16 RP0,57345
.org 0x225C
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x225F
    JMP 0x23A2 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x2262
    LDI16 RP0,0xEA83 ; __overlay_dispatch.asm:9   LDI16 RP0,60035
.org 0x2266
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x2269
    JMP 0x23A2 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x226C
    LDI16 RP0,0xEB1D ; __overlay_dispatch.asm:14   LDI16 RP0,60189
.org 0x2270
    LDI R4,0x70 ; __overlay_dispatch.asm:15   LDI R4,112
.org 0x2273
    JMP 0x23A2 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x2276
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:19   LDI16 RP0,57345
.org 0x227A
    LDI R4,0x71 ; __overlay_dispatch.asm:20   LDI R4,113
.org 0x227D
    JMP 0x23A2 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x2280
    LDI16 RP0,0xE61A ; __overlay_dispatch.asm:24   LDI16 RP0,58906
.org 0x2284
    LDI R4,0x71 ; __overlay_dispatch.asm:25   LDI R4,113
.org 0x2287
    JMP 0x23A2 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x228A
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:29   LDI16 RP0,57345
.org 0x228E
    LDI R4,0x72 ; __overlay_dispatch.asm:30   LDI R4,114
.org 0x2291
    JMP 0x23A2 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x2294
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:34   LDI16 RP0,57345
.org 0x2298
    LDI R4,0x73 ; __overlay_dispatch.asm:35   LDI R4,115
.org 0x229B
    JMP 0x23A2 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x229E
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:39   LDI16 RP0,57368
.org 0x22A2
    LDI R4,0x74 ; __overlay_dispatch.asm:40   LDI R4,116
.org 0x22A5
    JMP 0x23A2 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x22A8
    LDI16 RP0,0xE322 ; __overlay_dispatch.asm:44   LDI16 RP0,58146
.org 0x22AC
    LDI R4,0x74 ; __overlay_dispatch.asm:45   LDI R4,116
.org 0x22AF
    JMP 0x23A2 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x22B2
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:49   LDI16 RP0,57345
.org 0x22B6
    LDI R4,0x75 ; __overlay_dispatch.asm:50   LDI R4,117
.org 0x22B9
    JMP 0x23A2 ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x22BC
    LDI16 RP0,0xE35F ; __overlay_dispatch.asm:54   LDI16 RP0,58207
.org 0x22C0
    LDI R4,0x75 ; __overlay_dispatch.asm:55   LDI R4,117
.org 0x22C3
    JMP 0x23A2 ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x22C6
    LDI16 RP0,0xE40C ; __overlay_dispatch.asm:59   LDI16 RP0,58380
.org 0x22CA
    LDI R4,0x75 ; __overlay_dispatch.asm:60   LDI R4,117
.org 0x22CD
    JMP 0x23A2 ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x22D0
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:64   LDI16 RP0,57345
.org 0x22D4
    LDI R4,0x76 ; __overlay_dispatch.asm:65   LDI R4,118
.org 0x22D7
    JMP 0x23A2 ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x22DA
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:69   LDI16 RP0,57345
.org 0x22DE
    LDI R4,0x77 ; __overlay_dispatch.asm:70   LDI R4,119
.org 0x22E1
    JMP 0x23A2 ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x22E4
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:74   LDI16 RP0,57345
.org 0x22E8
    LDI R4,0x78 ; __overlay_dispatch.asm:75   LDI R4,120
.org 0x22EB
    JMP 0x23A2 ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x22EE
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:79   LDI16 RP0,57345
.org 0x22F2
    LDI R4,0x79 ; __overlay_dispatch.asm:80   LDI R4,121
.org 0x22F5
    JMP 0x23A2 ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x22F8
    LDI16 RP0,0xE1F3 ; __overlay_dispatch.asm:84   LDI16 RP0,57843
.org 0x22FC
    LDI R4,0x79 ; __overlay_dispatch.asm:85   LDI R4,121
.org 0x22FF
    JMP 0x23A2 ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x2302
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:89   LDI16 RP0,57344
.org 0x2306
    LDI R4,0x7A ; __overlay_dispatch.asm:90   LDI R4,122
.org 0x2309
    JMP 0x23A2 ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x230C
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:94   LDI16 RP0,57344
.org 0x2310
    LDI R4,0x7B ; __overlay_dispatch.asm:95   LDI R4,123
.org 0x2313
    JMP 0x23A2 ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x2316
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:99   LDI16 RP0,57345
.org 0x231A
    LDI R4,0x7C ; __overlay_dispatch.asm:100   LDI R4,124
.org 0x231D
    JMP 0x23A2 ; __overlay_dispatch.asm:101   JMP __ovl_enter
.org 0x2320
    LDI16 RP0,0xE18A ; __overlay_dispatch.asm:104   LDI16 RP0,57738
.org 0x2324
    LDI R4,0x7C ; __overlay_dispatch.asm:105   LDI R4,124
.org 0x2327
    JMP 0x23A2 ; __overlay_dispatch.asm:106   JMP __ovl_enter
.org 0x232A
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:109   LDI16 RP0,57344
.org 0x232E
    LDI R4,0x7D ; __overlay_dispatch.asm:110   LDI R4,125
.org 0x2331
    JMP 0x23A2 ; __overlay_dispatch.asm:111   JMP __ovl_enter
.org 0x2334
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:114   LDI16 RP0,57344
.org 0x2338
    LDI R4,0x7E ; __overlay_dispatch.asm:115   LDI R4,126
.org 0x233B
    JMP 0x23A2 ; __overlay_dispatch.asm:116   JMP __ovl_enter
.org 0x233E
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:119   LDI16 RP0,57344
.org 0x2342
    LDI R4,0x7F ; __overlay_dispatch.asm:120   LDI R4,127
.org 0x2345
    JMP 0x23A2 ; __overlay_dispatch.asm:121   JMP __ovl_enter
.org 0x2348
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:124   LDI16 RP0,57344
.org 0x234C
    LDI R4,0x80 ; __overlay_dispatch.asm:125   LDI R4,128
.org 0x234F
    JMP 0x23A2 ; __overlay_dispatch.asm:126   JMP __ovl_enter
.org 0x2352
    LDI16 RP0,0xE000 ; __overlay_dispatch.asm:129   LDI16 RP0,57344
.org 0x2356
    LDI R4,0x81 ; __overlay_dispatch.asm:130   LDI R4,129
.org 0x2359
    JMP 0x23A2 ; __overlay_dispatch.asm:131   JMP __ovl_enter
.org 0x235C
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:134   LDI16 RP0,57345
.org 0x2360
    LDI R4,0x82 ; __overlay_dispatch.asm:135   LDI R4,130
.org 0x2363
    JMP 0x23A2 ; __overlay_dispatch.asm:136   JMP __ovl_enter
.org 0x2366
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:139   LDI16 RP0,57345
.org 0x236A
    LDI R4,0x83 ; __overlay_dispatch.asm:140   LDI R4,131
.org 0x236D
    JMP 0x23A2 ; __overlay_dispatch.asm:141   JMP __ovl_enter
.org 0x2370
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:144   LDI16 RP0,57345
.org 0x2374
    LDI R4,0x84 ; __overlay_dispatch.asm:145   LDI R4,132
.org 0x2377
    JMP 0x23A2 ; __overlay_dispatch.asm:146   JMP __ovl_enter
.org 0x237A
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:149   LDI16 RP0,57345
.org 0x237E
    LDI R4,0x85 ; __overlay_dispatch.asm:150   LDI R4,133
.org 0x2381
    JMP 0x23A2 ; __overlay_dispatch.asm:151   JMP __ovl_enter
.org 0x2384
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:154   LDI16 RP0,57345
.org 0x2388
    LDI R4,0x86 ; __overlay_dispatch.asm:155   LDI R4,134
.org 0x238B
    JMP 0x23A2 ; __overlay_dispatch.asm:156   JMP __ovl_enter
.org 0x238E
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:159   LDI16 RP0,57345
.org 0x2392
    LDI R4,0x87 ; __overlay_dispatch.asm:160   LDI R4,135
.org 0x2395
    JMP 0x23A2 ; __overlay_dispatch.asm:161   JMP __ovl_enter
.org 0x2398
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:164   LDI16 RP0,57345
.org 0x239C
    LDI R4,0x88 ; __overlay_dispatch.asm:165   LDI R4,136
.org 0x239F
    JMP 0x23A2 ; __overlay_dispatch.asm:166   JMP __ovl_enter
.org 0x23A2
    POP16 RP1 ; __overlay_dispatch.asm:182      POP16 RP1
.org 0x23A4
    PUSH16 RP0 ; __overlay_dispatch.asm:183      PUSH16 RP0
.org 0x23A6
    PUSH16 RP2 ; __overlay_dispatch.asm:184      PUSH16 RP2
.org 0x23A8
    LD R0,[0x81F6] ; __overlay_dispatch.asm:185      LD R0,[__ovl_depth]
.org 0x23AC
    LDI R1,0x10 ; __overlay_dispatch.asm:186      LDI R1,16
.org 0x23AF
    CMP R0,R1 ; __overlay_dispatch.asm:187      CMP R0,R1
.org 0x23B1
    BLO +3 ; __overlay_dispatch.asm:188      BLO __ovl_room
.org 0x23B3
    JMP 0x2414 ; __overlay_dispatch.asm:189      JMP __ovl_fault
.org 0x23B6
    LDI R1,0x00 ; __overlay_dispatch.asm:191      LDI R1,0
.org 0x23B9
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:192      ADD16 RP0,RP0
.org 0x23BB
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:193      ADD16 RP0,RP0
.org 0x23BD
    LDI16 RP2,0x81F7 ; __overlay_dispatch.asm:194      LDI16 RP2,__ovl_records
.org 0x23C1
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:195      ADD16 RP0,RP2
.org 0x23C3
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:196      STX16 [RP0],RP1
.org 0x23C5
    INC16 RP0 ; __overlay_dispatch.asm:197      INC16 RP0
.org 0x23C7
    INC16 RP0 ; __overlay_dispatch.asm:198      INC16 RP0
.org 0x23C9
    LD R4,[0xF000] ; __overlay_dispatch.asm:199      LD R4,[0xF000]
.org 0x23CD
    STX [RP0],R4 ; __overlay_dispatch.asm:200      STX [RP0],R4
.org 0x23CF
    LD R0,[0x81F6] ; __overlay_dispatch.asm:201      LD R0,[__ovl_depth]
.org 0x23D3
    INC R0 ; __overlay_dispatch.asm:202      INC R0
.org 0x23D5
    ST [0x81F6],R0 ; __overlay_dispatch.asm:203      ST [__ovl_depth],R0
.org 0x23D9
    POP16 RP2 ; __overlay_dispatch.asm:204      POP16 RP2
.org 0x23DB
    ST [0xF000],R4 ; __overlay_dispatch.asm:205      ST [0xF000],R4
.org 0x23DF
    POP16 RP0 ; __overlay_dispatch.asm:206      POP16 RP0
.org 0x23E1
    LDI16 RP1,0x23EA ; __overlay_dispatch.asm:207      LDI16 RP1,__ovl_return
.org 0x23E5
    PUSH16 RP1 ; __overlay_dispatch.asm:208      PUSH16 RP1
.org 0x23E7
    PUSH16 RP0 ; __overlay_dispatch.asm:209      PUSH16 RP0
.org 0x23E9
    RET ; __overlay_dispatch.asm:210      RET
.org 0x23EA
    PUSH16 RP0 ; __overlay_dispatch.asm:212      PUSH16 RP0
.org 0x23EC
    LD R0,[0x81F6] ; __overlay_dispatch.asm:213      LD R0,[__ovl_depth]
.org 0x23F0
    DEC R0 ; __overlay_dispatch.asm:214      DEC R0
.org 0x23F2
    ST [0x81F6],R0 ; __overlay_dispatch.asm:215      ST [__ovl_depth],R0
.org 0x23F6
    LDI R1,0x00 ; __overlay_dispatch.asm:216      LDI R1,0
.org 0x23F9
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:217      ADD16 RP0,RP0
.org 0x23FB
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:218      ADD16 RP0,RP0
.org 0x23FD
    LDI16 RP2,0x81F7 ; __overlay_dispatch.asm:219      LDI16 RP2,__ovl_records
.org 0x2401
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:220      ADD16 RP0,RP2
.org 0x2403
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:221      LDX16 RP1,[RP0]
.org 0x2405
    INC16 RP0 ; __overlay_dispatch.asm:222      INC16 RP0
.org 0x2407
    INC16 RP0 ; __overlay_dispatch.asm:223      INC16 RP0
.org 0x2409
    LDX R4,[RP0] ; __overlay_dispatch.asm:224      LDX R4,[RP0]
.org 0x240B
    ST [0xF000],R4 ; __overlay_dispatch.asm:225      ST [0xF000],R4
.org 0x240F
    POP16 RP0 ; __overlay_dispatch.asm:226      POP16 RP0
.org 0x2411
    PUSH16 RP1 ; __overlay_dispatch.asm:227      PUSH16 RP1
.org 0x2413
    RET ; __overlay_dispatch.asm:228      RET
.org 0x2414
    DI ; __overlay_dispatch.asm:230      DI
.org 0x2415
    HALT ; __overlay_dispatch.asm:231      HALT
.org 0x2416
    JR -4 ; __overlay_dispatch.asm:232      JR __ovl_fault
.org 0x2418
    DI ; ahn8_irq.asm:5      DI
.org 0x2419
    RET ; ahn8_irq.asm:6      RET
.org 0x241A
    EI ; ahn8_irq.asm:9      EI
.org 0x241B
    RET ; ahn8_irq.asm:10      RET
.org 0x241C
    RET ; ahn8_hal.c:11      RET
.org 0x241D
    LDI16 RP1,0x0008 ; ahn8_hal.c:15      LDI16 RP1,8
.org 0x2421
    SUB16 RP3,RP1 ; ahn8_hal.c:16      SUB16 RP3,RP1
.org 0x2423
    LDI16 RP1,0xA000 ; ahn8_hal.c:17      LDI16 RP1,0xA000
.org 0x2427
    CMP16 RP3,RP1 ; ahn8_hal.c:18      CMP16 RP3,RP1
.org 0x2429
    BHS +3 ; ahn8_hal.c:19      BHS +3
.org 0x242B
    JMP 0x2764 ; ahn8_hal.c:20      JMP __frame_fault
.org 0x242E
    LDS16 RP0,[SP+2] ; ahn8_hal.c:21      LDS16 RP0,[SP+2]
.org 0x2431
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:22      STXI16 [RP3+0],RP0
.org 0x2434
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:25      LDXI16 RP0,[RP3+0]
.org 0x2437
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:26      STXI16 [RP3+2],RP0
.org 0x243A
    CALL 0x0F88 ; ahn8_hal.c:31      CALL c_61686E385F62696F735F76657273696F6E
.org 0x243D
    LDI16 RP1,0x0103 ; ahn8_hal.c:32      LDI16 RP1,0x0103
.org 0x2441
    CMP16 RP0,RP1 ; ahn8_hal.c:33      CMP16 RP0,RP1
.org 0x2443
    BHS +7 ; ahn8_hal.c:34      BHS L_7
.org 0x2445
    LDI16 RP0,0x0082 ; ahn8_hal.c:36      LDI16 RP0,0x0082
.org 0x2449
    JMP 0x2532 ; ahn8_hal.c:37      JMP L_1
.org 0x244C
    LDI16 RP0,0xF382 ; ahn8_hal.c:40      LDI16 RP0,0xF382
.org 0x2450
    LDX16 RP0,[RP0] ; ahn8_hal.c:41      LDX16 RP0,[RP0]
.org 0x2452
    OR R0,R1 ; ahn8_hal.c:42      OR R0,R1
.org 0x2454
    BEQ +7 ; ahn8_hal.c:43      BEQ L_9
.org 0x2456
    LDI16 RP0,0x0083 ; ahn8_hal.c:45      LDI16 RP0,0x0083
.org 0x245A
    JMP 0x2532 ; ahn8_hal.c:46      JMP L_1
.org 0x245D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:49      LDXI16 RP0,[RP3+2]
.org 0x2460
    OR R0,R1 ; ahn8_hal.c:50      OR R0,R1
.org 0x2462
    BNE +3 ; ahn8_hal.c:51      BNE +3
.org 0x2464
    JMP 0x251B ; ahn8_hal.c:52      JMP L_11
.org 0x2467
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:54      LDXI16 RP0,[RP3+2]
.org 0x246A
    LDI16 RP1,0x8010 ; ahn8_hal.c:55      LDI16 RP1,0x8010
.org 0x246E
    CMP16 RP0,RP1 ; ahn8_hal.c:56      CMP16 RP0,RP1
.org 0x2470
    BLO +31 ; ahn8_hal.c:57      BLO L_16
.org 0x2472
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:59      LDXI16 RP0,[RP3+2]
.org 0x2475
    LDI16 RP1,0x9FF0 ; ahn8_hal.c:60      LDI16 RP1,0x9FF0
.org 0x2479
    CMP16 RP0,RP1 ; ahn8_hal.c:61      CMP16 RP0,RP1
.org 0x247B
    LDI16 RP0,0x0001 ; ahn8_hal.c:62      LDI16 RP0,1
.org 0x247F
    BHI +4 ; ahn8_hal.c:63      BHI +4
.org 0x2481
    LDI16 RP0,0x0000 ; ahn8_hal.c:64      LDI16 RP0,0
.org 0x2485
    OR R0,R1 ; ahn8_hal.c:65      OR R0,R1
.org 0x2487
    LDI16 RP0,0x0000 ; ahn8_hal.c:66      LDI16 RP0,0
.org 0x248B
    BEQ +2 ; ahn8_hal.c:67      BEQ +2
.org 0x248D
    INC16 RP0 ; ahn8_hal.c:68      INC16 RP0
.org 0x248F
    JR +4 ; ahn8_hal.c:69      JR L_17
.org 0x2491
    LDI16 RP0,0x0001 ; ahn8_hal.c:71      LDI16 RP0,1
.org 0x2495
    OR R0,R1 ; ahn8_hal.c:73      OR R0,R1
.org 0x2497
    BEQ +7 ; ahn8_hal.c:74      BEQ L_14
.org 0x2499
    LDI16 RP0,0x0082 ; ahn8_hal.c:76      LDI16 RP0,0x0082
.org 0x249D
    JMP 0x2532 ; ahn8_hal.c:77      JMP L_1
.org 0x24A0
    LDI16 RP0,0x0000 ; ahn8_hal.c:80      LDI16 RP0,0x0000
.org 0x24A4
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:81      STXI16 [RP3+4],RP0
.org 0x24A7
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:83      LDXI16 RP0,[RP3+4]
.org 0x24AA
    LDI16 RP1,0x0008 ; ahn8_hal.c:84      LDI16 RP1,0x0008
.org 0x24AE
    CMP16 RP0,RP1 ; ahn8_hal.c:85      CMP16 RP0,RP1
.org 0x24B0
    BHS +105 ; ahn8_hal.c:86      BHS L_21
.org 0x24B2
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:89      LDXI16 RP0,[RP3+0]
.org 0x24B5
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:90      LDXI16 RP1,[RP3+4]
.org 0x24B8
    ADD16 RP1,RP1 ; ahn8_hal.c:91      ADD16 RP1,RP1
.org 0x24BA
    ADD16 RP0,RP1 ; ahn8_hal.c:92      ADD16 RP0,RP1
.org 0x24BC
    LDX16 RP0,[RP0] ; ahn8_hal.c:93      LDX16 RP0,[RP0]
.org 0x24BE
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:94      STXI16 [RP3+6],RP0
.org 0x24C1
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:96      LDXI16 RP0,[RP3+6]
.org 0x24C4
    OR R0,R1 ; ahn8_hal.c:97      OR R0,R1
.org 0x24C6
    BEQ +58 ; ahn8_hal.c:98      BEQ L_25
.org 0x24C8
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:100      LDXI16 RP0,[RP3+6]
.org 0x24CB
    LDI16 RP1,0x1000 ; ahn8_hal.c:101      LDI16 RP1,0x1000
.org 0x24CF
    CMP16 RP0,RP1 ; ahn8_hal.c:102      CMP16 RP0,RP1
.org 0x24D1
    BLO +31 ; ahn8_hal.c:103      BLO L_27
.org 0x24D3
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:105      LDXI16 RP0,[RP3+6]
.org 0x24D6
    LDI16 RP1,0x8000 ; ahn8_hal.c:106      LDI16 RP1,0x8000
.org 0x24DA
    CMP16 RP0,RP1 ; ahn8_hal.c:107      CMP16 RP0,RP1
.org 0x24DC
    LDI16 RP0,0x0001 ; ahn8_hal.c:108      LDI16 RP0,1
.org 0x24E0
    BHS +4 ; ahn8_hal.c:109      BHS +4
.org 0x24E2
    LDI16 RP0,0x0000 ; ahn8_hal.c:110      LDI16 RP0,0
.org 0x24E6
    OR R0,R1 ; ahn8_hal.c:111      OR R0,R1
.org 0x24E8
    LDI16 RP0,0x0000 ; ahn8_hal.c:112      LDI16 RP0,0
.org 0x24EC
    BEQ +2 ; ahn8_hal.c:113      BEQ +2
.org 0x24EE
    INC16 RP0 ; ahn8_hal.c:114      INC16 RP0
.org 0x24F0
    JR +4 ; ahn8_hal.c:115      JR L_28
.org 0x24F2
    LDI16 RP0,0x0001 ; ahn8_hal.c:117      LDI16 RP0,1
.org 0x24F6
    OR R0,R1 ; ahn8_hal.c:119      OR R0,R1
.org 0x24F8
    LDI16 RP0,0x0000 ; ahn8_hal.c:120      LDI16 RP0,0
.org 0x24FC
    BEQ +2 ; ahn8_hal.c:121      BEQ +2
.org 0x24FE
    INC16 RP0 ; ahn8_hal.c:122      INC16 RP0
.org 0x2500
    JR +4 ; ahn8_hal.c:123      JR L_26
.org 0x2502
    LDI16 RP0,0x0000 ; ahn8_hal.c:125      LDI16 RP0,0
.org 0x2506
    OR R0,R1 ; ahn8_hal.c:127      OR R0,R1
.org 0x2508
    BEQ +6 ; ahn8_hal.c:128      BEQ L_23
.org 0x250A
    LDI16 RP0,0x0082 ; ahn8_hal.c:130      LDI16 RP0,0x0082
.org 0x250E
    JR +34 ; ahn8_hal.c:131      JR L_1
.org 0x2510
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:136      LDXI16 RP0,[RP3+4]
.org 0x2513
    INC16 RP0 ; ahn8_hal.c:137      INC16 RP0
.org 0x2515
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:138      STXI16 [RP3+4],RP0
.org 0x2518
    JMP 0x24A7 ; ahn8_hal.c:139      JMP L_19
.org 0x251B
    LDI16 RP0,0x800E ; ahn8_hal.c:145      LDI16 RP0,0x800E
.org 0x251F
    PUSH16 RP0 ; ahn8_hal.c:146      PUSH16 RP0
.org 0x2521
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:147      LDXI16 RP0,[RP3+2]
.org 0x2524
    POP16 RP1 ; ahn8_hal.c:148      POP16 RP1
.org 0x2526
    STX16 [RP1],RP0 ; ahn8_hal.c:149      STX16 [RP1],RP0
.org 0x2528
    LDI16 RP0,0x0000 ; ahn8_hal.c:151      LDI16 RP0,0x0000
.org 0x252C
    JR +4 ; ahn8_hal.c:152      JR L_1
.org 0x252E
    LDI16 RP0,0x0000 ; ahn8_hal.c:154      LDI16 RP0,0
.org 0x2532
    LDI16 RP1,0x0008 ; ahn8_hal.c:156      LDI16 RP1,8
.org 0x2536
    ADD16 RP3,RP1 ; ahn8_hal.c:157      ADD16 RP3,RP1
.org 0x2538
    RET ; ahn8_hal.c:158      RET
.org 0x2539
    LDI16 RP1,0x0008 ; ahn8_hal.c:162      LDI16 RP1,8
.org 0x253D
    SUB16 RP3,RP1 ; ahn8_hal.c:163      SUB16 RP3,RP1
.org 0x253F
    LDI16 RP1,0xA000 ; ahn8_hal.c:164      LDI16 RP1,0xA000
.org 0x2543
    CMP16 RP3,RP1 ; ahn8_hal.c:165      CMP16 RP3,RP1
.org 0x2545
    BHS +3 ; ahn8_hal.c:166      BHS +3
.org 0x2547
    JMP 0x2764 ; ahn8_hal.c:167      JMP __frame_fault
.org 0x254A
    LDS16 RP0,[SP+2] ; ahn8_hal.c:168      LDS16 RP0,[SP+2]
.org 0x254D
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:169      STXI16 [RP3+0],RP0
.org 0x2550
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:172      LDXI16 RP0,[RP3+0]
.org 0x2553
    LDI16 RP1,0x00FF ; ahn8_hal.c:173      LDI16 RP1,0x00FF
.org 0x2557
    CMP16 RP0,RP1 ; ahn8_hal.c:174      CMP16 RP0,RP1
.org 0x2559
    BLS +6 ; ahn8_hal.c:175      BLS L_32
.org 0x255B
    LDI16 RP0,0x0082 ; ahn8_hal.c:177      LDI16 RP0,0x0082
.org 0x255F
    JR +46 ; ahn8_hal.c:178      JR L_29
.org 0x2561
    LDI16 RP0,0xF383 ; ahn8_hal.c:181      LDI16 RP0,0xF383
.org 0x2565
    PUSH16 RP0 ; ahn8_hal.c:182      PUSH16 RP0
.org 0x2567
    LDI16 RP0,0x0000 ; ahn8_hal.c:183      LDI16 RP0,0x0000
.org 0x256B
    LDI R1,0x00 ; ahn8_hal.c:184      LDI R1,0
.org 0x256E
    POP16 RP1 ; ahn8_hal.c:185      POP16 RP1
.org 0x2570
    STX [RP1],R0 ; ahn8_hal.c:186      STX [RP1],R0
.org 0x2572
    LDI16 RP0,0xF382 ; ahn8_hal.c:188      LDI16 RP0,0xF382
.org 0x2576
    PUSH16 RP0 ; ahn8_hal.c:189      PUSH16 RP0
.org 0x2578
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:190      LDXI16 RP0,[RP3+0]
.org 0x257B
    LDI R1,0x00 ; ahn8_hal.c:191      LDI R1,0
.org 0x257E
    LDI R1,0x00 ; ahn8_hal.c:192      LDI R1,0
.org 0x2581
    POP16 RP1 ; ahn8_hal.c:193      POP16 RP1
.org 0x2583
    STX [RP1],R0 ; ahn8_hal.c:194      STX [RP1],R0
.org 0x2585
    LDI16 RP0,0x0000 ; ahn8_hal.c:196      LDI16 RP0,0x0000
.org 0x2589
    JR +4 ; ahn8_hal.c:197      JR L_29
.org 0x258B
    LDI16 RP0,0x0000 ; ahn8_hal.c:199      LDI16 RP0,0
.org 0x258F
    LDI16 RP1,0x0008 ; ahn8_hal.c:201      LDI16 RP1,8
.org 0x2593
    ADD16 RP3,RP1 ; ahn8_hal.c:202      ADD16 RP3,RP1
.org 0x2595
    RET ; ahn8_hal.c:203      RET
.org 0x2596
    LDI16 RP1,0x0008 ; ahn8_hal.c:207      LDI16 RP1,8
.org 0x259A
    SUB16 RP3,RP1 ; ahn8_hal.c:208      SUB16 RP3,RP1
.org 0x259C
    LDI16 RP1,0xA000 ; ahn8_hal.c:209      LDI16 RP1,0xA000
.org 0x25A0
    CMP16 RP3,RP1 ; ahn8_hal.c:210      CMP16 RP3,RP1
.org 0x25A2
    BHS +3 ; ahn8_hal.c:211      BHS +3
.org 0x25A4
    JMP 0x2764 ; ahn8_hal.c:212      JMP __frame_fault
.org 0x25A7
    LDS16 RP0,[SP+2] ; ahn8_hal.c:213      LDS16 RP0,[SP+2]
.org 0x25AA
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:214      STXI16 [RP3+0],RP0
.org 0x25AD
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:217      LDXI16 RP0,[RP3+0]
.org 0x25B0
    LDI16 RP1,0x0007 ; ahn8_hal.c:218      LDI16 RP1,0x0007
.org 0x25B4
    CMP16 RP0,RP1 ; ahn8_hal.c:219      CMP16 RP0,RP1
.org 0x25B6
    BLS +6 ; ahn8_hal.c:220      BLS L_37
.org 0x25B8
    LDI16 RP0,0x0082 ; ahn8_hal.c:222      LDI16 RP0,0x0082
.org 0x25BC
    JR +29 ; ahn8_hal.c:223      JR L_34
.org 0x25BE
    LDI16 RP0,0xF100 ; ahn8_hal.c:226      LDI16 RP0,0xF100
.org 0x25C2
    PUSH16 RP0 ; ahn8_hal.c:227      PUSH16 RP0
.org 0x25C4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:228      LDXI16 RP0,[RP3+0]
.org 0x25C7
    LDI R1,0x00 ; ahn8_hal.c:229      LDI R1,0
.org 0x25CA
    LDI R1,0x00 ; ahn8_hal.c:230      LDI R1,0
.org 0x25CD
    POP16 RP1 ; ahn8_hal.c:231      POP16 RP1
.org 0x25CF
    STX [RP1],R0 ; ahn8_hal.c:232      STX [RP1],R0
.org 0x25D1
    LDI16 RP0,0x0000 ; ahn8_hal.c:233      LDI16 RP0,0x0000
.org 0x25D5
    JR +4 ; ahn8_hal.c:234      JR L_34
.org 0x25D7
    LDI16 RP0,0x0000 ; ahn8_hal.c:236      LDI16 RP0,0
.org 0x25DB
    LDI16 RP1,0x0008 ; ahn8_hal.c:238      LDI16 RP1,8
.org 0x25DF
    ADD16 RP3,RP1 ; ahn8_hal.c:239      ADD16 RP3,RP1
.org 0x25E1
    RET ; ahn8_hal.c:240      RET
.org 0x25E2
    LDI16 RP1,0x0008 ; ahn8_hal.c:244      LDI16 RP1,8
.org 0x25E6
    SUB16 RP3,RP1 ; ahn8_hal.c:245      SUB16 RP3,RP1
.org 0x25E8
    LDI16 RP1,0xA000 ; ahn8_hal.c:246      LDI16 RP1,0xA000
.org 0x25EC
    CMP16 RP3,RP1 ; ahn8_hal.c:247      CMP16 RP3,RP1
.org 0x25EE
    BHS +3 ; ahn8_hal.c:248      BHS +3
.org 0x25F0
    JMP 0x2764 ; ahn8_hal.c:249      JMP __frame_fault
.org 0x25F3
    LDS16 RP0,[SP+4] ; ahn8_hal.c:250      LDS16 RP0,[SP+4]
.org 0x25F6
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:251      STXI16 [RP3+0],RP0
.org 0x25F9
    LDS16 RP0,[SP+2] ; ahn8_hal.c:252      LDS16 RP0,[SP+2]
.org 0x25FC
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:253      STXI16 [RP3+2],RP0
.org 0x25FF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:256      LDXI16 RP0,[RP3+0]
.org 0x2602
    LDI16 RP1,0x00FF ; ahn8_hal.c:257      LDI16 RP1,0x00FF
.org 0x2606
    CMP16 RP0,RP1 ; ahn8_hal.c:258      CMP16 RP0,RP1
.org 0x2608
    BHI +31 ; ahn8_hal.c:259      BHI L_44
.org 0x260A
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:261      LDXI16 RP0,[RP3+2]
.org 0x260D
    LDI16 RP1,0x0FFF ; ahn8_hal.c:262      LDI16 RP1,0x0FFF
.org 0x2611
    CMP16 RP0,RP1 ; ahn8_hal.c:263      CMP16 RP0,RP1
.org 0x2613
    LDI16 RP0,0x0001 ; ahn8_hal.c:264      LDI16 RP0,1
.org 0x2617
    BHI +4 ; ahn8_hal.c:265      BHI +4
.org 0x2619
    LDI16 RP0,0x0000 ; ahn8_hal.c:266      LDI16 RP0,0
.org 0x261D
    OR R0,R1 ; ahn8_hal.c:267      OR R0,R1
.org 0x261F
    LDI16 RP0,0x0000 ; ahn8_hal.c:268      LDI16 RP0,0
.org 0x2623
    BEQ +2 ; ahn8_hal.c:269      BEQ +2
.org 0x2625
    INC16 RP0 ; ahn8_hal.c:270      INC16 RP0
.org 0x2627
    JR +4 ; ahn8_hal.c:271      JR L_45
.org 0x2629
    LDI16 RP0,0x0001 ; ahn8_hal.c:273      LDI16 RP0,1
.org 0x262D
    OR R0,R1 ; ahn8_hal.c:275      OR R0,R1
.org 0x262F
    BEQ +6 ; ahn8_hal.c:276      BEQ L_42
.org 0x2631
    LDI16 RP0,0x0082 ; ahn8_hal.c:278      LDI16 RP0,0x0082
.org 0x2635
    JR +106 ; ahn8_hal.c:279      JR L_39
.org 0x2637
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:282      LDXI16 RP0,[RP3+0]
.org 0x263A
    SHL R0 ; ahn8_hal.c:283      SHL R0
.org 0x263C
    RCL R1 ; ahn8_hal.c:284      RCL R1
.org 0x263E
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:285      STXI16 [RP3+0],RP0
.org 0x2641
    LDI16 RP0,0xF110 ; ahn8_hal.c:287      LDI16 RP0,0xF110
.org 0x2645
    PUSH16 RP0 ; ahn8_hal.c:288      PUSH16 RP0
.org 0x2647
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:289      LDXI16 RP0,[RP3+0]
.org 0x264A
    LDI R1,0x00 ; ahn8_hal.c:290      LDI R1,0
.org 0x264D
    LDI R1,0x00 ; ahn8_hal.c:291      LDI R1,0
.org 0x2650
    POP16 RP1 ; ahn8_hal.c:292      POP16 RP1
.org 0x2652
    STX [RP1],R0 ; ahn8_hal.c:293      STX [RP1],R0
.org 0x2654
    LDI16 RP0,0xF111 ; ahn8_hal.c:295      LDI16 RP0,0xF111
.org 0x2658
    PUSH16 RP0 ; ahn8_hal.c:296      PUSH16 RP0
.org 0x265A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:297      LDXI16 RP0,[RP3+0]
.org 0x265D
    MOV R0,R1 ; ahn8_hal.c:298      MOV R0,R1
.org 0x265F
    LDI R1,0x00 ; ahn8_hal.c:299      LDI R1,0
.org 0x2662
    LDI R1,0x00 ; ahn8_hal.c:300      LDI R1,0
.org 0x2665
    LDI R1,0x00 ; ahn8_hal.c:301      LDI R1,0
.org 0x2668
    POP16 RP1 ; ahn8_hal.c:302      POP16 RP1
.org 0x266A
    STX [RP1],R0 ; ahn8_hal.c:303      STX [RP1],R0
.org 0x266C
    LDI16 RP0,0xF112 ; ahn8_hal.c:305      LDI16 RP0,0xF112
.org 0x2670
    PUSH16 RP0 ; ahn8_hal.c:306      PUSH16 RP0
.org 0x2672
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:307      LDXI16 RP0,[RP3+2]
.org 0x2675
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x2678
    LDI R1,0x00 ; ahn8_hal.c:309      LDI R1,0
.org 0x267B
    POP16 RP1 ; ahn8_hal.c:310      POP16 RP1
.org 0x267D
    STX [RP1],R0 ; ahn8_hal.c:311      STX [RP1],R0
.org 0x267F
    LDI16 RP0,0xF112 ; ahn8_hal.c:313      LDI16 RP0,0xF112
.org 0x2683
    PUSH16 RP0 ; ahn8_hal.c:314      PUSH16 RP0
.org 0x2685
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:315      LDXI16 RP0,[RP3+2]
.org 0x2688
    MOV R0,R1 ; ahn8_hal.c:316      MOV R0,R1
.org 0x268A
    LDI R1,0x00 ; ahn8_hal.c:317      LDI R1,0
.org 0x268D
    LDI R1,0x00 ; ahn8_hal.c:318      LDI R1,0
.org 0x2690
    LDI R1,0x00 ; ahn8_hal.c:319      LDI R1,0
.org 0x2693
    POP16 RP1 ; ahn8_hal.c:320      POP16 RP1
.org 0x2695
    STX [RP1],R0 ; ahn8_hal.c:321      STX [RP1],R0
.org 0x2697
    LDI16 RP0,0x0000 ; ahn8_hal.c:323      LDI16 RP0,0x0000
.org 0x269B
    JR +4 ; ahn8_hal.c:324      JR L_39
.org 0x269D
    LDI16 RP0,0x0000 ; ahn8_hal.c:326      LDI16 RP0,0
.org 0x26A1
    LDI16 RP1,0x0008 ; ahn8_hal.c:328      LDI16 RP1,8
.org 0x26A5
    ADD16 RP3,RP1 ; ahn8_hal.c:329      ADD16 RP3,RP1
.org 0x26A7
    RET ; ahn8_hal.c:330      RET
.org 0x26A8
    LDI16 RP1,0x0008 ; ahn8_hal.c:334      LDI16 RP1,8
.org 0x26AC
    SUB16 RP3,RP1 ; ahn8_hal.c:335      SUB16 RP3,RP1
.org 0x26AE
    LDI16 RP1,0xA000 ; ahn8_hal.c:336      LDI16 RP1,0xA000
.org 0x26B2
    CMP16 RP3,RP1 ; ahn8_hal.c:337      CMP16 RP3,RP1
.org 0x26B4
    BHS +3 ; ahn8_hal.c:338      BHS +3
.org 0x26B6
    JMP 0x2764 ; ahn8_hal.c:339      JMP __frame_fault
.org 0x26B9
    LDS16 RP0,[SP+4] ; ahn8_hal.c:340      LDS16 RP0,[SP+4]
.org 0x26BC
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:341      STXI16 [RP3+0],RP0
.org 0x26BF
    LDS16 RP0,[SP+2] ; ahn8_hal.c:342      LDS16 RP0,[SP+2]
.org 0x26C2
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:343      STXI16 [RP3+2],RP0
.org 0x26C5
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:346      LDXI16 RP0,[RP3+0]
.org 0x26C8
    LDI16 RP1,0x0200 ; ahn8_hal.c:347      LDI16 RP1,0x0200
.org 0x26CC
    CMP16 RP0,RP1 ; ahn8_hal.c:348      CMP16 RP0,RP1
.org 0x26CE
    BHS +31 ; ahn8_hal.c:349      BHS L_51
.org 0x26D0
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:351      LDXI16 RP0,[RP3+2]
.org 0x26D3
    LDI16 RP1,0x0200 ; ahn8_hal.c:352      LDI16 RP1,0x0200
.org 0x26D7
    CMP16 RP0,RP1 ; ahn8_hal.c:353      CMP16 RP0,RP1
.org 0x26D9
    LDI16 RP0,0x0001 ; ahn8_hal.c:354      LDI16 RP0,1
.org 0x26DD
    BHS +4 ; ahn8_hal.c:355      BHS +4
.org 0x26DF
    LDI16 RP0,0x0000 ; ahn8_hal.c:356      LDI16 RP0,0
.org 0x26E3
    OR R0,R1 ; ahn8_hal.c:357      OR R0,R1
.org 0x26E5
    LDI16 RP0,0x0000 ; ahn8_hal.c:358      LDI16 RP0,0
.org 0x26E9
    BEQ +2 ; ahn8_hal.c:359      BEQ +2
.org 0x26EB
    INC16 RP0 ; ahn8_hal.c:360      INC16 RP0
.org 0x26ED
    JR +4 ; ahn8_hal.c:361      JR L_52
.org 0x26EF
    LDI16 RP0,0x0001 ; ahn8_hal.c:363      LDI16 RP0,1
.org 0x26F3
    OR R0,R1 ; ahn8_hal.c:365      OR R0,R1
.org 0x26F5
    BEQ +6 ; ahn8_hal.c:366      BEQ L_49
.org 0x26F7
    LDI16 RP0,0x0082 ; ahn8_hal.c:368      LDI16 RP0,0x0082
.org 0x26FB
    JR +96 ; ahn8_hal.c:369      JR L_46
.org 0x26FD
    LDI16 RP0,0xF108 ; ahn8_hal.c:372      LDI16 RP0,0xF108
.org 0x2701
    PUSH16 RP0 ; ahn8_hal.c:373      PUSH16 RP0
.org 0x2703
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:374      LDXI16 RP0,[RP3+0]
.org 0x2706
    LDI R1,0x00 ; ahn8_hal.c:375      LDI R1,0
.org 0x2709
    LDI R1,0x00 ; ahn8_hal.c:376      LDI R1,0
.org 0x270C
    POP16 RP1 ; ahn8_hal.c:377      POP16 RP1
.org 0x270E
    STX [RP1],R0 ; ahn8_hal.c:378      STX [RP1],R0
.org 0x2710
    LDI16 RP0,0xF109 ; ahn8_hal.c:380      LDI16 RP0,0xF109
.org 0x2714
    PUSH16 RP0 ; ahn8_hal.c:381      PUSH16 RP0
.org 0x2716
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:382      LDXI16 RP0,[RP3+0]
.org 0x2719
    MOV R0,R1 ; ahn8_hal.c:383      MOV R0,R1
.org 0x271B
    LDI R1,0x00 ; ahn8_hal.c:384      LDI R1,0
.org 0x271E
    LDI R1,0x00 ; ahn8_hal.c:385      LDI R1,0
.org 0x2721
    LDI R1,0x00 ; ahn8_hal.c:386      LDI R1,0
.org 0x2724
    POP16 RP1 ; ahn8_hal.c:387      POP16 RP1
.org 0x2726
    STX [RP1],R0 ; ahn8_hal.c:388      STX [RP1],R0
.org 0x2728
    LDI16 RP0,0xF10A ; ahn8_hal.c:390      LDI16 RP0,0xF10A
.org 0x272C
    PUSH16 RP0 ; ahn8_hal.c:391      PUSH16 RP0
.org 0x272E
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:392      LDXI16 RP0,[RP3+2]
.org 0x2731
    LDI R1,0x00 ; ahn8_hal.c:393      LDI R1,0
.org 0x2734
    LDI R1,0x00 ; ahn8_hal.c:394      LDI R1,0
.org 0x2737
    POP16 RP1 ; ahn8_hal.c:395      POP16 RP1
.org 0x2739
    STX [RP1],R0 ; ahn8_hal.c:396      STX [RP1],R0
.org 0x273B
    LDI16 RP0,0xF10B ; ahn8_hal.c:398      LDI16 RP0,0xF10B
.org 0x273F
    PUSH16 RP0 ; ahn8_hal.c:399      PUSH16 RP0
.org 0x2741
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:400      LDXI16 RP0,[RP3+2]
.org 0x2744
    MOV R0,R1 ; ahn8_hal.c:401      MOV R0,R1
.org 0x2746
    LDI R1,0x00 ; ahn8_hal.c:402      LDI R1,0
.org 0x2749
    LDI R1,0x00 ; ahn8_hal.c:403      LDI R1,0
.org 0x274C
    LDI R1,0x00 ; ahn8_hal.c:404      LDI R1,0
.org 0x274F
    POP16 RP1 ; ahn8_hal.c:405      POP16 RP1
.org 0x2751
    STX [RP1],R0 ; ahn8_hal.c:406      STX [RP1],R0
.org 0x2753
    LDI16 RP0,0x0000 ; ahn8_hal.c:408      LDI16 RP0,0x0000
.org 0x2757
    JR +4 ; ahn8_hal.c:409      JR L_46
.org 0x2759
    LDI16 RP0,0x0000 ; ahn8_hal.c:411      LDI16 RP0,0
.org 0x275D
    LDI16 RP1,0x0008 ; ahn8_hal.c:413      LDI16 RP1,8
.org 0x2761
    ADD16 RP3,RP1 ; ahn8_hal.c:414      ADD16 RP3,RP1
.org 0x2763
    RET ; ahn8_hal.c:415      RET
.org 0x2764
    HALT ; ahn8_hal.c:417      HALT
.org 0x2765
    JR -3 ; ahn8_hal.c:418      JR __frame_fault
.org 0x2767
    LDI16 RP0,0x8249 ; ahn8_input2.c:30      LDI16 RP0,g_normal_18
.org 0x276B
    LDI16 RP1,0x3473 ; ahn8_input2.c:31      LDI16 RP1,init_0
.org 0x276F
    LDI16 RP2,0x0080 ; ahn8_input2.c:32      LDI16 RP2,128
.org 0x2773
    PUSH16 RP3 ; ahn8_input2.c:33      PUSH16 RP3
.org 0x2775
    LDX R6,[RP1] ; ahn8_input2.c:35      LDX R6,[RP1]
.org 0x2777
    STX [RP0],R6 ; ahn8_input2.c:36      STX [RP0],R6
.org 0x2779
    INC16 RP0 ; ahn8_input2.c:37      INC16 RP0
.org 0x277B
    INC16 RP1 ; ahn8_input2.c:38      INC16 RP1
.org 0x277D
    DEC16 RP2 ; ahn8_input2.c:39      DEC16 RP2
.org 0x277F
    BNE -12 ; ahn8_input2.c:40      BNE L_1
.org 0x2781
    POP16 RP3 ; ahn8_input2.c:41      POP16 RP3
.org 0x2783
    LDI16 RP0,0x82C9 ; ahn8_input2.c:43      LDI16 RP0,g_upper_146
.org 0x2787
    LDI16 RP1,0x34F3 ; ahn8_input2.c:44      LDI16 RP1,init_1
.org 0x278B
    LDI16 RP2,0x0080 ; ahn8_input2.c:45      LDI16 RP2,128
.org 0x278F
    PUSH16 RP3 ; ahn8_input2.c:46      PUSH16 RP3
.org 0x2791
    LDX R6,[RP1] ; ahn8_input2.c:48      LDX R6,[RP1]
.org 0x2793
    STX [RP0],R6 ; ahn8_input2.c:49      STX [RP0],R6
.org 0x2795
    INC16 RP0 ; ahn8_input2.c:50      INC16 RP0
.org 0x2797
    INC16 RP1 ; ahn8_input2.c:51      INC16 RP1
.org 0x2799
    DEC16 RP2 ; ahn8_input2.c:52      DEC16 RP2
.org 0x279B
    BNE -12 ; ahn8_input2.c:53      BNE L_2
.org 0x279D
    POP16 RP3 ; ahn8_input2.c:54      POP16 RP3
.org 0x279F
    RET ; ahn8_input2.c:55      RET
.org 0x27A0
    LDI16 RP1,0x000A ; ahn8_input2.c:59      LDI16 RP1,10
.org 0x27A4
    SUB16 RP3,RP1 ; ahn8_input2.c:60      SUB16 RP3,RP1
.org 0x27A6
    LDI16 RP1,0xA000 ; ahn8_input2.c:61      LDI16 RP1,0xA000
.org 0x27AA
    CMP16 RP3,RP1 ; ahn8_input2.c:62      CMP16 RP3,RP1
.org 0x27AC
    BHS +3 ; ahn8_input2.c:63      BHS +3
.org 0x27AE
    JMP 0x3470 ; ahn8_input2.c:64      JMP __frame_fault
.org 0x27B1
    LD16 RP0,[0x8247] ; ahn8_input2.c:70      LD16 RP0,[g_queued_16]
.org 0x27B5
    OR R0,R1 ; ahn8_input2.c:71      OR R0,R1
.org 0x27B7
    BEQ +21 ; ahn8_input2.c:72      BEQ L_9
.org 0x27B9
    LD16 RP0,[0x8247] ; ahn8_input2.c:74      LD16 RP0,[g_queued_16]
.org 0x27BD
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:75      STXI16 [RP3+2],RP0
.org 0x27C0
    LDI16 RP0,0x0000 ; ahn8_input2.c:76      LDI16 RP0,0x0000
.org 0x27C4
    ST16 [0x8247],RP0 ; ahn8_input2.c:77      ST16 [g_queued_16+0],RP0
.org 0x27C8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:78      LDXI16 RP0,[RP3+2]
.org 0x27CB
    JMP 0x3469 ; ahn8_input2.c:79      JMP L_3
.org 0x27CE
    CALL 0x0F9A ; ahn8_input2.c:84      CALL c_61686E385F6B6579
.org 0x27D1
    STXI16 [RP3+0],RP0 ; ahn8_input2.c:85      STXI16 [RP3+0],RP0
.org 0x27D4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:86      LDXI16 RP0,[RP3+0]
.org 0x27D7
    LDI16 RP1,0xFFFF ; ahn8_input2.c:87      LDI16 RP1,0xFFFF
.org 0x27DB
    CMP16 RP0,RP1 ; ahn8_input2.c:88      CMP16 RP0,RP1
.org 0x27DD
    BNE +7 ; ahn8_input2.c:89      BNE L_17
.org 0x27DF
    LDI16 RP0,0x0000 ; ahn8_input2.c:91      LDI16 RP0,0x0000
.org 0x27E3
    JMP 0x3469 ; ahn8_input2.c:92      JMP L_3
.org 0x27E6
    LD16 RP0,[0x823F] ; ahn8_input2.c:95      LD16 RP0,[g_pause_bytes_8]
.org 0x27EA
    OR R0,R1 ; ahn8_input2.c:96      OR R0,R1
.org 0x27EC
    BEQ +17 ; ahn8_input2.c:97      BEQ L_19
.org 0x27EE
    LD16 RP0,[0x823F] ; ahn8_input2.c:99      LD16 RP0,[g_pause_bytes_8]
.org 0x27F2
    MOV16 RP2,RP0 ; ahn8_input2.c:100      MOV16 RP2,RP0
.org 0x27F4
    DEC16 RP0 ; ahn8_input2.c:101      DEC16 RP0
.org 0x27F6
    ST16 [0x823F],RP0 ; ahn8_input2.c:102      ST16 [g_pause_bytes_8+0],RP0
.org 0x27FA
    MOV16 RP0,RP2 ; ahn8_input2.c:103      MOV16 RP0,RP2
.org 0x27FC
    JMP 0x3462 ; ahn8_input2.c:104      JMP L_14
.org 0x27FF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:108      LDXI16 RP0,[RP3+0]
.org 0x2802
    LDI16 RP1,0x00E1 ; ahn8_input2.c:109      LDI16 RP1,0x00E1
.org 0x2806
    CMP16 RP0,RP1 ; ahn8_input2.c:110      CMP16 RP0,RP1
.org 0x2808
    BNE +27 ; ahn8_input2.c:111      BNE L_22
.org 0x280A
    LDI16 RP0,0x0007 ; ahn8_input2.c:113      LDI16 RP0,0x0007
.org 0x280E
    ST16 [0x823F],RP0 ; ahn8_input2.c:114      ST16 [g_pause_bytes_8+0],RP0
.org 0x2812
    LDI16 RP0,0x0000 ; ahn8_input2.c:115      LDI16 RP0,0x0000
.org 0x2816
    ST16 [0x8239],RP0 ; ahn8_input2.c:116      ST16 [g_release_2+0],RP0
.org 0x281A
    LDI16 RP0,0x0000 ; ahn8_input2.c:117      LDI16 RP0,0x0000
.org 0x281E
    ST16 [0x823B],RP0 ; ahn8_input2.c:118      ST16 [g_extended_4+0],RP0
.org 0x2822
    JMP 0x3462 ; ahn8_input2.c:119      JMP L_14
.org 0x2825
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:123      LDXI16 RP0,[RP3+0]
.org 0x2828
    LDI16 RP1,0x00E0 ; ahn8_input2.c:124      LDI16 RP1,0x00E0
.org 0x282C
    CMP16 RP0,RP1 ; ahn8_input2.c:125      CMP16 RP0,RP1
.org 0x282E
    BNE +11 ; ahn8_input2.c:126      BNE L_25
.org 0x2830
    LDI16 RP0,0x0001 ; ahn8_input2.c:128      LDI16 RP0,0x0001
.org 0x2834
    ST16 [0x823B],RP0 ; ahn8_input2.c:129      ST16 [g_extended_4+0],RP0
.org 0x2838
    JMP 0x3462 ; ahn8_input2.c:130      JMP L_14
.org 0x283B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:134      LDXI16 RP0,[RP3+0]
.org 0x283E
    LDI16 RP1,0x00F0 ; ahn8_input2.c:135      LDI16 RP1,0x00F0
.org 0x2842
    CMP16 RP0,RP1 ; ahn8_input2.c:136      CMP16 RP0,RP1
.org 0x2844
    BNE +11 ; ahn8_input2.c:137      BNE L_28
.org 0x2846
    LDI16 RP0,0x0001 ; ahn8_input2.c:139      LDI16 RP0,0x0001
.org 0x284A
    ST16 [0x8239],RP0 ; ahn8_input2.c:140      ST16 [g_release_2+0],RP0
.org 0x284E
    JMP 0x3462 ; ahn8_input2.c:141      JMP L_14
.org 0x2851
    LD16 RP0,[0x823B] ; ahn8_input2.c:145      LD16 RP0,[g_extended_4]
.org 0x2855
    OR R0,R1 ; ahn8_input2.c:146      OR R0,R1
.org 0x2857
    BNE +3 ; ahn8_input2.c:147      BNE +3
.org 0x2859
    JMP 0x29AC ; ahn8_input2.c:148      JMP L_31
.org 0x285C
    LDI16 RP0,0x0000 ; ahn8_input2.c:150      LDI16 RP0,0x0000
.org 0x2860
    ST16 [0x823B],RP0 ; ahn8_input2.c:151      ST16 [g_extended_4+0],RP0
.org 0x2864
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:153      LDXI16 RP0,[RP3+0]
.org 0x2867
    LDI16 RP1,0x0011 ; ahn8_input2.c:154      LDI16 RP1,0x0011
.org 0x286B
    CMP16 RP0,RP1 ; ahn8_input2.c:155      CMP16 RP0,RP1
.org 0x286D
    BNE +43 ; ahn8_input2.c:156      BNE L_34
.org 0x286F
    LD16 RP0,[0x8239] ; ahn8_input2.c:158      LD16 RP0,[g_release_2]
.org 0x2873
    OR R0,R1 ; ahn8_input2.c:159      OR R0,R1
.org 0x2875
    BEQ +13 ; ahn8_input2.c:160      BEQ L_37
.org 0x2877
    LD16 RP0,[0x8243] ; ahn8_input2.c:162      LD16 RP0,[g_mods_12]
.org 0x287B
    ANDI R0,0xEF ; ahn8_input2.c:163      ANDI R0,239
.org 0x287E
    ST16 [0x8243],RP0 ; ahn8_input2.c:164      ST16 [g_mods_12+0],RP0
.org 0x2882
    JR +11 ; ahn8_input2.c:165      JR L_38
.org 0x2884
    LD16 RP0,[0x8243] ; ahn8_input2.c:167      LD16 RP0,[g_mods_12]
.org 0x2888
    ORI R0,0x10 ; ahn8_input2.c:168      ORI R0,16
.org 0x288B
    ST16 [0x8243],RP0 ; ahn8_input2.c:169      ST16 [g_mods_12+0],RP0
.org 0x288F
    LDI16 RP0,0x0000 ; ahn8_input2.c:171      LDI16 RP0,0x0000
.org 0x2893
    ST16 [0x8239],RP0 ; ahn8_input2.c:172      ST16 [g_release_2+0],RP0
.org 0x2897
    JMP 0x3462 ; ahn8_input2.c:173      JMP L_14
.org 0x289A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:177      LDXI16 RP0,[RP3+0]
.org 0x289D
    LDI16 RP1,0x0014 ; ahn8_input2.c:178      LDI16 RP1,0x0014
.org 0x28A1
    CMP16 RP0,RP1 ; ahn8_input2.c:179      CMP16 RP0,RP1
.org 0x28A3
    BNE +43 ; ahn8_input2.c:180      BNE L_39
.org 0x28A5
    LD16 RP0,[0x8239] ; ahn8_input2.c:182      LD16 RP0,[g_release_2]
.org 0x28A9
    OR R0,R1 ; ahn8_input2.c:183      OR R0,R1
.org 0x28AB
    BEQ +13 ; ahn8_input2.c:184      BEQ L_42
.org 0x28AD
    LD16 RP0,[0x8243] ; ahn8_input2.c:186      LD16 RP0,[g_mods_12]
.org 0x28B1
    ANDI R0,0xFB ; ahn8_input2.c:187      ANDI R0,251
.org 0x28B4
    ST16 [0x8243],RP0 ; ahn8_input2.c:188      ST16 [g_mods_12+0],RP0
.org 0x28B8
    JR +11 ; ahn8_input2.c:189      JR L_43
.org 0x28BA
    LD16 RP0,[0x8243] ; ahn8_input2.c:191      LD16 RP0,[g_mods_12]
.org 0x28BE
    ORI R0,0x04 ; ahn8_input2.c:192      ORI R0,4
.org 0x28C1
    ST16 [0x8243],RP0 ; ahn8_input2.c:193      ST16 [g_mods_12+0],RP0
.org 0x28C5
    LDI16 RP0,0x0000 ; ahn8_input2.c:195      LDI16 RP0,0x0000
.org 0x28C9
    ST16 [0x8239],RP0 ; ahn8_input2.c:196      ST16 [g_release_2+0],RP0
.org 0x28CD
    JMP 0x3462 ; ahn8_input2.c:197      JMP L_14
.org 0x28D0
    LD16 RP0,[0x8239] ; ahn8_input2.c:201      LD16 RP0,[g_release_2]
.org 0x28D4
    OR R0,R1 ; ahn8_input2.c:202      OR R0,R1
.org 0x28D6
    BEQ +11 ; ahn8_input2.c:203      BEQ L_44
.org 0x28D8
    LDI16 RP0,0x0000 ; ahn8_input2.c:205      LDI16 RP0,0x0000
.org 0x28DC
    ST16 [0x8239],RP0 ; ahn8_input2.c:206      ST16 [g_release_2+0],RP0
.org 0x28E0
    JMP 0x3462 ; ahn8_input2.c:207      JMP L_14
.org 0x28E3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:211      LDXI16 RP0,[RP3+0]
.org 0x28E6
    LDI16 RP1,0x006B ; ahn8_input2.c:212      LDI16 RP1,0x006B
.org 0x28EA
    CMP16 RP0,RP1 ; ahn8_input2.c:213      CMP16 RP0,RP1
.org 0x28EC
    BNE +7 ; ahn8_input2.c:214      BNE L_47
.org 0x28EE
    LDI16 RP0,0x0101 ; ahn8_input2.c:216      LDI16 RP0,0x0101
.org 0x28F2
    JMP 0x3469 ; ahn8_input2.c:217      JMP L_3
.org 0x28F5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:219      LDXI16 RP0,[RP3+0]
.org 0x28F8
    LDI16 RP1,0x0074 ; ahn8_input2.c:220      LDI16 RP1,0x0074
.org 0x28FC
    CMP16 RP0,RP1 ; ahn8_input2.c:221      CMP16 RP0,RP1
.org 0x28FE
    BNE +7 ; ahn8_input2.c:222      BNE L_49
.org 0x2900
    LDI16 RP0,0x0102 ; ahn8_input2.c:224      LDI16 RP0,0x0102
.org 0x2904
    JMP 0x3469 ; ahn8_input2.c:225      JMP L_3
.org 0x2907
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:228      LDXI16 RP0,[RP3+0]
.org 0x290A
    LDI16 RP1,0x0075 ; ahn8_input2.c:229      LDI16 RP1,0x0075
.org 0x290E
    CMP16 RP0,RP1 ; ahn8_input2.c:230      CMP16 RP0,RP1
.org 0x2910
    BNE +7 ; ahn8_input2.c:231      BNE L_51
.org 0x2912
    LDI16 RP0,0x0103 ; ahn8_input2.c:233      LDI16 RP0,0x0103
.org 0x2916
    JMP 0x3469 ; ahn8_input2.c:234      JMP L_3
.org 0x2919
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:236      LDXI16 RP0,[RP3+0]
.org 0x291C
    LDI16 RP1,0x0072 ; ahn8_input2.c:237      LDI16 RP1,0x0072
.org 0x2920
    CMP16 RP0,RP1 ; ahn8_input2.c:238      CMP16 RP0,RP1
.org 0x2922
    BNE +7 ; ahn8_input2.c:239      BNE L_53
.org 0x2924
    LDI16 RP0,0x0104 ; ahn8_input2.c:241      LDI16 RP0,0x0104
.org 0x2928
    JMP 0x3469 ; ahn8_input2.c:242      JMP L_3
.org 0x292B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:245      LDXI16 RP0,[RP3+0]
.org 0x292E
    LDI16 RP1,0x006C ; ahn8_input2.c:246      LDI16 RP1,0x006C
.org 0x2932
    CMP16 RP0,RP1 ; ahn8_input2.c:247      CMP16 RP0,RP1
.org 0x2934
    BNE +7 ; ahn8_input2.c:248      BNE L_55
.org 0x2936
    LDI16 RP0,0x0105 ; ahn8_input2.c:250      LDI16 RP0,0x0105
.org 0x293A
    JMP 0x3469 ; ahn8_input2.c:251      JMP L_3
.org 0x293D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:253      LDXI16 RP0,[RP3+0]
.org 0x2940
    LDI16 RP1,0x0069 ; ahn8_input2.c:254      LDI16 RP1,0x0069
.org 0x2944
    CMP16 RP0,RP1 ; ahn8_input2.c:255      CMP16 RP0,RP1
.org 0x2946
    BNE +7 ; ahn8_input2.c:256      BNE L_57
.org 0x2948
    LDI16 RP0,0x0106 ; ahn8_input2.c:258      LDI16 RP0,0x0106
.org 0x294C
    JMP 0x3469 ; ahn8_input2.c:259      JMP L_3
.org 0x294F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:262      LDXI16 RP0,[RP3+0]
.org 0x2952
    LDI16 RP1,0x0070 ; ahn8_input2.c:263      LDI16 RP1,0x0070
.org 0x2956
    CMP16 RP0,RP1 ; ahn8_input2.c:264      CMP16 RP0,RP1
.org 0x2958
    BNE +7 ; ahn8_input2.c:265      BNE L_59
.org 0x295A
    LDI16 RP0,0x010B ; ahn8_input2.c:267      LDI16 RP0,0x010B
.org 0x295E
    JMP 0x3469 ; ahn8_input2.c:268      JMP L_3
.org 0x2961
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:270      LDXI16 RP0,[RP3+0]
.org 0x2964
    LDI16 RP1,0x007D ; ahn8_input2.c:271      LDI16 RP1,0x007D
.org 0x2968
    CMP16 RP0,RP1 ; ahn8_input2.c:272      CMP16 RP0,RP1
.org 0x296A
    BNE +7 ; ahn8_input2.c:273      BNE L_61
.org 0x296C
    LDI16 RP0,0x010C ; ahn8_input2.c:275      LDI16 RP0,0x010C
.org 0x2970
    JMP 0x3469 ; ahn8_input2.c:276      JMP L_3
.org 0x2973
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:278      LDXI16 RP0,[RP3+0]
.org 0x2976
    LDI16 RP1,0x007A ; ahn8_input2.c:279      LDI16 RP1,0x007A
.org 0x297A
    CMP16 RP0,RP1 ; ahn8_input2.c:280      CMP16 RP0,RP1
.org 0x297C
    BNE +7 ; ahn8_input2.c:281      BNE L_63
.org 0x297E
    LDI16 RP0,0x010D ; ahn8_input2.c:283      LDI16 RP0,0x010D
.org 0x2982
    JMP 0x3469 ; ahn8_input2.c:284      JMP L_3
.org 0x2985
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:287      LDXI16 RP0,[RP3+0]
.org 0x2988
    LDI16 RP1,0x0071 ; ahn8_input2.c:288      LDI16 RP1,0x0071
.org 0x298C
    CMP16 RP0,RP1 ; ahn8_input2.c:289      CMP16 RP0,RP1
.org 0x298E
    BNE +7 ; ahn8_input2.c:290      BNE L_65
.org 0x2990
    LDI16 RP0,0x0107 ; ahn8_input2.c:292      LDI16 RP0,0x0107
.org 0x2994
    JMP 0x3469 ; ahn8_input2.c:293      JMP L_3
.org 0x2997
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:295      LDXI16 RP0,[RP3+0]
.org 0x299A
    LDI16 RP1,0x005A ; ahn8_input2.c:296      LDI16 RP1,0x005A
.org 0x299E
    CMP16 RP0,RP1 ; ahn8_input2.c:297      CMP16 RP0,RP1
.org 0x29A0
    BNE +7 ; ahn8_input2.c:298      BNE L_67
.org 0x29A2
    LDI16 RP0,0x000A ; ahn8_input2.c:300      LDI16 RP0,0x000A
.org 0x29A6
    JMP 0x3469 ; ahn8_input2.c:301      JMP L_3
.org 0x29A9
    JMP 0x3462 ; ahn8_input2.c:304      JMP L_14
.org 0x29AC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:308      LDXI16 RP0,[RP3+0]
.org 0x29AF
    LDI16 RP1,0x0012 ; ahn8_input2.c:309      LDI16 RP1,0x0012
.org 0x29B3
    CMP16 RP0,RP1 ; ahn8_input2.c:310      CMP16 RP0,RP1
.org 0x29B5
    BEQ +31 ; ahn8_input2.c:311      BEQ L_71
.org 0x29B7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:313      LDXI16 RP0,[RP3+0]
.org 0x29BA
    LDI16 RP1,0x0059 ; ahn8_input2.c:314      LDI16 RP1,0x0059
.org 0x29BE
    CMP16 RP0,RP1 ; ahn8_input2.c:315      CMP16 RP0,RP1
.org 0x29C0
    LDI16 RP0,0x0001 ; ahn8_input2.c:316      LDI16 RP0,1
.org 0x29C4
    BEQ +4 ; ahn8_input2.c:317      BEQ +4
.org 0x29C6
    LDI16 RP0,0x0000 ; ahn8_input2.c:318      LDI16 RP0,0
.org 0x29CA
    OR R0,R1 ; ahn8_input2.c:319      OR R0,R1
.org 0x29CC
    LDI16 RP0,0x0000 ; ahn8_input2.c:320      LDI16 RP0,0
.org 0x29D0
    BEQ +2 ; ahn8_input2.c:321      BEQ +2
.org 0x29D2
    INC16 RP0 ; ahn8_input2.c:322      INC16 RP0
.org 0x29D4
    JR +4 ; ahn8_input2.c:323      JR L_72
.org 0x29D6
    LDI16 RP0,0x0001 ; ahn8_input2.c:325      LDI16 RP0,1
.org 0x29DA
    OR R0,R1 ; ahn8_input2.c:327      OR R0,R1
.org 0x29DC
    BEQ +85 ; ahn8_input2.c:328      BEQ L_69
.org 0x29DE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:331      LDXI16 RP0,[RP3+0]
.org 0x29E1
    LDI16 RP1,0x0012 ; ahn8_input2.c:332      LDI16 RP1,0x0012
.org 0x29E5
    CMP16 RP0,RP1 ; ahn8_input2.c:333      CMP16 RP0,RP1
.org 0x29E7
    BNE +6 ; ahn8_input2.c:334      BNE L_74
.org 0x29E9
    LDI16 RP0,0x0001 ; ahn8_input2.c:336      LDI16 RP0,0x0001
.org 0x29ED
    JR +4 ; ahn8_input2.c:337      JR L_75
.org 0x29EF
    LDI16 RP0,0x0002 ; ahn8_input2.c:339      LDI16 RP0,0x0002
.org 0x29F3
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:341      STXI16 [RP3+2],RP0
.org 0x29F6
    LD16 RP0,[0x8239] ; ahn8_input2.c:342      LD16 RP0,[g_release_2]
.org 0x29FA
    OR R0,R1 ; ahn8_input2.c:343      OR R0,R1
.org 0x29FC
    BEQ +27 ; ahn8_input2.c:344      BEQ L_76
.org 0x29FE
    LD16 RP0,[0x8237] ; ahn8_input2.c:346      LD16 RP0,[g_shift_0]
.org 0x2A02
    PUSH16 RP0 ; ahn8_input2.c:347      PUSH16 RP0
.org 0x2A04
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:348      LDXI16 RP0,[RP3+2]
.org 0x2A07
    NOT R0 ; ahn8_input2.c:349      NOT R0
.org 0x2A09
    NOT R1 ; ahn8_input2.c:350      NOT R1
.org 0x2A0B
    MOV16 RP1,RP0 ; ahn8_input2.c:351      MOV16 RP1,RP0
.org 0x2A0D
    POP16 RP0 ; ahn8_input2.c:352      POP16 RP0
.org 0x2A0F
    AND R0,R2 ; ahn8_input2.c:353      AND R0,R2
.org 0x2A11
    AND R1,R3 ; ahn8_input2.c:354      AND R1,R3
.org 0x2A13
    ST16 [0x8237],RP0 ; ahn8_input2.c:355      ST16 [g_shift_0+0],RP0
.org 0x2A17
    JR +15 ; ahn8_input2.c:356      JR L_77
.org 0x2A19
    LD16 RP0,[0x8237] ; ahn8_input2.c:358      LD16 RP0,[g_shift_0]
.org 0x2A1D
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:359      LDXI16 RP1,[RP3+2]
.org 0x2A20
    OR R0,R2 ; ahn8_input2.c:360      OR R0,R2
.org 0x2A22
    OR R1,R3 ; ahn8_input2.c:361      OR R1,R3
.org 0x2A24
    ST16 [0x8237],RP0 ; ahn8_input2.c:362      ST16 [g_shift_0+0],RP0
.org 0x2A28
    LDI16 RP0,0x0000 ; ahn8_input2.c:365      LDI16 RP0,0x0000
.org 0x2A2C
    ST16 [0x8239],RP0 ; ahn8_input2.c:366      ST16 [g_release_2+0],RP0
.org 0x2A30
    JMP 0x3462 ; ahn8_input2.c:367      JMP L_14
.org 0x2A33
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:371      LDXI16 RP0,[RP3+0]
.org 0x2A36
    LDI16 RP1,0x0014 ; ahn8_input2.c:372      LDI16 RP1,0x0014
.org 0x2A3A
    CMP16 RP0,RP1 ; ahn8_input2.c:373      CMP16 RP0,RP1
.org 0x2A3C
    BEQ +31 ; ahn8_input2.c:374      BEQ L_80
.org 0x2A3E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:376      LDXI16 RP0,[RP3+0]
.org 0x2A41
    LDI16 RP1,0x0011 ; ahn8_input2.c:377      LDI16 RP1,0x0011
.org 0x2A45
    CMP16 RP0,RP1 ; ahn8_input2.c:378      CMP16 RP0,RP1
.org 0x2A47
    LDI16 RP0,0x0001 ; ahn8_input2.c:379      LDI16 RP0,1
.org 0x2A4B
    BEQ +4 ; ahn8_input2.c:380      BEQ +4
.org 0x2A4D
    LDI16 RP0,0x0000 ; ahn8_input2.c:381      LDI16 RP0,0
.org 0x2A51
    OR R0,R1 ; ahn8_input2.c:382      OR R0,R1
.org 0x2A53
    LDI16 RP0,0x0000 ; ahn8_input2.c:383      LDI16 RP0,0
.org 0x2A57
    BEQ +2 ; ahn8_input2.c:384      BEQ +2
.org 0x2A59
    INC16 RP0 ; ahn8_input2.c:385      INC16 RP0
.org 0x2A5B
    JR +4 ; ahn8_input2.c:386      JR L_81
.org 0x2A5D
    LDI16 RP0,0x0001 ; ahn8_input2.c:388      LDI16 RP0,1
.org 0x2A61
    OR R0,R1 ; ahn8_input2.c:390      OR R0,R1
.org 0x2A63
    BEQ +85 ; ahn8_input2.c:391      BEQ L_78
.org 0x2A65
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:393      LDXI16 RP0,[RP3+0]
.org 0x2A68
    LDI16 RP1,0x0014 ; ahn8_input2.c:394      LDI16 RP1,0x0014
.org 0x2A6C
    CMP16 RP0,RP1 ; ahn8_input2.c:395      CMP16 RP0,RP1
.org 0x2A6E
    BNE +6 ; ahn8_input2.c:396      BNE L_83
.org 0x2A70
    LDI16 RP0,0x0004 ; ahn8_input2.c:398      LDI16 RP0,0x0004
.org 0x2A74
    JR +4 ; ahn8_input2.c:399      JR L_84
.org 0x2A76
    LDI16 RP0,0x0008 ; ahn8_input2.c:401      LDI16 RP0,0x0008
.org 0x2A7A
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:403      STXI16 [RP3+2],RP0
.org 0x2A7D
    LD16 RP0,[0x8239] ; ahn8_input2.c:404      LD16 RP0,[g_release_2]
.org 0x2A81
    OR R0,R1 ; ahn8_input2.c:405      OR R0,R1
.org 0x2A83
    BEQ +27 ; ahn8_input2.c:406      BEQ L_85
.org 0x2A85
    LD16 RP0,[0x8243] ; ahn8_input2.c:408      LD16 RP0,[g_mods_12]
.org 0x2A89
    PUSH16 RP0 ; ahn8_input2.c:409      PUSH16 RP0
.org 0x2A8B
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:410      LDXI16 RP0,[RP3+2]
.org 0x2A8E
    NOT R0 ; ahn8_input2.c:411      NOT R0
.org 0x2A90
    NOT R1 ; ahn8_input2.c:412      NOT R1
.org 0x2A92
    MOV16 RP1,RP0 ; ahn8_input2.c:413      MOV16 RP1,RP0
.org 0x2A94
    POP16 RP0 ; ahn8_input2.c:414      POP16 RP0
.org 0x2A96
    AND R0,R2 ; ahn8_input2.c:415      AND R0,R2
.org 0x2A98
    AND R1,R3 ; ahn8_input2.c:416      AND R1,R3
.org 0x2A9A
    ST16 [0x8243],RP0 ; ahn8_input2.c:417      ST16 [g_mods_12+0],RP0
.org 0x2A9E
    JR +15 ; ahn8_input2.c:418      JR L_86
.org 0x2AA0
    LD16 RP0,[0x8243] ; ahn8_input2.c:420      LD16 RP0,[g_mods_12]
.org 0x2AA4
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:421      LDXI16 RP1,[RP3+2]
.org 0x2AA7
    OR R0,R2 ; ahn8_input2.c:422      OR R0,R2
.org 0x2AA9
    OR R1,R3 ; ahn8_input2.c:423      OR R1,R3
.org 0x2AAB
    ST16 [0x8243],RP0 ; ahn8_input2.c:424      ST16 [g_mods_12+0],RP0
.org 0x2AAF
    LDI16 RP0,0x0000 ; ahn8_input2.c:426      LDI16 RP0,0x0000
.org 0x2AB3
    ST16 [0x8239],RP0 ; ahn8_input2.c:427      ST16 [g_release_2+0],RP0
.org 0x2AB7
    JMP 0x3462 ; ahn8_input2.c:428      JMP L_14
.org 0x2ABA
    LD16 RP0,[0x8239] ; ahn8_input2.c:432      LD16 RP0,[g_release_2]
.org 0x2ABE
    OR R0,R1 ; ahn8_input2.c:433      OR R0,R1
.org 0x2AC0
    BEQ +11 ; ahn8_input2.c:434      BEQ L_87
.org 0x2AC2
    LDI16 RP0,0x0000 ; ahn8_input2.c:436      LDI16 RP0,0x0000
.org 0x2AC6
    ST16 [0x8239],RP0 ; ahn8_input2.c:437      ST16 [g_release_2+0],RP0
.org 0x2ACA
    JMP 0x3462 ; ahn8_input2.c:438      JMP L_14
.org 0x2ACD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:442      LDXI16 RP0,[RP3+0]
.org 0x2AD0
    LDI16 RP1,0x0058 ; ahn8_input2.c:443      LDI16 RP1,0x0058
.org 0x2AD4
    CMP16 RP0,RP1 ; ahn8_input2.c:444      CMP16 RP0,RP1
.org 0x2AD6
    BNE +21 ; ahn8_input2.c:445      BNE L_90
.org 0x2AD8
    LD16 RP0,[0x823D] ; ahn8_input2.c:447      LD16 RP0,[g_caps_6]
.org 0x2ADC
    OR R0,R1 ; ahn8_input2.c:448      OR R0,R1
.org 0x2ADE
    LDI16 RP0,0x0000 ; ahn8_input2.c:449      LDI16 RP0,0
.org 0x2AE2
    BNE +2 ; ahn8_input2.c:450      BNE +2
.org 0x2AE4
    INC16 RP0 ; ahn8_input2.c:451      INC16 RP0
.org 0x2AE6
    ST16 [0x823D],RP0 ; ahn8_input2.c:452      ST16 [g_caps_6+0],RP0
.org 0x2AEA
    JMP 0x3462 ; ahn8_input2.c:453      JMP L_14
.org 0x2AED
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:457      LDXI16 RP0,[RP3+0]
.org 0x2AF0
    LDI16 RP1,0x0005 ; ahn8_input2.c:458      LDI16 RP1,0x0005
.org 0x2AF4
    CMP16 RP0,RP1 ; ahn8_input2.c:459      CMP16 RP0,RP1
.org 0x2AF6
    BNE +7 ; ahn8_input2.c:460      BNE L_93
.org 0x2AF8
    LDI16 RP0,0x0109 ; ahn8_input2.c:462      LDI16 RP0,0x0109
.org 0x2AFC
    JMP 0x3469 ; ahn8_input2.c:463      JMP L_3
.org 0x2AFF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:465      LDXI16 RP0,[RP3+0]
.org 0x2B02
    LDI16 RP1,0x0004 ; ahn8_input2.c:466      LDI16 RP1,0x0004
.org 0x2B06
    CMP16 RP0,RP1 ; ahn8_input2.c:467      CMP16 RP0,RP1
.org 0x2B08
    BNE +7 ; ahn8_input2.c:468      BNE L_95
.org 0x2B0A
    LDI16 RP0,0x010A ; ahn8_input2.c:470      LDI16 RP0,0x010A
.org 0x2B0E
    JMP 0x3469 ; ahn8_input2.c:471      JMP L_3
.org 0x2B11
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:474      LDXI16 RP0,[RP3+0]
.org 0x2B14
    LDI16 RP1,0x0006 ; ahn8_input2.c:475      LDI16 RP1,0x0006
.org 0x2B18
    CMP16 RP0,RP1 ; ahn8_input2.c:476      CMP16 RP0,RP1
.org 0x2B1A
    BNE +7 ; ahn8_input2.c:477      BNE L_97
.org 0x2B1C
    LDI16 RP0,0x0108 ; ahn8_input2.c:479      LDI16 RP0,0x0108
.org 0x2B20
    JMP 0x3469 ; ahn8_input2.c:480      JMP L_3
.org 0x2B23
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:483      LDXI16 RP0,[RP3+0]
.org 0x2B26
    LDI16 RP1,0x000D ; ahn8_input2.c:484      LDI16 RP1,0x000D
.org 0x2B2A
    CMP16 RP0,RP1 ; ahn8_input2.c:485      CMP16 RP0,RP1
.org 0x2B2C
    BNE +7 ; ahn8_input2.c:486      BNE L_99
.org 0x2B2E
    LDI16 RP0,0x0009 ; ahn8_input2.c:488      LDI16 RP0,0x0009
.org 0x2B32
    JMP 0x3469 ; ahn8_input2.c:489      JMP L_3
.org 0x2B35
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:492      LDXI16 RP0,[RP3+0]
.org 0x2B38
    LDI16 RP1,0x005A ; ahn8_input2.c:493      LDI16 RP1,0x005A
.org 0x2B3C
    CMP16 RP0,RP1 ; ahn8_input2.c:494      CMP16 RP0,RP1
.org 0x2B3E
    BNE +7 ; ahn8_input2.c:495      BNE L_101
.org 0x2B40
    LDI16 RP0,0x000A ; ahn8_input2.c:497      LDI16 RP0,0x000A
.org 0x2B44
    JMP 0x3469 ; ahn8_input2.c:498      JMP L_3
.org 0x2B47
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:501      LDXI16 RP0,[RP3+0]
.org 0x2B4A
    LDI16 RP1,0x0066 ; ahn8_input2.c:502      LDI16 RP1,0x0066
.org 0x2B4E
    CMP16 RP0,RP1 ; ahn8_input2.c:503      CMP16 RP0,RP1
.org 0x2B50
    BNE +7 ; ahn8_input2.c:504      BNE L_103
.org 0x2B52
    LDI16 RP0,0x0008 ; ahn8_input2.c:506      LDI16 RP0,0x0008
.org 0x2B56
    JMP 0x3469 ; ahn8_input2.c:507      JMP L_3
.org 0x2B59
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:510      LDXI16 RP0,[RP3+0]
.org 0x2B5C
    LDI16 RP1,0x0076 ; ahn8_input2.c:511      LDI16 RP1,0x0076
.org 0x2B60
    CMP16 RP0,RP1 ; ahn8_input2.c:512      CMP16 RP0,RP1
.org 0x2B62
    BNE +7 ; ahn8_input2.c:513      BNE L_105
.org 0x2B64
    LDI16 RP0,0x001B ; ahn8_input2.c:515      LDI16 RP0,0x001B
.org 0x2B68
    JMP 0x3469 ; ahn8_input2.c:516      JMP L_3
.org 0x2B6B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:519      LDXI16 RP0,[RP3+0]
.org 0x2B6E
    LDI16 RP1,0x0080 ; ahn8_input2.c:520      LDI16 RP1,0x0080
.org 0x2B72
    CMP16 RP0,RP1 ; ahn8_input2.c:521      CMP16 RP0,RP1
.org 0x2B74
    BLO +3 ; ahn8_input2.c:522      BLO L_107
.org 0x2B76
    JMP 0x3462 ; ahn8_input2.c:524      JMP L_14
.org 0x2B79
    LDI16 RP0,0x8249 ; ahn8_input2.c:527      LDI16 RP0,g_normal_18
.org 0x2B7D
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:528      LDXI16 RP1,[RP3+0]
.org 0x2B80
    ADD16 RP0,RP1 ; ahn8_input2.c:529      ADD16 RP0,RP1
.org 0x2B82
    LDX R0,[RP0] ; ahn8_input2.c:530      LDX R0,[RP0]
.org 0x2B84
    LDI R1,0x00 ; ahn8_input2.c:531      LDI R1,0
.org 0x2B87
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:532      STXI16 [RP3+2],RP0
.org 0x2B8A
    LD16 RP0,[0x8241] ; ahn8_input2.c:534      LD16 RP0,[g_layout_10]
.org 0x2B8E
    LDI16 RP1,0x0002 ; ahn8_input2.c:535      LDI16 RP1,0x0002
.org 0x2B92
    CMP16 RP0,RP1 ; ahn8_input2.c:536      CMP16 RP0,RP1
.org 0x2B94
    BNE +58 ; ahn8_input2.c:537      BNE L_111
.org 0x2B96
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:539      LDXI16 RP0,[RP3+0]
.org 0x2B99
    LDI16 RP1,0x001A ; ahn8_input2.c:540      LDI16 RP1,0x001A
.org 0x2B9D
    CMP16 RP0,RP1 ; ahn8_input2.c:541      CMP16 RP0,RP1
.org 0x2B9F
    BEQ +31 ; ahn8_input2.c:542      BEQ L_113
.org 0x2BA1
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:544      LDXI16 RP0,[RP3+0]
.org 0x2BA4
    LDI16 RP1,0x0035 ; ahn8_input2.c:545      LDI16 RP1,0x0035
.org 0x2BA8
    CMP16 RP0,RP1 ; ahn8_input2.c:546      CMP16 RP0,RP1
.org 0x2BAA
    LDI16 RP0,0x0001 ; ahn8_input2.c:547      LDI16 RP0,1
.org 0x2BAE
    BEQ +4 ; ahn8_input2.c:548      BEQ +4
.org 0x2BB0
    LDI16 RP0,0x0000 ; ahn8_input2.c:549      LDI16 RP0,0
.org 0x2BB4
    OR R0,R1 ; ahn8_input2.c:550      OR R0,R1
.org 0x2BB6
    LDI16 RP0,0x0000 ; ahn8_input2.c:551      LDI16 RP0,0
.org 0x2BBA
    BEQ +2 ; ahn8_input2.c:552      BEQ +2
.org 0x2BBC
    INC16 RP0 ; ahn8_input2.c:553      INC16 RP0
.org 0x2BBE
    JR +4 ; ahn8_input2.c:554      JR L_114
.org 0x2BC0
    LDI16 RP0,0x0001 ; ahn8_input2.c:556      LDI16 RP0,1
.org 0x2BC4
    OR R0,R1 ; ahn8_input2.c:558      OR R0,R1
.org 0x2BC6
    LDI16 RP0,0x0000 ; ahn8_input2.c:559      LDI16 RP0,0
.org 0x2BCA
    BEQ +2 ; ahn8_input2.c:560      BEQ +2
.org 0x2BCC
    INC16 RP0 ; ahn8_input2.c:561      INC16 RP0
.org 0x2BCE
    JR +4 ; ahn8_input2.c:562      JR L_112
.org 0x2BD0
    LDI16 RP0,0x0000 ; ahn8_input2.c:564      LDI16 RP0,0
.org 0x2BD4
    OR R0,R1 ; ahn8_input2.c:566      OR R0,R1
.org 0x2BD6
    BEQ +24 ; ahn8_input2.c:567      BEQ L_109
.org 0x2BD8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:569      LDXI16 RP0,[RP3+0]
.org 0x2BDB
    LDI16 RP1,0x001A ; ahn8_input2.c:570      LDI16 RP1,0x001A
.org 0x2BDF
    CMP16 RP0,RP1 ; ahn8_input2.c:571      CMP16 RP0,RP1
.org 0x2BE1
    BNE +6 ; ahn8_input2.c:572      BNE L_115
.org 0x2BE3
    LDI16 RP0,0x0079 ; ahn8_input2.c:574      LDI16 RP0,0x0079
.org 0x2BE7
    JR +4 ; ahn8_input2.c:575      JR L_116
.org 0x2BE9
    LDI16 RP0,0x007A ; ahn8_input2.c:577      LDI16 RP0,0x007A
.org 0x2BED
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:579      STXI16 [RP3+2],RP0
.org 0x2BF0
    LD16 RP0,[0x8241] ; ahn8_input2.c:582      LD16 RP0,[g_layout_10]
.org 0x2BF4
    LDI16 RP1,0x0001 ; ahn8_input2.c:583      LDI16 RP1,0x0001
.org 0x2BF8
    CMP16 RP0,RP1 ; ahn8_input2.c:584      CMP16 RP0,RP1
.org 0x2BFA
    BEQ +3 ; ahn8_input2.c:585      BEQ +3
.org 0x2BFC
    JMP 0x2ED9 ; ahn8_input2.c:586      JMP L_117
.org 0x2BFF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:588      LDXI16 RP0,[RP3+0]
.org 0x2C02
    LDI16 RP1,0x004C ; ahn8_input2.c:589      LDI16 RP1,0x004C
.org 0x2C06
    CMP16 RP0,RP1 ; ahn8_input2.c:590      CMP16 RP0,RP1
.org 0x2C08
    BNE +41 ; ahn8_input2.c:591      BNE L_120
.org 0x2C0A
    LD16 RP0,[0x8237] ; ahn8_input2.c:593      LD16 RP0,[g_shift_0]
.org 0x2C0E
    LDI16 RP1,0x0000 ; ahn8_input2.c:594      LDI16 RP1,0x0000
.org 0x2C12
    CMP16 RP0,RP1 ; ahn8_input2.c:595      CMP16 RP0,RP1
.org 0x2C14
    LDI16 RP0,0x0001 ; ahn8_input2.c:596      LDI16 RP0,1
.org 0x2C18
    BNE +4 ; ahn8_input2.c:597      BNE +4
.org 0x2C1A
    LDI16 RP0,0x0000 ; ahn8_input2.c:598      LDI16 RP0,0
.org 0x2C1E
    LD16 RP1,[0x823D] ; ahn8_input2.c:599      LD16 RP1,[g_caps_6]
.org 0x2C22
    CMP16 RP0,RP1 ; ahn8_input2.c:600      CMP16 RP0,RP1
.org 0x2C24
    BEQ +6 ; ahn8_input2.c:601      BEQ L_122
.org 0x2C26
    LDI16 RP0,0x00D1 ; ahn8_input2.c:603      LDI16 RP0,0x00D1
.org 0x2C2A
    JR +4 ; ahn8_input2.c:604      JR L_123
.org 0x2C2C
    LDI16 RP0,0x00F1 ; ahn8_input2.c:606      LDI16 RP0,0x00F1
.org 0x2C30
    JMP 0x3469 ; ahn8_input2.c:608      JMP L_3
.org 0x2C33
    LD16 RP0,[0x8243] ; ahn8_input2.c:611      LD16 RP0,[g_mods_12]
.org 0x2C37
    ANDI R0,0x10 ; ahn8_input2.c:612      ANDI R0,16
.org 0x2C3A
    LDI R1,0x00 ; ahn8_input2.c:613      LDI R1,0
.org 0x2C3D
    OR R0,R1 ; ahn8_input2.c:614      OR R0,R1
.org 0x2C3F
    BNE +3 ; ahn8_input2.c:615      BNE +3
.org 0x2C41
    JMP 0x2CD4 ; ahn8_input2.c:616      JMP L_124
.org 0x2C44
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:618      LDXI16 RP0,[RP3+0]
.org 0x2C47
    LDI16 RP1,0x001E ; ahn8_input2.c:619      LDI16 RP1,0x001E
.org 0x2C4B
    CMP16 RP0,RP1 ; ahn8_input2.c:620      CMP16 RP0,RP1
.org 0x2C4D
    BNE +7 ; ahn8_input2.c:621      BNE L_127
.org 0x2C4F
    LDI16 RP0,0x0040 ; ahn8_input2.c:623      LDI16 RP0,0x0040
.org 0x2C53
    JMP 0x3469 ; ahn8_input2.c:624      JMP L_3
.org 0x2C56
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:626      LDXI16 RP0,[RP3+0]
.org 0x2C59
    LDI16 RP1,0x0026 ; ahn8_input2.c:627      LDI16 RP1,0x0026
.org 0x2C5D
    CMP16 RP0,RP1 ; ahn8_input2.c:628      CMP16 RP0,RP1
.org 0x2C5F
    BNE +7 ; ahn8_input2.c:629      BNE L_129
.org 0x2C61
    LDI16 RP0,0x0023 ; ahn8_input2.c:631      LDI16 RP0,0x0023
.org 0x2C65
    JMP 0x3469 ; ahn8_input2.c:632      JMP L_3
.org 0x2C68
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:634      LDXI16 RP0,[RP3+0]
.org 0x2C6B
    LDI16 RP1,0x0025 ; ahn8_input2.c:635      LDI16 RP1,0x0025
.org 0x2C6F
    CMP16 RP0,RP1 ; ahn8_input2.c:636      CMP16 RP0,RP1
.org 0x2C71
    BNE +7 ; ahn8_input2.c:637      BNE L_131
.org 0x2C73
    LDI16 RP0,0x007E ; ahn8_input2.c:639      LDI16 RP0,0x007E
.org 0x2C77
    JMP 0x3469 ; ahn8_input2.c:640      JMP L_3
.org 0x2C7A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:643      LDXI16 RP0,[RP3+0]
.org 0x2C7D
    LDI16 RP1,0x000E ; ahn8_input2.c:644      LDI16 RP1,0x000E
.org 0x2C81
    CMP16 RP0,RP1 ; ahn8_input2.c:645      CMP16 RP0,RP1
.org 0x2C83
    BNE +7 ; ahn8_input2.c:646      BNE L_133
.org 0x2C85
    LDI16 RP0,0x005C ; ahn8_input2.c:648      LDI16 RP0,0x005C
.org 0x2C89
    JMP 0x3469 ; ahn8_input2.c:649      JMP L_3
.org 0x2C8C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:651      LDXI16 RP0,[RP3+0]
.org 0x2C8F
    LDI16 RP1,0x0054 ; ahn8_input2.c:652      LDI16 RP1,0x0054
.org 0x2C93
    CMP16 RP0,RP1 ; ahn8_input2.c:653      CMP16 RP0,RP1
.org 0x2C95
    BNE +7 ; ahn8_input2.c:654      BNE L_135
.org 0x2C97
    LDI16 RP0,0x005B ; ahn8_input2.c:656      LDI16 RP0,0x005B
.org 0x2C9B
    JMP 0x3469 ; ahn8_input2.c:657      JMP L_3
.org 0x2C9E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:659      LDXI16 RP0,[RP3+0]
.org 0x2CA1
    LDI16 RP1,0x005B ; ahn8_input2.c:660      LDI16 RP1,0x005B
.org 0x2CA5
    CMP16 RP0,RP1 ; ahn8_input2.c:661      CMP16 RP0,RP1
.org 0x2CA7
    BNE +7 ; ahn8_input2.c:662      BNE L_137
.org 0x2CA9
    LDI16 RP0,0x005D ; ahn8_input2.c:664      LDI16 RP0,0x005D
.org 0x2CAD
    JMP 0x3469 ; ahn8_input2.c:665      JMP L_3
.org 0x2CB0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:667      LDXI16 RP0,[RP3+0]
.org 0x2CB3
    LDI16 RP1,0x0052 ; ahn8_input2.c:668      LDI16 RP1,0x0052
.org 0x2CB7
    CMP16 RP0,RP1 ; ahn8_input2.c:669      CMP16 RP0,RP1
.org 0x2CB9
    BNE +7 ; ahn8_input2.c:670      BNE L_139
.org 0x2CBB
    LDI16 RP0,0x007B ; ahn8_input2.c:672      LDI16 RP0,0x007B
.org 0x2CBF
    JMP 0x3469 ; ahn8_input2.c:673      JMP L_3
.org 0x2CC2
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:675      LDXI16 RP0,[RP3+0]
.org 0x2CC5
    LDI16 RP1,0x005D ; ahn8_input2.c:676      LDI16 RP1,0x005D
.org 0x2CC9
    CMP16 RP0,RP1 ; ahn8_input2.c:677      CMP16 RP0,RP1
.org 0x2CCB
    BNE +7 ; ahn8_input2.c:678      BNE L_141
.org 0x2CCD
    LDI16 RP0,0x007D ; ahn8_input2.c:680      LDI16 RP0,0x007D
.org 0x2CD1
    JMP 0x3469 ; ahn8_input2.c:681      JMP L_3
.org 0x2CD4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:686      LDXI16 RP0,[RP3+0]
.org 0x2CD7
    LDI16 RP1,0x0052 ; ahn8_input2.c:687      LDI16 RP1,0x0052
.org 0x2CDB
    CMP16 RP0,RP1 ; ahn8_input2.c:688      CMP16 RP0,RP1
.org 0x2CDD
    BNE +25 ; ahn8_input2.c:689      BNE L_143
.org 0x2CDF
    LD16 RP0,[0x8237] ; ahn8_input2.c:691      LD16 RP0,[g_shift_0]
.org 0x2CE3
    OR R0,R1 ; ahn8_input2.c:692      OR R0,R1
.org 0x2CE5
    BEQ +6 ; ahn8_input2.c:693      BEQ L_146
.org 0x2CE7
    LDI16 RP0,0x0002 ; ahn8_input2.c:695      LDI16 RP0,0x0002
.org 0x2CEB
    JR +4 ; ahn8_input2.c:696      JR L_147
.org 0x2CED
    LDI16 RP0,0x0001 ; ahn8_input2.c:698      LDI16 RP0,0x0001
.org 0x2CF1
    ST16 [0x8245],RP0 ; ahn8_input2.c:700      ST16 [g_dead_14+0],RP0
.org 0x2CF5
    JMP 0x3462 ; ahn8_input2.c:701      JMP L_14
.org 0x2CF8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:705      LDXI16 RP0,[RP3+0]
.org 0x2CFB
    LDI16 RP1,0x0054 ; ahn8_input2.c:706      LDI16 RP1,0x0054
.org 0x2CFF
    CMP16 RP0,RP1 ; ahn8_input2.c:707      CMP16 RP0,RP1
.org 0x2D01
    BNE +25 ; ahn8_input2.c:708      BNE L_148
.org 0x2D03
    LD16 RP0,[0x8237] ; ahn8_input2.c:710      LD16 RP0,[g_shift_0]
.org 0x2D07
    OR R0,R1 ; ahn8_input2.c:711      OR R0,R1
.org 0x2D09
    BEQ +6 ; ahn8_input2.c:712      BEQ L_151
.org 0x2D0B
    LDI16 RP0,0x0003 ; ahn8_input2.c:714      LDI16 RP0,0x0003
.org 0x2D0F
    JR +4 ; ahn8_input2.c:715      JR L_152
.org 0x2D11
    LDI16 RP0,0x0004 ; ahn8_input2.c:717      LDI16 RP0,0x0004
.org 0x2D15
    ST16 [0x8245],RP0 ; ahn8_input2.c:719      ST16 [g_dead_14+0],RP0
.org 0x2D19
    JMP 0x3462 ; ahn8_input2.c:720      JMP L_14
.org 0x2D1C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:724      LDXI16 RP0,[RP3+0]
.org 0x2D1F
    LDI16 RP1,0x005D ; ahn8_input2.c:725      LDI16 RP1,0x005D
.org 0x2D23
    CMP16 RP0,RP1 ; ahn8_input2.c:726      CMP16 RP0,RP1
.org 0x2D25
    BNE +41 ; ahn8_input2.c:727      BNE L_153
.org 0x2D27
    LD16 RP0,[0x8237] ; ahn8_input2.c:729      LD16 RP0,[g_shift_0]
.org 0x2D2B
    LDI16 RP1,0x0000 ; ahn8_input2.c:730      LDI16 RP1,0x0000
.org 0x2D2F
    CMP16 RP0,RP1 ; ahn8_input2.c:731      CMP16 RP0,RP1
.org 0x2D31
    LDI16 RP0,0x0001 ; ahn8_input2.c:732      LDI16 RP0,1
.org 0x2D35
    BNE +4 ; ahn8_input2.c:733      BNE +4
.org 0x2D37
    LDI16 RP0,0x0000 ; ahn8_input2.c:734      LDI16 RP0,0
.org 0x2D3B
    LD16 RP1,[0x823D] ; ahn8_input2.c:735      LD16 RP1,[g_caps_6]
.org 0x2D3F
    CMP16 RP0,RP1 ; ahn8_input2.c:736      CMP16 RP0,RP1
.org 0x2D41
    BEQ +6 ; ahn8_input2.c:737      BEQ L_155
.org 0x2D43
    LDI16 RP0,0x00C7 ; ahn8_input2.c:739      LDI16 RP0,0x00C7
.org 0x2D47
    JR +4 ; ahn8_input2.c:740      JR L_156
.org 0x2D49
    LDI16 RP0,0x00E7 ; ahn8_input2.c:742      LDI16 RP0,0x00E7
.org 0x2D4D
    JMP 0x3469 ; ahn8_input2.c:744      JMP L_3
.org 0x2D50
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:747      LDXI16 RP0,[RP3+0]
.org 0x2D53
    LDI16 RP1,0x000E ; ahn8_input2.c:748      LDI16 RP1,0x000E
.org 0x2D57
    CMP16 RP0,RP1 ; ahn8_input2.c:749      CMP16 RP0,RP1
.org 0x2D59
    BNE +21 ; ahn8_input2.c:750      BNE L_157
.org 0x2D5B
    LD16 RP0,[0x8237] ; ahn8_input2.c:752      LD16 RP0,[g_shift_0]
.org 0x2D5F
    OR R0,R1 ; ahn8_input2.c:753      OR R0,R1
.org 0x2D61
    BEQ +6 ; ahn8_input2.c:754      BEQ L_159
.org 0x2D63
    LDI16 RP0,0x00AA ; ahn8_input2.c:756      LDI16 RP0,0x00AA
.org 0x2D67
    JR +4 ; ahn8_input2.c:757      JR L_160
.org 0x2D69
    LDI16 RP0,0x00BA ; ahn8_input2.c:759      LDI16 RP0,0x00BA
.org 0x2D6D
    JMP 0x3469 ; ahn8_input2.c:761      JMP L_3
.org 0x2D70
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:764      LDXI16 RP0,[RP3+0]
.org 0x2D73
    LDI16 RP1,0x004E ; ahn8_input2.c:765      LDI16 RP1,0x004E
.org 0x2D77
    CMP16 RP0,RP1 ; ahn8_input2.c:766      CMP16 RP0,RP1
.org 0x2D79
    BNE +21 ; ahn8_input2.c:767      BNE L_161
.org 0x2D7B
    LD16 RP0,[0x8237] ; ahn8_input2.c:769      LD16 RP0,[g_shift_0]
.org 0x2D7F
    OR R0,R1 ; ahn8_input2.c:770      OR R0,R1
.org 0x2D81
    BEQ +6 ; ahn8_input2.c:771      BEQ L_163
.org 0x2D83
    LDI16 RP0,0x003F ; ahn8_input2.c:773      LDI16 RP0,0x003F
.org 0x2D87
    JR +4 ; ahn8_input2.c:774      JR L_164
.org 0x2D89
    LDI16 RP0,0x0027 ; ahn8_input2.c:776      LDI16 RP0,0x0027
.org 0x2D8D
    JMP 0x3469 ; ahn8_input2.c:778      JMP L_3
.org 0x2D90
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:781      LDXI16 RP0,[RP3+0]
.org 0x2D93
    LDI16 RP1,0x0055 ; ahn8_input2.c:782      LDI16 RP1,0x0055
.org 0x2D97
    CMP16 RP0,RP1 ; ahn8_input2.c:783      CMP16 RP0,RP1
.org 0x2D99
    BNE +21 ; ahn8_input2.c:784      BNE L_165
.org 0x2D9B
    LD16 RP0,[0x8237] ; ahn8_input2.c:786      LD16 RP0,[g_shift_0]
.org 0x2D9F
    OR R0,R1 ; ahn8_input2.c:787      OR R0,R1
.org 0x2DA1
    BEQ +6 ; ahn8_input2.c:788      BEQ L_167
.org 0x2DA3
    LDI16 RP0,0x00BF ; ahn8_input2.c:790      LDI16 RP0,0x00BF
.org 0x2DA7
    JR +4 ; ahn8_input2.c:791      JR L_168
.org 0x2DA9
    LDI16 RP0,0x00A1 ; ahn8_input2.c:793      LDI16 RP0,0x00A1
.org 0x2DAD
    JMP 0x3469 ; ahn8_input2.c:795      JMP L_3
.org 0x2DB0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:798      LDXI16 RP0,[RP3+0]
.org 0x2DB3
    LDI16 RP1,0x005B ; ahn8_input2.c:799      LDI16 RP1,0x005B
.org 0x2DB7
    CMP16 RP0,RP1 ; ahn8_input2.c:800      CMP16 RP0,RP1
.org 0x2DB9
    BNE +21 ; ahn8_input2.c:801      BNE L_169
.org 0x2DBB
    LD16 RP0,[0x8237] ; ahn8_input2.c:803      LD16 RP0,[g_shift_0]
.org 0x2DBF
    OR R0,R1 ; ahn8_input2.c:804      OR R0,R1
.org 0x2DC1
    BEQ +6 ; ahn8_input2.c:805      BEQ L_171
.org 0x2DC3
    LDI16 RP0,0x002A ; ahn8_input2.c:807      LDI16 RP0,0x002A
.org 0x2DC7
    JR +4 ; ahn8_input2.c:808      JR L_172
.org 0x2DC9
    LDI16 RP0,0x002B ; ahn8_input2.c:810      LDI16 RP0,0x002B
.org 0x2DCD
    JMP 0x3469 ; ahn8_input2.c:812      JMP L_3
.org 0x2DD0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:815      LDXI16 RP0,[RP3+0]
.org 0x2DD3
    LDI16 RP1,0x0041 ; ahn8_input2.c:816      LDI16 RP1,0x0041
.org 0x2DD7
    CMP16 RP0,RP1 ; ahn8_input2.c:817      CMP16 RP0,RP1
.org 0x2DD9
    BNE +21 ; ahn8_input2.c:818      BNE L_173
.org 0x2DDB
    LD16 RP0,[0x8237] ; ahn8_input2.c:820      LD16 RP0,[g_shift_0]
.org 0x2DDF
    OR R0,R1 ; ahn8_input2.c:821      OR R0,R1
.org 0x2DE1
    BEQ +6 ; ahn8_input2.c:822      BEQ L_175
.org 0x2DE3
    LDI16 RP0,0x003B ; ahn8_input2.c:824      LDI16 RP0,0x003B
.org 0x2DE7
    JR +4 ; ahn8_input2.c:825      JR L_176
.org 0x2DE9
    LDI16 RP0,0x002C ; ahn8_input2.c:827      LDI16 RP0,0x002C
.org 0x2DED
    JMP 0x3469 ; ahn8_input2.c:829      JMP L_3
.org 0x2DF0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:832      LDXI16 RP0,[RP3+0]
.org 0x2DF3
    LDI16 RP1,0x0049 ; ahn8_input2.c:833      LDI16 RP1,0x0049
.org 0x2DF7
    CMP16 RP0,RP1 ; ahn8_input2.c:834      CMP16 RP0,RP1
.org 0x2DF9
    BNE +21 ; ahn8_input2.c:835      BNE L_177
.org 0x2DFB
    LD16 RP0,[0x8237] ; ahn8_input2.c:837      LD16 RP0,[g_shift_0]
.org 0x2DFF
    OR R0,R1 ; ahn8_input2.c:838      OR R0,R1
.org 0x2E01
    BEQ +6 ; ahn8_input2.c:839      BEQ L_179
.org 0x2E03
    LDI16 RP0,0x003A ; ahn8_input2.c:841      LDI16 RP0,0x003A
.org 0x2E07
    JR +4 ; ahn8_input2.c:842      JR L_180
.org 0x2E09
    LDI16 RP0,0x002E ; ahn8_input2.c:844      LDI16 RP0,0x002E
.org 0x2E0D
    JMP 0x3469 ; ahn8_input2.c:846      JMP L_3
.org 0x2E10
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:849      LDXI16 RP0,[RP3+0]
.org 0x2E13
    LDI16 RP1,0x004A ; ahn8_input2.c:850      LDI16 RP1,0x004A
.org 0x2E17
    CMP16 RP0,RP1 ; ahn8_input2.c:851      CMP16 RP0,RP1
.org 0x2E19
    BNE +21 ; ahn8_input2.c:852      BNE L_181
.org 0x2E1B
    LD16 RP0,[0x8237] ; ahn8_input2.c:854      LD16 RP0,[g_shift_0]
.org 0x2E1F
    OR R0,R1 ; ahn8_input2.c:855      OR R0,R1
.org 0x2E21
    BEQ +6 ; ahn8_input2.c:856      BEQ L_183
.org 0x2E23
    LDI16 RP0,0x005F ; ahn8_input2.c:858      LDI16 RP0,0x005F
.org 0x2E27
    JR +4 ; ahn8_input2.c:859      JR L_184
.org 0x2E29
    LDI16 RP0,0x002D ; ahn8_input2.c:861      LDI16 RP0,0x002D
.org 0x2E2D
    JMP 0x3469 ; ahn8_input2.c:863      JMP L_3
.org 0x2E30
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:866      LDXI16 RP0,[RP3+0]
.org 0x2E33
    LDI16 RP1,0x0061 ; ahn8_input2.c:867      LDI16 RP1,0x0061
.org 0x2E37
    CMP16 RP0,RP1 ; ahn8_input2.c:868      CMP16 RP0,RP1
.org 0x2E39
    BNE +21 ; ahn8_input2.c:869      BNE L_185
.org 0x2E3B
    LD16 RP0,[0x8237] ; ahn8_input2.c:871      LD16 RP0,[g_shift_0]
.org 0x2E3F
    OR R0,R1 ; ahn8_input2.c:872      OR R0,R1
.org 0x2E41
    BEQ +6 ; ahn8_input2.c:873      BEQ L_187
.org 0x2E43
    LDI16 RP0,0x003E ; ahn8_input2.c:875      LDI16 RP0,0x003E
.org 0x2E47
    JR +4 ; ahn8_input2.c:876      JR L_188
.org 0x2E49
    LDI16 RP0,0x003C ; ahn8_input2.c:878      LDI16 RP0,0x003C
.org 0x2E4D
    JMP 0x3469 ; ahn8_input2.c:880      JMP L_3
.org 0x2E50
    LD16 RP0,[0x8237] ; ahn8_input2.c:883      LD16 RP0,[g_shift_0]
.org 0x2E54
    OR R0,R1 ; ahn8_input2.c:884      OR R0,R1
.org 0x2E56
    BNE +3 ; ahn8_input2.c:885      BNE +3
.org 0x2E58
    JMP 0x2ED9 ; ahn8_input2.c:886      JMP L_189
.org 0x2E5B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:888      LDXI16 RP0,[RP3+0]
.org 0x2E5E
    LDI16 RP1,0x001E ; ahn8_input2.c:889      LDI16 RP1,0x001E
.org 0x2E62
    CMP16 RP0,RP1 ; ahn8_input2.c:890      CMP16 RP0,RP1
.org 0x2E64
    BNE +7 ; ahn8_input2.c:891      BNE L_192
.org 0x2E66
    LDI16 RP0,0x0022 ; ahn8_input2.c:893      LDI16 RP0,0x0022
.org 0x2E6A
    JMP 0x3469 ; ahn8_input2.c:894      JMP L_3
.org 0x2E6D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:896      LDXI16 RP0,[RP3+0]
.org 0x2E70
    LDI16 RP1,0x0026 ; ahn8_input2.c:897      LDI16 RP1,0x0026
.org 0x2E74
    CMP16 RP0,RP1 ; ahn8_input2.c:898      CMP16 RP0,RP1
.org 0x2E76
    BNE +7 ; ahn8_input2.c:899      BNE L_194
.org 0x2E78
    LDI16 RP0,0x00B7 ; ahn8_input2.c:901      LDI16 RP0,0x00B7
.org 0x2E7C
    JMP 0x3469 ; ahn8_input2.c:902      JMP L_3
.org 0x2E7F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:905      LDXI16 RP0,[RP3+0]
.org 0x2E82
    LDI16 RP1,0x0036 ; ahn8_input2.c:906      LDI16 RP1,0x0036
.org 0x2E86
    CMP16 RP0,RP1 ; ahn8_input2.c:907      CMP16 RP0,RP1
.org 0x2E88
    BNE +7 ; ahn8_input2.c:908      BNE L_196
.org 0x2E8A
    LDI16 RP0,0x0026 ; ahn8_input2.c:910      LDI16 RP0,0x0026
.org 0x2E8E
    JMP 0x3469 ; ahn8_input2.c:911      JMP L_3
.org 0x2E91
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:913      LDXI16 RP0,[RP3+0]
.org 0x2E94
    LDI16 RP1,0x003D ; ahn8_input2.c:914      LDI16 RP1,0x003D
.org 0x2E98
    CMP16 RP0,RP1 ; ahn8_input2.c:915      CMP16 RP0,RP1
.org 0x2E9A
    BNE +7 ; ahn8_input2.c:916      BNE L_198
.org 0x2E9C
    LDI16 RP0,0x002F ; ahn8_input2.c:918      LDI16 RP0,0x002F
.org 0x2EA0
    JMP 0x3469 ; ahn8_input2.c:919      JMP L_3
.org 0x2EA3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:921      LDXI16 RP0,[RP3+0]
.org 0x2EA6
    LDI16 RP1,0x003E ; ahn8_input2.c:922      LDI16 RP1,0x003E
.org 0x2EAA
    CMP16 RP0,RP1 ; ahn8_input2.c:923      CMP16 RP0,RP1
.org 0x2EAC
    BNE +7 ; ahn8_input2.c:924      BNE L_200
.org 0x2EAE
    LDI16 RP0,0x0028 ; ahn8_input2.c:926      LDI16 RP0,0x0028
.org 0x2EB2
    JMP 0x3469 ; ahn8_input2.c:927      JMP L_3
.org 0x2EB5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:930      LDXI16 RP0,[RP3+0]
.org 0x2EB8
    LDI16 RP1,0x0046 ; ahn8_input2.c:931      LDI16 RP1,0x0046
.org 0x2EBC
    CMP16 RP0,RP1 ; ahn8_input2.c:932      CMP16 RP0,RP1
.org 0x2EBE
    BNE +7 ; ahn8_input2.c:933      BNE L_202
.org 0x2EC0
    LDI16 RP0,0x0029 ; ahn8_input2.c:935      LDI16 RP0,0x0029
.org 0x2EC4
    JMP 0x3469 ; ahn8_input2.c:936      JMP L_3
.org 0x2EC7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:938      LDXI16 RP0,[RP3+0]
.org 0x2ECA
    LDI16 RP1,0x0045 ; ahn8_input2.c:939      LDI16 RP1,0x0045
.org 0x2ECE
    CMP16 RP0,RP1 ; ahn8_input2.c:940      CMP16 RP0,RP1
.org 0x2ED0
    BNE +7 ; ahn8_input2.c:941      BNE L_204
.org 0x2ED2
    LDI16 RP0,0x003D ; ahn8_input2.c:943      LDI16 RP0,0x003D
.org 0x2ED6
    JMP 0x3469 ; ahn8_input2.c:944      JMP L_3
.org 0x2ED9
    LD16 RP0,[0x8241] ; ahn8_input2.c:951      LD16 RP0,[g_layout_10]
.org 0x2EDD
    LDI16 RP1,0x0002 ; ahn8_input2.c:952      LDI16 RP1,0x0002
.org 0x2EE1
    CMP16 RP0,RP1 ; ahn8_input2.c:953      CMP16 RP0,RP1
.org 0x2EE3
    BEQ +3 ; ahn8_input2.c:954      BEQ +3
.org 0x2EE5
    JMP 0x3025 ; ahn8_input2.c:955      JMP L_206
.org 0x2EE8
    LDI16 RP0,0x0000 ; ahn8_input2.c:957      LDI16 RP0,0x0000
.org 0x2EEC
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:958      STXI16 [RP3+6],RP0
.org 0x2EEF
    LDI16 RP0,0x0000 ; ahn8_input2.c:960      LDI16 RP0,0x0000
.org 0x2EF3
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:961      STXI16 [RP3+8],RP0
.org 0x2EF6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:964      LDXI16 RP0,[RP3+0]
.org 0x2EF9
    LDI16 RP1,0x0061 ; ahn8_input2.c:965      LDI16 RP1,0x0061
.org 0x2EFD
    CMP16 RP0,RP1 ; ahn8_input2.c:966      CMP16 RP0,RP1
.org 0x2EFF
    BNE +14 ; ahn8_input2.c:967      BNE L_211
.org 0x2F01
    LDI16 RP0,0x00ED ; ahn8_input2.c:969      LDI16 RP0,0x00ED
.org 0x2F05
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:970      STXI16 [RP3+6],RP0
.org 0x2F08
    LDI16 RP0,0x00CD ; ahn8_input2.c:971      LDI16 RP0,0x00CD
.org 0x2F0C
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:972      STXI16 [RP3+8],RP0
.org 0x2F0F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:976      LDXI16 RP0,[RP3+0]
.org 0x2F12
    LDI16 RP1,0x000E ; ahn8_input2.c:977      LDI16 RP1,0x000E
.org 0x2F16
    CMP16 RP0,RP1 ; ahn8_input2.c:978      CMP16 RP0,RP1
.org 0x2F18
    BNE +21 ; ahn8_input2.c:979      BNE L_214
.org 0x2F1A
    LD16 RP0,[0x8237] ; ahn8_input2.c:981      LD16 RP0,[g_shift_0]
.org 0x2F1E
    OR R0,R1 ; ahn8_input2.c:982      OR R0,R1
.org 0x2F20
    BEQ +6 ; ahn8_input2.c:983      BEQ L_216
.org 0x2F22
    LDI16 RP0,0x00A7 ; ahn8_input2.c:985      LDI16 RP0,0x00A7
.org 0x2F26
    JR +4 ; ahn8_input2.c:986      JR L_217
.org 0x2F28
    LDI16 RP0,0x0030 ; ahn8_input2.c:988      LDI16 RP0,0x0030
.org 0x2F2C
    JMP 0x3469 ; ahn8_input2.c:990      JMP L_3
.org 0x2F2F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:993      LDXI16 RP0,[RP3+0]
.org 0x2F32
    LDI16 RP1,0x0045 ; ahn8_input2.c:994      LDI16 RP1,0x0045
.org 0x2F36
    CMP16 RP0,RP1 ; ahn8_input2.c:995      CMP16 RP0,RP1
.org 0x2F38
    BNE +14 ; ahn8_input2.c:996      BNE L_218
.org 0x2F3A
    LDI16 RP0,0x00F6 ; ahn8_input2.c:998      LDI16 RP0,0x00F6
.org 0x2F3E
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:999      STXI16 [RP3+6],RP0
.org 0x2F41
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1000      LDI16 RP0,0x00D6
.org 0x2F45
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1001      STXI16 [RP3+8],RP0
.org 0x2F48
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1005      LDXI16 RP0,[RP3+0]
.org 0x2F4B
    LDI16 RP1,0x004E ; ahn8_input2.c:1006      LDI16 RP1,0x004E
.org 0x2F4F
    CMP16 RP0,RP1 ; ahn8_input2.c:1007      CMP16 RP0,RP1
.org 0x2F51
    BNE +14 ; ahn8_input2.c:1008      BNE L_221
.org 0x2F53
    LDI16 RP0,0x00FC ; ahn8_input2.c:1010      LDI16 RP0,0x00FC
.org 0x2F57
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1011      STXI16 [RP3+6],RP0
.org 0x2F5A
    LDI16 RP0,0x00DC ; ahn8_input2.c:1012      LDI16 RP0,0x00DC
.org 0x2F5E
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1013      STXI16 [RP3+8],RP0
.org 0x2F61
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1017      LDXI16 RP0,[RP3+0]
.org 0x2F64
    LDI16 RP1,0x0055 ; ahn8_input2.c:1018      LDI16 RP1,0x0055
.org 0x2F68
    CMP16 RP0,RP1 ; ahn8_input2.c:1019      CMP16 RP0,RP1
.org 0x2F6A
    BNE +14 ; ahn8_input2.c:1020      BNE L_224
.org 0x2F6C
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1022      LDI16 RP0,0x00F3
.org 0x2F70
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1023      STXI16 [RP3+6],RP0
.org 0x2F73
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1024      LDI16 RP0,0x00D3
.org 0x2F77
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1025      STXI16 [RP3+8],RP0
.org 0x2F7A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1029      LDXI16 RP0,[RP3+0]
.org 0x2F7D
    LDI16 RP1,0x0054 ; ahn8_input2.c:1030      LDI16 RP1,0x0054
.org 0x2F81
    CMP16 RP0,RP1 ; ahn8_input2.c:1031      CMP16 RP0,RP1
.org 0x2F83
    BNE +14 ; ahn8_input2.c:1032      BNE L_227
.org 0x2F85
    LDI16 RP0,0x0081 ; ahn8_input2.c:1034      LDI16 RP0,0x0081
.org 0x2F89
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1035      STXI16 [RP3+6],RP0
.org 0x2F8C
    LDI16 RP0,0x0080 ; ahn8_input2.c:1036      LDI16 RP0,0x0080
.org 0x2F90
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1037      STXI16 [RP3+8],RP0
.org 0x2F93
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1041      LDXI16 RP0,[RP3+0]
.org 0x2F96
    LDI16 RP1,0x005B ; ahn8_input2.c:1042      LDI16 RP1,0x005B
.org 0x2F9A
    CMP16 RP0,RP1 ; ahn8_input2.c:1043      CMP16 RP0,RP1
.org 0x2F9C
    BNE +14 ; ahn8_input2.c:1044      BNE L_230
.org 0x2F9E
    LDI16 RP0,0x00FA ; ahn8_input2.c:1046      LDI16 RP0,0x00FA
.org 0x2FA2
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1047      STXI16 [RP3+6],RP0
.org 0x2FA5
    LDI16 RP0,0x00DA ; ahn8_input2.c:1048      LDI16 RP0,0x00DA
.org 0x2FA9
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1049      STXI16 [RP3+8],RP0
.org 0x2FAC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1053      LDXI16 RP0,[RP3+0]
.org 0x2FAF
    LDI16 RP1,0x004C ; ahn8_input2.c:1054      LDI16 RP1,0x004C
.org 0x2FB3
    CMP16 RP0,RP1 ; ahn8_input2.c:1055      CMP16 RP0,RP1
.org 0x2FB5
    BNE +14 ; ahn8_input2.c:1056      BNE L_233
.org 0x2FB7
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1058      LDI16 RP0,0x00E9
.org 0x2FBB
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1059      STXI16 [RP3+6],RP0
.org 0x2FBE
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1060      LDI16 RP0,0x00C9
.org 0x2FC2
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1061      STXI16 [RP3+8],RP0
.org 0x2FC5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1065      LDXI16 RP0,[RP3+0]
.org 0x2FC8
    LDI16 RP1,0x0052 ; ahn8_input2.c:1066      LDI16 RP1,0x0052
.org 0x2FCC
    CMP16 RP0,RP1 ; ahn8_input2.c:1067      CMP16 RP0,RP1
.org 0x2FCE
    BNE +14 ; ahn8_input2.c:1068      BNE L_236
.org 0x2FD0
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1070      LDI16 RP0,0x00E1
.org 0x2FD4
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1071      STXI16 [RP3+6],RP0
.org 0x2FD7
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1072      LDI16 RP0,0x00C1
.org 0x2FDB
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1073      STXI16 [RP3+8],RP0
.org 0x2FDE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1077      LDXI16 RP0,[RP3+0]
.org 0x2FE1
    LDI16 RP1,0x005D ; ahn8_input2.c:1078      LDI16 RP1,0x005D
.org 0x2FE5
    CMP16 RP0,RP1 ; ahn8_input2.c:1079      CMP16 RP0,RP1
.org 0x2FE7
    BNE +14 ; ahn8_input2.c:1080      BNE L_239
.org 0x2FE9
    LDI16 RP0,0x0083 ; ahn8_input2.c:1082      LDI16 RP0,0x0083
.org 0x2FED
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1083      STXI16 [RP3+6],RP0
.org 0x2FF0
    LDI16 RP0,0x0082 ; ahn8_input2.c:1084      LDI16 RP0,0x0082
.org 0x2FF4
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1085      STXI16 [RP3+8],RP0
.org 0x2FF7
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1089      LDXI16 RP0,[RP3+6]
.org 0x2FFA
    OR R0,R1 ; ahn8_input2.c:1090      OR R0,R1
.org 0x2FFC
    BEQ +39 ; ahn8_input2.c:1091      BEQ L_242
.org 0x2FFE
    LD16 RP0,[0x8237] ; ahn8_input2.c:1093      LD16 RP0,[g_shift_0]
.org 0x3002
    LDI16 RP1,0x0000 ; ahn8_input2.c:1094      LDI16 RP1,0x0000
.org 0x3006
    CMP16 RP0,RP1 ; ahn8_input2.c:1095      CMP16 RP0,RP1
.org 0x3008
    LDI16 RP0,0x0001 ; ahn8_input2.c:1096      LDI16 RP0,1
.org 0x300C
    BNE +4 ; ahn8_input2.c:1097      BNE +4
.org 0x300E
    LDI16 RP0,0x0000 ; ahn8_input2.c:1098      LDI16 RP0,0
.org 0x3012
    LD16 RP1,[0x823D] ; ahn8_input2.c:1099      LD16 RP1,[g_caps_6]
.org 0x3016
    CMP16 RP0,RP1 ; ahn8_input2.c:1100      CMP16 RP0,RP1
.org 0x3018
    BEQ +5 ; ahn8_input2.c:1101      BEQ L_244
.org 0x301A
    LDXI16 RP0,[RP3+8] ; ahn8_input2.c:1103      LDXI16 RP0,[RP3+8]
.org 0x301D
    JR +3 ; ahn8_input2.c:1104      JR L_245
.org 0x301F
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1106      LDXI16 RP0,[RP3+6]
.org 0x3022
    JMP 0x3469 ; ahn8_input2.c:1108      JMP L_3
.org 0x3025
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1113      LDXI16 RP0,[RP3+2]
.org 0x3028
    LDI16 RP1,0x0061 ; ahn8_input2.c:1114      LDI16 RP1,0x0061
.org 0x302C
    CMP16 RP0,RP1 ; ahn8_input2.c:1115      CMP16 RP0,RP1
.org 0x302E
    BLO +31 ; ahn8_input2.c:1116      BLO L_248
.org 0x3030
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1118      LDXI16 RP0,[RP3+2]
.org 0x3033
    LDI16 RP1,0x007A ; ahn8_input2.c:1119      LDI16 RP1,0x007A
.org 0x3037
    CMP16 RP0,RP1 ; ahn8_input2.c:1120      CMP16 RP0,RP1
.org 0x3039
    LDI16 RP0,0x0001 ; ahn8_input2.c:1121      LDI16 RP0,1
.org 0x303D
    BLS +4 ; ahn8_input2.c:1122      BLS +4
.org 0x303F
    LDI16 RP0,0x0000 ; ahn8_input2.c:1123      LDI16 RP0,0
.org 0x3043
    OR R0,R1 ; ahn8_input2.c:1124      OR R0,R1
.org 0x3045
    LDI16 RP0,0x0000 ; ahn8_input2.c:1125      LDI16 RP0,0
.org 0x3049
    BEQ +2 ; ahn8_input2.c:1126      BEQ +2
.org 0x304B
    INC16 RP0 ; ahn8_input2.c:1127      INC16 RP0
.org 0x304D
    JR +4 ; ahn8_input2.c:1128      JR L_249
.org 0x304F
    LDI16 RP0,0x0000 ; ahn8_input2.c:1130      LDI16 RP0,0
.org 0x3053
    OR R0,R1 ; ahn8_input2.c:1132      OR R0,R1
.org 0x3055
    BEQ +42 ; ahn8_input2.c:1133      BEQ L_246
.org 0x3057
    LD16 RP0,[0x8237] ; ahn8_input2.c:1135      LD16 RP0,[g_shift_0]
.org 0x305B
    LDI16 RP1,0x0000 ; ahn8_input2.c:1136      LDI16 RP1,0x0000
.org 0x305F
    CMP16 RP0,RP1 ; ahn8_input2.c:1137      CMP16 RP0,RP1
.org 0x3061
    LDI16 RP0,0x0001 ; ahn8_input2.c:1138      LDI16 RP0,1
.org 0x3065
    BNE +4 ; ahn8_input2.c:1139      BNE +4
.org 0x3067
    LDI16 RP0,0x0000 ; ahn8_input2.c:1140      LDI16 RP0,0
.org 0x306B
    LD16 RP1,[0x823D] ; ahn8_input2.c:1141      LD16 RP1,[g_caps_6]
.org 0x306F
    CMP16 RP0,RP1 ; ahn8_input2.c:1142      CMP16 RP0,RP1
.org 0x3071
    BEQ +12 ; ahn8_input2.c:1143      BEQ L_251
.org 0x3073
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1145      LDXI16 RP0,[RP3+2]
.org 0x3076
    LDI16 RP1,0x0020 ; ahn8_input2.c:1146      LDI16 RP1,0x0020
.org 0x307A
    SUB16 RP0,RP1 ; ahn8_input2.c:1147      SUB16 RP0,RP1
.org 0x307C
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1148      STXI16 [RP3+2],RP0
.org 0x307F
    JR +25 ; ahn8_input2.c:1151      JR L_247
.org 0x3081
    LD16 RP0,[0x8237] ; ahn8_input2.c:1154      LD16 RP0,[g_shift_0]
.org 0x3085
    OR R0,R1 ; ahn8_input2.c:1155      OR R0,R1
.org 0x3087
    BEQ +17 ; ahn8_input2.c:1156      BEQ L_253
.org 0x3089
    LDI16 RP0,0x82C9 ; ahn8_input2.c:1158      LDI16 RP0,g_upper_146
.org 0x308D
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:1159      LDXI16 RP1,[RP3+0]
.org 0x3090
    ADD16 RP0,RP1 ; ahn8_input2.c:1160      ADD16 RP0,RP1
.org 0x3092
    LDX R0,[RP0] ; ahn8_input2.c:1161      LDX R0,[RP0]
.org 0x3094
    LDI R1,0x00 ; ahn8_input2.c:1162      LDI R1,0
.org 0x3097
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1163      STXI16 [RP3+2],RP0
.org 0x309A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1167      LDXI16 RP0,[RP3+2]
.org 0x309D
    OR R0,R1 ; ahn8_input2.c:1168      OR R0,R1
.org 0x309F
    BEQ +16 ; ahn8_input2.c:1169      BEQ L_257
.org 0x30A1
    LD16 RP0,[0x8245] ; ahn8_input2.c:1171      LD16 RP0,[g_dead_14]
.org 0x30A5
    OR R0,R1 ; ahn8_input2.c:1172      OR R0,R1
.org 0x30A7
    LDI16 RP0,0x0000 ; ahn8_input2.c:1173      LDI16 RP0,0
.org 0x30AB
    BEQ +2 ; ahn8_input2.c:1174      BEQ +2
.org 0x30AD
    INC16 RP0 ; ahn8_input2.c:1175      INC16 RP0
.org 0x30AF
    JR +4 ; ahn8_input2.c:1176      JR L_258
.org 0x30B1
    LDI16 RP0,0x0000 ; ahn8_input2.c:1178      LDI16 RP0,0
.org 0x30B5
    OR R0,R1 ; ahn8_input2.c:1180      OR R0,R1
.org 0x30B7
    BNE +3 ; ahn8_input2.c:1181      BNE +3
.org 0x30B9
    JMP 0x3456 ; ahn8_input2.c:1182      JMP L_255
.org 0x30BC
    LD16 RP0,[0x8245] ; ahn8_input2.c:1184      LD16 RP0,[g_dead_14]
.org 0x30C0
    STXI16 [RP3+4],RP0 ; ahn8_input2.c:1185      STXI16 [RP3+4],RP0
.org 0x30C3
    LDI16 RP0,0x0000 ; ahn8_input2.c:1186      LDI16 RP0,0x0000
.org 0x30C7
    ST16 [0x8245],RP0 ; ahn8_input2.c:1187      ST16 [g_dead_14+0],RP0
.org 0x30CB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1189      LDXI16 RP0,[RP3+2]
.org 0x30CE
    LDI16 RP1,0x0020 ; ahn8_input2.c:1190      LDI16 RP1,0x0020
.org 0x30D2
    CMP16 RP0,RP1 ; ahn8_input2.c:1191      CMP16 RP0,RP1
.org 0x30D4
    BNE +58 ; ahn8_input2.c:1192      BNE L_260
.org 0x30D6
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1194      LDXI16 RP0,[RP3+4]
.org 0x30D9
    LDI16 RP1,0x0001 ; ahn8_input2.c:1195      LDI16 RP1,0x0001
.org 0x30DD
    CMP16 RP0,RP1 ; ahn8_input2.c:1196      CMP16 RP0,RP1
.org 0x30DF
    BNE +6 ; ahn8_input2.c:1197      BNE L_262
.org 0x30E1
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1199      LDI16 RP0,0x00B4
.org 0x30E5
    JR +38 ; ahn8_input2.c:1200      JR L_263
.org 0x30E7
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1202      LDXI16 RP0,[RP3+4]
.org 0x30EA
    LDI16 RP1,0x0002 ; ahn8_input2.c:1203      LDI16 RP1,0x0002
.org 0x30EE
    CMP16 RP0,RP1 ; ahn8_input2.c:1204      CMP16 RP0,RP1
.org 0x30F0
    BNE +6 ; ahn8_input2.c:1205      BNE L_264
.org 0x30F2
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1207      LDI16 RP0,0x00A8
.org 0x30F6
    JR +21 ; ahn8_input2.c:1208      JR L_265
.org 0x30F8
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1210      LDXI16 RP0,[RP3+4]
.org 0x30FB
    LDI16 RP1,0x0003 ; ahn8_input2.c:1211      LDI16 RP1,0x0003
.org 0x30FF
    CMP16 RP0,RP1 ; ahn8_input2.c:1212      CMP16 RP0,RP1
.org 0x3101
    BNE +6 ; ahn8_input2.c:1213      BNE L_266
.org 0x3103
    LDI16 RP0,0x005E ; ahn8_input2.c:1215      LDI16 RP0,0x005E
.org 0x3107
    JR +4 ; ahn8_input2.c:1216      JR L_267
.org 0x3109
    LDI16 RP0,0x0060 ; ahn8_input2.c:1218      LDI16 RP0,0x0060
.org 0x310D
    JMP 0x3469 ; ahn8_input2.c:1222      JMP L_3
.org 0x3110
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1225      LDXI16 RP0,[RP3+4]
.org 0x3113
    LDI16 RP1,0x0001 ; ahn8_input2.c:1226      LDI16 RP1,0x0001
.org 0x3117
    CMP16 RP0,RP1 ; ahn8_input2.c:1227      CMP16 RP0,RP1
.org 0x3119
    BEQ +3 ; ahn8_input2.c:1228      BEQ +3
.org 0x311B
    JMP 0x31D2 ; ahn8_input2.c:1229      JMP L_268
.org 0x311E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1231      LDXI16 RP0,[RP3+2]
.org 0x3121
    LDI16 RP1,0x0061 ; ahn8_input2.c:1232      LDI16 RP1,0x0061
.org 0x3125
    CMP16 RP0,RP1 ; ahn8_input2.c:1233      CMP16 RP0,RP1
.org 0x3127
    BNE +7 ; ahn8_input2.c:1234      BNE L_271
.org 0x3129
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1236      LDI16 RP0,0x00E1
.org 0x312D
    JMP 0x3469 ; ahn8_input2.c:1237      JMP L_3
.org 0x3130
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1239      LDXI16 RP0,[RP3+2]
.org 0x3133
    LDI16 RP1,0x0065 ; ahn8_input2.c:1240      LDI16 RP1,0x0065
.org 0x3137
    CMP16 RP0,RP1 ; ahn8_input2.c:1241      CMP16 RP0,RP1
.org 0x3139
    BNE +7 ; ahn8_input2.c:1242      BNE L_273
.org 0x313B
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1244      LDI16 RP0,0x00E9
.org 0x313F
    JMP 0x3469 ; ahn8_input2.c:1245      JMP L_3
.org 0x3142
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1247      LDXI16 RP0,[RP3+2]
.org 0x3145
    LDI16 RP1,0x0069 ; ahn8_input2.c:1248      LDI16 RP1,0x0069
.org 0x3149
    CMP16 RP0,RP1 ; ahn8_input2.c:1249      CMP16 RP0,RP1
.org 0x314B
    BNE +7 ; ahn8_input2.c:1250      BNE L_275
.org 0x314D
    LDI16 RP0,0x00ED ; ahn8_input2.c:1252      LDI16 RP0,0x00ED
.org 0x3151
    JMP 0x3469 ; ahn8_input2.c:1253      JMP L_3
.org 0x3154
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1255      LDXI16 RP0,[RP3+2]
.org 0x3157
    LDI16 RP1,0x006F ; ahn8_input2.c:1256      LDI16 RP1,0x006F
.org 0x315B
    CMP16 RP0,RP1 ; ahn8_input2.c:1257      CMP16 RP0,RP1
.org 0x315D
    BNE +7 ; ahn8_input2.c:1258      BNE L_277
.org 0x315F
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1260      LDI16 RP0,0x00F3
.org 0x3163
    JMP 0x3469 ; ahn8_input2.c:1261      JMP L_3
.org 0x3166
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1263      LDXI16 RP0,[RP3+2]
.org 0x3169
    LDI16 RP1,0x0075 ; ahn8_input2.c:1264      LDI16 RP1,0x0075
.org 0x316D
    CMP16 RP0,RP1 ; ahn8_input2.c:1265      CMP16 RP0,RP1
.org 0x316F
    BNE +7 ; ahn8_input2.c:1266      BNE L_279
.org 0x3171
    LDI16 RP0,0x00FA ; ahn8_input2.c:1268      LDI16 RP0,0x00FA
.org 0x3175
    JMP 0x3469 ; ahn8_input2.c:1269      JMP L_3
.org 0x3178
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1272      LDXI16 RP0,[RP3+2]
.org 0x317B
    LDI16 RP1,0x0041 ; ahn8_input2.c:1273      LDI16 RP1,0x0041
.org 0x317F
    CMP16 RP0,RP1 ; ahn8_input2.c:1274      CMP16 RP0,RP1
.org 0x3181
    BNE +7 ; ahn8_input2.c:1275      BNE L_281
.org 0x3183
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1277      LDI16 RP0,0x00C1
.org 0x3187
    JMP 0x3469 ; ahn8_input2.c:1278      JMP L_3
.org 0x318A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1280      LDXI16 RP0,[RP3+2]
.org 0x318D
    LDI16 RP1,0x0045 ; ahn8_input2.c:1281      LDI16 RP1,0x0045
.org 0x3191
    CMP16 RP0,RP1 ; ahn8_input2.c:1282      CMP16 RP0,RP1
.org 0x3193
    BNE +7 ; ahn8_input2.c:1283      BNE L_283
.org 0x3195
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1285      LDI16 RP0,0x00C9
.org 0x3199
    JMP 0x3469 ; ahn8_input2.c:1286      JMP L_3
.org 0x319C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1288      LDXI16 RP0,[RP3+2]
.org 0x319F
    LDI16 RP1,0x0049 ; ahn8_input2.c:1289      LDI16 RP1,0x0049
.org 0x31A3
    CMP16 RP0,RP1 ; ahn8_input2.c:1290      CMP16 RP0,RP1
.org 0x31A5
    BNE +7 ; ahn8_input2.c:1291      BNE L_285
.org 0x31A7
    LDI16 RP0,0x00CD ; ahn8_input2.c:1293      LDI16 RP0,0x00CD
.org 0x31AB
    JMP 0x3469 ; ahn8_input2.c:1294      JMP L_3
.org 0x31AE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1296      LDXI16 RP0,[RP3+2]
.org 0x31B1
    LDI16 RP1,0x004F ; ahn8_input2.c:1297      LDI16 RP1,0x004F
.org 0x31B5
    CMP16 RP0,RP1 ; ahn8_input2.c:1298      CMP16 RP0,RP1
.org 0x31B7
    BNE +7 ; ahn8_input2.c:1299      BNE L_287
.org 0x31B9
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1301      LDI16 RP0,0x00D3
.org 0x31BD
    JMP 0x3469 ; ahn8_input2.c:1302      JMP L_3
.org 0x31C0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1304      LDXI16 RP0,[RP3+2]
.org 0x31C3
    LDI16 RP1,0x0055 ; ahn8_input2.c:1305      LDI16 RP1,0x0055
.org 0x31C7
    CMP16 RP0,RP1 ; ahn8_input2.c:1306      CMP16 RP0,RP1
.org 0x31C9
    BNE +7 ; ahn8_input2.c:1307      BNE L_289
.org 0x31CB
    LDI16 RP0,0x00DA ; ahn8_input2.c:1309      LDI16 RP0,0x00DA
.org 0x31CF
    JMP 0x3469 ; ahn8_input2.c:1310      JMP L_3
.org 0x31D2
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1315      LDXI16 RP0,[RP3+4]
.org 0x31D5
    LDI16 RP1,0x0002 ; ahn8_input2.c:1316      LDI16 RP1,0x0002
.org 0x31D9
    CMP16 RP0,RP1 ; ahn8_input2.c:1317      CMP16 RP0,RP1
.org 0x31DB
    BEQ +3 ; ahn8_input2.c:1318      BEQ +3
.org 0x31DD
    JMP 0x3294 ; ahn8_input2.c:1319      JMP L_291
.org 0x31E0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1321      LDXI16 RP0,[RP3+2]
.org 0x31E3
    LDI16 RP1,0x0061 ; ahn8_input2.c:1322      LDI16 RP1,0x0061
.org 0x31E7
    CMP16 RP0,RP1 ; ahn8_input2.c:1323      CMP16 RP0,RP1
.org 0x31E9
    BNE +7 ; ahn8_input2.c:1324      BNE L_294
.org 0x31EB
    LDI16 RP0,0x00E4 ; ahn8_input2.c:1326      LDI16 RP0,0x00E4
.org 0x31EF
    JMP 0x3469 ; ahn8_input2.c:1327      JMP L_3
.org 0x31F2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1329      LDXI16 RP0,[RP3+2]
.org 0x31F5
    LDI16 RP1,0x0065 ; ahn8_input2.c:1330      LDI16 RP1,0x0065
.org 0x31F9
    CMP16 RP0,RP1 ; ahn8_input2.c:1331      CMP16 RP0,RP1
.org 0x31FB
    BNE +7 ; ahn8_input2.c:1332      BNE L_296
.org 0x31FD
    LDI16 RP0,0x00EB ; ahn8_input2.c:1334      LDI16 RP0,0x00EB
.org 0x3201
    JMP 0x3469 ; ahn8_input2.c:1335      JMP L_3
.org 0x3204
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1337      LDXI16 RP0,[RP3+2]
.org 0x3207
    LDI16 RP1,0x0069 ; ahn8_input2.c:1338      LDI16 RP1,0x0069
.org 0x320B
    CMP16 RP0,RP1 ; ahn8_input2.c:1339      CMP16 RP0,RP1
.org 0x320D
    BNE +7 ; ahn8_input2.c:1340      BNE L_298
.org 0x320F
    LDI16 RP0,0x00EF ; ahn8_input2.c:1342      LDI16 RP0,0x00EF
.org 0x3213
    JMP 0x3469 ; ahn8_input2.c:1343      JMP L_3
.org 0x3216
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1345      LDXI16 RP0,[RP3+2]
.org 0x3219
    LDI16 RP1,0x006F ; ahn8_input2.c:1346      LDI16 RP1,0x006F
.org 0x321D
    CMP16 RP0,RP1 ; ahn8_input2.c:1347      CMP16 RP0,RP1
.org 0x321F
    BNE +7 ; ahn8_input2.c:1348      BNE L_300
.org 0x3221
    LDI16 RP0,0x00F6 ; ahn8_input2.c:1350      LDI16 RP0,0x00F6
.org 0x3225
    JMP 0x3469 ; ahn8_input2.c:1351      JMP L_3
.org 0x3228
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1353      LDXI16 RP0,[RP3+2]
.org 0x322B
    LDI16 RP1,0x0075 ; ahn8_input2.c:1354      LDI16 RP1,0x0075
.org 0x322F
    CMP16 RP0,RP1 ; ahn8_input2.c:1355      CMP16 RP0,RP1
.org 0x3231
    BNE +7 ; ahn8_input2.c:1356      BNE L_302
.org 0x3233
    LDI16 RP0,0x00FC ; ahn8_input2.c:1358      LDI16 RP0,0x00FC
.org 0x3237
    JMP 0x3469 ; ahn8_input2.c:1359      JMP L_3
.org 0x323A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1362      LDXI16 RP0,[RP3+2]
.org 0x323D
    LDI16 RP1,0x0041 ; ahn8_input2.c:1363      LDI16 RP1,0x0041
.org 0x3241
    CMP16 RP0,RP1 ; ahn8_input2.c:1364      CMP16 RP0,RP1
.org 0x3243
    BNE +7 ; ahn8_input2.c:1365      BNE L_304
.org 0x3245
    LDI16 RP0,0x00C4 ; ahn8_input2.c:1367      LDI16 RP0,0x00C4
.org 0x3249
    JMP 0x3469 ; ahn8_input2.c:1368      JMP L_3
.org 0x324C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1370      LDXI16 RP0,[RP3+2]
.org 0x324F
    LDI16 RP1,0x0045 ; ahn8_input2.c:1371      LDI16 RP1,0x0045
.org 0x3253
    CMP16 RP0,RP1 ; ahn8_input2.c:1372      CMP16 RP0,RP1
.org 0x3255
    BNE +7 ; ahn8_input2.c:1373      BNE L_306
.org 0x3257
    LDI16 RP0,0x00CB ; ahn8_input2.c:1375      LDI16 RP0,0x00CB
.org 0x325B
    JMP 0x3469 ; ahn8_input2.c:1376      JMP L_3
.org 0x325E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1378      LDXI16 RP0,[RP3+2]
.org 0x3261
    LDI16 RP1,0x0049 ; ahn8_input2.c:1379      LDI16 RP1,0x0049
.org 0x3265
    CMP16 RP0,RP1 ; ahn8_input2.c:1380      CMP16 RP0,RP1
.org 0x3267
    BNE +7 ; ahn8_input2.c:1381      BNE L_308
.org 0x3269
    LDI16 RP0,0x00CF ; ahn8_input2.c:1383      LDI16 RP0,0x00CF
.org 0x326D
    JMP 0x3469 ; ahn8_input2.c:1384      JMP L_3
.org 0x3270
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1386      LDXI16 RP0,[RP3+2]
.org 0x3273
    LDI16 RP1,0x004F ; ahn8_input2.c:1387      LDI16 RP1,0x004F
.org 0x3277
    CMP16 RP0,RP1 ; ahn8_input2.c:1388      CMP16 RP0,RP1
.org 0x3279
    BNE +7 ; ahn8_input2.c:1389      BNE L_310
.org 0x327B
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1391      LDI16 RP0,0x00D6
.org 0x327F
    JMP 0x3469 ; ahn8_input2.c:1392      JMP L_3
.org 0x3282
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1394      LDXI16 RP0,[RP3+2]
.org 0x3285
    LDI16 RP1,0x0055 ; ahn8_input2.c:1395      LDI16 RP1,0x0055
.org 0x3289
    CMP16 RP0,RP1 ; ahn8_input2.c:1396      CMP16 RP0,RP1
.org 0x328B
    BNE +7 ; ahn8_input2.c:1397      BNE L_312
.org 0x328D
    LDI16 RP0,0x00DC ; ahn8_input2.c:1399      LDI16 RP0,0x00DC
.org 0x3291
    JMP 0x3469 ; ahn8_input2.c:1400      JMP L_3
.org 0x3294
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1405      LDXI16 RP0,[RP3+4]
.org 0x3297
    LDI16 RP1,0x0004 ; ahn8_input2.c:1406      LDI16 RP1,0x0004
.org 0x329B
    CMP16 RP0,RP1 ; ahn8_input2.c:1407      CMP16 RP0,RP1
.org 0x329D
    BEQ +3 ; ahn8_input2.c:1408      BEQ +3
.org 0x329F
    JMP 0x3356 ; ahn8_input2.c:1409      JMP L_314
.org 0x32A2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1411      LDXI16 RP0,[RP3+2]
.org 0x32A5
    LDI16 RP1,0x0061 ; ahn8_input2.c:1412      LDI16 RP1,0x0061
.org 0x32A9
    CMP16 RP0,RP1 ; ahn8_input2.c:1413      CMP16 RP0,RP1
.org 0x32AB
    BNE +7 ; ahn8_input2.c:1414      BNE L_317
.org 0x32AD
    LDI16 RP0,0x00E0 ; ahn8_input2.c:1416      LDI16 RP0,0x00E0
.org 0x32B1
    JMP 0x3469 ; ahn8_input2.c:1417      JMP L_3
.org 0x32B4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1419      LDXI16 RP0,[RP3+2]
.org 0x32B7
    LDI16 RP1,0x0065 ; ahn8_input2.c:1420      LDI16 RP1,0x0065
.org 0x32BB
    CMP16 RP0,RP1 ; ahn8_input2.c:1421      CMP16 RP0,RP1
.org 0x32BD
    BNE +7 ; ahn8_input2.c:1422      BNE L_319
.org 0x32BF
    LDI16 RP0,0x00E8 ; ahn8_input2.c:1424      LDI16 RP0,0x00E8
.org 0x32C3
    JMP 0x3469 ; ahn8_input2.c:1425      JMP L_3
.org 0x32C6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1427      LDXI16 RP0,[RP3+2]
.org 0x32C9
    LDI16 RP1,0x0069 ; ahn8_input2.c:1428      LDI16 RP1,0x0069
.org 0x32CD
    CMP16 RP0,RP1 ; ahn8_input2.c:1429      CMP16 RP0,RP1
.org 0x32CF
    BNE +7 ; ahn8_input2.c:1430      BNE L_321
.org 0x32D1
    LDI16 RP0,0x00EC ; ahn8_input2.c:1432      LDI16 RP0,0x00EC
.org 0x32D5
    JMP 0x3469 ; ahn8_input2.c:1433      JMP L_3
.org 0x32D8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1435      LDXI16 RP0,[RP3+2]
.org 0x32DB
    LDI16 RP1,0x006F ; ahn8_input2.c:1436      LDI16 RP1,0x006F
.org 0x32DF
    CMP16 RP0,RP1 ; ahn8_input2.c:1437      CMP16 RP0,RP1
.org 0x32E1
    BNE +7 ; ahn8_input2.c:1438      BNE L_323
.org 0x32E3
    LDI16 RP0,0x00F2 ; ahn8_input2.c:1440      LDI16 RP0,0x00F2
.org 0x32E7
    JMP 0x3469 ; ahn8_input2.c:1441      JMP L_3
.org 0x32EA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1443      LDXI16 RP0,[RP3+2]
.org 0x32ED
    LDI16 RP1,0x0075 ; ahn8_input2.c:1444      LDI16 RP1,0x0075
.org 0x32F1
    CMP16 RP0,RP1 ; ahn8_input2.c:1445      CMP16 RP0,RP1
.org 0x32F3
    BNE +7 ; ahn8_input2.c:1446      BNE L_325
.org 0x32F5
    LDI16 RP0,0x00F9 ; ahn8_input2.c:1448      LDI16 RP0,0x00F9
.org 0x32F9
    JMP 0x3469 ; ahn8_input2.c:1449      JMP L_3
.org 0x32FC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1452      LDXI16 RP0,[RP3+2]
.org 0x32FF
    LDI16 RP1,0x0041 ; ahn8_input2.c:1453      LDI16 RP1,0x0041
.org 0x3303
    CMP16 RP0,RP1 ; ahn8_input2.c:1454      CMP16 RP0,RP1
.org 0x3305
    BNE +7 ; ahn8_input2.c:1455      BNE L_327
.org 0x3307
    LDI16 RP0,0x00C0 ; ahn8_input2.c:1457      LDI16 RP0,0x00C0
.org 0x330B
    JMP 0x3469 ; ahn8_input2.c:1458      JMP L_3
.org 0x330E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1460      LDXI16 RP0,[RP3+2]
.org 0x3311
    LDI16 RP1,0x0045 ; ahn8_input2.c:1461      LDI16 RP1,0x0045
.org 0x3315
    CMP16 RP0,RP1 ; ahn8_input2.c:1462      CMP16 RP0,RP1
.org 0x3317
    BNE +7 ; ahn8_input2.c:1463      BNE L_329
.org 0x3319
    LDI16 RP0,0x00C8 ; ahn8_input2.c:1465      LDI16 RP0,0x00C8
.org 0x331D
    JMP 0x3469 ; ahn8_input2.c:1466      JMP L_3
.org 0x3320
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1468      LDXI16 RP0,[RP3+2]
.org 0x3323
    LDI16 RP1,0x0049 ; ahn8_input2.c:1469      LDI16 RP1,0x0049
.org 0x3327
    CMP16 RP0,RP1 ; ahn8_input2.c:1470      CMP16 RP0,RP1
.org 0x3329
    BNE +7 ; ahn8_input2.c:1471      BNE L_331
.org 0x332B
    LDI16 RP0,0x00CC ; ahn8_input2.c:1473      LDI16 RP0,0x00CC
.org 0x332F
    JMP 0x3469 ; ahn8_input2.c:1474      JMP L_3
.org 0x3332
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1476      LDXI16 RP0,[RP3+2]
.org 0x3335
    LDI16 RP1,0x004F ; ahn8_input2.c:1477      LDI16 RP1,0x004F
.org 0x3339
    CMP16 RP0,RP1 ; ahn8_input2.c:1478      CMP16 RP0,RP1
.org 0x333B
    BNE +7 ; ahn8_input2.c:1479      BNE L_333
.org 0x333D
    LDI16 RP0,0x00D2 ; ahn8_input2.c:1481      LDI16 RP0,0x00D2
.org 0x3341
    JMP 0x3469 ; ahn8_input2.c:1482      JMP L_3
.org 0x3344
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1484      LDXI16 RP0,[RP3+2]
.org 0x3347
    LDI16 RP1,0x0055 ; ahn8_input2.c:1485      LDI16 RP1,0x0055
.org 0x334B
    CMP16 RP0,RP1 ; ahn8_input2.c:1486      CMP16 RP0,RP1
.org 0x334D
    BNE +7 ; ahn8_input2.c:1487      BNE L_335
.org 0x334F
    LDI16 RP0,0x00D9 ; ahn8_input2.c:1489      LDI16 RP0,0x00D9
.org 0x3353
    JMP 0x3469 ; ahn8_input2.c:1490      JMP L_3
.org 0x3356
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1495      LDXI16 RP0,[RP3+4]
.org 0x3359
    LDI16 RP1,0x0003 ; ahn8_input2.c:1496      LDI16 RP1,0x0003
.org 0x335D
    CMP16 RP0,RP1 ; ahn8_input2.c:1497      CMP16 RP0,RP1
.org 0x335F
    BEQ +3 ; ahn8_input2.c:1498      BEQ +3
.org 0x3361
    JMP 0x3416 ; ahn8_input2.c:1499      JMP L_337
.org 0x3364
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1501      LDXI16 RP0,[RP3+2]
.org 0x3367
    LDI16 RP1,0x0061 ; ahn8_input2.c:1502      LDI16 RP1,0x0061
.org 0x336B
    CMP16 RP0,RP1 ; ahn8_input2.c:1503      CMP16 RP0,RP1
.org 0x336D
    BNE +7 ; ahn8_input2.c:1504      BNE L_340
.org 0x336F
    LDI16 RP0,0x00E2 ; ahn8_input2.c:1506      LDI16 RP0,0x00E2
.org 0x3373
    JMP 0x3469 ; ahn8_input2.c:1507      JMP L_3
.org 0x3376
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1509      LDXI16 RP0,[RP3+2]
.org 0x3379
    LDI16 RP1,0x0065 ; ahn8_input2.c:1510      LDI16 RP1,0x0065
.org 0x337D
    CMP16 RP0,RP1 ; ahn8_input2.c:1511      CMP16 RP0,RP1
.org 0x337F
    BNE +7 ; ahn8_input2.c:1512      BNE L_342
.org 0x3381
    LDI16 RP0,0x00EA ; ahn8_input2.c:1514      LDI16 RP0,0x00EA
.org 0x3385
    JMP 0x3469 ; ahn8_input2.c:1515      JMP L_3
.org 0x3388
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1517      LDXI16 RP0,[RP3+2]
.org 0x338B
    LDI16 RP1,0x0069 ; ahn8_input2.c:1518      LDI16 RP1,0x0069
.org 0x338F
    CMP16 RP0,RP1 ; ahn8_input2.c:1519      CMP16 RP0,RP1
.org 0x3391
    BNE +7 ; ahn8_input2.c:1520      BNE L_344
.org 0x3393
    LDI16 RP0,0x00EE ; ahn8_input2.c:1522      LDI16 RP0,0x00EE
.org 0x3397
    JMP 0x3469 ; ahn8_input2.c:1523      JMP L_3
.org 0x339A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1525      LDXI16 RP0,[RP3+2]
.org 0x339D
    LDI16 RP1,0x006F ; ahn8_input2.c:1526      LDI16 RP1,0x006F
.org 0x33A1
    CMP16 RP0,RP1 ; ahn8_input2.c:1527      CMP16 RP0,RP1
.org 0x33A3
    BNE +7 ; ahn8_input2.c:1528      BNE L_346
.org 0x33A5
    LDI16 RP0,0x00F4 ; ahn8_input2.c:1530      LDI16 RP0,0x00F4
.org 0x33A9
    JMP 0x3469 ; ahn8_input2.c:1531      JMP L_3
.org 0x33AC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1533      LDXI16 RP0,[RP3+2]
.org 0x33AF
    LDI16 RP1,0x0075 ; ahn8_input2.c:1534      LDI16 RP1,0x0075
.org 0x33B3
    CMP16 RP0,RP1 ; ahn8_input2.c:1535      CMP16 RP0,RP1
.org 0x33B5
    BNE +7 ; ahn8_input2.c:1536      BNE L_348
.org 0x33B7
    LDI16 RP0,0x00FB ; ahn8_input2.c:1538      LDI16 RP0,0x00FB
.org 0x33BB
    JMP 0x3469 ; ahn8_input2.c:1539      JMP L_3
.org 0x33BE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1542      LDXI16 RP0,[RP3+2]
.org 0x33C1
    LDI16 RP1,0x0041 ; ahn8_input2.c:1543      LDI16 RP1,0x0041
.org 0x33C5
    CMP16 RP0,RP1 ; ahn8_input2.c:1544      CMP16 RP0,RP1
.org 0x33C7
    BNE +7 ; ahn8_input2.c:1545      BNE L_350
.org 0x33C9
    LDI16 RP0,0x00C2 ; ahn8_input2.c:1547      LDI16 RP0,0x00C2
.org 0x33CD
    JMP 0x3469 ; ahn8_input2.c:1548      JMP L_3
.org 0x33D0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1550      LDXI16 RP0,[RP3+2]
.org 0x33D3
    LDI16 RP1,0x0045 ; ahn8_input2.c:1551      LDI16 RP1,0x0045
.org 0x33D7
    CMP16 RP0,RP1 ; ahn8_input2.c:1552      CMP16 RP0,RP1
.org 0x33D9
    BNE +7 ; ahn8_input2.c:1553      BNE L_352
.org 0x33DB
    LDI16 RP0,0x00CA ; ahn8_input2.c:1555      LDI16 RP0,0x00CA
.org 0x33DF
    JMP 0x3469 ; ahn8_input2.c:1556      JMP L_3
.org 0x33E2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1558      LDXI16 RP0,[RP3+2]
.org 0x33E5
    LDI16 RP1,0x0049 ; ahn8_input2.c:1559      LDI16 RP1,0x0049
.org 0x33E9
    CMP16 RP0,RP1 ; ahn8_input2.c:1560      CMP16 RP0,RP1
.org 0x33EB
    BNE +7 ; ahn8_input2.c:1561      BNE L_354
.org 0x33ED
    LDI16 RP0,0x00CE ; ahn8_input2.c:1563      LDI16 RP0,0x00CE
.org 0x33F1
    JMP 0x3469 ; ahn8_input2.c:1564      JMP L_3
.org 0x33F4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1566      LDXI16 RP0,[RP3+2]
.org 0x33F7
    LDI16 RP1,0x004F ; ahn8_input2.c:1567      LDI16 RP1,0x004F
.org 0x33FB
    CMP16 RP0,RP1 ; ahn8_input2.c:1568      CMP16 RP0,RP1
.org 0x33FD
    BNE +6 ; ahn8_input2.c:1569      BNE L_356
.org 0x33FF
    LDI16 RP0,0x00D4 ; ahn8_input2.c:1571      LDI16 RP0,0x00D4
.org 0x3403
    JR +100 ; ahn8_input2.c:1572      JR L_3
.org 0x3405
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1574      LDXI16 RP0,[RP3+2]
.org 0x3408
    LDI16 RP1,0x0055 ; ahn8_input2.c:1575      LDI16 RP1,0x0055
.org 0x340C
    CMP16 RP0,RP1 ; ahn8_input2.c:1576      CMP16 RP0,RP1
.org 0x340E
    BNE +6 ; ahn8_input2.c:1577      BNE L_358
.org 0x3410
    LDI16 RP0,0x00DB ; ahn8_input2.c:1579      LDI16 RP0,0x00DB
.org 0x3414
    JR +83 ; ahn8_input2.c:1580      JR L_3
.org 0x3416
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1585      LDXI16 RP0,[RP3+2]
.org 0x3419
    ST16 [0x8247],RP0 ; ahn8_input2.c:1586      ST16 [g_queued_16+0],RP0
.org 0x341D
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1587      LDXI16 RP0,[RP3+4]
.org 0x3420
    LDI16 RP1,0x0001 ; ahn8_input2.c:1588      LDI16 RP1,0x0001
.org 0x3424
    CMP16 RP0,RP1 ; ahn8_input2.c:1589      CMP16 RP0,RP1
.org 0x3426
    BNE +6 ; ahn8_input2.c:1590      BNE L_360
.org 0x3428
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1592      LDI16 RP0,0x00B4
.org 0x342C
    JR +38 ; ahn8_input2.c:1593      JR L_361
.org 0x342E
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1595      LDXI16 RP0,[RP3+4]
.org 0x3431
    LDI16 RP1,0x0002 ; ahn8_input2.c:1596      LDI16 RP1,0x0002
.org 0x3435
    CMP16 RP0,RP1 ; ahn8_input2.c:1597      CMP16 RP0,RP1
.org 0x3437
    BNE +6 ; ahn8_input2.c:1598      BNE L_362
.org 0x3439
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1600      LDI16 RP0,0x00A8
.org 0x343D
    JR +21 ; ahn8_input2.c:1601      JR L_363
.org 0x343F
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1603      LDXI16 RP0,[RP3+4]
.org 0x3442
    LDI16 RP1,0x0003 ; ahn8_input2.c:1604      LDI16 RP1,0x0003
.org 0x3446
    CMP16 RP0,RP1 ; ahn8_input2.c:1605      CMP16 RP0,RP1
.org 0x3448
    BNE +6 ; ahn8_input2.c:1606      BNE L_364
.org 0x344A
    LDI16 RP0,0x005E ; ahn8_input2.c:1608      LDI16 RP0,0x005E
.org 0x344E
    JR +4 ; ahn8_input2.c:1609      JR L_365
.org 0x3450
    LDI16 RP0,0x0060 ; ahn8_input2.c:1611      LDI16 RP0,0x0060
.org 0x3454
    JR +19 ; ahn8_input2.c:1615      JR L_3
.org 0x3456
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1619      LDXI16 RP0,[RP3+2]
.org 0x3459
    OR R0,R1 ; ahn8_input2.c:1620      OR R0,R1
.org 0x345B
    BEQ +5 ; ahn8_input2.c:1621      BEQ L_366
.org 0x345D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1623      LDXI16 RP0,[RP3+2]
.org 0x3460
    JR +7 ; ahn8_input2.c:1624      JR L_3
.org 0x3462
    JMP 0x27CE ; ahn8_input2.c:1629      JMP L_13
.org 0x3465
    LDI16 RP0,0x0000 ; ahn8_input2.c:1633      LDI16 RP0,0
.org 0x3469
    LDI16 RP1,0x000A ; ahn8_input2.c:1635      LDI16 RP1,10
.org 0x346D
    ADD16 RP3,RP1 ; ahn8_input2.c:1636      ADD16 RP3,RP1
.org 0x346F
    RET ; ahn8_input2.c:1637      RET
.org 0x3470
    HALT ; ahn8_input2.c:1639      HALT
.org 0x3471
    JR -3 ; ahn8_input2.c:1640      JR __frame_fault
.org 0x3473
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x3483
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x3493
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x34A3
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x34B3
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x34C3
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x34D3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x34E3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x34F3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7E,0x00
.org 0x3503
    .byte 0x00,0x00,0x00,0x00,0x00,0x51,0x21,0x00,0x00,0x00,0x5A,0x53,0x41,0x57,0x40,0x00
.org 0x3513
    .byte 0x00,0x43,0x58,0x44,0x45,0x24,0x23,0x00,0x00,0x20,0x56,0x46,0x54,0x52,0x25,0x00
.org 0x3523
    .byte 0x00,0x4E,0x42,0x48,0x47,0x59,0x5E,0x00,0x00,0x00,0x4D,0x4A,0x55,0x26,0x2A,0x00
.org 0x3533
    .byte 0x00,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x00,0x00,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x00
.org 0x3543
    .byte 0x00,0x00,0x22,0x00,0x7B,0x2B,0x00,0x00,0x00,0x00,0x00,0x7D,0x00,0x7C,0x00,0x00
.org 0x3553
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3563
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x3573
    LDI16 RP1,0x0006 ; ahn8_file.c:34      LDI16 RP1,6
.org 0x3577
    SUB16 RP3,RP1 ; ahn8_file.c:35      SUB16 RP3,RP1
.org 0x3579
    LDI16 RP1,0xA000 ; ahn8_file.c:36      LDI16 RP1,0xA000
.org 0x357D
    CMP16 RP3,RP1 ; ahn8_file.c:37      CMP16 RP3,RP1
.org 0x357F
    BHS +3 ; ahn8_file.c:38      BHS +3
.org 0x3581
    JMP 0x3CF7 ; ahn8_file.c:39      JMP __frame_fault
.org 0x3584
    LDI16 RP1,0x0006 ; ahn8_file.c:40      LDI16 RP1,6
.org 0x3588
    ADD16 RP3,RP1 ; ahn8_file.c:41      ADD16 RP3,RP1
.org 0x358A
    RET ; ahn8_file.c:42      RET
.org 0x358B
    LDI16 RP1,0x000C ; ahn8_file.c:46      LDI16 RP1,12
.org 0x358F
    SUB16 RP3,RP1 ; ahn8_file.c:47      SUB16 RP3,RP1
.org 0x3591
    LDI16 RP1,0xA000 ; ahn8_file.c:48      LDI16 RP1,0xA000
.org 0x3595
    CMP16 RP3,RP1 ; ahn8_file.c:49      CMP16 RP3,RP1
.org 0x3597
    BHS +3 ; ahn8_file.c:50      BHS +3
.org 0x3599
    JMP 0x3CF7 ; ahn8_file.c:51      JMP __frame_fault
.org 0x359C
    LDS16 RP0,[SP+4] ; ahn8_file.c:52      LDS16 RP0,[SP+4]
.org 0x359F
    STXI16 [RP3+0],RP0 ; ahn8_file.c:53      STXI16 [RP3+0],RP0
.org 0x35A2
    LDS16 RP0,[SP+2] ; ahn8_file.c:54      LDS16 RP0,[SP+2]
.org 0x35A5
    STXI16 [RP3+2],RP0 ; ahn8_file.c:55      STXI16 [RP3+2],RP0
.org 0x35A8
    LD16 RP0,[0x835F] ; ahn8_file.c:59      LD16 RP0,[g_mode_22]
.org 0x35AC
    OR R0,R1 ; ahn8_file.c:60      OR R0,R1
.org 0x35AE
    BEQ +15 ; ahn8_file.c:61      BEQ L_5
.org 0x35B0
    LDI16 RP0,0x0083 ; ahn8_file.c:63      LDI16 RP0,0x0083
.org 0x35B4
    ST16 [0x8361],RP0 ; ahn8_file.c:64      ST16 [g_last_24+0],RP0
.org 0x35B8
    LDI16 RP0,0x0000 ; ahn8_file.c:65      LDI16 RP0,0x0000
.org 0x35BC
    JMP 0x3750 ; ahn8_file.c:66      JMP L_1
.org 0x35BF
    LDI16 RP0,0x0082 ; ahn8_file.c:70      LDI16 RP0,0x0082
.org 0x35C3
    ST16 [0x8361],RP0 ; ahn8_file.c:71      ST16 [g_last_24+0],RP0
.org 0x35C7
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:72      LDXI16 RP0,[RP3+2]
.org 0x35CA
    LDI16 RP1,0x0001 ; ahn8_file.c:73      LDI16 RP1,0x0001
.org 0x35CE
    CMP16 RP0,RP1 ; ahn8_file.c:74      CMP16 RP0,RP1
.org 0x35D0
    BHI +30 ; ahn8_file.c:75      BHI L_10
.org 0x35D2
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:77      LDXI16 RP0,[RP3+0]
.org 0x35D5
    LDX R0,[RP0] ; ahn8_file.c:78      LDX R0,[RP0]
.org 0x35D7
    LDI R1,0x00 ; ahn8_file.c:79      LDI R1,0
.org 0x35DA
    OR R0,R1 ; ahn8_file.c:80      OR R0,R1
.org 0x35DC
    LDI16 RP0,0x0000 ; ahn8_file.c:81      LDI16 RP0,0
.org 0x35E0
    BNE +2 ; ahn8_file.c:82      BNE +2
.org 0x35E2
    INC16 RP0 ; ahn8_file.c:83      INC16 RP0
.org 0x35E4
    OR R0,R1 ; ahn8_file.c:84      OR R0,R1
.org 0x35E6
    LDI16 RP0,0x0000 ; ahn8_file.c:85      LDI16 RP0,0
.org 0x35EA
    BEQ +2 ; ahn8_file.c:86      BEQ +2
.org 0x35EC
    INC16 RP0 ; ahn8_file.c:87      INC16 RP0
.org 0x35EE
    JR +4 ; ahn8_file.c:88      JR L_11
.org 0x35F0
    LDI16 RP0,0x0001 ; ahn8_file.c:90      LDI16 RP0,1
.org 0x35F4
    OR R0,R1 ; ahn8_file.c:92      OR R0,R1
.org 0x35F6
    BEQ +7 ; ahn8_file.c:93      BEQ L_8
.org 0x35F8
    LDI16 RP0,0x0000 ; ahn8_file.c:95      LDI16 RP0,0x0000
.org 0x35FC
    JMP 0x3750 ; ahn8_file.c:96      JMP L_1
.org 0x35FF
    CALL 0x3E57 ; ahn8_file.c:99      CALL c_61686E385F66735F6D6F756E74
.org 0x3602
    ST16 [0x8361],RP0 ; ahn8_file.c:100      ST16 [g_last_24+0],RP0
.org 0x3606
    LD16 RP0,[0x8361] ; ahn8_file.c:101      LD16 RP0,[g_last_24]
.org 0x360A
    OR R0,R1 ; ahn8_file.c:102      OR R0,R1
.org 0x360C
    BEQ +7 ; ahn8_file.c:103      BEQ L_12
.org 0x360E
    LDI16 RP0,0x0000 ; ahn8_file.c:105      LDI16 RP0,0x0000
.org 0x3612
    JMP 0x3750 ; ahn8_file.c:106      JMP L_1
.org 0x3615
    LDI16 RP0,0x0000 ; ahn8_file.c:109      LDI16 RP0,0x0000
.org 0x3619
    MOV16 RP2,RP0 ; ahn8_file.c:110      MOV16 RP2,RP0
.org 0x361B
    LDI16 RP0,0x0008 ; ahn8_file.c:111      LDI16 RP0,8
.org 0x361F
    ADD16 RP0,RP3 ; ahn8_file.c:112      ADD16 RP0,RP3
.org 0x3621
    STX16 [RP0],RP2 ; ahn8_file.c:113      STX16 [RP0],RP2
.org 0x3623
    LDI16 RP1,0x0000 ; ahn8_file.c:114      LDI16 RP1,0
.org 0x3627
    TEST R5,R5 ; ahn8_file.c:115      TEST R5,R5
.org 0x3629
    BPL +4 ; ahn8_file.c:116      BPL +4
.org 0x362B
    LDI16 RP1,0xFFFF ; ahn8_file.c:117      LDI16 RP1,65535
.org 0x362F
    STXI16 [RP0+2],RP1 ; ahn8_file.c:118      STXI16 [RP0+2],RP1
.org 0x3632
    LDI16 RP1,0x8365 ; ahn8_file.c:119      LDI16 RP1,g_pos_28+0
.org 0x3636
    CALL 0x3CFA ; ahn8_file.c:120      CALL __os_copy4
.org 0x3639
    LDI16 RP0,0x0000 ; ahn8_file.c:121      LDI16 RP0,0x0000
.org 0x363D
    ST16 [0x8363],RP0 ; ahn8_file.c:122      ST16 [g_len_26+0],RP0
.org 0x3641
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:124      LDXI16 RP0,[RP3+2]
.org 0x3644
    OR R0,R1 ; ahn8_file.c:125      OR R0,R1
.org 0x3646
    BNE +70 ; ahn8_file.c:126      BNE L_14
.org 0x3648
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:129      LDXI16 RP0,[RP3+0]
.org 0x364B
    PUSH16 RP0 ; ahn8_file.c:130      PUSH16 RP0
.org 0x364D
    CALL 0x3B5D ; ahn8_file.c:131      CALL fn_find_99
.org 0x3650
    ADJSP +2 ; ahn8_file.c:132      ADJSP +2
.org 0x3652
    ST16 [0x8361],RP0 ; ahn8_file.c:133      ST16 [g_last_24+0],RP0
.org 0x3656
    LD16 RP0,[0x8361] ; ahn8_file.c:134      LD16 RP0,[g_last_24]
.org 0x365A
    OR R0,R1 ; ahn8_file.c:135      OR R0,R1
.org 0x365C
    BEQ +7 ; ahn8_file.c:136      BEQ L_17
.org 0x365E
    LDI16 RP0,0x0000 ; ahn8_file.c:138      LDI16 RP0,0x0000
.org 0x3662
    JMP 0x3750 ; ahn8_file.c:139      JMP L_1
.org 0x3665
    LDI16 RP0,0x8349 ; ahn8_file.c:142      LDI16 RP0,g_entry_0
.org 0x3669
    PUSH16 RP0 ; ahn8_file.c:143      PUSH16 RP0
.org 0x366B
    CALL 0x49E2 ; ahn8_file.c:144      CALL c_61686E385F66735F6F70656E
.org 0x366E
    ADJSP +2 ; ahn8_file.c:145      ADJSP +2
.org 0x3670
    ST16 [0x8361],RP0 ; ahn8_file.c:146      ST16 [g_last_24+0],RP0
.org 0x3674
    LD16 RP0,[0x8361] ; ahn8_file.c:147      LD16 RP0,[g_last_24]
.org 0x3678
    OR R0,R1 ; ahn8_file.c:148      OR R0,R1
.org 0x367A
    BEQ +7 ; ahn8_file.c:149      BEQ L_19
.org 0x367C
    LDI16 RP0,0x0000 ; ahn8_file.c:151      LDI16 RP0,0x0000
.org 0x3680
    JMP 0x3750 ; ahn8_file.c:152      JMP L_1
.org 0x3683
    LDI16 RP0,0x0001 ; ahn8_file.c:154      LDI16 RP0,0x0001
.org 0x3687
    ST16 [0x835F],RP0 ; ahn8_file.c:155      ST16 [g_mode_22+0],RP0
.org 0x368B
    JMP 0x3746 ; ahn8_file.c:157      JMP L_15
.org 0x368E
    LDI16 RP0,0x0000 ; ahn8_file.c:160      LDI16 RP0,0x0000
.org 0x3692
    STXI16 [RP3+4],RP0 ; ahn8_file.c:161      STXI16 [RP3+4],RP0
.org 0x3695
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:163      LDXI16 RP0,[RP3+0]
.org 0x3698
    LDX R0,[RP0] ; ahn8_file.c:164      LDX R0,[RP0]
.org 0x369A
    LDI R1,0x00 ; ahn8_file.c:165      LDI R1,0
.org 0x369D
    OR R0,R1 ; ahn8_file.c:166      OR R0,R1
.org 0x369F
    BNE +3 ; ahn8_file.c:167      BNE +3
.org 0x36A1
    JMP 0x3728 ; ahn8_file.c:168      JMP L_25
.org 0x36A4
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:169      LDXI16 RP0,[RP3+4]
.org 0x36A7
    LDI16 RP1,0x000C ; ahn8_file.c:170      LDI16 RP1,0x000C
.org 0x36AB
    CMP16 RP0,RP1 ; ahn8_file.c:171      CMP16 RP0,RP1
.org 0x36AD
    BEQ +36 ; ahn8_file.c:172      BEQ L_29
.org 0x36AF
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:174      LDXI16 RP0,[RP3+0]
.org 0x36B2
    LDX R0,[RP0] ; ahn8_file.c:175      LDX R0,[RP0]
.org 0x36B4
    LDI R1,0x00 ; ahn8_file.c:176      LDI R1,0
.org 0x36B7
    LDI16 RP1,0x002F ; ahn8_file.c:177      LDI16 RP1,0x002F
.org 0x36BB
    CMP16 RP0,RP1 ; ahn8_file.c:178      CMP16 RP0,RP1
.org 0x36BD
    LDI16 RP0,0x0001 ; ahn8_file.c:179      LDI16 RP0,1
.org 0x36C1
    BEQ +4 ; ahn8_file.c:180      BEQ +4
.org 0x36C3
    LDI16 RP0,0x0000 ; ahn8_file.c:181      LDI16 RP0,0
.org 0x36C7
    OR R0,R1 ; ahn8_file.c:182      OR R0,R1
.org 0x36C9
    LDI16 RP0,0x0000 ; ahn8_file.c:183      LDI16 RP0,0
.org 0x36CD
    BEQ +2 ; ahn8_file.c:184      BEQ +2
.org 0x36CF
    INC16 RP0 ; ahn8_file.c:185      INC16 RP0
.org 0x36D1
    JR +4 ; ahn8_file.c:186      JR L_30
.org 0x36D3
    LDI16 RP0,0x0001 ; ahn8_file.c:188      LDI16 RP0,1
.org 0x36D7
    OR R0,R1 ; ahn8_file.c:190      OR R0,R1
.org 0x36D9
    BEQ +14 ; ahn8_file.c:191      BEQ L_27
.org 0x36DB
    LDI16 RP0,0x0082 ; ahn8_file.c:193      LDI16 RP0,0x0082
.org 0x36DF
    ST16 [0x8361],RP0 ; ahn8_file.c:194      ST16 [g_last_24+0],RP0
.org 0x36E3
    LDI16 RP0,0x0000 ; ahn8_file.c:195      LDI16 RP0,0x0000
.org 0x36E7
    JR +103 ; ahn8_file.c:196      JR L_1
.org 0x36E9
    LDI16 RP0,0x8369 ; ahn8_file.c:199      LDI16 RP0,g_filename_32
.org 0x36ED
    PUSH16 RP0 ; ahn8_file.c:200      PUSH16 RP0
.org 0x36EF
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:201      LDXI16 RP0,[RP3+4]
.org 0x36F2
    MOV16 RP2,RP0 ; ahn8_file.c:202      MOV16 RP2,RP0
.org 0x36F4
    INC16 RP0 ; ahn8_file.c:203      INC16 RP0
.org 0x36F6
    STXI16 [RP3+4],RP0 ; ahn8_file.c:204      STXI16 [RP3+4],RP0
.org 0x36F9
    MOV16 RP0,RP2 ; ahn8_file.c:205      MOV16 RP0,RP2
.org 0x36FB
    MOV16 RP1,RP0 ; ahn8_file.c:206      MOV16 RP1,RP0
.org 0x36FD
    POP16 RP0 ; ahn8_file.c:207      POP16 RP0
.org 0x36FF
    ADD16 RP0,RP1 ; ahn8_file.c:208      ADD16 RP0,RP1
.org 0x3701
    PUSH16 RP0 ; ahn8_file.c:209      PUSH16 RP0
.org 0x3703
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:210      LDXI16 RP0,[RP3+0]
.org 0x3706
    MOV16 RP2,RP0 ; ahn8_file.c:211      MOV16 RP2,RP0
.org 0x3708
    INC16 RP0 ; ahn8_file.c:212      INC16 RP0
.org 0x370A
    STXI16 [RP3+0],RP0 ; ahn8_file.c:213      STXI16 [RP3+0],RP0
.org 0x370D
    MOV16 RP0,RP2 ; ahn8_file.c:214      MOV16 RP0,RP2
.org 0x370F
    LDX R0,[RP0] ; ahn8_file.c:215      LDX R0,[RP0]
.org 0x3711
    LDI R1,0x00 ; ahn8_file.c:216      LDI R1,0
.org 0x3714
    PUSH16 RP0 ; ahn8_file.c:217      PUSH16 RP0
.org 0x3716
    CALL 0x3E16 ; ahn8_file.c:218      CALL c_746F7570706572
.org 0x3719
    ADJSP +2 ; ahn8_file.c:219      ADJSP +2
.org 0x371B
    LDI R1,0x00 ; ahn8_file.c:220      LDI R1,0
.org 0x371E
    LDI R1,0x00 ; ahn8_file.c:221      LDI R1,0
.org 0x3721
    POP16 RP1 ; ahn8_file.c:222      POP16 RP1
.org 0x3723
    STX [RP1],R0 ; ahn8_file.c:223      STX [RP1],R0
.org 0x3725
    JMP 0x3695 ; ahn8_file.c:226      JMP L_23
.org 0x3728
    LDI16 RP0,0x8369 ; ahn8_file.c:229      LDI16 RP0,g_filename_32
.org 0x372C
    LDXI16 RP1,[RP3+4] ; ahn8_file.c:230      LDXI16 RP1,[RP3+4]
.org 0x372F
    ADD16 RP0,RP1 ; ahn8_file.c:231      ADD16 RP0,RP1
.org 0x3731
    PUSH16 RP0 ; ahn8_file.c:232      PUSH16 RP0
.org 0x3733
    LDI16 RP0,0x0000 ; ahn8_file.c:233      LDI16 RP0,0x0000
.org 0x3737
    LDI R1,0x00 ; ahn8_file.c:234      LDI R1,0
.org 0x373A
    POP16 RP1 ; ahn8_file.c:235      POP16 RP1
.org 0x373C
    STX [RP1],R0 ; ahn8_file.c:236      STX [RP1],R0
.org 0x373E
    LDI16 RP0,0x0002 ; ahn8_file.c:238      LDI16 RP0,0x0002
.org 0x3742
    ST16 [0x835F],RP0 ; ahn8_file.c:239      ST16 [g_mode_22+0],RP0
.org 0x3746
    LDI16 RP0,0x0001 ; ahn8_file.c:243      LDI16 RP0,0x0001
.org 0x374A
    JR +4 ; ahn8_file.c:244      JR L_1
.org 0x374C
    LDI16 RP0,0x0000 ; ahn8_file.c:246      LDI16 RP0,0
.org 0x3750
    LDI16 RP1,0x000C ; ahn8_file.c:248      LDI16 RP1,12
.org 0x3754
    ADD16 RP3,RP1 ; ahn8_file.c:249      ADD16 RP3,RP1
.org 0x3756
    RET ; ahn8_file.c:250      RET
.org 0x3757
    LDI16 RP1,0x0010 ; ahn8_file.c:254      LDI16 RP1,16
.org 0x375B
    SUB16 RP3,RP1 ; ahn8_file.c:255      SUB16 RP3,RP1
.org 0x375D
    LDI16 RP1,0xA000 ; ahn8_file.c:256      LDI16 RP1,0xA000
.org 0x3761
    CMP16 RP3,RP1 ; ahn8_file.c:257      CMP16 RP3,RP1
.org 0x3763
    BHS +3 ; ahn8_file.c:258      BHS +3
.org 0x3765
    JMP 0x3CF7 ; ahn8_file.c:259      JMP __frame_fault
.org 0x3768
    LDS16 RP0,[SP+8] ; ahn8_file.c:260      LDS16 RP0,[SP+8]
.org 0x376B
    STXI16 [RP3+0],RP0 ; ahn8_file.c:261      STXI16 [RP3+0],RP0
.org 0x376E
    LDS16 RP0,[SP+6] ; ahn8_file.c:262      LDS16 RP0,[SP+6]
.org 0x3771
    STXI16 [RP3+2],RP0 ; ahn8_file.c:263      STXI16 [RP3+2],RP0
.org 0x3774
    LDS16 RP0,[SP+4] ; ahn8_file.c:264      LDS16 RP0,[SP+4]
.org 0x3777
    STXI16 [RP3+4],RP0 ; ahn8_file.c:265      STXI16 [RP3+4],RP0
.org 0x377A
    LDS16 RP0,[SP+2] ; ahn8_file.c:266      LDS16 RP0,[SP+2]
.org 0x377D
    STXI16 [RP3+6],RP0 ; ahn8_file.c:267      STXI16 [RP3+6],RP0
.org 0x3780
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:270      LDXI16 RP0,[RP3+6]
.org 0x3783
    PUSH16 RP0 ; ahn8_file.c:271      PUSH16 RP0
.org 0x3785
    LDI16 RP0,0x0000 ; ahn8_file.c:272      LDI16 RP0,0x0000
.org 0x3789
    POP16 RP1 ; ahn8_file.c:273      POP16 RP1
.org 0x378B
    STX16 [RP1],RP0 ; ahn8_file.c:274      STX16 [RP1],RP0
.org 0x378D
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:275      LDXI16 RP0,[RP3+0]
.org 0x3790
    LDI16 RP1,0x0001 ; ahn8_file.c:276      LDI16 RP1,0x0001
.org 0x3794
    CMP16 RP0,RP1 ; ahn8_file.c:277      CMP16 RP0,RP1
.org 0x3796
    BNE +32 ; ahn8_file.c:278      BNE L_37
.org 0x3798
    LD16 RP0,[0x835F] ; ahn8_file.c:280      LD16 RP0,[g_mode_22]
.org 0x379C
    LDI16 RP1,0x0001 ; ahn8_file.c:281      LDI16 RP1,0x0001
.org 0x37A0
    CMP16 RP0,RP1 ; ahn8_file.c:282      CMP16 RP0,RP1
.org 0x37A2
    LDI16 RP0,0x0001 ; ahn8_file.c:283      LDI16 RP0,1
.org 0x37A6
    BNE +4 ; ahn8_file.c:284      BNE +4
.org 0x37A8
    LDI16 RP0,0x0000 ; ahn8_file.c:285      LDI16 RP0,0
.org 0x37AC
    OR R0,R1 ; ahn8_file.c:286      OR R0,R1
.org 0x37AE
    LDI16 RP0,0x0000 ; ahn8_file.c:287      LDI16 RP0,0
.org 0x37B2
    BEQ +2 ; ahn8_file.c:288      BEQ +2
.org 0x37B4
    INC16 RP0 ; ahn8_file.c:289      INC16 RP0
.org 0x37B6
    JR +4 ; ahn8_file.c:290      JR L_38
.org 0x37B8
    LDI16 RP0,0x0001 ; ahn8_file.c:292      LDI16 RP0,1
.org 0x37BC
    OR R0,R1 ; ahn8_file.c:294      OR R0,R1
.org 0x37BE
    BEQ +10 ; ahn8_file.c:295      BEQ L_35
.org 0x37C0
    LDI16 RP0,0x0103 ; ahn8_file.c:297      LDI16 RP0,0x0103
.org 0x37C4
    ST16 [0x8361],RP0 ; ahn8_file.c:298      ST16 [g_last_24+0],RP0
.org 0x37C8
    JR +110 ; ahn8_file.c:299      JR L_32
.org 0x37CA
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:302      LDXI16 RP0,[RP3+2]
.org 0x37CD
    PUSH16 RP0 ; ahn8_file.c:303      PUSH16 RP0
.org 0x37CF
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:304      LDXI16 RP0,[RP3+4]
.org 0x37D2
    PUSH16 RP0 ; ahn8_file.c:305      PUSH16 RP0
.org 0x37D4
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:306      LDXI16 RP0,[RP3+6]
.org 0x37D7
    PUSH16 RP0 ; ahn8_file.c:307      PUSH16 RP0
.org 0x37D9
    CALL 0x4AD7 ; ahn8_file.c:308      CALL c_61686E385F66735F72656164
.org 0x37DC
    ADJSP +6 ; ahn8_file.c:309      ADJSP +6
.org 0x37DE
    ST16 [0x8361],RP0 ; ahn8_file.c:310      ST16 [g_last_24+0],RP0
.org 0x37E2
    LDI16 RP0,0x8365 ; ahn8_file.c:311      LDI16 RP0,g_pos_28
.org 0x37E6
    LDI16 RP1,0x0008 ; ahn8_file.c:312      LDI16 RP1,8
.org 0x37EA
    ADD16 RP1,RP3 ; ahn8_file.c:313      ADD16 RP1,RP3
.org 0x37EC
    CALL 0x3CFA ; ahn8_file.c:314      CALL __os_copy4
.org 0x37EF
    MOV16 RP0,RP1 ; ahn8_file.c:315      MOV16 RP0,RP1
.org 0x37F1
    PUSH16 RP0 ; ahn8_file.c:316      PUSH16 RP0
.org 0x37F3
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:317      LDXI16 RP0,[RP3+6]
.org 0x37F6
    LDX16 RP0,[RP0] ; ahn8_file.c:318      LDX16 RP0,[RP0]
.org 0x37F8
    MOV16 RP2,RP0 ; ahn8_file.c:319      MOV16 RP2,RP0
.org 0x37FA
    LDI16 RP0,0x000C ; ahn8_file.c:320      LDI16 RP0,12
.org 0x37FE
    ADD16 RP0,RP3 ; ahn8_file.c:321      ADD16 RP0,RP3
.org 0x3800
    STX16 [RP0],RP2 ; ahn8_file.c:322      STX16 [RP0],RP2
.org 0x3802
    LDI16 RP1,0x0000 ; ahn8_file.c:323      LDI16 RP1,0
.org 0x3806
    STXI16 [RP0+2],RP1 ; ahn8_file.c:324      STXI16 [RP0+2],RP1
.org 0x3809
    MOV16 RP1,RP0 ; ahn8_file.c:325      MOV16 RP1,RP0
.org 0x380B
    POP16 RP0 ; ahn8_file.c:326      POP16 RP0
.org 0x380D
    PUSH16 RP3 ; ahn8_file.c:327      PUSH16 RP3
.org 0x380F
    LDXI16 RP2,[RP0+0] ; ahn8_file.c:328      LDXI16 RP2,[RP0+0]
.org 0x3812
    LDXI16 RP3,[RP1+0] ; ahn8_file.c:329      LDXI16 RP3,[RP1+0]
.org 0x3815
    ADD16 RP2,RP3 ; ahn8_file.c:330      ADD16 RP2,RP3
.org 0x3817
    STXI16 [RP0+0],RP2 ; ahn8_file.c:331      STXI16 [RP0+0],RP2
.org 0x381A
    LDXI16 RP2,[RP0+2] ; ahn8_file.c:332      LDXI16 RP2,[RP0+2]
.org 0x381D
    LDXI16 RP3,[RP1+2] ; ahn8_file.c:333      LDXI16 RP3,[RP1+2]
.org 0x3820
    ADC16 RP2,RP3 ; ahn8_file.c:334      ADC16 RP2,RP3
.org 0x3822
    STXI16 [RP0+2],RP2 ; ahn8_file.c:335      STXI16 [RP0+2],RP2
.org 0x3825
    POP16 RP3 ; ahn8_file.c:336      POP16 RP3
.org 0x3827
    LDI16 RP1,0x8365 ; ahn8_file.c:337      LDI16 RP1,g_pos_28+0
.org 0x382B
    CALL 0x3CFA ; ahn8_file.c:338      CALL __os_copy4
.org 0x382E
    LD16 RP0,[0x8361] ; ahn8_file.c:339      LD16 RP0,[g_last_24]
.org 0x3832
    JR +4 ; ahn8_file.c:340      JR L_32
.org 0x3834
    LDI16 RP0,0x0000 ; ahn8_file.c:342      LDI16 RP0,0
.org 0x3838
    LDI16 RP1,0x0010 ; ahn8_file.c:344      LDI16 RP1,16
.org 0x383C
    ADD16 RP3,RP1 ; ahn8_file.c:345      ADD16 RP3,RP1
.org 0x383E
    RET ; ahn8_file.c:346      RET
.org 0x383F
    LDI16 RP1,0x00A2 ; ahn8_file.c:350      LDI16 RP1,162
.org 0x3843
    SUB16 RP3,RP1 ; ahn8_file.c:351      SUB16 RP3,RP1
.org 0x3845
    LDI16 RP1,0xA000 ; ahn8_file.c:352      LDI16 RP1,0xA000
.org 0x3849
    CMP16 RP3,RP1 ; ahn8_file.c:353      CMP16 RP3,RP1
.org 0x384B
    BHS +3 ; ahn8_file.c:354      BHS +3
.org 0x384D
    JMP 0x3CF7 ; ahn8_file.c:355      JMP __frame_fault
.org 0x3850
    LDS16 RP0,[SP+6] ; ahn8_file.c:356      LDS16 RP0,[SP+6]
.org 0x3853
    STXI16 [RP3+0],RP0 ; ahn8_file.c:357      STXI16 [RP3+0],RP0
.org 0x3856
    LDS16 RP0,[SP+4] ; ahn8_file.c:358      LDS16 RP0,[SP+4]
.org 0x3859
    STXI16 [RP3+2],RP0 ; ahn8_file.c:359      STXI16 [RP3+2],RP0
.org 0x385C
    LDS16 RP0,[SP+2] ; ahn8_file.c:360      LDS16 RP0,[SP+2]
.org 0x385F
    STXI16 [RP3+4],RP0 ; ahn8_file.c:361      STXI16 [RP3+4],RP0
.org 0x3862
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:373      LDXI16 RP0,[RP3+0]
.org 0x3865
    LDI16 RP1,0x0001 ; ahn8_file.c:374      LDI16 RP1,0x0001
.org 0x3869
    CMP16 RP0,RP1 ; ahn8_file.c:375      CMP16 RP0,RP1
.org 0x386B
    BNE +32 ; ahn8_file.c:376      BNE L_53
.org 0x386D
    LD16 RP0,[0x835F] ; ahn8_file.c:378      LD16 RP0,[g_mode_22]
.org 0x3871
    LDI16 RP1,0x0002 ; ahn8_file.c:379      LDI16 RP1,0x0002
.org 0x3875
    CMP16 RP0,RP1 ; ahn8_file.c:380      CMP16 RP0,RP1
.org 0x3877
    LDI16 RP0,0x0001 ; ahn8_file.c:381      LDI16 RP0,1
.org 0x387B
    BNE +4 ; ahn8_file.c:382      BNE +4
.org 0x387D
    LDI16 RP0,0x0000 ; ahn8_file.c:383      LDI16 RP0,0
.org 0x3881
    OR R0,R1 ; ahn8_file.c:384      OR R0,R1
.org 0x3883
    LDI16 RP0,0x0000 ; ahn8_file.c:385      LDI16 RP0,0
.org 0x3887
    BEQ +2 ; ahn8_file.c:386      BEQ +2
.org 0x3889
    INC16 RP0 ; ahn8_file.c:387      INC16 RP0
.org 0x388B
    JR +4 ; ahn8_file.c:388      JR L_54
.org 0x388D
    LDI16 RP0,0x0001 ; ahn8_file.c:390      LDI16 RP0,1
.org 0x3891
    OR R0,R1 ; ahn8_file.c:392      OR R0,R1
.org 0x3893
    BEQ +11 ; ahn8_file.c:393      BEQ L_51
.org 0x3895
    LDI16 RP0,0x0103 ; ahn8_file.c:395      LDI16 RP0,0x0103
.org 0x3899
    ST16 [0x8361],RP0 ; ahn8_file.c:396      ST16 [g_last_24+0],RP0
.org 0x389D
    JMP 0x3AC1 ; ahn8_file.c:397      JMP L_39
.org 0x38A0
    LDI16 RP0,0x8365 ; ahn8_file.c:400      LDI16 RP0,g_pos_28
.org 0x38A4
    LDI16 RP1,0x0096 ; ahn8_file.c:401      LDI16 RP1,150
.org 0x38A8
    ADD16 RP1,RP3 ; ahn8_file.c:402      ADD16 RP1,RP3
.org 0x38AA
    CALL 0x3CFA ; ahn8_file.c:403      CALL __os_copy4
.org 0x38AD
    MOV16 RP0,RP1 ; ahn8_file.c:404      MOV16 RP0,RP1
.org 0x38AF
    PUSH16 RP0 ; ahn8_file.c:405      PUSH16 RP0
.org 0x38B1
    LDI16 RP0,0x4000 ; ahn8_file.c:406      LDI16 RP0,0x4000
.org 0x38B5
    MOV16 RP2,RP0 ; ahn8_file.c:407      MOV16 RP2,RP0
.org 0x38B7
    LDI16 RP0,0x009A ; ahn8_file.c:408      LDI16 RP0,154
.org 0x38BB
    ADD16 RP0,RP3 ; ahn8_file.c:409      ADD16 RP0,RP3
.org 0x38BD
    STX16 [RP0],RP2 ; ahn8_file.c:410      STX16 [RP0],RP2
.org 0x38BF
    LDI16 RP1,0x0000 ; ahn8_file.c:411      LDI16 RP1,0
.org 0x38C3
    STXI16 [RP0+2],RP1 ; ahn8_file.c:412      STXI16 [RP0+2],RP1
.org 0x38C6
    MOV16 RP1,RP0 ; ahn8_file.c:413      MOV16 RP1,RP0
.org 0x38C8
    POP16 RP0 ; ahn8_file.c:414      POP16 RP0
.org 0x38CA
    PUSH16 RP3 ; ahn8_file.c:415      PUSH16 RP3
.org 0x38CC
    LDXI16 RP2,[RP0+2] ; ahn8_file.c:416      LDXI16 RP2,[RP0+2]
.org 0x38CF
    LDXI16 RP3,[RP1+2] ; ahn8_file.c:417      LDXI16 RP3,[RP1+2]
.org 0x38D2
    CMP16 RP2,RP3 ; ahn8_file.c:418      CMP16 RP2,RP3
.org 0x38D4
    BLO +16 ; ahn8_file.c:419      BLO L_59
.org 0x38D6
    BNE +20 ; ahn8_file.c:420      BNE L_60
.org 0x38D8
    LDXI16 RP2,[RP0+0] ; ahn8_file.c:421      LDXI16 RP2,[RP0+0]
.org 0x38DB
    LDXI16 RP3,[RP1+0] ; ahn8_file.c:422      LDXI16 RP3,[RP1+0]
.org 0x38DE
    CMP16 RP2,RP3 ; ahn8_file.c:423      CMP16 RP2,RP3
.org 0x38E0
    BLO +4 ; ahn8_file.c:424      BLO L_59
.org 0x38E2
    BNE +8 ; ahn8_file.c:425      BNE L_60
.org 0x38E4
    JR +12 ; ahn8_file.c:426      JR L_61
.org 0x38E6
    LDI16 RP0,0x0000 ; ahn8_file.c:428      LDI16 RP0,0
.org 0x38EA
    JR +10 ; ahn8_file.c:429      JR L_62
.org 0x38EC
    LDI16 RP0,0x0001 ; ahn8_file.c:431      LDI16 RP0,1
.org 0x38F0
    JR +4 ; ahn8_file.c:432      JR L_62
.org 0x38F2
    LDI16 RP0,0x0000 ; ahn8_file.c:434      LDI16 RP0,0
.org 0x38F6
    POP16 RP3 ; ahn8_file.c:436      POP16 RP3
.org 0x38F8
    OR R0,R1 ; ahn8_file.c:437      OR R0,R1
.org 0x38FA
    BNE +62 ; ahn8_file.c:438      BNE L_57
.org 0x38FC
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:440      LDXI16 RP0,[RP3+4]
.org 0x38FF
    PUSH16 RP0 ; ahn8_file.c:441      PUSH16 RP0
.org 0x3901
    LDI16 RP0,0x4000 ; ahn8_file.c:442      LDI16 RP0,0x4000
.org 0x3905
    PUSH16 RP0 ; ahn8_file.c:443      PUSH16 RP0
.org 0x3907
    LDI16 RP0,0x8365 ; ahn8_file.c:444      LDI16 RP0,g_pos_28
.org 0x390B
    LDI16 RP1,0x009E ; ahn8_file.c:445      LDI16 RP1,158
.org 0x390F
    ADD16 RP1,RP3 ; ahn8_file.c:446      ADD16 RP1,RP3
.org 0x3911
    CALL 0x3CFA ; ahn8_file.c:447      CALL __os_copy4
.org 0x3914
    MOV16 RP0,RP1 ; ahn8_file.c:448      MOV16 RP0,RP1
.org 0x3916
    LDX16 RP0,[RP0] ; ahn8_file.c:449      LDX16 RP0,[RP0]
.org 0x3918
    MOV16 RP1,RP0 ; ahn8_file.c:450      MOV16 RP1,RP0
.org 0x391A
    POP16 RP0 ; ahn8_file.c:451      POP16 RP0
.org 0x391C
    SUB16 RP0,RP1 ; ahn8_file.c:452      SUB16 RP0,RP1
.org 0x391E
    MOV16 RP1,RP0 ; ahn8_file.c:453      MOV16 RP1,RP0
.org 0x3920
    POP16 RP0 ; ahn8_file.c:454      POP16 RP0
.org 0x3922
    CMP16 RP0,RP1 ; ahn8_file.c:455      CMP16 RP0,RP1
.org 0x3924
    LDI16 RP0,0x0001 ; ahn8_file.c:456      LDI16 RP0,1
.org 0x3928
    BHI +4 ; ahn8_file.c:457      BHI +4
.org 0x392A
    LDI16 RP0,0x0000 ; ahn8_file.c:458      LDI16 RP0,0
.org 0x392E
    OR R0,R1 ; ahn8_file.c:459      OR R0,R1
.org 0x3930
    LDI16 RP0,0x0000 ; ahn8_file.c:460      LDI16 RP0,0
.org 0x3934
    BEQ +2 ; ahn8_file.c:461      BEQ +2
.org 0x3936
    INC16 RP0 ; ahn8_file.c:462      INC16 RP0
.org 0x3938
    JR +4 ; ahn8_file.c:463      JR L_58
.org 0x393A
    LDI16 RP0,0x0001 ; ahn8_file.c:465      LDI16 RP0,1
.org 0x393E
    OR R0,R1 ; ahn8_file.c:467      OR R0,R1
.org 0x3940
    BEQ +11 ; ahn8_file.c:468      BEQ L_55
.org 0x3942
    LDI16 RP0,0x0104 ; ahn8_file.c:470      LDI16 RP0,0x0104
.org 0x3946
    ST16 [0x8361],RP0 ; ahn8_file.c:471      ST16 [g_last_24+0],RP0
.org 0x394A
    JMP 0x3AC1 ; ahn8_file.c:472      JMP L_39
.org 0x394D
    LDI16 RP0,0x8365 ; ahn8_file.c:475      LDI16 RP0,g_pos_28
.org 0x3951
    LDI16 RP1,0x0096 ; ahn8_file.c:476      LDI16 RP1,150
.org 0x3955
    ADD16 RP1,RP3 ; ahn8_file.c:477      ADD16 RP1,RP3
.org 0x3957
    CALL 0x3CFA ; ahn8_file.c:478      CALL __os_copy4
.org 0x395A
    MOV16 RP0,RP1 ; ahn8_file.c:479      MOV16 RP0,RP1
.org 0x395C
    LDX16 RP0,[RP0] ; ahn8_file.c:480      LDX16 RP0,[RP0]
.org 0x395E
    LDXI16 RP1,[RP3+4] ; ahn8_file.c:481      LDXI16 RP1,[RP3+4]
.org 0x3961
    ADD16 RP0,RP1 ; ahn8_file.c:482      ADD16 RP0,RP1
.org 0x3963
    STXI16 [RP3+6],RP0 ; ahn8_file.c:483      STXI16 [RP3+6],RP0
.org 0x3966
    LDI16 RP0,0x8365 ; ahn8_file.c:484      LDI16 RP0,g_pos_28
.org 0x396A
    LDI16 RP1,0x0096 ; ahn8_file.c:485      LDI16 RP1,150
.org 0x396E
    ADD16 RP1,RP3 ; ahn8_file.c:486      ADD16 RP1,RP3
.org 0x3970
    CALL 0x3CFA ; ahn8_file.c:487      CALL __os_copy4
.org 0x3973
    MOV16 RP0,RP1 ; ahn8_file.c:488      MOV16 RP0,RP1
.org 0x3975
    LDX16 RP0,[RP0] ; ahn8_file.c:489      LDX16 RP0,[RP0]
.org 0x3977
    STXI16 [RP3+10],RP0 ; ahn8_file.c:490      STXI16 [RP3+10],RP0
.org 0x397A
    CALL 0x0FB2 ; ahn8_file.c:491      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x397D
    STXI16 [RP3+8],RP0 ; ahn8_file.c:492      STXI16 [RP3+8],RP0
.org 0x3980
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:495      LDXI16 RP0,[RP3+4]
.org 0x3983
    OR R0,R1 ; ahn8_file.c:496      OR R0,R1
.org 0x3985
    BNE +3 ; ahn8_file.c:497      BNE +3
.org 0x3987
    JMP 0x3A86 ; ahn8_file.c:498      JMP L_66
.org 0x398A
    LDI16 RP0,0x0008 ; ahn8_file.c:500      LDI16 RP0,0x0008
.org 0x398E
    PUSH16 RP0 ; ahn8_file.c:501      PUSH16 RP0
.org 0x3990
    LDXI16 RP0,[RP3+10] ; ahn8_file.c:502      LDXI16 RP0,[RP3+10]
.org 0x3993
    MOV R0,R1 ; ahn8_file.c:503      MOV R0,R1
.org 0x3995
    LDI R1,0x00 ; ahn8_file.c:504      LDI R1,0
.org 0x3998
    LDI R2,0x04 ; ahn8_file.c:505      LDI R2,4
.org 0x399B
    SHR R1 ; ahn8_file.c:507      SHR R1
.org 0x399D
    RCR R0 ; ahn8_file.c:508      RCR R0
.org 0x399F
    DEC R2 ; ahn8_file.c:509      DEC R2
.org 0x39A1
    BNE -8 ; ahn8_file.c:510      BNE L_68
.org 0x39A3
    MOV16 RP1,RP0 ; ahn8_file.c:511      MOV16 RP1,RP0
.org 0x39A5
    POP16 RP0 ; ahn8_file.c:512      POP16 RP0
.org 0x39A7
    ADD16 RP0,RP1 ; ahn8_file.c:513      ADD16 RP0,RP1
.org 0x39A9
    STXI16 [RP3+14],RP0 ; ahn8_file.c:514      STXI16 [RP3+14],RP0
.org 0x39AC
    LDXI16 RP0,[RP3+10] ; ahn8_file.c:515      LDXI16 RP0,[RP3+10]
.org 0x39AF
    ANDI R1,0x0F ; ahn8_file.c:516      ANDI R1,15
.org 0x39B2
    STXI16 [RP3+16],RP0 ; ahn8_file.c:517      STXI16 [RP3+16],RP0
.org 0x39B5
    LDI16 RP0,0x1000 ; ahn8_file.c:519      LDI16 RP0,0x1000
.org 0x39B9
    LDXI16 RP1,[RP3+16] ; ahn8_file.c:520      LDXI16 RP1,[RP3+16]
.org 0x39BC
    SUB16 RP0,RP1 ; ahn8_file.c:521      SUB16 RP0,RP1
.org 0x39BE
    STXI16 [RP3+12],RP0 ; ahn8_file.c:522      STXI16 [RP3+12],RP0
.org 0x39C1
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:523      LDXI16 RP0,[RP3+12]
.org 0x39C4
    LDI16 RP1,0x0080 ; ahn8_file.c:524      LDI16 RP1,0x0080
.org 0x39C8
    CMP16 RP0,RP1 ; ahn8_file.c:525      CMP16 RP0,RP1
.org 0x39CA
    BLS +7 ; ahn8_file.c:526      BLS L_69
.org 0x39CC
    LDI16 RP0,0x0080 ; ahn8_file.c:528      LDI16 RP0,0x0080
.org 0x39D0
    STXI16 [RP3+12],RP0 ; ahn8_file.c:529      STXI16 [RP3+12],RP0
.org 0x39D3
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:531      LDXI16 RP0,[RP3+12]
.org 0x39D6
    LDXI16 RP1,[RP3+4] ; ahn8_file.c:532      LDXI16 RP1,[RP3+4]
.org 0x39D9
    CMP16 RP0,RP1 ; ahn8_file.c:533      CMP16 RP0,RP1
.org 0x39DB
    BLS +6 ; ahn8_file.c:534      BLS L_71
.org 0x39DD
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:536      LDXI16 RP0,[RP3+4]
.org 0x39E0
    STXI16 [RP3+12],RP0 ; ahn8_file.c:537      STXI16 [RP3+12],RP0
.org 0x39E3
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:540      LDXI16 RP0,[RP3+2]
.org 0x39E6
    PUSH16 RP0 ; ahn8_file.c:541      PUSH16 RP0
.org 0x39E8
    LDI16 RP0,0x0014 ; ahn8_file.c:542      LDI16 RP0,20
.org 0x39EC
    ADD16 RP0,RP3 ; ahn8_file.c:543      ADD16 RP0,RP3
.org 0x39EE
    PUSH16 RP0 ; ahn8_file.c:544      PUSH16 RP0
.org 0x39F0
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:545      LDXI16 RP0,[RP3+12]
.org 0x39F3
    PUSH16 RP0 ; ahn8_file.c:546      PUSH16 RP0
.org 0x39F5
    CALL 0x3D07 ; ahn8_file.c:547      CALL c_61686E385F66735F636F7079
.org 0x39F8
    ADJSP +6 ; ahn8_file.c:548      ADJSP +6
.org 0x39FA
    LDXI16 RP0,[RP3+14] ; ahn8_file.c:550      LDXI16 RP0,[RP3+14]
.org 0x39FD
    PUSH16 RP0 ; ahn8_file.c:551      PUSH16 RP0
.org 0x39FF
    CALL 0x0F8E ; ahn8_file.c:552      CALL c_61686E385F62616E6B5F73656C656374
.org 0x3A02
    ADJSP +2 ; ahn8_file.c:553      ADJSP +2
.org 0x3A04
    STXI16 [RP3+18],RP0 ; ahn8_file.c:554      STXI16 [RP3+18],RP0
.org 0x3A07
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:555      LDXI16 RP0,[RP3+18]
.org 0x3A0A
    OR R0,R1 ; ahn8_file.c:556      OR R0,R1
.org 0x3A0C
    BEQ +10 ; ahn8_file.c:557      BEQ L_73
.org 0x3A0E
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:559      LDXI16 RP0,[RP3+18]
.org 0x3A11
    ST16 [0x8361],RP0 ; ahn8_file.c:560      ST16 [g_last_24+0],RP0
.org 0x3A15
    JMP 0x3AC1 ; ahn8_file.c:561      JMP L_39
.org 0x3A18
    LDI16 RP0,0xE000 ; ahn8_file.c:564      LDI16 RP0,0xE000
.org 0x3A1C
    LDXI16 RP1,[RP3+16] ; ahn8_file.c:565      LDXI16 RP1,[RP3+16]
.org 0x3A1F
    ADD16 RP0,RP1 ; ahn8_file.c:566      ADD16 RP0,RP1
.org 0x3A21
    LDI16 RP1,0x0094 ; ahn8_file.c:567      LDI16 RP1,148
.org 0x3A25
    ADD16 RP1,RP3 ; ahn8_file.c:568      ADD16 RP1,RP3
.org 0x3A27
    STX16 [RP1],RP0 ; ahn8_file.c:569      STX16 [RP1],RP0
.org 0x3A29
    LDI16 RP0,0x0014 ; ahn8_file.c:570      LDI16 RP0,20
.org 0x3A2D
    ADD16 RP0,RP3 ; ahn8_file.c:571      ADD16 RP0,RP3
.org 0x3A2F
    PUSH16 RP0 ; ahn8_file.c:572      PUSH16 RP0
.org 0x3A31
    LDI16 RP0,0x0094 ; ahn8_file.c:573      LDI16 RP0,148
.org 0x3A35
    ADD16 RP0,RP3 ; ahn8_file.c:574      ADD16 RP0,RP3
.org 0x3A37
    LDX16 RP0,[RP0] ; ahn8_file.c:575      LDX16 RP0,[RP0]
.org 0x3A39
    PUSH16 RP0 ; ahn8_file.c:576      PUSH16 RP0
.org 0x3A3B
    LDXI16 RP0,[RP3+12] ; ahn8_file.c:577      LDXI16 RP0,[RP3+12]
.org 0x3A3E
    PUSH16 RP0 ; ahn8_file.c:578      PUSH16 RP0
.org 0x3A40
    CALL 0x3D07 ; ahn8_file.c:579      CALL c_61686E385F66735F636F7079
.org 0x3A43
    ADJSP +6 ; ahn8_file.c:580      ADJSP +6
.org 0x3A45
    LDXI16 RP0,[RP3+8] ; ahn8_file.c:582      LDXI16 RP0,[RP3+8]
.org 0x3A48
    PUSH16 RP0 ; ahn8_file.c:583      PUSH16 RP0
.org 0x3A4A
    CALL 0x0F8E ; ahn8_file.c:584      CALL c_61686E385F62616E6B5F73656C656374
.org 0x3A4D
    ADJSP +2 ; ahn8_file.c:585      ADJSP +2
.org 0x3A4F
    STXI16 [RP3+18],RP0 ; ahn8_file.c:586      STXI16 [RP3+18],RP0
.org 0x3A52
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:587      LDXI16 RP0,[RP3+18]
.org 0x3A55
    OR R0,R1 ; ahn8_file.c:588      OR R0,R1
.org 0x3A57
    BEQ +9 ; ahn8_file.c:589      BEQ L_75
.org 0x3A59
    LDXI16 RP0,[RP3+18] ; ahn8_file.c:591      LDXI16 RP0,[RP3+18]
.org 0x3A5C
    ST16 [0x8361],RP0 ; ahn8_file.c:592      ST16 [g_last_24+0],RP0
.org 0x3A60
    JR +95 ; ahn8_file.c:593      JR L_39
.org 0x3A62
    LDXI16 RP0,[RP3+2] ; ahn8_file.c:596      LDXI16 RP0,[RP3+2]
.org 0x3A65
    LDXI16 RP1,[RP3+12] ; ahn8_file.c:597      LDXI16 RP1,[RP3+12]
.org 0x3A68
    ADD16 RP0,RP1 ; ahn8_file.c:598      ADD16 RP0,RP1
.org 0x3A6A
    STXI16 [RP3+2],RP0 ; ahn8_file.c:599      STXI16 [RP3+2],RP0
.org 0x3A6D
    LDXI16 RP0,[RP3+10] ; ahn8_file.c:600      LDXI16 RP0,[RP3+10]
.org 0x3A70
    LDXI16 RP1,[RP3+12] ; ahn8_file.c:601      LDXI16 RP1,[RP3+12]
.org 0x3A73
    ADD16 RP0,RP1 ; ahn8_file.c:602      ADD16 RP0,RP1
.org 0x3A75
    STXI16 [RP3+10],RP0 ; ahn8_file.c:603      STXI16 [RP3+10],RP0
.org 0x3A78
    LDXI16 RP0,[RP3+4] ; ahn8_file.c:604      LDXI16 RP0,[RP3+4]
.org 0x3A7B
    LDXI16 RP1,[RP3+12] ; ahn8_file.c:605      LDXI16 RP1,[RP3+12]
.org 0x3A7E
    SUB16 RP0,RP1 ; ahn8_file.c:606      SUB16 RP0,RP1
.org 0x3A80
    STXI16 [RP3+4],RP0 ; ahn8_file.c:607      STXI16 [RP3+4],RP0
.org 0x3A83
    JMP 0x3980 ; ahn8_file.c:611      JMP L_64
.org 0x3A86
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:615      LDXI16 RP0,[RP3+6]
.org 0x3A89
    MOV16 RP2,RP0 ; ahn8_file.c:616      MOV16 RP2,RP0
.org 0x3A8B
    LDI16 RP0,0x0096 ; ahn8_file.c:617      LDI16 RP0,150
.org 0x3A8F
    ADD16 RP0,RP3 ; ahn8_file.c:618      ADD16 RP0,RP3
.org 0x3A91
    STX16 [RP0],RP2 ; ahn8_file.c:619      STX16 [RP0],RP2
.org 0x3A93
    LDI16 RP1,0x0000 ; ahn8_file.c:620      LDI16 RP1,0
.org 0x3A97
    STXI16 [RP0+2],RP1 ; ahn8_file.c:621      STXI16 [RP0+2],RP1
.org 0x3A9A
    LDI16 RP1,0x8365 ; ahn8_file.c:622      LDI16 RP1,g_pos_28+0
.org 0x3A9E
    CALL 0x3CFA ; ahn8_file.c:623      CALL __os_copy4
.org 0x3AA1
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:624      LDXI16 RP0,[RP3+6]
.org 0x3AA4
    LD16 RP1,[0x8363] ; ahn8_file.c:625      LD16 RP1,[g_len_26]
.org 0x3AA8
    CMP16 RP0,RP1 ; ahn8_file.c:626      CMP16 RP0,RP1
.org 0x3AAA
    BLS +7 ; ahn8_file.c:627      BLS L_77
.org 0x3AAC
    LDXI16 RP0,[RP3+6] ; ahn8_file.c:629      LDXI16 RP0,[RP3+6]
.org 0x3AAF
    ST16 [0x8363],RP0 ; ahn8_file.c:630      ST16 [g_len_26+0],RP0
.org 0x3AB3
    LDI16 RP0,0x0000 ; ahn8_file.c:632      LDI16 RP0,0x0000
.org 0x3AB7
    ST16 [0x8361],RP0 ; ahn8_file.c:633      ST16 [g_last_24+0],RP0
.org 0x3ABB
    JR +4 ; ahn8_file.c:634      JR L_39
.org 0x3ABD
    LDI16 RP0,0x0000 ; ahn8_file.c:636      LDI16 RP0,0
.org 0x3AC1
    LDI16 RP1,0x00A2 ; ahn8_file.c:638      LDI16 RP1,162
.org 0x3AC5
    ADD16 RP3,RP1 ; ahn8_file.c:639      ADD16 RP3,RP1
.org 0x3AC7
    RET ; ahn8_file.c:640      RET
.org 0x3AC8
    LDI16 RP1,0x000A ; ahn8_file.c:644      LDI16 RP1,10
.org 0x3ACC
    SUB16 RP3,RP1 ; ahn8_file.c:645      SUB16 RP3,RP1
.org 0x3ACE
    LDI16 RP1,0xA000 ; ahn8_file.c:646      LDI16 RP1,0xA000
.org 0x3AD2
    CMP16 RP3,RP1 ; ahn8_file.c:647      CMP16 RP3,RP1
.org 0x3AD4
    BHS +3 ; ahn8_file.c:648      BHS +3
.org 0x3AD6
    JMP 0x3CF7 ; ahn8_file.c:649      JMP __frame_fault
.org 0x3AD9
    LDS16 RP0,[SP+2] ; ahn8_file.c:650      LDS16 RP0,[SP+2]
.org 0x3ADC
    STXI16 [RP3+0],RP0 ; ahn8_file.c:651      STXI16 [RP3+0],RP0
.org 0x3ADF
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:654      LDXI16 RP0,[RP3+0]
.org 0x3AE2
    LDI16 RP1,0x0001 ; ahn8_file.c:655      LDI16 RP1,0x0001
.org 0x3AE6
    CMP16 RP0,RP1 ; ahn8_file.c:656      CMP16 RP0,RP1
.org 0x3AE8
    BNE +26 ; ahn8_file.c:657      BNE L_84
.org 0x3AEA
    LD16 RP0,[0x835F] ; ahn8_file.c:659      LD16 RP0,[g_mode_22]
.org 0x3AEE
    OR R0,R1 ; ahn8_file.c:660      OR R0,R1
.org 0x3AF0
    LDI16 RP0,0x0000 ; ahn8_file.c:661      LDI16 RP0,0
.org 0x3AF4
    BNE +2 ; ahn8_file.c:662      BNE +2
.org 0x3AF6
    INC16 RP0 ; ahn8_file.c:663      INC16 RP0
.org 0x3AF8
    OR R0,R1 ; ahn8_file.c:664      OR R0,R1
.org 0x3AFA
    LDI16 RP0,0x0000 ; ahn8_file.c:665      LDI16 RP0,0
.org 0x3AFE
    BEQ +2 ; ahn8_file.c:666      BEQ +2
.org 0x3B00
    INC16 RP0 ; ahn8_file.c:667      INC16 RP0
.org 0x3B02
    JR +4 ; ahn8_file.c:668      JR L_85
.org 0x3B04
    LDI16 RP0,0x0001 ; ahn8_file.c:670      LDI16 RP0,1
.org 0x3B08
    OR R0,R1 ; ahn8_file.c:672      OR R0,R1
.org 0x3B0A
    BEQ +10 ; ahn8_file.c:673      BEQ L_82
.org 0x3B0C
    LDI16 RP0,0x0103 ; ahn8_file.c:675      LDI16 RP0,0x0103
.org 0x3B10
    ST16 [0x8361],RP0 ; ahn8_file.c:676      ST16 [g_last_24+0],RP0
.org 0x3B14
    JR +64 ; ahn8_file.c:677      JR L_79
.org 0x3B16
    LD16 RP0,[0x835F] ; ahn8_file.c:680      LD16 RP0,[g_mode_22]
.org 0x3B1A
    LDI16 RP1,0x0002 ; ahn8_file.c:681      LDI16 RP1,0x0002
.org 0x3B1E
    CMP16 RP0,RP1 ; ahn8_file.c:682      CMP16 RP0,RP1
.org 0x3B20
    BNE +23 ; ahn8_file.c:683      BNE L_86
.org 0x3B22
    LDI16 RP0,0x8369 ; ahn8_file.c:685      LDI16 RP0,g_filename_32
.org 0x3B26
    PUSH16 RP0 ; ahn8_file.c:686      PUSH16 RP0
.org 0x3B28
    LD16 RP0,[0x8363] ; ahn8_file.c:687      LD16 RP0,[g_len_26]
.org 0x3B2C
    PUSH16 RP0 ; ahn8_file.c:688      PUSH16 RP0
.org 0x3B2E
    CALL 0x760D ; ahn8_file.c:689      CALL c_61686E385F66735F7265706C6163655F62616E6B6564
.org 0x3B31
    ADJSP +4 ; ahn8_file.c:690      ADJSP +4
.org 0x3B33
    ST16 [0x8361],RP0 ; ahn8_file.c:691      ST16 [g_last_24+0],RP0
.org 0x3B37
    JR +11 ; ahn8_file.c:693      JR L_87
.org 0x3B39
    CALL 0x4D3D ; ahn8_file.c:696      CALL c_61686E385F66735F636C6F7365
.org 0x3B3C
    LDI16 RP0,0x0000 ; ahn8_file.c:697      LDI16 RP0,0x0000
.org 0x3B40
    ST16 [0x8361],RP0 ; ahn8_file.c:698      ST16 [g_last_24+0],RP0
.org 0x3B44
    LDI16 RP0,0x0000 ; ahn8_file.c:702      LDI16 RP0,0x0000
.org 0x3B48
    ST16 [0x835F],RP0 ; ahn8_file.c:703      ST16 [g_mode_22+0],RP0
.org 0x3B4C
    LD16 RP0,[0x8361] ; ahn8_file.c:704      LD16 RP0,[g_last_24]
.org 0x3B50
    JR +4 ; ahn8_file.c:705      JR L_79
.org 0x3B52
    LDI16 RP0,0x0000 ; ahn8_file.c:707      LDI16 RP0,0
.org 0x3B56
    LDI16 RP1,0x000A ; ahn8_file.c:709      LDI16 RP1,10
.org 0x3B5A
    ADD16 RP3,RP1 ; ahn8_file.c:710      ADD16 RP3,RP1
.org 0x3B5C
    RET ; ahn8_file.c:711      RET
.org 0x3B5D
    LDI16 RP1,0x0013 ; ahn8_file.c:715      LDI16 RP1,19
.org 0x3B61
    SUB16 RP3,RP1 ; ahn8_file.c:716      SUB16 RP3,RP1
.org 0x3B63
    LDI16 RP1,0xA000 ; ahn8_file.c:717      LDI16 RP1,0xA000
.org 0x3B67
    CMP16 RP3,RP1 ; ahn8_file.c:718      CMP16 RP3,RP1
.org 0x3B69
    BHS +3 ; ahn8_file.c:719      BHS +3
.org 0x3B6B
    JMP 0x3CF7 ; ahn8_file.c:720      JMP __frame_fault
.org 0x3B6E
    LDS16 RP0,[SP+2] ; ahn8_file.c:721      LDS16 RP0,[SP+2]
.org 0x3B71
    STXI16 [RP3+0],RP0 ; ahn8_file.c:722      STXI16 [RP3+0],RP0
.org 0x3B74
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:728      LDXI16 RP0,[RP3+0]
.org 0x3B77
    LDX R0,[RP0] ; ahn8_file.c:729      LDX R0,[RP0]
.org 0x3B79
    LDI R1,0x00 ; ahn8_file.c:730      LDI R1,0
.org 0x3B7C
    LDI16 RP1,0x002F ; ahn8_file.c:731      LDI16 RP1,0x002F
.org 0x3B80
    CMP16 RP0,RP1 ; ahn8_file.c:732      CMP16 RP0,RP1
.org 0x3B82
    BNE +12 ; ahn8_file.c:733      BNE L_96
.org 0x3B84
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:735      LDXI16 RP0,[RP3+0]
.org 0x3B87
    MOV16 RP2,RP0 ; ahn8_file.c:736      MOV16 RP2,RP0
.org 0x3B89
    INC16 RP0 ; ahn8_file.c:737      INC16 RP0
.org 0x3B8B
    STXI16 [RP3+0],RP0 ; ahn8_file.c:738      STXI16 [RP3+0],RP0
.org 0x3B8E
    MOV16 RP0,RP2 ; ahn8_file.c:739      MOV16 RP0,RP2
.org 0x3B90
    CALL 0x4582 ; ahn8_file.c:742      CALL c_61686E385F66735F726F6F74
.org 0x3B93
    STXI16 [RP3+17],RP0 ; ahn8_file.c:743      STXI16 [RP3+17],RP0
.org 0x3B96
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:744      LDXI16 RP0,[RP3+17]
.org 0x3B99
    OR R0,R1 ; ahn8_file.c:745      OR R0,R1
.org 0x3B9B
    BEQ +6 ; ahn8_file.c:746      BEQ L_98
.org 0x3B9D
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:748      LDXI16 RP0,[RP3+17]
.org 0x3BA0
    JMP 0x3CF0 ; ahn8_file.c:749      JMP L_90
.org 0x3BA3
    LDI16 RP0,0x0000 ; ahn8_file.c:753      LDI16 RP0,0x0000
.org 0x3BA7
    STXI16 [RP3+15],RP0 ; ahn8_file.c:754      STXI16 [RP3+15],RP0
.org 0x3BAA
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:756      LDXI16 RP0,[RP3+0]
.org 0x3BAD
    LDX R0,[RP0] ; ahn8_file.c:757      LDX R0,[RP0]
.org 0x3BAF
    LDI R1,0x00 ; ahn8_file.c:758      LDI R1,0
.org 0x3BB2
    OR R0,R1 ; ahn8_file.c:759      OR R0,R1
.org 0x3BB4
    BEQ +36 ; ahn8_file.c:760      BEQ L_109
.org 0x3BB6
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:762      LDXI16 RP0,[RP3+0]
.org 0x3BB9
    LDX R0,[RP0] ; ahn8_file.c:763      LDX R0,[RP0]
.org 0x3BBB
    LDI R1,0x00 ; ahn8_file.c:764      LDI R1,0
.org 0x3BBE
    LDI16 RP1,0x002F ; ahn8_file.c:765      LDI16 RP1,0x002F
.org 0x3BC2
    CMP16 RP0,RP1 ; ahn8_file.c:766      CMP16 RP0,RP1
.org 0x3BC4
    LDI16 RP0,0x0001 ; ahn8_file.c:767      LDI16 RP0,1
.org 0x3BC8
    BNE +4 ; ahn8_file.c:768      BNE +4
.org 0x3BCA
    LDI16 RP0,0x0000 ; ahn8_file.c:769      LDI16 RP0,0
.org 0x3BCE
    OR R0,R1 ; ahn8_file.c:770      OR R0,R1
.org 0x3BD0
    LDI16 RP0,0x0000 ; ahn8_file.c:771      LDI16 RP0,0
.org 0x3BD4
    BEQ +2 ; ahn8_file.c:772      BEQ +2
.org 0x3BD6
    INC16 RP0 ; ahn8_file.c:773      INC16 RP0
.org 0x3BD8
    JR +4 ; ahn8_file.c:774      JR L_110
.org 0x3BDA
    LDI16 RP0,0x0000 ; ahn8_file.c:776      LDI16 RP0,0
.org 0x3BDE
    OR R0,R1 ; ahn8_file.c:778      OR R0,R1
.org 0x3BE0
    BEQ +83 ; ahn8_file.c:779      BEQ L_108
.org 0x3BE2
    LDXI16 RP0,[RP3+15] ; ahn8_file.c:781      LDXI16 RP0,[RP3+15]
.org 0x3BE5
    LDI16 RP1,0x000C ; ahn8_file.c:782      LDI16 RP1,0x000C
.org 0x3BE9
    CMP16 RP0,RP1 ; ahn8_file.c:783      CMP16 RP0,RP1
.org 0x3BEB
    BLO +7 ; ahn8_file.c:784      BLO L_112
.org 0x3BED
    LDI16 RP0,0x0082 ; ahn8_file.c:786      LDI16 RP0,0x0082
.org 0x3BF1
    JMP 0x3CF0 ; ahn8_file.c:787      JMP L_90
.org 0x3BF4
    LDI16 RP0,0x0002 ; ahn8_file.c:789      LDI16 RP0,2
.org 0x3BF8
    ADD16 RP0,RP3 ; ahn8_file.c:790      ADD16 RP0,RP3
.org 0x3BFA
    PUSH16 RP0 ; ahn8_file.c:791      PUSH16 RP0
.org 0x3BFC
    LDXI16 RP0,[RP3+15] ; ahn8_file.c:792      LDXI16 RP0,[RP3+15]
.org 0x3BFF
    MOV16 RP2,RP0 ; ahn8_file.c:793      MOV16 RP2,RP0
.org 0x3C01
    INC16 RP0 ; ahn8_file.c:794      INC16 RP0
.org 0x3C03
    STXI16 [RP3+15],RP0 ; ahn8_file.c:795      STXI16 [RP3+15],RP0
.org 0x3C06
    MOV16 RP0,RP2 ; ahn8_file.c:796      MOV16 RP0,RP2
.org 0x3C08
    MOV16 RP1,RP0 ; ahn8_file.c:797      MOV16 RP1,RP0
.org 0x3C0A
    POP16 RP0 ; ahn8_file.c:798      POP16 RP0
.org 0x3C0C
    ADD16 RP0,RP1 ; ahn8_file.c:799      ADD16 RP0,RP1
.org 0x3C0E
    PUSH16 RP0 ; ahn8_file.c:800      PUSH16 RP0
.org 0x3C10
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:801      LDXI16 RP0,[RP3+0]
.org 0x3C13
    MOV16 RP2,RP0 ; ahn8_file.c:802      MOV16 RP2,RP0
.org 0x3C15
    INC16 RP0 ; ahn8_file.c:803      INC16 RP0
.org 0x3C17
    STXI16 [RP3+0],RP0 ; ahn8_file.c:804      STXI16 [RP3+0],RP0
.org 0x3C1A
    MOV16 RP0,RP2 ; ahn8_file.c:805      MOV16 RP0,RP2
.org 0x3C1C
    LDX R0,[RP0] ; ahn8_file.c:806      LDX R0,[RP0]
.org 0x3C1E
    LDI R1,0x00 ; ahn8_file.c:807      LDI R1,0
.org 0x3C21
    PUSH16 RP0 ; ahn8_file.c:808      PUSH16 RP0
.org 0x3C23
    CALL 0x3E16 ; ahn8_file.c:809      CALL c_746F7570706572
.org 0x3C26
    ADJSP +2 ; ahn8_file.c:810      ADJSP +2
.org 0x3C28
    LDI R1,0x00 ; ahn8_file.c:811      LDI R1,0
.org 0x3C2B
    LDI R1,0x00 ; ahn8_file.c:812      LDI R1,0
.org 0x3C2E
    POP16 RP1 ; ahn8_file.c:813      POP16 RP1
.org 0x3C30
    STX [RP1],R0 ; ahn8_file.c:814      STX [RP1],R0
.org 0x3C32
    JMP 0x3BAA ; ahn8_file.c:817      JMP L_106
.org 0x3C35
    LDXI16 RP0,[RP3+15] ; ahn8_file.c:821      LDXI16 RP0,[RP3+15]
.org 0x3C38
    OR R0,R1 ; ahn8_file.c:822      OR R0,R1
.org 0x3C3A
    LDI16 RP0,0x0000 ; ahn8_file.c:823      LDI16 RP0,0
.org 0x3C3E
    BNE +2 ; ahn8_file.c:824      BNE +2
.org 0x3C40
    INC16 RP0 ; ahn8_file.c:825      INC16 RP0
.org 0x3C42
    OR R0,R1 ; ahn8_file.c:826      OR R0,R1
.org 0x3C44
    BEQ +7 ; ahn8_file.c:827      BEQ L_114
.org 0x3C46
    LDI16 RP0,0x0082 ; ahn8_file.c:829      LDI16 RP0,0x0082
.org 0x3C4A
    JMP 0x3CF0 ; ahn8_file.c:830      JMP L_90
.org 0x3C4D
    LDI16 RP0,0x0002 ; ahn8_file.c:832      LDI16 RP0,2
.org 0x3C51
    ADD16 RP0,RP3 ; ahn8_file.c:833      ADD16 RP0,RP3
.org 0x3C53
    LDXI16 RP1,[RP3+15] ; ahn8_file.c:834      LDXI16 RP1,[RP3+15]
.org 0x3C56
    ADD16 RP0,RP1 ; ahn8_file.c:835      ADD16 RP0,RP1
.org 0x3C58
    PUSH16 RP0 ; ahn8_file.c:836      PUSH16 RP0
.org 0x3C5A
    LDI16 RP0,0x0000 ; ahn8_file.c:837      LDI16 RP0,0x0000
.org 0x3C5E
    LDI R1,0x00 ; ahn8_file.c:838      LDI R1,0
.org 0x3C61
    POP16 RP1 ; ahn8_file.c:839      POP16 RP1
.org 0x3C63
    STX [RP1],R0 ; ahn8_file.c:840      STX [RP1],R0
.org 0x3C65
    LDI16 RP0,0x8349 ; ahn8_file.c:843      LDI16 RP0,g_entry_0
.org 0x3C69
    PUSH16 RP0 ; ahn8_file.c:844      PUSH16 RP0
.org 0x3C6B
    CALL 0x4632 ; ahn8_file.c:845      CALL c_61686E385F66735F6E657874
.org 0x3C6E
    ADJSP +2 ; ahn8_file.c:846      ADJSP +2
.org 0x3C70
    STXI16 [RP3+17],RP0 ; ahn8_file.c:847      STXI16 [RP3+17],RP0
.org 0x3C73
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:848      LDXI16 RP0,[RP3+17]
.org 0x3C76
    OR R0,R1 ; ahn8_file.c:849      OR R0,R1
.org 0x3C78
    BEQ +22 ; ahn8_file.c:850      BEQ L_121
.org 0x3C7A
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:852      LDXI16 RP0,[RP3+17]
.org 0x3C7D
    LDI16 RP1,0x0100 ; ahn8_file.c:853      LDI16 RP1,0x0100
.org 0x3C81
    CMP16 RP0,RP1 ; ahn8_file.c:854      CMP16 RP0,RP1
.org 0x3C83
    BNE +6 ; ahn8_file.c:855      BNE L_123
.org 0x3C85
    LDI16 RP0,0x0107 ; ahn8_file.c:857      LDI16 RP0,0x0107
.org 0x3C89
    JR +3 ; ahn8_file.c:858      JR L_124
.org 0x3C8B
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:860      LDXI16 RP0,[RP3+17]
.org 0x3C8E
    JR +96 ; ahn8_file.c:862      JR L_90
.org 0x3C90
    LDI16 RP0,0x0002 ; ahn8_file.c:866      LDI16 RP0,2
.org 0x3C94
    ADD16 RP0,RP3 ; ahn8_file.c:867      ADD16 RP0,RP3
.org 0x3C96
    PUSH16 RP0 ; ahn8_file.c:868      PUSH16 RP0
.org 0x3C98
    LDI16 RP0,0x8349 ; ahn8_file.c:869      LDI16 RP0,g_entry_0
.org 0x3C9C
    PUSH16 RP0 ; ahn8_file.c:870      PUSH16 RP0
.org 0x3C9E
    CALL 0x3D2A ; ahn8_file.c:871      CALL c_737472636D70
.org 0x3CA1
    ADJSP +4 ; ahn8_file.c:872      ADJSP +4
.org 0x3CA3
    OR R0,R1 ; ahn8_file.c:873      OR R0,R1
.org 0x3CA5
    BNE -66 ; ahn8_file.c:874      BNE L_117
.org 0x3CA7
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:879      LDXI16 RP0,[RP3+0]
.org 0x3CAA
    LDX R0,[RP0] ; ahn8_file.c:880      LDX R0,[RP0]
.org 0x3CAC
    LDI R1,0x00 ; ahn8_file.c:881      LDI R1,0
.org 0x3CAF
    OR R0,R1 ; ahn8_file.c:882      OR R0,R1
.org 0x3CB1
    LDI16 RP0,0x0000 ; ahn8_file.c:883      LDI16 RP0,0
.org 0x3CB5
    BNE +2 ; ahn8_file.c:884      BNE +2
.org 0x3CB7
    INC16 RP0 ; ahn8_file.c:885      INC16 RP0
.org 0x3CB9
    OR R0,R1 ; ahn8_file.c:886      OR R0,R1
.org 0x3CBB
    BEQ +6 ; ahn8_file.c:887      BEQ L_125
.org 0x3CBD
    LDI16 RP0,0x0000 ; ahn8_file.c:889      LDI16 RP0,0x0000
.org 0x3CC1
    JR +45 ; ahn8_file.c:890      JR L_90
.org 0x3CC3
    LDXI16 RP0,[RP3+0] ; ahn8_file.c:893      LDXI16 RP0,[RP3+0]
.org 0x3CC6
    MOV16 RP2,RP0 ; ahn8_file.c:894      MOV16 RP2,RP0
.org 0x3CC8
    INC16 RP0 ; ahn8_file.c:895      INC16 RP0
.org 0x3CCA
    STXI16 [RP3+0],RP0 ; ahn8_file.c:896      STXI16 [RP3+0],RP0
.org 0x3CCD
    MOV16 RP0,RP2 ; ahn8_file.c:897      MOV16 RP0,RP2
.org 0x3CCF
    LDI16 RP0,0x8349 ; ahn8_file.c:898      LDI16 RP0,g_entry_0
.org 0x3CD3
    PUSH16 RP0 ; ahn8_file.c:899      PUSH16 RP0
.org 0x3CD5
    CALL 0x45C1 ; ahn8_file.c:900      CALL c_61686E385F66735F656E746572
.org 0x3CD8
    ADJSP +2 ; ahn8_file.c:901      ADJSP +2
.org 0x3CDA
    STXI16 [RP3+17],RP0 ; ahn8_file.c:902      STXI16 [RP3+17],RP0
.org 0x3CDD
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:903      LDXI16 RP0,[RP3+17]
.org 0x3CE0
    OR R0,R1 ; ahn8_file.c:904      OR R0,R1
.org 0x3CE2
    BEQ +5 ; ahn8_file.c:905      BEQ L_127
.org 0x3CE4
    LDXI16 RP0,[RP3+17] ; ahn8_file.c:907      LDXI16 RP0,[RP3+17]
.org 0x3CE7
    JR +7 ; ahn8_file.c:908      JR L_90
.org 0x3CE9
    JMP 0x3BA3 ; ahn8_file.c:913      JMP L_101
.org 0x3CEC
    LDI16 RP0,0x0000 ; ahn8_file.c:917      LDI16 RP0,0
.org 0x3CF0
    LDI16 RP1,0x0013 ; ahn8_file.c:919      LDI16 RP1,19
.org 0x3CF4
    ADD16 RP3,RP1 ; ahn8_file.c:920      ADD16 RP3,RP1
.org 0x3CF6
    RET ; ahn8_file.c:921      RET
.org 0x3CF7
    HALT ; ahn8_file.c:923      HALT
.org 0x3CF8
    JR -3 ; ahn8_file.c:924      JR __frame_fault
.org 0x3CFA
    LDXI16 RP2,[RP0+0] ; ahn8_file.c:926      LDXI16 RP2,[RP0+0]
.org 0x3CFD
    STXI16 [RP1+0],RP2 ; ahn8_file.c:927      STXI16 [RP1+0],RP2
.org 0x3D00
    LDXI16 RP2,[RP0+2] ; ahn8_file.c:928      LDXI16 RP2,[RP0+2]
.org 0x3D03
    STXI16 [RP1+2],RP2 ; ahn8_file.c:929      STXI16 [RP1+2],RP2
.org 0x3D06
    RET ; ahn8_file.c:930      RET
.org 0x3D07
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x3D09
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x3D0C
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x3D0F
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x3D12
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x3D16
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x3D18
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x3D1A
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x3D1C
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x3D1E
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x3D20
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x3D22
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x3D24
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x3D26
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x3D28
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x3D29
    RET ; ahn8_string.c:6      RET
.org 0x3D2A
    LDI16 RP1,0x0008 ; ahn8_string.c:10      LDI16 RP1,8
.org 0x3D2E
    SUB16 RP3,RP1 ; ahn8_string.c:11      SUB16 RP3,RP1
.org 0x3D30
    LDI16 RP1,0xA000 ; ahn8_string.c:12      LDI16 RP1,0xA000
.org 0x3D34
    CMP16 RP3,RP1 ; ahn8_string.c:13      CMP16 RP3,RP1
.org 0x3D36
    BHS +3 ; ahn8_string.c:14      BHS +3
.org 0x3D38
    JMP 0x3DC0 ; ahn8_string.c:15      JMP __frame_fault
.org 0x3D3B
    LDS16 RP0,[SP+4] ; ahn8_string.c:16      LDS16 RP0,[SP+4]
.org 0x3D3E
    STXI16 [RP3+0],RP0 ; ahn8_string.c:17      STXI16 [RP3+0],RP0
.org 0x3D41
    LDS16 RP0,[SP+2] ; ahn8_string.c:18      LDS16 RP0,[SP+2]
.org 0x3D44
    STXI16 [RP3+2],RP0 ; ahn8_string.c:19      STXI16 [RP3+2],RP0
.org 0x3D47
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:23      LDXI16 RP0,[RP3+0]
.org 0x3D4A
    LDX R0,[RP0] ; ahn8_string.c:24      LDX R0,[RP0]
.org 0x3D4C
    LDI R1,0x00 ; ahn8_string.c:25      LDI R1,0
.org 0x3D4F
    OR R0,R1 ; ahn8_string.c:26      OR R0,R1
.org 0x3D51
    BEQ +46 ; ahn8_string.c:27      BEQ L_8
.org 0x3D53
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:29      LDXI16 RP0,[RP3+0]
.org 0x3D56
    LDX R0,[RP0] ; ahn8_string.c:30      LDX R0,[RP0]
.org 0x3D58
    LDI R1,0x00 ; ahn8_string.c:31      LDI R1,0
.org 0x3D5B
    PUSH16 RP0 ; ahn8_string.c:32      PUSH16 RP0
.org 0x3D5D
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:33      LDXI16 RP0,[RP3+2]
.org 0x3D60
    LDX R0,[RP0] ; ahn8_string.c:34      LDX R0,[RP0]
.org 0x3D62
    LDI R1,0x00 ; ahn8_string.c:35      LDI R1,0
.org 0x3D65
    MOV16 RP1,RP0 ; ahn8_string.c:36      MOV16 RP1,RP0
.org 0x3D67
    POP16 RP0 ; ahn8_string.c:37      POP16 RP0
.org 0x3D69
    CMP16 RP0,RP1 ; ahn8_string.c:38      CMP16 RP0,RP1
.org 0x3D6B
    LDI16 RP0,0x0001 ; ahn8_string.c:39      LDI16 RP0,1
.org 0x3D6F
    BEQ +4 ; ahn8_string.c:40      BEQ +4
.org 0x3D71
    LDI16 RP0,0x0000 ; ahn8_string.c:41      LDI16 RP0,0
.org 0x3D75
    OR R0,R1 ; ahn8_string.c:42      OR R0,R1
.org 0x3D77
    LDI16 RP0,0x0000 ; ahn8_string.c:43      LDI16 RP0,0
.org 0x3D7B
    BEQ +2 ; ahn8_string.c:44      BEQ +2
.org 0x3D7D
    INC16 RP0 ; ahn8_string.c:45      INC16 RP0
.org 0x3D7F
    JR +4 ; ahn8_string.c:46      JR L_9
.org 0x3D81
    LDI16 RP0,0x0000 ; ahn8_string.c:48      LDI16 RP0,0
.org 0x3D85
    OR R0,R1 ; ahn8_string.c:50      OR R0,R1
.org 0x3D87
    BEQ +18 ; ahn8_string.c:51      BEQ L_7
.org 0x3D89
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:53      LDXI16 RP0,[RP3+0]
.org 0x3D8C
    INC16 RP0 ; ahn8_string.c:54      INC16 RP0
.org 0x3D8E
    STXI16 [RP3+0],RP0 ; ahn8_string.c:55      STXI16 [RP3+0],RP0
.org 0x3D91
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:56      LDXI16 RP0,[RP3+2]
.org 0x3D94
    INC16 RP0 ; ahn8_string.c:57      INC16 RP0
.org 0x3D96
    STXI16 [RP3+2],RP0 ; ahn8_string.c:58      STXI16 [RP3+2],RP0
.org 0x3D99
    JR -84 ; ahn8_string.c:61      JR L_5
.org 0x3D9B
    LDXI16 RP0,[RP3+0] ; ahn8_string.c:65      LDXI16 RP0,[RP3+0]
.org 0x3D9E
    LDX R0,[RP0] ; ahn8_string.c:66      LDX R0,[RP0]
.org 0x3DA0
    LDI R1,0x00 ; ahn8_string.c:67      LDI R1,0
.org 0x3DA3
    PUSH16 RP0 ; ahn8_string.c:68      PUSH16 RP0
.org 0x3DA5
    LDXI16 RP0,[RP3+2] ; ahn8_string.c:69      LDXI16 RP0,[RP3+2]
.org 0x3DA8
    LDX R0,[RP0] ; ahn8_string.c:70      LDX R0,[RP0]
.org 0x3DAA
    LDI R1,0x00 ; ahn8_string.c:71      LDI R1,0
.org 0x3DAD
    MOV16 RP1,RP0 ; ahn8_string.c:72      MOV16 RP1,RP0
.org 0x3DAF
    POP16 RP0 ; ahn8_string.c:73      POP16 RP0
.org 0x3DB1
    SUB16 RP0,RP1 ; ahn8_string.c:74      SUB16 RP0,RP1
.org 0x3DB3
    JR +4 ; ahn8_string.c:75      JR L_1
.org 0x3DB5
    LDI16 RP0,0x0000 ; ahn8_string.c:77      LDI16 RP0,0
.org 0x3DB9
    LDI16 RP1,0x0008 ; ahn8_string.c:79      LDI16 RP1,8
.org 0x3DBD
    ADD16 RP3,RP1 ; ahn8_string.c:80      ADD16 RP3,RP1
.org 0x3DBF
    RET ; ahn8_string.c:81      RET
.org 0x3DC0
    HALT ; ahn8_string.c:83      HALT
.org 0x3DC1
    JR -3 ; ahn8_string.c:84      JR __frame_fault
.org 0x3DC3
    RET ; ahn8_ctype.c:7      RET
.org 0x3DC4
    LDI16 RP1,0x0008 ; ahn8_ctype.c:11      LDI16 RP1,8
.org 0x3DC8
    SUB16 RP3,RP1 ; ahn8_ctype.c:12      SUB16 RP3,RP1
.org 0x3DCA
    LDI16 RP1,0xA000 ; ahn8_ctype.c:13      LDI16 RP1,0xA000
.org 0x3DCE
    CMP16 RP3,RP1 ; ahn8_ctype.c:14      CMP16 RP3,RP1
.org 0x3DD0
    BHS +3 ; ahn8_ctype.c:15      BHS +3
.org 0x3DD2
    JMP 0x3E53 ; ahn8_ctype.c:16      JMP __frame_fault
.org 0x3DD5
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:17      LDS16 RP0,[SP+2]
.org 0x3DD8
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:18      STXI16 [RP3+0],RP0
.org 0x3DDB
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:21      LDXI16 RP0,[RP3+0]
.org 0x3DDE
    LDI16 RP1,0x0061 ; ahn8_ctype.c:22      LDI16 RP1,0x0061
.org 0x3DE2
    CMP16 RP0,RP1 ; ahn8_ctype.c:23      CMP16 RP0,RP1
.org 0x3DE4
    BLT +31 ; ahn8_ctype.c:24      BLT L_4
.org 0x3DE6
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:26      LDXI16 RP0,[RP3+0]
.org 0x3DE9
    LDI16 RP1,0x007A ; ahn8_ctype.c:27      LDI16 RP1,0x007A
.org 0x3DED
    CMP16 RP0,RP1 ; ahn8_ctype.c:28      CMP16 RP0,RP1
.org 0x3DEF
    LDI16 RP0,0x0001 ; ahn8_ctype.c:29      LDI16 RP0,1
.org 0x3DF3
    BLE +4 ; ahn8_ctype.c:30      BLE +4
.org 0x3DF5
    LDI16 RP0,0x0000 ; ahn8_ctype.c:31      LDI16 RP0,0
.org 0x3DF9
    OR R0,R1 ; ahn8_ctype.c:32      OR R0,R1
.org 0x3DFB
    LDI16 RP0,0x0000 ; ahn8_ctype.c:33      LDI16 RP0,0
.org 0x3DFF
    BEQ +2 ; ahn8_ctype.c:34      BEQ +2
.org 0x3E01
    INC16 RP0 ; ahn8_ctype.c:35      INC16 RP0
.org 0x3E03
    JR +4 ; ahn8_ctype.c:36      JR L_5
.org 0x3E05
    LDI16 RP0,0x0000 ; ahn8_ctype.c:38      LDI16 RP0,0
.org 0x3E09
    JR +4 ; ahn8_ctype.c:40      JR L_1
.org 0x3E0B
    LDI16 RP0,0x0000 ; ahn8_ctype.c:42      LDI16 RP0,0
.org 0x3E0F
    LDI16 RP1,0x0008 ; ahn8_ctype.c:44      LDI16 RP1,8
.org 0x3E13
    ADD16 RP3,RP1 ; ahn8_ctype.c:45      ADD16 RP3,RP1
.org 0x3E15
    RET ; ahn8_ctype.c:46      RET
.org 0x3E16
    LDI16 RP1,0x0008 ; ahn8_ctype.c:50      LDI16 RP1,8
.org 0x3E1A
    SUB16 RP3,RP1 ; ahn8_ctype.c:51      SUB16 RP3,RP1
.org 0x3E1C
    LDI16 RP1,0xA000 ; ahn8_ctype.c:52      LDI16 RP1,0xA000
.org 0x3E20
    CMP16 RP3,RP1 ; ahn8_ctype.c:53      CMP16 RP3,RP1
.org 0x3E22
    BLO +47 ; ahn8_ctype.c:54      BLO __frame_fault
.org 0x3E24
    LDS16 RP0,[SP+2] ; ahn8_ctype.c:56      LDS16 RP0,[SP+2]
.org 0x3E27
    STXI16 [RP3+0],RP0 ; ahn8_ctype.c:57      STXI16 [RP3+0],RP0
.org 0x3E2A
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:60      LDXI16 RP0,[RP3+0]
.org 0x3E2D
    PUSH16 RP0 ; ahn8_ctype.c:61      PUSH16 RP0
.org 0x3E2F
    CALL 0x3DC4 ; ahn8_ctype.c:62      CALL c_69736C6F776572
.org 0x3E32
    ADJSP +2 ; ahn8_ctype.c:63      ADJSP +2
.org 0x3E34
    OR R0,R1 ; ahn8_ctype.c:64      OR R0,R1
.org 0x3E36
    BEQ +11 ; ahn8_ctype.c:65      BEQ L_9
.org 0x3E38
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:67      LDXI16 RP0,[RP3+0]
.org 0x3E3B
    LDI16 RP1,0x0020 ; ahn8_ctype.c:68      LDI16 RP1,0x0020
.org 0x3E3F
    SUB16 RP0,RP1 ; ahn8_ctype.c:69      SUB16 RP0,RP1
.org 0x3E41
    JR +3 ; ahn8_ctype.c:70      JR L_10
.org 0x3E43
    LDXI16 RP0,[RP3+0] ; ahn8_ctype.c:72      LDXI16 RP0,[RP3+0]
.org 0x3E46
    JR +4 ; ahn8_ctype.c:74      JR L_6
.org 0x3E48
    LDI16 RP0,0x0000 ; ahn8_ctype.c:76      LDI16 RP0,0
.org 0x3E4C
    LDI16 RP1,0x0008 ; ahn8_ctype.c:78      LDI16 RP1,8
.org 0x3E50
    ADD16 RP3,RP1 ; ahn8_ctype.c:79      ADD16 RP3,RP1
.org 0x3E52
    RET ; ahn8_ctype.c:80      RET
.org 0x3E53
    HALT ; ahn8_ctype.c:82      HALT
.org 0x3E54
    JR -3 ; ahn8_ctype.c:83      JR __frame_fault
.org 0x3E56
    RET ; ahn8_fs.c:52      RET
.org 0x3E57
    LDI16 RP1,0x002A ; ahn8_fs.c:56      LDI16 RP1,42
.org 0x3E5B
    SUB16 RP3,RP1 ; ahn8_fs.c:57      SUB16 RP3,RP1
.org 0x3E5D
    LDI16 RP1,0xA000 ; ahn8_fs.c:58      LDI16 RP1,0xA000
.org 0x3E61
    CMP16 RP3,RP1 ; ahn8_fs.c:59      CMP16 RP3,RP1
.org 0x3E63
    BHS +3 ; ahn8_fs.c:60      BHS +3
.org 0x3E65
    JMP 0x58A7 ; ahn8_fs.c:61      JMP __frame_fault
.org 0x3E68
    LDI16 RP0,0x0000 ; ahn8_fs.c:77      LDI16 RP0,0x0000
.org 0x3E6C
    LDI R1,0x00 ; ahn8_fs.c:78      LDI R1,0
.org 0x3E6F
    ST [0x85A8],R0 ; ahn8_fs.c:79      ST [g_mounted_562+0],R0
.org 0x3E73
    LDI16 RP0,0x0000 ; ahn8_fs.c:80      LDI16 RP0,0x0000
.org 0x3E77
    ST16 [0x85A0],RP0 ; ahn8_fs.c:81      ST16 [g_mode_554+0],RP0
.org 0x3E7B
    LDI16 RP0,0x0000 ; ahn8_fs.c:82      LDI16 RP0,0x0000
.org 0x3E7F
    LDI R1,0x00 ; ahn8_fs.c:83      LDI R1,0
.org 0x3E82
    ST [0x85A9],R0 ; ahn8_fs.c:84      ST [g_cache_valid_563+0],R0
.org 0x3E86
    CALL 0x0FA3 ; ahn8_fs.c:86      CALL c_61686E385F73645F696E6974
.org 0x3E89
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:87      STXI16 [RP3+32],RP0
.org 0x3E8C
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:88      LDXI16 RP0,[RP3+32]
.org 0x3E8F
    OR R0,R1 ; ahn8_fs.c:89      OR R0,R1
.org 0x3E91
    BEQ +6 ; ahn8_fs.c:90      BEQ L_17
.org 0x3E93
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:92      LDXI16 RP0,[RP3+32]
.org 0x3E96
    JMP 0x457B ; ahn8_fs.c:93      JMP L_1
.org 0x3E99
    LDI16 RP0,0x0004 ; ahn8_fs.c:96      LDI16 RP0,4
.org 0x3E9D
    ADD16 RP0,RP3 ; ahn8_fs.c:97      ADD16 RP0,RP3
.org 0x3E9F
    PUSH16 RP0 ; ahn8_fs.c:98      PUSH16 RP0
.org 0x3EA1
    LDI16 RP0,0x0000 ; ahn8_fs.c:99      LDI16 RP0,0x0000
.org 0x3EA5
    PUSH16 RP0 ; ahn8_fs.c:100      PUSH16 RP0
.org 0x3EA7
    CALL 0x0FAC ; ahn8_fs.c:101      CALL c_61686E385F73645F6361706163697479
.org 0x3EAA
    ADJSP +2 ; ahn8_fs.c:102      ADJSP +2
.org 0x3EAC
    PUSH16 RP0 ; ahn8_fs.c:103      PUSH16 RP0
.org 0x3EAE
    LDI16 RP0,0x0001 ; ahn8_fs.c:104      LDI16 RP0,0x0001
.org 0x3EB2
    PUSH16 RP0 ; ahn8_fs.c:105      PUSH16 RP0
.org 0x3EB4
    CALL 0x0FAC ; ahn8_fs.c:106      CALL c_61686E385F73645F6361706163697479
.org 0x3EB7
    ADJSP +2 ; ahn8_fs.c:107      ADJSP +2
.org 0x3EB9
    PUSH16 RP0 ; ahn8_fs.c:108      PUSH16 RP0
.org 0x3EBB
    CALL 0x4E1B ; ahn8_fs.c:109      CALL fn_set32_58
.org 0x3EBE
    ADJSP +6 ; ahn8_fs.c:110      ADJSP +6
.org 0x3EC0
    MOV16 RP0,RP3 ; ahn8_fs.c:112      MOV16 RP0,RP3
.org 0x3EC2
    PUSH16 RP0 ; ahn8_fs.c:113      PUSH16 RP0
.org 0x3EC4
    LDI16 RP0,0x0000 ; ahn8_fs.c:114      LDI16 RP0,0x0000
.org 0x3EC8
    PUSH16 RP0 ; ahn8_fs.c:115      PUSH16 RP0
.org 0x3ECA
    LDI16 RP0,0x0000 ; ahn8_fs.c:116      LDI16 RP0,0x0000
.org 0x3ECE
    PUSH16 RP0 ; ahn8_fs.c:117      PUSH16 RP0
.org 0x3ED0
    CALL 0x4E1B ; ahn8_fs.c:118      CALL fn_set32_58
.org 0x3ED3
    ADJSP +6 ; ahn8_fs.c:119      ADJSP +6
.org 0x3ED5
    MOV16 RP0,RP3 ; ahn8_fs.c:120      MOV16 RP0,RP3
.org 0x3ED7
    PUSH16 RP0 ; ahn8_fs.c:121      PUSH16 RP0
.org 0x3ED9
    CALL 0x52FB ; ahn8_fs.c:122      CALL fn_block_67
.org 0x3EDC
    ADJSP +2 ; ahn8_fs.c:123      ADJSP +2
.org 0x3EDE
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:124      STXI16 [RP3+32],RP0
.org 0x3EE1
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:125      LDXI16 RP0,[RP3+32]
.org 0x3EE4
    OR R0,R1 ; ahn8_fs.c:126      OR R0,R1
.org 0x3EE6
    BEQ +6 ; ahn8_fs.c:127      BEQ L_19
.org 0x3EE8
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:129      LDXI16 RP0,[RP3+32]
.org 0x3EEB
    JMP 0x457B ; ahn8_fs.c:130      JMP L_1
.org 0x3EEE
    LDI16 RP0,0x01FE ; ahn8_fs.c:133      LDI16 RP0,0x01FE
.org 0x3EF2
    PUSH16 RP0 ; ahn8_fs.c:134      PUSH16 RP0
.org 0x3EF4
    CALL 0x4D6C ; ahn8_fs.c:135      CALL fn_word_at_56
.org 0x3EF7
    ADJSP +2 ; ahn8_fs.c:136      ADJSP +2
.org 0x3EF9
    LDI16 RP1,0xAA55 ; ahn8_fs.c:137      LDI16 RP1,0xAA55
.org 0x3EFD
    CMP16 RP0,RP1 ; ahn8_fs.c:138      CMP16 RP0,RP1
.org 0x3EFF
    BEQ +7 ; ahn8_fs.c:139      BEQ L_21
.org 0x3F01
    LDI16 RP0,0x0101 ; ahn8_fs.c:141      LDI16 RP0,0x0101
.org 0x3F05
    JMP 0x457B ; ahn8_fs.c:142      JMP L_1
.org 0x3F08
    LDI16 RP0,0x8376 ; ahn8_fs.c:145      LDI16 RP0,g_sector_0
.org 0x3F0C
    LDI16 RP1,0x01C2 ; ahn8_fs.c:146      LDI16 RP1,0x01C2
.org 0x3F10
    ADD16 RP0,RP1 ; ahn8_fs.c:147      ADD16 RP0,RP1
.org 0x3F12
    LDX R0,[RP0] ; ahn8_fs.c:148      LDX R0,[RP0]
.org 0x3F14
    LDI R1,0x00 ; ahn8_fs.c:149      LDI R1,0
.org 0x3F17
    LDI16 RP1,0x000B ; ahn8_fs.c:150      LDI16 RP1,0x000B
.org 0x3F1B
    CMP16 RP0,RP1 ; ahn8_fs.c:151      CMP16 RP0,RP1
.org 0x3F1D
    BEQ +43 ; ahn8_fs.c:152      BEQ L_25
.org 0x3F1F
    LDI16 RP0,0x8376 ; ahn8_fs.c:154      LDI16 RP0,g_sector_0
.org 0x3F23
    LDI16 RP1,0x01C2 ; ahn8_fs.c:155      LDI16 RP1,0x01C2
.org 0x3F27
    ADD16 RP0,RP1 ; ahn8_fs.c:156      ADD16 RP0,RP1
.org 0x3F29
    LDX R0,[RP0] ; ahn8_fs.c:157      LDX R0,[RP0]
.org 0x3F2B
    LDI R1,0x00 ; ahn8_fs.c:158      LDI R1,0
.org 0x3F2E
    LDI16 RP1,0x000C ; ahn8_fs.c:159      LDI16 RP1,0x000C
.org 0x3F32
    CMP16 RP0,RP1 ; ahn8_fs.c:160      CMP16 RP0,RP1
.org 0x3F34
    LDI16 RP0,0x0001 ; ahn8_fs.c:161      LDI16 RP0,1
.org 0x3F38
    BNE +4 ; ahn8_fs.c:162      BNE +4
.org 0x3F3A
    LDI16 RP0,0x0000 ; ahn8_fs.c:163      LDI16 RP0,0
.org 0x3F3E
    OR R0,R1 ; ahn8_fs.c:164      OR R0,R1
.org 0x3F40
    LDI16 RP0,0x0000 ; ahn8_fs.c:165      LDI16 RP0,0
.org 0x3F44
    BEQ +2 ; ahn8_fs.c:166      BEQ +2
.org 0x3F46
    INC16 RP0 ; ahn8_fs.c:167      INC16 RP0
.org 0x3F48
    JR +4 ; ahn8_fs.c:168      JR L_26
.org 0x3F4A
    LDI16 RP0,0x0000 ; ahn8_fs.c:170      LDI16 RP0,0
.org 0x3F4E
    OR R0,R1 ; ahn8_fs.c:172      OR R0,R1
.org 0x3F50
    BEQ +7 ; ahn8_fs.c:173      BEQ L_23
.org 0x3F52
    LDI16 RP0,0x0101 ; ahn8_fs.c:175      LDI16 RP0,0x0101
.org 0x3F56
    JMP 0x457B ; ahn8_fs.c:176      JMP L_1
.org 0x3F59
    LDI16 RP0,0x8576 ; ahn8_fs.c:179      LDI16 RP0,g_partition_512
.org 0x3F5D
    PUSH16 RP0 ; ahn8_fs.c:180      PUSH16 RP0
.org 0x3F5F
    LDI16 RP0,0x01C6 ; ahn8_fs.c:181      LDI16 RP0,0x01C6
.org 0x3F63
    PUSH16 RP0 ; ahn8_fs.c:182      PUSH16 RP0
.org 0x3F65
    CALL 0x4DC3 ; ahn8_fs.c:183      CALL fn_read32_57
.org 0x3F68
    ADJSP +4 ; ahn8_fs.c:184      ADJSP +4
.org 0x3F6A
    LDI16 RP0,0x0008 ; ahn8_fs.c:185      LDI16 RP0,8
.org 0x3F6E
    ADD16 RP0,RP3 ; ahn8_fs.c:186      ADD16 RP0,RP3
.org 0x3F70
    PUSH16 RP0 ; ahn8_fs.c:187      PUSH16 RP0
.org 0x3F72
    LDI16 RP0,0x01CA ; ahn8_fs.c:188      LDI16 RP0,0x01CA
.org 0x3F76
    PUSH16 RP0 ; ahn8_fs.c:189      PUSH16 RP0
.org 0x3F78
    CALL 0x4DC3 ; ahn8_fs.c:190      CALL fn_read32_57
.org 0x3F7B
    ADJSP +4 ; ahn8_fs.c:191      ADJSP +4
.org 0x3F7D
    LDI16 RP0,0x8576 ; ahn8_fs.c:193      LDI16 RP0,g_partition_512
.org 0x3F81
    LDI16 RP1,0x0002 ; ahn8_fs.c:194      LDI16 RP1,2
.org 0x3F85
    ADD16 RP0,RP1 ; ahn8_fs.c:195      ADD16 RP0,RP1
.org 0x3F87
    LDX16 RP0,[RP0] ; ahn8_fs.c:196      LDX16 RP0,[RP0]
.org 0x3F89
    OR R0,R1 ; ahn8_fs.c:197      OR R0,R1
.org 0x3F8B
    BNE +34 ; ahn8_fs.c:198      BNE L_29
.org 0x3F8D
    LDI16 RP0,0x8576 ; ahn8_fs.c:200      LDI16 RP0,g_partition_512
.org 0x3F91
    LDX16 RP0,[RP0] ; ahn8_fs.c:201      LDX16 RP0,[RP0]
.org 0x3F93
    LDI16 RP1,0x0040 ; ahn8_fs.c:202      LDI16 RP1,0x0040
.org 0x3F97
    CMP16 RP0,RP1 ; ahn8_fs.c:203      CMP16 RP0,RP1
.org 0x3F99
    LDI16 RP0,0x0001 ; ahn8_fs.c:204      LDI16 RP0,1
.org 0x3F9D
    BLO +4 ; ahn8_fs.c:205      BLO +4
.org 0x3F9F
    LDI16 RP0,0x0000 ; ahn8_fs.c:206      LDI16 RP0,0
.org 0x3FA3
    OR R0,R1 ; ahn8_fs.c:207      OR R0,R1
.org 0x3FA5
    LDI16 RP0,0x0000 ; ahn8_fs.c:208      LDI16 RP0,0
.org 0x3FA9
    BEQ +2 ; ahn8_fs.c:209      BEQ +2
.org 0x3FAB
    INC16 RP0 ; ahn8_fs.c:210      INC16 RP0
.org 0x3FAD
    JR +4 ; ahn8_fs.c:211      JR L_30
.org 0x3FAF
    LDI16 RP0,0x0000 ; ahn8_fs.c:213      LDI16 RP0,0
.org 0x3FB3
    OR R0,R1 ; ahn8_fs.c:215      OR R0,R1
.org 0x3FB5
    BEQ +7 ; ahn8_fs.c:216      BEQ L_27
.org 0x3FB7
    LDI16 RP0,0x0101 ; ahn8_fs.c:218      LDI16 RP0,0x0101
.org 0x3FBB
    JMP 0x457B ; ahn8_fs.c:219      JMP L_1
.org 0x3FBE
    LDI16 RP0,0x000C ; ahn8_fs.c:222      LDI16 RP0,12
.org 0x3FC2
    ADD16 RP0,RP3 ; ahn8_fs.c:223      ADD16 RP0,RP3
.org 0x3FC4
    PUSH16 RP0 ; ahn8_fs.c:224      PUSH16 RP0
.org 0x3FC6
    LDI16 RP0,0x8576 ; ahn8_fs.c:225      LDI16 RP0,g_partition_512
.org 0x3FCA
    PUSH16 RP0 ; ahn8_fs.c:226      PUSH16 RP0
.org 0x3FCC
    LDI16 RP0,0x0008 ; ahn8_fs.c:227      LDI16 RP0,8
.org 0x3FD0
    ADD16 RP0,RP3 ; ahn8_fs.c:228      ADD16 RP0,RP3
.org 0x3FD2
    PUSH16 RP0 ; ahn8_fs.c:229      PUSH16 RP0
.org 0x3FD4
    CALL 0x4FBD ; ahn8_fs.c:230      CALL fn_add32_62
.org 0x3FD7
    ADJSP +6 ; ahn8_fs.c:231      ADJSP +6
.org 0x3FD9
    OR R0,R1 ; ahn8_fs.c:232      OR R0,R1
.org 0x3FDB
    BNE +33 ; ahn8_fs.c:233      BNE L_33
.org 0x3FDD
    LDI16 RP0,0x0004 ; ahn8_fs.c:235      LDI16 RP0,4
.org 0x3FE1
    ADD16 RP0,RP3 ; ahn8_fs.c:236      ADD16 RP0,RP3
.org 0x3FE3
    PUSH16 RP0 ; ahn8_fs.c:237      PUSH16 RP0
.org 0x3FE5
    LDI16 RP0,0x000C ; ahn8_fs.c:238      LDI16 RP0,12
.org 0x3FE9
    ADD16 RP0,RP3 ; ahn8_fs.c:239      ADD16 RP0,RP3
.org 0x3FEB
    PUSH16 RP0 ; ahn8_fs.c:240      PUSH16 RP0
.org 0x3FED
    CALL 0x4F2D ; ahn8_fs.c:241      CALL fn_lt32_61
.org 0x3FF0
    ADJSP +4 ; ahn8_fs.c:242      ADJSP +4
.org 0x3FF2
    OR R0,R1 ; ahn8_fs.c:243      OR R0,R1
.org 0x3FF4
    LDI16 RP0,0x0000 ; ahn8_fs.c:244      LDI16 RP0,0
.org 0x3FF8
    BEQ +2 ; ahn8_fs.c:245      BEQ +2
.org 0x3FFA
    INC16 RP0 ; ahn8_fs.c:246      INC16 RP0
.org 0x3FFC
    JR +4 ; ahn8_fs.c:247      JR L_34
.org 0x3FFE
    LDI16 RP0,0x0001 ; ahn8_fs.c:249      LDI16 RP0,1
.org 0x4002
    OR R0,R1 ; ahn8_fs.c:251      OR R0,R1
.org 0x4004
    BEQ +7 ; ahn8_fs.c:252      BEQ L_31
.org 0x4006
    LDI16 RP0,0x0101 ; ahn8_fs.c:254      LDI16 RP0,0x0101
.org 0x400A
    JMP 0x457B ; ahn8_fs.c:255      JMP L_1
.org 0x400D
    LDI16 RP0,0x8576 ; ahn8_fs.c:258      LDI16 RP0,g_partition_512
.org 0x4011
    PUSH16 RP0 ; ahn8_fs.c:259      PUSH16 RP0
.org 0x4013
    CALL 0x52FB ; ahn8_fs.c:260      CALL fn_block_67
.org 0x4016
    ADJSP +2 ; ahn8_fs.c:261      ADJSP +2
.org 0x4018
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:262      STXI16 [RP3+32],RP0
.org 0x401B
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:263      LDXI16 RP0,[RP3+32]
.org 0x401E
    OR R0,R1 ; ahn8_fs.c:264      OR R0,R1
.org 0x4020
    BEQ +6 ; ahn8_fs.c:265      BEQ L_35
.org 0x4022
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:267      LDXI16 RP0,[RP3+32]
.org 0x4025
    JMP 0x457B ; ahn8_fs.c:268      JMP L_1
.org 0x4028
    LDI16 RP0,0x01FE ; ahn8_fs.c:271      LDI16 RP0,0x01FE
.org 0x402C
    PUSH16 RP0 ; ahn8_fs.c:272      PUSH16 RP0
.org 0x402E
    CALL 0x4D6C ; ahn8_fs.c:273      CALL fn_word_at_56
.org 0x4031
    ADJSP +2 ; ahn8_fs.c:274      ADJSP +2
.org 0x4033
    LDI16 RP1,0xAA55 ; ahn8_fs.c:275      LDI16 RP1,0xAA55
.org 0x4037
    CMP16 RP0,RP1 ; ahn8_fs.c:276      CMP16 RP0,RP1
.org 0x4039
    BNE +39 ; ahn8_fs.c:277      BNE L_47
.org 0x403B
    LDI16 RP0,0x000B ; ahn8_fs.c:279      LDI16 RP0,0x000B
.org 0x403F
    PUSH16 RP0 ; ahn8_fs.c:280      PUSH16 RP0
.org 0x4041
    CALL 0x4D6C ; ahn8_fs.c:281      CALL fn_word_at_56
.org 0x4044
    ADJSP +2 ; ahn8_fs.c:282      ADJSP +2
.org 0x4046
    LDI16 RP1,0x0200 ; ahn8_fs.c:283      LDI16 RP1,0x0200
.org 0x404A
    CMP16 RP0,RP1 ; ahn8_fs.c:284      CMP16 RP0,RP1
.org 0x404C
    LDI16 RP0,0x0001 ; ahn8_fs.c:285      LDI16 RP0,1
.org 0x4050
    BNE +4 ; ahn8_fs.c:286      BNE +4
.org 0x4052
    LDI16 RP0,0x0000 ; ahn8_fs.c:287      LDI16 RP0,0
.org 0x4056
    OR R0,R1 ; ahn8_fs.c:288      OR R0,R1
.org 0x4058
    LDI16 RP0,0x0000 ; ahn8_fs.c:289      LDI16 RP0,0
.org 0x405C
    BEQ +2 ; ahn8_fs.c:290      BEQ +2
.org 0x405E
    INC16 RP0 ; ahn8_fs.c:291      INC16 RP0
.org 0x4060
    JR +4 ; ahn8_fs.c:292      JR L_48
.org 0x4062
    LDI16 RP0,0x0001 ; ahn8_fs.c:294      LDI16 RP0,1
.org 0x4066
    OR R0,R1 ; ahn8_fs.c:296      OR R0,R1
.org 0x4068
    BNE +39 ; ahn8_fs.c:297      BNE L_45
.org 0x406A
    LDI16 RP0,0x0011 ; ahn8_fs.c:299      LDI16 RP0,0x0011
.org 0x406E
    PUSH16 RP0 ; ahn8_fs.c:300      PUSH16 RP0
.org 0x4070
    CALL 0x4D6C ; ahn8_fs.c:301      CALL fn_word_at_56
.org 0x4073
    ADJSP +2 ; ahn8_fs.c:302      ADJSP +2
.org 0x4075
    LDI16 RP1,0x0000 ; ahn8_fs.c:303      LDI16 RP1,0x0000
.org 0x4079
    CMP16 RP0,RP1 ; ahn8_fs.c:304      CMP16 RP0,RP1
.org 0x407B
    LDI16 RP0,0x0001 ; ahn8_fs.c:305      LDI16 RP0,1
.org 0x407F
    BNE +4 ; ahn8_fs.c:306      BNE +4
.org 0x4081
    LDI16 RP0,0x0000 ; ahn8_fs.c:307      LDI16 RP0,0
.org 0x4085
    OR R0,R1 ; ahn8_fs.c:308      OR R0,R1
.org 0x4087
    LDI16 RP0,0x0000 ; ahn8_fs.c:309      LDI16 RP0,0
.org 0x408B
    BEQ +2 ; ahn8_fs.c:310      BEQ +2
.org 0x408D
    INC16 RP0 ; ahn8_fs.c:311      INC16 RP0
.org 0x408F
    JR +4 ; ahn8_fs.c:312      JR L_46
.org 0x4091
    LDI16 RP0,0x0001 ; ahn8_fs.c:314      LDI16 RP0,1
.org 0x4095
    OR R0,R1 ; ahn8_fs.c:316      OR R0,R1
.org 0x4097
    BNE +39 ; ahn8_fs.c:317      BNE L_43
.org 0x4099
    LDI16 RP0,0x0013 ; ahn8_fs.c:319      LDI16 RP0,0x0013
.org 0x409D
    PUSH16 RP0 ; ahn8_fs.c:320      PUSH16 RP0
.org 0x409F
    CALL 0x4D6C ; ahn8_fs.c:321      CALL fn_word_at_56
.org 0x40A2
    ADJSP +2 ; ahn8_fs.c:322      ADJSP +2
.org 0x40A4
    LDI16 RP1,0x0000 ; ahn8_fs.c:323      LDI16 RP1,0x0000
.org 0x40A8
    CMP16 RP0,RP1 ; ahn8_fs.c:324      CMP16 RP0,RP1
.org 0x40AA
    LDI16 RP0,0x0001 ; ahn8_fs.c:325      LDI16 RP0,1
.org 0x40AE
    BNE +4 ; ahn8_fs.c:326      BNE +4
.org 0x40B0
    LDI16 RP0,0x0000 ; ahn8_fs.c:327      LDI16 RP0,0
.org 0x40B4
    OR R0,R1 ; ahn8_fs.c:328      OR R0,R1
.org 0x40B6
    LDI16 RP0,0x0000 ; ahn8_fs.c:329      LDI16 RP0,0
.org 0x40BA
    BEQ +2 ; ahn8_fs.c:330      BEQ +2
.org 0x40BC
    INC16 RP0 ; ahn8_fs.c:331      INC16 RP0
.org 0x40BE
    JR +4 ; ahn8_fs.c:332      JR L_44
.org 0x40C0
    LDI16 RP0,0x0001 ; ahn8_fs.c:334      LDI16 RP0,1
.org 0x40C4
    OR R0,R1 ; ahn8_fs.c:336      OR R0,R1
.org 0x40C6
    BNE +39 ; ahn8_fs.c:337      BNE L_41
.org 0x40C8
    LDI16 RP0,0x0016 ; ahn8_fs.c:339      LDI16 RP0,0x0016
.org 0x40CC
    PUSH16 RP0 ; ahn8_fs.c:340      PUSH16 RP0
.org 0x40CE
    CALL 0x4D6C ; ahn8_fs.c:341      CALL fn_word_at_56
.org 0x40D1
    ADJSP +2 ; ahn8_fs.c:342      ADJSP +2
.org 0x40D3
    LDI16 RP1,0x0000 ; ahn8_fs.c:343      LDI16 RP1,0x0000
.org 0x40D7
    CMP16 RP0,RP1 ; ahn8_fs.c:344      CMP16 RP0,RP1
.org 0x40D9
    LDI16 RP0,0x0001 ; ahn8_fs.c:345      LDI16 RP0,1
.org 0x40DD
    BNE +4 ; ahn8_fs.c:346      BNE +4
.org 0x40DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:347      LDI16 RP0,0
.org 0x40E3
    OR R0,R1 ; ahn8_fs.c:348      OR R0,R1
.org 0x40E5
    LDI16 RP0,0x0000 ; ahn8_fs.c:349      LDI16 RP0,0
.org 0x40E9
    BEQ +2 ; ahn8_fs.c:350      BEQ +2
.org 0x40EB
    INC16 RP0 ; ahn8_fs.c:351      INC16 RP0
.org 0x40ED
    JR +4 ; ahn8_fs.c:352      JR L_42
.org 0x40EF
    LDI16 RP0,0x0001 ; ahn8_fs.c:354      LDI16 RP0,1
.org 0x40F3
    OR R0,R1 ; ahn8_fs.c:356      OR R0,R1
.org 0x40F5
    BNE +39 ; ahn8_fs.c:357      BNE L_39
.org 0x40F7
    LDI16 RP0,0x002A ; ahn8_fs.c:359      LDI16 RP0,0x002A
.org 0x40FB
    PUSH16 RP0 ; ahn8_fs.c:360      PUSH16 RP0
.org 0x40FD
    CALL 0x4D6C ; ahn8_fs.c:361      CALL fn_word_at_56
.org 0x4100
    ADJSP +2 ; ahn8_fs.c:362      ADJSP +2
.org 0x4102
    LDI16 RP1,0x0000 ; ahn8_fs.c:363      LDI16 RP1,0x0000
.org 0x4106
    CMP16 RP0,RP1 ; ahn8_fs.c:364      CMP16 RP0,RP1
.org 0x4108
    LDI16 RP0,0x0001 ; ahn8_fs.c:365      LDI16 RP0,1
.org 0x410C
    BNE +4 ; ahn8_fs.c:366      BNE +4
.org 0x410E
    LDI16 RP0,0x0000 ; ahn8_fs.c:367      LDI16 RP0,0
.org 0x4112
    OR R0,R1 ; ahn8_fs.c:368      OR R0,R1
.org 0x4114
    LDI16 RP0,0x0000 ; ahn8_fs.c:369      LDI16 RP0,0
.org 0x4118
    BEQ +2 ; ahn8_fs.c:370      BEQ +2
.org 0x411A
    INC16 RP0 ; ahn8_fs.c:371      INC16 RP0
.org 0x411C
    JR +4 ; ahn8_fs.c:372      JR L_40
.org 0x411E
    LDI16 RP0,0x0001 ; ahn8_fs.c:374      LDI16 RP0,1
.org 0x4122
    OR R0,R1 ; ahn8_fs.c:376      OR R0,R1
.org 0x4124
    BEQ +7 ; ahn8_fs.c:377      BEQ L_37
.org 0x4126
    LDI16 RP0,0x0101 ; ahn8_fs.c:379      LDI16 RP0,0x0101
.org 0x412A
    JMP 0x457B ; ahn8_fs.c:380      JMP L_1
.org 0x412D
    LDI16 RP0,0x8376 ; ahn8_fs.c:383      LDI16 RP0,g_sector_0
.org 0x4131
    LDI16 RP1,0x000D ; ahn8_fs.c:384      LDI16 RP1,0x000D
.org 0x4135
    ADD16 RP0,RP1 ; ahn8_fs.c:385      ADD16 RP0,RP1
.org 0x4137
    LDX R0,[RP0] ; ahn8_fs.c:386      LDX R0,[RP0]
.org 0x4139
    LDI R1,0x00 ; ahn8_fs.c:387      LDI R1,0
.org 0x413C
    ST16 [0x859E],RP0 ; ahn8_fs.c:388      ST16 [g_spc_552+0],RP0
.org 0x4140
    LD16 RP0,[0x859E] ; ahn8_fs.c:389      LD16 RP0,[g_spc_552]
.org 0x4144
    OR R0,R1 ; ahn8_fs.c:390      OR R0,R1
.org 0x4146
    BEQ +32 ; ahn8_fs.c:391      BEQ L_53
.org 0x4148
    LD16 RP0,[0x859E] ; ahn8_fs.c:393      LD16 RP0,[g_spc_552]
.org 0x414C
    LDI16 RP1,0x0080 ; ahn8_fs.c:394      LDI16 RP1,0x0080
.org 0x4150
    CMP16 RP0,RP1 ; ahn8_fs.c:395      CMP16 RP0,RP1
.org 0x4152
    LDI16 RP0,0x0001 ; ahn8_fs.c:396      LDI16 RP0,1
.org 0x4156
    BHI +4 ; ahn8_fs.c:397      BHI +4
.org 0x4158
    LDI16 RP0,0x0000 ; ahn8_fs.c:398      LDI16 RP0,0
.org 0x415C
    OR R0,R1 ; ahn8_fs.c:399      OR R0,R1
.org 0x415E
    LDI16 RP0,0x0000 ; ahn8_fs.c:400      LDI16 RP0,0
.org 0x4162
    BEQ +2 ; ahn8_fs.c:401      BEQ +2
.org 0x4164
    INC16 RP0 ; ahn8_fs.c:402      INC16 RP0
.org 0x4166
    JR +4 ; ahn8_fs.c:403      JR L_54
.org 0x4168
    LDI16 RP0,0x0001 ; ahn8_fs.c:405      LDI16 RP0,1
.org 0x416C
    OR R0,R1 ; ahn8_fs.c:407      OR R0,R1
.org 0x416E
    BNE +32 ; ahn8_fs.c:408      BNE L_51
.org 0x4170
    LD16 RP0,[0x859E] ; ahn8_fs.c:410      LD16 RP0,[g_spc_552]
.org 0x4174
    PUSH16 RP0 ; ahn8_fs.c:411      PUSH16 RP0
.org 0x4176
    LD16 RP0,[0x859E] ; ahn8_fs.c:412      LD16 RP0,[g_spc_552]
.org 0x417A
    DEC16 RP0 ; ahn8_fs.c:413      DEC16 RP0
.org 0x417C
    MOV16 RP1,RP0 ; ahn8_fs.c:414      MOV16 RP1,RP0
.org 0x417E
    POP16 RP0 ; ahn8_fs.c:415      POP16 RP0
.org 0x4180
    AND R0,R2 ; ahn8_fs.c:416      AND R0,R2
.org 0x4182
    AND R1,R3 ; ahn8_fs.c:417      AND R1,R3
.org 0x4184
    OR R0,R1 ; ahn8_fs.c:418      OR R0,R1
.org 0x4186
    LDI16 RP0,0x0000 ; ahn8_fs.c:419      LDI16 RP0,0
.org 0x418A
    BEQ +2 ; ahn8_fs.c:420      BEQ +2
.org 0x418C
    INC16 RP0 ; ahn8_fs.c:421      INC16 RP0
.org 0x418E
    JR +4 ; ahn8_fs.c:422      JR L_52
.org 0x4190
    LDI16 RP0,0x0001 ; ahn8_fs.c:424      LDI16 RP0,1
.org 0x4194
    OR R0,R1 ; ahn8_fs.c:426      OR R0,R1
.org 0x4196
    BEQ +7 ; ahn8_fs.c:427      BEQ L_49
.org 0x4198
    LDI16 RP0,0x0101 ; ahn8_fs.c:429      LDI16 RP0,0x0101
.org 0x419C
    JMP 0x457B ; ahn8_fs.c:430      JMP L_1
.org 0x419F
    LDI16 RP0,0x000E ; ahn8_fs.c:433      LDI16 RP0,0x000E
.org 0x41A3
    PUSH16 RP0 ; ahn8_fs.c:434      PUSH16 RP0
.org 0x41A5
    CALL 0x4D6C ; ahn8_fs.c:435      CALL fn_word_at_56
.org 0x41A8
    ADJSP +2 ; ahn8_fs.c:436      ADJSP +2
.org 0x41AA
    STXI16 [RP3+34],RP0 ; ahn8_fs.c:437      STXI16 [RP3+34],RP0
.org 0x41AD
    LDI16 RP0,0x8376 ; ahn8_fs.c:438      LDI16 RP0,g_sector_0
.org 0x41B1
    LDI16 RP1,0x0010 ; ahn8_fs.c:439      LDI16 RP1,0x0010
.org 0x41B5
    ADD16 RP0,RP1 ; ahn8_fs.c:440      ADD16 RP0,RP1
.org 0x41B7
    LDX R0,[RP0] ; ahn8_fs.c:441      LDX R0,[RP0]
.org 0x41B9
    LDI R1,0x00 ; ahn8_fs.c:442      LDI R1,0
.org 0x41BC
    STXI16 [RP3+36],RP0 ; ahn8_fs.c:443      STXI16 [RP3+36],RP0
.org 0x41BF
    LDI16 RP0,0x0028 ; ahn8_fs.c:444      LDI16 RP0,0x0028
.org 0x41C3
    PUSH16 RP0 ; ahn8_fs.c:445      PUSH16 RP0
.org 0x41C5
    CALL 0x4D6C ; ahn8_fs.c:446      CALL fn_word_at_56
.org 0x41C8
    ADJSP +2 ; ahn8_fs.c:447      ADJSP +2
.org 0x41CA
    STXI16 [RP3+40],RP0 ; ahn8_fs.c:448      STXI16 [RP3+40],RP0
.org 0x41CD
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:450      LDXI16 RP0,[RP3+34]
.org 0x41D0
    LDI16 RP1,0x0001 ; ahn8_fs.c:451      LDI16 RP1,0x0001
.org 0x41D4
    CMP16 RP0,RP1 ; ahn8_fs.c:452      CMP16 RP0,RP1
.org 0x41D6
    BLO +58 ; ahn8_fs.c:453      BLO L_59
.org 0x41D8
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:455      LDXI16 RP0,[RP3+36]
.org 0x41DB
    LDI16 RP1,0x0001 ; ahn8_fs.c:456      LDI16 RP1,0x0001
.org 0x41DF
    CMP16 RP0,RP1 ; ahn8_fs.c:457      CMP16 RP0,RP1
.org 0x41E1
    BEQ +31 ; ahn8_fs.c:458      BEQ L_61
.org 0x41E3
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:460      LDXI16 RP0,[RP3+36]
.org 0x41E6
    LDI16 RP1,0x0002 ; ahn8_fs.c:461      LDI16 RP1,0x0002
.org 0x41EA
    CMP16 RP0,RP1 ; ahn8_fs.c:462      CMP16 RP0,RP1
.org 0x41EC
    LDI16 RP0,0x0001 ; ahn8_fs.c:463      LDI16 RP0,1
.org 0x41F0
    BNE +4 ; ahn8_fs.c:464      BNE +4
.org 0x41F2
    LDI16 RP0,0x0000 ; ahn8_fs.c:465      LDI16 RP0,0
.org 0x41F6
    OR R0,R1 ; ahn8_fs.c:466      OR R0,R1
.org 0x41F8
    LDI16 RP0,0x0000 ; ahn8_fs.c:467      LDI16 RP0,0
.org 0x41FC
    BEQ +2 ; ahn8_fs.c:468      BEQ +2
.org 0x41FE
    INC16 RP0 ; ahn8_fs.c:469      INC16 RP0
.org 0x4200
    JR +4 ; ahn8_fs.c:470      JR L_62
.org 0x4202
    LDI16 RP0,0x0000 ; ahn8_fs.c:472      LDI16 RP0,0
.org 0x4206
    OR R0,R1 ; ahn8_fs.c:474      OR R0,R1
.org 0x4208
    LDI16 RP0,0x0000 ; ahn8_fs.c:475      LDI16 RP0,0
.org 0x420C
    BEQ +2 ; ahn8_fs.c:476      BEQ +2
.org 0x420E
    INC16 RP0 ; ahn8_fs.c:477      INC16 RP0
.org 0x4210
    JR +4 ; ahn8_fs.c:478      JR L_60
.org 0x4212
    LDI16 RP0,0x0001 ; ahn8_fs.c:480      LDI16 RP0,1
.org 0x4216
    OR R0,R1 ; ahn8_fs.c:482      OR R0,R1
.org 0x4218
    BNE +21 ; ahn8_fs.c:483      BNE L_57
.org 0x421A
    LDXI16 RP0,[RP3+40] ; ahn8_fs.c:485      LDXI16 RP0,[RP3+40]
.org 0x421D
    ANDI R0,0x80 ; ahn8_fs.c:486      ANDI R0,128
.org 0x4220
    LDI R1,0x00 ; ahn8_fs.c:487      LDI R1,0
.org 0x4223
    OR R0,R1 ; ahn8_fs.c:488      OR R0,R1
.org 0x4225
    LDI16 RP0,0x0000 ; ahn8_fs.c:489      LDI16 RP0,0
.org 0x4229
    BEQ +2 ; ahn8_fs.c:490      BEQ +2
.org 0x422B
    INC16 RP0 ; ahn8_fs.c:491      INC16 RP0
.org 0x422D
    JR +4 ; ahn8_fs.c:492      JR L_58
.org 0x422F
    LDI16 RP0,0x0001 ; ahn8_fs.c:494      LDI16 RP0,1
.org 0x4233
    OR R0,R1 ; ahn8_fs.c:496      OR R0,R1
.org 0x4235
    BEQ +7 ; ahn8_fs.c:497      BEQ L_55
.org 0x4237
    LDI16 RP0,0x0101 ; ahn8_fs.c:499      LDI16 RP0,0x0101
.org 0x423B
    JMP 0x457B ; ahn8_fs.c:500      JMP L_1
.org 0x423E
    LDI16 RP0,0x0010 ; ahn8_fs.c:503      LDI16 RP0,16
.org 0x4242
    ADD16 RP0,RP3 ; ahn8_fs.c:504      ADD16 RP0,RP3
.org 0x4244
    PUSH16 RP0 ; ahn8_fs.c:505      PUSH16 RP0
.org 0x4246
    LDI16 RP0,0x0020 ; ahn8_fs.c:506      LDI16 RP0,0x0020
.org 0x424A
    PUSH16 RP0 ; ahn8_fs.c:507      PUSH16 RP0
.org 0x424C
    CALL 0x4DC3 ; ahn8_fs.c:508      CALL fn_read32_57
.org 0x424F
    ADJSP +4 ; ahn8_fs.c:509      ADJSP +4
.org 0x4251
    LDI16 RP0,0x8582 ; ahn8_fs.c:510      LDI16 RP0,g_fat_size_524
.org 0x4255
    PUSH16 RP0 ; ahn8_fs.c:511      PUSH16 RP0
.org 0x4257
    LDI16 RP0,0x0024 ; ahn8_fs.c:512      LDI16 RP0,0x0024
.org 0x425B
    PUSH16 RP0 ; ahn8_fs.c:513      PUSH16 RP0
.org 0x425D
    CALL 0x4DC3 ; ahn8_fs.c:514      CALL fn_read32_57
.org 0x4260
    ADJSP +4 ; ahn8_fs.c:515      ADJSP +4
.org 0x4262
    LDI16 RP0,0x858E ; ahn8_fs.c:516      LDI16 RP0,g_root_536
.org 0x4266
    PUSH16 RP0 ; ahn8_fs.c:517      PUSH16 RP0
.org 0x4268
    LDI16 RP0,0x002C ; ahn8_fs.c:518      LDI16 RP0,0x002C
.org 0x426C
    PUSH16 RP0 ; ahn8_fs.c:519      PUSH16 RP0
.org 0x426E
    CALL 0x4DC3 ; ahn8_fs.c:520      CALL fn_read32_57
.org 0x4271
    ADJSP +4 ; ahn8_fs.c:521      ADJSP +4
.org 0x4273
    LDI16 RP0,0x8582 ; ahn8_fs.c:523      LDI16 RP0,g_fat_size_524
.org 0x4277
    LDX16 RP0,[RP0] ; ahn8_fs.c:524      LDX16 RP0,[RP0]
.org 0x4279
    OR R0,R1 ; ahn8_fs.c:525      OR R0,R1
.org 0x427B
    BNE +40 ; ahn8_fs.c:526      BNE L_67
.org 0x427D
    LDI16 RP0,0x8582 ; ahn8_fs.c:528      LDI16 RP0,g_fat_size_524
.org 0x4281
    LDI16 RP1,0x0002 ; ahn8_fs.c:529      LDI16 RP1,2
.org 0x4285
    ADD16 RP0,RP1 ; ahn8_fs.c:530      ADD16 RP0,RP1
.org 0x4287
    LDX16 RP0,[RP0] ; ahn8_fs.c:531      LDX16 RP0,[RP0]
.org 0x4289
    LDI16 RP1,0x0000 ; ahn8_fs.c:532      LDI16 RP1,0x0000
.org 0x428D
    CMP16 RP0,RP1 ; ahn8_fs.c:533      CMP16 RP0,RP1
.org 0x428F
    LDI16 RP0,0x0001 ; ahn8_fs.c:534      LDI16 RP0,1
.org 0x4293
    BEQ +4 ; ahn8_fs.c:535      BEQ +4
.org 0x4295
    LDI16 RP0,0x0000 ; ahn8_fs.c:536      LDI16 RP0,0
.org 0x4299
    OR R0,R1 ; ahn8_fs.c:537      OR R0,R1
.org 0x429B
    LDI16 RP0,0x0000 ; ahn8_fs.c:538      LDI16 RP0,0
.org 0x429F
    BEQ +2 ; ahn8_fs.c:539      BEQ +2
.org 0x42A1
    INC16 RP0 ; ahn8_fs.c:540      INC16 RP0
.org 0x42A3
    JR +4 ; ahn8_fs.c:541      JR L_68
.org 0x42A5
    LDI16 RP0,0x0000 ; ahn8_fs.c:543      LDI16 RP0,0
.org 0x42A9
    OR R0,R1 ; ahn8_fs.c:545      OR R0,R1
.org 0x42AB
    BNE +33 ; ahn8_fs.c:546      BNE L_65
.org 0x42AD
    LDI16 RP0,0x0008 ; ahn8_fs.c:548      LDI16 RP0,8
.org 0x42B1
    ADD16 RP0,RP3 ; ahn8_fs.c:549      ADD16 RP0,RP3
.org 0x42B3
    PUSH16 RP0 ; ahn8_fs.c:550      PUSH16 RP0
.org 0x42B5
    LDI16 RP0,0x0010 ; ahn8_fs.c:551      LDI16 RP0,16
.org 0x42B9
    ADD16 RP0,RP3 ; ahn8_fs.c:552      ADD16 RP0,RP3
.org 0x42BB
    PUSH16 RP0 ; ahn8_fs.c:553      PUSH16 RP0
.org 0x42BD
    CALL 0x4F2D ; ahn8_fs.c:554      CALL fn_lt32_61
.org 0x42C0
    ADJSP +4 ; ahn8_fs.c:555      ADJSP +4
.org 0x42C2
    OR R0,R1 ; ahn8_fs.c:556      OR R0,R1
.org 0x42C4
    LDI16 RP0,0x0000 ; ahn8_fs.c:557      LDI16 RP0,0
.org 0x42C8
    BEQ +2 ; ahn8_fs.c:558      BEQ +2
.org 0x42CA
    INC16 RP0 ; ahn8_fs.c:559      INC16 RP0
.org 0x42CC
    JR +4 ; ahn8_fs.c:560      JR L_66
.org 0x42CE
    LDI16 RP0,0x0001 ; ahn8_fs.c:562      LDI16 RP0,1
.org 0x42D2
    OR R0,R1 ; ahn8_fs.c:564      OR R0,R1
.org 0x42D4
    BEQ +7 ; ahn8_fs.c:565      BEQ L_63
.org 0x42D6
    LDI16 RP0,0x0101 ; ahn8_fs.c:567      LDI16 RP0,0x0101
.org 0x42DA
    JMP 0x457B ; ahn8_fs.c:568      JMP L_1
.org 0x42DD
    LDI16 RP0,0x857A ; ahn8_fs.c:571      LDI16 RP0,g_volume_end_516
.org 0x42E1
    PUSH16 RP0 ; ahn8_fs.c:572      PUSH16 RP0
.org 0x42E3
    LDI16 RP0,0x8576 ; ahn8_fs.c:573      LDI16 RP0,g_partition_512
.org 0x42E7
    PUSH16 RP0 ; ahn8_fs.c:574      PUSH16 RP0
.org 0x42E9
    LDI16 RP0,0x0010 ; ahn8_fs.c:575      LDI16 RP0,16
.org 0x42ED
    ADD16 RP0,RP3 ; ahn8_fs.c:576      ADD16 RP0,RP3
.org 0x42EF
    PUSH16 RP0 ; ahn8_fs.c:577      PUSH16 RP0
.org 0x42F1
    CALL 0x4FBD ; ahn8_fs.c:578      CALL fn_add32_62
.org 0x42F4
    ADJSP +6 ; ahn8_fs.c:579      ADJSP +6
.org 0x42F6
    OR R0,R1 ; ahn8_fs.c:580      OR R0,R1
.org 0x42F8
    BEQ +7 ; ahn8_fs.c:581      BEQ L_69
.org 0x42FA
    LDI16 RP0,0x0101 ; ahn8_fs.c:583      LDI16 RP0,0x0101
.org 0x42FE
    JMP 0x457B ; ahn8_fs.c:584      JMP L_1
.org 0x4301
    LDI16 RP0,0x857E ; ahn8_fs.c:587      LDI16 RP0,g_fat_start_520
.org 0x4305
    PUSH16 RP0 ; ahn8_fs.c:588      PUSH16 RP0
.org 0x4307
    LDI16 RP0,0x8576 ; ahn8_fs.c:589      LDI16 RP0,g_partition_512
.org 0x430B
    PUSH16 RP0 ; ahn8_fs.c:590      PUSH16 RP0
.org 0x430D
    CALL 0x4E67 ; ahn8_fs.c:591      CALL fn_copy32_59
.org 0x4310
    ADJSP +4 ; ahn8_fs.c:592      ADJSP +4
.org 0x4312
    LDI16 RP0,0x857E ; ahn8_fs.c:593      LDI16 RP0,g_fat_start_520
.org 0x4316
    PUSH16 RP0 ; ahn8_fs.c:594      PUSH16 RP0
.org 0x4318
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:595      LDXI16 RP0,[RP3+34]
.org 0x431B
    PUSH16 RP0 ; ahn8_fs.c:596      PUSH16 RP0
.org 0x431D
    CALL 0x50BE ; ahn8_fs.c:597      CALL fn_add16_63
.org 0x4320
    ADJSP +4 ; ahn8_fs.c:598      ADJSP +4
.org 0x4322
    OR R0,R1 ; ahn8_fs.c:599      OR R0,R1
.org 0x4324
    BEQ +7 ; ahn8_fs.c:600      BEQ L_71
.org 0x4326
    LDI16 RP0,0x0101 ; ahn8_fs.c:602      LDI16 RP0,0x0101
.org 0x432A
    JMP 0x457B ; ahn8_fs.c:603      JMP L_1
.org 0x432D
    LDI16 RP0,0x0018 ; ahn8_fs.c:606      LDI16 RP0,24
.org 0x4331
    ADD16 RP0,RP3 ; ahn8_fs.c:607      ADD16 RP0,RP3
.org 0x4333
    PUSH16 RP0 ; ahn8_fs.c:608      PUSH16 RP0
.org 0x4335
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:609      LDXI16 RP0,[RP3+34]
.org 0x4338
    PUSH16 RP0 ; ahn8_fs.c:610      PUSH16 RP0
.org 0x433A
    LDI16 RP0,0x0000 ; ahn8_fs.c:611      LDI16 RP0,0x0000
.org 0x433E
    PUSH16 RP0 ; ahn8_fs.c:612      PUSH16 RP0
.org 0x4340
    CALL 0x4E1B ; ahn8_fs.c:613      CALL fn_set32_58
.org 0x4343
    ADJSP +6 ; ahn8_fs.c:614      ADJSP +6
.org 0x4345
    LDI16 RP0,0x0000 ; ahn8_fs.c:616      LDI16 RP0,0x0000
.org 0x4349
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:617      STXI16 [RP3+38],RP0
.org 0x434C
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:619      LDXI16 RP0,[RP3+38]
.org 0x434F
    LDXI16 RP1,[RP3+36] ; ahn8_fs.c:620      LDXI16 RP1,[RP3+36]
.org 0x4352
    CMP16 RP0,RP1 ; ahn8_fs.c:621      CMP16 RP0,RP1
.org 0x4354
    BHS +52 ; ahn8_fs.c:622      BHS L_76
.org 0x4356
    LDI16 RP0,0x0018 ; ahn8_fs.c:624      LDI16 RP0,24
.org 0x435A
    ADD16 RP0,RP3 ; ahn8_fs.c:625      ADD16 RP0,RP3
.org 0x435C
    PUSH16 RP0 ; ahn8_fs.c:626      PUSH16 RP0
.org 0x435E
    LDI16 RP0,0x0018 ; ahn8_fs.c:627      LDI16 RP0,24
.org 0x4362
    ADD16 RP0,RP3 ; ahn8_fs.c:628      ADD16 RP0,RP3
.org 0x4364
    PUSH16 RP0 ; ahn8_fs.c:629      PUSH16 RP0
.org 0x4366
    LDI16 RP0,0x8582 ; ahn8_fs.c:630      LDI16 RP0,g_fat_size_524
.org 0x436A
    PUSH16 RP0 ; ahn8_fs.c:631      PUSH16 RP0
.org 0x436C
    CALL 0x4FBD ; ahn8_fs.c:632      CALL fn_add32_62
.org 0x436F
    ADJSP +6 ; ahn8_fs.c:633      ADJSP +6
.org 0x4371
    OR R0,R1 ; ahn8_fs.c:634      OR R0,R1
.org 0x4373
    BEQ +7 ; ahn8_fs.c:635      BEQ L_77
.org 0x4375
    LDI16 RP0,0x0101 ; ahn8_fs.c:637      LDI16 RP0,0x0101
.org 0x4379
    JMP 0x457B ; ahn8_fs.c:638      JMP L_1
.org 0x437C
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:641      LDXI16 RP0,[RP3+38]
.org 0x437F
    MOV16 RP2,RP0 ; ahn8_fs.c:642      MOV16 RP2,RP0
.org 0x4381
    INC16 RP0 ; ahn8_fs.c:643      INC16 RP0
.org 0x4383
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:644      STXI16 [RP3+38],RP0
.org 0x4386
    MOV16 RP0,RP2 ; ahn8_fs.c:645      MOV16 RP0,RP2
.org 0x4388
    JR -62 ; ahn8_fs.c:646      JR L_74
.org 0x438A
    LDI16 RP0,0x0018 ; ahn8_fs.c:650      LDI16 RP0,24
.org 0x438E
    ADD16 RP0,RP3 ; ahn8_fs.c:651      ADD16 RP0,RP3
.org 0x4390
    PUSH16 RP0 ; ahn8_fs.c:652      PUSH16 RP0
.org 0x4392
    LDI16 RP0,0x0010 ; ahn8_fs.c:653      LDI16 RP0,16
.org 0x4396
    ADD16 RP0,RP3 ; ahn8_fs.c:654      ADD16 RP0,RP3
.org 0x4398
    PUSH16 RP0 ; ahn8_fs.c:655      PUSH16 RP0
.org 0x439A
    CALL 0x4F2D ; ahn8_fs.c:656      CALL fn_lt32_61
.org 0x439D
    ADJSP +4 ; ahn8_fs.c:657      ADJSP +4
.org 0x439F
    OR R0,R1 ; ahn8_fs.c:658      OR R0,R1
.org 0x43A1
    LDI16 RP0,0x0000 ; ahn8_fs.c:659      LDI16 RP0,0
.org 0x43A5
    BNE +2 ; ahn8_fs.c:660      BNE +2
.org 0x43A7
    INC16 RP0 ; ahn8_fs.c:661      INC16 RP0
.org 0x43A9
    OR R0,R1 ; ahn8_fs.c:662      OR R0,R1
.org 0x43AB
    BNE +37 ; ahn8_fs.c:663      BNE L_81
.org 0x43AD
    LDI16 RP0,0x8586 ; ahn8_fs.c:665      LDI16 RP0,g_data_start_528
.org 0x43B1
    PUSH16 RP0 ; ahn8_fs.c:666      PUSH16 RP0
.org 0x43B3
    LDI16 RP0,0x8576 ; ahn8_fs.c:667      LDI16 RP0,g_partition_512
.org 0x43B7
    PUSH16 RP0 ; ahn8_fs.c:668      PUSH16 RP0
.org 0x43B9
    LDI16 RP0,0x0018 ; ahn8_fs.c:669      LDI16 RP0,24
.org 0x43BD
    ADD16 RP0,RP3 ; ahn8_fs.c:670      ADD16 RP0,RP3
.org 0x43BF
    PUSH16 RP0 ; ahn8_fs.c:671      PUSH16 RP0
.org 0x43C1
    CALL 0x4FBD ; ahn8_fs.c:672      CALL fn_add32_62
.org 0x43C4
    ADJSP +6 ; ahn8_fs.c:673      ADJSP +6
.org 0x43C6
    OR R0,R1 ; ahn8_fs.c:674      OR R0,R1
.org 0x43C8
    LDI16 RP0,0x0000 ; ahn8_fs.c:675      LDI16 RP0,0
.org 0x43CC
    BEQ +2 ; ahn8_fs.c:676      BEQ +2
.org 0x43CE
    INC16 RP0 ; ahn8_fs.c:677      INC16 RP0
.org 0x43D0
    JR +4 ; ahn8_fs.c:678      JR L_82
.org 0x43D2
    LDI16 RP0,0x0001 ; ahn8_fs.c:680      LDI16 RP0,1
.org 0x43D6
    OR R0,R1 ; ahn8_fs.c:682      OR R0,R1
.org 0x43D8
    BEQ +7 ; ahn8_fs.c:683      BEQ L_79
.org 0x43DA
    LDI16 RP0,0x0101 ; ahn8_fs.c:685      LDI16 RP0,0x0101
.org 0x43DE
    JMP 0x457B ; ahn8_fs.c:686      JMP L_1
.org 0x43E1
    LDI16 RP0,0x0014 ; ahn8_fs.c:689      LDI16 RP0,20
.org 0x43E5
    ADD16 RP0,RP3 ; ahn8_fs.c:690      ADD16 RP0,RP3
.org 0x43E7
    PUSH16 RP0 ; ahn8_fs.c:691      PUSH16 RP0
.org 0x43E9
    LDI16 RP0,0x0010 ; ahn8_fs.c:692      LDI16 RP0,16
.org 0x43ED
    ADD16 RP0,RP3 ; ahn8_fs.c:693      ADD16 RP0,RP3
.org 0x43EF
    PUSH16 RP0 ; ahn8_fs.c:694      PUSH16 RP0
.org 0x43F1
    LDI16 RP0,0x0018 ; ahn8_fs.c:695      LDI16 RP0,24
.org 0x43F5
    ADD16 RP0,RP3 ; ahn8_fs.c:696      ADD16 RP0,RP3
.org 0x43F7
    PUSH16 RP0 ; ahn8_fs.c:697      PUSH16 RP0
.org 0x43F9
    CALL 0x514C ; ahn8_fs.c:698      CALL fn_sub32_64
.org 0x43FC
    ADJSP +6 ; ahn8_fs.c:699      ADJSP +6
.org 0x43FE
    LD16 RP0,[0x859E] ; ahn8_fs.c:701      LD16 RP0,[g_spc_552]
.org 0x4402
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:702      STXI16 [RP3+38],RP0
.org 0x4405
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:704      LDXI16 RP0,[RP3+38]
.org 0x4408
    LDI16 RP1,0x0001 ; ahn8_fs.c:705      LDI16 RP1,0x0001
.org 0x440C
    CMP16 RP0,RP1 ; ahn8_fs.c:706      CMP16 RP0,RP1
.org 0x440E
    BLS +25 ; ahn8_fs.c:707      BLS L_86
.org 0x4410
    LDI16 RP0,0x0014 ; ahn8_fs.c:709      LDI16 RP0,20
.org 0x4414
    ADD16 RP0,RP3 ; ahn8_fs.c:710      ADD16 RP0,RP3
.org 0x4416
    PUSH16 RP0 ; ahn8_fs.c:711      PUSH16 RP0
.org 0x4418
    CALL 0x51F2 ; ahn8_fs.c:712      CALL fn_shr32_65
.org 0x441B
    ADJSP +2 ; ahn8_fs.c:713      ADJSP +2
.org 0x441D
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:715      LDXI16 RP0,[RP3+38]
.org 0x4420
    SHR R1 ; ahn8_fs.c:716      SHR R1
.org 0x4422
    RCR R0 ; ahn8_fs.c:717      RCR R0
.org 0x4424
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:718      STXI16 [RP3+38],RP0
.org 0x4427
    JR -36 ; ahn8_fs.c:719      JR L_84
.org 0x4429
    LDI16 RP0,0x001C ; ahn8_fs.c:723      LDI16 RP0,28
.org 0x442D
    ADD16 RP0,RP3 ; ahn8_fs.c:724      ADD16 RP0,RP3
.org 0x442F
    PUSH16 RP0 ; ahn8_fs.c:725      PUSH16 RP0
.org 0x4431
    LDI16 RP0,0xFFF5 ; ahn8_fs.c:726      LDI16 RP0,0xFFF5
.org 0x4435
    PUSH16 RP0 ; ahn8_fs.c:727      PUSH16 RP0
.org 0x4437
    LDI16 RP0,0x0000 ; ahn8_fs.c:728      LDI16 RP0,0x0000
.org 0x443B
    PUSH16 RP0 ; ahn8_fs.c:729      PUSH16 RP0
.org 0x443D
    CALL 0x4E1B ; ahn8_fs.c:730      CALL fn_set32_58
.org 0x4440
    ADJSP +6 ; ahn8_fs.c:731      ADJSP +6
.org 0x4442
    LDI16 RP0,0x0014 ; ahn8_fs.c:733      LDI16 RP0,20
.org 0x4446
    ADD16 RP0,RP3 ; ahn8_fs.c:734      ADD16 RP0,RP3
.org 0x4448
    PUSH16 RP0 ; ahn8_fs.c:735      PUSH16 RP0
.org 0x444A
    LDI16 RP0,0x001C ; ahn8_fs.c:736      LDI16 RP0,28
.org 0x444E
    ADD16 RP0,RP3 ; ahn8_fs.c:737      ADD16 RP0,RP3
.org 0x4450
    PUSH16 RP0 ; ahn8_fs.c:738      PUSH16 RP0
.org 0x4452
    CALL 0x4F2D ; ahn8_fs.c:739      CALL fn_lt32_61
.org 0x4455
    ADJSP +4 ; ahn8_fs.c:740      ADJSP +4
.org 0x4457
    OR R0,R1 ; ahn8_fs.c:741      OR R0,R1
.org 0x4459
    BNE +42 ; ahn8_fs.c:742      BNE L_89
.org 0x445B
    LDI16 RP0,0x0014 ; ahn8_fs.c:744      LDI16 RP0,20
.org 0x445F
    ADD16 RP0,RP3 ; ahn8_fs.c:745      ADD16 RP0,RP3
.org 0x4461
    LDI16 RP1,0x0002 ; ahn8_fs.c:746      LDI16 RP1,2
.org 0x4465
    ADD16 RP0,RP1 ; ahn8_fs.c:747      ADD16 RP0,RP1
.org 0x4467
    LDX16 RP0,[RP0] ; ahn8_fs.c:748      LDX16 RP0,[RP0]
.org 0x4469
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:749      LDI16 RP1,0x0FF0
.org 0x446D
    CMP16 RP0,RP1 ; ahn8_fs.c:750      CMP16 RP0,RP1
.org 0x446F
    LDI16 RP0,0x0001 ; ahn8_fs.c:751      LDI16 RP0,1
.org 0x4473
    BHS +4 ; ahn8_fs.c:752      BHS +4
.org 0x4475
    LDI16 RP0,0x0000 ; ahn8_fs.c:753      LDI16 RP0,0
.org 0x4479
    OR R0,R1 ; ahn8_fs.c:754      OR R0,R1
.org 0x447B
    LDI16 RP0,0x0000 ; ahn8_fs.c:755      LDI16 RP0,0
.org 0x447F
    BEQ +2 ; ahn8_fs.c:756      BEQ +2
.org 0x4481
    INC16 RP0 ; ahn8_fs.c:757      INC16 RP0
.org 0x4483
    JR +4 ; ahn8_fs.c:758      JR L_90
.org 0x4485
    LDI16 RP0,0x0001 ; ahn8_fs.c:760      LDI16 RP0,1
.org 0x4489
    OR R0,R1 ; ahn8_fs.c:762      OR R0,R1
.org 0x448B
    BEQ +7 ; ahn8_fs.c:763      BEQ L_87
.org 0x448D
    LDI16 RP0,0x0101 ; ahn8_fs.c:765      LDI16 RP0,0x0101
.org 0x4491
    JMP 0x457B ; ahn8_fs.c:766      JMP L_1
.org 0x4494
    LDI16 RP0,0x858A ; ahn8_fs.c:769      LDI16 RP0,g_last_cluster_532
.org 0x4498
    PUSH16 RP0 ; ahn8_fs.c:770      PUSH16 RP0
.org 0x449A
    LDI16 RP0,0x0014 ; ahn8_fs.c:771      LDI16 RP0,20
.org 0x449E
    ADD16 RP0,RP3 ; ahn8_fs.c:772      ADD16 RP0,RP3
.org 0x44A0
    PUSH16 RP0 ; ahn8_fs.c:773      PUSH16 RP0
.org 0x44A2
    CALL 0x4E67 ; ahn8_fs.c:774      CALL fn_copy32_59
.org 0x44A5
    ADJSP +4 ; ahn8_fs.c:775      ADJSP +4
.org 0x44A7
    LDI16 RP0,0x858A ; ahn8_fs.c:776      LDI16 RP0,g_last_cluster_532
.org 0x44AB
    PUSH16 RP0 ; ahn8_fs.c:777      PUSH16 RP0
.org 0x44AD
    LDI16 RP0,0x0001 ; ahn8_fs.c:778      LDI16 RP0,0x0001
.org 0x44B1
    PUSH16 RP0 ; ahn8_fs.c:779      PUSH16 RP0
.org 0x44B3
    CALL 0x50BE ; ahn8_fs.c:780      CALL fn_add16_63
.org 0x44B6
    ADJSP +4 ; ahn8_fs.c:781      ADJSP +4
.org 0x44B8
    OR R0,R1 ; ahn8_fs.c:782      OR R0,R1
.org 0x44BA
    BNE +33 ; ahn8_fs.c:783      BNE L_93
.org 0x44BC
    LDI16 RP0,0x858E ; ahn8_fs.c:785      LDI16 RP0,g_root_536
.org 0x44C0
    PUSH16 RP0 ; ahn8_fs.c:786      PUSH16 RP0
.org 0x44C2
    CALL 0x53AC ; ahn8_fs.c:787      CALL fn_legal_cluster_68
.org 0x44C5
    ADJSP +2 ; ahn8_fs.c:788      ADJSP +2
.org 0x44C7
    OR R0,R1 ; ahn8_fs.c:789      OR R0,R1
.org 0x44C9
    LDI16 RP0,0x0000 ; ahn8_fs.c:790      LDI16 RP0,0
.org 0x44CD
    BNE +2 ; ahn8_fs.c:791      BNE +2
.org 0x44CF
    INC16 RP0 ; ahn8_fs.c:792      INC16 RP0
.org 0x44D1
    OR R0,R1 ; ahn8_fs.c:793      OR R0,R1
.org 0x44D3
    LDI16 RP0,0x0000 ; ahn8_fs.c:794      LDI16 RP0,0
.org 0x44D7
    BEQ +2 ; ahn8_fs.c:795      BEQ +2
.org 0x44D9
    INC16 RP0 ; ahn8_fs.c:796      INC16 RP0
.org 0x44DB
    JR +4 ; ahn8_fs.c:797      JR L_94
.org 0x44DD
    LDI16 RP0,0x0001 ; ahn8_fs.c:799      LDI16 RP0,1
.org 0x44E1
    OR R0,R1 ; ahn8_fs.c:801      OR R0,R1
.org 0x44E3
    BEQ +7 ; ahn8_fs.c:802      BEQ L_91
.org 0x44E5
    LDI16 RP0,0x0101 ; ahn8_fs.c:804      LDI16 RP0,0x0101
.org 0x44E9
    JMP 0x457B ; ahn8_fs.c:805      JMP L_1
.org 0x44EC
    LDI16 RP0,0x001C ; ahn8_fs.c:808      LDI16 RP0,28
.org 0x44F0
    ADD16 RP0,RP3 ; ahn8_fs.c:809      ADD16 RP0,RP3
.org 0x44F2
    PUSH16 RP0 ; ahn8_fs.c:810      PUSH16 RP0
.org 0x44F4
    LDI16 RP0,0x858A ; ahn8_fs.c:811      LDI16 RP0,g_last_cluster_532
.org 0x44F8
    PUSH16 RP0 ; ahn8_fs.c:812      PUSH16 RP0
.org 0x44FA
    CALL 0x4E67 ; ahn8_fs.c:813      CALL fn_copy32_59
.org 0x44FD
    ADJSP +4 ; ahn8_fs.c:814      ADJSP +4
.org 0x44FF
    LDI16 RP0,0x001C ; ahn8_fs.c:815      LDI16 RP0,28
.org 0x4503
    ADD16 RP0,RP3 ; ahn8_fs.c:816      ADD16 RP0,RP3
.org 0x4505
    PUSH16 RP0 ; ahn8_fs.c:817      PUSH16 RP0
.org 0x4507
    LDI16 RP0,0x0080 ; ahn8_fs.c:818      LDI16 RP0,0x0080
.org 0x450B
    PUSH16 RP0 ; ahn8_fs.c:819      PUSH16 RP0
.org 0x450D
    CALL 0x50BE ; ahn8_fs.c:820      CALL fn_add16_63
.org 0x4510
    ADJSP +4 ; ahn8_fs.c:821      ADJSP +4
.org 0x4512
    OR R0,R1 ; ahn8_fs.c:822      OR R0,R1
.org 0x4514
    BEQ +6 ; ahn8_fs.c:823      BEQ L_95
.org 0x4516
    LDI16 RP0,0x0101 ; ahn8_fs.c:825      LDI16 RP0,0x0101
.org 0x451A
    JR +95 ; ahn8_fs.c:826      JR L_1
.org 0x451C
    LDI16 RP0,0x0000 ; ahn8_fs.c:829      LDI16 RP0,0x0000
.org 0x4520
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:830      STXI16 [RP3+38],RP0
.org 0x4523
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:832      LDXI16 RP0,[RP3+38]
.org 0x4526
    LDI16 RP1,0x0007 ; ahn8_fs.c:833      LDI16 RP1,0x0007
.org 0x452A
    CMP16 RP0,RP1 ; ahn8_fs.c:834      CMP16 RP0,RP1
.org 0x452C
    BHS +27 ; ahn8_fs.c:835      BHS L_100
.org 0x452E
    LDI16 RP0,0x001C ; ahn8_fs.c:837      LDI16 RP0,28
.org 0x4532
    ADD16 RP0,RP3 ; ahn8_fs.c:838      ADD16 RP0,RP3
.org 0x4534
    PUSH16 RP0 ; ahn8_fs.c:839      PUSH16 RP0
.org 0x4536
    CALL 0x51F2 ; ahn8_fs.c:840      CALL fn_shr32_65
.org 0x4539
    ADJSP +2 ; ahn8_fs.c:841      ADJSP +2
.org 0x453B
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:843      LDXI16 RP0,[RP3+38]
.org 0x453E
    MOV16 RP2,RP0 ; ahn8_fs.c:844      MOV16 RP2,RP0
.org 0x4540
    INC16 RP0 ; ahn8_fs.c:845      INC16 RP0
.org 0x4542
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:846      STXI16 [RP3+38],RP0
.org 0x4545
    MOV16 RP0,RP2 ; ahn8_fs.c:847      MOV16 RP0,RP2
.org 0x4547
    JR -38 ; ahn8_fs.c:848      JR L_98
.org 0x4549
    LDI16 RP0,0x8582 ; ahn8_fs.c:852      LDI16 RP0,g_fat_size_524
.org 0x454D
    PUSH16 RP0 ; ahn8_fs.c:853      PUSH16 RP0
.org 0x454F
    LDI16 RP0,0x001C ; ahn8_fs.c:854      LDI16 RP0,28
.org 0x4553
    ADD16 RP0,RP3 ; ahn8_fs.c:855      ADD16 RP0,RP3
.org 0x4555
    PUSH16 RP0 ; ahn8_fs.c:856      PUSH16 RP0
.org 0x4557
    CALL 0x4F2D ; ahn8_fs.c:857      CALL fn_lt32_61
.org 0x455A
    ADJSP +4 ; ahn8_fs.c:858      ADJSP +4
.org 0x455C
    OR R0,R1 ; ahn8_fs.c:859      OR R0,R1
.org 0x455E
    BEQ +6 ; ahn8_fs.c:860      BEQ L_101
.org 0x4560
    LDI16 RP0,0x0101 ; ahn8_fs.c:862      LDI16 RP0,0x0101
.org 0x4564
    JR +21 ; ahn8_fs.c:863      JR L_1
.org 0x4566
    LDI16 RP0,0x0001 ; ahn8_fs.c:866      LDI16 RP0,0x0001
.org 0x456A
    LDI R1,0x00 ; ahn8_fs.c:867      LDI R1,0
.org 0x456D
    ST [0x85A8],R0 ; ahn8_fs.c:868      ST [g_mounted_562+0],R0
.org 0x4571
    LDI16 RP0,0x0000 ; ahn8_fs.c:869      LDI16 RP0,0x0000
.org 0x4575
    JR +4 ; ahn8_fs.c:870      JR L_1
.org 0x4577
    LDI16 RP0,0x0000 ; ahn8_fs.c:872      LDI16 RP0,0
.org 0x457B
    LDI16 RP1,0x002A ; ahn8_fs.c:874      LDI16 RP1,42
.org 0x457F
    ADD16 RP3,RP1 ; ahn8_fs.c:875      ADD16 RP3,RP1
.org 0x4581
    RET ; ahn8_fs.c:876      RET
.org 0x4582
    LDI16 RP1,0x000C ; ahn8_fs.c:880      LDI16 RP1,12
.org 0x4586
    SUB16 RP3,RP1 ; ahn8_fs.c:881      SUB16 RP3,RP1
.org 0x4588
    LDI16 RP1,0xA000 ; ahn8_fs.c:882      LDI16 RP1,0xA000
.org 0x458C
    CMP16 RP3,RP1 ; ahn8_fs.c:883      CMP16 RP3,RP1
.org 0x458E
    BHS +3 ; ahn8_fs.c:884      BHS +3
.org 0x4590
    JMP 0x58A7 ; ahn8_fs.c:885      JMP __frame_fault
.org 0x4593
    LDI16 RP0,0x858E ; ahn8_fs.c:888      LDI16 RP0,g_root_536
.org 0x4597
    LDX16 RP0,[RP0] ; ahn8_fs.c:889      LDX16 RP0,[RP0]
.org 0x4599
    PUSH16 RP0 ; ahn8_fs.c:890      PUSH16 RP0
.org 0x459B
    LDI16 RP0,0x858E ; ahn8_fs.c:891      LDI16 RP0,g_root_536
.org 0x459F
    LDI16 RP1,0x0002 ; ahn8_fs.c:892      LDI16 RP1,2
.org 0x45A3
    ADD16 RP0,RP1 ; ahn8_fs.c:893      ADD16 RP0,RP1
.org 0x45A5
    LDX16 RP0,[RP0] ; ahn8_fs.c:894      LDX16 RP0,[RP0]
.org 0x45A7
    PUSH16 RP0 ; ahn8_fs.c:895      PUSH16 RP0
.org 0x45A9
    LDI16 RP0,0x0001 ; ahn8_fs.c:896      LDI16 RP0,0x0001
.org 0x45AD
    PUSH16 RP0 ; ahn8_fs.c:897      PUSH16 RP0
.org 0x45AF
    CALL 0x57FD ; ahn8_fs.c:898      CALL fn_make_cursor_72
.org 0x45B2
    ADJSP +6 ; ahn8_fs.c:899      ADJSP +6
.org 0x45B4
    JR +4 ; ahn8_fs.c:900      JR L_103
.org 0x45B6
    LDI16 RP0,0x0000 ; ahn8_fs.c:902      LDI16 RP0,0
.org 0x45BA
    LDI16 RP1,0x000C ; ahn8_fs.c:904      LDI16 RP1,12
.org 0x45BE
    ADD16 RP3,RP1 ; ahn8_fs.c:905      ADD16 RP3,RP1
.org 0x45C0
    RET ; ahn8_fs.c:906      RET
.org 0x45C1
    LDI16 RP1,0x000C ; ahn8_fs.c:910      LDI16 RP1,12
.org 0x45C5
    SUB16 RP3,RP1 ; ahn8_fs.c:911      SUB16 RP3,RP1
.org 0x45C7
    LDI16 RP1,0xA000 ; ahn8_fs.c:912      LDI16 RP1,0xA000
.org 0x45CB
    CMP16 RP3,RP1 ; ahn8_fs.c:913      CMP16 RP3,RP1
.org 0x45CD
    BHS +3 ; ahn8_fs.c:914      BHS +3
.org 0x45CF
    JMP 0x58A7 ; ahn8_fs.c:915      JMP __frame_fault
.org 0x45D2
    LDS16 RP0,[SP+2] ; ahn8_fs.c:916      LDS16 RP0,[SP+2]
.org 0x45D5
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:917      STXI16 [RP3+0],RP0
.org 0x45D8
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:920      LDXI16 RP0,[RP3+0]
.org 0x45DB
    LDI16 RP1,0x000D ; ahn8_fs.c:921      LDI16 RP1,13
.org 0x45DF
    ADD16 RP0,RP1 ; ahn8_fs.c:922      ADD16 RP0,RP1
.org 0x45E1
    LDX R0,[RP0] ; ahn8_fs.c:923      LDX R0,[RP0]
.org 0x45E3
    LDI R1,0x00 ; ahn8_fs.c:924      LDI R1,0
.org 0x45E6
    ANDI R0,0x10 ; ahn8_fs.c:925      ANDI R0,16
.org 0x45E9
    LDI R1,0x00 ; ahn8_fs.c:926      LDI R1,0
.org 0x45EC
    OR R0,R1 ; ahn8_fs.c:927      OR R0,R1
.org 0x45EE
    LDI16 RP0,0x0000 ; ahn8_fs.c:928      LDI16 RP0,0
.org 0x45F2
    BNE +2 ; ahn8_fs.c:929      BNE +2
.org 0x45F4
    INC16 RP0 ; ahn8_fs.c:930      INC16 RP0
.org 0x45F6
    OR R0,R1 ; ahn8_fs.c:931      OR R0,R1
.org 0x45F8
    BEQ +6 ; ahn8_fs.c:932      BEQ L_109
.org 0x45FA
    LDI16 RP0,0x0101 ; ahn8_fs.c:934      LDI16 RP0,0x0101
.org 0x45FE
    JR +43 ; ahn8_fs.c:935      JR L_106
.org 0x4600
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:938      LDXI16 RP0,[RP3+0]
.org 0x4603
    LDI16 RP1,0x000E ; ahn8_fs.c:939      LDI16 RP1,14
.org 0x4607
    ADD16 RP0,RP1 ; ahn8_fs.c:940      ADD16 RP0,RP1
.org 0x4609
    LDX16 RP0,[RP0] ; ahn8_fs.c:941      LDX16 RP0,[RP0]
.org 0x460B
    PUSH16 RP0 ; ahn8_fs.c:942      PUSH16 RP0
.org 0x460D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:943      LDXI16 RP0,[RP3+0]
.org 0x4610
    LDI16 RP1,0x0010 ; ahn8_fs.c:944      LDI16 RP1,16
.org 0x4614
    ADD16 RP0,RP1 ; ahn8_fs.c:945      ADD16 RP0,RP1
.org 0x4616
    LDX16 RP0,[RP0] ; ahn8_fs.c:946      LDX16 RP0,[RP0]
.org 0x4618
    PUSH16 RP0 ; ahn8_fs.c:947      PUSH16 RP0
.org 0x461A
    LDI16 RP0,0x0001 ; ahn8_fs.c:948      LDI16 RP0,0x0001
.org 0x461E
    PUSH16 RP0 ; ahn8_fs.c:949      PUSH16 RP0
.org 0x4620
    CALL 0x57FD ; ahn8_fs.c:950      CALL fn_make_cursor_72
.org 0x4623
    ADJSP +6 ; ahn8_fs.c:951      ADJSP +6
.org 0x4625
    JR +4 ; ahn8_fs.c:952      JR L_106
.org 0x4627
    LDI16 RP0,0x0000 ; ahn8_fs.c:954      LDI16 RP0,0
.org 0x462B
    LDI16 RP1,0x000C ; ahn8_fs.c:956      LDI16 RP1,12
.org 0x462F
    ADD16 RP3,RP1 ; ahn8_fs.c:957      ADD16 RP3,RP1
.org 0x4631
    RET ; ahn8_fs.c:958      RET
.org 0x4632
    LDI16 RP1,0x000C ; ahn8_fs.c:962      LDI16 RP1,12
.org 0x4636
    SUB16 RP3,RP1 ; ahn8_fs.c:963      SUB16 RP3,RP1
.org 0x4638
    LDI16 RP1,0xA000 ; ahn8_fs.c:964      LDI16 RP1,0xA000
.org 0x463C
    CMP16 RP3,RP1 ; ahn8_fs.c:965      CMP16 RP3,RP1
.org 0x463E
    BHS +3 ; ahn8_fs.c:966      BHS +3
.org 0x4640
    JMP 0x58A7 ; ahn8_fs.c:967      JMP __frame_fault
.org 0x4643
    LDS16 RP0,[SP+2] ; ahn8_fs.c:968      LDS16 RP0,[SP+2]
.org 0x4646
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:969      STXI16 [RP3+0],RP0
.org 0x4649
    LD16 RP0,[0x85A0] ; ahn8_fs.c:978      LD16 RP0,[g_mode_554]
.org 0x464D
    LDI16 RP1,0x0001 ; ahn8_fs.c:979      LDI16 RP1,0x0001
.org 0x4651
    CMP16 RP0,RP1 ; ahn8_fs.c:980      CMP16 RP0,RP1
.org 0x4653
    BEQ +7 ; ahn8_fs.c:981      BEQ L_120
.org 0x4655
    LDI16 RP0,0x0103 ; ahn8_fs.c:983      LDI16 RP0,0x0103
.org 0x4659
    JMP 0x49DB ; ahn8_fs.c:984      JMP L_111
.org 0x465C
    CALL 0x5782 ; ahn8_fs.c:988      CALL fn_cursor_block_71
.org 0x465F
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:989      STXI16 [RP3+2],RP0
.org 0x4662
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:990      LDXI16 RP0,[RP3+2]
.org 0x4665
    OR R0,R1 ; ahn8_fs.c:991      OR R0,R1
.org 0x4667
    BEQ +14 ; ahn8_fs.c:992      BEQ L_127
.org 0x4669
    LDI16 RP0,0x0000 ; ahn8_fs.c:994      LDI16 RP0,0x0000
.org 0x466D
    ST16 [0x85A0],RP0 ; ahn8_fs.c:995      ST16 [g_mode_554+0],RP0
.org 0x4671
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:996      LDXI16 RP0,[RP3+2]
.org 0x4674
    JMP 0x49DB ; ahn8_fs.c:997      JMP L_111
.org 0x4677
    LD16 RP0,[0x85A4] ; ahn8_fs.c:1001      LD16 RP0,[g_offset_558]
.org 0x467B
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1002      STXI16 [RP3+4],RP0
.org 0x467E
    LD16 RP0,[0x85A4] ; ahn8_fs.c:1003      LD16 RP0,[g_offset_558]
.org 0x4682
    LDI16 RP1,0x0020 ; ahn8_fs.c:1004      LDI16 RP1,0x0020
.org 0x4686
    ADD16 RP0,RP1 ; ahn8_fs.c:1005      ADD16 RP0,RP1
.org 0x4688
    ST16 [0x85A4],RP0 ; ahn8_fs.c:1006      ST16 [g_offset_558+0],RP0
.org 0x468C
    LDI16 RP0,0x8376 ; ahn8_fs.c:1007      LDI16 RP0,g_sector_0
.org 0x4690
    LDXI16 RP1,[RP3+4] ; ahn8_fs.c:1008      LDXI16 RP1,[RP3+4]
.org 0x4693
    ADD16 RP0,RP1 ; ahn8_fs.c:1009      ADD16 RP0,RP1
.org 0x4695
    LDX R0,[RP0] ; ahn8_fs.c:1010      LDX R0,[RP0]
.org 0x4697
    LDI R1,0x00 ; ahn8_fs.c:1011      LDI R1,0
.org 0x469A
    LDI R1,0x00 ; ahn8_fs.c:1012      LDI R1,0
.org 0x469D
    STXI [RP3+10],R0 ; ahn8_fs.c:1013      STXI [RP3+10],R0
.org 0x46A0
    LDI16 RP0,0x8376 ; ahn8_fs.c:1014      LDI16 RP0,g_sector_0
.org 0x46A4
    PUSH16 RP0 ; ahn8_fs.c:1015      PUSH16 RP0
.org 0x46A6
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1016      LDXI16 RP0,[RP3+4]
.org 0x46A9
    LDI16 RP1,0x000B ; ahn8_fs.c:1017      LDI16 RP1,0x000B
.org 0x46AD
    ADD16 RP0,RP1 ; ahn8_fs.c:1018      ADD16 RP0,RP1
.org 0x46AF
    MOV16 RP1,RP0 ; ahn8_fs.c:1019      MOV16 RP1,RP0
.org 0x46B1
    POP16 RP0 ; ahn8_fs.c:1020      POP16 RP0
.org 0x46B3
    ADD16 RP0,RP1 ; ahn8_fs.c:1021      ADD16 RP0,RP1
.org 0x46B5
    LDX R0,[RP0] ; ahn8_fs.c:1022      LDX R0,[RP0]
.org 0x46B7
    LDI R1,0x00 ; ahn8_fs.c:1023      LDI R1,0
.org 0x46BA
    LDI R1,0x00 ; ahn8_fs.c:1024      LDI R1,0
.org 0x46BD
    STXI [RP3+11],R0 ; ahn8_fs.c:1025      STXI [RP3+11],R0
.org 0x46C0
    LDXI R0,[RP3+10] ; ahn8_fs.c:1027      LDXI R0,[RP3+10]
.org 0x46C3
    LDI R1,0x00 ; ahn8_fs.c:1028      LDI R1,0
.org 0x46C6
    OR R0,R1 ; ahn8_fs.c:1029      OR R0,R1
.org 0x46C8
    BNE +15 ; ahn8_fs.c:1030      BNE L_130
.org 0x46CA
    LDI16 RP0,0x0000 ; ahn8_fs.c:1032      LDI16 RP0,0x0000
.org 0x46CE
    ST16 [0x85A0],RP0 ; ahn8_fs.c:1033      ST16 [g_mode_554+0],RP0
.org 0x46D2
    LDI16 RP0,0x0100 ; ahn8_fs.c:1034      LDI16 RP0,0x0100
.org 0x46D6
    JMP 0x49DB ; ahn8_fs.c:1035      JMP L_111
.org 0x46D9
    LDXI R0,[RP3+10] ; ahn8_fs.c:1039      LDXI R0,[RP3+10]
.org 0x46DC
    LDI R1,0x00 ; ahn8_fs.c:1040      LDI R1,0
.org 0x46DF
    LDI16 RP1,0x00E5 ; ahn8_fs.c:1041      LDI16 RP1,0x00E5
.org 0x46E3
    CMP16 RP0,RP1 ; ahn8_fs.c:1042      CMP16 RP0,RP1
.org 0x46E5
    BEQ +34 ; ahn8_fs.c:1043      BEQ L_139
.org 0x46E7
    LDXI R0,[RP3+10] ; ahn8_fs.c:1045      LDXI R0,[RP3+10]
.org 0x46EA
    LDI R1,0x00 ; ahn8_fs.c:1046      LDI R1,0
.org 0x46ED
    LDI16 RP1,0x002E ; ahn8_fs.c:1047      LDI16 RP1,0x002E
.org 0x46F1
    CMP16 RP0,RP1 ; ahn8_fs.c:1048      CMP16 RP0,RP1
.org 0x46F3
    LDI16 RP0,0x0001 ; ahn8_fs.c:1049      LDI16 RP0,1
.org 0x46F7
    BEQ +4 ; ahn8_fs.c:1050      BEQ +4
.org 0x46F9
    LDI16 RP0,0x0000 ; ahn8_fs.c:1051      LDI16 RP0,0
.org 0x46FD
    OR R0,R1 ; ahn8_fs.c:1052      OR R0,R1
.org 0x46FF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1053      LDI16 RP0,0
.org 0x4703
    BEQ +2 ; ahn8_fs.c:1054      BEQ +2
.org 0x4705
    INC16 RP0 ; ahn8_fs.c:1055      INC16 RP0
.org 0x4707
    JR +4 ; ahn8_fs.c:1056      JR L_140
.org 0x4709
    LDI16 RP0,0x0001 ; ahn8_fs.c:1058      LDI16 RP0,1
.org 0x470D
    OR R0,R1 ; ahn8_fs.c:1060      OR R0,R1
.org 0x470F
    BNE +24 ; ahn8_fs.c:1061      BNE L_137
.org 0x4711
    LDXI R0,[RP3+11] ; ahn8_fs.c:1063      LDXI R0,[RP3+11]
.org 0x4714
    LDI R1,0x00 ; ahn8_fs.c:1064      LDI R1,0
.org 0x4717
    ANDI R0,0x08 ; ahn8_fs.c:1065      ANDI R0,8
.org 0x471A
    LDI R1,0x00 ; ahn8_fs.c:1066      LDI R1,0
.org 0x471D
    OR R0,R1 ; ahn8_fs.c:1067      OR R0,R1
.org 0x471F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1068      LDI16 RP0,0
.org 0x4723
    BEQ +2 ; ahn8_fs.c:1069      BEQ +2
.org 0x4725
    INC16 RP0 ; ahn8_fs.c:1070      INC16 RP0
.org 0x4727
    JR +4 ; ahn8_fs.c:1071      JR L_138
.org 0x4729
    LDI16 RP0,0x0001 ; ahn8_fs.c:1073      LDI16 RP0,1
.org 0x472D
    OR R0,R1 ; ahn8_fs.c:1075      OR R0,R1
.org 0x472F
    BNE +34 ; ahn8_fs.c:1076      BNE L_135
.org 0x4731
    LDXI R0,[RP3+11] ; ahn8_fs.c:1078      LDXI R0,[RP3+11]
.org 0x4734
    LDI R1,0x00 ; ahn8_fs.c:1079      LDI R1,0
.org 0x4737
    LDI16 RP1,0x000F ; ahn8_fs.c:1080      LDI16 RP1,0x000F
.org 0x473B
    CMP16 RP0,RP1 ; ahn8_fs.c:1081      CMP16 RP0,RP1
.org 0x473D
    LDI16 RP0,0x0001 ; ahn8_fs.c:1082      LDI16 RP0,1
.org 0x4741
    BEQ +4 ; ahn8_fs.c:1083      BEQ +4
.org 0x4743
    LDI16 RP0,0x0000 ; ahn8_fs.c:1084      LDI16 RP0,0
.org 0x4747
    OR R0,R1 ; ahn8_fs.c:1085      OR R0,R1
.org 0x4749
    LDI16 RP0,0x0000 ; ahn8_fs.c:1086      LDI16 RP0,0
.org 0x474D
    BEQ +2 ; ahn8_fs.c:1087      BEQ +2
.org 0x474F
    INC16 RP0 ; ahn8_fs.c:1088      INC16 RP0
.org 0x4751
    JR +4 ; ahn8_fs.c:1089      JR L_136
.org 0x4753
    LDI16 RP0,0x0001 ; ahn8_fs.c:1091      LDI16 RP0,1
.org 0x4757
    OR R0,R1 ; ahn8_fs.c:1093      OR R0,R1
.org 0x4759
    BEQ +3 ; ahn8_fs.c:1094      BEQ L_133
.org 0x475B
    JMP 0x49D4 ; ahn8_fs.c:1096      JMP L_124
.org 0x475E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1099      LDI16 RP0,0x0000
.org 0x4762
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1100      STXI16 [RP3+6],RP0
.org 0x4765
    LDI16 RP0,0x0000 ; ahn8_fs.c:1102      LDI16 RP0,0x0000
.org 0x4769
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1103      STXI16 [RP3+8],RP0
.org 0x476C
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1105      LDXI16 RP0,[RP3+8]
.org 0x476F
    LDI16 RP1,0x0008 ; ahn8_fs.c:1106      LDI16 RP1,0x0008
.org 0x4773
    CMP16 RP0,RP1 ; ahn8_fs.c:1107      CMP16 RP0,RP1
.org 0x4775
    BLO +3 ; ahn8_fs.c:1108      BLO +3
.org 0x4777
    JMP 0x481F ; ahn8_fs.c:1109      JMP L_144
.org 0x477A
    LDI16 RP0,0x8376 ; ahn8_fs.c:1110      LDI16 RP0,g_sector_0
.org 0x477E
    PUSH16 RP0 ; ahn8_fs.c:1111      PUSH16 RP0
.org 0x4780
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1112      LDXI16 RP0,[RP3+4]
.org 0x4783
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1113      LDXI16 RP1,[RP3+8]
.org 0x4786
    ADD16 RP0,RP1 ; ahn8_fs.c:1114      ADD16 RP0,RP1
.org 0x4788
    MOV16 RP1,RP0 ; ahn8_fs.c:1115      MOV16 RP1,RP0
.org 0x478A
    POP16 RP0 ; ahn8_fs.c:1116      POP16 RP0
.org 0x478C
    ADD16 RP0,RP1 ; ahn8_fs.c:1117      ADD16 RP0,RP1
.org 0x478E
    LDX R0,[RP0] ; ahn8_fs.c:1118      LDX R0,[RP0]
.org 0x4790
    LDI R1,0x00 ; ahn8_fs.c:1119      LDI R1,0
.org 0x4793
    LDI R1,0x00 ; ahn8_fs.c:1120      LDI R1,0
.org 0x4796
    STXI [RP3+10],R0 ; ahn8_fs.c:1121      STXI [RP3+10],R0
.org 0x4799
    LDXI R0,[RP3+10] ; ahn8_fs.c:1122      LDXI R0,[RP3+10]
.org 0x479C
    LDI R1,0x00 ; ahn8_fs.c:1123      LDI R1,0
.org 0x479F
    LDI16 RP1,0x0020 ; ahn8_fs.c:1124      LDI16 RP1,0x0020
.org 0x47A3
    CMP16 RP0,RP1 ; ahn8_fs.c:1125      CMP16 RP0,RP1
.org 0x47A5
    BNE +2 ; ahn8_fs.c:1126      BNE L_146
.org 0x47A7
    JR +118 ; ahn8_fs.c:1128      JR L_144
.org 0x47A9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1130      LDXI16 RP0,[RP3+0]
.org 0x47AC
    PUSH16 RP0 ; ahn8_fs.c:1131      PUSH16 RP0
.org 0x47AE
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1132      LDXI16 RP0,[RP3+6]
.org 0x47B1
    MOV16 RP2,RP0 ; ahn8_fs.c:1133      MOV16 RP2,RP0
.org 0x47B3
    INC16 RP0 ; ahn8_fs.c:1134      INC16 RP0
.org 0x47B5
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1135      STXI16 [RP3+6],RP0
.org 0x47B8
    MOV16 RP0,RP2 ; ahn8_fs.c:1136      MOV16 RP0,RP2
.org 0x47BA
    MOV16 RP1,RP0 ; ahn8_fs.c:1137      MOV16 RP1,RP0
.org 0x47BC
    POP16 RP0 ; ahn8_fs.c:1138      POP16 RP0
.org 0x47BE
    ADD16 RP0,RP1 ; ahn8_fs.c:1139      ADD16 RP0,RP1
.org 0x47C0
    PUSH16 RP0 ; ahn8_fs.c:1140      PUSH16 RP0
.org 0x47C2
    LDXI R0,[RP3+10] ; ahn8_fs.c:1141      LDXI R0,[RP3+10]
.org 0x47C5
    LDI R1,0x00 ; ahn8_fs.c:1142      LDI R1,0
.org 0x47C8
    LDI16 RP1,0x0020 ; ahn8_fs.c:1143      LDI16 RP1,0x0020
.org 0x47CC
    CMP16 RP0,RP1 ; ahn8_fs.c:1144      CMP16 RP0,RP1
.org 0x47CE
    BLT +34 ; ahn8_fs.c:1145      BLT L_150
.org 0x47D0
    LDXI R0,[RP3+10] ; ahn8_fs.c:1147      LDXI R0,[RP3+10]
.org 0x47D3
    LDI R1,0x00 ; ahn8_fs.c:1148      LDI R1,0
.org 0x47D6
    LDI16 RP1,0x007E ; ahn8_fs.c:1149      LDI16 RP1,0x007E
.org 0x47DA
    CMP16 RP0,RP1 ; ahn8_fs.c:1150      CMP16 RP0,RP1
.org 0x47DC
    LDI16 RP0,0x0001 ; ahn8_fs.c:1151      LDI16 RP0,1
.org 0x47E0
    BLE +4 ; ahn8_fs.c:1152      BLE +4
.org 0x47E2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1153      LDI16 RP0,0
.org 0x47E6
    OR R0,R1 ; ahn8_fs.c:1154      OR R0,R1
.org 0x47E8
    LDI16 RP0,0x0000 ; ahn8_fs.c:1155      LDI16 RP0,0
.org 0x47EC
    BEQ +2 ; ahn8_fs.c:1156      BEQ +2
.org 0x47EE
    INC16 RP0 ; ahn8_fs.c:1157      INC16 RP0
.org 0x47F0
    JR +4 ; ahn8_fs.c:1158      JR L_151
.org 0x47F2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1160      LDI16 RP0,0
.org 0x47F6
    OR R0,R1 ; ahn8_fs.c:1162      OR R0,R1
.org 0x47F8
    BEQ +8 ; ahn8_fs.c:1163      BEQ L_148
.org 0x47FA
    LDXI R0,[RP3+10] ; ahn8_fs.c:1165      LDXI R0,[RP3+10]
.org 0x47FD
    LDI R1,0x00 ; ahn8_fs.c:1166      LDI R1,0
.org 0x4800
    JR +4 ; ahn8_fs.c:1167      JR L_149
.org 0x4802
    LDI16 RP0,0x003F ; ahn8_fs.c:1169      LDI16 RP0,0x003F
.org 0x4806
    LDI R1,0x00 ; ahn8_fs.c:1171      LDI R1,0
.org 0x4809
    LDI R1,0x00 ; ahn8_fs.c:1172      LDI R1,0
.org 0x480C
    POP16 RP1 ; ahn8_fs.c:1173      POP16 RP1
.org 0x480E
    STX [RP1],R0 ; ahn8_fs.c:1174      STX [RP1],R0
.org 0x4810
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1177      LDXI16 RP0,[RP3+8]
.org 0x4813
    MOV16 RP2,RP0 ; ahn8_fs.c:1178      MOV16 RP2,RP0
.org 0x4815
    INC16 RP0 ; ahn8_fs.c:1179      INC16 RP0
.org 0x4817
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1180      STXI16 [RP3+8],RP0
.org 0x481A
    MOV16 RP0,RP2 ; ahn8_fs.c:1181      MOV16 RP0,RP2
.org 0x481C
    JMP 0x476C ; ahn8_fs.c:1182      JMP L_142
.org 0x481F
    LDI16 RP0,0x8376 ; ahn8_fs.c:1186      LDI16 RP0,g_sector_0
.org 0x4823
    PUSH16 RP0 ; ahn8_fs.c:1187      PUSH16 RP0
.org 0x4825
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1188      LDXI16 RP0,[RP3+4]
.org 0x4828
    LDI16 RP1,0x0008 ; ahn8_fs.c:1189      LDI16 RP1,0x0008
.org 0x482C
    ADD16 RP0,RP1 ; ahn8_fs.c:1190      ADD16 RP0,RP1
.org 0x482E
    MOV16 RP1,RP0 ; ahn8_fs.c:1191      MOV16 RP1,RP0
.org 0x4830
    POP16 RP0 ; ahn8_fs.c:1192      POP16 RP0
.org 0x4832
    ADD16 RP0,RP1 ; ahn8_fs.c:1193      ADD16 RP0,RP1
.org 0x4834
    LDX R0,[RP0] ; ahn8_fs.c:1194      LDX R0,[RP0]
.org 0x4836
    LDI R1,0x00 ; ahn8_fs.c:1195      LDI R1,0
.org 0x4839
    LDI16 RP1,0x0020 ; ahn8_fs.c:1196      LDI16 RP1,0x0020
.org 0x483D
    CMP16 RP0,RP1 ; ahn8_fs.c:1197      CMP16 RP0,RP1
.org 0x483F
    BNE +3 ; ahn8_fs.c:1198      BNE +3
.org 0x4841
    JMP 0x4922 ; ahn8_fs.c:1199      JMP L_152
.org 0x4844
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1201      LDXI16 RP0,[RP3+0]
.org 0x4847
    PUSH16 RP0 ; ahn8_fs.c:1202      PUSH16 RP0
.org 0x4849
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1203      LDXI16 RP0,[RP3+6]
.org 0x484C
    MOV16 RP2,RP0 ; ahn8_fs.c:1204      MOV16 RP2,RP0
.org 0x484E
    INC16 RP0 ; ahn8_fs.c:1205      INC16 RP0
.org 0x4850
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1206      STXI16 [RP3+6],RP0
.org 0x4853
    MOV16 RP0,RP2 ; ahn8_fs.c:1207      MOV16 RP0,RP2
.org 0x4855
    MOV16 RP1,RP0 ; ahn8_fs.c:1208      MOV16 RP1,RP0
.org 0x4857
    POP16 RP0 ; ahn8_fs.c:1209      POP16 RP0
.org 0x4859
    ADD16 RP0,RP1 ; ahn8_fs.c:1210      ADD16 RP0,RP1
.org 0x485B
    PUSH16 RP0 ; ahn8_fs.c:1211      PUSH16 RP0
.org 0x485D
    LDI16 RP0,0x002E ; ahn8_fs.c:1212      LDI16 RP0,0x002E
.org 0x4861
    LDI R1,0x00 ; ahn8_fs.c:1213      LDI R1,0
.org 0x4864
    POP16 RP1 ; ahn8_fs.c:1214      POP16 RP1
.org 0x4866
    STX [RP1],R0 ; ahn8_fs.c:1215      STX [RP1],R0
.org 0x4868
    LDI16 RP0,0x0008 ; ahn8_fs.c:1217      LDI16 RP0,0x0008
.org 0x486C
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1218      STXI16 [RP3+8],RP0
.org 0x486F
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1220      LDXI16 RP0,[RP3+8]
.org 0x4872
    LDI16 RP1,0x000B ; ahn8_fs.c:1221      LDI16 RP1,0x000B
.org 0x4876
    CMP16 RP0,RP1 ; ahn8_fs.c:1222      CMP16 RP0,RP1
.org 0x4878
    BLO +3 ; ahn8_fs.c:1223      BLO +3
.org 0x487A
    JMP 0x4922 ; ahn8_fs.c:1224      JMP L_158
.org 0x487D
    LDI16 RP0,0x8376 ; ahn8_fs.c:1225      LDI16 RP0,g_sector_0
.org 0x4881
    PUSH16 RP0 ; ahn8_fs.c:1226      PUSH16 RP0
.org 0x4883
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1227      LDXI16 RP0,[RP3+4]
.org 0x4886
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1228      LDXI16 RP1,[RP3+8]
.org 0x4889
    ADD16 RP0,RP1 ; ahn8_fs.c:1229      ADD16 RP0,RP1
.org 0x488B
    MOV16 RP1,RP0 ; ahn8_fs.c:1230      MOV16 RP1,RP0
.org 0x488D
    POP16 RP0 ; ahn8_fs.c:1231      POP16 RP0
.org 0x488F
    ADD16 RP0,RP1 ; ahn8_fs.c:1232      ADD16 RP0,RP1
.org 0x4891
    LDX R0,[RP0] ; ahn8_fs.c:1233      LDX R0,[RP0]
.org 0x4893
    LDI R1,0x00 ; ahn8_fs.c:1234      LDI R1,0
.org 0x4896
    LDI R1,0x00 ; ahn8_fs.c:1235      LDI R1,0
.org 0x4899
    STXI [RP3+10],R0 ; ahn8_fs.c:1236      STXI [RP3+10],R0
.org 0x489C
    LDXI R0,[RP3+10] ; ahn8_fs.c:1237      LDXI R0,[RP3+10]
.org 0x489F
    LDI R1,0x00 ; ahn8_fs.c:1238      LDI R1,0
.org 0x48A2
    LDI16 RP1,0x0020 ; ahn8_fs.c:1239      LDI16 RP1,0x0020
.org 0x48A6
    CMP16 RP0,RP1 ; ahn8_fs.c:1240      CMP16 RP0,RP1
.org 0x48A8
    BNE +2 ; ahn8_fs.c:1241      BNE L_160
.org 0x48AA
    JR +118 ; ahn8_fs.c:1243      JR L_158
.org 0x48AC
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1245      LDXI16 RP0,[RP3+0]
.org 0x48AF
    PUSH16 RP0 ; ahn8_fs.c:1246      PUSH16 RP0
.org 0x48B1
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1247      LDXI16 RP0,[RP3+6]
.org 0x48B4
    MOV16 RP2,RP0 ; ahn8_fs.c:1248      MOV16 RP2,RP0
.org 0x48B6
    INC16 RP0 ; ahn8_fs.c:1249      INC16 RP0
.org 0x48B8
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1250      STXI16 [RP3+6],RP0
.org 0x48BB
    MOV16 RP0,RP2 ; ahn8_fs.c:1251      MOV16 RP0,RP2
.org 0x48BD
    MOV16 RP1,RP0 ; ahn8_fs.c:1252      MOV16 RP1,RP0
.org 0x48BF
    POP16 RP0 ; ahn8_fs.c:1253      POP16 RP0
.org 0x48C1
    ADD16 RP0,RP1 ; ahn8_fs.c:1254      ADD16 RP0,RP1
.org 0x48C3
    PUSH16 RP0 ; ahn8_fs.c:1255      PUSH16 RP0
.org 0x48C5
    LDXI R0,[RP3+10] ; ahn8_fs.c:1256      LDXI R0,[RP3+10]
.org 0x48C8
    LDI R1,0x00 ; ahn8_fs.c:1257      LDI R1,0
.org 0x48CB
    LDI16 RP1,0x0020 ; ahn8_fs.c:1258      LDI16 RP1,0x0020
.org 0x48CF
    CMP16 RP0,RP1 ; ahn8_fs.c:1259      CMP16 RP0,RP1
.org 0x48D1
    BLT +34 ; ahn8_fs.c:1260      BLT L_164
.org 0x48D3
    LDXI R0,[RP3+10] ; ahn8_fs.c:1262      LDXI R0,[RP3+10]
.org 0x48D6
    LDI R1,0x00 ; ahn8_fs.c:1263      LDI R1,0
.org 0x48D9
    LDI16 RP1,0x007E ; ahn8_fs.c:1264      LDI16 RP1,0x007E
.org 0x48DD
    CMP16 RP0,RP1 ; ahn8_fs.c:1265      CMP16 RP0,RP1
.org 0x48DF
    LDI16 RP0,0x0001 ; ahn8_fs.c:1266      LDI16 RP0,1
.org 0x48E3
    BLE +4 ; ahn8_fs.c:1267      BLE +4
.org 0x48E5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1268      LDI16 RP0,0
.org 0x48E9
    OR R0,R1 ; ahn8_fs.c:1269      OR R0,R1
.org 0x48EB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1270      LDI16 RP0,0
.org 0x48EF
    BEQ +2 ; ahn8_fs.c:1271      BEQ +2
.org 0x48F1
    INC16 RP0 ; ahn8_fs.c:1272      INC16 RP0
.org 0x48F3
    JR +4 ; ahn8_fs.c:1273      JR L_165
.org 0x48F5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1275      LDI16 RP0,0
.org 0x48F9
    OR R0,R1 ; ahn8_fs.c:1277      OR R0,R1
.org 0x48FB
    BEQ +8 ; ahn8_fs.c:1278      BEQ L_162
.org 0x48FD
    LDXI R0,[RP3+10] ; ahn8_fs.c:1280      LDXI R0,[RP3+10]
.org 0x4900
    LDI R1,0x00 ; ahn8_fs.c:1281      LDI R1,0
.org 0x4903
    JR +4 ; ahn8_fs.c:1282      JR L_163
.org 0x4905
    LDI16 RP0,0x003F ; ahn8_fs.c:1284      LDI16 RP0,0x003F
.org 0x4909
    LDI R1,0x00 ; ahn8_fs.c:1286      LDI R1,0
.org 0x490C
    LDI R1,0x00 ; ahn8_fs.c:1287      LDI R1,0
.org 0x490F
    POP16 RP1 ; ahn8_fs.c:1288      POP16 RP1
.org 0x4911
    STX [RP1],R0 ; ahn8_fs.c:1289      STX [RP1],R0
.org 0x4913
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1292      LDXI16 RP0,[RP3+8]
.org 0x4916
    MOV16 RP2,RP0 ; ahn8_fs.c:1293      MOV16 RP2,RP0
.org 0x4918
    INC16 RP0 ; ahn8_fs.c:1294      INC16 RP0
.org 0x491A
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1295      STXI16 [RP3+8],RP0
.org 0x491D
    MOV16 RP0,RP2 ; ahn8_fs.c:1296      MOV16 RP0,RP2
.org 0x491F
    JMP 0x486F ; ahn8_fs.c:1297      JMP L_156
.org 0x4922
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1303      LDXI16 RP0,[RP3+0]
.org 0x4925
    LDXI16 RP1,[RP3+6] ; ahn8_fs.c:1304      LDXI16 RP1,[RP3+6]
.org 0x4928
    ADD16 RP0,RP1 ; ahn8_fs.c:1305      ADD16 RP0,RP1
.org 0x492A
    PUSH16 RP0 ; ahn8_fs.c:1306      PUSH16 RP0
.org 0x492C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1307      LDI16 RP0,0x0000
.org 0x4930
    LDI R1,0x00 ; ahn8_fs.c:1308      LDI R1,0
.org 0x4933
    POP16 RP1 ; ahn8_fs.c:1309      POP16 RP1
.org 0x4935
    STX [RP1],R0 ; ahn8_fs.c:1310      STX [RP1],R0
.org 0x4937
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1311      LDXI16 RP0,[RP3+0]
.org 0x493A
    LDI16 RP1,0x000D ; ahn8_fs.c:1312      LDI16 RP1,13
.org 0x493E
    ADD16 RP0,RP1 ; ahn8_fs.c:1313      ADD16 RP0,RP1
.org 0x4940
    PUSH16 RP0 ; ahn8_fs.c:1314      PUSH16 RP0
.org 0x4942
    LDXI R0,[RP3+11] ; ahn8_fs.c:1315      LDXI R0,[RP3+11]
.org 0x4945
    LDI R1,0x00 ; ahn8_fs.c:1316      LDI R1,0
.org 0x4948
    LDI R1,0x00 ; ahn8_fs.c:1317      LDI R1,0
.org 0x494B
    POP16 RP1 ; ahn8_fs.c:1318      POP16 RP1
.org 0x494D
    STX [RP1],R0 ; ahn8_fs.c:1319      STX [RP1],R0
.org 0x494F
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1321      LDXI16 RP0,[RP3+0]
.org 0x4952
    LDI16 RP1,0x000E ; ahn8_fs.c:1322      LDI16 RP1,14
.org 0x4956
    ADD16 RP0,RP1 ; ahn8_fs.c:1323      ADD16 RP0,RP1
.org 0x4958
    PUSH16 RP0 ; ahn8_fs.c:1324      PUSH16 RP0
.org 0x495A
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1325      LDXI16 RP0,[RP3+4]
.org 0x495D
    LDI16 RP1,0x001A ; ahn8_fs.c:1326      LDI16 RP1,0x001A
.org 0x4961
    ADD16 RP0,RP1 ; ahn8_fs.c:1327      ADD16 RP0,RP1
.org 0x4963
    PUSH16 RP0 ; ahn8_fs.c:1328      PUSH16 RP0
.org 0x4965
    CALL 0x4D6C ; ahn8_fs.c:1329      CALL fn_word_at_56
.org 0x4968
    ADJSP +2 ; ahn8_fs.c:1330      ADJSP +2
.org 0x496A
    POP16 RP1 ; ahn8_fs.c:1331      POP16 RP1
.org 0x496C
    STX16 [RP1],RP0 ; ahn8_fs.c:1332      STX16 [RP1],RP0
.org 0x496E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1333      LDXI16 RP0,[RP3+0]
.org 0x4971
    LDI16 RP1,0x0010 ; ahn8_fs.c:1334      LDI16 RP1,16
.org 0x4975
    ADD16 RP0,RP1 ; ahn8_fs.c:1335      ADD16 RP0,RP1
.org 0x4977
    PUSH16 RP0 ; ahn8_fs.c:1336      PUSH16 RP0
.org 0x4979
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1337      LDXI16 RP0,[RP3+4]
.org 0x497C
    LDI16 RP1,0x0014 ; ahn8_fs.c:1338      LDI16 RP1,0x0014
.org 0x4980
    ADD16 RP0,RP1 ; ahn8_fs.c:1339      ADD16 RP0,RP1
.org 0x4982
    PUSH16 RP0 ; ahn8_fs.c:1340      PUSH16 RP0
.org 0x4984
    CALL 0x4D6C ; ahn8_fs.c:1341      CALL fn_word_at_56
.org 0x4987
    ADJSP +2 ; ahn8_fs.c:1342      ADJSP +2
.org 0x4989
    ANDI R1,0x0F ; ahn8_fs.c:1343      ANDI R1,15
.org 0x498C
    POP16 RP1 ; ahn8_fs.c:1344      POP16 RP1
.org 0x498E
    STX16 [RP1],RP0 ; ahn8_fs.c:1345      STX16 [RP1],RP0
.org 0x4990
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1347      LDXI16 RP0,[RP3+0]
.org 0x4993
    LDI16 RP1,0x0012 ; ahn8_fs.c:1348      LDI16 RP1,18
.org 0x4997
    ADD16 RP0,RP1 ; ahn8_fs.c:1349      ADD16 RP0,RP1
.org 0x4999
    PUSH16 RP0 ; ahn8_fs.c:1350      PUSH16 RP0
.org 0x499B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1351      LDXI16 RP0,[RP3+4]
.org 0x499E
    LDI16 RP1,0x001C ; ahn8_fs.c:1352      LDI16 RP1,0x001C
.org 0x49A2
    ADD16 RP0,RP1 ; ahn8_fs.c:1353      ADD16 RP0,RP1
.org 0x49A4
    PUSH16 RP0 ; ahn8_fs.c:1354      PUSH16 RP0
.org 0x49A6
    CALL 0x4D6C ; ahn8_fs.c:1355      CALL fn_word_at_56
.org 0x49A9
    ADJSP +2 ; ahn8_fs.c:1356      ADJSP +2
.org 0x49AB
    POP16 RP1 ; ahn8_fs.c:1357      POP16 RP1
.org 0x49AD
    STX16 [RP1],RP0 ; ahn8_fs.c:1358      STX16 [RP1],RP0
.org 0x49AF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1359      LDXI16 RP0,[RP3+0]
.org 0x49B2
    LDI16 RP1,0x0014 ; ahn8_fs.c:1360      LDI16 RP1,20
.org 0x49B6
    ADD16 RP0,RP1 ; ahn8_fs.c:1361      ADD16 RP0,RP1
.org 0x49B8
    PUSH16 RP0 ; ahn8_fs.c:1362      PUSH16 RP0
.org 0x49BA
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1363      LDXI16 RP0,[RP3+4]
.org 0x49BD
    LDI16 RP1,0x001E ; ahn8_fs.c:1364      LDI16 RP1,0x001E
.org 0x49C1
    ADD16 RP0,RP1 ; ahn8_fs.c:1365      ADD16 RP0,RP1
.org 0x49C3
    PUSH16 RP0 ; ahn8_fs.c:1366      PUSH16 RP0
.org 0x49C5
    CALL 0x4D6C ; ahn8_fs.c:1367      CALL fn_word_at_56
.org 0x49C8
    ADJSP +2 ; ahn8_fs.c:1368      ADJSP +2
.org 0x49CA
    POP16 RP1 ; ahn8_fs.c:1369      POP16 RP1
.org 0x49CC
    STX16 [RP1],RP0 ; ahn8_fs.c:1370      STX16 [RP1],RP0
.org 0x49CE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1372      LDI16 RP0,0x0000
.org 0x49D2
    JR +7 ; ahn8_fs.c:1373      JR L_111
.org 0x49D4
    JMP 0x465C ; ahn8_fs.c:1377      JMP L_123
.org 0x49D7
    LDI16 RP0,0x0000 ; ahn8_fs.c:1381      LDI16 RP0,0
.org 0x49DB
    LDI16 RP1,0x000C ; ahn8_fs.c:1383      LDI16 RP1,12
.org 0x49DF
    ADD16 RP3,RP1 ; ahn8_fs.c:1384      ADD16 RP3,RP1
.org 0x49E1
    RET ; ahn8_fs.c:1385      RET
.org 0x49E2
    LDI16 RP1,0x000C ; ahn8_fs.c:1389      LDI16 RP1,12
.org 0x49E6
    SUB16 RP3,RP1 ; ahn8_fs.c:1390      SUB16 RP3,RP1
.org 0x49E8
    LDI16 RP1,0xA000 ; ahn8_fs.c:1391      LDI16 RP1,0xA000
.org 0x49EC
    CMP16 RP3,RP1 ; ahn8_fs.c:1392      CMP16 RP3,RP1
.org 0x49EE
    BHS +3 ; ahn8_fs.c:1393      BHS +3
.org 0x49F0
    JMP 0x58A7 ; ahn8_fs.c:1394      JMP __frame_fault
.org 0x49F3
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1395      LDS16 RP0,[SP+2]
.org 0x49F6
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1396      STXI16 [RP3+0],RP0
.org 0x49F9
    LD R0,[0x85A8] ; ahn8_fs.c:1399      LD R0,[g_mounted_562]
.org 0x49FD
    LDI R1,0x00 ; ahn8_fs.c:1400      LDI R1,0
.org 0x4A00
    OR R0,R1 ; ahn8_fs.c:1401      OR R0,R1
.org 0x4A02
    LDI16 RP0,0x0000 ; ahn8_fs.c:1402      LDI16 RP0,0
.org 0x4A06
    BNE +2 ; ahn8_fs.c:1403      BNE +2
.org 0x4A08
    INC16 RP0 ; ahn8_fs.c:1404      INC16 RP0
.org 0x4A0A
    OR R0,R1 ; ahn8_fs.c:1405      OR R0,R1
.org 0x4A0C
    BEQ +7 ; ahn8_fs.c:1406      BEQ L_169
.org 0x4A0E
    LDI16 RP0,0x0103 ; ahn8_fs.c:1408      LDI16 RP0,0x0103
.org 0x4A12
    JMP 0x4AD0 ; ahn8_fs.c:1409      JMP L_166
.org 0x4A15
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1412      LDXI16 RP0,[RP3+0]
.org 0x4A18
    LDI16 RP1,0x000D ; ahn8_fs.c:1413      LDI16 RP1,13
.org 0x4A1C
    ADD16 RP0,RP1 ; ahn8_fs.c:1414      ADD16 RP0,RP1
.org 0x4A1E
    LDX R0,[RP0] ; ahn8_fs.c:1415      LDX R0,[RP0]
.org 0x4A20
    LDI R1,0x00 ; ahn8_fs.c:1416      LDI R1,0
.org 0x4A23
    ANDI R0,0x18 ; ahn8_fs.c:1417      ANDI R0,24
.org 0x4A26
    LDI R1,0x00 ; ahn8_fs.c:1418      LDI R1,0
.org 0x4A29
    OR R0,R1 ; ahn8_fs.c:1419      OR R0,R1
.org 0x4A2B
    BEQ +7 ; ahn8_fs.c:1420      BEQ L_171
.org 0x4A2D
    LDI16 RP0,0x0101 ; ahn8_fs.c:1422      LDI16 RP0,0x0101
.org 0x4A31
    JMP 0x4AD0 ; ahn8_fs.c:1423      JMP L_166
.org 0x4A34
    LDI16 RP0,0x859A ; ahn8_fs.c:1426      LDI16 RP0,g_remaining_548
.org 0x4A38
    PUSH16 RP0 ; ahn8_fs.c:1427      PUSH16 RP0
.org 0x4A3A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1428      LDXI16 RP0,[RP3+0]
.org 0x4A3D
    LDI16 RP1,0x0012 ; ahn8_fs.c:1429      LDI16 RP1,18
.org 0x4A41
    ADD16 RP0,RP1 ; ahn8_fs.c:1430      ADD16 RP0,RP1
.org 0x4A43
    LDX16 RP0,[RP0] ; ahn8_fs.c:1431      LDX16 RP0,[RP0]
.org 0x4A45
    PUSH16 RP0 ; ahn8_fs.c:1432      PUSH16 RP0
.org 0x4A47
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1433      LDXI16 RP0,[RP3+0]
.org 0x4A4A
    LDI16 RP1,0x0014 ; ahn8_fs.c:1434      LDI16 RP1,20
.org 0x4A4E
    ADD16 RP0,RP1 ; ahn8_fs.c:1435      ADD16 RP0,RP1
.org 0x4A50
    LDX16 RP0,[RP0] ; ahn8_fs.c:1436      LDX16 RP0,[RP0]
.org 0x4A52
    PUSH16 RP0 ; ahn8_fs.c:1437      PUSH16 RP0
.org 0x4A54
    CALL 0x4E1B ; ahn8_fs.c:1438      CALL fn_set32_58
.org 0x4A57
    ADJSP +6 ; ahn8_fs.c:1439      ADJSP +6
.org 0x4A59
    LDI16 RP0,0x859A ; ahn8_fs.c:1441      LDI16 RP0,g_remaining_548
.org 0x4A5D
    LDX16 RP0,[RP0] ; ahn8_fs.c:1442      LDX16 RP0,[RP0]
.org 0x4A5F
    OR R0,R1 ; ahn8_fs.c:1443      OR R0,R1
.org 0x4A61
    LDI16 RP0,0x0000 ; ahn8_fs.c:1444      LDI16 RP0,0
.org 0x4A65
    BNE +2 ; ahn8_fs.c:1445      BNE +2
.org 0x4A67
    INC16 RP0 ; ahn8_fs.c:1446      INC16 RP0
.org 0x4A69
    OR R0,R1 ; ahn8_fs.c:1447      OR R0,R1
.org 0x4A6B
    BEQ +34 ; ahn8_fs.c:1448      BEQ L_175
.org 0x4A6D
    LDI16 RP0,0x859A ; ahn8_fs.c:1450      LDI16 RP0,g_remaining_548
.org 0x4A71
    LDI16 RP1,0x0002 ; ahn8_fs.c:1451      LDI16 RP1,2
.org 0x4A75
    ADD16 RP0,RP1 ; ahn8_fs.c:1452      ADD16 RP0,RP1
.org 0x4A77
    LDX16 RP0,[RP0] ; ahn8_fs.c:1453      LDX16 RP0,[RP0]
.org 0x4A79
    OR R0,R1 ; ahn8_fs.c:1454      OR R0,R1
.org 0x4A7B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1455      LDI16 RP0,0
.org 0x4A7F
    BNE +2 ; ahn8_fs.c:1456      BNE +2
.org 0x4A81
    INC16 RP0 ; ahn8_fs.c:1457      INC16 RP0
.org 0x4A83
    OR R0,R1 ; ahn8_fs.c:1458      OR R0,R1
.org 0x4A85
    LDI16 RP0,0x0000 ; ahn8_fs.c:1459      LDI16 RP0,0
.org 0x4A89
    BEQ +2 ; ahn8_fs.c:1460      BEQ +2
.org 0x4A8B
    INC16 RP0 ; ahn8_fs.c:1461      INC16 RP0
.org 0x4A8D
    JR +4 ; ahn8_fs.c:1462      JR L_176
.org 0x4A8F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1464      LDI16 RP0,0
.org 0x4A93
    OR R0,R1 ; ahn8_fs.c:1466      OR R0,R1
.org 0x4A95
    BEQ +14 ; ahn8_fs.c:1467      BEQ L_173
.org 0x4A97
    LDI16 RP0,0x0002 ; ahn8_fs.c:1469      LDI16 RP0,0x0002
.org 0x4A9B
    ST16 [0x85A0],RP0 ; ahn8_fs.c:1470      ST16 [g_mode_554+0],RP0
.org 0x4A9F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1471      LDI16 RP0,0x0000
.org 0x4AA3
    JR +43 ; ahn8_fs.c:1472      JR L_166
.org 0x4AA5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1476      LDXI16 RP0,[RP3+0]
.org 0x4AA8
    LDI16 RP1,0x000E ; ahn8_fs.c:1477      LDI16 RP1,14
.org 0x4AAC
    ADD16 RP0,RP1 ; ahn8_fs.c:1478      ADD16 RP0,RP1
.org 0x4AAE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1479      LDX16 RP0,[RP0]
.org 0x4AB0
    PUSH16 RP0 ; ahn8_fs.c:1480      PUSH16 RP0
.org 0x4AB2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1481      LDXI16 RP0,[RP3+0]
.org 0x4AB5
    LDI16 RP1,0x0010 ; ahn8_fs.c:1482      LDI16 RP1,16
.org 0x4AB9
    ADD16 RP0,RP1 ; ahn8_fs.c:1483      ADD16 RP0,RP1
.org 0x4ABB
    LDX16 RP0,[RP0] ; ahn8_fs.c:1484      LDX16 RP0,[RP0]
.org 0x4ABD
    PUSH16 RP0 ; ahn8_fs.c:1485      PUSH16 RP0
.org 0x4ABF
    LDI16 RP0,0x0002 ; ahn8_fs.c:1486      LDI16 RP0,0x0002
.org 0x4AC3
    PUSH16 RP0 ; ahn8_fs.c:1487      PUSH16 RP0
.org 0x4AC5
    CALL 0x57FD ; ahn8_fs.c:1488      CALL fn_make_cursor_72
.org 0x4AC8
    ADJSP +6 ; ahn8_fs.c:1489      ADJSP +6
.org 0x4ACA
    JR +4 ; ahn8_fs.c:1490      JR L_166
.org 0x4ACC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1492      LDI16 RP0,0
.org 0x4AD0
    LDI16 RP1,0x000C ; ahn8_fs.c:1494      LDI16 RP1,12
.org 0x4AD4
    ADD16 RP3,RP1 ; ahn8_fs.c:1495      ADD16 RP3,RP1
.org 0x4AD6
    RET ; ahn8_fs.c:1496      RET
.org 0x4AD7
    LDI16 RP1,0x000E ; ahn8_fs.c:1500      LDI16 RP1,14
.org 0x4ADB
    SUB16 RP3,RP1 ; ahn8_fs.c:1501      SUB16 RP3,RP1
.org 0x4ADD
    LDI16 RP1,0xA000 ; ahn8_fs.c:1502      LDI16 RP1,0xA000
.org 0x4AE1
    CMP16 RP3,RP1 ; ahn8_fs.c:1503      CMP16 RP3,RP1
.org 0x4AE3
    BHS +3 ; ahn8_fs.c:1504      BHS +3
.org 0x4AE5
    JMP 0x58A7 ; ahn8_fs.c:1505      JMP __frame_fault
.org 0x4AE8
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1506      LDS16 RP0,[SP+6]
.org 0x4AEB
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1507      STXI16 [RP3+0],RP0
.org 0x4AEE
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1508      LDS16 RP0,[SP+4]
.org 0x4AF1
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1509      STXI16 [RP3+2],RP0
.org 0x4AF4
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1510      LDS16 RP0,[SP+2]
.org 0x4AF7
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1511      STXI16 [RP3+4],RP0
.org 0x4AFA
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1517      LDXI16 RP0,[RP3+4]
.org 0x4AFD
    PUSH16 RP0 ; ahn8_fs.c:1518      PUSH16 RP0
.org 0x4AFF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1519      LDI16 RP0,0x0000
.org 0x4B03
    POP16 RP1 ; ahn8_fs.c:1520      POP16 RP1
.org 0x4B05
    STX16 [RP1],RP0 ; ahn8_fs.c:1521      STX16 [RP1],RP0
.org 0x4B07
    LD16 RP0,[0x85A0] ; ahn8_fs.c:1523      LD16 RP0,[g_mode_554]
.org 0x4B0B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1524      LDI16 RP1,0x0002
.org 0x4B0F
    CMP16 RP0,RP1 ; ahn8_fs.c:1525      CMP16 RP0,RP1
.org 0x4B11
    BEQ +7 ; ahn8_fs.c:1526      BEQ L_184
.org 0x4B13
    LDI16 RP0,0x0103 ; ahn8_fs.c:1528      LDI16 RP0,0x0103
.org 0x4B17
    JMP 0x4D36 ; ahn8_fs.c:1529      JMP L_178
.org 0x4B1A
    LDI16 RP0,0x859A ; ahn8_fs.c:1532      LDI16 RP0,g_remaining_548
.org 0x4B1E
    LDX16 RP0,[RP0] ; ahn8_fs.c:1533      LDX16 RP0,[RP0]
.org 0x4B20
    OR R0,R1 ; ahn8_fs.c:1534      OR R0,R1
.org 0x4B22
    LDI16 RP0,0x0000 ; ahn8_fs.c:1535      LDI16 RP0,0
.org 0x4B26
    BNE +2 ; ahn8_fs.c:1536      BNE +2
.org 0x4B28
    INC16 RP0 ; ahn8_fs.c:1537      INC16 RP0
.org 0x4B2A
    OR R0,R1 ; ahn8_fs.c:1538      OR R0,R1
.org 0x4B2C
    BEQ +34 ; ahn8_fs.c:1539      BEQ L_188
.org 0x4B2E
    LDI16 RP0,0x859A ; ahn8_fs.c:1541      LDI16 RP0,g_remaining_548
.org 0x4B32
    LDI16 RP1,0x0002 ; ahn8_fs.c:1542      LDI16 RP1,2
.org 0x4B36
    ADD16 RP0,RP1 ; ahn8_fs.c:1543      ADD16 RP0,RP1
.org 0x4B38
    LDX16 RP0,[RP0] ; ahn8_fs.c:1544      LDX16 RP0,[RP0]
.org 0x4B3A
    OR R0,R1 ; ahn8_fs.c:1545      OR R0,R1
.org 0x4B3C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1546      LDI16 RP0,0
.org 0x4B40
    BNE +2 ; ahn8_fs.c:1547      BNE +2
.org 0x4B42
    INC16 RP0 ; ahn8_fs.c:1548      INC16 RP0
.org 0x4B44
    OR R0,R1 ; ahn8_fs.c:1549      OR R0,R1
.org 0x4B46
    LDI16 RP0,0x0000 ; ahn8_fs.c:1550      LDI16 RP0,0
.org 0x4B4A
    BEQ +2 ; ahn8_fs.c:1551      BEQ +2
.org 0x4B4C
    INC16 RP0 ; ahn8_fs.c:1552      INC16 RP0
.org 0x4B4E
    JR +4 ; ahn8_fs.c:1553      JR L_189
.org 0x4B50
    LDI16 RP0,0x0000 ; ahn8_fs.c:1555      LDI16 RP0,0
.org 0x4B54
    OR R0,R1 ; ahn8_fs.c:1557      OR R0,R1
.org 0x4B56
    BEQ +7 ; ahn8_fs.c:1558      BEQ L_186
.org 0x4B58
    LDI16 RP0,0x0100 ; ahn8_fs.c:1560      LDI16 RP0,0x0100
.org 0x4B5C
    JMP 0x4D36 ; ahn8_fs.c:1561      JMP L_178
.org 0x4B5F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1565      LDXI16 RP0,[RP3+2]
.org 0x4B62
    OR R0,R1 ; ahn8_fs.c:1566      OR R0,R1
.org 0x4B64
    BEQ +50 ; ahn8_fs.c:1567      BEQ L_194
.org 0x4B66
    LDI16 RP0,0x859A ; ahn8_fs.c:1569      LDI16 RP0,g_remaining_548
.org 0x4B6A
    LDX16 RP0,[RP0] ; ahn8_fs.c:1570      LDX16 RP0,[RP0]
.org 0x4B6C
    OR R0,R1 ; ahn8_fs.c:1571      OR R0,R1
.org 0x4B6E
    BNE +24 ; ahn8_fs.c:1572      BNE L_196
.org 0x4B70
    LDI16 RP0,0x859A ; ahn8_fs.c:1574      LDI16 RP0,g_remaining_548
.org 0x4B74
    LDI16 RP1,0x0002 ; ahn8_fs.c:1575      LDI16 RP1,2
.org 0x4B78
    ADD16 RP0,RP1 ; ahn8_fs.c:1576      ADD16 RP0,RP1
.org 0x4B7A
    LDX16 RP0,[RP0] ; ahn8_fs.c:1577      LDX16 RP0,[RP0]
.org 0x4B7C
    OR R0,R1 ; ahn8_fs.c:1578      OR R0,R1
.org 0x4B7E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1579      LDI16 RP0,0
.org 0x4B82
    BEQ +2 ; ahn8_fs.c:1580      BEQ +2
.org 0x4B84
    INC16 RP0 ; ahn8_fs.c:1581      INC16 RP0
.org 0x4B86
    JR +4 ; ahn8_fs.c:1582      JR L_197
.org 0x4B88
    LDI16 RP0,0x0001 ; ahn8_fs.c:1584      LDI16 RP0,1
.org 0x4B8C
    OR R0,R1 ; ahn8_fs.c:1586      OR R0,R1
.org 0x4B8E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1587      LDI16 RP0,0
.org 0x4B92
    BEQ +2 ; ahn8_fs.c:1588      BEQ +2
.org 0x4B94
    INC16 RP0 ; ahn8_fs.c:1589      INC16 RP0
.org 0x4B96
    JR +4 ; ahn8_fs.c:1590      JR L_195
.org 0x4B98
    LDI16 RP0,0x0000 ; ahn8_fs.c:1592      LDI16 RP0,0
.org 0x4B9C
    OR R0,R1 ; ahn8_fs.c:1594      OR R0,R1
.org 0x4B9E
    BNE +3 ; ahn8_fs.c:1595      BNE +3
.org 0x4BA0
    JMP 0x4CC3 ; ahn8_fs.c:1596      JMP L_193
.org 0x4BA3
    CALL 0x5782 ; ahn8_fs.c:1598      CALL fn_cursor_block_71
.org 0x4BA6
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1599      STXI16 [RP3+6],RP0
.org 0x4BA9
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1600      LDXI16 RP0,[RP3+6]
.org 0x4BAC
    OR R0,R1 ; ahn8_fs.c:1601      OR R0,R1
.org 0x4BAE
    BEQ +31 ; ahn8_fs.c:1602      BEQ L_199
.org 0x4BB0
    LDI16 RP0,0x0000 ; ahn8_fs.c:1604      LDI16 RP0,0x0000
.org 0x4BB4
    ST16 [0x85A0],RP0 ; ahn8_fs.c:1605      ST16 [g_mode_554+0],RP0
.org 0x4BB8
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1606      LDXI16 RP0,[RP3+6]
.org 0x4BBB
    LDI16 RP1,0x0100 ; ahn8_fs.c:1607      LDI16 RP1,0x0100
.org 0x4BBF
    CMP16 RP0,RP1 ; ahn8_fs.c:1608      CMP16 RP0,RP1
.org 0x4BC1
    BNE +6 ; ahn8_fs.c:1609      BNE L_202
.org 0x4BC3
    LDI16 RP0,0x0102 ; ahn8_fs.c:1611      LDI16 RP0,0x0102
.org 0x4BC7
    JR +3 ; ahn8_fs.c:1612      JR L_203
.org 0x4BC9
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1614      LDXI16 RP0,[RP3+6]
.org 0x4BCC
    JMP 0x4D36 ; ahn8_fs.c:1616      JMP L_178
.org 0x4BCF
    LDI16 RP0,0x0200 ; ahn8_fs.c:1620      LDI16 RP0,0x0200
.org 0x4BD3
    LD16 RP1,[0x85A4] ; ahn8_fs.c:1621      LD16 RP1,[g_offset_558]
.org 0x4BD7
    SUB16 RP0,RP1 ; ahn8_fs.c:1622      SUB16 RP0,RP1
.org 0x4BD9
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1623      STXI16 [RP3+8],RP0
.org 0x4BDC
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1624      LDXI16 RP0,[RP3+8]
.org 0x4BDF
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:1625      LDXI16 RP1,[RP3+2]
.org 0x4BE2
    CMP16 RP0,RP1 ; ahn8_fs.c:1626      CMP16 RP0,RP1
.org 0x4BE4
    BLS +6 ; ahn8_fs.c:1627      BLS L_204
.org 0x4BE6
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1629      LDXI16 RP0,[RP3+2]
.org 0x4BE9
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1630      STXI16 [RP3+8],RP0
.org 0x4BEC
    LDI16 RP0,0x859A ; ahn8_fs.c:1633      LDI16 RP0,g_remaining_548
.org 0x4BF0
    LDI16 RP1,0x0002 ; ahn8_fs.c:1634      LDI16 RP1,2
.org 0x4BF4
    ADD16 RP0,RP1 ; ahn8_fs.c:1635      ADD16 RP0,RP1
.org 0x4BF6
    LDX16 RP0,[RP0] ; ahn8_fs.c:1636      LDX16 RP0,[RP0]
.org 0x4BF8
    OR R0,R1 ; ahn8_fs.c:1637      OR R0,R1
.org 0x4BFA
    LDI16 RP0,0x0000 ; ahn8_fs.c:1638      LDI16 RP0,0
.org 0x4BFE
    BNE +2 ; ahn8_fs.c:1639      BNE +2
.org 0x4C00
    INC16 RP0 ; ahn8_fs.c:1640      INC16 RP0
.org 0x4C02
    OR R0,R1 ; ahn8_fs.c:1641      OR R0,R1
.org 0x4C04
    BEQ +39 ; ahn8_fs.c:1642      BEQ L_208
.org 0x4C06
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1644      LDXI16 RP0,[RP3+8]
.org 0x4C09
    PUSH16 RP0 ; ahn8_fs.c:1645      PUSH16 RP0
.org 0x4C0B
    LDI16 RP0,0x859A ; ahn8_fs.c:1646      LDI16 RP0,g_remaining_548
.org 0x4C0F
    LDX16 RP0,[RP0] ; ahn8_fs.c:1647      LDX16 RP0,[RP0]
.org 0x4C11
    MOV16 RP1,RP0 ; ahn8_fs.c:1648      MOV16 RP1,RP0
.org 0x4C13
    POP16 RP0 ; ahn8_fs.c:1649      POP16 RP0
.org 0x4C15
    CMP16 RP0,RP1 ; ahn8_fs.c:1650      CMP16 RP0,RP1
.org 0x4C17
    LDI16 RP0,0x0001 ; ahn8_fs.c:1651      LDI16 RP0,1
.org 0x4C1B
    BHI +4 ; ahn8_fs.c:1652      BHI +4
.org 0x4C1D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1653      LDI16 RP0,0
.org 0x4C21
    OR R0,R1 ; ahn8_fs.c:1654      OR R0,R1
.org 0x4C23
    LDI16 RP0,0x0000 ; ahn8_fs.c:1655      LDI16 RP0,0
.org 0x4C27
    BEQ +2 ; ahn8_fs.c:1656      BEQ +2
.org 0x4C29
    INC16 RP0 ; ahn8_fs.c:1657      INC16 RP0
.org 0x4C2B
    JR +4 ; ahn8_fs.c:1658      JR L_209
.org 0x4C2D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1660      LDI16 RP0,0
.org 0x4C31
    OR R0,R1 ; ahn8_fs.c:1662      OR R0,R1
.org 0x4C33
    BEQ +9 ; ahn8_fs.c:1663      BEQ L_206
.org 0x4C35
    LDI16 RP0,0x859A ; ahn8_fs.c:1665      LDI16 RP0,g_remaining_548
.org 0x4C39
    LDX16 RP0,[RP0] ; ahn8_fs.c:1666      LDX16 RP0,[RP0]
.org 0x4C3B
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1667      STXI16 [RP3+8],RP0
.org 0x4C3E
    LDI16 RP0,0x8376 ; ahn8_fs.c:1670      LDI16 RP0,g_sector_0
.org 0x4C42
    LD16 RP1,[0x85A4] ; ahn8_fs.c:1671      LD16 RP1,[g_offset_558]
.org 0x4C46
    ADD16 RP0,RP1 ; ahn8_fs.c:1672      ADD16 RP0,RP1
.org 0x4C48
    PUSH16 RP0 ; ahn8_fs.c:1673      PUSH16 RP0
.org 0x4C4A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1674      LDXI16 RP0,[RP3+0]
.org 0x4C4D
    PUSH16 RP0 ; ahn8_fs.c:1675      PUSH16 RP0
.org 0x4C4F
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1676      LDXI16 RP0,[RP3+8]
.org 0x4C52
    PUSH16 RP0 ; ahn8_fs.c:1677      PUSH16 RP0
.org 0x4C54
    CALL 0x3D07 ; ahn8_fs.c:1678      CALL c_61686E385F66735F636F7079
.org 0x4C57
    ADJSP +6 ; ahn8_fs.c:1679      ADJSP +6
.org 0x4C59
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1681      LDXI16 RP0,[RP3+0]
.org 0x4C5C
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1682      LDXI16 RP1,[RP3+8]
.org 0x4C5F
    ADD16 RP0,RP1 ; ahn8_fs.c:1683      ADD16 RP0,RP1
.org 0x4C61
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1684      STXI16 [RP3+0],RP0
.org 0x4C64
    LD16 RP0,[0x85A4] ; ahn8_fs.c:1685      LD16 RP0,[g_offset_558]
.org 0x4C68
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1686      LDXI16 RP1,[RP3+8]
.org 0x4C6B
    ADD16 RP0,RP1 ; ahn8_fs.c:1687      ADD16 RP0,RP1
.org 0x4C6D
    ST16 [0x85A4],RP0 ; ahn8_fs.c:1688      ST16 [g_offset_558+0],RP0
.org 0x4C71
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1689      LDXI16 RP0,[RP3+2]
.org 0x4C74
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1690      LDXI16 RP1,[RP3+8]
.org 0x4C77
    SUB16 RP0,RP1 ; ahn8_fs.c:1691      SUB16 RP0,RP1
.org 0x4C79
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1692      STXI16 [RP3+2],RP0
.org 0x4C7C
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1693      LDXI16 RP0,[RP3+4]
.org 0x4C7F
    PUSH16 RP0 ; ahn8_fs.c:1694      PUSH16 RP0
.org 0x4C81
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1695      LDXI16 RP0,[RP3+4]
.org 0x4C84
    LDX16 RP0,[RP0] ; ahn8_fs.c:1696      LDX16 RP0,[RP0]
.org 0x4C86
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1697      LDXI16 RP1,[RP3+8]
.org 0x4C89
    ADD16 RP0,RP1 ; ahn8_fs.c:1698      ADD16 RP0,RP1
.org 0x4C8B
    POP16 RP1 ; ahn8_fs.c:1699      POP16 RP1
.org 0x4C8D
    STX16 [RP1],RP0 ; ahn8_fs.c:1700      STX16 [RP1],RP0
.org 0x4C8F
    LDI16 RP0,0x000A ; ahn8_fs.c:1702      LDI16 RP0,10
.org 0x4C93
    ADD16 RP0,RP3 ; ahn8_fs.c:1703      ADD16 RP0,RP3
.org 0x4C95
    PUSH16 RP0 ; ahn8_fs.c:1704      PUSH16 RP0
.org 0x4C97
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1705      LDXI16 RP0,[RP3+8]
.org 0x4C9A
    PUSH16 RP0 ; ahn8_fs.c:1706      PUSH16 RP0
.org 0x4C9C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1707      LDI16 RP0,0x0000
.org 0x4CA0
    PUSH16 RP0 ; ahn8_fs.c:1708      PUSH16 RP0
.org 0x4CA2
    CALL 0x4E1B ; ahn8_fs.c:1709      CALL fn_set32_58
.org 0x4CA5
    ADJSP +6 ; ahn8_fs.c:1710      ADJSP +6
.org 0x4CA7
    LDI16 RP0,0x859A ; ahn8_fs.c:1711      LDI16 RP0,g_remaining_548
.org 0x4CAB
    PUSH16 RP0 ; ahn8_fs.c:1712      PUSH16 RP0
.org 0x4CAD
    LDI16 RP0,0x859A ; ahn8_fs.c:1713      LDI16 RP0,g_remaining_548
.org 0x4CB1
    PUSH16 RP0 ; ahn8_fs.c:1714      PUSH16 RP0
.org 0x4CB3
    LDI16 RP0,0x000A ; ahn8_fs.c:1715      LDI16 RP0,10
.org 0x4CB7
    ADD16 RP0,RP3 ; ahn8_fs.c:1716      ADD16 RP0,RP3
.org 0x4CB9
    PUSH16 RP0 ; ahn8_fs.c:1717      PUSH16 RP0
.org 0x4CBB
    CALL 0x514C ; ahn8_fs.c:1718      CALL fn_sub32_64
.org 0x4CBE
    ADJSP +6 ; ahn8_fs.c:1719      ADJSP +6
.org 0x4CC0
    JMP 0x4B5F ; ahn8_fs.c:1723      JMP L_191
.org 0x4CC3
    LDI16 RP0,0x859A ; ahn8_fs.c:1727      LDI16 RP0,g_remaining_548
.org 0x4CC7
    LDX16 RP0,[RP0] ; ahn8_fs.c:1728      LDX16 RP0,[RP0]
.org 0x4CC9
    OR R0,R1 ; ahn8_fs.c:1729      OR R0,R1
.org 0x4CCB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1730      LDI16 RP0,0
.org 0x4CCF
    BNE +2 ; ahn8_fs.c:1731      BNE +2
.org 0x4CD1
    INC16 RP0 ; ahn8_fs.c:1732      INC16 RP0
.org 0x4CD3
    OR R0,R1 ; ahn8_fs.c:1733      OR R0,R1
.org 0x4CD5
    BEQ +34 ; ahn8_fs.c:1734      BEQ L_212
.org 0x4CD7
    LDI16 RP0,0x859A ; ahn8_fs.c:1736      LDI16 RP0,g_remaining_548
.org 0x4CDB
    LDI16 RP1,0x0002 ; ahn8_fs.c:1737      LDI16 RP1,2
.org 0x4CDF
    ADD16 RP0,RP1 ; ahn8_fs.c:1738      ADD16 RP0,RP1
.org 0x4CE1
    LDX16 RP0,[RP0] ; ahn8_fs.c:1739      LDX16 RP0,[RP0]
.org 0x4CE3
    OR R0,R1 ; ahn8_fs.c:1740      OR R0,R1
.org 0x4CE5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1741      LDI16 RP0,0
.org 0x4CE9
    BNE +2 ; ahn8_fs.c:1742      BNE +2
.org 0x4CEB
    INC16 RP0 ; ahn8_fs.c:1743      INC16 RP0
.org 0x4CED
    OR R0,R1 ; ahn8_fs.c:1744      OR R0,R1
.org 0x4CEF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1745      LDI16 RP0,0
.org 0x4CF3
    BEQ +2 ; ahn8_fs.c:1746      BEQ +2
.org 0x4CF5
    INC16 RP0 ; ahn8_fs.c:1747      INC16 RP0
.org 0x4CF7
    JR +4 ; ahn8_fs.c:1748      JR L_213
.org 0x4CF9
    LDI16 RP0,0x0000 ; ahn8_fs.c:1750      LDI16 RP0,0
.org 0x4CFD
    OR R0,R1 ; ahn8_fs.c:1752      OR R0,R1
.org 0x4CFF
    BEQ +43 ; ahn8_fs.c:1753      BEQ L_210
.org 0x4D01
    CALL 0x5567 ; ahn8_fs.c:1756      CALL fn_next_cluster_70
.org 0x4D04
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1757      STXI16 [RP3+6],RP0
.org 0x4D07
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1759      LDXI16 RP0,[RP3+6]
.org 0x4D0A
    LDI16 RP1,0x0100 ; ahn8_fs.c:1760      LDI16 RP1,0x0100
.org 0x4D0E
    CMP16 RP0,RP1 ; ahn8_fs.c:1761      CMP16 RP0,RP1
.org 0x4D10
    BEQ +26 ; ahn8_fs.c:1762      BEQ L_215
.org 0x4D12
    LDI16 RP0,0x0000 ; ahn8_fs.c:1764      LDI16 RP0,0x0000
.org 0x4D16
    ST16 [0x85A0],RP0 ; ahn8_fs.c:1765      ST16 [g_mode_554+0],RP0
.org 0x4D1A
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1766      LDXI16 RP0,[RP3+6]
.org 0x4D1D
    OR R0,R1 ; ahn8_fs.c:1767      OR R0,R1
.org 0x4D1F
    BNE +6 ; ahn8_fs.c:1768      BNE L_218
.org 0x4D21
    LDI16 RP0,0x0102 ; ahn8_fs.c:1770      LDI16 RP0,0x0102
.org 0x4D25
    JR +3 ; ahn8_fs.c:1771      JR L_219
.org 0x4D27
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1773      LDXI16 RP0,[RP3+6]
.org 0x4D2A
    JR +10 ; ahn8_fs.c:1775      JR L_178
.org 0x4D2C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1781      LDI16 RP0,0x0000
.org 0x4D30
    JR +4 ; ahn8_fs.c:1782      JR L_178
.org 0x4D32
    LDI16 RP0,0x0000 ; ahn8_fs.c:1784      LDI16 RP0,0
.org 0x4D36
    LDI16 RP1,0x000E ; ahn8_fs.c:1786      LDI16 RP1,14
.org 0x4D3A
    ADD16 RP3,RP1 ; ahn8_fs.c:1787      ADD16 RP3,RP1
.org 0x4D3C
    RET ; ahn8_fs.c:1788      RET
.org 0x4D3D
    LDI16 RP1,0x0008 ; ahn8_fs.c:1792      LDI16 RP1,8
.org 0x4D41
    SUB16 RP3,RP1 ; ahn8_fs.c:1793      SUB16 RP3,RP1
.org 0x4D43
    LDI16 RP1,0xA000 ; ahn8_fs.c:1794      LDI16 RP1,0xA000
.org 0x4D47
    CMP16 RP3,RP1 ; ahn8_fs.c:1795      CMP16 RP3,RP1
.org 0x4D49
    BHS +3 ; ahn8_fs.c:1796      BHS +3
.org 0x4D4B
    JMP 0x58A7 ; ahn8_fs.c:1797      JMP __frame_fault
.org 0x4D4E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1800      LDI16 RP0,0x0000
.org 0x4D52
    ST16 [0x85A0],RP0 ; ahn8_fs.c:1801      ST16 [g_mode_554+0],RP0
.org 0x4D56
    LDI16 RP0,0x0000 ; ahn8_fs.c:1802      LDI16 RP0,0x0000
.org 0x4D5A
    LDI R1,0x00 ; ahn8_fs.c:1803      LDI R1,0
.org 0x4D5D
    ST [0x85A9],R0 ; ahn8_fs.c:1804      ST [g_cache_valid_563+0],R0
.org 0x4D61
    LDI16 RP0,0x0000 ; ahn8_fs.c:1806      LDI16 RP0,0
.org 0x4D65
    LDI16 RP1,0x0008 ; ahn8_fs.c:1808      LDI16 RP1,8
.org 0x4D69
    ADD16 RP3,RP1 ; ahn8_fs.c:1809      ADD16 RP3,RP1
.org 0x4D6B
    RET ; ahn8_fs.c:1810      RET
.org 0x4D6C
    LDI16 RP1,0x000A ; ahn8_fs.c:1814      LDI16 RP1,10
.org 0x4D70
    SUB16 RP3,RP1 ; ahn8_fs.c:1815      SUB16 RP3,RP1
.org 0x4D72
    LDI16 RP1,0xA000 ; ahn8_fs.c:1816      LDI16 RP1,0xA000
.org 0x4D76
    CMP16 RP3,RP1 ; ahn8_fs.c:1817      CMP16 RP3,RP1
.org 0x4D78
    BHS +3 ; ahn8_fs.c:1818      BHS +3
.org 0x4D7A
    JMP 0x58A7 ; ahn8_fs.c:1819      JMP __frame_fault
.org 0x4D7D
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1820      LDS16 RP0,[SP+2]
.org 0x4D80
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1821      STXI16 [RP3+0],RP0
.org 0x4D83
    LDI16 RP0,0x8376 ; ahn8_fs.c:1823      LDI16 RP0,g_sector_0
.org 0x4D87
    LDXI16 RP1,[RP3+0] ; ahn8_fs.c:1824      LDXI16 RP1,[RP3+0]
.org 0x4D8A
    ADD16 RP0,RP1 ; ahn8_fs.c:1825      ADD16 RP0,RP1
.org 0x4D8C
    LDX R0,[RP0] ; ahn8_fs.c:1826      LDX R0,[RP0]
.org 0x4D8E
    LDI R1,0x00 ; ahn8_fs.c:1827      LDI R1,0
.org 0x4D91
    PUSH16 RP0 ; ahn8_fs.c:1828      PUSH16 RP0
.org 0x4D93
    LDI16 RP0,0x8376 ; ahn8_fs.c:1829      LDI16 RP0,g_sector_0
.org 0x4D97
    PUSH16 RP0 ; ahn8_fs.c:1830      PUSH16 RP0
.org 0x4D99
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1831      LDXI16 RP0,[RP3+0]
.org 0x4D9C
    INC16 RP0 ; ahn8_fs.c:1832      INC16 RP0
.org 0x4D9E
    MOV16 RP1,RP0 ; ahn8_fs.c:1833      MOV16 RP1,RP0
.org 0x4DA0
    POP16 RP0 ; ahn8_fs.c:1834      POP16 RP0
.org 0x4DA2
    ADD16 RP0,RP1 ; ahn8_fs.c:1835      ADD16 RP0,RP1
.org 0x4DA4
    LDX R0,[RP0] ; ahn8_fs.c:1836      LDX R0,[RP0]
.org 0x4DA6
    LDI R1,0x00 ; ahn8_fs.c:1837      LDI R1,0
.org 0x4DA9
    MOV R1,R0 ; ahn8_fs.c:1838      MOV R1,R0
.org 0x4DAB
    LDI R0,0x00 ; ahn8_fs.c:1839      LDI R0,0
.org 0x4DAE
    MOV16 RP1,RP0 ; ahn8_fs.c:1840      MOV16 RP1,RP0
.org 0x4DB0
    POP16 RP0 ; ahn8_fs.c:1841      POP16 RP0
.org 0x4DB2
    OR R0,R2 ; ahn8_fs.c:1842      OR R0,R2
.org 0x4DB4
    OR R1,R3 ; ahn8_fs.c:1843      OR R1,R3
.org 0x4DB6
    JR +4 ; ahn8_fs.c:1844      JR L_223
.org 0x4DB8
    LDI16 RP0,0x0000 ; ahn8_fs.c:1846      LDI16 RP0,0
.org 0x4DBC
    LDI16 RP1,0x000A ; ahn8_fs.c:1848      LDI16 RP1,10
.org 0x4DC0
    ADD16 RP3,RP1 ; ahn8_fs.c:1849      ADD16 RP3,RP1
.org 0x4DC2
    RET ; ahn8_fs.c:1850      RET
.org 0x4DC3
    LDI16 RP1,0x000A ; ahn8_fs.c:1854      LDI16 RP1,10
.org 0x4DC7
    SUB16 RP3,RP1 ; ahn8_fs.c:1855      SUB16 RP3,RP1
.org 0x4DC9
    LDI16 RP1,0xA000 ; ahn8_fs.c:1856      LDI16 RP1,0xA000
.org 0x4DCD
    CMP16 RP3,RP1 ; ahn8_fs.c:1857      CMP16 RP3,RP1
.org 0x4DCF
    BHS +3 ; ahn8_fs.c:1858      BHS +3
.org 0x4DD1
    JMP 0x58A7 ; ahn8_fs.c:1859      JMP __frame_fault
.org 0x4DD4
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1860      LDS16 RP0,[SP+4]
.org 0x4DD7
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1861      STXI16 [RP3+0],RP0
.org 0x4DDA
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1862      LDS16 RP0,[SP+2]
.org 0x4DDD
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1863      STXI16 [RP3+2],RP0
.org 0x4DE0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1865      LDXI16 RP0,[RP3+0]
.org 0x4DE3
    PUSH16 RP0 ; ahn8_fs.c:1866      PUSH16 RP0
.org 0x4DE5
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1867      LDXI16 RP0,[RP3+2]
.org 0x4DE8
    PUSH16 RP0 ; ahn8_fs.c:1868      PUSH16 RP0
.org 0x4DEA
    CALL 0x4D6C ; ahn8_fs.c:1869      CALL fn_word_at_56
.org 0x4DED
    ADJSP +2 ; ahn8_fs.c:1870      ADJSP +2
.org 0x4DEF
    POP16 RP1 ; ahn8_fs.c:1871      POP16 RP1
.org 0x4DF1
    STX16 [RP1],RP0 ; ahn8_fs.c:1872      STX16 [RP1],RP0
.org 0x4DF3
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1873      LDXI16 RP0,[RP3+0]
.org 0x4DF6
    LDI16 RP1,0x0002 ; ahn8_fs.c:1874      LDI16 RP1,2
.org 0x4DFA
    ADD16 RP0,RP1 ; ahn8_fs.c:1875      ADD16 RP0,RP1
.org 0x4DFC
    PUSH16 RP0 ; ahn8_fs.c:1876      PUSH16 RP0
.org 0x4DFE
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1877      LDXI16 RP0,[RP3+2]
.org 0x4E01
    INC16 RP0 ; ahn8_fs.c:1878      INC16 RP0
.org 0x4E03
    INC16 RP0 ; ahn8_fs.c:1879      INC16 RP0
.org 0x4E05
    PUSH16 RP0 ; ahn8_fs.c:1880      PUSH16 RP0
.org 0x4E07
    CALL 0x4D6C ; ahn8_fs.c:1881      CALL fn_word_at_56
.org 0x4E0A
    ADJSP +2 ; ahn8_fs.c:1882      ADJSP +2
.org 0x4E0C
    POP16 RP1 ; ahn8_fs.c:1883      POP16 RP1
.org 0x4E0E
    STX16 [RP1],RP0 ; ahn8_fs.c:1884      STX16 [RP1],RP0
.org 0x4E10
    LDI16 RP0,0x0000 ; ahn8_fs.c:1886      LDI16 RP0,0
.org 0x4E14
    LDI16 RP1,0x000A ; ahn8_fs.c:1888      LDI16 RP1,10
.org 0x4E18
    ADD16 RP3,RP1 ; ahn8_fs.c:1889      ADD16 RP3,RP1
.org 0x4E1A
    RET ; ahn8_fs.c:1890      RET
.org 0x4E1B
    LDI16 RP1,0x0008 ; ahn8_fs.c:1894      LDI16 RP1,8
.org 0x4E1F
    SUB16 RP3,RP1 ; ahn8_fs.c:1895      SUB16 RP3,RP1
.org 0x4E21
    LDI16 RP1,0xA000 ; ahn8_fs.c:1896      LDI16 RP1,0xA000
.org 0x4E25
    CMP16 RP3,RP1 ; ahn8_fs.c:1897      CMP16 RP3,RP1
.org 0x4E27
    BHS +3 ; ahn8_fs.c:1898      BHS +3
.org 0x4E29
    JMP 0x58A7 ; ahn8_fs.c:1899      JMP __frame_fault
.org 0x4E2C
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1900      LDS16 RP0,[SP+6]
.org 0x4E2F
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1901      STXI16 [RP3+0],RP0
.org 0x4E32
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1902      LDS16 RP0,[SP+4]
.org 0x4E35
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1903      STXI16 [RP3+2],RP0
.org 0x4E38
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1904      LDS16 RP0,[SP+2]
.org 0x4E3B
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1905      STXI16 [RP3+4],RP0
.org 0x4E3E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1907      LDXI16 RP0,[RP3+0]
.org 0x4E41
    PUSH16 RP0 ; ahn8_fs.c:1908      PUSH16 RP0
.org 0x4E43
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1909      LDXI16 RP0,[RP3+2]
.org 0x4E46
    POP16 RP1 ; ahn8_fs.c:1910      POP16 RP1
.org 0x4E48
    STX16 [RP1],RP0 ; ahn8_fs.c:1911      STX16 [RP1],RP0
.org 0x4E4A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1912      LDXI16 RP0,[RP3+0]
.org 0x4E4D
    LDI16 RP1,0x0002 ; ahn8_fs.c:1913      LDI16 RP1,2
.org 0x4E51
    ADD16 RP0,RP1 ; ahn8_fs.c:1914      ADD16 RP0,RP1
.org 0x4E53
    PUSH16 RP0 ; ahn8_fs.c:1915      PUSH16 RP0
.org 0x4E55
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1916      LDXI16 RP0,[RP3+4]
.org 0x4E58
    POP16 RP1 ; ahn8_fs.c:1917      POP16 RP1
.org 0x4E5A
    STX16 [RP1],RP0 ; ahn8_fs.c:1918      STX16 [RP1],RP0
.org 0x4E5C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1920      LDI16 RP0,0
.org 0x4E60
    LDI16 RP1,0x0008 ; ahn8_fs.c:1922      LDI16 RP1,8
.org 0x4E64
    ADD16 RP3,RP1 ; ahn8_fs.c:1923      ADD16 RP3,RP1
.org 0x4E66
    RET ; ahn8_fs.c:1924      RET
.org 0x4E67
    LDI16 RP1,0x0008 ; ahn8_fs.c:1928      LDI16 RP1,8
.org 0x4E6B
    SUB16 RP3,RP1 ; ahn8_fs.c:1929      SUB16 RP3,RP1
.org 0x4E6D
    LDI16 RP1,0xA000 ; ahn8_fs.c:1930      LDI16 RP1,0xA000
.org 0x4E71
    CMP16 RP3,RP1 ; ahn8_fs.c:1931      CMP16 RP3,RP1
.org 0x4E73
    BHS +3 ; ahn8_fs.c:1932      BHS +3
.org 0x4E75
    JMP 0x58A7 ; ahn8_fs.c:1933      JMP __frame_fault
.org 0x4E78
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1934      LDS16 RP0,[SP+4]
.org 0x4E7B
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1935      STXI16 [RP3+0],RP0
.org 0x4E7E
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1936      LDS16 RP0,[SP+2]
.org 0x4E81
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1937      STXI16 [RP3+2],RP0
.org 0x4E84
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1939      LDXI16 RP0,[RP3+0]
.org 0x4E87
    PUSH16 RP0 ; ahn8_fs.c:1940      PUSH16 RP0
.org 0x4E89
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1941      LDXI16 RP0,[RP3+2]
.org 0x4E8C
    LDX16 RP0,[RP0] ; ahn8_fs.c:1942      LDX16 RP0,[RP0]
.org 0x4E8E
    POP16 RP1 ; ahn8_fs.c:1943      POP16 RP1
.org 0x4E90
    STX16 [RP1],RP0 ; ahn8_fs.c:1944      STX16 [RP1],RP0
.org 0x4E92
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1945      LDXI16 RP0,[RP3+0]
.org 0x4E95
    LDI16 RP1,0x0002 ; ahn8_fs.c:1946      LDI16 RP1,2
.org 0x4E99
    ADD16 RP0,RP1 ; ahn8_fs.c:1947      ADD16 RP0,RP1
.org 0x4E9B
    PUSH16 RP0 ; ahn8_fs.c:1948      PUSH16 RP0
.org 0x4E9D
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1949      LDXI16 RP0,[RP3+2]
.org 0x4EA0
    LDI16 RP1,0x0002 ; ahn8_fs.c:1950      LDI16 RP1,2
.org 0x4EA4
    ADD16 RP0,RP1 ; ahn8_fs.c:1951      ADD16 RP0,RP1
.org 0x4EA6
    LDX16 RP0,[RP0] ; ahn8_fs.c:1952      LDX16 RP0,[RP0]
.org 0x4EA8
    POP16 RP1 ; ahn8_fs.c:1953      POP16 RP1
.org 0x4EAA
    STX16 [RP1],RP0 ; ahn8_fs.c:1954      STX16 [RP1],RP0
.org 0x4EAC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1956      LDI16 RP0,0
.org 0x4EB0
    LDI16 RP1,0x0008 ; ahn8_fs.c:1958      LDI16 RP1,8
.org 0x4EB4
    ADD16 RP3,RP1 ; ahn8_fs.c:1959      ADD16 RP3,RP1
.org 0x4EB6
    RET ; ahn8_fs.c:1960      RET
.org 0x4EB7
    LDI16 RP1,0x0008 ; ahn8_fs.c:1964      LDI16 RP1,8
.org 0x4EBB
    SUB16 RP3,RP1 ; ahn8_fs.c:1965      SUB16 RP3,RP1
.org 0x4EBD
    LDI16 RP1,0xA000 ; ahn8_fs.c:1966      LDI16 RP1,0xA000
.org 0x4EC1
    CMP16 RP3,RP1 ; ahn8_fs.c:1967      CMP16 RP3,RP1
.org 0x4EC3
    BHS +3 ; ahn8_fs.c:1968      BHS +3
.org 0x4EC5
    JMP 0x58A7 ; ahn8_fs.c:1969      JMP __frame_fault
.org 0x4EC8
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1970      LDS16 RP0,[SP+4]
.org 0x4ECB
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1971      STXI16 [RP3+0],RP0
.org 0x4ECE
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1972      LDS16 RP0,[SP+2]
.org 0x4ED1
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1973      STXI16 [RP3+2],RP0
.org 0x4ED4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1975      LDXI16 RP0,[RP3+0]
.org 0x4ED7
    LDX16 RP0,[RP0] ; ahn8_fs.c:1976      LDX16 RP0,[RP0]
.org 0x4ED9
    PUSH16 RP0 ; ahn8_fs.c:1977      PUSH16 RP0
.org 0x4EDB
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1978      LDXI16 RP0,[RP3+2]
.org 0x4EDE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1979      LDX16 RP0,[RP0]
.org 0x4EE0
    MOV16 RP1,RP0 ; ahn8_fs.c:1980      MOV16 RP1,RP0
.org 0x4EE2
    POP16 RP0 ; ahn8_fs.c:1981      POP16 RP0
.org 0x4EE4
    CMP16 RP0,RP1 ; ahn8_fs.c:1982      CMP16 RP0,RP1
.org 0x4EE6
    BNE +52 ; ahn8_fs.c:1983      BNE L_238
.org 0x4EE8
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1985      LDXI16 RP0,[RP3+0]
.org 0x4EEB
    LDI16 RP1,0x0002 ; ahn8_fs.c:1986      LDI16 RP1,2
.org 0x4EEF
    ADD16 RP0,RP1 ; ahn8_fs.c:1987      ADD16 RP0,RP1
.org 0x4EF1
    LDX16 RP0,[RP0] ; ahn8_fs.c:1988      LDX16 RP0,[RP0]
.org 0x4EF3
    PUSH16 RP0 ; ahn8_fs.c:1989      PUSH16 RP0
.org 0x4EF5
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1990      LDXI16 RP0,[RP3+2]
.org 0x4EF8
    LDI16 RP1,0x0002 ; ahn8_fs.c:1991      LDI16 RP1,2
.org 0x4EFC
    ADD16 RP0,RP1 ; ahn8_fs.c:1992      ADD16 RP0,RP1
.org 0x4EFE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1993      LDX16 RP0,[RP0]
.org 0x4F00
    MOV16 RP1,RP0 ; ahn8_fs.c:1994      MOV16 RP1,RP0
.org 0x4F02
    POP16 RP0 ; ahn8_fs.c:1995      POP16 RP0
.org 0x4F04
    CMP16 RP0,RP1 ; ahn8_fs.c:1996      CMP16 RP0,RP1
.org 0x4F06
    LDI16 RP0,0x0001 ; ahn8_fs.c:1997      LDI16 RP0,1
.org 0x4F0A
    BEQ +4 ; ahn8_fs.c:1998      BEQ +4
.org 0x4F0C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1999      LDI16 RP0,0
.org 0x4F10
    OR R0,R1 ; ahn8_fs.c:2000      OR R0,R1
.org 0x4F12
    LDI16 RP0,0x0000 ; ahn8_fs.c:2001      LDI16 RP0,0
.org 0x4F16
    BEQ +2 ; ahn8_fs.c:2002      BEQ +2
.org 0x4F18
    INC16 RP0 ; ahn8_fs.c:2003      INC16 RP0
.org 0x4F1A
    JR +4 ; ahn8_fs.c:2004      JR L_239
.org 0x4F1C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2006      LDI16 RP0,0
.org 0x4F20
    JR +4 ; ahn8_fs.c:2008      JR L_235
.org 0x4F22
    LDI16 RP0,0x0000 ; ahn8_fs.c:2010      LDI16 RP0,0
.org 0x4F26
    LDI16 RP1,0x0008 ; ahn8_fs.c:2012      LDI16 RP1,8
.org 0x4F2A
    ADD16 RP3,RP1 ; ahn8_fs.c:2013      ADD16 RP3,RP1
.org 0x4F2C
    RET ; ahn8_fs.c:2014      RET
.org 0x4F2D
    LDI16 RP1,0x0008 ; ahn8_fs.c:2018      LDI16 RP1,8
.org 0x4F31
    SUB16 RP3,RP1 ; ahn8_fs.c:2019      SUB16 RP3,RP1
.org 0x4F33
    LDI16 RP1,0xA000 ; ahn8_fs.c:2020      LDI16 RP1,0xA000
.org 0x4F37
    CMP16 RP3,RP1 ; ahn8_fs.c:2021      CMP16 RP3,RP1
.org 0x4F39
    BHS +3 ; ahn8_fs.c:2022      BHS +3
.org 0x4F3B
    JMP 0x58A7 ; ahn8_fs.c:2023      JMP __frame_fault
.org 0x4F3E
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2024      LDS16 RP0,[SP+4]
.org 0x4F41
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2025      STXI16 [RP3+0],RP0
.org 0x4F44
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2026      LDS16 RP0,[SP+2]
.org 0x4F47
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2027      STXI16 [RP3+2],RP0
.org 0x4F4A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2030      LDXI16 RP0,[RP3+0]
.org 0x4F4D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2031      LDI16 RP1,2
.org 0x4F51
    ADD16 RP0,RP1 ; ahn8_fs.c:2032      ADD16 RP0,RP1
.org 0x4F53
    LDX16 RP0,[RP0] ; ahn8_fs.c:2033      LDX16 RP0,[RP0]
.org 0x4F55
    PUSH16 RP0 ; ahn8_fs.c:2034      PUSH16 RP0
.org 0x4F57
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2035      LDXI16 RP0,[RP3+2]
.org 0x4F5A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2036      LDI16 RP1,2
.org 0x4F5E
    ADD16 RP0,RP1 ; ahn8_fs.c:2037      ADD16 RP0,RP1
.org 0x4F60
    LDX16 RP0,[RP0] ; ahn8_fs.c:2038      LDX16 RP0,[RP0]
.org 0x4F62
    MOV16 RP1,RP0 ; ahn8_fs.c:2039      MOV16 RP1,RP0
.org 0x4F64
    POP16 RP0 ; ahn8_fs.c:2040      POP16 RP0
.org 0x4F66
    CMP16 RP0,RP1 ; ahn8_fs.c:2041      CMP16 RP0,RP1
.org 0x4F68
    BEQ +42 ; ahn8_fs.c:2042      BEQ L_243
.org 0x4F6A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2044      LDXI16 RP0,[RP3+0]
.org 0x4F6D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2045      LDI16 RP1,2
.org 0x4F71
    ADD16 RP0,RP1 ; ahn8_fs.c:2046      ADD16 RP0,RP1
.org 0x4F73
    LDX16 RP0,[RP0] ; ahn8_fs.c:2047      LDX16 RP0,[RP0]
.org 0x4F75
    PUSH16 RP0 ; ahn8_fs.c:2048      PUSH16 RP0
.org 0x4F77
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2049      LDXI16 RP0,[RP3+2]
.org 0x4F7A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2050      LDI16 RP1,2
.org 0x4F7E
    ADD16 RP0,RP1 ; ahn8_fs.c:2051      ADD16 RP0,RP1
.org 0x4F80
    LDX16 RP0,[RP0] ; ahn8_fs.c:2052      LDX16 RP0,[RP0]
.org 0x4F82
    MOV16 RP1,RP0 ; ahn8_fs.c:2053      MOV16 RP1,RP0
.org 0x4F84
    POP16 RP0 ; ahn8_fs.c:2054      POP16 RP0
.org 0x4F86
    CMP16 RP0,RP1 ; ahn8_fs.c:2055      CMP16 RP0,RP1
.org 0x4F88
    LDI16 RP0,0x0001 ; ahn8_fs.c:2056      LDI16 RP0,1
.org 0x4F8C
    BLO +4 ; ahn8_fs.c:2057      BLO +4
.org 0x4F8E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2058      LDI16 RP0,0
.org 0x4F92
    JR +34 ; ahn8_fs.c:2059      JR L_240
.org 0x4F94
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2062      LDXI16 RP0,[RP3+0]
.org 0x4F97
    LDX16 RP0,[RP0] ; ahn8_fs.c:2063      LDX16 RP0,[RP0]
.org 0x4F99
    PUSH16 RP0 ; ahn8_fs.c:2064      PUSH16 RP0
.org 0x4F9B
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2065      LDXI16 RP0,[RP3+2]
.org 0x4F9E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2066      LDX16 RP0,[RP0]
.org 0x4FA0
    MOV16 RP1,RP0 ; ahn8_fs.c:2067      MOV16 RP1,RP0
.org 0x4FA2
    POP16 RP0 ; ahn8_fs.c:2068      POP16 RP0
.org 0x4FA4
    CMP16 RP0,RP1 ; ahn8_fs.c:2069      CMP16 RP0,RP1
.org 0x4FA6
    LDI16 RP0,0x0001 ; ahn8_fs.c:2070      LDI16 RP0,1
.org 0x4FAA
    BLO +4 ; ahn8_fs.c:2071      BLO +4
.org 0x4FAC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2072      LDI16 RP0,0
.org 0x4FB0
    JR +4 ; ahn8_fs.c:2073      JR L_240
.org 0x4FB2
    LDI16 RP0,0x0000 ; ahn8_fs.c:2075      LDI16 RP0,0
.org 0x4FB6
    LDI16 RP1,0x0008 ; ahn8_fs.c:2077      LDI16 RP1,8
.org 0x4FBA
    ADD16 RP3,RP1 ; ahn8_fs.c:2078      ADD16 RP3,RP1
.org 0x4FBC
    RET ; ahn8_fs.c:2079      RET
.org 0x4FBD
    LDI16 RP1,0x000E ; ahn8_fs.c:2083      LDI16 RP1,14
.org 0x4FC1
    SUB16 RP3,RP1 ; ahn8_fs.c:2084      SUB16 RP3,RP1
.org 0x4FC3
    LDI16 RP1,0xA000 ; ahn8_fs.c:2085      LDI16 RP1,0xA000
.org 0x4FC7
    CMP16 RP3,RP1 ; ahn8_fs.c:2086      CMP16 RP3,RP1
.org 0x4FC9
    BHS +3 ; ahn8_fs.c:2087      BHS +3
.org 0x4FCB
    JMP 0x58A7 ; ahn8_fs.c:2088      JMP __frame_fault
.org 0x4FCE
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2089      LDS16 RP0,[SP+6]
.org 0x4FD1
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2090      STXI16 [RP3+0],RP0
.org 0x4FD4
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2091      LDS16 RP0,[SP+4]
.org 0x4FD7
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2092      STXI16 [RP3+2],RP0
.org 0x4FDA
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2093      LDS16 RP0,[SP+2]
.org 0x4FDD
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2094      STXI16 [RP3+4],RP0
.org 0x4FE0
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2101      LDXI16 RP0,[RP3+2]
.org 0x4FE3
    LDX16 RP0,[RP0] ; ahn8_fs.c:2102      LDX16 RP0,[RP0]
.org 0x4FE5
    PUSH16 RP0 ; ahn8_fs.c:2103      PUSH16 RP0
.org 0x4FE7
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2104      LDXI16 RP0,[RP3+4]
.org 0x4FEA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2105      LDX16 RP0,[RP0]
.org 0x4FEC
    MOV16 RP1,RP0 ; ahn8_fs.c:2106      MOV16 RP1,RP0
.org 0x4FEE
    POP16 RP0 ; ahn8_fs.c:2107      POP16 RP0
.org 0x4FF0
    ADD16 RP0,RP1 ; ahn8_fs.c:2108      ADD16 RP0,RP1
.org 0x4FF2
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2109      STXI16 [RP3+6],RP0
.org 0x4FF5
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2110      LDXI16 RP0,[RP3+6]
.org 0x4FF8
    PUSH16 RP0 ; ahn8_fs.c:2111      PUSH16 RP0
.org 0x4FFA
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2112      LDXI16 RP0,[RP3+2]
.org 0x4FFD
    LDX16 RP0,[RP0] ; ahn8_fs.c:2113      LDX16 RP0,[RP0]
.org 0x4FFF
    MOV16 RP1,RP0 ; ahn8_fs.c:2114      MOV16 RP1,RP0
.org 0x5001
    POP16 RP0 ; ahn8_fs.c:2115      POP16 RP0
.org 0x5003
    CMP16 RP0,RP1 ; ahn8_fs.c:2116      CMP16 RP0,RP1
.org 0x5005
    LDI16 RP0,0x0001 ; ahn8_fs.c:2117      LDI16 RP0,1
.org 0x5009
    BLO +4 ; ahn8_fs.c:2118      BLO +4
.org 0x500B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2119      LDI16 RP0,0
.org 0x500F
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2120      STXI16 [RP3+10],RP0
.org 0x5012
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2121      LDXI16 RP0,[RP3+2]
.org 0x5015
    LDI16 RP1,0x0002 ; ahn8_fs.c:2122      LDI16 RP1,2
.org 0x5019
    ADD16 RP0,RP1 ; ahn8_fs.c:2123      ADD16 RP0,RP1
.org 0x501B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2124      LDX16 RP0,[RP0]
.org 0x501D
    PUSH16 RP0 ; ahn8_fs.c:2125      PUSH16 RP0
.org 0x501F
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2126      LDXI16 RP0,[RP3+4]
.org 0x5022
    LDI16 RP1,0x0002 ; ahn8_fs.c:2127      LDI16 RP1,2
.org 0x5026
    ADD16 RP0,RP1 ; ahn8_fs.c:2128      ADD16 RP0,RP1
.org 0x5028
    LDX16 RP0,[RP0] ; ahn8_fs.c:2129      LDX16 RP0,[RP0]
.org 0x502A
    MOV16 RP1,RP0 ; ahn8_fs.c:2130      MOV16 RP1,RP0
.org 0x502C
    POP16 RP0 ; ahn8_fs.c:2131      POP16 RP0
.org 0x502E
    ADD16 RP0,RP1 ; ahn8_fs.c:2132      ADD16 RP0,RP1
.org 0x5030
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2133      STXI16 [RP3+8],RP0
.org 0x5033
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2134      LDXI16 RP0,[RP3+8]
.org 0x5036
    PUSH16 RP0 ; ahn8_fs.c:2135      PUSH16 RP0
.org 0x5038
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2136      LDXI16 RP0,[RP3+2]
.org 0x503B
    LDI16 RP1,0x0002 ; ahn8_fs.c:2137      LDI16 RP1,2
.org 0x503F
    ADD16 RP0,RP1 ; ahn8_fs.c:2138      ADD16 RP0,RP1
.org 0x5041
    LDX16 RP0,[RP0] ; ahn8_fs.c:2139      LDX16 RP0,[RP0]
.org 0x5043
    MOV16 RP1,RP0 ; ahn8_fs.c:2140      MOV16 RP1,RP0
.org 0x5045
    POP16 RP0 ; ahn8_fs.c:2141      POP16 RP0
.org 0x5047
    CMP16 RP0,RP1 ; ahn8_fs.c:2142      CMP16 RP0,RP1
.org 0x5049
    LDI16 RP0,0x0001 ; ahn8_fs.c:2143      LDI16 RP0,1
.org 0x504D
    BLO +4 ; ahn8_fs.c:2144      BLO +4
.org 0x504F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2145      LDI16 RP0,0
.org 0x5053
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2146      STXI16 [RP3+12],RP0
.org 0x5056
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2148      LDXI16 RP0,[RP3+10]
.org 0x5059
    OR R0,R1 ; ahn8_fs.c:2149      OR R0,R1
.org 0x505B
    BEQ +31 ; ahn8_fs.c:2150      BEQ L_254
.org 0x505D
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2152      LDXI16 RP0,[RP3+8]
.org 0x5060
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2153      LDI16 RP1,0xFFFF
.org 0x5064
    CMP16 RP0,RP1 ; ahn8_fs.c:2154      CMP16 RP0,RP1
.org 0x5066
    LDI16 RP0,0x0001 ; ahn8_fs.c:2155      LDI16 RP0,1
.org 0x506A
    BEQ +4 ; ahn8_fs.c:2156      BEQ +4
.org 0x506C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2157      LDI16 RP0,0
.org 0x5070
    OR R0,R1 ; ahn8_fs.c:2158      OR R0,R1
.org 0x5072
    LDI16 RP0,0x0000 ; ahn8_fs.c:2159      LDI16 RP0,0
.org 0x5076
    BEQ +2 ; ahn8_fs.c:2160      BEQ +2
.org 0x5078
    INC16 RP0 ; ahn8_fs.c:2161      INC16 RP0
.org 0x507A
    JR +4 ; ahn8_fs.c:2162      JR L_255
.org 0x507C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2164      LDI16 RP0,0
.org 0x5080
    OR R0,R1 ; ahn8_fs.c:2166      OR R0,R1
.org 0x5082
    BEQ +7 ; ahn8_fs.c:2167      BEQ L_252
.org 0x5084
    LDI16 RP0,0x0001 ; ahn8_fs.c:2169      LDI16 RP0,0x0001
.org 0x5088
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2170      STXI16 [RP3+12],RP0
.org 0x508B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2173      LDXI16 RP0,[RP3+0]
.org 0x508E
    PUSH16 RP0 ; ahn8_fs.c:2174      PUSH16 RP0
.org 0x5090
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2175      LDXI16 RP0,[RP3+6]
.org 0x5093
    POP16 RP1 ; ahn8_fs.c:2176      POP16 RP1
.org 0x5095
    STX16 [RP1],RP0 ; ahn8_fs.c:2177      STX16 [RP1],RP0
.org 0x5097
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2178      LDXI16 RP0,[RP3+0]
.org 0x509A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2179      LDI16 RP1,2
.org 0x509E
    ADD16 RP0,RP1 ; ahn8_fs.c:2180      ADD16 RP0,RP1
.org 0x50A0
    PUSH16 RP0 ; ahn8_fs.c:2181      PUSH16 RP0
.org 0x50A2
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2182      LDXI16 RP0,[RP3+8]
.org 0x50A5
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:2183      LDXI16 RP1,[RP3+10]
.org 0x50A8
    ADD16 RP0,RP1 ; ahn8_fs.c:2184      ADD16 RP0,RP1
.org 0x50AA
    POP16 RP1 ; ahn8_fs.c:2185      POP16 RP1
.org 0x50AC
    STX16 [RP1],RP0 ; ahn8_fs.c:2186      STX16 [RP1],RP0
.org 0x50AE
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2187      LDXI16 RP0,[RP3+12]
.org 0x50B1
    JR +4 ; ahn8_fs.c:2188      JR L_245
.org 0x50B3
    LDI16 RP0,0x0000 ; ahn8_fs.c:2190      LDI16 RP0,0
.org 0x50B7
    LDI16 RP1,0x000E ; ahn8_fs.c:2192      LDI16 RP1,14
.org 0x50BB
    ADD16 RP3,RP1 ; ahn8_fs.c:2193      ADD16 RP3,RP1
.org 0x50BD
    RET ; ahn8_fs.c:2194      RET
.org 0x50BE
    LDI16 RP1,0x0008 ; ahn8_fs.c:2198      LDI16 RP1,8
.org 0x50C2
    SUB16 RP3,RP1 ; ahn8_fs.c:2199      SUB16 RP3,RP1
.org 0x50C4
    LDI16 RP1,0xA000 ; ahn8_fs.c:2200      LDI16 RP1,0xA000
.org 0x50C8
    CMP16 RP3,RP1 ; ahn8_fs.c:2201      CMP16 RP3,RP1
.org 0x50CA
    BHS +3 ; ahn8_fs.c:2202      BHS +3
.org 0x50CC
    JMP 0x58A7 ; ahn8_fs.c:2203      JMP __frame_fault
.org 0x50CF
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2204      LDS16 RP0,[SP+4]
.org 0x50D2
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2205      STXI16 [RP3+0],RP0
.org 0x50D5
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2206      LDS16 RP0,[SP+2]
.org 0x50D8
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2207      STXI16 [RP3+2],RP0
.org 0x50DB
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2210      LDXI16 RP0,[RP3+0]
.org 0x50DE
    LDX16 RP0,[RP0] ; ahn8_fs.c:2211      LDX16 RP0,[RP0]
.org 0x50E0
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:2212      LDXI16 RP1,[RP3+2]
.org 0x50E3
    ADD16 RP0,RP1 ; ahn8_fs.c:2213      ADD16 RP0,RP1
.org 0x50E5
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2214      STXI16 [RP3+4],RP0
.org 0x50E8
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2217      LDXI16 RP0,[RP3+4]
.org 0x50EB
    PUSH16 RP0 ; ahn8_fs.c:2218      PUSH16 RP0
.org 0x50ED
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2219      LDXI16 RP0,[RP3+0]
.org 0x50F0
    LDX16 RP0,[RP0] ; ahn8_fs.c:2220      LDX16 RP0,[RP0]
.org 0x50F2
    MOV16 RP1,RP0 ; ahn8_fs.c:2221      MOV16 RP1,RP0
.org 0x50F4
    POP16 RP0 ; ahn8_fs.c:2222      POP16 RP0
.org 0x50F6
    CMP16 RP0,RP1 ; ahn8_fs.c:2223      CMP16 RP0,RP1
.org 0x50F8
    BHS +53 ; ahn8_fs.c:2224      BHS L_260
.org 0x50FA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2226      LDXI16 RP0,[RP3+0]
.org 0x50FD
    LDI16 RP1,0x0002 ; ahn8_fs.c:2227      LDI16 RP1,2
.org 0x5101
    ADD16 RP0,RP1 ; ahn8_fs.c:2228      ADD16 RP0,RP1
.org 0x5103
    LDX16 RP0,[RP0] ; ahn8_fs.c:2229      LDX16 RP0,[RP0]
.org 0x5105
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2230      LDI16 RP1,0xFFFF
.org 0x5109
    CMP16 RP0,RP1 ; ahn8_fs.c:2231      CMP16 RP0,RP1
.org 0x510B
    BNE +6 ; ahn8_fs.c:2232      BNE L_263
.org 0x510D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2234      LDI16 RP0,0x0001
.org 0x5111
    JR +50 ; ahn8_fs.c:2235      JR L_256
.org 0x5113
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2237      LDXI16 RP0,[RP3+0]
.org 0x5116
    LDI16 RP1,0x0002 ; ahn8_fs.c:2238      LDI16 RP1,2
.org 0x511A
    ADD16 RP0,RP1 ; ahn8_fs.c:2239      ADD16 RP0,RP1
.org 0x511C
    PUSH16 RP0 ; ahn8_fs.c:2240      PUSH16 RP0
.org 0x511E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2241      LDXI16 RP0,[RP3+0]
.org 0x5121
    LDI16 RP1,0x0002 ; ahn8_fs.c:2242      LDI16 RP1,2
.org 0x5125
    ADD16 RP0,RP1 ; ahn8_fs.c:2243      ADD16 RP0,RP1
.org 0x5127
    LDX16 RP0,[RP0] ; ahn8_fs.c:2244      LDX16 RP0,[RP0]
.org 0x5129
    INC16 RP0 ; ahn8_fs.c:2245      INC16 RP0
.org 0x512B
    POP16 RP1 ; ahn8_fs.c:2246      POP16 RP1
.org 0x512D
    STX16 [RP1],RP0 ; ahn8_fs.c:2247      STX16 [RP1],RP0
.org 0x512F
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2251      LDXI16 RP0,[RP3+0]
.org 0x5132
    PUSH16 RP0 ; ahn8_fs.c:2252      PUSH16 RP0
.org 0x5134
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2253      LDXI16 RP0,[RP3+4]
.org 0x5137
    POP16 RP1 ; ahn8_fs.c:2254      POP16 RP1
.org 0x5139
    STX16 [RP1],RP0 ; ahn8_fs.c:2255      STX16 [RP1],RP0
.org 0x513B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2256      LDI16 RP0,0x0000
.org 0x513F
    JR +4 ; ahn8_fs.c:2257      JR L_256
.org 0x5141
    LDI16 RP0,0x0000 ; ahn8_fs.c:2259      LDI16 RP0,0
.org 0x5145
    LDI16 RP1,0x0008 ; ahn8_fs.c:2261      LDI16 RP1,8
.org 0x5149
    ADD16 RP3,RP1 ; ahn8_fs.c:2262      ADD16 RP3,RP1
.org 0x514B
    RET ; ahn8_fs.c:2263      RET
.org 0x514C
    LDI16 RP1,0x000C ; ahn8_fs.c:2267      LDI16 RP1,12
.org 0x5150
    SUB16 RP3,RP1 ; ahn8_fs.c:2268      SUB16 RP3,RP1
.org 0x5152
    LDI16 RP1,0xA000 ; ahn8_fs.c:2269      LDI16 RP1,0xA000
.org 0x5156
    CMP16 RP3,RP1 ; ahn8_fs.c:2270      CMP16 RP3,RP1
.org 0x5158
    BHS +3 ; ahn8_fs.c:2271      BHS +3
.org 0x515A
    JMP 0x58A7 ; ahn8_fs.c:2272      JMP __frame_fault
.org 0x515D
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2273      LDS16 RP0,[SP+6]
.org 0x5160
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2274      STXI16 [RP3+0],RP0
.org 0x5163
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2275      LDS16 RP0,[SP+4]
.org 0x5166
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2276      STXI16 [RP3+2],RP0
.org 0x5169
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2277      LDS16 RP0,[SP+2]
.org 0x516C
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2278      STXI16 [RP3+4],RP0
.org 0x516F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2281      LDXI16 RP0,[RP3+2]
.org 0x5172
    LDX16 RP0,[RP0] ; ahn8_fs.c:2282      LDX16 RP0,[RP0]
.org 0x5174
    PUSH16 RP0 ; ahn8_fs.c:2283      PUSH16 RP0
.org 0x5176
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2284      LDXI16 RP0,[RP3+4]
.org 0x5179
    LDX16 RP0,[RP0] ; ahn8_fs.c:2285      LDX16 RP0,[RP0]
.org 0x517B
    MOV16 RP1,RP0 ; ahn8_fs.c:2286      MOV16 RP1,RP0
.org 0x517D
    POP16 RP0 ; ahn8_fs.c:2287      POP16 RP0
.org 0x517F
    SUB16 RP0,RP1 ; ahn8_fs.c:2288      SUB16 RP0,RP1
.org 0x5181
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2289      STXI16 [RP3+6],RP0
.org 0x5184
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2291      LDXI16 RP0,[RP3+2]
.org 0x5187
    LDX16 RP0,[RP0] ; ahn8_fs.c:2292      LDX16 RP0,[RP0]
.org 0x5189
    PUSH16 RP0 ; ahn8_fs.c:2293      PUSH16 RP0
.org 0x518B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2294      LDXI16 RP0,[RP3+4]
.org 0x518E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2295      LDX16 RP0,[RP0]
.org 0x5190
    MOV16 RP1,RP0 ; ahn8_fs.c:2296      MOV16 RP1,RP0
.org 0x5192
    POP16 RP0 ; ahn8_fs.c:2297      POP16 RP0
.org 0x5194
    CMP16 RP0,RP1 ; ahn8_fs.c:2298      CMP16 RP0,RP1
.org 0x5196
    LDI16 RP0,0x0001 ; ahn8_fs.c:2299      LDI16 RP0,1
.org 0x519A
    BLO +4 ; ahn8_fs.c:2300      BLO +4
.org 0x519C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2301      LDI16 RP0,0
.org 0x51A0
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2302      STXI16 [RP3+8],RP0
.org 0x51A3
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2304      LDXI16 RP0,[RP3+2]
.org 0x51A6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2305      LDI16 RP1,2
.org 0x51AA
    ADD16 RP0,RP1 ; ahn8_fs.c:2306      ADD16 RP0,RP1
.org 0x51AC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2307      LDX16 RP0,[RP0]
.org 0x51AE
    PUSH16 RP0 ; ahn8_fs.c:2308      PUSH16 RP0
.org 0x51B0
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2309      LDXI16 RP0,[RP3+4]
.org 0x51B3
    LDI16 RP1,0x0002 ; ahn8_fs.c:2310      LDI16 RP1,2
.org 0x51B7
    ADD16 RP0,RP1 ; ahn8_fs.c:2311      ADD16 RP0,RP1
.org 0x51B9
    LDX16 RP0,[RP0] ; ahn8_fs.c:2312      LDX16 RP0,[RP0]
.org 0x51BB
    MOV16 RP1,RP0 ; ahn8_fs.c:2313      MOV16 RP1,RP0
.org 0x51BD
    POP16 RP0 ; ahn8_fs.c:2314      POP16 RP0
.org 0x51BF
    SUB16 RP0,RP1 ; ahn8_fs.c:2315      SUB16 RP0,RP1
.org 0x51C1
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:2316      LDXI16 RP1,[RP3+8]
.org 0x51C4
    SUB16 RP0,RP1 ; ahn8_fs.c:2317      SUB16 RP0,RP1
.org 0x51C6
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2318      STXI16 [RP3+10],RP0
.org 0x51C9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2321      LDXI16 RP0,[RP3+0]
.org 0x51CC
    PUSH16 RP0 ; ahn8_fs.c:2322      PUSH16 RP0
.org 0x51CE
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2323      LDXI16 RP0,[RP3+6]
.org 0x51D1
    POP16 RP1 ; ahn8_fs.c:2324      POP16 RP1
.org 0x51D3
    STX16 [RP1],RP0 ; ahn8_fs.c:2325      STX16 [RP1],RP0
.org 0x51D5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2326      LDXI16 RP0,[RP3+0]
.org 0x51D8
    LDI16 RP1,0x0002 ; ahn8_fs.c:2327      LDI16 RP1,2
.org 0x51DC
    ADD16 RP0,RP1 ; ahn8_fs.c:2328      ADD16 RP0,RP1
.org 0x51DE
    PUSH16 RP0 ; ahn8_fs.c:2329      PUSH16 RP0
.org 0x51E0
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2330      LDXI16 RP0,[RP3+10]
.org 0x51E3
    POP16 RP1 ; ahn8_fs.c:2331      POP16 RP1
.org 0x51E5
    STX16 [RP1],RP0 ; ahn8_fs.c:2332      STX16 [RP1],RP0
.org 0x51E7
    LDI16 RP0,0x0000 ; ahn8_fs.c:2334      LDI16 RP0,0
.org 0x51EB
    LDI16 RP1,0x000C ; ahn8_fs.c:2336      LDI16 RP1,12
.org 0x51EF
    ADD16 RP3,RP1 ; ahn8_fs.c:2337      ADD16 RP3,RP1
.org 0x51F1
    RET ; ahn8_fs.c:2338      RET
.org 0x51F2
    LDI16 RP1,0x000A ; ahn8_fs.c:2342      LDI16 RP1,10
.org 0x51F6
    SUB16 RP3,RP1 ; ahn8_fs.c:2343      SUB16 RP3,RP1
.org 0x51F8
    LDI16 RP1,0xA000 ; ahn8_fs.c:2344      LDI16 RP1,0xA000
.org 0x51FC
    CMP16 RP3,RP1 ; ahn8_fs.c:2345      CMP16 RP3,RP1
.org 0x51FE
    BHS +3 ; ahn8_fs.c:2346      BHS +3
.org 0x5200
    JMP 0x58A7 ; ahn8_fs.c:2347      JMP __frame_fault
.org 0x5203
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2348      LDS16 RP0,[SP+2]
.org 0x5206
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2349      STXI16 [RP3+0],RP0
.org 0x5209
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2351      LDXI16 RP0,[RP3+0]
.org 0x520C
    PUSH16 RP0 ; ahn8_fs.c:2352      PUSH16 RP0
.org 0x520E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2353      LDXI16 RP0,[RP3+0]
.org 0x5211
    LDX16 RP0,[RP0] ; ahn8_fs.c:2354      LDX16 RP0,[RP0]
.org 0x5213
    SHR R1 ; ahn8_fs.c:2355      SHR R1
.org 0x5215
    RCR R0 ; ahn8_fs.c:2356      RCR R0
.org 0x5217
    PUSH16 RP0 ; ahn8_fs.c:2357      PUSH16 RP0
.org 0x5219
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2358      LDXI16 RP0,[RP3+0]
.org 0x521C
    LDI16 RP1,0x0002 ; ahn8_fs.c:2359      LDI16 RP1,2
.org 0x5220
    ADD16 RP0,RP1 ; ahn8_fs.c:2360      ADD16 RP0,RP1
.org 0x5222
    LDX16 RP0,[RP0] ; ahn8_fs.c:2361      LDX16 RP0,[RP0]
.org 0x5224
    MOV R1,R0 ; ahn8_fs.c:2362      MOV R1,R0
.org 0x5226
    LDI R0,0x00 ; ahn8_fs.c:2363      LDI R0,0
.org 0x5229
    LDI R2,0x07 ; ahn8_fs.c:2364      LDI R2,7
.org 0x522C
    SHL R0 ; ahn8_fs.c:2366      SHL R0
.org 0x522E
    RCL R1 ; ahn8_fs.c:2367      RCL R1
.org 0x5230
    DEC R2 ; ahn8_fs.c:2368      DEC R2
.org 0x5232
    BNE -8 ; ahn8_fs.c:2369      BNE L_274
.org 0x5234
    MOV16 RP1,RP0 ; ahn8_fs.c:2370      MOV16 RP1,RP0
.org 0x5236
    POP16 RP0 ; ahn8_fs.c:2371      POP16 RP0
.org 0x5238
    OR R0,R2 ; ahn8_fs.c:2372      OR R0,R2
.org 0x523A
    OR R1,R3 ; ahn8_fs.c:2373      OR R1,R3
.org 0x523C
    POP16 RP1 ; ahn8_fs.c:2374      POP16 RP1
.org 0x523E
    STX16 [RP1],RP0 ; ahn8_fs.c:2375      STX16 [RP1],RP0
.org 0x5240
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2376      LDXI16 RP0,[RP3+0]
.org 0x5243
    LDI16 RP1,0x0002 ; ahn8_fs.c:2377      LDI16 RP1,2
.org 0x5247
    ADD16 RP0,RP1 ; ahn8_fs.c:2378      ADD16 RP0,RP1
.org 0x5249
    PUSH16 RP0 ; ahn8_fs.c:2379      PUSH16 RP0
.org 0x524B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2380      LDXI16 RP0,[RP3+0]
.org 0x524E
    LDI16 RP1,0x0002 ; ahn8_fs.c:2381      LDI16 RP1,2
.org 0x5252
    ADD16 RP0,RP1 ; ahn8_fs.c:2382      ADD16 RP0,RP1
.org 0x5254
    LDX16 RP0,[RP0] ; ahn8_fs.c:2383      LDX16 RP0,[RP0]
.org 0x5256
    SHR R1 ; ahn8_fs.c:2384      SHR R1
.org 0x5258
    RCR R0 ; ahn8_fs.c:2385      RCR R0
.org 0x525A
    POP16 RP1 ; ahn8_fs.c:2386      POP16 RP1
.org 0x525C
    STX16 [RP1],RP0 ; ahn8_fs.c:2387      STX16 [RP1],RP0
.org 0x525E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2389      LDI16 RP0,0
.org 0x5262
    LDI16 RP1,0x000A ; ahn8_fs.c:2391      LDI16 RP1,10
.org 0x5266
    ADD16 RP3,RP1 ; ahn8_fs.c:2392      ADD16 RP3,RP1
.org 0x5268
    RET ; ahn8_fs.c:2393      RET
.org 0x5269
    LDI16 RP1,0x000A ; ahn8_fs.c:2397      LDI16 RP1,10
.org 0x526D
    SUB16 RP3,RP1 ; ahn8_fs.c:2398      SUB16 RP3,RP1
.org 0x526F
    LDI16 RP1,0xA000 ; ahn8_fs.c:2399      LDI16 RP1,0xA000
.org 0x5273
    CMP16 RP3,RP1 ; ahn8_fs.c:2400      CMP16 RP3,RP1
.org 0x5275
    BHS +3 ; ahn8_fs.c:2401      BHS +3
.org 0x5277
    JMP 0x58A7 ; ahn8_fs.c:2402      JMP __frame_fault
.org 0x527A
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2403      LDS16 RP0,[SP+2]
.org 0x527D
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2404      STXI16 [RP3+0],RP0
.org 0x5280
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2407      LDXI16 RP0,[RP3+0]
.org 0x5283
    LDI16 RP1,0x0002 ; ahn8_fs.c:2408      LDI16 RP1,2
.org 0x5287
    ADD16 RP0,RP1 ; ahn8_fs.c:2409      ADD16 RP0,RP1
.org 0x5289
    LDX16 RP0,[RP0] ; ahn8_fs.c:2410      LDX16 RP0,[RP0]
.org 0x528B
    LDI R0,0x00 ; ahn8_fs.c:2411      LDI R0,0
.org 0x528E
    ANDI R1,0x80 ; ahn8_fs.c:2412      ANDI R1,128
.org 0x5291
    OR R0,R1 ; ahn8_fs.c:2413      OR R0,R1
.org 0x5293
    BEQ +6 ; ahn8_fs.c:2414      BEQ L_278
.org 0x5295
    LDI16 RP0,0x0001 ; ahn8_fs.c:2416      LDI16 RP0,0x0001
.org 0x5299
    JR +89 ; ahn8_fs.c:2417      JR L_275
.org 0x529B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2420      LDXI16 RP0,[RP3+0]
.org 0x529E
    LDI16 RP1,0x0002 ; ahn8_fs.c:2421      LDI16 RP1,2
.org 0x52A2
    ADD16 RP0,RP1 ; ahn8_fs.c:2422      ADD16 RP0,RP1
.org 0x52A4
    PUSH16 RP0 ; ahn8_fs.c:2423      PUSH16 RP0
.org 0x52A6
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2424      LDXI16 RP0,[RP3+0]
.org 0x52A9
    LDI16 RP1,0x0002 ; ahn8_fs.c:2425      LDI16 RP1,2
.org 0x52AD
    ADD16 RP0,RP1 ; ahn8_fs.c:2426      ADD16 RP0,RP1
.org 0x52AF
    LDX16 RP0,[RP0] ; ahn8_fs.c:2427      LDX16 RP0,[RP0]
.org 0x52B1
    SHL R0 ; ahn8_fs.c:2428      SHL R0
.org 0x52B3
    RCL R1 ; ahn8_fs.c:2429      RCL R1
.org 0x52B5
    PUSH16 RP0 ; ahn8_fs.c:2430      PUSH16 RP0
.org 0x52B7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2431      LDXI16 RP0,[RP3+0]
.org 0x52BA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2432      LDX16 RP0,[RP0]
.org 0x52BC
    MOV R0,R1 ; ahn8_fs.c:2433      MOV R0,R1
.org 0x52BE
    LDI R1,0x00 ; ahn8_fs.c:2434      LDI R1,0
.org 0x52C1
    LDI R2,0x07 ; ahn8_fs.c:2435      LDI R2,7
.org 0x52C4
    SHR R1 ; ahn8_fs.c:2437      SHR R1
.org 0x52C6
    RCR R0 ; ahn8_fs.c:2438      RCR R0
.org 0x52C8
    DEC R2 ; ahn8_fs.c:2439      DEC R2
.org 0x52CA
    BNE -8 ; ahn8_fs.c:2440      BNE L_280
.org 0x52CC
    MOV16 RP1,RP0 ; ahn8_fs.c:2441      MOV16 RP1,RP0
.org 0x52CE
    POP16 RP0 ; ahn8_fs.c:2442      POP16 RP0
.org 0x52D0
    OR R0,R2 ; ahn8_fs.c:2443      OR R0,R2
.org 0x52D2
    OR R1,R3 ; ahn8_fs.c:2444      OR R1,R3
.org 0x52D4
    POP16 RP1 ; ahn8_fs.c:2445      POP16 RP1
.org 0x52D6
    STX16 [RP1],RP0 ; ahn8_fs.c:2446      STX16 [RP1],RP0
.org 0x52D8
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2447      LDXI16 RP0,[RP3+0]
.org 0x52DB
    PUSH16 RP0 ; ahn8_fs.c:2448      PUSH16 RP0
.org 0x52DD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2449      LDXI16 RP0,[RP3+0]
.org 0x52E0
    LDX16 RP0,[RP0] ; ahn8_fs.c:2450      LDX16 RP0,[RP0]
.org 0x52E2
    SHL R0 ; ahn8_fs.c:2451      SHL R0
.org 0x52E4
    RCL R1 ; ahn8_fs.c:2452      RCL R1
.org 0x52E6
    POP16 RP1 ; ahn8_fs.c:2453      POP16 RP1
.org 0x52E8
    STX16 [RP1],RP0 ; ahn8_fs.c:2454      STX16 [RP1],RP0
.org 0x52EA
    LDI16 RP0,0x0000 ; ahn8_fs.c:2455      LDI16 RP0,0x0000
.org 0x52EE
    JR +4 ; ahn8_fs.c:2456      JR L_275
.org 0x52F0
    LDI16 RP0,0x0000 ; ahn8_fs.c:2458      LDI16 RP0,0
.org 0x52F4
    LDI16 RP1,0x000A ; ahn8_fs.c:2460      LDI16 RP1,10
.org 0x52F8
    ADD16 RP3,RP1 ; ahn8_fs.c:2461      ADD16 RP3,RP1
.org 0x52FA
    RET ; ahn8_fs.c:2462      RET
.org 0x52FB
    LDI16 RP1,0x000C ; ahn8_fs.c:2466      LDI16 RP1,12
.org 0x52FF
    SUB16 RP3,RP1 ; ahn8_fs.c:2467      SUB16 RP3,RP1
.org 0x5301
    LDI16 RP1,0xA000 ; ahn8_fs.c:2468      LDI16 RP1,0xA000
.org 0x5305
    CMP16 RP3,RP1 ; ahn8_fs.c:2469      CMP16 RP3,RP1
.org 0x5307
    BHS +3 ; ahn8_fs.c:2470      BHS +3
.org 0x5309
    JMP 0x58A7 ; ahn8_fs.c:2471      JMP __frame_fault
.org 0x530C
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2472      LDS16 RP0,[SP+2]
.org 0x530F
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2473      STXI16 [RP3+0],RP0
.org 0x5312
    LD R0,[0x85A9] ; ahn8_fs.c:2477      LD R0,[g_cache_valid_563]
.org 0x5316
    LDI R1,0x00 ; ahn8_fs.c:2478      LDI R1,0
.org 0x5319
    OR R0,R1 ; ahn8_fs.c:2479      OR R0,R1
.org 0x531B
    BEQ +28 ; ahn8_fs.c:2480      BEQ L_287
.org 0x531D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2482      LDXI16 RP0,[RP3+0]
.org 0x5320
    PUSH16 RP0 ; ahn8_fs.c:2483      PUSH16 RP0
.org 0x5322
    LDI16 RP0,0x8592 ; ahn8_fs.c:2484      LDI16 RP0,g_cache_lba_540
.org 0x5326
    PUSH16 RP0 ; ahn8_fs.c:2485      PUSH16 RP0
.org 0x5328
    CALL 0x4EB7 ; ahn8_fs.c:2486      CALL fn_eq32_60
.org 0x532B
    ADJSP +4 ; ahn8_fs.c:2487      ADJSP +4
.org 0x532D
    OR R0,R1 ; ahn8_fs.c:2488      OR R0,R1
.org 0x532F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2489      LDI16 RP0,0
.org 0x5333
    BEQ +2 ; ahn8_fs.c:2490      BEQ +2
.org 0x5335
    INC16 RP0 ; ahn8_fs.c:2491      INC16 RP0
.org 0x5337
    JR +4 ; ahn8_fs.c:2492      JR L_288
.org 0x5339
    LDI16 RP0,0x0000 ; ahn8_fs.c:2494      LDI16 RP0,0
.org 0x533D
    OR R0,R1 ; ahn8_fs.c:2496      OR R0,R1
.org 0x533F
    BEQ +6 ; ahn8_fs.c:2497      BEQ L_285
.org 0x5341
    LDI16 RP0,0x0000 ; ahn8_fs.c:2499      LDI16 RP0,0x0000
.org 0x5345
    JR +94 ; ahn8_fs.c:2500      JR L_281
.org 0x5347
    LDI16 RP0,0x0000 ; ahn8_fs.c:2503      LDI16 RP0,0x0000
.org 0x534B
    LDI R1,0x00 ; ahn8_fs.c:2504      LDI R1,0
.org 0x534E
    ST [0x85A9],R0 ; ahn8_fs.c:2505      ST [g_cache_valid_563+0],R0
.org 0x5352
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2507      LDXI16 RP0,[RP3+0]
.org 0x5355
    LDX16 RP0,[RP0] ; ahn8_fs.c:2508      LDX16 RP0,[RP0]
.org 0x5357
    PUSH16 RP0 ; ahn8_fs.c:2509      PUSH16 RP0
.org 0x5359
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2510      LDXI16 RP0,[RP3+0]
.org 0x535C
    LDI16 RP1,0x0002 ; ahn8_fs.c:2511      LDI16 RP1,2
.org 0x5360
    ADD16 RP0,RP1 ; ahn8_fs.c:2512      ADD16 RP0,RP1
.org 0x5362
    LDX16 RP0,[RP0] ; ahn8_fs.c:2513      LDX16 RP0,[RP0]
.org 0x5364
    PUSH16 RP0 ; ahn8_fs.c:2514      PUSH16 RP0
.org 0x5366
    LDI16 RP0,0x8376 ; ahn8_fs.c:2515      LDI16 RP0,g_sector_0
.org 0x536A
    PUSH16 RP0 ; ahn8_fs.c:2516      PUSH16 RP0
.org 0x536C
    CALL 0x0FA6 ; ahn8_fs.c:2517      CALL c_61686E385F73645F72656164
.org 0x536F
    ADJSP +6 ; ahn8_fs.c:2518      ADJSP +6
.org 0x5371
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2519      STXI16 [RP3+2],RP0
.org 0x5374
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2521      LDXI16 RP0,[RP3+2]
.org 0x5377
    OR R0,R1 ; ahn8_fs.c:2522      OR R0,R1
.org 0x5379
    BEQ +5 ; ahn8_fs.c:2523      BEQ L_289
.org 0x537B
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2525      LDXI16 RP0,[RP3+2]
.org 0x537E
    JR +37 ; ahn8_fs.c:2526      JR L_281
.org 0x5380
    LDI16 RP0,0x8592 ; ahn8_fs.c:2529      LDI16 RP0,g_cache_lba_540
.org 0x5384
    PUSH16 RP0 ; ahn8_fs.c:2530      PUSH16 RP0
.org 0x5386
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2531      LDXI16 RP0,[RP3+0]
.org 0x5389
    PUSH16 RP0 ; ahn8_fs.c:2532      PUSH16 RP0
.org 0x538B
    CALL 0x4E67 ; ahn8_fs.c:2533      CALL fn_copy32_59
.org 0x538E
    ADJSP +4 ; ahn8_fs.c:2534      ADJSP +4
.org 0x5390
    LDI16 RP0,0x0001 ; ahn8_fs.c:2535      LDI16 RP0,0x0001
.org 0x5394
    LDI R1,0x00 ; ahn8_fs.c:2536      LDI R1,0
.org 0x5397
    ST [0x85A9],R0 ; ahn8_fs.c:2537      ST [g_cache_valid_563+0],R0
.org 0x539B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2538      LDI16 RP0,0x0000
.org 0x539F
    JR +4 ; ahn8_fs.c:2539      JR L_281
.org 0x53A1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2541      LDI16 RP0,0
.org 0x53A5
    LDI16 RP1,0x000C ; ahn8_fs.c:2543      LDI16 RP1,12
.org 0x53A9
    ADD16 RP3,RP1 ; ahn8_fs.c:2544      ADD16 RP3,RP1
.org 0x53AB
    RET ; ahn8_fs.c:2545      RET
.org 0x53AC
    LDI16 RP1,0x000A ; ahn8_fs.c:2549      LDI16 RP1,10
.org 0x53B0
    SUB16 RP3,RP1 ; ahn8_fs.c:2550      SUB16 RP3,RP1
.org 0x53B2
    LDI16 RP1,0xA000 ; ahn8_fs.c:2551      LDI16 RP1,0xA000
.org 0x53B6
    CMP16 RP3,RP1 ; ahn8_fs.c:2552      CMP16 RP3,RP1
.org 0x53B8
    BHS +3 ; ahn8_fs.c:2553      BHS +3
.org 0x53BA
    JMP 0x58A7 ; ahn8_fs.c:2554      JMP __frame_fault
.org 0x53BD
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2555      LDS16 RP0,[SP+2]
.org 0x53C0
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2556      STXI16 [RP3+0],RP0
.org 0x53C3
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2559      LDXI16 RP0,[RP3+0]
.org 0x53C6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2560      LDI16 RP1,2
.org 0x53CA
    ADD16 RP0,RP1 ; ahn8_fs.c:2561      ADD16 RP0,RP1
.org 0x53CC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2562      LDX16 RP0,[RP0]
.org 0x53CE
    OR R0,R1 ; ahn8_fs.c:2563      OR R0,R1
.org 0x53D0
    BNE +33 ; ahn8_fs.c:2564      BNE L_296
.org 0x53D2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2566      LDXI16 RP0,[RP3+0]
.org 0x53D5
    LDX16 RP0,[RP0] ; ahn8_fs.c:2567      LDX16 RP0,[RP0]
.org 0x53D7
    LDI16 RP1,0x0002 ; ahn8_fs.c:2568      LDI16 RP1,0x0002
.org 0x53DB
    CMP16 RP0,RP1 ; ahn8_fs.c:2569      CMP16 RP0,RP1
.org 0x53DD
    LDI16 RP0,0x0001 ; ahn8_fs.c:2570      LDI16 RP0,1
.org 0x53E1
    BLO +4 ; ahn8_fs.c:2571      BLO +4
.org 0x53E3
    LDI16 RP0,0x0000 ; ahn8_fs.c:2572      LDI16 RP0,0
.org 0x53E7
    OR R0,R1 ; ahn8_fs.c:2573      OR R0,R1
.org 0x53E9
    LDI16 RP0,0x0000 ; ahn8_fs.c:2574      LDI16 RP0,0
.org 0x53ED
    BEQ +2 ; ahn8_fs.c:2575      BEQ +2
.org 0x53EF
    INC16 RP0 ; ahn8_fs.c:2576      INC16 RP0
.org 0x53F1
    JR +4 ; ahn8_fs.c:2577      JR L_297
.org 0x53F3
    LDI16 RP0,0x0000 ; ahn8_fs.c:2579      LDI16 RP0,0
.org 0x53F7
    OR R0,R1 ; ahn8_fs.c:2581      OR R0,R1
.org 0x53F9
    BEQ +6 ; ahn8_fs.c:2582      BEQ L_294
.org 0x53FB
    LDI16 RP0,0x0000 ; ahn8_fs.c:2584      LDI16 RP0,0x0000
.org 0x53FF
    JR +57 ; ahn8_fs.c:2585      JR L_291
.org 0x5401
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2588      LDXI16 RP0,[RP3+0]
.org 0x5404
    LDI16 RP1,0x0002 ; ahn8_fs.c:2589      LDI16 RP1,2
.org 0x5408
    ADD16 RP0,RP1 ; ahn8_fs.c:2590      ADD16 RP0,RP1
.org 0x540A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2591      LDX16 RP0,[RP0]
.org 0x540C
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:2592      LDI16 RP1,0x0FF0
.org 0x5410
    CMP16 RP0,RP1 ; ahn8_fs.c:2593      CMP16 RP0,RP1
.org 0x5412
    BLO +6 ; ahn8_fs.c:2594      BLO L_298
.org 0x5414
    LDI16 RP0,0x0000 ; ahn8_fs.c:2596      LDI16 RP0,0x0000
.org 0x5418
    JR +32 ; ahn8_fs.c:2597      JR L_291
.org 0x541A
    LDI16 RP0,0x858A ; ahn8_fs.c:2600      LDI16 RP0,g_last_cluster_532
.org 0x541E
    PUSH16 RP0 ; ahn8_fs.c:2601      PUSH16 RP0
.org 0x5420
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2602      LDXI16 RP0,[RP3+0]
.org 0x5423
    PUSH16 RP0 ; ahn8_fs.c:2603      PUSH16 RP0
.org 0x5425
    CALL 0x4F2D ; ahn8_fs.c:2604      CALL fn_lt32_61
.org 0x5428
    ADJSP +4 ; ahn8_fs.c:2605      ADJSP +4
.org 0x542A
    OR R0,R1 ; ahn8_fs.c:2606      OR R0,R1
.org 0x542C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2607      LDI16 RP0,0
.org 0x5430
    BNE +2 ; ahn8_fs.c:2608      BNE +2
.org 0x5432
    INC16 RP0 ; ahn8_fs.c:2609      INC16 RP0
.org 0x5434
    JR +4 ; ahn8_fs.c:2610      JR L_291
.org 0x5436
    LDI16 RP0,0x0000 ; ahn8_fs.c:2612      LDI16 RP0,0
.org 0x543A
    LDI16 RP1,0x000A ; ahn8_fs.c:2614      LDI16 RP1,10
.org 0x543E
    ADD16 RP3,RP1 ; ahn8_fs.c:2615      ADD16 RP3,RP1
.org 0x5440
    RET ; ahn8_fs.c:2616      RET
.org 0x5441
    LDI16 RP1,0x000C ; ahn8_fs.c:2620      LDI16 RP1,12
.org 0x5445
    SUB16 RP3,RP1 ; ahn8_fs.c:2621      SUB16 RP3,RP1
.org 0x5447
    LDI16 RP1,0xA000 ; ahn8_fs.c:2622      LDI16 RP1,0xA000
.org 0x544B
    CMP16 RP3,RP1 ; ahn8_fs.c:2623      CMP16 RP3,RP1
.org 0x544D
    BHS +3 ; ahn8_fs.c:2624      BHS +3
.org 0x544F
    JMP 0x58A7 ; ahn8_fs.c:2625      JMP __frame_fault
.org 0x5452
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2626      LDS16 RP0,[SP+2]
.org 0x5455
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2627      STXI16 [RP3+0],RP0
.org 0x5458
    LDI16 RP0,0x8596 ; ahn8_fs.c:2633      LDI16 RP0,g_current_544
.org 0x545C
    PUSH16 RP0 ; ahn8_fs.c:2634      PUSH16 RP0
.org 0x545E
    CALL 0x53AC ; ahn8_fs.c:2635      CALL fn_legal_cluster_68
.org 0x5461
    ADJSP +2 ; ahn8_fs.c:2636      ADJSP +2
.org 0x5463
    OR R0,R1 ; ahn8_fs.c:2637      OR R0,R1
.org 0x5465
    LDI16 RP0,0x0000 ; ahn8_fs.c:2638      LDI16 RP0,0
.org 0x5469
    BNE +2 ; ahn8_fs.c:2639      BNE +2
.org 0x546B
    INC16 RP0 ; ahn8_fs.c:2640      INC16 RP0
.org 0x546D
    OR R0,R1 ; ahn8_fs.c:2641      OR R0,R1
.org 0x546F
    BEQ +7 ; ahn8_fs.c:2642      BEQ L_306
.org 0x5471
    LDI16 RP0,0x0102 ; ahn8_fs.c:2644      LDI16 RP0,0x0102
.org 0x5475
    JMP 0x5560 ; ahn8_fs.c:2645      JMP L_300
.org 0x5478
    LDI16 RP0,0x0006 ; ahn8_fs.c:2648      LDI16 RP0,6
.org 0x547C
    ADD16 RP0,RP3 ; ahn8_fs.c:2649      ADD16 RP0,RP3
.org 0x547E
    PUSH16 RP0 ; ahn8_fs.c:2650      PUSH16 RP0
.org 0x5480
    LDI16 RP0,0x0002 ; ahn8_fs.c:2651      LDI16 RP0,0x0002
.org 0x5484
    PUSH16 RP0 ; ahn8_fs.c:2652      PUSH16 RP0
.org 0x5486
    LDI16 RP0,0x0000 ; ahn8_fs.c:2653      LDI16 RP0,0x0000
.org 0x548A
    PUSH16 RP0 ; ahn8_fs.c:2654      PUSH16 RP0
.org 0x548C
    CALL 0x4E1B ; ahn8_fs.c:2655      CALL fn_set32_58
.org 0x548F
    ADJSP +6 ; ahn8_fs.c:2656      ADJSP +6
.org 0x5491
    LDI16 RP0,0x0002 ; ahn8_fs.c:2657      LDI16 RP0,2
.org 0x5495
    ADD16 RP0,RP3 ; ahn8_fs.c:2658      ADD16 RP0,RP3
.org 0x5497
    PUSH16 RP0 ; ahn8_fs.c:2659      PUSH16 RP0
.org 0x5499
    LDI16 RP0,0x8596 ; ahn8_fs.c:2660      LDI16 RP0,g_current_544
.org 0x549D
    PUSH16 RP0 ; ahn8_fs.c:2661      PUSH16 RP0
.org 0x549F
    LDI16 RP0,0x0006 ; ahn8_fs.c:2662      LDI16 RP0,6
.org 0x54A3
    ADD16 RP0,RP3 ; ahn8_fs.c:2663      ADD16 RP0,RP3
.org 0x54A5
    PUSH16 RP0 ; ahn8_fs.c:2664      PUSH16 RP0
.org 0x54A7
    CALL 0x514C ; ahn8_fs.c:2665      CALL fn_sub32_64
.org 0x54AA
    ADJSP +6 ; ahn8_fs.c:2666      ADJSP +6
.org 0x54AC
    LD16 RP0,[0x859E] ; ahn8_fs.c:2668      LD16 RP0,[g_spc_552]
.org 0x54B0
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2669      STXI16 [RP3+10],RP0
.org 0x54B3
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2671      LDXI16 RP0,[RP3+10]
.org 0x54B6
    LDI16 RP1,0x0001 ; ahn8_fs.c:2672      LDI16 RP1,0x0001
.org 0x54BA
    CMP16 RP0,RP1 ; ahn8_fs.c:2673      CMP16 RP0,RP1
.org 0x54BC
    BLS +36 ; ahn8_fs.c:2674      BLS L_311
.org 0x54BE
    LDI16 RP0,0x0002 ; ahn8_fs.c:2676      LDI16 RP0,2
.org 0x54C2
    ADD16 RP0,RP3 ; ahn8_fs.c:2677      ADD16 RP0,RP3
.org 0x54C4
    PUSH16 RP0 ; ahn8_fs.c:2678      PUSH16 RP0
.org 0x54C6
    CALL 0x5269 ; ahn8_fs.c:2679      CALL fn_shl32_66
.org 0x54C9
    ADJSP +2 ; ahn8_fs.c:2680      ADJSP +2
.org 0x54CB
    OR R0,R1 ; ahn8_fs.c:2681      OR R0,R1
.org 0x54CD
    BEQ +7 ; ahn8_fs.c:2682      BEQ L_312
.org 0x54CF
    LDI16 RP0,0x0102 ; ahn8_fs.c:2684      LDI16 RP0,0x0102
.org 0x54D3
    JMP 0x5560 ; ahn8_fs.c:2685      JMP L_300
.org 0x54D6
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2688      LDXI16 RP0,[RP3+10]
.org 0x54D9
    SHR R1 ; ahn8_fs.c:2689      SHR R1
.org 0x54DB
    RCR R0 ; ahn8_fs.c:2690      RCR R0
.org 0x54DD
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2691      STXI16 [RP3+10],RP0
.org 0x54E0
    JR -47 ; ahn8_fs.c:2692      JR L_309
.org 0x54E2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2696      LDXI16 RP0,[RP3+0]
.org 0x54E5
    PUSH16 RP0 ; ahn8_fs.c:2697      PUSH16 RP0
.org 0x54E7
    LDI16 RP0,0x8586 ; ahn8_fs.c:2698      LDI16 RP0,g_data_start_528
.org 0x54EB
    PUSH16 RP0 ; ahn8_fs.c:2699      PUSH16 RP0
.org 0x54ED
    LDI16 RP0,0x0002 ; ahn8_fs.c:2700      LDI16 RP0,2
.org 0x54F1
    ADD16 RP0,RP3 ; ahn8_fs.c:2701      ADD16 RP0,RP3
.org 0x54F3
    PUSH16 RP0 ; ahn8_fs.c:2702      PUSH16 RP0
.org 0x54F5
    CALL 0x4FBD ; ahn8_fs.c:2703      CALL fn_add32_62
.org 0x54F8
    ADJSP +6 ; ahn8_fs.c:2704      ADJSP +6
.org 0x54FA
    OR R0,R1 ; ahn8_fs.c:2705      OR R0,R1
.org 0x54FC
    BNE +28 ; ahn8_fs.c:2706      BNE L_318
.org 0x54FE
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2708      LDXI16 RP0,[RP3+0]
.org 0x5501
    PUSH16 RP0 ; ahn8_fs.c:2709      PUSH16 RP0
.org 0x5503
    LD16 RP0,[0x85A2] ; ahn8_fs.c:2710      LD16 RP0,[g_within_556]
.org 0x5507
    PUSH16 RP0 ; ahn8_fs.c:2711      PUSH16 RP0
.org 0x5509
    CALL 0x50BE ; ahn8_fs.c:2712      CALL fn_add16_63
.org 0x550C
    ADJSP +4 ; ahn8_fs.c:2713      ADJSP +4
.org 0x550E
    OR R0,R1 ; ahn8_fs.c:2714      OR R0,R1
.org 0x5510
    LDI16 RP0,0x0000 ; ahn8_fs.c:2715      LDI16 RP0,0
.org 0x5514
    BEQ +2 ; ahn8_fs.c:2716      BEQ +2
.org 0x5516
    INC16 RP0 ; ahn8_fs.c:2717      INC16 RP0
.org 0x5518
    JR +4 ; ahn8_fs.c:2718      JR L_319
.org 0x551A
    LDI16 RP0,0x0001 ; ahn8_fs.c:2720      LDI16 RP0,1
.org 0x551E
    OR R0,R1 ; ahn8_fs.c:2722      OR R0,R1
.org 0x5520
    BNE +38 ; ahn8_fs.c:2723      BNE L_316
.org 0x5522
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2725      LDXI16 RP0,[RP3+0]
.org 0x5525
    PUSH16 RP0 ; ahn8_fs.c:2726      PUSH16 RP0
.org 0x5527
    LDI16 RP0,0x857A ; ahn8_fs.c:2727      LDI16 RP0,g_volume_end_516
.org 0x552B
    PUSH16 RP0 ; ahn8_fs.c:2728      PUSH16 RP0
.org 0x552D
    CALL 0x4F2D ; ahn8_fs.c:2729      CALL fn_lt32_61
.org 0x5530
    ADJSP +4 ; ahn8_fs.c:2730      ADJSP +4
.org 0x5532
    OR R0,R1 ; ahn8_fs.c:2731      OR R0,R1
.org 0x5534
    LDI16 RP0,0x0000 ; ahn8_fs.c:2732      LDI16 RP0,0
.org 0x5538
    BNE +2 ; ahn8_fs.c:2733      BNE +2
.org 0x553A
    INC16 RP0 ; ahn8_fs.c:2734      INC16 RP0
.org 0x553C
    OR R0,R1 ; ahn8_fs.c:2735      OR R0,R1
.org 0x553E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2736      LDI16 RP0,0
.org 0x5542
    BEQ +2 ; ahn8_fs.c:2737      BEQ +2
.org 0x5544
    INC16 RP0 ; ahn8_fs.c:2738      INC16 RP0
.org 0x5546
    JR +4 ; ahn8_fs.c:2739      JR L_317
.org 0x5548
    LDI16 RP0,0x0001 ; ahn8_fs.c:2741      LDI16 RP0,1
.org 0x554C
    OR R0,R1 ; ahn8_fs.c:2743      OR R0,R1
.org 0x554E
    BEQ +6 ; ahn8_fs.c:2744      BEQ L_314
.org 0x5550
    LDI16 RP0,0x0102 ; ahn8_fs.c:2746      LDI16 RP0,0x0102
.org 0x5554
    JR +10 ; ahn8_fs.c:2747      JR L_300
.org 0x5556
    LDI16 RP0,0x0000 ; ahn8_fs.c:2750      LDI16 RP0,0x0000
.org 0x555A
    JR +4 ; ahn8_fs.c:2751      JR L_300
.org 0x555C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2753      LDI16 RP0,0
.org 0x5560
    LDI16 RP1,0x000C ; ahn8_fs.c:2755      LDI16 RP1,12
.org 0x5564
    ADD16 RP3,RP1 ; ahn8_fs.c:2756      ADD16 RP3,RP1
.org 0x5566
    RET ; ahn8_fs.c:2757      RET
.org 0x5567
    LDI16 RP1,0x000C ; ahn8_fs.c:2761      LDI16 RP1,12
.org 0x556B
    SUB16 RP3,RP1 ; ahn8_fs.c:2762      SUB16 RP3,RP1
.org 0x556D
    LDI16 RP1,0xA000 ; ahn8_fs.c:2763      LDI16 RP1,0xA000
.org 0x5571
    CMP16 RP3,RP1 ; ahn8_fs.c:2764      CMP16 RP3,RP1
.org 0x5573
    BHS +3 ; ahn8_fs.c:2765      BHS +3
.org 0x5575
    JMP 0x58A7 ; ahn8_fs.c:2766      JMP __frame_fault
.org 0x5578
    LDI16 RP0,0x8596 ; ahn8_fs.c:2773      LDI16 RP0,g_current_544
.org 0x557C
    PUSH16 RP0 ; ahn8_fs.c:2774      PUSH16 RP0
.org 0x557E
    CALL 0x53AC ; ahn8_fs.c:2775      CALL fn_legal_cluster_68
.org 0x5581
    ADJSP +2 ; ahn8_fs.c:2776      ADJSP +2
.org 0x5583
    OR R0,R1 ; ahn8_fs.c:2777      OR R0,R1
.org 0x5585
    LDI16 RP0,0x0000 ; ahn8_fs.c:2778      LDI16 RP0,0
.org 0x5589
    BNE +2 ; ahn8_fs.c:2779      BNE +2
.org 0x558B
    INC16 RP0 ; ahn8_fs.c:2780      INC16 RP0
.org 0x558D
    OR R0,R1 ; ahn8_fs.c:2781      OR R0,R1
.org 0x558F
    BEQ +7 ; ahn8_fs.c:2782      BEQ L_327
.org 0x5591
    LDI16 RP0,0x0102 ; ahn8_fs.c:2784      LDI16 RP0,0x0102
.org 0x5595
    JMP 0x577B ; ahn8_fs.c:2785      JMP L_320
.org 0x5598
    LDI16 RP0,0x8596 ; ahn8_fs.c:2788      LDI16 RP0,g_current_544
.org 0x559C
    LDX16 RP0,[RP0] ; ahn8_fs.c:2789      LDX16 RP0,[RP0]
.org 0x559E
    ANDI R0,0x7F ; ahn8_fs.c:2790      ANDI R0,127
.org 0x55A1
    LDI R1,0x00 ; ahn8_fs.c:2791      LDI R1,0
.org 0x55A4
    SHL R0 ; ahn8_fs.c:2792      SHL R0
.org 0x55A6
    RCL R1 ; ahn8_fs.c:2793      RCL R1
.org 0x55A8
    SHL R0 ; ahn8_fs.c:2794      SHL R0
.org 0x55AA
    RCL R1 ; ahn8_fs.c:2795      RCL R1
.org 0x55AC
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2796      STXI16 [RP3+8],RP0
.org 0x55AF
    MOV16 RP0,RP3 ; ahn8_fs.c:2798      MOV16 RP0,RP3
.org 0x55B1
    PUSH16 RP0 ; ahn8_fs.c:2799      PUSH16 RP0
.org 0x55B3
    LDI16 RP0,0x8596 ; ahn8_fs.c:2800      LDI16 RP0,g_current_544
.org 0x55B7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2801      LDX16 RP0,[RP0]
.org 0x55B9
    LDI R2,0x07 ; ahn8_fs.c:2802      LDI R2,7
.org 0x55BC
    SHR R1 ; ahn8_fs.c:2804      SHR R1
.org 0x55BE
    RCR R0 ; ahn8_fs.c:2805      RCR R0
.org 0x55C0
    DEC R2 ; ahn8_fs.c:2806      DEC R2
.org 0x55C2
    BNE -8 ; ahn8_fs.c:2807      BNE L_329
.org 0x55C4
    PUSH16 RP0 ; ahn8_fs.c:2808      PUSH16 RP0
.org 0x55C6
    LDI16 RP0,0x8596 ; ahn8_fs.c:2809      LDI16 RP0,g_current_544
.org 0x55CA
    LDI16 RP1,0x0002 ; ahn8_fs.c:2810      LDI16 RP1,2
.org 0x55CE
    ADD16 RP0,RP1 ; ahn8_fs.c:2811      ADD16 RP0,RP1
.org 0x55D0
    LDX16 RP0,[RP0] ; ahn8_fs.c:2812      LDX16 RP0,[RP0]
.org 0x55D2
    MOV R1,R0 ; ahn8_fs.c:2813      MOV R1,R0
.org 0x55D4
    LDI R0,0x00 ; ahn8_fs.c:2814      LDI R0,0
.org 0x55D7
    SHL R0 ; ahn8_fs.c:2815      SHL R0
.org 0x55D9
    RCL R1 ; ahn8_fs.c:2816      RCL R1
.org 0x55DB
    MOV16 RP1,RP0 ; ahn8_fs.c:2817      MOV16 RP1,RP0
.org 0x55DD
    POP16 RP0 ; ahn8_fs.c:2818      POP16 RP0
.org 0x55DF
    OR R0,R2 ; ahn8_fs.c:2819      OR R0,R2
.org 0x55E1
    OR R1,R3 ; ahn8_fs.c:2820      OR R1,R3
.org 0x55E3
    POP16 RP1 ; ahn8_fs.c:2821      POP16 RP1
.org 0x55E5
    STX16 [RP1],RP0 ; ahn8_fs.c:2822      STX16 [RP1],RP0
.org 0x55E7
    MOV16 RP0,RP3 ; ahn8_fs.c:2823      MOV16 RP0,RP3
.org 0x55E9
    LDI16 RP1,0x0002 ; ahn8_fs.c:2824      LDI16 RP1,2
.org 0x55ED
    ADD16 RP0,RP1 ; ahn8_fs.c:2825      ADD16 RP0,RP1
.org 0x55EF
    PUSH16 RP0 ; ahn8_fs.c:2826      PUSH16 RP0
.org 0x55F1
    LDI16 RP0,0x8596 ; ahn8_fs.c:2827      LDI16 RP0,g_current_544
.org 0x55F5
    LDI16 RP1,0x0002 ; ahn8_fs.c:2828      LDI16 RP1,2
.org 0x55F9
    ADD16 RP0,RP1 ; ahn8_fs.c:2829      ADD16 RP0,RP1
.org 0x55FB
    LDX16 RP0,[RP0] ; ahn8_fs.c:2830      LDX16 RP0,[RP0]
.org 0x55FD
    LDI R2,0x07 ; ahn8_fs.c:2831      LDI R2,7
.org 0x5600
    SHR R1 ; ahn8_fs.c:2833      SHR R1
.org 0x5602
    RCR R0 ; ahn8_fs.c:2834      RCR R0
.org 0x5604
    DEC R2 ; ahn8_fs.c:2835      DEC R2
.org 0x5606
    BNE -8 ; ahn8_fs.c:2836      BNE L_330
.org 0x5608
    POP16 RP1 ; ahn8_fs.c:2837      POP16 RP1
.org 0x560A
    STX16 [RP1],RP0 ; ahn8_fs.c:2838      STX16 [RP1],RP0
.org 0x560C
    MOV16 RP0,RP3 ; ahn8_fs.c:2840      MOV16 RP0,RP3
.org 0x560E
    PUSH16 RP0 ; ahn8_fs.c:2841      PUSH16 RP0
.org 0x5610
    LDI16 RP0,0x8582 ; ahn8_fs.c:2842      LDI16 RP0,g_fat_size_524
.org 0x5614
    PUSH16 RP0 ; ahn8_fs.c:2843      PUSH16 RP0
.org 0x5616
    CALL 0x4F2D ; ahn8_fs.c:2844      CALL fn_lt32_61
.org 0x5619
    ADJSP +4 ; ahn8_fs.c:2845      ADJSP +4
.org 0x561B
    OR R0,R1 ; ahn8_fs.c:2846      OR R0,R1
.org 0x561D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2847      LDI16 RP0,0
.org 0x5621
    BNE +2 ; ahn8_fs.c:2848      BNE +2
.org 0x5623
    INC16 RP0 ; ahn8_fs.c:2849      INC16 RP0
.org 0x5625
    OR R0,R1 ; ahn8_fs.c:2850      OR R0,R1
.org 0x5627
    BNE +31 ; ahn8_fs.c:2851      BNE L_333
.org 0x5629
    MOV16 RP0,RP3 ; ahn8_fs.c:2853      MOV16 RP0,RP3
.org 0x562B
    PUSH16 RP0 ; ahn8_fs.c:2854      PUSH16 RP0
.org 0x562D
    LDI16 RP0,0x857E ; ahn8_fs.c:2855      LDI16 RP0,g_fat_start_520
.org 0x5631
    PUSH16 RP0 ; ahn8_fs.c:2856      PUSH16 RP0
.org 0x5633
    MOV16 RP0,RP3 ; ahn8_fs.c:2857      MOV16 RP0,RP3
.org 0x5635
    PUSH16 RP0 ; ahn8_fs.c:2858      PUSH16 RP0
.org 0x5637
    CALL 0x4FBD ; ahn8_fs.c:2859      CALL fn_add32_62
.org 0x563A
    ADJSP +6 ; ahn8_fs.c:2860      ADJSP +6
.org 0x563C
    OR R0,R1 ; ahn8_fs.c:2861      OR R0,R1
.org 0x563E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2862      LDI16 RP0,0
.org 0x5642
    BEQ +2 ; ahn8_fs.c:2863      BEQ +2
.org 0x5644
    INC16 RP0 ; ahn8_fs.c:2864      INC16 RP0
.org 0x5646
    JR +4 ; ahn8_fs.c:2865      JR L_334
.org 0x5648
    LDI16 RP0,0x0001 ; ahn8_fs.c:2867      LDI16 RP0,1
.org 0x564C
    OR R0,R1 ; ahn8_fs.c:2869      OR R0,R1
.org 0x564E
    BEQ +7 ; ahn8_fs.c:2870      BEQ L_331
.org 0x5650
    LDI16 RP0,0x0102 ; ahn8_fs.c:2872      LDI16 RP0,0x0102
.org 0x5654
    JMP 0x577B ; ahn8_fs.c:2873      JMP L_320
.org 0x5657
    MOV16 RP0,RP3 ; ahn8_fs.c:2876      MOV16 RP0,RP3
.org 0x5659
    PUSH16 RP0 ; ahn8_fs.c:2877      PUSH16 RP0
.org 0x565B
    CALL 0x52FB ; ahn8_fs.c:2878      CALL fn_block_67
.org 0x565E
    ADJSP +2 ; ahn8_fs.c:2879      ADJSP +2
.org 0x5660
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2880      STXI16 [RP3+10],RP0
.org 0x5663
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2881      LDXI16 RP0,[RP3+10]
.org 0x5666
    OR R0,R1 ; ahn8_fs.c:2882      OR R0,R1
.org 0x5668
    BEQ +6 ; ahn8_fs.c:2883      BEQ L_335
.org 0x566A
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2885      LDXI16 RP0,[RP3+10]
.org 0x566D
    JMP 0x577B ; ahn8_fs.c:2886      JMP L_320
.org 0x5670
    LDI16 RP0,0x0004 ; ahn8_fs.c:2889      LDI16 RP0,4
.org 0x5674
    ADD16 RP0,RP3 ; ahn8_fs.c:2890      ADD16 RP0,RP3
.org 0x5676
    PUSH16 RP0 ; ahn8_fs.c:2891      PUSH16 RP0
.org 0x5678
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2892      LDXI16 RP0,[RP3+8]
.org 0x567B
    PUSH16 RP0 ; ahn8_fs.c:2893      PUSH16 RP0
.org 0x567D
    CALL 0x4DC3 ; ahn8_fs.c:2894      CALL fn_read32_57
.org 0x5680
    ADJSP +4 ; ahn8_fs.c:2895      ADJSP +4
.org 0x5682
    LDI16 RP0,0x0004 ; ahn8_fs.c:2896      LDI16 RP0,4
.org 0x5686
    ADD16 RP0,RP3 ; ahn8_fs.c:2897      ADD16 RP0,RP3
.org 0x5688
    LDI16 RP1,0x0002 ; ahn8_fs.c:2898      LDI16 RP1,2
.org 0x568C
    ADD16 RP0,RP1 ; ahn8_fs.c:2899      ADD16 RP0,RP1
.org 0x568E
    PUSH16 RP0 ; ahn8_fs.c:2900      PUSH16 RP0
.org 0x5690
    LDI16 RP0,0x0004 ; ahn8_fs.c:2901      LDI16 RP0,4
.org 0x5694
    ADD16 RP0,RP3 ; ahn8_fs.c:2902      ADD16 RP0,RP3
.org 0x5696
    LDI16 RP1,0x0002 ; ahn8_fs.c:2903      LDI16 RP1,2
.org 0x569A
    ADD16 RP0,RP1 ; ahn8_fs.c:2904      ADD16 RP0,RP1
.org 0x569C
    LDX16 RP0,[RP0] ; ahn8_fs.c:2905      LDX16 RP0,[RP0]
.org 0x569E
    ANDI R1,0x0F ; ahn8_fs.c:2906      ANDI R1,15
.org 0x56A1
    POP16 RP1 ; ahn8_fs.c:2907      POP16 RP1
.org 0x56A3
    STX16 [RP1],RP0 ; ahn8_fs.c:2908      STX16 [RP1],RP0
.org 0x56A5
    LDI16 RP0,0x0004 ; ahn8_fs.c:2910      LDI16 RP0,4
.org 0x56A9
    ADD16 RP0,RP3 ; ahn8_fs.c:2911      ADD16 RP0,RP3
.org 0x56AB
    LDI16 RP1,0x0002 ; ahn8_fs.c:2912      LDI16 RP1,2
.org 0x56AF
    ADD16 RP0,RP1 ; ahn8_fs.c:2913      ADD16 RP0,RP1
.org 0x56B1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2914      LDX16 RP0,[RP0]
.org 0x56B3
    LDI16 RP1,0x0FFF ; ahn8_fs.c:2915      LDI16 RP1,0x0FFF
.org 0x56B7
    CMP16 RP0,RP1 ; ahn8_fs.c:2916      CMP16 RP0,RP1
.org 0x56B9
    BNE +36 ; ahn8_fs.c:2917      BNE L_339
.org 0x56BB
    LDI16 RP0,0x0004 ; ahn8_fs.c:2919      LDI16 RP0,4
.org 0x56BF
    ADD16 RP0,RP3 ; ahn8_fs.c:2920      ADD16 RP0,RP3
.org 0x56C1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2921      LDX16 RP0,[RP0]
.org 0x56C3
    LDI16 RP1,0xFFF8 ; ahn8_fs.c:2922      LDI16 RP1,0xFFF8
.org 0x56C7
    CMP16 RP0,RP1 ; ahn8_fs.c:2923      CMP16 RP0,RP1
.org 0x56C9
    LDI16 RP0,0x0001 ; ahn8_fs.c:2924      LDI16 RP0,1
.org 0x56CD
    BHS +4 ; ahn8_fs.c:2925      BHS +4
.org 0x56CF
    LDI16 RP0,0x0000 ; ahn8_fs.c:2926      LDI16 RP0,0
.org 0x56D3
    OR R0,R1 ; ahn8_fs.c:2927      OR R0,R1
.org 0x56D5
    LDI16 RP0,0x0000 ; ahn8_fs.c:2928      LDI16 RP0,0
.org 0x56D9
    BEQ +2 ; ahn8_fs.c:2929      BEQ +2
.org 0x56DB
    INC16 RP0 ; ahn8_fs.c:2930      INC16 RP0
.org 0x56DD
    JR +4 ; ahn8_fs.c:2931      JR L_340
.org 0x56DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:2933      LDI16 RP0,0
.org 0x56E3
    OR R0,R1 ; ahn8_fs.c:2935      OR R0,R1
.org 0x56E5
    BEQ +7 ; ahn8_fs.c:2936      BEQ L_337
.org 0x56E7
    LDI16 RP0,0x0100 ; ahn8_fs.c:2938      LDI16 RP0,0x0100
.org 0x56EB
    JMP 0x577B ; ahn8_fs.c:2939      JMP L_320
.org 0x56EE
    LDI16 RP0,0x0004 ; ahn8_fs.c:2942      LDI16 RP0,4
.org 0x56F2
    ADD16 RP0,RP3 ; ahn8_fs.c:2943      ADD16 RP0,RP3
.org 0x56F4
    PUSH16 RP0 ; ahn8_fs.c:2944      PUSH16 RP0
.org 0x56F6
    CALL 0x53AC ; ahn8_fs.c:2945      CALL fn_legal_cluster_68
.org 0x56F9
    ADJSP +2 ; ahn8_fs.c:2946      ADJSP +2
.org 0x56FB
    OR R0,R1 ; ahn8_fs.c:2947      OR R0,R1
.org 0x56FD
    LDI16 RP0,0x0000 ; ahn8_fs.c:2948      LDI16 RP0,0
.org 0x5701
    BNE +2 ; ahn8_fs.c:2949      BNE +2
.org 0x5703
    INC16 RP0 ; ahn8_fs.c:2950      INC16 RP0
.org 0x5705
    OR R0,R1 ; ahn8_fs.c:2951      OR R0,R1
.org 0x5707
    BNE +31 ; ahn8_fs.c:2952      BNE L_343
.org 0x5709
    LDI16 RP0,0x0004 ; ahn8_fs.c:2954      LDI16 RP0,4
.org 0x570D
    ADD16 RP0,RP3 ; ahn8_fs.c:2955      ADD16 RP0,RP3
.org 0x570F
    PUSH16 RP0 ; ahn8_fs.c:2956      PUSH16 RP0
.org 0x5711
    LDI16 RP0,0x8596 ; ahn8_fs.c:2957      LDI16 RP0,g_current_544
.org 0x5715
    PUSH16 RP0 ; ahn8_fs.c:2958      PUSH16 RP0
.org 0x5717
    CALL 0x4EB7 ; ahn8_fs.c:2959      CALL fn_eq32_60
.org 0x571A
    ADJSP +4 ; ahn8_fs.c:2960      ADJSP +4
.org 0x571C
    OR R0,R1 ; ahn8_fs.c:2961      OR R0,R1
.org 0x571E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2962      LDI16 RP0,0
.org 0x5722
    BEQ +2 ; ahn8_fs.c:2963      BEQ +2
.org 0x5724
    INC16 RP0 ; ahn8_fs.c:2964      INC16 RP0
.org 0x5726
    JR +4 ; ahn8_fs.c:2965      JR L_344
.org 0x5728
    LDI16 RP0,0x0001 ; ahn8_fs.c:2967      LDI16 RP0,1
.org 0x572C
    OR R0,R1 ; ahn8_fs.c:2969      OR R0,R1
.org 0x572E
    BEQ +6 ; ahn8_fs.c:2970      BEQ L_341
.org 0x5730
    LDI16 RP0,0x0102 ; ahn8_fs.c:2972      LDI16 RP0,0x0102
.org 0x5734
    JR +69 ; ahn8_fs.c:2973      JR L_320
.org 0x5736
    LD16 RP0,[0x85A6] ; ahn8_fs.c:2976      LD16 RP0,[g_chain_left_560]
.org 0x573A
    OR R0,R1 ; ahn8_fs.c:2977      OR R0,R1
.org 0x573C
    BNE +6 ; ahn8_fs.c:2978      BNE L_345
.org 0x573E
    LDI16 RP0,0x0104 ; ahn8_fs.c:2980      LDI16 RP0,0x0104
.org 0x5742
    JR +55 ; ahn8_fs.c:2981      JR L_320
.org 0x5744
    LD16 RP0,[0x85A6] ; ahn8_fs.c:2984      LD16 RP0,[g_chain_left_560]
.org 0x5748
    DEC16 RP0 ; ahn8_fs.c:2985      DEC16 RP0
.org 0x574A
    ST16 [0x85A6],RP0 ; ahn8_fs.c:2986      ST16 [g_chain_left_560+0],RP0
.org 0x574E
    LDI16 RP0,0x8596 ; ahn8_fs.c:2988      LDI16 RP0,g_current_544
.org 0x5752
    PUSH16 RP0 ; ahn8_fs.c:2989      PUSH16 RP0
.org 0x5754
    LDI16 RP0,0x0004 ; ahn8_fs.c:2990      LDI16 RP0,4
.org 0x5758
    ADD16 RP0,RP3 ; ahn8_fs.c:2991      ADD16 RP0,RP3
.org 0x575A
    PUSH16 RP0 ; ahn8_fs.c:2992      PUSH16 RP0
.org 0x575C
    CALL 0x4E67 ; ahn8_fs.c:2993      CALL fn_copy32_59
.org 0x575F
    ADJSP +4 ; ahn8_fs.c:2994      ADJSP +4
.org 0x5761
    LDI16 RP0,0x0000 ; ahn8_fs.c:2995      LDI16 RP0,0x0000
.org 0x5765
    ST16 [0x85A2],RP0 ; ahn8_fs.c:2996      ST16 [g_within_556+0],RP0
.org 0x5769
    LDI16 RP0,0x0000 ; ahn8_fs.c:2997      LDI16 RP0,0x0000
.org 0x576D
    ST16 [0x85A4],RP0 ; ahn8_fs.c:2998      ST16 [g_offset_558+0],RP0
.org 0x5771
    LDI16 RP0,0x0000 ; ahn8_fs.c:2999      LDI16 RP0,0x0000
.org 0x5775
    JR +4 ; ahn8_fs.c:3000      JR L_320
.org 0x5777
    LDI16 RP0,0x0000 ; ahn8_fs.c:3002      LDI16 RP0,0
.org 0x577B
    LDI16 RP1,0x000C ; ahn8_fs.c:3004      LDI16 RP1,12
.org 0x577F
    ADD16 RP3,RP1 ; ahn8_fs.c:3005      ADD16 RP3,RP1
.org 0x5781
    RET ; ahn8_fs.c:3006      RET
.org 0x5782
    LDI16 RP1,0x0008 ; ahn8_fs.c:3010      LDI16 RP1,8
.org 0x5786
    SUB16 RP3,RP1 ; ahn8_fs.c:3011      SUB16 RP3,RP1
.org 0x5788
    LDI16 RP1,0xA000 ; ahn8_fs.c:3012      LDI16 RP1,0xA000
.org 0x578C
    CMP16 RP3,RP1 ; ahn8_fs.c:3013      CMP16 RP3,RP1
.org 0x578E
    BHS +3 ; ahn8_fs.c:3014      BHS +3
.org 0x5790
    JMP 0x58A7 ; ahn8_fs.c:3015      JMP __frame_fault
.org 0x5793
    LD16 RP0,[0x85A4] ; ahn8_fs.c:3020      LD16 RP0,[g_offset_558]
.org 0x5797
    LDI16 RP1,0x0200 ; ahn8_fs.c:3021      LDI16 RP1,0x0200
.org 0x579B
    CMP16 RP0,RP1 ; ahn8_fs.c:3022      CMP16 RP0,RP1
.org 0x579D
    BNE +48 ; ahn8_fs.c:3023      BNE L_352
.org 0x579F
    LDI16 RP0,0x0000 ; ahn8_fs.c:3026      LDI16 RP0,0x0000
.org 0x57A3
    ST16 [0x85A4],RP0 ; ahn8_fs.c:3027      ST16 [g_offset_558+0],RP0
.org 0x57A7
    LD16 RP0,[0x85A2] ; ahn8_fs.c:3028      LD16 RP0,[g_within_556]
.org 0x57AB
    INC16 RP0 ; ahn8_fs.c:3029      INC16 RP0
.org 0x57AD
    ST16 [0x85A2],RP0 ; ahn8_fs.c:3030      ST16 [g_within_556+0],RP0
.org 0x57B1
    LD16 RP0,[0x85A2] ; ahn8_fs.c:3032      LD16 RP0,[g_within_556]
.org 0x57B5
    LD16 RP1,[0x859E] ; ahn8_fs.c:3033      LD16 RP1,[g_spc_552]
.org 0x57B9
    CMP16 RP0,RP1 ; ahn8_fs.c:3034      CMP16 RP0,RP1
.org 0x57BB
    BLO +18 ; ahn8_fs.c:3035      BLO L_355
.org 0x57BD
    CALL 0x5567 ; ahn8_fs.c:3037      CALL fn_next_cluster_70
.org 0x57C0
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3038      STXI16 [RP3+4],RP0
.org 0x57C3
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3039      LDXI16 RP0,[RP3+4]
.org 0x57C6
    OR R0,R1 ; ahn8_fs.c:3040      OR R0,R1
.org 0x57C8
    BEQ +5 ; ahn8_fs.c:3041      BEQ L_358
.org 0x57CA
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3043      LDXI16 RP0,[RP3+4]
.org 0x57CD
    JR +39 ; ahn8_fs.c:3044      JR L_347
.org 0x57CF
    MOV16 RP0,RP3 ; ahn8_fs.c:3051      MOV16 RP0,RP3
.org 0x57D1
    PUSH16 RP0 ; ahn8_fs.c:3052      PUSH16 RP0
.org 0x57D3
    CALL 0x5441 ; ahn8_fs.c:3053      CALL fn_first_sector_69
.org 0x57D6
    ADJSP +2 ; ahn8_fs.c:3054      ADJSP +2
.org 0x57D8
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3055      STXI16 [RP3+4],RP0
.org 0x57DB
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3056      LDXI16 RP0,[RP3+4]
.org 0x57DE
    OR R0,R1 ; ahn8_fs.c:3057      OR R0,R1
.org 0x57E0
    BEQ +5 ; ahn8_fs.c:3058      BEQ L_360
.org 0x57E2
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3060      LDXI16 RP0,[RP3+4]
.org 0x57E5
    JR +15 ; ahn8_fs.c:3061      JR L_347
.org 0x57E7
    MOV16 RP0,RP3 ; ahn8_fs.c:3064      MOV16 RP0,RP3
.org 0x57E9
    PUSH16 RP0 ; ahn8_fs.c:3065      PUSH16 RP0
.org 0x57EB
    CALL 0x52FB ; ahn8_fs.c:3066      CALL fn_block_67
.org 0x57EE
    ADJSP +2 ; ahn8_fs.c:3067      ADJSP +2
.org 0x57F0
    JR +4 ; ahn8_fs.c:3068      JR L_347
.org 0x57F2
    LDI16 RP0,0x0000 ; ahn8_fs.c:3070      LDI16 RP0,0
.org 0x57F6
    LDI16 RP1,0x0008 ; ahn8_fs.c:3072      LDI16 RP1,8
.org 0x57FA
    ADD16 RP3,RP1 ; ahn8_fs.c:3073      ADD16 RP3,RP1
.org 0x57FC
    RET ; ahn8_fs.c:3074      RET
.org 0x57FD
    LDI16 RP1,0x000C ; ahn8_fs.c:3078      LDI16 RP1,12
.org 0x5801
    SUB16 RP3,RP1 ; ahn8_fs.c:3079      SUB16 RP3,RP1
.org 0x5803
    LDI16 RP1,0xA000 ; ahn8_fs.c:3080      LDI16 RP1,0xA000
.org 0x5807
    CMP16 RP3,RP1 ; ahn8_fs.c:3081      CMP16 RP3,RP1
.org 0x5809
    BHS +3 ; ahn8_fs.c:3082      BHS +3
.org 0x580B
    JMP 0x58A7 ; ahn8_fs.c:3083      JMP __frame_fault
.org 0x580E
    LDS16 RP0,[SP+6] ; ahn8_fs.c:3084      LDS16 RP0,[SP+6]
.org 0x5811
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:3085      STXI16 [RP3+0],RP0
.org 0x5814
    LDS16 RP0,[SP+4] ; ahn8_fs.c:3086      LDS16 RP0,[SP+4]
.org 0x5817
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:3087      STXI16 [RP3+2],RP0
.org 0x581A
    LDS16 RP0,[SP+2] ; ahn8_fs.c:3088      LDS16 RP0,[SP+2]
.org 0x581D
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3089      STXI16 [RP3+4],RP0
.org 0x5820
    LD R0,[0x85A8] ; ahn8_fs.c:3092      LD R0,[g_mounted_562]
.org 0x5824
    LDI R1,0x00 ; ahn8_fs.c:3093      LDI R1,0
.org 0x5827
    OR R0,R1 ; ahn8_fs.c:3094      OR R0,R1
.org 0x5829
    LDI16 RP0,0x0000 ; ahn8_fs.c:3095      LDI16 RP0,0
.org 0x582D
    BNE +2 ; ahn8_fs.c:3096      BNE +2
.org 0x582F
    INC16 RP0 ; ahn8_fs.c:3097      INC16 RP0
.org 0x5831
    OR R0,R1 ; ahn8_fs.c:3098      OR R0,R1
.org 0x5833
    BEQ +6 ; ahn8_fs.c:3099      BEQ L_365
.org 0x5835
    LDI16 RP0,0x0103 ; ahn8_fs.c:3101      LDI16 RP0,0x0103
.org 0x5839
    JR +101 ; ahn8_fs.c:3102      JR L_362
.org 0x583B
    LDI16 RP0,0x8596 ; ahn8_fs.c:3105      LDI16 RP0,g_current_544
.org 0x583F
    PUSH16 RP0 ; ahn8_fs.c:3106      PUSH16 RP0
.org 0x5841
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:3107      LDXI16 RP0,[RP3+0]
.org 0x5844
    PUSH16 RP0 ; ahn8_fs.c:3108      PUSH16 RP0
.org 0x5846
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:3109      LDXI16 RP0,[RP3+2]
.org 0x5849
    PUSH16 RP0 ; ahn8_fs.c:3110      PUSH16 RP0
.org 0x584B
    CALL 0x4E1B ; ahn8_fs.c:3111      CALL fn_set32_58
.org 0x584E
    ADJSP +6 ; ahn8_fs.c:3112      ADJSP +6
.org 0x5850
    LDI16 RP0,0x8596 ; ahn8_fs.c:3114      LDI16 RP0,g_current_544
.org 0x5854
    PUSH16 RP0 ; ahn8_fs.c:3115      PUSH16 RP0
.org 0x5856
    CALL 0x53AC ; ahn8_fs.c:3116      CALL fn_legal_cluster_68
.org 0x5859
    ADJSP +2 ; ahn8_fs.c:3117      ADJSP +2
.org 0x585B
    OR R0,R1 ; ahn8_fs.c:3118      OR R0,R1
.org 0x585D
    LDI16 RP0,0x0000 ; ahn8_fs.c:3119      LDI16 RP0,0
.org 0x5861
    BNE +2 ; ahn8_fs.c:3120      BNE +2
.org 0x5863
    INC16 RP0 ; ahn8_fs.c:3121      INC16 RP0
.org 0x5865
    OR R0,R1 ; ahn8_fs.c:3122      OR R0,R1
.org 0x5867
    BEQ +14 ; ahn8_fs.c:3123      BEQ L_367
.org 0x5869
    LDI16 RP0,0x0000 ; ahn8_fs.c:3125      LDI16 RP0,0x0000
.org 0x586D
    ST16 [0x85A0],RP0 ; ahn8_fs.c:3126      ST16 [g_mode_554+0],RP0
.org 0x5871
    LDI16 RP0,0x0102 ; ahn8_fs.c:3127      LDI16 RP0,0x0102
.org 0x5875
    JR +41 ; ahn8_fs.c:3128      JR L_362
.org 0x5877
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3132      LDXI16 RP0,[RP3+4]
.org 0x587A
    ST16 [0x85A0],RP0 ; ahn8_fs.c:3133      ST16 [g_mode_554+0],RP0
.org 0x587E
    LDI16 RP0,0x0000 ; ahn8_fs.c:3134      LDI16 RP0,0x0000
.org 0x5882
    ST16 [0x85A2],RP0 ; ahn8_fs.c:3135      ST16 [g_within_556+0],RP0
.org 0x5886
    LDI16 RP0,0x0000 ; ahn8_fs.c:3136      LDI16 RP0,0x0000
.org 0x588A
    ST16 [0x85A4],RP0 ; ahn8_fs.c:3137      ST16 [g_offset_558+0],RP0
.org 0x588E
    LDI16 RP0,0x0FFF ; ahn8_fs.c:3138      LDI16 RP0,0x0FFF
.org 0x5892
    ST16 [0x85A6],RP0 ; ahn8_fs.c:3139      ST16 [g_chain_left_560+0],RP0
.org 0x5896
    LDI16 RP0,0x0000 ; ahn8_fs.c:3140      LDI16 RP0,0x0000
.org 0x589A
    JR +4 ; ahn8_fs.c:3141      JR L_362
.org 0x589C
    LDI16 RP0,0x0000 ; ahn8_fs.c:3143      LDI16 RP0,0
.org 0x58A0
    LDI16 RP1,0x000C ; ahn8_fs.c:3145      LDI16 RP1,12
.org 0x58A4
    ADD16 RP3,RP1 ; ahn8_fs.c:3146      ADD16 RP3,RP1
.org 0x58A6
    RET ; ahn8_fs.c:3147      RET
.org 0x58A7
    HALT ; ahn8_fs.c:3149      HALT
.org 0x58A8
    JR -3 ; ahn8_fs.c:3150      JR __frame_fault
.org 0x58AA
    LDI16 RP0,0x0002 ; ahn8_fs_write_large.c:45      LDI16 RP0,0x0002
.org 0x58AE
    ST16 [0x89C0],RP0 ; ahn8_fs_write_large.c:46      ST16 [g_parent_1046+0],RP0
.org 0x58B2
    RET ; ahn8_fs_write_large.c:47      RET
.org 0x58B3
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:51      LDI16 RP1,12
.org 0x58B7
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:52      SUB16 RP3,RP1
.org 0x58B9
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:53      LDI16 RP1,0xA000
.org 0x58BD
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:54      CMP16 RP3,RP1
.org 0x58BF
    BHS +3 ; ahn8_fs_write_large.c:55      BHS +3
.org 0x58C1
    JMP 0x7649 ; ahn8_fs_write_large.c:56      JMP __frame_fault
.org 0x58C4
    LDS16 RP0,[SP+6] ; ahn8_fs_write_large.c:57      LDS16 RP0,[SP+6]
.org 0x58C7
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:58      STXI16 [RP3+0],RP0
.org 0x58CA
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:59      LDS16 RP0,[SP+4]
.org 0x58CD
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:60      STXI16 [RP3+2],RP0
.org 0x58D0
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:61      LDS16 RP0,[SP+2]
.org 0x58D3
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:62      STXI16 [RP3+4],RP0
.org 0x58D6
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:65      LDXI16 RP0,[RP3+0]
.org 0x58D9
    ST16 [0x89C0],RP0 ; ahn8_fs_write_large.c:66      ST16 [g_parent_1046+0],RP0
.org 0x58DD
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:67      LDXI16 RP0,[RP3+2]
.org 0x58E0
    PUSH16 RP0 ; ahn8_fs_write_large.c:68      PUSH16 RP0
.org 0x58E2
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:69      LDXI16 RP0,[RP3+4]
.org 0x58E5
    PUSH16 RP0 ; ahn8_fs_write_large.c:70      PUSH16 RP0
.org 0x58E7
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:71      LDI16 RP0,0x0001
.org 0x58EB
    PUSH16 RP0 ; ahn8_fs_write_large.c:72      PUSH16 RP0
.org 0x58ED
    CALL 0x6F38 ; ahn8_fs_write_large.c:73      CALL fn_store_72
.org 0x58F0
    ADJSP +6 ; ahn8_fs_write_large.c:74      ADJSP +6
.org 0x58F2
    JR +4 ; ahn8_fs_write_large.c:75      JR L_1
.org 0x58F4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:77      LDI16 RP0,0
.org 0x58F8
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:79      LDI16 RP1,12
.org 0x58FC
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:80      ADD16 RP3,RP1
.org 0x58FE
    RET ; ahn8_fs_write_large.c:81      RET
.org 0x58FF
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:85      LDI16 RP1,12
.org 0x5903
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:86      SUB16 RP3,RP1
.org 0x5905
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:87      LDI16 RP1,0xA000
.org 0x5909
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:88      CMP16 RP3,RP1
.org 0x590B
    BHS +3 ; ahn8_fs_write_large.c:89      BHS +3
.org 0x590D
    JMP 0x7649 ; ahn8_fs_write_large.c:90      JMP __frame_fault
.org 0x5910
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:91      LDS16 RP0,[SP+4]
.org 0x5913
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:92      STXI16 [RP3+0],RP0
.org 0x5916
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:93      LDS16 RP0,[SP+2]
.org 0x5919
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:94      STXI16 [RP3+2],RP0
.org 0x591C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:96      LDXI16 RP0,[RP3+0]
.org 0x591F
    PUSH16 RP0 ; ahn8_fs_write_large.c:97      PUSH16 RP0
.org 0x5921
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:98      LDI16 RP0,0x0000
.org 0x5925
    PUSH16 RP0 ; ahn8_fs_write_large.c:99      PUSH16 RP0
.org 0x5927
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:100      LDXI16 RP0,[RP3+2]
.org 0x592A
    PUSH16 RP0 ; ahn8_fs_write_large.c:101      PUSH16 RP0
.org 0x592C
    CALL 0x0FA6 ; ahn8_fs_write_large.c:102      CALL c_61686E385F73645F72656164
.org 0x592F
    ADJSP +6 ; ahn8_fs_write_large.c:103      ADJSP +6
.org 0x5931
    JR +4 ; ahn8_fs_write_large.c:104      JR L_4
.org 0x5933
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:106      LDI16 RP0,0
.org 0x5937
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:108      LDI16 RP1,12
.org 0x593B
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:109      ADD16 RP3,RP1
.org 0x593D
    RET ; ahn8_fs_write_large.c:110      RET
.org 0x593E
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:114      LDI16 RP1,12
.org 0x5942
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:115      SUB16 RP3,RP1
.org 0x5944
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:116      LDI16 RP1,0xA000
.org 0x5948
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:117      CMP16 RP3,RP1
.org 0x594A
    BHS +3 ; ahn8_fs_write_large.c:118      BHS +3
.org 0x594C
    JMP 0x7649 ; ahn8_fs_write_large.c:119      JMP __frame_fault
.org 0x594F
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:120      LDS16 RP0,[SP+4]
.org 0x5952
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:121      STXI16 [RP3+0],RP0
.org 0x5955
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:122      LDS16 RP0,[SP+2]
.org 0x5958
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:123      STXI16 [RP3+2],RP0
.org 0x595B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:125      LDXI16 RP0,[RP3+0]
.org 0x595E
    PUSH16 RP0 ; ahn8_fs_write_large.c:126      PUSH16 RP0
.org 0x5960
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:127      LDI16 RP0,0x0000
.org 0x5964
    PUSH16 RP0 ; ahn8_fs_write_large.c:128      PUSH16 RP0
.org 0x5966
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:129      LDXI16 RP0,[RP3+2]
.org 0x5969
    PUSH16 RP0 ; ahn8_fs_write_large.c:130      PUSH16 RP0
.org 0x596B
    CALL 0x0FA9 ; ahn8_fs_write_large.c:131      CALL c_61686E385F73645F7772697465
.org 0x596E
    ADJSP +6 ; ahn8_fs_write_large.c:132      ADJSP +6
.org 0x5970
    JR +4 ; ahn8_fs_write_large.c:133      JR L_7
.org 0x5972
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:135      LDI16 RP0,0
.org 0x5976
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:137      LDI16 RP1,12
.org 0x597A
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:138      ADD16 RP3,RP1
.org 0x597C
    RET ; ahn8_fs_write_large.c:139      RET
.org 0x597D
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:143      LDI16 RP1,10
.org 0x5981
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:144      SUB16 RP3,RP1
.org 0x5983
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:145      LDI16 RP1,0xA000
.org 0x5987
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:146      CMP16 RP3,RP1
.org 0x5989
    BHS +3 ; ahn8_fs_write_large.c:147      BHS +3
.org 0x598B
    JMP 0x7649 ; ahn8_fs_write_large.c:148      JMP __frame_fault
.org 0x598E
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:149      LDS16 RP0,[SP+4]
.org 0x5991
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:150      STXI16 [RP3+0],RP0
.org 0x5994
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:151      LDS16 RP0,[SP+2]
.org 0x5997
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:152      STXI16 [RP3+2],RP0
.org 0x599A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:154      LDXI16 RP0,[RP3+0]
.org 0x599D
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:155      LDXI16 RP1,[RP3+2]
.org 0x59A0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:156      ADD16 RP0,RP1
.org 0x59A2
    LDX R0,[RP0] ; ahn8_fs_write_large.c:157      LDX R0,[RP0]
.org 0x59A4
    LDI R1,0x00 ; ahn8_fs_write_large.c:158      LDI R1,0
.org 0x59A7
    PUSH16 RP0 ; ahn8_fs_write_large.c:159      PUSH16 RP0
.org 0x59A9
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:160      LDXI16 RP0,[RP3+0]
.org 0x59AC
    PUSH16 RP0 ; ahn8_fs_write_large.c:161      PUSH16 RP0
.org 0x59AE
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:162      LDXI16 RP0,[RP3+2]
.org 0x59B1
    INC16 RP0 ; ahn8_fs_write_large.c:163      INC16 RP0
.org 0x59B3
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:164      MOV16 RP1,RP0
.org 0x59B5
    POP16 RP0 ; ahn8_fs_write_large.c:165      POP16 RP0
.org 0x59B7
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:166      ADD16 RP0,RP1
.org 0x59B9
    LDX R0,[RP0] ; ahn8_fs_write_large.c:167      LDX R0,[RP0]
.org 0x59BB
    LDI R1,0x00 ; ahn8_fs_write_large.c:168      LDI R1,0
.org 0x59BE
    MOV R1,R0 ; ahn8_fs_write_large.c:169      MOV R1,R0
.org 0x59C0
    LDI R0,0x00 ; ahn8_fs_write_large.c:170      LDI R0,0
.org 0x59C3
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:171      MOV16 RP1,RP0
.org 0x59C5
    POP16 RP0 ; ahn8_fs_write_large.c:172      POP16 RP0
.org 0x59C7
    OR R0,R2 ; ahn8_fs_write_large.c:173      OR R0,R2
.org 0x59C9
    OR R1,R3 ; ahn8_fs_write_large.c:174      OR R1,R3
.org 0x59CB
    JR +4 ; ahn8_fs_write_large.c:175      JR L_10
.org 0x59CD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:177      LDI16 RP0,0
.org 0x59D1
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:179      LDI16 RP1,10
.org 0x59D5
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:180      ADD16 RP3,RP1
.org 0x59D7
    RET ; ahn8_fs_write_large.c:181      RET
.org 0x59D8
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:185      LDI16 RP1,8
.org 0x59DC
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:186      SUB16 RP3,RP1
.org 0x59DE
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:187      LDI16 RP1,0xA000
.org 0x59E2
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:188      CMP16 RP3,RP1
.org 0x59E4
    BHS +3 ; ahn8_fs_write_large.c:189      BHS +3
.org 0x59E6
    JMP 0x7649 ; ahn8_fs_write_large.c:190      JMP __frame_fault
.org 0x59E9
    LDS16 RP0,[SP+6] ; ahn8_fs_write_large.c:191      LDS16 RP0,[SP+6]
.org 0x59EC
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:192      STXI16 [RP3+0],RP0
.org 0x59EF
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:193      LDS16 RP0,[SP+4]
.org 0x59F2
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:194      STXI16 [RP3+2],RP0
.org 0x59F5
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:195      LDS16 RP0,[SP+2]
.org 0x59F8
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:196      STXI16 [RP3+4],RP0
.org 0x59FB
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:198      LDXI16 RP0,[RP3+0]
.org 0x59FE
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:199      LDXI16 RP1,[RP3+2]
.org 0x5A01
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:200      ADD16 RP0,RP1
.org 0x5A03
    PUSH16 RP0 ; ahn8_fs_write_large.c:201      PUSH16 RP0
.org 0x5A05
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:202      LDXI16 RP0,[RP3+4]
.org 0x5A08
    LDI R1,0x00 ; ahn8_fs_write_large.c:203      LDI R1,0
.org 0x5A0B
    LDI R1,0x00 ; ahn8_fs_write_large.c:204      LDI R1,0
.org 0x5A0E
    POP16 RP1 ; ahn8_fs_write_large.c:205      POP16 RP1
.org 0x5A10
    STX [RP1],R0 ; ahn8_fs_write_large.c:206      STX [RP1],R0
.org 0x5A12
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:207      LDXI16 RP0,[RP3+0]
.org 0x5A15
    PUSH16 RP0 ; ahn8_fs_write_large.c:208      PUSH16 RP0
.org 0x5A17
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:209      LDXI16 RP0,[RP3+2]
.org 0x5A1A
    INC16 RP0 ; ahn8_fs_write_large.c:210      INC16 RP0
.org 0x5A1C
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:211      MOV16 RP1,RP0
.org 0x5A1E
    POP16 RP0 ; ahn8_fs_write_large.c:212      POP16 RP0
.org 0x5A20
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:213      ADD16 RP0,RP1
.org 0x5A22
    PUSH16 RP0 ; ahn8_fs_write_large.c:214      PUSH16 RP0
.org 0x5A24
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:215      LDXI16 RP0,[RP3+4]
.org 0x5A27
    MOV R0,R1 ; ahn8_fs_write_large.c:216      MOV R0,R1
.org 0x5A29
    LDI R1,0x00 ; ahn8_fs_write_large.c:217      LDI R1,0
.org 0x5A2C
    LDI R1,0x00 ; ahn8_fs_write_large.c:218      LDI R1,0
.org 0x5A2F
    LDI R1,0x00 ; ahn8_fs_write_large.c:219      LDI R1,0
.org 0x5A32
    POP16 RP1 ; ahn8_fs_write_large.c:220      POP16 RP1
.org 0x5A34
    STX [RP1],R0 ; ahn8_fs_write_large.c:221      STX [RP1],R0
.org 0x5A36
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:223      LDI16 RP0,0
.org 0x5A3A
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:225      LDI16 RP1,8
.org 0x5A3E
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:226      ADD16 RP3,RP1
.org 0x5A40
    RET ; ahn8_fs_write_large.c:227      RET
.org 0x5A41
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:231      LDI16 RP1,8
.org 0x5A45
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:232      SUB16 RP3,RP1
.org 0x5A47
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:233      LDI16 RP1,0xA000
.org 0x5A4B
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:234      CMP16 RP3,RP1
.org 0x5A4D
    BHS +3 ; ahn8_fs_write_large.c:235      BHS +3
.org 0x5A4F
    JMP 0x7649 ; ahn8_fs_write_large.c:236      JMP __frame_fault
.org 0x5A52
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:237      LDS16 RP0,[SP+2]
.org 0x5A55
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:238      STXI16 [RP3+0],RP0
.org 0x5A58
    LDI16 RP0,0x0060 ; ahn8_fs_write_large.c:240      LDI16 RP0,0x0060
.org 0x5A5C
    PUSH16 RP0 ; ahn8_fs_write_large.c:241      PUSH16 RP0
.org 0x5A5E
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:242      LDXI16 RP0,[RP3+0]
.org 0x5A61
    LDI R2,0x07 ; ahn8_fs_write_large.c:243      LDI R2,7
.org 0x5A64
    SHR R1 ; ahn8_fs_write_large.c:245      SHR R1
.org 0x5A66
    RCR R0 ; ahn8_fs_write_large.c:246      RCR R0
.org 0x5A68
    DEC R2 ; ahn8_fs_write_large.c:247      DEC R2
.org 0x5A6A
    BNE -8 ; ahn8_fs_write_large.c:248      BNE L_19
.org 0x5A6C
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:249      MOV16 RP1,RP0
.org 0x5A6E
    POP16 RP0 ; ahn8_fs_write_large.c:250      POP16 RP0
.org 0x5A70
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:251      ADD16 RP0,RP1
.org 0x5A72
    JR +4 ; ahn8_fs_write_large.c:252      JR L_16
.org 0x5A74
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:254      LDI16 RP0,0
.org 0x5A78
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:256      LDI16 RP1,8
.org 0x5A7C
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:257      ADD16 RP3,RP1
.org 0x5A7E
    RET ; ahn8_fs_write_large.c:258      RET
.org 0x5A7F
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:262      LDI16 RP1,8
.org 0x5A83
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:263      SUB16 RP3,RP1
.org 0x5A85
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:264      LDI16 RP1,0xA000
.org 0x5A89
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:265      CMP16 RP3,RP1
.org 0x5A8B
    BHS +3 ; ahn8_fs_write_large.c:266      BHS +3
.org 0x5A8D
    JMP 0x7649 ; ahn8_fs_write_large.c:267      JMP __frame_fault
.org 0x5A90
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:268      LDS16 RP0,[SP+2]
.org 0x5A93
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:269      STXI16 [RP3+0],RP0
.org 0x5A96
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:271      LDXI16 RP0,[RP3+0]
.org 0x5A99
    ANDI R0,0x7F ; ahn8_fs_write_large.c:272      ANDI R0,127
.org 0x5A9C
    LDI R1,0x00 ; ahn8_fs_write_large.c:273      LDI R1,0
.org 0x5A9F
    SHL R0 ; ahn8_fs_write_large.c:274      SHL R0
.org 0x5AA1
    RCL R1 ; ahn8_fs_write_large.c:275      RCL R1
.org 0x5AA3
    SHL R0 ; ahn8_fs_write_large.c:276      SHL R0
.org 0x5AA5
    RCL R1 ; ahn8_fs_write_large.c:277      RCL R1
.org 0x5AA7
    JR +4 ; ahn8_fs_write_large.c:278      JR L_20
.org 0x5AA9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:280      LDI16 RP0,0
.org 0x5AAD
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:282      LDI16 RP1,8
.org 0x5AB1
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:283      ADD16 RP3,RP1
.org 0x5AB3
    RET ; ahn8_fs_write_large.c:284      RET
.org 0x5AB4
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:288      LDI16 RP1,14
.org 0x5AB8
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:289      SUB16 RP3,RP1
.org 0x5ABA
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:290      LDI16 RP1,0xA000
.org 0x5ABE
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:291      CMP16 RP3,RP1
.org 0x5AC0
    BHS +3 ; ahn8_fs_write_large.c:292      BHS +3
.org 0x5AC2
    JMP 0x7649 ; ahn8_fs_write_large.c:293      JMP __frame_fault
.org 0x5AC5
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:294      LDS16 RP0,[SP+4]
.org 0x5AC8
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:295      STXI16 [RP3+0],RP0
.org 0x5ACB
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:296      LDS16 RP0,[SP+2]
.org 0x5ACE
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:297      STXI16 [RP3+2],RP0
.org 0x5AD1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:305      LDXI16 RP0,[RP3+0]
.org 0x5AD4
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:306      LDI16 RP1,0x0002
.org 0x5AD8
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:307      CMP16 RP0,RP1
.org 0x5ADA
    BLO +31 ; ahn8_fs_write_large.c:308      BLO L_33
.org 0x5ADC
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:310      LDXI16 RP0,[RP3+0]
.org 0x5ADF
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:311      LDI16 RP1,0x1000
.org 0x5AE3
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:312      CMP16 RP0,RP1
.org 0x5AE5
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:313      LDI16 RP0,1
.org 0x5AE9
    BHS +4 ; ahn8_fs_write_large.c:314      BHS +4
.org 0x5AEB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:315      LDI16 RP0,0
.org 0x5AEF
    OR R0,R1 ; ahn8_fs_write_large.c:316      OR R0,R1
.org 0x5AF1
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:317      LDI16 RP0,0
.org 0x5AF5
    BEQ +2 ; ahn8_fs_write_large.c:318      BEQ +2
.org 0x5AF7
    INC16 RP0 ; ahn8_fs_write_large.c:319      INC16 RP0
.org 0x5AF9
    JR +4 ; ahn8_fs_write_large.c:320      JR L_34
.org 0x5AFB
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:322      LDI16 RP0,1
.org 0x5AFF
    OR R0,R1 ; ahn8_fs_write_large.c:324      OR R0,R1
.org 0x5B01
    BEQ +7 ; ahn8_fs_write_large.c:325      BEQ L_31
.org 0x5B03
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:327      LDI16 RP0,0x010A
.org 0x5B07
    JMP 0x5CBD ; ahn8_fs_write_large.c:328      JMP L_23
.org 0x5B0A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:331      LDXI16 RP0,[RP3+0]
.org 0x5B0D
    PUSH16 RP0 ; ahn8_fs_write_large.c:332      PUSH16 RP0
.org 0x5B0F
    CALL 0x5A41 ; ahn8_fs_write_large.c:333      CALL fn_fat_lba_60
.org 0x5B12
    ADJSP +2 ; ahn8_fs_write_large.c:334      ADJSP +2
.org 0x5B14
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:335      STXI16 [RP3+12],RP0
.org 0x5B17
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:336      LDXI16 RP0,[RP3+0]
.org 0x5B1A
    PUSH16 RP0 ; ahn8_fs_write_large.c:337      PUSH16 RP0
.org 0x5B1C
    CALL 0x5A7F ; ahn8_fs_write_large.c:338      CALL fn_fat_offset_61
.org 0x5B1F
    ADJSP +2 ; ahn8_fs_write_large.c:339      ADJSP +2
.org 0x5B21
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:340      STXI16 [RP3+4],RP0
.org 0x5B24
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:342      LDXI16 RP0,[RP3+12]
.org 0x5B27
    PUSH16 RP0 ; ahn8_fs_write_large.c:343      PUSH16 RP0
.org 0x5B29
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:344      LDI16 RP0,g_blockbuf_0
.org 0x5B2D
    PUSH16 RP0 ; ahn8_fs_write_large.c:345      PUSH16 RP0
.org 0x5B2F
    CALL 0x58FF ; ahn8_fs_write_large.c:346      CALL fn_rd_56
.org 0x5B32
    ADJSP +4 ; ahn8_fs_write_large.c:347      ADJSP +4
.org 0x5B34
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:348      STXI16 [RP3+10],RP0
.org 0x5B37
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:349      LDXI16 RP0,[RP3+10]
.org 0x5B3A
    OR R0,R1 ; ahn8_fs_write_large.c:350      OR R0,R1
.org 0x5B3C
    BEQ +6 ; ahn8_fs_write_large.c:351      BEQ L_35
.org 0x5B3E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:353      LDXI16 RP0,[RP3+10]
.org 0x5B41
    JMP 0x5CBD ; ahn8_fs_write_large.c:354      JMP L_23
.org 0x5B44
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:357      LDI16 RP0,g_blockbuf_0
.org 0x5B48
    PUSH16 RP0 ; ahn8_fs_write_large.c:358      PUSH16 RP0
.org 0x5B4A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:359      LDXI16 RP0,[RP3+4]
.org 0x5B4D
    PUSH16 RP0 ; ahn8_fs_write_large.c:360      PUSH16 RP0
.org 0x5B4F
    CALL 0x597D ; ahn8_fs_write_large.c:361      CALL fn_w_58
.org 0x5B52
    ADJSP +4 ; ahn8_fs_write_large.c:362      ADJSP +4
.org 0x5B54
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:363      STXI16 [RP3+6],RP0
.org 0x5B57
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:364      LDI16 RP0,g_blockbuf_0
.org 0x5B5B
    PUSH16 RP0 ; ahn8_fs_write_large.c:365      PUSH16 RP0
.org 0x5B5D
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:366      LDXI16 RP0,[RP3+4]
.org 0x5B60
    INC16 RP0 ; ahn8_fs_write_large.c:367      INC16 RP0
.org 0x5B62
    INC16 RP0 ; ahn8_fs_write_large.c:368      INC16 RP0
.org 0x5B64
    PUSH16 RP0 ; ahn8_fs_write_large.c:369      PUSH16 RP0
.org 0x5B66
    CALL 0x597D ; ahn8_fs_write_large.c:370      CALL fn_w_58
.org 0x5B69
    ADJSP +4 ; ahn8_fs_write_large.c:371      ADJSP +4
.org 0x5B6B
    ANDI R1,0x0F ; ahn8_fs_write_large.c:372      ANDI R1,15
.org 0x5B6E
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:373      STXI16 [RP3+8],RP0
.org 0x5B71
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:375      LDXI16 RP0,[RP3+12]
.org 0x5B74
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:376      LDI16 RP1,0x0201
.org 0x5B78
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:377      ADD16 RP0,RP1
.org 0x5B7A
    PUSH16 RP0 ; ahn8_fs_write_large.c:378      PUSH16 RP0
.org 0x5B7C
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:379      LDI16 RP0,g_blockbuf_0
.org 0x5B80
    PUSH16 RP0 ; ahn8_fs_write_large.c:380      PUSH16 RP0
.org 0x5B82
    CALL 0x58FF ; ahn8_fs_write_large.c:381      CALL fn_rd_56
.org 0x5B85
    ADJSP +4 ; ahn8_fs_write_large.c:382      ADJSP +4
.org 0x5B87
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:383      STXI16 [RP3+10],RP0
.org 0x5B8A
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:384      LDXI16 RP0,[RP3+10]
.org 0x5B8D
    OR R0,R1 ; ahn8_fs_write_large.c:385      OR R0,R1
.org 0x5B8F
    BEQ +6 ; ahn8_fs_write_large.c:386      BEQ L_37
.org 0x5B91
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:388      LDXI16 RP0,[RP3+10]
.org 0x5B94
    JMP 0x5CBD ; ahn8_fs_write_large.c:389      JMP L_23
.org 0x5B97
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:392      LDXI16 RP0,[RP3+6]
.org 0x5B9A
    PUSH16 RP0 ; ahn8_fs_write_large.c:393      PUSH16 RP0
.org 0x5B9C
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:394      LDI16 RP0,g_blockbuf_0
.org 0x5BA0
    PUSH16 RP0 ; ahn8_fs_write_large.c:395      PUSH16 RP0
.org 0x5BA2
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:396      LDXI16 RP0,[RP3+4]
.org 0x5BA5
    PUSH16 RP0 ; ahn8_fs_write_large.c:397      PUSH16 RP0
.org 0x5BA7
    CALL 0x597D ; ahn8_fs_write_large.c:398      CALL fn_w_58
.org 0x5BAA
    ADJSP +4 ; ahn8_fs_write_large.c:399      ADJSP +4
.org 0x5BAC
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:400      MOV16 RP1,RP0
.org 0x5BAE
    POP16 RP0 ; ahn8_fs_write_large.c:401      POP16 RP0
.org 0x5BB0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:402      CMP16 RP0,RP1
.org 0x5BB2
    BNE +56 ; ahn8_fs_write_large.c:403      BNE L_41
.org 0x5BB4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:405      LDXI16 RP0,[RP3+8]
.org 0x5BB7
    PUSH16 RP0 ; ahn8_fs_write_large.c:406      PUSH16 RP0
.org 0x5BB9
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:407      LDI16 RP0,g_blockbuf_0
.org 0x5BBD
    PUSH16 RP0 ; ahn8_fs_write_large.c:408      PUSH16 RP0
.org 0x5BBF
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:409      LDXI16 RP0,[RP3+4]
.org 0x5BC2
    INC16 RP0 ; ahn8_fs_write_large.c:410      INC16 RP0
.org 0x5BC4
    INC16 RP0 ; ahn8_fs_write_large.c:411      INC16 RP0
.org 0x5BC6
    PUSH16 RP0 ; ahn8_fs_write_large.c:412      PUSH16 RP0
.org 0x5BC8
    CALL 0x597D ; ahn8_fs_write_large.c:413      CALL fn_w_58
.org 0x5BCB
    ADJSP +4 ; ahn8_fs_write_large.c:414      ADJSP +4
.org 0x5BCD
    ANDI R1,0x0F ; ahn8_fs_write_large.c:415      ANDI R1,15
.org 0x5BD0
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:416      MOV16 RP1,RP0
.org 0x5BD2
    POP16 RP0 ; ahn8_fs_write_large.c:417      POP16 RP0
.org 0x5BD4
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:418      CMP16 RP0,RP1
.org 0x5BD6
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:419      LDI16 RP0,1
.org 0x5BDA
    BNE +4 ; ahn8_fs_write_large.c:420      BNE +4
.org 0x5BDC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:421      LDI16 RP0,0
.org 0x5BE0
    OR R0,R1 ; ahn8_fs_write_large.c:422      OR R0,R1
.org 0x5BE2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:423      LDI16 RP0,0
.org 0x5BE6
    BEQ +2 ; ahn8_fs_write_large.c:424      BEQ +2
.org 0x5BE8
    INC16 RP0 ; ahn8_fs_write_large.c:425      INC16 RP0
.org 0x5BEA
    JR +4 ; ahn8_fs_write_large.c:426      JR L_42
.org 0x5BEC
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:428      LDI16 RP0,1
.org 0x5BF0
    OR R0,R1 ; ahn8_fs_write_large.c:430      OR R0,R1
.org 0x5BF2
    BEQ +7 ; ahn8_fs_write_large.c:431      BEQ L_39
.org 0x5BF4
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:433      LDI16 RP0,0x0102
.org 0x5BF8
    JMP 0x5CBD ; ahn8_fs_write_large.c:434      JMP L_23
.org 0x5BFB
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:437      LDXI16 RP0,[RP3+8]
.org 0x5BFE
    LDI16 RP1,0x0FFF ; ahn8_fs_write_large.c:438      LDI16 RP1,0x0FFF
.org 0x5C02
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:439      CMP16 RP0,RP1
.org 0x5C04
    BNE +31 ; ahn8_fs_write_large.c:440      BNE L_45
.org 0x5C06
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:442      LDXI16 RP0,[RP3+6]
.org 0x5C09
    LDI16 RP1,0xFFF8 ; ahn8_fs_write_large.c:443      LDI16 RP1,0xFFF8
.org 0x5C0D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:444      CMP16 RP0,RP1
.org 0x5C0F
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:445      LDI16 RP0,1
.org 0x5C13
    BHS +4 ; ahn8_fs_write_large.c:446      BHS +4
.org 0x5C15
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:447      LDI16 RP0,0
.org 0x5C19
    OR R0,R1 ; ahn8_fs_write_large.c:448      OR R0,R1
.org 0x5C1B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:449      LDI16 RP0,0
.org 0x5C1F
    BEQ +2 ; ahn8_fs_write_large.c:450      BEQ +2
.org 0x5C21
    INC16 RP0 ; ahn8_fs_write_large.c:451      INC16 RP0
.org 0x5C23
    JR +4 ; ahn8_fs_write_large.c:452      JR L_46
.org 0x5C25
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:454      LDI16 RP0,0
.org 0x5C29
    OR R0,R1 ; ahn8_fs_write_large.c:456      OR R0,R1
.org 0x5C2B
    BEQ +20 ; ahn8_fs_write_large.c:457      BEQ L_43
.org 0x5C2D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:459      LDXI16 RP0,[RP3+2]
.org 0x5C30
    PUSH16 RP0 ; ahn8_fs_write_large.c:460      PUSH16 RP0
.org 0x5C32
    LDI16 RP0,0xFFFF ; ahn8_fs_write_large.c:461      LDI16 RP0,0xFFFF
.org 0x5C36
    POP16 RP1 ; ahn8_fs_write_large.c:462      POP16 RP1
.org 0x5C38
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:463      STX16 [RP1],RP0
.org 0x5C3A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:464      LDI16 RP0,0x0000
.org 0x5C3E
    JMP 0x5CBD ; ahn8_fs_write_large.c:465      JMP L_23
.org 0x5C41
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:469      LDXI16 RP0,[RP3+8]
.org 0x5C44
    OR R0,R1 ; ahn8_fs_write_large.c:470      OR R0,R1
.org 0x5C46
    BNE +81 ; ahn8_fs_write_large.c:471      BNE L_50
.org 0x5C48
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:473      LDXI16 RP0,[RP3+6]
.org 0x5C4B
    OR R0,R1 ; ahn8_fs_write_large.c:474      OR R0,R1
.org 0x5C4D
    BEQ +58 ; ahn8_fs_write_large.c:475      BEQ L_52
.org 0x5C4F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:477      LDXI16 RP0,[RP3+6]
.org 0x5C52
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:478      LDI16 RP1,0x0002
.org 0x5C56
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:479      CMP16 RP0,RP1
.org 0x5C58
    BLO +31 ; ahn8_fs_write_large.c:480      BLO L_54
.org 0x5C5A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:482      LDXI16 RP0,[RP3+6]
.org 0x5C5D
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:483      LDI16 RP1,0x1000
.org 0x5C61
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:484      CMP16 RP0,RP1
.org 0x5C63
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:485      LDI16 RP0,1
.org 0x5C67
    BHS +4 ; ahn8_fs_write_large.c:486      BHS +4
.org 0x5C69
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:487      LDI16 RP0,0
.org 0x5C6D
    OR R0,R1 ; ahn8_fs_write_large.c:488      OR R0,R1
.org 0x5C6F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:489      LDI16 RP0,0
.org 0x5C73
    BEQ +2 ; ahn8_fs_write_large.c:490      BEQ +2
.org 0x5C75
    INC16 RP0 ; ahn8_fs_write_large.c:491      INC16 RP0
.org 0x5C77
    JR +4 ; ahn8_fs_write_large.c:492      JR L_55
.org 0x5C79
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:494      LDI16 RP0,1
.org 0x5C7D
    OR R0,R1 ; ahn8_fs_write_large.c:496      OR R0,R1
.org 0x5C7F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:497      LDI16 RP0,0
.org 0x5C83
    BEQ +2 ; ahn8_fs_write_large.c:498      BEQ +2
.org 0x5C85
    INC16 RP0 ; ahn8_fs_write_large.c:499      INC16 RP0
.org 0x5C87
    JR +4 ; ahn8_fs_write_large.c:500      JR L_53
.org 0x5C89
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:502      LDI16 RP0,0
.org 0x5C8D
    OR R0,R1 ; ahn8_fs_write_large.c:504      OR R0,R1
.org 0x5C8F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:505      LDI16 RP0,0
.org 0x5C93
    BEQ +2 ; ahn8_fs_write_large.c:506      BEQ +2
.org 0x5C95
    INC16 RP0 ; ahn8_fs_write_large.c:507      INC16 RP0
.org 0x5C97
    JR +4 ; ahn8_fs_write_large.c:508      JR L_51
.org 0x5C99
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:510      LDI16 RP0,1
.org 0x5C9D
    OR R0,R1 ; ahn8_fs_write_large.c:512      OR R0,R1
.org 0x5C9F
    BEQ +6 ; ahn8_fs_write_large.c:513      BEQ L_48
.org 0x5CA1
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:515      LDI16 RP0,0x010A
.org 0x5CA5
    JR +22 ; ahn8_fs_write_large.c:516      JR L_23
.org 0x5CA7
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:519      LDXI16 RP0,[RP3+2]
.org 0x5CAA
    PUSH16 RP0 ; ahn8_fs_write_large.c:520      PUSH16 RP0
.org 0x5CAC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:521      LDXI16 RP0,[RP3+6]
.org 0x5CAF
    POP16 RP1 ; ahn8_fs_write_large.c:522      POP16 RP1
.org 0x5CB1
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:523      STX16 [RP1],RP0
.org 0x5CB3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:524      LDI16 RP0,0x0000
.org 0x5CB7
    JR +4 ; ahn8_fs_write_large.c:525      JR L_23
.org 0x5CB9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:527      LDI16 RP0,0
.org 0x5CBD
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:529      LDI16 RP1,14
.org 0x5CC1
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:530      ADD16 RP3,RP1
.org 0x5CC3
    RET ; ahn8_fs_write_large.c:531      RET
.org 0x5CC4
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:535      LDI16 RP1,14
.org 0x5CC8
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:536      SUB16 RP3,RP1
.org 0x5CCA
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:537      LDI16 RP1,0xA000
.org 0x5CCE
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:538      CMP16 RP3,RP1
.org 0x5CD0
    BHS +3 ; ahn8_fs_write_large.c:539      BHS +3
.org 0x5CD2
    JMP 0x7649 ; ahn8_fs_write_large.c:540      JMP __frame_fault
.org 0x5CD5
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:541      LDS16 RP0,[SP+4]
.org 0x5CD8
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:542      STXI16 [RP3+0],RP0
.org 0x5CDB
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:543      LDS16 RP0,[SP+2]
.org 0x5CDE
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:544      STXI16 [RP3+2],RP0
.org 0x5CE1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:551      LDXI16 RP0,[RP3+0]
.org 0x5CE4
    PUSH16 RP0 ; ahn8_fs_write_large.c:552      PUSH16 RP0
.org 0x5CE6
    CALL 0x5A41 ; ahn8_fs_write_large.c:553      CALL fn_fat_lba_60
.org 0x5CE9
    ADJSP +2 ; ahn8_fs_write_large.c:554      ADJSP +2
.org 0x5CEB
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:555      STXI16 [RP3+6],RP0
.org 0x5CEE
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:556      LDXI16 RP0,[RP3+0]
.org 0x5CF1
    PUSH16 RP0 ; ahn8_fs_write_large.c:557      PUSH16 RP0
.org 0x5CF3
    CALL 0x5A7F ; ahn8_fs_write_large.c:558      CALL fn_fat_offset_61
.org 0x5CF6
    ADJSP +2 ; ahn8_fs_write_large.c:559      ADJSP +2
.org 0x5CF8
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:560      STXI16 [RP3+4],RP0
.org 0x5CFB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:562      LDI16 RP0,0x0000
.org 0x5CFF
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:563      STXI16 [RP3+10],RP0
.org 0x5D02
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:565      LDXI16 RP0,[RP3+10]
.org 0x5D05
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:566      LDI16 RP1,0x0002
.org 0x5D09
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:567      CMP16 RP0,RP1
.org 0x5D0B
    BLO +3 ; ahn8_fs_write_large.c:568      BLO +3
.org 0x5D0D
    JMP 0x5DE6 ; ahn8_fs_write_large.c:569      JMP L_66
.org 0x5D10
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:571      LDXI16 RP0,[RP3+6]
.org 0x5D13
    PUSH16 RP0 ; ahn8_fs_write_large.c:572      PUSH16 RP0
.org 0x5D15
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:573      LDXI16 RP0,[RP3+10]
.org 0x5D18
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:574      LDI16 RP1,0x0201
.org 0x5D1C
    CALL 0x764C ; ahn8_fs_write_large.c:575      CALL __mul
.org 0x5D1F
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:576      MOV16 RP1,RP0
.org 0x5D21
    POP16 RP0 ; ahn8_fs_write_large.c:577      POP16 RP0
.org 0x5D23
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:578      ADD16 RP0,RP1
.org 0x5D25
    PUSH16 RP0 ; ahn8_fs_write_large.c:579      PUSH16 RP0
.org 0x5D27
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:580      LDI16 RP0,g_blockbuf_0
.org 0x5D2B
    PUSH16 RP0 ; ahn8_fs_write_large.c:581      PUSH16 RP0
.org 0x5D2D
    CALL 0x58FF ; ahn8_fs_write_large.c:582      CALL fn_rd_56
.org 0x5D30
    ADJSP +4 ; ahn8_fs_write_large.c:583      ADJSP +4
.org 0x5D32
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:584      STXI16 [RP3+8],RP0
.org 0x5D35
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:585      LDXI16 RP0,[RP3+8]
.org 0x5D38
    OR R0,R1 ; ahn8_fs_write_large.c:586      OR R0,R1
.org 0x5D3A
    BEQ +6 ; ahn8_fs_write_large.c:587      BEQ L_68
.org 0x5D3C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:589      LDXI16 RP0,[RP3+8]
.org 0x5D3F
    JMP 0x5DF0 ; ahn8_fs_write_large.c:590      JMP L_56
.org 0x5D42
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:593      LDI16 RP0,g_blockbuf_0
.org 0x5D46
    PUSH16 RP0 ; ahn8_fs_write_large.c:594      PUSH16 RP0
.org 0x5D48
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:595      LDXI16 RP0,[RP3+4]
.org 0x5D4B
    PUSH16 RP0 ; ahn8_fs_write_large.c:596      PUSH16 RP0
.org 0x5D4D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:597      LDXI16 RP0,[RP3+2]
.org 0x5D50
    PUSH16 RP0 ; ahn8_fs_write_large.c:598      PUSH16 RP0
.org 0x5D52
    CALL 0x59D8 ; ahn8_fs_write_large.c:599      CALL fn_sw_59
.org 0x5D55
    ADJSP +6 ; ahn8_fs_write_large.c:600      ADJSP +6
.org 0x5D57
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:602      LDI16 RP0,g_blockbuf_0
.org 0x5D5B
    PUSH16 RP0 ; ahn8_fs_write_large.c:603      PUSH16 RP0
.org 0x5D5D
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:604      LDXI16 RP0,[RP3+4]
.org 0x5D60
    INC16 RP0 ; ahn8_fs_write_large.c:605      INC16 RP0
.org 0x5D62
    INC16 RP0 ; ahn8_fs_write_large.c:606      INC16 RP0
.org 0x5D64
    PUSH16 RP0 ; ahn8_fs_write_large.c:607      PUSH16 RP0
.org 0x5D66
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:608      LDI16 RP0,g_blockbuf_0
.org 0x5D6A
    PUSH16 RP0 ; ahn8_fs_write_large.c:609      PUSH16 RP0
.org 0x5D6C
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:610      LDXI16 RP0,[RP3+4]
.org 0x5D6F
    INC16 RP0 ; ahn8_fs_write_large.c:611      INC16 RP0
.org 0x5D71
    INC16 RP0 ; ahn8_fs_write_large.c:612      INC16 RP0
.org 0x5D73
    PUSH16 RP0 ; ahn8_fs_write_large.c:613      PUSH16 RP0
.org 0x5D75
    CALL 0x597D ; ahn8_fs_write_large.c:614      CALL fn_w_58
.org 0x5D78
    ADJSP +4 ; ahn8_fs_write_large.c:615      ADJSP +4
.org 0x5D7A
    LDI R0,0x00 ; ahn8_fs_write_large.c:616      LDI R0,0
.org 0x5D7D
    ANDI R1,0xF0 ; ahn8_fs_write_large.c:617      ANDI R1,240
.org 0x5D80
    PUSH16 RP0 ; ahn8_fs_write_large.c:618      PUSH16 RP0
.org 0x5D82
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:619      LDXI16 RP0,[RP3+2]
.org 0x5D85
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:620      LDI16 RP1,0xFFFF
.org 0x5D89
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:621      CMP16 RP0,RP1
.org 0x5D8B
    BNE +6 ; ahn8_fs_write_large.c:622      BNE L_70
.org 0x5D8D
    LDI16 RP0,0x0FFF ; ahn8_fs_write_large.c:624      LDI16 RP0,0x0FFF
.org 0x5D91
    JR +4 ; ahn8_fs_write_large.c:625      JR L_71
.org 0x5D93
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:627      LDI16 RP0,0x0000
.org 0x5D97
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:629      MOV16 RP1,RP0
.org 0x5D99
    POP16 RP0 ; ahn8_fs_write_large.c:630      POP16 RP0
.org 0x5D9B
    OR R0,R2 ; ahn8_fs_write_large.c:631      OR R0,R2
.org 0x5D9D
    OR R1,R3 ; ahn8_fs_write_large.c:632      OR R1,R3
.org 0x5D9F
    PUSH16 RP0 ; ahn8_fs_write_large.c:633      PUSH16 RP0
.org 0x5DA1
    CALL 0x59D8 ; ahn8_fs_write_large.c:634      CALL fn_sw_59
.org 0x5DA4
    ADJSP +6 ; ahn8_fs_write_large.c:635      ADJSP +6
.org 0x5DA6
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:637      LDXI16 RP0,[RP3+6]
.org 0x5DA9
    PUSH16 RP0 ; ahn8_fs_write_large.c:638      PUSH16 RP0
.org 0x5DAB
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:639      LDXI16 RP0,[RP3+10]
.org 0x5DAE
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:640      LDI16 RP1,0x0201
.org 0x5DB2
    CALL 0x764C ; ahn8_fs_write_large.c:641      CALL __mul
.org 0x5DB5
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:642      MOV16 RP1,RP0
.org 0x5DB7
    POP16 RP0 ; ahn8_fs_write_large.c:643      POP16 RP0
.org 0x5DB9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:644      ADD16 RP0,RP1
.org 0x5DBB
    PUSH16 RP0 ; ahn8_fs_write_large.c:645      PUSH16 RP0
.org 0x5DBD
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:646      LDI16 RP0,g_blockbuf_0
.org 0x5DC1
    PUSH16 RP0 ; ahn8_fs_write_large.c:647      PUSH16 RP0
.org 0x5DC3
    CALL 0x593E ; ahn8_fs_write_large.c:648      CALL fn_wr_57
.org 0x5DC6
    ADJSP +4 ; ahn8_fs_write_large.c:649      ADJSP +4
.org 0x5DC8
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:650      STXI16 [RP3+8],RP0
.org 0x5DCB
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:651      LDXI16 RP0,[RP3+8]
.org 0x5DCE
    OR R0,R1 ; ahn8_fs_write_large.c:652      OR R0,R1
.org 0x5DD0
    BEQ +5 ; ahn8_fs_write_large.c:653      BEQ L_72
.org 0x5DD2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:655      LDXI16 RP0,[RP3+8]
.org 0x5DD5
    JR +25 ; ahn8_fs_write_large.c:656      JR L_56
.org 0x5DD7
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:661      LDXI16 RP0,[RP3+10]
.org 0x5DDA
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:662      MOV16 RP2,RP0
.org 0x5DDC
    INC16 RP0 ; ahn8_fs_write_large.c:663      INC16 RP0
.org 0x5DDE
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:664      STXI16 [RP3+10],RP0
.org 0x5DE1
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:665      MOV16 RP0,RP2
.org 0x5DE3
    JMP 0x5D02 ; ahn8_fs_write_large.c:666      JMP L_64
.org 0x5DE6
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:670      LDI16 RP0,0x0000
.org 0x5DEA
    JR +4 ; ahn8_fs_write_large.c:671      JR L_56
.org 0x5DEC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:673      LDI16 RP0,0
.org 0x5DF0
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:675      LDI16 RP1,14
.org 0x5DF4
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:676      ADD16 RP3,RP1
.org 0x5DF6
    RET ; ahn8_fs_write_large.c:677      RET
.org 0x5DF7
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:681      LDI16 RP1,10
.org 0x5DFB
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:682      SUB16 RP3,RP1
.org 0x5DFD
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:683      LDI16 RP1,0xA000
.org 0x5E01
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:684      CMP16 RP3,RP1
.org 0x5E03
    BHS +3 ; ahn8_fs_write_large.c:685      BHS +3
.org 0x5E05
    JMP 0x7649 ; ahn8_fs_write_large.c:686      JMP __frame_fault
.org 0x5E08
    LDI16 RP0,0x0041 ; ahn8_fs_write_large.c:692      LDI16 RP0,0x0041
.org 0x5E0C
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:693      STXI16 [RP3+0],RP0
.org 0x5E0F
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:695      LDXI16 RP0,[RP3+0]
.org 0x5E12
    LDI16 RP1,0x0047 ; ahn8_fs_write_large.c:696      LDI16 RP1,0x0047
.org 0x5E16
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:697      CMP16 RP0,RP1
.org 0x5E18
    BLS +3 ; ahn8_fs_write_large.c:698      BLS +3
.org 0x5E1A
    JMP 0x5FC9 ; ahn8_fs_write_large.c:699      JMP L_83
.org 0x5E1D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:701      LDXI16 RP0,[RP3+0]
.org 0x5E20
    PUSH16 RP0 ; ahn8_fs_write_large.c:702      PUSH16 RP0
.org 0x5E22
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:703      LDI16 RP0,g_blockbuf_0
.org 0x5E26
    PUSH16 RP0 ; ahn8_fs_write_large.c:704      PUSH16 RP0
.org 0x5E28
    CALL 0x58FF ; ahn8_fs_write_large.c:705      CALL fn_rd_56
.org 0x5E2B
    ADJSP +4 ; ahn8_fs_write_large.c:706      ADJSP +4
.org 0x5E2D
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:707      STXI16 [RP3+2],RP0
.org 0x5E30
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:708      LDXI16 RP0,[RP3+2]
.org 0x5E33
    OR R0,R1 ; ahn8_fs_write_large.c:709      OR R0,R1
.org 0x5E35
    BEQ +6 ; ahn8_fs_write_large.c:710      BEQ L_85
.org 0x5E37
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:712      LDXI16 RP0,[RP3+2]
.org 0x5E3A
    JMP 0x5FD3 ; ahn8_fs_write_large.c:713      JMP L_74
.org 0x5E3D
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:716      LDI16 RP0,g_blockbuf_0
.org 0x5E41
    PUSH16 RP0 ; ahn8_fs_write_large.c:717      PUSH16 RP0
.org 0x5E43
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:718      LDI16 RP0,0x0000
.org 0x5E47
    PUSH16 RP0 ; ahn8_fs_write_large.c:719      PUSH16 RP0
.org 0x5E49
    CALL 0x597D ; ahn8_fs_write_large.c:720      CALL fn_w_58
.org 0x5E4C
    ADJSP +4 ; ahn8_fs_write_large.c:721      ADJSP +4
.org 0x5E4E
    LDI16 RP1,0x5252 ; ahn8_fs_write_large.c:722      LDI16 RP1,0x5252
.org 0x5E52
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:723      CMP16 RP0,RP1
.org 0x5E54
    BNE +45 ; ahn8_fs_write_large.c:724      BNE L_97
.org 0x5E56
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:726      LDI16 RP0,g_blockbuf_0
.org 0x5E5A
    PUSH16 RP0 ; ahn8_fs_write_large.c:727      PUSH16 RP0
.org 0x5E5C
    LDI16 RP0,0x0002 ; ahn8_fs_write_large.c:728      LDI16 RP0,0x0002
.org 0x5E60
    PUSH16 RP0 ; ahn8_fs_write_large.c:729      PUSH16 RP0
.org 0x5E62
    CALL 0x597D ; ahn8_fs_write_large.c:730      CALL fn_w_58
.org 0x5E65
    ADJSP +4 ; ahn8_fs_write_large.c:731      ADJSP +4
.org 0x5E67
    LDI16 RP1,0x4161 ; ahn8_fs_write_large.c:732      LDI16 RP1,0x4161
.org 0x5E6B
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:733      CMP16 RP0,RP1
.org 0x5E6D
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:734      LDI16 RP0,1
.org 0x5E71
    BNE +4 ; ahn8_fs_write_large.c:735      BNE +4
.org 0x5E73
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:736      LDI16 RP0,0
.org 0x5E77
    OR R0,R1 ; ahn8_fs_write_large.c:737      OR R0,R1
.org 0x5E79
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:738      LDI16 RP0,0
.org 0x5E7D
    BEQ +2 ; ahn8_fs_write_large.c:739      BEQ +2
.org 0x5E7F
    INC16 RP0 ; ahn8_fs_write_large.c:740      INC16 RP0
.org 0x5E81
    JR +4 ; ahn8_fs_write_large.c:741      JR L_98
.org 0x5E83
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:743      LDI16 RP0,1
.org 0x5E87
    OR R0,R1 ; ahn8_fs_write_large.c:745      OR R0,R1
.org 0x5E89
    BNE +45 ; ahn8_fs_write_large.c:746      BNE L_95
.org 0x5E8B
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:749      LDI16 RP0,g_blockbuf_0
.org 0x5E8F
    PUSH16 RP0 ; ahn8_fs_write_large.c:750      PUSH16 RP0
.org 0x5E91
    LDI16 RP0,0x01E4 ; ahn8_fs_write_large.c:751      LDI16 RP0,0x01E4
.org 0x5E95
    PUSH16 RP0 ; ahn8_fs_write_large.c:752      PUSH16 RP0
.org 0x5E97
    CALL 0x597D ; ahn8_fs_write_large.c:753      CALL fn_w_58
.org 0x5E9A
    ADJSP +4 ; ahn8_fs_write_large.c:754      ADJSP +4
.org 0x5E9C
    LDI16 RP1,0x7272 ; ahn8_fs_write_large.c:755      LDI16 RP1,0x7272
.org 0x5EA0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:756      CMP16 RP0,RP1
.org 0x5EA2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:757      LDI16 RP0,1
.org 0x5EA6
    BNE +4 ; ahn8_fs_write_large.c:758      BNE +4
.org 0x5EA8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:759      LDI16 RP0,0
.org 0x5EAC
    OR R0,R1 ; ahn8_fs_write_large.c:761      OR R0,R1
.org 0x5EAE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:762      LDI16 RP0,0
.org 0x5EB2
    BEQ +2 ; ahn8_fs_write_large.c:763      BEQ +2
.org 0x5EB4
    INC16 RP0 ; ahn8_fs_write_large.c:764      INC16 RP0
.org 0x5EB6
    JR +4 ; ahn8_fs_write_large.c:765      JR L_96
.org 0x5EB8
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:767      LDI16 RP0,1
.org 0x5EBC
    OR R0,R1 ; ahn8_fs_write_large.c:770      OR R0,R1
.org 0x5EBE
    BNE +45 ; ahn8_fs_write_large.c:771      BNE L_93
.org 0x5EC0
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:773      LDI16 RP0,g_blockbuf_0
.org 0x5EC4
    PUSH16 RP0 ; ahn8_fs_write_large.c:774      PUSH16 RP0
.org 0x5EC6
    LDI16 RP0,0x01E6 ; ahn8_fs_write_large.c:775      LDI16 RP0,0x01E6
.org 0x5ECA
    PUSH16 RP0 ; ahn8_fs_write_large.c:776      PUSH16 RP0
.org 0x5ECC
    CALL 0x597D ; ahn8_fs_write_large.c:777      CALL fn_w_58
.org 0x5ECF
    ADJSP +4 ; ahn8_fs_write_large.c:778      ADJSP +4
.org 0x5ED1
    LDI16 RP1,0x6141 ; ahn8_fs_write_large.c:779      LDI16 RP1,0x6141
.org 0x5ED5
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:780      CMP16 RP0,RP1
.org 0x5ED7
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:781      LDI16 RP0,1
.org 0x5EDB
    BNE +4 ; ahn8_fs_write_large.c:782      BNE +4
.org 0x5EDD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:783      LDI16 RP0,0
.org 0x5EE1
    OR R0,R1 ; ahn8_fs_write_large.c:784      OR R0,R1
.org 0x5EE3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:785      LDI16 RP0,0
.org 0x5EE7
    BEQ +2 ; ahn8_fs_write_large.c:786      BEQ +2
.org 0x5EE9
    INC16 RP0 ; ahn8_fs_write_large.c:787      INC16 RP0
.org 0x5EEB
    JR +4 ; ahn8_fs_write_large.c:788      JR L_94
.org 0x5EED
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:790      LDI16 RP0,1
.org 0x5EF1
    OR R0,R1 ; ahn8_fs_write_large.c:792      OR R0,R1
.org 0x5EF3
    BNE +45 ; ahn8_fs_write_large.c:793      BNE L_91
.org 0x5EF5
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:796      LDI16 RP0,g_blockbuf_0
.org 0x5EF9
    PUSH16 RP0 ; ahn8_fs_write_large.c:797      PUSH16 RP0
.org 0x5EFB
    LDI16 RP0,0x01FC ; ahn8_fs_write_large.c:798      LDI16 RP0,0x01FC
.org 0x5EFF
    PUSH16 RP0 ; ahn8_fs_write_large.c:799      PUSH16 RP0
.org 0x5F01
    CALL 0x597D ; ahn8_fs_write_large.c:800      CALL fn_w_58
.org 0x5F04
    ADJSP +4 ; ahn8_fs_write_large.c:801      ADJSP +4
.org 0x5F06
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:802      LDI16 RP1,0x0000
.org 0x5F0A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:803      CMP16 RP0,RP1
.org 0x5F0C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:804      LDI16 RP0,1
.org 0x5F10
    BNE +4 ; ahn8_fs_write_large.c:805      BNE +4
.org 0x5F12
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:806      LDI16 RP0,0
.org 0x5F16
    OR R0,R1 ; ahn8_fs_write_large.c:808      OR R0,R1
.org 0x5F18
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:809      LDI16 RP0,0
.org 0x5F1C
    BEQ +2 ; ahn8_fs_write_large.c:810      BEQ +2
.org 0x5F1E
    INC16 RP0 ; ahn8_fs_write_large.c:811      INC16 RP0
.org 0x5F20
    JR +4 ; ahn8_fs_write_large.c:812      JR L_92
.org 0x5F22
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:814      LDI16 RP0,1
.org 0x5F26
    OR R0,R1 ; ahn8_fs_write_large.c:817      OR R0,R1
.org 0x5F28
    BNE +45 ; ahn8_fs_write_large.c:818      BNE L_89
.org 0x5F2A
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:820      LDI16 RP0,g_blockbuf_0
.org 0x5F2E
    PUSH16 RP0 ; ahn8_fs_write_large.c:821      PUSH16 RP0
.org 0x5F30
    LDI16 RP0,0x01FE ; ahn8_fs_write_large.c:822      LDI16 RP0,0x01FE
.org 0x5F34
    PUSH16 RP0 ; ahn8_fs_write_large.c:823      PUSH16 RP0
.org 0x5F36
    CALL 0x597D ; ahn8_fs_write_large.c:824      CALL fn_w_58
.org 0x5F39
    ADJSP +4 ; ahn8_fs_write_large.c:825      ADJSP +4
.org 0x5F3B
    LDI16 RP1,0xAA55 ; ahn8_fs_write_large.c:826      LDI16 RP1,0xAA55
.org 0x5F3F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:827      CMP16 RP0,RP1
.org 0x5F41
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:828      LDI16 RP0,1
.org 0x5F45
    BNE +4 ; ahn8_fs_write_large.c:829      BNE +4
.org 0x5F47
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:830      LDI16 RP0,0
.org 0x5F4B
    OR R0,R1 ; ahn8_fs_write_large.c:831      OR R0,R1
.org 0x5F4D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:832      LDI16 RP0,0
.org 0x5F51
    BEQ +2 ; ahn8_fs_write_large.c:833      BEQ +2
.org 0x5F53
    INC16 RP0 ; ahn8_fs_write_large.c:834      INC16 RP0
.org 0x5F55
    JR +4 ; ahn8_fs_write_large.c:835      JR L_90
.org 0x5F57
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:837      LDI16 RP0,1
.org 0x5F5B
    OR R0,R1 ; ahn8_fs_write_large.c:840      OR R0,R1
.org 0x5F5D
    BEQ +6 ; ahn8_fs_write_large.c:841      BEQ L_87
.org 0x5F5F
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:844      LDI16 RP0,0x0101
.org 0x5F63
    JR +110 ; ahn8_fs_write_large.c:845      JR L_74
.org 0x5F65
    LDI16 RP0,0x01E8 ; ahn8_fs_write_large.c:848      LDI16 RP0,0x01E8
.org 0x5F69
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:849      STXI16 [RP3+4],RP0
.org 0x5F6C
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:851      LDXI16 RP0,[RP3+4]
.org 0x5F6F
    LDI16 RP1,0x01F0 ; ahn8_fs_write_large.c:852      LDI16 RP1,0x01F0
.org 0x5F73
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:853      CMP16 RP0,RP1
.org 0x5F75
    BHS +36 ; ahn8_fs_write_large.c:854      BHS L_102
.org 0x5F77
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:856      LDI16 RP0,g_blockbuf_0
.org 0x5F7B
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:857      LDXI16 RP1,[RP3+4]
.org 0x5F7E
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:858      ADD16 RP0,RP1
.org 0x5F80
    PUSH16 RP0 ; ahn8_fs_write_large.c:859      PUSH16 RP0
.org 0x5F82
    LDI16 RP0,0x00FF ; ahn8_fs_write_large.c:860      LDI16 RP0,0x00FF
.org 0x5F86
    LDI R1,0x00 ; ahn8_fs_write_large.c:861      LDI R1,0
.org 0x5F89
    POP16 RP1 ; ahn8_fs_write_large.c:862      POP16 RP1
.org 0x5F8B
    STX [RP1],R0 ; ahn8_fs_write_large.c:863      STX [RP1],R0
.org 0x5F8D
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:865      LDXI16 RP0,[RP3+4]
.org 0x5F90
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:866      MOV16 RP2,RP0
.org 0x5F92
    INC16 RP0 ; ahn8_fs_write_large.c:867      INC16 RP0
.org 0x5F94
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:868      STXI16 [RP3+4],RP0
.org 0x5F97
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:869      MOV16 RP0,RP2
.org 0x5F99
    JR -47 ; ahn8_fs_write_large.c:870      JR L_100
.org 0x5F9B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:874      LDXI16 RP0,[RP3+0]
.org 0x5F9E
    PUSH16 RP0 ; ahn8_fs_write_large.c:875      PUSH16 RP0
.org 0x5FA0
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:876      LDI16 RP0,g_blockbuf_0
.org 0x5FA4
    PUSH16 RP0 ; ahn8_fs_write_large.c:877      PUSH16 RP0
.org 0x5FA6
    CALL 0x593E ; ahn8_fs_write_large.c:878      CALL fn_wr_57
.org 0x5FA9
    ADJSP +4 ; ahn8_fs_write_large.c:879      ADJSP +4
.org 0x5FAB
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:880      STXI16 [RP3+2],RP0
.org 0x5FAE
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:881      LDXI16 RP0,[RP3+2]
.org 0x5FB1
    OR R0,R1 ; ahn8_fs_write_large.c:882      OR R0,R1
.org 0x5FB3
    BEQ +5 ; ahn8_fs_write_large.c:883      BEQ L_103
.org 0x5FB5
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:885      LDXI16 RP0,[RP3+2]
.org 0x5FB8
    JR +25 ; ahn8_fs_write_large.c:886      JR L_74
.org 0x5FBA
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:891      LDXI16 RP0,[RP3+0]
.org 0x5FBD
    LDI16 RP1,0x0006 ; ahn8_fs_write_large.c:892      LDI16 RP1,0x0006
.org 0x5FC1
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:893      ADD16 RP0,RP1
.org 0x5FC3
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:894      STXI16 [RP3+0],RP0
.org 0x5FC6
    JMP 0x5E0F ; ahn8_fs_write_large.c:895      JMP L_81
.org 0x5FC9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:899      LDI16 RP0,0x0000
.org 0x5FCD
    JR +4 ; ahn8_fs_write_large.c:900      JR L_74
.org 0x5FCF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:902      LDI16 RP0,0
.org 0x5FD3
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:904      LDI16 RP1,10
.org 0x5FD7
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:905      ADD16 RP3,RP1
.org 0x5FD9
    RET ; ahn8_fs_write_large.c:906      RET
.org 0x5FDA
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:910      LDI16 RP1,10
.org 0x5FDE
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:911      SUB16 RP3,RP1
.org 0x5FE0
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:912      LDI16 RP1,0xA000
.org 0x5FE4
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:913      CMP16 RP3,RP1
.org 0x5FE6
    BHS +3 ; ahn8_fs_write_large.c:914      BHS +3
.org 0x5FE8
    JMP 0x7649 ; ahn8_fs_write_large.c:915      JMP __frame_fault
.org 0x5FEB
    CALL 0x3E57 ; ahn8_fs_write_large.c:919      CALL c_61686E385F66735F6D6F756E74
.org 0x5FEE
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:920      STXI16 [RP3+0],RP0
.org 0x5FF1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:921      LDXI16 RP0,[RP3+0]
.org 0x5FF4
    OR R0,R1 ; ahn8_fs_write_large.c:922      OR R0,R1
.org 0x5FF6
    BEQ +6 ; ahn8_fs_write_large.c:923      BEQ L_109
.org 0x5FF8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:925      LDXI16 RP0,[RP3+0]
.org 0x5FFB
    JMP 0x647E ; ahn8_fs_write_large.c:926      JMP L_105
.org 0x5FFE
    CALL 0x4D3D ; ahn8_fs_write_large.c:929      CALL c_61686E385F66735F636C6F7365
.org 0x6001
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:931      LDI16 RP0,0x0000
.org 0x6005
    PUSH16 RP0 ; ahn8_fs_write_large.c:932      PUSH16 RP0
.org 0x6007
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:933      LDI16 RP0,g_blockbuf_0
.org 0x600B
    PUSH16 RP0 ; ahn8_fs_write_large.c:934      PUSH16 RP0
.org 0x600D
    CALL 0x58FF ; ahn8_fs_write_large.c:935      CALL fn_rd_56
.org 0x6010
    ADJSP +4 ; ahn8_fs_write_large.c:936      ADJSP +4
.org 0x6012
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:937      STXI16 [RP3+0],RP0
.org 0x6015
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:938      LDXI16 RP0,[RP3+0]
.org 0x6018
    OR R0,R1 ; ahn8_fs_write_large.c:939      OR R0,R1
.org 0x601A
    BEQ +6 ; ahn8_fs_write_large.c:940      BEQ L_111
.org 0x601C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:942      LDXI16 RP0,[RP3+0]
.org 0x601F
    JMP 0x647E ; ahn8_fs_write_large.c:943      JMP L_105
.org 0x6022
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:946      LDI16 RP0,g_blockbuf_0
.org 0x6026
    PUSH16 RP0 ; ahn8_fs_write_large.c:947      PUSH16 RP0
.org 0x6028
    LDI16 RP0,0x01C6 ; ahn8_fs_write_large.c:948      LDI16 RP0,0x01C6
.org 0x602C
    PUSH16 RP0 ; ahn8_fs_write_large.c:949      PUSH16 RP0
.org 0x602E
    CALL 0x597D ; ahn8_fs_write_large.c:950      CALL fn_w_58
.org 0x6031
    ADJSP +4 ; ahn8_fs_write_large.c:951      ADJSP +4
.org 0x6033
    LDI16 RP1,0x0040 ; ahn8_fs_write_large.c:952      LDI16 RP1,0x0040
.org 0x6037
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:953      CMP16 RP0,RP1
.org 0x6039
    BNE +45 ; ahn8_fs_write_large.c:954      BNE L_119
.org 0x603B
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:956      LDI16 RP0,g_blockbuf_0
.org 0x603F
    PUSH16 RP0 ; ahn8_fs_write_large.c:957      PUSH16 RP0
.org 0x6041
    LDI16 RP0,0x01C8 ; ahn8_fs_write_large.c:958      LDI16 RP0,0x01C8
.org 0x6045
    PUSH16 RP0 ; ahn8_fs_write_large.c:959      PUSH16 RP0
.org 0x6047
    CALL 0x597D ; ahn8_fs_write_large.c:960      CALL fn_w_58
.org 0x604A
    ADJSP +4 ; ahn8_fs_write_large.c:961      ADJSP +4
.org 0x604C
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:962      LDI16 RP1,0x0000
.org 0x6050
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:963      CMP16 RP0,RP1
.org 0x6052
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:964      LDI16 RP0,1
.org 0x6056
    BNE +4 ; ahn8_fs_write_large.c:965      BNE +4
.org 0x6058
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:966      LDI16 RP0,0
.org 0x605C
    OR R0,R1 ; ahn8_fs_write_large.c:967      OR R0,R1
.org 0x605E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:968      LDI16 RP0,0
.org 0x6062
    BEQ +2 ; ahn8_fs_write_large.c:969      BEQ +2
.org 0x6064
    INC16 RP0 ; ahn8_fs_write_large.c:970      INC16 RP0
.org 0x6066
    JR +4 ; ahn8_fs_write_large.c:971      JR L_120
.org 0x6068
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:973      LDI16 RP0,1
.org 0x606C
    OR R0,R1 ; ahn8_fs_write_large.c:975      OR R0,R1
.org 0x606E
    BNE +45 ; ahn8_fs_write_large.c:976      BNE L_117
.org 0x6070
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:979      LDI16 RP0,g_blockbuf_0
.org 0x6074
    PUSH16 RP0 ; ahn8_fs_write_large.c:980      PUSH16 RP0
.org 0x6076
    LDI16 RP0,0x01CA ; ahn8_fs_write_large.c:981      LDI16 RP0,0x01CA
.org 0x607A
    PUSH16 RP0 ; ahn8_fs_write_large.c:982      PUSH16 RP0
.org 0x607C
    CALL 0x597D ; ahn8_fs_write_large.c:983      CALL fn_w_58
.org 0x607F
    ADJSP +4 ; ahn8_fs_write_large.c:984      ADJSP +4
.org 0x6081
    LDI16 RP1,0x0422 ; ahn8_fs_write_large.c:985      LDI16 RP1,0x0422
.org 0x6085
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:986      CMP16 RP0,RP1
.org 0x6087
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:987      LDI16 RP0,1
.org 0x608B
    BNE +4 ; ahn8_fs_write_large.c:988      BNE +4
.org 0x608D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:989      LDI16 RP0,0
.org 0x6091
    OR R0,R1 ; ahn8_fs_write_large.c:991      OR R0,R1
.org 0x6093
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:992      LDI16 RP0,0
.org 0x6097
    BEQ +2 ; ahn8_fs_write_large.c:993      BEQ +2
.org 0x6099
    INC16 RP0 ; ahn8_fs_write_large.c:994      INC16 RP0
.org 0x609B
    JR +4 ; ahn8_fs_write_large.c:995      JR L_118
.org 0x609D
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:997      LDI16 RP0,1
.org 0x60A1
    OR R0,R1 ; ahn8_fs_write_large.c:1000      OR R0,R1
.org 0x60A3
    BNE +45 ; ahn8_fs_write_large.c:1001      BNE L_115
.org 0x60A5
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1003      LDI16 RP0,g_blockbuf_0
.org 0x60A9
    PUSH16 RP0 ; ahn8_fs_write_large.c:1004      PUSH16 RP0
.org 0x60AB
    LDI16 RP0,0x01CC ; ahn8_fs_write_large.c:1005      LDI16 RP0,0x01CC
.org 0x60AF
    PUSH16 RP0 ; ahn8_fs_write_large.c:1006      PUSH16 RP0
.org 0x60B1
    CALL 0x597D ; ahn8_fs_write_large.c:1007      CALL fn_w_58
.org 0x60B4
    ADJSP +4 ; ahn8_fs_write_large.c:1008      ADJSP +4
.org 0x60B6
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1009      LDI16 RP1,0x0001
.org 0x60BA
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1010      CMP16 RP0,RP1
.org 0x60BC
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1011      LDI16 RP0,1
.org 0x60C0
    BNE +4 ; ahn8_fs_write_large.c:1012      BNE +4
.org 0x60C2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1013      LDI16 RP0,0
.org 0x60C6
    OR R0,R1 ; ahn8_fs_write_large.c:1014      OR R0,R1
.org 0x60C8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1015      LDI16 RP0,0
.org 0x60CC
    BEQ +2 ; ahn8_fs_write_large.c:1016      BEQ +2
.org 0x60CE
    INC16 RP0 ; ahn8_fs_write_large.c:1017      INC16 RP0
.org 0x60D0
    JR +4 ; ahn8_fs_write_large.c:1018      JR L_116
.org 0x60D2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1020      LDI16 RP0,1
.org 0x60D6
    OR R0,R1 ; ahn8_fs_write_large.c:1023      OR R0,R1
.org 0x60D8
    BEQ +7 ; ahn8_fs_write_large.c:1024      BEQ L_113
.org 0x60DA
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1027      LDI16 RP0,0x010A
.org 0x60DE
    JMP 0x647E ; ahn8_fs_write_large.c:1028      JMP L_105
.org 0x60E1
    LDI16 RP0,0x0040 ; ahn8_fs_write_large.c:1031      LDI16 RP0,0x0040
.org 0x60E5
    PUSH16 RP0 ; ahn8_fs_write_large.c:1032      PUSH16 RP0
.org 0x60E7
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1033      LDI16 RP0,g_blockbuf_0
.org 0x60EB
    PUSH16 RP0 ; ahn8_fs_write_large.c:1034      PUSH16 RP0
.org 0x60ED
    CALL 0x58FF ; ahn8_fs_write_large.c:1035      CALL fn_rd_56
.org 0x60F0
    ADJSP +4 ; ahn8_fs_write_large.c:1036      ADJSP +4
.org 0x60F2
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1037      STXI16 [RP3+0],RP0
.org 0x60F5
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1038      LDXI16 RP0,[RP3+0]
.org 0x60F8
    OR R0,R1 ; ahn8_fs_write_large.c:1039      OR R0,R1
.org 0x60FA
    BEQ +6 ; ahn8_fs_write_large.c:1040      BEQ L_121
.org 0x60FC
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1042      LDXI16 RP0,[RP3+0]
.org 0x60FF
    JMP 0x647E ; ahn8_fs_write_large.c:1043      JMP L_105
.org 0x6102
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1046      LDI16 RP0,g_blockbuf_0
.org 0x6106
    LDI16 RP1,0x000D ; ahn8_fs_write_large.c:1047      LDI16 RP1,0x000D
.org 0x610A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1048      ADD16 RP0,RP1
.org 0x610C
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1049      LDX R0,[RP0]
.org 0x610E
    LDI R1,0x00 ; ahn8_fs_write_large.c:1050      LDI R1,0
.org 0x6111
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1051      LDI16 RP1,0x0001
.org 0x6115
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1052      CMP16 RP0,RP1
.org 0x6117
    BNE +45 ; ahn8_fs_write_large.c:1053      BNE L_143
.org 0x6119
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1055      LDI16 RP0,g_blockbuf_0
.org 0x611D
    PUSH16 RP0 ; ahn8_fs_write_large.c:1056      PUSH16 RP0
.org 0x611F
    LDI16 RP0,0x000E ; ahn8_fs_write_large.c:1057      LDI16 RP0,0x000E
.org 0x6123
    PUSH16 RP0 ; ahn8_fs_write_large.c:1058      PUSH16 RP0
.org 0x6125
    CALL 0x597D ; ahn8_fs_write_large.c:1059      CALL fn_w_58
.org 0x6128
    ADJSP +4 ; ahn8_fs_write_large.c:1060      ADJSP +4
.org 0x612A
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:1061      LDI16 RP1,0x0020
.org 0x612E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1062      CMP16 RP0,RP1
.org 0x6130
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1063      LDI16 RP0,1
.org 0x6134
    BNE +4 ; ahn8_fs_write_large.c:1064      BNE +4
.org 0x6136
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1065      LDI16 RP0,0
.org 0x613A
    OR R0,R1 ; ahn8_fs_write_large.c:1066      OR R0,R1
.org 0x613C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1067      LDI16 RP0,0
.org 0x6140
    BEQ +2 ; ahn8_fs_write_large.c:1068      BEQ +2
.org 0x6142
    INC16 RP0 ; ahn8_fs_write_large.c:1069      INC16 RP0
.org 0x6144
    JR +4 ; ahn8_fs_write_large.c:1070      JR L_144
.org 0x6146
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1072      LDI16 RP0,1
.org 0x614A
    OR R0,R1 ; ahn8_fs_write_large.c:1074      OR R0,R1
.org 0x614C
    BNE +43 ; ahn8_fs_write_large.c:1075      BNE L_141
.org 0x614E
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1077      LDI16 RP0,g_blockbuf_0
.org 0x6152
    LDI16 RP1,0x0010 ; ahn8_fs_write_large.c:1078      LDI16 RP1,0x0010
.org 0x6156
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1079      ADD16 RP0,RP1
.org 0x6158
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1080      LDX R0,[RP0]
.org 0x615A
    LDI R1,0x00 ; ahn8_fs_write_large.c:1081      LDI R1,0
.org 0x615D
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:1082      LDI16 RP1,0x0002
.org 0x6161
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1083      CMP16 RP0,RP1
.org 0x6163
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1084      LDI16 RP0,1
.org 0x6167
    BNE +4 ; ahn8_fs_write_large.c:1085      BNE +4
.org 0x6169
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1086      LDI16 RP0,0
.org 0x616D
    OR R0,R1 ; ahn8_fs_write_large.c:1087      OR R0,R1
.org 0x616F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1088      LDI16 RP0,0
.org 0x6173
    BEQ +2 ; ahn8_fs_write_large.c:1089      BEQ +2
.org 0x6175
    INC16 RP0 ; ahn8_fs_write_large.c:1090      INC16 RP0
.org 0x6177
    JR +4 ; ahn8_fs_write_large.c:1091      JR L_142
.org 0x6179
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1093      LDI16 RP0,1
.org 0x617D
    OR R0,R1 ; ahn8_fs_write_large.c:1095      OR R0,R1
.org 0x617F
    BNE +45 ; ahn8_fs_write_large.c:1096      BNE L_139
.org 0x6181
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1099      LDI16 RP0,g_blockbuf_0
.org 0x6185
    PUSH16 RP0 ; ahn8_fs_write_large.c:1100      PUSH16 RP0
.org 0x6187
    LDI16 RP0,0x0020 ; ahn8_fs_write_large.c:1101      LDI16 RP0,0x0020
.org 0x618B
    PUSH16 RP0 ; ahn8_fs_write_large.c:1102      PUSH16 RP0
.org 0x618D
    CALL 0x597D ; ahn8_fs_write_large.c:1103      CALL fn_w_58
.org 0x6190
    ADJSP +4 ; ahn8_fs_write_large.c:1104      ADJSP +4
.org 0x6192
    LDI16 RP1,0x0422 ; ahn8_fs_write_large.c:1105      LDI16 RP1,0x0422
.org 0x6196
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1106      CMP16 RP0,RP1
.org 0x6198
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1107      LDI16 RP0,1
.org 0x619C
    BNE +4 ; ahn8_fs_write_large.c:1108      BNE +4
.org 0x619E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1109      LDI16 RP0,0
.org 0x61A2
    OR R0,R1 ; ahn8_fs_write_large.c:1111      OR R0,R1
.org 0x61A4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1112      LDI16 RP0,0
.org 0x61A8
    BEQ +2 ; ahn8_fs_write_large.c:1113      BEQ +2
.org 0x61AA
    INC16 RP0 ; ahn8_fs_write_large.c:1114      INC16 RP0
.org 0x61AC
    JR +4 ; ahn8_fs_write_large.c:1115      JR L_140
.org 0x61AE
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1117      LDI16 RP0,1
.org 0x61B2
    OR R0,R1 ; ahn8_fs_write_large.c:1120      OR R0,R1
.org 0x61B4
    BNE +45 ; ahn8_fs_write_large.c:1121      BNE L_137
.org 0x61B6
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1123      LDI16 RP0,g_blockbuf_0
.org 0x61BA
    PUSH16 RP0 ; ahn8_fs_write_large.c:1124      PUSH16 RP0
.org 0x61BC
    LDI16 RP0,0x0022 ; ahn8_fs_write_large.c:1125      LDI16 RP0,0x0022
.org 0x61C0
    PUSH16 RP0 ; ahn8_fs_write_large.c:1126      PUSH16 RP0
.org 0x61C2
    CALL 0x597D ; ahn8_fs_write_large.c:1127      CALL fn_w_58
.org 0x61C5
    ADJSP +4 ; ahn8_fs_write_large.c:1128      ADJSP +4
.org 0x61C7
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1129      LDI16 RP1,0x0001
.org 0x61CB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1130      CMP16 RP0,RP1
.org 0x61CD
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1131      LDI16 RP0,1
.org 0x61D1
    BNE +4 ; ahn8_fs_write_large.c:1132      BNE +4
.org 0x61D3
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1133      LDI16 RP0,0
.org 0x61D7
    OR R0,R1 ; ahn8_fs_write_large.c:1134      OR R0,R1
.org 0x61D9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1135      LDI16 RP0,0
.org 0x61DD
    BEQ +2 ; ahn8_fs_write_large.c:1136      BEQ +2
.org 0x61DF
    INC16 RP0 ; ahn8_fs_write_large.c:1137      INC16 RP0
.org 0x61E1
    JR +4 ; ahn8_fs_write_large.c:1138      JR L_138
.org 0x61E3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1140      LDI16 RP0,1
.org 0x61E7
    OR R0,R1 ; ahn8_fs_write_large.c:1142      OR R0,R1
.org 0x61E9
    BNE +45 ; ahn8_fs_write_large.c:1143      BNE L_135
.org 0x61EB
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1146      LDI16 RP0,g_blockbuf_0
.org 0x61EF
    PUSH16 RP0 ; ahn8_fs_write_large.c:1147      PUSH16 RP0
.org 0x61F1
    LDI16 RP0,0x0024 ; ahn8_fs_write_large.c:1148      LDI16 RP0,0x0024
.org 0x61F5
    PUSH16 RP0 ; ahn8_fs_write_large.c:1149      PUSH16 RP0
.org 0x61F7
    CALL 0x597D ; ahn8_fs_write_large.c:1150      CALL fn_w_58
.org 0x61FA
    ADJSP +4 ; ahn8_fs_write_large.c:1151      ADJSP +4
.org 0x61FC
    LDI16 RP1,0x0201 ; ahn8_fs_write_large.c:1152      LDI16 RP1,0x0201
.org 0x6200
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1153      CMP16 RP0,RP1
.org 0x6202
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1154      LDI16 RP0,1
.org 0x6206
    BNE +4 ; ahn8_fs_write_large.c:1155      BNE +4
.org 0x6208
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1156      LDI16 RP0,0
.org 0x620C
    OR R0,R1 ; ahn8_fs_write_large.c:1158      OR R0,R1
.org 0x620E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1159      LDI16 RP0,0
.org 0x6212
    BEQ +2 ; ahn8_fs_write_large.c:1160      BEQ +2
.org 0x6214
    INC16 RP0 ; ahn8_fs_write_large.c:1161      INC16 RP0
.org 0x6216
    JR +4 ; ahn8_fs_write_large.c:1162      JR L_136
.org 0x6218
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1164      LDI16 RP0,1
.org 0x621C
    OR R0,R1 ; ahn8_fs_write_large.c:1167      OR R0,R1
.org 0x621E
    BNE +45 ; ahn8_fs_write_large.c:1168      BNE L_133
.org 0x6220
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1170      LDI16 RP0,g_blockbuf_0
.org 0x6224
    PUSH16 RP0 ; ahn8_fs_write_large.c:1171      PUSH16 RP0
.org 0x6226
    LDI16 RP0,0x0026 ; ahn8_fs_write_large.c:1172      LDI16 RP0,0x0026
.org 0x622A
    PUSH16 RP0 ; ahn8_fs_write_large.c:1173      PUSH16 RP0
.org 0x622C
    CALL 0x597D ; ahn8_fs_write_large.c:1174      CALL fn_w_58
.org 0x622F
    ADJSP +4 ; ahn8_fs_write_large.c:1175      ADJSP +4
.org 0x6231
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:1176      LDI16 RP1,0x0000
.org 0x6235
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1177      CMP16 RP0,RP1
.org 0x6237
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1178      LDI16 RP0,1
.org 0x623B
    BNE +4 ; ahn8_fs_write_large.c:1179      BNE +4
.org 0x623D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1180      LDI16 RP0,0
.org 0x6241
    OR R0,R1 ; ahn8_fs_write_large.c:1181      OR R0,R1
.org 0x6243
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1182      LDI16 RP0,0
.org 0x6247
    BEQ +2 ; ahn8_fs_write_large.c:1183      BEQ +2
.org 0x6249
    INC16 RP0 ; ahn8_fs_write_large.c:1184      INC16 RP0
.org 0x624B
    JR +4 ; ahn8_fs_write_large.c:1185      JR L_134
.org 0x624D
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1187      LDI16 RP0,1
.org 0x6251
    OR R0,R1 ; ahn8_fs_write_large.c:1189      OR R0,R1
.org 0x6253
    BNE +45 ; ahn8_fs_write_large.c:1190      BNE L_131
.org 0x6255
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1193      LDI16 RP0,g_blockbuf_0
.org 0x6259
    PUSH16 RP0 ; ahn8_fs_write_large.c:1194      PUSH16 RP0
.org 0x625B
    LDI16 RP0,0x002C ; ahn8_fs_write_large.c:1195      LDI16 RP0,0x002C
.org 0x625F
    PUSH16 RP0 ; ahn8_fs_write_large.c:1196      PUSH16 RP0
.org 0x6261
    CALL 0x597D ; ahn8_fs_write_large.c:1197      CALL fn_w_58
.org 0x6264
    ADJSP +4 ; ahn8_fs_write_large.c:1198      ADJSP +4
.org 0x6266
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:1199      LDI16 RP1,0x0002
.org 0x626A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1200      CMP16 RP0,RP1
.org 0x626C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1201      LDI16 RP0,1
.org 0x6270
    BNE +4 ; ahn8_fs_write_large.c:1202      BNE +4
.org 0x6272
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1203      LDI16 RP0,0
.org 0x6276
    OR R0,R1 ; ahn8_fs_write_large.c:1205      OR R0,R1
.org 0x6278
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1206      LDI16 RP0,0
.org 0x627C
    BEQ +2 ; ahn8_fs_write_large.c:1207      BEQ +2
.org 0x627E
    INC16 RP0 ; ahn8_fs_write_large.c:1208      INC16 RP0
.org 0x6280
    JR +4 ; ahn8_fs_write_large.c:1209      JR L_132
.org 0x6282
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1211      LDI16 RP0,1
.org 0x6286
    OR R0,R1 ; ahn8_fs_write_large.c:1214      OR R0,R1
.org 0x6288
    BNE +45 ; ahn8_fs_write_large.c:1215      BNE L_129
.org 0x628A
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1217      LDI16 RP0,g_blockbuf_0
.org 0x628E
    PUSH16 RP0 ; ahn8_fs_write_large.c:1218      PUSH16 RP0
.org 0x6290
    LDI16 RP0,0x002E ; ahn8_fs_write_large.c:1219      LDI16 RP0,0x002E
.org 0x6294
    PUSH16 RP0 ; ahn8_fs_write_large.c:1220      PUSH16 RP0
.org 0x6296
    CALL 0x597D ; ahn8_fs_write_large.c:1221      CALL fn_w_58
.org 0x6299
    ADJSP +4 ; ahn8_fs_write_large.c:1222      ADJSP +4
.org 0x629B
    LDI16 RP1,0x0000 ; ahn8_fs_write_large.c:1223      LDI16 RP1,0x0000
.org 0x629F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1224      CMP16 RP0,RP1
.org 0x62A1
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1225      LDI16 RP0,1
.org 0x62A5
    BNE +4 ; ahn8_fs_write_large.c:1226      BNE +4
.org 0x62A7
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1227      LDI16 RP0,0
.org 0x62AB
    OR R0,R1 ; ahn8_fs_write_large.c:1228      OR R0,R1
.org 0x62AD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1229      LDI16 RP0,0
.org 0x62B1
    BEQ +2 ; ahn8_fs_write_large.c:1230      BEQ +2
.org 0x62B3
    INC16 RP0 ; ahn8_fs_write_large.c:1231      INC16 RP0
.org 0x62B5
    JR +4 ; ahn8_fs_write_large.c:1232      JR L_130
.org 0x62B7
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1234      LDI16 RP0,1
.org 0x62BB
    OR R0,R1 ; ahn8_fs_write_large.c:1236      OR R0,R1
.org 0x62BD
    BNE +45 ; ahn8_fs_write_large.c:1237      BNE L_127
.org 0x62BF
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1240      LDI16 RP0,g_blockbuf_0
.org 0x62C3
    PUSH16 RP0 ; ahn8_fs_write_large.c:1241      PUSH16 RP0
.org 0x62C5
    LDI16 RP0,0x0030 ; ahn8_fs_write_large.c:1242      LDI16 RP0,0x0030
.org 0x62C9
    PUSH16 RP0 ; ahn8_fs_write_large.c:1243      PUSH16 RP0
.org 0x62CB
    CALL 0x597D ; ahn8_fs_write_large.c:1244      CALL fn_w_58
.org 0x62CE
    ADJSP +4 ; ahn8_fs_write_large.c:1245      ADJSP +4
.org 0x62D0
    LDI16 RP1,0x0001 ; ahn8_fs_write_large.c:1246      LDI16 RP1,0x0001
.org 0x62D4
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1247      CMP16 RP0,RP1
.org 0x62D6
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1248      LDI16 RP0,1
.org 0x62DA
    BNE +4 ; ahn8_fs_write_large.c:1249      BNE +4
.org 0x62DC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1250      LDI16 RP0,0
.org 0x62E0
    OR R0,R1 ; ahn8_fs_write_large.c:1252      OR R0,R1
.org 0x62E2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1253      LDI16 RP0,0
.org 0x62E6
    BEQ +2 ; ahn8_fs_write_large.c:1254      BEQ +2
.org 0x62E8
    INC16 RP0 ; ahn8_fs_write_large.c:1255      INC16 RP0
.org 0x62EA
    JR +4 ; ahn8_fs_write_large.c:1256      JR L_128
.org 0x62EC
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1258      LDI16 RP0,1
.org 0x62F0
    OR R0,R1 ; ahn8_fs_write_large.c:1261      OR R0,R1
.org 0x62F2
    BNE +45 ; ahn8_fs_write_large.c:1262      BNE L_125
.org 0x62F4
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1264      LDI16 RP0,g_blockbuf_0
.org 0x62F8
    PUSH16 RP0 ; ahn8_fs_write_large.c:1265      PUSH16 RP0
.org 0x62FA
    LDI16 RP0,0x0032 ; ahn8_fs_write_large.c:1266      LDI16 RP0,0x0032
.org 0x62FE
    PUSH16 RP0 ; ahn8_fs_write_large.c:1267      PUSH16 RP0
.org 0x6300
    CALL 0x597D ; ahn8_fs_write_large.c:1268      CALL fn_w_58
.org 0x6303
    ADJSP +4 ; ahn8_fs_write_large.c:1269      ADJSP +4
.org 0x6305
    LDI16 RP1,0x0006 ; ahn8_fs_write_large.c:1270      LDI16 RP1,0x0006
.org 0x6309
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1271      CMP16 RP0,RP1
.org 0x630B
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1272      LDI16 RP0,1
.org 0x630F
    BNE +4 ; ahn8_fs_write_large.c:1273      BNE +4
.org 0x6311
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1274      LDI16 RP0,0
.org 0x6315
    OR R0,R1 ; ahn8_fs_write_large.c:1275      OR R0,R1
.org 0x6317
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1276      LDI16 RP0,0
.org 0x631B
    BEQ +2 ; ahn8_fs_write_large.c:1277      BEQ +2
.org 0x631D
    INC16 RP0 ; ahn8_fs_write_large.c:1278      INC16 RP0
.org 0x631F
    JR +4 ; ahn8_fs_write_large.c:1279      JR L_126
.org 0x6321
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1281      LDI16 RP0,1
.org 0x6325
    OR R0,R1 ; ahn8_fs_write_large.c:1284      OR R0,R1
.org 0x6327
    BEQ +7 ; ahn8_fs_write_large.c:1285      BEQ L_123
.org 0x6329
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1288      LDI16 RP0,0x010A
.org 0x632D
    JMP 0x647E ; ahn8_fs_write_large.c:1289      JMP L_105
.org 0x6330
    LD16 RP0,[0x89C0] ; ahn8_fs_write_large.c:1292      LD16 RP0,[g_parent_1046]
.org 0x6334
    LDI16 RP1,0x0002 ; ahn8_fs_write_large.c:1293      LDI16 RP1,0x0002
.org 0x6338
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1294      CMP16 RP0,RP1
.org 0x633A
    BNE +3 ; ahn8_fs_write_large.c:1295      BNE +3
.org 0x633C
    JMP 0x6474 ; ahn8_fs_write_large.c:1296      JMP L_145
.org 0x633F
    LD16 RP0,[0x89C0] ; ahn8_fs_write_large.c:1298      LD16 RP0,[g_parent_1046]
.org 0x6343
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:1299      LDI16 RP1,0x0003
.org 0x6347
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1300      CMP16 RP0,RP1
.org 0x6349
    BLO +32 ; ahn8_fs_write_large.c:1301      BLO L_150
.org 0x634B
    LD16 RP0,[0x89C0] ; ahn8_fs_write_large.c:1303      LD16 RP0,[g_parent_1046]
.org 0x634F
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:1304      LDI16 RP1,0x1000
.org 0x6353
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1305      CMP16 RP0,RP1
.org 0x6355
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1306      LDI16 RP0,1
.org 0x6359
    BHS +4 ; ahn8_fs_write_large.c:1307      BHS +4
.org 0x635B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1308      LDI16 RP0,0
.org 0x635F
    OR R0,R1 ; ahn8_fs_write_large.c:1309      OR R0,R1
.org 0x6361
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1310      LDI16 RP0,0
.org 0x6365
    BEQ +2 ; ahn8_fs_write_large.c:1311      BEQ +2
.org 0x6367
    INC16 RP0 ; ahn8_fs_write_large.c:1312      INC16 RP0
.org 0x6369
    JR +4 ; ahn8_fs_write_large.c:1313      JR L_151
.org 0x636B
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1315      LDI16 RP0,1
.org 0x636F
    OR R0,R1 ; ahn8_fs_write_large.c:1317      OR R0,R1
.org 0x6371
    BEQ +7 ; ahn8_fs_write_large.c:1318      BEQ L_148
.org 0x6373
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1320      LDI16 RP0,0x010A
.org 0x6377
    JMP 0x647E ; ahn8_fs_write_large.c:1321      JMP L_105
.org 0x637A
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:1324      LDI16 RP0,0x0460
.org 0x637E
    LD16 RP1,[0x89C0] ; ahn8_fs_write_large.c:1325      LD16 RP1,[g_parent_1046]
.org 0x6382
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1326      ADD16 RP0,RP1
.org 0x6384
    PUSH16 RP0 ; ahn8_fs_write_large.c:1327      PUSH16 RP0
.org 0x6386
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1328      LDI16 RP0,g_blockbuf_0
.org 0x638A
    PUSH16 RP0 ; ahn8_fs_write_large.c:1329      PUSH16 RP0
.org 0x638C
    CALL 0x58FF ; ahn8_fs_write_large.c:1330      CALL fn_rd_56
.org 0x638F
    ADJSP +4 ; ahn8_fs_write_large.c:1331      ADJSP +4
.org 0x6391
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1332      STXI16 [RP3+0],RP0
.org 0x6394
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1333      LDXI16 RP0,[RP3+0]
.org 0x6397
    OR R0,R1 ; ahn8_fs_write_large.c:1334      OR R0,R1
.org 0x6399
    BEQ +6 ; ahn8_fs_write_large.c:1335      BEQ L_152
.org 0x639B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1337      LDXI16 RP0,[RP3+0]
.org 0x639E
    JMP 0x647E ; ahn8_fs_write_large.c:1338      JMP L_105
.org 0x63A1
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1341      LDI16 RP0,g_blockbuf_0
.org 0x63A5
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1342      LDX R0,[RP0]
.org 0x63A7
    LDI R1,0x00 ; ahn8_fs_write_large.c:1343      LDI R1,0
.org 0x63AA
    LDI16 RP1,0x002E ; ahn8_fs_write_large.c:1344      LDI16 RP1,0x002E
.org 0x63AE
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1345      CMP16 RP0,RP1
.org 0x63B0
    BNE +39 ; ahn8_fs_write_large.c:1346      BNE L_162
.org 0x63B2
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1348      LDI16 RP0,g_blockbuf_0
.org 0x63B6
    INC16 RP0 ; ahn8_fs_write_large.c:1349      INC16 RP0
.org 0x63B8
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1350      LDX R0,[RP0]
.org 0x63BA
    LDI R1,0x00 ; ahn8_fs_write_large.c:1351      LDI R1,0
.org 0x63BD
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:1352      LDI16 RP1,0x0020
.org 0x63C1
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1353      CMP16 RP0,RP1
.org 0x63C3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1354      LDI16 RP0,1
.org 0x63C7
    BNE +4 ; ahn8_fs_write_large.c:1355      BNE +4
.org 0x63C9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1356      LDI16 RP0,0
.org 0x63CD
    OR R0,R1 ; ahn8_fs_write_large.c:1357      OR R0,R1
.org 0x63CF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1358      LDI16 RP0,0
.org 0x63D3
    BEQ +2 ; ahn8_fs_write_large.c:1359      BEQ +2
.org 0x63D5
    INC16 RP0 ; ahn8_fs_write_large.c:1360      INC16 RP0
.org 0x63D7
    JR +4 ; ahn8_fs_write_large.c:1361      JR L_163
.org 0x63D9
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1363      LDI16 RP0,1
.org 0x63DD
    OR R0,R1 ; ahn8_fs_write_large.c:1365      OR R0,R1
.org 0x63DF
    BNE +43 ; ahn8_fs_write_large.c:1366      BNE L_160
.org 0x63E1
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1368      LDI16 RP0,g_blockbuf_0
.org 0x63E5
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:1369      LDI16 RP1,0x000B
.org 0x63E9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1370      ADD16 RP0,RP1
.org 0x63EB
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1371      LDX R0,[RP0]
.org 0x63ED
    LDI R1,0x00 ; ahn8_fs_write_large.c:1372      LDI R1,0
.org 0x63F0
    LDI16 RP1,0x0010 ; ahn8_fs_write_large.c:1373      LDI16 RP1,0x0010
.org 0x63F4
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1374      CMP16 RP0,RP1
.org 0x63F6
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1375      LDI16 RP0,1
.org 0x63FA
    BNE +4 ; ahn8_fs_write_large.c:1376      BNE +4
.org 0x63FC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1377      LDI16 RP0,0
.org 0x6400
    OR R0,R1 ; ahn8_fs_write_large.c:1378      OR R0,R1
.org 0x6402
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1379      LDI16 RP0,0
.org 0x6406
    BEQ +2 ; ahn8_fs_write_large.c:1380      BEQ +2
.org 0x6408
    INC16 RP0 ; ahn8_fs_write_large.c:1381      INC16 RP0
.org 0x640A
    JR +4 ; ahn8_fs_write_large.c:1382      JR L_161
.org 0x640C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1384      LDI16 RP0,1
.org 0x6410
    OR R0,R1 ; ahn8_fs_write_large.c:1386      OR R0,R1
.org 0x6412
    BNE +29 ; ahn8_fs_write_large.c:1387      BNE L_158
.org 0x6414
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1389      LDI16 RP0,g_blockbuf_0
.org 0x6418
    PUSH16 RP0 ; ahn8_fs_write_large.c:1390      PUSH16 RP0
.org 0x641A
    LDI16 RP0,0x0014 ; ahn8_fs_write_large.c:1391      LDI16 RP0,0x0014
.org 0x641E
    PUSH16 RP0 ; ahn8_fs_write_large.c:1392      PUSH16 RP0
.org 0x6420
    CALL 0x597D ; ahn8_fs_write_large.c:1393      CALL fn_w_58
.org 0x6423
    ADJSP +4 ; ahn8_fs_write_large.c:1394      ADJSP +4
.org 0x6425
    OR R0,R1 ; ahn8_fs_write_large.c:1395      OR R0,R1
.org 0x6427
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1396      LDI16 RP0,0
.org 0x642B
    BEQ +2 ; ahn8_fs_write_large.c:1397      BEQ +2
.org 0x642D
    INC16 RP0 ; ahn8_fs_write_large.c:1398      INC16 RP0
.org 0x642F
    JR +4 ; ahn8_fs_write_large.c:1399      JR L_159
.org 0x6431
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1401      LDI16 RP0,1
.org 0x6435
    OR R0,R1 ; ahn8_fs_write_large.c:1403      OR R0,R1
.org 0x6437
    BNE +45 ; ahn8_fs_write_large.c:1404      BNE L_156
.org 0x6439
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:1406      LDI16 RP0,g_blockbuf_0
.org 0x643D
    PUSH16 RP0 ; ahn8_fs_write_large.c:1407      PUSH16 RP0
.org 0x643F
    LDI16 RP0,0x001A ; ahn8_fs_write_large.c:1408      LDI16 RP0,0x001A
.org 0x6443
    PUSH16 RP0 ; ahn8_fs_write_large.c:1409      PUSH16 RP0
.org 0x6445
    CALL 0x597D ; ahn8_fs_write_large.c:1410      CALL fn_w_58
.org 0x6448
    ADJSP +4 ; ahn8_fs_write_large.c:1411      ADJSP +4
.org 0x644A
    LD16 RP1,[0x89C0] ; ahn8_fs_write_large.c:1412      LD16 RP1,[g_parent_1046]
.org 0x644E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1413      CMP16 RP0,RP1
.org 0x6450
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1414      LDI16 RP0,1
.org 0x6454
    BNE +4 ; ahn8_fs_write_large.c:1415      BNE +4
.org 0x6456
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1416      LDI16 RP0,0
.org 0x645A
    OR R0,R1 ; ahn8_fs_write_large.c:1417      OR R0,R1
.org 0x645C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1418      LDI16 RP0,0
.org 0x6460
    BEQ +2 ; ahn8_fs_write_large.c:1419      BEQ +2
.org 0x6462
    INC16 RP0 ; ahn8_fs_write_large.c:1420      INC16 RP0
.org 0x6464
    JR +4 ; ahn8_fs_write_large.c:1421      JR L_157
.org 0x6466
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1423      LDI16 RP0,1
.org 0x646A
    OR R0,R1 ; ahn8_fs_write_large.c:1425      OR R0,R1
.org 0x646C
    BEQ +6 ; ahn8_fs_write_large.c:1426      BEQ L_154
.org 0x646E
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:1428      LDI16 RP0,0x010A
.org 0x6472
    JR +10 ; ahn8_fs_write_large.c:1429      JR L_105
.org 0x6474
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1434      LDI16 RP0,0x0000
.org 0x6478
    JR +4 ; ahn8_fs_write_large.c:1435      JR L_105
.org 0x647A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1437      LDI16 RP0,0
.org 0x647E
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:1439      LDI16 RP1,10
.org 0x6482
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:1440      ADD16 RP3,RP1
.org 0x6484
    RET ; ahn8_fs_write_large.c:1441      RET
.org 0x6485
    LDI16 RP1,0x000D ; ahn8_fs_write_large.c:1445      LDI16 RP1,13
.org 0x6489
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:1446      SUB16 RP3,RP1
.org 0x648B
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:1447      LDI16 RP1,0xA000
.org 0x648F
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:1448      CMP16 RP3,RP1
.org 0x6491
    BHS +3 ; ahn8_fs_write_large.c:1449      BHS +3
.org 0x6493
    JMP 0x7649 ; ahn8_fs_write_large.c:1450      JMP __frame_fault
.org 0x6496
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:1451      LDS16 RP0,[SP+4]
.org 0x6499
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1452      STXI16 [RP3+0],RP0
.org 0x649C
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:1453      LDS16 RP0,[SP+2]
.org 0x649F
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:1454      STXI16 [RP3+2],RP0
.org 0x64A2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1458      LDI16 RP0,0x0000
.org 0x64A6
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:1459      STXI16 [RP3+6],RP0
.org 0x64A9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1461      LDI16 RP0,0x0000
.org 0x64AD
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:1462      STXI16 [RP3+8],RP0
.org 0x64B0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1464      LDI16 RP0,0x0000
.org 0x64B4
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:1465      STXI16 [RP3+10],RP0
.org 0x64B7
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1469      LDI16 RP0,0x0000
.org 0x64BB
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:1470      STXI16 [RP3+4],RP0
.org 0x64BE
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:1472      LDXI16 RP0,[RP3+4]
.org 0x64C1
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:1473      LDI16 RP1,0x000B
.org 0x64C5
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1474      CMP16 RP0,RP1
.org 0x64C7
    BHS +35 ; ahn8_fs_write_large.c:1475      BHS L_175
.org 0x64C9
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1477      LDXI16 RP0,[RP3+2]
.org 0x64CC
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:1478      LDXI16 RP1,[RP3+4]
.org 0x64CF
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1479      ADD16 RP0,RP1
.org 0x64D1
    PUSH16 RP0 ; ahn8_fs_write_large.c:1480      PUSH16 RP0
.org 0x64D3
    LDI16 RP0,0x0020 ; ahn8_fs_write_large.c:1481      LDI16 RP0,0x0020
.org 0x64D7
    LDI R1,0x00 ; ahn8_fs_write_large.c:1482      LDI R1,0
.org 0x64DA
    POP16 RP1 ; ahn8_fs_write_large.c:1483      POP16 RP1
.org 0x64DC
    STX [RP1],R0 ; ahn8_fs_write_large.c:1484      STX [RP1],R0
.org 0x64DE
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:1486      LDXI16 RP0,[RP3+4]
.org 0x64E1
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1487      MOV16 RP2,RP0
.org 0x64E3
    INC16 RP0 ; ahn8_fs_write_large.c:1488      INC16 RP0
.org 0x64E5
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:1489      STXI16 [RP3+4],RP0
.org 0x64E8
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1490      MOV16 RP0,RP2
.org 0x64EA
    JR -46 ; ahn8_fs_write_large.c:1491      JR L_173
.org 0x64EC
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1496      LDXI16 RP0,[RP3+0]
.org 0x64EF
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1497      LDX R0,[RP0]
.org 0x64F1
    LDI R1,0x00 ; ahn8_fs_write_large.c:1498      LDI R1,0
.org 0x64F4
    OR R0,R1 ; ahn8_fs_write_large.c:1499      OR R0,R1
.org 0x64F6
    BNE +3 ; ahn8_fs_write_large.c:1500      BNE +3
.org 0x64F8
    JMP 0x6710 ; ahn8_fs_write_large.c:1501      JMP L_179
.org 0x64FB
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1503      LDXI16 RP0,[RP3+0]
.org 0x64FE
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1504      LDX R0,[RP0]
.org 0x6500
    LDI R1,0x00 ; ahn8_fs_write_large.c:1505      LDI R1,0
.org 0x6503
    LDI R1,0x00 ; ahn8_fs_write_large.c:1506      LDI R1,0
.org 0x6506
    LDI R1,0x00 ; ahn8_fs_write_large.c:1507      LDI R1,0
.org 0x6509
    STXI [RP3+12],R0 ; ahn8_fs_write_large.c:1508      STXI [RP3+12],R0
.org 0x650C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:1509      LDXI16 RP0,[RP3+0]
.org 0x650F
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1510      MOV16 RP2,RP0
.org 0x6511
    INC16 RP0 ; ahn8_fs_write_large.c:1511      INC16 RP0
.org 0x6513
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1512      STXI16 [RP3+0],RP0
.org 0x6516
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1513      MOV16 RP0,RP2
.org 0x6518
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1515      LDXI R0,[RP3+12]
.org 0x651B
    LDI R1,0x00 ; ahn8_fs_write_large.c:1516      LDI R1,0
.org 0x651E
    LDI16 RP1,0x002E ; ahn8_fs_write_large.c:1517      LDI16 RP1,0x002E
.org 0x6522
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1518      CMP16 RP0,RP1
.org 0x6524
    BNE +57 ; ahn8_fs_write_large.c:1519      BNE L_181
.org 0x6526
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1521      LDXI16 RP0,[RP3+10]
.org 0x6529
    OR R0,R1 ; ahn8_fs_write_large.c:1522      OR R0,R1
.org 0x652B
    BNE +25 ; ahn8_fs_write_large.c:1523      BNE L_186
.org 0x652D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1525      LDXI16 RP0,[RP3+6]
.org 0x6530
    OR R0,R1 ; ahn8_fs_write_large.c:1526      OR R0,R1
.org 0x6532
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1527      LDI16 RP0,0
.org 0x6536
    BNE +2 ; ahn8_fs_write_large.c:1528      BNE +2
.org 0x6538
    INC16 RP0 ; ahn8_fs_write_large.c:1529      INC16 RP0
.org 0x653A
    OR R0,R1 ; ahn8_fs_write_large.c:1530      OR R0,R1
.org 0x653C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1531      LDI16 RP0,0
.org 0x6540
    BEQ +2 ; ahn8_fs_write_large.c:1532      BEQ +2
.org 0x6542
    INC16 RP0 ; ahn8_fs_write_large.c:1533      INC16 RP0
.org 0x6544
    JR +4 ; ahn8_fs_write_large.c:1534      JR L_187
.org 0x6546
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1536      LDI16 RP0,1
.org 0x654A
    OR R0,R1 ; ahn8_fs_write_large.c:1538      OR R0,R1
.org 0x654C
    BEQ +7 ; ahn8_fs_write_large.c:1539      BEQ L_184
.org 0x654E
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1541      LDI16 RP0,0x0101
.org 0x6552
    JMP 0x6769 ; ahn8_fs_write_large.c:1542      JMP L_164
.org 0x6555
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1544      LDI16 RP0,0x0001
.org 0x6559
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:1545      STXI16 [RP3+10],RP0
.org 0x655C
    JMP 0x670D ; ahn8_fs_write_large.c:1546      JMP L_178
.org 0x655F
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1550      LDXI R0,[RP3+12]
.org 0x6562
    LDI R1,0x00 ; ahn8_fs_write_large.c:1551      LDI R1,0
.org 0x6565
    LDI16 RP1,0x0061 ; ahn8_fs_write_large.c:1552      LDI16 RP1,0x0061
.org 0x6569
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1553      CMP16 RP0,RP1
.org 0x656B
    BLT +34 ; ahn8_fs_write_large.c:1554      BLT L_190
.org 0x656D
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1556      LDXI R0,[RP3+12]
.org 0x6570
    LDI R1,0x00 ; ahn8_fs_write_large.c:1557      LDI R1,0
.org 0x6573
    LDI16 RP1,0x007A ; ahn8_fs_write_large.c:1558      LDI16 RP1,0x007A
.org 0x6577
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1559      CMP16 RP0,RP1
.org 0x6579
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1560      LDI16 RP0,1
.org 0x657D
    BLE +4 ; ahn8_fs_write_large.c:1561      BLE +4
.org 0x657F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1562      LDI16 RP0,0
.org 0x6583
    OR R0,R1 ; ahn8_fs_write_large.c:1563      OR R0,R1
.org 0x6585
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1564      LDI16 RP0,0
.org 0x6589
    BEQ +2 ; ahn8_fs_write_large.c:1565      BEQ +2
.org 0x658B
    INC16 RP0 ; ahn8_fs_write_large.c:1566      INC16 RP0
.org 0x658D
    JR +4 ; ahn8_fs_write_large.c:1567      JR L_191
.org 0x658F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1569      LDI16 RP0,0
.org 0x6593
    OR R0,R1 ; ahn8_fs_write_large.c:1571      OR R0,R1
.org 0x6595
    BEQ +18 ; ahn8_fs_write_large.c:1572      BEQ L_188
.org 0x6597
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1574      LDXI R0,[RP3+12]
.org 0x659A
    LDI R1,0x00 ; ahn8_fs_write_large.c:1575      LDI R1,0
.org 0x659D
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:1576      LDI16 RP1,0x0020
.org 0x65A1
    SUB16 RP0,RP1 ; ahn8_fs_write_large.c:1577      SUB16 RP0,RP1
.org 0x65A3
    LDI R1,0x00 ; ahn8_fs_write_large.c:1578      LDI R1,0
.org 0x65A6
    STXI [RP3+12],R0 ; ahn8_fs_write_large.c:1579      STXI [RP3+12],R0
.org 0x65A9
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1582      LDXI R0,[RP3+12]
.org 0x65AC
    LDI R1,0x00 ; ahn8_fs_write_large.c:1583      LDI R1,0
.org 0x65AF
    LDI16 RP1,0x0041 ; ahn8_fs_write_large.c:1584      LDI16 RP1,0x0041
.org 0x65B3
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1585      CMP16 RP0,RP1
.org 0x65B5
    BLT +34 ; ahn8_fs_write_large.c:1586      BLT L_200
.org 0x65B7
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1588      LDXI R0,[RP3+12]
.org 0x65BA
    LDI R1,0x00 ; ahn8_fs_write_large.c:1589      LDI R1,0
.org 0x65BD
    LDI16 RP1,0x005A ; ahn8_fs_write_large.c:1590      LDI16 RP1,0x005A
.org 0x65C1
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1591      CMP16 RP0,RP1
.org 0x65C3
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1592      LDI16 RP0,1
.org 0x65C7
    BLE +4 ; ahn8_fs_write_large.c:1593      BLE +4
.org 0x65C9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1594      LDI16 RP0,0
.org 0x65CD
    OR R0,R1 ; ahn8_fs_write_large.c:1595      OR R0,R1
.org 0x65CF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1596      LDI16 RP0,0
.org 0x65D3
    BEQ +2 ; ahn8_fs_write_large.c:1597      BEQ +2
.org 0x65D5
    INC16 RP0 ; ahn8_fs_write_large.c:1598      INC16 RP0
.org 0x65D7
    JR +4 ; ahn8_fs_write_large.c:1599      JR L_201
.org 0x65D9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1601      LDI16 RP0,0
.org 0x65DD
    OR R0,R1 ; ahn8_fs_write_large.c:1603      OR R0,R1
.org 0x65DF
    BNE +64 ; ahn8_fs_write_large.c:1604      BNE L_198
.org 0x65E1
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1606      LDXI R0,[RP3+12]
.org 0x65E4
    LDI R1,0x00 ; ahn8_fs_write_large.c:1607      LDI R1,0
.org 0x65E7
    LDI16 RP1,0x0030 ; ahn8_fs_write_large.c:1608      LDI16 RP1,0x0030
.org 0x65EB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1609      CMP16 RP0,RP1
.org 0x65ED
    BLT +34 ; ahn8_fs_write_large.c:1610      BLT L_202
.org 0x65EF
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1612      LDXI R0,[RP3+12]
.org 0x65F2
    LDI R1,0x00 ; ahn8_fs_write_large.c:1613      LDI R1,0
.org 0x65F5
    LDI16 RP1,0x0039 ; ahn8_fs_write_large.c:1614      LDI16 RP1,0x0039
.org 0x65F9
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1615      CMP16 RP0,RP1
.org 0x65FB
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1616      LDI16 RP0,1
.org 0x65FF
    BLE +4 ; ahn8_fs_write_large.c:1617      BLE +4
.org 0x6601
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1618      LDI16 RP0,0
.org 0x6605
    OR R0,R1 ; ahn8_fs_write_large.c:1619      OR R0,R1
.org 0x6607
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1620      LDI16 RP0,0
.org 0x660B
    BEQ +2 ; ahn8_fs_write_large.c:1621      BEQ +2
.org 0x660D
    INC16 RP0 ; ahn8_fs_write_large.c:1622      INC16 RP0
.org 0x660F
    JR +4 ; ahn8_fs_write_large.c:1623      JR L_203
.org 0x6611
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1625      LDI16 RP0,0
.org 0x6615
    OR R0,R1 ; ahn8_fs_write_large.c:1627      OR R0,R1
.org 0x6617
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1628      LDI16 RP0,0
.org 0x661B
    BEQ +2 ; ahn8_fs_write_large.c:1629      BEQ +2
.org 0x661D
    INC16 RP0 ; ahn8_fs_write_large.c:1630      INC16 RP0
.org 0x661F
    JR +4 ; ahn8_fs_write_large.c:1631      JR L_199
.org 0x6621
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1633      LDI16 RP0,1
.org 0x6625
    OR R0,R1 ; ahn8_fs_write_large.c:1635      OR R0,R1
.org 0x6627
    BNE +34 ; ahn8_fs_write_large.c:1636      BNE L_196
.org 0x6629
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1638      LDXI R0,[RP3+12]
.org 0x662C
    LDI R1,0x00 ; ahn8_fs_write_large.c:1639      LDI R1,0
.org 0x662F
    LDI16 RP1,0x005F ; ahn8_fs_write_large.c:1640      LDI16 RP1,0x005F
.org 0x6633
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1641      CMP16 RP0,RP1
.org 0x6635
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1642      LDI16 RP0,1
.org 0x6639
    BEQ +4 ; ahn8_fs_write_large.c:1643      BEQ +4
.org 0x663B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1644      LDI16 RP0,0
.org 0x663F
    OR R0,R1 ; ahn8_fs_write_large.c:1645      OR R0,R1
.org 0x6641
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1646      LDI16 RP0,0
.org 0x6645
    BEQ +2 ; ahn8_fs_write_large.c:1647      BEQ +2
.org 0x6647
    INC16 RP0 ; ahn8_fs_write_large.c:1648      INC16 RP0
.org 0x6649
    JR +4 ; ahn8_fs_write_large.c:1649      JR L_197
.org 0x664B
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1651      LDI16 RP0,1
.org 0x664F
    OR R0,R1 ; ahn8_fs_write_large.c:1653      OR R0,R1
.org 0x6651
    BNE +34 ; ahn8_fs_write_large.c:1654      BNE L_194
.org 0x6653
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1656      LDXI R0,[RP3+12]
.org 0x6656
    LDI R1,0x00 ; ahn8_fs_write_large.c:1657      LDI R1,0
.org 0x6659
    LDI16 RP1,0x002D ; ahn8_fs_write_large.c:1658      LDI16 RP1,0x002D
.org 0x665D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1659      CMP16 RP0,RP1
.org 0x665F
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1660      LDI16 RP0,1
.org 0x6663
    BEQ +4 ; ahn8_fs_write_large.c:1661      BEQ +4
.org 0x6665
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1662      LDI16 RP0,0
.org 0x6669
    OR R0,R1 ; ahn8_fs_write_large.c:1663      OR R0,R1
.org 0x666B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1664      LDI16 RP0,0
.org 0x666F
    BEQ +2 ; ahn8_fs_write_large.c:1665      BEQ +2
.org 0x6671
    INC16 RP0 ; ahn8_fs_write_large.c:1666      INC16 RP0
.org 0x6673
    JR +4 ; ahn8_fs_write_large.c:1667      JR L_195
.org 0x6675
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1669      LDI16 RP0,1
.org 0x6679
    OR R0,R1 ; ahn8_fs_write_large.c:1671      OR R0,R1
.org 0x667B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1672      LDI16 RP0,0
.org 0x667F
    BNE +2 ; ahn8_fs_write_large.c:1673      BNE +2
.org 0x6681
    INC16 RP0 ; ahn8_fs_write_large.c:1674      INC16 RP0
.org 0x6683
    OR R0,R1 ; ahn8_fs_write_large.c:1675      OR R0,R1
.org 0x6685
    BEQ +7 ; ahn8_fs_write_large.c:1676      BEQ L_192
.org 0x6687
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1678      LDI16 RP0,0x0101
.org 0x668B
    JMP 0x6769 ; ahn8_fs_write_large.c:1679      JMP L_164
.org 0x668E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1682      LDXI16 RP0,[RP3+10]
.org 0x6691
    OR R0,R1 ; ahn8_fs_write_large.c:1683      OR R0,R1
.org 0x6693
    BEQ +67 ; ahn8_fs_write_large.c:1684      BEQ L_204
.org 0x6695
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1686      LDXI16 RP0,[RP3+8]
.org 0x6698
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:1687      LDI16 RP1,0x0003
.org 0x669C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1688      CMP16 RP0,RP1
.org 0x669E
    BNE +7 ; ahn8_fs_write_large.c:1689      BNE L_207
.org 0x66A0
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1691      LDI16 RP0,0x0101
.org 0x66A4
    JMP 0x6769 ; ahn8_fs_write_large.c:1692      JMP L_164
.org 0x66A7
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1694      LDXI16 RP0,[RP3+2]
.org 0x66AA
    PUSH16 RP0 ; ahn8_fs_write_large.c:1695      PUSH16 RP0
.org 0x66AC
    LDI16 RP0,0x0008 ; ahn8_fs_write_large.c:1696      LDI16 RP0,0x0008
.org 0x66B0
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:1697      LDXI16 RP1,[RP3+8]
.org 0x66B3
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1698      ADD16 RP0,RP1
.org 0x66B5
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:1699      MOV16 RP1,RP0
.org 0x66B7
    POP16 RP0 ; ahn8_fs_write_large.c:1700      POP16 RP0
.org 0x66B9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1701      ADD16 RP0,RP1
.org 0x66BB
    PUSH16 RP0 ; ahn8_fs_write_large.c:1702      PUSH16 RP0
.org 0x66BD
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1703      LDXI R0,[RP3+12]
.org 0x66C0
    LDI R1,0x00 ; ahn8_fs_write_large.c:1704      LDI R1,0
.org 0x66C3
    LDI R1,0x00 ; ahn8_fs_write_large.c:1705      LDI R1,0
.org 0x66C6
    POP16 RP1 ; ahn8_fs_write_large.c:1706      POP16 RP1
.org 0x66C8
    STX [RP1],R0 ; ahn8_fs_write_large.c:1707      STX [RP1],R0
.org 0x66CA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1708      LDXI16 RP0,[RP3+8]
.org 0x66CD
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1709      MOV16 RP2,RP0
.org 0x66CF
    INC16 RP0 ; ahn8_fs_write_large.c:1710      INC16 RP0
.org 0x66D1
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:1711      STXI16 [RP3+8],RP0
.org 0x66D4
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1712      MOV16 RP0,RP2
.org 0x66D6
    JR +53 ; ahn8_fs_write_large.c:1714      JR L_205
.org 0x66D8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1717      LDXI16 RP0,[RP3+6]
.org 0x66DB
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:1718      LDI16 RP1,0x0008
.org 0x66DF
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1719      CMP16 RP0,RP1
.org 0x66E1
    BNE +7 ; ahn8_fs_write_large.c:1720      BNE L_210
.org 0x66E3
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1722      LDI16 RP0,0x0101
.org 0x66E7
    JMP 0x6769 ; ahn8_fs_write_large.c:1723      JMP L_164
.org 0x66EA
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1725      LDXI16 RP0,[RP3+2]
.org 0x66ED
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write_large.c:1726      LDXI16 RP1,[RP3+6]
.org 0x66F0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1727      ADD16 RP0,RP1
.org 0x66F2
    PUSH16 RP0 ; ahn8_fs_write_large.c:1728      PUSH16 RP0
.org 0x66F4
    LDXI R0,[RP3+12] ; ahn8_fs_write_large.c:1729      LDXI R0,[RP3+12]
.org 0x66F7
    LDI R1,0x00 ; ahn8_fs_write_large.c:1730      LDI R1,0
.org 0x66FA
    LDI R1,0x00 ; ahn8_fs_write_large.c:1731      LDI R1,0
.org 0x66FD
    POP16 RP1 ; ahn8_fs_write_large.c:1732      POP16 RP1
.org 0x66FF
    STX [RP1],R0 ; ahn8_fs_write_large.c:1733      STX [RP1],R0
.org 0x6701
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1734      LDXI16 RP0,[RP3+6]
.org 0x6704
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:1735      MOV16 RP2,RP0
.org 0x6706
    INC16 RP0 ; ahn8_fs_write_large.c:1736      INC16 RP0
.org 0x6708
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:1737      STXI16 [RP3+6],RP0
.org 0x670B
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:1738      MOV16 RP0,RP2
.org 0x670D
    JMP 0x64EC ; ahn8_fs_write_large.c:1744      JMP L_177
.org 0x6710
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1748      LDXI16 RP0,[RP3+6]
.org 0x6713
    OR R0,R1 ; ahn8_fs_write_large.c:1749      OR R0,R1
.org 0x6715
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1750      LDI16 RP0,0
.org 0x6719
    BNE +2 ; ahn8_fs_write_large.c:1751      BNE +2
.org 0x671B
    INC16 RP0 ; ahn8_fs_write_large.c:1752      INC16 RP0
.org 0x671D
    OR R0,R1 ; ahn8_fs_write_large.c:1753      OR R0,R1
.org 0x671F
    BNE +48 ; ahn8_fs_write_large.c:1754      BNE L_214
.org 0x6721
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1756      LDXI16 RP0,[RP3+10]
.org 0x6724
    OR R0,R1 ; ahn8_fs_write_large.c:1757      OR R0,R1
.org 0x6726
    BEQ +25 ; ahn8_fs_write_large.c:1758      BEQ L_216
.org 0x6728
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1760      LDXI16 RP0,[RP3+8]
.org 0x672B
    OR R0,R1 ; ahn8_fs_write_large.c:1761      OR R0,R1
.org 0x672D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1762      LDI16 RP0,0
.org 0x6731
    BNE +2 ; ahn8_fs_write_large.c:1763      BNE +2
.org 0x6733
    INC16 RP0 ; ahn8_fs_write_large.c:1764      INC16 RP0
.org 0x6735
    OR R0,R1 ; ahn8_fs_write_large.c:1765      OR R0,R1
.org 0x6737
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1766      LDI16 RP0,0
.org 0x673B
    BEQ +2 ; ahn8_fs_write_large.c:1767      BEQ +2
.org 0x673D
    INC16 RP0 ; ahn8_fs_write_large.c:1768      INC16 RP0
.org 0x673F
    JR +4 ; ahn8_fs_write_large.c:1769      JR L_217
.org 0x6741
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1771      LDI16 RP0,0
.org 0x6745
    OR R0,R1 ; ahn8_fs_write_large.c:1773      OR R0,R1
.org 0x6747
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1774      LDI16 RP0,0
.org 0x674B
    BEQ +2 ; ahn8_fs_write_large.c:1775      BEQ +2
.org 0x674D
    INC16 RP0 ; ahn8_fs_write_large.c:1776      INC16 RP0
.org 0x674F
    JR +4 ; ahn8_fs_write_large.c:1777      JR L_215
.org 0x6751
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1779      LDI16 RP0,1
.org 0x6755
    OR R0,R1 ; ahn8_fs_write_large.c:1781      OR R0,R1
.org 0x6757
    BEQ +6 ; ahn8_fs_write_large.c:1782      BEQ L_212
.org 0x6759
    LDI16 RP0,0x0101 ; ahn8_fs_write_large.c:1784      LDI16 RP0,0x0101
.org 0x675D
    JR +10 ; ahn8_fs_write_large.c:1785      JR L_164
.org 0x675F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1788      LDI16 RP0,0x0000
.org 0x6763
    JR +4 ; ahn8_fs_write_large.c:1789      JR L_164
.org 0x6765
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1791      LDI16 RP0,0
.org 0x6769
    LDI16 RP1,0x000D ; ahn8_fs_write_large.c:1793      LDI16 RP1,13
.org 0x676D
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:1794      ADD16 RP3,RP1
.org 0x676F
    RET ; ahn8_fs_write_large.c:1795      RET
.org 0x6770
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:1799      LDI16 RP1,14
.org 0x6774
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:1800      SUB16 RP3,RP1
.org 0x6776
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:1801      LDI16 RP1,0xA000
.org 0x677A
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:1802      CMP16 RP3,RP1
.org 0x677C
    BHS +3 ; ahn8_fs_write_large.c:1803      BHS +3
.org 0x677E
    JMP 0x7649 ; ahn8_fs_write_large.c:1804      JMP __frame_fault
.org 0x6781
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:1805      LDS16 RP0,[SP+2]
.org 0x6784
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:1806      STXI16 [RP3+0],RP0
.org 0x6787
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1811      LDI16 RP0,0x0000
.org 0x678B
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:1812      STXI16 [RP3+6],RP0
.org 0x678E
    LD16 RP0,[0x89C0] ; ahn8_fs_write_large.c:1814      LD16 RP0,[g_parent_1046]
.org 0x6792
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:1815      STXI16 [RP3+8],RP0
.org 0x6795
    LDI16 RP0,0x0200 ; ahn8_fs_write_large.c:1820      LDI16 RP0,0x0200
.org 0x6799
    ST16 [0x89C2],RP0 ; ahn8_fs_write_large.c:1821      ST16 [g_slot_1048+0],RP0
.org 0x679D
    LDI16 RP0,0x0200 ; ahn8_fs_write_large.c:1822      LDI16 RP0,0x0200
.org 0x67A1
    ST16 [0x89C4],RP0 ; ahn8_fs_write_large.c:1823      ST16 [g_free_slot_1050+0],RP0
.org 0x67A5
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1824      LDI16 RP0,0x0000
.org 0x67A9
    ST16 [0x89C6],RP0 ; ahn8_fs_write_large.c:1825      ST16 [g_associated_lfn_1052+0],RP0
.org 0x67AD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1826      LDI16 RP0,0x0000
.org 0x67B1
    ST16 [0x89CE],RP0 ; ahn8_fs_write_large.c:1827      ST16 [g_dir_count_1060+0],RP0
.org 0x67B5
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1828      LDI16 RP0,0x0000
.org 0x67B9
    ST16 [0x89CC],RP0 ; ahn8_fs_write_large.c:1829      ST16 [g_tail_1058+0],RP0
.org 0x67BD
    LD16 RP0,[0x89CE] ; ahn8_fs_write_large.c:1832      LD16 RP0,[g_dir_count_1060]
.org 0x67C1
    INC16 RP0 ; ahn8_fs_write_large.c:1833      INC16 RP0
.org 0x67C3
    ST16 [0x89CE],RP0 ; ahn8_fs_write_large.c:1834      ST16 [g_dir_count_1060+0],RP0
.org 0x67C7
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:1835      LDI16 RP1,0x0008
.org 0x67CB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1836      CMP16 RP0,RP1
.org 0x67CD
    BLS +7 ; ahn8_fs_write_large.c:1837      BLS L_232
.org 0x67CF
    LDI16 RP0,0x0104 ; ahn8_fs_write_large.c:1839      LDI16 RP0,0x0104
.org 0x67D3
    JMP 0x6A65 ; ahn8_fs_write_large.c:1840      JMP L_218
.org 0x67D6
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1843      LDXI16 RP0,[RP3+8]
.org 0x67D9
    PUSH16 RP0 ; ahn8_fs_write_large.c:1844      PUSH16 RP0
.org 0x67DB
    LDI16 RP0,0x000A ; ahn8_fs_write_large.c:1845      LDI16 RP0,10
.org 0x67DF
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:1846      ADD16 RP0,RP3
.org 0x67E1
    PUSH16 RP0 ; ahn8_fs_write_large.c:1847      PUSH16 RP0
.org 0x67E3
    CALL 0x5AB4 ; ahn8_fs_write_large.c:1848      CALL fn_fat_get_62
.org 0x67E6
    ADJSP +4 ; ahn8_fs_write_large.c:1849      ADJSP +4
.org 0x67E8
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:1850      STXI16 [RP3+12],RP0
.org 0x67EB
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1851      LDXI16 RP0,[RP3+12]
.org 0x67EE
    OR R0,R1 ; ahn8_fs_write_large.c:1852      OR R0,R1
.org 0x67F0
    BEQ +6 ; ahn8_fs_write_large.c:1853      BEQ L_234
.org 0x67F2
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1855      LDXI16 RP0,[RP3+12]
.org 0x67F5
    JMP 0x6A65 ; ahn8_fs_write_large.c:1856      JMP L_218
.org 0x67F8
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1859      LDXI16 RP0,[RP3+10]
.org 0x67FB
    OR R0,R1 ; ahn8_fs_write_large.c:1860      OR R0,R1
.org 0x67FD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1861      LDI16 RP0,0
.org 0x6801
    BNE +2 ; ahn8_fs_write_large.c:1862      BNE +2
.org 0x6803
    INC16 RP0 ; ahn8_fs_write_large.c:1863      INC16 RP0
.org 0x6805
    OR R0,R1 ; ahn8_fs_write_large.c:1864      OR R0,R1
.org 0x6807
    BNE +30 ; ahn8_fs_write_large.c:1865      BNE L_238
.org 0x6809
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1867      LDXI16 RP0,[RP3+10]
.org 0x680C
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:1868      LDXI16 RP1,[RP3+8]
.org 0x680F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1869      CMP16 RP0,RP1
.org 0x6811
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1870      LDI16 RP0,1
.org 0x6815
    BEQ +4 ; ahn8_fs_write_large.c:1871      BEQ +4
.org 0x6817
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1872      LDI16 RP0,0
.org 0x681B
    OR R0,R1 ; ahn8_fs_write_large.c:1873      OR R0,R1
.org 0x681D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1874      LDI16 RP0,0
.org 0x6821
    BEQ +2 ; ahn8_fs_write_large.c:1875      BEQ +2
.org 0x6823
    INC16 RP0 ; ahn8_fs_write_large.c:1876      INC16 RP0
.org 0x6825
    JR +4 ; ahn8_fs_write_large.c:1877      JR L_239
.org 0x6827
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1879      LDI16 RP0,1
.org 0x682B
    OR R0,R1 ; ahn8_fs_write_large.c:1881      OR R0,R1
.org 0x682D
    BEQ +7 ; ahn8_fs_write_large.c:1882      BEQ L_236
.org 0x682F
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:1884      LDI16 RP0,0x0102
.org 0x6833
    JMP 0x6A65 ; ahn8_fs_write_large.c:1885      JMP L_218
.org 0x6836
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:1888      LDI16 RP0,0x0460
.org 0x683A
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:1889      LDXI16 RP1,[RP3+8]
.org 0x683D
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1890      ADD16 RP0,RP1
.org 0x683F
    PUSH16 RP0 ; ahn8_fs_write_large.c:1891      PUSH16 RP0
.org 0x6841
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:1892      LDI16 RP0,g_directory_512
.org 0x6845
    PUSH16 RP0 ; ahn8_fs_write_large.c:1893      PUSH16 RP0
.org 0x6847
    CALL 0x58FF ; ahn8_fs_write_large.c:1894      CALL fn_rd_56
.org 0x684A
    ADJSP +4 ; ahn8_fs_write_large.c:1895      ADJSP +4
.org 0x684C
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:1896      STXI16 [RP3+12],RP0
.org 0x684F
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1897      LDXI16 RP0,[RP3+12]
.org 0x6852
    OR R0,R1 ; ahn8_fs_write_large.c:1898      OR R0,R1
.org 0x6854
    BEQ +6 ; ahn8_fs_write_large.c:1899      BEQ L_240
.org 0x6856
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:1901      LDXI16 RP0,[RP3+12]
.org 0x6859
    JMP 0x6A65 ; ahn8_fs_write_large.c:1902      JMP L_218
.org 0x685C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1904      LDXI16 RP0,[RP3+8]
.org 0x685F
    ST16 [0x89CC],RP0 ; ahn8_fs_write_large.c:1905      ST16 [g_tail_1058+0],RP0
.org 0x6863
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1907      LDI16 RP0,0x0000
.org 0x6867
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:1908      STXI16 [RP3+2],RP0
.org 0x686A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1910      LDXI16 RP0,[RP3+2]
.org 0x686D
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:1911      LDI16 RP1,0x0200
.org 0x6871
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1912      CMP16 RP0,RP1
.org 0x6873
    BLO +3 ; ahn8_fs_write_large.c:1913      BLO +3
.org 0x6875
    JMP 0x6A38 ; ahn8_fs_write_large.c:1914      JMP L_245
.org 0x6878
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:1916      LDI16 RP0,g_directory_512
.org 0x687C
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:1917      LDXI16 RP1,[RP3+2]
.org 0x687F
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1918      ADD16 RP0,RP1
.org 0x6881
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1919      LDX R0,[RP0]
.org 0x6883
    LDI R1,0x00 ; ahn8_fs_write_large.c:1920      LDI R1,0
.org 0x6886
    OR R0,R1 ; ahn8_fs_write_large.c:1921      OR R0,R1
.org 0x6888
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1922      LDI16 RP0,0
.org 0x688C
    BNE +2 ; ahn8_fs_write_large.c:1923      BNE +2
.org 0x688E
    INC16 RP0 ; ahn8_fs_write_large.c:1924      INC16 RP0
.org 0x6890
    OR R0,R1 ; ahn8_fs_write_large.c:1925      OR R0,R1
.org 0x6892
    BNE +3 ; ahn8_fs_write_large.c:1926      BNE +3
.org 0x6894
    JMP 0x6923 ; ahn8_fs_write_large.c:1927      JMP L_247
.org 0x6897
    LD16 RP0,[0x89C4] ; ahn8_fs_write_large.c:1929      LD16 RP0,[g_free_slot_1050]
.org 0x689B
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:1930      LDI16 RP1,0x0200
.org 0x689F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1931      CMP16 RP0,RP1
.org 0x68A1
    BNE +25 ; ahn8_fs_write_large.c:1932      BNE L_254
.org 0x68A3
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:1934      LDXI16 RP0,[RP3+6]
.org 0x68A6
    OR R0,R1 ; ahn8_fs_write_large.c:1935      OR R0,R1
.org 0x68A8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1936      LDI16 RP0,0
.org 0x68AC
    BNE +2 ; ahn8_fs_write_large.c:1937      BNE +2
.org 0x68AE
    INC16 RP0 ; ahn8_fs_write_large.c:1938      INC16 RP0
.org 0x68B0
    OR R0,R1 ; ahn8_fs_write_large.c:1939      OR R0,R1
.org 0x68B2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1940      LDI16 RP0,0
.org 0x68B6
    BEQ +2 ; ahn8_fs_write_large.c:1941      BEQ +2
.org 0x68B8
    INC16 RP0 ; ahn8_fs_write_large.c:1942      INC16 RP0
.org 0x68BA
    JR +4 ; ahn8_fs_write_large.c:1943      JR L_255
.org 0x68BC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1945      LDI16 RP0,0
.org 0x68C0
    OR R0,R1 ; ahn8_fs_write_large.c:1947      OR R0,R1
.org 0x68C2
    BEQ +58 ; ahn8_fs_write_large.c:1948      BEQ L_252
.org 0x68C4
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1950      LDXI16 RP0,[RP3+2]
.org 0x68C7
    LDI16 RP1,0x01E0 ; ahn8_fs_write_large.c:1951      LDI16 RP1,0x01E0
.org 0x68CB
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1952      CMP16 RP0,RP1
.org 0x68CD
    BLO +31 ; ahn8_fs_write_large.c:1953      BLO L_256
.org 0x68CF
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:1955      LDXI16 RP0,[RP3+10]
.org 0x68D2
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:1956      LDI16 RP1,0xFFFF
.org 0x68D6
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:1957      CMP16 RP0,RP1
.org 0x68D8
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1958      LDI16 RP0,1
.org 0x68DC
    BEQ +4 ; ahn8_fs_write_large.c:1959      BEQ +4
.org 0x68DE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1960      LDI16 RP0,0
.org 0x68E2
    OR R0,R1 ; ahn8_fs_write_large.c:1961      OR R0,R1
.org 0x68E4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1962      LDI16 RP0,0
.org 0x68E8
    BEQ +2 ; ahn8_fs_write_large.c:1963      BEQ +2
.org 0x68EA
    INC16 RP0 ; ahn8_fs_write_large.c:1964      INC16 RP0
.org 0x68EC
    JR +4 ; ahn8_fs_write_large.c:1965      JR L_257
.org 0x68EE
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:1967      LDI16 RP0,1
.org 0x68F2
    OR R0,R1 ; ahn8_fs_write_large.c:1969      OR R0,R1
.org 0x68F4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1970      LDI16 RP0,0
.org 0x68F8
    BEQ +2 ; ahn8_fs_write_large.c:1971      BEQ +2
.org 0x68FA
    INC16 RP0 ; ahn8_fs_write_large.c:1972      INC16 RP0
.org 0x68FC
    JR +4 ; ahn8_fs_write_large.c:1973      JR L_253
.org 0x68FE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1975      LDI16 RP0,0
.org 0x6902
    OR R0,R1 ; ahn8_fs_write_large.c:1977      OR R0,R1
.org 0x6904
    BEQ +14 ; ahn8_fs_write_large.c:1978      BEQ L_250
.org 0x6906
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:1980      LDXI16 RP0,[RP3+2]
.org 0x6909
    ST16 [0x89C4],RP0 ; ahn8_fs_write_large.c:1981      ST16 [g_free_slot_1050+0],RP0
.org 0x690D
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:1982      LDXI16 RP0,[RP3+8]
.org 0x6910
    ST16 [0x89CA],RP0 ; ahn8_fs_write_large.c:1983      ST16 [g_free_cluster_1056+0],RP0
.org 0x6914
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1987      LDI16 RP0,0x0000
.org 0x6918
    ST16 [0x89CC],RP0 ; ahn8_fs_write_large.c:1988      ST16 [g_tail_1058+0],RP0
.org 0x691C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:1989      LDI16 RP0,0x0000
.org 0x6920
    JMP 0x6A65 ; ahn8_fs_write_large.c:1990      JMP L_218
.org 0x6923
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:1994      LDI16 RP0,g_directory_512
.org 0x6927
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write_large.c:1995      LDXI16 RP1,[RP3+2]
.org 0x692A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:1996      ADD16 RP0,RP1
.org 0x692C
    LDX R0,[RP0] ; ahn8_fs_write_large.c:1997      LDX R0,[RP0]
.org 0x692E
    LDI R1,0x00 ; ahn8_fs_write_large.c:1998      LDI R1,0
.org 0x6931
    LDI16 RP1,0x00E5 ; ahn8_fs_write_large.c:1999      LDI16 RP1,0x00E5
.org 0x6935
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2000      CMP16 RP0,RP1
.org 0x6937
    BNE +69 ; ahn8_fs_write_large.c:2001      BNE L_259
.org 0x6939
    LD16 RP0,[0x89C4] ; ahn8_fs_write_large.c:2003      LD16 RP0,[g_free_slot_1050]
.org 0x693D
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2004      LDI16 RP1,0x0200
.org 0x6941
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2005      CMP16 RP0,RP1
.org 0x6943
    BNE +25 ; ahn8_fs_write_large.c:2006      BNE L_264
.org 0x6945
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2008      LDXI16 RP0,[RP3+6]
.org 0x6948
    OR R0,R1 ; ahn8_fs_write_large.c:2009      OR R0,R1
.org 0x694A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2010      LDI16 RP0,0
.org 0x694E
    BNE +2 ; ahn8_fs_write_large.c:2011      BNE +2
.org 0x6950
    INC16 RP0 ; ahn8_fs_write_large.c:2012      INC16 RP0
.org 0x6952
    OR R0,R1 ; ahn8_fs_write_large.c:2013      OR R0,R1
.org 0x6954
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2014      LDI16 RP0,0
.org 0x6958
    BEQ +2 ; ahn8_fs_write_large.c:2015      BEQ +2
.org 0x695A
    INC16 RP0 ; ahn8_fs_write_large.c:2016      INC16 RP0
.org 0x695C
    JR +4 ; ahn8_fs_write_large.c:2017      JR L_265
.org 0x695E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2019      LDI16 RP0,0
.org 0x6962
    OR R0,R1 ; ahn8_fs_write_large.c:2021      OR R0,R1
.org 0x6964
    BEQ +14 ; ahn8_fs_write_large.c:2022      BEQ L_262
.org 0x6966
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2024      LDXI16 RP0,[RP3+2]
.org 0x6969
    ST16 [0x89C4],RP0 ; ahn8_fs_write_large.c:2025      ST16 [g_free_slot_1050+0],RP0
.org 0x696D
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2026      LDXI16 RP0,[RP3+8]
.org 0x6970
    ST16 [0x89CA],RP0 ; ahn8_fs_write_large.c:2027      ST16 [g_free_cluster_1056+0],RP0
.org 0x6974
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2030      LDI16 RP0,0x0000
.org 0x6978
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2031      STXI16 [RP3+6],RP0
.org 0x697B
    JMP 0x6A29 ; ahn8_fs_write_large.c:2032      JMP L_244
.org 0x697E
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2036      LDI16 RP0,g_directory_512
.org 0x6982
    PUSH16 RP0 ; ahn8_fs_write_large.c:2037      PUSH16 RP0
.org 0x6984
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2038      LDXI16 RP0,[RP3+2]
.org 0x6987
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2039      LDI16 RP1,0x000B
.org 0x698B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2040      ADD16 RP0,RP1
.org 0x698D
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2041      MOV16 RP1,RP0
.org 0x698F
    POP16 RP0 ; ahn8_fs_write_large.c:2042      POP16 RP0
.org 0x6991
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2043      ADD16 RP0,RP1
.org 0x6993
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2044      LDX R0,[RP0]
.org 0x6995
    LDI R1,0x00 ; ahn8_fs_write_large.c:2045      LDI R1,0
.org 0x6998
    LDI16 RP1,0x000F ; ahn8_fs_write_large.c:2046      LDI16 RP1,0x000F
.org 0x699C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2047      CMP16 RP0,RP1
.org 0x699E
    BNE +10 ; ahn8_fs_write_large.c:2048      BNE L_267
.org 0x69A0
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2050      LDI16 RP0,0x0001
.org 0x69A4
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2051      STXI16 [RP3+6],RP0
.org 0x69A7
    JMP 0x6A29 ; ahn8_fs_write_large.c:2052      JMP L_244
.org 0x69AA
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2056      LDI16 RP0,0x0000
.org 0x69AE
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2057      STXI16 [RP3+4],RP0
.org 0x69B1
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2059      LDXI16 RP0,[RP3+4]
.org 0x69B4
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2060      LDI16 RP1,0x000B
.org 0x69B8
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2061      CMP16 RP0,RP1
.org 0x69BA
    BHS +64 ; ahn8_fs_write_large.c:2062      BHS L_273
.org 0x69BC
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2064      LDI16 RP0,g_directory_512
.org 0x69C0
    PUSH16 RP0 ; ahn8_fs_write_large.c:2065      PUSH16 RP0
.org 0x69C2
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2066      LDXI16 RP0,[RP3+2]
.org 0x69C5
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2067      LDXI16 RP1,[RP3+4]
.org 0x69C8
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2068      ADD16 RP0,RP1
.org 0x69CA
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2069      MOV16 RP1,RP0
.org 0x69CC
    POP16 RP0 ; ahn8_fs_write_large.c:2070      POP16 RP0
.org 0x69CE
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2071      ADD16 RP0,RP1
.org 0x69D0
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2072      LDX R0,[RP0]
.org 0x69D2
    LDI R1,0x00 ; ahn8_fs_write_large.c:2073      LDI R1,0
.org 0x69D5
    PUSH16 RP0 ; ahn8_fs_write_large.c:2074      PUSH16 RP0
.org 0x69D7
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2075      LDXI16 RP0,[RP3+0]
.org 0x69DA
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2076      LDXI16 RP1,[RP3+4]
.org 0x69DD
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2077      ADD16 RP0,RP1
.org 0x69DF
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2078      LDX R0,[RP0]
.org 0x69E1
    LDI R1,0x00 ; ahn8_fs_write_large.c:2079      LDI R1,0
.org 0x69E4
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2080      MOV16 RP1,RP0
.org 0x69E6
    POP16 RP0 ; ahn8_fs_write_large.c:2081      POP16 RP0
.org 0x69E8
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2082      CMP16 RP0,RP1
.org 0x69EA
    BEQ +2 ; ahn8_fs_write_large.c:2083      BEQ L_274
.org 0x69EC
    JR +14 ; ahn8_fs_write_large.c:2085      JR L_273
.org 0x69EE
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2088      LDXI16 RP0,[RP3+4]
.org 0x69F1
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2089      MOV16 RP2,RP0
.org 0x69F3
    INC16 RP0 ; ahn8_fs_write_large.c:2090      INC16 RP0
.org 0x69F5
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2091      STXI16 [RP3+4],RP0
.org 0x69F8
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2092      MOV16 RP0,RP2
.org 0x69FA
    JR -75 ; ahn8_fs_write_large.c:2093      JR L_271
.org 0x69FC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2097      LDXI16 RP0,[RP3+4]
.org 0x69FF
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2098      LDI16 RP1,0x000B
.org 0x6A03
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2099      CMP16 RP0,RP1
.org 0x6A05
    BNE +27 ; ahn8_fs_write_large.c:2100      BNE L_276
.org 0x6A07
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2102      LDXI16 RP0,[RP3+2]
.org 0x6A0A
    ST16 [0x89C2],RP0 ; ahn8_fs_write_large.c:2103      ST16 [g_slot_1048+0],RP0
.org 0x6A0E
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2104      LDXI16 RP0,[RP3+8]
.org 0x6A11
    ST16 [0x89C8],RP0 ; ahn8_fs_write_large.c:2105      ST16 [g_dir_cluster_1054+0],RP0
.org 0x6A15
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2106      LDXI16 RP0,[RP3+6]
.org 0x6A18
    ST16 [0x89C6],RP0 ; ahn8_fs_write_large.c:2107      ST16 [g_associated_lfn_1052+0],RP0
.org 0x6A1C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2108      LDI16 RP0,0x0000
.org 0x6A20
    JR +67 ; ahn8_fs_write_large.c:2109      JR L_218
.org 0x6A22
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2113      LDI16 RP0,0x0000
.org 0x6A26
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2114      STXI16 [RP3+6],RP0
.org 0x6A29
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2118      LDXI16 RP0,[RP3+2]
.org 0x6A2C
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:2119      LDI16 RP1,0x0020
.org 0x6A30
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2120      ADD16 RP0,RP1
.org 0x6A32
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2121      STXI16 [RP3+2],RP0
.org 0x6A35
    JMP 0x686A ; ahn8_fs_write_large.c:2122      JMP L_243
.org 0x6A38
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2126      LDXI16 RP0,[RP3+10]
.org 0x6A3B
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:2127      LDI16 RP1,0xFFFF
.org 0x6A3F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2128      CMP16 RP0,RP1
.org 0x6A41
    BNE +21 ; ahn8_fs_write_large.c:2129      BNE L_279
.org 0x6A43
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2131      LDXI16 RP0,[RP3+6]
.org 0x6A46
    OR R0,R1 ; ahn8_fs_write_large.c:2132      OR R0,R1
.org 0x6A48
    BEQ +8 ; ahn8_fs_write_large.c:2133      BEQ L_282
.org 0x6A4A
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2135      LDI16 RP0,0x0000
.org 0x6A4E
    ST16 [0x89CC],RP0 ; ahn8_fs_write_large.c:2136      ST16 [g_tail_1058+0],RP0
.org 0x6A52
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2138      LDI16 RP0,0x0000
.org 0x6A56
    JR +13 ; ahn8_fs_write_large.c:2139      JR L_218
.org 0x6A58
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2143      LDXI16 RP0,[RP3+10]
.org 0x6A5B
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2144      STXI16 [RP3+8],RP0
.org 0x6A5E
    JMP 0x67BD ; ahn8_fs_write_large.c:2148      JMP L_228
.org 0x6A61
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2152      LDI16 RP0,0
.org 0x6A65
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:2154      LDI16 RP1,14
.org 0x6A69
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2155      ADD16 RP3,RP1
.org 0x6A6B
    RET ; ahn8_fs_write_large.c:2156      RET
.org 0x6A6C
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:2160      LDI16 RP1,8
.org 0x6A70
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2161      SUB16 RP3,RP1
.org 0x6A72
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2162      LDI16 RP1,0xA000
.org 0x6A76
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2163      CMP16 RP3,RP1
.org 0x6A78
    BHS +3 ; ahn8_fs_write_large.c:2164      BHS +3
.org 0x6A7A
    JMP 0x7649 ; ahn8_fs_write_large.c:2165      JMP __frame_fault
.org 0x6A7D
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2168      LD16 RP0,[g_slot_1048]
.org 0x6A81
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2169      LDI16 RP1,0x0200
.org 0x6A85
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2170      CMP16 RP0,RP1
.org 0x6A87
    BNE +6 ; ahn8_fs_write_large.c:2171      BNE L_287
.org 0x6A89
    LDI16 RP0,0x0107 ; ahn8_fs_write_large.c:2173      LDI16 RP0,0x0107
.org 0x6A8D
    JR +77 ; ahn8_fs_write_large.c:2174      JR L_284
.org 0x6A8F
    LD16 RP0,[0x89C6] ; ahn8_fs_write_large.c:2177      LD16 RP0,[g_associated_lfn_1052]
.org 0x6A93
    OR R0,R1 ; ahn8_fs_write_large.c:2178      OR R0,R1
.org 0x6A95
    BNE +45 ; ahn8_fs_write_large.c:2179      BNE L_291
.org 0x6A97
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2181      LDI16 RP0,g_directory_512
.org 0x6A9B
    PUSH16 RP0 ; ahn8_fs_write_large.c:2182      PUSH16 RP0
.org 0x6A9D
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2183      LD16 RP0,[g_slot_1048]
.org 0x6AA1
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:2184      LDI16 RP1,0x000B
.org 0x6AA5
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2185      ADD16 RP0,RP1
.org 0x6AA7
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2186      MOV16 RP1,RP0
.org 0x6AA9
    POP16 RP0 ; ahn8_fs_write_large.c:2187      POP16 RP0
.org 0x6AAB
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2188      ADD16 RP0,RP1
.org 0x6AAD
    LDX R0,[RP0] ; ahn8_fs_write_large.c:2189      LDX R0,[RP0]
.org 0x6AAF
    LDI R1,0x00 ; ahn8_fs_write_large.c:2190      LDI R1,0
.org 0x6AB2
    ANDI R0,0x1F ; ahn8_fs_write_large.c:2191      ANDI R0,31
.org 0x6AB5
    LDI R1,0x00 ; ahn8_fs_write_large.c:2192      LDI R1,0
.org 0x6AB8
    OR R0,R1 ; ahn8_fs_write_large.c:2193      OR R0,R1
.org 0x6ABA
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2194      LDI16 RP0,0
.org 0x6ABE
    BEQ +2 ; ahn8_fs_write_large.c:2195      BEQ +2
.org 0x6AC0
    INC16 RP0 ; ahn8_fs_write_large.c:2196      INC16 RP0
.org 0x6AC2
    JR +4 ; ahn8_fs_write_large.c:2197      JR L_292
.org 0x6AC4
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2199      LDI16 RP0,1
.org 0x6AC8
    OR R0,R1 ; ahn8_fs_write_large.c:2201      OR R0,R1
.org 0x6ACA
    BEQ +6 ; ahn8_fs_write_large.c:2202      BEQ L_289
.org 0x6ACC
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2204      LDI16 RP0,0x010A
.org 0x6AD0
    JR +10 ; ahn8_fs_write_large.c:2205      JR L_284
.org 0x6AD2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2208      LDI16 RP0,0x0000
.org 0x6AD6
    JR +4 ; ahn8_fs_write_large.c:2209      JR L_284
.org 0x6AD8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2211      LDI16 RP0,0
.org 0x6ADC
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:2213      LDI16 RP1,8
.org 0x6AE0
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2214      ADD16 RP3,RP1
.org 0x6AE2
    RET ; ahn8_fs_write_large.c:2215      RET
.org 0x6AE3
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:2219      LDI16 RP1,14
.org 0x6AE7
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2220      SUB16 RP3,RP1
.org 0x6AE9
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2221      LDI16 RP1,0xA000
.org 0x6AED
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2222      CMP16 RP3,RP1
.org 0x6AEF
    BHS +3 ; ahn8_fs_write_large.c:2223      BHS +3
.org 0x6AF1
    JMP 0x7649 ; ahn8_fs_write_large.c:2224      JMP __frame_fault
.org 0x6AF4
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:2225      LDS16 RP0,[SP+4]
.org 0x6AF7
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2226      STXI16 [RP3+0],RP0
.org 0x6AFA
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:2227      LDS16 RP0,[SP+2]
.org 0x6AFD
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2228      STXI16 [RP3+2],RP0
.org 0x6B00
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2236      LDXI16 RP0,[RP3+0]
.org 0x6B03
    LDI R2,0x07 ; ahn8_fs_write_large.c:2237      LDI R2,7
.org 0x6B06
    SHR R1 ; ahn8_fs_write_large.c:2239      SHR R1
.org 0x6B08
    RCR R0 ; ahn8_fs_write_large.c:2240      RCR R0
.org 0x6B0A
    DEC R2 ; ahn8_fs_write_large.c:2241      DEC R2
.org 0x6B0C
    BNE -8 ; ahn8_fs_write_large.c:2242      BNE L_302
.org 0x6B0E
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2243      STXI16 [RP3+4],RP0
.org 0x6B11
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2245      LDXI16 RP0,[RP3+4]
.org 0x6B14
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:2246      LDI16 RP1,0x0020
.org 0x6B18
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2247      CMP16 RP0,RP1
.org 0x6B1A
    BLO +3 ; ahn8_fs_write_large.c:2248      BLO +3
.org 0x6B1C
    JMP 0x6C56 ; ahn8_fs_write_large.c:2249      JMP L_305
.org 0x6B1F
    LDI16 RP0,0x0060 ; ahn8_fs_write_large.c:2251      LDI16 RP0,0x0060
.org 0x6B23
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2252      LDXI16 RP1,[RP3+4]
.org 0x6B26
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2253      ADD16 RP0,RP1
.org 0x6B28
    PUSH16 RP0 ; ahn8_fs_write_large.c:2254      PUSH16 RP0
.org 0x6B2A
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:2255      LDI16 RP0,g_blockbuf_0
.org 0x6B2E
    PUSH16 RP0 ; ahn8_fs_write_large.c:2256      PUSH16 RP0
.org 0x6B30
    CALL 0x58FF ; ahn8_fs_write_large.c:2257      CALL fn_rd_56
.org 0x6B33
    ADJSP +4 ; ahn8_fs_write_large.c:2258      ADJSP +4
.org 0x6B35
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2259      STXI16 [RP3+8],RP0
.org 0x6B38
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2260      LDXI16 RP0,[RP3+8]
.org 0x6B3B
    OR R0,R1 ; ahn8_fs_write_large.c:2261      OR R0,R1
.org 0x6B3D
    BEQ +6 ; ahn8_fs_write_large.c:2262      BEQ L_307
.org 0x6B3F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2264      LDXI16 RP0,[RP3+8]
.org 0x6B42
    JMP 0x6C60 ; ahn8_fs_write_large.c:2265      JMP L_293
.org 0x6B45
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2268      LDXI16 RP0,[RP3+4]
.org 0x6B48
    PUSH16 RP0 ; ahn8_fs_write_large.c:2269      PUSH16 RP0
.org 0x6B4A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2270      LDXI16 RP0,[RP3+0]
.org 0x6B4D
    LDI R2,0x07 ; ahn8_fs_write_large.c:2271      LDI R2,7
.org 0x6B50
    SHR R1 ; ahn8_fs_write_large.c:2273      SHR R1
.org 0x6B52
    RCR R0 ; ahn8_fs_write_large.c:2274      RCR R0
.org 0x6B54
    DEC R2 ; ahn8_fs_write_large.c:2275      DEC R2
.org 0x6B56
    BNE -8 ; ahn8_fs_write_large.c:2276      BNE L_311
.org 0x6B58
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2277      MOV16 RP1,RP0
.org 0x6B5A
    POP16 RP0 ; ahn8_fs_write_large.c:2278      POP16 RP0
.org 0x6B5C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2279      CMP16 RP0,RP1
.org 0x6B5E
    BNE +12 ; ahn8_fs_write_large.c:2280      BNE L_309
.org 0x6B60
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2282      LDXI16 RP0,[RP3+0]
.org 0x6B63
    PUSH16 RP0 ; ahn8_fs_write_large.c:2283      PUSH16 RP0
.org 0x6B65
    CALL 0x5A7F ; ahn8_fs_write_large.c:2284      CALL fn_fat_offset_61
.org 0x6B68
    ADJSP +2 ; ahn8_fs_write_large.c:2285      ADJSP +2
.org 0x6B6A
    JR +4 ; ahn8_fs_write_large.c:2286      JR L_310
.org 0x6B6C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2288      LDI16 RP0,0x0000
.org 0x6B70
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2290      STXI16 [RP3+6],RP0
.org 0x6B73
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2293      LDXI16 RP0,[RP3+6]
.org 0x6B76
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2294      LDI16 RP1,0x0200
.org 0x6B7A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2295      CMP16 RP0,RP1
.org 0x6B7C
    BLO +3 ; ahn8_fs_write_large.c:2296      BLO +3
.org 0x6B7E
    JMP 0x6C47 ; ahn8_fs_write_large.c:2297      JMP L_315
.org 0x6B81
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:2299      LDI16 RP0,g_blockbuf_0
.org 0x6B85
    PUSH16 RP0 ; ahn8_fs_write_large.c:2300      PUSH16 RP0
.org 0x6B87
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2301      LDXI16 RP0,[RP3+6]
.org 0x6B8A
    PUSH16 RP0 ; ahn8_fs_write_large.c:2302      PUSH16 RP0
.org 0x6B8C
    CALL 0x597D ; ahn8_fs_write_large.c:2303      CALL fn_w_58
.org 0x6B8F
    ADJSP +4 ; ahn8_fs_write_large.c:2304      ADJSP +4
.org 0x6B91
    OR R0,R1 ; ahn8_fs_write_large.c:2305      OR R0,R1
.org 0x6B93
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2306      LDI16 RP0,0
.org 0x6B97
    BNE +2 ; ahn8_fs_write_large.c:2307      BNE +2
.org 0x6B99
    INC16 RP0 ; ahn8_fs_write_large.c:2308      INC16 RP0
.org 0x6B9B
    OR R0,R1 ; ahn8_fs_write_large.c:2309      OR R0,R1
.org 0x6B9D
    BEQ +45 ; ahn8_fs_write_large.c:2310      BEQ L_319
.org 0x6B9F
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:2312      LDI16 RP0,g_blockbuf_0
.org 0x6BA3
    PUSH16 RP0 ; ahn8_fs_write_large.c:2313      PUSH16 RP0
.org 0x6BA5
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2314      LDXI16 RP0,[RP3+6]
.org 0x6BA8
    INC16 RP0 ; ahn8_fs_write_large.c:2315      INC16 RP0
.org 0x6BAA
    INC16 RP0 ; ahn8_fs_write_large.c:2316      INC16 RP0
.org 0x6BAC
    PUSH16 RP0 ; ahn8_fs_write_large.c:2317      PUSH16 RP0
.org 0x6BAE
    CALL 0x597D ; ahn8_fs_write_large.c:2318      CALL fn_w_58
.org 0x6BB1
    ADJSP +4 ; ahn8_fs_write_large.c:2319      ADJSP +4
.org 0x6BB3
    ANDI R1,0x0F ; ahn8_fs_write_large.c:2320      ANDI R1,15
.org 0x6BB6
    OR R0,R1 ; ahn8_fs_write_large.c:2321      OR R0,R1
.org 0x6BB8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2322      LDI16 RP0,0
.org 0x6BBC
    BNE +2 ; ahn8_fs_write_large.c:2323      BNE +2
.org 0x6BBE
    INC16 RP0 ; ahn8_fs_write_large.c:2324      INC16 RP0
.org 0x6BC0
    OR R0,R1 ; ahn8_fs_write_large.c:2325      OR R0,R1
.org 0x6BC2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2326      LDI16 RP0,0
.org 0x6BC6
    BEQ +2 ; ahn8_fs_write_large.c:2327      BEQ +2
.org 0x6BC8
    INC16 RP0 ; ahn8_fs_write_large.c:2328      INC16 RP0
.org 0x6BCA
    JR +4 ; ahn8_fs_write_large.c:2329      JR L_320
.org 0x6BCC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2331      LDI16 RP0,0
.org 0x6BD0
    OR R0,R1 ; ahn8_fs_write_large.c:2333      OR R0,R1
.org 0x6BD2
    BEQ +100 ; ahn8_fs_write_large.c:2334      BEQ L_317
.org 0x6BD4
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2337      LDXI16 RP0,[RP3+4]
.org 0x6BD7
    LDI R2,0x07 ; ahn8_fs_write_large.c:2338      LDI R2,7
.org 0x6BDA
    SHL R0 ; ahn8_fs_write_large.c:2340      SHL R0
.org 0x6BDC
    RCL R1 ; ahn8_fs_write_large.c:2341      RCL R1
.org 0x6BDE
    DEC R2 ; ahn8_fs_write_large.c:2342      DEC R2
.org 0x6BE0
    BNE -8 ; ahn8_fs_write_large.c:2343      BNE L_322
.org 0x6BE2
    PUSH16 RP0 ; ahn8_fs_write_large.c:2344      PUSH16 RP0
.org 0x6BE4
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2345      LDXI16 RP0,[RP3+6]
.org 0x6BE7
    SHR R1 ; ahn8_fs_write_large.c:2346      SHR R1
.org 0x6BE9
    RCR R0 ; ahn8_fs_write_large.c:2347      RCR R0
.org 0x6BEB
    SHR R1 ; ahn8_fs_write_large.c:2348      SHR R1
.org 0x6BED
    RCR R0 ; ahn8_fs_write_large.c:2349      RCR R0
.org 0x6BEF
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:2350      MOV16 RP1,RP0
.org 0x6BF1
    POP16 RP0 ; ahn8_fs_write_large.c:2351      POP16 RP0
.org 0x6BF3
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2352      ADD16 RP0,RP1
.org 0x6BF5
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:2353      STXI16 [RP3+12],RP0
.org 0x6BF8
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:2354      LDXI16 RP0,[RP3+12]
.org 0x6BFB
    PUSH16 RP0 ; ahn8_fs_write_large.c:2355      PUSH16 RP0
.org 0x6BFD
    LDI16 RP0,0x000A ; ahn8_fs_write_large.c:2356      LDI16 RP0,10
.org 0x6C01
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2357      ADD16 RP0,RP3
.org 0x6C03
    PUSH16 RP0 ; ahn8_fs_write_large.c:2358      PUSH16 RP0
.org 0x6C05
    CALL 0x5AB4 ; ahn8_fs_write_large.c:2359      CALL fn_fat_get_62
.org 0x6C08
    ADJSP +4 ; ahn8_fs_write_large.c:2360      ADJSP +4
.org 0x6C0A
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2361      STXI16 [RP3+8],RP0
.org 0x6C0D
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2362      LDXI16 RP0,[RP3+8]
.org 0x6C10
    OR R0,R1 ; ahn8_fs_write_large.c:2363      OR R0,R1
.org 0x6C12
    BEQ +5 ; ahn8_fs_write_large.c:2364      BEQ L_323
.org 0x6C14
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2366      LDXI16 RP0,[RP3+8]
.org 0x6C17
    JR +71 ; ahn8_fs_write_large.c:2367      JR L_293
.org 0x6C19
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2370      LDXI16 RP0,[RP3+10]
.org 0x6C1C
    OR R0,R1 ; ahn8_fs_write_large.c:2371      OR R0,R1
.org 0x6C1E
    BEQ +6 ; ahn8_fs_write_large.c:2372      BEQ L_325
.org 0x6C20
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2374      LDI16 RP0,0x0102
.org 0x6C24
    JR +58 ; ahn8_fs_write_large.c:2375      JR L_293
.org 0x6C26
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2378      LDXI16 RP0,[RP3+2]
.org 0x6C29
    PUSH16 RP0 ; ahn8_fs_write_large.c:2379      PUSH16 RP0
.org 0x6C2B
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:2380      LDXI16 RP0,[RP3+12]
.org 0x6C2E
    POP16 RP1 ; ahn8_fs_write_large.c:2381      POP16 RP1
.org 0x6C30
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:2382      STX16 [RP1],RP0
.org 0x6C32
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2383      LDI16 RP0,0x0000
.org 0x6C36
    JR +40 ; ahn8_fs_write_large.c:2384      JR L_293
.org 0x6C38
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2390      LDXI16 RP0,[RP3+6]
.org 0x6C3B
    LDI16 RP1,0x0004 ; ahn8_fs_write_large.c:2391      LDI16 RP1,0x0004
.org 0x6C3F
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2392      ADD16 RP0,RP1
.org 0x6C41
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2393      STXI16 [RP3+6],RP0
.org 0x6C44
    JMP 0x6B73 ; ahn8_fs_write_large.c:2394      JMP L_313
.org 0x6C47
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2400      LDXI16 RP0,[RP3+4]
.org 0x6C4A
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2401      MOV16 RP2,RP0
.org 0x6C4C
    INC16 RP0 ; ahn8_fs_write_large.c:2402      INC16 RP0
.org 0x6C4E
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2403      STXI16 [RP3+4],RP0
.org 0x6C51
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2404      MOV16 RP0,RP2
.org 0x6C53
    JMP 0x6B11 ; ahn8_fs_write_large.c:2405      JMP L_303
.org 0x6C56
    LDI16 RP0,0x0109 ; ahn8_fs_write_large.c:2409      LDI16 RP0,0x0109
.org 0x6C5A
    JR +4 ; ahn8_fs_write_large.c:2410      JR L_293
.org 0x6C5C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2412      LDI16 RP0,0
.org 0x6C60
    LDI16 RP1,0x000E ; ahn8_fs_write_large.c:2414      LDI16 RP1,14
.org 0x6C64
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2415      ADD16 RP3,RP1
.org 0x6C66
    RET ; ahn8_fs_write_large.c:2416      RET
.org 0x6C67
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:2420      LDI16 RP1,12
.org 0x6C6B
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2421      SUB16 RP3,RP1
.org 0x6C6D
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2422      LDI16 RP1,0xA000
.org 0x6C71
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2423      CMP16 RP3,RP1
.org 0x6C73
    BHS +3 ; ahn8_fs_write_large.c:2424      BHS +3
.org 0x6C75
    JMP 0x7649 ; ahn8_fs_write_large.c:2425      JMP __frame_fault
.org 0x6C78
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2434      LDI16 RP0,g_directory_512
.org 0x6C7C
    PUSH16 RP0 ; ahn8_fs_write_large.c:2435      PUSH16 RP0
.org 0x6C7E
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2436      LD16 RP0,[g_slot_1048]
.org 0x6C82
    LDI16 RP1,0x001C ; ahn8_fs_write_large.c:2437      LDI16 RP1,0x001C
.org 0x6C86
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2438      ADD16 RP0,RP1
.org 0x6C88
    PUSH16 RP0 ; ahn8_fs_write_large.c:2439      PUSH16 RP0
.org 0x6C8A
    CALL 0x597D ; ahn8_fs_write_large.c:2440      CALL fn_w_58
.org 0x6C8D
    ADJSP +4 ; ahn8_fs_write_large.c:2441      ADJSP +4
.org 0x6C8F
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2442      STXI16 [RP3+0],RP0
.org 0x6C92
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2443      LDI16 RP0,g_directory_512
.org 0x6C96
    PUSH16 RP0 ; ahn8_fs_write_large.c:2444      PUSH16 RP0
.org 0x6C98
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2445      LD16 RP0,[g_slot_1048]
.org 0x6C9C
    LDI16 RP1,0x001A ; ahn8_fs_write_large.c:2446      LDI16 RP1,0x001A
.org 0x6CA0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2447      ADD16 RP0,RP1
.org 0x6CA2
    PUSH16 RP0 ; ahn8_fs_write_large.c:2448      PUSH16 RP0
.org 0x6CA4
    CALL 0x597D ; ahn8_fs_write_large.c:2449      CALL fn_w_58
.org 0x6CA7
    ADJSP +4 ; ahn8_fs_write_large.c:2450      ADJSP +4
.org 0x6CA9
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2451      STXI16 [RP3+2],RP0
.org 0x6CAC
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2453      LDI16 RP0,g_directory_512
.org 0x6CB0
    PUSH16 RP0 ; ahn8_fs_write_large.c:2454      PUSH16 RP0
.org 0x6CB2
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2455      LD16 RP0,[g_slot_1048]
.org 0x6CB6
    LDI16 RP1,0x001E ; ahn8_fs_write_large.c:2456      LDI16 RP1,0x001E
.org 0x6CBA
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2457      ADD16 RP0,RP1
.org 0x6CBC
    PUSH16 RP0 ; ahn8_fs_write_large.c:2458      PUSH16 RP0
.org 0x6CBE
    CALL 0x597D ; ahn8_fs_write_large.c:2459      CALL fn_w_58
.org 0x6CC1
    ADJSP +4 ; ahn8_fs_write_large.c:2460      ADJSP +4
.org 0x6CC3
    OR R0,R1 ; ahn8_fs_write_large.c:2461      OR R0,R1
.org 0x6CC5
    BNE +35 ; ahn8_fs_write_large.c:2462      BNE L_344
.org 0x6CC7
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2464      LDI16 RP0,g_directory_512
.org 0x6CCB
    PUSH16 RP0 ; ahn8_fs_write_large.c:2465      PUSH16 RP0
.org 0x6CCD
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2466      LD16 RP0,[g_slot_1048]
.org 0x6CD1
    LDI16 RP1,0x0014 ; ahn8_fs_write_large.c:2467      LDI16 RP1,0x0014
.org 0x6CD5
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2468      ADD16 RP0,RP1
.org 0x6CD7
    PUSH16 RP0 ; ahn8_fs_write_large.c:2469      PUSH16 RP0
.org 0x6CD9
    CALL 0x597D ; ahn8_fs_write_large.c:2470      CALL fn_w_58
.org 0x6CDC
    ADJSP +4 ; ahn8_fs_write_large.c:2471      ADJSP +4
.org 0x6CDE
    OR R0,R1 ; ahn8_fs_write_large.c:2472      OR R0,R1
.org 0x6CE0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2473      LDI16 RP0,0
.org 0x6CE4
    BEQ +2 ; ahn8_fs_write_large.c:2474      BEQ +2
.org 0x6CE6
    INC16 RP0 ; ahn8_fs_write_large.c:2475      INC16 RP0
.org 0x6CE8
    JR +4 ; ahn8_fs_write_large.c:2476      JR L_345
.org 0x6CEA
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2478      LDI16 RP0,1
.org 0x6CEE
    OR R0,R1 ; ahn8_fs_write_large.c:2480      OR R0,R1
.org 0x6CF0
    BNE +31 ; ahn8_fs_write_large.c:2481      BNE L_342
.org 0x6CF2
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2483      LDXI16 RP0,[RP3+0]
.org 0x6CF5
    LDI16 RP1,0x4000 ; ahn8_fs_write_large.c:2484      LDI16 RP1,0x4000
.org 0x6CF9
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2485      CMP16 RP0,RP1
.org 0x6CFB
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2486      LDI16 RP0,1
.org 0x6CFF
    BHI +4 ; ahn8_fs_write_large.c:2487      BHI +4
.org 0x6D01
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2488      LDI16 RP0,0
.org 0x6D05
    OR R0,R1 ; ahn8_fs_write_large.c:2489      OR R0,R1
.org 0x6D07
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2490      LDI16 RP0,0
.org 0x6D0B
    BEQ +2 ; ahn8_fs_write_large.c:2491      BEQ +2
.org 0x6D0D
    INC16 RP0 ; ahn8_fs_write_large.c:2492      INC16 RP0
.org 0x6D0F
    JR +4 ; ahn8_fs_write_large.c:2493      JR L_343
.org 0x6D11
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2495      LDI16 RP0,1
.org 0x6D15
    OR R0,R1 ; ahn8_fs_write_large.c:2497      OR R0,R1
.org 0x6D17
    BNE +48 ; ahn8_fs_write_large.c:2498      BNE L_340
.org 0x6D19
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2501      LDXI16 RP0,[RP3+0]
.org 0x6D1C
    OR R0,R1 ; ahn8_fs_write_large.c:2502      OR R0,R1
.org 0x6D1E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2503      LDI16 RP0,0
.org 0x6D22
    BNE +2 ; ahn8_fs_write_large.c:2504      BNE +2
.org 0x6D24
    INC16 RP0 ; ahn8_fs_write_large.c:2505      INC16 RP0
.org 0x6D26
    OR R0,R1 ; ahn8_fs_write_large.c:2506      OR R0,R1
.org 0x6D28
    BEQ +15 ; ahn8_fs_write_large.c:2507      BEQ L_346
.org 0x6D2A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2509      LDXI16 RP0,[RP3+2]
.org 0x6D2D
    OR R0,R1 ; ahn8_fs_write_large.c:2510      OR R0,R1
.org 0x6D2F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2511      LDI16 RP0,0
.org 0x6D33
    BEQ +2 ; ahn8_fs_write_large.c:2512      BEQ +2
.org 0x6D35
    INC16 RP0 ; ahn8_fs_write_large.c:2513      INC16 RP0
.org 0x6D37
    JR +4 ; ahn8_fs_write_large.c:2514      JR L_347
.org 0x6D39
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2516      LDI16 RP0,0
.org 0x6D3D
    OR R0,R1 ; ahn8_fs_write_large.c:2519      OR R0,R1
.org 0x6D3F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2520      LDI16 RP0,0
.org 0x6D43
    BEQ +2 ; ahn8_fs_write_large.c:2521      BEQ +2
.org 0x6D45
    INC16 RP0 ; ahn8_fs_write_large.c:2522      INC16 RP0
.org 0x6D47
    JR +4 ; ahn8_fs_write_large.c:2523      JR L_341
.org 0x6D49
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2525      LDI16 RP0,1
.org 0x6D4D
    OR R0,R1 ; ahn8_fs_write_large.c:2528      OR R0,R1
.org 0x6D4F
    BNE +81 ; ahn8_fs_write_large.c:2529      BNE L_338
.org 0x6D51
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2531      LDXI16 RP0,[RP3+0]
.org 0x6D54
    OR R0,R1 ; ahn8_fs_write_large.c:2532      OR R0,R1
.org 0x6D56
    BEQ +58 ; ahn8_fs_write_large.c:2533      BEQ L_348
.org 0x6D58
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2535      LDXI16 RP0,[RP3+2]
.org 0x6D5B
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:2536      LDI16 RP1,0x0003
.org 0x6D5F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2537      CMP16 RP0,RP1
.org 0x6D61
    BLO +31 ; ahn8_fs_write_large.c:2538      BLO L_350
.org 0x6D63
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2540      LDXI16 RP0,[RP3+2]
.org 0x6D66
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:2541      LDI16 RP1,0x1000
.org 0x6D6A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2542      CMP16 RP0,RP1
.org 0x6D6C
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2543      LDI16 RP0,1
.org 0x6D70
    BHS +4 ; ahn8_fs_write_large.c:2544      BHS +4
.org 0x6D72
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2545      LDI16 RP0,0
.org 0x6D76
    OR R0,R1 ; ahn8_fs_write_large.c:2546      OR R0,R1
.org 0x6D78
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2547      LDI16 RP0,0
.org 0x6D7C
    BEQ +2 ; ahn8_fs_write_large.c:2548      BEQ +2
.org 0x6D7E
    INC16 RP0 ; ahn8_fs_write_large.c:2549      INC16 RP0
.org 0x6D80
    JR +4 ; ahn8_fs_write_large.c:2550      JR L_351
.org 0x6D82
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2552      LDI16 RP0,1
.org 0x6D86
    OR R0,R1 ; ahn8_fs_write_large.c:2554      OR R0,R1
.org 0x6D88
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2555      LDI16 RP0,0
.org 0x6D8C
    BEQ +2 ; ahn8_fs_write_large.c:2556      BEQ +2
.org 0x6D8E
    INC16 RP0 ; ahn8_fs_write_large.c:2557      INC16 RP0
.org 0x6D90
    JR +4 ; ahn8_fs_write_large.c:2558      JR L_349
.org 0x6D92
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2560      LDI16 RP0,0
.org 0x6D96
    OR R0,R1 ; ahn8_fs_write_large.c:2562      OR R0,R1
.org 0x6D98
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2563      LDI16 RP0,0
.org 0x6D9C
    BEQ +2 ; ahn8_fs_write_large.c:2564      BEQ +2
.org 0x6D9E
    INC16 RP0 ; ahn8_fs_write_large.c:2565      INC16 RP0
.org 0x6DA0
    JR +4 ; ahn8_fs_write_large.c:2566      JR L_339
.org 0x6DA2
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2568      LDI16 RP0,1
.org 0x6DA6
    OR R0,R1 ; ahn8_fs_write_large.c:2571      OR R0,R1
.org 0x6DA8
    BEQ +7 ; ahn8_fs_write_large.c:2572      BEQ L_336
.org 0x6DAA
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2575      LDI16 RP0,0x010A
.org 0x6DAE
    JMP 0x6EC6 ; ahn8_fs_write_large.c:2576      JMP L_327
.org 0x6DB1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2579      LDXI16 RP0,[RP3+0]
.org 0x6DB4
    LDI16 RP1,0x01FF ; ahn8_fs_write_large.c:2580      LDI16 RP1,0x01FF
.org 0x6DB8
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2581      ADD16 RP0,RP1
.org 0x6DBA
    MOV R0,R1 ; ahn8_fs_write_large.c:2582      MOV R0,R1
.org 0x6DBC
    LDI R1,0x00 ; ahn8_fs_write_large.c:2583      LDI R1,0
.org 0x6DBF
    SHR R1 ; ahn8_fs_write_large.c:2584      SHR R1
.org 0x6DC1
    RCR R0 ; ahn8_fs_write_large.c:2585      RCR R0
.org 0x6DC3
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2586      STXI16 [RP3+4],RP0
.org 0x6DC6
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2587      LDXI16 RP0,[RP3+4]
.org 0x6DC9
    ST16 [0x8A50],RP0 ; ahn8_fs_write_large.c:2588      ST16 [g_oldcount_1190+0],RP0
.org 0x6DCD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2590      LDI16 RP0,0x0000
.org 0x6DD1
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2591      STXI16 [RP3+8],RP0
.org 0x6DD4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2593      LDXI16 RP0,[RP3+8]
.org 0x6DD7
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2594      LDXI16 RP1,[RP3+4]
.org 0x6DDA
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2595      CMP16 RP0,RP1
.org 0x6DDC
    BLO +3 ; ahn8_fs_write_large.c:2596      BLO +3
.org 0x6DDE
    JMP 0x6EBC ; ahn8_fs_write_large.c:2597      JMP L_355
.org 0x6DE1
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2599      LDXI16 RP0,[RP3+2]
.org 0x6DE4
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:2600      LDI16 RP1,0x0003
.org 0x6DE8
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2601      CMP16 RP0,RP1
.org 0x6DEA
    BLO +31 ; ahn8_fs_write_large.c:2602      BLO L_359
.org 0x6DEC
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2604      LDXI16 RP0,[RP3+2]
.org 0x6DEF
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:2605      LDI16 RP1,0x1000
.org 0x6DF3
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2606      CMP16 RP0,RP1
.org 0x6DF5
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2607      LDI16 RP0,1
.org 0x6DF9
    BHS +4 ; ahn8_fs_write_large.c:2608      BHS +4
.org 0x6DFB
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2609      LDI16 RP0,0
.org 0x6DFF
    OR R0,R1 ; ahn8_fs_write_large.c:2610      OR R0,R1
.org 0x6E01
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2611      LDI16 RP0,0
.org 0x6E05
    BEQ +2 ; ahn8_fs_write_large.c:2612      BEQ +2
.org 0x6E07
    INC16 RP0 ; ahn8_fs_write_large.c:2613      INC16 RP0
.org 0x6E09
    JR +4 ; ahn8_fs_write_large.c:2614      JR L_360
.org 0x6E0B
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2616      LDI16 RP0,1
.org 0x6E0F
    OR R0,R1 ; ahn8_fs_write_large.c:2618      OR R0,R1
.org 0x6E11
    BEQ +7 ; ahn8_fs_write_large.c:2619      BEQ L_357
.org 0x6E13
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2621      LDI16 RP0,0x0102
.org 0x6E17
    JMP 0x6EC6 ; ahn8_fs_write_large.c:2622      JMP L_327
.org 0x6E1A
    LDI16 RP0,0x8A10 ; ahn8_fs_write_large.c:2625      LDI16 RP0,g_oldchain_1126
.org 0x6E1E
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:2626      LDXI16 RP1,[RP3+8]
.org 0x6E21
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:2627      ADD16 RP1,RP1
.org 0x6E23
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2628      ADD16 RP0,RP1
.org 0x6E25
    PUSH16 RP0 ; ahn8_fs_write_large.c:2629      PUSH16 RP0
.org 0x6E27
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2630      LDXI16 RP0,[RP3+2]
.org 0x6E2A
    POP16 RP1 ; ahn8_fs_write_large.c:2631      POP16 RP1
.org 0x6E2C
    STX16 [RP1],RP0 ; ahn8_fs_write_large.c:2632      STX16 [RP1],RP0
.org 0x6E2E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2633      LDXI16 RP0,[RP3+2]
.org 0x6E31
    PUSH16 RP0 ; ahn8_fs_write_large.c:2634      PUSH16 RP0
.org 0x6E33
    LDI16 RP0,0x000A ; ahn8_fs_write_large.c:2635      LDI16 RP0,10
.org 0x6E37
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2636      ADD16 RP0,RP3
.org 0x6E39
    PUSH16 RP0 ; ahn8_fs_write_large.c:2637      PUSH16 RP0
.org 0x6E3B
    CALL 0x5AB4 ; ahn8_fs_write_large.c:2638      CALL fn_fat_get_62
.org 0x6E3E
    ADJSP +4 ; ahn8_fs_write_large.c:2639      ADJSP +4
.org 0x6E40
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2640      STXI16 [RP3+6],RP0
.org 0x6E43
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2641      LDXI16 RP0,[RP3+6]
.org 0x6E46
    OR R0,R1 ; ahn8_fs_write_large.c:2642      OR R0,R1
.org 0x6E48
    BEQ +6 ; ahn8_fs_write_large.c:2643      BEQ L_361
.org 0x6E4A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2645      LDXI16 RP0,[RP3+6]
.org 0x6E4D
    JMP 0x6EC6 ; ahn8_fs_write_large.c:2646      JMP L_327
.org 0x6E50
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2649      LDXI16 RP0,[RP3+8]
.org 0x6E53
    INC16 RP0 ; ahn8_fs_write_large.c:2650      INC16 RP0
.org 0x6E55
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write_large.c:2651      LDXI16 RP1,[RP3+4]
.org 0x6E58
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2652      CMP16 RP0,RP1
.org 0x6E5A
    BNE +19 ; ahn8_fs_write_large.c:2653      BNE L_363
.org 0x6E5C
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2655      LDXI16 RP0,[RP3+10]
.org 0x6E5F
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:2656      LDI16 RP1,0xFFFF
.org 0x6E63
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2657      CMP16 RP0,RP1
.org 0x6E65
    BEQ +6 ; ahn8_fs_write_large.c:2658      BEQ L_366
.org 0x6E67
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2660      LDI16 RP0,0x0102
.org 0x6E6B
    JR +89 ; ahn8_fs_write_large.c:2661      JR L_327
.org 0x6E6D
    JR +56 ; ahn8_fs_write_large.c:2664      JR L_364
.org 0x6E6F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2667      LDXI16 RP0,[RP3+10]
.org 0x6E72
    LDI16 RP1,0x0003 ; ahn8_fs_write_large.c:2668      LDI16 RP1,0x0003
.org 0x6E76
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2669      CMP16 RP0,RP1
.org 0x6E78
    BLO +31 ; ahn8_fs_write_large.c:2670      BLO L_370
.org 0x6E7A
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2672      LDXI16 RP0,[RP3+10]
.org 0x6E7D
    LDI16 RP1,0x1000 ; ahn8_fs_write_large.c:2673      LDI16 RP1,0x1000
.org 0x6E81
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2674      CMP16 RP0,RP1
.org 0x6E83
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2675      LDI16 RP0,1
.org 0x6E87
    BHS +4 ; ahn8_fs_write_large.c:2676      BHS +4
.org 0x6E89
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2677      LDI16 RP0,0
.org 0x6E8D
    OR R0,R1 ; ahn8_fs_write_large.c:2678      OR R0,R1
.org 0x6E8F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2679      LDI16 RP0,0
.org 0x6E93
    BEQ +2 ; ahn8_fs_write_large.c:2680      BEQ +2
.org 0x6E95
    INC16 RP0 ; ahn8_fs_write_large.c:2681      INC16 RP0
.org 0x6E97
    JR +4 ; ahn8_fs_write_large.c:2682      JR L_371
.org 0x6E99
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2684      LDI16 RP0,1
.org 0x6E9D
    OR R0,R1 ; ahn8_fs_write_large.c:2686      OR R0,R1
.org 0x6E9F
    BEQ +6 ; ahn8_fs_write_large.c:2687      BEQ L_368
.org 0x6EA1
    LDI16 RP0,0x0102 ; ahn8_fs_write_large.c:2689      LDI16 RP0,0x0102
.org 0x6EA5
    JR +31 ; ahn8_fs_write_large.c:2690      JR L_327
.org 0x6EA7
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:2694      LDXI16 RP0,[RP3+10]
.org 0x6EAA
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2695      STXI16 [RP3+2],RP0
.org 0x6EAD
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2699      LDXI16 RP0,[RP3+8]
.org 0x6EB0
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2700      MOV16 RP2,RP0
.org 0x6EB2
    INC16 RP0 ; ahn8_fs_write_large.c:2701      INC16 RP0
.org 0x6EB4
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2702      STXI16 [RP3+8],RP0
.org 0x6EB7
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2703      MOV16 RP0,RP2
.org 0x6EB9
    JMP 0x6DD4 ; ahn8_fs_write_large.c:2704      JMP L_353
.org 0x6EBC
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2708      LDI16 RP0,0x0000
.org 0x6EC0
    JR +4 ; ahn8_fs_write_large.c:2709      JR L_327
.org 0x6EC2
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2711      LDI16 RP0,0
.org 0x6EC6
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:2713      LDI16 RP1,12
.org 0x6ECA
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2714      ADD16 RP3,RP1
.org 0x6ECC
    RET ; ahn8_fs_write_large.c:2715      RET
.org 0x6ECD
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:2719      LDI16 RP1,10
.org 0x6ED1
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2720      SUB16 RP3,RP1
.org 0x6ED3
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2721      LDI16 RP1,0xA000
.org 0x6ED7
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2722      CMP16 RP3,RP1
.org 0x6ED9
    BHS +3 ; ahn8_fs_write_large.c:2723      BHS +3
.org 0x6EDB
    JMP 0x7649 ; ahn8_fs_write_large.c:2724      JMP __frame_fault
.org 0x6EDE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2729      LDI16 RP0,0x0000
.org 0x6EE2
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2730      STXI16 [RP3+0],RP0
.org 0x6EE5
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2732      LDXI16 RP0,[RP3+0]
.org 0x6EE8
    LD16 RP1,[0x8A50] ; ahn8_fs_write_large.c:2733      LD16 RP1,[g_oldcount_1190]
.org 0x6EEC
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2734      CMP16 RP0,RP1
.org 0x6EEE
    BHS +55 ; ahn8_fs_write_large.c:2735      BHS L_380
.org 0x6EF0
    LDI16 RP0,0x8A10 ; ahn8_fs_write_large.c:2737      LDI16 RP0,g_oldchain_1126
.org 0x6EF4
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write_large.c:2738      LDXI16 RP1,[RP3+0]
.org 0x6EF7
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:2739      ADD16 RP1,RP1
.org 0x6EF9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2740      ADD16 RP0,RP1
.org 0x6EFB
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:2741      LDX16 RP0,[RP0]
.org 0x6EFD
    PUSH16 RP0 ; ahn8_fs_write_large.c:2742      PUSH16 RP0
.org 0x6EFF
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2743      LDI16 RP0,0x0000
.org 0x6F03
    PUSH16 RP0 ; ahn8_fs_write_large.c:2744      PUSH16 RP0
.org 0x6F05
    CALL 0x5CC4 ; ahn8_fs_write_large.c:2745      CALL fn_fat_set_63
.org 0x6F08
    ADJSP +4 ; ahn8_fs_write_large.c:2746      ADJSP +4
.org 0x6F0A
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2747      STXI16 [RP3+2],RP0
.org 0x6F0D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2748      LDXI16 RP0,[RP3+2]
.org 0x6F10
    OR R0,R1 ; ahn8_fs_write_large.c:2749      OR R0,R1
.org 0x6F12
    BEQ +5 ; ahn8_fs_write_large.c:2750      BEQ L_382
.org 0x6F14
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2752      LDXI16 RP0,[RP3+2]
.org 0x6F17
    JR +24 ; ahn8_fs_write_large.c:2753      JR L_372
.org 0x6F19
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2757      LDXI16 RP0,[RP3+0]
.org 0x6F1C
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:2758      MOV16 RP2,RP0
.org 0x6F1E
    INC16 RP0 ; ahn8_fs_write_large.c:2759      INC16 RP0
.org 0x6F20
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2760      STXI16 [RP3+0],RP0
.org 0x6F23
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:2761      MOV16 RP0,RP2
.org 0x6F25
    JR -66 ; ahn8_fs_write_large.c:2762      JR L_378
.org 0x6F27
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2765      LDI16 RP0,0x0000
.org 0x6F2B
    JR +4 ; ahn8_fs_write_large.c:2766      JR L_372
.org 0x6F2D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2768      LDI16 RP0,0
.org 0x6F31
    LDI16 RP1,0x000A ; ahn8_fs_write_large.c:2770      LDI16 RP1,10
.org 0x6F35
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:2771      ADD16 RP3,RP1
.org 0x6F37
    RET ; ahn8_fs_write_large.c:2772      RET
.org 0x6F38
    LDI16 RP1,0x0022 ; ahn8_fs_write_large.c:2776      LDI16 RP1,34
.org 0x6F3C
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:2777      SUB16 RP3,RP1
.org 0x6F3E
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:2778      LDI16 RP1,0xA000
.org 0x6F42
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:2779      CMP16 RP3,RP1
.org 0x6F44
    BHS +3 ; ahn8_fs_write_large.c:2780      BHS +3
.org 0x6F46
    JMP 0x7649 ; ahn8_fs_write_large.c:2781      JMP __frame_fault
.org 0x6F49
    LDS16 RP0,[SP+6] ; ahn8_fs_write_large.c:2782      LDS16 RP0,[SP+6]
.org 0x6F4C
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:2783      STXI16 [RP3+0],RP0
.org 0x6F4F
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:2784      LDS16 RP0,[SP+4]
.org 0x6F52
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:2785      STXI16 [RP3+2],RP0
.org 0x6F55
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:2786      LDS16 RP0,[SP+2]
.org 0x6F58
    STXI16 [RP3+4],RP0 ; ahn8_fs_write_large.c:2787      STXI16 [RP3+4],RP0
.org 0x6F5B
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2795      LDI16 RP0,0x0000
.org 0x6F5F
    STXI16 [RP3+16],RP0 ; ahn8_fs_write_large.c:2796      STXI16 [RP3+16],RP0
.org 0x6F62
    LDI16 RP0,0x0003 ; ahn8_fs_write_large.c:2799      LDI16 RP0,0x0003
.org 0x6F66
    STXI16 [RP3+20],RP0 ; ahn8_fs_write_large.c:2800      STXI16 [RP3+20],RP0
.org 0x6F69
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2802      LDI16 RP0,0x0000
.org 0x6F6D
    STXI16 [RP3+22],RP0 ; ahn8_fs_write_large.c:2803      STXI16 [RP3+22],RP0
.org 0x6F70
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:2811      LDXI16 RP0,[RP3+2]
.org 0x6F73
    LDI16 RP1,0x4000 ; ahn8_fs_write_large.c:2812      LDI16 RP1,0x4000
.org 0x6F77
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2813      CMP16 RP0,RP1
.org 0x6F79
    BLS +7 ; ahn8_fs_write_large.c:2814      BLS L_401
.org 0x6F7B
    LDI16 RP0,0x0104 ; ahn8_fs_write_large.c:2816      LDI16 RP0,0x0104
.org 0x6F7F
    JMP 0x7606 ; ahn8_fs_write_large.c:2817      JMP L_384
.org 0x6F82
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:2820      LDXI16 RP0,[RP3+0]
.org 0x6F85
    PUSH16 RP0 ; ahn8_fs_write_large.c:2821      PUSH16 RP0
.org 0x6F87
    LDI16 RP0,0x89B5 ; ahn8_fs_write_large.c:2822      LDI16 RP0,g_newname_1035
.org 0x6F8B
    PUSH16 RP0 ; ahn8_fs_write_large.c:2823      PUSH16 RP0
.org 0x6F8D
    CALL 0x6485 ; ahn8_fs_write_large.c:2824      CALL fn_name83_66
.org 0x6F90
    ADJSP +4 ; ahn8_fs_write_large.c:2825      ADJSP +4
.org 0x6F92
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2826      STXI16 [RP3+6],RP0
.org 0x6F95
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2827      LDXI16 RP0,[RP3+6]
.org 0x6F98
    OR R0,R1 ; ahn8_fs_write_large.c:2828      OR R0,R1
.org 0x6F9A
    BEQ +6 ; ahn8_fs_write_large.c:2829      BEQ L_403
.org 0x6F9C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2831      LDXI16 RP0,[RP3+6]
.org 0x6F9F
    JMP 0x7606 ; ahn8_fs_write_large.c:2832      JMP L_384
.org 0x6FA2
    CALL 0x5FDA ; ahn8_fs_write_large.c:2835      CALL fn_profile_65
.org 0x6FA5
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2836      STXI16 [RP3+6],RP0
.org 0x6FA8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2837      LDXI16 RP0,[RP3+6]
.org 0x6FAB
    OR R0,R1 ; ahn8_fs_write_large.c:2838      OR R0,R1
.org 0x6FAD
    BEQ +6 ; ahn8_fs_write_large.c:2839      BEQ L_405
.org 0x6FAF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2841      LDXI16 RP0,[RP3+6]
.org 0x6FB2
    JMP 0x7606 ; ahn8_fs_write_large.c:2842      JMP L_384
.org 0x6FB5
    LDI16 RP0,0x89B5 ; ahn8_fs_write_large.c:2844      LDI16 RP0,g_newname_1035
.org 0x6FB9
    PUSH16 RP0 ; ahn8_fs_write_large.c:2845      PUSH16 RP0
.org 0x6FBB
    CALL 0x6770 ; ahn8_fs_write_large.c:2846      CALL fn_find_67
.org 0x6FBE
    ADJSP +2 ; ahn8_fs_write_large.c:2847      ADJSP +2
.org 0x6FC0
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2848      STXI16 [RP3+6],RP0
.org 0x6FC3
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2849      LDXI16 RP0,[RP3+6]
.org 0x6FC6
    OR R0,R1 ; ahn8_fs_write_large.c:2850      OR R0,R1
.org 0x6FC8
    BEQ +6 ; ahn8_fs_write_large.c:2851      BEQ L_407
.org 0x6FCA
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2853      LDXI16 RP0,[RP3+6]
.org 0x6FCD
    JMP 0x7606 ; ahn8_fs_write_large.c:2854      JMP L_384
.org 0x6FD0
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2857      LDI16 RP0,0x0000
.org 0x6FD4
    ST16 [0x8A50],RP0 ; ahn8_fs_write_large.c:2858      ST16 [g_oldcount_1190+0],RP0
.org 0x6FD8
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2860      LD16 RP0,[g_slot_1048]
.org 0x6FDC
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2861      LDI16 RP1,0x0200
.org 0x6FE0
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2862      CMP16 RP0,RP1
.org 0x6FE2
    BEQ +86 ; ahn8_fs_write_large.c:2863      BEQ L_409
.org 0x6FE4
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write_large.c:2866      LDXI16 RP0,[RP3+4]
.org 0x6FE7
    OR R0,R1 ; ahn8_fs_write_large.c:2867      OR R0,R1
.org 0x6FE9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2868      LDI16 RP0,0
.org 0x6FED
    BNE +2 ; ahn8_fs_write_large.c:2869      BNE +2
.org 0x6FEF
    INC16 RP0 ; ahn8_fs_write_large.c:2870      INC16 RP0
.org 0x6FF1
    OR R0,R1 ; ahn8_fs_write_large.c:2871      OR R0,R1
.org 0x6FF3
    BEQ +7 ; ahn8_fs_write_large.c:2872      BEQ L_412
.org 0x6FF5
    LDI16 RP0,0x0108 ; ahn8_fs_write_large.c:2874      LDI16 RP0,0x0108
.org 0x6FF9
    JMP 0x7606 ; ahn8_fs_write_large.c:2875      JMP L_384
.org 0x6FFC
    CALL 0x6A6C ; ahn8_fs_write_large.c:2878      CALL fn_writable_entry_68
.org 0x6FFF
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2879      STXI16 [RP3+6],RP0
.org 0x7002
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2880      LDXI16 RP0,[RP3+6]
.org 0x7005
    OR R0,R1 ; ahn8_fs_write_large.c:2881      OR R0,R1
.org 0x7007
    BEQ +6 ; ahn8_fs_write_large.c:2882      BEQ L_414
.org 0x7009
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2884      LDXI16 RP0,[RP3+6]
.org 0x700C
    JMP 0x7606 ; ahn8_fs_write_large.c:2885      JMP L_384
.org 0x700F
    CALL 0x6C67 ; ahn8_fs_write_large.c:2887      CALL fn_old_file_70
.org 0x7012
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2888      STXI16 [RP3+6],RP0
.org 0x7015
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2889      LDXI16 RP0,[RP3+6]
.org 0x7018
    OR R0,R1 ; ahn8_fs_write_large.c:2890      OR R0,R1
.org 0x701A
    BEQ +6 ; ahn8_fs_write_large.c:2891      BEQ L_416
.org 0x701C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2893      LDXI16 RP0,[RP3+6]
.org 0x701F
    JMP 0x7606 ; ahn8_fs_write_large.c:2894      JMP L_384
.org 0x7022
    LD16 RP0,[0x89C2] ; ahn8_fs_write_large.c:2897      LD16 RP0,[g_slot_1048]
.org 0x7026
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2898      STXI16 [RP3+8],RP0
.org 0x7029
    LD16 RP0,[0x89C8] ; ahn8_fs_write_large.c:2899      LD16 RP0,[g_dir_cluster_1054]
.org 0x702D
    STXI16 [RP3+24],RP0 ; ahn8_fs_write_large.c:2900      STXI16 [RP3+24],RP0
.org 0x7030
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2901      LDI16 RP0,0x0000
.org 0x7034
    STXI16 [RP3+18],RP0 ; ahn8_fs_write_large.c:2902      STXI16 [RP3+18],RP0
.org 0x7037
    JMP 0x7138 ; ahn8_fs_write_large.c:2904      JMP L_410
.org 0x703A
    LD16 RP0,[0x89C4] ; ahn8_fs_write_large.c:2907      LD16 RP0,[g_free_slot_1050]
.org 0x703E
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2908      STXI16 [RP3+8],RP0
.org 0x7041
    LD16 RP0,[0x89CA] ; ahn8_fs_write_large.c:2909      LD16 RP0,[g_free_cluster_1056]
.org 0x7045
    STXI16 [RP3+24],RP0 ; ahn8_fs_write_large.c:2910      STXI16 [RP3+24],RP0
.org 0x7048
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:2912      LDXI16 RP0,[RP3+8]
.org 0x704B
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:2913      LDI16 RP1,0x0200
.org 0x704F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2914      CMP16 RP0,RP1
.org 0x7051
    BEQ +3 ; ahn8_fs_write_large.c:2915      BEQ +3
.org 0x7053
    JMP 0x70F7 ; ahn8_fs_write_large.c:2916      JMP L_419
.org 0x7056
    LD16 RP0,[0x89CE] ; ahn8_fs_write_large.c:2918      LD16 RP0,[g_dir_count_1060]
.org 0x705A
    LDI16 RP1,0x0008 ; ahn8_fs_write_large.c:2919      LDI16 RP1,0x0008
.org 0x705E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2920      CMP16 RP0,RP1
.org 0x7060
    BLO +7 ; ahn8_fs_write_large.c:2921      BLO L_422
.org 0x7062
    LDI16 RP0,0x0109 ; ahn8_fs_write_large.c:2923      LDI16 RP0,0x0109
.org 0x7066
    JMP 0x7606 ; ahn8_fs_write_large.c:2924      JMP L_384
.org 0x7069
    LD16 RP0,[0x89CC] ; ahn8_fs_write_large.c:2927      LD16 RP0,[g_tail_1058]
.org 0x706D
    OR R0,R1 ; ahn8_fs_write_large.c:2928      OR R0,R1
.org 0x706F
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2929      LDI16 RP0,0
.org 0x7073
    BNE +2 ; ahn8_fs_write_large.c:2930      BNE +2
.org 0x7075
    INC16 RP0 ; ahn8_fs_write_large.c:2931      INC16 RP0
.org 0x7077
    OR R0,R1 ; ahn8_fs_write_large.c:2932      OR R0,R1
.org 0x7079
    BEQ +7 ; ahn8_fs_write_large.c:2933      BEQ L_424
.org 0x707B
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2935      LDI16 RP0,0x010A
.org 0x707F
    JMP 0x7606 ; ahn8_fs_write_large.c:2936      JMP L_384
.org 0x7082
    LD16 RP0,[0x89CC] ; ahn8_fs_write_large.c:2939      LD16 RP0,[g_tail_1058]
.org 0x7086
    PUSH16 RP0 ; ahn8_fs_write_large.c:2940      PUSH16 RP0
.org 0x7088
    LDI16 RP0,0x000C ; ahn8_fs_write_large.c:2941      LDI16 RP0,12
.org 0x708C
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2942      ADD16 RP0,RP3
.org 0x708E
    PUSH16 RP0 ; ahn8_fs_write_large.c:2943      PUSH16 RP0
.org 0x7090
    CALL 0x5AB4 ; ahn8_fs_write_large.c:2944      CALL fn_fat_get_62
.org 0x7093
    ADJSP +4 ; ahn8_fs_write_large.c:2945      ADJSP +4
.org 0x7095
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2946      STXI16 [RP3+6],RP0
.org 0x7098
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2947      LDXI16 RP0,[RP3+6]
.org 0x709B
    OR R0,R1 ; ahn8_fs_write_large.c:2948      OR R0,R1
.org 0x709D
    BEQ +6 ; ahn8_fs_write_large.c:2949      BEQ L_426
.org 0x709F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2951      LDXI16 RP0,[RP3+6]
.org 0x70A2
    JMP 0x7606 ; ahn8_fs_write_large.c:2952      JMP L_384
.org 0x70A5
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:2954      LDXI16 RP0,[RP3+12]
.org 0x70A8
    LDI16 RP1,0xFFFF ; ahn8_fs_write_large.c:2955      LDI16 RP1,0xFFFF
.org 0x70AC
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:2956      CMP16 RP0,RP1
.org 0x70AE
    BEQ +7 ; ahn8_fs_write_large.c:2957      BEQ L_428
.org 0x70B0
    LDI16 RP0,0x010A ; ahn8_fs_write_large.c:2959      LDI16 RP0,0x010A
.org 0x70B4
    JMP 0x7606 ; ahn8_fs_write_large.c:2960      JMP L_384
.org 0x70B7
    LDXI16 RP0,[RP3+20] ; ahn8_fs_write_large.c:2963      LDXI16 RP0,[RP3+20]
.org 0x70BA
    PUSH16 RP0 ; ahn8_fs_write_large.c:2964      PUSH16 RP0
.org 0x70BC
    LDI16 RP0,0x0016 ; ahn8_fs_write_large.c:2965      LDI16 RP0,22
.org 0x70C0
    ADD16 RP0,RP3 ; ahn8_fs_write_large.c:2966      ADD16 RP0,RP3
.org 0x70C2
    PUSH16 RP0 ; ahn8_fs_write_large.c:2967      PUSH16 RP0
.org 0x70C4
    CALL 0x6AE3 ; ahn8_fs_write_large.c:2968      CALL fn_alloc_69
.org 0x70C7
    ADJSP +4 ; ahn8_fs_write_large.c:2969      ADJSP +4
.org 0x70C9
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:2970      STXI16 [RP3+6],RP0
.org 0x70CC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2971      LDXI16 RP0,[RP3+6]
.org 0x70CF
    OR R0,R1 ; ahn8_fs_write_large.c:2972      OR R0,R1
.org 0x70D1
    BEQ +6 ; ahn8_fs_write_large.c:2973      BEQ L_430
.org 0x70D3
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:2975      LDXI16 RP0,[RP3+6]
.org 0x70D6
    JMP 0x7606 ; ahn8_fs_write_large.c:2976      JMP L_384
.org 0x70D9
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:2978      LDXI16 RP0,[RP3+22]
.org 0x70DC
    INC16 RP0 ; ahn8_fs_write_large.c:2979      INC16 RP0
.org 0x70DE
    STXI16 [RP3+20],RP0 ; ahn8_fs_write_large.c:2980      STXI16 [RP3+20],RP0
.org 0x70E1
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:2982      LDI16 RP0,0x0000
.org 0x70E5
    STXI16 [RP3+8],RP0 ; ahn8_fs_write_large.c:2983      STXI16 [RP3+8],RP0
.org 0x70E8
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:2984      LDXI16 RP0,[RP3+22]
.org 0x70EB
    STXI16 [RP3+24],RP0 ; ahn8_fs_write_large.c:2985      STXI16 [RP3+24],RP0
.org 0x70EE
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:2986      LDI16 RP0,0x0001
.org 0x70F2
    STXI16 [RP3+18],RP0 ; ahn8_fs_write_large.c:2987      STXI16 [RP3+18],RP0
.org 0x70F5
    JR +65 ; ahn8_fs_write_large.c:2989      JR L_420
.org 0x70F7
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:2992      LDI16 RP0,0x0460
.org 0x70FB
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write_large.c:2993      LDXI16 RP1,[RP3+24]
.org 0x70FE
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:2994      ADD16 RP0,RP1
.org 0x7100
    PUSH16 RP0 ; ahn8_fs_write_large.c:2995      PUSH16 RP0
.org 0x7102
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:2996      LDI16 RP0,g_directory_512
.org 0x7106
    PUSH16 RP0 ; ahn8_fs_write_large.c:2997      PUSH16 RP0
.org 0x7108
    CALL 0x58FF ; ahn8_fs_write_large.c:2998      CALL fn_rd_56
.org 0x710B
    ADJSP +4 ; ahn8_fs_write_large.c:2999      ADJSP +4
.org 0x710D
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3000      STXI16 [RP3+6],RP0
.org 0x7110
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3001      LDXI16 RP0,[RP3+6]
.org 0x7113
    OR R0,R1 ; ahn8_fs_write_large.c:3002      OR R0,R1
.org 0x7115
    BEQ +6 ; ahn8_fs_write_large.c:3003      BEQ L_433
.org 0x7117
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3005      LDXI16 RP0,[RP3+6]
.org 0x711A
    JMP 0x7606 ; ahn8_fs_write_large.c:3006      JMP L_384
.org 0x711D
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3008      LDI16 RP0,g_directory_512
.org 0x7121
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write_large.c:3009      LDXI16 RP1,[RP3+8]
.org 0x7124
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3010      ADD16 RP0,RP1
.org 0x7126
    LDX R0,[RP0] ; ahn8_fs_write_large.c:3011      LDX R0,[RP0]
.org 0x7128
    LDI R1,0x00 ; ahn8_fs_write_large.c:3012      LDI R1,0
.org 0x712B
    OR R0,R1 ; ahn8_fs_write_large.c:3013      OR R0,R1
.org 0x712D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3014      LDI16 RP0,0
.org 0x7131
    BNE +2 ; ahn8_fs_write_large.c:3015      BNE +2
.org 0x7133
    INC16 RP0 ; ahn8_fs_write_large.c:3016      INC16 RP0
.org 0x7135
    STXI16 [RP3+18],RP0 ; ahn8_fs_write_large.c:3017      STXI16 [RP3+18],RP0
.org 0x7138
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3023      LDXI16 RP0,[RP3+2]
.org 0x713B
    LDI16 RP1,0x01FF ; ahn8_fs_write_large.c:3024      LDI16 RP1,0x01FF
.org 0x713F
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3025      ADD16 RP0,RP1
.org 0x7141
    MOV R0,R1 ; ahn8_fs_write_large.c:3026      MOV R0,R1
.org 0x7143
    LDI R1,0x00 ; ahn8_fs_write_large.c:3027      LDI R1,0
.org 0x7146
    SHR R1 ; ahn8_fs_write_large.c:3028      SHR R1
.org 0x7148
    RCR R0 ; ahn8_fs_write_large.c:3029      RCR R0
.org 0x714A
    STXI16 [RP3+14],RP0 ; ahn8_fs_write_large.c:3030      STXI16 [RP3+14],RP0
.org 0x714D
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3032      LDI16 RP0,0x0000
.org 0x7151
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3033      STXI16 [RP3+10],RP0
.org 0x7154
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3035      LDXI16 RP0,[RP3+10]
.org 0x7157
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3036      LDXI16 RP1,[RP3+14]
.org 0x715A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3037      CMP16 RP0,RP1
.org 0x715C
    BHS +71 ; ahn8_fs_write_large.c:3038      BHS L_438
.org 0x715E
    LDXI16 RP0,[RP3+20] ; ahn8_fs_write_large.c:3040      LDXI16 RP0,[RP3+20]
.org 0x7161
    PUSH16 RP0 ; ahn8_fs_write_large.c:3041      PUSH16 RP0
.org 0x7163
    LDI16 RP0,0x89D0 ; ahn8_fs_write_large.c:3042      LDI16 RP0,g_newchain_1062
.org 0x7167
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3043      LDXI16 RP1,[RP3+10]
.org 0x716A
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3044      ADD16 RP1,RP1
.org 0x716C
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3045      ADD16 RP0,RP1
.org 0x716E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3046      PUSH16 RP0
.org 0x7170
    CALL 0x6AE3 ; ahn8_fs_write_large.c:3047      CALL fn_alloc_69
.org 0x7173
    ADJSP +4 ; ahn8_fs_write_large.c:3048      ADJSP +4
.org 0x7175
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3049      STXI16 [RP3+6],RP0
.org 0x7178
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3050      LDXI16 RP0,[RP3+6]
.org 0x717B
    OR R0,R1 ; ahn8_fs_write_large.c:3051      OR R0,R1
.org 0x717D
    BEQ +6 ; ahn8_fs_write_large.c:3052      BEQ L_440
.org 0x717F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3054      LDXI16 RP0,[RP3+6]
.org 0x7182
    JMP 0x7606 ; ahn8_fs_write_large.c:3055      JMP L_384
.org 0x7185
    LDI16 RP0,0x89D0 ; ahn8_fs_write_large.c:3057      LDI16 RP0,g_newchain_1062
.org 0x7189
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3058      LDXI16 RP1,[RP3+10]
.org 0x718C
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3059      ADD16 RP1,RP1
.org 0x718E
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3060      ADD16 RP0,RP1
.org 0x7190
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3061      LDX16 RP0,[RP0]
.org 0x7192
    INC16 RP0 ; ahn8_fs_write_large.c:3062      INC16 RP0
.org 0x7194
    STXI16 [RP3+20],RP0 ; ahn8_fs_write_large.c:3063      STXI16 [RP3+20],RP0
.org 0x7197
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3066      LDXI16 RP0,[RP3+10]
.org 0x719A
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3067      MOV16 RP2,RP0
.org 0x719C
    INC16 RP0 ; ahn8_fs_write_large.c:3068      INC16 RP0
.org 0x719E
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3069      STXI16 [RP3+10],RP0
.org 0x71A1
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3070      MOV16 RP0,RP2
.org 0x71A3
    JR -81 ; ahn8_fs_write_large.c:3071      JR L_436
.org 0x71A5
    CALL 0x5DF7 ; ahn8_fs_write_large.c:3075      CALL fn_unknown_counts_64
.org 0x71A8
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3076      STXI16 [RP3+6],RP0
.org 0x71AB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3077      LDXI16 RP0,[RP3+6]
.org 0x71AE
    OR R0,R1 ; ahn8_fs_write_large.c:3078      OR R0,R1
.org 0x71B0
    BEQ +6 ; ahn8_fs_write_large.c:3079      BEQ L_442
.org 0x71B2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3081      LDXI16 RP0,[RP3+6]
.org 0x71B5
    JMP 0x7606 ; ahn8_fs_write_large.c:3082      JMP L_384
.org 0x71B8
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3085      LDI16 RP0,0x0000
.org 0x71BC
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3086      STXI16 [RP3+10],RP0
.org 0x71BF
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3088      LDXI16 RP0,[RP3+10]
.org 0x71C2
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3089      LDXI16 RP1,[RP3+14]
.org 0x71C5
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3090      CMP16 RP0,RP1
.org 0x71C7
    BLO +3 ; ahn8_fs_write_large.c:3091      BLO +3
.org 0x71C9
    JMP 0x7300 ; ahn8_fs_write_large.c:3092      JMP L_447
.org 0x71CC
    CALL 0x0FB2 ; ahn8_fs_write_large.c:3094      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x71CF
    STXI16 [RP3+26],RP0 ; ahn8_fs_write_large.c:3095      STXI16 [RP3+26],RP0
.org 0x71D2
    LDI16 RP0,0x0008 ; ahn8_fs_write_large.c:3096      LDI16 RP0,0x0008
.org 0x71D6
    PUSH16 RP0 ; ahn8_fs_write_large.c:3097      PUSH16 RP0
.org 0x71D8
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3098      LDXI16 RP0,[RP3+10]
.org 0x71DB
    SHR R1 ; ahn8_fs_write_large.c:3099      SHR R1
.org 0x71DD
    RCR R0 ; ahn8_fs_write_large.c:3100      RCR R0
.org 0x71DF
    SHR R1 ; ahn8_fs_write_large.c:3101      SHR R1
.org 0x71E1
    RCR R0 ; ahn8_fs_write_large.c:3102      RCR R0
.org 0x71E3
    SHR R1 ; ahn8_fs_write_large.c:3103      SHR R1
.org 0x71E5
    RCR R0 ; ahn8_fs_write_large.c:3104      RCR R0
.org 0x71E7
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3105      MOV16 RP1,RP0
.org 0x71E9
    POP16 RP0 ; ahn8_fs_write_large.c:3106      POP16 RP0
.org 0x71EB
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3107      ADD16 RP0,RP1
.org 0x71ED
    STXI16 [RP3+28],RP0 ; ahn8_fs_write_large.c:3108      STXI16 [RP3+28],RP0
.org 0x71F0
    LDXI16 RP0,[RP3+28] ; ahn8_fs_write_large.c:3110      LDXI16 RP0,[RP3+28]
.org 0x71F3
    PUSH16 RP0 ; ahn8_fs_write_large.c:3111      PUSH16 RP0
.org 0x71F5
    CALL 0x0F8E ; ahn8_fs_write_large.c:3112      CALL c_61686E385F62616E6B5F73656C656374
.org 0x71F8
    ADJSP +2 ; ahn8_fs_write_large.c:3113      ADJSP +2
.org 0x71FA
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3114      STXI16 [RP3+6],RP0
.org 0x71FD
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3115      LDXI16 RP0,[RP3+6]
.org 0x7200
    OR R0,R1 ; ahn8_fs_write_large.c:3116      OR R0,R1
.org 0x7202
    BEQ +6 ; ahn8_fs_write_large.c:3117      BEQ L_449
.org 0x7204
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3119      LDXI16 RP0,[RP3+6]
.org 0x7207
    JMP 0x7606 ; ahn8_fs_write_large.c:3120      JMP L_384
.org 0x720A
    LDI16 RP0,0xE000 ; ahn8_fs_write_large.c:3123      LDI16 RP0,0xE000
.org 0x720E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3124      PUSH16 RP0
.org 0x7210
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3125      LDXI16 RP0,[RP3+10]
.org 0x7213
    ANDI R0,0x07 ; ahn8_fs_write_large.c:3126      ANDI R0,7
.org 0x7216
    LDI R1,0x00 ; ahn8_fs_write_large.c:3127      LDI R1,0
.org 0x7219
    MOV R1,R0 ; ahn8_fs_write_large.c:3128      MOV R1,R0
.org 0x721B
    LDI R0,0x00 ; ahn8_fs_write_large.c:3129      LDI R0,0
.org 0x721E
    SHL R0 ; ahn8_fs_write_large.c:3130      SHL R0
.org 0x7220
    RCL R1 ; ahn8_fs_write_large.c:3131      RCL R1
.org 0x7222
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3132      MOV16 RP1,RP0
.org 0x7224
    POP16 RP0 ; ahn8_fs_write_large.c:3133      POP16 RP0
.org 0x7226
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3134      ADD16 RP0,RP1
.org 0x7228
    STXI16 [RP3+32],RP0 ; ahn8_fs_write_large.c:3135      STXI16 [RP3+32],RP0
.org 0x722B
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3137      LDXI16 RP0,[RP3+2]
.org 0x722E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3138      PUSH16 RP0
.org 0x7230
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3139      LDXI16 RP0,[RP3+10]
.org 0x7233
    MOV R1,R0 ; ahn8_fs_write_large.c:3140      MOV R1,R0
.org 0x7235
    LDI R0,0x00 ; ahn8_fs_write_large.c:3141      LDI R0,0
.org 0x7238
    SHL R0 ; ahn8_fs_write_large.c:3142      SHL R0
.org 0x723A
    RCL R1 ; ahn8_fs_write_large.c:3143      RCL R1
.org 0x723C
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3144      MOV16 RP1,RP0
.org 0x723E
    POP16 RP0 ; ahn8_fs_write_large.c:3145      POP16 RP0
.org 0x7240
    SUB16 RP0,RP1 ; ahn8_fs_write_large.c:3146      SUB16 RP0,RP1
.org 0x7242
    STXI16 [RP3+30],RP0 ; ahn8_fs_write_large.c:3147      STXI16 [RP3+30],RP0
.org 0x7245
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write_large.c:3148      LDXI16 RP0,[RP3+30]
.org 0x7248
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:3149      LDI16 RP1,0x0200
.org 0x724C
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3150      CMP16 RP0,RP1
.org 0x724E
    BLS +7 ; ahn8_fs_write_large.c:3151      BLS L_451
.org 0x7250
    LDI16 RP0,0x0200 ; ahn8_fs_write_large.c:3153      LDI16 RP0,0x0200
.org 0x7254
    STXI16 [RP3+30],RP0 ; ahn8_fs_write_large.c:3154      STXI16 [RP3+30],RP0
.org 0x7257
    LDXI16 RP0,[RP3+32] ; ahn8_fs_write_large.c:3157      LDXI16 RP0,[RP3+32]
.org 0x725A
    PUSH16 RP0 ; ahn8_fs_write_large.c:3158      PUSH16 RP0
.org 0x725C
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:3159      LDI16 RP0,g_blockbuf_0
.org 0x7260
    PUSH16 RP0 ; ahn8_fs_write_large.c:3160      PUSH16 RP0
.org 0x7262
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write_large.c:3161      LDXI16 RP0,[RP3+30]
.org 0x7265
    PUSH16 RP0 ; ahn8_fs_write_large.c:3162      PUSH16 RP0
.org 0x7267
    CALL 0x3D07 ; ahn8_fs_write_large.c:3163      CALL c_61686E385F66735F636F7079
.org 0x726A
    ADJSP +6 ; ahn8_fs_write_large.c:3164      ADJSP +6
.org 0x726C
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write_large.c:3165      LDXI16 RP0,[RP3+30]
.org 0x726F
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:3166      STXI16 [RP3+12],RP0
.org 0x7272
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:3168      LDXI16 RP0,[RP3+12]
.org 0x7275
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:3169      LDI16 RP1,0x0200
.org 0x7279
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3170      CMP16 RP0,RP1
.org 0x727B
    BHS +36 ; ahn8_fs_write_large.c:3171      BHS L_456
.org 0x727D
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:3173      LDI16 RP0,g_blockbuf_0
.org 0x7281
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write_large.c:3174      LDXI16 RP1,[RP3+12]
.org 0x7284
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3175      ADD16 RP0,RP1
.org 0x7286
    PUSH16 RP0 ; ahn8_fs_write_large.c:3176      PUSH16 RP0
.org 0x7288
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3177      LDI16 RP0,0x0000
.org 0x728C
    LDI R1,0x00 ; ahn8_fs_write_large.c:3178      LDI R1,0
.org 0x728F
    POP16 RP1 ; ahn8_fs_write_large.c:3179      POP16 RP1
.org 0x7291
    STX [RP1],R0 ; ahn8_fs_write_large.c:3180      STX [RP1],R0
.org 0x7293
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:3182      LDXI16 RP0,[RP3+12]
.org 0x7296
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3183      MOV16 RP2,RP0
.org 0x7298
    INC16 RP0 ; ahn8_fs_write_large.c:3184      INC16 RP0
.org 0x729A
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:3185      STXI16 [RP3+12],RP0
.org 0x729D
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3186      MOV16 RP0,RP2
.org 0x729F
    JR -47 ; ahn8_fs_write_large.c:3187      JR L_454
.org 0x72A1
    LDXI16 RP0,[RP3+26] ; ahn8_fs_write_large.c:3191      LDXI16 RP0,[RP3+26]
.org 0x72A4
    PUSH16 RP0 ; ahn8_fs_write_large.c:3192      PUSH16 RP0
.org 0x72A6
    CALL 0x0F8E ; ahn8_fs_write_large.c:3193      CALL c_61686E385F62616E6B5F73656C656374
.org 0x72A9
    ADJSP +2 ; ahn8_fs_write_large.c:3194      ADJSP +2
.org 0x72AB
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3195      STXI16 [RP3+6],RP0
.org 0x72AE
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3196      LDXI16 RP0,[RP3+6]
.org 0x72B1
    OR R0,R1 ; ahn8_fs_write_large.c:3197      OR R0,R1
.org 0x72B3
    BEQ +6 ; ahn8_fs_write_large.c:3198      BEQ L_457
.org 0x72B5
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3200      LDXI16 RP0,[RP3+6]
.org 0x72B8
    JMP 0x7606 ; ahn8_fs_write_large.c:3201      JMP L_384
.org 0x72BB
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3204      LDI16 RP0,0x0460
.org 0x72BF
    PUSH16 RP0 ; ahn8_fs_write_large.c:3205      PUSH16 RP0
.org 0x72C1
    LDI16 RP0,0x89D0 ; ahn8_fs_write_large.c:3206      LDI16 RP0,g_newchain_1062
.org 0x72C5
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3207      LDXI16 RP1,[RP3+10]
.org 0x72C8
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3208      ADD16 RP1,RP1
.org 0x72CA
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3209      ADD16 RP0,RP1
.org 0x72CC
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3210      LDX16 RP0,[RP0]
.org 0x72CE
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3211      MOV16 RP1,RP0
.org 0x72D0
    POP16 RP0 ; ahn8_fs_write_large.c:3212      POP16 RP0
.org 0x72D2
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3213      ADD16 RP0,RP1
.org 0x72D4
    PUSH16 RP0 ; ahn8_fs_write_large.c:3214      PUSH16 RP0
.org 0x72D6
    LDI16 RP0,0x85AA ; ahn8_fs_write_large.c:3215      LDI16 RP0,g_blockbuf_0
.org 0x72DA
    PUSH16 RP0 ; ahn8_fs_write_large.c:3216      PUSH16 RP0
.org 0x72DC
    CALL 0x593E ; ahn8_fs_write_large.c:3217      CALL fn_wr_57
.org 0x72DF
    ADJSP +4 ; ahn8_fs_write_large.c:3218      ADJSP +4
.org 0x72E1
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3219      STXI16 [RP3+6],RP0
.org 0x72E4
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3220      LDXI16 RP0,[RP3+6]
.org 0x72E7
    OR R0,R1 ; ahn8_fs_write_large.c:3221      OR R0,R1
.org 0x72E9
    BEQ +6 ; ahn8_fs_write_large.c:3222      BEQ L_459
.org 0x72EB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3224      LDXI16 RP0,[RP3+6]
.org 0x72EE
    JMP 0x7606 ; ahn8_fs_write_large.c:3225      JMP L_384
.org 0x72F1
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3230      LDXI16 RP0,[RP3+10]
.org 0x72F4
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3231      MOV16 RP2,RP0
.org 0x72F6
    INC16 RP0 ; ahn8_fs_write_large.c:3232      INC16 RP0
.org 0x72F8
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3233      STXI16 [RP3+10],RP0
.org 0x72FB
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3234      MOV16 RP0,RP2
.org 0x72FD
    JMP 0x71BF ; ahn8_fs_write_large.c:3235      JMP L_445
.org 0x7300
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3239      LDI16 RP0,0x0000
.org 0x7304
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3240      STXI16 [RP3+10],RP0
.org 0x7307
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3242      LDXI16 RP0,[RP3+10]
.org 0x730A
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3243      LDXI16 RP1,[RP3+14]
.org 0x730D
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3244      CMP16 RP0,RP1
.org 0x730F
    BHS +97 ; ahn8_fs_write_large.c:3245      BHS L_464
.org 0x7311
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3248      LDXI16 RP0,[RP3+10]
.org 0x7314
    INC16 RP0 ; ahn8_fs_write_large.c:3249      INC16 RP0
.org 0x7316
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write_large.c:3250      LDXI16 RP1,[RP3+14]
.org 0x7319
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3251      CMP16 RP0,RP1
.org 0x731B
    BNE +6 ; ahn8_fs_write_large.c:3252      BNE L_466
.org 0x731D
    LDI16 RP0,0xFFFF ; ahn8_fs_write_large.c:3254      LDI16 RP0,0xFFFF
.org 0x7321
    JR +21 ; ahn8_fs_write_large.c:3255      JR L_467
.org 0x7323
    LDI16 RP0,0x89D0 ; ahn8_fs_write_large.c:3257      LDI16 RP0,g_newchain_1062
.org 0x7327
    PUSH16 RP0 ; ahn8_fs_write_large.c:3258      PUSH16 RP0
.org 0x7329
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3259      LDXI16 RP0,[RP3+10]
.org 0x732C
    INC16 RP0 ; ahn8_fs_write_large.c:3260      INC16 RP0
.org 0x732E
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3261      MOV16 RP1,RP0
.org 0x7330
    POP16 RP0 ; ahn8_fs_write_large.c:3262      POP16 RP0
.org 0x7332
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3263      ADD16 RP1,RP1
.org 0x7334
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3264      ADD16 RP0,RP1
.org 0x7336
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3265      LDX16 RP0,[RP0]
.org 0x7338
    STXI16 [RP3+12],RP0 ; ahn8_fs_write_large.c:3267      STXI16 [RP3+12],RP0
.org 0x733B
    LDI16 RP0,0x89D0 ; ahn8_fs_write_large.c:3268      LDI16 RP0,g_newchain_1062
.org 0x733F
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3269      LDXI16 RP1,[RP3+10]
.org 0x7342
    ADD16 RP1,RP1 ; ahn8_fs_write_large.c:3270      ADD16 RP1,RP1
.org 0x7344
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3271      ADD16 RP0,RP1
.org 0x7346
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3272      LDX16 RP0,[RP0]
.org 0x7348
    PUSH16 RP0 ; ahn8_fs_write_large.c:3273      PUSH16 RP0
.org 0x734A
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write_large.c:3274      LDXI16 RP0,[RP3+12]
.org 0x734D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3275      PUSH16 RP0
.org 0x734F
    CALL 0x5CC4 ; ahn8_fs_write_large.c:3276      CALL fn_fat_set_63
.org 0x7352
    ADJSP +4 ; ahn8_fs_write_large.c:3277      ADJSP +4
.org 0x7354
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3278      STXI16 [RP3+6],RP0
.org 0x7357
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3279      LDXI16 RP0,[RP3+6]
.org 0x735A
    OR R0,R1 ; ahn8_fs_write_large.c:3280      OR R0,R1
.org 0x735C
    BEQ +6 ; ahn8_fs_write_large.c:3281      BEQ L_468
.org 0x735E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3283      LDXI16 RP0,[RP3+6]
.org 0x7361
    JMP 0x7606 ; ahn8_fs_write_large.c:3284      JMP L_384
.org 0x7364
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3289      LDXI16 RP0,[RP3+10]
.org 0x7367
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3290      MOV16 RP2,RP0
.org 0x7369
    INC16 RP0 ; ahn8_fs_write_large.c:3291      INC16 RP0
.org 0x736B
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3292      STXI16 [RP3+10],RP0
.org 0x736E
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3293      MOV16 RP0,RP2
.org 0x7370
    JR -107 ; ahn8_fs_write_large.c:3294      JR L_462
.org 0x7372
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write_large.c:3298      LDXI16 RP0,[RP3+14]
.org 0x7375
    OR R0,R1 ; ahn8_fs_write_large.c:3299      OR R0,R1
.org 0x7377
    BEQ +9 ; ahn8_fs_write_large.c:3300      BEQ L_470
.org 0x7379
    LDI16 RP0,0x89D0 ; ahn8_fs_write_large.c:3302      LDI16 RP0,g_newchain_1062
.org 0x737D
    LDX16 RP0,[RP0] ; ahn8_fs_write_large.c:3303      LDX16 RP0,[RP0]
.org 0x737F
    STXI16 [RP3+16],RP0 ; ahn8_fs_write_large.c:3304      STXI16 [RP3+16],RP0
.org 0x7382
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:3307      LDXI16 RP0,[RP3+22]
.org 0x7385
    OR R0,R1 ; ahn8_fs_write_large.c:3308      OR R0,R1
.org 0x7387
    BNE +3 ; ahn8_fs_write_large.c:3309      BNE +3
.org 0x7389
    JMP 0x742A ; ahn8_fs_write_large.c:3310      JMP L_472
.org 0x738C
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3312      LDI16 RP0,0x0000
.org 0x7390
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3313      STXI16 [RP3+10],RP0
.org 0x7393
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3315      LDXI16 RP0,[RP3+10]
.org 0x7396
    LDI16 RP1,0x0200 ; ahn8_fs_write_large.c:3316      LDI16 RP1,0x0200
.org 0x739A
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3317      CMP16 RP0,RP1
.org 0x739C
    BHS +36 ; ahn8_fs_write_large.c:3318      BHS L_478
.org 0x739E
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3320      LDI16 RP0,g_directory_512
.org 0x73A2
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3321      LDXI16 RP1,[RP3+10]
.org 0x73A5
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3322      ADD16 RP0,RP1
.org 0x73A7
    PUSH16 RP0 ; ahn8_fs_write_large.c:3323      PUSH16 RP0
.org 0x73A9
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3324      LDI16 RP0,0x0000
.org 0x73AD
    LDI R1,0x00 ; ahn8_fs_write_large.c:3325      LDI R1,0
.org 0x73B0
    POP16 RP1 ; ahn8_fs_write_large.c:3326      POP16 RP1
.org 0x73B2
    STX [RP1],R0 ; ahn8_fs_write_large.c:3327      STX [RP1],R0
.org 0x73B4
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3329      LDXI16 RP0,[RP3+10]
.org 0x73B7
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3330      MOV16 RP2,RP0
.org 0x73B9
    INC16 RP0 ; ahn8_fs_write_large.c:3331      INC16 RP0
.org 0x73BB
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3332      STXI16 [RP3+10],RP0
.org 0x73BE
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3333      MOV16 RP0,RP2
.org 0x73C0
    JR -47 ; ahn8_fs_write_large.c:3334      JR L_476
.org 0x73C2
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3338      LDI16 RP0,0x0460
.org 0x73C6
    LDXI16 RP1,[RP3+22] ; ahn8_fs_write_large.c:3339      LDXI16 RP1,[RP3+22]
.org 0x73C9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3340      ADD16 RP0,RP1
.org 0x73CB
    PUSH16 RP0 ; ahn8_fs_write_large.c:3341      PUSH16 RP0
.org 0x73CD
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3342      LDI16 RP0,g_directory_512
.org 0x73D1
    PUSH16 RP0 ; ahn8_fs_write_large.c:3343      PUSH16 RP0
.org 0x73D3
    CALL 0x593E ; ahn8_fs_write_large.c:3344      CALL fn_wr_57
.org 0x73D6
    ADJSP +4 ; ahn8_fs_write_large.c:3345      ADJSP +4
.org 0x73D8
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3346      STXI16 [RP3+6],RP0
.org 0x73DB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3347      LDXI16 RP0,[RP3+6]
.org 0x73DE
    OR R0,R1 ; ahn8_fs_write_large.c:3348      OR R0,R1
.org 0x73E0
    BEQ +6 ; ahn8_fs_write_large.c:3349      BEQ L_479
.org 0x73E2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3351      LDXI16 RP0,[RP3+6]
.org 0x73E5
    JMP 0x7606 ; ahn8_fs_write_large.c:3352      JMP L_384
.org 0x73E8
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:3355      LDXI16 RP0,[RP3+22]
.org 0x73EB
    PUSH16 RP0 ; ahn8_fs_write_large.c:3356      PUSH16 RP0
.org 0x73ED
    LDI16 RP0,0xFFFF ; ahn8_fs_write_large.c:3357      LDI16 RP0,0xFFFF
.org 0x73F1
    PUSH16 RP0 ; ahn8_fs_write_large.c:3358      PUSH16 RP0
.org 0x73F3
    CALL 0x5CC4 ; ahn8_fs_write_large.c:3359      CALL fn_fat_set_63
.org 0x73F6
    ADJSP +4 ; ahn8_fs_write_large.c:3360      ADJSP +4
.org 0x73F8
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3361      STXI16 [RP3+6],RP0
.org 0x73FB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3362      LDXI16 RP0,[RP3+6]
.org 0x73FE
    OR R0,R1 ; ahn8_fs_write_large.c:3363      OR R0,R1
.org 0x7400
    BEQ +6 ; ahn8_fs_write_large.c:3364      BEQ L_481
.org 0x7402
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3366      LDXI16 RP0,[RP3+6]
.org 0x7405
    JMP 0x7606 ; ahn8_fs_write_large.c:3367      JMP L_384
.org 0x7408
    LD16 RP0,[0x89CC] ; ahn8_fs_write_large.c:3370      LD16 RP0,[g_tail_1058]
.org 0x740C
    PUSH16 RP0 ; ahn8_fs_write_large.c:3371      PUSH16 RP0
.org 0x740E
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write_large.c:3372      LDXI16 RP0,[RP3+22]
.org 0x7411
    PUSH16 RP0 ; ahn8_fs_write_large.c:3373      PUSH16 RP0
.org 0x7413
    CALL 0x5CC4 ; ahn8_fs_write_large.c:3374      CALL fn_fat_set_63
.org 0x7416
    ADJSP +4 ; ahn8_fs_write_large.c:3375      ADJSP +4
.org 0x7418
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3376      STXI16 [RP3+6],RP0
.org 0x741B
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3377      LDXI16 RP0,[RP3+6]
.org 0x741E
    OR R0,R1 ; ahn8_fs_write_large.c:3378      OR R0,R1
.org 0x7420
    BEQ +6 ; ahn8_fs_write_large.c:3379      BEQ L_483
.org 0x7422
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3381      LDXI16 RP0,[RP3+6]
.org 0x7425
    JMP 0x7606 ; ahn8_fs_write_large.c:3382      JMP L_384
.org 0x7428
    JR +38 ; ahn8_fs_write_large.c:3385      JR L_473
.org 0x742A
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3388      LDI16 RP0,0x0460
.org 0x742E
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write_large.c:3389      LDXI16 RP1,[RP3+24]
.org 0x7431
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3390      ADD16 RP0,RP1
.org 0x7433
    PUSH16 RP0 ; ahn8_fs_write_large.c:3391      PUSH16 RP0
.org 0x7435
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3392      LDI16 RP0,g_directory_512
.org 0x7439
    PUSH16 RP0 ; ahn8_fs_write_large.c:3393      PUSH16 RP0
.org 0x743B
    CALL 0x58FF ; ahn8_fs_write_large.c:3394      CALL fn_rd_56
.org 0x743E
    ADJSP +4 ; ahn8_fs_write_large.c:3395      ADJSP +4
.org 0x7440
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3396      STXI16 [RP3+6],RP0
.org 0x7443
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3397      LDXI16 RP0,[RP3+6]
.org 0x7446
    OR R0,R1 ; ahn8_fs_write_large.c:3398      OR R0,R1
.org 0x7448
    BEQ +6 ; ahn8_fs_write_large.c:3399      BEQ L_486
.org 0x744A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3401      LDXI16 RP0,[RP3+6]
.org 0x744D
    JMP 0x7606 ; ahn8_fs_write_large.c:3402      JMP L_384
.org 0x7450
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3407      LDI16 RP0,0x0000
.org 0x7454
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3408      STXI16 [RP3+10],RP0
.org 0x7457
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3410      LDXI16 RP0,[RP3+10]
.org 0x745A
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:3411      LDI16 RP1,0x0020
.org 0x745E
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3412      CMP16 RP0,RP1
.org 0x7460
    BHS +47 ; ahn8_fs_write_large.c:3413      BHS L_491
.org 0x7462
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3415      LDI16 RP0,g_directory_512
.org 0x7466
    PUSH16 RP0 ; ahn8_fs_write_large.c:3416      PUSH16 RP0
.org 0x7468
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3417      LDXI16 RP0,[RP3+8]
.org 0x746B
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3418      LDXI16 RP1,[RP3+10]
.org 0x746E
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3419      ADD16 RP0,RP1
.org 0x7470
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3420      MOV16 RP1,RP0
.org 0x7472
    POP16 RP0 ; ahn8_fs_write_large.c:3421      POP16 RP0
.org 0x7474
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3422      ADD16 RP0,RP1
.org 0x7476
    PUSH16 RP0 ; ahn8_fs_write_large.c:3423      PUSH16 RP0
.org 0x7478
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3424      LDI16 RP0,0x0000
.org 0x747C
    LDI R1,0x00 ; ahn8_fs_write_large.c:3425      LDI R1,0
.org 0x747F
    POP16 RP1 ; ahn8_fs_write_large.c:3426      POP16 RP1
.org 0x7481
    STX [RP1],R0 ; ahn8_fs_write_large.c:3427      STX [RP1],R0
.org 0x7483
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3429      LDXI16 RP0,[RP3+10]
.org 0x7486
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3430      MOV16 RP2,RP0
.org 0x7488
    INC16 RP0 ; ahn8_fs_write_large.c:3431      INC16 RP0
.org 0x748A
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3432      STXI16 [RP3+10],RP0
.org 0x748D
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3433      MOV16 RP0,RP2
.org 0x748F
    JR -58 ; ahn8_fs_write_large.c:3434      JR L_489
.org 0x7491
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3438      LDI16 RP0,0x0000
.org 0x7495
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3439      STXI16 [RP3+10],RP0
.org 0x7498
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3441      LDXI16 RP0,[RP3+10]
.org 0x749B
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:3442      LDI16 RP1,0x000B
.org 0x749F
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3443      CMP16 RP0,RP1
.org 0x74A1
    BHS +57 ; ahn8_fs_write_large.c:3444      BHS L_495
.org 0x74A3
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3446      LDI16 RP0,g_directory_512
.org 0x74A7
    PUSH16 RP0 ; ahn8_fs_write_large.c:3447      PUSH16 RP0
.org 0x74A9
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3448      LDXI16 RP0,[RP3+8]
.org 0x74AC
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3449      LDXI16 RP1,[RP3+10]
.org 0x74AF
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3450      ADD16 RP0,RP1
.org 0x74B1
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3451      MOV16 RP1,RP0
.org 0x74B3
    POP16 RP0 ; ahn8_fs_write_large.c:3452      POP16 RP0
.org 0x74B5
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3453      ADD16 RP0,RP1
.org 0x74B7
    PUSH16 RP0 ; ahn8_fs_write_large.c:3454      PUSH16 RP0
.org 0x74B9
    LDI16 RP0,0x89B5 ; ahn8_fs_write_large.c:3455      LDI16 RP0,g_newname_1035
.org 0x74BD
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write_large.c:3456      LDXI16 RP1,[RP3+10]
.org 0x74C0
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3457      ADD16 RP0,RP1
.org 0x74C2
    LDX R0,[RP0] ; ahn8_fs_write_large.c:3458      LDX R0,[RP0]
.org 0x74C4
    LDI R1,0x00 ; ahn8_fs_write_large.c:3459      LDI R1,0
.org 0x74C7
    LDI R1,0x00 ; ahn8_fs_write_large.c:3460      LDI R1,0
.org 0x74CA
    POP16 RP1 ; ahn8_fs_write_large.c:3461      POP16 RP1
.org 0x74CC
    STX [RP1],R0 ; ahn8_fs_write_large.c:3462      STX [RP1],R0
.org 0x74CE
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write_large.c:3464      LDXI16 RP0,[RP3+10]
.org 0x74D1
    MOV16 RP2,RP0 ; ahn8_fs_write_large.c:3465      MOV16 RP2,RP0
.org 0x74D3
    INC16 RP0 ; ahn8_fs_write_large.c:3466      INC16 RP0
.org 0x74D5
    STXI16 [RP3+10],RP0 ; ahn8_fs_write_large.c:3467      STXI16 [RP3+10],RP0
.org 0x74D8
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3468      MOV16 RP0,RP2
.org 0x74DA
    JR -68 ; ahn8_fs_write_large.c:3469      JR L_493
.org 0x74DC
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3473      LDI16 RP0,g_directory_512
.org 0x74E0
    PUSH16 RP0 ; ahn8_fs_write_large.c:3474      PUSH16 RP0
.org 0x74E2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3475      LDXI16 RP0,[RP3+8]
.org 0x74E5
    LDI16 RP1,0x000B ; ahn8_fs_write_large.c:3476      LDI16 RP1,0x000B
.org 0x74E9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3477      ADD16 RP0,RP1
.org 0x74EB
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3478      MOV16 RP1,RP0
.org 0x74ED
    POP16 RP0 ; ahn8_fs_write_large.c:3479      POP16 RP0
.org 0x74EF
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3480      ADD16 RP0,RP1
.org 0x74F1
    PUSH16 RP0 ; ahn8_fs_write_large.c:3481      PUSH16 RP0
.org 0x74F3
    LDI16 RP0,0x0020 ; ahn8_fs_write_large.c:3482      LDI16 RP0,0x0020
.org 0x74F7
    LDI R1,0x00 ; ahn8_fs_write_large.c:3483      LDI R1,0
.org 0x74FA
    POP16 RP1 ; ahn8_fs_write_large.c:3484      POP16 RP1
.org 0x74FC
    STX [RP1],R0 ; ahn8_fs_write_large.c:3485      STX [RP1],R0
.org 0x74FE
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3487      LDI16 RP0,g_directory_512
.org 0x7502
    PUSH16 RP0 ; ahn8_fs_write_large.c:3488      PUSH16 RP0
.org 0x7504
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3489      LDXI16 RP0,[RP3+8]
.org 0x7507
    LDI16 RP1,0x0010 ; ahn8_fs_write_large.c:3490      LDI16 RP1,0x0010
.org 0x750B
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3491      ADD16 RP0,RP1
.org 0x750D
    PUSH16 RP0 ; ahn8_fs_write_large.c:3492      PUSH16 RP0
.org 0x750F
    LDI16 RP0,0x5D91 ; ahn8_fs_write_large.c:3493      LDI16 RP0,0x5D91
.org 0x7513
    PUSH16 RP0 ; ahn8_fs_write_large.c:3494      PUSH16 RP0
.org 0x7515
    CALL 0x59D8 ; ahn8_fs_write_large.c:3495      CALL fn_sw_59
.org 0x7518
    ADJSP +6 ; ahn8_fs_write_large.c:3496      ADJSP +6
.org 0x751A
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3497      LDI16 RP0,g_directory_512
.org 0x751E
    PUSH16 RP0 ; ahn8_fs_write_large.c:3498      PUSH16 RP0
.org 0x7520
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3499      LDXI16 RP0,[RP3+8]
.org 0x7523
    LDI16 RP1,0x0012 ; ahn8_fs_write_large.c:3500      LDI16 RP1,0x0012
.org 0x7527
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3501      ADD16 RP0,RP1
.org 0x7529
    PUSH16 RP0 ; ahn8_fs_write_large.c:3502      PUSH16 RP0
.org 0x752B
    LDI16 RP0,0x5D91 ; ahn8_fs_write_large.c:3503      LDI16 RP0,0x5D91
.org 0x752F
    PUSH16 RP0 ; ahn8_fs_write_large.c:3504      PUSH16 RP0
.org 0x7531
    CALL 0x59D8 ; ahn8_fs_write_large.c:3505      CALL fn_sw_59
.org 0x7534
    ADJSP +6 ; ahn8_fs_write_large.c:3506      ADJSP +6
.org 0x7536
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3507      LDI16 RP0,g_directory_512
.org 0x753A
    PUSH16 RP0 ; ahn8_fs_write_large.c:3508      PUSH16 RP0
.org 0x753C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3509      LDXI16 RP0,[RP3+8]
.org 0x753F
    LDI16 RP1,0x0018 ; ahn8_fs_write_large.c:3510      LDI16 RP1,0x0018
.org 0x7543
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3511      ADD16 RP0,RP1
.org 0x7545
    PUSH16 RP0 ; ahn8_fs_write_large.c:3512      PUSH16 RP0
.org 0x7547
    LDI16 RP0,0x5D91 ; ahn8_fs_write_large.c:3513      LDI16 RP0,0x5D91
.org 0x754B
    PUSH16 RP0 ; ahn8_fs_write_large.c:3514      PUSH16 RP0
.org 0x754D
    CALL 0x59D8 ; ahn8_fs_write_large.c:3515      CALL fn_sw_59
.org 0x7550
    ADJSP +6 ; ahn8_fs_write_large.c:3516      ADJSP +6
.org 0x7552
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3518      LDI16 RP0,g_directory_512
.org 0x7556
    PUSH16 RP0 ; ahn8_fs_write_large.c:3519      PUSH16 RP0
.org 0x7558
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3520      LDXI16 RP0,[RP3+8]
.org 0x755B
    LDI16 RP1,0x001A ; ahn8_fs_write_large.c:3521      LDI16 RP1,0x001A
.org 0x755F
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3522      ADD16 RP0,RP1
.org 0x7561
    PUSH16 RP0 ; ahn8_fs_write_large.c:3523      PUSH16 RP0
.org 0x7563
    LDXI16 RP0,[RP3+16] ; ahn8_fs_write_large.c:3524      LDXI16 RP0,[RP3+16]
.org 0x7566
    PUSH16 RP0 ; ahn8_fs_write_large.c:3525      PUSH16 RP0
.org 0x7568
    CALL 0x59D8 ; ahn8_fs_write_large.c:3526      CALL fn_sw_59
.org 0x756B
    ADJSP +6 ; ahn8_fs_write_large.c:3527      ADJSP +6
.org 0x756D
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3528      LDI16 RP0,g_directory_512
.org 0x7571
    PUSH16 RP0 ; ahn8_fs_write_large.c:3529      PUSH16 RP0
.org 0x7573
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3530      LDXI16 RP0,[RP3+8]
.org 0x7576
    LDI16 RP1,0x001C ; ahn8_fs_write_large.c:3531      LDI16 RP1,0x001C
.org 0x757A
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3532      ADD16 RP0,RP1
.org 0x757C
    PUSH16 RP0 ; ahn8_fs_write_large.c:3533      PUSH16 RP0
.org 0x757E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3534      LDXI16 RP0,[RP3+2]
.org 0x7581
    PUSH16 RP0 ; ahn8_fs_write_large.c:3535      PUSH16 RP0
.org 0x7583
    CALL 0x59D8 ; ahn8_fs_write_large.c:3536      CALL fn_sw_59
.org 0x7586
    ADJSP +6 ; ahn8_fs_write_large.c:3537      ADJSP +6
.org 0x7588
    LDXI16 RP0,[RP3+18] ; ahn8_fs_write_large.c:3539      LDXI16 RP0,[RP3+18]
.org 0x758B
    OR R0,R1 ; ahn8_fs_write_large.c:3540      OR R0,R1
.org 0x758D
    BEQ +31 ; ahn8_fs_write_large.c:3541      BEQ L_498
.org 0x758F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3543      LDXI16 RP0,[RP3+8]
.org 0x7592
    LDI16 RP1,0x01E0 ; ahn8_fs_write_large.c:3544      LDI16 RP1,0x01E0
.org 0x7596
    CMP16 RP0,RP1 ; ahn8_fs_write_large.c:3545      CMP16 RP0,RP1
.org 0x7598
    LDI16 RP0,0x0001 ; ahn8_fs_write_large.c:3546      LDI16 RP0,1
.org 0x759C
    BLO +4 ; ahn8_fs_write_large.c:3547      BLO +4
.org 0x759E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3548      LDI16 RP0,0
.org 0x75A2
    OR R0,R1 ; ahn8_fs_write_large.c:3549      OR R0,R1
.org 0x75A4
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3550      LDI16 RP0,0
.org 0x75A8
    BEQ +2 ; ahn8_fs_write_large.c:3551      BEQ +2
.org 0x75AA
    INC16 RP0 ; ahn8_fs_write_large.c:3552      INC16 RP0
.org 0x75AC
    JR +4 ; ahn8_fs_write_large.c:3553      JR L_499
.org 0x75AE
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3555      LDI16 RP0,0
.org 0x75B2
    OR R0,R1 ; ahn8_fs_write_large.c:3557      OR R0,R1
.org 0x75B4
    BEQ +34 ; ahn8_fs_write_large.c:3558      BEQ L_496
.org 0x75B6
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3560      LDI16 RP0,g_directory_512
.org 0x75BA
    PUSH16 RP0 ; ahn8_fs_write_large.c:3561      PUSH16 RP0
.org 0x75BC
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write_large.c:3562      LDXI16 RP0,[RP3+8]
.org 0x75BF
    LDI16 RP1,0x0020 ; ahn8_fs_write_large.c:3563      LDI16 RP1,0x0020
.org 0x75C3
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3564      ADD16 RP0,RP1
.org 0x75C5
    MOV16 RP1,RP0 ; ahn8_fs_write_large.c:3565      MOV16 RP1,RP0
.org 0x75C7
    POP16 RP0 ; ahn8_fs_write_large.c:3566      POP16 RP0
.org 0x75C9
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3567      ADD16 RP0,RP1
.org 0x75CB
    PUSH16 RP0 ; ahn8_fs_write_large.c:3568      PUSH16 RP0
.org 0x75CD
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3569      LDI16 RP0,0x0000
.org 0x75D1
    LDI R1,0x00 ; ahn8_fs_write_large.c:3570      LDI R1,0
.org 0x75D4
    POP16 RP1 ; ahn8_fs_write_large.c:3571      POP16 RP1
.org 0x75D6
    STX [RP1],R0 ; ahn8_fs_write_large.c:3572      STX [RP1],R0
.org 0x75D8
    LDI16 RP0,0x0460 ; ahn8_fs_write_large.c:3575      LDI16 RP0,0x0460
.org 0x75DC
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write_large.c:3576      LDXI16 RP1,[RP3+24]
.org 0x75DF
    ADD16 RP0,RP1 ; ahn8_fs_write_large.c:3577      ADD16 RP0,RP1
.org 0x75E1
    PUSH16 RP0 ; ahn8_fs_write_large.c:3578      PUSH16 RP0
.org 0x75E3
    LDI16 RP0,0x87AA ; ahn8_fs_write_large.c:3579      LDI16 RP0,g_directory_512
.org 0x75E7
    PUSH16 RP0 ; ahn8_fs_write_large.c:3580      PUSH16 RP0
.org 0x75E9
    CALL 0x593E ; ahn8_fs_write_large.c:3581      CALL fn_wr_57
.org 0x75EC
    ADJSP +4 ; ahn8_fs_write_large.c:3582      ADJSP +4
.org 0x75EE
    STXI16 [RP3+6],RP0 ; ahn8_fs_write_large.c:3583      STXI16 [RP3+6],RP0
.org 0x75F1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3584      LDXI16 RP0,[RP3+6]
.org 0x75F4
    OR R0,R1 ; ahn8_fs_write_large.c:3585      OR R0,R1
.org 0x75F6
    BEQ +5 ; ahn8_fs_write_large.c:3586      BEQ L_500
.org 0x75F8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write_large.c:3588      LDXI16 RP0,[RP3+6]
.org 0x75FB
    JR +9 ; ahn8_fs_write_large.c:3589      JR L_384
.org 0x75FD
    CALL 0x6ECD ; ahn8_fs_write_large.c:3592      CALL fn_release_old_71
.org 0x7600
    JR +4 ; ahn8_fs_write_large.c:3593      JR L_384
.org 0x7602
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3595      LDI16 RP0,0
.org 0x7606
    LDI16 RP1,0x0022 ; ahn8_fs_write_large.c:3597      LDI16 RP1,34
.org 0x760A
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:3598      ADD16 RP3,RP1
.org 0x760C
    RET ; ahn8_fs_write_large.c:3599      RET
.org 0x760D
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:3603      LDI16 RP1,12
.org 0x7611
    SUB16 RP3,RP1 ; ahn8_fs_write_large.c:3604      SUB16 RP3,RP1
.org 0x7613
    LDI16 RP1,0xA000 ; ahn8_fs_write_large.c:3605      LDI16 RP1,0xA000
.org 0x7617
    CMP16 RP3,RP1 ; ahn8_fs_write_large.c:3606      CMP16 RP3,RP1
.org 0x7619
    BLO +46 ; ahn8_fs_write_large.c:3607      BLO __frame_fault
.org 0x761B
    LDS16 RP0,[SP+4] ; ahn8_fs_write_large.c:3609      LDS16 RP0,[SP+4]
.org 0x761E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write_large.c:3610      STXI16 [RP3+0],RP0
.org 0x7621
    LDS16 RP0,[SP+2] ; ahn8_fs_write_large.c:3611      LDS16 RP0,[SP+2]
.org 0x7624
    STXI16 [RP3+2],RP0 ; ahn8_fs_write_large.c:3612      STXI16 [RP3+2],RP0
.org 0x7627
    LDI16 RP0,0x0002 ; ahn8_fs_write_large.c:3614      LDI16 RP0,0x0002
.org 0x762B
    PUSH16 RP0 ; ahn8_fs_write_large.c:3615      PUSH16 RP0
.org 0x762D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write_large.c:3616      LDXI16 RP0,[RP3+0]
.org 0x7630
    PUSH16 RP0 ; ahn8_fs_write_large.c:3617      PUSH16 RP0
.org 0x7632
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write_large.c:3618      LDXI16 RP0,[RP3+2]
.org 0x7635
    PUSH16 RP0 ; ahn8_fs_write_large.c:3619      PUSH16 RP0
.org 0x7637
    CALL 0x58B3 ; ahn8_fs_write_large.c:3620      CALL c_61686E385F66735F7265706C6163655F62616E6B65645F6174
.org 0x763A
    ADJSP +6 ; ahn8_fs_write_large.c:3621      ADJSP +6
.org 0x763C
    JR +4 ; ahn8_fs_write_large.c:3622      JR L_502
.org 0x763E
    LDI16 RP0,0x0000 ; ahn8_fs_write_large.c:3624      LDI16 RP0,0
.org 0x7642
    LDI16 RP1,0x000C ; ahn8_fs_write_large.c:3626      LDI16 RP1,12
.org 0x7646
    ADD16 RP3,RP1 ; ahn8_fs_write_large.c:3627      ADD16 RP3,RP1
.org 0x7648
    RET ; ahn8_fs_write_large.c:3628      RET
.org 0x7649
    HALT ; ahn8_fs_write_large.c:3630      HALT
.org 0x764A
    JR -3 ; ahn8_fs_write_large.c:3631      JR __frame_fault
.org 0x764C
    LDI16 RP2,0x0000 ; ahn8_fs_write_large.c:3634      LDI16 RP2,0
.org 0x7650
    SHR R3 ; ahn8_fs_write_large.c:3636      SHR R3
.org 0x7652
    RCR R2 ; ahn8_fs_write_large.c:3637      RCR R2
.org 0x7654
    BCC +2 ; ahn8_fs_write_large.c:3638      BCC __mul_next
.org 0x7656
    ADD16 RP2,RP0 ; ahn8_fs_write_large.c:3639      ADD16 RP2,RP0
.org 0x7658
    ADD16 RP0,RP0 ; ahn8_fs_write_large.c:3641      ADD16 RP0,RP0
.org 0x765A
    TEST R3,R3 ; ahn8_fs_write_large.c:3642      TEST R3,R3
.org 0x765C
    BNE -14 ; ahn8_fs_write_large.c:3643      BNE __mul_loop
.org 0x765E
    TEST R2,R2 ; ahn8_fs_write_large.c:3644      TEST R2,R2
.org 0x7660
    BNE -18 ; ahn8_fs_write_large.c:3645      BNE __mul_loop
.org 0x7662
    MOV16 RP0,RP2 ; ahn8_fs_write_large.c:3646      MOV16 RP0,RP2
.org 0x7664
    RET ; ahn8_fs_write_large.c:3647      RET
