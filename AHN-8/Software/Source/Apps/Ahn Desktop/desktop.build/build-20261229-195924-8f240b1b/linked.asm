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
    CALL 0x107E ; CALL 4222
.org 0x1060
    CALL 0x1214 ; CALL 4628
.org 0x1063
    CALL 0x1634 ; CALL 5684
.org 0x1066
    CALL 0x16F9 ; CALL 5881
.org 0x1069
    CALL 0x19A4 ; CALL 6564
.org 0x106C
    CALL 0x236B ; CALL 9067
.org 0x106F
    CALL 0x2996 ; CALL 10646
.org 0x1072
    CALL 0x43EA ; CALL 17386
.org 0x1075
    CALL 0x6B25 ; CALL 27429
.org 0x1078
    CALL 0x16FA ; CALL 5882
.org 0x107B
    JMP 0x0208 ; JMP 0x0208
.org 0x107E
    RET ; browser.c:67      RET
.org 0x107F
    LDI16 RP1,0x0008 ; browser.c:71      LDI16 RP1,8
.org 0x1083
    SUB16 RP3,RP1 ; browser.c:72      SUB16 RP3,RP1
.org 0x1085
    LDI16 RP1,0xA000 ; browser.c:73      LDI16 RP1,0xA000
.org 0x1089
    CMP16 RP3,RP1 ; browser.c:74      CMP16 RP3,RP1
.org 0x108B
    BHS +3 ; browser.c:75      BHS +3
.org 0x108D
    JMP 0x11EE ; browser.c:76      JMP __frame_fault
.org 0x1090
    LDI16 RP0,0x0000 ; browser.c:79      LDI16 RP0,0x0000
.org 0x1094
    LDI R1,0x00 ; browser.c:80      LDI R1,0
.org 0x1097
    ST [0x8177],R0 ; browser.c:81      ST [c_636F6E6669726D5F64656C657465+0],R0
.org 0x109B
    LDI R1,0x00 ; browser.c:82      LDI R1,0
.org 0x109E
    ST [0x8175],R0 ; browser.c:83      ST [c_656469745F6D6F6465+0],R0
.org 0x10A2
    LDI16 RP0,0x120A ; browser.c:84      LDI16 RP0,str_0
.org 0x10A6
    PUSH16 RP0 ; browser.c:85      PUSH16 RP0
.org 0x10A8
    CALL 0x10B8 ; browser.c:86      CALL c_62726F777365725F737461747573
.org 0x10AB
    ADJSP +2 ; browser.c:87      ADJSP +2
.org 0x10AD
    LDI16 RP0,0x0000 ; browser.c:89      LDI16 RP0,0
.org 0x10B1
    LDI16 RP1,0x0008 ; browser.c:91      LDI16 RP1,8
.org 0x10B5
    ADD16 RP3,RP1 ; browser.c:92      ADD16 RP3,RP1
.org 0x10B7
    RET ; browser.c:93      RET
.org 0x10B8
    LDI16 RP1,0x0008 ; browser.c:97      LDI16 RP1,8
.org 0x10BC
    SUB16 RP3,RP1 ; browser.c:98      SUB16 RP3,RP1
.org 0x10BE
    LDI16 RP1,0xA000 ; browser.c:99      LDI16 RP1,0xA000
.org 0x10C2
    CMP16 RP3,RP1 ; browser.c:100      CMP16 RP3,RP1
.org 0x10C4
    BHS +3 ; browser.c:101      BHS +3
.org 0x10C6
    JMP 0x11EE ; browser.c:102      JMP __frame_fault
.org 0x10C9
    LDS16 RP0,[SP+2] ; browser.c:103      LDS16 RP0,[SP+2]
.org 0x10CC
    STXI16 [RP3+0],RP0 ; browser.c:104      STXI16 [RP3+0],RP0
.org 0x10CF
    LDI16 RP0,0x0000 ; browser.c:107      LDI16 RP0,0x0000
.org 0x10D3
    LDI R1,0x00 ; browser.c:108      LDI R1,0
.org 0x10D6
    STXI [RP3+2],R0 ; browser.c:109      STXI [RP3+2],R0
.org 0x10D9
    LDXI R0,[RP3+2] ; browser.c:111      LDXI R0,[RP3+2]
.org 0x10DC
    LDI R1,0x00 ; browser.c:112      LDI R1,0
.org 0x10DF
    LDI16 RP1,0x0012 ; browser.c:113      LDI16 RP1,0x0012
.org 0x10E3
    CMP16 RP0,RP1 ; browser.c:114      CMP16 RP0,RP1
.org 0x10E5
    BGE +28 ; browser.c:115      BGE L_12
.org 0x10E7
    LDXI16 RP0,[RP3+0] ; browser.c:117      LDXI16 RP0,[RP3+0]
.org 0x10EA
    LDXI R2,[RP3+2] ; browser.c:118      LDXI R2,[RP3+2]
.org 0x10ED
    LDI R3,0x00 ; browser.c:119      LDI R3,0
.org 0x10F0
    ADD16 RP0,RP1 ; browser.c:120      ADD16 RP0,RP1
.org 0x10F2
    LDX R0,[RP0] ; browser.c:121      LDX R0,[RP0]
.org 0x10F4
    LDI R1,0x00 ; browser.c:122      LDI R1,0
.org 0x10F7
    OR R0,R1 ; browser.c:123      OR R0,R1
.org 0x10F9
    LDI16 RP0,0x0000 ; browser.c:124      LDI16 RP0,0
.org 0x10FD
    BEQ +2 ; browser.c:125      BEQ +2
.org 0x10FF
    INC16 RP0 ; browser.c:126      INC16 RP0
.org 0x1101
    JR +4 ; browser.c:127      JR L_13
.org 0x1103
    LDI16 RP0,0x0000 ; browser.c:129      LDI16 RP0,0
.org 0x1107
    OR R0,R1 ; browser.c:131      OR R0,R1
.org 0x1109
    BEQ +57 ; browser.c:132      BEQ L_11
.org 0x110B
    LDI16 RP0,0x818E ; browser.c:134      LDI16 RP0,c_7374617475735F74657874
.org 0x110F
    LDXI R2,[RP3+2] ; browser.c:135      LDXI R2,[RP3+2]
.org 0x1112
    LDI R3,0x00 ; browser.c:136      LDI R3,0
.org 0x1115
    ADD16 RP0,RP1 ; browser.c:137      ADD16 RP0,RP1
.org 0x1117
    PUSH16 RP0 ; browser.c:138      PUSH16 RP0
.org 0x1119
    LDXI16 RP0,[RP3+0] ; browser.c:139      LDXI16 RP0,[RP3+0]
.org 0x111C
    LDXI R2,[RP3+2] ; browser.c:140      LDXI R2,[RP3+2]
.org 0x111F
    LDI R3,0x00 ; browser.c:141      LDI R3,0
.org 0x1122
    ADD16 RP0,RP1 ; browser.c:142      ADD16 RP0,RP1
.org 0x1124
    LDX R0,[RP0] ; browser.c:143      LDX R0,[RP0]
.org 0x1126
    LDI R1,0x00 ; browser.c:144      LDI R1,0
.org 0x1129
    LDI R1,0x00 ; browser.c:145      LDI R1,0
.org 0x112C
    POP16 RP1 ; browser.c:146      POP16 RP1
.org 0x112E
    STX [RP1],R0 ; browser.c:147      STX [RP1],R0
.org 0x1130
    LDXI R0,[RP3+2] ; browser.c:149      LDXI R0,[RP3+2]
.org 0x1133
    LDI R1,0x00 ; browser.c:150      LDI R1,0
.org 0x1136
    MOV16 RP2,RP0 ; browser.c:151      MOV16 RP2,RP0
.org 0x1138
    INC16 RP0 ; browser.c:152      INC16 RP0
.org 0x113A
    LDI R1,0x00 ; browser.c:153      LDI R1,0
.org 0x113D
    STXI [RP3+2],R0 ; browser.c:154      STXI [RP3+2],R0
.org 0x1140
    MOV16 RP0,RP2 ; browser.c:155      MOV16 RP0,RP2
.org 0x1142
    JR -107 ; browser.c:156      JR L_9
.org 0x1144
    LDI16 RP0,0x818E ; browser.c:159      LDI16 RP0,c_7374617475735F74657874
.org 0x1148
    LDXI R2,[RP3+2] ; browser.c:160      LDXI R2,[RP3+2]
.org 0x114B
    LDI R3,0x00 ; browser.c:161      LDI R3,0
.org 0x114E
    ADD16 RP0,RP1 ; browser.c:162      ADD16 RP0,RP1
.org 0x1150
    PUSH16 RP0 ; browser.c:163      PUSH16 RP0
.org 0x1152
    LDI16 RP0,0x0000 ; browser.c:164      LDI16 RP0,0x0000
.org 0x1156
    LDI R1,0x00 ; browser.c:165      LDI R1,0
.org 0x1159
    POP16 RP1 ; browser.c:166      POP16 RP1
.org 0x115B
    STX [RP1],R0 ; browser.c:167      STX [RP1],R0
.org 0x115D
    LDI16 RP0,0x0000 ; browser.c:169      LDI16 RP0,0
.org 0x1161
    LDI16 RP1,0x0008 ; browser.c:171      LDI16 RP1,8
.org 0x1165
    ADD16 RP3,RP1 ; browser.c:172      ADD16 RP3,RP1
.org 0x1167
    RET ; browser.c:173      RET
.org 0x1168
    LDI16 RP1,0x0008 ; browser.c:177      LDI16 RP1,8
.org 0x116C
    SUB16 RP3,RP1 ; browser.c:178      SUB16 RP3,RP1
.org 0x116E
    LDI16 RP1,0xA000 ; browser.c:179      LDI16 RP1,0xA000
.org 0x1172
    CMP16 RP3,RP1 ; browser.c:180      CMP16 RP3,RP1
.org 0x1174
    BHS +3 ; browser.c:181      BHS +3
.org 0x1176
    JMP 0x11EE ; browser.c:182      JMP __frame_fault
.org 0x1179
    LD R0,[0x8172] ; browser.c:184      LD R0,[c_6465707468]
.org 0x117D
    LDI R1,0x00 ; browser.c:185      LDI R1,0
.org 0x1180
    OR R0,R1 ; browser.c:186      OR R0,R1
.org 0x1182
    BEQ +46 ; browser.c:187      BEQ L_17
.org 0x1184
    LDI16 RP0,0x80AA ; browser.c:189      LDI16 RP0,c_666F6C64657273
.org 0x1188
    PUSH16 RP0 ; browser.c:190      PUSH16 RP0
.org 0x118A
    LD R0,[0x8172] ; browser.c:191      LD R0,[c_6465707468]
.org 0x118E
    LDI R1,0x00 ; browser.c:192      LDI R1,0
.org 0x1191
    DEC16 RP0 ; browser.c:193      DEC16 RP0
.org 0x1193
    MOV16 RP1,RP0 ; browser.c:194      MOV16 RP1,RP0
.org 0x1195
    POP16 RP0 ; browser.c:195      POP16 RP0
.org 0x1197
    PUSH16 RP0 ; browser.c:196      PUSH16 RP0
.org 0x1199
    MOV16 RP0,RP1 ; browser.c:197      MOV16 RP0,RP1
.org 0x119B
    LDI16 RP1,0x0016 ; browser.c:198      LDI16 RP1,22
.org 0x119F
    CALL 0x11F1 ; browser.c:199      CALL __mul
.org 0x11A2
    MOV16 RP1,RP0 ; browser.c:200      MOV16 RP1,RP0
.org 0x11A4
    POP16 RP0 ; browser.c:201      POP16 RP0
.org 0x11A6
    ADD16 RP0,RP1 ; browser.c:202      ADD16 RP0,RP1
.org 0x11A8
    LDI16 RP1,0x000E ; browser.c:203      LDI16 RP1,14
.org 0x11AC
    ADD16 RP0,RP1 ; browser.c:204      ADD16 RP0,RP1
.org 0x11AE
    LDX16 RP0,[RP0] ; browser.c:205      LDX16 RP0,[RP0]
.org 0x11B0
    JR +4 ; browser.c:206      JR L_18
.org 0x11B2
    LDI16 RP0,0x0002 ; browser.c:208      LDI16 RP0,0x0002
.org 0x11B6
    JR +4 ; browser.c:210      JR L_14
.org 0x11B8
    LDI16 RP0,0x0000 ; browser.c:212      LDI16 RP0,0
.org 0x11BC
    LDI16 RP1,0x0008 ; browser.c:214      LDI16 RP1,8
.org 0x11C0
    ADD16 RP3,RP1 ; browser.c:215      ADD16 RP3,RP1
.org 0x11C2
    RET ; browser.c:216      RET
.org 0x11C3
    LDI16 RP1,0x0008 ; browser.c:220      LDI16 RP1,8
.org 0x11C7
    SUB16 RP3,RP1 ; browser.c:221      SUB16 RP3,RP1
.org 0x11C9
    LDI16 RP1,0xA000 ; browser.c:222      LDI16 RP1,0xA000
.org 0x11CD
    CMP16 RP3,RP1 ; browser.c:223      CMP16 RP3,RP1
.org 0x11CF
    BLO +29 ; browser.c:224      BLO __frame_fault
.org 0x11D1
    LDS16 RP0,[SP+2] ; browser.c:226      LDS16 RP0,[SP+2]
.org 0x11D4
    STXI16 [RP3+0],RP0 ; browser.c:227      STXI16 [RP3+0],RP0
.org 0x11D7
    LDXI16 RP0,[RP3+0] ; browser.c:229      LDXI16 RP0,[RP3+0]
.org 0x11DA
    PUSH16 RP0 ; browser.c:230      PUSH16 RP0
.org 0x11DC
    CALL 0x6B26 ; browser.c:231      CALL c_61686E385F65786563
.org 0x11DF
    ADJSP +2 ; browser.c:232      ADJSP +2
.org 0x11E1
    JR +4 ; browser.c:233      JR L_19
.org 0x11E3
    LDI16 RP0,0x0000 ; browser.c:235      LDI16 RP0,0
.org 0x11E7
    LDI16 RP1,0x0008 ; browser.c:237      LDI16 RP1,8
.org 0x11EB
    ADD16 RP3,RP1 ; browser.c:238      ADD16 RP3,RP1
.org 0x11ED
    RET ; browser.c:239      RET
.org 0x11EE
    HALT ; browser.c:241      HALT
.org 0x11EF
    JR -3 ; browser.c:242      JR __frame_fault
.org 0x11F1
    LDI16 RP2,0x0000 ; browser.c:245      LDI16 RP2,0
.org 0x11F5
    SHR R3 ; browser.c:247      SHR R3
.org 0x11F7
    RCR R2 ; browser.c:248      RCR R2
.org 0x11F9
    BCC +2 ; browser.c:249      BCC __mul_next
.org 0x11FB
    ADD16 RP2,RP0 ; browser.c:250      ADD16 RP2,RP0
.org 0x11FD
    ADD16 RP0,RP0 ; browser.c:252      ADD16 RP0,RP0
.org 0x11FF
    TEST R3,R3 ; browser.c:253      TEST R3,R3
.org 0x1201
    BNE -14 ; browser.c:254      BNE __mul_loop
.org 0x1203
    TEST R2,R2 ; browser.c:255      TEST R2,R2
.org 0x1205
    BNE -18 ; browser.c:256      BNE __mul_loop
.org 0x1207
    MOV16 RP0,RP2 ; browser.c:257      MOV16 RP0,RP2
.org 0x1209
    RET ; browser.c:258      RET
.org 0x120A
    .byte 0x43,0x61,0x6E,0x63,0x65,0x6C,0x6C,0x65,0x64,0x00
.org 0x1214
    LDI16 RP0,0x83A1 ; font.c:9      LDI16 RP0,c_666F6E74
.org 0x1218
    LDI16 RP1,0x1234 ; font.c:10      LDI16 RP1,init_0
.org 0x121C
    LDI16 RP2,0x0400 ; font.c:11      LDI16 RP2,1024
.org 0x1220
    PUSH16 RP3 ; font.c:12      PUSH16 RP3
.org 0x1222
    LDX R6,[RP1] ; font.c:14      LDX R6,[RP1]
.org 0x1224
    STX [RP0],R6 ; font.c:15      STX [RP0],R6
.org 0x1226
    INC16 RP0 ; font.c:16      INC16 RP0
.org 0x1228
    INC16 RP1 ; font.c:17      INC16 RP1
.org 0x122A
    DEC16 RP2 ; font.c:18      DEC16 RP2
.org 0x122C
    BNE -12 ; font.c:19      BNE L_1
.org 0x122E
    POP16 RP3 ; font.c:20      POP16 RP3
.org 0x1230
    RET ; font.c:21      RET
.org 0x1231
    HALT ; font.c:23      HALT
.org 0x1232
    JR -3 ; font.c:24      JR __frame_fault
.org 0x1234
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1244
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1254
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1264
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1274
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1284
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1294
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12A4
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12B4
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12C4
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12D4
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12E4
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x12F4
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1304
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1314
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1324
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1334
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x10,0x10,0x10,0x10,0x10,0x00,0x10,0x00
.org 0x1344
    .byte 0x28,0x28,0x28,0x00,0x00,0x00,0x00,0x00,0x28,0x28,0x7C,0x28,0x7C,0x28,0x28,0x00
.org 0x1354
    .byte 0x10,0x3C,0x50,0x38,0x14,0x78,0x10,0x00,0x64,0x64,0x08,0x10,0x20,0x4C,0x4C,0x00
.org 0x1364
    .byte 0x30,0x48,0x50,0x20,0x54,0x48,0x34,0x00,0x10,0x10,0x20,0x00,0x00,0x00,0x00,0x00
.org 0x1374
    .byte 0x08,0x10,0x20,0x20,0x20,0x10,0x08,0x00,0x20,0x10,0x08,0x08,0x08,0x10,0x20,0x00
.org 0x1384
    .byte 0x00,0x54,0x38,0x7C,0x38,0x54,0x00,0x00,0x00,0x10,0x10,0x7C,0x10,0x10,0x00,0x00
.org 0x1394
    .byte 0x00,0x00,0x00,0x00,0x10,0x10,0x20,0x00,0x00,0x00,0x00,0x7C,0x00,0x00,0x00,0x00
.org 0x13A4
    .byte 0x00,0x00,0x00,0x00,0x00,0x30,0x30,0x00,0x04,0x04,0x08,0x10,0x20,0x40,0x40,0x00
.org 0x13B4
    .byte 0x38,0x44,0x4C,0x54,0x64,0x44,0x38,0x00,0x10,0x30,0x10,0x10,0x10,0x10,0x38,0x00
.org 0x13C4
    .byte 0x38,0x44,0x04,0x08,0x10,0x20,0x7C,0x00,0x78,0x04,0x04,0x38,0x04,0x04,0x78,0x00
.org 0x13D4
    .byte 0x08,0x18,0x28,0x48,0x7C,0x08,0x08,0x00,0x7C,0x40,0x40,0x78,0x04,0x04,0x78,0x00
.org 0x13E4
    .byte 0x38,0x40,0x40,0x78,0x44,0x44,0x38,0x00,0x7C,0x04,0x08,0x10,0x20,0x20,0x20,0x00
.org 0x13F4
    .byte 0x38,0x44,0x44,0x38,0x44,0x44,0x38,0x00,0x38,0x44,0x44,0x3C,0x04,0x04,0x38,0x00
.org 0x1404
    .byte 0x00,0x10,0x10,0x00,0x10,0x10,0x00,0x00,0x00,0x10,0x10,0x00,0x10,0x10,0x20,0x00
.org 0x1414
    .byte 0x04,0x08,0x10,0x20,0x10,0x08,0x04,0x00,0x00,0x00,0x7C,0x00,0x7C,0x00,0x00,0x00
.org 0x1424
    .byte 0x40,0x20,0x10,0x08,0x10,0x20,0x40,0x00,0x38,0x44,0x04,0x08,0x10,0x00,0x10,0x00
.org 0x1434
    .byte 0x38,0x44,0x5C,0x54,0x5C,0x40,0x38,0x00,0x38,0x44,0x44,0x7C,0x44,0x44,0x44,0x00
.org 0x1444
    .byte 0x78,0x44,0x44,0x78,0x44,0x44,0x78,0x00,0x38,0x44,0x40,0x40,0x40,0x44,0x38,0x00
.org 0x1454
    .byte 0x78,0x44,0x44,0x44,0x44,0x44,0x78,0x00,0x7C,0x40,0x40,0x78,0x40,0x40,0x7C,0x00
.org 0x1464
    .byte 0x7C,0x40,0x40,0x78,0x40,0x40,0x40,0x00,0x38,0x44,0x40,0x5C,0x44,0x44,0x3C,0x00
.org 0x1474
    .byte 0x44,0x44,0x44,0x7C,0x44,0x44,0x44,0x00,0x38,0x10,0x10,0x10,0x10,0x10,0x38,0x00
.org 0x1484
    .byte 0x1C,0x08,0x08,0x08,0x48,0x48,0x30,0x00,0x44,0x48,0x50,0x60,0x50,0x48,0x44,0x00
.org 0x1494
    .byte 0x40,0x40,0x40,0x40,0x40,0x40,0x7C,0x00,0x44,0x6C,0x54,0x54,0x44,0x44,0x44,0x00
.org 0x14A4
    .byte 0x44,0x64,0x54,0x4C,0x44,0x44,0x44,0x00,0x38,0x44,0x44,0x44,0x44,0x44,0x38,0x00
.org 0x14B4
    .byte 0x78,0x44,0x44,0x78,0x40,0x40,0x40,0x00,0x38,0x44,0x44,0x44,0x54,0x48,0x34,0x00
.org 0x14C4
    .byte 0x78,0x44,0x44,0x78,0x50,0x48,0x44,0x00,0x3C,0x40,0x40,0x38,0x04,0x04,0x78,0x00
.org 0x14D4
    .byte 0x7C,0x10,0x10,0x10,0x10,0x10,0x10,0x00,0x44,0x44,0x44,0x44,0x44,0x44,0x38,0x00
.org 0x14E4
    .byte 0x44,0x44,0x44,0x44,0x44,0x28,0x10,0x00,0x44,0x44,0x44,0x54,0x54,0x6C,0x44,0x00
.org 0x14F4
    .byte 0x44,0x44,0x28,0x10,0x28,0x44,0x44,0x00,0x44,0x44,0x28,0x10,0x10,0x10,0x10,0x00
.org 0x1504
    .byte 0x7C,0x04,0x08,0x10,0x20,0x40,0x7C,0x00,0x38,0x20,0x20,0x20,0x20,0x20,0x38,0x00
.org 0x1514
    .byte 0x40,0x40,0x20,0x10,0x08,0x04,0x04,0x00,0x38,0x08,0x08,0x08,0x08,0x08,0x38,0x00
.org 0x1524
    .byte 0x10,0x28,0x44,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7C,0x00
.org 0x1534
    .byte 0x20,0x10,0x08,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x38,0x04,0x3C,0x44,0x3C,0x00
.org 0x1544
    .byte 0x40,0x40,0x78,0x44,0x44,0x44,0x78,0x00,0x00,0x00,0x38,0x44,0x40,0x44,0x38,0x00
.org 0x1554
    .byte 0x04,0x04,0x3C,0x44,0x44,0x44,0x3C,0x00,0x00,0x00,0x38,0x44,0x7C,0x40,0x38,0x00
.org 0x1564
    .byte 0x18,0x24,0x20,0x70,0x20,0x20,0x20,0x00,0x00,0x00,0x3C,0x44,0x3C,0x04,0x38,0x00
.org 0x1574
    .byte 0x40,0x40,0x78,0x44,0x44,0x44,0x44,0x00,0x10,0x00,0x30,0x10,0x10,0x10,0x38,0x00
.org 0x1584
    .byte 0x08,0x00,0x18,0x08,0x08,0x48,0x30,0x00,0x40,0x40,0x48,0x50,0x60,0x50,0x48,0x00
.org 0x1594
    .byte 0x30,0x10,0x10,0x10,0x10,0x10,0x38,0x00,0x00,0x00,0x68,0x54,0x54,0x54,0x54,0x00
.org 0x15A4
    .byte 0x00,0x00,0x78,0x44,0x44,0x44,0x44,0x00,0x00,0x00,0x38,0x44,0x44,0x44,0x38,0x00
.org 0x15B4
    .byte 0x00,0x00,0x78,0x44,0x78,0x40,0x40,0x00,0x00,0x00,0x3C,0x44,0x3C,0x04,0x04,0x00
.org 0x15C4
    .byte 0x00,0x00,0x58,0x64,0x40,0x40,0x40,0x00,0x00,0x00,0x3C,0x40,0x38,0x04,0x78,0x00
.org 0x15D4
    .byte 0x20,0x20,0x70,0x20,0x20,0x24,0x18,0x00,0x00,0x00,0x44,0x44,0x44,0x4C,0x34,0x00
.org 0x15E4
    .byte 0x00,0x00,0x44,0x44,0x44,0x28,0x10,0x00,0x00,0x00,0x44,0x44,0x54,0x54,0x28,0x00
.org 0x15F4
    .byte 0x00,0x00,0x44,0x28,0x10,0x28,0x44,0x00,0x00,0x00,0x44,0x44,0x3C,0x04,0x38,0x00
.org 0x1604
    .byte 0x00,0x00,0x7C,0x08,0x10,0x20,0x7C,0x00,0x0C,0x10,0x10,0x60,0x10,0x10,0x0C,0x00
.org 0x1614
    .byte 0x10,0x10,0x10,0x10,0x10,0x10,0x10,0x00,0x60,0x10,0x10,0x0C,0x10,0x10,0x60,0x00
.org 0x1624
    .byte 0x00,0x00,0x24,0x58,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x1634
    LDI16 RP0,0x87A5 ; key.c:24      LDI16 RP0,c_6B65795F6E6F726D616C
.org 0x1638
    LDI16 RP1,0x1670 ; key.c:25      LDI16 RP1,init_0
.org 0x163C
    LDI16 RP2,0x0080 ; key.c:26      LDI16 RP2,128
.org 0x1640
    PUSH16 RP3 ; key.c:27      PUSH16 RP3
.org 0x1642
    LDX R6,[RP1] ; key.c:29      LDX R6,[RP1]
.org 0x1644
    STX [RP0],R6 ; key.c:30      STX [RP0],R6
.org 0x1646
    INC16 RP0 ; key.c:31      INC16 RP0
.org 0x1648
    INC16 RP1 ; key.c:32      INC16 RP1
.org 0x164A
    DEC16 RP2 ; key.c:33      DEC16 RP2
.org 0x164C
    BNE -12 ; key.c:34      BNE L_1
.org 0x164E
    POP16 RP3 ; key.c:35      POP16 RP3
.org 0x1650
    LDI16 RP0,0x8825 ; key.c:37      LDI16 RP0,c_6B65795F646967697473
.org 0x1654
    LDI16 RP1,0x16F0 ; key.c:38      LDI16 RP1,init_1
.org 0x1658
    LDI16 RP2,0x0009 ; key.c:39      LDI16 RP2,9
.org 0x165C
    PUSH16 RP3 ; key.c:40      PUSH16 RP3
.org 0x165E
    LDX R6,[RP1] ; key.c:42      LDX R6,[RP1]
.org 0x1660
    STX [RP0],R6 ; key.c:43      STX [RP0],R6
.org 0x1662
    INC16 RP0 ; key.c:44      INC16 RP0
.org 0x1664
    INC16 RP1 ; key.c:45      INC16 RP1
.org 0x1666
    DEC16 RP2 ; key.c:46      DEC16 RP2
.org 0x1668
    BNE -12 ; key.c:47      BNE L_2
.org 0x166A
    POP16 RP3 ; key.c:48      POP16 RP3
.org 0x166C
    RET ; key.c:49      RET
.org 0x166D
    HALT ; key.c:51      HALT
.org 0x166E
    JR -3 ; key.c:52      JR __frame_fault
.org 0x1670
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x1680
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x1690
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x16A0
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x16B0
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x16C0
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x16D0
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x16E0
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x16F0
    .byte 0x21,0x40,0x23,0x24,0x25,0x5E,0x26,0x2A,0x28
.org 0x16F9
    RET ; main.c:112      RET
.org 0x16FA
    LDI16 RP1,0x000A ; main.c:116      LDI16 RP1,10
.org 0x16FE
    SUB16 RP3,RP1 ; main.c:117      SUB16 RP3,RP1
.org 0x1700
    LDI16 RP1,0xA000 ; main.c:118      LDI16 RP1,0xA000
.org 0x1704
    CMP16 RP3,RP1 ; main.c:119      CMP16 RP3,RP1
.org 0x1706
    BHS +3 ; main.c:120      BHS +3
.org 0x1708
    JMP 0x19A1 ; main.c:121      JMP __frame_fault
.org 0x170B
    LDI16 RP0,0x0052 ; main.c:128      LDI16 RP0,0x0052
.org 0x170F
    ST16 [0x88DB],RP0 ; main.c:129      ST16 [c_7078+0],RP0
.org 0x1713
    LDI16 RP0,0x00B6 ; main.c:130      LDI16 RP0,0x00B6
.org 0x1717
    ST16 [0x88DD],RP0 ; main.c:131      ST16 [c_7079+0],RP0
.org 0x171B
    LDI16 RP0,0x0001 ; main.c:132      LDI16 RP0,0x0001
.org 0x171F
    LDI R1,0x00 ; main.c:133      LDI R1,0
.org 0x1722
    ST [0x88D4],R0 ; main.c:134      ST [c_736F756E64+0],R0
.org 0x1726
    LDI16 RP0,0x000C ; main.c:135      LDI16 RP0,0x000C
.org 0x172A
    LDI R1,0x00 ; main.c:136      LDI R1,0
.org 0x172D
    ST [0x88D5],R0 ; main.c:137      ST [c_766F6C756D65+0],R0
.org 0x1731
    LDI16 RP0,0x88E7 ; main.c:138      LDI16 RP0,c_6E616D65
.org 0x1735
    PUSH16 RP0 ; main.c:139      PUSH16 RP0
.org 0x1737
    LDI16 RP0,0x0041 ; main.c:140      LDI16 RP0,0x0041
.org 0x173B
    LDI R1,0x00 ; main.c:141      LDI R1,0
.org 0x173E
    POP16 RP1 ; main.c:142      POP16 RP1
.org 0x1740
    STX [RP1],R0 ; main.c:143      STX [RP1],R0
.org 0x1742
    LDI16 RP0,0x88E7 ; main.c:144      LDI16 RP0,c_6E616D65
.org 0x1746
    INC16 RP0 ; main.c:145      INC16 RP0
.org 0x1748
    PUSH16 RP0 ; main.c:146      PUSH16 RP0
.org 0x174A
    LDI16 RP0,0x0048 ; main.c:147      LDI16 RP0,0x0048
.org 0x174E
    LDI R1,0x00 ; main.c:148      LDI R1,0
.org 0x1751
    POP16 RP1 ; main.c:149      POP16 RP1
.org 0x1753
    STX [RP1],R0 ; main.c:150      STX [RP1],R0
.org 0x1755
    LDI16 RP0,0x88E7 ; main.c:151      LDI16 RP0,c_6E616D65
.org 0x1759
    INC16 RP0 ; main.c:152      INC16 RP0
.org 0x175B
    INC16 RP0 ; main.c:153      INC16 RP0
.org 0x175D
    PUSH16 RP0 ; main.c:154      PUSH16 RP0
.org 0x175F
    LDI16 RP0,0x004E ; main.c:155      LDI16 RP0,0x004E
.org 0x1763
    LDI R1,0x00 ; main.c:156      LDI R1,0
.org 0x1766
    POP16 RP1 ; main.c:157      POP16 RP1
.org 0x1768
    STX [RP1],R0 ; main.c:158      STX [RP1],R0
.org 0x176A
    LDI16 RP0,0x88E7 ; main.c:159      LDI16 RP0,c_6E616D65
.org 0x176E
    LDI16 RP1,0x0003 ; main.c:160      LDI16 RP1,0x0003
.org 0x1772
    ADD16 RP0,RP1 ; main.c:161      ADD16 RP0,RP1
.org 0x1774
    PUSH16 RP0 ; main.c:162      PUSH16 RP0
.org 0x1776
    LDI16 RP0,0x002D ; main.c:163      LDI16 RP0,0x002D
.org 0x177A
    LDI R1,0x00 ; main.c:164      LDI R1,0
.org 0x177D
    POP16 RP1 ; main.c:165      POP16 RP1
.org 0x177F
    STX [RP1],R0 ; main.c:166      STX [RP1],R0
.org 0x1781
    LDI16 RP0,0x88E7 ; main.c:167      LDI16 RP0,c_6E616D65
.org 0x1785
    LDI16 RP1,0x0004 ; main.c:168      LDI16 RP1,0x0004
.org 0x1789
    ADD16 RP0,RP1 ; main.c:169      ADD16 RP0,RP1
.org 0x178B
    PUSH16 RP0 ; main.c:170      PUSH16 RP0
.org 0x178D
    LDI16 RP0,0x0038 ; main.c:171      LDI16 RP0,0x0038
.org 0x1791
    LDI R1,0x00 ; main.c:172      LDI R1,0
.org 0x1794
    POP16 RP1 ; main.c:173      POP16 RP1
.org 0x1796
    STX [RP1],R0 ; main.c:174      STX [RP1],R0
.org 0x1798
    LDI16 RP0,0x88E7 ; main.c:175      LDI16 RP0,c_6E616D65
.org 0x179C
    LDI16 RP1,0x0005 ; main.c:176      LDI16 RP1,0x0005
.org 0x17A0
    ADD16 RP0,RP1 ; main.c:177      ADD16 RP0,RP1
.org 0x17A2
    PUSH16 RP0 ; main.c:178      PUSH16 RP0
.org 0x17A4
    LDI16 RP0,0x0000 ; main.c:179      LDI16 RP0,0x0000
.org 0x17A8
    LDI R1,0x00 ; main.c:180      LDI R1,0
.org 0x17AB
    POP16 RP1 ; main.c:181      POP16 RP1
.org 0x17AD
    STX [RP1],R0 ; main.c:182      STX [RP1],R0
.org 0x17AF
    LDI16 RP0,0x00FF ; main.c:183      LDI16 RP0,0x00FF
.org 0x17B3
    LDI R1,0x00 ; main.c:184      LDI R1,0
.org 0x17B6
    ST [0x88CF],R0 ; main.c:185      ST [c_616374697665+0],R0
.org 0x17BA
    CALL 0x22B9 ; main.c:187      CALL c_696E69745F766964656F
.org 0x17BD
    LDI16 RP0,0x0001 ; main.c:188      LDI16 RP0,0x0001
.org 0x17C1
    LDI R1,0x00 ; main.c:189      LDI R1,0
.org 0x17C4
    PUSH16 RP0 ; main.c:190      PUSH16 RP0
.org 0x17C6
    CALL 0x2197 ; main.c:191      CALL c_6F70656E5F77696E646F77
.org 0x17C9
    ADJSP +2 ; main.c:192      ADJSP +2
.org 0x17CB
    LDI16 RP0,0x0002 ; main.c:193      LDI16 RP0,0x0002
.org 0x17CF
    LDI R1,0x00 ; main.c:194      LDI R1,0
.org 0x17D2
    PUSH16 RP0 ; main.c:195      PUSH16 RP0
.org 0x17D4
    CALL 0x2197 ; main.c:196      CALL c_6F70656E5F77696E646F77
.org 0x17D7
    ADJSP +2 ; main.c:197      ADJSP +2
.org 0x17D9
    CALL 0x21BF ; main.c:198      CALL c_726564726177
.org 0x17DC
    CALL 0x22EB ; main.c:199      CALL c_666C7573685F64616D616765
.org 0x17DF
    LDI16 RP0,0x0007 ; main.c:200      LDI16 RP0,0x0007
.org 0x17E3
    PUSH16 RP0 ; main.c:201      PUSH16 RP0
.org 0x17E5
    CALL 0x236C ; main.c:202      CALL c_61686E385F766964656F5F6D6F6465
.org 0x17E8
    ADJSP +2 ; main.c:203      ADJSP +2
.org 0x17EA
    LDI16 RP0,0x0001 ; main.c:204      LDI16 RP0,0x0001
.org 0x17EE
    LDI R1,0x00 ; main.c:205      LDI R1,0
.org 0x17F1
    ST [0x88DA],R0 ; main.c:206      ST [c_7265616479+0],R0
.org 0x17F5
    LDI16 RP0,0x0000 ; main.c:207      LDI16 RP0,0x0000
.org 0x17F9
    STXI16 [RP3+4],RP0 ; main.c:208      STXI16 [RP3+4],RP0
.org 0x17FC
    LDI16 RP0,0x0000 ; main.c:209      LDI16 RP0,0x0000
.org 0x1800
    STXI16 [RP3+6],RP0 ; main.c:210      STXI16 [RP3+6],RP0
.org 0x1803
    LD R0,[0x88D9] ; main.c:213      LD R0,[c_71756974]
.org 0x1807
    LDI R1,0x00 ; main.c:214      LDI R1,0
.org 0x180A
    OR R0,R1 ; main.c:215      OR R0,R1
.org 0x180C
    LDI16 RP0,0x0000 ; main.c:216      LDI16 RP0,0
.org 0x1810
    BNE +2 ; main.c:217      BNE +2
.org 0x1812
    INC16 RP0 ; main.c:218      INC16 RP0
.org 0x1814
    OR R0,R1 ; main.c:219      OR R0,R1
.org 0x1816
    BNE +3 ; main.c:220      BNE +3
.org 0x1818
    JMP 0x198A ; main.c:221      JMP L_11
.org 0x181B
    CALL 0x22AF ; main.c:223      CALL c_6465736B746F705F6B6579
.org 0x181E
    STXI16 [RP3+0],RP0 ; main.c:224      STXI16 [RP3+0],RP0
.org 0x1821
    LDXI16 RP0,[RP3+0] ; main.c:225      LDXI16 RP0,[RP3+0]
.org 0x1824
    OR R0,R1 ; main.c:226      OR R0,R1
.org 0x1826
    BEQ +24 ; main.c:227      BEQ L_13
.org 0x1828
    LDXI16 RP0,[RP3+0] ; main.c:229      LDXI16 RP0,[RP3+0]
.org 0x182B
    PUSH16 RP0 ; main.c:230      PUSH16 RP0
.org 0x182D
    CALL 0x213D ; main.c:231      CALL c_6B65795F6576656E74
.org 0x1830
    ADJSP +2 ; main.c:232      ADJSP +2
.org 0x1832
    LD16 RP0,[0x88F7] ; main.c:233      LD16 RP0,[c_6576656E745F73657269616C]
.org 0x1836
    MOV16 RP2,RP0 ; main.c:234      MOV16 RP2,RP0
.org 0x1838
    INC16 RP0 ; main.c:235      INC16 RP0
.org 0x183A
    ST16 [0x88F7],RP0 ; main.c:236      ST16 [c_6576656E745F73657269616C+0],RP0
.org 0x183E
    MOV16 RP0,RP2 ; main.c:237      MOV16 RP0,RP2
.org 0x1840
    LDI16 RP0,0x0000 ; main.c:241      LDI16 RP0,0x0000
.org 0x1844
    PUSH16 RP0 ; main.c:242      PUSH16 RP0
.org 0x1846
    CALL 0x0F97 ; main.c:243      CALL c_61686E385F706164
.org 0x1849
    ADJSP +2 ; main.c:244      ADJSP +2
.org 0x184B
    STXI16 [RP3+2],RP0 ; main.c:245      STXI16 [RP3+2],RP0
.org 0x184E
    LDXI16 RP0,[RP3+2] ; main.c:246      LDXI16 RP0,[RP3+2]
.org 0x1851
    LDI16 RP1,0xFFFF ; main.c:247      LDI16 RP1,0xFFFF
.org 0x1855
    CMP16 RP0,RP1 ; main.c:248      CMP16 RP0,RP1
.org 0x1857
    BNE +3 ; main.c:249      BNE +3
.org 0x1859
    JMP 0x1979 ; main.c:250      JMP L_16
.org 0x185C
    LDXI16 RP0,[RP3+2] ; main.c:252      LDXI16 RP0,[RP3+2]
.org 0x185F
    ANDI R0,0xF0 ; main.c:253      ANDI R0,240
.org 0x1862
    LDI R1,0x00 ; main.c:254      LDI R1,0
.org 0x1865
    OR R0,R1 ; main.c:255      OR R0,R1
.org 0x1867
    BEQ +36 ; main.c:256      BEQ L_21
.org 0x1869
    CALL 0x0F9D ; main.c:258      CALL c_61686E385F6D696C6C6973
.org 0x186C
    LDXI16 RP1,[RP3+6] ; main.c:259      LDXI16 RP1,[RP3+6]
.org 0x186F
    SUB16 RP0,RP1 ; main.c:260      SUB16 RP0,RP1
.org 0x1871
    LDI16 RP1,0x0046 ; main.c:261      LDI16 RP1,0x0046
.org 0x1875
    CMP16 RP0,RP1 ; main.c:262      CMP16 RP0,RP1
.org 0x1877
    LDI16 RP0,0x0001 ; main.c:263      LDI16 RP0,1
.org 0x187B
    BHI +4 ; main.c:264      BHI +4
.org 0x187D
    LDI16 RP0,0x0000 ; main.c:265      LDI16 RP0,0
.org 0x1881
    OR R0,R1 ; main.c:266      OR R0,R1
.org 0x1883
    LDI16 RP0,0x0000 ; main.c:267      LDI16 RP0,0
.org 0x1887
    BEQ +2 ; main.c:268      BEQ +2
.org 0x1889
    INC16 RP0 ; main.c:269      INC16 RP0
.org 0x188B
    JR +4 ; main.c:270      JR L_22
.org 0x188D
    LDI16 RP0,0x0000 ; main.c:272      LDI16 RP0,0
.org 0x1891
    OR R0,R1 ; main.c:274      OR R0,R1
.org 0x1893
    BNE +3 ; main.c:275      BNE +3
.org 0x1895
    JMP 0x192E ; main.c:276      JMP L_19
.org 0x1898
    CALL 0x0F9D ; main.c:277      CALL c_61686E385F6D696C6C6973
.org 0x189B
    STXI16 [RP3+6],RP0 ; main.c:278      STXI16 [RP3+6],RP0
.org 0x189E
    LDXI16 RP0,[RP3+2] ; main.c:280      LDXI16 RP0,[RP3+2]
.org 0x18A1
    ANDI R0,0x40 ; main.c:281      ANDI R0,64
.org 0x18A4
    LDI R1,0x00 ; main.c:282      LDI R1,0
.org 0x18A7
    OR R0,R1 ; main.c:283      OR R0,R1
.org 0x18A9
    BEQ +23 ; main.c:284      BEQ L_24
.org 0x18AB
    LD16 RP0,[0x88DB] ; main.c:286      LD16 RP0,[c_7078]
.org 0x18AF
    LDI16 RP1,0x0004 ; main.c:287      LDI16 RP1,0x0004
.org 0x18B3
    SUB16 RP0,RP1 ; main.c:288      SUB16 RP0,RP1
.org 0x18B5
    PUSH16 RP0 ; main.c:289      PUSH16 RP0
.org 0x18B7
    LD16 RP0,[0x88DD] ; main.c:290      LD16 RP0,[c_7079]
.org 0x18BB
    PUSH16 RP0 ; main.c:291      PUSH16 RP0
.org 0x18BD
    CALL 0x1FBE ; main.c:292      CALL c_6D6F76655F706F696E746572
.org 0x18C0
    ADJSP +4 ; main.c:293      ADJSP +4
.org 0x18C2
    LDXI16 RP0,[RP3+2] ; main.c:295      LDXI16 RP0,[RP3+2]
.org 0x18C5
    ANDI R0,0x80 ; main.c:296      ANDI R0,128
.org 0x18C8
    LDI R1,0x00 ; main.c:297      LDI R1,0
.org 0x18CB
    OR R0,R1 ; main.c:298      OR R0,R1
.org 0x18CD
    BEQ +23 ; main.c:299      BEQ L_26
.org 0x18CF
    LD16 RP0,[0x88DB] ; main.c:301      LD16 RP0,[c_7078]
.org 0x18D3
    LDI16 RP1,0x0004 ; main.c:302      LDI16 RP1,0x0004
.org 0x18D7
    ADD16 RP0,RP1 ; main.c:303      ADD16 RP0,RP1
.org 0x18D9
    PUSH16 RP0 ; main.c:304      PUSH16 RP0
.org 0x18DB
    LD16 RP0,[0x88DD] ; main.c:305      LD16 RP0,[c_7079]
.org 0x18DF
    PUSH16 RP0 ; main.c:306      PUSH16 RP0
.org 0x18E1
    CALL 0x1FBE ; main.c:307      CALL c_6D6F76655F706F696E746572
.org 0x18E4
    ADJSP +4 ; main.c:308      ADJSP +4
.org 0x18E6
    LDXI16 RP0,[RP3+2] ; main.c:311      LDXI16 RP0,[RP3+2]
.org 0x18E9
    ANDI R0,0x10 ; main.c:312      ANDI R0,16
.org 0x18EC
    LDI R1,0x00 ; main.c:313      LDI R1,0
.org 0x18EF
    OR R0,R1 ; main.c:314      OR R0,R1
.org 0x18F1
    BEQ +23 ; main.c:315      BEQ L_28
.org 0x18F3
    LD16 RP0,[0x88DB] ; main.c:317      LD16 RP0,[c_7078]
.org 0x18F7
    PUSH16 RP0 ; main.c:318      PUSH16 RP0
.org 0x18F9
    LD16 RP0,[0x88DD] ; main.c:319      LD16 RP0,[c_7079]
.org 0x18FD
    LDI16 RP1,0x0004 ; main.c:320      LDI16 RP1,0x0004
.org 0x1901
    SUB16 RP0,RP1 ; main.c:321      SUB16 RP0,RP1
.org 0x1903
    PUSH16 RP0 ; main.c:322      PUSH16 RP0
.org 0x1905
    CALL 0x1FBE ; main.c:323      CALL c_6D6F76655F706F696E746572
.org 0x1908
    ADJSP +4 ; main.c:324      ADJSP +4
.org 0x190A
    LDXI16 RP0,[RP3+2] ; main.c:326      LDXI16 RP0,[RP3+2]
.org 0x190D
    ANDI R0,0x20 ; main.c:327      ANDI R0,32
.org 0x1910
    LDI R1,0x00 ; main.c:328      LDI R1,0
.org 0x1913
    OR R0,R1 ; main.c:329      OR R0,R1
.org 0x1915
    BEQ +23 ; main.c:330      BEQ L_30
.org 0x1917
    LD16 RP0,[0x88DB] ; main.c:332      LD16 RP0,[c_7078]
.org 0x191B
    PUSH16 RP0 ; main.c:333      PUSH16 RP0
.org 0x191D
    LD16 RP0,[0x88DD] ; main.c:334      LD16 RP0,[c_7079]
.org 0x1921
    LDI16 RP1,0x0004 ; main.c:335      LDI16 RP1,0x0004
.org 0x1925
    ADD16 RP0,RP1 ; main.c:336      ADD16 RP0,RP1
.org 0x1927
    PUSH16 RP0 ; main.c:337      PUSH16 RP0
.org 0x1929
    CALL 0x1FBE ; main.c:338      CALL c_6D6F76655F706F696E746572
.org 0x192C
    ADJSP +4 ; main.c:339      ADJSP +4
.org 0x192E
    LDXI16 RP0,[RP3+2] ; main.c:344      LDXI16 RP0,[RP3+2]
.org 0x1931
    LDI R0,0x00 ; main.c:345      LDI R0,0
.org 0x1934
    ANDI R1,0x01 ; main.c:346      ANDI R1,1
.org 0x1937
    OR R0,R1 ; main.c:347      OR R0,R1
.org 0x1939
    BEQ +31 ; main.c:348      BEQ L_34
.org 0x193B
    LDXI16 RP0,[RP3+4] ; main.c:350      LDXI16 RP0,[RP3+4]
.org 0x193E
    LDI R0,0x00 ; main.c:351      LDI R0,0
.org 0x1941
    ANDI R1,0x01 ; main.c:352      ANDI R1,1
.org 0x1944
    OR R0,R1 ; main.c:353      OR R0,R1
.org 0x1946
    LDI16 RP0,0x0000 ; main.c:354      LDI16 RP0,0
.org 0x194A
    BNE +2 ; main.c:355      BNE +2
.org 0x194C
    INC16 RP0 ; main.c:356      INC16 RP0
.org 0x194E
    OR R0,R1 ; main.c:357      OR R0,R1
.org 0x1950
    LDI16 RP0,0x0000 ; main.c:358      LDI16 RP0,0
.org 0x1954
    BEQ +2 ; main.c:359      BEQ +2
.org 0x1956
    INC16 RP0 ; main.c:360      INC16 RP0
.org 0x1958
    JR +4 ; main.c:361      JR L_35
.org 0x195A
    LDI16 RP0,0x0000 ; main.c:363      LDI16 RP0,0
.org 0x195E
    OR R0,R1 ; main.c:365      OR R0,R1
.org 0x1960
    BEQ +17 ; main.c:366      BEQ L_32
.org 0x1962
    CALL 0x2133 ; main.c:368      CALL c_636C69636B
.org 0x1965
    LD16 RP0,[0x88F7] ; main.c:369      LD16 RP0,[c_6576656E745F73657269616C]
.org 0x1969
    MOV16 RP2,RP0 ; main.c:370      MOV16 RP2,RP0
.org 0x196B
    INC16 RP0 ; main.c:371      INC16 RP0
.org 0x196D
    ST16 [0x88F7],RP0 ; main.c:372      ST16 [c_6576656E745F73657269616C+0],RP0
.org 0x1971
    MOV16 RP0,RP2 ; main.c:373      MOV16 RP0,RP2
.org 0x1973
    LDXI16 RP0,[RP3+2] ; main.c:376      LDXI16 RP0,[RP3+2]
.org 0x1976
    STXI16 [RP3+4],RP0 ; main.c:377      STXI16 [RP3+4],RP0
.org 0x1979
    LD R0,[0x8959] ; main.c:381      LD R0,[c_70656E64696E67]
.org 0x197D
    LDI R1,0x00 ; main.c:382      LDI R1,0
.org 0x1980
    OR R0,R1 ; main.c:383      OR R0,R1
.org 0x1982
    BEQ +3 ; main.c:384      BEQ L_37
.org 0x1984
    CALL 0x22EB ; main.c:386      CALL c_666C7573685F64616D616765
.org 0x1987
    JMP 0x1803 ; main.c:391      JMP L_9
.org 0x198A
    CALL 0x0FA0 ; main.c:395      CALL c_61686E385F617564696F5F73746F70
.org 0x198D
    CALL 0x0F91 ; main.c:396      CALL c_61686E385F746578745F7265736574
.org 0x1990
    LDI16 RP0,0x0000 ; main.c:397      LDI16 RP0,0x0000
.org 0x1994
    JR +4 ; main.c:398      JR L_1
.org 0x1996
    LDI16 RP0,0x0000 ; main.c:400      LDI16 RP0,0
.org 0x199A
    LDI16 RP1,0x000A ; main.c:402      LDI16 RP1,10
.org 0x199E
    ADD16 RP3,RP1 ; main.c:403      ADD16 RP3,RP1
.org 0x19A0
    RET ; main.c:404      RET
.org 0x19A1
    HALT ; main.c:406      HALT
.org 0x19A2
    JR -3 ; main.c:407      JR __frame_fault
.org 0x19A4
    LDI16 RP0,0x8968 ; render.c:32      LDI16 RP0,c_6465736B746F705F637572736F72
.org 0x19A8
    LDI16 RP1,0x20C7 ; render.c:33      LDI16 RP1,init_0
.org 0x19AC
    LDI16 RP2,0x0020 ; render.c:34      LDI16 RP2,32
.org 0x19B0
    PUSH16 RP3 ; render.c:35      PUSH16 RP3
.org 0x19B2
    LDX R6,[RP1] ; render.c:37      LDX R6,[RP1]
.org 0x19B4
    STX [RP0],R6 ; render.c:38      STX [RP0],R6
.org 0x19B6
    INC16 RP0 ; render.c:39      INC16 RP0
.org 0x19B8
    INC16 RP1 ; render.c:40      INC16 RP1
.org 0x19BA
    DEC16 RP2 ; render.c:41      DEC16 RP2
.org 0x19BC
    BNE -12 ; render.c:42      BNE L_1
.org 0x19BE
    POP16 RP3 ; render.c:43      POP16 RP3
.org 0x19C0
    RET ; render.c:44      RET
.org 0x19C1
    LDI16 RP1,0x0016 ; render.c:48      LDI16 RP1,22
.org 0x19C5
    SUB16 RP3,RP1 ; render.c:49      SUB16 RP3,RP1
.org 0x19C7
    LDI16 RP1,0xA000 ; render.c:50      LDI16 RP1,0xA000
.org 0x19CB
    CMP16 RP3,RP1 ; render.c:51      CMP16 RP3,RP1
.org 0x19CD
    BHS +3 ; render.c:52      BHS +3
.org 0x19CF
    JMP 0x20A9 ; render.c:53      JMP __frame_fault
.org 0x19D2
    LDS16 RP0,[SP+10] ; render.c:54      LDS16 RP0,[SP+10]
.org 0x19D5
    STXI16 [RP3+0],RP0 ; render.c:55      STXI16 [RP3+0],RP0
.org 0x19D8
    LDS16 RP0,[SP+8] ; render.c:56      LDS16 RP0,[SP+8]
.org 0x19DB
    STXI16 [RP3+2],RP0 ; render.c:57      STXI16 [RP3+2],RP0
.org 0x19DE
    LDS16 RP0,[SP+6] ; render.c:58      LDS16 RP0,[SP+6]
.org 0x19E1
    STXI16 [RP3+4],RP0 ; render.c:59      STXI16 [RP3+4],RP0
.org 0x19E4
    LDS16 RP0,[SP+4] ; render.c:60      LDS16 RP0,[SP+4]
.org 0x19E7
    STXI [RP3+6],R0 ; render.c:61      STXI [RP3+6],R0
.org 0x19EA
    LDS16 RP0,[SP+2] ; render.c:62      LDS16 RP0,[SP+2]
.org 0x19ED
    STXI [RP3+7],R0 ; render.c:63      STXI [RP3+7],R0
.org 0x19F0
    LDXI16 RP0,[RP3+2] ; render.c:76      LDXI16 RP0,[RP3+2]
.org 0x19F3
    LDI16 RP1,0x0008 ; render.c:77      LDI16 RP1,0x0008
.org 0x19F7
    ADD16 RP0,RP1 ; render.c:78      ADD16 RP0,RP1
.org 0x19F9
    LD16 RP1,[0x8962] ; render.c:79      LD16 RP1,[c_637930]
.org 0x19FD
    CMP16 RP0,RP1 ; render.c:80      CMP16 RP0,RP1
.org 0x19FF
    BLE +31 ; render.c:81      BLE L_17
.org 0x1A01
    LDXI16 RP0,[RP3+2] ; render.c:83      LDXI16 RP0,[RP3+2]
.org 0x1A04
    LD16 RP1,[0x8966] ; render.c:84      LD16 RP1,[c_637931]
.org 0x1A08
    CMP16 RP0,RP1 ; render.c:85      CMP16 RP0,RP1
.org 0x1A0A
    LDI16 RP0,0x0001 ; render.c:86      LDI16 RP0,1
.org 0x1A0E
    BGE +4 ; render.c:87      BGE +4
.org 0x1A10
    LDI16 RP0,0x0000 ; render.c:88      LDI16 RP0,0
.org 0x1A14
    OR R0,R1 ; render.c:89      OR R0,R1
.org 0x1A16
    LDI16 RP0,0x0000 ; render.c:90      LDI16 RP0,0
.org 0x1A1A
    BEQ +2 ; render.c:91      BEQ +2
.org 0x1A1C
    INC16 RP0 ; render.c:92      INC16 RP0
.org 0x1A1E
    JR +4 ; render.c:93      JR L_18
.org 0x1A20
    LDI16 RP0,0x0001 ; render.c:95      LDI16 RP0,1
.org 0x1A24
    OR R0,R1 ; render.c:97      OR R0,R1
.org 0x1A26
    BEQ +7 ; render.c:98      BEQ L_15
.org 0x1A28
    LDI16 RP0,0x0000 ; render.c:100      LDI16 RP0,0
.org 0x1A2C
    JMP 0x1CA8 ; render.c:101      JMP L_2
.org 0x1A2F
    LDI16 RP0,0xF107 ; render.c:104      LDI16 RP0,0xF107
.org 0x1A33
    PUSH16 RP0 ; render.c:105      PUSH16 RP0
.org 0x1A35
    LDI16 RP0,0x0001 ; render.c:106      LDI16 RP0,0x0001
.org 0x1A39
    LDI R1,0x00 ; render.c:107      LDI R1,0
.org 0x1A3C
    POP16 RP1 ; render.c:108      POP16 RP1
.org 0x1A3E
    STX [RP1],R0 ; render.c:109      STX [RP1],R0
.org 0x1A40
    LDXI16 RP0,[RP3+4] ; render.c:112      LDXI16 RP0,[RP3+4]
.org 0x1A43
    LDX R0,[RP0] ; render.c:113      LDX R0,[RP0]
.org 0x1A45
    LDI R1,0x00 ; render.c:114      LDI R1,0
.org 0x1A48
    OR R0,R1 ; render.c:115      OR R0,R1
.org 0x1A4A
    BEQ +31 ; render.c:116      BEQ L_23
.org 0x1A4C
    LDXI16 RP0,[RP3+0] ; render.c:118      LDXI16 RP0,[RP3+0]
.org 0x1A4F
    LD16 RP1,[0x8964] ; render.c:119      LD16 RP1,[c_637831]
.org 0x1A53
    CMP16 RP0,RP1 ; render.c:120      CMP16 RP0,RP1
.org 0x1A55
    LDI16 RP0,0x0001 ; render.c:121      LDI16 RP0,1
.org 0x1A59
    BLT +4 ; render.c:122      BLT +4
.org 0x1A5B
    LDI16 RP0,0x0000 ; render.c:123      LDI16 RP0,0
.org 0x1A5F
    OR R0,R1 ; render.c:124      OR R0,R1
.org 0x1A61
    LDI16 RP0,0x0000 ; render.c:125      LDI16 RP0,0
.org 0x1A65
    BEQ +2 ; render.c:126      BEQ +2
.org 0x1A67
    INC16 RP0 ; render.c:127      INC16 RP0
.org 0x1A69
    JR +4 ; render.c:128      JR L_24
.org 0x1A6B
    LDI16 RP0,0x0000 ; render.c:130      LDI16 RP0,0
.org 0x1A6F
    OR R0,R1 ; render.c:132      OR R0,R1
.org 0x1A71
    BNE +3 ; render.c:133      BNE +3
.org 0x1A73
    JMP 0x1CA4 ; render.c:134      JMP L_22
.org 0x1A76
    LDXI16 RP0,[RP3+4] ; render.c:136      LDXI16 RP0,[RP3+4]
.org 0x1A79
    MOV16 RP2,RP0 ; render.c:137      MOV16 RP2,RP0
.org 0x1A7B
    INC16 RP0 ; render.c:138      INC16 RP0
.org 0x1A7D
    STXI16 [RP3+4],RP0 ; render.c:139      STXI16 [RP3+4],RP0
.org 0x1A80
    MOV16 RP0,RP2 ; render.c:140      MOV16 RP0,RP2
.org 0x1A82
    LDX R0,[RP0] ; render.c:141      LDX R0,[RP0]
.org 0x1A84
    LDI R1,0x00 ; render.c:142      LDI R1,0
.org 0x1A87
    LDI R1,0x00 ; render.c:143      LDI R1,0
.org 0x1A8A
    LDI R1,0x00 ; render.c:144      LDI R1,0
.org 0x1A8D
    STXI [RP3+8],R0 ; render.c:145      STXI [RP3+8],R0
.org 0x1A90
    LDXI R0,[RP3+8] ; render.c:146      LDXI R0,[RP3+8]
.org 0x1A93
    LDI R1,0x00 ; render.c:147      LDI R1,0
.org 0x1A96
    LDI16 RP1,0x007F ; render.c:148      LDI16 RP1,0x007F
.org 0x1A9A
    CMP16 RP0,RP1 ; render.c:149      CMP16 RP0,RP1
.org 0x1A9C
    BLE +10 ; render.c:150      BLE L_26
.org 0x1A9E
    LDI16 RP0,0x003F ; render.c:152      LDI16 RP0,0x003F
.org 0x1AA2
    LDI R1,0x00 ; render.c:153      LDI R1,0
.org 0x1AA5
    STXI [RP3+8],R0 ; render.c:154      STXI [RP3+8],R0
.org 0x1AA8
    LDXI R0,[RP3+8] ; render.c:156      LDXI R0,[RP3+8]
.org 0x1AAB
    LDI R1,0x00 ; render.c:157      LDI R1,0
.org 0x1AAE
    SHL R0 ; render.c:158      SHL R0
.org 0x1AB0
    RCL R1 ; render.c:159      RCL R1
.org 0x1AB2
    SHL R0 ; render.c:160      SHL R0
.org 0x1AB4
    RCL R1 ; render.c:161      RCL R1
.org 0x1AB6
    SHL R0 ; render.c:162      SHL R0
.org 0x1AB8
    RCL R1 ; render.c:163      RCL R1
.org 0x1ABA
    STXI16 [RP3+14],RP0 ; render.c:164      STXI16 [RP3+14],RP0
.org 0x1ABD
    LDXI16 RP0,[RP3+0] ; render.c:166      LDXI16 RP0,[RP3+0]
.org 0x1AC0
    LDI16 RP1,0x0006 ; render.c:167      LDI16 RP1,0x0006
.org 0x1AC4
    ADD16 RP0,RP1 ; render.c:168      ADD16 RP0,RP1
.org 0x1AC6
    LD16 RP1,[0x8960] ; render.c:169      LD16 RP1,[c_637830]
.org 0x1ACA
    CMP16 RP0,RP1 ; render.c:170      CMP16 RP0,RP1
.org 0x1ACC
    BGT +3 ; render.c:171      BGT +3
.org 0x1ACE
    JMP 0x1C95 ; render.c:172      JMP L_28
.org 0x1AD1
    LDI16 RP0,0x0000 ; render.c:173      LDI16 RP0,0x0000
.org 0x1AD5
    LDI R1,0x00 ; render.c:174      LDI R1,0
.org 0x1AD8
    STXI [RP3+10],R0 ; render.c:175      STXI [RP3+10],R0
.org 0x1ADB
    LDXI R0,[RP3+10] ; render.c:177      LDXI R0,[RP3+10]
.org 0x1ADE
    LDI R1,0x00 ; render.c:178      LDI R1,0
.org 0x1AE1
    LDI16 RP1,0x0008 ; render.c:179      LDI16 RP1,0x0008
.org 0x1AE5
    CMP16 RP0,RP1 ; render.c:180      CMP16 RP0,RP1
.org 0x1AE7
    BLT +3 ; render.c:181      BLT +3
.org 0x1AE9
    JMP 0x1C95 ; render.c:182      JMP L_34
.org 0x1AEC
    LDXI16 RP0,[RP3+2] ; render.c:184      LDXI16 RP0,[RP3+2]
.org 0x1AEF
    LDXI R2,[RP3+10] ; render.c:185      LDXI R2,[RP3+10]
.org 0x1AF2
    LDI R3,0x00 ; render.c:186      LDI R3,0
.org 0x1AF5
    ADD16 RP0,RP1 ; render.c:187      ADD16 RP0,RP1
.org 0x1AF7
    STXI16 [RP3+20],RP0 ; render.c:188      STXI16 [RP3+20],RP0
.org 0x1AFA
    LDXI16 RP0,[RP3+20] ; render.c:189      LDXI16 RP0,[RP3+20]
.org 0x1AFD
    LD16 RP1,[0x8962] ; render.c:190      LD16 RP1,[c_637930]
.org 0x1B01
    CMP16 RP0,RP1 ; render.c:191      CMP16 RP0,RP1
.org 0x1B03
    BLT +31 ; render.c:192      BLT L_38
.org 0x1B05
    LDXI16 RP0,[RP3+20] ; render.c:194      LDXI16 RP0,[RP3+20]
.org 0x1B08
    LD16 RP1,[0x8966] ; render.c:195      LD16 RP1,[c_637931]
.org 0x1B0C
    CMP16 RP0,RP1 ; render.c:196      CMP16 RP0,RP1
.org 0x1B0E
    LDI16 RP0,0x0001 ; render.c:197      LDI16 RP0,1
.org 0x1B12
    BGE +4 ; render.c:198      BGE +4
.org 0x1B14
    LDI16 RP0,0x0000 ; render.c:199      LDI16 RP0,0
.org 0x1B18
    OR R0,R1 ; render.c:200      OR R0,R1
.org 0x1B1A
    LDI16 RP0,0x0000 ; render.c:201      LDI16 RP0,0
.org 0x1B1E
    BEQ +2 ; render.c:202      BEQ +2
.org 0x1B20
    INC16 RP0 ; render.c:203      INC16 RP0
.org 0x1B22
    JR +4 ; render.c:204      JR L_39
.org 0x1B24
    LDI16 RP0,0x0001 ; render.c:206      LDI16 RP0,1
.org 0x1B28
    OR R0,R1 ; render.c:208      OR R0,R1
.org 0x1B2A
    BEQ +3 ; render.c:209      BEQ L_36
.org 0x1B2C
    JMP 0x1C80 ; render.c:211      JMP L_33
.org 0x1B2F
    LDI16 RP0,0x83A1 ; render.c:214      LDI16 RP0,c_666F6E74
.org 0x1B33
    PUSH16 RP0 ; render.c:215      PUSH16 RP0
.org 0x1B35
    LDXI16 RP0,[RP3+14] ; render.c:216      LDXI16 RP0,[RP3+14]
.org 0x1B38
    LDXI R2,[RP3+10] ; render.c:217      LDXI R2,[RP3+10]
.org 0x1B3B
    LDI R3,0x00 ; render.c:218      LDI R3,0
.org 0x1B3E
    ADD16 RP0,RP1 ; render.c:219      ADD16 RP0,RP1
.org 0x1B40
    MOV16 RP1,RP0 ; render.c:220      MOV16 RP1,RP0
.org 0x1B42
    POP16 RP0 ; render.c:221      POP16 RP0
.org 0x1B44
    ADD16 RP0,RP1 ; render.c:222      ADD16 RP0,RP1
.org 0x1B46
    LDX R0,[RP0] ; render.c:223      LDX R0,[RP0]
.org 0x1B48
    LDI R1,0x00 ; render.c:224      LDI R1,0
.org 0x1B4B
    LDI R1,0x00 ; render.c:225      LDI R1,0
.org 0x1B4E
    STXI [RP3+9],R0 ; render.c:226      STXI [RP3+9],R0
.org 0x1B51
    LDXI16 RP0,[RP3+20] ; render.c:227      LDXI16 RP0,[RP3+20]
.org 0x1B54
    LDI16 RP1,0x00A0 ; render.c:228      LDI16 RP1,0x00A0
.org 0x1B58
    CALL 0x20AC ; render.c:229      CALL __mul
.org 0x1B5B
    PUSH16 RP0 ; render.c:230      PUSH16 RP0
.org 0x1B5D
    LDXI16 RP0,[RP3+0] ; render.c:231      LDXI16 RP0,[RP3+0]
.org 0x1B60
    SAR R1 ; render.c:232      SAR R1
.org 0x1B62
    RCR R0 ; render.c:233      RCR R0
.org 0x1B64
    MOV16 RP1,RP0 ; render.c:234      MOV16 RP1,RP0
.org 0x1B66
    POP16 RP0 ; render.c:235      POP16 RP0
.org 0x1B68
    ADD16 RP0,RP1 ; render.c:236      ADD16 RP0,RP1
.org 0x1B6A
    STXI16 [RP3+16],RP0 ; render.c:237      STXI16 [RP3+16],RP0
.org 0x1B6D
    LDI16 RP0,0x0000 ; render.c:239      LDI16 RP0,0x0000
.org 0x1B71
    LDI R1,0x00 ; render.c:240      LDI R1,0
.org 0x1B74
    STXI [RP3+13],R0 ; render.c:241      STXI [RP3+13],R0
.org 0x1B77
    LDXI R0,[RP3+13] ; render.c:243      LDXI R0,[RP3+13]
.org 0x1B7A
    LDI R1,0x00 ; render.c:244      LDI R1,0
.org 0x1B7D
    LDI16 RP1,0x0003 ; render.c:245      LDI16 RP1,0x0003
.org 0x1B81
    CMP16 RP0,RP1 ; render.c:246      CMP16 RP0,RP1
.org 0x1B83
    BLT +3 ; render.c:247      BLT +3
.org 0x1B85
    JMP 0x1C80 ; render.c:248      JMP L_43
.org 0x1B88
    LDXI16 RP0,[RP3+0] ; render.c:249      LDXI16 RP0,[RP3+0]
.org 0x1B8B
    PUSH16 RP0 ; render.c:250      PUSH16 RP0
.org 0x1B8D
    LDXI R0,[RP3+13] ; render.c:251      LDXI R0,[RP3+13]
.org 0x1B90
    LDI R1,0x00 ; render.c:252      LDI R1,0
.org 0x1B93
    SHL R0 ; render.c:253      SHL R0
.org 0x1B95
    RCL R1 ; render.c:254      RCL R1
.org 0x1B97
    MOV16 RP1,RP0 ; render.c:255      MOV16 RP1,RP0
.org 0x1B99
    POP16 RP0 ; render.c:256      POP16 RP0
.org 0x1B9B
    ADD16 RP0,RP1 ; render.c:257      ADD16 RP0,RP1
.org 0x1B9D
    STXI16 [RP3+18],RP0 ; render.c:258      STXI16 [RP3+18],RP0
.org 0x1BA0
    LDXI16 RP0,[RP3+18] ; render.c:259      LDXI16 RP0,[RP3+18]
.org 0x1BA3
    LD16 RP1,[0x8960] ; render.c:260      LD16 RP1,[c_637830]
.org 0x1BA7
    CMP16 RP0,RP1 ; render.c:261      CMP16 RP0,RP1
.org 0x1BA9
    BLT +31 ; render.c:262      BLT L_47
.org 0x1BAB
    LDXI16 RP0,[RP3+18] ; render.c:264      LDXI16 RP0,[RP3+18]
.org 0x1BAE
    LD16 RP1,[0x8964] ; render.c:265      LD16 RP1,[c_637831]
.org 0x1BB2
    CMP16 RP0,RP1 ; render.c:266      CMP16 RP0,RP1
.org 0x1BB4
    LDI16 RP0,0x0001 ; render.c:267      LDI16 RP0,1
.org 0x1BB8
    BLT +4 ; render.c:268      BLT +4
.org 0x1BBA
    LDI16 RP0,0x0000 ; render.c:269      LDI16 RP0,0
.org 0x1BBE
    OR R0,R1 ; render.c:270      OR R0,R1
.org 0x1BC0
    LDI16 RP0,0x0000 ; render.c:271      LDI16 RP0,0
.org 0x1BC4
    BEQ +2 ; render.c:272      BEQ +2
.org 0x1BC6
    INC16 RP0 ; render.c:273      INC16 RP0
.org 0x1BC8
    JR +4 ; render.c:274      JR L_48
.org 0x1BCA
    LDI16 RP0,0x0000 ; render.c:276      LDI16 RP0,0
.org 0x1BCE
    OR R0,R1 ; render.c:278      OR R0,R1
.org 0x1BD0
    BNE +3 ; render.c:279      BNE +3
.org 0x1BD2
    JMP 0x1C57 ; render.c:280      JMP L_45
.org 0x1BD5
    LDXI R0,[RP3+9] ; render.c:282      LDXI R0,[RP3+9]
.org 0x1BD8
    LDI R1,0x00 ; render.c:283      LDI R1,0
.org 0x1BDB
    ANDI R0,0x40 ; render.c:284      ANDI R0,64
.org 0x1BDE
    LDI R1,0x00 ; render.c:285      LDI R1,0
.org 0x1BE1
    OR R0,R1 ; render.c:286      OR R0,R1
.org 0x1BE3
    BEQ +8 ; render.c:287      BEQ L_50
.org 0x1BE5
    LDXI R0,[RP3+6] ; render.c:289      LDXI R0,[RP3+6]
.org 0x1BE8
    LDI R1,0x00 ; render.c:290      LDI R1,0
.org 0x1BEB
    JR +6 ; render.c:291      JR L_51
.org 0x1BED
    LDXI R0,[RP3+7] ; render.c:293      LDXI R0,[RP3+7]
.org 0x1BF0
    LDI R1,0x00 ; render.c:294      LDI R1,0
.org 0x1BF3
    LDI R1,0x00 ; render.c:296      LDI R1,0
.org 0x1BF6
    STXI [RP3+11],R0 ; render.c:297      STXI [RP3+11],R0
.org 0x1BF9
    LDXI R0,[RP3+9] ; render.c:298      LDXI R0,[RP3+9]
.org 0x1BFC
    LDI R1,0x00 ; render.c:299      LDI R1,0
.org 0x1BFF
    ANDI R0,0x20 ; render.c:300      ANDI R0,32
.org 0x1C02
    LDI R1,0x00 ; render.c:301      LDI R1,0
.org 0x1C05
    OR R0,R1 ; render.c:302      OR R0,R1
.org 0x1C07
    BEQ +8 ; render.c:303      BEQ L_52
.org 0x1C09
    LDXI R0,[RP3+6] ; render.c:305      LDXI R0,[RP3+6]
.org 0x1C0C
    LDI R1,0x00 ; render.c:306      LDI R1,0
.org 0x1C0F
    JR +6 ; render.c:307      JR L_53
.org 0x1C11
    LDXI R0,[RP3+7] ; render.c:309      LDXI R0,[RP3+7]
.org 0x1C14
    LDI R1,0x00 ; render.c:310      LDI R1,0
.org 0x1C17
    LDI R1,0x00 ; render.c:312      LDI R1,0
.org 0x1C1A
    STXI [RP3+12],R0 ; render.c:313      STXI [RP3+12],R0
.org 0x1C1D
    LDXI16 RP0,[RP3+16] ; render.c:314      LDXI16 RP0,[RP3+16]
.org 0x1C20
    LDXI R2,[RP3+13] ; render.c:315      LDXI R2,[RP3+13]
.org 0x1C23
    LDI R3,0x00 ; render.c:316      LDI R3,0
.org 0x1C26
    ADD16 RP0,RP1 ; render.c:317      ADD16 RP0,RP1
.org 0x1C28
    PUSH16 RP0 ; render.c:318      PUSH16 RP0
.org 0x1C2A
    CALL 0x205F ; render.c:319      CALL fn_address_104
.org 0x1C2D
    ADJSP +2 ; render.c:320      ADJSP +2
.org 0x1C2F
    LDI16 RP0,0xF106 ; render.c:321      LDI16 RP0,0xF106
.org 0x1C33
    PUSH16 RP0 ; render.c:322      PUSH16 RP0
.org 0x1C35
    LDXI R0,[RP3+11] ; render.c:323      LDXI R0,[RP3+11]
.org 0x1C38
    LDI R1,0x00 ; render.c:324      LDI R1,0
.org 0x1C3B
    LDI R2,0x04 ; render.c:325      LDI R2,4
.org 0x1C3E
    SHL R0 ; render.c:327      SHL R0
.org 0x1C40
    RCL R1 ; render.c:328      RCL R1
.org 0x1C42
    DEC R2 ; render.c:329      DEC R2
.org 0x1C44
    BNE -8 ; render.c:330      BNE L_54
.org 0x1C46
    LDXI R2,[RP3+12] ; render.c:331      LDXI R2,[RP3+12]
.org 0x1C49
    LDI R3,0x00 ; render.c:332      LDI R3,0
.org 0x1C4C
    OR R0,R2 ; render.c:333      OR R0,R2
.org 0x1C4E
    OR R1,R3 ; render.c:334      OR R1,R3
.org 0x1C50
    LDI R1,0x00 ; render.c:335      LDI R1,0
.org 0x1C53
    POP16 RP1 ; render.c:336      POP16 RP1
.org 0x1C55
    STX [RP1],R0 ; render.c:337      STX [RP1],R0
.org 0x1C57
    LDXI R0,[RP3+9] ; render.c:341      LDXI R0,[RP3+9]
.org 0x1C5A
    LDI R1,0x00 ; render.c:342      LDI R1,0
.org 0x1C5D
    SHL R0 ; render.c:343      SHL R0
.org 0x1C5F
    RCL R1 ; render.c:344      RCL R1
.org 0x1C61
    SHL R0 ; render.c:345      SHL R0
.org 0x1C63
    RCL R1 ; render.c:346      RCL R1
.org 0x1C65
    LDI R1,0x00 ; render.c:347      LDI R1,0
.org 0x1C68
    STXI [RP3+9],R0 ; render.c:348      STXI [RP3+9],R0
.org 0x1C6B
    LDXI R0,[RP3+13] ; render.c:352      LDXI R0,[RP3+13]
.org 0x1C6E
    LDI R1,0x00 ; render.c:353      LDI R1,0
.org 0x1C71
    MOV16 RP2,RP0 ; render.c:354      MOV16 RP2,RP0
.org 0x1C73
    INC16 RP0 ; render.c:355      INC16 RP0
.org 0x1C75
    LDI R1,0x00 ; render.c:356      LDI R1,0
.org 0x1C78
    STXI [RP3+13],R0 ; render.c:357      STXI [RP3+13],R0
.org 0x1C7B
    MOV16 RP0,RP2 ; render.c:358      MOV16 RP0,RP2
.org 0x1C7D
    JMP 0x1B77 ; render.c:359      JMP L_41
.org 0x1C80
    LDXI R0,[RP3+10] ; render.c:365      LDXI R0,[RP3+10]
.org 0x1C83
    LDI R1,0x00 ; render.c:366      LDI R1,0
.org 0x1C86
    MOV16 RP2,RP0 ; render.c:367      MOV16 RP2,RP0
.org 0x1C88
    INC16 RP0 ; render.c:368      INC16 RP0
.org 0x1C8A
    LDI R1,0x00 ; render.c:369      LDI R1,0
.org 0x1C8D
    STXI [RP3+10],R0 ; render.c:370      STXI [RP3+10],R0
.org 0x1C90
    MOV16 RP0,RP2 ; render.c:371      MOV16 RP0,RP2
.org 0x1C92
    JMP 0x1ADB ; render.c:372      JMP L_32
.org 0x1C95
    LDXI16 RP0,[RP3+0] ; render.c:378      LDXI16 RP0,[RP3+0]
.org 0x1C98
    LDI16 RP1,0x0006 ; render.c:379      LDI16 RP1,0x0006
.org 0x1C9C
    ADD16 RP0,RP1 ; render.c:380      ADD16 RP0,RP1
.org 0x1C9E
    STXI16 [RP3+0],RP0 ; render.c:381      STXI16 [RP3+0],RP0
.org 0x1CA1
    JMP 0x1A40 ; render.c:385      JMP L_20
.org 0x1CA4
    LDI16 RP0,0x0000 ; render.c:389      LDI16 RP0,0
.org 0x1CA8
    LDI16 RP1,0x0016 ; render.c:391      LDI16 RP1,22
.org 0x1CAC
    ADD16 RP3,RP1 ; render.c:392      ADD16 RP3,RP1
.org 0x1CAE
    RET ; render.c:393      RET
.org 0x1CAF
    LDI16 RP1,0x0022 ; render.c:397      LDI16 RP1,34
.org 0x1CB3
    SUB16 RP3,RP1 ; render.c:398      SUB16 RP3,RP1
.org 0x1CB5
    LDI16 RP1,0xA000 ; render.c:399      LDI16 RP1,0xA000
.org 0x1CB9
    CMP16 RP3,RP1 ; render.c:400      CMP16 RP3,RP1
.org 0x1CBB
    BHS +3 ; render.c:401      BHS +3
.org 0x1CBD
    JMP 0x20A9 ; render.c:402      JMP __frame_fault
.org 0x1CC0
    LDS16 RP0,[SP+10] ; render.c:403      LDS16 RP0,[SP+10]
.org 0x1CC3
    STXI16 [RP3+0],RP0 ; render.c:404      STXI16 [RP3+0],RP0
.org 0x1CC6
    LDS16 RP0,[SP+8] ; render.c:405      LDS16 RP0,[SP+8]
.org 0x1CC9
    STXI16 [RP3+2],RP0 ; render.c:406      STXI16 [RP3+2],RP0
.org 0x1CCC
    LDS16 RP0,[SP+6] ; render.c:407      LDS16 RP0,[SP+6]
.org 0x1CCF
    STXI16 [RP3+4],RP0 ; render.c:408      STXI16 [RP3+4],RP0
.org 0x1CD2
    LDS16 RP0,[SP+4] ; render.c:409      LDS16 RP0,[SP+4]
.org 0x1CD5
    STXI16 [RP3+6],RP0 ; render.c:410      STXI16 [RP3+6],RP0
.org 0x1CD8
    LDS16 RP0,[SP+2] ; render.c:411      LDS16 RP0,[SP+2]
.org 0x1CDB
    STXI [RP3+8],R0 ; render.c:412      STXI [RP3+8],R0
.org 0x1CDE
    LDI16 RP0,0x0000 ; render.c:417      LDI16 RP0,0x0000
.org 0x1CE2
    LDI R1,0x00 ; render.c:418      LDI R1,0
.org 0x1CE5
    STXI [RP3+33],R0 ; render.c:419      STXI [RP3+33],R0
.org 0x1CE8
    LDXI R0,[RP3+33] ; render.c:421      LDXI R0,[RP3+33]
.org 0x1CEB
    LDI R1,0x00 ; render.c:422      LDI R1,0
.org 0x1CEE
    LDI16 RP1,0x0017 ; render.c:423      LDI16 RP1,0x0017
.org 0x1CF2
    CMP16 RP0,RP1 ; render.c:424      CMP16 RP0,RP1
.org 0x1CF4
    BGE +28 ; render.c:425      BGE L_64
.org 0x1CF6
    LDXI16 RP0,[RP3+6] ; render.c:427      LDXI16 RP0,[RP3+6]
.org 0x1CF9
    LDXI R2,[RP3+33] ; render.c:428      LDXI R2,[RP3+33]
.org 0x1CFC
    LDI R3,0x00 ; render.c:429      LDI R3,0
.org 0x1CFF
    ADD16 RP0,RP1 ; render.c:430      ADD16 RP0,RP1
.org 0x1D01
    LDX R0,[RP0] ; render.c:431      LDX R0,[RP0]
.org 0x1D03
    LDI R1,0x00 ; render.c:432      LDI R1,0
.org 0x1D06
    OR R0,R1 ; render.c:433      OR R0,R1
.org 0x1D08
    LDI16 RP0,0x0000 ; render.c:434      LDI16 RP0,0
.org 0x1D0C
    BEQ +2 ; render.c:435      BEQ +2
.org 0x1D0E
    INC16 RP0 ; render.c:436      INC16 RP0
.org 0x1D10
    JR +4 ; render.c:437      JR L_65
.org 0x1D12
    LDI16 RP0,0x0000 ; render.c:439      LDI16 RP0,0
.org 0x1D16
    OR R0,R1 ; render.c:441      OR R0,R1
.org 0x1D18
    BEQ +59 ; render.c:442      BEQ L_63
.org 0x1D1A
    LDI16 RP0,0x0009 ; render.c:444      LDI16 RP0,9
.org 0x1D1E
    ADD16 RP0,RP3 ; render.c:445      ADD16 RP0,RP3
.org 0x1D20
    LDXI R2,[RP3+33] ; render.c:446      LDXI R2,[RP3+33]
.org 0x1D23
    LDI R3,0x00 ; render.c:447      LDI R3,0
.org 0x1D26
    ADD16 RP0,RP1 ; render.c:448      ADD16 RP0,RP1
.org 0x1D28
    PUSH16 RP0 ; render.c:449      PUSH16 RP0
.org 0x1D2A
    LDXI16 RP0,[RP3+6] ; render.c:450      LDXI16 RP0,[RP3+6]
.org 0x1D2D
    LDXI R2,[RP3+33] ; render.c:451      LDXI R2,[RP3+33]
.org 0x1D30
    LDI R3,0x00 ; render.c:452      LDI R3,0
.org 0x1D33
    ADD16 RP0,RP1 ; render.c:453      ADD16 RP0,RP1
.org 0x1D35
    LDX R0,[RP0] ; render.c:454      LDX R0,[RP0]
.org 0x1D37
    LDI R1,0x00 ; render.c:455      LDI R1,0
.org 0x1D3A
    LDI R1,0x00 ; render.c:456      LDI R1,0
.org 0x1D3D
    POP16 RP1 ; render.c:457      POP16 RP1
.org 0x1D3F
    STX [RP1],R0 ; render.c:458      STX [RP1],R0
.org 0x1D41
    LDXI R0,[RP3+33] ; render.c:460      LDXI R0,[RP3+33]
.org 0x1D44
    LDI R1,0x00 ; render.c:461      LDI R1,0
.org 0x1D47
    MOV16 RP2,RP0 ; render.c:462      MOV16 RP2,RP0
.org 0x1D49
    INC16 RP0 ; render.c:463      INC16 RP0
.org 0x1D4B
    LDI R1,0x00 ; render.c:464      LDI R1,0
.org 0x1D4E
    STXI [RP3+33],R0 ; render.c:465      STXI [RP3+33],R0
.org 0x1D51
    MOV16 RP0,RP2 ; render.c:466      MOV16 RP0,RP2
.org 0x1D53
    JR -109 ; render.c:467      JR L_61
.org 0x1D55
    LDI16 RP0,0x0009 ; render.c:470      LDI16 RP0,9
.org 0x1D59
    ADD16 RP0,RP3 ; render.c:471      ADD16 RP0,RP3
.org 0x1D5B
    LDXI R2,[RP3+33] ; render.c:472      LDXI R2,[RP3+33]
.org 0x1D5E
    LDI R3,0x00 ; render.c:473      LDI R3,0
.org 0x1D61
    ADD16 RP0,RP1 ; render.c:474      ADD16 RP0,RP1
.org 0x1D63
    PUSH16 RP0 ; render.c:475      PUSH16 RP0
.org 0x1D65
    LDI16 RP0,0x0000 ; render.c:476      LDI16 RP0,0x0000
.org 0x1D69
    LDI R1,0x00 ; render.c:477      LDI R1,0
.org 0x1D6C
    POP16 RP1 ; render.c:478      POP16 RP1
.org 0x1D6E
    STX [RP1],R0 ; render.c:479      STX [RP1],R0
.org 0x1D70
    LDXI16 RP0,[RP3+0] ; render.c:481      LDXI16 RP0,[RP3+0]
.org 0x1D73
    PUSH16 RP0 ; render.c:482      PUSH16 RP0
.org 0x1D75
    LDXI16 RP0,[RP3+2] ; render.c:483      LDXI16 RP0,[RP3+2]
.org 0x1D78
    PUSH16 RP0 ; render.c:484      PUSH16 RP0
.org 0x1D7A
    LDXI16 RP0,[RP3+4] ; render.c:485      LDXI16 RP0,[RP3+4]
.org 0x1D7D
    PUSH16 RP0 ; render.c:486      PUSH16 RP0
.org 0x1D7F
    LDI16 RP0,0x000F ; render.c:487      LDI16 RP0,0x000F
.org 0x1D83
    PUSH16 RP0 ; render.c:488      PUSH16 RP0
.org 0x1D85
    LDI16 RP0,0x0000 ; render.c:489      LDI16 RP0,0x0000
.org 0x1D89
    LDI R1,0x00 ; render.c:490      LDI R1,0
.org 0x1D8C
    PUSH16 RP0 ; render.c:491      PUSH16 RP0
.org 0x1D8E
    CALL 0x2179 ; render.c:492      CALL c_626576656C
.org 0x1D91
    ADJSP +10 ; render.c:493      ADJSP +10
.org 0x1D93
    LDXI R0,[RP3+8] ; render.c:494      LDXI R0,[RP3+8]
.org 0x1D96
    LDI R1,0x00 ; render.c:495      LDI R1,0
.org 0x1D99
    OR R0,R1 ; render.c:496      OR R0,R1
.org 0x1D9B
    BEQ +49 ; render.c:497      BEQ L_66
.org 0x1D9D
    LDXI16 RP0,[RP3+0] ; render.c:499      LDXI16 RP0,[RP3+0]
.org 0x1DA0
    INC16 RP0 ; render.c:500      INC16 RP0
.org 0x1DA2
    INC16 RP0 ; render.c:501      INC16 RP0
.org 0x1DA4
    PUSH16 RP0 ; render.c:502      PUSH16 RP0
.org 0x1DA6
    LDXI16 RP0,[RP3+2] ; render.c:503      LDXI16 RP0,[RP3+2]
.org 0x1DA9
    INC16 RP0 ; render.c:504      INC16 RP0
.org 0x1DAB
    INC16 RP0 ; render.c:505      INC16 RP0
.org 0x1DAD
    PUSH16 RP0 ; render.c:506      PUSH16 RP0
.org 0x1DAF
    LDXI16 RP0,[RP3+4] ; render.c:507      LDXI16 RP0,[RP3+4]
.org 0x1DB2
    LDI16 RP1,0x0004 ; render.c:508      LDI16 RP1,0x0004
.org 0x1DB6
    SUB16 RP0,RP1 ; render.c:509      SUB16 RP0,RP1
.org 0x1DB8
    PUSH16 RP0 ; render.c:510      PUSH16 RP0
.org 0x1DBA
    LDI16 RP0,0x000B ; render.c:511      LDI16 RP0,0x000B
.org 0x1DBE
    PUSH16 RP0 ; render.c:512      PUSH16 RP0
.org 0x1DC0
    LDI16 RP0,0x0006 ; render.c:513      LDI16 RP0,0x0006
.org 0x1DC4
    LDI R1,0x00 ; render.c:514      LDI R1,0
.org 0x1DC7
    PUSH16 RP0 ; render.c:515      PUSH16 RP0
.org 0x1DC9
    CALL 0x216F ; render.c:516      CALL c_6672616D65
.org 0x1DCC
    ADJSP +10 ; render.c:517      ADJSP +10
.org 0x1DCE
    LDXI16 RP0,[RP3+0] ; render.c:519      LDXI16 RP0,[RP3+0]
.org 0x1DD1
    LDI16 RP1,0x0006 ; render.c:520      LDI16 RP1,0x0006
.org 0x1DD5
    ADD16 RP0,RP1 ; render.c:521      ADD16 RP0,RP1
.org 0x1DD7
    PUSH16 RP0 ; render.c:522      PUSH16 RP0
.org 0x1DD9
    LDXI16 RP0,[RP3+2] ; render.c:523      LDXI16 RP0,[RP3+2]
.org 0x1DDC
    LDI16 RP1,0x0004 ; render.c:524      LDI16 RP1,0x0004
.org 0x1DE0
    ADD16 RP0,RP1 ; render.c:525      ADD16 RP0,RP1
.org 0x1DE2
    PUSH16 RP0 ; render.c:526      PUSH16 RP0
.org 0x1DE4
    LDI16 RP0,0x0009 ; render.c:527      LDI16 RP0,9
.org 0x1DE8
    ADD16 RP0,RP3 ; render.c:528      ADD16 RP0,RP3
.org 0x1DEA
    PUSH16 RP0 ; render.c:529      PUSH16 RP0
.org 0x1DEC
    LDI16 RP0,0x000A ; render.c:530      LDI16 RP0,0x000A
.org 0x1DF0
    LDI R1,0x00 ; render.c:531      LDI R1,0
.org 0x1DF3
    PUSH16 RP0 ; render.c:532      PUSH16 RP0
.org 0x1DF5
    LDI16 RP0,0x0002 ; render.c:533      LDI16 RP0,0x0002
.org 0x1DF9
    LDI R1,0x00 ; render.c:534      LDI R1,0
.org 0x1DFC
    PUSH16 RP0 ; render.c:535      PUSH16 RP0
.org 0x1DFE
    CALL 0x19C1 ; render.c:536      CALL c_6C6162656C
.org 0x1E01
    ADJSP +10 ; render.c:537      ADJSP +10
.org 0x1E03
    LDI16 RP0,0x0000 ; render.c:539      LDI16 RP0,0
.org 0x1E07
    LDI16 RP1,0x0022 ; render.c:541      LDI16 RP1,34
.org 0x1E0B
    ADD16 RP3,RP1 ; render.c:542      ADD16 RP3,RP1
.org 0x1E0D
    RET ; render.c:543      RET
.org 0x1E0E
    LDI16 RP1,0x0022 ; render.c:547      LDI16 RP1,34
.org 0x1E12
    SUB16 RP3,RP1 ; render.c:548      SUB16 RP3,RP1
.org 0x1E14
    LDI16 RP1,0xA000 ; render.c:549      LDI16 RP1,0xA000
.org 0x1E18
    CMP16 RP3,RP1 ; render.c:550      CMP16 RP3,RP1
.org 0x1E1A
    BHS +3 ; render.c:551      BHS +3
.org 0x1E1C
    JMP 0x20A9 ; render.c:552      JMP __frame_fault
.org 0x1E1F
    LDS16 RP0,[SP+12] ; render.c:553      LDS16 RP0,[SP+12]
.org 0x1E22
    STXI16 [RP3+0],RP0 ; render.c:554      STXI16 [RP3+0],RP0
.org 0x1E25
    LDS16 RP0,[SP+10] ; render.c:555      LDS16 RP0,[SP+10]
.org 0x1E28
    STXI16 [RP3+2],RP0 ; render.c:556      STXI16 [RP3+2],RP0
.org 0x1E2B
    LDS16 RP0,[SP+8] ; render.c:557      LDS16 RP0,[SP+8]
.org 0x1E2E
    STXI16 [RP3+4],RP0 ; render.c:558      STXI16 [RP3+4],RP0
.org 0x1E31
    LDS16 RP0,[SP+6] ; render.c:559      LDS16 RP0,[SP+6]
.org 0x1E34
    STXI [RP3+6],R0 ; render.c:560      STXI [RP3+6],R0
.org 0x1E37
    LDS16 RP0,[SP+4] ; render.c:561      LDS16 RP0,[SP+4]
.org 0x1E3A
    STXI [RP3+7],R0 ; render.c:562      STXI [RP3+7],R0
.org 0x1E3D
    LDS16 RP0,[SP+2] ; render.c:563      LDS16 RP0,[SP+2]
.org 0x1E40
    STXI [RP3+8],R0 ; render.c:564      STXI [RP3+8],R0
.org 0x1E43
    LDI16 RP0,0x0000 ; render.c:569      LDI16 RP0,0x0000
.org 0x1E47
    LDI R1,0x00 ; render.c:570      LDI R1,0
.org 0x1E4A
    STXI [RP3+33],R0 ; render.c:571      STXI [RP3+33],R0
.org 0x1E4D
    LDXI R0,[RP3+33] ; render.c:573      LDXI R0,[RP3+33]
.org 0x1E50
    LDI R1,0x00 ; render.c:574      LDI R1,0
.org 0x1E53
    LDI16 RP1,0x0017 ; render.c:575      LDI16 RP1,0x0017
.org 0x1E57
    CMP16 RP0,RP1 ; render.c:576      CMP16 RP0,RP1
.org 0x1E59
    BGE +28 ; render.c:577      BGE L_77
.org 0x1E5B
    LDXI16 RP0,[RP3+4] ; render.c:579      LDXI16 RP0,[RP3+4]
.org 0x1E5E
    LDXI R2,[RP3+33] ; render.c:580      LDXI R2,[RP3+33]
.org 0x1E61
    LDI R3,0x00 ; render.c:581      LDI R3,0
.org 0x1E64
    ADD16 RP0,RP1 ; render.c:582      ADD16 RP0,RP1
.org 0x1E66
    LDX R0,[RP0] ; render.c:583      LDX R0,[RP0]
.org 0x1E68
    LDI R1,0x00 ; render.c:584      LDI R1,0
.org 0x1E6B
    OR R0,R1 ; render.c:585      OR R0,R1
.org 0x1E6D
    LDI16 RP0,0x0000 ; render.c:586      LDI16 RP0,0
.org 0x1E71
    BEQ +2 ; render.c:587      BEQ +2
.org 0x1E73
    INC16 RP0 ; render.c:588      INC16 RP0
.org 0x1E75
    JR +4 ; render.c:589      JR L_78
.org 0x1E77
    LDI16 RP0,0x0000 ; render.c:591      LDI16 RP0,0
.org 0x1E7B
    OR R0,R1 ; render.c:593      OR R0,R1
.org 0x1E7D
    BEQ +59 ; render.c:594      BEQ L_76
.org 0x1E7F
    LDI16 RP0,0x0009 ; render.c:596      LDI16 RP0,9
.org 0x1E83
    ADD16 RP0,RP3 ; render.c:597      ADD16 RP0,RP3
.org 0x1E85
    LDXI R2,[RP3+33] ; render.c:598      LDXI R2,[RP3+33]
.org 0x1E88
    LDI R3,0x00 ; render.c:599      LDI R3,0
.org 0x1E8B
    ADD16 RP0,RP1 ; render.c:600      ADD16 RP0,RP1
.org 0x1E8D
    PUSH16 RP0 ; render.c:601      PUSH16 RP0
.org 0x1E8F
    LDXI16 RP0,[RP3+4] ; render.c:602      LDXI16 RP0,[RP3+4]
.org 0x1E92
    LDXI R2,[RP3+33] ; render.c:603      LDXI R2,[RP3+33]
.org 0x1E95
    LDI R3,0x00 ; render.c:604      LDI R3,0
.org 0x1E98
    ADD16 RP0,RP1 ; render.c:605      ADD16 RP0,RP1
.org 0x1E9A
    LDX R0,[RP0] ; render.c:606      LDX R0,[RP0]
.org 0x1E9C
    LDI R1,0x00 ; render.c:607      LDI R1,0
.org 0x1E9F
    LDI R1,0x00 ; render.c:608      LDI R1,0
.org 0x1EA2
    POP16 RP1 ; render.c:609      POP16 RP1
.org 0x1EA4
    STX [RP1],R0 ; render.c:610      STX [RP1],R0
.org 0x1EA6
    LDXI R0,[RP3+33] ; render.c:612      LDXI R0,[RP3+33]
.org 0x1EA9
    LDI R1,0x00 ; render.c:613      LDI R1,0
.org 0x1EAC
    MOV16 RP2,RP0 ; render.c:614      MOV16 RP2,RP0
.org 0x1EAE
    INC16 RP0 ; render.c:615      INC16 RP0
.org 0x1EB0
    LDI R1,0x00 ; render.c:616      LDI R1,0
.org 0x1EB3
    STXI [RP3+33],R0 ; render.c:617      STXI [RP3+33],R0
.org 0x1EB6
    MOV16 RP0,RP2 ; render.c:618      MOV16 RP0,RP2
.org 0x1EB8
    JR -109 ; render.c:619      JR L_74
.org 0x1EBA
    LDI16 RP0,0x0009 ; render.c:622      LDI16 RP0,9
.org 0x1EBE
    ADD16 RP0,RP3 ; render.c:623      ADD16 RP0,RP3
.org 0x1EC0
    LDXI R2,[RP3+33] ; render.c:624      LDXI R2,[RP3+33]
.org 0x1EC3
    LDI R3,0x00 ; render.c:625      LDI R3,0
.org 0x1EC6
    ADD16 RP0,RP1 ; render.c:626      ADD16 RP0,RP1
.org 0x1EC8
    PUSH16 RP0 ; render.c:627      PUSH16 RP0
.org 0x1ECA
    LDI16 RP0,0x0000 ; render.c:628      LDI16 RP0,0x0000
.org 0x1ECE
    LDI R1,0x00 ; render.c:629      LDI R1,0
.org 0x1ED1
    POP16 RP1 ; render.c:630      POP16 RP1
.org 0x1ED3
    STX [RP1],R0 ; render.c:631      STX [RP1],R0
.org 0x1ED5
    LDXI16 RP0,[RP3+0] ; render.c:633      LDXI16 RP0,[RP3+0]
.org 0x1ED8
    PUSH16 RP0 ; render.c:634      PUSH16 RP0
.org 0x1EDA
    LDXI16 RP0,[RP3+2] ; render.c:635      LDXI16 RP0,[RP3+2]
.org 0x1EDD
    PUSH16 RP0 ; render.c:636      PUSH16 RP0
.org 0x1EDF
    LDI16 RP0,0x000C ; render.c:637      LDI16 RP0,0x000C
.org 0x1EE3
    PUSH16 RP0 ; render.c:638      PUSH16 RP0
.org 0x1EE5
    LDI16 RP0,0x000B ; render.c:639      LDI16 RP0,0x000B
.org 0x1EE9
    PUSH16 RP0 ; render.c:640      PUSH16 RP0
.org 0x1EEB
    LDI16 RP0,0x0001 ; render.c:641      LDI16 RP0,0x0001
.org 0x1EEF
    LDI R1,0x00 ; render.c:642      LDI R1,0
.org 0x1EF2
    PUSH16 RP0 ; render.c:643      PUSH16 RP0
.org 0x1EF4
    CALL 0x2179 ; render.c:644      CALL c_626576656C
.org 0x1EF7
    ADJSP +10 ; render.c:645      ADJSP +10
.org 0x1EF9
    LDXI R0,[RP3+6] ; render.c:646      LDXI R0,[RP3+6]
.org 0x1EFC
    LDI R1,0x00 ; render.c:647      LDI R1,0
.org 0x1EFF
    OR R0,R1 ; render.c:648      OR R0,R1
.org 0x1F01
    BEQ +109 ; render.c:649      BEQ L_79
.org 0x1F03
    LDXI R0,[RP3+8] ; render.c:651      LDXI R0,[RP3+8]
.org 0x1F06
    LDI R1,0x00 ; render.c:652      LDI R1,0
.org 0x1F09
    OR R0,R1 ; render.c:653      OR R0,R1
.org 0x1F0B
    BEQ +50 ; render.c:654      BEQ L_82
.org 0x1F0D
    LDXI16 RP0,[RP3+0] ; render.c:656      LDXI16 RP0,[RP3+0]
.org 0x1F10
    LDI16 RP1,0x0004 ; render.c:657      LDI16 RP1,0x0004
.org 0x1F14
    ADD16 RP0,RP1 ; render.c:658      ADD16 RP0,RP1
.org 0x1F16
    PUSH16 RP0 ; render.c:659      PUSH16 RP0
.org 0x1F18
    LDXI16 RP0,[RP3+2] ; render.c:660      LDXI16 RP0,[RP3+2]
.org 0x1F1B
    LDI16 RP1,0x0003 ; render.c:661      LDI16 RP1,0x0003
.org 0x1F1F
    ADD16 RP0,RP1 ; render.c:662      ADD16 RP0,RP1
.org 0x1F21
    PUSH16 RP0 ; render.c:663      PUSH16 RP0
.org 0x1F23
    LDI16 RP0,0x0004 ; render.c:664      LDI16 RP0,0x0004
.org 0x1F27
    PUSH16 RP0 ; render.c:665      PUSH16 RP0
.org 0x1F29
    LDI16 RP0,0x0005 ; render.c:666      LDI16 RP0,0x0005
.org 0x1F2D
    PUSH16 RP0 ; render.c:667      PUSH16 RP0
.org 0x1F2F
    LDI16 RP0,0x0006 ; render.c:668      LDI16 RP0,0x0006
.org 0x1F33
    LDI R1,0x00 ; render.c:669      LDI R1,0
.org 0x1F36
    PUSH16 RP0 ; render.c:670      PUSH16 RP0
.org 0x1F38
    CALL 0x21B5 ; render.c:671      CALL c_66696C6C
.org 0x1F3B
    ADJSP +10 ; render.c:672      ADJSP +10
.org 0x1F3D
    JR +49 ; render.c:673      JR L_83
.org 0x1F3F
    LDXI16 RP0,[RP3+0] ; render.c:675      LDXI16 RP0,[RP3+0]
.org 0x1F42
    LDI16 RP1,0x0004 ; render.c:676      LDI16 RP1,0x0004
.org 0x1F46
    ADD16 RP0,RP1 ; render.c:677      ADD16 RP0,RP1
.org 0x1F48
    PUSH16 RP0 ; render.c:678      PUSH16 RP0
.org 0x1F4A
    LDXI16 RP0,[RP3+2] ; render.c:679      LDXI16 RP0,[RP3+2]
.org 0x1F4D
    INC16 RP0 ; render.c:680      INC16 RP0
.org 0x1F4F
    INC16 RP0 ; render.c:681      INC16 RP0
.org 0x1F51
    PUSH16 RP0 ; render.c:682      PUSH16 RP0
.org 0x1F53
    LDI16 RP0,0x20C5 ; render.c:683      LDI16 RP0,str_0
.org 0x1F57
    PUSH16 RP0 ; render.c:684      PUSH16 RP0
.org 0x1F59
    LDI16 RP0,0x0006 ; render.c:685      LDI16 RP0,0x0006
.org 0x1F5D
    LDI R1,0x00 ; render.c:686      LDI R1,0
.org 0x1F60
    PUSH16 RP0 ; render.c:687      PUSH16 RP0
.org 0x1F62
    LDI16 RP0,0x0002 ; render.c:688      LDI16 RP0,0x0002
.org 0x1F66
    LDI R1,0x00 ; render.c:689      LDI R1,0
.org 0x1F69
    PUSH16 RP0 ; render.c:690      PUSH16 RP0
.org 0x1F6B
    CALL 0x19C1 ; render.c:691      CALL c_6C6162656C
.org 0x1F6E
    ADJSP +10 ; render.c:692      ADJSP +10
.org 0x1F70
    LDXI16 RP0,[RP3+0] ; render.c:697      LDXI16 RP0,[RP3+0]
.org 0x1F73
    LDI16 RP1,0x0010 ; render.c:698      LDI16 RP1,0x0010
.org 0x1F77
    ADD16 RP0,RP1 ; render.c:699      ADD16 RP0,RP1
.org 0x1F79
    PUSH16 RP0 ; render.c:700      PUSH16 RP0
.org 0x1F7B
    LDXI16 RP0,[RP3+2] ; render.c:701      LDXI16 RP0,[RP3+2]
.org 0x1F7E
    INC16 RP0 ; render.c:702      INC16 RP0
.org 0x1F80
    INC16 RP0 ; render.c:703      INC16 RP0
.org 0x1F82
    PUSH16 RP0 ; render.c:704      PUSH16 RP0
.org 0x1F84
    LDI16 RP0,0x0009 ; render.c:705      LDI16 RP0,9
.org 0x1F88
    ADD16 RP0,RP3 ; render.c:706      ADD16 RP0,RP3
.org 0x1F8A
    PUSH16 RP0 ; render.c:707      PUSH16 RP0
.org 0x1F8C
    LDXI R0,[RP3+7] ; render.c:708      LDXI R0,[RP3+7]
.org 0x1F8F
    LDI R1,0x00 ; render.c:709      LDI R1,0
.org 0x1F92
    OR R0,R1 ; render.c:710      OR R0,R1
.org 0x1F94
    BEQ +6 ; render.c:711      BEQ L_84
.org 0x1F96
    LDI16 RP0,0x0006 ; render.c:713      LDI16 RP0,0x0006
.org 0x1F9A
    JR +4 ; render.c:714      JR L_85
.org 0x1F9C
    LDI16 RP0,0x000A ; render.c:716      LDI16 RP0,0x000A
.org 0x1FA0
    LDI R1,0x00 ; render.c:718      LDI R1,0
.org 0x1FA3
    PUSH16 RP0 ; render.c:719      PUSH16 RP0
.org 0x1FA5
    LDI16 RP0,0x0002 ; render.c:720      LDI16 RP0,0x0002
.org 0x1FA9
    LDI R1,0x00 ; render.c:721      LDI R1,0
.org 0x1FAC
    PUSH16 RP0 ; render.c:722      PUSH16 RP0
.org 0x1FAE
    CALL 0x19C1 ; render.c:723      CALL c_6C6162656C
.org 0x1FB1
    ADJSP +10 ; render.c:724      ADJSP +10
.org 0x1FB3
    LDI16 RP0,0x0000 ; render.c:726      LDI16 RP0,0
.org 0x1FB7
    LDI16 RP1,0x0022 ; render.c:728      LDI16 RP1,34
.org 0x1FBB
    ADD16 RP3,RP1 ; render.c:729      ADD16 RP3,RP1
.org 0x1FBD
    RET ; render.c:730      RET
.org 0x1FBE
    LDI16 RP1,0x0010 ; render.c:734      LDI16 RP1,16
.org 0x1FC2
    SUB16 RP3,RP1 ; render.c:735      SUB16 RP3,RP1
.org 0x1FC4
    LDI16 RP1,0xA000 ; render.c:736      LDI16 RP1,0xA000
.org 0x1FC8
    CMP16 RP3,RP1 ; render.c:737      CMP16 RP3,RP1
.org 0x1FCA
    BHS +3 ; render.c:738      BHS +3
.org 0x1FCC
    JMP 0x20A9 ; render.c:739      JMP __frame_fault
.org 0x1FCF
    LDS16 RP0,[SP+4] ; render.c:740      LDS16 RP0,[SP+4]
.org 0x1FD2
    STXI16 [RP3+0],RP0 ; render.c:741      STXI16 [RP3+0],RP0
.org 0x1FD5
    LDS16 RP0,[SP+2] ; render.c:742      LDS16 RP0,[SP+2]
.org 0x1FD8
    STXI16 [RP3+2],RP0 ; render.c:743      STXI16 [RP3+2],RP0
.org 0x1FDB
    LDXI16 RP0,[RP3+0] ; render.c:746      LDXI16 RP0,[RP3+0]
.org 0x1FDE
    LDI16 RP1,0x0000 ; render.c:747      LDI16 RP1,0x0000
.org 0x1FE2
    CMP16 RP0,RP1 ; render.c:748      CMP16 RP0,RP1
.org 0x1FE4
    BGE +7 ; render.c:749      BGE L_89
.org 0x1FE6
    LDI16 RP0,0x0000 ; render.c:751      LDI16 RP0,0x0000
.org 0x1FEA
    STXI16 [RP3+0],RP0 ; render.c:752      STXI16 [RP3+0],RP0
.org 0x1FED
    LDXI16 RP0,[RP3+0] ; render.c:754      LDXI16 RP0,[RP3+0]
.org 0x1FF0
    LDI16 RP1,0x013E ; render.c:755      LDI16 RP1,0x013E
.org 0x1FF4
    CMP16 RP0,RP1 ; render.c:756      CMP16 RP0,RP1
.org 0x1FF6
    BLE +7 ; render.c:757      BLE L_91
.org 0x1FF8
    LDI16 RP0,0x013E ; render.c:759      LDI16 RP0,0x013E
.org 0x1FFC
    STXI16 [RP3+0],RP0 ; render.c:760      STXI16 [RP3+0],RP0
.org 0x1FFF
    LDXI16 RP0,[RP3+2] ; render.c:762      LDXI16 RP0,[RP3+2]
.org 0x2002
    LDI16 RP1,0x0000 ; render.c:763      LDI16 RP1,0x0000
.org 0x2006
    CMP16 RP0,RP1 ; render.c:764      CMP16 RP0,RP1
.org 0x2008
    BGE +7 ; render.c:765      BGE L_93
.org 0x200A
    LDI16 RP0,0x0000 ; render.c:767      LDI16 RP0,0x0000
.org 0x200E
    STXI16 [RP3+2],RP0 ; render.c:768      STXI16 [RP3+2],RP0
.org 0x2011
    LDXI16 RP0,[RP3+2] ; render.c:770      LDXI16 RP0,[RP3+2]
.org 0x2014
    LDI16 RP1,0x00EF ; render.c:771      LDI16 RP1,0x00EF
.org 0x2018
    CMP16 RP0,RP1 ; render.c:772      CMP16 RP0,RP1
.org 0x201A
    BLE +7 ; render.c:773      BLE L_95
.org 0x201C
    LDI16 RP0,0x00EF ; render.c:775      LDI16 RP0,0x00EF
.org 0x2020
    STXI16 [RP3+2],RP0 ; render.c:776      STXI16 [RP3+2],RP0
.org 0x2023
    LDXI16 RP0,[RP3+0] ; render.c:779      LDXI16 RP0,[RP3+0]
.org 0x2026
    ST16 [0x88DB],RP0 ; render.c:780      ST16 [c_7078+0],RP0
.org 0x202A
    LDXI16 RP0,[RP3+2] ; render.c:781      LDXI16 RP0,[RP3+2]
.org 0x202D
    ST16 [0x88DD],RP0 ; render.c:782      ST16 [c_7079+0],RP0
.org 0x2031
    LDI16 RP0,0x0000 ; render.c:783      LDI16 RP0,0x0000
.org 0x2035
    PUSH16 RP0 ; render.c:784      PUSH16 RP0
.org 0x2037
    LD16 RP0,[0x88DB] ; render.c:785      LD16 RP0,[c_7078]
.org 0x203B
    PUSH16 RP0 ; render.c:786      PUSH16 RP0
.org 0x203D
    LD16 RP0,[0x88DD] ; render.c:787      LD16 RP0,[c_7079]
.org 0x2041
    PUSH16 RP0 ; render.c:788      PUSH16 RP0
.org 0x2043
    LDI16 RP0,0x8000 ; render.c:789      LDI16 RP0,0x8000
.org 0x2047
    PUSH16 RP0 ; render.c:790      PUSH16 RP0
.org 0x2049
    LDI16 RP0,0x0001 ; render.c:791      LDI16 RP0,0x0001
.org 0x204D
    PUSH16 RP0 ; render.c:792      PUSH16 RP0
.org 0x204F
    CALL 0x2532 ; render.c:793      CALL c_61686E385F7370726974655F736574
.org 0x2052
    ADJSP +10 ; render.c:794      ADJSP +10
.org 0x2054
    LDI16 RP0,0x0000 ; render.c:796      LDI16 RP0,0
.org 0x2058
    LDI16 RP1,0x0010 ; render.c:798      LDI16 RP1,16
.org 0x205C
    ADD16 RP3,RP1 ; render.c:799      ADD16 RP3,RP1
.org 0x205E
    RET ; render.c:800      RET
.org 0x205F
    LDI16 RP1,0x0008 ; render.c:804      LDI16 RP1,8
.org 0x2063
    SUB16 RP3,RP1 ; render.c:805      SUB16 RP3,RP1
.org 0x2065
    LDI16 RP1,0xA000 ; render.c:806      LDI16 RP1,0xA000
.org 0x2069
    CMP16 RP3,RP1 ; render.c:807      CMP16 RP3,RP1
.org 0x206B
    BLO +60 ; render.c:808      BLO __frame_fault
.org 0x206D
    LDS16 RP0,[SP+2] ; render.c:810      LDS16 RP0,[SP+2]
.org 0x2070
    STXI16 [RP3+0],RP0 ; render.c:811      STXI16 [RP3+0],RP0
.org 0x2073
    LDI16 RP0,0xF104 ; render.c:813      LDI16 RP0,0xF104
.org 0x2077
    PUSH16 RP0 ; render.c:814      PUSH16 RP0
.org 0x2079
    LDXI16 RP0,[RP3+0] ; render.c:815      LDXI16 RP0,[RP3+0]
.org 0x207C
    LDI R1,0x00 ; render.c:816      LDI R1,0
.org 0x207F
    LDI R1,0x00 ; render.c:817      LDI R1,0
.org 0x2082
    POP16 RP1 ; render.c:818      POP16 RP1
.org 0x2084
    STX [RP1],R0 ; render.c:819      STX [RP1],R0
.org 0x2086
    LDI16 RP0,0xF105 ; render.c:820      LDI16 RP0,0xF105
.org 0x208A
    PUSH16 RP0 ; render.c:821      PUSH16 RP0
.org 0x208C
    LDXI16 RP0,[RP3+0] ; render.c:822      LDXI16 RP0,[RP3+0]
.org 0x208F
    MOV R0,R1 ; render.c:823      MOV R0,R1
.org 0x2091
    LDI R1,0x00 ; render.c:824      LDI R1,0
.org 0x2094
    LDI R1,0x00 ; render.c:825      LDI R1,0
.org 0x2097
    LDI R1,0x00 ; render.c:826      LDI R1,0
.org 0x209A
    POP16 RP1 ; render.c:827      POP16 RP1
.org 0x209C
    STX [RP1],R0 ; render.c:828      STX [RP1],R0
.org 0x209E
    LDI16 RP0,0x0000 ; render.c:830      LDI16 RP0,0
.org 0x20A2
    LDI16 RP1,0x0008 ; render.c:832      LDI16 RP1,8
.org 0x20A6
    ADD16 RP3,RP1 ; render.c:833      ADD16 RP3,RP1
.org 0x20A8
    RET ; render.c:834      RET
.org 0x20A9
    HALT ; render.c:836      HALT
.org 0x20AA
    JR -3 ; render.c:837      JR __frame_fault
.org 0x20AC
    LDI16 RP2,0x0000 ; render.c:840      LDI16 RP2,0
.org 0x20B0
    SHR R3 ; render.c:842      SHR R3
.org 0x20B2
    RCR R2 ; render.c:843      RCR R2
.org 0x20B4
    BCC +2 ; render.c:844      BCC __mul_next
.org 0x20B6
    ADD16 RP2,RP0 ; render.c:845      ADD16 RP2,RP0
.org 0x20B8
    ADD16 RP0,RP0 ; render.c:847      ADD16 RP0,RP0
.org 0x20BA
    TEST R3,R3 ; render.c:848      TEST R3,R3
.org 0x20BC
    BNE -14 ; render.c:849      BNE __mul_loop
.org 0x20BE
    TEST R2,R2 ; render.c:850      TEST R2,R2
.org 0x20C0
    BNE -18 ; render.c:851      BNE __mul_loop
.org 0x20C2
    MOV16 RP0,RP2 ; render.c:852      MOV16 RP0,RP2
.org 0x20C4
    RET ; render.c:853      RET
.org 0x20C5
    .byte 0x78,0x00
.org 0x20C7
    .byte 0x11,0x00,0x00,0x00,0x12,0x10,0x00,0x00,0x12,0x21,0x00,0x00,0x12,0x22,0x10,0x00
.org 0x20D7
    .byte 0x12,0x22,0x21,0x00,0x12,0x11,0x10,0x00,0x11,0x01,0x20,0x00,0x00,0x00,0x11,0x00
.org 0x20E7
    LDS16 RP0,[SP+6] ; span.asm:5      LDS16 RP0,[SP+6]
.org 0x20EA
    LDS16 RP1,[SP+4] ; span.asm:6      LDS16 RP1,[SP+4]
.org 0x20ED
    LDS16 RP2,[SP+2] ; span.asm:7      LDS16 RP2,[SP+2]
.org 0x20F0
    ST [0xF104],R0 ; span.asm:8      ST [0xF104],R0
.org 0x20F4
    ST [0xF105],R1 ; span.asm:9      ST [0xF105],R1
.org 0x20F8
    ST [0xF106],R4 ; span.asm:11      ST [0xF106],R4
.org 0x20FC
    DEC16 RP1 ; span.asm:12      DEC16 RP1
.org 0x20FE
    BNE -8 ; span.asm:13      BNE span_loop
.org 0x2100
    RET ; span.asm:14      RET
.org 0x2101
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:4   LDI16 RP0,57345
.org 0x2105
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x2108
    JMP 0x22F5 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x210B
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:9   LDI16 RP0,57345
.org 0x210F
    LDI R4,0x71 ; __overlay_dispatch.asm:10   LDI R4,113
.org 0x2112
    JMP 0x22F5 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x2115
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:14   LDI16 RP0,57345
.org 0x2119
    LDI R4,0x72 ; __overlay_dispatch.asm:15   LDI R4,114
.org 0x211C
    JMP 0x22F5 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x211F
    LDI16 RP0,0xE146 ; __overlay_dispatch.asm:19   LDI16 RP0,57670
.org 0x2123
    LDI R4,0x72 ; __overlay_dispatch.asm:20   LDI R4,114
.org 0x2126
    JMP 0x22F5 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x2129
    LDI16 RP0,0xE408 ; __overlay_dispatch.asm:24   LDI16 RP0,58376
.org 0x212D
    LDI R4,0x72 ; __overlay_dispatch.asm:25   LDI R4,114
.org 0x2130
    JMP 0x22F5 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x2133
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:29   LDI16 RP0,57345
.org 0x2137
    LDI R4,0x73 ; __overlay_dispatch.asm:30   LDI R4,115
.org 0x213A
    JMP 0x22F5 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x213D
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:34   LDI16 RP0,57345
.org 0x2141
    LDI R4,0x74 ; __overlay_dispatch.asm:35   LDI R4,116
.org 0x2144
    JMP 0x22F5 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x2147
    LDI16 RP0,0xE065 ; __overlay_dispatch.asm:39   LDI16 RP0,57445
.org 0x214B
    LDI R4,0x75 ; __overlay_dispatch.asm:40   LDI R4,117
.org 0x214E
    JMP 0x22F5 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x2151
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:44   LDI16 RP0,57345
.org 0x2155
    LDI R4,0x76 ; __overlay_dispatch.asm:45   LDI R4,118
.org 0x2158
    JMP 0x22F5 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x215B
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:49   LDI16 RP0,57345
.org 0x215F
    LDI R4,0x77 ; __overlay_dispatch.asm:50   LDI R4,119
.org 0x2162
    JMP 0x22F5 ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x2165
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:54   LDI16 RP0,57345
.org 0x2169
    LDI R4,0x78 ; __overlay_dispatch.asm:55   LDI R4,120
.org 0x216C
    JMP 0x22F5 ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x216F
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:59   LDI16 RP0,57345
.org 0x2173
    LDI R4,0x79 ; __overlay_dispatch.asm:60   LDI R4,121
.org 0x2176
    JMP 0x22F5 ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x2179
    LDI16 RP0,0xE0DF ; __overlay_dispatch.asm:64   LDI16 RP0,57567
.org 0x217D
    LDI R4,0x79 ; __overlay_dispatch.asm:65   LDI R4,121
.org 0x2180
    JMP 0x22F5 ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x2183
    LDI16 RP0,0xE213 ; __overlay_dispatch.asm:69   LDI16 RP0,57875
.org 0x2187
    LDI R4,0x79 ; __overlay_dispatch.asm:70   LDI R4,121
.org 0x218A
    JMP 0x22F5 ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x218D
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:74   LDI16 RP0,57345
.org 0x2191
    LDI R4,0x7A ; __overlay_dispatch.asm:75   LDI R4,122
.org 0x2194
    JMP 0x22F5 ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x2197
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:79   LDI16 RP0,57345
.org 0x219B
    LDI R4,0x7B ; __overlay_dispatch.asm:80   LDI R4,123
.org 0x219E
    JMP 0x22F5 ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x21A1
    LDI16 RP0,0xE512 ; __overlay_dispatch.asm:84   LDI16 RP0,58642
.org 0x21A5
    LDI R4,0x7B ; __overlay_dispatch.asm:85   LDI R4,123
.org 0x21A8
    JMP 0x22F5 ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x21AB
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:89   LDI16 RP0,57345
.org 0x21AF
    LDI R4,0x7C ; __overlay_dispatch.asm:90   LDI R4,124
.org 0x21B2
    JMP 0x22F5 ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x21B5
    LDI16 RP0,0xE0A9 ; __overlay_dispatch.asm:94   LDI16 RP0,57513
.org 0x21B9
    LDI R4,0x7C ; __overlay_dispatch.asm:95   LDI R4,124
.org 0x21BC
    JMP 0x22F5 ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x21BF
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:99   LDI16 RP0,57345
.org 0x21C3
    LDI R4,0x7D ; __overlay_dispatch.asm:100   LDI R4,125
.org 0x21C6
    JMP 0x22F5 ; __overlay_dispatch.asm:101   JMP __ovl_enter
.org 0x21C9
    LDI16 RP0,0xE03A ; __overlay_dispatch.asm:104   LDI16 RP0,57402
.org 0x21CD
    LDI R4,0x7D ; __overlay_dispatch.asm:105   LDI R4,125
.org 0x21D0
    JMP 0x22F5 ; __overlay_dispatch.asm:106   JMP __ovl_enter
.org 0x21D3
    LDI16 RP0,0xE0E6 ; __overlay_dispatch.asm:109   LDI16 RP0,57574
.org 0x21D7
    LDI R4,0x7D ; __overlay_dispatch.asm:110   LDI R4,125
.org 0x21DA
    JMP 0x22F5 ; __overlay_dispatch.asm:111   JMP __ovl_enter
.org 0x21DD
    LDI16 RP0,0xE11F ; __overlay_dispatch.asm:114   LDI16 RP0,57631
.org 0x21E1
    LDI R4,0x7D ; __overlay_dispatch.asm:115   LDI R4,125
.org 0x21E4
    JMP 0x22F5 ; __overlay_dispatch.asm:116   JMP __ovl_enter
.org 0x21E7
    LDI16 RP0,0xE22B ; __overlay_dispatch.asm:119   LDI16 RP0,57899
.org 0x21EB
    LDI R4,0x7D ; __overlay_dispatch.asm:120   LDI R4,125
.org 0x21EE
    JMP 0x22F5 ; __overlay_dispatch.asm:121   JMP __ovl_enter
.org 0x21F1
    LDI16 RP0,0xE264 ; __overlay_dispatch.asm:124   LDI16 RP0,57956
.org 0x21F5
    LDI R4,0x7D ; __overlay_dispatch.asm:125   LDI R4,125
.org 0x21F8
    JMP 0x22F5 ; __overlay_dispatch.asm:126   JMP __ovl_enter
.org 0x21FB
    LDI16 RP0,0xE31E ; __overlay_dispatch.asm:129   LDI16 RP0,58142
.org 0x21FF
    LDI R4,0x7D ; __overlay_dispatch.asm:130   LDI R4,125
.org 0x2202
    JMP 0x22F5 ; __overlay_dispatch.asm:131   JMP __ovl_enter
.org 0x2205
    LDI16 RP0,0xE45C ; __overlay_dispatch.asm:134   LDI16 RP0,58460
.org 0x2209
    LDI R4,0x7D ; __overlay_dispatch.asm:135   LDI R4,125
.org 0x220C
    JMP 0x22F5 ; __overlay_dispatch.asm:136   JMP __ovl_enter
.org 0x220F
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:139   LDI16 RP0,57345
.org 0x2213
    LDI R4,0x7E ; __overlay_dispatch.asm:140   LDI R4,126
.org 0x2216
    JMP 0x22F5 ; __overlay_dispatch.asm:141   JMP __ovl_enter
.org 0x2219
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:144   LDI16 RP0,57345
.org 0x221D
    LDI R4,0x7F ; __overlay_dispatch.asm:145   LDI R4,127
.org 0x2220
    JMP 0x22F5 ; __overlay_dispatch.asm:146   JMP __ovl_enter
.org 0x2223
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:149   LDI16 RP0,57345
.org 0x2227
    LDI R4,0x80 ; __overlay_dispatch.asm:150   LDI R4,128
.org 0x222A
    JMP 0x22F5 ; __overlay_dispatch.asm:151   JMP __ovl_enter
.org 0x222D
    LDI16 RP0,0xE225 ; __overlay_dispatch.asm:154   LDI16 RP0,57893
.org 0x2231
    LDI R4,0x80 ; __overlay_dispatch.asm:155   LDI R4,128
.org 0x2234
    JMP 0x22F5 ; __overlay_dispatch.asm:156   JMP __ovl_enter
.org 0x2237
    LDI16 RP0,0xE344 ; __overlay_dispatch.asm:159   LDI16 RP0,58180
.org 0x223B
    LDI R4,0x80 ; __overlay_dispatch.asm:160   LDI R4,128
.org 0x223E
    JMP 0x22F5 ; __overlay_dispatch.asm:161   JMP __ovl_enter
.org 0x2241
    LDI16 RP0,0xE7B1 ; __overlay_dispatch.asm:164   LDI16 RP0,59313
.org 0x2245
    LDI R4,0x80 ; __overlay_dispatch.asm:165   LDI R4,128
.org 0x2248
    JMP 0x22F5 ; __overlay_dispatch.asm:166   JMP __ovl_enter
.org 0x224B
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:169   LDI16 RP0,57345
.org 0x224F
    LDI R4,0x81 ; __overlay_dispatch.asm:170   LDI R4,129
.org 0x2252
    JMP 0x22F5 ; __overlay_dispatch.asm:171   JMP __ovl_enter
.org 0x2255
    LDI16 RP0,0xE265 ; __overlay_dispatch.asm:174   LDI16 RP0,57957
.org 0x2259
    LDI R4,0x81 ; __overlay_dispatch.asm:175   LDI R4,129
.org 0x225C
    JMP 0x22F5 ; __overlay_dispatch.asm:176   JMP __ovl_enter
.org 0x225F
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:179   LDI16 RP0,57345
.org 0x2263
    LDI R4,0x82 ; __overlay_dispatch.asm:180   LDI R4,130
.org 0x2266
    JMP 0x22F5 ; __overlay_dispatch.asm:181   JMP __ovl_enter
.org 0x2269
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:184   LDI16 RP0,57345
.org 0x226D
    LDI R4,0x83 ; __overlay_dispatch.asm:185   LDI R4,131
.org 0x2270
    JMP 0x22F5 ; __overlay_dispatch.asm:186   JMP __ovl_enter
.org 0x2273
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:189   LDI16 RP0,57345
.org 0x2277
    LDI R4,0x84 ; __overlay_dispatch.asm:190   LDI R4,132
.org 0x227A
    JMP 0x22F5 ; __overlay_dispatch.asm:191   JMP __ovl_enter
.org 0x227D
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:194   LDI16 RP0,57345
.org 0x2281
    LDI R4,0x85 ; __overlay_dispatch.asm:195   LDI R4,133
.org 0x2284
    JMP 0x22F5 ; __overlay_dispatch.asm:196   JMP __ovl_enter
.org 0x2287
    LDI16 RP0,0xE08D ; __overlay_dispatch.asm:199   LDI16 RP0,57485
.org 0x228B
    LDI R4,0x85 ; __overlay_dispatch.asm:200   LDI R4,133
.org 0x228E
    JMP 0x22F5 ; __overlay_dispatch.asm:201   JMP __ovl_enter
.org 0x2291
    LDI16 RP0,0xE0CA ; __overlay_dispatch.asm:204   LDI16 RP0,57546
.org 0x2295
    LDI R4,0x85 ; __overlay_dispatch.asm:205   LDI R4,133
.org 0x2298
    JMP 0x22F5 ; __overlay_dispatch.asm:206   JMP __ovl_enter
.org 0x229B
    LDI16 RP0,0xE117 ; __overlay_dispatch.asm:209   LDI16 RP0,57623
.org 0x229F
    LDI R4,0x85 ; __overlay_dispatch.asm:210   LDI R4,133
.org 0x22A2
    JMP 0x22F5 ; __overlay_dispatch.asm:211   JMP __ovl_enter
.org 0x22A5
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:214   LDI16 RP0,57345
.org 0x22A9
    LDI R4,0x86 ; __overlay_dispatch.asm:215   LDI R4,134
.org 0x22AC
    JMP 0x22F5 ; __overlay_dispatch.asm:216   JMP __ovl_enter
.org 0x22AF
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:219   LDI16 RP0,57345
.org 0x22B3
    LDI R4,0x87 ; __overlay_dispatch.asm:220   LDI R4,135
.org 0x22B6
    JMP 0x22F5 ; __overlay_dispatch.asm:221   JMP __ovl_enter
.org 0x22B9
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:224   LDI16 RP0,57345
.org 0x22BD
    LDI R4,0x88 ; __overlay_dispatch.asm:225   LDI R4,136
.org 0x22C0
    JMP 0x22F5 ; __overlay_dispatch.asm:226   JMP __ovl_enter
.org 0x22C3
    LDI16 RP0,0xE0C7 ; __overlay_dispatch.asm:229   LDI16 RP0,57543
.org 0x22C7
    LDI R4,0x88 ; __overlay_dispatch.asm:230   LDI R4,136
.org 0x22CA
    JMP 0x22F5 ; __overlay_dispatch.asm:231   JMP __ovl_enter
.org 0x22CD
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:234   LDI16 RP0,57345
.org 0x22D1
    LDI R4,0x89 ; __overlay_dispatch.asm:235   LDI R4,137
.org 0x22D4
    JMP 0x22F5 ; __overlay_dispatch.asm:236   JMP __ovl_enter
.org 0x22D7
    LDI16 RP0,0xE2C4 ; __overlay_dispatch.asm:239   LDI16 RP0,58052
.org 0x22DB
    LDI R4,0x89 ; __overlay_dispatch.asm:240   LDI R4,137
.org 0x22DE
    JMP 0x22F5 ; __overlay_dispatch.asm:241   JMP __ovl_enter
.org 0x22E1
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:244   LDI16 RP0,57345
.org 0x22E5
    LDI R4,0x8A ; __overlay_dispatch.asm:245   LDI R4,138
.org 0x22E8
    JMP 0x22F5 ; __overlay_dispatch.asm:246   JMP __ovl_enter
.org 0x22EB
    LDI16 RP0,0xE6F1 ; __overlay_dispatch.asm:249   LDI16 RP0,59121
.org 0x22EF
    LDI R4,0x8A ; __overlay_dispatch.asm:250   LDI R4,138
.org 0x22F2
    JMP 0x22F5 ; __overlay_dispatch.asm:251   JMP __ovl_enter
.org 0x22F5
    POP16 RP1 ; __overlay_dispatch.asm:273      POP16 RP1
.org 0x22F7
    PUSH16 RP0 ; __overlay_dispatch.asm:274      PUSH16 RP0
.org 0x22F9
    PUSH16 RP2 ; __overlay_dispatch.asm:275      PUSH16 RP2
.org 0x22FB
    LD R0,[0x8988] ; __overlay_dispatch.asm:276      LD R0,[__ovl_depth]
.org 0x22FF
    LDI R1,0x10 ; __overlay_dispatch.asm:277      LDI R1,16
.org 0x2302
    CMP R0,R1 ; __overlay_dispatch.asm:278      CMP R0,R1
.org 0x2304
    BLO +3 ; __overlay_dispatch.asm:279      BLO __ovl_room
.org 0x2306
    JMP 0x2367 ; __overlay_dispatch.asm:280      JMP __ovl_fault
.org 0x2309
    LDI R1,0x00 ; __overlay_dispatch.asm:282      LDI R1,0
.org 0x230C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:283      ADD16 RP0,RP0
.org 0x230E
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:284      ADD16 RP0,RP0
.org 0x2310
    LDI16 RP2,0x8989 ; __overlay_dispatch.asm:285      LDI16 RP2,__ovl_records
.org 0x2314
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:286      ADD16 RP0,RP2
.org 0x2316
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:287      STX16 [RP0],RP1
.org 0x2318
    INC16 RP0 ; __overlay_dispatch.asm:288      INC16 RP0
.org 0x231A
    INC16 RP0 ; __overlay_dispatch.asm:289      INC16 RP0
.org 0x231C
    LD R4,[0xF000] ; __overlay_dispatch.asm:290      LD R4,[0xF000]
.org 0x2320
    STX [RP0],R4 ; __overlay_dispatch.asm:291      STX [RP0],R4
.org 0x2322
    LD R0,[0x8988] ; __overlay_dispatch.asm:292      LD R0,[__ovl_depth]
.org 0x2326
    INC R0 ; __overlay_dispatch.asm:293      INC R0
.org 0x2328
    ST [0x8988],R0 ; __overlay_dispatch.asm:294      ST [__ovl_depth],R0
.org 0x232C
    POP16 RP2 ; __overlay_dispatch.asm:295      POP16 RP2
.org 0x232E
    ST [0xF000],R4 ; __overlay_dispatch.asm:296      ST [0xF000],R4
.org 0x2332
    POP16 RP0 ; __overlay_dispatch.asm:297      POP16 RP0
.org 0x2334
    LDI16 RP1,0x233D ; __overlay_dispatch.asm:298      LDI16 RP1,__ovl_return
.org 0x2338
    PUSH16 RP1 ; __overlay_dispatch.asm:299      PUSH16 RP1
.org 0x233A
    PUSH16 RP0 ; __overlay_dispatch.asm:300      PUSH16 RP0
.org 0x233C
    RET ; __overlay_dispatch.asm:301      RET
.org 0x233D
    PUSH16 RP0 ; __overlay_dispatch.asm:303      PUSH16 RP0
.org 0x233F
    LD R0,[0x8988] ; __overlay_dispatch.asm:304      LD R0,[__ovl_depth]
.org 0x2343
    DEC R0 ; __overlay_dispatch.asm:305      DEC R0
.org 0x2345
    ST [0x8988],R0 ; __overlay_dispatch.asm:306      ST [__ovl_depth],R0
.org 0x2349
    LDI R1,0x00 ; __overlay_dispatch.asm:307      LDI R1,0
.org 0x234C
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:308      ADD16 RP0,RP0
.org 0x234E
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:309      ADD16 RP0,RP0
.org 0x2350
    LDI16 RP2,0x8989 ; __overlay_dispatch.asm:310      LDI16 RP2,__ovl_records
.org 0x2354
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:311      ADD16 RP0,RP2
.org 0x2356
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:312      LDX16 RP1,[RP0]
.org 0x2358
    INC16 RP0 ; __overlay_dispatch.asm:313      INC16 RP0
.org 0x235A
    INC16 RP0 ; __overlay_dispatch.asm:314      INC16 RP0
.org 0x235C
    LDX R4,[RP0] ; __overlay_dispatch.asm:315      LDX R4,[RP0]
.org 0x235E
    ST [0xF000],R4 ; __overlay_dispatch.asm:316      ST [0xF000],R4
.org 0x2362
    POP16 RP0 ; __overlay_dispatch.asm:317      POP16 RP0
.org 0x2364
    PUSH16 RP1 ; __overlay_dispatch.asm:318      PUSH16 RP1
.org 0x2366
    RET ; __overlay_dispatch.asm:319      RET
.org 0x2367
    DI ; __overlay_dispatch.asm:321      DI
.org 0x2368
    HALT ; __overlay_dispatch.asm:322      HALT
.org 0x2369
    JR -4 ; __overlay_dispatch.asm:323      JR __ovl_fault
.org 0x236B
    RET ; ahn8_hal.c:13      RET
.org 0x236C
    LDI16 RP1,0x0008 ; ahn8_hal.c:17      LDI16 RP1,8
.org 0x2370
    SUB16 RP3,RP1 ; ahn8_hal.c:18      SUB16 RP3,RP1
.org 0x2372
    LDI16 RP1,0xA000 ; ahn8_hal.c:19      LDI16 RP1,0xA000
.org 0x2376
    CMP16 RP3,RP1 ; ahn8_hal.c:20      CMP16 RP3,RP1
.org 0x2378
    BHS +3 ; ahn8_hal.c:21      BHS +3
.org 0x237A
    JMP 0x2993 ; ahn8_hal.c:22      JMP __frame_fault
.org 0x237D
    LDS16 RP0,[SP+2] ; ahn8_hal.c:23      LDS16 RP0,[SP+2]
.org 0x2380
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:24      STXI16 [RP3+0],RP0
.org 0x2383
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:27      LDXI16 RP0,[RP3+0]
.org 0x2386
    LDI16 RP1,0x0007 ; ahn8_hal.c:28      LDI16 RP1,0x0007
.org 0x238A
    CMP16 RP0,RP1 ; ahn8_hal.c:29      CMP16 RP0,RP1
.org 0x238C
    BLS +6 ; ahn8_hal.c:30      BLS L_4
.org 0x238E
    LDI16 RP0,0x0082 ; ahn8_hal.c:32      LDI16 RP0,0x0082
.org 0x2392
    JR +29 ; ahn8_hal.c:33      JR L_1
.org 0x2394
    LDI16 RP0,0xF100 ; ahn8_hal.c:36      LDI16 RP0,0xF100
.org 0x2398
    PUSH16 RP0 ; ahn8_hal.c:37      PUSH16 RP0
.org 0x239A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:38      LDXI16 RP0,[RP3+0]
.org 0x239D
    LDI R1,0x00 ; ahn8_hal.c:39      LDI R1,0
.org 0x23A0
    LDI R1,0x00 ; ahn8_hal.c:40      LDI R1,0
.org 0x23A3
    POP16 RP1 ; ahn8_hal.c:41      POP16 RP1
.org 0x23A5
    STX [RP1],R0 ; ahn8_hal.c:42      STX [RP1],R0
.org 0x23A7
    LDI16 RP0,0x0000 ; ahn8_hal.c:43      LDI16 RP0,0x0000
.org 0x23AB
    JR +4 ; ahn8_hal.c:44      JR L_1
.org 0x23AD
    LDI16 RP0,0x0000 ; ahn8_hal.c:46      LDI16 RP0,0
.org 0x23B1
    LDI16 RP1,0x0008 ; ahn8_hal.c:48      LDI16 RP1,8
.org 0x23B5
    ADD16 RP3,RP1 ; ahn8_hal.c:49      ADD16 RP3,RP1
.org 0x23B7
    RET ; ahn8_hal.c:50      RET
.org 0x23B8
    LDI16 RP1,0x0008 ; ahn8_hal.c:54      LDI16 RP1,8
.org 0x23BC
    SUB16 RP3,RP1 ; ahn8_hal.c:55      SUB16 RP3,RP1
.org 0x23BE
    LDI16 RP1,0xA000 ; ahn8_hal.c:56      LDI16 RP1,0xA000
.org 0x23C2
    CMP16 RP3,RP1 ; ahn8_hal.c:57      CMP16 RP3,RP1
.org 0x23C4
    BHS +3 ; ahn8_hal.c:58      BHS +3
.org 0x23C6
    JMP 0x2993 ; ahn8_hal.c:59      JMP __frame_fault
.org 0x23C9
    LDS16 RP0,[SP+6] ; ahn8_hal.c:60      LDS16 RP0,[SP+6]
.org 0x23CC
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:61      STXI16 [RP3+0],RP0
.org 0x23CF
    LDS16 RP0,[SP+4] ; ahn8_hal.c:62      LDS16 RP0,[SP+4]
.org 0x23D2
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:63      STXI16 [RP3+2],RP0
.org 0x23D5
    LDS16 RP0,[SP+2] ; ahn8_hal.c:64      LDS16 RP0,[SP+2]
.org 0x23D8
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:65      STXI16 [RP3+4],RP0
.org 0x23DB
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:69      LDXI16 RP0,[RP3+4]
.org 0x23DE
    OR R0,R1 ; ahn8_hal.c:70      OR R0,R1
.org 0x23E0
    BEQ +44 ; ahn8_hal.c:71      BEQ L_12
.org 0x23E2
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:73      LDXI16 RP0,[RP3+4]
.org 0x23E5
    DEC16 RP0 ; ahn8_hal.c:74      DEC16 RP0
.org 0x23E7
    PUSH16 RP0 ; ahn8_hal.c:75      PUSH16 RP0
.org 0x23E9
    LDI16 RP0,0xFFFF ; ahn8_hal.c:76      LDI16 RP0,0xFFFF
.org 0x23ED
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:77      LDXI16 RP1,[RP3+0]
.org 0x23F0
    SUB16 RP0,RP1 ; ahn8_hal.c:78      SUB16 RP0,RP1
.org 0x23F2
    MOV16 RP1,RP0 ; ahn8_hal.c:79      MOV16 RP1,RP0
.org 0x23F4
    POP16 RP0 ; ahn8_hal.c:80      POP16 RP0
.org 0x23F6
    CMP16 RP0,RP1 ; ahn8_hal.c:81      CMP16 RP0,RP1
.org 0x23F8
    LDI16 RP0,0x0001 ; ahn8_hal.c:82      LDI16 RP0,1
.org 0x23FC
    BHI +4 ; ahn8_hal.c:83      BHI +4
.org 0x23FE
    LDI16 RP0,0x0000 ; ahn8_hal.c:84      LDI16 RP0,0
.org 0x2402
    OR R0,R1 ; ahn8_hal.c:85      OR R0,R1
.org 0x2404
    LDI16 RP0,0x0000 ; ahn8_hal.c:86      LDI16 RP0,0
.org 0x2408
    BEQ +2 ; ahn8_hal.c:87      BEQ +2
.org 0x240A
    INC16 RP0 ; ahn8_hal.c:88      INC16 RP0
.org 0x240C
    JR +4 ; ahn8_hal.c:89      JR L_13
.org 0x240E
    LDI16 RP0,0x0000 ; ahn8_hal.c:91      LDI16 RP0,0
.org 0x2412
    OR R0,R1 ; ahn8_hal.c:93      OR R0,R1
.org 0x2414
    BEQ +6 ; ahn8_hal.c:94      BEQ L_10
.org 0x2416
    LDI16 RP0,0x0082 ; ahn8_hal.c:96      LDI16 RP0,0x0082
.org 0x241A
    JR +73 ; ahn8_hal.c:97      JR L_6
.org 0x241C
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:100      LDXI16 RP0,[RP3+0]
.org 0x241F
    PUSH16 RP0 ; ahn8_hal.c:101      PUSH16 RP0
.org 0x2421
    CALL 0x28EB ; ahn8_hal.c:102      CALL fn_vaddr_35
.org 0x2424
    ADJSP +2 ; ahn8_hal.c:103      ADJSP +2
.org 0x2426
    LDI16 RP0,0x0000 ; ahn8_hal.c:105      LDI16 RP0,0x0000
.org 0x242A
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:106      STXI16 [RP3+6],RP0
.org 0x242D
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:108      LDXI16 RP0,[RP3+6]
.org 0x2430
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:109      LDXI16 RP1,[RP3+4]
.org 0x2433
    CMP16 RP0,RP1 ; ahn8_hal.c:110      CMP16 RP0,RP1
.org 0x2435
    BHS +36 ; ahn8_hal.c:111      BHS L_17
.org 0x2437
    LDI16 RP0,0xF106 ; ahn8_hal.c:113      LDI16 RP0,0xF106
.org 0x243B
    PUSH16 RP0 ; ahn8_hal.c:114      PUSH16 RP0
.org 0x243D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:115      LDXI16 RP0,[RP3+2]
.org 0x2440
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:116      LDXI16 RP1,[RP3+6]
.org 0x2443
    ADD16 RP0,RP1 ; ahn8_hal.c:117      ADD16 RP0,RP1
.org 0x2445
    LDX R0,[RP0] ; ahn8_hal.c:118      LDX R0,[RP0]
.org 0x2447
    LDI R1,0x00 ; ahn8_hal.c:119      LDI R1,0
.org 0x244A
    LDI R1,0x00 ; ahn8_hal.c:120      LDI R1,0
.org 0x244D
    POP16 RP1 ; ahn8_hal.c:121      POP16 RP1
.org 0x244F
    STX [RP1],R0 ; ahn8_hal.c:122      STX [RP1],R0
.org 0x2451
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:124      LDXI16 RP0,[RP3+6]
.org 0x2454
    INC16 RP0 ; ahn8_hal.c:125      INC16 RP0
.org 0x2456
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:126      STXI16 [RP3+6],RP0
.org 0x2459
    JR -46 ; ahn8_hal.c:127      JR L_15
.org 0x245B
    LDI16 RP0,0x0000 ; ahn8_hal.c:131      LDI16 RP0,0x0000
.org 0x245F
    JR +4 ; ahn8_hal.c:132      JR L_6
.org 0x2461
    LDI16 RP0,0x0000 ; ahn8_hal.c:134      LDI16 RP0,0
.org 0x2465
    LDI16 RP1,0x0008 ; ahn8_hal.c:136      LDI16 RP1,8
.org 0x2469
    ADD16 RP3,RP1 ; ahn8_hal.c:137      ADD16 RP3,RP1
.org 0x246B
    RET ; ahn8_hal.c:138      RET
.org 0x246C
    LDI16 RP1,0x0008 ; ahn8_hal.c:142      LDI16 RP1,8
.org 0x2470
    SUB16 RP3,RP1 ; ahn8_hal.c:143      SUB16 RP3,RP1
.org 0x2472
    LDI16 RP1,0xA000 ; ahn8_hal.c:144      LDI16 RP1,0xA000
.org 0x2476
    CMP16 RP3,RP1 ; ahn8_hal.c:145      CMP16 RP3,RP1
.org 0x2478
    BHS +3 ; ahn8_hal.c:146      BHS +3
.org 0x247A
    JMP 0x2993 ; ahn8_hal.c:147      JMP __frame_fault
.org 0x247D
    LDS16 RP0,[SP+4] ; ahn8_hal.c:148      LDS16 RP0,[SP+4]
.org 0x2480
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:149      STXI16 [RP3+0],RP0
.org 0x2483
    LDS16 RP0,[SP+2] ; ahn8_hal.c:150      LDS16 RP0,[SP+2]
.org 0x2486
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:151      STXI16 [RP3+2],RP0
.org 0x2489
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:154      LDXI16 RP0,[RP3+0]
.org 0x248C
    LDI16 RP1,0x00FF ; ahn8_hal.c:155      LDI16 RP1,0x00FF
.org 0x2490
    CMP16 RP0,RP1 ; ahn8_hal.c:156      CMP16 RP0,RP1
.org 0x2492
    BHI +31 ; ahn8_hal.c:157      BHI L_23
.org 0x2494
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:159      LDXI16 RP0,[RP3+2]
.org 0x2497
    LDI16 RP1,0x0FFF ; ahn8_hal.c:160      LDI16 RP1,0x0FFF
.org 0x249B
    CMP16 RP0,RP1 ; ahn8_hal.c:161      CMP16 RP0,RP1
.org 0x249D
    LDI16 RP0,0x0001 ; ahn8_hal.c:162      LDI16 RP0,1
.org 0x24A1
    BHI +4 ; ahn8_hal.c:163      BHI +4
.org 0x24A3
    LDI16 RP0,0x0000 ; ahn8_hal.c:164      LDI16 RP0,0
.org 0x24A7
    OR R0,R1 ; ahn8_hal.c:165      OR R0,R1
.org 0x24A9
    LDI16 RP0,0x0000 ; ahn8_hal.c:166      LDI16 RP0,0
.org 0x24AD
    BEQ +2 ; ahn8_hal.c:167      BEQ +2
.org 0x24AF
    INC16 RP0 ; ahn8_hal.c:168      INC16 RP0
.org 0x24B1
    JR +4 ; ahn8_hal.c:169      JR L_24
.org 0x24B3
    LDI16 RP0,0x0001 ; ahn8_hal.c:171      LDI16 RP0,1
.org 0x24B7
    OR R0,R1 ; ahn8_hal.c:173      OR R0,R1
.org 0x24B9
    BEQ +6 ; ahn8_hal.c:174      BEQ L_21
.org 0x24BB
    LDI16 RP0,0x0082 ; ahn8_hal.c:176      LDI16 RP0,0x0082
.org 0x24BF
    JR +106 ; ahn8_hal.c:177      JR L_18
.org 0x24C1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:180      LDXI16 RP0,[RP3+0]
.org 0x24C4
    SHL R0 ; ahn8_hal.c:181      SHL R0
.org 0x24C6
    RCL R1 ; ahn8_hal.c:182      RCL R1
.org 0x24C8
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:183      STXI16 [RP3+0],RP0
.org 0x24CB
    LDI16 RP0,0xF110 ; ahn8_hal.c:185      LDI16 RP0,0xF110
.org 0x24CF
    PUSH16 RP0 ; ahn8_hal.c:186      PUSH16 RP0
.org 0x24D1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:187      LDXI16 RP0,[RP3+0]
.org 0x24D4
    LDI R1,0x00 ; ahn8_hal.c:188      LDI R1,0
.org 0x24D7
    LDI R1,0x00 ; ahn8_hal.c:189      LDI R1,0
.org 0x24DA
    POP16 RP1 ; ahn8_hal.c:190      POP16 RP1
.org 0x24DC
    STX [RP1],R0 ; ahn8_hal.c:191      STX [RP1],R0
.org 0x24DE
    LDI16 RP0,0xF111 ; ahn8_hal.c:193      LDI16 RP0,0xF111
.org 0x24E2
    PUSH16 RP0 ; ahn8_hal.c:194      PUSH16 RP0
.org 0x24E4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:195      LDXI16 RP0,[RP3+0]
.org 0x24E7
    MOV R0,R1 ; ahn8_hal.c:196      MOV R0,R1
.org 0x24E9
    LDI R1,0x00 ; ahn8_hal.c:197      LDI R1,0
.org 0x24EC
    LDI R1,0x00 ; ahn8_hal.c:198      LDI R1,0
.org 0x24EF
    LDI R1,0x00 ; ahn8_hal.c:199      LDI R1,0
.org 0x24F2
    POP16 RP1 ; ahn8_hal.c:200      POP16 RP1
.org 0x24F4
    STX [RP1],R0 ; ahn8_hal.c:201      STX [RP1],R0
.org 0x24F6
    LDI16 RP0,0xF112 ; ahn8_hal.c:203      LDI16 RP0,0xF112
.org 0x24FA
    PUSH16 RP0 ; ahn8_hal.c:204      PUSH16 RP0
.org 0x24FC
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:205      LDXI16 RP0,[RP3+2]
.org 0x24FF
    LDI R1,0x00 ; ahn8_hal.c:206      LDI R1,0
.org 0x2502
    LDI R1,0x00 ; ahn8_hal.c:207      LDI R1,0
.org 0x2505
    POP16 RP1 ; ahn8_hal.c:208      POP16 RP1
.org 0x2507
    STX [RP1],R0 ; ahn8_hal.c:209      STX [RP1],R0
.org 0x2509
    LDI16 RP0,0xF112 ; ahn8_hal.c:211      LDI16 RP0,0xF112
.org 0x250D
    PUSH16 RP0 ; ahn8_hal.c:212      PUSH16 RP0
.org 0x250F
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:213      LDXI16 RP0,[RP3+2]
.org 0x2512
    MOV R0,R1 ; ahn8_hal.c:214      MOV R0,R1
.org 0x2514
    LDI R1,0x00 ; ahn8_hal.c:215      LDI R1,0
.org 0x2517
    LDI R1,0x00 ; ahn8_hal.c:216      LDI R1,0
.org 0x251A
    LDI R1,0x00 ; ahn8_hal.c:217      LDI R1,0
.org 0x251D
    POP16 RP1 ; ahn8_hal.c:218      POP16 RP1
.org 0x251F
    STX [RP1],R0 ; ahn8_hal.c:219      STX [RP1],R0
.org 0x2521
    LDI16 RP0,0x0000 ; ahn8_hal.c:221      LDI16 RP0,0x0000
.org 0x2525
    JR +4 ; ahn8_hal.c:222      JR L_18
.org 0x2527
    LDI16 RP0,0x0000 ; ahn8_hal.c:224      LDI16 RP0,0
.org 0x252B
    LDI16 RP1,0x0008 ; ahn8_hal.c:226      LDI16 RP1,8
.org 0x252F
    ADD16 RP3,RP1 ; ahn8_hal.c:227      ADD16 RP3,RP1
.org 0x2531
    RET ; ahn8_hal.c:228      RET
.org 0x2532
    LDI16 RP1,0x000A ; ahn8_hal.c:232      LDI16 RP1,10
.org 0x2536
    SUB16 RP3,RP1 ; ahn8_hal.c:233      SUB16 RP3,RP1
.org 0x2538
    LDI16 RP1,0xA000 ; ahn8_hal.c:234      LDI16 RP1,0xA000
.org 0x253C
    CMP16 RP3,RP1 ; ahn8_hal.c:235      CMP16 RP3,RP1
.org 0x253E
    BHS +3 ; ahn8_hal.c:236      BHS +3
.org 0x2540
    JMP 0x2993 ; ahn8_hal.c:237      JMP __frame_fault
.org 0x2543
    LDS16 RP0,[SP+10] ; ahn8_hal.c:238      LDS16 RP0,[SP+10]
.org 0x2546
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:239      STXI16 [RP3+0],RP0
.org 0x2549
    LDS16 RP0,[SP+8] ; ahn8_hal.c:240      LDS16 RP0,[SP+8]
.org 0x254C
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:241      STXI16 [RP3+2],RP0
.org 0x254F
    LDS16 RP0,[SP+6] ; ahn8_hal.c:242      LDS16 RP0,[SP+6]
.org 0x2552
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:243      STXI16 [RP3+4],RP0
.org 0x2555
    LDS16 RP0,[SP+4] ; ahn8_hal.c:244      LDS16 RP0,[SP+4]
.org 0x2558
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:245      STXI16 [RP3+6],RP0
.org 0x255B
    LDS16 RP0,[SP+2] ; ahn8_hal.c:246      LDS16 RP0,[SP+2]
.org 0x255E
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:247      STXI16 [RP3+8],RP0
.org 0x2561
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:250      LDXI16 RP0,[RP3+0]
.org 0x2564
    LDI16 RP1,0x0040 ; ahn8_hal.c:251      LDI16 RP1,0x0040
.org 0x2568
    CMP16 RP0,RP1 ; ahn8_hal.c:252      CMP16 RP0,RP1
.org 0x256A
    BHS +31 ; ahn8_hal.c:253      BHS L_30
.org 0x256C
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:255      LDXI16 RP0,[RP3+8]
.org 0x256F
    LDI16 RP1,0x0003 ; ahn8_hal.c:256      LDI16 RP1,0x0003
.org 0x2573
    CMP16 RP0,RP1 ; ahn8_hal.c:257      CMP16 RP0,RP1
.org 0x2575
    LDI16 RP0,0x0001 ; ahn8_hal.c:258      LDI16 RP0,1
.org 0x2579
    BHI +4 ; ahn8_hal.c:259      BHI +4
.org 0x257B
    LDI16 RP0,0x0000 ; ahn8_hal.c:260      LDI16 RP0,0
.org 0x257F
    OR R0,R1 ; ahn8_hal.c:261      OR R0,R1
.org 0x2581
    LDI16 RP0,0x0000 ; ahn8_hal.c:262      LDI16 RP0,0
.org 0x2585
    BEQ +2 ; ahn8_hal.c:263      BEQ +2
.org 0x2587
    INC16 RP0 ; ahn8_hal.c:264      INC16 RP0
.org 0x2589
    JR +4 ; ahn8_hal.c:265      JR L_31
.org 0x258B
    LDI16 RP0,0x0001 ; ahn8_hal.c:267      LDI16 RP0,1
.org 0x258F
    OR R0,R1 ; ahn8_hal.c:269      OR R0,R1
.org 0x2591
    BEQ +6 ; ahn8_hal.c:270      BEQ L_28
.org 0x2593
    LDI16 RP0,0x0082 ; ahn8_hal.c:272      LDI16 RP0,0x0082
.org 0x2597
    JR +110 ; ahn8_hal.c:273      JR L_25
.org 0x2599
    LDI16 RP0,0xF600 ; ahn8_hal.c:276      LDI16 RP0,0xF600
.org 0x259D
    PUSH16 RP0 ; ahn8_hal.c:277      PUSH16 RP0
.org 0x259F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:278      LDXI16 RP0,[RP3+0]
.org 0x25A2
    SHL R0 ; ahn8_hal.c:279      SHL R0
.org 0x25A4
    RCL R1 ; ahn8_hal.c:280      RCL R1
.org 0x25A6
    SHL R0 ; ahn8_hal.c:281      SHL R0
.org 0x25A8
    RCL R1 ; ahn8_hal.c:282      RCL R1
.org 0x25AA
    SHL R0 ; ahn8_hal.c:283      SHL R0
.org 0x25AC
    RCL R1 ; ahn8_hal.c:284      RCL R1
.org 0x25AE
    MOV16 RP1,RP0 ; ahn8_hal.c:285      MOV16 RP1,RP0
.org 0x25B0
    POP16 RP0 ; ahn8_hal.c:286      POP16 RP0
.org 0x25B2
    ADD16 RP0,RP1 ; ahn8_hal.c:287      ADD16 RP0,RP1
.org 0x25B4
    PUSH16 RP0 ; ahn8_hal.c:288      PUSH16 RP0
.org 0x25B6
    CALL 0x28EB ; ahn8_hal.c:289      CALL fn_vaddr_35
.org 0x25B9
    ADJSP +2 ; ahn8_hal.c:290      ADJSP +2
.org 0x25BB
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:291      LDXI16 RP0,[RP3+2]
.org 0x25BE
    PUSH16 RP0 ; ahn8_hal.c:292      PUSH16 RP0
.org 0x25C0
    CALL 0x2949 ; ahn8_hal.c:293      CALL fn_vword_36
.org 0x25C3
    ADJSP +2 ; ahn8_hal.c:294      ADJSP +2
.org 0x25C5
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:295      LDXI16 RP0,[RP3+4]
.org 0x25C8
    PUSH16 RP0 ; ahn8_hal.c:296      PUSH16 RP0
.org 0x25CA
    CALL 0x2949 ; ahn8_hal.c:297      CALL fn_vword_36
.org 0x25CD
    ADJSP +2 ; ahn8_hal.c:298      ADJSP +2
.org 0x25CF
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:300      LDXI16 RP0,[RP3+6]
.org 0x25D2
    PUSH16 RP0 ; ahn8_hal.c:301      PUSH16 RP0
.org 0x25D4
    CALL 0x2949 ; ahn8_hal.c:302      CALL fn_vword_36
.org 0x25D7
    ADJSP +2 ; ahn8_hal.c:303      ADJSP +2
.org 0x25D9
    LDI16 RP0,0xF106 ; ahn8_hal.c:304      LDI16 RP0,0xF106
.org 0x25DD
    PUSH16 RP0 ; ahn8_hal.c:305      PUSH16 RP0
.org 0x25DF
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:306      LDXI16 RP0,[RP3+8]
.org 0x25E2
    LDI R1,0x00 ; ahn8_hal.c:307      LDI R1,0
.org 0x25E5
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x25E8
    POP16 RP1 ; ahn8_hal.c:309      POP16 RP1
.org 0x25EA
    STX [RP1],R0 ; ahn8_hal.c:310      STX [RP1],R0
.org 0x25EC
    LDI16 RP0,0xF106 ; ahn8_hal.c:311      LDI16 RP0,0xF106
.org 0x25F0
    PUSH16 RP0 ; ahn8_hal.c:312      PUSH16 RP0
.org 0x25F2
    LDI16 RP0,0x0000 ; ahn8_hal.c:313      LDI16 RP0,0x0000
.org 0x25F6
    LDI R1,0x00 ; ahn8_hal.c:314      LDI R1,0
.org 0x25F9
    POP16 RP1 ; ahn8_hal.c:315      POP16 RP1
.org 0x25FB
    STX [RP1],R0 ; ahn8_hal.c:316      STX [RP1],R0
.org 0x25FD
    LDI16 RP0,0x0000 ; ahn8_hal.c:318      LDI16 RP0,0x0000
.org 0x2601
    JR +4 ; ahn8_hal.c:319      JR L_25
.org 0x2603
    LDI16 RP0,0x0000 ; ahn8_hal.c:321      LDI16 RP0,0
.org 0x2607
    LDI16 RP1,0x000A ; ahn8_hal.c:323      LDI16 RP1,10
.org 0x260B
    ADD16 RP3,RP1 ; ahn8_hal.c:324      ADD16 RP3,RP1
.org 0x260D
    RET ; ahn8_hal.c:325      RET
.org 0x260E
    LDI16 RP1,0x0008 ; ahn8_hal.c:329      LDI16 RP1,8
.org 0x2612
    SUB16 RP3,RP1 ; ahn8_hal.c:330      SUB16 RP3,RP1
.org 0x2614
    LDI16 RP1,0xA000 ; ahn8_hal.c:331      LDI16 RP1,0xA000
.org 0x2618
    CMP16 RP3,RP1 ; ahn8_hal.c:332      CMP16 RP3,RP1
.org 0x261A
    BHS +3 ; ahn8_hal.c:333      BHS +3
.org 0x261C
    JMP 0x2993 ; ahn8_hal.c:334      JMP __frame_fault
.org 0x261F
    LDS16 RP0,[SP+2] ; ahn8_hal.c:335      LDS16 RP0,[SP+2]
.org 0x2622
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:336      STXI16 [RP3+0],RP0
.org 0x2625
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:340      LDXI16 RP0,[RP3+0]
.org 0x2628
    LDI16 RP1,0x7FFF ; ahn8_hal.c:341      LDI16 RP1,0x7FFF
.org 0x262C
    CMP16 RP0,RP1 ; ahn8_hal.c:342      CMP16 RP0,RP1
.org 0x262E
    BLS +6 ; ahn8_hal.c:343      BLS L_36
.org 0x2630
    LDI16 RP0,0x0082 ; ahn8_hal.c:345      LDI16 RP0,0x0082
.org 0x2634
    JR +33 ; ahn8_hal.c:346      JR L_32
.org 0x2636
    CALL 0x0F9D ; ahn8_hal.c:349      CALL c_61686E385F6D696C6C6973
.org 0x2639
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:350      STXI16 [RP3+2],RP0
.org 0x263C
    CALL 0x0F9D ; ahn8_hal.c:353      CALL c_61686E385F6D696C6C6973
.org 0x263F
    LDXI16 RP1,[RP3+2] ; ahn8_hal.c:354      LDXI16 RP1,[RP3+2]
.org 0x2642
    SUB16 RP0,RP1 ; ahn8_hal.c:355      SUB16 RP0,RP1
.org 0x2644
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:356      LDXI16 RP1,[RP3+0]
.org 0x2647
    CMP16 RP0,RP1 ; ahn8_hal.c:357      CMP16 RP0,RP1
.org 0x2649
    BHS +2 ; ahn8_hal.c:358      BHS L_41
.org 0x264B
    JR -17 ; ahn8_hal.c:362      JR L_39
.org 0x264D
    LDI16 RP0,0x0000 ; ahn8_hal.c:366      LDI16 RP0,0x0000
.org 0x2651
    JR +4 ; ahn8_hal.c:367      JR L_32
.org 0x2653
    LDI16 RP0,0x0000 ; ahn8_hal.c:369      LDI16 RP0,0
.org 0x2657
    LDI16 RP1,0x0008 ; ahn8_hal.c:371      LDI16 RP1,8
.org 0x265B
    ADD16 RP3,RP1 ; ahn8_hal.c:372      ADD16 RP3,RP1
.org 0x265D
    RET ; ahn8_hal.c:373      RET
.org 0x265E
    LDI16 RP1,0x0008 ; ahn8_hal.c:377      LDI16 RP1,8
.org 0x2662
    SUB16 RP3,RP1 ; ahn8_hal.c:378      SUB16 RP3,RP1
.org 0x2664
    LDI16 RP1,0xA000 ; ahn8_hal.c:379      LDI16 RP1,0xA000
.org 0x2668
    CMP16 RP3,RP1 ; ahn8_hal.c:380      CMP16 RP3,RP1
.org 0x266A
    BHS +3 ; ahn8_hal.c:381      BHS +3
.org 0x266C
    JMP 0x2993 ; ahn8_hal.c:382      JMP __frame_fault
.org 0x266F
    LDS16 RP0,[SP+8] ; ahn8_hal.c:383      LDS16 RP0,[SP+8]
.org 0x2672
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:384      STXI16 [RP3+0],RP0
.org 0x2675
    LDS16 RP0,[SP+6] ; ahn8_hal.c:385      LDS16 RP0,[SP+6]
.org 0x2678
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:386      STXI16 [RP3+2],RP0
.org 0x267B
    LDS16 RP0,[SP+4] ; ahn8_hal.c:387      LDS16 RP0,[SP+4]
.org 0x267E
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:388      STXI16 [RP3+4],RP0
.org 0x2681
    LDS16 RP0,[SP+2] ; ahn8_hal.c:389      LDS16 RP0,[SP+2]
.org 0x2684
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:390      STXI16 [RP3+6],RP0
.org 0x2687
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:393      LDXI16 RP0,[RP3+0]
.org 0x268A
    LDI16 RP1,0x0008 ; ahn8_hal.c:394      LDI16 RP1,0x0008
.org 0x268E
    CMP16 RP0,RP1 ; ahn8_hal.c:395      CMP16 RP0,RP1
.org 0x2690
    BHS +31 ; ahn8_hal.c:396      BHS L_50
.org 0x2692
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:398      LDXI16 RP0,[RP3+4]
.org 0x2695
    LDI16 RP1,0x007F ; ahn8_hal.c:399      LDI16 RP1,0x007F
.org 0x2699
    CMP16 RP0,RP1 ; ahn8_hal.c:400      CMP16 RP0,RP1
.org 0x269B
    LDI16 RP0,0x0001 ; ahn8_hal.c:401      LDI16 RP0,1
.org 0x269F
    BHI +4 ; ahn8_hal.c:402      BHI +4
.org 0x26A1
    LDI16 RP0,0x0000 ; ahn8_hal.c:403      LDI16 RP0,0
.org 0x26A5
    OR R0,R1 ; ahn8_hal.c:404      OR R0,R1
.org 0x26A7
    LDI16 RP0,0x0000 ; ahn8_hal.c:405      LDI16 RP0,0
.org 0x26AB
    BEQ +2 ; ahn8_hal.c:406      BEQ +2
.org 0x26AD
    INC16 RP0 ; ahn8_hal.c:407      INC16 RP0
.org 0x26AF
    JR +4 ; ahn8_hal.c:408      JR L_51
.org 0x26B1
    LDI16 RP0,0x0001 ; ahn8_hal.c:410      LDI16 RP0,1
.org 0x26B5
    OR R0,R1 ; ahn8_hal.c:412      OR R0,R1
.org 0x26B7
    BNE +31 ; ahn8_hal.c:413      BNE L_48
.org 0x26B9
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:415      LDXI16 RP0,[RP3+6]
.org 0x26BC
    LDI16 RP1,0x00FF ; ahn8_hal.c:416      LDI16 RP1,0x00FF
.org 0x26C0
    CMP16 RP0,RP1 ; ahn8_hal.c:417      CMP16 RP0,RP1
.org 0x26C2
    LDI16 RP0,0x0001 ; ahn8_hal.c:418      LDI16 RP0,1
.org 0x26C6
    BHI +4 ; ahn8_hal.c:419      BHI +4
.org 0x26C8
    LDI16 RP0,0x0000 ; ahn8_hal.c:420      LDI16 RP0,0
.org 0x26CC
    OR R0,R1 ; ahn8_hal.c:421      OR R0,R1
.org 0x26CE
    LDI16 RP0,0x0000 ; ahn8_hal.c:422      LDI16 RP0,0
.org 0x26D2
    BEQ +2 ; ahn8_hal.c:423      BEQ +2
.org 0x26D4
    INC16 RP0 ; ahn8_hal.c:424      INC16 RP0
.org 0x26D6
    JR +4 ; ahn8_hal.c:425      JR L_49
.org 0x26D8
    LDI16 RP0,0x0001 ; ahn8_hal.c:427      LDI16 RP0,1
.org 0x26DC
    OR R0,R1 ; ahn8_hal.c:429      OR R0,R1
.org 0x26DE
    BEQ +7 ; ahn8_hal.c:430      BEQ L_46
.org 0x26E0
    LDI16 RP0,0x0082 ; ahn8_hal.c:432      LDI16 RP0,0x0082
.org 0x26E4
    JMP 0x2887 ; ahn8_hal.c:433      JMP L_43
.org 0x26E7
    LDI16 RP0,0xF202 ; ahn8_hal.c:436      LDI16 RP0,0xF202
.org 0x26EB
    PUSH16 RP0 ; ahn8_hal.c:437      PUSH16 RP0
.org 0x26ED
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:438      LDXI16 RP0,[RP3+0]
.org 0x26F0
    LDI R1,0x00 ; ahn8_hal.c:439      LDI R1,0
.org 0x26F3
    LDI R1,0x00 ; ahn8_hal.c:440      LDI R1,0
.org 0x26F6
    POP16 RP1 ; ahn8_hal.c:441      POP16 RP1
.org 0x26F8
    STX [RP1],R0 ; ahn8_hal.c:442      STX [RP1],R0
.org 0x26FA
    LDI16 RP0,0xF213 ; ahn8_hal.c:444      LDI16 RP0,0xF213
.org 0x26FE
    PUSH16 RP0 ; ahn8_hal.c:445      PUSH16 RP0
.org 0x2700
    LDI16 RP0,0x0008 ; ahn8_hal.c:446      LDI16 RP0,0x0008
.org 0x2704
    LDI R1,0x00 ; ahn8_hal.c:447      LDI R1,0
.org 0x2707
    POP16 RP1 ; ahn8_hal.c:448      POP16 RP1
.org 0x2709
    STX [RP1],R0 ; ahn8_hal.c:449      STX [RP1],R0
.org 0x270B
    LDI16 RP0,0xF200 ; ahn8_hal.c:451      LDI16 RP0,0xF200
.org 0x270F
    PUSH16 RP0 ; ahn8_hal.c:452      PUSH16 RP0
.org 0x2711
    LDI16 RP0,0x0001 ; ahn8_hal.c:453      LDI16 RP0,0x0001
.org 0x2715
    LDI R1,0x00 ; ahn8_hal.c:454      LDI R1,0
.org 0x2718
    POP16 RP1 ; ahn8_hal.c:455      POP16 RP1
.org 0x271A
    STX [RP1],R0 ; ahn8_hal.c:456      STX [RP1],R0
.org 0x271C
    LDI16 RP0,0xF201 ; ahn8_hal.c:458      LDI16 RP0,0xF201
.org 0x2720
    PUSH16 RP0 ; ahn8_hal.c:459      PUSH16 RP0
.org 0x2722
    LDI16 RP0,0x00FF ; ahn8_hal.c:460      LDI16 RP0,0x00FF
.org 0x2726
    LDI R1,0x00 ; ahn8_hal.c:461      LDI R1,0
.org 0x2729
    POP16 RP1 ; ahn8_hal.c:462      POP16 RP1
.org 0x272B
    STX [RP1],R0 ; ahn8_hal.c:463      STX [RP1],R0
.org 0x272D
    LDI16 RP0,0xF210 ; ahn8_hal.c:465      LDI16 RP0,0xF210
.org 0x2731
    PUSH16 RP0 ; ahn8_hal.c:466      PUSH16 RP0
.org 0x2733
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:467      LDXI16 RP0,[RP3+2]
.org 0x2736
    LDI R1,0x00 ; ahn8_hal.c:468      LDI R1,0
.org 0x2739
    LDI R1,0x00 ; ahn8_hal.c:469      LDI R1,0
.org 0x273C
    POP16 RP1 ; ahn8_hal.c:470      POP16 RP1
.org 0x273E
    STX [RP1],R0 ; ahn8_hal.c:471      STX [RP1],R0
.org 0x2740
    LDI16 RP0,0xF211 ; ahn8_hal.c:473      LDI16 RP0,0xF211
.org 0x2744
    PUSH16 RP0 ; ahn8_hal.c:474      PUSH16 RP0
.org 0x2746
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:475      LDXI16 RP0,[RP3+2]
.org 0x2749
    MOV R0,R1 ; ahn8_hal.c:476      MOV R0,R1
.org 0x274B
    LDI R1,0x00 ; ahn8_hal.c:477      LDI R1,0
.org 0x274E
    LDI R1,0x00 ; ahn8_hal.c:478      LDI R1,0
.org 0x2751
    LDI R1,0x00 ; ahn8_hal.c:479      LDI R1,0
.org 0x2754
    POP16 RP1 ; ahn8_hal.c:480      POP16 RP1
.org 0x2756
    STX [RP1],R0 ; ahn8_hal.c:481      STX [RP1],R0
.org 0x2758
    LDI16 RP0,0xF212 ; ahn8_hal.c:483      LDI16 RP0,0xF212
.org 0x275C
    PUSH16 RP0 ; ahn8_hal.c:484      PUSH16 RP0
.org 0x275E
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:485      LDXI16 RP0,[RP3+4]
.org 0x2761
    LDI R1,0x00 ; ahn8_hal.c:486      LDI R1,0
.org 0x2764
    LDI R1,0x00 ; ahn8_hal.c:487      LDI R1,0
.org 0x2767
    POP16 RP1 ; ahn8_hal.c:488      POP16 RP1
.org 0x2769
    STX [RP1],R0 ; ahn8_hal.c:489      STX [RP1],R0
.org 0x276B
    LDI16 RP0,0xF214 ; ahn8_hal.c:491      LDI16 RP0,0xF214
.org 0x276F
    PUSH16 RP0 ; ahn8_hal.c:492      PUSH16 RP0
.org 0x2771
    LDI16 RP0,0x0000 ; ahn8_hal.c:493      LDI16 RP0,0x0000
.org 0x2775
    LDI R1,0x00 ; ahn8_hal.c:494      LDI R1,0
.org 0x2778
    POP16 RP1 ; ahn8_hal.c:495      POP16 RP1
.org 0x277A
    STX [RP1],R0 ; ahn8_hal.c:496      STX [RP1],R0
.org 0x277C
    LDI16 RP0,0xF215 ; ahn8_hal.c:498      LDI16 RP0,0xF215
.org 0x2780
    PUSH16 RP0 ; ahn8_hal.c:499      PUSH16 RP0
.org 0x2782
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:500      LDXI16 RP0,[RP3+6]
.org 0x2785
    LDI R1,0x00 ; ahn8_hal.c:501      LDI R1,0
.org 0x2788
    LDI R1,0x00 ; ahn8_hal.c:502      LDI R1,0
.org 0x278B
    POP16 RP1 ; ahn8_hal.c:503      POP16 RP1
.org 0x278D
    STX [RP1],R0 ; ahn8_hal.c:504      STX [RP1],R0
.org 0x278F
    LDI16 RP0,0xF216 ; ahn8_hal.c:506      LDI16 RP0,0xF216
.org 0x2793
    PUSH16 RP0 ; ahn8_hal.c:507      PUSH16 RP0
.org 0x2795
    LDI16 RP0,0x0080 ; ahn8_hal.c:508      LDI16 RP0,0x0080
.org 0x2799
    LDI R1,0x00 ; ahn8_hal.c:509      LDI R1,0
.org 0x279C
    POP16 RP1 ; ahn8_hal.c:510      POP16 RP1
.org 0x279E
    STX [RP1],R0 ; ahn8_hal.c:511      STX [RP1],R0
.org 0x27A0
    LDI16 RP0,0xF217 ; ahn8_hal.c:513      LDI16 RP0,0xF217
.org 0x27A4
    PUSH16 RP0 ; ahn8_hal.c:514      PUSH16 RP0
.org 0x27A6
    LDI16 RP0,0x0010 ; ahn8_hal.c:515      LDI16 RP0,0x0010
.org 0x27AA
    LDI R1,0x00 ; ahn8_hal.c:516      LDI R1,0
.org 0x27AD
    POP16 RP1 ; ahn8_hal.c:517      POP16 RP1
.org 0x27AF
    STX [RP1],R0 ; ahn8_hal.c:518      STX [RP1],R0
.org 0x27B1
    LDI16 RP0,0xF218 ; ahn8_hal.c:520      LDI16 RP0,0xF218
.org 0x27B5
    PUSH16 RP0 ; ahn8_hal.c:521      PUSH16 RP0
.org 0x27B7
    LDI16 RP0,0x0000 ; ahn8_hal.c:522      LDI16 RP0,0x0000
.org 0x27BB
    LDI R1,0x00 ; ahn8_hal.c:523      LDI R1,0
.org 0x27BE
    POP16 RP1 ; ahn8_hal.c:524      POP16 RP1
.org 0x27C0
    STX [RP1],R0 ; ahn8_hal.c:525      STX [RP1],R0
.org 0x27C2
    LDI16 RP0,0xF219 ; ahn8_hal.c:527      LDI16 RP0,0xF219
.org 0x27C6
    PUSH16 RP0 ; ahn8_hal.c:528      PUSH16 RP0
.org 0x27C8
    LDI16 RP0,0x0000 ; ahn8_hal.c:529      LDI16 RP0,0x0000
.org 0x27CC
    LDI R1,0x00 ; ahn8_hal.c:530      LDI R1,0
.org 0x27CF
    POP16 RP1 ; ahn8_hal.c:531      POP16 RP1
.org 0x27D1
    STX [RP1],R0 ; ahn8_hal.c:532      STX [RP1],R0
.org 0x27D3
    LDI16 RP0,0xF21A ; ahn8_hal.c:534      LDI16 RP0,0xF21A
.org 0x27D7
    PUSH16 RP0 ; ahn8_hal.c:535      PUSH16 RP0
.org 0x27D9
    LDI16 RP0,0x0000 ; ahn8_hal.c:536      LDI16 RP0,0x0000
.org 0x27DD
    LDI R1,0x00 ; ahn8_hal.c:537      LDI R1,0
.org 0x27E0
    POP16 RP1 ; ahn8_hal.c:538      POP16 RP1
.org 0x27E2
    STX [RP1],R0 ; ahn8_hal.c:539      STX [RP1],R0
.org 0x27E4
    LDI16 RP0,0xF21B ; ahn8_hal.c:541      LDI16 RP0,0xF21B
.org 0x27E8
    PUSH16 RP0 ; ahn8_hal.c:542      PUSH16 RP0
.org 0x27EA
    LDI16 RP0,0x0000 ; ahn8_hal.c:543      LDI16 RP0,0x0000
.org 0x27EE
    LDI R1,0x00 ; ahn8_hal.c:544      LDI R1,0
.org 0x27F1
    POP16 RP1 ; ahn8_hal.c:545      POP16 RP1
.org 0x27F3
    STX [RP1],R0 ; ahn8_hal.c:546      STX [RP1],R0
.org 0x27F5
    LDI16 RP0,0xF21C ; ahn8_hal.c:548      LDI16 RP0,0xF21C
.org 0x27F9
    PUSH16 RP0 ; ahn8_hal.c:549      PUSH16 RP0
.org 0x27FB
    LDI16 RP0,0x0000 ; ahn8_hal.c:550      LDI16 RP0,0x0000
.org 0x27FF
    LDI R1,0x00 ; ahn8_hal.c:551      LDI R1,0
.org 0x2802
    POP16 RP1 ; ahn8_hal.c:552      POP16 RP1
.org 0x2804
    STX [RP1],R0 ; ahn8_hal.c:553      STX [RP1],R0
.org 0x2806
    LDI16 RP0,0xF21D ; ahn8_hal.c:555      LDI16 RP0,0xF21D
.org 0x280A
    PUSH16 RP0 ; ahn8_hal.c:556      PUSH16 RP0
.org 0x280C
    LDI16 RP0,0x0000 ; ahn8_hal.c:557      LDI16 RP0,0x0000
.org 0x2810
    LDI R1,0x00 ; ahn8_hal.c:558      LDI R1,0
.org 0x2813
    POP16 RP1 ; ahn8_hal.c:559      POP16 RP1
.org 0x2815
    STX [RP1],R0 ; ahn8_hal.c:560      STX [RP1],R0
.org 0x2817
    LDI16 RP0,0xF21E ; ahn8_hal.c:562      LDI16 RP0,0xF21E
.org 0x281B
    PUSH16 RP0 ; ahn8_hal.c:563      PUSH16 RP0
.org 0x281D
    LDI16 RP0,0x00FF ; ahn8_hal.c:564      LDI16 RP0,0x00FF
.org 0x2821
    LDI R1,0x00 ; ahn8_hal.c:565      LDI R1,0
.org 0x2824
    POP16 RP1 ; ahn8_hal.c:566      POP16 RP1
.org 0x2826
    STX [RP1],R0 ; ahn8_hal.c:567      STX [RP1],R0
.org 0x2828
    LDI16 RP0,0xF21F ; ahn8_hal.c:569      LDI16 RP0,0xF21F
.org 0x282C
    PUSH16 RP0 ; ahn8_hal.c:570      PUSH16 RP0
.org 0x282E
    LDI16 RP0,0x0001 ; ahn8_hal.c:571      LDI16 RP0,0x0001
.org 0x2832
    LDI R1,0x00 ; ahn8_hal.c:572      LDI R1,0
.org 0x2835
    POP16 RP1 ; ahn8_hal.c:573      POP16 RP1
.org 0x2837
    STX [RP1],R0 ; ahn8_hal.c:574      STX [RP1],R0
.org 0x2839
    LDI16 RP0,0xF220 ; ahn8_hal.c:576      LDI16 RP0,0xF220
.org 0x283D
    PUSH16 RP0 ; ahn8_hal.c:577      PUSH16 RP0
.org 0x283F
    LDI16 RP0,0x0000 ; ahn8_hal.c:578      LDI16 RP0,0x0000
.org 0x2843
    LDI R1,0x00 ; ahn8_hal.c:579      LDI R1,0
.org 0x2846
    POP16 RP1 ; ahn8_hal.c:580      POP16 RP1
.org 0x2848
    STX [RP1],R0 ; ahn8_hal.c:581      STX [RP1],R0
.org 0x284A
    LDI16 RP0,0xF221 ; ahn8_hal.c:583      LDI16 RP0,0xF221
.org 0x284E
    PUSH16 RP0 ; ahn8_hal.c:584      PUSH16 RP0
.org 0x2850
    LDI16 RP0,0x00FF ; ahn8_hal.c:585      LDI16 RP0,0x00FF
.org 0x2854
    LDI R1,0x00 ; ahn8_hal.c:586      LDI R1,0
.org 0x2857
    POP16 RP1 ; ahn8_hal.c:587      POP16 RP1
.org 0x2859
    STX [RP1],R0 ; ahn8_hal.c:588      STX [RP1],R0
.org 0x285B
    LDI16 RP0,0xF222 ; ahn8_hal.c:590      LDI16 RP0,0xF222
.org 0x285F
    PUSH16 RP0 ; ahn8_hal.c:591      PUSH16 RP0
.org 0x2861
    LDI16 RP0,0x0002 ; ahn8_hal.c:592      LDI16 RP0,0x0002
.org 0x2865
    LDI R1,0x00 ; ahn8_hal.c:593      LDI R1,0
.org 0x2868
    POP16 RP1 ; ahn8_hal.c:594      POP16 RP1
.org 0x286A
    STX [RP1],R0 ; ahn8_hal.c:595      STX [RP1],R0
.org 0x286C
    LDI16 RP0,0xF213 ; ahn8_hal.c:597      LDI16 RP0,0xF213
.org 0x2870
    PUSH16 RP0 ; ahn8_hal.c:598      PUSH16 RP0
.org 0x2872
    LDI16 RP0,0x0003 ; ahn8_hal.c:599      LDI16 RP0,0x0003
.org 0x2876
    LDI R1,0x00 ; ahn8_hal.c:600      LDI R1,0
.org 0x2879
    POP16 RP1 ; ahn8_hal.c:601      POP16 RP1
.org 0x287B
    STX [RP1],R0 ; ahn8_hal.c:602      STX [RP1],R0
.org 0x287D
    LDI16 RP0,0x0000 ; ahn8_hal.c:604      LDI16 RP0,0x0000
.org 0x2881
    JR +4 ; ahn8_hal.c:605      JR L_43
.org 0x2883
    LDI16 RP0,0x0000 ; ahn8_hal.c:607      LDI16 RP0,0
.org 0x2887
    LDI16 RP1,0x0008 ; ahn8_hal.c:609      LDI16 RP1,8
.org 0x288B
    ADD16 RP3,RP1 ; ahn8_hal.c:610      ADD16 RP3,RP1
.org 0x288D
    RET ; ahn8_hal.c:611      RET
.org 0x288E
    LDI16 RP1,0x0008 ; ahn8_hal.c:615      LDI16 RP1,8
.org 0x2892
    SUB16 RP3,RP1 ; ahn8_hal.c:616      SUB16 RP3,RP1
.org 0x2894
    LDI16 RP1,0xA000 ; ahn8_hal.c:617      LDI16 RP1,0xA000
.org 0x2898
    CMP16 RP3,RP1 ; ahn8_hal.c:618      CMP16 RP3,RP1
.org 0x289A
    BHS +3 ; ahn8_hal.c:619      BHS +3
.org 0x289C
    JMP 0x2993 ; ahn8_hal.c:620      JMP __frame_fault
.org 0x289F
    LDS16 RP0,[SP+2] ; ahn8_hal.c:621      LDS16 RP0,[SP+2]
.org 0x28A2
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:622      STXI16 [RP3+0],RP0
.org 0x28A5
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:625      LDXI16 RP0,[RP3+0]
.org 0x28A8
    LDI16 RP1,0x0008 ; ahn8_hal.c:626      LDI16 RP1,0x0008
.org 0x28AC
    CMP16 RP0,RP1 ; ahn8_hal.c:627      CMP16 RP0,RP1
.org 0x28AE
    BLO +6 ; ahn8_hal.c:628      BLO L_55
.org 0x28B0
    LDI16 RP0,0x0082 ; ahn8_hal.c:630      LDI16 RP0,0x0082
.org 0x28B4
    JR +46 ; ahn8_hal.c:631      JR L_52
.org 0x28B6
    LDI16 RP0,0xF202 ; ahn8_hal.c:634      LDI16 RP0,0xF202
.org 0x28BA
    PUSH16 RP0 ; ahn8_hal.c:635      PUSH16 RP0
.org 0x28BC
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:636      LDXI16 RP0,[RP3+0]
.org 0x28BF
    LDI R1,0x00 ; ahn8_hal.c:637      LDI R1,0
.org 0x28C2
    LDI R1,0x00 ; ahn8_hal.c:638      LDI R1,0
.org 0x28C5
    POP16 RP1 ; ahn8_hal.c:639      POP16 RP1
.org 0x28C7
    STX [RP1],R0 ; ahn8_hal.c:640      STX [RP1],R0
.org 0x28C9
    LDI16 RP0,0xF213 ; ahn8_hal.c:642      LDI16 RP0,0xF213
.org 0x28CD
    PUSH16 RP0 ; ahn8_hal.c:643      PUSH16 RP0
.org 0x28CF
    LDI16 RP0,0x0004 ; ahn8_hal.c:644      LDI16 RP0,0x0004
.org 0x28D3
    LDI R1,0x00 ; ahn8_hal.c:645      LDI R1,0
.org 0x28D6
    POP16 RP1 ; ahn8_hal.c:646      POP16 RP1
.org 0x28D8
    STX [RP1],R0 ; ahn8_hal.c:647      STX [RP1],R0
.org 0x28DA
    LDI16 RP0,0x0000 ; ahn8_hal.c:649      LDI16 RP0,0x0000
.org 0x28DE
    JR +4 ; ahn8_hal.c:650      JR L_52
.org 0x28E0
    LDI16 RP0,0x0000 ; ahn8_hal.c:652      LDI16 RP0,0
.org 0x28E4
    LDI16 RP1,0x0008 ; ahn8_hal.c:654      LDI16 RP1,8
.org 0x28E8
    ADD16 RP3,RP1 ; ahn8_hal.c:655      ADD16 RP3,RP1
.org 0x28EA
    RET ; ahn8_hal.c:656      RET
.org 0x28EB
    LDI16 RP1,0x0008 ; ahn8_hal.c:660      LDI16 RP1,8
.org 0x28EF
    SUB16 RP3,RP1 ; ahn8_hal.c:661      SUB16 RP3,RP1
.org 0x28F1
    LDI16 RP1,0xA000 ; ahn8_hal.c:662      LDI16 RP1,0xA000
.org 0x28F5
    CMP16 RP3,RP1 ; ahn8_hal.c:663      CMP16 RP3,RP1
.org 0x28F7
    BHS +3 ; ahn8_hal.c:664      BHS +3
.org 0x28F9
    JMP 0x2993 ; ahn8_hal.c:665      JMP __frame_fault
.org 0x28FC
    LDS16 RP0,[SP+2] ; ahn8_hal.c:666      LDS16 RP0,[SP+2]
.org 0x28FF
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:667      STXI16 [RP3+0],RP0
.org 0x2902
    LDI16 RP0,0xF107 ; ahn8_hal.c:670      LDI16 RP0,0xF107
.org 0x2906
    PUSH16 RP0 ; ahn8_hal.c:671      PUSH16 RP0
.org 0x2908
    LDI16 RP0,0x0001 ; ahn8_hal.c:672      LDI16 RP0,0x0001
.org 0x290C
    LDI R1,0x00 ; ahn8_hal.c:673      LDI R1,0
.org 0x290F
    POP16 RP1 ; ahn8_hal.c:674      POP16 RP1
.org 0x2911
    STX [RP1],R0 ; ahn8_hal.c:675      STX [RP1],R0
.org 0x2913
    LDI16 RP0,0xF104 ; ahn8_hal.c:676      LDI16 RP0,0xF104
.org 0x2917
    PUSH16 RP0 ; ahn8_hal.c:677      PUSH16 RP0
.org 0x2919
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:678      LDXI16 RP0,[RP3+0]
.org 0x291C
    LDI R1,0x00 ; ahn8_hal.c:679      LDI R1,0
.org 0x291F
    LDI R1,0x00 ; ahn8_hal.c:680      LDI R1,0
.org 0x2922
    POP16 RP1 ; ahn8_hal.c:681      POP16 RP1
.org 0x2924
    STX [RP1],R0 ; ahn8_hal.c:682      STX [RP1],R0
.org 0x2926
    LDI16 RP0,0xF105 ; ahn8_hal.c:683      LDI16 RP0,0xF105
.org 0x292A
    PUSH16 RP0 ; ahn8_hal.c:684      PUSH16 RP0
.org 0x292C
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:685      LDXI16 RP0,[RP3+0]
.org 0x292F
    MOV R0,R1 ; ahn8_hal.c:686      MOV R0,R1
.org 0x2931
    LDI R1,0x00 ; ahn8_hal.c:687      LDI R1,0
.org 0x2934
    LDI R1,0x00 ; ahn8_hal.c:688      LDI R1,0
.org 0x2937
    LDI R1,0x00 ; ahn8_hal.c:689      LDI R1,0
.org 0x293A
    POP16 RP1 ; ahn8_hal.c:690      POP16 RP1
.org 0x293C
    STX [RP1],R0 ; ahn8_hal.c:691      STX [RP1],R0
.org 0x293E
    LDI16 RP0,0x0000 ; ahn8_hal.c:693      LDI16 RP0,0
.org 0x2942
    LDI16 RP1,0x0008 ; ahn8_hal.c:695      LDI16 RP1,8
.org 0x2946
    ADD16 RP3,RP1 ; ahn8_hal.c:696      ADD16 RP3,RP1
.org 0x2948
    RET ; ahn8_hal.c:697      RET
.org 0x2949
    LDI16 RP1,0x0008 ; ahn8_hal.c:701      LDI16 RP1,8
.org 0x294D
    SUB16 RP3,RP1 ; ahn8_hal.c:702      SUB16 RP3,RP1
.org 0x294F
    LDI16 RP1,0xA000 ; ahn8_hal.c:703      LDI16 RP1,0xA000
.org 0x2953
    CMP16 RP3,RP1 ; ahn8_hal.c:704      CMP16 RP3,RP1
.org 0x2955
    BLO +60 ; ahn8_hal.c:705      BLO __frame_fault
.org 0x2957
    LDS16 RP0,[SP+2] ; ahn8_hal.c:707      LDS16 RP0,[SP+2]
.org 0x295A
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:708      STXI16 [RP3+0],RP0
.org 0x295D
    LDI16 RP0,0xF106 ; ahn8_hal.c:711      LDI16 RP0,0xF106
.org 0x2961
    PUSH16 RP0 ; ahn8_hal.c:712      PUSH16 RP0
.org 0x2963
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:713      LDXI16 RP0,[RP3+0]
.org 0x2966
    LDI R1,0x00 ; ahn8_hal.c:714      LDI R1,0
.org 0x2969
    LDI R1,0x00 ; ahn8_hal.c:715      LDI R1,0
.org 0x296C
    POP16 RP1 ; ahn8_hal.c:716      POP16 RP1
.org 0x296E
    STX [RP1],R0 ; ahn8_hal.c:717      STX [RP1],R0
.org 0x2970
    LDI16 RP0,0xF106 ; ahn8_hal.c:718      LDI16 RP0,0xF106
.org 0x2974
    PUSH16 RP0 ; ahn8_hal.c:719      PUSH16 RP0
.org 0x2976
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:720      LDXI16 RP0,[RP3+0]
.org 0x2979
    MOV R0,R1 ; ahn8_hal.c:721      MOV R0,R1
.org 0x297B
    LDI R1,0x00 ; ahn8_hal.c:722      LDI R1,0
.org 0x297E
    LDI R1,0x00 ; ahn8_hal.c:723      LDI R1,0
.org 0x2981
    LDI R1,0x00 ; ahn8_hal.c:724      LDI R1,0
.org 0x2984
    POP16 RP1 ; ahn8_hal.c:725      POP16 RP1
.org 0x2986
    STX [RP1],R0 ; ahn8_hal.c:726      STX [RP1],R0
.org 0x2988
    LDI16 RP0,0x0000 ; ahn8_hal.c:728      LDI16 RP0,0
.org 0x298C
    LDI16 RP1,0x0008 ; ahn8_hal.c:730      LDI16 RP1,8
.org 0x2990
    ADD16 RP3,RP1 ; ahn8_hal.c:731      ADD16 RP3,RP1
.org 0x2992
    RET ; ahn8_hal.c:732      RET
.org 0x2993
    HALT ; ahn8_hal.c:734      HALT
.org 0x2994
    JR -3 ; ahn8_hal.c:735      JR __frame_fault
.org 0x2996
    RET ; ahn8_fs.c:52      RET
.org 0x2997
    LDI16 RP1,0x002A ; ahn8_fs.c:56      LDI16 RP1,42
.org 0x299B
    SUB16 RP3,RP1 ; ahn8_fs.c:57      SUB16 RP3,RP1
.org 0x299D
    LDI16 RP1,0xA000 ; ahn8_fs.c:58      LDI16 RP1,0xA000
.org 0x29A1
    CMP16 RP3,RP1 ; ahn8_fs.c:59      CMP16 RP3,RP1
.org 0x29A3
    BHS +3 ; ahn8_fs.c:60      BHS +3
.org 0x29A5
    JMP 0x43E7 ; ahn8_fs.c:61      JMP __frame_fault
.org 0x29A8
    LDI16 RP0,0x0000 ; ahn8_fs.c:77      LDI16 RP0,0x0000
.org 0x29AC
    LDI R1,0x00 ; ahn8_fs.c:78      LDI R1,0
.org 0x29AF
    ST [0x8BFB],R0 ; ahn8_fs.c:79      ST [g_mounted_562+0],R0
.org 0x29B3
    LDI16 RP0,0x0000 ; ahn8_fs.c:80      LDI16 RP0,0x0000
.org 0x29B7
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:81      ST16 [g_mode_554+0],RP0
.org 0x29BB
    LDI16 RP0,0x0000 ; ahn8_fs.c:82      LDI16 RP0,0x0000
.org 0x29BF
    LDI R1,0x00 ; ahn8_fs.c:83      LDI R1,0
.org 0x29C2
    ST [0x8BFC],R0 ; ahn8_fs.c:84      ST [g_cache_valid_563+0],R0
.org 0x29C6
    CALL 0x0FA3 ; ahn8_fs.c:86      CALL c_61686E385F73645F696E6974
.org 0x29C9
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:87      STXI16 [RP3+32],RP0
.org 0x29CC
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:88      LDXI16 RP0,[RP3+32]
.org 0x29CF
    OR R0,R1 ; ahn8_fs.c:89      OR R0,R1
.org 0x29D1
    BEQ +6 ; ahn8_fs.c:90      BEQ L_17
.org 0x29D3
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:92      LDXI16 RP0,[RP3+32]
.org 0x29D6
    JMP 0x30BB ; ahn8_fs.c:93      JMP L_1
.org 0x29D9
    LDI16 RP0,0x0004 ; ahn8_fs.c:96      LDI16 RP0,4
.org 0x29DD
    ADD16 RP0,RP3 ; ahn8_fs.c:97      ADD16 RP0,RP3
.org 0x29DF
    PUSH16 RP0 ; ahn8_fs.c:98      PUSH16 RP0
.org 0x29E1
    LDI16 RP0,0x0000 ; ahn8_fs.c:99      LDI16 RP0,0x0000
.org 0x29E5
    PUSH16 RP0 ; ahn8_fs.c:100      PUSH16 RP0
.org 0x29E7
    CALL 0x0FAC ; ahn8_fs.c:101      CALL c_61686E385F73645F6361706163697479
.org 0x29EA
    ADJSP +2 ; ahn8_fs.c:102      ADJSP +2
.org 0x29EC
    PUSH16 RP0 ; ahn8_fs.c:103      PUSH16 RP0
.org 0x29EE
    LDI16 RP0,0x0001 ; ahn8_fs.c:104      LDI16 RP0,0x0001
.org 0x29F2
    PUSH16 RP0 ; ahn8_fs.c:105      PUSH16 RP0
.org 0x29F4
    CALL 0x0FAC ; ahn8_fs.c:106      CALL c_61686E385F73645F6361706163697479
.org 0x29F7
    ADJSP +2 ; ahn8_fs.c:107      ADJSP +2
.org 0x29F9
    PUSH16 RP0 ; ahn8_fs.c:108      PUSH16 RP0
.org 0x29FB
    CALL 0x395B ; ahn8_fs.c:109      CALL fn_set32_58
.org 0x29FE
    ADJSP +6 ; ahn8_fs.c:110      ADJSP +6
.org 0x2A00
    MOV16 RP0,RP3 ; ahn8_fs.c:112      MOV16 RP0,RP3
.org 0x2A02
    PUSH16 RP0 ; ahn8_fs.c:113      PUSH16 RP0
.org 0x2A04
    LDI16 RP0,0x0000 ; ahn8_fs.c:114      LDI16 RP0,0x0000
.org 0x2A08
    PUSH16 RP0 ; ahn8_fs.c:115      PUSH16 RP0
.org 0x2A0A
    LDI16 RP0,0x0000 ; ahn8_fs.c:116      LDI16 RP0,0x0000
.org 0x2A0E
    PUSH16 RP0 ; ahn8_fs.c:117      PUSH16 RP0
.org 0x2A10
    CALL 0x395B ; ahn8_fs.c:118      CALL fn_set32_58
.org 0x2A13
    ADJSP +6 ; ahn8_fs.c:119      ADJSP +6
.org 0x2A15
    MOV16 RP0,RP3 ; ahn8_fs.c:120      MOV16 RP0,RP3
.org 0x2A17
    PUSH16 RP0 ; ahn8_fs.c:121      PUSH16 RP0
.org 0x2A19
    CALL 0x3E3B ; ahn8_fs.c:122      CALL fn_block_67
.org 0x2A1C
    ADJSP +2 ; ahn8_fs.c:123      ADJSP +2
.org 0x2A1E
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:124      STXI16 [RP3+32],RP0
.org 0x2A21
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:125      LDXI16 RP0,[RP3+32]
.org 0x2A24
    OR R0,R1 ; ahn8_fs.c:126      OR R0,R1
.org 0x2A26
    BEQ +6 ; ahn8_fs.c:127      BEQ L_19
.org 0x2A28
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:129      LDXI16 RP0,[RP3+32]
.org 0x2A2B
    JMP 0x30BB ; ahn8_fs.c:130      JMP L_1
.org 0x2A2E
    LDI16 RP0,0x01FE ; ahn8_fs.c:133      LDI16 RP0,0x01FE
.org 0x2A32
    PUSH16 RP0 ; ahn8_fs.c:134      PUSH16 RP0
.org 0x2A34
    CALL 0x38AC ; ahn8_fs.c:135      CALL fn_word_at_56
.org 0x2A37
    ADJSP +2 ; ahn8_fs.c:136      ADJSP +2
.org 0x2A39
    LDI16 RP1,0xAA55 ; ahn8_fs.c:137      LDI16 RP1,0xAA55
.org 0x2A3D
    CMP16 RP0,RP1 ; ahn8_fs.c:138      CMP16 RP0,RP1
.org 0x2A3F
    BEQ +7 ; ahn8_fs.c:139      BEQ L_21
.org 0x2A41
    LDI16 RP0,0x0101 ; ahn8_fs.c:141      LDI16 RP0,0x0101
.org 0x2A45
    JMP 0x30BB ; ahn8_fs.c:142      JMP L_1
.org 0x2A48
    LDI16 RP0,0x89C9 ; ahn8_fs.c:145      LDI16 RP0,g_sector_0
.org 0x2A4C
    LDI16 RP1,0x01C2 ; ahn8_fs.c:146      LDI16 RP1,0x01C2
.org 0x2A50
    ADD16 RP0,RP1 ; ahn8_fs.c:147      ADD16 RP0,RP1
.org 0x2A52
    LDX R0,[RP0] ; ahn8_fs.c:148      LDX R0,[RP0]
.org 0x2A54
    LDI R1,0x00 ; ahn8_fs.c:149      LDI R1,0
.org 0x2A57
    LDI16 RP1,0x000B ; ahn8_fs.c:150      LDI16 RP1,0x000B
.org 0x2A5B
    CMP16 RP0,RP1 ; ahn8_fs.c:151      CMP16 RP0,RP1
.org 0x2A5D
    BEQ +43 ; ahn8_fs.c:152      BEQ L_25
.org 0x2A5F
    LDI16 RP0,0x89C9 ; ahn8_fs.c:154      LDI16 RP0,g_sector_0
.org 0x2A63
    LDI16 RP1,0x01C2 ; ahn8_fs.c:155      LDI16 RP1,0x01C2
.org 0x2A67
    ADD16 RP0,RP1 ; ahn8_fs.c:156      ADD16 RP0,RP1
.org 0x2A69
    LDX R0,[RP0] ; ahn8_fs.c:157      LDX R0,[RP0]
.org 0x2A6B
    LDI R1,0x00 ; ahn8_fs.c:158      LDI R1,0
.org 0x2A6E
    LDI16 RP1,0x000C ; ahn8_fs.c:159      LDI16 RP1,0x000C
.org 0x2A72
    CMP16 RP0,RP1 ; ahn8_fs.c:160      CMP16 RP0,RP1
.org 0x2A74
    LDI16 RP0,0x0001 ; ahn8_fs.c:161      LDI16 RP0,1
.org 0x2A78
    BNE +4 ; ahn8_fs.c:162      BNE +4
.org 0x2A7A
    LDI16 RP0,0x0000 ; ahn8_fs.c:163      LDI16 RP0,0
.org 0x2A7E
    OR R0,R1 ; ahn8_fs.c:164      OR R0,R1
.org 0x2A80
    LDI16 RP0,0x0000 ; ahn8_fs.c:165      LDI16 RP0,0
.org 0x2A84
    BEQ +2 ; ahn8_fs.c:166      BEQ +2
.org 0x2A86
    INC16 RP0 ; ahn8_fs.c:167      INC16 RP0
.org 0x2A88
    JR +4 ; ahn8_fs.c:168      JR L_26
.org 0x2A8A
    LDI16 RP0,0x0000 ; ahn8_fs.c:170      LDI16 RP0,0
.org 0x2A8E
    OR R0,R1 ; ahn8_fs.c:172      OR R0,R1
.org 0x2A90
    BEQ +7 ; ahn8_fs.c:173      BEQ L_23
.org 0x2A92
    LDI16 RP0,0x0101 ; ahn8_fs.c:175      LDI16 RP0,0x0101
.org 0x2A96
    JMP 0x30BB ; ahn8_fs.c:176      JMP L_1
.org 0x2A99
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:179      LDI16 RP0,g_partition_512
.org 0x2A9D
    PUSH16 RP0 ; ahn8_fs.c:180      PUSH16 RP0
.org 0x2A9F
    LDI16 RP0,0x01C6 ; ahn8_fs.c:181      LDI16 RP0,0x01C6
.org 0x2AA3
    PUSH16 RP0 ; ahn8_fs.c:182      PUSH16 RP0
.org 0x2AA5
    CALL 0x3903 ; ahn8_fs.c:183      CALL fn_read32_57
.org 0x2AA8
    ADJSP +4 ; ahn8_fs.c:184      ADJSP +4
.org 0x2AAA
    LDI16 RP0,0x0008 ; ahn8_fs.c:185      LDI16 RP0,8
.org 0x2AAE
    ADD16 RP0,RP3 ; ahn8_fs.c:186      ADD16 RP0,RP3
.org 0x2AB0
    PUSH16 RP0 ; ahn8_fs.c:187      PUSH16 RP0
.org 0x2AB2
    LDI16 RP0,0x01CA ; ahn8_fs.c:188      LDI16 RP0,0x01CA
.org 0x2AB6
    PUSH16 RP0 ; ahn8_fs.c:189      PUSH16 RP0
.org 0x2AB8
    CALL 0x3903 ; ahn8_fs.c:190      CALL fn_read32_57
.org 0x2ABB
    ADJSP +4 ; ahn8_fs.c:191      ADJSP +4
.org 0x2ABD
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:193      LDI16 RP0,g_partition_512
.org 0x2AC1
    LDI16 RP1,0x0002 ; ahn8_fs.c:194      LDI16 RP1,2
.org 0x2AC5
    ADD16 RP0,RP1 ; ahn8_fs.c:195      ADD16 RP0,RP1
.org 0x2AC7
    LDX16 RP0,[RP0] ; ahn8_fs.c:196      LDX16 RP0,[RP0]
.org 0x2AC9
    OR R0,R1 ; ahn8_fs.c:197      OR R0,R1
.org 0x2ACB
    BNE +34 ; ahn8_fs.c:198      BNE L_29
.org 0x2ACD
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:200      LDI16 RP0,g_partition_512
.org 0x2AD1
    LDX16 RP0,[RP0] ; ahn8_fs.c:201      LDX16 RP0,[RP0]
.org 0x2AD3
    LDI16 RP1,0x0040 ; ahn8_fs.c:202      LDI16 RP1,0x0040
.org 0x2AD7
    CMP16 RP0,RP1 ; ahn8_fs.c:203      CMP16 RP0,RP1
.org 0x2AD9
    LDI16 RP0,0x0001 ; ahn8_fs.c:204      LDI16 RP0,1
.org 0x2ADD
    BLO +4 ; ahn8_fs.c:205      BLO +4
.org 0x2ADF
    LDI16 RP0,0x0000 ; ahn8_fs.c:206      LDI16 RP0,0
.org 0x2AE3
    OR R0,R1 ; ahn8_fs.c:207      OR R0,R1
.org 0x2AE5
    LDI16 RP0,0x0000 ; ahn8_fs.c:208      LDI16 RP0,0
.org 0x2AE9
    BEQ +2 ; ahn8_fs.c:209      BEQ +2
.org 0x2AEB
    INC16 RP0 ; ahn8_fs.c:210      INC16 RP0
.org 0x2AED
    JR +4 ; ahn8_fs.c:211      JR L_30
.org 0x2AEF
    LDI16 RP0,0x0000 ; ahn8_fs.c:213      LDI16 RP0,0
.org 0x2AF3
    OR R0,R1 ; ahn8_fs.c:215      OR R0,R1
.org 0x2AF5
    BEQ +7 ; ahn8_fs.c:216      BEQ L_27
.org 0x2AF7
    LDI16 RP0,0x0101 ; ahn8_fs.c:218      LDI16 RP0,0x0101
.org 0x2AFB
    JMP 0x30BB ; ahn8_fs.c:219      JMP L_1
.org 0x2AFE
    LDI16 RP0,0x000C ; ahn8_fs.c:222      LDI16 RP0,12
.org 0x2B02
    ADD16 RP0,RP3 ; ahn8_fs.c:223      ADD16 RP0,RP3
.org 0x2B04
    PUSH16 RP0 ; ahn8_fs.c:224      PUSH16 RP0
.org 0x2B06
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:225      LDI16 RP0,g_partition_512
.org 0x2B0A
    PUSH16 RP0 ; ahn8_fs.c:226      PUSH16 RP0
.org 0x2B0C
    LDI16 RP0,0x0008 ; ahn8_fs.c:227      LDI16 RP0,8
.org 0x2B10
    ADD16 RP0,RP3 ; ahn8_fs.c:228      ADD16 RP0,RP3
.org 0x2B12
    PUSH16 RP0 ; ahn8_fs.c:229      PUSH16 RP0
.org 0x2B14
    CALL 0x3AFD ; ahn8_fs.c:230      CALL fn_add32_62
.org 0x2B17
    ADJSP +6 ; ahn8_fs.c:231      ADJSP +6
.org 0x2B19
    OR R0,R1 ; ahn8_fs.c:232      OR R0,R1
.org 0x2B1B
    BNE +33 ; ahn8_fs.c:233      BNE L_33
.org 0x2B1D
    LDI16 RP0,0x0004 ; ahn8_fs.c:235      LDI16 RP0,4
.org 0x2B21
    ADD16 RP0,RP3 ; ahn8_fs.c:236      ADD16 RP0,RP3
.org 0x2B23
    PUSH16 RP0 ; ahn8_fs.c:237      PUSH16 RP0
.org 0x2B25
    LDI16 RP0,0x000C ; ahn8_fs.c:238      LDI16 RP0,12
.org 0x2B29
    ADD16 RP0,RP3 ; ahn8_fs.c:239      ADD16 RP0,RP3
.org 0x2B2B
    PUSH16 RP0 ; ahn8_fs.c:240      PUSH16 RP0
.org 0x2B2D
    CALL 0x3A6D ; ahn8_fs.c:241      CALL fn_lt32_61
.org 0x2B30
    ADJSP +4 ; ahn8_fs.c:242      ADJSP +4
.org 0x2B32
    OR R0,R1 ; ahn8_fs.c:243      OR R0,R1
.org 0x2B34
    LDI16 RP0,0x0000 ; ahn8_fs.c:244      LDI16 RP0,0
.org 0x2B38
    BEQ +2 ; ahn8_fs.c:245      BEQ +2
.org 0x2B3A
    INC16 RP0 ; ahn8_fs.c:246      INC16 RP0
.org 0x2B3C
    JR +4 ; ahn8_fs.c:247      JR L_34
.org 0x2B3E
    LDI16 RP0,0x0001 ; ahn8_fs.c:249      LDI16 RP0,1
.org 0x2B42
    OR R0,R1 ; ahn8_fs.c:251      OR R0,R1
.org 0x2B44
    BEQ +7 ; ahn8_fs.c:252      BEQ L_31
.org 0x2B46
    LDI16 RP0,0x0101 ; ahn8_fs.c:254      LDI16 RP0,0x0101
.org 0x2B4A
    JMP 0x30BB ; ahn8_fs.c:255      JMP L_1
.org 0x2B4D
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:258      LDI16 RP0,g_partition_512
.org 0x2B51
    PUSH16 RP0 ; ahn8_fs.c:259      PUSH16 RP0
.org 0x2B53
    CALL 0x3E3B ; ahn8_fs.c:260      CALL fn_block_67
.org 0x2B56
    ADJSP +2 ; ahn8_fs.c:261      ADJSP +2
.org 0x2B58
    STXI16 [RP3+32],RP0 ; ahn8_fs.c:262      STXI16 [RP3+32],RP0
.org 0x2B5B
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:263      LDXI16 RP0,[RP3+32]
.org 0x2B5E
    OR R0,R1 ; ahn8_fs.c:264      OR R0,R1
.org 0x2B60
    BEQ +6 ; ahn8_fs.c:265      BEQ L_35
.org 0x2B62
    LDXI16 RP0,[RP3+32] ; ahn8_fs.c:267      LDXI16 RP0,[RP3+32]
.org 0x2B65
    JMP 0x30BB ; ahn8_fs.c:268      JMP L_1
.org 0x2B68
    LDI16 RP0,0x01FE ; ahn8_fs.c:271      LDI16 RP0,0x01FE
.org 0x2B6C
    PUSH16 RP0 ; ahn8_fs.c:272      PUSH16 RP0
.org 0x2B6E
    CALL 0x38AC ; ahn8_fs.c:273      CALL fn_word_at_56
.org 0x2B71
    ADJSP +2 ; ahn8_fs.c:274      ADJSP +2
.org 0x2B73
    LDI16 RP1,0xAA55 ; ahn8_fs.c:275      LDI16 RP1,0xAA55
.org 0x2B77
    CMP16 RP0,RP1 ; ahn8_fs.c:276      CMP16 RP0,RP1
.org 0x2B79
    BNE +39 ; ahn8_fs.c:277      BNE L_47
.org 0x2B7B
    LDI16 RP0,0x000B ; ahn8_fs.c:279      LDI16 RP0,0x000B
.org 0x2B7F
    PUSH16 RP0 ; ahn8_fs.c:280      PUSH16 RP0
.org 0x2B81
    CALL 0x38AC ; ahn8_fs.c:281      CALL fn_word_at_56
.org 0x2B84
    ADJSP +2 ; ahn8_fs.c:282      ADJSP +2
.org 0x2B86
    LDI16 RP1,0x0200 ; ahn8_fs.c:283      LDI16 RP1,0x0200
.org 0x2B8A
    CMP16 RP0,RP1 ; ahn8_fs.c:284      CMP16 RP0,RP1
.org 0x2B8C
    LDI16 RP0,0x0001 ; ahn8_fs.c:285      LDI16 RP0,1
.org 0x2B90
    BNE +4 ; ahn8_fs.c:286      BNE +4
.org 0x2B92
    LDI16 RP0,0x0000 ; ahn8_fs.c:287      LDI16 RP0,0
.org 0x2B96
    OR R0,R1 ; ahn8_fs.c:288      OR R0,R1
.org 0x2B98
    LDI16 RP0,0x0000 ; ahn8_fs.c:289      LDI16 RP0,0
.org 0x2B9C
    BEQ +2 ; ahn8_fs.c:290      BEQ +2
.org 0x2B9E
    INC16 RP0 ; ahn8_fs.c:291      INC16 RP0
.org 0x2BA0
    JR +4 ; ahn8_fs.c:292      JR L_48
.org 0x2BA2
    LDI16 RP0,0x0001 ; ahn8_fs.c:294      LDI16 RP0,1
.org 0x2BA6
    OR R0,R1 ; ahn8_fs.c:296      OR R0,R1
.org 0x2BA8
    BNE +39 ; ahn8_fs.c:297      BNE L_45
.org 0x2BAA
    LDI16 RP0,0x0011 ; ahn8_fs.c:299      LDI16 RP0,0x0011
.org 0x2BAE
    PUSH16 RP0 ; ahn8_fs.c:300      PUSH16 RP0
.org 0x2BB0
    CALL 0x38AC ; ahn8_fs.c:301      CALL fn_word_at_56
.org 0x2BB3
    ADJSP +2 ; ahn8_fs.c:302      ADJSP +2
.org 0x2BB5
    LDI16 RP1,0x0000 ; ahn8_fs.c:303      LDI16 RP1,0x0000
.org 0x2BB9
    CMP16 RP0,RP1 ; ahn8_fs.c:304      CMP16 RP0,RP1
.org 0x2BBB
    LDI16 RP0,0x0001 ; ahn8_fs.c:305      LDI16 RP0,1
.org 0x2BBF
    BNE +4 ; ahn8_fs.c:306      BNE +4
.org 0x2BC1
    LDI16 RP0,0x0000 ; ahn8_fs.c:307      LDI16 RP0,0
.org 0x2BC5
    OR R0,R1 ; ahn8_fs.c:308      OR R0,R1
.org 0x2BC7
    LDI16 RP0,0x0000 ; ahn8_fs.c:309      LDI16 RP0,0
.org 0x2BCB
    BEQ +2 ; ahn8_fs.c:310      BEQ +2
.org 0x2BCD
    INC16 RP0 ; ahn8_fs.c:311      INC16 RP0
.org 0x2BCF
    JR +4 ; ahn8_fs.c:312      JR L_46
.org 0x2BD1
    LDI16 RP0,0x0001 ; ahn8_fs.c:314      LDI16 RP0,1
.org 0x2BD5
    OR R0,R1 ; ahn8_fs.c:316      OR R0,R1
.org 0x2BD7
    BNE +39 ; ahn8_fs.c:317      BNE L_43
.org 0x2BD9
    LDI16 RP0,0x0013 ; ahn8_fs.c:319      LDI16 RP0,0x0013
.org 0x2BDD
    PUSH16 RP0 ; ahn8_fs.c:320      PUSH16 RP0
.org 0x2BDF
    CALL 0x38AC ; ahn8_fs.c:321      CALL fn_word_at_56
.org 0x2BE2
    ADJSP +2 ; ahn8_fs.c:322      ADJSP +2
.org 0x2BE4
    LDI16 RP1,0x0000 ; ahn8_fs.c:323      LDI16 RP1,0x0000
.org 0x2BE8
    CMP16 RP0,RP1 ; ahn8_fs.c:324      CMP16 RP0,RP1
.org 0x2BEA
    LDI16 RP0,0x0001 ; ahn8_fs.c:325      LDI16 RP0,1
.org 0x2BEE
    BNE +4 ; ahn8_fs.c:326      BNE +4
.org 0x2BF0
    LDI16 RP0,0x0000 ; ahn8_fs.c:327      LDI16 RP0,0
.org 0x2BF4
    OR R0,R1 ; ahn8_fs.c:328      OR R0,R1
.org 0x2BF6
    LDI16 RP0,0x0000 ; ahn8_fs.c:329      LDI16 RP0,0
.org 0x2BFA
    BEQ +2 ; ahn8_fs.c:330      BEQ +2
.org 0x2BFC
    INC16 RP0 ; ahn8_fs.c:331      INC16 RP0
.org 0x2BFE
    JR +4 ; ahn8_fs.c:332      JR L_44
.org 0x2C00
    LDI16 RP0,0x0001 ; ahn8_fs.c:334      LDI16 RP0,1
.org 0x2C04
    OR R0,R1 ; ahn8_fs.c:336      OR R0,R1
.org 0x2C06
    BNE +39 ; ahn8_fs.c:337      BNE L_41
.org 0x2C08
    LDI16 RP0,0x0016 ; ahn8_fs.c:339      LDI16 RP0,0x0016
.org 0x2C0C
    PUSH16 RP0 ; ahn8_fs.c:340      PUSH16 RP0
.org 0x2C0E
    CALL 0x38AC ; ahn8_fs.c:341      CALL fn_word_at_56
.org 0x2C11
    ADJSP +2 ; ahn8_fs.c:342      ADJSP +2
.org 0x2C13
    LDI16 RP1,0x0000 ; ahn8_fs.c:343      LDI16 RP1,0x0000
.org 0x2C17
    CMP16 RP0,RP1 ; ahn8_fs.c:344      CMP16 RP0,RP1
.org 0x2C19
    LDI16 RP0,0x0001 ; ahn8_fs.c:345      LDI16 RP0,1
.org 0x2C1D
    BNE +4 ; ahn8_fs.c:346      BNE +4
.org 0x2C1F
    LDI16 RP0,0x0000 ; ahn8_fs.c:347      LDI16 RP0,0
.org 0x2C23
    OR R0,R1 ; ahn8_fs.c:348      OR R0,R1
.org 0x2C25
    LDI16 RP0,0x0000 ; ahn8_fs.c:349      LDI16 RP0,0
.org 0x2C29
    BEQ +2 ; ahn8_fs.c:350      BEQ +2
.org 0x2C2B
    INC16 RP0 ; ahn8_fs.c:351      INC16 RP0
.org 0x2C2D
    JR +4 ; ahn8_fs.c:352      JR L_42
.org 0x2C2F
    LDI16 RP0,0x0001 ; ahn8_fs.c:354      LDI16 RP0,1
.org 0x2C33
    OR R0,R1 ; ahn8_fs.c:356      OR R0,R1
.org 0x2C35
    BNE +39 ; ahn8_fs.c:357      BNE L_39
.org 0x2C37
    LDI16 RP0,0x002A ; ahn8_fs.c:359      LDI16 RP0,0x002A
.org 0x2C3B
    PUSH16 RP0 ; ahn8_fs.c:360      PUSH16 RP0
.org 0x2C3D
    CALL 0x38AC ; ahn8_fs.c:361      CALL fn_word_at_56
.org 0x2C40
    ADJSP +2 ; ahn8_fs.c:362      ADJSP +2
.org 0x2C42
    LDI16 RP1,0x0000 ; ahn8_fs.c:363      LDI16 RP1,0x0000
.org 0x2C46
    CMP16 RP0,RP1 ; ahn8_fs.c:364      CMP16 RP0,RP1
.org 0x2C48
    LDI16 RP0,0x0001 ; ahn8_fs.c:365      LDI16 RP0,1
.org 0x2C4C
    BNE +4 ; ahn8_fs.c:366      BNE +4
.org 0x2C4E
    LDI16 RP0,0x0000 ; ahn8_fs.c:367      LDI16 RP0,0
.org 0x2C52
    OR R0,R1 ; ahn8_fs.c:368      OR R0,R1
.org 0x2C54
    LDI16 RP0,0x0000 ; ahn8_fs.c:369      LDI16 RP0,0
.org 0x2C58
    BEQ +2 ; ahn8_fs.c:370      BEQ +2
.org 0x2C5A
    INC16 RP0 ; ahn8_fs.c:371      INC16 RP0
.org 0x2C5C
    JR +4 ; ahn8_fs.c:372      JR L_40
.org 0x2C5E
    LDI16 RP0,0x0001 ; ahn8_fs.c:374      LDI16 RP0,1
.org 0x2C62
    OR R0,R1 ; ahn8_fs.c:376      OR R0,R1
.org 0x2C64
    BEQ +7 ; ahn8_fs.c:377      BEQ L_37
.org 0x2C66
    LDI16 RP0,0x0101 ; ahn8_fs.c:379      LDI16 RP0,0x0101
.org 0x2C6A
    JMP 0x30BB ; ahn8_fs.c:380      JMP L_1
.org 0x2C6D
    LDI16 RP0,0x89C9 ; ahn8_fs.c:383      LDI16 RP0,g_sector_0
.org 0x2C71
    LDI16 RP1,0x000D ; ahn8_fs.c:384      LDI16 RP1,0x000D
.org 0x2C75
    ADD16 RP0,RP1 ; ahn8_fs.c:385      ADD16 RP0,RP1
.org 0x2C77
    LDX R0,[RP0] ; ahn8_fs.c:386      LDX R0,[RP0]
.org 0x2C79
    LDI R1,0x00 ; ahn8_fs.c:387      LDI R1,0
.org 0x2C7C
    ST16 [0x8BF1],RP0 ; ahn8_fs.c:388      ST16 [g_spc_552+0],RP0
.org 0x2C80
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:389      LD16 RP0,[g_spc_552]
.org 0x2C84
    OR R0,R1 ; ahn8_fs.c:390      OR R0,R1
.org 0x2C86
    BEQ +32 ; ahn8_fs.c:391      BEQ L_53
.org 0x2C88
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:393      LD16 RP0,[g_spc_552]
.org 0x2C8C
    LDI16 RP1,0x0080 ; ahn8_fs.c:394      LDI16 RP1,0x0080
.org 0x2C90
    CMP16 RP0,RP1 ; ahn8_fs.c:395      CMP16 RP0,RP1
.org 0x2C92
    LDI16 RP0,0x0001 ; ahn8_fs.c:396      LDI16 RP0,1
.org 0x2C96
    BHI +4 ; ahn8_fs.c:397      BHI +4
.org 0x2C98
    LDI16 RP0,0x0000 ; ahn8_fs.c:398      LDI16 RP0,0
.org 0x2C9C
    OR R0,R1 ; ahn8_fs.c:399      OR R0,R1
.org 0x2C9E
    LDI16 RP0,0x0000 ; ahn8_fs.c:400      LDI16 RP0,0
.org 0x2CA2
    BEQ +2 ; ahn8_fs.c:401      BEQ +2
.org 0x2CA4
    INC16 RP0 ; ahn8_fs.c:402      INC16 RP0
.org 0x2CA6
    JR +4 ; ahn8_fs.c:403      JR L_54
.org 0x2CA8
    LDI16 RP0,0x0001 ; ahn8_fs.c:405      LDI16 RP0,1
.org 0x2CAC
    OR R0,R1 ; ahn8_fs.c:407      OR R0,R1
.org 0x2CAE
    BNE +32 ; ahn8_fs.c:408      BNE L_51
.org 0x2CB0
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:410      LD16 RP0,[g_spc_552]
.org 0x2CB4
    PUSH16 RP0 ; ahn8_fs.c:411      PUSH16 RP0
.org 0x2CB6
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:412      LD16 RP0,[g_spc_552]
.org 0x2CBA
    DEC16 RP0 ; ahn8_fs.c:413      DEC16 RP0
.org 0x2CBC
    MOV16 RP1,RP0 ; ahn8_fs.c:414      MOV16 RP1,RP0
.org 0x2CBE
    POP16 RP0 ; ahn8_fs.c:415      POP16 RP0
.org 0x2CC0
    AND R0,R2 ; ahn8_fs.c:416      AND R0,R2
.org 0x2CC2
    AND R1,R3 ; ahn8_fs.c:417      AND R1,R3
.org 0x2CC4
    OR R0,R1 ; ahn8_fs.c:418      OR R0,R1
.org 0x2CC6
    LDI16 RP0,0x0000 ; ahn8_fs.c:419      LDI16 RP0,0
.org 0x2CCA
    BEQ +2 ; ahn8_fs.c:420      BEQ +2
.org 0x2CCC
    INC16 RP0 ; ahn8_fs.c:421      INC16 RP0
.org 0x2CCE
    JR +4 ; ahn8_fs.c:422      JR L_52
.org 0x2CD0
    LDI16 RP0,0x0001 ; ahn8_fs.c:424      LDI16 RP0,1
.org 0x2CD4
    OR R0,R1 ; ahn8_fs.c:426      OR R0,R1
.org 0x2CD6
    BEQ +7 ; ahn8_fs.c:427      BEQ L_49
.org 0x2CD8
    LDI16 RP0,0x0101 ; ahn8_fs.c:429      LDI16 RP0,0x0101
.org 0x2CDC
    JMP 0x30BB ; ahn8_fs.c:430      JMP L_1
.org 0x2CDF
    LDI16 RP0,0x000E ; ahn8_fs.c:433      LDI16 RP0,0x000E
.org 0x2CE3
    PUSH16 RP0 ; ahn8_fs.c:434      PUSH16 RP0
.org 0x2CE5
    CALL 0x38AC ; ahn8_fs.c:435      CALL fn_word_at_56
.org 0x2CE8
    ADJSP +2 ; ahn8_fs.c:436      ADJSP +2
.org 0x2CEA
    STXI16 [RP3+34],RP0 ; ahn8_fs.c:437      STXI16 [RP3+34],RP0
.org 0x2CED
    LDI16 RP0,0x89C9 ; ahn8_fs.c:438      LDI16 RP0,g_sector_0
.org 0x2CF1
    LDI16 RP1,0x0010 ; ahn8_fs.c:439      LDI16 RP1,0x0010
.org 0x2CF5
    ADD16 RP0,RP1 ; ahn8_fs.c:440      ADD16 RP0,RP1
.org 0x2CF7
    LDX R0,[RP0] ; ahn8_fs.c:441      LDX R0,[RP0]
.org 0x2CF9
    LDI R1,0x00 ; ahn8_fs.c:442      LDI R1,0
.org 0x2CFC
    STXI16 [RP3+36],RP0 ; ahn8_fs.c:443      STXI16 [RP3+36],RP0
.org 0x2CFF
    LDI16 RP0,0x0028 ; ahn8_fs.c:444      LDI16 RP0,0x0028
.org 0x2D03
    PUSH16 RP0 ; ahn8_fs.c:445      PUSH16 RP0
.org 0x2D05
    CALL 0x38AC ; ahn8_fs.c:446      CALL fn_word_at_56
.org 0x2D08
    ADJSP +2 ; ahn8_fs.c:447      ADJSP +2
.org 0x2D0A
    STXI16 [RP3+40],RP0 ; ahn8_fs.c:448      STXI16 [RP3+40],RP0
.org 0x2D0D
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:450      LDXI16 RP0,[RP3+34]
.org 0x2D10
    LDI16 RP1,0x0001 ; ahn8_fs.c:451      LDI16 RP1,0x0001
.org 0x2D14
    CMP16 RP0,RP1 ; ahn8_fs.c:452      CMP16 RP0,RP1
.org 0x2D16
    BLO +58 ; ahn8_fs.c:453      BLO L_59
.org 0x2D18
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:455      LDXI16 RP0,[RP3+36]
.org 0x2D1B
    LDI16 RP1,0x0001 ; ahn8_fs.c:456      LDI16 RP1,0x0001
.org 0x2D1F
    CMP16 RP0,RP1 ; ahn8_fs.c:457      CMP16 RP0,RP1
.org 0x2D21
    BEQ +31 ; ahn8_fs.c:458      BEQ L_61
.org 0x2D23
    LDXI16 RP0,[RP3+36] ; ahn8_fs.c:460      LDXI16 RP0,[RP3+36]
.org 0x2D26
    LDI16 RP1,0x0002 ; ahn8_fs.c:461      LDI16 RP1,0x0002
.org 0x2D2A
    CMP16 RP0,RP1 ; ahn8_fs.c:462      CMP16 RP0,RP1
.org 0x2D2C
    LDI16 RP0,0x0001 ; ahn8_fs.c:463      LDI16 RP0,1
.org 0x2D30
    BNE +4 ; ahn8_fs.c:464      BNE +4
.org 0x2D32
    LDI16 RP0,0x0000 ; ahn8_fs.c:465      LDI16 RP0,0
.org 0x2D36
    OR R0,R1 ; ahn8_fs.c:466      OR R0,R1
.org 0x2D38
    LDI16 RP0,0x0000 ; ahn8_fs.c:467      LDI16 RP0,0
.org 0x2D3C
    BEQ +2 ; ahn8_fs.c:468      BEQ +2
.org 0x2D3E
    INC16 RP0 ; ahn8_fs.c:469      INC16 RP0
.org 0x2D40
    JR +4 ; ahn8_fs.c:470      JR L_62
.org 0x2D42
    LDI16 RP0,0x0000 ; ahn8_fs.c:472      LDI16 RP0,0
.org 0x2D46
    OR R0,R1 ; ahn8_fs.c:474      OR R0,R1
.org 0x2D48
    LDI16 RP0,0x0000 ; ahn8_fs.c:475      LDI16 RP0,0
.org 0x2D4C
    BEQ +2 ; ahn8_fs.c:476      BEQ +2
.org 0x2D4E
    INC16 RP0 ; ahn8_fs.c:477      INC16 RP0
.org 0x2D50
    JR +4 ; ahn8_fs.c:478      JR L_60
.org 0x2D52
    LDI16 RP0,0x0001 ; ahn8_fs.c:480      LDI16 RP0,1
.org 0x2D56
    OR R0,R1 ; ahn8_fs.c:482      OR R0,R1
.org 0x2D58
    BNE +21 ; ahn8_fs.c:483      BNE L_57
.org 0x2D5A
    LDXI16 RP0,[RP3+40] ; ahn8_fs.c:485      LDXI16 RP0,[RP3+40]
.org 0x2D5D
    ANDI R0,0x80 ; ahn8_fs.c:486      ANDI R0,128
.org 0x2D60
    LDI R1,0x00 ; ahn8_fs.c:487      LDI R1,0
.org 0x2D63
    OR R0,R1 ; ahn8_fs.c:488      OR R0,R1
.org 0x2D65
    LDI16 RP0,0x0000 ; ahn8_fs.c:489      LDI16 RP0,0
.org 0x2D69
    BEQ +2 ; ahn8_fs.c:490      BEQ +2
.org 0x2D6B
    INC16 RP0 ; ahn8_fs.c:491      INC16 RP0
.org 0x2D6D
    JR +4 ; ahn8_fs.c:492      JR L_58
.org 0x2D6F
    LDI16 RP0,0x0001 ; ahn8_fs.c:494      LDI16 RP0,1
.org 0x2D73
    OR R0,R1 ; ahn8_fs.c:496      OR R0,R1
.org 0x2D75
    BEQ +7 ; ahn8_fs.c:497      BEQ L_55
.org 0x2D77
    LDI16 RP0,0x0101 ; ahn8_fs.c:499      LDI16 RP0,0x0101
.org 0x2D7B
    JMP 0x30BB ; ahn8_fs.c:500      JMP L_1
.org 0x2D7E
    LDI16 RP0,0x0010 ; ahn8_fs.c:503      LDI16 RP0,16
.org 0x2D82
    ADD16 RP0,RP3 ; ahn8_fs.c:504      ADD16 RP0,RP3
.org 0x2D84
    PUSH16 RP0 ; ahn8_fs.c:505      PUSH16 RP0
.org 0x2D86
    LDI16 RP0,0x0020 ; ahn8_fs.c:506      LDI16 RP0,0x0020
.org 0x2D8A
    PUSH16 RP0 ; ahn8_fs.c:507      PUSH16 RP0
.org 0x2D8C
    CALL 0x3903 ; ahn8_fs.c:508      CALL fn_read32_57
.org 0x2D8F
    ADJSP +4 ; ahn8_fs.c:509      ADJSP +4
.org 0x2D91
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:510      LDI16 RP0,g_fat_size_524
.org 0x2D95
    PUSH16 RP0 ; ahn8_fs.c:511      PUSH16 RP0
.org 0x2D97
    LDI16 RP0,0x0024 ; ahn8_fs.c:512      LDI16 RP0,0x0024
.org 0x2D9B
    PUSH16 RP0 ; ahn8_fs.c:513      PUSH16 RP0
.org 0x2D9D
    CALL 0x3903 ; ahn8_fs.c:514      CALL fn_read32_57
.org 0x2DA0
    ADJSP +4 ; ahn8_fs.c:515      ADJSP +4
.org 0x2DA2
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:516      LDI16 RP0,g_root_536
.org 0x2DA6
    PUSH16 RP0 ; ahn8_fs.c:517      PUSH16 RP0
.org 0x2DA8
    LDI16 RP0,0x002C ; ahn8_fs.c:518      LDI16 RP0,0x002C
.org 0x2DAC
    PUSH16 RP0 ; ahn8_fs.c:519      PUSH16 RP0
.org 0x2DAE
    CALL 0x3903 ; ahn8_fs.c:520      CALL fn_read32_57
.org 0x2DB1
    ADJSP +4 ; ahn8_fs.c:521      ADJSP +4
.org 0x2DB3
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:523      LDI16 RP0,g_fat_size_524
.org 0x2DB7
    LDX16 RP0,[RP0] ; ahn8_fs.c:524      LDX16 RP0,[RP0]
.org 0x2DB9
    OR R0,R1 ; ahn8_fs.c:525      OR R0,R1
.org 0x2DBB
    BNE +40 ; ahn8_fs.c:526      BNE L_67
.org 0x2DBD
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:528      LDI16 RP0,g_fat_size_524
.org 0x2DC1
    LDI16 RP1,0x0002 ; ahn8_fs.c:529      LDI16 RP1,2
.org 0x2DC5
    ADD16 RP0,RP1 ; ahn8_fs.c:530      ADD16 RP0,RP1
.org 0x2DC7
    LDX16 RP0,[RP0] ; ahn8_fs.c:531      LDX16 RP0,[RP0]
.org 0x2DC9
    LDI16 RP1,0x0000 ; ahn8_fs.c:532      LDI16 RP1,0x0000
.org 0x2DCD
    CMP16 RP0,RP1 ; ahn8_fs.c:533      CMP16 RP0,RP1
.org 0x2DCF
    LDI16 RP0,0x0001 ; ahn8_fs.c:534      LDI16 RP0,1
.org 0x2DD3
    BEQ +4 ; ahn8_fs.c:535      BEQ +4
.org 0x2DD5
    LDI16 RP0,0x0000 ; ahn8_fs.c:536      LDI16 RP0,0
.org 0x2DD9
    OR R0,R1 ; ahn8_fs.c:537      OR R0,R1
.org 0x2DDB
    LDI16 RP0,0x0000 ; ahn8_fs.c:538      LDI16 RP0,0
.org 0x2DDF
    BEQ +2 ; ahn8_fs.c:539      BEQ +2
.org 0x2DE1
    INC16 RP0 ; ahn8_fs.c:540      INC16 RP0
.org 0x2DE3
    JR +4 ; ahn8_fs.c:541      JR L_68
.org 0x2DE5
    LDI16 RP0,0x0000 ; ahn8_fs.c:543      LDI16 RP0,0
.org 0x2DE9
    OR R0,R1 ; ahn8_fs.c:545      OR R0,R1
.org 0x2DEB
    BNE +33 ; ahn8_fs.c:546      BNE L_65
.org 0x2DED
    LDI16 RP0,0x0008 ; ahn8_fs.c:548      LDI16 RP0,8
.org 0x2DF1
    ADD16 RP0,RP3 ; ahn8_fs.c:549      ADD16 RP0,RP3
.org 0x2DF3
    PUSH16 RP0 ; ahn8_fs.c:550      PUSH16 RP0
.org 0x2DF5
    LDI16 RP0,0x0010 ; ahn8_fs.c:551      LDI16 RP0,16
.org 0x2DF9
    ADD16 RP0,RP3 ; ahn8_fs.c:552      ADD16 RP0,RP3
.org 0x2DFB
    PUSH16 RP0 ; ahn8_fs.c:553      PUSH16 RP0
.org 0x2DFD
    CALL 0x3A6D ; ahn8_fs.c:554      CALL fn_lt32_61
.org 0x2E00
    ADJSP +4 ; ahn8_fs.c:555      ADJSP +4
.org 0x2E02
    OR R0,R1 ; ahn8_fs.c:556      OR R0,R1
.org 0x2E04
    LDI16 RP0,0x0000 ; ahn8_fs.c:557      LDI16 RP0,0
.org 0x2E08
    BEQ +2 ; ahn8_fs.c:558      BEQ +2
.org 0x2E0A
    INC16 RP0 ; ahn8_fs.c:559      INC16 RP0
.org 0x2E0C
    JR +4 ; ahn8_fs.c:560      JR L_66
.org 0x2E0E
    LDI16 RP0,0x0001 ; ahn8_fs.c:562      LDI16 RP0,1
.org 0x2E12
    OR R0,R1 ; ahn8_fs.c:564      OR R0,R1
.org 0x2E14
    BEQ +7 ; ahn8_fs.c:565      BEQ L_63
.org 0x2E16
    LDI16 RP0,0x0101 ; ahn8_fs.c:567      LDI16 RP0,0x0101
.org 0x2E1A
    JMP 0x30BB ; ahn8_fs.c:568      JMP L_1
.org 0x2E1D
    LDI16 RP0,0x8BCD ; ahn8_fs.c:571      LDI16 RP0,g_volume_end_516
.org 0x2E21
    PUSH16 RP0 ; ahn8_fs.c:572      PUSH16 RP0
.org 0x2E23
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:573      LDI16 RP0,g_partition_512
.org 0x2E27
    PUSH16 RP0 ; ahn8_fs.c:574      PUSH16 RP0
.org 0x2E29
    LDI16 RP0,0x0010 ; ahn8_fs.c:575      LDI16 RP0,16
.org 0x2E2D
    ADD16 RP0,RP3 ; ahn8_fs.c:576      ADD16 RP0,RP3
.org 0x2E2F
    PUSH16 RP0 ; ahn8_fs.c:577      PUSH16 RP0
.org 0x2E31
    CALL 0x3AFD ; ahn8_fs.c:578      CALL fn_add32_62
.org 0x2E34
    ADJSP +6 ; ahn8_fs.c:579      ADJSP +6
.org 0x2E36
    OR R0,R1 ; ahn8_fs.c:580      OR R0,R1
.org 0x2E38
    BEQ +7 ; ahn8_fs.c:581      BEQ L_69
.org 0x2E3A
    LDI16 RP0,0x0101 ; ahn8_fs.c:583      LDI16 RP0,0x0101
.org 0x2E3E
    JMP 0x30BB ; ahn8_fs.c:584      JMP L_1
.org 0x2E41
    LDI16 RP0,0x8BD1 ; ahn8_fs.c:587      LDI16 RP0,g_fat_start_520
.org 0x2E45
    PUSH16 RP0 ; ahn8_fs.c:588      PUSH16 RP0
.org 0x2E47
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:589      LDI16 RP0,g_partition_512
.org 0x2E4B
    PUSH16 RP0 ; ahn8_fs.c:590      PUSH16 RP0
.org 0x2E4D
    CALL 0x39A7 ; ahn8_fs.c:591      CALL fn_copy32_59
.org 0x2E50
    ADJSP +4 ; ahn8_fs.c:592      ADJSP +4
.org 0x2E52
    LDI16 RP0,0x8BD1 ; ahn8_fs.c:593      LDI16 RP0,g_fat_start_520
.org 0x2E56
    PUSH16 RP0 ; ahn8_fs.c:594      PUSH16 RP0
.org 0x2E58
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:595      LDXI16 RP0,[RP3+34]
.org 0x2E5B
    PUSH16 RP0 ; ahn8_fs.c:596      PUSH16 RP0
.org 0x2E5D
    CALL 0x3BFE ; ahn8_fs.c:597      CALL fn_add16_63
.org 0x2E60
    ADJSP +4 ; ahn8_fs.c:598      ADJSP +4
.org 0x2E62
    OR R0,R1 ; ahn8_fs.c:599      OR R0,R1
.org 0x2E64
    BEQ +7 ; ahn8_fs.c:600      BEQ L_71
.org 0x2E66
    LDI16 RP0,0x0101 ; ahn8_fs.c:602      LDI16 RP0,0x0101
.org 0x2E6A
    JMP 0x30BB ; ahn8_fs.c:603      JMP L_1
.org 0x2E6D
    LDI16 RP0,0x0018 ; ahn8_fs.c:606      LDI16 RP0,24
.org 0x2E71
    ADD16 RP0,RP3 ; ahn8_fs.c:607      ADD16 RP0,RP3
.org 0x2E73
    PUSH16 RP0 ; ahn8_fs.c:608      PUSH16 RP0
.org 0x2E75
    LDXI16 RP0,[RP3+34] ; ahn8_fs.c:609      LDXI16 RP0,[RP3+34]
.org 0x2E78
    PUSH16 RP0 ; ahn8_fs.c:610      PUSH16 RP0
.org 0x2E7A
    LDI16 RP0,0x0000 ; ahn8_fs.c:611      LDI16 RP0,0x0000
.org 0x2E7E
    PUSH16 RP0 ; ahn8_fs.c:612      PUSH16 RP0
.org 0x2E80
    CALL 0x395B ; ahn8_fs.c:613      CALL fn_set32_58
.org 0x2E83
    ADJSP +6 ; ahn8_fs.c:614      ADJSP +6
.org 0x2E85
    LDI16 RP0,0x0000 ; ahn8_fs.c:616      LDI16 RP0,0x0000
.org 0x2E89
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:617      STXI16 [RP3+38],RP0
.org 0x2E8C
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:619      LDXI16 RP0,[RP3+38]
.org 0x2E8F
    LDXI16 RP1,[RP3+36] ; ahn8_fs.c:620      LDXI16 RP1,[RP3+36]
.org 0x2E92
    CMP16 RP0,RP1 ; ahn8_fs.c:621      CMP16 RP0,RP1
.org 0x2E94
    BHS +52 ; ahn8_fs.c:622      BHS L_76
.org 0x2E96
    LDI16 RP0,0x0018 ; ahn8_fs.c:624      LDI16 RP0,24
.org 0x2E9A
    ADD16 RP0,RP3 ; ahn8_fs.c:625      ADD16 RP0,RP3
.org 0x2E9C
    PUSH16 RP0 ; ahn8_fs.c:626      PUSH16 RP0
.org 0x2E9E
    LDI16 RP0,0x0018 ; ahn8_fs.c:627      LDI16 RP0,24
.org 0x2EA2
    ADD16 RP0,RP3 ; ahn8_fs.c:628      ADD16 RP0,RP3
.org 0x2EA4
    PUSH16 RP0 ; ahn8_fs.c:629      PUSH16 RP0
.org 0x2EA6
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:630      LDI16 RP0,g_fat_size_524
.org 0x2EAA
    PUSH16 RP0 ; ahn8_fs.c:631      PUSH16 RP0
.org 0x2EAC
    CALL 0x3AFD ; ahn8_fs.c:632      CALL fn_add32_62
.org 0x2EAF
    ADJSP +6 ; ahn8_fs.c:633      ADJSP +6
.org 0x2EB1
    OR R0,R1 ; ahn8_fs.c:634      OR R0,R1
.org 0x2EB3
    BEQ +7 ; ahn8_fs.c:635      BEQ L_77
.org 0x2EB5
    LDI16 RP0,0x0101 ; ahn8_fs.c:637      LDI16 RP0,0x0101
.org 0x2EB9
    JMP 0x30BB ; ahn8_fs.c:638      JMP L_1
.org 0x2EBC
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:641      LDXI16 RP0,[RP3+38]
.org 0x2EBF
    MOV16 RP2,RP0 ; ahn8_fs.c:642      MOV16 RP2,RP0
.org 0x2EC1
    INC16 RP0 ; ahn8_fs.c:643      INC16 RP0
.org 0x2EC3
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:644      STXI16 [RP3+38],RP0
.org 0x2EC6
    MOV16 RP0,RP2 ; ahn8_fs.c:645      MOV16 RP0,RP2
.org 0x2EC8
    JR -62 ; ahn8_fs.c:646      JR L_74
.org 0x2ECA
    LDI16 RP0,0x0018 ; ahn8_fs.c:650      LDI16 RP0,24
.org 0x2ECE
    ADD16 RP0,RP3 ; ahn8_fs.c:651      ADD16 RP0,RP3
.org 0x2ED0
    PUSH16 RP0 ; ahn8_fs.c:652      PUSH16 RP0
.org 0x2ED2
    LDI16 RP0,0x0010 ; ahn8_fs.c:653      LDI16 RP0,16
.org 0x2ED6
    ADD16 RP0,RP3 ; ahn8_fs.c:654      ADD16 RP0,RP3
.org 0x2ED8
    PUSH16 RP0 ; ahn8_fs.c:655      PUSH16 RP0
.org 0x2EDA
    CALL 0x3A6D ; ahn8_fs.c:656      CALL fn_lt32_61
.org 0x2EDD
    ADJSP +4 ; ahn8_fs.c:657      ADJSP +4
.org 0x2EDF
    OR R0,R1 ; ahn8_fs.c:658      OR R0,R1
.org 0x2EE1
    LDI16 RP0,0x0000 ; ahn8_fs.c:659      LDI16 RP0,0
.org 0x2EE5
    BNE +2 ; ahn8_fs.c:660      BNE +2
.org 0x2EE7
    INC16 RP0 ; ahn8_fs.c:661      INC16 RP0
.org 0x2EE9
    OR R0,R1 ; ahn8_fs.c:662      OR R0,R1
.org 0x2EEB
    BNE +37 ; ahn8_fs.c:663      BNE L_81
.org 0x2EED
    LDI16 RP0,0x8BD9 ; ahn8_fs.c:665      LDI16 RP0,g_data_start_528
.org 0x2EF1
    PUSH16 RP0 ; ahn8_fs.c:666      PUSH16 RP0
.org 0x2EF3
    LDI16 RP0,0x8BC9 ; ahn8_fs.c:667      LDI16 RP0,g_partition_512
.org 0x2EF7
    PUSH16 RP0 ; ahn8_fs.c:668      PUSH16 RP0
.org 0x2EF9
    LDI16 RP0,0x0018 ; ahn8_fs.c:669      LDI16 RP0,24
.org 0x2EFD
    ADD16 RP0,RP3 ; ahn8_fs.c:670      ADD16 RP0,RP3
.org 0x2EFF
    PUSH16 RP0 ; ahn8_fs.c:671      PUSH16 RP0
.org 0x2F01
    CALL 0x3AFD ; ahn8_fs.c:672      CALL fn_add32_62
.org 0x2F04
    ADJSP +6 ; ahn8_fs.c:673      ADJSP +6
.org 0x2F06
    OR R0,R1 ; ahn8_fs.c:674      OR R0,R1
.org 0x2F08
    LDI16 RP0,0x0000 ; ahn8_fs.c:675      LDI16 RP0,0
.org 0x2F0C
    BEQ +2 ; ahn8_fs.c:676      BEQ +2
.org 0x2F0E
    INC16 RP0 ; ahn8_fs.c:677      INC16 RP0
.org 0x2F10
    JR +4 ; ahn8_fs.c:678      JR L_82
.org 0x2F12
    LDI16 RP0,0x0001 ; ahn8_fs.c:680      LDI16 RP0,1
.org 0x2F16
    OR R0,R1 ; ahn8_fs.c:682      OR R0,R1
.org 0x2F18
    BEQ +7 ; ahn8_fs.c:683      BEQ L_79
.org 0x2F1A
    LDI16 RP0,0x0101 ; ahn8_fs.c:685      LDI16 RP0,0x0101
.org 0x2F1E
    JMP 0x30BB ; ahn8_fs.c:686      JMP L_1
.org 0x2F21
    LDI16 RP0,0x0014 ; ahn8_fs.c:689      LDI16 RP0,20
.org 0x2F25
    ADD16 RP0,RP3 ; ahn8_fs.c:690      ADD16 RP0,RP3
.org 0x2F27
    PUSH16 RP0 ; ahn8_fs.c:691      PUSH16 RP0
.org 0x2F29
    LDI16 RP0,0x0010 ; ahn8_fs.c:692      LDI16 RP0,16
.org 0x2F2D
    ADD16 RP0,RP3 ; ahn8_fs.c:693      ADD16 RP0,RP3
.org 0x2F2F
    PUSH16 RP0 ; ahn8_fs.c:694      PUSH16 RP0
.org 0x2F31
    LDI16 RP0,0x0018 ; ahn8_fs.c:695      LDI16 RP0,24
.org 0x2F35
    ADD16 RP0,RP3 ; ahn8_fs.c:696      ADD16 RP0,RP3
.org 0x2F37
    PUSH16 RP0 ; ahn8_fs.c:697      PUSH16 RP0
.org 0x2F39
    CALL 0x3C8C ; ahn8_fs.c:698      CALL fn_sub32_64
.org 0x2F3C
    ADJSP +6 ; ahn8_fs.c:699      ADJSP +6
.org 0x2F3E
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:701      LD16 RP0,[g_spc_552]
.org 0x2F42
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:702      STXI16 [RP3+38],RP0
.org 0x2F45
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:704      LDXI16 RP0,[RP3+38]
.org 0x2F48
    LDI16 RP1,0x0001 ; ahn8_fs.c:705      LDI16 RP1,0x0001
.org 0x2F4C
    CMP16 RP0,RP1 ; ahn8_fs.c:706      CMP16 RP0,RP1
.org 0x2F4E
    BLS +25 ; ahn8_fs.c:707      BLS L_86
.org 0x2F50
    LDI16 RP0,0x0014 ; ahn8_fs.c:709      LDI16 RP0,20
.org 0x2F54
    ADD16 RP0,RP3 ; ahn8_fs.c:710      ADD16 RP0,RP3
.org 0x2F56
    PUSH16 RP0 ; ahn8_fs.c:711      PUSH16 RP0
.org 0x2F58
    CALL 0x3D32 ; ahn8_fs.c:712      CALL fn_shr32_65
.org 0x2F5B
    ADJSP +2 ; ahn8_fs.c:713      ADJSP +2
.org 0x2F5D
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:715      LDXI16 RP0,[RP3+38]
.org 0x2F60
    SHR R1 ; ahn8_fs.c:716      SHR R1
.org 0x2F62
    RCR R0 ; ahn8_fs.c:717      RCR R0
.org 0x2F64
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:718      STXI16 [RP3+38],RP0
.org 0x2F67
    JR -36 ; ahn8_fs.c:719      JR L_84
.org 0x2F69
    LDI16 RP0,0x001C ; ahn8_fs.c:723      LDI16 RP0,28
.org 0x2F6D
    ADD16 RP0,RP3 ; ahn8_fs.c:724      ADD16 RP0,RP3
.org 0x2F6F
    PUSH16 RP0 ; ahn8_fs.c:725      PUSH16 RP0
.org 0x2F71
    LDI16 RP0,0xFFF5 ; ahn8_fs.c:726      LDI16 RP0,0xFFF5
.org 0x2F75
    PUSH16 RP0 ; ahn8_fs.c:727      PUSH16 RP0
.org 0x2F77
    LDI16 RP0,0x0000 ; ahn8_fs.c:728      LDI16 RP0,0x0000
.org 0x2F7B
    PUSH16 RP0 ; ahn8_fs.c:729      PUSH16 RP0
.org 0x2F7D
    CALL 0x395B ; ahn8_fs.c:730      CALL fn_set32_58
.org 0x2F80
    ADJSP +6 ; ahn8_fs.c:731      ADJSP +6
.org 0x2F82
    LDI16 RP0,0x0014 ; ahn8_fs.c:733      LDI16 RP0,20
.org 0x2F86
    ADD16 RP0,RP3 ; ahn8_fs.c:734      ADD16 RP0,RP3
.org 0x2F88
    PUSH16 RP0 ; ahn8_fs.c:735      PUSH16 RP0
.org 0x2F8A
    LDI16 RP0,0x001C ; ahn8_fs.c:736      LDI16 RP0,28
.org 0x2F8E
    ADD16 RP0,RP3 ; ahn8_fs.c:737      ADD16 RP0,RP3
.org 0x2F90
    PUSH16 RP0 ; ahn8_fs.c:738      PUSH16 RP0
.org 0x2F92
    CALL 0x3A6D ; ahn8_fs.c:739      CALL fn_lt32_61
.org 0x2F95
    ADJSP +4 ; ahn8_fs.c:740      ADJSP +4
.org 0x2F97
    OR R0,R1 ; ahn8_fs.c:741      OR R0,R1
.org 0x2F99
    BNE +42 ; ahn8_fs.c:742      BNE L_89
.org 0x2F9B
    LDI16 RP0,0x0014 ; ahn8_fs.c:744      LDI16 RP0,20
.org 0x2F9F
    ADD16 RP0,RP3 ; ahn8_fs.c:745      ADD16 RP0,RP3
.org 0x2FA1
    LDI16 RP1,0x0002 ; ahn8_fs.c:746      LDI16 RP1,2
.org 0x2FA5
    ADD16 RP0,RP1 ; ahn8_fs.c:747      ADD16 RP0,RP1
.org 0x2FA7
    LDX16 RP0,[RP0] ; ahn8_fs.c:748      LDX16 RP0,[RP0]
.org 0x2FA9
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:749      LDI16 RP1,0x0FF0
.org 0x2FAD
    CMP16 RP0,RP1 ; ahn8_fs.c:750      CMP16 RP0,RP1
.org 0x2FAF
    LDI16 RP0,0x0001 ; ahn8_fs.c:751      LDI16 RP0,1
.org 0x2FB3
    BHS +4 ; ahn8_fs.c:752      BHS +4
.org 0x2FB5
    LDI16 RP0,0x0000 ; ahn8_fs.c:753      LDI16 RP0,0
.org 0x2FB9
    OR R0,R1 ; ahn8_fs.c:754      OR R0,R1
.org 0x2FBB
    LDI16 RP0,0x0000 ; ahn8_fs.c:755      LDI16 RP0,0
.org 0x2FBF
    BEQ +2 ; ahn8_fs.c:756      BEQ +2
.org 0x2FC1
    INC16 RP0 ; ahn8_fs.c:757      INC16 RP0
.org 0x2FC3
    JR +4 ; ahn8_fs.c:758      JR L_90
.org 0x2FC5
    LDI16 RP0,0x0001 ; ahn8_fs.c:760      LDI16 RP0,1
.org 0x2FC9
    OR R0,R1 ; ahn8_fs.c:762      OR R0,R1
.org 0x2FCB
    BEQ +7 ; ahn8_fs.c:763      BEQ L_87
.org 0x2FCD
    LDI16 RP0,0x0101 ; ahn8_fs.c:765      LDI16 RP0,0x0101
.org 0x2FD1
    JMP 0x30BB ; ahn8_fs.c:766      JMP L_1
.org 0x2FD4
    LDI16 RP0,0x8BDD ; ahn8_fs.c:769      LDI16 RP0,g_last_cluster_532
.org 0x2FD8
    PUSH16 RP0 ; ahn8_fs.c:770      PUSH16 RP0
.org 0x2FDA
    LDI16 RP0,0x0014 ; ahn8_fs.c:771      LDI16 RP0,20
.org 0x2FDE
    ADD16 RP0,RP3 ; ahn8_fs.c:772      ADD16 RP0,RP3
.org 0x2FE0
    PUSH16 RP0 ; ahn8_fs.c:773      PUSH16 RP0
.org 0x2FE2
    CALL 0x39A7 ; ahn8_fs.c:774      CALL fn_copy32_59
.org 0x2FE5
    ADJSP +4 ; ahn8_fs.c:775      ADJSP +4
.org 0x2FE7
    LDI16 RP0,0x8BDD ; ahn8_fs.c:776      LDI16 RP0,g_last_cluster_532
.org 0x2FEB
    PUSH16 RP0 ; ahn8_fs.c:777      PUSH16 RP0
.org 0x2FED
    LDI16 RP0,0x0001 ; ahn8_fs.c:778      LDI16 RP0,0x0001
.org 0x2FF1
    PUSH16 RP0 ; ahn8_fs.c:779      PUSH16 RP0
.org 0x2FF3
    CALL 0x3BFE ; ahn8_fs.c:780      CALL fn_add16_63
.org 0x2FF6
    ADJSP +4 ; ahn8_fs.c:781      ADJSP +4
.org 0x2FF8
    OR R0,R1 ; ahn8_fs.c:782      OR R0,R1
.org 0x2FFA
    BNE +33 ; ahn8_fs.c:783      BNE L_93
.org 0x2FFC
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:785      LDI16 RP0,g_root_536
.org 0x3000
    PUSH16 RP0 ; ahn8_fs.c:786      PUSH16 RP0
.org 0x3002
    CALL 0x3EEC ; ahn8_fs.c:787      CALL fn_legal_cluster_68
.org 0x3005
    ADJSP +2 ; ahn8_fs.c:788      ADJSP +2
.org 0x3007
    OR R0,R1 ; ahn8_fs.c:789      OR R0,R1
.org 0x3009
    LDI16 RP0,0x0000 ; ahn8_fs.c:790      LDI16 RP0,0
.org 0x300D
    BNE +2 ; ahn8_fs.c:791      BNE +2
.org 0x300F
    INC16 RP0 ; ahn8_fs.c:792      INC16 RP0
.org 0x3011
    OR R0,R1 ; ahn8_fs.c:793      OR R0,R1
.org 0x3013
    LDI16 RP0,0x0000 ; ahn8_fs.c:794      LDI16 RP0,0
.org 0x3017
    BEQ +2 ; ahn8_fs.c:795      BEQ +2
.org 0x3019
    INC16 RP0 ; ahn8_fs.c:796      INC16 RP0
.org 0x301B
    JR +4 ; ahn8_fs.c:797      JR L_94
.org 0x301D
    LDI16 RP0,0x0001 ; ahn8_fs.c:799      LDI16 RP0,1
.org 0x3021
    OR R0,R1 ; ahn8_fs.c:801      OR R0,R1
.org 0x3023
    BEQ +7 ; ahn8_fs.c:802      BEQ L_91
.org 0x3025
    LDI16 RP0,0x0101 ; ahn8_fs.c:804      LDI16 RP0,0x0101
.org 0x3029
    JMP 0x30BB ; ahn8_fs.c:805      JMP L_1
.org 0x302C
    LDI16 RP0,0x001C ; ahn8_fs.c:808      LDI16 RP0,28
.org 0x3030
    ADD16 RP0,RP3 ; ahn8_fs.c:809      ADD16 RP0,RP3
.org 0x3032
    PUSH16 RP0 ; ahn8_fs.c:810      PUSH16 RP0
.org 0x3034
    LDI16 RP0,0x8BDD ; ahn8_fs.c:811      LDI16 RP0,g_last_cluster_532
.org 0x3038
    PUSH16 RP0 ; ahn8_fs.c:812      PUSH16 RP0
.org 0x303A
    CALL 0x39A7 ; ahn8_fs.c:813      CALL fn_copy32_59
.org 0x303D
    ADJSP +4 ; ahn8_fs.c:814      ADJSP +4
.org 0x303F
    LDI16 RP0,0x001C ; ahn8_fs.c:815      LDI16 RP0,28
.org 0x3043
    ADD16 RP0,RP3 ; ahn8_fs.c:816      ADD16 RP0,RP3
.org 0x3045
    PUSH16 RP0 ; ahn8_fs.c:817      PUSH16 RP0
.org 0x3047
    LDI16 RP0,0x0080 ; ahn8_fs.c:818      LDI16 RP0,0x0080
.org 0x304B
    PUSH16 RP0 ; ahn8_fs.c:819      PUSH16 RP0
.org 0x304D
    CALL 0x3BFE ; ahn8_fs.c:820      CALL fn_add16_63
.org 0x3050
    ADJSP +4 ; ahn8_fs.c:821      ADJSP +4
.org 0x3052
    OR R0,R1 ; ahn8_fs.c:822      OR R0,R1
.org 0x3054
    BEQ +6 ; ahn8_fs.c:823      BEQ L_95
.org 0x3056
    LDI16 RP0,0x0101 ; ahn8_fs.c:825      LDI16 RP0,0x0101
.org 0x305A
    JR +95 ; ahn8_fs.c:826      JR L_1
.org 0x305C
    LDI16 RP0,0x0000 ; ahn8_fs.c:829      LDI16 RP0,0x0000
.org 0x3060
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:830      STXI16 [RP3+38],RP0
.org 0x3063
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:832      LDXI16 RP0,[RP3+38]
.org 0x3066
    LDI16 RP1,0x0007 ; ahn8_fs.c:833      LDI16 RP1,0x0007
.org 0x306A
    CMP16 RP0,RP1 ; ahn8_fs.c:834      CMP16 RP0,RP1
.org 0x306C
    BHS +27 ; ahn8_fs.c:835      BHS L_100
.org 0x306E
    LDI16 RP0,0x001C ; ahn8_fs.c:837      LDI16 RP0,28
.org 0x3072
    ADD16 RP0,RP3 ; ahn8_fs.c:838      ADD16 RP0,RP3
.org 0x3074
    PUSH16 RP0 ; ahn8_fs.c:839      PUSH16 RP0
.org 0x3076
    CALL 0x3D32 ; ahn8_fs.c:840      CALL fn_shr32_65
.org 0x3079
    ADJSP +2 ; ahn8_fs.c:841      ADJSP +2
.org 0x307B
    LDXI16 RP0,[RP3+38] ; ahn8_fs.c:843      LDXI16 RP0,[RP3+38]
.org 0x307E
    MOV16 RP2,RP0 ; ahn8_fs.c:844      MOV16 RP2,RP0
.org 0x3080
    INC16 RP0 ; ahn8_fs.c:845      INC16 RP0
.org 0x3082
    STXI16 [RP3+38],RP0 ; ahn8_fs.c:846      STXI16 [RP3+38],RP0
.org 0x3085
    MOV16 RP0,RP2 ; ahn8_fs.c:847      MOV16 RP0,RP2
.org 0x3087
    JR -38 ; ahn8_fs.c:848      JR L_98
.org 0x3089
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:852      LDI16 RP0,g_fat_size_524
.org 0x308D
    PUSH16 RP0 ; ahn8_fs.c:853      PUSH16 RP0
.org 0x308F
    LDI16 RP0,0x001C ; ahn8_fs.c:854      LDI16 RP0,28
.org 0x3093
    ADD16 RP0,RP3 ; ahn8_fs.c:855      ADD16 RP0,RP3
.org 0x3095
    PUSH16 RP0 ; ahn8_fs.c:856      PUSH16 RP0
.org 0x3097
    CALL 0x3A6D ; ahn8_fs.c:857      CALL fn_lt32_61
.org 0x309A
    ADJSP +4 ; ahn8_fs.c:858      ADJSP +4
.org 0x309C
    OR R0,R1 ; ahn8_fs.c:859      OR R0,R1
.org 0x309E
    BEQ +6 ; ahn8_fs.c:860      BEQ L_101
.org 0x30A0
    LDI16 RP0,0x0101 ; ahn8_fs.c:862      LDI16 RP0,0x0101
.org 0x30A4
    JR +21 ; ahn8_fs.c:863      JR L_1
.org 0x30A6
    LDI16 RP0,0x0001 ; ahn8_fs.c:866      LDI16 RP0,0x0001
.org 0x30AA
    LDI R1,0x00 ; ahn8_fs.c:867      LDI R1,0
.org 0x30AD
    ST [0x8BFB],R0 ; ahn8_fs.c:868      ST [g_mounted_562+0],R0
.org 0x30B1
    LDI16 RP0,0x0000 ; ahn8_fs.c:869      LDI16 RP0,0x0000
.org 0x30B5
    JR +4 ; ahn8_fs.c:870      JR L_1
.org 0x30B7
    LDI16 RP0,0x0000 ; ahn8_fs.c:872      LDI16 RP0,0
.org 0x30BB
    LDI16 RP1,0x002A ; ahn8_fs.c:874      LDI16 RP1,42
.org 0x30BF
    ADD16 RP3,RP1 ; ahn8_fs.c:875      ADD16 RP3,RP1
.org 0x30C1
    RET ; ahn8_fs.c:876      RET
.org 0x30C2
    LDI16 RP1,0x000C ; ahn8_fs.c:880      LDI16 RP1,12
.org 0x30C6
    SUB16 RP3,RP1 ; ahn8_fs.c:881      SUB16 RP3,RP1
.org 0x30C8
    LDI16 RP1,0xA000 ; ahn8_fs.c:882      LDI16 RP1,0xA000
.org 0x30CC
    CMP16 RP3,RP1 ; ahn8_fs.c:883      CMP16 RP3,RP1
.org 0x30CE
    BHS +3 ; ahn8_fs.c:884      BHS +3
.org 0x30D0
    JMP 0x43E7 ; ahn8_fs.c:885      JMP __frame_fault
.org 0x30D3
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:888      LDI16 RP0,g_root_536
.org 0x30D7
    LDX16 RP0,[RP0] ; ahn8_fs.c:889      LDX16 RP0,[RP0]
.org 0x30D9
    PUSH16 RP0 ; ahn8_fs.c:890      PUSH16 RP0
.org 0x30DB
    LDI16 RP0,0x8BE1 ; ahn8_fs.c:891      LDI16 RP0,g_root_536
.org 0x30DF
    LDI16 RP1,0x0002 ; ahn8_fs.c:892      LDI16 RP1,2
.org 0x30E3
    ADD16 RP0,RP1 ; ahn8_fs.c:893      ADD16 RP0,RP1
.org 0x30E5
    LDX16 RP0,[RP0] ; ahn8_fs.c:894      LDX16 RP0,[RP0]
.org 0x30E7
    PUSH16 RP0 ; ahn8_fs.c:895      PUSH16 RP0
.org 0x30E9
    LDI16 RP0,0x0001 ; ahn8_fs.c:896      LDI16 RP0,0x0001
.org 0x30ED
    PUSH16 RP0 ; ahn8_fs.c:897      PUSH16 RP0
.org 0x30EF
    CALL 0x433D ; ahn8_fs.c:898      CALL fn_make_cursor_72
.org 0x30F2
    ADJSP +6 ; ahn8_fs.c:899      ADJSP +6
.org 0x30F4
    JR +4 ; ahn8_fs.c:900      JR L_103
.org 0x30F6
    LDI16 RP0,0x0000 ; ahn8_fs.c:902      LDI16 RP0,0
.org 0x30FA
    LDI16 RP1,0x000C ; ahn8_fs.c:904      LDI16 RP1,12
.org 0x30FE
    ADD16 RP3,RP1 ; ahn8_fs.c:905      ADD16 RP3,RP1
.org 0x3100
    RET ; ahn8_fs.c:906      RET
.org 0x3101
    LDI16 RP1,0x000C ; ahn8_fs.c:910      LDI16 RP1,12
.org 0x3105
    SUB16 RP3,RP1 ; ahn8_fs.c:911      SUB16 RP3,RP1
.org 0x3107
    LDI16 RP1,0xA000 ; ahn8_fs.c:912      LDI16 RP1,0xA000
.org 0x310B
    CMP16 RP3,RP1 ; ahn8_fs.c:913      CMP16 RP3,RP1
.org 0x310D
    BHS +3 ; ahn8_fs.c:914      BHS +3
.org 0x310F
    JMP 0x43E7 ; ahn8_fs.c:915      JMP __frame_fault
.org 0x3112
    LDS16 RP0,[SP+2] ; ahn8_fs.c:916      LDS16 RP0,[SP+2]
.org 0x3115
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:917      STXI16 [RP3+0],RP0
.org 0x3118
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:920      LDXI16 RP0,[RP3+0]
.org 0x311B
    LDI16 RP1,0x000D ; ahn8_fs.c:921      LDI16 RP1,13
.org 0x311F
    ADD16 RP0,RP1 ; ahn8_fs.c:922      ADD16 RP0,RP1
.org 0x3121
    LDX R0,[RP0] ; ahn8_fs.c:923      LDX R0,[RP0]
.org 0x3123
    LDI R1,0x00 ; ahn8_fs.c:924      LDI R1,0
.org 0x3126
    ANDI R0,0x10 ; ahn8_fs.c:925      ANDI R0,16
.org 0x3129
    LDI R1,0x00 ; ahn8_fs.c:926      LDI R1,0
.org 0x312C
    OR R0,R1 ; ahn8_fs.c:927      OR R0,R1
.org 0x312E
    LDI16 RP0,0x0000 ; ahn8_fs.c:928      LDI16 RP0,0
.org 0x3132
    BNE +2 ; ahn8_fs.c:929      BNE +2
.org 0x3134
    INC16 RP0 ; ahn8_fs.c:930      INC16 RP0
.org 0x3136
    OR R0,R1 ; ahn8_fs.c:931      OR R0,R1
.org 0x3138
    BEQ +6 ; ahn8_fs.c:932      BEQ L_109
.org 0x313A
    LDI16 RP0,0x0101 ; ahn8_fs.c:934      LDI16 RP0,0x0101
.org 0x313E
    JR +43 ; ahn8_fs.c:935      JR L_106
.org 0x3140
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:938      LDXI16 RP0,[RP3+0]
.org 0x3143
    LDI16 RP1,0x000E ; ahn8_fs.c:939      LDI16 RP1,14
.org 0x3147
    ADD16 RP0,RP1 ; ahn8_fs.c:940      ADD16 RP0,RP1
.org 0x3149
    LDX16 RP0,[RP0] ; ahn8_fs.c:941      LDX16 RP0,[RP0]
.org 0x314B
    PUSH16 RP0 ; ahn8_fs.c:942      PUSH16 RP0
.org 0x314D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:943      LDXI16 RP0,[RP3+0]
.org 0x3150
    LDI16 RP1,0x0010 ; ahn8_fs.c:944      LDI16 RP1,16
.org 0x3154
    ADD16 RP0,RP1 ; ahn8_fs.c:945      ADD16 RP0,RP1
.org 0x3156
    LDX16 RP0,[RP0] ; ahn8_fs.c:946      LDX16 RP0,[RP0]
.org 0x3158
    PUSH16 RP0 ; ahn8_fs.c:947      PUSH16 RP0
.org 0x315A
    LDI16 RP0,0x0001 ; ahn8_fs.c:948      LDI16 RP0,0x0001
.org 0x315E
    PUSH16 RP0 ; ahn8_fs.c:949      PUSH16 RP0
.org 0x3160
    CALL 0x433D ; ahn8_fs.c:950      CALL fn_make_cursor_72
.org 0x3163
    ADJSP +6 ; ahn8_fs.c:951      ADJSP +6
.org 0x3165
    JR +4 ; ahn8_fs.c:952      JR L_106
.org 0x3167
    LDI16 RP0,0x0000 ; ahn8_fs.c:954      LDI16 RP0,0
.org 0x316B
    LDI16 RP1,0x000C ; ahn8_fs.c:956      LDI16 RP1,12
.org 0x316F
    ADD16 RP3,RP1 ; ahn8_fs.c:957      ADD16 RP3,RP1
.org 0x3171
    RET ; ahn8_fs.c:958      RET
.org 0x3172
    LDI16 RP1,0x000C ; ahn8_fs.c:962      LDI16 RP1,12
.org 0x3176
    SUB16 RP3,RP1 ; ahn8_fs.c:963      SUB16 RP3,RP1
.org 0x3178
    LDI16 RP1,0xA000 ; ahn8_fs.c:964      LDI16 RP1,0xA000
.org 0x317C
    CMP16 RP3,RP1 ; ahn8_fs.c:965      CMP16 RP3,RP1
.org 0x317E
    BHS +3 ; ahn8_fs.c:966      BHS +3
.org 0x3180
    JMP 0x43E7 ; ahn8_fs.c:967      JMP __frame_fault
.org 0x3183
    LDS16 RP0,[SP+2] ; ahn8_fs.c:968      LDS16 RP0,[SP+2]
.org 0x3186
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:969      STXI16 [RP3+0],RP0
.org 0x3189
    LD16 RP0,[0x8BF3] ; ahn8_fs.c:978      LD16 RP0,[g_mode_554]
.org 0x318D
    LDI16 RP1,0x0001 ; ahn8_fs.c:979      LDI16 RP1,0x0001
.org 0x3191
    CMP16 RP0,RP1 ; ahn8_fs.c:980      CMP16 RP0,RP1
.org 0x3193
    BEQ +7 ; ahn8_fs.c:981      BEQ L_120
.org 0x3195
    LDI16 RP0,0x0103 ; ahn8_fs.c:983      LDI16 RP0,0x0103
.org 0x3199
    JMP 0x351B ; ahn8_fs.c:984      JMP L_111
.org 0x319C
    CALL 0x42C2 ; ahn8_fs.c:988      CALL fn_cursor_block_71
.org 0x319F
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:989      STXI16 [RP3+2],RP0
.org 0x31A2
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:990      LDXI16 RP0,[RP3+2]
.org 0x31A5
    OR R0,R1 ; ahn8_fs.c:991      OR R0,R1
.org 0x31A7
    BEQ +14 ; ahn8_fs.c:992      BEQ L_127
.org 0x31A9
    LDI16 RP0,0x0000 ; ahn8_fs.c:994      LDI16 RP0,0x0000
.org 0x31AD
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:995      ST16 [g_mode_554+0],RP0
.org 0x31B1
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:996      LDXI16 RP0,[RP3+2]
.org 0x31B4
    JMP 0x351B ; ahn8_fs.c:997      JMP L_111
.org 0x31B7
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:1001      LD16 RP0,[g_offset_558]
.org 0x31BB
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1002      STXI16 [RP3+4],RP0
.org 0x31BE
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:1003      LD16 RP0,[g_offset_558]
.org 0x31C2
    LDI16 RP1,0x0020 ; ahn8_fs.c:1004      LDI16 RP1,0x0020
.org 0x31C6
    ADD16 RP0,RP1 ; ahn8_fs.c:1005      ADD16 RP0,RP1
.org 0x31C8
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:1006      ST16 [g_offset_558+0],RP0
.org 0x31CC
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1007      LDI16 RP0,g_sector_0
.org 0x31D0
    LDXI16 RP1,[RP3+4] ; ahn8_fs.c:1008      LDXI16 RP1,[RP3+4]
.org 0x31D3
    ADD16 RP0,RP1 ; ahn8_fs.c:1009      ADD16 RP0,RP1
.org 0x31D5
    LDX R0,[RP0] ; ahn8_fs.c:1010      LDX R0,[RP0]
.org 0x31D7
    LDI R1,0x00 ; ahn8_fs.c:1011      LDI R1,0
.org 0x31DA
    LDI R1,0x00 ; ahn8_fs.c:1012      LDI R1,0
.org 0x31DD
    STXI [RP3+10],R0 ; ahn8_fs.c:1013      STXI [RP3+10],R0
.org 0x31E0
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1014      LDI16 RP0,g_sector_0
.org 0x31E4
    PUSH16 RP0 ; ahn8_fs.c:1015      PUSH16 RP0
.org 0x31E6
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1016      LDXI16 RP0,[RP3+4]
.org 0x31E9
    LDI16 RP1,0x000B ; ahn8_fs.c:1017      LDI16 RP1,0x000B
.org 0x31ED
    ADD16 RP0,RP1 ; ahn8_fs.c:1018      ADD16 RP0,RP1
.org 0x31EF
    MOV16 RP1,RP0 ; ahn8_fs.c:1019      MOV16 RP1,RP0
.org 0x31F1
    POP16 RP0 ; ahn8_fs.c:1020      POP16 RP0
.org 0x31F3
    ADD16 RP0,RP1 ; ahn8_fs.c:1021      ADD16 RP0,RP1
.org 0x31F5
    LDX R0,[RP0] ; ahn8_fs.c:1022      LDX R0,[RP0]
.org 0x31F7
    LDI R1,0x00 ; ahn8_fs.c:1023      LDI R1,0
.org 0x31FA
    LDI R1,0x00 ; ahn8_fs.c:1024      LDI R1,0
.org 0x31FD
    STXI [RP3+11],R0 ; ahn8_fs.c:1025      STXI [RP3+11],R0
.org 0x3200
    LDXI R0,[RP3+10] ; ahn8_fs.c:1027      LDXI R0,[RP3+10]
.org 0x3203
    LDI R1,0x00 ; ahn8_fs.c:1028      LDI R1,0
.org 0x3206
    OR R0,R1 ; ahn8_fs.c:1029      OR R0,R1
.org 0x3208
    BNE +15 ; ahn8_fs.c:1030      BNE L_130
.org 0x320A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1032      LDI16 RP0,0x0000
.org 0x320E
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1033      ST16 [g_mode_554+0],RP0
.org 0x3212
    LDI16 RP0,0x0100 ; ahn8_fs.c:1034      LDI16 RP0,0x0100
.org 0x3216
    JMP 0x351B ; ahn8_fs.c:1035      JMP L_111
.org 0x3219
    LDXI R0,[RP3+10] ; ahn8_fs.c:1039      LDXI R0,[RP3+10]
.org 0x321C
    LDI R1,0x00 ; ahn8_fs.c:1040      LDI R1,0
.org 0x321F
    LDI16 RP1,0x00E5 ; ahn8_fs.c:1041      LDI16 RP1,0x00E5
.org 0x3223
    CMP16 RP0,RP1 ; ahn8_fs.c:1042      CMP16 RP0,RP1
.org 0x3225
    BEQ +34 ; ahn8_fs.c:1043      BEQ L_139
.org 0x3227
    LDXI R0,[RP3+10] ; ahn8_fs.c:1045      LDXI R0,[RP3+10]
.org 0x322A
    LDI R1,0x00 ; ahn8_fs.c:1046      LDI R1,0
.org 0x322D
    LDI16 RP1,0x002E ; ahn8_fs.c:1047      LDI16 RP1,0x002E
.org 0x3231
    CMP16 RP0,RP1 ; ahn8_fs.c:1048      CMP16 RP0,RP1
.org 0x3233
    LDI16 RP0,0x0001 ; ahn8_fs.c:1049      LDI16 RP0,1
.org 0x3237
    BEQ +4 ; ahn8_fs.c:1050      BEQ +4
.org 0x3239
    LDI16 RP0,0x0000 ; ahn8_fs.c:1051      LDI16 RP0,0
.org 0x323D
    OR R0,R1 ; ahn8_fs.c:1052      OR R0,R1
.org 0x323F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1053      LDI16 RP0,0
.org 0x3243
    BEQ +2 ; ahn8_fs.c:1054      BEQ +2
.org 0x3245
    INC16 RP0 ; ahn8_fs.c:1055      INC16 RP0
.org 0x3247
    JR +4 ; ahn8_fs.c:1056      JR L_140
.org 0x3249
    LDI16 RP0,0x0001 ; ahn8_fs.c:1058      LDI16 RP0,1
.org 0x324D
    OR R0,R1 ; ahn8_fs.c:1060      OR R0,R1
.org 0x324F
    BNE +24 ; ahn8_fs.c:1061      BNE L_137
.org 0x3251
    LDXI R0,[RP3+11] ; ahn8_fs.c:1063      LDXI R0,[RP3+11]
.org 0x3254
    LDI R1,0x00 ; ahn8_fs.c:1064      LDI R1,0
.org 0x3257
    ANDI R0,0x08 ; ahn8_fs.c:1065      ANDI R0,8
.org 0x325A
    LDI R1,0x00 ; ahn8_fs.c:1066      LDI R1,0
.org 0x325D
    OR R0,R1 ; ahn8_fs.c:1067      OR R0,R1
.org 0x325F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1068      LDI16 RP0,0
.org 0x3263
    BEQ +2 ; ahn8_fs.c:1069      BEQ +2
.org 0x3265
    INC16 RP0 ; ahn8_fs.c:1070      INC16 RP0
.org 0x3267
    JR +4 ; ahn8_fs.c:1071      JR L_138
.org 0x3269
    LDI16 RP0,0x0001 ; ahn8_fs.c:1073      LDI16 RP0,1
.org 0x326D
    OR R0,R1 ; ahn8_fs.c:1075      OR R0,R1
.org 0x326F
    BNE +34 ; ahn8_fs.c:1076      BNE L_135
.org 0x3271
    LDXI R0,[RP3+11] ; ahn8_fs.c:1078      LDXI R0,[RP3+11]
.org 0x3274
    LDI R1,0x00 ; ahn8_fs.c:1079      LDI R1,0
.org 0x3277
    LDI16 RP1,0x000F ; ahn8_fs.c:1080      LDI16 RP1,0x000F
.org 0x327B
    CMP16 RP0,RP1 ; ahn8_fs.c:1081      CMP16 RP0,RP1
.org 0x327D
    LDI16 RP0,0x0001 ; ahn8_fs.c:1082      LDI16 RP0,1
.org 0x3281
    BEQ +4 ; ahn8_fs.c:1083      BEQ +4
.org 0x3283
    LDI16 RP0,0x0000 ; ahn8_fs.c:1084      LDI16 RP0,0
.org 0x3287
    OR R0,R1 ; ahn8_fs.c:1085      OR R0,R1
.org 0x3289
    LDI16 RP0,0x0000 ; ahn8_fs.c:1086      LDI16 RP0,0
.org 0x328D
    BEQ +2 ; ahn8_fs.c:1087      BEQ +2
.org 0x328F
    INC16 RP0 ; ahn8_fs.c:1088      INC16 RP0
.org 0x3291
    JR +4 ; ahn8_fs.c:1089      JR L_136
.org 0x3293
    LDI16 RP0,0x0001 ; ahn8_fs.c:1091      LDI16 RP0,1
.org 0x3297
    OR R0,R1 ; ahn8_fs.c:1093      OR R0,R1
.org 0x3299
    BEQ +3 ; ahn8_fs.c:1094      BEQ L_133
.org 0x329B
    JMP 0x3514 ; ahn8_fs.c:1096      JMP L_124
.org 0x329E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1099      LDI16 RP0,0x0000
.org 0x32A2
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1100      STXI16 [RP3+6],RP0
.org 0x32A5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1102      LDI16 RP0,0x0000
.org 0x32A9
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1103      STXI16 [RP3+8],RP0
.org 0x32AC
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1105      LDXI16 RP0,[RP3+8]
.org 0x32AF
    LDI16 RP1,0x0008 ; ahn8_fs.c:1106      LDI16 RP1,0x0008
.org 0x32B3
    CMP16 RP0,RP1 ; ahn8_fs.c:1107      CMP16 RP0,RP1
.org 0x32B5
    BLO +3 ; ahn8_fs.c:1108      BLO +3
.org 0x32B7
    JMP 0x335F ; ahn8_fs.c:1109      JMP L_144
.org 0x32BA
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1110      LDI16 RP0,g_sector_0
.org 0x32BE
    PUSH16 RP0 ; ahn8_fs.c:1111      PUSH16 RP0
.org 0x32C0
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1112      LDXI16 RP0,[RP3+4]
.org 0x32C3
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1113      LDXI16 RP1,[RP3+8]
.org 0x32C6
    ADD16 RP0,RP1 ; ahn8_fs.c:1114      ADD16 RP0,RP1
.org 0x32C8
    MOV16 RP1,RP0 ; ahn8_fs.c:1115      MOV16 RP1,RP0
.org 0x32CA
    POP16 RP0 ; ahn8_fs.c:1116      POP16 RP0
.org 0x32CC
    ADD16 RP0,RP1 ; ahn8_fs.c:1117      ADD16 RP0,RP1
.org 0x32CE
    LDX R0,[RP0] ; ahn8_fs.c:1118      LDX R0,[RP0]
.org 0x32D0
    LDI R1,0x00 ; ahn8_fs.c:1119      LDI R1,0
.org 0x32D3
    LDI R1,0x00 ; ahn8_fs.c:1120      LDI R1,0
.org 0x32D6
    STXI [RP3+10],R0 ; ahn8_fs.c:1121      STXI [RP3+10],R0
.org 0x32D9
    LDXI R0,[RP3+10] ; ahn8_fs.c:1122      LDXI R0,[RP3+10]
.org 0x32DC
    LDI R1,0x00 ; ahn8_fs.c:1123      LDI R1,0
.org 0x32DF
    LDI16 RP1,0x0020 ; ahn8_fs.c:1124      LDI16 RP1,0x0020
.org 0x32E3
    CMP16 RP0,RP1 ; ahn8_fs.c:1125      CMP16 RP0,RP1
.org 0x32E5
    BNE +2 ; ahn8_fs.c:1126      BNE L_146
.org 0x32E7
    JR +118 ; ahn8_fs.c:1128      JR L_144
.org 0x32E9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1130      LDXI16 RP0,[RP3+0]
.org 0x32EC
    PUSH16 RP0 ; ahn8_fs.c:1131      PUSH16 RP0
.org 0x32EE
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1132      LDXI16 RP0,[RP3+6]
.org 0x32F1
    MOV16 RP2,RP0 ; ahn8_fs.c:1133      MOV16 RP2,RP0
.org 0x32F3
    INC16 RP0 ; ahn8_fs.c:1134      INC16 RP0
.org 0x32F5
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1135      STXI16 [RP3+6],RP0
.org 0x32F8
    MOV16 RP0,RP2 ; ahn8_fs.c:1136      MOV16 RP0,RP2
.org 0x32FA
    MOV16 RP1,RP0 ; ahn8_fs.c:1137      MOV16 RP1,RP0
.org 0x32FC
    POP16 RP0 ; ahn8_fs.c:1138      POP16 RP0
.org 0x32FE
    ADD16 RP0,RP1 ; ahn8_fs.c:1139      ADD16 RP0,RP1
.org 0x3300
    PUSH16 RP0 ; ahn8_fs.c:1140      PUSH16 RP0
.org 0x3302
    LDXI R0,[RP3+10] ; ahn8_fs.c:1141      LDXI R0,[RP3+10]
.org 0x3305
    LDI R1,0x00 ; ahn8_fs.c:1142      LDI R1,0
.org 0x3308
    LDI16 RP1,0x0020 ; ahn8_fs.c:1143      LDI16 RP1,0x0020
.org 0x330C
    CMP16 RP0,RP1 ; ahn8_fs.c:1144      CMP16 RP0,RP1
.org 0x330E
    BLT +34 ; ahn8_fs.c:1145      BLT L_150
.org 0x3310
    LDXI R0,[RP3+10] ; ahn8_fs.c:1147      LDXI R0,[RP3+10]
.org 0x3313
    LDI R1,0x00 ; ahn8_fs.c:1148      LDI R1,0
.org 0x3316
    LDI16 RP1,0x007E ; ahn8_fs.c:1149      LDI16 RP1,0x007E
.org 0x331A
    CMP16 RP0,RP1 ; ahn8_fs.c:1150      CMP16 RP0,RP1
.org 0x331C
    LDI16 RP0,0x0001 ; ahn8_fs.c:1151      LDI16 RP0,1
.org 0x3320
    BLE +4 ; ahn8_fs.c:1152      BLE +4
.org 0x3322
    LDI16 RP0,0x0000 ; ahn8_fs.c:1153      LDI16 RP0,0
.org 0x3326
    OR R0,R1 ; ahn8_fs.c:1154      OR R0,R1
.org 0x3328
    LDI16 RP0,0x0000 ; ahn8_fs.c:1155      LDI16 RP0,0
.org 0x332C
    BEQ +2 ; ahn8_fs.c:1156      BEQ +2
.org 0x332E
    INC16 RP0 ; ahn8_fs.c:1157      INC16 RP0
.org 0x3330
    JR +4 ; ahn8_fs.c:1158      JR L_151
.org 0x3332
    LDI16 RP0,0x0000 ; ahn8_fs.c:1160      LDI16 RP0,0
.org 0x3336
    OR R0,R1 ; ahn8_fs.c:1162      OR R0,R1
.org 0x3338
    BEQ +8 ; ahn8_fs.c:1163      BEQ L_148
.org 0x333A
    LDXI R0,[RP3+10] ; ahn8_fs.c:1165      LDXI R0,[RP3+10]
.org 0x333D
    LDI R1,0x00 ; ahn8_fs.c:1166      LDI R1,0
.org 0x3340
    JR +4 ; ahn8_fs.c:1167      JR L_149
.org 0x3342
    LDI16 RP0,0x003F ; ahn8_fs.c:1169      LDI16 RP0,0x003F
.org 0x3346
    LDI R1,0x00 ; ahn8_fs.c:1171      LDI R1,0
.org 0x3349
    LDI R1,0x00 ; ahn8_fs.c:1172      LDI R1,0
.org 0x334C
    POP16 RP1 ; ahn8_fs.c:1173      POP16 RP1
.org 0x334E
    STX [RP1],R0 ; ahn8_fs.c:1174      STX [RP1],R0
.org 0x3350
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1177      LDXI16 RP0,[RP3+8]
.org 0x3353
    MOV16 RP2,RP0 ; ahn8_fs.c:1178      MOV16 RP2,RP0
.org 0x3355
    INC16 RP0 ; ahn8_fs.c:1179      INC16 RP0
.org 0x3357
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1180      STXI16 [RP3+8],RP0
.org 0x335A
    MOV16 RP0,RP2 ; ahn8_fs.c:1181      MOV16 RP0,RP2
.org 0x335C
    JMP 0x32AC ; ahn8_fs.c:1182      JMP L_142
.org 0x335F
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1186      LDI16 RP0,g_sector_0
.org 0x3363
    PUSH16 RP0 ; ahn8_fs.c:1187      PUSH16 RP0
.org 0x3365
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1188      LDXI16 RP0,[RP3+4]
.org 0x3368
    LDI16 RP1,0x0008 ; ahn8_fs.c:1189      LDI16 RP1,0x0008
.org 0x336C
    ADD16 RP0,RP1 ; ahn8_fs.c:1190      ADD16 RP0,RP1
.org 0x336E
    MOV16 RP1,RP0 ; ahn8_fs.c:1191      MOV16 RP1,RP0
.org 0x3370
    POP16 RP0 ; ahn8_fs.c:1192      POP16 RP0
.org 0x3372
    ADD16 RP0,RP1 ; ahn8_fs.c:1193      ADD16 RP0,RP1
.org 0x3374
    LDX R0,[RP0] ; ahn8_fs.c:1194      LDX R0,[RP0]
.org 0x3376
    LDI R1,0x00 ; ahn8_fs.c:1195      LDI R1,0
.org 0x3379
    LDI16 RP1,0x0020 ; ahn8_fs.c:1196      LDI16 RP1,0x0020
.org 0x337D
    CMP16 RP0,RP1 ; ahn8_fs.c:1197      CMP16 RP0,RP1
.org 0x337F
    BNE +3 ; ahn8_fs.c:1198      BNE +3
.org 0x3381
    JMP 0x3462 ; ahn8_fs.c:1199      JMP L_152
.org 0x3384
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1201      LDXI16 RP0,[RP3+0]
.org 0x3387
    PUSH16 RP0 ; ahn8_fs.c:1202      PUSH16 RP0
.org 0x3389
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1203      LDXI16 RP0,[RP3+6]
.org 0x338C
    MOV16 RP2,RP0 ; ahn8_fs.c:1204      MOV16 RP2,RP0
.org 0x338E
    INC16 RP0 ; ahn8_fs.c:1205      INC16 RP0
.org 0x3390
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1206      STXI16 [RP3+6],RP0
.org 0x3393
    MOV16 RP0,RP2 ; ahn8_fs.c:1207      MOV16 RP0,RP2
.org 0x3395
    MOV16 RP1,RP0 ; ahn8_fs.c:1208      MOV16 RP1,RP0
.org 0x3397
    POP16 RP0 ; ahn8_fs.c:1209      POP16 RP0
.org 0x3399
    ADD16 RP0,RP1 ; ahn8_fs.c:1210      ADD16 RP0,RP1
.org 0x339B
    PUSH16 RP0 ; ahn8_fs.c:1211      PUSH16 RP0
.org 0x339D
    LDI16 RP0,0x002E ; ahn8_fs.c:1212      LDI16 RP0,0x002E
.org 0x33A1
    LDI R1,0x00 ; ahn8_fs.c:1213      LDI R1,0
.org 0x33A4
    POP16 RP1 ; ahn8_fs.c:1214      POP16 RP1
.org 0x33A6
    STX [RP1],R0 ; ahn8_fs.c:1215      STX [RP1],R0
.org 0x33A8
    LDI16 RP0,0x0008 ; ahn8_fs.c:1217      LDI16 RP0,0x0008
.org 0x33AC
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1218      STXI16 [RP3+8],RP0
.org 0x33AF
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1220      LDXI16 RP0,[RP3+8]
.org 0x33B2
    LDI16 RP1,0x000B ; ahn8_fs.c:1221      LDI16 RP1,0x000B
.org 0x33B6
    CMP16 RP0,RP1 ; ahn8_fs.c:1222      CMP16 RP0,RP1
.org 0x33B8
    BLO +3 ; ahn8_fs.c:1223      BLO +3
.org 0x33BA
    JMP 0x3462 ; ahn8_fs.c:1224      JMP L_158
.org 0x33BD
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1225      LDI16 RP0,g_sector_0
.org 0x33C1
    PUSH16 RP0 ; ahn8_fs.c:1226      PUSH16 RP0
.org 0x33C3
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1227      LDXI16 RP0,[RP3+4]
.org 0x33C6
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1228      LDXI16 RP1,[RP3+8]
.org 0x33C9
    ADD16 RP0,RP1 ; ahn8_fs.c:1229      ADD16 RP0,RP1
.org 0x33CB
    MOV16 RP1,RP0 ; ahn8_fs.c:1230      MOV16 RP1,RP0
.org 0x33CD
    POP16 RP0 ; ahn8_fs.c:1231      POP16 RP0
.org 0x33CF
    ADD16 RP0,RP1 ; ahn8_fs.c:1232      ADD16 RP0,RP1
.org 0x33D1
    LDX R0,[RP0] ; ahn8_fs.c:1233      LDX R0,[RP0]
.org 0x33D3
    LDI R1,0x00 ; ahn8_fs.c:1234      LDI R1,0
.org 0x33D6
    LDI R1,0x00 ; ahn8_fs.c:1235      LDI R1,0
.org 0x33D9
    STXI [RP3+10],R0 ; ahn8_fs.c:1236      STXI [RP3+10],R0
.org 0x33DC
    LDXI R0,[RP3+10] ; ahn8_fs.c:1237      LDXI R0,[RP3+10]
.org 0x33DF
    LDI R1,0x00 ; ahn8_fs.c:1238      LDI R1,0
.org 0x33E2
    LDI16 RP1,0x0020 ; ahn8_fs.c:1239      LDI16 RP1,0x0020
.org 0x33E6
    CMP16 RP0,RP1 ; ahn8_fs.c:1240      CMP16 RP0,RP1
.org 0x33E8
    BNE +2 ; ahn8_fs.c:1241      BNE L_160
.org 0x33EA
    JR +118 ; ahn8_fs.c:1243      JR L_158
.org 0x33EC
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1245      LDXI16 RP0,[RP3+0]
.org 0x33EF
    PUSH16 RP0 ; ahn8_fs.c:1246      PUSH16 RP0
.org 0x33F1
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1247      LDXI16 RP0,[RP3+6]
.org 0x33F4
    MOV16 RP2,RP0 ; ahn8_fs.c:1248      MOV16 RP2,RP0
.org 0x33F6
    INC16 RP0 ; ahn8_fs.c:1249      INC16 RP0
.org 0x33F8
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1250      STXI16 [RP3+6],RP0
.org 0x33FB
    MOV16 RP0,RP2 ; ahn8_fs.c:1251      MOV16 RP0,RP2
.org 0x33FD
    MOV16 RP1,RP0 ; ahn8_fs.c:1252      MOV16 RP1,RP0
.org 0x33FF
    POP16 RP0 ; ahn8_fs.c:1253      POP16 RP0
.org 0x3401
    ADD16 RP0,RP1 ; ahn8_fs.c:1254      ADD16 RP0,RP1
.org 0x3403
    PUSH16 RP0 ; ahn8_fs.c:1255      PUSH16 RP0
.org 0x3405
    LDXI R0,[RP3+10] ; ahn8_fs.c:1256      LDXI R0,[RP3+10]
.org 0x3408
    LDI R1,0x00 ; ahn8_fs.c:1257      LDI R1,0
.org 0x340B
    LDI16 RP1,0x0020 ; ahn8_fs.c:1258      LDI16 RP1,0x0020
.org 0x340F
    CMP16 RP0,RP1 ; ahn8_fs.c:1259      CMP16 RP0,RP1
.org 0x3411
    BLT +34 ; ahn8_fs.c:1260      BLT L_164
.org 0x3413
    LDXI R0,[RP3+10] ; ahn8_fs.c:1262      LDXI R0,[RP3+10]
.org 0x3416
    LDI R1,0x00 ; ahn8_fs.c:1263      LDI R1,0
.org 0x3419
    LDI16 RP1,0x007E ; ahn8_fs.c:1264      LDI16 RP1,0x007E
.org 0x341D
    CMP16 RP0,RP1 ; ahn8_fs.c:1265      CMP16 RP0,RP1
.org 0x341F
    LDI16 RP0,0x0001 ; ahn8_fs.c:1266      LDI16 RP0,1
.org 0x3423
    BLE +4 ; ahn8_fs.c:1267      BLE +4
.org 0x3425
    LDI16 RP0,0x0000 ; ahn8_fs.c:1268      LDI16 RP0,0
.org 0x3429
    OR R0,R1 ; ahn8_fs.c:1269      OR R0,R1
.org 0x342B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1270      LDI16 RP0,0
.org 0x342F
    BEQ +2 ; ahn8_fs.c:1271      BEQ +2
.org 0x3431
    INC16 RP0 ; ahn8_fs.c:1272      INC16 RP0
.org 0x3433
    JR +4 ; ahn8_fs.c:1273      JR L_165
.org 0x3435
    LDI16 RP0,0x0000 ; ahn8_fs.c:1275      LDI16 RP0,0
.org 0x3439
    OR R0,R1 ; ahn8_fs.c:1277      OR R0,R1
.org 0x343B
    BEQ +8 ; ahn8_fs.c:1278      BEQ L_162
.org 0x343D
    LDXI R0,[RP3+10] ; ahn8_fs.c:1280      LDXI R0,[RP3+10]
.org 0x3440
    LDI R1,0x00 ; ahn8_fs.c:1281      LDI R1,0
.org 0x3443
    JR +4 ; ahn8_fs.c:1282      JR L_163
.org 0x3445
    LDI16 RP0,0x003F ; ahn8_fs.c:1284      LDI16 RP0,0x003F
.org 0x3449
    LDI R1,0x00 ; ahn8_fs.c:1286      LDI R1,0
.org 0x344C
    LDI R1,0x00 ; ahn8_fs.c:1287      LDI R1,0
.org 0x344F
    POP16 RP1 ; ahn8_fs.c:1288      POP16 RP1
.org 0x3451
    STX [RP1],R0 ; ahn8_fs.c:1289      STX [RP1],R0
.org 0x3453
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1292      LDXI16 RP0,[RP3+8]
.org 0x3456
    MOV16 RP2,RP0 ; ahn8_fs.c:1293      MOV16 RP2,RP0
.org 0x3458
    INC16 RP0 ; ahn8_fs.c:1294      INC16 RP0
.org 0x345A
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1295      STXI16 [RP3+8],RP0
.org 0x345D
    MOV16 RP0,RP2 ; ahn8_fs.c:1296      MOV16 RP0,RP2
.org 0x345F
    JMP 0x33AF ; ahn8_fs.c:1297      JMP L_156
.org 0x3462
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1303      LDXI16 RP0,[RP3+0]
.org 0x3465
    LDXI16 RP1,[RP3+6] ; ahn8_fs.c:1304      LDXI16 RP1,[RP3+6]
.org 0x3468
    ADD16 RP0,RP1 ; ahn8_fs.c:1305      ADD16 RP0,RP1
.org 0x346A
    PUSH16 RP0 ; ahn8_fs.c:1306      PUSH16 RP0
.org 0x346C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1307      LDI16 RP0,0x0000
.org 0x3470
    LDI R1,0x00 ; ahn8_fs.c:1308      LDI R1,0
.org 0x3473
    POP16 RP1 ; ahn8_fs.c:1309      POP16 RP1
.org 0x3475
    STX [RP1],R0 ; ahn8_fs.c:1310      STX [RP1],R0
.org 0x3477
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1311      LDXI16 RP0,[RP3+0]
.org 0x347A
    LDI16 RP1,0x000D ; ahn8_fs.c:1312      LDI16 RP1,13
.org 0x347E
    ADD16 RP0,RP1 ; ahn8_fs.c:1313      ADD16 RP0,RP1
.org 0x3480
    PUSH16 RP0 ; ahn8_fs.c:1314      PUSH16 RP0
.org 0x3482
    LDXI R0,[RP3+11] ; ahn8_fs.c:1315      LDXI R0,[RP3+11]
.org 0x3485
    LDI R1,0x00 ; ahn8_fs.c:1316      LDI R1,0
.org 0x3488
    LDI R1,0x00 ; ahn8_fs.c:1317      LDI R1,0
.org 0x348B
    POP16 RP1 ; ahn8_fs.c:1318      POP16 RP1
.org 0x348D
    STX [RP1],R0 ; ahn8_fs.c:1319      STX [RP1],R0
.org 0x348F
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1321      LDXI16 RP0,[RP3+0]
.org 0x3492
    LDI16 RP1,0x000E ; ahn8_fs.c:1322      LDI16 RP1,14
.org 0x3496
    ADD16 RP0,RP1 ; ahn8_fs.c:1323      ADD16 RP0,RP1
.org 0x3498
    PUSH16 RP0 ; ahn8_fs.c:1324      PUSH16 RP0
.org 0x349A
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1325      LDXI16 RP0,[RP3+4]
.org 0x349D
    LDI16 RP1,0x001A ; ahn8_fs.c:1326      LDI16 RP1,0x001A
.org 0x34A1
    ADD16 RP0,RP1 ; ahn8_fs.c:1327      ADD16 RP0,RP1
.org 0x34A3
    PUSH16 RP0 ; ahn8_fs.c:1328      PUSH16 RP0
.org 0x34A5
    CALL 0x38AC ; ahn8_fs.c:1329      CALL fn_word_at_56
.org 0x34A8
    ADJSP +2 ; ahn8_fs.c:1330      ADJSP +2
.org 0x34AA
    POP16 RP1 ; ahn8_fs.c:1331      POP16 RP1
.org 0x34AC
    STX16 [RP1],RP0 ; ahn8_fs.c:1332      STX16 [RP1],RP0
.org 0x34AE
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1333      LDXI16 RP0,[RP3+0]
.org 0x34B1
    LDI16 RP1,0x0010 ; ahn8_fs.c:1334      LDI16 RP1,16
.org 0x34B5
    ADD16 RP0,RP1 ; ahn8_fs.c:1335      ADD16 RP0,RP1
.org 0x34B7
    PUSH16 RP0 ; ahn8_fs.c:1336      PUSH16 RP0
.org 0x34B9
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1337      LDXI16 RP0,[RP3+4]
.org 0x34BC
    LDI16 RP1,0x0014 ; ahn8_fs.c:1338      LDI16 RP1,0x0014
.org 0x34C0
    ADD16 RP0,RP1 ; ahn8_fs.c:1339      ADD16 RP0,RP1
.org 0x34C2
    PUSH16 RP0 ; ahn8_fs.c:1340      PUSH16 RP0
.org 0x34C4
    CALL 0x38AC ; ahn8_fs.c:1341      CALL fn_word_at_56
.org 0x34C7
    ADJSP +2 ; ahn8_fs.c:1342      ADJSP +2
.org 0x34C9
    ANDI R1,0x0F ; ahn8_fs.c:1343      ANDI R1,15
.org 0x34CC
    POP16 RP1 ; ahn8_fs.c:1344      POP16 RP1
.org 0x34CE
    STX16 [RP1],RP0 ; ahn8_fs.c:1345      STX16 [RP1],RP0
.org 0x34D0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1347      LDXI16 RP0,[RP3+0]
.org 0x34D3
    LDI16 RP1,0x0012 ; ahn8_fs.c:1348      LDI16 RP1,18
.org 0x34D7
    ADD16 RP0,RP1 ; ahn8_fs.c:1349      ADD16 RP0,RP1
.org 0x34D9
    PUSH16 RP0 ; ahn8_fs.c:1350      PUSH16 RP0
.org 0x34DB
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1351      LDXI16 RP0,[RP3+4]
.org 0x34DE
    LDI16 RP1,0x001C ; ahn8_fs.c:1352      LDI16 RP1,0x001C
.org 0x34E2
    ADD16 RP0,RP1 ; ahn8_fs.c:1353      ADD16 RP0,RP1
.org 0x34E4
    PUSH16 RP0 ; ahn8_fs.c:1354      PUSH16 RP0
.org 0x34E6
    CALL 0x38AC ; ahn8_fs.c:1355      CALL fn_word_at_56
.org 0x34E9
    ADJSP +2 ; ahn8_fs.c:1356      ADJSP +2
.org 0x34EB
    POP16 RP1 ; ahn8_fs.c:1357      POP16 RP1
.org 0x34ED
    STX16 [RP1],RP0 ; ahn8_fs.c:1358      STX16 [RP1],RP0
.org 0x34EF
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1359      LDXI16 RP0,[RP3+0]
.org 0x34F2
    LDI16 RP1,0x0014 ; ahn8_fs.c:1360      LDI16 RP1,20
.org 0x34F6
    ADD16 RP0,RP1 ; ahn8_fs.c:1361      ADD16 RP0,RP1
.org 0x34F8
    PUSH16 RP0 ; ahn8_fs.c:1362      PUSH16 RP0
.org 0x34FA
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1363      LDXI16 RP0,[RP3+4]
.org 0x34FD
    LDI16 RP1,0x001E ; ahn8_fs.c:1364      LDI16 RP1,0x001E
.org 0x3501
    ADD16 RP0,RP1 ; ahn8_fs.c:1365      ADD16 RP0,RP1
.org 0x3503
    PUSH16 RP0 ; ahn8_fs.c:1366      PUSH16 RP0
.org 0x3505
    CALL 0x38AC ; ahn8_fs.c:1367      CALL fn_word_at_56
.org 0x3508
    ADJSP +2 ; ahn8_fs.c:1368      ADJSP +2
.org 0x350A
    POP16 RP1 ; ahn8_fs.c:1369      POP16 RP1
.org 0x350C
    STX16 [RP1],RP0 ; ahn8_fs.c:1370      STX16 [RP1],RP0
.org 0x350E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1372      LDI16 RP0,0x0000
.org 0x3512
    JR +7 ; ahn8_fs.c:1373      JR L_111
.org 0x3514
    JMP 0x319C ; ahn8_fs.c:1377      JMP L_123
.org 0x3517
    LDI16 RP0,0x0000 ; ahn8_fs.c:1381      LDI16 RP0,0
.org 0x351B
    LDI16 RP1,0x000C ; ahn8_fs.c:1383      LDI16 RP1,12
.org 0x351F
    ADD16 RP3,RP1 ; ahn8_fs.c:1384      ADD16 RP3,RP1
.org 0x3521
    RET ; ahn8_fs.c:1385      RET
.org 0x3522
    LDI16 RP1,0x000C ; ahn8_fs.c:1389      LDI16 RP1,12
.org 0x3526
    SUB16 RP3,RP1 ; ahn8_fs.c:1390      SUB16 RP3,RP1
.org 0x3528
    LDI16 RP1,0xA000 ; ahn8_fs.c:1391      LDI16 RP1,0xA000
.org 0x352C
    CMP16 RP3,RP1 ; ahn8_fs.c:1392      CMP16 RP3,RP1
.org 0x352E
    BHS +3 ; ahn8_fs.c:1393      BHS +3
.org 0x3530
    JMP 0x43E7 ; ahn8_fs.c:1394      JMP __frame_fault
.org 0x3533
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1395      LDS16 RP0,[SP+2]
.org 0x3536
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1396      STXI16 [RP3+0],RP0
.org 0x3539
    LD R0,[0x8BFB] ; ahn8_fs.c:1399      LD R0,[g_mounted_562]
.org 0x353D
    LDI R1,0x00 ; ahn8_fs.c:1400      LDI R1,0
.org 0x3540
    OR R0,R1 ; ahn8_fs.c:1401      OR R0,R1
.org 0x3542
    LDI16 RP0,0x0000 ; ahn8_fs.c:1402      LDI16 RP0,0
.org 0x3546
    BNE +2 ; ahn8_fs.c:1403      BNE +2
.org 0x3548
    INC16 RP0 ; ahn8_fs.c:1404      INC16 RP0
.org 0x354A
    OR R0,R1 ; ahn8_fs.c:1405      OR R0,R1
.org 0x354C
    BEQ +7 ; ahn8_fs.c:1406      BEQ L_169
.org 0x354E
    LDI16 RP0,0x0103 ; ahn8_fs.c:1408      LDI16 RP0,0x0103
.org 0x3552
    JMP 0x3610 ; ahn8_fs.c:1409      JMP L_166
.org 0x3555
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1412      LDXI16 RP0,[RP3+0]
.org 0x3558
    LDI16 RP1,0x000D ; ahn8_fs.c:1413      LDI16 RP1,13
.org 0x355C
    ADD16 RP0,RP1 ; ahn8_fs.c:1414      ADD16 RP0,RP1
.org 0x355E
    LDX R0,[RP0] ; ahn8_fs.c:1415      LDX R0,[RP0]
.org 0x3560
    LDI R1,0x00 ; ahn8_fs.c:1416      LDI R1,0
.org 0x3563
    ANDI R0,0x18 ; ahn8_fs.c:1417      ANDI R0,24
.org 0x3566
    LDI R1,0x00 ; ahn8_fs.c:1418      LDI R1,0
.org 0x3569
    OR R0,R1 ; ahn8_fs.c:1419      OR R0,R1
.org 0x356B
    BEQ +7 ; ahn8_fs.c:1420      BEQ L_171
.org 0x356D
    LDI16 RP0,0x0101 ; ahn8_fs.c:1422      LDI16 RP0,0x0101
.org 0x3571
    JMP 0x3610 ; ahn8_fs.c:1423      JMP L_166
.org 0x3574
    LDI16 RP0,0x8BED ; ahn8_fs.c:1426      LDI16 RP0,g_remaining_548
.org 0x3578
    PUSH16 RP0 ; ahn8_fs.c:1427      PUSH16 RP0
.org 0x357A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1428      LDXI16 RP0,[RP3+0]
.org 0x357D
    LDI16 RP1,0x0012 ; ahn8_fs.c:1429      LDI16 RP1,18
.org 0x3581
    ADD16 RP0,RP1 ; ahn8_fs.c:1430      ADD16 RP0,RP1
.org 0x3583
    LDX16 RP0,[RP0] ; ahn8_fs.c:1431      LDX16 RP0,[RP0]
.org 0x3585
    PUSH16 RP0 ; ahn8_fs.c:1432      PUSH16 RP0
.org 0x3587
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1433      LDXI16 RP0,[RP3+0]
.org 0x358A
    LDI16 RP1,0x0014 ; ahn8_fs.c:1434      LDI16 RP1,20
.org 0x358E
    ADD16 RP0,RP1 ; ahn8_fs.c:1435      ADD16 RP0,RP1
.org 0x3590
    LDX16 RP0,[RP0] ; ahn8_fs.c:1436      LDX16 RP0,[RP0]
.org 0x3592
    PUSH16 RP0 ; ahn8_fs.c:1437      PUSH16 RP0
.org 0x3594
    CALL 0x395B ; ahn8_fs.c:1438      CALL fn_set32_58
.org 0x3597
    ADJSP +6 ; ahn8_fs.c:1439      ADJSP +6
.org 0x3599
    LDI16 RP0,0x8BED ; ahn8_fs.c:1441      LDI16 RP0,g_remaining_548
.org 0x359D
    LDX16 RP0,[RP0] ; ahn8_fs.c:1442      LDX16 RP0,[RP0]
.org 0x359F
    OR R0,R1 ; ahn8_fs.c:1443      OR R0,R1
.org 0x35A1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1444      LDI16 RP0,0
.org 0x35A5
    BNE +2 ; ahn8_fs.c:1445      BNE +2
.org 0x35A7
    INC16 RP0 ; ahn8_fs.c:1446      INC16 RP0
.org 0x35A9
    OR R0,R1 ; ahn8_fs.c:1447      OR R0,R1
.org 0x35AB
    BEQ +34 ; ahn8_fs.c:1448      BEQ L_175
.org 0x35AD
    LDI16 RP0,0x8BED ; ahn8_fs.c:1450      LDI16 RP0,g_remaining_548
.org 0x35B1
    LDI16 RP1,0x0002 ; ahn8_fs.c:1451      LDI16 RP1,2
.org 0x35B5
    ADD16 RP0,RP1 ; ahn8_fs.c:1452      ADD16 RP0,RP1
.org 0x35B7
    LDX16 RP0,[RP0] ; ahn8_fs.c:1453      LDX16 RP0,[RP0]
.org 0x35B9
    OR R0,R1 ; ahn8_fs.c:1454      OR R0,R1
.org 0x35BB
    LDI16 RP0,0x0000 ; ahn8_fs.c:1455      LDI16 RP0,0
.org 0x35BF
    BNE +2 ; ahn8_fs.c:1456      BNE +2
.org 0x35C1
    INC16 RP0 ; ahn8_fs.c:1457      INC16 RP0
.org 0x35C3
    OR R0,R1 ; ahn8_fs.c:1458      OR R0,R1
.org 0x35C5
    LDI16 RP0,0x0000 ; ahn8_fs.c:1459      LDI16 RP0,0
.org 0x35C9
    BEQ +2 ; ahn8_fs.c:1460      BEQ +2
.org 0x35CB
    INC16 RP0 ; ahn8_fs.c:1461      INC16 RP0
.org 0x35CD
    JR +4 ; ahn8_fs.c:1462      JR L_176
.org 0x35CF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1464      LDI16 RP0,0
.org 0x35D3
    OR R0,R1 ; ahn8_fs.c:1466      OR R0,R1
.org 0x35D5
    BEQ +14 ; ahn8_fs.c:1467      BEQ L_173
.org 0x35D7
    LDI16 RP0,0x0002 ; ahn8_fs.c:1469      LDI16 RP0,0x0002
.org 0x35DB
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1470      ST16 [g_mode_554+0],RP0
.org 0x35DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:1471      LDI16 RP0,0x0000
.org 0x35E3
    JR +43 ; ahn8_fs.c:1472      JR L_166
.org 0x35E5
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1476      LDXI16 RP0,[RP3+0]
.org 0x35E8
    LDI16 RP1,0x000E ; ahn8_fs.c:1477      LDI16 RP1,14
.org 0x35EC
    ADD16 RP0,RP1 ; ahn8_fs.c:1478      ADD16 RP0,RP1
.org 0x35EE
    LDX16 RP0,[RP0] ; ahn8_fs.c:1479      LDX16 RP0,[RP0]
.org 0x35F0
    PUSH16 RP0 ; ahn8_fs.c:1480      PUSH16 RP0
.org 0x35F2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1481      LDXI16 RP0,[RP3+0]
.org 0x35F5
    LDI16 RP1,0x0010 ; ahn8_fs.c:1482      LDI16 RP1,16
.org 0x35F9
    ADD16 RP0,RP1 ; ahn8_fs.c:1483      ADD16 RP0,RP1
.org 0x35FB
    LDX16 RP0,[RP0] ; ahn8_fs.c:1484      LDX16 RP0,[RP0]
.org 0x35FD
    PUSH16 RP0 ; ahn8_fs.c:1485      PUSH16 RP0
.org 0x35FF
    LDI16 RP0,0x0002 ; ahn8_fs.c:1486      LDI16 RP0,0x0002
.org 0x3603
    PUSH16 RP0 ; ahn8_fs.c:1487      PUSH16 RP0
.org 0x3605
    CALL 0x433D ; ahn8_fs.c:1488      CALL fn_make_cursor_72
.org 0x3608
    ADJSP +6 ; ahn8_fs.c:1489      ADJSP +6
.org 0x360A
    JR +4 ; ahn8_fs.c:1490      JR L_166
.org 0x360C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1492      LDI16 RP0,0
.org 0x3610
    LDI16 RP1,0x000C ; ahn8_fs.c:1494      LDI16 RP1,12
.org 0x3614
    ADD16 RP3,RP1 ; ahn8_fs.c:1495      ADD16 RP3,RP1
.org 0x3616
    RET ; ahn8_fs.c:1496      RET
.org 0x3617
    LDI16 RP1,0x000E ; ahn8_fs.c:1500      LDI16 RP1,14
.org 0x361B
    SUB16 RP3,RP1 ; ahn8_fs.c:1501      SUB16 RP3,RP1
.org 0x361D
    LDI16 RP1,0xA000 ; ahn8_fs.c:1502      LDI16 RP1,0xA000
.org 0x3621
    CMP16 RP3,RP1 ; ahn8_fs.c:1503      CMP16 RP3,RP1
.org 0x3623
    BHS +3 ; ahn8_fs.c:1504      BHS +3
.org 0x3625
    JMP 0x43E7 ; ahn8_fs.c:1505      JMP __frame_fault
.org 0x3628
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1506      LDS16 RP0,[SP+6]
.org 0x362B
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1507      STXI16 [RP3+0],RP0
.org 0x362E
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1508      LDS16 RP0,[SP+4]
.org 0x3631
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1509      STXI16 [RP3+2],RP0
.org 0x3634
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1510      LDS16 RP0,[SP+2]
.org 0x3637
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1511      STXI16 [RP3+4],RP0
.org 0x363A
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1517      LDXI16 RP0,[RP3+4]
.org 0x363D
    PUSH16 RP0 ; ahn8_fs.c:1518      PUSH16 RP0
.org 0x363F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1519      LDI16 RP0,0x0000
.org 0x3643
    POP16 RP1 ; ahn8_fs.c:1520      POP16 RP1
.org 0x3645
    STX16 [RP1],RP0 ; ahn8_fs.c:1521      STX16 [RP1],RP0
.org 0x3647
    LD16 RP0,[0x8BF3] ; ahn8_fs.c:1523      LD16 RP0,[g_mode_554]
.org 0x364B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1524      LDI16 RP1,0x0002
.org 0x364F
    CMP16 RP0,RP1 ; ahn8_fs.c:1525      CMP16 RP0,RP1
.org 0x3651
    BEQ +7 ; ahn8_fs.c:1526      BEQ L_184
.org 0x3653
    LDI16 RP0,0x0103 ; ahn8_fs.c:1528      LDI16 RP0,0x0103
.org 0x3657
    JMP 0x3876 ; ahn8_fs.c:1529      JMP L_178
.org 0x365A
    LDI16 RP0,0x8BED ; ahn8_fs.c:1532      LDI16 RP0,g_remaining_548
.org 0x365E
    LDX16 RP0,[RP0] ; ahn8_fs.c:1533      LDX16 RP0,[RP0]
.org 0x3660
    OR R0,R1 ; ahn8_fs.c:1534      OR R0,R1
.org 0x3662
    LDI16 RP0,0x0000 ; ahn8_fs.c:1535      LDI16 RP0,0
.org 0x3666
    BNE +2 ; ahn8_fs.c:1536      BNE +2
.org 0x3668
    INC16 RP0 ; ahn8_fs.c:1537      INC16 RP0
.org 0x366A
    OR R0,R1 ; ahn8_fs.c:1538      OR R0,R1
.org 0x366C
    BEQ +34 ; ahn8_fs.c:1539      BEQ L_188
.org 0x366E
    LDI16 RP0,0x8BED ; ahn8_fs.c:1541      LDI16 RP0,g_remaining_548
.org 0x3672
    LDI16 RP1,0x0002 ; ahn8_fs.c:1542      LDI16 RP1,2
.org 0x3676
    ADD16 RP0,RP1 ; ahn8_fs.c:1543      ADD16 RP0,RP1
.org 0x3678
    LDX16 RP0,[RP0] ; ahn8_fs.c:1544      LDX16 RP0,[RP0]
.org 0x367A
    OR R0,R1 ; ahn8_fs.c:1545      OR R0,R1
.org 0x367C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1546      LDI16 RP0,0
.org 0x3680
    BNE +2 ; ahn8_fs.c:1547      BNE +2
.org 0x3682
    INC16 RP0 ; ahn8_fs.c:1548      INC16 RP0
.org 0x3684
    OR R0,R1 ; ahn8_fs.c:1549      OR R0,R1
.org 0x3686
    LDI16 RP0,0x0000 ; ahn8_fs.c:1550      LDI16 RP0,0
.org 0x368A
    BEQ +2 ; ahn8_fs.c:1551      BEQ +2
.org 0x368C
    INC16 RP0 ; ahn8_fs.c:1552      INC16 RP0
.org 0x368E
    JR +4 ; ahn8_fs.c:1553      JR L_189
.org 0x3690
    LDI16 RP0,0x0000 ; ahn8_fs.c:1555      LDI16 RP0,0
.org 0x3694
    OR R0,R1 ; ahn8_fs.c:1557      OR R0,R1
.org 0x3696
    BEQ +7 ; ahn8_fs.c:1558      BEQ L_186
.org 0x3698
    LDI16 RP0,0x0100 ; ahn8_fs.c:1560      LDI16 RP0,0x0100
.org 0x369C
    JMP 0x3876 ; ahn8_fs.c:1561      JMP L_178
.org 0x369F
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1565      LDXI16 RP0,[RP3+2]
.org 0x36A2
    OR R0,R1 ; ahn8_fs.c:1566      OR R0,R1
.org 0x36A4
    BEQ +50 ; ahn8_fs.c:1567      BEQ L_194
.org 0x36A6
    LDI16 RP0,0x8BED ; ahn8_fs.c:1569      LDI16 RP0,g_remaining_548
.org 0x36AA
    LDX16 RP0,[RP0] ; ahn8_fs.c:1570      LDX16 RP0,[RP0]
.org 0x36AC
    OR R0,R1 ; ahn8_fs.c:1571      OR R0,R1
.org 0x36AE
    BNE +24 ; ahn8_fs.c:1572      BNE L_196
.org 0x36B0
    LDI16 RP0,0x8BED ; ahn8_fs.c:1574      LDI16 RP0,g_remaining_548
.org 0x36B4
    LDI16 RP1,0x0002 ; ahn8_fs.c:1575      LDI16 RP1,2
.org 0x36B8
    ADD16 RP0,RP1 ; ahn8_fs.c:1576      ADD16 RP0,RP1
.org 0x36BA
    LDX16 RP0,[RP0] ; ahn8_fs.c:1577      LDX16 RP0,[RP0]
.org 0x36BC
    OR R0,R1 ; ahn8_fs.c:1578      OR R0,R1
.org 0x36BE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1579      LDI16 RP0,0
.org 0x36C2
    BEQ +2 ; ahn8_fs.c:1580      BEQ +2
.org 0x36C4
    INC16 RP0 ; ahn8_fs.c:1581      INC16 RP0
.org 0x36C6
    JR +4 ; ahn8_fs.c:1582      JR L_197
.org 0x36C8
    LDI16 RP0,0x0001 ; ahn8_fs.c:1584      LDI16 RP0,1
.org 0x36CC
    OR R0,R1 ; ahn8_fs.c:1586      OR R0,R1
.org 0x36CE
    LDI16 RP0,0x0000 ; ahn8_fs.c:1587      LDI16 RP0,0
.org 0x36D2
    BEQ +2 ; ahn8_fs.c:1588      BEQ +2
.org 0x36D4
    INC16 RP0 ; ahn8_fs.c:1589      INC16 RP0
.org 0x36D6
    JR +4 ; ahn8_fs.c:1590      JR L_195
.org 0x36D8
    LDI16 RP0,0x0000 ; ahn8_fs.c:1592      LDI16 RP0,0
.org 0x36DC
    OR R0,R1 ; ahn8_fs.c:1594      OR R0,R1
.org 0x36DE
    BNE +3 ; ahn8_fs.c:1595      BNE +3
.org 0x36E0
    JMP 0x3803 ; ahn8_fs.c:1596      JMP L_193
.org 0x36E3
    CALL 0x42C2 ; ahn8_fs.c:1598      CALL fn_cursor_block_71
.org 0x36E6
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1599      STXI16 [RP3+6],RP0
.org 0x36E9
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1600      LDXI16 RP0,[RP3+6]
.org 0x36EC
    OR R0,R1 ; ahn8_fs.c:1601      OR R0,R1
.org 0x36EE
    BEQ +31 ; ahn8_fs.c:1602      BEQ L_199
.org 0x36F0
    LDI16 RP0,0x0000 ; ahn8_fs.c:1604      LDI16 RP0,0x0000
.org 0x36F4
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1605      ST16 [g_mode_554+0],RP0
.org 0x36F8
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1606      LDXI16 RP0,[RP3+6]
.org 0x36FB
    LDI16 RP1,0x0100 ; ahn8_fs.c:1607      LDI16 RP1,0x0100
.org 0x36FF
    CMP16 RP0,RP1 ; ahn8_fs.c:1608      CMP16 RP0,RP1
.org 0x3701
    BNE +6 ; ahn8_fs.c:1609      BNE L_202
.org 0x3703
    LDI16 RP0,0x0102 ; ahn8_fs.c:1611      LDI16 RP0,0x0102
.org 0x3707
    JR +3 ; ahn8_fs.c:1612      JR L_203
.org 0x3709
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1614      LDXI16 RP0,[RP3+6]
.org 0x370C
    JMP 0x3876 ; ahn8_fs.c:1616      JMP L_178
.org 0x370F
    LDI16 RP0,0x0200 ; ahn8_fs.c:1620      LDI16 RP0,0x0200
.org 0x3713
    LD16 RP1,[0x8BF7] ; ahn8_fs.c:1621      LD16 RP1,[g_offset_558]
.org 0x3717
    SUB16 RP0,RP1 ; ahn8_fs.c:1622      SUB16 RP0,RP1
.org 0x3719
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1623      STXI16 [RP3+8],RP0
.org 0x371C
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1624      LDXI16 RP0,[RP3+8]
.org 0x371F
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:1625      LDXI16 RP1,[RP3+2]
.org 0x3722
    CMP16 RP0,RP1 ; ahn8_fs.c:1626      CMP16 RP0,RP1
.org 0x3724
    BLS +6 ; ahn8_fs.c:1627      BLS L_204
.org 0x3726
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1629      LDXI16 RP0,[RP3+2]
.org 0x3729
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1630      STXI16 [RP3+8],RP0
.org 0x372C
    LDI16 RP0,0x8BED ; ahn8_fs.c:1633      LDI16 RP0,g_remaining_548
.org 0x3730
    LDI16 RP1,0x0002 ; ahn8_fs.c:1634      LDI16 RP1,2
.org 0x3734
    ADD16 RP0,RP1 ; ahn8_fs.c:1635      ADD16 RP0,RP1
.org 0x3736
    LDX16 RP0,[RP0] ; ahn8_fs.c:1636      LDX16 RP0,[RP0]
.org 0x3738
    OR R0,R1 ; ahn8_fs.c:1637      OR R0,R1
.org 0x373A
    LDI16 RP0,0x0000 ; ahn8_fs.c:1638      LDI16 RP0,0
.org 0x373E
    BNE +2 ; ahn8_fs.c:1639      BNE +2
.org 0x3740
    INC16 RP0 ; ahn8_fs.c:1640      INC16 RP0
.org 0x3742
    OR R0,R1 ; ahn8_fs.c:1641      OR R0,R1
.org 0x3744
    BEQ +39 ; ahn8_fs.c:1642      BEQ L_208
.org 0x3746
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1644      LDXI16 RP0,[RP3+8]
.org 0x3749
    PUSH16 RP0 ; ahn8_fs.c:1645      PUSH16 RP0
.org 0x374B
    LDI16 RP0,0x8BED ; ahn8_fs.c:1646      LDI16 RP0,g_remaining_548
.org 0x374F
    LDX16 RP0,[RP0] ; ahn8_fs.c:1647      LDX16 RP0,[RP0]
.org 0x3751
    MOV16 RP1,RP0 ; ahn8_fs.c:1648      MOV16 RP1,RP0
.org 0x3753
    POP16 RP0 ; ahn8_fs.c:1649      POP16 RP0
.org 0x3755
    CMP16 RP0,RP1 ; ahn8_fs.c:1650      CMP16 RP0,RP1
.org 0x3757
    LDI16 RP0,0x0001 ; ahn8_fs.c:1651      LDI16 RP0,1
.org 0x375B
    BHI +4 ; ahn8_fs.c:1652      BHI +4
.org 0x375D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1653      LDI16 RP0,0
.org 0x3761
    OR R0,R1 ; ahn8_fs.c:1654      OR R0,R1
.org 0x3763
    LDI16 RP0,0x0000 ; ahn8_fs.c:1655      LDI16 RP0,0
.org 0x3767
    BEQ +2 ; ahn8_fs.c:1656      BEQ +2
.org 0x3769
    INC16 RP0 ; ahn8_fs.c:1657      INC16 RP0
.org 0x376B
    JR +4 ; ahn8_fs.c:1658      JR L_209
.org 0x376D
    LDI16 RP0,0x0000 ; ahn8_fs.c:1660      LDI16 RP0,0
.org 0x3771
    OR R0,R1 ; ahn8_fs.c:1662      OR R0,R1
.org 0x3773
    BEQ +9 ; ahn8_fs.c:1663      BEQ L_206
.org 0x3775
    LDI16 RP0,0x8BED ; ahn8_fs.c:1665      LDI16 RP0,g_remaining_548
.org 0x3779
    LDX16 RP0,[RP0] ; ahn8_fs.c:1666      LDX16 RP0,[RP0]
.org 0x377B
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:1667      STXI16 [RP3+8],RP0
.org 0x377E
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1670      LDI16 RP0,g_sector_0
.org 0x3782
    LD16 RP1,[0x8BF7] ; ahn8_fs.c:1671      LD16 RP1,[g_offset_558]
.org 0x3786
    ADD16 RP0,RP1 ; ahn8_fs.c:1672      ADD16 RP0,RP1
.org 0x3788
    PUSH16 RP0 ; ahn8_fs.c:1673      PUSH16 RP0
.org 0x378A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1674      LDXI16 RP0,[RP3+0]
.org 0x378D
    PUSH16 RP0 ; ahn8_fs.c:1675      PUSH16 RP0
.org 0x378F
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1676      LDXI16 RP0,[RP3+8]
.org 0x3792
    PUSH16 RP0 ; ahn8_fs.c:1677      PUSH16 RP0
.org 0x3794
    CALL 0x72E2 ; ahn8_fs.c:1678      CALL c_61686E385F66735F636F7079
.org 0x3797
    ADJSP +6 ; ahn8_fs.c:1679      ADJSP +6
.org 0x3799
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1681      LDXI16 RP0,[RP3+0]
.org 0x379C
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1682      LDXI16 RP1,[RP3+8]
.org 0x379F
    ADD16 RP0,RP1 ; ahn8_fs.c:1683      ADD16 RP0,RP1
.org 0x37A1
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1684      STXI16 [RP3+0],RP0
.org 0x37A4
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:1685      LD16 RP0,[g_offset_558]
.org 0x37A8
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1686      LDXI16 RP1,[RP3+8]
.org 0x37AB
    ADD16 RP0,RP1 ; ahn8_fs.c:1687      ADD16 RP0,RP1
.org 0x37AD
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:1688      ST16 [g_offset_558+0],RP0
.org 0x37B1
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1689      LDXI16 RP0,[RP3+2]
.org 0x37B4
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1690      LDXI16 RP1,[RP3+8]
.org 0x37B7
    SUB16 RP0,RP1 ; ahn8_fs.c:1691      SUB16 RP0,RP1
.org 0x37B9
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1692      STXI16 [RP3+2],RP0
.org 0x37BC
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1693      LDXI16 RP0,[RP3+4]
.org 0x37BF
    PUSH16 RP0 ; ahn8_fs.c:1694      PUSH16 RP0
.org 0x37C1
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1695      LDXI16 RP0,[RP3+4]
.org 0x37C4
    LDX16 RP0,[RP0] ; ahn8_fs.c:1696      LDX16 RP0,[RP0]
.org 0x37C6
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:1697      LDXI16 RP1,[RP3+8]
.org 0x37C9
    ADD16 RP0,RP1 ; ahn8_fs.c:1698      ADD16 RP0,RP1
.org 0x37CB
    POP16 RP1 ; ahn8_fs.c:1699      POP16 RP1
.org 0x37CD
    STX16 [RP1],RP0 ; ahn8_fs.c:1700      STX16 [RP1],RP0
.org 0x37CF
    LDI16 RP0,0x000A ; ahn8_fs.c:1702      LDI16 RP0,10
.org 0x37D3
    ADD16 RP0,RP3 ; ahn8_fs.c:1703      ADD16 RP0,RP3
.org 0x37D5
    PUSH16 RP0 ; ahn8_fs.c:1704      PUSH16 RP0
.org 0x37D7
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:1705      LDXI16 RP0,[RP3+8]
.org 0x37DA
    PUSH16 RP0 ; ahn8_fs.c:1706      PUSH16 RP0
.org 0x37DC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1707      LDI16 RP0,0x0000
.org 0x37E0
    PUSH16 RP0 ; ahn8_fs.c:1708      PUSH16 RP0
.org 0x37E2
    CALL 0x395B ; ahn8_fs.c:1709      CALL fn_set32_58
.org 0x37E5
    ADJSP +6 ; ahn8_fs.c:1710      ADJSP +6
.org 0x37E7
    LDI16 RP0,0x8BED ; ahn8_fs.c:1711      LDI16 RP0,g_remaining_548
.org 0x37EB
    PUSH16 RP0 ; ahn8_fs.c:1712      PUSH16 RP0
.org 0x37ED
    LDI16 RP0,0x8BED ; ahn8_fs.c:1713      LDI16 RP0,g_remaining_548
.org 0x37F1
    PUSH16 RP0 ; ahn8_fs.c:1714      PUSH16 RP0
.org 0x37F3
    LDI16 RP0,0x000A ; ahn8_fs.c:1715      LDI16 RP0,10
.org 0x37F7
    ADD16 RP0,RP3 ; ahn8_fs.c:1716      ADD16 RP0,RP3
.org 0x37F9
    PUSH16 RP0 ; ahn8_fs.c:1717      PUSH16 RP0
.org 0x37FB
    CALL 0x3C8C ; ahn8_fs.c:1718      CALL fn_sub32_64
.org 0x37FE
    ADJSP +6 ; ahn8_fs.c:1719      ADJSP +6
.org 0x3800
    JMP 0x369F ; ahn8_fs.c:1723      JMP L_191
.org 0x3803
    LDI16 RP0,0x8BED ; ahn8_fs.c:1727      LDI16 RP0,g_remaining_548
.org 0x3807
    LDX16 RP0,[RP0] ; ahn8_fs.c:1728      LDX16 RP0,[RP0]
.org 0x3809
    OR R0,R1 ; ahn8_fs.c:1729      OR R0,R1
.org 0x380B
    LDI16 RP0,0x0000 ; ahn8_fs.c:1730      LDI16 RP0,0
.org 0x380F
    BNE +2 ; ahn8_fs.c:1731      BNE +2
.org 0x3811
    INC16 RP0 ; ahn8_fs.c:1732      INC16 RP0
.org 0x3813
    OR R0,R1 ; ahn8_fs.c:1733      OR R0,R1
.org 0x3815
    BEQ +34 ; ahn8_fs.c:1734      BEQ L_212
.org 0x3817
    LDI16 RP0,0x8BED ; ahn8_fs.c:1736      LDI16 RP0,g_remaining_548
.org 0x381B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1737      LDI16 RP1,2
.org 0x381F
    ADD16 RP0,RP1 ; ahn8_fs.c:1738      ADD16 RP0,RP1
.org 0x3821
    LDX16 RP0,[RP0] ; ahn8_fs.c:1739      LDX16 RP0,[RP0]
.org 0x3823
    OR R0,R1 ; ahn8_fs.c:1740      OR R0,R1
.org 0x3825
    LDI16 RP0,0x0000 ; ahn8_fs.c:1741      LDI16 RP0,0
.org 0x3829
    BNE +2 ; ahn8_fs.c:1742      BNE +2
.org 0x382B
    INC16 RP0 ; ahn8_fs.c:1743      INC16 RP0
.org 0x382D
    OR R0,R1 ; ahn8_fs.c:1744      OR R0,R1
.org 0x382F
    LDI16 RP0,0x0000 ; ahn8_fs.c:1745      LDI16 RP0,0
.org 0x3833
    BEQ +2 ; ahn8_fs.c:1746      BEQ +2
.org 0x3835
    INC16 RP0 ; ahn8_fs.c:1747      INC16 RP0
.org 0x3837
    JR +4 ; ahn8_fs.c:1748      JR L_213
.org 0x3839
    LDI16 RP0,0x0000 ; ahn8_fs.c:1750      LDI16 RP0,0
.org 0x383D
    OR R0,R1 ; ahn8_fs.c:1752      OR R0,R1
.org 0x383F
    BEQ +43 ; ahn8_fs.c:1753      BEQ L_210
.org 0x3841
    CALL 0x40A7 ; ahn8_fs.c:1756      CALL fn_next_cluster_70
.org 0x3844
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:1757      STXI16 [RP3+6],RP0
.org 0x3847
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1759      LDXI16 RP0,[RP3+6]
.org 0x384A
    LDI16 RP1,0x0100 ; ahn8_fs.c:1760      LDI16 RP1,0x0100
.org 0x384E
    CMP16 RP0,RP1 ; ahn8_fs.c:1761      CMP16 RP0,RP1
.org 0x3850
    BEQ +26 ; ahn8_fs.c:1762      BEQ L_215
.org 0x3852
    LDI16 RP0,0x0000 ; ahn8_fs.c:1764      LDI16 RP0,0x0000
.org 0x3856
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1765      ST16 [g_mode_554+0],RP0
.org 0x385A
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1766      LDXI16 RP0,[RP3+6]
.org 0x385D
    OR R0,R1 ; ahn8_fs.c:1767      OR R0,R1
.org 0x385F
    BNE +6 ; ahn8_fs.c:1768      BNE L_218
.org 0x3861
    LDI16 RP0,0x0102 ; ahn8_fs.c:1770      LDI16 RP0,0x0102
.org 0x3865
    JR +3 ; ahn8_fs.c:1771      JR L_219
.org 0x3867
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:1773      LDXI16 RP0,[RP3+6]
.org 0x386A
    JR +10 ; ahn8_fs.c:1775      JR L_178
.org 0x386C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1781      LDI16 RP0,0x0000
.org 0x3870
    JR +4 ; ahn8_fs.c:1782      JR L_178
.org 0x3872
    LDI16 RP0,0x0000 ; ahn8_fs.c:1784      LDI16 RP0,0
.org 0x3876
    LDI16 RP1,0x000E ; ahn8_fs.c:1786      LDI16 RP1,14
.org 0x387A
    ADD16 RP3,RP1 ; ahn8_fs.c:1787      ADD16 RP3,RP1
.org 0x387C
    RET ; ahn8_fs.c:1788      RET
.org 0x387D
    LDI16 RP1,0x0008 ; ahn8_fs.c:1792      LDI16 RP1,8
.org 0x3881
    SUB16 RP3,RP1 ; ahn8_fs.c:1793      SUB16 RP3,RP1
.org 0x3883
    LDI16 RP1,0xA000 ; ahn8_fs.c:1794      LDI16 RP1,0xA000
.org 0x3887
    CMP16 RP3,RP1 ; ahn8_fs.c:1795      CMP16 RP3,RP1
.org 0x3889
    BHS +3 ; ahn8_fs.c:1796      BHS +3
.org 0x388B
    JMP 0x43E7 ; ahn8_fs.c:1797      JMP __frame_fault
.org 0x388E
    LDI16 RP0,0x0000 ; ahn8_fs.c:1800      LDI16 RP0,0x0000
.org 0x3892
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:1801      ST16 [g_mode_554+0],RP0
.org 0x3896
    LDI16 RP0,0x0000 ; ahn8_fs.c:1802      LDI16 RP0,0x0000
.org 0x389A
    LDI R1,0x00 ; ahn8_fs.c:1803      LDI R1,0
.org 0x389D
    ST [0x8BFC],R0 ; ahn8_fs.c:1804      ST [g_cache_valid_563+0],R0
.org 0x38A1
    LDI16 RP0,0x0000 ; ahn8_fs.c:1806      LDI16 RP0,0
.org 0x38A5
    LDI16 RP1,0x0008 ; ahn8_fs.c:1808      LDI16 RP1,8
.org 0x38A9
    ADD16 RP3,RP1 ; ahn8_fs.c:1809      ADD16 RP3,RP1
.org 0x38AB
    RET ; ahn8_fs.c:1810      RET
.org 0x38AC
    LDI16 RP1,0x000A ; ahn8_fs.c:1814      LDI16 RP1,10
.org 0x38B0
    SUB16 RP3,RP1 ; ahn8_fs.c:1815      SUB16 RP3,RP1
.org 0x38B2
    LDI16 RP1,0xA000 ; ahn8_fs.c:1816      LDI16 RP1,0xA000
.org 0x38B6
    CMP16 RP3,RP1 ; ahn8_fs.c:1817      CMP16 RP3,RP1
.org 0x38B8
    BHS +3 ; ahn8_fs.c:1818      BHS +3
.org 0x38BA
    JMP 0x43E7 ; ahn8_fs.c:1819      JMP __frame_fault
.org 0x38BD
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1820      LDS16 RP0,[SP+2]
.org 0x38C0
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1821      STXI16 [RP3+0],RP0
.org 0x38C3
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1823      LDI16 RP0,g_sector_0
.org 0x38C7
    LDXI16 RP1,[RP3+0] ; ahn8_fs.c:1824      LDXI16 RP1,[RP3+0]
.org 0x38CA
    ADD16 RP0,RP1 ; ahn8_fs.c:1825      ADD16 RP0,RP1
.org 0x38CC
    LDX R0,[RP0] ; ahn8_fs.c:1826      LDX R0,[RP0]
.org 0x38CE
    LDI R1,0x00 ; ahn8_fs.c:1827      LDI R1,0
.org 0x38D1
    PUSH16 RP0 ; ahn8_fs.c:1828      PUSH16 RP0
.org 0x38D3
    LDI16 RP0,0x89C9 ; ahn8_fs.c:1829      LDI16 RP0,g_sector_0
.org 0x38D7
    PUSH16 RP0 ; ahn8_fs.c:1830      PUSH16 RP0
.org 0x38D9
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1831      LDXI16 RP0,[RP3+0]
.org 0x38DC
    INC16 RP0 ; ahn8_fs.c:1832      INC16 RP0
.org 0x38DE
    MOV16 RP1,RP0 ; ahn8_fs.c:1833      MOV16 RP1,RP0
.org 0x38E0
    POP16 RP0 ; ahn8_fs.c:1834      POP16 RP0
.org 0x38E2
    ADD16 RP0,RP1 ; ahn8_fs.c:1835      ADD16 RP0,RP1
.org 0x38E4
    LDX R0,[RP0] ; ahn8_fs.c:1836      LDX R0,[RP0]
.org 0x38E6
    LDI R1,0x00 ; ahn8_fs.c:1837      LDI R1,0
.org 0x38E9
    MOV R1,R0 ; ahn8_fs.c:1838      MOV R1,R0
.org 0x38EB
    LDI R0,0x00 ; ahn8_fs.c:1839      LDI R0,0
.org 0x38EE
    MOV16 RP1,RP0 ; ahn8_fs.c:1840      MOV16 RP1,RP0
.org 0x38F0
    POP16 RP0 ; ahn8_fs.c:1841      POP16 RP0
.org 0x38F2
    OR R0,R2 ; ahn8_fs.c:1842      OR R0,R2
.org 0x38F4
    OR R1,R3 ; ahn8_fs.c:1843      OR R1,R3
.org 0x38F6
    JR +4 ; ahn8_fs.c:1844      JR L_223
.org 0x38F8
    LDI16 RP0,0x0000 ; ahn8_fs.c:1846      LDI16 RP0,0
.org 0x38FC
    LDI16 RP1,0x000A ; ahn8_fs.c:1848      LDI16 RP1,10
.org 0x3900
    ADD16 RP3,RP1 ; ahn8_fs.c:1849      ADD16 RP3,RP1
.org 0x3902
    RET ; ahn8_fs.c:1850      RET
.org 0x3903
    LDI16 RP1,0x000A ; ahn8_fs.c:1854      LDI16 RP1,10
.org 0x3907
    SUB16 RP3,RP1 ; ahn8_fs.c:1855      SUB16 RP3,RP1
.org 0x3909
    LDI16 RP1,0xA000 ; ahn8_fs.c:1856      LDI16 RP1,0xA000
.org 0x390D
    CMP16 RP3,RP1 ; ahn8_fs.c:1857      CMP16 RP3,RP1
.org 0x390F
    BHS +3 ; ahn8_fs.c:1858      BHS +3
.org 0x3911
    JMP 0x43E7 ; ahn8_fs.c:1859      JMP __frame_fault
.org 0x3914
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1860      LDS16 RP0,[SP+4]
.org 0x3917
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1861      STXI16 [RP3+0],RP0
.org 0x391A
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1862      LDS16 RP0,[SP+2]
.org 0x391D
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1863      STXI16 [RP3+2],RP0
.org 0x3920
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1865      LDXI16 RP0,[RP3+0]
.org 0x3923
    PUSH16 RP0 ; ahn8_fs.c:1866      PUSH16 RP0
.org 0x3925
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1867      LDXI16 RP0,[RP3+2]
.org 0x3928
    PUSH16 RP0 ; ahn8_fs.c:1868      PUSH16 RP0
.org 0x392A
    CALL 0x38AC ; ahn8_fs.c:1869      CALL fn_word_at_56
.org 0x392D
    ADJSP +2 ; ahn8_fs.c:1870      ADJSP +2
.org 0x392F
    POP16 RP1 ; ahn8_fs.c:1871      POP16 RP1
.org 0x3931
    STX16 [RP1],RP0 ; ahn8_fs.c:1872      STX16 [RP1],RP0
.org 0x3933
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1873      LDXI16 RP0,[RP3+0]
.org 0x3936
    LDI16 RP1,0x0002 ; ahn8_fs.c:1874      LDI16 RP1,2
.org 0x393A
    ADD16 RP0,RP1 ; ahn8_fs.c:1875      ADD16 RP0,RP1
.org 0x393C
    PUSH16 RP0 ; ahn8_fs.c:1876      PUSH16 RP0
.org 0x393E
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1877      LDXI16 RP0,[RP3+2]
.org 0x3941
    INC16 RP0 ; ahn8_fs.c:1878      INC16 RP0
.org 0x3943
    INC16 RP0 ; ahn8_fs.c:1879      INC16 RP0
.org 0x3945
    PUSH16 RP0 ; ahn8_fs.c:1880      PUSH16 RP0
.org 0x3947
    CALL 0x38AC ; ahn8_fs.c:1881      CALL fn_word_at_56
.org 0x394A
    ADJSP +2 ; ahn8_fs.c:1882      ADJSP +2
.org 0x394C
    POP16 RP1 ; ahn8_fs.c:1883      POP16 RP1
.org 0x394E
    STX16 [RP1],RP0 ; ahn8_fs.c:1884      STX16 [RP1],RP0
.org 0x3950
    LDI16 RP0,0x0000 ; ahn8_fs.c:1886      LDI16 RP0,0
.org 0x3954
    LDI16 RP1,0x000A ; ahn8_fs.c:1888      LDI16 RP1,10
.org 0x3958
    ADD16 RP3,RP1 ; ahn8_fs.c:1889      ADD16 RP3,RP1
.org 0x395A
    RET ; ahn8_fs.c:1890      RET
.org 0x395B
    LDI16 RP1,0x0008 ; ahn8_fs.c:1894      LDI16 RP1,8
.org 0x395F
    SUB16 RP3,RP1 ; ahn8_fs.c:1895      SUB16 RP3,RP1
.org 0x3961
    LDI16 RP1,0xA000 ; ahn8_fs.c:1896      LDI16 RP1,0xA000
.org 0x3965
    CMP16 RP3,RP1 ; ahn8_fs.c:1897      CMP16 RP3,RP1
.org 0x3967
    BHS +3 ; ahn8_fs.c:1898      BHS +3
.org 0x3969
    JMP 0x43E7 ; ahn8_fs.c:1899      JMP __frame_fault
.org 0x396C
    LDS16 RP0,[SP+6] ; ahn8_fs.c:1900      LDS16 RP0,[SP+6]
.org 0x396F
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1901      STXI16 [RP3+0],RP0
.org 0x3972
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1902      LDS16 RP0,[SP+4]
.org 0x3975
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1903      STXI16 [RP3+2],RP0
.org 0x3978
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1904      LDS16 RP0,[SP+2]
.org 0x397B
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:1905      STXI16 [RP3+4],RP0
.org 0x397E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1907      LDXI16 RP0,[RP3+0]
.org 0x3981
    PUSH16 RP0 ; ahn8_fs.c:1908      PUSH16 RP0
.org 0x3983
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1909      LDXI16 RP0,[RP3+2]
.org 0x3986
    POP16 RP1 ; ahn8_fs.c:1910      POP16 RP1
.org 0x3988
    STX16 [RP1],RP0 ; ahn8_fs.c:1911      STX16 [RP1],RP0
.org 0x398A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1912      LDXI16 RP0,[RP3+0]
.org 0x398D
    LDI16 RP1,0x0002 ; ahn8_fs.c:1913      LDI16 RP1,2
.org 0x3991
    ADD16 RP0,RP1 ; ahn8_fs.c:1914      ADD16 RP0,RP1
.org 0x3993
    PUSH16 RP0 ; ahn8_fs.c:1915      PUSH16 RP0
.org 0x3995
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:1916      LDXI16 RP0,[RP3+4]
.org 0x3998
    POP16 RP1 ; ahn8_fs.c:1917      POP16 RP1
.org 0x399A
    STX16 [RP1],RP0 ; ahn8_fs.c:1918      STX16 [RP1],RP0
.org 0x399C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1920      LDI16 RP0,0
.org 0x39A0
    LDI16 RP1,0x0008 ; ahn8_fs.c:1922      LDI16 RP1,8
.org 0x39A4
    ADD16 RP3,RP1 ; ahn8_fs.c:1923      ADD16 RP3,RP1
.org 0x39A6
    RET ; ahn8_fs.c:1924      RET
.org 0x39A7
    LDI16 RP1,0x0008 ; ahn8_fs.c:1928      LDI16 RP1,8
.org 0x39AB
    SUB16 RP3,RP1 ; ahn8_fs.c:1929      SUB16 RP3,RP1
.org 0x39AD
    LDI16 RP1,0xA000 ; ahn8_fs.c:1930      LDI16 RP1,0xA000
.org 0x39B1
    CMP16 RP3,RP1 ; ahn8_fs.c:1931      CMP16 RP3,RP1
.org 0x39B3
    BHS +3 ; ahn8_fs.c:1932      BHS +3
.org 0x39B5
    JMP 0x43E7 ; ahn8_fs.c:1933      JMP __frame_fault
.org 0x39B8
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1934      LDS16 RP0,[SP+4]
.org 0x39BB
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1935      STXI16 [RP3+0],RP0
.org 0x39BE
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1936      LDS16 RP0,[SP+2]
.org 0x39C1
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1937      STXI16 [RP3+2],RP0
.org 0x39C4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1939      LDXI16 RP0,[RP3+0]
.org 0x39C7
    PUSH16 RP0 ; ahn8_fs.c:1940      PUSH16 RP0
.org 0x39C9
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1941      LDXI16 RP0,[RP3+2]
.org 0x39CC
    LDX16 RP0,[RP0] ; ahn8_fs.c:1942      LDX16 RP0,[RP0]
.org 0x39CE
    POP16 RP1 ; ahn8_fs.c:1943      POP16 RP1
.org 0x39D0
    STX16 [RP1],RP0 ; ahn8_fs.c:1944      STX16 [RP1],RP0
.org 0x39D2
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1945      LDXI16 RP0,[RP3+0]
.org 0x39D5
    LDI16 RP1,0x0002 ; ahn8_fs.c:1946      LDI16 RP1,2
.org 0x39D9
    ADD16 RP0,RP1 ; ahn8_fs.c:1947      ADD16 RP0,RP1
.org 0x39DB
    PUSH16 RP0 ; ahn8_fs.c:1948      PUSH16 RP0
.org 0x39DD
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1949      LDXI16 RP0,[RP3+2]
.org 0x39E0
    LDI16 RP1,0x0002 ; ahn8_fs.c:1950      LDI16 RP1,2
.org 0x39E4
    ADD16 RP0,RP1 ; ahn8_fs.c:1951      ADD16 RP0,RP1
.org 0x39E6
    LDX16 RP0,[RP0] ; ahn8_fs.c:1952      LDX16 RP0,[RP0]
.org 0x39E8
    POP16 RP1 ; ahn8_fs.c:1953      POP16 RP1
.org 0x39EA
    STX16 [RP1],RP0 ; ahn8_fs.c:1954      STX16 [RP1],RP0
.org 0x39EC
    LDI16 RP0,0x0000 ; ahn8_fs.c:1956      LDI16 RP0,0
.org 0x39F0
    LDI16 RP1,0x0008 ; ahn8_fs.c:1958      LDI16 RP1,8
.org 0x39F4
    ADD16 RP3,RP1 ; ahn8_fs.c:1959      ADD16 RP3,RP1
.org 0x39F6
    RET ; ahn8_fs.c:1960      RET
.org 0x39F7
    LDI16 RP1,0x0008 ; ahn8_fs.c:1964      LDI16 RP1,8
.org 0x39FB
    SUB16 RP3,RP1 ; ahn8_fs.c:1965      SUB16 RP3,RP1
.org 0x39FD
    LDI16 RP1,0xA000 ; ahn8_fs.c:1966      LDI16 RP1,0xA000
.org 0x3A01
    CMP16 RP3,RP1 ; ahn8_fs.c:1967      CMP16 RP3,RP1
.org 0x3A03
    BHS +3 ; ahn8_fs.c:1968      BHS +3
.org 0x3A05
    JMP 0x43E7 ; ahn8_fs.c:1969      JMP __frame_fault
.org 0x3A08
    LDS16 RP0,[SP+4] ; ahn8_fs.c:1970      LDS16 RP0,[SP+4]
.org 0x3A0B
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:1971      STXI16 [RP3+0],RP0
.org 0x3A0E
    LDS16 RP0,[SP+2] ; ahn8_fs.c:1972      LDS16 RP0,[SP+2]
.org 0x3A11
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:1973      STXI16 [RP3+2],RP0
.org 0x3A14
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1975      LDXI16 RP0,[RP3+0]
.org 0x3A17
    LDX16 RP0,[RP0] ; ahn8_fs.c:1976      LDX16 RP0,[RP0]
.org 0x3A19
    PUSH16 RP0 ; ahn8_fs.c:1977      PUSH16 RP0
.org 0x3A1B
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1978      LDXI16 RP0,[RP3+2]
.org 0x3A1E
    LDX16 RP0,[RP0] ; ahn8_fs.c:1979      LDX16 RP0,[RP0]
.org 0x3A20
    MOV16 RP1,RP0 ; ahn8_fs.c:1980      MOV16 RP1,RP0
.org 0x3A22
    POP16 RP0 ; ahn8_fs.c:1981      POP16 RP0
.org 0x3A24
    CMP16 RP0,RP1 ; ahn8_fs.c:1982      CMP16 RP0,RP1
.org 0x3A26
    BNE +52 ; ahn8_fs.c:1983      BNE L_238
.org 0x3A28
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:1985      LDXI16 RP0,[RP3+0]
.org 0x3A2B
    LDI16 RP1,0x0002 ; ahn8_fs.c:1986      LDI16 RP1,2
.org 0x3A2F
    ADD16 RP0,RP1 ; ahn8_fs.c:1987      ADD16 RP0,RP1
.org 0x3A31
    LDX16 RP0,[RP0] ; ahn8_fs.c:1988      LDX16 RP0,[RP0]
.org 0x3A33
    PUSH16 RP0 ; ahn8_fs.c:1989      PUSH16 RP0
.org 0x3A35
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:1990      LDXI16 RP0,[RP3+2]
.org 0x3A38
    LDI16 RP1,0x0002 ; ahn8_fs.c:1991      LDI16 RP1,2
.org 0x3A3C
    ADD16 RP0,RP1 ; ahn8_fs.c:1992      ADD16 RP0,RP1
.org 0x3A3E
    LDX16 RP0,[RP0] ; ahn8_fs.c:1993      LDX16 RP0,[RP0]
.org 0x3A40
    MOV16 RP1,RP0 ; ahn8_fs.c:1994      MOV16 RP1,RP0
.org 0x3A42
    POP16 RP0 ; ahn8_fs.c:1995      POP16 RP0
.org 0x3A44
    CMP16 RP0,RP1 ; ahn8_fs.c:1996      CMP16 RP0,RP1
.org 0x3A46
    LDI16 RP0,0x0001 ; ahn8_fs.c:1997      LDI16 RP0,1
.org 0x3A4A
    BEQ +4 ; ahn8_fs.c:1998      BEQ +4
.org 0x3A4C
    LDI16 RP0,0x0000 ; ahn8_fs.c:1999      LDI16 RP0,0
.org 0x3A50
    OR R0,R1 ; ahn8_fs.c:2000      OR R0,R1
.org 0x3A52
    LDI16 RP0,0x0000 ; ahn8_fs.c:2001      LDI16 RP0,0
.org 0x3A56
    BEQ +2 ; ahn8_fs.c:2002      BEQ +2
.org 0x3A58
    INC16 RP0 ; ahn8_fs.c:2003      INC16 RP0
.org 0x3A5A
    JR +4 ; ahn8_fs.c:2004      JR L_239
.org 0x3A5C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2006      LDI16 RP0,0
.org 0x3A60
    JR +4 ; ahn8_fs.c:2008      JR L_235
.org 0x3A62
    LDI16 RP0,0x0000 ; ahn8_fs.c:2010      LDI16 RP0,0
.org 0x3A66
    LDI16 RP1,0x0008 ; ahn8_fs.c:2012      LDI16 RP1,8
.org 0x3A6A
    ADD16 RP3,RP1 ; ahn8_fs.c:2013      ADD16 RP3,RP1
.org 0x3A6C
    RET ; ahn8_fs.c:2014      RET
.org 0x3A6D
    LDI16 RP1,0x0008 ; ahn8_fs.c:2018      LDI16 RP1,8
.org 0x3A71
    SUB16 RP3,RP1 ; ahn8_fs.c:2019      SUB16 RP3,RP1
.org 0x3A73
    LDI16 RP1,0xA000 ; ahn8_fs.c:2020      LDI16 RP1,0xA000
.org 0x3A77
    CMP16 RP3,RP1 ; ahn8_fs.c:2021      CMP16 RP3,RP1
.org 0x3A79
    BHS +3 ; ahn8_fs.c:2022      BHS +3
.org 0x3A7B
    JMP 0x43E7 ; ahn8_fs.c:2023      JMP __frame_fault
.org 0x3A7E
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2024      LDS16 RP0,[SP+4]
.org 0x3A81
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2025      STXI16 [RP3+0],RP0
.org 0x3A84
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2026      LDS16 RP0,[SP+2]
.org 0x3A87
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2027      STXI16 [RP3+2],RP0
.org 0x3A8A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2030      LDXI16 RP0,[RP3+0]
.org 0x3A8D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2031      LDI16 RP1,2
.org 0x3A91
    ADD16 RP0,RP1 ; ahn8_fs.c:2032      ADD16 RP0,RP1
.org 0x3A93
    LDX16 RP0,[RP0] ; ahn8_fs.c:2033      LDX16 RP0,[RP0]
.org 0x3A95
    PUSH16 RP0 ; ahn8_fs.c:2034      PUSH16 RP0
.org 0x3A97
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2035      LDXI16 RP0,[RP3+2]
.org 0x3A9A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2036      LDI16 RP1,2
.org 0x3A9E
    ADD16 RP0,RP1 ; ahn8_fs.c:2037      ADD16 RP0,RP1
.org 0x3AA0
    LDX16 RP0,[RP0] ; ahn8_fs.c:2038      LDX16 RP0,[RP0]
.org 0x3AA2
    MOV16 RP1,RP0 ; ahn8_fs.c:2039      MOV16 RP1,RP0
.org 0x3AA4
    POP16 RP0 ; ahn8_fs.c:2040      POP16 RP0
.org 0x3AA6
    CMP16 RP0,RP1 ; ahn8_fs.c:2041      CMP16 RP0,RP1
.org 0x3AA8
    BEQ +42 ; ahn8_fs.c:2042      BEQ L_243
.org 0x3AAA
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2044      LDXI16 RP0,[RP3+0]
.org 0x3AAD
    LDI16 RP1,0x0002 ; ahn8_fs.c:2045      LDI16 RP1,2
.org 0x3AB1
    ADD16 RP0,RP1 ; ahn8_fs.c:2046      ADD16 RP0,RP1
.org 0x3AB3
    LDX16 RP0,[RP0] ; ahn8_fs.c:2047      LDX16 RP0,[RP0]
.org 0x3AB5
    PUSH16 RP0 ; ahn8_fs.c:2048      PUSH16 RP0
.org 0x3AB7
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2049      LDXI16 RP0,[RP3+2]
.org 0x3ABA
    LDI16 RP1,0x0002 ; ahn8_fs.c:2050      LDI16 RP1,2
.org 0x3ABE
    ADD16 RP0,RP1 ; ahn8_fs.c:2051      ADD16 RP0,RP1
.org 0x3AC0
    LDX16 RP0,[RP0] ; ahn8_fs.c:2052      LDX16 RP0,[RP0]
.org 0x3AC2
    MOV16 RP1,RP0 ; ahn8_fs.c:2053      MOV16 RP1,RP0
.org 0x3AC4
    POP16 RP0 ; ahn8_fs.c:2054      POP16 RP0
.org 0x3AC6
    CMP16 RP0,RP1 ; ahn8_fs.c:2055      CMP16 RP0,RP1
.org 0x3AC8
    LDI16 RP0,0x0001 ; ahn8_fs.c:2056      LDI16 RP0,1
.org 0x3ACC
    BLO +4 ; ahn8_fs.c:2057      BLO +4
.org 0x3ACE
    LDI16 RP0,0x0000 ; ahn8_fs.c:2058      LDI16 RP0,0
.org 0x3AD2
    JR +34 ; ahn8_fs.c:2059      JR L_240
.org 0x3AD4
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2062      LDXI16 RP0,[RP3+0]
.org 0x3AD7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2063      LDX16 RP0,[RP0]
.org 0x3AD9
    PUSH16 RP0 ; ahn8_fs.c:2064      PUSH16 RP0
.org 0x3ADB
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2065      LDXI16 RP0,[RP3+2]
.org 0x3ADE
    LDX16 RP0,[RP0] ; ahn8_fs.c:2066      LDX16 RP0,[RP0]
.org 0x3AE0
    MOV16 RP1,RP0 ; ahn8_fs.c:2067      MOV16 RP1,RP0
.org 0x3AE2
    POP16 RP0 ; ahn8_fs.c:2068      POP16 RP0
.org 0x3AE4
    CMP16 RP0,RP1 ; ahn8_fs.c:2069      CMP16 RP0,RP1
.org 0x3AE6
    LDI16 RP0,0x0001 ; ahn8_fs.c:2070      LDI16 RP0,1
.org 0x3AEA
    BLO +4 ; ahn8_fs.c:2071      BLO +4
.org 0x3AEC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2072      LDI16 RP0,0
.org 0x3AF0
    JR +4 ; ahn8_fs.c:2073      JR L_240
.org 0x3AF2
    LDI16 RP0,0x0000 ; ahn8_fs.c:2075      LDI16 RP0,0
.org 0x3AF6
    LDI16 RP1,0x0008 ; ahn8_fs.c:2077      LDI16 RP1,8
.org 0x3AFA
    ADD16 RP3,RP1 ; ahn8_fs.c:2078      ADD16 RP3,RP1
.org 0x3AFC
    RET ; ahn8_fs.c:2079      RET
.org 0x3AFD
    LDI16 RP1,0x000E ; ahn8_fs.c:2083      LDI16 RP1,14
.org 0x3B01
    SUB16 RP3,RP1 ; ahn8_fs.c:2084      SUB16 RP3,RP1
.org 0x3B03
    LDI16 RP1,0xA000 ; ahn8_fs.c:2085      LDI16 RP1,0xA000
.org 0x3B07
    CMP16 RP3,RP1 ; ahn8_fs.c:2086      CMP16 RP3,RP1
.org 0x3B09
    BHS +3 ; ahn8_fs.c:2087      BHS +3
.org 0x3B0B
    JMP 0x43E7 ; ahn8_fs.c:2088      JMP __frame_fault
.org 0x3B0E
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2089      LDS16 RP0,[SP+6]
.org 0x3B11
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2090      STXI16 [RP3+0],RP0
.org 0x3B14
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2091      LDS16 RP0,[SP+4]
.org 0x3B17
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2092      STXI16 [RP3+2],RP0
.org 0x3B1A
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2093      LDS16 RP0,[SP+2]
.org 0x3B1D
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2094      STXI16 [RP3+4],RP0
.org 0x3B20
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2101      LDXI16 RP0,[RP3+2]
.org 0x3B23
    LDX16 RP0,[RP0] ; ahn8_fs.c:2102      LDX16 RP0,[RP0]
.org 0x3B25
    PUSH16 RP0 ; ahn8_fs.c:2103      PUSH16 RP0
.org 0x3B27
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2104      LDXI16 RP0,[RP3+4]
.org 0x3B2A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2105      LDX16 RP0,[RP0]
.org 0x3B2C
    MOV16 RP1,RP0 ; ahn8_fs.c:2106      MOV16 RP1,RP0
.org 0x3B2E
    POP16 RP0 ; ahn8_fs.c:2107      POP16 RP0
.org 0x3B30
    ADD16 RP0,RP1 ; ahn8_fs.c:2108      ADD16 RP0,RP1
.org 0x3B32
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2109      STXI16 [RP3+6],RP0
.org 0x3B35
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2110      LDXI16 RP0,[RP3+6]
.org 0x3B38
    PUSH16 RP0 ; ahn8_fs.c:2111      PUSH16 RP0
.org 0x3B3A
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2112      LDXI16 RP0,[RP3+2]
.org 0x3B3D
    LDX16 RP0,[RP0] ; ahn8_fs.c:2113      LDX16 RP0,[RP0]
.org 0x3B3F
    MOV16 RP1,RP0 ; ahn8_fs.c:2114      MOV16 RP1,RP0
.org 0x3B41
    POP16 RP0 ; ahn8_fs.c:2115      POP16 RP0
.org 0x3B43
    CMP16 RP0,RP1 ; ahn8_fs.c:2116      CMP16 RP0,RP1
.org 0x3B45
    LDI16 RP0,0x0001 ; ahn8_fs.c:2117      LDI16 RP0,1
.org 0x3B49
    BLO +4 ; ahn8_fs.c:2118      BLO +4
.org 0x3B4B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2119      LDI16 RP0,0
.org 0x3B4F
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2120      STXI16 [RP3+10],RP0
.org 0x3B52
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2121      LDXI16 RP0,[RP3+2]
.org 0x3B55
    LDI16 RP1,0x0002 ; ahn8_fs.c:2122      LDI16 RP1,2
.org 0x3B59
    ADD16 RP0,RP1 ; ahn8_fs.c:2123      ADD16 RP0,RP1
.org 0x3B5B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2124      LDX16 RP0,[RP0]
.org 0x3B5D
    PUSH16 RP0 ; ahn8_fs.c:2125      PUSH16 RP0
.org 0x3B5F
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2126      LDXI16 RP0,[RP3+4]
.org 0x3B62
    LDI16 RP1,0x0002 ; ahn8_fs.c:2127      LDI16 RP1,2
.org 0x3B66
    ADD16 RP0,RP1 ; ahn8_fs.c:2128      ADD16 RP0,RP1
.org 0x3B68
    LDX16 RP0,[RP0] ; ahn8_fs.c:2129      LDX16 RP0,[RP0]
.org 0x3B6A
    MOV16 RP1,RP0 ; ahn8_fs.c:2130      MOV16 RP1,RP0
.org 0x3B6C
    POP16 RP0 ; ahn8_fs.c:2131      POP16 RP0
.org 0x3B6E
    ADD16 RP0,RP1 ; ahn8_fs.c:2132      ADD16 RP0,RP1
.org 0x3B70
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2133      STXI16 [RP3+8],RP0
.org 0x3B73
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2134      LDXI16 RP0,[RP3+8]
.org 0x3B76
    PUSH16 RP0 ; ahn8_fs.c:2135      PUSH16 RP0
.org 0x3B78
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2136      LDXI16 RP0,[RP3+2]
.org 0x3B7B
    LDI16 RP1,0x0002 ; ahn8_fs.c:2137      LDI16 RP1,2
.org 0x3B7F
    ADD16 RP0,RP1 ; ahn8_fs.c:2138      ADD16 RP0,RP1
.org 0x3B81
    LDX16 RP0,[RP0] ; ahn8_fs.c:2139      LDX16 RP0,[RP0]
.org 0x3B83
    MOV16 RP1,RP0 ; ahn8_fs.c:2140      MOV16 RP1,RP0
.org 0x3B85
    POP16 RP0 ; ahn8_fs.c:2141      POP16 RP0
.org 0x3B87
    CMP16 RP0,RP1 ; ahn8_fs.c:2142      CMP16 RP0,RP1
.org 0x3B89
    LDI16 RP0,0x0001 ; ahn8_fs.c:2143      LDI16 RP0,1
.org 0x3B8D
    BLO +4 ; ahn8_fs.c:2144      BLO +4
.org 0x3B8F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2145      LDI16 RP0,0
.org 0x3B93
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2146      STXI16 [RP3+12],RP0
.org 0x3B96
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2148      LDXI16 RP0,[RP3+10]
.org 0x3B99
    OR R0,R1 ; ahn8_fs.c:2149      OR R0,R1
.org 0x3B9B
    BEQ +31 ; ahn8_fs.c:2150      BEQ L_254
.org 0x3B9D
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2152      LDXI16 RP0,[RP3+8]
.org 0x3BA0
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2153      LDI16 RP1,0xFFFF
.org 0x3BA4
    CMP16 RP0,RP1 ; ahn8_fs.c:2154      CMP16 RP0,RP1
.org 0x3BA6
    LDI16 RP0,0x0001 ; ahn8_fs.c:2155      LDI16 RP0,1
.org 0x3BAA
    BEQ +4 ; ahn8_fs.c:2156      BEQ +4
.org 0x3BAC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2157      LDI16 RP0,0
.org 0x3BB0
    OR R0,R1 ; ahn8_fs.c:2158      OR R0,R1
.org 0x3BB2
    LDI16 RP0,0x0000 ; ahn8_fs.c:2159      LDI16 RP0,0
.org 0x3BB6
    BEQ +2 ; ahn8_fs.c:2160      BEQ +2
.org 0x3BB8
    INC16 RP0 ; ahn8_fs.c:2161      INC16 RP0
.org 0x3BBA
    JR +4 ; ahn8_fs.c:2162      JR L_255
.org 0x3BBC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2164      LDI16 RP0,0
.org 0x3BC0
    OR R0,R1 ; ahn8_fs.c:2166      OR R0,R1
.org 0x3BC2
    BEQ +7 ; ahn8_fs.c:2167      BEQ L_252
.org 0x3BC4
    LDI16 RP0,0x0001 ; ahn8_fs.c:2169      LDI16 RP0,0x0001
.org 0x3BC8
    STXI16 [RP3+12],RP0 ; ahn8_fs.c:2170      STXI16 [RP3+12],RP0
.org 0x3BCB
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2173      LDXI16 RP0,[RP3+0]
.org 0x3BCE
    PUSH16 RP0 ; ahn8_fs.c:2174      PUSH16 RP0
.org 0x3BD0
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2175      LDXI16 RP0,[RP3+6]
.org 0x3BD3
    POP16 RP1 ; ahn8_fs.c:2176      POP16 RP1
.org 0x3BD5
    STX16 [RP1],RP0 ; ahn8_fs.c:2177      STX16 [RP1],RP0
.org 0x3BD7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2178      LDXI16 RP0,[RP3+0]
.org 0x3BDA
    LDI16 RP1,0x0002 ; ahn8_fs.c:2179      LDI16 RP1,2
.org 0x3BDE
    ADD16 RP0,RP1 ; ahn8_fs.c:2180      ADD16 RP0,RP1
.org 0x3BE0
    PUSH16 RP0 ; ahn8_fs.c:2181      PUSH16 RP0
.org 0x3BE2
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2182      LDXI16 RP0,[RP3+8]
.org 0x3BE5
    LDXI16 RP1,[RP3+10] ; ahn8_fs.c:2183      LDXI16 RP1,[RP3+10]
.org 0x3BE8
    ADD16 RP0,RP1 ; ahn8_fs.c:2184      ADD16 RP0,RP1
.org 0x3BEA
    POP16 RP1 ; ahn8_fs.c:2185      POP16 RP1
.org 0x3BEC
    STX16 [RP1],RP0 ; ahn8_fs.c:2186      STX16 [RP1],RP0
.org 0x3BEE
    LDXI16 RP0,[RP3+12] ; ahn8_fs.c:2187      LDXI16 RP0,[RP3+12]
.org 0x3BF1
    JR +4 ; ahn8_fs.c:2188      JR L_245
.org 0x3BF3
    LDI16 RP0,0x0000 ; ahn8_fs.c:2190      LDI16 RP0,0
.org 0x3BF7
    LDI16 RP1,0x000E ; ahn8_fs.c:2192      LDI16 RP1,14
.org 0x3BFB
    ADD16 RP3,RP1 ; ahn8_fs.c:2193      ADD16 RP3,RP1
.org 0x3BFD
    RET ; ahn8_fs.c:2194      RET
.org 0x3BFE
    LDI16 RP1,0x0008 ; ahn8_fs.c:2198      LDI16 RP1,8
.org 0x3C02
    SUB16 RP3,RP1 ; ahn8_fs.c:2199      SUB16 RP3,RP1
.org 0x3C04
    LDI16 RP1,0xA000 ; ahn8_fs.c:2200      LDI16 RP1,0xA000
.org 0x3C08
    CMP16 RP3,RP1 ; ahn8_fs.c:2201      CMP16 RP3,RP1
.org 0x3C0A
    BHS +3 ; ahn8_fs.c:2202      BHS +3
.org 0x3C0C
    JMP 0x43E7 ; ahn8_fs.c:2203      JMP __frame_fault
.org 0x3C0F
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2204      LDS16 RP0,[SP+4]
.org 0x3C12
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2205      STXI16 [RP3+0],RP0
.org 0x3C15
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2206      LDS16 RP0,[SP+2]
.org 0x3C18
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2207      STXI16 [RP3+2],RP0
.org 0x3C1B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2210      LDXI16 RP0,[RP3+0]
.org 0x3C1E
    LDX16 RP0,[RP0] ; ahn8_fs.c:2211      LDX16 RP0,[RP0]
.org 0x3C20
    LDXI16 RP1,[RP3+2] ; ahn8_fs.c:2212      LDXI16 RP1,[RP3+2]
.org 0x3C23
    ADD16 RP0,RP1 ; ahn8_fs.c:2213      ADD16 RP0,RP1
.org 0x3C25
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2214      STXI16 [RP3+4],RP0
.org 0x3C28
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2217      LDXI16 RP0,[RP3+4]
.org 0x3C2B
    PUSH16 RP0 ; ahn8_fs.c:2218      PUSH16 RP0
.org 0x3C2D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2219      LDXI16 RP0,[RP3+0]
.org 0x3C30
    LDX16 RP0,[RP0] ; ahn8_fs.c:2220      LDX16 RP0,[RP0]
.org 0x3C32
    MOV16 RP1,RP0 ; ahn8_fs.c:2221      MOV16 RP1,RP0
.org 0x3C34
    POP16 RP0 ; ahn8_fs.c:2222      POP16 RP0
.org 0x3C36
    CMP16 RP0,RP1 ; ahn8_fs.c:2223      CMP16 RP0,RP1
.org 0x3C38
    BHS +53 ; ahn8_fs.c:2224      BHS L_260
.org 0x3C3A
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2226      LDXI16 RP0,[RP3+0]
.org 0x3C3D
    LDI16 RP1,0x0002 ; ahn8_fs.c:2227      LDI16 RP1,2
.org 0x3C41
    ADD16 RP0,RP1 ; ahn8_fs.c:2228      ADD16 RP0,RP1
.org 0x3C43
    LDX16 RP0,[RP0] ; ahn8_fs.c:2229      LDX16 RP0,[RP0]
.org 0x3C45
    LDI16 RP1,0xFFFF ; ahn8_fs.c:2230      LDI16 RP1,0xFFFF
.org 0x3C49
    CMP16 RP0,RP1 ; ahn8_fs.c:2231      CMP16 RP0,RP1
.org 0x3C4B
    BNE +6 ; ahn8_fs.c:2232      BNE L_263
.org 0x3C4D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2234      LDI16 RP0,0x0001
.org 0x3C51
    JR +50 ; ahn8_fs.c:2235      JR L_256
.org 0x3C53
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2237      LDXI16 RP0,[RP3+0]
.org 0x3C56
    LDI16 RP1,0x0002 ; ahn8_fs.c:2238      LDI16 RP1,2
.org 0x3C5A
    ADD16 RP0,RP1 ; ahn8_fs.c:2239      ADD16 RP0,RP1
.org 0x3C5C
    PUSH16 RP0 ; ahn8_fs.c:2240      PUSH16 RP0
.org 0x3C5E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2241      LDXI16 RP0,[RP3+0]
.org 0x3C61
    LDI16 RP1,0x0002 ; ahn8_fs.c:2242      LDI16 RP1,2
.org 0x3C65
    ADD16 RP0,RP1 ; ahn8_fs.c:2243      ADD16 RP0,RP1
.org 0x3C67
    LDX16 RP0,[RP0] ; ahn8_fs.c:2244      LDX16 RP0,[RP0]
.org 0x3C69
    INC16 RP0 ; ahn8_fs.c:2245      INC16 RP0
.org 0x3C6B
    POP16 RP1 ; ahn8_fs.c:2246      POP16 RP1
.org 0x3C6D
    STX16 [RP1],RP0 ; ahn8_fs.c:2247      STX16 [RP1],RP0
.org 0x3C6F
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2251      LDXI16 RP0,[RP3+0]
.org 0x3C72
    PUSH16 RP0 ; ahn8_fs.c:2252      PUSH16 RP0
.org 0x3C74
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2253      LDXI16 RP0,[RP3+4]
.org 0x3C77
    POP16 RP1 ; ahn8_fs.c:2254      POP16 RP1
.org 0x3C79
    STX16 [RP1],RP0 ; ahn8_fs.c:2255      STX16 [RP1],RP0
.org 0x3C7B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2256      LDI16 RP0,0x0000
.org 0x3C7F
    JR +4 ; ahn8_fs.c:2257      JR L_256
.org 0x3C81
    LDI16 RP0,0x0000 ; ahn8_fs.c:2259      LDI16 RP0,0
.org 0x3C85
    LDI16 RP1,0x0008 ; ahn8_fs.c:2261      LDI16 RP1,8
.org 0x3C89
    ADD16 RP3,RP1 ; ahn8_fs.c:2262      ADD16 RP3,RP1
.org 0x3C8B
    RET ; ahn8_fs.c:2263      RET
.org 0x3C8C
    LDI16 RP1,0x000C ; ahn8_fs.c:2267      LDI16 RP1,12
.org 0x3C90
    SUB16 RP3,RP1 ; ahn8_fs.c:2268      SUB16 RP3,RP1
.org 0x3C92
    LDI16 RP1,0xA000 ; ahn8_fs.c:2269      LDI16 RP1,0xA000
.org 0x3C96
    CMP16 RP3,RP1 ; ahn8_fs.c:2270      CMP16 RP3,RP1
.org 0x3C98
    BHS +3 ; ahn8_fs.c:2271      BHS +3
.org 0x3C9A
    JMP 0x43E7 ; ahn8_fs.c:2272      JMP __frame_fault
.org 0x3C9D
    LDS16 RP0,[SP+6] ; ahn8_fs.c:2273      LDS16 RP0,[SP+6]
.org 0x3CA0
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2274      STXI16 [RP3+0],RP0
.org 0x3CA3
    LDS16 RP0,[SP+4] ; ahn8_fs.c:2275      LDS16 RP0,[SP+4]
.org 0x3CA6
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2276      STXI16 [RP3+2],RP0
.org 0x3CA9
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2277      LDS16 RP0,[SP+2]
.org 0x3CAC
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:2278      STXI16 [RP3+4],RP0
.org 0x3CAF
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2281      LDXI16 RP0,[RP3+2]
.org 0x3CB2
    LDX16 RP0,[RP0] ; ahn8_fs.c:2282      LDX16 RP0,[RP0]
.org 0x3CB4
    PUSH16 RP0 ; ahn8_fs.c:2283      PUSH16 RP0
.org 0x3CB6
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2284      LDXI16 RP0,[RP3+4]
.org 0x3CB9
    LDX16 RP0,[RP0] ; ahn8_fs.c:2285      LDX16 RP0,[RP0]
.org 0x3CBB
    MOV16 RP1,RP0 ; ahn8_fs.c:2286      MOV16 RP1,RP0
.org 0x3CBD
    POP16 RP0 ; ahn8_fs.c:2287      POP16 RP0
.org 0x3CBF
    SUB16 RP0,RP1 ; ahn8_fs.c:2288      SUB16 RP0,RP1
.org 0x3CC1
    STXI16 [RP3+6],RP0 ; ahn8_fs.c:2289      STXI16 [RP3+6],RP0
.org 0x3CC4
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2291      LDXI16 RP0,[RP3+2]
.org 0x3CC7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2292      LDX16 RP0,[RP0]
.org 0x3CC9
    PUSH16 RP0 ; ahn8_fs.c:2293      PUSH16 RP0
.org 0x3CCB
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2294      LDXI16 RP0,[RP3+4]
.org 0x3CCE
    LDX16 RP0,[RP0] ; ahn8_fs.c:2295      LDX16 RP0,[RP0]
.org 0x3CD0
    MOV16 RP1,RP0 ; ahn8_fs.c:2296      MOV16 RP1,RP0
.org 0x3CD2
    POP16 RP0 ; ahn8_fs.c:2297      POP16 RP0
.org 0x3CD4
    CMP16 RP0,RP1 ; ahn8_fs.c:2298      CMP16 RP0,RP1
.org 0x3CD6
    LDI16 RP0,0x0001 ; ahn8_fs.c:2299      LDI16 RP0,1
.org 0x3CDA
    BLO +4 ; ahn8_fs.c:2300      BLO +4
.org 0x3CDC
    LDI16 RP0,0x0000 ; ahn8_fs.c:2301      LDI16 RP0,0
.org 0x3CE0
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2302      STXI16 [RP3+8],RP0
.org 0x3CE3
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2304      LDXI16 RP0,[RP3+2]
.org 0x3CE6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2305      LDI16 RP1,2
.org 0x3CEA
    ADD16 RP0,RP1 ; ahn8_fs.c:2306      ADD16 RP0,RP1
.org 0x3CEC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2307      LDX16 RP0,[RP0]
.org 0x3CEE
    PUSH16 RP0 ; ahn8_fs.c:2308      PUSH16 RP0
.org 0x3CF0
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:2309      LDXI16 RP0,[RP3+4]
.org 0x3CF3
    LDI16 RP1,0x0002 ; ahn8_fs.c:2310      LDI16 RP1,2
.org 0x3CF7
    ADD16 RP0,RP1 ; ahn8_fs.c:2311      ADD16 RP0,RP1
.org 0x3CF9
    LDX16 RP0,[RP0] ; ahn8_fs.c:2312      LDX16 RP0,[RP0]
.org 0x3CFB
    MOV16 RP1,RP0 ; ahn8_fs.c:2313      MOV16 RP1,RP0
.org 0x3CFD
    POP16 RP0 ; ahn8_fs.c:2314      POP16 RP0
.org 0x3CFF
    SUB16 RP0,RP1 ; ahn8_fs.c:2315      SUB16 RP0,RP1
.org 0x3D01
    LDXI16 RP1,[RP3+8] ; ahn8_fs.c:2316      LDXI16 RP1,[RP3+8]
.org 0x3D04
    SUB16 RP0,RP1 ; ahn8_fs.c:2317      SUB16 RP0,RP1
.org 0x3D06
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2318      STXI16 [RP3+10],RP0
.org 0x3D09
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2321      LDXI16 RP0,[RP3+0]
.org 0x3D0C
    PUSH16 RP0 ; ahn8_fs.c:2322      PUSH16 RP0
.org 0x3D0E
    LDXI16 RP0,[RP3+6] ; ahn8_fs.c:2323      LDXI16 RP0,[RP3+6]
.org 0x3D11
    POP16 RP1 ; ahn8_fs.c:2324      POP16 RP1
.org 0x3D13
    STX16 [RP1],RP0 ; ahn8_fs.c:2325      STX16 [RP1],RP0
.org 0x3D15
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2326      LDXI16 RP0,[RP3+0]
.org 0x3D18
    LDI16 RP1,0x0002 ; ahn8_fs.c:2327      LDI16 RP1,2
.org 0x3D1C
    ADD16 RP0,RP1 ; ahn8_fs.c:2328      ADD16 RP0,RP1
.org 0x3D1E
    PUSH16 RP0 ; ahn8_fs.c:2329      PUSH16 RP0
.org 0x3D20
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2330      LDXI16 RP0,[RP3+10]
.org 0x3D23
    POP16 RP1 ; ahn8_fs.c:2331      POP16 RP1
.org 0x3D25
    STX16 [RP1],RP0 ; ahn8_fs.c:2332      STX16 [RP1],RP0
.org 0x3D27
    LDI16 RP0,0x0000 ; ahn8_fs.c:2334      LDI16 RP0,0
.org 0x3D2B
    LDI16 RP1,0x000C ; ahn8_fs.c:2336      LDI16 RP1,12
.org 0x3D2F
    ADD16 RP3,RP1 ; ahn8_fs.c:2337      ADD16 RP3,RP1
.org 0x3D31
    RET ; ahn8_fs.c:2338      RET
.org 0x3D32
    LDI16 RP1,0x000A ; ahn8_fs.c:2342      LDI16 RP1,10
.org 0x3D36
    SUB16 RP3,RP1 ; ahn8_fs.c:2343      SUB16 RP3,RP1
.org 0x3D38
    LDI16 RP1,0xA000 ; ahn8_fs.c:2344      LDI16 RP1,0xA000
.org 0x3D3C
    CMP16 RP3,RP1 ; ahn8_fs.c:2345      CMP16 RP3,RP1
.org 0x3D3E
    BHS +3 ; ahn8_fs.c:2346      BHS +3
.org 0x3D40
    JMP 0x43E7 ; ahn8_fs.c:2347      JMP __frame_fault
.org 0x3D43
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2348      LDS16 RP0,[SP+2]
.org 0x3D46
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2349      STXI16 [RP3+0],RP0
.org 0x3D49
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2351      LDXI16 RP0,[RP3+0]
.org 0x3D4C
    PUSH16 RP0 ; ahn8_fs.c:2352      PUSH16 RP0
.org 0x3D4E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2353      LDXI16 RP0,[RP3+0]
.org 0x3D51
    LDX16 RP0,[RP0] ; ahn8_fs.c:2354      LDX16 RP0,[RP0]
.org 0x3D53
    SHR R1 ; ahn8_fs.c:2355      SHR R1
.org 0x3D55
    RCR R0 ; ahn8_fs.c:2356      RCR R0
.org 0x3D57
    PUSH16 RP0 ; ahn8_fs.c:2357      PUSH16 RP0
.org 0x3D59
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2358      LDXI16 RP0,[RP3+0]
.org 0x3D5C
    LDI16 RP1,0x0002 ; ahn8_fs.c:2359      LDI16 RP1,2
.org 0x3D60
    ADD16 RP0,RP1 ; ahn8_fs.c:2360      ADD16 RP0,RP1
.org 0x3D62
    LDX16 RP0,[RP0] ; ahn8_fs.c:2361      LDX16 RP0,[RP0]
.org 0x3D64
    MOV R1,R0 ; ahn8_fs.c:2362      MOV R1,R0
.org 0x3D66
    LDI R0,0x00 ; ahn8_fs.c:2363      LDI R0,0
.org 0x3D69
    LDI R2,0x07 ; ahn8_fs.c:2364      LDI R2,7
.org 0x3D6C
    SHL R0 ; ahn8_fs.c:2366      SHL R0
.org 0x3D6E
    RCL R1 ; ahn8_fs.c:2367      RCL R1
.org 0x3D70
    DEC R2 ; ahn8_fs.c:2368      DEC R2
.org 0x3D72
    BNE -8 ; ahn8_fs.c:2369      BNE L_274
.org 0x3D74
    MOV16 RP1,RP0 ; ahn8_fs.c:2370      MOV16 RP1,RP0
.org 0x3D76
    POP16 RP0 ; ahn8_fs.c:2371      POP16 RP0
.org 0x3D78
    OR R0,R2 ; ahn8_fs.c:2372      OR R0,R2
.org 0x3D7A
    OR R1,R3 ; ahn8_fs.c:2373      OR R1,R3
.org 0x3D7C
    POP16 RP1 ; ahn8_fs.c:2374      POP16 RP1
.org 0x3D7E
    STX16 [RP1],RP0 ; ahn8_fs.c:2375      STX16 [RP1],RP0
.org 0x3D80
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2376      LDXI16 RP0,[RP3+0]
.org 0x3D83
    LDI16 RP1,0x0002 ; ahn8_fs.c:2377      LDI16 RP1,2
.org 0x3D87
    ADD16 RP0,RP1 ; ahn8_fs.c:2378      ADD16 RP0,RP1
.org 0x3D89
    PUSH16 RP0 ; ahn8_fs.c:2379      PUSH16 RP0
.org 0x3D8B
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2380      LDXI16 RP0,[RP3+0]
.org 0x3D8E
    LDI16 RP1,0x0002 ; ahn8_fs.c:2381      LDI16 RP1,2
.org 0x3D92
    ADD16 RP0,RP1 ; ahn8_fs.c:2382      ADD16 RP0,RP1
.org 0x3D94
    LDX16 RP0,[RP0] ; ahn8_fs.c:2383      LDX16 RP0,[RP0]
.org 0x3D96
    SHR R1 ; ahn8_fs.c:2384      SHR R1
.org 0x3D98
    RCR R0 ; ahn8_fs.c:2385      RCR R0
.org 0x3D9A
    POP16 RP1 ; ahn8_fs.c:2386      POP16 RP1
.org 0x3D9C
    STX16 [RP1],RP0 ; ahn8_fs.c:2387      STX16 [RP1],RP0
.org 0x3D9E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2389      LDI16 RP0,0
.org 0x3DA2
    LDI16 RP1,0x000A ; ahn8_fs.c:2391      LDI16 RP1,10
.org 0x3DA6
    ADD16 RP3,RP1 ; ahn8_fs.c:2392      ADD16 RP3,RP1
.org 0x3DA8
    RET ; ahn8_fs.c:2393      RET
.org 0x3DA9
    LDI16 RP1,0x000A ; ahn8_fs.c:2397      LDI16 RP1,10
.org 0x3DAD
    SUB16 RP3,RP1 ; ahn8_fs.c:2398      SUB16 RP3,RP1
.org 0x3DAF
    LDI16 RP1,0xA000 ; ahn8_fs.c:2399      LDI16 RP1,0xA000
.org 0x3DB3
    CMP16 RP3,RP1 ; ahn8_fs.c:2400      CMP16 RP3,RP1
.org 0x3DB5
    BHS +3 ; ahn8_fs.c:2401      BHS +3
.org 0x3DB7
    JMP 0x43E7 ; ahn8_fs.c:2402      JMP __frame_fault
.org 0x3DBA
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2403      LDS16 RP0,[SP+2]
.org 0x3DBD
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2404      STXI16 [RP3+0],RP0
.org 0x3DC0
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2407      LDXI16 RP0,[RP3+0]
.org 0x3DC3
    LDI16 RP1,0x0002 ; ahn8_fs.c:2408      LDI16 RP1,2
.org 0x3DC7
    ADD16 RP0,RP1 ; ahn8_fs.c:2409      ADD16 RP0,RP1
.org 0x3DC9
    LDX16 RP0,[RP0] ; ahn8_fs.c:2410      LDX16 RP0,[RP0]
.org 0x3DCB
    LDI R0,0x00 ; ahn8_fs.c:2411      LDI R0,0
.org 0x3DCE
    ANDI R1,0x80 ; ahn8_fs.c:2412      ANDI R1,128
.org 0x3DD1
    OR R0,R1 ; ahn8_fs.c:2413      OR R0,R1
.org 0x3DD3
    BEQ +6 ; ahn8_fs.c:2414      BEQ L_278
.org 0x3DD5
    LDI16 RP0,0x0001 ; ahn8_fs.c:2416      LDI16 RP0,0x0001
.org 0x3DD9
    JR +89 ; ahn8_fs.c:2417      JR L_275
.org 0x3DDB
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2420      LDXI16 RP0,[RP3+0]
.org 0x3DDE
    LDI16 RP1,0x0002 ; ahn8_fs.c:2421      LDI16 RP1,2
.org 0x3DE2
    ADD16 RP0,RP1 ; ahn8_fs.c:2422      ADD16 RP0,RP1
.org 0x3DE4
    PUSH16 RP0 ; ahn8_fs.c:2423      PUSH16 RP0
.org 0x3DE6
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2424      LDXI16 RP0,[RP3+0]
.org 0x3DE9
    LDI16 RP1,0x0002 ; ahn8_fs.c:2425      LDI16 RP1,2
.org 0x3DED
    ADD16 RP0,RP1 ; ahn8_fs.c:2426      ADD16 RP0,RP1
.org 0x3DEF
    LDX16 RP0,[RP0] ; ahn8_fs.c:2427      LDX16 RP0,[RP0]
.org 0x3DF1
    SHL R0 ; ahn8_fs.c:2428      SHL R0
.org 0x3DF3
    RCL R1 ; ahn8_fs.c:2429      RCL R1
.org 0x3DF5
    PUSH16 RP0 ; ahn8_fs.c:2430      PUSH16 RP0
.org 0x3DF7
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2431      LDXI16 RP0,[RP3+0]
.org 0x3DFA
    LDX16 RP0,[RP0] ; ahn8_fs.c:2432      LDX16 RP0,[RP0]
.org 0x3DFC
    MOV R0,R1 ; ahn8_fs.c:2433      MOV R0,R1
.org 0x3DFE
    LDI R1,0x00 ; ahn8_fs.c:2434      LDI R1,0
.org 0x3E01
    LDI R2,0x07 ; ahn8_fs.c:2435      LDI R2,7
.org 0x3E04
    SHR R1 ; ahn8_fs.c:2437      SHR R1
.org 0x3E06
    RCR R0 ; ahn8_fs.c:2438      RCR R0
.org 0x3E08
    DEC R2 ; ahn8_fs.c:2439      DEC R2
.org 0x3E0A
    BNE -8 ; ahn8_fs.c:2440      BNE L_280
.org 0x3E0C
    MOV16 RP1,RP0 ; ahn8_fs.c:2441      MOV16 RP1,RP0
.org 0x3E0E
    POP16 RP0 ; ahn8_fs.c:2442      POP16 RP0
.org 0x3E10
    OR R0,R2 ; ahn8_fs.c:2443      OR R0,R2
.org 0x3E12
    OR R1,R3 ; ahn8_fs.c:2444      OR R1,R3
.org 0x3E14
    POP16 RP1 ; ahn8_fs.c:2445      POP16 RP1
.org 0x3E16
    STX16 [RP1],RP0 ; ahn8_fs.c:2446      STX16 [RP1],RP0
.org 0x3E18
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2447      LDXI16 RP0,[RP3+0]
.org 0x3E1B
    PUSH16 RP0 ; ahn8_fs.c:2448      PUSH16 RP0
.org 0x3E1D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2449      LDXI16 RP0,[RP3+0]
.org 0x3E20
    LDX16 RP0,[RP0] ; ahn8_fs.c:2450      LDX16 RP0,[RP0]
.org 0x3E22
    SHL R0 ; ahn8_fs.c:2451      SHL R0
.org 0x3E24
    RCL R1 ; ahn8_fs.c:2452      RCL R1
.org 0x3E26
    POP16 RP1 ; ahn8_fs.c:2453      POP16 RP1
.org 0x3E28
    STX16 [RP1],RP0 ; ahn8_fs.c:2454      STX16 [RP1],RP0
.org 0x3E2A
    LDI16 RP0,0x0000 ; ahn8_fs.c:2455      LDI16 RP0,0x0000
.org 0x3E2E
    JR +4 ; ahn8_fs.c:2456      JR L_275
.org 0x3E30
    LDI16 RP0,0x0000 ; ahn8_fs.c:2458      LDI16 RP0,0
.org 0x3E34
    LDI16 RP1,0x000A ; ahn8_fs.c:2460      LDI16 RP1,10
.org 0x3E38
    ADD16 RP3,RP1 ; ahn8_fs.c:2461      ADD16 RP3,RP1
.org 0x3E3A
    RET ; ahn8_fs.c:2462      RET
.org 0x3E3B
    LDI16 RP1,0x000C ; ahn8_fs.c:2466      LDI16 RP1,12
.org 0x3E3F
    SUB16 RP3,RP1 ; ahn8_fs.c:2467      SUB16 RP3,RP1
.org 0x3E41
    LDI16 RP1,0xA000 ; ahn8_fs.c:2468      LDI16 RP1,0xA000
.org 0x3E45
    CMP16 RP3,RP1 ; ahn8_fs.c:2469      CMP16 RP3,RP1
.org 0x3E47
    BHS +3 ; ahn8_fs.c:2470      BHS +3
.org 0x3E49
    JMP 0x43E7 ; ahn8_fs.c:2471      JMP __frame_fault
.org 0x3E4C
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2472      LDS16 RP0,[SP+2]
.org 0x3E4F
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2473      STXI16 [RP3+0],RP0
.org 0x3E52
    LD R0,[0x8BFC] ; ahn8_fs.c:2477      LD R0,[g_cache_valid_563]
.org 0x3E56
    LDI R1,0x00 ; ahn8_fs.c:2478      LDI R1,0
.org 0x3E59
    OR R0,R1 ; ahn8_fs.c:2479      OR R0,R1
.org 0x3E5B
    BEQ +28 ; ahn8_fs.c:2480      BEQ L_287
.org 0x3E5D
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2482      LDXI16 RP0,[RP3+0]
.org 0x3E60
    PUSH16 RP0 ; ahn8_fs.c:2483      PUSH16 RP0
.org 0x3E62
    LDI16 RP0,0x8BE5 ; ahn8_fs.c:2484      LDI16 RP0,g_cache_lba_540
.org 0x3E66
    PUSH16 RP0 ; ahn8_fs.c:2485      PUSH16 RP0
.org 0x3E68
    CALL 0x39F7 ; ahn8_fs.c:2486      CALL fn_eq32_60
.org 0x3E6B
    ADJSP +4 ; ahn8_fs.c:2487      ADJSP +4
.org 0x3E6D
    OR R0,R1 ; ahn8_fs.c:2488      OR R0,R1
.org 0x3E6F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2489      LDI16 RP0,0
.org 0x3E73
    BEQ +2 ; ahn8_fs.c:2490      BEQ +2
.org 0x3E75
    INC16 RP0 ; ahn8_fs.c:2491      INC16 RP0
.org 0x3E77
    JR +4 ; ahn8_fs.c:2492      JR L_288
.org 0x3E79
    LDI16 RP0,0x0000 ; ahn8_fs.c:2494      LDI16 RP0,0
.org 0x3E7D
    OR R0,R1 ; ahn8_fs.c:2496      OR R0,R1
.org 0x3E7F
    BEQ +6 ; ahn8_fs.c:2497      BEQ L_285
.org 0x3E81
    LDI16 RP0,0x0000 ; ahn8_fs.c:2499      LDI16 RP0,0x0000
.org 0x3E85
    JR +94 ; ahn8_fs.c:2500      JR L_281
.org 0x3E87
    LDI16 RP0,0x0000 ; ahn8_fs.c:2503      LDI16 RP0,0x0000
.org 0x3E8B
    LDI R1,0x00 ; ahn8_fs.c:2504      LDI R1,0
.org 0x3E8E
    ST [0x8BFC],R0 ; ahn8_fs.c:2505      ST [g_cache_valid_563+0],R0
.org 0x3E92
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2507      LDXI16 RP0,[RP3+0]
.org 0x3E95
    LDX16 RP0,[RP0] ; ahn8_fs.c:2508      LDX16 RP0,[RP0]
.org 0x3E97
    PUSH16 RP0 ; ahn8_fs.c:2509      PUSH16 RP0
.org 0x3E99
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2510      LDXI16 RP0,[RP3+0]
.org 0x3E9C
    LDI16 RP1,0x0002 ; ahn8_fs.c:2511      LDI16 RP1,2
.org 0x3EA0
    ADD16 RP0,RP1 ; ahn8_fs.c:2512      ADD16 RP0,RP1
.org 0x3EA2
    LDX16 RP0,[RP0] ; ahn8_fs.c:2513      LDX16 RP0,[RP0]
.org 0x3EA4
    PUSH16 RP0 ; ahn8_fs.c:2514      PUSH16 RP0
.org 0x3EA6
    LDI16 RP0,0x89C9 ; ahn8_fs.c:2515      LDI16 RP0,g_sector_0
.org 0x3EAA
    PUSH16 RP0 ; ahn8_fs.c:2516      PUSH16 RP0
.org 0x3EAC
    CALL 0x0FA6 ; ahn8_fs.c:2517      CALL c_61686E385F73645F72656164
.org 0x3EAF
    ADJSP +6 ; ahn8_fs.c:2518      ADJSP +6
.org 0x3EB1
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:2519      STXI16 [RP3+2],RP0
.org 0x3EB4
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2521      LDXI16 RP0,[RP3+2]
.org 0x3EB7
    OR R0,R1 ; ahn8_fs.c:2522      OR R0,R1
.org 0x3EB9
    BEQ +5 ; ahn8_fs.c:2523      BEQ L_289
.org 0x3EBB
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:2525      LDXI16 RP0,[RP3+2]
.org 0x3EBE
    JR +37 ; ahn8_fs.c:2526      JR L_281
.org 0x3EC0
    LDI16 RP0,0x8BE5 ; ahn8_fs.c:2529      LDI16 RP0,g_cache_lba_540
.org 0x3EC4
    PUSH16 RP0 ; ahn8_fs.c:2530      PUSH16 RP0
.org 0x3EC6
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2531      LDXI16 RP0,[RP3+0]
.org 0x3EC9
    PUSH16 RP0 ; ahn8_fs.c:2532      PUSH16 RP0
.org 0x3ECB
    CALL 0x39A7 ; ahn8_fs.c:2533      CALL fn_copy32_59
.org 0x3ECE
    ADJSP +4 ; ahn8_fs.c:2534      ADJSP +4
.org 0x3ED0
    LDI16 RP0,0x0001 ; ahn8_fs.c:2535      LDI16 RP0,0x0001
.org 0x3ED4
    LDI R1,0x00 ; ahn8_fs.c:2536      LDI R1,0
.org 0x3ED7
    ST [0x8BFC],R0 ; ahn8_fs.c:2537      ST [g_cache_valid_563+0],R0
.org 0x3EDB
    LDI16 RP0,0x0000 ; ahn8_fs.c:2538      LDI16 RP0,0x0000
.org 0x3EDF
    JR +4 ; ahn8_fs.c:2539      JR L_281
.org 0x3EE1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2541      LDI16 RP0,0
.org 0x3EE5
    LDI16 RP1,0x000C ; ahn8_fs.c:2543      LDI16 RP1,12
.org 0x3EE9
    ADD16 RP3,RP1 ; ahn8_fs.c:2544      ADD16 RP3,RP1
.org 0x3EEB
    RET ; ahn8_fs.c:2545      RET
.org 0x3EEC
    LDI16 RP1,0x000A ; ahn8_fs.c:2549      LDI16 RP1,10
.org 0x3EF0
    SUB16 RP3,RP1 ; ahn8_fs.c:2550      SUB16 RP3,RP1
.org 0x3EF2
    LDI16 RP1,0xA000 ; ahn8_fs.c:2551      LDI16 RP1,0xA000
.org 0x3EF6
    CMP16 RP3,RP1 ; ahn8_fs.c:2552      CMP16 RP3,RP1
.org 0x3EF8
    BHS +3 ; ahn8_fs.c:2553      BHS +3
.org 0x3EFA
    JMP 0x43E7 ; ahn8_fs.c:2554      JMP __frame_fault
.org 0x3EFD
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2555      LDS16 RP0,[SP+2]
.org 0x3F00
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2556      STXI16 [RP3+0],RP0
.org 0x3F03
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2559      LDXI16 RP0,[RP3+0]
.org 0x3F06
    LDI16 RP1,0x0002 ; ahn8_fs.c:2560      LDI16 RP1,2
.org 0x3F0A
    ADD16 RP0,RP1 ; ahn8_fs.c:2561      ADD16 RP0,RP1
.org 0x3F0C
    LDX16 RP0,[RP0] ; ahn8_fs.c:2562      LDX16 RP0,[RP0]
.org 0x3F0E
    OR R0,R1 ; ahn8_fs.c:2563      OR R0,R1
.org 0x3F10
    BNE +33 ; ahn8_fs.c:2564      BNE L_296
.org 0x3F12
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2566      LDXI16 RP0,[RP3+0]
.org 0x3F15
    LDX16 RP0,[RP0] ; ahn8_fs.c:2567      LDX16 RP0,[RP0]
.org 0x3F17
    LDI16 RP1,0x0002 ; ahn8_fs.c:2568      LDI16 RP1,0x0002
.org 0x3F1B
    CMP16 RP0,RP1 ; ahn8_fs.c:2569      CMP16 RP0,RP1
.org 0x3F1D
    LDI16 RP0,0x0001 ; ahn8_fs.c:2570      LDI16 RP0,1
.org 0x3F21
    BLO +4 ; ahn8_fs.c:2571      BLO +4
.org 0x3F23
    LDI16 RP0,0x0000 ; ahn8_fs.c:2572      LDI16 RP0,0
.org 0x3F27
    OR R0,R1 ; ahn8_fs.c:2573      OR R0,R1
.org 0x3F29
    LDI16 RP0,0x0000 ; ahn8_fs.c:2574      LDI16 RP0,0
.org 0x3F2D
    BEQ +2 ; ahn8_fs.c:2575      BEQ +2
.org 0x3F2F
    INC16 RP0 ; ahn8_fs.c:2576      INC16 RP0
.org 0x3F31
    JR +4 ; ahn8_fs.c:2577      JR L_297
.org 0x3F33
    LDI16 RP0,0x0000 ; ahn8_fs.c:2579      LDI16 RP0,0
.org 0x3F37
    OR R0,R1 ; ahn8_fs.c:2581      OR R0,R1
.org 0x3F39
    BEQ +6 ; ahn8_fs.c:2582      BEQ L_294
.org 0x3F3B
    LDI16 RP0,0x0000 ; ahn8_fs.c:2584      LDI16 RP0,0x0000
.org 0x3F3F
    JR +57 ; ahn8_fs.c:2585      JR L_291
.org 0x3F41
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2588      LDXI16 RP0,[RP3+0]
.org 0x3F44
    LDI16 RP1,0x0002 ; ahn8_fs.c:2589      LDI16 RP1,2
.org 0x3F48
    ADD16 RP0,RP1 ; ahn8_fs.c:2590      ADD16 RP0,RP1
.org 0x3F4A
    LDX16 RP0,[RP0] ; ahn8_fs.c:2591      LDX16 RP0,[RP0]
.org 0x3F4C
    LDI16 RP1,0x0FF0 ; ahn8_fs.c:2592      LDI16 RP1,0x0FF0
.org 0x3F50
    CMP16 RP0,RP1 ; ahn8_fs.c:2593      CMP16 RP0,RP1
.org 0x3F52
    BLO +6 ; ahn8_fs.c:2594      BLO L_298
.org 0x3F54
    LDI16 RP0,0x0000 ; ahn8_fs.c:2596      LDI16 RP0,0x0000
.org 0x3F58
    JR +32 ; ahn8_fs.c:2597      JR L_291
.org 0x3F5A
    LDI16 RP0,0x8BDD ; ahn8_fs.c:2600      LDI16 RP0,g_last_cluster_532
.org 0x3F5E
    PUSH16 RP0 ; ahn8_fs.c:2601      PUSH16 RP0
.org 0x3F60
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2602      LDXI16 RP0,[RP3+0]
.org 0x3F63
    PUSH16 RP0 ; ahn8_fs.c:2603      PUSH16 RP0
.org 0x3F65
    CALL 0x3A6D ; ahn8_fs.c:2604      CALL fn_lt32_61
.org 0x3F68
    ADJSP +4 ; ahn8_fs.c:2605      ADJSP +4
.org 0x3F6A
    OR R0,R1 ; ahn8_fs.c:2606      OR R0,R1
.org 0x3F6C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2607      LDI16 RP0,0
.org 0x3F70
    BNE +2 ; ahn8_fs.c:2608      BNE +2
.org 0x3F72
    INC16 RP0 ; ahn8_fs.c:2609      INC16 RP0
.org 0x3F74
    JR +4 ; ahn8_fs.c:2610      JR L_291
.org 0x3F76
    LDI16 RP0,0x0000 ; ahn8_fs.c:2612      LDI16 RP0,0
.org 0x3F7A
    LDI16 RP1,0x000A ; ahn8_fs.c:2614      LDI16 RP1,10
.org 0x3F7E
    ADD16 RP3,RP1 ; ahn8_fs.c:2615      ADD16 RP3,RP1
.org 0x3F80
    RET ; ahn8_fs.c:2616      RET
.org 0x3F81
    LDI16 RP1,0x000C ; ahn8_fs.c:2620      LDI16 RP1,12
.org 0x3F85
    SUB16 RP3,RP1 ; ahn8_fs.c:2621      SUB16 RP3,RP1
.org 0x3F87
    LDI16 RP1,0xA000 ; ahn8_fs.c:2622      LDI16 RP1,0xA000
.org 0x3F8B
    CMP16 RP3,RP1 ; ahn8_fs.c:2623      CMP16 RP3,RP1
.org 0x3F8D
    BHS +3 ; ahn8_fs.c:2624      BHS +3
.org 0x3F8F
    JMP 0x43E7 ; ahn8_fs.c:2625      JMP __frame_fault
.org 0x3F92
    LDS16 RP0,[SP+2] ; ahn8_fs.c:2626      LDS16 RP0,[SP+2]
.org 0x3F95
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:2627      STXI16 [RP3+0],RP0
.org 0x3F98
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2633      LDI16 RP0,g_current_544
.org 0x3F9C
    PUSH16 RP0 ; ahn8_fs.c:2634      PUSH16 RP0
.org 0x3F9E
    CALL 0x3EEC ; ahn8_fs.c:2635      CALL fn_legal_cluster_68
.org 0x3FA1
    ADJSP +2 ; ahn8_fs.c:2636      ADJSP +2
.org 0x3FA3
    OR R0,R1 ; ahn8_fs.c:2637      OR R0,R1
.org 0x3FA5
    LDI16 RP0,0x0000 ; ahn8_fs.c:2638      LDI16 RP0,0
.org 0x3FA9
    BNE +2 ; ahn8_fs.c:2639      BNE +2
.org 0x3FAB
    INC16 RP0 ; ahn8_fs.c:2640      INC16 RP0
.org 0x3FAD
    OR R0,R1 ; ahn8_fs.c:2641      OR R0,R1
.org 0x3FAF
    BEQ +7 ; ahn8_fs.c:2642      BEQ L_306
.org 0x3FB1
    LDI16 RP0,0x0102 ; ahn8_fs.c:2644      LDI16 RP0,0x0102
.org 0x3FB5
    JMP 0x40A0 ; ahn8_fs.c:2645      JMP L_300
.org 0x3FB8
    LDI16 RP0,0x0006 ; ahn8_fs.c:2648      LDI16 RP0,6
.org 0x3FBC
    ADD16 RP0,RP3 ; ahn8_fs.c:2649      ADD16 RP0,RP3
.org 0x3FBE
    PUSH16 RP0 ; ahn8_fs.c:2650      PUSH16 RP0
.org 0x3FC0
    LDI16 RP0,0x0002 ; ahn8_fs.c:2651      LDI16 RP0,0x0002
.org 0x3FC4
    PUSH16 RP0 ; ahn8_fs.c:2652      PUSH16 RP0
.org 0x3FC6
    LDI16 RP0,0x0000 ; ahn8_fs.c:2653      LDI16 RP0,0x0000
.org 0x3FCA
    PUSH16 RP0 ; ahn8_fs.c:2654      PUSH16 RP0
.org 0x3FCC
    CALL 0x395B ; ahn8_fs.c:2655      CALL fn_set32_58
.org 0x3FCF
    ADJSP +6 ; ahn8_fs.c:2656      ADJSP +6
.org 0x3FD1
    LDI16 RP0,0x0002 ; ahn8_fs.c:2657      LDI16 RP0,2
.org 0x3FD5
    ADD16 RP0,RP3 ; ahn8_fs.c:2658      ADD16 RP0,RP3
.org 0x3FD7
    PUSH16 RP0 ; ahn8_fs.c:2659      PUSH16 RP0
.org 0x3FD9
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2660      LDI16 RP0,g_current_544
.org 0x3FDD
    PUSH16 RP0 ; ahn8_fs.c:2661      PUSH16 RP0
.org 0x3FDF
    LDI16 RP0,0x0006 ; ahn8_fs.c:2662      LDI16 RP0,6
.org 0x3FE3
    ADD16 RP0,RP3 ; ahn8_fs.c:2663      ADD16 RP0,RP3
.org 0x3FE5
    PUSH16 RP0 ; ahn8_fs.c:2664      PUSH16 RP0
.org 0x3FE7
    CALL 0x3C8C ; ahn8_fs.c:2665      CALL fn_sub32_64
.org 0x3FEA
    ADJSP +6 ; ahn8_fs.c:2666      ADJSP +6
.org 0x3FEC
    LD16 RP0,[0x8BF1] ; ahn8_fs.c:2668      LD16 RP0,[g_spc_552]
.org 0x3FF0
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2669      STXI16 [RP3+10],RP0
.org 0x3FF3
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2671      LDXI16 RP0,[RP3+10]
.org 0x3FF6
    LDI16 RP1,0x0001 ; ahn8_fs.c:2672      LDI16 RP1,0x0001
.org 0x3FFA
    CMP16 RP0,RP1 ; ahn8_fs.c:2673      CMP16 RP0,RP1
.org 0x3FFC
    BLS +36 ; ahn8_fs.c:2674      BLS L_311
.org 0x3FFE
    LDI16 RP0,0x0002 ; ahn8_fs.c:2676      LDI16 RP0,2
.org 0x4002
    ADD16 RP0,RP3 ; ahn8_fs.c:2677      ADD16 RP0,RP3
.org 0x4004
    PUSH16 RP0 ; ahn8_fs.c:2678      PUSH16 RP0
.org 0x4006
    CALL 0x3DA9 ; ahn8_fs.c:2679      CALL fn_shl32_66
.org 0x4009
    ADJSP +2 ; ahn8_fs.c:2680      ADJSP +2
.org 0x400B
    OR R0,R1 ; ahn8_fs.c:2681      OR R0,R1
.org 0x400D
    BEQ +7 ; ahn8_fs.c:2682      BEQ L_312
.org 0x400F
    LDI16 RP0,0x0102 ; ahn8_fs.c:2684      LDI16 RP0,0x0102
.org 0x4013
    JMP 0x40A0 ; ahn8_fs.c:2685      JMP L_300
.org 0x4016
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2688      LDXI16 RP0,[RP3+10]
.org 0x4019
    SHR R1 ; ahn8_fs.c:2689      SHR R1
.org 0x401B
    RCR R0 ; ahn8_fs.c:2690      RCR R0
.org 0x401D
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2691      STXI16 [RP3+10],RP0
.org 0x4020
    JR -47 ; ahn8_fs.c:2692      JR L_309
.org 0x4022
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2696      LDXI16 RP0,[RP3+0]
.org 0x4025
    PUSH16 RP0 ; ahn8_fs.c:2697      PUSH16 RP0
.org 0x4027
    LDI16 RP0,0x8BD9 ; ahn8_fs.c:2698      LDI16 RP0,g_data_start_528
.org 0x402B
    PUSH16 RP0 ; ahn8_fs.c:2699      PUSH16 RP0
.org 0x402D
    LDI16 RP0,0x0002 ; ahn8_fs.c:2700      LDI16 RP0,2
.org 0x4031
    ADD16 RP0,RP3 ; ahn8_fs.c:2701      ADD16 RP0,RP3
.org 0x4033
    PUSH16 RP0 ; ahn8_fs.c:2702      PUSH16 RP0
.org 0x4035
    CALL 0x3AFD ; ahn8_fs.c:2703      CALL fn_add32_62
.org 0x4038
    ADJSP +6 ; ahn8_fs.c:2704      ADJSP +6
.org 0x403A
    OR R0,R1 ; ahn8_fs.c:2705      OR R0,R1
.org 0x403C
    BNE +28 ; ahn8_fs.c:2706      BNE L_318
.org 0x403E
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2708      LDXI16 RP0,[RP3+0]
.org 0x4041
    PUSH16 RP0 ; ahn8_fs.c:2709      PUSH16 RP0
.org 0x4043
    LD16 RP0,[0x8BF5] ; ahn8_fs.c:2710      LD16 RP0,[g_within_556]
.org 0x4047
    PUSH16 RP0 ; ahn8_fs.c:2711      PUSH16 RP0
.org 0x4049
    CALL 0x3BFE ; ahn8_fs.c:2712      CALL fn_add16_63
.org 0x404C
    ADJSP +4 ; ahn8_fs.c:2713      ADJSP +4
.org 0x404E
    OR R0,R1 ; ahn8_fs.c:2714      OR R0,R1
.org 0x4050
    LDI16 RP0,0x0000 ; ahn8_fs.c:2715      LDI16 RP0,0
.org 0x4054
    BEQ +2 ; ahn8_fs.c:2716      BEQ +2
.org 0x4056
    INC16 RP0 ; ahn8_fs.c:2717      INC16 RP0
.org 0x4058
    JR +4 ; ahn8_fs.c:2718      JR L_319
.org 0x405A
    LDI16 RP0,0x0001 ; ahn8_fs.c:2720      LDI16 RP0,1
.org 0x405E
    OR R0,R1 ; ahn8_fs.c:2722      OR R0,R1
.org 0x4060
    BNE +38 ; ahn8_fs.c:2723      BNE L_316
.org 0x4062
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:2725      LDXI16 RP0,[RP3+0]
.org 0x4065
    PUSH16 RP0 ; ahn8_fs.c:2726      PUSH16 RP0
.org 0x4067
    LDI16 RP0,0x8BCD ; ahn8_fs.c:2727      LDI16 RP0,g_volume_end_516
.org 0x406B
    PUSH16 RP0 ; ahn8_fs.c:2728      PUSH16 RP0
.org 0x406D
    CALL 0x3A6D ; ahn8_fs.c:2729      CALL fn_lt32_61
.org 0x4070
    ADJSP +4 ; ahn8_fs.c:2730      ADJSP +4
.org 0x4072
    OR R0,R1 ; ahn8_fs.c:2731      OR R0,R1
.org 0x4074
    LDI16 RP0,0x0000 ; ahn8_fs.c:2732      LDI16 RP0,0
.org 0x4078
    BNE +2 ; ahn8_fs.c:2733      BNE +2
.org 0x407A
    INC16 RP0 ; ahn8_fs.c:2734      INC16 RP0
.org 0x407C
    OR R0,R1 ; ahn8_fs.c:2735      OR R0,R1
.org 0x407E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2736      LDI16 RP0,0
.org 0x4082
    BEQ +2 ; ahn8_fs.c:2737      BEQ +2
.org 0x4084
    INC16 RP0 ; ahn8_fs.c:2738      INC16 RP0
.org 0x4086
    JR +4 ; ahn8_fs.c:2739      JR L_317
.org 0x4088
    LDI16 RP0,0x0001 ; ahn8_fs.c:2741      LDI16 RP0,1
.org 0x408C
    OR R0,R1 ; ahn8_fs.c:2743      OR R0,R1
.org 0x408E
    BEQ +6 ; ahn8_fs.c:2744      BEQ L_314
.org 0x4090
    LDI16 RP0,0x0102 ; ahn8_fs.c:2746      LDI16 RP0,0x0102
.org 0x4094
    JR +10 ; ahn8_fs.c:2747      JR L_300
.org 0x4096
    LDI16 RP0,0x0000 ; ahn8_fs.c:2750      LDI16 RP0,0x0000
.org 0x409A
    JR +4 ; ahn8_fs.c:2751      JR L_300
.org 0x409C
    LDI16 RP0,0x0000 ; ahn8_fs.c:2753      LDI16 RP0,0
.org 0x40A0
    LDI16 RP1,0x000C ; ahn8_fs.c:2755      LDI16 RP1,12
.org 0x40A4
    ADD16 RP3,RP1 ; ahn8_fs.c:2756      ADD16 RP3,RP1
.org 0x40A6
    RET ; ahn8_fs.c:2757      RET
.org 0x40A7
    LDI16 RP1,0x000C ; ahn8_fs.c:2761      LDI16 RP1,12
.org 0x40AB
    SUB16 RP3,RP1 ; ahn8_fs.c:2762      SUB16 RP3,RP1
.org 0x40AD
    LDI16 RP1,0xA000 ; ahn8_fs.c:2763      LDI16 RP1,0xA000
.org 0x40B1
    CMP16 RP3,RP1 ; ahn8_fs.c:2764      CMP16 RP3,RP1
.org 0x40B3
    BHS +3 ; ahn8_fs.c:2765      BHS +3
.org 0x40B5
    JMP 0x43E7 ; ahn8_fs.c:2766      JMP __frame_fault
.org 0x40B8
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2773      LDI16 RP0,g_current_544
.org 0x40BC
    PUSH16 RP0 ; ahn8_fs.c:2774      PUSH16 RP0
.org 0x40BE
    CALL 0x3EEC ; ahn8_fs.c:2775      CALL fn_legal_cluster_68
.org 0x40C1
    ADJSP +2 ; ahn8_fs.c:2776      ADJSP +2
.org 0x40C3
    OR R0,R1 ; ahn8_fs.c:2777      OR R0,R1
.org 0x40C5
    LDI16 RP0,0x0000 ; ahn8_fs.c:2778      LDI16 RP0,0
.org 0x40C9
    BNE +2 ; ahn8_fs.c:2779      BNE +2
.org 0x40CB
    INC16 RP0 ; ahn8_fs.c:2780      INC16 RP0
.org 0x40CD
    OR R0,R1 ; ahn8_fs.c:2781      OR R0,R1
.org 0x40CF
    BEQ +7 ; ahn8_fs.c:2782      BEQ L_327
.org 0x40D1
    LDI16 RP0,0x0102 ; ahn8_fs.c:2784      LDI16 RP0,0x0102
.org 0x40D5
    JMP 0x42BB ; ahn8_fs.c:2785      JMP L_320
.org 0x40D8
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2788      LDI16 RP0,g_current_544
.org 0x40DC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2789      LDX16 RP0,[RP0]
.org 0x40DE
    ANDI R0,0x7F ; ahn8_fs.c:2790      ANDI R0,127
.org 0x40E1
    LDI R1,0x00 ; ahn8_fs.c:2791      LDI R1,0
.org 0x40E4
    SHL R0 ; ahn8_fs.c:2792      SHL R0
.org 0x40E6
    RCL R1 ; ahn8_fs.c:2793      RCL R1
.org 0x40E8
    SHL R0 ; ahn8_fs.c:2794      SHL R0
.org 0x40EA
    RCL R1 ; ahn8_fs.c:2795      RCL R1
.org 0x40EC
    STXI16 [RP3+8],RP0 ; ahn8_fs.c:2796      STXI16 [RP3+8],RP0
.org 0x40EF
    MOV16 RP0,RP3 ; ahn8_fs.c:2798      MOV16 RP0,RP3
.org 0x40F1
    PUSH16 RP0 ; ahn8_fs.c:2799      PUSH16 RP0
.org 0x40F3
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2800      LDI16 RP0,g_current_544
.org 0x40F7
    LDX16 RP0,[RP0] ; ahn8_fs.c:2801      LDX16 RP0,[RP0]
.org 0x40F9
    LDI R2,0x07 ; ahn8_fs.c:2802      LDI R2,7
.org 0x40FC
    SHR R1 ; ahn8_fs.c:2804      SHR R1
.org 0x40FE
    RCR R0 ; ahn8_fs.c:2805      RCR R0
.org 0x4100
    DEC R2 ; ahn8_fs.c:2806      DEC R2
.org 0x4102
    BNE -8 ; ahn8_fs.c:2807      BNE L_329
.org 0x4104
    PUSH16 RP0 ; ahn8_fs.c:2808      PUSH16 RP0
.org 0x4106
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2809      LDI16 RP0,g_current_544
.org 0x410A
    LDI16 RP1,0x0002 ; ahn8_fs.c:2810      LDI16 RP1,2
.org 0x410E
    ADD16 RP0,RP1 ; ahn8_fs.c:2811      ADD16 RP0,RP1
.org 0x4110
    LDX16 RP0,[RP0] ; ahn8_fs.c:2812      LDX16 RP0,[RP0]
.org 0x4112
    MOV R1,R0 ; ahn8_fs.c:2813      MOV R1,R0
.org 0x4114
    LDI R0,0x00 ; ahn8_fs.c:2814      LDI R0,0
.org 0x4117
    SHL R0 ; ahn8_fs.c:2815      SHL R0
.org 0x4119
    RCL R1 ; ahn8_fs.c:2816      RCL R1
.org 0x411B
    MOV16 RP1,RP0 ; ahn8_fs.c:2817      MOV16 RP1,RP0
.org 0x411D
    POP16 RP0 ; ahn8_fs.c:2818      POP16 RP0
.org 0x411F
    OR R0,R2 ; ahn8_fs.c:2819      OR R0,R2
.org 0x4121
    OR R1,R3 ; ahn8_fs.c:2820      OR R1,R3
.org 0x4123
    POP16 RP1 ; ahn8_fs.c:2821      POP16 RP1
.org 0x4125
    STX16 [RP1],RP0 ; ahn8_fs.c:2822      STX16 [RP1],RP0
.org 0x4127
    MOV16 RP0,RP3 ; ahn8_fs.c:2823      MOV16 RP0,RP3
.org 0x4129
    LDI16 RP1,0x0002 ; ahn8_fs.c:2824      LDI16 RP1,2
.org 0x412D
    ADD16 RP0,RP1 ; ahn8_fs.c:2825      ADD16 RP0,RP1
.org 0x412F
    PUSH16 RP0 ; ahn8_fs.c:2826      PUSH16 RP0
.org 0x4131
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2827      LDI16 RP0,g_current_544
.org 0x4135
    LDI16 RP1,0x0002 ; ahn8_fs.c:2828      LDI16 RP1,2
.org 0x4139
    ADD16 RP0,RP1 ; ahn8_fs.c:2829      ADD16 RP0,RP1
.org 0x413B
    LDX16 RP0,[RP0] ; ahn8_fs.c:2830      LDX16 RP0,[RP0]
.org 0x413D
    LDI R2,0x07 ; ahn8_fs.c:2831      LDI R2,7
.org 0x4140
    SHR R1 ; ahn8_fs.c:2833      SHR R1
.org 0x4142
    RCR R0 ; ahn8_fs.c:2834      RCR R0
.org 0x4144
    DEC R2 ; ahn8_fs.c:2835      DEC R2
.org 0x4146
    BNE -8 ; ahn8_fs.c:2836      BNE L_330
.org 0x4148
    POP16 RP1 ; ahn8_fs.c:2837      POP16 RP1
.org 0x414A
    STX16 [RP1],RP0 ; ahn8_fs.c:2838      STX16 [RP1],RP0
.org 0x414C
    MOV16 RP0,RP3 ; ahn8_fs.c:2840      MOV16 RP0,RP3
.org 0x414E
    PUSH16 RP0 ; ahn8_fs.c:2841      PUSH16 RP0
.org 0x4150
    LDI16 RP0,0x8BD5 ; ahn8_fs.c:2842      LDI16 RP0,g_fat_size_524
.org 0x4154
    PUSH16 RP0 ; ahn8_fs.c:2843      PUSH16 RP0
.org 0x4156
    CALL 0x3A6D ; ahn8_fs.c:2844      CALL fn_lt32_61
.org 0x4159
    ADJSP +4 ; ahn8_fs.c:2845      ADJSP +4
.org 0x415B
    OR R0,R1 ; ahn8_fs.c:2846      OR R0,R1
.org 0x415D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2847      LDI16 RP0,0
.org 0x4161
    BNE +2 ; ahn8_fs.c:2848      BNE +2
.org 0x4163
    INC16 RP0 ; ahn8_fs.c:2849      INC16 RP0
.org 0x4165
    OR R0,R1 ; ahn8_fs.c:2850      OR R0,R1
.org 0x4167
    BNE +31 ; ahn8_fs.c:2851      BNE L_333
.org 0x4169
    MOV16 RP0,RP3 ; ahn8_fs.c:2853      MOV16 RP0,RP3
.org 0x416B
    PUSH16 RP0 ; ahn8_fs.c:2854      PUSH16 RP0
.org 0x416D
    LDI16 RP0,0x8BD1 ; ahn8_fs.c:2855      LDI16 RP0,g_fat_start_520
.org 0x4171
    PUSH16 RP0 ; ahn8_fs.c:2856      PUSH16 RP0
.org 0x4173
    MOV16 RP0,RP3 ; ahn8_fs.c:2857      MOV16 RP0,RP3
.org 0x4175
    PUSH16 RP0 ; ahn8_fs.c:2858      PUSH16 RP0
.org 0x4177
    CALL 0x3AFD ; ahn8_fs.c:2859      CALL fn_add32_62
.org 0x417A
    ADJSP +6 ; ahn8_fs.c:2860      ADJSP +6
.org 0x417C
    OR R0,R1 ; ahn8_fs.c:2861      OR R0,R1
.org 0x417E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2862      LDI16 RP0,0
.org 0x4182
    BEQ +2 ; ahn8_fs.c:2863      BEQ +2
.org 0x4184
    INC16 RP0 ; ahn8_fs.c:2864      INC16 RP0
.org 0x4186
    JR +4 ; ahn8_fs.c:2865      JR L_334
.org 0x4188
    LDI16 RP0,0x0001 ; ahn8_fs.c:2867      LDI16 RP0,1
.org 0x418C
    OR R0,R1 ; ahn8_fs.c:2869      OR R0,R1
.org 0x418E
    BEQ +7 ; ahn8_fs.c:2870      BEQ L_331
.org 0x4190
    LDI16 RP0,0x0102 ; ahn8_fs.c:2872      LDI16 RP0,0x0102
.org 0x4194
    JMP 0x42BB ; ahn8_fs.c:2873      JMP L_320
.org 0x4197
    MOV16 RP0,RP3 ; ahn8_fs.c:2876      MOV16 RP0,RP3
.org 0x4199
    PUSH16 RP0 ; ahn8_fs.c:2877      PUSH16 RP0
.org 0x419B
    CALL 0x3E3B ; ahn8_fs.c:2878      CALL fn_block_67
.org 0x419E
    ADJSP +2 ; ahn8_fs.c:2879      ADJSP +2
.org 0x41A0
    STXI16 [RP3+10],RP0 ; ahn8_fs.c:2880      STXI16 [RP3+10],RP0
.org 0x41A3
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2881      LDXI16 RP0,[RP3+10]
.org 0x41A6
    OR R0,R1 ; ahn8_fs.c:2882      OR R0,R1
.org 0x41A8
    BEQ +6 ; ahn8_fs.c:2883      BEQ L_335
.org 0x41AA
    LDXI16 RP0,[RP3+10] ; ahn8_fs.c:2885      LDXI16 RP0,[RP3+10]
.org 0x41AD
    JMP 0x42BB ; ahn8_fs.c:2886      JMP L_320
.org 0x41B0
    LDI16 RP0,0x0004 ; ahn8_fs.c:2889      LDI16 RP0,4
.org 0x41B4
    ADD16 RP0,RP3 ; ahn8_fs.c:2890      ADD16 RP0,RP3
.org 0x41B6
    PUSH16 RP0 ; ahn8_fs.c:2891      PUSH16 RP0
.org 0x41B8
    LDXI16 RP0,[RP3+8] ; ahn8_fs.c:2892      LDXI16 RP0,[RP3+8]
.org 0x41BB
    PUSH16 RP0 ; ahn8_fs.c:2893      PUSH16 RP0
.org 0x41BD
    CALL 0x3903 ; ahn8_fs.c:2894      CALL fn_read32_57
.org 0x41C0
    ADJSP +4 ; ahn8_fs.c:2895      ADJSP +4
.org 0x41C2
    LDI16 RP0,0x0004 ; ahn8_fs.c:2896      LDI16 RP0,4
.org 0x41C6
    ADD16 RP0,RP3 ; ahn8_fs.c:2897      ADD16 RP0,RP3
.org 0x41C8
    LDI16 RP1,0x0002 ; ahn8_fs.c:2898      LDI16 RP1,2
.org 0x41CC
    ADD16 RP0,RP1 ; ahn8_fs.c:2899      ADD16 RP0,RP1
.org 0x41CE
    PUSH16 RP0 ; ahn8_fs.c:2900      PUSH16 RP0
.org 0x41D0
    LDI16 RP0,0x0004 ; ahn8_fs.c:2901      LDI16 RP0,4
.org 0x41D4
    ADD16 RP0,RP3 ; ahn8_fs.c:2902      ADD16 RP0,RP3
.org 0x41D6
    LDI16 RP1,0x0002 ; ahn8_fs.c:2903      LDI16 RP1,2
.org 0x41DA
    ADD16 RP0,RP1 ; ahn8_fs.c:2904      ADD16 RP0,RP1
.org 0x41DC
    LDX16 RP0,[RP0] ; ahn8_fs.c:2905      LDX16 RP0,[RP0]
.org 0x41DE
    ANDI R1,0x0F ; ahn8_fs.c:2906      ANDI R1,15
.org 0x41E1
    POP16 RP1 ; ahn8_fs.c:2907      POP16 RP1
.org 0x41E3
    STX16 [RP1],RP0 ; ahn8_fs.c:2908      STX16 [RP1],RP0
.org 0x41E5
    LDI16 RP0,0x0004 ; ahn8_fs.c:2910      LDI16 RP0,4
.org 0x41E9
    ADD16 RP0,RP3 ; ahn8_fs.c:2911      ADD16 RP0,RP3
.org 0x41EB
    LDI16 RP1,0x0002 ; ahn8_fs.c:2912      LDI16 RP1,2
.org 0x41EF
    ADD16 RP0,RP1 ; ahn8_fs.c:2913      ADD16 RP0,RP1
.org 0x41F1
    LDX16 RP0,[RP0] ; ahn8_fs.c:2914      LDX16 RP0,[RP0]
.org 0x41F3
    LDI16 RP1,0x0FFF ; ahn8_fs.c:2915      LDI16 RP1,0x0FFF
.org 0x41F7
    CMP16 RP0,RP1 ; ahn8_fs.c:2916      CMP16 RP0,RP1
.org 0x41F9
    BNE +36 ; ahn8_fs.c:2917      BNE L_339
.org 0x41FB
    LDI16 RP0,0x0004 ; ahn8_fs.c:2919      LDI16 RP0,4
.org 0x41FF
    ADD16 RP0,RP3 ; ahn8_fs.c:2920      ADD16 RP0,RP3
.org 0x4201
    LDX16 RP0,[RP0] ; ahn8_fs.c:2921      LDX16 RP0,[RP0]
.org 0x4203
    LDI16 RP1,0xFFF8 ; ahn8_fs.c:2922      LDI16 RP1,0xFFF8
.org 0x4207
    CMP16 RP0,RP1 ; ahn8_fs.c:2923      CMP16 RP0,RP1
.org 0x4209
    LDI16 RP0,0x0001 ; ahn8_fs.c:2924      LDI16 RP0,1
.org 0x420D
    BHS +4 ; ahn8_fs.c:2925      BHS +4
.org 0x420F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2926      LDI16 RP0,0
.org 0x4213
    OR R0,R1 ; ahn8_fs.c:2927      OR R0,R1
.org 0x4215
    LDI16 RP0,0x0000 ; ahn8_fs.c:2928      LDI16 RP0,0
.org 0x4219
    BEQ +2 ; ahn8_fs.c:2929      BEQ +2
.org 0x421B
    INC16 RP0 ; ahn8_fs.c:2930      INC16 RP0
.org 0x421D
    JR +4 ; ahn8_fs.c:2931      JR L_340
.org 0x421F
    LDI16 RP0,0x0000 ; ahn8_fs.c:2933      LDI16 RP0,0
.org 0x4223
    OR R0,R1 ; ahn8_fs.c:2935      OR R0,R1
.org 0x4225
    BEQ +7 ; ahn8_fs.c:2936      BEQ L_337
.org 0x4227
    LDI16 RP0,0x0100 ; ahn8_fs.c:2938      LDI16 RP0,0x0100
.org 0x422B
    JMP 0x42BB ; ahn8_fs.c:2939      JMP L_320
.org 0x422E
    LDI16 RP0,0x0004 ; ahn8_fs.c:2942      LDI16 RP0,4
.org 0x4232
    ADD16 RP0,RP3 ; ahn8_fs.c:2943      ADD16 RP0,RP3
.org 0x4234
    PUSH16 RP0 ; ahn8_fs.c:2944      PUSH16 RP0
.org 0x4236
    CALL 0x3EEC ; ahn8_fs.c:2945      CALL fn_legal_cluster_68
.org 0x4239
    ADJSP +2 ; ahn8_fs.c:2946      ADJSP +2
.org 0x423B
    OR R0,R1 ; ahn8_fs.c:2947      OR R0,R1
.org 0x423D
    LDI16 RP0,0x0000 ; ahn8_fs.c:2948      LDI16 RP0,0
.org 0x4241
    BNE +2 ; ahn8_fs.c:2949      BNE +2
.org 0x4243
    INC16 RP0 ; ahn8_fs.c:2950      INC16 RP0
.org 0x4245
    OR R0,R1 ; ahn8_fs.c:2951      OR R0,R1
.org 0x4247
    BNE +31 ; ahn8_fs.c:2952      BNE L_343
.org 0x4249
    LDI16 RP0,0x0004 ; ahn8_fs.c:2954      LDI16 RP0,4
.org 0x424D
    ADD16 RP0,RP3 ; ahn8_fs.c:2955      ADD16 RP0,RP3
.org 0x424F
    PUSH16 RP0 ; ahn8_fs.c:2956      PUSH16 RP0
.org 0x4251
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2957      LDI16 RP0,g_current_544
.org 0x4255
    PUSH16 RP0 ; ahn8_fs.c:2958      PUSH16 RP0
.org 0x4257
    CALL 0x39F7 ; ahn8_fs.c:2959      CALL fn_eq32_60
.org 0x425A
    ADJSP +4 ; ahn8_fs.c:2960      ADJSP +4
.org 0x425C
    OR R0,R1 ; ahn8_fs.c:2961      OR R0,R1
.org 0x425E
    LDI16 RP0,0x0000 ; ahn8_fs.c:2962      LDI16 RP0,0
.org 0x4262
    BEQ +2 ; ahn8_fs.c:2963      BEQ +2
.org 0x4264
    INC16 RP0 ; ahn8_fs.c:2964      INC16 RP0
.org 0x4266
    JR +4 ; ahn8_fs.c:2965      JR L_344
.org 0x4268
    LDI16 RP0,0x0001 ; ahn8_fs.c:2967      LDI16 RP0,1
.org 0x426C
    OR R0,R1 ; ahn8_fs.c:2969      OR R0,R1
.org 0x426E
    BEQ +6 ; ahn8_fs.c:2970      BEQ L_341
.org 0x4270
    LDI16 RP0,0x0102 ; ahn8_fs.c:2972      LDI16 RP0,0x0102
.org 0x4274
    JR +69 ; ahn8_fs.c:2973      JR L_320
.org 0x4276
    LD16 RP0,[0x8BF9] ; ahn8_fs.c:2976      LD16 RP0,[g_chain_left_560]
.org 0x427A
    OR R0,R1 ; ahn8_fs.c:2977      OR R0,R1
.org 0x427C
    BNE +6 ; ahn8_fs.c:2978      BNE L_345
.org 0x427E
    LDI16 RP0,0x0104 ; ahn8_fs.c:2980      LDI16 RP0,0x0104
.org 0x4282
    JR +55 ; ahn8_fs.c:2981      JR L_320
.org 0x4284
    LD16 RP0,[0x8BF9] ; ahn8_fs.c:2984      LD16 RP0,[g_chain_left_560]
.org 0x4288
    DEC16 RP0 ; ahn8_fs.c:2985      DEC16 RP0
.org 0x428A
    ST16 [0x8BF9],RP0 ; ahn8_fs.c:2986      ST16 [g_chain_left_560+0],RP0
.org 0x428E
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:2988      LDI16 RP0,g_current_544
.org 0x4292
    PUSH16 RP0 ; ahn8_fs.c:2989      PUSH16 RP0
.org 0x4294
    LDI16 RP0,0x0004 ; ahn8_fs.c:2990      LDI16 RP0,4
.org 0x4298
    ADD16 RP0,RP3 ; ahn8_fs.c:2991      ADD16 RP0,RP3
.org 0x429A
    PUSH16 RP0 ; ahn8_fs.c:2992      PUSH16 RP0
.org 0x429C
    CALL 0x39A7 ; ahn8_fs.c:2993      CALL fn_copy32_59
.org 0x429F
    ADJSP +4 ; ahn8_fs.c:2994      ADJSP +4
.org 0x42A1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2995      LDI16 RP0,0x0000
.org 0x42A5
    ST16 [0x8BF5],RP0 ; ahn8_fs.c:2996      ST16 [g_within_556+0],RP0
.org 0x42A9
    LDI16 RP0,0x0000 ; ahn8_fs.c:2997      LDI16 RP0,0x0000
.org 0x42AD
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:2998      ST16 [g_offset_558+0],RP0
.org 0x42B1
    LDI16 RP0,0x0000 ; ahn8_fs.c:2999      LDI16 RP0,0x0000
.org 0x42B5
    JR +4 ; ahn8_fs.c:3000      JR L_320
.org 0x42B7
    LDI16 RP0,0x0000 ; ahn8_fs.c:3002      LDI16 RP0,0
.org 0x42BB
    LDI16 RP1,0x000C ; ahn8_fs.c:3004      LDI16 RP1,12
.org 0x42BF
    ADD16 RP3,RP1 ; ahn8_fs.c:3005      ADD16 RP3,RP1
.org 0x42C1
    RET ; ahn8_fs.c:3006      RET
.org 0x42C2
    LDI16 RP1,0x0008 ; ahn8_fs.c:3010      LDI16 RP1,8
.org 0x42C6
    SUB16 RP3,RP1 ; ahn8_fs.c:3011      SUB16 RP3,RP1
.org 0x42C8
    LDI16 RP1,0xA000 ; ahn8_fs.c:3012      LDI16 RP1,0xA000
.org 0x42CC
    CMP16 RP3,RP1 ; ahn8_fs.c:3013      CMP16 RP3,RP1
.org 0x42CE
    BHS +3 ; ahn8_fs.c:3014      BHS +3
.org 0x42D0
    JMP 0x43E7 ; ahn8_fs.c:3015      JMP __frame_fault
.org 0x42D3
    LD16 RP0,[0x8BF7] ; ahn8_fs.c:3020      LD16 RP0,[g_offset_558]
.org 0x42D7
    LDI16 RP1,0x0200 ; ahn8_fs.c:3021      LDI16 RP1,0x0200
.org 0x42DB
    CMP16 RP0,RP1 ; ahn8_fs.c:3022      CMP16 RP0,RP1
.org 0x42DD
    BNE +48 ; ahn8_fs.c:3023      BNE L_352
.org 0x42DF
    LDI16 RP0,0x0000 ; ahn8_fs.c:3026      LDI16 RP0,0x0000
.org 0x42E3
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:3027      ST16 [g_offset_558+0],RP0
.org 0x42E7
    LD16 RP0,[0x8BF5] ; ahn8_fs.c:3028      LD16 RP0,[g_within_556]
.org 0x42EB
    INC16 RP0 ; ahn8_fs.c:3029      INC16 RP0
.org 0x42ED
    ST16 [0x8BF5],RP0 ; ahn8_fs.c:3030      ST16 [g_within_556+0],RP0
.org 0x42F1
    LD16 RP0,[0x8BF5] ; ahn8_fs.c:3032      LD16 RP0,[g_within_556]
.org 0x42F5
    LD16 RP1,[0x8BF1] ; ahn8_fs.c:3033      LD16 RP1,[g_spc_552]
.org 0x42F9
    CMP16 RP0,RP1 ; ahn8_fs.c:3034      CMP16 RP0,RP1
.org 0x42FB
    BLO +18 ; ahn8_fs.c:3035      BLO L_355
.org 0x42FD
    CALL 0x40A7 ; ahn8_fs.c:3037      CALL fn_next_cluster_70
.org 0x4300
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3038      STXI16 [RP3+4],RP0
.org 0x4303
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3039      LDXI16 RP0,[RP3+4]
.org 0x4306
    OR R0,R1 ; ahn8_fs.c:3040      OR R0,R1
.org 0x4308
    BEQ +5 ; ahn8_fs.c:3041      BEQ L_358
.org 0x430A
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3043      LDXI16 RP0,[RP3+4]
.org 0x430D
    JR +39 ; ahn8_fs.c:3044      JR L_347
.org 0x430F
    MOV16 RP0,RP3 ; ahn8_fs.c:3051      MOV16 RP0,RP3
.org 0x4311
    PUSH16 RP0 ; ahn8_fs.c:3052      PUSH16 RP0
.org 0x4313
    CALL 0x3F81 ; ahn8_fs.c:3053      CALL fn_first_sector_69
.org 0x4316
    ADJSP +2 ; ahn8_fs.c:3054      ADJSP +2
.org 0x4318
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3055      STXI16 [RP3+4],RP0
.org 0x431B
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3056      LDXI16 RP0,[RP3+4]
.org 0x431E
    OR R0,R1 ; ahn8_fs.c:3057      OR R0,R1
.org 0x4320
    BEQ +5 ; ahn8_fs.c:3058      BEQ L_360
.org 0x4322
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3060      LDXI16 RP0,[RP3+4]
.org 0x4325
    JR +15 ; ahn8_fs.c:3061      JR L_347
.org 0x4327
    MOV16 RP0,RP3 ; ahn8_fs.c:3064      MOV16 RP0,RP3
.org 0x4329
    PUSH16 RP0 ; ahn8_fs.c:3065      PUSH16 RP0
.org 0x432B
    CALL 0x3E3B ; ahn8_fs.c:3066      CALL fn_block_67
.org 0x432E
    ADJSP +2 ; ahn8_fs.c:3067      ADJSP +2
.org 0x4330
    JR +4 ; ahn8_fs.c:3068      JR L_347
.org 0x4332
    LDI16 RP0,0x0000 ; ahn8_fs.c:3070      LDI16 RP0,0
.org 0x4336
    LDI16 RP1,0x0008 ; ahn8_fs.c:3072      LDI16 RP1,8
.org 0x433A
    ADD16 RP3,RP1 ; ahn8_fs.c:3073      ADD16 RP3,RP1
.org 0x433C
    RET ; ahn8_fs.c:3074      RET
.org 0x433D
    LDI16 RP1,0x000C ; ahn8_fs.c:3078      LDI16 RP1,12
.org 0x4341
    SUB16 RP3,RP1 ; ahn8_fs.c:3079      SUB16 RP3,RP1
.org 0x4343
    LDI16 RP1,0xA000 ; ahn8_fs.c:3080      LDI16 RP1,0xA000
.org 0x4347
    CMP16 RP3,RP1 ; ahn8_fs.c:3081      CMP16 RP3,RP1
.org 0x4349
    BHS +3 ; ahn8_fs.c:3082      BHS +3
.org 0x434B
    JMP 0x43E7 ; ahn8_fs.c:3083      JMP __frame_fault
.org 0x434E
    LDS16 RP0,[SP+6] ; ahn8_fs.c:3084      LDS16 RP0,[SP+6]
.org 0x4351
    STXI16 [RP3+0],RP0 ; ahn8_fs.c:3085      STXI16 [RP3+0],RP0
.org 0x4354
    LDS16 RP0,[SP+4] ; ahn8_fs.c:3086      LDS16 RP0,[SP+4]
.org 0x4357
    STXI16 [RP3+2],RP0 ; ahn8_fs.c:3087      STXI16 [RP3+2],RP0
.org 0x435A
    LDS16 RP0,[SP+2] ; ahn8_fs.c:3088      LDS16 RP0,[SP+2]
.org 0x435D
    STXI16 [RP3+4],RP0 ; ahn8_fs.c:3089      STXI16 [RP3+4],RP0
.org 0x4360
    LD R0,[0x8BFB] ; ahn8_fs.c:3092      LD R0,[g_mounted_562]
.org 0x4364
    LDI R1,0x00 ; ahn8_fs.c:3093      LDI R1,0
.org 0x4367
    OR R0,R1 ; ahn8_fs.c:3094      OR R0,R1
.org 0x4369
    LDI16 RP0,0x0000 ; ahn8_fs.c:3095      LDI16 RP0,0
.org 0x436D
    BNE +2 ; ahn8_fs.c:3096      BNE +2
.org 0x436F
    INC16 RP0 ; ahn8_fs.c:3097      INC16 RP0
.org 0x4371
    OR R0,R1 ; ahn8_fs.c:3098      OR R0,R1
.org 0x4373
    BEQ +6 ; ahn8_fs.c:3099      BEQ L_365
.org 0x4375
    LDI16 RP0,0x0103 ; ahn8_fs.c:3101      LDI16 RP0,0x0103
.org 0x4379
    JR +101 ; ahn8_fs.c:3102      JR L_362
.org 0x437B
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:3105      LDI16 RP0,g_current_544
.org 0x437F
    PUSH16 RP0 ; ahn8_fs.c:3106      PUSH16 RP0
.org 0x4381
    LDXI16 RP0,[RP3+0] ; ahn8_fs.c:3107      LDXI16 RP0,[RP3+0]
.org 0x4384
    PUSH16 RP0 ; ahn8_fs.c:3108      PUSH16 RP0
.org 0x4386
    LDXI16 RP0,[RP3+2] ; ahn8_fs.c:3109      LDXI16 RP0,[RP3+2]
.org 0x4389
    PUSH16 RP0 ; ahn8_fs.c:3110      PUSH16 RP0
.org 0x438B
    CALL 0x395B ; ahn8_fs.c:3111      CALL fn_set32_58
.org 0x438E
    ADJSP +6 ; ahn8_fs.c:3112      ADJSP +6
.org 0x4390
    LDI16 RP0,0x8BE9 ; ahn8_fs.c:3114      LDI16 RP0,g_current_544
.org 0x4394
    PUSH16 RP0 ; ahn8_fs.c:3115      PUSH16 RP0
.org 0x4396
    CALL 0x3EEC ; ahn8_fs.c:3116      CALL fn_legal_cluster_68
.org 0x4399
    ADJSP +2 ; ahn8_fs.c:3117      ADJSP +2
.org 0x439B
    OR R0,R1 ; ahn8_fs.c:3118      OR R0,R1
.org 0x439D
    LDI16 RP0,0x0000 ; ahn8_fs.c:3119      LDI16 RP0,0
.org 0x43A1
    BNE +2 ; ahn8_fs.c:3120      BNE +2
.org 0x43A3
    INC16 RP0 ; ahn8_fs.c:3121      INC16 RP0
.org 0x43A5
    OR R0,R1 ; ahn8_fs.c:3122      OR R0,R1
.org 0x43A7
    BEQ +14 ; ahn8_fs.c:3123      BEQ L_367
.org 0x43A9
    LDI16 RP0,0x0000 ; ahn8_fs.c:3125      LDI16 RP0,0x0000
.org 0x43AD
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:3126      ST16 [g_mode_554+0],RP0
.org 0x43B1
    LDI16 RP0,0x0102 ; ahn8_fs.c:3127      LDI16 RP0,0x0102
.org 0x43B5
    JR +41 ; ahn8_fs.c:3128      JR L_362
.org 0x43B7
    LDXI16 RP0,[RP3+4] ; ahn8_fs.c:3132      LDXI16 RP0,[RP3+4]
.org 0x43BA
    ST16 [0x8BF3],RP0 ; ahn8_fs.c:3133      ST16 [g_mode_554+0],RP0
.org 0x43BE
    LDI16 RP0,0x0000 ; ahn8_fs.c:3134      LDI16 RP0,0x0000
.org 0x43C2
    ST16 [0x8BF5],RP0 ; ahn8_fs.c:3135      ST16 [g_within_556+0],RP0
.org 0x43C6
    LDI16 RP0,0x0000 ; ahn8_fs.c:3136      LDI16 RP0,0x0000
.org 0x43CA
    ST16 [0x8BF7],RP0 ; ahn8_fs.c:3137      ST16 [g_offset_558+0],RP0
.org 0x43CE
    LDI16 RP0,0x0FFF ; ahn8_fs.c:3138      LDI16 RP0,0x0FFF
.org 0x43D2
    ST16 [0x8BF9],RP0 ; ahn8_fs.c:3139      ST16 [g_chain_left_560+0],RP0
.org 0x43D6
    LDI16 RP0,0x0000 ; ahn8_fs.c:3140      LDI16 RP0,0x0000
.org 0x43DA
    JR +4 ; ahn8_fs.c:3141      JR L_362
.org 0x43DC
    LDI16 RP0,0x0000 ; ahn8_fs.c:3143      LDI16 RP0,0
.org 0x43E0
    LDI16 RP1,0x000C ; ahn8_fs.c:3145      LDI16 RP1,12
.org 0x43E4
    ADD16 RP3,RP1 ; ahn8_fs.c:3146      ADD16 RP3,RP1
.org 0x43E6
    RET ; ahn8_fs.c:3147      RET
.org 0x43E7
    HALT ; ahn8_fs.c:3149      HALT
.org 0x43E8
    JR -3 ; ahn8_fs.c:3150      JR __frame_fault
.org 0x43EA
    LDI16 RP0,0x0002 ; ahn8_fs_write.c:46      LDI16 RP0,0x0002
.org 0x43EE
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:47      ST16 [g_parent_1046+0],RP0
.org 0x43F2
    RET ; ahn8_fs_write.c:48      RET
.org 0x43F3
    LDI16 RP1,0x000E ; ahn8_fs_write.c:52      LDI16 RP1,14
.org 0x43F7
    SUB16 RP3,RP1 ; ahn8_fs_write.c:53      SUB16 RP3,RP1
.org 0x43F9
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:54      LDI16 RP1,0xA000
.org 0x43FD
    CMP16 RP3,RP1 ; ahn8_fs_write.c:55      CMP16 RP3,RP1
.org 0x43FF
    BHS +3 ; ahn8_fs_write.c:56      BHS +3
.org 0x4401
    JMP 0x6B09 ; ahn8_fs_write.c:57      JMP __frame_fault
.org 0x4404
    LDS16 RP0,[SP+8] ; ahn8_fs_write.c:58      LDS16 RP0,[SP+8]
.org 0x4407
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:59      STXI16 [RP3+0],RP0
.org 0x440A
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:60      LDS16 RP0,[SP+6]
.org 0x440D
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:61      STXI16 [RP3+2],RP0
.org 0x4410
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:62      LDS16 RP0,[SP+4]
.org 0x4413
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:63      STXI16 [RP3+4],RP0
.org 0x4416
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:64      LDS16 RP0,[SP+2]
.org 0x4419
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:65      STXI16 [RP3+6],RP0
.org 0x441C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:68      LDXI16 RP0,[RP3+0]
.org 0x441F
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:69      ST16 [g_parent_1046+0],RP0
.org 0x4423
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:70      LDXI16 RP0,[RP3+2]
.org 0x4426
    PUSH16 RP0 ; ahn8_fs_write.c:71      PUSH16 RP0
.org 0x4428
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:72      LDXI16 RP0,[RP3+4]
.org 0x442B
    PUSH16 RP0 ; ahn8_fs_write.c:73      PUSH16 RP0
.org 0x442D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:74      LDXI16 RP0,[RP3+6]
.org 0x4430
    PUSH16 RP0 ; ahn8_fs_write.c:75      PUSH16 RP0
.org 0x4432
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:76      LDI16 RP0,0x0000
.org 0x4436
    PUSH16 RP0 ; ahn8_fs_write.c:77      PUSH16 RP0
.org 0x4438
    CALL 0x6247 ; ahn8_fs_write.c:78      CALL fn_store_72
.org 0x443B
    ADJSP +8 ; ahn8_fs_write.c:79      ADJSP +8
.org 0x443D
    JR +4 ; ahn8_fs_write.c:80      JR L_1
.org 0x443F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:82      LDI16 RP0,0
.org 0x4443
    LDI16 RP1,0x000E ; ahn8_fs_write.c:84      LDI16 RP1,14
.org 0x4447
    ADD16 RP3,RP1 ; ahn8_fs_write.c:85      ADD16 RP3,RP1
.org 0x4449
    RET ; ahn8_fs_write.c:86      RET
.org 0x444A
    LDI16 RP1,0x000E ; ahn8_fs_write.c:90      LDI16 RP1,14
.org 0x444E
    SUB16 RP3,RP1 ; ahn8_fs_write.c:91      SUB16 RP3,RP1
.org 0x4450
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:92      LDI16 RP1,0xA000
.org 0x4454
    CMP16 RP3,RP1 ; ahn8_fs_write.c:93      CMP16 RP3,RP1
.org 0x4456
    BHS +3 ; ahn8_fs_write.c:94      BHS +3
.org 0x4458
    JMP 0x6B09 ; ahn8_fs_write.c:95      JMP __frame_fault
.org 0x445B
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:96      LDS16 RP0,[SP+6]
.org 0x445E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:97      STXI16 [RP3+0],RP0
.org 0x4461
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:98      LDS16 RP0,[SP+4]
.org 0x4464
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:99      STXI16 [RP3+2],RP0
.org 0x4467
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:100      LDS16 RP0,[SP+2]
.org 0x446A
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:101      STXI16 [RP3+4],RP0
.org 0x446D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:108      LDXI16 RP0,[RP3+0]
.org 0x4470
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:109      ST16 [g_parent_1046+0],RP0
.org 0x4474
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:110      LDXI16 RP0,[RP3+2]
.org 0x4477
    PUSH16 RP0 ; ahn8_fs_write.c:111      PUSH16 RP0
.org 0x4479
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:112      LDI16 RP0,g_oldname_1024
.org 0x447D
    PUSH16 RP0 ; ahn8_fs_write.c:113      PUSH16 RP0
.org 0x447F
    CALL 0x578F ; ahn8_fs_write.c:114      CALL fn_name83_66
.org 0x4482
    ADJSP +4 ; ahn8_fs_write.c:115      ADJSP +4
.org 0x4484
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:116      STXI16 [RP3+6],RP0
.org 0x4487
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:117      LDXI16 RP0,[RP3+6]
.org 0x448A
    OR R0,R1 ; ahn8_fs_write.c:118      OR R0,R1
.org 0x448C
    BEQ +6 ; ahn8_fs_write.c:119      BEQ L_11
.org 0x448E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:121      LDXI16 RP0,[RP3+6]
.org 0x4491
    JMP 0x45BD ; ahn8_fs_write.c:122      JMP L_4
.org 0x4494
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:125      LDXI16 RP0,[RP3+4]
.org 0x4497
    PUSH16 RP0 ; ahn8_fs_write.c:126      PUSH16 RP0
.org 0x4499
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:127      LDI16 RP0,g_newname_1035
.org 0x449D
    PUSH16 RP0 ; ahn8_fs_write.c:128      PUSH16 RP0
.org 0x449F
    CALL 0x578F ; ahn8_fs_write.c:129      CALL fn_name83_66
.org 0x44A2
    ADJSP +4 ; ahn8_fs_write.c:130      ADJSP +4
.org 0x44A4
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:131      STXI16 [RP3+6],RP0
.org 0x44A7
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:132      LDXI16 RP0,[RP3+6]
.org 0x44AA
    OR R0,R1 ; ahn8_fs_write.c:133      OR R0,R1
.org 0x44AC
    BEQ +6 ; ahn8_fs_write.c:134      BEQ L_13
.org 0x44AE
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:136      LDXI16 RP0,[RP3+6]
.org 0x44B1
    JMP 0x45BD ; ahn8_fs_write.c:137      JMP L_4
.org 0x44B4
    CALL 0x52E4 ; ahn8_fs_write.c:140      CALL fn_profile_65
.org 0x44B7
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:141      STXI16 [RP3+6],RP0
.org 0x44BA
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:142      LDXI16 RP0,[RP3+6]
.org 0x44BD
    OR R0,R1 ; ahn8_fs_write.c:143      OR R0,R1
.org 0x44BF
    BEQ +6 ; ahn8_fs_write.c:144      BEQ L_15
.org 0x44C1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:146      LDXI16 RP0,[RP3+6]
.org 0x44C4
    JMP 0x45BD ; ahn8_fs_write.c:147      JMP L_4
.org 0x44C7
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:149      LDI16 RP0,g_oldname_1024
.org 0x44CB
    PUSH16 RP0 ; ahn8_fs_write.c:150      PUSH16 RP0
.org 0x44CD
    CALL 0x5A7A ; ahn8_fs_write.c:151      CALL fn_find_67
.org 0x44D0
    ADJSP +2 ; ahn8_fs_write.c:152      ADJSP +2
.org 0x44D2
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:153      STXI16 [RP3+6],RP0
.org 0x44D5
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:154      LDXI16 RP0,[RP3+6]
.org 0x44D8
    OR R0,R1 ; ahn8_fs_write.c:155      OR R0,R1
.org 0x44DA
    BEQ +6 ; ahn8_fs_write.c:156      BEQ L_17
.org 0x44DC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:158      LDXI16 RP0,[RP3+6]
.org 0x44DF
    JMP 0x45BD ; ahn8_fs_write.c:159      JMP L_4
.org 0x44E2
    CALL 0x5D76 ; ahn8_fs_write.c:162      CALL fn_writable_entry_68
.org 0x44E5
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:163      STXI16 [RP3+6],RP0
.org 0x44E8
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:164      LDXI16 RP0,[RP3+6]
.org 0x44EB
    OR R0,R1 ; ahn8_fs_write.c:165      OR R0,R1
.org 0x44ED
    BEQ +6 ; ahn8_fs_write.c:166      BEQ L_19
.org 0x44EF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:168      LDXI16 RP0,[RP3+6]
.org 0x44F2
    JMP 0x45BD ; ahn8_fs_write.c:169      JMP L_4
.org 0x44F5
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:171      LD16 RP0,[g_slot_1048]
.org 0x44F9
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:172      STXI16 [RP3+8],RP0
.org 0x44FC
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:173      LD16 RP0,[g_dir_cluster_1054]
.org 0x4500
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:174      STXI16 [RP3+12],RP0
.org 0x4503
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:176      LDI16 RP0,g_newname_1035
.org 0x4507
    PUSH16 RP0 ; ahn8_fs_write.c:177      PUSH16 RP0
.org 0x4509
    CALL 0x5A7A ; ahn8_fs_write.c:178      CALL fn_find_67
.org 0x450C
    ADJSP +2 ; ahn8_fs_write.c:179      ADJSP +2
.org 0x450E
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:180      STXI16 [RP3+6],RP0
.org 0x4511
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:181      LDXI16 RP0,[RP3+6]
.org 0x4514
    OR R0,R1 ; ahn8_fs_write.c:182      OR R0,R1
.org 0x4516
    BEQ +6 ; ahn8_fs_write.c:183      BEQ L_21
.org 0x4518
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:185      LDXI16 RP0,[RP3+6]
.org 0x451B
    JMP 0x45BD ; ahn8_fs_write.c:186      JMP L_4
.org 0x451E
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:188      LD16 RP0,[g_slot_1048]
.org 0x4522
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:189      LDI16 RP1,0x0200
.org 0x4526
    CMP16 RP0,RP1 ; ahn8_fs_write.c:190      CMP16 RP0,RP1
.org 0x4528
    BEQ +7 ; ahn8_fs_write.c:191      BEQ L_23
.org 0x452A
    LDI16 RP0,0x0108 ; ahn8_fs_write.c:193      LDI16 RP0,0x0108
.org 0x452E
    JMP 0x45BD ; ahn8_fs_write.c:194      JMP L_4
.org 0x4531
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:197      LDI16 RP0,0x0460
.org 0x4535
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:198      LDXI16 RP1,[RP3+12]
.org 0x4538
    ADD16 RP0,RP1 ; ahn8_fs_write.c:199      ADD16 RP0,RP1
.org 0x453A
    PUSH16 RP0 ; ahn8_fs_write.c:200      PUSH16 RP0
.org 0x453C
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:201      LDI16 RP0,g_directory_512
.org 0x4540
    PUSH16 RP0 ; ahn8_fs_write.c:202      PUSH16 RP0
.org 0x4542
    CALL 0x4C09 ; ahn8_fs_write.c:203      CALL fn_rd_56
.org 0x4545
    ADJSP +4 ; ahn8_fs_write.c:204      ADJSP +4
.org 0x4547
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:205      STXI16 [RP3+6],RP0
.org 0x454A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:206      LDXI16 RP0,[RP3+6]
.org 0x454D
    OR R0,R1 ; ahn8_fs_write.c:207      OR R0,R1
.org 0x454F
    BEQ +5 ; ahn8_fs_write.c:208      BEQ L_25
.org 0x4551
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:210      LDXI16 RP0,[RP3+6]
.org 0x4554
    JR +103 ; ahn8_fs_write.c:211      JR L_4
.org 0x4556
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:214      LDI16 RP0,0x0000
.org 0x455A
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:215      STXI16 [RP3+10],RP0
.org 0x455D
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:217      LDXI16 RP0,[RP3+10]
.org 0x4560
    LDI16 RP1,0x000B ; ahn8_fs_write.c:218      LDI16 RP1,0x000B
.org 0x4564
    CMP16 RP0,RP1 ; ahn8_fs_write.c:219      CMP16 RP0,RP1
.org 0x4566
    BHS +57 ; ahn8_fs_write.c:220      BHS L_30
.org 0x4568
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:222      LDI16 RP0,g_directory_512
.org 0x456C
    PUSH16 RP0 ; ahn8_fs_write.c:223      PUSH16 RP0
.org 0x456E
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:224      LDXI16 RP0,[RP3+8]
.org 0x4571
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:225      LDXI16 RP1,[RP3+10]
.org 0x4574
    ADD16 RP0,RP1 ; ahn8_fs_write.c:226      ADD16 RP0,RP1
.org 0x4576
    MOV16 RP1,RP0 ; ahn8_fs_write.c:227      MOV16 RP1,RP0
.org 0x4578
    POP16 RP0 ; ahn8_fs_write.c:228      POP16 RP0
.org 0x457A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:229      ADD16 RP0,RP1
.org 0x457C
    PUSH16 RP0 ; ahn8_fs_write.c:230      PUSH16 RP0
.org 0x457E
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:231      LDI16 RP0,g_newname_1035
.org 0x4582
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:232      LDXI16 RP1,[RP3+10]
.org 0x4585
    ADD16 RP0,RP1 ; ahn8_fs_write.c:233      ADD16 RP0,RP1
.org 0x4587
    LDX R0,[RP0] ; ahn8_fs_write.c:234      LDX R0,[RP0]
.org 0x4589
    LDI R1,0x00 ; ahn8_fs_write.c:235      LDI R1,0
.org 0x458C
    LDI R1,0x00 ; ahn8_fs_write.c:236      LDI R1,0
.org 0x458F
    POP16 RP1 ; ahn8_fs_write.c:237      POP16 RP1
.org 0x4591
    STX [RP1],R0 ; ahn8_fs_write.c:238      STX [RP1],R0
.org 0x4593
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:240      LDXI16 RP0,[RP3+10]
.org 0x4596
    MOV16 RP2,RP0 ; ahn8_fs_write.c:241      MOV16 RP2,RP0
.org 0x4598
    INC16 RP0 ; ahn8_fs_write.c:242      INC16 RP0
.org 0x459A
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:243      STXI16 [RP3+10],RP0
.org 0x459D
    MOV16 RP0,RP2 ; ahn8_fs_write.c:244      MOV16 RP0,RP2
.org 0x459F
    JR -68 ; ahn8_fs_write.c:245      JR L_28
.org 0x45A1
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:249      LDI16 RP0,0x0460
.org 0x45A5
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:250      LDXI16 RP1,[RP3+12]
.org 0x45A8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:251      ADD16 RP0,RP1
.org 0x45AA
    PUSH16 RP0 ; ahn8_fs_write.c:252      PUSH16 RP0
.org 0x45AC
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:253      LDI16 RP0,g_directory_512
.org 0x45B0
    PUSH16 RP0 ; ahn8_fs_write.c:254      PUSH16 RP0
.org 0x45B2
    CALL 0x4C48 ; ahn8_fs_write.c:255      CALL fn_wr_57
.org 0x45B5
    ADJSP +4 ; ahn8_fs_write.c:256      ADJSP +4
.org 0x45B7
    JR +4 ; ahn8_fs_write.c:257      JR L_4
.org 0x45B9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:259      LDI16 RP0,0
.org 0x45BD
    LDI16 RP1,0x000E ; ahn8_fs_write.c:261      LDI16 RP1,14
.org 0x45C1
    ADD16 RP3,RP1 ; ahn8_fs_write.c:262      ADD16 RP3,RP1
.org 0x45C3
    RET ; ahn8_fs_write.c:263      RET
.org 0x45C4
    LDI16 RP1,0x000C ; ahn8_fs_write.c:267      LDI16 RP1,12
.org 0x45C8
    SUB16 RP3,RP1 ; ahn8_fs_write.c:268      SUB16 RP3,RP1
.org 0x45CA
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:269      LDI16 RP1,0xA000
.org 0x45CE
    CMP16 RP3,RP1 ; ahn8_fs_write.c:270      CMP16 RP3,RP1
.org 0x45D0
    BHS +3 ; ahn8_fs_write.c:271      BHS +3
.org 0x45D2
    JMP 0x6B09 ; ahn8_fs_write.c:272      JMP __frame_fault
.org 0x45D5
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:273      LDS16 RP0,[SP+4]
.org 0x45D8
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:274      STXI16 [RP3+0],RP0
.org 0x45DB
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:275      LDS16 RP0,[SP+2]
.org 0x45DE
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:276      STXI16 [RP3+2],RP0
.org 0x45E1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:279      LDXI16 RP0,[RP3+0]
.org 0x45E4
    PUSH16 RP0 ; ahn8_fs_write.c:280      PUSH16 RP0
.org 0x45E6
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:281      LDXI16 RP0,[RP3+2]
.org 0x45E9
    PUSH16 RP0 ; ahn8_fs_write.c:282      PUSH16 RP0
.org 0x45EB
    LDI16 RP0,0x4000 ; ahn8_fs_write.c:283      LDI16 RP0,0x4000
.org 0x45EF
    PUSH16 RP0 ; ahn8_fs_write.c:284      PUSH16 RP0
.org 0x45F1
    CALL 0x69FA ; ahn8_fs_write.c:285      CALL fn_remove_at_73
.org 0x45F4
    ADJSP +6 ; ahn8_fs_write.c:286      ADJSP +6
.org 0x45F6
    JR +4 ; ahn8_fs_write.c:287      JR L_31
.org 0x45F8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:289      LDI16 RP0,0
.org 0x45FC
    LDI16 RP1,0x000C ; ahn8_fs_write.c:291      LDI16 RP1,12
.org 0x4600
    ADD16 RP3,RP1 ; ahn8_fs_write.c:292      ADD16 RP3,RP1
.org 0x4602
    RET ; ahn8_fs_write.c:293      RET
.org 0x4603
    LDI16 RP1,0x000E ; ahn8_fs_write.c:297      LDI16 RP1,14
.org 0x4607
    SUB16 RP3,RP1 ; ahn8_fs_write.c:298      SUB16 RP3,RP1
.org 0x4609
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:299      LDI16 RP1,0xA000
.org 0x460D
    CMP16 RP3,RP1 ; ahn8_fs_write.c:300      CMP16 RP3,RP1
.org 0x460F
    BHS +3 ; ahn8_fs_write.c:301      BHS +3
.org 0x4611
    JMP 0x6B09 ; ahn8_fs_write.c:302      JMP __frame_fault
.org 0x4614
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:303      LDS16 RP0,[SP+4]
.org 0x4617
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:304      STXI16 [RP3+0],RP0
.org 0x461A
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:305      LDS16 RP0,[SP+2]
.org 0x461D
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:306      STXI16 [RP3+2],RP0
.org 0x4620
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:309      LDXI16 RP0,[RP3+0]
.org 0x4623
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:310      ST16 [g_parent_1046+0],RP0
.org 0x4627
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:311      LDXI16 RP0,[RP3+2]
.org 0x462A
    PUSH16 RP0 ; ahn8_fs_write.c:312      PUSH16 RP0
.org 0x462C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:313      LDI16 RP0,0x0000
.org 0x4630
    PUSH16 RP0 ; ahn8_fs_write.c:314      PUSH16 RP0
.org 0x4632
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:315      LDI16 RP0,0x0000
.org 0x4636
    PUSH16 RP0 ; ahn8_fs_write.c:316      PUSH16 RP0
.org 0x4638
    LDI16 RP0,0x0002 ; ahn8_fs_write.c:317      LDI16 RP0,0x0002
.org 0x463C
    PUSH16 RP0 ; ahn8_fs_write.c:318      PUSH16 RP0
.org 0x463E
    CALL 0x6247 ; ahn8_fs_write.c:319      CALL fn_store_72
.org 0x4641
    ADJSP +8 ; ahn8_fs_write.c:320      ADJSP +8
.org 0x4643
    JR +4 ; ahn8_fs_write.c:321      JR L_34
.org 0x4645
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:323      LDI16 RP0,0
.org 0x4649
    LDI16 RP1,0x000E ; ahn8_fs_write.c:325      LDI16 RP1,14
.org 0x464D
    ADD16 RP3,RP1 ; ahn8_fs_write.c:326      ADD16 RP3,RP1
.org 0x464F
    RET ; ahn8_fs_write.c:327      RET
.org 0x4650
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:331      LDI16 RP1,16
.org 0x4654
    SUB16 RP3,RP1 ; ahn8_fs_write.c:332      SUB16 RP3,RP1
.org 0x4656
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:333      LDI16 RP1,0xA000
.org 0x465A
    CMP16 RP3,RP1 ; ahn8_fs_write.c:334      CMP16 RP3,RP1
.org 0x465C
    BHS +3 ; ahn8_fs_write.c:335      BHS +3
.org 0x465E
    JMP 0x6B09 ; ahn8_fs_write.c:336      JMP __frame_fault
.org 0x4661
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:337      LDS16 RP0,[SP+4]
.org 0x4664
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:338      STXI16 [RP3+0],RP0
.org 0x4667
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:339      LDS16 RP0,[SP+2]
.org 0x466A
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:340      STXI16 [RP3+2],RP0
.org 0x466D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:349      LDXI16 RP0,[RP3+0]
.org 0x4670
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:350      ST16 [g_parent_1046+0],RP0
.org 0x4674
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:351      LDXI16 RP0,[RP3+2]
.org 0x4677
    PUSH16 RP0 ; ahn8_fs_write.c:352      PUSH16 RP0
.org 0x4679
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:353      LDI16 RP0,g_oldname_1024
.org 0x467D
    PUSH16 RP0 ; ahn8_fs_write.c:354      PUSH16 RP0
.org 0x467F
    CALL 0x578F ; ahn8_fs_write.c:355      CALL fn_name83_66
.org 0x4682
    ADJSP +4 ; ahn8_fs_write.c:356      ADJSP +4
.org 0x4684
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:357      STXI16 [RP3+4],RP0
.org 0x4687
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:358      LDXI16 RP0,[RP3+4]
.org 0x468A
    OR R0,R1 ; ahn8_fs_write.c:359      OR R0,R1
.org 0x468C
    BEQ +6 ; ahn8_fs_write.c:360      BEQ L_46
.org 0x468E
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:362      LDXI16 RP0,[RP3+4]
.org 0x4691
    JMP 0x4C02 ; ahn8_fs_write.c:363      JMP L_37
.org 0x4694
    CALL 0x52E4 ; ahn8_fs_write.c:366      CALL fn_profile_65
.org 0x4697
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:367      STXI16 [RP3+4],RP0
.org 0x469A
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:368      LDXI16 RP0,[RP3+4]
.org 0x469D
    OR R0,R1 ; ahn8_fs_write.c:369      OR R0,R1
.org 0x469F
    BEQ +6 ; ahn8_fs_write.c:370      BEQ L_48
.org 0x46A1
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:372      LDXI16 RP0,[RP3+4]
.org 0x46A4
    JMP 0x4C02 ; ahn8_fs_write.c:373      JMP L_37
.org 0x46A7
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:375      LDI16 RP0,g_oldname_1024
.org 0x46AB
    PUSH16 RP0 ; ahn8_fs_write.c:376      PUSH16 RP0
.org 0x46AD
    CALL 0x5A7A ; ahn8_fs_write.c:377      CALL fn_find_67
.org 0x46B0
    ADJSP +2 ; ahn8_fs_write.c:378      ADJSP +2
.org 0x46B2
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:379      STXI16 [RP3+4],RP0
.org 0x46B5
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:380      LDXI16 RP0,[RP3+4]
.org 0x46B8
    OR R0,R1 ; ahn8_fs_write.c:381      OR R0,R1
.org 0x46BA
    BEQ +6 ; ahn8_fs_write.c:382      BEQ L_50
.org 0x46BC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:384      LDXI16 RP0,[RP3+4]
.org 0x46BF
    JMP 0x4C02 ; ahn8_fs_write.c:385      JMP L_37
.org 0x46C2
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:388      LD16 RP0,[g_slot_1048]
.org 0x46C6
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:389      LDI16 RP1,0x0200
.org 0x46CA
    CMP16 RP0,RP1 ; ahn8_fs_write.c:390      CMP16 RP0,RP1
.org 0x46CC
    BNE +7 ; ahn8_fs_write.c:391      BNE L_52
.org 0x46CE
    LDI16 RP0,0x0107 ; ahn8_fs_write.c:393      LDI16 RP0,0x0107
.org 0x46D2
    JMP 0x4C02 ; ahn8_fs_write.c:394      JMP L_37
.org 0x46D5
    LD16 RP0,[0x9019] ; ahn8_fs_write.c:397      LD16 RP0,[g_associated_lfn_1052]
.org 0x46D9
    OR R0,R1 ; ahn8_fs_write.c:398      OR R0,R1
.org 0x46DB
    BNE +61 ; ahn8_fs_write.c:399      BNE L_58
.org 0x46DD
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:401      LDI16 RP0,g_directory_512
.org 0x46E1
    PUSH16 RP0 ; ahn8_fs_write.c:402      PUSH16 RP0
.org 0x46E3
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:403      LD16 RP0,[g_slot_1048]
.org 0x46E7
    LDI16 RP1,0x000B ; ahn8_fs_write.c:404      LDI16 RP1,0x000B
.org 0x46EB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:405      ADD16 RP0,RP1
.org 0x46ED
    MOV16 RP1,RP0 ; ahn8_fs_write.c:406      MOV16 RP1,RP0
.org 0x46EF
    POP16 RP0 ; ahn8_fs_write.c:407      POP16 RP0
.org 0x46F1
    ADD16 RP0,RP1 ; ahn8_fs_write.c:408      ADD16 RP0,RP1
.org 0x46F3
    LDX R0,[RP0] ; ahn8_fs_write.c:409      LDX R0,[RP0]
.org 0x46F5
    LDI R1,0x00 ; ahn8_fs_write.c:410      LDI R1,0
.org 0x46F8
    ANDI R0,0x1F ; ahn8_fs_write.c:411      ANDI R0,31
.org 0x46FB
    LDI R1,0x00 ; ahn8_fs_write.c:412      LDI R1,0
.org 0x46FE
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:413      LDI16 RP1,0x0010
.org 0x4702
    CMP16 RP0,RP1 ; ahn8_fs_write.c:414      CMP16 RP0,RP1
.org 0x4704
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:415      LDI16 RP0,1
.org 0x4708
    BNE +4 ; ahn8_fs_write.c:416      BNE +4
.org 0x470A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:417      LDI16 RP0,0
.org 0x470E
    OR R0,R1 ; ahn8_fs_write.c:418      OR R0,R1
.org 0x4710
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:419      LDI16 RP0,0
.org 0x4714
    BEQ +2 ; ahn8_fs_write.c:420      BEQ +2
.org 0x4716
    INC16 RP0 ; ahn8_fs_write.c:421      INC16 RP0
.org 0x4718
    JR +4 ; ahn8_fs_write.c:422      JR L_59
.org 0x471A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:424      LDI16 RP0,1
.org 0x471E
    OR R0,R1 ; ahn8_fs_write.c:426      OR R0,R1
.org 0x4720
    BNE +35 ; ahn8_fs_write.c:427      BNE L_56
.org 0x4722
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:429      LDI16 RP0,g_directory_512
.org 0x4726
    PUSH16 RP0 ; ahn8_fs_write.c:430      PUSH16 RP0
.org 0x4728
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:431      LD16 RP0,[g_slot_1048]
.org 0x472C
    LDI16 RP1,0x0014 ; ahn8_fs_write.c:432      LDI16 RP1,0x0014
.org 0x4730
    ADD16 RP0,RP1 ; ahn8_fs_write.c:433      ADD16 RP0,RP1
.org 0x4732
    PUSH16 RP0 ; ahn8_fs_write.c:434      PUSH16 RP0
.org 0x4734
    CALL 0x4C87 ; ahn8_fs_write.c:435      CALL fn_w_58
.org 0x4737
    ADJSP +4 ; ahn8_fs_write.c:436      ADJSP +4
.org 0x4739
    OR R0,R1 ; ahn8_fs_write.c:437      OR R0,R1
.org 0x473B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:438      LDI16 RP0,0
.org 0x473F
    BEQ +2 ; ahn8_fs_write.c:439      BEQ +2
.org 0x4741
    INC16 RP0 ; ahn8_fs_write.c:440      INC16 RP0
.org 0x4743
    JR +4 ; ahn8_fs_write.c:441      JR L_57
.org 0x4745
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:443      LDI16 RP0,1
.org 0x4749
    OR R0,R1 ; ahn8_fs_write.c:445      OR R0,R1
.org 0x474B
    BEQ +7 ; ahn8_fs_write.c:446      BEQ L_54
.org 0x474D
    LDI16 RP0,0x010A ; ahn8_fs_write.c:448      LDI16 RP0,0x010A
.org 0x4751
    JMP 0x4C02 ; ahn8_fs_write.c:449      JMP L_37
.org 0x4754
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:452      LD16 RP0,[g_slot_1048]
.org 0x4758
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:453      STXI16 [RP3+8],RP0
.org 0x475B
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:454      LD16 RP0,[g_dir_cluster_1054]
.org 0x475F
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:455      STXI16 [RP3+10],RP0
.org 0x4762
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:456      LDI16 RP0,g_directory_512
.org 0x4766
    PUSH16 RP0 ; ahn8_fs_write.c:457      PUSH16 RP0
.org 0x4768
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:458      LDXI16 RP0,[RP3+8]
.org 0x476B
    LDI16 RP1,0x001A ; ahn8_fs_write.c:459      LDI16 RP1,0x001A
.org 0x476F
    ADD16 RP0,RP1 ; ahn8_fs_write.c:460      ADD16 RP0,RP1
.org 0x4771
    PUSH16 RP0 ; ahn8_fs_write.c:461      PUSH16 RP0
.org 0x4773
    CALL 0x4C87 ; ahn8_fs_write.c:462      CALL fn_w_58
.org 0x4776
    ADJSP +4 ; ahn8_fs_write.c:463      ADJSP +4
.org 0x4778
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:464      STXI16 [RP3+6],RP0
.org 0x477B
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:466      LDXI16 RP0,[RP3+6]
.org 0x477E
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:467      LDI16 RP1,0x0003
.org 0x4782
    CMP16 RP0,RP1 ; ahn8_fs_write.c:468      CMP16 RP0,RP1
.org 0x4784
    BLO +30 ; ahn8_fs_write.c:469      BLO L_64
.org 0x4786
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:471      LDXI16 RP0,[RP3+6]
.org 0x4789
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:472      LDXI16 RP1,[RP3+0]
.org 0x478C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:473      CMP16 RP0,RP1
.org 0x478E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:474      LDI16 RP0,1
.org 0x4792
    BEQ +4 ; ahn8_fs_write.c:475      BEQ +4
.org 0x4794
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:476      LDI16 RP0,0
.org 0x4798
    OR R0,R1 ; ahn8_fs_write.c:477      OR R0,R1
.org 0x479A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:478      LDI16 RP0,0
.org 0x479E
    BEQ +2 ; ahn8_fs_write.c:479      BEQ +2
.org 0x47A0
    INC16 RP0 ; ahn8_fs_write.c:480      INC16 RP0
.org 0x47A2
    JR +4 ; ahn8_fs_write.c:481      JR L_65
.org 0x47A4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:483      LDI16 RP0,1
.org 0x47A8
    OR R0,R1 ; ahn8_fs_write.c:485      OR R0,R1
.org 0x47AA
    BNE +31 ; ahn8_fs_write.c:486      BNE L_62
.org 0x47AC
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:488      LDXI16 RP0,[RP3+6]
.org 0x47AF
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:489      LDI16 RP1,0x1000
.org 0x47B3
    CMP16 RP0,RP1 ; ahn8_fs_write.c:490      CMP16 RP0,RP1
.org 0x47B5
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:491      LDI16 RP0,1
.org 0x47B9
    BHS +4 ; ahn8_fs_write.c:492      BHS +4
.org 0x47BB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:493      LDI16 RP0,0
.org 0x47BF
    OR R0,R1 ; ahn8_fs_write.c:494      OR R0,R1
.org 0x47C1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:495      LDI16 RP0,0
.org 0x47C5
    BEQ +2 ; ahn8_fs_write.c:496      BEQ +2
.org 0x47C7
    INC16 RP0 ; ahn8_fs_write.c:497      INC16 RP0
.org 0x47C9
    JR +4 ; ahn8_fs_write.c:498      JR L_63
.org 0x47CB
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:500      LDI16 RP0,1
.org 0x47CF
    OR R0,R1 ; ahn8_fs_write.c:502      OR R0,R1
.org 0x47D1
    BEQ +7 ; ahn8_fs_write.c:503      BEQ L_60
.org 0x47D3
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:505      LDI16 RP0,0x0102
.org 0x47D7
    JMP 0x4C02 ; ahn8_fs_write.c:506      JMP L_37
.org 0x47DA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:509      LDI16 RP0,0x0000
.org 0x47DE
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:510      ST16 [g_oldcount_1142+0],RP0
.org 0x47E2
    LD16 RP0,[0x9073] ; ahn8_fs_write.c:513      LD16 RP0,[g_oldcount_1142]
.org 0x47E6
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:514      LDI16 RP1,0x0008
.org 0x47EA
    CMP16 RP0,RP1 ; ahn8_fs_write.c:515      CMP16 RP0,RP1
.org 0x47EC
    BEQ +30 ; ahn8_fs_write.c:516      BEQ L_73
.org 0x47EE
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:518      LDXI16 RP0,[RP3+6]
.org 0x47F1
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:519      LDXI16 RP1,[RP3+0]
.org 0x47F4
    CMP16 RP0,RP1 ; ahn8_fs_write.c:520      CMP16 RP0,RP1
.org 0x47F6
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:521      LDI16 RP0,1
.org 0x47FA
    BEQ +4 ; ahn8_fs_write.c:522      BEQ +4
.org 0x47FC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:523      LDI16 RP0,0
.org 0x4800
    OR R0,R1 ; ahn8_fs_write.c:524      OR R0,R1
.org 0x4802
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:525      LDI16 RP0,0
.org 0x4806
    BEQ +2 ; ahn8_fs_write.c:526      BEQ +2
.org 0x4808
    INC16 RP0 ; ahn8_fs_write.c:527      INC16 RP0
.org 0x480A
    JR +4 ; ahn8_fs_write.c:528      JR L_74
.org 0x480C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:530      LDI16 RP0,1
.org 0x4810
    OR R0,R1 ; ahn8_fs_write.c:532      OR R0,R1
.org 0x4812
    BEQ +7 ; ahn8_fs_write.c:533      BEQ L_71
.org 0x4814
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:535      LDI16 RP0,0x0102
.org 0x4818
    JMP 0x4C02 ; ahn8_fs_write.c:536      JMP L_37
.org 0x481B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:539      LDI16 RP0,0x0000
.org 0x481F
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:540      STXI16 [RP3+12],RP0
.org 0x4822
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:542      LDXI16 RP0,[RP3+12]
.org 0x4825
    LD16 RP1,[0x9073] ; ahn8_fs_write.c:543      LD16 RP1,[g_oldcount_1142]
.org 0x4829
    CMP16 RP0,RP1 ; ahn8_fs_write.c:544      CMP16 RP0,RP1
.org 0x482B
    BHS +41 ; ahn8_fs_write.c:545      BHS L_78
.org 0x482D
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:547      LDI16 RP0,g_oldchain_1078
.org 0x4831
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:548      LDXI16 RP1,[RP3+12]
.org 0x4834
    ADD16 RP1,RP1 ; ahn8_fs_write.c:549      ADD16 RP1,RP1
.org 0x4836
    ADD16 RP0,RP1 ; ahn8_fs_write.c:550      ADD16 RP0,RP1
.org 0x4838
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:551      LDX16 RP0,[RP0]
.org 0x483A
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:552      LDXI16 RP1,[RP3+6]
.org 0x483D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:553      CMP16 RP0,RP1
.org 0x483F
    BNE +7 ; ahn8_fs_write.c:554      BNE L_79
.org 0x4841
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:556      LDI16 RP0,0x0102
.org 0x4845
    JMP 0x4C02 ; ahn8_fs_write.c:557      JMP L_37
.org 0x4848
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:560      LDXI16 RP0,[RP3+12]
.org 0x484B
    MOV16 RP2,RP0 ; ahn8_fs_write.c:561      MOV16 RP2,RP0
.org 0x484D
    INC16 RP0 ; ahn8_fs_write.c:562      INC16 RP0
.org 0x484F
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:563      STXI16 [RP3+12],RP0
.org 0x4852
    MOV16 RP0,RP2 ; ahn8_fs_write.c:564      MOV16 RP0,RP2
.org 0x4854
    JR -52 ; ahn8_fs_write.c:565      JR L_76
.org 0x4856
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:569      LDXI16 RP0,[RP3+6]
.org 0x4859
    PUSH16 RP0 ; ahn8_fs_write.c:570      PUSH16 RP0
.org 0x485B
    LDI16 RP0,0x000E ; ahn8_fs_write.c:571      LDI16 RP0,14
.org 0x485F
    ADD16 RP0,RP3 ; ahn8_fs_write.c:572      ADD16 RP0,RP3
.org 0x4861
    PUSH16 RP0 ; ahn8_fs_write.c:573      PUSH16 RP0
.org 0x4863
    CALL 0x4DBE ; ahn8_fs_write.c:574      CALL fn_fat_get_62
.org 0x4866
    ADJSP +4 ; ahn8_fs_write.c:575      ADJSP +4
.org 0x4868
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:576      STXI16 [RP3+4],RP0
.org 0x486B
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:577      LDXI16 RP0,[RP3+4]
.org 0x486E
    OR R0,R1 ; ahn8_fs_write.c:578      OR R0,R1
.org 0x4870
    BEQ +6 ; ahn8_fs_write.c:579      BEQ L_81
.org 0x4872
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:581      LDXI16 RP0,[RP3+4]
.org 0x4875
    JMP 0x4C02 ; ahn8_fs_write.c:582      JMP L_37
.org 0x4878
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:584      LDXI16 RP0,[RP3+14]
.org 0x487B
    OR R0,R1 ; ahn8_fs_write.c:585      OR R0,R1
.org 0x487D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:586      LDI16 RP0,0
.org 0x4881
    BNE +2 ; ahn8_fs_write.c:587      BNE +2
.org 0x4883
    INC16 RP0 ; ahn8_fs_write.c:588      INC16 RP0
.org 0x4885
    OR R0,R1 ; ahn8_fs_write.c:589      OR R0,R1
.org 0x4887
    BEQ +7 ; ahn8_fs_write.c:590      BEQ L_83
.org 0x4889
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:592      LDI16 RP0,0x0102
.org 0x488D
    JMP 0x4C02 ; ahn8_fs_write.c:593      JMP L_37
.org 0x4890
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:596      LDI16 RP0,0x0460
.org 0x4894
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:597      LDXI16 RP1,[RP3+6]
.org 0x4897
    ADD16 RP0,RP1 ; ahn8_fs_write.c:598      ADD16 RP0,RP1
.org 0x4899
    PUSH16 RP0 ; ahn8_fs_write.c:599      PUSH16 RP0
.org 0x489B
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:600      LDI16 RP0,g_blockbuf_0
.org 0x489F
    PUSH16 RP0 ; ahn8_fs_write.c:601      PUSH16 RP0
.org 0x48A1
    CALL 0x4C09 ; ahn8_fs_write.c:602      CALL fn_rd_56
.org 0x48A4
    ADJSP +4 ; ahn8_fs_write.c:603      ADJSP +4
.org 0x48A6
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:604      STXI16 [RP3+4],RP0
.org 0x48A9
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:605      LDXI16 RP0,[RP3+4]
.org 0x48AC
    OR R0,R1 ; ahn8_fs_write.c:606      OR R0,R1
.org 0x48AE
    BEQ +6 ; ahn8_fs_write.c:607      BEQ L_85
.org 0x48B0
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:609      LDXI16 RP0,[RP3+4]
.org 0x48B3
    JMP 0x4C02 ; ahn8_fs_write.c:610      JMP L_37
.org 0x48B6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:613      LDI16 RP0,0x0000
.org 0x48BA
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:614      STXI16 [RP3+12],RP0
.org 0x48BD
    LD16 RP0,[0x9073] ; ahn8_fs_write.c:616      LD16 RP0,[g_oldcount_1142]
.org 0x48C1
    OR R0,R1 ; ahn8_fs_write.c:617      OR R0,R1
.org 0x48C3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:618      LDI16 RP0,0
.org 0x48C7
    BNE +2 ; ahn8_fs_write.c:619      BNE +2
.org 0x48C9
    INC16 RP0 ; ahn8_fs_write.c:620      INC16 RP0
.org 0x48CB
    OR R0,R1 ; ahn8_fs_write.c:621      OR R0,R1
.org 0x48CD
    BNE +3 ; ahn8_fs_write.c:622      BNE +3
.org 0x48CF
    JMP 0x4AE8 ; ahn8_fs_write.c:623      JMP L_87
.org 0x48D2
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:625      LDI16 RP0,g_blockbuf_0
.org 0x48D6
    LDX R0,[RP0] ; ahn8_fs_write.c:626      LDX R0,[RP0]
.org 0x48D8
    LDI R1,0x00 ; ahn8_fs_write.c:627      LDI R1,0
.org 0x48DB
    LDI16 RP1,0x002E ; ahn8_fs_write.c:628      LDI16 RP1,0x002E
.org 0x48DF
    CMP16 RP0,RP1 ; ahn8_fs_write.c:629      CMP16 RP0,RP1
.org 0x48E1
    BNE +39 ; ahn8_fs_write.c:630      BNE L_110
.org 0x48E3
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:632      LDI16 RP0,g_blockbuf_0
.org 0x48E7
    INC16 RP0 ; ahn8_fs_write.c:633      INC16 RP0
.org 0x48E9
    LDX R0,[RP0] ; ahn8_fs_write.c:634      LDX R0,[RP0]
.org 0x48EB
    LDI R1,0x00 ; ahn8_fs_write.c:635      LDI R1,0
.org 0x48EE
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:636      LDI16 RP1,0x0020
.org 0x48F2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:637      CMP16 RP0,RP1
.org 0x48F4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:638      LDI16 RP0,1
.org 0x48F8
    BNE +4 ; ahn8_fs_write.c:639      BNE +4
.org 0x48FA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:640      LDI16 RP0,0
.org 0x48FE
    OR R0,R1 ; ahn8_fs_write.c:641      OR R0,R1
.org 0x4900
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:642      LDI16 RP0,0
.org 0x4904
    BEQ +2 ; ahn8_fs_write.c:643      BEQ +2
.org 0x4906
    INC16 RP0 ; ahn8_fs_write.c:644      INC16 RP0
.org 0x4908
    JR +4 ; ahn8_fs_write.c:645      JR L_111
.org 0x490A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:647      LDI16 RP0,1
.org 0x490E
    OR R0,R1 ; ahn8_fs_write.c:649      OR R0,R1
.org 0x4910
    BNE +43 ; ahn8_fs_write.c:650      BNE L_108
.org 0x4912
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:652      LDI16 RP0,g_blockbuf_0
.org 0x4916
    LDI16 RP1,0x000B ; ahn8_fs_write.c:653      LDI16 RP1,0x000B
.org 0x491A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:654      ADD16 RP0,RP1
.org 0x491C
    LDX R0,[RP0] ; ahn8_fs_write.c:655      LDX R0,[RP0]
.org 0x491E
    LDI R1,0x00 ; ahn8_fs_write.c:656      LDI R1,0
.org 0x4921
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:657      LDI16 RP1,0x0010
.org 0x4925
    CMP16 RP0,RP1 ; ahn8_fs_write.c:658      CMP16 RP0,RP1
.org 0x4927
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:659      LDI16 RP0,1
.org 0x492B
    BNE +4 ; ahn8_fs_write.c:660      BNE +4
.org 0x492D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:661      LDI16 RP0,0
.org 0x4931
    OR R0,R1 ; ahn8_fs_write.c:662      OR R0,R1
.org 0x4933
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:663      LDI16 RP0,0
.org 0x4937
    BEQ +2 ; ahn8_fs_write.c:664      BEQ +2
.org 0x4939
    INC16 RP0 ; ahn8_fs_write.c:665      INC16 RP0
.org 0x493B
    JR +4 ; ahn8_fs_write.c:666      JR L_109
.org 0x493D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:668      LDI16 RP0,1
.org 0x4941
    OR R0,R1 ; ahn8_fs_write.c:670      OR R0,R1
.org 0x4943
    BNE +44 ; ahn8_fs_write.c:671      BNE L_106
.org 0x4945
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:673      LDI16 RP0,g_blockbuf_0
.org 0x4949
    PUSH16 RP0 ; ahn8_fs_write.c:674      PUSH16 RP0
.org 0x494B
    LDI16 RP0,0x001A ; ahn8_fs_write.c:675      LDI16 RP0,0x001A
.org 0x494F
    PUSH16 RP0 ; ahn8_fs_write.c:676      PUSH16 RP0
.org 0x4951
    CALL 0x4C87 ; ahn8_fs_write.c:677      CALL fn_w_58
.org 0x4954
    ADJSP +4 ; ahn8_fs_write.c:678      ADJSP +4
.org 0x4956
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:679      LDXI16 RP1,[RP3+6]
.org 0x4959
    CMP16 RP0,RP1 ; ahn8_fs_write.c:680      CMP16 RP0,RP1
.org 0x495B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:681      LDI16 RP0,1
.org 0x495F
    BNE +4 ; ahn8_fs_write.c:682      BNE +4
.org 0x4961
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:683      LDI16 RP0,0
.org 0x4965
    OR R0,R1 ; ahn8_fs_write.c:684      OR R0,R1
.org 0x4967
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:685      LDI16 RP0,0
.org 0x496B
    BEQ +2 ; ahn8_fs_write.c:686      BEQ +2
.org 0x496D
    INC16 RP0 ; ahn8_fs_write.c:687      INC16 RP0
.org 0x496F
    JR +4 ; ahn8_fs_write.c:688      JR L_107
.org 0x4971
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:690      LDI16 RP0,1
.org 0x4975
    OR R0,R1 ; ahn8_fs_write.c:692      OR R0,R1
.org 0x4977
    BNE +43 ; ahn8_fs_write.c:693      BNE L_104
.org 0x4979
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:696      LDI16 RP0,g_blockbuf_0
.org 0x497D
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:697      LDI16 RP1,0x0020
.org 0x4981
    ADD16 RP0,RP1 ; ahn8_fs_write.c:698      ADD16 RP0,RP1
.org 0x4983
    LDX R0,[RP0] ; ahn8_fs_write.c:699      LDX R0,[RP0]
.org 0x4985
    LDI R1,0x00 ; ahn8_fs_write.c:700      LDI R1,0
.org 0x4988
    LDI16 RP1,0x002E ; ahn8_fs_write.c:701      LDI16 RP1,0x002E
.org 0x498C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:702      CMP16 RP0,RP1
.org 0x498E
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:703      LDI16 RP0,1
.org 0x4992
    BNE +4 ; ahn8_fs_write.c:704      BNE +4
.org 0x4994
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:705      LDI16 RP0,0
.org 0x4998
    OR R0,R1 ; ahn8_fs_write.c:707      OR R0,R1
.org 0x499A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:708      LDI16 RP0,0
.org 0x499E
    BEQ +2 ; ahn8_fs_write.c:709      BEQ +2
.org 0x49A0
    INC16 RP0 ; ahn8_fs_write.c:710      INC16 RP0
.org 0x49A2
    JR +4 ; ahn8_fs_write.c:711      JR L_105
.org 0x49A4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:713      LDI16 RP0,1
.org 0x49A8
    OR R0,R1 ; ahn8_fs_write.c:716      OR R0,R1
.org 0x49AA
    BNE +43 ; ahn8_fs_write.c:717      BNE L_102
.org 0x49AC
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:719      LDI16 RP0,g_blockbuf_0
.org 0x49B0
    LDI16 RP1,0x0021 ; ahn8_fs_write.c:720      LDI16 RP1,0x0021
.org 0x49B4
    ADD16 RP0,RP1 ; ahn8_fs_write.c:721      ADD16 RP0,RP1
.org 0x49B6
    LDX R0,[RP0] ; ahn8_fs_write.c:722      LDX R0,[RP0]
.org 0x49B8
    LDI R1,0x00 ; ahn8_fs_write.c:723      LDI R1,0
.org 0x49BB
    LDI16 RP1,0x002E ; ahn8_fs_write.c:724      LDI16 RP1,0x002E
.org 0x49BF
    CMP16 RP0,RP1 ; ahn8_fs_write.c:725      CMP16 RP0,RP1
.org 0x49C1
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:726      LDI16 RP0,1
.org 0x49C5
    BNE +4 ; ahn8_fs_write.c:727      BNE +4
.org 0x49C7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:728      LDI16 RP0,0
.org 0x49CB
    OR R0,R1 ; ahn8_fs_write.c:729      OR R0,R1
.org 0x49CD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:730      LDI16 RP0,0
.org 0x49D1
    BEQ +2 ; ahn8_fs_write.c:731      BEQ +2
.org 0x49D3
    INC16 RP0 ; ahn8_fs_write.c:732      INC16 RP0
.org 0x49D5
    JR +4 ; ahn8_fs_write.c:733      JR L_103
.org 0x49D7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:735      LDI16 RP0,1
.org 0x49DB
    OR R0,R1 ; ahn8_fs_write.c:737      OR R0,R1
.org 0x49DD
    BNE +43 ; ahn8_fs_write.c:738      BNE L_100
.org 0x49DF
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:740      LDI16 RP0,g_blockbuf_0
.org 0x49E3
    LDI16 RP1,0x0022 ; ahn8_fs_write.c:741      LDI16 RP1,0x0022
.org 0x49E7
    ADD16 RP0,RP1 ; ahn8_fs_write.c:742      ADD16 RP0,RP1
.org 0x49E9
    LDX R0,[RP0] ; ahn8_fs_write.c:743      LDX R0,[RP0]
.org 0x49EB
    LDI R1,0x00 ; ahn8_fs_write.c:744      LDI R1,0
.org 0x49EE
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:745      LDI16 RP1,0x0020
.org 0x49F2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:746      CMP16 RP0,RP1
.org 0x49F4
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:747      LDI16 RP0,1
.org 0x49F8
    BNE +4 ; ahn8_fs_write.c:748      BNE +4
.org 0x49FA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:749      LDI16 RP0,0
.org 0x49FE
    OR R0,R1 ; ahn8_fs_write.c:750      OR R0,R1
.org 0x4A00
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:751      LDI16 RP0,0
.org 0x4A04
    BEQ +2 ; ahn8_fs_write.c:752      BEQ +2
.org 0x4A06
    INC16 RP0 ; ahn8_fs_write.c:753      INC16 RP0
.org 0x4A08
    JR +4 ; ahn8_fs_write.c:754      JR L_101
.org 0x4A0A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:756      LDI16 RP0,1
.org 0x4A0E
    OR R0,R1 ; ahn8_fs_write.c:758      OR R0,R1
.org 0x4A10
    BNE +43 ; ahn8_fs_write.c:759      BNE L_98
.org 0x4A12
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:761      LDI16 RP0,g_blockbuf_0
.org 0x4A16
    LDI16 RP1,0x002B ; ahn8_fs_write.c:762      LDI16 RP1,0x002B
.org 0x4A1A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:763      ADD16 RP0,RP1
.org 0x4A1C
    LDX R0,[RP0] ; ahn8_fs_write.c:764      LDX R0,[RP0]
.org 0x4A1E
    LDI R1,0x00 ; ahn8_fs_write.c:765      LDI R1,0
.org 0x4A21
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:766      LDI16 RP1,0x0010
.org 0x4A25
    CMP16 RP0,RP1 ; ahn8_fs_write.c:767      CMP16 RP0,RP1
.org 0x4A27
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:768      LDI16 RP0,1
.org 0x4A2B
    BNE +4 ; ahn8_fs_write.c:769      BNE +4
.org 0x4A2D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:770      LDI16 RP0,0
.org 0x4A31
    OR R0,R1 ; ahn8_fs_write.c:771      OR R0,R1
.org 0x4A33
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:772      LDI16 RP0,0
.org 0x4A37
    BEQ +2 ; ahn8_fs_write.c:773      BEQ +2
.org 0x4A39
    INC16 RP0 ; ahn8_fs_write.c:774      INC16 RP0
.org 0x4A3B
    JR +4 ; ahn8_fs_write.c:775      JR L_99
.org 0x4A3D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:777      LDI16 RP0,1
.org 0x4A41
    OR R0,R1 ; ahn8_fs_write.c:779      OR R0,R1
.org 0x4A43
    BNE +67 ; ahn8_fs_write.c:780      BNE L_96
.org 0x4A45
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:783      LDI16 RP0,g_blockbuf_0
.org 0x4A49
    PUSH16 RP0 ; ahn8_fs_write.c:784      PUSH16 RP0
.org 0x4A4B
    LDI16 RP0,0x003A ; ahn8_fs_write.c:785      LDI16 RP0,0x003A
.org 0x4A4F
    PUSH16 RP0 ; ahn8_fs_write.c:786      PUSH16 RP0
.org 0x4A51
    CALL 0x4C87 ; ahn8_fs_write.c:787      CALL fn_w_58
.org 0x4A54
    ADJSP +4 ; ahn8_fs_write.c:788      ADJSP +4
.org 0x4A56
    PUSH16 RP0 ; ahn8_fs_write.c:789      PUSH16 RP0
.org 0x4A58
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:790      LDXI16 RP0,[RP3+0]
.org 0x4A5B
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:791      LDI16 RP1,0x0002
.org 0x4A5F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:792      CMP16 RP0,RP1
.org 0x4A61
    BNE +6 ; ahn8_fs_write.c:793      BNE L_112
.org 0x4A63
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:795      LDI16 RP0,0x0000
.org 0x4A67
    JR +3 ; ahn8_fs_write.c:796      JR L_113
.org 0x4A69
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:798      LDXI16 RP0,[RP3+0]
.org 0x4A6C
    MOV16 RP1,RP0 ; ahn8_fs_write.c:800      MOV16 RP1,RP0
.org 0x4A6E
    POP16 RP0 ; ahn8_fs_write.c:801      POP16 RP0
.org 0x4A70
    CMP16 RP0,RP1 ; ahn8_fs_write.c:802      CMP16 RP0,RP1
.org 0x4A72
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:803      LDI16 RP0,1
.org 0x4A76
    BNE +4 ; ahn8_fs_write.c:804      BNE +4
.org 0x4A78
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:805      LDI16 RP0,0
.org 0x4A7C
    OR R0,R1 ; ahn8_fs_write.c:807      OR R0,R1
.org 0x4A7E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:808      LDI16 RP0,0
.org 0x4A82
    BEQ +2 ; ahn8_fs_write.c:809      BEQ +2
.org 0x4A84
    INC16 RP0 ; ahn8_fs_write.c:810      INC16 RP0
.org 0x4A86
    JR +4 ; ahn8_fs_write.c:811      JR L_97
.org 0x4A88
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:813      LDI16 RP0,1
.org 0x4A8C
    OR R0,R1 ; ahn8_fs_write.c:816      OR R0,R1
.org 0x4A8E
    BNE +29 ; ahn8_fs_write.c:817      BNE L_94
.org 0x4A90
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:819      LDI16 RP0,g_blockbuf_0
.org 0x4A94
    PUSH16 RP0 ; ahn8_fs_write.c:820      PUSH16 RP0
.org 0x4A96
    LDI16 RP0,0x0014 ; ahn8_fs_write.c:821      LDI16 RP0,0x0014
.org 0x4A9A
    PUSH16 RP0 ; ahn8_fs_write.c:822      PUSH16 RP0
.org 0x4A9C
    CALL 0x4C87 ; ahn8_fs_write.c:823      CALL fn_w_58
.org 0x4A9F
    ADJSP +4 ; ahn8_fs_write.c:824      ADJSP +4
.org 0x4AA1
    OR R0,R1 ; ahn8_fs_write.c:825      OR R0,R1
.org 0x4AA3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:826      LDI16 RP0,0
.org 0x4AA7
    BEQ +2 ; ahn8_fs_write.c:827      BEQ +2
.org 0x4AA9
    INC16 RP0 ; ahn8_fs_write.c:828      INC16 RP0
.org 0x4AAB
    JR +4 ; ahn8_fs_write.c:829      JR L_95
.org 0x4AAD
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:831      LDI16 RP0,1
.org 0x4AB1
    OR R0,R1 ; ahn8_fs_write.c:833      OR R0,R1
.org 0x4AB3
    BNE +29 ; ahn8_fs_write.c:834      BNE L_92
.org 0x4AB5
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:836      LDI16 RP0,g_blockbuf_0
.org 0x4AB9
    PUSH16 RP0 ; ahn8_fs_write.c:837      PUSH16 RP0
.org 0x4ABB
    LDI16 RP0,0x0034 ; ahn8_fs_write.c:838      LDI16 RP0,0x0034
.org 0x4ABF
    PUSH16 RP0 ; ahn8_fs_write.c:839      PUSH16 RP0
.org 0x4AC1
    CALL 0x4C87 ; ahn8_fs_write.c:840      CALL fn_w_58
.org 0x4AC4
    ADJSP +4 ; ahn8_fs_write.c:841      ADJSP +4
.org 0x4AC6
    OR R0,R1 ; ahn8_fs_write.c:842      OR R0,R1
.org 0x4AC8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:843      LDI16 RP0,0
.org 0x4ACC
    BEQ +2 ; ahn8_fs_write.c:844      BEQ +2
.org 0x4ACE
    INC16 RP0 ; ahn8_fs_write.c:845      INC16 RP0
.org 0x4AD0
    JR +4 ; ahn8_fs_write.c:846      JR L_93
.org 0x4AD2
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:848      LDI16 RP0,1
.org 0x4AD6
    OR R0,R1 ; ahn8_fs_write.c:851      OR R0,R1
.org 0x4AD8
    BEQ +7 ; ahn8_fs_write.c:852      BEQ L_90
.org 0x4ADA
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:855      LDI16 RP0,0x0102
.org 0x4ADE
    JMP 0x4C02 ; ahn8_fs_write.c:856      JMP L_37
.org 0x4AE1
    LDI16 RP0,0x0040 ; ahn8_fs_write.c:859      LDI16 RP0,0x0040
.org 0x4AE5
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:860      STXI16 [RP3+12],RP0
.org 0x4AE8
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:865      LDXI16 RP0,[RP3+12]
.org 0x4AEB
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:866      LDI16 RP1,0x0200
.org 0x4AEF
    CMP16 RP0,RP1 ; ahn8_fs_write.c:867      CMP16 RP0,RP1
.org 0x4AF1
    BHS +89 ; ahn8_fs_write.c:868      BHS L_117
.org 0x4AF3
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:870      LDI16 RP0,g_blockbuf_0
.org 0x4AF7
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:871      LDXI16 RP1,[RP3+12]
.org 0x4AFA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:872      ADD16 RP0,RP1
.org 0x4AFC
    LDX R0,[RP0] ; ahn8_fs_write.c:873      LDX R0,[RP0]
.org 0x4AFE
    LDI R1,0x00 ; ahn8_fs_write.c:874      LDI R1,0
.org 0x4B01
    OR R0,R1 ; ahn8_fs_write.c:875      OR R0,R1
.org 0x4B03
    BEQ +42 ; ahn8_fs_write.c:876      BEQ L_120
.org 0x4B05
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:878      LDI16 RP0,g_blockbuf_0
.org 0x4B09
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:879      LDXI16 RP1,[RP3+12]
.org 0x4B0C
    ADD16 RP0,RP1 ; ahn8_fs_write.c:880      ADD16 RP0,RP1
.org 0x4B0E
    LDX R0,[RP0] ; ahn8_fs_write.c:881      LDX R0,[RP0]
.org 0x4B10
    LDI R1,0x00 ; ahn8_fs_write.c:882      LDI R1,0
.org 0x4B13
    LDI16 RP1,0x00E5 ; ahn8_fs_write.c:883      LDI16 RP1,0x00E5
.org 0x4B17
    CMP16 RP0,RP1 ; ahn8_fs_write.c:884      CMP16 RP0,RP1
.org 0x4B19
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:885      LDI16 RP0,1
.org 0x4B1D
    BNE +4 ; ahn8_fs_write.c:886      BNE +4
.org 0x4B1F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:887      LDI16 RP0,0
.org 0x4B23
    OR R0,R1 ; ahn8_fs_write.c:888      OR R0,R1
.org 0x4B25
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:889      LDI16 RP0,0
.org 0x4B29
    BEQ +2 ; ahn8_fs_write.c:890      BEQ +2
.org 0x4B2B
    INC16 RP0 ; ahn8_fs_write.c:891      INC16 RP0
.org 0x4B2D
    JR +4 ; ahn8_fs_write.c:892      JR L_121
.org 0x4B2F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:894      LDI16 RP0,0
.org 0x4B33
    OR R0,R1 ; ahn8_fs_write.c:896      OR R0,R1
.org 0x4B35
    BEQ +7 ; ahn8_fs_write.c:897      BEQ L_118
.org 0x4B37
    LDI16 RP0,0x010B ; ahn8_fs_write.c:899      LDI16 RP0,0x010B
.org 0x4B3B
    JMP 0x4C02 ; ahn8_fs_write.c:900      JMP L_37
.org 0x4B3E
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:903      LDXI16 RP0,[RP3+12]
.org 0x4B41
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:904      LDI16 RP1,0x0020
.org 0x4B45
    ADD16 RP0,RP1 ; ahn8_fs_write.c:905      ADD16 RP0,RP1
.org 0x4B47
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:906      STXI16 [RP3+12],RP0
.org 0x4B4A
    JR -100 ; ahn8_fs_write.c:907      JR L_115
.org 0x4B4C
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:911      LDI16 RP0,g_oldchain_1078
.org 0x4B50
    PUSH16 RP0 ; ahn8_fs_write.c:912      PUSH16 RP0
.org 0x4B52
    LD16 RP0,[0x9073] ; ahn8_fs_write.c:913      LD16 RP0,[g_oldcount_1142]
.org 0x4B56
    MOV16 RP2,RP0 ; ahn8_fs_write.c:914      MOV16 RP2,RP0
.org 0x4B58
    INC16 RP0 ; ahn8_fs_write.c:915      INC16 RP0
.org 0x4B5A
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:916      ST16 [g_oldcount_1142+0],RP0
.org 0x4B5E
    MOV16 RP0,RP2 ; ahn8_fs_write.c:917      MOV16 RP0,RP2
.org 0x4B60
    MOV16 RP1,RP0 ; ahn8_fs_write.c:918      MOV16 RP1,RP0
.org 0x4B62
    POP16 RP0 ; ahn8_fs_write.c:919      POP16 RP0
.org 0x4B64
    ADD16 RP1,RP1 ; ahn8_fs_write.c:920      ADD16 RP1,RP1
.org 0x4B66
    ADD16 RP0,RP1 ; ahn8_fs_write.c:921      ADD16 RP0,RP1
.org 0x4B68
    PUSH16 RP0 ; ahn8_fs_write.c:922      PUSH16 RP0
.org 0x4B6A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:923      LDXI16 RP0,[RP3+6]
.org 0x4B6D
    POP16 RP1 ; ahn8_fs_write.c:924      POP16 RP1
.org 0x4B6F
    STX16 [RP1],RP0 ; ahn8_fs_write.c:925      STX16 [RP1],RP0
.org 0x4B71
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:927      LDXI16 RP0,[RP3+14]
.org 0x4B74
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:928      LDI16 RP1,0xFFFF
.org 0x4B78
    CMP16 RP0,RP1 ; ahn8_fs_write.c:929      CMP16 RP0,RP1
.org 0x4B7A
    BNE +2 ; ahn8_fs_write.c:930      BNE L_122
.org 0x4B7C
    JR +9 ; ahn8_fs_write.c:932      JR L_69
.org 0x4B7E
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:935      LDXI16 RP0,[RP3+14]
.org 0x4B81
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:936      STXI16 [RP3+6],RP0
.org 0x4B84
    JMP 0x47E2 ; ahn8_fs_write.c:940      JMP L_67
.org 0x4B87
    CALL 0x5101 ; ahn8_fs_write.c:944      CALL fn_unknown_counts_64
.org 0x4B8A
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:945      STXI16 [RP3+4],RP0
.org 0x4B8D
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:946      LDXI16 RP0,[RP3+4]
.org 0x4B90
    OR R0,R1 ; ahn8_fs_write.c:947      OR R0,R1
.org 0x4B92
    BEQ +5 ; ahn8_fs_write.c:948      BEQ L_124
.org 0x4B94
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:950      LDXI16 RP0,[RP3+4]
.org 0x4B97
    JR +105 ; ahn8_fs_write.c:951      JR L_37
.org 0x4B99
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:954      LDI16 RP0,0x0460
.org 0x4B9D
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:955      LDXI16 RP1,[RP3+10]
.org 0x4BA0
    ADD16 RP0,RP1 ; ahn8_fs_write.c:956      ADD16 RP0,RP1
.org 0x4BA2
    PUSH16 RP0 ; ahn8_fs_write.c:957      PUSH16 RP0
.org 0x4BA4
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:958      LDI16 RP0,g_directory_512
.org 0x4BA8
    PUSH16 RP0 ; ahn8_fs_write.c:959      PUSH16 RP0
.org 0x4BAA
    CALL 0x4C09 ; ahn8_fs_write.c:960      CALL fn_rd_56
.org 0x4BAD
    ADJSP +4 ; ahn8_fs_write.c:961      ADJSP +4
.org 0x4BAF
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:962      STXI16 [RP3+4],RP0
.org 0x4BB2
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:963      LDXI16 RP0,[RP3+4]
.org 0x4BB5
    OR R0,R1 ; ahn8_fs_write.c:964      OR R0,R1
.org 0x4BB7
    BEQ +5 ; ahn8_fs_write.c:965      BEQ L_126
.org 0x4BB9
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:967      LDXI16 RP0,[RP3+4]
.org 0x4BBC
    JR +68 ; ahn8_fs_write.c:968      JR L_37
.org 0x4BBE
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:971      LDI16 RP0,g_directory_512
.org 0x4BC2
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:972      LDXI16 RP1,[RP3+8]
.org 0x4BC5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:973      ADD16 RP0,RP1
.org 0x4BC7
    PUSH16 RP0 ; ahn8_fs_write.c:974      PUSH16 RP0
.org 0x4BC9
    LDI16 RP0,0x00E5 ; ahn8_fs_write.c:975      LDI16 RP0,0x00E5
.org 0x4BCD
    LDI R1,0x00 ; ahn8_fs_write.c:976      LDI R1,0
.org 0x4BD0
    POP16 RP1 ; ahn8_fs_write.c:977      POP16 RP1
.org 0x4BD2
    STX [RP1],R0 ; ahn8_fs_write.c:978      STX [RP1],R0
.org 0x4BD4
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:979      LDI16 RP0,0x0460
.org 0x4BD8
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:980      LDXI16 RP1,[RP3+10]
.org 0x4BDB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:981      ADD16 RP0,RP1
.org 0x4BDD
    PUSH16 RP0 ; ahn8_fs_write.c:982      PUSH16 RP0
.org 0x4BDF
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:983      LDI16 RP0,g_directory_512
.org 0x4BE3
    PUSH16 RP0 ; ahn8_fs_write.c:984      PUSH16 RP0
.org 0x4BE5
    CALL 0x4C48 ; ahn8_fs_write.c:985      CALL fn_wr_57
.org 0x4BE8
    ADJSP +4 ; ahn8_fs_write.c:986      ADJSP +4
.org 0x4BEA
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:987      STXI16 [RP3+4],RP0
.org 0x4BED
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:988      LDXI16 RP0,[RP3+4]
.org 0x4BF0
    OR R0,R1 ; ahn8_fs_write.c:989      OR R0,R1
.org 0x4BF2
    BEQ +5 ; ahn8_fs_write.c:990      BEQ L_128
.org 0x4BF4
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:992      LDXI16 RP0,[RP3+4]
.org 0x4BF7
    JR +9 ; ahn8_fs_write.c:993      JR L_37
.org 0x4BF9
    CALL 0x61DC ; ahn8_fs_write.c:996      CALL fn_release_old_71
.org 0x4BFC
    JR +4 ; ahn8_fs_write.c:997      JR L_37
.org 0x4BFE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:999      LDI16 RP0,0
.org 0x4C02
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:1001      LDI16 RP1,16
.org 0x4C06
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1002      ADD16 RP3,RP1
.org 0x4C08
    RET ; ahn8_fs_write.c:1003      RET
.org 0x4C09
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1007      LDI16 RP1,12
.org 0x4C0D
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1008      SUB16 RP3,RP1
.org 0x4C0F
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1009      LDI16 RP1,0xA000
.org 0x4C13
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1010      CMP16 RP3,RP1
.org 0x4C15
    BHS +3 ; ahn8_fs_write.c:1011      BHS +3
.org 0x4C17
    JMP 0x6B09 ; ahn8_fs_write.c:1012      JMP __frame_fault
.org 0x4C1A
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1013      LDS16 RP0,[SP+4]
.org 0x4C1D
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1014      STXI16 [RP3+0],RP0
.org 0x4C20
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1015      LDS16 RP0,[SP+2]
.org 0x4C23
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1016      STXI16 [RP3+2],RP0
.org 0x4C26
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1018      LDXI16 RP0,[RP3+0]
.org 0x4C29
    PUSH16 RP0 ; ahn8_fs_write.c:1019      PUSH16 RP0
.org 0x4C2B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1020      LDI16 RP0,0x0000
.org 0x4C2F
    PUSH16 RP0 ; ahn8_fs_write.c:1021      PUSH16 RP0
.org 0x4C31
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1022      LDXI16 RP0,[RP3+2]
.org 0x4C34
    PUSH16 RP0 ; ahn8_fs_write.c:1023      PUSH16 RP0
.org 0x4C36
    CALL 0x0FA6 ; ahn8_fs_write.c:1024      CALL c_61686E385F73645F72656164
.org 0x4C39
    ADJSP +6 ; ahn8_fs_write.c:1025      ADJSP +6
.org 0x4C3B
    JR +4 ; ahn8_fs_write.c:1026      JR L_130
.org 0x4C3D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1028      LDI16 RP0,0
.org 0x4C41
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1030      LDI16 RP1,12
.org 0x4C45
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1031      ADD16 RP3,RP1
.org 0x4C47
    RET ; ahn8_fs_write.c:1032      RET
.org 0x4C48
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1036      LDI16 RP1,12
.org 0x4C4C
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1037      SUB16 RP3,RP1
.org 0x4C4E
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1038      LDI16 RP1,0xA000
.org 0x4C52
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1039      CMP16 RP3,RP1
.org 0x4C54
    BHS +3 ; ahn8_fs_write.c:1040      BHS +3
.org 0x4C56
    JMP 0x6B09 ; ahn8_fs_write.c:1041      JMP __frame_fault
.org 0x4C59
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1042      LDS16 RP0,[SP+4]
.org 0x4C5C
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1043      STXI16 [RP3+0],RP0
.org 0x4C5F
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1044      LDS16 RP0,[SP+2]
.org 0x4C62
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1045      STXI16 [RP3+2],RP0
.org 0x4C65
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1047      LDXI16 RP0,[RP3+0]
.org 0x4C68
    PUSH16 RP0 ; ahn8_fs_write.c:1048      PUSH16 RP0
.org 0x4C6A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1049      LDI16 RP0,0x0000
.org 0x4C6E
    PUSH16 RP0 ; ahn8_fs_write.c:1050      PUSH16 RP0
.org 0x4C70
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1051      LDXI16 RP0,[RP3+2]
.org 0x4C73
    PUSH16 RP0 ; ahn8_fs_write.c:1052      PUSH16 RP0
.org 0x4C75
    CALL 0x0FA9 ; ahn8_fs_write.c:1053      CALL c_61686E385F73645F7772697465
.org 0x4C78
    ADJSP +6 ; ahn8_fs_write.c:1054      ADJSP +6
.org 0x4C7A
    JR +4 ; ahn8_fs_write.c:1055      JR L_133
.org 0x4C7C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1057      LDI16 RP0,0
.org 0x4C80
    LDI16 RP1,0x000C ; ahn8_fs_write.c:1059      LDI16 RP1,12
.org 0x4C84
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1060      ADD16 RP3,RP1
.org 0x4C86
    RET ; ahn8_fs_write.c:1061      RET
.org 0x4C87
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1065      LDI16 RP1,10
.org 0x4C8B
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1066      SUB16 RP3,RP1
.org 0x4C8D
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1067      LDI16 RP1,0xA000
.org 0x4C91
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1068      CMP16 RP3,RP1
.org 0x4C93
    BHS +3 ; ahn8_fs_write.c:1069      BHS +3
.org 0x4C95
    JMP 0x6B09 ; ahn8_fs_write.c:1070      JMP __frame_fault
.org 0x4C98
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1071      LDS16 RP0,[SP+4]
.org 0x4C9B
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1072      STXI16 [RP3+0],RP0
.org 0x4C9E
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1073      LDS16 RP0,[SP+2]
.org 0x4CA1
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1074      STXI16 [RP3+2],RP0
.org 0x4CA4
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1076      LDXI16 RP0,[RP3+0]
.org 0x4CA7
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:1077      LDXI16 RP1,[RP3+2]
.org 0x4CAA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1078      ADD16 RP0,RP1
.org 0x4CAC
    LDX R0,[RP0] ; ahn8_fs_write.c:1079      LDX R0,[RP0]
.org 0x4CAE
    LDI R1,0x00 ; ahn8_fs_write.c:1080      LDI R1,0
.org 0x4CB1
    PUSH16 RP0 ; ahn8_fs_write.c:1081      PUSH16 RP0
.org 0x4CB3
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1082      LDXI16 RP0,[RP3+0]
.org 0x4CB6
    PUSH16 RP0 ; ahn8_fs_write.c:1083      PUSH16 RP0
.org 0x4CB8
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1084      LDXI16 RP0,[RP3+2]
.org 0x4CBB
    INC16 RP0 ; ahn8_fs_write.c:1085      INC16 RP0
.org 0x4CBD
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1086      MOV16 RP1,RP0
.org 0x4CBF
    POP16 RP0 ; ahn8_fs_write.c:1087      POP16 RP0
.org 0x4CC1
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1088      ADD16 RP0,RP1
.org 0x4CC3
    LDX R0,[RP0] ; ahn8_fs_write.c:1089      LDX R0,[RP0]
.org 0x4CC5
    LDI R1,0x00 ; ahn8_fs_write.c:1090      LDI R1,0
.org 0x4CC8
    MOV R1,R0 ; ahn8_fs_write.c:1091      MOV R1,R0
.org 0x4CCA
    LDI R0,0x00 ; ahn8_fs_write.c:1092      LDI R0,0
.org 0x4CCD
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1093      MOV16 RP1,RP0
.org 0x4CCF
    POP16 RP0 ; ahn8_fs_write.c:1094      POP16 RP0
.org 0x4CD1
    OR R0,R2 ; ahn8_fs_write.c:1095      OR R0,R2
.org 0x4CD3
    OR R1,R3 ; ahn8_fs_write.c:1096      OR R1,R3
.org 0x4CD5
    JR +4 ; ahn8_fs_write.c:1097      JR L_136
.org 0x4CD7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1099      LDI16 RP0,0
.org 0x4CDB
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1101      LDI16 RP1,10
.org 0x4CDF
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1102      ADD16 RP3,RP1
.org 0x4CE1
    RET ; ahn8_fs_write.c:1103      RET
.org 0x4CE2
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1107      LDI16 RP1,8
.org 0x4CE6
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1108      SUB16 RP3,RP1
.org 0x4CE8
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1109      LDI16 RP1,0xA000
.org 0x4CEC
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1110      CMP16 RP3,RP1
.org 0x4CEE
    BHS +3 ; ahn8_fs_write.c:1111      BHS +3
.org 0x4CF0
    JMP 0x6B09 ; ahn8_fs_write.c:1112      JMP __frame_fault
.org 0x4CF3
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:1113      LDS16 RP0,[SP+6]
.org 0x4CF6
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1114      STXI16 [RP3+0],RP0
.org 0x4CF9
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1115      LDS16 RP0,[SP+4]
.org 0x4CFC
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1116      STXI16 [RP3+2],RP0
.org 0x4CFF
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1117      LDS16 RP0,[SP+2]
.org 0x4D02
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1118      STXI16 [RP3+4],RP0
.org 0x4D05
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1120      LDXI16 RP0,[RP3+0]
.org 0x4D08
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:1121      LDXI16 RP1,[RP3+2]
.org 0x4D0B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1122      ADD16 RP0,RP1
.org 0x4D0D
    PUSH16 RP0 ; ahn8_fs_write.c:1123      PUSH16 RP0
.org 0x4D0F
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1124      LDXI16 RP0,[RP3+4]
.org 0x4D12
    LDI R1,0x00 ; ahn8_fs_write.c:1125      LDI R1,0
.org 0x4D15
    LDI R1,0x00 ; ahn8_fs_write.c:1126      LDI R1,0
.org 0x4D18
    POP16 RP1 ; ahn8_fs_write.c:1127      POP16 RP1
.org 0x4D1A
    STX [RP1],R0 ; ahn8_fs_write.c:1128      STX [RP1],R0
.org 0x4D1C
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1129      LDXI16 RP0,[RP3+0]
.org 0x4D1F
    PUSH16 RP0 ; ahn8_fs_write.c:1130      PUSH16 RP0
.org 0x4D21
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1131      LDXI16 RP0,[RP3+2]
.org 0x4D24
    INC16 RP0 ; ahn8_fs_write.c:1132      INC16 RP0
.org 0x4D26
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1133      MOV16 RP1,RP0
.org 0x4D28
    POP16 RP0 ; ahn8_fs_write.c:1134      POP16 RP0
.org 0x4D2A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1135      ADD16 RP0,RP1
.org 0x4D2C
    PUSH16 RP0 ; ahn8_fs_write.c:1136      PUSH16 RP0
.org 0x4D2E
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1137      LDXI16 RP0,[RP3+4]
.org 0x4D31
    MOV R0,R1 ; ahn8_fs_write.c:1138      MOV R0,R1
.org 0x4D33
    LDI R1,0x00 ; ahn8_fs_write.c:1139      LDI R1,0
.org 0x4D36
    LDI R1,0x00 ; ahn8_fs_write.c:1140      LDI R1,0
.org 0x4D39
    LDI R1,0x00 ; ahn8_fs_write.c:1141      LDI R1,0
.org 0x4D3C
    POP16 RP1 ; ahn8_fs_write.c:1142      POP16 RP1
.org 0x4D3E
    STX [RP1],R0 ; ahn8_fs_write.c:1143      STX [RP1],R0
.org 0x4D40
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1145      LDI16 RP0,0
.org 0x4D44
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1147      LDI16 RP1,8
.org 0x4D48
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1148      ADD16 RP3,RP1
.org 0x4D4A
    RET ; ahn8_fs_write.c:1149      RET
.org 0x4D4B
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1153      LDI16 RP1,8
.org 0x4D4F
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1154      SUB16 RP3,RP1
.org 0x4D51
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1155      LDI16 RP1,0xA000
.org 0x4D55
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1156      CMP16 RP3,RP1
.org 0x4D57
    BHS +3 ; ahn8_fs_write.c:1157      BHS +3
.org 0x4D59
    JMP 0x6B09 ; ahn8_fs_write.c:1158      JMP __frame_fault
.org 0x4D5C
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1159      LDS16 RP0,[SP+2]
.org 0x4D5F
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1160      STXI16 [RP3+0],RP0
.org 0x4D62
    LDI16 RP0,0x0060 ; ahn8_fs_write.c:1162      LDI16 RP0,0x0060
.org 0x4D66
    PUSH16 RP0 ; ahn8_fs_write.c:1163      PUSH16 RP0
.org 0x4D68
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1164      LDXI16 RP0,[RP3+0]
.org 0x4D6B
    LDI R2,0x07 ; ahn8_fs_write.c:1165      LDI R2,7
.org 0x4D6E
    SHR R1 ; ahn8_fs_write.c:1167      SHR R1
.org 0x4D70
    RCR R0 ; ahn8_fs_write.c:1168      RCR R0
.org 0x4D72
    DEC R2 ; ahn8_fs_write.c:1169      DEC R2
.org 0x4D74
    BNE -8 ; ahn8_fs_write.c:1170      BNE L_145
.org 0x4D76
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1171      MOV16 RP1,RP0
.org 0x4D78
    POP16 RP0 ; ahn8_fs_write.c:1172      POP16 RP0
.org 0x4D7A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1173      ADD16 RP0,RP1
.org 0x4D7C
    JR +4 ; ahn8_fs_write.c:1174      JR L_142
.org 0x4D7E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1176      LDI16 RP0,0
.org 0x4D82
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1178      LDI16 RP1,8
.org 0x4D86
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1179      ADD16 RP3,RP1
.org 0x4D88
    RET ; ahn8_fs_write.c:1180      RET
.org 0x4D89
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1184      LDI16 RP1,8
.org 0x4D8D
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1185      SUB16 RP3,RP1
.org 0x4D8F
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1186      LDI16 RP1,0xA000
.org 0x4D93
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1187      CMP16 RP3,RP1
.org 0x4D95
    BHS +3 ; ahn8_fs_write.c:1188      BHS +3
.org 0x4D97
    JMP 0x6B09 ; ahn8_fs_write.c:1189      JMP __frame_fault
.org 0x4D9A
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1190      LDS16 RP0,[SP+2]
.org 0x4D9D
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1191      STXI16 [RP3+0],RP0
.org 0x4DA0
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1193      LDXI16 RP0,[RP3+0]
.org 0x4DA3
    ANDI R0,0x7F ; ahn8_fs_write.c:1194      ANDI R0,127
.org 0x4DA6
    LDI R1,0x00 ; ahn8_fs_write.c:1195      LDI R1,0
.org 0x4DA9
    SHL R0 ; ahn8_fs_write.c:1196      SHL R0
.org 0x4DAB
    RCL R1 ; ahn8_fs_write.c:1197      RCL R1
.org 0x4DAD
    SHL R0 ; ahn8_fs_write.c:1198      SHL R0
.org 0x4DAF
    RCL R1 ; ahn8_fs_write.c:1199      RCL R1
.org 0x4DB1
    JR +4 ; ahn8_fs_write.c:1200      JR L_146
.org 0x4DB3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1202      LDI16 RP0,0
.org 0x4DB7
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:1204      LDI16 RP1,8
.org 0x4DBB
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1205      ADD16 RP3,RP1
.org 0x4DBD
    RET ; ahn8_fs_write.c:1206      RET
.org 0x4DBE
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1210      LDI16 RP1,14
.org 0x4DC2
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1211      SUB16 RP3,RP1
.org 0x4DC4
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1212      LDI16 RP1,0xA000
.org 0x4DC8
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1213      CMP16 RP3,RP1
.org 0x4DCA
    BHS +3 ; ahn8_fs_write.c:1214      BHS +3
.org 0x4DCC
    JMP 0x6B09 ; ahn8_fs_write.c:1215      JMP __frame_fault
.org 0x4DCF
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1216      LDS16 RP0,[SP+4]
.org 0x4DD2
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1217      STXI16 [RP3+0],RP0
.org 0x4DD5
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1218      LDS16 RP0,[SP+2]
.org 0x4DD8
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1219      STXI16 [RP3+2],RP0
.org 0x4DDB
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1227      LDXI16 RP0,[RP3+0]
.org 0x4DDE
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:1228      LDI16 RP1,0x0002
.org 0x4DE2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1229      CMP16 RP0,RP1
.org 0x4DE4
    BLO +31 ; ahn8_fs_write.c:1230      BLO L_159
.org 0x4DE6
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1232      LDXI16 RP0,[RP3+0]
.org 0x4DE9
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:1233      LDI16 RP1,0x1000
.org 0x4DED
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1234      CMP16 RP0,RP1
.org 0x4DEF
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1235      LDI16 RP0,1
.org 0x4DF3
    BHS +4 ; ahn8_fs_write.c:1236      BHS +4
.org 0x4DF5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1237      LDI16 RP0,0
.org 0x4DF9
    OR R0,R1 ; ahn8_fs_write.c:1238      OR R0,R1
.org 0x4DFB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1239      LDI16 RP0,0
.org 0x4DFF
    BEQ +2 ; ahn8_fs_write.c:1240      BEQ +2
.org 0x4E01
    INC16 RP0 ; ahn8_fs_write.c:1241      INC16 RP0
.org 0x4E03
    JR +4 ; ahn8_fs_write.c:1242      JR L_160
.org 0x4E05
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1244      LDI16 RP0,1
.org 0x4E09
    OR R0,R1 ; ahn8_fs_write.c:1246      OR R0,R1
.org 0x4E0B
    BEQ +7 ; ahn8_fs_write.c:1247      BEQ L_157
.org 0x4E0D
    LDI16 RP0,0x010A ; ahn8_fs_write.c:1249      LDI16 RP0,0x010A
.org 0x4E11
    JMP 0x4FC7 ; ahn8_fs_write.c:1250      JMP L_149
.org 0x4E14
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1253      LDXI16 RP0,[RP3+0]
.org 0x4E17
    PUSH16 RP0 ; ahn8_fs_write.c:1254      PUSH16 RP0
.org 0x4E19
    CALL 0x4D4B ; ahn8_fs_write.c:1255      CALL fn_fat_lba_60
.org 0x4E1C
    ADJSP +2 ; ahn8_fs_write.c:1256      ADJSP +2
.org 0x4E1E
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:1257      STXI16 [RP3+12],RP0
.org 0x4E21
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1258      LDXI16 RP0,[RP3+0]
.org 0x4E24
    PUSH16 RP0 ; ahn8_fs_write.c:1259      PUSH16 RP0
.org 0x4E26
    CALL 0x4D89 ; ahn8_fs_write.c:1260      CALL fn_fat_offset_61
.org 0x4E29
    ADJSP +2 ; ahn8_fs_write.c:1261      ADJSP +2
.org 0x4E2B
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1262      STXI16 [RP3+4],RP0
.org 0x4E2E
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:1264      LDXI16 RP0,[RP3+12]
.org 0x4E31
    PUSH16 RP0 ; ahn8_fs_write.c:1265      PUSH16 RP0
.org 0x4E33
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1266      LDI16 RP0,g_blockbuf_0
.org 0x4E37
    PUSH16 RP0 ; ahn8_fs_write.c:1267      PUSH16 RP0
.org 0x4E39
    CALL 0x4C09 ; ahn8_fs_write.c:1268      CALL fn_rd_56
.org 0x4E3C
    ADJSP +4 ; ahn8_fs_write.c:1269      ADJSP +4
.org 0x4E3E
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1270      STXI16 [RP3+10],RP0
.org 0x4E41
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1271      LDXI16 RP0,[RP3+10]
.org 0x4E44
    OR R0,R1 ; ahn8_fs_write.c:1272      OR R0,R1
.org 0x4E46
    BEQ +6 ; ahn8_fs_write.c:1273      BEQ L_161
.org 0x4E48
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1275      LDXI16 RP0,[RP3+10]
.org 0x4E4B
    JMP 0x4FC7 ; ahn8_fs_write.c:1276      JMP L_149
.org 0x4E4E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1279      LDI16 RP0,g_blockbuf_0
.org 0x4E52
    PUSH16 RP0 ; ahn8_fs_write.c:1280      PUSH16 RP0
.org 0x4E54
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1281      LDXI16 RP0,[RP3+4]
.org 0x4E57
    PUSH16 RP0 ; ahn8_fs_write.c:1282      PUSH16 RP0
.org 0x4E59
    CALL 0x4C87 ; ahn8_fs_write.c:1283      CALL fn_w_58
.org 0x4E5C
    ADJSP +4 ; ahn8_fs_write.c:1284      ADJSP +4
.org 0x4E5E
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:1285      STXI16 [RP3+6],RP0
.org 0x4E61
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1286      LDI16 RP0,g_blockbuf_0
.org 0x4E65
    PUSH16 RP0 ; ahn8_fs_write.c:1287      PUSH16 RP0
.org 0x4E67
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1288      LDXI16 RP0,[RP3+4]
.org 0x4E6A
    INC16 RP0 ; ahn8_fs_write.c:1289      INC16 RP0
.org 0x4E6C
    INC16 RP0 ; ahn8_fs_write.c:1290      INC16 RP0
.org 0x4E6E
    PUSH16 RP0 ; ahn8_fs_write.c:1291      PUSH16 RP0
.org 0x4E70
    CALL 0x4C87 ; ahn8_fs_write.c:1292      CALL fn_w_58
.org 0x4E73
    ADJSP +4 ; ahn8_fs_write.c:1293      ADJSP +4
.org 0x4E75
    ANDI R1,0x0F ; ahn8_fs_write.c:1294      ANDI R1,15
.org 0x4E78
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:1295      STXI16 [RP3+8],RP0
.org 0x4E7B
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:1297      LDXI16 RP0,[RP3+12]
.org 0x4E7E
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:1298      LDI16 RP1,0x0201
.org 0x4E82
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1299      ADD16 RP0,RP1
.org 0x4E84
    PUSH16 RP0 ; ahn8_fs_write.c:1300      PUSH16 RP0
.org 0x4E86
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1301      LDI16 RP0,g_blockbuf_0
.org 0x4E8A
    PUSH16 RP0 ; ahn8_fs_write.c:1302      PUSH16 RP0
.org 0x4E8C
    CALL 0x4C09 ; ahn8_fs_write.c:1303      CALL fn_rd_56
.org 0x4E8F
    ADJSP +4 ; ahn8_fs_write.c:1304      ADJSP +4
.org 0x4E91
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1305      STXI16 [RP3+10],RP0
.org 0x4E94
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1306      LDXI16 RP0,[RP3+10]
.org 0x4E97
    OR R0,R1 ; ahn8_fs_write.c:1307      OR R0,R1
.org 0x4E99
    BEQ +6 ; ahn8_fs_write.c:1308      BEQ L_163
.org 0x4E9B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1310      LDXI16 RP0,[RP3+10]
.org 0x4E9E
    JMP 0x4FC7 ; ahn8_fs_write.c:1311      JMP L_149
.org 0x4EA1
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1314      LDXI16 RP0,[RP3+6]
.org 0x4EA4
    PUSH16 RP0 ; ahn8_fs_write.c:1315      PUSH16 RP0
.org 0x4EA6
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1316      LDI16 RP0,g_blockbuf_0
.org 0x4EAA
    PUSH16 RP0 ; ahn8_fs_write.c:1317      PUSH16 RP0
.org 0x4EAC
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1318      LDXI16 RP0,[RP3+4]
.org 0x4EAF
    PUSH16 RP0 ; ahn8_fs_write.c:1319      PUSH16 RP0
.org 0x4EB1
    CALL 0x4C87 ; ahn8_fs_write.c:1320      CALL fn_w_58
.org 0x4EB4
    ADJSP +4 ; ahn8_fs_write.c:1321      ADJSP +4
.org 0x4EB6
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1322      MOV16 RP1,RP0
.org 0x4EB8
    POP16 RP0 ; ahn8_fs_write.c:1323      POP16 RP0
.org 0x4EBA
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1324      CMP16 RP0,RP1
.org 0x4EBC
    BNE +56 ; ahn8_fs_write.c:1325      BNE L_167
.org 0x4EBE
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1327      LDXI16 RP0,[RP3+8]
.org 0x4EC1
    PUSH16 RP0 ; ahn8_fs_write.c:1328      PUSH16 RP0
.org 0x4EC3
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1329      LDI16 RP0,g_blockbuf_0
.org 0x4EC7
    PUSH16 RP0 ; ahn8_fs_write.c:1330      PUSH16 RP0
.org 0x4EC9
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1331      LDXI16 RP0,[RP3+4]
.org 0x4ECC
    INC16 RP0 ; ahn8_fs_write.c:1332      INC16 RP0
.org 0x4ECE
    INC16 RP0 ; ahn8_fs_write.c:1333      INC16 RP0
.org 0x4ED0
    PUSH16 RP0 ; ahn8_fs_write.c:1334      PUSH16 RP0
.org 0x4ED2
    CALL 0x4C87 ; ahn8_fs_write.c:1335      CALL fn_w_58
.org 0x4ED5
    ADJSP +4 ; ahn8_fs_write.c:1336      ADJSP +4
.org 0x4ED7
    ANDI R1,0x0F ; ahn8_fs_write.c:1337      ANDI R1,15
.org 0x4EDA
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1338      MOV16 RP1,RP0
.org 0x4EDC
    POP16 RP0 ; ahn8_fs_write.c:1339      POP16 RP0
.org 0x4EDE
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1340      CMP16 RP0,RP1
.org 0x4EE0
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1341      LDI16 RP0,1
.org 0x4EE4
    BNE +4 ; ahn8_fs_write.c:1342      BNE +4
.org 0x4EE6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1343      LDI16 RP0,0
.org 0x4EEA
    OR R0,R1 ; ahn8_fs_write.c:1344      OR R0,R1
.org 0x4EEC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1345      LDI16 RP0,0
.org 0x4EF0
    BEQ +2 ; ahn8_fs_write.c:1346      BEQ +2
.org 0x4EF2
    INC16 RP0 ; ahn8_fs_write.c:1347      INC16 RP0
.org 0x4EF4
    JR +4 ; ahn8_fs_write.c:1348      JR L_168
.org 0x4EF6
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1350      LDI16 RP0,1
.org 0x4EFA
    OR R0,R1 ; ahn8_fs_write.c:1352      OR R0,R1
.org 0x4EFC
    BEQ +7 ; ahn8_fs_write.c:1353      BEQ L_165
.org 0x4EFE
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:1355      LDI16 RP0,0x0102
.org 0x4F02
    JMP 0x4FC7 ; ahn8_fs_write.c:1356      JMP L_149
.org 0x4F05
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1359      LDXI16 RP0,[RP3+8]
.org 0x4F08
    LDI16 RP1,0x0FFF ; ahn8_fs_write.c:1360      LDI16 RP1,0x0FFF
.org 0x4F0C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1361      CMP16 RP0,RP1
.org 0x4F0E
    BNE +31 ; ahn8_fs_write.c:1362      BNE L_171
.org 0x4F10
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1364      LDXI16 RP0,[RP3+6]
.org 0x4F13
    LDI16 RP1,0xFFF8 ; ahn8_fs_write.c:1365      LDI16 RP1,0xFFF8
.org 0x4F17
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1366      CMP16 RP0,RP1
.org 0x4F19
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1367      LDI16 RP0,1
.org 0x4F1D
    BHS +4 ; ahn8_fs_write.c:1368      BHS +4
.org 0x4F1F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1369      LDI16 RP0,0
.org 0x4F23
    OR R0,R1 ; ahn8_fs_write.c:1370      OR R0,R1
.org 0x4F25
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1371      LDI16 RP0,0
.org 0x4F29
    BEQ +2 ; ahn8_fs_write.c:1372      BEQ +2
.org 0x4F2B
    INC16 RP0 ; ahn8_fs_write.c:1373      INC16 RP0
.org 0x4F2D
    JR +4 ; ahn8_fs_write.c:1374      JR L_172
.org 0x4F2F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1376      LDI16 RP0,0
.org 0x4F33
    OR R0,R1 ; ahn8_fs_write.c:1378      OR R0,R1
.org 0x4F35
    BEQ +20 ; ahn8_fs_write.c:1379      BEQ L_169
.org 0x4F37
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1381      LDXI16 RP0,[RP3+2]
.org 0x4F3A
    PUSH16 RP0 ; ahn8_fs_write.c:1382      PUSH16 RP0
.org 0x4F3C
    LDI16 RP0,0xFFFF ; ahn8_fs_write.c:1383      LDI16 RP0,0xFFFF
.org 0x4F40
    POP16 RP1 ; ahn8_fs_write.c:1384      POP16 RP1
.org 0x4F42
    STX16 [RP1],RP0 ; ahn8_fs_write.c:1385      STX16 [RP1],RP0
.org 0x4F44
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1386      LDI16 RP0,0x0000
.org 0x4F48
    JMP 0x4FC7 ; ahn8_fs_write.c:1387      JMP L_149
.org 0x4F4B
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1391      LDXI16 RP0,[RP3+8]
.org 0x4F4E
    OR R0,R1 ; ahn8_fs_write.c:1392      OR R0,R1
.org 0x4F50
    BNE +81 ; ahn8_fs_write.c:1393      BNE L_176
.org 0x4F52
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1395      LDXI16 RP0,[RP3+6]
.org 0x4F55
    OR R0,R1 ; ahn8_fs_write.c:1396      OR R0,R1
.org 0x4F57
    BEQ +58 ; ahn8_fs_write.c:1397      BEQ L_178
.org 0x4F59
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1399      LDXI16 RP0,[RP3+6]
.org 0x4F5C
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:1400      LDI16 RP1,0x0002
.org 0x4F60
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1401      CMP16 RP0,RP1
.org 0x4F62
    BLO +31 ; ahn8_fs_write.c:1402      BLO L_180
.org 0x4F64
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1404      LDXI16 RP0,[RP3+6]
.org 0x4F67
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:1405      LDI16 RP1,0x1000
.org 0x4F6B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1406      CMP16 RP0,RP1
.org 0x4F6D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1407      LDI16 RP0,1
.org 0x4F71
    BHS +4 ; ahn8_fs_write.c:1408      BHS +4
.org 0x4F73
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1409      LDI16 RP0,0
.org 0x4F77
    OR R0,R1 ; ahn8_fs_write.c:1410      OR R0,R1
.org 0x4F79
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1411      LDI16 RP0,0
.org 0x4F7D
    BEQ +2 ; ahn8_fs_write.c:1412      BEQ +2
.org 0x4F7F
    INC16 RP0 ; ahn8_fs_write.c:1413      INC16 RP0
.org 0x4F81
    JR +4 ; ahn8_fs_write.c:1414      JR L_181
.org 0x4F83
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1416      LDI16 RP0,1
.org 0x4F87
    OR R0,R1 ; ahn8_fs_write.c:1418      OR R0,R1
.org 0x4F89
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1419      LDI16 RP0,0
.org 0x4F8D
    BEQ +2 ; ahn8_fs_write.c:1420      BEQ +2
.org 0x4F8F
    INC16 RP0 ; ahn8_fs_write.c:1421      INC16 RP0
.org 0x4F91
    JR +4 ; ahn8_fs_write.c:1422      JR L_179
.org 0x4F93
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1424      LDI16 RP0,0
.org 0x4F97
    OR R0,R1 ; ahn8_fs_write.c:1426      OR R0,R1
.org 0x4F99
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1427      LDI16 RP0,0
.org 0x4F9D
    BEQ +2 ; ahn8_fs_write.c:1428      BEQ +2
.org 0x4F9F
    INC16 RP0 ; ahn8_fs_write.c:1429      INC16 RP0
.org 0x4FA1
    JR +4 ; ahn8_fs_write.c:1430      JR L_177
.org 0x4FA3
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1432      LDI16 RP0,1
.org 0x4FA7
    OR R0,R1 ; ahn8_fs_write.c:1434      OR R0,R1
.org 0x4FA9
    BEQ +6 ; ahn8_fs_write.c:1435      BEQ L_174
.org 0x4FAB
    LDI16 RP0,0x010A ; ahn8_fs_write.c:1437      LDI16 RP0,0x010A
.org 0x4FAF
    JR +22 ; ahn8_fs_write.c:1438      JR L_149
.org 0x4FB1
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1441      LDXI16 RP0,[RP3+2]
.org 0x4FB4
    PUSH16 RP0 ; ahn8_fs_write.c:1442      PUSH16 RP0
.org 0x4FB6
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1443      LDXI16 RP0,[RP3+6]
.org 0x4FB9
    POP16 RP1 ; ahn8_fs_write.c:1444      POP16 RP1
.org 0x4FBB
    STX16 [RP1],RP0 ; ahn8_fs_write.c:1445      STX16 [RP1],RP0
.org 0x4FBD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1446      LDI16 RP0,0x0000
.org 0x4FC1
    JR +4 ; ahn8_fs_write.c:1447      JR L_149
.org 0x4FC3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1449      LDI16 RP0,0
.org 0x4FC7
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1451      LDI16 RP1,14
.org 0x4FCB
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1452      ADD16 RP3,RP1
.org 0x4FCD
    RET ; ahn8_fs_write.c:1453      RET
.org 0x4FCE
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1457      LDI16 RP1,14
.org 0x4FD2
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1458      SUB16 RP3,RP1
.org 0x4FD4
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1459      LDI16 RP1,0xA000
.org 0x4FD8
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1460      CMP16 RP3,RP1
.org 0x4FDA
    BHS +3 ; ahn8_fs_write.c:1461      BHS +3
.org 0x4FDC
    JMP 0x6B09 ; ahn8_fs_write.c:1462      JMP __frame_fault
.org 0x4FDF
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:1463      LDS16 RP0,[SP+4]
.org 0x4FE2
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1464      STXI16 [RP3+0],RP0
.org 0x4FE5
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:1465      LDS16 RP0,[SP+2]
.org 0x4FE8
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1466      STXI16 [RP3+2],RP0
.org 0x4FEB
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1473      LDXI16 RP0,[RP3+0]
.org 0x4FEE
    PUSH16 RP0 ; ahn8_fs_write.c:1474      PUSH16 RP0
.org 0x4FF0
    CALL 0x4D4B ; ahn8_fs_write.c:1475      CALL fn_fat_lba_60
.org 0x4FF3
    ADJSP +2 ; ahn8_fs_write.c:1476      ADJSP +2
.org 0x4FF5
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:1477      STXI16 [RP3+6],RP0
.org 0x4FF8
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1478      LDXI16 RP0,[RP3+0]
.org 0x4FFB
    PUSH16 RP0 ; ahn8_fs_write.c:1479      PUSH16 RP0
.org 0x4FFD
    CALL 0x4D89 ; ahn8_fs_write.c:1480      CALL fn_fat_offset_61
.org 0x5000
    ADJSP +2 ; ahn8_fs_write.c:1481      ADJSP +2
.org 0x5002
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1482      STXI16 [RP3+4],RP0
.org 0x5005
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1484      LDI16 RP0,0x0000
.org 0x5009
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1485      STXI16 [RP3+10],RP0
.org 0x500C
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1487      LDXI16 RP0,[RP3+10]
.org 0x500F
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:1488      LDI16 RP1,0x0002
.org 0x5013
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1489      CMP16 RP0,RP1
.org 0x5015
    BLO +3 ; ahn8_fs_write.c:1490      BLO +3
.org 0x5017
    JMP 0x50F0 ; ahn8_fs_write.c:1491      JMP L_192
.org 0x501A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1493      LDXI16 RP0,[RP3+6]
.org 0x501D
    PUSH16 RP0 ; ahn8_fs_write.c:1494      PUSH16 RP0
.org 0x501F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1495      LDXI16 RP0,[RP3+10]
.org 0x5022
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:1496      LDI16 RP1,0x0201
.org 0x5026
    CALL 0x6B0C ; ahn8_fs_write.c:1497      CALL __mul
.org 0x5029
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1498      MOV16 RP1,RP0
.org 0x502B
    POP16 RP0 ; ahn8_fs_write.c:1499      POP16 RP0
.org 0x502D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1500      ADD16 RP0,RP1
.org 0x502F
    PUSH16 RP0 ; ahn8_fs_write.c:1501      PUSH16 RP0
.org 0x5031
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1502      LDI16 RP0,g_blockbuf_0
.org 0x5035
    PUSH16 RP0 ; ahn8_fs_write.c:1503      PUSH16 RP0
.org 0x5037
    CALL 0x4C09 ; ahn8_fs_write.c:1504      CALL fn_rd_56
.org 0x503A
    ADJSP +4 ; ahn8_fs_write.c:1505      ADJSP +4
.org 0x503C
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:1506      STXI16 [RP3+8],RP0
.org 0x503F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1507      LDXI16 RP0,[RP3+8]
.org 0x5042
    OR R0,R1 ; ahn8_fs_write.c:1508      OR R0,R1
.org 0x5044
    BEQ +6 ; ahn8_fs_write.c:1509      BEQ L_194
.org 0x5046
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1511      LDXI16 RP0,[RP3+8]
.org 0x5049
    JMP 0x50FA ; ahn8_fs_write.c:1512      JMP L_182
.org 0x504C
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1515      LDI16 RP0,g_blockbuf_0
.org 0x5050
    PUSH16 RP0 ; ahn8_fs_write.c:1516      PUSH16 RP0
.org 0x5052
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1517      LDXI16 RP0,[RP3+4]
.org 0x5055
    PUSH16 RP0 ; ahn8_fs_write.c:1518      PUSH16 RP0
.org 0x5057
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1519      LDXI16 RP0,[RP3+2]
.org 0x505A
    PUSH16 RP0 ; ahn8_fs_write.c:1520      PUSH16 RP0
.org 0x505C
    CALL 0x4CE2 ; ahn8_fs_write.c:1521      CALL fn_sw_59
.org 0x505F
    ADJSP +6 ; ahn8_fs_write.c:1522      ADJSP +6
.org 0x5061
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1524      LDI16 RP0,g_blockbuf_0
.org 0x5065
    PUSH16 RP0 ; ahn8_fs_write.c:1525      PUSH16 RP0
.org 0x5067
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1526      LDXI16 RP0,[RP3+4]
.org 0x506A
    INC16 RP0 ; ahn8_fs_write.c:1527      INC16 RP0
.org 0x506C
    INC16 RP0 ; ahn8_fs_write.c:1528      INC16 RP0
.org 0x506E
    PUSH16 RP0 ; ahn8_fs_write.c:1529      PUSH16 RP0
.org 0x5070
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1530      LDI16 RP0,g_blockbuf_0
.org 0x5074
    PUSH16 RP0 ; ahn8_fs_write.c:1531      PUSH16 RP0
.org 0x5076
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1532      LDXI16 RP0,[RP3+4]
.org 0x5079
    INC16 RP0 ; ahn8_fs_write.c:1533      INC16 RP0
.org 0x507B
    INC16 RP0 ; ahn8_fs_write.c:1534      INC16 RP0
.org 0x507D
    PUSH16 RP0 ; ahn8_fs_write.c:1535      PUSH16 RP0
.org 0x507F
    CALL 0x4C87 ; ahn8_fs_write.c:1536      CALL fn_w_58
.org 0x5082
    ADJSP +4 ; ahn8_fs_write.c:1537      ADJSP +4
.org 0x5084
    LDI R0,0x00 ; ahn8_fs_write.c:1538      LDI R0,0
.org 0x5087
    ANDI R1,0xF0 ; ahn8_fs_write.c:1539      ANDI R1,240
.org 0x508A
    PUSH16 RP0 ; ahn8_fs_write.c:1540      PUSH16 RP0
.org 0x508C
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1541      LDXI16 RP0,[RP3+2]
.org 0x508F
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:1542      LDI16 RP1,0xFFFF
.org 0x5093
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1543      CMP16 RP0,RP1
.org 0x5095
    BNE +6 ; ahn8_fs_write.c:1544      BNE L_196
.org 0x5097
    LDI16 RP0,0x0FFF ; ahn8_fs_write.c:1546      LDI16 RP0,0x0FFF
.org 0x509B
    JR +4 ; ahn8_fs_write.c:1547      JR L_197
.org 0x509D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1549      LDI16 RP0,0x0000
.org 0x50A1
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1551      MOV16 RP1,RP0
.org 0x50A3
    POP16 RP0 ; ahn8_fs_write.c:1552      POP16 RP0
.org 0x50A5
    OR R0,R2 ; ahn8_fs_write.c:1553      OR R0,R2
.org 0x50A7
    OR R1,R3 ; ahn8_fs_write.c:1554      OR R1,R3
.org 0x50A9
    PUSH16 RP0 ; ahn8_fs_write.c:1555      PUSH16 RP0
.org 0x50AB
    CALL 0x4CE2 ; ahn8_fs_write.c:1556      CALL fn_sw_59
.org 0x50AE
    ADJSP +6 ; ahn8_fs_write.c:1557      ADJSP +6
.org 0x50B0
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:1559      LDXI16 RP0,[RP3+6]
.org 0x50B3
    PUSH16 RP0 ; ahn8_fs_write.c:1560      PUSH16 RP0
.org 0x50B5
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1561      LDXI16 RP0,[RP3+10]
.org 0x50B8
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:1562      LDI16 RP1,0x0201
.org 0x50BC
    CALL 0x6B0C ; ahn8_fs_write.c:1563      CALL __mul
.org 0x50BF
    MOV16 RP1,RP0 ; ahn8_fs_write.c:1564      MOV16 RP1,RP0
.org 0x50C1
    POP16 RP0 ; ahn8_fs_write.c:1565      POP16 RP0
.org 0x50C3
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1566      ADD16 RP0,RP1
.org 0x50C5
    PUSH16 RP0 ; ahn8_fs_write.c:1567      PUSH16 RP0
.org 0x50C7
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1568      LDI16 RP0,g_blockbuf_0
.org 0x50CB
    PUSH16 RP0 ; ahn8_fs_write.c:1569      PUSH16 RP0
.org 0x50CD
    CALL 0x4C48 ; ahn8_fs_write.c:1570      CALL fn_wr_57
.org 0x50D0
    ADJSP +4 ; ahn8_fs_write.c:1571      ADJSP +4
.org 0x50D2
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:1572      STXI16 [RP3+8],RP0
.org 0x50D5
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1573      LDXI16 RP0,[RP3+8]
.org 0x50D8
    OR R0,R1 ; ahn8_fs_write.c:1574      OR R0,R1
.org 0x50DA
    BEQ +5 ; ahn8_fs_write.c:1575      BEQ L_198
.org 0x50DC
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:1577      LDXI16 RP0,[RP3+8]
.org 0x50DF
    JR +25 ; ahn8_fs_write.c:1578      JR L_182
.org 0x50E1
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:1583      LDXI16 RP0,[RP3+10]
.org 0x50E4
    MOV16 RP2,RP0 ; ahn8_fs_write.c:1584      MOV16 RP2,RP0
.org 0x50E6
    INC16 RP0 ; ahn8_fs_write.c:1585      INC16 RP0
.org 0x50E8
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:1586      STXI16 [RP3+10],RP0
.org 0x50EB
    MOV16 RP0,RP2 ; ahn8_fs_write.c:1587      MOV16 RP0,RP2
.org 0x50ED
    JMP 0x500C ; ahn8_fs_write.c:1588      JMP L_190
.org 0x50F0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1592      LDI16 RP0,0x0000
.org 0x50F4
    JR +4 ; ahn8_fs_write.c:1593      JR L_182
.org 0x50F6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1595      LDI16 RP0,0
.org 0x50FA
    LDI16 RP1,0x000E ; ahn8_fs_write.c:1597      LDI16 RP1,14
.org 0x50FE
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1598      ADD16 RP3,RP1
.org 0x5100
    RET ; ahn8_fs_write.c:1599      RET
.org 0x5101
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1603      LDI16 RP1,10
.org 0x5105
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1604      SUB16 RP3,RP1
.org 0x5107
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1605      LDI16 RP1,0xA000
.org 0x510B
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1606      CMP16 RP3,RP1
.org 0x510D
    BHS +3 ; ahn8_fs_write.c:1607      BHS +3
.org 0x510F
    JMP 0x6B09 ; ahn8_fs_write.c:1608      JMP __frame_fault
.org 0x5112
    LDI16 RP0,0x0041 ; ahn8_fs_write.c:1614      LDI16 RP0,0x0041
.org 0x5116
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1615      STXI16 [RP3+0],RP0
.org 0x5119
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1617      LDXI16 RP0,[RP3+0]
.org 0x511C
    LDI16 RP1,0x0047 ; ahn8_fs_write.c:1618      LDI16 RP1,0x0047
.org 0x5120
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1619      CMP16 RP0,RP1
.org 0x5122
    BLS +3 ; ahn8_fs_write.c:1620      BLS +3
.org 0x5124
    JMP 0x52D3 ; ahn8_fs_write.c:1621      JMP L_209
.org 0x5127
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1623      LDXI16 RP0,[RP3+0]
.org 0x512A
    PUSH16 RP0 ; ahn8_fs_write.c:1624      PUSH16 RP0
.org 0x512C
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1625      LDI16 RP0,g_blockbuf_0
.org 0x5130
    PUSH16 RP0 ; ahn8_fs_write.c:1626      PUSH16 RP0
.org 0x5132
    CALL 0x4C09 ; ahn8_fs_write.c:1627      CALL fn_rd_56
.org 0x5135
    ADJSP +4 ; ahn8_fs_write.c:1628      ADJSP +4
.org 0x5137
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1629      STXI16 [RP3+2],RP0
.org 0x513A
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1630      LDXI16 RP0,[RP3+2]
.org 0x513D
    OR R0,R1 ; ahn8_fs_write.c:1631      OR R0,R1
.org 0x513F
    BEQ +6 ; ahn8_fs_write.c:1632      BEQ L_211
.org 0x5141
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1634      LDXI16 RP0,[RP3+2]
.org 0x5144
    JMP 0x52DD ; ahn8_fs_write.c:1635      JMP L_200
.org 0x5147
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1638      LDI16 RP0,g_blockbuf_0
.org 0x514B
    PUSH16 RP0 ; ahn8_fs_write.c:1639      PUSH16 RP0
.org 0x514D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1640      LDI16 RP0,0x0000
.org 0x5151
    PUSH16 RP0 ; ahn8_fs_write.c:1641      PUSH16 RP0
.org 0x5153
    CALL 0x4C87 ; ahn8_fs_write.c:1642      CALL fn_w_58
.org 0x5156
    ADJSP +4 ; ahn8_fs_write.c:1643      ADJSP +4
.org 0x5158
    LDI16 RP1,0x5252 ; ahn8_fs_write.c:1644      LDI16 RP1,0x5252
.org 0x515C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1645      CMP16 RP0,RP1
.org 0x515E
    BNE +45 ; ahn8_fs_write.c:1646      BNE L_223
.org 0x5160
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1648      LDI16 RP0,g_blockbuf_0
.org 0x5164
    PUSH16 RP0 ; ahn8_fs_write.c:1649      PUSH16 RP0
.org 0x5166
    LDI16 RP0,0x0002 ; ahn8_fs_write.c:1650      LDI16 RP0,0x0002
.org 0x516A
    PUSH16 RP0 ; ahn8_fs_write.c:1651      PUSH16 RP0
.org 0x516C
    CALL 0x4C87 ; ahn8_fs_write.c:1652      CALL fn_w_58
.org 0x516F
    ADJSP +4 ; ahn8_fs_write.c:1653      ADJSP +4
.org 0x5171
    LDI16 RP1,0x4161 ; ahn8_fs_write.c:1654      LDI16 RP1,0x4161
.org 0x5175
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1655      CMP16 RP0,RP1
.org 0x5177
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1656      LDI16 RP0,1
.org 0x517B
    BNE +4 ; ahn8_fs_write.c:1657      BNE +4
.org 0x517D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1658      LDI16 RP0,0
.org 0x5181
    OR R0,R1 ; ahn8_fs_write.c:1659      OR R0,R1
.org 0x5183
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1660      LDI16 RP0,0
.org 0x5187
    BEQ +2 ; ahn8_fs_write.c:1661      BEQ +2
.org 0x5189
    INC16 RP0 ; ahn8_fs_write.c:1662      INC16 RP0
.org 0x518B
    JR +4 ; ahn8_fs_write.c:1663      JR L_224
.org 0x518D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1665      LDI16 RP0,1
.org 0x5191
    OR R0,R1 ; ahn8_fs_write.c:1667      OR R0,R1
.org 0x5193
    BNE +45 ; ahn8_fs_write.c:1668      BNE L_221
.org 0x5195
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1671      LDI16 RP0,g_blockbuf_0
.org 0x5199
    PUSH16 RP0 ; ahn8_fs_write.c:1672      PUSH16 RP0
.org 0x519B
    LDI16 RP0,0x01E4 ; ahn8_fs_write.c:1673      LDI16 RP0,0x01E4
.org 0x519F
    PUSH16 RP0 ; ahn8_fs_write.c:1674      PUSH16 RP0
.org 0x51A1
    CALL 0x4C87 ; ahn8_fs_write.c:1675      CALL fn_w_58
.org 0x51A4
    ADJSP +4 ; ahn8_fs_write.c:1676      ADJSP +4
.org 0x51A6
    LDI16 RP1,0x7272 ; ahn8_fs_write.c:1677      LDI16 RP1,0x7272
.org 0x51AA
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1678      CMP16 RP0,RP1
.org 0x51AC
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1679      LDI16 RP0,1
.org 0x51B0
    BNE +4 ; ahn8_fs_write.c:1680      BNE +4
.org 0x51B2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1681      LDI16 RP0,0
.org 0x51B6
    OR R0,R1 ; ahn8_fs_write.c:1683      OR R0,R1
.org 0x51B8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1684      LDI16 RP0,0
.org 0x51BC
    BEQ +2 ; ahn8_fs_write.c:1685      BEQ +2
.org 0x51BE
    INC16 RP0 ; ahn8_fs_write.c:1686      INC16 RP0
.org 0x51C0
    JR +4 ; ahn8_fs_write.c:1687      JR L_222
.org 0x51C2
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1689      LDI16 RP0,1
.org 0x51C6
    OR R0,R1 ; ahn8_fs_write.c:1692      OR R0,R1
.org 0x51C8
    BNE +45 ; ahn8_fs_write.c:1693      BNE L_219
.org 0x51CA
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1695      LDI16 RP0,g_blockbuf_0
.org 0x51CE
    PUSH16 RP0 ; ahn8_fs_write.c:1696      PUSH16 RP0
.org 0x51D0
    LDI16 RP0,0x01E6 ; ahn8_fs_write.c:1697      LDI16 RP0,0x01E6
.org 0x51D4
    PUSH16 RP0 ; ahn8_fs_write.c:1698      PUSH16 RP0
.org 0x51D6
    CALL 0x4C87 ; ahn8_fs_write.c:1699      CALL fn_w_58
.org 0x51D9
    ADJSP +4 ; ahn8_fs_write.c:1700      ADJSP +4
.org 0x51DB
    LDI16 RP1,0x6141 ; ahn8_fs_write.c:1701      LDI16 RP1,0x6141
.org 0x51DF
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1702      CMP16 RP0,RP1
.org 0x51E1
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1703      LDI16 RP0,1
.org 0x51E5
    BNE +4 ; ahn8_fs_write.c:1704      BNE +4
.org 0x51E7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1705      LDI16 RP0,0
.org 0x51EB
    OR R0,R1 ; ahn8_fs_write.c:1706      OR R0,R1
.org 0x51ED
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1707      LDI16 RP0,0
.org 0x51F1
    BEQ +2 ; ahn8_fs_write.c:1708      BEQ +2
.org 0x51F3
    INC16 RP0 ; ahn8_fs_write.c:1709      INC16 RP0
.org 0x51F5
    JR +4 ; ahn8_fs_write.c:1710      JR L_220
.org 0x51F7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1712      LDI16 RP0,1
.org 0x51FB
    OR R0,R1 ; ahn8_fs_write.c:1714      OR R0,R1
.org 0x51FD
    BNE +45 ; ahn8_fs_write.c:1715      BNE L_217
.org 0x51FF
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1718      LDI16 RP0,g_blockbuf_0
.org 0x5203
    PUSH16 RP0 ; ahn8_fs_write.c:1719      PUSH16 RP0
.org 0x5205
    LDI16 RP0,0x01FC ; ahn8_fs_write.c:1720      LDI16 RP0,0x01FC
.org 0x5209
    PUSH16 RP0 ; ahn8_fs_write.c:1721      PUSH16 RP0
.org 0x520B
    CALL 0x4C87 ; ahn8_fs_write.c:1722      CALL fn_w_58
.org 0x520E
    ADJSP +4 ; ahn8_fs_write.c:1723      ADJSP +4
.org 0x5210
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:1724      LDI16 RP1,0x0000
.org 0x5214
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1725      CMP16 RP0,RP1
.org 0x5216
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1726      LDI16 RP0,1
.org 0x521A
    BNE +4 ; ahn8_fs_write.c:1727      BNE +4
.org 0x521C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1728      LDI16 RP0,0
.org 0x5220
    OR R0,R1 ; ahn8_fs_write.c:1730      OR R0,R1
.org 0x5222
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1731      LDI16 RP0,0
.org 0x5226
    BEQ +2 ; ahn8_fs_write.c:1732      BEQ +2
.org 0x5228
    INC16 RP0 ; ahn8_fs_write.c:1733      INC16 RP0
.org 0x522A
    JR +4 ; ahn8_fs_write.c:1734      JR L_218
.org 0x522C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1736      LDI16 RP0,1
.org 0x5230
    OR R0,R1 ; ahn8_fs_write.c:1739      OR R0,R1
.org 0x5232
    BNE +45 ; ahn8_fs_write.c:1740      BNE L_215
.org 0x5234
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1742      LDI16 RP0,g_blockbuf_0
.org 0x5238
    PUSH16 RP0 ; ahn8_fs_write.c:1743      PUSH16 RP0
.org 0x523A
    LDI16 RP0,0x01FE ; ahn8_fs_write.c:1744      LDI16 RP0,0x01FE
.org 0x523E
    PUSH16 RP0 ; ahn8_fs_write.c:1745      PUSH16 RP0
.org 0x5240
    CALL 0x4C87 ; ahn8_fs_write.c:1746      CALL fn_w_58
.org 0x5243
    ADJSP +4 ; ahn8_fs_write.c:1747      ADJSP +4
.org 0x5245
    LDI16 RP1,0xAA55 ; ahn8_fs_write.c:1748      LDI16 RP1,0xAA55
.org 0x5249
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1749      CMP16 RP0,RP1
.org 0x524B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1750      LDI16 RP0,1
.org 0x524F
    BNE +4 ; ahn8_fs_write.c:1751      BNE +4
.org 0x5251
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1752      LDI16 RP0,0
.org 0x5255
    OR R0,R1 ; ahn8_fs_write.c:1753      OR R0,R1
.org 0x5257
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1754      LDI16 RP0,0
.org 0x525B
    BEQ +2 ; ahn8_fs_write.c:1755      BEQ +2
.org 0x525D
    INC16 RP0 ; ahn8_fs_write.c:1756      INC16 RP0
.org 0x525F
    JR +4 ; ahn8_fs_write.c:1757      JR L_216
.org 0x5261
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1759      LDI16 RP0,1
.org 0x5265
    OR R0,R1 ; ahn8_fs_write.c:1762      OR R0,R1
.org 0x5267
    BEQ +6 ; ahn8_fs_write.c:1763      BEQ L_213
.org 0x5269
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:1766      LDI16 RP0,0x0101
.org 0x526D
    JR +110 ; ahn8_fs_write.c:1767      JR L_200
.org 0x526F
    LDI16 RP0,0x01E8 ; ahn8_fs_write.c:1770      LDI16 RP0,0x01E8
.org 0x5273
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1771      STXI16 [RP3+4],RP0
.org 0x5276
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1773      LDXI16 RP0,[RP3+4]
.org 0x5279
    LDI16 RP1,0x01F0 ; ahn8_fs_write.c:1774      LDI16 RP1,0x01F0
.org 0x527D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1775      CMP16 RP0,RP1
.org 0x527F
    BHS +36 ; ahn8_fs_write.c:1776      BHS L_228
.org 0x5281
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1778      LDI16 RP0,g_blockbuf_0
.org 0x5285
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:1779      LDXI16 RP1,[RP3+4]
.org 0x5288
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1780      ADD16 RP0,RP1
.org 0x528A
    PUSH16 RP0 ; ahn8_fs_write.c:1781      PUSH16 RP0
.org 0x528C
    LDI16 RP0,0x00FF ; ahn8_fs_write.c:1782      LDI16 RP0,0x00FF
.org 0x5290
    LDI R1,0x00 ; ahn8_fs_write.c:1783      LDI R1,0
.org 0x5293
    POP16 RP1 ; ahn8_fs_write.c:1784      POP16 RP1
.org 0x5295
    STX [RP1],R0 ; ahn8_fs_write.c:1785      STX [RP1],R0
.org 0x5297
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:1787      LDXI16 RP0,[RP3+4]
.org 0x529A
    MOV16 RP2,RP0 ; ahn8_fs_write.c:1788      MOV16 RP2,RP0
.org 0x529C
    INC16 RP0 ; ahn8_fs_write.c:1789      INC16 RP0
.org 0x529E
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:1790      STXI16 [RP3+4],RP0
.org 0x52A1
    MOV16 RP0,RP2 ; ahn8_fs_write.c:1791      MOV16 RP0,RP2
.org 0x52A3
    JR -47 ; ahn8_fs_write.c:1792      JR L_226
.org 0x52A5
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1796      LDXI16 RP0,[RP3+0]
.org 0x52A8
    PUSH16 RP0 ; ahn8_fs_write.c:1797      PUSH16 RP0
.org 0x52AA
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1798      LDI16 RP0,g_blockbuf_0
.org 0x52AE
    PUSH16 RP0 ; ahn8_fs_write.c:1799      PUSH16 RP0
.org 0x52B0
    CALL 0x4C48 ; ahn8_fs_write.c:1800      CALL fn_wr_57
.org 0x52B3
    ADJSP +4 ; ahn8_fs_write.c:1801      ADJSP +4
.org 0x52B5
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:1802      STXI16 [RP3+2],RP0
.org 0x52B8
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1803      LDXI16 RP0,[RP3+2]
.org 0x52BB
    OR R0,R1 ; ahn8_fs_write.c:1804      OR R0,R1
.org 0x52BD
    BEQ +5 ; ahn8_fs_write.c:1805      BEQ L_229
.org 0x52BF
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:1807      LDXI16 RP0,[RP3+2]
.org 0x52C2
    JR +25 ; ahn8_fs_write.c:1808      JR L_200
.org 0x52C4
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1813      LDXI16 RP0,[RP3+0]
.org 0x52C7
    LDI16 RP1,0x0006 ; ahn8_fs_write.c:1814      LDI16 RP1,0x0006
.org 0x52CB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1815      ADD16 RP0,RP1
.org 0x52CD
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1816      STXI16 [RP3+0],RP0
.org 0x52D0
    JMP 0x5119 ; ahn8_fs_write.c:1817      JMP L_207
.org 0x52D3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1821      LDI16 RP0,0x0000
.org 0x52D7
    JR +4 ; ahn8_fs_write.c:1822      JR L_200
.org 0x52D9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1824      LDI16 RP0,0
.org 0x52DD
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1826      LDI16 RP1,10
.org 0x52E1
    ADD16 RP3,RP1 ; ahn8_fs_write.c:1827      ADD16 RP3,RP1
.org 0x52E3
    RET ; ahn8_fs_write.c:1828      RET
.org 0x52E4
    LDI16 RP1,0x000A ; ahn8_fs_write.c:1832      LDI16 RP1,10
.org 0x52E8
    SUB16 RP3,RP1 ; ahn8_fs_write.c:1833      SUB16 RP3,RP1
.org 0x52EA
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:1834      LDI16 RP1,0xA000
.org 0x52EE
    CMP16 RP3,RP1 ; ahn8_fs_write.c:1835      CMP16 RP3,RP1
.org 0x52F0
    BHS +3 ; ahn8_fs_write.c:1836      BHS +3
.org 0x52F2
    JMP 0x6B09 ; ahn8_fs_write.c:1837      JMP __frame_fault
.org 0x52F5
    CALL 0x2997 ; ahn8_fs_write.c:1841      CALL c_61686E385F66735F6D6F756E74
.org 0x52F8
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1842      STXI16 [RP3+0],RP0
.org 0x52FB
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1843      LDXI16 RP0,[RP3+0]
.org 0x52FE
    OR R0,R1 ; ahn8_fs_write.c:1844      OR R0,R1
.org 0x5300
    BEQ +6 ; ahn8_fs_write.c:1845      BEQ L_235
.org 0x5302
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1847      LDXI16 RP0,[RP3+0]
.org 0x5305
    JMP 0x5788 ; ahn8_fs_write.c:1848      JMP L_231
.org 0x5308
    CALL 0x387D ; ahn8_fs_write.c:1851      CALL c_61686E385F66735F636C6F7365
.org 0x530B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1853      LDI16 RP0,0x0000
.org 0x530F
    PUSH16 RP0 ; ahn8_fs_write.c:1854      PUSH16 RP0
.org 0x5311
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1855      LDI16 RP0,g_blockbuf_0
.org 0x5315
    PUSH16 RP0 ; ahn8_fs_write.c:1856      PUSH16 RP0
.org 0x5317
    CALL 0x4C09 ; ahn8_fs_write.c:1857      CALL fn_rd_56
.org 0x531A
    ADJSP +4 ; ahn8_fs_write.c:1858      ADJSP +4
.org 0x531C
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1859      STXI16 [RP3+0],RP0
.org 0x531F
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1860      LDXI16 RP0,[RP3+0]
.org 0x5322
    OR R0,R1 ; ahn8_fs_write.c:1861      OR R0,R1
.org 0x5324
    BEQ +6 ; ahn8_fs_write.c:1862      BEQ L_237
.org 0x5326
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1864      LDXI16 RP0,[RP3+0]
.org 0x5329
    JMP 0x5788 ; ahn8_fs_write.c:1865      JMP L_231
.org 0x532C
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1868      LDI16 RP0,g_blockbuf_0
.org 0x5330
    PUSH16 RP0 ; ahn8_fs_write.c:1869      PUSH16 RP0
.org 0x5332
    LDI16 RP0,0x01C6 ; ahn8_fs_write.c:1870      LDI16 RP0,0x01C6
.org 0x5336
    PUSH16 RP0 ; ahn8_fs_write.c:1871      PUSH16 RP0
.org 0x5338
    CALL 0x4C87 ; ahn8_fs_write.c:1872      CALL fn_w_58
.org 0x533B
    ADJSP +4 ; ahn8_fs_write.c:1873      ADJSP +4
.org 0x533D
    LDI16 RP1,0x0040 ; ahn8_fs_write.c:1874      LDI16 RP1,0x0040
.org 0x5341
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1875      CMP16 RP0,RP1
.org 0x5343
    BNE +45 ; ahn8_fs_write.c:1876      BNE L_245
.org 0x5345
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1878      LDI16 RP0,g_blockbuf_0
.org 0x5349
    PUSH16 RP0 ; ahn8_fs_write.c:1879      PUSH16 RP0
.org 0x534B
    LDI16 RP0,0x01C8 ; ahn8_fs_write.c:1880      LDI16 RP0,0x01C8
.org 0x534F
    PUSH16 RP0 ; ahn8_fs_write.c:1881      PUSH16 RP0
.org 0x5351
    CALL 0x4C87 ; ahn8_fs_write.c:1882      CALL fn_w_58
.org 0x5354
    ADJSP +4 ; ahn8_fs_write.c:1883      ADJSP +4
.org 0x5356
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:1884      LDI16 RP1,0x0000
.org 0x535A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1885      CMP16 RP0,RP1
.org 0x535C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1886      LDI16 RP0,1
.org 0x5360
    BNE +4 ; ahn8_fs_write.c:1887      BNE +4
.org 0x5362
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1888      LDI16 RP0,0
.org 0x5366
    OR R0,R1 ; ahn8_fs_write.c:1889      OR R0,R1
.org 0x5368
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1890      LDI16 RP0,0
.org 0x536C
    BEQ +2 ; ahn8_fs_write.c:1891      BEQ +2
.org 0x536E
    INC16 RP0 ; ahn8_fs_write.c:1892      INC16 RP0
.org 0x5370
    JR +4 ; ahn8_fs_write.c:1893      JR L_246
.org 0x5372
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1895      LDI16 RP0,1
.org 0x5376
    OR R0,R1 ; ahn8_fs_write.c:1897      OR R0,R1
.org 0x5378
    BNE +45 ; ahn8_fs_write.c:1898      BNE L_243
.org 0x537A
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1901      LDI16 RP0,g_blockbuf_0
.org 0x537E
    PUSH16 RP0 ; ahn8_fs_write.c:1902      PUSH16 RP0
.org 0x5380
    LDI16 RP0,0x01CA ; ahn8_fs_write.c:1903      LDI16 RP0,0x01CA
.org 0x5384
    PUSH16 RP0 ; ahn8_fs_write.c:1904      PUSH16 RP0
.org 0x5386
    CALL 0x4C87 ; ahn8_fs_write.c:1905      CALL fn_w_58
.org 0x5389
    ADJSP +4 ; ahn8_fs_write.c:1906      ADJSP +4
.org 0x538B
    LDI16 RP1,0x0422 ; ahn8_fs_write.c:1907      LDI16 RP1,0x0422
.org 0x538F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1908      CMP16 RP0,RP1
.org 0x5391
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1909      LDI16 RP0,1
.org 0x5395
    BNE +4 ; ahn8_fs_write.c:1910      BNE +4
.org 0x5397
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1911      LDI16 RP0,0
.org 0x539B
    OR R0,R1 ; ahn8_fs_write.c:1913      OR R0,R1
.org 0x539D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1914      LDI16 RP0,0
.org 0x53A1
    BEQ +2 ; ahn8_fs_write.c:1915      BEQ +2
.org 0x53A3
    INC16 RP0 ; ahn8_fs_write.c:1916      INC16 RP0
.org 0x53A5
    JR +4 ; ahn8_fs_write.c:1917      JR L_244
.org 0x53A7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1919      LDI16 RP0,1
.org 0x53AB
    OR R0,R1 ; ahn8_fs_write.c:1922      OR R0,R1
.org 0x53AD
    BNE +45 ; ahn8_fs_write.c:1923      BNE L_241
.org 0x53AF
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1925      LDI16 RP0,g_blockbuf_0
.org 0x53B3
    PUSH16 RP0 ; ahn8_fs_write.c:1926      PUSH16 RP0
.org 0x53B5
    LDI16 RP0,0x01CC ; ahn8_fs_write.c:1927      LDI16 RP0,0x01CC
.org 0x53B9
    PUSH16 RP0 ; ahn8_fs_write.c:1928      PUSH16 RP0
.org 0x53BB
    CALL 0x4C87 ; ahn8_fs_write.c:1929      CALL fn_w_58
.org 0x53BE
    ADJSP +4 ; ahn8_fs_write.c:1930      ADJSP +4
.org 0x53C0
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:1931      LDI16 RP1,0x0001
.org 0x53C4
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1932      CMP16 RP0,RP1
.org 0x53C6
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1933      LDI16 RP0,1
.org 0x53CA
    BNE +4 ; ahn8_fs_write.c:1934      BNE +4
.org 0x53CC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1935      LDI16 RP0,0
.org 0x53D0
    OR R0,R1 ; ahn8_fs_write.c:1936      OR R0,R1
.org 0x53D2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1937      LDI16 RP0,0
.org 0x53D6
    BEQ +2 ; ahn8_fs_write.c:1938      BEQ +2
.org 0x53D8
    INC16 RP0 ; ahn8_fs_write.c:1939      INC16 RP0
.org 0x53DA
    JR +4 ; ahn8_fs_write.c:1940      JR L_242
.org 0x53DC
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1942      LDI16 RP0,1
.org 0x53E0
    OR R0,R1 ; ahn8_fs_write.c:1945      OR R0,R1
.org 0x53E2
    BEQ +7 ; ahn8_fs_write.c:1946      BEQ L_239
.org 0x53E4
    LDI16 RP0,0x010A ; ahn8_fs_write.c:1949      LDI16 RP0,0x010A
.org 0x53E8
    JMP 0x5788 ; ahn8_fs_write.c:1950      JMP L_231
.org 0x53EB
    LDI16 RP0,0x0040 ; ahn8_fs_write.c:1953      LDI16 RP0,0x0040
.org 0x53EF
    PUSH16 RP0 ; ahn8_fs_write.c:1954      PUSH16 RP0
.org 0x53F1
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1955      LDI16 RP0,g_blockbuf_0
.org 0x53F5
    PUSH16 RP0 ; ahn8_fs_write.c:1956      PUSH16 RP0
.org 0x53F7
    CALL 0x4C09 ; ahn8_fs_write.c:1957      CALL fn_rd_56
.org 0x53FA
    ADJSP +4 ; ahn8_fs_write.c:1958      ADJSP +4
.org 0x53FC
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:1959      STXI16 [RP3+0],RP0
.org 0x53FF
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1960      LDXI16 RP0,[RP3+0]
.org 0x5402
    OR R0,R1 ; ahn8_fs_write.c:1961      OR R0,R1
.org 0x5404
    BEQ +6 ; ahn8_fs_write.c:1962      BEQ L_247
.org 0x5406
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:1964      LDXI16 RP0,[RP3+0]
.org 0x5409
    JMP 0x5788 ; ahn8_fs_write.c:1965      JMP L_231
.org 0x540C
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1968      LDI16 RP0,g_blockbuf_0
.org 0x5410
    LDI16 RP1,0x000D ; ahn8_fs_write.c:1969      LDI16 RP1,0x000D
.org 0x5414
    ADD16 RP0,RP1 ; ahn8_fs_write.c:1970      ADD16 RP0,RP1
.org 0x5416
    LDX R0,[RP0] ; ahn8_fs_write.c:1971      LDX R0,[RP0]
.org 0x5418
    LDI R1,0x00 ; ahn8_fs_write.c:1972      LDI R1,0
.org 0x541B
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:1973      LDI16 RP1,0x0001
.org 0x541F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1974      CMP16 RP0,RP1
.org 0x5421
    BNE +45 ; ahn8_fs_write.c:1975      BNE L_269
.org 0x5423
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1977      LDI16 RP0,g_blockbuf_0
.org 0x5427
    PUSH16 RP0 ; ahn8_fs_write.c:1978      PUSH16 RP0
.org 0x5429
    LDI16 RP0,0x000E ; ahn8_fs_write.c:1979      LDI16 RP0,0x000E
.org 0x542D
    PUSH16 RP0 ; ahn8_fs_write.c:1980      PUSH16 RP0
.org 0x542F
    CALL 0x4C87 ; ahn8_fs_write.c:1981      CALL fn_w_58
.org 0x5432
    ADJSP +4 ; ahn8_fs_write.c:1982      ADJSP +4
.org 0x5434
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:1983      LDI16 RP1,0x0020
.org 0x5438
    CMP16 RP0,RP1 ; ahn8_fs_write.c:1984      CMP16 RP0,RP1
.org 0x543A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1985      LDI16 RP0,1
.org 0x543E
    BNE +4 ; ahn8_fs_write.c:1986      BNE +4
.org 0x5440
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1987      LDI16 RP0,0
.org 0x5444
    OR R0,R1 ; ahn8_fs_write.c:1988      OR R0,R1
.org 0x5446
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:1989      LDI16 RP0,0
.org 0x544A
    BEQ +2 ; ahn8_fs_write.c:1990      BEQ +2
.org 0x544C
    INC16 RP0 ; ahn8_fs_write.c:1991      INC16 RP0
.org 0x544E
    JR +4 ; ahn8_fs_write.c:1992      JR L_270
.org 0x5450
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:1994      LDI16 RP0,1
.org 0x5454
    OR R0,R1 ; ahn8_fs_write.c:1996      OR R0,R1
.org 0x5456
    BNE +43 ; ahn8_fs_write.c:1997      BNE L_267
.org 0x5458
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:1999      LDI16 RP0,g_blockbuf_0
.org 0x545C
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:2000      LDI16 RP1,0x0010
.org 0x5460
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2001      ADD16 RP0,RP1
.org 0x5462
    LDX R0,[RP0] ; ahn8_fs_write.c:2002      LDX R0,[RP0]
.org 0x5464
    LDI R1,0x00 ; ahn8_fs_write.c:2003      LDI R1,0
.org 0x5467
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:2004      LDI16 RP1,0x0002
.org 0x546B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2005      CMP16 RP0,RP1
.org 0x546D
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2006      LDI16 RP0,1
.org 0x5471
    BNE +4 ; ahn8_fs_write.c:2007      BNE +4
.org 0x5473
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2008      LDI16 RP0,0
.org 0x5477
    OR R0,R1 ; ahn8_fs_write.c:2009      OR R0,R1
.org 0x5479
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2010      LDI16 RP0,0
.org 0x547D
    BEQ +2 ; ahn8_fs_write.c:2011      BEQ +2
.org 0x547F
    INC16 RP0 ; ahn8_fs_write.c:2012      INC16 RP0
.org 0x5481
    JR +4 ; ahn8_fs_write.c:2013      JR L_268
.org 0x5483
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2015      LDI16 RP0,1
.org 0x5487
    OR R0,R1 ; ahn8_fs_write.c:2017      OR R0,R1
.org 0x5489
    BNE +45 ; ahn8_fs_write.c:2018      BNE L_265
.org 0x548B
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2021      LDI16 RP0,g_blockbuf_0
.org 0x548F
    PUSH16 RP0 ; ahn8_fs_write.c:2022      PUSH16 RP0
.org 0x5491
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:2023      LDI16 RP0,0x0020
.org 0x5495
    PUSH16 RP0 ; ahn8_fs_write.c:2024      PUSH16 RP0
.org 0x5497
    CALL 0x4C87 ; ahn8_fs_write.c:2025      CALL fn_w_58
.org 0x549A
    ADJSP +4 ; ahn8_fs_write.c:2026      ADJSP +4
.org 0x549C
    LDI16 RP1,0x0422 ; ahn8_fs_write.c:2027      LDI16 RP1,0x0422
.org 0x54A0
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2028      CMP16 RP0,RP1
.org 0x54A2
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2029      LDI16 RP0,1
.org 0x54A6
    BNE +4 ; ahn8_fs_write.c:2030      BNE +4
.org 0x54A8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2031      LDI16 RP0,0
.org 0x54AC
    OR R0,R1 ; ahn8_fs_write.c:2033      OR R0,R1
.org 0x54AE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2034      LDI16 RP0,0
.org 0x54B2
    BEQ +2 ; ahn8_fs_write.c:2035      BEQ +2
.org 0x54B4
    INC16 RP0 ; ahn8_fs_write.c:2036      INC16 RP0
.org 0x54B6
    JR +4 ; ahn8_fs_write.c:2037      JR L_266
.org 0x54B8
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2039      LDI16 RP0,1
.org 0x54BC
    OR R0,R1 ; ahn8_fs_write.c:2042      OR R0,R1
.org 0x54BE
    BNE +45 ; ahn8_fs_write.c:2043      BNE L_263
.org 0x54C0
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2045      LDI16 RP0,g_blockbuf_0
.org 0x54C4
    PUSH16 RP0 ; ahn8_fs_write.c:2046      PUSH16 RP0
.org 0x54C6
    LDI16 RP0,0x0022 ; ahn8_fs_write.c:2047      LDI16 RP0,0x0022
.org 0x54CA
    PUSH16 RP0 ; ahn8_fs_write.c:2048      PUSH16 RP0
.org 0x54CC
    CALL 0x4C87 ; ahn8_fs_write.c:2049      CALL fn_w_58
.org 0x54CF
    ADJSP +4 ; ahn8_fs_write.c:2050      ADJSP +4
.org 0x54D1
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:2051      LDI16 RP1,0x0001
.org 0x54D5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2052      CMP16 RP0,RP1
.org 0x54D7
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2053      LDI16 RP0,1
.org 0x54DB
    BNE +4 ; ahn8_fs_write.c:2054      BNE +4
.org 0x54DD
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2055      LDI16 RP0,0
.org 0x54E1
    OR R0,R1 ; ahn8_fs_write.c:2056      OR R0,R1
.org 0x54E3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2057      LDI16 RP0,0
.org 0x54E7
    BEQ +2 ; ahn8_fs_write.c:2058      BEQ +2
.org 0x54E9
    INC16 RP0 ; ahn8_fs_write.c:2059      INC16 RP0
.org 0x54EB
    JR +4 ; ahn8_fs_write.c:2060      JR L_264
.org 0x54ED
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2062      LDI16 RP0,1
.org 0x54F1
    OR R0,R1 ; ahn8_fs_write.c:2064      OR R0,R1
.org 0x54F3
    BNE +45 ; ahn8_fs_write.c:2065      BNE L_261
.org 0x54F5
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2068      LDI16 RP0,g_blockbuf_0
.org 0x54F9
    PUSH16 RP0 ; ahn8_fs_write.c:2069      PUSH16 RP0
.org 0x54FB
    LDI16 RP0,0x0024 ; ahn8_fs_write.c:2070      LDI16 RP0,0x0024
.org 0x54FF
    PUSH16 RP0 ; ahn8_fs_write.c:2071      PUSH16 RP0
.org 0x5501
    CALL 0x4C87 ; ahn8_fs_write.c:2072      CALL fn_w_58
.org 0x5504
    ADJSP +4 ; ahn8_fs_write.c:2073      ADJSP +4
.org 0x5506
    LDI16 RP1,0x0201 ; ahn8_fs_write.c:2074      LDI16 RP1,0x0201
.org 0x550A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2075      CMP16 RP0,RP1
.org 0x550C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2076      LDI16 RP0,1
.org 0x5510
    BNE +4 ; ahn8_fs_write.c:2077      BNE +4
.org 0x5512
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2078      LDI16 RP0,0
.org 0x5516
    OR R0,R1 ; ahn8_fs_write.c:2080      OR R0,R1
.org 0x5518
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2081      LDI16 RP0,0
.org 0x551C
    BEQ +2 ; ahn8_fs_write.c:2082      BEQ +2
.org 0x551E
    INC16 RP0 ; ahn8_fs_write.c:2083      INC16 RP0
.org 0x5520
    JR +4 ; ahn8_fs_write.c:2084      JR L_262
.org 0x5522
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2086      LDI16 RP0,1
.org 0x5526
    OR R0,R1 ; ahn8_fs_write.c:2089      OR R0,R1
.org 0x5528
    BNE +45 ; ahn8_fs_write.c:2090      BNE L_259
.org 0x552A
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2092      LDI16 RP0,g_blockbuf_0
.org 0x552E
    PUSH16 RP0 ; ahn8_fs_write.c:2093      PUSH16 RP0
.org 0x5530
    LDI16 RP0,0x0026 ; ahn8_fs_write.c:2094      LDI16 RP0,0x0026
.org 0x5534
    PUSH16 RP0 ; ahn8_fs_write.c:2095      PUSH16 RP0
.org 0x5536
    CALL 0x4C87 ; ahn8_fs_write.c:2096      CALL fn_w_58
.org 0x5539
    ADJSP +4 ; ahn8_fs_write.c:2097      ADJSP +4
.org 0x553B
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:2098      LDI16 RP1,0x0000
.org 0x553F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2099      CMP16 RP0,RP1
.org 0x5541
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2100      LDI16 RP0,1
.org 0x5545
    BNE +4 ; ahn8_fs_write.c:2101      BNE +4
.org 0x5547
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2102      LDI16 RP0,0
.org 0x554B
    OR R0,R1 ; ahn8_fs_write.c:2103      OR R0,R1
.org 0x554D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2104      LDI16 RP0,0
.org 0x5551
    BEQ +2 ; ahn8_fs_write.c:2105      BEQ +2
.org 0x5553
    INC16 RP0 ; ahn8_fs_write.c:2106      INC16 RP0
.org 0x5555
    JR +4 ; ahn8_fs_write.c:2107      JR L_260
.org 0x5557
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2109      LDI16 RP0,1
.org 0x555B
    OR R0,R1 ; ahn8_fs_write.c:2111      OR R0,R1
.org 0x555D
    BNE +45 ; ahn8_fs_write.c:2112      BNE L_257
.org 0x555F
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2115      LDI16 RP0,g_blockbuf_0
.org 0x5563
    PUSH16 RP0 ; ahn8_fs_write.c:2116      PUSH16 RP0
.org 0x5565
    LDI16 RP0,0x002C ; ahn8_fs_write.c:2117      LDI16 RP0,0x002C
.org 0x5569
    PUSH16 RP0 ; ahn8_fs_write.c:2118      PUSH16 RP0
.org 0x556B
    CALL 0x4C87 ; ahn8_fs_write.c:2119      CALL fn_w_58
.org 0x556E
    ADJSP +4 ; ahn8_fs_write.c:2120      ADJSP +4
.org 0x5570
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:2121      LDI16 RP1,0x0002
.org 0x5574
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2122      CMP16 RP0,RP1
.org 0x5576
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2123      LDI16 RP0,1
.org 0x557A
    BNE +4 ; ahn8_fs_write.c:2124      BNE +4
.org 0x557C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2125      LDI16 RP0,0
.org 0x5580
    OR R0,R1 ; ahn8_fs_write.c:2127      OR R0,R1
.org 0x5582
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2128      LDI16 RP0,0
.org 0x5586
    BEQ +2 ; ahn8_fs_write.c:2129      BEQ +2
.org 0x5588
    INC16 RP0 ; ahn8_fs_write.c:2130      INC16 RP0
.org 0x558A
    JR +4 ; ahn8_fs_write.c:2131      JR L_258
.org 0x558C
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2133      LDI16 RP0,1
.org 0x5590
    OR R0,R1 ; ahn8_fs_write.c:2136      OR R0,R1
.org 0x5592
    BNE +45 ; ahn8_fs_write.c:2137      BNE L_255
.org 0x5594
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2139      LDI16 RP0,g_blockbuf_0
.org 0x5598
    PUSH16 RP0 ; ahn8_fs_write.c:2140      PUSH16 RP0
.org 0x559A
    LDI16 RP0,0x002E ; ahn8_fs_write.c:2141      LDI16 RP0,0x002E
.org 0x559E
    PUSH16 RP0 ; ahn8_fs_write.c:2142      PUSH16 RP0
.org 0x55A0
    CALL 0x4C87 ; ahn8_fs_write.c:2143      CALL fn_w_58
.org 0x55A3
    ADJSP +4 ; ahn8_fs_write.c:2144      ADJSP +4
.org 0x55A5
    LDI16 RP1,0x0000 ; ahn8_fs_write.c:2145      LDI16 RP1,0x0000
.org 0x55A9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2146      CMP16 RP0,RP1
.org 0x55AB
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2147      LDI16 RP0,1
.org 0x55AF
    BNE +4 ; ahn8_fs_write.c:2148      BNE +4
.org 0x55B1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2149      LDI16 RP0,0
.org 0x55B5
    OR R0,R1 ; ahn8_fs_write.c:2150      OR R0,R1
.org 0x55B7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2151      LDI16 RP0,0
.org 0x55BB
    BEQ +2 ; ahn8_fs_write.c:2152      BEQ +2
.org 0x55BD
    INC16 RP0 ; ahn8_fs_write.c:2153      INC16 RP0
.org 0x55BF
    JR +4 ; ahn8_fs_write.c:2154      JR L_256
.org 0x55C1
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2156      LDI16 RP0,1
.org 0x55C5
    OR R0,R1 ; ahn8_fs_write.c:2158      OR R0,R1
.org 0x55C7
    BNE +45 ; ahn8_fs_write.c:2159      BNE L_253
.org 0x55C9
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2162      LDI16 RP0,g_blockbuf_0
.org 0x55CD
    PUSH16 RP0 ; ahn8_fs_write.c:2163      PUSH16 RP0
.org 0x55CF
    LDI16 RP0,0x0030 ; ahn8_fs_write.c:2164      LDI16 RP0,0x0030
.org 0x55D3
    PUSH16 RP0 ; ahn8_fs_write.c:2165      PUSH16 RP0
.org 0x55D5
    CALL 0x4C87 ; ahn8_fs_write.c:2166      CALL fn_w_58
.org 0x55D8
    ADJSP +4 ; ahn8_fs_write.c:2167      ADJSP +4
.org 0x55DA
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:2168      LDI16 RP1,0x0001
.org 0x55DE
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2169      CMP16 RP0,RP1
.org 0x55E0
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2170      LDI16 RP0,1
.org 0x55E4
    BNE +4 ; ahn8_fs_write.c:2171      BNE +4
.org 0x55E6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2172      LDI16 RP0,0
.org 0x55EA
    OR R0,R1 ; ahn8_fs_write.c:2174      OR R0,R1
.org 0x55EC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2175      LDI16 RP0,0
.org 0x55F0
    BEQ +2 ; ahn8_fs_write.c:2176      BEQ +2
.org 0x55F2
    INC16 RP0 ; ahn8_fs_write.c:2177      INC16 RP0
.org 0x55F4
    JR +4 ; ahn8_fs_write.c:2178      JR L_254
.org 0x55F6
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2180      LDI16 RP0,1
.org 0x55FA
    OR R0,R1 ; ahn8_fs_write.c:2183      OR R0,R1
.org 0x55FC
    BNE +45 ; ahn8_fs_write.c:2184      BNE L_251
.org 0x55FE
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2186      LDI16 RP0,g_blockbuf_0
.org 0x5602
    PUSH16 RP0 ; ahn8_fs_write.c:2187      PUSH16 RP0
.org 0x5604
    LDI16 RP0,0x0032 ; ahn8_fs_write.c:2188      LDI16 RP0,0x0032
.org 0x5608
    PUSH16 RP0 ; ahn8_fs_write.c:2189      PUSH16 RP0
.org 0x560A
    CALL 0x4C87 ; ahn8_fs_write.c:2190      CALL fn_w_58
.org 0x560D
    ADJSP +4 ; ahn8_fs_write.c:2191      ADJSP +4
.org 0x560F
    LDI16 RP1,0x0006 ; ahn8_fs_write.c:2192      LDI16 RP1,0x0006
.org 0x5613
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2193      CMP16 RP0,RP1
.org 0x5615
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2194      LDI16 RP0,1
.org 0x5619
    BNE +4 ; ahn8_fs_write.c:2195      BNE +4
.org 0x561B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2196      LDI16 RP0,0
.org 0x561F
    OR R0,R1 ; ahn8_fs_write.c:2197      OR R0,R1
.org 0x5621
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2198      LDI16 RP0,0
.org 0x5625
    BEQ +2 ; ahn8_fs_write.c:2199      BEQ +2
.org 0x5627
    INC16 RP0 ; ahn8_fs_write.c:2200      INC16 RP0
.org 0x5629
    JR +4 ; ahn8_fs_write.c:2201      JR L_252
.org 0x562B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2203      LDI16 RP0,1
.org 0x562F
    OR R0,R1 ; ahn8_fs_write.c:2206      OR R0,R1
.org 0x5631
    BEQ +7 ; ahn8_fs_write.c:2207      BEQ L_249
.org 0x5633
    LDI16 RP0,0x010A ; ahn8_fs_write.c:2210      LDI16 RP0,0x010A
.org 0x5637
    JMP 0x5788 ; ahn8_fs_write.c:2211      JMP L_231
.org 0x563A
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2214      LD16 RP0,[g_parent_1046]
.org 0x563E
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:2215      LDI16 RP1,0x0002
.org 0x5642
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2216      CMP16 RP0,RP1
.org 0x5644
    BNE +3 ; ahn8_fs_write.c:2217      BNE +3
.org 0x5646
    JMP 0x577E ; ahn8_fs_write.c:2218      JMP L_271
.org 0x5649
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2220      LD16 RP0,[g_parent_1046]
.org 0x564D
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:2221      LDI16 RP1,0x0003
.org 0x5651
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2222      CMP16 RP0,RP1
.org 0x5653
    BLO +32 ; ahn8_fs_write.c:2223      BLO L_276
.org 0x5655
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2225      LD16 RP0,[g_parent_1046]
.org 0x5659
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:2226      LDI16 RP1,0x1000
.org 0x565D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2227      CMP16 RP0,RP1
.org 0x565F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2228      LDI16 RP0,1
.org 0x5663
    BHS +4 ; ahn8_fs_write.c:2229      BHS +4
.org 0x5665
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2230      LDI16 RP0,0
.org 0x5669
    OR R0,R1 ; ahn8_fs_write.c:2231      OR R0,R1
.org 0x566B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2232      LDI16 RP0,0
.org 0x566F
    BEQ +2 ; ahn8_fs_write.c:2233      BEQ +2
.org 0x5671
    INC16 RP0 ; ahn8_fs_write.c:2234      INC16 RP0
.org 0x5673
    JR +4 ; ahn8_fs_write.c:2235      JR L_277
.org 0x5675
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2237      LDI16 RP0,1
.org 0x5679
    OR R0,R1 ; ahn8_fs_write.c:2239      OR R0,R1
.org 0x567B
    BEQ +7 ; ahn8_fs_write.c:2240      BEQ L_274
.org 0x567D
    LDI16 RP0,0x010A ; ahn8_fs_write.c:2242      LDI16 RP0,0x010A
.org 0x5681
    JMP 0x5788 ; ahn8_fs_write.c:2243      JMP L_231
.org 0x5684
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:2246      LDI16 RP0,0x0460
.org 0x5688
    LD16 RP1,[0x9013] ; ahn8_fs_write.c:2247      LD16 RP1,[g_parent_1046]
.org 0x568C
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2248      ADD16 RP0,RP1
.org 0x568E
    PUSH16 RP0 ; ahn8_fs_write.c:2249      PUSH16 RP0
.org 0x5690
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2250      LDI16 RP0,g_blockbuf_0
.org 0x5694
    PUSH16 RP0 ; ahn8_fs_write.c:2251      PUSH16 RP0
.org 0x5696
    CALL 0x4C09 ; ahn8_fs_write.c:2252      CALL fn_rd_56
.org 0x5699
    ADJSP +4 ; ahn8_fs_write.c:2253      ADJSP +4
.org 0x569B
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2254      STXI16 [RP3+0],RP0
.org 0x569E
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2255      LDXI16 RP0,[RP3+0]
.org 0x56A1
    OR R0,R1 ; ahn8_fs_write.c:2256      OR R0,R1
.org 0x56A3
    BEQ +6 ; ahn8_fs_write.c:2257      BEQ L_278
.org 0x56A5
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2259      LDXI16 RP0,[RP3+0]
.org 0x56A8
    JMP 0x5788 ; ahn8_fs_write.c:2260      JMP L_231
.org 0x56AB
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2263      LDI16 RP0,g_blockbuf_0
.org 0x56AF
    LDX R0,[RP0] ; ahn8_fs_write.c:2264      LDX R0,[RP0]
.org 0x56B1
    LDI R1,0x00 ; ahn8_fs_write.c:2265      LDI R1,0
.org 0x56B4
    LDI16 RP1,0x002E ; ahn8_fs_write.c:2266      LDI16 RP1,0x002E
.org 0x56B8
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2267      CMP16 RP0,RP1
.org 0x56BA
    BNE +39 ; ahn8_fs_write.c:2268      BNE L_288
.org 0x56BC
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2270      LDI16 RP0,g_blockbuf_0
.org 0x56C0
    INC16 RP0 ; ahn8_fs_write.c:2271      INC16 RP0
.org 0x56C2
    LDX R0,[RP0] ; ahn8_fs_write.c:2272      LDX R0,[RP0]
.org 0x56C4
    LDI R1,0x00 ; ahn8_fs_write.c:2273      LDI R1,0
.org 0x56C7
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:2274      LDI16 RP1,0x0020
.org 0x56CB
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2275      CMP16 RP0,RP1
.org 0x56CD
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2276      LDI16 RP0,1
.org 0x56D1
    BNE +4 ; ahn8_fs_write.c:2277      BNE +4
.org 0x56D3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2278      LDI16 RP0,0
.org 0x56D7
    OR R0,R1 ; ahn8_fs_write.c:2279      OR R0,R1
.org 0x56D9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2280      LDI16 RP0,0
.org 0x56DD
    BEQ +2 ; ahn8_fs_write.c:2281      BEQ +2
.org 0x56DF
    INC16 RP0 ; ahn8_fs_write.c:2282      INC16 RP0
.org 0x56E1
    JR +4 ; ahn8_fs_write.c:2283      JR L_289
.org 0x56E3
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2285      LDI16 RP0,1
.org 0x56E7
    OR R0,R1 ; ahn8_fs_write.c:2287      OR R0,R1
.org 0x56E9
    BNE +43 ; ahn8_fs_write.c:2288      BNE L_286
.org 0x56EB
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2290      LDI16 RP0,g_blockbuf_0
.org 0x56EF
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2291      LDI16 RP1,0x000B
.org 0x56F3
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2292      ADD16 RP0,RP1
.org 0x56F5
    LDX R0,[RP0] ; ahn8_fs_write.c:2293      LDX R0,[RP0]
.org 0x56F7
    LDI R1,0x00 ; ahn8_fs_write.c:2294      LDI R1,0
.org 0x56FA
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:2295      LDI16 RP1,0x0010
.org 0x56FE
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2296      CMP16 RP0,RP1
.org 0x5700
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2297      LDI16 RP0,1
.org 0x5704
    BNE +4 ; ahn8_fs_write.c:2298      BNE +4
.org 0x5706
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2299      LDI16 RP0,0
.org 0x570A
    OR R0,R1 ; ahn8_fs_write.c:2300      OR R0,R1
.org 0x570C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2301      LDI16 RP0,0
.org 0x5710
    BEQ +2 ; ahn8_fs_write.c:2302      BEQ +2
.org 0x5712
    INC16 RP0 ; ahn8_fs_write.c:2303      INC16 RP0
.org 0x5714
    JR +4 ; ahn8_fs_write.c:2304      JR L_287
.org 0x5716
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2306      LDI16 RP0,1
.org 0x571A
    OR R0,R1 ; ahn8_fs_write.c:2308      OR R0,R1
.org 0x571C
    BNE +29 ; ahn8_fs_write.c:2309      BNE L_284
.org 0x571E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2311      LDI16 RP0,g_blockbuf_0
.org 0x5722
    PUSH16 RP0 ; ahn8_fs_write.c:2312      PUSH16 RP0
.org 0x5724
    LDI16 RP0,0x0014 ; ahn8_fs_write.c:2313      LDI16 RP0,0x0014
.org 0x5728
    PUSH16 RP0 ; ahn8_fs_write.c:2314      PUSH16 RP0
.org 0x572A
    CALL 0x4C87 ; ahn8_fs_write.c:2315      CALL fn_w_58
.org 0x572D
    ADJSP +4 ; ahn8_fs_write.c:2316      ADJSP +4
.org 0x572F
    OR R0,R1 ; ahn8_fs_write.c:2317      OR R0,R1
.org 0x5731
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2318      LDI16 RP0,0
.org 0x5735
    BEQ +2 ; ahn8_fs_write.c:2319      BEQ +2
.org 0x5737
    INC16 RP0 ; ahn8_fs_write.c:2320      INC16 RP0
.org 0x5739
    JR +4 ; ahn8_fs_write.c:2321      JR L_285
.org 0x573B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2323      LDI16 RP0,1
.org 0x573F
    OR R0,R1 ; ahn8_fs_write.c:2325      OR R0,R1
.org 0x5741
    BNE +45 ; ahn8_fs_write.c:2326      BNE L_282
.org 0x5743
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:2328      LDI16 RP0,g_blockbuf_0
.org 0x5747
    PUSH16 RP0 ; ahn8_fs_write.c:2329      PUSH16 RP0
.org 0x5749
    LDI16 RP0,0x001A ; ahn8_fs_write.c:2330      LDI16 RP0,0x001A
.org 0x574D
    PUSH16 RP0 ; ahn8_fs_write.c:2331      PUSH16 RP0
.org 0x574F
    CALL 0x4C87 ; ahn8_fs_write.c:2332      CALL fn_w_58
.org 0x5752
    ADJSP +4 ; ahn8_fs_write.c:2333      ADJSP +4
.org 0x5754
    LD16 RP1,[0x9013] ; ahn8_fs_write.c:2334      LD16 RP1,[g_parent_1046]
.org 0x5758
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2335      CMP16 RP0,RP1
.org 0x575A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2336      LDI16 RP0,1
.org 0x575E
    BNE +4 ; ahn8_fs_write.c:2337      BNE +4
.org 0x5760
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2338      LDI16 RP0,0
.org 0x5764
    OR R0,R1 ; ahn8_fs_write.c:2339      OR R0,R1
.org 0x5766
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2340      LDI16 RP0,0
.org 0x576A
    BEQ +2 ; ahn8_fs_write.c:2341      BEQ +2
.org 0x576C
    INC16 RP0 ; ahn8_fs_write.c:2342      INC16 RP0
.org 0x576E
    JR +4 ; ahn8_fs_write.c:2343      JR L_283
.org 0x5770
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2345      LDI16 RP0,1
.org 0x5774
    OR R0,R1 ; ahn8_fs_write.c:2347      OR R0,R1
.org 0x5776
    BEQ +6 ; ahn8_fs_write.c:2348      BEQ L_280
.org 0x5778
    LDI16 RP0,0x010A ; ahn8_fs_write.c:2350      LDI16 RP0,0x010A
.org 0x577C
    JR +10 ; ahn8_fs_write.c:2351      JR L_231
.org 0x577E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2356      LDI16 RP0,0x0000
.org 0x5782
    JR +4 ; ahn8_fs_write.c:2357      JR L_231
.org 0x5784
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2359      LDI16 RP0,0
.org 0x5788
    LDI16 RP1,0x000A ; ahn8_fs_write.c:2361      LDI16 RP1,10
.org 0x578C
    ADD16 RP3,RP1 ; ahn8_fs_write.c:2362      ADD16 RP3,RP1
.org 0x578E
    RET ; ahn8_fs_write.c:2363      RET
.org 0x578F
    LDI16 RP1,0x000D ; ahn8_fs_write.c:2367      LDI16 RP1,13
.org 0x5793
    SUB16 RP3,RP1 ; ahn8_fs_write.c:2368      SUB16 RP3,RP1
.org 0x5795
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:2369      LDI16 RP1,0xA000
.org 0x5799
    CMP16 RP3,RP1 ; ahn8_fs_write.c:2370      CMP16 RP3,RP1
.org 0x579B
    BHS +3 ; ahn8_fs_write.c:2371      BHS +3
.org 0x579D
    JMP 0x6B09 ; ahn8_fs_write.c:2372      JMP __frame_fault
.org 0x57A0
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:2373      LDS16 RP0,[SP+4]
.org 0x57A3
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2374      STXI16 [RP3+0],RP0
.org 0x57A6
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:2375      LDS16 RP0,[SP+2]
.org 0x57A9
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:2376      STXI16 [RP3+2],RP0
.org 0x57AC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2380      LDI16 RP0,0x0000
.org 0x57B0
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2381      STXI16 [RP3+6],RP0
.org 0x57B3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2383      LDI16 RP0,0x0000
.org 0x57B7
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:2384      STXI16 [RP3+8],RP0
.org 0x57BA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2386      LDI16 RP0,0x0000
.org 0x57BE
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:2387      STXI16 [RP3+10],RP0
.org 0x57C1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2391      LDI16 RP0,0x0000
.org 0x57C5
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:2392      STXI16 [RP3+4],RP0
.org 0x57C8
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:2394      LDXI16 RP0,[RP3+4]
.org 0x57CB
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2395      LDI16 RP1,0x000B
.org 0x57CF
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2396      CMP16 RP0,RP1
.org 0x57D1
    BHS +35 ; ahn8_fs_write.c:2397      BHS L_301
.org 0x57D3
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2399      LDXI16 RP0,[RP3+2]
.org 0x57D6
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:2400      LDXI16 RP1,[RP3+4]
.org 0x57D9
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2401      ADD16 RP0,RP1
.org 0x57DB
    PUSH16 RP0 ; ahn8_fs_write.c:2402      PUSH16 RP0
.org 0x57DD
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:2403      LDI16 RP0,0x0020
.org 0x57E1
    LDI R1,0x00 ; ahn8_fs_write.c:2404      LDI R1,0
.org 0x57E4
    POP16 RP1 ; ahn8_fs_write.c:2405      POP16 RP1
.org 0x57E6
    STX [RP1],R0 ; ahn8_fs_write.c:2406      STX [RP1],R0
.org 0x57E8
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:2408      LDXI16 RP0,[RP3+4]
.org 0x57EB
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2409      MOV16 RP2,RP0
.org 0x57ED
    INC16 RP0 ; ahn8_fs_write.c:2410      INC16 RP0
.org 0x57EF
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:2411      STXI16 [RP3+4],RP0
.org 0x57F2
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2412      MOV16 RP0,RP2
.org 0x57F4
    JR -46 ; ahn8_fs_write.c:2413      JR L_299
.org 0x57F6
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2418      LDXI16 RP0,[RP3+0]
.org 0x57F9
    LDX R0,[RP0] ; ahn8_fs_write.c:2419      LDX R0,[RP0]
.org 0x57FB
    LDI R1,0x00 ; ahn8_fs_write.c:2420      LDI R1,0
.org 0x57FE
    OR R0,R1 ; ahn8_fs_write.c:2421      OR R0,R1
.org 0x5800
    BNE +3 ; ahn8_fs_write.c:2422      BNE +3
.org 0x5802
    JMP 0x5A1A ; ahn8_fs_write.c:2423      JMP L_305
.org 0x5805
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2425      LDXI16 RP0,[RP3+0]
.org 0x5808
    LDX R0,[RP0] ; ahn8_fs_write.c:2426      LDX R0,[RP0]
.org 0x580A
    LDI R1,0x00 ; ahn8_fs_write.c:2427      LDI R1,0
.org 0x580D
    LDI R1,0x00 ; ahn8_fs_write.c:2428      LDI R1,0
.org 0x5810
    LDI R1,0x00 ; ahn8_fs_write.c:2429      LDI R1,0
.org 0x5813
    STXI [RP3+12],R0 ; ahn8_fs_write.c:2430      STXI [RP3+12],R0
.org 0x5816
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2431      LDXI16 RP0,[RP3+0]
.org 0x5819
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2432      MOV16 RP2,RP0
.org 0x581B
    INC16 RP0 ; ahn8_fs_write.c:2433      INC16 RP0
.org 0x581D
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2434      STXI16 [RP3+0],RP0
.org 0x5820
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2435      MOV16 RP0,RP2
.org 0x5822
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2437      LDXI R0,[RP3+12]
.org 0x5825
    LDI R1,0x00 ; ahn8_fs_write.c:2438      LDI R1,0
.org 0x5828
    LDI16 RP1,0x002E ; ahn8_fs_write.c:2439      LDI16 RP1,0x002E
.org 0x582C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2440      CMP16 RP0,RP1
.org 0x582E
    BNE +57 ; ahn8_fs_write.c:2441      BNE L_307
.org 0x5830
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2443      LDXI16 RP0,[RP3+10]
.org 0x5833
    OR R0,R1 ; ahn8_fs_write.c:2444      OR R0,R1
.org 0x5835
    BNE +25 ; ahn8_fs_write.c:2445      BNE L_312
.org 0x5837
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2447      LDXI16 RP0,[RP3+6]
.org 0x583A
    OR R0,R1 ; ahn8_fs_write.c:2448      OR R0,R1
.org 0x583C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2449      LDI16 RP0,0
.org 0x5840
    BNE +2 ; ahn8_fs_write.c:2450      BNE +2
.org 0x5842
    INC16 RP0 ; ahn8_fs_write.c:2451      INC16 RP0
.org 0x5844
    OR R0,R1 ; ahn8_fs_write.c:2452      OR R0,R1
.org 0x5846
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2453      LDI16 RP0,0
.org 0x584A
    BEQ +2 ; ahn8_fs_write.c:2454      BEQ +2
.org 0x584C
    INC16 RP0 ; ahn8_fs_write.c:2455      INC16 RP0
.org 0x584E
    JR +4 ; ahn8_fs_write.c:2456      JR L_313
.org 0x5850
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2458      LDI16 RP0,1
.org 0x5854
    OR R0,R1 ; ahn8_fs_write.c:2460      OR R0,R1
.org 0x5856
    BEQ +7 ; ahn8_fs_write.c:2461      BEQ L_310
.org 0x5858
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2463      LDI16 RP0,0x0101
.org 0x585C
    JMP 0x5A73 ; ahn8_fs_write.c:2464      JMP L_290
.org 0x585F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2466      LDI16 RP0,0x0001
.org 0x5863
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:2467      STXI16 [RP3+10],RP0
.org 0x5866
    JMP 0x5A17 ; ahn8_fs_write.c:2468      JMP L_304
.org 0x5869
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2472      LDXI R0,[RP3+12]
.org 0x586C
    LDI R1,0x00 ; ahn8_fs_write.c:2473      LDI R1,0
.org 0x586F
    LDI16 RP1,0x0061 ; ahn8_fs_write.c:2474      LDI16 RP1,0x0061
.org 0x5873
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2475      CMP16 RP0,RP1
.org 0x5875
    BLT +34 ; ahn8_fs_write.c:2476      BLT L_316
.org 0x5877
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2478      LDXI R0,[RP3+12]
.org 0x587A
    LDI R1,0x00 ; ahn8_fs_write.c:2479      LDI R1,0
.org 0x587D
    LDI16 RP1,0x007A ; ahn8_fs_write.c:2480      LDI16 RP1,0x007A
.org 0x5881
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2481      CMP16 RP0,RP1
.org 0x5883
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2482      LDI16 RP0,1
.org 0x5887
    BLE +4 ; ahn8_fs_write.c:2483      BLE +4
.org 0x5889
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2484      LDI16 RP0,0
.org 0x588D
    OR R0,R1 ; ahn8_fs_write.c:2485      OR R0,R1
.org 0x588F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2486      LDI16 RP0,0
.org 0x5893
    BEQ +2 ; ahn8_fs_write.c:2487      BEQ +2
.org 0x5895
    INC16 RP0 ; ahn8_fs_write.c:2488      INC16 RP0
.org 0x5897
    JR +4 ; ahn8_fs_write.c:2489      JR L_317
.org 0x5899
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2491      LDI16 RP0,0
.org 0x589D
    OR R0,R1 ; ahn8_fs_write.c:2493      OR R0,R1
.org 0x589F
    BEQ +18 ; ahn8_fs_write.c:2494      BEQ L_314
.org 0x58A1
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2496      LDXI R0,[RP3+12]
.org 0x58A4
    LDI R1,0x00 ; ahn8_fs_write.c:2497      LDI R1,0
.org 0x58A7
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:2498      LDI16 RP1,0x0020
.org 0x58AB
    SUB16 RP0,RP1 ; ahn8_fs_write.c:2499      SUB16 RP0,RP1
.org 0x58AD
    LDI R1,0x00 ; ahn8_fs_write.c:2500      LDI R1,0
.org 0x58B0
    STXI [RP3+12],R0 ; ahn8_fs_write.c:2501      STXI [RP3+12],R0
.org 0x58B3
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2504      LDXI R0,[RP3+12]
.org 0x58B6
    LDI R1,0x00 ; ahn8_fs_write.c:2505      LDI R1,0
.org 0x58B9
    LDI16 RP1,0x0041 ; ahn8_fs_write.c:2506      LDI16 RP1,0x0041
.org 0x58BD
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2507      CMP16 RP0,RP1
.org 0x58BF
    BLT +34 ; ahn8_fs_write.c:2508      BLT L_326
.org 0x58C1
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2510      LDXI R0,[RP3+12]
.org 0x58C4
    LDI R1,0x00 ; ahn8_fs_write.c:2511      LDI R1,0
.org 0x58C7
    LDI16 RP1,0x005A ; ahn8_fs_write.c:2512      LDI16 RP1,0x005A
.org 0x58CB
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2513      CMP16 RP0,RP1
.org 0x58CD
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2514      LDI16 RP0,1
.org 0x58D1
    BLE +4 ; ahn8_fs_write.c:2515      BLE +4
.org 0x58D3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2516      LDI16 RP0,0
.org 0x58D7
    OR R0,R1 ; ahn8_fs_write.c:2517      OR R0,R1
.org 0x58D9
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2518      LDI16 RP0,0
.org 0x58DD
    BEQ +2 ; ahn8_fs_write.c:2519      BEQ +2
.org 0x58DF
    INC16 RP0 ; ahn8_fs_write.c:2520      INC16 RP0
.org 0x58E1
    JR +4 ; ahn8_fs_write.c:2521      JR L_327
.org 0x58E3
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2523      LDI16 RP0,0
.org 0x58E7
    OR R0,R1 ; ahn8_fs_write.c:2525      OR R0,R1
.org 0x58E9
    BNE +64 ; ahn8_fs_write.c:2526      BNE L_324
.org 0x58EB
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2528      LDXI R0,[RP3+12]
.org 0x58EE
    LDI R1,0x00 ; ahn8_fs_write.c:2529      LDI R1,0
.org 0x58F1
    LDI16 RP1,0x0030 ; ahn8_fs_write.c:2530      LDI16 RP1,0x0030
.org 0x58F5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2531      CMP16 RP0,RP1
.org 0x58F7
    BLT +34 ; ahn8_fs_write.c:2532      BLT L_328
.org 0x58F9
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2534      LDXI R0,[RP3+12]
.org 0x58FC
    LDI R1,0x00 ; ahn8_fs_write.c:2535      LDI R1,0
.org 0x58FF
    LDI16 RP1,0x0039 ; ahn8_fs_write.c:2536      LDI16 RP1,0x0039
.org 0x5903
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2537      CMP16 RP0,RP1
.org 0x5905
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2538      LDI16 RP0,1
.org 0x5909
    BLE +4 ; ahn8_fs_write.c:2539      BLE +4
.org 0x590B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2540      LDI16 RP0,0
.org 0x590F
    OR R0,R1 ; ahn8_fs_write.c:2541      OR R0,R1
.org 0x5911
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2542      LDI16 RP0,0
.org 0x5915
    BEQ +2 ; ahn8_fs_write.c:2543      BEQ +2
.org 0x5917
    INC16 RP0 ; ahn8_fs_write.c:2544      INC16 RP0
.org 0x5919
    JR +4 ; ahn8_fs_write.c:2545      JR L_329
.org 0x591B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2547      LDI16 RP0,0
.org 0x591F
    OR R0,R1 ; ahn8_fs_write.c:2549      OR R0,R1
.org 0x5921
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2550      LDI16 RP0,0
.org 0x5925
    BEQ +2 ; ahn8_fs_write.c:2551      BEQ +2
.org 0x5927
    INC16 RP0 ; ahn8_fs_write.c:2552      INC16 RP0
.org 0x5929
    JR +4 ; ahn8_fs_write.c:2553      JR L_325
.org 0x592B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2555      LDI16 RP0,1
.org 0x592F
    OR R0,R1 ; ahn8_fs_write.c:2557      OR R0,R1
.org 0x5931
    BNE +34 ; ahn8_fs_write.c:2558      BNE L_322
.org 0x5933
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2560      LDXI R0,[RP3+12]
.org 0x5936
    LDI R1,0x00 ; ahn8_fs_write.c:2561      LDI R1,0
.org 0x5939
    LDI16 RP1,0x005F ; ahn8_fs_write.c:2562      LDI16 RP1,0x005F
.org 0x593D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2563      CMP16 RP0,RP1
.org 0x593F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2564      LDI16 RP0,1
.org 0x5943
    BEQ +4 ; ahn8_fs_write.c:2565      BEQ +4
.org 0x5945
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2566      LDI16 RP0,0
.org 0x5949
    OR R0,R1 ; ahn8_fs_write.c:2567      OR R0,R1
.org 0x594B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2568      LDI16 RP0,0
.org 0x594F
    BEQ +2 ; ahn8_fs_write.c:2569      BEQ +2
.org 0x5951
    INC16 RP0 ; ahn8_fs_write.c:2570      INC16 RP0
.org 0x5953
    JR +4 ; ahn8_fs_write.c:2571      JR L_323
.org 0x5955
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2573      LDI16 RP0,1
.org 0x5959
    OR R0,R1 ; ahn8_fs_write.c:2575      OR R0,R1
.org 0x595B
    BNE +34 ; ahn8_fs_write.c:2576      BNE L_320
.org 0x595D
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2578      LDXI R0,[RP3+12]
.org 0x5960
    LDI R1,0x00 ; ahn8_fs_write.c:2579      LDI R1,0
.org 0x5963
    LDI16 RP1,0x002D ; ahn8_fs_write.c:2580      LDI16 RP1,0x002D
.org 0x5967
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2581      CMP16 RP0,RP1
.org 0x5969
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2582      LDI16 RP0,1
.org 0x596D
    BEQ +4 ; ahn8_fs_write.c:2583      BEQ +4
.org 0x596F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2584      LDI16 RP0,0
.org 0x5973
    OR R0,R1 ; ahn8_fs_write.c:2585      OR R0,R1
.org 0x5975
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2586      LDI16 RP0,0
.org 0x5979
    BEQ +2 ; ahn8_fs_write.c:2587      BEQ +2
.org 0x597B
    INC16 RP0 ; ahn8_fs_write.c:2588      INC16 RP0
.org 0x597D
    JR +4 ; ahn8_fs_write.c:2589      JR L_321
.org 0x597F
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2591      LDI16 RP0,1
.org 0x5983
    OR R0,R1 ; ahn8_fs_write.c:2593      OR R0,R1
.org 0x5985
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2594      LDI16 RP0,0
.org 0x5989
    BNE +2 ; ahn8_fs_write.c:2595      BNE +2
.org 0x598B
    INC16 RP0 ; ahn8_fs_write.c:2596      INC16 RP0
.org 0x598D
    OR R0,R1 ; ahn8_fs_write.c:2597      OR R0,R1
.org 0x598F
    BEQ +7 ; ahn8_fs_write.c:2598      BEQ L_318
.org 0x5991
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2600      LDI16 RP0,0x0101
.org 0x5995
    JMP 0x5A73 ; ahn8_fs_write.c:2601      JMP L_290
.org 0x5998
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2604      LDXI16 RP0,[RP3+10]
.org 0x599B
    OR R0,R1 ; ahn8_fs_write.c:2605      OR R0,R1
.org 0x599D
    BEQ +67 ; ahn8_fs_write.c:2606      BEQ L_330
.org 0x599F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2608      LDXI16 RP0,[RP3+8]
.org 0x59A2
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:2609      LDI16 RP1,0x0003
.org 0x59A6
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2610      CMP16 RP0,RP1
.org 0x59A8
    BNE +7 ; ahn8_fs_write.c:2611      BNE L_333
.org 0x59AA
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2613      LDI16 RP0,0x0101
.org 0x59AE
    JMP 0x5A73 ; ahn8_fs_write.c:2614      JMP L_290
.org 0x59B1
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2616      LDXI16 RP0,[RP3+2]
.org 0x59B4
    PUSH16 RP0 ; ahn8_fs_write.c:2617      PUSH16 RP0
.org 0x59B6
    LDI16 RP0,0x0008 ; ahn8_fs_write.c:2618      LDI16 RP0,0x0008
.org 0x59BA
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:2619      LDXI16 RP1,[RP3+8]
.org 0x59BD
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2620      ADD16 RP0,RP1
.org 0x59BF
    MOV16 RP1,RP0 ; ahn8_fs_write.c:2621      MOV16 RP1,RP0
.org 0x59C1
    POP16 RP0 ; ahn8_fs_write.c:2622      POP16 RP0
.org 0x59C3
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2623      ADD16 RP0,RP1
.org 0x59C5
    PUSH16 RP0 ; ahn8_fs_write.c:2624      PUSH16 RP0
.org 0x59C7
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2625      LDXI R0,[RP3+12]
.org 0x59CA
    LDI R1,0x00 ; ahn8_fs_write.c:2626      LDI R1,0
.org 0x59CD
    LDI R1,0x00 ; ahn8_fs_write.c:2627      LDI R1,0
.org 0x59D0
    POP16 RP1 ; ahn8_fs_write.c:2628      POP16 RP1
.org 0x59D2
    STX [RP1],R0 ; ahn8_fs_write.c:2629      STX [RP1],R0
.org 0x59D4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2630      LDXI16 RP0,[RP3+8]
.org 0x59D7
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2631      MOV16 RP2,RP0
.org 0x59D9
    INC16 RP0 ; ahn8_fs_write.c:2632      INC16 RP0
.org 0x59DB
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:2633      STXI16 [RP3+8],RP0
.org 0x59DE
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2634      MOV16 RP0,RP2
.org 0x59E0
    JR +53 ; ahn8_fs_write.c:2636      JR L_331
.org 0x59E2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2639      LDXI16 RP0,[RP3+6]
.org 0x59E5
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:2640      LDI16 RP1,0x0008
.org 0x59E9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2641      CMP16 RP0,RP1
.org 0x59EB
    BNE +7 ; ahn8_fs_write.c:2642      BNE L_336
.org 0x59ED
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2644      LDI16 RP0,0x0101
.org 0x59F1
    JMP 0x5A73 ; ahn8_fs_write.c:2645      JMP L_290
.org 0x59F4
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2647      LDXI16 RP0,[RP3+2]
.org 0x59F7
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:2648      LDXI16 RP1,[RP3+6]
.org 0x59FA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2649      ADD16 RP0,RP1
.org 0x59FC
    PUSH16 RP0 ; ahn8_fs_write.c:2650      PUSH16 RP0
.org 0x59FE
    LDXI R0,[RP3+12] ; ahn8_fs_write.c:2651      LDXI R0,[RP3+12]
.org 0x5A01
    LDI R1,0x00 ; ahn8_fs_write.c:2652      LDI R1,0
.org 0x5A04
    LDI R1,0x00 ; ahn8_fs_write.c:2653      LDI R1,0
.org 0x5A07
    POP16 RP1 ; ahn8_fs_write.c:2654      POP16 RP1
.org 0x5A09
    STX [RP1],R0 ; ahn8_fs_write.c:2655      STX [RP1],R0
.org 0x5A0B
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2656      LDXI16 RP0,[RP3+6]
.org 0x5A0E
    MOV16 RP2,RP0 ; ahn8_fs_write.c:2657      MOV16 RP2,RP0
.org 0x5A10
    INC16 RP0 ; ahn8_fs_write.c:2658      INC16 RP0
.org 0x5A12
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2659      STXI16 [RP3+6],RP0
.org 0x5A15
    MOV16 RP0,RP2 ; ahn8_fs_write.c:2660      MOV16 RP0,RP2
.org 0x5A17
    JMP 0x57F6 ; ahn8_fs_write.c:2666      JMP L_303
.org 0x5A1A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2670      LDXI16 RP0,[RP3+6]
.org 0x5A1D
    OR R0,R1 ; ahn8_fs_write.c:2671      OR R0,R1
.org 0x5A1F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2672      LDI16 RP0,0
.org 0x5A23
    BNE +2 ; ahn8_fs_write.c:2673      BNE +2
.org 0x5A25
    INC16 RP0 ; ahn8_fs_write.c:2674      INC16 RP0
.org 0x5A27
    OR R0,R1 ; ahn8_fs_write.c:2675      OR R0,R1
.org 0x5A29
    BNE +48 ; ahn8_fs_write.c:2676      BNE L_340
.org 0x5A2B
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2678      LDXI16 RP0,[RP3+10]
.org 0x5A2E
    OR R0,R1 ; ahn8_fs_write.c:2679      OR R0,R1
.org 0x5A30
    BEQ +25 ; ahn8_fs_write.c:2680      BEQ L_342
.org 0x5A32
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2682      LDXI16 RP0,[RP3+8]
.org 0x5A35
    OR R0,R1 ; ahn8_fs_write.c:2683      OR R0,R1
.org 0x5A37
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2684      LDI16 RP0,0
.org 0x5A3B
    BNE +2 ; ahn8_fs_write.c:2685      BNE +2
.org 0x5A3D
    INC16 RP0 ; ahn8_fs_write.c:2686      INC16 RP0
.org 0x5A3F
    OR R0,R1 ; ahn8_fs_write.c:2687      OR R0,R1
.org 0x5A41
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2688      LDI16 RP0,0
.org 0x5A45
    BEQ +2 ; ahn8_fs_write.c:2689      BEQ +2
.org 0x5A47
    INC16 RP0 ; ahn8_fs_write.c:2690      INC16 RP0
.org 0x5A49
    JR +4 ; ahn8_fs_write.c:2691      JR L_343
.org 0x5A4B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2693      LDI16 RP0,0
.org 0x5A4F
    OR R0,R1 ; ahn8_fs_write.c:2695      OR R0,R1
.org 0x5A51
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2696      LDI16 RP0,0
.org 0x5A55
    BEQ +2 ; ahn8_fs_write.c:2697      BEQ +2
.org 0x5A57
    INC16 RP0 ; ahn8_fs_write.c:2698      INC16 RP0
.org 0x5A59
    JR +4 ; ahn8_fs_write.c:2699      JR L_341
.org 0x5A5B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2701      LDI16 RP0,1
.org 0x5A5F
    OR R0,R1 ; ahn8_fs_write.c:2703      OR R0,R1
.org 0x5A61
    BEQ +6 ; ahn8_fs_write.c:2704      BEQ L_338
.org 0x5A63
    LDI16 RP0,0x0101 ; ahn8_fs_write.c:2706      LDI16 RP0,0x0101
.org 0x5A67
    JR +10 ; ahn8_fs_write.c:2707      JR L_290
.org 0x5A69
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2710      LDI16 RP0,0x0000
.org 0x5A6D
    JR +4 ; ahn8_fs_write.c:2711      JR L_290
.org 0x5A6F
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2713      LDI16 RP0,0
.org 0x5A73
    LDI16 RP1,0x000D ; ahn8_fs_write.c:2715      LDI16 RP1,13
.org 0x5A77
    ADD16 RP3,RP1 ; ahn8_fs_write.c:2716      ADD16 RP3,RP1
.org 0x5A79
    RET ; ahn8_fs_write.c:2717      RET
.org 0x5A7A
    LDI16 RP1,0x000E ; ahn8_fs_write.c:2721      LDI16 RP1,14
.org 0x5A7E
    SUB16 RP3,RP1 ; ahn8_fs_write.c:2722      SUB16 RP3,RP1
.org 0x5A80
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:2723      LDI16 RP1,0xA000
.org 0x5A84
    CMP16 RP3,RP1 ; ahn8_fs_write.c:2724      CMP16 RP3,RP1
.org 0x5A86
    BHS +3 ; ahn8_fs_write.c:2725      BHS +3
.org 0x5A88
    JMP 0x6B09 ; ahn8_fs_write.c:2726      JMP __frame_fault
.org 0x5A8B
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:2727      LDS16 RP0,[SP+2]
.org 0x5A8E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:2728      STXI16 [RP3+0],RP0
.org 0x5A91
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2733      LDI16 RP0,0x0000
.org 0x5A95
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2734      STXI16 [RP3+6],RP0
.org 0x5A98
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:2736      LD16 RP0,[g_parent_1046]
.org 0x5A9C
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:2737      STXI16 [RP3+8],RP0
.org 0x5A9F
    LDI16 RP0,0x0200 ; ahn8_fs_write.c:2742      LDI16 RP0,0x0200
.org 0x5AA3
    ST16 [0x9015],RP0 ; ahn8_fs_write.c:2743      ST16 [g_slot_1048+0],RP0
.org 0x5AA7
    LDI16 RP0,0x0200 ; ahn8_fs_write.c:2744      LDI16 RP0,0x0200
.org 0x5AAB
    ST16 [0x9017],RP0 ; ahn8_fs_write.c:2745      ST16 [g_free_slot_1050+0],RP0
.org 0x5AAF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2746      LDI16 RP0,0x0000
.org 0x5AB3
    ST16 [0x9019],RP0 ; ahn8_fs_write.c:2747      ST16 [g_associated_lfn_1052+0],RP0
.org 0x5AB7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2748      LDI16 RP0,0x0000
.org 0x5ABB
    ST16 [0x9021],RP0 ; ahn8_fs_write.c:2749      ST16 [g_dir_count_1060+0],RP0
.org 0x5ABF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2750      LDI16 RP0,0x0000
.org 0x5AC3
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:2751      ST16 [g_tail_1058+0],RP0
.org 0x5AC7
    LD16 RP0,[0x9021] ; ahn8_fs_write.c:2754      LD16 RP0,[g_dir_count_1060]
.org 0x5ACB
    INC16 RP0 ; ahn8_fs_write.c:2755      INC16 RP0
.org 0x5ACD
    ST16 [0x9021],RP0 ; ahn8_fs_write.c:2756      ST16 [g_dir_count_1060+0],RP0
.org 0x5AD1
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:2757      LDI16 RP1,0x0008
.org 0x5AD5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2758      CMP16 RP0,RP1
.org 0x5AD7
    BLS +7 ; ahn8_fs_write.c:2759      BLS L_358
.org 0x5AD9
    LDI16 RP0,0x0104 ; ahn8_fs_write.c:2761      LDI16 RP0,0x0104
.org 0x5ADD
    JMP 0x5D6F ; ahn8_fs_write.c:2762      JMP L_344
.org 0x5AE0
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2765      LDXI16 RP0,[RP3+8]
.org 0x5AE3
    PUSH16 RP0 ; ahn8_fs_write.c:2766      PUSH16 RP0
.org 0x5AE5
    LDI16 RP0,0x000A ; ahn8_fs_write.c:2767      LDI16 RP0,10
.org 0x5AE9
    ADD16 RP0,RP3 ; ahn8_fs_write.c:2768      ADD16 RP0,RP3
.org 0x5AEB
    PUSH16 RP0 ; ahn8_fs_write.c:2769      PUSH16 RP0
.org 0x5AED
    CALL 0x4DBE ; ahn8_fs_write.c:2770      CALL fn_fat_get_62
.org 0x5AF0
    ADJSP +4 ; ahn8_fs_write.c:2771      ADJSP +4
.org 0x5AF2
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:2772      STXI16 [RP3+12],RP0
.org 0x5AF5
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2773      LDXI16 RP0,[RP3+12]
.org 0x5AF8
    OR R0,R1 ; ahn8_fs_write.c:2774      OR R0,R1
.org 0x5AFA
    BEQ +6 ; ahn8_fs_write.c:2775      BEQ L_360
.org 0x5AFC
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2777      LDXI16 RP0,[RP3+12]
.org 0x5AFF
    JMP 0x5D6F ; ahn8_fs_write.c:2778      JMP L_344
.org 0x5B02
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2781      LDXI16 RP0,[RP3+10]
.org 0x5B05
    OR R0,R1 ; ahn8_fs_write.c:2782      OR R0,R1
.org 0x5B07
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2783      LDI16 RP0,0
.org 0x5B0B
    BNE +2 ; ahn8_fs_write.c:2784      BNE +2
.org 0x5B0D
    INC16 RP0 ; ahn8_fs_write.c:2785      INC16 RP0
.org 0x5B0F
    OR R0,R1 ; ahn8_fs_write.c:2786      OR R0,R1
.org 0x5B11
    BNE +30 ; ahn8_fs_write.c:2787      BNE L_364
.org 0x5B13
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2789      LDXI16 RP0,[RP3+10]
.org 0x5B16
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:2790      LDXI16 RP1,[RP3+8]
.org 0x5B19
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2791      CMP16 RP0,RP1
.org 0x5B1B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2792      LDI16 RP0,1
.org 0x5B1F
    BEQ +4 ; ahn8_fs_write.c:2793      BEQ +4
.org 0x5B21
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2794      LDI16 RP0,0
.org 0x5B25
    OR R0,R1 ; ahn8_fs_write.c:2795      OR R0,R1
.org 0x5B27
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2796      LDI16 RP0,0
.org 0x5B2B
    BEQ +2 ; ahn8_fs_write.c:2797      BEQ +2
.org 0x5B2D
    INC16 RP0 ; ahn8_fs_write.c:2798      INC16 RP0
.org 0x5B2F
    JR +4 ; ahn8_fs_write.c:2799      JR L_365
.org 0x5B31
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2801      LDI16 RP0,1
.org 0x5B35
    OR R0,R1 ; ahn8_fs_write.c:2803      OR R0,R1
.org 0x5B37
    BEQ +7 ; ahn8_fs_write.c:2804      BEQ L_362
.org 0x5B39
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:2806      LDI16 RP0,0x0102
.org 0x5B3D
    JMP 0x5D6F ; ahn8_fs_write.c:2807      JMP L_344
.org 0x5B40
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:2810      LDI16 RP0,0x0460
.org 0x5B44
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:2811      LDXI16 RP1,[RP3+8]
.org 0x5B47
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2812      ADD16 RP0,RP1
.org 0x5B49
    PUSH16 RP0 ; ahn8_fs_write.c:2813      PUSH16 RP0
.org 0x5B4B
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2814      LDI16 RP0,g_directory_512
.org 0x5B4F
    PUSH16 RP0 ; ahn8_fs_write.c:2815      PUSH16 RP0
.org 0x5B51
    CALL 0x4C09 ; ahn8_fs_write.c:2816      CALL fn_rd_56
.org 0x5B54
    ADJSP +4 ; ahn8_fs_write.c:2817      ADJSP +4
.org 0x5B56
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:2818      STXI16 [RP3+12],RP0
.org 0x5B59
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2819      LDXI16 RP0,[RP3+12]
.org 0x5B5C
    OR R0,R1 ; ahn8_fs_write.c:2820      OR R0,R1
.org 0x5B5E
    BEQ +6 ; ahn8_fs_write.c:2821      BEQ L_366
.org 0x5B60
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:2823      LDXI16 RP0,[RP3+12]
.org 0x5B63
    JMP 0x5D6F ; ahn8_fs_write.c:2824      JMP L_344
.org 0x5B66
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2826      LDXI16 RP0,[RP3+8]
.org 0x5B69
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:2827      ST16 [g_tail_1058+0],RP0
.org 0x5B6D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2829      LDI16 RP0,0x0000
.org 0x5B71
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:2830      STXI16 [RP3+2],RP0
.org 0x5B74
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2832      LDXI16 RP0,[RP3+2]
.org 0x5B77
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:2833      LDI16 RP1,0x0200
.org 0x5B7B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2834      CMP16 RP0,RP1
.org 0x5B7D
    BLO +3 ; ahn8_fs_write.c:2835      BLO +3
.org 0x5B7F
    JMP 0x5D42 ; ahn8_fs_write.c:2836      JMP L_371
.org 0x5B82
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2838      LDI16 RP0,g_directory_512
.org 0x5B86
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:2839      LDXI16 RP1,[RP3+2]
.org 0x5B89
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2840      ADD16 RP0,RP1
.org 0x5B8B
    LDX R0,[RP0] ; ahn8_fs_write.c:2841      LDX R0,[RP0]
.org 0x5B8D
    LDI R1,0x00 ; ahn8_fs_write.c:2842      LDI R1,0
.org 0x5B90
    OR R0,R1 ; ahn8_fs_write.c:2843      OR R0,R1
.org 0x5B92
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2844      LDI16 RP0,0
.org 0x5B96
    BNE +2 ; ahn8_fs_write.c:2845      BNE +2
.org 0x5B98
    INC16 RP0 ; ahn8_fs_write.c:2846      INC16 RP0
.org 0x5B9A
    OR R0,R1 ; ahn8_fs_write.c:2847      OR R0,R1
.org 0x5B9C
    BNE +3 ; ahn8_fs_write.c:2848      BNE +3
.org 0x5B9E
    JMP 0x5C2D ; ahn8_fs_write.c:2849      JMP L_373
.org 0x5BA1
    LD16 RP0,[0x9017] ; ahn8_fs_write.c:2851      LD16 RP0,[g_free_slot_1050]
.org 0x5BA5
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:2852      LDI16 RP1,0x0200
.org 0x5BA9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2853      CMP16 RP0,RP1
.org 0x5BAB
    BNE +25 ; ahn8_fs_write.c:2854      BNE L_380
.org 0x5BAD
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2856      LDXI16 RP0,[RP3+6]
.org 0x5BB0
    OR R0,R1 ; ahn8_fs_write.c:2857      OR R0,R1
.org 0x5BB2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2858      LDI16 RP0,0
.org 0x5BB6
    BNE +2 ; ahn8_fs_write.c:2859      BNE +2
.org 0x5BB8
    INC16 RP0 ; ahn8_fs_write.c:2860      INC16 RP0
.org 0x5BBA
    OR R0,R1 ; ahn8_fs_write.c:2861      OR R0,R1
.org 0x5BBC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2862      LDI16 RP0,0
.org 0x5BC0
    BEQ +2 ; ahn8_fs_write.c:2863      BEQ +2
.org 0x5BC2
    INC16 RP0 ; ahn8_fs_write.c:2864      INC16 RP0
.org 0x5BC4
    JR +4 ; ahn8_fs_write.c:2865      JR L_381
.org 0x5BC6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2867      LDI16 RP0,0
.org 0x5BCA
    OR R0,R1 ; ahn8_fs_write.c:2869      OR R0,R1
.org 0x5BCC
    BEQ +58 ; ahn8_fs_write.c:2870      BEQ L_378
.org 0x5BCE
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2872      LDXI16 RP0,[RP3+2]
.org 0x5BD1
    LDI16 RP1,0x01E0 ; ahn8_fs_write.c:2873      LDI16 RP1,0x01E0
.org 0x5BD5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2874      CMP16 RP0,RP1
.org 0x5BD7
    BLO +31 ; ahn8_fs_write.c:2875      BLO L_382
.org 0x5BD9
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:2877      LDXI16 RP0,[RP3+10]
.org 0x5BDC
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:2878      LDI16 RP1,0xFFFF
.org 0x5BE0
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2879      CMP16 RP0,RP1
.org 0x5BE2
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2880      LDI16 RP0,1
.org 0x5BE6
    BEQ +4 ; ahn8_fs_write.c:2881      BEQ +4
.org 0x5BE8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2882      LDI16 RP0,0
.org 0x5BEC
    OR R0,R1 ; ahn8_fs_write.c:2883      OR R0,R1
.org 0x5BEE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2884      LDI16 RP0,0
.org 0x5BF2
    BEQ +2 ; ahn8_fs_write.c:2885      BEQ +2
.org 0x5BF4
    INC16 RP0 ; ahn8_fs_write.c:2886      INC16 RP0
.org 0x5BF6
    JR +4 ; ahn8_fs_write.c:2887      JR L_383
.org 0x5BF8
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2889      LDI16 RP0,1
.org 0x5BFC
    OR R0,R1 ; ahn8_fs_write.c:2891      OR R0,R1
.org 0x5BFE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2892      LDI16 RP0,0
.org 0x5C02
    BEQ +2 ; ahn8_fs_write.c:2893      BEQ +2
.org 0x5C04
    INC16 RP0 ; ahn8_fs_write.c:2894      INC16 RP0
.org 0x5C06
    JR +4 ; ahn8_fs_write.c:2895      JR L_379
.org 0x5C08
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2897      LDI16 RP0,0
.org 0x5C0C
    OR R0,R1 ; ahn8_fs_write.c:2899      OR R0,R1
.org 0x5C0E
    BEQ +14 ; ahn8_fs_write.c:2900      BEQ L_376
.org 0x5C10
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2902      LDXI16 RP0,[RP3+2]
.org 0x5C13
    ST16 [0x9017],RP0 ; ahn8_fs_write.c:2903      ST16 [g_free_slot_1050+0],RP0
.org 0x5C17
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2904      LDXI16 RP0,[RP3+8]
.org 0x5C1A
    ST16 [0x901D],RP0 ; ahn8_fs_write.c:2905      ST16 [g_free_cluster_1056+0],RP0
.org 0x5C1E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2909      LDI16 RP0,0x0000
.org 0x5C22
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:2910      ST16 [g_tail_1058+0],RP0
.org 0x5C26
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2911      LDI16 RP0,0x0000
.org 0x5C2A
    JMP 0x5D6F ; ahn8_fs_write.c:2912      JMP L_344
.org 0x5C2D
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2916      LDI16 RP0,g_directory_512
.org 0x5C31
    LDXI16 RP1,[RP3+2] ; ahn8_fs_write.c:2917      LDXI16 RP1,[RP3+2]
.org 0x5C34
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2918      ADD16 RP0,RP1
.org 0x5C36
    LDX R0,[RP0] ; ahn8_fs_write.c:2919      LDX R0,[RP0]
.org 0x5C38
    LDI R1,0x00 ; ahn8_fs_write.c:2920      LDI R1,0
.org 0x5C3B
    LDI16 RP1,0x00E5 ; ahn8_fs_write.c:2921      LDI16 RP1,0x00E5
.org 0x5C3F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2922      CMP16 RP0,RP1
.org 0x5C41
    BNE +69 ; ahn8_fs_write.c:2923      BNE L_385
.org 0x5C43
    LD16 RP0,[0x9017] ; ahn8_fs_write.c:2925      LD16 RP0,[g_free_slot_1050]
.org 0x5C47
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:2926      LDI16 RP1,0x0200
.org 0x5C4B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2927      CMP16 RP0,RP1
.org 0x5C4D
    BNE +25 ; ahn8_fs_write.c:2928      BNE L_390
.org 0x5C4F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:2930      LDXI16 RP0,[RP3+6]
.org 0x5C52
    OR R0,R1 ; ahn8_fs_write.c:2931      OR R0,R1
.org 0x5C54
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2932      LDI16 RP0,0
.org 0x5C58
    BNE +2 ; ahn8_fs_write.c:2933      BNE +2
.org 0x5C5A
    INC16 RP0 ; ahn8_fs_write.c:2934      INC16 RP0
.org 0x5C5C
    OR R0,R1 ; ahn8_fs_write.c:2935      OR R0,R1
.org 0x5C5E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2936      LDI16 RP0,0
.org 0x5C62
    BEQ +2 ; ahn8_fs_write.c:2937      BEQ +2
.org 0x5C64
    INC16 RP0 ; ahn8_fs_write.c:2938      INC16 RP0
.org 0x5C66
    JR +4 ; ahn8_fs_write.c:2939      JR L_391
.org 0x5C68
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2941      LDI16 RP0,0
.org 0x5C6C
    OR R0,R1 ; ahn8_fs_write.c:2943      OR R0,R1
.org 0x5C6E
    BEQ +14 ; ahn8_fs_write.c:2944      BEQ L_388
.org 0x5C70
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2946      LDXI16 RP0,[RP3+2]
.org 0x5C73
    ST16 [0x9017],RP0 ; ahn8_fs_write.c:2947      ST16 [g_free_slot_1050+0],RP0
.org 0x5C77
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:2948      LDXI16 RP0,[RP3+8]
.org 0x5C7A
    ST16 [0x901D],RP0 ; ahn8_fs_write.c:2949      ST16 [g_free_cluster_1056+0],RP0
.org 0x5C7E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2952      LDI16 RP0,0x0000
.org 0x5C82
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2953      STXI16 [RP3+6],RP0
.org 0x5C85
    JMP 0x5D33 ; ahn8_fs_write.c:2954      JMP L_370
.org 0x5C88
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2958      LDI16 RP0,g_directory_512
.org 0x5C8C
    PUSH16 RP0 ; ahn8_fs_write.c:2959      PUSH16 RP0
.org 0x5C8E
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2960      LDXI16 RP0,[RP3+2]
.org 0x5C91
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2961      LDI16 RP1,0x000B
.org 0x5C95
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2962      ADD16 RP0,RP1
.org 0x5C97
    MOV16 RP1,RP0 ; ahn8_fs_write.c:2963      MOV16 RP1,RP0
.org 0x5C99
    POP16 RP0 ; ahn8_fs_write.c:2964      POP16 RP0
.org 0x5C9B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2965      ADD16 RP0,RP1
.org 0x5C9D
    LDX R0,[RP0] ; ahn8_fs_write.c:2966      LDX R0,[RP0]
.org 0x5C9F
    LDI R1,0x00 ; ahn8_fs_write.c:2967      LDI R1,0
.org 0x5CA2
    LDI16 RP1,0x000F ; ahn8_fs_write.c:2968      LDI16 RP1,0x000F
.org 0x5CA6
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2969      CMP16 RP0,RP1
.org 0x5CA8
    BNE +10 ; ahn8_fs_write.c:2970      BNE L_393
.org 0x5CAA
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:2972      LDI16 RP0,0x0001
.org 0x5CAE
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:2973      STXI16 [RP3+6],RP0
.org 0x5CB1
    JMP 0x5D33 ; ahn8_fs_write.c:2974      JMP L_370
.org 0x5CB4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:2978      LDI16 RP0,0x0000
.org 0x5CB8
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:2979      STXI16 [RP3+4],RP0
.org 0x5CBB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:2981      LDXI16 RP0,[RP3+4]
.org 0x5CBE
    LDI16 RP1,0x000B ; ahn8_fs_write.c:2982      LDI16 RP1,0x000B
.org 0x5CC2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:2983      CMP16 RP0,RP1
.org 0x5CC4
    BHS +64 ; ahn8_fs_write.c:2984      BHS L_399
.org 0x5CC6
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:2986      LDI16 RP0,g_directory_512
.org 0x5CCA
    PUSH16 RP0 ; ahn8_fs_write.c:2987      PUSH16 RP0
.org 0x5CCC
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:2988      LDXI16 RP0,[RP3+2]
.org 0x5CCF
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:2989      LDXI16 RP1,[RP3+4]
.org 0x5CD2
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2990      ADD16 RP0,RP1
.org 0x5CD4
    MOV16 RP1,RP0 ; ahn8_fs_write.c:2991      MOV16 RP1,RP0
.org 0x5CD6
    POP16 RP0 ; ahn8_fs_write.c:2992      POP16 RP0
.org 0x5CD8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2993      ADD16 RP0,RP1
.org 0x5CDA
    LDX R0,[RP0] ; ahn8_fs_write.c:2994      LDX R0,[RP0]
.org 0x5CDC
    LDI R1,0x00 ; ahn8_fs_write.c:2995      LDI R1,0
.org 0x5CDF
    PUSH16 RP0 ; ahn8_fs_write.c:2996      PUSH16 RP0
.org 0x5CE1
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:2997      LDXI16 RP0,[RP3+0]
.org 0x5CE4
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:2998      LDXI16 RP1,[RP3+4]
.org 0x5CE7
    ADD16 RP0,RP1 ; ahn8_fs_write.c:2999      ADD16 RP0,RP1
.org 0x5CE9
    LDX R0,[RP0] ; ahn8_fs_write.c:3000      LDX R0,[RP0]
.org 0x5CEB
    LDI R1,0x00 ; ahn8_fs_write.c:3001      LDI R1,0
.org 0x5CEE
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3002      MOV16 RP1,RP0
.org 0x5CF0
    POP16 RP0 ; ahn8_fs_write.c:3003      POP16 RP0
.org 0x5CF2
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3004      CMP16 RP0,RP1
.org 0x5CF4
    BEQ +2 ; ahn8_fs_write.c:3005      BEQ L_400
.org 0x5CF6
    JR +14 ; ahn8_fs_write.c:3007      JR L_399
.org 0x5CF8
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3010      LDXI16 RP0,[RP3+4]
.org 0x5CFB
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3011      MOV16 RP2,RP0
.org 0x5CFD
    INC16 RP0 ; ahn8_fs_write.c:3012      INC16 RP0
.org 0x5CFF
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3013      STXI16 [RP3+4],RP0
.org 0x5D02
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3014      MOV16 RP0,RP2
.org 0x5D04
    JR -75 ; ahn8_fs_write.c:3015      JR L_397
.org 0x5D06
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3019      LDXI16 RP0,[RP3+4]
.org 0x5D09
    LDI16 RP1,0x000B ; ahn8_fs_write.c:3020      LDI16 RP1,0x000B
.org 0x5D0D
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3021      CMP16 RP0,RP1
.org 0x5D0F
    BNE +27 ; ahn8_fs_write.c:3022      BNE L_402
.org 0x5D11
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3024      LDXI16 RP0,[RP3+2]
.org 0x5D14
    ST16 [0x9015],RP0 ; ahn8_fs_write.c:3025      ST16 [g_slot_1048+0],RP0
.org 0x5D18
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3026      LDXI16 RP0,[RP3+8]
.org 0x5D1B
    ST16 [0x901B],RP0 ; ahn8_fs_write.c:3027      ST16 [g_dir_cluster_1054+0],RP0
.org 0x5D1F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3028      LDXI16 RP0,[RP3+6]
.org 0x5D22
    ST16 [0x9019],RP0 ; ahn8_fs_write.c:3029      ST16 [g_associated_lfn_1052+0],RP0
.org 0x5D26
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3030      LDI16 RP0,0x0000
.org 0x5D2A
    JR +67 ; ahn8_fs_write.c:3031      JR L_344
.org 0x5D2C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3035      LDI16 RP0,0x0000
.org 0x5D30
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3036      STXI16 [RP3+6],RP0
.org 0x5D33
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3040      LDXI16 RP0,[RP3+2]
.org 0x5D36
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:3041      LDI16 RP1,0x0020
.org 0x5D3A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3042      ADD16 RP0,RP1
.org 0x5D3C
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3043      STXI16 [RP3+2],RP0
.org 0x5D3F
    JMP 0x5B74 ; ahn8_fs_write.c:3044      JMP L_369
.org 0x5D42
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3048      LDXI16 RP0,[RP3+10]
.org 0x5D45
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:3049      LDI16 RP1,0xFFFF
.org 0x5D49
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3050      CMP16 RP0,RP1
.org 0x5D4B
    BNE +21 ; ahn8_fs_write.c:3051      BNE L_405
.org 0x5D4D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3053      LDXI16 RP0,[RP3+6]
.org 0x5D50
    OR R0,R1 ; ahn8_fs_write.c:3054      OR R0,R1
.org 0x5D52
    BEQ +8 ; ahn8_fs_write.c:3055      BEQ L_408
.org 0x5D54
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3057      LDI16 RP0,0x0000
.org 0x5D58
    ST16 [0x901F],RP0 ; ahn8_fs_write.c:3058      ST16 [g_tail_1058+0],RP0
.org 0x5D5C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3060      LDI16 RP0,0x0000
.org 0x5D60
    JR +13 ; ahn8_fs_write.c:3061      JR L_344
.org 0x5D62
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3065      LDXI16 RP0,[RP3+10]
.org 0x5D65
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3066      STXI16 [RP3+8],RP0
.org 0x5D68
    JMP 0x5AC7 ; ahn8_fs_write.c:3070      JMP L_354
.org 0x5D6B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3074      LDI16 RP0,0
.org 0x5D6F
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3076      LDI16 RP1,14
.org 0x5D73
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3077      ADD16 RP3,RP1
.org 0x5D75
    RET ; ahn8_fs_write.c:3078      RET
.org 0x5D76
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:3082      LDI16 RP1,8
.org 0x5D7A
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3083      SUB16 RP3,RP1
.org 0x5D7C
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3084      LDI16 RP1,0xA000
.org 0x5D80
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3085      CMP16 RP3,RP1
.org 0x5D82
    BHS +3 ; ahn8_fs_write.c:3086      BHS +3
.org 0x5D84
    JMP 0x6B09 ; ahn8_fs_write.c:3087      JMP __frame_fault
.org 0x5D87
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3090      LD16 RP0,[g_slot_1048]
.org 0x5D8B
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3091      LDI16 RP1,0x0200
.org 0x5D8F
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3092      CMP16 RP0,RP1
.org 0x5D91
    BNE +6 ; ahn8_fs_write.c:3093      BNE L_413
.org 0x5D93
    LDI16 RP0,0x0107 ; ahn8_fs_write.c:3095      LDI16 RP0,0x0107
.org 0x5D97
    JR +77 ; ahn8_fs_write.c:3096      JR L_410
.org 0x5D99
    LD16 RP0,[0x9019] ; ahn8_fs_write.c:3099      LD16 RP0,[g_associated_lfn_1052]
.org 0x5D9D
    OR R0,R1 ; ahn8_fs_write.c:3100      OR R0,R1
.org 0x5D9F
    BNE +45 ; ahn8_fs_write.c:3101      BNE L_417
.org 0x5DA1
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3103      LDI16 RP0,g_directory_512
.org 0x5DA5
    PUSH16 RP0 ; ahn8_fs_write.c:3104      PUSH16 RP0
.org 0x5DA7
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3105      LD16 RP0,[g_slot_1048]
.org 0x5DAB
    LDI16 RP1,0x000B ; ahn8_fs_write.c:3106      LDI16 RP1,0x000B
.org 0x5DAF
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3107      ADD16 RP0,RP1
.org 0x5DB1
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3108      MOV16 RP1,RP0
.org 0x5DB3
    POP16 RP0 ; ahn8_fs_write.c:3109      POP16 RP0
.org 0x5DB5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3110      ADD16 RP0,RP1
.org 0x5DB7
    LDX R0,[RP0] ; ahn8_fs_write.c:3111      LDX R0,[RP0]
.org 0x5DB9
    LDI R1,0x00 ; ahn8_fs_write.c:3112      LDI R1,0
.org 0x5DBC
    ANDI R0,0x1F ; ahn8_fs_write.c:3113      ANDI R0,31
.org 0x5DBF
    LDI R1,0x00 ; ahn8_fs_write.c:3114      LDI R1,0
.org 0x5DC2
    OR R0,R1 ; ahn8_fs_write.c:3115      OR R0,R1
.org 0x5DC4
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3116      LDI16 RP0,0
.org 0x5DC8
    BEQ +2 ; ahn8_fs_write.c:3117      BEQ +2
.org 0x5DCA
    INC16 RP0 ; ahn8_fs_write.c:3118      INC16 RP0
.org 0x5DCC
    JR +4 ; ahn8_fs_write.c:3119      JR L_418
.org 0x5DCE
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3121      LDI16 RP0,1
.org 0x5DD2
    OR R0,R1 ; ahn8_fs_write.c:3123      OR R0,R1
.org 0x5DD4
    BEQ +6 ; ahn8_fs_write.c:3124      BEQ L_415
.org 0x5DD6
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3126      LDI16 RP0,0x010A
.org 0x5DDA
    JR +10 ; ahn8_fs_write.c:3127      JR L_410
.org 0x5DDC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3130      LDI16 RP0,0x0000
.org 0x5DE0
    JR +4 ; ahn8_fs_write.c:3131      JR L_410
.org 0x5DE2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3133      LDI16 RP0,0
.org 0x5DE6
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:3135      LDI16 RP1,8
.org 0x5DEA
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3136      ADD16 RP3,RP1
.org 0x5DEC
    RET ; ahn8_fs_write.c:3137      RET
.org 0x5DED
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3141      LDI16 RP1,14
.org 0x5DF1
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3142      SUB16 RP3,RP1
.org 0x5DF3
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3143      LDI16 RP1,0xA000
.org 0x5DF7
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3144      CMP16 RP3,RP1
.org 0x5DF9
    BHS +3 ; ahn8_fs_write.c:3145      BHS +3
.org 0x5DFB
    JMP 0x6B09 ; ahn8_fs_write.c:3146      JMP __frame_fault
.org 0x5DFE
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:3147      LDS16 RP0,[SP+4]
.org 0x5E01
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3148      STXI16 [RP3+0],RP0
.org 0x5E04
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:3149      LDS16 RP0,[SP+2]
.org 0x5E07
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3150      STXI16 [RP3+2],RP0
.org 0x5E0A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3158      LDXI16 RP0,[RP3+0]
.org 0x5E0D
    LDI R2,0x07 ; ahn8_fs_write.c:3159      LDI R2,7
.org 0x5E10
    SHR R1 ; ahn8_fs_write.c:3161      SHR R1
.org 0x5E12
    RCR R0 ; ahn8_fs_write.c:3162      RCR R0
.org 0x5E14
    DEC R2 ; ahn8_fs_write.c:3163      DEC R2
.org 0x5E16
    BNE -8 ; ahn8_fs_write.c:3164      BNE L_428
.org 0x5E18
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3165      STXI16 [RP3+4],RP0
.org 0x5E1B
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3167      LDXI16 RP0,[RP3+4]
.org 0x5E1E
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:3168      LDI16 RP1,0x0020
.org 0x5E22
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3169      CMP16 RP0,RP1
.org 0x5E24
    BLO +3 ; ahn8_fs_write.c:3170      BLO +3
.org 0x5E26
    JMP 0x5F60 ; ahn8_fs_write.c:3171      JMP L_431
.org 0x5E29
    LDI16 RP0,0x0060 ; ahn8_fs_write.c:3173      LDI16 RP0,0x0060
.org 0x5E2D
    LDXI16 RP1,[RP3+4] ; ahn8_fs_write.c:3174      LDXI16 RP1,[RP3+4]
.org 0x5E30
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3175      ADD16 RP0,RP1
.org 0x5E32
    PUSH16 RP0 ; ahn8_fs_write.c:3176      PUSH16 RP0
.org 0x5E34
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:3177      LDI16 RP0,g_blockbuf_0
.org 0x5E38
    PUSH16 RP0 ; ahn8_fs_write.c:3178      PUSH16 RP0
.org 0x5E3A
    CALL 0x4C09 ; ahn8_fs_write.c:3179      CALL fn_rd_56
.org 0x5E3D
    ADJSP +4 ; ahn8_fs_write.c:3180      ADJSP +4
.org 0x5E3F
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3181      STXI16 [RP3+8],RP0
.org 0x5E42
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3182      LDXI16 RP0,[RP3+8]
.org 0x5E45
    OR R0,R1 ; ahn8_fs_write.c:3183      OR R0,R1
.org 0x5E47
    BEQ +6 ; ahn8_fs_write.c:3184      BEQ L_433
.org 0x5E49
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3186      LDXI16 RP0,[RP3+8]
.org 0x5E4C
    JMP 0x5F6A ; ahn8_fs_write.c:3187      JMP L_419
.org 0x5E4F
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3190      LDXI16 RP0,[RP3+4]
.org 0x5E52
    PUSH16 RP0 ; ahn8_fs_write.c:3191      PUSH16 RP0
.org 0x5E54
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3192      LDXI16 RP0,[RP3+0]
.org 0x5E57
    LDI R2,0x07 ; ahn8_fs_write.c:3193      LDI R2,7
.org 0x5E5A
    SHR R1 ; ahn8_fs_write.c:3195      SHR R1
.org 0x5E5C
    RCR R0 ; ahn8_fs_write.c:3196      RCR R0
.org 0x5E5E
    DEC R2 ; ahn8_fs_write.c:3197      DEC R2
.org 0x5E60
    BNE -8 ; ahn8_fs_write.c:3198      BNE L_437
.org 0x5E62
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3199      MOV16 RP1,RP0
.org 0x5E64
    POP16 RP0 ; ahn8_fs_write.c:3200      POP16 RP0
.org 0x5E66
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3201      CMP16 RP0,RP1
.org 0x5E68
    BNE +12 ; ahn8_fs_write.c:3202      BNE L_435
.org 0x5E6A
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3204      LDXI16 RP0,[RP3+0]
.org 0x5E6D
    PUSH16 RP0 ; ahn8_fs_write.c:3205      PUSH16 RP0
.org 0x5E6F
    CALL 0x4D89 ; ahn8_fs_write.c:3206      CALL fn_fat_offset_61
.org 0x5E72
    ADJSP +2 ; ahn8_fs_write.c:3207      ADJSP +2
.org 0x5E74
    JR +4 ; ahn8_fs_write.c:3208      JR L_436
.org 0x5E76
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3210      LDI16 RP0,0x0000
.org 0x5E7A
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3212      STXI16 [RP3+6],RP0
.org 0x5E7D
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3215      LDXI16 RP0,[RP3+6]
.org 0x5E80
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3216      LDI16 RP1,0x0200
.org 0x5E84
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3217      CMP16 RP0,RP1
.org 0x5E86
    BLO +3 ; ahn8_fs_write.c:3218      BLO +3
.org 0x5E88
    JMP 0x5F51 ; ahn8_fs_write.c:3219      JMP L_441
.org 0x5E8B
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:3221      LDI16 RP0,g_blockbuf_0
.org 0x5E8F
    PUSH16 RP0 ; ahn8_fs_write.c:3222      PUSH16 RP0
.org 0x5E91
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3223      LDXI16 RP0,[RP3+6]
.org 0x5E94
    PUSH16 RP0 ; ahn8_fs_write.c:3224      PUSH16 RP0
.org 0x5E96
    CALL 0x4C87 ; ahn8_fs_write.c:3225      CALL fn_w_58
.org 0x5E99
    ADJSP +4 ; ahn8_fs_write.c:3226      ADJSP +4
.org 0x5E9B
    OR R0,R1 ; ahn8_fs_write.c:3227      OR R0,R1
.org 0x5E9D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3228      LDI16 RP0,0
.org 0x5EA1
    BNE +2 ; ahn8_fs_write.c:3229      BNE +2
.org 0x5EA3
    INC16 RP0 ; ahn8_fs_write.c:3230      INC16 RP0
.org 0x5EA5
    OR R0,R1 ; ahn8_fs_write.c:3231      OR R0,R1
.org 0x5EA7
    BEQ +45 ; ahn8_fs_write.c:3232      BEQ L_445
.org 0x5EA9
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:3234      LDI16 RP0,g_blockbuf_0
.org 0x5EAD
    PUSH16 RP0 ; ahn8_fs_write.c:3235      PUSH16 RP0
.org 0x5EAF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3236      LDXI16 RP0,[RP3+6]
.org 0x5EB2
    INC16 RP0 ; ahn8_fs_write.c:3237      INC16 RP0
.org 0x5EB4
    INC16 RP0 ; ahn8_fs_write.c:3238      INC16 RP0
.org 0x5EB6
    PUSH16 RP0 ; ahn8_fs_write.c:3239      PUSH16 RP0
.org 0x5EB8
    CALL 0x4C87 ; ahn8_fs_write.c:3240      CALL fn_w_58
.org 0x5EBB
    ADJSP +4 ; ahn8_fs_write.c:3241      ADJSP +4
.org 0x5EBD
    ANDI R1,0x0F ; ahn8_fs_write.c:3242      ANDI R1,15
.org 0x5EC0
    OR R0,R1 ; ahn8_fs_write.c:3243      OR R0,R1
.org 0x5EC2
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3244      LDI16 RP0,0
.org 0x5EC6
    BNE +2 ; ahn8_fs_write.c:3245      BNE +2
.org 0x5EC8
    INC16 RP0 ; ahn8_fs_write.c:3246      INC16 RP0
.org 0x5ECA
    OR R0,R1 ; ahn8_fs_write.c:3247      OR R0,R1
.org 0x5ECC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3248      LDI16 RP0,0
.org 0x5ED0
    BEQ +2 ; ahn8_fs_write.c:3249      BEQ +2
.org 0x5ED2
    INC16 RP0 ; ahn8_fs_write.c:3250      INC16 RP0
.org 0x5ED4
    JR +4 ; ahn8_fs_write.c:3251      JR L_446
.org 0x5ED6
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3253      LDI16 RP0,0
.org 0x5EDA
    OR R0,R1 ; ahn8_fs_write.c:3255      OR R0,R1
.org 0x5EDC
    BEQ +100 ; ahn8_fs_write.c:3256      BEQ L_443
.org 0x5EDE
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3259      LDXI16 RP0,[RP3+4]
.org 0x5EE1
    LDI R2,0x07 ; ahn8_fs_write.c:3260      LDI R2,7
.org 0x5EE4
    SHL R0 ; ahn8_fs_write.c:3262      SHL R0
.org 0x5EE6
    RCL R1 ; ahn8_fs_write.c:3263      RCL R1
.org 0x5EE8
    DEC R2 ; ahn8_fs_write.c:3264      DEC R2
.org 0x5EEA
    BNE -8 ; ahn8_fs_write.c:3265      BNE L_448
.org 0x5EEC
    PUSH16 RP0 ; ahn8_fs_write.c:3266      PUSH16 RP0
.org 0x5EEE
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3267      LDXI16 RP0,[RP3+6]
.org 0x5EF1
    SHR R1 ; ahn8_fs_write.c:3268      SHR R1
.org 0x5EF3
    RCR R0 ; ahn8_fs_write.c:3269      RCR R0
.org 0x5EF5
    SHR R1 ; ahn8_fs_write.c:3270      SHR R1
.org 0x5EF7
    RCR R0 ; ahn8_fs_write.c:3271      RCR R0
.org 0x5EF9
    MOV16 RP1,RP0 ; ahn8_fs_write.c:3272      MOV16 RP1,RP0
.org 0x5EFB
    POP16 RP0 ; ahn8_fs_write.c:3273      POP16 RP0
.org 0x5EFD
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3274      ADD16 RP0,RP1
.org 0x5EFF
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:3275      STXI16 [RP3+12],RP0
.org 0x5F02
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3276      LDXI16 RP0,[RP3+12]
.org 0x5F05
    PUSH16 RP0 ; ahn8_fs_write.c:3277      PUSH16 RP0
.org 0x5F07
    LDI16 RP0,0x000A ; ahn8_fs_write.c:3278      LDI16 RP0,10
.org 0x5F0B
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3279      ADD16 RP0,RP3
.org 0x5F0D
    PUSH16 RP0 ; ahn8_fs_write.c:3280      PUSH16 RP0
.org 0x5F0F
    CALL 0x4DBE ; ahn8_fs_write.c:3281      CALL fn_fat_get_62
.org 0x5F12
    ADJSP +4 ; ahn8_fs_write.c:3282      ADJSP +4
.org 0x5F14
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3283      STXI16 [RP3+8],RP0
.org 0x5F17
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3284      LDXI16 RP0,[RP3+8]
.org 0x5F1A
    OR R0,R1 ; ahn8_fs_write.c:3285      OR R0,R1
.org 0x5F1C
    BEQ +5 ; ahn8_fs_write.c:3286      BEQ L_449
.org 0x5F1E
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3288      LDXI16 RP0,[RP3+8]
.org 0x5F21
    JR +71 ; ahn8_fs_write.c:3289      JR L_419
.org 0x5F23
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3292      LDXI16 RP0,[RP3+10]
.org 0x5F26
    OR R0,R1 ; ahn8_fs_write.c:3293      OR R0,R1
.org 0x5F28
    BEQ +6 ; ahn8_fs_write.c:3294      BEQ L_451
.org 0x5F2A
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3296      LDI16 RP0,0x0102
.org 0x5F2E
    JR +58 ; ahn8_fs_write.c:3297      JR L_419
.org 0x5F30
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3300      LDXI16 RP0,[RP3+2]
.org 0x5F33
    PUSH16 RP0 ; ahn8_fs_write.c:3301      PUSH16 RP0
.org 0x5F35
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3302      LDXI16 RP0,[RP3+12]
.org 0x5F38
    POP16 RP1 ; ahn8_fs_write.c:3303      POP16 RP1
.org 0x5F3A
    STX16 [RP1],RP0 ; ahn8_fs_write.c:3304      STX16 [RP1],RP0
.org 0x5F3C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3305      LDI16 RP0,0x0000
.org 0x5F40
    JR +40 ; ahn8_fs_write.c:3306      JR L_419
.org 0x5F42
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3312      LDXI16 RP0,[RP3+6]
.org 0x5F45
    LDI16 RP1,0x0004 ; ahn8_fs_write.c:3313      LDI16 RP1,0x0004
.org 0x5F49
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3314      ADD16 RP0,RP1
.org 0x5F4B
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3315      STXI16 [RP3+6],RP0
.org 0x5F4E
    JMP 0x5E7D ; ahn8_fs_write.c:3316      JMP L_439
.org 0x5F51
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3322      LDXI16 RP0,[RP3+4]
.org 0x5F54
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3323      MOV16 RP2,RP0
.org 0x5F56
    INC16 RP0 ; ahn8_fs_write.c:3324      INC16 RP0
.org 0x5F58
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3325      STXI16 [RP3+4],RP0
.org 0x5F5B
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3326      MOV16 RP0,RP2
.org 0x5F5D
    JMP 0x5E1B ; ahn8_fs_write.c:3327      JMP L_429
.org 0x5F60
    LDI16 RP0,0x0109 ; ahn8_fs_write.c:3331      LDI16 RP0,0x0109
.org 0x5F64
    JR +4 ; ahn8_fs_write.c:3332      JR L_419
.org 0x5F66
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3334      LDI16 RP0,0
.org 0x5F6A
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3336      LDI16 RP1,14
.org 0x5F6E
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3337      ADD16 RP3,RP1
.org 0x5F70
    RET ; ahn8_fs_write.c:3338      RET
.org 0x5F71
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3342      LDI16 RP1,14
.org 0x5F75
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3343      SUB16 RP3,RP1
.org 0x5F77
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3344      LDI16 RP1,0xA000
.org 0x5F7B
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3345      CMP16 RP3,RP1
.org 0x5F7D
    BHS +3 ; ahn8_fs_write.c:3346      BHS +3
.org 0x5F7F
    JMP 0x6B09 ; ahn8_fs_write.c:3347      JMP __frame_fault
.org 0x5F82
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:3348      LDS16 RP0,[SP+2]
.org 0x5F85
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3349      STXI16 [RP3+0],RP0
.org 0x5F88
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3358      LDI16 RP0,g_directory_512
.org 0x5F8C
    PUSH16 RP0 ; ahn8_fs_write.c:3359      PUSH16 RP0
.org 0x5F8E
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3360      LD16 RP0,[g_slot_1048]
.org 0x5F92
    LDI16 RP1,0x001C ; ahn8_fs_write.c:3361      LDI16 RP1,0x001C
.org 0x5F96
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3362      ADD16 RP0,RP1
.org 0x5F98
    PUSH16 RP0 ; ahn8_fs_write.c:3363      PUSH16 RP0
.org 0x5F9A
    CALL 0x4C87 ; ahn8_fs_write.c:3364      CALL fn_w_58
.org 0x5F9D
    ADJSP +4 ; ahn8_fs_write.c:3365      ADJSP +4
.org 0x5F9F
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3366      STXI16 [RP3+2],RP0
.org 0x5FA2
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3367      LDI16 RP0,g_directory_512
.org 0x5FA6
    PUSH16 RP0 ; ahn8_fs_write.c:3368      PUSH16 RP0
.org 0x5FA8
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3369      LD16 RP0,[g_slot_1048]
.org 0x5FAC
    LDI16 RP1,0x001A ; ahn8_fs_write.c:3370      LDI16 RP1,0x001A
.org 0x5FB0
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3371      ADD16 RP0,RP1
.org 0x5FB2
    PUSH16 RP0 ; ahn8_fs_write.c:3372      PUSH16 RP0
.org 0x5FB4
    CALL 0x4C87 ; ahn8_fs_write.c:3373      CALL fn_w_58
.org 0x5FB7
    ADJSP +4 ; ahn8_fs_write.c:3374      ADJSP +4
.org 0x5FB9
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3375      STXI16 [RP3+4],RP0
.org 0x5FBC
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3377      LDI16 RP0,g_directory_512
.org 0x5FC0
    PUSH16 RP0 ; ahn8_fs_write.c:3378      PUSH16 RP0
.org 0x5FC2
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3379      LD16 RP0,[g_slot_1048]
.org 0x5FC6
    LDI16 RP1,0x001E ; ahn8_fs_write.c:3380      LDI16 RP1,0x001E
.org 0x5FCA
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3381      ADD16 RP0,RP1
.org 0x5FCC
    PUSH16 RP0 ; ahn8_fs_write.c:3382      PUSH16 RP0
.org 0x5FCE
    CALL 0x4C87 ; ahn8_fs_write.c:3383      CALL fn_w_58
.org 0x5FD1
    ADJSP +4 ; ahn8_fs_write.c:3384      ADJSP +4
.org 0x5FD3
    OR R0,R1 ; ahn8_fs_write.c:3385      OR R0,R1
.org 0x5FD5
    BNE +35 ; ahn8_fs_write.c:3386      BNE L_470
.org 0x5FD7
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3388      LDI16 RP0,g_directory_512
.org 0x5FDB
    PUSH16 RP0 ; ahn8_fs_write.c:3389      PUSH16 RP0
.org 0x5FDD
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3390      LD16 RP0,[g_slot_1048]
.org 0x5FE1
    LDI16 RP1,0x0014 ; ahn8_fs_write.c:3391      LDI16 RP1,0x0014
.org 0x5FE5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3392      ADD16 RP0,RP1
.org 0x5FE7
    PUSH16 RP0 ; ahn8_fs_write.c:3393      PUSH16 RP0
.org 0x5FE9
    CALL 0x4C87 ; ahn8_fs_write.c:3394      CALL fn_w_58
.org 0x5FEC
    ADJSP +4 ; ahn8_fs_write.c:3395      ADJSP +4
.org 0x5FEE
    OR R0,R1 ; ahn8_fs_write.c:3396      OR R0,R1
.org 0x5FF0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3397      LDI16 RP0,0
.org 0x5FF4
    BEQ +2 ; ahn8_fs_write.c:3398      BEQ +2
.org 0x5FF6
    INC16 RP0 ; ahn8_fs_write.c:3399      INC16 RP0
.org 0x5FF8
    JR +4 ; ahn8_fs_write.c:3400      JR L_471
.org 0x5FFA
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3402      LDI16 RP0,1
.org 0x5FFE
    OR R0,R1 ; ahn8_fs_write.c:3404      OR R0,R1
.org 0x6000
    BNE +30 ; ahn8_fs_write.c:3405      BNE L_468
.org 0x6002
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3407      LDXI16 RP0,[RP3+2]
.org 0x6005
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:3408      LDXI16 RP1,[RP3+0]
.org 0x6008
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3409      CMP16 RP0,RP1
.org 0x600A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3410      LDI16 RP0,1
.org 0x600E
    BHI +4 ; ahn8_fs_write.c:3411      BHI +4
.org 0x6010
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3412      LDI16 RP0,0
.org 0x6014
    OR R0,R1 ; ahn8_fs_write.c:3413      OR R0,R1
.org 0x6016
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3414      LDI16 RP0,0
.org 0x601A
    BEQ +2 ; ahn8_fs_write.c:3415      BEQ +2
.org 0x601C
    INC16 RP0 ; ahn8_fs_write.c:3416      INC16 RP0
.org 0x601E
    JR +4 ; ahn8_fs_write.c:3417      JR L_469
.org 0x6020
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3419      LDI16 RP0,1
.org 0x6024
    OR R0,R1 ; ahn8_fs_write.c:3421      OR R0,R1
.org 0x6026
    BNE +48 ; ahn8_fs_write.c:3422      BNE L_466
.org 0x6028
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3425      LDXI16 RP0,[RP3+2]
.org 0x602B
    OR R0,R1 ; ahn8_fs_write.c:3426      OR R0,R1
.org 0x602D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3427      LDI16 RP0,0
.org 0x6031
    BNE +2 ; ahn8_fs_write.c:3428      BNE +2
.org 0x6033
    INC16 RP0 ; ahn8_fs_write.c:3429      INC16 RP0
.org 0x6035
    OR R0,R1 ; ahn8_fs_write.c:3430      OR R0,R1
.org 0x6037
    BEQ +15 ; ahn8_fs_write.c:3431      BEQ L_472
.org 0x6039
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3433      LDXI16 RP0,[RP3+4]
.org 0x603C
    OR R0,R1 ; ahn8_fs_write.c:3434      OR R0,R1
.org 0x603E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3435      LDI16 RP0,0
.org 0x6042
    BEQ +2 ; ahn8_fs_write.c:3436      BEQ +2
.org 0x6044
    INC16 RP0 ; ahn8_fs_write.c:3437      INC16 RP0
.org 0x6046
    JR +4 ; ahn8_fs_write.c:3438      JR L_473
.org 0x6048
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3440      LDI16 RP0,0
.org 0x604C
    OR R0,R1 ; ahn8_fs_write.c:3443      OR R0,R1
.org 0x604E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3444      LDI16 RP0,0
.org 0x6052
    BEQ +2 ; ahn8_fs_write.c:3445      BEQ +2
.org 0x6054
    INC16 RP0 ; ahn8_fs_write.c:3446      INC16 RP0
.org 0x6056
    JR +4 ; ahn8_fs_write.c:3447      JR L_467
.org 0x6058
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3449      LDI16 RP0,1
.org 0x605C
    OR R0,R1 ; ahn8_fs_write.c:3452      OR R0,R1
.org 0x605E
    BNE +81 ; ahn8_fs_write.c:3453      BNE L_464
.org 0x6060
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3455      LDXI16 RP0,[RP3+2]
.org 0x6063
    OR R0,R1 ; ahn8_fs_write.c:3456      OR R0,R1
.org 0x6065
    BEQ +58 ; ahn8_fs_write.c:3457      BEQ L_474
.org 0x6067
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3459      LDXI16 RP0,[RP3+4]
.org 0x606A
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:3460      LDI16 RP1,0x0003
.org 0x606E
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3461      CMP16 RP0,RP1
.org 0x6070
    BLO +31 ; ahn8_fs_write.c:3462      BLO L_476
.org 0x6072
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3464      LDXI16 RP0,[RP3+4]
.org 0x6075
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3465      LDI16 RP1,0x1000
.org 0x6079
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3466      CMP16 RP0,RP1
.org 0x607B
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3467      LDI16 RP0,1
.org 0x607F
    BHS +4 ; ahn8_fs_write.c:3468      BHS +4
.org 0x6081
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3469      LDI16 RP0,0
.org 0x6085
    OR R0,R1 ; ahn8_fs_write.c:3470      OR R0,R1
.org 0x6087
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3471      LDI16 RP0,0
.org 0x608B
    BEQ +2 ; ahn8_fs_write.c:3472      BEQ +2
.org 0x608D
    INC16 RP0 ; ahn8_fs_write.c:3473      INC16 RP0
.org 0x608F
    JR +4 ; ahn8_fs_write.c:3474      JR L_477
.org 0x6091
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3476      LDI16 RP0,1
.org 0x6095
    OR R0,R1 ; ahn8_fs_write.c:3478      OR R0,R1
.org 0x6097
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3479      LDI16 RP0,0
.org 0x609B
    BEQ +2 ; ahn8_fs_write.c:3480      BEQ +2
.org 0x609D
    INC16 RP0 ; ahn8_fs_write.c:3481      INC16 RP0
.org 0x609F
    JR +4 ; ahn8_fs_write.c:3482      JR L_475
.org 0x60A1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3484      LDI16 RP0,0
.org 0x60A5
    OR R0,R1 ; ahn8_fs_write.c:3486      OR R0,R1
.org 0x60A7
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3487      LDI16 RP0,0
.org 0x60AB
    BEQ +2 ; ahn8_fs_write.c:3488      BEQ +2
.org 0x60AD
    INC16 RP0 ; ahn8_fs_write.c:3489      INC16 RP0
.org 0x60AF
    JR +4 ; ahn8_fs_write.c:3490      JR L_465
.org 0x60B1
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3492      LDI16 RP0,1
.org 0x60B5
    OR R0,R1 ; ahn8_fs_write.c:3495      OR R0,R1
.org 0x60B7
    BEQ +7 ; ahn8_fs_write.c:3496      BEQ L_462
.org 0x60B9
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3499      LDI16 RP0,0x010A
.org 0x60BD
    JMP 0x61D5 ; ahn8_fs_write.c:3500      JMP L_453
.org 0x60C0
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3503      LDXI16 RP0,[RP3+2]
.org 0x60C3
    LDI16 RP1,0x01FF ; ahn8_fs_write.c:3504      LDI16 RP1,0x01FF
.org 0x60C7
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3505      ADD16 RP0,RP1
.org 0x60C9
    MOV R0,R1 ; ahn8_fs_write.c:3506      MOV R0,R1
.org 0x60CB
    LDI R1,0x00 ; ahn8_fs_write.c:3507      LDI R1,0
.org 0x60CE
    SHR R1 ; ahn8_fs_write.c:3508      SHR R1
.org 0x60D0
    RCR R0 ; ahn8_fs_write.c:3509      RCR R0
.org 0x60D2
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3510      STXI16 [RP3+6],RP0
.org 0x60D5
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3511      LDXI16 RP0,[RP3+6]
.org 0x60D8
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:3512      ST16 [g_oldcount_1142+0],RP0
.org 0x60DC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3514      LDI16 RP0,0x0000
.org 0x60E0
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3515      STXI16 [RP3+10],RP0
.org 0x60E3
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3517      LDXI16 RP0,[RP3+10]
.org 0x60E6
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:3518      LDXI16 RP1,[RP3+6]
.org 0x60E9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3519      CMP16 RP0,RP1
.org 0x60EB
    BLO +3 ; ahn8_fs_write.c:3520      BLO +3
.org 0x60ED
    JMP 0x61CB ; ahn8_fs_write.c:3521      JMP L_481
.org 0x60F0
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3523      LDXI16 RP0,[RP3+4]
.org 0x60F3
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:3524      LDI16 RP1,0x0003
.org 0x60F7
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3525      CMP16 RP0,RP1
.org 0x60F9
    BLO +31 ; ahn8_fs_write.c:3526      BLO L_485
.org 0x60FB
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3528      LDXI16 RP0,[RP3+4]
.org 0x60FE
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3529      LDI16 RP1,0x1000
.org 0x6102
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3530      CMP16 RP0,RP1
.org 0x6104
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3531      LDI16 RP0,1
.org 0x6108
    BHS +4 ; ahn8_fs_write.c:3532      BHS +4
.org 0x610A
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3533      LDI16 RP0,0
.org 0x610E
    OR R0,R1 ; ahn8_fs_write.c:3534      OR R0,R1
.org 0x6110
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3535      LDI16 RP0,0
.org 0x6114
    BEQ +2 ; ahn8_fs_write.c:3536      BEQ +2
.org 0x6116
    INC16 RP0 ; ahn8_fs_write.c:3537      INC16 RP0
.org 0x6118
    JR +4 ; ahn8_fs_write.c:3538      JR L_486
.org 0x611A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3540      LDI16 RP0,1
.org 0x611E
    OR R0,R1 ; ahn8_fs_write.c:3542      OR R0,R1
.org 0x6120
    BEQ +7 ; ahn8_fs_write.c:3543      BEQ L_483
.org 0x6122
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3545      LDI16 RP0,0x0102
.org 0x6126
    JMP 0x61D5 ; ahn8_fs_write.c:3546      JMP L_453
.org 0x6129
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:3549      LDI16 RP0,g_oldchain_1078
.org 0x612D
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:3550      LDXI16 RP1,[RP3+10]
.org 0x6130
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3551      ADD16 RP1,RP1
.org 0x6132
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3552      ADD16 RP0,RP1
.org 0x6134
    PUSH16 RP0 ; ahn8_fs_write.c:3553      PUSH16 RP0
.org 0x6136
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3554      LDXI16 RP0,[RP3+4]
.org 0x6139
    POP16 RP1 ; ahn8_fs_write.c:3555      POP16 RP1
.org 0x613B
    STX16 [RP1],RP0 ; ahn8_fs_write.c:3556      STX16 [RP1],RP0
.org 0x613D
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3557      LDXI16 RP0,[RP3+4]
.org 0x6140
    PUSH16 RP0 ; ahn8_fs_write.c:3558      PUSH16 RP0
.org 0x6142
    LDI16 RP0,0x000C ; ahn8_fs_write.c:3559      LDI16 RP0,12
.org 0x6146
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3560      ADD16 RP0,RP3
.org 0x6148
    PUSH16 RP0 ; ahn8_fs_write.c:3561      PUSH16 RP0
.org 0x614A
    CALL 0x4DBE ; ahn8_fs_write.c:3562      CALL fn_fat_get_62
.org 0x614D
    ADJSP +4 ; ahn8_fs_write.c:3563      ADJSP +4
.org 0x614F
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3564      STXI16 [RP3+8],RP0
.org 0x6152
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3565      LDXI16 RP0,[RP3+8]
.org 0x6155
    OR R0,R1 ; ahn8_fs_write.c:3566      OR R0,R1
.org 0x6157
    BEQ +6 ; ahn8_fs_write.c:3567      BEQ L_487
.org 0x6159
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3569      LDXI16 RP0,[RP3+8]
.org 0x615C
    JMP 0x61D5 ; ahn8_fs_write.c:3570      JMP L_453
.org 0x615F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3573      LDXI16 RP0,[RP3+10]
.org 0x6162
    INC16 RP0 ; ahn8_fs_write.c:3574      INC16 RP0
.org 0x6164
    LDXI16 RP1,[RP3+6] ; ahn8_fs_write.c:3575      LDXI16 RP1,[RP3+6]
.org 0x6167
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3576      CMP16 RP0,RP1
.org 0x6169
    BNE +19 ; ahn8_fs_write.c:3577      BNE L_489
.org 0x616B
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3579      LDXI16 RP0,[RP3+12]
.org 0x616E
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:3580      LDI16 RP1,0xFFFF
.org 0x6172
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3581      CMP16 RP0,RP1
.org 0x6174
    BEQ +6 ; ahn8_fs_write.c:3582      BEQ L_492
.org 0x6176
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3584      LDI16 RP0,0x0102
.org 0x617A
    JR +89 ; ahn8_fs_write.c:3585      JR L_453
.org 0x617C
    JR +56 ; ahn8_fs_write.c:3588      JR L_490
.org 0x617E
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3591      LDXI16 RP0,[RP3+12]
.org 0x6181
    LDI16 RP1,0x0003 ; ahn8_fs_write.c:3592      LDI16 RP1,0x0003
.org 0x6185
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3593      CMP16 RP0,RP1
.org 0x6187
    BLO +31 ; ahn8_fs_write.c:3594      BLO L_496
.org 0x6189
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3596      LDXI16 RP0,[RP3+12]
.org 0x618C
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3597      LDI16 RP1,0x1000
.org 0x6190
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3598      CMP16 RP0,RP1
.org 0x6192
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3599      LDI16 RP0,1
.org 0x6196
    BHS +4 ; ahn8_fs_write.c:3600      BHS +4
.org 0x6198
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3601      LDI16 RP0,0
.org 0x619C
    OR R0,R1 ; ahn8_fs_write.c:3602      OR R0,R1
.org 0x619E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3603      LDI16 RP0,0
.org 0x61A2
    BEQ +2 ; ahn8_fs_write.c:3604      BEQ +2
.org 0x61A4
    INC16 RP0 ; ahn8_fs_write.c:3605      INC16 RP0
.org 0x61A6
    JR +4 ; ahn8_fs_write.c:3606      JR L_497
.org 0x61A8
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3608      LDI16 RP0,1
.org 0x61AC
    OR R0,R1 ; ahn8_fs_write.c:3610      OR R0,R1
.org 0x61AE
    BEQ +6 ; ahn8_fs_write.c:3611      BEQ L_494
.org 0x61B0
    LDI16 RP0,0x0102 ; ahn8_fs_write.c:3613      LDI16 RP0,0x0102
.org 0x61B4
    JR +31 ; ahn8_fs_write.c:3614      JR L_453
.org 0x61B6
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3618      LDXI16 RP0,[RP3+12]
.org 0x61B9
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3619      STXI16 [RP3+4],RP0
.org 0x61BC
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3623      LDXI16 RP0,[RP3+10]
.org 0x61BF
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3624      MOV16 RP2,RP0
.org 0x61C1
    INC16 RP0 ; ahn8_fs_write.c:3625      INC16 RP0
.org 0x61C3
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3626      STXI16 [RP3+10],RP0
.org 0x61C6
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3627      MOV16 RP0,RP2
.org 0x61C8
    JMP 0x60E3 ; ahn8_fs_write.c:3628      JMP L_479
.org 0x61CB
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3632      LDI16 RP0,0x0000
.org 0x61CF
    JR +4 ; ahn8_fs_write.c:3633      JR L_453
.org 0x61D1
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3635      LDI16 RP0,0
.org 0x61D5
    LDI16 RP1,0x000E ; ahn8_fs_write.c:3637      LDI16 RP1,14
.org 0x61D9
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3638      ADD16 RP3,RP1
.org 0x61DB
    RET ; ahn8_fs_write.c:3639      RET
.org 0x61DC
    LDI16 RP1,0x000A ; ahn8_fs_write.c:3643      LDI16 RP1,10
.org 0x61E0
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3644      SUB16 RP3,RP1
.org 0x61E2
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3645      LDI16 RP1,0xA000
.org 0x61E6
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3646      CMP16 RP3,RP1
.org 0x61E8
    BHS +3 ; ahn8_fs_write.c:3647      BHS +3
.org 0x61EA
    JMP 0x6B09 ; ahn8_fs_write.c:3648      JMP __frame_fault
.org 0x61ED
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3653      LDI16 RP0,0x0000
.org 0x61F1
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3654      STXI16 [RP3+0],RP0
.org 0x61F4
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3656      LDXI16 RP0,[RP3+0]
.org 0x61F7
    LD16 RP1,[0x9073] ; ahn8_fs_write.c:3657      LD16 RP1,[g_oldcount_1142]
.org 0x61FB
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3658      CMP16 RP0,RP1
.org 0x61FD
    BHS +55 ; ahn8_fs_write.c:3659      BHS L_506
.org 0x61FF
    LDI16 RP0,0x9033 ; ahn8_fs_write.c:3661      LDI16 RP0,g_oldchain_1078
.org 0x6203
    LDXI16 RP1,[RP3+0] ; ahn8_fs_write.c:3662      LDXI16 RP1,[RP3+0]
.org 0x6206
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3663      ADD16 RP1,RP1
.org 0x6208
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3664      ADD16 RP0,RP1
.org 0x620A
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:3665      LDX16 RP0,[RP0]
.org 0x620C
    PUSH16 RP0 ; ahn8_fs_write.c:3666      PUSH16 RP0
.org 0x620E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3667      LDI16 RP0,0x0000
.org 0x6212
    PUSH16 RP0 ; ahn8_fs_write.c:3668      PUSH16 RP0
.org 0x6214
    CALL 0x4FCE ; ahn8_fs_write.c:3669      CALL fn_fat_set_63
.org 0x6217
    ADJSP +4 ; ahn8_fs_write.c:3670      ADJSP +4
.org 0x6219
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3671      STXI16 [RP3+2],RP0
.org 0x621C
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3672      LDXI16 RP0,[RP3+2]
.org 0x621F
    OR R0,R1 ; ahn8_fs_write.c:3673      OR R0,R1
.org 0x6221
    BEQ +5 ; ahn8_fs_write.c:3674      BEQ L_508
.org 0x6223
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:3676      LDXI16 RP0,[RP3+2]
.org 0x6226
    JR +24 ; ahn8_fs_write.c:3677      JR L_498
.org 0x6228
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3681      LDXI16 RP0,[RP3+0]
.org 0x622B
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3682      MOV16 RP2,RP0
.org 0x622D
    INC16 RP0 ; ahn8_fs_write.c:3683      INC16 RP0
.org 0x622F
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3684      STXI16 [RP3+0],RP0
.org 0x6232
    MOV16 RP0,RP2 ; ahn8_fs_write.c:3685      MOV16 RP0,RP2
.org 0x6234
    JR -66 ; ahn8_fs_write.c:3686      JR L_504
.org 0x6236
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3689      LDI16 RP0,0x0000
.org 0x623A
    JR +4 ; ahn8_fs_write.c:3690      JR L_498
.org 0x623C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3692      LDI16 RP0,0
.org 0x6240
    LDI16 RP1,0x000A ; ahn8_fs_write.c:3694      LDI16 RP1,10
.org 0x6244
    ADD16 RP3,RP1 ; ahn8_fs_write.c:3695      ADD16 RP3,RP1
.org 0x6246
    RET ; ahn8_fs_write.c:3696      RET
.org 0x6247
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:3700      LDI16 RP1,32
.org 0x624B
    SUB16 RP3,RP1 ; ahn8_fs_write.c:3701      SUB16 RP3,RP1
.org 0x624D
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:3702      LDI16 RP1,0xA000
.org 0x6251
    CMP16 RP3,RP1 ; ahn8_fs_write.c:3703      CMP16 RP3,RP1
.org 0x6253
    BHS +3 ; ahn8_fs_write.c:3704      BHS +3
.org 0x6255
    JMP 0x6B09 ; ahn8_fs_write.c:3705      JMP __frame_fault
.org 0x6258
    LDS16 RP0,[SP+8] ; ahn8_fs_write.c:3706      LDS16 RP0,[SP+8]
.org 0x625B
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:3707      STXI16 [RP3+0],RP0
.org 0x625E
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:3708      LDS16 RP0,[SP+6]
.org 0x6261
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:3709      STXI16 [RP3+2],RP0
.org 0x6264
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:3710      LDS16 RP0,[SP+4]
.org 0x6267
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:3711      STXI16 [RP3+4],RP0
.org 0x626A
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:3712      LDS16 RP0,[SP+2]
.org 0x626D
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:3713      STXI16 [RP3+6],RP0
.org 0x6270
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3721      LDI16 RP0,0x0000
.org 0x6274
    STXI16 [RP3+18],RP0 ; ahn8_fs_write.c:3722      STXI16 [RP3+18],RP0
.org 0x6277
    LDI16 RP0,0x0003 ; ahn8_fs_write.c:3725      LDI16 RP0,0x0003
.org 0x627B
    STXI16 [RP3+22],RP0 ; ahn8_fs_write.c:3726      STXI16 [RP3+22],RP0
.org 0x627E
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3728      LDI16 RP0,0x0000
.org 0x6282
    STXI16 [RP3+24],RP0 ; ahn8_fs_write.c:3729      STXI16 [RP3+24],RP0
.org 0x6285
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3733      LDXI16 RP0,[RP3+4]
.org 0x6288
    LDI16 RP1,0x1000 ; ahn8_fs_write.c:3734      LDI16 RP1,0x1000
.org 0x628C
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3735      CMP16 RP0,RP1
.org 0x628E
    BLS +7 ; ahn8_fs_write.c:3736      BLS L_523
.org 0x6290
    LDI16 RP0,0x0104 ; ahn8_fs_write.c:3738      LDI16 RP0,0x0104
.org 0x6294
    JMP 0x69F3 ; ahn8_fs_write.c:3739      JMP L_510
.org 0x6297
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:3742      LDXI16 RP0,[RP3+0]
.org 0x629A
    PUSH16 RP0 ; ahn8_fs_write.c:3743      PUSH16 RP0
.org 0x629C
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:3744      LDI16 RP0,g_newname_1035
.org 0x62A0
    PUSH16 RP0 ; ahn8_fs_write.c:3745      PUSH16 RP0
.org 0x62A2
    CALL 0x578F ; ahn8_fs_write.c:3746      CALL fn_name83_66
.org 0x62A5
    ADJSP +4 ; ahn8_fs_write.c:3747      ADJSP +4
.org 0x62A7
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3748      STXI16 [RP3+8],RP0
.org 0x62AA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3749      LDXI16 RP0,[RP3+8]
.org 0x62AD
    OR R0,R1 ; ahn8_fs_write.c:3750      OR R0,R1
.org 0x62AF
    BEQ +6 ; ahn8_fs_write.c:3751      BEQ L_525
.org 0x62B1
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3753      LDXI16 RP0,[RP3+8]
.org 0x62B4
    JMP 0x69F3 ; ahn8_fs_write.c:3754      JMP L_510
.org 0x62B7
    CALL 0x52E4 ; ahn8_fs_write.c:3757      CALL fn_profile_65
.org 0x62BA
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3758      STXI16 [RP3+8],RP0
.org 0x62BD
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3759      LDXI16 RP0,[RP3+8]
.org 0x62C0
    OR R0,R1 ; ahn8_fs_write.c:3760      OR R0,R1
.org 0x62C2
    BEQ +6 ; ahn8_fs_write.c:3761      BEQ L_527
.org 0x62C4
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3763      LDXI16 RP0,[RP3+8]
.org 0x62C7
    JMP 0x69F3 ; ahn8_fs_write.c:3764      JMP L_510
.org 0x62CA
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:3766      LDI16 RP0,g_newname_1035
.org 0x62CE
    PUSH16 RP0 ; ahn8_fs_write.c:3767      PUSH16 RP0
.org 0x62D0
    CALL 0x5A7A ; ahn8_fs_write.c:3768      CALL fn_find_67
.org 0x62D3
    ADJSP +2 ; ahn8_fs_write.c:3769      ADJSP +2
.org 0x62D5
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3770      STXI16 [RP3+8],RP0
.org 0x62D8
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3771      LDXI16 RP0,[RP3+8]
.org 0x62DB
    OR R0,R1 ; ahn8_fs_write.c:3772      OR R0,R1
.org 0x62DD
    BEQ +6 ; ahn8_fs_write.c:3773      BEQ L_529
.org 0x62DF
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3775      LDXI16 RP0,[RP3+8]
.org 0x62E2
    JMP 0x69F3 ; ahn8_fs_write.c:3776      JMP L_510
.org 0x62E5
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3779      LDI16 RP0,0x0000
.org 0x62E9
    ST16 [0x9073],RP0 ; ahn8_fs_write.c:3780      ST16 [g_oldcount_1142+0],RP0
.org 0x62ED
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3782      LD16 RP0,[g_slot_1048]
.org 0x62F1
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3783      LDI16 RP1,0x0200
.org 0x62F5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3784      CMP16 RP0,RP1
.org 0x62F7
    BEQ +88 ; ahn8_fs_write.c:3785      BEQ L_531
.org 0x62F9
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3788      LDXI16 RP0,[RP3+6]
.org 0x62FC
    LDI16 RP1,0x0001 ; ahn8_fs_write.c:3789      LDI16 RP1,0x0001
.org 0x6300
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3790      CMP16 RP0,RP1
.org 0x6302
    BEQ +7 ; ahn8_fs_write.c:3791      BEQ L_534
.org 0x6304
    LDI16 RP0,0x0108 ; ahn8_fs_write.c:3793      LDI16 RP0,0x0108
.org 0x6308
    JMP 0x69F3 ; ahn8_fs_write.c:3794      JMP L_510
.org 0x630B
    CALL 0x5D76 ; ahn8_fs_write.c:3797      CALL fn_writable_entry_68
.org 0x630E
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3798      STXI16 [RP3+8],RP0
.org 0x6311
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3799      LDXI16 RP0,[RP3+8]
.org 0x6314
    OR R0,R1 ; ahn8_fs_write.c:3800      OR R0,R1
.org 0x6316
    BEQ +6 ; ahn8_fs_write.c:3801      BEQ L_536
.org 0x6318
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3803      LDXI16 RP0,[RP3+8]
.org 0x631B
    JMP 0x69F3 ; ahn8_fs_write.c:3804      JMP L_510
.org 0x631E
    LDI16 RP0,0x1000 ; ahn8_fs_write.c:3806      LDI16 RP0,0x1000
.org 0x6322
    PUSH16 RP0 ; ahn8_fs_write.c:3807      PUSH16 RP0
.org 0x6324
    CALL 0x5F71 ; ahn8_fs_write.c:3808      CALL fn_old_file_70
.org 0x6327
    ADJSP +2 ; ahn8_fs_write.c:3809      ADJSP +2
.org 0x6329
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3810      STXI16 [RP3+8],RP0
.org 0x632C
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3811      LDXI16 RP0,[RP3+8]
.org 0x632F
    OR R0,R1 ; ahn8_fs_write.c:3812      OR R0,R1
.org 0x6331
    BEQ +6 ; ahn8_fs_write.c:3813      BEQ L_538
.org 0x6333
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3815      LDXI16 RP0,[RP3+8]
.org 0x6336
    JMP 0x69F3 ; ahn8_fs_write.c:3816      JMP L_510
.org 0x6339
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:3819      LD16 RP0,[g_slot_1048]
.org 0x633D
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3820      STXI16 [RP3+10],RP0
.org 0x6340
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:3821      LD16 RP0,[g_dir_cluster_1054]
.org 0x6344
    STXI16 [RP3+26],RP0 ; ahn8_fs_write.c:3822      STXI16 [RP3+26],RP0
.org 0x6347
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3823      LDI16 RP0,0x0000
.org 0x634B
    STXI16 [RP3+20],RP0 ; ahn8_fs_write.c:3824      STXI16 [RP3+20],RP0
.org 0x634E
    JMP 0x644F ; ahn8_fs_write.c:3826      JMP L_532
.org 0x6351
    LD16 RP0,[0x9017] ; ahn8_fs_write.c:3829      LD16 RP0,[g_free_slot_1050]
.org 0x6355
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3830      STXI16 [RP3+10],RP0
.org 0x6358
    LD16 RP0,[0x901D] ; ahn8_fs_write.c:3831      LD16 RP0,[g_free_cluster_1056]
.org 0x635C
    STXI16 [RP3+26],RP0 ; ahn8_fs_write.c:3832      STXI16 [RP3+26],RP0
.org 0x635F
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:3834      LDXI16 RP0,[RP3+10]
.org 0x6362
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:3835      LDI16 RP1,0x0200
.org 0x6366
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3836      CMP16 RP0,RP1
.org 0x6368
    BEQ +3 ; ahn8_fs_write.c:3837      BEQ +3
.org 0x636A
    JMP 0x640E ; ahn8_fs_write.c:3838      JMP L_541
.org 0x636D
    LD16 RP0,[0x9021] ; ahn8_fs_write.c:3840      LD16 RP0,[g_dir_count_1060]
.org 0x6371
    LDI16 RP1,0x0008 ; ahn8_fs_write.c:3841      LDI16 RP1,0x0008
.org 0x6375
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3842      CMP16 RP0,RP1
.org 0x6377
    BLO +7 ; ahn8_fs_write.c:3843      BLO L_544
.org 0x6379
    LDI16 RP0,0x0109 ; ahn8_fs_write.c:3845      LDI16 RP0,0x0109
.org 0x637D
    JMP 0x69F3 ; ahn8_fs_write.c:3846      JMP L_510
.org 0x6380
    LD16 RP0,[0x901F] ; ahn8_fs_write.c:3849      LD16 RP0,[g_tail_1058]
.org 0x6384
    OR R0,R1 ; ahn8_fs_write.c:3850      OR R0,R1
.org 0x6386
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3851      LDI16 RP0,0
.org 0x638A
    BNE +2 ; ahn8_fs_write.c:3852      BNE +2
.org 0x638C
    INC16 RP0 ; ahn8_fs_write.c:3853      INC16 RP0
.org 0x638E
    OR R0,R1 ; ahn8_fs_write.c:3854      OR R0,R1
.org 0x6390
    BEQ +7 ; ahn8_fs_write.c:3855      BEQ L_546
.org 0x6392
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3857      LDI16 RP0,0x010A
.org 0x6396
    JMP 0x69F3 ; ahn8_fs_write.c:3858      JMP L_510
.org 0x6399
    LD16 RP0,[0x901F] ; ahn8_fs_write.c:3861      LD16 RP0,[g_tail_1058]
.org 0x639D
    PUSH16 RP0 ; ahn8_fs_write.c:3862      PUSH16 RP0
.org 0x639F
    LDI16 RP0,0x000E ; ahn8_fs_write.c:3863      LDI16 RP0,14
.org 0x63A3
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3864      ADD16 RP0,RP3
.org 0x63A5
    PUSH16 RP0 ; ahn8_fs_write.c:3865      PUSH16 RP0
.org 0x63A7
    CALL 0x4DBE ; ahn8_fs_write.c:3866      CALL fn_fat_get_62
.org 0x63AA
    ADJSP +4 ; ahn8_fs_write.c:3867      ADJSP +4
.org 0x63AC
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3868      STXI16 [RP3+8],RP0
.org 0x63AF
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3869      LDXI16 RP0,[RP3+8]
.org 0x63B2
    OR R0,R1 ; ahn8_fs_write.c:3870      OR R0,R1
.org 0x63B4
    BEQ +6 ; ahn8_fs_write.c:3871      BEQ L_548
.org 0x63B6
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3873      LDXI16 RP0,[RP3+8]
.org 0x63B9
    JMP 0x69F3 ; ahn8_fs_write.c:3874      JMP L_510
.org 0x63BC
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:3876      LDXI16 RP0,[RP3+14]
.org 0x63BF
    LDI16 RP1,0xFFFF ; ahn8_fs_write.c:3877      LDI16 RP1,0xFFFF
.org 0x63C3
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3878      CMP16 RP0,RP1
.org 0x63C5
    BEQ +7 ; ahn8_fs_write.c:3879      BEQ L_550
.org 0x63C7
    LDI16 RP0,0x010A ; ahn8_fs_write.c:3881      LDI16 RP0,0x010A
.org 0x63CB
    JMP 0x69F3 ; ahn8_fs_write.c:3882      JMP L_510
.org 0x63CE
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write.c:3885      LDXI16 RP0,[RP3+22]
.org 0x63D1
    PUSH16 RP0 ; ahn8_fs_write.c:3886      PUSH16 RP0
.org 0x63D3
    LDI16 RP0,0x0018 ; ahn8_fs_write.c:3887      LDI16 RP0,24
.org 0x63D7
    ADD16 RP0,RP3 ; ahn8_fs_write.c:3888      ADD16 RP0,RP3
.org 0x63D9
    PUSH16 RP0 ; ahn8_fs_write.c:3889      PUSH16 RP0
.org 0x63DB
    CALL 0x5DED ; ahn8_fs_write.c:3890      CALL fn_alloc_69
.org 0x63DE
    ADJSP +4 ; ahn8_fs_write.c:3891      ADJSP +4
.org 0x63E0
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3892      STXI16 [RP3+8],RP0
.org 0x63E3
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3893      LDXI16 RP0,[RP3+8]
.org 0x63E6
    OR R0,R1 ; ahn8_fs_write.c:3894      OR R0,R1
.org 0x63E8
    BEQ +6 ; ahn8_fs_write.c:3895      BEQ L_552
.org 0x63EA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3897      LDXI16 RP0,[RP3+8]
.org 0x63ED
    JMP 0x69F3 ; ahn8_fs_write.c:3898      JMP L_510
.org 0x63F0
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:3900      LDXI16 RP0,[RP3+24]
.org 0x63F3
    INC16 RP0 ; ahn8_fs_write.c:3901      INC16 RP0
.org 0x63F5
    STXI16 [RP3+22],RP0 ; ahn8_fs_write.c:3902      STXI16 [RP3+22],RP0
.org 0x63F8
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3904      LDI16 RP0,0x0000
.org 0x63FC
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:3905      STXI16 [RP3+10],RP0
.org 0x63FF
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:3906      LDXI16 RP0,[RP3+24]
.org 0x6402
    STXI16 [RP3+26],RP0 ; ahn8_fs_write.c:3907      STXI16 [RP3+26],RP0
.org 0x6405
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3908      LDI16 RP0,0x0001
.org 0x6409
    STXI16 [RP3+20],RP0 ; ahn8_fs_write.c:3909      STXI16 [RP3+20],RP0
.org 0x640C
    JR +65 ; ahn8_fs_write.c:3911      JR L_542
.org 0x640E
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:3914      LDI16 RP0,0x0460
.org 0x6412
    LDXI16 RP1,[RP3+26] ; ahn8_fs_write.c:3915      LDXI16 RP1,[RP3+26]
.org 0x6415
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3916      ADD16 RP0,RP1
.org 0x6417
    PUSH16 RP0 ; ahn8_fs_write.c:3917      PUSH16 RP0
.org 0x6419
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3918      LDI16 RP0,g_directory_512
.org 0x641D
    PUSH16 RP0 ; ahn8_fs_write.c:3919      PUSH16 RP0
.org 0x641F
    CALL 0x4C09 ; ahn8_fs_write.c:3920      CALL fn_rd_56
.org 0x6422
    ADJSP +4 ; ahn8_fs_write.c:3921      ADJSP +4
.org 0x6424
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3922      STXI16 [RP3+8],RP0
.org 0x6427
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3923      LDXI16 RP0,[RP3+8]
.org 0x642A
    OR R0,R1 ; ahn8_fs_write.c:3924      OR R0,R1
.org 0x642C
    BEQ +6 ; ahn8_fs_write.c:3925      BEQ L_555
.org 0x642E
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3927      LDXI16 RP0,[RP3+8]
.org 0x6431
    JMP 0x69F3 ; ahn8_fs_write.c:3928      JMP L_510
.org 0x6434
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:3930      LDI16 RP0,g_directory_512
.org 0x6438
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:3931      LDXI16 RP1,[RP3+10]
.org 0x643B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3932      ADD16 RP0,RP1
.org 0x643D
    LDX R0,[RP0] ; ahn8_fs_write.c:3933      LDX R0,[RP0]
.org 0x643F
    LDI R1,0x00 ; ahn8_fs_write.c:3934      LDI R1,0
.org 0x6442
    OR R0,R1 ; ahn8_fs_write.c:3935      OR R0,R1
.org 0x6444
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3936      LDI16 RP0,0
.org 0x6448
    BNE +2 ; ahn8_fs_write.c:3937      BNE +2
.org 0x644A
    INC16 RP0 ; ahn8_fs_write.c:3938      INC16 RP0
.org 0x644C
    STXI16 [RP3+20],RP0 ; ahn8_fs_write.c:3939      STXI16 [RP3+20],RP0
.org 0x644F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:3945      LDXI16 RP0,[RP3+6]
.org 0x6452
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:3946      LDI16 RP1,0x0002
.org 0x6456
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3947      CMP16 RP0,RP1
.org 0x6458
    BNE +6 ; ahn8_fs_write.c:3948      BNE L_557
.org 0x645A
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:3950      LDI16 RP0,0x0001
.org 0x645E
    JR +18 ; ahn8_fs_write.c:3951      JR L_558
.org 0x6460
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:3953      LDXI16 RP0,[RP3+4]
.org 0x6463
    LDI16 RP1,0x01FF ; ahn8_fs_write.c:3954      LDI16 RP1,0x01FF
.org 0x6467
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3955      ADD16 RP0,RP1
.org 0x6469
    MOV R0,R1 ; ahn8_fs_write.c:3956      MOV R0,R1
.org 0x646B
    LDI R1,0x00 ; ahn8_fs_write.c:3957      LDI R1,0
.org 0x646E
    SHR R1 ; ahn8_fs_write.c:3958      SHR R1
.org 0x6470
    RCR R0 ; ahn8_fs_write.c:3959      RCR R0
.org 0x6472
    STXI16 [RP3+16],RP0 ; ahn8_fs_write.c:3961      STXI16 [RP3+16],RP0
.org 0x6475
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:3963      LDI16 RP0,0x0000
.org 0x6479
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:3964      STXI16 [RP3+12],RP0
.org 0x647C
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3966      LDXI16 RP0,[RP3+12]
.org 0x647F
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:3967      LDXI16 RP1,[RP3+16]
.org 0x6482
    CMP16 RP0,RP1 ; ahn8_fs_write.c:3968      CMP16 RP0,RP1
.org 0x6484
    BHS +71 ; ahn8_fs_write.c:3969      BHS L_562
.org 0x6486
    LDXI16 RP0,[RP3+22] ; ahn8_fs_write.c:3971      LDXI16 RP0,[RP3+22]
.org 0x6489
    PUSH16 RP0 ; ahn8_fs_write.c:3972      PUSH16 RP0
.org 0x648B
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:3973      LDI16 RP0,g_newchain_1062
.org 0x648F
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:3974      LDXI16 RP1,[RP3+12]
.org 0x6492
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3975      ADD16 RP1,RP1
.org 0x6494
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3976      ADD16 RP0,RP1
.org 0x6496
    PUSH16 RP0 ; ahn8_fs_write.c:3977      PUSH16 RP0
.org 0x6498
    CALL 0x5DED ; ahn8_fs_write.c:3978      CALL fn_alloc_69
.org 0x649B
    ADJSP +4 ; ahn8_fs_write.c:3979      ADJSP +4
.org 0x649D
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:3980      STXI16 [RP3+8],RP0
.org 0x64A0
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3981      LDXI16 RP0,[RP3+8]
.org 0x64A3
    OR R0,R1 ; ahn8_fs_write.c:3982      OR R0,R1
.org 0x64A5
    BEQ +6 ; ahn8_fs_write.c:3983      BEQ L_564
.org 0x64A7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:3985      LDXI16 RP0,[RP3+8]
.org 0x64AA
    JMP 0x69F3 ; ahn8_fs_write.c:3986      JMP L_510
.org 0x64AD
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:3988      LDI16 RP0,g_newchain_1062
.org 0x64B1
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:3989      LDXI16 RP1,[RP3+12]
.org 0x64B4
    ADD16 RP1,RP1 ; ahn8_fs_write.c:3990      ADD16 RP1,RP1
.org 0x64B6
    ADD16 RP0,RP1 ; ahn8_fs_write.c:3991      ADD16 RP0,RP1
.org 0x64B8
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:3992      LDX16 RP0,[RP0]
.org 0x64BA
    INC16 RP0 ; ahn8_fs_write.c:3993      INC16 RP0
.org 0x64BC
    STXI16 [RP3+22],RP0 ; ahn8_fs_write.c:3994      STXI16 [RP3+22],RP0
.org 0x64BF
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:3997      LDXI16 RP0,[RP3+12]
.org 0x64C2
    MOV16 RP2,RP0 ; ahn8_fs_write.c:3998      MOV16 RP2,RP0
.org 0x64C4
    INC16 RP0 ; ahn8_fs_write.c:3999      INC16 RP0
.org 0x64C6
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4000      STXI16 [RP3+12],RP0
.org 0x64C9
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4001      MOV16 RP0,RP2
.org 0x64CB
    JR -81 ; ahn8_fs_write.c:4002      JR L_560
.org 0x64CD
    CALL 0x5101 ; ahn8_fs_write.c:4006      CALL fn_unknown_counts_64
.org 0x64D0
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4007      STXI16 [RP3+8],RP0
.org 0x64D3
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4008      LDXI16 RP0,[RP3+8]
.org 0x64D6
    OR R0,R1 ; ahn8_fs_write.c:4009      OR R0,R1
.org 0x64D8
    BEQ +6 ; ahn8_fs_write.c:4010      BEQ L_566
.org 0x64DA
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4012      LDXI16 RP0,[RP3+8]
.org 0x64DD
    JMP 0x69F3 ; ahn8_fs_write.c:4013      JMP L_510
.org 0x64E0
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4016      LDI16 RP0,0x0000
.org 0x64E4
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4017      STXI16 [RP3+12],RP0
.org 0x64E7
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4019      LDXI16 RP0,[RP3+12]
.org 0x64EA
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:4020      LDXI16 RP1,[RP3+16]
.org 0x64ED
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4021      CMP16 RP0,RP1
.org 0x64EF
    BLO +3 ; ahn8_fs_write.c:4022      BLO +3
.org 0x64F1
    JMP 0x66DC ; ahn8_fs_write.c:4023      JMP L_571
.org 0x64F4
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4025      LDXI16 RP0,[RP3+12]
.org 0x64F7
    MOV R1,R0 ; ahn8_fs_write.c:4026      MOV R1,R0
.org 0x64F9
    LDI R0,0x00 ; ahn8_fs_write.c:4027      LDI R0,0
.org 0x64FC
    SHL R0 ; ahn8_fs_write.c:4028      SHL R0
.org 0x64FE
    RCL R1 ; ahn8_fs_write.c:4029      RCL R1
.org 0x6500
    STXI16 [RP3+28],RP0 ; ahn8_fs_write.c:4030      STXI16 [RP3+28],RP0
.org 0x6503
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:4032      LDXI16 RP0,[RP3+4]
.org 0x6506
    LDXI16 RP1,[RP3+28] ; ahn8_fs_write.c:4033      LDXI16 RP1,[RP3+28]
.org 0x6509
    SUB16 RP0,RP1 ; ahn8_fs_write.c:4034      SUB16 RP0,RP1
.org 0x650B
    STXI16 [RP3+30],RP0 ; ahn8_fs_write.c:4035      STXI16 [RP3+30],RP0
.org 0x650E
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write.c:4037      LDXI16 RP0,[RP3+30]
.org 0x6511
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:4038      LDI16 RP1,0x0200
.org 0x6515
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4039      CMP16 RP0,RP1
.org 0x6517
    BLS +7 ; ahn8_fs_write.c:4040      BLS L_575
.org 0x6519
    LDI16 RP0,0x0200 ; ahn8_fs_write.c:4042      LDI16 RP0,0x0200
.org 0x651D
    STXI16 [RP3+30],RP0 ; ahn8_fs_write.c:4043      STXI16 [RP3+30],RP0
.org 0x6520
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:4046      LDXI16 RP0,[RP3+2]
.org 0x6523
    LDXI16 RP1,[RP3+28] ; ahn8_fs_write.c:4047      LDXI16 RP1,[RP3+28]
.org 0x6526
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4048      ADD16 RP0,RP1
.org 0x6528
    PUSH16 RP0 ; ahn8_fs_write.c:4049      PUSH16 RP0
.org 0x652A
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4050      LDI16 RP0,g_blockbuf_0
.org 0x652E
    PUSH16 RP0 ; ahn8_fs_write.c:4051      PUSH16 RP0
.org 0x6530
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write.c:4052      LDXI16 RP0,[RP3+30]
.org 0x6533
    PUSH16 RP0 ; ahn8_fs_write.c:4053      PUSH16 RP0
.org 0x6535
    CALL 0x72E2 ; ahn8_fs_write.c:4054      CALL c_61686E385F66735F636F7079
.org 0x6538
    ADJSP +6 ; ahn8_fs_write.c:4055      ADJSP +6
.org 0x653A
    LDXI16 RP0,[RP3+30] ; ahn8_fs_write.c:4056      LDXI16 RP0,[RP3+30]
.org 0x653D
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4057      STXI16 [RP3+14],RP0
.org 0x6540
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4059      LDXI16 RP0,[RP3+14]
.org 0x6543
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:4060      LDI16 RP1,0x0200
.org 0x6547
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4061      CMP16 RP0,RP1
.org 0x6549
    BHS +36 ; ahn8_fs_write.c:4062      BHS L_580
.org 0x654B
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4064      LDI16 RP0,g_blockbuf_0
.org 0x654F
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write.c:4065      LDXI16 RP1,[RP3+14]
.org 0x6552
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4066      ADD16 RP0,RP1
.org 0x6554
    PUSH16 RP0 ; ahn8_fs_write.c:4067      PUSH16 RP0
.org 0x6556
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4068      LDI16 RP0,0x0000
.org 0x655A
    LDI R1,0x00 ; ahn8_fs_write.c:4069      LDI R1,0
.org 0x655D
    POP16 RP1 ; ahn8_fs_write.c:4070      POP16 RP1
.org 0x655F
    STX [RP1],R0 ; ahn8_fs_write.c:4071      STX [RP1],R0
.org 0x6561
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4073      LDXI16 RP0,[RP3+14]
.org 0x6564
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4074      MOV16 RP2,RP0
.org 0x6566
    INC16 RP0 ; ahn8_fs_write.c:4075      INC16 RP0
.org 0x6568
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4076      STXI16 [RP3+14],RP0
.org 0x656B
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4077      MOV16 RP0,RP2
.org 0x656D
    JR -47 ; ahn8_fs_write.c:4078      JR L_578
.org 0x656F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4082      LDXI16 RP0,[RP3+6]
.org 0x6572
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:4083      LDI16 RP1,0x0002
.org 0x6576
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4084      CMP16 RP0,RP1
.org 0x6578
    BEQ +3 ; ahn8_fs_write.c:4085      BEQ +3
.org 0x657A
    JMP 0x6697 ; ahn8_fs_write.c:4086      JMP L_581
.org 0x657D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4088      LDI16 RP0,0x0000
.org 0x6581
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4089      STXI16 [RP3+14],RP0
.org 0x6584
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4091      LDXI16 RP0,[RP3+14]
.org 0x6587
    LDI16 RP1,0x0016 ; ahn8_fs_write.c:4092      LDI16 RP1,0x0016
.org 0x658B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4093      CMP16 RP0,RP1
.org 0x658D
    BHS +89 ; ahn8_fs_write.c:4094      BHS L_587
.org 0x658F
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4096      LDXI16 RP0,[RP3+14]
.org 0x6592
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4097      LDI16 RP1,0x000B
.org 0x6596
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4098      CMP16 RP0,RP1
.org 0x6598
    BHS +24 ; ahn8_fs_write.c:4099      BHS L_589
.org 0x659A
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4101      LDI16 RP0,g_blockbuf_0
.org 0x659E
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write.c:4102      LDXI16 RP1,[RP3+14]
.org 0x65A1
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4103      ADD16 RP0,RP1
.org 0x65A3
    PUSH16 RP0 ; ahn8_fs_write.c:4104      PUSH16 RP0
.org 0x65A5
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4105      LDI16 RP0,0x0020
.org 0x65A9
    LDI R1,0x00 ; ahn8_fs_write.c:4106      LDI R1,0
.org 0x65AC
    POP16 RP1 ; ahn8_fs_write.c:4107      POP16 RP1
.org 0x65AE
    STX [RP1],R0 ; ahn8_fs_write.c:4108      STX [RP1],R0
.org 0x65B0
    JR +40 ; ahn8_fs_write.c:4109      JR L_590
.org 0x65B2
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4111      LDI16 RP0,g_blockbuf_0
.org 0x65B6
    PUSH16 RP0 ; ahn8_fs_write.c:4112      PUSH16 RP0
.org 0x65B8
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4113      LDI16 RP0,0x0020
.org 0x65BC
    LDXI16 RP1,[RP3+14] ; ahn8_fs_write.c:4114      LDXI16 RP1,[RP3+14]
.org 0x65BF
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4115      ADD16 RP0,RP1
.org 0x65C1
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4116      LDI16 RP1,0x000B
.org 0x65C5
    SUB16 RP0,RP1 ; ahn8_fs_write.c:4117      SUB16 RP0,RP1
.org 0x65C7
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4118      MOV16 RP1,RP0
.org 0x65C9
    POP16 RP0 ; ahn8_fs_write.c:4119      POP16 RP0
.org 0x65CB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4120      ADD16 RP0,RP1
.org 0x65CD
    PUSH16 RP0 ; ahn8_fs_write.c:4121      PUSH16 RP0
.org 0x65CF
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4122      LDI16 RP0,0x0020
.org 0x65D3
    LDI R1,0x00 ; ahn8_fs_write.c:4123      LDI R1,0
.org 0x65D6
    POP16 RP1 ; ahn8_fs_write.c:4124      POP16 RP1
.org 0x65D8
    STX [RP1],R0 ; ahn8_fs_write.c:4125      STX [RP1],R0
.org 0x65DA
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4129      LDXI16 RP0,[RP3+14]
.org 0x65DD
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4130      MOV16 RP2,RP0
.org 0x65DF
    INC16 RP0 ; ahn8_fs_write.c:4131      INC16 RP0
.org 0x65E1
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4132      STXI16 [RP3+14],RP0
.org 0x65E4
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4133      MOV16 RP0,RP2
.org 0x65E6
    JR -100 ; ahn8_fs_write.c:4134      JR L_585
.org 0x65E8
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4138      LDI16 RP0,g_blockbuf_0
.org 0x65EC
    PUSH16 RP0 ; ahn8_fs_write.c:4139      PUSH16 RP0
.org 0x65EE
    LDI16 RP0,0x002E ; ahn8_fs_write.c:4140      LDI16 RP0,0x002E
.org 0x65F2
    LDI R1,0x00 ; ahn8_fs_write.c:4141      LDI R1,0
.org 0x65F5
    POP16 RP1 ; ahn8_fs_write.c:4142      POP16 RP1
.org 0x65F7
    STX [RP1],R0 ; ahn8_fs_write.c:4143      STX [RP1],R0
.org 0x65F9
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4144      LDI16 RP0,g_blockbuf_0
.org 0x65FD
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4145      LDI16 RP1,0x0020
.org 0x6601
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4146      ADD16 RP0,RP1
.org 0x6603
    PUSH16 RP0 ; ahn8_fs_write.c:4147      PUSH16 RP0
.org 0x6605
    LDI16 RP0,0x002E ; ahn8_fs_write.c:4148      LDI16 RP0,0x002E
.org 0x6609
    LDI R1,0x00 ; ahn8_fs_write.c:4149      LDI R1,0
.org 0x660C
    POP16 RP1 ; ahn8_fs_write.c:4150      POP16 RP1
.org 0x660E
    STX [RP1],R0 ; ahn8_fs_write.c:4151      STX [RP1],R0
.org 0x6610
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4152      LDI16 RP0,g_blockbuf_0
.org 0x6614
    LDI16 RP1,0x0021 ; ahn8_fs_write.c:4153      LDI16 RP1,0x0021
.org 0x6618
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4154      ADD16 RP0,RP1
.org 0x661A
    PUSH16 RP0 ; ahn8_fs_write.c:4155      PUSH16 RP0
.org 0x661C
    LDI16 RP0,0x002E ; ahn8_fs_write.c:4156      LDI16 RP0,0x002E
.org 0x6620
    LDI R1,0x00 ; ahn8_fs_write.c:4157      LDI R1,0
.org 0x6623
    POP16 RP1 ; ahn8_fs_write.c:4158      POP16 RP1
.org 0x6625
    STX [RP1],R0 ; ahn8_fs_write.c:4159      STX [RP1],R0
.org 0x6627
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4161      LDI16 RP0,g_blockbuf_0
.org 0x662B
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4162      LDI16 RP1,0x000B
.org 0x662F
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4163      ADD16 RP0,RP1
.org 0x6631
    PUSH16 RP0 ; ahn8_fs_write.c:4164      PUSH16 RP0
.org 0x6633
    LDI16 RP0,0x0010 ; ahn8_fs_write.c:4165      LDI16 RP0,0x0010
.org 0x6637
    LDI R1,0x00 ; ahn8_fs_write.c:4166      LDI R1,0
.org 0x663A
    POP16 RP1 ; ahn8_fs_write.c:4167      POP16 RP1
.org 0x663C
    STX [RP1],R0 ; ahn8_fs_write.c:4168      STX [RP1],R0
.org 0x663E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4169      LDI16 RP0,g_blockbuf_0
.org 0x6642
    LDI16 RP1,0x002B ; ahn8_fs_write.c:4170      LDI16 RP1,0x002B
.org 0x6646
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4171      ADD16 RP0,RP1
.org 0x6648
    PUSH16 RP0 ; ahn8_fs_write.c:4172      PUSH16 RP0
.org 0x664A
    LDI16 RP0,0x0010 ; ahn8_fs_write.c:4173      LDI16 RP0,0x0010
.org 0x664E
    LDI R1,0x00 ; ahn8_fs_write.c:4174      LDI R1,0
.org 0x6651
    POP16 RP1 ; ahn8_fs_write.c:4175      POP16 RP1
.org 0x6653
    STX [RP1],R0 ; ahn8_fs_write.c:4176      STX [RP1],R0
.org 0x6655
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4178      LDI16 RP0,g_blockbuf_0
.org 0x6659
    PUSH16 RP0 ; ahn8_fs_write.c:4179      PUSH16 RP0
.org 0x665B
    LDI16 RP0,0x001A ; ahn8_fs_write.c:4180      LDI16 RP0,0x001A
.org 0x665F
    PUSH16 RP0 ; ahn8_fs_write.c:4181      PUSH16 RP0
.org 0x6661
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4182      LDI16 RP0,g_newchain_1062
.org 0x6665
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4183      LDX16 RP0,[RP0]
.org 0x6667
    PUSH16 RP0 ; ahn8_fs_write.c:4184      PUSH16 RP0
.org 0x6669
    CALL 0x4CE2 ; ahn8_fs_write.c:4185      CALL fn_sw_59
.org 0x666C
    ADJSP +6 ; ahn8_fs_write.c:4186      ADJSP +6
.org 0x666E
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4187      LDI16 RP0,g_blockbuf_0
.org 0x6672
    PUSH16 RP0 ; ahn8_fs_write.c:4188      PUSH16 RP0
.org 0x6674
    LDI16 RP0,0x003A ; ahn8_fs_write.c:4189      LDI16 RP0,0x003A
.org 0x6678
    PUSH16 RP0 ; ahn8_fs_write.c:4190      PUSH16 RP0
.org 0x667A
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:4191      LD16 RP0,[g_parent_1046]
.org 0x667E
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:4192      LDI16 RP1,0x0002
.org 0x6682
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4193      CMP16 RP0,RP1
.org 0x6684
    BNE +6 ; ahn8_fs_write.c:4194      BNE L_591
.org 0x6686
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4196      LDI16 RP0,0x0000
.org 0x668A
    JR +4 ; ahn8_fs_write.c:4197      JR L_592
.org 0x668C
    LD16 RP0,[0x9013] ; ahn8_fs_write.c:4199      LD16 RP0,[g_parent_1046]
.org 0x6690
    PUSH16 RP0 ; ahn8_fs_write.c:4201      PUSH16 RP0
.org 0x6692
    CALL 0x4CE2 ; ahn8_fs_write.c:4202      CALL fn_sw_59
.org 0x6695
    ADJSP +6 ; ahn8_fs_write.c:4203      ADJSP +6
.org 0x6697
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4207      LDI16 RP0,0x0460
.org 0x669B
    PUSH16 RP0 ; ahn8_fs_write.c:4208      PUSH16 RP0
.org 0x669D
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4209      LDI16 RP0,g_newchain_1062
.org 0x66A1
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4210      LDXI16 RP1,[RP3+12]
.org 0x66A4
    ADD16 RP1,RP1 ; ahn8_fs_write.c:4211      ADD16 RP1,RP1
.org 0x66A6
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4212      ADD16 RP0,RP1
.org 0x66A8
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4213      LDX16 RP0,[RP0]
.org 0x66AA
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4214      MOV16 RP1,RP0
.org 0x66AC
    POP16 RP0 ; ahn8_fs_write.c:4215      POP16 RP0
.org 0x66AE
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4216      ADD16 RP0,RP1
.org 0x66B0
    PUSH16 RP0 ; ahn8_fs_write.c:4217      PUSH16 RP0
.org 0x66B2
    LDI16 RP0,0x8BFD ; ahn8_fs_write.c:4218      LDI16 RP0,g_blockbuf_0
.org 0x66B6
    PUSH16 RP0 ; ahn8_fs_write.c:4219      PUSH16 RP0
.org 0x66B8
    CALL 0x4C48 ; ahn8_fs_write.c:4220      CALL fn_wr_57
.org 0x66BB
    ADJSP +4 ; ahn8_fs_write.c:4221      ADJSP +4
.org 0x66BD
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4222      STXI16 [RP3+8],RP0
.org 0x66C0
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4223      LDXI16 RP0,[RP3+8]
.org 0x66C3
    OR R0,R1 ; ahn8_fs_write.c:4224      OR R0,R1
.org 0x66C5
    BEQ +6 ; ahn8_fs_write.c:4225      BEQ L_593
.org 0x66C7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4227      LDXI16 RP0,[RP3+8]
.org 0x66CA
    JMP 0x69F3 ; ahn8_fs_write.c:4228      JMP L_510
.org 0x66CD
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4233      LDXI16 RP0,[RP3+12]
.org 0x66D0
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4234      MOV16 RP2,RP0
.org 0x66D2
    INC16 RP0 ; ahn8_fs_write.c:4235      INC16 RP0
.org 0x66D4
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4236      STXI16 [RP3+12],RP0
.org 0x66D7
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4237      MOV16 RP0,RP2
.org 0x66D9
    JMP 0x64E7 ; ahn8_fs_write.c:4238      JMP L_569
.org 0x66DC
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4242      LDI16 RP0,0x0000
.org 0x66E0
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4243      STXI16 [RP3+12],RP0
.org 0x66E3
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4245      LDXI16 RP0,[RP3+12]
.org 0x66E6
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:4246      LDXI16 RP1,[RP3+16]
.org 0x66E9
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4247      CMP16 RP0,RP1
.org 0x66EB
    BHS +97 ; ahn8_fs_write.c:4248      BHS L_598
.org 0x66ED
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4251      LDXI16 RP0,[RP3+12]
.org 0x66F0
    INC16 RP0 ; ahn8_fs_write.c:4252      INC16 RP0
.org 0x66F2
    LDXI16 RP1,[RP3+16] ; ahn8_fs_write.c:4253      LDXI16 RP1,[RP3+16]
.org 0x66F5
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4254      CMP16 RP0,RP1
.org 0x66F7
    BNE +6 ; ahn8_fs_write.c:4255      BNE L_600
.org 0x66F9
    LDI16 RP0,0xFFFF ; ahn8_fs_write.c:4257      LDI16 RP0,0xFFFF
.org 0x66FD
    JR +21 ; ahn8_fs_write.c:4258      JR L_601
.org 0x66FF
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4260      LDI16 RP0,g_newchain_1062
.org 0x6703
    PUSH16 RP0 ; ahn8_fs_write.c:4261      PUSH16 RP0
.org 0x6705
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4262      LDXI16 RP0,[RP3+12]
.org 0x6708
    INC16 RP0 ; ahn8_fs_write.c:4263      INC16 RP0
.org 0x670A
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4264      MOV16 RP1,RP0
.org 0x670C
    POP16 RP0 ; ahn8_fs_write.c:4265      POP16 RP0
.org 0x670E
    ADD16 RP1,RP1 ; ahn8_fs_write.c:4266      ADD16 RP1,RP1
.org 0x6710
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4267      ADD16 RP0,RP1
.org 0x6712
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4268      LDX16 RP0,[RP0]
.org 0x6714
    STXI16 [RP3+14],RP0 ; ahn8_fs_write.c:4270      STXI16 [RP3+14],RP0
.org 0x6717
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4271      LDI16 RP0,g_newchain_1062
.org 0x671B
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4272      LDXI16 RP1,[RP3+12]
.org 0x671E
    ADD16 RP1,RP1 ; ahn8_fs_write.c:4273      ADD16 RP1,RP1
.org 0x6720
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4274      ADD16 RP0,RP1
.org 0x6722
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4275      LDX16 RP0,[RP0]
.org 0x6724
    PUSH16 RP0 ; ahn8_fs_write.c:4276      PUSH16 RP0
.org 0x6726
    LDXI16 RP0,[RP3+14] ; ahn8_fs_write.c:4277      LDXI16 RP0,[RP3+14]
.org 0x6729
    PUSH16 RP0 ; ahn8_fs_write.c:4278      PUSH16 RP0
.org 0x672B
    CALL 0x4FCE ; ahn8_fs_write.c:4279      CALL fn_fat_set_63
.org 0x672E
    ADJSP +4 ; ahn8_fs_write.c:4280      ADJSP +4
.org 0x6730
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4281      STXI16 [RP3+8],RP0
.org 0x6733
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4282      LDXI16 RP0,[RP3+8]
.org 0x6736
    OR R0,R1 ; ahn8_fs_write.c:4283      OR R0,R1
.org 0x6738
    BEQ +6 ; ahn8_fs_write.c:4284      BEQ L_602
.org 0x673A
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4286      LDXI16 RP0,[RP3+8]
.org 0x673D
    JMP 0x69F3 ; ahn8_fs_write.c:4287      JMP L_510
.org 0x6740
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4292      LDXI16 RP0,[RP3+12]
.org 0x6743
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4293      MOV16 RP2,RP0
.org 0x6745
    INC16 RP0 ; ahn8_fs_write.c:4294      INC16 RP0
.org 0x6747
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4295      STXI16 [RP3+12],RP0
.org 0x674A
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4296      MOV16 RP0,RP2
.org 0x674C
    JR -107 ; ahn8_fs_write.c:4297      JR L_596
.org 0x674E
    LDXI16 RP0,[RP3+16] ; ahn8_fs_write.c:4301      LDXI16 RP0,[RP3+16]
.org 0x6751
    OR R0,R1 ; ahn8_fs_write.c:4302      OR R0,R1
.org 0x6753
    BEQ +9 ; ahn8_fs_write.c:4303      BEQ L_604
.org 0x6755
    LDI16 RP0,0x9023 ; ahn8_fs_write.c:4305      LDI16 RP0,g_newchain_1062
.org 0x6759
    LDX16 RP0,[RP0] ; ahn8_fs_write.c:4306      LDX16 RP0,[RP0]
.org 0x675B
    STXI16 [RP3+18],RP0 ; ahn8_fs_write.c:4307      STXI16 [RP3+18],RP0
.org 0x675E
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:4310      LDXI16 RP0,[RP3+24]
.org 0x6761
    OR R0,R1 ; ahn8_fs_write.c:4311      OR R0,R1
.org 0x6763
    BNE +3 ; ahn8_fs_write.c:4312      BNE +3
.org 0x6765
    JMP 0x6806 ; ahn8_fs_write.c:4313      JMP L_606
.org 0x6768
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4315      LDI16 RP0,0x0000
.org 0x676C
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4316      STXI16 [RP3+12],RP0
.org 0x676F
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4318      LDXI16 RP0,[RP3+12]
.org 0x6772
    LDI16 RP1,0x0200 ; ahn8_fs_write.c:4319      LDI16 RP1,0x0200
.org 0x6776
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4320      CMP16 RP0,RP1
.org 0x6778
    BHS +36 ; ahn8_fs_write.c:4321      BHS L_612
.org 0x677A
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4323      LDI16 RP0,g_directory_512
.org 0x677E
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4324      LDXI16 RP1,[RP3+12]
.org 0x6781
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4325      ADD16 RP0,RP1
.org 0x6783
    PUSH16 RP0 ; ahn8_fs_write.c:4326      PUSH16 RP0
.org 0x6785
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4327      LDI16 RP0,0x0000
.org 0x6789
    LDI R1,0x00 ; ahn8_fs_write.c:4328      LDI R1,0
.org 0x678C
    POP16 RP1 ; ahn8_fs_write.c:4329      POP16 RP1
.org 0x678E
    STX [RP1],R0 ; ahn8_fs_write.c:4330      STX [RP1],R0
.org 0x6790
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4332      LDXI16 RP0,[RP3+12]
.org 0x6793
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4333      MOV16 RP2,RP0
.org 0x6795
    INC16 RP0 ; ahn8_fs_write.c:4334      INC16 RP0
.org 0x6797
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4335      STXI16 [RP3+12],RP0
.org 0x679A
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4336      MOV16 RP0,RP2
.org 0x679C
    JR -47 ; ahn8_fs_write.c:4337      JR L_610
.org 0x679E
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4341      LDI16 RP0,0x0460
.org 0x67A2
    LDXI16 RP1,[RP3+24] ; ahn8_fs_write.c:4342      LDXI16 RP1,[RP3+24]
.org 0x67A5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4343      ADD16 RP0,RP1
.org 0x67A7
    PUSH16 RP0 ; ahn8_fs_write.c:4344      PUSH16 RP0
.org 0x67A9
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4345      LDI16 RP0,g_directory_512
.org 0x67AD
    PUSH16 RP0 ; ahn8_fs_write.c:4346      PUSH16 RP0
.org 0x67AF
    CALL 0x4C48 ; ahn8_fs_write.c:4347      CALL fn_wr_57
.org 0x67B2
    ADJSP +4 ; ahn8_fs_write.c:4348      ADJSP +4
.org 0x67B4
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4349      STXI16 [RP3+8],RP0
.org 0x67B7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4350      LDXI16 RP0,[RP3+8]
.org 0x67BA
    OR R0,R1 ; ahn8_fs_write.c:4351      OR R0,R1
.org 0x67BC
    BEQ +6 ; ahn8_fs_write.c:4352      BEQ L_613
.org 0x67BE
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4354      LDXI16 RP0,[RP3+8]
.org 0x67C1
    JMP 0x69F3 ; ahn8_fs_write.c:4355      JMP L_510
.org 0x67C4
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:4358      LDXI16 RP0,[RP3+24]
.org 0x67C7
    PUSH16 RP0 ; ahn8_fs_write.c:4359      PUSH16 RP0
.org 0x67C9
    LDI16 RP0,0xFFFF ; ahn8_fs_write.c:4360      LDI16 RP0,0xFFFF
.org 0x67CD
    PUSH16 RP0 ; ahn8_fs_write.c:4361      PUSH16 RP0
.org 0x67CF
    CALL 0x4FCE ; ahn8_fs_write.c:4362      CALL fn_fat_set_63
.org 0x67D2
    ADJSP +4 ; ahn8_fs_write.c:4363      ADJSP +4
.org 0x67D4
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4364      STXI16 [RP3+8],RP0
.org 0x67D7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4365      LDXI16 RP0,[RP3+8]
.org 0x67DA
    OR R0,R1 ; ahn8_fs_write.c:4366      OR R0,R1
.org 0x67DC
    BEQ +6 ; ahn8_fs_write.c:4367      BEQ L_615
.org 0x67DE
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4369      LDXI16 RP0,[RP3+8]
.org 0x67E1
    JMP 0x69F3 ; ahn8_fs_write.c:4370      JMP L_510
.org 0x67E4
    LD16 RP0,[0x901F] ; ahn8_fs_write.c:4373      LD16 RP0,[g_tail_1058]
.org 0x67E8
    PUSH16 RP0 ; ahn8_fs_write.c:4374      PUSH16 RP0
.org 0x67EA
    LDXI16 RP0,[RP3+24] ; ahn8_fs_write.c:4375      LDXI16 RP0,[RP3+24]
.org 0x67ED
    PUSH16 RP0 ; ahn8_fs_write.c:4376      PUSH16 RP0
.org 0x67EF
    CALL 0x4FCE ; ahn8_fs_write.c:4377      CALL fn_fat_set_63
.org 0x67F2
    ADJSP +4 ; ahn8_fs_write.c:4378      ADJSP +4
.org 0x67F4
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4379      STXI16 [RP3+8],RP0
.org 0x67F7
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4380      LDXI16 RP0,[RP3+8]
.org 0x67FA
    OR R0,R1 ; ahn8_fs_write.c:4381      OR R0,R1
.org 0x67FC
    BEQ +6 ; ahn8_fs_write.c:4382      BEQ L_617
.org 0x67FE
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4384      LDXI16 RP0,[RP3+8]
.org 0x6801
    JMP 0x69F3 ; ahn8_fs_write.c:4385      JMP L_510
.org 0x6804
    JR +38 ; ahn8_fs_write.c:4388      JR L_607
.org 0x6806
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4391      LDI16 RP0,0x0460
.org 0x680A
    LDXI16 RP1,[RP3+26] ; ahn8_fs_write.c:4392      LDXI16 RP1,[RP3+26]
.org 0x680D
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4393      ADD16 RP0,RP1
.org 0x680F
    PUSH16 RP0 ; ahn8_fs_write.c:4394      PUSH16 RP0
.org 0x6811
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4395      LDI16 RP0,g_directory_512
.org 0x6815
    PUSH16 RP0 ; ahn8_fs_write.c:4396      PUSH16 RP0
.org 0x6817
    CALL 0x4C09 ; ahn8_fs_write.c:4397      CALL fn_rd_56
.org 0x681A
    ADJSP +4 ; ahn8_fs_write.c:4398      ADJSP +4
.org 0x681C
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4399      STXI16 [RP3+8],RP0
.org 0x681F
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4400      LDXI16 RP0,[RP3+8]
.org 0x6822
    OR R0,R1 ; ahn8_fs_write.c:4401      OR R0,R1
.org 0x6824
    BEQ +6 ; ahn8_fs_write.c:4402      BEQ L_620
.org 0x6826
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4404      LDXI16 RP0,[RP3+8]
.org 0x6829
    JMP 0x69F3 ; ahn8_fs_write.c:4405      JMP L_510
.org 0x682C
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4410      LDI16 RP0,0x0000
.org 0x6830
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4411      STXI16 [RP3+12],RP0
.org 0x6833
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4413      LDXI16 RP0,[RP3+12]
.org 0x6836
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4414      LDI16 RP1,0x0020
.org 0x683A
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4415      CMP16 RP0,RP1
.org 0x683C
    BHS +47 ; ahn8_fs_write.c:4416      BHS L_625
.org 0x683E
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4418      LDI16 RP0,g_directory_512
.org 0x6842
    PUSH16 RP0 ; ahn8_fs_write.c:4419      PUSH16 RP0
.org 0x6844
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4420      LDXI16 RP0,[RP3+10]
.org 0x6847
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4421      LDXI16 RP1,[RP3+12]
.org 0x684A
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4422      ADD16 RP0,RP1
.org 0x684C
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4423      MOV16 RP1,RP0
.org 0x684E
    POP16 RP0 ; ahn8_fs_write.c:4424      POP16 RP0
.org 0x6850
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4425      ADD16 RP0,RP1
.org 0x6852
    PUSH16 RP0 ; ahn8_fs_write.c:4426      PUSH16 RP0
.org 0x6854
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4427      LDI16 RP0,0x0000
.org 0x6858
    LDI R1,0x00 ; ahn8_fs_write.c:4428      LDI R1,0
.org 0x685B
    POP16 RP1 ; ahn8_fs_write.c:4429      POP16 RP1
.org 0x685D
    STX [RP1],R0 ; ahn8_fs_write.c:4430      STX [RP1],R0
.org 0x685F
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4432      LDXI16 RP0,[RP3+12]
.org 0x6862
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4433      MOV16 RP2,RP0
.org 0x6864
    INC16 RP0 ; ahn8_fs_write.c:4434      INC16 RP0
.org 0x6866
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4435      STXI16 [RP3+12],RP0
.org 0x6869
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4436      MOV16 RP0,RP2
.org 0x686B
    JR -58 ; ahn8_fs_write.c:4437      JR L_623
.org 0x686D
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4441      LDI16 RP0,0x0000
.org 0x6871
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4442      STXI16 [RP3+12],RP0
.org 0x6874
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4444      LDXI16 RP0,[RP3+12]
.org 0x6877
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4445      LDI16 RP1,0x000B
.org 0x687B
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4446      CMP16 RP0,RP1
.org 0x687D
    BHS +57 ; ahn8_fs_write.c:4447      BHS L_629
.org 0x687F
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4449      LDI16 RP0,g_directory_512
.org 0x6883
    PUSH16 RP0 ; ahn8_fs_write.c:4450      PUSH16 RP0
.org 0x6885
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4451      LDXI16 RP0,[RP3+10]
.org 0x6888
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4452      LDXI16 RP1,[RP3+12]
.org 0x688B
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4453      ADD16 RP0,RP1
.org 0x688D
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4454      MOV16 RP1,RP0
.org 0x688F
    POP16 RP0 ; ahn8_fs_write.c:4455      POP16 RP0
.org 0x6891
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4456      ADD16 RP0,RP1
.org 0x6893
    PUSH16 RP0 ; ahn8_fs_write.c:4457      PUSH16 RP0
.org 0x6895
    LDI16 RP0,0x9008 ; ahn8_fs_write.c:4458      LDI16 RP0,g_newname_1035
.org 0x6899
    LDXI16 RP1,[RP3+12] ; ahn8_fs_write.c:4459      LDXI16 RP1,[RP3+12]
.org 0x689C
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4460      ADD16 RP0,RP1
.org 0x689E
    LDX R0,[RP0] ; ahn8_fs_write.c:4461      LDX R0,[RP0]
.org 0x68A0
    LDI R1,0x00 ; ahn8_fs_write.c:4462      LDI R1,0
.org 0x68A3
    LDI R1,0x00 ; ahn8_fs_write.c:4463      LDI R1,0
.org 0x68A6
    POP16 RP1 ; ahn8_fs_write.c:4464      POP16 RP1
.org 0x68A8
    STX [RP1],R0 ; ahn8_fs_write.c:4465      STX [RP1],R0
.org 0x68AA
    LDXI16 RP0,[RP3+12] ; ahn8_fs_write.c:4467      LDXI16 RP0,[RP3+12]
.org 0x68AD
    MOV16 RP2,RP0 ; ahn8_fs_write.c:4468      MOV16 RP2,RP0
.org 0x68AF
    INC16 RP0 ; ahn8_fs_write.c:4469      INC16 RP0
.org 0x68B1
    STXI16 [RP3+12],RP0 ; ahn8_fs_write.c:4470      STXI16 [RP3+12],RP0
.org 0x68B4
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4471      MOV16 RP0,RP2
.org 0x68B6
    JR -68 ; ahn8_fs_write.c:4472      JR L_627
.org 0x68B8
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4476      LDI16 RP0,g_directory_512
.org 0x68BC
    PUSH16 RP0 ; ahn8_fs_write.c:4477      PUSH16 RP0
.org 0x68BE
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4478      LDXI16 RP0,[RP3+10]
.org 0x68C1
    LDI16 RP1,0x000B ; ahn8_fs_write.c:4479      LDI16 RP1,0x000B
.org 0x68C5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4480      ADD16 RP0,RP1
.org 0x68C7
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4481      MOV16 RP1,RP0
.org 0x68C9
    POP16 RP0 ; ahn8_fs_write.c:4482      POP16 RP0
.org 0x68CB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4483      ADD16 RP0,RP1
.org 0x68CD
    PUSH16 RP0 ; ahn8_fs_write.c:4484      PUSH16 RP0
.org 0x68CF
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4485      LDXI16 RP0,[RP3+6]
.org 0x68D2
    LDI16 RP1,0x0002 ; ahn8_fs_write.c:4486      LDI16 RP1,0x0002
.org 0x68D6
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4487      CMP16 RP0,RP1
.org 0x68D8
    BNE +6 ; ahn8_fs_write.c:4488      BNE L_630
.org 0x68DA
    LDI16 RP0,0x0010 ; ahn8_fs_write.c:4490      LDI16 RP0,0x0010
.org 0x68DE
    JR +4 ; ahn8_fs_write.c:4491      JR L_631
.org 0x68E0
    LDI16 RP0,0x0020 ; ahn8_fs_write.c:4493      LDI16 RP0,0x0020
.org 0x68E4
    LDI R1,0x00 ; ahn8_fs_write.c:4495      LDI R1,0
.org 0x68E7
    POP16 RP1 ; ahn8_fs_write.c:4496      POP16 RP1
.org 0x68E9
    STX [RP1],R0 ; ahn8_fs_write.c:4497      STX [RP1],R0
.org 0x68EB
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4499      LDI16 RP0,g_directory_512
.org 0x68EF
    PUSH16 RP0 ; ahn8_fs_write.c:4500      PUSH16 RP0
.org 0x68F1
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4501      LDXI16 RP0,[RP3+10]
.org 0x68F4
    LDI16 RP1,0x0010 ; ahn8_fs_write.c:4502      LDI16 RP1,0x0010
.org 0x68F8
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4503      ADD16 RP0,RP1
.org 0x68FA
    PUSH16 RP0 ; ahn8_fs_write.c:4504      PUSH16 RP0
.org 0x68FC
    LDI16 RP0,0x5D91 ; ahn8_fs_write.c:4505      LDI16 RP0,0x5D91
.org 0x6900
    PUSH16 RP0 ; ahn8_fs_write.c:4506      PUSH16 RP0
.org 0x6902
    CALL 0x4CE2 ; ahn8_fs_write.c:4507      CALL fn_sw_59
.org 0x6905
    ADJSP +6 ; ahn8_fs_write.c:4508      ADJSP +6
.org 0x6907
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4509      LDI16 RP0,g_directory_512
.org 0x690B
    PUSH16 RP0 ; ahn8_fs_write.c:4510      PUSH16 RP0
.org 0x690D
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4511      LDXI16 RP0,[RP3+10]
.org 0x6910
    LDI16 RP1,0x0012 ; ahn8_fs_write.c:4512      LDI16 RP1,0x0012
.org 0x6914
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4513      ADD16 RP0,RP1
.org 0x6916
    PUSH16 RP0 ; ahn8_fs_write.c:4514      PUSH16 RP0
.org 0x6918
    LDI16 RP0,0x5D91 ; ahn8_fs_write.c:4515      LDI16 RP0,0x5D91
.org 0x691C
    PUSH16 RP0 ; ahn8_fs_write.c:4516      PUSH16 RP0
.org 0x691E
    CALL 0x4CE2 ; ahn8_fs_write.c:4517      CALL fn_sw_59
.org 0x6921
    ADJSP +6 ; ahn8_fs_write.c:4518      ADJSP +6
.org 0x6923
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4519      LDI16 RP0,g_directory_512
.org 0x6927
    PUSH16 RP0 ; ahn8_fs_write.c:4520      PUSH16 RP0
.org 0x6929
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4521      LDXI16 RP0,[RP3+10]
.org 0x692C
    LDI16 RP1,0x0018 ; ahn8_fs_write.c:4522      LDI16 RP1,0x0018
.org 0x6930
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4523      ADD16 RP0,RP1
.org 0x6932
    PUSH16 RP0 ; ahn8_fs_write.c:4524      PUSH16 RP0
.org 0x6934
    LDI16 RP0,0x5D91 ; ahn8_fs_write.c:4525      LDI16 RP0,0x5D91
.org 0x6938
    PUSH16 RP0 ; ahn8_fs_write.c:4526      PUSH16 RP0
.org 0x693A
    CALL 0x4CE2 ; ahn8_fs_write.c:4527      CALL fn_sw_59
.org 0x693D
    ADJSP +6 ; ahn8_fs_write.c:4528      ADJSP +6
.org 0x693F
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4530      LDI16 RP0,g_directory_512
.org 0x6943
    PUSH16 RP0 ; ahn8_fs_write.c:4531      PUSH16 RP0
.org 0x6945
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4532      LDXI16 RP0,[RP3+10]
.org 0x6948
    LDI16 RP1,0x001A ; ahn8_fs_write.c:4533      LDI16 RP1,0x001A
.org 0x694C
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4534      ADD16 RP0,RP1
.org 0x694E
    PUSH16 RP0 ; ahn8_fs_write.c:4535      PUSH16 RP0
.org 0x6950
    LDXI16 RP0,[RP3+18] ; ahn8_fs_write.c:4536      LDXI16 RP0,[RP3+18]
.org 0x6953
    PUSH16 RP0 ; ahn8_fs_write.c:4537      PUSH16 RP0
.org 0x6955
    CALL 0x4CE2 ; ahn8_fs_write.c:4538      CALL fn_sw_59
.org 0x6958
    ADJSP +6 ; ahn8_fs_write.c:4539      ADJSP +6
.org 0x695A
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4540      LDI16 RP0,g_directory_512
.org 0x695E
    PUSH16 RP0 ; ahn8_fs_write.c:4541      PUSH16 RP0
.org 0x6960
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4542      LDXI16 RP0,[RP3+10]
.org 0x6963
    LDI16 RP1,0x001C ; ahn8_fs_write.c:4543      LDI16 RP1,0x001C
.org 0x6967
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4544      ADD16 RP0,RP1
.org 0x6969
    PUSH16 RP0 ; ahn8_fs_write.c:4545      PUSH16 RP0
.org 0x696B
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:4546      LDXI16 RP0,[RP3+4]
.org 0x696E
    PUSH16 RP0 ; ahn8_fs_write.c:4547      PUSH16 RP0
.org 0x6970
    CALL 0x4CE2 ; ahn8_fs_write.c:4548      CALL fn_sw_59
.org 0x6973
    ADJSP +6 ; ahn8_fs_write.c:4549      ADJSP +6
.org 0x6975
    LDXI16 RP0,[RP3+20] ; ahn8_fs_write.c:4551      LDXI16 RP0,[RP3+20]
.org 0x6978
    OR R0,R1 ; ahn8_fs_write.c:4552      OR R0,R1
.org 0x697A
    BEQ +31 ; ahn8_fs_write.c:4553      BEQ L_634
.org 0x697C
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4555      LDXI16 RP0,[RP3+10]
.org 0x697F
    LDI16 RP1,0x01E0 ; ahn8_fs_write.c:4556      LDI16 RP1,0x01E0
.org 0x6983
    CMP16 RP0,RP1 ; ahn8_fs_write.c:4557      CMP16 RP0,RP1
.org 0x6985
    LDI16 RP0,0x0001 ; ahn8_fs_write.c:4558      LDI16 RP0,1
.org 0x6989
    BLO +4 ; ahn8_fs_write.c:4559      BLO +4
.org 0x698B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4560      LDI16 RP0,0
.org 0x698F
    OR R0,R1 ; ahn8_fs_write.c:4561      OR R0,R1
.org 0x6991
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4562      LDI16 RP0,0
.org 0x6995
    BEQ +2 ; ahn8_fs_write.c:4563      BEQ +2
.org 0x6997
    INC16 RP0 ; ahn8_fs_write.c:4564      INC16 RP0
.org 0x6999
    JR +4 ; ahn8_fs_write.c:4565      JR L_635
.org 0x699B
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4567      LDI16 RP0,0
.org 0x699F
    OR R0,R1 ; ahn8_fs_write.c:4569      OR R0,R1
.org 0x69A1
    BEQ +34 ; ahn8_fs_write.c:4570      BEQ L_632
.org 0x69A3
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4572      LDI16 RP0,g_directory_512
.org 0x69A7
    PUSH16 RP0 ; ahn8_fs_write.c:4573      PUSH16 RP0
.org 0x69A9
    LDXI16 RP0,[RP3+10] ; ahn8_fs_write.c:4574      LDXI16 RP0,[RP3+10]
.org 0x69AC
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4575      LDI16 RP1,0x0020
.org 0x69B0
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4576      ADD16 RP0,RP1
.org 0x69B2
    MOV16 RP1,RP0 ; ahn8_fs_write.c:4577      MOV16 RP1,RP0
.org 0x69B4
    POP16 RP0 ; ahn8_fs_write.c:4578      POP16 RP0
.org 0x69B6
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4579      ADD16 RP0,RP1
.org 0x69B8
    PUSH16 RP0 ; ahn8_fs_write.c:4580      PUSH16 RP0
.org 0x69BA
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4581      LDI16 RP0,0x0000
.org 0x69BE
    LDI R1,0x00 ; ahn8_fs_write.c:4582      LDI R1,0
.org 0x69C1
    POP16 RP1 ; ahn8_fs_write.c:4583      POP16 RP1
.org 0x69C3
    STX [RP1],R0 ; ahn8_fs_write.c:4584      STX [RP1],R0
.org 0x69C5
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4587      LDI16 RP0,0x0460
.org 0x69C9
    LDXI16 RP1,[RP3+26] ; ahn8_fs_write.c:4588      LDXI16 RP1,[RP3+26]
.org 0x69CC
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4589      ADD16 RP0,RP1
.org 0x69CE
    PUSH16 RP0 ; ahn8_fs_write.c:4590      PUSH16 RP0
.org 0x69D0
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4591      LDI16 RP0,g_directory_512
.org 0x69D4
    PUSH16 RP0 ; ahn8_fs_write.c:4592      PUSH16 RP0
.org 0x69D6
    CALL 0x4C48 ; ahn8_fs_write.c:4593      CALL fn_wr_57
.org 0x69D9
    ADJSP +4 ; ahn8_fs_write.c:4594      ADJSP +4
.org 0x69DB
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4595      STXI16 [RP3+8],RP0
.org 0x69DE
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4596      LDXI16 RP0,[RP3+8]
.org 0x69E1
    OR R0,R1 ; ahn8_fs_write.c:4597      OR R0,R1
.org 0x69E3
    BEQ +5 ; ahn8_fs_write.c:4598      BEQ L_636
.org 0x69E5
    LDXI16 RP0,[RP3+8] ; ahn8_fs_write.c:4600      LDXI16 RP0,[RP3+8]
.org 0x69E8
    JR +9 ; ahn8_fs_write.c:4601      JR L_510
.org 0x69EA
    CALL 0x61DC ; ahn8_fs_write.c:4604      CALL fn_release_old_71
.org 0x69ED
    JR +4 ; ahn8_fs_write.c:4605      JR L_510
.org 0x69EF
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4607      LDI16 RP0,0
.org 0x69F3
    LDI16 RP1,0x0020 ; ahn8_fs_write.c:4609      LDI16 RP1,32
.org 0x69F7
    ADD16 RP3,RP1 ; ahn8_fs_write.c:4610      ADD16 RP3,RP1
.org 0x69F9
    RET ; ahn8_fs_write.c:4611      RET
.org 0x69FA
    LDI16 RP1,0x000C ; ahn8_fs_write.c:4615      LDI16 RP1,12
.org 0x69FE
    SUB16 RP3,RP1 ; ahn8_fs_write.c:4616      SUB16 RP3,RP1
.org 0x6A00
    LDI16 RP1,0xA000 ; ahn8_fs_write.c:4617      LDI16 RP1,0xA000
.org 0x6A04
    CMP16 RP3,RP1 ; ahn8_fs_write.c:4618      CMP16 RP3,RP1
.org 0x6A06
    BHS +3 ; ahn8_fs_write.c:4619      BHS +3
.org 0x6A08
    JMP 0x6B09 ; ahn8_fs_write.c:4620      JMP __frame_fault
.org 0x6A0B
    LDS16 RP0,[SP+6] ; ahn8_fs_write.c:4621      LDS16 RP0,[SP+6]
.org 0x6A0E
    STXI16 [RP3+0],RP0 ; ahn8_fs_write.c:4622      STXI16 [RP3+0],RP0
.org 0x6A11
    LDS16 RP0,[SP+4] ; ahn8_fs_write.c:4623      LDS16 RP0,[SP+4]
.org 0x6A14
    STXI16 [RP3+2],RP0 ; ahn8_fs_write.c:4624      STXI16 [RP3+2],RP0
.org 0x6A17
    LDS16 RP0,[SP+2] ; ahn8_fs_write.c:4625      LDS16 RP0,[SP+2]
.org 0x6A1A
    STXI16 [RP3+4],RP0 ; ahn8_fs_write.c:4626      STXI16 [RP3+4],RP0
.org 0x6A1D
    LDXI16 RP0,[RP3+0] ; ahn8_fs_write.c:4632      LDXI16 RP0,[RP3+0]
.org 0x6A20
    ST16 [0x9013],RP0 ; ahn8_fs_write.c:4633      ST16 [g_parent_1046+0],RP0
.org 0x6A24
    LDXI16 RP0,[RP3+2] ; ahn8_fs_write.c:4634      LDXI16 RP0,[RP3+2]
.org 0x6A27
    PUSH16 RP0 ; ahn8_fs_write.c:4635      PUSH16 RP0
.org 0x6A29
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:4636      LDI16 RP0,g_oldname_1024
.org 0x6A2D
    PUSH16 RP0 ; ahn8_fs_write.c:4637      PUSH16 RP0
.org 0x6A2F
    CALL 0x578F ; ahn8_fs_write.c:4638      CALL fn_name83_66
.org 0x6A32
    ADJSP +4 ; ahn8_fs_write.c:4639      ADJSP +4
.org 0x6A34
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4640      STXI16 [RP3+6],RP0
.org 0x6A37
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4641      LDXI16 RP0,[RP3+6]
.org 0x6A3A
    OR R0,R1 ; ahn8_fs_write.c:4642      OR R0,R1
.org 0x6A3C
    BEQ +6 ; ahn8_fs_write.c:4643      BEQ L_644
.org 0x6A3E
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4645      LDXI16 RP0,[RP3+6]
.org 0x6A41
    JMP 0x6B02 ; ahn8_fs_write.c:4646      JMP L_638
.org 0x6A44
    CALL 0x52E4 ; ahn8_fs_write.c:4649      CALL fn_profile_65
.org 0x6A47
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4650      STXI16 [RP3+6],RP0
.org 0x6A4A
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4651      LDXI16 RP0,[RP3+6]
.org 0x6A4D
    OR R0,R1 ; ahn8_fs_write.c:4652      OR R0,R1
.org 0x6A4F
    BEQ +6 ; ahn8_fs_write.c:4653      BEQ L_646
.org 0x6A51
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4655      LDXI16 RP0,[RP3+6]
.org 0x6A54
    JMP 0x6B02 ; ahn8_fs_write.c:4656      JMP L_638
.org 0x6A57
    LDI16 RP0,0x8FFD ; ahn8_fs_write.c:4658      LDI16 RP0,g_oldname_1024
.org 0x6A5B
    PUSH16 RP0 ; ahn8_fs_write.c:4659      PUSH16 RP0
.org 0x6A5D
    CALL 0x5A7A ; ahn8_fs_write.c:4660      CALL fn_find_67
.org 0x6A60
    ADJSP +2 ; ahn8_fs_write.c:4661      ADJSP +2
.org 0x6A62
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4662      STXI16 [RP3+6],RP0
.org 0x6A65
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4663      LDXI16 RP0,[RP3+6]
.org 0x6A68
    OR R0,R1 ; ahn8_fs_write.c:4664      OR R0,R1
.org 0x6A6A
    BEQ +6 ; ahn8_fs_write.c:4665      BEQ L_648
.org 0x6A6C
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4667      LDXI16 RP0,[RP3+6]
.org 0x6A6F
    JMP 0x6B02 ; ahn8_fs_write.c:4668      JMP L_638
.org 0x6A72
    CALL 0x5D76 ; ahn8_fs_write.c:4671      CALL fn_writable_entry_68
.org 0x6A75
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4672      STXI16 [RP3+6],RP0
.org 0x6A78
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4673      LDXI16 RP0,[RP3+6]
.org 0x6A7B
    OR R0,R1 ; ahn8_fs_write.c:4674      OR R0,R1
.org 0x6A7D
    BEQ +6 ; ahn8_fs_write.c:4675      BEQ L_650
.org 0x6A7F
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4677      LDXI16 RP0,[RP3+6]
.org 0x6A82
    JMP 0x6B02 ; ahn8_fs_write.c:4678      JMP L_638
.org 0x6A85
    LD16 RP0,[0x9015] ; ahn8_fs_write.c:4680      LD16 RP0,[g_slot_1048]
.org 0x6A89
    STXI16 [RP3+8],RP0 ; ahn8_fs_write.c:4681      STXI16 [RP3+8],RP0
.org 0x6A8C
    LD16 RP0,[0x901B] ; ahn8_fs_write.c:4682      LD16 RP0,[g_dir_cluster_1054]
.org 0x6A90
    STXI16 [RP3+10],RP0 ; ahn8_fs_write.c:4683      STXI16 [RP3+10],RP0
.org 0x6A93
    LDXI16 RP0,[RP3+4] ; ahn8_fs_write.c:4685      LDXI16 RP0,[RP3+4]
.org 0x6A96
    PUSH16 RP0 ; ahn8_fs_write.c:4686      PUSH16 RP0
.org 0x6A98
    CALL 0x5F71 ; ahn8_fs_write.c:4687      CALL fn_old_file_70
.org 0x6A9B
    ADJSP +2 ; ahn8_fs_write.c:4688      ADJSP +2
.org 0x6A9D
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4689      STXI16 [RP3+6],RP0
.org 0x6AA0
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4690      LDXI16 RP0,[RP3+6]
.org 0x6AA3
    OR R0,R1 ; ahn8_fs_write.c:4691      OR R0,R1
.org 0x6AA5
    BEQ +5 ; ahn8_fs_write.c:4692      BEQ L_652
.org 0x6AA7
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4694      LDXI16 RP0,[RP3+6]
.org 0x6AAA
    JR +86 ; ahn8_fs_write.c:4695      JR L_638
.org 0x6AAC
    CALL 0x5101 ; ahn8_fs_write.c:4698      CALL fn_unknown_counts_64
.org 0x6AAF
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4699      STXI16 [RP3+6],RP0
.org 0x6AB2
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4700      LDXI16 RP0,[RP3+6]
.org 0x6AB5
    OR R0,R1 ; ahn8_fs_write.c:4701      OR R0,R1
.org 0x6AB7
    BEQ +5 ; ahn8_fs_write.c:4702      BEQ L_654
.org 0x6AB9
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4704      LDXI16 RP0,[RP3+6]
.org 0x6ABC
    JR +68 ; ahn8_fs_write.c:4705      JR L_638
.org 0x6ABE
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4708      LDI16 RP0,g_directory_512
.org 0x6AC2
    LDXI16 RP1,[RP3+8] ; ahn8_fs_write.c:4709      LDXI16 RP1,[RP3+8]
.org 0x6AC5
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4710      ADD16 RP0,RP1
.org 0x6AC7
    PUSH16 RP0 ; ahn8_fs_write.c:4711      PUSH16 RP0
.org 0x6AC9
    LDI16 RP0,0x00E5 ; ahn8_fs_write.c:4712      LDI16 RP0,0x00E5
.org 0x6ACD
    LDI R1,0x00 ; ahn8_fs_write.c:4713      LDI R1,0
.org 0x6AD0
    POP16 RP1 ; ahn8_fs_write.c:4714      POP16 RP1
.org 0x6AD2
    STX [RP1],R0 ; ahn8_fs_write.c:4715      STX [RP1],R0
.org 0x6AD4
    LDI16 RP0,0x0460 ; ahn8_fs_write.c:4716      LDI16 RP0,0x0460
.org 0x6AD8
    LDXI16 RP1,[RP3+10] ; ahn8_fs_write.c:4717      LDXI16 RP1,[RP3+10]
.org 0x6ADB
    ADD16 RP0,RP1 ; ahn8_fs_write.c:4718      ADD16 RP0,RP1
.org 0x6ADD
    PUSH16 RP0 ; ahn8_fs_write.c:4719      PUSH16 RP0
.org 0x6ADF
    LDI16 RP0,0x8DFD ; ahn8_fs_write.c:4720      LDI16 RP0,g_directory_512
.org 0x6AE3
    PUSH16 RP0 ; ahn8_fs_write.c:4721      PUSH16 RP0
.org 0x6AE5
    CALL 0x4C48 ; ahn8_fs_write.c:4722      CALL fn_wr_57
.org 0x6AE8
    ADJSP +4 ; ahn8_fs_write.c:4723      ADJSP +4
.org 0x6AEA
    STXI16 [RP3+6],RP0 ; ahn8_fs_write.c:4724      STXI16 [RP3+6],RP0
.org 0x6AED
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4725      LDXI16 RP0,[RP3+6]
.org 0x6AF0
    OR R0,R1 ; ahn8_fs_write.c:4726      OR R0,R1
.org 0x6AF2
    BEQ +5 ; ahn8_fs_write.c:4727      BEQ L_656
.org 0x6AF4
    LDXI16 RP0,[RP3+6] ; ahn8_fs_write.c:4729      LDXI16 RP0,[RP3+6]
.org 0x6AF7
    JR +9 ; ahn8_fs_write.c:4730      JR L_638
.org 0x6AF9
    CALL 0x61DC ; ahn8_fs_write.c:4733      CALL fn_release_old_71
.org 0x6AFC
    JR +4 ; ahn8_fs_write.c:4734      JR L_638
.org 0x6AFE
    LDI16 RP0,0x0000 ; ahn8_fs_write.c:4736      LDI16 RP0,0
.org 0x6B02
    LDI16 RP1,0x000C ; ahn8_fs_write.c:4738      LDI16 RP1,12
.org 0x6B06
    ADD16 RP3,RP1 ; ahn8_fs_write.c:4739      ADD16 RP3,RP1
.org 0x6B08
    RET ; ahn8_fs_write.c:4740      RET
.org 0x6B09
    HALT ; ahn8_fs_write.c:4742      HALT
.org 0x6B0A
    JR -3 ; ahn8_fs_write.c:4743      JR __frame_fault
.org 0x6B0C
    LDI16 RP2,0x0000 ; ahn8_fs_write.c:4746      LDI16 RP2,0
.org 0x6B10
    SHR R3 ; ahn8_fs_write.c:4748      SHR R3
.org 0x6B12
    RCR R2 ; ahn8_fs_write.c:4749      RCR R2
.org 0x6B14
    BCC +2 ; ahn8_fs_write.c:4750      BCC __mul_next
.org 0x6B16
    ADD16 RP2,RP0 ; ahn8_fs_write.c:4751      ADD16 RP2,RP0
.org 0x6B18
    ADD16 RP0,RP0 ; ahn8_fs_write.c:4753      ADD16 RP0,RP0
.org 0x6B1A
    TEST R3,R3 ; ahn8_fs_write.c:4754      TEST R3,R3
.org 0x6B1C
    BNE -14 ; ahn8_fs_write.c:4755      BNE __mul_loop
.org 0x6B1E
    TEST R2,R2 ; ahn8_fs_write.c:4756      TEST R2,R2
.org 0x6B20
    BNE -18 ; ahn8_fs_write.c:4757      BNE __mul_loop
.org 0x6B22
    MOV16 RP0,RP2 ; ahn8_fs_write.c:4758      MOV16 RP0,RP2
.org 0x6B24
    RET ; ahn8_fs_write.c:4759      RET
.org 0x6B25
    RET ; ahn8_exec.c:17      RET
.org 0x6B26
    LDI16 RP1,0x000C ; ahn8_exec.c:21      LDI16 RP1,12
.org 0x6B2A
    SUB16 RP3,RP1 ; ahn8_exec.c:22      SUB16 RP3,RP1
.org 0x6B2C
    LDI16 RP1,0xA000 ; ahn8_exec.c:23      LDI16 RP1,0xA000
.org 0x6B30
    CMP16 RP3,RP1 ; ahn8_exec.c:24      CMP16 RP3,RP1
.org 0x6B32
    BHS +3 ; ahn8_exec.c:25      BHS +3
.org 0x6B34
    JMP 0x72DF ; ahn8_exec.c:26      JMP __frame_fault
.org 0x6B37
    LDS16 RP0,[SP+2] ; ahn8_exec.c:27      LDS16 RP0,[SP+2]
.org 0x6B3A
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:28      STXI16 [RP3+0],RP0
.org 0x6B3D
    CALL 0x0F88 ; ahn8_exec.c:35      CALL c_61686E385F62696F735F76657273696F6E
.org 0x6B40
    LDI16 RP1,0x0101 ; ahn8_exec.c:36      LDI16 RP1,0x0101
.org 0x6B44
    CMP16 RP0,RP1 ; ahn8_exec.c:37      CMP16 RP0,RP1
.org 0x6B46
    BHS +7 ; ahn8_exec.c:38      BHS L_8
.org 0x6B48
    LDI16 RP0,0x010C ; ahn8_exec.c:40      LDI16 RP0,0x010C
.org 0x6B4C
    JMP 0x6C2A ; ahn8_exec.c:41      JMP L_1
.org 0x6B4F
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:44      LDXI16 RP0,[RP3+0]
.org 0x6B52
    LDI16 RP1,0x0014 ; ahn8_exec.c:45      LDI16 RP1,20
.org 0x6B56
    ADD16 RP0,RP1 ; ahn8_exec.c:46      ADD16 RP0,RP1
.org 0x6B58
    LDX16 RP0,[RP0] ; ahn8_exec.c:47      LDX16 RP0,[RP0]
.org 0x6B5A
    LDI16 RP1,0x0002 ; ahn8_exec.c:48      LDI16 RP1,0x0002
.org 0x6B5E
    CMP16 RP0,RP1 ; ahn8_exec.c:49      CMP16 RP0,RP1
.org 0x6B60
    BHI +80 ; ahn8_exec.c:50      BHI L_12
.org 0x6B62
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:52      LDXI16 RP0,[RP3+0]
.org 0x6B65
    LDI16 RP1,0x0014 ; ahn8_exec.c:53      LDI16 RP1,20
.org 0x6B69
    ADD16 RP0,RP1 ; ahn8_exec.c:54      ADD16 RP0,RP1
.org 0x6B6B
    LDX16 RP0,[RP0] ; ahn8_exec.c:55      LDX16 RP0,[RP0]
.org 0x6B6D
    OR R0,R1 ; ahn8_exec.c:56      OR R0,R1
.org 0x6B6F
    LDI16 RP0,0x0000 ; ahn8_exec.c:57      LDI16 RP0,0
.org 0x6B73
    BNE +2 ; ahn8_exec.c:58      BNE +2
.org 0x6B75
    INC16 RP0 ; ahn8_exec.c:59      INC16 RP0
.org 0x6B77
    OR R0,R1 ; ahn8_exec.c:60      OR R0,R1
.org 0x6B79
    BEQ +39 ; ahn8_exec.c:61      BEQ L_14
.org 0x6B7B
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:63      LDXI16 RP0,[RP3+0]
.org 0x6B7E
    LDI16 RP1,0x0012 ; ahn8_exec.c:64      LDI16 RP1,18
.org 0x6B82
    ADD16 RP0,RP1 ; ahn8_exec.c:65      ADD16 RP0,RP1
.org 0x6B84
    LDX16 RP0,[RP0] ; ahn8_exec.c:66      LDX16 RP0,[RP0]
.org 0x6B86
    LDI16 RP1,0x0011 ; ahn8_exec.c:67      LDI16 RP1,0x0011
.org 0x6B8A
    CMP16 RP0,RP1 ; ahn8_exec.c:68      CMP16 RP0,RP1
.org 0x6B8C
    LDI16 RP0,0x0001 ; ahn8_exec.c:69      LDI16 RP0,1
.org 0x6B90
    BLO +4 ; ahn8_exec.c:70      BLO +4
.org 0x6B92
    LDI16 RP0,0x0000 ; ahn8_exec.c:71      LDI16 RP0,0
.org 0x6B96
    OR R0,R1 ; ahn8_exec.c:72      OR R0,R1
.org 0x6B98
    LDI16 RP0,0x0000 ; ahn8_exec.c:73      LDI16 RP0,0
.org 0x6B9C
    BEQ +2 ; ahn8_exec.c:74      BEQ +2
.org 0x6B9E
    INC16 RP0 ; ahn8_exec.c:75      INC16 RP0
.org 0x6BA0
    JR +4 ; ahn8_exec.c:76      JR L_15
.org 0x6BA2
    LDI16 RP0,0x0000 ; ahn8_exec.c:78      LDI16 RP0,0
.org 0x6BA6
    OR R0,R1 ; ahn8_exec.c:80      OR R0,R1
.org 0x6BA8
    LDI16 RP0,0x0000 ; ahn8_exec.c:81      LDI16 RP0,0
.org 0x6BAC
    BEQ +2 ; ahn8_exec.c:82      BEQ +2
.org 0x6BAE
    INC16 RP0 ; ahn8_exec.c:83      INC16 RP0
.org 0x6BB0
    JR +4 ; ahn8_exec.c:84      JR L_13
.org 0x6BB2
    LDI16 RP0,0x0001 ; ahn8_exec.c:86      LDI16 RP0,1
.org 0x6BB6
    OR R0,R1 ; ahn8_exec.c:88      OR R0,R1
.org 0x6BB8
    BEQ +6 ; ahn8_exec.c:89      BEQ L_10
.org 0x6BBA
    LDI16 RP0,0x0105 ; ahn8_exec.c:91      LDI16 RP0,0x0105
.org 0x6BBE
    JR +106 ; ahn8_exec.c:92      JR L_1
.org 0x6BC0
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:95      LDXI16 RP0,[RP3+0]
.org 0x6BC3
    PUSH16 RP0 ; ahn8_exec.c:96      PUSH16 RP0
.org 0x6BC5
    CALL 0x3522 ; ahn8_exec.c:97      CALL c_61686E385F66735F6F70656E
.org 0x6BC8
    ADJSP +2 ; ahn8_exec.c:98      ADJSP +2
.org 0x6BCA
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:99      STXI16 [RP3+6],RP0
.org 0x6BCD
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:100      LDXI16 RP0,[RP3+6]
.org 0x6BD0
    OR R0,R1 ; ahn8_exec.c:101      OR R0,R1
.org 0x6BD2
    BEQ +5 ; ahn8_exec.c:102      BEQ L_16
.org 0x6BD4
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:104      LDXI16 RP0,[RP3+6]
.org 0x6BD7
    JR +81 ; ahn8_exec.c:105      JR L_1
.org 0x6BD9
    CALL 0x0FB2 ; ahn8_exec.c:108      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x6BDC
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:109      STXI16 [RP3+8],RP0
.org 0x6BDF
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:110      LDXI16 RP0,[RP3+0]
.org 0x6BE2
    PUSH16 RP0 ; ahn8_exec.c:111      PUSH16 RP0
.org 0x6BE4
    LDI16 RP0,0x0002 ; ahn8_exec.c:112      LDI16 RP0,2
.org 0x6BE8
    ADD16 RP0,RP3 ; ahn8_exec.c:113      ADD16 RP0,RP3
.org 0x6BEA
    PUSH16 RP0 ; ahn8_exec.c:114      PUSH16 RP0
.org 0x6BEC
    LDI16 RP0,0x0004 ; ahn8_exec.c:115      LDI16 RP0,4
.org 0x6BF0
    ADD16 RP0,RP3 ; ahn8_exec.c:116      ADD16 RP0,RP3
.org 0x6BF2
    PUSH16 RP0 ; ahn8_exec.c:117      PUSH16 RP0
.org 0x6BF4
    CALL 0x6DFF ; ahn8_exec.c:118      CALL fn_load_59
.org 0x6BF7
    ADJSP +6 ; ahn8_exec.c:119      ADJSP +6
.org 0x6BF9
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:120      STXI16 [RP3+6],RP0
.org 0x6BFC
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:122      LDXI16 RP0,[RP3+8]
.org 0x6BFF
    PUSH16 RP0 ; ahn8_exec.c:123      PUSH16 RP0
.org 0x6C01
    CALL 0x0F8E ; ahn8_exec.c:124      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6C04
    ADJSP +2 ; ahn8_exec.c:125      ADJSP +2
.org 0x6C06
    CALL 0x387D ; ahn8_exec.c:126      CALL c_61686E385F66735F636C6F7365
.org 0x6C09
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:128      LDXI16 RP0,[RP3+6]
.org 0x6C0C
    OR R0,R1 ; ahn8_exec.c:129      OR R0,R1
.org 0x6C0E
    BEQ +5 ; ahn8_exec.c:130      BEQ L_18
.org 0x6C10
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:132      LDXI16 RP0,[RP3+6]
.org 0x6C13
    JR +21 ; ahn8_exec.c:133      JR L_1
.org 0x6C15
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:136      LDXI16 RP0,[RP3+2]
.org 0x6C18
    PUSH16 RP0 ; ahn8_exec.c:137      PUSH16 RP0
.org 0x6C1A
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:138      LDXI16 RP0,[RP3+4]
.org 0x6C1D
    PUSH16 RP0 ; ahn8_exec.c:139      PUSH16 RP0
.org 0x6C1F
    CALL 0x0FB5 ; ahn8_exec.c:140      CALL c_61686E385F6C61756E63685F737461676564
.org 0x6C22
    ADJSP +4 ; ahn8_exec.c:141      ADJSP +4
.org 0x6C24
    JR +4 ; ahn8_exec.c:142      JR L_1
.org 0x6C26
    LDI16 RP0,0x0000 ; ahn8_exec.c:144      LDI16 RP0,0
.org 0x6C2A
    LDI16 RP1,0x000C ; ahn8_exec.c:146      LDI16 RP1,12
.org 0x6C2E
    ADD16 RP3,RP1 ; ahn8_exec.c:147      ADD16 RP3,RP1
.org 0x6C30
    RET ; ahn8_exec.c:148      RET
.org 0x6C31
    LDI16 RP1,0x000A ; ahn8_exec.c:152      LDI16 RP1,10
.org 0x6C35
    SUB16 RP3,RP1 ; ahn8_exec.c:153      SUB16 RP3,RP1
.org 0x6C37
    LDI16 RP1,0xA000 ; ahn8_exec.c:154      LDI16 RP1,0xA000
.org 0x6C3B
    CMP16 RP3,RP1 ; ahn8_exec.c:155      CMP16 RP3,RP1
.org 0x6C3D
    BHS +3 ; ahn8_exec.c:156      BHS +3
.org 0x6C3F
    JMP 0x72DF ; ahn8_exec.c:157      JMP __frame_fault
.org 0x6C42
    LDS16 RP0,[SP+2] ; ahn8_exec.c:158      LDS16 RP0,[SP+2]
.org 0x6C45
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:159      STXI16 [RP3+0],RP0
.org 0x6C48
    LDI16 RP0,0x9075 ; ahn8_exec.c:161      LDI16 RP0,g_chunk_0
.org 0x6C4C
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:162      LDXI16 RP1,[RP3+0]
.org 0x6C4F
    ADD16 RP0,RP1 ; ahn8_exec.c:163      ADD16 RP0,RP1
.org 0x6C51
    LDX R0,[RP0] ; ahn8_exec.c:164      LDX R0,[RP0]
.org 0x6C53
    LDI R1,0x00 ; ahn8_exec.c:165      LDI R1,0
.org 0x6C56
    PUSH16 RP0 ; ahn8_exec.c:166      PUSH16 RP0
.org 0x6C58
    LDI16 RP0,0x9075 ; ahn8_exec.c:167      LDI16 RP0,g_chunk_0
.org 0x6C5C
    PUSH16 RP0 ; ahn8_exec.c:168      PUSH16 RP0
.org 0x6C5E
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:169      LDXI16 RP0,[RP3+0]
.org 0x6C61
    INC16 RP0 ; ahn8_exec.c:170      INC16 RP0
.org 0x6C63
    MOV16 RP1,RP0 ; ahn8_exec.c:171      MOV16 RP1,RP0
.org 0x6C65
    POP16 RP0 ; ahn8_exec.c:172      POP16 RP0
.org 0x6C67
    ADD16 RP0,RP1 ; ahn8_exec.c:173      ADD16 RP0,RP1
.org 0x6C69
    LDX R0,[RP0] ; ahn8_exec.c:174      LDX R0,[RP0]
.org 0x6C6B
    LDI R1,0x00 ; ahn8_exec.c:175      LDI R1,0
.org 0x6C6E
    MOV R1,R0 ; ahn8_exec.c:176      MOV R1,R0
.org 0x6C70
    LDI R0,0x00 ; ahn8_exec.c:177      LDI R0,0
.org 0x6C73
    MOV16 RP1,RP0 ; ahn8_exec.c:178      MOV16 RP1,RP0
.org 0x6C75
    POP16 RP0 ; ahn8_exec.c:179      POP16 RP0
.org 0x6C77
    OR R0,R2 ; ahn8_exec.c:180      OR R0,R2
.org 0x6C79
    OR R1,R3 ; ahn8_exec.c:181      OR R1,R3
.org 0x6C7B
    JR +4 ; ahn8_exec.c:182      JR L_20
.org 0x6C7D
    LDI16 RP0,0x0000 ; ahn8_exec.c:184      LDI16 RP0,0
.org 0x6C81
    LDI16 RP1,0x000A ; ahn8_exec.c:186      LDI16 RP1,10
.org 0x6C85
    ADD16 RP3,RP1 ; ahn8_exec.c:187      ADD16 RP3,RP1
.org 0x6C87
    RET ; ahn8_exec.c:188      RET
.org 0x6C88
    LDI16 RP1,0x000C ; ahn8_exec.c:192      LDI16 RP1,12
.org 0x6C8C
    SUB16 RP3,RP1 ; ahn8_exec.c:193      SUB16 RP3,RP1
.org 0x6C8E
    LDI16 RP1,0xA000 ; ahn8_exec.c:194      LDI16 RP1,0xA000
.org 0x6C92
    CMP16 RP3,RP1 ; ahn8_exec.c:195      CMP16 RP3,RP1
.org 0x6C94
    BHS +3 ; ahn8_exec.c:196      BHS +3
.org 0x6C96
    JMP 0x72DF ; ahn8_exec.c:197      JMP __frame_fault
.org 0x6C99
    LDS16 RP0,[SP+2] ; ahn8_exec.c:198      LDS16 RP0,[SP+2]
.org 0x6C9C
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:199      STXI16 [RP3+0],RP0
.org 0x6C9F
    LDI16 RP0,0x9075 ; ahn8_exec.c:203      LDI16 RP0,g_chunk_0
.org 0x6CA3
    PUSH16 RP0 ; ahn8_exec.c:204      PUSH16 RP0
.org 0x6CA5
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:205      LDXI16 RP0,[RP3+0]
.org 0x6CA8
    PUSH16 RP0 ; ahn8_exec.c:206      PUSH16 RP0
.org 0x6CAA
    LDI16 RP0,0x0002 ; ahn8_exec.c:207      LDI16 RP0,2
.org 0x6CAE
    ADD16 RP0,RP3 ; ahn8_exec.c:208      ADD16 RP0,RP3
.org 0x6CB0
    PUSH16 RP0 ; ahn8_exec.c:209      PUSH16 RP0
.org 0x6CB2
    CALL 0x3617 ; ahn8_exec.c:210      CALL c_61686E385F66735F72656164
.org 0x6CB5
    ADJSP +6 ; ahn8_exec.c:211      ADJSP +6
.org 0x6CB7
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:212      STXI16 [RP3+4],RP0
.org 0x6CBA
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:215      LDXI16 RP0,[RP3+4]
.org 0x6CBD
    OR R0,R1 ; ahn8_exec.c:216      OR R0,R1
.org 0x6CBF
    BEQ +5 ; ahn8_exec.c:217      BEQ L_28
.org 0x6CC1
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:219      LDXI16 RP0,[RP3+4]
.org 0x6CC4
    JR +26 ; ahn8_exec.c:220      JR L_23
.org 0x6CC6
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:223      LDXI16 RP0,[RP3+2]
.org 0x6CC9
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:224      LDXI16 RP1,[RP3+0]
.org 0x6CCC
    CMP16 RP0,RP1 ; ahn8_exec.c:225      CMP16 RP0,RP1
.org 0x6CCE
    BEQ +6 ; ahn8_exec.c:226      BEQ L_30
.org 0x6CD0
    LDI16 RP0,0x0102 ; ahn8_exec.c:228      LDI16 RP0,0x0102
.org 0x6CD4
    JR +10 ; ahn8_exec.c:229      JR L_23
.org 0x6CD6
    LDI16 RP0,0x0000 ; ahn8_exec.c:232      LDI16 RP0,0x0000
.org 0x6CDA
    JR +4 ; ahn8_exec.c:233      JR L_23
.org 0x6CDC
    LDI16 RP0,0x0000 ; ahn8_exec.c:235      LDI16 RP0,0
.org 0x6CE0
    LDI16 RP1,0x000C ; ahn8_exec.c:237      LDI16 RP1,12
.org 0x6CE4
    ADD16 RP3,RP1 ; ahn8_exec.c:238      ADD16 RP3,RP1
.org 0x6CE6
    RET ; ahn8_exec.c:239      RET
.org 0x6CE7
    LDI16 RP1,0x000E ; ahn8_exec.c:243      LDI16 RP1,14
.org 0x6CEB
    SUB16 RP3,RP1 ; ahn8_exec.c:244      SUB16 RP3,RP1
.org 0x6CED
    LDI16 RP1,0xA000 ; ahn8_exec.c:245      LDI16 RP1,0xA000
.org 0x6CF1
    CMP16 RP3,RP1 ; ahn8_exec.c:246      CMP16 RP3,RP1
.org 0x6CF3
    BHS +3 ; ahn8_exec.c:247      BHS +3
.org 0x6CF5
    JMP 0x72DF ; ahn8_exec.c:248      JMP __frame_fault
.org 0x6CF8
    LDS16 RP0,[SP+6] ; ahn8_exec.c:249      LDS16 RP0,[SP+6]
.org 0x6CFB
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:250      STXI16 [RP3+0],RP0
.org 0x6CFE
    LDS16 RP0,[SP+4] ; ahn8_exec.c:251      LDS16 RP0,[SP+4]
.org 0x6D01
    STXI16 [RP3+2],RP0 ; ahn8_exec.c:252      STXI16 [RP3+2],RP0
.org 0x6D04
    LDS16 RP0,[SP+2] ; ahn8_exec.c:253      LDS16 RP0,[SP+2]
.org 0x6D07
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:254      STXI16 [RP3+4],RP0
.org 0x6D0A
    LDI16 RP0,0x0000 ; ahn8_exec.c:257      LDI16 RP0,0x0000
.org 0x6D0E
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:258      STXI16 [RP3+6],RP0
.org 0x6D11
    LDI16 RP0,0xFFFF ; ahn8_exec.c:260      LDI16 RP0,0xFFFF
.org 0x6D15
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:261      STXI16 [RP3+8],RP0
.org 0x6D18
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:267      LDXI16 RP0,[RP3+6]
.org 0x6D1B
    LDXI16 RP1,[RP3+0] ; ahn8_exec.c:268      LDXI16 RP1,[RP3+0]
.org 0x6D1E
    CMP16 RP0,RP1 ; ahn8_exec.c:269      CMP16 RP0,RP1
.org 0x6D20
    BLO +3 ; ahn8_exec.c:270      BLO +3
.org 0x6D22
    JMP 0x6DDE ; ahn8_exec.c:271      JMP L_42
.org 0x6D25
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:273      LDXI16 RP0,[RP3+0]
.org 0x6D28
    LDXI16 RP1,[RP3+6] ; ahn8_exec.c:274      LDXI16 RP1,[RP3+6]
.org 0x6D2B
    SUB16 RP0,RP1 ; ahn8_exec.c:275      SUB16 RP0,RP1
.org 0x6D2D
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:276      STXI16 [RP3+12],RP0
.org 0x6D30
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:277      LDXI16 RP0,[RP3+12]
.org 0x6D33
    LDI16 RP1,0x0200 ; ahn8_exec.c:278      LDI16 RP1,0x0200
.org 0x6D37
    CMP16 RP0,RP1 ; ahn8_exec.c:279      CMP16 RP0,RP1
.org 0x6D39
    BLS +7 ; ahn8_exec.c:280      BLS L_44
.org 0x6D3B
    LDI16 RP0,0x0200 ; ahn8_exec.c:282      LDI16 RP0,0x0200
.org 0x6D3F
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:283      STXI16 [RP3+12],RP0
.org 0x6D42
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:286      LDXI16 RP0,[RP3+12]
.org 0x6D45
    PUSH16 RP0 ; ahn8_exec.c:287      PUSH16 RP0
.org 0x6D47
    CALL 0x6C88 ; ahn8_exec.c:288      CALL fn_exact_57
.org 0x6D4A
    ADJSP +2 ; ahn8_exec.c:289      ADJSP +2
.org 0x6D4C
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:290      STXI16 [RP3+10],RP0
.org 0x6D4F
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:291      LDXI16 RP0,[RP3+10]
.org 0x6D52
    OR R0,R1 ; ahn8_exec.c:292      OR R0,R1
.org 0x6D54
    BEQ +6 ; ahn8_exec.c:293      BEQ L_46
.org 0x6D56
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:295      LDXI16 RP0,[RP3+10]
.org 0x6D59
    JMP 0x6DF8 ; ahn8_exec.c:296      JMP L_32
.org 0x6D5C
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:299      LDXI16 RP0,[RP3+6]
.org 0x6D5F
    ANDI R1,0x0F ; ahn8_exec.c:300      ANDI R1,15
.org 0x6D62
    OR R0,R1 ; ahn8_exec.c:301      OR R0,R1
.org 0x6D64
    LDI16 RP0,0x0000 ; ahn8_exec.c:302      LDI16 RP0,0
.org 0x6D68
    BNE +2 ; ahn8_exec.c:303      BNE +2
.org 0x6D6A
    INC16 RP0 ; ahn8_exec.c:304      INC16 RP0
.org 0x6D6C
    OR R0,R1 ; ahn8_exec.c:305      OR R0,R1
.org 0x6D6E
    BEQ +52 ; ahn8_exec.c:306      BEQ L_48
.org 0x6D70
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:308      LDXI16 RP0,[RP3+2]
.org 0x6D73
    PUSH16 RP0 ; ahn8_exec.c:309      PUSH16 RP0
.org 0x6D75
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:310      LDXI16 RP0,[RP3+6]
.org 0x6D78
    MOV R0,R1 ; ahn8_exec.c:311      MOV R0,R1
.org 0x6D7A
    LDI R1,0x00 ; ahn8_exec.c:312      LDI R1,0
.org 0x6D7D
    LDI R2,0x04 ; ahn8_exec.c:313      LDI R2,4
.org 0x6D80
    SHR R1 ; ahn8_exec.c:315      SHR R1
.org 0x6D82
    RCR R0 ; ahn8_exec.c:316      RCR R0
.org 0x6D84
    DEC R2 ; ahn8_exec.c:317      DEC R2
.org 0x6D86
    BNE -8 ; ahn8_exec.c:318      BNE L_51
.org 0x6D88
    MOV16 RP1,RP0 ; ahn8_exec.c:319      MOV16 RP1,RP0
.org 0x6D8A
    POP16 RP0 ; ahn8_exec.c:320      POP16 RP0
.org 0x6D8C
    ADD16 RP0,RP1 ; ahn8_exec.c:321      ADD16 RP0,RP1
.org 0x6D8E
    PUSH16 RP0 ; ahn8_exec.c:322      PUSH16 RP0
.org 0x6D90
    CALL 0x0F8E ; ahn8_exec.c:323      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6D93
    ADJSP +2 ; ahn8_exec.c:324      ADJSP +2
.org 0x6D95
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:325      STXI16 [RP3+10],RP0
.org 0x6D98
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:326      LDXI16 RP0,[RP3+10]
.org 0x6D9B
    OR R0,R1 ; ahn8_exec.c:327      OR R0,R1
.org 0x6D9D
    BEQ +5 ; ahn8_exec.c:328      BEQ L_52
.org 0x6D9F
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:330      LDXI16 RP0,[RP3+10]
.org 0x6DA2
    JR +84 ; ahn8_exec.c:331      JR L_32
.org 0x6DA4
    LDI16 RP0,0x9075 ; ahn8_exec.c:336      LDI16 RP0,g_chunk_0
.org 0x6DA8
    PUSH16 RP0 ; ahn8_exec.c:337      PUSH16 RP0
.org 0x6DAA
    LDI16 RP0,0xE000 ; ahn8_exec.c:338      LDI16 RP0,0xE000
.org 0x6DAE
    PUSH16 RP0 ; ahn8_exec.c:339      PUSH16 RP0
.org 0x6DB0
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:340      LDXI16 RP0,[RP3+6]
.org 0x6DB3
    ANDI R1,0x0F ; ahn8_exec.c:341      ANDI R1,15
.org 0x6DB6
    MOV16 RP1,RP0 ; ahn8_exec.c:342      MOV16 RP1,RP0
.org 0x6DB8
    POP16 RP0 ; ahn8_exec.c:343      POP16 RP0
.org 0x6DBA
    ADD16 RP0,RP1 ; ahn8_exec.c:344      ADD16 RP0,RP1
.org 0x6DBC
    PUSH16 RP0 ; ahn8_exec.c:345      PUSH16 RP0
.org 0x6DBE
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:346      LDXI16 RP0,[RP3+12]
.org 0x6DC1
    PUSH16 RP0 ; ahn8_exec.c:347      PUSH16 RP0
.org 0x6DC3
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:348      LDXI16 RP0,[RP3+8]
.org 0x6DC6
    PUSH16 RP0 ; ahn8_exec.c:349      PUSH16 RP0
.org 0x6DC8
    CALL 0x7304 ; ahn8_exec.c:350      CALL c_61686E385F73746167655F637263
.org 0x6DCB
    ADJSP +8 ; ahn8_exec.c:351      ADJSP +8
.org 0x6DCD
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:352      STXI16 [RP3+8],RP0
.org 0x6DD0
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:354      LDXI16 RP0,[RP3+6]
.org 0x6DD3
    LDXI16 RP1,[RP3+12] ; ahn8_exec.c:355      LDXI16 RP1,[RP3+12]
.org 0x6DD6
    ADD16 RP0,RP1 ; ahn8_exec.c:356      ADD16 RP0,RP1
.org 0x6DD8
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:357      STXI16 [RP3+6],RP0
.org 0x6DDB
    JMP 0x6D18 ; ahn8_exec.c:361      JMP L_40
.org 0x6DDE
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:365      LDXI16 RP0,[RP3+8]
.org 0x6DE1
    LDXI16 RP1,[RP3+4] ; ahn8_exec.c:366      LDXI16 RP1,[RP3+4]
.org 0x6DE4
    CMP16 RP0,RP1 ; ahn8_exec.c:367      CMP16 RP0,RP1
.org 0x6DE6
    BEQ +6 ; ahn8_exec.c:368      BEQ L_54
.org 0x6DE8
    LDI16 RP0,0x0106 ; ahn8_exec.c:370      LDI16 RP0,0x0106
.org 0x6DEC
    JR +10 ; ahn8_exec.c:371      JR L_32
.org 0x6DEE
    LDI16 RP0,0x0000 ; ahn8_exec.c:374      LDI16 RP0,0x0000
.org 0x6DF2
    JR +4 ; ahn8_exec.c:375      JR L_32
.org 0x6DF4
    LDI16 RP0,0x0000 ; ahn8_exec.c:377      LDI16 RP0,0
.org 0x6DF8
    LDI16 RP1,0x000E ; ahn8_exec.c:379      LDI16 RP1,14
.org 0x6DFC
    ADD16 RP3,RP1 ; ahn8_exec.c:380      ADD16 RP3,RP1
.org 0x6DFE
    RET ; ahn8_exec.c:381      RET
.org 0x6DFF
    LDI16 RP1,0x0012 ; ahn8_exec.c:385      LDI16 RP1,18
.org 0x6E03
    SUB16 RP3,RP1 ; ahn8_exec.c:386      SUB16 RP3,RP1
.org 0x6E05
    LDI16 RP1,0xA000 ; ahn8_exec.c:387      LDI16 RP1,0xA000
.org 0x6E09
    CMP16 RP3,RP1 ; ahn8_exec.c:388      CMP16 RP3,RP1
.org 0x6E0B
    BHS +3 ; ahn8_exec.c:389      BHS +3
.org 0x6E0D
    JMP 0x72DF ; ahn8_exec.c:390      JMP __frame_fault
.org 0x6E10
    LDS16 RP0,[SP+6] ; ahn8_exec.c:391      LDS16 RP0,[SP+6]
.org 0x6E13
    STXI16 [RP3+0],RP0 ; ahn8_exec.c:392      STXI16 [RP3+0],RP0
.org 0x6E16
    LDS16 RP0,[SP+4] ; ahn8_exec.c:393      LDS16 RP0,[SP+4]
.org 0x6E19
    STXI16 [RP3+2],RP0 ; ahn8_exec.c:394      STXI16 [RP3+2],RP0
.org 0x6E1C
    LDS16 RP0,[SP+2] ; ahn8_exec.c:395      LDS16 RP0,[SP+2]
.org 0x6E1F
    STXI16 [RP3+4],RP0 ; ahn8_exec.c:396      STXI16 [RP3+4],RP0
.org 0x6E22
    LDI16 RP0,0x0000 ; ahn8_exec.c:400      LDI16 RP0,0x0000
.org 0x6E26
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:401      STXI16 [RP3+8],RP0
.org 0x6E29
    LDI16 RP0,0x0010 ; ahn8_exec.c:408      LDI16 RP0,0x0010
.org 0x6E2D
    PUSH16 RP0 ; ahn8_exec.c:409      PUSH16 RP0
.org 0x6E2F
    CALL 0x6C88 ; ahn8_exec.c:410      CALL fn_exact_57
.org 0x6E32
    ADJSP +2 ; ahn8_exec.c:411      ADJSP +2
.org 0x6E34
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:412      STXI16 [RP3+6],RP0
.org 0x6E37
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:413      LDXI16 RP0,[RP3+6]
.org 0x6E3A
    OR R0,R1 ; ahn8_exec.c:414      OR R0,R1
.org 0x6E3C
    BEQ +6 ; ahn8_exec.c:415      BEQ L_65
.org 0x6E3E
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:417      LDXI16 RP0,[RP3+6]
.org 0x6E41
    JMP 0x72D8 ; ahn8_exec.c:418      JMP L_56
.org 0x6E44
    LDI16 RP0,0x9075 ; ahn8_exec.c:421      LDI16 RP0,g_chunk_0
.org 0x6E48
    LDX R0,[RP0] ; ahn8_exec.c:422      LDX R0,[RP0]
.org 0x6E4A
    LDI R1,0x00 ; ahn8_exec.c:423      LDI R1,0
.org 0x6E4D
    LDI16 RP1,0x0041 ; ahn8_exec.c:424      LDI16 RP1,0x0041
.org 0x6E51
    CMP16 RP0,RP1 ; ahn8_exec.c:425      CMP16 RP0,RP1
.org 0x6E53
    BNE +39 ; ahn8_exec.c:426      BNE L_77
.org 0x6E55
    LDI16 RP0,0x9075 ; ahn8_exec.c:428      LDI16 RP0,g_chunk_0
.org 0x6E59
    INC16 RP0 ; ahn8_exec.c:429      INC16 RP0
.org 0x6E5B
    LDX R0,[RP0] ; ahn8_exec.c:430      LDX R0,[RP0]
.org 0x6E5D
    LDI R1,0x00 ; ahn8_exec.c:431      LDI R1,0
.org 0x6E60
    LDI16 RP1,0x0038 ; ahn8_exec.c:432      LDI16 RP1,0x0038
.org 0x6E64
    CMP16 RP0,RP1 ; ahn8_exec.c:433      CMP16 RP0,RP1
.org 0x6E66
    LDI16 RP0,0x0001 ; ahn8_exec.c:434      LDI16 RP0,1
.org 0x6E6A
    BNE +4 ; ahn8_exec.c:435      BNE +4
.org 0x6E6C
    LDI16 RP0,0x0000 ; ahn8_exec.c:436      LDI16 RP0,0
.org 0x6E70
    OR R0,R1 ; ahn8_exec.c:437      OR R0,R1
.org 0x6E72
    LDI16 RP0,0x0000 ; ahn8_exec.c:438      LDI16 RP0,0
.org 0x6E76
    BEQ +2 ; ahn8_exec.c:439      BEQ +2
.org 0x6E78
    INC16 RP0 ; ahn8_exec.c:440      INC16 RP0
.org 0x6E7A
    JR +4 ; ahn8_exec.c:441      JR L_78
.org 0x6E7C
    LDI16 RP0,0x0001 ; ahn8_exec.c:443      LDI16 RP0,1
.org 0x6E80
    OR R0,R1 ; ahn8_exec.c:445      OR R0,R1
.org 0x6E82
    BNE +41 ; ahn8_exec.c:446      BNE L_75
.org 0x6E84
    LDI16 RP0,0x9075 ; ahn8_exec.c:448      LDI16 RP0,g_chunk_0
.org 0x6E88
    INC16 RP0 ; ahn8_exec.c:449      INC16 RP0
.org 0x6E8A
    INC16 RP0 ; ahn8_exec.c:450      INC16 RP0
.org 0x6E8C
    LDX R0,[RP0] ; ahn8_exec.c:451      LDX R0,[RP0]
.org 0x6E8E
    LDI R1,0x00 ; ahn8_exec.c:452      LDI R1,0
.org 0x6E91
    LDI16 RP1,0x0058 ; ahn8_exec.c:453      LDI16 RP1,0x0058
.org 0x6E95
    CMP16 RP0,RP1 ; ahn8_exec.c:454      CMP16 RP0,RP1
.org 0x6E97
    LDI16 RP0,0x0001 ; ahn8_exec.c:455      LDI16 RP0,1
.org 0x6E9B
    BNE +4 ; ahn8_exec.c:456      BNE +4
.org 0x6E9D
    LDI16 RP0,0x0000 ; ahn8_exec.c:457      LDI16 RP0,0
.org 0x6EA1
    OR R0,R1 ; ahn8_exec.c:458      OR R0,R1
.org 0x6EA3
    LDI16 RP0,0x0000 ; ahn8_exec.c:459      LDI16 RP0,0
.org 0x6EA7
    BEQ +2 ; ahn8_exec.c:460      BEQ +2
.org 0x6EA9
    INC16 RP0 ; ahn8_exec.c:461      INC16 RP0
.org 0x6EAB
    JR +4 ; ahn8_exec.c:462      JR L_76
.org 0x6EAD
    LDI16 RP0,0x0001 ; ahn8_exec.c:464      LDI16 RP0,1
.org 0x6EB1
    OR R0,R1 ; ahn8_exec.c:466      OR R0,R1
.org 0x6EB3
    BNE +43 ; ahn8_exec.c:467      BNE L_73
.org 0x6EB5
    LDI16 RP0,0x9075 ; ahn8_exec.c:469      LDI16 RP0,g_chunk_0
.org 0x6EB9
    LDI16 RP1,0x0005 ; ahn8_exec.c:470      LDI16 RP1,0x0005
.org 0x6EBD
    ADD16 RP0,RP1 ; ahn8_exec.c:471      ADD16 RP0,RP1
.org 0x6EBF
    LDX R0,[RP0] ; ahn8_exec.c:472      LDX R0,[RP0]
.org 0x6EC1
    LDI R1,0x00 ; ahn8_exec.c:473      LDI R1,0
.org 0x6EC4
    LDI16 RP1,0x0001 ; ahn8_exec.c:474      LDI16 RP1,0x0001
.org 0x6EC8
    CMP16 RP0,RP1 ; ahn8_exec.c:475      CMP16 RP0,RP1
.org 0x6ECA
    LDI16 RP0,0x0001 ; ahn8_exec.c:476      LDI16 RP0,1
.org 0x6ECE
    BNE +4 ; ahn8_exec.c:477      BNE +4
.org 0x6ED0
    LDI16 RP0,0x0000 ; ahn8_exec.c:478      LDI16 RP0,0
.org 0x6ED4
    OR R0,R1 ; ahn8_exec.c:479      OR R0,R1
.org 0x6ED6
    LDI16 RP0,0x0000 ; ahn8_exec.c:480      LDI16 RP0,0
.org 0x6EDA
    BEQ +2 ; ahn8_exec.c:481      BEQ +2
.org 0x6EDC
    INC16 RP0 ; ahn8_exec.c:482      INC16 RP0
.org 0x6EDE
    JR +4 ; ahn8_exec.c:483      JR L_74
.org 0x6EE0
    LDI16 RP0,0x0001 ; ahn8_exec.c:485      LDI16 RP0,1
.org 0x6EE4
    OR R0,R1 ; ahn8_exec.c:487      OR R0,R1
.org 0x6EE6
    BNE +39 ; ahn8_exec.c:488      BNE L_71
.org 0x6EE8
    LDI16 RP0,0x000A ; ahn8_exec.c:490      LDI16 RP0,0x000A
.org 0x6EEC
    PUSH16 RP0 ; ahn8_exec.c:491      PUSH16 RP0
.org 0x6EEE
    CALL 0x6C31 ; ahn8_exec.c:492      CALL fn_hword_55
.org 0x6EF1
    ADJSP +2 ; ahn8_exec.c:493      ADJSP +2
.org 0x6EF3
    LDI16 RP1,0x1000 ; ahn8_exec.c:494      LDI16 RP1,0x1000
.org 0x6EF7
    CMP16 RP0,RP1 ; ahn8_exec.c:495      CMP16 RP0,RP1
.org 0x6EF9
    LDI16 RP0,0x0001 ; ahn8_exec.c:496      LDI16 RP0,1
.org 0x6EFD
    BNE +4 ; ahn8_exec.c:497      BNE +4
.org 0x6EFF
    LDI16 RP0,0x0000 ; ahn8_exec.c:498      LDI16 RP0,0
.org 0x6F03
    OR R0,R1 ; ahn8_exec.c:499      OR R0,R1
.org 0x6F05
    LDI16 RP0,0x0000 ; ahn8_exec.c:500      LDI16 RP0,0
.org 0x6F09
    BEQ +2 ; ahn8_exec.c:501      BEQ +2
.org 0x6F0B
    INC16 RP0 ; ahn8_exec.c:502      INC16 RP0
.org 0x6F0D
    JR +4 ; ahn8_exec.c:503      JR L_72
.org 0x6F0F
    LDI16 RP0,0x0001 ; ahn8_exec.c:505      LDI16 RP0,1
.org 0x6F13
    OR R0,R1 ; ahn8_exec.c:507      OR R0,R1
.org 0x6F15
    BNE +23 ; ahn8_exec.c:508      BNE L_69
.org 0x6F17
    LDI16 RP0,0x000E ; ahn8_exec.c:510      LDI16 RP0,0x000E
.org 0x6F1B
    PUSH16 RP0 ; ahn8_exec.c:511      PUSH16 RP0
.org 0x6F1D
    CALL 0x6C31 ; ahn8_exec.c:512      CALL fn_hword_55
.org 0x6F20
    ADJSP +2 ; ahn8_exec.c:513      ADJSP +2
.org 0x6F22
    OR R0,R1 ; ahn8_exec.c:514      OR R0,R1
.org 0x6F24
    LDI16 RP0,0x0000 ; ahn8_exec.c:515      LDI16 RP0,0
.org 0x6F28
    BEQ +2 ; ahn8_exec.c:516      BEQ +2
.org 0x6F2A
    INC16 RP0 ; ahn8_exec.c:517      INC16 RP0
.org 0x6F2C
    JR +4 ; ahn8_exec.c:518      JR L_70
.org 0x6F2E
    LDI16 RP0,0x0001 ; ahn8_exec.c:520      LDI16 RP0,1
.org 0x6F32
    OR R0,R1 ; ahn8_exec.c:522      OR R0,R1
.org 0x6F34
    BEQ +7 ; ahn8_exec.c:523      BEQ L_67
.org 0x6F36
    LDI16 RP0,0x0105 ; ahn8_exec.c:526      LDI16 RP0,0x0105
.org 0x6F3A
    JMP 0x72D8 ; ahn8_exec.c:527      JMP L_56
.org 0x6F3D
    LDI16 RP0,0x9075 ; ahn8_exec.c:530      LDI16 RP0,g_chunk_0
.org 0x6F41
    LDI16 RP1,0x0003 ; ahn8_exec.c:531      LDI16 RP1,0x0003
.org 0x6F45
    ADD16 RP0,RP1 ; ahn8_exec.c:532      ADD16 RP0,RP1
.org 0x6F47
    LDX R0,[RP0] ; ahn8_exec.c:533      LDX R0,[RP0]
.org 0x6F49
    LDI R1,0x00 ; ahn8_exec.c:534      LDI R1,0
.org 0x6F4C
    LDI16 RP1,0x0031 ; ahn8_exec.c:535      LDI16 RP1,0x0031
.org 0x6F50
    CMP16 RP0,RP1 ; ahn8_exec.c:536      CMP16 RP0,RP1
.org 0x6F52
    BNE +43 ; ahn8_exec.c:537      BNE L_85
.org 0x6F54
    LDI16 RP0,0x9075 ; ahn8_exec.c:539      LDI16 RP0,g_chunk_0
.org 0x6F58
    LDI16 RP1,0x0004 ; ahn8_exec.c:540      LDI16 RP1,0x0004
.org 0x6F5C
    ADD16 RP0,RP1 ; ahn8_exec.c:541      ADD16 RP0,RP1
.org 0x6F5E
    LDX R0,[RP0] ; ahn8_exec.c:542      LDX R0,[RP0]
.org 0x6F60
    LDI R1,0x00 ; ahn8_exec.c:543      LDI R1,0
.org 0x6F63
    LDI16 RP1,0x0001 ; ahn8_exec.c:544      LDI16 RP1,0x0001
.org 0x6F67
    CMP16 RP0,RP1 ; ahn8_exec.c:545      CMP16 RP0,RP1
.org 0x6F69
    LDI16 RP0,0x0001 ; ahn8_exec.c:546      LDI16 RP0,1
.org 0x6F6D
    BEQ +4 ; ahn8_exec.c:547      BEQ +4
.org 0x6F6F
    LDI16 RP0,0x0000 ; ahn8_exec.c:548      LDI16 RP0,0
.org 0x6F73
    OR R0,R1 ; ahn8_exec.c:549      OR R0,R1
.org 0x6F75
    LDI16 RP0,0x0000 ; ahn8_exec.c:550      LDI16 RP0,0
.org 0x6F79
    BEQ +2 ; ahn8_exec.c:551      BEQ +2
.org 0x6F7B
    INC16 RP0 ; ahn8_exec.c:552      INC16 RP0
.org 0x6F7D
    JR +4 ; ahn8_exec.c:553      JR L_86
.org 0x6F7F
    LDI16 RP0,0x0000 ; ahn8_exec.c:555      LDI16 RP0,0
.org 0x6F83
    OR R0,R1 ; ahn8_exec.c:557      OR R0,R1
.org 0x6F85
    BEQ +43 ; ahn8_exec.c:558      BEQ L_83
.org 0x6F87
    LDI16 RP0,0x9075 ; ahn8_exec.c:560      LDI16 RP0,g_chunk_0
.org 0x6F8B
    LDI16 RP1,0x0006 ; ahn8_exec.c:561      LDI16 RP1,0x0006
.org 0x6F8F
    ADD16 RP0,RP1 ; ahn8_exec.c:562      ADD16 RP0,RP1
.org 0x6F91
    LDX R0,[RP0] ; ahn8_exec.c:563      LDX R0,[RP0]
.org 0x6F93
    LDI R1,0x00 ; ahn8_exec.c:564      LDI R1,0
.org 0x6F96
    LDI16 RP1,0x0001 ; ahn8_exec.c:565      LDI16 RP1,0x0001
.org 0x6F9A
    CMP16 RP0,RP1 ; ahn8_exec.c:566      CMP16 RP0,RP1
.org 0x6F9C
    LDI16 RP0,0x0001 ; ahn8_exec.c:567      LDI16 RP0,1
.org 0x6FA0
    BLE +4 ; ahn8_exec.c:568      BLE +4
.org 0x6FA2
    LDI16 RP0,0x0000 ; ahn8_exec.c:569      LDI16 RP0,0
.org 0x6FA6
    OR R0,R1 ; ahn8_exec.c:570      OR R0,R1
.org 0x6FA8
    LDI16 RP0,0x0000 ; ahn8_exec.c:571      LDI16 RP0,0
.org 0x6FAC
    BEQ +2 ; ahn8_exec.c:572      BEQ +2
.org 0x6FAE
    INC16 RP0 ; ahn8_exec.c:573      INC16 RP0
.org 0x6FB0
    JR +4 ; ahn8_exec.c:574      JR L_84
.org 0x6FB2
    LDI16 RP0,0x0000 ; ahn8_exec.c:576      LDI16 RP0,0
.org 0x6FB6
    OR R0,R1 ; ahn8_exec.c:578      OR R0,R1
.org 0x6FB8
    BEQ +37 ; ahn8_exec.c:579      BEQ L_81
.org 0x6FBA
    LDI16 RP0,0x9075 ; ahn8_exec.c:581      LDI16 RP0,g_chunk_0
.org 0x6FBE
    LDI16 RP1,0x0007 ; ahn8_exec.c:582      LDI16 RP1,0x0007
.org 0x6FC2
    ADD16 RP0,RP1 ; ahn8_exec.c:583      ADD16 RP0,RP1
.org 0x6FC4
    LDX R0,[RP0] ; ahn8_exec.c:584      LDX R0,[RP0]
.org 0x6FC6
    LDI R1,0x00 ; ahn8_exec.c:585      LDI R1,0
.org 0x6FC9
    OR R0,R1 ; ahn8_exec.c:586      OR R0,R1
.org 0x6FCB
    LDI16 RP0,0x0000 ; ahn8_exec.c:587      LDI16 RP0,0
.org 0x6FCF
    BNE +2 ; ahn8_exec.c:588      BNE +2
.org 0x6FD1
    INC16 RP0 ; ahn8_exec.c:589      INC16 RP0
.org 0x6FD3
    OR R0,R1 ; ahn8_exec.c:590      OR R0,R1
.org 0x6FD5
    LDI16 RP0,0x0000 ; ahn8_exec.c:591      LDI16 RP0,0
.org 0x6FD9
    BEQ +2 ; ahn8_exec.c:592      BEQ +2
.org 0x6FDB
    INC16 RP0 ; ahn8_exec.c:593      INC16 RP0
.org 0x6FDD
    JR +4 ; ahn8_exec.c:594      JR L_82
.org 0x6FDF
    LDI16 RP0,0x0000 ; ahn8_exec.c:596      LDI16 RP0,0
.org 0x6FE3
    OR R0,R1 ; ahn8_exec.c:598      OR R0,R1
.org 0x6FE5
    BEQ +10 ; ahn8_exec.c:599      BEQ L_79
.org 0x6FE7
    LDI16 RP0,0x0000 ; ahn8_exec.c:601      LDI16 RP0,0x0000
.org 0x6FEB
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:602      STXI16 [RP3+8],RP0
.org 0x6FEE
    JMP 0x711E ; ahn8_exec.c:603      JMP L_80
.org 0x6FF1
    LDI16 RP0,0x9075 ; ahn8_exec.c:606      LDI16 RP0,g_chunk_0
.org 0x6FF5
    LDI16 RP1,0x0003 ; ahn8_exec.c:607      LDI16 RP1,0x0003
.org 0x6FF9
    ADD16 RP0,RP1 ; ahn8_exec.c:608      ADD16 RP0,RP1
.org 0x6FFB
    LDX R0,[RP0] ; ahn8_exec.c:609      LDX R0,[RP0]
.org 0x6FFD
    LDI R1,0x00 ; ahn8_exec.c:610      LDI R1,0
.org 0x7000
    LDI16 RP1,0x0032 ; ahn8_exec.c:611      LDI16 RP1,0x0032
.org 0x7004
    CMP16 RP0,RP1 ; ahn8_exec.c:612      CMP16 RP0,RP1
.org 0x7006
    BNE +43 ; ahn8_exec.c:613      BNE L_95
.org 0x7008
    LDI16 RP0,0x9075 ; ahn8_exec.c:615      LDI16 RP0,g_chunk_0
.org 0x700C
    LDI16 RP1,0x0004 ; ahn8_exec.c:616      LDI16 RP1,0x0004
.org 0x7010
    ADD16 RP0,RP1 ; ahn8_exec.c:617      ADD16 RP0,RP1
.org 0x7012
    LDX R0,[RP0] ; ahn8_exec.c:618      LDX R0,[RP0]
.org 0x7014
    LDI R1,0x00 ; ahn8_exec.c:619      LDI R1,0
.org 0x7017
    LDI16 RP1,0x0002 ; ahn8_exec.c:620      LDI16 RP1,0x0002
.org 0x701B
    CMP16 RP0,RP1 ; ahn8_exec.c:621      CMP16 RP0,RP1
.org 0x701D
    LDI16 RP0,0x0001 ; ahn8_exec.c:622      LDI16 RP0,1
.org 0x7021
    BEQ +4 ; ahn8_exec.c:623      BEQ +4
.org 0x7023
    LDI16 RP0,0x0000 ; ahn8_exec.c:624      LDI16 RP0,0
.org 0x7027
    OR R0,R1 ; ahn8_exec.c:625      OR R0,R1
.org 0x7029
    LDI16 RP0,0x0000 ; ahn8_exec.c:626      LDI16 RP0,0
.org 0x702D
    BEQ +2 ; ahn8_exec.c:627      BEQ +2
.org 0x702F
    INC16 RP0 ; ahn8_exec.c:628      INC16 RP0
.org 0x7031
    JR +4 ; ahn8_exec.c:629      JR L_96
.org 0x7033
    LDI16 RP0,0x0000 ; ahn8_exec.c:631      LDI16 RP0,0
.org 0x7037
    OR R0,R1 ; ahn8_exec.c:633      OR R0,R1
.org 0x7039
    BEQ +43 ; ahn8_exec.c:634      BEQ L_93
.org 0x703B
    LDI16 RP0,0x9075 ; ahn8_exec.c:636      LDI16 RP0,g_chunk_0
.org 0x703F
    LDI16 RP1,0x0006 ; ahn8_exec.c:637      LDI16 RP1,0x0006
.org 0x7043
    ADD16 RP0,RP1 ; ahn8_exec.c:638      ADD16 RP0,RP1
.org 0x7045
    LDX R0,[RP0] ; ahn8_exec.c:639      LDX R0,[RP0]
.org 0x7047
    LDI R1,0x00 ; ahn8_exec.c:640      LDI R1,0
.org 0x704A
    LDI16 RP1,0x0003 ; ahn8_exec.c:641      LDI16 RP1,0x0003
.org 0x704E
    CMP16 RP0,RP1 ; ahn8_exec.c:642      CMP16 RP0,RP1
.org 0x7050
    LDI16 RP0,0x0001 ; ahn8_exec.c:643      LDI16 RP0,1
.org 0x7054
    BEQ +4 ; ahn8_exec.c:644      BEQ +4
.org 0x7056
    LDI16 RP0,0x0000 ; ahn8_exec.c:645      LDI16 RP0,0
.org 0x705A
    OR R0,R1 ; ahn8_exec.c:646      OR R0,R1
.org 0x705C
    LDI16 RP0,0x0000 ; ahn8_exec.c:647      LDI16 RP0,0
.org 0x7060
    BEQ +2 ; ahn8_exec.c:648      BEQ +2
.org 0x7062
    INC16 RP0 ; ahn8_exec.c:649      INC16 RP0
.org 0x7064
    JR +4 ; ahn8_exec.c:650      JR L_94
.org 0x7066
    LDI16 RP0,0x0000 ; ahn8_exec.c:652      LDI16 RP0,0
.org 0x706A
    OR R0,R1 ; ahn8_exec.c:654      OR R0,R1
.org 0x706C
    BEQ +43 ; ahn8_exec.c:655      BEQ L_91
.org 0x706E
    LDI16 RP0,0x9075 ; ahn8_exec.c:657      LDI16 RP0,g_chunk_0
.org 0x7072
    LDI16 RP1,0x0007 ; ahn8_exec.c:658      LDI16 RP1,0x0007
.org 0x7076
    ADD16 RP0,RP1 ; ahn8_exec.c:659      ADD16 RP0,RP1
.org 0x7078
    LDX R0,[RP0] ; ahn8_exec.c:660      LDX R0,[RP0]
.org 0x707A
    LDI R1,0x00 ; ahn8_exec.c:661      LDI R1,0
.org 0x707D
    LDI16 RP1,0x0001 ; ahn8_exec.c:662      LDI16 RP1,0x0001
.org 0x7081
    CMP16 RP0,RP1 ; ahn8_exec.c:663      CMP16 RP0,RP1
.org 0x7083
    LDI16 RP0,0x0001 ; ahn8_exec.c:664      LDI16 RP0,1
.org 0x7087
    BGE +4 ; ahn8_exec.c:665      BGE +4
.org 0x7089
    LDI16 RP0,0x0000 ; ahn8_exec.c:666      LDI16 RP0,0
.org 0x708D
    OR R0,R1 ; ahn8_exec.c:667      OR R0,R1
.org 0x708F
    LDI16 RP0,0x0000 ; ahn8_exec.c:668      LDI16 RP0,0
.org 0x7093
    BEQ +2 ; ahn8_exec.c:669      BEQ +2
.org 0x7095
    INC16 RP0 ; ahn8_exec.c:670      INC16 RP0
.org 0x7097
    JR +4 ; ahn8_exec.c:671      JR L_92
.org 0x7099
    LDI16 RP0,0x0000 ; ahn8_exec.c:673      LDI16 RP0,0
.org 0x709D
    OR R0,R1 ; ahn8_exec.c:675      OR R0,R1
.org 0x709F
    BEQ +43 ; ahn8_exec.c:676      BEQ L_89
.org 0x70A1
    LDI16 RP0,0x9075 ; ahn8_exec.c:678      LDI16 RP0,g_chunk_0
.org 0x70A5
    LDI16 RP1,0x0007 ; ahn8_exec.c:679      LDI16 RP1,0x0007
.org 0x70A9
    ADD16 RP0,RP1 ; ahn8_exec.c:680      ADD16 RP0,RP1
.org 0x70AB
    LDX R0,[RP0] ; ahn8_exec.c:681      LDX R0,[RP0]
.org 0x70AD
    LDI R1,0x00 ; ahn8_exec.c:682      LDI R1,0
.org 0x70B0
    LDI16 RP1,0x0020 ; ahn8_exec.c:683      LDI16 RP1,0x0020
.org 0x70B4
    CMP16 RP0,RP1 ; ahn8_exec.c:684      CMP16 RP0,RP1
.org 0x70B6
    LDI16 RP0,0x0001 ; ahn8_exec.c:685      LDI16 RP0,1
.org 0x70BA
    BLE +4 ; ahn8_exec.c:686      BLE +4
.org 0x70BC
    LDI16 RP0,0x0000 ; ahn8_exec.c:687      LDI16 RP0,0
.org 0x70C0
    OR R0,R1 ; ahn8_exec.c:688      OR R0,R1
.org 0x70C2
    LDI16 RP0,0x0000 ; ahn8_exec.c:689      LDI16 RP0,0
.org 0x70C6
    BEQ +2 ; ahn8_exec.c:690      BEQ +2
.org 0x70C8
    INC16 RP0 ; ahn8_exec.c:691      INC16 RP0
.org 0x70CA
    JR +4 ; ahn8_exec.c:692      JR L_90
.org 0x70CC
    LDI16 RP0,0x0000 ; ahn8_exec.c:694      LDI16 RP0,0
.org 0x70D0
    OR R0,R1 ; ahn8_exec.c:696      OR R0,R1
.org 0x70D2
    BEQ +67 ; ahn8_exec.c:697      BEQ L_87
.org 0x70D4
    LDI16 RP0,0x9075 ; ahn8_exec.c:700      LDI16 RP0,g_chunk_0
.org 0x70D8
    LDI16 RP1,0x0007 ; ahn8_exec.c:701      LDI16 RP1,0x0007
.org 0x70DC
    ADD16 RP0,RP1 ; ahn8_exec.c:702      ADD16 RP0,RP1
.org 0x70DE
    LDX R0,[RP0] ; ahn8_exec.c:703      LDX R0,[RP0]
.org 0x70E0
    LDI R1,0x00 ; ahn8_exec.c:704      LDI R1,0
.org 0x70E3
    STXI16 [RP3+8],RP0 ; ahn8_exec.c:705      STXI16 [RP3+8],RP0
.org 0x70E6
    CALL 0x0F88 ; ahn8_exec.c:707      CALL c_61686E385F62696F735F76657273696F6E
.org 0x70E9
    LDI16 RP1,0x0103 ; ahn8_exec.c:708      LDI16 RP1,0x0103
.org 0x70ED
    CMP16 RP0,RP1 ; ahn8_exec.c:709      CMP16 RP0,RP1
.org 0x70EF
    BHS +7 ; ahn8_exec.c:710      BHS L_98
.org 0x70F1
    LDI16 RP0,0x010C ; ahn8_exec.c:712      LDI16 RP0,0x010C
.org 0x70F5
    JMP 0x72D8 ; ahn8_exec.c:713      JMP L_56
.org 0x70F8
    CALL 0x0F8B ; ahn8_exec.c:716      CALL c_61686E385F62616E6B5F636F756E74
.org 0x70FB
    PUSH16 RP0 ; ahn8_exec.c:717      PUSH16 RP0
.org 0x70FD
    LDI16 RP0,0x0070 ; ahn8_exec.c:718      LDI16 RP0,0x0070
.org 0x7101
    LDXI16 RP1,[RP3+8] ; ahn8_exec.c:719      LDXI16 RP1,[RP3+8]
.org 0x7104
    ADD16 RP0,RP1 ; ahn8_exec.c:720      ADD16 RP0,RP1
.org 0x7106
    MOV16 RP1,RP0 ; ahn8_exec.c:721      MOV16 RP1,RP0
.org 0x7108
    POP16 RP0 ; ahn8_exec.c:722      POP16 RP0
.org 0x710A
    CMP16 RP0,RP1 ; ahn8_exec.c:723      CMP16 RP0,RP1
.org 0x710C
    BHS +7 ; ahn8_exec.c:724      BHS L_100
.org 0x710E
    LDI16 RP0,0x010D ; ahn8_exec.c:726      LDI16 RP0,0x010D
.org 0x7112
    JMP 0x72D8 ; ahn8_exec.c:727      JMP L_56
.org 0x7115
    JR +7 ; ahn8_exec.c:730      JR L_88
.org 0x7117
    LDI16 RP0,0x0105 ; ahn8_exec.c:733      LDI16 RP0,0x0105
.org 0x711B
    JMP 0x72D8 ; ahn8_exec.c:734      JMP L_56
.org 0x711E
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:738      LDXI16 RP0,[RP3+2]
.org 0x7121
    PUSH16 RP0 ; ahn8_exec.c:739      PUSH16 RP0
.org 0x7123
    LDI16 RP0,0x0008 ; ahn8_exec.c:740      LDI16 RP0,0x0008
.org 0x7127
    PUSH16 RP0 ; ahn8_exec.c:741      PUSH16 RP0
.org 0x7129
    CALL 0x6C31 ; ahn8_exec.c:742      CALL fn_hword_55
.org 0x712C
    ADJSP +2 ; ahn8_exec.c:743      ADJSP +2
.org 0x712E
    POP16 RP1 ; ahn8_exec.c:744      POP16 RP1
.org 0x7130
    STX16 [RP1],RP0 ; ahn8_exec.c:745      STX16 [RP1],RP0
.org 0x7132
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:746      LDXI16 RP0,[RP3+4]
.org 0x7135
    PUSH16 RP0 ; ahn8_exec.c:747      PUSH16 RP0
.org 0x7137
    LDI16 RP0,0x000C ; ahn8_exec.c:748      LDI16 RP0,0x000C
.org 0x713B
    PUSH16 RP0 ; ahn8_exec.c:749      PUSH16 RP0
.org 0x713D
    CALL 0x6C31 ; ahn8_exec.c:750      CALL fn_hword_55
.org 0x7140
    ADJSP +2 ; ahn8_exec.c:751      ADJSP +2
.org 0x7142
    POP16 RP1 ; ahn8_exec.c:752      POP16 RP1
.org 0x7144
    STX16 [RP1],RP0 ; ahn8_exec.c:753      STX16 [RP1],RP0
.org 0x7146
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:755      LDXI16 RP0,[RP3+2]
.org 0x7149
    LDX16 RP0,[RP0] ; ahn8_exec.c:756      LDX16 RP0,[RP0]
.org 0x714B
    OR R0,R1 ; ahn8_exec.c:757      OR R0,R1
.org 0x714D
    LDI16 RP0,0x0000 ; ahn8_exec.c:758      LDI16 RP0,0
.org 0x7151
    BNE +2 ; ahn8_exec.c:759      BNE +2
.org 0x7153
    INC16 RP0 ; ahn8_exec.c:760      INC16 RP0
.org 0x7155
    OR R0,R1 ; ahn8_exec.c:761      OR R0,R1
.org 0x7157
    BNE +33 ; ahn8_exec.c:762      BNE L_104
.org 0x7159
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:764      LDXI16 RP0,[RP3+2]
.org 0x715C
    LDX16 RP0,[RP0] ; ahn8_exec.c:765      LDX16 RP0,[RP0]
.org 0x715E
    LDI16 RP1,0x7000 ; ahn8_exec.c:766      LDI16 RP1,0x7000
.org 0x7162
    CMP16 RP0,RP1 ; ahn8_exec.c:767      CMP16 RP0,RP1
.org 0x7164
    LDI16 RP0,0x0001 ; ahn8_exec.c:768      LDI16 RP0,1
.org 0x7168
    BHI +4 ; ahn8_exec.c:769      BHI +4
.org 0x716A
    LDI16 RP0,0x0000 ; ahn8_exec.c:770      LDI16 RP0,0
.org 0x716E
    OR R0,R1 ; ahn8_exec.c:771      OR R0,R1
.org 0x7170
    LDI16 RP0,0x0000 ; ahn8_exec.c:772      LDI16 RP0,0
.org 0x7174
    BEQ +2 ; ahn8_exec.c:773      BEQ +2
.org 0x7176
    INC16 RP0 ; ahn8_exec.c:774      INC16 RP0
.org 0x7178
    JR +4 ; ahn8_exec.c:775      JR L_105
.org 0x717A
    LDI16 RP0,0x0001 ; ahn8_exec.c:777      LDI16 RP0,1
.org 0x717E
    OR R0,R1 ; ahn8_exec.c:779      OR R0,R1
.org 0x7180
    BEQ +7 ; ahn8_exec.c:780      BEQ L_102
.org 0x7182
    LDI16 RP0,0x0105 ; ahn8_exec.c:782      LDI16 RP0,0x0105
.org 0x7186
    JMP 0x72D8 ; ahn8_exec.c:783      JMP L_56
.org 0x7189
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:786      LDXI16 RP0,[RP3+8]
.org 0x718C
    MOV R1,R0 ; ahn8_exec.c:787      MOV R1,R0
.org 0x718E
    LDI R0,0x00 ; ahn8_exec.c:788      LDI R0,0
.org 0x7191
    LDI R2,0x04 ; ahn8_exec.c:789      LDI R2,4
.org 0x7194
    SHL R0 ; ahn8_exec.c:791      SHL R0
.org 0x7196
    RCL R1 ; ahn8_exec.c:792      RCL R1
.org 0x7198
    DEC R2 ; ahn8_exec.c:793      DEC R2
.org 0x719A
    BNE -8 ; ahn8_exec.c:794      BNE L_106
.org 0x719C
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:795      STXI16 [RP3+12],RP0
.org 0x719F
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:796      LDXI16 RP0,[RP3+8]
.org 0x71A2
    LDI R2,0x04 ; ahn8_exec.c:797      LDI R2,4
.org 0x71A5
    SHR R1 ; ahn8_exec.c:799      SHR R1
.org 0x71A7
    RCR R0 ; ahn8_exec.c:800      RCR R0
.org 0x71A9
    DEC R2 ; ahn8_exec.c:801      DEC R2
.org 0x71AB
    BNE -8 ; ahn8_exec.c:802      BNE L_107
.org 0x71AD
    STXI16 [RP3+14],RP0 ; ahn8_exec.c:803      STXI16 [RP3+14],RP0
.org 0x71B0
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:805      LDXI16 RP0,[RP3+2]
.org 0x71B3
    LDX16 RP0,[RP0] ; ahn8_exec.c:806      LDX16 RP0,[RP0]
.org 0x71B5
    LDI16 RP1,0x0010 ; ahn8_exec.c:807      LDI16 RP1,0x0010
.org 0x71B9
    ADD16 RP0,RP1 ; ahn8_exec.c:808      ADD16 RP0,RP1
.org 0x71BB
    PUSH16 RP0 ; ahn8_exec.c:809      PUSH16 RP0
.org 0x71BD
    LDXI16 RP0,[RP3+8] ; ahn8_exec.c:810      LDXI16 RP0,[RP3+8]
.org 0x71C0
    SHL R0 ; ahn8_exec.c:811      SHL R0
.org 0x71C2
    RCL R1 ; ahn8_exec.c:812      RCL R1
.org 0x71C4
    MOV16 RP1,RP0 ; ahn8_exec.c:813      MOV16 RP1,RP0
.org 0x71C6
    POP16 RP0 ; ahn8_exec.c:814      POP16 RP0
.org 0x71C8
    ADD16 RP0,RP1 ; ahn8_exec.c:815      ADD16 RP0,RP1
.org 0x71CA
    STXI16 [RP3+16],RP0 ; ahn8_exec.c:816      STXI16 [RP3+16],RP0
.org 0x71CD
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:818      LDXI16 RP0,[RP3+12]
.org 0x71D0
    LDXI16 RP1,[RP3+16] ; ahn8_exec.c:819      LDXI16 RP1,[RP3+16]
.org 0x71D3
    ADD16 RP0,RP1 ; ahn8_exec.c:820      ADD16 RP0,RP1
.org 0x71D5
    LDXI16 RP1,[RP3+12] ; ahn8_exec.c:821      LDXI16 RP1,[RP3+12]
.org 0x71D8
    CMP16 RP0,RP1 ; ahn8_exec.c:822      CMP16 RP0,RP1
.org 0x71DA
    BHS +12 ; ahn8_exec.c:823      BHS L_108
.org 0x71DC
    LDXI16 RP0,[RP3+14] ; ahn8_exec.c:825      LDXI16 RP0,[RP3+14]
.org 0x71DF
    MOV16 RP2,RP0 ; ahn8_exec.c:826      MOV16 RP2,RP0
.org 0x71E1
    INC16 RP0 ; ahn8_exec.c:827      INC16 RP0
.org 0x71E3
    STXI16 [RP3+14],RP0 ; ahn8_exec.c:828      STXI16 [RP3+14],RP0
.org 0x71E6
    MOV16 RP0,RP2 ; ahn8_exec.c:829      MOV16 RP0,RP2
.org 0x71E8
    LDXI16 RP0,[RP3+12] ; ahn8_exec.c:832      LDXI16 RP0,[RP3+12]
.org 0x71EB
    LDXI16 RP1,[RP3+16] ; ahn8_exec.c:833      LDXI16 RP1,[RP3+16]
.org 0x71EE
    ADD16 RP0,RP1 ; ahn8_exec.c:834      ADD16 RP0,RP1
.org 0x71F0
    STXI16 [RP3+12],RP0 ; ahn8_exec.c:835      STXI16 [RP3+12],RP0
.org 0x71F3
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:837      LDXI16 RP0,[RP3+0]
.org 0x71F6
    LDI16 RP1,0x0012 ; ahn8_exec.c:838      LDI16 RP1,18
.org 0x71FA
    ADD16 RP0,RP1 ; ahn8_exec.c:839      ADD16 RP0,RP1
.org 0x71FC
    LDX16 RP0,[RP0] ; ahn8_exec.c:840      LDX16 RP0,[RP0]
.org 0x71FE
    LDXI16 RP1,[RP3+12] ; ahn8_exec.c:841      LDXI16 RP1,[RP3+12]
.org 0x7201
    CMP16 RP0,RP1 ; ahn8_exec.c:842      CMP16 RP0,RP1
.org 0x7203
    BNE +38 ; ahn8_exec.c:843      BNE L_112
.org 0x7205
    LDXI16 RP0,[RP3+0] ; ahn8_exec.c:845      LDXI16 RP0,[RP3+0]
.org 0x7208
    LDI16 RP1,0x0014 ; ahn8_exec.c:846      LDI16 RP1,20
.org 0x720C
    ADD16 RP0,RP1 ; ahn8_exec.c:847      ADD16 RP0,RP1
.org 0x720E
    LDX16 RP0,[RP0] ; ahn8_exec.c:848      LDX16 RP0,[RP0]
.org 0x7210
    LDXI16 RP1,[RP3+14] ; ahn8_exec.c:849      LDXI16 RP1,[RP3+14]
.org 0x7213
    CMP16 RP0,RP1 ; ahn8_exec.c:850      CMP16 RP0,RP1
.org 0x7215
    LDI16 RP0,0x0001 ; ahn8_exec.c:851      LDI16 RP0,1
.org 0x7219
    BNE +4 ; ahn8_exec.c:852      BNE +4
.org 0x721B
    LDI16 RP0,0x0000 ; ahn8_exec.c:853      LDI16 RP0,0
.org 0x721F
    OR R0,R1 ; ahn8_exec.c:854      OR R0,R1
.org 0x7221
    LDI16 RP0,0x0000 ; ahn8_exec.c:855      LDI16 RP0,0
.org 0x7225
    BEQ +2 ; ahn8_exec.c:856      BEQ +2
.org 0x7227
    INC16 RP0 ; ahn8_exec.c:857      INC16 RP0
.org 0x7229
    JR +4 ; ahn8_exec.c:858      JR L_113
.org 0x722B
    LDI16 RP0,0x0001 ; ahn8_exec.c:860      LDI16 RP0,1
.org 0x722F
    OR R0,R1 ; ahn8_exec.c:862      OR R0,R1
.org 0x7231
    BEQ +7 ; ahn8_exec.c:863      BEQ L_110
.org 0x7233
    LDI16 RP0,0x0105 ; ahn8_exec.c:865      LDI16 RP0,0x0105
.org 0x7237
    JMP 0x72D8 ; ahn8_exec.c:866      JMP L_56
.org 0x723A
    LDXI16 RP0,[RP3+2] ; ahn8_exec.c:869      LDXI16 RP0,[RP3+2]
.org 0x723D
    LDX16 RP0,[RP0] ; ahn8_exec.c:870      LDX16 RP0,[RP0]
.org 0x723F
    PUSH16 RP0 ; ahn8_exec.c:871      PUSH16 RP0
.org 0x7241
    LDI16 RP0,0x0000 ; ahn8_exec.c:872      LDI16 RP0,0x0000
.org 0x7245
    PUSH16 RP0 ; ahn8_exec.c:873      PUSH16 RP0
.org 0x7247
    LDXI16 RP0,[RP3+4] ; ahn8_exec.c:874      LDXI16 RP0,[RP3+4]
.org 0x724A
    LDX16 RP0,[RP0] ; ahn8_exec.c:875      LDX16 RP0,[RP0]
.org 0x724C
    PUSH16 RP0 ; ahn8_exec.c:876      PUSH16 RP0
.org 0x724E
    CALL 0x6CE7 ; ahn8_exec.c:877      CALL fn_stage_58
.org 0x7251
    ADJSP +6 ; ahn8_exec.c:878      ADJSP +6
.org 0x7253
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:879      STXI16 [RP3+6],RP0
.org 0x7256
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:880      LDXI16 RP0,[RP3+6]
.org 0x7259
    OR R0,R1 ; ahn8_exec.c:881      OR R0,R1
.org 0x725B
    BEQ +6 ; ahn8_exec.c:882      BEQ L_114
.org 0x725D
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:884      LDXI16 RP0,[RP3+6]
.org 0x7260
    JMP 0x72D8 ; ahn8_exec.c:885      JMP L_56
.org 0x7263
    LDI16 RP0,0x0000 ; ahn8_exec.c:888      LDI16 RP0,0x0000
.org 0x7267
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:889      STXI16 [RP3+10],RP0
.org 0x726A
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:891      LDXI16 RP0,[RP3+10]
.org 0x726D
    LDXI16 RP1,[RP3+8] ; ahn8_exec.c:892      LDXI16 RP1,[RP3+8]
.org 0x7270
    CMP16 RP0,RP1 ; ahn8_exec.c:893      CMP16 RP0,RP1
.org 0x7272
    BHS +90 ; ahn8_exec.c:894      BHS L_119
.org 0x7274
    LDI16 RP0,0x0002 ; ahn8_exec.c:897      LDI16 RP0,0x0002
.org 0x7278
    PUSH16 RP0 ; ahn8_exec.c:898      PUSH16 RP0
.org 0x727A
    CALL 0x6C88 ; ahn8_exec.c:899      CALL fn_exact_57
.org 0x727D
    ADJSP +2 ; ahn8_exec.c:900      ADJSP +2
.org 0x727F
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:901      STXI16 [RP3+6],RP0
.org 0x7282
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:902      LDXI16 RP0,[RP3+6]
.org 0x7285
    OR R0,R1 ; ahn8_exec.c:903      OR R0,R1
.org 0x7287
    BEQ +5 ; ahn8_exec.c:904      BEQ L_121
.org 0x7289
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:906      LDXI16 RP0,[RP3+6]
.org 0x728C
    JR +74 ; ahn8_exec.c:907      JR L_56
.org 0x728E
    LDI16 RP0,0x1000 ; ahn8_exec.c:910      LDI16 RP0,0x1000
.org 0x7292
    PUSH16 RP0 ; ahn8_exec.c:911      PUSH16 RP0
.org 0x7294
    LDI16 RP0,0x0070 ; ahn8_exec.c:912      LDI16 RP0,0x0070
.org 0x7298
    LDXI16 RP1,[RP3+10] ; ahn8_exec.c:913      LDXI16 RP1,[RP3+10]
.org 0x729B
    ADD16 RP0,RP1 ; ahn8_exec.c:914      ADD16 RP0,RP1
.org 0x729D
    PUSH16 RP0 ; ahn8_exec.c:915      PUSH16 RP0
.org 0x729F
    LDI16 RP0,0x0000 ; ahn8_exec.c:916      LDI16 RP0,0x0000
.org 0x72A3
    PUSH16 RP0 ; ahn8_exec.c:917      PUSH16 RP0
.org 0x72A5
    CALL 0x6C31 ; ahn8_exec.c:918      CALL fn_hword_55
.org 0x72A8
    ADJSP +2 ; ahn8_exec.c:919      ADJSP +2
.org 0x72AA
    PUSH16 RP0 ; ahn8_exec.c:920      PUSH16 RP0
.org 0x72AC
    CALL 0x6CE7 ; ahn8_exec.c:921      CALL fn_stage_58
.org 0x72AF
    ADJSP +6 ; ahn8_exec.c:922      ADJSP +6
.org 0x72B1
    STXI16 [RP3+6],RP0 ; ahn8_exec.c:923      STXI16 [RP3+6],RP0
.org 0x72B4
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:924      LDXI16 RP0,[RP3+6]
.org 0x72B7
    OR R0,R1 ; ahn8_exec.c:925      OR R0,R1
.org 0x72B9
    BEQ +5 ; ahn8_exec.c:926      BEQ L_123
.org 0x72BB
    LDXI16 RP0,[RP3+6] ; ahn8_exec.c:928      LDXI16 RP0,[RP3+6]
.org 0x72BE
    JR +24 ; ahn8_exec.c:929      JR L_56
.org 0x72C0
    LDXI16 RP0,[RP3+10] ; ahn8_exec.c:934      LDXI16 RP0,[RP3+10]
.org 0x72C3
    MOV16 RP2,RP0 ; ahn8_exec.c:935      MOV16 RP2,RP0
.org 0x72C5
    INC16 RP0 ; ahn8_exec.c:936      INC16 RP0
.org 0x72C7
    STXI16 [RP3+10],RP0 ; ahn8_exec.c:937      STXI16 [RP3+10],RP0
.org 0x72CA
    MOV16 RP0,RP2 ; ahn8_exec.c:938      MOV16 RP0,RP2
.org 0x72CC
    JR -100 ; ahn8_exec.c:939      JR L_117
.org 0x72CE
    LDI16 RP0,0x0000 ; ahn8_exec.c:943      LDI16 RP0,0x0000
.org 0x72D2
    JR +4 ; ahn8_exec.c:944      JR L_56
.org 0x72D4
    LDI16 RP0,0x0000 ; ahn8_exec.c:946      LDI16 RP0,0
.org 0x72D8
    LDI16 RP1,0x0012 ; ahn8_exec.c:948      LDI16 RP1,18
.org 0x72DC
    ADD16 RP3,RP1 ; ahn8_exec.c:949      ADD16 RP3,RP1
.org 0x72DE
    RET ; ahn8_exec.c:950      RET
.org 0x72DF
    HALT ; ahn8_exec.c:952      HALT
.org 0x72E0
    JR -3 ; ahn8_exec.c:953      JR __frame_fault
.org 0x72E2
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x72E4
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x72E7
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x72EA
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x72ED
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x72F1
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x72F3
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x72F5
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x72F7
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x72F9
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x72FB
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x72FD
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x72FF
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x7301
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x7303
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x7304
    LDS16 RP0,[SP+8] ; ahn8_stage.asm:5      LDS16 RP0,[SP+8]
.org 0x7307
    LDS16 RP1,[SP+6] ; ahn8_stage.asm:6      LDS16 RP1,[SP+6]
.org 0x730A
    LDS16 RP2,[SP+4] ; ahn8_stage.asm:7      LDS16 RP2,[SP+4]
.org 0x730D
    ADD16 RP2,RP0 ; ahn8_stage.asm:8      ADD16 RP2,RP0
.org 0x730F
    PUSH16 RP3 ; ahn8_stage.asm:9      PUSH16 RP3
.org 0x7311
    LDS16 RP3,[SP+4] ; ahn8_stage.asm:10      LDS16 RP3,[SP+4]
.org 0x7314
    PUSH16 RP2 ; ahn8_stage.asm:11      PUSH16 RP2
.org 0x7316
    LDX R4,[RP0] ; ahn8_stage.asm:13      LDX R4,[RP0]
.org 0x7318
    STX [RP1],R4 ; ahn8_stage.asm:14      STX [RP1],R4
.org 0x731A
    LDX R4,[RP1] ; ahn8_stage.asm:15      LDX R4,[RP1]
.org 0x731C
    XOR R7,R4 ; ahn8_stage.asm:16      XOR R7,R4
.org 0x731E
    LDI R5,0x08 ; ahn8_stage.asm:17      LDI R5,8
.org 0x7321
    SHL R6 ; ahn8_stage.asm:19      SHL R6
.org 0x7323
    RCL R7 ; ahn8_stage.asm:20      RCL R7
.org 0x7325
    BCC +6 ; ahn8_stage.asm:21      BCC stage_no_xor
.org 0x7327
    XORI R6,0x21 ; ahn8_stage.asm:22      XORI R6,0x21
.org 0x732A
    XORI R7,0x10 ; ahn8_stage.asm:23      XORI R7,0x10
.org 0x732D
    DEC R5 ; ahn8_stage.asm:25      DEC R5
.org 0x732F
    BNE -16 ; ahn8_stage.asm:26      BNE stage_bit
.org 0x7331
    INC16 RP0 ; ahn8_stage.asm:27      INC16 RP0
.org 0x7333
    INC16 RP1 ; ahn8_stage.asm:28      INC16 RP1
.org 0x7335
    LDS16 RP2,[SP+0] ; ahn8_stage.asm:29      LDS16 RP2,[SP+0]
.org 0x7338
    CMP16 RP0,RP2 ; ahn8_stage.asm:30      CMP16 RP0,RP2
.org 0x733A
    BNE -38 ; ahn8_stage.asm:31      BNE stage_byte
.org 0x733C
    ADJSP +2 ; ahn8_stage.asm:32      ADJSP 2
.org 0x733E
    MOV R0,R6 ; ahn8_stage.asm:33      MOV R0,R6
.org 0x7340
    MOV R1,R7 ; ahn8_stage.asm:34      MOV R1,R7
.org 0x7342
    POP16 RP3 ; ahn8_stage.asm:35      POP16 RP3
.org 0x7344
    RET ; ahn8_stage.asm:36      RET
