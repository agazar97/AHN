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
    LDI16 RP2,0x1265 ; LDI16 RP2,4709
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1081 ; CALL 4225
.org 0x1060
    CALL 0x1217 ; CALL 4631
.org 0x1063
    CALL 0x1637 ; CALL 5687
.org 0x1066
    CALL 0x16FC ; CALL 5884
.org 0x1069
    CALL 0x19A7 ; CALL 6567
.org 0x106C
    CALL 0x236E ; CALL 9070
.org 0x106F
    CALL 0x2999 ; CALL 10649
.org 0x1072
    CALL 0x43ED ; CALL 17389
.org 0x1075
    CALL 0x6B28 ; CALL 27432
.org 0x1078
    CALL 0x740E ; CALL 29710
.org 0x107B
    CALL 0x16FD ; CALL 5885
.org 0x107E
    JMP 0x0208 ; JMP 0x0208
.org 0x1081
    RET ; browser.c:67      RET
.org 0x1082
    LDI16 RP1,0x0008 ; browser.c:71      LDI16 RP1,8
.org 0x1086
    SUB16 RP3,RP1 ; browser.c:72      SUB16 RP3,RP1
.org 0x1088
    LDI16 RP1,0xA000 ; browser.c:73      LDI16 RP1,0xA000
.org 0x108C
    CMP16 RP3,RP1 ; browser.c:74      CMP16 RP3,RP1
.org 0x108E
    BHS +3 ; browser.c:75      BHS +3
.org 0x1090
    JMP 0x11F1 ; browser.c:76      JMP __frame_fault
.org 0x1093
    LDI16 RP0,0x0000 ; browser.c:79      LDI16 RP0,0x0000
.org 0x1097
    LDI R1,0x00 ; browser.c:80      LDI R1,0
.org 0x109A
    ST [0x8177],R0 ; browser.c:81      ST [c_636F6E6669726D5F64656C657465+0],R0
.org 0x109E
    LDI R1,0x00 ; browser.c:82      LDI R1,0
.org 0x10A1
    ST [0x8175],R0 ; browser.c:83      ST [c_656469745F6D6F6465+0],R0
.org 0x10A5
    LDI16 RP0,0x120D ; browser.c:84      LDI16 RP0,str_0
.org 0x10A9
    PUSH16 RP0 ; browser.c:85      PUSH16 RP0
.org 0x10AB
    CALL 0x10BB ; browser.c:86      CALL c_62726F777365725F737461747573
.org 0x10AE
    ADJSP +2 ; browser.c:87      ADJSP +2
.org 0x10B0
    LDI16 RP0,0x0000 ; browser.c:89      LDI16 RP0,0
.org 0x10B4
    LDI16 RP1,0x0008 ; browser.c:91      LDI16 RP1,8
.org 0x10B8
    ADD16 RP3,RP1 ; browser.c:92      ADD16 RP3,RP1
.org 0x10BA
    RET ; browser.c:93      RET
.org 0x10BB
    LDI16 RP1,0x0008 ; browser.c:97      LDI16 RP1,8
.org 0x10BF
    SUB16 RP3,RP1 ; browser.c:98      SUB16 RP3,RP1
.org 0x10C1
    LDI16 RP1,0xA000 ; browser.c:99      LDI16 RP1,0xA000
.org 0x10C5
    CMP16 RP3,RP1 ; browser.c:100      CMP16 RP3,RP1
.org 0x10C7
    BHS +3 ; browser.c:101      BHS +3
.org 0x10C9
    JMP 0x11F1 ; browser.c:102      JMP __frame_fault
.org 0x10CC
    LDS16 RP0,[SP+2] ; browser.c:103      LDS16 RP0,[SP+2]
.org 0x10CF
    STXI16 [RP3+0],RP0 ; browser.c:104      STXI16 [RP3+0],RP0
.org 0x10D2
    LDI16 RP0,0x0000 ; browser.c:107      LDI16 RP0,0x0000
.org 0x10D6
    LDI R1,0x00 ; browser.c:108      LDI R1,0
.org 0x10D9
    STXI [RP3+2],R0 ; browser.c:109      STXI [RP3+2],R0
.org 0x10DC
    LDXI R0,[RP3+2] ; browser.c:111      LDXI R0,[RP3+2]
.org 0x10DF
    LDI R1,0x00 ; browser.c:112      LDI R1,0
.org 0x10E2
    LDI16 RP1,0x0012 ; browser.c:113      LDI16 RP1,0x0012
.org 0x10E6
    CMP16 RP0,RP1 ; browser.c:114      CMP16 RP0,RP1
.org 0x10E8
    BGE +28 ; browser.c:115      BGE L_12
.org 0x10EA
    LDXI16 RP0,[RP3+0] ; browser.c:117      LDXI16 RP0,[RP3+0]
.org 0x10ED
    LDXI R2,[RP3+2] ; browser.c:118      LDXI R2,[RP3+2]
.org 0x10F0
    LDI R3,0x00 ; browser.c:119      LDI R3,0
.org 0x10F3
    ADD16 RP0,RP1 ; browser.c:120      ADD16 RP0,RP1
.org 0x10F5
    LDX R0,[RP0] ; browser.c:121      LDX R0,[RP0]
.org 0x10F7
    LDI R1,0x00 ; browser.c:122      LDI R1,0
.org 0x10FA
    OR R0,R1 ; browser.c:123      OR R0,R1
.org 0x10FC
    LDI16 RP0,0x0000 ; browser.c:124      LDI16 RP0,0
.org 0x1100
    BEQ +2 ; browser.c:125      BEQ +2
.org 0x1102
    INC16 RP0 ; browser.c:126      INC16 RP0
.org 0x1104
    JR +4 ; browser.c:127      JR L_13
.org 0x1106
    LDI16 RP0,0x0000 ; browser.c:129      LDI16 RP0,0
.org 0x110A
    OR R0,R1 ; browser.c:131      OR R0,R1
.org 0x110C
    BEQ +57 ; browser.c:132      BEQ L_11
.org 0x110E
    LDI16 RP0,0x818E ; browser.c:134      LDI16 RP0,c_7374617475735F74657874
.org 0x1112
    LDXI R2,[RP3+2] ; browser.c:135      LDXI R2,[RP3+2]
.org 0x1115
    LDI R3,0x00 ; browser.c:136      LDI R3,0
.org 0x1118
    ADD16 RP0,RP1 ; browser.c:137      ADD16 RP0,RP1
.org 0x111A
    PUSH16 RP0 ; browser.c:138      PUSH16 RP0
.org 0x111C
    LDXI16 RP0,[RP3+0] ; browser.c:139      LDXI16 RP0,[RP3+0]
.org 0x111F
    LDXI R2,[RP3+2] ; browser.c:140      LDXI R2,[RP3+2]
.org 0x1122
    LDI R3,0x00 ; browser.c:141      LDI R3,0
.org 0x1125
    ADD16 RP0,RP1 ; browser.c:142      ADD16 RP0,RP1
.org 0x1127
    LDX R0,[RP0] ; browser.c:143      LDX R0,[RP0]
.org 0x1129
    LDI R1,0x00 ; browser.c:144      LDI R1,0
.org 0x112C
    LDI R1,0x00 ; browser.c:145      LDI R1,0
.org 0x112F
    POP16 RP1 ; browser.c:146      POP16 RP1
.org 0x1131
    STX [RP1],R0 ; browser.c:147      STX [RP1],R0
.org 0x1133
    LDXI R0,[RP3+2] ; browser.c:149      LDXI R0,[RP3+2]
.org 0x1136
    LDI R1,0x00 ; browser.c:150      LDI R1,0
.org 0x1139
    MOV16 RP2,RP0 ; browser.c:151      MOV16 RP2,RP0
.org 0x113B
    INC16 RP0 ; browser.c:152      INC16 RP0
.org 0x113D
    LDI R1,0x00 ; browser.c:153      LDI R1,0
.org 0x1140
    STXI [RP3+2],R0 ; browser.c:154      STXI [RP3+2],R0
.org 0x1143
    MOV16 RP0,RP2 ; browser.c:155      MOV16 RP0,RP2
.org 0x1145
    JR -107 ; browser.c:156      JR L_9
.org 0x1147
    LDI16 RP0,0x818E ; browser.c:159      LDI16 RP0,c_7374617475735F74657874
.org 0x114B
    LDXI R2,[RP3+2] ; browser.c:160      LDXI R2,[RP3+2]
.org 0x114E
    LDI R3,0x00 ; browser.c:161      LDI R3,0
.org 0x1151
    ADD16 RP0,RP1 ; browser.c:162      ADD16 RP0,RP1
.org 0x1153
    PUSH16 RP0 ; browser.c:163      PUSH16 RP0
.org 0x1155
    LDI16 RP0,0x0000 ; browser.c:164      LDI16 RP0,0x0000
.org 0x1159
    LDI R1,0x00 ; browser.c:165      LDI R1,0
.org 0x115C
    POP16 RP1 ; browser.c:166      POP16 RP1
.org 0x115E
    STX [RP1],R0 ; browser.c:167      STX [RP1],R0
.org 0x1160
    LDI16 RP0,0x0000 ; browser.c:169      LDI16 RP0,0
.org 0x1164
    LDI16 RP1,0x0008 ; browser.c:171      LDI16 RP1,8
.org 0x1168
    ADD16 RP3,RP1 ; browser.c:172      ADD16 RP3,RP1
.org 0x116A
    RET ; browser.c:173      RET
.org 0x116B
    LDI16 RP1,0x0008 ; browser.c:177      LDI16 RP1,8
.org 0x116F
    SUB16 RP3,RP1 ; browser.c:178      SUB16 RP3,RP1
.org 0x1171
    LDI16 RP1,0xA000 ; browser.c:179      LDI16 RP1,0xA000
.org 0x1175
    CMP16 RP3,RP1 ; browser.c:180      CMP16 RP3,RP1
.org 0x1177
    BHS +3 ; browser.c:181      BHS +3
.org 0x1179
    JMP 0x11F1 ; browser.c:182      JMP __frame_fault
.org 0x117C
    LD R0,[0x8172] ; browser.c:184      LD R0,[c_6465707468]
.org 0x1180
    LDI R1,0x00 ; browser.c:185      LDI R1,0
.org 0x1183
    OR R0,R1 ; browser.c:186      OR R0,R1
.org 0x1185
    BEQ +46 ; browser.c:187      BEQ L_17
.org 0x1187
    LDI16 RP0,0x80AA ; browser.c:189      LDI16 RP0,c_666F6C64657273
.org 0x118B
    PUSH16 RP0 ; browser.c:190      PUSH16 RP0
.org 0x118D
    LD R0,[0x8172] ; browser.c:191      LD R0,[c_6465707468]
.org 0x1191
    LDI R1,0x00 ; browser.c:192      LDI R1,0
.org 0x1194
    DEC16 RP0 ; browser.c:193      DEC16 RP0
.org 0x1196
    MOV16 RP1,RP0 ; browser.c:194      MOV16 RP1,RP0
.org 0x1198
    POP16 RP0 ; browser.c:195      POP16 RP0
.org 0x119A
    PUSH16 RP0 ; browser.c:196      PUSH16 RP0
.org 0x119C
    MOV16 RP0,RP1 ; browser.c:197      MOV16 RP0,RP1
.org 0x119E
    LDI16 RP1,0x0016 ; browser.c:198      LDI16 RP1,22
.org 0x11A2
    CALL 0x11F4 ; browser.c:199      CALL __mul
.org 0x11A5
    MOV16 RP1,RP0 ; browser.c:200      MOV16 RP1,RP0
.org 0x11A7
    POP16 RP0 ; browser.c:201      POP16 RP0
.org 0x11A9
    ADD16 RP0,RP1 ; browser.c:202      ADD16 RP0,RP1
.org 0x11AB
    LDI16 RP1,0x000E ; browser.c:203      LDI16 RP1,14
.org 0x11AF
    ADD16 RP0,RP1 ; browser.c:204      ADD16 RP0,RP1
.org 0x11B1
    LDX16 RP0,[RP0] ; browser.c:205      LDX16 RP0,[RP0]
.org 0x11B3
    JR +4 ; browser.c:206      JR L_18
.org 0x11B5
    LDI16 RP0,0x0002 ; browser.c:208      LDI16 RP0,0x0002
.org 0x11B9
    JR +4 ; browser.c:210      JR L_14
.org 0x11BB
    LDI16 RP0,0x0000 ; browser.c:212      LDI16 RP0,0
.org 0x11BF
    LDI16 RP1,0x0008 ; browser.c:214      LDI16 RP1,8
.org 0x11C3
    ADD16 RP3,RP1 ; browser.c:215      ADD16 RP3,RP1
.org 0x11C5
    RET ; browser.c:216      RET
.org 0x11C6
    LDI16 RP1,0x0008 ; browser.c:220      LDI16 RP1,8
.org 0x11CA
    SUB16 RP3,RP1 ; browser.c:221      SUB16 RP3,RP1
.org 0x11CC
    LDI16 RP1,0xA000 ; browser.c:222      LDI16 RP1,0xA000
.org 0x11D0
    CMP16 RP3,RP1 ; browser.c:223      CMP16 RP3,RP1
.org 0x11D2
    BLO +29 ; browser.c:224      BLO __frame_fault
.org 0x11D4
    LDS16 RP0,[SP+2] ; browser.c:226      LDS16 RP0,[SP+2]
.org 0x11D7
    STXI16 [RP3+0],RP0 ; browser.c:227      STXI16 [RP3+0],RP0
.org 0x11DA
    LDXI16 RP0,[RP3+0] ; browser.c:229      LDXI16 RP0,[RP3+0]
.org 0x11DD
    PUSH16 RP0 ; browser.c:230      PUSH16 RP0
.org 0x11DF
    CALL 0x6B40 ; browser.c:231      CALL c_61686E385F65786563
.org 0x11E2
    ADJSP +2 ; browser.c:232      ADJSP +2
.org 0x11E4
    JR +4 ; browser.c:233      JR L_19
.org 0x11E6
    LDI16 RP0,0x0000 ; browser.c:235      LDI16 RP0,0
.org 0x11EA
    LDI16 RP1,0x0008 ; browser.c:237      LDI16 RP1,8
.org 0x11EE
    ADD16 RP3,RP1 ; browser.c:238      ADD16 RP3,RP1
.org 0x11F0
    RET ; browser.c:239      RET
.org 0x11F1
    HALT ; browser.c:241      HALT
.org 0x11F2
    JR -3 ; browser.c:242      JR __frame_fault
.org 0x11F4
    LDI16 RP2,0x0000 ; browser.c:245      LDI16 RP2,0
.org 0x11F8
    SHR R3 ; browser.c:247      SHR R3
.org 0x11FA
    RCR R2 ; browser.c:248      RCR R2
.org 0x11FC
    BCC +2 ; browser.c:249      BCC __mul_next
.org 0x11FE
    ADD16 RP2,RP0 ; browser.c:250      ADD16 RP2,RP0
.org 0x1200
    ADD16 RP0,RP0 ; browser.c:252      ADD16 RP0,RP0
.org 0x1202
    TEST R3,R3 ; browser.c:253      TEST R3,R3
.org 0x1204
    BNE -14 ; browser.c:254      BNE __mul_loop
.org 0x1206
    TEST R2,R2 ; browser.c:255      TEST R2,R2
.org 0x1208
    BNE -18 ; browser.c:256      BNE __mul_loop
.org 0x120A
    MOV16 RP0,RP2 ; browser.c:257      MOV16 RP0,RP2
.org 0x120C
    RET ; browser.c:258      RET
.org 0x120D
    .byte 0x43,0x61,0x6E,0x63,0x65,0x6C,0x6C,0x65,0x64,0x00
.org 0x1217
    LDI16 RP0,0x83A1 ; font.c:9      LDI16 RP0,c_666F6E74
.org 0x121B
    LDI16 RP1,0x1237 ; font.c:10      LDI16 RP1,init_0
.org 0x121F
    LDI16 RP2,0x0400 ; font.c:11      LDI16 RP2,1024
.org 0x1223
    PUSH16 RP3 ; font.c:12      PUSH16 RP3
.org 0x1225
    LDX R6,[RP1] ; font.c:14      LDX R6,[RP1]
.org 0x1227
    STX [RP0],R6 ; font.c:15      STX [RP0],R6
.org 0x1229
    INC16 RP0 ; font.c:16      INC16 RP0
.org 0x122B
    INC16 RP1 ; font.c:17      INC16 RP1
.org 0x122D
    DEC16 RP2 ; font.c:18      DEC16 RP2
.org 0x122F
    BNE -12 ; font.c:19      BNE L_1
.org 0x1231
    POP16 RP3 ; font.c:20      POP16 RP3
.org 0x1233
    RET ; font.c:21      RET
.org 0x1234
    HALT ; font.c:23      HALT
.org 0x1235
    JR -3 ; font.c:24      JR __frame_fault
.org 0x1237
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1247
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1257
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1267
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1277
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1287
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1297
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12A7
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12B7
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12C7
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12D7
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12E7
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12F7
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1307
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1317
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1327
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1337
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x10,0x10,0x10,0x10,0x10,0x00,0x10,0x00
.org 0x1347
    .byte 0x28,0x28,0x28,0x00,0x00,0x00,0x00,0x00,0x28,0x28,0x7C,0x28,0x7C,0x28,0x28,0x00
.org 0x1357
    .byte 0x10,0x3C,0x50,0x38,0x14,0x78,0x10,0x00,0x64,0x64,0x08,0x10,0x20,0x4C,0x4C,0x00
.org 0x1367
    .byte 0x30,0x48,0x50,0x20,0x54,0x48,0x34,0x00,0x10,0x10,0x20,0x00,0x00,0x00,0x00,0x00
.org 0x1377
    .byte 0x08,0x10,0x20,0x20,0x20,0x10,0x08,0x00,0x20,0x10,0x08,0x08,0x08,0x10,0x20,0x00
.org 0x1387
    .byte 0x00,0x54,0x38,0x7C,0x38,0x54,0x00,0x00,0x00,0x10,0x10,0x7C,0x10,0x10,0x00,0x00
.org 0x1397
    .byte 0x00,0x00,0x00,0x00,0x10,0x10,0x20,0x00,0x00,0x00,0x00,0x7C,0x00,0x00,0x00,0x00
.org 0x13A7
    .byte 0x00,0x00,0x00,0x00,0x00,0x30,0x30,0x00,0x04,0x04,0x08,0x10,0x20,0x40,0x40,0x00
.org 0x13B7
    .byte 0x38,0x44,0x4C,0x54,0x64,0x44,0x38,0x00,0x10,0x30,0x10,0x10,0x10,0x10,0x38,0x00
.org 0x13C7
    .byte 0x38,0x44,0x04,0x08,0x10,0x20,0x7C,0x00,0x78,0x04,0x04,0x38,0x04,0x04,0x78,0x00
.org 0x13D7
    .byte 0x08,0x18,0x28,0x48,0x7C,0x08,0x08,0x00,0x7C,0x40,0x40,0x78,0x04,0x04,0x78,0x00
.org 0x13E7
    .byte 0x38,0x40,0x40,0x78,0x44,0x44,0x38,0x00,0x7C,0x04,0x08,0x10,0x20,0x20,0x20,0x00
.org 0x13F7
    .byte 0x38,0x44,0x44,0x38,0x44,0x44,0x38,0x00,0x38,0x44,0x44,0x3C,0x04,0x04,0x38,0x00
.org 0x1407
    .byte 0x00,0x10,0x10,0x00,0x10,0x10,0x00,0x00,0x00,0x10,0x10,0x00,0x10,0x10,0x20,0x00
.org 0x1417
    .byte 0x04,0x08,0x10,0x20,0x10,0x08,0x04,0x00,0x00,0x00,0x7C,0x00,0x7C,0x00,0x00,0x00
.org 0x1427
    .byte 0x40,0x20,0x10,0x08,0x10,0x20,0x40,0x00,0x38,0x44,0x04,0x08,0x10,0x00,0x10,0x00
.org 0x1437
    .byte 0x38,0x44,0x5C,0x54,0x5C,0x40,0x38,0x00,0x38,0x44,0x44,0x7C,0x44,0x44,0x44,0x00
.org 0x1447
    .byte 0x78,0x44,0x44,0x78,0x44,0x44,0x78,0x00,0x38,0x44,0x40,0x40,0x40,0x44,0x38,0x00
.org 0x1457
    .byte 0x78,0x44,0x44,0x44,0x44,0x44,0x78,0x00,0x7C,0x40,0x40,0x78,0x40,0x40,0x7C,0x00
.org 0x1467
    .byte 0x7C,0x40,0x40,0x78,0x40,0x40,0x40,0x00,0x38,0x44,0x40,0x5C,0x44,0x44,0x3C,0x00
.org 0x1477
    .byte 0x44,0x44,0x44,0x7C,0x44,0x44,0x44,0x00,0x38,0x10,0x10,0x10,0x10,0x10,0x38,0x00
.org 0x1487
    .byte 0x1C,0x08,0x08,0x08,0x48,0x48,0x30,0x00,0x44,0x48,0x50,0x60,0x50,0x48,0x44,0x00
.org 0x1497
    .byte 0x40,0x40,0x40,0x40,0x40,0x40,0x7C,0x00,0x44,0x6C,0x54,0x54,0x44,0x44,0x44,0x00
.org 0x14A7
    .byte 0x44,0x64,0x54,0x4C,0x44,0x44,0x44,0x00,0x38,0x44,0x44,0x44,0x44,0x44,0x38,0x00
.org 0x14B7
    .byte 0x78,0x44,0x44,0x78,0x40,0x40,0x40,0x00,0x38,0x44,0x44,0x44,0x54,0x48,0x34,0x00
.org 0x14C7
    .byte 0x78,0x44,0x44,0x78,0x50,0x48,0x44,0x00,0x3C,0x40,0x40,0x38,0x04,0x04,0x78,0x00
.org 0x14D7
    .byte 0x7C,0x10,0x10,0x10,0x10,0x10,0x10,0x00,0x44,0x44,0x44,0x44,0x44,0x44,0x38,0x00
.org 0x14E7
    .byte 0x44,0x44,0x44,0x44,0x44,0x28,0x10,0x00,0x44,0x44,0x44,0x54,0x54,0x6C,0x44,0x00
.org 0x14F7
    .byte 0x44,0x44,0x28,0x10,0x28,0x44,0x44,0x00,0x44,0x44,0x28,0x10,0x10,0x10,0x10,0x00
.org 0x1507
    .byte 0x7C,0x04,0x08,0x10,0x20,0x40,0x7C,0x00,0x38,0x20,0x20,0x20,0x20,0x20,0x38,0x00
.org 0x1517
    .byte 0x40,0x40,0x20,0x10,0x08,0x04,0x04,0x00,0x38,0x08,0x08,0x08,0x08,0x08,0x38,0x00
.org 0x1527
    .byte 0x10,0x28,0x44,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7C,0x00
.org 0x1537
    .byte 0x20,0x10,0x08,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x38,0x04,0x3C,0x44,0x3C,0x00
.org 0x1547
    .byte 0x40,0x40,0x78,0x44,0x44,0x44,0x78,0x00,0x00,0x00,0x38,0x44,0x40,0x44,0x38,0x00
.org 0x1557
    .byte 0x04,0x04,0x3C,0x44,0x44,0x44,0x3C,0x00,0x00,0x00,0x38,0x44,0x7C,0x40,0x38,0x00
.org 0x1567
    .byte 0x18,0x24,0x20,0x70,0x20,0x20,0x20,0x00,0x00,0x00,0x3C,0x44,0x3C,0x04,0x38,0x00
.org 0x1577
    .byte 0x40,0x40,0x78,0x44,0x44,0x44,0x44,0x00,0x10,0x00,0x30,0x10,0x10,0x10,0x38,0x00
.org 0x1587
    .byte 0x08,0x00,0x18,0x08,0x08,0x48,0x30,0x00,0x40,0x40,0x48,0x50,0x60,0x50,0x48,0x00
.org 0x1597
    .byte 0x30,0x10,0x10,0x10,0x10,0x10,0x38,0x00,0x00,0x00,0x68,0x54,0x54,0x54,0x54,0x00
.org 0x15A7
    .byte 0x00,0x00,0x78,0x44,0x44,0x44,0x44,0x00,0x00,0x00,0x38,0x44,0x44,0x44,0x38,0x00
.org 0x15B7
    .byte 0x00,0x00,0x78,0x44,0x78,0x40,0x40,0x00,0x00,0x00,0x3C,0x44,0x3C,0x04,0x04,0x00
.org 0x15C7
    .byte 0x00,0x00,0x58,0x64,0x40,0x40,0x40,0x00,0x00,0x00,0x3C,0x40,0x38,0x04,0x78,0x00
.org 0x15D7
    .byte 0x20,0x20,0x70,0x20,0x20,0x24,0x18,0x00,0x00,0x00,0x44,0x44,0x44,0x4C,0x34,0x00
.org 0x15E7
    .byte 0x00,0x00,0x44,0x44,0x44,0x28,0x10,0x00,0x00,0x00,0x44,0x44,0x54,0x54,0x28,0x00
.org 0x15F7
    .byte 0x00,0x00,0x44,0x28,0x10,0x28,0x44,0x00,0x00,0x00,0x44,0x44,0x3C,0x04,0x38,0x00
.org 0x1607
    .byte 0x00,0x00,0x7C,0x08,0x10,0x20,0x7C,0x00,0x0C,0x10,0x10,0x60,0x10,0x10,0x0C,0x00
.org 0x1617
    .byte 0x10,0x10,0x10,0x10,0x10,0x10,0x10,0x00,0x60,0x10,0x10,0x0C,0x10,0x10,0x60,0x00
.org 0x1627
    .byte 0x00,0x00,0x24,0x58,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1637
    LDI16 RP0,0x87A5 ; key.c:24      LDI16 RP0,c_6B65795F6E6F726D616C
.org 0x163B
    LDI16 RP1,0x1673 ; key.c:25      LDI16 RP1,init_0
.org 0x163F
    LDI16 RP2,0x0080 ; key.c:26      LDI16 RP2,128
.org 0x1643
    PUSH16 RP3 ; key.c:27      PUSH16 RP3
.org 0x1645
    LDX R6,[RP1] ; key.c:29      LDX R6,[RP1]
.org 0x1647
    STX [RP0],R6 ; key.c:30      STX [RP0],R6
.org 0x1649
    INC16 RP0 ; key.c:31      INC16 RP0
.org 0x164B
    INC16 RP1 ; key.c:32      INC16 RP1
.org 0x164D
    DEC16 RP2 ; key.c:33      DEC16 RP2
.org 0x164F
    BNE -12 ; key.c:34      BNE L_1
.org 0x1651
    POP16 RP3 ; key.c:35      POP16 RP3
.org 0x1653
    LDI16 RP0,0x8825 ; key.c:37      LDI16 RP0,c_6B65795F646967697473
.org 0x1657
    LDI16 RP1,0x16F3 ; key.c:38      LDI16 RP1,init_1
.org 0x165B
    LDI16 RP2,0x0009 ; key.c:39      LDI16 RP2,9
.org 0x165F
    PUSH16 RP3 ; key.c:40      PUSH16 RP3
.org 0x1661
    LDX R6,[RP1] ; key.c:42      LDX R6,[RP1]
.org 0x1663
    STX [RP0],R6 ; key.c:43      STX [RP0],R6
.org 0x1665
    INC16 RP0 ; key.c:44      INC16 RP0
.org 0x1667
    INC16 RP1 ; key.c:45      INC16 RP1
.org 0x1669
    DEC16 RP2 ; key.c:46      DEC16 RP2
.org 0x166B
    BNE -12 ; key.c:47      BNE L_2
.org 0x166D
    POP16 RP3 ; key.c:48      POP16 RP3
.org 0x166F
    RET ; key.c:49      RET
.org 0x1670
    HALT ; key.c:51      HALT
.org 0x1671
    JR -3 ; key.c:52      JR __frame_fault
.org 0x1673
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x1683
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x1693
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x16A3
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x16B3
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x16C3
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x16D3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x16E3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x16F3
    .byte 0x21,0x40,0x23,0x24,0x25,0x5E,0x26,0x2A,0x28
.org 0x16FC
    RET ; main.c:112      RET
.org 0x16FD
    LDI16 RP1,0x000A ; main.c:116      LDI16 RP1,10
.org 0x1701
    SUB16 RP3,RP1 ; main.c:117      SUB16 RP3,RP1
.org 0x1703
    LDI16 RP1,0xA000 ; main.c:118      LDI16 RP1,0xA000
.org 0x1707
    CMP16 RP3,RP1 ; main.c:119      CMP16 RP3,RP1
.org 0x1709
    BHS +3 ; main.c:120      BHS +3
.org 0x170B
    JMP 0x19A4 ; main.c:121      JMP __frame_fault
.org 0x170E
    LDI16 RP0,0x0052 ; main.c:128      LDI16 RP0,0x0052
.org 0x1712
    ST16 [0x88DB],RP0 ; main.c:129      ST16 [c_7078+0],RP0
.org 0x1716
    LDI16 RP0,0x00B6 ; main.c:130      LDI16 RP0,0x00B6
.org 0x171A
    ST16 [0x88DD],RP0 ; main.c:131      ST16 [c_7079+0],RP0
.org 0x171E
    LDI16 RP0,0x0001 ; main.c:132      LDI16 RP0,0x0001
.org 0x1722
    LDI R1,0x00 ; main.c:133      LDI R1,0
.org 0x1725
    ST [0x88D4],R0 ; main.c:134      ST [c_736F756E64+0],R0
.org 0x1729
    LDI16 RP0,0x000C ; main.c:135      LDI16 RP0,0x000C
.org 0x172D
    LDI R1,0x00 ; main.c:136      LDI R1,0
.org 0x1730
    ST [0x88D5],R0 ; main.c:137      ST [c_766F6C756D65+0],R0
.org 0x1734
    LDI16 RP0,0x88E7 ; main.c:138      LDI16 RP0,c_6E616D65
.org 0x1738
    PUSH16 RP0 ; main.c:139      PUSH16 RP0
.org 0x173A
    LDI16 RP0,0x0041 ; main.c:140      LDI16 RP0,0x0041
.org 0x173E
    LDI R1,0x00 ; main.c:141      LDI R1,0
.org 0x1741
    POP16 RP1 ; main.c:142      POP16 RP1
.org 0x1743
    STX [RP1],R0 ; main.c:143      STX [RP1],R0
.org 0x1745
    LDI16 RP0,0x88E7 ; main.c:144      LDI16 RP0,c_6E616D65
.org 0x1749
    INC16 RP0 ; main.c:145      INC16 RP0
.org 0x174B
    PUSH16 RP0 ; main.c:146      PUSH16 RP0
.org 0x174D
    LDI16 RP0,0x0048 ; main.c:147      LDI16 RP0,0x0048
.org 0x1751
    LDI R1,0x00 ; main.c:148      LDI R1,0
.org 0x1754
    POP16 RP1 ; main.c:149      POP16 RP1
.org 0x1756
    STX [RP1],R0 ; main.c:150      STX [RP1],R0
.org 0x1758
    LDI16 RP0,0x88E7 ; main.c:151      LDI16 RP0,c_6E616D65
.org 0x175C
    INC16 RP0 ; main.c:152      INC16 RP0
.org 0x175E
    INC16 RP0 ; main.c:153      INC16 RP0
.org 0x1760
    PUSH16 RP0 ; main.c:154      PUSH16 RP0
.org 0x1762
    LDI16 RP0,0x004E ; main.c:155      LDI16 RP0,0x004E
.org 0x1766
    LDI R1,0x00 ; main.c:156      LDI R1,0
.org 0x1769
    POP16 RP1 ; main.c:157      POP16 RP1
.org 0x176B
    STX [RP1],R0 ; main.c:158      STX [RP1],R0
.org 0x176D
    LDI16 RP0,0x88E7 ; main.c:159      LDI16 RP0,c_6E616D65
.org 0x1771
    LDI16 RP1,0x0003 ; main.c:160      LDI16 RP1,0x0003
.org 0x1775
    ADD16 RP0,RP1 ; main.c:161      ADD16 RP0,RP1
.org 0x1777
    PUSH16 RP0 ; main.c:162      PUSH16 RP0
.org 0x1779
    LDI16 RP0,0x002D ; main.c:163      LDI16 RP0,0x002D
.org 0x177D
    LDI R1,0x00 ; main.c:164      LDI R1,0
.org 0x1780
    POP16 RP1 ; main.c:165      POP16 RP1
.org 0x1782
    STX [RP1],R0 ; main.c:166      STX [RP1],R0
.org 0x1784
    LDI16 RP0,0x88E7 ; main.c:167      LDI16 RP0,c_6E616D65
.org 0x1788
    LDI16 RP1,0x0004 ; main.c:168      LDI16 RP1,0x0004
.org 0x178C
    ADD16 RP0,RP1 ; main.c:169      ADD16 RP0,RP1
.org 0x178E
    PUSH16 RP0 ; main.c:170      PUSH16 RP0
.org 0x1790
    LDI16 RP0,0x0038 ; main.c:171      LDI16 RP0,0x0038
.org 0x1794
    LDI R1,0x00 ; main.c:172      LDI R1,0
.org 0x1797
    POP16 RP1 ; main.c:173      POP16 RP1
.org 0x1799
    STX [RP1],R0 ; main.c:174      STX [RP1],R0
.org 0x179B
    LDI16 RP0,0x88E7 ; main.c:175      LDI16 RP0,c_6E616D65
.org 0x179F
    LDI16 RP1,0x0005 ; main.c:176      LDI16 RP1,0x0005
.org 0x17A3
    ADD16 RP0,RP1 ; main.c:177      ADD16 RP0,RP1
.org 0x17A5
    PUSH16 RP0 ; main.c:178      PUSH16 RP0
.org 0x17A7
    LDI16 RP0,0x0000 ; main.c:179      LDI16 RP0,0x0000
.org 0x17AB
    LDI R1,0x00 ; main.c:180      LDI R1,0
.org 0x17AE
    POP16 RP1 ; main.c:181      POP16 RP1
.org 0x17B0
    STX [RP1],R0 ; main.c:182      STX [RP1],R0
.org 0x17B2
    LDI16 RP0,0x00FF ; main.c:183      LDI16 RP0,0x00FF
.org 0x17B6
    LDI R1,0x00 ; main.c:184      LDI R1,0
.org 0x17B9
    ST [0x88CF],R0 ; main.c:185      ST [c_616374697665+0],R0
.org 0x17BD
    CALL 0x22BC ; main.c:187      CALL c_696E69745F766964656F
.org 0x17C0
    LDI16 RP0,0x0001 ; main.c:188      LDI16 RP0,0x0001
.org 0x17C4
    LDI R1,0x00 ; main.c:189      LDI R1,0
.org 0x17C7
    PUSH16 RP0 ; main.c:190      PUSH16 RP0
.org 0x17C9
    CALL 0x219A ; main.c:191      CALL c_6F70656E5F77696E646F77
.org 0x17CC
    ADJSP +2 ; main.c:192      ADJSP +2
.org 0x17CE
    LDI16 RP0,0x0002 ; main.c:193      LDI16 RP0,0x0002
.org 0x17D2
    LDI R1,0x00 ; main.c:194      LDI R1,0
.org 0x17D5
    PUSH16 RP0 ; main.c:195      PUSH16 RP0
.org 0x17D7
    CALL 0x219A ; main.c:196      CALL c_6F70656E5F77696E646F77
.org 0x17DA
    ADJSP +2 ; main.c:197      ADJSP +2
.org 0x17DC
    CALL 0x21C2 ; main.c:198      CALL c_726564726177
.org 0x17DF
    CALL 0x22EE ; main.c:199      CALL c_666C7573685F64616D616765
.org 0x17E2
    LDI16 RP0,0x0007 ; main.c:200      LDI16 RP0,0x0007
.org 0x17E6
    PUSH16 RP0 ; main.c:201      PUSH16 RP0
.org 0x17E8
    CALL 0x236F ; main.c:202      CALL c_61686E385F766964656F5F6D6F6465
.org 0x17EB
    ADJSP +2 ; main.c:203      ADJSP +2
.org 0x17ED
    LDI16 RP0,0x0001 ; main.c:204      LDI16 RP0,0x0001
.org 0x17F1
    LDI R1,0x00 ; main.c:205      LDI R1,0
.org 0x17F4
    ST [0x88DA],R0 ; main.c:206      ST [c_7265616479+0],R0
.org 0x17F8
    LDI16 RP0,0x0000 ; main.c:207      LDI16 RP0,0x0000
.org 0x17FC
    STXI16 [RP3+4],RP0 ; main.c:208      STXI16 [RP3+4],RP0
.org 0x17FF
    LDI16 RP0,0x0000 ; main.c:209      LDI16 RP0,0x0000
.org 0x1803
    STXI16 [RP3+6],RP0 ; main.c:210      STXI16 [RP3+6],RP0
.org 0x1806
    LD R0,[0x88D9] ; main.c:213      LD R0,[c_71756974]
.org 0x180A
    LDI R1,0x00 ; main.c:214      LDI R1,0
.org 0x180D
    OR R0,R1 ; main.c:215      OR R0,R1
.org 0x180F
    LDI16 RP0,0x0000 ; main.c:216      LDI16 RP0,0
.org 0x1813
    BNE +2 ; main.c:217      BNE +2
.org 0x1815
    INC16 RP0 ; main.c:218      INC16 RP0
.org 0x1817
    OR R0,R1 ; main.c:219      OR R0,R1
.org 0x1819
    BNE +3 ; main.c:220      BNE +3
.org 0x181B
    JMP 0x198D ; main.c:221      JMP L_11
.org 0x181E
    CALL 0x22B2 ; main.c:223      CALL c_6465736B746F705F6B6579
.org 0x1821
    STXI16 [RP3+0],RP0 ; main.c:224      STXI16 [RP3+0],RP0
.org 0x1824
    LDXI16 RP0,[RP3+0] ; main.c:225      LDXI16 RP0,[RP3+0]
.org 0x1827
    OR R0,R1 ; main.c:226      OR R0,R1
.org 0x1829
    BEQ +24 ; main.c:227      BEQ L_13
.org 0x182B
    LDXI16 RP0,[RP3+0] ; main.c:229      LDXI16 RP0,[RP3+0]
.org 0x182E
    PUSH16 RP0 ; main.c:230      PUSH16 RP0
.org 0x1830
    CALL 0x2140 ; main.c:231      CALL c_6B65795F6576656E74
.org 0x1833
    ADJSP +2 ; main.c:232      ADJSP +2
.org 0x1835
    LD16 RP0,[0x88F7] ; main.c:233      LD16 RP0,[c_6576656E745F73657269616C]
.org 0x1839
    MOV16 RP2,RP0 ; main.c:234      MOV16 RP2,RP0
.org 0x183B
    INC16 RP0 ; main.c:235      INC16 RP0
.org 0x183D
    ST16 [0x88F7],RP0 ; main.c:236      ST16 [c_6576656E745F73657269616C+0],RP0
.org 0x1841
    MOV16 RP0,RP2 ; main.c:237      MOV16 RP0,RP2
.org 0x1843
    LDI16 RP0,0x0000 ; main.c:241      LDI16 RP0,0x0000
.org 0x1847
    PUSH16 RP0 ; main.c:242      PUSH16 RP0
.org 0x1849
    CALL 0x0F97 ; main.c:243      CALL c_61686E385F706164
.org 0x184C
    ADJSP +2 ; main.c:244      ADJSP +2
.org 0x184E
    STXI16 [RP3+2],RP0 ; main.c:245      STXI16 [RP3+2],RP0
.org 0x1851
    LDXI16 RP0,[RP3+2] ; main.c:246      LDXI16 RP0,[RP3+2]
.org 0x1854
    LDI16 RP1,0xFFFF ; main.c:247      LDI16 RP1,0xFFFF
.org 0x1858
    CMP16 RP0,RP1 ; main.c:248      CMP16 RP0,RP1
.org 0x185A
    BNE +3 ; main.c:249      BNE +3
.org 0x185C
    JMP 0x197C ; main.c:250      JMP L_16
.org 0x185F
    LDXI16 RP0,[RP3+2] ; main.c:252      LDXI16 RP0,[RP3+2]
.org 0x1862
    ANDI R0,0xF0 ; main.c:253      ANDI R0,240
.org 0x1865
    LDI R1,0x00 ; main.c:254      LDI R1,0
.org 0x1868
    OR R0,R1 ; main.c:255      OR R0,R1
.org 0x186A
    BEQ +36 ; main.c:256      BEQ L_21
.org 0x186C
    CALL 0x0F9D ; main.c:258      CALL c_61686E385F6D696C6C6973
.org 0x186F
    LDXI16 RP1,[RP3+6] ; main.c:259      LDXI16 RP1,[RP3+6]
.org 0x1872
    SUB16 RP0,RP1 ; main.c:260      SUB16 RP0,RP1
.org 0x1874
    LDI16 RP1,0x0046 ; main.c:261      LDI16 RP1,0x0046
.org 0x1878
    CMP16 RP0,RP1 ; main.c:262      CMP16 RP0,RP1
.org 0x187A
    LDI16 RP0,0x0001 ; main.c:263      LDI16 RP0,1
.org 0x187E
    BHI +4 ; main.c:264      BHI +4
.org 0x1880
    LDI16 RP0,0x0000 ; main.c:265      LDI16 RP0,0
.org 0x1884
    OR R0,R1 ; main.c:266      OR R0,R1
.org 0x1886
    LDI16 RP0,0x0000 ; main.c:267      LDI16 RP0,0
.org 0x188A
    BEQ +2 ; main.c:268      BEQ +2
.org 0x188C
    INC16 RP0 ; main.c:269      INC16 RP0
.org 0x188E
    JR +4 ; main.c:270      JR L_22
.org 0x1890
    LDI16 RP0,0x0000 ; main.c:272      LDI16 RP0,0
.org 0x1894
    OR R0,R1 ; main.c:274      OR R0,R1
.org 0x1896
    BNE +3 ; main.c:275      BNE +3
.org 0x1898
    JMP 0x1931 ; main.c:276      JMP L_19
.org 0x189B
    CALL 0x0F9D ; main.c:277      CALL c_61686E385F6D696C6C6973
.org 0x189E
    STXI16 [RP3+6],RP0 ; main.c:278      STXI16 [RP3+6],RP0
.org 0x18A1
    LDXI16 RP0,[RP3+2] ; main.c:280      LDXI16 RP0,[RP3+2]
.org 0x18A4
    ANDI R0,0x40 ; main.c:281      ANDI R0,64
.org 0x18A7
    LDI R1,0x00 ; main.c:282      LDI R1,0
.org 0x18AA
    OR R0,R1 ; main.c:283      OR R0,R1
.org 0x18AC
    BEQ +23 ; main.c:284      BEQ L_24
.org 0x18AE
    LD16 RP0,[0x88DB] ; main.c:286      LD16 RP0,[c_7078]
.org 0x18B2
    LDI16 RP1,0x0004 ; main.c:287      LDI16 RP1,0x0004
.org 0x18B6
    SUB16 RP0,RP1 ; main.c:288      SUB16 RP0,RP1
.org 0x18B8
    PUSH16 RP0 ; main.c:289      PUSH16 RP0
.org 0x18BA
    LD16 RP0,[0x88DD] ; main.c:290      LD16 RP0,[c_7079]
.org 0x18BE
    PUSH16 RP0 ; main.c:291      PUSH16 RP0
.org 0x18C0
    CALL 0x1FC1 ; main.c:292      CALL c_6D6F76655F706F696E746572
.org 0x18C3
    ADJSP +4 ; main.c:293      ADJSP +4
.org 0x18C5
    LDXI16 RP0,[RP3+2] ; main.c:295      LDXI16 RP0,[RP3+2]
.org 0x18C8
    ANDI R0,0x80 ; main.c:296      ANDI R0,128
.org 0x18CB
    LDI R1,0x00 ; main.c:297      LDI R1,0
.org 0x18CE
    OR R0,R1 ; main.c:298      OR R0,R1
.org 0x18D0
    BEQ +23 ; main.c:299      BEQ L_26
.org 0x18D2
    LD16 RP0,[0x88DB] ; main.c:301      LD16 RP0,[c_7078]
.org 0x18D6
    LDI16 RP1,0x0004 ; main.c:302      LDI16 RP1,0x0004
.org 0x18DA
    ADD16 RP0,RP1 ; main.c:303      ADD16 RP0,RP1
.org 0x18DC
    PUSH16 RP0 ; main.c:304      PUSH16 RP0
.org 0x18DE
    LD16 RP0,[0x88DD] ; main.c:305      LD16 RP0,[c_7079]
.org 0x18E2
    PUSH16 RP0 ; main.c:306      PUSH16 RP0
.org 0x18E4
    CALL 0x1FC1 ; main.c:307      CALL c_6D6F76655F706F696E746572
.org 0x18E7
    ADJSP +4 ; main.c:308      ADJSP +4
.org 0x18E9
    LDXI16 RP0,[RP3+2] ; main.c:311      LDXI16 RP0,[RP3+2]
.org 0x18EC
    ANDI R0,0x10 ; main.c:312      ANDI R0,16
.org 0x18EF
    LDI R1,0x00 ; main.c:313      LDI R1,0
.org 0x18F2
    OR R0,R1 ; main.c:314      OR R0,R1
.org 0x18F4
    BEQ +23 ; main.c:315      BEQ L_28
.org 0x18F6
    LD16 RP0,[0x88DB] ; main.c:317      LD16 RP0,[c_7078]
.org 0x18FA
    PUSH16 RP0 ; main.c:318      PUSH16 RP0
.org 0x18FC
    LD16 RP0,[0x88DD] ; main.c:319      LD16 RP0,[c_7079]
.org 0x1900
    LDI16 RP1,0x0004 ; main.c:320      LDI16 RP1,0x0004
.org 0x1904
    SUB16 RP0,RP1 ; main.c:321      SUB16 RP0,RP1
.org 0x1906
    PUSH16 RP0 ; main.c:322      PUSH16 RP0
.org 0x1908
    CALL 0x1FC1 ; main.c:323      CALL c_6D6F76655F706F696E746572
.org 0x190B
    ADJSP +4 ; main.c:324      ADJSP +4
.org 0x190D
    LDXI16 RP0,[RP3+2] ; main.c:326      LDXI16 RP0,[RP3+2]
.org 0x1910
    ANDI R0,0x20 ; main.c:327      ANDI R0,32
.org 0x1913
    LDI R1,0x00 ; main.c:328      LDI R1,0
.org 0x1916
    OR R0,R1 ; main.c:329      OR R0,R1
.org 0x1918
    BEQ +23 ; main.c:330      BEQ L_30
.org 0x191A
    LD16 RP0,[0x88DB] ; main.c:332      LD16 RP0,[c_7078]
.org 0x191E
    PUSH16 RP0 ; main.c:333      PUSH16 RP0
.org 0x1920
    LD16 RP0,[0x88DD] ; main.c:334      LD16 RP0,[c_7079]
.org 0x1924
    LDI16 RP1,0x0004 ; main.c:335      LDI16 RP1,0x0004
.org 0x1928
    ADD16 RP0,RP1 ; main.c:336      ADD16 RP0,RP1
.org 0x192A
    PUSH16 RP0 ; main.c:337      PUSH16 RP0
.org 0x192C
    CALL 0x1FC1 ; main.c:338      CALL c_6D6F76655F706F696E746572
.org 0x192F
    ADJSP +4 ; main.c:339      ADJSP +4
.org 0x1931
    LDXI16 RP0,[RP3+2] ; main.c:344      LDXI16 RP0,[RP3+2]
.org 0x1934
    LDI R0,0x00 ; main.c:345      LDI R0,0
.org 0x1937
    ANDI R1,0x01 ; main.c:346      ANDI R1,1
.org 0x193A
    OR R0,R1 ; main.c:347      OR R0,R1
.org 0x193C
    BEQ +31 ; main.c:348      BEQ L_34
.org 0x193E
    LDXI16 RP0,[RP3+4] ; main.c:350      LDXI16 RP0,[RP3+4]
.org 0x1941
    LDI R0,0x00 ; main.c:351      LDI R0,0
.org 0x1944
    ANDI R1,0x01 ; main.c:352      ANDI R1,1
.org 0x1947
    OR R0,R1 ; main.c:353      OR R0,R1
.org 0x1949
    LDI16 RP0,0x0000 ; main.c:354      LDI16 RP0,0
.org 0x194D
    BNE +2 ; main.c:355      BNE +2
.org 0x194F
    INC16 RP0 ; main.c:356      INC16 RP0
.org 0x1951
    OR R0,R1 ; main.c:357      OR R0,R1
.org 0x1953
    LDI16 RP0,0x0000 ; main.c:358      LDI16 RP0,0
.org 0x1957
    BEQ +2 ; main.c:359      BEQ +2
.org 0x1959
    INC16 RP0 ; main.c:360      INC16 RP0
.org 0x195B
    JR +4 ; main.c:361      JR L_35
.org 0x195D
    LDI16 RP0,0x0000 ; main.c:363      LDI16 RP0,0
.org 0x1961
    OR R0,R1 ; main.c:365      OR R0,R1
.org 0x1963
    BEQ +17 ; main.c:366      BEQ L_32
.org 0x1965
    CALL 0x2136 ; main.c:368      CALL c_636C69636B
.org 0x1968
    LD16 RP0,[0x88F7] ; main.c:369      LD16 RP0,[c_6576656E745F73657269616C]
.org 0x196C
    MOV16 RP2,RP0 ; main.c:370      MOV16 RP2,RP0
.org 0x196E
    INC16 RP0 ; main.c:371      INC16 RP0
.org 0x1970
    ST16 [0x88F7],RP0 ; main.c:372      ST16 [c_6576656E745F73657269616C+0],RP0
.org 0x1974
    MOV16 RP0,RP2 ; main.c:373      MOV16 RP0,RP2
.org 0x1976
    LDXI16 RP0,[RP3+2] ; main.c:376      LDXI16 RP0,[RP3+2]
.org 0x1979
    STXI16 [RP3+4],RP0 ; main.c:377      STXI16 [RP3+4],RP0
.org 0x197C
    LD R0,[0x8959] ; main.c:381      LD R0,[c_70656E64696E67]
.org 0x1980
    LDI R1,0x00 ; main.c:382      LDI R1,0
.org 0x1983
    OR R0,R1 ; main.c:383      OR R0,R1
.org 0x1985
    BEQ +3 ; main.c:384      BEQ L_37
.org 0x1987
    CALL 0x22EE ; main.c:386      CALL c_666C7573685F64616D616765
.org 0x198A
    JMP 0x1806 ; main.c:391      JMP L_9
.org 0x198D
    CALL 0x0FA0 ; main.c:395      CALL c_61686E385F617564696F5F73746F70
.org 0x1990
    CALL 0x0F91 ; main.c:396      CALL c_61686E385F746578745F7265736574
.org 0x1993
    LDI16 RP0,0x0000 ; main.c:397      LDI16 RP0,0x0000
.org 0x1997
    JR +4 ; main.c:398      JR L_1
.org 0x1999
    LDI16 RP0,0x0000 ; main.c:400      LDI16 RP0,0
.org 0x199D
    LDI16 RP1,0x000A ; main.c:402      LDI16 RP1,10
.org 0x19A1
    ADD16 RP3,RP1 ; main.c:403      ADD16 RP3,RP1
.org 0x19A3
    RET ; main.c:404      RET
.org 0x19A4
    HALT ; main.c:406      HALT
.org 0x19A5
    JR -3 ; main.c:407      JR __frame_fault
.org 0x19A7
    LDI16 RP0,0x8968 ; render.c:32      LDI16 RP0,c_6465736B746F705F637572736F72
.org 0x19AB
    LDI16 RP1,0x20CA ; render.c:33      LDI16 RP1,init_0
.org 0x19AF
    LDI16 RP2,0x0020 ; render.c:34      LDI16 RP2,32
.org 0x19B3
    PUSH16 RP3 ; render.c:35      PUSH16 RP3
.org 0x19B5
    LDX R6,[RP1] ; render.c:37      LDX R6,[RP1]
.org 0x19B7
    STX [RP0],R6 ; render.c:38      STX [RP0],R6
.org 0x19B9
    INC16 RP0 ; render.c:39      INC16 RP0
.org 0x19BB
    INC16 RP1 ; render.c:40      INC16 RP1
.org 0x19BD
    DEC16 RP2 ; render.c:41      DEC16 RP2
.org 0x19BF
    BNE -12 ; render.c:42      BNE L_1
.org 0x19C1
    POP16 RP3 ; render.c:43      POP16 RP3
.org 0x19C3
    RET ; render.c:44      RET
.org 0x19C4
    LDI16 RP1,0x0016 ; render.c:48      LDI16 RP1,22
.org 0x19C8
    SUB16 RP3,RP1 ; render.c:49      SUB16 RP3,RP1
.org 0x19CA
    LDI16 RP1,0xA000 ; render.c:50      LDI16 RP1,0xA000
.org 0x19CE
    CMP16 RP3,RP1 ; render.c:51      CMP16 RP3,RP1
.org 0x19D0
    BHS +3 ; render.c:52      BHS +3
.org 0x19D2
    JMP 0x20AC ; render.c:53      JMP __frame_fault
.org 0x19D5
    LDS16 RP0,[SP+10] ; render.c:54      LDS16 RP0,[SP+10]
.org 0x19D8
    STXI16 [RP3+0],RP0 ; render.c:55      STXI16 [RP3+0],RP0
.org 0x19DB
    LDS16 RP0,[SP+8] ; render.c:56      LDS16 RP0,[SP+8]
.org 0x19DE
    STXI16 [RP3+2],RP0 ; render.c:57      STXI16 [RP3+2],RP0
.org 0x19E1
    LDS16 RP0,[SP+6] ; render.c:58      LDS16 RP0,[SP+6]
.org 0x19E4
    STXI16 [RP3+4],RP0 ; render.c:59      STXI16 [RP3+4],RP0
.org 0x19E7
    LDS16 RP0,[SP+4] ; render.c:60      LDS16 RP0,[SP+4]
.org 0x19EA
    STXI [RP3+6],R0 ; render.c:61      STXI [RP3+6],R0
.org 0x19ED
    LDS16 RP0,[SP+2] ; render.c:62      LDS16 RP0,[SP+2]
.org 0x19F0
    STXI [RP3+7],R0 ; render.c:63      STXI [RP3+7],R0
.org 0x19F3
    LDXI16 RP0,[RP3+2] ; render.c:76      LDXI16 RP0,[RP3+2]
.org 0x19F6
    LDI16 RP1,0x0008 ; render.c:77      LDI16 RP1,0x0008
.org 0x19FA
    ADD16 RP0,RP1 ; render.c:78      ADD16 RP0,RP1
.org 0x19FC
    LD16 RP1,[0x8962] ; render.c:79      LD16 RP1,[c_637930]
.org 0x1A00
    CMP16 RP0,RP1 ; render.c:80      CMP16 RP0,RP1
.org 0x1A02
    BLE +31 ; render.c:81      BLE L_17
.org 0x1A04
    LDXI16 RP0,[RP3+2] ; render.c:83      LDXI16 RP0,[RP3+2]
.org 0x1A07
    LD16 RP1,[0x8966] ; render.c:84      LD16 RP1,[c_637931]
.org 0x1A0B
    CMP16 RP0,RP1 ; render.c:85      CMP16 RP0,RP1
.org 0x1A0D
    LDI16 RP0,0x0001 ; render.c:86      LDI16 RP0,1
.org 0x1A11
    BGE +4 ; render.c:87      BGE +4
.org 0x1A13
    LDI16 RP0,0x0000 ; render.c:88      LDI16 RP0,0
.org 0x1A17
    OR R0,R1 ; render.c:89      OR R0,R1
.org 0x1A19
    LDI16 RP0,0x0000 ; render.c:90      LDI16 RP0,0
.org 0x1A1D
    BEQ +2 ; render.c:91      BEQ +2
.org 0x1A1F
    INC16 RP0 ; render.c:92      INC16 RP0
.org 0x1A21
    JR +4 ; render.c:93      JR L_18
.org 0x1A23
    LDI16 RP0,0x0001 ; render.c:95      LDI16 RP0,1
.org 0x1A27
    OR R0,R1 ; render.c:97      OR R0,R1
.org 0x1A29
    BEQ +7 ; render.c:98      BEQ L_15
.org 0x1A2B
    LDI16 RP0,0x0000 ; render.c:100      LDI16 RP0,0
.org 0x1A2F
    JMP 0x1CAB ; render.c:101      JMP L_2
.org 0x1A32
    LDI16 RP0,0xF107 ; render.c:104      LDI16 RP0,0xF107
.org 0x1A36
    PUSH16 RP0 ; render.c:105      PUSH16 RP0
.org 0x1A38
    LDI16 RP0,0x0001 ; render.c:106      LDI16 RP0,0x0001
.org 0x1A3C
    LDI R1,0x00 ; render.c:107      LDI R1,0
.org 0x1A3F
    POP16 RP1 ; render.c:108      POP16 RP1
.org 0x1A41
    STX [RP1],R0 ; render.c:109      STX [RP1],R0
.org 0x1A43
    LDXI16 RP0,[RP3+4] ; render.c:112      LDXI16 RP0,[RP3+4]
.org 0x1A46
    LDX R0,[RP0] ; render.c:113      LDX R0,[RP0]
.org 0x1A48
    LDI R1,0x00 ; render.c:114      LDI R1,0
.org 0x1A4B
    OR R0,R1 ; render.c:115      OR R0,R1
.org 0x1A4D
    BEQ +31 ; render.c:116      BEQ L_23
.org 0x1A4F
    LDXI16 RP0,[RP3+0] ; render.c:118      LDXI16 RP0,[RP3+0]
.org 0x1A52
    LD16 RP1,[0x8964] ; render.c:119      LD16 RP1,[c_637831]
.org 0x1A56
    CMP16 RP0,RP1 ; render.c:120      CMP16 RP0,RP1
.org 0x1A58
    LDI16 RP0,0x0001 ; render.c:121      LDI16 RP0,1
.org 0x1A5C
    BLT +4 ; render.c:122      BLT +4
.org 0x1A5E
    LDI16 RP0,0x0000 ; render.c:123      LDI16 RP0,0
.org 0x1A62
    OR R0,R1 ; render.c:124      OR R0,R1
.org 0x1A64
    LDI16 RP0,0x0000 ; render.c:125      LDI16 RP0,0
.org 0x1A68
    BEQ +2 ; render.c:126      BEQ +2
.org 0x1A6A
    INC16 RP0 ; render.c:127      INC16 RP0
.org 0x1A6C
    JR +4 ; render.c:128      JR L_24
.org 0x1A6E
    LDI16 RP0,0x0000 ; render.c:130      LDI16 RP0,0
.org 0x1A72
    OR R0,R1 ; render.c:132      OR R0,R1
.org 0x1A74
    BNE +3 ; render.c:133      BNE +3
.org 0x1A76
    JMP 0x1CA7 ; render.c:134      JMP L_22
.org 0x1A79
    LDXI16 RP0,[RP3+4] ; render.c:136      LDXI16 RP0,[RP3+4]
.org 0x1A7C
    MOV16 RP2,RP0 ; render.c:137      MOV16 RP2,RP0
.org 0x1A7E
    INC16 RP0 ; render.c:138      INC16 RP0
.org 0x1A80
    STXI16 [RP3+4],RP0 ; render.c:139      STXI16 [RP3+4],RP0
.org 0x1A83
    MOV16 RP0,RP2 ; render.c:140      MOV16 RP0,RP2
.org 0x1A85
    LDX R0,[RP0] ; render.c:141      LDX R0,[RP0]
.org 0x1A87
    LDI R1,0x00 ; render.c:142      LDI R1,0
.org 0x1A8A
    LDI R1,0x00 ; render.c:143      LDI R1,0
.org 0x1A8D
    LDI R1,0x00 ; render.c:144      LDI R1,0
.org 0x1A90
    STXI [RP3+8],R0 ; render.c:145      STXI [RP3+8],R0
.org 0x1A93
    LDXI R0,[RP3+8] ; render.c:146      LDXI R0,[RP3+8]
.org 0x1A96
    LDI R1,0x00 ; render.c:147      LDI R1,0
.org 0x1A99
    LDI16 RP1,0x007F ; render.c:148      LDI16 RP1,0x007F
.org 0x1A9D
    CMP16 RP0,RP1 ; render.c:149      CMP16 RP0,RP1
.org 0x1A9F
    BLE +10 ; render.c:150      BLE L_26
.org 0x1AA1
    LDI16 RP0,0x003F ; render.c:152      LDI16 RP0,0x003F
.org 0x1AA5
    LDI R1,0x00 ; render.c:153      LDI R1,0
.org 0x1AA8
    STXI [RP3+8],R0 ; render.c:154      STXI [RP3+8],R0
.org 0x1AAB
    LDXI R0,[RP3+8] ; render.c:156      LDXI R0,[RP3+8]
.org 0x1AAE
    LDI R1,0x00 ; render.c:157      LDI R1,0
.org 0x1AB1
    SHL R0 ; render.c:158      SHL R0
.org 0x1AB3
    RCL R1 ; render.c:159      RCL R1
.org 0x1AB5
    SHL R0 ; render.c:160      SHL R0
.org 0x1AB7
    RCL R1 ; render.c:161      RCL R1
.org 0x1AB9
    SHL R0 ; render.c:162      SHL R0
.org 0x1ABB
    RCL R1 ; render.c:163      RCL R1
.org 0x1ABD
    STXI16 [RP3+14],RP0 ; render.c:164      STXI16 [RP3+14],RP0
.org 0x1AC0
    LDXI16 RP0,[RP3+0] ; render.c:166      LDXI16 RP0,[RP3+0]
.org 0x1AC3
    LDI16 RP1,0x0006 ; render.c:167      LDI16 RP1,0x0006
.org 0x1AC7
    ADD16 RP0,RP1 ; render.c:168      ADD16 RP0,RP1
.org 0x1AC9
    LD16 RP1,[0x8960] ; render.c:169      LD16 RP1,[c_637830]
.org 0x1ACD
    CMP16 RP0,RP1 ; render.c:170      CMP16 RP0,RP1
.org 0x1ACF
    BGT +3 ; render.c:171      BGT +3
.org 0x1AD1
    JMP 0x1C98 ; render.c:172      JMP L_28
.org 0x1AD4
    LDI16 RP0,0x0000 ; render.c:173      LDI16 RP0,0x0000
.org 0x1AD8
    LDI R1,0x00 ; render.c:174      LDI R1,0
.org 0x1ADB
    STXI [RP3+10],R0 ; render.c:175      STXI [RP3+10],R0
.org 0x1ADE
    LDXI R0,[RP3+10] ; render.c:177      LDXI R0,[RP3+10]
.org 0x1AE1
    LDI R1,0x00 ; render.c:178      LDI R1,0
.org 0x1AE4
    LDI16 RP1,0x0008 ; render.c:179      LDI16 RP1,0x0008
.org 0x1AE8
    CMP16 RP0,RP1 ; render.c:180      CMP16 RP0,RP1
.org 0x1AEA
    BLT +3 ; render.c:181      BLT +3
.org 0x1AEC
    JMP 0x1C98 ; render.c:182      JMP L_34
.org 0x1AEF
    LDXI16 RP0,[RP3+2] ; render.c:184      LDXI16 RP0,[RP3+2]
.org 0x1AF2
    LDXI R2,[RP3+10] ; render.c:185      LDXI R2,[RP3+10]
.org 0x1AF5
    LDI R3,0x00 ; render.c:186      LDI R3,0
.org 0x1AF8
    ADD16 RP0,RP1 ; render.c:187      ADD16 RP0,RP1
.org 0x1AFA
    STXI16 [RP3+20],RP0 ; render.c:188      STXI16 [RP3+20],RP0
.org 0x1AFD
    LDXI16 RP0,[RP3+20] ; render.c:189      LDXI16 RP0,[RP3+20]
.org 0x1B00
    LD16 RP1,[0x8962] ; render.c:190      LD16 RP1,[c_637930]
.org 0x1B04
    CMP16 RP0,RP1 ; render.c:191      CMP16 RP0,RP1
.org 0x1B06
    BLT +31 ; render.c:192      BLT L_38
.org 0x1B08
    LDXI16 RP0,[RP3+20] ; render.c:194      LDXI16 RP0,[RP3+20]
.org 0x1B0B
    LD16 RP1,[0x8966] ; render.c:195      LD16 RP1,[c_637931]
.org 0x1B0F
    CMP16 RP0,RP1 ; render.c:196      CMP16 RP0,RP1
.org 0x1B11
    LDI16 RP0,0x0001 ; render.c:197      LDI16 RP0,1
.org 0x1B15
    BGE +4 ; render.c:198      BGE +4
.org 0x1B17
    LDI16 RP0,0x0000 ; render.c:199      LDI16 RP0,0
.org 0x1B1B
    OR R0,R1 ; render.c:200      OR R0,R1
.org 0x1B1D
    LDI16 RP0,0x0000 ; render.c:201      LDI16 RP0,0
.org 0x1B21
    BEQ +2 ; render.c:202      BEQ +2
.org 0x1B23
    INC16 RP0 ; render.c:203      INC16 RP0
.org 0x1B25
    JR +4 ; render.c:204      JR L_39
.org 0x1B27
    LDI16 RP0,0x0001 ; render.c:206      LDI16 RP0,1
.org 0x1B2B
    OR R0,R1 ; render.c:208      OR R0,R1
.org 0x1B2D
    BEQ +3 ; render.c:209      BEQ L_36
.org 0x1B2F
    JMP 0x1C83 ; render.c:211      JMP L_33
.org 0x1B32
    LDI16 RP0,0x83A1 ; render.c:214      LDI16 RP0,c_666F6E74
.org 0x1B36
    PUSH16 RP0 ; render.c:215      PUSH16 RP0
.org 0x1B38
    LDXI16 RP0,[RP3+14] ; render.c:216      LDXI16 RP0,[RP3+14]
.org 0x1B3B
    LDXI R2,[RP3+10] ; render.c:217      LDXI R2,[RP3+10]
.org 0x1B3E
    LDI R3,0x00 ; render.c:218      LDI R3,0
.org 0x1B41
    ADD16 RP0,RP1 ; render.c:219      ADD16 RP0,RP1
.org 0x1B43
    MOV16 RP1,RP0 ; render.c:220      MOV16 RP1,RP0
.org 0x1B45
    POP16 RP0 ; render.c:221      POP16 RP0
.org 0x1B47
    ADD16 RP0,RP1 ; render.c:222      ADD16 RP0,RP1
.org 0x1B49
    LDX R0,[RP0] ; render.c:223      LDX R0,[RP0]
.org 0x1B4B
    LDI R1,0x00 ; render.c:224      LDI R1,0
.org 0x1B4E
    LDI R1,0x00 ; render.c:225      LDI R1,0
.org 0x1B51
    STXI [RP3+9],R0 ; render.c:226      STXI [RP3+9],R0
.org 0x1B54
    LDXI16 RP0,[RP3+20] ; render.c:227      LDXI16 RP0,[RP3+20]
.org 0x1B57
    LDI16 RP1,0x00A0 ; render.c:228      LDI16 RP1,0x00A0
.org 0x1B5B
    CALL 0x20AF ; render.c:229      CALL __mul
.org 0x1B5E
    PUSH16 RP0 ; render.c:230      PUSH16 RP0
.org 0x1B60
    LDXI16 RP0,[RP3+0] ; render.c:231      LDXI16 RP0,[RP3+0]
.org 0x1B63
    SAR R1 ; render.c:232      SAR R1
.org 0x1B65
    RCR R0 ; render.c:233      RCR R0
.org 0x1B67
    MOV16 RP1,RP0 ; render.c:234      MOV16 RP1,RP0
.org 0x1B69
    POP16 RP0 ; render.c:235      POP16 RP0
.org 0x1B6B
    ADD16 RP0,RP1 ; render.c:236      ADD16 RP0,RP1
.org 0x1B6D
    STXI16 [RP3+16],RP0 ; render.c:237      STXI16 [RP3+16],RP0
.org 0x1B70
    LDI16 RP0,0x0000 ; render.c:239      LDI16 RP0,0x0000
.org 0x1B74
    LDI R1,0x00 ; render.c:240      LDI R1,0
.org 0x1B77
    STXI [RP3+13],R0 ; render.c:241      STXI [RP3+13],R0
.org 0x1B7A
    LDXI R0,[RP3+13] ; render.c:243      LDXI R0,[RP3+13]
.org 0x1B7D
    LDI R1,0x00 ; render.c:244      LDI R1,0
.org 0x1B80
    LDI16 RP1,0x0003 ; render.c:245      LDI16 RP1,0x0003
.org 0x1B84
    CMP16 RP0,RP1 ; render.c:246      CMP16 RP0,RP1
.org 0x1B86
    BLT +3 ; render.c:247      BLT +3
.org 0x1B88
    JMP 0x1C83 ; render.c:248      JMP L_43
.org 0x1B8B
    LDXI16 RP0,[RP3+0] ; render.c:249      LDXI16 RP0,[RP3+0]
.org 0x1B8E
    PUSH16 RP0 ; render.c:250      PUSH16 RP0
.org 0x1B90
    LDXI R0,[RP3+13] ; render.c:251      LDXI R0,[RP3+13]
.org 0x1B93
    LDI R1,0x00 ; render.c:252      LDI R1,0
.org 0x1B96
    SHL R0 ; render.c:253      SHL R0
.org 0x1B98
    RCL R1 ; render.c:254      RCL R1
.org 0x1B9A
    MOV16 RP1,RP0 ; render.c:255      MOV16 RP1,RP0
.org 0x1B9C
    POP16 RP0 ; render.c:256      POP16 RP0
.org 0x1B9E
    ADD16 RP0,RP1 ; render.c:257      ADD16 RP0,RP1
.org 0x1BA0
    STXI16 [RP3+18],RP0 ; render.c:258      STXI16 [RP3+18],RP0
.org 0x1BA3
    LDXI16 RP0,[RP3+18] ; render.c:259      LDXI16 RP0,[RP3+18]
.org 0x1BA6
    LD16 RP1,[0x8960] ; render.c:260      LD16 RP1,[c_637830]
.org 0x1BAA
    CMP16 RP0,RP1 ; render.c:261      CMP16 RP0,RP1
.org 0x1BAC
    BLT +31 ; render.c:262      BLT L_47
.org 0x1BAE
    LDXI16 RP0,[RP3+18] ; render.c:264      LDXI16 RP0,[RP3+18]
.org 0x1BB1
    LD16 RP1,[0x8964] ; render.c:265      LD16 RP1,[c_637831]
.org 0x1BB5
    CMP16 RP0,RP1 ; render.c:266      CMP16 RP0,RP1
.org 0x1BB7
    LDI16 RP0,0x0001 ; render.c:267      LDI16 RP0,1
.org 0x1BBB
    BLT +4 ; render.c:268      BLT +4
.org 0x1BBD
    LDI16 RP0,0x0000 ; render.c:269      LDI16 RP0,0
.org 0x1BC1
    OR R0,R1 ; render.c:270      OR R0,R1
.org 0x1BC3
    LDI16 RP0,0x0000 ; render.c:271      LDI16 RP0,0
.org 0x1BC7
    BEQ +2 ; render.c:272      BEQ +2
.org 0x1BC9
    INC16 RP0 ; render.c:273      INC16 RP0
.org 0x1BCB
    JR +4 ; render.c:274      JR L_48
.org 0x1BCD
    LDI16 RP0,0x0000 ; render.c:276      LDI16 RP0,0
.org 0x1BD1
    OR R0,R1 ; render.c:278      OR R0,R1
.org 0x1BD3
    BNE +3 ; render.c:279      BNE +3
.org 0x1BD5
    JMP 0x1C5A ; render.c:280      JMP L_45
.org 0x1BD8
    LDXI R0,[RP3+9] ; render.c:282      LDXI R0,[RP3+9]
.org 0x1BDB
    LDI R1,0x00 ; render.c:283      LDI R1,0
.org 0x1BDE
    ANDI R0,0x40 ; render.c:284      ANDI R0,64
.org 0x1BE1
    LDI R1,0x00 ; render.c:285      LDI R1,0
.org 0x1BE4
    OR R0,R1 ; render.c:286      OR R0,R1
.org 0x1BE6
    BEQ +8 ; render.c:287      BEQ L_50
.org 0x1BE8
    LDXI R0,[RP3+6] ; render.c:289      LDXI R0,[RP3+6]
.org 0x1BEB
    LDI R1,0x00 ; render.c:290      LDI R1,0
.org 0x1BEE
    JR +6 ; render.c:291      JR L_51
.org 0x1BF0
    LDXI R0,[RP3+7] ; render.c:293      LDXI R0,[RP3+7]
.org 0x1BF3
    LDI R1,0x00 ; render.c:294      LDI R1,0
.org 0x1BF6
    LDI R1,0x00 ; render.c:296      LDI R1,0
.org 0x1BF9
    STXI [RP3+11],R0 ; render.c:297      STXI [RP3+11],R0
.org 0x1BFC
    LDXI R0,[RP3+9] ; render.c:298      LDXI R0,[RP3+9]
.org 0x1BFF
    LDI R1,0x00 ; render.c:299      LDI R1,0
.org 0x1C02
    ANDI R0,0x20 ; render.c:300      ANDI R0,32
.org 0x1C05
    LDI R1,0x00 ; render.c:301      LDI R1,0
.org 0x1C08
    OR R0,R1 ; render.c:302      OR R0,R1
.org 0x1C0A
    BEQ +8 ; render.c:303      BEQ L_52
.org 0x1C0C
    LDXI R0,[RP3+6] ; render.c:305      LDXI R0,[RP3+6]
.org 0x1C0F
    LDI R1,0x00 ; render.c:306      LDI R1,0
.org 0x1C12
    JR +6 ; render.c:307      JR L_53
.org 0x1C14
    LDXI R0,[RP3+7] ; render.c:309      LDXI R0,[RP3+7]
.org 0x1C17
    LDI R1,0x00 ; render.c:310      LDI R1,0
.org 0x1C1A
    LDI R1,0x00 ; render.c:312      LDI R1,0
.org 0x1C1D
    STXI [RP3+12],R0 ; render.c:313      STXI [RP3+12],R0
.org 0x1C20
    LDXI16 RP0,[RP3+16] ; render.c:314      LDXI16 RP0,[RP3+16]
.org 0x1C23
    LDXI R2,[RP3+13] ; render.c:315      LDXI R2,[RP3+13]
.org 0x1C26
    LDI R3,0x00 ; render.c:316      LDI R3,0
.org 0x1C29
    ADD16 RP0,RP1 ; render.c:317      ADD16 RP0,RP1
.org 0x1C2B
    PUSH16 RP0 ; render.c:318      PUSH16 RP0
.org 0x1C2D
    CALL 0x2062 ; render.c:319      CALL fn_address_104
.org 0x1C30
    ADJSP +2 ; render.c:320      ADJSP +2
.org 0x1C32
    LDI16 RP0,0xF106 ; render.c:321      LDI16 RP0,0xF106
.org 0x1C36
    PUSH16 RP0 ; render.c:322      PUSH16 RP0
.org 0x1C38
    LDXI R0,[RP3+11] ; render.c:323      LDXI R0,[RP3+11]
.org 0x1C3B
    LDI R1,0x00 ; render.c:324      LDI R1,0
.org 0x1C3E
    LDI R2,0x04 ; render.c:325      LDI R2,4
.org 0x1C41
    SHL R0 ; render.c:327      SHL R0
.org 0x1C43
    RCL R1 ; render.c:328      RCL R1
.org 0x1C45
    DEC R2 ; render.c:329      DEC R2
.org 0x1C47
    BNE -8 ; render.c:330      BNE L_54
.org 0x1C49
    LDXI R2,[RP3+12] ; render.c:331      LDXI R2,[RP3+12]
.org 0x1C4C
    LDI R3,0x00 ; render.c:332      LDI R3,0
.org 0x1C4F
    OR R0,R2 ; render.c:333      OR R0,R2
.org 0x1C51
    OR R1,R3 ; render.c:334      OR R1,R3
.org 0x1C53
    LDI R1,0x00 ; render.c:335      LDI R1,0
.org 0x1C56
    POP16 RP1 ; render.c:336      POP16 RP1
.org 0x1C58
    STX [RP1],R0 ; render.c:337      STX [RP1],R0
.org 0x1C5A
    LDXI R0,[RP3+9] ; render.c:341      LDXI R0,[RP3+9]
.org 0x1C5D
    LDI R1,0x00 ; render.c:342      LDI R1,0
.org 0x1C60
    SHL R0 ; render.c:343      SHL R0
.org 0x1C62
    RCL R1 ; render.c:344      RCL R1
.org 0x1C64
    SHL R0 ; render.c:345      SHL R0
.org 0x1C66
    RCL R1 ; render.c:346      RCL R1
.org 0x1C68
    LDI R1,0x00 ; render.c:347      LDI R1,0
.org 0x1C6B
    STXI [RP3+9],R0 ; render.c:348      STXI [RP3+9],R0
.org 0x1C6E
    LDXI R0,[RP3+13] ; render.c:352      LDXI R0,[RP3+13]
.org 0x1C71
    LDI R1,0x00 ; render.c:353      LDI R1,0
.org 0x1C74
    MOV16 RP2,RP0 ; render.c:354      MOV16 RP2,RP0
.org 0x1C76
    INC16 RP0 ; render.c:355      INC16 RP0
.org 0x1C78
    LDI R1,0x00 ; render.c:356      LDI R1,0
.org 0x1C7B
    STXI [RP3+13],R0 ; render.c:357      STXI [RP3+13],R0
.org 0x1C7E
    MOV16 RP0,RP2 ; render.c:358      MOV16 RP0,RP2
.org 0x1C80
    JMP 0x1B7A ; render.c:359      JMP L_41
.org 0x1C83
    LDXI R0,[RP3+10] ; render.c:365      LDXI R0,[RP3+10]
.org 0x1C86
    LDI R1,0x00 ; render.c:366      LDI R1,0
.org 0x1C89
    MOV16 RP2,RP0 ; render.c:367      MOV16 RP2,RP0
.org 0x1C8B
    INC16 RP0 ; render.c:368      INC16 RP0
.org 0x1C8D
    LDI R1,0x00 ; render.c:369      LDI R1,0
.org 0x1C90
    STXI [RP3+10],R0 ; render.c:370      STXI [RP3+10],R0
.org 0x1C93
    MOV16 RP0,RP2 ; render.c:371      MOV16 RP0,RP2
.org 0x1C95
    JMP 0x1ADE ; render.c:372      JMP L_32
.org 0x1C98
    LDXI16 RP0,[RP3+0] ; render.c:378      LDXI16 RP0,[RP3+0]
.org 0x1C9B
    LDI16 RP1,0x0006 ; render.c:379      LDI16 RP1,0x0006
.org 0x1C9F
    ADD16 RP0,RP1 ; render.c:380      ADD16 RP0,RP1
.org 0x1CA1
    STXI16 [RP3+0],RP0 ; render.c:381      STXI16 [RP3+0],RP0
.org 0x1CA4
    JMP 0x1A43 ; render.c:385      JMP L_20
.org 0x1CA7
    LDI16 RP0,0x0000 ; render.c:389      LDI16 RP0,0
.org 0x1CAB
    LDI16 RP1,0x0016 ; render.c:391      LDI16 RP1,22
.org 0x1CAF
    ADD16 RP3,RP1 ; render.c:392      ADD16 RP3,RP1
.org 0x1CB1
    RET ; render.c:393      RET
.org 0x1CB2
    LDI16 RP1,0x0022 ; render.c:397      LDI16 RP1,34
.org 0x1CB6
    SUB16 RP3,RP1 ; render.c:398      SUB16 RP3,RP1
.org 0x1CB8
    LDI16 RP1,0xA000 ; render.c:399      LDI16 RP1,0xA000
.org 0x1CBC
    CMP16 RP3,RP1 ; render.c:400      CMP16 RP3,RP1
.org 0x1CBE
    BHS +3 ; render.c:401      BHS +3
.org 0x1CC0
    JMP 0x20AC ; render.c:402      JMP __frame_fault
.org 0x1CC3
    LDS16 RP0,[SP+10] ; render.c:403      LDS16 RP0,[SP+10]
.org 0x1CC6
    STXI16 [RP3+0],RP0 ; render.c:404      STXI16 [RP3+0],RP0
.org 0x1CC9
    LDS16 RP0,[SP+8] ; render.c:405      LDS16 RP0,[SP+8]
.org 0x1CCC
    STXI16 [RP3+2],RP0 ; render.c:406      STXI16 [RP3+2],RP0
.org 0x1CCF
    LDS16 RP0,[SP+6] ; render.c:407      LDS16 RP0,[SP+6]
.org 0x1CD2
    STXI16 [RP3+4],RP0 ; render.c:408      STXI16 [RP3+4],RP0
.org 0x1CD5
    LDS16 RP0,[SP+4] ; render.c:409      LDS16 RP0,[SP+4]
.org 0x1CD8
    STXI16 [RP3+6],RP0 ; render.c:410      STXI16 [RP3+6],RP0
.org 0x1CDB
    LDS16 RP0,[SP+2] ; render.c:411      LDS16 RP0,[SP+2]
.org 0x1CDE
    STXI [RP3+8],R0 ; render.c:412      STXI [RP3+8],R0
.org 0x1CE1
    LDI16 RP0,0x0000 ; render.c:417      LDI16 RP0,0x0000
.org 0x1CE5
    LDI R1,0x00 ; render.c:418      LDI R1,0
.org 0x1CE8
    STXI [RP3+33],R0 ; render.c:419      STXI [RP3+33],R0
.org 0x1CEB
    LDXI R0,[RP3+33] ; render.c:421      LDXI R0,[RP3+33]
.org 0x1CEE
    LDI R1,0x00 ; render.c:422      LDI R1,0
.org 0x1CF1
    LDI16 RP1,0x0017 ; render.c:423      LDI16 RP1,0x0017
.org 0x1CF5
    CMP16 RP0,RP1 ; render.c:424      CMP16 RP0,RP1
.org 0x1CF7
    BGE +28 ; render.c:425      BGE L_64
.org 0x1CF9
    LDXI16 RP0,[RP3+6] ; render.c:427      LDXI16 RP0,[RP3+6]
.org 0x1CFC
    LDXI R2,[RP3+33] ; render.c:428      LDXI R2,[RP3+33]
.org 0x1CFF
    LDI R3,0x00 ; render.c:429      LDI R3,0
.org 0x1D02
    ADD16 RP0,RP1 ; render.c:430      ADD16 RP0,RP1
.org 0x1D04
    LDX R0,[RP0] ; render.c:431      LDX R0,[RP0]
.org 0x1D06
    LDI R1,0x00 ; render.c:432      LDI R1,0
.org 0x1D09
    OR R0,R1 ; render.c:433      OR R0,R1
.org 0x1D0B
    LDI16 RP0,0x0000 ; render.c:434      LDI16 RP0,0
.org 0x1D0F
    BEQ +2 ; render.c:435      BEQ +2
.org 0x1D11
    INC16 RP0 ; render.c:436      INC16 RP0
.org 0x1D13
    JR +4 ; render.c:437      JR L_65
.org 0x1D15
    LDI16 RP0,0x0000 ; render.c:439      LDI16 RP0,0
.org 0x1D19
    OR R0,R1 ; render.c:441      OR R0,R1
.org 0x1D1B
    BEQ +59 ; render.c:442      BEQ L_63
.org 0x1D1D
    LDI16 RP0,0x0009 ; render.c:444      LDI16 RP0,9
.org 0x1D21
    ADD16 RP0,RP3 ; render.c:445      ADD16 RP0,RP3
.org 0x1D23
    LDXI R2,[RP3+33] ; render.c:446      LDXI R2,[RP3+33]
.org 0x1D26
    LDI R3,0x00 ; render.c:447      LDI R3,0
.org 0x1D29
    ADD16 RP0,RP1 ; render.c:448      ADD16 RP0,RP1
.org 0x1D2B
    PUSH16 RP0 ; render.c:449      PUSH16 RP0
.org 0x1D2D
    LDXI16 RP0,[RP3+6] ; render.c:450      LDXI16 RP0,[RP3+6]
.org 0x1D30
    LDXI R2,[RP3+33] ; render.c:451      LDXI R2,[RP3+33]
.org 0x1D33
    LDI R3,0x00 ; render.c:452      LDI R3,0
.org 0x1D36
    ADD16 RP0,RP1 ; render.c:453      ADD16 RP0,RP1
.org 0x1D38
    LDX R0,[RP0] ; render.c:454      LDX R0,[RP0]
.org 0x1D3A
    LDI R1,0x00 ; render.c:455      LDI R1,0
.org 0x1D3D
    LDI R1,0x00 ; render.c:456      LDI R1,0
.org 0x1D40
    POP16 RP1 ; render.c:457      POP16 RP1
.org 0x1D42
    STX [RP1],R0 ; render.c:458      STX [RP1],R0
.org 0x1D44
    LDXI R0,[RP3+33] ; render.c:460      LDXI R0,[RP3+33]
.org 0x1D47
    LDI R1,0x00 ; render.c:461      LDI R1,0
.org 0x1D4A
    MOV16 RP2,RP0 ; render.c:462      MOV16 RP2,RP0
.org 0x1D4C
    INC16 RP0 ; render.c:463      INC16 RP0
.org 0x1D4E
    LDI R1,0x00 ; render.c:464      LDI R1,0
.org 0x1D51
    STXI [RP3+33],R0 ; render.c:465      STXI [RP3+33],R0
.org 0x1D54
    MOV16 RP0,RP2 ; render.c:466      MOV16 RP0,RP2
.org 0x1D56
    JR -109 ; render.c:467      JR L_61
.org 0x1D58
    LDI16 RP0,0x0009 ; render.c:470      LDI16 RP0,9
.org 0x1D5C
    ADD16 RP0,RP3 ; render.c:471      ADD16 RP0,RP3
.org 0x1D5E
    LDXI R2,[RP3+33] ; render.c:472      LDXI R2,[RP3+33]
.org 0x1D61
    LDI R3,0x00 ; render.c:473      LDI R3,0
.org 0x1D64
    ADD16 RP0,RP1 ; render.c:474      ADD16 RP0,RP1
.org 0x1D66
    PUSH16 RP0 ; render.c:475      PUSH16 RP0
.org 0x1D68
    LDI16 RP0,0x0000 ; render.c:476      LDI16 RP0,0x0000
.org 0x1D6C
    LDI R1,0x00 ; render.c:477      LDI R1,0
.org 0x1D6F
    POP16 RP1 ; render.c:478      POP16 RP1
.org 0x1D71
    STX [RP1],R0 ; render.c:479      STX [RP1],R0
.org 0x1D73
    LDXI16 RP0,[RP3+0] ; render.c:481      LDXI16 RP0,[RP3+0]
.org 0x1D76
    PUSH16 RP0 ; render.c:482      PUSH16 RP0
.org 0x1D78
    LDXI16 RP0,[RP3+2] ; render.c:483      LDXI16 RP0,[RP3+2]
.org 0x1D7B
    PUSH16 RP0 ; render.c:484      PUSH16 RP0
.org 0x1D7D
    LDXI16 RP0,[RP3+4] ; render.c:485      LDXI16 RP0,[RP3+4]
.org 0x1D80
    PUSH16 RP0 ; render.c:486      PUSH16 RP0
.org 0x1D82
    LDI16 RP0,0x000F ; render.c:487      LDI16 RP0,0x000F
.org 0x1D86
    PUSH16 RP0 ; render.c:488      PUSH16 RP0
.org 0x1D88
    LDI16 RP0,0x0000 ; render.c:489      LDI16 RP0,0x0000
.org 0x1D8C
    LDI R1,0x00 ; render.c:490      LDI R1,0
.org 0x1D8F
    PUSH16 RP0 ; render.c:491      PUSH16 RP0
.org 0x1D91
    CALL 0x217C ; render.c:492      CALL c_626576656C
.org 0x1D94
    ADJSP +10 ; render.c:493      ADJSP +10
.org 0x1D96
    LDXI R0,[RP3+8] ; render.c:494      LDXI R0,[RP3+8]
.org 0x1D99
    LDI R1,0x00 ; render.c:495      LDI R1,0
.org 0x1D9C
    OR R0,R1 ; render.c:496      OR R0,R1
.org 0x1D9E
    BEQ +49 ; render.c:497      BEQ L_66
.org 0x1DA0
    LDXI16 RP0,[RP3+0] ; render.c:499      LDXI16 RP0,[RP3+0]
.org 0x1DA3
    INC16 RP0 ; render.c:500      INC16 RP0
.org 0x1DA5
    INC16 RP0 ; render.c:501      INC16 RP0
.org 0x1DA7
    PUSH16 RP0 ; render.c:502      PUSH16 RP0
.org 0x1DA9
    LDXI16 RP0,[RP3+2] ; render.c:503      LDXI16 RP0,[RP3+2]
.org 0x1DAC
    INC16 RP0 ; render.c:504      INC16 RP0
.org 0x1DAE
    INC16 RP0 ; render.c:505      INC16 RP0
.org 0x1DB0
    PUSH16 RP0 ; render.c:506      PUSH16 RP0
.org 0x1DB2
    LDXI16 RP0,[RP3+4] ; render.c:507      LDXI16 RP0,[RP3+4]
.org 0x1DB5
    LDI16 RP1,0x0004 ; render.c:508      LDI16 RP1,0x0004
.org 0x1DB9
    SUB16 RP0,RP1 ; render.c:509      SUB16 RP0,RP1
.org 0x1DBB
    PUSH16 RP0 ; render.c:510      PUSH16 RP0
.org 0x1DBD
    LDI16 RP0,0x000B ; render.c:511      LDI16 RP0,0x000B
.org 0x1DC1
    PUSH16 RP0 ; render.c:512      PUSH16 RP0
.org 0x1DC3
    LDI16 RP0,0x0006 ; render.c:513      LDI16 RP0,0x0006
.org 0x1DC7
    LDI R1,0x00 ; render.c:514      LDI R1,0
.org 0x1DCA
    PUSH16 RP0 ; render.c:515      PUSH16 RP0
.org 0x1DCC
    CALL 0x2172 ; render.c:516      CALL c_6672616D65
.org 0x1DCF
    ADJSP +10 ; render.c:517      ADJSP +10
.org 0x1DD1
    LDXI16 RP0,[RP3+0] ; render.c:519      LDXI16 RP0,[RP3+0]
.org 0x1DD4
    LDI16 RP1,0x0006 ; render.c:520      LDI16 RP1,0x0006
.org 0x1DD8
    ADD16 RP0,RP1 ; render.c:521      ADD16 RP0,RP1
.org 0x1DDA
    PUSH16 RP0 ; render.c:522      PUSH16 RP0
.org 0x1DDC
    LDXI16 RP0,[RP3+2] ; render.c:523      LDXI16 RP0,[RP3+2]
.org 0x1DDF
    LDI16 RP1,0x0004 ; render.c:524      LDI16 RP1,0x0004
.org 0x1DE3
    ADD16 RP0,RP1 ; render.c:525      ADD16 RP0,RP1
.org 0x1DE5
    PUSH16 RP0 ; render.c:526      PUSH16 RP0
.org 0x1DE7
    LDI16 RP0,0x0009 ; render.c:527      LDI16 RP0,9
.org 0x1DEB
    ADD16 RP0,RP3 ; render.c:528      ADD16 RP0,RP3
.org 0x1DED
    PUSH16 RP0 ; render.c:529      PUSH16 RP0
.org 0x1DEF
    LDI16 RP0,0x000A ; render.c:530      LDI16 RP0,0x000A
.org 0x1DF3
    LDI R1,0x00 ; render.c:531      LDI R1,0
.org 0x1DF6
    PUSH16 RP0 ; render.c:532      PUSH16 RP0
.org 0x1DF8
    LDI16 RP0,0x0002 ; render.c:533      LDI16 RP0,0x0002
.org 0x1DFC
    LDI R1,0x00 ; render.c:534      LDI R1,0
.org 0x1DFF
    PUSH16 RP0 ; render.c:535      PUSH16 RP0
.org 0x1E01
    CALL 0x19C4 ; render.c:536      CALL c_6C6162656C
.org 0x1E04
    ADJSP +10 ; render.c:537      ADJSP +10
.org 0x1E06
    LDI16 RP0,0x0000 ; render.c:539      LDI16 RP0,0
.org 0x1E0A
    LDI16 RP1,0x0022 ; render.c:541      LDI16 RP1,34
.org 0x1E0E
    ADD16 RP3,RP1 ; render.c:542      ADD16 RP3,RP1
.org 0x1E10
    RET ; render.c:543      RET
.org 0x1E11
    LDI16 RP1,0x0022 ; render.c:547      LDI16 RP1,34
.org 0x1E15
    SUB16 RP3,RP1 ; render.c:548      SUB16 RP3,RP1
.org 0x1E17
    LDI16 RP1,0xA000 ; render.c:549      LDI16 RP1,0xA000
.org 0x1E1B
    CMP16 RP3,RP1 ; render.c:550      CMP16 RP3,RP1
.org 0x1E1D
    BHS +3 ; render.c:551      BHS +3
.org 0x1E1F
    JMP 0x20AC ; render.c:552      JMP __frame_fault
.org 0x1E22
    LDS16 RP0,[SP+12] ; render.c:553      LDS16 RP0,[SP+12]
.org 0x1E25
    STXI16 [RP3+0],RP0 ; render.c:554      STXI16 [RP3+0],RP0
.org 0x1E28
    LDS16 RP0,[SP+10] ; render.c:555      LDS16 RP0,[SP+10]
.org 0x1E2B
    STXI16 [RP3+2],RP0 ; render.c:556      STXI16 [RP3+2],RP0
.org 0x1E2E
    LDS16 RP0,[SP+8] ; render.c:557      LDS16 RP0,[SP+8]
.org 0x1E31
    STXI16 [RP3+4],RP0 ; render.c:558      STXI16 [RP3+4],RP0
.org 0x1E34
    LDS16 RP0,[SP+6] ; render.c:559      LDS16 RP0,[SP+6]
.org 0x1E37
    STXI [RP3+6],R0 ; render.c:560      STXI [RP3+6],R0
.org 0x1E3A
    LDS16 RP0,[SP+4] ; render.c:561      LDS16 RP0,[SP+4]
.org 0x1E3D
    STXI [RP3+7],R0 ; render.c:562      STXI [RP3+7],R0
.org 0x1E40
    LDS16 RP0,[SP+2] ; render.c:563      LDS16 RP0,[SP+2]
.org 0x1E43
    STXI [RP3+8],R0 ; render.c:564      STXI [RP3+8],R0
.org 0x1E46
    LDI16 RP0,0x0000 ; render.c:569      LDI16 RP0,0x0000
.org 0x1E4A
    LDI R1,0x00 ; render.c:570      LDI R1,0
.org 0x1E4D
    STXI [RP3+33],R0 ; render.c:571      STXI [RP3+33],R0
.org 0x1E50
    LDXI R0,[RP3+33] ; render.c:573      LDXI R0,[RP3+33]
.org 0x1E53
    LDI R1,0x00 ; render.c:574      LDI R1,0
.org 0x1E56
    LDI16 RP1,0x0017 ; render.c:575      LDI16 RP1,0x0017
.org 0x1E5A
    CMP16 RP0,RP1 ; render.c:576      CMP16 RP0,RP1
.org 0x1E5C
    BGE +28 ; render.c:577      BGE L_77
.org 0x1E5E
    LDXI16 RP0,[RP3+4] ; render.c:579      LDXI16 RP0,[RP3+4]
.org 0x1E61
    LDXI R2,[RP3+33] ; render.c:580      LDXI R2,[RP3+33]
.org 0x1E64
    LDI R3,0x00 ; render.c:581      LDI R3,0
.org 0x1E67
    ADD16 RP0,RP1 ; render.c:582      ADD16 RP0,RP1
.org 0x1E69
    LDX R0,[RP0] ; render.c:583      LDX R0,[RP0]
.org 0x1E6B
    LDI R1,0x00 ; render.c:584      LDI R1,0
.org 0x1E6E
    OR R0,R1 ; render.c:585      OR R0,R1
.org 0x1E70
    LDI16 RP0,0x0000 ; render.c:586      LDI16 RP0,0
.org 0x1E74
    BEQ +2 ; render.c:587      BEQ +2
.org 0x1E76
    INC16 RP0 ; render.c:588      INC16 RP0
.org 0x1E78
    JR +4 ; render.c:589      JR L_78
.org 0x1E7A
    LDI16 RP0,0x0000 ; render.c:591      LDI16 RP0,0
.org 0x1E7E
    OR R0,R1 ; render.c:593      OR R0,R1
.org 0x1E80
    BEQ +59 ; render.c:594      BEQ L_76
.org 0x1E82
    LDI16 RP0,0x0009 ; render.c:596      LDI16 RP0,9
.org 0x1E86
    ADD16 RP0,RP3 ; render.c:597      ADD16 RP0,RP3
.org 0x1E88
    LDXI R2,[RP3+33] ; render.c:598      LDXI R2,[RP3+33]
.org 0x1E8B
    LDI R3,0x00 ; render.c:599      LDI R3,0
.org 0x1E8E
    ADD16 RP0,RP1 ; render.c:600      ADD16 RP0,RP1
.org 0x1E90
    PUSH16 RP0 ; render.c:601      PUSH16 RP0
.org 0x1E92
    LDXI16 RP0,[RP3+4] ; render.c:602      LDXI16 RP0,[RP3+4]
.org 0x1E95
    LDXI R2,[RP3+33] ; render.c:603      LDXI R2,[RP3+33]
.org 0x1E98
    LDI R3,0x00 ; render.c:604      LDI R3,0
.org 0x1E9B
    ADD16 RP0,RP1 ; render.c:605      ADD16 RP0,RP1
.org 0x1E9D
    LDX R0,[RP0] ; render.c:606      LDX R0,[RP0]
.org 0x1E9F
    LDI R1,0x00 ; render.c:607      LDI R1,0
.org 0x1EA2
    LDI R1,0x00 ; render.c:608      LDI R1,0
.org 0x1EA5
    POP16 RP1 ; render.c:609      POP16 RP1
.org 0x1EA7
    STX [RP1],R0 ; render.c:610      STX [RP1],R0
.org 0x1EA9
    LDXI R0,[RP3+33] ; render.c:612      LDXI R0,[RP3+33]
.org 0x1EAC
    LDI R1,0x00 ; render.c:613      LDI R1,0
.org 0x1EAF
    MOV16 RP2,RP0 ; render.c:614      MOV16 RP2,RP0
.org 0x1EB1
    INC16 RP0 ; render.c:615      INC16 RP0
.org 0x1EB3
    LDI R1,0x00 ; render.c:616      LDI R1,0
.org 0x1EB6
    STXI [RP3+33],R0 ; render.c:617      STXI [RP3+33],R0
.org 0x1EB9
    MOV16 RP0,RP2 ; render.c:618      MOV16 RP0,RP2
.org 0x1EBB
    JR -109 ; render.c:619      JR L_74
.org 0x1EBD
    LDI16 RP0,0x0009 ; render.c:622      LDI16 RP0,9
.org 0x1EC1
    ADD16 RP0,RP3 ; render.c:623      ADD16 RP0,RP3
.org 0x1EC3
    LDXI R2,[RP3+33] ; render.c:624      LDXI R2,[RP3+33]
.org 0x1EC6
    LDI R3,0x00 ; render.c:625      LDI R3,0
.org 0x1EC9
    ADD16 RP0,RP1 ; render.c:626      ADD16 RP0,RP1
.org 0x1ECB
    PUSH16 RP0 ; render.c:627      PUSH16 RP0
.org 0x1ECD
    LDI16 RP0,0x0000 ; render.c:628      LDI16 RP0,0x0000
.org 0x1ED1
    LDI R1,0x00 ; render.c:629      LDI R1,0
.org 0x1ED4
    POP16 RP1 ; render.c:630      POP16 RP1
.org 0x1ED6
    STX [RP1],R0 ; render.c:631      STX [RP1],R0
.org 0x1ED8
    LDXI16 RP0,[RP3+0] ; render.c:633      LDXI16 RP0,[RP3+0]
.org 0x1EDB
    PUSH16 RP0 ; render.c:634      PUSH16 RP0
.org 0x1EDD
    LDXI16 RP0,[RP3+2] ; render.c:635      LDXI16 RP0,[RP3+2]
.org 0x1EE0
    PUSH16 RP0 ; render.c:636      PUSH16 RP0
.org 0x1EE2
    LDI16 RP0,0x000C ; render.c:637      LDI16 RP0,0x000C
.org 0x1EE6
    PUSH16 RP0 ; render.c:638      PUSH16 RP0
.org 0x1EE8
    LDI16 RP0,0x000B ; render.c:639      LDI16 RP0,0x000B
.org 0x1EEC
    PUSH16 RP0 ; render.c:640      PUSH16 RP0
.org 0x1EEE
    LDI16 RP0,0x0001 ; render.c:641      LDI16 RP0,0x0001
.org 0x1EF2
    LDI R1,0x00 ; render.c:642      LDI R1,0
.org 0x1EF5
    PUSH16 RP0 ; render.c:643      PUSH16 RP0
.org 0x1EF7
    CALL 0x217C ; render.c:644      CALL c_626576656C
.org 0x1EFA
    ADJSP +10 ; render.c:645      ADJSP +10
.org 0x1EFC
    LDXI R0,[RP3+6] ; render.c:646      LDXI R0,[RP3+6]
.org 0x1EFF
    LDI R1,0x00 ; render.c:647      LDI R1,0
.org 0x1F02
    OR R0,R1 ; render.c:648      OR R0,R1
.org 0x1F04
    BEQ +109 ; render.c:649      BEQ L_79
.org 0x1F06
    LDXI R0,[RP3+8] ; render.c:651      LDXI R0,[RP3+8]
.org 0x1F09
    LDI R1,0x00 ; render.c:652      LDI R1,0
.org 0x1F0C
    OR R0,R1 ; render.c:653      OR R0,R1
.org 0x1F0E
    BEQ +50 ; render.c:654      BEQ L_82
.org 0x1F10
    LDXI16 RP0,[RP3+0] ; render.c:656      LDXI16 RP0,[RP3+0]
.org 0x1F13
    LDI16 RP1,0x0004 ; render.c:657      LDI16 RP1,0x0004
.org 0x1F17
    ADD16 RP0,RP1 ; render.c:658      ADD16 RP0,RP1
.org 0x1F19
    PUSH16 RP0 ; render.c:659      PUSH16 RP0
.org 0x1F1B
    LDXI16 RP0,[RP3+2] ; render.c:660      LDXI16 RP0,[RP3+2]
.org 0x1F1E
    LDI16 RP1,0x0003 ; render.c:661      LDI16 RP1,0x0003
.org 0x1F22
    ADD16 RP0,RP1 ; render.c:662      ADD16 RP0,RP1
.org 0x1F24
    PUSH16 RP0 ; render.c:663      PUSH16 RP0
.org 0x1F26
    LDI16 RP0,0x0004 ; render.c:664      LDI16 RP0,0x0004
.org 0x1F2A
    PUSH16 RP0 ; render.c:665      PUSH16 RP0
.org 0x1F2C
    LDI16 RP0,0x0005 ; render.c:666      LDI16 RP0,0x0005
.org 0x1F30
    PUSH16 RP0 ; render.c:667      PUSH16 RP0
.org 0x1F32
    LDI16 RP0,0x0006 ; render.c:668      LDI16 RP0,0x0006
.org 0x1F36
    LDI R1,0x00 ; render.c:669      LDI R1,0
.org 0x1F39
    PUSH16 RP0 ; render.c:670      PUSH16 RP0
.org 0x1F3B
    CALL 0x21B8 ; render.c:671      CALL c_66696C6C
.org 0x1F3E
    ADJSP +10 ; render.c:672      ADJSP +10
.org 0x1F40
    JR +49 ; render.c:673      JR L_83
.org 0x1F42
    LDXI16 RP0,[RP3+0] ; render.c:675      LDXI16 RP0,[RP3+0]
.org 0x1F45
    LDI16 RP1,0x0004 ; render.c:676      LDI16 RP1,0x0004
.org 0x1F49
    ADD16 RP0,RP1 ; render.c:677      ADD16 RP0,RP1
.org 0x1F4B
    PUSH16 RP0 ; render.c:678      PUSH16 RP0
.org 0x1F4D
    LDXI16 RP0,[RP3+2] ; render.c:679      LDXI16 RP0,[RP3+2]
.org 0x1F50
    INC16 RP0 ; render.c:680      INC16 RP0
.org 0x1F52
    INC16 RP0 ; render.c:681      INC16 RP0
.org 0x1F54
    PUSH16 RP0 ; render.c:682      PUSH16 RP0
.org 0x1F56
    LDI16 RP0,0x20C8 ; render.c:683      LDI16 RP0,str_0
.org 0x1F5A
    PUSH16 RP0 ; render.c:684      PUSH16 RP0
.org 0x1F5C
    LDI16 RP0,0x0006 ; render.c:685      LDI16 RP0,0x0006
.org 0x1F60
    LDI R1,0x00 ; render.c:686      LDI R1,0
.org 0x1F63
    PUSH16 RP0 ; render.c:687      PUSH16 RP0
.org 0x1F65
    LDI16 RP0,0x0002 ; render.c:688      LDI16 RP0,0x0002
.org 0x1F69
    LDI R1,0x00 ; render.c:689      LDI R1,0
.org 0x1F6C
    PUSH16 RP0 ; render.c:690      PUSH16 RP0
.org 0x1F6E
    CALL 0x19C4 ; render.c:691      CALL c_6C6162656C
.org 0x1F71
    ADJSP +10 ; render.c:692      ADJSP +10
.org 0x1F73
    LDXI16 RP0,[RP3+0] ; render.c:697      LDXI16 RP0,[RP3+0]
.org 0x1F76
    LDI16 RP1,0x0010 ; render.c:698      LDI16 RP1,0x0010
.org 0x1F7A
    ADD16 RP0,RP1 ; render.c:699      ADD16 RP0,RP1
.org 0x1F7C
    PUSH16 RP0 ; render.c:700      PUSH16 RP0
.org 0x1F7E
    LDXI16 RP0,[RP3+2] ; render.c:701      LDXI16 RP0,[RP3+2]
.org 0x1F81
    INC16 RP0 ; render.c:702      INC16 RP0
.org 0x1F83
    INC16 RP0 ; render.c:703      INC16 RP0
.org 0x1F85
    PUSH16 RP0 ; render.c:704      PUSH16 RP0
.org 0x1F87
    LDI16 RP0,0x0009 ; render.c:705      LDI16 RP0,9
.org 0x1F8B
    ADD16 RP0,RP3 ; render.c:706      ADD16 RP0,RP3
.org 0x1F8D
    PUSH16 RP0 ; render.c:707      PUSH16 RP0
.org 0x1F8F
    LDXI R0,[RP3+7] ; render.c:708      LDXI R0,[RP3+7]
.org 0x1F92
    LDI R1,0x00 ; render.c:709      LDI R1,0
.org 0x1F95
    OR R0,R1 ; render.c:710      OR R0,R1
.org 0x1F97
    BEQ +6 ; render.c:711      BEQ L_84
.org 0x1F99
    LDI16 RP0,0x0006 ; render.c:713      LDI16 RP0,0x0006
.org 0x1F9D
    JR +4 ; render.c:714      JR L_85
.org 0x1F9F
    LDI16 RP0,0x000A ; render.c:716      LDI16 RP0,0x000A
.org 0x1FA3
    LDI R1,0x00 ; render.c:718      LDI R1,0
.org 0x1FA6
    PUSH16 RP0 ; render.c:719      PUSH16 RP0
.org 0x1FA8
    LDI16 RP0,0x0002 ; render.c:720      LDI16 RP0,0x0002
.org 0x1FAC
    LDI R1,0x00 ; render.c:721      LDI R1,0
.org 0x1FAF
    PUSH16 RP0 ; render.c:722      PUSH16 RP0
.org 0x1FB1
    CALL 0x19C4 ; render.c:723      CALL c_6C6162656C
.org 0x1FB4
    ADJSP +10 ; render.c:724      ADJSP +10
.org 0x1FB6
    LDI16 RP0,0x0000 ; render.c:726      LDI16 RP0,0
.org 0x1FBA
    LDI16 RP1,0x0022 ; render.c:728      LDI16 RP1,34
.org 0x1FBE
    ADD16 RP3,RP1 ; render.c:729      ADD16 RP3,RP1
.org 0x1FC0
    RET ; render.c:730      RET
.org 0x1FC1
    LDI16 RP1,0x0010 ; render.c:734      LDI16 RP1,16
.org 0x1FC5
    SUB16 RP3,RP1 ; render.c:735      SUB16 RP3,RP1
.org 0x1FC7
    LDI16 RP1,0xA000 ; render.c:736      LDI16 RP1,0xA000
.org 0x1FCB
    CMP16 RP3,RP1 ; render.c:737      CMP16 RP3,RP1
.org 0x1FCD
    BHS +3 ; render.c:738      BHS +3
.org 0x1FCF
    JMP 0x20AC ; render.c:739      JMP __frame_fault
.org 0x1FD2
    LDS16 RP0,[SP+4] ; render.c:740      LDS16 RP0,[SP+4]
.org 0x1FD5
    STXI16 [RP3+0],RP0 ; render.c:741      STXI16 [RP3+0],RP0
.org 0x1FD8
    LDS16 RP0,[SP+2] ; render.c:742      LDS16 RP0,[SP+2]
.org 0x1FDB
    STXI16 [RP3+2],RP0 ; render.c:743      STXI16 [RP3+2],RP0
.org 0x1FDE
    LDXI16 RP0,[RP3+0] ; render.c:746      LDXI16 RP0,[RP3+0]
.org 0x1FE1
    LDI16 RP1,0x0000 ; render.c:747      LDI16 RP1,0x0000
.org 0x1FE5
    CMP16 RP0,RP1 ; render.c:748      CMP16 RP0,RP1
.org 0x1FE7
    BGE +7 ; render.c:749      BGE L_89
.org 0x1FE9
    LDI16 RP0,0x0000 ; render.c:751      LDI16 RP0,0x0000
.org 0x1FED
    STXI16 [RP3+0],RP0 ; render.c:752      STXI16 [RP3+0],RP0
.org 0x1FF0
    LDXI16 RP0,[RP3+0] ; render.c:754      LDXI16 RP0,[RP3+0]
.org 0x1FF3
    LDI16 RP1,0x013E ; render.c:755      LDI16 RP1,0x013E
.org 0x1FF7
    CMP16 RP0,RP1 ; render.c:756      CMP16 RP0,RP1
.org 0x1FF9
    BLE +7 ; render.c:757      BLE L_91
.org 0x1FFB
    LDI16 RP0,0x013E ; render.c:759      LDI16 RP0,0x013E
.org 0x1FFF
    STXI16 [RP3+0],RP0 ; render.c:760      STXI16 [RP3+0],RP0
.org 0x2002
    LDXI16 RP0,[RP3+2] ; render.c:762      LDXI16 RP0,[RP3+2]
.org 0x2005
    LDI16 RP1,0x0000 ; render.c:763      LDI16 RP1,0x0000
.org 0x2009
    CMP16 RP0,RP1 ; render.c:764      CMP16 RP0,RP1
.org 0x200B
    BGE +7 ; render.c:765      BGE L_93
.org 0x200D
    LDI16 RP0,0x0000 ; render.c:767      LDI16 RP0,0x0000
.org 0x2011
    STXI16 [RP3+2],RP0 ; render.c:768      STXI16 [RP3+2],RP0
.org 0x2014
    LDXI16 RP0,[RP3+2] ; render.c:770      LDXI16 RP0,[RP3+2]
.org 0x2017
    LDI16 RP1,0x00EF ; render.c:771      LDI16 RP1,0x00EF
.org 0x201B
    CMP16 RP0,RP1 ; render.c:772      CMP16 RP0,RP1
.org 0x201D
    BLE +7 ; render.c:773      BLE L_95
.org 0x201F
    LDI16 RP0,0x00EF ; render.c:775      LDI16 RP0,0x00EF
.org 0x2023
    STXI16 [RP3+2],RP0 ; render.c:776      STXI16 [RP3+2],RP0
.org 0x2026
    LDXI16 RP0,[RP3+0] ; render.c:779      LDXI16 RP0,[RP3+0]
.org 0x2029
    ST16 [0x88DB],RP0 ; render.c:780      ST16 [c_7078+0],RP0
.org 0x202D
    LDXI16 RP0,[RP3+2] ; render.c:781      LDXI16 RP0,[RP3+2]
.org 0x2030
    ST16 [0x88DD],RP0 ; render.c:782      ST16 [c_7079+0],RP0
.org 0x2034
    LDI16 RP0,0x0000 ; render.c:783      LDI16 RP0,0x0000
.org 0x2038
    PUSH16 RP0 ; render.c:784      PUSH16 RP0
.org 0x203A
    LD16 RP0,[0x88DB] ; render.c:785      LD16 RP0,[c_7078]
.org 0x203E
    PUSH16 RP0 ; render.c:786      PUSH16 RP0
.org 0x2040
    LD16 RP0,[0x88DD] ; render.c:787      LD16 RP0,[c_7079]
.org 0x2044
    PUSH16 RP0 ; render.c:788      PUSH16 RP0
.org 0x2046
    LDI16 RP0,0x8000 ; render.c:789      LDI16 RP0,0x8000
.org 0x204A
    PUSH16 RP0 ; render.c:790      PUSH16 RP0
.org 0x204C
    LDI16 RP0,0x0001 ; render.c:791      LDI16 RP0,0x0001
.org 0x2050
    PUSH16 RP0 ; render.c:792      PUSH16 RP0
.org 0x2052
    CALL 0x2535 ; render.c:793      CALL c_61686E385F7370726974655F736574
.org 0x2055
    ADJSP +10 ; render.c:794      ADJSP +10
.org 0x2057
    LDI16 RP0,0x0000 ; render.c:796      LDI16 RP0,0
.org 0x205B
    LDI16 RP1,0x0010 ; render.c:798      LDI16 RP1,16
.org 0x205F
    ADD16 RP3,RP1 ; render.c:799      ADD16 RP3,RP1
.org 0x2061
    RET ; render.c:800      RET
.org 0x2062
    LDI16 RP1,0x0008 ; render.c:804      LDI16 RP1,8
.org 0x2066
    SUB16 RP3,RP1 ; render.c:805      SUB16 RP3,RP1
.org 0x2068
    LDI16 RP1,0xA000 ; render.c:806      LDI16 RP1,0xA000
.org 0x206C
    CMP16 RP3,RP1 ; render.c:807      CMP16 RP3,RP1
.org 0x206E
    BLO +60 ; render.c:808      BLO __frame_fault
.org 0x2070
    LDS16 RP0,[SP+2] ; render.c:810      LDS16 RP0,[SP+2]
.org 0x2073
    STXI16 [RP3+0],RP0 ; render.c:811      STXI16 [RP3+0],RP0
.org 0x2076
    LDI16 RP0,0xF104 ; render.c:813      LDI16 RP0,0xF104
.org 0x207A
    PUSH16 RP0 ; render.c:814      PUSH16 RP0
.org 0x207C
    LDXI16 RP0,[RP3+0] ; render.c:815      LDXI16 RP0,[RP3+0]
.org 0x207F
    LDI R1,0x00 ; render.c:816      LDI R1,0
.org 0x2082
    LDI R1,0x00 ; render.c:817      LDI R1,0
.org 0x2085
    POP16 RP1 ; render.c:818      POP16 RP1
.org 0x2087
    STX [RP1],R0 ; render.c:819      STX [RP1],R0
.org 0x2089
    LDI16 RP0,0xF105 ; render.c:820      LDI16 RP0,0xF105
.org 0x208D
    PUSH16 RP0 ; render.c:821      PUSH16 RP0
.org 0x208F
    LDXI16 RP0,[RP3+0] ; render.c:822      LDXI16 RP0,[RP3+0]
.org 0x2092
    MOV R0,R1 ; render.c:823      MOV R0,R1
.org 0x2094
    LDI R1,0x00 ; render.c:824      LDI R1,0
.org 0x2097
    LDI R1,0x00 ; render.c:825      LDI R1,0
.org 0x209A
    LDI R1,0x00 ; render.c:826      LDI R1,0
.org 0x209D
    POP16 RP1 ; render.c:827      POP16 RP1
.org 0x209F
    STX [RP1],R0 ; render.c:828      STX [RP1],R0
.org 0x20A1
    LDI16 RP0,0x0000 ; render.c:830      LDI16 RP0,0
.org 0x20A5
    LDI16 RP1,0x0008 ; render.c:832      LDI16 RP1,8
.org 0x20A9
    ADD16 RP3,RP1 ; render.c:833      ADD16 RP3,RP1
.org 0x20AB
    RET ; render.c:834      RET
.org 0x20AC
    HALT ; render.c:836      HALT
.org 0x20AD
    JR -3 ; render.c:837      JR __frame_fault
.org 0x20AF
    LDI16 RP2,0x0000 ; render.c:840      LDI16 RP2,0
.org 0x20B3
    SHR R3 ; render.c:842      SHR R3
.org 0x20B5
    RCR R2 ; render.c:843      RCR R2
.org 0x20B7
    BCC +2 ; render.c:844      BCC __mul_next
.org 0x20B9
    ADD16 RP2,RP0 ; render.c:845      ADD16 RP2,RP0
.org 0x20BB
    ADD16 RP0,RP0 ; render.c:847      ADD16 RP0,RP0
.org 0x20BD
    TEST R3,R3 ; render.c:848      TEST R3,R3
.org 0x20BF
    BNE -14 ; render.c:849      BNE __mul_loop
.org 0x20C1
    TEST R2,R2 ; render.c:850      TEST R2,R2
.org 0x20C3
    BNE -18 ; render.c:851      BNE __mul_loop
.org 0x20C5
    MOV16 RP0,RP2 ; render.c:852      MOV16 RP0,RP2
.org 0x20C7
    RET ; render.c:853      RET
.org 0x20C8
    .byte 0x78,0x00
.org 0x20CA
    .byte 0x11,0x00,0x00,0x00,0x12,0x10,0x00,0x00,0x12,0x21,0x00,0x00,0x12,0x22,0x10,0x00
.org 0x20DA
    .byte 0x12,0x22,0x21,0x00,0x12,0x11,0x10,0x00,0x11,0x01,0x20,0x00,0x00,0x00,0x11,0x00
.org 0x20EA
    LDS16 RP0,[SP+6] ; span.asm:5      LDS16 RP0,[SP+6]
.org 0x20ED
    LDS16 RP1,[SP+4] ; span.asm:6      LDS16 RP1,[SP+4]
.org 0x20F0
    LDS16 RP2,[SP+2] ; span.asm:7      LDS16 RP2,[SP+2]
.org 0x20F3
    ST [0xF104],R0 ; span.asm:8      ST [0xF104],R0
.org 0x20F7
    ST [0xF105],R1 ; span.asm:9      ST [0xF105],R1
.org 0x20FB
    ST [0xF106],R4 ; span.asm:11      ST [0xF106],R4
.org 0x20FF
    DEC16 RP1 ; span.asm:12      DEC16 RP1
.org 0x2101
    BNE -8 ; span.asm:13      BNE span_loop
.org 0x2103
    RET ; span.asm:14      RET
.org 0x2104
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:4   LDI16 RP0,57345
.org 0x2108
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x210B
    JMP 0x22F8 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x210E
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:9   LDI16 RP0,57345
.org 0x2112
    LDI R4,0x71 ; __overlay_dispatch.asm:10   LDI R4,113
.org 0x2115
    JMP 0x22F8 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x2118
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:14   LDI16 RP0,57345
.org 0x211C
    LDI R4,0x72 ; __overlay_dispatch.asm:15   LDI R4,114
.org 0x211F
    JMP 0x22F8 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x2122
    LDI16 RP0,0xE146 ; __overlay_dispatch.asm:19   LDI16 RP0,57670
.org 0x2126
    LDI R4,0x72 ; __overlay_dispatch.asm:20   LDI R4,114
.org 0x2129
    JMP 0x22F8 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x212C
    LDI16 RP0,0xE408 ; __overlay_dispatch.asm:24   LDI16 RP0,58376
.org 0x2130
    LDI R4,0x72 ; __overlay_dispatch.asm:25   LDI R4,114
.org 0x2133
    JMP 0x22F8 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x2136
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:29   LDI16 RP0,57345
.org 0x213A
    LDI R4,0x73 ; __overlay_dispatch.asm:30   LDI R4,115
.org 0x213D
    JMP 0x22F8 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x2140
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:34   LDI16 RP0,57345
.org 0x2144
    LDI R4,0x74 ; __overlay_dispatch.asm:35   LDI R4,116
.org 0x2147
    JMP 0x22F8 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x214A
    LDI16 RP0,0xE065 ; __overlay_dispatch.asm:39   LDI16 RP0,57445
.org 0x214E
    LDI R4,0x75 ; __overlay_dispatch.asm:40   LDI R4,117
.org 0x2151
    JMP 0x22F8 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x2154
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:44   LDI16 RP0,57345
.org 0x2158
    LDI R4,0x76 ; __overlay_dispatch.asm:45   LDI R4,118
.org 0x215B
    JMP 0x22F8 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x215E
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:49   LDI16 RP0,57345
.org 0x2162
    LDI R4,0x77 ; __overlay_dispatch.asm:50   LDI R4,119
.org 0x2165
    JMP 0x22F8 ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x2168
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:54   LDI16 RP0,57345
.org 0x216C
    LDI R4,0x78 ; __overlay_dispatch.asm:55   LDI R4,120
.org 0x216F
    JMP 0x22F8 ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x2172
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:59   LDI16 RP0,57345
.org 0x2176
    LDI R4,0x79 ; __overlay_dispatch.asm:60   LDI R4,121
.org 0x2179
    JMP 0x22F8 ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x217C
    LDI16 RP0,0xE0DF ; __overlay_dispatch.asm:64   LDI16 RP0,57567
.org 0x2180
    LDI R4,0x79 ; __overlay_dispatch.asm:65   LDI R4,121
.org 0x2183
    JMP 0x22F8 ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x2186
    LDI16 RP0,0xE213 ; __overlay_dispatch.asm:69   LDI16 RP0,57875
.org 0x218A
    LDI R4,0x79 ; __overlay_dispatch.asm:70   LDI R4,121
.org 0x218D
    JMP 0x22F8 ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x2190
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:74   LDI16 RP0,57345
.org 0x2194
    LDI R4,0x7A ; __overlay_dispatch.asm:75   LDI R4,122
.org 0x2197
    JMP 0x22F8 ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x219A
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:79   LDI16 RP0,57345
.org 0x219E
    LDI R4,0x7B ; __overlay_dispatch.asm:80   LDI R4,123
.org 0x21A1
    JMP 0x22F8 ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x21A4
    LDI16 RP0,0xE512 ; __overlay_dispatch.asm:84   LDI16 RP0,58642
.org 0x21A8
    LDI R4,0x7B ; __overlay_dispatch.asm:85   LDI R4,123
.org 0x21AB
    JMP 0x22F8 ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x21AE
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:89   LDI16 RP0,57345
.org 0x21B2
    LDI R4,0x7C ; __overlay_dispatch.asm:90   LDI R4,124
.org 0x21B5
    JMP 0x22F8 ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x21B8
    LDI16 RP0,0xE0A9 ; __overlay_dispatch.asm:94   LDI16 RP0,57513
.org 0x21BC
    LDI R4,0x7C ; __overlay_dispatch.asm:95   LDI R4,124
.org 0x21BF
    JMP 0x22F8 ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x21C2
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:99   LDI16 RP0,57345
.org 0x21C6
    LDI R4,0x7D ; __overlay_dispatch.asm:100   LDI R4,125
.org 0x21C9
    JMP 0x22F8 ; __overlay_dispatch.asm:101   JMP __ovl_enter
.org 0x21CC
    LDI16 RP0,0xE03A ; __overlay_dispatch.asm:104   LDI16 RP0,57402
.org 0x21D0
    LDI R4,0x7D ; __overlay_dispatch.asm:105   LDI R4,125
.org 0x21D3
    JMP 0x22F8 ; __overlay_dispatch.asm:106   JMP __ovl_enter
.org 0x21D6
    LDI16 RP0,0xE0E6 ; __overlay_dispatch.asm:109   LDI16 RP0,57574
.org 0x21DA
    LDI R4,0x7D ; __overlay_dispatch.asm:110   LDI R4,125
.org 0x21DD
    JMP 0x22F8 ; __overlay_dispatch.asm:111   JMP __ovl_enter
.org 0x21E0
    LDI16 RP0,0xE11F ; __overlay_dispatch.asm:114   LDI16 RP0,57631
.org 0x21E4
    LDI R4,0x7D ; __overlay_dispatch.asm:115   LDI R4,125
.org 0x21E7
    JMP 0x22F8 ; __overlay_dispatch.asm:116   JMP __ovl_enter
.org 0x21EA
    LDI16 RP0,0xE22B ; __overlay_dispatch.asm:119   LDI16 RP0,57899
.org 0x21EE
    LDI R4,0x7D ; __overlay_dispatch.asm:120   LDI R4,125
.org 0x21F1
    JMP 0x22F8 ; __overlay_dispatch.asm:121   JMP __ovl_enter
.org 0x21F4
    LDI16 RP0,0xE264 ; __overlay_dispatch.asm:124   LDI16 RP0,57956
.org 0x21F8
    LDI R4,0x7D ; __overlay_dispatch.asm:125   LDI R4,125
.org 0x21FB
    JMP 0x22F8 ; __overlay_dispatch.asm:126   JMP __ovl_enter
.org 0x21FE
    LDI16 RP0,0xE31E ; __overlay_dispatch.asm:129   LDI16 RP0,58142
.org 0x2202
    LDI R4,0x7D ; __overlay_dispatch.asm:130   LDI R4,125
.org 0x2205
    JMP 0x22F8 ; __overlay_dispatch.asm:131   JMP __ovl_enter
.org 0x2208
    LDI16 RP0,0xE45C ; __overlay_dispatch.asm:134   LDI16 RP0,58460
.org 0x220C
    LDI R4,0x7D ; __overlay_dispatch.asm:135   LDI R4,125
.org 0x220F
    JMP 0x22F8 ; __overlay_dispatch.asm:136   JMP __ovl_enter
.org 0x2212
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:139   LDI16 RP0,57345
.org 0x2216
    LDI R4,0x7E ; __overlay_dispatch.asm:140   LDI R4,126
.org 0x2219
    JMP 0x22F8 ; __overlay_dispatch.asm:141   JMP __ovl_enter
.org 0x221C
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:144   LDI16 RP0,57345
.org 0x2220
    LDI R4,0x7F ; __overlay_dispatch.asm:145   LDI R4,127
.org 0x2223
    JMP 0x22F8 ; __overlay_dispatch.asm:146   JMP __ovl_enter
.org 0x2226
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:149   LDI16 RP0,57345
.org 0x222A
    LDI R4,0x80 ; __overlay_dispatch.asm:150   LDI R4,128
.org 0x222D
    JMP 0x22F8 ; __overlay_dispatch.asm:151   JMP __ovl_enter
.org 0x2230
    LDI16 RP0,0xE225 ; __overlay_dispatch.asm:154   LDI16 RP0,57893
.org 0x2234
    LDI R4,0x80 ; __overlay_dispatch.asm:155   LDI R4,128
.org 0x2237
    JMP 0x22F8 ; __overlay_dispatch.asm:156   JMP __ovl_enter
.org 0x223A
    LDI16 RP0,0xE344 ; __overlay_dispatch.asm:159   LDI16 RP0,58180
.org 0x223E
    LDI R4,0x80 ; __overlay_dispatch.asm:160   LDI R4,128
.org 0x2241
    JMP 0x22F8 ; __overlay_dispatch.asm:161   JMP __ovl_enter
.org 0x2244
    LDI16 RP0,0xE7B1 ; __overlay_dispatch.asm:164   LDI16 RP0,59313
.org 0x2248
    LDI R4,0x80 ; __overlay_dispatch.asm:165   LDI R4,128
.org 0x224B
    JMP 0x22F8 ; __overlay_dispatch.asm:166   JMP __ovl_enter
.org 0x224E
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:169   LDI16 RP0,57345
.org 0x2252
    LDI R4,0x81 ; __overlay_dispatch.asm:170   LDI R4,129
.org 0x2255
    JMP 0x22F8 ; __overlay_dispatch.asm:171   JMP __ovl_enter
.org 0x2258
    LDI16 RP0,0xE265 ; __overlay_dispatch.asm:174   LDI16 RP0,57957
.org 0x225C
    LDI R4,0x81 ; __overlay_dispatch.asm:175   LDI R4,129
.org 0x225F
    JMP 0x22F8 ; __overlay_dispatch.asm:176   JMP __ovl_enter
.org 0x2262
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:179   LDI16 RP0,57345
.org 0x2266
    LDI R4,0x82 ; __overlay_dispatch.asm:180   LDI R4,130
.org 0x2269
    JMP 0x22F8 ; __overlay_dispatch.asm:181   JMP __ovl_enter
.org 0x226C
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:184   LDI16 RP0,57345
.org 0x2270
    LDI R4,0x83 ; __overlay_dispatch.asm:185   LDI R4,131
.org 0x2273
    JMP 0x22F8 ; __overlay_dispatch.asm:186   JMP __ovl_enter
.org 0x2276
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:189   LDI16 RP0,57345
.org 0x227A
    LDI R4,0x84 ; __overlay_dispatch.asm:190   LDI R4,132
.org 0x227D
    JMP 0x22F8 ; __overlay_dispatch.asm:191   JMP __ovl_enter
.org 0x2280
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:194   LDI16 RP0,57345
.org 0x2284
    LDI R4,0x85 ; __overlay_dispatch.asm:195   LDI R4,133
.org 0x2287
    JMP 0x22F8 ; __overlay_dispatch.asm:196   JMP __ovl_enter
.org 0x228A
    LDI16 RP0,0xE08D ; __overlay_dispatch.asm:199   LDI16 RP0,57485
.org 0x228E
    LDI R4,0x85 ; __overlay_dispatch.asm:200   LDI R4,133
.org 0x2291
    JMP 0x22F8 ; __overlay_dispatch.asm:201   JMP __ovl_enter
.org 0x2294
    LDI16 RP0,0xE0CA ; __overlay_dispatch.asm:204   LDI16 RP0,57546
.org 0x2298
    LDI R4,0x85 ; __overlay_dispatch.asm:205   LDI R4,133
.org 0x229B
    JMP 0x22F8 ; __overlay_dispatch.asm:206   JMP __ovl_enter
.org 0x229E
    LDI16 RP0,0xE117 ; __overlay_dispatch.asm:209   LDI16 RP0,57623
.org 0x22A2
    LDI R4,0x85 ; __overlay_dispatch.asm:210   LDI R4,133
.org 0x22A5
    JMP 0x22F8 ; __overlay_dispatch.asm:211   JMP __ovl_enter
.org 0x22A8
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:214   LDI16 RP0,57345
.org 0x22AC
    LDI R4,0x86 ; __overlay_dispatch.asm:215   LDI R4,134
.org 0x22AF
    JMP 0x22F8 ; __overlay_dispatch.asm:216   JMP __ovl_enter
.org 0x22B2
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:219   LDI16 RP0,57345
.org 0x22B6
    LDI R4,0x87 ; __overlay_dispatch.asm:220   LDI R4,135
.org 0x22B9
    JMP 0x22F8 ; __overlay_dispatch.asm:221   JMP __ovl_enter
.org 0x22BC
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:224   LDI16 RP0,57345
.org 0x22C0
    LDI R4,0x88 ; __overlay_dispatch.asm:225   LDI R4,136
.org 0x22C3
    JMP 0x22F8 ; __overlay_dispatch.asm:226   JMP __ovl_enter
.org 0x22C6
    LDI16 RP0,0xE0C7 ; __overlay_dispatch.asm:229   LDI16 RP0,57543
.org 0x22CA
    LDI R4,0x88 ; __overlay_dispatch.asm:230   LDI R4,136
.org 0x22CD
    JMP 0x22F8 ; __overlay_dispatch.asm:231   JMP __ovl_enter
.org 0x22D0
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:234   LDI16 RP0,57345
.org 0x22D4
    LDI R4,0x89 ; __overlay_dispatch.asm:235   LDI R4,137
.org 0x22D7
    JMP 0x22F8 ; __overlay_dispatch.asm:236   JMP __ovl_enter
.org 0x22DA
    LDI16 RP0,0xE2C4 ; __overlay_dispatch.asm:239   LDI16 RP0,58052
.org 0x22DE
    LDI R4,0x89 ; __overlay_dispatch.asm:240   LDI R4,137
.org 0x22E1
    JMP 0x22F8 ; __overlay_dispatch.asm:241   JMP __ovl_enter
.org 0x22E4
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:244   LDI16 RP0,57345
.org 0x22E8
    LDI R4,0x8A ; __overlay_dispatch.asm:245   LDI R4,138
.org 0x22EB
    JMP 0x22F8 ; __overlay_dispatch.asm:246   JMP __ovl_enter
.org 0x22EE
    LDI16 RP0,0xE6F1 ; __overlay_dispatch.asm:249   LDI16 RP0,59121
.org 0x22F2
    LDI R4,0x8A ; __overlay_dispatch.asm:250   LDI R4,138
.org 0x22F5
    JMP 0x22F8 ; __overlay_dispatch.asm:251   JMP __ovl_enter
.org 0x22F8
    POP16 RP1 ; __overlay_dispatch.asm:273      POP16 RP1
.org 0x22FA
    PUSH16 RP0 ; __overlay_dispatch.asm:274      PUSH16 RP0
.org 0x22FC
    PUSH16 RP2 ; __overlay_dispatch.asm:275      PUSH16 RP2
.org 0x22FE
    LD R0,[0x8988] ; __overlay_dispatch.asm:276      LD R0,[__ovl_depth]
.org 0x2302
    LDI R1,0x10 ; __overlay_dispatch.asm:277      LDI R1,16
.org 0x2305
    CMP R0,R1 ; __overlay_dispatch.asm:278      CMP R0,R1
.org 0x2307
    BLO +3 ; __overlay_dispatch.asm:279      BLO __ovl_room
.org 0x2309
    JMP 0x236A ; __overlay_dispatch.asm:280      JMP __ovl_fault
.org 0x230C
    LDI R1,0x00 ; __overlay_dispatch.asm:282      LDI R1,0
.org 0x230F
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:283      ADD16 RP0,RP0
.org 0x2311
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:284      ADD16 RP0,RP0
.org 0x2313
    LDI16 RP2,0x8989 ; __overlay_dispatch.asm:285      LDI16 RP2,__ovl_records
.org 0x2317
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:286      ADD16 RP0,RP2
.org 0x2319
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:287      STX16 [RP0],RP1
.org 0x231B
    INC16 RP0 ; __overlay_dispatch.asm:288      INC16 RP0
.org 0x231D
    INC16 RP0 ; __overlay_dispatch.asm:289      INC16 RP0
.org 0x231F
    LD R4,[0xF000] ; __overlay_dispatch.asm:290      LD R4,[0xF000]
.org 0x2323
    STX [RP0],R4 ; __overlay_dispatch.asm:291      STX [RP0],R4
.org 0x2325
    LD R0,[0x8988] ; __overlay_dispatch.asm:292      LD R0,[__ovl_depth]
.org 0x2329
    INC R0 ; __overlay_dispatch.asm:293      INC R0
.org 0x232B
    ST [0x8988],R0 ; __overlay_dispatch.asm:294      ST [__ovl_depth],R0
.org 0x232F
    POP16 RP2 ; __overlay_dispatch.asm:295      POP16 RP2
.org 0x2331
    ST [0xF000],R4 ; __overlay_dispatch.asm:296      ST [0xF000],R4
.org 0x2335
    POP16 RP0 ; __overlay_dispatch.asm:297      POP16 RP0
.org 0x2337
    LDI16 RP1,0x2340 ; __overlay_dispatch.asm:298      LDI16 RP1,__ovl_return
.org 0x233B
    PUSH16 RP1 ; __overlay_dispatch.asm:299      PUSH16 RP1
.org 0x233D
    PUSH16 RP0 ; __overlay_dispatch.asm:300      PUSH16 RP0
.org 0x233F
    RET ; __overlay_dispatch.asm:301      RET
.org 0x2340
    PUSH16 RP0 ; __overlay_dispatch.asm:303      PUSH16 RP0
.org 0x2342
    LD R0,[0x8988] ; __overlay_dispatch.asm:304      LD R0,[__ovl_depth]
.org 0x2346
    DEC R0 ; __overlay_dispatch.asm:305      DEC R0
.org 0x2348
    ST [0x8988],R0 ; __overlay_dispatch.asm:306      ST [__ovl_depth],R0
.org 0x234C
    LDI R1,0x00 ; __overlay_dispatch.asm:307      LDI R1,0
.org 0x234F
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:308      ADD16 RP0,RP0
.org 0x2351
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:309      ADD16 RP0,RP0
.org 0x2353
    LDI16 RP2,0x8989 ; __overlay_dispatch.asm:310      LDI16 RP2,__ovl_records
.org 0x2357
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:311      ADD16 RP0,RP2
.org 0x2359
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:312      LDX16 RP1,[RP0]
.org 0x235B
    INC16 RP0 ; __overlay_dispatch.asm:313      INC16 RP0
.org 0x235D
    INC16 RP0 ; __overlay_dispatch.asm:314      INC16 RP0
.org 0x235F
    LDX R4,[RP0] ; __overlay_dispatch.asm:315      LDX R4,[RP0]
.org 0x2361
    ST [0xF000],R4 ; __overlay_dispatch.asm:316      ST [0xF000],R4
.org 0x2365
    POP16 RP0 ; __overlay_dispatch.asm:317      POP16 RP0
.org 0x2367
    PUSH16 RP1 ; __overlay_dispatch.asm:318      PUSH16 RP1
.org 0x2369
    RET ; __overlay_dispatch.asm:319      RET
.org 0x236A
    DI ; __overlay_dispatch.asm:321      DI
.org 0x236B
    HALT ; __overlay_dispatch.asm:322      HALT
.org 0x236C
    JR -4 ; __overlay_dispatch.asm:323      JR __ovl_fault
.org 0x236E
    RET ; ahn8_hal.c:13      RET
.org 0x236F
    LDI16 RP1,0x0008 ; ahn8_hal.c:17      LDI16 RP1,8
.org 0x2373
    SUB16 RP3,RP1 ; ahn8_hal.c:18      SUB16 RP3,RP1
.org 0x2375
    LDI16 RP1,0xA000 ; ahn8_hal.c:19      LDI16 RP1,0xA000
.org 0x2379
    CMP16 RP3,RP1 ; ahn8_hal.c:20      CMP16 RP3,RP1
.org 0x237B
    BHS +3 ; ahn8_hal.c:21      BHS +3
.org 0x237D
    JMP 0x2996 ; ahn8_hal.c:22      JMP __frame_fault
.org 0x2380
    LDS16 RP0,[SP+2] ; ahn8_hal.c:23      LDS16 RP0,[SP+2]
.org 0x2383
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:24      STXI16 [RP3+0],RP0
.org 0x2386
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:27      LDXI16 RP0,[RP3+0]
.org 0x2389
    LDI16 RP1,0x0007 ; ahn8_hal.c:28      LDI16 RP1,0x0007
.org 0x238D
    CMP16 RP0,RP1 ; ahn8_hal.c:29      CMP16 RP0,RP1
.org 0x238F
    BLS +6 ; ahn8_hal.c:30      BLS L_4
.org 0x2391
    LDI16 RP0,0x0082 ; ahn8_hal.c:32      LDI16 RP0,0x0082
.org 0x2395
    JR +29 ; ahn8_hal.c:33      JR L_1
.org 0x2397
    LDI16 RP0,0xF100 ; ahn8_hal.c:36      LDI16 RP0,0xF100
.org 0x239B
    PUSH16 RP0 ; ahn8_hal.c:37      PUSH16 RP0
.org 0x239D
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:38      LDXI16 RP0,[RP3+0]
.org 0x23A0
    LDI R1,0x00 ; ahn8_hal.c:39      LDI R1,0
.org 0x23A3
    LDI R1,0x00 ; ahn8_hal.c:40      LDI R1,0
.org 0x23A6
    POP16 RP1 ; ahn8_hal.c:41      POP16 RP1
.org 0x23A8
    STX [RP1],R0 ; ahn8_hal.c:42      STX [RP1],R0
.org 0x23AA
    LDI16 RP0,0x0000 ; ahn8_hal.c:43      LDI16 RP0,0x0000
.org 0x23AE
    JR +4 ; ahn8_hal.c:44      JR L_1
.org 0x23B0
    LDI16 RP0,0x0000 ; ahn8_hal.c:46      LDI16 RP0,0
.org 0x23B4
    LDI16 RP1,0x0008 ; ahn8_hal.c:48      LDI16 RP1,8
.org 0x23B8
    ADD16 RP3,RP1 ; ahn8_hal.c:49      ADD16 RP3,RP1
.org 0x23BA
    RET ; ahn8_hal.c:50      RET
.org 0x23BB
    LDI16 RP1,0x0008 ; ahn8_hal.c:54      LDI16 RP1,8
.org 0x23BF
    SUB16 RP3,RP1 ; ahn8_hal.c:55      SUB16 RP3,RP1
.org 0x23C1
    LDI16 RP1,0xA000 ; ahn8_hal.c:56      LDI16 RP1,0xA000
.org 0x23C5
    CMP16 RP3,RP1 ; ahn8_hal.c:57      CMP16 RP3,RP1
.org 0x23C7
    BHS +3 ; ahn8_hal.c:58      BHS +3
.org 0x23C9
    JMP 0x2996 ; ahn8_hal.c:59      JMP __frame_fault
.org 0x23CC
    LDS16 RP0,[SP+6] ; ahn8_hal.c:60      LDS16 RP0,[SP+6]
.org 0x23CF
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:61      STXI16 [RP3+0],RP0
.org 0x23D2
    LDS16 RP0,[SP+4] ; ahn8_hal.c:62      LDS16 RP0,[SP+4]
.org 0x23D5
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:63      STXI16 [RP3+2],RP0
.org 0x23D8
    LDS16 RP0,[SP+2] ; ahn8_hal.c:64      LDS16 RP0,[SP+2]
.org 0x23DB
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:65      STXI16 [RP3+4],RP0
.org 0x23DE
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:69      LDXI16 RP0,[RP3+4]
.org 0x23E1
    OR R0,R1 ; ahn8_hal.c:70      OR R0,R1
.org 0x23E3
    BEQ +44 ; ahn8_hal.c:71      BEQ L_12
.org 0x23E5
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:73      LDXI16 RP0,[RP3+4]
.org 0x23E8
    DEC16 RP0 ; ahn8_hal.c:74      DEC16 RP0
.org 0x23EA
    PUSH16 RP0 ; ahn8_hal.c:75      PUSH16 RP0
.org 0x23EC
    LDI16 RP0,0xFFFF ; ahn8_hal.c:76      LDI16 RP0,0xFFFF
.org 0x23F0
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:77      LDXI16 RP1,[RP3+0]
.org 0x23F3
    SUB16 RP0,RP1 ; ahn8_hal.c:78      SUB16 RP0,RP1
.org 0x23F5
    MOV16 RP1,RP0 ; ahn8_hal.c:79      MOV16 RP1,RP0
.org 0x23F7
    POP16 RP0 ; ahn8_hal.c:80      POP16 RP0
.org 0x23F9
    CMP16 RP0,RP1 ; ahn8_hal.c:81      CMP16 RP0,RP1
.org 0x23FB
    LDI16 RP0,0x0001 ; ahn8_hal.c:82      LDI16 RP0,1
.org 0x23FF
    BHI +4 ; ahn8_hal.c:83      BHI +4
.org 0x2401
    LDI16 RP0,0x0000 ; ahn8_hal.c:84      LDI16 RP0,0
.org 0x2405
    OR R0,R1 ; ahn8_hal.c:85      OR R0,R1
.org 0x2407
    LDI16 RP0,0x0000 ; ahn8_hal.c:86      LDI16 RP0,0
.org 0x240B
    BEQ +2 ; ahn8_hal.c:87      BEQ +2
.org 0x240D
    INC16 RP0 ; ahn8_hal.c:88      INC16 RP0
.org 0x240F
    JR +4 ; ahn8_hal.c:89      JR L_13
.org 0x2411
    LDI16 RP0,0x0000 ; ahn8_hal.c:91      LDI16 RP0,0
.org 0x2415
    OR R0,R1 ; ahn8_hal.c:93      OR R0,R1
.org 0x2417
    BEQ +6 ; ahn8_hal.c:94      BEQ L_10
.org 0x2419
    LDI16 RP0,0x0082 ; ahn8_hal.c:96      LDI16 RP0,0x0082
.org 0x241D
    JR +73 ; ahn8_hal.c:97      JR L_6
.org 0x241F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:100      LDXI16 RP0,[RP3+0]
.org 0x2422
    PUSH16 RP0 ; ahn8_hal.c:101      PUSH16 RP0
.org 0x2424
    CALL 0x28EE ; ahn8_hal.c:102      CALL fn_vaddr_35
.org 0x2427
    ADJSP +2 ; ahn8_hal.c:103      ADJSP +2
.org 0x2429
    LDI16 RP0,0x0000 ; ahn8_hal.c:105      LDI16 RP0,0x0000
.org 0x242D
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:106      STXI16 [RP3+6],RP0
.org 0x2430
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:108      LDXI16 RP0,[RP3+6]
.org 0x2433
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:109      LDXI16 RP1,[RP3+4]
.org 0x2436
    CMP16 RP0,RP1 ; ahn8_hal.c:110      CMP16 RP0,RP1
.org 0x2438
    BHS +36 ; ahn8_hal.c:111      BHS L_17
.org 0x243A
    LDI16 RP0,0xF106 ; ahn8_hal.c:113      LDI16 RP0,0xF106
.org 0x243E
    PUSH16 RP0 ; ahn8_hal.c:114      PUSH16 RP0
.org 0x2440
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:115      LDXI16 RP0,[RP3+2]
.org 0x2443
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:116      LDXI16 RP1,[RP3+6]
.org 0x2446
    ADD16 RP0,RP1 ; ahn8_hal.c:117      ADD16 RP0,RP1
.org 0x2448
    LDX R0,[RP0] ; ahn8_hal.c:118      LDX R0,[RP0]
.org 0x244A
    LDI R1,0x00 ; ahn8_hal.c:119      LDI R1,0
.org 0x244D
    LDI R1,0x00 ; ahn8_hal.c:120      LDI R1,0
.org 0x2450
    POP16 RP1 ; ahn8_hal.c:121      POP16 RP1
.org 0x2452
    STX [RP1],R0 ; ahn8_hal.c:122      STX [RP1],R0
.org 0x2454
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:124      LDXI16 RP0,[RP3+6]
.org 0x2457
    INC16 RP0 ; ahn8_hal.c:125      INC16 RP0
.org 0x2459
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:126      STXI16 [RP3+6],RP0
.org 0x245C
    JR -46 ; ahn8_hal.c:127      JR L_15
.org 0x245E
    LDI16 RP0,0x0000 ; ahn8_hal.c:131      LDI16 RP0,0x0000
.org 0x2462
    JR +4 ; ahn8_hal.c:132      JR L_6
.org 0x2464
    LDI16 RP0,0x0000 ; ahn8_hal.c:134      LDI16 RP0,0
.org 0x2468
    LDI16 RP1,0x0008 ; ahn8_hal.c:136      LDI16 RP1,8
.org 0x246C
    ADD16 RP3,RP1 ; ahn8_hal.c:137      ADD16 RP3,RP1
.org 0x246E
    RET ; ahn8_hal.c:138      RET
.org 0x246F
    LDI16 RP1,0x0008 ; ahn8_hal.c:142      LDI16 RP1,8
.org 0x2473
    SUB16 RP3,RP1 ; ahn8_hal.c:143      SUB16 RP3,RP1
.org 0x2475
    LDI16 RP1,0xA000 ; ahn8_hal.c:144      LDI16 RP1,0xA000
.org 0x2479
    CMP16 RP3,RP1 ; ahn8_hal.c:145      CMP16 RP3,RP1
.org 0x247B
    BHS +3 ; ahn8_hal.c:146      BHS +3
.org 0x247D
    JMP 0x2996 ; ahn8_hal.c:147      JMP __frame_fault
.org 0x2480
    LDS16 RP0,[SP+4] ; ahn8_hal.c:148      LDS16 RP0,[SP+4]
.org 0x2483
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:149      STXI16 [RP3+0],RP0
.org 0x2486
    LDS16 RP0,[SP+2] ; ahn8_hal.c:150      LDS16 RP0,[SP+2]
.org 0x2489
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:151      STXI16 [RP3+2],RP0
.org 0x248C
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:154      LDXI16 RP0,[RP3+0]
.org 0x248F
    LDI16 RP1,0x00FF ; ahn8_hal.c:155      LDI16 RP1,0x00FF
.org 0x2493
    CMP16 RP0,RP1 ; ahn8_hal.c:156      CMP16 RP0,RP1
.org 0x2495
    BHI +31 ; ahn8_hal.c:157      BHI L_23
.org 0x2497
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:159      LDXI16 RP0,[RP3+2]
.org 0x249A
    LDI16 RP1,0x0FFF ; ahn8_hal.c:160      LDI16 RP1,0x0FFF
.org 0x249E
    CMP16 RP0,RP1 ; ahn8_hal.c:161      CMP16 RP0,RP1
.org 0x24A0
    LDI16 RP0,0x0001 ; ahn8_hal.c:162      LDI16 RP0,1
.org 0x24A4
    BHI +4 ; ahn8_hal.c:163      BHI +4
.org 0x24A6
    LDI16 RP0,0x0000 ; ahn8_hal.c:164      LDI16 RP0,0
.org 0x24AA
    OR R0,R1 ; ahn8_hal.c:165      OR R0,R1
.org 0x24AC
    LDI16 RP0,0x0000 ; ahn8_hal.c:166      LDI16 RP0,0
.org 0x24B0
    BEQ +2 ; ahn8_hal.c:167      BEQ +2
.org 0x24B2
    INC16 RP0 ; ahn8_hal.c:168      INC16 RP0
.org 0x24B4
    JR +4 ; ahn8_hal.c:169      JR L_24
.org 0x24B6
    LDI16 RP0,0x0001 ; ahn8_hal.c:171      LDI16 RP0,1
.org 0x24BA
    OR R0,R1 ; ahn8_hal.c:173      OR R0,R1
.org 0x24BC
    BEQ +6 ; ahn8_hal.c:174      BEQ L_21
.org 0x24BE
    LDI16 RP0,0x0082 ; ahn8_hal.c:176      LDI16 RP0,0x0082
.org 0x24C2
    JR +106 ; ahn8_hal.c:177      JR L_18
.org 0x24C4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:180      LDXI16 RP0,[RP3+0]
.org 0x24C7
    SHL R0 ; ahn8_hal.c:181      SHL R0
.org 0x24C9
    RCL R1 ; ahn8_hal.c:182      RCL R1
.org 0x24CB
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:183      STXI16 [RP3+0],RP0
.org 0x24CE
    LDI16 RP0,0xF110 ; ahn8_hal.c:185      LDI16 RP0,0xF110
.org 0x24D2
    PUSH16 RP0 ; ahn8_hal.c:186      PUSH16 RP0
.org 0x24D4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:187      LDXI16 RP0,[RP3+0]
.org 0x24D7
    LDI R1,0x00 ; ahn8_hal.c:188      LDI R1,0
.org 0x24DA
    LDI R1,0x00 ; ahn8_hal.c:189      LDI R1,0
.org 0x24DD
    POP16 RP1 ; ahn8_hal.c:190      POP16 RP1
.org 0x24DF
    STX [RP1],R0 ; ahn8_hal.c:191      STX [RP1],R0
.org 0x24E1
    LDI16 RP0,0xF111 ; ahn8_hal.c:193      LDI16 RP0,0xF111
.org 0x24E5
    PUSH16 RP0 ; ahn8_hal.c:194      PUSH16 RP0
.org 0x24E7
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:195      LDXI16 RP0,[RP3+0]
.org 0x24EA
    MOV R0,R1 ; ahn8_hal.c:196      MOV R0,R1
.org 0x24EC
    LDI R1,0x00 ; ahn8_hal.c:197      LDI R1,0
.org 0x24EF
    LDI R1,0x00 ; ahn8_hal.c:198      LDI R1,0
.org 0x24F2
    LDI R1,0x00 ; ahn8_hal.c:199      LDI R1,0
.org 0x24F5
    POP16 RP1 ; ahn8_hal.c:200      POP16 RP1
.org 0x24F7
    STX [RP1],R0 ; ahn8_hal.c:201      STX [RP1],R0
.org 0x24F9
    LDI16 RP0,0xF112 ; ahn8_hal.c:203      LDI16 RP0,0xF112
.org 0x24FD
    PUSH16 RP0 ; ahn8_hal.c:204      PUSH16 RP0
.org 0x24FF
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:205      LDXI16 RP0,[RP3+2]
.org 0x2502
    LDI R1,0x00 ; ahn8_hal.c:206      LDI R1,0
.org 0x2505
    LDI R1,0x00 ; ahn8_hal.c:207      LDI R1,0
.org 0x2508
    POP16 RP1 ; ahn8_hal.c:208      POP16 RP1
.org 0x250A
    STX [RP1],R0 ; ahn8_hal.c:209      STX [RP1],R0
.org 0x250C
    LDI16 RP0,0xF112 ; ahn8_hal.c:211      LDI16 RP0,0xF112
.org 0x2510
    PUSH16 RP0 ; ahn8_hal.c:212      PUSH16 RP0
.org 0x2512
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:213      LDXI16 RP0,[RP3+2]
.org 0x2515
    MOV R0,R1 ; ahn8_hal.c:214      MOV R0,R1
.org 0x2517
    LDI R1,0x00 ; ahn8_hal.c:215      LDI R1,0
.org 0x251A
    LDI R1,0x00 ; ahn8_hal.c:216      LDI R1,0
.org 0x251D
    LDI R1,0x00 ; ahn8_hal.c:217      LDI R1,0
.org 0x2520
    POP16 RP1 ; ahn8_hal.c:218      POP16 RP1
.org 0x2522
    STX [RP1],R0 ; ahn8_hal.c:219      STX [RP1],R0
.org 0x2524
    LDI16 RP0,0x0000 ; ahn8_hal.c:221      LDI16 RP0,0x0000
.org 0x2528
    JR +4 ; ahn8_hal.c:222      JR L_18
.org 0x252A
    LDI16 RP0,0x0000 ; ahn8_hal.c:224      LDI16 RP0,0
.org 0x252E
    LDI16 RP1,0x0008 ; ahn8_hal.c:226      LDI16 RP1,8
.org 0x2532
    ADD16 RP3,RP1 ; ahn8_hal.c:227      ADD16 RP3,RP1
.org 0x2534
    RET ; ahn8_hal.c:228      RET
.org 0x2535
    LDI16 RP1,0x000A ; ahn8_hal.c:232      LDI16 RP1,10
.org 0x2539
    SUB16 RP3,RP1 ; ahn8_hal.c:233      SUB16 RP3,RP1
.org 0x253B
    LDI16 RP1,0xA000 ; ahn8_hal.c:234      LDI16 RP1,0xA000
.org 0x253F
    CMP16 RP3,RP1 ; ahn8_hal.c:235      CMP16 RP3,RP1
.org 0x2541
    BHS +3 ; ahn8_hal.c:236      BHS +3
.org 0x2543
    JMP 0x2996 ; ahn8_hal.c:237      JMP __frame_fault
.org 0x2546
    LDS16 RP0,[SP+10] ; ahn8_hal.c:238      LDS16 RP0,[SP+10]
.org 0x2549
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:239      STXI16 [RP3+0],RP0
.org 0x254C
    LDS16 RP0,[SP+8] ; ahn8_hal.c:240      LDS16 RP0,[SP+8]
.org 0x254F
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:241      STXI16 [RP3+2],RP0
.org 0x2552
    LDS16 RP0,[SP+6] ; ahn8_hal.c:242      LDS16 RP0,[SP+6]
.org 0x2555
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:243      STXI16 [RP3+4],RP0
.org 0x2558
    LDS16 RP0,[SP+4] ; ahn8_hal.c:244      LDS16 RP0,[SP+4]
.org 0x255B
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:245      STXI16 [RP3+6],RP0
.org 0x255E
    LDS16 RP0,[SP+2] ; ahn8_hal.c:246      LDS16 RP0,[SP+2]
.org 0x2561
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:247      STXI16 [RP3+8],RP0
.org 0x2564
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:250      LDXI16 RP0,[RP3+0]
.org 0x2567
    LDI16 RP1,0x0040 ; ahn8_hal.c:251      LDI16 RP1,0x0040
.org 0x256B
    CMP16 RP0,RP1 ; ahn8_hal.c:252      CMP16 RP0,RP1
.org 0x256D
    BHS +31 ; ahn8_hal.c:253      BHS L_30
.org 0x256F
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:255      LDXI16 RP0,[RP3+8]
.org 0x2572
    LDI16 RP1,0x0003 ; ahn8_hal.c:256      LDI16 RP1,0x0003
.org 0x2576
    CMP16 RP0,RP1 ; ahn8_hal.c:257      CMP16 RP0,RP1
.org 0x2578
    LDI16 RP0,0x0001 ; ahn8_hal.c:258      LDI16 RP0,1
.org 0x257C
    BHI +4 ; ahn8_hal.c:259      BHI +4
.org 0x257E
    LDI16 RP0,0x0000 ; ahn8_hal.c:260      LDI16 RP0,0
.org 0x2582
    OR R0,R1 ; ahn8_hal.c:261      OR R0,R1
.org 0x2584
    LDI16 RP0,0x0000 ; ahn8_hal.c:262      LDI16 RP0,0
.org 0x2588
    BEQ +2 ; ahn8_hal.c:263      BEQ +2
.org 0x258A
    INC16 RP0 ; ahn8_hal.c:264      INC16 RP0
.org 0x258C
    JR +4 ; ahn8_hal.c:265      JR L_31
.org 0x258E
    LDI16 RP0,0x0001 ; ahn8_hal.c:267      LDI16 RP0,1
.org 0x2592
    OR R0,R1 ; ahn8_hal.c:269      OR R0,R1
.org 0x2594
    BEQ +6 ; ahn8_hal.c:270      BEQ L_28
.org 0x2596
    LDI16 RP0,0x0082 ; ahn8_hal.c:272      LDI16 RP0,0x0082
.org 0x259A
    JR +110 ; ahn8_hal.c:273      JR L_25
.org 0x259C
    LDI16 RP0,0xF600 ; ahn8_hal.c:276      LDI16 RP0,0xF600
.org 0x25A0
    PUSH16 RP0 ; ahn8_hal.c:277      PUSH16 RP0
.org 0x25A2
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:278      LDXI16 RP0,[RP3+0]
.org 0x25A5
    SHL R0 ; ahn8_hal.c:279      SHL R0
.org 0x25A7
    RCL R1 ; ahn8_hal.c:280      RCL R1
.org 0x25A9
    SHL R0 ; ahn8_hal.c:281      SHL R0
.org 0x25AB
    RCL R1 ; ahn8_hal.c:282      RCL R1
.org 0x25AD
    SHL R0 ; ahn8_hal.c:283      SHL R0
.org 0x25AF
    RCL R1 ; ahn8_hal.c:284      RCL R1
.org 0x25B1
    MOV16 RP1,RP0 ; ahn8_hal.c:285      MOV16 RP1,RP0
.org 0x25B3
    POP16 RP0 ; ahn8_hal.c:286      POP16 RP0
.org 0x25B5
    ADD16 RP0,RP1 ; ahn8_hal.c:287      ADD16 RP0,RP1
.org 0x25B7
    PUSH16 RP0 ; ahn8_hal.c:288      PUSH16 RP0
.org 0x25B9
    CALL 0x28EE ; ahn8_hal.c:289      CALL fn_vaddr_35
.org 0x25BC
    ADJSP +2 ; ahn8_hal.c:290      ADJSP +2
.org 0x25BE
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:291      LDXI16 RP0,[RP3+2]
.org 0x25C1
    PUSH16 RP0 ; ahn8_hal.c:292      PUSH16 RP0
.org 0x25C3
    CALL 0x294C ; ahn8_hal.c:293      CALL fn_vword_36
.org 0x25C6
    ADJSP +2 ; ahn8_hal.c:294      ADJSP +2
.org 0x25C8
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:295      LDXI16 RP0,[RP3+4]
.org 0x25CB
    PUSH16 RP0 ; ahn8_hal.c:296      PUSH16 RP0
.org 0x25CD
    CALL 0x294C ; ahn8_hal.c:297      CALL fn_vword_36
.org 0x25D0
    ADJSP +2 ; ahn8_hal.c:298      ADJSP +2
.org 0x25D2
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:300      LDXI16 RP0,[RP3+6]
.org 0x25D5
    PUSH16 RP0 ; ahn8_hal.c:301      PUSH16 RP0
.org 0x25D7
    CALL 0x294C ; ahn8_hal.c:302      CALL fn_vword_36
.org 0x25DA
    ADJSP +2 ; ahn8_hal.c:303      ADJSP +2
.org 0x25DC
    LDI16 RP0,0xF106 ; ahn8_hal.c:304      LDI16 RP0,0xF106
.org 0x25E0
    PUSH16 RP0 ; ahn8_hal.c:305      PUSH16 RP0
.org 0x25E2
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:306      LDXI16 RP0,[RP3+8]
.org 0x25E5
    LDI R1,0x00 ; ahn8_hal.c:307      LDI R1,0
.org 0x25E8
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x25EB
    POP16 RP1 ; ahn8_hal.c:309      POP16 RP1
.org 0x25ED
    STX [RP1],R0 ; ahn8_hal.c:310      STX [RP1],R0
.org 0x25EF
    LDI16 RP0,0xF106 ; ahn8_hal.c:311      LDI16 RP0,0xF106
.org 0x25F3
    PUSH16 RP0 ; ahn8_hal.c:312      PUSH16 RP0
.org 0x25F5
    LDI16 RP0,0x0000 ; ahn8_hal.c:313      LDI16 RP0,0x0000
.org 0x25F9
    LDI R1,0x00 ; ahn8_hal.c:314      LDI R1,0
.org 0x25FC
    POP16 RP1 ; ahn8_hal.c:315      POP16 RP1
.org 0x25FE
    STX [RP1],R0 ; ahn8_hal.c:316      STX [RP1],R0
.org 0x2600
    LDI16 RP0,0x0000 ; ahn8_hal.c:318      LDI16 RP0,0x0000
.org 0x2604
    JR +4 ; ahn8_hal.c:319      JR L_25
.org 0x2606
    LDI16 RP0,0x0000 ; ahn8_hal.c:321      LDI16 RP0,0
.org 0x260A
    LDI16 RP1,0x000A ; ahn8_hal.c:323      LDI16 RP1,10
.org 0x260E
    ADD16 RP3,RP1 ; ahn8_hal.c:324      ADD16 RP3,RP1
.org 0x2610
    RET ; ahn8_hal.c:325      RET
.org 0x2611
    LDI16 RP1,0x0008 ; ahn8_hal.c:329      LDI16 RP1,8
.org 0x2615
    SUB16 RP3,RP1 ; ahn8_hal.c:330      SUB16 RP3,RP1
.org 0x2617
    LDI16 RP1,0xA000 ; ahn8_hal.c:331      LDI16 RP1,0xA000
.org 0x261B
    CMP16 RP3,RP1 ; ahn8_hal.c:332      CMP16 RP3,RP1
.org 0x261D
    BHS +3 ; ahn8_hal.c:333      BHS +3
.org 0x261F
    JMP 0x2996 ; ahn8_hal.c:334      JMP __frame_fault
.org 0x2622
    LDS16 RP0,[SP+2] ; ahn8_hal.c:335      LDS16 RP0,[SP+2]
.org 0x2625
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:336      STXI16 [RP3+0],RP0
.org 0x2628
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:340      LDXI16 RP0,[RP3+0]
.org 0x262B
    LDI16 RP1,0x7FFF ; ahn8_hal.c:341      LDI16 RP1,0x7FFF
.org 0x262F
    CMP16 RP0,RP1 ; ahn8_hal.c:342      CMP16 RP0,RP1
.org 0x2631
    BLS +6 ; ahn8_hal.c:343      BLS L_36
.org 0x2633
    LDI16 RP0,0x0082 ; ahn8_hal.c:345      LDI16 RP0,0x0082
.org 0x2637
    JR +33 ; ahn8_hal.c:346      JR L_32
.org 0x2639
    CALL 0x0F9D ; ahn8_hal.c:349      CALL c_61686E385F6D696C6C6973
.org 0x263C
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:350      STXI16 [RP3+2],RP0
.org 0x263F
    CALL 0x0F9D ; ahn8_hal.c:353      CALL c_61686E385F6D696C6C6973
.org 0x2642
    LDXI16 RP1,[RP3+2] ; ahn8_hal.c:354      LDXI16 RP1,[RP3+2]
.org 0x2645
    SUB16 RP0,RP1 ; ahn8_hal.c:355      SUB16 RP0,RP1
.org 0x2647
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:356      LDXI16 RP1,[RP3+0]
.org 0x264A
    CMP16 RP0,RP1 ; ahn8_hal.c:357      CMP16 RP0,RP1
.org 0x264C
    BHS +2 ; ahn8_hal.c:358      BHS L_41
.org 0x264E
    JR -17 ; ahn8_hal.c:362      JR L_39
.org 0x2650
    LDI16 RP0,0x0000 ; ahn8_hal.c:366      LDI16 RP0,0x0000
.org 0x2654
    JR +4 ; ahn8_hal.c:367      JR L_32
.org 0x2656
    LDI16 RP0,0x0000 ; ahn8_hal.c:369      LDI16 RP0,0
.org 0x265A
    LDI16 RP1,0x0008 ; ahn8_hal.c:371      LDI16 RP1,8
.org 0x265E
    ADD16 RP3,RP1 ; ahn8_hal.c:372      ADD16 RP3,RP1
.org 0x2660
    RET ; ahn8_hal.c:373      RET
.org 0x2661
    LDI16 RP1,0x0008 ; ahn8_hal.c:377      LDI16 RP1,8
.org 0x2665
    SUB16 RP3,RP1 ; ahn8_hal.c:378      SUB16 RP3,RP1
.org 0x2667
    LDI16 RP1,0xA000 ; ahn8_hal.c:379      LDI16 RP1,0xA000
.org 0x266B
    CMP16 RP3,RP1 ; ahn8_hal.c:380      CMP16 RP3,RP1
.org 0x266D
    BHS +3 ; ahn8_hal.c:381      BHS +3
.org 0x266F
    JMP 0x2996 ; ahn8_hal.c:382      JMP __frame_fault
.org 0x2672
    LDS16 RP0,[SP+8] ; ahn8_hal.c:383      LDS16 RP0,[SP+8]
.org 0x2675
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:384      STXI16 [RP3+0],RP0
.org 0x2678
    LDS16 RP0,[SP+6] ; ahn8_hal.c:385      LDS16 RP0,[SP+6]
.org 0x267B
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:386      STXI16 [RP3+2],RP0
.org 0x267E
    LDS16 RP0,[SP+4] ; ahn8_hal.c:387      LDS16 RP0,[SP+4]
.org 0x2681
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:388      STXI16 [RP3+4],RP0
.org 0x2684
    LDS16 RP0,[SP+2] ; ahn8_hal.c:389      LDS16 RP0,[SP+2]
.org 0x2687
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:390      STXI16 [RP3+6],RP0
.org 0x268A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:393      LDXI16 RP0,[RP3+0]
.org 0x268D
    LDI16 RP1,0x0008 ; ahn8_hal.c:394      LDI16 RP1,0x0008
.org 0x2691
    CMP16 RP0,RP1 ; ahn8_hal.c:395      CMP16 RP0,RP1
.org 0x2693
    BHS +31 ; ahn8_hal.c:396      BHS L_50
.org 0x2695
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:398      LDXI16 RP0,[RP3+4]
.org 0x2698
    LDI16 RP1,0x007F ; ahn8_hal.c:399      LDI16 RP1,0x007F
.org 0x269C
    CMP16 RP0,RP1 ; ahn8_hal.c:400      CMP16 RP0,RP1
.org 0x269E
    LDI16 RP0,0x0001 ; ahn8_hal.c:401      LDI16 RP0,1
.org 0x26A2
    BHI +4 ; ahn8_hal.c:402      BHI +4
.org 0x26A4
    LDI16 RP0,0x0000 ; ahn8_hal.c:403      LDI16 RP0,0
.org 0x26A8
    OR R0,R1 ; ahn8_hal.c:404      OR R0,R1
.org 0x26AA
    LDI16 RP0,0x0000 ; ahn8_hal.c:405      LDI16 RP0,0
.org 0x26AE
    BEQ +2 ; ahn8_hal.c:406      BEQ +2
.org 0x26B0
    INC16 RP0 ; ahn8_hal.c:407      INC16 RP0
.org 0x26B2
    JR +4 ; ahn8_hal.c:408      JR L_51
.org 0x26B4
    LDI16 RP0,0x0001 ; ahn8_hal.c:410      LDI16 RP0,1
.org 0x26B8
    OR R0,R1 ; ahn8_hal.c:412      OR R0,R1
.org 0x26BA
    BNE +31 ; ahn8_hal.c:413      BNE L_48
.org 0x26BC
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:415      LDXI16 RP0,[RP3+6]
.org 0x26BF
    LDI16 RP1,0x00FF ; ahn8_hal.c:416      LDI16 RP1,0x00FF
.org 0x26C3
    CMP16 RP0,RP1 ; ahn8_hal.c:417      CMP16 RP0,RP1
.org 0x26C5
    LDI16 RP0,0x0001 ; ahn8_hal.c:418      LDI16 RP0,1
.org 0x26C9
    BHI +4 ; ahn8_hal.c:419      BHI +4
.org 0x26CB
    LDI16 RP0,0x0000 ; ahn8_hal.c:420      LDI16 RP0,0
.org 0x26CF
    OR R0,R1 ; ahn8_hal.c:421      OR R0,R1
.org 0x26D1
    LDI16 RP0,0x0000 ; ahn8_hal.c:422      LDI16 RP0,0
.org 0x26D5
    BEQ +2 ; ahn8_hal.c:423      BEQ +2
.org 0x26D7
    INC16 RP0 ; ahn8_hal.c:424      INC16 RP0
.org 0x26D9
    JR +4 ; ahn8_hal.c:425      JR L_49
.org 0x26DB
    LDI16 RP0,0x0001 ; ahn8_hal.c:427      LDI16 RP0,1
.org 0x26DF
    OR R0,R1 ; ahn8_hal.c:429      OR R0,R1
.org 0x26E1
    BEQ +7 ; ahn8_hal.c:430      BEQ L_46
.org 0x26E3
    LDI16 RP0,0x0082 ; ahn8_hal.c:432      LDI16 RP0,0x0082
.org 0x26E7
    JMP 0x288A ; ahn8_hal.c:433      JMP L_43
.org 0x26EA
    LDI16 RP0,0xF202 ; ahn8_hal.c:436      LDI16 RP0,0xF202
.org 0x26EE
    PUSH16 RP0 ; ahn8_hal.c:437      PUSH16 RP0
.org 0x26F0
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:438      LDXI16 RP0,[RP3+0]
.org 0x26F3
    LDI R1,0x00 ; ahn8_hal.c:439      LDI R1,0
.org 0x26F6
    LDI R1,0x00 ; ahn8_hal.c:440      LDI R1,0
.org 0x26F9
    POP16 RP1 ; ahn8_hal.c:441      POP16 RP1
.org 0x26FB
    STX [RP1],R0 ; ahn8_hal.c:442      STX [RP1],R0
.org 0x26FD
    LDI16 RP0,0xF213 ; ahn8_hal.c:444      LDI16 RP0,0xF213
.org 0x2701
    PUSH16 RP0 ; ahn8_hal.c:445      PUSH16 RP0
.org 0x2703
    LDI16 RP0,0x0008 ; ahn8_hal.c:446      LDI16 RP0,0x0008
.org 0x2707
    LDI R1,0x00 ; ahn8_hal.c:447      LDI R1,0
.org 0x270A
    POP16 RP1 ; ahn8_hal.c:448      POP16 RP1
.org 0x270C
    STX [RP1],R0 ; ahn8_hal.c:449      STX [RP1],R0
.org 0x270E
    LDI16 RP0,0xF200 ; ahn8_hal.c:451      LDI16 RP0,0xF200
.org 0x2712
    PUSH16 RP0 ; ahn8_hal.c:452      PUSH16 RP0
.org 0x2714
    LDI16 RP0,0x0001 ; ahn8_hal.c:453      LDI16 RP0,0x0001
.org 0x2718
    LDI R1,0x00 ; ahn8_hal.c:454      LDI R1,0
.org 0x271B
    POP16 RP1 ; ahn8_hal.c:455      POP16 RP1
.org 0x271D
    STX [RP1],R0 ; ahn8_hal.c:456      STX [RP1],R0
.org 0x271F
    LDI16 RP0,0xF201 ; ahn8_hal.c:458      LDI16 RP0,0xF201
.org 0x2723
    PUSH16 RP0 ; ahn8_hal.c:459      PUSH16 RP0
.org 0x2725
    LDI16 RP0,0x00FF ; ahn8_hal.c:460      LDI16 RP0,0x00FF
.org 0x2729
    LDI R1,0x00 ; ahn8_hal.c:461      LDI R1,0
.org 0x272C
    POP16 RP1 ; ahn8_hal.c:462      POP16 RP1
.org 0x272E
    STX [RP1],R0 ; ahn8_hal.c:463      STX [RP1],R0
.org 0x2730
    LDI16 RP0,0xF210 ; ahn8_hal.c:465      LDI16 RP0,0xF210
.org 0x2734
    PUSH16 RP0 ; ahn8_hal.c:466      PUSH16 RP0
.org 0x2736
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:467      LDXI16 RP0,[RP3+2]
.org 0x2739
    LDI R1,0x00 ; ahn8_hal.c:468      LDI R1,0
.org 0x273C
    LDI R1,0x00 ; ahn8_hal.c:469      LDI R1,0
.org 0x273F
    POP16 RP1 ; ahn8_hal.c:470      POP16 RP1
.org 0x2741
    STX [RP1],R0 ; ahn8_hal.c:471      STX [RP1],R0
.org 0x2743
    LDI16 RP0,0xF211 ; ahn8_hal.c:473      LDI16 RP0,0xF211
.org 0x2747
    PUSH16 RP0 ; ahn8_hal.c:474      PUSH16 RP0
.org 0x2749
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:475      LDXI16 RP0,[RP3+2]
.org 0x274C
    MOV R0,R1 ; ahn8_hal.c:476      MOV R0,R1
.org 0x274E
    LDI R1,0x00 ; ahn8_hal.c:477      LDI R1,0
.org 0x2751
    LDI R1,0x00 ; ahn8_hal.c:478      LDI R1,0
.org 0x2754
    LDI R1,0x00 ; ahn8_hal.c:479      LDI R1,0
.org 0x2757
    POP16 RP1 ; ahn8_hal.c:480      POP16 RP1
.org 0x2759
    STX [RP1],R0 ; ahn8_hal.c:481      STX [RP1],R0
.org 0x275B
    LDI16 RP0,0xF212 ; ahn8_hal.c:483      LDI16 RP0,0xF212
.org 0x275F
    PUSH16 RP0 ; ahn8_hal.c:484      PUSH16 RP0
.org 0x2761
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:485      LDXI16 RP0,[RP3+4]
.org 0x2764
    LDI R1,0x00 ; ahn8_hal.c:486      LDI R1,0
.org 0x2767
    LDI R1,0x00 ; ahn8_hal.c:487      LDI R1,0
.org 0x276A
    POP16 RP1 ; ahn8_hal.c:488      POP16 RP1
.org 0x276C
    STX [RP1],R0 ; ahn8_hal.c:489      STX [RP1],R0
.org 0x276E
    LDI16 RP0,0xF214 ; ahn8_hal.c:491      LDI16 RP0,0xF214
.org 0x2772
    PUSH16 RP0 ; ahn8_hal.c:492      PUSH16 RP0
.org 0x2774
    LDI16 RP0,0x0000 ; ahn8_hal.c:493      LDI16 RP0,0x0000
.org 0x2778
    LDI R1,0x00 ; ahn8_hal.c:494      LDI R1,0
.org 0x277B
    POP16 RP1 ; ahn8_hal.c:495      POP16 RP1
.org 0x277D
    STX [RP1],R0 ; ahn8_hal.c:496      STX [RP1],R0
.org 0x277F
    LDI16 RP0,0xF215 ; ahn8_hal.c:498      LDI16 RP0,0xF215
.org 0x2783
    PUSH16 RP0 ; ahn8_hal.c:499      PUSH16 RP0
.org 0x2785
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:500      LDXI16 RP0,[RP3+6]
.org 0x2788
    LDI R1,0x00 ; ahn8_hal.c:501      LDI R1,0
.org 0x278B
    LDI R1,0x00 ; ahn8_hal.c:502      LDI R1,0
.org 0x278E
    POP16 RP1 ; ahn8_hal.c:503      POP16 RP1
.org 0x2790
    STX [RP1],R0 ; ahn8_hal.c:504      STX [RP1],R0
.org 0x2792
    LDI16 RP0,0xF216 ; ahn8_hal.c:506      LDI16 RP0,0xF216
.org 0x2796
    PUSH16 RP0 ; ahn8_hal.c:507      PUSH16 RP0
.org 0x2798
    LDI16 RP0,0x0080 ; ahn8_hal.c:508      LDI16 RP0,0x0080
.org 0x279C
    LDI R1,0x00 ; ahn8_hal.c:509      LDI R1,0
.org 0x279F
    POP16 RP1 ; ahn8_hal.c:510      POP16 RP1
.org 0x27A1
    STX [RP1],R0 ; ahn8_hal.c:511      STX [RP1],R0
.org 0x27A3
    LDI16 RP0,0xF217 ; ahn8_hal.c:513      LDI16 RP0,0xF217
.org 0x27A7
    PUSH16 RP0 ; ahn8_hal.c:514      PUSH16 RP0
.org 0x27A9
    LDI16 RP0,0x0010 ; ahn8_hal.c:515      LDI16 RP0,0x0010
.org 0x27AD
    LDI R1,0x00 ; ahn8_hal.c:516      LDI R1,0
.org 0x27B0
    POP16 RP1 ; ahn8_hal.c:517      POP16 RP1
.org 0x27B2
    STX [RP1],R0 ; ahn8_hal.c:518      STX [RP1],R0
.org 0x27B4
    LDI16 RP0,0xF218 ; ahn8_hal.c:520      LDI16 RP0,0xF218
.org 0x27B8
    PUSH16 RP0 ; ahn8_hal.c:521      PUSH16 RP0
.org 0x27BA
    LDI16 RP0,0x0000 ; ahn8_hal.c:522      LDI16 RP0,0x0000
.org 0x27BE
    LDI R1,0x00 ; ahn8_hal.c:523      LDI R1,0
.org 0x27C1
    POP16 RP1 ; ahn8_hal.c:524      POP16 RP1
.org 0x27C3
    STX [RP1],R0 ; ahn8_hal.c:525      STX [RP1],R0
.org 0x27C5
    LDI16 RP0,0xF219 ; ahn8_hal.c:527      LDI16 RP0,0xF219
.org 0x27C9
    PUSH16 RP0 ; ahn8_hal.c:528      PUSH16 RP0
.org 0x27CB
    LDI16 RP0,0x0000 ; ahn8_hal.c:529      LDI16 RP0,0x0000
.org 0x27CF
    LDI R1,0x00 ; ahn8_hal.c:530      LDI R1,0
.org 0x27D2
    POP16 RP1 ; ahn8_hal.c:531      POP16 RP1
.org 0x27D4
    STX [RP1],R0 ; ahn8_hal.c:532      STX [RP1],R0
.org 0x27D6
    LDI16 RP0,0xF21A ; ahn8_hal.c:534      LDI16 RP0,0xF21A
.org 0x27DA
    PUSH16 RP0 ; ahn8_hal.c:535      PUSH16 RP0
.org 0x27DC
    LDI16 RP0,0x0000 ; ahn8_hal.c:536      LDI16 RP0,0x0000
.org 0x27E0
    LDI R1,0x00 ; ahn8_hal.c:537      LDI R1,0
.org 0x27E3
    POP16 RP1 ; ahn8_hal.c:538      POP16 RP1
.org 0x27E5
    STX [RP1],R0 ; ahn8_hal.c:539      STX [RP1],R0
.org 0x27E7
    LDI16 RP0,0xF21B ; ahn8_hal.c:541      LDI16 RP0,0xF21B
.org 0x27EB
    PUSH16 RP0 ; ahn8_hal.c:542      PUSH16 RP0
.org 0x27ED
    LDI16 RP0,0x0000 ; ahn8_hal.c:543      LDI16 RP0,0x0000
.org 0x27F1
    LDI R1,0x00 ; ahn8_hal.c:544      LDI R1,0
.org 0x27F4
    POP16 RP1 ; ahn8_hal.c:545      POP16 RP1
.org 0x27F6
    STX [RP1],R0 ; ahn8_hal.c:546      STX [RP1],R0
.org 0x27F8
    LDI16 RP0,0xF21C ; ahn8_hal.c:548      LDI16 RP0,0xF21C
.org 0x27FC
    PUSH16 RP0 ; ahn8_hal.c:549      PUSH16 RP0
.org 0x27FE
    LDI16 RP0,0x0000 ; ahn8_hal.c:550      LDI16 RP0,0x0000
.org 0x2802
    LDI R1,0x00 ; ahn8_hal.c:551      LDI R1,0
.org 0x2805
    POP16 RP1 ; ahn8_hal.c:552      POP16 RP1
.org 0x2807
    STX [RP1],R0 ; ahn8_hal.c:553      STX [RP1],R0
.org 0x2809
    LDI16 RP0,0xF21D ; ahn8_hal.c:555      LDI16 RP0,0xF21D
.org 0x280D
    PUSH16 RP0 ; ahn8_hal.c:556      PUSH16 RP0
.org 0x280F
    LDI16 RP0,0x0000 ; ahn8_hal.c:557      LDI16 RP0,0x0000
.org 0x2813
    LDI R1,0x00 ; ahn8_hal.c:558      LDI R1,0
.org 0x2816
    POP16 RP1 ; ahn8_hal.c:559      POP16 RP1
.org 0x2818
    STX [RP1],R0 ; ahn8_hal.c:560      STX [RP1],R0
.org 0x281A
    LDI16 RP0,0xF21E ; ahn8_hal.c:562      LDI16 RP0,0xF21E
.org 0x281E
    PUSH16 RP0 ; ahn8_hal.c:563      PUSH16 RP0
.org 0x2820
    LDI16 RP0,0x00FF ; ahn8_hal.c:564      LDI16 RP0,0x00FF
.org 0x2824
    LDI R1,0x00 ; ahn8_hal.c:565      LDI R1,0
.org 0x2827
    POP16 RP1 ; ahn8_hal.c:566      POP16 RP1
.org 0x2829
    STX [RP1],R0 ; ahn8_hal.c:567      STX [RP1],R0
.org 0x282B
    LDI16 RP0,0xF21F ; ahn8_hal.c:569      LDI16 RP0,0xF21F
.org 0x282F
    PUSH16 RP0 ; ahn8_hal.c:570      PUSH16 RP0
.org 0x2831
    LDI16 RP0,0x0001 ; ahn8_hal.c:571      LDI16 RP0,0x0001
.org 0x2835
    LDI R1,0x00 ; ahn8_hal.c:572      LDI R1,0
.org 0x2838
    POP16 RP1 ; ahn8_hal.c:573      POP16 RP1
.org 0x283A
    STX [RP1],R0 ; ahn8_hal.c:574      STX [RP1],R0
.org 0x283C
    LDI16 RP0,0xF220 ; ahn8_hal.c:576      LDI16 RP0,0xF220
.org 0x2840
    PUSH16 RP0 ; ahn8_hal.c:577      PUSH16 RP0
.org 0x2842
    LDI16 RP0,0x0000 ; ahn8_hal.c:578      LDI16 RP0,0x0000
.org 0x2846
    LDI R1,0x00 ; ahn8_hal.c:579      LDI R1,0
.org 0x2849
    POP16 RP1 ; ahn8_hal.c:580      POP16 RP1
.org 0x284B
    STX [RP1],R0 ; ahn8_hal.c:581      STX [RP1],R0
.org 0x284D
    LDI16 RP0,0xF221 ; ahn8_hal.c:583      LDI16 RP0,0xF221
.org 0x2851
    PUSH16 RP0 ; ahn8_hal.c:584      PUSH16 RP0
.org 0x2853
    LDI16 RP0,0x00FF ; ahn8_hal.c:585      LDI16 RP0,0x00FF
.org 0x2857
    LDI R1,0x00 ; ahn8_hal.c:586      LDI R1,0
.org 0x285A
    POP16 RP1 ; ahn8_hal.c:587      POP16 RP1
.org 0x285C
    STX [RP1],R0 ; ahn8_hal.c:588      STX [RP1],R0
.org 0x285E
    LDI16 RP0,0xF222 ; ahn8_hal.c:590      LDI16 RP0,0xF222
.org 0x2862
    PUSH16 RP0 ; ahn8_hal.c:591      PUSH16 RP0
.org 0x2864
    LDI16 RP0,0x0002 ; ahn8_hal.c:592      LDI16 RP0,0x0002
.org 0x2868
    LDI R1,0x00 ; ahn8_hal.c:593      LDI R1,0
.org 0x286B
    POP16 RP1 ; ahn8_hal.c:594      POP16 RP1
.org 0x286D
    STX [RP1],R0 ; ahn8_hal.c:595      STX [RP1],R0
.org 0x286F
    LDI16 RP0,0xF213 ; ahn8_hal.c:597      LDI16 RP0,0xF213
.org 0x2873
    PUSH16 RP0 ; ahn8_hal.c:598      PUSH16 RP0
.org 0x2875
    LDI16 RP0,0x0003 ; ahn8_hal.c:599      LDI16 RP0,0x0003
.org 0x2879
    LDI R1,0x00 ; ahn8_hal.c:600      LDI R1,0
.org 0x287C
    POP16 RP1 ; ahn8_hal.c:601      POP16 RP1
.org 0x287E
    STX [RP1],R0 ; ahn8_hal.c:602      STX [RP1],R0
.org 0x2880
    LDI16 RP0,0x0000 ; ahn8_hal.c:604      LDI16 RP0,0x0000
.org 0x2884
    JR +4 ; ahn8_hal.c:605      JR L_43
.org 0x2886
    LDI16 RP0,0x0000 ; ahn8_hal.c:607      LDI16 RP0,0
.org 0x288A
    LDI16 RP1,0x0008 ; ahn8_hal.c:609      LDI16 RP1,8
.org 0x288E
    ADD16 RP3,RP1 ; ahn8_hal.c:610      ADD16 RP3,RP1
.org 0x2890
    RET ; ahn8_hal.c:611      RET
.org 0x2891
    LDI16 RP1,0x0008 ; ahn8_hal.c:615      LDI16 RP1,8
.org 0x2895
    SUB16 RP3,RP1 ; ahn8_hal.c:616      SUB16 RP3,RP1
.org 0x2897
    LDI16 RP1,0xA000 ; ahn8_hal.c:617      LDI16 RP1,0xA000
.org 0x289B
    CMP16 RP3,RP1 ; ahn8_hal.c:618      CMP16 RP3,RP1
.org 0x289D
    BHS +3 ; ahn8_hal.c:619      BHS +3
.org 0x289F
    JMP 0x2996 ; ahn8_hal.c:620      JMP __frame_fault
.org 0x28A2
    LDS16 RP0,[SP+2] ; ahn8_hal.c:621      LDS16 RP0,[SP+2]
.org 0x28A5
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:622      STXI16 [RP3+0],RP0
.org 0x28A8
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:625      LDXI16 RP0,[RP3+0]
.org 0x28AB
    LDI16 RP1,0x0008 ; ahn8_hal.c:626      LDI16 RP1,0x0008
.org 0x28AF
    CMP16 RP0,RP1 ; ahn8_hal.c:627      CMP16 RP0,RP1
.org 0x28B1
    BLO +6 ; ahn8_hal.c:628      BLO L_55
.org 0x28B3
    LDI16 RP0,0x0082 ; ahn8_hal.c:630      LDI16 RP0,0x0082
.org 0x28B7
    JR +46 ; ahn8_hal.c:631      JR L_52
.org 0x28B9
    LDI16 RP0,0xF202 ; ahn8_hal.c:634      LDI16 RP0,0xF202
.org 0x28BD
    PUSH16 RP0 ; ahn8_hal.c:635      PUSH16 RP0
.org 0x28BF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:636      LDXI16 RP0,[RP3+0]
.org 0x28C2
    LDI R1,0x00 ; ahn8_hal.c:637      LDI R1,0
.org 0x28C5
    LDI R1,0x00 ; ahn8_hal.c:638      LDI R1,0
.org 0x28C8
    POP16 RP1 ; ahn8_hal.c:639      POP16 RP1
.org 0x28CA
    STX [RP1],R0 ; ahn8_hal.c:640      STX [RP1],R0
.org 0x28CC
    LDI16 RP0,0xF213 ; ahn8_hal.c:642      LDI16 RP0,0xF213
.org 0x28D0
    PUSH16 RP0 ; ahn8_hal.c:643      PUSH16 RP0
.org 0x28D2
    LDI16 RP0,0x0004 ; ahn8_hal.c:644      LDI16 RP0,0x0004
.org 0x28D6
    LDI R1,0x00 ; ahn8_hal.c:645      LDI R1,0
.org 0x28D9
    POP16 RP1 ; ahn8_hal.c:646      POP16 RP1
.org 0x28DB
    STX [RP1],R0 ; ahn8_hal.c:647      STX [RP1],R0
.org 0x28DD
    LDI16 RP0,0x0000 ; ahn8_hal.c:649      LDI16 RP0,0x0000
.org 0x28E1
    JR +4 ; ahn8_hal.c:650      JR L_52
.org 0x28E3
    LDI16 RP0,0x0000 ; ahn8_hal.c:652      LDI16 RP0,0
.org 0x28E7
    LDI16 RP1,0x0008 ; ahn8_hal.c:654      LDI16 RP1,8
.org 0x28EB
    ADD16 RP3,RP1 ; ahn8_hal.c:655      ADD16 RP3,RP1
.org 0x28ED
    RET ; ahn8_hal.c:656      RET
.org 0x28EE
    LDI16 RP1,0x0008 ; ahn8_hal.c:660      LDI16 RP1,8
.org 0x28F2
    SUB16 RP3,RP1 ; ahn8_hal.c:661      SUB16 RP3,RP1
.org 0x28F4
    LDI16 RP1,0xA000 ; ahn8_hal.c:662      LDI16 RP1,0xA000
.org 0x28F8
    CMP16 RP3,RP1 ; ahn8_hal.c:663      CMP16 RP3,RP1
.org 0x28FA
    BHS +3 ; ahn8_hal.c:664      BHS +3
.org 0x28FC
    JMP 0x2996 ; ahn8_hal.c:665      JMP __frame_fault
.org 0x28FF
    LDS16 RP0,[SP+2] ; ahn8_hal.c:666      LDS16 RP0,[SP+2]
.org 0x2902
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:667      STXI16 [RP3+0],RP0
.org 0x2905
    LDI16 RP0,0xF107 ; ahn8_hal.c:670      LDI16 RP0,0xF107
.org 0x2909
    PUSH16 RP0 ; ahn8_hal.c:671      PUSH16 RP0
.org 0x290B
    LDI16 RP0,0x0001 ; ahn8_hal.c:672      LDI16 RP0,0x0001
.org 0x290F
    LDI R1,0x00 ; ahn8_hal.c:673      LDI R1,0
.org 0x2912
    POP16 RP1 ; ahn8_hal.c:674      POP16 RP1
.org 0x2914
    STX [RP1],R0 ; ahn8_hal.c:675      STX [RP1],R0
.org 0x2916
    LDI16 RP0,0xF104 ; ahn8_hal.c:676      LDI16 RP0,0xF104
.org 0x291A
    PUSH16 RP0 ; ahn8_hal.c:677      PUSH16 RP0
.org 0x291C
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:678      LDXI16 RP0,[RP3+0]
.org 0x291F
    LDI R1,0x00 ; ahn8_hal.c:679      LDI R1,0
.org 0x2922
    LDI R1,0x00 ; ahn8_hal.c:680      LDI R1,0
.org 0x2925
    POP16 RP1 ; ahn8_hal.c:681      POP16 RP1
.org 0x2927
    STX [RP1],R0 ; ahn8_hal.c:682      STX [RP1],R0
.org 0x2929
    LDI16 RP0,0xF105 ; ahn8_hal.c:683      LDI16 RP0,0xF105
.org 0x292D
    PUSH16 RP0 ; ahn8_hal.c:684      PUSH16 RP0
.org 0x292F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:685      LDXI16 RP0,[RP3+0]
.org 0x2932
    MOV R0,R1 ; ahn8_hal.c:686      MOV R0,R1
.org 0x2934
    LDI R1,0x00 ; ahn8_hal.c:687      LDI R1,0
.org 0x2937
    LDI R1,0x00 ; ahn8_hal.c:688      LDI R1,0
.org 0x293A
    LDI R1,0x00 ; ahn8_hal.c:689      LDI R1,0
.org 0x293D
    POP16 RP1 ; ahn8_hal.c:690      POP16 RP1
.org 0x293F
    STX [RP1],R0 ; ahn8_hal.c:691      STX [RP1],R0
.org 0x2941
    LDI16 RP0,0x0000 ; ahn8_hal.c:693      LDI16 RP0,0
.org 0x2945
    LDI16 RP1,0x0008 ; ahn8_hal.c:695      LDI16 RP1,8
.org 0x2949
    ADD16 RP3,RP1 ; ahn8_hal.c:696      ADD16 RP3,RP1
.org 0x294B
    RET ; ahn8_hal.c:697      RET
.org 0x294C
    LDI16 RP1,0x0008 ; ahn8_hal.c:701      LDI16 RP1,8
.org 0x2950
    SUB16 RP3,RP1 ; ahn8_hal.c:702      SUB16 RP3,RP1
.org 0x2952
    LDI16 RP1,0xA000 ; ahn8_hal.c:703      LDI16 RP1,0xA000
.org 0x2956
    CMP16 RP3,RP1 ; ahn8_hal.c:704      CMP16 RP3,RP1
.org 0x2958
    BLO +60 ; ahn8_hal.c:705      BLO __frame_fault
.org 0x295A
    LDS16 RP0,[SP+2] ; ahn8_hal.c:707      LDS16 RP0,[SP+2]
.org 0x295D
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:708      STXI16 [RP3+0],RP0
.org 0x2960
    LDI16 RP0,0xF106 ; ahn8_hal.c:711      LDI16 RP0,0xF106
.org 0x2964
    PUSH16 RP0 ; ahn8_hal.c:712      PUSH16 RP0
.org 0x2966
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:713      LDXI16 RP0,[RP3+0]
.org 0x2969
    LDI R1,0x00 ; ahn8_hal.c:714      LDI R1,0
.org 0x296C
    LDI R1,0x00 ; ahn8_hal.c:715      LDI R1,0
.org 0x296F
    POP16 RP1 ; ahn8_hal.c:716      POP16 RP1
.org 0x2971
    STX [RP1],R0 ; ahn8_hal.c:717      STX [RP1],R0
.org 0x2973
    LDI16 RP0,0xF106 ; ahn8_hal.c:718      LDI16 RP0,0xF106
.org 0x2977
    PUSH16 RP0 ; ahn8_hal.c:719      PUSH16 RP0
.org 0x2979
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:720      LDXI16 RP0,[RP3+0]
.org 0x297C
    MOV R0,R1 ; ahn8_hal.c:721      MOV R0,R1
.org 0x297E
    LDI R1,0x00 ; ahn8_hal.c:722      LDI R1,0
.org 0x2981
    LDI R1,0x00 ; ahn8_hal.c:723      LDI R1,0
.org 0x2984
    LDI R1,0x00 ; ahn8_hal.c:724      LDI R1,0
.org 0x2987
    POP16 RP1 ; ahn8_hal.c:725      POP16 RP1
.org 0x2989
    STX [RP1],R0 ; ahn8_hal.c:726      STX [RP1],R0
.org 0x298B
    LDI16 RP0,0x0000 ; ahn8_hal.c:728      LDI16 RP0,0
.org 0x298F
    LDI16 RP1,0x0008 ; ahn8_hal.c:730      LDI16 RP1,8
.org 0x2993
    ADD16 RP3,RP1 ; ahn8_hal.c:731      ADD16 RP3,RP1
.org 0x2995
    RET ; ahn8_hal.c:732      RET
.org 0x2996
    HALT ; ahn8_hal.c:734      HALT
.org 0x2997
    JR -3 ; ahn8_hal.c:735      JR __frame_fault
.org 0x2999
    RET ; ahn8_fs.c:52      RET
.org 0x299A
    LDI16 RP1,0x002A ; ahn8_fs.c:56      LDI16 RP1,42
.org 0x299E
    SUB16 RP3,RP1 ; ahn8_fs.c:57      SUB16 RP3,RP1
.org 0x29A0
    LDI16 RP1,0xA000 ; ahn8_fs.c:58      LDI16 RP1,0xA000
.org 0x29A4
    CMP16 RP3,RP1 ; ahn8_fs.c:59      CMP16 RP3,RP1
.org 0x29A6
    BHS +3 ; ahn8_fs.c:60      BHS +3
.org 0x29A8
    JMP 0x43EA ; ahn8_fs.c:61      JMP __frame_fault
.org 0x29AB
    LDI16 RP0,0x0000 ; ahn8_fs.c:77      LDI16 RP0,0x0000
.org 0x29AF
    LDI R1,0x00 ; ahn8_fs.c:78      LDI R1,0
.org 0x29B2
    ST [0x8BFB],R0 ; ahn8_fs.c:79      ST [g_mounted_562+0],R0
.org 0x29B6
    LDI16 RP0,0x0000 ; ahn8_fs.c:80      LDI16 RP0,0x0000
.org 0x29BA
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:81      ST16 [g_mode_554+0],RP0
.org 0x29BE
    LDI16 RP0,0x0000 ; ahn8_fs.c:82      LDI16 RP0,0x0000
.org 0x29C2
    LDI R1,0x00 ; ahn8_fs.c:83      LDI R1,0
.org 0x29C5
    ST [0x8BFC],R0 ; ahn8_fs.c:84      ST [g_cache_valid_563+0],R0
.org 0x29C9
    CALL 0x0FA3 ; ahn8_fs.c:86      CALL c_61686E385F73645F696E6974
.org 0x29CC
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:87      STXI16 [RP3+32],RP0
.org 0x29CF
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:88      LDXI16 RP0,[RP3+32]
.org 0x29D2
    OR R0,R1 ; ahn8_fs.c:89      OR R0,R1
.org 0x29D4
    BEQ +6 ; ahn8_fs.c:90      BEQ L_17
.org 0x29D6
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:92      LDXI16 RP0,[RP3+32]
.org 0x29D9
    JMP 0x30BE ; ahn8_fs.c:93      JMP L_1
.org 0x29DC
    LDI16 RP0,0x0004 ; ahn8_fs.c:96      LDI16 RP0,4
.org 0x29E0
    ADD16 RP0,RP3 ; ahn8_fs.c:97      ADD16 RP0,RP3
.org 0x29E2
    PUSH16 RP0 ; ahn8_fs.c:98      PUSH16 RP0
.org 0x29E4
    LDI16 RP0,0x0000 ; ahn8_fs.c:99      LDI16 RP0,0x0000
.org 0x29E8
    PUSH16 RP0 ; ahn8_fs.c:100      PUSH16 RP0
.org 0x29EA
    CALL 0x0FAC ; ahn8_fs.c:101      CALL c_61686E385F73645F6361706163697479
.org 0x29ED
    ADJSP +2 ; ahn8_fs.c:102      ADJSP +2
.org 0x29EF
    PUSH16 RP0 ; ahn8_fs.c:103      PUSH16 RP0
.org 0x29F1
    LDI16 RP0,0x0001 ; ahn8_fs.c:104      LDI16 RP0,0x0001
.org 0x29F5
    PUSH16 RP0 ; ahn8_fs.c:105      PUSH16 RP0
.org 0x29F7
    CALL 0x0FAC ; ahn8_fs.c:106      CALL c_61686E385F73645F6361706163697479
.org 0x29FA
    ADJSP +2 ; ahn8_fs.c:107      ADJSP +2
.org 0x29FC
    PUSH16 RP0 ; ahn8_fs.c:108      PUSH16 RP0
.org 0x29FE
    CALL 0x395E ; ahn8_fs.c:109      CALL fn_set32_58
.org 0x2A01
    ADJSP +6 ; ahn8_fs.c:110      ADJSP +6
.org 0x2A03
    MOV16 RP0,RP3 ; ahn8_fs.c:112      MOV16 RP0,RP3
.org 0x2A05
    PUSH16 RP0 ; ahn8_fs.c:113      PUSH16 RP0
.org 0x2A07
    LDI16 RP0,0x0000 ; ahn8_fs.c:114      LDI16 RP0,0x0000
.org 0x2A0B
    PUSH16 RP0 ; ahn8_fs.c:115      PUSH16 RP0
.org 0x2A0D
    LDI16 RP0,0x0000 ; ahn8_fs.c:116      LDI16 RP0,0x0000
.org 0x2A11
    PUSH16 RP0 ; ahn8_fs.c:117      PUSH16 RP0
.org 0x2A13
    CALL 0x395E ; ahn8_fs.c:118      CALL fn_set32_58
.org 0x2A16
    ADJSP +6 ; ahn8_fs.c:119      ADJSP +6
.org 0x2A18
    MOV16 RP0,RP3 ; ahn8_fs.c:120      MOV16 RP0,RP3
.org 0x2A1A
    PUSH16 RP0 ; ahn8_fs.c:121      PUSH16 RP0
.org 0x2A1C
    CALL 0x3E3E ; ahn8_fs.c:122      CALL fn_block_67
.org 0x2A1F
    ADJSP +2 ; ahn8_fs.c:123      ADJSP +2
.org 0x2A21
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:124      STXI16 [RP3+32],RP0
.org 0x2A24
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:125      LDXI16 RP0,[RP3+32]
.org 0x2A27
    OR R0,R1 ; ahn8_fs.c:126      OR R0,R1
.org 0x2A29
    BEQ +6 ; ahn8_fs.c:127      BEQ L_19
.org 0x2A2B
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:129      LDXI16 RP0,[RP3+32]
.org 0x2A2E
    JMP 0x30BE ; ahn8_fs.c:130      JMP L_1
.org 0x2A31
    LDI16 RP0,0x01FE ; ahn8_fs.c:133      LDI16 RP0,0x01FE
.org 0x2A35
    PUSH16 RP0 ; ahn8_fs.c:134      PUSH16 RP0
.org 0x2A37
    CALL 0x38AF ; ahn8_fs.c:135      CALL fn_word_at_56
.org 0x2A3A
    ADJSP +2 ; ahn8_fs.c:136      ADJSP +2
.org 0x2A3C
    LDI16 RP1,0xAA55 ; ahn8_fs.c:137      LDI16 RP1,0xAA55
.org 0x2A40
    CMP16 RP0,RP1 ; ahn8_fs.c:138      CMP16 RP0,RP1
.org 0x2A42
    BEQ +7 ; ahn8_fs.c:139      BEQ L_21
.org 0x2A44
    LDI16 RP0,0x0101 ; ahn8_fs.c:141      LDI16 RP0,0x0101
.org 0x2A48
    JMP 0x30BE ; ahn8_fs.c:142      JMP L_1
.org 0x2A4B
    LDI16 RP0,0x89C9 ; ahn8_fs.c:145      LDI16 RP0,g_sector_0
.org 0x2A4F
    LDI16 RP1,0x01C2 ; ahn8_fs.c:146      LDI16 RP1,0x01C2
.org 0x2A53
    ADD16 RP0,RP1 ; ahn8_fs.c:147      ADD16 RP0,RP1
.org 0x2A55
    LDX R0,[RP0] ; ahn8_fs.c:148      LDX R0,[RP0]
.org 0x2A57
    LDI R1,0x00 ; ahn8_fs.c:149      LDI R1,0
.org 0x2A5A
    LDI16 RP1,0x000B ; ahn8_fs.c:150      LDI16 RP1,0x000B
.org 0x2A5E
    CMP16 RP0,RP1 ; ahn8_fs.c:151      CMP16 RP0,RP1
.org 0x2A60
    BEQ +43 ; ahn8_fs.c:152      BEQ L_25
.org 0x2A62
    LDI16 RP0,0x89C9 ; ahn8_fs.c:154      LDI16 RP0,g_sector_0
.org 0x2A66
    LDI16 RP1,0x01C2 ; ahn8_fs.c:155      LDI16 RP1,0x01C2
.org 0x2A6A
    ADD16 RP0,RP1 ; ahn8_fs.c:156      ADD16 RP0,RP1
.org 0x2A6C
    LDX R0,[RP0] ; ahn8_fs.c:157      LDX R0,[RP0]
.org 0x2A6E
    LDI R1,0x00 ; ahn8_fs.c:158      LDI R1,0
.org 0x2A71
    LDI16 RP1,0x000C ; ahn8_fs.c:159      LDI16 RP1,0x000C
.org 0x2A75
    CMP16 RP0,RP1 ; ahn8_fs.c:160      CMP16 RP0,RP1
.org 0x2A77
    LDI16 RP0,0x0001 ; ahn8_fs.c:161      LDI16 RP0,1
.org 0x2A7B
    BNE +4 ; ahn8_fs.c:162      BNE +4
.org 0x2A7D
    LDI16 RP0,0x0000 ; ahn8_fs.c:163      LDI16 RP0,0
.org 0x2A81
    OR R0,R1 ; ahn8_fs.c:164      OR R0,R1
.org 0x2A83
    LDI16 RP0,0x0000 ; ahn8_fs.c:165      LDI16 RP0,0
.org 0x2A87
    BEQ +2 ; ahn8_fs.c:166      BEQ +2
.org 0x2A89
    INC16 RP0 ; ahn8_fs.c:167      INC16 RP0
.org 0x2A8B
    JR +4 ; ahn8_fs.c:168      JR L_26
.org 0x2A8D
    LDI16 RP0,0x0000 ; ahn8_fs.c:170      LDI16 RP0,0
.org 0x2A91
    OR R0,R1 ; ahn8_fs.c:172      OR R0,R1
.org 0x2A93
    BEQ +7 ; ahn8_fs.c:173      BEQ L_23
.org 0x2A95
    LDI16 RP0,0x0101 ; ahn8_fs.c:175      LDI16 RP0,0x0101
.org 0x2A99
    JMP 0x30BE ; ahn8_fs.c:176      JMP L_1
.org 0x2A9C
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:179      LDI16 RP0,g_partition_512
.org 0x2AA0
    PUSH16 RP0 ; ahn8_fs.c:180      PUSH16 RP0
.org 0x2AA2
    LDI16 RP0,0x01C6 ; ahn8_fs.c:181      LDI16 RP0,0x01C6
.org 0x2AA6
    PUSH16 RP0 ; ahn8_fs.c:182      PUSH16 RP0
.org 0x2AA8
    CALL 0x3906 ; ahn8_fs.c:183      CALL fn_read32_57
.org 0x2AAB
    ADJSP +4 ; ahn8_fs.c:184      ADJSP +4
.org 0x2AAD
    LDI16 RP0,0x0008 ; ahn8_fs.c:185      LDI16 RP0,8
.org 0x2AB1
    ADD16 RP0,RP3 ; ahn8_fs.c:186      ADD16 RP0,RP3
.org 0x2AB3
    PUSH16 RP0 ; ahn8_fs.c:187      PUSH16 RP0
.org 0x2AB5
    LDI16 RP0,0x01CA ; ahn8_fs.c:188      LDI16 RP0,0x01CA
.org 0x2AB9
    PUSH16 RP0 ; ahn8_fs.c:189      PUSH16 RP0
.org 0x2ABB
    CALL 0x3906 ; ahn8_fs.c:190      CALL fn_read32_57
.org 0x2ABE
    ADJSP +4 ; ahn8_fs.c:191      ADJSP +4
.org 0x2AC0
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:193      LDI16 RP0,g_partition_512
.org 0x2AC4
    LDI16 RP1,0x0002 ; ahn8_fs.c:194      LDI16 RP1,2
.org 0x2AC8
    ADD16 RP0,RP1 ; ahn8_fs.c:195      ADD16 RP0,RP1
.org 0x2ACA
    LDX16 RP0,[RP0] ; ahn8_fs.c:196      LDX16 RP0,[RP0]
.org 0x2ACC
    OR R0,R1 ; ahn8_fs.c:197      OR R0,R1
.org 0x2ACE
    BNE +34 ; ahn8_fs.c:198      BNE L_29
.org 0x2AD0
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:200      LDI16 RP0,g_partition_512
.org 0x2AD4
    LDX16 RP0,[RP0] ; ahn8_fs.c:201      LDX16 RP0,[RP0]
.org 0x2AD6
    LDI16 RP1,0x0040 ; ahn8_fs.c:202      LDI16 RP1,0x0040
.org 0x2ADA
    CMP16 RP0,RP1 ; ahn8_fs.c:203      CMP16 RP0,RP1
.org 0x2ADC
    LDI16 RP0,0x0001 ; ahn8_fs.c:204      LDI16 RP0,1
.org 0x2AE0
    BLO +4 ; ahn8_fs.c:205      BLO +4
.org 0x2AE2
    LDI16 RP0,0x0000 ; ahn8_fs.c:206      LDI16 RP0,0
.org 0x2AE6
    OR R0,R1 ; ahn8_fs.c:207      OR R0,R1
.org 0x2AE8
    LDI16 RP0,0x0000 ; ahn8_fs.c:208      LDI16 RP0,0
.org 0x2AEC
    BEQ +2 ; ahn8_fs.c:209      BEQ +2
.org 0x2AEE
    INC16 RP0 ; ahn8_fs.c:210      INC16 RP0
.org 0x2AF0
    JR +4 ; ahn8_fs.c:211      JR L_30
.org 0x2AF2
    LDI16 RP0,0x0000 ; ahn8_fs.c:213      LDI16 RP0,0
.org 0x2AF6
    OR R0,R1 ; ahn8_fs.c:215      OR R0,R1
.org 0x2AF8
    BEQ +7 ; ahn8_fs.c:216      BEQ L_27
.org 0x2AFA
    LDI16 RP0,0x0101 ; ahn8_fs.c:218      LDI16 RP0,0x0101
.org 0x2AFE
    JMP 0x30BE ; ahn8_fs.c:219      JMP L_1
.org 0x2B01
    LDI16 RP0,0x000C ; ahn8_fs.c:222      LDI16 RP0,12
.org 0x2B05
    ADD16 RP0,RP3 ; ahn8_fs.c:223      ADD16 RP0,RP3
.org 0x2B07
    PUSH16 RP0 ; ahn8_fs.c:224      PUSH16 RP0
.org 0x2B09
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:225      LDI16 RP0,g_partition_512
.org 0x2B0D
    PUSH16 RP0 ; ahn8_fs.c:226      PUSH16 RP0
.org 0x2B0F
    LDI16 RP0,0x0008 ; ahn8_fs.c:227      LDI16 RP0,8
.org 0x2B13
    ADD16 RP0,RP3 ; ahn8_fs.c:228      ADD16 RP0,RP3
.org 0x2B15
    PUSH16 RP0 ; ahn8_fs.c:229      PUSH16 RP0
.org 0x2B17
    CALL 0x3B00 ; ahn8_fs.c:230      CALL fn_add32_62
.org 0x2B1A
    ADJSP +6 ; ahn8_fs.c:231      ADJSP +6
.org 0x2B1C
    OR R0,R1 ; ahn8_fs.c:232      OR R0,R1
.org 0x2B1E
    BNE +33 ; ahn8_fs.c:233      BNE L_33
.org 0x2B20
    LDI16 RP0,0x0004 ; ahn8_fs.c:235      LDI16 RP0,4
.org 0x2B24
    ADD16 RP0,RP3 ; ahn8_fs.c:236      ADD16 RP0,RP3
.org 0x2B26
    PUSH16 RP0 ; ahn8_fs.c:237      PUSH16 RP0
.org 0x2B28
    LDI16 RP0,0x000C ; ahn8_fs.c:238      LDI16 RP0,12
.org 0x2B2C
    ADD16 RP0,RP3 ; ahn8_fs.c:239      ADD16 RP0,RP3
.org 0x2B2E
    PUSH16 RP0 ; ahn8_fs.c:240      PUSH16 RP0
.org 0x2B30
    CALL 0x3A70 ; ahn8_fs.c:241      CALL fn_lt32_61
.org 0x2B33
    ADJSP +4 ; ahn8_fs.c:242      ADJSP +4
.org 0x2B35
    OR R0,R1 ; ahn8_fs.c:243      OR R0,R1
.org 0x2B37
    LDI16 RP0,0x0000 ; ahn8_fs.c:244      LDI16 RP0,0
.org 0x2B3B
    BEQ +2 ; ahn8_fs.c:245      BEQ +2
.org 0x2B3D
    INC16 RP0 ; ahn8_fs.c:246      INC16 RP0
.org 0x2B3F
    JR +4 ; ahn8_fs.c:247      JR L_34
.org 0x2B41
    LDI16 RP0,0x0001 ; ahn8_fs.c:249      LDI16 RP0,1
.org 0x2B45
    OR R0,R1 ; ahn8_fs.c:251      OR R0,R1
.org 0x2B47
    BEQ +7 ; ahn8_fs.c:252      BEQ L_31
.org 0x2B49
    LDI16 RP0,0x0101 ; ahn8_fs.c:254      LDI16 RP0,0x0101
.org 0x2B4D
    JMP 0x30BE ; ahn8_fs.c:255      JMP L_1
.org 0x2B50
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:258      LDI16 RP0,g_partition_512
.org 0x2B54
    PUSH16 RP0 ; ahn8_fs.c:259      PUSH16 RP0
.org 0x2B56
    CALL 0x3E3E ; ahn8_fs.c:260      CALL fn_block_67
.org 0x2B59
    ADJSP +2 ; ahn8_fs.c:261      ADJSP +2
.org 0x2B5B
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:262      STXI16 [RP3+32],RP0
.org 0x2B5E
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:263      LDXI16 RP0,[RP3+32]
.org 0x2B61
    OR R0,R1 ; ahn8_fs.c:264      OR R0,R1
.org 0x2B63
    BEQ +6 ; ahn8_fs.c:265      BEQ L_35
.org 0x2B65
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:267      LDXI16 RP0,[RP3+32]
.org 0x2B68
    JMP 0x30BE ; ahn8_fs.c:268      JMP L_1
.org 0x2B6B
    LDI16 RP0,0x01FE ; ahn8_fs.c:271      LDI16 RP0,0x01FE
.org 0x2B6F
    PUSH16 RP0 ; ahn8_fs.c:272      PUSH16 RP0
.org 0x2B71
    CALL 0x38AF ; ahn8_fs.c:273      CALL fn_word_at_56
.org 0x2B74
    ADJSP +2 ; ahn8_fs.c:274      ADJSP +2
.org 0x2B76
    LDI16 RP1,0xAA55 ; ahn8_fs.c:275      LDI16 RP1,0xAA55
.org 0x2B7A
    CMP16 RP0,RP1 ; ahn8_fs.c:276      CMP16 RP0,RP1
.org 0x2B7C
    BNE +39 ; ahn8_fs.c:277      BNE L_47
.org 0x2B7E
    LDI16 RP0,0x000B ; ahn8_fs.c:279      LDI16 RP0,0x000B
.org 0x2B82
    PUSH16 RP0 ; ahn8_fs.c:280      PUSH16 RP0
.org 0x2B84
    CALL 0x38AF ; ahn8_fs.c:281      CALL fn_word_at_56
.org 0x2B87
    ADJSP +2 ; ahn8_fs.c:282      ADJSP +2
.org 0x2B89
    LDI16 RP1,0x0200 ; ahn8_fs.c:283      LDI16 RP1,0x0200
.org 0x2B8D
    CMP16 RP0,RP1 ; ahn8_fs.c:284      CMP16 RP0,RP1
.org 0x2B8F
    LDI16 RP0,0x0001 ; ahn8_fs.c:285      LDI16 RP0,1
.org 0x2B93
    BNE +4 ; ahn8_fs.c:286      BNE +4
.org 0x2B95
    LDI16 RP0,0x0000 ; ahn8_fs.c:287      LDI16 RP0,0
.org 0x2B99
    OR R0,R1 ; ahn8_fs.c:288      OR R0,R1
.org 0x2B9B
    LDI16 RP0,0x0000 ; ahn8_fs.c:289      LDI16 RP0,0
.org 0x2B9F
    BEQ +2 ; ahn8_fs.c:290      BEQ +2
.org 0x2BA1
    INC16 RP0 ; ahn8_fs.c:291      INC16 RP0
.org 0x2BA3
    JR +4 ; ahn8_fs.c:292      JR L_48
.org 0x2BA5
    LDI16 RP0,0x0001 ; ahn8_fs.c:294      LDI16 RP0,1
.org 0x2BA9
    OR R0,R1 ; ahn8_fs.c:296      OR R0,R1
.org 0x2BAB
    BNE +39 ; ahn8_fs.c:297      BNE L_45
.org 0x2BAD
    LDI16 RP0,0x0011 ; ahn8_fs.c:299      LDI16 RP0,0x0011
.org 0x2BB1
    PUSH16 RP0 ; ahn8_fs.c:300      PUSH16 RP0
.org 0x2BB3
    CALL 0x38AF ; ahn8_fs.c:301      CALL fn_word_at_56
.org 0x2BB6
    ADJSP +2 ; ahn8_fs.c:302      ADJSP +2
.org 0x2BB8
    LDI16 RP1,0x0000 ; ahn8_fs.c:303      LDI16 RP1,0x0000
.org 0x2BBC
    CMP16 RP0,RP1 ; ahn8_fs.c:304      CMP16 RP0,RP1
.org 0x2BBE
    LDI16 RP0,0x0001 ; ahn8_fs.c:305      LDI16 RP0,1
.org 0x2BC2
    BNE +4 ; ahn8_fs.c:306      BNE +4
.org 0x2BC4
    LDI16 RP0,0x0000 ; ahn8_fs.c:307      LDI16 RP0,0
.org 0x2BC8
    OR R0,R1 ; ahn8_fs.c:308      OR R0,R1
.org 0x2BCA
    LDI16 RP0,0x0000 ; ahn8_fs.c:309      LDI16 RP0,0
.org 0x2BCE
    BEQ +2 ; ahn8_fs.c:310      BEQ +2
.org 0x2BD0
    INC16 RP0 ; ahn8_fs.c:311      INC16 RP0
.org 0x2BD2
    JR +4 ; ahn8_fs.c:312      JR L_46
.org 0x2BD4
    LDI16 RP0,0x0001 ; ahn8_fs.c:314      LDI16 RP0,1
.org 0x2BD8
    OR R0,R1 ; ahn8_fs.c:316      OR R0,R1
.org 0x2BDA
    BNE +39 ; ahn8_fs.c:317      BNE L_43
.org 0x2BDC
    LDI16 RP0,0x0013 ; ahn8_fs.c:319      LDI16 RP0,0x0013
.org 0x2BE0
    PUSH16 RP0 ; ahn8_fs.c:320      PUSH16 RP0
.org 0x2BE2
    CALL 0x38AF ; ahn8_fs.c:321      CALL fn_word_at_56
.org 0x2BE5
    ADJSP +2 ; ahn8_fs.c:322      ADJSP +2
.org 0x2BE7
    LDI16 RP1,0x0000 ; ahn8_fs.c:323      LDI16 RP1,0x0000
.org 0x2BEB
    CMP16 RP0,RP1 ; ahn8_fs.c:324      CMP16 RP0,RP1
.org 0x2BED
    LDI16 RP0,0x0001 ; ahn8_fs.c:325      LDI16 RP0,1
.org 0x2BF1
    BNE +4 ; ahn8_fs.c:326      BNE +4
.org 0x2BF3
    LDI16 RP0,0x0000 ; ahn8_fs.c:327      LDI16 RP0,0
.org 0x2BF7
    OR R0,R1 ; ahn8_fs.c:328      OR R0,R1
.org 0x2BF9
    LDI16 RP0,0x0000 ; ahn8_fs.c:329      LDI16 RP0,0
.org 0x2BFD
    BEQ +2 ; ahn8_fs.c:330      BEQ +2
.org 0x2BFF
    INC16 RP0 ; ahn8_fs.c:331      INC16 RP0
.org 0x2C01
    JR +4 ; ahn8_fs.c:332      JR L_44
.org 0x2C03
    LDI16 RP0,0x0001 ; ahn8_fs.c:334      LDI16 RP0,1
.org 0x2C07
    OR R0,R1 ; ahn8_fs.c:336      OR R0,R1
.org 0x2C09
    BNE +39 ; ahn8_fs.c:337      BNE L_41
.org 0x2C0B
    LDI16 RP0,0x0016 ; ahn8_fs.c:339      LDI16 RP0,0x0016
.org 0x2C0F
    PUSH16 RP0 ; ahn8_fs.c:340      PUSH16 RP0
.org 0x2C11
    CALL 0x38AF ; ahn8_fs.c:341      CALL fn_word_at_56
.org 0x2C14
    ADJSP +2 ; ahn8_fs.c:342      ADJSP +2
.org 0x2C16
    LDI16 RP1,0x0000 ; ahn8_fs.c:343      LDI16 RP1,0x0000
.org 0x2C1A
    CMP16 RP0,RP1 ; ahn8_fs.c:344      CMP16 RP0,RP1
.org 0x2C1C
    LDI16 RP0,0x0001 ; ahn8_fs.c:345      LDI16 RP0,1
.org 0x2C20
    BNE +4 ; ahn8_fs.c:346      BNE +4
.org 0x2C22
    LDI16 RP0,0x0000 ; ahn8_fs.c:347      LDI16 RP0,0
.org 0x2C26
    OR R0,R1 ; ahn8_fs.c:348      OR R0,R1
.org 0x2C28
    LDI16 RP0,0x0000 ; ahn8_fs.c:349      LDI16 RP0,0
.org 0x2C2C
    BEQ +2 ; ahn8_fs.c:350      BEQ +2
.org 0x2C2E
    INC16 RP0 ; ahn8_fs.c:351      INC16 RP0
.org 0x2C30
    JR +4 ; ahn8_fs.c:352      JR L_42
.org 0x2C32
    LDI16 RP0,0x0001 ; ahn8_fs.c:354      LDI16 RP0,1
.org 0x2C36
    OR R0,R1 ; ahn8_fs.c:356      OR R0,R1
.org 0x2C38
    BNE +39 ; ahn8_fs.c:357      BNE L_39
.org 0x2C3A
    LDI16 RP0,0x002A ; ahn8_fs.c:359      LDI16 RP0,0x002A
.org 0x2C3E
    PUSH16 RP0 ; ahn8_fs.c:360      PUSH16 RP0
.org 0x2C40
    CALL 0x38AF ; ahn8_fs.c:361      CALL fn_word_at_56
.org 0x2C43
    ADJSP +2 ; ahn8_fs.c:362      ADJSP +2
.org 0x2C45
    LDI16 RP1,0x0000 ; ahn8_fs.c:363      LDI16 RP1,0x0000
.org 0x2C49
    CMP16 RP0,RP1 ; ahn8_fs.c:364      CMP16 RP0,RP1
.org 0x2C4B
    LDI16 RP0,0x0001 ; ahn8_fs.c:365      LDI16 RP0,1
.org 0x2C4F
    BNE +4 ; ahn8_fs.c:366      BNE +4
.org 0x2C51
    LDI16 RP0,0x0000 ; ahn8_fs.c:367      LDI16 RP0,0
.org 0x2C55
    OR R0,R1 ; ahn8_fs.c:368      OR R0,R1
.org 0x2C57
    LDI16 RP0,0x0000 ; ahn8_fs.c:369      LDI16 RP0,0
.org 0x2C5B
    BEQ +2 ; ahn8_fs.c:370      BEQ +2
.org 0x2C5D
    INC16 RP0 ; ahn8_fs.c:371      INC16 RP0
.org 0x2C5F
    JR +4 ; ahn8_fs.c:372      JR L_40
.org 0x2C61
    LDI16 RP0,0x0001 ; ahn8_fs.c:374      LDI16 RP0,1
.org 0x2C65
    OR R0,R1 ; ahn8_fs.c:376      OR R0,R1
.org 0x2C67
    BEQ +7 ; ahn8_fs.c:377      BEQ L_37
.org 0x2C69
    LDI16 RP0,0x0101 ; ahn8_fs.c:379      LDI16 RP0,0x0101
.org 0x2C6D
    JMP 0x30BE ; ahn8_fs.c:380      JMP L_1
.org 0x2C70
    LDI16 RP0,0x89C9 ; ahn8_fs.c:383      LDI16 RP0,g_sector_0
.org 0x2C74
    LDI16 RP1,0x000D ; ahn8_fs.c:384      LDI16 RP1,0x000D
.org 0x2C78
    ADD16 RP0,RP1 ; ahn8_fs.c:385      ADD16 RP0,RP1
.org 0x2C7A
    LDX R0,[RP0] ; ahn8_fs.c:386      LDX R0,[RP0]
.org 0x2C7C
    LDI R1,0x00 ; ahn8_fs.c:387      LDI R1,0
.org 0x2C7F
    ST16 [0x8BF1],RP0 ; ahn8_fs.c:388      ST16 [g_spc_552+0],RP0
.org 0x2C83
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:389      LD16 RP0,[g_spc_552]
.org 0x2C87
    OR R0,R1 ; ahn8_fs.c:390      OR R0,R1
.org 0x2C89
    BEQ +32 ; ahn8_fs.c:391      BEQ L_53
.org 0x2C8B
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:393      LD16 RP0,[g_spc_552]
.org 0x2C8F
    LDI16 RP1,0x0080 ; ahn8_fs.c:394      LDI16 RP1,0x0080
.org 0x2C93
    CMP16 RP0,RP1 ; ahn8_fs.c:395      CMP16 RP0,RP1
.org 0x2C95
    LDI16 RP0,0x0001 ; ahn8_fs.c:396      LDI16 RP0,1
.org 0x2C99
    BHI +4 ; ahn8_fs.c:397      BHI +4
.org 0x2C9B
    LDI16 RP0,0x0000 ; ahn8_fs.c:398      LDI16 RP0,0
.org 0x2C9F
    OR R0,R1 ; ahn8_fs.c:399      OR R0,R1
.org 0x2CA1
    LDI16 RP0,0x0000 ; ahn8_fs.c:400      LDI16 RP0,0
.org 0x2CA5
    BEQ +2 ; ahn8_fs.c:401      BEQ +2
.org 0x2CA7
    INC16 RP0 ; ahn8_fs.c:402      INC16 RP0
.org 0x2CA9
    JR +4 ; ahn8_fs.c:403      JR L_54
.org 0x2CAB
    LDI16 RP0,0x0001 ; ahn8_fs.c:405      LDI16 RP0,1
.org 0x2CAF
    OR R0,R1 ; ahn8_fs.c:407      OR R0,R1
.org 0x2CB1
    BNE +32 ; ahn8_fs.c:408      BNE L_51
.org 0x2CB3
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:410      LD16 RP0,[g_spc_552]
.org 0x2CB7
    PUSH16 RP0 ; ahn8_fs.c:411      PUSH16 RP0
.org 0x2CB9
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:412      LD16 RP0,[g_spc_552]
.org 0x2CBD
    DEC16 RP0 ; ahn8_fs.c:413      DEC16 RP0
.org 0x2CBF
    MOV16 RP1,RP0 ; ahn8_fs.c:414      MOV16 RP1,RP0
.org 0x2CC1
    POP16 RP0 ; ahn8_fs.c:415      POP16 RP0
.org 0x2CC3
    AND R0,R2 ; ahn8_fs.c:416      AND R0,R2
.org 0x2CC5
    AND R1,R3 ; ahn8_fs.c:417      AND R1,R3
.org 0x2CC7
    OR R0,R1 ; ahn8_fs.c:418      OR R0,R1
.org 0x2CC9
    LDI16 RP0,0x0000 ; ahn8_fs.c:419      LDI16 RP0,0
.org 0x2CCD
    BEQ +2 ; ahn8_fs.c:420      BEQ +2
.org 0x2CCF
    INC16 RP0 ; ahn8_fs.c:421      INC16 RP0
.org 0x2CD1
    JR +4 ; ahn8_fs.c:422      JR L_52
.org 0x2CD3
    LDI16 RP0,0x0001 ; ahn8_fs.c:424      LDI16 RP0,1
.org 0x2CD7
    OR R0,R1 ; ahn8_fs.c:426      OR R0,R1
.org 0x2CD9
    BEQ +7 ; ahn8_fs.c:427      BEQ L_49
.org 0x2CDB
    LDI16 RP0,0x0101 ; ahn8_fs.c:429      LDI16 RP0,0x0101
.org 0x2CDF
    JMP 0x30BE ; ahn8_fs.c:430      JMP L_1
.org 0x2CE2
    LDI16 RP0,0x000E ; ahn8_fs.c:433      LDI16 RP0,0x000E
.org 0x2CE6
    PUSH16 RP0 ; ahn8_fs.c:434      PUSH16 RP0
.org 0x2CE8
    CALL 0x38AF ; ahn8_fs.c:435      CALL fn_word_at_56
.org 0x2CEB
    ADJSP +2 ; ahn8_fs.c:436      ADJSP +2
.org 0x2CED
    STXI16 [RP3+34],RP0 ; ahn8_fs.c:437      STXI16 [RP3+34],RP0
.org 0x2CF0
    LDI16 RP0,0x89C9 ; ahn8_fs.c:438      LDI16 RP0,g_sector_0
.org 0x2CF4
    LDI16 RP1,0x0010 ; ahn8_fs.c:439      LDI16 RP1,0x0010
.org 0x2CF8
    ADD16 RP0,RP1 ; ahn8_fs.c:440      ADD16 RP0,RP1
.org 0x2CFA
    LDX R0,[RP0] ; ahn8_fs.c:441      LDX R0,[RP0]
.org 0x2CFC
    LDI R1,0x00 ; ahn8_fs.c:442      LDI R1,0
.org 0x2CFF
    STXI16 [RP3+36],RP0 ; ahn8_fs.c:443      STXI16 [RP3+36],RP0
.org 0x2D02
    LDI16 RP0,0x0028 ; ahn8_fs.c:444      LDI16 RP0,0x0028
.org 0x2D06
    PUSH16 RP0 ; ahn8_fs.c:445      PUSH16 RP0
.org 0x2D08
    CALL 0x38AF ; ahn8_fs.c:446      CALL fn_word_at_56
.org 0x2D0B
    ADJSP +2 ; ahn8_fs.c:447      ADJSP +2
.org 0x2D0D
    STXI16 [RP3+40],RP0 ; ahn8_fs.c:448      STXI16 [RP3+40],RP0
.org 0x2D10
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:450      LDXI16 RP0,[RP3+34]
.org 0x2D13
    LDI16 RP1,0x0001 ; ahn8_fs.c:451      LDI16 RP1,0x0001
.org 0x2D17
    CMP16 RP0,RP1 ; ahn8_fs.c:452      CMP16 RP0,RP1
.org 0x2D19
    BLO +58 ; ahn8_fs.c:453      BLO L_59
.org 0x2D1B
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:455      LDXI16 RP0,[RP3+36]
.org 0x2D1E
    LDI16 RP1,0x0001 ; ahn8_fs.c:456      LDI16 RP1,0x0001
.org 0x2D22
    CMP16 RP0,RP1 ; ahn8_fs.c:457      CMP16 RP0,RP1
.org 0x2D24
    BEQ +31 ; ahn8_fs.c:458      BEQ L_61
.org 0x2D26
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:460      LDXI16 RP0,[RP3+36]
.org 0x2D29
    LDI16 RP1,0x0002 ; ahn8_fs.c:461      LDI16 RP1,0x0002
.org 0x2D2D
    CMP16 RP0,RP1 ; ahn8_fs.c:462      CMP16 RP0,RP1
.org 0x2D2F
    LDI16 RP0,0x0001 ; ahn8_fs.c:463      LDI16 RP0,1
.org 0x2D33
    BNE +4 ; ahn8_fs.c:464      BNE +4
.org 0x2D35
    LDI16 RP0,0x0000 ; ahn8_fs.c:465      LDI16 RP0,0
.org 0x2D39
    OR R0,R1 ; ahn8_fs.c:466      OR R0,R1
.org 0x2D3B
    LDI16 RP0,0x0000 ; ahn8_fs.c:467      LDI16 RP0,0
.org 0x2D3F
    BEQ +2 ; ahn8_fs.c:468      BEQ +2
.org 0x2D41
    INC16 RP0 ; ahn8_fs.c:469      INC16 RP0
.org 0x2D43
    JR +4 ; ahn8_fs.c:470      JR L_62
.org 0x2D45
    LDI16 RP0,0x0000 ; ahn8_fs.c:472      LDI16 RP0,0
.org 0x2D49
    OR R0,R1 ; ahn8_fs.c:474      OR R0,R1
.org 0x2D4B
    LDI16 RP0,0x0000 ; ahn8_fs.c:475      LDI16 RP0,0
.org 0x2D4F
    BEQ +2 ; ahn8_fs.c:476      BEQ +2
.org 0x2D51
    INC16 RP0 ; ahn8_fs.c:477      INC16 RP0
.org 0x2D53
    JR +4 ; ahn8_fs.c:478      JR L_60
.org 0x2D55
    LDI16 RP0,0x0001 ; ahn8_fs.c:480      LDI16 RP0,1
.org 0x2D59
    OR R0,R1 ; ahn8_fs.c:482      OR R0,R1
.org 0x2D5B
    BNE +21 ; ahn8_fs.c:483      BNE L_57
.org 0x2D5D
    LDXI16 RP0,[RP3+40] ; ahn8_fs.c:485      LDXI16 RP0,[RP3+40]
.org 0x2D60
    ANDI R0,0x80 ; ahn8_fs.c:486      ANDI R0,128
.org 0x2D63
    LDI R1,0x00 ; ahn8_fs.c:487      LDI R1,0
.org 0x2D66
    OR R0,R1 ; ahn8_fs.c:488      OR R0,R1
.org 0x2D68
    LDI16 RP0,0x0000 ; ahn8_fs.c:489      LDI16 RP0,0
.org 0x2D6C
    BEQ +2 ; ahn8_fs.c:490      BEQ +2
.org 0x2D6E
    INC16 RP0 ; ahn8_fs.c:491      INC16 RP0
.org 0x2D70
    JR +4 ; ahn8_fs.c:492      JR L_58
.org 0x2D72
    LDI16 RP0,0x0001 ; ahn8_fs.c:494      LDI16 RP0,1
.org 0x2D76
    OR R0,R1 ; ahn8_fs.c:496      OR R0,R1
.org 0x2D78
    BEQ +7 ; ahn8_fs.c:497      BEQ L_55
.org 0x2D7A
    LDI16 RP0,0x0101 ; ahn8_fs.c:499      LDI16 RP0,0x0101
.org 0x2D7E
    JMP 0x30BE ; ahn8_fs.c:500      JMP L_1
.org 0x2D81
    LDI16 RP0,0x0010 ; ahn8_fs.c:503      LDI16 RP0,16
.org 0x2D85
    ADD16 RP0,RP3 ; ahn8_fs.c:504      ADD16 RP0,RP3
.org 0x2D87
    PUSH16 RP0 ; ahn8_fs.c:505      PUSH16 RP0
.org 0x2D89
    LDI16 RP0,0x0020 ; ahn8_fs.c:506      LDI16 RP0,0x0020
.org 0x2D8D
    PUSH16 RP0 ; ahn8_fs.c:507      PUSH16 RP0
.org 0x2D8F
    CALL 0x3906 ; ahn8_fs.c:508      CALL fn_read32_57
.org 0x2D92
    ADJSP +4 ; ahn8_fs.c:509      ADJSP +4
.org 0x2D94
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:510      LDI16 RP0,g_fat_size_524
.org 0x2D98
    PUSH16 RP0 ; ahn8_fs.c:511      PUSH16 RP0
.org 0x2D9A
    LDI16 RP0,0x0024 ; ahn8_fs.c:512      LDI16 RP0,0x0024
.org 0x2D9E
    PUSH16 RP0 ; ahn8_fs.c:513      PUSH16 RP0
.org 0x2DA0
    CALL 0x3906 ; ahn8_fs.c:514      CALL fn_read32_57
.org 0x2DA3
    ADJSP +4 ; ahn8_fs.c:515      ADJSP +4
.org 0x2DA5
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:516      LDI16 RP0,g_root_536
.org 0x2DA9
    PUSH16 RP0 ; ahn8_fs.c:517      PUSH16 RP0
.org 0x2DAB
    LDI16 RP0,0x002C ; ahn8_fs.c:518      LDI16 RP0,0x002C
.org 0x2DAF
    PUSH16 RP0 ; ahn8_fs.c:519      PUSH16 RP0
.org 0x2DB1
    CALL 0x3906 ; ahn8_fs.c:520      CALL fn_read32_57
.org 0x2DB4
    ADJSP +4 ; ahn8_fs.c:521      ADJSP +4
.org 0x2DB6
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:523      LDI16 RP0,g_fat_size_524
.org 0x2DBA
    LDX16 RP0,[RP0] ; ahn8_fs.c:524      LDX16 RP0,[RP0]
.org 0x2DBC
    OR R0,R1 ; ahn8_fs.c:525      OR R0,R1
.org 0x2DBE
    BNE +40 ; ahn8_fs.c:526      BNE L_67
.org 0x2DC0
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:528      LDI16 RP0,g_fat_size_524
.org 0x2DC4
    LDI16 RP1,0x0002 ; ahn8_fs.c:529      LDI16 RP1,2
.org 0x2DC8
    ADD16 RP0,RP1 ; ahn8_fs.c:530      ADD16 RP0,RP1
.org 0x2DCA
    LDX16 RP0,[RP0] ; ahn8_fs.c:531      LDX16 RP0,[RP0]
.org 0x2DCC
    LDI16 RP1,0x0000 ; ahn8_fs.c:532      LDI16 RP1,0x0000
.org 0x2DD0
    CMP16 RP0,RP1 ; ahn8_fs.c:533      CMP16 RP0,RP1
.org 0x2DD2
    LDI16 RP0,0x0001 ; ahn8_fs.c:534      LDI16 RP0,1
.org 0x2DD6
    BEQ +4 ; ahn8_fs.c:535      BEQ +4
.org 0x2DD8
    LDI16 RP0,0x0000 ; ahn8_fs.c:536      LDI16 RP0,0
.org 0x2DDC
    OR R0,R1 ; ahn8_fs.c:537      OR R0,R1
.org 0x2DDE
    LDI16 RP0,0x0000 ; ahn8_fs.c:538      LDI16 RP0,0
.org 0x2DE2
    BEQ +2 ; ahn8_fs.c:539      BEQ +2
.org 0x2DE4
    INC16 RP0 ; ahn8_fs.c:540      INC16 RP0
.org 0x2DE6
    JR +4 ; ahn8_fs.c:541      JR L_68
.org 0x2DE8
    LDI16 RP0,0x0000 ; ahn8_fs.c:543      LDI16 RP0,0
.org 0x2DEC
    OR R0,R1 ; ahn8_fs.c:545      OR R0,R1
.org 0x2DEE
    BNE +33 ; ahn8_fs.c:546      BNE L_65
.org 0x2DF0
    LDI16 RP0,0x0008 ; ahn8_fs.c:548      LDI16 RP0,8
.org 0x2DF4
    ADD16 RP0,RP3 ; ahn8_fs.c:549      ADD16 RP0,RP3
.org 0x2DF6
    PUSH16 RP0 ; ahn8_fs.c:550      PUSH16 RP0
.org 0x2DF8
    LDI16 RP0,0x0010 ; ahn8_fs.c:551      LDI16 RP0,16
.org 0x2DFC
    ADD16 RP0,RP3 ; ahn8_fs.c:552      ADD16 RP0,RP3
.org 0x2DFE
    PUSH16 RP0 ; ahn8_fs.c:553      PUSH16 RP0
.org 0x2E00
    CALL 0x3A70 ; ahn8_fs.c:554      CALL fn_lt32_61
.org 0x2E03
    ADJSP +4 ; ahn8_fs.c:555      ADJSP +4
.org 0x2E05
    OR R0,R1 ; ahn8_fs.c:556      OR R0,R1
.org 0x2E07
    LDI16 RP0,0x0000 ; ahn8_fs.c:557      LDI16 RP0,0
.org 0x2E0B
    BEQ +2 ; ahn8_fs.c:558      BEQ +2
.org 0x2E0D
    INC16 RP0 ; ahn8_fs.c:559      INC16 RP0
.org 0x2E0F
    JR +4 ; ahn8_fs.c:560      JR L_66
.org 0x2E11
    LDI16 RP0,0x0001 ; ahn8_fs.c:562      LDI16 RP0,1
.org 0x2E15
    OR R0,R1 ; ahn8_fs.c:564      OR R0,R1
.org 0x2E17
    BEQ +7 ; ahn8_fs.c:565      BEQ L_63
.org 0x2E19
    LDI16 RP0,0x0101 ; ahn8_fs.c:567      LDI16 RP0,0x0101
.org 0x2E1D
    JMP 0x30BE ; ahn8_fs.c:568      JMP L_1
.org 0x2E20
    LDI16 RP0,0x8BCD ; ahn8_fs.c:571      LDI16 RP0,g_volume_end_516
.org 0x2E24
    PUSH16 RP0 ; ahn8_fs.c:572      PUSH16 RP0
.org 0x2E26
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:573      LDI16 RP0,g_partition_512
.org 0x2E2A
    PUSH16 RP0 ; ahn8_fs.c:574      PUSH16 RP0
.org 0x2E2C
    LDI16 RP0,0x0010 ; ahn8_fs.c:575      LDI16 RP0,16
.org 0x2E30
    ADD16 RP0,RP3 ; ahn8_fs.c:576      ADD16 RP0,RP3
.org 0x2E32
    PUSH16 RP0 ; ahn8_fs.c:577      PUSH16 RP0
.org 0x2E34
    CALL 0x3B00 ; ahn8_fs.c:578      CALL fn_add32_62
.org 0x2E37
    ADJSP +6 ; ahn8_fs.c:579      ADJSP +6
.org 0x2E39
    OR R0,R1 ; ahn8_fs.c:580      OR R0,R1
.org 0x2E3B
    BEQ +7 ; ahn8_fs.c:581      BEQ L_69
.org 0x2E3D
    LDI16 RP0,0x0101 ; ahn8_fs.c:583      LDI16 RP0,0x0101
.org 0x2E41
    JMP 0x30BE ; ahn8_fs.c:584      JMP L_1
.org 0x2E44
    LDI16 RP0,0x8BD1 ; ahn8_fs.c:587      LDI16 RP0,g_fat_start_520
.org 0x2E48
    PUSH16 RP0 ; ahn8_fs.c:588      PUSH16 RP0
.org 0x2E4A
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:589      LDI16 RP0,g_partition_512
.org 0x2E4E
    PUSH16 RP0 ; ahn8_fs.c:590      PUSH16 RP0
.org 0x2E50
    CALL 0x39AA ; ahn8_fs.c:591      CALL fn_copy32_59
.org 0x2E53
    ADJSP +4 ; ahn8_fs.c:592      ADJSP +4
.org 0x2E55
    LDI16 RP0,0x8BD1 ; ahn8_fs.c:593      LDI16 RP0,g_fat_start_520
.org 0x2E59
    PUSH16 RP0 ; ahn8_fs.c:594      PUSH16 RP0
.org 0x2E5B
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:595      LDXI16 RP0,[RP3+34]
.org 0x2E5E
    PUSH16 RP0 ; ahn8_fs.c:596      PUSH16 RP0
.org 0x2E60
    CALL 0x3C01 ; ahn8_fs.c:597      CALL fn_add16_63
.org 0x2E63
    ADJSP +4 ; ahn8_fs.c:598      ADJSP +4
.org 0x2E65
    OR R0,R1 ; ahn8_fs.c:599      OR R0,R1
.org 0x2E67
    BEQ +7 ; ahn8_fs.c:600      BEQ L_71
.org 0x2E69
    LDI16 RP0,0x0101 ; ahn8_fs.c:602      LDI16 RP0,0x0101
.org 0x2E6D
    JMP 0x30BE ; ahn8_fs.c:603      JMP L_1
.org 0x2E70
    LDI16 RP0,0x0018 ; ahn8_fs.c:606      LDI16 RP0,24
.org 0x2E74
    ADD16 RP0,RP3 ; ahn8_fs.c:607      ADD16 RP0,RP3
.org 0x2E76
    PUSH16 RP0 ; ahn8_fs.c:608      PUSH16 RP0
.org 0x2E78
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:609      LDXI16 RP0,[RP3+34]
.org 0x2E7B
    PUSH16 RP0 ; ahn8_fs.c:610      PUSH16 RP0
.org 0x2E7D
    LDI16 RP0,0x0000 ; ahn8_fs.c:611      LDI16 RP0,0x0000
.org 0x2E81
    PUSH16 RP0 ; ahn8_fs.c:612      PUSH16 RP0
.org 0x2E83
    CALL 0x395E ; ahn8_fs.c:613      CALL fn_set32_58
.org 0x2E86
    ADJSP +6 ; ahn8_fs.c:614      ADJSP +6
.org 0x2E88
    LDI16 RP0,0x0000 ; ahn8_fs.c:616      LDI16 RP0,0x0000
.org 0x2E8C
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:617      STXI16 [RP3+38],RP0
.org 0x2E8F
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:619      LDXI16 RP0,[RP3+38]
.org 0x2E92
    LDXI16 RP1,[RP3+36] ; ahn8_fs.c:620      LDXI16 RP1,[RP3+36]
.org 0x2E95
    CMP16 RP0,RP1 ; ahn8_fs.c:621      CMP16 RP0,RP1
.org 0x2E97
    BHS +52 ; ahn8_fs.c:622      BHS L_76
.org 0x2E99
    LDI16 RP0,0x0018 ; ahn8_fs.c:624      LDI16 RP0,24
.org 0x2E9D
    ADD16 RP0,RP3 ; ahn8_fs.c:625      ADD16 RP0,RP3
.org 0x2E9F
    PUSH16 RP0 ; ahn8_fs.c:626      PUSH16 RP0
.org 0x2EA1
    LDI16 RP0,0x0018 ; ahn8_fs.c:627      LDI16 RP0,24
.org 0x2EA5
    ADD16 RP0,RP3 ; ahn8_fs.c:628      ADD16 RP0,RP3
.org 0x2EA7
    PUSH16 RP0 ; ahn8_fs.c:629      PUSH16 RP0
.org 0x2EA9
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:630      LDI16 RP0,g_fat_size_524
.org 0x2EAD
    PUSH16 RP0 ; ahn8_fs.c:631      PUSH16 RP0
.org 0x2EAF
    CALL 0x3B00 ; ahn8_fs.c:632      CALL fn_add32_62
.org 0x2EB2
    ADJSP +6 ; ahn8_fs.c:633      ADJSP +6
.org 0x2EB4
    OR R0,R1 ; ahn8_fs.c:634      OR R0,R1
.org 0x2EB6
    BEQ +7 ; ahn8_fs.c:635      BEQ L_77
.org 0x2EB8
    LDI16 RP0,0x0101 ; ahn8_fs.c:637      LDI16 RP0,0x0101
.org 0x2EBC
    JMP 0x30BE ; ahn8_fs.c:638      JMP L_1
.org 0x2EBF
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:641      LDXI16 RP0,[RP3+38]
.org 0x2EC2
    MOV16 RP2,RP0 ; ahn8_fs.c:642      MOV16 RP2,RP0
.org 0x2EC4
    INC16 RP0 ; ahn8_fs.c:643      INC16 RP0
.org 0x2EC6
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:644      STXI16 [RP3+38],RP0
.org 0x2EC9
    MOV16 RP0,RP2 ; ahn8_fs.c:645      MOV16 RP0,RP2
.org 0x2ECB
    JR -62 ; ahn8_fs.c:646      JR L_74
.org 0x2ECD
    LDI16 RP0,0x0018 ; ahn8_fs.c:650      LDI16 RP0,24
.org 0x2ED1
    ADD16 RP0,RP3 ; ahn8_fs.c:651      ADD16 RP0,RP3
.org 0x2ED3
    PUSH16 RP0 ; ahn8_fs.c:652      PUSH16 RP0
.org 0x2ED5
    LDI16 RP0,0x0010 ; ahn8_fs.c:653      LDI16 RP0,16
.org 0x2ED9
    ADD16 RP0,RP3 ; ahn8_fs.c:654      ADD16 RP0,RP3
.org 0x2EDB
    PUSH16 RP0 ; ahn8_fs.c:655      PUSH16 RP0
.org 0x2EDD
    CALL 0x3A70 ; ahn8_fs.c:656      CALL fn_lt32_61
.org 0x2EE0
    ADJSP +4 ; ahn8_fs.c:657      ADJSP +4
.org 0x2EE2
    OR R0,R1 ; ahn8_fs.c:658      OR R0,R1
.org 0x2EE4
    LDI16 RP0,0x0000 ; ahn8_fs.c:659      LDI16 RP0,0
.org 0x2EE8
    BNE +2 ; ahn8_fs.c:660      BNE +2
.org 0x2EEA
    INC16 RP0 ; ahn8_fs.c:661      INC16 RP0
.org 0x2EEC
    OR R0,R1 ; ahn8_fs.c:662      OR R0,R1
.org 0x2EEE
    BNE +37 ; ahn8_fs.c:663      BNE L_81
.org 0x2EF0
    LDI16 RP0,0x8BD9 ; ahn8_fs.c:665      LDI16 RP0,g_data_start_528
.org 0x2EF4
    PUSH16 RP0 ; ahn8_fs.c:666      PUSH16 RP0
.org 0x2EF6
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:667      LDI16 RP0,g_partition_512
.org 0x2EFA
    PUSH16 RP0 ; ahn8_fs.c:668      PUSH16 RP0
.org 0x2EFC
    LDI16 RP0,0x0018 ; ahn8_fs.c:669      LDI16 RP0,24
.org 0x2F00
    ADD16 RP0,RP3 ; ahn8_fs.c:670      ADD16 RP0,RP3
.org 0x2F02
    PUSH16 RP0 ; ahn8_fs.c:671      PUSH16 RP0
.org 0x2F04
    CALL 0x3B00 ; ahn8_fs.c:672      CALL fn_add32_62
.org 0x2F07
    ADJSP +6 ; ahn8_fs.c:673      ADJSP +6
.org 0x2F09
    OR R0,R1 ; ahn8_fs.c:674      OR R0,R1
.org 0x2F0B
    LDI16 RP0,0x0000 ; ahn8_fs.c:675      LDI16 RP0,0
.org 0x2F0F
    BEQ +2 ; ahn8_fs.c:676      BEQ +2
.org 0x2F11
    INC16 RP0 ; ahn8_fs.c:677      INC16 RP0
.org 0x2F13
    JR +4 ; ahn8_fs.c:678      JR L_82
.org 0x2F15
    LDI16 RP0,0x0001 ; ahn8_fs.c:680      LDI16 RP0,1
.org 0x2F19
    OR R0,R1 ; ahn8_fs.c:682      OR R0,R1
.org 0x2F1B
    BEQ +7 ; ahn8_fs.c:683      BEQ L_79
.org 0x2F1D
    LDI16 RP0,0x0101 ; ahn8_fs.c:685      LDI16 RP0,0x0101
.org 0x2F21
    JMP 0x30BE ; ahn8_fs.c:686      JMP L_1
.org 0x2F24
    LDI16 RP0,0x0014 ; ahn8_fs.c:689      LDI16 RP0,20
.org 0x2F28
    ADD16 RP0,RP3 ; ahn8_fs.c:690      ADD16 RP0,RP3
.org 0x2F2A
    PUSH16 RP0 ; ahn8_fs.c:691      PUSH16 RP0
.org 0x2F2C
    LDI16 RP0,0x0010 ; ahn8_fs.c:692      LDI16 RP0,16
.org 0x2F30
    ADD16 RP0,RP3 ; ahn8_fs.c:693      ADD16 RP0,RP3
.org 0x2F32
    PUSH16 RP0 ; ahn8_fs.c:694      PUSH16 RP0
.org 0x2F34
    LDI16 RP0,0x0018 ; ahn8_fs.c:695      LDI16 RP0,24
.org 0x2F38
    ADD16 RP0,RP3 ; ahn8_fs.c:696      ADD16 RP0,RP3
.org 0x2F3A
    PUSH16 RP0 ; ahn8_fs.c:697      PUSH16 RP0
.org 0x2F3C
    CALL 0x3C8F ; ahn8_fs.c:698      CALL fn_sub32_64
.org 0x2F3F
    ADJSP +6 ; ahn8_fs.c:699      ADJSP +6
.org 0x2F41
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:701      LD16 RP0,[g_spc_552]
.org 0x2F45
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:702      STXI16 [RP3+38],RP0
.org 0x2F48
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:704      LDXI16 RP0,[RP3+38]
.org 0x2F4B
    LDI16 RP1,0x0001 ; ahn8_fs.c:705      LDI16 RP1,0x0001
.org 0x2F4F
    CMP16 RP0,RP1 ; ahn8_fs.c:706      CMP16 RP0,RP1
.org 0x2F51
    BLS +25 ; ahn8_fs.c:707      BLS L_86
.org 0x2F53
    LDI16 RP0,0x0014 ; ahn8_fs.c:709      LDI16 RP0,20
.org 0x2F57
    ADD16 RP0,RP3 ; ahn8_fs.c:710      ADD16 RP0,RP3
.org 0x2F59
    PUSH16 RP0 ; ahn8_fs.c:711      PUSH16 RP0
.org 0x2F5B
    CALL 0x3D35 ; ahn8_fs.c:712      CALL fn_shr32_65
.org 0x2F5E
    ADJSP +2 ; ahn8_fs.c:713      ADJSP +2
.org 0x2F60
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:715      LDXI16 RP0,[RP3+38]
.org 0x2F63
    SHR R1 ; ahn8_fs.c:716      SHR R1
.org 0x2F65
    RCR R0 ; ahn8_fs.c:717      RCR R0
.org 0x2F67
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:718      STXI16 [RP3+38],RP0
.org 0x2F6A
    JR -36 ; ahn8_fs.c:719      JR L_84
.org 0x2F6C
    LDI16 RP0,0x001C ; ahn8_fs.c:723      LDI16 RP0,28
.org 0x2F70
    ADD16 RP0,RP3 ; ahn8_fs.c:724      ADD16 RP0,RP3
.org 0x2F72
    PUSH16 RP0 ; ahn8_fs.c:725      PUSH16 RP0
.org 0x2F74
    LDI16 RP0,0xFFF5 ; ahn8_fs.c:726      LDI16 RP0,0xFFF5
.org 0x2F78
    PUSH16 RP0 ; ahn8_fs.c:727      PUSH16 RP0
.org 0x2F7A
    LDI16 RP0,0x0000 ; ahn8_fs.c:728      LDI16 RP0,0x0000
.org 0x2F7E
    PUSH16 RP0 ; ahn8_fs.c:729      PUSH16 RP0
.org 0x2F80
    CALL 0x395E ; ahn8_fs.c:730      CALL fn_set32_58
.org 0x2F83
    ADJSP +6 ; ahn8_fs.c:731      ADJSP +6
.org 0x2F85
    LDI16 RP0,0x0014 ; ahn8_fs.c:733      LDI16 RP0,20
.org 0x2F89
    ADD16 RP0,RP3 ; ahn8_fs.c:734      ADD16 RP0,RP3
.org 0x2F8B
    PUSH16 RP0 ; ahn8_fs.c:735      PUSH16 RP0
.org 0x2F8D
    LDI16 RP0,0x001C ; ahn8_fs.c:736      LDI16 RP0,28
.org 0x2F91
    ADD16 RP0,RP3 ; ahn8_fs.c:737      ADD16 RP0,RP3
.org 0x2F93
    PUSH16 RP0 ; ahn8_fs.c:738      PUSH16 RP0
.org 0x2F95
    CALL 0x3A70 ; ahn8_fs.c:739      CALL fn_lt32_61
.org 0x2F98
    ADJSP +4 ; ahn8_fs.c:740      ADJSP +4
.org 0x2F9A
    OR R0,R1 ; ahn8_fs.c:741      OR R0,R1
.org 0x2F9C
    BNE +42 ; ahn8_fs.c:742      BNE L_89
.org 0x2F9E
    LDI16 RP0,0x0014 ; ahn8_fs.c:744      LDI16 RP0,20
.org 0x2FA2
    ADD16 RP0,RP3 ; ahn8_fs.c:745      ADD16 RP0,RP3
.org 0x2FA4
    LDI16 RP1,0x0002 ; ahn8_fs.c:746      LDI16 RP1,2
.org 0x2FA8
    ADD16 RP0,RP1 ; ahn8_fs.c:747      ADD16 RP0,RP1
.org 0x2FAA
    LDX16 RP0,[RP0] ; ahn8_fs.c:748      LDX16 RP0,[RP0]
.org 0x2FAC
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:749      LDI16 RP1,0x0FF0
.org 0x2FB0
    CMP16 RP0,RP1 ; ahn8_fs.c:750      CMP16 RP0,RP1
.org 0x2FB2
    LDI16 RP0,0x0001 ; ahn8_fs.c:751      LDI16 RP0,1
.org 0x2FB6
    BHS +4 ; ahn8_fs.c:752      BHS +4
.org 0x2FB8
    LDI16 RP0,0x0000 ; ahn8_fs.c:753      LDI16 RP0,0
.org 0x2FBC
    OR R0,R1 ; ahn8_fs.c:754      OR R0,R1
.org 0x2FBE
    LDI16 RP0,0x0000 ; ahn8_fs.c:755      LDI16 RP0,0
.org 0x2FC2
    BEQ +2 ; ahn8_fs.c:756      BEQ +2
.org 0x2FC4
    INC16 RP0 ; ahn8_fs.c:757      INC16 RP0
.org 0x2FC6
    JR +4 ; ahn8_fs.c:758      JR L_90
.org 0x2FC8
    LDI16 RP0,0x0001 ; ahn8_fs.c:760      LDI16 RP0,1
.org 0x2FCC
    OR R0,R1 ; ahn8_fs.c:762      OR R0,R1
.org 0x2FCE
    BEQ +7 ; ahn8_fs.c:763      BEQ L_87
.org 0x2FD0
    LDI16 RP0,0x0101 ; ahn8_fs.c:765      LDI16 RP0,0x0101
.org 0x2FD4
    JMP 0x30BE ; ahn8_fs.c:766      JMP L_1
.org 0x2FD7
    LDI16 RP0,0x8BDD ; ahn8_fs.c:769      LDI16 RP0,g_last_cluster_532
.org 0x2FDB
    PUSH16 RP0 ; ahn8_fs.c:770      PUSH16 RP0
.org 0x2FDD
    LDI16 RP0,0x0014 ; ahn8_fs.c:771      LDI16 RP0,20
.org 0x2FE1
    ADD16 RP0,RP3 ; ahn8_fs.c:772      ADD16 RP0,RP3
.org 0x2FE3
    PUSH16 RP0 ; ahn8_fs.c:773      PUSH16 RP0
.org 0x2FE5
    CALL 0x39AA ; ahn8_fs.c:774      CALL fn_copy32_59
.org 0x2FE8
    ADJSP +4 ; ahn8_fs.c:775      ADJSP +4
.org 0x2FEA
    LDI16 RP0,0x8BDD ; ahn8_fs.c:776      LDI16 RP0,g_last_cluster_532
.org 0x2FEE
    PUSH16 RP0 ; ahn8_fs.c:777      PUSH16 RP0
.org 0x2FF0
    LDI16 RP0,0x0001 ; ahn8_fs.c:778      LDI16 RP0,0x0001
.org 0x2FF4
    PUSH16 RP0 ; ahn8_fs.c:779      PUSH16 RP0
.org 0x2FF6
    CALL 0x3C01 ; ahn8_fs.c:780      CALL fn_add16_63
.org 0x2FF9
    ADJSP +4 ; ahn8_fs.c:781      ADJSP +4
.org 0x2FFB
    OR R0,R1 ; ahn8_fs.c:782      OR R0,R1
.org 0x2FFD
    BNE +33 ; ahn8_fs.c:783      BNE L_93
.org 0x2FFF
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:785      LDI16 RP0,g_root_536
.org 0x3003
    PUSH16 RP0 ; ahn8_fs.c:786      PUSH16 RP0
.org 0x3005
    CALL 0x3EEF ; ahn8_fs.c:787      CALL fn_legal_cluster_68
.org 0x3008
    ADJSP +2 ; ahn8_fs.c:788      ADJSP +2
.org 0x300A
    OR R0,R1 ; ahn8_fs.c:789      OR R0,R1
.org 0x300C
    LDI16 RP0,0x0000 ; ahn8_fs.c:790      LDI16 RP0,0
.org 0x3010
    BNE +2 ; ahn8_fs.c:791      BNE +2
.org 0x3012
    INC16 RP0 ; ahn8_fs.c:792      INC16 RP0
.org 0x3014
    OR R0,R1 ; ahn8_fs.c:793      OR R0,R1
.org 0x3016
    LDI16 RP0,0x0000 ; ahn8_fs.c:794      LDI16 RP0,0
.org 0x301A
    BEQ +2 ; ahn8_fs.c:795      BEQ +2
.org 0x301C
    INC16 RP0 ; ahn8_fs.c:796      INC16 RP0
.org 0x301E
    JR +4 ; ahn8_fs.c:797      JR L_94
.org 0x3020
    LDI16 RP0,0x0001 ; ahn8_fs.c:799      LDI16 RP0,1
.org 0x3024
    OR R0,R1 ; ahn8_fs.c:801      OR R0,R1
.org 0x3026
    BEQ +7 ; ahn8_fs.c:802      BEQ L_91
.org 0x3028
    LDI16 RP0,0x0101 ; ahn8_fs.c:804      LDI16 RP0,0x0101
.org 0x302C
    JMP 0x30BE ; ahn8_fs.c:805      JMP L_1
.org 0x302F
    LDI16 RP0,0x001C ; ahn8_fs.c:808      LDI16 RP0,28
.org 0x3033
    ADD16 RP0,RP3 ; ahn8_fs.c:809      ADD16 RP0,RP3
.org 0x3035
    PUSH16 RP0 ; ahn8_fs.c:810      PUSH16 RP0
.org 0x3037
    LDI16 RP0,0x8BDD ; ahn8_fs.c:811      LDI16 RP0,g_last_cluster_532
.org 0x303B
    PUSH16 RP0 ; ahn8_fs.c:812      PUSH16 RP0
.org 0x303D
    CALL 0x39AA ; ahn8_fs.c:813      CALL fn_copy32_59
.org 0x3040
    ADJSP +4 ; ahn8_fs.c:814      ADJSP +4
.org 0x3042
    LDI16 RP0,0x001C ; ahn8_fs.c:815      LDI16 RP0,28
.org 0x3046
    ADD16 RP0,RP3 ; ahn8_fs.c:816      ADD16 RP0,RP3
.org 0x3048
    PUSH16 RP0 ; ahn8_fs.c:817      PUSH16 RP0
.org 0x304A
    LDI16 RP0,0x0080 ; ahn8_fs.c:818      LDI16 RP0,0x0080
.org 0x304E
    PUSH16 RP0 ; ahn8_fs.c:819      PUSH16 RP0
.org 0x3050
    CALL 0x3C01 ; ahn8_fs.c:820      CALL fn_add16_63
.org 0x3053
    ADJSP +4 ; ahn8_fs.c:821      ADJSP +4
.org 0x3055
    OR R0,R1 ; ahn8_fs.c:822      OR R0,R1
.org 0x3057
    BEQ +6 ; ahn8_fs.c:823      BEQ L_95
.org 0x3059
    LDI16 RP0,0x0101 ; ahn8_fs.c:825      LDI16 RP0,0x0101
.org 0x305D
    JR +95 ; ahn8_fs.c:826      JR L_1
.org 0x305F
    LDI16 RP0,0x0000 ; ahn8_fs.c:829      LDI16 RP0,0x0000
.org 0x3063
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:830      STXI16 [RP3+38],RP0
.org 0x3066
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:832      LDXI16 RP0,[RP3+38]
.org 0x3069
    LDI16 RP1,0x0007 ; ahn8_fs.c:833      LDI16 RP1,0x0007
.org 0x306D
    CMP16 RP0,RP1 ; ahn8_fs.c:834      CMP16 RP0,RP1
.org 0x306F
    BHS +27 ; ahn8_fs.c:835      BHS L_100
.org 0x3071
    LDI16 RP0,0x001C ; ahn8_fs.c:837      LDI16 RP0,28
.org 0x3075
    ADD16 RP0,RP3 ; ahn8_fs.c:838      ADD16 RP0,RP3
.org 0x3077
    PUSH16 RP0 ; ahn8_fs.c:839      PUSH16 RP0
.org 0x3079
    CALL 0x3D35 ; ahn8_fs.c:840      CALL fn_shr32_65
.org 0x307C
    ADJSP +2 ; ahn8_fs.c:841      ADJSP +2
.org 0x307E
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:843      LDXI16 RP0,[RP3+38]
.org 0x3081
    MOV16 RP2,RP0 ; ahn8_fs.c:844      MOV16 RP2,RP0
.org 0x3083
    INC16 RP0 ; ahn8_fs.c:845      INC16 RP0
.org 0x3085
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:846      STXI16 [RP3+38],RP0
.org 0x3088
    MOV16 RP0,RP2 ; ahn8_fs.c:847      MOV16 RP0,RP2
.org 0x308A
    JR -38 ; ahn8_fs.c:848      JR L_98
.org 0x308C
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:852      LDI16 RP0,g_fat_size_524
.org 0x3090
    PUSH16 RP0 ; ahn8_fs.c:853      PUSH16 RP0
.org 0x3092
    LDI16 RP0,0x001C ; ahn8_fs.c:854      LDI16 RP0,28
.org 0x3096
    ADD16 RP0,RP3 ; ahn8_fs.c:855      ADD16 RP0,RP3
.org 0x3098
    PUSH16 RP0 ; ahn8_fs.c:856      PUSH16 RP0
.org 0x309A
    CALL 0x3A70 ; ahn8_fs.c:857      CALL fn_lt32_61
.org 0x309D
    ADJSP +4 ; ahn8_fs.c:858      ADJSP +4
.org 0x309F
    OR R0,R1 ; ahn8_fs.c:859      OR R0,R1
.org 0x30A1
    BEQ +6 ; ahn8_fs.c:860      BEQ L_101
.org 0x30A3
    LDI16 RP0,0x0101 ; ahn8_fs.c:862      LDI16 RP0,0x0101
.org 0x30A7
    JR +21 ; ahn8_fs.c:863      JR L_1
.org 0x30A9
    LDI16 RP0,0x0001 ; ahn8_fs.c:866      LDI16 RP0,0x0001
.org 0x30AD
    LDI R1,0x00 ; ahn8_fs.c:867      LDI R1,0
.org 0x30B0
    ST [0x8BFB],R0 ; ahn8_fs.c:868      ST [g_mounted_562+0],R0
.org 0x30B4
    LDI16 RP0,0x0000 ; ahn8_fs.c:869      LDI16 RP0,0x0000
.org 0x30B8
    JR +4 ; ahn8_fs.c:870      JR L_1
.org 0x30BA
    LDI16 RP0,0x0000 ; ahn8_fs.c:872      LDI16 RP0,0
.org 0x30BE
    LDI16 RP1,0x002A ; ahn8_fs.c:874      LDI16 RP1,42
.org 0x30C2
    ADD16 RP3,RP1 ; ahn8_fs.c:875      ADD16 RP3,RP1
.org 0x30C4
    RET ; ahn8_fs.c:876      RET
.org 0x30C5
    LDI16 RP1,0x000C ; ahn8_fs.c:880      LDI16 RP1,12
.org 0x30C9
    SUB16 RP3,RP1 ; ahn8_fs.c:881      SUB16 RP3,RP1
.org 0x30CB
    LDI16 RP1,0xA000 ; ahn8_fs.c:882      LDI16 RP1,0xA000
.org 0x30CF
    CMP16 RP3,RP1 ; ahn8_fs.c:883      CMP16 RP3,RP1
.org 0x30D1
    BHS +3 ; ahn8_fs.c:884      BHS +3
.org 0x30D3
    JMP 0x43EA ; ahn8_fs.c:885      JMP __frame_fault
.org 0x30D6
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:888      LDI16 RP0,g_root_536
.org 0x30DA
    LDX16 RP0,[RP0] ; ahn8_fs.c:889      LDX16 RP0,[RP0]
.org 0x30DC
    PUSH16 RP0 ; ahn8_fs.c:890      PUSH16 RP0
.org 0x30DE
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:891      LDI16 RP0,g_root_536
.org 0x30E2
    LDI16 RP1,0x0002 ; ahn8_fs.c:892      LDI16 RP1,2
.org 0x30E6
    ADD16 RP0,RP1 ; ahn8_fs.c:893      ADD16 RP0,RP1
.org 0x30E8
    LDX16 RP0,[RP0] ; ahn8_fs.c:894      LDX16 RP0,[RP0]
.org 0x30EA
    PUSH16 RP0 ; ahn8_fs.c:895      PUSH16 RP0
.org 0x30EC
    LDI16 RP0,0x0001 ; ahn8_fs.c:896      LDI16 RP0,0x0001
.org 0x30F0
    PUSH16 RP0 ; ahn8_fs.c:897      PUSH16 RP0
.org 0x30F2
    CALL 0x4340 ; ahn8_fs.c:898      CALL fn_make_cursor_72
.org 0x30F5
    ADJSP +6 ; ahn8_fs.c:899      ADJSP +6
.org 0x30F7
    JR +4 ; ahn8_fs.c:900      JR L_103
.org 0x30F9
    LDI16 RP0,0x0000 ; ahn8_fs.c:902      LDI16 RP0,0
.org 0x30FD
    LDI16 RP1,0x000C ; ahn8_fs.c:904      LDI16 RP1,12
.org 0x3101
    ADD16 RP3,RP1 ; ahn8_fs.c:905      ADD16 RP3,RP1
.org 0x3103
    RET ; ahn8_fs.c:906      RET
.org 0x3104
    LDI16 RP1,0x000C ; ahn8_fs.c:910      LDI16 RP1,12
.org 0x3108
    SUB16 RP3,RP1 ; ahn8_fs.c:911      SUB16 RP3,RP1
.org 0x310A
    LDI16 RP1,0xA000 ; ahn8_fs.c:912      LDI16 RP1,0xA000
.org 0x310E
    CMP16 RP3,RP1 ; ahn8_fs.c:913      CMP16 RP3,RP1
.org 0x3110
    BHS +3 ; ahn8_fs.c:914      BHS +3
.org 0x3112
    JMP 0x43EA ; ahn8_fs.c:915      JMP __frame_fault
.org 0x3115
    LDS16 RP0,[SP+2] ; ahn8_fs.c:916      LDS16 RP0,[SP+2]
.org 0x3118
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:917      STXI16 [RP3+0],RP0
.org 0x311B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:920      LDXI16 RP0,[RP3+0]
.org 0x311E
    LDI16 RP1,0x000D ; ahn8_fs.c:921      LDI16 RP1,13
.org 0x3122
    ADD16 RP0,RP1 ; ahn8_fs.c:922      ADD16 RP0,RP1
.org 0x3124
    LDX R0,[RP0] ; ahn8_fs.c:923      LDX R0,[RP0]
.org 0x3126
    LDI R1,0x00 ; ahn8_fs.c:924      LDI R1,0
.org 0x3129
    ANDI R0,0x10 ; ahn8_fs.c:925      ANDI R0,16
.org 0x312C
    LDI R1,0x00 ; ahn8_fs.c:926      LDI R1,0
.org 0x312F
    OR R0,R1 ; ahn8_fs.c:927      OR R0,R1
.org 0x3131
    LDI16 RP0,0x0000 ; ahn8_fs.c:928      LDI16 RP0,0
.org 0x3135
    BNE +2 ; ahn8_fs.c:929      BNE +2
.org 0x3137
    INC16 RP0 ; ahn8_fs.c:930      INC16 RP0
.org 0x3139
    OR R0,R1 ; ahn8_fs.c:931      OR R0,R1
.org 0x313B
    BEQ +6 ; ahn8_fs.c:932      BEQ L_109
.org 0x313D
    LDI16 RP0,0x0101 ; ahn8_fs.c:934      LDI16 RP0,0x0101
.org 0x3141
    JR +43 ; ahn8_fs.c:935      JR L_106
.org 0x3143
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:938      LDXI16 RP0,[RP3+0]
.org 0x3146
    LDI16 RP1,0x000E ; ahn8_fs.c:939      LDI16 RP1,14
.org 0x314A
    ADD16 RP0,RP1 ; ahn8_fs.c:940      ADD16 RP0,RP1
.org 0x314C
    LDX16 RP0,[RP0] ; ahn8_fs.c:941      LDX16 RP0,[RP0]
.org 0x314E
    PUSH16 RP0 ; ahn8_fs.c:942      PUSH16 RP0
.org 0x3150
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:943      LDXI16 RP0,[RP3+0]
.org 0x3153
    LDI16 RP1,0x0010 ; ahn8_fs.c:944      LDI16 RP1,16
.org 0x3157
    ADD16 RP0,RP1 ; ahn8_fs.c:945      ADD16 RP0,RP1
.org 0x3159
    LDX16 RP0,[RP0] ; ahn8_fs.c:946      LDX16 RP0,[RP0]
.org 0x315B
    PUSH16 RP0 ; ahn8_fs.c:947      PUSH16 RP0
.org 0x315D
    LDI16 RP0,0x0001 ; ahn8_fs.c:948      LDI16 RP0,0x0001
.org 0x3161
    PUSH16 RP0 ; ahn8_fs.c:949      PUSH16 RP0
.org 0x3163
    CALL 0x4340 ; ahn8_fs.c:950      CALL fn_make_cursor_72
.org 0x3166
    ADJSP +6 ; ahn8_fs.c:951      ADJSP +6
.org 0x3168
    JR +4 ; ahn8_fs.c:952      JR L_106
.org 0x316A
    LDI16 RP0,0x0000 ; ahn8_fs.c:954      LDI16 RP0,0
.org 0x316E
    LDI16 RP1,0x000C ; ahn8_fs.c:956      LDI16 RP1,12
.org 0x3172
    ADD16 RP3,RP1 ; ahn8_fs.c:957      ADD16 RP3,RP1
.org 0x3174
    RET ; ahn8_fs.c:958      RET
.org 0x3175
    LDI16 RP1,0x000C ; ahn8_fs.c:962      LDI16 RP1,12
.org 0x3179
    SUB16 RP3,RP1 ; ahn8_fs.c:963      SUB16 RP3,RP1
.org 0x317B
    LDI16 RP1,0xA000 ; ahn8_fs.c:964      LDI16 RP1,0xA000
.org 0x317F
    CMP16 RP3,RP1 ; ahn8_fs.c:965      CMP16 RP3,RP1
.org 0x3181
    BHS +3 ; ahn8_fs.c:966      BHS +3
.org 0x3183
    JMP 0x43EA ; ahn8_fs.c:967      JMP __frame_fault
.org 0x3186
    LDS16 RP0,[SP+2] ; ahn8_fs.c:968      LDS16 RP0,[SP+2]
.org 0x3189
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:969      STXI16 [RP3+0],RP0
.org 0x318C
    LD16 RP0,[0x8BF3] ; ahn8_fs.c:978      LD16 RP0,[g_mode_554]
.org 0x3190
    LDI16 RP1,0x0001 ; ahn8_fs.c:979      LDI16 RP1,0x0001
.org 0x3194
    CMP16 RP0,RP1 ; ahn8_fs.c:980      CMP16 RP0,RP1
.org 0x3196
    BEQ +7 ; ahn8_fs.c:981      BEQ L_120
.org 0x3198
    LDI16 RP0,0x0103 ; ahn8_fs.c:983      LDI16 RP0,0x0103
.org 0x319C
    JMP 0x351E ; ahn8_fs.c:984      JMP L_111
.org 0x319F
    CALL 0x42C5 ; ahn8_fs.c:988      CALL fn_cursor_block_71
.org 0x31A2
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:989      STXI16 [RP3+2],RP0
.org 0x31A5
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:990      LDXI16 RP0,[RP3+2]
.org 0x31A8
    OR R0,R1 ; ahn8_fs.c:991      OR R0,R1
.org 0x31AA
    BEQ +14 ; ahn8_fs.c:992      BEQ L_127
.org 0x31AC
    LDI16 RP0,0x0000 ; ahn8_fs.c:994      LDI16 RP0,0x0000
.org 0x31B0
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:995      ST16 [g_mode_554+0],RP0
.org 0x31B4
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:996      LDXI16 RP0,[RP3+2]
.org 0x31B7
    JMP 0x351E ; ahn8_fs.c:997      JMP L_111
.org 0x31BA
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:1001      LD16 RP0,[g_offset_558]
.org 0x31BE
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1002      STXI16 [RP3+4],RP0
.org 0x31C1
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:1003      LD16 RP0,[g_offset_558]
.org 0x31C5
    LDI16 RP1,0x0020 ; ahn8_fs.c:1004      LDI16 RP1,0x0020
.org 0x31C9
    ADD16 RP0,RP1 ; ahn8_fs.c:1005      ADD16 RP0,RP1
.org 0x31CB
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:1006      ST16 [g_offset_558+0],RP0
.org 0x31CF
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1007      LDI16 RP0,g_sector_0
.org 0x31D3
    LDXI16 RP1,[RP3+4] ; ahn8_fs.c:1008      LDXI16 RP1,[RP3+4]
.org 0x31D6
    ADD16 RP0,RP1 ; ahn8_fs.c:1009      ADD16 RP0,RP1
.org 0x31D8
    LDX R0,[RP0] ; ahn8_fs.c:1010      LDX R0,[RP0]
.org 0x31DA
    LDI R1,0x00 ; ahn8_fs.c:1011      LDI R1,0
.org 0x31DD
    LDI R1,0x00 ; ahn8_fs.c:1012      LDI R1,0
.org 0x31E0
    STXI [RP3+10],R0 ; ahn8_fs.c:1013      STXI [RP3+10],R0
.org 0x31E3
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1014      LDI16 RP0,g_sector_0
.org 0x31E7
    PUSH16 RP0 ; ahn8_fs.c:1015      PUSH16 RP0
.org 0x31E9
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1016      LDXI16 RP0,[RP3+4]
.org 0x31EC
    LDI16 RP1,0x000B ; ahn8_fs.c:1017      LDI16 RP1,0x000B
.org 0x31F0
    ADD16 RP0,RP1 ; ahn8_fs.c:1018      ADD16 RP0,RP1
.org 0x31F2
    MOV16 RP1,RP0 ; ahn8_fs.c:1019      MOV16 RP1,RP0
.org 0x31F4
    POP16 RP0 ; ahn8_fs.c:1020      POP16 RP0
.org 0x31F6
    ADD16 RP0,RP1 ; ahn8_fs.c:1021      ADD16 RP0,RP1
.org 0x31F8
    LDX R0,[RP0] ; ahn8_fs.c:1022      LDX R0,[RP0]
.org 0x31FA
    LDI R1,0x00 ; ahn8_fs.c:1023      LDI R1,0
.org 0x31FD
    LDI R1,0x00 ; ahn8_fs.c:1024      LDI R1,0
.org 0x3200
    STXI [RP3+11],R0 ; ahn8_fs.c:1025      STXI [RP3+11],R0
.org 0x3203
    LDXI R0,[RP3+10] ; ahn8_fs.c:1027      LDXI R0,[RP3+10]
.org 0x3206
    LDI R1,0x00 ; ahn8_fs.c:1028      LDI R1,0
.org 0x3209
    OR R0,R1 ; ahn8_fs.c:1029      OR R0,R1
.org 0x320B
    BNE +15 ; ahn8_fs.c:1030      BNE L_130
.org 0x320D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1032      LDI16 RP0,0x0000
.org 0x3211
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1033      ST16 [g_mode_554+0],RP0
.org 0x3215
    LDI16 RP0,0x0100 ; ahn8_fs.c:1034      LDI16 RP0,0x0100
.org 0x3219
    JMP 0x351E ; ahn8_fs.c:1035      JMP L_111
.org 0x321C
    LDXI R0,[RP3+10] ; ahn8_fs.c:1039      LDXI R0,[RP3+10]
.org 0x321F
    LDI R1,0x00 ; ahn8_fs.c:1040      LDI R1,0
.org 0x3222
    LDI16 RP1,0x00E5 ; ahn8_fs.c:1041      LDI16 RP1,0x00E5
.org 0x3226
    CMP16 RP0,RP1 ; ahn8_fs.c:1042      CMP16 RP0,RP1
.org 0x3228
    BEQ +34 ; ahn8_fs.c:1043      BEQ L_139
.org 0x322A
    LDXI R0,[RP3+10] ; ahn8_fs.c:1045      LDXI R0,[RP3+10]
.org 0x322D
    LDI R1,0x00 ; ahn8_fs.c:1046      LDI R1,0
.org 0x3230
    LDI16 RP1,0x002E ; ahn8_fs.c:1047      LDI16 RP1,0x002E
.org 0x3234
    CMP16 RP0,RP1 ; ahn8_fs.c:1048      CMP16 RP0,RP1
.org 0x3236
    LDI16 RP0,0x0001 ; ahn8_fs.c:1049      LDI16 RP0,1
.org 0x323A
    BEQ +4 ; ahn8_fs.c:1050      BEQ +4
.org 0x323C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1051      LDI16 RP0,0
.org 0x3240
    OR R0,R1 ; ahn8_fs.c:1052      OR R0,R1
.org 0x3242
    LDI16 RP0,0x0000 ; ahn8_fs.c:1053      LDI16 RP0,0
.org 0x3246
    BEQ +2 ; ahn8_fs.c:1054      BEQ +2
.org 0x3248
    INC16 RP0 ; ahn8_fs.c:1055      INC16 RP0
.org 0x324A
    JR +4 ; ahn8_fs.c:1056      JR L_140
.org 0x324C
    LDI16 RP0,0x0001 ; ahn8_fs.c:1058      LDI16 RP0,1
.org 0x3250
    OR R0,R1 ; ahn8_fs.c:1060      OR R0,R1
.org 0x3252
    BNE +24 ; ahn8_fs.c:1061      BNE L_137
.org 0x3254
    LDXI R0,[RP3+11] ; ahn8_fs.c:1063      LDXI R0,[RP3+11]
.org 0x3257
    LDI R1,0x00 ; ahn8_fs.c:1064      LDI R1,0
.org 0x325A
    ANDI R0,0x08 ; ahn8_fs.c:1065      ANDI R0,8
.org 0x325D
    LDI R1,0x00 ; ahn8_fs.c:1066      LDI R1,0
.org 0x3260
    OR R0,R1 ; ahn8_fs.c:1067      OR R0,R1
.org 0x3262
    LDI16 RP0,0x0000 ; ahn8_fs.c:1068      LDI16 RP0,0
.org 0x3266
    BEQ +2 ; ahn8_fs.c:1069      BEQ +2
.org 0x3268
    INC16 RP0 ; ahn8_fs.c:1070      INC16 RP0
.org 0x326A
    JR +4 ; ahn8_fs.c:1071      JR L_138
.org 0x326C
    LDI16 RP0,0x0001 ; ahn8_fs.c:1073      LDI16 RP0,1
.org 0x3270
    OR R0,R1 ; ahn8_fs.c:1075      OR R0,R1
.org 0x3272
    BNE +34 ; ahn8_fs.c:1076      BNE L_135
.org 0x3274
    LDXI R0,[RP3+11] ; ahn8_fs.c:1078      LDXI R0,[RP3+11]
.org 0x3277
    LDI R1,0x00 ; ahn8_fs.c:1079      LDI R1,0
.org 0x327A
    LDI16 RP1,0x000F ; ahn8_fs.c:1080      LDI16 RP1,0x000F
.org 0x327E
    CMP16 RP0,RP1 ; ahn8_fs.c:1081      CMP16 RP0,RP1
.org 0x3280
    LDI16 RP0,0x0001 ; ahn8_fs.c:1082      LDI16 RP0,1
.org 0x3284
    BEQ +4 ; ahn8_fs.c:1083      BEQ +4
.org 0x3286
    LDI16 RP0,0x0000 ; ahn8_fs.c:1084      LDI16 RP0,0
.org 0x328A
    OR R0,R1 ; ahn8_fs.c:1085      OR R0,R1
.org 0x328C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1086      LDI16 RP0,0
.org 0x3290
    BEQ +2 ; ahn8_fs.c:1087      BEQ +2
.org 0x3292
    INC16 RP0 ; ahn8_fs.c:1088      INC16 RP0
.org 0x3294
    JR +4 ; ahn8_fs.c:1089      JR L_136
.org 0x3296
    LDI16 RP0,0x0001 ; ahn8_fs.c:1091      LDI16 RP0,1
.org 0x329A
    OR R0,R1 ; ahn8_fs.c:1093      OR R0,R1
.org 0x329C
    BEQ +3 ; ahn8_fs.c:1094      BEQ L_133
.org 0x329E
    JMP 0x3517 ; ahn8_fs.c:1096      JMP L_124
.org 0x32A1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1099      LDI16 RP0,0x0000
.org 0x32A5
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1100      STXI16 [RP3+6],RP0
.org 0x32A8
    LDI16 RP0,0x0000 ; ahn8_fs.c:1102      LDI16 RP0,0x0000
.org 0x32AC
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1103      STXI16 [RP3+8],RP0
.org 0x32AF
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1105      LDXI16 RP0,[RP3+8]
.org 0x32B2
    LDI16 RP1,0x0008 ; ahn8_fs.c:1106      LDI16 RP1,0x0008
.org 0x32B6
    CMP16 RP0,RP1 ; ahn8_fs.c:1107      CMP16 RP0,RP1
.org 0x32B8
    BLO +3 ; ahn8_fs.c:1108      BLO +3
.org 0x32BA
    JMP 0x3362 ; ahn8_fs.c:1109      JMP L_144
.org 0x32BD
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1110      LDI16 RP0,g_sector_0
.org 0x32C1
    PUSH16 RP0 ; ahn8_fs.c:1111      PUSH16 RP0
.org 0x32C3
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1112      LDXI16 RP0,[RP3+4]
.org 0x32C6
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1113      LDXI16 RP1,[RP3+8]
.org 0x32C9
    ADD16 RP0,RP1 ; ahn8_fs.c:1114      ADD16 RP0,RP1
.org 0x32CB
    MOV16 RP1,RP0 ; ahn8_fs.c:1115      MOV16 RP1,RP0
.org 0x32CD
    POP16 RP0 ; ahn8_fs.c:1116      POP16 RP0
.org 0x32CF
    ADD16 RP0,RP1 ; ahn8_fs.c:1117      ADD16 RP0,RP1
.org 0x32D1
    LDX R0,[RP0] ; ahn8_fs.c:1118      LDX R0,[RP0]
.org 0x32D3
    LDI R1,0x00 ; ahn8_fs.c:1119      LDI R1,0
.org 0x32D6
    LDI R1,0x00 ; ahn8_fs.c:1120      LDI R1,0
.org 0x32D9
    STXI [RP3+10],R0 ; ahn8_fs.c:1121      STXI [RP3+10],R0
.org 0x32DC
    LDXI R0,[RP3+10] ; ahn8_fs.c:1122      LDXI R0,[RP3+10]
.org 0x32DF
    LDI R1,0x00 ; ahn8_fs.c:1123      LDI R1,0
.org 0x32E2
    LDI16 RP1,0x0020 ; ahn8_fs.c:1124      LDI16 RP1,0x0020
.org 0x32E6
    CMP16 RP0,RP1 ; ahn8_fs.c:1125      CMP16 RP0,RP1
.org 0x32E8
    BNE +2 ; ahn8_fs.c:1126      BNE L_146
.org 0x32EA
    JR +118 ; ahn8_fs.c:1128      JR L_144
.org 0x32EC
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1130      LDXI16 RP0,[RP3+0]
.org 0x32EF
    PUSH16 RP0 ; ahn8_fs.c:1131      PUSH16 RP0
.org 0x32F1
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1132      LDXI16 RP0,[RP3+6]
.org 0x32F4
    MOV16 RP2,RP0 ; ahn8_fs.c:1133      MOV16 RP2,RP0
.org 0x32F6
    INC16 RP0 ; ahn8_fs.c:1134      INC16 RP0
.org 0x32F8
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1135      STXI16 [RP3+6],RP0
.org 0x32FB
    MOV16 RP0,RP2 ; ahn8_fs.c:1136      MOV16 RP0,RP2
.org 0x32FD
    MOV16 RP1,RP0 ; ahn8_fs.c:1137      MOV16 RP1,RP0
.org 0x32FF
    POP16 RP0 ; ahn8_fs.c:1138      POP16 RP0
.org 0x3301
    ADD16 RP0,RP1 ; ahn8_fs.c:1139      ADD16 RP0,RP1
.org 0x3303
    PUSH16 RP0 ; ahn8_fs.c:1140      PUSH16 RP0
.org 0x3305
    LDXI R0,[RP3+10] ; ahn8_fs.c:1141      LDXI R0,[RP3+10]
.org 0x3308
    LDI R1,0x00 ; ahn8_fs.c:1142      LDI R1,0
.org 0x330B
    LDI16 RP1,0x0020 ; ahn8_fs.c:1143      LDI16 RP1,0x0020
.org 0x330F
    CMP16 RP0,RP1 ; ahn8_fs.c:1144      CMP16 RP0,RP1
.org 0x3311
    BLT +34 ; ahn8_fs.c:1145      BLT L_150
.org 0x3313
    LDXI R0,[RP3+10] ; ahn8_fs.c:1147      LDXI R0,[RP3+10]
.org 0x3316
    LDI R1,0x00 ; ahn8_fs.c:1148      LDI R1,0
.org 0x3319
    LDI16 RP1,0x007E ; ahn8_fs.c:1149      LDI16 RP1,0x007E
.org 0x331D
    CMP16 RP0,RP1 ; ahn8_fs.c:1150      CMP16 RP0,RP1
.org 0x331F
    LDI16 RP0,0x0001 ; ahn8_fs.c:1151      LDI16 RP0,1
.org 0x3323
    BLE +4 ; ahn8_fs.c:1152      BLE +4
.org 0x3325
    LDI16 RP0,0x0000 ; ahn8_fs.c:1153      LDI16 RP0,0
.org 0x3329
    OR R0,R1 ; ahn8_fs.c:1154      OR R0,R1
.org 0x332B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1155      LDI16 RP0,0
.org 0x332F
    BEQ +2 ; ahn8_fs.c:1156      BEQ +2
.org 0x3331
    INC16 RP0 ; ahn8_fs.c:1157      INC16 RP0
.org 0x3333
    JR +4 ; ahn8_fs.c:1158      JR L_151
.org 0x3335
    LDI16 RP0,0x0000 ; ahn8_fs.c:1160      LDI16 RP0,0
.org 0x3339
    OR R0,R1 ; ahn8_fs.c:1162      OR R0,R1
.org 0x333B
    BEQ +8 ; ahn8_fs.c:1163      BEQ L_148
.org 0x333D
    LDXI R0,[RP3+10] ; ahn8_fs.c:1165      LDXI R0,[RP3+10]
.org 0x3340
    LDI R1,0x00 ; ahn8_fs.c:1166      LDI R1,0
.org 0x3343
    JR +4 ; ahn8_fs.c:1167      JR L_149
.org 0x3345
    LDI16 RP0,0x003F ; ahn8_fs.c:1169      LDI16 RP0,0x003F
.org 0x3349
    LDI R1,0x00 ; ahn8_fs.c:1171      LDI R1,0
.org 0x334C
    LDI R1,0x00 ; ahn8_fs.c:1172      LDI R1,0
.org 0x334F
    POP16 RP1 ; ahn8_fs.c:1173      POP16 RP1
.org 0x3351
    STX [RP1],R0 ; ahn8_fs.c:1174      STX [RP1],R0
.org 0x3353
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1177      LDXI16 RP0,[RP3+8]
.org 0x3356
    MOV16 RP2,RP0 ; ahn8_fs.c:1178      MOV16 RP2,RP0
.org 0x3358
    INC16 RP0 ; ahn8_fs.c:1179      INC16 RP0
.org 0x335A
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1180      STXI16 [RP3+8],RP0
.org 0x335D
    MOV16 RP0,RP2 ; ahn8_fs.c:1181      MOV16 RP0,RP2
.org 0x335F
    JMP 0x32AF ; ahn8_fs.c:1182      JMP L_142
.org 0x3362
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1186      LDI16 RP0,g_sector_0
.org 0x3366
    PUSH16 RP0 ; ahn8_fs.c:1187      PUSH16 RP0
.org 0x3368
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1188      LDXI16 RP0,[RP3+4]
.org 0x336B
    LDI16 RP1,0x0008 ; ahn8_fs.c:1189      LDI16 RP1,0x0008
.org 0x336F
    ADD16 RP0,RP1 ; ahn8_fs.c:1190      ADD16 RP0,RP1
.org 0x3371
    MOV16 RP1,RP0 ; ahn8_fs.c:1191      MOV16 RP1,RP0
.org 0x3373
    POP16 RP0 ; ahn8_fs.c:1192      POP16 RP0
.org 0x3375
    ADD16 RP0,RP1 ; ahn8_fs.c:1193      ADD16 RP0,RP1
.org 0x3377
    LDX R0,[RP0] ; ahn8_fs.c:1194      LDX R0,[RP0]
.org 0x3379
    LDI R1,0x00 ; ahn8_fs.c:1195      LDI R1,0
.org 0x337C
    LDI16 RP1,0x0020 ; ahn8_fs.c:1196      LDI16 RP1,0x0020
.org 0x3380
    CMP16 RP0,RP1 ; ahn8_fs.c:1197      CMP16 RP0,RP1
.org 0x3382
    BNE +3 ; ahn8_fs.c:1198      BNE +3
.org 0x3384
    JMP 0x3465 ; ahn8_fs.c:1199      JMP L_152
.org 0x3387
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1201      LDXI16 RP0,[RP3+0]
.org 0x338A
    PUSH16 RP0 ; ahn8_fs.c:1202      PUSH16 RP0
.org 0x338C
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1203      LDXI16 RP0,[RP3+6]
.org 0x338F
    MOV16 RP2,RP0 ; ahn8_fs.c:1204      MOV16 RP2,RP0
.org 0x3391
    INC16 RP0 ; ahn8_fs.c:1205      INC16 RP0
.org 0x3393
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1206      STXI16 [RP3+6],RP0
.org 0x3396
    MOV16 RP0,RP2 ; ahn8_fs.c:1207      MOV16 RP0,RP2
.org 0x3398
    MOV16 RP1,RP0 ; ahn8_fs.c:1208      MOV16 RP1,RP0
.org 0x339A
    POP16 RP0 ; ahn8_fs.c:1209      POP16 RP0
.org 0x339C
    ADD16 RP0,RP1 ; ahn8_fs.c:1210      ADD16 RP0,RP1
.org 0x339E
    PUSH16 RP0 ; ahn8_fs.c:1211      PUSH16 RP0
.org 0x33A0
    LDI16 RP0,0x002E ; ahn8_fs.c:1212      LDI16 RP0,0x002E
.org 0x33A4
    LDI R1,0x00 ; ahn8_fs.c:1213      LDI R1,0
.org 0x33A7
    POP16 RP1 ; ahn8_fs.c:1214      POP16 RP1
.org 0x33A9
    STX [RP1],R0 ; ahn8_fs.c:1215      STX [RP1],R0
.org 0x33AB
    LDI16 RP0,0x0008 ; ahn8_fs.c:1217      LDI16 RP0,0x0008
.org 0x33AF
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1218      STXI16 [RP3+8],RP0
.org 0x33B2
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1220      LDXI16 RP0,[RP3+8]
.org 0x33B5
    LDI16 RP1,0x000B ; ahn8_fs.c:1221      LDI16 RP1,0x000B
.org 0x33B9
    CMP16 RP0,RP1 ; ahn8_fs.c:1222      CMP16 RP0,RP1
.org 0x33BB
    BLO +3 ; ahn8_fs.c:1223      BLO +3
.org 0x33BD
    JMP 0x3465 ; ahn8_fs.c:1224      JMP L_158
.org 0x33C0
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1225      LDI16 RP0,g_sector_0
.org 0x33C4
    PUSH16 RP0 ; ahn8_fs.c:1226      PUSH16 RP0
.org 0x33C6
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1227      LDXI16 RP0,[RP3+4]
.org 0x33C9
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1228      LDXI16 RP1,[RP3+8]
.org 0x33CC
    ADD16 RP0,RP1 ; ahn8_fs.c:1229      ADD16 RP0,RP1
.org 0x33CE
    MOV16 RP1,RP0 ; ahn8_fs.c:1230      MOV16 RP1,RP0
.org 0x33D0
    POP16 RP0 ; ahn8_fs.c:1231      POP16 RP0
.org 0x33D2
    ADD16 RP0,RP1 ; ahn8_fs.c:1232      ADD16 RP0,RP1
.org 0x33D4
    LDX R0,[RP0] ; ahn8_fs.c:1233      LDX R0,[RP0]
.org 0x33D6
    LDI R1,0x00 ; ahn8_fs.c:1234      LDI R1,0
.org 0x33D9
    LDI R1,0x00 ; ahn8_fs.c:1235      LDI R1,0
.org 0x33DC
    STXI [RP3+10],R0 ; ahn8_fs.c:1236      STXI [RP3+10],R0
.org 0x33DF
    LDXI R0,[RP3+10] ; ahn8_fs.c:1237      LDXI R0,[RP3+10]
.org 0x33E2
    LDI R1,0x00 ; ahn8_fs.c:1238      LDI R1,0
.org 0x33E5
    LDI16 RP1,0x0020 ; ahn8_fs.c:1239      LDI16 RP1,0x0020
.org 0x33E9
    CMP16 RP0,RP1 ; ahn8_fs.c:1240      CMP16 RP0,RP1
.org 0x33EB
    BNE +2 ; ahn8_fs.c:1241      BNE L_160
.org 0x33ED
    JR +118 ; ahn8_fs.c:1243      JR L_158
.org 0x33EF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1245      LDXI16 RP0,[RP3+0]
.org 0x33F2
    PUSH16 RP0 ; ahn8_fs.c:1246      PUSH16 RP0
.org 0x33F4
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1247      LDXI16 RP0,[RP3+6]
.org 0x33F7
    MOV16 RP2,RP0 ; ahn8_fs.c:1248      MOV16 RP2,RP0
.org 0x33F9
    INC16 RP0 ; ahn8_fs.c:1249      INC16 RP0
.org 0x33FB
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1250      STXI16 [RP3+6],RP0
.org 0x33FE
    MOV16 RP0,RP2 ; ahn8_fs.c:1251      MOV16 RP0,RP2
.org 0x3400
    MOV16 RP1,RP0 ; ahn8_fs.c:1252      MOV16 RP1,RP0
.org 0x3402
    POP16 RP0 ; ahn8_fs.c:1253      POP16 RP0
.org 0x3404
    ADD16 RP0,RP1 ; ahn8_fs.c:1254      ADD16 RP0,RP1
.org 0x3406
    PUSH16 RP0 ; ahn8_fs.c:1255      PUSH16 RP0
.org 0x3408
    LDXI R0,[RP3+10] ; ahn8_fs.c:1256      LDXI R0,[RP3+10]
.org 0x340B
    LDI R1,0x00 ; ahn8_fs.c:1257      LDI R1,0
.org 0x340E
    LDI16 RP1,0x0020 ; ahn8_fs.c:1258      LDI16 RP1,0x0020
.org 0x3412
    CMP16 RP0,RP1 ; ahn8_fs.c:1259      CMP16 RP0,RP1
.org 0x3414
    BLT +34 ; ahn8_fs.c:1260      BLT L_164
.org 0x3416
    LDXI R0,[RP3+10] ; ahn8_fs.c:1262      LDXI R0,[RP3+10]
.org 0x3419
    LDI R1,0x00 ; ahn8_fs.c:1263      LDI R1,0
.org 0x341C
    LDI16 RP1,0x007E ; ahn8_fs.c:1264      LDI16 RP1,0x007E
.org 0x3420
    CMP16 RP0,RP1 ; ahn8_fs.c:1265      CMP16 RP0,RP1
.org 0x3422
    LDI16 RP0,0x0001 ; ahn8_fs.c:1266      LDI16 RP0,1
.org 0x3426
    BLE +4 ; ahn8_fs.c:1267      BLE +4
.org 0x3428
    LDI16 RP0,0x0000 ; ahn8_fs.c:1268      LDI16 RP0,0
.org 0x342C
    OR R0,R1 ; ahn8_fs.c:1269      OR R0,R1
.org 0x342E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1270      LDI16 RP0,0
.org 0x3432
    BEQ +2 ; ahn8_fs.c:1271      BEQ +2
.org 0x3434
    INC16 RP0 ; ahn8_fs.c:1272      INC16 RP0
.org 0x3436
    JR +4 ; ahn8_fs.c:1273      JR L_165
.org 0x3438
    LDI16 RP0,0x0000 ; ahn8_fs.c:1275      LDI16 RP0,0
.org 0x343C
    OR R0,R1 ; ahn8_fs.c:1277      OR R0,R1
.org 0x343E
    BEQ +8 ; ahn8_fs.c:1278      BEQ L_162
.org 0x3440
    LDXI R0,[RP3+10] ; ahn8_fs.c:1280      LDXI R0,[RP3+10]
.org 0x3443
    LDI R1,0x00 ; ahn8_fs.c:1281      LDI R1,0
.org 0x3446
    JR +4 ; ahn8_fs.c:1282      JR L_163
.org 0x3448
    LDI16 RP0,0x003F ; ahn8_fs.c:1284      LDI16 RP0,0x003F
.org 0x344C
    LDI R1,0x00 ; ahn8_fs.c:1286      LDI R1,0
.org 0x344F
    LDI R1,0x00 ; ahn8_fs.c:1287      LDI R1,0
.org 0x3452
    POP16 RP1 ; ahn8_fs.c:1288      POP16 RP1
.org 0x3454
    STX [RP1],R0 ; ahn8_fs.c:1289      STX [RP1],R0
.org 0x3456
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1292      LDXI16 RP0,[RP3+8]
.org 0x3459
    MOV16 RP2,RP0 ; ahn8_fs.c:1293      MOV16 RP2,RP0
.org 0x345B
    INC16 RP0 ; ahn8_fs.c:1294      INC16 RP0
.org 0x345D
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1295      STXI16 [RP3+8],RP0
.org 0x3460
    MOV16 RP0,RP2 ; ahn8_fs.c:1296      MOV16 RP0,RP2
.org 0x3462
    JMP 0x33B2 ; ahn8_fs.c:1297      JMP L_156
.org 0x3465
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1303      LDXI16 RP0,[RP3+0]
.org 0x3468
    LDXI16 RP1,[RP3+6] ; ahn8_fs.c:1304      LDXI16 RP1,[RP3+6]
.org 0x346B
    ADD16 RP0,RP1 ; ahn8_fs.c:1305      ADD16 RP0,RP1
.org 0x346D
    PUSH16 RP0 ; ahn8_fs.c:1306      PUSH16 RP0
.org 0x346F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1307      LDI16 RP0,0x0000
.org 0x3473
    LDI R1,0x00 ; ahn8_fs.c:1308      LDI R1,0
.org 0x3476
    POP16 RP1 ; ahn8_fs.c:1309      POP16 RP1
.org 0x3478
    STX [RP1],R0 ; ahn8_fs.c:1310      STX [RP1],R0
.org 0x347A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1311      LDXI16 RP0,[RP3+0]
.org 0x347D
    LDI16 RP1,0x000D ; ahn8_fs.c:1312      LDI16 RP1,13
.org 0x3481
    ADD16 RP0,RP1 ; ahn8_fs.c:1313      ADD16 RP0,RP1
.org 0x3483
    PUSH16 RP0 ; ahn8_fs.c:1314      PUSH16 RP0
.org 0x3485
    LDXI R0,[RP3+11] ; ahn8_fs.c:1315      LDXI R0,[RP3+11]
.org 0x3488
    LDI R1,0x00 ; ahn8_fs.c:1316      LDI R1,0
.org 0x348B
    LDI R1,0x00 ; ahn8_fs.c:1317      LDI R1,0
.org 0x348E
    POP16 RP1 ; ahn8_fs.c:1318      POP16 RP1
.org 0x3490
    STX [RP1],R0 ; ahn8_fs.c:1319      STX [RP1],R0
.org 0x3492
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1321      LDXI16 RP0,[RP3+0]
.org 0x3495
    LDI16 RP1,0x000E ; ahn8_fs.c:1322      LDI16 RP1,14
.org 0x3499
    ADD16 RP0,RP1 ; ahn8_fs.c:1323      ADD16 RP0,RP1
.org 0x349B
    PUSH16 RP0 ; ahn8_fs.c:1324      PUSH16 RP0
.org 0x349D
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1325      LDXI16 RP0,[RP3+4]
.org 0x34A0
    LDI16 RP1,0x001A ; ahn8_fs.c:1326      LDI16 RP1,0x001A
.org 0x34A4
    ADD16 RP0,RP1 ; ahn8_fs.c:1327      ADD16 RP0,RP1
.org 0x34A6
    PUSH16 RP0 ; ahn8_fs.c:1328      PUSH16 RP0
.org 0x34A8
    CALL 0x38AF ; ahn8_fs.c:1329      CALL fn_word_at_56
.org 0x34AB
    ADJSP +2 ; ahn8_fs.c:1330      ADJSP +2
.org 0x34AD
    POP16 RP1 ; ahn8_fs.c:1331      POP16 RP1
.org 0x34AF
    STX16 [RP1],RP0 ; ahn8_fs.c:1332      STX16 [RP1],RP0
.org 0x34B1
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1333      LDXI16 RP0,[RP3+0]
.org 0x34B4
    LDI16 RP1,0x0010 ; ahn8_fs.c:1334      LDI16 RP1,16
.org 0x34B8
    ADD16 RP0,RP1 ; ahn8_fs.c:1335      ADD16 RP0,RP1
.org 0x34BA
    PUSH16 RP0 ; ahn8_fs.c:1336      PUSH16 RP0
.org 0x34BC
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1337      LDXI16 RP0,[RP3+4]
.org 0x34BF
    LDI16 RP1,0x0014 ; ahn8_fs.c:1338      LDI16 RP1,0x0014
.org 0x34C3
    ADD16 RP0,RP1 ; ahn8_fs.c:1339      ADD16 RP0,RP1
.org 0x34C5
    PUSH16 RP0 ; ahn8_fs.c:1340      PUSH16 RP0
.org 0x34C7
    CALL 0x38AF ; ahn8_fs.c:1341      CALL fn_word_at_56
.org 0x34CA
    ADJSP +2 ; ahn8_fs.c:1342      ADJSP +2
.org 0x34CC
    ANDI R1,0x0F ; ahn8_fs.c:1343      ANDI R1,15
.org 0x34CF
    POP16 RP1 ; ahn8_fs.c:1344      POP16 RP1
.org 0x34D1
    STX16 [RP1],RP0 ; ahn8_fs.c:1345      STX16 [RP1],RP0
.org 0x34D3
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1347      LDXI16 RP0,[RP3+0]
.org 0x34D6
    LDI16 RP1,0x0012 ; ahn8_fs.c:1348      LDI16 RP1,18
.org 0x34DA
    ADD16 RP0,RP1 ; ahn8_fs.c:1349      ADD16 RP0,RP1
.org 0x34DC
    PUSH16 RP0 ; ahn8_fs.c:1350      PUSH16 RP0
.org 0x34DE
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1351      LDXI16 RP0,[RP3+4]
.org 0x34E1
    LDI16 RP1,0x001C ; ahn8_fs.c:1352      LDI16 RP1,0x001C
.org 0x34E5
    ADD16 RP0,RP1 ; ahn8_fs.c:1353      ADD16 RP0,RP1
.org 0x34E7
    PUSH16 RP0 ; ahn8_fs.c:1354      PUSH16 RP0
.org 0x34E9
    CALL 0x38AF ; ahn8_fs.c:1355      CALL fn_word_at_56
.org 0x34EC
    ADJSP +2 ; ahn8_fs.c:1356      ADJSP +2
.org 0x34EE
    POP16 RP1 ; ahn8_fs.c:1357      POP16 RP1
.org 0x34F0
    STX16 [RP1],RP0 ; ahn8_fs.c:1358      STX16 [RP1],RP0
.org 0x34F2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1359      LDXI16 RP0,[RP3+0]
.org 0x34F5
    LDI16 RP1,0x0014 ; ahn8_fs.c:1360      LDI16 RP1,20
.org 0x34F9
    ADD16 RP0,RP1 ; ahn8_fs.c:1361      ADD16 RP0,RP1
.org 0x34FB
    PUSH16 RP0 ; ahn8_fs.c:1362      PUSH16 RP0
.org 0x34FD
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1363      LDXI16 RP0,[RP3+4]
.org 0x3500
    LDI16 RP1,0x001E ; ahn8_fs.c:1364      LDI16 RP1,0x001E
.org 0x3504
    ADD16 RP0,RP1 ; ahn8_fs.c:1365      ADD16 RP0,RP1
.org 0x3506
    PUSH16 RP0 ; ahn8_fs.c:1366      PUSH16 RP0
.org 0x3508
    CALL 0x38AF ; ahn8_fs.c:1367      CALL fn_word_at_56
.org 0x350B
    ADJSP +2 ; ahn8_fs.c:1368      ADJSP +2
.org 0x350D
    POP16 RP1 ; ahn8_fs.c:1369      POP16 RP1
.org 0x350F
    STX16 [RP1],RP0 ; ahn8_fs.c:1370      STX16 [RP1],RP0
.org 0x3511
    LDI16 RP0,0x0000 ; ahn8_fs.c:1372      LDI16 RP0,0x0000
.org 0x3515
    JR +7 ; ahn8_fs.c:1373      JR L_111
.org 0x3517
    JMP 0x319F ; ahn8_fs.c:1377      JMP L_123
.org 0x351A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1381      LDI16 RP0,0
.org 0x351E
    LDI16 RP1,0x000C ; ahn8_fs.c:1383      LDI16 RP1,12
.org 0x3522
    ADD16 RP3,RP1 ; ahn8_fs.c:1384      ADD16 RP3,RP1
.org 0x3524
    RET ; ahn8_fs.c:1385      RET
.org 0x3525
    LDI16 RP1,0x000C ; ahn8_fs.c:1389      LDI16 RP1,12
.org 0x3529
    SUB16 RP3,RP1 ; ahn8_fs.c:1390      SUB16 RP3,RP1
.org 0x352B
    LDI16 RP1,0xA000 ; ahn8_fs.c:1391      LDI16 RP1,0xA000
.org 0x352F
    CMP16 RP3,RP1 ; ahn8_fs.c:1392      CMP16 RP3,RP1
.org 0x3531
    BHS +3 ; ahn8_fs.c:1393      BHS +3
.org 0x3533
    JMP 0x43EA ; ahn8_fs.c:1394      JMP __frame_fault
.org 0x3536
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1395      LDS16 RP0,[SP+2]
.org 0x3539
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1396      STXI16 [RP3+0],RP0
.org 0x353C
    LD R0,[0x8BFB] ; ahn8_fs.c:1399      LD R0,[g_mounted_562]
.org 0x3540
    LDI R1,0x00 ; ahn8_fs.c:1400      LDI R1,0
.org 0x3543
    OR R0,R1 ; ahn8_fs.c:1401      OR R0,R1
.org 0x3545
    LDI16 RP0,0x0000 ; ahn8_fs.c:1402      LDI16 RP0,0
.org 0x3549
    BNE +2 ; ahn8_fs.c:1403      BNE +2
.org 0x354B
    INC16 RP0 ; ahn8_fs.c:1404      INC16 RP0
.org 0x354D
    OR R0,R1 ; ahn8_fs.c:1405      OR R0,R1
.org 0x354F
    BEQ +7 ; ahn8_fs.c:1406      BEQ L_169
.org 0x3551
    LDI16 RP0,0x0103 ; ahn8_fs.c:1408      LDI16 RP0,0x0103
.org 0x3555
    JMP 0x3613 ; ahn8_fs.c:1409      JMP L_166
.org 0x3558
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1412      LDXI16 RP0,[RP3+0]
.org 0x355B
    LDI16 RP1,0x000D ; ahn8_fs.c:1413      LDI16 RP1,13
.org 0x355F
    ADD16 RP0,RP1 ; ahn8_fs.c:1414      ADD16 RP0,RP1
.org 0x3561
    LDX R0,[RP0] ; ahn8_fs.c:1415      LDX R0,[RP0]
.org 0x3563
    LDI R1,0x00 ; ahn8_fs.c:1416      LDI R1,0
.org 0x3566
    ANDI R0,0x18 ; ahn8_fs.c:1417      ANDI R0,24
.org 0x3569
    LDI R1,0x00 ; ahn8_fs.c:1418      LDI R1,0
.org 0x356C
    OR R0,R1 ; ahn8_fs.c:1419      OR R0,R1
.org 0x356E
    BEQ +7 ; ahn8_fs.c:1420      BEQ L_171
.org 0x3570
    LDI16 RP0,0x0101 ; ahn8_fs.c:1422      LDI16 RP0,0x0101
.org 0x3574
    JMP 0x3613 ; ahn8_fs.c:1423      JMP L_166
.org 0x3577
    LDI16 RP0,0x8BED ; ahn8_fs.c:1426      LDI16 RP0,g_remaining_548
.org 0x357B
    PUSH16 RP0 ; ahn8_fs.c:1427      PUSH16 RP0
.org 0x357D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1428      LDXI16 RP0,[RP3+0]
.org 0x3580
    LDI16 RP1,0x0012 ; ahn8_fs.c:1429      LDI16 RP1,18
.org 0x3584
    ADD16 RP0,RP1 ; ahn8_fs.c:1430      ADD16 RP0,RP1
.org 0x3586
    LDX16 RP0,[RP0] ; ahn8_fs.c:1431      LDX16 RP0,[RP0]
.org 0x3588
    PUSH16 RP0 ; ahn8_fs.c:1432      PUSH16 RP0
.org 0x358A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1433      LDXI16 RP0,[RP3+0]
.org 0x358D
    LDI16 RP1,0x0014 ; ahn8_fs.c:1434      LDI16 RP1,20
.org 0x3591
    ADD16 RP0,RP1 ; ahn8_fs.c:1435      ADD16 RP0,RP1
.org 0x3593
    LDX16 RP0,[RP0] ; ahn8_fs.c:1436      LDX16 RP0,[RP0]
.org 0x3595
    PUSH16 RP0 ; ahn8_fs.c:1437      PUSH16 RP0
.org 0x3597
    CALL 0x395E ; ahn8_fs.c:1438      CALL fn_set32_58
.org 0x359A
    ADJSP +6 ; ahn8_fs.c:1439      ADJSP +6
.org 0x359C
    LDI16 RP0,0x8BED ; ahn8_fs.c:1441      LDI16 RP0,g_remaining_548
.org 0x35A0
    LDX16 RP0,[RP0] ; ahn8_fs.c:1442      LDX16 RP0,[RP0]
.org 0x35A2
    OR R0,R1 ; ahn8_fs.c:1443      OR R0,R1
.org 0x35A4
    LDI16 RP0,0x0000 ; ahn8_fs.c:1444      LDI16 RP0,0
.org 0x35A8
    BNE +2 ; ahn8_fs.c:1445      BNE +2
.org 0x35AA
    INC16 RP0 ; ahn8_fs.c:1446      INC16 RP0
.org 0x35AC
    OR R0,R1 ; ahn8_fs.c:1447      OR R0,R1
.org 0x35AE
    BEQ +34 ; ahn8_fs.c:1448      BEQ L_175
.org 0x35B0
    LDI16 RP0,0x8BED ; ahn8_fs.c:1450      LDI16 RP0,g_remaining_548
.org 0x35B4
    LDI16 RP1,0x0002 ; ahn8_fs.c:1451      LDI16 RP1,2
.org 0x35B8
    ADD16 RP0,RP1 ; ahn8_fs.c:1452      ADD16 RP0,RP1
.org 0x35BA
    LDX16 RP0,[RP0] ; ahn8_fs.c:1453      LDX16 RP0,[RP0]
.org 0x35BC
    OR R0,R1 ; ahn8_fs.c:1454      OR R0,R1
.org 0x35BE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1455      LDI16 RP0,0
.org 0x35C2
    BNE +2 ; ahn8_fs.c:1456      BNE +2
.org 0x35C4
    INC16 RP0 ; ahn8_fs.c:1457      INC16 RP0
.org 0x35C6
    OR R0,R1 ; ahn8_fs.c:1458      OR R0,R1
.org 0x35C8
    LDI16 RP0,0x0000 ; ahn8_fs.c:1459      LDI16 RP0,0
.org 0x35CC
    BEQ +2 ; ahn8_fs.c:1460      BEQ +2
.org 0x35CE
    INC16 RP0 ; ahn8_fs.c:1461      INC16 RP0
.org 0x35D0
    JR +4 ; ahn8_fs.c:1462      JR L_176
.org 0x35D2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1464      LDI16 RP0,0
.org 0x35D6
    OR R0,R1 ; ahn8_fs.c:1466      OR R0,R1
.org 0x35D8
    BEQ +14 ; ahn8_fs.c:1467      BEQ L_173
.org 0x35DA
    LDI16 RP0,0x0002 ; ahn8_fs.c:1469      LDI16 RP0,0x0002
.org 0x35DE
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1470      ST16 [g_mode_554+0],RP0
.org 0x35E2
    LDI16 RP0,0x0000 ; ahn8_fs.c:1471      LDI16 RP0,0x0000
.org 0x35E6
    JR +43 ; ahn8_fs.c:1472      JR L_166
.org 0x35E8
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1476      LDXI16 RP0,[RP3+0]
.org 0x35EB
    LDI16 RP1,0x000E ; ahn8_fs.c:1477      LDI16 RP1,14
.org 0x35EF
    ADD16 RP0,RP1 ; ahn8_fs.c:1478      ADD16 RP0,RP1
.org 0x35F1
    LDX16 RP0,[RP0] ; ahn8_fs.c:1479      LDX16 RP0,[RP0]
.org 0x35F3
    PUSH16 RP0 ; ahn8_fs.c:1480      PUSH16 RP0
.org 0x35F5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1481      LDXI16 RP0,[RP3+0]
.org 0x35F8
    LDI16 RP1,0x0010 ; ahn8_fs.c:1482      LDI16 RP1,16
.org 0x35FC
    ADD16 RP0,RP1 ; ahn8_fs.c:1483      ADD16 RP0,RP1
.org 0x35FE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1484      LDX16 RP0,[RP0]
.org 0x3600
    PUSH16 RP0 ; ahn8_fs.c:1485      PUSH16 RP0
.org 0x3602
    LDI16 RP0,0x0002 ; ahn8_fs.c:1486      LDI16 RP0,0x0002
.org 0x3606
    PUSH16 RP0 ; ahn8_fs.c:1487      PUSH16 RP0
.org 0x3608
    CALL 0x4340 ; ahn8_fs.c:1488      CALL fn_make_cursor_72
.org 0x360B
    ADJSP +6 ; ahn8_fs.c:1489      ADJSP +6
.org 0x360D
    JR +4 ; ahn8_fs.c:1490      JR L_166
.org 0x360F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1492      LDI16 RP0,0
.org 0x3613
    LDI16 RP1,0x000C ; ahn8_fs.c:1494      LDI16 RP1,12
.org 0x3617
    ADD16 RP3,RP1 ; ahn8_fs.c:1495      ADD16 RP3,RP1
.org 0x3619
    RET ; ahn8_fs.c:1496      RET
.org 0x361A
    LDI16 RP1,0x000E ; ahn8_fs.c:1500      LDI16 RP1,14
.org 0x361E
    SUB16 RP3,RP1 ; ahn8_fs.c:1501      SUB16 RP3,RP1
.org 0x3620
    LDI16 RP1,0xA000 ; ahn8_fs.c:1502      LDI16 RP1,0xA000
.org 0x3624
    CMP16 RP3,RP1 ; ahn8_fs.c:1503      CMP16 RP3,RP1
.org 0x3626
    BHS +3 ; ahn8_fs.c:1504      BHS +3
.org 0x3628
    JMP 0x43EA ; ahn8_fs.c:1505      JMP __frame_fault
.org 0x362B
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1506      LDS16 RP0,[SP+6]
.org 0x362E
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1507      STXI16 [RP3+0],RP0
.org 0x3631
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1508      LDS16 RP0,[SP+4]
.org 0x3634
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1509      STXI16 [RP3+2],RP0
.org 0x3637
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1510      LDS16 RP0,[SP+2]
.org 0x363A
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1511      STXI16 [RP3+4],RP0
.org 0x363D
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1517      LDXI16 RP0,[RP3+4]
.org 0x3640
    PUSH16 RP0 ; ahn8_fs.c:1518      PUSH16 RP0
.org 0x3642
    LDI16 RP0,0x0000 ; ahn8_fs.c:1519      LDI16 RP0,0x0000
.org 0x3646
    POP16 RP1 ; ahn8_fs.c:1520      POP16 RP1
.org 0x3648
    STX16 [RP1],RP0 ; ahn8_fs.c:1521      STX16 [RP1],RP0
.org 0x364A
    LD16 RP0,[0x8BF3] ; ahn8_fs.c:1523      LD16 RP0,[g_mode_554]
.org 0x364E
    LDI16 RP1,0x0002 ; ahn8_fs.c:1524      LDI16 RP1,0x0002
.org 0x3652
    CMP16 RP0,RP1 ; ahn8_fs.c:1525      CMP16 RP0,RP1
.org 0x3654
    BEQ +7 ; ahn8_fs.c:1526      BEQ L_184
.org 0x3656
    LDI16 RP0,0x0103 ; ahn8_fs.c:1528      LDI16 RP0,0x0103
.org 0x365A
    JMP 0x3879 ; ahn8_fs.c:1529      JMP L_178
.org 0x365D
    LDI16 RP0,0x8BED ; ahn8_fs.c:1532      LDI16 RP0,g_remaining_548
.org 0x3661
    LDX16 RP0,[RP0] ; ahn8_fs.c:1533      LDX16 RP0,[RP0]
.org 0x3663
    OR R0,R1 ; ahn8_fs.c:1534      OR R0,R1
.org 0x3665
    LDI16 RP0,0x0000 ; ahn8_fs.c:1535      LDI16 RP0,0
.org 0x3669
    BNE +2 ; ahn8_fs.c:1536      BNE +2
.org 0x366B
    INC16 RP0 ; ahn8_fs.c:1537      INC16 RP0
.org 0x366D
    OR R0,R1 ; ahn8_fs.c:1538      OR R0,R1
.org 0x366F
    BEQ +34 ; ahn8_fs.c:1539      BEQ L_188
.org 0x3671
    LDI16 RP0,0x8BED ; ahn8_fs.c:1541      LDI16 RP0,g_remaining_548
.org 0x3675
    LDI16 RP1,0x0002 ; ahn8_fs.c:1542      LDI16 RP1,2
.org 0x3679
    ADD16 RP0,RP1 ; ahn8_fs.c:1543      ADD16 RP0,RP1
.org 0x367B
    LDX16 RP0,[RP0] ; ahn8_fs.c:1544      LDX16 RP0,[RP0]
.org 0x367D
    OR R0,R1 ; ahn8_fs.c:1545      OR R0,R1
.org 0x367F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1546      LDI16 RP0,0
.org 0x3683
    BNE +2 ; ahn8_fs.c:1547      BNE +2
.org 0x3685
    INC16 RP0 ; ahn8_fs.c:1548      INC16 RP0
.org 0x3687
    OR R0,R1 ; ahn8_fs.c:1549      OR R0,R1
.org 0x3689
    LDI16 RP0,0x0000 ; ahn8_fs.c:1550      LDI16 RP0,0
.org 0x368D
    BEQ +2 ; ahn8_fs.c:1551      BEQ +2
.org 0x368F
    INC16 RP0 ; ahn8_fs.c:1552      INC16 RP0
.org 0x3691
    JR +4 ; ahn8_fs.c:1553      JR L_189
.org 0x3693
    LDI16 RP0,0x0000 ; ahn8_fs.c:1555      LDI16 RP0,0
.org 0x3697
    OR R0,R1 ; ahn8_fs.c:1557      OR R0,R1
.org 0x3699
    BEQ +7 ; ahn8_fs.c:1558      BEQ L_186
.org 0x369B
    LDI16 RP0,0x0100 ; ahn8_fs.c:1560      LDI16 RP0,0x0100
.org 0x369F
    JMP 0x3879 ; ahn8_fs.c:1561      JMP L_178
.org 0x36A2
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1565      LDXI16 RP0,[RP3+2]
.org 0x36A5
    OR R0,R1 ; ahn8_fs.c:1566      OR R0,R1
.org 0x36A7
    BEQ +50 ; ahn8_fs.c:1567      BEQ L_194
.org 0x36A9
    LDI16 RP0,0x8BED ; ahn8_fs.c:1569      LDI16 RP0,g_remaining_548
.org 0x36AD
    LDX16 RP0,[RP0] ; ahn8_fs.c:1570      LDX16 RP0,[RP0]
.org 0x36AF
    OR R0,R1 ; ahn8_fs.c:1571      OR R0,R1
.org 0x36B1
    BNE +24 ; ahn8_fs.c:1572      BNE L_196
.org 0x36B3
    LDI16 RP0,0x8BED ; ahn8_fs.c:1574      LDI16 RP0,g_remaining_548
.org 0x36B7
    LDI16 RP1,0x0002 ; ahn8_fs.c:1575      LDI16 RP1,2
.org 0x36BB
    ADD16 RP0,RP1 ; ahn8_fs.c:1576      ADD16 RP0,RP1
.org 0x36BD
    LDX16 RP0,[RP0] ; ahn8_fs.c:1577      LDX16 RP0,[RP0]
.org 0x36BF
    OR R0,R1 ; ahn8_fs.c:1578      OR R0,R1
.org 0x36C1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1579      LDI16 RP0,0
.org 0x36C5
    BEQ +2 ; ahn8_fs.c:1580      BEQ +2
.org 0x36C7
    INC16 RP0 ; ahn8_fs.c:1581      INC16 RP0
.org 0x36C9
    JR +4 ; ahn8_fs.c:1582      JR L_197
.org 0x36CB
    LDI16 RP0,0x0001 ; ahn8_fs.c:1584      LDI16 RP0,1
.org 0x36CF
    OR R0,R1 ; ahn8_fs.c:1586      OR R0,R1
.org 0x36D1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1587      LDI16 RP0,0
.org 0x36D5
    BEQ +2 ; ahn8_fs.c:1588      BEQ +2
.org 0x36D7
    INC16 RP0 ; ahn8_fs.c:1589      INC16 RP0
.org 0x36D9
    JR +4 ; ahn8_fs.c:1590      JR L_195
.org 0x36DB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1592      LDI16 RP0,0
.org 0x36DF
    OR R0,R1 ; ahn8_fs.c:1594      OR R0,R1
.org 0x36E1
    BNE +3 ; ahn8_fs.c:1595      BNE +3
.org 0x36E3
    JMP 0x3806 ; ahn8_fs.c:1596      JMP L_193
.org 0x36E6
    CALL 0x42C5 ; ahn8_fs.c:1598      CALL fn_cursor_block_71
.org 0x36E9
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1599      STXI16 [RP3+6],RP0
.org 0x36EC
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1600      LDXI16 RP0,[RP3+6]
.org 0x36EF
    OR R0,R1 ; ahn8_fs.c:1601      OR R0,R1
.org 0x36F1
    BEQ +31 ; ahn8_fs.c:1602      BEQ L_199
.org 0x36F3
    LDI16 RP0,0x0000 ; ahn8_fs.c:1604      LDI16 RP0,0x0000
.org 0x36F7
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1605      ST16 [g_mode_554+0],RP0
.org 0x36FB
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1606      LDXI16 RP0,[RP3+6]
.org 0x36FE
    LDI16 RP1,0x0100 ; ahn8_fs.c:1607      LDI16 RP1,0x0100
.org 0x3702
    CMP16 RP0,RP1 ; ahn8_fs.c:1608      CMP16 RP0,RP1
.org 0x3704
    BNE +6 ; ahn8_fs.c:1609      BNE L_202
.org 0x3706
    LDI16 RP0,0x0102 ; ahn8_fs.c:1611      LDI16 RP0,0x0102
.org 0x370A
    JR +3 ; ahn8_fs.c:1612      JR L_203
.org 0x370C
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1614      LDXI16 RP0,[RP3+6]
.org 0x370F
    JMP 0x3879 ; ahn8_fs.c:1616      JMP L_178
.org 0x3712
    LDI16 RP0,0x0200 ; ahn8_fs.c:1620      LDI16 RP0,0x0200
.org 0x3716
    LD16 RP1,[0x8BF7] ; ahn8_fs.c:1621      LD16 RP1,[g_offset_558]
.org 0x371A
    SUB16 RP0,RP1 ; ahn8_fs.c:1622      SUB16 RP0,RP1
.org 0x371C
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1623      STXI16 [RP3+8],RP0
.org 0x371F
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1624      LDXI16 RP0,[RP3+8]
.org 0x3722
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:1625      LDXI16 RP1,[RP3+2]
.org 0x3725
    CMP16 RP0,RP1 ; ahn8_fs.c:1626      CMP16 RP0,RP1
.org 0x3727
    BLS +6 ; ahn8_fs.c:1627      BLS L_204
.org 0x3729
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1629      LDXI16 RP0,[RP3+2]
.org 0x372C
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1630      STXI16 [RP3+8],RP0
.org 0x372F
    LDI16 RP0,0x8BED ; ahn8_fs.c:1633      LDI16 RP0,g_remaining_548
.org 0x3733
    LDI16 RP1,0x0002 ; ahn8_fs.c:1634      LDI16 RP1,2
.org 0x3737
    ADD16 RP0,RP1 ; ahn8_fs.c:1635      ADD16 RP0,RP1
.org 0x3739
    LDX16 RP0,[RP0] ; ahn8_fs.c:1636      LDX16 RP0,[RP0]
.org 0x373B
    OR R0,R1 ; ahn8_fs.c:1637      OR R0,R1
.org 0x373D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1638      LDI16 RP0,0
.org 0x3741
    BNE +2 ; ahn8_fs.c:1639      BNE +2
.org 0x3743
    INC16 RP0 ; ahn8_fs.c:1640      INC16 RP0
.org 0x3745
    OR R0,R1 ; ahn8_fs.c:1641      OR R0,R1
.org 0x3747
    BEQ +39 ; ahn8_fs.c:1642      BEQ L_208
.org 0x3749
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1644      LDXI16 RP0,[RP3+8]
.org 0x374C
    PUSH16 RP0 ; ahn8_fs.c:1645      PUSH16 RP0
.org 0x374E
    LDI16 RP0,0x8BED ; ahn8_fs.c:1646      LDI16 RP0,g_remaining_548
.org 0x3752
    LDX16 RP0,[RP0] ; ahn8_fs.c:1647      LDX16 RP0,[RP0]
.org 0x3754
    MOV16 RP1,RP0 ; ahn8_fs.c:1648      MOV16 RP1,RP0
.org 0x3756
    POP16 RP0 ; ahn8_fs.c:1649      POP16 RP0
.org 0x3758
    CMP16 RP0,RP1 ; ahn8_fs.c:1650      CMP16 RP0,RP1
.org 0x375A
    LDI16 RP0,0x0001 ; ahn8_fs.c:1651      LDI16 RP0,1
.org 0x375E
    BHI +4 ; ahn8_fs.c:1652      BHI +4
.org 0x3760
    LDI16 RP0,0x0000 ; ahn8_fs.c:1653      LDI16 RP0,0
.org 0x3764
    OR R0,R1 ; ahn8_fs.c:1654      OR R0,R1
.org 0x3766
    LDI16 RP0,0x0000 ; ahn8_fs.c:1655      LDI16 RP0,0
.org 0x376A
    BEQ +2 ; ahn8_fs.c:1656      BEQ +2
.org 0x376C
    INC16 RP0 ; ahn8_fs.c:1657      INC16 RP0
.org 0x376E
    JR +4 ; ahn8_fs.c:1658      JR L_209
.org 0x3770
    LDI16 RP0,0x0000 ; ahn8_fs.c:1660      LDI16 RP0,0
.org 0x3774
    OR R0,R1 ; ahn8_fs.c:1662      OR R0,R1
.org 0x3776
    BEQ +9 ; ahn8_fs.c:1663      BEQ L_206
.org 0x3778
    LDI16 RP0,0x8BED ; ahn8_fs.c:1665      LDI16 RP0,g_remaining_548
.org 0x377C
    LDX16 RP0,[RP0] ; ahn8_fs.c:1666      LDX16 RP0,[RP0]
.org 0x377E
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1667      STXI16 [RP3+8],RP0
.org 0x3781
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1670      LDI16 RP0,g_sector_0
.org 0x3785
    LD16 RP1,[0x8BF7] ; ahn8_fs.c:1671      LD16 RP1,[g_offset_558]
.org 0x3789
    ADD16 RP0,RP1 ; ahn8_fs.c:1672      ADD16 RP0,RP1
.org 0x378B
    PUSH16 RP0 ; ahn8_fs.c:1673      PUSH16 RP0
.org 0x378D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1674      LDXI16 RP0,[RP3+0]
.org 0x3790
    PUSH16 RP0 ; ahn8_fs.c:1675      PUSH16 RP0
.org 0x3792
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1676      LDXI16 RP0,[RP3+8]
.org 0x3795
    PUSH16 RP0 ; ahn8_fs.c:1677      PUSH16 RP0
.org 0x3797
    CALL 0x73AB ; ahn8_fs.c:1678      CALL c_61686E385F66735F636F7079
.org 0x379A
    ADJSP +6 ; ahn8_fs.c:1679      ADJSP +6
.org 0x379C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1681      LDXI16 RP0,[RP3+0]
.org 0x379F
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1682      LDXI16 RP1,[RP3+8]
.org 0x37A2
    ADD16 RP0,RP1 ; ahn8_fs.c:1683      ADD16 RP0,RP1
.org 0x37A4
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1684      STXI16 [RP3+0],RP0
.org 0x37A7
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:1685      LD16 RP0,[g_offset_558]
.org 0x37AB
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1686      LDXI16 RP1,[RP3+8]
.org 0x37AE
    ADD16 RP0,RP1 ; ahn8_fs.c:1687      ADD16 RP0,RP1
.org 0x37B0
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:1688      ST16 [g_offset_558+0],RP0
.org 0x37B4
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1689      LDXI16 RP0,[RP3+2]
.org 0x37B7
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1690      LDXI16 RP1,[RP3+8]
.org 0x37BA
    SUB16 RP0,RP1 ; ahn8_fs.c:1691      SUB16 RP0,RP1
.org 0x37BC
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1692      STXI16 [RP3+2],RP0
.org 0x37BF
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1693      LDXI16 RP0,[RP3+4]
.org 0x37C2
    PUSH16 RP0 ; ahn8_fs.c:1694      PUSH16 RP0
.org 0x37C4
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1695      LDXI16 RP0,[RP3+4]
.org 0x37C7
    LDX16 RP0,[RP0] ; ahn8_fs.c:1696      LDX16 RP0,[RP0]
.org 0x37C9
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1697      LDXI16 RP1,[RP3+8]
.org 0x37CC
    ADD16 RP0,RP1 ; ahn8_fs.c:1698      ADD16 RP0,RP1
.org 0x37CE
    POP16 RP1 ; ahn8_fs.c:1699      POP16 RP1
.org 0x37D0
    STX16 [RP1],RP0 ; ahn8_fs.c:1700      STX16 [RP1],RP0
.org 0x37D2
    LDI16 RP0,0x000A ; ahn8_fs.c:1702      LDI16 RP0,10
.org 0x37D6
    ADD16 RP0,RP3 ; ahn8_fs.c:1703      ADD16 RP0,RP3
.org 0x37D8
    PUSH16 RP0 ; ahn8_fs.c:1704      PUSH16 RP0
.org 0x37DA
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1705      LDXI16 RP0,[RP3+8]
.org 0x37DD
    PUSH16 RP0 ; ahn8_fs.c:1706      PUSH16 RP0
.org 0x37DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1707      LDI16 RP0,0x0000
.org 0x37E3
    PUSH16 RP0 ; ahn8_fs.c:1708      PUSH16 RP0
.org 0x37E5
    CALL 0x395E ; ahn8_fs.c:1709      CALL fn_set32_58
.org 0x37E8
    ADJSP +6 ; ahn8_fs.c:1710      ADJSP +6
.org 0x37EA
    LDI16 RP0,0x8BED ; ahn8_fs.c:1711      LDI16 RP0,g_remaining_548
.org 0x37EE
    PUSH16 RP0 ; ahn8_fs.c:1712      PUSH16 RP0
.org 0x37F0
    LDI16 RP0,0x8BED ; ahn8_fs.c:1713      LDI16 RP0,g_remaining_548
.org 0x37F4
    PUSH16 RP0 ; ahn8_fs.c:1714      PUSH16 RP0
.org 0x37F6
    LDI16 RP0,0x000A ; ahn8_fs.c:1715      LDI16 RP0,10
.org 0x37FA
    ADD16 RP0,RP3 ; ahn8_fs.c:1716      ADD16 RP0,RP3
.org 0x37FC
    PUSH16 RP0 ; ahn8_fs.c:1717      PUSH16 RP0
.org 0x37FE
    CALL 0x3C8F ; ahn8_fs.c:1718      CALL fn_sub32_64
.org 0x3801
    ADJSP +6 ; ahn8_fs.c:1719      ADJSP +6
.org 0x3803
    JMP 0x36A2 ; ahn8_fs.c:1723      JMP L_191
.org 0x3806
    LDI16 RP0,0x8BED ; ahn8_fs.c:1727      LDI16 RP0,g_remaining_548
.org 0x380A
    LDX16 RP0,[RP0] ; ahn8_fs.c:1728      LDX16 RP0,[RP0]
.org 0x380C
    OR R0,R1 ; ahn8_fs.c:1729      OR R0,R1
.org 0x380E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1730      LDI16 RP0,0
.org 0x3812
    BNE +2 ; ahn8_fs.c:1731      BNE +2
.org 0x3814
    INC16 RP0 ; ahn8_fs.c:1732      INC16 RP0
.org 0x3816
    OR R0,R1 ; ahn8_fs.c:1733      OR R0,R1
.org 0x3818
    BEQ +34 ; ahn8_fs.c:1734      BEQ L_212
.org 0x381A
    LDI16 RP0,0x8BED ; ahn8_fs.c:1736      LDI16 RP0,g_remaining_548
.org 0x381E
    LDI16 RP1,0x0002 ; ahn8_fs.c:1737      LDI16 RP1,2
.org 0x3822
    ADD16 RP0,RP1 ; ahn8_fs.c:1738      ADD16 RP0,RP1
.org 0x3824
    LDX16 RP0,[RP0] ; ahn8_fs.c:1739      LDX16 RP0,[RP0]
.org 0x3826
    OR R0,R1 ; ahn8_fs.c:1740      OR R0,R1
.org 0x3828
    LDI16 RP0,0x0000 ; ahn8_fs.c:1741      LDI16 RP0,0
.org 0x382C
    BNE +2 ; ahn8_fs.c:1742      BNE +2
.org 0x382E
    INC16 RP0 ; ahn8_fs.c:1743      INC16 RP0
.org 0x3830
    OR R0,R1 ; ahn8_fs.c:1744      OR R0,R1
.org 0x3832
    LDI16 RP0,0x0000 ; ahn8_fs.c:1745      LDI16 RP0,0
.org 0x3836
    BEQ +2 ; ahn8_fs.c:1746      BEQ +2
.org 0x3838
    INC16 RP0 ; ahn8_fs.c:1747      INC16 RP0
.org 0x383A
    JR +4 ; ahn8_fs.c:1748      JR L_213
.org 0x383C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1750      LDI16 RP0,0
.org 0x3840
    OR R0,R1 ; ahn8_fs.c:1752      OR R0,R1
.org 0x3842
    BEQ +43 ; ahn8_fs.c:1753      BEQ L_210
.org 0x3844
    CALL 0x40AA ; ahn8_fs.c:1756      CALL fn_next_cluster_70
.org 0x3847
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1757      STXI16 [RP3+6],RP0
.org 0x384A
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1759      LDXI16 RP0,[RP3+6]
.org 0x384D
    LDI16 RP1,0x0100 ; ahn8_fs.c:1760      LDI16 RP1,0x0100
.org 0x3851
    CMP16 RP0,RP1 ; ahn8_fs.c:1761      CMP16 RP0,RP1
.org 0x3853
    BEQ +26 ; ahn8_fs.c:1762      BEQ L_215
.org 0x3855
    LDI16 RP0,0x0000 ; ahn8_fs.c:1764      LDI16 RP0,0x0000
.org 0x3859
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1765      ST16 [g_mode_554+0],RP0
.org 0x385D
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1766      LDXI16 RP0,[RP3+6]
.org 0x3860
    OR R0,R1 ; ahn8_fs.c:1767      OR R0,R1
.org 0x3862
    BNE +6 ; ahn8_fs.c:1768      BNE L_218
.org 0x3864
    LDI16 RP0,0x0102 ; ahn8_fs.c:1770      LDI16 RP0,0x0102
.org 0x3868
    JR +3 ; ahn8_fs.c:1771      JR L_219
.org 0x386A
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1773      LDXI16 RP0,[RP3+6]
.org 0x386D
    JR +10 ; ahn8_fs.c:1775      JR L_178
.org 0x386F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1781      LDI16 RP0,0x0000
.org 0x3873
    JR +4 ; ahn8_fs.c:1782      JR L_178
.org 0x3875
    LDI16 RP0,0x0000 ; ahn8_fs.c:1784      LDI16 RP0,0
.org 0x3879
    LDI16 RP1,0x000E ; ahn8_fs.c:1786      LDI16 RP1,14
.org 0x387D
    ADD16 RP3,RP1 ; ahn8_fs.c:1787      ADD16 RP3,RP1
.org 0x387F
    RET ; ahn8_fs.c:1788      RET
.org 0x3880
    LDI16 RP1,0x0008 ; ahn8_fs.c:1792      LDI16 RP1,8
.org 0x3884
    SUB16 RP3,RP1 ; ahn8_fs.c:1793      SUB16 RP3,RP1
.org 0x3886
    LDI16 RP1,0xA000 ; ahn8_fs.c:1794      LDI16 RP1,0xA000
.org 0x388A
    CMP16 RP3,RP1 ; ahn8_fs.c:1795      CMP16 RP3,RP1
.org 0x388C
    BHS +3 ; ahn8_fs.c:1796      BHS +3
.org 0x388E
    JMP 0x43EA ; ahn8_fs.c:1797      JMP __frame_fault
.org 0x3891
    LDI16 RP0,0x0000 ; ahn8_fs.c:1800      LDI16 RP0,0x0000
.org 0x3895
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1801      ST16 [g_mode_554+0],RP0
.org 0x3899
    LDI16 RP0,0x0000 ; ahn8_fs.c:1802      LDI16 RP0,0x0000
.org 0x389D
    LDI R1,0x00 ; ahn8_fs.c:1803      LDI R1,0
.org 0x38A0
    ST [0x8BFC],R0 ; ahn8_fs.c:1804      ST [g_cache_valid_563+0],R0
.org 0x38A4
    LDI16 RP0,0x0000 ; ahn8_fs.c:1806      LDI16 RP0,0
.org 0x38A8
    LDI16 RP1,0x0008 ; ahn8_fs.c:1808      LDI16 RP1,8
.org 0x38AC
    ADD16 RP3,RP1 ; ahn8_fs.c:1809      ADD16 RP3,RP1
.org 0x38AE
    RET ; ahn8_fs.c:1810      RET
.org 0x38AF
    LDI16 RP1,0x000A ; ahn8_fs.c:1814      LDI16 RP1,10
.org 0x38B3
    SUB16 RP3,RP1 ; ahn8_fs.c:1815      SUB16 RP3,RP1
.org 0x38B5
    LDI16 RP1,0xA000 ; ahn8_fs.c:1816      LDI16 RP1,0xA000
.org 0x38B9
    CMP16 RP3,RP1 ; ahn8_fs.c:1817      CMP16 RP3,RP1
.org 0x38BB
    BHS +3 ; ahn8_fs.c:1818      BHS +3
.org 0x38BD
    JMP 0x43EA ; ahn8_fs.c:1819      JMP __frame_fault
.org 0x38C0
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1820      LDS16 RP0,[SP+2]
.org 0x38C3
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1821      STXI16 [RP3+0],RP0
.org 0x38C6
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1823      LDI16 RP0,g_sector_0
.org 0x38CA
    LDXI16 RP1,[RP3+0] ; ahn8_fs.c:1824      LDXI16 RP1,[RP3+0]
.org 0x38CD
    ADD16 RP0,RP1 ; ahn8_fs.c:1825      ADD16 RP0,RP1
.org 0x38CF
    LDX R0,[RP0] ; ahn8_fs.c:1826      LDX R0,[RP0]
.org 0x38D1
    LDI R1,0x00 ; ahn8_fs.c:1827      LDI R1,0
.org 0x38D4
    PUSH16 RP0 ; ahn8_fs.c:1828      PUSH16 RP0
.org 0x38D6
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1829      LDI16 RP0,g_sector_0
.org 0x38DA
    PUSH16 RP0 ; ahn8_fs.c:1830      PUSH16 RP0
.org 0x38DC
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1831      LDXI16 RP0,[RP3+0]
.org 0x38DF
    INC16 RP0 ; ahn8_fs.c:1832      INC16 RP0
.org 0x38E1
    MOV16 RP1,RP0 ; ahn8_fs.c:1833      MOV16 RP1,RP0
.org 0x38E3
    POP16 RP0 ; ahn8_fs.c:1834      POP16 RP0
.org 0x38E5
    ADD16 RP0,RP1 ; ahn8_fs.c:1835      ADD16 RP0,RP1
.org 0x38E7
    LDX R0,[RP0] ; ahn8_fs.c:1836      LDX R0,[RP0]
.org 0x38E9
    LDI R1,0x00 ; ahn8_fs.c:1837      LDI R1,0
.org 0x38EC
    MOV R1,R0 ; ahn8_fs.c:1838      MOV R1,R0
.org 0x38EE
    LDI R0,0x00 ; ahn8_fs.c:1839      LDI R0,0
.org 0x38F1
    MOV16 RP1,RP0 ; ahn8_fs.c:1840      MOV16 RP1,RP0
.org 0x38F3
    POP16 RP0 ; ahn8_fs.c:1841      POP16 RP0
.org 0x38F5
    OR R0,R2 ; ahn8_fs.c:1842      OR R0,R2
.org 0x38F7
    OR R1,R3 ; ahn8_fs.c:1843      OR R1,R3
.org 0x38F9
    JR +4 ; ahn8_fs.c:1844      JR L_223
.org 0x38FB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1846      LDI16 RP0,0
.org 0x38FF
    LDI16 RP1,0x000A ; ahn8_fs.c:1848      LDI16 RP1,10
.org 0x3903
    ADD16 RP3,RP1 ; ahn8_fs.c:1849      ADD16 RP3,RP1
.org 0x3905
    RET ; ahn8_fs.c:1850      RET
.org 0x3906
    LDI16 RP1,0x000A ; ahn8_fs.c:1854      LDI16 RP1,10
.org 0x390A
    SUB16 RP3,RP1 ; ahn8_fs.c:1855      SUB16 RP3,RP1
.org 0x390C
    LDI16 RP1,0xA000 ; ahn8_fs.c:1856      LDI16 RP1,0xA000
.org 0x3910
    CMP16 RP3,RP1 ; ahn8_fs.c:1857      CMP16 RP3,RP1
.org 0x3912
    BHS +3 ; ahn8_fs.c:1858      BHS +3
.org 0x3914
    JMP 0x43EA ; ahn8_fs.c:1859      JMP __frame_fault
.org 0x3917
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1860      LDS16 RP0,[SP+4]
.org 0x391A
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1861      STXI16 [RP3+0],RP0
.org 0x391D
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1862      LDS16 RP0,[SP+2]
.org 0x3920
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1863      STXI16 [RP3+2],RP0
.org 0x3923
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1865      LDXI16 RP0,[RP3+0]
.org 0x3926
    PUSH16 RP0 ; ahn8_fs.c:1866      PUSH16 RP0
.org 0x3928
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1867      LDXI16 RP0,[RP3+2]
.org 0x392B
    PUSH16 RP0 ; ahn8_fs.c:1868      PUSH16 RP0
.org 0x392D
    CALL 0x38AF ; ahn8_fs.c:1869      CALL fn_word_at_56
.org 0x3930
    ADJSP +2 ; ahn8_fs.c:1870      ADJSP +2
.org 0x3932
    POP16 RP1 ; ahn8_fs.c:1871      POP16 RP1
.org 0x3934
    STX16 [RP1],RP0 ; ahn8_fs.c:1872      STX16 [RP1],RP0
.org 0x3936
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1873      LDXI16 RP0,[RP3+0]
.org 0x3939
    LDI16 RP1,0x0002 ; ahn8_fs.c:1874      LDI16 RP1,2
.org 0x393D
    ADD16 RP0,RP1 ; ahn8_fs.c:1875      ADD16 RP0,RP1
.org 0x393F
    PUSH16 RP0 ; ahn8_fs.c:1876      PUSH16 RP0
.org 0x3941
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1877      LDXI16 RP0,[RP3+2]
.org 0x3944
    INC16 RP0 ; ahn8_fs.c:1878      INC16 RP0
.org 0x3946
    INC16 RP0 ; ahn8_fs.c:1879      INC16 RP0
.org 0x3948
    PUSH16 RP0 ; ahn8_fs.c:1880      PUSH16 RP0
.org 0x394A
    CALL 0x38AF ; ahn8_fs.c:1881      CALL fn_word_at_56
.org 0x394D
    ADJSP +2 ; ahn8_fs.c:1882      ADJSP +2
.org 0x394F
    POP16 RP1 ; ahn8_fs.c:1883      POP16 RP1
.org 0x3951
    STX16 [RP1],RP0 ; ahn8_fs.c:1884      STX16 [RP1],RP0
.org 0x3953
    LDI16 RP0,0x0000 ; ahn8_fs.c:1886      LDI16 RP0,0
.org 0x3957
    LDI16 RP1,0x000A ; ahn8_fs.c:1888      LDI16 RP1,10
.org 0x395B
    ADD16 RP3,RP1 ; ahn8_fs.c:1889      ADD16 RP3,RP1
.org 0x395D
    RET ; ahn8_fs.c:1890      RET
.org 0x395E
    LDI16 RP1,0x0008 ; ahn8_fs.c:1894      LDI16 RP1,8
.org 0x3962
    SUB16 RP3,RP1 ; ahn8_fs.c:1895      SUB16 RP3,RP1
.org 0x3964
    LDI16 RP1,0xA000 ; ahn8_fs.c:1896      LDI16 RP1,0xA000
.org 0x3968
    CMP16 RP3,RP1 ; ahn8_fs.c:1897      CMP16 RP3,RP1
.org 0x396A
    BHS +3 ; ahn8_fs.c:1898      BHS +3
.org 0x396C
    JMP 0x43EA ; ahn8_fs.c:1899      JMP __frame_fault
.org 0x396F
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1900      LDS16 RP0,[SP+6]
.org 0x3972
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1901      STXI16 [RP3+0],RP0
.org 0x3975
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1902      LDS16 RP0,[SP+4]
.org 0x3978
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1903      STXI16 [RP3+2],RP0
.org 0x397B
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1904      LDS16 RP0,[SP+2]
.org 0x397E
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1905      STXI16 [RP3+4],RP0
.org 0x3981
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1907      LDXI16 RP0,[RP3+0]
.org 0x3984
    PUSH16 RP0 ; ahn8_fs.c:1908      PUSH16 RP0
.org 0x3986
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1909      LDXI16 RP0,[RP3+2]
.org 0x3989
    POP16 RP1 ; ahn8_fs.c:1910      POP16 RP1
.org 0x398B
    STX16 [RP1],RP0 ; ahn8_fs.c:1911      STX16 [RP1],RP0
.org 0x398D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1912      LDXI16 RP0,[RP3+0]
.org 0x3990
    LDI16 RP1,0x0002 ; ahn8_fs.c:1913      LDI16 RP1,2
.org 0x3994
    ADD16 RP0,RP1 ; ahn8_fs.c:1914      ADD16 RP0,RP1
.org 0x3996
    PUSH16 RP0 ; ahn8_fs.c:1915      PUSH16 RP0
.org 0x3998
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1916      LDXI16 RP0,[RP3+4]
.org 0x399B
    POP16 RP1 ; ahn8_fs.c:1917      POP16 RP1
.org 0x399D
    STX16 [RP1],RP0 ; ahn8_fs.c:1918      STX16 [RP1],RP0
.org 0x399F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1920      LDI16 RP0,0
.org 0x39A3
    LDI16 RP1,0x0008 ; ahn8_fs.c:1922      LDI16 RP1,8
.org 0x39A7
    ADD16 RP3,RP1 ; ahn8_fs.c:1923      ADD16 RP3,RP1
.org 0x39A9
    RET ; ahn8_fs.c:1924      RET
.org 0x39AA
    LDI16 RP1,0x0008 ; ahn8_fs.c:1928      LDI16 RP1,8
.org 0x39AE
    SUB16 RP3,RP1 ; ahn8_fs.c:1929      SUB16 RP3,RP1
.org 0x39B0
    LDI16 RP1,0xA000 ; ahn8_fs.c:1930      LDI16 RP1,0xA000
.org 0x39B4
    CMP16 RP3,RP1 ; ahn8_fs.c:1931      CMP16 RP3,RP1
.org 0x39B6
    BHS +3 ; ahn8_fs.c:1932      BHS +3
.org 0x39B8
    JMP 0x43EA ; ahn8_fs.c:1933      JMP __frame_fault
.org 0x39BB
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1934      LDS16 RP0,[SP+4]
.org 0x39BE
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1935      STXI16 [RP3+0],RP0
.org 0x39C1
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1936      LDS16 RP0,[SP+2]
.org 0x39C4
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1937      STXI16 [RP3+2],RP0
.org 0x39C7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1939      LDXI16 RP0,[RP3+0]
.org 0x39CA
    PUSH16 RP0 ; ahn8_fs.c:1940      PUSH16 RP0
.org 0x39CC
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1941      LDXI16 RP0,[RP3+2]
.org 0x39CF
    LDX16 RP0,[RP0] ; ahn8_fs.c:1942      LDX16 RP0,[RP0]
.org 0x39D1
    POP16 RP1 ; ahn8_fs.c:1943      POP16 RP1
.org 0x39D3
    STX16 [RP1],RP0 ; ahn8_fs.c:1944      STX16 [RP1],RP0
.org 0x39D5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1945      LDXI16 RP0,[RP3+0]
.org 0x39D8
    LDI16 RP1,0x0002 ; ahn8_fs.c:1946      LDI16 RP1,2
.org 0x39DC
    ADD16 RP0,RP1 ; ahn8_fs.c:1947      ADD16 RP0,RP1
.org 0x39DE
    PUSH16 RP0 ; ahn8_fs.c:1948      PUSH16 RP0
.org 0x39E0
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1949      LDXI16 RP0,[RP3+2]
.org 0x39E3
    LDI16 RP1,0x0002 ; ahn8_fs.c:1950      LDI16 RP1,2
.org 0x39E7
    ADD16 RP0,RP1 ; ahn8_fs.c:1951      ADD16 RP0,RP1
.org 0x39E9
    LDX16 RP0,[RP0] ; ahn8_fs.c:1952      LDX16 RP0,[RP0]
.org 0x39EB
    POP16 RP1 ; ahn8_fs.c:1953      POP16 RP1
.org 0x39ED
    STX16 [RP1],RP0 ; ahn8_fs.c:1954      STX16 [RP1],RP0
.org 0x39EF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1956      LDI16 RP0,0
.org 0x39F3
    LDI16 RP1,0x0008 ; ahn8_fs.c:1958      LDI16 RP1,8
.org 0x39F7
    ADD16 RP3,RP1 ; ahn8_fs.c:1959      ADD16 RP3,RP1
.org 0x39F9
    RET ; ahn8_fs.c:1960      RET
.org 0x39FA
    LDI16 RP1,0x0008 ; ahn8_fs.c:1964      LDI16 RP1,8
.org 0x39FE
    SUB16 RP3,RP1 ; ahn8_fs.c:1965      SUB16 RP3,RP1
.org 0x3A00
    LDI16 RP1,0xA000 ; ahn8_fs.c:1966      LDI16 RP1,0xA000
.org 0x3A04
    CMP16 RP3,RP1 ; ahn8_fs.c:1967      CMP16 RP3,RP1
.org 0x3A06
    BHS +3 ; ahn8_fs.c:1968      BHS +3
.org 0x3A08
    JMP 0x43EA ; ahn8_fs.c:1969      JMP __frame_fault
.org 0x3A0B
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1970      LDS16 RP0,[SP+4]
.org 0x3A0E
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1971      STXI16 [RP3+0],RP0
.org 0x3A11
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1972      LDS16 RP0,[SP+2]
.org 0x3A14
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1973      STXI16 [RP3+2],RP0
.org 0x3A17
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1975      LDXI16 RP0,[RP3+0]
.org 0x3A1A
    LDX16 RP0,[RP0] ; ahn8_fs.c:1976      LDX16 RP0,[RP0]
.org 0x3A1C
    PUSH16 RP0 ; ahn8_fs.c:1977      PUSH16 RP0
.org 0x3A1E
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1978      LDXI16 RP0,[RP3+2]
.org 0x3A21
    LDX16 RP0,[RP0] ; ahn8_fs.c:1979      LDX16 RP0,[RP0]
.org 0x3A23
    MOV16 RP1,RP0 ; ahn8_fs.c:1980      MOV16 RP1,RP0
.org 0x3A25
    POP16 RP0 ; ahn8_fs.c:1981      POP16 RP0
.org 0x3A27
    CMP16 RP0,RP1 ; ahn8_fs.c:1982      CMP16 RP0,RP1
.org 0x3A29
    BNE +52 ; ahn8_fs.c:1983      BNE L_238
.org 0x3A2B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1985      LDXI16 RP0,[RP3+0]
.org 0x3A2E
    LDI16 RP1,0x0002 ; ahn8_fs.c:1986      LDI16 RP1,2
.org 0x3A32
    ADD16 RP0,RP1 ; ahn8_fs.c:1987      ADD16 RP0,RP1
.org 0x3A34
    LDX16 RP0,[RP0] ; ahn8_fs.c:1988      LDX16 RP0,[RP0]
.org 0x3A36
    PUSH16 RP0 ; ahn8_fs.c:1989      PUSH16 RP0
.org 0x3A38
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1990      LDXI16 RP0,[RP3+2]
.org 0x3A3B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1991      LDI16 RP1,2
.org 0x3A3F
    ADD16 RP0,RP1 ; ahn8_fs.c:1992      ADD16 RP0,RP1
.org 0x3A41
    LDX16 RP0,[RP0] ; ahn8_fs.c:1993      LDX16 RP0,[RP0]
.org 0x3A43
    MOV16 RP1,RP0 ; ahn8_fs.c:1994      MOV16 RP1,RP0
.org 0x3A45
    POP16 RP0 ; ahn8_fs.c:1995      POP16 RP0
.org 0x3A47
    CMP16 RP0,RP1 ; ahn8_fs.c:1996      CMP16 RP0,RP1
.org 0x3A49
    LDI16 RP0,0x0001 ; ahn8_fs.c:1997      LDI16 RP0,1
.org 0x3A4D
    BEQ +4 ; ahn8_fs.c:1998      BEQ +4
.org 0x3A4F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1999      LDI16 RP0,0
.org 0x3A53
    OR R0,R1 ; ahn8_fs.c:2000      OR R0,R1
.org 0x3A55
    LDI16 RP0,0x0000 ; ahn8_fs.c:2001      LDI16 RP0,0
.org 0x3A59
    BEQ +2 ; ahn8_fs.c:2002      BEQ +2
.org 0x3A5B
    INC16 RP0 ; ahn8_fs.c:2003      INC16 RP0
.org 0x3A5D
    JR +4 ; ahn8_fs.c:2004      JR L_239
.org 0x3A5F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2006      LDI16 RP0,0
.org 0x3A63
    JR +4 ; ahn8_fs.c:2008      JR L_235
.org 0x3A65
    LDI16 RP0,0x0000 ; ahn8_fs.c:2010      LDI16 RP0,0
.org 0x3A69
    LDI16 RP1,0x0008 ; ahn8_fs.c:2012      LDI16 RP1,8
.org 0x3A6D
    ADD16 RP3,RP1 ; ahn8_fs.c:2013      ADD16 RP3,RP1
.org 0x3A6F
    RET ; ahn8_fs.c:2014      RET
.org 0x3A70
    LDI16 RP1,0x0008 ; ahn8_fs.c:2018      LDI16 RP1,8
.org 0x3A74
    SUB16 RP3,RP1 ; ahn8_fs.c:2019      SUB16 RP3,RP1
.org 0x3A76
    LDI16 RP1,0xA000 ; ahn8_fs.c:2020      LDI16 RP1,0xA000
.org 0x3A7A
    CMP16 RP3,RP1 ; ahn8_fs.c:2021      CMP16 RP3,RP1
.org 0x3A7C
    BHS +3 ; ahn8_fs.c:2022      BHS +3
.org 0x3A7E
    JMP 0x43EA ; ahn8_fs.c:2023      JMP __frame_fault
.org 0x3A81
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2024      LDS16 RP0,[SP+4]
.org 0x3A84
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2025      STXI16 [RP3+0],RP0
.org 0x3A87
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2026      LDS16 RP0,[SP+2]
.org 0x3A8A
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2027      STXI16 [RP3+2],RP0
.org 0x3A8D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2030      LDXI16 RP0,[RP3+0]
.org 0x3A90
    LDI16 RP1,0x0002 ; ahn8_fs.c:2031      LDI16 RP1,2
.org 0x3A94
    ADD16 RP0,RP1 ; ahn8_fs.c:2032      ADD16 RP0,RP1
.org 0x3A96
    LDX16 RP0,[RP0] ; ahn8_fs.c:2033      LDX16 RP0,[RP0]
.org 0x3A98
    PUSH16 RP0 ; ahn8_fs.c:2034      PUSH16 RP0
.org 0x3A9A
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2035      LDXI16 RP0,[RP3+2]
.org 0x3A9D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2036      LDI16 RP1,2
.org 0x3AA1
    ADD16 RP0,RP1 ; ahn8_fs.c:2037      ADD16 RP0,RP1
.org 0x3AA3
    LDX16 RP0,[RP0] ; ahn8_fs.c:2038      LDX16 RP0,[RP0]
.org 0x3AA5
    MOV16 RP1,RP0 ; ahn8_fs.c:2039      MOV16 RP1,RP0
.org 0x3AA7
    POP16 RP0 ; ahn8_fs.c:2040      POP16 RP0
.org 0x3AA9
    CMP16 RP0,RP1 ; ahn8_fs.c:2041      CMP16 RP0,RP1
.org 0x3AAB
    BEQ +42 ; ahn8_fs.c:2042      BEQ L_243
.org 0x3AAD
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2044      LDXI16 RP0,[RP3+0]
.org 0x3AB0
    LDI16 RP1,0x0002 ; ahn8_fs.c:2045      LDI16 RP1,2
.org 0x3AB4
    ADD16 RP0,RP1 ; ahn8_fs.c:2046      ADD16 RP0,RP1
.org 0x3AB6
    LDX16 RP0,[RP0] ; ahn8_fs.c:2047      LDX16 RP0,[RP0]
.org 0x3AB8
    PUSH16 RP0 ; ahn8_fs.c:2048      PUSH16 RP0
.org 0x3ABA
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2049      LDXI16 RP0,[RP3+2]
.org 0x3ABD
    LDI16 RP1,0x0002 ; ahn8_fs.c:2050      LDI16 RP1,2
.org 0x3AC1
    ADD16 RP0,RP1 ; ahn8_fs.c:2051      ADD16 RP0,RP1
.org 0x3AC3
    LDX16 RP0,[RP0] ; ahn8_fs.c:2052      LDX16 RP0,[RP0]
.org 0x3AC5
    MOV16 RP1,RP0 ; ahn8_fs.c:2053      MOV16 RP1,RP0
.org 0x3AC7
    POP16 RP0 ; ahn8_fs.c:2054      POP16 RP0
.org 0x3AC9
    CMP16 RP0,RP1 ; ahn8_fs.c:2055      CMP16 RP0,RP1
.org 0x3ACB
    LDI16 RP0,0x0001 ; ahn8_fs.c:2056      LDI16 RP0,1
.org 0x3ACF
    BLO +4 ; ahn8_fs.c:2057      BLO +4
.org 0x3AD1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2058      LDI16 RP0,0
.org 0x3AD5
    JR +34 ; ahn8_fs.c:2059      JR L_240
.org 0x3AD7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2062      LDXI16 RP0,[RP3+0]
.org 0x3ADA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2063      LDX16 RP0,[RP0]
.org 0x3ADC
    PUSH16 RP0 ; ahn8_fs.c:2064      PUSH16 RP0
.org 0x3ADE
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2065      LDXI16 RP0,[RP3+2]
.org 0x3AE1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2066      LDX16 RP0,[RP0]
.org 0x3AE3
    MOV16 RP1,RP0 ; ahn8_fs.c:2067      MOV16 RP1,RP0
.org 0x3AE5
    POP16 RP0 ; ahn8_fs.c:2068      POP16 RP0
.org 0x3AE7
    CMP16 RP0,RP1 ; ahn8_fs.c:2069      CMP16 RP0,RP1
.org 0x3AE9
    LDI16 RP0,0x0001 ; ahn8_fs.c:2070      LDI16 RP0,1
.org 0x3AED
    BLO +4 ; ahn8_fs.c:2071      BLO +4
.org 0x3AEF
    LDI16 RP0,0x0000 ; ahn8_fs.c:2072      LDI16 RP0,0
.org 0x3AF3
    JR +4 ; ahn8_fs.c:2073      JR L_240
.org 0x3AF5
    LDI16 RP0,0x0000 ; ahn8_fs.c:2075      LDI16 RP0,0
.org 0x3AF9
    LDI16 RP1,0x0008 ; ahn8_fs.c:2077      LDI16 RP1,8
.org 0x3AFD
    ADD16 RP3,RP1 ; ahn8_fs.c:2078      ADD16 RP3,RP1
.org 0x3AFF
    RET ; ahn8_fs.c:2079      RET
.org 0x3B00
    LDI16 RP1,0x000E ; ahn8_fs.c:2083      LDI16 RP1,14
.org 0x3B04
    SUB16 RP3,RP1 ; ahn8_fs.c:2084      SUB16 RP3,RP1
.org 0x3B06
    LDI16 RP1,0xA000 ; ahn8_fs.c:2085      LDI16 RP1,0xA000
.org 0x3B0A
    CMP16 RP3,RP1 ; ahn8_fs.c:2086      CMP16 RP3,RP1
.org 0x3B0C
    BHS +3 ; ahn8_fs.c:2087      BHS +3
.org 0x3B0E
    JMP 0x43EA ; ahn8_fs.c:2088      JMP __frame_fault
.org 0x3B11
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2089      LDS16 RP0,[SP+6]
.org 0x3B14
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2090      STXI16 [RP3+0],RP0
.org 0x3B17
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2091      LDS16 RP0,[SP+4]
.org 0x3B1A
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2092      STXI16 [RP3+2],RP0
.org 0x3B1D
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2093      LDS16 RP0,[SP+2]
.org 0x3B20
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2094      STXI16 [RP3+4],RP0
.org 0x3B23
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2101      LDXI16 RP0,[RP3+2]
.org 0x3B26
    LDX16 RP0,[RP0] ; ahn8_fs.c:2102      LDX16 RP0,[RP0]
.org 0x3B28
    PUSH16 RP0 ; ahn8_fs.c:2103      PUSH16 RP0
.org 0x3B2A
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2104      LDXI16 RP0,[RP3+4]
.org 0x3B2D
    LDX16 RP0,[RP0] ; ahn8_fs.c:2105      LDX16 RP0,[RP0]
.org 0x3B2F
    MOV16 RP1,RP0 ; ahn8_fs.c:2106      MOV16 RP1,RP0
.org 0x3B31
    POP16 RP0 ; ahn8_fs.c:2107      POP16 RP0
.org 0x3B33
    ADD16 RP0,RP1 ; ahn8_fs.c:2108      ADD16 RP0,RP1
.org 0x3B35
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2109      STXI16 [RP3+6],RP0
.org 0x3B38
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2110      LDXI16 RP0,[RP3+6]
.org 0x3B3B
    PUSH16 RP0 ; ahn8_fs.c:2111      PUSH16 RP0
.org 0x3B3D
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2112      LDXI16 RP0,[RP3+2]
.org 0x3B40
    LDX16 RP0,[RP0] ; ahn8_fs.c:2113      LDX16 RP0,[RP0]
.org 0x3B42
    MOV16 RP1,RP0 ; ahn8_fs.c:2114      MOV16 RP1,RP0
.org 0x3B44
    POP16 RP0 ; ahn8_fs.c:2115      POP16 RP0
.org 0x3B46
    CMP16 RP0,RP1 ; ahn8_fs.c:2116      CMP16 RP0,RP1
.org 0x3B48
    LDI16 RP0,0x0001 ; ahn8_fs.c:2117      LDI16 RP0,1
.org 0x3B4C
    BLO +4 ; ahn8_fs.c:2118      BLO +4
.org 0x3B4E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2119      LDI16 RP0,0
.org 0x3B52
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2120      STXI16 [RP3+10],RP0
.org 0x3B55
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2121      LDXI16 RP0,[RP3+2]
.org 0x3B58
    LDI16 RP1,0x0002 ; ahn8_fs.c:2122      LDI16 RP1,2
.org 0x3B5C
    ADD16 RP0,RP1 ; ahn8_fs.c:2123      ADD16 RP0,RP1
.org 0x3B5E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2124      LDX16 RP0,[RP0]
.org 0x3B60
    PUSH16 RP0 ; ahn8_fs.c:2125      PUSH16 RP0
.org 0x3B62
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2126      LDXI16 RP0,[RP3+4]
.org 0x3B65
    LDI16 RP1,0x0002 ; ahn8_fs.c:2127      LDI16 RP1,2
.org 0x3B69
    ADD16 RP0,RP1 ; ahn8_fs.c:2128      ADD16 RP0,RP1
.org 0x3B6B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2129      LDX16 RP0,[RP0]
.org 0x3B6D
    MOV16 RP1,RP0 ; ahn8_fs.c:2130      MOV16 RP1,RP0
.org 0x3B6F
    POP16 RP0 ; ahn8_fs.c:2131      POP16 RP0
.org 0x3B71
    ADD16 RP0,RP1 ; ahn8_fs.c:2132      ADD16 RP0,RP1
.org 0x3B73
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2133      STXI16 [RP3+8],RP0
.org 0x3B76
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2134      LDXI16 RP0,[RP3+8]
.org 0x3B79
    PUSH16 RP0 ; ahn8_fs.c:2135      PUSH16 RP0
.org 0x3B7B
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2136      LDXI16 RP0,[RP3+2]
.org 0x3B7E
    LDI16 RP1,0x0002 ; ahn8_fs.c:2137      LDI16 RP1,2
.org 0x3B82
    ADD16 RP0,RP1 ; ahn8_fs.c:2138      ADD16 RP0,RP1
.org 0x3B84
    LDX16 RP0,[RP0] ; ahn8_fs.c:2139      LDX16 RP0,[RP0]
.org 0x3B86
    MOV16 RP1,RP0 ; ahn8_fs.c:2140      MOV16 RP1,RP0
.org 0x3B88
    POP16 RP0 ; ahn8_fs.c:2141      POP16 RP0
.org 0x3B8A
    CMP16 RP0,RP1 ; ahn8_fs.c:2142      CMP16 RP0,RP1
.org 0x3B8C
    LDI16 RP0,0x0001 ; ahn8_fs.c:2143      LDI16 RP0,1
.org 0x3B90
    BLO +4 ; ahn8_fs.c:2144      BLO +4
.org 0x3B92
    LDI16 RP0,0x0000 ; ahn8_fs.c:2145      LDI16 RP0,0
.org 0x3B96
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2146      STXI16 [RP3+12],RP0
.org 0x3B99
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2148      LDXI16 RP0,[RP3+10]
.org 0x3B9C
    OR R0,R1 ; ahn8_fs.c:2149      OR R0,R1
.org 0x3B9E
    BEQ +31 ; ahn8_fs.c:2150      BEQ L_254
.org 0x3BA0
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2152      LDXI16 RP0,[RP3+8]
.org 0x3BA3
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2153      LDI16 RP1,0xFFFF
.org 0x3BA7
    CMP16 RP0,RP1 ; ahn8_fs.c:2154      CMP16 RP0,RP1
.org 0x3BA9
    LDI16 RP0,0x0001 ; ahn8_fs.c:2155      LDI16 RP0,1
.org 0x3BAD
    BEQ +4 ; ahn8_fs.c:2156      BEQ +4
.org 0x3BAF
    LDI16 RP0,0x0000 ; ahn8_fs.c:2157      LDI16 RP0,0
.org 0x3BB3
    OR R0,R1 ; ahn8_fs.c:2158      OR R0,R1
.org 0x3BB5
    LDI16 RP0,0x0000 ; ahn8_fs.c:2159      LDI16 RP0,0
.org 0x3BB9
    BEQ +2 ; ahn8_fs.c:2160      BEQ +2
.org 0x3BBB
    INC16 RP0 ; ahn8_fs.c:2161      INC16 RP0
.org 0x3BBD
    JR +4 ; ahn8_fs.c:2162      JR L_255
.org 0x3BBF
    LDI16 RP0,0x0000 ; ahn8_fs.c:2164      LDI16 RP0,0
.org 0x3BC3
    OR R0,R1 ; ahn8_fs.c:2166      OR R0,R1
.org 0x3BC5
    BEQ +7 ; ahn8_fs.c:2167      BEQ L_252
.org 0x3BC7
    LDI16 RP0,0x0001 ; ahn8_fs.c:2169      LDI16 RP0,0x0001
.org 0x3BCB
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2170      STXI16 [RP3+12],RP0
.org 0x3BCE
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2173      LDXI16 RP0,[RP3+0]
.org 0x3BD1
    PUSH16 RP0 ; ahn8_fs.c:2174      PUSH16 RP0
.org 0x3BD3
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2175      LDXI16 RP0,[RP3+6]
.org 0x3BD6
    POP16 RP1 ; ahn8_fs.c:2176      POP16 RP1
.org 0x3BD8
    STX16 [RP1],RP0 ; ahn8_fs.c:2177      STX16 [RP1],RP0
.org 0x3BDA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2178      LDXI16 RP0,[RP3+0]
.org 0x3BDD
    LDI16 RP1,0x0002 ; ahn8_fs.c:2179      LDI16 RP1,2
.org 0x3BE1
    ADD16 RP0,RP1 ; ahn8_fs.c:2180      ADD16 RP0,RP1
.org 0x3BE3
    PUSH16 RP0 ; ahn8_fs.c:2181      PUSH16 RP0
.org 0x3BE5
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2182      LDXI16 RP0,[RP3+8]
.org 0x3BE8
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:2183      LDXI16 RP1,[RP3+10]
.org 0x3BEB
    ADD16 RP0,RP1 ; ahn8_fs.c:2184      ADD16 RP0,RP1
.org 0x3BED
    POP16 RP1 ; ahn8_fs.c:2185      POP16 RP1
.org 0x3BEF
    STX16 [RP1],RP0 ; ahn8_fs.c:2186      STX16 [RP1],RP0
.org 0x3BF1
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2187      LDXI16 RP0,[RP3+12]
.org 0x3BF4
    JR +4 ; ahn8_fs.c:2188      JR L_245
.org 0x3BF6
    LDI16 RP0,0x0000 ; ahn8_fs.c:2190      LDI16 RP0,0
.org 0x3BFA
    LDI16 RP1,0x000E ; ahn8_fs.c:2192      LDI16 RP1,14
.org 0x3BFE
    ADD16 RP3,RP1 ; ahn8_fs.c:2193      ADD16 RP3,RP1
.org 0x3C00
    RET ; ahn8_fs.c:2194      RET
.org 0x3C01
    LDI16 RP1,0x0008 ; ahn8_fs.c:2198      LDI16 RP1,8
.org 0x3C05
    SUB16 RP3,RP1 ; ahn8_fs.c:2199      SUB16 RP3,RP1
.org 0x3C07
    LDI16 RP1,0xA000 ; ahn8_fs.c:2200      LDI16 RP1,0xA000
.org 0x3C0B
    CMP16 RP3,RP1 ; ahn8_fs.c:2201      CMP16 RP3,RP1
.org 0x3C0D
    BHS +3 ; ahn8_fs.c:2202      BHS +3
.org 0x3C0F
    JMP 0x43EA ; ahn8_fs.c:2203      JMP __frame_fault
.org 0x3C12
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2204      LDS16 RP0,[SP+4]
.org 0x3C15
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2205      STXI16 [RP3+0],RP0
.org 0x3C18
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2206      LDS16 RP0,[SP+2]
.org 0x3C1B
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2207      STXI16 [RP3+2],RP0
.org 0x3C1E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2210      LDXI16 RP0,[RP3+0]
.org 0x3C21
    LDX16 RP0,[RP0] ; ahn8_fs.c:2211      LDX16 RP0,[RP0]
.org 0x3C23
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:2212      LDXI16 RP1,[RP3+2]
.org 0x3C26
    ADD16 RP0,RP1 ; ahn8_fs.c:2213      ADD16 RP0,RP1
.org 0x3C28
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2214      STXI16 [RP3+4],RP0
.org 0x3C2B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2217      LDXI16 RP0,[RP3+4]
.org 0x3C2E
    PUSH16 RP0 ; ahn8_fs.c:2218      PUSH16 RP0
.org 0x3C30
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2219      LDXI16 RP0,[RP3+0]
.org 0x3C33
    LDX16 RP0,[RP0] ; ahn8_fs.c:2220      LDX16 RP0,[RP0]
.org 0x3C35
    MOV16 RP1,RP0 ; ahn8_fs.c:2221      MOV16 RP1,RP0
.org 0x3C37
    POP16 RP0 ; ahn8_fs.c:2222      POP16 RP0
.org 0x3C39
    CMP16 RP0,RP1 ; ahn8_fs.c:2223      CMP16 RP0,RP1
.org 0x3C3B
    BHS +53 ; ahn8_fs.c:2224      BHS L_260
.org 0x3C3D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2226      LDXI16 RP0,[RP3+0]
.org 0x3C40
    LDI16 RP1,0x0002 ; ahn8_fs.c:2227      LDI16 RP1,2
.org 0x3C44
    ADD16 RP0,RP1 ; ahn8_fs.c:2228      ADD16 RP0,RP1
.org 0x3C46
    LDX16 RP0,[RP0] ; ahn8_fs.c:2229      LDX16 RP0,[RP0]
.org 0x3C48
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2230      LDI16 RP1,0xFFFF
.org 0x3C4C
    CMP16 RP0,RP1 ; ahn8_fs.c:2231      CMP16 RP0,RP1
.org 0x3C4E
    BNE +6 ; ahn8_fs.c:2232      BNE L_263
.org 0x3C50
    LDI16 RP0,0x0001 ; ahn8_fs.c:2234      LDI16 RP0,0x0001
.org 0x3C54
    JR +50 ; ahn8_fs.c:2235      JR L_256
.org 0x3C56
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2237      LDXI16 RP0,[RP3+0]
.org 0x3C59
    LDI16 RP1,0x0002 ; ahn8_fs.c:2238      LDI16 RP1,2
.org 0x3C5D
    ADD16 RP0,RP1 ; ahn8_fs.c:2239      ADD16 RP0,RP1
.org 0x3C5F
    PUSH16 RP0 ; ahn8_fs.c:2240      PUSH16 RP0
.org 0x3C61
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2241      LDXI16 RP0,[RP3+0]
.org 0x3C64
    LDI16 RP1,0x0002 ; ahn8_fs.c:2242      LDI16 RP1,2
.org 0x3C68
    ADD16 RP0,RP1 ; ahn8_fs.c:2243      ADD16 RP0,RP1
.org 0x3C6A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2244      LDX16 RP0,[RP0]
.org 0x3C6C
    INC16 RP0 ; ahn8_fs.c:2245      INC16 RP0
.org 0x3C6E
    POP16 RP1 ; ahn8_fs.c:2246      POP16 RP1
.org 0x3C70
    STX16 [RP1],RP0 ; ahn8_fs.c:2247      STX16 [RP1],RP0
.org 0x3C72
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2251      LDXI16 RP0,[RP3+0]
.org 0x3C75
    PUSH16 RP0 ; ahn8_fs.c:2252      PUSH16 RP0
.org 0x3C77
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2253      LDXI16 RP0,[RP3+4]
.org 0x3C7A
    POP16 RP1 ; ahn8_fs.c:2254      POP16 RP1
.org 0x3C7C
    STX16 [RP1],RP0 ; ahn8_fs.c:2255      STX16 [RP1],RP0
.org 0x3C7E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2256      LDI16 RP0,0x0000
.org 0x3C82
    JR +4 ; ahn8_fs.c:2257      JR L_256
.org 0x3C84
    LDI16 RP0,0x0000 ; ahn8_fs.c:2259      LDI16 RP0,0
.org 0x3C88
    LDI16 RP1,0x0008 ; ahn8_fs.c:2261      LDI16 RP1,8
.org 0x3C8C
    ADD16 RP3,RP1 ; ahn8_fs.c:2262      ADD16 RP3,RP1
.org 0x3C8E
    RET ; ahn8_fs.c:2263      RET
.org 0x3C8F
    LDI16 RP1,0x000C ; ahn8_fs.c:2267      LDI16 RP1,12
.org 0x3C93
    SUB16 RP3,RP1 ; ahn8_fs.c:2268      SUB16 RP3,RP1
.org 0x3C95
    LDI16 RP1,0xA000 ; ahn8_fs.c:2269      LDI16 RP1,0xA000
.org 0x3C99
    CMP16 RP3,RP1 ; ahn8_fs.c:2270      CMP16 RP3,RP1
.org 0x3C9B
    BHS +3 ; ahn8_fs.c:2271      BHS +3
.org 0x3C9D
    JMP 0x43EA ; ahn8_fs.c:2272      JMP __frame_fault
.org 0x3CA0
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2273      LDS16 RP0,[SP+6]
.org 0x3CA3
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2274      STXI16 [RP3+0],RP0
.org 0x3CA6
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2275      LDS16 RP0,[SP+4]
.org 0x3CA9
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2276      STXI16 [RP3+2],RP0
.org 0x3CAC
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2277      LDS16 RP0,[SP+2]
.org 0x3CAF
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2278      STXI16 [RP3+4],RP0
.org 0x3CB2
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2281      LDXI16 RP0,[RP3+2]
.org 0x3CB5
    LDX16 RP0,[RP0] ; ahn8_fs.c:2282      LDX16 RP0,[RP0]
.org 0x3CB7
    PUSH16 RP0 ; ahn8_fs.c:2283      PUSH16 RP0
.org 0x3CB9
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2284      LDXI16 RP0,[RP3+4]
.org 0x3CBC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2285      LDX16 RP0,[RP0]
.org 0x3CBE
    MOV16 RP1,RP0 ; ahn8_fs.c:2286      MOV16 RP1,RP0
.org 0x3CC0
    POP16 RP0 ; ahn8_fs.c:2287      POP16 RP0
.org 0x3CC2
    SUB16 RP0,RP1 ; ahn8_fs.c:2288      SUB16 RP0,RP1
.org 0x3CC4
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2289      STXI16 [RP3+6],RP0
.org 0x3CC7
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2291      LDXI16 RP0,[RP3+2]
.org 0x3CCA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2292      LDX16 RP0,[RP0]
.org 0x3CCC
    PUSH16 RP0 ; ahn8_fs.c:2293      PUSH16 RP0
.org 0x3CCE
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2294      LDXI16 RP0,[RP3+4]
.org 0x3CD1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2295      LDX16 RP0,[RP0]
.org 0x3CD3
    MOV16 RP1,RP0 ; ahn8_fs.c:2296      MOV16 RP1,RP0
.org 0x3CD5
    POP16 RP0 ; ahn8_fs.c:2297      POP16 RP0
.org 0x3CD7
    CMP16 RP0,RP1 ; ahn8_fs.c:2298      CMP16 RP0,RP1
.org 0x3CD9
    LDI16 RP0,0x0001 ; ahn8_fs.c:2299      LDI16 RP0,1
.org 0x3CDD
    BLO +4 ; ahn8_fs.c:2300      BLO +4
.org 0x3CDF
    LDI16 RP0,0x0000 ; ahn8_fs.c:2301      LDI16 RP0,0
.org 0x3CE3
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2302      STXI16 [RP3+8],RP0
.org 0x3CE6
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2304      LDXI16 RP0,[RP3+2]
.org 0x3CE9
    LDI16 RP1,0x0002 ; ahn8_fs.c:2305      LDI16 RP1,2
.org 0x3CED
    ADD16 RP0,RP1 ; ahn8_fs.c:2306      ADD16 RP0,RP1
.org 0x3CEF
    LDX16 RP0,[RP0] ; ahn8_fs.c:2307      LDX16 RP0,[RP0]
.org 0x3CF1
    PUSH16 RP0 ; ahn8_fs.c:2308      PUSH16 RP0
.org 0x3CF3
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2309      LDXI16 RP0,[RP3+4]
.org 0x3CF6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2310      LDI16 RP1,2
.org 0x3CFA
    ADD16 RP0,RP1 ; ahn8_fs.c:2311      ADD16 RP0,RP1
.org 0x3CFC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2312      LDX16 RP0,[RP0]
.org 0x3CFE
    MOV16 RP1,RP0 ; ahn8_fs.c:2313      MOV16 RP1,RP0
.org 0x3D00
    POP16 RP0 ; ahn8_fs.c:2314      POP16 RP0
.org 0x3D02
    SUB16 RP0,RP1 ; ahn8_fs.c:2315      SUB16 RP0,RP1
.org 0x3D04
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:2316      LDXI16 RP1,[RP3+8]
.org 0x3D07
    SUB16 RP0,RP1 ; ahn8_fs.c:2317      SUB16 RP0,RP1
.org 0x3D09
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2318      STXI16 [RP3+10],RP0
.org 0x3D0C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2321      LDXI16 RP0,[RP3+0]
.org 0x3D0F
    PUSH16 RP0 ; ahn8_fs.c:2322      PUSH16 RP0
.org 0x3D11
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2323      LDXI16 RP0,[RP3+6]
.org 0x3D14
    POP16 RP1 ; ahn8_fs.c:2324      POP16 RP1
.org 0x3D16
    STX16 [RP1],RP0 ; ahn8_fs.c:2325      STX16 [RP1],RP0
.org 0x3D18
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2326      LDXI16 RP0,[RP3+0]
.org 0x3D1B
    LDI16 RP1,0x0002 ; ahn8_fs.c:2327      LDI16 RP1,2
.org 0x3D1F
    ADD16 RP0,RP1 ; ahn8_fs.c:2328      ADD16 RP0,RP1
.org 0x3D21
    PUSH16 RP0 ; ahn8_fs.c:2329      PUSH16 RP0
.org 0x3D23
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2330      LDXI16 RP0,[RP3+10]
.org 0x3D26
    POP16 RP1 ; ahn8_fs.c:2331      POP16 RP1
.org 0x3D28
    STX16 [RP1],RP0 ; ahn8_fs.c:2332      STX16 [RP1],RP0
.org 0x3D2A
    LDI16 RP0,0x0000 ; ahn8_fs.c:2334      LDI16 RP0,0
.org 0x3D2E
    LDI16 RP1,0x000C ; ahn8_fs.c:2336      LDI16 RP1,12
.org 0x3D32
    ADD16 RP3,RP1 ; ahn8_fs.c:2337      ADD16 RP3,RP1
.org 0x3D34
    RET ; ahn8_fs.c:2338      RET
.org 0x3D35
    LDI16 RP1,0x000A ; ahn8_fs.c:2342      LDI16 RP1,10
.org 0x3D39
    SUB16 RP3,RP1 ; ahn8_fs.c:2343      SUB16 RP3,RP1
.org 0x3D3B
    LDI16 RP1,0xA000 ; ahn8_fs.c:2344      LDI16 RP1,0xA000
.org 0x3D3F
    CMP16 RP3,RP1 ; ahn8_fs.c:2345      CMP16 RP3,RP1
.org 0x3D41
    BHS +3 ; ahn8_fs.c:2346      BHS +3
.org 0x3D43
    JMP 0x43EA ; ahn8_fs.c:2347      JMP __frame_fault
.org 0x3D46
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2348      LDS16 RP0,[SP+2]
.org 0x3D49
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2349      STXI16 [RP3+0],RP0
.org 0x3D4C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2351      LDXI16 RP0,[RP3+0]
.org 0x3D4F
    PUSH16 RP0 ; ahn8_fs.c:2352      PUSH16 RP0
.org 0x3D51
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2353      LDXI16 RP0,[RP3+0]
.org 0x3D54
    LDX16 RP0,[RP0] ; ahn8_fs.c:2354      LDX16 RP0,[RP0]
.org 0x3D56
    SHR R1 ; ahn8_fs.c:2355      SHR R1
.org 0x3D58
    RCR R0 ; ahn8_fs.c:2356      RCR R0
.org 0x3D5A
    PUSH16 RP0 ; ahn8_fs.c:2357      PUSH16 RP0
.org 0x3D5C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2358      LDXI16 RP0,[RP3+0]
.org 0x3D5F
    LDI16 RP1,0x0002 ; ahn8_fs.c:2359      LDI16 RP1,2
.org 0x3D63
    ADD16 RP0,RP1 ; ahn8_fs.c:2360      ADD16 RP0,RP1
.org 0x3D65
    LDX16 RP0,[RP0] ; ahn8_fs.c:2361      LDX16 RP0,[RP0]
.org 0x3D67
    MOV R1,R0 ; ahn8_fs.c:2362      MOV R1,R0
.org 0x3D69
    LDI R0,0x00 ; ahn8_fs.c:2363      LDI R0,0
.org 0x3D6C
    LDI R2,0x07 ; ahn8_fs.c:2364      LDI R2,7
.org 0x3D6F
    SHL R0 ; ahn8_fs.c:2366      SHL R0
.org 0x3D71
    RCL R1 ; ahn8_fs.c:2367      RCL R1
.org 0x3D73
    DEC R2 ; ahn8_fs.c:2368      DEC R2
.org 0x3D75
    BNE -8 ; ahn8_fs.c:2369      BNE L_274
.org 0x3D77
    MOV16 RP1,RP0 ; ahn8_fs.c:2370      MOV16 RP1,RP0
.org 0x3D79
    POP16 RP0 ; ahn8_fs.c:2371      POP16 RP0
.org 0x3D7B
    OR R0,R2 ; ahn8_fs.c:2372      OR R0,R2
.org 0x3D7D
    OR R1,R3 ; ahn8_fs.c:2373      OR R1,R3
.org 0x3D7F
    POP16 RP1 ; ahn8_fs.c:2374      POP16 RP1
.org 0x3D81
    STX16 [RP1],RP0 ; ahn8_fs.c:2375      STX16 [RP1],RP0
.org 0x3D83
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2376      LDXI16 RP0,[RP3+0]
.org 0x3D86
    LDI16 RP1,0x0002 ; ahn8_fs.c:2377      LDI16 RP1,2
.org 0x3D8A
    ADD16 RP0,RP1 ; ahn8_fs.c:2378      ADD16 RP0,RP1
.org 0x3D8C
    PUSH16 RP0 ; ahn8_fs.c:2379      PUSH16 RP0
.org 0x3D8E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2380      LDXI16 RP0,[RP3+0]
.org 0x3D91
    LDI16 RP1,0x0002 ; ahn8_fs.c:2381      LDI16 RP1,2
.org 0x3D95
    ADD16 RP0,RP1 ; ahn8_fs.c:2382      ADD16 RP0,RP1
.org 0x3D97
    LDX16 RP0,[RP0] ; ahn8_fs.c:2383      LDX16 RP0,[RP0]
.org 0x3D99
    SHR R1 ; ahn8_fs.c:2384      SHR R1
.org 0x3D9B
    RCR R0 ; ahn8_fs.c:2385      RCR R0
.org 0x3D9D
    POP16 RP1 ; ahn8_fs.c:2386      POP16 RP1
.org 0x3D9F
    STX16 [RP1],RP0 ; ahn8_fs.c:2387      STX16 [RP1],RP0
.org 0x3DA1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2389      LDI16 RP0,0
.org 0x3DA5
    LDI16 RP1,0x000A ; ahn8_fs.c:2391      LDI16 RP1,10
.org 0x3DA9
    ADD16 RP3,RP1 ; ahn8_fs.c:2392      ADD16 RP3,RP1
.org 0x3DAB
    RET ; ahn8_fs.c:2393      RET
.org 0x3DAC
    LDI16 RP1,0x000A ; ahn8_fs.c:2397      LDI16 RP1,10
.org 0x3DB0
    SUB16 RP3,RP1 ; ahn8_fs.c:2398      SUB16 RP3,RP1
.org 0x3DB2
    LDI16 RP1,0xA000 ; ahn8_fs.c:2399      LDI16 RP1,0xA000
.org 0x3DB6
    CMP16 RP3,RP1 ; ahn8_fs.c:2400      CMP16 RP3,RP1
.org 0x3DB8
    BHS +3 ; ahn8_fs.c:2401      BHS +3
.org 0x3DBA
    JMP 0x43EA ; ahn8_fs.c:2402      JMP __frame_fault
.org 0x3DBD
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2403      LDS16 RP0,[SP+2]
.org 0x3DC0
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2404      STXI16 [RP3+0],RP0
.org 0x3DC3
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2407      LDXI16 RP0,[RP3+0]
.org 0x3DC6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2408      LDI16 RP1,2
.org 0x3DCA
    ADD16 RP0,RP1 ; ahn8_fs.c:2409      ADD16 RP0,RP1
.org 0x3DCC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2410      LDX16 RP0,[RP0]
.org 0x3DCE
    LDI R0,0x00 ; ahn8_fs.c:2411      LDI R0,0
.org 0x3DD1
    ANDI R1,0x80 ; ahn8_fs.c:2412      ANDI R1,128
.org 0x3DD4
    OR R0,R1 ; ahn8_fs.c:2413      OR R0,R1
.org 0x3DD6
    BEQ +6 ; ahn8_fs.c:2414      BEQ L_278
.org 0x3DD8
    LDI16 RP0,0x0001 ; ahn8_fs.c:2416      LDI16 RP0,0x0001
.org 0x3DDC
    JR +89 ; ahn8_fs.c:2417      JR L_275
.org 0x3DDE
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2420      LDXI16 RP0,[RP3+0]
.org 0x3DE1
    LDI16 RP1,0x0002 ; ahn8_fs.c:2421      LDI16 RP1,2
.org 0x3DE5
    ADD16 RP0,RP1 ; ahn8_fs.c:2422      ADD16 RP0,RP1
.org 0x3DE7
    PUSH16 RP0 ; ahn8_fs.c:2423      PUSH16 RP0
.org 0x3DE9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2424      LDXI16 RP0,[RP3+0]
.org 0x3DEC
    LDI16 RP1,0x0002 ; ahn8_fs.c:2425      LDI16 RP1,2
.org 0x3DF0
    ADD16 RP0,RP1 ; ahn8_fs.c:2426      ADD16 RP0,RP1
.org 0x3DF2
    LDX16 RP0,[RP0] ; ahn8_fs.c:2427      LDX16 RP0,[RP0]
.org 0x3DF4
    SHL R0 ; ahn8_fs.c:2428      SHL R0
.org 0x3DF6
    RCL R1 ; ahn8_fs.c:2429      RCL R1
.org 0x3DF8
    PUSH16 RP0 ; ahn8_fs.c:2430      PUSH16 RP0
.org 0x3DFA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2431      LDXI16 RP0,[RP3+0]
.org 0x3DFD
    LDX16 RP0,[RP0] ; ahn8_fs.c:2432      LDX16 RP0,[RP0]
.org 0x3DFF
    MOV R0,R1 ; ahn8_fs.c:2433      MOV R0,R1
.org 0x3E01
    LDI R1,0x00 ; ahn8_fs.c:2434      LDI R1,0
.org 0x3E04
    LDI R2,0x07 ; ahn8_fs.c:2435      LDI R2,7
.org 0x3E07
    SHR R1 ; ahn8_fs.c:2437      SHR R1
.org 0x3E09
    RCR R0 ; ahn8_fs.c:2438      RCR R0
.org 0x3E0B
    DEC R2 ; ahn8_fs.c:2439      DEC R2
.org 0x3E0D
    BNE -8 ; ahn8_fs.c:2440      BNE L_280
.org 0x3E0F
    MOV16 RP1,RP0 ; ahn8_fs.c:2441      MOV16 RP1,RP0
.org 0x3E11
    POP16 RP0 ; ahn8_fs.c:2442      POP16 RP0
.org 0x3E13
    OR R0,R2 ; ahn8_fs.c:2443      OR R0,R2
.org 0x3E15
    OR R1,R3 ; ahn8_fs.c:2444      OR R1,R3
.org 0x3E17
    POP16 RP1 ; ahn8_fs.c:2445      POP16 RP1
.org 0x3E19
    STX16 [RP1],RP0 ; ahn8_fs.c:2446      STX16 [RP1],RP0
.org 0x3E1B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2447      LDXI16 RP0,[RP3+0]
.org 0x3E1E
    PUSH16 RP0 ; ahn8_fs.c:2448      PUSH16 RP0
.org 0x3E20
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2449      LDXI16 RP0,[RP3+0]
.org 0x3E23
    LDX16 RP0,[RP0] ; ahn8_fs.c:2450      LDX16 RP0,[RP0]
.org 0x3E25
    SHL R0 ; ahn8_fs.c:2451      SHL R0
.org 0x3E27
    RCL R1 ; ahn8_fs.c:2452      RCL R1
.org 0x3E29
    POP16 RP1 ; ahn8_fs.c:2453      POP16 RP1
.org 0x3E2B
    STX16 [RP1],RP0 ; ahn8_fs.c:2454      STX16 [RP1],RP0
.org 0x3E2D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2455      LDI16 RP0,0x0000
.org 0x3E31
    JR +4 ; ahn8_fs.c:2456      JR L_275
.org 0x3E33
    LDI16 RP0,0x0000 ; ahn8_fs.c:2458      LDI16 RP0,0
.org 0x3E37
    LDI16 RP1,0x000A ; ahn8_fs.c:2460      LDI16 RP1,10
.org 0x3E3B
    ADD16 RP3,RP1 ; ahn8_fs.c:2461      ADD16 RP3,RP1
.org 0x3E3D
    RET ; ahn8_fs.c:2462      RET
.org 0x3E3E
    LDI16 RP1,0x000C ; ahn8_fs.c:2466      LDI16 RP1,12
.org 0x3E42
    SUB16 RP3,RP1 ; ahn8_fs.c:2467      SUB16 RP3,RP1
.org 0x3E44
    LDI16 RP1,0xA000 ; ahn8_fs.c:2468      LDI16 RP1,0xA000
.org 0x3E48
    CMP16 RP3,RP1 ; ahn8_fs.c:2469      CMP16 RP3,RP1
.org 0x3E4A
    BHS +3 ; ahn8_fs.c:2470      BHS +3
.org 0x3E4C
    JMP 0x43EA ; ahn8_fs.c:2471      JMP __frame_fault
.org 0x3E4F
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2472      LDS16 RP0,[SP+2]
.org 0x3E52
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2473      STXI16 [RP3+0],RP0
.org 0x3E55
    LD R0,[0x8BFC] ; ahn8_fs.c:2477      LD R0,[g_cache_valid_563]
.org 0x3E59
    LDI R1,0x00 ; ahn8_fs.c:2478      LDI R1,0
.org 0x3E5C
    OR R0,R1 ; ahn8_fs.c:2479      OR R0,R1
.org 0x3E5E
    BEQ +28 ; ahn8_fs.c:2480      BEQ L_287
.org 0x3E60
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2482      LDXI16 RP0,[RP3+0]
.org 0x3E63
    PUSH16 RP0 ; ahn8_fs.c:2483      PUSH16 RP0
.org 0x3E65
    LDI16 RP0,0x8BE5 ; ahn8_fs.c:2484      LDI16 RP0,g_cache_lba_540
.org 0x3E69
    PUSH16 RP0 ; ahn8_fs.c:2485      PUSH16 RP0
.org 0x3E6B
    CALL 0x39FA ; ahn8_fs.c:2486      CALL fn_eq32_60
.org 0x3E6E
    ADJSP +4 ; ahn8_fs.c:2487      ADJSP +4
.org 0x3E70
    OR R0,R1 ; ahn8_fs.c:2488      OR R0,R1
.org 0x3E72
    LDI16 RP0,0x0000 ; ahn8_fs.c:2489      LDI16 RP0,0
.org 0x3E76
    BEQ +2 ; ahn8_fs.c:2490      BEQ +2
.org 0x3E78
    INC16 RP0 ; ahn8_fs.c:2491      INC16 RP0
.org 0x3E7A
    JR +4 ; ahn8_fs.c:2492      JR L_288
.org 0x3E7C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2494      LDI16 RP0,0
.org 0x3E80
    OR R0,R1 ; ahn8_fs.c:2496      OR R0,R1
.org 0x3E82
    BEQ +6 ; ahn8_fs.c:2497      BEQ L_285
.org 0x3E84
    LDI16 RP0,0x0000 ; ahn8_fs.c:2499      LDI16 RP0,0x0000
.org 0x3E88
    JR +94 ; ahn8_fs.c:2500      JR L_281
.org 0x3E8A
    LDI16 RP0,0x0000 ; ahn8_fs.c:2503      LDI16 RP0,0x0000
.org 0x3E8E
    LDI R1,0x00 ; ahn8_fs.c:2504      LDI R1,0
.org 0x3E91
    ST [0x8BFC],R0 ; ahn8_fs.c:2505      ST [g_cache_valid_563+0],R0
.org 0x3E95
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2507      LDXI16 RP0,[RP3+0]
.org 0x3E98
    LDX16 RP0,[RP0] ; ahn8_fs.c:2508      LDX16 RP0,[RP0]
.org 0x3E9A
    PUSH16 RP0 ; ahn8_fs.c:2509      PUSH16 RP0
.org 0x3E9C
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2510      LDXI16 RP0,[RP3+0]
.org 0x3E9F
    LDI16 RP1,0x0002 ; ahn8_fs.c:2511      LDI16 RP1,2
.org 0x3EA3
    ADD16 RP0,RP1 ; ahn8_fs.c:2512      ADD16 RP0,RP1
.org 0x3EA5
    LDX16 RP0,[RP0] ; ahn8_fs.c:2513      LDX16 RP0,[RP0]
.org 0x3EA7
    PUSH16 RP0 ; ahn8_fs.c:2514      PUSH16 RP0
.org 0x3EA9
    LDI16 RP0,0x89C9 ; ahn8_fs.c:2515      LDI16 RP0,g_sector_0
.org 0x3EAD
    PUSH16 RP0 ; ahn8_fs.c:2516      PUSH16 RP0
.org 0x3EAF
    CALL 0x0FA6 ; ahn8_fs.c:2517      CALL c_61686E385F73645F72656164
.org 0x3EB2
    ADJSP +6 ; ahn8_fs.c:2518      ADJSP +6
.org 0x3EB4
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2519      STXI16 [RP3+2],RP0
.org 0x3EB7
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2521      LDXI16 RP0,[RP3+2]
.org 0x3EBA
    OR R0,R1 ; ahn8_fs.c:2522      OR R0,R1
.org 0x3EBC
    BEQ +5 ; ahn8_fs.c:2523      BEQ L_289
.org 0x3EBE
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2525      LDXI16 RP0,[RP3+2]
.org 0x3EC1
    JR +37 ; ahn8_fs.c:2526      JR L_281
.org 0x3EC3
    LDI16 RP0,0x8BE5 ; ahn8_fs.c:2529      LDI16 RP0,g_cache_lba_540
.org 0x3EC7
    PUSH16 RP0 ; ahn8_fs.c:2530      PUSH16 RP0
.org 0x3EC9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2531      LDXI16 RP0,[RP3+0]
.org 0x3ECC
    PUSH16 RP0 ; ahn8_fs.c:2532      PUSH16 RP0
.org 0x3ECE
    CALL 0x39AA ; ahn8_fs.c:2533      CALL fn_copy32_59
.org 0x3ED1
    ADJSP +4 ; ahn8_fs.c:2534      ADJSP +4
.org 0x3ED3
    LDI16 RP0,0x0001 ; ahn8_fs.c:2535      LDI16 RP0,0x0001
.org 0x3ED7
    LDI R1,0x00 ; ahn8_fs.c:2536      LDI R1,0
.org 0x3EDA
    ST [0x8BFC],R0 ; ahn8_fs.c:2537      ST [g_cache_valid_563+0],R0
.org 0x3EDE
    LDI16 RP0,0x0000 ; ahn8_fs.c:2538      LDI16 RP0,0x0000
.org 0x3EE2
    JR +4 ; ahn8_fs.c:2539      JR L_281
.org 0x3EE4
    LDI16 RP0,0x0000 ; ahn8_fs.c:2541      LDI16 RP0,0
.org 0x3EE8
    LDI16 RP1,0x000C ; ahn8_fs.c:2543      LDI16 RP1,12
.org 0x3EEC
    ADD16 RP3,RP1 ; ahn8_fs.c:2544      ADD16 RP3,RP1
.org 0x3EEE
    RET ; ahn8_fs.c:2545      RET
.org 0x3EEF
    LDI16 RP1,0x000A ; ahn8_fs.c:2549      LDI16 RP1,10
.org 0x3EF3
    SUB16 RP3,RP1 ; ahn8_fs.c:2550      SUB16 RP3,RP1
.org 0x3EF5
    LDI16 RP1,0xA000 ; ahn8_fs.c:2551      LDI16 RP1,0xA000
.org 0x3EF9
    CMP16 RP3,RP1 ; ahn8_fs.c:2552      CMP16 RP3,RP1
.org 0x3EFB
    BHS +3 ; ahn8_fs.c:2553      BHS +3
.org 0x3EFD
    JMP 0x43EA ; ahn8_fs.c:2554      JMP __frame_fault
.org 0x3F00
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2555      LDS16 RP0,[SP+2]
.org 0x3F03
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2556      STXI16 [RP3+0],RP0
.org 0x3F06
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2559      LDXI16 RP0,[RP3+0]
.org 0x3F09
    LDI16 RP1,0x0002 ; ahn8_fs.c:2560      LDI16 RP1,2
.org 0x3F0D
    ADD16 RP0,RP1 ; ahn8_fs.c:2561      ADD16 RP0,RP1
.org 0x3F0F
    LDX16 RP0,[RP0] ; ahn8_fs.c:2562      LDX16 RP0,[RP0]
.org 0x3F11
    OR R0,R1 ; ahn8_fs.c:2563      OR R0,R1
.org 0x3F13
    BNE +33 ; ahn8_fs.c:2564      BNE L_296
.org 0x3F15
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2566      LDXI16 RP0,[RP3+0]
.org 0x3F18
    LDX16 RP0,[RP0] ; ahn8_fs.c:2567      LDX16 RP0,[RP0]
.org 0x3F1A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2568      LDI16 RP1,0x0002
.org 0x3F1E
    CMP16 RP0,RP1 ; ahn8_fs.c:2569      CMP16 RP0,RP1
.org 0x3F20
    LDI16 RP0,0x0001 ; ahn8_fs.c:2570      LDI16 RP0,1
.org 0x3F24
    BLO +4 ; ahn8_fs.c:2571      BLO +4
.org 0x3F26
    LDI16 RP0,0x0000 ; ahn8_fs.c:2572      LDI16 RP0,0
.org 0x3F2A
    OR R0,R1 ; ahn8_fs.c:2573      OR R0,R1
.org 0x3F2C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2574      LDI16 RP0,0
.org 0x3F30
    BEQ +2 ; ahn8_fs.c:2575      BEQ +2
.org 0x3F32
    INC16 RP0 ; ahn8_fs.c:2576      INC16 RP0
.org 0x3F34
    JR +4 ; ahn8_fs.c:2577      JR L_297
.org 0x3F36
    LDI16 RP0,0x0000 ; ahn8_fs.c:2579      LDI16 RP0,0
.org 0x3F3A
    OR R0,R1 ; ahn8_fs.c:2581      OR R0,R1
.org 0x3F3C
    BEQ +6 ; ahn8_fs.c:2582      BEQ L_294
.org 0x3F3E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2584      LDI16 RP0,0x0000
.org 0x3F42
    JR +57 ; ahn8_fs.c:2585      JR L_291
.org 0x3F44
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2588      LDXI16 RP0,[RP3+0]
.org 0x3F47
    LDI16 RP1,0x0002 ; ahn8_fs.c:2589      LDI16 RP1,2
.org 0x3F4B
    ADD16 RP0,RP1 ; ahn8_fs.c:2590      ADD16 RP0,RP1
.org 0x3F4D
    LDX16 RP0,[RP0] ; ahn8_fs.c:2591      LDX16 RP0,[RP0]
.org 0x3F4F
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:2592      LDI16 RP1,0x0FF0
.org 0x3F53
    CMP16 RP0,RP1 ; ahn8_fs.c:2593      CMP16 RP0,RP1
.org 0x3F55
    BLO +6 ; ahn8_fs.c:2594      BLO L_298
.org 0x3F57
    LDI16 RP0,0x0000 ; ahn8_fs.c:2596      LDI16 RP0,0x0000
.org 0x3F5B
    JR +32 ; ahn8_fs.c:2597      JR L_291
.org 0x3F5D
    LDI16 RP0,0x8BDD ; ahn8_fs.c:2600      LDI16 RP0,g_last_cluster_532
.org 0x3F61
    PUSH16 RP0 ; ahn8_fs.c:2601      PUSH16 RP0
.org 0x3F63
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2602      LDXI16 RP0,[RP3+0]
.org 0x3F66
    PUSH16 RP0 ; ahn8_fs.c:2603      PUSH16 RP0
.org 0x3F68
    CALL 0x3A70 ; ahn8_fs.c:2604      CALL fn_lt32_61
.org 0x3F6B
    ADJSP +4 ; ahn8_fs.c:2605      ADJSP +4
.org 0x3F6D
    OR R0,R1 ; ahn8_fs.c:2606      OR R0,R1
.org 0x3F6F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2607      LDI16 RP0,0
.org 0x3F73
    BNE +2 ; ahn8_fs.c:2608      BNE +2
.org 0x3F75
    INC16 RP0 ; ahn8_fs.c:2609      INC16 RP0
.org 0x3F77
    JR +4 ; ahn8_fs.c:2610      JR L_291
.org 0x3F79
    LDI16 RP0,0x0000 ; ahn8_fs.c:2612      LDI16 RP0,0
.org 0x3F7D
    LDI16 RP1,0x000A ; ahn8_fs.c:2614      LDI16 RP1,10
.org 0x3F81
    ADD16 RP3,RP1 ; ahn8_fs.c:2615      ADD16 RP3,RP1
.org 0x3F83
    RET ; ahn8_fs.c:2616      RET
.org 0x3F84
    LDI16 RP1,0x000C ; ahn8_fs.c:2620      LDI16 RP1,12
.org 0x3F88
    SUB16 RP3,RP1 ; ahn8_fs.c:2621      SUB16 RP3,RP1
.org 0x3F8A
    LDI16 RP1,0xA000 ; ahn8_fs.c:2622      LDI16 RP1,0xA000
.org 0x3F8E
    CMP16 RP3,RP1 ; ahn8_fs.c:2623      CMP16 RP3,RP1
.org 0x3F90
    BHS +3 ; ahn8_fs.c:2624      BHS +3
.org 0x3F92
    JMP 0x43EA ; ahn8_fs.c:2625      JMP __frame_fault
.org 0x3F95
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2626      LDS16 RP0,[SP+2]
.org 0x3F98
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2627      STXI16 [RP3+0],RP0
.org 0x3F9B
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2633      LDI16 RP0,g_current_544
.org 0x3F9F
    PUSH16 RP0 ; ahn8_fs.c:2634      PUSH16 RP0
.org 0x3FA1
    CALL 0x3EEF ; ahn8_fs.c:2635      CALL fn_legal_cluster_68
.org 0x3FA4
    ADJSP +2 ; ahn8_fs.c:2636      ADJSP +2
.org 0x3FA6
    OR R0,R1 ; ahn8_fs.c:2637      OR R0,R1
.org 0x3FA8
    LDI16 RP0,0x0000 ; ahn8_fs.c:2638      LDI16 RP0,0
.org 0x3FAC
    BNE +2 ; ahn8_fs.c:2639      BNE +2
.org 0x3FAE
    INC16 RP0 ; ahn8_fs.c:2640      INC16 RP0
.org 0x3FB0
    OR R0,R1 ; ahn8_fs.c:2641      OR R0,R1
.org 0x3FB2
    BEQ +7 ; ahn8_fs.c:2642      BEQ L_306
.org 0x3FB4
    LDI16 RP0,0x0102 ; ahn8_fs.c:2644      LDI16 RP0,0x0102
.org 0x3FB8
    JMP 0x40A3 ; ahn8_fs.c:2645      JMP L_300
.org 0x3FBB
    LDI16 RP0,0x0006 ; ahn8_fs.c:2648      LDI16 RP0,6
.org 0x3FBF
    ADD16 RP0,RP3 ; ahn8_fs.c:2649      ADD16 RP0,RP3
.org 0x3FC1
    PUSH16 RP0 ; ahn8_fs.c:2650      PUSH16 RP0
.org 0x3FC3
    LDI16 RP0,0x0002 ; ahn8_fs.c:2651      LDI16 RP0,0x0002
.org 0x3FC7
    PUSH16 RP0 ; ahn8_fs.c:2652      PUSH16 RP0
.org 0x3FC9
    LDI16 RP0,0x0000 ; ahn8_fs.c:2653      LDI16 RP0,0x0000
.org 0x3FCD
    PUSH16 RP0 ; ahn8_fs.c:2654      PUSH16 RP0
.org 0x3FCF
    CALL 0x395E ; ahn8_fs.c:2655      CALL fn_set32_58
.org 0x3FD2
    ADJSP +6 ; ahn8_fs.c:2656      ADJSP +6
.org 0x3FD4
    LDI16 RP0,0x0002 ; ahn8_fs.c:2657      LDI16 RP0,2
.org 0x3FD8
    ADD16 RP0,RP3 ; ahn8_fs.c:2658      ADD16 RP0,RP3
.org 0x3FDA
    PUSH16 RP0 ; ahn8_fs.c:2659      PUSH16 RP0
.org 0x3FDC
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2660      LDI16 RP0,g_current_544
.org 0x3FE0
    PUSH16 RP0 ; ahn8_fs.c:2661      PUSH16 RP0
.org 0x3FE2
    LDI16 RP0,0x0006 ; ahn8_fs.c:2662      LDI16 RP0,6
.org 0x3FE6
    ADD16 RP0,RP3 ; ahn8_fs.c:2663      ADD16 RP0,RP3
.org 0x3FE8
    PUSH16 RP0 ; ahn8_fs.c:2664      PUSH16 RP0
.org 0x3FEA
    CALL 0x3C8F ; ahn8_fs.c:2665      CALL fn_sub32_64
.org 0x3FED
    ADJSP +6 ; ahn8_fs.c:2666      ADJSP +6
.org 0x3FEF
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:2668      LD16 RP0,[g_spc_552]
.org 0x3FF3
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2669      STXI16 [RP3+10],RP0
.org 0x3FF6
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2671      LDXI16 RP0,[RP3+10]
.org 0x3FF9
    LDI16 RP1,0x0001 ; ahn8_fs.c:2672      LDI16 RP1,0x0001
.org 0x3FFD
    CMP16 RP0,RP1 ; ahn8_fs.c:2673      CMP16 RP0,RP1
.org 0x3FFF
    BLS +36 ; ahn8_fs.c:2674      BLS L_311
.org 0x4001
    LDI16 RP0,0x0002 ; ahn8_fs.c:2676      LDI16 RP0,2
.org 0x4005
    ADD16 RP0,RP3 ; ahn8_fs.c:2677      ADD16 RP0,RP3
.org 0x4007
    PUSH16 RP0 ; ahn8_fs.c:2678      PUSH16 RP0
.org 0x4009
    CALL 0x3DAC ; ahn8_fs.c:2679      CALL fn_shl32_66
.org 0x400C
    ADJSP +2 ; ahn8_fs.c:2680      ADJSP +2
.org 0x400E
    OR R0,R1 ; ahn8_fs.c:2681      OR R0,R1
.org 0x4010
    BEQ +7 ; ahn8_fs.c:2682      BEQ L_312
.org 0x4012
    LDI16 RP0,0x0102 ; ahn8_fs.c:2684      LDI16 RP0,0x0102
.org 0x4016
    JMP 0x40A3 ; ahn8_fs.c:2685      JMP L_300
.org 0x4019
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2688      LDXI16 RP0,[RP3+10]
.org 0x401C
    SHR R1 ; ahn8_fs.c:2689      SHR R1
.org 0x401E
    RCR R0 ; ahn8_fs.c:2690      RCR R0
.org 0x4020
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2691      STXI16 [RP3+10],RP0
.org 0x4023
    JR -47 ; ahn8_fs.c:2692      JR L_309
.org 0x4025
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2696      LDXI16 RP0,[RP3+0]
.org 0x4028
    PUSH16 RP0 ; ahn8_fs.c:2697      PUSH16 RP0
.org 0x402A
    LDI16 RP0,0x8BD9 ; ahn8_fs.c:2698      LDI16 RP0,g_data_start_528
.org 0x402E
    PUSH16 RP0 ; ahn8_fs.c:2699      PUSH16 RP0
.org 0x4030
    LDI16 RP0,0x0002 ; ahn8_fs.c:2700      LDI16 RP0,2
.org 0x4034
    ADD16 RP0,RP3 ; ahn8_fs.c:2701      ADD16 RP0,RP3
.org 0x4036
    PUSH16 RP0 ; ahn8_fs.c:2702      PUSH16 RP0
.org 0x4038
    CALL 0x3B00 ; ahn8_fs.c:2703      CALL fn_add32_62
.org 0x403B
    ADJSP +6 ; ahn8_fs.c:2704      ADJSP +6
.org 0x403D
    OR R0,R1 ; ahn8_fs.c:2705      OR R0,R1
.org 0x403F
    BNE +28 ; ahn8_fs.c:2706      BNE L_318
.org 0x4041
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2708      LDXI16 RP0,[RP3+0]
.org 0x4044
    PUSH16 RP0 ; ahn8_fs.c:2709      PUSH16 RP0
.org 0x4046
    LD16 RP0,[0x8BF5] ; ahn8_fs.c:2710      LD16 RP0,[g_within_556]
.org 0x404A
    PUSH16 RP0 ; ahn8_fs.c:2711      PUSH16 RP0
.org 0x404C
    CALL 0x3C01 ; ahn8_fs.c:2712      CALL fn_add16_63
.org 0x404F
    ADJSP +4 ; ahn8_fs.c:2713      ADJSP +4
.org 0x4051
    OR R0,R1 ; ahn8_fs.c:2714      OR R0,R1
.org 0x4053
    LDI16 RP0,0x0000 ; ahn8_fs.c:2715      LDI16 RP0,0
.org 0x4057
    BEQ +2 ; ahn8_fs.c:2716      BEQ +2
.org 0x4059
    INC16 RP0 ; ahn8_fs.c:2717      INC16 RP0
.org 0x405B
    JR +4 ; ahn8_fs.c:2718      JR L_319
.org 0x405D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2720      LDI16 RP0,1
.org 0x4061
    OR R0,R1 ; ahn8_fs.c:2722      OR R0,R1
.org 0x4063
    BNE +38 ; ahn8_fs.c:2723      BNE L_316
.org 0x4065
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2725      LDXI16 RP0,[RP3+0]
.org 0x4068
    PUSH16 RP0 ; ahn8_fs.c:2726      PUSH16 RP0
.org 0x406A
    LDI16 RP0,0x8BCD ; ahn8_fs.c:2727      LDI16 RP0,g_volume_end_516
.org 0x406E
    PUSH16 RP0 ; ahn8_fs.c:2728      PUSH16 RP0
.org 0x4070
    CALL 0x3A70 ; ahn8_fs.c:2729      CALL fn_lt32_61
.org 0x4073
    ADJSP +4 ; ahn8_fs.c:2730      ADJSP +4
.org 0x4075
    OR R0,R1 ; ahn8_fs.c:2731      OR R0,R1
.org 0x4077
    LDI16 RP0,0x0000 ; ahn8_fs.c:2732      LDI16 RP0,0
.org 0x407B
    BNE +2 ; ahn8_fs.c:2733      BNE +2
.org 0x407D
    INC16 RP0 ; ahn8_fs.c:2734      INC16 RP0
.org 0x407F
    OR R0,R1 ; ahn8_fs.c:2735      OR R0,R1
.org 0x4081
    LDI16 RP0,0x0000 ; ahn8_fs.c:2736      LDI16 RP0,0
.org 0x4085
    BEQ +2 ; ahn8_fs.c:2737      BEQ +2
.org 0x4087
    INC16 RP0 ; ahn8_fs.c:2738      INC16 RP0
.org 0x4089
    JR +4 ; ahn8_fs.c:2739      JR L_317
.org 0x408B
    LDI16 RP0,0x0001 ; ahn8_fs.c:2741      LDI16 RP0,1
.org 0x408F
    OR R0,R1 ; ahn8_fs.c:2743      OR R0,R1
.org 0x4091
    BEQ +6 ; ahn8_fs.c:2744      BEQ L_314
.org 0x4093
    LDI16 RP0,0x0102 ; ahn8_fs.c:2746      LDI16 RP0,0x0102
.org 0x4097
    JR +10 ; ahn8_fs.c:2747      JR L_300
.org 0x4099
    LDI16 RP0,0x0000 ; ahn8_fs.c:2750      LDI16 RP0,0x0000
.org 0x409D
    JR +4 ; ahn8_fs.c:2751      JR L_300
.org 0x409F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2753      LDI16 RP0,0
.org 0x40A3
    LDI16 RP1,0x000C ; ahn8_fs.c:2755      LDI16 RP1,12
.org 0x40A7
    ADD16 RP3,RP1 ; ahn8_fs.c:2756      ADD16 RP3,RP1
.org 0x40A9
    RET ; ahn8_fs.c:2757      RET
.org 0x40AA
    LDI16 RP1,0x000C ; ahn8_fs.c:2761      LDI16 RP1,12
.org 0x40AE
    SUB16 RP3,RP1 ; ahn8_fs.c:2762      SUB16 RP3,RP1
.org 0x40B0
    LDI16 RP1,0xA000 ; ahn8_fs.c:2763      LDI16 RP1,0xA000
.org 0x40B4
    CMP16 RP3,RP1 ; ahn8_fs.c:2764      CMP16 RP3,RP1
.org 0x40B6
    BHS +3 ; ahn8_fs.c:2765      BHS +3
.org 0x40B8
    JMP 0x43EA ; ahn8_fs.c:2766      JMP __frame_fault
.org 0x40BB
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2773      LDI16 RP0,g_current_544
.org 0x40BF
    PUSH16 RP0 ; ahn8_fs.c:2774      PUSH16 RP0
.org 0x40C1
    CALL 0x3EEF ; ahn8_fs.c:2775      CALL fn_legal_cluster_68
.org 0x40C4
    ADJSP +2 ; ahn8_fs.c:2776      ADJSP +2
.org 0x40C6
    OR R0,R1 ; ahn8_fs.c:2777      OR R0,R1
.org 0x40C8
    LDI16 RP0,0x0000 ; ahn8_fs.c:2778      LDI16 RP0,0
.org 0x40CC
    BNE +2 ; ahn8_fs.c:2779      BNE +2
.org 0x40CE
    INC16 RP0 ; ahn8_fs.c:2780      INC16 RP0
.org 0x40D0
    OR R0,R1 ; ahn8_fs.c:2781      OR R0,R1
.org 0x40D2
    BEQ +7 ; ahn8_fs.c:2782      BEQ L_327
.org 0x40D4
    LDI16 RP0,0x0102 ; ahn8_fs.c:2784      LDI16 RP0,0x0102
.org 0x40D8
    JMP 0x42BE ; ahn8_fs.c:2785      JMP L_320
.org 0x40DB
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2788      LDI16 RP0,g_current_544
.org 0x40DF
    LDX16 RP0,[RP0] ; ahn8_fs.c:2789      LDX16 RP0,[RP0]
.org 0x40E1
    ANDI R0,0x7F ; ahn8_fs.c:2790      ANDI R0,127
.org 0x40E4
    LDI R1,0x00 ; ahn8_fs.c:2791      LDI R1,0
.org 0x40E7
    SHL R0 ; ahn8_fs.c:2792      SHL R0
.org 0x40E9
    RCL R1 ; ahn8_fs.c:2793      RCL R1
.org 0x40EB
    SHL R0 ; ahn8_fs.c:2794      SHL R0
.org 0x40ED
    RCL R1 ; ahn8_fs.c:2795      RCL R1
.org 0x40EF
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2796      STXI16 [RP3+8],RP0
.org 0x40F2
    MOV16 RP0,RP3 ; ahn8_fs.c:2798      MOV16 RP0,RP3
.org 0x40F4
    PUSH16 RP0 ; ahn8_fs.c:2799      PUSH16 RP0
.org 0x40F6
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2800      LDI16 RP0,g_current_544
.org 0x40FA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2801      LDX16 RP0,[RP0]
.org 0x40FC
    LDI R2,0x07 ; ahn8_fs.c:2802      LDI R2,7
.org 0x40FF
    SHR R1 ; ahn8_fs.c:2804      SHR R1
.org 0x4101
    RCR R0 ; ahn8_fs.c:2805      RCR R0
.org 0x4103
    DEC R2 ; ahn8_fs.c:2806      DEC R2
.org 0x4105
    BNE -8 ; ahn8_fs.c:2807      BNE L_329
.org 0x4107
    PUSH16 RP0 ; ahn8_fs.c:2808      PUSH16 RP0
.org 0x4109
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2809      LDI16 RP0,g_current_544
.org 0x410D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2810      LDI16 RP1,2
.org 0x4111
    ADD16 RP0,RP1 ; ahn8_fs.c:2811      ADD16 RP0,RP1
.org 0x4113
    LDX16 RP0,[RP0] ; ahn8_fs.c:2812      LDX16 RP0,[RP0]
.org 0x4115
    MOV R1,R0 ; ahn8_fs.c:2813      MOV R1,R0
.org 0x4117
    LDI R0,0x00 ; ahn8_fs.c:2814      LDI R0,0
.org 0x411A
    SHL R0 ; ahn8_fs.c:2815      SHL R0
.org 0x411C
    RCL R1 ; ahn8_fs.c:2816      RCL R1
.org 0x411E
    MOV16 RP1,RP0 ; ahn8_fs.c:2817      MOV16 RP1,RP0
.org 0x4120
    POP16 RP0 ; ahn8_fs.c:2818      POP16 RP0
.org 0x4122
    OR R0,R2 ; ahn8_fs.c:2819      OR R0,R2
.org 0x4124
    OR R1,R3 ; ahn8_fs.c:2820      OR R1,R3
.org 0x4126
    POP16 RP1 ; ahn8_fs.c:2821      POP16 RP1
.org 0x4128
    STX16 [RP1],RP0 ; ahn8_fs.c:2822      STX16 [RP1],RP0
.org 0x412A
    MOV16 RP0,RP3 ; ahn8_fs.c:2823      MOV16 RP0,RP3
.org 0x412C
    LDI16 RP1,0x0002 ; ahn8_fs.c:2824      LDI16 RP1,2
.org 0x4130
    ADD16 RP0,RP1 ; ahn8_fs.c:2825      ADD16 RP0,RP1
.org 0x4132
    PUSH16 RP0 ; ahn8_fs.c:2826      PUSH16 RP0
.org 0x4134
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2827      LDI16 RP0,g_current_544
.org 0x4138
    LDI16 RP1,0x0002 ; ahn8_fs.c:2828      LDI16 RP1,2
.org 0x413C
    ADD16 RP0,RP1 ; ahn8_fs.c:2829      ADD16 RP0,RP1
.org 0x413E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2830      LDX16 RP0,[RP0]
.org 0x4140
    LDI R2,0x07 ; ahn8_fs.c:2831      LDI R2,7
.org 0x4143
    SHR R1 ; ahn8_fs.c:2833      SHR R1
.org 0x4145
    RCR R0 ; ahn8_fs.c:2834      RCR R0
.org 0x4147
    DEC R2 ; ahn8_fs.c:2835      DEC R2
.org 0x4149
    BNE -8 ; ahn8_fs.c:2836      BNE L_330
.org 0x414B
    POP16 RP1 ; ahn8_fs.c:2837      POP16 RP1
.org 0x414D
    STX16 [RP1],RP0 ; ahn8_fs.c:2838      STX16 [RP1],RP0
.org 0x414F
    MOV16 RP0,RP3 ; ahn8_fs.c:2840      MOV16 RP0,RP3
.org 0x4151
    PUSH16 RP0 ; ahn8_fs.c:2841      PUSH16 RP0
.org 0x4153
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:2842      LDI16 RP0,g_fat_size_524
.org 0x4157
    PUSH16 RP0 ; ahn8_fs.c:2843      PUSH16 RP0
.org 0x4159
    CALL 0x3A70 ; ahn8_fs.c:2844      CALL fn_lt32_61
.org 0x415C
    ADJSP +4 ; ahn8_fs.c:2845      ADJSP +4
.org 0x415E
    OR R0,R1 ; ahn8_fs.c:2846      OR R0,R1
.org 0x4160
    LDI16 RP0,0x0000 ; ahn8_fs.c:2847      LDI16 RP0,0
.org 0x4164
    BNE +2 ; ahn8_fs.c:2848      BNE +2
.org 0x4166
    INC16 RP0 ; ahn8_fs.c:2849      INC16 RP0
.org 0x4168
    OR R0,R1 ; ahn8_fs.c:2850      OR R0,R1
.org 0x416A
    BNE +31 ; ahn8_fs.c:2851      BNE L_333
.org 0x416C
    MOV16 RP0,RP3 ; ahn8_fs.c:2853      MOV16 RP0,RP3
.org 0x416E
    PUSH16 RP0 ; ahn8_fs.c:2854      PUSH16 RP0
.org 0x4170
    LDI16 RP0,0x8BD1 ; ahn8_fs.c:2855      LDI16 RP0,g_fat_start_520
.org 0x4174
    PUSH16 RP0 ; ahn8_fs.c:2856      PUSH16 RP0
.org 0x4176
    MOV16 RP0,RP3 ; ahn8_fs.c:2857      MOV16 RP0,RP3
.org 0x4178
    PUSH16 RP0 ; ahn8_fs.c:2858      PUSH16 RP0
.org 0x417A
    CALL 0x3B00 ; ahn8_fs.c:2859      CALL fn_add32_62
.org 0x417D
    ADJSP +6 ; ahn8_fs.c:2860      ADJSP +6
.org 0x417F
    OR R0,R1 ; ahn8_fs.c:2861      OR R0,R1
.org 0x4181
    LDI16 RP0,0x0000 ; ahn8_fs.c:2862      LDI16 RP0,0
.org 0x4185
    BEQ +2 ; ahn8_fs.c:2863      BEQ +2
.org 0x4187
    INC16 RP0 ; ahn8_fs.c:2864      INC16 RP0
.org 0x4189
    JR +4 ; ahn8_fs.c:2865      JR L_334
.org 0x418B
    LDI16 RP0,0x0001 ; ahn8_fs.c:2867      LDI16 RP0,1
.org 0x418F
    OR R0,R1 ; ahn8_fs.c:2869      OR R0,R1
.org 0x4191
    BEQ +7 ; ahn8_fs.c:2870      BEQ L_331
.org 0x4193
    LDI16 RP0,0x0102 ; ahn8_fs.c:2872      LDI16 RP0,0x0102
.org 0x4197
    JMP 0x42BE ; ahn8_fs.c:2873      JMP L_320
.org 0x419A
    MOV16 RP0,RP3 ; ahn8_fs.c:2876      MOV16 RP0,RP3
.org 0x419C
    PUSH16 RP0 ; ahn8_fs.c:2877      PUSH16 RP0
.org 0x419E
    CALL 0x3E3E ; ahn8_fs.c:2878      CALL fn_block_67
.org 0x41A1
    ADJSP +2 ; ahn8_fs.c:2879      ADJSP +2
.org 0x41A3
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2880      STXI16 [RP3+10],RP0
.org 0x41A6
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2881      LDXI16 RP0,[RP3+10]
.org 0x41A9
    OR R0,R1 ; ahn8_fs.c:2882      OR R0,R1
.org 0x41AB
    BEQ +6 ; ahn8_fs.c:2883      BEQ L_335
.org 0x41AD
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2885      LDXI16 RP0,[RP3+10]
.org 0x41B0
    JMP 0x42BE ; ahn8_fs.c:2886      JMP L_320
.org 0x41B3
    LDI16 RP0,0x0004 ; ahn8_fs.c:2889      LDI16 RP0,4
.org 0x41B7
    ADD16 RP0,RP3 ; ahn8_fs.c:2890      ADD16 RP0,RP3
.org 0x41B9
    PUSH16 RP0 ; ahn8_fs.c:2891      PUSH16 RP0
.org 0x41BB
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2892      LDXI16 RP0,[RP3+8]
.org 0x41BE
    PUSH16 RP0 ; ahn8_fs.c:2893      PUSH16 RP0
.org 0x41C0
    CALL 0x3906 ; ahn8_fs.c:2894      CALL fn_read32_57
.org 0x41C3
    ADJSP +4 ; ahn8_fs.c:2895      ADJSP +4
.org 0x41C5
    LDI16 RP0,0x0004 ; ahn8_fs.c:2896      LDI16 RP0,4
.org 0x41C9
    ADD16 RP0,RP3 ; ahn8_fs.c:2897      ADD16 RP0,RP3
.org 0x41CB
    LDI16 RP1,0x0002 ; ahn8_fs.c:2898      LDI16 RP1,2
.org 0x41CF
    ADD16 RP0,RP1 ; ahn8_fs.c:2899      ADD16 RP0,RP1
.org 0x41D1
    PUSH16 RP0 ; ahn8_fs.c:2900      PUSH16 RP0
.org 0x41D3
    LDI16 RP0,0x0004 ; ahn8_fs.c:2901      LDI16 RP0,4
.org 0x41D7
    ADD16 RP0,RP3 ; ahn8_fs.c:2902      ADD16 RP0,RP3
.org 0x41D9
    LDI16 RP1,0x0002 ; ahn8_fs.c:2903      LDI16 RP1,2
.org 0x41DD
    ADD16 RP0,RP1 ; ahn8_fs.c:2904      ADD16 RP0,RP1
.org 0x41DF
    LDX16 RP0,[RP0] ; ahn8_fs.c:2905      LDX16 RP0,[RP0]
.org 0x41E1
    ANDI R1,0x0F ; ahn8_fs.c:2906      ANDI R1,15
.org 0x41E4
    POP16 RP1 ; ahn8_fs.c:2907      POP16 RP1
.org 0x41E6
    STX16 [RP1],RP0 ; ahn8_fs.c:2908      STX16 [RP1],RP0
.org 0x41E8
    LDI16 RP0,0x0004 ; ahn8_fs.c:2910      LDI16 RP0,4
.org 0x41EC
    ADD16 RP0,RP3 ; ahn8_fs.c:2911      ADD16 RP0,RP3
.org 0x41EE
    LDI16 RP1,0x0002 ; ahn8_fs.c:2912      LDI16 RP1,2
.org 0x41F2
    ADD16 RP0,RP1 ; ahn8_fs.c:2913      ADD16 RP0,RP1
.org 0x41F4
    LDX16 RP0,[RP0] ; ahn8_fs.c:2914      LDX16 RP0,[RP0]
.org 0x41F6
    LDI16 RP1,0x0FFF ; ahn8_fs.c:2915      LDI16 RP1,0x0FFF
.org 0x41FA
    CMP16 RP0,RP1 ; ahn8_fs.c:2916      CMP16 RP0,RP1
.org 0x41FC
    BNE +36 ; ahn8_fs.c:2917      BNE L_339
.org 0x41FE
    LDI16 RP0,0x0004 ; ahn8_fs.c:2919      LDI16 RP0,4
.org 0x4202
    ADD16 RP0,RP3 ; ahn8_fs.c:2920      ADD16 RP0,RP3
.org 0x4204
    LDX16 RP0,[RP0] ; ahn8_fs.c:2921      LDX16 RP0,[RP0]
.org 0x4206
    LDI16 RP1,0xFFF8 ; ahn8_fs.c:2922      LDI16 RP1,0xFFF8
.org 0x420A
    CMP16 RP0,RP1 ; ahn8_fs.c:2923      CMP16 RP0,RP1
.org 0x420C
    LDI16 RP0,0x0001 ; ahn8_fs.c:2924      LDI16 RP0,1
.org 0x4210
    BHS +4 ; ahn8_fs.c:2925      BHS +4
.org 0x4212
    LDI16 RP0,0x0000 ; ahn8_fs.c:2926      LDI16 RP0,0
.org 0x4216
    OR R0,R1 ; ahn8_fs.c:2927      OR R0,R1
.org 0x4218
    LDI16 RP0,0x0000 ; ahn8_fs.c:2928      LDI16 RP0,0
.org 0x421C
    BEQ +2 ; ahn8_fs.c:2929      BEQ +2
.org 0x421E
    INC16 RP0 ; ahn8_fs.c:2930      INC16 RP0
.org 0x4220
    JR +4 ; ahn8_fs.c:2931      JR L_340
.org 0x4222
    LDI16 RP0,0x0000 ; ahn8_fs.c:2933      LDI16 RP0,0
.org 0x4226
    OR R0,R1 ; ahn8_fs.c:2935      OR R0,R1
.org 0x4228
    BEQ +7 ; ahn8_fs.c:2936      BEQ L_337
.org 0x422A
    LDI16 RP0,0x0100 ; ahn8_fs.c:2938      LDI16 RP0,0x0100
.org 0x422E
    JMP 0x42BE ; ahn8_fs.c:2939      JMP L_320
.org 0x4231
    LDI16 RP0,0x0004 ; ahn8_fs.c:2942      LDI16 RP0,4
.org 0x4235
    ADD16 RP0,RP3 ; ahn8_fs.c:2943      ADD16 RP0,RP3
.org 0x4237
    PUSH16 RP0 ; ahn8_fs.c:2944      PUSH16 RP0
.org 0x4239
    CALL 0x3EEF ; ahn8_fs.c:2945      CALL fn_legal_cluster_68
.org 0x423C
    ADJSP +2 ; ahn8_fs.c:2946      ADJSP +2
.org 0x423E
    OR R0,R1 ; ahn8_fs.c:2947      OR R0,R1
.org 0x4240
    LDI16 RP0,0x0000 ; ahn8_fs.c:2948      LDI16 RP0,0
.org 0x4244
    BNE +2 ; ahn8_fs.c:2949      BNE +2
.org 0x4246
    INC16 RP0 ; ahn8_fs.c:2950      INC16 RP0
.org 0x4248
    OR R0,R1 ; ahn8_fs.c:2951      OR R0,R1
.org 0x424A
    BNE +31 ; ahn8_fs.c:2952      BNE L_343
.org 0x424C
    LDI16 RP0,0x0004 ; ahn8_fs.c:2954      LDI16 RP0,4
.org 0x4250
    ADD16 RP0,RP3 ; ahn8_fs.c:2955      ADD16 RP0,RP3
.org 0x4252
    PUSH16 RP0 ; ahn8_fs.c:2956      PUSH16 RP0
.org 0x4254
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2957      LDI16 RP0,g_current_544
.org 0x4258
    PUSH16 RP0 ; ahn8_fs.c:2958      PUSH16 RP0
.org 0x425A
    CALL 0x39FA ; ahn8_fs.c:2959      CALL fn_eq32_60
.org 0x425D
    ADJSP +4 ; ahn8_fs.c:2960      ADJSP +4
.org 0x425F
    OR R0,R1 ; ahn8_fs.c:2961      OR R0,R1
.org 0x4261
    LDI16 RP0,0x0000 ; ahn8_fs.c:2962      LDI16 RP0,0
.org 0x4265
    BEQ +2 ; ahn8_fs.c:2963      BEQ +2
.org 0x4267
    INC16 RP0 ; ahn8_fs.c:2964      INC16 RP0
.org 0x4269
    JR +4 ; ahn8_fs.c:2965      JR L_344
.org 0x426B
    LDI16 RP0,0x0001 ; ahn8_fs.c:2967      LDI16 RP0,1
.org 0x426F
    OR R0,R1 ; ahn8_fs.c:2969      OR R0,R1
.org 0x4271
    BEQ +6 ; ahn8_fs.c:2970      BEQ L_341
.org 0x4273
    LDI16 RP0,0x0102 ; ahn8_fs.c:2972      LDI16 RP0,0x0102
.org 0x4277
    JR +69 ; ahn8_fs.c:2973      JR L_320
.org 0x4279
    LD16 RP0,[0x8BF9] ; ahn8_fs.c:2976      LD16 RP0,[g_chain_left_560]
.org 0x427D
    OR R0,R1 ; ahn8_fs.c:2977      OR R0,R1
.org 0x427F
    BNE +6 ; ahn8_fs.c:2978      BNE L_345
.org 0x4281
    LDI16 RP0,0x0104 ; ahn8_fs.c:2980      LDI16 RP0,0x0104
.org 0x4285
    JR +55 ; ahn8_fs.c:2981      JR L_320
.org 0x4287
    LD16 RP0,[0x8BF9] ; ahn8_fs.c:2984      LD16 RP0,[g_chain_left_560]
.org 0x428B
    DEC16 RP0 ; ahn8_fs.c:2985      DEC16 RP0
.org 0x428D
    ST16 [0x8BF9],RP0 ; ahn8_fs.c:2986      ST16 [g_chain_left_560+0],RP0
.org 0x4291
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2988      LDI16 RP0,g_current_544
.org 0x4295
    PUSH16 RP0 ; ahn8_fs.c:2989      PUSH16 RP0
.org 0x4297
    LDI16 RP0,0x0004 ; ahn8_fs.c:2990      LDI16 RP0,4
.org 0x429B
    ADD16 RP0,RP3 ; ahn8_fs.c:2991      ADD16 RP0,RP3
.org 0x429D
    PUSH16 RP0 ; ahn8_fs.c:2992      PUSH16 RP0
.org 0x429F
    CALL 0x39AA ; ahn8_fs.c:2993      CALL fn_copy32_59
.org 0x42A2
    ADJSP +4 ; ahn8_fs.c:2994      ADJSP +4
.org 0x42A4
    LDI16 RP0,0x0000 ; ahn8_fs.c:2995      LDI16 RP0,0x0000
.org 0x42A8
    ST16 [0x8BF5],RP0 ; ahn8_fs.c:2996      ST16 [g_within_556+0],RP0
.org 0x42AC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2997      LDI16 RP0,0x0000
.org 0x42B0
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:2998      ST16 [g_offset_558+0],RP0
.org 0x42B4
    LDI16 RP0,0x0000 ; ahn8_fs.c:2999      LDI16 RP0,0x0000
.org 0x42B8
    JR +4 ; ahn8_fs.c:3000      JR L_320
.org 0x42BA
    LDI16 RP0,0x0000 ; ahn8_fs.c:3002      LDI16 RP0,0
.org 0x42BE
    LDI16 RP1,0x000C ; ahn8_fs.c:3004      LDI16 RP1,12
.org 0x42C2
    ADD16 RP3,RP1 ; ahn8_fs.c:3005      ADD16 RP3,RP1
.org 0x42C4
    RET ; ahn8_fs.c:3006      RET
.org 0x42C5
    LDI16 RP1,0x0008 ; ahn8_fs.c:3010      LDI16 RP1,8
.org 0x42C9
    SUB16 RP3,RP1 ; ahn8_fs.c:3011      SUB16 RP3,RP1
.org 0x42CB
    LDI16 RP1,0xA000 ; ahn8_fs.c:3012      LDI16 RP1,0xA000
.org 0x42CF
    CMP16 RP3,RP1 ; ahn8_fs.c:3013      CMP16 RP3,RP1
.org 0x42D1
    BHS +3 ; ahn8_fs.c:3014      BHS +3
.org 0x42D3
    JMP 0x43EA ; ahn8_fs.c:3015      JMP __frame_fault
.org 0x42D6
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:3020      LD16 RP0,[g_offset_558]
.org 0x42DA
    LDI16 RP1,0x0200 ; ahn8_fs.c:3021      LDI16 RP1,0x0200
.org 0x42DE
    CMP16 RP0,RP1 ; ahn8_fs.c:3022      CMP16 RP0,RP1
.org 0x42E0
    BNE +48 ; ahn8_fs.c:3023      BNE L_352
.org 0x42E2
    LDI16 RP0,0x0000 ; ahn8_fs.c:3026      LDI16 RP0,0x0000
.org 0x42E6
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:3027      ST16 [g_offset_558+0],RP0
.org 0x42EA
    LD16 RP0,[0x8BF5] ; ahn8_fs.c:3028      LD16 RP0,[g_within_556]
.org 0x42EE
    INC16 RP0 ; ahn8_fs.c:3029      INC16 RP0
.org 0x42F0
    ST16 [0x8BF5],RP0 ; ahn8_fs.c:3030      ST16 [g_within_556+0],RP0
.org 0x42F4
    LD16 RP0,[0x8BF5] ; ahn8_fs.c:3032      LD16 RP0,[g_within_556]
.org 0x42F8
    LD16 RP1,[0x8BF1] ; ahn8_fs.c:3033      LD16 RP1,[g_spc_552]
.org 0x42FC
    CMP16 RP0,RP1 ; ahn8_fs.c:3034      CMP16 RP0,RP1
.org 0x42FE
    BLO +18 ; ahn8_fs.c:3035      BLO L_355
.org 0x4300
    CALL 0x40AA ; ahn8_fs.c:3037      CALL fn_next_cluster_70
.org 0x4303
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3038      STXI16 [RP3+4],RP0
.org 0x4306
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3039      LDXI16 RP0,[RP3+4]
.org 0x4309
    OR R0,R1 ; ahn8_fs.c:3040      OR R0,R1
.org 0x430B
    BEQ +5 ; ahn8_fs.c:3041      BEQ L_358
.org 0x430D
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3043      LDXI16 RP0,[RP3+4]
.org 0x4310
    JR +39 ; ahn8_fs.c:3044      JR L_347
.org 0x4312
    MOV16 RP0,RP3 ; ahn8_fs.c:3051      MOV16 RP0,RP3
.org 0x4314
    PUSH16 RP0 ; ahn8_fs.c:3052      PUSH16 RP0
.org 0x4316
    CALL 0x3F84 ; ahn8_fs.c:3053      CALL fn_first_sector_69
.org 0x4319
    ADJSP +2 ; ahn8_fs.c:3054      ADJSP +2
.org 0x431B
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3055      STXI16 [RP3+4],RP0
.org 0x431E
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3056      LDXI16 RP0,[RP3+4]
.org 0x4321
    OR R0,R1 ; ahn8_fs.c:3057      OR R0,R1
.org 0x4323
    BEQ +5 ; ahn8_fs.c:3058      BEQ L_360
.org 0x4325
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3060      LDXI16 RP0,[RP3+4]
.org 0x4328
    JR +15 ; ahn8_fs.c:3061      JR L_347
.org 0x432A
    MOV16 RP0,RP3 ; ahn8_fs.c:3064      MOV16 RP0,RP3
.org 0x432C
    PUSH16 RP0 ; ahn8_fs.c:3065      PUSH16 RP0
.org 0x432E
    CALL 0x3E3E ; ahn8_fs.c:3066      CALL fn_block_67
.org 0x4331
    ADJSP +2 ; ahn8_fs.c:3067      ADJSP +2
.org 0x4333
    JR +4 ; ahn8_fs.c:3068      JR L_347
.org 0x4335
    LDI16 RP0,0x0000 ; ahn8_fs.c:3070      LDI16 RP0,0
.org 0x4339
    LDI16 RP1,0x0008 ; ahn8_fs.c:3072      LDI16 RP1,8
.org 0x433D
    ADD16 RP3,RP1 ; ahn8_fs.c:3073      ADD16 RP3,RP1
.org 0x433F
    RET ; ahn8_fs.c:3074      RET
.org 0x4340
    LDI16 RP1,0x000C ; ahn8_fs.c:3078      LDI16 RP1,12
.org 0x4344
    SUB16 RP3,RP1 ; ahn8_fs.c:3079      SUB16 RP3,RP1
.org 0x4346
    LDI16 RP1,0xA000 ; ahn8_fs.c:3080      LDI16 RP1,0xA000
.org 0x434A
    CMP16 RP3,RP1 ; ahn8_fs.c:3081      CMP16 RP3,RP1
.org 0x434C
    BHS +3 ; ahn8_fs.c:3082      BHS +3
.org 0x434E
    JMP 0x43EA ; ahn8_fs.c:3083      JMP __frame_fault
.org 0x4351
    LDS16 RP0,[SP+6] ; ahn8_fs.c:3084      LDS16 RP0,[SP+6]
.org 0x4354
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:3085      STXI16 [RP3+0],RP0
.org 0x4357
    LDS16 RP0,[SP+4] ; ahn8_fs.c:3086      LDS16 RP0,[SP+4]
.org 0x435A
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:3087      STXI16 [RP3+2],RP0
.org 0x435D
    LDS16 RP0,[SP+2] ; ahn8_fs.c:3088      LDS16 RP0,[SP+2]
.org 0x4360
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3089      STXI16 [RP3+4],RP0
.org 0x4363
    LD R0,[0x8BFB] ; ahn8_fs.c:3092      LD R0,[g_mounted_562]
.org 0x4367
    LDI R1,0x00 ; ahn8_fs.c:3093      LDI R1,0
.org 0x436A
    OR R0,R1 ; ahn8_fs.c:3094      OR R0,R1
.org 0x436C
    LDI16 RP0,0x0000 ; ahn8_fs.c:3095      LDI16 RP0,0
.org 0x4370
    BNE +2 ; ahn8_fs.c:3096      BNE +2
.org 0x4372
    INC16 RP0 ; ahn8_fs.c:3097      INC16 RP0
.org 0x4374
    OR R0,R1 ; ahn8_fs.c:3098      OR R0,R1
.org 0x4376
    BEQ +6 ; ahn8_fs.c:3099      BEQ L_365
.org 0x4378
    LDI16 RP0,0x0103 ; ahn8_fs.c:3101      LDI16 RP0,0x0103
.org 0x437C
    JR +101 ; ahn8_fs.c:3102      JR L_362
.org 0x437E
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:3105      LDI16 RP0,g_current_544
.org 0x4382
    PUSH16 RP0 ; ahn8_fs.c:3106      PUSH16 RP0
.org 0x4384
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:3107      LDXI16 RP0,[RP3+0]
.org 0x4387
    PUSH16 RP0 ; ahn8_fs.c:3108      PUSH16 RP0
.org 0x4389
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:3109      LDXI16 RP0,[RP3+2]
.org 0x438C
    PUSH16 RP0 ; ahn8_fs.c:3110      PUSH16 RP0
.org 0x438E
    CALL 0x395E ; ahn8_fs.c:3111      CALL fn_set32_58
.org 0x4391
    ADJSP +6 ; ahn8_fs.c:3112      ADJSP +6
.org 0x4393
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:3114      LDI16 RP0,g_current_544
.org 0x4397
    PUSH16 RP0 ; ahn8_fs.c:3115      PUSH16 RP0
.org 0x4399
    CALL 0x3EEF ; ahn8_fs.c:3116      CALL fn_legal_cluster_68
.org 0x439C
    ADJSP +2 ; ahn8_fs.c:3117      ADJSP +2
.org 0x439E
    OR R0,R1 ; ahn8_fs.c:3118      OR R0,R1
.org 0x43A0
    LDI16 RP0,0x0000 ; ahn8_fs.c:3119      LDI16 RP0,0
.org 0x43A4
    BNE +2 ; ahn8_fs.c:3120      BNE +2
.org 0x43A6
    INC16 RP0 ; ahn8_fs.c:3121      INC16 RP0
.org 0x43A8
    OR R0,R1 ; ahn8_fs.c:3122      OR R0,R1
.org 0x43AA
    BEQ +14 ; ahn8_fs.c:3123      BEQ L_367
.org 0x43AC
    LDI16 RP0,0x0000 ; ahn8_fs.c:3125      LDI16 RP0,0x0000
.org 0x43B0
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:3126      ST16 [g_mode_554+0],RP0
.org 0x43B4
    LDI16 RP0,0x0102 ; ahn8_fs.c:3127      LDI16 RP0,0x0102
.org 0x43B8
    JR +41 ; ahn8_fs.c:3128      JR L_362
.org 0x43BA
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3132      LDXI16 RP0,[RP3+4]
.org 0x43BD
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:3133      ST16 [g_mode_554+0],RP0
.org 0x43C1
    LDI16 RP0,0x0000 ; ahn8_fs.c:3134      LDI16 RP0,0x0000
.org 0x43C5
    ST16 [0x8BF5],RP0 ; ahn8_fs.c:3135      ST16 [g_within_556+0],RP0
.org 0x43C9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3136      LDI16 RP0,0x0000
.org 0x43CD
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:3137      ST16 [g_offset_558+0],RP0
.org 0x43D1
    LDI16 RP0,0x0FFF ; ahn8_fs.c:3138      LDI16 RP0,0x0FFF
.org 0x43D5
    ST16 [0x8BF9],RP0 ; ahn8_fs.c:3139      ST16 [g_chain_left_560+0],RP0
.org 0x43D9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3140      LDI16 RP0,0x0000
.org 0x43DD
    JR +4 ; ahn8_fs.c:3141      JR L_362
.org 0x43DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:3143      LDI16 RP0,0
.org 0x43E3
    LDI16 RP1,0x000C ; ahn8_fs.c:3145      LDI16 RP1,12
.org 0x43E7
    ADD16 RP3,RP1 ; ahn8_fs.c:3146      ADD16 RP3,RP1
.org 0x43E9
    RET ; ahn8_fs.c:3147      RET
.org 0x43EA
    HALT ; ahn8_fs.c:3149      HALT
.org 0x43EB
    JR -3 ; ahn8_fs.c:3150      JR __frame_fault
.org 0x43ED
    LDI16 RP0,0x0002 ; ahn8_fs_write.c:46      LDI16 RP0,0x0002
.org 0x43F1
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:47      ST16 [g_parent_1046+0],RP0
.org 0x43F5
    RET ; ahn8_fs_write.c:48      RET
.org 0x43F6
    LDI16 RP1,0x000E ; ahn8_fs_write.c:52      LDI16 RP1,14
.org 0x43FA
    SUB16 RP3,RP1 ; ahn8_fs_write.c:53      SUB16 RP3,RP1
.org 0x43FC
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:54      LDI16 RP1,0xA000
.org 0x4400
    CMP16 RP3,RP1 ; ahn8_fs_write.c:55      CMP16 RP3,RP1
.org 0x4402
    BHS +3 ; ahn8_fs_write.c:56      BHS +3
.org 0x4404
    JMP 0x6B0C ; ahn8_fs_write.c:57      JMP __frame_fault
.org 0x4407
    LDS16 RP0,[SP+8] ; ahn8_fs_write.c:58      LDS16 RP0,[SP+8]
.org 0x440A
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:59      STXI16 [RP3+0],RP0
.org 0x440D
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:60      LDS16 RP0,[SP+6]
.org 0x4410
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:61      STXI16 [RP3+2],RP0
.org 0x4413
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:62      LDS16 RP0,[SP+4]
.org 0x4416
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:63      STXI16 [RP3+4],RP0
.org 0x4419
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:64      LDS16 RP0,[SP+2]
.org 0x441C
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:65      STXI16 [RP3+6],RP0
.org 0x441F
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:68      LDXI16 RP0,[RP3+0]
.org 0x4422
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:69      ST16 [g_parent_1046+0],RP0
.org 0x4426
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:70      LDXI16 RP0,[RP3+2]
.org 0x4429
    PUSH16 RP0 ; ahn8_fs_write.c:71      PUSH16 RP0
.org 0x442B
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:72      LDXI16 RP0,[RP3+4]
.org 0x442E
    PUSH16 RP0 ; ahn8_fs_write.c:73      PUSH16 RP0
.org 0x4430
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:74      LDXI16 RP0,[RP3+6]
.org 0x4433
    PUSH16 RP0 ; ahn8_fs_write.c:75      PUSH16 RP0
.org 0x4435
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:76      LDI16 RP0,0x0000
.org 0x4439
    PUSH16 RP0 ; ahn8_fs_write.c:77      PUSH16 RP0
.org 0x443B
    CALL 0x624A ; ahn8_fs_write.c:78      CALL fn_store_72
.org 0x443E
    ADJSP +8 ; ahn8_fs_write.c:79      ADJSP +8
.org 0x4440
    JR +4 ; ahn8_fs_write.c:80      JR L_1
.org 0x4442
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:82      LDI16 RP0,0
.org 0x4446
    LDI16 RP1,0x000E ; ahn8_fs_write.c:84      LDI16 RP1,14
.org 0x444A
    ADD16 RP3,RP1 ; ahn8_fs_write.c:85      ADD16 RP3,RP1
.org 0x444C
    RET ; ahn8_fs_write.c:86      RET
.org 0x444D
    LDI16 RP1,0x000E ; ahn8_fs_write.c:90      LDI16 RP1,14
.org 0x4451
    SUB16 RP3,RP1 ; ahn8_fs_write.c:91      SUB16 RP3,RP1
.org 0x4453
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:92      LDI16 RP1,0xA000
.org 0x4457
    CMP16 RP3,RP1 ; ahn8_fs_write.c:93      CMP16 RP3,RP1
.org 0x4459
    BHS +3 ; ahn8_fs_write.c:94      BHS +3
.org 0x445B
    JMP 0x6B0C ; ahn8_fs_write.c:95      JMP __frame_fault
.org 0x445E
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:96      LDS16 RP0,[SP+6]
.org 0x4461
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:97      STXI16 [RP3+0],RP0
.org 0x4464
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:98      LDS16 RP0,[SP+4]
.org 0x4467
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:99      STXI16 [RP3+2],RP0
.org 0x446A
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:100      LDS16 RP0,[SP+2]
.org 0x446D
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:101      STXI16 [RP3+4],RP0
.org 0x4470
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:108      LDXI16 RP0,[RP3+0]
.org 0x4473
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:109      ST16 [g_parent_1046+0],RP0
.org 0x4477
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:110      LDXI16 RP0,[RP3+2]
.org 0x447A
    PUSH16 RP0 ; ahn8_fs_write.c:111      PUSH16 RP0
.org 0x447C
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:112      LDI16 RP0,g_oldname_1024
.org 0x4480
    PUSH16 RP0 ; ahn8_fs_write.c:113      PUSH16 RP0
.org 0x4482
    CALL 0x5792 ; ahn8_fs_write.c:114      CALL fn_name83_66
.org 0x4485
    ADJSP +4 ; ahn8_fs_write.c:115      ADJSP +4
.org 0x4487
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:116      STXI16 [RP3+6],RP0
.org 0x448A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:117      LDXI16 RP0,[RP3+6]
.org 0x448D
    OR R0,R1 ; ahn8_fs_write.c:118      OR R0,R1
.org 0x448F
    BEQ +6 ; ahn8_fs_write.c:119      BEQ L_11
.org 0x4491
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:121      LDXI16 RP0,[RP3+6]
.org 0x4494
    JMP 0x45C0 ; ahn8_fs_write.c:122      JMP L_4
.org 0x4497
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:125      LDXI16 RP0,[RP3+4]
.org 0x449A
    PUSH16 RP0 ; ahn8_fs_write.c:126      PUSH16 RP0
.org 0x449C
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:127      LDI16 RP0,g_newname_1035
.org 0x44A0
    PUSH16 RP0 ; ahn8_fs_write.c:128      PUSH16 RP0
.org 0x44A2
    CALL 0x5792 ; ahn8_fs_write.c:129      CALL fn_name83_66
.org 0x44A5
    ADJSP +4 ; ahn8_fs_write.c:130      ADJSP +4
.org 0x44A7
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:131      STXI16 [RP3+6],RP0
.org 0x44AA
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:132      LDXI16 RP0,[RP3+6]
.org 0x44AD
    OR R0,R1 ; ahn8_fs_write.c:133      OR R0,R1
.org 0x44AF
    BEQ +6 ; ahn8_fs_write.c:134      BEQ L_13
.org 0x44B1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:136      LDXI16 RP0,[RP3+6]
.org 0x44B4
    JMP 0x45C0 ; ahn8_fs_write.c:137      JMP L_4
.org 0x44B7
    CALL 0x52E7 ; ahn8_fs_write.c:140      CALL fn_profile_65
.org 0x44BA
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:141      STXI16 [RP3+6],RP0
.org 0x44BD
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:142      LDXI16 RP0,[RP3+6]
.org 0x44C0
    OR R0,R1 ; ahn8_fs_write.c:143      OR R0,R1
.org 0x44C2
    BEQ +6 ; ahn8_fs_write.c:144      BEQ L_15
.org 0x44C4
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:146      LDXI16 RP0,[RP3+6]
.org 0x44C7
    JMP 0x45C0 ; ahn8_fs_write.c:147      JMP L_4
.org 0x44CA
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:149      LDI16 RP0,g_oldname_1024
.org 0x44CE
    PUSH16 RP0 ; ahn8_fs_write.c:150      PUSH16 RP0
.org 0x44D0
    CALL 0x5A7D ; ahn8_fs_write.c:151      CALL fn_find_67
.org 0x44D3
    ADJSP +2 ; ahn8_fs_write.c:152      ADJSP +2
.org 0x44D5
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:153      STXI16 [RP3+6],RP0
.org 0x44D8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:154      LDXI16 RP0,[RP3+6]
.org 0x44DB
    OR R0,R1 ; ahn8_fs_write.c:155      OR R0,R1
.org 0x44DD
    BEQ +6 ; ahn8_fs_write.c:156      BEQ L_17
.org 0x44DF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:158      LDXI16 RP0,[RP3+6]
.org 0x44E2
    JMP 0x45C0 ; ahn8_fs_write.c:159      JMP L_4
.org 0x44E5
    CALL 0x5D79 ; ahn8_fs_write.c:162      CALL fn_writable_entry_68
.org 0x44E8
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:163      STXI16 [RP3+6],RP0
.org 0x44EB
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:164      LDXI16 RP0,[RP3+6]
.org 0x44EE
    OR R0,R1 ; ahn8_fs_write.c:165      OR R0,R1
.org 0x44F0
    BEQ +6 ; ahn8_fs_write.c:166      BEQ L_19
.org 0x44F2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:168      LDXI16 RP0,[RP3+6]
.org 0x44F5
    JMP 0x45C0 ; ahn8_fs_write.c:169      JMP L_4
.org 0x44F8
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:171      LD16 RP0,[g_slot_1048]
.org 0x44FC
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:172      STXI16 [RP3+8],RP0
.org 0x44FF
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:173      LD16 RP0,[g_dir_cluster_1054]
.org 0x4503
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:174      STXI16 [RP3+12],RP0
.org 0x4506
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:176      LDI16 RP0,g_newname_1035
.org 0x450A
    PUSH16 RP0 ; ahn8_fs_write.c:177      PUSH16 RP0
.org 0x450C
    CALL 0x5A7D ; ahn8_fs_write.c:178      CALL fn_find_67
.org 0x450F
    ADJSP +2 ; ahn8_fs_write.c:179      ADJSP +2
.org 0x4511
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:180      STXI16 [RP3+6],RP0
.org 0x4514
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:181      LDXI16 RP0,[RP3+6]
.org 0x4517
    OR R0,R1 ; ahn8_fs_write.c:182      OR R0,R1
.org 0x4519
    BEQ +6 ; ahn8_fs_write.c:183      BEQ L_21
.org 0x451B
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:185      LDXI16 RP0,[RP3+6]
.org 0x451E
    JMP 0x45C0 ; ahn8_fs_write.c:186      JMP L_4
.org 0x4521
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:188      LD16 RP0,[g_slot_1048]
.org 0x4525
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:189      LDI16 RP1,0x0200
.org 0x4529
    CMP16 RP0,RP1 ; ahn8_fs_write.c:190      CMP16 RP0,RP1
.org 0x452B
    BEQ +7 ; ahn8_fs_write.c:191      BEQ L_23
.org 0x452D
    LDI16 RP0,0x0108 ; ahn8_fs_write.c:193      LDI16 RP0,0x0108
.org 0x4531
    JMP 0x45C0 ; ahn8_fs_write.c:194      JMP L_4
.org 0x4534
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:197      LDI16 RP0,0x0460
.org 0x4538
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:198      LDXI16 RP1,[RP3+12]
.org 0x453B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:199      ADD16 RP0,RP1
.org 0x453D
    PUSH16 RP0 ; ahn8_fs_write.c:200      PUSH16 RP0
.org 0x453F
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:201      LDI16 RP0,g_directory_512
.org 0x4543
    PUSH16 RP0 ; ahn8_fs_write.c:202      PUSH16 RP0
.org 0x4545
    CALL 0x4C0C ; ahn8_fs_write.c:203      CALL fn_rd_56
.org 0x4548
    ADJSP +4 ; ahn8_fs_write.c:204      ADJSP +4
.org 0x454A
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:205      STXI16 [RP3+6],RP0
.org 0x454D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:206      LDXI16 RP0,[RP3+6]
.org 0x4550
    OR R0,R1 ; ahn8_fs_write.c:207      OR R0,R1
.org 0x4552
    BEQ +5 ; ahn8_fs_write.c:208      BEQ L_25
.org 0x4554
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:210      LDXI16 RP0,[RP3+6]
.org 0x4557
    JR +103 ; ahn8_fs_write.c:211      JR L_4
.org 0x4559
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:214      LDI16 RP0,0x0000
.org 0x455D
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:215      STXI16 [RP3+10],RP0
.org 0x4560
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:217      LDXI16 RP0,[RP3+10]
.org 0x4563
    LDI16 RP1,0x000B ; ahn8_fs_write.c:218      LDI16 RP1,0x000B
.org 0x4567
    CMP16 RP0,RP1 ; ahn8_fs_write.c:219      CMP16 RP0,RP1
.org 0x4569
    BHS +57 ; ahn8_fs_write.c:220      BHS L_30
.org 0x456B
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:222      LDI16 RP0,g_directory_512
.org 0x456F
    PUSH16 RP0 ; ahn8_fs_write.c:223      PUSH16 RP0
.org 0x4571
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:224      LDXI16 RP0,[RP3+8]
.org 0x4574
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:225      LDXI16 RP1,[RP3+10]
.org 0x4577
    ADD16 RP0,RP1 ; ahn8_fs_write.c:226      ADD16 RP0,RP1
.org 0x4579
    MOV16 RP1,RP0 ; ahn8_fs_write.c:227      MOV16 RP1,RP0
.org 0x457B
    POP16 RP0 ; ahn8_fs_write.c:228      POP16 RP0
.org 0x457D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:229      ADD16 RP0,RP1
.org 0x457F
    PUSH16 RP0 ; ahn8_fs_write.c:230      PUSH16 RP0
.org 0x4581
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:231      LDI16 RP0,g_newname_1035
.org 0x4585
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:232      LDXI16 RP1,[RP3+10]
.org 0x4588
    ADD16 RP0,RP1 ; ahn8_fs_write.c:233      ADD16 RP0,RP1
.org 0x458A
    LDX R0,[RP0] ; ahn8_fs_write.c:234      LDX R0,[RP0]
.org 0x458C
    LDI R1,0x00 ; ahn8_fs_write.c:235      LDI R1,0
.org 0x458F
    LDI R1,0x00 ; ahn8_fs_write.c:236      LDI R1,0
.org 0x4592
    POP16 RP1 ; ahn8_fs_write.c:237      POP16 RP1
.org 0x4594
    STX [RP1],R0 ; ahn8_fs_write.c:238      STX [RP1],R0
.org 0x4596
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:240      LDXI16 RP0,[RP3+10]
.org 0x4599
    MOV16 RP2,RP0 ; ahn8_fs_write.c:241      MOV16 RP2,RP0
.org 0x459B
    INC16 RP0 ; ahn8_fs_write.c:242      INC16 RP0
.org 0x459D
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:243      STXI16 [RP3+10],RP0
.org 0x45A0
    MOV16 RP0,RP2 ; ahn8_fs_write.c:244      MOV16 RP0,RP2
.org 0x45A2
    JR -68 ; ahn8_fs_write.c:245      JR L_28
.org 0x45A4
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:249      LDI16 RP0,0x0460
.org 0x45A8
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:250      LDXI16 RP1,[RP3+12]
.org 0x45AB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:251      ADD16 RP0,RP1
.org 0x45AD
    PUSH16 RP0 ; ahn8_fs_write.c:252      PUSH16 RP0
.org 0x45AF
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:253      LDI16 RP0,g_directory_512
.org 0x45B3
    PUSH16 RP0 ; ahn8_fs_write.c:254      PUSH16 RP0
.org 0x45B5
    CALL 0x4C4B ; ahn8_fs_write.c:255      CALL fn_wr_57
.org 0x45B8
    ADJSP +4 ; ahn8_fs_write.c:256      ADJSP +4
.org 0x45BA
    JR +4 ; ahn8_fs_write.c:257      JR L_4
.org 0x45BC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:259      LDI16 RP0,0
.org 0x45C0
    LDI16 RP1,0x000E ; ahn8_fs_write.c:261      LDI16 RP1,14
.org 0x45C4
    ADD16 RP3,RP1 ; ahn8_fs_write.c:262      ADD16 RP3,RP1
.org 0x45C6
    RET ; ahn8_fs_write.c:263      RET
.org 0x45C7
    LDI16 RP1,0x000C ; ahn8_fs_write.c:267      LDI16 RP1,12
.org 0x45CB
    SUB16 RP3,RP1 ; ahn8_fs_write.c:268      SUB16 RP3,RP1
.org 0x45CD
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:269      LDI16 RP1,0xA000
.org 0x45D1
    CMP16 RP3,RP1 ; ahn8_fs_write.c:270      CMP16 RP3,RP1
.org 0x45D3
    BHS +3 ; ahn8_fs_write.c:271      BHS +3
.org 0x45D5
    JMP 0x6B0C ; ahn8_fs_write.c:272      JMP __frame_fault
.org 0x45D8
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:273      LDS16 RP0,[SP+4]
.org 0x45DB
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:274      STXI16 [RP3+0],RP0
.org 0x45DE
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:275      LDS16 RP0,[SP+2]
.org 0x45E1
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:276      STXI16 [RP3+2],RP0
.org 0x45E4
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:279      LDXI16 RP0,[RP3+0]
.org 0x45E7
    PUSH16 RP0 ; ahn8_fs_write.c:280      PUSH16 RP0
.org 0x45E9
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:281      LDXI16 RP0,[RP3+2]
.org 0x45EC
    PUSH16 RP0 ; ahn8_fs_write.c:282      PUSH16 RP0
.org 0x45EE
    LDI16 RP0,0x4000 ; ahn8_fs_write.c:283      LDI16 RP0,0x4000
.org 0x45F2
    PUSH16 RP0 ; ahn8_fs_write.c:284      PUSH16 RP0
.org 0x45F4
    CALL 0x69FD ; ahn8_fs_write.c:285      CALL fn_remove_at_73
.org 0x45F7
    ADJSP +6 ; ahn8_fs_write.c:286      ADJSP +6
.org 0x45F9
    JR +4 ; ahn8_fs_write.c:287      JR L_31
.org 0x45FB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:289      LDI16 RP0,0
.org 0x45FF
    LDI16 RP1,0x000C ; ahn8_fs_write.c:291      LDI16 RP1,12
.org 0x4603
    ADD16 RP3,RP1 ; ahn8_fs_write.c:292      ADD16 RP3,RP1
.org 0x4605
    RET ; ahn8_fs_write.c:293      RET
.org 0x4606
    LDI16 RP1,0x000E ; ahn8_fs_write.c:297      LDI16 RP1,14
.org 0x460A
    SUB16 RP3,RP1 ; ahn8_fs_write.c:298      SUB16 RP3,RP1
.org 0x460C
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:299      LDI16 RP1,0xA000
.org 0x4610
    CMP16 RP3,RP1 ; ahn8_fs_write.c:300      CMP16 RP3,RP1
.org 0x4612
    BHS +3 ; ahn8_fs_write.c:301      BHS +3
.org 0x4614
    JMP 0x6B0C ; ahn8_fs_write.c:302      JMP __frame_fault
.org 0x4617
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:303      LDS16 RP0,[SP+4]
.org 0x461A
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:304      STXI16 [RP3+0],RP0
.org 0x461D
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:305      LDS16 RP0,[SP+2]
.org 0x4620
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:306      STXI16 [RP3+2],RP0
.org 0x4623
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:309      LDXI16 RP0,[RP3+0]
.org 0x4626
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:310      ST16 [g_parent_1046+0],RP0
.org 0x462A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:311      LDXI16 RP0,[RP3+2]
.org 0x462D
    PUSH16 RP0 ; ahn8_fs_write.c:312      PUSH16 RP0
.org 0x462F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:313      LDI16 RP0,0x0000
.org 0x4633
    PUSH16 RP0 ; ahn8_fs_write.c:314      PUSH16 RP0
.org 0x4635
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:315      LDI16 RP0,0x0000
.org 0x4639
    PUSH16 RP0 ; ahn8_fs_write.c:316      PUSH16 RP0
.org 0x463B
    LDI16 RP0,0x0002 ; ahn8_fs_write.c:317      LDI16 RP0,0x0002
.org 0x463F
    PUSH16 RP0 ; ahn8_fs_write.c:318      PUSH16 RP0
.org 0x4641
    CALL 0x624A ; ahn8_fs_write.c:319      CALL fn_store_72
.org 0x4644
    ADJSP +8 ; ahn8_fs_write.c:320      ADJSP +8
.org 0x4646
    JR +4 ; ahn8_fs_write.c:321      JR L_34
.org 0x4648
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:323      LDI16 RP0,0
.org 0x464C
    LDI16 RP1,0x000E ; ahn8_fs_write.c:325      LDI16 RP1,14
.org 0x4650
    ADD16 RP3,RP1 ; ahn8_fs_write.c:326      ADD16 RP3,RP1
.org 0x4652
    RET ; ahn8_fs_write.c:327      RET
.org 0x4653
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:331      LDI16 RP1,16
.org 0x4657
    SUB16 RP3,RP1 ; ahn8_fs_write.c:332      SUB16 RP3,RP1
.org 0x4659
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:333      LDI16 RP1,0xA000
.org 0x465D
    CMP16 RP3,RP1 ; ahn8_fs_write.c:334      CMP16 RP3,RP1
.org 0x465F
    BHS +3 ; ahn8_fs_write.c:335      BHS +3
.org 0x4661
    JMP 0x6B0C ; ahn8_fs_write.c:336      JMP __frame_fault
.org 0x4664
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:337      LDS16 RP0,[SP+4]
.org 0x4667
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:338      STXI16 [RP3+0],RP0
.org 0x466A
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:339      LDS16 RP0,[SP+2]
.org 0x466D
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:340      STXI16 [RP3+2],RP0
.org 0x4670
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:349      LDXI16 RP0,[RP3+0]
.org 0x4673
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:350      ST16 [g_parent_1046+0],RP0
.org 0x4677
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:351      LDXI16 RP0,[RP3+2]
.org 0x467A
    PUSH16 RP0 ; ahn8_fs_write.c:352      PUSH16 RP0
.org 0x467C
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:353      LDI16 RP0,g_oldname_1024
.org 0x4680
    PUSH16 RP0 ; ahn8_fs_write.c:354      PUSH16 RP0
.org 0x4682
    CALL 0x5792 ; ahn8_fs_write.c:355      CALL fn_name83_66
.org 0x4685
    ADJSP +4 ; ahn8_fs_write.c:356      ADJSP +4
.org 0x4687
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:357      STXI16 [RP3+4],RP0
.org 0x468A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:358      LDXI16 RP0,[RP3+4]
.org 0x468D
    OR R0,R1 ; ahn8_fs_write.c:359      OR R0,R1
.org 0x468F
    BEQ +6 ; ahn8_fs_write.c:360      BEQ L_46
.org 0x4691
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:362      LDXI16 RP0,[RP3+4]
.org 0x4694
    JMP 0x4C05 ; ahn8_fs_write.c:363      JMP L_37
.org 0x4697
    CALL 0x52E7 ; ahn8_fs_write.c:366      CALL fn_profile_65
.org 0x469A
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:367      STXI16 [RP3+4],RP0
.org 0x469D
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:368      LDXI16 RP0,[RP3+4]
.org 0x46A0
    OR R0,R1 ; ahn8_fs_write.c:369      OR R0,R1
.org 0x46A2
    BEQ +6 ; ahn8_fs_write.c:370      BEQ L_48
.org 0x46A4
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:372      LDXI16 RP0,[RP3+4]
.org 0x46A7
    JMP 0x4C05 ; ahn8_fs_write.c:373      JMP L_37
.org 0x46AA
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:375      LDI16 RP0,g_oldname_1024
.org 0x46AE
    PUSH16 RP0 ; ahn8_fs_write.c:376      PUSH16 RP0
.org 0x46B0
    CALL 0x5A7D ; ahn8_fs_write.c:377      CALL fn_find_67
.org 0x46B3
    ADJSP +2 ; ahn8_fs_write.c:378      ADJSP +2
.org 0x46B5
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:379      STXI16 [RP3+4],RP0
.org 0x46B8
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:380      LDXI16 RP0,[RP3+4]
.org 0x46BB
    OR R0,R1 ; ahn8_fs_write.c:381      OR R0,R1
.org 0x46BD
    BEQ +6 ; ahn8_fs_write.c:382      BEQ L_50
.org 0x46BF
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:384      LDXI16 RP0,[RP3+4]
.org 0x46C2
    JMP 0x4C05 ; ahn8_fs_write.c:385      JMP L_37
.org 0x46C5
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:388      LD16 RP0,[g_slot_1048]
.org 0x46C9
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:389      LDI16 RP1,0x0200
.org 0x46CD
    CMP16 RP0,RP1 ; ahn8_fs_write.c:390      CMP16 RP0,RP1
.org 0x46CF
    BNE +7 ; ahn8_fs_write.c:391      BNE L_52
.org 0x46D1
    LDI16 RP0,0x0107 ; ahn8_fs_write.c:393      LDI16 RP0,0x0107
.org 0x46D5
    JMP 0x4C05 ; ahn8_fs_write.c:394      JMP L_37
.org 0x46D8
    LD16 RP0,[0x9019] ; ahn8_fs_write.c:397      LD16 RP0,[g_associated_lfn_1052]
.org 0x46DC
    OR R0,R1 ; ahn8_fs_write.c:398      OR R0,R1
.org 0x46DE
    BNE +61 ; ahn8_fs_write.c:399      BNE L_58
.org 0x46E0
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:401      LDI16 RP0,g_directory_512
.org 0x46E4
    PUSH16 RP0 ; ahn8_fs_write.c:402      PUSH16 RP0
.org 0x46E6
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:403      LD16 RP0,[g_slot_1048]
.org 0x46EA
    LDI16 RP1,0x000B ; ahn8_fs_write.c:404      LDI16 RP1,0x000B
.org 0x46EE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:405      ADD16 RP0,RP1
.org 0x46F0
    MOV16 RP1,RP0 ; ahn8_fs_write.c:406      MOV16 RP1,RP0
.org 0x46F2
    POP16 RP0 ; ahn8_fs_write.c:407      POP16 RP0
.org 0x46F4
    ADD16 RP0,RP1 ; ahn8_fs_write.c:408      ADD16 RP0,RP1
.org 0x46F6
    LDX R0,[RP0] ; ahn8_fs_write.c:409      LDX R0,[RP0]
.org 0x46F8
    LDI R1,0x00 ; ahn8_fs_write.c:410      LDI R1,0
.org 0x46FB
    ANDI R0,0x1F ; ahn8_fs_write.c:411      ANDI R0,31
.org 0x46FE
    LDI R1,0x00 ; ahn8_fs_write.c:412      LDI R1,0
.org 0x4701
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:413      LDI16 RP1,0x0010
.org 0x4705
    CMP16 RP0,RP1 ; ahn8_fs_write.c:414      CMP16 RP0,RP1
.org 0x4707
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:415      LDI16 RP0,1
.org 0x470B
    BNE +4 ; ahn8_fs_write.c:416      BNE +4
.org 0x470D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:417      LDI16 RP0,0
.org 0x4711
    OR R0,R1 ; ahn8_fs_write.c:418      OR R0,R1
.org 0x4713
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:419      LDI16 RP0,0
.org 0x4717
    BEQ +2 ; ahn8_fs_write.c:420      BEQ +2
.org 0x4719
    INC16 RP0 ; ahn8_fs_write.c:421      INC16 RP0
.org 0x471B
    JR +4 ; ahn8_fs_write.c:422      JR L_59
.org 0x471D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:424      LDI16 RP0,1
.org 0x4721
    OR R0,R1 ; ahn8_fs_write.c:426      OR R0,R1
.org 0x4723
    BNE +35 ; ahn8_fs_write.c:427      BNE L_56
.org 0x4725
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:429      LDI16 RP0,g_directory_512
.org 0x4729
    PUSH16 RP0 ; ahn8_fs_write.c:430      PUSH16 RP0
.org 0x472B
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:431      LD16 RP0,[g_slot_1048]
.org 0x472F
    LDI16 RP1,0x0014 ; ahn8_fs_write.c:432      LDI16 RP1,0x0014
.org 0x4733
    ADD16 RP0,RP1 ; ahn8_fs_write.c:433      ADD16 RP0,RP1
.org 0x4735
    PUSH16 RP0 ; ahn8_fs_write.c:434      PUSH16 RP0
.org 0x4737
    CALL 0x4C8A ; ahn8_fs_write.c:435      CALL fn_w_58
.org 0x473A
    ADJSP +4 ; ahn8_fs_write.c:436      ADJSP +4
.org 0x473C
    OR R0,R1 ; ahn8_fs_write.c:437      OR R0,R1
.org 0x473E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:438      LDI16 RP0,0
.org 0x4742
    BEQ +2 ; ahn8_fs_write.c:439      BEQ +2
.org 0x4744
    INC16 RP0 ; ahn8_fs_write.c:440      INC16 RP0
.org 0x4746
    JR +4 ; ahn8_fs_write.c:441      JR L_57
.org 0x4748
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:443      LDI16 RP0,1
.org 0x474C
    OR R0,R1 ; ahn8_fs_write.c:445      OR R0,R1
.org 0x474E
    BEQ +7 ; ahn8_fs_write.c:446      BEQ L_54
.org 0x4750
    LDI16 RP0,0x010A ; ahn8_fs_write.c:448      LDI16 RP0,0x010A
.org 0x4754
    JMP 0x4C05 ; ahn8_fs_write.c:449      JMP L_37
.org 0x4757
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:452      LD16 RP0,[g_slot_1048]
.org 0x475B
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:453      STXI16 [RP3+8],RP0
.org 0x475E
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:454      LD16 RP0,[g_dir_cluster_1054]
.org 0x4762
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:455      STXI16 [RP3+10],RP0
.org 0x4765
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:456      LDI16 RP0,g_directory_512
.org 0x4769
    PUSH16 RP0 ; ahn8_fs_write.c:457      PUSH16 RP0
.org 0x476B
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:458      LDXI16 RP0,[RP3+8]
.org 0x476E
    LDI16 RP1,0x001A ; ahn8_fs_write.c:459      LDI16 RP1,0x001A
.org 0x4772
    ADD16 RP0,RP1 ; ahn8_fs_write.c:460      ADD16 RP0,RP1
.org 0x4774
    PUSH16 RP0 ; ahn8_fs_write.c:461      PUSH16 RP0
.org 0x4776
    CALL 0x4C8A ; ahn8_fs_write.c:462      CALL fn_w_58
.org 0x4779
    ADJSP +4 ; ahn8_fs_write.c:463      ADJSP +4
.org 0x477B
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:464      STXI16 [RP3+6],RP0
.org 0x477E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:466      LDXI16 RP0,[RP3+6]
.org 0x4781
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:467      LDI16 RP1,0x0003
.org 0x4785
    CMP16 RP0,RP1 ; ahn8_fs_write.c:468      CMP16 RP0,RP1
.org 0x4787
    BLO +30 ; ahn8_fs_write.c:469      BLO L_64
.org 0x4789
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:471      LDXI16 RP0,[RP3+6]
.org 0x478C
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:472      LDXI16 RP1,[RP3+0]
.org 0x478F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:473      CMP16 RP0,RP1
.org 0x4791
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:474      LDI16 RP0,1
.org 0x4795
    BEQ +4 ; ahn8_fs_write.c:475      BEQ +4
.org 0x4797
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:476      LDI16 RP0,0
.org 0x479B
    OR R0,R1 ; ahn8_fs_write.c:477      OR R0,R1
.org 0x479D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:478      LDI16 RP0,0
.org 0x47A1
    BEQ +2 ; ahn8_fs_write.c:479      BEQ +2
.org 0x47A3
    INC16 RP0 ; ahn8_fs_write.c:480      INC16 RP0
.org 0x47A5
    JR +4 ; ahn8_fs_write.c:481      JR L_65
.org 0x47A7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:483      LDI16 RP0,1
.org 0x47AB
    OR R0,R1 ; ahn8_fs_write.c:485      OR R0,R1
.org 0x47AD
    BNE +31 ; ahn8_fs_write.c:486      BNE L_62
.org 0x47AF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:488      LDXI16 RP0,[RP3+6]
.org 0x47B2
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:489      LDI16 RP1,0x1000
.org 0x47B6
    CMP16 RP0,RP1 ; ahn8_fs_write.c:490      CMP16 RP0,RP1
.org 0x47B8
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:491      LDI16 RP0,1
.org 0x47BC
    BHS +4 ; ahn8_fs_write.c:492      BHS +4
.org 0x47BE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:493      LDI16 RP0,0
.org 0x47C2
    OR R0,R1 ; ahn8_fs_write.c:494      OR R0,R1
.org 0x47C4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:495      LDI16 RP0,0
.org 0x47C8
    BEQ +2 ; ahn8_fs_write.c:496      BEQ +2
.org 0x47CA
    INC16 RP0 ; ahn8_fs_write.c:497      INC16 RP0
.org 0x47CC
    JR +4 ; ahn8_fs_write.c:498      JR L_63
.org 0x47CE
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:500      LDI16 RP0,1
.org 0x47D2
    OR R0,R1 ; ahn8_fs_write.c:502      OR R0,R1
.org 0x47D4
    BEQ +7 ; ahn8_fs_write.c:503      BEQ L_60
.org 0x47D6
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:505      LDI16 RP0,0x0102
.org 0x47DA
    JMP 0x4C05 ; ahn8_fs_write.c:506      JMP L_37
.org 0x47DD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:509      LDI16 RP0,0x0000
.org 0x47E1
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:510      ST16 [g_oldcount_1142+0],RP0
.org 0x47E5
    LD16 RP0,[0x9073] ; ahn8_fs_write.c:513      LD16 RP0,[g_oldcount_1142]
.org 0x47E9
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:514      LDI16 RP1,0x0008
.org 0x47ED
    CMP16 RP0,RP1 ; ahn8_fs_write.c:515      CMP16 RP0,RP1
.org 0x47EF
    BEQ +30 ; ahn8_fs_write.c:516      BEQ L_73
.org 0x47F1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:518      LDXI16 RP0,[RP3+6]
.org 0x47F4
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:519      LDXI16 RP1,[RP3+0]
.org 0x47F7
    CMP16 RP0,RP1 ; ahn8_fs_write.c:520      CMP16 RP0,RP1
.org 0x47F9
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:521      LDI16 RP0,1
.org 0x47FD
    BEQ +4 ; ahn8_fs_write.c:522      BEQ +4
.org 0x47FF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:523      LDI16 RP0,0
.org 0x4803
    OR R0,R1 ; ahn8_fs_write.c:524      OR R0,R1
.org 0x4805
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:525      LDI16 RP0,0
.org 0x4809
    BEQ +2 ; ahn8_fs_write.c:526      BEQ +2
.org 0x480B
    INC16 RP0 ; ahn8_fs_write.c:527      INC16 RP0
.org 0x480D
    JR +4 ; ahn8_fs_write.c:528      JR L_74
.org 0x480F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:530      LDI16 RP0,1
.org 0x4813
    OR R0,R1 ; ahn8_fs_write.c:532      OR R0,R1
.org 0x4815
    BEQ +7 ; ahn8_fs_write.c:533      BEQ L_71
.org 0x4817
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:535      LDI16 RP0,0x0102
.org 0x481B
    JMP 0x4C05 ; ahn8_fs_write.c:536      JMP L_37
.org 0x481E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:539      LDI16 RP0,0x0000
.org 0x4822
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:540      STXI16 [RP3+12],RP0
.org 0x4825
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:542      LDXI16 RP0,[RP3+12]
.org 0x4828
    LD16 RP1,[0x9073] ; ahn8_fs_write.c:543      LD16 RP1,[g_oldcount_1142]
.org 0x482C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:544      CMP16 RP0,RP1
.org 0x482E
    BHS +41 ; ahn8_fs_write.c:545      BHS L_78
.org 0x4830
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:547      LDI16 RP0,g_oldchain_1078
.org 0x4834
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:548      LDXI16 RP1,[RP3+12]
.org 0x4837
    ADD16 RP1,RP1 ; ahn8_fs_write.c:549      ADD16 RP1,RP1
.org 0x4839
    ADD16 RP0,RP1 ; ahn8_fs_write.c:550      ADD16 RP0,RP1
.org 0x483B
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:551      LDX16 RP0,[RP0]
.org 0x483D
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:552      LDXI16 RP1,[RP3+6]
.org 0x4840
    CMP16 RP0,RP1 ; ahn8_fs_write.c:553      CMP16 RP0,RP1
.org 0x4842
    BNE +7 ; ahn8_fs_write.c:554      BNE L_79
.org 0x4844
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:556      LDI16 RP0,0x0102
.org 0x4848
    JMP 0x4C05 ; ahn8_fs_write.c:557      JMP L_37
.org 0x484B
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:560      LDXI16 RP0,[RP3+12]
.org 0x484E
    MOV16 RP2,RP0 ; ahn8_fs_write.c:561      MOV16 RP2,RP0
.org 0x4850
    INC16 RP0 ; ahn8_fs_write.c:562      INC16 RP0
.org 0x4852
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:563      STXI16 [RP3+12],RP0
.org 0x4855
    MOV16 RP0,RP2 ; ahn8_fs_write.c:564      MOV16 RP0,RP2
.org 0x4857
    JR -52 ; ahn8_fs_write.c:565      JR L_76
.org 0x4859
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:569      LDXI16 RP0,[RP3+6]
.org 0x485C
    PUSH16 RP0 ; ahn8_fs_write.c:570      PUSH16 RP0
.org 0x485E
    LDI16 RP0,0x000E ; ahn8_fs_write.c:571      LDI16 RP0,14
.org 0x4862
    ADD16 RP0,RP3 ; ahn8_fs_write.c:572      ADD16 RP0,RP3
.org 0x4864
    PUSH16 RP0 ; ahn8_fs_write.c:573      PUSH16 RP0
.org 0x4866
    CALL 0x4DC1 ; ahn8_fs_write.c:574      CALL fn_fat_get_62
.org 0x4869
    ADJSP +4 ; ahn8_fs_write.c:575      ADJSP +4
.org 0x486B
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:576      STXI16 [RP3+4],RP0
.org 0x486E
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:577      LDXI16 RP0,[RP3+4]
.org 0x4871
    OR R0,R1 ; ahn8_fs_write.c:578      OR R0,R1
.org 0x4873
    BEQ +6 ; ahn8_fs_write.c:579      BEQ L_81
.org 0x4875
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:581      LDXI16 RP0,[RP3+4]
.org 0x4878
    JMP 0x4C05 ; ahn8_fs_write.c:582      JMP L_37
.org 0x487B
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:584      LDXI16 RP0,[RP3+14]
.org 0x487E
    OR R0,R1 ; ahn8_fs_write.c:585      OR R0,R1
.org 0x4880
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:586      LDI16 RP0,0
.org 0x4884
    BNE +2 ; ahn8_fs_write.c:587      BNE +2
.org 0x4886
    INC16 RP0 ; ahn8_fs_write.c:588      INC16 RP0
.org 0x4888
    OR R0,R1 ; ahn8_fs_write.c:589      OR R0,R1
.org 0x488A
    BEQ +7 ; ahn8_fs_write.c:590      BEQ L_83
.org 0x488C
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:592      LDI16 RP0,0x0102
.org 0x4890
    JMP 0x4C05 ; ahn8_fs_write.c:593      JMP L_37
.org 0x4893
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:596      LDI16 RP0,0x0460
.org 0x4897
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:597      LDXI16 RP1,[RP3+6]
.org 0x489A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:598      ADD16 RP0,RP1
.org 0x489C
    PUSH16 RP0 ; ahn8_fs_write.c:599      PUSH16 RP0
.org 0x489E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:600      LDI16 RP0,g_blockbuf_0
.org 0x48A2
    PUSH16 RP0 ; ahn8_fs_write.c:601      PUSH16 RP0
.org 0x48A4
    CALL 0x4C0C ; ahn8_fs_write.c:602      CALL fn_rd_56
.org 0x48A7
    ADJSP +4 ; ahn8_fs_write.c:603      ADJSP +4
.org 0x48A9
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:604      STXI16 [RP3+4],RP0
.org 0x48AC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:605      LDXI16 RP0,[RP3+4]
.org 0x48AF
    OR R0,R1 ; ahn8_fs_write.c:606      OR R0,R1
.org 0x48B1
    BEQ +6 ; ahn8_fs_write.c:607      BEQ L_85
.org 0x48B3
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:609      LDXI16 RP0,[RP3+4]
.org 0x48B6
    JMP 0x4C05 ; ahn8_fs_write.c:610      JMP L_37
.org 0x48B9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:613      LDI16 RP0,0x0000
.org 0x48BD
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:614      STXI16 [RP3+12],RP0
.org 0x48C0
    LD16 RP0,[0x9073] ; ahn8_fs_write.c:616      LD16 RP0,[g_oldcount_1142]
.org 0x48C4
    OR R0,R1 ; ahn8_fs_write.c:617      OR R0,R1
.org 0x48C6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:618      LDI16 RP0,0
.org 0x48CA
    BNE +2 ; ahn8_fs_write.c:619      BNE +2
.org 0x48CC
    INC16 RP0 ; ahn8_fs_write.c:620      INC16 RP0
.org 0x48CE
    OR R0,R1 ; ahn8_fs_write.c:621      OR R0,R1
.org 0x48D0
    BNE +3 ; ahn8_fs_write.c:622      BNE +3
.org 0x48D2
    JMP 0x4AEB ; ahn8_fs_write.c:623      JMP L_87
.org 0x48D5
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:625      LDI16 RP0,g_blockbuf_0
.org 0x48D9
    LDX R0,[RP0] ; ahn8_fs_write.c:626      LDX R0,[RP0]
.org 0x48DB
    LDI R1,0x00 ; ahn8_fs_write.c:627      LDI R1,0
.org 0x48DE
    LDI16 RP1,0x002E ; ahn8_fs_write.c:628      LDI16 RP1,0x002E
.org 0x48E2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:629      CMP16 RP0,RP1
.org 0x48E4
    BNE +39 ; ahn8_fs_write.c:630      BNE L_110
.org 0x48E6
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:632      LDI16 RP0,g_blockbuf_0
.org 0x48EA
    INC16 RP0 ; ahn8_fs_write.c:633      INC16 RP0
.org 0x48EC
    LDX R0,[RP0] ; ahn8_fs_write.c:634      LDX R0,[RP0]
.org 0x48EE
    LDI R1,0x00 ; ahn8_fs_write.c:635      LDI R1,0
.org 0x48F1
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:636      LDI16 RP1,0x0020
.org 0x48F5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:637      CMP16 RP0,RP1
.org 0x48F7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:638      LDI16 RP0,1
.org 0x48FB
    BNE +4 ; ahn8_fs_write.c:639      BNE +4
.org 0x48FD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:640      LDI16 RP0,0
.org 0x4901
    OR R0,R1 ; ahn8_fs_write.c:641      OR R0,R1
.org 0x4903
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:642      LDI16 RP0,0
.org 0x4907
    BEQ +2 ; ahn8_fs_write.c:643      BEQ +2
.org 0x4909
    INC16 RP0 ; ahn8_fs_write.c:644      INC16 RP0
.org 0x490B
    JR +4 ; ahn8_fs_write.c:645      JR L_111
.org 0x490D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:647      LDI16 RP0,1
.org 0x4911
    OR R0,R1 ; ahn8_fs_write.c:649      OR R0,R1
.org 0x4913
    BNE +43 ; ahn8_fs_write.c:650      BNE L_108
.org 0x4915
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:652      LDI16 RP0,g_blockbuf_0
.org 0x4919
    LDI16 RP1,0x000B ; ahn8_fs_write.c:653      LDI16 RP1,0x000B
.org 0x491D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:654      ADD16 RP0,RP1
.org 0x491F
    LDX R0,[RP0] ; ahn8_fs_write.c:655      LDX R0,[RP0]
.org 0x4921
    LDI R1,0x00 ; ahn8_fs_write.c:656      LDI R1,0
.org 0x4924
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:657      LDI16 RP1,0x0010
.org 0x4928
    CMP16 RP0,RP1 ; ahn8_fs_write.c:658      CMP16 RP0,RP1
.org 0x492A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:659      LDI16 RP0,1
.org 0x492E
    BNE +4 ; ahn8_fs_write.c:660      BNE +4
.org 0x4930
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:661      LDI16 RP0,0
.org 0x4934
    OR R0,R1 ; ahn8_fs_write.c:662      OR R0,R1
.org 0x4936
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:663      LDI16 RP0,0
.org 0x493A
    BEQ +2 ; ahn8_fs_write.c:664      BEQ +2
.org 0x493C
    INC16 RP0 ; ahn8_fs_write.c:665      INC16 RP0
.org 0x493E
    JR +4 ; ahn8_fs_write.c:666      JR L_109
.org 0x4940
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:668      LDI16 RP0,1
.org 0x4944
    OR R0,R1 ; ahn8_fs_write.c:670      OR R0,R1
.org 0x4946
    BNE +44 ; ahn8_fs_write.c:671      BNE L_106
.org 0x4948
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:673      LDI16 RP0,g_blockbuf_0
.org 0x494C
    PUSH16 RP0 ; ahn8_fs_write.c:674      PUSH16 RP0
.org 0x494E
    LDI16 RP0,0x001A ; ahn8_fs_write.c:675      LDI16 RP0,0x001A
.org 0x4952
    PUSH16 RP0 ; ahn8_fs_write.c:676      PUSH16 RP0
.org 0x4954
    CALL 0x4C8A ; ahn8_fs_write.c:677      CALL fn_w_58
.org 0x4957
    ADJSP +4 ; ahn8_fs_write.c:678      ADJSP +4
.org 0x4959
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:679      LDXI16 RP1,[RP3+6]
.org 0x495C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:680      CMP16 RP0,RP1
.org 0x495E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:681      LDI16 RP0,1
.org 0x4962
    BNE +4 ; ahn8_fs_write.c:682      BNE +4
.org 0x4964
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:683      LDI16 RP0,0
.org 0x4968
    OR R0,R1 ; ahn8_fs_write.c:684      OR R0,R1
.org 0x496A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:685      LDI16 RP0,0
.org 0x496E
    BEQ +2 ; ahn8_fs_write.c:686      BEQ +2
.org 0x4970
    INC16 RP0 ; ahn8_fs_write.c:687      INC16 RP0
.org 0x4972
    JR +4 ; ahn8_fs_write.c:688      JR L_107
.org 0x4974
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:690      LDI16 RP0,1
.org 0x4978
    OR R0,R1 ; ahn8_fs_write.c:692      OR R0,R1
.org 0x497A
    BNE +43 ; ahn8_fs_write.c:693      BNE L_104
.org 0x497C
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:696      LDI16 RP0,g_blockbuf_0
.org 0x4980
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:697      LDI16 RP1,0x0020
.org 0x4984
    ADD16 RP0,RP1 ; ahn8_fs_write.c:698      ADD16 RP0,RP1
.org 0x4986
    LDX R0,[RP0] ; ahn8_fs_write.c:699      LDX R0,[RP0]
.org 0x4988
    LDI R1,0x00 ; ahn8_fs_write.c:700      LDI R1,0
.org 0x498B
    LDI16 RP1,0x002E ; ahn8_fs_write.c:701      LDI16 RP1,0x002E
.org 0x498F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:702      CMP16 RP0,RP1
.org 0x4991
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:703      LDI16 RP0,1
.org 0x4995
    BNE +4 ; ahn8_fs_write.c:704      BNE +4
.org 0x4997
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:705      LDI16 RP0,0
.org 0x499B
    OR R0,R1 ; ahn8_fs_write.c:707      OR R0,R1
.org 0x499D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:708      LDI16 RP0,0
.org 0x49A1
    BEQ +2 ; ahn8_fs_write.c:709      BEQ +2
.org 0x49A3
    INC16 RP0 ; ahn8_fs_write.c:710      INC16 RP0
.org 0x49A5
    JR +4 ; ahn8_fs_write.c:711      JR L_105
.org 0x49A7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:713      LDI16 RP0,1
.org 0x49AB
    OR R0,R1 ; ahn8_fs_write.c:716      OR R0,R1
.org 0x49AD
    BNE +43 ; ahn8_fs_write.c:717      BNE L_102
.org 0x49AF
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:719      LDI16 RP0,g_blockbuf_0
.org 0x49B3
    LDI16 RP1,0x0021 ; ahn8_fs_write.c:720      LDI16 RP1,0x0021
.org 0x49B7
    ADD16 RP0,RP1 ; ahn8_fs_write.c:721      ADD16 RP0,RP1
.org 0x49B9
    LDX R0,[RP0] ; ahn8_fs_write.c:722      LDX R0,[RP0]
.org 0x49BB
    LDI R1,0x00 ; ahn8_fs_write.c:723      LDI R1,0
.org 0x49BE
    LDI16 RP1,0x002E ; ahn8_fs_write.c:724      LDI16 RP1,0x002E
.org 0x49C2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:725      CMP16 RP0,RP1
.org 0x49C4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:726      LDI16 RP0,1
.org 0x49C8
    BNE +4 ; ahn8_fs_write.c:727      BNE +4
.org 0x49CA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:728      LDI16 RP0,0
.org 0x49CE
    OR R0,R1 ; ahn8_fs_write.c:729      OR R0,R1
.org 0x49D0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:730      LDI16 RP0,0
.org 0x49D4
    BEQ +2 ; ahn8_fs_write.c:731      BEQ +2
.org 0x49D6
    INC16 RP0 ; ahn8_fs_write.c:732      INC16 RP0
.org 0x49D8
    JR +4 ; ahn8_fs_write.c:733      JR L_103
.org 0x49DA
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:735      LDI16 RP0,1
.org 0x49DE
    OR R0,R1 ; ahn8_fs_write.c:737      OR R0,R1
.org 0x49E0
    BNE +43 ; ahn8_fs_write.c:738      BNE L_100
.org 0x49E2
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:740      LDI16 RP0,g_blockbuf_0
.org 0x49E6
    LDI16 RP1,0x0022 ; ahn8_fs_write.c:741      LDI16 RP1,0x0022
.org 0x49EA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:742      ADD16 RP0,RP1
.org 0x49EC
    LDX R0,[RP0] ; ahn8_fs_write.c:743      LDX R0,[RP0]
.org 0x49EE
    LDI R1,0x00 ; ahn8_fs_write.c:744      LDI R1,0
.org 0x49F1
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:745      LDI16 RP1,0x0020
.org 0x49F5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:746      CMP16 RP0,RP1
.org 0x49F7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:747      LDI16 RP0,1
.org 0x49FB
    BNE +4 ; ahn8_fs_write.c:748      BNE +4
.org 0x49FD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:749      LDI16 RP0,0
.org 0x4A01
    OR R0,R1 ; ahn8_fs_write.c:750      OR R0,R1
.org 0x4A03
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:751      LDI16 RP0,0
.org 0x4A07
    BEQ +2 ; ahn8_fs_write.c:752      BEQ +2
.org 0x4A09
    INC16 RP0 ; ahn8_fs_write.c:753      INC16 RP0
.org 0x4A0B
    JR +4 ; ahn8_fs_write.c:754      JR L_101
.org 0x4A0D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:756      LDI16 RP0,1
.org 0x4A11
    OR R0,R1 ; ahn8_fs_write.c:758      OR R0,R1
.org 0x4A13
    BNE +43 ; ahn8_fs_write.c:759      BNE L_98
.org 0x4A15
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:761      LDI16 RP0,g_blockbuf_0
.org 0x4A19
    LDI16 RP1,0x002B ; ahn8_fs_write.c:762      LDI16 RP1,0x002B
.org 0x4A1D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:763      ADD16 RP0,RP1
.org 0x4A1F
    LDX R0,[RP0] ; ahn8_fs_write.c:764      LDX R0,[RP0]
.org 0x4A21
    LDI R1,0x00 ; ahn8_fs_write.c:765      LDI R1,0
.org 0x4A24
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:766      LDI16 RP1,0x0010
.org 0x4A28
    CMP16 RP0,RP1 ; ahn8_fs_write.c:767      CMP16 RP0,RP1
.org 0x4A2A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:768      LDI16 RP0,1
.org 0x4A2E
    BNE +4 ; ahn8_fs_write.c:769      BNE +4
.org 0x4A30
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:770      LDI16 RP0,0
.org 0x4A34
    OR R0,R1 ; ahn8_fs_write.c:771      OR R0,R1
.org 0x4A36
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:772      LDI16 RP0,0
.org 0x4A3A
    BEQ +2 ; ahn8_fs_write.c:773      BEQ +2
.org 0x4A3C
    INC16 RP0 ; ahn8_fs_write.c:774      INC16 RP0
.org 0x4A3E
    JR +4 ; ahn8_fs_write.c:775      JR L_99
.org 0x4A40
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:777      LDI16 RP0,1
.org 0x4A44
    OR R0,R1 ; ahn8_fs_write.c:779      OR R0,R1
.org 0x4A46
    BNE +67 ; ahn8_fs_write.c:780      BNE L_96
.org 0x4A48
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:783      LDI16 RP0,g_blockbuf_0
.org 0x4A4C
    PUSH16 RP0 ; ahn8_fs_write.c:784      PUSH16 RP0
.org 0x4A4E
    LDI16 RP0,0x003A ; ahn8_fs_write.c:785      LDI16 RP0,0x003A
.org 0x4A52
    PUSH16 RP0 ; ahn8_fs_write.c:786      PUSH16 RP0
.org 0x4A54
    CALL 0x4C8A ; ahn8_fs_write.c:787      CALL fn_w_58
.org 0x4A57
    ADJSP +4 ; ahn8_fs_write.c:788      ADJSP +4
.org 0x4A59
    PUSH16 RP0 ; ahn8_fs_write.c:789      PUSH16 RP0
.org 0x4A5B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:790      LDXI16 RP0,[RP3+0]
.org 0x4A5E
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:791      LDI16 RP1,0x0002
.org 0x4A62
    CMP16 RP0,RP1 ; ahn8_fs_write.c:792      CMP16 RP0,RP1
.org 0x4A64
    BNE +6 ; ahn8_fs_write.c:793      BNE L_112
.org 0x4A66
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:795      LDI16 RP0,0x0000
.org 0x4A6A
    JR +3 ; ahn8_fs_write.c:796      JR L_113
.org 0x4A6C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:798      LDXI16 RP0,[RP3+0]
.org 0x4A6F
    MOV16 RP1,RP0 ; ahn8_fs_write.c:800      MOV16 RP1,RP0
.org 0x4A71
    POP16 RP0 ; ahn8_fs_write.c:801      POP16 RP0
.org 0x4A73
    CMP16 RP0,RP1 ; ahn8_fs_write.c:802      CMP16 RP0,RP1
.org 0x4A75
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:803      LDI16 RP0,1
.org 0x4A79
    BNE +4 ; ahn8_fs_write.c:804      BNE +4
.org 0x4A7B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:805      LDI16 RP0,0
.org 0x4A7F
    OR R0,R1 ; ahn8_fs_write.c:807      OR R0,R1
.org 0x4A81
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:808      LDI16 RP0,0
.org 0x4A85
    BEQ +2 ; ahn8_fs_write.c:809      BEQ +2
.org 0x4A87
    INC16 RP0 ; ahn8_fs_write.c:810      INC16 RP0
.org 0x4A89
    JR +4 ; ahn8_fs_write.c:811      JR L_97
.org 0x4A8B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:813      LDI16 RP0,1
.org 0x4A8F
    OR R0,R1 ; ahn8_fs_write.c:816      OR R0,R1
.org 0x4A91
    BNE +29 ; ahn8_fs_write.c:817      BNE L_94
.org 0x4A93
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:819      LDI16 RP0,g_blockbuf_0
.org 0x4A97
    PUSH16 RP0 ; ahn8_fs_write.c:820      PUSH16 RP0
.org 0x4A99
    LDI16 RP0,0x0014 ; ahn8_fs_write.c:821      LDI16 RP0,0x0014
.org 0x4A9D
    PUSH16 RP0 ; ahn8_fs_write.c:822      PUSH16 RP0
.org 0x4A9F
    CALL 0x4C8A ; ahn8_fs_write.c:823      CALL fn_w_58
.org 0x4AA2
    ADJSP +4 ; ahn8_fs_write.c:824      ADJSP +4
.org 0x4AA4
    OR R0,R1 ; ahn8_fs_write.c:825      OR R0,R1
.org 0x4AA6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:826      LDI16 RP0,0
.org 0x4AAA
    BEQ +2 ; ahn8_fs_write.c:827      BEQ +2
.org 0x4AAC
    INC16 RP0 ; ahn8_fs_write.c:828      INC16 RP0
.org 0x4AAE
    JR +4 ; ahn8_fs_write.c:829      JR L_95
.org 0x4AB0
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:831      LDI16 RP0,1
.org 0x4AB4
    OR R0,R1 ; ahn8_fs_write.c:833      OR R0,R1
.org 0x4AB6
    BNE +29 ; ahn8_fs_write.c:834      BNE L_92
.org 0x4AB8
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:836      LDI16 RP0,g_blockbuf_0
.org 0x4ABC
    PUSH16 RP0 ; ahn8_fs_write.c:837      PUSH16 RP0
.org 0x4ABE
    LDI16 RP0,0x0034 ; ahn8_fs_write.c:838      LDI16 RP0,0x0034
.org 0x4AC2
    PUSH16 RP0 ; ahn8_fs_write.c:839      PUSH16 RP0
.org 0x4AC4
    CALL 0x4C8A ; ahn8_fs_write.c:840      CALL fn_w_58
.org 0x4AC7
    ADJSP +4 ; ahn8_fs_write.c:841      ADJSP +4
.org 0x4AC9
    OR R0,R1 ; ahn8_fs_write.c:842      OR R0,R1
.org 0x4ACB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:843      LDI16 RP0,0
.org 0x4ACF
    BEQ +2 ; ahn8_fs_write.c:844      BEQ +2
.org 0x4AD1
    INC16 RP0 ; ahn8_fs_write.c:845      INC16 RP0
.org 0x4AD3
    JR +4 ; ahn8_fs_write.c:846      JR L_93
.org 0x4AD5
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:848      LDI16 RP0,1
.org 0x4AD9
    OR R0,R1 ; ahn8_fs_write.c:851      OR R0,R1
.org 0x4ADB
    BEQ +7 ; ahn8_fs_write.c:852      BEQ L_90
.org 0x4ADD
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:855      LDI16 RP0,0x0102
.org 0x4AE1
    JMP 0x4C05 ; ahn8_fs_write.c:856      JMP L_37
.org 0x4AE4
    LDI16 RP0,0x0040 ; ahn8_fs_write.c:859      LDI16 RP0,0x0040
.org 0x4AE8
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:860      STXI16 [RP3+12],RP0
.org 0x4AEB
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:865      LDXI16 RP0,[RP3+12]
.org 0x4AEE
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:866      LDI16 RP1,0x0200
.org 0x4AF2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:867      CMP16 RP0,RP1
.org 0x4AF4
    BHS +89 ; ahn8_fs_write.c:868      BHS L_117
.org 0x4AF6
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:870      LDI16 RP0,g_blockbuf_0
.org 0x4AFA
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:871      LDXI16 RP1,[RP3+12]
.org 0x4AFD
    ADD16 RP0,RP1 ; ahn8_fs_write.c:872      ADD16 RP0,RP1
.org 0x4AFF
    LDX R0,[RP0] ; ahn8_fs_write.c:873      LDX R0,[RP0]
.org 0x4B01
    LDI R1,0x00 ; ahn8_fs_write.c:874      LDI R1,0
.org 0x4B04
    OR R0,R1 ; ahn8_fs_write.c:875      OR R0,R1
.org 0x4B06
    BEQ +42 ; ahn8_fs_write.c:876      BEQ L_120
.org 0x4B08
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:878      LDI16 RP0,g_blockbuf_0
.org 0x4B0C
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:879      LDXI16 RP1,[RP3+12]
.org 0x4B0F
    ADD16 RP0,RP1 ; ahn8_fs_write.c:880      ADD16 RP0,RP1
.org 0x4B11
    LDX R0,[RP0] ; ahn8_fs_write.c:881      LDX R0,[RP0]
.org 0x4B13
    LDI R1,0x00 ; ahn8_fs_write.c:882      LDI R1,0
.org 0x4B16
    LDI16 RP1,0x00E5 ; ahn8_fs_write.c:883      LDI16 RP1,0x00E5
.org 0x4B1A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:884      CMP16 RP0,RP1
.org 0x4B1C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:885      LDI16 RP0,1
.org 0x4B20
    BNE +4 ; ahn8_fs_write.c:886      BNE +4
.org 0x4B22
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:887      LDI16 RP0,0
.org 0x4B26
    OR R0,R1 ; ahn8_fs_write.c:888      OR R0,R1
.org 0x4B28
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:889      LDI16 RP0,0
.org 0x4B2C
    BEQ +2 ; ahn8_fs_write.c:890      BEQ +2
.org 0x4B2E
    INC16 RP0 ; ahn8_fs_write.c:891      INC16 RP0
.org 0x4B30
    JR +4 ; ahn8_fs_write.c:892      JR L_121
.org 0x4B32
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:894      LDI16 RP0,0
.org 0x4B36
    OR R0,R1 ; ahn8_fs_write.c:896      OR R0,R1
.org 0x4B38
    BEQ +7 ; ahn8_fs_write.c:897      BEQ L_118
.org 0x4B3A
    LDI16 RP0,0x010B ; ahn8_fs_write.c:899      LDI16 RP0,0x010B
.org 0x4B3E
    JMP 0x4C05 ; ahn8_fs_write.c:900      JMP L_37
.org 0x4B41
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:903      LDXI16 RP0,[RP3+12]
.org 0x4B44
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:904      LDI16 RP1,0x0020
.org 0x4B48
    ADD16 RP0,RP1 ; ahn8_fs_write.c:905      ADD16 RP0,RP1
.org 0x4B4A
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:906      STXI16 [RP3+12],RP0
.org 0x4B4D
    JR -100 ; ahn8_fs_write.c:907      JR L_115
.org 0x4B4F
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:911      LDI16 RP0,g_oldchain_1078
.org 0x4B53
    PUSH16 RP0 ; ahn8_fs_write.c:912      PUSH16 RP0
.org 0x4B55
    LD16 RP0,[0x9073] ; ahn8_fs_write.c:913      LD16 RP0,[g_oldcount_1142]
.org 0x4B59
    MOV16 RP2,RP0 ; ahn8_fs_write.c:914      MOV16 RP2,RP0
.org 0x4B5B
    INC16 RP0 ; ahn8_fs_write.c:915      INC16 RP0
.org 0x4B5D
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:916      ST16 [g_oldcount_1142+0],RP0
.org 0x4B61
    MOV16 RP0,RP2 ; ahn8_fs_write.c:917      MOV16 RP0,RP2
.org 0x4B63
    MOV16 RP1,RP0 ; ahn8_fs_write.c:918      MOV16 RP1,RP0
.org 0x4B65
    POP16 RP0 ; ahn8_fs_write.c:919      POP16 RP0
.org 0x4B67
    ADD16 RP1,RP1 ; ahn8_fs_write.c:920      ADD16 RP1,RP1
.org 0x4B69
    ADD16 RP0,RP1 ; ahn8_fs_write.c:921      ADD16 RP0,RP1
.org 0x4B6B
    PUSH16 RP0 ; ahn8_fs_write.c:922      PUSH16 RP0
.org 0x4B6D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:923      LDXI16 RP0,[RP3+6]
.org 0x4B70
    POP16 RP1 ; ahn8_fs_write.c:924      POP16 RP1
.org 0x4B72
    STX16 [RP1],RP0 ; ahn8_fs_write.c:925      STX16 [RP1],RP0
.org 0x4B74
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:927      LDXI16 RP0,[RP3+14]
.org 0x4B77
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:928      LDI16 RP1,0xFFFF
.org 0x4B7B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:929      CMP16 RP0,RP1
.org 0x4B7D
    BNE +2 ; ahn8_fs_write.c:930      BNE L_122
.org 0x4B7F
    JR +9 ; ahn8_fs_write.c:932      JR L_69
.org 0x4B81
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:935      LDXI16 RP0,[RP3+14]
.org 0x4B84
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:936      STXI16 [RP3+6],RP0
.org 0x4B87
    JMP 0x47E5 ; ahn8_fs_write.c:940      JMP L_67
.org 0x4B8A
    CALL 0x5104 ; ahn8_fs_write.c:944      CALL fn_unknown_counts_64
.org 0x4B8D
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:945      STXI16 [RP3+4],RP0
.org 0x4B90
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:946      LDXI16 RP0,[RP3+4]
.org 0x4B93
    OR R0,R1 ; ahn8_fs_write.c:947      OR R0,R1
.org 0x4B95
    BEQ +5 ; ahn8_fs_write.c:948      BEQ L_124
.org 0x4B97
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:950      LDXI16 RP0,[RP3+4]
.org 0x4B9A
    JR +105 ; ahn8_fs_write.c:951      JR L_37
.org 0x4B9C
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:954      LDI16 RP0,0x0460
.org 0x4BA0
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:955      LDXI16 RP1,[RP3+10]
.org 0x4BA3
    ADD16 RP0,RP1 ; ahn8_fs_write.c:956      ADD16 RP0,RP1
.org 0x4BA5
    PUSH16 RP0 ; ahn8_fs_write.c:957      PUSH16 RP0
.org 0x4BA7
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:958      LDI16 RP0,g_directory_512
.org 0x4BAB
    PUSH16 RP0 ; ahn8_fs_write.c:959      PUSH16 RP0
.org 0x4BAD
    CALL 0x4C0C ; ahn8_fs_write.c:960      CALL fn_rd_56
.org 0x4BB0
    ADJSP +4 ; ahn8_fs_write.c:961      ADJSP +4
.org 0x4BB2
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:962      STXI16 [RP3+4],RP0
.org 0x4BB5
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:963      LDXI16 RP0,[RP3+4]
.org 0x4BB8
    OR R0,R1 ; ahn8_fs_write.c:964      OR R0,R1
.org 0x4BBA
    BEQ +5 ; ahn8_fs_write.c:965      BEQ L_126
.org 0x4BBC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:967      LDXI16 RP0,[RP3+4]
.org 0x4BBF
    JR +68 ; ahn8_fs_write.c:968      JR L_37
.org 0x4BC1
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:971      LDI16 RP0,g_directory_512
.org 0x4BC5
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:972      LDXI16 RP1,[RP3+8]
.org 0x4BC8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:973      ADD16 RP0,RP1
.org 0x4BCA
    PUSH16 RP0 ; ahn8_fs_write.c:974      PUSH16 RP0
.org 0x4BCC
    LDI16 RP0,0x00E5 ; ahn8_fs_write.c:975      LDI16 RP0,0x00E5
.org 0x4BD0
    LDI R1,0x00 ; ahn8_fs_write.c:976      LDI R1,0
.org 0x4BD3
    POP16 RP1 ; ahn8_fs_write.c:977      POP16 RP1
.org 0x4BD5
    STX [RP1],R0 ; ahn8_fs_write.c:978      STX [RP1],R0
.org 0x4BD7
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:979      LDI16 RP0,0x0460
.org 0x4BDB
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:980      LDXI16 RP1,[RP3+10]
.org 0x4BDE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:981      ADD16 RP0,RP1
.org 0x4BE0
    PUSH16 RP0 ; ahn8_fs_write.c:982      PUSH16 RP0
.org 0x4BE2
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:983      LDI16 RP0,g_directory_512
.org 0x4BE6
    PUSH16 RP0 ; ahn8_fs_write.c:984      PUSH16 RP0
.org 0x4BE8
    CALL 0x4C4B ; ahn8_fs_write.c:985      CALL fn_wr_57
.org 0x4BEB
    ADJSP +4 ; ahn8_fs_write.c:986      ADJSP +4
.org 0x4BED
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:987      STXI16 [RP3+4],RP0
.org 0x4BF0
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:988      LDXI16 RP0,[RP3+4]
.org 0x4BF3
    OR R0,R1 ; ahn8_fs_write.c:989      OR R0,R1
.org 0x4BF5
    BEQ +5 ; ahn8_fs_write.c:990      BEQ L_128
.org 0x4BF7
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:992      LDXI16 RP0,[RP3+4]
.org 0x4BFA
    JR +9 ; ahn8_fs_write.c:993      JR L_37
.org 0x4BFC
    CALL 0x61DF ; ahn8_fs_write.c:996      CALL fn_release_old_71
.org 0x4BFF
    JR +4 ; ahn8_fs_write.c:997      JR L_37
.org 0x4C01
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:999      LDI16 RP0,0
.org 0x4C05
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:1001      LDI16 RP1,16
.org 0x4C09
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1002      ADD16 RP3,RP1
.org 0x4C0B
    RET ; ahn8_fs_write.c:1003      RET
.org 0x4C0C
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1007      LDI16 RP1,12
.org 0x4C10
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1008      SUB16 RP3,RP1
.org 0x4C12
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1009      LDI16 RP1,0xA000
.org 0x4C16
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1010      CMP16 RP3,RP1
.org 0x4C18
    BHS +3 ; ahn8_fs_write.c:1011      BHS +3
.org 0x4C1A
    JMP 0x6B0C ; ahn8_fs_write.c:1012      JMP __frame_fault
.org 0x4C1D
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1013      LDS16 RP0,[SP+4]
.org 0x4C20
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1014      STXI16 [RP3+0],RP0
.org 0x4C23
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1015      LDS16 RP0,[SP+2]
.org 0x4C26
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1016      STXI16 [RP3+2],RP0
.org 0x4C29
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1018      LDXI16 RP0,[RP3+0]
.org 0x4C2C
    PUSH16 RP0 ; ahn8_fs_write.c:1019      PUSH16 RP0
.org 0x4C2E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1020      LDI16 RP0,0x0000
.org 0x4C32
    PUSH16 RP0 ; ahn8_fs_write.c:1021      PUSH16 RP0
.org 0x4C34
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1022      LDXI16 RP0,[RP3+2]
.org 0x4C37
    PUSH16 RP0 ; ahn8_fs_write.c:1023      PUSH16 RP0
.org 0x4C39
    CALL 0x0FA6 ; ahn8_fs_write.c:1024      CALL c_61686E385F73645F72656164
.org 0x4C3C
    ADJSP +6 ; ahn8_fs_write.c:1025      ADJSP +6
.org 0x4C3E
    JR +4 ; ahn8_fs_write.c:1026      JR L_130
.org 0x4C40
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1028      LDI16 RP0,0
.org 0x4C44
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1030      LDI16 RP1,12
.org 0x4C48
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1031      ADD16 RP3,RP1
.org 0x4C4A
    RET ; ahn8_fs_write.c:1032      RET
.org 0x4C4B
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1036      LDI16 RP1,12
.org 0x4C4F
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1037      SUB16 RP3,RP1
.org 0x4C51
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1038      LDI16 RP1,0xA000
.org 0x4C55
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1039      CMP16 RP3,RP1
.org 0x4C57
    BHS +3 ; ahn8_fs_write.c:1040      BHS +3
.org 0x4C59
    JMP 0x6B0C ; ahn8_fs_write.c:1041      JMP __frame_fault
.org 0x4C5C
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1042      LDS16 RP0,[SP+4]
.org 0x4C5F
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1043      STXI16 [RP3+0],RP0
.org 0x4C62
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1044      LDS16 RP0,[SP+2]
.org 0x4C65
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1045      STXI16 [RP3+2],RP0
.org 0x4C68
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1047      LDXI16 RP0,[RP3+0]
.org 0x4C6B
    PUSH16 RP0 ; ahn8_fs_write.c:1048      PUSH16 RP0
.org 0x4C6D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1049      LDI16 RP0,0x0000
.org 0x4C71
    PUSH16 RP0 ; ahn8_fs_write.c:1050      PUSH16 RP0
.org 0x4C73
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1051      LDXI16 RP0,[RP3+2]
.org 0x4C76
    PUSH16 RP0 ; ahn8_fs_write.c:1052      PUSH16 RP0
.org 0x4C78
    CALL 0x0FA9 ; ahn8_fs_write.c:1053      CALL c_61686E385F73645F7772697465
.org 0x4C7B
    ADJSP +6 ; ahn8_fs_write.c:1054      ADJSP +6
.org 0x4C7D
    JR +4 ; ahn8_fs_write.c:1055      JR L_133
.org 0x4C7F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1057      LDI16 RP0,0
.org 0x4C83
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1059      LDI16 RP1,12
.org 0x4C87
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1060      ADD16 RP3,RP1
.org 0x4C89
    RET ; ahn8_fs_write.c:1061      RET
.org 0x4C8A
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1065      LDI16 RP1,10
.org 0x4C8E
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1066      SUB16 RP3,RP1
.org 0x4C90
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1067      LDI16 RP1,0xA000
.org 0x4C94
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1068      CMP16 RP3,RP1
.org 0x4C96
    BHS +3 ; ahn8_fs_write.c:1069      BHS +3
.org 0x4C98
    JMP 0x6B0C ; ahn8_fs_write.c:1070      JMP __frame_fault
.org 0x4C9B
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1071      LDS16 RP0,[SP+4]
.org 0x4C9E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1072      STXI16 [RP3+0],RP0
.org 0x4CA1
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1073      LDS16 RP0,[SP+2]
.org 0x4CA4
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1074      STXI16 [RP3+2],RP0
.org 0x4CA7
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1076      LDXI16 RP0,[RP3+0]
.org 0x4CAA
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:1077      LDXI16 RP1,[RP3+2]
.org 0x4CAD
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1078      ADD16 RP0,RP1
.org 0x4CAF
    LDX R0,[RP0] ; ahn8_fs_write.c:1079      LDX R0,[RP0]
.org 0x4CB1
    LDI R1,0x00 ; ahn8_fs_write.c:1080      LDI R1,0
.org 0x4CB4
    PUSH16 RP0 ; ahn8_fs_write.c:1081      PUSH16 RP0
.org 0x4CB6
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1082      LDXI16 RP0,[RP3+0]
.org 0x4CB9
    PUSH16 RP0 ; ahn8_fs_write.c:1083      PUSH16 RP0
.org 0x4CBB
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1084      LDXI16 RP0,[RP3+2]
.org 0x4CBE
    INC16 RP0 ; ahn8_fs_write.c:1085      INC16 RP0
.org 0x4CC0
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1086      MOV16 RP1,RP0
.org 0x4CC2
    POP16 RP0 ; ahn8_fs_write.c:1087      POP16 RP0
.org 0x4CC4
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1088      ADD16 RP0,RP1
.org 0x4CC6
    LDX R0,[RP0] ; ahn8_fs_write.c:1089      LDX R0,[RP0]
.org 0x4CC8
    LDI R1,0x00 ; ahn8_fs_write.c:1090      LDI R1,0
.org 0x4CCB
    MOV R1,R0 ; ahn8_fs_write.c:1091      MOV R1,R0
.org 0x4CCD
    LDI R0,0x00 ; ahn8_fs_write.c:1092      LDI R0,0
.org 0x4CD0
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1093      MOV16 RP1,RP0
.org 0x4CD2
    POP16 RP0 ; ahn8_fs_write.c:1094      POP16 RP0
.org 0x4CD4
    OR R0,R2 ; ahn8_fs_write.c:1095      OR R0,R2
.org 0x4CD6
    OR R1,R3 ; ahn8_fs_write.c:1096      OR R1,R3
.org 0x4CD8
    JR +4 ; ahn8_fs_write.c:1097      JR L_136
.org 0x4CDA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1099      LDI16 RP0,0
.org 0x4CDE
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1101      LDI16 RP1,10
.org 0x4CE2
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1102      ADD16 RP3,RP1
.org 0x4CE4
    RET ; ahn8_fs_write.c:1103      RET
.org 0x4CE5
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1107      LDI16 RP1,8
.org 0x4CE9
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1108      SUB16 RP3,RP1
.org 0x4CEB
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1109      LDI16 RP1,0xA000
.org 0x4CEF
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1110      CMP16 RP3,RP1
.org 0x4CF1
    BHS +3 ; ahn8_fs_write.c:1111      BHS +3
.org 0x4CF3
    JMP 0x6B0C ; ahn8_fs_write.c:1112      JMP __frame_fault
.org 0x4CF6
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:1113      LDS16 RP0,[SP+6]
.org 0x4CF9
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1114      STXI16 [RP3+0],RP0
.org 0x4CFC
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1115      LDS16 RP0,[SP+4]
.org 0x4CFF
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1116      STXI16 [RP3+2],RP0
.org 0x4D02
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1117      LDS16 RP0,[SP+2]
.org 0x4D05
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1118      STXI16 [RP3+4],RP0
.org 0x4D08
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1120      LDXI16 RP0,[RP3+0]
.org 0x4D0B
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:1121      LDXI16 RP1,[RP3+2]
.org 0x4D0E
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1122      ADD16 RP0,RP1
.org 0x4D10
    PUSH16 RP0 ; ahn8_fs_write.c:1123      PUSH16 RP0
.org 0x4D12
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1124      LDXI16 RP0,[RP3+4]
.org 0x4D15
    LDI R1,0x00 ; ahn8_fs_write.c:1125      LDI R1,0
.org 0x4D18
    LDI R1,0x00 ; ahn8_fs_write.c:1126      LDI R1,0
.org 0x4D1B
    POP16 RP1 ; ahn8_fs_write.c:1127      POP16 RP1
.org 0x4D1D
    STX [RP1],R0 ; ahn8_fs_write.c:1128      STX [RP1],R0
.org 0x4D1F
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1129      LDXI16 RP0,[RP3+0]
.org 0x4D22
    PUSH16 RP0 ; ahn8_fs_write.c:1130      PUSH16 RP0
.org 0x4D24
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1131      LDXI16 RP0,[RP3+2]
.org 0x4D27
    INC16 RP0 ; ahn8_fs_write.c:1132      INC16 RP0
.org 0x4D29
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1133      MOV16 RP1,RP0
.org 0x4D2B
    POP16 RP0 ; ahn8_fs_write.c:1134      POP16 RP0
.org 0x4D2D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1135      ADD16 RP0,RP1
.org 0x4D2F
    PUSH16 RP0 ; ahn8_fs_write.c:1136      PUSH16 RP0
.org 0x4D31
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1137      LDXI16 RP0,[RP3+4]
.org 0x4D34
    MOV R0,R1 ; ahn8_fs_write.c:1138      MOV R0,R1
.org 0x4D36
    LDI R1,0x00 ; ahn8_fs_write.c:1139      LDI R1,0
.org 0x4D39
    LDI R1,0x00 ; ahn8_fs_write.c:1140      LDI R1,0
.org 0x4D3C
    LDI R1,0x00 ; ahn8_fs_write.c:1141      LDI R1,0
.org 0x4D3F
    POP16 RP1 ; ahn8_fs_write.c:1142      POP16 RP1
.org 0x4D41
    STX [RP1],R0 ; ahn8_fs_write.c:1143      STX [RP1],R0
.org 0x4D43
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1145      LDI16 RP0,0
.org 0x4D47
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1147      LDI16 RP1,8
.org 0x4D4B
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1148      ADD16 RP3,RP1
.org 0x4D4D
    RET ; ahn8_fs_write.c:1149      RET
.org 0x4D4E
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1153      LDI16 RP1,8
.org 0x4D52
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1154      SUB16 RP3,RP1
.org 0x4D54
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1155      LDI16 RP1,0xA000
.org 0x4D58
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1156      CMP16 RP3,RP1
.org 0x4D5A
    BHS +3 ; ahn8_fs_write.c:1157      BHS +3
.org 0x4D5C
    JMP 0x6B0C ; ahn8_fs_write.c:1158      JMP __frame_fault
.org 0x4D5F
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1159      LDS16 RP0,[SP+2]
.org 0x4D62
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1160      STXI16 [RP3+0],RP0
.org 0x4D65
    LDI16 RP0,0x0060 ; ahn8_fs_write.c:1162      LDI16 RP0,0x0060
.org 0x4D69
    PUSH16 RP0 ; ahn8_fs_write.c:1163      PUSH16 RP0
.org 0x4D6B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1164      LDXI16 RP0,[RP3+0]
.org 0x4D6E
    LDI R2,0x07 ; ahn8_fs_write.c:1165      LDI R2,7
.org 0x4D71
    SHR R1 ; ahn8_fs_write.c:1167      SHR R1
.org 0x4D73
    RCR R0 ; ahn8_fs_write.c:1168      RCR R0
.org 0x4D75
    DEC R2 ; ahn8_fs_write.c:1169      DEC R2
.org 0x4D77
    BNE -8 ; ahn8_fs_write.c:1170      BNE L_145
.org 0x4D79
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1171      MOV16 RP1,RP0
.org 0x4D7B
    POP16 RP0 ; ahn8_fs_write.c:1172      POP16 RP0
.org 0x4D7D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1173      ADD16 RP0,RP1
.org 0x4D7F
    JR +4 ; ahn8_fs_write.c:1174      JR L_142
.org 0x4D81
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1176      LDI16 RP0,0
.org 0x4D85
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1178      LDI16 RP1,8
.org 0x4D89
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1179      ADD16 RP3,RP1
.org 0x4D8B
    RET ; ahn8_fs_write.c:1180      RET
.org 0x4D8C
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1184      LDI16 RP1,8
.org 0x4D90
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1185      SUB16 RP3,RP1
.org 0x4D92
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1186      LDI16 RP1,0xA000
.org 0x4D96
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1187      CMP16 RP3,RP1
.org 0x4D98
    BHS +3 ; ahn8_fs_write.c:1188      BHS +3
.org 0x4D9A
    JMP 0x6B0C ; ahn8_fs_write.c:1189      JMP __frame_fault
.org 0x4D9D
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1190      LDS16 RP0,[SP+2]
.org 0x4DA0
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1191      STXI16 [RP3+0],RP0
.org 0x4DA3
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1193      LDXI16 RP0,[RP3+0]
.org 0x4DA6
    ANDI R0,0x7F ; ahn8_fs_write.c:1194      ANDI R0,127
.org 0x4DA9
    LDI R1,0x00 ; ahn8_fs_write.c:1195      LDI R1,0
.org 0x4DAC
    SHL R0 ; ahn8_fs_write.c:1196      SHL R0
.org 0x4DAE
    RCL R1 ; ahn8_fs_write.c:1197      RCL R1
.org 0x4DB0
    SHL R0 ; ahn8_fs_write.c:1198      SHL R0
.org 0x4DB2
    RCL R1 ; ahn8_fs_write.c:1199      RCL R1
.org 0x4DB4
    JR +4 ; ahn8_fs_write.c:1200      JR L_146
.org 0x4DB6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1202      LDI16 RP0,0
.org 0x4DBA
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1204      LDI16 RP1,8
.org 0x4DBE
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1205      ADD16 RP3,RP1
.org 0x4DC0
    RET ; ahn8_fs_write.c:1206      RET
.org 0x4DC1
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1210      LDI16 RP1,14
.org 0x4DC5
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1211      SUB16 RP3,RP1
.org 0x4DC7
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1212      LDI16 RP1,0xA000
.org 0x4DCB
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1213      CMP16 RP3,RP1
.org 0x4DCD
    BHS +3 ; ahn8_fs_write.c:1214      BHS +3
.org 0x4DCF
    JMP 0x6B0C ; ahn8_fs_write.c:1215      JMP __frame_fault
.org 0x4DD2
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1216      LDS16 RP0,[SP+4]
.org 0x4DD5
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1217      STXI16 [RP3+0],RP0
.org 0x4DD8
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1218      LDS16 RP0,[SP+2]
.org 0x4DDB
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1219      STXI16 [RP3+2],RP0
.org 0x4DDE
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1227      LDXI16 RP0,[RP3+0]
.org 0x4DE1
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:1228      LDI16 RP1,0x0002
.org 0x4DE5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1229      CMP16 RP0,RP1
.org 0x4DE7
    BLO +31 ; ahn8_fs_write.c:1230      BLO L_159
.org 0x4DE9
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1232      LDXI16 RP0,[RP3+0]
.org 0x4DEC
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:1233      LDI16 RP1,0x1000
.org 0x4DF0
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1234      CMP16 RP0,RP1
.org 0x4DF2
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1235      LDI16 RP0,1
.org 0x4DF6
    BHS +4 ; ahn8_fs_write.c:1236      BHS +4
.org 0x4DF8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1237      LDI16 RP0,0
.org 0x4DFC
    OR R0,R1 ; ahn8_fs_write.c:1238      OR R0,R1
.org 0x4DFE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1239      LDI16 RP0,0
.org 0x4E02
    BEQ +2 ; ahn8_fs_write.c:1240      BEQ +2
.org 0x4E04
    INC16 RP0 ; ahn8_fs_write.c:1241      INC16 RP0
.org 0x4E06
    JR +4 ; ahn8_fs_write.c:1242      JR L_160
.org 0x4E08
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1244      LDI16 RP0,1
.org 0x4E0C
    OR R0,R1 ; ahn8_fs_write.c:1246      OR R0,R1
.org 0x4E0E
    BEQ +7 ; ahn8_fs_write.c:1247      BEQ L_157
.org 0x4E10
    LDI16 RP0,0x010A ; ahn8_fs_write.c:1249      LDI16 RP0,0x010A
.org 0x4E14
    JMP 0x4FCA ; ahn8_fs_write.c:1250      JMP L_149
.org 0x4E17
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1253      LDXI16 RP0,[RP3+0]
.org 0x4E1A
    PUSH16 RP0 ; ahn8_fs_write.c:1254      PUSH16 RP0
.org 0x4E1C
    CALL 0x4D4E ; ahn8_fs_write.c:1255      CALL fn_fat_lba_60
.org 0x4E1F
    ADJSP +2 ; ahn8_fs_write.c:1256      ADJSP +2
.org 0x4E21
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:1257      STXI16 [RP3+12],RP0
.org 0x4E24
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1258      LDXI16 RP0,[RP3+0]
.org 0x4E27
    PUSH16 RP0 ; ahn8_fs_write.c:1259      PUSH16 RP0
.org 0x4E29
    CALL 0x4D8C ; ahn8_fs_write.c:1260      CALL fn_fat_offset_61
.org 0x4E2C
    ADJSP +2 ; ahn8_fs_write.c:1261      ADJSP +2
.org 0x4E2E
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1262      STXI16 [RP3+4],RP0
.org 0x4E31
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:1264      LDXI16 RP0,[RP3+12]
.org 0x4E34
    PUSH16 RP0 ; ahn8_fs_write.c:1265      PUSH16 RP0
.org 0x4E36
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1266      LDI16 RP0,g_blockbuf_0
.org 0x4E3A
    PUSH16 RP0 ; ahn8_fs_write.c:1267      PUSH16 RP0
.org 0x4E3C
    CALL 0x4C0C ; ahn8_fs_write.c:1268      CALL fn_rd_56
.org 0x4E3F
    ADJSP +4 ; ahn8_fs_write.c:1269      ADJSP +4
.org 0x4E41
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1270      STXI16 [RP3+10],RP0
.org 0x4E44
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1271      LDXI16 RP0,[RP3+10]
.org 0x4E47
    OR R0,R1 ; ahn8_fs_write.c:1272      OR R0,R1
.org 0x4E49
    BEQ +6 ; ahn8_fs_write.c:1273      BEQ L_161
.org 0x4E4B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1275      LDXI16 RP0,[RP3+10]
.org 0x4E4E
    JMP 0x4FCA ; ahn8_fs_write.c:1276      JMP L_149
.org 0x4E51
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1279      LDI16 RP0,g_blockbuf_0
.org 0x4E55
    PUSH16 RP0 ; ahn8_fs_write.c:1280      PUSH16 RP0
.org 0x4E57
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1281      LDXI16 RP0,[RP3+4]
.org 0x4E5A
    PUSH16 RP0 ; ahn8_fs_write.c:1282      PUSH16 RP0
.org 0x4E5C
    CALL 0x4C8A ; ahn8_fs_write.c:1283      CALL fn_w_58
.org 0x4E5F
    ADJSP +4 ; ahn8_fs_write.c:1284      ADJSP +4
.org 0x4E61
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:1285      STXI16 [RP3+6],RP0
.org 0x4E64
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1286      LDI16 RP0,g_blockbuf_0
.org 0x4E68
    PUSH16 RP0 ; ahn8_fs_write.c:1287      PUSH16 RP0
.org 0x4E6A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1288      LDXI16 RP0,[RP3+4]
.org 0x4E6D
    INC16 RP0 ; ahn8_fs_write.c:1289      INC16 RP0
.org 0x4E6F
    INC16 RP0 ; ahn8_fs_write.c:1290      INC16 RP0
.org 0x4E71
    PUSH16 RP0 ; ahn8_fs_write.c:1291      PUSH16 RP0
.org 0x4E73
    CALL 0x4C8A ; ahn8_fs_write.c:1292      CALL fn_w_58
.org 0x4E76
    ADJSP +4 ; ahn8_fs_write.c:1293      ADJSP +4
.org 0x4E78
    ANDI R1,0x0F ; ahn8_fs_write.c:1294      ANDI R1,15
.org 0x4E7B
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:1295      STXI16 [RP3+8],RP0
.org 0x4E7E
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:1297      LDXI16 RP0,[RP3+12]
.org 0x4E81
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:1298      LDI16 RP1,0x0201
.org 0x4E85
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1299      ADD16 RP0,RP1
.org 0x4E87
    PUSH16 RP0 ; ahn8_fs_write.c:1300      PUSH16 RP0
.org 0x4E89
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1301      LDI16 RP0,g_blockbuf_0
.org 0x4E8D
    PUSH16 RP0 ; ahn8_fs_write.c:1302      PUSH16 RP0
.org 0x4E8F
    CALL 0x4C0C ; ahn8_fs_write.c:1303      CALL fn_rd_56
.org 0x4E92
    ADJSP +4 ; ahn8_fs_write.c:1304      ADJSP +4
.org 0x4E94
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1305      STXI16 [RP3+10],RP0
.org 0x4E97
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1306      LDXI16 RP0,[RP3+10]
.org 0x4E9A
    OR R0,R1 ; ahn8_fs_write.c:1307      OR R0,R1
.org 0x4E9C
    BEQ +6 ; ahn8_fs_write.c:1308      BEQ L_163
.org 0x4E9E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1310      LDXI16 RP0,[RP3+10]
.org 0x4EA1
    JMP 0x4FCA ; ahn8_fs_write.c:1311      JMP L_149
.org 0x4EA4
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1314      LDXI16 RP0,[RP3+6]
.org 0x4EA7
    PUSH16 RP0 ; ahn8_fs_write.c:1315      PUSH16 RP0
.org 0x4EA9
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1316      LDI16 RP0,g_blockbuf_0
.org 0x4EAD
    PUSH16 RP0 ; ahn8_fs_write.c:1317      PUSH16 RP0
.org 0x4EAF
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1318      LDXI16 RP0,[RP3+4]
.org 0x4EB2
    PUSH16 RP0 ; ahn8_fs_write.c:1319      PUSH16 RP0
.org 0x4EB4
    CALL 0x4C8A ; ahn8_fs_write.c:1320      CALL fn_w_58
.org 0x4EB7
    ADJSP +4 ; ahn8_fs_write.c:1321      ADJSP +4
.org 0x4EB9
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1322      MOV16 RP1,RP0
.org 0x4EBB
    POP16 RP0 ; ahn8_fs_write.c:1323      POP16 RP0
.org 0x4EBD
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1324      CMP16 RP0,RP1
.org 0x4EBF
    BNE +56 ; ahn8_fs_write.c:1325      BNE L_167
.org 0x4EC1
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1327      LDXI16 RP0,[RP3+8]
.org 0x4EC4
    PUSH16 RP0 ; ahn8_fs_write.c:1328      PUSH16 RP0
.org 0x4EC6
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1329      LDI16 RP0,g_blockbuf_0
.org 0x4ECA
    PUSH16 RP0 ; ahn8_fs_write.c:1330      PUSH16 RP0
.org 0x4ECC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1331      LDXI16 RP0,[RP3+4]
.org 0x4ECF
    INC16 RP0 ; ahn8_fs_write.c:1332      INC16 RP0
.org 0x4ED1
    INC16 RP0 ; ahn8_fs_write.c:1333      INC16 RP0
.org 0x4ED3
    PUSH16 RP0 ; ahn8_fs_write.c:1334      PUSH16 RP0
.org 0x4ED5
    CALL 0x4C8A ; ahn8_fs_write.c:1335      CALL fn_w_58
.org 0x4ED8
    ADJSP +4 ; ahn8_fs_write.c:1336      ADJSP +4
.org 0x4EDA
    ANDI R1,0x0F ; ahn8_fs_write.c:1337      ANDI R1,15
.org 0x4EDD
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1338      MOV16 RP1,RP0
.org 0x4EDF
    POP16 RP0 ; ahn8_fs_write.c:1339      POP16 RP0
.org 0x4EE1
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1340      CMP16 RP0,RP1
.org 0x4EE3
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1341      LDI16 RP0,1
.org 0x4EE7
    BNE +4 ; ahn8_fs_write.c:1342      BNE +4
.org 0x4EE9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1343      LDI16 RP0,0
.org 0x4EED
    OR R0,R1 ; ahn8_fs_write.c:1344      OR R0,R1
.org 0x4EEF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1345      LDI16 RP0,0
.org 0x4EF3
    BEQ +2 ; ahn8_fs_write.c:1346      BEQ +2
.org 0x4EF5
    INC16 RP0 ; ahn8_fs_write.c:1347      INC16 RP0
.org 0x4EF7
    JR +4 ; ahn8_fs_write.c:1348      JR L_168
.org 0x4EF9
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1350      LDI16 RP0,1
.org 0x4EFD
    OR R0,R1 ; ahn8_fs_write.c:1352      OR R0,R1
.org 0x4EFF
    BEQ +7 ; ahn8_fs_write.c:1353      BEQ L_165
.org 0x4F01
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:1355      LDI16 RP0,0x0102
.org 0x4F05
    JMP 0x4FCA ; ahn8_fs_write.c:1356      JMP L_149
.org 0x4F08
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1359      LDXI16 RP0,[RP3+8]
.org 0x4F0B
    LDI16 RP1,0x0FFF ; ahn8_fs_write.c:1360      LDI16 RP1,0x0FFF
.org 0x4F0F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1361      CMP16 RP0,RP1
.org 0x4F11
    BNE +31 ; ahn8_fs_write.c:1362      BNE L_171
.org 0x4F13
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1364      LDXI16 RP0,[RP3+6]
.org 0x4F16
    LDI16 RP1,0xFFF8 ; ahn8_fs_write.c:1365      LDI16 RP1,0xFFF8
.org 0x4F1A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1366      CMP16 RP0,RP1
.org 0x4F1C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1367      LDI16 RP0,1
.org 0x4F20
    BHS +4 ; ahn8_fs_write.c:1368      BHS +4
.org 0x4F22
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1369      LDI16 RP0,0
.org 0x4F26
    OR R0,R1 ; ahn8_fs_write.c:1370      OR R0,R1
.org 0x4F28
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1371      LDI16 RP0,0
.org 0x4F2C
    BEQ +2 ; ahn8_fs_write.c:1372      BEQ +2
.org 0x4F2E
    INC16 RP0 ; ahn8_fs_write.c:1373      INC16 RP0
.org 0x4F30
    JR +4 ; ahn8_fs_write.c:1374      JR L_172
.org 0x4F32
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1376      LDI16 RP0,0
.org 0x4F36
    OR R0,R1 ; ahn8_fs_write.c:1378      OR R0,R1
.org 0x4F38
    BEQ +20 ; ahn8_fs_write.c:1379      BEQ L_169
.org 0x4F3A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1381      LDXI16 RP0,[RP3+2]
.org 0x4F3D
    PUSH16 RP0 ; ahn8_fs_write.c:1382      PUSH16 RP0
.org 0x4F3F
    LDI16 RP0,0xFFFF ; ahn8_fs_write.c:1383      LDI16 RP0,0xFFFF
.org 0x4F43
    POP16 RP1 ; ahn8_fs_write.c:1384      POP16 RP1
.org 0x4F45
    STX16 [RP1],RP0 ; ahn8_fs_write.c:1385      STX16 [RP1],RP0
.org 0x4F47
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1386      LDI16 RP0,0x0000
.org 0x4F4B
    JMP 0x4FCA ; ahn8_fs_write.c:1387      JMP L_149
.org 0x4F4E
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1391      LDXI16 RP0,[RP3+8]
.org 0x4F51
    OR R0,R1 ; ahn8_fs_write.c:1392      OR R0,R1
.org 0x4F53
    BNE +81 ; ahn8_fs_write.c:1393      BNE L_176
.org 0x4F55
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1395      LDXI16 RP0,[RP3+6]
.org 0x4F58
    OR R0,R1 ; ahn8_fs_write.c:1396      OR R0,R1
.org 0x4F5A
    BEQ +58 ; ahn8_fs_write.c:1397      BEQ L_178
.org 0x4F5C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1399      LDXI16 RP0,[RP3+6]
.org 0x4F5F
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:1400      LDI16 RP1,0x0002
.org 0x4F63
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1401      CMP16 RP0,RP1
.org 0x4F65
    BLO +31 ; ahn8_fs_write.c:1402      BLO L_180
.org 0x4F67
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1404      LDXI16 RP0,[RP3+6]
.org 0x4F6A
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:1405      LDI16 RP1,0x1000
.org 0x4F6E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1406      CMP16 RP0,RP1
.org 0x4F70
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1407      LDI16 RP0,1
.org 0x4F74
    BHS +4 ; ahn8_fs_write.c:1408      BHS +4
.org 0x4F76
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1409      LDI16 RP0,0
.org 0x4F7A
    OR R0,R1 ; ahn8_fs_write.c:1410      OR R0,R1
.org 0x4F7C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1411      LDI16 RP0,0
.org 0x4F80
    BEQ +2 ; ahn8_fs_write.c:1412      BEQ +2
.org 0x4F82
    INC16 RP0 ; ahn8_fs_write.c:1413      INC16 RP0
.org 0x4F84
    JR +4 ; ahn8_fs_write.c:1414      JR L_181
.org 0x4F86
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1416      LDI16 RP0,1
.org 0x4F8A
    OR R0,R1 ; ahn8_fs_write.c:1418      OR R0,R1
.org 0x4F8C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1419      LDI16 RP0,0
.org 0x4F90
    BEQ +2 ; ahn8_fs_write.c:1420      BEQ +2
.org 0x4F92
    INC16 RP0 ; ahn8_fs_write.c:1421      INC16 RP0
.org 0x4F94
    JR +4 ; ahn8_fs_write.c:1422      JR L_179
.org 0x4F96
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1424      LDI16 RP0,0
.org 0x4F9A
    OR R0,R1 ; ahn8_fs_write.c:1426      OR R0,R1
.org 0x4F9C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1427      LDI16 RP0,0
.org 0x4FA0
    BEQ +2 ; ahn8_fs_write.c:1428      BEQ +2
.org 0x4FA2
    INC16 RP0 ; ahn8_fs_write.c:1429      INC16 RP0
.org 0x4FA4
    JR +4 ; ahn8_fs_write.c:1430      JR L_177
.org 0x4FA6
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1432      LDI16 RP0,1
.org 0x4FAA
    OR R0,R1 ; ahn8_fs_write.c:1434      OR R0,R1
.org 0x4FAC
    BEQ +6 ; ahn8_fs_write.c:1435      BEQ L_174
.org 0x4FAE
    LDI16 RP0,0x010A ; ahn8_fs_write.c:1437      LDI16 RP0,0x010A
.org 0x4FB2
    JR +22 ; ahn8_fs_write.c:1438      JR L_149
.org 0x4FB4
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1441      LDXI16 RP0,[RP3+2]
.org 0x4FB7
    PUSH16 RP0 ; ahn8_fs_write.c:1442      PUSH16 RP0
.org 0x4FB9
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1443      LDXI16 RP0,[RP3+6]
.org 0x4FBC
    POP16 RP1 ; ahn8_fs_write.c:1444      POP16 RP1
.org 0x4FBE
    STX16 [RP1],RP0 ; ahn8_fs_write.c:1445      STX16 [RP1],RP0
.org 0x4FC0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1446      LDI16 RP0,0x0000
.org 0x4FC4
    JR +4 ; ahn8_fs_write.c:1447      JR L_149
.org 0x4FC6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1449      LDI16 RP0,0
.org 0x4FCA
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1451      LDI16 RP1,14
.org 0x4FCE
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1452      ADD16 RP3,RP1
.org 0x4FD0
    RET ; ahn8_fs_write.c:1453      RET
.org 0x4FD1
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1457      LDI16 RP1,14
.org 0x4FD5
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1458      SUB16 RP3,RP1
.org 0x4FD7
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1459      LDI16 RP1,0xA000
.org 0x4FDB
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1460      CMP16 RP3,RP1
.org 0x4FDD
    BHS +3 ; ahn8_fs_write.c:1461      BHS +3
.org 0x4FDF
    JMP 0x6B0C ; ahn8_fs_write.c:1462      JMP __frame_fault
.org 0x4FE2
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1463      LDS16 RP0,[SP+4]
.org 0x4FE5
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1464      STXI16 [RP3+0],RP0
.org 0x4FE8
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1465      LDS16 RP0,[SP+2]
.org 0x4FEB
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1466      STXI16 [RP3+2],RP0
.org 0x4FEE
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1473      LDXI16 RP0,[RP3+0]
.org 0x4FF1
    PUSH16 RP0 ; ahn8_fs_write.c:1474      PUSH16 RP0
.org 0x4FF3
    CALL 0x4D4E ; ahn8_fs_write.c:1475      CALL fn_fat_lba_60
.org 0x4FF6
    ADJSP +2 ; ahn8_fs_write.c:1476      ADJSP +2
.org 0x4FF8
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:1477      STXI16 [RP3+6],RP0
.org 0x4FFB
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1478      LDXI16 RP0,[RP3+0]
.org 0x4FFE
    PUSH16 RP0 ; ahn8_fs_write.c:1479      PUSH16 RP0
.org 0x5000
    CALL 0x4D8C ; ahn8_fs_write.c:1480      CALL fn_fat_offset_61
.org 0x5003
    ADJSP +2 ; ahn8_fs_write.c:1481      ADJSP +2
.org 0x5005
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1482      STXI16 [RP3+4],RP0
.org 0x5008
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1484      LDI16 RP0,0x0000
.org 0x500C
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1485      STXI16 [RP3+10],RP0
.org 0x500F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1487      LDXI16 RP0,[RP3+10]
.org 0x5012
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:1488      LDI16 RP1,0x0002
.org 0x5016
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1489      CMP16 RP0,RP1
.org 0x5018
    BLO +3 ; ahn8_fs_write.c:1490      BLO +3
.org 0x501A
    JMP 0x50F3 ; ahn8_fs_write.c:1491      JMP L_192
.org 0x501D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1493      LDXI16 RP0,[RP3+6]
.org 0x5020
    PUSH16 RP0 ; ahn8_fs_write.c:1494      PUSH16 RP0
.org 0x5022
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1495      LDXI16 RP0,[RP3+10]
.org 0x5025
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:1496      LDI16 RP1,0x0201
.org 0x5029
    CALL 0x6B0F ; ahn8_fs_write.c:1497      CALL __mul
.org 0x502C
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1498      MOV16 RP1,RP0
.org 0x502E
    POP16 RP0 ; ahn8_fs_write.c:1499      POP16 RP0
.org 0x5030
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1500      ADD16 RP0,RP1
.org 0x5032
    PUSH16 RP0 ; ahn8_fs_write.c:1501      PUSH16 RP0
.org 0x5034
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1502      LDI16 RP0,g_blockbuf_0
.org 0x5038
    PUSH16 RP0 ; ahn8_fs_write.c:1503      PUSH16 RP0
.org 0x503A
    CALL 0x4C0C ; ahn8_fs_write.c:1504      CALL fn_rd_56
.org 0x503D
    ADJSP +4 ; ahn8_fs_write.c:1505      ADJSP +4
.org 0x503F
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:1506      STXI16 [RP3+8],RP0
.org 0x5042
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1507      LDXI16 RP0,[RP3+8]
.org 0x5045
    OR R0,R1 ; ahn8_fs_write.c:1508      OR R0,R1
.org 0x5047
    BEQ +6 ; ahn8_fs_write.c:1509      BEQ L_194
.org 0x5049
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1511      LDXI16 RP0,[RP3+8]
.org 0x504C
    JMP 0x50FD ; ahn8_fs_write.c:1512      JMP L_182
.org 0x504F
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1515      LDI16 RP0,g_blockbuf_0
.org 0x5053
    PUSH16 RP0 ; ahn8_fs_write.c:1516      PUSH16 RP0
.org 0x5055
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1517      LDXI16 RP0,[RP3+4]
.org 0x5058
    PUSH16 RP0 ; ahn8_fs_write.c:1518      PUSH16 RP0
.org 0x505A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1519      LDXI16 RP0,[RP3+2]
.org 0x505D
    PUSH16 RP0 ; ahn8_fs_write.c:1520      PUSH16 RP0
.org 0x505F
    CALL 0x4CE5 ; ahn8_fs_write.c:1521      CALL fn_sw_59
.org 0x5062
    ADJSP +6 ; ahn8_fs_write.c:1522      ADJSP +6
.org 0x5064
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1524      LDI16 RP0,g_blockbuf_0
.org 0x5068
    PUSH16 RP0 ; ahn8_fs_write.c:1525      PUSH16 RP0
.org 0x506A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1526      LDXI16 RP0,[RP3+4]
.org 0x506D
    INC16 RP0 ; ahn8_fs_write.c:1527      INC16 RP0
.org 0x506F
    INC16 RP0 ; ahn8_fs_write.c:1528      INC16 RP0
.org 0x5071
    PUSH16 RP0 ; ahn8_fs_write.c:1529      PUSH16 RP0
.org 0x5073
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1530      LDI16 RP0,g_blockbuf_0
.org 0x5077
    PUSH16 RP0 ; ahn8_fs_write.c:1531      PUSH16 RP0
.org 0x5079
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1532      LDXI16 RP0,[RP3+4]
.org 0x507C
    INC16 RP0 ; ahn8_fs_write.c:1533      INC16 RP0
.org 0x507E
    INC16 RP0 ; ahn8_fs_write.c:1534      INC16 RP0
.org 0x5080
    PUSH16 RP0 ; ahn8_fs_write.c:1535      PUSH16 RP0
.org 0x5082
    CALL 0x4C8A ; ahn8_fs_write.c:1536      CALL fn_w_58
.org 0x5085
    ADJSP +4 ; ahn8_fs_write.c:1537      ADJSP +4
.org 0x5087
    LDI R0,0x00 ; ahn8_fs_write.c:1538      LDI R0,0
.org 0x508A
    ANDI R1,0xF0 ; ahn8_fs_write.c:1539      ANDI R1,240
.org 0x508D
    PUSH16 RP0 ; ahn8_fs_write.c:1540      PUSH16 RP0
.org 0x508F
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1541      LDXI16 RP0,[RP3+2]
.org 0x5092
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:1542      LDI16 RP1,0xFFFF
.org 0x5096
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1543      CMP16 RP0,RP1
.org 0x5098
    BNE +6 ; ahn8_fs_write.c:1544      BNE L_196
.org 0x509A
    LDI16 RP0,0x0FFF ; ahn8_fs_write.c:1546      LDI16 RP0,0x0FFF
.org 0x509E
    JR +4 ; ahn8_fs_write.c:1547      JR L_197
.org 0x50A0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1549      LDI16 RP0,0x0000
.org 0x50A4
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1551      MOV16 RP1,RP0
.org 0x50A6
    POP16 RP0 ; ahn8_fs_write.c:1552      POP16 RP0
.org 0x50A8
    OR R0,R2 ; ahn8_fs_write.c:1553      OR R0,R2
.org 0x50AA
    OR R1,R3 ; ahn8_fs_write.c:1554      OR R1,R3
.org 0x50AC
    PUSH16 RP0 ; ahn8_fs_write.c:1555      PUSH16 RP0
.org 0x50AE
    CALL 0x4CE5 ; ahn8_fs_write.c:1556      CALL fn_sw_59
.org 0x50B1
    ADJSP +6 ; ahn8_fs_write.c:1557      ADJSP +6
.org 0x50B3
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1559      LDXI16 RP0,[RP3+6]
.org 0x50B6
    PUSH16 RP0 ; ahn8_fs_write.c:1560      PUSH16 RP0
.org 0x50B8
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1561      LDXI16 RP0,[RP3+10]
.org 0x50BB
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:1562      LDI16 RP1,0x0201
.org 0x50BF
    CALL 0x6B0F ; ahn8_fs_write.c:1563      CALL __mul
.org 0x50C2
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1564      MOV16 RP1,RP0
.org 0x50C4
    POP16 RP0 ; ahn8_fs_write.c:1565      POP16 RP0
.org 0x50C6
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1566      ADD16 RP0,RP1
.org 0x50C8
    PUSH16 RP0 ; ahn8_fs_write.c:1567      PUSH16 RP0
.org 0x50CA
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1568      LDI16 RP0,g_blockbuf_0
.org 0x50CE
    PUSH16 RP0 ; ahn8_fs_write.c:1569      PUSH16 RP0
.org 0x50D0
    CALL 0x4C4B ; ahn8_fs_write.c:1570      CALL fn_wr_57
.org 0x50D3
    ADJSP +4 ; ahn8_fs_write.c:1571      ADJSP +4
.org 0x50D5
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:1572      STXI16 [RP3+8],RP0
.org 0x50D8
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1573      LDXI16 RP0,[RP3+8]
.org 0x50DB
    OR R0,R1 ; ahn8_fs_write.c:1574      OR R0,R1
.org 0x50DD
    BEQ +5 ; ahn8_fs_write.c:1575      BEQ L_198
.org 0x50DF
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1577      LDXI16 RP0,[RP3+8]
.org 0x50E2
    JR +25 ; ahn8_fs_write.c:1578      JR L_182
.org 0x50E4
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1583      LDXI16 RP0,[RP3+10]
.org 0x50E7
    MOV16 RP2,RP0 ; ahn8_fs_write.c:1584      MOV16 RP2,RP0
.org 0x50E9
    INC16 RP0 ; ahn8_fs_write.c:1585      INC16 RP0
.org 0x50EB
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1586      STXI16 [RP3+10],RP0
.org 0x50EE
    MOV16 RP0,RP2 ; ahn8_fs_write.c:1587      MOV16 RP0,RP2
.org 0x50F0
    JMP 0x500F ; ahn8_fs_write.c:1588      JMP L_190
.org 0x50F3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1592      LDI16 RP0,0x0000
.org 0x50F7
    JR +4 ; ahn8_fs_write.c:1593      JR L_182
.org 0x50F9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1595      LDI16 RP0,0
.org 0x50FD
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1597      LDI16 RP1,14
.org 0x5101
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1598      ADD16 RP3,RP1
.org 0x5103
    RET ; ahn8_fs_write.c:1599      RET
.org 0x5104
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1603      LDI16 RP1,10
.org 0x5108
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1604      SUB16 RP3,RP1
.org 0x510A
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1605      LDI16 RP1,0xA000
.org 0x510E
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1606      CMP16 RP3,RP1
.org 0x5110
    BHS +3 ; ahn8_fs_write.c:1607      BHS +3
.org 0x5112
    JMP 0x6B0C ; ahn8_fs_write.c:1608      JMP __frame_fault
.org 0x5115
    LDI16 RP0,0x0041 ; ahn8_fs_write.c:1614      LDI16 RP0,0x0041
.org 0x5119
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1615      STXI16 [RP3+0],RP0
.org 0x511C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1617      LDXI16 RP0,[RP3+0]
.org 0x511F
    LDI16 RP1,0x0047 ; ahn8_fs_write.c:1618      LDI16 RP1,0x0047
.org 0x5123
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1619      CMP16 RP0,RP1
.org 0x5125
    BLS +3 ; ahn8_fs_write.c:1620      BLS +3
.org 0x5127
    JMP 0x52D6 ; ahn8_fs_write.c:1621      JMP L_209
.org 0x512A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1623      LDXI16 RP0,[RP3+0]
.org 0x512D
    PUSH16 RP0 ; ahn8_fs_write.c:1624      PUSH16 RP0
.org 0x512F
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1625      LDI16 RP0,g_blockbuf_0
.org 0x5133
    PUSH16 RP0 ; ahn8_fs_write.c:1626      PUSH16 RP0
.org 0x5135
    CALL 0x4C0C ; ahn8_fs_write.c:1627      CALL fn_rd_56
.org 0x5138
    ADJSP +4 ; ahn8_fs_write.c:1628      ADJSP +4
.org 0x513A
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1629      STXI16 [RP3+2],RP0
.org 0x513D
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1630      LDXI16 RP0,[RP3+2]
.org 0x5140
    OR R0,R1 ; ahn8_fs_write.c:1631      OR R0,R1
.org 0x5142
    BEQ +6 ; ahn8_fs_write.c:1632      BEQ L_211
.org 0x5144
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1634      LDXI16 RP0,[RP3+2]
.org 0x5147
    JMP 0x52E0 ; ahn8_fs_write.c:1635      JMP L_200
.org 0x514A
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1638      LDI16 RP0,g_blockbuf_0
.org 0x514E
    PUSH16 RP0 ; ahn8_fs_write.c:1639      PUSH16 RP0
.org 0x5150
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1640      LDI16 RP0,0x0000
.org 0x5154
    PUSH16 RP0 ; ahn8_fs_write.c:1641      PUSH16 RP0
.org 0x5156
    CALL 0x4C8A ; ahn8_fs_write.c:1642      CALL fn_w_58
.org 0x5159
    ADJSP +4 ; ahn8_fs_write.c:1643      ADJSP +4
.org 0x515B
    LDI16 RP1,0x5252 ; ahn8_fs_write.c:1644      LDI16 RP1,0x5252
.org 0x515F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1645      CMP16 RP0,RP1
.org 0x5161
    BNE +45 ; ahn8_fs_write.c:1646      BNE L_223
.org 0x5163
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1648      LDI16 RP0,g_blockbuf_0
.org 0x5167
    PUSH16 RP0 ; ahn8_fs_write.c:1649      PUSH16 RP0
.org 0x5169
    LDI16 RP0,0x0002 ; ahn8_fs_write.c:1650      LDI16 RP0,0x0002
.org 0x516D
    PUSH16 RP0 ; ahn8_fs_write.c:1651      PUSH16 RP0
.org 0x516F
    CALL 0x4C8A ; ahn8_fs_write.c:1652      CALL fn_w_58
.org 0x5172
    ADJSP +4 ; ahn8_fs_write.c:1653      ADJSP +4
.org 0x5174
    LDI16 RP1,0x4161 ; ahn8_fs_write.c:1654      LDI16 RP1,0x4161
.org 0x5178
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1655      CMP16 RP0,RP1
.org 0x517A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1656      LDI16 RP0,1
.org 0x517E
    BNE +4 ; ahn8_fs_write.c:1657      BNE +4
.org 0x5180
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1658      LDI16 RP0,0
.org 0x5184
    OR R0,R1 ; ahn8_fs_write.c:1659      OR R0,R1
.org 0x5186
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1660      LDI16 RP0,0
.org 0x518A
    BEQ +2 ; ahn8_fs_write.c:1661      BEQ +2
.org 0x518C
    INC16 RP0 ; ahn8_fs_write.c:1662      INC16 RP0
.org 0x518E
    JR +4 ; ahn8_fs_write.c:1663      JR L_224
.org 0x5190
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1665      LDI16 RP0,1
.org 0x5194
    OR R0,R1 ; ahn8_fs_write.c:1667      OR R0,R1
.org 0x5196
    BNE +45 ; ahn8_fs_write.c:1668      BNE L_221
.org 0x5198
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1671      LDI16 RP0,g_blockbuf_0
.org 0x519C
    PUSH16 RP0 ; ahn8_fs_write.c:1672      PUSH16 RP0
.org 0x519E
    LDI16 RP0,0x01E4 ; ahn8_fs_write.c:1673      LDI16 RP0,0x01E4
.org 0x51A2
    PUSH16 RP0 ; ahn8_fs_write.c:1674      PUSH16 RP0
.org 0x51A4
    CALL 0x4C8A ; ahn8_fs_write.c:1675      CALL fn_w_58
.org 0x51A7
    ADJSP +4 ; ahn8_fs_write.c:1676      ADJSP +4
.org 0x51A9
    LDI16 RP1,0x7272 ; ahn8_fs_write.c:1677      LDI16 RP1,0x7272
.org 0x51AD
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1678      CMP16 RP0,RP1
.org 0x51AF
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1679      LDI16 RP0,1
.org 0x51B3
    BNE +4 ; ahn8_fs_write.c:1680      BNE +4
.org 0x51B5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1681      LDI16 RP0,0
.org 0x51B9
    OR R0,R1 ; ahn8_fs_write.c:1683      OR R0,R1
.org 0x51BB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1684      LDI16 RP0,0
.org 0x51BF
    BEQ +2 ; ahn8_fs_write.c:1685      BEQ +2
.org 0x51C1
    INC16 RP0 ; ahn8_fs_write.c:1686      INC16 RP0
.org 0x51C3
    JR +4 ; ahn8_fs_write.c:1687      JR L_222
.org 0x51C5
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1689      LDI16 RP0,1
.org 0x51C9
    OR R0,R1 ; ahn8_fs_write.c:1692      OR R0,R1
.org 0x51CB
    BNE +45 ; ahn8_fs_write.c:1693      BNE L_219
.org 0x51CD
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1695      LDI16 RP0,g_blockbuf_0
.org 0x51D1
    PUSH16 RP0 ; ahn8_fs_write.c:1696      PUSH16 RP0
.org 0x51D3
    LDI16 RP0,0x01E6 ; ahn8_fs_write.c:1697      LDI16 RP0,0x01E6
.org 0x51D7
    PUSH16 RP0 ; ahn8_fs_write.c:1698      PUSH16 RP0
.org 0x51D9
    CALL 0x4C8A ; ahn8_fs_write.c:1699      CALL fn_w_58
.org 0x51DC
    ADJSP +4 ; ahn8_fs_write.c:1700      ADJSP +4
.org 0x51DE
    LDI16 RP1,0x6141 ; ahn8_fs_write.c:1701      LDI16 RP1,0x6141
.org 0x51E2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1702      CMP16 RP0,RP1
.org 0x51E4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1703      LDI16 RP0,1
.org 0x51E8
    BNE +4 ; ahn8_fs_write.c:1704      BNE +4
.org 0x51EA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1705      LDI16 RP0,0
.org 0x51EE
    OR R0,R1 ; ahn8_fs_write.c:1706      OR R0,R1
.org 0x51F0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1707      LDI16 RP0,0
.org 0x51F4
    BEQ +2 ; ahn8_fs_write.c:1708      BEQ +2
.org 0x51F6
    INC16 RP0 ; ahn8_fs_write.c:1709      INC16 RP0
.org 0x51F8
    JR +4 ; ahn8_fs_write.c:1710      JR L_220
.org 0x51FA
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1712      LDI16 RP0,1
.org 0x51FE
    OR R0,R1 ; ahn8_fs_write.c:1714      OR R0,R1
.org 0x5200
    BNE +45 ; ahn8_fs_write.c:1715      BNE L_217
.org 0x5202
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1718      LDI16 RP0,g_blockbuf_0
.org 0x5206
    PUSH16 RP0 ; ahn8_fs_write.c:1719      PUSH16 RP0
.org 0x5208
    LDI16 RP0,0x01FC ; ahn8_fs_write.c:1720      LDI16 RP0,0x01FC
.org 0x520C
    PUSH16 RP0 ; ahn8_fs_write.c:1721      PUSH16 RP0
.org 0x520E
    CALL 0x4C8A ; ahn8_fs_write.c:1722      CALL fn_w_58
.org 0x5211
    ADJSP +4 ; ahn8_fs_write.c:1723      ADJSP +4
.org 0x5213
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:1724      LDI16 RP1,0x0000
.org 0x5217
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1725      CMP16 RP0,RP1
.org 0x5219
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1726      LDI16 RP0,1
.org 0x521D
    BNE +4 ; ahn8_fs_write.c:1727      BNE +4
.org 0x521F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1728      LDI16 RP0,0
.org 0x5223
    OR R0,R1 ; ahn8_fs_write.c:1730      OR R0,R1
.org 0x5225
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1731      LDI16 RP0,0
.org 0x5229
    BEQ +2 ; ahn8_fs_write.c:1732      BEQ +2
.org 0x522B
    INC16 RP0 ; ahn8_fs_write.c:1733      INC16 RP0
.org 0x522D
    JR +4 ; ahn8_fs_write.c:1734      JR L_218
.org 0x522F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1736      LDI16 RP0,1
.org 0x5233
    OR R0,R1 ; ahn8_fs_write.c:1739      OR R0,R1
.org 0x5235
    BNE +45 ; ahn8_fs_write.c:1740      BNE L_215
.org 0x5237
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1742      LDI16 RP0,g_blockbuf_0
.org 0x523B
    PUSH16 RP0 ; ahn8_fs_write.c:1743      PUSH16 RP0
.org 0x523D
    LDI16 RP0,0x01FE ; ahn8_fs_write.c:1744      LDI16 RP0,0x01FE
.org 0x5241
    PUSH16 RP0 ; ahn8_fs_write.c:1745      PUSH16 RP0
.org 0x5243
    CALL 0x4C8A ; ahn8_fs_write.c:1746      CALL fn_w_58
.org 0x5246
    ADJSP +4 ; ahn8_fs_write.c:1747      ADJSP +4
.org 0x5248
    LDI16 RP1,0xAA55 ; ahn8_fs_write.c:1748      LDI16 RP1,0xAA55
.org 0x524C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1749      CMP16 RP0,RP1
.org 0x524E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1750      LDI16 RP0,1
.org 0x5252
    BNE +4 ; ahn8_fs_write.c:1751      BNE +4
.org 0x5254
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1752      LDI16 RP0,0
.org 0x5258
    OR R0,R1 ; ahn8_fs_write.c:1753      OR R0,R1
.org 0x525A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1754      LDI16 RP0,0
.org 0x525E
    BEQ +2 ; ahn8_fs_write.c:1755      BEQ +2
.org 0x5260
    INC16 RP0 ; ahn8_fs_write.c:1756      INC16 RP0
.org 0x5262
    JR +4 ; ahn8_fs_write.c:1757      JR L_216
.org 0x5264
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1759      LDI16 RP0,1
.org 0x5268
    OR R0,R1 ; ahn8_fs_write.c:1762      OR R0,R1
.org 0x526A
    BEQ +6 ; ahn8_fs_write.c:1763      BEQ L_213
.org 0x526C
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:1766      LDI16 RP0,0x0101
.org 0x5270
    JR +110 ; ahn8_fs_write.c:1767      JR L_200
.org 0x5272
    LDI16 RP0,0x01E8 ; ahn8_fs_write.c:1770      LDI16 RP0,0x01E8
.org 0x5276
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1771      STXI16 [RP3+4],RP0
.org 0x5279
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1773      LDXI16 RP0,[RP3+4]
.org 0x527C
    LDI16 RP1,0x01F0 ; ahn8_fs_write.c:1774      LDI16 RP1,0x01F0
.org 0x5280
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1775      CMP16 RP0,RP1
.org 0x5282
    BHS +36 ; ahn8_fs_write.c:1776      BHS L_228
.org 0x5284
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1778      LDI16 RP0,g_blockbuf_0
.org 0x5288
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:1779      LDXI16 RP1,[RP3+4]
.org 0x528B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1780      ADD16 RP0,RP1
.org 0x528D
    PUSH16 RP0 ; ahn8_fs_write.c:1781      PUSH16 RP0
.org 0x528F
    LDI16 RP0,0x00FF ; ahn8_fs_write.c:1782      LDI16 RP0,0x00FF
.org 0x5293
    LDI R1,0x00 ; ahn8_fs_write.c:1783      LDI R1,0
.org 0x5296
    POP16 RP1 ; ahn8_fs_write.c:1784      POP16 RP1
.org 0x5298
    STX [RP1],R0 ; ahn8_fs_write.c:1785      STX [RP1],R0
.org 0x529A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1787      LDXI16 RP0,[RP3+4]
.org 0x529D
    MOV16 RP2,RP0 ; ahn8_fs_write.c:1788      MOV16 RP2,RP0
.org 0x529F
    INC16 RP0 ; ahn8_fs_write.c:1789      INC16 RP0
.org 0x52A1
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1790      STXI16 [RP3+4],RP0
.org 0x52A4
    MOV16 RP0,RP2 ; ahn8_fs_write.c:1791      MOV16 RP0,RP2
.org 0x52A6
    JR -47 ; ahn8_fs_write.c:1792      JR L_226
.org 0x52A8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1796      LDXI16 RP0,[RP3+0]
.org 0x52AB
    PUSH16 RP0 ; ahn8_fs_write.c:1797      PUSH16 RP0
.org 0x52AD
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1798      LDI16 RP0,g_blockbuf_0
.org 0x52B1
    PUSH16 RP0 ; ahn8_fs_write.c:1799      PUSH16 RP0
.org 0x52B3
    CALL 0x4C4B ; ahn8_fs_write.c:1800      CALL fn_wr_57
.org 0x52B6
    ADJSP +4 ; ahn8_fs_write.c:1801      ADJSP +4
.org 0x52B8
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1802      STXI16 [RP3+2],RP0
.org 0x52BB
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1803      LDXI16 RP0,[RP3+2]
.org 0x52BE
    OR R0,R1 ; ahn8_fs_write.c:1804      OR R0,R1
.org 0x52C0
    BEQ +5 ; ahn8_fs_write.c:1805      BEQ L_229
.org 0x52C2
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1807      LDXI16 RP0,[RP3+2]
.org 0x52C5
    JR +25 ; ahn8_fs_write.c:1808      JR L_200
.org 0x52C7
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1813      LDXI16 RP0,[RP3+0]
.org 0x52CA
    LDI16 RP1,0x0006 ; ahn8_fs_write.c:1814      LDI16 RP1,0x0006
.org 0x52CE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1815      ADD16 RP0,RP1
.org 0x52D0
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1816      STXI16 [RP3+0],RP0
.org 0x52D3
    JMP 0x511C ; ahn8_fs_write.c:1817      JMP L_207
.org 0x52D6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1821      LDI16 RP0,0x0000
.org 0x52DA
    JR +4 ; ahn8_fs_write.c:1822      JR L_200
.org 0x52DC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1824      LDI16 RP0,0
.org 0x52E0
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1826      LDI16 RP1,10
.org 0x52E4
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1827      ADD16 RP3,RP1
.org 0x52E6
    RET ; ahn8_fs_write.c:1828      RET
.org 0x52E7
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1832      LDI16 RP1,10
.org 0x52EB
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1833      SUB16 RP3,RP1
.org 0x52ED
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1834      LDI16 RP1,0xA000
.org 0x52F1
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1835      CMP16 RP3,RP1
.org 0x52F3
    BHS +3 ; ahn8_fs_write.c:1836      BHS +3
.org 0x52F5
    JMP 0x6B0C ; ahn8_fs_write.c:1837      JMP __frame_fault
.org 0x52F8
    CALL 0x299A ; ahn8_fs_write.c:1841      CALL c_61686E385F66735F6D6F756E74
.org 0x52FB
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1842      STXI16 [RP3+0],RP0
.org 0x52FE
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1843      LDXI16 RP0,[RP3+0]
.org 0x5301
    OR R0,R1 ; ahn8_fs_write.c:1844      OR R0,R1
.org 0x5303
    BEQ +6 ; ahn8_fs_write.c:1845      BEQ L_235
.org 0x5305
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1847      LDXI16 RP0,[RP3+0]
.org 0x5308
    JMP 0x578B ; ahn8_fs_write.c:1848      JMP L_231
.org 0x530B
    CALL 0x3880 ; ahn8_fs_write.c:1851      CALL c_61686E385F66735F636C6F7365
.org 0x530E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1853      LDI16 RP0,0x0000
.org 0x5312
    PUSH16 RP0 ; ahn8_fs_write.c:1854      PUSH16 RP0
.org 0x5314
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1855      LDI16 RP0,g_blockbuf_0
.org 0x5318
    PUSH16 RP0 ; ahn8_fs_write.c:1856      PUSH16 RP0
.org 0x531A
    CALL 0x4C0C ; ahn8_fs_write.c:1857      CALL fn_rd_56
.org 0x531D
    ADJSP +4 ; ahn8_fs_write.c:1858      ADJSP +4
.org 0x531F
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1859      STXI16 [RP3+0],RP0
.org 0x5322
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1860      LDXI16 RP0,[RP3+0]
.org 0x5325
    OR R0,R1 ; ahn8_fs_write.c:1861      OR R0,R1
.org 0x5327
    BEQ +6 ; ahn8_fs_write.c:1862      BEQ L_237
.org 0x5329
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1864      LDXI16 RP0,[RP3+0]
.org 0x532C
    JMP 0x578B ; ahn8_fs_write.c:1865      JMP L_231
.org 0x532F
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1868      LDI16 RP0,g_blockbuf_0
.org 0x5333
    PUSH16 RP0 ; ahn8_fs_write.c:1869      PUSH16 RP0
.org 0x5335
    LDI16 RP0,0x01C6 ; ahn8_fs_write.c:1870      LDI16 RP0,0x01C6
.org 0x5339
    PUSH16 RP0 ; ahn8_fs_write.c:1871      PUSH16 RP0
.org 0x533B
    CALL 0x4C8A ; ahn8_fs_write.c:1872      CALL fn_w_58
.org 0x533E
    ADJSP +4 ; ahn8_fs_write.c:1873      ADJSP +4
.org 0x5340
    LDI16 RP1,0x0040 ; ahn8_fs_write.c:1874      LDI16 RP1,0x0040
.org 0x5344
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1875      CMP16 RP0,RP1
.org 0x5346
    BNE +45 ; ahn8_fs_write.c:1876      BNE L_245
.org 0x5348
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1878      LDI16 RP0,g_blockbuf_0
.org 0x534C
    PUSH16 RP0 ; ahn8_fs_write.c:1879      PUSH16 RP0
.org 0x534E
    LDI16 RP0,0x01C8 ; ahn8_fs_write.c:1880      LDI16 RP0,0x01C8
.org 0x5352
    PUSH16 RP0 ; ahn8_fs_write.c:1881      PUSH16 RP0
.org 0x5354
    CALL 0x4C8A ; ahn8_fs_write.c:1882      CALL fn_w_58
.org 0x5357
    ADJSP +4 ; ahn8_fs_write.c:1883      ADJSP +4
.org 0x5359
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:1884      LDI16 RP1,0x0000
.org 0x535D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1885      CMP16 RP0,RP1
.org 0x535F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1886      LDI16 RP0,1
.org 0x5363
    BNE +4 ; ahn8_fs_write.c:1887      BNE +4
.org 0x5365
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1888      LDI16 RP0,0
.org 0x5369
    OR R0,R1 ; ahn8_fs_write.c:1889      OR R0,R1
.org 0x536B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1890      LDI16 RP0,0
.org 0x536F
    BEQ +2 ; ahn8_fs_write.c:1891      BEQ +2
.org 0x5371
    INC16 RP0 ; ahn8_fs_write.c:1892      INC16 RP0
.org 0x5373
    JR +4 ; ahn8_fs_write.c:1893      JR L_246
.org 0x5375
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1895      LDI16 RP0,1
.org 0x5379
    OR R0,R1 ; ahn8_fs_write.c:1897      OR R0,R1
.org 0x537B
    BNE +45 ; ahn8_fs_write.c:1898      BNE L_243
.org 0x537D
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1901      LDI16 RP0,g_blockbuf_0
.org 0x5381
    PUSH16 RP0 ; ahn8_fs_write.c:1902      PUSH16 RP0
.org 0x5383
    LDI16 RP0,0x01CA ; ahn8_fs_write.c:1903      LDI16 RP0,0x01CA
.org 0x5387
    PUSH16 RP0 ; ahn8_fs_write.c:1904      PUSH16 RP0
.org 0x5389
    CALL 0x4C8A ; ahn8_fs_write.c:1905      CALL fn_w_58
.org 0x538C
    ADJSP +4 ; ahn8_fs_write.c:1906      ADJSP +4
.org 0x538E
    LDI16 RP1,0x0422 ; ahn8_fs_write.c:1907      LDI16 RP1,0x0422
.org 0x5392
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1908      CMP16 RP0,RP1
.org 0x5394
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1909      LDI16 RP0,1
.org 0x5398
    BNE +4 ; ahn8_fs_write.c:1910      BNE +4
.org 0x539A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1911      LDI16 RP0,0
.org 0x539E
    OR R0,R1 ; ahn8_fs_write.c:1913      OR R0,R1
.org 0x53A0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1914      LDI16 RP0,0
.org 0x53A4
    BEQ +2 ; ahn8_fs_write.c:1915      BEQ +2
.org 0x53A6
    INC16 RP0 ; ahn8_fs_write.c:1916      INC16 RP0
.org 0x53A8
    JR +4 ; ahn8_fs_write.c:1917      JR L_244
.org 0x53AA
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1919      LDI16 RP0,1
.org 0x53AE
    OR R0,R1 ; ahn8_fs_write.c:1922      OR R0,R1
.org 0x53B0
    BNE +45 ; ahn8_fs_write.c:1923      BNE L_241
.org 0x53B2
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1925      LDI16 RP0,g_blockbuf_0
.org 0x53B6
    PUSH16 RP0 ; ahn8_fs_write.c:1926      PUSH16 RP0
.org 0x53B8
    LDI16 RP0,0x01CC ; ahn8_fs_write.c:1927      LDI16 RP0,0x01CC
.org 0x53BC
    PUSH16 RP0 ; ahn8_fs_write.c:1928      PUSH16 RP0
.org 0x53BE
    CALL 0x4C8A ; ahn8_fs_write.c:1929      CALL fn_w_58
.org 0x53C1
    ADJSP +4 ; ahn8_fs_write.c:1930      ADJSP +4
.org 0x53C3
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:1931      LDI16 RP1,0x0001
.org 0x53C7
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1932      CMP16 RP0,RP1
.org 0x53C9
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1933      LDI16 RP0,1
.org 0x53CD
    BNE +4 ; ahn8_fs_write.c:1934      BNE +4
.org 0x53CF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1935      LDI16 RP0,0
.org 0x53D3
    OR R0,R1 ; ahn8_fs_write.c:1936      OR R0,R1
.org 0x53D5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1937      LDI16 RP0,0
.org 0x53D9
    BEQ +2 ; ahn8_fs_write.c:1938      BEQ +2
.org 0x53DB
    INC16 RP0 ; ahn8_fs_write.c:1939      INC16 RP0
.org 0x53DD
    JR +4 ; ahn8_fs_write.c:1940      JR L_242
.org 0x53DF
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1942      LDI16 RP0,1
.org 0x53E3
    OR R0,R1 ; ahn8_fs_write.c:1945      OR R0,R1
.org 0x53E5
    BEQ +7 ; ahn8_fs_write.c:1946      BEQ L_239
.org 0x53E7
    LDI16 RP0,0x010A ; ahn8_fs_write.c:1949      LDI16 RP0,0x010A
.org 0x53EB
    JMP 0x578B ; ahn8_fs_write.c:1950      JMP L_231
.org 0x53EE
    LDI16 RP0,0x0040 ; ahn8_fs_write.c:1953      LDI16 RP0,0x0040
.org 0x53F2
    PUSH16 RP0 ; ahn8_fs_write.c:1954      PUSH16 RP0
.org 0x53F4
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1955      LDI16 RP0,g_blockbuf_0
.org 0x53F8
    PUSH16 RP0 ; ahn8_fs_write.c:1956      PUSH16 RP0
.org 0x53FA
    CALL 0x4C0C ; ahn8_fs_write.c:1957      CALL fn_rd_56
.org 0x53FD
    ADJSP +4 ; ahn8_fs_write.c:1958      ADJSP +4
.org 0x53FF
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1959      STXI16 [RP3+0],RP0
.org 0x5402
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1960      LDXI16 RP0,[RP3+0]
.org 0x5405
    OR R0,R1 ; ahn8_fs_write.c:1961      OR R0,R1
.org 0x5407
    BEQ +6 ; ahn8_fs_write.c:1962      BEQ L_247
.org 0x5409
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1964      LDXI16 RP0,[RP3+0]
.org 0x540C
    JMP 0x578B ; ahn8_fs_write.c:1965      JMP L_231
.org 0x540F
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1968      LDI16 RP0,g_blockbuf_0
.org 0x5413
    LDI16 RP1,0x000D ; ahn8_fs_write.c:1969      LDI16 RP1,0x000D
.org 0x5417
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1970      ADD16 RP0,RP1
.org 0x5419
    LDX R0,[RP0] ; ahn8_fs_write.c:1971      LDX R0,[RP0]
.org 0x541B
    LDI R1,0x00 ; ahn8_fs_write.c:1972      LDI R1,0
.org 0x541E
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:1973      LDI16 RP1,0x0001
.org 0x5422
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1974      CMP16 RP0,RP1
.org 0x5424
    BNE +45 ; ahn8_fs_write.c:1975      BNE L_269
.org 0x5426
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1977      LDI16 RP0,g_blockbuf_0
.org 0x542A
    PUSH16 RP0 ; ahn8_fs_write.c:1978      PUSH16 RP0
.org 0x542C
    LDI16 RP0,0x000E ; ahn8_fs_write.c:1979      LDI16 RP0,0x000E
.org 0x5430
    PUSH16 RP0 ; ahn8_fs_write.c:1980      PUSH16 RP0
.org 0x5432
    CALL 0x4C8A ; ahn8_fs_write.c:1981      CALL fn_w_58
.org 0x5435
    ADJSP +4 ; ahn8_fs_write.c:1982      ADJSP +4
.org 0x5437
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:1983      LDI16 RP1,0x0020
.org 0x543B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1984      CMP16 RP0,RP1
.org 0x543D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1985      LDI16 RP0,1
.org 0x5441
    BNE +4 ; ahn8_fs_write.c:1986      BNE +4
.org 0x5443
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1987      LDI16 RP0,0
.org 0x5447
    OR R0,R1 ; ahn8_fs_write.c:1988      OR R0,R1
.org 0x5449
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1989      LDI16 RP0,0
.org 0x544D
    BEQ +2 ; ahn8_fs_write.c:1990      BEQ +2
.org 0x544F
    INC16 RP0 ; ahn8_fs_write.c:1991      INC16 RP0
.org 0x5451
    JR +4 ; ahn8_fs_write.c:1992      JR L_270
.org 0x5453
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1994      LDI16 RP0,1
.org 0x5457
    OR R0,R1 ; ahn8_fs_write.c:1996      OR R0,R1
.org 0x5459
    BNE +43 ; ahn8_fs_write.c:1997      BNE L_267
.org 0x545B
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1999      LDI16 RP0,g_blockbuf_0
.org 0x545F
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:2000      LDI16 RP1,0x0010
.org 0x5463
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2001      ADD16 RP0,RP1
.org 0x5465
    LDX R0,[RP0] ; ahn8_fs_write.c:2002      LDX R0,[RP0]
.org 0x5467
    LDI R1,0x00 ; ahn8_fs_write.c:2003      LDI R1,0
.org 0x546A
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:2004      LDI16 RP1,0x0002
.org 0x546E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2005      CMP16 RP0,RP1
.org 0x5470
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2006      LDI16 RP0,1
.org 0x5474
    BNE +4 ; ahn8_fs_write.c:2007      BNE +4
.org 0x5476
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2008      LDI16 RP0,0
.org 0x547A
    OR R0,R1 ; ahn8_fs_write.c:2009      OR R0,R1
.org 0x547C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2010      LDI16 RP0,0
.org 0x5480
    BEQ +2 ; ahn8_fs_write.c:2011      BEQ +2
.org 0x5482
    INC16 RP0 ; ahn8_fs_write.c:2012      INC16 RP0
.org 0x5484
    JR +4 ; ahn8_fs_write.c:2013      JR L_268
.org 0x5486
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2015      LDI16 RP0,1
.org 0x548A
    OR R0,R1 ; ahn8_fs_write.c:2017      OR R0,R1
.org 0x548C
    BNE +45 ; ahn8_fs_write.c:2018      BNE L_265
.org 0x548E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2021      LDI16 RP0,g_blockbuf_0
.org 0x5492
    PUSH16 RP0 ; ahn8_fs_write.c:2022      PUSH16 RP0
.org 0x5494
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:2023      LDI16 RP0,0x0020
.org 0x5498
    PUSH16 RP0 ; ahn8_fs_write.c:2024      PUSH16 RP0
.org 0x549A
    CALL 0x4C8A ; ahn8_fs_write.c:2025      CALL fn_w_58
.org 0x549D
    ADJSP +4 ; ahn8_fs_write.c:2026      ADJSP +4
.org 0x549F
    LDI16 RP1,0x0422 ; ahn8_fs_write.c:2027      LDI16 RP1,0x0422
.org 0x54A3
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2028      CMP16 RP0,RP1
.org 0x54A5
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2029      LDI16 RP0,1
.org 0x54A9
    BNE +4 ; ahn8_fs_write.c:2030      BNE +4
.org 0x54AB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2031      LDI16 RP0,0
.org 0x54AF
    OR R0,R1 ; ahn8_fs_write.c:2033      OR R0,R1
.org 0x54B1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2034      LDI16 RP0,0
.org 0x54B5
    BEQ +2 ; ahn8_fs_write.c:2035      BEQ +2
.org 0x54B7
    INC16 RP0 ; ahn8_fs_write.c:2036      INC16 RP0
.org 0x54B9
    JR +4 ; ahn8_fs_write.c:2037      JR L_266
.org 0x54BB
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2039      LDI16 RP0,1
.org 0x54BF
    OR R0,R1 ; ahn8_fs_write.c:2042      OR R0,R1
.org 0x54C1
    BNE +45 ; ahn8_fs_write.c:2043      BNE L_263
.org 0x54C3
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2045      LDI16 RP0,g_blockbuf_0
.org 0x54C7
    PUSH16 RP0 ; ahn8_fs_write.c:2046      PUSH16 RP0
.org 0x54C9
    LDI16 RP0,0x0022 ; ahn8_fs_write.c:2047      LDI16 RP0,0x0022
.org 0x54CD
    PUSH16 RP0 ; ahn8_fs_write.c:2048      PUSH16 RP0
.org 0x54CF
    CALL 0x4C8A ; ahn8_fs_write.c:2049      CALL fn_w_58
.org 0x54D2
    ADJSP +4 ; ahn8_fs_write.c:2050      ADJSP +4
.org 0x54D4
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:2051      LDI16 RP1,0x0001
.org 0x54D8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2052      CMP16 RP0,RP1
.org 0x54DA
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2053      LDI16 RP0,1
.org 0x54DE
    BNE +4 ; ahn8_fs_write.c:2054      BNE +4
.org 0x54E0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2055      LDI16 RP0,0
.org 0x54E4
    OR R0,R1 ; ahn8_fs_write.c:2056      OR R0,R1
.org 0x54E6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2057      LDI16 RP0,0
.org 0x54EA
    BEQ +2 ; ahn8_fs_write.c:2058      BEQ +2
.org 0x54EC
    INC16 RP0 ; ahn8_fs_write.c:2059      INC16 RP0
.org 0x54EE
    JR +4 ; ahn8_fs_write.c:2060      JR L_264
.org 0x54F0
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2062      LDI16 RP0,1
.org 0x54F4
    OR R0,R1 ; ahn8_fs_write.c:2064      OR R0,R1
.org 0x54F6
    BNE +45 ; ahn8_fs_write.c:2065      BNE L_261
.org 0x54F8
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2068      LDI16 RP0,g_blockbuf_0
.org 0x54FC
    PUSH16 RP0 ; ahn8_fs_write.c:2069      PUSH16 RP0
.org 0x54FE
    LDI16 RP0,0x0024 ; ahn8_fs_write.c:2070      LDI16 RP0,0x0024
.org 0x5502
    PUSH16 RP0 ; ahn8_fs_write.c:2071      PUSH16 RP0
.org 0x5504
    CALL 0x4C8A ; ahn8_fs_write.c:2072      CALL fn_w_58
.org 0x5507
    ADJSP +4 ; ahn8_fs_write.c:2073      ADJSP +4
.org 0x5509
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:2074      LDI16 RP1,0x0201
.org 0x550D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2075      CMP16 RP0,RP1
.org 0x550F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2076      LDI16 RP0,1
.org 0x5513
    BNE +4 ; ahn8_fs_write.c:2077      BNE +4
.org 0x5515
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2078      LDI16 RP0,0
.org 0x5519
    OR R0,R1 ; ahn8_fs_write.c:2080      OR R0,R1
.org 0x551B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2081      LDI16 RP0,0
.org 0x551F
    BEQ +2 ; ahn8_fs_write.c:2082      BEQ +2
.org 0x5521
    INC16 RP0 ; ahn8_fs_write.c:2083      INC16 RP0
.org 0x5523
    JR +4 ; ahn8_fs_write.c:2084      JR L_262
.org 0x5525
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2086      LDI16 RP0,1
.org 0x5529
    OR R0,R1 ; ahn8_fs_write.c:2089      OR R0,R1
.org 0x552B
    BNE +45 ; ahn8_fs_write.c:2090      BNE L_259
.org 0x552D
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2092      LDI16 RP0,g_blockbuf_0
.org 0x5531
    PUSH16 RP0 ; ahn8_fs_write.c:2093      PUSH16 RP0
.org 0x5533
    LDI16 RP0,0x0026 ; ahn8_fs_write.c:2094      LDI16 RP0,0x0026
.org 0x5537
    PUSH16 RP0 ; ahn8_fs_write.c:2095      PUSH16 RP0
.org 0x5539
    CALL 0x4C8A ; ahn8_fs_write.c:2096      CALL fn_w_58
.org 0x553C
    ADJSP +4 ; ahn8_fs_write.c:2097      ADJSP +4
.org 0x553E
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:2098      LDI16 RP1,0x0000
.org 0x5542
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2099      CMP16 RP0,RP1
.org 0x5544
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2100      LDI16 RP0,1
.org 0x5548
    BNE +4 ; ahn8_fs_write.c:2101      BNE +4
.org 0x554A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2102      LDI16 RP0,0
.org 0x554E
    OR R0,R1 ; ahn8_fs_write.c:2103      OR R0,R1
.org 0x5550
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2104      LDI16 RP0,0
.org 0x5554
    BEQ +2 ; ahn8_fs_write.c:2105      BEQ +2
.org 0x5556
    INC16 RP0 ; ahn8_fs_write.c:2106      INC16 RP0
.org 0x5558
    JR +4 ; ahn8_fs_write.c:2107      JR L_260
.org 0x555A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2109      LDI16 RP0,1
.org 0x555E
    OR R0,R1 ; ahn8_fs_write.c:2111      OR R0,R1
.org 0x5560
    BNE +45 ; ahn8_fs_write.c:2112      BNE L_257
.org 0x5562
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2115      LDI16 RP0,g_blockbuf_0
.org 0x5566
    PUSH16 RP0 ; ahn8_fs_write.c:2116      PUSH16 RP0
.org 0x5568
    LDI16 RP0,0x002C ; ahn8_fs_write.c:2117      LDI16 RP0,0x002C
.org 0x556C
    PUSH16 RP0 ; ahn8_fs_write.c:2118      PUSH16 RP0
.org 0x556E
    CALL 0x4C8A ; ahn8_fs_write.c:2119      CALL fn_w_58
.org 0x5571
    ADJSP +4 ; ahn8_fs_write.c:2120      ADJSP +4
.org 0x5573
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:2121      LDI16 RP1,0x0002
.org 0x5577
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2122      CMP16 RP0,RP1
.org 0x5579
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2123      LDI16 RP0,1
.org 0x557D
    BNE +4 ; ahn8_fs_write.c:2124      BNE +4
.org 0x557F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2125      LDI16 RP0,0
.org 0x5583
    OR R0,R1 ; ahn8_fs_write.c:2127      OR R0,R1
.org 0x5585
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2128      LDI16 RP0,0
.org 0x5589
    BEQ +2 ; ahn8_fs_write.c:2129      BEQ +2
.org 0x558B
    INC16 RP0 ; ahn8_fs_write.c:2130      INC16 RP0
.org 0x558D
    JR +4 ; ahn8_fs_write.c:2131      JR L_258
.org 0x558F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2133      LDI16 RP0,1
.org 0x5593
    OR R0,R1 ; ahn8_fs_write.c:2136      OR R0,R1
.org 0x5595
    BNE +45 ; ahn8_fs_write.c:2137      BNE L_255
.org 0x5597
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2139      LDI16 RP0,g_blockbuf_0
.org 0x559B
    PUSH16 RP0 ; ahn8_fs_write.c:2140      PUSH16 RP0
.org 0x559D
    LDI16 RP0,0x002E ; ahn8_fs_write.c:2141      LDI16 RP0,0x002E
.org 0x55A1
    PUSH16 RP0 ; ahn8_fs_write.c:2142      PUSH16 RP0
.org 0x55A3
    CALL 0x4C8A ; ahn8_fs_write.c:2143      CALL fn_w_58
.org 0x55A6
    ADJSP +4 ; ahn8_fs_write.c:2144      ADJSP +4
.org 0x55A8
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:2145      LDI16 RP1,0x0000
.org 0x55AC
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2146      CMP16 RP0,RP1
.org 0x55AE
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2147      LDI16 RP0,1
.org 0x55B2
    BNE +4 ; ahn8_fs_write.c:2148      BNE +4
.org 0x55B4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2149      LDI16 RP0,0
.org 0x55B8
    OR R0,R1 ; ahn8_fs_write.c:2150      OR R0,R1
.org 0x55BA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2151      LDI16 RP0,0
.org 0x55BE
    BEQ +2 ; ahn8_fs_write.c:2152      BEQ +2
.org 0x55C0
    INC16 RP0 ; ahn8_fs_write.c:2153      INC16 RP0
.org 0x55C2
    JR +4 ; ahn8_fs_write.c:2154      JR L_256
.org 0x55C4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2156      LDI16 RP0,1
.org 0x55C8
    OR R0,R1 ; ahn8_fs_write.c:2158      OR R0,R1
.org 0x55CA
    BNE +45 ; ahn8_fs_write.c:2159      BNE L_253
.org 0x55CC
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2162      LDI16 RP0,g_blockbuf_0
.org 0x55D0
    PUSH16 RP0 ; ahn8_fs_write.c:2163      PUSH16 RP0
.org 0x55D2
    LDI16 RP0,0x0030 ; ahn8_fs_write.c:2164      LDI16 RP0,0x0030
.org 0x55D6
    PUSH16 RP0 ; ahn8_fs_write.c:2165      PUSH16 RP0
.org 0x55D8
    CALL 0x4C8A ; ahn8_fs_write.c:2166      CALL fn_w_58
.org 0x55DB
    ADJSP +4 ; ahn8_fs_write.c:2167      ADJSP +4
.org 0x55DD
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:2168      LDI16 RP1,0x0001
.org 0x55E1
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2169      CMP16 RP0,RP1
.org 0x55E3
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2170      LDI16 RP0,1
.org 0x55E7
    BNE +4 ; ahn8_fs_write.c:2171      BNE +4
.org 0x55E9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2172      LDI16 RP0,0
.org 0x55ED
    OR R0,R1 ; ahn8_fs_write.c:2174      OR R0,R1
.org 0x55EF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2175      LDI16 RP0,0
.org 0x55F3
    BEQ +2 ; ahn8_fs_write.c:2176      BEQ +2
.org 0x55F5
    INC16 RP0 ; ahn8_fs_write.c:2177      INC16 RP0
.org 0x55F7
    JR +4 ; ahn8_fs_write.c:2178      JR L_254
.org 0x55F9
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2180      LDI16 RP0,1
.org 0x55FD
    OR R0,R1 ; ahn8_fs_write.c:2183      OR R0,R1
.org 0x55FF
    BNE +45 ; ahn8_fs_write.c:2184      BNE L_251
.org 0x5601
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2186      LDI16 RP0,g_blockbuf_0
.org 0x5605
    PUSH16 RP0 ; ahn8_fs_write.c:2187      PUSH16 RP0
.org 0x5607
    LDI16 RP0,0x0032 ; ahn8_fs_write.c:2188      LDI16 RP0,0x0032
.org 0x560B
    PUSH16 RP0 ; ahn8_fs_write.c:2189      PUSH16 RP0
.org 0x560D
    CALL 0x4C8A ; ahn8_fs_write.c:2190      CALL fn_w_58
.org 0x5610
    ADJSP +4 ; ahn8_fs_write.c:2191      ADJSP +4
.org 0x5612
    LDI16 RP1,0x0006 ; ahn8_fs_write.c:2192      LDI16 RP1,0x0006
.org 0x5616
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2193      CMP16 RP0,RP1
.org 0x5618
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2194      LDI16 RP0,1
.org 0x561C
    BNE +4 ; ahn8_fs_write.c:2195      BNE +4
.org 0x561E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2196      LDI16 RP0,0
.org 0x5622
    OR R0,R1 ; ahn8_fs_write.c:2197      OR R0,R1
.org 0x5624
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2198      LDI16 RP0,0
.org 0x5628
    BEQ +2 ; ahn8_fs_write.c:2199      BEQ +2
.org 0x562A
    INC16 RP0 ; ahn8_fs_write.c:2200      INC16 RP0
.org 0x562C
    JR +4 ; ahn8_fs_write.c:2201      JR L_252
.org 0x562E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2203      LDI16 RP0,1
.org 0x5632
    OR R0,R1 ; ahn8_fs_write.c:2206      OR R0,R1
.org 0x5634
    BEQ +7 ; ahn8_fs_write.c:2207      BEQ L_249
.org 0x5636
    LDI16 RP0,0x010A ; ahn8_fs_write.c:2210      LDI16 RP0,0x010A
.org 0x563A
    JMP 0x578B ; ahn8_fs_write.c:2211      JMP L_231
.org 0x563D
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2214      LD16 RP0,[g_parent_1046]
.org 0x5641
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:2215      LDI16 RP1,0x0002
.org 0x5645
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2216      CMP16 RP0,RP1
.org 0x5647
    BNE +3 ; ahn8_fs_write.c:2217      BNE +3
.org 0x5649
    JMP 0x5781 ; ahn8_fs_write.c:2218      JMP L_271
.org 0x564C
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2220      LD16 RP0,[g_parent_1046]
.org 0x5650
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:2221      LDI16 RP1,0x0003
.org 0x5654
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2222      CMP16 RP0,RP1
.org 0x5656
    BLO +32 ; ahn8_fs_write.c:2223      BLO L_276
.org 0x5658
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2225      LD16 RP0,[g_parent_1046]
.org 0x565C
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:2226      LDI16 RP1,0x1000
.org 0x5660
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2227      CMP16 RP0,RP1
.org 0x5662
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2228      LDI16 RP0,1
.org 0x5666
    BHS +4 ; ahn8_fs_write.c:2229      BHS +4
.org 0x5668
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2230      LDI16 RP0,0
.org 0x566C
    OR R0,R1 ; ahn8_fs_write.c:2231      OR R0,R1
.org 0x566E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2232      LDI16 RP0,0
.org 0x5672
    BEQ +2 ; ahn8_fs_write.c:2233      BEQ +2
.org 0x5674
    INC16 RP0 ; ahn8_fs_write.c:2234      INC16 RP0
.org 0x5676
    JR +4 ; ahn8_fs_write.c:2235      JR L_277
.org 0x5678
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2237      LDI16 RP0,1
.org 0x567C
    OR R0,R1 ; ahn8_fs_write.c:2239      OR R0,R1
.org 0x567E
    BEQ +7 ; ahn8_fs_write.c:2240      BEQ L_274
.org 0x5680
    LDI16 RP0,0x010A ; ahn8_fs_write.c:2242      LDI16 RP0,0x010A
.org 0x5684
    JMP 0x578B ; ahn8_fs_write.c:2243      JMP L_231
.org 0x5687
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:2246      LDI16 RP0,0x0460
.org 0x568B
    LD16 RP1,[0x9013] ; ahn8_fs_write.c:2247      LD16 RP1,[g_parent_1046]
.org 0x568F
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2248      ADD16 RP0,RP1
.org 0x5691
    PUSH16 RP0 ; ahn8_fs_write.c:2249      PUSH16 RP0
.org 0x5693
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2250      LDI16 RP0,g_blockbuf_0
.org 0x5697
    PUSH16 RP0 ; ahn8_fs_write.c:2251      PUSH16 RP0
.org 0x5699
    CALL 0x4C0C ; ahn8_fs_write.c:2252      CALL fn_rd_56
.org 0x569C
    ADJSP +4 ; ahn8_fs_write.c:2253      ADJSP +4
.org 0x569E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2254      STXI16 [RP3+0],RP0
.org 0x56A1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2255      LDXI16 RP0,[RP3+0]
.org 0x56A4
    OR R0,R1 ; ahn8_fs_write.c:2256      OR R0,R1
.org 0x56A6
    BEQ +6 ; ahn8_fs_write.c:2257      BEQ L_278
.org 0x56A8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2259      LDXI16 RP0,[RP3+0]
.org 0x56AB
    JMP 0x578B ; ahn8_fs_write.c:2260      JMP L_231
.org 0x56AE
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2263      LDI16 RP0,g_blockbuf_0
.org 0x56B2
    LDX R0,[RP0] ; ahn8_fs_write.c:2264      LDX R0,[RP0]
.org 0x56B4
    LDI R1,0x00 ; ahn8_fs_write.c:2265      LDI R1,0
.org 0x56B7
    LDI16 RP1,0x002E ; ahn8_fs_write.c:2266      LDI16 RP1,0x002E
.org 0x56BB
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2267      CMP16 RP0,RP1
.org 0x56BD
    BNE +39 ; ahn8_fs_write.c:2268      BNE L_288
.org 0x56BF
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2270      LDI16 RP0,g_blockbuf_0
.org 0x56C3
    INC16 RP0 ; ahn8_fs_write.c:2271      INC16 RP0
.org 0x56C5
    LDX R0,[RP0] ; ahn8_fs_write.c:2272      LDX R0,[RP0]
.org 0x56C7
    LDI R1,0x00 ; ahn8_fs_write.c:2273      LDI R1,0
.org 0x56CA
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:2274      LDI16 RP1,0x0020
.org 0x56CE
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2275      CMP16 RP0,RP1
.org 0x56D0
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2276      LDI16 RP0,1
.org 0x56D4
    BNE +4 ; ahn8_fs_write.c:2277      BNE +4
.org 0x56D6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2278      LDI16 RP0,0
.org 0x56DA
    OR R0,R1 ; ahn8_fs_write.c:2279      OR R0,R1
.org 0x56DC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2280      LDI16 RP0,0
.org 0x56E0
    BEQ +2 ; ahn8_fs_write.c:2281      BEQ +2
.org 0x56E2
    INC16 RP0 ; ahn8_fs_write.c:2282      INC16 RP0
.org 0x56E4
    JR +4 ; ahn8_fs_write.c:2283      JR L_289
.org 0x56E6
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2285      LDI16 RP0,1
.org 0x56EA
    OR R0,R1 ; ahn8_fs_write.c:2287      OR R0,R1
.org 0x56EC
    BNE +43 ; ahn8_fs_write.c:2288      BNE L_286
.org 0x56EE
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2290      LDI16 RP0,g_blockbuf_0
.org 0x56F2
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2291      LDI16 RP1,0x000B
.org 0x56F6
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2292      ADD16 RP0,RP1
.org 0x56F8
    LDX R0,[RP0] ; ahn8_fs_write.c:2293      LDX R0,[RP0]
.org 0x56FA
    LDI R1,0x00 ; ahn8_fs_write.c:2294      LDI R1,0
.org 0x56FD
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:2295      LDI16 RP1,0x0010
.org 0x5701
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2296      CMP16 RP0,RP1
.org 0x5703
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2297      LDI16 RP0,1
.org 0x5707
    BNE +4 ; ahn8_fs_write.c:2298      BNE +4
.org 0x5709
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2299      LDI16 RP0,0
.org 0x570D
    OR R0,R1 ; ahn8_fs_write.c:2300      OR R0,R1
.org 0x570F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2301      LDI16 RP0,0
.org 0x5713
    BEQ +2 ; ahn8_fs_write.c:2302      BEQ +2
.org 0x5715
    INC16 RP0 ; ahn8_fs_write.c:2303      INC16 RP0
.org 0x5717
    JR +4 ; ahn8_fs_write.c:2304      JR L_287
.org 0x5719
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2306      LDI16 RP0,1
.org 0x571D
    OR R0,R1 ; ahn8_fs_write.c:2308      OR R0,R1
.org 0x571F
    BNE +29 ; ahn8_fs_write.c:2309      BNE L_284
.org 0x5721
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2311      LDI16 RP0,g_blockbuf_0
.org 0x5725
    PUSH16 RP0 ; ahn8_fs_write.c:2312      PUSH16 RP0
.org 0x5727
    LDI16 RP0,0x0014 ; ahn8_fs_write.c:2313      LDI16 RP0,0x0014
.org 0x572B
    PUSH16 RP0 ; ahn8_fs_write.c:2314      PUSH16 RP0
.org 0x572D
    CALL 0x4C8A ; ahn8_fs_write.c:2315      CALL fn_w_58
.org 0x5730
    ADJSP +4 ; ahn8_fs_write.c:2316      ADJSP +4
.org 0x5732
    OR R0,R1 ; ahn8_fs_write.c:2317      OR R0,R1
.org 0x5734
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2318      LDI16 RP0,0
.org 0x5738
    BEQ +2 ; ahn8_fs_write.c:2319      BEQ +2
.org 0x573A
    INC16 RP0 ; ahn8_fs_write.c:2320      INC16 RP0
.org 0x573C
    JR +4 ; ahn8_fs_write.c:2321      JR L_285
.org 0x573E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2323      LDI16 RP0,1
.org 0x5742
    OR R0,R1 ; ahn8_fs_write.c:2325      OR R0,R1
.org 0x5744
    BNE +45 ; ahn8_fs_write.c:2326      BNE L_282
.org 0x5746
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2328      LDI16 RP0,g_blockbuf_0
.org 0x574A
    PUSH16 RP0 ; ahn8_fs_write.c:2329      PUSH16 RP0
.org 0x574C
    LDI16 RP0,0x001A ; ahn8_fs_write.c:2330      LDI16 RP0,0x001A
.org 0x5750
    PUSH16 RP0 ; ahn8_fs_write.c:2331      PUSH16 RP0
.org 0x5752
    CALL 0x4C8A ; ahn8_fs_write.c:2332      CALL fn_w_58
.org 0x5755
    ADJSP +4 ; ahn8_fs_write.c:2333      ADJSP +4
.org 0x5757
    LD16 RP1,[0x9013] ; ahn8_fs_write.c:2334      LD16 RP1,[g_parent_1046]
.org 0x575B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2335      CMP16 RP0,RP1
.org 0x575D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2336      LDI16 RP0,1
.org 0x5761
    BNE +4 ; ahn8_fs_write.c:2337      BNE +4
.org 0x5763
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2338      LDI16 RP0,0
.org 0x5767
    OR R0,R1 ; ahn8_fs_write.c:2339      OR R0,R1
.org 0x5769
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2340      LDI16 RP0,0
.org 0x576D
    BEQ +2 ; ahn8_fs_write.c:2341      BEQ +2
.org 0x576F
    INC16 RP0 ; ahn8_fs_write.c:2342      INC16 RP0
.org 0x5771
    JR +4 ; ahn8_fs_write.c:2343      JR L_283
.org 0x5773
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2345      LDI16 RP0,1
.org 0x5777
    OR R0,R1 ; ahn8_fs_write.c:2347      OR R0,R1
.org 0x5779
    BEQ +6 ; ahn8_fs_write.c:2348      BEQ L_280
.org 0x577B
    LDI16 RP0,0x010A ; ahn8_fs_write.c:2350      LDI16 RP0,0x010A
.org 0x577F
    JR +10 ; ahn8_fs_write.c:2351      JR L_231
.org 0x5781
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2356      LDI16 RP0,0x0000
.org 0x5785
    JR +4 ; ahn8_fs_write.c:2357      JR L_231
.org 0x5787
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2359      LDI16 RP0,0
.org 0x578B
    LDI16 RP1,0x000A ; ahn8_fs_write.c:2361      LDI16 RP1,10
.org 0x578F
    ADD16 RP3,RP1 ; ahn8_fs_write.c:2362      ADD16 RP3,RP1
.org 0x5791
    RET ; ahn8_fs_write.c:2363      RET
.org 0x5792
    LDI16 RP1,0x000D ; ahn8_fs_write.c:2367      LDI16 RP1,13
.org 0x5796
    SUB16 RP3,RP1 ; ahn8_fs_write.c:2368      SUB16 RP3,RP1
.org 0x5798
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:2369      LDI16 RP1,0xA000
.org 0x579C
    CMP16 RP3,RP1 ; ahn8_fs_write.c:2370      CMP16 RP3,RP1
.org 0x579E
    BHS +3 ; ahn8_fs_write.c:2371      BHS +3
.org 0x57A0
    JMP 0x6B0C ; ahn8_fs_write.c:2372      JMP __frame_fault
.org 0x57A3
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:2373      LDS16 RP0,[SP+4]
.org 0x57A6
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2374      STXI16 [RP3+0],RP0
.org 0x57A9
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:2375      LDS16 RP0,[SP+2]
.org 0x57AC
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:2376      STXI16 [RP3+2],RP0
.org 0x57AF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2380      LDI16 RP0,0x0000
.org 0x57B3
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2381      STXI16 [RP3+6],RP0
.org 0x57B6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2383      LDI16 RP0,0x0000
.org 0x57BA
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:2384      STXI16 [RP3+8],RP0
.org 0x57BD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2386      LDI16 RP0,0x0000
.org 0x57C1
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:2387      STXI16 [RP3+10],RP0
.org 0x57C4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2391      LDI16 RP0,0x0000
.org 0x57C8
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:2392      STXI16 [RP3+4],RP0
.org 0x57CB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:2394      LDXI16 RP0,[RP3+4]
.org 0x57CE
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2395      LDI16 RP1,0x000B
.org 0x57D2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2396      CMP16 RP0,RP1
.org 0x57D4
    BHS +35 ; ahn8_fs_write.c:2397      BHS L_301
.org 0x57D6
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2399      LDXI16 RP0,[RP3+2]
.org 0x57D9
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:2400      LDXI16 RP1,[RP3+4]
.org 0x57DC
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2401      ADD16 RP0,RP1
.org 0x57DE
    PUSH16 RP0 ; ahn8_fs_write.c:2402      PUSH16 RP0
.org 0x57E0
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:2403      LDI16 RP0,0x0020
.org 0x57E4
    LDI R1,0x00 ; ahn8_fs_write.c:2404      LDI R1,0
.org 0x57E7
    POP16 RP1 ; ahn8_fs_write.c:2405      POP16 RP1
.org 0x57E9
    STX [RP1],R0 ; ahn8_fs_write.c:2406      STX [RP1],R0
.org 0x57EB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:2408      LDXI16 RP0,[RP3+4]
.org 0x57EE
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2409      MOV16 RP2,RP0
.org 0x57F0
    INC16 RP0 ; ahn8_fs_write.c:2410      INC16 RP0
.org 0x57F2
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:2411      STXI16 [RP3+4],RP0
.org 0x57F5
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2412      MOV16 RP0,RP2
.org 0x57F7
    JR -46 ; ahn8_fs_write.c:2413      JR L_299
.org 0x57F9
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2418      LDXI16 RP0,[RP3+0]
.org 0x57FC
    LDX R0,[RP0] ; ahn8_fs_write.c:2419      LDX R0,[RP0]
.org 0x57FE
    LDI R1,0x00 ; ahn8_fs_write.c:2420      LDI R1,0
.org 0x5801
    OR R0,R1 ; ahn8_fs_write.c:2421      OR R0,R1
.org 0x5803
    BNE +3 ; ahn8_fs_write.c:2422      BNE +3
.org 0x5805
    JMP 0x5A1D ; ahn8_fs_write.c:2423      JMP L_305
.org 0x5808
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2425      LDXI16 RP0,[RP3+0]
.org 0x580B
    LDX R0,[RP0] ; ahn8_fs_write.c:2426      LDX R0,[RP0]
.org 0x580D
    LDI R1,0x00 ; ahn8_fs_write.c:2427      LDI R1,0
.org 0x5810
    LDI R1,0x00 ; ahn8_fs_write.c:2428      LDI R1,0
.org 0x5813
    LDI R1,0x00 ; ahn8_fs_write.c:2429      LDI R1,0
.org 0x5816
    STXI [RP3+12],R0 ; ahn8_fs_write.c:2430      STXI [RP3+12],R0
.org 0x5819
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2431      LDXI16 RP0,[RP3+0]
.org 0x581C
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2432      MOV16 RP2,RP0
.org 0x581E
    INC16 RP0 ; ahn8_fs_write.c:2433      INC16 RP0
.org 0x5820
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2434      STXI16 [RP3+0],RP0
.org 0x5823
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2435      MOV16 RP0,RP2
.org 0x5825
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2437      LDXI R0,[RP3+12]
.org 0x5828
    LDI R1,0x00 ; ahn8_fs_write.c:2438      LDI R1,0
.org 0x582B
    LDI16 RP1,0x002E ; ahn8_fs_write.c:2439      LDI16 RP1,0x002E
.org 0x582F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2440      CMP16 RP0,RP1
.org 0x5831
    BNE +57 ; ahn8_fs_write.c:2441      BNE L_307
.org 0x5833
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2443      LDXI16 RP0,[RP3+10]
.org 0x5836
    OR R0,R1 ; ahn8_fs_write.c:2444      OR R0,R1
.org 0x5838
    BNE +25 ; ahn8_fs_write.c:2445      BNE L_312
.org 0x583A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2447      LDXI16 RP0,[RP3+6]
.org 0x583D
    OR R0,R1 ; ahn8_fs_write.c:2448      OR R0,R1
.org 0x583F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2449      LDI16 RP0,0
.org 0x5843
    BNE +2 ; ahn8_fs_write.c:2450      BNE +2
.org 0x5845
    INC16 RP0 ; ahn8_fs_write.c:2451      INC16 RP0
.org 0x5847
    OR R0,R1 ; ahn8_fs_write.c:2452      OR R0,R1
.org 0x5849
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2453      LDI16 RP0,0
.org 0x584D
    BEQ +2 ; ahn8_fs_write.c:2454      BEQ +2
.org 0x584F
    INC16 RP0 ; ahn8_fs_write.c:2455      INC16 RP0
.org 0x5851
    JR +4 ; ahn8_fs_write.c:2456      JR L_313
.org 0x5853
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2458      LDI16 RP0,1
.org 0x5857
    OR R0,R1 ; ahn8_fs_write.c:2460      OR R0,R1
.org 0x5859
    BEQ +7 ; ahn8_fs_write.c:2461      BEQ L_310
.org 0x585B
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2463      LDI16 RP0,0x0101
.org 0x585F
    JMP 0x5A76 ; ahn8_fs_write.c:2464      JMP L_290
.org 0x5862
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2466      LDI16 RP0,0x0001
.org 0x5866
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:2467      STXI16 [RP3+10],RP0
.org 0x5869
    JMP 0x5A1A ; ahn8_fs_write.c:2468      JMP L_304
.org 0x586C
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2472      LDXI R0,[RP3+12]
.org 0x586F
    LDI R1,0x00 ; ahn8_fs_write.c:2473      LDI R1,0
.org 0x5872
    LDI16 RP1,0x0061 ; ahn8_fs_write.c:2474      LDI16 RP1,0x0061
.org 0x5876
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2475      CMP16 RP0,RP1
.org 0x5878
    BLT +34 ; ahn8_fs_write.c:2476      BLT L_316
.org 0x587A
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2478      LDXI R0,[RP3+12]
.org 0x587D
    LDI R1,0x00 ; ahn8_fs_write.c:2479      LDI R1,0
.org 0x5880
    LDI16 RP1,0x007A ; ahn8_fs_write.c:2480      LDI16 RP1,0x007A
.org 0x5884
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2481      CMP16 RP0,RP1
.org 0x5886
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2482      LDI16 RP0,1
.org 0x588A
    BLE +4 ; ahn8_fs_write.c:2483      BLE +4
.org 0x588C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2484      LDI16 RP0,0
.org 0x5890
    OR R0,R1 ; ahn8_fs_write.c:2485      OR R0,R1
.org 0x5892
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2486      LDI16 RP0,0
.org 0x5896
    BEQ +2 ; ahn8_fs_write.c:2487      BEQ +2
.org 0x5898
    INC16 RP0 ; ahn8_fs_write.c:2488      INC16 RP0
.org 0x589A
    JR +4 ; ahn8_fs_write.c:2489      JR L_317
.org 0x589C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2491      LDI16 RP0,0
.org 0x58A0
    OR R0,R1 ; ahn8_fs_write.c:2493      OR R0,R1
.org 0x58A2
    BEQ +18 ; ahn8_fs_write.c:2494      BEQ L_314
.org 0x58A4
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2496      LDXI R0,[RP3+12]
.org 0x58A7
    LDI R1,0x00 ; ahn8_fs_write.c:2497      LDI R1,0
.org 0x58AA
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:2498      LDI16 RP1,0x0020
.org 0x58AE
    SUB16 RP0,RP1 ; ahn8_fs_write.c:2499      SUB16 RP0,RP1
.org 0x58B0
    LDI R1,0x00 ; ahn8_fs_write.c:2500      LDI R1,0
.org 0x58B3
    STXI [RP3+12],R0 ; ahn8_fs_write.c:2501      STXI [RP3+12],R0
.org 0x58B6
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2504      LDXI R0,[RP3+12]
.org 0x58B9
    LDI R1,0x00 ; ahn8_fs_write.c:2505      LDI R1,0
.org 0x58BC
    LDI16 RP1,0x0041 ; ahn8_fs_write.c:2506      LDI16 RP1,0x0041
.org 0x58C0
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2507      CMP16 RP0,RP1
.org 0x58C2
    BLT +34 ; ahn8_fs_write.c:2508      BLT L_326
.org 0x58C4
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2510      LDXI R0,[RP3+12]
.org 0x58C7
    LDI R1,0x00 ; ahn8_fs_write.c:2511      LDI R1,0
.org 0x58CA
    LDI16 RP1,0x005A ; ahn8_fs_write.c:2512      LDI16 RP1,0x005A
.org 0x58CE
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2513      CMP16 RP0,RP1
.org 0x58D0
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2514      LDI16 RP0,1
.org 0x58D4
    BLE +4 ; ahn8_fs_write.c:2515      BLE +4
.org 0x58D6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2516      LDI16 RP0,0
.org 0x58DA
    OR R0,R1 ; ahn8_fs_write.c:2517      OR R0,R1
.org 0x58DC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2518      LDI16 RP0,0
.org 0x58E0
    BEQ +2 ; ahn8_fs_write.c:2519      BEQ +2
.org 0x58E2
    INC16 RP0 ; ahn8_fs_write.c:2520      INC16 RP0
.org 0x58E4
    JR +4 ; ahn8_fs_write.c:2521      JR L_327
.org 0x58E6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2523      LDI16 RP0,0
.org 0x58EA
    OR R0,R1 ; ahn8_fs_write.c:2525      OR R0,R1
.org 0x58EC
    BNE +64 ; ahn8_fs_write.c:2526      BNE L_324
.org 0x58EE
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2528      LDXI R0,[RP3+12]
.org 0x58F1
    LDI R1,0x00 ; ahn8_fs_write.c:2529      LDI R1,0
.org 0x58F4
    LDI16 RP1,0x0030 ; ahn8_fs_write.c:2530      LDI16 RP1,0x0030
.org 0x58F8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2531      CMP16 RP0,RP1
.org 0x58FA
    BLT +34 ; ahn8_fs_write.c:2532      BLT L_328
.org 0x58FC
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2534      LDXI R0,[RP3+12]
.org 0x58FF
    LDI R1,0x00 ; ahn8_fs_write.c:2535      LDI R1,0
.org 0x5902
    LDI16 RP1,0x0039 ; ahn8_fs_write.c:2536      LDI16 RP1,0x0039
.org 0x5906
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2537      CMP16 RP0,RP1
.org 0x5908
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2538      LDI16 RP0,1
.org 0x590C
    BLE +4 ; ahn8_fs_write.c:2539      BLE +4
.org 0x590E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2540      LDI16 RP0,0
.org 0x5912
    OR R0,R1 ; ahn8_fs_write.c:2541      OR R0,R1
.org 0x5914
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2542      LDI16 RP0,0
.org 0x5918
    BEQ +2 ; ahn8_fs_write.c:2543      BEQ +2
.org 0x591A
    INC16 RP0 ; ahn8_fs_write.c:2544      INC16 RP0
.org 0x591C
    JR +4 ; ahn8_fs_write.c:2545      JR L_329
.org 0x591E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2547      LDI16 RP0,0
.org 0x5922
    OR R0,R1 ; ahn8_fs_write.c:2549      OR R0,R1
.org 0x5924
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2550      LDI16 RP0,0
.org 0x5928
    BEQ +2 ; ahn8_fs_write.c:2551      BEQ +2
.org 0x592A
    INC16 RP0 ; ahn8_fs_write.c:2552      INC16 RP0
.org 0x592C
    JR +4 ; ahn8_fs_write.c:2553      JR L_325
.org 0x592E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2555      LDI16 RP0,1
.org 0x5932
    OR R0,R1 ; ahn8_fs_write.c:2557      OR R0,R1
.org 0x5934
    BNE +34 ; ahn8_fs_write.c:2558      BNE L_322
.org 0x5936
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2560      LDXI R0,[RP3+12]
.org 0x5939
    LDI R1,0x00 ; ahn8_fs_write.c:2561      LDI R1,0
.org 0x593C
    LDI16 RP1,0x005F ; ahn8_fs_write.c:2562      LDI16 RP1,0x005F
.org 0x5940
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2563      CMP16 RP0,RP1
.org 0x5942
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2564      LDI16 RP0,1
.org 0x5946
    BEQ +4 ; ahn8_fs_write.c:2565      BEQ +4
.org 0x5948
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2566      LDI16 RP0,0
.org 0x594C
    OR R0,R1 ; ahn8_fs_write.c:2567      OR R0,R1
.org 0x594E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2568      LDI16 RP0,0
.org 0x5952
    BEQ +2 ; ahn8_fs_write.c:2569      BEQ +2
.org 0x5954
    INC16 RP0 ; ahn8_fs_write.c:2570      INC16 RP0
.org 0x5956
    JR +4 ; ahn8_fs_write.c:2571      JR L_323
.org 0x5958
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2573      LDI16 RP0,1
.org 0x595C
    OR R0,R1 ; ahn8_fs_write.c:2575      OR R0,R1
.org 0x595E
    BNE +34 ; ahn8_fs_write.c:2576      BNE L_320
.org 0x5960
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2578      LDXI R0,[RP3+12]
.org 0x5963
    LDI R1,0x00 ; ahn8_fs_write.c:2579      LDI R1,0
.org 0x5966
    LDI16 RP1,0x002D ; ahn8_fs_write.c:2580      LDI16 RP1,0x002D
.org 0x596A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2581      CMP16 RP0,RP1
.org 0x596C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2582      LDI16 RP0,1
.org 0x5970
    BEQ +4 ; ahn8_fs_write.c:2583      BEQ +4
.org 0x5972
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2584      LDI16 RP0,0
.org 0x5976
    OR R0,R1 ; ahn8_fs_write.c:2585      OR R0,R1
.org 0x5978
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2586      LDI16 RP0,0
.org 0x597C
    BEQ +2 ; ahn8_fs_write.c:2587      BEQ +2
.org 0x597E
    INC16 RP0 ; ahn8_fs_write.c:2588      INC16 RP0
.org 0x5980
    JR +4 ; ahn8_fs_write.c:2589      JR L_321
.org 0x5982
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2591      LDI16 RP0,1
.org 0x5986
    OR R0,R1 ; ahn8_fs_write.c:2593      OR R0,R1
.org 0x5988
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2594      LDI16 RP0,0
.org 0x598C
    BNE +2 ; ahn8_fs_write.c:2595      BNE +2
.org 0x598E
    INC16 RP0 ; ahn8_fs_write.c:2596      INC16 RP0
.org 0x5990
    OR R0,R1 ; ahn8_fs_write.c:2597      OR R0,R1
.org 0x5992
    BEQ +7 ; ahn8_fs_write.c:2598      BEQ L_318
.org 0x5994
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2600      LDI16 RP0,0x0101
.org 0x5998
    JMP 0x5A76 ; ahn8_fs_write.c:2601      JMP L_290
.org 0x599B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2604      LDXI16 RP0,[RP3+10]
.org 0x599E
    OR R0,R1 ; ahn8_fs_write.c:2605      OR R0,R1
.org 0x59A0
    BEQ +67 ; ahn8_fs_write.c:2606      BEQ L_330
.org 0x59A2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2608      LDXI16 RP0,[RP3+8]
.org 0x59A5
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:2609      LDI16 RP1,0x0003
.org 0x59A9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2610      CMP16 RP0,RP1
.org 0x59AB
    BNE +7 ; ahn8_fs_write.c:2611      BNE L_333
.org 0x59AD
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2613      LDI16 RP0,0x0101
.org 0x59B1
    JMP 0x5A76 ; ahn8_fs_write.c:2614      JMP L_290
.org 0x59B4
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2616      LDXI16 RP0,[RP3+2]
.org 0x59B7
    PUSH16 RP0 ; ahn8_fs_write.c:2617      PUSH16 RP0
.org 0x59B9
    LDI16 RP0,0x0008 ; ahn8_fs_write.c:2618      LDI16 RP0,0x0008
.org 0x59BD
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:2619      LDXI16 RP1,[RP3+8]
.org 0x59C0
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2620      ADD16 RP0,RP1
.org 0x59C2
    MOV16 RP1,RP0 ; ahn8_fs_write.c:2621      MOV16 RP1,RP0
.org 0x59C4
    POP16 RP0 ; ahn8_fs_write.c:2622      POP16 RP0
.org 0x59C6
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2623      ADD16 RP0,RP1
.org 0x59C8
    PUSH16 RP0 ; ahn8_fs_write.c:2624      PUSH16 RP0
.org 0x59CA
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2625      LDXI R0,[RP3+12]
.org 0x59CD
    LDI R1,0x00 ; ahn8_fs_write.c:2626      LDI R1,0
.org 0x59D0
    LDI R1,0x00 ; ahn8_fs_write.c:2627      LDI R1,0
.org 0x59D3
    POP16 RP1 ; ahn8_fs_write.c:2628      POP16 RP1
.org 0x59D5
    STX [RP1],R0 ; ahn8_fs_write.c:2629      STX [RP1],R0
.org 0x59D7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2630      LDXI16 RP0,[RP3+8]
.org 0x59DA
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2631      MOV16 RP2,RP0
.org 0x59DC
    INC16 RP0 ; ahn8_fs_write.c:2632      INC16 RP0
.org 0x59DE
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:2633      STXI16 [RP3+8],RP0
.org 0x59E1
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2634      MOV16 RP0,RP2
.org 0x59E3
    JR +53 ; ahn8_fs_write.c:2636      JR L_331
.org 0x59E5
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2639      LDXI16 RP0,[RP3+6]
.org 0x59E8
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:2640      LDI16 RP1,0x0008
.org 0x59EC
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2641      CMP16 RP0,RP1
.org 0x59EE
    BNE +7 ; ahn8_fs_write.c:2642      BNE L_336
.org 0x59F0
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2644      LDI16 RP0,0x0101
.org 0x59F4
    JMP 0x5A76 ; ahn8_fs_write.c:2645      JMP L_290
.org 0x59F7
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2647      LDXI16 RP0,[RP3+2]
.org 0x59FA
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:2648      LDXI16 RP1,[RP3+6]
.org 0x59FD
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2649      ADD16 RP0,RP1
.org 0x59FF
    PUSH16 RP0 ; ahn8_fs_write.c:2650      PUSH16 RP0
.org 0x5A01
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2651      LDXI R0,[RP3+12]
.org 0x5A04
    LDI R1,0x00 ; ahn8_fs_write.c:2652      LDI R1,0
.org 0x5A07
    LDI R1,0x00 ; ahn8_fs_write.c:2653      LDI R1,0
.org 0x5A0A
    POP16 RP1 ; ahn8_fs_write.c:2654      POP16 RP1
.org 0x5A0C
    STX [RP1],R0 ; ahn8_fs_write.c:2655      STX [RP1],R0
.org 0x5A0E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2656      LDXI16 RP0,[RP3+6]
.org 0x5A11
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2657      MOV16 RP2,RP0
.org 0x5A13
    INC16 RP0 ; ahn8_fs_write.c:2658      INC16 RP0
.org 0x5A15
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2659      STXI16 [RP3+6],RP0
.org 0x5A18
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2660      MOV16 RP0,RP2
.org 0x5A1A
    JMP 0x57F9 ; ahn8_fs_write.c:2666      JMP L_303
.org 0x5A1D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2670      LDXI16 RP0,[RP3+6]
.org 0x5A20
    OR R0,R1 ; ahn8_fs_write.c:2671      OR R0,R1
.org 0x5A22
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2672      LDI16 RP0,0
.org 0x5A26
    BNE +2 ; ahn8_fs_write.c:2673      BNE +2
.org 0x5A28
    INC16 RP0 ; ahn8_fs_write.c:2674      INC16 RP0
.org 0x5A2A
    OR R0,R1 ; ahn8_fs_write.c:2675      OR R0,R1
.org 0x5A2C
    BNE +48 ; ahn8_fs_write.c:2676      BNE L_340
.org 0x5A2E
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2678      LDXI16 RP0,[RP3+10]
.org 0x5A31
    OR R0,R1 ; ahn8_fs_write.c:2679      OR R0,R1
.org 0x5A33
    BEQ +25 ; ahn8_fs_write.c:2680      BEQ L_342
.org 0x5A35
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2682      LDXI16 RP0,[RP3+8]
.org 0x5A38
    OR R0,R1 ; ahn8_fs_write.c:2683      OR R0,R1
.org 0x5A3A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2684      LDI16 RP0,0
.org 0x5A3E
    BNE +2 ; ahn8_fs_write.c:2685      BNE +2
.org 0x5A40
    INC16 RP0 ; ahn8_fs_write.c:2686      INC16 RP0
.org 0x5A42
    OR R0,R1 ; ahn8_fs_write.c:2687      OR R0,R1
.org 0x5A44
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2688      LDI16 RP0,0
.org 0x5A48
    BEQ +2 ; ahn8_fs_write.c:2689      BEQ +2
.org 0x5A4A
    INC16 RP0 ; ahn8_fs_write.c:2690      INC16 RP0
.org 0x5A4C
    JR +4 ; ahn8_fs_write.c:2691      JR L_343
.org 0x5A4E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2693      LDI16 RP0,0
.org 0x5A52
    OR R0,R1 ; ahn8_fs_write.c:2695      OR R0,R1
.org 0x5A54
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2696      LDI16 RP0,0
.org 0x5A58
    BEQ +2 ; ahn8_fs_write.c:2697      BEQ +2
.org 0x5A5A
    INC16 RP0 ; ahn8_fs_write.c:2698      INC16 RP0
.org 0x5A5C
    JR +4 ; ahn8_fs_write.c:2699      JR L_341
.org 0x5A5E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2701      LDI16 RP0,1
.org 0x5A62
    OR R0,R1 ; ahn8_fs_write.c:2703      OR R0,R1
.org 0x5A64
    BEQ +6 ; ahn8_fs_write.c:2704      BEQ L_338
.org 0x5A66
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2706      LDI16 RP0,0x0101
.org 0x5A6A
    JR +10 ; ahn8_fs_write.c:2707      JR L_290
.org 0x5A6C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2710      LDI16 RP0,0x0000
.org 0x5A70
    JR +4 ; ahn8_fs_write.c:2711      JR L_290
.org 0x5A72
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2713      LDI16 RP0,0
.org 0x5A76
    LDI16 RP1,0x000D ; ahn8_fs_write.c:2715      LDI16 RP1,13
.org 0x5A7A
    ADD16 RP3,RP1 ; ahn8_fs_write.c:2716      ADD16 RP3,RP1
.org 0x5A7C
    RET ; ahn8_fs_write.c:2717      RET
.org 0x5A7D
    LDI16 RP1,0x000E ; ahn8_fs_write.c:2721      LDI16 RP1,14
.org 0x5A81
    SUB16 RP3,RP1 ; ahn8_fs_write.c:2722      SUB16 RP3,RP1
.org 0x5A83
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:2723      LDI16 RP1,0xA000
.org 0x5A87
    CMP16 RP3,RP1 ; ahn8_fs_write.c:2724      CMP16 RP3,RP1
.org 0x5A89
    BHS +3 ; ahn8_fs_write.c:2725      BHS +3
.org 0x5A8B
    JMP 0x6B0C ; ahn8_fs_write.c:2726      JMP __frame_fault
.org 0x5A8E
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:2727      LDS16 RP0,[SP+2]
.org 0x5A91
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2728      STXI16 [RP3+0],RP0
.org 0x5A94
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2733      LDI16 RP0,0x0000
.org 0x5A98
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2734      STXI16 [RP3+6],RP0
.org 0x5A9B
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2736      LD16 RP0,[g_parent_1046]
.org 0x5A9F
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:2737      STXI16 [RP3+8],RP0
.org 0x5AA2
    LDI16 RP0,0x0200 ; ahn8_fs_write.c:2742      LDI16 RP0,0x0200
.org 0x5AA6
    ST16 [0x9015],RP0 ; ahn8_fs_write.c:2743      ST16 [g_slot_1048+0],RP0
.org 0x5AAA
    LDI16 RP0,0x0200 ; ahn8_fs_write.c:2744      LDI16 RP0,0x0200
.org 0x5AAE
    ST16 [0x9017],RP0 ; ahn8_fs_write.c:2745      ST16 [g_free_slot_1050+0],RP0
.org 0x5AB2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2746      LDI16 RP0,0x0000
.org 0x5AB6
    ST16 [0x9019],RP0 ; ahn8_fs_write.c:2747      ST16 [g_associated_lfn_1052+0],RP0
.org 0x5ABA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2748      LDI16 RP0,0x0000
.org 0x5ABE
    ST16 [0x9021],RP0 ; ahn8_fs_write.c:2749      ST16 [g_dir_count_1060+0],RP0
.org 0x5AC2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2750      LDI16 RP0,0x0000
.org 0x5AC6
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:2751      ST16 [g_tail_1058+0],RP0
.org 0x5ACA
    LD16 RP0,[0x9021] ; ahn8_fs_write.c:2754      LD16 RP0,[g_dir_count_1060]
.org 0x5ACE
    INC16 RP0 ; ahn8_fs_write.c:2755      INC16 RP0
.org 0x5AD0
    ST16 [0x9021],RP0 ; ahn8_fs_write.c:2756      ST16 [g_dir_count_1060+0],RP0
.org 0x5AD4
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:2757      LDI16 RP1,0x0008
.org 0x5AD8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2758      CMP16 RP0,RP1
.org 0x5ADA
    BLS +7 ; ahn8_fs_write.c:2759      BLS L_358
.org 0x5ADC
    LDI16 RP0,0x0104 ; ahn8_fs_write.c:2761      LDI16 RP0,0x0104
.org 0x5AE0
    JMP 0x5D72 ; ahn8_fs_write.c:2762      JMP L_344
.org 0x5AE3
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2765      LDXI16 RP0,[RP3+8]
.org 0x5AE6
    PUSH16 RP0 ; ahn8_fs_write.c:2766      PUSH16 RP0
.org 0x5AE8
    LDI16 RP0,0x000A ; ahn8_fs_write.c:2767      LDI16 RP0,10
.org 0x5AEC
    ADD16 RP0,RP3 ; ahn8_fs_write.c:2768      ADD16 RP0,RP3
.org 0x5AEE
    PUSH16 RP0 ; ahn8_fs_write.c:2769      PUSH16 RP0
.org 0x5AF0
    CALL 0x4DC1 ; ahn8_fs_write.c:2770      CALL fn_fat_get_62
.org 0x5AF3
    ADJSP +4 ; ahn8_fs_write.c:2771      ADJSP +4
.org 0x5AF5
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:2772      STXI16 [RP3+12],RP0
.org 0x5AF8
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2773      LDXI16 RP0,[RP3+12]
.org 0x5AFB
    OR R0,R1 ; ahn8_fs_write.c:2774      OR R0,R1
.org 0x5AFD
    BEQ +6 ; ahn8_fs_write.c:2775      BEQ L_360
.org 0x5AFF
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2777      LDXI16 RP0,[RP3+12]
.org 0x5B02
    JMP 0x5D72 ; ahn8_fs_write.c:2778      JMP L_344
.org 0x5B05
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2781      LDXI16 RP0,[RP3+10]
.org 0x5B08
    OR R0,R1 ; ahn8_fs_write.c:2782      OR R0,R1
.org 0x5B0A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2783      LDI16 RP0,0
.org 0x5B0E
    BNE +2 ; ahn8_fs_write.c:2784      BNE +2
.org 0x5B10
    INC16 RP0 ; ahn8_fs_write.c:2785      INC16 RP0
.org 0x5B12
    OR R0,R1 ; ahn8_fs_write.c:2786      OR R0,R1
.org 0x5B14
    BNE +30 ; ahn8_fs_write.c:2787      BNE L_364
.org 0x5B16
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2789      LDXI16 RP0,[RP3+10]
.org 0x5B19
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:2790      LDXI16 RP1,[RP3+8]
.org 0x5B1C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2791      CMP16 RP0,RP1
.org 0x5B1E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2792      LDI16 RP0,1
.org 0x5B22
    BEQ +4 ; ahn8_fs_write.c:2793      BEQ +4
.org 0x5B24
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2794      LDI16 RP0,0
.org 0x5B28
    OR R0,R1 ; ahn8_fs_write.c:2795      OR R0,R1
.org 0x5B2A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2796      LDI16 RP0,0
.org 0x5B2E
    BEQ +2 ; ahn8_fs_write.c:2797      BEQ +2
.org 0x5B30
    INC16 RP0 ; ahn8_fs_write.c:2798      INC16 RP0
.org 0x5B32
    JR +4 ; ahn8_fs_write.c:2799      JR L_365
.org 0x5B34
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2801      LDI16 RP0,1
.org 0x5B38
    OR R0,R1 ; ahn8_fs_write.c:2803      OR R0,R1
.org 0x5B3A
    BEQ +7 ; ahn8_fs_write.c:2804      BEQ L_362
.org 0x5B3C
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:2806      LDI16 RP0,0x0102
.org 0x5B40
    JMP 0x5D72 ; ahn8_fs_write.c:2807      JMP L_344
.org 0x5B43
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:2810      LDI16 RP0,0x0460
.org 0x5B47
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:2811      LDXI16 RP1,[RP3+8]
.org 0x5B4A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2812      ADD16 RP0,RP1
.org 0x5B4C
    PUSH16 RP0 ; ahn8_fs_write.c:2813      PUSH16 RP0
.org 0x5B4E
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2814      LDI16 RP0,g_directory_512
.org 0x5B52
    PUSH16 RP0 ; ahn8_fs_write.c:2815      PUSH16 RP0
.org 0x5B54
    CALL 0x4C0C ; ahn8_fs_write.c:2816      CALL fn_rd_56
.org 0x5B57
    ADJSP +4 ; ahn8_fs_write.c:2817      ADJSP +4
.org 0x5B59
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:2818      STXI16 [RP3+12],RP0
.org 0x5B5C
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2819      LDXI16 RP0,[RP3+12]
.org 0x5B5F
    OR R0,R1 ; ahn8_fs_write.c:2820      OR R0,R1
.org 0x5B61
    BEQ +6 ; ahn8_fs_write.c:2821      BEQ L_366
.org 0x5B63
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2823      LDXI16 RP0,[RP3+12]
.org 0x5B66
    JMP 0x5D72 ; ahn8_fs_write.c:2824      JMP L_344
.org 0x5B69
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2826      LDXI16 RP0,[RP3+8]
.org 0x5B6C
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:2827      ST16 [g_tail_1058+0],RP0
.org 0x5B70
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2829      LDI16 RP0,0x0000
.org 0x5B74
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:2830      STXI16 [RP3+2],RP0
.org 0x5B77
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2832      LDXI16 RP0,[RP3+2]
.org 0x5B7A
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:2833      LDI16 RP1,0x0200
.org 0x5B7E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2834      CMP16 RP0,RP1
.org 0x5B80
    BLO +3 ; ahn8_fs_write.c:2835      BLO +3
.org 0x5B82
    JMP 0x5D45 ; ahn8_fs_write.c:2836      JMP L_371
.org 0x5B85
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2838      LDI16 RP0,g_directory_512
.org 0x5B89
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:2839      LDXI16 RP1,[RP3+2]
.org 0x5B8C
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2840      ADD16 RP0,RP1
.org 0x5B8E
    LDX R0,[RP0] ; ahn8_fs_write.c:2841      LDX R0,[RP0]
.org 0x5B90
    LDI R1,0x00 ; ahn8_fs_write.c:2842      LDI R1,0
.org 0x5B93
    OR R0,R1 ; ahn8_fs_write.c:2843      OR R0,R1
.org 0x5B95
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2844      LDI16 RP0,0
.org 0x5B99
    BNE +2 ; ahn8_fs_write.c:2845      BNE +2
.org 0x5B9B
    INC16 RP0 ; ahn8_fs_write.c:2846      INC16 RP0
.org 0x5B9D
    OR R0,R1 ; ahn8_fs_write.c:2847      OR R0,R1
.org 0x5B9F
    BNE +3 ; ahn8_fs_write.c:2848      BNE +3
.org 0x5BA1
    JMP 0x5C30 ; ahn8_fs_write.c:2849      JMP L_373
.org 0x5BA4
    LD16 RP0,[0x9017] ; ahn8_fs_write.c:2851      LD16 RP0,[g_free_slot_1050]
.org 0x5BA8
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:2852      LDI16 RP1,0x0200
.org 0x5BAC
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2853      CMP16 RP0,RP1
.org 0x5BAE
    BNE +25 ; ahn8_fs_write.c:2854      BNE L_380
.org 0x5BB0
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2856      LDXI16 RP0,[RP3+6]
.org 0x5BB3
    OR R0,R1 ; ahn8_fs_write.c:2857      OR R0,R1
.org 0x5BB5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2858      LDI16 RP0,0
.org 0x5BB9
    BNE +2 ; ahn8_fs_write.c:2859      BNE +2
.org 0x5BBB
    INC16 RP0 ; ahn8_fs_write.c:2860      INC16 RP0
.org 0x5BBD
    OR R0,R1 ; ahn8_fs_write.c:2861      OR R0,R1
.org 0x5BBF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2862      LDI16 RP0,0
.org 0x5BC3
    BEQ +2 ; ahn8_fs_write.c:2863      BEQ +2
.org 0x5BC5
    INC16 RP0 ; ahn8_fs_write.c:2864      INC16 RP0
.org 0x5BC7
    JR +4 ; ahn8_fs_write.c:2865      JR L_381
.org 0x5BC9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2867      LDI16 RP0,0
.org 0x5BCD
    OR R0,R1 ; ahn8_fs_write.c:2869      OR R0,R1
.org 0x5BCF
    BEQ +58 ; ahn8_fs_write.c:2870      BEQ L_378
.org 0x5BD1
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2872      LDXI16 RP0,[RP3+2]
.org 0x5BD4
    LDI16 RP1,0x01E0 ; ahn8_fs_write.c:2873      LDI16 RP1,0x01E0
.org 0x5BD8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2874      CMP16 RP0,RP1
.org 0x5BDA
    BLO +31 ; ahn8_fs_write.c:2875      BLO L_382
.org 0x5BDC
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2877      LDXI16 RP0,[RP3+10]
.org 0x5BDF
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:2878      LDI16 RP1,0xFFFF
.org 0x5BE3
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2879      CMP16 RP0,RP1
.org 0x5BE5
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2880      LDI16 RP0,1
.org 0x5BE9
    BEQ +4 ; ahn8_fs_write.c:2881      BEQ +4
.org 0x5BEB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2882      LDI16 RP0,0
.org 0x5BEF
    OR R0,R1 ; ahn8_fs_write.c:2883      OR R0,R1
.org 0x5BF1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2884      LDI16 RP0,0
.org 0x5BF5
    BEQ +2 ; ahn8_fs_write.c:2885      BEQ +2
.org 0x5BF7
    INC16 RP0 ; ahn8_fs_write.c:2886      INC16 RP0
.org 0x5BF9
    JR +4 ; ahn8_fs_write.c:2887      JR L_383
.org 0x5BFB
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2889      LDI16 RP0,1
.org 0x5BFF
    OR R0,R1 ; ahn8_fs_write.c:2891      OR R0,R1
.org 0x5C01
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2892      LDI16 RP0,0
.org 0x5C05
    BEQ +2 ; ahn8_fs_write.c:2893      BEQ +2
.org 0x5C07
    INC16 RP0 ; ahn8_fs_write.c:2894      INC16 RP0
.org 0x5C09
    JR +4 ; ahn8_fs_write.c:2895      JR L_379
.org 0x5C0B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2897      LDI16 RP0,0
.org 0x5C0F
    OR R0,R1 ; ahn8_fs_write.c:2899      OR R0,R1
.org 0x5C11
    BEQ +14 ; ahn8_fs_write.c:2900      BEQ L_376
.org 0x5C13
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2902      LDXI16 RP0,[RP3+2]
.org 0x5C16
    ST16 [0x9017],RP0 ; ahn8_fs_write.c:2903      ST16 [g_free_slot_1050+0],RP0
.org 0x5C1A
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2904      LDXI16 RP0,[RP3+8]
.org 0x5C1D
    ST16 [0x901D],RP0 ; ahn8_fs_write.c:2905      ST16 [g_free_cluster_1056+0],RP0
.org 0x5C21
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2909      LDI16 RP0,0x0000
.org 0x5C25
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:2910      ST16 [g_tail_1058+0],RP0
.org 0x5C29
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2911      LDI16 RP0,0x0000
.org 0x5C2D
    JMP 0x5D72 ; ahn8_fs_write.c:2912      JMP L_344
.org 0x5C30
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2916      LDI16 RP0,g_directory_512
.org 0x5C34
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:2917      LDXI16 RP1,[RP3+2]
.org 0x5C37
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2918      ADD16 RP0,RP1
.org 0x5C39
    LDX R0,[RP0] ; ahn8_fs_write.c:2919      LDX R0,[RP0]
.org 0x5C3B
    LDI R1,0x00 ; ahn8_fs_write.c:2920      LDI R1,0
.org 0x5C3E
    LDI16 RP1,0x00E5 ; ahn8_fs_write.c:2921      LDI16 RP1,0x00E5
.org 0x5C42
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2922      CMP16 RP0,RP1
.org 0x5C44
    BNE +69 ; ahn8_fs_write.c:2923      BNE L_385
.org 0x5C46
    LD16 RP0,[0x9017] ; ahn8_fs_write.c:2925      LD16 RP0,[g_free_slot_1050]
.org 0x5C4A
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:2926      LDI16 RP1,0x0200
.org 0x5C4E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2927      CMP16 RP0,RP1
.org 0x5C50
    BNE +25 ; ahn8_fs_write.c:2928      BNE L_390
.org 0x5C52
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2930      LDXI16 RP0,[RP3+6]
.org 0x5C55
    OR R0,R1 ; ahn8_fs_write.c:2931      OR R0,R1
.org 0x5C57
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2932      LDI16 RP0,0
.org 0x5C5B
    BNE +2 ; ahn8_fs_write.c:2933      BNE +2
.org 0x5C5D
    INC16 RP0 ; ahn8_fs_write.c:2934      INC16 RP0
.org 0x5C5F
    OR R0,R1 ; ahn8_fs_write.c:2935      OR R0,R1
.org 0x5C61
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2936      LDI16 RP0,0
.org 0x5C65
    BEQ +2 ; ahn8_fs_write.c:2937      BEQ +2
.org 0x5C67
    INC16 RP0 ; ahn8_fs_write.c:2938      INC16 RP0
.org 0x5C69
    JR +4 ; ahn8_fs_write.c:2939      JR L_391
.org 0x5C6B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2941      LDI16 RP0,0
.org 0x5C6F
    OR R0,R1 ; ahn8_fs_write.c:2943      OR R0,R1
.org 0x5C71
    BEQ +14 ; ahn8_fs_write.c:2944      BEQ L_388
.org 0x5C73
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2946      LDXI16 RP0,[RP3+2]
.org 0x5C76
    ST16 [0x9017],RP0 ; ahn8_fs_write.c:2947      ST16 [g_free_slot_1050+0],RP0
.org 0x5C7A
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2948      LDXI16 RP0,[RP3+8]
.org 0x5C7D
    ST16 [0x901D],RP0 ; ahn8_fs_write.c:2949      ST16 [g_free_cluster_1056+0],RP0
.org 0x5C81
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2952      LDI16 RP0,0x0000
.org 0x5C85
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2953      STXI16 [RP3+6],RP0
.org 0x5C88
    JMP 0x5D36 ; ahn8_fs_write.c:2954      JMP L_370
.org 0x5C8B
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2958      LDI16 RP0,g_directory_512
.org 0x5C8F
    PUSH16 RP0 ; ahn8_fs_write.c:2959      PUSH16 RP0
.org 0x5C91
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2960      LDXI16 RP0,[RP3+2]
.org 0x5C94
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2961      LDI16 RP1,0x000B
.org 0x5C98
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2962      ADD16 RP0,RP1
.org 0x5C9A
    MOV16 RP1,RP0 ; ahn8_fs_write.c:2963      MOV16 RP1,RP0
.org 0x5C9C
    POP16 RP0 ; ahn8_fs_write.c:2964      POP16 RP0
.org 0x5C9E
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2965      ADD16 RP0,RP1
.org 0x5CA0
    LDX R0,[RP0] ; ahn8_fs_write.c:2966      LDX R0,[RP0]
.org 0x5CA2
    LDI R1,0x00 ; ahn8_fs_write.c:2967      LDI R1,0
.org 0x5CA5
    LDI16 RP1,0x000F ; ahn8_fs_write.c:2968      LDI16 RP1,0x000F
.org 0x5CA9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2969      CMP16 RP0,RP1
.org 0x5CAB
    BNE +10 ; ahn8_fs_write.c:2970      BNE L_393
.org 0x5CAD
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2972      LDI16 RP0,0x0001
.org 0x5CB1
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2973      STXI16 [RP3+6],RP0
.org 0x5CB4
    JMP 0x5D36 ; ahn8_fs_write.c:2974      JMP L_370
.org 0x5CB7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2978      LDI16 RP0,0x0000
.org 0x5CBB
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:2979      STXI16 [RP3+4],RP0
.org 0x5CBE
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:2981      LDXI16 RP0,[RP3+4]
.org 0x5CC1
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2982      LDI16 RP1,0x000B
.org 0x5CC5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2983      CMP16 RP0,RP1
.org 0x5CC7
    BHS +64 ; ahn8_fs_write.c:2984      BHS L_399
.org 0x5CC9
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2986      LDI16 RP0,g_directory_512
.org 0x5CCD
    PUSH16 RP0 ; ahn8_fs_write.c:2987      PUSH16 RP0
.org 0x5CCF
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2988      LDXI16 RP0,[RP3+2]
.org 0x5CD2
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:2989      LDXI16 RP1,[RP3+4]
.org 0x5CD5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2990      ADD16 RP0,RP1
.org 0x5CD7
    MOV16 RP1,RP0 ; ahn8_fs_write.c:2991      MOV16 RP1,RP0
.org 0x5CD9
    POP16 RP0 ; ahn8_fs_write.c:2992      POP16 RP0
.org 0x5CDB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2993      ADD16 RP0,RP1
.org 0x5CDD
    LDX R0,[RP0] ; ahn8_fs_write.c:2994      LDX R0,[RP0]
.org 0x5CDF
    LDI R1,0x00 ; ahn8_fs_write.c:2995      LDI R1,0
.org 0x5CE2
    PUSH16 RP0 ; ahn8_fs_write.c:2996      PUSH16 RP0
.org 0x5CE4
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2997      LDXI16 RP0,[RP3+0]
.org 0x5CE7
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:2998      LDXI16 RP1,[RP3+4]
.org 0x5CEA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2999      ADD16 RP0,RP1
.org 0x5CEC
    LDX R0,[RP0] ; ahn8_fs_write.c:3000      LDX R0,[RP0]
.org 0x5CEE
    LDI R1,0x00 ; ahn8_fs_write.c:3001      LDI R1,0
.org 0x5CF1
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3002      MOV16 RP1,RP0
.org 0x5CF3
    POP16 RP0 ; ahn8_fs_write.c:3003      POP16 RP0
.org 0x5CF5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3004      CMP16 RP0,RP1
.org 0x5CF7
    BEQ +2 ; ahn8_fs_write.c:3005      BEQ L_400
.org 0x5CF9
    JR +14 ; ahn8_fs_write.c:3007      JR L_399
.org 0x5CFB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3010      LDXI16 RP0,[RP3+4]
.org 0x5CFE
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3011      MOV16 RP2,RP0
.org 0x5D00
    INC16 RP0 ; ahn8_fs_write.c:3012      INC16 RP0
.org 0x5D02
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3013      STXI16 [RP3+4],RP0
.org 0x5D05
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3014      MOV16 RP0,RP2
.org 0x5D07
    JR -75 ; ahn8_fs_write.c:3015      JR L_397
.org 0x5D09
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3019      LDXI16 RP0,[RP3+4]
.org 0x5D0C
    LDI16 RP1,0x000B ; ahn8_fs_write.c:3020      LDI16 RP1,0x000B
.org 0x5D10
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3021      CMP16 RP0,RP1
.org 0x5D12
    BNE +27 ; ahn8_fs_write.c:3022      BNE L_402
.org 0x5D14
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3024      LDXI16 RP0,[RP3+2]
.org 0x5D17
    ST16 [0x9015],RP0 ; ahn8_fs_write.c:3025      ST16 [g_slot_1048+0],RP0
.org 0x5D1B
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3026      LDXI16 RP0,[RP3+8]
.org 0x5D1E
    ST16 [0x901B],RP0 ; ahn8_fs_write.c:3027      ST16 [g_dir_cluster_1054+0],RP0
.org 0x5D22
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3028      LDXI16 RP0,[RP3+6]
.org 0x5D25
    ST16 [0x9019],RP0 ; ahn8_fs_write.c:3029      ST16 [g_associated_lfn_1052+0],RP0
.org 0x5D29
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3030      LDI16 RP0,0x0000
.org 0x5D2D
    JR +67 ; ahn8_fs_write.c:3031      JR L_344
.org 0x5D2F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3035      LDI16 RP0,0x0000
.org 0x5D33
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3036      STXI16 [RP3+6],RP0
.org 0x5D36
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3040      LDXI16 RP0,[RP3+2]
.org 0x5D39
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:3041      LDI16 RP1,0x0020
.org 0x5D3D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3042      ADD16 RP0,RP1
.org 0x5D3F
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3043      STXI16 [RP3+2],RP0
.org 0x5D42
    JMP 0x5B77 ; ahn8_fs_write.c:3044      JMP L_369
.org 0x5D45
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3048      LDXI16 RP0,[RP3+10]
.org 0x5D48
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:3049      LDI16 RP1,0xFFFF
.org 0x5D4C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3050      CMP16 RP0,RP1
.org 0x5D4E
    BNE +21 ; ahn8_fs_write.c:3051      BNE L_405
.org 0x5D50
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3053      LDXI16 RP0,[RP3+6]
.org 0x5D53
    OR R0,R1 ; ahn8_fs_write.c:3054      OR R0,R1
.org 0x5D55
    BEQ +8 ; ahn8_fs_write.c:3055      BEQ L_408
.org 0x5D57
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3057      LDI16 RP0,0x0000
.org 0x5D5B
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:3058      ST16 [g_tail_1058+0],RP0
.org 0x5D5F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3060      LDI16 RP0,0x0000
.org 0x5D63
    JR +13 ; ahn8_fs_write.c:3061      JR L_344
.org 0x5D65
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3065      LDXI16 RP0,[RP3+10]
.org 0x5D68
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3066      STXI16 [RP3+8],RP0
.org 0x5D6B
    JMP 0x5ACA ; ahn8_fs_write.c:3070      JMP L_354
.org 0x5D6E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3074      LDI16 RP0,0
.org 0x5D72
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3076      LDI16 RP1,14
.org 0x5D76
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3077      ADD16 RP3,RP1
.org 0x5D78
    RET ; ahn8_fs_write.c:3078      RET
.org 0x5D79
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:3082      LDI16 RP1,8
.org 0x5D7D
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3083      SUB16 RP3,RP1
.org 0x5D7F
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3084      LDI16 RP1,0xA000
.org 0x5D83
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3085      CMP16 RP3,RP1
.org 0x5D85
    BHS +3 ; ahn8_fs_write.c:3086      BHS +3
.org 0x5D87
    JMP 0x6B0C ; ahn8_fs_write.c:3087      JMP __frame_fault
.org 0x5D8A
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3090      LD16 RP0,[g_slot_1048]
.org 0x5D8E
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3091      LDI16 RP1,0x0200
.org 0x5D92
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3092      CMP16 RP0,RP1
.org 0x5D94
    BNE +6 ; ahn8_fs_write.c:3093      BNE L_413
.org 0x5D96
    LDI16 RP0,0x0107 ; ahn8_fs_write.c:3095      LDI16 RP0,0x0107
.org 0x5D9A
    JR +77 ; ahn8_fs_write.c:3096      JR L_410
.org 0x5D9C
    LD16 RP0,[0x9019] ; ahn8_fs_write.c:3099      LD16 RP0,[g_associated_lfn_1052]
.org 0x5DA0
    OR R0,R1 ; ahn8_fs_write.c:3100      OR R0,R1
.org 0x5DA2
    BNE +45 ; ahn8_fs_write.c:3101      BNE L_417
.org 0x5DA4
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3103      LDI16 RP0,g_directory_512
.org 0x5DA8
    PUSH16 RP0 ; ahn8_fs_write.c:3104      PUSH16 RP0
.org 0x5DAA
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3105      LD16 RP0,[g_slot_1048]
.org 0x5DAE
    LDI16 RP1,0x000B ; ahn8_fs_write.c:3106      LDI16 RP1,0x000B
.org 0x5DB2
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3107      ADD16 RP0,RP1
.org 0x5DB4
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3108      MOV16 RP1,RP0
.org 0x5DB6
    POP16 RP0 ; ahn8_fs_write.c:3109      POP16 RP0
.org 0x5DB8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3110      ADD16 RP0,RP1
.org 0x5DBA
    LDX R0,[RP0] ; ahn8_fs_write.c:3111      LDX R0,[RP0]
.org 0x5DBC
    LDI R1,0x00 ; ahn8_fs_write.c:3112      LDI R1,0
.org 0x5DBF
    ANDI R0,0x1F ; ahn8_fs_write.c:3113      ANDI R0,31
.org 0x5DC2
    LDI R1,0x00 ; ahn8_fs_write.c:3114      LDI R1,0
.org 0x5DC5
    OR R0,R1 ; ahn8_fs_write.c:3115      OR R0,R1
.org 0x5DC7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3116      LDI16 RP0,0
.org 0x5DCB
    BEQ +2 ; ahn8_fs_write.c:3117      BEQ +2
.org 0x5DCD
    INC16 RP0 ; ahn8_fs_write.c:3118      INC16 RP0
.org 0x5DCF
    JR +4 ; ahn8_fs_write.c:3119      JR L_418
.org 0x5DD1
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3121      LDI16 RP0,1
.org 0x5DD5
    OR R0,R1 ; ahn8_fs_write.c:3123      OR R0,R1
.org 0x5DD7
    BEQ +6 ; ahn8_fs_write.c:3124      BEQ L_415
.org 0x5DD9
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3126      LDI16 RP0,0x010A
.org 0x5DDD
    JR +10 ; ahn8_fs_write.c:3127      JR L_410
.org 0x5DDF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3130      LDI16 RP0,0x0000
.org 0x5DE3
    JR +4 ; ahn8_fs_write.c:3131      JR L_410
.org 0x5DE5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3133      LDI16 RP0,0
.org 0x5DE9
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:3135      LDI16 RP1,8
.org 0x5DED
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3136      ADD16 RP3,RP1
.org 0x5DEF
    RET ; ahn8_fs_write.c:3137      RET
.org 0x5DF0
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3141      LDI16 RP1,14
.org 0x5DF4
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3142      SUB16 RP3,RP1
.org 0x5DF6
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3143      LDI16 RP1,0xA000
.org 0x5DFA
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3144      CMP16 RP3,RP1
.org 0x5DFC
    BHS +3 ; ahn8_fs_write.c:3145      BHS +3
.org 0x5DFE
    JMP 0x6B0C ; ahn8_fs_write.c:3146      JMP __frame_fault
.org 0x5E01
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:3147      LDS16 RP0,[SP+4]
.org 0x5E04
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3148      STXI16 [RP3+0],RP0
.org 0x5E07
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:3149      LDS16 RP0,[SP+2]
.org 0x5E0A
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3150      STXI16 [RP3+2],RP0
.org 0x5E0D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3158      LDXI16 RP0,[RP3+0]
.org 0x5E10
    LDI R2,0x07 ; ahn8_fs_write.c:3159      LDI R2,7
.org 0x5E13
    SHR R1 ; ahn8_fs_write.c:3161      SHR R1
.org 0x5E15
    RCR R0 ; ahn8_fs_write.c:3162      RCR R0
.org 0x5E17
    DEC R2 ; ahn8_fs_write.c:3163      DEC R2
.org 0x5E19
    BNE -8 ; ahn8_fs_write.c:3164      BNE L_428
.org 0x5E1B
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3165      STXI16 [RP3+4],RP0
.org 0x5E1E
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3167      LDXI16 RP0,[RP3+4]
.org 0x5E21
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:3168      LDI16 RP1,0x0020
.org 0x5E25
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3169      CMP16 RP0,RP1
.org 0x5E27
    BLO +3 ; ahn8_fs_write.c:3170      BLO +3
.org 0x5E29
    JMP 0x5F63 ; ahn8_fs_write.c:3171      JMP L_431
.org 0x5E2C
    LDI16 RP0,0x0060 ; ahn8_fs_write.c:3173      LDI16 RP0,0x0060
.org 0x5E30
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:3174      LDXI16 RP1,[RP3+4]
.org 0x5E33
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3175      ADD16 RP0,RP1
.org 0x5E35
    PUSH16 RP0 ; ahn8_fs_write.c:3176      PUSH16 RP0
.org 0x5E37
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:3177      LDI16 RP0,g_blockbuf_0
.org 0x5E3B
    PUSH16 RP0 ; ahn8_fs_write.c:3178      PUSH16 RP0
.org 0x5E3D
    CALL 0x4C0C ; ahn8_fs_write.c:3179      CALL fn_rd_56
.org 0x5E40
    ADJSP +4 ; ahn8_fs_write.c:3180      ADJSP +4
.org 0x5E42
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3181      STXI16 [RP3+8],RP0
.org 0x5E45
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3182      LDXI16 RP0,[RP3+8]
.org 0x5E48
    OR R0,R1 ; ahn8_fs_write.c:3183      OR R0,R1
.org 0x5E4A
    BEQ +6 ; ahn8_fs_write.c:3184      BEQ L_433
.org 0x5E4C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3186      LDXI16 RP0,[RP3+8]
.org 0x5E4F
    JMP 0x5F6D ; ahn8_fs_write.c:3187      JMP L_419
.org 0x5E52
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3190      LDXI16 RP0,[RP3+4]
.org 0x5E55
    PUSH16 RP0 ; ahn8_fs_write.c:3191      PUSH16 RP0
.org 0x5E57
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3192      LDXI16 RP0,[RP3+0]
.org 0x5E5A
    LDI R2,0x07 ; ahn8_fs_write.c:3193      LDI R2,7
.org 0x5E5D
    SHR R1 ; ahn8_fs_write.c:3195      SHR R1
.org 0x5E5F
    RCR R0 ; ahn8_fs_write.c:3196      RCR R0
.org 0x5E61
    DEC R2 ; ahn8_fs_write.c:3197      DEC R2
.org 0x5E63
    BNE -8 ; ahn8_fs_write.c:3198      BNE L_437
.org 0x5E65
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3199      MOV16 RP1,RP0
.org 0x5E67
    POP16 RP0 ; ahn8_fs_write.c:3200      POP16 RP0
.org 0x5E69
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3201      CMP16 RP0,RP1
.org 0x5E6B
    BNE +12 ; ahn8_fs_write.c:3202      BNE L_435
.org 0x5E6D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3204      LDXI16 RP0,[RP3+0]
.org 0x5E70
    PUSH16 RP0 ; ahn8_fs_write.c:3205      PUSH16 RP0
.org 0x5E72
    CALL 0x4D8C ; ahn8_fs_write.c:3206      CALL fn_fat_offset_61
.org 0x5E75
    ADJSP +2 ; ahn8_fs_write.c:3207      ADJSP +2
.org 0x5E77
    JR +4 ; ahn8_fs_write.c:3208      JR L_436
.org 0x5E79
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3210      LDI16 RP0,0x0000
.org 0x5E7D
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3212      STXI16 [RP3+6],RP0
.org 0x5E80
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3215      LDXI16 RP0,[RP3+6]
.org 0x5E83
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3216      LDI16 RP1,0x0200
.org 0x5E87
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3217      CMP16 RP0,RP1
.org 0x5E89
    BLO +3 ; ahn8_fs_write.c:3218      BLO +3
.org 0x5E8B
    JMP 0x5F54 ; ahn8_fs_write.c:3219      JMP L_441
.org 0x5E8E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:3221      LDI16 RP0,g_blockbuf_0
.org 0x5E92
    PUSH16 RP0 ; ahn8_fs_write.c:3222      PUSH16 RP0
.org 0x5E94
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3223      LDXI16 RP0,[RP3+6]
.org 0x5E97
    PUSH16 RP0 ; ahn8_fs_write.c:3224      PUSH16 RP0
.org 0x5E99
    CALL 0x4C8A ; ahn8_fs_write.c:3225      CALL fn_w_58
.org 0x5E9C
    ADJSP +4 ; ahn8_fs_write.c:3226      ADJSP +4
.org 0x5E9E
    OR R0,R1 ; ahn8_fs_write.c:3227      OR R0,R1
.org 0x5EA0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3228      LDI16 RP0,0
.org 0x5EA4
    BNE +2 ; ahn8_fs_write.c:3229      BNE +2
.org 0x5EA6
    INC16 RP0 ; ahn8_fs_write.c:3230      INC16 RP0
.org 0x5EA8
    OR R0,R1 ; ahn8_fs_write.c:3231      OR R0,R1
.org 0x5EAA
    BEQ +45 ; ahn8_fs_write.c:3232      BEQ L_445
.org 0x5EAC
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:3234      LDI16 RP0,g_blockbuf_0
.org 0x5EB0
    PUSH16 RP0 ; ahn8_fs_write.c:3235      PUSH16 RP0
.org 0x5EB2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3236      LDXI16 RP0,[RP3+6]
.org 0x5EB5
    INC16 RP0 ; ahn8_fs_write.c:3237      INC16 RP0
.org 0x5EB7
    INC16 RP0 ; ahn8_fs_write.c:3238      INC16 RP0
.org 0x5EB9
    PUSH16 RP0 ; ahn8_fs_write.c:3239      PUSH16 RP0
.org 0x5EBB
    CALL 0x4C8A ; ahn8_fs_write.c:3240      CALL fn_w_58
.org 0x5EBE
    ADJSP +4 ; ahn8_fs_write.c:3241      ADJSP +4
.org 0x5EC0
    ANDI R1,0x0F ; ahn8_fs_write.c:3242      ANDI R1,15
.org 0x5EC3
    OR R0,R1 ; ahn8_fs_write.c:3243      OR R0,R1
.org 0x5EC5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3244      LDI16 RP0,0
.org 0x5EC9
    BNE +2 ; ahn8_fs_write.c:3245      BNE +2
.org 0x5ECB
    INC16 RP0 ; ahn8_fs_write.c:3246      INC16 RP0
.org 0x5ECD
    OR R0,R1 ; ahn8_fs_write.c:3247      OR R0,R1
.org 0x5ECF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3248      LDI16 RP0,0
.org 0x5ED3
    BEQ +2 ; ahn8_fs_write.c:3249      BEQ +2
.org 0x5ED5
    INC16 RP0 ; ahn8_fs_write.c:3250      INC16 RP0
.org 0x5ED7
    JR +4 ; ahn8_fs_write.c:3251      JR L_446
.org 0x5ED9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3253      LDI16 RP0,0
.org 0x5EDD
    OR R0,R1 ; ahn8_fs_write.c:3255      OR R0,R1
.org 0x5EDF
    BEQ +100 ; ahn8_fs_write.c:3256      BEQ L_443
.org 0x5EE1
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3259      LDXI16 RP0,[RP3+4]
.org 0x5EE4
    LDI R2,0x07 ; ahn8_fs_write.c:3260      LDI R2,7
.org 0x5EE7
    SHL R0 ; ahn8_fs_write.c:3262      SHL R0
.org 0x5EE9
    RCL R1 ; ahn8_fs_write.c:3263      RCL R1
.org 0x5EEB
    DEC R2 ; ahn8_fs_write.c:3264      DEC R2
.org 0x5EED
    BNE -8 ; ahn8_fs_write.c:3265      BNE L_448
.org 0x5EEF
    PUSH16 RP0 ; ahn8_fs_write.c:3266      PUSH16 RP0
.org 0x5EF1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3267      LDXI16 RP0,[RP3+6]
.org 0x5EF4
    SHR R1 ; ahn8_fs_write.c:3268      SHR R1
.org 0x5EF6
    RCR R0 ; ahn8_fs_write.c:3269      RCR R0
.org 0x5EF8
    SHR R1 ; ahn8_fs_write.c:3270      SHR R1
.org 0x5EFA
    RCR R0 ; ahn8_fs_write.c:3271      RCR R0
.org 0x5EFC
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3272      MOV16 RP1,RP0
.org 0x5EFE
    POP16 RP0 ; ahn8_fs_write.c:3273      POP16 RP0
.org 0x5F00
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3274      ADD16 RP0,RP1
.org 0x5F02
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:3275      STXI16 [RP3+12],RP0
.org 0x5F05
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3276      LDXI16 RP0,[RP3+12]
.org 0x5F08
    PUSH16 RP0 ; ahn8_fs_write.c:3277      PUSH16 RP0
.org 0x5F0A
    LDI16 RP0,0x000A ; ahn8_fs_write.c:3278      LDI16 RP0,10
.org 0x5F0E
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3279      ADD16 RP0,RP3
.org 0x5F10
    PUSH16 RP0 ; ahn8_fs_write.c:3280      PUSH16 RP0
.org 0x5F12
    CALL 0x4DC1 ; ahn8_fs_write.c:3281      CALL fn_fat_get_62
.org 0x5F15
    ADJSP +4 ; ahn8_fs_write.c:3282      ADJSP +4
.org 0x5F17
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3283      STXI16 [RP3+8],RP0
.org 0x5F1A
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3284      LDXI16 RP0,[RP3+8]
.org 0x5F1D
    OR R0,R1 ; ahn8_fs_write.c:3285      OR R0,R1
.org 0x5F1F
    BEQ +5 ; ahn8_fs_write.c:3286      BEQ L_449
.org 0x5F21
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3288      LDXI16 RP0,[RP3+8]
.org 0x5F24
    JR +71 ; ahn8_fs_write.c:3289      JR L_419
.org 0x5F26
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3292      LDXI16 RP0,[RP3+10]
.org 0x5F29
    OR R0,R1 ; ahn8_fs_write.c:3293      OR R0,R1
.org 0x5F2B
    BEQ +6 ; ahn8_fs_write.c:3294      BEQ L_451
.org 0x5F2D
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3296      LDI16 RP0,0x0102
.org 0x5F31
    JR +58 ; ahn8_fs_write.c:3297      JR L_419
.org 0x5F33
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3300      LDXI16 RP0,[RP3+2]
.org 0x5F36
    PUSH16 RP0 ; ahn8_fs_write.c:3301      PUSH16 RP0
.org 0x5F38
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3302      LDXI16 RP0,[RP3+12]
.org 0x5F3B
    POP16 RP1 ; ahn8_fs_write.c:3303      POP16 RP1
.org 0x5F3D
    STX16 [RP1],RP0 ; ahn8_fs_write.c:3304      STX16 [RP1],RP0
.org 0x5F3F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3305      LDI16 RP0,0x0000
.org 0x5F43
    JR +40 ; ahn8_fs_write.c:3306      JR L_419
.org 0x5F45
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3312      LDXI16 RP0,[RP3+6]
.org 0x5F48
    LDI16 RP1,0x0004 ; ahn8_fs_write.c:3313      LDI16 RP1,0x0004
.org 0x5F4C
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3314      ADD16 RP0,RP1
.org 0x5F4E
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3315      STXI16 [RP3+6],RP0
.org 0x5F51
    JMP 0x5E80 ; ahn8_fs_write.c:3316      JMP L_439
.org 0x5F54
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3322      LDXI16 RP0,[RP3+4]
.org 0x5F57
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3323      MOV16 RP2,RP0
.org 0x5F59
    INC16 RP0 ; ahn8_fs_write.c:3324      INC16 RP0
.org 0x5F5B
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3325      STXI16 [RP3+4],RP0
.org 0x5F5E
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3326      MOV16 RP0,RP2
.org 0x5F60
    JMP 0x5E1E ; ahn8_fs_write.c:3327      JMP L_429
.org 0x5F63
    LDI16 RP0,0x0109 ; ahn8_fs_write.c:3331      LDI16 RP0,0x0109
.org 0x5F67
    JR +4 ; ahn8_fs_write.c:3332      JR L_419
.org 0x5F69
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3334      LDI16 RP0,0
.org 0x5F6D
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3336      LDI16 RP1,14
.org 0x5F71
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3337      ADD16 RP3,RP1
.org 0x5F73
    RET ; ahn8_fs_write.c:3338      RET
.org 0x5F74
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3342      LDI16 RP1,14
.org 0x5F78
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3343      SUB16 RP3,RP1
.org 0x5F7A
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3344      LDI16 RP1,0xA000
.org 0x5F7E
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3345      CMP16 RP3,RP1
.org 0x5F80
    BHS +3 ; ahn8_fs_write.c:3346      BHS +3
.org 0x5F82
    JMP 0x6B0C ; ahn8_fs_write.c:3347      JMP __frame_fault
.org 0x5F85
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:3348      LDS16 RP0,[SP+2]
.org 0x5F88
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3349      STXI16 [RP3+0],RP0
.org 0x5F8B
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3358      LDI16 RP0,g_directory_512
.org 0x5F8F
    PUSH16 RP0 ; ahn8_fs_write.c:3359      PUSH16 RP0
.org 0x5F91
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3360      LD16 RP0,[g_slot_1048]
.org 0x5F95
    LDI16 RP1,0x001C ; ahn8_fs_write.c:3361      LDI16 RP1,0x001C
.org 0x5F99
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3362      ADD16 RP0,RP1
.org 0x5F9B
    PUSH16 RP0 ; ahn8_fs_write.c:3363      PUSH16 RP0
.org 0x5F9D
    CALL 0x4C8A ; ahn8_fs_write.c:3364      CALL fn_w_58
.org 0x5FA0
    ADJSP +4 ; ahn8_fs_write.c:3365      ADJSP +4
.org 0x5FA2
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3366      STXI16 [RP3+2],RP0
.org 0x5FA5
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3367      LDI16 RP0,g_directory_512
.org 0x5FA9
    PUSH16 RP0 ; ahn8_fs_write.c:3368      PUSH16 RP0
.org 0x5FAB
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3369      LD16 RP0,[g_slot_1048]
.org 0x5FAF
    LDI16 RP1,0x001A ; ahn8_fs_write.c:3370      LDI16 RP1,0x001A
.org 0x5FB3
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3371      ADD16 RP0,RP1
.org 0x5FB5
    PUSH16 RP0 ; ahn8_fs_write.c:3372      PUSH16 RP0
.org 0x5FB7
    CALL 0x4C8A ; ahn8_fs_write.c:3373      CALL fn_w_58
.org 0x5FBA
    ADJSP +4 ; ahn8_fs_write.c:3374      ADJSP +4
.org 0x5FBC
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3375      STXI16 [RP3+4],RP0
.org 0x5FBF
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3377      LDI16 RP0,g_directory_512
.org 0x5FC3
    PUSH16 RP0 ; ahn8_fs_write.c:3378      PUSH16 RP0
.org 0x5FC5
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3379      LD16 RP0,[g_slot_1048]
.org 0x5FC9
    LDI16 RP1,0x001E ; ahn8_fs_write.c:3380      LDI16 RP1,0x001E
.org 0x5FCD
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3381      ADD16 RP0,RP1
.org 0x5FCF
    PUSH16 RP0 ; ahn8_fs_write.c:3382      PUSH16 RP0
.org 0x5FD1
    CALL 0x4C8A ; ahn8_fs_write.c:3383      CALL fn_w_58
.org 0x5FD4
    ADJSP +4 ; ahn8_fs_write.c:3384      ADJSP +4
.org 0x5FD6
    OR R0,R1 ; ahn8_fs_write.c:3385      OR R0,R1
.org 0x5FD8
    BNE +35 ; ahn8_fs_write.c:3386      BNE L_470
.org 0x5FDA
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3388      LDI16 RP0,g_directory_512
.org 0x5FDE
    PUSH16 RP0 ; ahn8_fs_write.c:3389      PUSH16 RP0
.org 0x5FE0
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3390      LD16 RP0,[g_slot_1048]
.org 0x5FE4
    LDI16 RP1,0x0014 ; ahn8_fs_write.c:3391      LDI16 RP1,0x0014
.org 0x5FE8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3392      ADD16 RP0,RP1
.org 0x5FEA
    PUSH16 RP0 ; ahn8_fs_write.c:3393      PUSH16 RP0
.org 0x5FEC
    CALL 0x4C8A ; ahn8_fs_write.c:3394      CALL fn_w_58
.org 0x5FEF
    ADJSP +4 ; ahn8_fs_write.c:3395      ADJSP +4
.org 0x5FF1
    OR R0,R1 ; ahn8_fs_write.c:3396      OR R0,R1
.org 0x5FF3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3397      LDI16 RP0,0
.org 0x5FF7
    BEQ +2 ; ahn8_fs_write.c:3398      BEQ +2
.org 0x5FF9
    INC16 RP0 ; ahn8_fs_write.c:3399      INC16 RP0
.org 0x5FFB
    JR +4 ; ahn8_fs_write.c:3400      JR L_471
.org 0x5FFD
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3402      LDI16 RP0,1
.org 0x6001
    OR R0,R1 ; ahn8_fs_write.c:3404      OR R0,R1
.org 0x6003
    BNE +30 ; ahn8_fs_write.c:3405      BNE L_468
.org 0x6005
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3407      LDXI16 RP0,[RP3+2]
.org 0x6008
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:3408      LDXI16 RP1,[RP3+0]
.org 0x600B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3409      CMP16 RP0,RP1
.org 0x600D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3410      LDI16 RP0,1
.org 0x6011
    BHI +4 ; ahn8_fs_write.c:3411      BHI +4
.org 0x6013
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3412      LDI16 RP0,0
.org 0x6017
    OR R0,R1 ; ahn8_fs_write.c:3413      OR R0,R1
.org 0x6019
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3414      LDI16 RP0,0
.org 0x601D
    BEQ +2 ; ahn8_fs_write.c:3415      BEQ +2
.org 0x601F
    INC16 RP0 ; ahn8_fs_write.c:3416      INC16 RP0
.org 0x6021
    JR +4 ; ahn8_fs_write.c:3417      JR L_469
.org 0x6023
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3419      LDI16 RP0,1
.org 0x6027
    OR R0,R1 ; ahn8_fs_write.c:3421      OR R0,R1
.org 0x6029
    BNE +48 ; ahn8_fs_write.c:3422      BNE L_466
.org 0x602B
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3425      LDXI16 RP0,[RP3+2]
.org 0x602E
    OR R0,R1 ; ahn8_fs_write.c:3426      OR R0,R1
.org 0x6030
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3427      LDI16 RP0,0
.org 0x6034
    BNE +2 ; ahn8_fs_write.c:3428      BNE +2
.org 0x6036
    INC16 RP0 ; ahn8_fs_write.c:3429      INC16 RP0
.org 0x6038
    OR R0,R1 ; ahn8_fs_write.c:3430      OR R0,R1
.org 0x603A
    BEQ +15 ; ahn8_fs_write.c:3431      BEQ L_472
.org 0x603C
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3433      LDXI16 RP0,[RP3+4]
.org 0x603F
    OR R0,R1 ; ahn8_fs_write.c:3434      OR R0,R1
.org 0x6041
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3435      LDI16 RP0,0
.org 0x6045
    BEQ +2 ; ahn8_fs_write.c:3436      BEQ +2
.org 0x6047
    INC16 RP0 ; ahn8_fs_write.c:3437      INC16 RP0
.org 0x6049
    JR +4 ; ahn8_fs_write.c:3438      JR L_473
.org 0x604B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3440      LDI16 RP0,0
.org 0x604F
    OR R0,R1 ; ahn8_fs_write.c:3443      OR R0,R1
.org 0x6051
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3444      LDI16 RP0,0
.org 0x6055
    BEQ +2 ; ahn8_fs_write.c:3445      BEQ +2
.org 0x6057
    INC16 RP0 ; ahn8_fs_write.c:3446      INC16 RP0
.org 0x6059
    JR +4 ; ahn8_fs_write.c:3447      JR L_467
.org 0x605B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3449      LDI16 RP0,1
.org 0x605F
    OR R0,R1 ; ahn8_fs_write.c:3452      OR R0,R1
.org 0x6061
    BNE +81 ; ahn8_fs_write.c:3453      BNE L_464
.org 0x6063
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3455      LDXI16 RP0,[RP3+2]
.org 0x6066
    OR R0,R1 ; ahn8_fs_write.c:3456      OR R0,R1
.org 0x6068
    BEQ +58 ; ahn8_fs_write.c:3457      BEQ L_474
.org 0x606A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3459      LDXI16 RP0,[RP3+4]
.org 0x606D
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:3460      LDI16 RP1,0x0003
.org 0x6071
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3461      CMP16 RP0,RP1
.org 0x6073
    BLO +31 ; ahn8_fs_write.c:3462      BLO L_476
.org 0x6075
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3464      LDXI16 RP0,[RP3+4]
.org 0x6078
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3465      LDI16 RP1,0x1000
.org 0x607C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3466      CMP16 RP0,RP1
.org 0x607E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3467      LDI16 RP0,1
.org 0x6082
    BHS +4 ; ahn8_fs_write.c:3468      BHS +4
.org 0x6084
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3469      LDI16 RP0,0
.org 0x6088
    OR R0,R1 ; ahn8_fs_write.c:3470      OR R0,R1
.org 0x608A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3471      LDI16 RP0,0
.org 0x608E
    BEQ +2 ; ahn8_fs_write.c:3472      BEQ +2
.org 0x6090
    INC16 RP0 ; ahn8_fs_write.c:3473      INC16 RP0
.org 0x6092
    JR +4 ; ahn8_fs_write.c:3474      JR L_477
.org 0x6094
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3476      LDI16 RP0,1
.org 0x6098
    OR R0,R1 ; ahn8_fs_write.c:3478      OR R0,R1
.org 0x609A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3479      LDI16 RP0,0
.org 0x609E
    BEQ +2 ; ahn8_fs_write.c:3480      BEQ +2
.org 0x60A0
    INC16 RP0 ; ahn8_fs_write.c:3481      INC16 RP0
.org 0x60A2
    JR +4 ; ahn8_fs_write.c:3482      JR L_475
.org 0x60A4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3484      LDI16 RP0,0
.org 0x60A8
    OR R0,R1 ; ahn8_fs_write.c:3486      OR R0,R1
.org 0x60AA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3487      LDI16 RP0,0
.org 0x60AE
    BEQ +2 ; ahn8_fs_write.c:3488      BEQ +2
.org 0x60B0
    INC16 RP0 ; ahn8_fs_write.c:3489      INC16 RP0
.org 0x60B2
    JR +4 ; ahn8_fs_write.c:3490      JR L_465
.org 0x60B4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3492      LDI16 RP0,1
.org 0x60B8
    OR R0,R1 ; ahn8_fs_write.c:3495      OR R0,R1
.org 0x60BA
    BEQ +7 ; ahn8_fs_write.c:3496      BEQ L_462
.org 0x60BC
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3499      LDI16 RP0,0x010A
.org 0x60C0
    JMP 0x61D8 ; ahn8_fs_write.c:3500      JMP L_453
.org 0x60C3
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3503      LDXI16 RP0,[RP3+2]
.org 0x60C6
    LDI16 RP1,0x01FF ; ahn8_fs_write.c:3504      LDI16 RP1,0x01FF
.org 0x60CA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3505      ADD16 RP0,RP1
.org 0x60CC
    MOV R0,R1 ; ahn8_fs_write.c:3506      MOV R0,R1
.org 0x60CE
    LDI R1,0x00 ; ahn8_fs_write.c:3507      LDI R1,0
.org 0x60D1
    SHR R1 ; ahn8_fs_write.c:3508      SHR R1
.org 0x60D3
    RCR R0 ; ahn8_fs_write.c:3509      RCR R0
.org 0x60D5
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3510      STXI16 [RP3+6],RP0
.org 0x60D8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3511      LDXI16 RP0,[RP3+6]
.org 0x60DB
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:3512      ST16 [g_oldcount_1142+0],RP0
.org 0x60DF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3514      LDI16 RP0,0x0000
.org 0x60E3
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3515      STXI16 [RP3+10],RP0
.org 0x60E6
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3517      LDXI16 RP0,[RP3+10]
.org 0x60E9
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:3518      LDXI16 RP1,[RP3+6]
.org 0x60EC
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3519      CMP16 RP0,RP1
.org 0x60EE
    BLO +3 ; ahn8_fs_write.c:3520      BLO +3
.org 0x60F0
    JMP 0x61CE ; ahn8_fs_write.c:3521      JMP L_481
.org 0x60F3
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3523      LDXI16 RP0,[RP3+4]
.org 0x60F6
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:3524      LDI16 RP1,0x0003
.org 0x60FA
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3525      CMP16 RP0,RP1
.org 0x60FC
    BLO +31 ; ahn8_fs_write.c:3526      BLO L_485
.org 0x60FE
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3528      LDXI16 RP0,[RP3+4]
.org 0x6101
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3529      LDI16 RP1,0x1000
.org 0x6105
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3530      CMP16 RP0,RP1
.org 0x6107
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3531      LDI16 RP0,1
.org 0x610B
    BHS +4 ; ahn8_fs_write.c:3532      BHS +4
.org 0x610D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3533      LDI16 RP0,0
.org 0x6111
    OR R0,R1 ; ahn8_fs_write.c:3534      OR R0,R1
.org 0x6113
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3535      LDI16 RP0,0
.org 0x6117
    BEQ +2 ; ahn8_fs_write.c:3536      BEQ +2
.org 0x6119
    INC16 RP0 ; ahn8_fs_write.c:3537      INC16 RP0
.org 0x611B
    JR +4 ; ahn8_fs_write.c:3538      JR L_486
.org 0x611D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3540      LDI16 RP0,1
.org 0x6121
    OR R0,R1 ; ahn8_fs_write.c:3542      OR R0,R1
.org 0x6123
    BEQ +7 ; ahn8_fs_write.c:3543      BEQ L_483
.org 0x6125
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3545      LDI16 RP0,0x0102
.org 0x6129
    JMP 0x61D8 ; ahn8_fs_write.c:3546      JMP L_453
.org 0x612C
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:3549      LDI16 RP0,g_oldchain_1078
.org 0x6130
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:3550      LDXI16 RP1,[RP3+10]
.org 0x6133
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3551      ADD16 RP1,RP1
.org 0x6135
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3552      ADD16 RP0,RP1
.org 0x6137
    PUSH16 RP0 ; ahn8_fs_write.c:3553      PUSH16 RP0
.org 0x6139
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3554      LDXI16 RP0,[RP3+4]
.org 0x613C
    POP16 RP1 ; ahn8_fs_write.c:3555      POP16 RP1
.org 0x613E
    STX16 [RP1],RP0 ; ahn8_fs_write.c:3556      STX16 [RP1],RP0
.org 0x6140
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3557      LDXI16 RP0,[RP3+4]
.org 0x6143
    PUSH16 RP0 ; ahn8_fs_write.c:3558      PUSH16 RP0
.org 0x6145
    LDI16 RP0,0x000C ; ahn8_fs_write.c:3559      LDI16 RP0,12
.org 0x6149
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3560      ADD16 RP0,RP3
.org 0x614B
    PUSH16 RP0 ; ahn8_fs_write.c:3561      PUSH16 RP0
.org 0x614D
    CALL 0x4DC1 ; ahn8_fs_write.c:3562      CALL fn_fat_get_62
.org 0x6150
    ADJSP +4 ; ahn8_fs_write.c:3563      ADJSP +4
.org 0x6152
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3564      STXI16 [RP3+8],RP0
.org 0x6155
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3565      LDXI16 RP0,[RP3+8]
.org 0x6158
    OR R0,R1 ; ahn8_fs_write.c:3566      OR R0,R1
.org 0x615A
    BEQ +6 ; ahn8_fs_write.c:3567      BEQ L_487
.org 0x615C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3569      LDXI16 RP0,[RP3+8]
.org 0x615F
    JMP 0x61D8 ; ahn8_fs_write.c:3570      JMP L_453
.org 0x6162
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3573      LDXI16 RP0,[RP3+10]
.org 0x6165
    INC16 RP0 ; ahn8_fs_write.c:3574      INC16 RP0
.org 0x6167
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:3575      LDXI16 RP1,[RP3+6]
.org 0x616A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3576      CMP16 RP0,RP1
.org 0x616C
    BNE +19 ; ahn8_fs_write.c:3577      BNE L_489
.org 0x616E
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3579      LDXI16 RP0,[RP3+12]
.org 0x6171
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:3580      LDI16 RP1,0xFFFF
.org 0x6175
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3581      CMP16 RP0,RP1
.org 0x6177
    BEQ +6 ; ahn8_fs_write.c:3582      BEQ L_492
.org 0x6179
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3584      LDI16 RP0,0x0102
.org 0x617D
    JR +89 ; ahn8_fs_write.c:3585      JR L_453
.org 0x617F
    JR +56 ; ahn8_fs_write.c:3588      JR L_490
.org 0x6181
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3591      LDXI16 RP0,[RP3+12]
.org 0x6184
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:3592      LDI16 RP1,0x0003
.org 0x6188
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3593      CMP16 RP0,RP1
.org 0x618A
    BLO +31 ; ahn8_fs_write.c:3594      BLO L_496
.org 0x618C
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3596      LDXI16 RP0,[RP3+12]
.org 0x618F
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3597      LDI16 RP1,0x1000
.org 0x6193
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3598      CMP16 RP0,RP1
.org 0x6195
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3599      LDI16 RP0,1
.org 0x6199
    BHS +4 ; ahn8_fs_write.c:3600      BHS +4
.org 0x619B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3601      LDI16 RP0,0
.org 0x619F
    OR R0,R1 ; ahn8_fs_write.c:3602      OR R0,R1
.org 0x61A1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3603      LDI16 RP0,0
.org 0x61A5
    BEQ +2 ; ahn8_fs_write.c:3604      BEQ +2
.org 0x61A7
    INC16 RP0 ; ahn8_fs_write.c:3605      INC16 RP0
.org 0x61A9
    JR +4 ; ahn8_fs_write.c:3606      JR L_497
.org 0x61AB
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3608      LDI16 RP0,1
.org 0x61AF
    OR R0,R1 ; ahn8_fs_write.c:3610      OR R0,R1
.org 0x61B1
    BEQ +6 ; ahn8_fs_write.c:3611      BEQ L_494
.org 0x61B3
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3613      LDI16 RP0,0x0102
.org 0x61B7
    JR +31 ; ahn8_fs_write.c:3614      JR L_453
.org 0x61B9
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3618      LDXI16 RP0,[RP3+12]
.org 0x61BC
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3619      STXI16 [RP3+4],RP0
.org 0x61BF
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3623      LDXI16 RP0,[RP3+10]
.org 0x61C2
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3624      MOV16 RP2,RP0
.org 0x61C4
    INC16 RP0 ; ahn8_fs_write.c:3625      INC16 RP0
.org 0x61C6
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3626      STXI16 [RP3+10],RP0
.org 0x61C9
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3627      MOV16 RP0,RP2
.org 0x61CB
    JMP 0x60E6 ; ahn8_fs_write.c:3628      JMP L_479
.org 0x61CE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3632      LDI16 RP0,0x0000
.org 0x61D2
    JR +4 ; ahn8_fs_write.c:3633      JR L_453
.org 0x61D4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3635      LDI16 RP0,0
.org 0x61D8
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3637      LDI16 RP1,14
.org 0x61DC
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3638      ADD16 RP3,RP1
.org 0x61DE
    RET ; ahn8_fs_write.c:3639      RET
.org 0x61DF
    LDI16 RP1,0x000A ; ahn8_fs_write.c:3643      LDI16 RP1,10
.org 0x61E3
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3644      SUB16 RP3,RP1
.org 0x61E5
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3645      LDI16 RP1,0xA000
.org 0x61E9
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3646      CMP16 RP3,RP1
.org 0x61EB
    BHS +3 ; ahn8_fs_write.c:3647      BHS +3
.org 0x61ED
    JMP 0x6B0C ; ahn8_fs_write.c:3648      JMP __frame_fault
.org 0x61F0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3653      LDI16 RP0,0x0000
.org 0x61F4
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3654      STXI16 [RP3+0],RP0
.org 0x61F7
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3656      LDXI16 RP0,[RP3+0]
.org 0x61FA
    LD16 RP1,[0x9073] ; ahn8_fs_write.c:3657      LD16 RP1,[g_oldcount_1142]
.org 0x61FE
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3658      CMP16 RP0,RP1
.org 0x6200
    BHS +55 ; ahn8_fs_write.c:3659      BHS L_506
.org 0x6202
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:3661      LDI16 RP0,g_oldchain_1078
.org 0x6206
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:3662      LDXI16 RP1,[RP3+0]
.org 0x6209
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3663      ADD16 RP1,RP1
.org 0x620B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3664      ADD16 RP0,RP1
.org 0x620D
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:3665      LDX16 RP0,[RP0]
.org 0x620F
    PUSH16 RP0 ; ahn8_fs_write.c:3666      PUSH16 RP0
.org 0x6211
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3667      LDI16 RP0,0x0000
.org 0x6215
    PUSH16 RP0 ; ahn8_fs_write.c:3668      PUSH16 RP0
.org 0x6217
    CALL 0x4FD1 ; ahn8_fs_write.c:3669      CALL fn_fat_set_63
.org 0x621A
    ADJSP +4 ; ahn8_fs_write.c:3670      ADJSP +4
.org 0x621C
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3671      STXI16 [RP3+2],RP0
.org 0x621F
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3672      LDXI16 RP0,[RP3+2]
.org 0x6222
    OR R0,R1 ; ahn8_fs_write.c:3673      OR R0,R1
.org 0x6224
    BEQ +5 ; ahn8_fs_write.c:3674      BEQ L_508
.org 0x6226
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3676      LDXI16 RP0,[RP3+2]
.org 0x6229
    JR +24 ; ahn8_fs_write.c:3677      JR L_498
.org 0x622B
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3681      LDXI16 RP0,[RP3+0]
.org 0x622E
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3682      MOV16 RP2,RP0
.org 0x6230
    INC16 RP0 ; ahn8_fs_write.c:3683      INC16 RP0
.org 0x6232
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3684      STXI16 [RP3+0],RP0
.org 0x6235
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3685      MOV16 RP0,RP2
.org 0x6237
    JR -66 ; ahn8_fs_write.c:3686      JR L_504
.org 0x6239
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3689      LDI16 RP0,0x0000
.org 0x623D
    JR +4 ; ahn8_fs_write.c:3690      JR L_498
.org 0x623F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3692      LDI16 RP0,0
.org 0x6243
    LDI16 RP1,0x000A ; ahn8_fs_write.c:3694      LDI16 RP1,10
.org 0x6247
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3695      ADD16 RP3,RP1
.org 0x6249
    RET ; ahn8_fs_write.c:3696      RET
.org 0x624A
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:3700      LDI16 RP1,32
.org 0x624E
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3701      SUB16 RP3,RP1
.org 0x6250
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3702      LDI16 RP1,0xA000
.org 0x6254
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3703      CMP16 RP3,RP1
.org 0x6256
    BHS +3 ; ahn8_fs_write.c:3704      BHS +3
.org 0x6258
    JMP 0x6B0C ; ahn8_fs_write.c:3705      JMP __frame_fault
.org 0x625B
    LDS16 RP0,[SP+8] ; ahn8_fs_write.c:3706      LDS16 RP0,[SP+8]
.org 0x625E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3707      STXI16 [RP3+0],RP0
.org 0x6261
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:3708      LDS16 RP0,[SP+6]
.org 0x6264
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3709      STXI16 [RP3+2],RP0
.org 0x6267
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:3710      LDS16 RP0,[SP+4]
.org 0x626A
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3711      STXI16 [RP3+4],RP0
.org 0x626D
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:3712      LDS16 RP0,[SP+2]
.org 0x6270
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3713      STXI16 [RP3+6],RP0
.org 0x6273
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3721      LDI16 RP0,0x0000
.org 0x6277
    STXI16 [RP3+18],RP0 ; ahn8_fs_write.c:3722      STXI16 [RP3+18],RP0
.org 0x627A
    LDI16 RP0,0x0003 ; ahn8_fs_write.c:3725      LDI16 RP0,0x0003
.org 0x627E
    STXI16 [RP3+22],RP0 ; ahn8_fs_write.c:3726      STXI16 [RP3+22],RP0
.org 0x6281
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3728      LDI16 RP0,0x0000
.org 0x6285
    STXI16 [RP3+24],RP0 ; ahn8_fs_write.c:3729      STXI16 [RP3+24],RP0
.org 0x6288
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3733      LDXI16 RP0,[RP3+4]
.org 0x628B
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3734      LDI16 RP1,0x1000
.org 0x628F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3735      CMP16 RP0,RP1
.org 0x6291
    BLS +7 ; ahn8_fs_write.c:3736      BLS L_523
.org 0x6293
    LDI16 RP0,0x0104 ; ahn8_fs_write.c:3738      LDI16 RP0,0x0104
.org 0x6297
    JMP 0x69F6 ; ahn8_fs_write.c:3739      JMP L_510
.org 0x629A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3742      LDXI16 RP0,[RP3+0]
.org 0x629D
    PUSH16 RP0 ; ahn8_fs_write.c:3743      PUSH16 RP0
.org 0x629F
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:3744      LDI16 RP0,g_newname_1035
.org 0x62A3
    PUSH16 RP0 ; ahn8_fs_write.c:3745      PUSH16 RP0
.org 0x62A5
    CALL 0x5792 ; ahn8_fs_write.c:3746      CALL fn_name83_66
.org 0x62A8
    ADJSP +4 ; ahn8_fs_write.c:3747      ADJSP +4
.org 0x62AA
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3748      STXI16 [RP3+8],RP0
.org 0x62AD
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3749      LDXI16 RP0,[RP3+8]
.org 0x62B0
    OR R0,R1 ; ahn8_fs_write.c:3750      OR R0,R1
.org 0x62B2
    BEQ +6 ; ahn8_fs_write.c:3751      BEQ L_525
.org 0x62B4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3753      LDXI16 RP0,[RP3+8]
.org 0x62B7
    JMP 0x69F6 ; ahn8_fs_write.c:3754      JMP L_510
.org 0x62BA
    CALL 0x52E7 ; ahn8_fs_write.c:3757      CALL fn_profile_65
.org 0x62BD
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3758      STXI16 [RP3+8],RP0
.org 0x62C0
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3759      LDXI16 RP0,[RP3+8]
.org 0x62C3
    OR R0,R1 ; ahn8_fs_write.c:3760      OR R0,R1
.org 0x62C5
    BEQ +6 ; ahn8_fs_write.c:3761      BEQ L_527
.org 0x62C7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3763      LDXI16 RP0,[RP3+8]
.org 0x62CA
    JMP 0x69F6 ; ahn8_fs_write.c:3764      JMP L_510
.org 0x62CD
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:3766      LDI16 RP0,g_newname_1035
.org 0x62D1
    PUSH16 RP0 ; ahn8_fs_write.c:3767      PUSH16 RP0
.org 0x62D3
    CALL 0x5A7D ; ahn8_fs_write.c:3768      CALL fn_find_67
.org 0x62D6
    ADJSP +2 ; ahn8_fs_write.c:3769      ADJSP +2
.org 0x62D8
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3770      STXI16 [RP3+8],RP0
.org 0x62DB
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3771      LDXI16 RP0,[RP3+8]
.org 0x62DE
    OR R0,R1 ; ahn8_fs_write.c:3772      OR R0,R1
.org 0x62E0
    BEQ +6 ; ahn8_fs_write.c:3773      BEQ L_529
.org 0x62E2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3775      LDXI16 RP0,[RP3+8]
.org 0x62E5
    JMP 0x69F6 ; ahn8_fs_write.c:3776      JMP L_510
.org 0x62E8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3779      LDI16 RP0,0x0000
.org 0x62EC
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:3780      ST16 [g_oldcount_1142+0],RP0
.org 0x62F0
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3782      LD16 RP0,[g_slot_1048]
.org 0x62F4
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3783      LDI16 RP1,0x0200
.org 0x62F8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3784      CMP16 RP0,RP1
.org 0x62FA
    BEQ +88 ; ahn8_fs_write.c:3785      BEQ L_531
.org 0x62FC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3788      LDXI16 RP0,[RP3+6]
.org 0x62FF
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:3789      LDI16 RP1,0x0001
.org 0x6303
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3790      CMP16 RP0,RP1
.org 0x6305
    BEQ +7 ; ahn8_fs_write.c:3791      BEQ L_534
.org 0x6307
    LDI16 RP0,0x0108 ; ahn8_fs_write.c:3793      LDI16 RP0,0x0108
.org 0x630B
    JMP 0x69F6 ; ahn8_fs_write.c:3794      JMP L_510
.org 0x630E
    CALL 0x5D79 ; ahn8_fs_write.c:3797      CALL fn_writable_entry_68
.org 0x6311
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3798      STXI16 [RP3+8],RP0
.org 0x6314
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3799      LDXI16 RP0,[RP3+8]
.org 0x6317
    OR R0,R1 ; ahn8_fs_write.c:3800      OR R0,R1
.org 0x6319
    BEQ +6 ; ahn8_fs_write.c:3801      BEQ L_536
.org 0x631B
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3803      LDXI16 RP0,[RP3+8]
.org 0x631E
    JMP 0x69F6 ; ahn8_fs_write.c:3804      JMP L_510
.org 0x6321
    LDI16 RP0,0x1000 ; ahn8_fs_write.c:3806      LDI16 RP0,0x1000
.org 0x6325
    PUSH16 RP0 ; ahn8_fs_write.c:3807      PUSH16 RP0
.org 0x6327
    CALL 0x5F74 ; ahn8_fs_write.c:3808      CALL fn_old_file_70
.org 0x632A
    ADJSP +2 ; ahn8_fs_write.c:3809      ADJSP +2
.org 0x632C
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3810      STXI16 [RP3+8],RP0
.org 0x632F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3811      LDXI16 RP0,[RP3+8]
.org 0x6332
    OR R0,R1 ; ahn8_fs_write.c:3812      OR R0,R1
.org 0x6334
    BEQ +6 ; ahn8_fs_write.c:3813      BEQ L_538
.org 0x6336
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3815      LDXI16 RP0,[RP3+8]
.org 0x6339
    JMP 0x69F6 ; ahn8_fs_write.c:3816      JMP L_510
.org 0x633C
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3819      LD16 RP0,[g_slot_1048]
.org 0x6340
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3820      STXI16 [RP3+10],RP0
.org 0x6343
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:3821      LD16 RP0,[g_dir_cluster_1054]
.org 0x6347
    STXI16 [RP3+26],RP0 ; ahn8_fs_write.c:3822      STXI16 [RP3+26],RP0
.org 0x634A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3823      LDI16 RP0,0x0000
.org 0x634E
    STXI16 [RP3+20],RP0 ; ahn8_fs_write.c:3824      STXI16 [RP3+20],RP0
.org 0x6351
    JMP 0x6452 ; ahn8_fs_write.c:3826      JMP L_532
.org 0x6354
    LD16 RP0,[0x9017] ; ahn8_fs_write.c:3829      LD16 RP0,[g_free_slot_1050]
.org 0x6358
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3830      STXI16 [RP3+10],RP0
.org 0x635B
    LD16 RP0,[0x901D] ; ahn8_fs_write.c:3831      LD16 RP0,[g_free_cluster_1056]
.org 0x635F
    STXI16 [RP3+26],RP0 ; ahn8_fs_write.c:3832      STXI16 [RP3+26],RP0
.org 0x6362
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3834      LDXI16 RP0,[RP3+10]
.org 0x6365
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3835      LDI16 RP1,0x0200
.org 0x6369
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3836      CMP16 RP0,RP1
.org 0x636B
    BEQ +3 ; ahn8_fs_write.c:3837      BEQ +3
.org 0x636D
    JMP 0x6411 ; ahn8_fs_write.c:3838      JMP L_541
.org 0x6370
    LD16 RP0,[0x9021] ; ahn8_fs_write.c:3840      LD16 RP0,[g_dir_count_1060]
.org 0x6374
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:3841      LDI16 RP1,0x0008
.org 0x6378
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3842      CMP16 RP0,RP1
.org 0x637A
    BLO +7 ; ahn8_fs_write.c:3843      BLO L_544
.org 0x637C
    LDI16 RP0,0x0109 ; ahn8_fs_write.c:3845      LDI16 RP0,0x0109
.org 0x6380
    JMP 0x69F6 ; ahn8_fs_write.c:3846      JMP L_510
.org 0x6383
    LD16 RP0,[0x901F] ; ahn8_fs_write.c:3849      LD16 RP0,[g_tail_1058]
.org 0x6387
    OR R0,R1 ; ahn8_fs_write.c:3850      OR R0,R1
.org 0x6389
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3851      LDI16 RP0,0
.org 0x638D
    BNE +2 ; ahn8_fs_write.c:3852      BNE +2
.org 0x638F
    INC16 RP0 ; ahn8_fs_write.c:3853      INC16 RP0
.org 0x6391
    OR R0,R1 ; ahn8_fs_write.c:3854      OR R0,R1
.org 0x6393
    BEQ +7 ; ahn8_fs_write.c:3855      BEQ L_546
.org 0x6395
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3857      LDI16 RP0,0x010A
.org 0x6399
    JMP 0x69F6 ; ahn8_fs_write.c:3858      JMP L_510
.org 0x639C
    LD16 RP0,[0x901F] ; ahn8_fs_write.c:3861      LD16 RP0,[g_tail_1058]
.org 0x63A0
    PUSH16 RP0 ; ahn8_fs_write.c:3862      PUSH16 RP0
.org 0x63A2
    LDI16 RP0,0x000E ; ahn8_fs_write.c:3863      LDI16 RP0,14
.org 0x63A6
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3864      ADD16 RP0,RP3
.org 0x63A8
    PUSH16 RP0 ; ahn8_fs_write.c:3865      PUSH16 RP0
.org 0x63AA
    CALL 0x4DC1 ; ahn8_fs_write.c:3866      CALL fn_fat_get_62
.org 0x63AD
    ADJSP +4 ; ahn8_fs_write.c:3867      ADJSP +4
.org 0x63AF
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3868      STXI16 [RP3+8],RP0
.org 0x63B2
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3869      LDXI16 RP0,[RP3+8]
.org 0x63B5
    OR R0,R1 ; ahn8_fs_write.c:3870      OR R0,R1
.org 0x63B7
    BEQ +6 ; ahn8_fs_write.c:3871      BEQ L_548
.org 0x63B9
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3873      LDXI16 RP0,[RP3+8]
.org 0x63BC
    JMP 0x69F6 ; ahn8_fs_write.c:3874      JMP L_510
.org 0x63BF
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:3876      LDXI16 RP0,[RP3+14]
.org 0x63C2
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:3877      LDI16 RP1,0xFFFF
.org 0x63C6
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3878      CMP16 RP0,RP1
.org 0x63C8
    BEQ +7 ; ahn8_fs_write.c:3879      BEQ L_550
.org 0x63CA
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3881      LDI16 RP0,0x010A
.org 0x63CE
    JMP 0x69F6 ; ahn8_fs_write.c:3882      JMP L_510
.org 0x63D1
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write.c:3885      LDXI16 RP0,[RP3+22]
.org 0x63D4
    PUSH16 RP0 ; ahn8_fs_write.c:3886      PUSH16 RP0
.org 0x63D6
    LDI16 RP0,0x0018 ; ahn8_fs_write.c:3887      LDI16 RP0,24
.org 0x63DA
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3888      ADD16 RP0,RP3
.org 0x63DC
    PUSH16 RP0 ; ahn8_fs_write.c:3889      PUSH16 RP0
.org 0x63DE
    CALL 0x5DF0 ; ahn8_fs_write.c:3890      CALL fn_alloc_69
.org 0x63E1
    ADJSP +4 ; ahn8_fs_write.c:3891      ADJSP +4
.org 0x63E3
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3892      STXI16 [RP3+8],RP0
.org 0x63E6
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3893      LDXI16 RP0,[RP3+8]
.org 0x63E9
    OR R0,R1 ; ahn8_fs_write.c:3894      OR R0,R1
.org 0x63EB
    BEQ +6 ; ahn8_fs_write.c:3895      BEQ L_552
.org 0x63ED
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3897      LDXI16 RP0,[RP3+8]
.org 0x63F0
    JMP 0x69F6 ; ahn8_fs_write.c:3898      JMP L_510
.org 0x63F3
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:3900      LDXI16 RP0,[RP3+24]
.org 0x63F6
    INC16 RP0 ; ahn8_fs_write.c:3901      INC16 RP0
.org 0x63F8
    STXI16 [RP3+22],RP0 ; ahn8_fs_write.c:3902      STXI16 [RP3+22],RP0
.org 0x63FB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3904      LDI16 RP0,0x0000
.org 0x63FF
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3905      STXI16 [RP3+10],RP0
.org 0x6402
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:3906      LDXI16 RP0,[RP3+24]
.org 0x6405
    STXI16 [RP3+26],RP0 ; ahn8_fs_write.c:3907      STXI16 [RP3+26],RP0
.org 0x6408
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3908      LDI16 RP0,0x0001
.org 0x640C
    STXI16 [RP3+20],RP0 ; ahn8_fs_write.c:3909      STXI16 [RP3+20],RP0
.org 0x640F
    JR +65 ; ahn8_fs_write.c:3911      JR L_542
.org 0x6411
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:3914      LDI16 RP0,0x0460
.org 0x6415
    LDXI16 RP1,[RP3+26] ; ahn8_fs_write.c:3915      LDXI16 RP1,[RP3+26]
.org 0x6418
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3916      ADD16 RP0,RP1
.org 0x641A
    PUSH16 RP0 ; ahn8_fs_write.c:3917      PUSH16 RP0
.org 0x641C
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3918      LDI16 RP0,g_directory_512
.org 0x6420
    PUSH16 RP0 ; ahn8_fs_write.c:3919      PUSH16 RP0
.org 0x6422
    CALL 0x4C0C ; ahn8_fs_write.c:3920      CALL fn_rd_56
.org 0x6425
    ADJSP +4 ; ahn8_fs_write.c:3921      ADJSP +4
.org 0x6427
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3922      STXI16 [RP3+8],RP0
.org 0x642A
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3923      LDXI16 RP0,[RP3+8]
.org 0x642D
    OR R0,R1 ; ahn8_fs_write.c:3924      OR R0,R1
.org 0x642F
    BEQ +6 ; ahn8_fs_write.c:3925      BEQ L_555
.org 0x6431
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3927      LDXI16 RP0,[RP3+8]
.org 0x6434
    JMP 0x69F6 ; ahn8_fs_write.c:3928      JMP L_510
.org 0x6437
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3930      LDI16 RP0,g_directory_512
.org 0x643B
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:3931      LDXI16 RP1,[RP3+10]
.org 0x643E
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3932      ADD16 RP0,RP1
.org 0x6440
    LDX R0,[RP0] ; ahn8_fs_write.c:3933      LDX R0,[RP0]
.org 0x6442
    LDI R1,0x00 ; ahn8_fs_write.c:3934      LDI R1,0
.org 0x6445
    OR R0,R1 ; ahn8_fs_write.c:3935      OR R0,R1
.org 0x6447
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3936      LDI16 RP0,0
.org 0x644B
    BNE +2 ; ahn8_fs_write.c:3937      BNE +2
.org 0x644D
    INC16 RP0 ; ahn8_fs_write.c:3938      INC16 RP0
.org 0x644F
    STXI16 [RP3+20],RP0 ; ahn8_fs_write.c:3939      STXI16 [RP3+20],RP0
.org 0x6452
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3945      LDXI16 RP0,[RP3+6]
.org 0x6455
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:3946      LDI16 RP1,0x0002
.org 0x6459
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3947      CMP16 RP0,RP1
.org 0x645B
    BNE +6 ; ahn8_fs_write.c:3948      BNE L_557
.org 0x645D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3950      LDI16 RP0,0x0001
.org 0x6461
    JR +18 ; ahn8_fs_write.c:3951      JR L_558
.org 0x6463
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3953      LDXI16 RP0,[RP3+4]
.org 0x6466
    LDI16 RP1,0x01FF ; ahn8_fs_write.c:3954      LDI16 RP1,0x01FF
.org 0x646A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3955      ADD16 RP0,RP1
.org 0x646C
    MOV R0,R1 ; ahn8_fs_write.c:3956      MOV R0,R1
.org 0x646E
    LDI R1,0x00 ; ahn8_fs_write.c:3957      LDI R1,0
.org 0x6471
    SHR R1 ; ahn8_fs_write.c:3958      SHR R1
.org 0x6473
    RCR R0 ; ahn8_fs_write.c:3959      RCR R0
.org 0x6475
    STXI16 [RP3+16],RP0 ; ahn8_fs_write.c:3961      STXI16 [RP3+16],RP0
.org 0x6478
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3963      LDI16 RP0,0x0000
.org 0x647C
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:3964      STXI16 [RP3+12],RP0
.org 0x647F
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3966      LDXI16 RP0,[RP3+12]
.org 0x6482
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:3967      LDXI16 RP1,[RP3+16]
.org 0x6485
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3968      CMP16 RP0,RP1
.org 0x6487
    BHS +71 ; ahn8_fs_write.c:3969      BHS L_562
.org 0x6489
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write.c:3971      LDXI16 RP0,[RP3+22]
.org 0x648C
    PUSH16 RP0 ; ahn8_fs_write.c:3972      PUSH16 RP0
.org 0x648E
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:3973      LDI16 RP0,g_newchain_1062
.org 0x6492
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:3974      LDXI16 RP1,[RP3+12]
.org 0x6495
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3975      ADD16 RP1,RP1
.org 0x6497
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3976      ADD16 RP0,RP1
.org 0x6499
    PUSH16 RP0 ; ahn8_fs_write.c:3977      PUSH16 RP0
.org 0x649B
    CALL 0x5DF0 ; ahn8_fs_write.c:3978      CALL fn_alloc_69
.org 0x649E
    ADJSP +4 ; ahn8_fs_write.c:3979      ADJSP +4
.org 0x64A0
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3980      STXI16 [RP3+8],RP0
.org 0x64A3
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3981      LDXI16 RP0,[RP3+8]
.org 0x64A6
    OR R0,R1 ; ahn8_fs_write.c:3982      OR R0,R1
.org 0x64A8
    BEQ +6 ; ahn8_fs_write.c:3983      BEQ L_564
.org 0x64AA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3985      LDXI16 RP0,[RP3+8]
.org 0x64AD
    JMP 0x69F6 ; ahn8_fs_write.c:3986      JMP L_510
.org 0x64B0
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:3988      LDI16 RP0,g_newchain_1062
.org 0x64B4
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:3989      LDXI16 RP1,[RP3+12]
.org 0x64B7
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3990      ADD16 RP1,RP1
.org 0x64B9
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3991      ADD16 RP0,RP1
.org 0x64BB
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:3992      LDX16 RP0,[RP0]
.org 0x64BD
    INC16 RP0 ; ahn8_fs_write.c:3993      INC16 RP0
.org 0x64BF
    STXI16 [RP3+22],RP0 ; ahn8_fs_write.c:3994      STXI16 [RP3+22],RP0
.org 0x64C2
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3997      LDXI16 RP0,[RP3+12]
.org 0x64C5
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3998      MOV16 RP2,RP0
.org 0x64C7
    INC16 RP0 ; ahn8_fs_write.c:3999      INC16 RP0
.org 0x64C9
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4000      STXI16 [RP3+12],RP0
.org 0x64CC
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4001      MOV16 RP0,RP2
.org 0x64CE
    JR -81 ; ahn8_fs_write.c:4002      JR L_560
.org 0x64D0
    CALL 0x5104 ; ahn8_fs_write.c:4006      CALL fn_unknown_counts_64
.org 0x64D3
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4007      STXI16 [RP3+8],RP0
.org 0x64D6
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4008      LDXI16 RP0,[RP3+8]
.org 0x64D9
    OR R0,R1 ; ahn8_fs_write.c:4009      OR R0,R1
.org 0x64DB
    BEQ +6 ; ahn8_fs_write.c:4010      BEQ L_566
.org 0x64DD
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4012      LDXI16 RP0,[RP3+8]
.org 0x64E0
    JMP 0x69F6 ; ahn8_fs_write.c:4013      JMP L_510
.org 0x64E3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4016      LDI16 RP0,0x0000
.org 0x64E7
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4017      STXI16 [RP3+12],RP0
.org 0x64EA
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4019      LDXI16 RP0,[RP3+12]
.org 0x64ED
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:4020      LDXI16 RP1,[RP3+16]
.org 0x64F0
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4021      CMP16 RP0,RP1
.org 0x64F2
    BLO +3 ; ahn8_fs_write.c:4022      BLO +3
.org 0x64F4
    JMP 0x66DF ; ahn8_fs_write.c:4023      JMP L_571
.org 0x64F7
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4025      LDXI16 RP0,[RP3+12]
.org 0x64FA
    MOV R1,R0 ; ahn8_fs_write.c:4026      MOV R1,R0
.org 0x64FC
    LDI R0,0x00 ; ahn8_fs_write.c:4027      LDI R0,0
.org 0x64FF
    SHL R0 ; ahn8_fs_write.c:4028      SHL R0
.org 0x6501
    RCL R1 ; ahn8_fs_write.c:4029      RCL R1
.org 0x6503
    STXI16 [RP3+28],RP0 ; ahn8_fs_write.c:4030      STXI16 [RP3+28],RP0
.org 0x6506
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:4032      LDXI16 RP0,[RP3+4]
.org 0x6509
    LDXI16 RP1,[RP3+28] ; ahn8_fs_write.c:4033      LDXI16 RP1,[RP3+28]
.org 0x650C
    SUB16 RP0,RP1 ; ahn8_fs_write.c:4034      SUB16 RP0,RP1
.org 0x650E
    STXI16 [RP3+30],RP0 ; ahn8_fs_write.c:4035      STXI16 [RP3+30],RP0
.org 0x6511
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write.c:4037      LDXI16 RP0,[RP3+30]
.org 0x6514
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:4038      LDI16 RP1,0x0200
.org 0x6518
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4039      CMP16 RP0,RP1
.org 0x651A
    BLS +7 ; ahn8_fs_write.c:4040      BLS L_575
.org 0x651C
    LDI16 RP0,0x0200 ; ahn8_fs_write.c:4042      LDI16 RP0,0x0200
.org 0x6520
    STXI16 [RP3+30],RP0 ; ahn8_fs_write.c:4043      STXI16 [RP3+30],RP0
.org 0x6523
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:4046      LDXI16 RP0,[RP3+2]
.org 0x6526
    LDXI16 RP1,[RP3+28] ; ahn8_fs_write.c:4047      LDXI16 RP1,[RP3+28]
.org 0x6529
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4048      ADD16 RP0,RP1
.org 0x652B
    PUSH16 RP0 ; ahn8_fs_write.c:4049      PUSH16 RP0
.org 0x652D
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4050      LDI16 RP0,g_blockbuf_0
.org 0x6531
    PUSH16 RP0 ; ahn8_fs_write.c:4051      PUSH16 RP0
.org 0x6533
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write.c:4052      LDXI16 RP0,[RP3+30]
.org 0x6536
    PUSH16 RP0 ; ahn8_fs_write.c:4053      PUSH16 RP0
.org 0x6538
    CALL 0x73AB ; ahn8_fs_write.c:4054      CALL c_61686E385F66735F636F7079
.org 0x653B
    ADJSP +6 ; ahn8_fs_write.c:4055      ADJSP +6
.org 0x653D
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write.c:4056      LDXI16 RP0,[RP3+30]
.org 0x6540
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4057      STXI16 [RP3+14],RP0
.org 0x6543
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4059      LDXI16 RP0,[RP3+14]
.org 0x6546
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:4060      LDI16 RP1,0x0200
.org 0x654A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4061      CMP16 RP0,RP1
.org 0x654C
    BHS +36 ; ahn8_fs_write.c:4062      BHS L_580
.org 0x654E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4064      LDI16 RP0,g_blockbuf_0
.org 0x6552
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write.c:4065      LDXI16 RP1,[RP3+14]
.org 0x6555
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4066      ADD16 RP0,RP1
.org 0x6557
    PUSH16 RP0 ; ahn8_fs_write.c:4067      PUSH16 RP0
.org 0x6559
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4068      LDI16 RP0,0x0000
.org 0x655D
    LDI R1,0x00 ; ahn8_fs_write.c:4069      LDI R1,0
.org 0x6560
    POP16 RP1 ; ahn8_fs_write.c:4070      POP16 RP1
.org 0x6562
    STX [RP1],R0 ; ahn8_fs_write.c:4071      STX [RP1],R0
.org 0x6564
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4073      LDXI16 RP0,[RP3+14]
.org 0x6567
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4074      MOV16 RP2,RP0
.org 0x6569
    INC16 RP0 ; ahn8_fs_write.c:4075      INC16 RP0
.org 0x656B
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4076      STXI16 [RP3+14],RP0
.org 0x656E
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4077      MOV16 RP0,RP2
.org 0x6570
    JR -47 ; ahn8_fs_write.c:4078      JR L_578
.org 0x6572
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4082      LDXI16 RP0,[RP3+6]
.org 0x6575
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:4083      LDI16 RP1,0x0002
.org 0x6579
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4084      CMP16 RP0,RP1
.org 0x657B
    BEQ +3 ; ahn8_fs_write.c:4085      BEQ +3
.org 0x657D
    JMP 0x669A ; ahn8_fs_write.c:4086      JMP L_581
.org 0x6580
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4088      LDI16 RP0,0x0000
.org 0x6584
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4089      STXI16 [RP3+14],RP0
.org 0x6587
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4091      LDXI16 RP0,[RP3+14]
.org 0x658A
    LDI16 RP1,0x0016 ; ahn8_fs_write.c:4092      LDI16 RP1,0x0016
.org 0x658E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4093      CMP16 RP0,RP1
.org 0x6590
    BHS +89 ; ahn8_fs_write.c:4094      BHS L_587
.org 0x6592
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4096      LDXI16 RP0,[RP3+14]
.org 0x6595
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4097      LDI16 RP1,0x000B
.org 0x6599
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4098      CMP16 RP0,RP1
.org 0x659B
    BHS +24 ; ahn8_fs_write.c:4099      BHS L_589
.org 0x659D
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4101      LDI16 RP0,g_blockbuf_0
.org 0x65A1
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write.c:4102      LDXI16 RP1,[RP3+14]
.org 0x65A4
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4103      ADD16 RP0,RP1
.org 0x65A6
    PUSH16 RP0 ; ahn8_fs_write.c:4104      PUSH16 RP0
.org 0x65A8
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4105      LDI16 RP0,0x0020
.org 0x65AC
    LDI R1,0x00 ; ahn8_fs_write.c:4106      LDI R1,0
.org 0x65AF
    POP16 RP1 ; ahn8_fs_write.c:4107      POP16 RP1
.org 0x65B1
    STX [RP1],R0 ; ahn8_fs_write.c:4108      STX [RP1],R0
.org 0x65B3
    JR +40 ; ahn8_fs_write.c:4109      JR L_590
.org 0x65B5
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4111      LDI16 RP0,g_blockbuf_0
.org 0x65B9
    PUSH16 RP0 ; ahn8_fs_write.c:4112      PUSH16 RP0
.org 0x65BB
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4113      LDI16 RP0,0x0020
.org 0x65BF
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write.c:4114      LDXI16 RP1,[RP3+14]
.org 0x65C2
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4115      ADD16 RP0,RP1
.org 0x65C4
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4116      LDI16 RP1,0x000B
.org 0x65C8
    SUB16 RP0,RP1 ; ahn8_fs_write.c:4117      SUB16 RP0,RP1
.org 0x65CA
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4118      MOV16 RP1,RP0
.org 0x65CC
    POP16 RP0 ; ahn8_fs_write.c:4119      POP16 RP0
.org 0x65CE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4120      ADD16 RP0,RP1
.org 0x65D0
    PUSH16 RP0 ; ahn8_fs_write.c:4121      PUSH16 RP0
.org 0x65D2
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4122      LDI16 RP0,0x0020
.org 0x65D6
    LDI R1,0x00 ; ahn8_fs_write.c:4123      LDI R1,0
.org 0x65D9
    POP16 RP1 ; ahn8_fs_write.c:4124      POP16 RP1
.org 0x65DB
    STX [RP1],R0 ; ahn8_fs_write.c:4125      STX [RP1],R0
.org 0x65DD
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4129      LDXI16 RP0,[RP3+14]
.org 0x65E0
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4130      MOV16 RP2,RP0
.org 0x65E2
    INC16 RP0 ; ahn8_fs_write.c:4131      INC16 RP0
.org 0x65E4
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4132      STXI16 [RP3+14],RP0
.org 0x65E7
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4133      MOV16 RP0,RP2
.org 0x65E9
    JR -100 ; ahn8_fs_write.c:4134      JR L_585
.org 0x65EB
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4138      LDI16 RP0,g_blockbuf_0
.org 0x65EF
    PUSH16 RP0 ; ahn8_fs_write.c:4139      PUSH16 RP0
.org 0x65F1
    LDI16 RP0,0x002E ; ahn8_fs_write.c:4140      LDI16 RP0,0x002E
.org 0x65F5
    LDI R1,0x00 ; ahn8_fs_write.c:4141      LDI R1,0
.org 0x65F8
    POP16 RP1 ; ahn8_fs_write.c:4142      POP16 RP1
.org 0x65FA
    STX [RP1],R0 ; ahn8_fs_write.c:4143      STX [RP1],R0
.org 0x65FC
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4144      LDI16 RP0,g_blockbuf_0
.org 0x6600
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4145      LDI16 RP1,0x0020
.org 0x6604
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4146      ADD16 RP0,RP1
.org 0x6606
    PUSH16 RP0 ; ahn8_fs_write.c:4147      PUSH16 RP0
.org 0x6608
    LDI16 RP0,0x002E ; ahn8_fs_write.c:4148      LDI16 RP0,0x002E
.org 0x660C
    LDI R1,0x00 ; ahn8_fs_write.c:4149      LDI R1,0
.org 0x660F
    POP16 RP1 ; ahn8_fs_write.c:4150      POP16 RP1
.org 0x6611
    STX [RP1],R0 ; ahn8_fs_write.c:4151      STX [RP1],R0
.org 0x6613
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4152      LDI16 RP0,g_blockbuf_0
.org 0x6617
    LDI16 RP1,0x0021 ; ahn8_fs_write.c:4153      LDI16 RP1,0x0021
.org 0x661B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4154      ADD16 RP0,RP1
.org 0x661D
    PUSH16 RP0 ; ahn8_fs_write.c:4155      PUSH16 RP0
.org 0x661F
    LDI16 RP0,0x002E ; ahn8_fs_write.c:4156      LDI16 RP0,0x002E
.org 0x6623
    LDI R1,0x00 ; ahn8_fs_write.c:4157      LDI R1,0
.org 0x6626
    POP16 RP1 ; ahn8_fs_write.c:4158      POP16 RP1
.org 0x6628
    STX [RP1],R0 ; ahn8_fs_write.c:4159      STX [RP1],R0
.org 0x662A
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4161      LDI16 RP0,g_blockbuf_0
.org 0x662E
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4162      LDI16 RP1,0x000B
.org 0x6632
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4163      ADD16 RP0,RP1
.org 0x6634
    PUSH16 RP0 ; ahn8_fs_write.c:4164      PUSH16 RP0
.org 0x6636
    LDI16 RP0,0x0010 ; ahn8_fs_write.c:4165      LDI16 RP0,0x0010
.org 0x663A
    LDI R1,0x00 ; ahn8_fs_write.c:4166      LDI R1,0
.org 0x663D
    POP16 RP1 ; ahn8_fs_write.c:4167      POP16 RP1
.org 0x663F
    STX [RP1],R0 ; ahn8_fs_write.c:4168      STX [RP1],R0
.org 0x6641
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4169      LDI16 RP0,g_blockbuf_0
.org 0x6645
    LDI16 RP1,0x002B ; ahn8_fs_write.c:4170      LDI16 RP1,0x002B
.org 0x6649
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4171      ADD16 RP0,RP1
.org 0x664B
    PUSH16 RP0 ; ahn8_fs_write.c:4172      PUSH16 RP0
.org 0x664D
    LDI16 RP0,0x0010 ; ahn8_fs_write.c:4173      LDI16 RP0,0x0010
.org 0x6651
    LDI R1,0x00 ; ahn8_fs_write.c:4174      LDI R1,0
.org 0x6654
    POP16 RP1 ; ahn8_fs_write.c:4175      POP16 RP1
.org 0x6656
    STX [RP1],R0 ; ahn8_fs_write.c:4176      STX [RP1],R0
.org 0x6658
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4178      LDI16 RP0,g_blockbuf_0
.org 0x665C
    PUSH16 RP0 ; ahn8_fs_write.c:4179      PUSH16 RP0
.org 0x665E
    LDI16 RP0,0x001A ; ahn8_fs_write.c:4180      LDI16 RP0,0x001A
.org 0x6662
    PUSH16 RP0 ; ahn8_fs_write.c:4181      PUSH16 RP0
.org 0x6664
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4182      LDI16 RP0,g_newchain_1062
.org 0x6668
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4183      LDX16 RP0,[RP0]
.org 0x666A
    PUSH16 RP0 ; ahn8_fs_write.c:4184      PUSH16 RP0
.org 0x666C
    CALL 0x4CE5 ; ahn8_fs_write.c:4185      CALL fn_sw_59
.org 0x666F
    ADJSP +6 ; ahn8_fs_write.c:4186      ADJSP +6
.org 0x6671
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4187      LDI16 RP0,g_blockbuf_0
.org 0x6675
    PUSH16 RP0 ; ahn8_fs_write.c:4188      PUSH16 RP0
.org 0x6677
    LDI16 RP0,0x003A ; ahn8_fs_write.c:4189      LDI16 RP0,0x003A
.org 0x667B
    PUSH16 RP0 ; ahn8_fs_write.c:4190      PUSH16 RP0
.org 0x667D
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:4191      LD16 RP0,[g_parent_1046]
.org 0x6681
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:4192      LDI16 RP1,0x0002
.org 0x6685
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4193      CMP16 RP0,RP1
.org 0x6687
    BNE +6 ; ahn8_fs_write.c:4194      BNE L_591
.org 0x6689
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4196      LDI16 RP0,0x0000
.org 0x668D
    JR +4 ; ahn8_fs_write.c:4197      JR L_592
.org 0x668F
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:4199      LD16 RP0,[g_parent_1046]
.org 0x6693
    PUSH16 RP0 ; ahn8_fs_write.c:4201      PUSH16 RP0
.org 0x6695
    CALL 0x4CE5 ; ahn8_fs_write.c:4202      CALL fn_sw_59
.org 0x6698
    ADJSP +6 ; ahn8_fs_write.c:4203      ADJSP +6
.org 0x669A
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4207      LDI16 RP0,0x0460
.org 0x669E
    PUSH16 RP0 ; ahn8_fs_write.c:4208      PUSH16 RP0
.org 0x66A0
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4209      LDI16 RP0,g_newchain_1062
.org 0x66A4
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4210      LDXI16 RP1,[RP3+12]
.org 0x66A7
    ADD16 RP1,RP1 ; ahn8_fs_write.c:4211      ADD16 RP1,RP1
.org 0x66A9
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4212      ADD16 RP0,RP1
.org 0x66AB
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4213      LDX16 RP0,[RP0]
.org 0x66AD
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4214      MOV16 RP1,RP0
.org 0x66AF
    POP16 RP0 ; ahn8_fs_write.c:4215      POP16 RP0
.org 0x66B1
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4216      ADD16 RP0,RP1
.org 0x66B3
    PUSH16 RP0 ; ahn8_fs_write.c:4217      PUSH16 RP0
.org 0x66B5
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4218      LDI16 RP0,g_blockbuf_0
.org 0x66B9
    PUSH16 RP0 ; ahn8_fs_write.c:4219      PUSH16 RP0
.org 0x66BB
    CALL 0x4C4B ; ahn8_fs_write.c:4220      CALL fn_wr_57
.org 0x66BE
    ADJSP +4 ; ahn8_fs_write.c:4221      ADJSP +4
.org 0x66C0
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4222      STXI16 [RP3+8],RP0
.org 0x66C3
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4223      LDXI16 RP0,[RP3+8]
.org 0x66C6
    OR R0,R1 ; ahn8_fs_write.c:4224      OR R0,R1
.org 0x66C8
    BEQ +6 ; ahn8_fs_write.c:4225      BEQ L_593
.org 0x66CA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4227      LDXI16 RP0,[RP3+8]
.org 0x66CD
    JMP 0x69F6 ; ahn8_fs_write.c:4228      JMP L_510
.org 0x66D0
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4233      LDXI16 RP0,[RP3+12]
.org 0x66D3
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4234      MOV16 RP2,RP0
.org 0x66D5
    INC16 RP0 ; ahn8_fs_write.c:4235      INC16 RP0
.org 0x66D7
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4236      STXI16 [RP3+12],RP0
.org 0x66DA
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4237      MOV16 RP0,RP2
.org 0x66DC
    JMP 0x64EA ; ahn8_fs_write.c:4238      JMP L_569
.org 0x66DF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4242      LDI16 RP0,0x0000
.org 0x66E3
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4243      STXI16 [RP3+12],RP0
.org 0x66E6
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4245      LDXI16 RP0,[RP3+12]
.org 0x66E9
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:4246      LDXI16 RP1,[RP3+16]
.org 0x66EC
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4247      CMP16 RP0,RP1
.org 0x66EE
    BHS +97 ; ahn8_fs_write.c:4248      BHS L_598
.org 0x66F0
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4251      LDXI16 RP0,[RP3+12]
.org 0x66F3
    INC16 RP0 ; ahn8_fs_write.c:4252      INC16 RP0
.org 0x66F5
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:4253      LDXI16 RP1,[RP3+16]
.org 0x66F8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4254      CMP16 RP0,RP1
.org 0x66FA
    BNE +6 ; ahn8_fs_write.c:4255      BNE L_600
.org 0x66FC
    LDI16 RP0,0xFFFF ; ahn8_fs_write.c:4257      LDI16 RP0,0xFFFF
.org 0x6700
    JR +21 ; ahn8_fs_write.c:4258      JR L_601
.org 0x6702
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4260      LDI16 RP0,g_newchain_1062
.org 0x6706
    PUSH16 RP0 ; ahn8_fs_write.c:4261      PUSH16 RP0
.org 0x6708
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4262      LDXI16 RP0,[RP3+12]
.org 0x670B
    INC16 RP0 ; ahn8_fs_write.c:4263      INC16 RP0
.org 0x670D
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4264      MOV16 RP1,RP0
.org 0x670F
    POP16 RP0 ; ahn8_fs_write.c:4265      POP16 RP0
.org 0x6711
    ADD16 RP1,RP1 ; ahn8_fs_write.c:4266      ADD16 RP1,RP1
.org 0x6713
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4267      ADD16 RP0,RP1
.org 0x6715
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4268      LDX16 RP0,[RP0]
.org 0x6717
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4270      STXI16 [RP3+14],RP0
.org 0x671A
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4271      LDI16 RP0,g_newchain_1062
.org 0x671E
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4272      LDXI16 RP1,[RP3+12]
.org 0x6721
    ADD16 RP1,RP1 ; ahn8_fs_write.c:4273      ADD16 RP1,RP1
.org 0x6723
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4274      ADD16 RP0,RP1
.org 0x6725
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4275      LDX16 RP0,[RP0]
.org 0x6727
    PUSH16 RP0 ; ahn8_fs_write.c:4276      PUSH16 RP0
.org 0x6729
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4277      LDXI16 RP0,[RP3+14]
.org 0x672C
    PUSH16 RP0 ; ahn8_fs_write.c:4278      PUSH16 RP0
.org 0x672E
    CALL 0x4FD1 ; ahn8_fs_write.c:4279      CALL fn_fat_set_63
.org 0x6731
    ADJSP +4 ; ahn8_fs_write.c:4280      ADJSP +4
.org 0x6733
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4281      STXI16 [RP3+8],RP0
.org 0x6736
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4282      LDXI16 RP0,[RP3+8]
.org 0x6739
    OR R0,R1 ; ahn8_fs_write.c:4283      OR R0,R1
.org 0x673B
    BEQ +6 ; ahn8_fs_write.c:4284      BEQ L_602
.org 0x673D
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4286      LDXI16 RP0,[RP3+8]
.org 0x6740
    JMP 0x69F6 ; ahn8_fs_write.c:4287      JMP L_510
.org 0x6743
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4292      LDXI16 RP0,[RP3+12]
.org 0x6746
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4293      MOV16 RP2,RP0
.org 0x6748
    INC16 RP0 ; ahn8_fs_write.c:4294      INC16 RP0
.org 0x674A
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4295      STXI16 [RP3+12],RP0
.org 0x674D
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4296      MOV16 RP0,RP2
.org 0x674F
    JR -107 ; ahn8_fs_write.c:4297      JR L_596
.org 0x6751
    LDXI16 RP0,[RP3+16] ; ahn8_fs_write.c:4301      LDXI16 RP0,[RP3+16]
.org 0x6754
    OR R0,R1 ; ahn8_fs_write.c:4302      OR R0,R1
.org 0x6756
    BEQ +9 ; ahn8_fs_write.c:4303      BEQ L_604
.org 0x6758
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4305      LDI16 RP0,g_newchain_1062
.org 0x675C
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4306      LDX16 RP0,[RP0]
.org 0x675E
    STXI16 [RP3+18],RP0 ; ahn8_fs_write.c:4307      STXI16 [RP3+18],RP0
.org 0x6761
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:4310      LDXI16 RP0,[RP3+24]
.org 0x6764
    OR R0,R1 ; ahn8_fs_write.c:4311      OR R0,R1
.org 0x6766
    BNE +3 ; ahn8_fs_write.c:4312      BNE +3
.org 0x6768
    JMP 0x6809 ; ahn8_fs_write.c:4313      JMP L_606
.org 0x676B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4315      LDI16 RP0,0x0000
.org 0x676F
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4316      STXI16 [RP3+12],RP0
.org 0x6772
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4318      LDXI16 RP0,[RP3+12]
.org 0x6775
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:4319      LDI16 RP1,0x0200
.org 0x6779
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4320      CMP16 RP0,RP1
.org 0x677B
    BHS +36 ; ahn8_fs_write.c:4321      BHS L_612
.org 0x677D
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4323      LDI16 RP0,g_directory_512
.org 0x6781
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4324      LDXI16 RP1,[RP3+12]
.org 0x6784
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4325      ADD16 RP0,RP1
.org 0x6786
    PUSH16 RP0 ; ahn8_fs_write.c:4326      PUSH16 RP0
.org 0x6788
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4327      LDI16 RP0,0x0000
.org 0x678C
    LDI R1,0x00 ; ahn8_fs_write.c:4328      LDI R1,0
.org 0x678F
    POP16 RP1 ; ahn8_fs_write.c:4329      POP16 RP1
.org 0x6791
    STX [RP1],R0 ; ahn8_fs_write.c:4330      STX [RP1],R0
.org 0x6793
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4332      LDXI16 RP0,[RP3+12]
.org 0x6796
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4333      MOV16 RP2,RP0
.org 0x6798
    INC16 RP0 ; ahn8_fs_write.c:4334      INC16 RP0
.org 0x679A
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4335      STXI16 [RP3+12],RP0
.org 0x679D
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4336      MOV16 RP0,RP2
.org 0x679F
    JR -47 ; ahn8_fs_write.c:4337      JR L_610
.org 0x67A1
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4341      LDI16 RP0,0x0460
.org 0x67A5
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write.c:4342      LDXI16 RP1,[RP3+24]
.org 0x67A8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4343      ADD16 RP0,RP1
.org 0x67AA
    PUSH16 RP0 ; ahn8_fs_write.c:4344      PUSH16 RP0
.org 0x67AC
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4345      LDI16 RP0,g_directory_512
.org 0x67B0
    PUSH16 RP0 ; ahn8_fs_write.c:4346      PUSH16 RP0
.org 0x67B2
    CALL 0x4C4B ; ahn8_fs_write.c:4347      CALL fn_wr_57
.org 0x67B5
    ADJSP +4 ; ahn8_fs_write.c:4348      ADJSP +4
.org 0x67B7
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4349      STXI16 [RP3+8],RP0
.org 0x67BA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4350      LDXI16 RP0,[RP3+8]
.org 0x67BD
    OR R0,R1 ; ahn8_fs_write.c:4351      OR R0,R1
.org 0x67BF
    BEQ +6 ; ahn8_fs_write.c:4352      BEQ L_613
.org 0x67C1
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4354      LDXI16 RP0,[RP3+8]
.org 0x67C4
    JMP 0x69F6 ; ahn8_fs_write.c:4355      JMP L_510
.org 0x67C7
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:4358      LDXI16 RP0,[RP3+24]
.org 0x67CA
    PUSH16 RP0 ; ahn8_fs_write.c:4359      PUSH16 RP0
.org 0x67CC
    LDI16 RP0,0xFFFF ; ahn8_fs_write.c:4360      LDI16 RP0,0xFFFF
.org 0x67D0
    PUSH16 RP0 ; ahn8_fs_write.c:4361      PUSH16 RP0
.org 0x67D2
    CALL 0x4FD1 ; ahn8_fs_write.c:4362      CALL fn_fat_set_63
.org 0x67D5
    ADJSP +4 ; ahn8_fs_write.c:4363      ADJSP +4
.org 0x67D7
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4364      STXI16 [RP3+8],RP0
.org 0x67DA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4365      LDXI16 RP0,[RP3+8]
.org 0x67DD
    OR R0,R1 ; ahn8_fs_write.c:4366      OR R0,R1
.org 0x67DF
    BEQ +6 ; ahn8_fs_write.c:4367      BEQ L_615
.org 0x67E1
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4369      LDXI16 RP0,[RP3+8]
.org 0x67E4
    JMP 0x69F6 ; ahn8_fs_write.c:4370      JMP L_510
.org 0x67E7
    LD16 RP0,[0x901F] ; ahn8_fs_write.c:4373      LD16 RP0,[g_tail_1058]
.org 0x67EB
    PUSH16 RP0 ; ahn8_fs_write.c:4374      PUSH16 RP0
.org 0x67ED
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:4375      LDXI16 RP0,[RP3+24]
.org 0x67F0
    PUSH16 RP0 ; ahn8_fs_write.c:4376      PUSH16 RP0
.org 0x67F2
    CALL 0x4FD1 ; ahn8_fs_write.c:4377      CALL fn_fat_set_63
.org 0x67F5
    ADJSP +4 ; ahn8_fs_write.c:4378      ADJSP +4
.org 0x67F7
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4379      STXI16 [RP3+8],RP0
.org 0x67FA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4380      LDXI16 RP0,[RP3+8]
.org 0x67FD
    OR R0,R1 ; ahn8_fs_write.c:4381      OR R0,R1
.org 0x67FF
    BEQ +6 ; ahn8_fs_write.c:4382      BEQ L_617
.org 0x6801
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4384      LDXI16 RP0,[RP3+8]
.org 0x6804
    JMP 0x69F6 ; ahn8_fs_write.c:4385      JMP L_510
.org 0x6807
    JR +38 ; ahn8_fs_write.c:4388      JR L_607
.org 0x6809
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4391      LDI16 RP0,0x0460
.org 0x680D
    LDXI16 RP1,[RP3+26] ; ahn8_fs_write.c:4392      LDXI16 RP1,[RP3+26]
.org 0x6810
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4393      ADD16 RP0,RP1
.org 0x6812
    PUSH16 RP0 ; ahn8_fs_write.c:4394      PUSH16 RP0
.org 0x6814
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4395      LDI16 RP0,g_directory_512
.org 0x6818
    PUSH16 RP0 ; ahn8_fs_write.c:4396      PUSH16 RP0
.org 0x681A
    CALL 0x4C0C ; ahn8_fs_write.c:4397      CALL fn_rd_56
.org 0x681D
    ADJSP +4 ; ahn8_fs_write.c:4398      ADJSP +4
.org 0x681F
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4399      STXI16 [RP3+8],RP0
.org 0x6822
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4400      LDXI16 RP0,[RP3+8]
.org 0x6825
    OR R0,R1 ; ahn8_fs_write.c:4401      OR R0,R1
.org 0x6827
    BEQ +6 ; ahn8_fs_write.c:4402      BEQ L_620
.org 0x6829
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4404      LDXI16 RP0,[RP3+8]
.org 0x682C
    JMP 0x69F6 ; ahn8_fs_write.c:4405      JMP L_510
.org 0x682F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4410      LDI16 RP0,0x0000
.org 0x6833
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4411      STXI16 [RP3+12],RP0
.org 0x6836
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4413      LDXI16 RP0,[RP3+12]
.org 0x6839
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4414      LDI16 RP1,0x0020
.org 0x683D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4415      CMP16 RP0,RP1
.org 0x683F
    BHS +47 ; ahn8_fs_write.c:4416      BHS L_625
.org 0x6841
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4418      LDI16 RP0,g_directory_512
.org 0x6845
    PUSH16 RP0 ; ahn8_fs_write.c:4419      PUSH16 RP0
.org 0x6847
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4420      LDXI16 RP0,[RP3+10]
.org 0x684A
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4421      LDXI16 RP1,[RP3+12]
.org 0x684D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4422      ADD16 RP0,RP1
.org 0x684F
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4423      MOV16 RP1,RP0
.org 0x6851
    POP16 RP0 ; ahn8_fs_write.c:4424      POP16 RP0
.org 0x6853
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4425      ADD16 RP0,RP1
.org 0x6855
    PUSH16 RP0 ; ahn8_fs_write.c:4426      PUSH16 RP0
.org 0x6857
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4427      LDI16 RP0,0x0000
.org 0x685B
    LDI R1,0x00 ; ahn8_fs_write.c:4428      LDI R1,0
.org 0x685E
    POP16 RP1 ; ahn8_fs_write.c:4429      POP16 RP1
.org 0x6860
    STX [RP1],R0 ; ahn8_fs_write.c:4430      STX [RP1],R0
.org 0x6862
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4432      LDXI16 RP0,[RP3+12]
.org 0x6865
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4433      MOV16 RP2,RP0
.org 0x6867
    INC16 RP0 ; ahn8_fs_write.c:4434      INC16 RP0
.org 0x6869
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4435      STXI16 [RP3+12],RP0
.org 0x686C
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4436      MOV16 RP0,RP2
.org 0x686E
    JR -58 ; ahn8_fs_write.c:4437      JR L_623
.org 0x6870
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4441      LDI16 RP0,0x0000
.org 0x6874
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4442      STXI16 [RP3+12],RP0
.org 0x6877
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4444      LDXI16 RP0,[RP3+12]
.org 0x687A
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4445      LDI16 RP1,0x000B
.org 0x687E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4446      CMP16 RP0,RP1
.org 0x6880
    BHS +57 ; ahn8_fs_write.c:4447      BHS L_629
.org 0x6882
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4449      LDI16 RP0,g_directory_512
.org 0x6886
    PUSH16 RP0 ; ahn8_fs_write.c:4450      PUSH16 RP0
.org 0x6888
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4451      LDXI16 RP0,[RP3+10]
.org 0x688B
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4452      LDXI16 RP1,[RP3+12]
.org 0x688E
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4453      ADD16 RP0,RP1
.org 0x6890
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4454      MOV16 RP1,RP0
.org 0x6892
    POP16 RP0 ; ahn8_fs_write.c:4455      POP16 RP0
.org 0x6894
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4456      ADD16 RP0,RP1
.org 0x6896
    PUSH16 RP0 ; ahn8_fs_write.c:4457      PUSH16 RP0
.org 0x6898
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:4458      LDI16 RP0,g_newname_1035
.org 0x689C
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4459      LDXI16 RP1,[RP3+12]
.org 0x689F
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4460      ADD16 RP0,RP1
.org 0x68A1
    LDX R0,[RP0] ; ahn8_fs_write.c:4461      LDX R0,[RP0]
.org 0x68A3
    LDI R1,0x00 ; ahn8_fs_write.c:4462      LDI R1,0
.org 0x68A6
    LDI R1,0x00 ; ahn8_fs_write.c:4463      LDI R1,0
.org 0x68A9
    POP16 RP1 ; ahn8_fs_write.c:4464      POP16 RP1
.org 0x68AB
    STX [RP1],R0 ; ahn8_fs_write.c:4465      STX [RP1],R0
.org 0x68AD
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4467      LDXI16 RP0,[RP3+12]
.org 0x68B0
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4468      MOV16 RP2,RP0
.org 0x68B2
    INC16 RP0 ; ahn8_fs_write.c:4469      INC16 RP0
.org 0x68B4
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4470      STXI16 [RP3+12],RP0
.org 0x68B7
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4471      MOV16 RP0,RP2
.org 0x68B9
    JR -68 ; ahn8_fs_write.c:4472      JR L_627
.org 0x68BB
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4476      LDI16 RP0,g_directory_512
.org 0x68BF
    PUSH16 RP0 ; ahn8_fs_write.c:4477      PUSH16 RP0
.org 0x68C1
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4478      LDXI16 RP0,[RP3+10]
.org 0x68C4
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4479      LDI16 RP1,0x000B
.org 0x68C8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4480      ADD16 RP0,RP1
.org 0x68CA
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4481      MOV16 RP1,RP0
.org 0x68CC
    POP16 RP0 ; ahn8_fs_write.c:4482      POP16 RP0
.org 0x68CE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4483      ADD16 RP0,RP1
.org 0x68D0
    PUSH16 RP0 ; ahn8_fs_write.c:4484      PUSH16 RP0
.org 0x68D2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4485      LDXI16 RP0,[RP3+6]
.org 0x68D5
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:4486      LDI16 RP1,0x0002
.org 0x68D9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4487      CMP16 RP0,RP1
.org 0x68DB
    BNE +6 ; ahn8_fs_write.c:4488      BNE L_630
.org 0x68DD
    LDI16 RP0,0x0010 ; ahn8_fs_write.c:4490      LDI16 RP0,0x0010
.org 0x68E1
    JR +4 ; ahn8_fs_write.c:4491      JR L_631
.org 0x68E3
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4493      LDI16 RP0,0x0020
.org 0x68E7
    LDI R1,0x00 ; ahn8_fs_write.c:4495      LDI R1,0
.org 0x68EA
    POP16 RP1 ; ahn8_fs_write.c:4496      POP16 RP1
.org 0x68EC
    STX [RP1],R0 ; ahn8_fs_write.c:4497      STX [RP1],R0
.org 0x68EE
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4499      LDI16 RP0,g_directory_512
.org 0x68F2
    PUSH16 RP0 ; ahn8_fs_write.c:4500      PUSH16 RP0
.org 0x68F4
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4501      LDXI16 RP0,[RP3+10]
.org 0x68F7
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:4502      LDI16 RP1,0x0010
.org 0x68FB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4503      ADD16 RP0,RP1
.org 0x68FD
    PUSH16 RP0 ; ahn8_fs_write.c:4504      PUSH16 RP0
.org 0x68FF
    LDI16 RP0,0x5D91 ; ahn8_fs_write.c:4505      LDI16 RP0,0x5D91
.org 0x6903
    PUSH16 RP0 ; ahn8_fs_write.c:4506      PUSH16 RP0
.org 0x6905
    CALL 0x4CE5 ; ahn8_fs_write.c:4507      CALL fn_sw_59
.org 0x6908
    ADJSP +6 ; ahn8_fs_write.c:4508      ADJSP +6
.org 0x690A
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4509      LDI16 RP0,g_directory_512
.org 0x690E
    PUSH16 RP0 ; ahn8_fs_write.c:4510      PUSH16 RP0
.org 0x6910
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4511      LDXI16 RP0,[RP3+10]
.org 0x6913
    LDI16 RP1,0x0012 ; ahn8_fs_write.c:4512      LDI16 RP1,0x0012
.org 0x6917
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4513      ADD16 RP0,RP1
.org 0x6919
    PUSH16 RP0 ; ahn8_fs_write.c:4514      PUSH16 RP0
.org 0x691B
    LDI16 RP0,0x5D91 ; ahn8_fs_write.c:4515      LDI16 RP0,0x5D91
.org 0x691F
    PUSH16 RP0 ; ahn8_fs_write.c:4516      PUSH16 RP0
.org 0x6921
    CALL 0x4CE5 ; ahn8_fs_write.c:4517      CALL fn_sw_59
.org 0x6924
    ADJSP +6 ; ahn8_fs_write.c:4518      ADJSP +6
.org 0x6926
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4519      LDI16 RP0,g_directory_512
.org 0x692A
    PUSH16 RP0 ; ahn8_fs_write.c:4520      PUSH16 RP0
.org 0x692C
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4521      LDXI16 RP0,[RP3+10]
.org 0x692F
    LDI16 RP1,0x0018 ; ahn8_fs_write.c:4522      LDI16 RP1,0x0018
.org 0x6933
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4523      ADD16 RP0,RP1
.org 0x6935
    PUSH16 RP0 ; ahn8_fs_write.c:4524      PUSH16 RP0
.org 0x6937
    LDI16 RP0,0x5D91 ; ahn8_fs_write.c:4525      LDI16 RP0,0x5D91
.org 0x693B
    PUSH16 RP0 ; ahn8_fs_write.c:4526      PUSH16 RP0
.org 0x693D
    CALL 0x4CE5 ; ahn8_fs_write.c:4527      CALL fn_sw_59
.org 0x6940
    ADJSP +6 ; ahn8_fs_write.c:4528      ADJSP +6
.org 0x6942
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4530      LDI16 RP0,g_directory_512
.org 0x6946
    PUSH16 RP0 ; ahn8_fs_write.c:4531      PUSH16 RP0
.org 0x6948
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4532      LDXI16 RP0,[RP3+10]
.org 0x694B
    LDI16 RP1,0x001A ; ahn8_fs_write.c:4533      LDI16 RP1,0x001A
.org 0x694F
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4534      ADD16 RP0,RP1
.org 0x6951
    PUSH16 RP0 ; ahn8_fs_write.c:4535      PUSH16 RP0
.org 0x6953
    LDXI16 RP0,[RP3+18] ; ahn8_fs_write.c:4536      LDXI16 RP0,[RP3+18]
.org 0x6956
    PUSH16 RP0 ; ahn8_fs_write.c:4537      PUSH16 RP0
.org 0x6958
    CALL 0x4CE5 ; ahn8_fs_write.c:4538      CALL fn_sw_59
.org 0x695B
    ADJSP +6 ; ahn8_fs_write.c:4539      ADJSP +6
.org 0x695D
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4540      LDI16 RP0,g_directory_512
.org 0x6961
    PUSH16 RP0 ; ahn8_fs_write.c:4541      PUSH16 RP0
.org 0x6963
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4542      LDXI16 RP0,[RP3+10]
.org 0x6966
    LDI16 RP1,0x001C ; ahn8_fs_write.c:4543      LDI16 RP1,0x001C
.org 0x696A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4544      ADD16 RP0,RP1
.org 0x696C
    PUSH16 RP0 ; ahn8_fs_write.c:4545      PUSH16 RP0
.org 0x696E
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:4546      LDXI16 RP0,[RP3+4]
.org 0x6971
    PUSH16 RP0 ; ahn8_fs_write.c:4547      PUSH16 RP0
.org 0x6973
    CALL 0x4CE5 ; ahn8_fs_write.c:4548      CALL fn_sw_59
.org 0x6976
    ADJSP +6 ; ahn8_fs_write.c:4549      ADJSP +6
.org 0x6978
    LDXI16 RP0,[RP3+20] ; ahn8_fs_write.c:4551      LDXI16 RP0,[RP3+20]
.org 0x697B
    OR R0,R1 ; ahn8_fs_write.c:4552      OR R0,R1
.org 0x697D
    BEQ +31 ; ahn8_fs_write.c:4553      BEQ L_634
.org 0x697F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4555      LDXI16 RP0,[RP3+10]
.org 0x6982
    LDI16 RP1,0x01E0 ; ahn8_fs_write.c:4556      LDI16 RP1,0x01E0
.org 0x6986
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4557      CMP16 RP0,RP1
.org 0x6988
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:4558      LDI16 RP0,1
.org 0x698C
    BLO +4 ; ahn8_fs_write.c:4559      BLO +4
.org 0x698E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4560      LDI16 RP0,0
.org 0x6992
    OR R0,R1 ; ahn8_fs_write.c:4561      OR R0,R1
.org 0x6994
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4562      LDI16 RP0,0
.org 0x6998
    BEQ +2 ; ahn8_fs_write.c:4563      BEQ +2
.org 0x699A
    INC16 RP0 ; ahn8_fs_write.c:4564      INC16 RP0
.org 0x699C
    JR +4 ; ahn8_fs_write.c:4565      JR L_635
.org 0x699E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4567      LDI16 RP0,0
.org 0x69A2
    OR R0,R1 ; ahn8_fs_write.c:4569      OR R0,R1
.org 0x69A4
    BEQ +34 ; ahn8_fs_write.c:4570      BEQ L_632
.org 0x69A6
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4572      LDI16 RP0,g_directory_512
.org 0x69AA
    PUSH16 RP0 ; ahn8_fs_write.c:4573      PUSH16 RP0
.org 0x69AC
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4574      LDXI16 RP0,[RP3+10]
.org 0x69AF
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4575      LDI16 RP1,0x0020
.org 0x69B3
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4576      ADD16 RP0,RP1
.org 0x69B5
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4577      MOV16 RP1,RP0
.org 0x69B7
    POP16 RP0 ; ahn8_fs_write.c:4578      POP16 RP0
.org 0x69B9
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4579      ADD16 RP0,RP1
.org 0x69BB
    PUSH16 RP0 ; ahn8_fs_write.c:4580      PUSH16 RP0
.org 0x69BD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4581      LDI16 RP0,0x0000
.org 0x69C1
    LDI R1,0x00 ; ahn8_fs_write.c:4582      LDI R1,0
.org 0x69C4
    POP16 RP1 ; ahn8_fs_write.c:4583      POP16 RP1
.org 0x69C6
    STX [RP1],R0 ; ahn8_fs_write.c:4584      STX [RP1],R0
.org 0x69C8
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4587      LDI16 RP0,0x0460
.org 0x69CC
    LDXI16 RP1,[RP3+26] ; ahn8_fs_write.c:4588      LDXI16 RP1,[RP3+26]
.org 0x69CF
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4589      ADD16 RP0,RP1
.org 0x69D1
    PUSH16 RP0 ; ahn8_fs_write.c:4590      PUSH16 RP0
.org 0x69D3
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4591      LDI16 RP0,g_directory_512
.org 0x69D7
    PUSH16 RP0 ; ahn8_fs_write.c:4592      PUSH16 RP0
.org 0x69D9
    CALL 0x4C4B ; ahn8_fs_write.c:4593      CALL fn_wr_57
.org 0x69DC
    ADJSP +4 ; ahn8_fs_write.c:4594      ADJSP +4
.org 0x69DE
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4595      STXI16 [RP3+8],RP0
.org 0x69E1
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4596      LDXI16 RP0,[RP3+8]
.org 0x69E4
    OR R0,R1 ; ahn8_fs_write.c:4597      OR R0,R1
.org 0x69E6
    BEQ +5 ; ahn8_fs_write.c:4598      BEQ L_636
.org 0x69E8
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4600      LDXI16 RP0,[RP3+8]
.org 0x69EB
    JR +9 ; ahn8_fs_write.c:4601      JR L_510
.org 0x69ED
    CALL 0x61DF ; ahn8_fs_write.c:4604      CALL fn_release_old_71
.org 0x69F0
    JR +4 ; ahn8_fs_write.c:4605      JR L_510
.org 0x69F2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4607      LDI16 RP0,0
.org 0x69F6
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4609      LDI16 RP1,32
.org 0x69FA
    ADD16 RP3,RP1 ; ahn8_fs_write.c:4610      ADD16 RP3,RP1
.org 0x69FC
    RET ; ahn8_fs_write.c:4611      RET
.org 0x69FD
    LDI16 RP1,0x000C ; ahn8_fs_write.c:4615      LDI16 RP1,12
.org 0x6A01
    SUB16 RP3,RP1 ; ahn8_fs_write.c:4616      SUB16 RP3,RP1
.org 0x6A03
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:4617      LDI16 RP1,0xA000
.org 0x6A07
    CMP16 RP3,RP1 ; ahn8_fs_write.c:4618      CMP16 RP3,RP1
.org 0x6A09
    BHS +3 ; ahn8_fs_write.c:4619      BHS +3
.org 0x6A0B
    JMP 0x6B0C ; ahn8_fs_write.c:4620      JMP __frame_fault
.org 0x6A0E
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:4621      LDS16 RP0,[SP+6]
.org 0x6A11
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:4622      STXI16 [RP3+0],RP0
.org 0x6A14
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:4623      LDS16 RP0,[SP+4]
.org 0x6A17
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:4624      STXI16 [RP3+2],RP0
.org 0x6A1A
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:4625      LDS16 RP0,[SP+2]
.org 0x6A1D
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:4626      STXI16 [RP3+4],RP0
.org 0x6A20
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:4632      LDXI16 RP0,[RP3+0]
.org 0x6A23
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:4633      ST16 [g_parent_1046+0],RP0
.org 0x6A27
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:4634      LDXI16 RP0,[RP3+2]
.org 0x6A2A
    PUSH16 RP0 ; ahn8_fs_write.c:4635      PUSH16 RP0
.org 0x6A2C
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:4636      LDI16 RP0,g_oldname_1024
.org 0x6A30
    PUSH16 RP0 ; ahn8_fs_write.c:4637      PUSH16 RP0
.org 0x6A32
    CALL 0x5792 ; ahn8_fs_write.c:4638      CALL fn_name83_66
.org 0x6A35
    ADJSP +4 ; ahn8_fs_write.c:4639      ADJSP +4
.org 0x6A37
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4640      STXI16 [RP3+6],RP0
.org 0x6A3A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4641      LDXI16 RP0,[RP3+6]
.org 0x6A3D
    OR R0,R1 ; ahn8_fs_write.c:4642      OR R0,R1
.org 0x6A3F
    BEQ +6 ; ahn8_fs_write.c:4643      BEQ L_644
.org 0x6A41
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4645      LDXI16 RP0,[RP3+6]
.org 0x6A44
    JMP 0x6B05 ; ahn8_fs_write.c:4646      JMP L_638
.org 0x6A47
    CALL 0x52E7 ; ahn8_fs_write.c:4649      CALL fn_profile_65
.org 0x6A4A
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4650      STXI16 [RP3+6],RP0
.org 0x6A4D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4651      LDXI16 RP0,[RP3+6]
.org 0x6A50
    OR R0,R1 ; ahn8_fs_write.c:4652      OR R0,R1
.org 0x6A52
    BEQ +6 ; ahn8_fs_write.c:4653      BEQ L_646
.org 0x6A54
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4655      LDXI16 RP0,[RP3+6]
.org 0x6A57
    JMP 0x6B05 ; ahn8_fs_write.c:4656      JMP L_638
.org 0x6A5A
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:4658      LDI16 RP0,g_oldname_1024
.org 0x6A5E
    PUSH16 RP0 ; ahn8_fs_write.c:4659      PUSH16 RP0
.org 0x6A60
    CALL 0x5A7D ; ahn8_fs_write.c:4660      CALL fn_find_67
.org 0x6A63
    ADJSP +2 ; ahn8_fs_write.c:4661      ADJSP +2
.org 0x6A65
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4662      STXI16 [RP3+6],RP0
.org 0x6A68
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4663      LDXI16 RP0,[RP3+6]
.org 0x6A6B
    OR R0,R1 ; ahn8_fs_write.c:4664      OR R0,R1
.org 0x6A6D
    BEQ +6 ; ahn8_fs_write.c:4665      BEQ L_648
.org 0x6A6F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4667      LDXI16 RP0,[RP3+6]
.org 0x6A72
    JMP 0x6B05 ; ahn8_fs_write.c:4668      JMP L_638
.org 0x6A75
    CALL 0x5D79 ; ahn8_fs_write.c:4671      CALL fn_writable_entry_68
.org 0x6A78
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4672      STXI16 [RP3+6],RP0
.org 0x6A7B
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4673      LDXI16 RP0,[RP3+6]
.org 0x6A7E
    OR R0,R1 ; ahn8_fs_write.c:4674      OR R0,R1
.org 0x6A80
    BEQ +6 ; ahn8_fs_write.c:4675      BEQ L_650
.org 0x6A82
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4677      LDXI16 RP0,[RP3+6]
.org 0x6A85
    JMP 0x6B05 ; ahn8_fs_write.c:4678      JMP L_638
.org 0x6A88
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:4680      LD16 RP0,[g_slot_1048]
.org 0x6A8C
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4681      STXI16 [RP3+8],RP0
.org 0x6A8F
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:4682      LD16 RP0,[g_dir_cluster_1054]
.org 0x6A93
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:4683      STXI16 [RP3+10],RP0
.org 0x6A96
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:4685      LDXI16 RP0,[RP3+4]
.org 0x6A99
    PUSH16 RP0 ; ahn8_fs_write.c:4686      PUSH16 RP0
.org 0x6A9B
    CALL 0x5F74 ; ahn8_fs_write.c:4687      CALL fn_old_file_70
.org 0x6A9E
    ADJSP +2 ; ahn8_fs_write.c:4688      ADJSP +2
.org 0x6AA0
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4689      STXI16 [RP3+6],RP0
.org 0x6AA3
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4690      LDXI16 RP0,[RP3+6]
.org 0x6AA6
    OR R0,R1 ; ahn8_fs_write.c:4691      OR R0,R1
.org 0x6AA8
    BEQ +5 ; ahn8_fs_write.c:4692      BEQ L_652
.org 0x6AAA
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4694      LDXI16 RP0,[RP3+6]
.org 0x6AAD
    JR +86 ; ahn8_fs_write.c:4695      JR L_638
.org 0x6AAF
    CALL 0x5104 ; ahn8_fs_write.c:4698      CALL fn_unknown_counts_64
.org 0x6AB2
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4699      STXI16 [RP3+6],RP0
.org 0x6AB5
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4700      LDXI16 RP0,[RP3+6]
.org 0x6AB8
    OR R0,R1 ; ahn8_fs_write.c:4701      OR R0,R1
.org 0x6ABA
    BEQ +5 ; ahn8_fs_write.c:4702      BEQ L_654
.org 0x6ABC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4704      LDXI16 RP0,[RP3+6]
.org 0x6ABF
    JR +68 ; ahn8_fs_write.c:4705      JR L_638
.org 0x6AC1
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4708      LDI16 RP0,g_directory_512
.org 0x6AC5
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:4709      LDXI16 RP1,[RP3+8]
.org 0x6AC8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4710      ADD16 RP0,RP1
.org 0x6ACA
    PUSH16 RP0 ; ahn8_fs_write.c:4711      PUSH16 RP0
.org 0x6ACC
    LDI16 RP0,0x00E5 ; ahn8_fs_write.c:4712      LDI16 RP0,0x00E5
.org 0x6AD0
    LDI R1,0x00 ; ahn8_fs_write.c:4713      LDI R1,0
.org 0x6AD3
    POP16 RP1 ; ahn8_fs_write.c:4714      POP16 RP1
.org 0x6AD5
    STX [RP1],R0 ; ahn8_fs_write.c:4715      STX [RP1],R0
.org 0x6AD7
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4716      LDI16 RP0,0x0460
.org 0x6ADB
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:4717      LDXI16 RP1,[RP3+10]
.org 0x6ADE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4718      ADD16 RP0,RP1
.org 0x6AE0
    PUSH16 RP0 ; ahn8_fs_write.c:4719      PUSH16 RP0
.org 0x6AE2
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4720      LDI16 RP0,g_directory_512
.org 0x6AE6
    PUSH16 RP0 ; ahn8_fs_write.c:4721      PUSH16 RP0
.org 0x6AE8
    CALL 0x4C4B ; ahn8_fs_write.c:4722      CALL fn_wr_57
.org 0x6AEB
    ADJSP +4 ; ahn8_fs_write.c:4723      ADJSP +4
.org 0x6AED
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4724      STXI16 [RP3+6],RP0
.org 0x6AF0
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4725      LDXI16 RP0,[RP3+6]
.org 0x6AF3
    OR R0,R1 ; ahn8_fs_write.c:4726      OR R0,R1
.org 0x6AF5
    BEQ +5 ; ahn8_fs_write.c:4727      BEQ L_656
.org 0x6AF7
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4729      LDXI16 RP0,[RP3+6]
.org 0x6AFA
    JR +9 ; ahn8_fs_write.c:4730      JR L_638
.org 0x6AFC
    CALL 0x61DF ; ahn8_fs_write.c:4733      CALL fn_release_old_71
.org 0x6AFF
    JR +4 ; ahn8_fs_write.c:4734      JR L_638
.org 0x6B01
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4736      LDI16 RP0,0
.org 0x6B05
    LDI16 RP1,0x000C ; ahn8_fs_write.c:4738      LDI16 RP1,12
.org 0x6B09
    ADD16 RP3,RP1 ; ahn8_fs_write.c:4739      ADD16 RP3,RP1
.org 0x6B0B
    RET ; ahn8_fs_write.c:4740      RET
.org 0x6B0C
    HALT ; ahn8_fs_write.c:4742      HALT
.org 0x6B0D
    JR -3 ; ahn8_fs_write.c:4743      JR __frame_fault
.org 0x6B0F
    LDI16 RP2,0x0000 ; ahn8_fs_write.c:4746      LDI16 RP2,0
.org 0x6B13
    SHR R3 ; ahn8_fs_write.c:4748      SHR R3
.org 0x6B15
    RCR R2 ; ahn8_fs_write.c:4749      RCR R2
.org 0x6B17
    BCC +2 ; ahn8_fs_write.c:4750      BCC __mul_next
.org 0x6B19
    ADD16 RP2,RP0 ; ahn8_fs_write.c:4751      ADD16 RP2,RP0
.org 0x6B1B
    ADD16 RP0,RP0 ; ahn8_fs_write.c:4753      ADD16 RP0,RP0
.org 0x6B1D
    TEST R3,R3 ; ahn8_fs_write.c:4754      TEST R3,R3
.org 0x6B1F
    BNE -14 ; ahn8_fs_write.c:4755      BNE __mul_loop
.org 0x6B21
    TEST R2,R2 ; ahn8_fs_write.c:4756      TEST R2,R2
.org 0x6B23
    BNE -18 ; ahn8_fs_write.c:4757      BNE __mul_loop
.org 0x6B25
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4758      MOV16 RP0,RP2
.org 0x6B27
    RET ; ahn8_fs_write.c:4759      RET
.org 0x6B28
    LDI16 RP1,0x0006 ; ahn8_exec.c:17      LDI16 RP1,6
.org 0x6B2C
    SUB16 RP3,RP1 ; ahn8_exec.c:18      SUB16 RP3,RP1
.org 0x6B2E
    LDI16 RP1,0xA000 ; ahn8_exec.c:19      LDI16 RP1,0xA000
.org 0x6B32
    CMP16 RP3,RP1 ; ahn8_exec.c:20      CMP16 RP3,RP1
.org 0x6B34
    BHS +3 ; ahn8_exec.c:21      BHS +3
.org 0x6B36
    JMP 0x739B ; ahn8_exec.c:22      JMP __frame_fault
.org 0x6B39
    LDI16 RP1,0x0006 ; ahn8_exec.c:23      LDI16 RP1,6
.org 0x6B3D
    ADD16 RP3,RP1 ; ahn8_exec.c:24      ADD16 RP3,RP1
.org 0x6B3F
    RET ; ahn8_exec.c:25      RET
.org 0x6B40
    LDI16 RP1,0x000C ; ahn8_exec.c:29      LDI16 RP1,12
.org 0x6B44
    SUB16 RP3,RP1 ; ahn8_exec.c:30      SUB16 RP3,RP1
.org 0x6B46
    LDI16 RP1,0xA000 ; ahn8_exec.c:31      LDI16 RP1,0xA000
.org 0x6B4A
    CMP16 RP3,RP1 ; ahn8_exec.c:32      CMP16 RP3,RP1
.org 0x6B4C
    BHS +3 ; ahn8_exec.c:33      BHS +3
.org 0x6B4E
    JMP 0x739B ; ahn8_exec.c:34      JMP __frame_fault
.org 0x6B51
    LDS16 RP0,[SP+2] ; ahn8_exec.c:35      LDS16 RP0,[SP+2]
.org 0x6B54
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:36      STXI16 [RP3+0],RP0
.org 0x6B57
    CALL 0x0F88 ; ahn8_exec.c:43      CALL c_61686E385F62696F735F76657273696F6E
.org 0x6B5A
    LDI16 RP1,0x0101 ; ahn8_exec.c:44      LDI16 RP1,0x0101
.org 0x6B5E
    CMP16 RP0,RP1 ; ahn8_exec.c:45      CMP16 RP0,RP1
.org 0x6B60
    BHS +7 ; ahn8_exec.c:46      BHS L_8
.org 0x6B62
    LDI16 RP0,0x0105 ; ahn8_exec.c:48      LDI16 RP0,0x0105
.org 0x6B66
    JMP 0x6C44 ; ahn8_exec.c:49      JMP L_1
.org 0x6B69
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:52      LDXI16 RP0,[RP3+0]
.org 0x6B6C
    LDI16 RP1,0x0014 ; ahn8_exec.c:53      LDI16 RP1,20
.org 0x6B70
    ADD16 RP0,RP1 ; ahn8_exec.c:54      ADD16 RP0,RP1
.org 0x6B72
    LDX16 RP0,[RP0] ; ahn8_exec.c:55      LDX16 RP0,[RP0]
.org 0x6B74
    LDI16 RP1,0x0002 ; ahn8_exec.c:56      LDI16 RP1,0x0002
.org 0x6B78
    CMP16 RP0,RP1 ; ahn8_exec.c:57      CMP16 RP0,RP1
.org 0x6B7A
    BHI +80 ; ahn8_exec.c:58      BHI L_12
.org 0x6B7C
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:60      LDXI16 RP0,[RP3+0]
.org 0x6B7F
    LDI16 RP1,0x0014 ; ahn8_exec.c:61      LDI16 RP1,20
.org 0x6B83
    ADD16 RP0,RP1 ; ahn8_exec.c:62      ADD16 RP0,RP1
.org 0x6B85
    LDX16 RP0,[RP0] ; ahn8_exec.c:63      LDX16 RP0,[RP0]
.org 0x6B87
    OR R0,R1 ; ahn8_exec.c:64      OR R0,R1
.org 0x6B89
    LDI16 RP0,0x0000 ; ahn8_exec.c:65      LDI16 RP0,0
.org 0x6B8D
    BNE +2 ; ahn8_exec.c:66      BNE +2
.org 0x6B8F
    INC16 RP0 ; ahn8_exec.c:67      INC16 RP0
.org 0x6B91
    OR R0,R1 ; ahn8_exec.c:68      OR R0,R1
.org 0x6B93
    BEQ +39 ; ahn8_exec.c:69      BEQ L_14
.org 0x6B95
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:71      LDXI16 RP0,[RP3+0]
.org 0x6B98
    LDI16 RP1,0x0012 ; ahn8_exec.c:72      LDI16 RP1,18
.org 0x6B9C
    ADD16 RP0,RP1 ; ahn8_exec.c:73      ADD16 RP0,RP1
.org 0x6B9E
    LDX16 RP0,[RP0] ; ahn8_exec.c:74      LDX16 RP0,[RP0]
.org 0x6BA0
    LDI16 RP1,0x0011 ; ahn8_exec.c:75      LDI16 RP1,0x0011
.org 0x6BA4
    CMP16 RP0,RP1 ; ahn8_exec.c:76      CMP16 RP0,RP1
.org 0x6BA6
    LDI16 RP0,0x0001 ; ahn8_exec.c:77      LDI16 RP0,1
.org 0x6BAA
    BLO +4 ; ahn8_exec.c:78      BLO +4
.org 0x6BAC
    LDI16 RP0,0x0000 ; ahn8_exec.c:79      LDI16 RP0,0
.org 0x6BB0
    OR R0,R1 ; ahn8_exec.c:80      OR R0,R1
.org 0x6BB2
    LDI16 RP0,0x0000 ; ahn8_exec.c:81      LDI16 RP0,0
.org 0x6BB6
    BEQ +2 ; ahn8_exec.c:82      BEQ +2
.org 0x6BB8
    INC16 RP0 ; ahn8_exec.c:83      INC16 RP0
.org 0x6BBA
    JR +4 ; ahn8_exec.c:84      JR L_15
.org 0x6BBC
    LDI16 RP0,0x0000 ; ahn8_exec.c:86      LDI16 RP0,0
.org 0x6BC0
    OR R0,R1 ; ahn8_exec.c:88      OR R0,R1
.org 0x6BC2
    LDI16 RP0,0x0000 ; ahn8_exec.c:89      LDI16 RP0,0
.org 0x6BC6
    BEQ +2 ; ahn8_exec.c:90      BEQ +2
.org 0x6BC8
    INC16 RP0 ; ahn8_exec.c:91      INC16 RP0
.org 0x6BCA
    JR +4 ; ahn8_exec.c:92      JR L_13
.org 0x6BCC
    LDI16 RP0,0x0001 ; ahn8_exec.c:94      LDI16 RP0,1
.org 0x6BD0
    OR R0,R1 ; ahn8_exec.c:96      OR R0,R1
.org 0x6BD2
    BEQ +6 ; ahn8_exec.c:97      BEQ L_10
.org 0x6BD4
    LDI16 RP0,0x0105 ; ahn8_exec.c:99      LDI16 RP0,0x0105
.org 0x6BD8
    JR +106 ; ahn8_exec.c:100      JR L_1
.org 0x6BDA
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:103      LDXI16 RP0,[RP3+0]
.org 0x6BDD
    PUSH16 RP0 ; ahn8_exec.c:104      PUSH16 RP0
.org 0x6BDF
    CALL 0x3525 ; ahn8_exec.c:105      CALL c_61686E385F66735F6F70656E
.org 0x6BE2
    ADJSP +2 ; ahn8_exec.c:106      ADJSP +2
.org 0x6BE4
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:107      STXI16 [RP3+6],RP0
.org 0x6BE7
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:108      LDXI16 RP0,[RP3+6]
.org 0x6BEA
    OR R0,R1 ; ahn8_exec.c:109      OR R0,R1
.org 0x6BEC
    BEQ +5 ; ahn8_exec.c:110      BEQ L_16
.org 0x6BEE
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:112      LDXI16 RP0,[RP3+6]
.org 0x6BF1
    JR +81 ; ahn8_exec.c:113      JR L_1
.org 0x6BF3
    CALL 0x0FB2 ; ahn8_exec.c:116      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x6BF6
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:117      STXI16 [RP3+8],RP0
.org 0x6BF9
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:118      LDXI16 RP0,[RP3+0]
.org 0x6BFC
    PUSH16 RP0 ; ahn8_exec.c:119      PUSH16 RP0
.org 0x6BFE
    LDI16 RP0,0x0002 ; ahn8_exec.c:120      LDI16 RP0,2
.org 0x6C02
    ADD16 RP0,RP3 ; ahn8_exec.c:121      ADD16 RP0,RP3
.org 0x6C04
    PUSH16 RP0 ; ahn8_exec.c:122      PUSH16 RP0
.org 0x6C06
    LDI16 RP0,0x0004 ; ahn8_exec.c:123      LDI16 RP0,4
.org 0x6C0A
    ADD16 RP0,RP3 ; ahn8_exec.c:124      ADD16 RP0,RP3
.org 0x6C0C
    PUSH16 RP0 ; ahn8_exec.c:125      PUSH16 RP0
.org 0x6C0E
    CALL 0x6E19 ; ahn8_exec.c:126      CALL fn_load_59
.org 0x6C11
    ADJSP +6 ; ahn8_exec.c:127      ADJSP +6
.org 0x6C13
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:128      STXI16 [RP3+6],RP0
.org 0x6C16
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:130      LDXI16 RP0,[RP3+8]
.org 0x6C19
    PUSH16 RP0 ; ahn8_exec.c:131      PUSH16 RP0
.org 0x6C1B
    CALL 0x0F8E ; ahn8_exec.c:132      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6C1E
    ADJSP +2 ; ahn8_exec.c:133      ADJSP +2
.org 0x6C20
    CALL 0x3880 ; ahn8_exec.c:134      CALL c_61686E385F66735F636C6F7365
.org 0x6C23
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:136      LDXI16 RP0,[RP3+6]
.org 0x6C26
    OR R0,R1 ; ahn8_exec.c:137      OR R0,R1
.org 0x6C28
    BEQ +5 ; ahn8_exec.c:138      BEQ L_18
.org 0x6C2A
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:140      LDXI16 RP0,[RP3+6]
.org 0x6C2D
    JR +21 ; ahn8_exec.c:141      JR L_1
.org 0x6C2F
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:144      LDXI16 RP0,[RP3+2]
.org 0x6C32
    PUSH16 RP0 ; ahn8_exec.c:145      PUSH16 RP0
.org 0x6C34
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:146      LDXI16 RP0,[RP3+4]
.org 0x6C37
    PUSH16 RP0 ; ahn8_exec.c:147      PUSH16 RP0
.org 0x6C39
    CALL 0x0FB5 ; ahn8_exec.c:148      CALL c_61686E385F6C61756E63685F737461676564
.org 0x6C3C
    ADJSP +4 ; ahn8_exec.c:149      ADJSP +4
.org 0x6C3E
    JR +4 ; ahn8_exec.c:150      JR L_1
.org 0x6C40
    LDI16 RP0,0x0000 ; ahn8_exec.c:152      LDI16 RP0,0
.org 0x6C44
    LDI16 RP1,0x000C ; ahn8_exec.c:154      LDI16 RP1,12
.org 0x6C48
    ADD16 RP3,RP1 ; ahn8_exec.c:155      ADD16 RP3,RP1
.org 0x6C4A
    RET ; ahn8_exec.c:156      RET
.org 0x6C4B
    LDI16 RP1,0x000A ; ahn8_exec.c:160      LDI16 RP1,10
.org 0x6C4F
    SUB16 RP3,RP1 ; ahn8_exec.c:161      SUB16 RP3,RP1
.org 0x6C51
    LDI16 RP1,0xA000 ; ahn8_exec.c:162      LDI16 RP1,0xA000
.org 0x6C55
    CMP16 RP3,RP1 ; ahn8_exec.c:163      CMP16 RP3,RP1
.org 0x6C57
    BHS +3 ; ahn8_exec.c:164      BHS +3
.org 0x6C59
    JMP 0x739B ; ahn8_exec.c:165      JMP __frame_fault
.org 0x6C5C
    LDS16 RP0,[SP+2] ; ahn8_exec.c:166      LDS16 RP0,[SP+2]
.org 0x6C5F
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:167      STXI16 [RP3+0],RP0
.org 0x6C62
    LDI16 RP0,0x9075 ; ahn8_exec.c:169      LDI16 RP0,g_chunk_0
.org 0x6C66
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:170      LDXI16 RP1,[RP3+0]
.org 0x6C69
    ADD16 RP0,RP1 ; ahn8_exec.c:171      ADD16 RP0,RP1
.org 0x6C6B
    LDX R0,[RP0] ; ahn8_exec.c:172      LDX R0,[RP0]
.org 0x6C6D
    LDI R1,0x00 ; ahn8_exec.c:173      LDI R1,0
.org 0x6C70
    PUSH16 RP0 ; ahn8_exec.c:174      PUSH16 RP0
.org 0x6C72
    LDI16 RP0,0x9075 ; ahn8_exec.c:175      LDI16 RP0,g_chunk_0
.org 0x6C76
    PUSH16 RP0 ; ahn8_exec.c:176      PUSH16 RP0
.org 0x6C78
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:177      LDXI16 RP0,[RP3+0]
.org 0x6C7B
    INC16 RP0 ; ahn8_exec.c:178      INC16 RP0
.org 0x6C7D
    MOV16 RP1,RP0 ; ahn8_exec.c:179      MOV16 RP1,RP0
.org 0x6C7F
    POP16 RP0 ; ahn8_exec.c:180      POP16 RP0
.org 0x6C81
    ADD16 RP0,RP1 ; ahn8_exec.c:181      ADD16 RP0,RP1
.org 0x6C83
    LDX R0,[RP0] ; ahn8_exec.c:182      LDX R0,[RP0]
.org 0x6C85
    LDI R1,0x00 ; ahn8_exec.c:183      LDI R1,0
.org 0x6C88
    MOV R1,R0 ; ahn8_exec.c:184      MOV R1,R0
.org 0x6C8A
    LDI R0,0x00 ; ahn8_exec.c:185      LDI R0,0
.org 0x6C8D
    MOV16 RP1,RP0 ; ahn8_exec.c:186      MOV16 RP1,RP0
.org 0x6C8F
    POP16 RP0 ; ahn8_exec.c:187      POP16 RP0
.org 0x6C91
    OR R0,R2 ; ahn8_exec.c:188      OR R0,R2
.org 0x6C93
    OR R1,R3 ; ahn8_exec.c:189      OR R1,R3
.org 0x6C95
    JR +4 ; ahn8_exec.c:190      JR L_20
.org 0x6C97
    LDI16 RP0,0x0000 ; ahn8_exec.c:192      LDI16 RP0,0
.org 0x6C9B
    LDI16 RP1,0x000A ; ahn8_exec.c:194      LDI16 RP1,10
.org 0x6C9F
    ADD16 RP3,RP1 ; ahn8_exec.c:195      ADD16 RP3,RP1
.org 0x6CA1
    RET ; ahn8_exec.c:196      RET
.org 0x6CA2
    LDI16 RP1,0x000C ; ahn8_exec.c:200      LDI16 RP1,12
.org 0x6CA6
    SUB16 RP3,RP1 ; ahn8_exec.c:201      SUB16 RP3,RP1
.org 0x6CA8
    LDI16 RP1,0xA000 ; ahn8_exec.c:202      LDI16 RP1,0xA000
.org 0x6CAC
    CMP16 RP3,RP1 ; ahn8_exec.c:203      CMP16 RP3,RP1
.org 0x6CAE
    BHS +3 ; ahn8_exec.c:204      BHS +3
.org 0x6CB0
    JMP 0x739B ; ahn8_exec.c:205      JMP __frame_fault
.org 0x6CB3
    LDS16 RP0,[SP+2] ; ahn8_exec.c:206      LDS16 RP0,[SP+2]
.org 0x6CB6
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:207      STXI16 [RP3+0],RP0
.org 0x6CB9
    LDI16 RP0,0x9075 ; ahn8_exec.c:211      LDI16 RP0,g_chunk_0
.org 0x6CBD
    PUSH16 RP0 ; ahn8_exec.c:212      PUSH16 RP0
.org 0x6CBF
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:213      LDXI16 RP0,[RP3+0]
.org 0x6CC2
    PUSH16 RP0 ; ahn8_exec.c:214      PUSH16 RP0
.org 0x6CC4
    LDI16 RP0,0x0002 ; ahn8_exec.c:215      LDI16 RP0,2
.org 0x6CC8
    ADD16 RP0,RP3 ; ahn8_exec.c:216      ADD16 RP0,RP3
.org 0x6CCA
    PUSH16 RP0 ; ahn8_exec.c:217      PUSH16 RP0
.org 0x6CCC
    CALL 0x361A ; ahn8_exec.c:218      CALL c_61686E385F66735F72656164
.org 0x6CCF
    ADJSP +6 ; ahn8_exec.c:219      ADJSP +6
.org 0x6CD1
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:220      STXI16 [RP3+4],RP0
.org 0x6CD4
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:223      LDXI16 RP0,[RP3+4]
.org 0x6CD7
    OR R0,R1 ; ahn8_exec.c:224      OR R0,R1
.org 0x6CD9
    BEQ +5 ; ahn8_exec.c:225      BEQ L_28
.org 0x6CDB
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:227      LDXI16 RP0,[RP3+4]
.org 0x6CDE
    JR +26 ; ahn8_exec.c:228      JR L_23
.org 0x6CE0
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:231      LDXI16 RP0,[RP3+2]
.org 0x6CE3
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:232      LDXI16 RP1,[RP3+0]
.org 0x6CE6
    CMP16 RP0,RP1 ; ahn8_exec.c:233      CMP16 RP0,RP1
.org 0x6CE8
    BEQ +6 ; ahn8_exec.c:234      BEQ L_30
.org 0x6CEA
    LDI16 RP0,0x0102 ; ahn8_exec.c:236      LDI16 RP0,0x0102
.org 0x6CEE
    JR +10 ; ahn8_exec.c:237      JR L_23
.org 0x6CF0
    LDI16 RP0,0x0000 ; ahn8_exec.c:240      LDI16 RP0,0x0000
.org 0x6CF4
    JR +4 ; ahn8_exec.c:241      JR L_23
.org 0x6CF6
    LDI16 RP0,0x0000 ; ahn8_exec.c:243      LDI16 RP0,0
.org 0x6CFA
    LDI16 RP1,0x000C ; ahn8_exec.c:245      LDI16 RP1,12
.org 0x6CFE
    ADD16 RP3,RP1 ; ahn8_exec.c:246      ADD16 RP3,RP1
.org 0x6D00
    RET ; ahn8_exec.c:247      RET
.org 0x6D01
    LDI16 RP1,0x000E ; ahn8_exec.c:251      LDI16 RP1,14
.org 0x6D05
    SUB16 RP3,RP1 ; ahn8_exec.c:252      SUB16 RP3,RP1
.org 0x6D07
    LDI16 RP1,0xA000 ; ahn8_exec.c:253      LDI16 RP1,0xA000
.org 0x6D0B
    CMP16 RP3,RP1 ; ahn8_exec.c:254      CMP16 RP3,RP1
.org 0x6D0D
    BHS +3 ; ahn8_exec.c:255      BHS +3
.org 0x6D0F
    JMP 0x739B ; ahn8_exec.c:256      JMP __frame_fault
.org 0x6D12
    LDS16 RP0,[SP+6] ; ahn8_exec.c:257      LDS16 RP0,[SP+6]
.org 0x6D15
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:258      STXI16 [RP3+0],RP0
.org 0x6D18
    LDS16 RP0,[SP+4] ; ahn8_exec.c:259      LDS16 RP0,[SP+4]
.org 0x6D1B
    STXI16 [RP3+2],RP0 ; ahn8_exec.c:260      STXI16 [RP3+2],RP0
.org 0x6D1E
    LDS16 RP0,[SP+2] ; ahn8_exec.c:261      LDS16 RP0,[SP+2]
.org 0x6D21
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:262      STXI16 [RP3+4],RP0
.org 0x6D24
    LDI16 RP0,0x0000 ; ahn8_exec.c:265      LDI16 RP0,0x0000
.org 0x6D28
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:266      STXI16 [RP3+6],RP0
.org 0x6D2B
    LDI16 RP0,0xFFFF ; ahn8_exec.c:268      LDI16 RP0,0xFFFF
.org 0x6D2F
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:269      STXI16 [RP3+8],RP0
.org 0x6D32
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:275      LDXI16 RP0,[RP3+6]
.org 0x6D35
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:276      LDXI16 RP1,[RP3+0]
.org 0x6D38
    CMP16 RP0,RP1 ; ahn8_exec.c:277      CMP16 RP0,RP1
.org 0x6D3A
    BLO +3 ; ahn8_exec.c:278      BLO +3
.org 0x6D3C
    JMP 0x6DF8 ; ahn8_exec.c:279      JMP L_42
.org 0x6D3F
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:281      LDXI16 RP0,[RP3+0]
.org 0x6D42
    LDXI16 RP1,[RP3+6] ; ahn8_exec.c:282      LDXI16 RP1,[RP3+6]
.org 0x6D45
    SUB16 RP0,RP1 ; ahn8_exec.c:283      SUB16 RP0,RP1
.org 0x6D47
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:284      STXI16 [RP3+12],RP0
.org 0x6D4A
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:285      LDXI16 RP0,[RP3+12]
.org 0x6D4D
    LDI16 RP1,0x0200 ; ahn8_exec.c:286      LDI16 RP1,0x0200
.org 0x6D51
    CMP16 RP0,RP1 ; ahn8_exec.c:287      CMP16 RP0,RP1
.org 0x6D53
    BLS +7 ; ahn8_exec.c:288      BLS L_44
.org 0x6D55
    LDI16 RP0,0x0200 ; ahn8_exec.c:290      LDI16 RP0,0x0200
.org 0x6D59
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:291      STXI16 [RP3+12],RP0
.org 0x6D5C
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:294      LDXI16 RP0,[RP3+12]
.org 0x6D5F
    PUSH16 RP0 ; ahn8_exec.c:295      PUSH16 RP0
.org 0x6D61
    CALL 0x6CA2 ; ahn8_exec.c:296      CALL fn_exact_57
.org 0x6D64
    ADJSP +2 ; ahn8_exec.c:297      ADJSP +2
.org 0x6D66
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:298      STXI16 [RP3+10],RP0
.org 0x6D69
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:299      LDXI16 RP0,[RP3+10]
.org 0x6D6C
    OR R0,R1 ; ahn8_exec.c:300      OR R0,R1
.org 0x6D6E
    BEQ +6 ; ahn8_exec.c:301      BEQ L_46
.org 0x6D70
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:303      LDXI16 RP0,[RP3+10]
.org 0x6D73
    JMP 0x6E12 ; ahn8_exec.c:304      JMP L_32
.org 0x6D76
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:307      LDXI16 RP0,[RP3+6]
.org 0x6D79
    ANDI R1,0x0F ; ahn8_exec.c:308      ANDI R1,15
.org 0x6D7C
    OR R0,R1 ; ahn8_exec.c:309      OR R0,R1
.org 0x6D7E
    LDI16 RP0,0x0000 ; ahn8_exec.c:310      LDI16 RP0,0
.org 0x6D82
    BNE +2 ; ahn8_exec.c:311      BNE +2
.org 0x6D84
    INC16 RP0 ; ahn8_exec.c:312      INC16 RP0
.org 0x6D86
    OR R0,R1 ; ahn8_exec.c:313      OR R0,R1
.org 0x6D88
    BEQ +52 ; ahn8_exec.c:314      BEQ L_48
.org 0x6D8A
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:316      LDXI16 RP0,[RP3+2]
.org 0x6D8D
    PUSH16 RP0 ; ahn8_exec.c:317      PUSH16 RP0
.org 0x6D8F
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:318      LDXI16 RP0,[RP3+6]
.org 0x6D92
    MOV R0,R1 ; ahn8_exec.c:319      MOV R0,R1
.org 0x6D94
    LDI R1,0x00 ; ahn8_exec.c:320      LDI R1,0
.org 0x6D97
    LDI R2,0x04 ; ahn8_exec.c:321      LDI R2,4
.org 0x6D9A
    SHR R1 ; ahn8_exec.c:323      SHR R1
.org 0x6D9C
    RCR R0 ; ahn8_exec.c:324      RCR R0
.org 0x6D9E
    DEC R2 ; ahn8_exec.c:325      DEC R2
.org 0x6DA0
    BNE -8 ; ahn8_exec.c:326      BNE L_51
.org 0x6DA2
    MOV16 RP1,RP0 ; ahn8_exec.c:327      MOV16 RP1,RP0
.org 0x6DA4
    POP16 RP0 ; ahn8_exec.c:328      POP16 RP0
.org 0x6DA6
    ADD16 RP0,RP1 ; ahn8_exec.c:329      ADD16 RP0,RP1
.org 0x6DA8
    PUSH16 RP0 ; ahn8_exec.c:330      PUSH16 RP0
.org 0x6DAA
    CALL 0x0F8E ; ahn8_exec.c:331      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6DAD
    ADJSP +2 ; ahn8_exec.c:332      ADJSP +2
.org 0x6DAF
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:333      STXI16 [RP3+10],RP0
.org 0x6DB2
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:334      LDXI16 RP0,[RP3+10]
.org 0x6DB5
    OR R0,R1 ; ahn8_exec.c:335      OR R0,R1
.org 0x6DB7
    BEQ +5 ; ahn8_exec.c:336      BEQ L_52
.org 0x6DB9
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:338      LDXI16 RP0,[RP3+10]
.org 0x6DBC
    JR +84 ; ahn8_exec.c:339      JR L_32
.org 0x6DBE
    LDI16 RP0,0x9075 ; ahn8_exec.c:344      LDI16 RP0,g_chunk_0
.org 0x6DC2
    PUSH16 RP0 ; ahn8_exec.c:345      PUSH16 RP0
.org 0x6DC4
    LDI16 RP0,0xE000 ; ahn8_exec.c:346      LDI16 RP0,0xE000
.org 0x6DC8
    PUSH16 RP0 ; ahn8_exec.c:347      PUSH16 RP0
.org 0x6DCA
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:348      LDXI16 RP0,[RP3+6]
.org 0x6DCD
    ANDI R1,0x0F ; ahn8_exec.c:349      ANDI R1,15
.org 0x6DD0
    MOV16 RP1,RP0 ; ahn8_exec.c:350      MOV16 RP1,RP0
.org 0x6DD2
    POP16 RP0 ; ahn8_exec.c:351      POP16 RP0
.org 0x6DD4
    ADD16 RP0,RP1 ; ahn8_exec.c:352      ADD16 RP0,RP1
.org 0x6DD6
    PUSH16 RP0 ; ahn8_exec.c:353      PUSH16 RP0
.org 0x6DD8
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:354      LDXI16 RP0,[RP3+12]
.org 0x6DDB
    PUSH16 RP0 ; ahn8_exec.c:355      PUSH16 RP0
.org 0x6DDD
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:356      LDXI16 RP0,[RP3+8]
.org 0x6DE0
    PUSH16 RP0 ; ahn8_exec.c:357      PUSH16 RP0
.org 0x6DE2
    CALL 0x73CD ; ahn8_exec.c:358      CALL c_61686E385F73746167655F637263
.org 0x6DE5
    ADJSP +8 ; ahn8_exec.c:359      ADJSP +8
.org 0x6DE7
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:360      STXI16 [RP3+8],RP0
.org 0x6DEA
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:362      LDXI16 RP0,[RP3+6]
.org 0x6DED
    LDXI16 RP1,[RP3+12] ; ahn8_exec.c:363      LDXI16 RP1,[RP3+12]
.org 0x6DF0
    ADD16 RP0,RP1 ; ahn8_exec.c:364      ADD16 RP0,RP1
.org 0x6DF2
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:365      STXI16 [RP3+6],RP0
.org 0x6DF5
    JMP 0x6D32 ; ahn8_exec.c:369      JMP L_40
.org 0x6DF8
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:373      LDXI16 RP0,[RP3+8]
.org 0x6DFB
    LDXI16 RP1,[RP3+4] ; ahn8_exec.c:374      LDXI16 RP1,[RP3+4]
.org 0x6DFE
    CMP16 RP0,RP1 ; ahn8_exec.c:375      CMP16 RP0,RP1
.org 0x6E00
    BEQ +6 ; ahn8_exec.c:376      BEQ L_54
.org 0x6E02
    LDI16 RP0,0x0106 ; ahn8_exec.c:378      LDI16 RP0,0x0106
.org 0x6E06
    JR +10 ; ahn8_exec.c:379      JR L_32
.org 0x6E08
    LDI16 RP0,0x0000 ; ahn8_exec.c:382      LDI16 RP0,0x0000
.org 0x6E0C
    JR +4 ; ahn8_exec.c:383      JR L_32
.org 0x6E0E
    LDI16 RP0,0x0000 ; ahn8_exec.c:385      LDI16 RP0,0
.org 0x6E12
    LDI16 RP1,0x000E ; ahn8_exec.c:387      LDI16 RP1,14
.org 0x6E16
    ADD16 RP3,RP1 ; ahn8_exec.c:388      ADD16 RP3,RP1
.org 0x6E18
    RET ; ahn8_exec.c:389      RET
.org 0x6E19
    LDI16 RP1,0x001C ; ahn8_exec.c:393      LDI16 RP1,28
.org 0x6E1D
    SUB16 RP3,RP1 ; ahn8_exec.c:394      SUB16 RP3,RP1
.org 0x6E1F
    LDI16 RP1,0xA000 ; ahn8_exec.c:395      LDI16 RP1,0xA000
.org 0x6E23
    CMP16 RP3,RP1 ; ahn8_exec.c:396      CMP16 RP3,RP1
.org 0x6E25
    BHS +3 ; ahn8_exec.c:397      BHS +3
.org 0x6E27
    JMP 0x739B ; ahn8_exec.c:398      JMP __frame_fault
.org 0x6E2A
    LDS16 RP0,[SP+6] ; ahn8_exec.c:399      LDS16 RP0,[SP+6]
.org 0x6E2D
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:400      STXI16 [RP3+0],RP0
.org 0x6E30
    LDS16 RP0,[SP+4] ; ahn8_exec.c:401      LDS16 RP0,[SP+4]
.org 0x6E33
    STXI16 [RP3+2],RP0 ; ahn8_exec.c:402      STXI16 [RP3+2],RP0
.org 0x6E36
    LDS16 RP0,[SP+2] ; ahn8_exec.c:403      LDS16 RP0,[SP+2]
.org 0x6E39
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:404      STXI16 [RP3+4],RP0
.org 0x6E3C
    LDI16 RP0,0x0000 ; ahn8_exec.c:408      LDI16 RP0,0x0000
.org 0x6E40
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:409      STXI16 [RP3+8],RP0
.org 0x6E43
    LDI16 RP0,0x0010 ; ahn8_exec.c:414      LDI16 RP0,0x0010
.org 0x6E47
    PUSH16 RP0 ; ahn8_exec.c:415      PUSH16 RP0
.org 0x6E49
    CALL 0x6CA2 ; ahn8_exec.c:416      CALL fn_exact_57
.org 0x6E4C
    ADJSP +2 ; ahn8_exec.c:417      ADJSP +2
.org 0x6E4E
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:418      STXI16 [RP3+6],RP0
.org 0x6E51
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:419      LDXI16 RP0,[RP3+6]
.org 0x6E54
    OR R0,R1 ; ahn8_exec.c:420      OR R0,R1
.org 0x6E56
    BEQ +6 ; ahn8_exec.c:421      BEQ L_63
.org 0x6E58
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:423      LDXI16 RP0,[RP3+6]
.org 0x6E5B
    JMP 0x7394 ; ahn8_exec.c:424      JMP L_56
.org 0x6E5E
    LDI16 RP0,0x9075 ; ahn8_exec.c:427      LDI16 RP0,g_chunk_0
.org 0x6E62
    LDX R0,[RP0] ; ahn8_exec.c:428      LDX R0,[RP0]
.org 0x6E64
    LDI R1,0x00 ; ahn8_exec.c:429      LDI R1,0
.org 0x6E67
    LDI16 RP1,0x0041 ; ahn8_exec.c:430      LDI16 RP1,0x0041
.org 0x6E6B
    CMP16 RP0,RP1 ; ahn8_exec.c:431      CMP16 RP0,RP1
.org 0x6E6D
    BNE +39 ; ahn8_exec.c:432      BNE L_75
.org 0x6E6F
    LDI16 RP0,0x9075 ; ahn8_exec.c:434      LDI16 RP0,g_chunk_0
.org 0x6E73
    INC16 RP0 ; ahn8_exec.c:435      INC16 RP0
.org 0x6E75
    LDX R0,[RP0] ; ahn8_exec.c:436      LDX R0,[RP0]
.org 0x6E77
    LDI R1,0x00 ; ahn8_exec.c:437      LDI R1,0
.org 0x6E7A
    LDI16 RP1,0x0038 ; ahn8_exec.c:438      LDI16 RP1,0x0038
.org 0x6E7E
    CMP16 RP0,RP1 ; ahn8_exec.c:439      CMP16 RP0,RP1
.org 0x6E80
    LDI16 RP0,0x0001 ; ahn8_exec.c:440      LDI16 RP0,1
.org 0x6E84
    BNE +4 ; ahn8_exec.c:441      BNE +4
.org 0x6E86
    LDI16 RP0,0x0000 ; ahn8_exec.c:442      LDI16 RP0,0
.org 0x6E8A
    OR R0,R1 ; ahn8_exec.c:443      OR R0,R1
.org 0x6E8C
    LDI16 RP0,0x0000 ; ahn8_exec.c:444      LDI16 RP0,0
.org 0x6E90
    BEQ +2 ; ahn8_exec.c:445      BEQ +2
.org 0x6E92
    INC16 RP0 ; ahn8_exec.c:446      INC16 RP0
.org 0x6E94
    JR +4 ; ahn8_exec.c:447      JR L_76
.org 0x6E96
    LDI16 RP0,0x0001 ; ahn8_exec.c:449      LDI16 RP0,1
.org 0x6E9A
    OR R0,R1 ; ahn8_exec.c:451      OR R0,R1
.org 0x6E9C
    BNE +41 ; ahn8_exec.c:452      BNE L_73
.org 0x6E9E
    LDI16 RP0,0x9075 ; ahn8_exec.c:454      LDI16 RP0,g_chunk_0
.org 0x6EA2
    INC16 RP0 ; ahn8_exec.c:455      INC16 RP0
.org 0x6EA4
    INC16 RP0 ; ahn8_exec.c:456      INC16 RP0
.org 0x6EA6
    LDX R0,[RP0] ; ahn8_exec.c:457      LDX R0,[RP0]
.org 0x6EA8
    LDI R1,0x00 ; ahn8_exec.c:458      LDI R1,0
.org 0x6EAB
    LDI16 RP1,0x0058 ; ahn8_exec.c:459      LDI16 RP1,0x0058
.org 0x6EAF
    CMP16 RP0,RP1 ; ahn8_exec.c:460      CMP16 RP0,RP1
.org 0x6EB1
    LDI16 RP0,0x0001 ; ahn8_exec.c:461      LDI16 RP0,1
.org 0x6EB5
    BNE +4 ; ahn8_exec.c:462      BNE +4
.org 0x6EB7
    LDI16 RP0,0x0000 ; ahn8_exec.c:463      LDI16 RP0,0
.org 0x6EBB
    OR R0,R1 ; ahn8_exec.c:464      OR R0,R1
.org 0x6EBD
    LDI16 RP0,0x0000 ; ahn8_exec.c:465      LDI16 RP0,0
.org 0x6EC1
    BEQ +2 ; ahn8_exec.c:466      BEQ +2
.org 0x6EC3
    INC16 RP0 ; ahn8_exec.c:467      INC16 RP0
.org 0x6EC5
    JR +4 ; ahn8_exec.c:468      JR L_74
.org 0x6EC7
    LDI16 RP0,0x0001 ; ahn8_exec.c:470      LDI16 RP0,1
.org 0x6ECB
    OR R0,R1 ; ahn8_exec.c:472      OR R0,R1
.org 0x6ECD
    BNE +43 ; ahn8_exec.c:473      BNE L_71
.org 0x6ECF
    LDI16 RP0,0x9075 ; ahn8_exec.c:475      LDI16 RP0,g_chunk_0
.org 0x6ED3
    LDI16 RP1,0x0005 ; ahn8_exec.c:476      LDI16 RP1,0x0005
.org 0x6ED7
    ADD16 RP0,RP1 ; ahn8_exec.c:477      ADD16 RP0,RP1
.org 0x6ED9
    LDX R0,[RP0] ; ahn8_exec.c:478      LDX R0,[RP0]
.org 0x6EDB
    LDI R1,0x00 ; ahn8_exec.c:479      LDI R1,0
.org 0x6EDE
    LDI16 RP1,0x0001 ; ahn8_exec.c:480      LDI16 RP1,0x0001
.org 0x6EE2
    CMP16 RP0,RP1 ; ahn8_exec.c:481      CMP16 RP0,RP1
.org 0x6EE4
    LDI16 RP0,0x0001 ; ahn8_exec.c:482      LDI16 RP0,1
.org 0x6EE8
    BNE +4 ; ahn8_exec.c:483      BNE +4
.org 0x6EEA
    LDI16 RP0,0x0000 ; ahn8_exec.c:484      LDI16 RP0,0
.org 0x6EEE
    OR R0,R1 ; ahn8_exec.c:485      OR R0,R1
.org 0x6EF0
    LDI16 RP0,0x0000 ; ahn8_exec.c:486      LDI16 RP0,0
.org 0x6EF4
    BEQ +2 ; ahn8_exec.c:487      BEQ +2
.org 0x6EF6
    INC16 RP0 ; ahn8_exec.c:488      INC16 RP0
.org 0x6EF8
    JR +4 ; ahn8_exec.c:489      JR L_72
.org 0x6EFA
    LDI16 RP0,0x0001 ; ahn8_exec.c:491      LDI16 RP0,1
.org 0x6EFE
    OR R0,R1 ; ahn8_exec.c:493      OR R0,R1
.org 0x6F00
    BNE +39 ; ahn8_exec.c:494      BNE L_69
.org 0x6F02
    LDI16 RP0,0x000A ; ahn8_exec.c:496      LDI16 RP0,0x000A
.org 0x6F06
    PUSH16 RP0 ; ahn8_exec.c:497      PUSH16 RP0
.org 0x6F08
    CALL 0x6C4B ; ahn8_exec.c:498      CALL fn_hword_55
.org 0x6F0B
    ADJSP +2 ; ahn8_exec.c:499      ADJSP +2
.org 0x6F0D
    LDI16 RP1,0x1000 ; ahn8_exec.c:500      LDI16 RP1,0x1000
.org 0x6F11
    CMP16 RP0,RP1 ; ahn8_exec.c:501      CMP16 RP0,RP1
.org 0x6F13
    LDI16 RP0,0x0001 ; ahn8_exec.c:502      LDI16 RP0,1
.org 0x6F17
    BNE +4 ; ahn8_exec.c:503      BNE +4
.org 0x6F19
    LDI16 RP0,0x0000 ; ahn8_exec.c:504      LDI16 RP0,0
.org 0x6F1D
    OR R0,R1 ; ahn8_exec.c:505      OR R0,R1
.org 0x6F1F
    LDI16 RP0,0x0000 ; ahn8_exec.c:506      LDI16 RP0,0
.org 0x6F23
    BEQ +2 ; ahn8_exec.c:507      BEQ +2
.org 0x6F25
    INC16 RP0 ; ahn8_exec.c:508      INC16 RP0
.org 0x6F27
    JR +4 ; ahn8_exec.c:509      JR L_70
.org 0x6F29
    LDI16 RP0,0x0001 ; ahn8_exec.c:511      LDI16 RP0,1
.org 0x6F2D
    OR R0,R1 ; ahn8_exec.c:513      OR R0,R1
.org 0x6F2F
    BNE +23 ; ahn8_exec.c:514      BNE L_67
.org 0x6F31
    LDI16 RP0,0x000E ; ahn8_exec.c:516      LDI16 RP0,0x000E
.org 0x6F35
    PUSH16 RP0 ; ahn8_exec.c:517      PUSH16 RP0
.org 0x6F37
    CALL 0x6C4B ; ahn8_exec.c:518      CALL fn_hword_55
.org 0x6F3A
    ADJSP +2 ; ahn8_exec.c:519      ADJSP +2
.org 0x6F3C
    OR R0,R1 ; ahn8_exec.c:520      OR R0,R1
.org 0x6F3E
    LDI16 RP0,0x0000 ; ahn8_exec.c:521      LDI16 RP0,0
.org 0x6F42
    BEQ +2 ; ahn8_exec.c:522      BEQ +2
.org 0x6F44
    INC16 RP0 ; ahn8_exec.c:523      INC16 RP0
.org 0x6F46
    JR +4 ; ahn8_exec.c:524      JR L_68
.org 0x6F48
    LDI16 RP0,0x0001 ; ahn8_exec.c:526      LDI16 RP0,1
.org 0x6F4C
    OR R0,R1 ; ahn8_exec.c:528      OR R0,R1
.org 0x6F4E
    BEQ +7 ; ahn8_exec.c:529      BEQ L_65
.org 0x6F50
    LDI16 RP0,0x0105 ; ahn8_exec.c:532      LDI16 RP0,0x0105
.org 0x6F54
    JMP 0x7394 ; ahn8_exec.c:533      JMP L_56
.org 0x6F57
    LDI16 RP0,0x9075 ; ahn8_exec.c:536      LDI16 RP0,g_chunk_0
.org 0x6F5B
    LDI16 RP1,0x0003 ; ahn8_exec.c:537      LDI16 RP1,0x0003
.org 0x6F5F
    ADD16 RP0,RP1 ; ahn8_exec.c:538      ADD16 RP0,RP1
.org 0x6F61
    LDX R0,[RP0] ; ahn8_exec.c:539      LDX R0,[RP0]
.org 0x6F63
    LDI R1,0x00 ; ahn8_exec.c:540      LDI R1,0
.org 0x6F66
    LDI16 RP1,0x0031 ; ahn8_exec.c:541      LDI16 RP1,0x0031
.org 0x6F6A
    CMP16 RP0,RP1 ; ahn8_exec.c:542      CMP16 RP0,RP1
.org 0x6F6C
    BNE +43 ; ahn8_exec.c:543      BNE L_83
.org 0x6F6E
    LDI16 RP0,0x9075 ; ahn8_exec.c:545      LDI16 RP0,g_chunk_0
.org 0x6F72
    LDI16 RP1,0x0004 ; ahn8_exec.c:546      LDI16 RP1,0x0004
.org 0x6F76
    ADD16 RP0,RP1 ; ahn8_exec.c:547      ADD16 RP0,RP1
.org 0x6F78
    LDX R0,[RP0] ; ahn8_exec.c:548      LDX R0,[RP0]
.org 0x6F7A
    LDI R1,0x00 ; ahn8_exec.c:549      LDI R1,0
.org 0x6F7D
    LDI16 RP1,0x0001 ; ahn8_exec.c:550      LDI16 RP1,0x0001
.org 0x6F81
    CMP16 RP0,RP1 ; ahn8_exec.c:551      CMP16 RP0,RP1
.org 0x6F83
    LDI16 RP0,0x0001 ; ahn8_exec.c:552      LDI16 RP0,1
.org 0x6F87
    BEQ +4 ; ahn8_exec.c:553      BEQ +4
.org 0x6F89
    LDI16 RP0,0x0000 ; ahn8_exec.c:554      LDI16 RP0,0
.org 0x6F8D
    OR R0,R1 ; ahn8_exec.c:555      OR R0,R1
.org 0x6F8F
    LDI16 RP0,0x0000 ; ahn8_exec.c:556      LDI16 RP0,0
.org 0x6F93
    BEQ +2 ; ahn8_exec.c:557      BEQ +2
.org 0x6F95
    INC16 RP0 ; ahn8_exec.c:558      INC16 RP0
.org 0x6F97
    JR +4 ; ahn8_exec.c:559      JR L_84
.org 0x6F99
    LDI16 RP0,0x0000 ; ahn8_exec.c:561      LDI16 RP0,0
.org 0x6F9D
    OR R0,R1 ; ahn8_exec.c:563      OR R0,R1
.org 0x6F9F
    BEQ +43 ; ahn8_exec.c:564      BEQ L_81
.org 0x6FA1
    LDI16 RP0,0x9075 ; ahn8_exec.c:566      LDI16 RP0,g_chunk_0
.org 0x6FA5
    LDI16 RP1,0x0006 ; ahn8_exec.c:567      LDI16 RP1,0x0006
.org 0x6FA9
    ADD16 RP0,RP1 ; ahn8_exec.c:568      ADD16 RP0,RP1
.org 0x6FAB
    LDX R0,[RP0] ; ahn8_exec.c:569      LDX R0,[RP0]
.org 0x6FAD
    LDI R1,0x00 ; ahn8_exec.c:570      LDI R1,0
.org 0x6FB0
    LDI16 RP1,0x0001 ; ahn8_exec.c:571      LDI16 RP1,0x0001
.org 0x6FB4
    CMP16 RP0,RP1 ; ahn8_exec.c:572      CMP16 RP0,RP1
.org 0x6FB6
    LDI16 RP0,0x0001 ; ahn8_exec.c:573      LDI16 RP0,1
.org 0x6FBA
    BLE +4 ; ahn8_exec.c:574      BLE +4
.org 0x6FBC
    LDI16 RP0,0x0000 ; ahn8_exec.c:575      LDI16 RP0,0
.org 0x6FC0
    OR R0,R1 ; ahn8_exec.c:576      OR R0,R1
.org 0x6FC2
    LDI16 RP0,0x0000 ; ahn8_exec.c:577      LDI16 RP0,0
.org 0x6FC6
    BEQ +2 ; ahn8_exec.c:578      BEQ +2
.org 0x6FC8
    INC16 RP0 ; ahn8_exec.c:579      INC16 RP0
.org 0x6FCA
    JR +4 ; ahn8_exec.c:580      JR L_82
.org 0x6FCC
    LDI16 RP0,0x0000 ; ahn8_exec.c:582      LDI16 RP0,0
.org 0x6FD0
    OR R0,R1 ; ahn8_exec.c:584      OR R0,R1
.org 0x6FD2
    BEQ +37 ; ahn8_exec.c:585      BEQ L_79
.org 0x6FD4
    LDI16 RP0,0x9075 ; ahn8_exec.c:587      LDI16 RP0,g_chunk_0
.org 0x6FD8
    LDI16 RP1,0x0007 ; ahn8_exec.c:588      LDI16 RP1,0x0007
.org 0x6FDC
    ADD16 RP0,RP1 ; ahn8_exec.c:589      ADD16 RP0,RP1
.org 0x6FDE
    LDX R0,[RP0] ; ahn8_exec.c:590      LDX R0,[RP0]
.org 0x6FE0
    LDI R1,0x00 ; ahn8_exec.c:591      LDI R1,0
.org 0x6FE3
    OR R0,R1 ; ahn8_exec.c:592      OR R0,R1
.org 0x6FE5
    LDI16 RP0,0x0000 ; ahn8_exec.c:593      LDI16 RP0,0
.org 0x6FE9
    BNE +2 ; ahn8_exec.c:594      BNE +2
.org 0x6FEB
    INC16 RP0 ; ahn8_exec.c:595      INC16 RP0
.org 0x6FED
    OR R0,R1 ; ahn8_exec.c:596      OR R0,R1
.org 0x6FEF
    LDI16 RP0,0x0000 ; ahn8_exec.c:597      LDI16 RP0,0
.org 0x6FF3
    BEQ +2 ; ahn8_exec.c:598      BEQ +2
.org 0x6FF5
    INC16 RP0 ; ahn8_exec.c:599      INC16 RP0
.org 0x6FF7
    JR +4 ; ahn8_exec.c:600      JR L_80
.org 0x6FF9
    LDI16 RP0,0x0000 ; ahn8_exec.c:602      LDI16 RP0,0
.org 0x6FFD
    OR R0,R1 ; ahn8_exec.c:604      OR R0,R1
.org 0x6FFF
    BEQ +10 ; ahn8_exec.c:605      BEQ L_77
.org 0x7001
    LDI16 RP0,0x0000 ; ahn8_exec.c:607      LDI16 RP0,0x0000
.org 0x7005
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:608      STXI16 [RP3+8],RP0
.org 0x7008
    JMP 0x714D ; ahn8_exec.c:609      JMP L_78
.org 0x700B
    LDI16 RP0,0x9075 ; ahn8_exec.c:612      LDI16 RP0,g_chunk_0
.org 0x700F
    LDI16 RP1,0x0003 ; ahn8_exec.c:613      LDI16 RP1,0x0003
.org 0x7013
    ADD16 RP0,RP1 ; ahn8_exec.c:614      ADD16 RP0,RP1
.org 0x7015
    LDX R0,[RP0] ; ahn8_exec.c:615      LDX R0,[RP0]
.org 0x7017
    LDI R1,0x00 ; ahn8_exec.c:616      LDI R1,0
.org 0x701A
    LDI16 RP1,0x0032 ; ahn8_exec.c:617      LDI16 RP1,0x0032
.org 0x701E
    CMP16 RP0,RP1 ; ahn8_exec.c:618      CMP16 RP0,RP1
.org 0x7020
    BNE +43 ; ahn8_exec.c:619      BNE L_95
.org 0x7022
    LDI16 RP0,0x9075 ; ahn8_exec.c:621      LDI16 RP0,g_chunk_0
.org 0x7026
    LDI16 RP1,0x0004 ; ahn8_exec.c:622      LDI16 RP1,0x0004
.org 0x702A
    ADD16 RP0,RP1 ; ahn8_exec.c:623      ADD16 RP0,RP1
.org 0x702C
    LDX R0,[RP0] ; ahn8_exec.c:624      LDX R0,[RP0]
.org 0x702E
    LDI R1,0x00 ; ahn8_exec.c:625      LDI R1,0
.org 0x7031
    LDI16 RP1,0x0002 ; ahn8_exec.c:626      LDI16 RP1,0x0002
.org 0x7035
    CMP16 RP0,RP1 ; ahn8_exec.c:627      CMP16 RP0,RP1
.org 0x7037
    LDI16 RP0,0x0001 ; ahn8_exec.c:628      LDI16 RP0,1
.org 0x703B
    BEQ +4 ; ahn8_exec.c:629      BEQ +4
.org 0x703D
    LDI16 RP0,0x0000 ; ahn8_exec.c:630      LDI16 RP0,0
.org 0x7041
    OR R0,R1 ; ahn8_exec.c:631      OR R0,R1
.org 0x7043
    LDI16 RP0,0x0000 ; ahn8_exec.c:632      LDI16 RP0,0
.org 0x7047
    BEQ +2 ; ahn8_exec.c:633      BEQ +2
.org 0x7049
    INC16 RP0 ; ahn8_exec.c:634      INC16 RP0
.org 0x704B
    JR +4 ; ahn8_exec.c:635      JR L_96
.org 0x704D
    LDI16 RP0,0x0000 ; ahn8_exec.c:637      LDI16 RP0,0
.org 0x7051
    OR R0,R1 ; ahn8_exec.c:639      OR R0,R1
.org 0x7053
    BEQ +43 ; ahn8_exec.c:640      BEQ L_93
.org 0x7055
    LDI16 RP0,0x9075 ; ahn8_exec.c:642      LDI16 RP0,g_chunk_0
.org 0x7059
    LDI16 RP1,0x0006 ; ahn8_exec.c:643      LDI16 RP1,0x0006
.org 0x705D
    ADD16 RP0,RP1 ; ahn8_exec.c:644      ADD16 RP0,RP1
.org 0x705F
    LDX R0,[RP0] ; ahn8_exec.c:645      LDX R0,[RP0]
.org 0x7061
    LDI R1,0x00 ; ahn8_exec.c:646      LDI R1,0
.org 0x7064
    LDI16 RP1,0x0003 ; ahn8_exec.c:647      LDI16 RP1,0x0003
.org 0x7068
    CMP16 RP0,RP1 ; ahn8_exec.c:648      CMP16 RP0,RP1
.org 0x706A
    LDI16 RP0,0x0001 ; ahn8_exec.c:649      LDI16 RP0,1
.org 0x706E
    BEQ +4 ; ahn8_exec.c:650      BEQ +4
.org 0x7070
    LDI16 RP0,0x0000 ; ahn8_exec.c:651      LDI16 RP0,0
.org 0x7074
    OR R0,R1 ; ahn8_exec.c:652      OR R0,R1
.org 0x7076
    LDI16 RP0,0x0000 ; ahn8_exec.c:653      LDI16 RP0,0
.org 0x707A
    BEQ +2 ; ahn8_exec.c:654      BEQ +2
.org 0x707C
    INC16 RP0 ; ahn8_exec.c:655      INC16 RP0
.org 0x707E
    JR +4 ; ahn8_exec.c:656      JR L_94
.org 0x7080
    LDI16 RP0,0x0000 ; ahn8_exec.c:658      LDI16 RP0,0
.org 0x7084
    OR R0,R1 ; ahn8_exec.c:660      OR R0,R1
.org 0x7086
    BEQ +43 ; ahn8_exec.c:661      BEQ L_91
.org 0x7088
    LDI16 RP0,0x9075 ; ahn8_exec.c:663      LDI16 RP0,g_chunk_0
.org 0x708C
    LDI16 RP1,0x0007 ; ahn8_exec.c:664      LDI16 RP1,0x0007
.org 0x7090
    ADD16 RP0,RP1 ; ahn8_exec.c:665      ADD16 RP0,RP1
.org 0x7092
    LDX R0,[RP0] ; ahn8_exec.c:666      LDX R0,[RP0]
.org 0x7094
    LDI R1,0x00 ; ahn8_exec.c:667      LDI R1,0
.org 0x7097
    LDI16 RP1,0x0001 ; ahn8_exec.c:668      LDI16 RP1,0x0001
.org 0x709B
    CMP16 RP0,RP1 ; ahn8_exec.c:669      CMP16 RP0,RP1
.org 0x709D
    LDI16 RP0,0x0001 ; ahn8_exec.c:670      LDI16 RP0,1
.org 0x70A1
    BGE +4 ; ahn8_exec.c:671      BGE +4
.org 0x70A3
    LDI16 RP0,0x0000 ; ahn8_exec.c:672      LDI16 RP0,0
.org 0x70A7
    OR R0,R1 ; ahn8_exec.c:673      OR R0,R1
.org 0x70A9
    LDI16 RP0,0x0000 ; ahn8_exec.c:674      LDI16 RP0,0
.org 0x70AD
    BEQ +2 ; ahn8_exec.c:675      BEQ +2
.org 0x70AF
    INC16 RP0 ; ahn8_exec.c:676      INC16 RP0
.org 0x70B1
    JR +4 ; ahn8_exec.c:677      JR L_92
.org 0x70B3
    LDI16 RP0,0x0000 ; ahn8_exec.c:679      LDI16 RP0,0
.org 0x70B7
    OR R0,R1 ; ahn8_exec.c:681      OR R0,R1
.org 0x70B9
    BEQ +43 ; ahn8_exec.c:682      BEQ L_89
.org 0x70BB
    LDI16 RP0,0x9075 ; ahn8_exec.c:684      LDI16 RP0,g_chunk_0
.org 0x70BF
    LDI16 RP1,0x0007 ; ahn8_exec.c:685      LDI16 RP1,0x0007
.org 0x70C3
    ADD16 RP0,RP1 ; ahn8_exec.c:686      ADD16 RP0,RP1
.org 0x70C5
    LDX R0,[RP0] ; ahn8_exec.c:687      LDX R0,[RP0]
.org 0x70C7
    LDI R1,0x00 ; ahn8_exec.c:688      LDI R1,0
.org 0x70CA
    LDI16 RP1,0x0020 ; ahn8_exec.c:689      LDI16 RP1,0x0020
.org 0x70CE
    CMP16 RP0,RP1 ; ahn8_exec.c:690      CMP16 RP0,RP1
.org 0x70D0
    LDI16 RP0,0x0001 ; ahn8_exec.c:691      LDI16 RP0,1
.org 0x70D4
    BLE +4 ; ahn8_exec.c:692      BLE +4
.org 0x70D6
    LDI16 RP0,0x0000 ; ahn8_exec.c:693      LDI16 RP0,0
.org 0x70DA
    OR R0,R1 ; ahn8_exec.c:694      OR R0,R1
.org 0x70DC
    LDI16 RP0,0x0000 ; ahn8_exec.c:695      LDI16 RP0,0
.org 0x70E0
    BEQ +2 ; ahn8_exec.c:696      BEQ +2
.org 0x70E2
    INC16 RP0 ; ahn8_exec.c:697      INC16 RP0
.org 0x70E4
    JR +4 ; ahn8_exec.c:698      JR L_90
.org 0x70E6
    LDI16 RP0,0x0000 ; ahn8_exec.c:700      LDI16 RP0,0
.org 0x70EA
    OR R0,R1 ; ahn8_exec.c:702      OR R0,R1
.org 0x70EC
    BEQ +31 ; ahn8_exec.c:703      BEQ L_87
.org 0x70EE
    CALL 0x0F88 ; ahn8_exec.c:705      CALL c_61686E385F62696F735F76657273696F6E
.org 0x70F1
    LDI16 RP1,0x0103 ; ahn8_exec.c:706      LDI16 RP1,0x0103
.org 0x70F5
    CMP16 RP0,RP1 ; ahn8_exec.c:707      CMP16 RP0,RP1
.org 0x70F7
    LDI16 RP0,0x0001 ; ahn8_exec.c:708      LDI16 RP0,1
.org 0x70FB
    BHS +4 ; ahn8_exec.c:709      BHS +4
.org 0x70FD
    LDI16 RP0,0x0000 ; ahn8_exec.c:710      LDI16 RP0,0
.org 0x7101
    OR R0,R1 ; ahn8_exec.c:711      OR R0,R1
.org 0x7103
    LDI16 RP0,0x0000 ; ahn8_exec.c:712      LDI16 RP0,0
.org 0x7107
    BEQ +2 ; ahn8_exec.c:713      BEQ +2
.org 0x7109
    INC16 RP0 ; ahn8_exec.c:714      INC16 RP0
.org 0x710B
    JR +4 ; ahn8_exec.c:715      JR L_88
.org 0x710D
    LDI16 RP0,0x0000 ; ahn8_exec.c:717      LDI16 RP0,0
.org 0x7111
    OR R0,R1 ; ahn8_exec.c:719      OR R0,R1
.org 0x7113
    BEQ +49 ; ahn8_exec.c:720      BEQ L_85
.org 0x7115
    LDI16 RP0,0x9075 ; ahn8_exec.c:723      LDI16 RP0,g_chunk_0
.org 0x7119
    LDI16 RP1,0x0007 ; ahn8_exec.c:724      LDI16 RP1,0x0007
.org 0x711D
    ADD16 RP0,RP1 ; ahn8_exec.c:725      ADD16 RP0,RP1
.org 0x711F
    LDX R0,[RP0] ; ahn8_exec.c:726      LDX R0,[RP0]
.org 0x7121
    LDI R1,0x00 ; ahn8_exec.c:727      LDI R1,0
.org 0x7124
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:728      STXI16 [RP3+8],RP0
.org 0x7127
    CALL 0x0F8B ; ahn8_exec.c:730      CALL c_61686E385F62616E6B5F636F756E74
.org 0x712A
    PUSH16 RP0 ; ahn8_exec.c:731      PUSH16 RP0
.org 0x712C
    LDI16 RP0,0x0070 ; ahn8_exec.c:732      LDI16 RP0,0x0070
.org 0x7130
    LDXI16 RP1,[RP3+8] ; ahn8_exec.c:733      LDXI16 RP1,[RP3+8]
.org 0x7133
    ADD16 RP0,RP1 ; ahn8_exec.c:734      ADD16 RP0,RP1
.org 0x7135
    MOV16 RP1,RP0 ; ahn8_exec.c:735      MOV16 RP1,RP0
.org 0x7137
    POP16 RP0 ; ahn8_exec.c:736      POP16 RP0
.org 0x7139
    CMP16 RP0,RP1 ; ahn8_exec.c:737      CMP16 RP0,RP1
.org 0x713B
    BHS +7 ; ahn8_exec.c:738      BHS L_98
.org 0x713D
    LDI16 RP0,0x0105 ; ahn8_exec.c:740      LDI16 RP0,0x0105
.org 0x7141
    JMP 0x7394 ; ahn8_exec.c:741      JMP L_56
.org 0x7144
    JR +7 ; ahn8_exec.c:744      JR L_86
.org 0x7146
    LDI16 RP0,0x0105 ; ahn8_exec.c:747      LDI16 RP0,0x0105
.org 0x714A
    JMP 0x7394 ; ahn8_exec.c:748      JMP L_56
.org 0x714D
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:752      LDXI16 RP0,[RP3+2]
.org 0x7150
    PUSH16 RP0 ; ahn8_exec.c:753      PUSH16 RP0
.org 0x7152
    LDI16 RP0,0x0008 ; ahn8_exec.c:754      LDI16 RP0,0x0008
.org 0x7156
    PUSH16 RP0 ; ahn8_exec.c:755      PUSH16 RP0
.org 0x7158
    CALL 0x6C4B ; ahn8_exec.c:756      CALL fn_hword_55
.org 0x715B
    ADJSP +2 ; ahn8_exec.c:757      ADJSP +2
.org 0x715D
    POP16 RP1 ; ahn8_exec.c:758      POP16 RP1
.org 0x715F
    STX16 [RP1],RP0 ; ahn8_exec.c:759      STX16 [RP1],RP0
.org 0x7161
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:760      LDXI16 RP0,[RP3+4]
.org 0x7164
    PUSH16 RP0 ; ahn8_exec.c:761      PUSH16 RP0
.org 0x7166
    LDI16 RP0,0x000C ; ahn8_exec.c:762      LDI16 RP0,0x000C
.org 0x716A
    PUSH16 RP0 ; ahn8_exec.c:763      PUSH16 RP0
.org 0x716C
    CALL 0x6C4B ; ahn8_exec.c:764      CALL fn_hword_55
.org 0x716F
    ADJSP +2 ; ahn8_exec.c:765      ADJSP +2
.org 0x7171
    POP16 RP1 ; ahn8_exec.c:766      POP16 RP1
.org 0x7173
    STX16 [RP1],RP0 ; ahn8_exec.c:767      STX16 [RP1],RP0
.org 0x7175
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:769      LDXI16 RP0,[RP3+2]
.org 0x7178
    LDX16 RP0,[RP0] ; ahn8_exec.c:770      LDX16 RP0,[RP0]
.org 0x717A
    MOV16 RP2,RP0 ; ahn8_exec.c:771      MOV16 RP2,RP0
.org 0x717C
    LDI16 RP0,0x0010 ; ahn8_exec.c:772      LDI16 RP0,16
.org 0x7180
    ADD16 RP0,RP3 ; ahn8_exec.c:773      ADD16 RP0,RP3
.org 0x7182
    STX16 [RP0],RP2 ; ahn8_exec.c:774      STX16 [RP0],RP2
.org 0x7184
    LDI16 RP1,0x0000 ; ahn8_exec.c:775      LDI16 RP1,0
.org 0x7188
    STXI16 [RP0+2],RP1 ; ahn8_exec.c:776      STXI16 [RP0+2],RP1
.org 0x718B
    LDI16 RP2,0x0010 ; ahn8_exec.c:777      LDI16 RP2,16
.org 0x718F
    LDXI16 RP1,[RP0+0] ; ahn8_exec.c:778      LDXI16 RP1,[RP0+0]
.org 0x7192
    ADD16 RP1,RP2 ; ahn8_exec.c:779      ADD16 RP1,RP2
.org 0x7194
    STXI16 [RP0+0],RP1 ; ahn8_exec.c:780      STXI16 [RP0+0],RP1
.org 0x7197
    LDI16 RP2,0x0000 ; ahn8_exec.c:781      LDI16 RP2,0
.org 0x719B
    LDXI16 RP1,[RP0+2] ; ahn8_exec.c:782      LDXI16 RP1,[RP0+2]
.org 0x719E
    ADC16 RP1,RP2 ; ahn8_exec.c:783      ADC16 RP1,RP2
.org 0x71A0
    STXI16 [RP0+2],RP1 ; ahn8_exec.c:784      STXI16 [RP0+2],RP1
.org 0x71A3
    PUSH16 RP0 ; ahn8_exec.c:785      PUSH16 RP0
.org 0x71A5
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:786      LDXI16 RP0,[RP3+8]
.org 0x71A8
    MOV16 RP2,RP0 ; ahn8_exec.c:787      MOV16 RP2,RP0
.org 0x71AA
    LDI16 RP0,0x0014 ; ahn8_exec.c:788      LDI16 RP0,20
.org 0x71AE
    ADD16 RP0,RP3 ; ahn8_exec.c:789      ADD16 RP0,RP3
.org 0x71B0
    STX16 [RP0],RP2 ; ahn8_exec.c:790      STX16 [RP0],RP2
.org 0x71B2
    LDI16 RP1,0x0000 ; ahn8_exec.c:791      LDI16 RP1,0
.org 0x71B6
    STXI16 [RP0+2],RP1 ; ahn8_exec.c:792      STXI16 [RP0+2],RP1
.org 0x71B9
    PUSH16 RP0 ; ahn8_exec.c:793      PUSH16 RP0
.org 0x71BB
    LDI16 RP0,0x1002 ; ahn8_exec.c:794      LDI16 RP0,0x1002
.org 0x71BF
    MOV16 RP2,RP0 ; ahn8_exec.c:795      MOV16 RP2,RP0
.org 0x71C1
    LDI16 RP0,0x0018 ; ahn8_exec.c:796      LDI16 RP0,24
.org 0x71C5
    ADD16 RP0,RP3 ; ahn8_exec.c:797      ADD16 RP0,RP3
.org 0x71C7
    STX16 [RP0],RP2 ; ahn8_exec.c:798      STX16 [RP0],RP2
.org 0x71C9
    LDI16 RP1,0x0000 ; ahn8_exec.c:799      LDI16 RP1,0
.org 0x71CD
    TEST R5,R5 ; ahn8_exec.c:800      TEST R5,R5
.org 0x71CF
    BPL +4 ; ahn8_exec.c:801      BPL +4
.org 0x71D1
    LDI16 RP1,0xFFFF ; ahn8_exec.c:802      LDI16 RP1,65535
.org 0x71D5
    STXI16 [RP0+2],RP1 ; ahn8_exec.c:803      STXI16 [RP0+2],RP1
.org 0x71D8
    MOV16 RP1,RP0 ; ahn8_exec.c:804      MOV16 RP1,RP0
.org 0x71DA
    POP16 RP0 ; ahn8_exec.c:805      POP16 RP0
.org 0x71DC
    PUSH16 RP0 ; ahn8_exec.c:806      PUSH16 RP0
.org 0x71DE
    PUSH16 RP0 ; ahn8_exec.c:807      PUSH16 RP0
.org 0x71E0
    PUSH16 RP1 ; ahn8_exec.c:808      PUSH16 RP1
.org 0x71E2
    LDI16 RP0,0x0004 ; ahn8_exec.c:809      LDI16 RP0,4
.org 0x71E6
    PUSH16 RP0 ; ahn8_exec.c:810      PUSH16 RP0
.org 0x71E8
    CALL 0x740F ; ahn8_exec.c:811      CALL c_5F5F61686E385F776D756C
.org 0x71EB
    ADJSP +6 ; ahn8_exec.c:812      ADJSP +6
.org 0x71ED
    POP16 RP0 ; ahn8_exec.c:813      POP16 RP0
.org 0x71EF
    MOV16 RP1,RP0 ; ahn8_exec.c:814      MOV16 RP1,RP0
.org 0x71F1
    POP16 RP0 ; ahn8_exec.c:815      POP16 RP0
.org 0x71F3
    PUSH16 RP3 ; ahn8_exec.c:816      PUSH16 RP3
.org 0x71F5
    LDXI16 RP2,[RP0+0] ; ahn8_exec.c:817      LDXI16 RP2,[RP0+0]
.org 0x71F8
    LDXI16 RP3,[RP1+0] ; ahn8_exec.c:818      LDXI16 RP3,[RP1+0]
.org 0x71FB
    ADD16 RP2,RP3 ; ahn8_exec.c:819      ADD16 RP2,RP3
.org 0x71FD
    STXI16 [RP0+0],RP2 ; ahn8_exec.c:820      STXI16 [RP0+0],RP2
.org 0x7200
    LDXI16 RP2,[RP0+2] ; ahn8_exec.c:821      LDXI16 RP2,[RP0+2]
.org 0x7203
    LDXI16 RP3,[RP1+2] ; ahn8_exec.c:822      LDXI16 RP3,[RP1+2]
.org 0x7206
    ADC16 RP2,RP3 ; ahn8_exec.c:823      ADC16 RP2,RP3
.org 0x7208
    STXI16 [RP0+2],RP2 ; ahn8_exec.c:824      STXI16 [RP0+2],RP2
.org 0x720B
    POP16 RP3 ; ahn8_exec.c:825      POP16 RP3
.org 0x720D
    LDI16 RP1,0x000C ; ahn8_exec.c:826      LDI16 RP1,12
.org 0x7211
    ADD16 RP1,RP3 ; ahn8_exec.c:827      ADD16 RP1,RP3
.org 0x7213
    CALL 0x739E ; ahn8_exec.c:828      CALL __os_copy4
.org 0x7216
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:830      LDXI16 RP0,[RP3+2]
.org 0x7219
    LDX16 RP0,[RP0] ; ahn8_exec.c:831      LDX16 RP0,[RP0]
.org 0x721B
    OR R0,R1 ; ahn8_exec.c:832      OR R0,R1
.org 0x721D
    LDI16 RP0,0x0000 ; ahn8_exec.c:833      LDI16 RP0,0
.org 0x7221
    BNE +2 ; ahn8_exec.c:834      BNE +2
.org 0x7223
    INC16 RP0 ; ahn8_exec.c:835      INC16 RP0
.org 0x7225
    OR R0,R1 ; ahn8_exec.c:836      OR R0,R1
.org 0x7227
    BNE +33 ; ahn8_exec.c:837      BNE L_106
.org 0x7229
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:839      LDXI16 RP0,[RP3+2]
.org 0x722C
    LDX16 RP0,[RP0] ; ahn8_exec.c:840      LDX16 RP0,[RP0]
.org 0x722E
    LDI16 RP1,0x7000 ; ahn8_exec.c:841      LDI16 RP1,0x7000
.org 0x7232
    CMP16 RP0,RP1 ; ahn8_exec.c:842      CMP16 RP0,RP1
.org 0x7234
    LDI16 RP0,0x0001 ; ahn8_exec.c:843      LDI16 RP0,1
.org 0x7238
    BHI +4 ; ahn8_exec.c:844      BHI +4
.org 0x723A
    LDI16 RP0,0x0000 ; ahn8_exec.c:845      LDI16 RP0,0
.org 0x723E
    OR R0,R1 ; ahn8_exec.c:846      OR R0,R1
.org 0x7240
    LDI16 RP0,0x0000 ; ahn8_exec.c:847      LDI16 RP0,0
.org 0x7244
    BEQ +2 ; ahn8_exec.c:848      BEQ +2
.org 0x7246
    INC16 RP0 ; ahn8_exec.c:849      INC16 RP0
.org 0x7248
    JR +4 ; ahn8_exec.c:850      JR L_107
.org 0x724A
    LDI16 RP0,0x0001 ; ahn8_exec.c:852      LDI16 RP0,1
.org 0x724E
    OR R0,R1 ; ahn8_exec.c:854      OR R0,R1
.org 0x7250
    BNE +60 ; ahn8_exec.c:855      BNE L_104
.org 0x7252
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:857      LDXI16 RP0,[RP3+0]
.org 0x7255
    LDI16 RP1,0x0012 ; ahn8_exec.c:858      LDI16 RP1,18
.org 0x7259
    ADD16 RP0,RP1 ; ahn8_exec.c:859      ADD16 RP0,RP1
.org 0x725B
    LDX16 RP0,[RP0] ; ahn8_exec.c:860      LDX16 RP0,[RP0]
.org 0x725D
    PUSH16 RP0 ; ahn8_exec.c:861      PUSH16 RP0
.org 0x725F
    LDI16 RP0,0x000C ; ahn8_exec.c:862      LDI16 RP0,12
.org 0x7263
    ADD16 RP0,RP3 ; ahn8_exec.c:863      ADD16 RP0,RP3
.org 0x7265
    LDI16 RP1,0x0010 ; ahn8_exec.c:864      LDI16 RP1,16
.org 0x7269
    ADD16 RP1,RP3 ; ahn8_exec.c:865      ADD16 RP1,RP3
.org 0x726B
    CALL 0x739E ; ahn8_exec.c:866      CALL __os_copy4
.org 0x726E
    MOV16 RP0,RP1 ; ahn8_exec.c:867      MOV16 RP0,RP1
.org 0x7270
    LDX16 RP0,[RP0] ; ahn8_exec.c:868      LDX16 RP0,[RP0]
.org 0x7272
    MOV16 RP1,RP0 ; ahn8_exec.c:869      MOV16 RP1,RP0
.org 0x7274
    POP16 RP0 ; ahn8_exec.c:870      POP16 RP0
.org 0x7276
    CMP16 RP0,RP1 ; ahn8_exec.c:871      CMP16 RP0,RP1
.org 0x7278
    LDI16 RP0,0x0001 ; ahn8_exec.c:872      LDI16 RP0,1
.org 0x727C
    BNE +4 ; ahn8_exec.c:873      BNE +4
.org 0x727E
    LDI16 RP0,0x0000 ; ahn8_exec.c:874      LDI16 RP0,0
.org 0x7282
    OR R0,R1 ; ahn8_exec.c:875      OR R0,R1
.org 0x7284
    LDI16 RP0,0x0000 ; ahn8_exec.c:876      LDI16 RP0,0
.org 0x7288
    BEQ +2 ; ahn8_exec.c:877      BEQ +2
.org 0x728A
    INC16 RP0 ; ahn8_exec.c:878      INC16 RP0
.org 0x728C
    JR +4 ; ahn8_exec.c:879      JR L_105
.org 0x728E
    LDI16 RP0,0x0001 ; ahn8_exec.c:881      LDI16 RP0,1
.org 0x7292
    OR R0,R1 ; ahn8_exec.c:883      OR R0,R1
.org 0x7294
    BNE +81 ; ahn8_exec.c:884      BNE L_102
.org 0x7296
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:886      LDXI16 RP0,[RP3+0]
.org 0x7299
    LDI16 RP1,0x0014 ; ahn8_exec.c:887      LDI16 RP1,20
.org 0x729D
    ADD16 RP0,RP1 ; ahn8_exec.c:888      ADD16 RP0,RP1
.org 0x729F
    LDX16 RP0,[RP0] ; ahn8_exec.c:889      LDX16 RP0,[RP0]
.org 0x72A1
    PUSH16 RP0 ; ahn8_exec.c:890      PUSH16 RP0
.org 0x72A3
    LDI16 RP0,0x000C ; ahn8_exec.c:891      LDI16 RP0,12
.org 0x72A7
    ADD16 RP0,RP3 ; ahn8_exec.c:892      ADD16 RP0,RP3
.org 0x72A9
    LDI16 RP1,0x0014 ; ahn8_exec.c:893      LDI16 RP1,20
.org 0x72AD
    ADD16 RP1,RP3 ; ahn8_exec.c:894      ADD16 RP1,RP3
.org 0x72AF
    CALL 0x739E ; ahn8_exec.c:895      CALL __os_copy4
.org 0x72B2
    MOV16 RP0,RP1 ; ahn8_exec.c:896      MOV16 RP0,RP1
.org 0x72B4
    LDI R5,0x00 ; ahn8_exec.c:897      LDI R5,0
.org 0x72B7
    LDXI R4,[RP0+2] ; ahn8_exec.c:898      LDXI R4,[RP0+2]
.org 0x72BA
    STXI [RP0+0],R4 ; ahn8_exec.c:899      STXI [RP0+0],R4
.org 0x72BD
    LDXI R4,[RP0+3] ; ahn8_exec.c:900      LDXI R4,[RP0+3]
.org 0x72C0
    STXI [RP0+1],R4 ; ahn8_exec.c:901      STXI [RP0+1],R4
.org 0x72C3
    STXI [RP0+2],R5 ; ahn8_exec.c:902      STXI [RP0+2],R5
.org 0x72C6
    STXI [RP0+3],R5 ; ahn8_exec.c:903      STXI [RP0+3],R5
.org 0x72C9
    LDX16 RP0,[RP0] ; ahn8_exec.c:904      LDX16 RP0,[RP0]
.org 0x72CB
    MOV16 RP1,RP0 ; ahn8_exec.c:905      MOV16 RP1,RP0
.org 0x72CD
    POP16 RP0 ; ahn8_exec.c:906      POP16 RP0
.org 0x72CF
    CMP16 RP0,RP1 ; ahn8_exec.c:907      CMP16 RP0,RP1
.org 0x72D1
    LDI16 RP0,0x0001 ; ahn8_exec.c:908      LDI16 RP0,1
.org 0x72D5
    BNE +4 ; ahn8_exec.c:909      BNE +4
.org 0x72D7
    LDI16 RP0,0x0000 ; ahn8_exec.c:910      LDI16 RP0,0
.org 0x72DB
    OR R0,R1 ; ahn8_exec.c:911      OR R0,R1
.org 0x72DD
    LDI16 RP0,0x0000 ; ahn8_exec.c:912      LDI16 RP0,0
.org 0x72E1
    BEQ +2 ; ahn8_exec.c:913      BEQ +2
.org 0x72E3
    INC16 RP0 ; ahn8_exec.c:914      INC16 RP0
.org 0x72E5
    JR +4 ; ahn8_exec.c:915      JR L_103
.org 0x72E7
    LDI16 RP0,0x0001 ; ahn8_exec.c:917      LDI16 RP0,1
.org 0x72EB
    OR R0,R1 ; ahn8_exec.c:919      OR R0,R1
.org 0x72ED
    BEQ +7 ; ahn8_exec.c:920      BEQ L_100
.org 0x72EF
    LDI16 RP0,0x0105 ; ahn8_exec.c:922      LDI16 RP0,0x0105
.org 0x72F3
    JMP 0x7394 ; ahn8_exec.c:923      JMP L_56
.org 0x72F6
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:926      LDXI16 RP0,[RP3+2]
.org 0x72F9
    LDX16 RP0,[RP0] ; ahn8_exec.c:927      LDX16 RP0,[RP0]
.org 0x72FB
    PUSH16 RP0 ; ahn8_exec.c:928      PUSH16 RP0
.org 0x72FD
    LDI16 RP0,0x0000 ; ahn8_exec.c:929      LDI16 RP0,0x0000
.org 0x7301
    PUSH16 RP0 ; ahn8_exec.c:930      PUSH16 RP0
.org 0x7303
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:931      LDXI16 RP0,[RP3+4]
.org 0x7306
    LDX16 RP0,[RP0] ; ahn8_exec.c:932      LDX16 RP0,[RP0]
.org 0x7308
    PUSH16 RP0 ; ahn8_exec.c:933      PUSH16 RP0
.org 0x730A
    CALL 0x6D01 ; ahn8_exec.c:934      CALL fn_stage_58
.org 0x730D
    ADJSP +6 ; ahn8_exec.c:935      ADJSP +6
.org 0x730F
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:936      STXI16 [RP3+6],RP0
.org 0x7312
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:937      LDXI16 RP0,[RP3+6]
.org 0x7315
    OR R0,R1 ; ahn8_exec.c:938      OR R0,R1
.org 0x7317
    BEQ +6 ; ahn8_exec.c:939      BEQ L_108
.org 0x7319
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:941      LDXI16 RP0,[RP3+6]
.org 0x731C
    JMP 0x7394 ; ahn8_exec.c:942      JMP L_56
.org 0x731F
    LDI16 RP0,0x0000 ; ahn8_exec.c:945      LDI16 RP0,0x0000
.org 0x7323
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:946      STXI16 [RP3+10],RP0
.org 0x7326
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:948      LDXI16 RP0,[RP3+10]
.org 0x7329
    LDXI16 RP1,[RP3+8] ; ahn8_exec.c:949      LDXI16 RP1,[RP3+8]
.org 0x732C
    CMP16 RP0,RP1 ; ahn8_exec.c:950      CMP16 RP0,RP1
.org 0x732E
    BHS +90 ; ahn8_exec.c:951      BHS L_113
.org 0x7330
    LDI16 RP0,0x0002 ; ahn8_exec.c:954      LDI16 RP0,0x0002
.org 0x7334
    PUSH16 RP0 ; ahn8_exec.c:955      PUSH16 RP0
.org 0x7336
    CALL 0x6CA2 ; ahn8_exec.c:956      CALL fn_exact_57
.org 0x7339
    ADJSP +2 ; ahn8_exec.c:957      ADJSP +2
.org 0x733B
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:958      STXI16 [RP3+6],RP0
.org 0x733E
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:959      LDXI16 RP0,[RP3+6]
.org 0x7341
    OR R0,R1 ; ahn8_exec.c:960      OR R0,R1
.org 0x7343
    BEQ +5 ; ahn8_exec.c:961      BEQ L_115
.org 0x7345
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:963      LDXI16 RP0,[RP3+6]
.org 0x7348
    JR +74 ; ahn8_exec.c:964      JR L_56
.org 0x734A
    LDI16 RP0,0x1000 ; ahn8_exec.c:967      LDI16 RP0,0x1000
.org 0x734E
    PUSH16 RP0 ; ahn8_exec.c:968      PUSH16 RP0
.org 0x7350
    LDI16 RP0,0x0070 ; ahn8_exec.c:969      LDI16 RP0,0x0070
.org 0x7354
    LDXI16 RP1,[RP3+10] ; ahn8_exec.c:970      LDXI16 RP1,[RP3+10]
.org 0x7357
    ADD16 RP0,RP1 ; ahn8_exec.c:971      ADD16 RP0,RP1
.org 0x7359
    PUSH16 RP0 ; ahn8_exec.c:972      PUSH16 RP0
.org 0x735B
    LDI16 RP0,0x0000 ; ahn8_exec.c:973      LDI16 RP0,0x0000
.org 0x735F
    PUSH16 RP0 ; ahn8_exec.c:974      PUSH16 RP0
.org 0x7361
    CALL 0x6C4B ; ahn8_exec.c:975      CALL fn_hword_55
.org 0x7364
    ADJSP +2 ; ahn8_exec.c:976      ADJSP +2
.org 0x7366
    PUSH16 RP0 ; ahn8_exec.c:977      PUSH16 RP0
.org 0x7368
    CALL 0x6D01 ; ahn8_exec.c:978      CALL fn_stage_58
.org 0x736B
    ADJSP +6 ; ahn8_exec.c:979      ADJSP +6
.org 0x736D
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:980      STXI16 [RP3+6],RP0
.org 0x7370
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:981      LDXI16 RP0,[RP3+6]
.org 0x7373
    OR R0,R1 ; ahn8_exec.c:982      OR R0,R1
.org 0x7375
    BEQ +5 ; ahn8_exec.c:983      BEQ L_117
.org 0x7377
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:985      LDXI16 RP0,[RP3+6]
.org 0x737A
    JR +24 ; ahn8_exec.c:986      JR L_56
.org 0x737C
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:991      LDXI16 RP0,[RP3+10]
.org 0x737F
    MOV16 RP2,RP0 ; ahn8_exec.c:992      MOV16 RP2,RP0
.org 0x7381
    INC16 RP0 ; ahn8_exec.c:993      INC16 RP0
.org 0x7383
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:994      STXI16 [RP3+10],RP0
.org 0x7386
    MOV16 RP0,RP2 ; ahn8_exec.c:995      MOV16 RP0,RP2
.org 0x7388
    JR -100 ; ahn8_exec.c:996      JR L_111
.org 0x738A
    LDI16 RP0,0x0000 ; ahn8_exec.c:1000      LDI16 RP0,0x0000
.org 0x738E
    JR +4 ; ahn8_exec.c:1001      JR L_56
.org 0x7390
    LDI16 RP0,0x0000 ; ahn8_exec.c:1003      LDI16 RP0,0
.org 0x7394
    LDI16 RP1,0x001C ; ahn8_exec.c:1005      LDI16 RP1,28
.org 0x7398
    ADD16 RP3,RP1 ; ahn8_exec.c:1006      ADD16 RP3,RP1
.org 0x739A
    RET ; ahn8_exec.c:1007      RET
.org 0x739B
    HALT ; ahn8_exec.c:1009      HALT
.org 0x739C
    JR -3 ; ahn8_exec.c:1010      JR __frame_fault
.org 0x739E
    LDXI16 RP2,[RP0+0] ; ahn8_exec.c:1012      LDXI16 RP2,[RP0+0]
.org 0x73A1
    STXI16 [RP1+0],RP2 ; ahn8_exec.c:1013      STXI16 [RP1+0],RP2
.org 0x73A4
    LDXI16 RP2,[RP0+2] ; ahn8_exec.c:1014      LDXI16 RP2,[RP0+2]
.org 0x73A7
    STXI16 [RP1+2],RP2 ; ahn8_exec.c:1015      STXI16 [RP1+2],RP2
.org 0x73AA
    RET ; ahn8_exec.c:1016      RET
.org 0x73AB
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x73AD
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x73B0
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x73B3
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x73B6
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x73BA
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x73BC
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x73BE
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x73C0
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x73C2
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x73C4
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x73C6
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x73C8
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x73CA
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x73CC
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x73CD
    LDS16 RP0,[SP+8] ; ahn8_stage.asm:5      LDS16 RP0,[SP+8]
.org 0x73D0
    LDS16 RP1,[SP+6] ; ahn8_stage.asm:6      LDS16 RP1,[SP+6]
.org 0x73D3
    LDS16 RP2,[SP+4] ; ahn8_stage.asm:7      LDS16 RP2,[SP+4]
.org 0x73D6
    ADD16 RP2,RP0 ; ahn8_stage.asm:8      ADD16 RP2,RP0
.org 0x73D8
    PUSH16 RP3 ; ahn8_stage.asm:9      PUSH16 RP3
.org 0x73DA
    LDS16 RP3,[SP+4] ; ahn8_stage.asm:10      LDS16 RP3,[SP+4]
.org 0x73DD
    PUSH16 RP2 ; ahn8_stage.asm:11      PUSH16 RP2
.org 0x73DF
    LDX R4,[RP0] ; ahn8_stage.asm:13      LDX R4,[RP0]
.org 0x73E1
    STX [RP1],R4 ; ahn8_stage.asm:14      STX [RP1],R4
.org 0x73E3
    LDX R4,[RP1] ; ahn8_stage.asm:15      LDX R4,[RP1]
.org 0x73E5
    XOR R7,R4 ; ahn8_stage.asm:16      XOR R7,R4
.org 0x73E7
    LDI R5,0x08 ; ahn8_stage.asm:17      LDI R5,8
.org 0x73EA
    SHL R6 ; ahn8_stage.asm:19      SHL R6
.org 0x73EC
    RCL R7 ; ahn8_stage.asm:20      RCL R7
.org 0x73EE
    BCC +6 ; ahn8_stage.asm:21      BCC stage_no_xor
.org 0x73F0
    XORI R6,0x21 ; ahn8_stage.asm:22      XORI R6,0x21
.org 0x73F3
    XORI R7,0x10 ; ahn8_stage.asm:23      XORI R7,0x10
.org 0x73F6
    DEC R5 ; ahn8_stage.asm:25      DEC R5
.org 0x73F8
    BNE -16 ; ahn8_stage.asm:26      BNE stage_bit
.org 0x73FA
    INC16 RP0 ; ahn8_stage.asm:27      INC16 RP0
.org 0x73FC
    INC16 RP1 ; ahn8_stage.asm:28      INC16 RP1
.org 0x73FE
    LDS16 RP2,[SP+0] ; ahn8_stage.asm:29      LDS16 RP2,[SP+0]
.org 0x7401
    CMP16 RP0,RP2 ; ahn8_stage.asm:30      CMP16 RP0,RP2
.org 0x7403
    BNE -38 ; ahn8_stage.asm:31      BNE stage_byte
.org 0x7405
    ADJSP +2 ; ahn8_stage.asm:32      ADJSP 2
.org 0x7407
    MOV R0,R6 ; ahn8_stage.asm:33      MOV R0,R6
.org 0x7409
    MOV R1,R7 ; ahn8_stage.asm:34      MOV R1,R7
.org 0x740B
    POP16 RP3 ; ahn8_stage.asm:35      POP16 RP3
.org 0x740D
    RET ; ahn8_stage.asm:36      RET
.org 0x740E
    RET ; ahn8_wmul.c:6      RET
.org 0x740F
    LDI16 RP1,0x0018 ; ahn8_wmul.c:10      LDI16 RP1,24
.org 0x7413
    SUB16 RP3,RP1 ; ahn8_wmul.c:11      SUB16 RP3,RP1
.org 0x7415
    LDI16 RP1,0xA000 ; ahn8_wmul.c:12      LDI16 RP1,0xA000
.org 0x7419
    CMP16 RP3,RP1 ; ahn8_wmul.c:13      CMP16 RP3,RP1
.org 0x741B
    BHS +3 ; ahn8_wmul.c:14      BHS +3
.org 0x741D
    JMP 0x7566 ; ahn8_wmul.c:15      JMP __frame_fault
.org 0x7420
    LDS16 RP0,[SP+6] ; ahn8_wmul.c:16      LDS16 RP0,[SP+6]
.org 0x7423
    STXI16 [RP3+0],RP0 ; ahn8_wmul.c:17      STXI16 [RP3+0],RP0
.org 0x7426
    LDS16 RP0,[SP+4] ; ahn8_wmul.c:18      LDS16 RP0,[SP+4]
.org 0x7429
    STXI16 [RP3+2],RP0 ; ahn8_wmul.c:19      STXI16 [RP3+2],RP0
.org 0x742C
    LDS16 RP0,[SP+2] ; ahn8_wmul.c:20      LDS16 RP0,[SP+2]
.org 0x742F
    STXI16 [RP3+4],RP0 ; ahn8_wmul.c:21      STXI16 [RP3+4],RP0
.org 0x7432
    LDI16 RP0,0x0006 ; ahn8_wmul.c:24      LDI16 RP0,6
.org 0x7436
    ADD16 RP0,RP3 ; ahn8_wmul.c:25      ADD16 RP0,RP3
.org 0x7438
    LDI16 RP1,0x7582 ; ahn8_wmul.c:26      LDI16 RP1,init_0
.org 0x743C
    LDI16 RP2,0x0008 ; ahn8_wmul.c:27      LDI16 RP2,8
.org 0x7440
    PUSH16 RP3 ; ahn8_wmul.c:28      PUSH16 RP3
.org 0x7442
    LDX R6,[RP1] ; ahn8_wmul.c:30      LDX R6,[RP1]
.org 0x7444
    STX [RP0],R6 ; ahn8_wmul.c:31      STX [RP0],R6
.org 0x7446
    INC16 RP0 ; ahn8_wmul.c:32      INC16 RP0
.org 0x7448
    INC16 RP1 ; ahn8_wmul.c:33      INC16 RP1
.org 0x744A
    DEC16 RP2 ; ahn8_wmul.c:34      DEC16 RP2
.org 0x744C
    BNE -12 ; ahn8_wmul.c:35      BNE L_4
.org 0x744E
    POP16 RP3 ; ahn8_wmul.c:36      POP16 RP3
.org 0x7450
    LDI16 RP0,0x0000 ; ahn8_wmul.c:44      LDI16 RP0,0x0000
.org 0x7454
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:45      STXI16 [RP3+14],RP0
.org 0x7457
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:47      LDXI16 RP0,[RP3+14]
.org 0x745A
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:48      LDXI16 RP1,[RP3+4]
.org 0x745D
    CMP16 RP0,RP1 ; ahn8_wmul.c:49      CMP16 RP0,RP1
.org 0x745F
    BLO +3 ; ahn8_wmul.c:50      BLO +3
.org 0x7461
    JMP 0x751B ; ahn8_wmul.c:51      JMP L_14
.org 0x7464
    LDI16 RP0,0x0000 ; ahn8_wmul.c:53      LDI16 RP0,0x0000
.org 0x7468
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:54      STXI16 [RP3+20],RP0
.org 0x746B
    LDI16 RP0,0x0000 ; ahn8_wmul.c:56      LDI16 RP0,0x0000
.org 0x746F
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:57      STXI16 [RP3+16],RP0
.org 0x7472
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:59      LDXI16 RP0,[RP3+16]
.org 0x7475
    PUSH16 RP0 ; ahn8_wmul.c:60      PUSH16 RP0
.org 0x7477
    LDXI16 RP0,[RP3+4] ; ahn8_wmul.c:61      LDXI16 RP0,[RP3+4]
.org 0x747A
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:62      LDXI16 RP1,[RP3+14]
.org 0x747D
    SUB16 RP0,RP1 ; ahn8_wmul.c:63      SUB16 RP0,RP1
.org 0x747F
    MOV16 RP1,RP0 ; ahn8_wmul.c:64      MOV16 RP1,RP0
.org 0x7481
    POP16 RP0 ; ahn8_wmul.c:65      POP16 RP0
.org 0x7483
    CMP16 RP0,RP1 ; ahn8_wmul.c:66      CMP16 RP0,RP1
.org 0x7485
    BLO +3 ; ahn8_wmul.c:67      BLO +3
.org 0x7487
    JMP 0x750C ; ahn8_wmul.c:68      JMP L_19
.org 0x748A
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:70      LDXI16 RP0,[RP3+14]
.org 0x748D
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:71      LDXI16 RP1,[RP3+16]
.org 0x7490
    ADD16 RP0,RP1 ; ahn8_wmul.c:72      ADD16 RP0,RP1
.org 0x7492
    STXI16 [RP3+18],RP0 ; ahn8_wmul.c:73      STXI16 [RP3+18],RP0
.org 0x7495
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:75      LDXI16 RP0,[RP3+0]
.org 0x7498
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:76      LDXI16 RP1,[RP3+14]
.org 0x749B
    ADD16 RP0,RP1 ; ahn8_wmul.c:77      ADD16 RP0,RP1
.org 0x749D
    LDX R0,[RP0] ; ahn8_wmul.c:78      LDX R0,[RP0]
.org 0x749F
    LDI R1,0x00 ; ahn8_wmul.c:79      LDI R1,0
.org 0x74A2
    PUSH16 RP0 ; ahn8_wmul.c:80      PUSH16 RP0
.org 0x74A4
    LDXI16 RP0,[RP3+2] ; ahn8_wmul.c:81      LDXI16 RP0,[RP3+2]
.org 0x74A7
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:82      LDXI16 RP1,[RP3+16]
.org 0x74AA
    ADD16 RP0,RP1 ; ahn8_wmul.c:83      ADD16 RP0,RP1
.org 0x74AC
    LDX R0,[RP0] ; ahn8_wmul.c:84      LDX R0,[RP0]
.org 0x74AE
    LDI R1,0x00 ; ahn8_wmul.c:85      LDI R1,0
.org 0x74B1
    MOV16 RP1,RP0 ; ahn8_wmul.c:86      MOV16 RP1,RP0
.org 0x74B3
    POP16 RP0 ; ahn8_wmul.c:87      POP16 RP0
.org 0x74B5
    CALL 0x7569 ; ahn8_wmul.c:88      CALL __mul
.org 0x74B8
    PUSH16 RP0 ; ahn8_wmul.c:89      PUSH16 RP0
.org 0x74BA
    LDI16 RP0,0x0006 ; ahn8_wmul.c:90      LDI16 RP0,6
.org 0x74BE
    ADD16 RP0,RP3 ; ahn8_wmul.c:91      ADD16 RP0,RP3
.org 0x74C0
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:92      LDXI16 RP1,[RP3+18]
.org 0x74C3
    ADD16 RP0,RP1 ; ahn8_wmul.c:93      ADD16 RP0,RP1
.org 0x74C5
    LDX R0,[RP0] ; ahn8_wmul.c:94      LDX R0,[RP0]
.org 0x74C7
    LDI R1,0x00 ; ahn8_wmul.c:95      LDI R1,0
.org 0x74CA
    MOV16 RP1,RP0 ; ahn8_wmul.c:96      MOV16 RP1,RP0
.org 0x74CC
    POP16 RP0 ; ahn8_wmul.c:97      POP16 RP0
.org 0x74CE
    ADD16 RP0,RP1 ; ahn8_wmul.c:98      ADD16 RP0,RP1
.org 0x74D0
    LDXI16 RP1,[RP3+20] ; ahn8_wmul.c:99      LDXI16 RP1,[RP3+20]
.org 0x74D3
    ADD16 RP0,RP1 ; ahn8_wmul.c:100      ADD16 RP0,RP1
.org 0x74D5
    STXI16 [RP3+22],RP0 ; ahn8_wmul.c:101      STXI16 [RP3+22],RP0
.org 0x74D8
    LDI16 RP0,0x0006 ; ahn8_wmul.c:103      LDI16 RP0,6
.org 0x74DC
    ADD16 RP0,RP3 ; ahn8_wmul.c:104      ADD16 RP0,RP3
.org 0x74DE
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:105      LDXI16 RP1,[RP3+18]
.org 0x74E1
    ADD16 RP0,RP1 ; ahn8_wmul.c:106      ADD16 RP0,RP1
.org 0x74E3
    PUSH16 RP0 ; ahn8_wmul.c:107      PUSH16 RP0
.org 0x74E5
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:108      LDXI16 RP0,[RP3+22]
.org 0x74E8
    LDI R1,0x00 ; ahn8_wmul.c:109      LDI R1,0
.org 0x74EB
    LDI R1,0x00 ; ahn8_wmul.c:110      LDI R1,0
.org 0x74EE
    POP16 RP1 ; ahn8_wmul.c:111      POP16 RP1
.org 0x74F0
    STX [RP1],R0 ; ahn8_wmul.c:112      STX [RP1],R0
.org 0x74F2
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:114      LDXI16 RP0,[RP3+22]
.org 0x74F5
    MOV R0,R1 ; ahn8_wmul.c:115      MOV R0,R1
.org 0x74F7
    LDI R1,0x00 ; ahn8_wmul.c:116      LDI R1,0
.org 0x74FA
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:117      STXI16 [RP3+20],RP0
.org 0x74FD
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:121      LDXI16 RP0,[RP3+16]
.org 0x7500
    MOV16 RP2,RP0 ; ahn8_wmul.c:122      MOV16 RP2,RP0
.org 0x7502
    INC16 RP0 ; ahn8_wmul.c:123      INC16 RP0
.org 0x7504
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:124      STXI16 [RP3+16],RP0
.org 0x7507
    MOV16 RP0,RP2 ; ahn8_wmul.c:125      MOV16 RP0,RP2
.org 0x7509
    JMP 0x7472 ; ahn8_wmul.c:126      JMP L_17
.org 0x750C
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:132      LDXI16 RP0,[RP3+14]
.org 0x750F
    MOV16 RP2,RP0 ; ahn8_wmul.c:133      MOV16 RP2,RP0
.org 0x7511
    INC16 RP0 ; ahn8_wmul.c:134      INC16 RP0
.org 0x7513
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:135      STXI16 [RP3+14],RP0
.org 0x7516
    MOV16 RP0,RP2 ; ahn8_wmul.c:136      MOV16 RP0,RP2
.org 0x7518
    JMP 0x7457 ; ahn8_wmul.c:137      JMP L_12
.org 0x751B
    LDI16 RP0,0x0000 ; ahn8_wmul.c:141      LDI16 RP0,0x0000
.org 0x751F
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:142      STXI16 [RP3+14],RP0
.org 0x7522
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:144      LDXI16 RP0,[RP3+14]
.org 0x7525
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:145      LDXI16 RP1,[RP3+4]
.org 0x7528
    CMP16 RP0,RP1 ; ahn8_wmul.c:146      CMP16 RP0,RP1
.org 0x752A
    BHS +47 ; ahn8_wmul.c:147      BHS L_24
.org 0x752C
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:149      LDXI16 RP0,[RP3+0]
.org 0x752F
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:150      LDXI16 RP1,[RP3+14]
.org 0x7532
    ADD16 RP0,RP1 ; ahn8_wmul.c:151      ADD16 RP0,RP1
.org 0x7534
    PUSH16 RP0 ; ahn8_wmul.c:152      PUSH16 RP0
.org 0x7536
    LDI16 RP0,0x0006 ; ahn8_wmul.c:153      LDI16 RP0,6
.org 0x753A
    ADD16 RP0,RP3 ; ahn8_wmul.c:154      ADD16 RP0,RP3
.org 0x753C
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:155      LDXI16 RP1,[RP3+14]
.org 0x753F
    ADD16 RP0,RP1 ; ahn8_wmul.c:156      ADD16 RP0,RP1
.org 0x7541
    LDX R0,[RP0] ; ahn8_wmul.c:157      LDX R0,[RP0]
.org 0x7543
    LDI R1,0x00 ; ahn8_wmul.c:158      LDI R1,0
.org 0x7546
    LDI R1,0x00 ; ahn8_wmul.c:159      LDI R1,0
.org 0x7549
    POP16 RP1 ; ahn8_wmul.c:160      POP16 RP1
.org 0x754B
    STX [RP1],R0 ; ahn8_wmul.c:161      STX [RP1],R0
.org 0x754D
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:163      LDXI16 RP0,[RP3+14]
.org 0x7550
    MOV16 RP2,RP0 ; ahn8_wmul.c:164      MOV16 RP2,RP0
.org 0x7552
    INC16 RP0 ; ahn8_wmul.c:165      INC16 RP0
.org 0x7554
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:166      STXI16 [RP3+14],RP0
.org 0x7557
    MOV16 RP0,RP2 ; ahn8_wmul.c:167      MOV16 RP0,RP2
.org 0x7559
    JR -57 ; ahn8_wmul.c:168      JR L_22
.org 0x755B
    LDI16 RP0,0x0000 ; ahn8_wmul.c:172      LDI16 RP0,0
.org 0x755F
    LDI16 RP1,0x0018 ; ahn8_wmul.c:174      LDI16 RP1,24
.org 0x7563
    ADD16 RP3,RP1 ; ahn8_wmul.c:175      ADD16 RP3,RP1
.org 0x7565
    RET ; ahn8_wmul.c:176      RET
.org 0x7566
    HALT ; ahn8_wmul.c:178      HALT
.org 0x7567
    JR -3 ; ahn8_wmul.c:179      JR __frame_fault
.org 0x7569
    LDI16 RP2,0x0000 ; ahn8_wmul.c:182      LDI16 RP2,0
.org 0x756D
    SHR R3 ; ahn8_wmul.c:184      SHR R3
.org 0x756F
    RCR R2 ; ahn8_wmul.c:185      RCR R2
.org 0x7571
    BCC +2 ; ahn8_wmul.c:186      BCC __mul_next
.org 0x7573
    ADD16 RP2,RP0 ; ahn8_wmul.c:187      ADD16 RP2,RP0
.org 0x7575
    ADD16 RP0,RP0 ; ahn8_wmul.c:189      ADD16 RP0,RP0
.org 0x7577
    TEST R3,R3 ; ahn8_wmul.c:190      TEST R3,R3
.org 0x7579
    BNE -14 ; ahn8_wmul.c:191      BNE __mul_loop
.org 0x757B
    TEST R2,R2 ; ahn8_wmul.c:192      TEST R2,R2
.org 0x757D
    BNE -18 ; ahn8_wmul.c:193      BNE __mul_loop
.org 0x757F
    MOV16 RP0,RP2 ; ahn8_wmul.c:194      MOV16 RP0,RP2
.org 0x7581
    RET ; ahn8_wmul.c:195      RET
.org 0x7582
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
