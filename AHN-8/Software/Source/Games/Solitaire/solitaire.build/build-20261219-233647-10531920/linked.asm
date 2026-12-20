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
    LDI16 RP2,0x1ACB ; LDI16 RP2,6859
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1072 ; CALL 4210
.org 0x1060
    CALL 0x2B53 ; CALL 11091
.org 0x1063
    CALL 0x3D89 ; CALL 15753
.org 0x1066
    CALL 0x5A79 ; CALL 23161
.org 0x1069
    CALL 0x6674 ; CALL 26228
.org 0x106C
    CALL 0x50D1 ; CALL 20689
.org 0x106F
    JMP 0x0208 ; JMP 0x0208
.org 0x1072
    RET ; game.c:55      RET
.org 0x1073
    LDI16 RP1,0x000A ; game.c:59      LDI16 RP1,10
.org 0x1077
    SUB16 RP3,RP1 ; game.c:60      SUB16 RP3,RP1
.org 0x1079
    LDI16 RP1,0xA000 ; game.c:61      LDI16 RP1,0xA000
.org 0x107D
    CMP16 RP3,RP1 ; game.c:62      CMP16 RP3,RP1
.org 0x107F
    BHS +3 ; game.c:63      BHS +3
.org 0x1081
    JMP 0x2ADA ; game.c:64      JMP __frame_fault
.org 0x1084
    LDI16 RP0,0x0000 ; game.c:71      LDI16 RP0,0x0000
.org 0x1088
    LDI R1,0x00 ; game.c:72      LDI R1,0
.org 0x108B
    STXI [RP3+6],R0 ; game.c:73      STXI [RP3+6],R0
.org 0x108E
    LD R0,[0x81FF] ; game.c:76      LD R0,[g_depth_495]
.org 0x1092
    LDI R1,0x00 ; game.c:77      LDI R1,0
.org 0x1095
    OR R0,R1 ; game.c:78      OR R0,R1
.org 0x1097
    LDI16 RP0,0x0000 ; game.c:79      LDI16 RP0,0
.org 0x109B
    BNE +2 ; game.c:80      BNE +2
.org 0x109D
    INC16 RP0 ; game.c:81      INC16 RP0
.org 0x109F
    OR R0,R1 ; game.c:82      OR R0,R1
.org 0x10A1
    BEQ +10 ; game.c:83      BEQ L_10
.org 0x10A3
    LDI16 RP0,0x0000 ; game.c:85      LDI16 RP0,0x0000
.org 0x10A7
    LDI R1,0x00 ; game.c:86      LDI R1,0
.org 0x10AA
    JMP 0x14C0 ; game.c:87      JMP L_1
.org 0x10AD
    LD R0,[0x81FE] ; game.c:89      LD R0,[g_head_494]
.org 0x10B1
    LDI R1,0x00 ; game.c:90      LDI R1,0
.org 0x10B4
    LDI16 RP1,0x007F ; game.c:91      LDI16 RP1,0x007F
.org 0x10B8
    ADD16 RP0,RP1 ; game.c:92      ADD16 RP0,RP1
.org 0x10BA
    ANDI R0,0x7F ; game.c:93      ANDI R0,127
.org 0x10BD
    LDI R1,0x00 ; game.c:94      LDI R1,0
.org 0x10C0
    LDI R1,0x00 ; game.c:95      LDI R1,0
.org 0x10C3
    STXI [RP3+7],R0 ; game.c:96      STXI [RP3+7],R0
.org 0x10C6
    CALL 0x0FB2 ; game.c:97      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x10C9
    STXI16 [RP3+2],RP0 ; game.c:98      STXI16 [RP3+2],RP0
.org 0x10CC
    LDXI R0,[RP3+7] ; game.c:99      LDXI R0,[RP3+7]
.org 0x10CF
    LDI R1,0x00 ; game.c:100      LDI R1,0
.org 0x10D2
    LDI R1,0x00 ; game.c:101      LDI R1,0
.org 0x10D5
    PUSH16 RP0 ; game.c:102      PUSH16 RP0
.org 0x10D7
    CALL 0x2497 ; game.c:103      CALL fn_history_bank_43
.org 0x10DA
    ADJSP +2 ; game.c:104      ADJSP +2
.org 0x10DC
    PUSH16 RP0 ; game.c:105      PUSH16 RP0
.org 0x10DE
    CALL 0x0F8E ; game.c:106      CALL c_61686E385F62616E6B5F73656C656374
.org 0x10E1
    ADJSP +2 ; game.c:107      ADJSP +2
.org 0x10E3
    OR R0,R1 ; game.c:108      OR R0,R1
.org 0x10E5
    BEQ +10 ; game.c:109      BEQ L_12
.org 0x10E7
    LDI16 RP0,0x0000 ; game.c:111      LDI16 RP0,0x0000
.org 0x10EB
    LDI R1,0x00 ; game.c:112      LDI R1,0
.org 0x10EE
    JMP 0x14C0 ; game.c:113      JMP L_1
.org 0x10F1
    LDXI R0,[RP3+7] ; game.c:115      LDXI R0,[RP3+7]
.org 0x10F4
    LDI R1,0x00 ; game.c:116      LDI R1,0
.org 0x10F7
    LDI R1,0x00 ; game.c:117      LDI R1,0
.org 0x10FA
    ST [0x81FE],R0 ; game.c:118      ST [g_head_494+0],R0
.org 0x10FE
    LD R0,[0x81FF] ; game.c:119      LD R0,[g_depth_495]
.org 0x1102
    LDI R1,0x00 ; game.c:120      LDI R1,0
.org 0x1105
    DEC16 RP0 ; game.c:121      DEC16 RP0
.org 0x1107
    LDI R1,0x00 ; game.c:122      LDI R1,0
.org 0x110A
    ST [0x81FF],R0 ; game.c:123      ST [g_depth_495+0],R0
.org 0x110E
    LD R0,[0x81FE] ; game.c:124      LD R0,[g_head_494]
.org 0x1112
    LDI R1,0x00 ; game.c:125      LDI R1,0
.org 0x1115
    LDI R1,0x00 ; game.c:126      LDI R1,0
.org 0x1118
    PUSH16 RP0 ; game.c:127      PUSH16 RP0
.org 0x111A
    CALL 0x2454 ; game.c:128      CALL fn_history_slot_42
.org 0x111D
    ADJSP +2 ; game.c:129      ADJSP +2
.org 0x111F
    STXI16 [RP3+0],RP0 ; game.c:130      STXI16 [RP3+0],RP0
.org 0x1122
    LDI16 RP0,0x0000 ; game.c:131      LDI16 RP0,0x0000
.org 0x1126
    LDI R1,0x00 ; game.c:132      LDI R1,0
.org 0x1129
    STXI [RP3+4],R0 ; game.c:133      STXI [RP3+4],R0
.org 0x112C
    JR +124 ; game.c:134      JR L_18
.org 0x112E
    LDI16 RP0,0x817C ; game.c:136      LDI16 RP0,c_636F756E74
.org 0x1132
    LDXI R2,[RP3+4] ; game.c:137      LDXI R2,[RP3+4]
.org 0x1135
    LDI R3,0x00 ; game.c:138      LDI R3,0
.org 0x1138
    ADD16 RP0,RP1 ; game.c:139      ADD16 RP0,RP1
.org 0x113A
    PUSH16 RP0 ; game.c:140      PUSH16 RP0
.org 0x113C
    LDXI16 RP0,[RP3+0] ; game.c:141      LDXI16 RP0,[RP3+0]
.org 0x113F
    PUSH16 RP0 ; game.c:142      PUSH16 RP0
.org 0x1141
    LDXI R0,[RP3+6] ; game.c:143      LDXI R0,[RP3+6]
.org 0x1144
    LDI R1,0x00 ; game.c:144      LDI R1,0
.org 0x1147
    MOV16 RP2,RP0 ; game.c:145      MOV16 RP2,RP0
.org 0x1149
    INC16 RP0 ; game.c:146      INC16 RP0
.org 0x114B
    LDI R1,0x00 ; game.c:147      LDI R1,0
.org 0x114E
    STXI [RP3+6],R0 ; game.c:148      STXI [RP3+6],R0
.org 0x1151
    MOV16 RP0,RP2 ; game.c:149      MOV16 RP0,RP2
.org 0x1153
    MOV16 RP1,RP0 ; game.c:150      MOV16 RP1,RP0
.org 0x1155
    POP16 RP0 ; game.c:151      POP16 RP0
.org 0x1157
    ADD16 RP0,RP1 ; game.c:152      ADD16 RP0,RP1
.org 0x1159
    LDX R0,[RP0] ; game.c:153      LDX R0,[RP0]
.org 0x115B
    LDI R1,0x00 ; game.c:154      LDI R1,0
.org 0x115E
    LDI R1,0x00 ; game.c:155      LDI R1,0
.org 0x1161
    POP16 RP1 ; game.c:156      POP16 RP1
.org 0x1163
    STX [RP1],R0 ; game.c:157      STX [RP1],R0
.org 0x1165
    LDI16 RP0,0x8183 ; game.c:158      LDI16 RP0,c_68696464656E
.org 0x1169
    LDXI R2,[RP3+4] ; game.c:159      LDXI R2,[RP3+4]
.org 0x116C
    LDI R3,0x00 ; game.c:160      LDI R3,0
.org 0x116F
    ADD16 RP0,RP1 ; game.c:161      ADD16 RP0,RP1
.org 0x1171
    PUSH16 RP0 ; game.c:162      PUSH16 RP0
.org 0x1173
    LDXI16 RP0,[RP3+0] ; game.c:163      LDXI16 RP0,[RP3+0]
.org 0x1176
    PUSH16 RP0 ; game.c:164      PUSH16 RP0
.org 0x1178
    LDXI R0,[RP3+6] ; game.c:165      LDXI R0,[RP3+6]
.org 0x117B
    LDI R1,0x00 ; game.c:166      LDI R1,0
.org 0x117E
    MOV16 RP2,RP0 ; game.c:167      MOV16 RP2,RP0
.org 0x1180
    INC16 RP0 ; game.c:168      INC16 RP0
.org 0x1182
    LDI R1,0x00 ; game.c:169      LDI R1,0
.org 0x1185
    STXI [RP3+6],R0 ; game.c:170      STXI [RP3+6],R0
.org 0x1188
    MOV16 RP0,RP2 ; game.c:171      MOV16 RP0,RP2
.org 0x118A
    MOV16 RP1,RP0 ; game.c:172      MOV16 RP1,RP0
.org 0x118C
    POP16 RP0 ; game.c:173      POP16 RP0
.org 0x118E
    ADD16 RP0,RP1 ; game.c:174      ADD16 RP0,RP1
.org 0x1190
    LDX R0,[RP0] ; game.c:175      LDX R0,[RP0]
.org 0x1192
    LDI R1,0x00 ; game.c:176      LDI R1,0
.org 0x1195
    LDI R1,0x00 ; game.c:177      LDI R1,0
.org 0x1198
    POP16 RP1 ; game.c:178      POP16 RP1
.org 0x119A
    STX [RP1],R0 ; game.c:179      STX [RP1],R0
.org 0x119C
    LDXI R0,[RP3+4] ; game.c:182      LDXI R0,[RP3+4]
.org 0x119F
    LDI R1,0x00 ; game.c:183      LDI R1,0
.org 0x11A2
    INC16 RP0 ; game.c:184      INC16 RP0
.org 0x11A4
    LDI R1,0x00 ; game.c:185      LDI R1,0
.org 0x11A7
    STXI [RP3+4],R0 ; game.c:186      STXI [RP3+4],R0
.org 0x11AA
    LDXI R0,[RP3+4] ; game.c:188      LDXI R0,[RP3+4]
.org 0x11AD
    LDI R1,0x00 ; game.c:189      LDI R1,0
.org 0x11B0
    LDI16 RP1,0x0007 ; game.c:190      LDI16 RP1,0x0007
.org 0x11B4
    CMP16 RP0,RP1 ; game.c:191      CMP16 RP0,RP1
.org 0x11B6
    BGE +3 ; game.c:192      BGE +3
.org 0x11B8
    JMP 0x112E ; game.c:193      JMP L_15
.org 0x11BB
    LDXI16 RP0,[RP3+0] ; game.c:196      LDXI16 RP0,[RP3+0]
.org 0x11BE
    PUSH16 RP0 ; game.c:197      PUSH16 RP0
.org 0x11C0
    LDXI R0,[RP3+6] ; game.c:198      LDXI R0,[RP3+6]
.org 0x11C3
    LDI R1,0x00 ; game.c:199      LDI R1,0
.org 0x11C6
    MOV16 RP2,RP0 ; game.c:200      MOV16 RP2,RP0
.org 0x11C8
    INC16 RP0 ; game.c:201      INC16 RP0
.org 0x11CA
    LDI R1,0x00 ; game.c:202      LDI R1,0
.org 0x11CD
    STXI [RP3+6],R0 ; game.c:203      STXI [RP3+6],R0
.org 0x11D0
    MOV16 RP0,RP2 ; game.c:204      MOV16 RP0,RP2
.org 0x11D2
    MOV16 RP1,RP0 ; game.c:205      MOV16 RP1,RP0
.org 0x11D4
    POP16 RP0 ; game.c:206      POP16 RP0
.org 0x11D6
    ADD16 RP0,RP1 ; game.c:207      ADD16 RP0,RP1
.org 0x11D8
    LDX R0,[RP0] ; game.c:208      LDX R0,[RP0]
.org 0x11DA
    LDI R1,0x00 ; game.c:209      LDI R1,0
.org 0x11DD
    LDI R1,0x00 ; game.c:210      LDI R1,0
.org 0x11E0
    ST [0x81F2],R0 ; game.c:211      ST [c_6E73+0],R0
.org 0x11E4
    LDXI16 RP0,[RP3+0] ; game.c:212      LDXI16 RP0,[RP3+0]
.org 0x11E7
    PUSH16 RP0 ; game.c:213      PUSH16 RP0
.org 0x11E9
    LDXI R0,[RP3+6] ; game.c:214      LDXI R0,[RP3+6]
.org 0x11EC
    LDI R1,0x00 ; game.c:215      LDI R1,0
.org 0x11EF
    MOV16 RP2,RP0 ; game.c:216      MOV16 RP2,RP0
.org 0x11F1
    INC16 RP0 ; game.c:217      INC16 RP0
.org 0x11F3
    LDI R1,0x00 ; game.c:218      LDI R1,0
.org 0x11F6
    STXI [RP3+6],R0 ; game.c:219      STXI [RP3+6],R0
.org 0x11F9
    MOV16 RP0,RP2 ; game.c:220      MOV16 RP0,RP2
.org 0x11FB
    MOV16 RP1,RP0 ; game.c:221      MOV16 RP1,RP0
.org 0x11FD
    POP16 RP0 ; game.c:222      POP16 RP0
.org 0x11FF
    ADD16 RP0,RP1 ; game.c:223      ADD16 RP0,RP1
.org 0x1201
    LDX R0,[RP0] ; game.c:224      LDX R0,[RP0]
.org 0x1203
    LDI R1,0x00 ; game.c:225      LDI R1,0
.org 0x1206
    LDI R1,0x00 ; game.c:226      LDI R1,0
.org 0x1209
    ST [0x81F3],R0 ; game.c:227      ST [c_6E77+0],R0
.org 0x120D
    LDI16 RP0,0x0000 ; game.c:228      LDI16 RP0,0x0000
.org 0x1211
    LDI R1,0x00 ; game.c:229      LDI R1,0
.org 0x1214
    STXI [RP3+4],R0 ; game.c:230      STXI [RP3+4],R0
.org 0x1217
    JR +69 ; game.c:231      JR L_24
.org 0x1219
    LDI16 RP0,0x81F4 ; game.c:233      LDI16 RP0,c_666F756E646174696F6E
.org 0x121D
    LDXI R2,[RP3+4] ; game.c:234      LDXI R2,[RP3+4]
.org 0x1220
    LDI R3,0x00 ; game.c:235      LDI R3,0
.org 0x1223
    ADD16 RP0,RP1 ; game.c:236      ADD16 RP0,RP1
.org 0x1225
    PUSH16 RP0 ; game.c:237      PUSH16 RP0
.org 0x1227
    LDXI16 RP0,[RP3+0] ; game.c:238      LDXI16 RP0,[RP3+0]
.org 0x122A
    PUSH16 RP0 ; game.c:239      PUSH16 RP0
.org 0x122C
    LDXI R0,[RP3+6] ; game.c:240      LDXI R0,[RP3+6]
.org 0x122F
    LDI R1,0x00 ; game.c:241      LDI R1,0
.org 0x1232
    MOV16 RP2,RP0 ; game.c:242      MOV16 RP2,RP0
.org 0x1234
    INC16 RP0 ; game.c:243      INC16 RP0
.org 0x1236
    LDI R1,0x00 ; game.c:244      LDI R1,0
.org 0x1239
    STXI [RP3+6],R0 ; game.c:245      STXI [RP3+6],R0
.org 0x123C
    MOV16 RP0,RP2 ; game.c:246      MOV16 RP0,RP2
.org 0x123E
    MOV16 RP1,RP0 ; game.c:247      MOV16 RP1,RP0
.org 0x1240
    POP16 RP0 ; game.c:248      POP16 RP0
.org 0x1242
    ADD16 RP0,RP1 ; game.c:249      ADD16 RP0,RP1
.org 0x1244
    LDX R0,[RP0] ; game.c:250      LDX R0,[RP0]
.org 0x1246
    LDI R1,0x00 ; game.c:251      LDI R1,0
.org 0x1249
    LDI R1,0x00 ; game.c:252      LDI R1,0
.org 0x124C
    POP16 RP1 ; game.c:253      POP16 RP1
.org 0x124E
    STX [RP1],R0 ; game.c:254      STX [RP1],R0
.org 0x1250
    LDXI R0,[RP3+4] ; game.c:256      LDXI R0,[RP3+4]
.org 0x1253
    LDI R1,0x00 ; game.c:257      LDI R1,0
.org 0x1256
    INC16 RP0 ; game.c:258      INC16 RP0
.org 0x1258
    LDI R1,0x00 ; game.c:259      LDI R1,0
.org 0x125B
    STXI [RP3+4],R0 ; game.c:260      STXI [RP3+4],R0
.org 0x125E
    LDXI R0,[RP3+4] ; game.c:262      LDXI R0,[RP3+4]
.org 0x1261
    LDI R1,0x00 ; game.c:263      LDI R1,0
.org 0x1264
    LDI16 RP1,0x0004 ; game.c:264      LDI16 RP1,0x0004
.org 0x1268
    CMP16 RP0,RP1 ; game.c:265      CMP16 RP0,RP1
.org 0x126A
    BLT -83 ; game.c:266      BLT L_21
.org 0x126C
    LDXI16 RP0,[RP3+0] ; game.c:270      LDXI16 RP0,[RP3+0]
.org 0x126F
    PUSH16 RP0 ; game.c:271      PUSH16 RP0
.org 0x1271
    LDXI R0,[RP3+6] ; game.c:272      LDXI R0,[RP3+6]
.org 0x1274
    LDI R1,0x00 ; game.c:273      LDI R1,0
.org 0x1277
    MOV16 RP2,RP0 ; game.c:274      MOV16 RP2,RP0
.org 0x1279
    INC16 RP0 ; game.c:275      INC16 RP0
.org 0x127B
    LDI R1,0x00 ; game.c:276      LDI R1,0
.org 0x127E
    STXI [RP3+6],R0 ; game.c:277      STXI [RP3+6],R0
.org 0x1281
    MOV16 RP0,RP2 ; game.c:278      MOV16 RP0,RP2
.org 0x1283
    MOV16 RP1,RP0 ; game.c:279      MOV16 RP1,RP0
.org 0x1285
    POP16 RP0 ; game.c:280      POP16 RP0
.org 0x1287
    ADD16 RP0,RP1 ; game.c:281      ADD16 RP0,RP1
.org 0x1289
    LDX R0,[RP0] ; game.c:282      LDX R0,[RP0]
.org 0x128B
    LDI R1,0x00 ; game.c:283      LDI R1,0
.org 0x128E
    ST16 [0x81F8],RP0 ; game.c:284      ST16 [c_6D6F766573+0],RP0
.org 0x1292
    LD16 RP0,[0x81F8] ; game.c:285      LD16 RP0,[c_6D6F766573]
.org 0x1296
    PUSH16 RP0 ; game.c:286      PUSH16 RP0
.org 0x1298
    LDXI16 RP0,[RP3+0] ; game.c:287      LDXI16 RP0,[RP3+0]
.org 0x129B
    PUSH16 RP0 ; game.c:288      PUSH16 RP0
.org 0x129D
    LDXI R0,[RP3+6] ; game.c:289      LDXI R0,[RP3+6]
.org 0x12A0
    LDI R1,0x00 ; game.c:290      LDI R1,0
.org 0x12A3
    MOV16 RP2,RP0 ; game.c:291      MOV16 RP2,RP0
.org 0x12A5
    INC16 RP0 ; game.c:292      INC16 RP0
.org 0x12A7
    LDI R1,0x00 ; game.c:293      LDI R1,0
.org 0x12AA
    STXI [RP3+6],R0 ; game.c:294      STXI [RP3+6],R0
.org 0x12AD
    MOV16 RP0,RP2 ; game.c:295      MOV16 RP0,RP2
.org 0x12AF
    MOV16 RP1,RP0 ; game.c:296      MOV16 RP1,RP0
.org 0x12B1
    POP16 RP0 ; game.c:297      POP16 RP0
.org 0x12B3
    ADD16 RP0,RP1 ; game.c:298      ADD16 RP0,RP1
.org 0x12B5
    LDX R0,[RP0] ; game.c:299      LDX R0,[RP0]
.org 0x12B7
    LDI R1,0x00 ; game.c:300      LDI R1,0
.org 0x12BA
    MOV R1,R0 ; game.c:301      MOV R1,R0
.org 0x12BC
    LDI R0,0x00 ; game.c:302      LDI R0,0
.org 0x12BF
    MOV16 RP1,RP0 ; game.c:303      MOV16 RP1,RP0
.org 0x12C1
    POP16 RP0 ; game.c:304      POP16 RP0
.org 0x12C3
    OR R0,R2 ; game.c:305      OR R0,R2
.org 0x12C5
    OR R1,R3 ; game.c:306      OR R1,R3
.org 0x12C7
    ST16 [0x81F8],RP0 ; game.c:307      ST16 [c_6D6F766573+0],RP0
.org 0x12CB
    LDXI16 RP0,[RP3+0] ; game.c:308      LDXI16 RP0,[RP3+0]
.org 0x12CE
    PUSH16 RP0 ; game.c:309      PUSH16 RP0
.org 0x12D0
    LDXI R0,[RP3+6] ; game.c:310      LDXI R0,[RP3+6]
.org 0x12D3
    LDI R1,0x00 ; game.c:311      LDI R1,0
.org 0x12D6
    MOV16 RP2,RP0 ; game.c:312      MOV16 RP2,RP0
.org 0x12D8
    INC16 RP0 ; game.c:313      INC16 RP0
.org 0x12DA
    LDI R1,0x00 ; game.c:314      LDI R1,0
.org 0x12DD
    STXI [RP3+6],R0 ; game.c:315      STXI [RP3+6],R0
.org 0x12E0
    MOV16 RP0,RP2 ; game.c:316      MOV16 RP0,RP2
.org 0x12E2
    MOV16 RP1,RP0 ; game.c:317      MOV16 RP1,RP0
.org 0x12E4
    POP16 RP0 ; game.c:318      POP16 RP0
.org 0x12E6
    ADD16 RP0,RP1 ; game.c:319      ADD16 RP0,RP1
.org 0x12E8
    LDX R0,[RP0] ; game.c:320      LDX R0,[RP0]
.org 0x12EA
    LDI R1,0x00 ; game.c:321      LDI R1,0
.org 0x12ED
    ST16 [0x81FA],RP0 ; game.c:322      ST16 [c_73636F7265+0],RP0
.org 0x12F1
    LD16 RP0,[0x81FA] ; game.c:323      LD16 RP0,[c_73636F7265]
.org 0x12F5
    PUSH16 RP0 ; game.c:324      PUSH16 RP0
.org 0x12F7
    LDXI16 RP0,[RP3+0] ; game.c:325      LDXI16 RP0,[RP3+0]
.org 0x12FA
    PUSH16 RP0 ; game.c:326      PUSH16 RP0
.org 0x12FC
    LDXI R0,[RP3+6] ; game.c:327      LDXI R0,[RP3+6]
.org 0x12FF
    LDI R1,0x00 ; game.c:328      LDI R1,0
.org 0x1302
    MOV16 RP2,RP0 ; game.c:329      MOV16 RP2,RP0
.org 0x1304
    INC16 RP0 ; game.c:330      INC16 RP0
.org 0x1306
    LDI R1,0x00 ; game.c:331      LDI R1,0
.org 0x1309
    STXI [RP3+6],R0 ; game.c:332      STXI [RP3+6],R0
.org 0x130C
    MOV16 RP0,RP2 ; game.c:333      MOV16 RP0,RP2
.org 0x130E
    MOV16 RP1,RP0 ; game.c:334      MOV16 RP1,RP0
.org 0x1310
    POP16 RP0 ; game.c:335      POP16 RP0
.org 0x1312
    ADD16 RP0,RP1 ; game.c:336      ADD16 RP0,RP1
.org 0x1314
    LDX R0,[RP0] ; game.c:337      LDX R0,[RP0]
.org 0x1316
    LDI R1,0x00 ; game.c:338      LDI R1,0
.org 0x1319
    MOV R1,R0 ; game.c:339      MOV R1,R0
.org 0x131B
    LDI R0,0x00 ; game.c:340      LDI R0,0
.org 0x131E
    MOV16 RP1,RP0 ; game.c:341      MOV16 RP1,RP0
.org 0x1320
    POP16 RP0 ; game.c:342      POP16 RP0
.org 0x1322
    OR R0,R2 ; game.c:343      OR R0,R2
.org 0x1324
    OR R1,R3 ; game.c:344      OR R1,R3
.org 0x1326
    ST16 [0x81FA],RP0 ; game.c:345      ST16 [c_73636F7265+0],RP0
.org 0x132A
    LDI16 RP0,0x0000 ; game.c:346      LDI16 RP0,0x0000
.org 0x132E
    LDI R1,0x00 ; game.c:347      LDI R1,0
.org 0x1331
    STXI [RP3+4],R0 ; game.c:348      STXI [RP3+4],R0
.org 0x1334
    JMP 0x13CC ; game.c:349      JMP L_29
.org 0x1337
    LDI16 RP0,0x0000 ; game.c:351      LDI16 RP0,0x0000
.org 0x133B
    LDI R1,0x00 ; game.c:352      LDI R1,0
.org 0x133E
    STXI [RP3+5],R0 ; game.c:353      STXI [RP3+5],R0
.org 0x1341
    JR +90 ; game.c:354      JR L_34
.org 0x1343
    LDI16 RP0,0x8010 ; game.c:356      LDI16 RP0,c_6361726473
.org 0x1347
    PUSH16 RP0 ; game.c:357      PUSH16 RP0
.org 0x1349
    LDXI R0,[RP3+4] ; game.c:358      LDXI R0,[RP3+4]
.org 0x134C
    LDI R1,0x00 ; game.c:359      LDI R1,0
.org 0x134F
    LDI16 RP1,0x0034 ; game.c:360      LDI16 RP1,0x0034
.org 0x1353
    CALL 0x2ADD ; game.c:361      CALL __mul
.org 0x1356
    LDXI R2,[RP3+5] ; game.c:362      LDXI R2,[RP3+5]
.org 0x1359
    LDI R3,0x00 ; game.c:363      LDI R3,0
.org 0x135C
    ADD16 RP0,RP1 ; game.c:364      ADD16 RP0,RP1
.org 0x135E
    MOV16 RP1,RP0 ; game.c:365      MOV16 RP1,RP0
.org 0x1360
    POP16 RP0 ; game.c:366      POP16 RP0
.org 0x1362
    ADD16 RP0,RP1 ; game.c:367      ADD16 RP0,RP1
.org 0x1364
    PUSH16 RP0 ; game.c:368      PUSH16 RP0
.org 0x1366
    LDXI16 RP0,[RP3+0] ; game.c:369      LDXI16 RP0,[RP3+0]
.org 0x1369
    PUSH16 RP0 ; game.c:370      PUSH16 RP0
.org 0x136B
    LDXI R0,[RP3+6] ; game.c:371      LDXI R0,[RP3+6]
.org 0x136E
    LDI R1,0x00 ; game.c:372      LDI R1,0
.org 0x1371
    MOV16 RP2,RP0 ; game.c:373      MOV16 RP2,RP0
.org 0x1373
    INC16 RP0 ; game.c:374      INC16 RP0
.org 0x1375
    LDI R1,0x00 ; game.c:375      LDI R1,0
.org 0x1378
    STXI [RP3+6],R0 ; game.c:376      STXI [RP3+6],R0
.org 0x137B
    MOV16 RP0,RP2 ; game.c:377      MOV16 RP0,RP2
.org 0x137D
    MOV16 RP1,RP0 ; game.c:378      MOV16 RP1,RP0
.org 0x137F
    POP16 RP0 ; game.c:379      POP16 RP0
.org 0x1381
    ADD16 RP0,RP1 ; game.c:380      ADD16 RP0,RP1
.org 0x1383
    LDX R0,[RP0] ; game.c:381      LDX R0,[RP0]
.org 0x1385
    LDI R1,0x00 ; game.c:382      LDI R1,0
.org 0x1388
    LDI R1,0x00 ; game.c:383      LDI R1,0
.org 0x138B
    POP16 RP1 ; game.c:384      POP16 RP1
.org 0x138D
    STX [RP1],R0 ; game.c:385      STX [RP1],R0
.org 0x138F
    LDXI R0,[RP3+5] ; game.c:387      LDXI R0,[RP3+5]
.org 0x1392
    LDI R1,0x00 ; game.c:388      LDI R1,0
.org 0x1395
    INC16 RP0 ; game.c:389      INC16 RP0
.org 0x1397
    LDI R1,0x00 ; game.c:390      LDI R1,0
.org 0x139A
    STXI [RP3+5],R0 ; game.c:391      STXI [RP3+5],R0
.org 0x139D
    LDXI R0,[RP3+5] ; game.c:393      LDXI R0,[RP3+5]
.org 0x13A0
    LDI R1,0x00 ; game.c:394      LDI R1,0
.org 0x13A3
    PUSH16 RP0 ; game.c:395      PUSH16 RP0
.org 0x13A5
    LDI16 RP0,0x817C ; game.c:396      LDI16 RP0,c_636F756E74
.org 0x13A9
    LDXI R2,[RP3+4] ; game.c:397      LDXI R2,[RP3+4]
.org 0x13AC
    LDI R3,0x00 ; game.c:398      LDI R3,0
.org 0x13AF
    ADD16 RP0,RP1 ; game.c:399      ADD16 RP0,RP1
.org 0x13B1
    LDX R0,[RP0] ; game.c:400      LDX R0,[RP0]
.org 0x13B3
    LDI R1,0x00 ; game.c:401      LDI R1,0
.org 0x13B6
    MOV16 RP1,RP0 ; game.c:402      MOV16 RP1,RP0
.org 0x13B8
    POP16 RP0 ; game.c:403      POP16 RP0
.org 0x13BA
    CMP16 RP0,RP1 ; game.c:404      CMP16 RP0,RP1
.org 0x13BC
    BLT -123 ; game.c:405      BLT L_31
.org 0x13BE
    LDXI R0,[RP3+4] ; game.c:410      LDXI R0,[RP3+4]
.org 0x13C1
    LDI R1,0x00 ; game.c:411      LDI R1,0
.org 0x13C4
    INC16 RP0 ; game.c:412      INC16 RP0
.org 0x13C6
    LDI R1,0x00 ; game.c:413      LDI R1,0
.org 0x13C9
    STXI [RP3+4],R0 ; game.c:414      STXI [RP3+4],R0
.org 0x13CC
    LDXI R0,[RP3+4] ; game.c:416      LDXI R0,[RP3+4]
.org 0x13CF
    LDI R1,0x00 ; game.c:417      LDI R1,0
.org 0x13D2
    LDI16 RP1,0x0007 ; game.c:418      LDI16 RP1,0x0007
.org 0x13D6
    CMP16 RP0,RP1 ; game.c:419      CMP16 RP0,RP1
.org 0x13D8
    BGE +3 ; game.c:420      BGE +3
.org 0x13DA
    JMP 0x1337 ; game.c:421      JMP L_26
.org 0x13DD
    LDI16 RP0,0x0000 ; game.c:424      LDI16 RP0,0x0000
.org 0x13E1
    LDI R1,0x00 ; game.c:425      LDI R1,0
.org 0x13E4
    STXI [RP3+4],R0 ; game.c:426      STXI [RP3+4],R0
.org 0x13E7
    JR +69 ; game.c:427      JR L_39
.org 0x13E9
    LDI16 RP0,0x818A ; game.c:429      LDI16 RP0,c_73746F636B
.org 0x13ED
    LDXI R2,[RP3+4] ; game.c:430      LDXI R2,[RP3+4]
.org 0x13F0
    LDI R3,0x00 ; game.c:431      LDI R3,0
.org 0x13F3
    ADD16 RP0,RP1 ; game.c:432      ADD16 RP0,RP1
.org 0x13F5
    PUSH16 RP0 ; game.c:433      PUSH16 RP0
.org 0x13F7
    LDXI16 RP0,[RP3+0] ; game.c:434      LDXI16 RP0,[RP3+0]
.org 0x13FA
    PUSH16 RP0 ; game.c:435      PUSH16 RP0
.org 0x13FC
    LDXI R0,[RP3+6] ; game.c:436      LDXI R0,[RP3+6]
.org 0x13FF
    LDI R1,0x00 ; game.c:437      LDI R1,0
.org 0x1402
    MOV16 RP2,RP0 ; game.c:438      MOV16 RP2,RP0
.org 0x1404
    INC16 RP0 ; game.c:439      INC16 RP0
.org 0x1406
    LDI R1,0x00 ; game.c:440      LDI R1,0
.org 0x1409
    STXI [RP3+6],R0 ; game.c:441      STXI [RP3+6],R0
.org 0x140C
    MOV16 RP0,RP2 ; game.c:442      MOV16 RP0,RP2
.org 0x140E
    MOV16 RP1,RP0 ; game.c:443      MOV16 RP1,RP0
.org 0x1410
    POP16 RP0 ; game.c:444      POP16 RP0
.org 0x1412
    ADD16 RP0,RP1 ; game.c:445      ADD16 RP0,RP1
.org 0x1414
    LDX R0,[RP0] ; game.c:446      LDX R0,[RP0]
.org 0x1416
    LDI R1,0x00 ; game.c:447      LDI R1,0
.org 0x1419
    LDI R1,0x00 ; game.c:448      LDI R1,0
.org 0x141C
    POP16 RP1 ; game.c:449      POP16 RP1
.org 0x141E
    STX [RP1],R0 ; game.c:450      STX [RP1],R0
.org 0x1420
    LDXI R0,[RP3+4] ; game.c:452      LDXI R0,[RP3+4]
.org 0x1423
    LDI R1,0x00 ; game.c:453      LDI R1,0
.org 0x1426
    INC16 RP0 ; game.c:454      INC16 RP0
.org 0x1428
    LDI R1,0x00 ; game.c:455      LDI R1,0
.org 0x142B
    STXI [RP3+4],R0 ; game.c:456      STXI [RP3+4],R0
.org 0x142E
    LDXI R0,[RP3+4] ; game.c:458      LDXI R0,[RP3+4]
.org 0x1431
    LDI R1,0x00 ; game.c:459      LDI R1,0
.org 0x1434
    LD R2,[0x81F2] ; game.c:460      LD R2,[c_6E73]
.org 0x1438
    LDI R3,0x00 ; game.c:461      LDI R3,0
.org 0x143B
    CMP16 RP0,RP1 ; game.c:462      CMP16 RP0,RP1
.org 0x143D
    BLT -86 ; game.c:463      BLT L_36
.org 0x143F
    LDI16 RP0,0x0000 ; game.c:467      LDI16 RP0,0x0000
.org 0x1443
    LDI R1,0x00 ; game.c:468      LDI R1,0
.org 0x1446
    STXI [RP3+4],R0 ; game.c:469      STXI [RP3+4],R0
.org 0x1449
    JR +69 ; game.c:470      JR L_44
.org 0x144B
    LDI16 RP0,0x81BE ; game.c:472      LDI16 RP0,c_7761737465
.org 0x144F
    LDXI R2,[RP3+4] ; game.c:473      LDXI R2,[RP3+4]
.org 0x1452
    LDI R3,0x00 ; game.c:474      LDI R3,0
.org 0x1455
    ADD16 RP0,RP1 ; game.c:475      ADD16 RP0,RP1
.org 0x1457
    PUSH16 RP0 ; game.c:476      PUSH16 RP0
.org 0x1459
    LDXI16 RP0,[RP3+0] ; game.c:477      LDXI16 RP0,[RP3+0]
.org 0x145C
    PUSH16 RP0 ; game.c:478      PUSH16 RP0
.org 0x145E
    LDXI R0,[RP3+6] ; game.c:479      LDXI R0,[RP3+6]
.org 0x1461
    LDI R1,0x00 ; game.c:480      LDI R1,0
.org 0x1464
    MOV16 RP2,RP0 ; game.c:481      MOV16 RP2,RP0
.org 0x1466
    INC16 RP0 ; game.c:482      INC16 RP0
.org 0x1468
    LDI R1,0x00 ; game.c:483      LDI R1,0
.org 0x146B
    STXI [RP3+6],R0 ; game.c:484      STXI [RP3+6],R0
.org 0x146E
    MOV16 RP0,RP2 ; game.c:485      MOV16 RP0,RP2
.org 0x1470
    MOV16 RP1,RP0 ; game.c:486      MOV16 RP1,RP0
.org 0x1472
    POP16 RP0 ; game.c:487      POP16 RP0
.org 0x1474
    ADD16 RP0,RP1 ; game.c:488      ADD16 RP0,RP1
.org 0x1476
    LDX R0,[RP0] ; game.c:489      LDX R0,[RP0]
.org 0x1478
    LDI R1,0x00 ; game.c:490      LDI R1,0
.org 0x147B
    LDI R1,0x00 ; game.c:491      LDI R1,0
.org 0x147E
    POP16 RP1 ; game.c:492      POP16 RP1
.org 0x1480
    STX [RP1],R0 ; game.c:493      STX [RP1],R0
.org 0x1482
    LDXI R0,[RP3+4] ; game.c:495      LDXI R0,[RP3+4]
.org 0x1485
    LDI R1,0x00 ; game.c:496      LDI R1,0
.org 0x1488
    INC16 RP0 ; game.c:497      INC16 RP0
.org 0x148A
    LDI R1,0x00 ; game.c:498      LDI R1,0
.org 0x148D
    STXI [RP3+4],R0 ; game.c:499      STXI [RP3+4],R0
.org 0x1490
    LDXI R0,[RP3+4] ; game.c:501      LDXI R0,[RP3+4]
.org 0x1493
    LDI R1,0x00 ; game.c:502      LDI R1,0
.org 0x1496
    LD R2,[0x81F3] ; game.c:503      LD R2,[c_6E77]
.org 0x149A
    LDI R3,0x00 ; game.c:504      LDI R3,0
.org 0x149D
    CMP16 RP0,RP1 ; game.c:505      CMP16 RP0,RP1
.org 0x149F
    BLT -86 ; game.c:506      BLT L_41
.org 0x14A1
    LDXI16 RP0,[RP3+2] ; game.c:510      LDXI16 RP0,[RP3+2]
.org 0x14A4
    PUSH16 RP0 ; game.c:511      PUSH16 RP0
.org 0x14A6
    CALL 0x0F8E ; game.c:512      CALL c_61686E385F62616E6B5F73656C656374
.org 0x14A9
    ADJSP +2 ; game.c:513      ADJSP +2
.org 0x14AB
    LDI16 RP0,0x1FFF ; game.c:514      LDI16 RP0,0x1FFF
.org 0x14AF
    ST16 [0x81FC],RP0 ; game.c:515      ST16 [c_67616D655F6469727479+0],RP0
.org 0x14B3
    LDI16 RP0,0x0001 ; game.c:516      LDI16 RP0,0x0001
.org 0x14B7
    LDI R1,0x00 ; game.c:517      LDI R1,0
.org 0x14BA
    JR +4 ; game.c:518      JR L_1
.org 0x14BC
    LDI16 RP0,0x0000 ; game.c:520      LDI16 RP0,0
.org 0x14C0
    LDI16 RP1,0x000A ; game.c:522      LDI16 RP1,10
.org 0x14C4
    ADD16 RP3,RP1 ; game.c:523      ADD16 RP3,RP1
.org 0x14C6
    RET ; game.c:524      RET
.org 0x14C7
    LDI16 RP1,0x000A ; game.c:528      LDI16 RP1,10
.org 0x14CB
    SUB16 RP3,RP1 ; game.c:529      SUB16 RP3,RP1
.org 0x14CD
    LDI16 RP1,0xA000 ; game.c:530      LDI16 RP1,0xA000
.org 0x14D1
    CMP16 RP3,RP1 ; game.c:531      CMP16 RP3,RP1
.org 0x14D3
    BHS +3 ; game.c:532      BHS +3
.org 0x14D5
    JMP 0x2ADA ; game.c:533      JMP __frame_fault
.org 0x14D8
    LDS16 RP0,[SP+2] ; game.c:534      LDS16 RP0,[SP+2]
.org 0x14DB
    STXI16 [RP3+0],RP0 ; game.c:535      STXI16 [RP3+0],RP0
.org 0x14DE
    LDI16 RP0,0x0000 ; game.c:541      LDI16 RP0,0x0000
.org 0x14E2
    LDI R1,0x00 ; game.c:542      LDI R1,0
.org 0x14E5
    STXI [RP3+5],R0 ; game.c:543      STXI [RP3+5],R0
.org 0x14E8
    LDXI16 RP0,[RP3+0] ; game.c:545      LDXI16 RP0,[RP3+0]
.org 0x14EB
    ST16 [0x8234],RP0 ; game.c:546      ST16 [g_rng_548+0],RP0
.org 0x14EF
    LD16 RP0,[0x8234] ; game.c:547      LD16 RP0,[g_rng_548]
.org 0x14F3
    OR R0,R1 ; game.c:548      OR R0,R1
.org 0x14F5
    LDI16 RP0,0x0000 ; game.c:549      LDI16 RP0,0
.org 0x14F9
    BNE +2 ; game.c:550      BNE +2
.org 0x14FB
    INC16 RP0 ; game.c:551      INC16 RP0
.org 0x14FD
    OR R0,R1 ; game.c:552      OR R0,R1
.org 0x14FF
    BEQ +8 ; game.c:553      BEQ L_52
.org 0x1501
    LDI16 RP0,0x0001 ; game.c:555      LDI16 RP0,0x0001
.org 0x1505
    ST16 [0x8234],RP0 ; game.c:556      ST16 [g_rng_548+0],RP0
.org 0x1509
    LDI16 RP0,0x0000 ; game.c:559      LDI16 RP0,0x0000
.org 0x150D
    LDI R1,0x00 ; game.c:560      LDI R1,0
.org 0x1510
    STXI [RP3+2],R0 ; game.c:561      STXI [RP3+2],R0
.org 0x1513
    JR +41 ; game.c:562      JR L_58
.org 0x1515
    LDI16 RP0,0x8200 ; game.c:564      LDI16 RP0,g_deck_496
.org 0x1519
    LDXI R2,[RP3+2] ; game.c:565      LDXI R2,[RP3+2]
.org 0x151C
    LDI R3,0x00 ; game.c:566      LDI R3,0
.org 0x151F
    ADD16 RP0,RP1 ; game.c:567      ADD16 RP0,RP1
.org 0x1521
    PUSH16 RP0 ; game.c:568      PUSH16 RP0
.org 0x1523
    LDXI R0,[RP3+2] ; game.c:569      LDXI R0,[RP3+2]
.org 0x1526
    LDI R1,0x00 ; game.c:570      LDI R1,0
.org 0x1529
    LDI R1,0x00 ; game.c:571      LDI R1,0
.org 0x152C
    POP16 RP1 ; game.c:572      POP16 RP1
.org 0x152E
    STX [RP1],R0 ; game.c:573      STX [RP1],R0
.org 0x1530
    LDXI R0,[RP3+2] ; game.c:575      LDXI R0,[RP3+2]
.org 0x1533
    LDI R1,0x00 ; game.c:576      LDI R1,0
.org 0x1536
    INC16 RP0 ; game.c:577      INC16 RP0
.org 0x1538
    LDI R1,0x00 ; game.c:578      LDI R1,0
.org 0x153B
    STXI [RP3+2],R0 ; game.c:579      STXI [RP3+2],R0
.org 0x153E
    LDXI R0,[RP3+2] ; game.c:581      LDXI R0,[RP3+2]
.org 0x1541
    LDI R1,0x00 ; game.c:582      LDI R1,0
.org 0x1544
    LDI16 RP1,0x0034 ; game.c:583      LDI16 RP1,0x0034
.org 0x1548
    CMP16 RP0,RP1 ; game.c:584      CMP16 RP0,RP1
.org 0x154A
    BLT -55 ; game.c:585      BLT L_55
.org 0x154C
    LDI16 RP0,0x0033 ; game.c:590      LDI16 RP0,0x0033
.org 0x1550
    LDI R1,0x00 ; game.c:591      LDI R1,0
.org 0x1553
    STXI [RP3+2],R0 ; game.c:592      STXI [RP3+2],R0
.org 0x1556
    JMP 0x15DB ; game.c:593      JMP L_63
.org 0x1559
    CALL 0x29AB ; game.c:595      CALL fn_next_47
.org 0x155C
    PUSH16 RP0 ; game.c:596      PUSH16 RP0
.org 0x155E
    LDXI R0,[RP3+2] ; game.c:597      LDXI R0,[RP3+2]
.org 0x1561
    LDI R1,0x00 ; game.c:598      LDI R1,0
.org 0x1564
    INC16 RP0 ; game.c:599      INC16 RP0
.org 0x1566
    MOV16 RP1,RP0 ; game.c:600      MOV16 RP1,RP0
.org 0x1568
    POP16 RP0 ; game.c:601      POP16 RP0
.org 0x156A
    CALL 0x2B17 ; game.c:602      CALL __udiv
.org 0x156D
    MOV16 RP0,RP2 ; game.c:603      MOV16 RP0,RP2
.org 0x156F
    LDI R1,0x00 ; game.c:604      LDI R1,0
.org 0x1572
    STXI [RP3+3],R0 ; game.c:605      STXI [RP3+3],R0
.org 0x1575
    LDI16 RP0,0x8200 ; game.c:606      LDI16 RP0,g_deck_496
.org 0x1579
    LDXI R2,[RP3+2] ; game.c:607      LDXI R2,[RP3+2]
.org 0x157C
    LDI R3,0x00 ; game.c:608      LDI R3,0
.org 0x157F
    ADD16 RP0,RP1 ; game.c:609      ADD16 RP0,RP1
.org 0x1581
    LDX R0,[RP0] ; game.c:610      LDX R0,[RP0]
.org 0x1583
    LDI R1,0x00 ; game.c:611      LDI R1,0
.org 0x1586
    LDI R1,0x00 ; game.c:612      LDI R1,0
.org 0x1589
    STXI [RP3+4],R0 ; game.c:613      STXI [RP3+4],R0
.org 0x158C
    LDI16 RP0,0x8200 ; game.c:614      LDI16 RP0,g_deck_496
.org 0x1590
    LDXI R2,[RP3+2] ; game.c:615      LDXI R2,[RP3+2]
.org 0x1593
    LDI R3,0x00 ; game.c:616      LDI R3,0
.org 0x1596
    ADD16 RP0,RP1 ; game.c:617      ADD16 RP0,RP1
.org 0x1598
    PUSH16 RP0 ; game.c:618      PUSH16 RP0
.org 0x159A
    LDI16 RP0,0x8200 ; game.c:619      LDI16 RP0,g_deck_496
.org 0x159E
    LDXI R2,[RP3+3] ; game.c:620      LDXI R2,[RP3+3]
.org 0x15A1
    LDI R3,0x00 ; game.c:621      LDI R3,0
.org 0x15A4
    ADD16 RP0,RP1 ; game.c:622      ADD16 RP0,RP1
.org 0x15A6
    LDX R0,[RP0] ; game.c:623      LDX R0,[RP0]
.org 0x15A8
    LDI R1,0x00 ; game.c:624      LDI R1,0
.org 0x15AB
    LDI R1,0x00 ; game.c:625      LDI R1,0
.org 0x15AE
    POP16 RP1 ; game.c:626      POP16 RP1
.org 0x15B0
    STX [RP1],R0 ; game.c:627      STX [RP1],R0
.org 0x15B2
    LDI16 RP0,0x8200 ; game.c:628      LDI16 RP0,g_deck_496
.org 0x15B6
    LDXI R2,[RP3+3] ; game.c:629      LDXI R2,[RP3+3]
.org 0x15B9
    LDI R3,0x00 ; game.c:630      LDI R3,0
.org 0x15BC
    ADD16 RP0,RP1 ; game.c:631      ADD16 RP0,RP1
.org 0x15BE
    PUSH16 RP0 ; game.c:632      PUSH16 RP0
.org 0x15C0
    LDXI R0,[RP3+4] ; game.c:633      LDXI R0,[RP3+4]
.org 0x15C3
    LDI R1,0x00 ; game.c:634      LDI R1,0
.org 0x15C6
    LDI R1,0x00 ; game.c:635      LDI R1,0
.org 0x15C9
    POP16 RP1 ; game.c:636      POP16 RP1
.org 0x15CB
    STX [RP1],R0 ; game.c:637      STX [RP1],R0
.org 0x15CD
    LDXI R0,[RP3+2] ; game.c:640      LDXI R0,[RP3+2]
.org 0x15D0
    LDI R1,0x00 ; game.c:641      LDI R1,0
.org 0x15D3
    DEC16 RP0 ; game.c:642      DEC16 RP0
.org 0x15D5
    LDI R1,0x00 ; game.c:643      LDI R1,0
.org 0x15D8
    STXI [RP3+2],R0 ; game.c:644      STXI [RP3+2],R0
.org 0x15DB
    LDXI R0,[RP3+2] ; game.c:646      LDXI R0,[RP3+2]
.org 0x15DE
    LDI R1,0x00 ; game.c:647      LDI R1,0
.org 0x15E1
    LDI16 RP1,0x0000 ; game.c:648      LDI16 RP1,0x0000
.org 0x15E5
    CMP16 RP0,RP1 ; game.c:649      CMP16 RP0,RP1
.org 0x15E7
    BLE +3 ; game.c:650      BLE +3
.org 0x15E9
    JMP 0x1559 ; game.c:651      JMP L_60
.org 0x15EC
    LDI16 RP0,0x0000 ; game.c:655      LDI16 RP0,0x0000
.org 0x15F0
    LDI R1,0x00 ; game.c:656      LDI R1,0
.org 0x15F3
    STXI [RP3+2],R0 ; game.c:657      STXI [RP3+2],R0
.org 0x15F6
    JMP 0x16B6 ; game.c:658      JMP L_69
.org 0x15F9
    LDI16 RP0,0x817C ; game.c:660      LDI16 RP0,c_636F756E74
.org 0x15FD
    LDXI R2,[RP3+2] ; game.c:661      LDXI R2,[RP3+2]
.org 0x1600
    LDI R3,0x00 ; game.c:662      LDI R3,0
.org 0x1603
    ADD16 RP0,RP1 ; game.c:663      ADD16 RP0,RP1
.org 0x1605
    PUSH16 RP0 ; game.c:664      PUSH16 RP0
.org 0x1607
    LDXI R0,[RP3+2] ; game.c:665      LDXI R0,[RP3+2]
.org 0x160A
    LDI R1,0x00 ; game.c:666      LDI R1,0
.org 0x160D
    INC16 RP0 ; game.c:667      INC16 RP0
.org 0x160F
    LDI R1,0x00 ; game.c:668      LDI R1,0
.org 0x1612
    POP16 RP1 ; game.c:669      POP16 RP1
.org 0x1614
    STX [RP1],R0 ; game.c:670      STX [RP1],R0
.org 0x1616
    LDI16 RP0,0x8183 ; game.c:671      LDI16 RP0,c_68696464656E
.org 0x161A
    LDXI R2,[RP3+2] ; game.c:672      LDXI R2,[RP3+2]
.org 0x161D
    LDI R3,0x00 ; game.c:673      LDI R3,0
.org 0x1620
    ADD16 RP0,RP1 ; game.c:674      ADD16 RP0,RP1
.org 0x1622
    PUSH16 RP0 ; game.c:675      PUSH16 RP0
.org 0x1624
    LDXI R0,[RP3+2] ; game.c:676      LDXI R0,[RP3+2]
.org 0x1627
    LDI R1,0x00 ; game.c:677      LDI R1,0
.org 0x162A
    LDI R1,0x00 ; game.c:678      LDI R1,0
.org 0x162D
    POP16 RP1 ; game.c:679      POP16 RP1
.org 0x162F
    STX [RP1],R0 ; game.c:680      STX [RP1],R0
.org 0x1631
    LDI16 RP0,0x0000 ; game.c:681      LDI16 RP0,0x0000
.org 0x1635
    LDI R1,0x00 ; game.c:682      LDI R1,0
.org 0x1638
    STXI [RP3+3],R0 ; game.c:683      STXI [RP3+3],R0
.org 0x163B
    JR +91 ; game.c:684      JR L_75
.org 0x163D
    LDI16 RP0,0x8010 ; game.c:686      LDI16 RP0,c_6361726473
.org 0x1641
    PUSH16 RP0 ; game.c:687      PUSH16 RP0
.org 0x1643
    LDXI R0,[RP3+2] ; game.c:688      LDXI R0,[RP3+2]
.org 0x1646
    LDI R1,0x00 ; game.c:689      LDI R1,0
.org 0x1649
    LDI16 RP1,0x0034 ; game.c:690      LDI16 RP1,0x0034
.org 0x164D
    CALL 0x2ADD ; game.c:691      CALL __mul
.org 0x1650
    LDXI R2,[RP3+3] ; game.c:692      LDXI R2,[RP3+3]
.org 0x1653
    LDI R3,0x00 ; game.c:693      LDI R3,0
.org 0x1656
    ADD16 RP0,RP1 ; game.c:694      ADD16 RP0,RP1
.org 0x1658
    MOV16 RP1,RP0 ; game.c:695      MOV16 RP1,RP0
.org 0x165A
    POP16 RP0 ; game.c:696      POP16 RP0
.org 0x165C
    ADD16 RP0,RP1 ; game.c:697      ADD16 RP0,RP1
.org 0x165E
    PUSH16 RP0 ; game.c:698      PUSH16 RP0
.org 0x1660
    LDI16 RP0,0x8200 ; game.c:699      LDI16 RP0,g_deck_496
.org 0x1664
    PUSH16 RP0 ; game.c:700      PUSH16 RP0
.org 0x1666
    LDXI R0,[RP3+5] ; game.c:701      LDXI R0,[RP3+5]
.org 0x1669
    LDI R1,0x00 ; game.c:702      LDI R1,0
.org 0x166C
    MOV16 RP2,RP0 ; game.c:703      MOV16 RP2,RP0
.org 0x166E
    INC16 RP0 ; game.c:704      INC16 RP0
.org 0x1670
    LDI R1,0x00 ; game.c:705      LDI R1,0
.org 0x1673
    STXI [RP3+5],R0 ; game.c:706      STXI [RP3+5],R0
.org 0x1676
    MOV16 RP0,RP2 ; game.c:707      MOV16 RP0,RP2
.org 0x1678
    MOV16 RP1,RP0 ; game.c:708      MOV16 RP1,RP0
.org 0x167A
    POP16 RP0 ; game.c:709      POP16 RP0
.org 0x167C
    ADD16 RP0,RP1 ; game.c:710      ADD16 RP0,RP1
.org 0x167E
    LDX R0,[RP0] ; game.c:711      LDX R0,[RP0]
.org 0x1680
    LDI R1,0x00 ; game.c:712      LDI R1,0
.org 0x1683
    LDI R1,0x00 ; game.c:713      LDI R1,0
.org 0x1686
    POP16 RP1 ; game.c:714      POP16 RP1
.org 0x1688
    STX [RP1],R0 ; game.c:715      STX [RP1],R0
.org 0x168A
    LDXI R0,[RP3+3] ; game.c:717      LDXI R0,[RP3+3]
.org 0x168D
    LDI R1,0x00 ; game.c:718      LDI R1,0
.org 0x1690
    INC16 RP0 ; game.c:719      INC16 RP0
.org 0x1692
    LDI R1,0x00 ; game.c:720      LDI R1,0
.org 0x1695
    STXI [RP3+3],R0 ; game.c:721      STXI [RP3+3],R0
.org 0x1698
    LDXI R0,[RP3+3] ; game.c:723      LDXI R0,[RP3+3]
.org 0x169B
    LDI R1,0x00 ; game.c:724      LDI R1,0
.org 0x169E
    LDXI R2,[RP3+2] ; game.c:725      LDXI R2,[RP3+2]
.org 0x16A1
    LDI R3,0x00 ; game.c:726      LDI R3,0
.org 0x16A4
    CMP16 RP0,RP1 ; game.c:727      CMP16 RP0,RP1
.org 0x16A6
    BLE -107 ; game.c:728      BLE L_72
.org 0x16A8
    LDXI R0,[RP3+2] ; game.c:734      LDXI R0,[RP3+2]
.org 0x16AB
    LDI R1,0x00 ; game.c:735      LDI R1,0
.org 0x16AE
    INC16 RP0 ; game.c:736      INC16 RP0
.org 0x16B0
    LDI R1,0x00 ; game.c:737      LDI R1,0
.org 0x16B3
    STXI [RP3+2],R0 ; game.c:738      STXI [RP3+2],R0
.org 0x16B6
    LDXI R0,[RP3+2] ; game.c:740      LDXI R0,[RP3+2]
.org 0x16B9
    LDI R1,0x00 ; game.c:741      LDI R1,0
.org 0x16BC
    LDI16 RP1,0x0007 ; game.c:742      LDI16 RP1,0x0007
.org 0x16C0
    CMP16 RP0,RP1 ; game.c:743      CMP16 RP0,RP1
.org 0x16C2
    BGE +3 ; game.c:744      BGE +3
.org 0x16C4
    JMP 0x15F9 ; game.c:745      JMP L_66
.org 0x16C7
    LDI16 RP0,0x0000 ; game.c:749      LDI16 RP0,0x0000
.org 0x16CB
    LDI R1,0x00 ; game.c:750      LDI R1,0
.org 0x16CE
    ST [0x81F2],R0 ; game.c:751      ST [c_6E73+0],R0
.org 0x16D2
    LDI16 RP0,0x0000 ; game.c:752      LDI16 RP0,0x0000
.org 0x16D6
    LDI R1,0x00 ; game.c:753      LDI R1,0
.org 0x16D9
    ST [0x81F3],R0 ; game.c:754      ST [c_6E77+0],R0
.org 0x16DD
    JR +76 ; game.c:755      JR L_80
.org 0x16DF
    LDI16 RP0,0x818A ; game.c:757      LDI16 RP0,c_73746F636B
.org 0x16E3
    PUSH16 RP0 ; game.c:758      PUSH16 RP0
.org 0x16E5
    LD R0,[0x81F2] ; game.c:759      LD R0,[c_6E73]
.org 0x16E9
    LDI R1,0x00 ; game.c:760      LDI R1,0
.org 0x16EC
    MOV16 RP2,RP0 ; game.c:761      MOV16 RP2,RP0
.org 0x16EE
    INC16 RP0 ; game.c:762      INC16 RP0
.org 0x16F0
    LDI R1,0x00 ; game.c:763      LDI R1,0
.org 0x16F3
    ST [0x81F2],R0 ; game.c:764      ST [c_6E73+0],R0
.org 0x16F7
    MOV16 RP0,RP2 ; game.c:765      MOV16 RP0,RP2
.org 0x16F9
    MOV16 RP1,RP0 ; game.c:766      MOV16 RP1,RP0
.org 0x16FB
    POP16 RP0 ; game.c:767      POP16 RP0
.org 0x16FD
    ADD16 RP0,RP1 ; game.c:768      ADD16 RP0,RP1
.org 0x16FF
    PUSH16 RP0 ; game.c:769      PUSH16 RP0
.org 0x1701
    LDI16 RP0,0x8200 ; game.c:770      LDI16 RP0,g_deck_496
.org 0x1705
    PUSH16 RP0 ; game.c:771      PUSH16 RP0
.org 0x1707
    LDXI R0,[RP3+5] ; game.c:772      LDXI R0,[RP3+5]
.org 0x170A
    LDI R1,0x00 ; game.c:773      LDI R1,0
.org 0x170D
    MOV16 RP2,RP0 ; game.c:774      MOV16 RP2,RP0
.org 0x170F
    INC16 RP0 ; game.c:775      INC16 RP0
.org 0x1711
    LDI R1,0x00 ; game.c:776      LDI R1,0
.org 0x1714
    STXI [RP3+5],R0 ; game.c:777      STXI [RP3+5],R0
.org 0x1717
    MOV16 RP0,RP2 ; game.c:778      MOV16 RP0,RP2
.org 0x1719
    MOV16 RP1,RP0 ; game.c:779      MOV16 RP1,RP0
.org 0x171B
    POP16 RP0 ; game.c:780      POP16 RP0
.org 0x171D
    ADD16 RP0,RP1 ; game.c:781      ADD16 RP0,RP1
.org 0x171F
    LDX R0,[RP0] ; game.c:782      LDX R0,[RP0]
.org 0x1721
    LDI R1,0x00 ; game.c:783      LDI R1,0
.org 0x1724
    LDI R1,0x00 ; game.c:784      LDI R1,0
.org 0x1727
    POP16 RP1 ; game.c:785      POP16 RP1
.org 0x1729
    STX [RP1],R0 ; game.c:786      STX [RP1],R0
.org 0x172B
    LDXI R0,[RP3+5] ; game.c:789      LDXI R0,[RP3+5]
.org 0x172E
    LDI R1,0x00 ; game.c:790      LDI R1,0
.org 0x1731
    LDI16 RP1,0x0034 ; game.c:791      LDI16 RP1,0x0034
.org 0x1735
    CMP16 RP0,RP1 ; game.c:792      CMP16 RP0,RP1
.org 0x1737
    BLT -90 ; game.c:793      BLT L_77
.org 0x1739
    LDI16 RP0,0x0000 ; game.c:798      LDI16 RP0,0x0000
.org 0x173D
    LDI R1,0x00 ; game.c:799      LDI R1,0
.org 0x1740
    STXI [RP3+2],R0 ; game.c:800      STXI [RP3+2],R0
.org 0x1743
    JR +39 ; game.c:801      JR L_85
.org 0x1745
    LDI16 RP0,0x81F4 ; game.c:803      LDI16 RP0,c_666F756E646174696F6E
.org 0x1749
    LDXI R2,[RP3+2] ; game.c:804      LDXI R2,[RP3+2]
.org 0x174C
    LDI R3,0x00 ; game.c:805      LDI R3,0
.org 0x174F
    ADD16 RP0,RP1 ; game.c:806      ADD16 RP0,RP1
.org 0x1751
    PUSH16 RP0 ; game.c:807      PUSH16 RP0
.org 0x1753
    LDI16 RP0,0x0000 ; game.c:808      LDI16 RP0,0x0000
.org 0x1757
    LDI R1,0x00 ; game.c:809      LDI R1,0
.org 0x175A
    POP16 RP1 ; game.c:810      POP16 RP1
.org 0x175C
    STX [RP1],R0 ; game.c:811      STX [RP1],R0
.org 0x175E
    LDXI R0,[RP3+2] ; game.c:813      LDXI R0,[RP3+2]
.org 0x1761
    LDI R1,0x00 ; game.c:814      LDI R1,0
.org 0x1764
    INC16 RP0 ; game.c:815      INC16 RP0
.org 0x1766
    LDI R1,0x00 ; game.c:816      LDI R1,0
.org 0x1769
    STXI [RP3+2],R0 ; game.c:817      STXI [RP3+2],R0
.org 0x176C
    LDXI R0,[RP3+2] ; game.c:819      LDXI R0,[RP3+2]
.org 0x176F
    LDI R1,0x00 ; game.c:820      LDI R1,0
.org 0x1772
    LDI16 RP1,0x0004 ; game.c:821      LDI16 RP1,0x0004
.org 0x1776
    CMP16 RP0,RP1 ; game.c:822      CMP16 RP0,RP1
.org 0x1778
    BLT -53 ; game.c:823      BLT L_82
.org 0x177A
    LDI16 RP0,0x0000 ; game.c:827      LDI16 RP0,0x0000
.org 0x177E
    ST16 [0x81F8],RP0 ; game.c:828      ST16 [c_6D6F766573+0],RP0
.org 0x1782
    LDI16 RP0,0x0000 ; game.c:829      LDI16 RP0,0x0000
.org 0x1786
    ST16 [0x81FA],RP0 ; game.c:830      ST16 [c_73636F7265+0],RP0
.org 0x178A
    LDI16 RP0,0x0000 ; game.c:831      LDI16 RP0,0x0000
.org 0x178E
    LDI R1,0x00 ; game.c:832      LDI R1,0
.org 0x1791
    ST [0x81FE],R0 ; game.c:833      ST [g_head_494+0],R0
.org 0x1795
    LDI16 RP0,0x0000 ; game.c:834      LDI16 RP0,0x0000
.org 0x1799
    LDI R1,0x00 ; game.c:835      LDI R1,0
.org 0x179C
    ST [0x81FF],R0 ; game.c:836      ST [g_depth_495+0],R0
.org 0x17A0
    LDI16 RP0,0x1FFF ; game.c:837      LDI16 RP0,0x1FFF
.org 0x17A4
    ST16 [0x81FC],RP0 ; game.c:838      ST16 [c_67616D655F6469727479+0],RP0
.org 0x17A8
    LDI16 RP0,0x0000 ; game.c:840      LDI16 RP0,0
.org 0x17AC
    LDI16 RP1,0x000A ; game.c:842      LDI16 RP1,10
.org 0x17B0
    ADD16 RP3,RP1 ; game.c:843      ADD16 RP3,RP1
.org 0x17B2
    RET ; game.c:844      RET
.org 0x17B3
    LDI16 RP1,0x000A ; game.c:848      LDI16 RP1,10
.org 0x17B7
    SUB16 RP3,RP1 ; game.c:849      SUB16 RP3,RP1
.org 0x17B9
    LDI16 RP1,0xA000 ; game.c:850      LDI16 RP1,0xA000
.org 0x17BD
    CMP16 RP3,RP1 ; game.c:851      CMP16 RP3,RP1
.org 0x17BF
    BHS +3 ; game.c:852      BHS +3
.org 0x17C1
    JMP 0x2ADA ; game.c:853      JMP __frame_fault
.org 0x17C4
    LD R0,[0x81F2] ; game.c:856      LD R0,[c_6E73]
.org 0x17C8
    LDI R1,0x00 ; game.c:857      LDI R1,0
.org 0x17CB
    OR R0,R1 ; game.c:858      OR R0,R1
.org 0x17CD
    BEQ +104 ; game.c:859      BEQ L_89
.org 0x17CF
    CALL 0x24E1 ; game.c:861      CALL fn_save_44
.org 0x17D2
    LDI16 RP0,0x81BE ; game.c:862      LDI16 RP0,c_7761737465
.org 0x17D6
    PUSH16 RP0 ; game.c:863      PUSH16 RP0
.org 0x17D8
    LD R0,[0x81F3] ; game.c:864      LD R0,[c_6E77]
.org 0x17DC
    LDI R1,0x00 ; game.c:865      LDI R1,0
.org 0x17DF
    MOV16 RP2,RP0 ; game.c:866      MOV16 RP2,RP0
.org 0x17E1
    INC16 RP0 ; game.c:867      INC16 RP0
.org 0x17E3
    LDI R1,0x00 ; game.c:868      LDI R1,0
.org 0x17E6
    ST [0x81F3],R0 ; game.c:869      ST [c_6E77+0],R0
.org 0x17EA
    MOV16 RP0,RP2 ; game.c:870      MOV16 RP0,RP2
.org 0x17EC
    MOV16 RP1,RP0 ; game.c:871      MOV16 RP1,RP0
.org 0x17EE
    POP16 RP0 ; game.c:872      POP16 RP0
.org 0x17F0
    ADD16 RP0,RP1 ; game.c:873      ADD16 RP0,RP1
.org 0x17F2
    PUSH16 RP0 ; game.c:874      PUSH16 RP0
.org 0x17F4
    LDI16 RP0,0x818A ; game.c:875      LDI16 RP0,c_73746F636B
.org 0x17F8
    PUSH16 RP0 ; game.c:876      PUSH16 RP0
.org 0x17FA
    LD R0,[0x81F2] ; game.c:877      LD R0,[c_6E73]
.org 0x17FE
    LDI R1,0x00 ; game.c:878      LDI R1,0
.org 0x1801
    DEC16 RP0 ; game.c:879      DEC16 RP0
.org 0x1803
    LDI R1,0x00 ; game.c:880      LDI R1,0
.org 0x1806
    ST [0x81F2],R0 ; game.c:881      ST [c_6E73+0],R0
.org 0x180A
    MOV16 RP1,RP0 ; game.c:882      MOV16 RP1,RP0
.org 0x180C
    POP16 RP0 ; game.c:883      POP16 RP0
.org 0x180E
    ADD16 RP0,RP1 ; game.c:884      ADD16 RP0,RP1
.org 0x1810
    LDX R0,[RP0] ; game.c:885      LDX R0,[RP0]
.org 0x1812
    LDI R1,0x00 ; game.c:886      LDI R1,0
.org 0x1815
    LDI R1,0x00 ; game.c:887      LDI R1,0
.org 0x1818
    POP16 RP1 ; game.c:888      POP16 RP1
.org 0x181A
    STX [RP1],R0 ; game.c:889      STX [RP1],R0
.org 0x181C
    LD16 RP0,[0x81F8] ; game.c:890      LD16 RP0,[c_6D6F766573]
.org 0x1820
    INC16 RP0 ; game.c:891      INC16 RP0
.org 0x1822
    ST16 [0x81F8],RP0 ; game.c:892      ST16 [c_6D6F766573+0],RP0
.org 0x1826
    LD16 RP0,[0x81FC] ; game.c:893      LD16 RP0,[c_67616D655F6469727479]
.org 0x182A
    ORI R0,0x80 ; game.c:894      ORI R0,128
.org 0x182D
    ORI R1,0x01 ; game.c:895      ORI R1,1
.org 0x1830
    ST16 [0x81FC],RP0 ; game.c:896      ST16 [c_67616D655F6469727479+0],RP0
.org 0x1834
    JMP 0x18C5 ; game.c:898      JMP L_90
.org 0x1837
    LD R0,[0x81F3] ; game.c:900      LD R0,[c_6E77]
.org 0x183B
    LDI R1,0x00 ; game.c:901      LDI R1,0
.org 0x183E
    OR R0,R1 ; game.c:902      OR R0,R1
.org 0x1840
    BNE +3 ; game.c:903      BNE +3
.org 0x1842
    JMP 0x18C5 ; game.c:904      JMP L_92
.org 0x1845
    CALL 0x24E1 ; game.c:905      CALL fn_save_44
.org 0x1848
    LDI16 RP0,0x0014 ; game.c:906      LDI16 RP0,0x0014
.org 0x184C
    LDI R1,0x00 ; game.c:907      LDI R1,0
.org 0x184F
    PUSH16 RP0 ; game.c:908      PUSH16 RP0
.org 0x1851
    CALL 0x2961 ; game.c:909      CALL fn_penalty_46
.org 0x1854
    ADJSP +2 ; game.c:910      ADJSP +2
.org 0x1856
    JR +74 ; game.c:911      JR L_99
.org 0x1858
    LDI16 RP0,0x818A ; game.c:913      LDI16 RP0,c_73746F636B
.org 0x185C
    PUSH16 RP0 ; game.c:914      PUSH16 RP0
.org 0x185E
    LD R0,[0x81F2] ; game.c:915      LD R0,[c_6E73]
.org 0x1862
    LDI R1,0x00 ; game.c:916      LDI R1,0
.org 0x1865
    MOV16 RP2,RP0 ; game.c:917      MOV16 RP2,RP0
.org 0x1867
    INC16 RP0 ; game.c:918      INC16 RP0
.org 0x1869
    LDI R1,0x00 ; game.c:919      LDI R1,0
.org 0x186C
    ST [0x81F2],R0 ; game.c:920      ST [c_6E73+0],R0
.org 0x1870
    MOV16 RP0,RP2 ; game.c:921      MOV16 RP0,RP2
.org 0x1872
    MOV16 RP1,RP0 ; game.c:922      MOV16 RP1,RP0
.org 0x1874
    POP16 RP0 ; game.c:923      POP16 RP0
.org 0x1876
    ADD16 RP0,RP1 ; game.c:924      ADD16 RP0,RP1
.org 0x1878
    PUSH16 RP0 ; game.c:925      PUSH16 RP0
.org 0x187A
    LDI16 RP0,0x81BE ; game.c:926      LDI16 RP0,c_7761737465
.org 0x187E
    PUSH16 RP0 ; game.c:927      PUSH16 RP0
.org 0x1880
    LD R0,[0x81F3] ; game.c:928      LD R0,[c_6E77]
.org 0x1884
    LDI R1,0x00 ; game.c:929      LDI R1,0
.org 0x1887
    DEC16 RP0 ; game.c:930      DEC16 RP0
.org 0x1889
    LDI R1,0x00 ; game.c:931      LDI R1,0
.org 0x188C
    ST [0x81F3],R0 ; game.c:932      ST [c_6E77+0],R0
.org 0x1890
    MOV16 RP1,RP0 ; game.c:933      MOV16 RP1,RP0
.org 0x1892
    POP16 RP0 ; game.c:934      POP16 RP0
.org 0x1894
    ADD16 RP0,RP1 ; game.c:935      ADD16 RP0,RP1
.org 0x1896
    LDX R0,[RP0] ; game.c:936      LDX R0,[RP0]
.org 0x1898
    LDI R1,0x00 ; game.c:937      LDI R1,0
.org 0x189B
    LDI R1,0x00 ; game.c:938      LDI R1,0
.org 0x189E
    POP16 RP1 ; game.c:939      POP16 RP1
.org 0x18A0
    STX [RP1],R0 ; game.c:940      STX [RP1],R0
.org 0x18A2
    LD R0,[0x81F3] ; game.c:943      LD R0,[c_6E77]
.org 0x18A6
    LDI R1,0x00 ; game.c:944      LDI R1,0
.org 0x18A9
    OR R0,R1 ; game.c:945      OR R0,R1
.org 0x18AB
    BNE -85 ; game.c:946      BNE L_96
.org 0x18AD
    LD16 RP0,[0x81F8] ; game.c:950      LD16 RP0,[c_6D6F766573]
.org 0x18B1
    INC16 RP0 ; game.c:951      INC16 RP0
.org 0x18B3
    ST16 [0x81F8],RP0 ; game.c:952      ST16 [c_6D6F766573+0],RP0
.org 0x18B7
    LD16 RP0,[0x81FC] ; game.c:953      LD16 RP0,[c_67616D655F6469727479]
.org 0x18BB
    ORI R0,0x80 ; game.c:954      ORI R0,128
.org 0x18BE
    ORI R1,0x01 ; game.c:955      ORI R1,1
.org 0x18C1
    ST16 [0x81FC],RP0 ; game.c:956      ST16 [c_67616D655F6469727479+0],RP0
.org 0x18C5
    LDI16 RP0,0x0000 ; game.c:961      LDI16 RP0,0
.org 0x18C9
    LDI16 RP1,0x000A ; game.c:963      LDI16 RP1,10
.org 0x18CD
    ADD16 RP3,RP1 ; game.c:964      ADD16 RP3,RP1
.org 0x18CF
    RET ; game.c:965      RET
.org 0x18D0
    LDI16 RP1,0x000B ; game.c:969      LDI16 RP1,11
.org 0x18D4
    SUB16 RP3,RP1 ; game.c:970      SUB16 RP3,RP1
.org 0x18D6
    LDI16 RP1,0xA000 ; game.c:971      LDI16 RP1,0xA000
.org 0x18DA
    CMP16 RP3,RP1 ; game.c:972      CMP16 RP3,RP1
.org 0x18DC
    BHS +3 ; game.c:973      BHS +3
.org 0x18DE
    JMP 0x2ADA ; game.c:974      JMP __frame_fault
.org 0x18E1
    LDS16 RP0,[SP+6] ; game.c:975      LDS16 RP0,[SP+6]
.org 0x18E4
    STXI [RP3+0],R0 ; game.c:976      STXI [RP3+0],R0
.org 0x18E7
    LDS16 RP0,[SP+4] ; game.c:977      LDS16 RP0,[SP+4]
.org 0x18EA
    STXI [RP3+1],R0 ; game.c:978      STXI [RP3+1],R0
.org 0x18ED
    LDS16 RP0,[SP+2] ; game.c:979      LDS16 RP0,[SP+2]
.org 0x18F0
    STXI [RP3+2],R0 ; game.c:980      STXI [RP3+2],R0
.org 0x18F3
    LDI16 RP0,0x0001 ; game.c:984      LDI16 RP0,0x0001
.org 0x18F7
    LDI R1,0x00 ; game.c:985      LDI R1,0
.org 0x18FA
    STXI [RP3+4],R0 ; game.c:986      STXI [RP3+4],R0
.org 0x18FD
    LDI16 RP0,0x0000 ; game.c:990      LDI16 RP0,0x0000
.org 0x1901
    STXI16 [RP3+7],RP0 ; game.c:991      STXI16 [RP3+7],RP0
.org 0x1904
    LDI16 RP0,0x0000 ; game.c:993      LDI16 RP0,0x0000
.org 0x1908
    STXI16 [RP3+9],RP0 ; game.c:994      STXI16 [RP3+9],RP0
.org 0x190B
    LDXI R0,[RP3+0] ; game.c:997      LDXI R0,[RP3+0]
.org 0x190E
    LDI R1,0x00 ; game.c:998      LDI R1,0
.org 0x1911
    LDXI R2,[RP3+2] ; game.c:999      LDXI R2,[RP3+2]
.org 0x1914
    LDI R3,0x00 ; game.c:1000      LDI R3,0
.org 0x1917
    CMP16 RP0,RP1 ; game.c:1001      CMP16 RP0,RP1
.org 0x1919
    BEQ +34 ; game.c:1002      BEQ L_115
.org 0x191B
    LDXI R0,[RP3+2] ; game.c:1004      LDXI R0,[RP3+2]
.org 0x191E
    LDI R1,0x00 ; game.c:1005      LDI R1,0
.org 0x1921
    LDI16 RP1,0x0007 ; game.c:1006      LDI16 RP1,0x0007
.org 0x1925
    CMP16 RP0,RP1 ; game.c:1007      CMP16 RP0,RP1
.org 0x1927
    LDI16 RP0,0x0001 ; game.c:1008      LDI16 RP0,1
.org 0x192B
    BEQ +4 ; game.c:1009      BEQ +4
.org 0x192D
    LDI16 RP0,0x0000 ; game.c:1010      LDI16 RP0,0
.org 0x1931
    OR R0,R1 ; game.c:1011      OR R0,R1
.org 0x1933
    LDI16 RP0,0x0000 ; game.c:1012      LDI16 RP0,0
.org 0x1937
    BEQ +2 ; game.c:1013      BEQ +2
.org 0x1939
    INC16 RP0 ; game.c:1014      INC16 RP0
.org 0x193B
    JR +4 ; game.c:1015      JR L_116
.org 0x193D
    LDI16 RP0,0x0001 ; game.c:1017      LDI16 RP0,1
.org 0x1941
    OR R0,R1 ; game.c:1019      OR R0,R1
.org 0x1943
    BNE +34 ; game.c:1020      BNE L_113
.org 0x1945
    LDXI R0,[RP3+2] ; game.c:1022      LDXI R0,[RP3+2]
.org 0x1948
    LDI R1,0x00 ; game.c:1023      LDI R1,0
.org 0x194B
    LDI16 RP1,0x0008 ; game.c:1024      LDI16 RP1,0x0008
.org 0x194F
    CMP16 RP0,RP1 ; game.c:1025      CMP16 RP0,RP1
.org 0x1951
    LDI16 RP0,0x0001 ; game.c:1026      LDI16 RP0,1
.org 0x1955
    BEQ +4 ; game.c:1027      BEQ +4
.org 0x1957
    LDI16 RP0,0x0000 ; game.c:1028      LDI16 RP0,0
.org 0x195B
    OR R0,R1 ; game.c:1029      OR R0,R1
.org 0x195D
    LDI16 RP0,0x0000 ; game.c:1030      LDI16 RP0,0
.org 0x1961
    BEQ +2 ; game.c:1031      BEQ +2
.org 0x1963
    INC16 RP0 ; game.c:1032      INC16 RP0
.org 0x1965
    JR +4 ; game.c:1033      JR L_114
.org 0x1967
    LDI16 RP0,0x0001 ; game.c:1035      LDI16 RP0,1
.org 0x196B
    OR R0,R1 ; game.c:1037      OR R0,R1
.org 0x196D
    BNE +34 ; game.c:1038      BNE L_111
.org 0x196F
    LDXI R0,[RP3+2] ; game.c:1040      LDXI R0,[RP3+2]
.org 0x1972
    LDI R1,0x00 ; game.c:1041      LDI R1,0
.org 0x1975
    LDI16 RP1,0x000C ; game.c:1042      LDI16 RP1,0x000C
.org 0x1979
    CMP16 RP0,RP1 ; game.c:1043      CMP16 RP0,RP1
.org 0x197B
    LDI16 RP0,0x0001 ; game.c:1044      LDI16 RP0,1
.org 0x197F
    BGT +4 ; game.c:1045      BGT +4
.org 0x1981
    LDI16 RP0,0x0000 ; game.c:1046      LDI16 RP0,0
.org 0x1985
    OR R0,R1 ; game.c:1047      OR R0,R1
.org 0x1987
    LDI16 RP0,0x0000 ; game.c:1048      LDI16 RP0,0
.org 0x198B
    BEQ +2 ; game.c:1049      BEQ +2
.org 0x198D
    INC16 RP0 ; game.c:1050      INC16 RP0
.org 0x198F
    JR +4 ; game.c:1051      JR L_112
.org 0x1991
    LDI16 RP0,0x0001 ; game.c:1053      LDI16 RP0,1
.org 0x1995
    OR R0,R1 ; game.c:1055      OR R0,R1
.org 0x1997
    BEQ +10 ; game.c:1056      BEQ L_109
.org 0x1999
    LDI16 RP0,0x0000 ; game.c:1058      LDI16 RP0,0x0000
.org 0x199D
    LDI R1,0x00 ; game.c:1059      LDI R1,0
.org 0x19A0
    JMP 0x1FAA ; game.c:1060      JMP L_100
.org 0x19A3
    LDXI R0,[RP3+0] ; game.c:1063      LDXI R0,[RP3+0]
.org 0x19A6
    LDI R1,0x00 ; game.c:1064      LDI R1,0
.org 0x19A9
    LDI16 RP1,0x0007 ; game.c:1065      LDI16 RP1,0x0007
.org 0x19AD
    CMP16 RP0,RP1 ; game.c:1066      CMP16 RP0,RP1
.org 0x19AF
    BLT +3 ; game.c:1067      BLT +3
.org 0x19B1
    JMP 0x1A6A ; game.c:1068      JMP L_117
.org 0x19B4
    LDXI R0,[RP3+1] ; game.c:1069      LDXI R0,[RP3+1]
.org 0x19B7
    LDI R1,0x00 ; game.c:1070      LDI R1,0
.org 0x19BA
    PUSH16 RP0 ; game.c:1071      PUSH16 RP0
.org 0x19BC
    LDI16 RP0,0x8183 ; game.c:1072      LDI16 RP0,c_68696464656E
.org 0x19C0
    LDXI R2,[RP3+0] ; game.c:1073      LDXI R2,[RP3+0]
.org 0x19C3
    LDI R3,0x00 ; game.c:1074      LDI R3,0
.org 0x19C6
    ADD16 RP0,RP1 ; game.c:1075      ADD16 RP0,RP1
.org 0x19C8
    LDX R0,[RP0] ; game.c:1076      LDX R0,[RP0]
.org 0x19CA
    LDI R1,0x00 ; game.c:1077      LDI R1,0
.org 0x19CD
    MOV16 RP1,RP0 ; game.c:1078      MOV16 RP1,RP0
.org 0x19CF
    POP16 RP0 ; game.c:1079      POP16 RP0
.org 0x19D1
    CMP16 RP0,RP1 ; game.c:1080      CMP16 RP0,RP1
.org 0x19D3
    BLT +53 ; game.c:1081      BLT L_122
.org 0x19D5
    LDXI R0,[RP3+1] ; game.c:1083      LDXI R0,[RP3+1]
.org 0x19D8
    LDI R1,0x00 ; game.c:1084      LDI R1,0
.org 0x19DB
    PUSH16 RP0 ; game.c:1085      PUSH16 RP0
.org 0x19DD
    LDI16 RP0,0x817C ; game.c:1086      LDI16 RP0,c_636F756E74
.org 0x19E1
    LDXI R2,[RP3+0] ; game.c:1087      LDXI R2,[RP3+0]
.org 0x19E4
    LDI R3,0x00 ; game.c:1088      LDI R3,0
.org 0x19E7
    ADD16 RP0,RP1 ; game.c:1089      ADD16 RP0,RP1
.org 0x19E9
    LDX R0,[RP0] ; game.c:1090      LDX R0,[RP0]
.org 0x19EB
    LDI R1,0x00 ; game.c:1091      LDI R1,0
.org 0x19EE
    MOV16 RP1,RP0 ; game.c:1092      MOV16 RP1,RP0
.org 0x19F0
    POP16 RP0 ; game.c:1093      POP16 RP0
.org 0x19F2
    CMP16 RP0,RP1 ; game.c:1094      CMP16 RP0,RP1
.org 0x19F4
    LDI16 RP0,0x0001 ; game.c:1095      LDI16 RP0,1
.org 0x19F8
    BGE +4 ; game.c:1096      BGE +4
.org 0x19FA
    LDI16 RP0,0x0000 ; game.c:1097      LDI16 RP0,0
.org 0x19FE
    OR R0,R1 ; game.c:1098      OR R0,R1
.org 0x1A00
    LDI16 RP0,0x0000 ; game.c:1099      LDI16 RP0,0
.org 0x1A04
    BEQ +2 ; game.c:1100      BEQ +2
.org 0x1A06
    INC16 RP0 ; game.c:1101      INC16 RP0
.org 0x1A08
    JR +4 ; game.c:1102      JR L_123
.org 0x1A0A
    LDI16 RP0,0x0001 ; game.c:1104      LDI16 RP0,1
.org 0x1A0E
    OR R0,R1 ; game.c:1106      OR R0,R1
.org 0x1A10
    BEQ +10 ; game.c:1107      BEQ L_120
.org 0x1A12
    LDI16 RP0,0x0000 ; game.c:1109      LDI16 RP0,0x0000
.org 0x1A16
    LDI R1,0x00 ; game.c:1110      LDI R1,0
.org 0x1A19
    JMP 0x1FAA ; game.c:1111      JMP L_100
.org 0x1A1C
    LDXI R0,[RP3+0] ; game.c:1113      LDXI R0,[RP3+0]
.org 0x1A1F
    LDI R1,0x00 ; game.c:1114      LDI R1,0
.org 0x1A22
    LDI16 RP1,0x0034 ; game.c:1115      LDI16 RP1,0x0034
.org 0x1A26
    CALL 0x2ADD ; game.c:1116      CALL __mul
.org 0x1A29
    LDXI R2,[RP3+1] ; game.c:1117      LDXI R2,[RP3+1]
.org 0x1A2C
    LDI R3,0x00 ; game.c:1118      LDI R3,0
.org 0x1A2F
    ADD16 RP0,RP1 ; game.c:1119      ADD16 RP0,RP1
.org 0x1A31
    STXI16 [RP3+7],RP0 ; game.c:1120      STXI16 [RP3+7],RP0
.org 0x1A34
    LDI16 RP0,0x8010 ; game.c:1121      LDI16 RP0,c_6361726473
.org 0x1A38
    LDXI16 RP1,[RP3+7] ; game.c:1122      LDXI16 RP1,[RP3+7]
.org 0x1A3B
    ADD16 RP0,RP1 ; game.c:1123      ADD16 RP0,RP1
.org 0x1A3D
    LDX R0,[RP0] ; game.c:1124      LDX R0,[RP0]
.org 0x1A3F
    LDI R1,0x00 ; game.c:1125      LDI R1,0
.org 0x1A42
    LDI R1,0x00 ; game.c:1126      LDI R1,0
.org 0x1A45
    STXI [RP3+3],R0 ; game.c:1127      STXI [RP3+3],R0
.org 0x1A48
    LDI16 RP0,0x817C ; game.c:1128      LDI16 RP0,c_636F756E74
.org 0x1A4C
    LDXI R2,[RP3+0] ; game.c:1129      LDXI R2,[RP3+0]
.org 0x1A4F
    LDI R3,0x00 ; game.c:1130      LDI R3,0
.org 0x1A52
    ADD16 RP0,RP1 ; game.c:1131      ADD16 RP0,RP1
.org 0x1A54
    LDX R0,[RP0] ; game.c:1132      LDX R0,[RP0]
.org 0x1A56
    LDI R1,0x00 ; game.c:1133      LDI R1,0
.org 0x1A59
    LDXI R2,[RP3+1] ; game.c:1134      LDXI R2,[RP3+1]
.org 0x1A5C
    LDI R3,0x00 ; game.c:1135      LDI R3,0
.org 0x1A5F
    SUB16 RP0,RP1 ; game.c:1136      SUB16 RP0,RP1
.org 0x1A61
    LDI R1,0x00 ; game.c:1137      LDI R1,0
.org 0x1A64
    STXI [RP3+4],R0 ; game.c:1138      STXI [RP3+4],R0
.org 0x1A67
    JMP 0x1B73 ; game.c:1140      JMP L_118
.org 0x1A6A
    LDXI R0,[RP3+0] ; game.c:1143      LDXI R0,[RP3+0]
.org 0x1A6D
    LDI R1,0x00 ; game.c:1144      LDI R1,0
.org 0x1A70
    LDI16 RP1,0x0008 ; game.c:1145      LDI16 RP1,0x0008
.org 0x1A74
    CMP16 RP0,RP1 ; game.c:1146      CMP16 RP0,RP1
.org 0x1A76
    BNE +66 ; game.c:1147      BNE L_124
.org 0x1A78
    LD R0,[0x81F3] ; game.c:1149      LD R0,[c_6E77]
.org 0x1A7C
    LDI R1,0x00 ; game.c:1150      LDI R1,0
.org 0x1A7F
    OR R0,R1 ; game.c:1151      OR R0,R1
.org 0x1A81
    LDI16 RP0,0x0000 ; game.c:1152      LDI16 RP0,0
.org 0x1A85
    BNE +2 ; game.c:1153      BNE +2
.org 0x1A87
    INC16 RP0 ; game.c:1154      INC16 RP0
.org 0x1A89
    OR R0,R1 ; game.c:1155      OR R0,R1
.org 0x1A8B
    BEQ +10 ; game.c:1156      BEQ L_127
.org 0x1A8D
    LDI16 RP0,0x0000 ; game.c:1158      LDI16 RP0,0x0000
.org 0x1A91
    LDI R1,0x00 ; game.c:1159      LDI R1,0
.org 0x1A94
    JMP 0x1FAA ; game.c:1160      JMP L_100
.org 0x1A97
    LDI16 RP0,0x81BE ; game.c:1162      LDI16 RP0,c_7761737465
.org 0x1A9B
    PUSH16 RP0 ; game.c:1163      PUSH16 RP0
.org 0x1A9D
    LD R0,[0x81F3] ; game.c:1164      LD R0,[c_6E77]
.org 0x1AA1
    LDI R1,0x00 ; game.c:1165      LDI R1,0
.org 0x1AA4
    DEC16 RP0 ; game.c:1166      DEC16 RP0
.org 0x1AA6
    MOV16 RP1,RP0 ; game.c:1167      MOV16 RP1,RP0
.org 0x1AA8
    POP16 RP0 ; game.c:1168      POP16 RP0
.org 0x1AAA
    ADD16 RP0,RP1 ; game.c:1169      ADD16 RP0,RP1
.org 0x1AAC
    LDX R0,[RP0] ; game.c:1170      LDX R0,[RP0]
.org 0x1AAE
    LDI R1,0x00 ; game.c:1171      LDI R1,0
.org 0x1AB1
    LDI R1,0x00 ; game.c:1172      LDI R1,0
.org 0x1AB4
    STXI [RP3+3],R0 ; game.c:1173      STXI [RP3+3],R0
.org 0x1AB7
    JMP 0x1B73 ; game.c:1175      JMP L_125
.org 0x1ABA
    LDXI R0,[RP3+0] ; game.c:1178      LDXI R0,[RP3+0]
.org 0x1ABD
    LDI R1,0x00 ; game.c:1179      LDI R1,0
.org 0x1AC0
    LDI16 RP1,0x0009 ; game.c:1180      LDI16 RP1,0x0009
.org 0x1AC4
    CMP16 RP0,RP1 ; game.c:1181      CMP16 RP0,RP1
.org 0x1AC6
    BLT +34 ; game.c:1182      BLT L_131
.org 0x1AC8
    LDXI R0,[RP3+0] ; game.c:1184      LDXI R0,[RP3+0]
.org 0x1ACB
    LDI R1,0x00 ; game.c:1185      LDI R1,0
.org 0x1ACE
    LDI16 RP1,0x000C ; game.c:1186      LDI16 RP1,0x000C
.org 0x1AD2
    CMP16 RP0,RP1 ; game.c:1187      CMP16 RP0,RP1
.org 0x1AD4
    LDI16 RP0,0x0001 ; game.c:1188      LDI16 RP0,1
.org 0x1AD8
    BLE +4 ; game.c:1189      BLE +4
.org 0x1ADA
    LDI16 RP0,0x0000 ; game.c:1190      LDI16 RP0,0
.org 0x1ADE
    OR R0,R1 ; game.c:1191      OR R0,R1
.org 0x1AE0
    LDI16 RP0,0x0000 ; game.c:1192      LDI16 RP0,0
.org 0x1AE4
    BEQ +2 ; game.c:1193      BEQ +2
.org 0x1AE6
    INC16 RP0 ; game.c:1194      INC16 RP0
.org 0x1AE8
    JR +4 ; game.c:1195      JR L_132
.org 0x1AEA
    LDI16 RP0,0x0000 ; game.c:1197      LDI16 RP0,0
.org 0x1AEE
    OR R0,R1 ; game.c:1199      OR R0,R1
.org 0x1AF0
    BEQ +119 ; game.c:1200      BEQ L_129
.org 0x1AF2
    LDI16 RP0,0x81F4 ; game.c:1202      LDI16 RP0,c_666F756E646174696F6E
.org 0x1AF6
    PUSH16 RP0 ; game.c:1203      PUSH16 RP0
.org 0x1AF8
    LDXI R0,[RP3+0] ; game.c:1204      LDXI R0,[RP3+0]
.org 0x1AFB
    LDI R1,0x00 ; game.c:1205      LDI R1,0
.org 0x1AFE
    LDI16 RP1,0x0009 ; game.c:1206      LDI16 RP1,0x0009
.org 0x1B02
    SUB16 RP0,RP1 ; game.c:1207      SUB16 RP0,RP1
.org 0x1B04
    MOV16 RP1,RP0 ; game.c:1208      MOV16 RP1,RP0
.org 0x1B06
    POP16 RP0 ; game.c:1209      POP16 RP0
.org 0x1B08
    ADD16 RP0,RP1 ; game.c:1210      ADD16 RP0,RP1
.org 0x1B0A
    LDX R0,[RP0] ; game.c:1211      LDX R0,[RP0]
.org 0x1B0C
    LDI R1,0x00 ; game.c:1212      LDI R1,0
.org 0x1B0F
    OR R0,R1 ; game.c:1213      OR R0,R1
.org 0x1B11
    LDI16 RP0,0x0000 ; game.c:1214      LDI16 RP0,0
.org 0x1B15
    BNE +2 ; game.c:1215      BNE +2
.org 0x1B17
    INC16 RP0 ; game.c:1216      INC16 RP0
.org 0x1B19
    OR R0,R1 ; game.c:1217      OR R0,R1
.org 0x1B1B
    BEQ +10 ; game.c:1218      BEQ L_134
.org 0x1B1D
    LDI16 RP0,0x0000 ; game.c:1220      LDI16 RP0,0x0000
.org 0x1B21
    LDI R1,0x00 ; game.c:1221      LDI R1,0
.org 0x1B24
    JMP 0x1FAA ; game.c:1222      JMP L_100
.org 0x1B27
    LDXI R0,[RP3+0] ; game.c:1224      LDXI R0,[RP3+0]
.org 0x1B2A
    LDI R1,0x00 ; game.c:1225      LDI R1,0
.org 0x1B2D
    LDI16 RP1,0x0009 ; game.c:1226      LDI16 RP1,0x0009
.org 0x1B31
    SUB16 RP0,RP1 ; game.c:1227      SUB16 RP0,RP1
.org 0x1B33
    LDI16 RP1,0x000D ; game.c:1228      LDI16 RP1,0x000D
.org 0x1B37
    CALL 0x2ADD ; game.c:1229      CALL __mul
.org 0x1B3A
    PUSH16 RP0 ; game.c:1230      PUSH16 RP0
.org 0x1B3C
    LDI16 RP0,0x81F4 ; game.c:1231      LDI16 RP0,c_666F756E646174696F6E
.org 0x1B40
    PUSH16 RP0 ; game.c:1232      PUSH16 RP0
.org 0x1B42
    LDXI R0,[RP3+0] ; game.c:1233      LDXI R0,[RP3+0]
.org 0x1B45
    LDI R1,0x00 ; game.c:1234      LDI R1,0
.org 0x1B48
    LDI16 RP1,0x0009 ; game.c:1235      LDI16 RP1,0x0009
.org 0x1B4C
    SUB16 RP0,RP1 ; game.c:1236      SUB16 RP0,RP1
.org 0x1B4E
    MOV16 RP1,RP0 ; game.c:1237      MOV16 RP1,RP0
.org 0x1B50
    POP16 RP0 ; game.c:1238      POP16 RP0
.org 0x1B52
    ADD16 RP0,RP1 ; game.c:1239      ADD16 RP0,RP1
.org 0x1B54
    LDX R0,[RP0] ; game.c:1240      LDX R0,[RP0]
.org 0x1B56
    LDI R1,0x00 ; game.c:1241      LDI R1,0
.org 0x1B59
    MOV16 RP1,RP0 ; game.c:1242      MOV16 RP1,RP0
.org 0x1B5B
    POP16 RP0 ; game.c:1243      POP16 RP0
.org 0x1B5D
    ADD16 RP0,RP1 ; game.c:1244      ADD16 RP0,RP1
.org 0x1B5F
    DEC16 RP0 ; game.c:1245      DEC16 RP0
.org 0x1B61
    LDI R1,0x00 ; game.c:1246      LDI R1,0
.org 0x1B64
    STXI [RP3+3],R0 ; game.c:1247      STXI [RP3+3],R0
.org 0x1B67
    JR +10 ; game.c:1249      JR L_130
.org 0x1B69
    LDI16 RP0,0x0000 ; game.c:1252      LDI16 RP0,0x0000
.org 0x1B6D
    LDI R1,0x00 ; game.c:1253      LDI R1,0
.org 0x1B70
    JMP 0x1FAA ; game.c:1254      JMP L_100
.org 0x1B73
    LDXI R0,[RP3+2] ; game.c:1259      LDXI R0,[RP3+2]
.org 0x1B76
    LDI R1,0x00 ; game.c:1260      LDI R1,0
.org 0x1B79
    LDI16 RP1,0x0007 ; game.c:1261      LDI16 RP1,0x0007
.org 0x1B7D
    CMP16 RP0,RP1 ; game.c:1262      CMP16 RP0,RP1
.org 0x1B7F
    BLT +3 ; game.c:1263      BLT +3
.org 0x1B81
    JMP 0x1D6F ; game.c:1264      JMP L_136
.org 0x1B84
    LDXI R0,[RP3+2] ; game.c:1265      LDXI R0,[RP3+2]
.org 0x1B87
    LDI R1,0x00 ; game.c:1266      LDI R1,0
.org 0x1B8A
    LDI16 RP1,0x0034 ; game.c:1267      LDI16 RP1,0x0034
.org 0x1B8E
    CALL 0x2ADD ; game.c:1268      CALL __mul
.org 0x1B91
    PUSH16 RP0 ; game.c:1269      PUSH16 RP0
.org 0x1B93
    LDI16 RP0,0x817C ; game.c:1270      LDI16 RP0,c_636F756E74
.org 0x1B97
    LDXI R2,[RP3+2] ; game.c:1271      LDXI R2,[RP3+2]
.org 0x1B9A
    LDI R3,0x00 ; game.c:1272      LDI R3,0
.org 0x1B9D
    ADD16 RP0,RP1 ; game.c:1273      ADD16 RP0,RP1
.org 0x1B9F
    LDX R0,[RP0] ; game.c:1274      LDX R0,[RP0]
.org 0x1BA1
    LDI R1,0x00 ; game.c:1275      LDI R1,0
.org 0x1BA4
    MOV16 RP1,RP0 ; game.c:1276      MOV16 RP1,RP0
.org 0x1BA6
    POP16 RP0 ; game.c:1277      POP16 RP0
.org 0x1BA8
    ADD16 RP0,RP1 ; game.c:1278      ADD16 RP0,RP1
.org 0x1BAA
    STXI16 [RP3+9],RP0 ; game.c:1279      STXI16 [RP3+9],RP0
.org 0x1BAD
    LDI16 RP0,0x817C ; game.c:1280      LDI16 RP0,c_636F756E74
.org 0x1BB1
    LDXI R2,[RP3+2] ; game.c:1281      LDXI R2,[RP3+2]
.org 0x1BB4
    LDI R3,0x00 ; game.c:1282      LDI R3,0
.org 0x1BB7
    ADD16 RP0,RP1 ; game.c:1283      ADD16 RP0,RP1
.org 0x1BB9
    LDX R0,[RP0] ; game.c:1284      LDX R0,[RP0]
.org 0x1BBB
    LDI R1,0x00 ; game.c:1285      LDI R1,0
.org 0x1BBE
    OR R0,R1 ; game.c:1286      OR R0,R1
.org 0x1BC0
    BNE +3 ; game.c:1287      BNE +3
.org 0x1BC2
    JMP 0x1C5F ; game.c:1288      JMP L_139
.org 0x1BC5
    LDI16 RP0,0x8010 ; game.c:1289      LDI16 RP0,c_6361726473
.org 0x1BC9
    PUSH16 RP0 ; game.c:1290      PUSH16 RP0
.org 0x1BCB
    LDXI16 RP0,[RP3+9] ; game.c:1291      LDXI16 RP0,[RP3+9]
.org 0x1BCE
    DEC16 RP0 ; game.c:1292      DEC16 RP0
.org 0x1BD0
    MOV16 RP1,RP0 ; game.c:1293      MOV16 RP1,RP0
.org 0x1BD2
    POP16 RP0 ; game.c:1294      POP16 RP0
.org 0x1BD4
    ADD16 RP0,RP1 ; game.c:1295      ADD16 RP0,RP1
.org 0x1BD6
    LDX R0,[RP0] ; game.c:1296      LDX R0,[RP0]
.org 0x1BD8
    LDI R1,0x00 ; game.c:1297      LDI R1,0
.org 0x1BDB
    LDI R1,0x00 ; game.c:1298      LDI R1,0
.org 0x1BDE
    STXI [RP3+6],R0 ; game.c:1299      STXI [RP3+6],R0
.org 0x1BE1
    LDXI R0,[RP3+6] ; game.c:1300      LDXI R0,[RP3+6]
.org 0x1BE4
    LDI R1,0x00 ; game.c:1301      LDI R1,0
.org 0x1BE7
    LDI R1,0x00 ; game.c:1302      LDI R1,0
.org 0x1BEA
    PUSH16 RP0 ; game.c:1303      PUSH16 RP0
.org 0x1BEC
    CALL 0x2A39 ; game.c:1304      CALL fn_rank_48
.org 0x1BEF
    ADJSP +2 ; game.c:1305      ADJSP +2
.org 0x1BF1
    PUSH16 RP0 ; game.c:1306      PUSH16 RP0
.org 0x1BF3
    LDXI R0,[RP3+3] ; game.c:1307      LDXI R0,[RP3+3]
.org 0x1BF6
    LDI R1,0x00 ; game.c:1308      LDI R1,0
.org 0x1BF9
    LDI R1,0x00 ; game.c:1309      LDI R1,0
.org 0x1BFC
    PUSH16 RP0 ; game.c:1310      PUSH16 RP0
.org 0x1BFE
    CALL 0x2A39 ; game.c:1311      CALL fn_rank_48
.org 0x1C01
    ADJSP +2 ; game.c:1312      ADJSP +2
.org 0x1C03
    INC16 RP0 ; game.c:1313      INC16 RP0
.org 0x1C05
    MOV16 RP1,RP0 ; game.c:1314      MOV16 RP1,RP0
.org 0x1C07
    POP16 RP0 ; game.c:1315      POP16 RP0
.org 0x1C09
    CMP16 RP0,RP1 ; game.c:1316      CMP16 RP0,RP1
.org 0x1C0B
    BNE +62 ; game.c:1317      BNE L_144
.org 0x1C0D
    LDXI R0,[RP3+6] ; game.c:1319      LDXI R0,[RP3+6]
.org 0x1C10
    LDI R1,0x00 ; game.c:1320      LDI R1,0
.org 0x1C13
    LDI R1,0x00 ; game.c:1321      LDI R1,0
.org 0x1C16
    PUSH16 RP0 ; game.c:1322      PUSH16 RP0
.org 0x1C18
    CALL 0x2AA0 ; game.c:1323      CALL fn_red_50
.org 0x1C1B
    ADJSP +2 ; game.c:1324      ADJSP +2
.org 0x1C1D
    PUSH16 RP0 ; game.c:1325      PUSH16 RP0
.org 0x1C1F
    LDXI R0,[RP3+3] ; game.c:1326      LDXI R0,[RP3+3]
.org 0x1C22
    LDI R1,0x00 ; game.c:1327      LDI R1,0
.org 0x1C25
    LDI R1,0x00 ; game.c:1328      LDI R1,0
.org 0x1C28
    PUSH16 RP0 ; game.c:1329      PUSH16 RP0
.org 0x1C2A
    CALL 0x2AA0 ; game.c:1330      CALL fn_red_50
.org 0x1C2D
    ADJSP +2 ; game.c:1331      ADJSP +2
.org 0x1C2F
    MOV16 RP1,RP0 ; game.c:1332      MOV16 RP1,RP0
.org 0x1C31
    POP16 RP0 ; game.c:1333      POP16 RP0
.org 0x1C33
    CMP16 RP0,RP1 ; game.c:1334      CMP16 RP0,RP1
.org 0x1C35
    LDI16 RP0,0x0001 ; game.c:1335      LDI16 RP0,1
.org 0x1C39
    BEQ +4 ; game.c:1336      BEQ +4
.org 0x1C3B
    LDI16 RP0,0x0000 ; game.c:1337      LDI16 RP0,0
.org 0x1C3F
    OR R0,R1 ; game.c:1338      OR R0,R1
.org 0x1C41
    LDI16 RP0,0x0000 ; game.c:1339      LDI16 RP0,0
.org 0x1C45
    BEQ +2 ; game.c:1340      BEQ +2
.org 0x1C47
    INC16 RP0 ; game.c:1341      INC16 RP0
.org 0x1C49
    JR +4 ; game.c:1342      JR L_145
.org 0x1C4B
    LDI16 RP0,0x0001 ; game.c:1344      LDI16 RP0,1
.org 0x1C4F
    OR R0,R1 ; game.c:1346      OR R0,R1
.org 0x1C51
    BEQ +10 ; game.c:1347      BEQ L_142
.org 0x1C53
    LDI16 RP0,0x0000 ; game.c:1349      LDI16 RP0,0x0000
.org 0x1C57
    LDI R1,0x00 ; game.c:1350      LDI R1,0
.org 0x1C5A
    JMP 0x1FAA ; game.c:1351      JMP L_100
.org 0x1C5D
    JR +34 ; game.c:1354      JR L_140
.org 0x1C5F
    LDXI R0,[RP3+3] ; game.c:1356      LDXI R0,[RP3+3]
.org 0x1C62
    LDI R1,0x00 ; game.c:1357      LDI R1,0
.org 0x1C65
    LDI R1,0x00 ; game.c:1358      LDI R1,0
.org 0x1C68
    PUSH16 RP0 ; game.c:1359      PUSH16 RP0
.org 0x1C6A
    CALL 0x2A39 ; game.c:1360      CALL fn_rank_48
.org 0x1C6D
    ADJSP +2 ; game.c:1361      ADJSP +2
.org 0x1C6F
    LDI16 RP1,0x000C ; game.c:1362      LDI16 RP1,0x000C
.org 0x1C73
    CMP16 RP0,RP1 ; game.c:1363      CMP16 RP0,RP1
.org 0x1C75
    BEQ +10 ; game.c:1364      BEQ L_146
.org 0x1C77
    LDI16 RP0,0x0000 ; game.c:1366      LDI16 RP0,0x0000
.org 0x1C7B
    LDI R1,0x00 ; game.c:1367      LDI R1,0
.org 0x1C7E
    JMP 0x1FAA ; game.c:1368      JMP L_100
.org 0x1C81
    CALL 0x24E1 ; game.c:1372      CALL fn_save_44
.org 0x1C84
    LDXI R0,[RP3+0] ; game.c:1373      LDXI R0,[RP3+0]
.org 0x1C87
    LDI R1,0x00 ; game.c:1374      LDI R1,0
.org 0x1C8A
    LDI16 RP1,0x0008 ; game.c:1375      LDI16 RP1,0x0008
.org 0x1C8E
    CMP16 RP0,RP1 ; game.c:1376      CMP16 RP0,RP1
.org 0x1C90
    BNE +14 ; game.c:1377      BNE L_148
.org 0x1C92
    LDI16 RP0,0x0005 ; game.c:1379      LDI16 RP0,0x0005
.org 0x1C96
    LDI R1,0x00 ; game.c:1380      LDI R1,0
.org 0x1C99
    PUSH16 RP0 ; game.c:1381      PUSH16 RP0
.org 0x1C9B
    CALL 0x2915 ; game.c:1382      CALL fn_points_45
.org 0x1C9E
    ADJSP +2 ; game.c:1383      ADJSP +2
.org 0x1CA0
    LDXI R0,[RP3+0] ; game.c:1385      LDXI R0,[RP3+0]
.org 0x1CA3
    LDI R1,0x00 ; game.c:1386      LDI R1,0
.org 0x1CA6
    LDI16 RP1,0x0009 ; game.c:1387      LDI16 RP1,0x0009
.org 0x1CAA
    CMP16 RP0,RP1 ; game.c:1388      CMP16 RP0,RP1
.org 0x1CAC
    BLT +14 ; game.c:1389      BLT L_150
.org 0x1CAE
    LDI16 RP0,0x000F ; game.c:1391      LDI16 RP0,0x000F
.org 0x1CB2
    LDI R1,0x00 ; game.c:1392      LDI R1,0
.org 0x1CB5
    PUSH16 RP0 ; game.c:1393      PUSH16 RP0
.org 0x1CB7
    CALL 0x2961 ; game.c:1394      CALL fn_penalty_46
.org 0x1CBA
    ADJSP +2 ; game.c:1395      ADJSP +2
.org 0x1CBC
    LDXI R0,[RP3+0] ; game.c:1398      LDXI R0,[RP3+0]
.org 0x1CBF
    LDI R1,0x00 ; game.c:1399      LDI R1,0
.org 0x1CC2
    LDI16 RP1,0x0007 ; game.c:1400      LDI16 RP1,0x0007
.org 0x1CC6
    CMP16 RP0,RP1 ; game.c:1401      CMP16 RP0,RP1
.org 0x1CC8
    BGE +104 ; game.c:1402      BGE L_152
.org 0x1CCA
    LDI16 RP0,0x0000 ; game.c:1404      LDI16 RP0,0x0000
.org 0x1CCE
    LDI R1,0x00 ; game.c:1405      LDI R1,0
.org 0x1CD1
    STXI [RP3+5],R0 ; game.c:1406      STXI [RP3+5],R0
.org 0x1CD4
    JR +74 ; game.c:1407      JR L_159
.org 0x1CD6
    LDI16 RP0,0x8010 ; game.c:1409      LDI16 RP0,c_6361726473
.org 0x1CDA
    PUSH16 RP0 ; game.c:1410      PUSH16 RP0
.org 0x1CDC
    LDXI16 RP0,[RP3+9] ; game.c:1411      LDXI16 RP0,[RP3+9]
.org 0x1CDF
    LDXI R2,[RP3+5] ; game.c:1412      LDXI R2,[RP3+5]
.org 0x1CE2
    LDI R3,0x00 ; game.c:1413      LDI R3,0
.org 0x1CE5
    ADD16 RP0,RP1 ; game.c:1414      ADD16 RP0,RP1
.org 0x1CE7
    MOV16 RP1,RP0 ; game.c:1415      MOV16 RP1,RP0
.org 0x1CE9
    POP16 RP0 ; game.c:1416      POP16 RP0
.org 0x1CEB
    ADD16 RP0,RP1 ; game.c:1417      ADD16 RP0,RP1
.org 0x1CED
    PUSH16 RP0 ; game.c:1418      PUSH16 RP0
.org 0x1CEF
    LDI16 RP0,0x8010 ; game.c:1419      LDI16 RP0,c_6361726473
.org 0x1CF3
    PUSH16 RP0 ; game.c:1420      PUSH16 RP0
.org 0x1CF5
    LDXI16 RP0,[RP3+7] ; game.c:1421      LDXI16 RP0,[RP3+7]
.org 0x1CF8
    LDXI R2,[RP3+5] ; game.c:1422      LDXI R2,[RP3+5]
.org 0x1CFB
    LDI R3,0x00 ; game.c:1423      LDI R3,0
.org 0x1CFE
    ADD16 RP0,RP1 ; game.c:1424      ADD16 RP0,RP1
.org 0x1D00
    MOV16 RP1,RP0 ; game.c:1425      MOV16 RP1,RP0
.org 0x1D02
    POP16 RP0 ; game.c:1426      POP16 RP0
.org 0x1D04
    ADD16 RP0,RP1 ; game.c:1427      ADD16 RP0,RP1
.org 0x1D06
    LDX R0,[RP0] ; game.c:1428      LDX R0,[RP0]
.org 0x1D08
    LDI R1,0x00 ; game.c:1429      LDI R1,0
.org 0x1D0B
    LDI R1,0x00 ; game.c:1430      LDI R1,0
.org 0x1D0E
    POP16 RP1 ; game.c:1431      POP16 RP1
.org 0x1D10
    STX [RP1],R0 ; game.c:1432      STX [RP1],R0
.org 0x1D12
    LDXI R0,[RP3+5] ; game.c:1434      LDXI R0,[RP3+5]
.org 0x1D15
    LDI R1,0x00 ; game.c:1435      LDI R1,0
.org 0x1D18
    INC16 RP0 ; game.c:1436      INC16 RP0
.org 0x1D1A
    LDI R1,0x00 ; game.c:1437      LDI R1,0
.org 0x1D1D
    STXI [RP3+5],R0 ; game.c:1438      STXI [RP3+5],R0
.org 0x1D20
    LDXI R0,[RP3+5] ; game.c:1440      LDXI R0,[RP3+5]
.org 0x1D23
    LDI R1,0x00 ; game.c:1441      LDI R1,0
.org 0x1D26
    LDXI R2,[RP3+4] ; game.c:1442      LDXI R2,[RP3+4]
.org 0x1D29
    LDI R3,0x00 ; game.c:1443      LDI R3,0
.org 0x1D2C
    CMP16 RP0,RP1 ; game.c:1444      CMP16 RP0,RP1
.org 0x1D2E
    BLT -90 ; game.c:1445      BLT L_156
.org 0x1D30
    JR +24 ; game.c:1450      JR L_153
.org 0x1D32
    LDI16 RP0,0x8010 ; game.c:1452      LDI16 RP0,c_6361726473
.org 0x1D36
    LDXI16 RP1,[RP3+9] ; game.c:1453      LDXI16 RP1,[RP3+9]
.org 0x1D39
    ADD16 RP0,RP1 ; game.c:1454      ADD16 RP0,RP1
.org 0x1D3B
    PUSH16 RP0 ; game.c:1455      PUSH16 RP0
.org 0x1D3D
    LDXI R0,[RP3+3] ; game.c:1456      LDXI R0,[RP3+3]
.org 0x1D40
    LDI R1,0x00 ; game.c:1457      LDI R1,0
.org 0x1D43
    LDI R1,0x00 ; game.c:1458      LDI R1,0
.org 0x1D46
    POP16 RP1 ; game.c:1459      POP16 RP1
.org 0x1D48
    STX [RP1],R0 ; game.c:1460      STX [RP1],R0
.org 0x1D4A
    LDI16 RP0,0x817C ; game.c:1462      LDI16 RP0,c_636F756E74
.org 0x1D4E
    LDXI R2,[RP3+2] ; game.c:1463      LDXI R2,[RP3+2]
.org 0x1D51
    LDI R3,0x00 ; game.c:1464      LDI R3,0
.org 0x1D54
    ADD16 RP0,RP1 ; game.c:1465      ADD16 RP0,RP1
.org 0x1D56
    PUSH16 RP0 ; game.c:1466      PUSH16 RP0
.org 0x1D58
    LDX R0,[RP0] ; game.c:1467      LDX R0,[RP0]
.org 0x1D5A
    LDI R1,0x00 ; game.c:1468      LDI R1,0
.org 0x1D5D
    LDXI R2,[RP3+4] ; game.c:1469      LDXI R2,[RP3+4]
.org 0x1D60
    LDI R3,0x00 ; game.c:1470      LDI R3,0
.org 0x1D63
    ADD16 RP0,RP1 ; game.c:1471      ADD16 RP0,RP1
.org 0x1D65
    LDI R1,0x00 ; game.c:1472      LDI R1,0
.org 0x1D68
    POP16 RP1 ; game.c:1473      POP16 RP1
.org 0x1D6A
    STX [RP1],R0 ; game.c:1474      STX [RP1],R0
.org 0x1D6C
    JMP 0x1E55 ; game.c:1476      JMP L_137
.org 0x1D6F
    LDXI R0,[RP3+4] ; game.c:1479      LDXI R0,[RP3+4]
.org 0x1D72
    LDI R1,0x00 ; game.c:1480      LDI R1,0
.org 0x1D75
    LDI16 RP1,0x0001 ; game.c:1481      LDI16 RP1,0x0001
.org 0x1D79
    CMP16 RP0,RP1 ; game.c:1482      CMP16 RP0,RP1
.org 0x1D7B
    BNE +58 ; game.c:1483      BNE L_165
.org 0x1D7D
    LDXI R0,[RP3+3] ; game.c:1485      LDXI R0,[RP3+3]
.org 0x1D80
    LDI R1,0x00 ; game.c:1486      LDI R1,0
.org 0x1D83
    LDI R1,0x00 ; game.c:1487      LDI R1,0
.org 0x1D86
    PUSH16 RP0 ; game.c:1488      PUSH16 RP0
.org 0x1D88
    CALL 0x2A6F ; game.c:1489      CALL fn_suit_49
.org 0x1D8B
    ADJSP +2 ; game.c:1490      ADJSP +2
.org 0x1D8D
    PUSH16 RP0 ; game.c:1491      PUSH16 RP0
.org 0x1D8F
    LDXI R0,[RP3+2] ; game.c:1492      LDXI R0,[RP3+2]
.org 0x1D92
    LDI R1,0x00 ; game.c:1493      LDI R1,0
.org 0x1D95
    LDI16 RP1,0x0009 ; game.c:1494      LDI16 RP1,0x0009
.org 0x1D99
    SUB16 RP0,RP1 ; game.c:1495      SUB16 RP0,RP1
.org 0x1D9B
    MOV16 RP1,RP0 ; game.c:1496      MOV16 RP1,RP0
.org 0x1D9D
    POP16 RP0 ; game.c:1497      POP16 RP0
.org 0x1D9F
    CMP16 RP0,RP1 ; game.c:1498      CMP16 RP0,RP1
.org 0x1DA1
    LDI16 RP0,0x0001 ; game.c:1499      LDI16 RP0,1
.org 0x1DA5
    BNE +4 ; game.c:1500      BNE +4
.org 0x1DA7
    LDI16 RP0,0x0000 ; game.c:1501      LDI16 RP0,0
.org 0x1DAB
    OR R0,R1 ; game.c:1502      OR R0,R1
.org 0x1DAD
    LDI16 RP0,0x0000 ; game.c:1503      LDI16 RP0,0
.org 0x1DB1
    BEQ +2 ; game.c:1504      BEQ +2
.org 0x1DB3
    INC16 RP0 ; game.c:1505      INC16 RP0
.org 0x1DB5
    JR +4 ; game.c:1506      JR L_166
.org 0x1DB7
    LDI16 RP0,0x0001 ; game.c:1508      LDI16 RP0,1
.org 0x1DBB
    OR R0,R1 ; game.c:1510      OR R0,R1
.org 0x1DBD
    BNE +75 ; game.c:1511      BNE L_163
.org 0x1DBF
    LDXI R0,[RP3+3] ; game.c:1513      LDXI R0,[RP3+3]
.org 0x1DC2
    LDI R1,0x00 ; game.c:1514      LDI R1,0
.org 0x1DC5
    LDI R1,0x00 ; game.c:1515      LDI R1,0
.org 0x1DC8
    PUSH16 RP0 ; game.c:1516      PUSH16 RP0
.org 0x1DCA
    CALL 0x2A39 ; game.c:1517      CALL fn_rank_48
.org 0x1DCD
    ADJSP +2 ; game.c:1518      ADJSP +2
.org 0x1DCF
    PUSH16 RP0 ; game.c:1519      PUSH16 RP0
.org 0x1DD1
    LDI16 RP0,0x81F4 ; game.c:1520      LDI16 RP0,c_666F756E646174696F6E
.org 0x1DD5
    PUSH16 RP0 ; game.c:1521      PUSH16 RP0
.org 0x1DD7
    LDXI R0,[RP3+2] ; game.c:1522      LDXI R0,[RP3+2]
.org 0x1DDA
    LDI R1,0x00 ; game.c:1523      LDI R1,0
.org 0x1DDD
    LDI16 RP1,0x0009 ; game.c:1524      LDI16 RP1,0x0009
.org 0x1DE1
    SUB16 RP0,RP1 ; game.c:1525      SUB16 RP0,RP1
.org 0x1DE3
    MOV16 RP1,RP0 ; game.c:1526      MOV16 RP1,RP0
.org 0x1DE5
    POP16 RP0 ; game.c:1527      POP16 RP0
.org 0x1DE7
    ADD16 RP0,RP1 ; game.c:1528      ADD16 RP0,RP1
.org 0x1DE9
    LDX R0,[RP0] ; game.c:1529      LDX R0,[RP0]
.org 0x1DEB
    LDI R1,0x00 ; game.c:1530      LDI R1,0
.org 0x1DEE
    MOV16 RP1,RP0 ; game.c:1531      MOV16 RP1,RP0
.org 0x1DF0
    POP16 RP0 ; game.c:1532      POP16 RP0
.org 0x1DF2
    CMP16 RP0,RP1 ; game.c:1533      CMP16 RP0,RP1
.org 0x1DF4
    LDI16 RP0,0x0001 ; game.c:1534      LDI16 RP0,1
.org 0x1DF8
    BNE +4 ; game.c:1535      BNE +4
.org 0x1DFA
    LDI16 RP0,0x0000 ; game.c:1536      LDI16 RP0,0
.org 0x1DFE
    OR R0,R1 ; game.c:1537      OR R0,R1
.org 0x1E00
    LDI16 RP0,0x0000 ; game.c:1538      LDI16 RP0,0
.org 0x1E04
    BEQ +2 ; game.c:1539      BEQ +2
.org 0x1E06
    INC16 RP0 ; game.c:1540      INC16 RP0
.org 0x1E08
    JR +4 ; game.c:1541      JR L_164
.org 0x1E0A
    LDI16 RP0,0x0001 ; game.c:1543      LDI16 RP0,1
.org 0x1E0E
    OR R0,R1 ; game.c:1545      OR R0,R1
.org 0x1E10
    BEQ +10 ; game.c:1546      BEQ L_161
.org 0x1E12
    LDI16 RP0,0x0000 ; game.c:1548      LDI16 RP0,0x0000
.org 0x1E16
    LDI R1,0x00 ; game.c:1549      LDI R1,0
.org 0x1E19
    JMP 0x1FAA ; game.c:1550      JMP L_100
.org 0x1E1C
    CALL 0x24E1 ; game.c:1552      CALL fn_save_44
.org 0x1E1F
    LDI16 RP0,0x000A ; game.c:1553      LDI16 RP0,0x000A
.org 0x1E23
    LDI R1,0x00 ; game.c:1554      LDI R1,0
.org 0x1E26
    PUSH16 RP0 ; game.c:1555      PUSH16 RP0
.org 0x1E28
    CALL 0x2915 ; game.c:1556      CALL fn_points_45
.org 0x1E2B
    ADJSP +2 ; game.c:1557      ADJSP +2
.org 0x1E2D
    LDI16 RP0,0x81F4 ; game.c:1558      LDI16 RP0,c_666F756E646174696F6E
.org 0x1E31
    PUSH16 RP0 ; game.c:1559      PUSH16 RP0
.org 0x1E33
    LDXI R0,[RP3+2] ; game.c:1560      LDXI R0,[RP3+2]
.org 0x1E36
    LDI R1,0x00 ; game.c:1561      LDI R1,0
.org 0x1E39
    LDI16 RP1,0x0009 ; game.c:1562      LDI16 RP1,0x0009
.org 0x1E3D
    SUB16 RP0,RP1 ; game.c:1563      SUB16 RP0,RP1
.org 0x1E3F
    MOV16 RP1,RP0 ; game.c:1564      MOV16 RP1,RP0
.org 0x1E41
    POP16 RP0 ; game.c:1565      POP16 RP0
.org 0x1E43
    ADD16 RP0,RP1 ; game.c:1566      ADD16 RP0,RP1
.org 0x1E45
    PUSH16 RP0 ; game.c:1567      PUSH16 RP0
.org 0x1E47
    LDX R0,[RP0] ; game.c:1568      LDX R0,[RP0]
.org 0x1E49
    LDI R1,0x00 ; game.c:1569      LDI R1,0
.org 0x1E4C
    INC16 RP0 ; game.c:1570      INC16 RP0
.org 0x1E4E
    LDI R1,0x00 ; game.c:1571      LDI R1,0
.org 0x1E51
    POP16 RP1 ; game.c:1572      POP16 RP1
.org 0x1E53
    STX [RP1],R0 ; game.c:1573      STX [RP1],R0
.org 0x1E55
    LDXI R0,[RP3+0] ; game.c:1577      LDXI R0,[RP3+0]
.org 0x1E58
    LDI R1,0x00 ; game.c:1578      LDI R1,0
.org 0x1E5B
    LDI16 RP1,0x0007 ; game.c:1579      LDI16 RP1,0x0007
.org 0x1E5F
    CMP16 RP0,RP1 ; game.c:1580      CMP16 RP0,RP1
.org 0x1E61
    BLT +3 ; game.c:1581      BLT +3
.org 0x1E63
    JMP 0x1EF9 ; game.c:1582      JMP L_167
.org 0x1E66
    LDI16 RP0,0x817C ; game.c:1583      LDI16 RP0,c_636F756E74
.org 0x1E6A
    LDXI R2,[RP3+0] ; game.c:1584      LDXI R2,[RP3+0]
.org 0x1E6D
    LDI R3,0x00 ; game.c:1585      LDI R3,0
.org 0x1E70
    ADD16 RP0,RP1 ; game.c:1586      ADD16 RP0,RP1
.org 0x1E72
    PUSH16 RP0 ; game.c:1587      PUSH16 RP0
.org 0x1E74
    LDXI R0,[RP3+1] ; game.c:1588      LDXI R0,[RP3+1]
.org 0x1E77
    LDI R1,0x00 ; game.c:1589      LDI R1,0
.org 0x1E7A
    LDI R1,0x00 ; game.c:1590      LDI R1,0
.org 0x1E7D
    POP16 RP1 ; game.c:1591      POP16 RP1
.org 0x1E7F
    STX [RP1],R0 ; game.c:1592      STX [RP1],R0
.org 0x1E81
    LDI16 RP0,0x8183 ; game.c:1593      LDI16 RP0,c_68696464656E
.org 0x1E85
    LDXI R2,[RP3+0] ; game.c:1594      LDXI R2,[RP3+0]
.org 0x1E88
    LDI R3,0x00 ; game.c:1595      LDI R3,0
.org 0x1E8B
    ADD16 RP0,RP1 ; game.c:1596      ADD16 RP0,RP1
.org 0x1E8D
    LDX R0,[RP0] ; game.c:1597      LDX R0,[RP0]
.org 0x1E8F
    LDI R1,0x00 ; game.c:1598      LDI R1,0
.org 0x1E92
    OR R0,R1 ; game.c:1599      OR R0,R1
.org 0x1E94
    BEQ +47 ; game.c:1600      BEQ L_172
.org 0x1E96
    LDI16 RP0,0x8183 ; game.c:1602      LDI16 RP0,c_68696464656E
.org 0x1E9A
    LDXI R2,[RP3+0] ; game.c:1603      LDXI R2,[RP3+0]
.org 0x1E9D
    LDI R3,0x00 ; game.c:1604      LDI R3,0
.org 0x1EA0
    ADD16 RP0,RP1 ; game.c:1605      ADD16 RP0,RP1
.org 0x1EA2
    LDX R0,[RP0] ; game.c:1606      LDX R0,[RP0]
.org 0x1EA4
    LDI R1,0x00 ; game.c:1607      LDI R1,0
.org 0x1EA7
    LDXI R2,[RP3+1] ; game.c:1608      LDXI R2,[RP3+1]
.org 0x1EAA
    LDI R3,0x00 ; game.c:1609      LDI R3,0
.org 0x1EAD
    CMP16 RP0,RP1 ; game.c:1610      CMP16 RP0,RP1
.org 0x1EAF
    LDI16 RP0,0x0001 ; game.c:1611      LDI16 RP0,1
.org 0x1EB3
    BEQ +4 ; game.c:1612      BEQ +4
.org 0x1EB5
    LDI16 RP0,0x0000 ; game.c:1613      LDI16 RP0,0
.org 0x1EB9
    OR R0,R1 ; game.c:1614      OR R0,R1
.org 0x1EBB
    LDI16 RP0,0x0000 ; game.c:1615      LDI16 RP0,0
.org 0x1EBF
    BEQ +2 ; game.c:1616      BEQ +2
.org 0x1EC1
    INC16 RP0 ; game.c:1617      INC16 RP0
.org 0x1EC3
    JR +4 ; game.c:1618      JR L_173
.org 0x1EC5
    LDI16 RP0,0x0000 ; game.c:1620      LDI16 RP0,0
.org 0x1EC9
    OR R0,R1 ; game.c:1622      OR R0,R1
.org 0x1ECB
    BEQ +42 ; game.c:1623      BEQ L_170
.org 0x1ECD
    LDI16 RP0,0x8183 ; game.c:1625      LDI16 RP0,c_68696464656E
.org 0x1ED1
    LDXI R2,[RP3+0] ; game.c:1626      LDXI R2,[RP3+0]
.org 0x1ED4
    LDI R3,0x00 ; game.c:1627      LDI R3,0
.org 0x1ED7
    ADD16 RP0,RP1 ; game.c:1628      ADD16 RP0,RP1
.org 0x1ED9
    PUSH16 RP0 ; game.c:1629      PUSH16 RP0
.org 0x1EDB
    LDX R0,[RP0] ; game.c:1630      LDX R0,[RP0]
.org 0x1EDD
    LDI R1,0x00 ; game.c:1631      LDI R1,0
.org 0x1EE0
    DEC16 RP0 ; game.c:1632      DEC16 RP0
.org 0x1EE2
    LDI R1,0x00 ; game.c:1633      LDI R1,0
.org 0x1EE5
    POP16 RP1 ; game.c:1634      POP16 RP1
.org 0x1EE7
    STX [RP1],R0 ; game.c:1635      STX [RP1],R0
.org 0x1EE9
    LDI16 RP0,0x0005 ; game.c:1636      LDI16 RP0,0x0005
.org 0x1EED
    LDI R1,0x00 ; game.c:1637      LDI R1,0
.org 0x1EF0
    PUSH16 RP0 ; game.c:1638      PUSH16 RP0
.org 0x1EF2
    CALL 0x2915 ; game.c:1639      CALL fn_points_45
.org 0x1EF5
    ADJSP +2 ; game.c:1640      ADJSP +2
.org 0x1EF7
    JR +72 ; game.c:1644      JR L_168
.org 0x1EF9
    LDXI R0,[RP3+0] ; game.c:1646      LDXI R0,[RP3+0]
.org 0x1EFC
    LDI R1,0x00 ; game.c:1647      LDI R1,0
.org 0x1EFF
    LDI16 RP1,0x0008 ; game.c:1648      LDI16 RP1,0x0008
.org 0x1F03
    CMP16 RP0,RP1 ; game.c:1649      CMP16 RP0,RP1
.org 0x1F05
    BNE +18 ; game.c:1650      BNE L_175
.org 0x1F07
    LD R0,[0x81F3] ; game.c:1652      LD R0,[c_6E77]
.org 0x1F0B
    LDI R1,0x00 ; game.c:1653      LDI R1,0
.org 0x1F0E
    DEC16 RP0 ; game.c:1654      DEC16 RP0
.org 0x1F10
    LDI R1,0x00 ; game.c:1655      LDI R1,0
.org 0x1F13
    ST [0x81F3],R0 ; game.c:1656      ST [c_6E77+0],R0
.org 0x1F17
    JR +40 ; game.c:1657      JR L_176
.org 0x1F19
    LDI16 RP0,0x81F4 ; game.c:1659      LDI16 RP0,c_666F756E646174696F6E
.org 0x1F1D
    PUSH16 RP0 ; game.c:1660      PUSH16 RP0
.org 0x1F1F
    LDXI R0,[RP3+0] ; game.c:1661      LDXI R0,[RP3+0]
.org 0x1F22
    LDI R1,0x00 ; game.c:1662      LDI R1,0
.org 0x1F25
    LDI16 RP1,0x0009 ; game.c:1663      LDI16 RP1,0x0009
.org 0x1F29
    SUB16 RP0,RP1 ; game.c:1664      SUB16 RP0,RP1
.org 0x1F2B
    MOV16 RP1,RP0 ; game.c:1665      MOV16 RP1,RP0
.org 0x1F2D
    POP16 RP0 ; game.c:1666      POP16 RP0
.org 0x1F2F
    ADD16 RP0,RP1 ; game.c:1667      ADD16 RP0,RP1
.org 0x1F31
    PUSH16 RP0 ; game.c:1668      PUSH16 RP0
.org 0x1F33
    LDX R0,[RP0] ; game.c:1669      LDX R0,[RP0]
.org 0x1F35
    LDI R1,0x00 ; game.c:1670      LDI R1,0
.org 0x1F38
    DEC16 RP0 ; game.c:1671      DEC16 RP0
.org 0x1F3A
    LDI R1,0x00 ; game.c:1672      LDI R1,0
.org 0x1F3D
    POP16 RP1 ; game.c:1673      POP16 RP1
.org 0x1F3F
    STX [RP1],R0 ; game.c:1674      STX [RP1],R0
.org 0x1F41
    LD16 RP0,[0x81F8] ; game.c:1678      LD16 RP0,[c_6D6F766573]
.org 0x1F45
    INC16 RP0 ; game.c:1679      INC16 RP0
.org 0x1F47
    ST16 [0x81F8],RP0 ; game.c:1680      ST16 [c_6D6F766573+0],RP0
.org 0x1F4B
    LD16 RP0,[0x81FC] ; game.c:1681      LD16 RP0,[c_67616D655F6469727479]
.org 0x1F4F
    PUSH16 RP0 ; game.c:1682      PUSH16 RP0
.org 0x1F51
    LDI16 RP0,0x0001 ; game.c:1683      LDI16 RP0,0x0001
.org 0x1F55
    LDXI R2,[RP3+0] ; game.c:1684      LDXI R2,[RP3+0]
.org 0x1F58
    LDI R3,0x00 ; game.c:1685      LDI R3,0
.org 0x1F5B
    ANDI R2,0x0F ; game.c:1686      ANDI R2,15
.org 0x1F5E
    BEQ +8 ; game.c:1687      BEQ L_178
.org 0x1F60
    SHL R0 ; game.c:1689      SHL R0
.org 0x1F62
    RCL R1 ; game.c:1690      RCL R1
.org 0x1F64
    DEC R2 ; game.c:1691      DEC R2
.org 0x1F66
    BNE -8 ; game.c:1692      BNE L_177
.org 0x1F68
    MOV16 RP1,RP0 ; game.c:1694      MOV16 RP1,RP0
.org 0x1F6A
    POP16 RP0 ; game.c:1695      POP16 RP0
.org 0x1F6C
    OR R0,R2 ; game.c:1696      OR R0,R2
.org 0x1F6E
    OR R1,R3 ; game.c:1697      OR R1,R3
.org 0x1F70
    ST16 [0x81FC],RP0 ; game.c:1698      ST16 [c_67616D655F6469727479+0],RP0
.org 0x1F74
    LD16 RP0,[0x81FC] ; game.c:1699      LD16 RP0,[c_67616D655F6469727479]
.org 0x1F78
    PUSH16 RP0 ; game.c:1700      PUSH16 RP0
.org 0x1F7A
    LDI16 RP0,0x0001 ; game.c:1701      LDI16 RP0,0x0001
.org 0x1F7E
    LDXI R2,[RP3+2] ; game.c:1702      LDXI R2,[RP3+2]
.org 0x1F81
    LDI R3,0x00 ; game.c:1703      LDI R3,0
.org 0x1F84
    ANDI R2,0x0F ; game.c:1704      ANDI R2,15
.org 0x1F87
    BEQ +8 ; game.c:1705      BEQ L_180
.org 0x1F89
    SHL R0 ; game.c:1707      SHL R0
.org 0x1F8B
    RCL R1 ; game.c:1708      RCL R1
.org 0x1F8D
    DEC R2 ; game.c:1709      DEC R2
.org 0x1F8F
    BNE -8 ; game.c:1710      BNE L_179
.org 0x1F91
    MOV16 RP1,RP0 ; game.c:1712      MOV16 RP1,RP0
.org 0x1F93
    POP16 RP0 ; game.c:1713      POP16 RP0
.org 0x1F95
    OR R0,R2 ; game.c:1714      OR R0,R2
.org 0x1F97
    OR R1,R3 ; game.c:1715      OR R1,R3
.org 0x1F99
    ST16 [0x81FC],RP0 ; game.c:1716      ST16 [c_67616D655F6469727479+0],RP0
.org 0x1F9D
    LDI16 RP0,0x0001 ; game.c:1717      LDI16 RP0,0x0001
.org 0x1FA1
    LDI R1,0x00 ; game.c:1718      LDI R1,0
.org 0x1FA4
    JR +4 ; game.c:1719      JR L_100
.org 0x1FA6
    LDI16 RP0,0x0000 ; game.c:1721      LDI16 RP0,0
.org 0x1FAA
    LDI16 RP1,0x000B ; game.c:1723      LDI16 RP1,11
.org 0x1FAE
    ADD16 RP3,RP1 ; game.c:1724      ADD16 RP3,RP1
.org 0x1FB0
    RET ; game.c:1725      RET
.org 0x1FB1
    LDI16 RP1,0x0008 ; game.c:1729      LDI16 RP1,8
.org 0x1FB5
    SUB16 RP3,RP1 ; game.c:1730      SUB16 RP3,RP1
.org 0x1FB7
    LDI16 RP1,0xA000 ; game.c:1731      LDI16 RP1,0xA000
.org 0x1FBB
    CMP16 RP3,RP1 ; game.c:1732      CMP16 RP3,RP1
.org 0x1FBD
    BHS +3 ; game.c:1733      BHS +3
.org 0x1FBF
    JMP 0x2ADA ; game.c:1734      JMP __frame_fault
.org 0x1FC2
    LDI16 RP0,0x81F4 ; game.c:1737      LDI16 RP0,c_666F756E646174696F6E
.org 0x1FC6
    LDX R0,[RP0] ; game.c:1738      LDX R0,[RP0]
.org 0x1FC8
    LDI R1,0x00 ; game.c:1739      LDI R1,0
.org 0x1FCB
    PUSH16 RP0 ; game.c:1740      PUSH16 RP0
.org 0x1FCD
    LDI16 RP0,0x81F4 ; game.c:1741      LDI16 RP0,c_666F756E646174696F6E
.org 0x1FD1
    INC16 RP0 ; game.c:1742      INC16 RP0
.org 0x1FD3
    LDX R0,[RP0] ; game.c:1743      LDX R0,[RP0]
.org 0x1FD5
    LDI R1,0x00 ; game.c:1744      LDI R1,0
.org 0x1FD8
    MOV16 RP1,RP0 ; game.c:1745      MOV16 RP1,RP0
.org 0x1FDA
    POP16 RP0 ; game.c:1746      POP16 RP0
.org 0x1FDC
    ADD16 RP0,RP1 ; game.c:1747      ADD16 RP0,RP1
.org 0x1FDE
    PUSH16 RP0 ; game.c:1748      PUSH16 RP0
.org 0x1FE0
    LDI16 RP0,0x81F4 ; game.c:1749      LDI16 RP0,c_666F756E646174696F6E
.org 0x1FE4
    INC16 RP0 ; game.c:1750      INC16 RP0
.org 0x1FE6
    INC16 RP0 ; game.c:1751      INC16 RP0
.org 0x1FE8
    LDX R0,[RP0] ; game.c:1752      LDX R0,[RP0]
.org 0x1FEA
    LDI R1,0x00 ; game.c:1753      LDI R1,0
.org 0x1FED
    MOV16 RP1,RP0 ; game.c:1754      MOV16 RP1,RP0
.org 0x1FEF
    POP16 RP0 ; game.c:1755      POP16 RP0
.org 0x1FF1
    ADD16 RP0,RP1 ; game.c:1756      ADD16 RP0,RP1
.org 0x1FF3
    PUSH16 RP0 ; game.c:1757      PUSH16 RP0
.org 0x1FF5
    LDI16 RP0,0x81F4 ; game.c:1758      LDI16 RP0,c_666F756E646174696F6E
.org 0x1FF9
    LDI16 RP1,0x0003 ; game.c:1759      LDI16 RP1,0x0003
.org 0x1FFD
    ADD16 RP0,RP1 ; game.c:1760      ADD16 RP0,RP1
.org 0x1FFF
    LDX R0,[RP0] ; game.c:1761      LDX R0,[RP0]
.org 0x2001
    LDI R1,0x00 ; game.c:1762      LDI R1,0
.org 0x2004
    MOV16 RP1,RP0 ; game.c:1763      MOV16 RP1,RP0
.org 0x2006
    POP16 RP0 ; game.c:1764      POP16 RP0
.org 0x2008
    ADD16 RP0,RP1 ; game.c:1765      ADD16 RP0,RP1
.org 0x200A
    LDI16 RP1,0x0034 ; game.c:1766      LDI16 RP1,0x0034
.org 0x200E
    CMP16 RP0,RP1 ; game.c:1767      CMP16 RP0,RP1
.org 0x2010
    LDI16 RP0,0x0001 ; game.c:1768      LDI16 RP0,1
.org 0x2014
    BEQ +4 ; game.c:1769      BEQ +4
.org 0x2016
    LDI16 RP0,0x0000 ; game.c:1770      LDI16 RP0,0
.org 0x201A
    LDI R1,0x00 ; game.c:1771      LDI R1,0
.org 0x201D
    JR +4 ; game.c:1772      JR L_181
.org 0x201F
    LDI16 RP0,0x0000 ; game.c:1774      LDI16 RP0,0
.org 0x2023
    LDI16 RP1,0x0008 ; game.c:1776      LDI16 RP1,8
.org 0x2027
    ADD16 RP3,RP1 ; game.c:1777      ADD16 RP3,RP1
.org 0x2029
    RET ; game.c:1778      RET
.org 0x202A
    LDI16 RP1,0x000E ; game.c:1782      LDI16 RP1,14
.org 0x202E
    SUB16 RP3,RP1 ; game.c:1783      SUB16 RP3,RP1
.org 0x2030
    LDI16 RP1,0xA000 ; game.c:1784      LDI16 RP1,0xA000
.org 0x2034
    CMP16 RP3,RP1 ; game.c:1785      CMP16 RP3,RP1
.org 0x2036
    BHS +3 ; game.c:1786      BHS +3
.org 0x2038
    JMP 0x2ADA ; game.c:1787      JMP __frame_fault
.org 0x203B
    LDS16 RP0,[SP+4] ; game.c:1788      LDS16 RP0,[SP+4]
.org 0x203E
    STXI [RP3+0],R0 ; game.c:1789      STXI [RP3+0],R0
.org 0x2041
    LDS16 RP0,[SP+2] ; game.c:1790      LDS16 RP0,[SP+2]
.org 0x2044
    STXI [RP3+1],R0 ; game.c:1791      STXI [RP3+1],R0
.org 0x2047
    LDXI R0,[RP3+0] ; game.c:1795      LDXI R0,[RP3+0]
.org 0x204A
    LDI R1,0x00 ; game.c:1796      LDI R1,0
.org 0x204D
    LDI16 RP1,0x0007 ; game.c:1797      LDI16 RP1,0x0007
.org 0x2051
    CMP16 RP0,RP1 ; game.c:1798      CMP16 RP0,RP1
.org 0x2053
    BLT +3 ; game.c:1799      BLT +3
.org 0x2055
    JMP 0x212B ; game.c:1800      JMP L_188
.org 0x2058
    LDI16 RP0,0x817C ; game.c:1801      LDI16 RP0,c_636F756E74
.org 0x205C
    LDXI R2,[RP3+0] ; game.c:1802      LDXI R2,[RP3+0]
.org 0x205F
    LDI R3,0x00 ; game.c:1803      LDI R3,0
.org 0x2062
    ADD16 RP0,RP1 ; game.c:1804      ADD16 RP0,RP1
.org 0x2064
    LDX R0,[RP0] ; game.c:1805      LDX R0,[RP0]
.org 0x2066
    LDI R1,0x00 ; game.c:1806      LDI R1,0
.org 0x2069
    OR R0,R1 ; game.c:1807      OR R0,R1
.org 0x206B
    LDI16 RP0,0x0000 ; game.c:1808      LDI16 RP0,0
.org 0x206F
    BNE +2 ; game.c:1809      BNE +2
.org 0x2071
    INC16 RP0 ; game.c:1810      INC16 RP0
.org 0x2073
    OR R0,R1 ; game.c:1811      OR R0,R1
.org 0x2075
    BNE +55 ; game.c:1812      BNE L_195
.org 0x2077
    LDXI R0,[RP3+1] ; game.c:1814      LDXI R0,[RP3+1]
.org 0x207A
    LDI R1,0x00 ; game.c:1815      LDI R1,0
.org 0x207D
    PUSH16 RP0 ; game.c:1816      PUSH16 RP0
.org 0x207F
    LDI16 RP0,0x817C ; game.c:1817      LDI16 RP0,c_636F756E74
.org 0x2083
    LDXI R2,[RP3+0] ; game.c:1818      LDXI R2,[RP3+0]
.org 0x2086
    LDI R3,0x00 ; game.c:1819      LDI R3,0
.org 0x2089
    ADD16 RP0,RP1 ; game.c:1820      ADD16 RP0,RP1
.org 0x208B
    LDX R0,[RP0] ; game.c:1821      LDX R0,[RP0]
.org 0x208D
    LDI R1,0x00 ; game.c:1822      LDI R1,0
.org 0x2090
    DEC16 RP0 ; game.c:1823      DEC16 RP0
.org 0x2092
    MOV16 RP1,RP0 ; game.c:1824      MOV16 RP1,RP0
.org 0x2094
    POP16 RP0 ; game.c:1825      POP16 RP0
.org 0x2096
    CMP16 RP0,RP1 ; game.c:1826      CMP16 RP0,RP1
.org 0x2098
    LDI16 RP0,0x0001 ; game.c:1827      LDI16 RP0,1
.org 0x209C
    BNE +4 ; game.c:1828      BNE +4
.org 0x209E
    LDI16 RP0,0x0000 ; game.c:1829      LDI16 RP0,0
.org 0x20A2
    OR R0,R1 ; game.c:1830      OR R0,R1
.org 0x20A4
    LDI16 RP0,0x0000 ; game.c:1831      LDI16 RP0,0
.org 0x20A8
    BEQ +2 ; game.c:1832      BEQ +2
.org 0x20AA
    INC16 RP0 ; game.c:1833      INC16 RP0
.org 0x20AC
    JR +4 ; game.c:1834      JR L_196
.org 0x20AE
    LDI16 RP0,0x0001 ; game.c:1836      LDI16 RP0,1
.org 0x20B2
    OR R0,R1 ; game.c:1838      OR R0,R1
.org 0x20B4
    BNE +53 ; game.c:1839      BNE L_193
.org 0x20B6
    LDXI R0,[RP3+1] ; game.c:1841      LDXI R0,[RP3+1]
.org 0x20B9
    LDI R1,0x00 ; game.c:1842      LDI R1,0
.org 0x20BC
    PUSH16 RP0 ; game.c:1843      PUSH16 RP0
.org 0x20BE
    LDI16 RP0,0x8183 ; game.c:1844      LDI16 RP0,c_68696464656E
.org 0x20C2
    LDXI R2,[RP3+0] ; game.c:1845      LDXI R2,[RP3+0]
.org 0x20C5
    LDI R3,0x00 ; game.c:1846      LDI R3,0
.org 0x20C8
    ADD16 RP0,RP1 ; game.c:1847      ADD16 RP0,RP1
.org 0x20CA
    LDX R0,[RP0] ; game.c:1848      LDX R0,[RP0]
.org 0x20CC
    LDI R1,0x00 ; game.c:1849      LDI R1,0
.org 0x20CF
    MOV16 RP1,RP0 ; game.c:1850      MOV16 RP1,RP0
.org 0x20D1
    POP16 RP0 ; game.c:1851      POP16 RP0
.org 0x20D3
    CMP16 RP0,RP1 ; game.c:1852      CMP16 RP0,RP1
.org 0x20D5
    LDI16 RP0,0x0001 ; game.c:1853      LDI16 RP0,1
.org 0x20D9
    BLT +4 ; game.c:1854      BLT +4
.org 0x20DB
    LDI16 RP0,0x0000 ; game.c:1855      LDI16 RP0,0
.org 0x20DF
    OR R0,R1 ; game.c:1856      OR R0,R1
.org 0x20E1
    LDI16 RP0,0x0000 ; game.c:1857      LDI16 RP0,0
.org 0x20E5
    BEQ +2 ; game.c:1858      BEQ +2
.org 0x20E7
    INC16 RP0 ; game.c:1859      INC16 RP0
.org 0x20E9
    JR +4 ; game.c:1860      JR L_194
.org 0x20EB
    LDI16 RP0,0x0001 ; game.c:1862      LDI16 RP0,1
.org 0x20EF
    OR R0,R1 ; game.c:1864      OR R0,R1
.org 0x20F1
    BEQ +10 ; game.c:1865      BEQ L_191
.org 0x20F3
    LDI16 RP0,0x0000 ; game.c:1867      LDI16 RP0,0x0000
.org 0x20F7
    LDI R1,0x00 ; game.c:1868      LDI R1,0
.org 0x20FA
    JMP 0x21C4 ; game.c:1869      JMP L_184
.org 0x20FD
    LDI16 RP0,0x8010 ; game.c:1871      LDI16 RP0,c_6361726473
.org 0x2101
    PUSH16 RP0 ; game.c:1872      PUSH16 RP0
.org 0x2103
    LDXI R0,[RP3+0] ; game.c:1873      LDXI R0,[RP3+0]
.org 0x2106
    LDI R1,0x00 ; game.c:1874      LDI R1,0
.org 0x2109
    LDI16 RP1,0x0034 ; game.c:1875      LDI16 RP1,0x0034
.org 0x210D
    CALL 0x2ADD ; game.c:1876      CALL __mul
.org 0x2110
    LDXI R2,[RP3+1] ; game.c:1877      LDXI R2,[RP3+1]
.org 0x2113
    LDI R3,0x00 ; game.c:1878      LDI R3,0
.org 0x2116
    ADD16 RP0,RP1 ; game.c:1879      ADD16 RP0,RP1
.org 0x2118
    MOV16 RP1,RP0 ; game.c:1880      MOV16 RP1,RP0
.org 0x211A
    POP16 RP0 ; game.c:1881      POP16 RP0
.org 0x211C
    ADD16 RP0,RP1 ; game.c:1882      ADD16 RP0,RP1
.org 0x211E
    LDX R0,[RP0] ; game.c:1883      LDX R0,[RP0]
.org 0x2120
    LDI R1,0x00 ; game.c:1884      LDI R1,0
.org 0x2123
    LDI R1,0x00 ; game.c:1885      LDI R1,0
.org 0x2126
    STXI [RP3+2],R0 ; game.c:1886      STXI [RP3+2],R0
.org 0x2129
    JR +84 ; game.c:1888      JR L_189
.org 0x212B
    LDXI R0,[RP3+0] ; game.c:1891      LDXI R0,[RP3+0]
.org 0x212E
    LDI R1,0x00 ; game.c:1892      LDI R1,0
.org 0x2131
    LDI16 RP1,0x0008 ; game.c:1893      LDI16 RP1,0x0008
.org 0x2135
    CMP16 RP0,RP1 ; game.c:1894      CMP16 RP0,RP1
.org 0x2137
    BNE +19 ; game.c:1895      BNE L_199
.org 0x2139
    LD R0,[0x81F3] ; game.c:1897      LD R0,[c_6E77]
.org 0x213D
    LDI R1,0x00 ; game.c:1898      LDI R1,0
.org 0x2140
    OR R0,R1 ; game.c:1899      OR R0,R1
.org 0x2142
    LDI16 RP0,0x0000 ; game.c:1900      LDI16 RP0,0
.org 0x2146
    BEQ +2 ; game.c:1901      BEQ +2
.org 0x2148
    INC16 RP0 ; game.c:1902      INC16 RP0
.org 0x214A
    JR +4 ; game.c:1903      JR L_200
.org 0x214C
    LDI16 RP0,0x0000 ; game.c:1905      LDI16 RP0,0
.org 0x2150
    OR R0,R1 ; game.c:1907      OR R0,R1
.org 0x2152
    BEQ +34 ; game.c:1908      BEQ L_197
.org 0x2154
    LDI16 RP0,0x81BE ; game.c:1910      LDI16 RP0,c_7761737465
.org 0x2158
    PUSH16 RP0 ; game.c:1911      PUSH16 RP0
.org 0x215A
    LD R0,[0x81F3] ; game.c:1912      LD R0,[c_6E77]
.org 0x215E
    LDI R1,0x00 ; game.c:1913      LDI R1,0
.org 0x2161
    DEC16 RP0 ; game.c:1914      DEC16 RP0
.org 0x2163
    MOV16 RP1,RP0 ; game.c:1915      MOV16 RP1,RP0
.org 0x2165
    POP16 RP0 ; game.c:1916      POP16 RP0
.org 0x2167
    ADD16 RP0,RP1 ; game.c:1917      ADD16 RP0,RP1
.org 0x2169
    LDX R0,[RP0] ; game.c:1918      LDX R0,[RP0]
.org 0x216B
    LDI R1,0x00 ; game.c:1919      LDI R1,0
.org 0x216E
    LDI R1,0x00 ; game.c:1920      LDI R1,0
.org 0x2171
    STXI [RP3+2],R0 ; game.c:1921      STXI [RP3+2],R0
.org 0x2174
    JR +9 ; game.c:1922      JR L_198
.org 0x2176
    LDI16 RP0,0x0000 ; game.c:1924      LDI16 RP0,0x0000
.org 0x217A
    LDI R1,0x00 ; game.c:1925      LDI R1,0
.org 0x217D
    JR +69 ; game.c:1926      JR L_184
.org 0x217F
    LDXI R0,[RP3+0] ; game.c:1930      LDXI R0,[RP3+0]
.org 0x2182
    LDI R1,0x00 ; game.c:1931      LDI R1,0
.org 0x2185
    LDI R1,0x00 ; game.c:1932      LDI R1,0
.org 0x2188
    PUSH16 RP0 ; game.c:1933      PUSH16 RP0
.org 0x218A
    LDXI R0,[RP3+1] ; game.c:1934      LDXI R0,[RP3+1]
.org 0x218D
    LDI R1,0x00 ; game.c:1935      LDI R1,0
.org 0x2190
    LDI R1,0x00 ; game.c:1936      LDI R1,0
.org 0x2193
    PUSH16 RP0 ; game.c:1937      PUSH16 RP0
.org 0x2195
    LDI16 RP0,0x0009 ; game.c:1938      LDI16 RP0,0x0009
.org 0x2199
    PUSH16 RP0 ; game.c:1939      PUSH16 RP0
.org 0x219B
    LDXI R0,[RP3+2] ; game.c:1940      LDXI R0,[RP3+2]
.org 0x219E
    LDI R1,0x00 ; game.c:1941      LDI R1,0
.org 0x21A1
    LDI R1,0x00 ; game.c:1942      LDI R1,0
.org 0x21A4
    PUSH16 RP0 ; game.c:1943      PUSH16 RP0
.org 0x21A6
    CALL 0x2A6F ; game.c:1944      CALL fn_suit_49
.org 0x21A9
    ADJSP +2 ; game.c:1945      ADJSP +2
.org 0x21AB
    MOV16 RP1,RP0 ; game.c:1946      MOV16 RP1,RP0
.org 0x21AD
    POP16 RP0 ; game.c:1947      POP16 RP0
.org 0x21AF
    ADD16 RP0,RP1 ; game.c:1948      ADD16 RP0,RP1
.org 0x21B1
    LDI R1,0x00 ; game.c:1949      LDI R1,0
.org 0x21B4
    PUSH16 RP0 ; game.c:1950      PUSH16 RP0
.org 0x21B6
    CALL 0x18D0 ; game.c:1951      CALL c_7472616E73666572
.org 0x21B9
    ADJSP +6 ; game.c:1952      ADJSP +6
.org 0x21BB
    LDI R1,0x00 ; game.c:1953      LDI R1,0
.org 0x21BE
    JR +4 ; game.c:1954      JR L_184
.org 0x21C0
    LDI16 RP0,0x0000 ; game.c:1956      LDI16 RP0,0
.org 0x21C4
    LDI16 RP1,0x000E ; game.c:1958      LDI16 RP1,14
.org 0x21C8
    ADD16 RP3,RP1 ; game.c:1959      ADD16 RP3,RP1
.org 0x21CA
    RET ; game.c:1960      RET
.org 0x21CB
    LDI16 RP1,0x000A ; game.c:1964      LDI16 RP1,10
.org 0x21CF
    SUB16 RP3,RP1 ; game.c:1965      SUB16 RP3,RP1
.org 0x21D1
    LDI16 RP1,0xA000 ; game.c:1966      LDI16 RP1,0xA000
.org 0x21D5
    CMP16 RP3,RP1 ; game.c:1967      CMP16 RP3,RP1
.org 0x21D7
    BHS +3 ; game.c:1968      BHS +3
.org 0x21D9
    JMP 0x2ADA ; game.c:1969      JMP __frame_fault
.org 0x21DC
    LDI16 RP0,0x0000 ; game.c:1978      LDI16 RP0,0x0000
.org 0x21E0
    LDI R1,0x00 ; game.c:1979      LDI R1,0
.org 0x21E3
    STXI [RP3+6],R0 ; game.c:1980      STXI [RP3+6],R0
.org 0x21E6
    LDI16 RP0,0x0001 ; game.c:1982      LDI16 RP0,0x0001
.org 0x21EA
    LDI R1,0x00 ; game.c:1983      LDI R1,0
.org 0x21ED
    STXI [RP3+7],R0 ; game.c:1984      STXI [RP3+7],R0
.org 0x21F0
    JMP 0x2431 ; game.c:1987      JMP L_216
.org 0x21F3
    LDI16 RP0,0x0000 ; game.c:1989      LDI16 RP0,0x0000
.org 0x21F7
    LDI R1,0x00 ; game.c:1990      LDI R1,0
.org 0x21FA
    STXI [RP3+7],R0 ; game.c:1991      STXI [RP3+7],R0
.org 0x21FD
    LDI16 RP0,0x0000 ; game.c:1993      LDI16 RP0,0x0000
.org 0x2201
    LDI R1,0x00 ; game.c:1994      LDI R1,0
.org 0x2204
    STXI [RP3+0],R0 ; game.c:1995      STXI [RP3+0],R0
.org 0x2207
    JMP 0x2420 ; game.c:1996      JMP L_222
.org 0x220A
    LDXI R0,[RP3+0] ; game.c:1999      LDXI R0,[RP3+0]
.org 0x220D
    LDI R1,0x00 ; game.c:2000      LDI R1,0
.org 0x2210
    LDI16 RP1,0x0007 ; game.c:2001      LDI16 RP1,0x0007
.org 0x2214
    CMP16 RP0,RP1 ; game.c:2002      CMP16 RP0,RP1
.org 0x2216
    BNE +58 ; game.c:2003      BNE L_224
.org 0x2218
    LD R0,[0x81F3] ; game.c:2005      LD R0,[c_6E77]
.org 0x221C
    LDI R1,0x00 ; game.c:2006      LDI R1,0
.org 0x221F
    OR R0,R1 ; game.c:2007      OR R0,R1
.org 0x2221
    LDI16 RP0,0x0000 ; game.c:2008      LDI16 RP0,0
.org 0x2225
    BNE +2 ; game.c:2009      BNE +2
.org 0x2227
    INC16 RP0 ; game.c:2010      INC16 RP0
.org 0x2229
    OR R0,R1 ; game.c:2011      OR R0,R1
.org 0x222B
    BEQ +3 ; game.c:2012      BEQ L_227
.org 0x222D
    JMP 0x2412 ; game.c:2014      JMP L_220
.org 0x2230
    LDI16 RP0,0x81BE ; game.c:2016      LDI16 RP0,c_7761737465
.org 0x2234
    PUSH16 RP0 ; game.c:2017      PUSH16 RP0
.org 0x2236
    LD R0,[0x81F3] ; game.c:2018      LD R0,[c_6E77]
.org 0x223A
    LDI R1,0x00 ; game.c:2019      LDI R1,0
.org 0x223D
    DEC16 RP0 ; game.c:2020      DEC16 RP0
.org 0x223F
    MOV16 RP1,RP0 ; game.c:2021      MOV16 RP1,RP0
.org 0x2241
    POP16 RP0 ; game.c:2022      POP16 RP0
.org 0x2243
    ADD16 RP0,RP1 ; game.c:2023      ADD16 RP0,RP1
.org 0x2245
    LDX R0,[RP0] ; game.c:2024      LDX R0,[RP0]
.org 0x2247
    LDI R1,0x00 ; game.c:2025      LDI R1,0
.org 0x224A
    LDI R1,0x00 ; game.c:2026      LDI R1,0
.org 0x224D
    STXI [RP3+1],R0 ; game.c:2027      STXI [RP3+1],R0
.org 0x2250
    JR +97 ; game.c:2029      JR L_225
.org 0x2252
    LDI16 RP0,0x817C ; game.c:2032      LDI16 RP0,c_636F756E74
.org 0x2256
    LDXI R2,[RP3+0] ; game.c:2033      LDXI R2,[RP3+0]
.org 0x2259
    LDI R3,0x00 ; game.c:2034      LDI R3,0
.org 0x225C
    ADD16 RP0,RP1 ; game.c:2035      ADD16 RP0,RP1
.org 0x225E
    LDX R0,[RP0] ; game.c:2036      LDX R0,[RP0]
.org 0x2260
    LDI R1,0x00 ; game.c:2037      LDI R1,0
.org 0x2263
    OR R0,R1 ; game.c:2038      OR R0,R1
.org 0x2265
    LDI16 RP0,0x0000 ; game.c:2039      LDI16 RP0,0
.org 0x2269
    BNE +2 ; game.c:2040      BNE +2
.org 0x226B
    INC16 RP0 ; game.c:2041      INC16 RP0
.org 0x226D
    OR R0,R1 ; game.c:2042      OR R0,R1
.org 0x226F
    BEQ +3 ; game.c:2043      BEQ L_230
.org 0x2271
    JMP 0x2412 ; game.c:2045      JMP L_220
.org 0x2274
    LDI16 RP0,0x8010 ; game.c:2047      LDI16 RP0,c_6361726473
.org 0x2278
    PUSH16 RP0 ; game.c:2048      PUSH16 RP0
.org 0x227A
    LDXI R0,[RP3+0] ; game.c:2049      LDXI R0,[RP3+0]
.org 0x227D
    LDI R1,0x00 ; game.c:2050      LDI R1,0
.org 0x2280
    LDI16 RP1,0x0034 ; game.c:2051      LDI16 RP1,0x0034
.org 0x2284
    CALL 0x2ADD ; game.c:2052      CALL __mul
.org 0x2287
    PUSH16 RP0 ; game.c:2053      PUSH16 RP0
.org 0x2289
    LDI16 RP0,0x817C ; game.c:2054      LDI16 RP0,c_636F756E74
.org 0x228D
    LDXI R2,[RP3+0] ; game.c:2055      LDXI R2,[RP3+0]
.org 0x2290
    LDI R3,0x00 ; game.c:2056      LDI R3,0
.org 0x2293
    ADD16 RP0,RP1 ; game.c:2057      ADD16 RP0,RP1
.org 0x2295
    LDX R0,[RP0] ; game.c:2058      LDX R0,[RP0]
.org 0x2297
    LDI R1,0x00 ; game.c:2059      LDI R1,0
.org 0x229A
    MOV16 RP1,RP0 ; game.c:2060      MOV16 RP1,RP0
.org 0x229C
    POP16 RP0 ; game.c:2061      POP16 RP0
.org 0x229E
    ADD16 RP0,RP1 ; game.c:2062      ADD16 RP0,RP1
.org 0x22A0
    DEC16 RP0 ; game.c:2063      DEC16 RP0
.org 0x22A2
    MOV16 RP1,RP0 ; game.c:2064      MOV16 RP1,RP0
.org 0x22A4
    POP16 RP0 ; game.c:2065      POP16 RP0
.org 0x22A6
    ADD16 RP0,RP1 ; game.c:2066      ADD16 RP0,RP1
.org 0x22A8
    LDX R0,[RP0] ; game.c:2067      LDX R0,[RP0]
.org 0x22AA
    LDI R1,0x00 ; game.c:2068      LDI R1,0
.org 0x22AD
    LDI R1,0x00 ; game.c:2069      LDI R1,0
.org 0x22B0
    STXI [RP3+1],R0 ; game.c:2070      STXI [RP3+1],R0
.org 0x22B3
    LDXI R0,[RP3+1] ; game.c:2074      LDXI R0,[RP3+1]
.org 0x22B6
    LDI R1,0x00 ; game.c:2075      LDI R1,0
.org 0x22B9
    LDI R1,0x00 ; game.c:2076      LDI R1,0
.org 0x22BC
    PUSH16 RP0 ; game.c:2077      PUSH16 RP0
.org 0x22BE
    CALL 0x2A39 ; game.c:2078      CALL fn_rank_48
.org 0x22C1
    ADJSP +2 ; game.c:2079      ADJSP +2
.org 0x22C3
    LDI R1,0x00 ; game.c:2080      LDI R1,0
.org 0x22C6
    STXI [RP3+2],R0 ; game.c:2081      STXI [RP3+2],R0
.org 0x22C9
    LDXI R0,[RP3+1] ; game.c:2082      LDXI R0,[RP3+1]
.org 0x22CC
    LDI R1,0x00 ; game.c:2083      LDI R1,0
.org 0x22CF
    LDI R1,0x00 ; game.c:2084      LDI R1,0
.org 0x22D2
    PUSH16 RP0 ; game.c:2085      PUSH16 RP0
.org 0x22D4
    CALL 0x2A6F ; game.c:2086      CALL fn_suit_49
.org 0x22D7
    ADJSP +2 ; game.c:2087      ADJSP +2
.org 0x22D9
    LDI R1,0x00 ; game.c:2088      LDI R1,0
.org 0x22DC
    STXI [RP3+3],R0 ; game.c:2089      STXI [RP3+3],R0
.org 0x22DF
    LDI16 RP0,0x0001 ; game.c:2090      LDI16 RP0,0x0001
.org 0x22E3
    LDI R1,0x00 ; game.c:2091      LDI R1,0
.org 0x22E6
    STXI [RP3+5],R0 ; game.c:2092      STXI [RP3+5],R0
.org 0x22E9
    LDXI R0,[RP3+2] ; game.c:2094      LDXI R0,[RP3+2]
.org 0x22EC
    LDI R1,0x00 ; game.c:2095      LDI R1,0
.org 0x22EF
    LDI16 RP1,0x0001 ; game.c:2096      LDI16 RP1,0x0001
.org 0x22F3
    CMP16 RP0,RP1 ; game.c:2097      CMP16 RP0,RP1
.org 0x22F5
    BGT +3 ; game.c:2098      BGT +3
.org 0x22F7
    JMP 0x2388 ; game.c:2099      JMP L_232
.org 0x22FA
    LDI16 RP0,0x0000 ; game.c:2100      LDI16 RP0,0x0000
.org 0x22FE
    LDI R1,0x00 ; game.c:2101      LDI R1,0
.org 0x2301
    STXI [RP3+4],R0 ; game.c:2102      STXI [RP3+4],R0
.org 0x2304
    JR +113 ; game.c:2103      JR L_239
.org 0x2306
    LDXI R0,[RP3+4] ; game.c:2105      LDXI R0,[RP3+4]
.org 0x2309
    LDI R1,0x00 ; game.c:2106      LDI R1,0
.org 0x230C
    ANDI R0,0x01 ; game.c:2107      ANDI R0,1
.org 0x230F
    LDI R1,0x00 ; game.c:2108      LDI R1,0
.org 0x2312
    PUSH16 RP0 ; game.c:2109      PUSH16 RP0
.org 0x2314
    LDXI R0,[RP3+3] ; game.c:2110      LDXI R0,[RP3+3]
.org 0x2317
    LDI R1,0x00 ; game.c:2111      LDI R1,0
.org 0x231A
    ANDI R0,0x01 ; game.c:2112      ANDI R0,1
.org 0x231D
    LDI R1,0x00 ; game.c:2113      LDI R1,0
.org 0x2320
    MOV16 RP1,RP0 ; game.c:2114      MOV16 RP1,RP0
.org 0x2322
    POP16 RP0 ; game.c:2115      POP16 RP0
.org 0x2324
    CMP16 RP0,RP1 ; game.c:2116      CMP16 RP0,RP1
.org 0x2326
    BEQ +47 ; game.c:2117      BEQ L_243
.org 0x2328
    LDI16 RP0,0x81F4 ; game.c:2119      LDI16 RP0,c_666F756E646174696F6E
.org 0x232C
    LDXI R2,[RP3+4] ; game.c:2120      LDXI R2,[RP3+4]
.org 0x232F
    LDI R3,0x00 ; game.c:2121      LDI R3,0
.org 0x2332
    ADD16 RP0,RP1 ; game.c:2122      ADD16 RP0,RP1
.org 0x2334
    LDX R0,[RP0] ; game.c:2123      LDX R0,[RP0]
.org 0x2336
    LDI R1,0x00 ; game.c:2124      LDI R1,0
.org 0x2339
    LDXI R2,[RP3+2] ; game.c:2125      LDXI R2,[RP3+2]
.org 0x233C
    LDI R3,0x00 ; game.c:2126      LDI R3,0
.org 0x233F
    CMP16 RP0,RP1 ; game.c:2127      CMP16 RP0,RP1
.org 0x2341
    LDI16 RP0,0x0001 ; game.c:2128      LDI16 RP0,1
.org 0x2345
    BLT +4 ; game.c:2129      BLT +4
.org 0x2347
    LDI16 RP0,0x0000 ; game.c:2130      LDI16 RP0,0
.org 0x234B
    OR R0,R1 ; game.c:2131      OR R0,R1
.org 0x234D
    LDI16 RP0,0x0000 ; game.c:2132      LDI16 RP0,0
.org 0x2351
    BEQ +2 ; game.c:2133      BEQ +2
.org 0x2353
    INC16 RP0 ; game.c:2134      INC16 RP0
.org 0x2355
    JR +4 ; game.c:2135      JR L_244
.org 0x2357
    LDI16 RP0,0x0000 ; game.c:2137      LDI16 RP0,0
.org 0x235B
    OR R0,R1 ; game.c:2139      OR R0,R1
.org 0x235D
    BEQ +10 ; game.c:2140      BEQ L_241
.org 0x235F
    LDI16 RP0,0x0000 ; game.c:2142      LDI16 RP0,0x0000
.org 0x2363
    LDI R1,0x00 ; game.c:2143      LDI R1,0
.org 0x2366
    STXI [RP3+5],R0 ; game.c:2144      STXI [RP3+5],R0
.org 0x2369
    LDXI R0,[RP3+4] ; game.c:2148      LDXI R0,[RP3+4]
.org 0x236C
    LDI R1,0x00 ; game.c:2149      LDI R1,0
.org 0x236F
    INC16 RP0 ; game.c:2150      INC16 RP0
.org 0x2371
    LDI R1,0x00 ; game.c:2151      LDI R1,0
.org 0x2374
    STXI [RP3+4],R0 ; game.c:2152      STXI [RP3+4],R0
.org 0x2377
    LDXI R0,[RP3+4] ; game.c:2154      LDXI R0,[RP3+4]
.org 0x237A
    LDI R1,0x00 ; game.c:2155      LDI R1,0
.org 0x237D
    LDI16 RP1,0x0004 ; game.c:2156      LDI16 RP1,0x0004
.org 0x2381
    CMP16 RP0,RP1 ; game.c:2157      CMP16 RP0,RP1
.org 0x2383
    BGE +3 ; game.c:2158      BGE +3
.org 0x2385
    JMP 0x2306 ; game.c:2159      JMP L_236
.org 0x2388
    LDXI R0,[RP3+5] ; game.c:2165      LDXI R0,[RP3+5]
.org 0x238B
    LDI R1,0x00 ; game.c:2166      LDI R1,0
.org 0x238E
    OR R0,R1 ; game.c:2167      OR R0,R1
.org 0x2390
    BNE +3 ; game.c:2168      BNE +3
.org 0x2392
    JMP 0x2412 ; game.c:2169      JMP L_245
.org 0x2395
    LDXI R0,[RP3+0] ; game.c:2170      LDXI R0,[RP3+0]
.org 0x2398
    LDI R1,0x00 ; game.c:2171      LDI R1,0
.org 0x239B
    LDI16 RP1,0x0007 ; game.c:2172      LDI16 RP1,0x0007
.org 0x239F
    CMP16 RP0,RP1 ; game.c:2173      CMP16 RP0,RP1
.org 0x23A1
    BNE +31 ; game.c:2174      BNE L_248
.org 0x23A3
    LDI16 RP0,0x0008 ; game.c:2176      LDI16 RP0,0x0008
.org 0x23A7
    LDI R1,0x00 ; game.c:2177      LDI R1,0
.org 0x23AA
    PUSH16 RP0 ; game.c:2178      PUSH16 RP0
.org 0x23AC
    LDI16 RP0,0x0000 ; game.c:2179      LDI16 RP0,0x0000
.org 0x23B0
    LDI R1,0x00 ; game.c:2180      LDI R1,0
.org 0x23B3
    PUSH16 RP0 ; game.c:2181      PUSH16 RP0
.org 0x23B5
    CALL 0x202A ; game.c:2182      CALL c_6175746F5F666F756E646174696F6E
.org 0x23B8
    ADJSP +4 ; game.c:2183      ADJSP +4
.org 0x23BA
    LDI R1,0x00 ; game.c:2184      LDI R1,0
.org 0x23BD
    STXI [RP3+5],R0 ; game.c:2185      STXI [RP3+5],R0
.org 0x23C0
    JR +46 ; game.c:2186      JR L_249
.org 0x23C2
    LDXI R0,[RP3+0] ; game.c:2188      LDXI R0,[RP3+0]
.org 0x23C5
    LDI R1,0x00 ; game.c:2189      LDI R1,0
.org 0x23C8
    LDI R1,0x00 ; game.c:2190      LDI R1,0
.org 0x23CB
    PUSH16 RP0 ; game.c:2191      PUSH16 RP0
.org 0x23CD
    LDI16 RP0,0x817C ; game.c:2192      LDI16 RP0,c_636F756E74
.org 0x23D1
    LDXI R2,[RP3+0] ; game.c:2193      LDXI R2,[RP3+0]
.org 0x23D4
    LDI R3,0x00 ; game.c:2194      LDI R3,0
.org 0x23D7
    ADD16 RP0,RP1 ; game.c:2195      ADD16 RP0,RP1
.org 0x23D9
    LDX R0,[RP0] ; game.c:2196      LDX R0,[RP0]
.org 0x23DB
    LDI R1,0x00 ; game.c:2197      LDI R1,0
.org 0x23DE
    DEC16 RP0 ; game.c:2198      DEC16 RP0
.org 0x23E0
    LDI R1,0x00 ; game.c:2199      LDI R1,0
.org 0x23E3
    PUSH16 RP0 ; game.c:2200      PUSH16 RP0
.org 0x23E5
    CALL 0x202A ; game.c:2201      CALL c_6175746F5F666F756E646174696F6E
.org 0x23E8
    ADJSP +4 ; game.c:2202      ADJSP +4
.org 0x23EA
    LDI R1,0x00 ; game.c:2203      LDI R1,0
.org 0x23ED
    STXI [RP3+5],R0 ; game.c:2204      STXI [RP3+5],R0
.org 0x23F0
    LDXI R0,[RP3+5] ; game.c:2206      LDXI R0,[RP3+5]
.org 0x23F3
    LDI R1,0x00 ; game.c:2207      LDI R1,0
.org 0x23F6
    OR R0,R1 ; game.c:2208      OR R0,R1
.org 0x23F8
    BEQ +24 ; game.c:2209      BEQ L_250
.org 0x23FA
    LDXI R0,[RP3+6] ; game.c:2211      LDXI R0,[RP3+6]
.org 0x23FD
    LDI R1,0x00 ; game.c:2212      LDI R1,0
.org 0x2400
    INC16 RP0 ; game.c:2213      INC16 RP0
.org 0x2402
    LDI R1,0x00 ; game.c:2214      LDI R1,0
.org 0x2405
    STXI [RP3+6],R0 ; game.c:2215      STXI [RP3+6],R0
.org 0x2408
    LDI16 RP0,0x0001 ; game.c:2216      LDI16 RP0,0x0001
.org 0x240C
    LDI R1,0x00 ; game.c:2217      LDI R1,0
.org 0x240F
    STXI [RP3+7],R0 ; game.c:2218      STXI [RP3+7],R0
.org 0x2412
    LDXI R0,[RP3+0] ; game.c:2226      LDXI R0,[RP3+0]
.org 0x2415
    LDI R1,0x00 ; game.c:2227      LDI R1,0
.org 0x2418
    INC16 RP0 ; game.c:2228      INC16 RP0
.org 0x241A
    LDI R1,0x00 ; game.c:2229      LDI R1,0
.org 0x241D
    STXI [RP3+0],R0 ; game.c:2230      STXI [RP3+0],R0
.org 0x2420
    LDXI R0,[RP3+0] ; game.c:2232      LDXI R0,[RP3+0]
.org 0x2423
    LDI R1,0x00 ; game.c:2233      LDI R1,0
.org 0x2426
    LDI16 RP1,0x0008 ; game.c:2234      LDI16 RP1,0x0008
.org 0x242A
    CMP16 RP0,RP1 ; game.c:2235      CMP16 RP0,RP1
.org 0x242C
    BGE +3 ; game.c:2236      BGE +3
.org 0x242E
    JMP 0x220A ; game.c:2237      JMP L_219
.org 0x2431
    LDXI R0,[RP3+7] ; game.c:2244      LDXI R0,[RP3+7]
.org 0x2434
    LDI R1,0x00 ; game.c:2245      LDI R1,0
.org 0x2437
    OR R0,R1 ; game.c:2246      OR R0,R1
.org 0x2439
    BEQ +3 ; game.c:2247      BEQ +3
.org 0x243B
    JMP 0x21F3 ; game.c:2248      JMP L_213
.org 0x243E
    LDXI R0,[RP3+6] ; game.c:2252      LDXI R0,[RP3+6]
.org 0x2441
    LDI R1,0x00 ; game.c:2253      LDI R1,0
.org 0x2444
    LDI R1,0x00 ; game.c:2254      LDI R1,0
.org 0x2447
    JR +4 ; game.c:2255      JR L_201
.org 0x2449
    LDI16 RP0,0x0000 ; game.c:2257      LDI16 RP0,0
.org 0x244D
    LDI16 RP1,0x000A ; game.c:2259      LDI16 RP1,10
.org 0x2451
    ADD16 RP3,RP1 ; game.c:2260      ADD16 RP3,RP1
.org 0x2453
    RET ; game.c:2261      RET
.org 0x2454
    LDI16 RP1,0x0008 ; game.c:2265      LDI16 RP1,8
.org 0x2458
    SUB16 RP3,RP1 ; game.c:2266      SUB16 RP3,RP1
.org 0x245A
    LDI16 RP1,0xA000 ; game.c:2267      LDI16 RP1,0xA000
.org 0x245E
    CMP16 RP3,RP1 ; game.c:2268      CMP16 RP3,RP1
.org 0x2460
    BHS +3 ; game.c:2269      BHS +3
.org 0x2462
    JMP 0x2ADA ; game.c:2270      JMP __frame_fault
.org 0x2465
    LDS16 RP0,[SP+2] ; game.c:2271      LDS16 RP0,[SP+2]
.org 0x2468
    STXI [RP3+0],R0 ; game.c:2272      STXI [RP3+0],R0
.org 0x246B
    LDI16 RP0,0xE000 ; game.c:2274      LDI16 RP0,0xE000
.org 0x246F
    PUSH16 RP0 ; game.c:2275      PUSH16 RP0
.org 0x2471
    LDXI R0,[RP3+0] ; game.c:2276      LDXI R0,[RP3+0]
.org 0x2474
    LDI R1,0x00 ; game.c:2277      LDI R1,0
.org 0x2477
    ANDI R0,0x1F ; game.c:2278      ANDI R0,31
.org 0x247A
    LDI R1,0x00 ; game.c:2279      LDI R1,0
.org 0x247D
    LDI16 RP1,0x004C ; game.c:2280      LDI16 RP1,0x004C
.org 0x2481
    CALL 0x2ADD ; game.c:2281      CALL __mul
.org 0x2484
    MOV16 RP1,RP0 ; game.c:2282      MOV16 RP1,RP0
.org 0x2486
    POP16 RP0 ; game.c:2283      POP16 RP0
.org 0x2488
    ADD16 RP0,RP1 ; game.c:2284      ADD16 RP0,RP1
.org 0x248A
    JR +4 ; game.c:2285      JR L_253
.org 0x248C
    LDI16 RP0,0x0000 ; game.c:2287      LDI16 RP0,0
.org 0x2490
    LDI16 RP1,0x0008 ; game.c:2289      LDI16 RP1,8
.org 0x2494
    ADD16 RP3,RP1 ; game.c:2290      ADD16 RP3,RP1
.org 0x2496
    RET ; game.c:2291      RET
.org 0x2497
    LDI16 RP1,0x0008 ; game.c:2295      LDI16 RP1,8
.org 0x249B
    SUB16 RP3,RP1 ; game.c:2296      SUB16 RP3,RP1
.org 0x249D
    LDI16 RP1,0xA000 ; game.c:2297      LDI16 RP1,0xA000
.org 0x24A1
    CMP16 RP3,RP1 ; game.c:2298      CMP16 RP3,RP1
.org 0x24A3
    BHS +3 ; game.c:2299      BHS +3
.org 0x24A5
    JMP 0x2ADA ; game.c:2300      JMP __frame_fault
.org 0x24A8
    LDS16 RP0,[SP+2] ; game.c:2301      LDS16 RP0,[SP+2]
.org 0x24AB
    STXI [RP3+0],R0 ; game.c:2302      STXI [RP3+0],R0
.org 0x24AE
    LDI16 RP0,0x0018 ; game.c:2304      LDI16 RP0,0x0018
.org 0x24B2
    PUSH16 RP0 ; game.c:2305      PUSH16 RP0
.org 0x24B4
    LDXI R0,[RP3+0] ; game.c:2306      LDXI R0,[RP3+0]
.org 0x24B7
    LDI R1,0x00 ; game.c:2307      LDI R1,0
.org 0x24BA
    SAR R1 ; game.c:2308      SAR R1
.org 0x24BC
    RCR R0 ; game.c:2309      RCR R0
.org 0x24BE
    SAR R1 ; game.c:2310      SAR R1
.org 0x24C0
    RCR R0 ; game.c:2311      RCR R0
.org 0x24C2
    SAR R1 ; game.c:2312      SAR R1
.org 0x24C4
    RCR R0 ; game.c:2313      RCR R0
.org 0x24C6
    SAR R1 ; game.c:2314      SAR R1
.org 0x24C8
    RCR R0 ; game.c:2315      RCR R0
.org 0x24CA
    SAR R1 ; game.c:2316      SAR R1
.org 0x24CC
    RCR R0 ; game.c:2317      RCR R0
.org 0x24CE
    MOV16 RP1,RP0 ; game.c:2318      MOV16 RP1,RP0
.org 0x24D0
    POP16 RP0 ; game.c:2319      POP16 RP0
.org 0x24D2
    ADD16 RP0,RP1 ; game.c:2320      ADD16 RP0,RP1
.org 0x24D4
    JR +4 ; game.c:2321      JR L_256
.org 0x24D6
    LDI16 RP0,0x0000 ; game.c:2323      LDI16 RP0,0
.org 0x24DA
    LDI16 RP1,0x0008 ; game.c:2325      LDI16 RP1,8
.org 0x24DE
    ADD16 RP3,RP1 ; game.c:2326      ADD16 RP3,RP1
.org 0x24E0
    RET ; game.c:2327      RET
.org 0x24E1
    LDI16 RP1,0x000A ; game.c:2331      LDI16 RP1,10
.org 0x24E5
    SUB16 RP3,RP1 ; game.c:2332      SUB16 RP3,RP1
.org 0x24E7
    LDI16 RP1,0xA000 ; game.c:2333      LDI16 RP1,0xA000
.org 0x24EB
    CMP16 RP3,RP1 ; game.c:2334      CMP16 RP3,RP1
.org 0x24ED
    BHS +3 ; game.c:2335      BHS +3
.org 0x24EF
    JMP 0x2ADA ; game.c:2336      JMP __frame_fault
.org 0x24F2
    CALL 0x0FB2 ; game.c:2339      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x24F5
    STXI16 [RP3+2],RP0 ; game.c:2340      STXI16 [RP3+2],RP0
.org 0x24F8
    LDI16 RP0,0x0000 ; game.c:2344      LDI16 RP0,0x0000
.org 0x24FC
    LDI R1,0x00 ; game.c:2345      LDI R1,0
.org 0x24FF
    STXI [RP3+6],R0 ; game.c:2346      STXI [RP3+6],R0
.org 0x2502
    LD R0,[0x81FE] ; game.c:2348      LD R0,[g_head_494]
.org 0x2506
    LDI R1,0x00 ; game.c:2349      LDI R1,0
.org 0x2509
    LDI R1,0x00 ; game.c:2350      LDI R1,0
.org 0x250C
    PUSH16 RP0 ; game.c:2351      PUSH16 RP0
.org 0x250E
    CALL 0x2497 ; game.c:2352      CALL fn_history_bank_43
.org 0x2511
    ADJSP +2 ; game.c:2353      ADJSP +2
.org 0x2513
    PUSH16 RP0 ; game.c:2354      PUSH16 RP0
.org 0x2515
    CALL 0x0F8E ; game.c:2355      CALL c_61686E385F62616E6B5F73656C656374
.org 0x2518
    ADJSP +2 ; game.c:2356      ADJSP +2
.org 0x251A
    OR R0,R1 ; game.c:2357      OR R0,R1
.org 0x251C
    BEQ +18 ; game.c:2358      BEQ L_267
.org 0x251E
    LDI16 RP0,0x0000 ; game.c:2360      LDI16 RP0,0x0000
.org 0x2522
    LDI R1,0x00 ; game.c:2361      LDI R1,0
.org 0x2525
    ST [0x81FF],R0 ; game.c:2362      ST [g_depth_495+0],R0
.org 0x2529
    LDI16 RP0,0x0000 ; game.c:2363      LDI16 RP0,0
.org 0x252D
    JMP 0x290E ; game.c:2364      JMP L_259
.org 0x2530
    LD R0,[0x81FE] ; game.c:2367      LD R0,[g_head_494]
.org 0x2534
    LDI R1,0x00 ; game.c:2368      LDI R1,0
.org 0x2537
    LDI R1,0x00 ; game.c:2369      LDI R1,0
.org 0x253A
    PUSH16 RP0 ; game.c:2370      PUSH16 RP0
.org 0x253C
    CALL 0x2454 ; game.c:2371      CALL fn_history_slot_42
.org 0x253F
    ADJSP +2 ; game.c:2372      ADJSP +2
.org 0x2541
    STXI16 [RP3+0],RP0 ; game.c:2373      STXI16 [RP3+0],RP0
.org 0x2544
    LDI16 RP0,0x0000 ; game.c:2374      LDI16 RP0,0x0000
.org 0x2548
    LDI R1,0x00 ; game.c:2375      LDI R1,0
.org 0x254B
    STXI [RP3+4],R0 ; game.c:2376      STXI [RP3+4],R0
.org 0x254E
    JR +124 ; game.c:2377      JR L_274
.org 0x2550
    LDXI16 RP0,[RP3+0] ; game.c:2379      LDXI16 RP0,[RP3+0]
.org 0x2553
    PUSH16 RP0 ; game.c:2380      PUSH16 RP0
.org 0x2555
    LDXI R0,[RP3+6] ; game.c:2381      LDXI R0,[RP3+6]
.org 0x2558
    LDI R1,0x00 ; game.c:2382      LDI R1,0
.org 0x255B
    MOV16 RP2,RP0 ; game.c:2383      MOV16 RP2,RP0
.org 0x255D
    INC16 RP0 ; game.c:2384      INC16 RP0
.org 0x255F
    LDI R1,0x00 ; game.c:2385      LDI R1,0
.org 0x2562
    STXI [RP3+6],R0 ; game.c:2386      STXI [RP3+6],R0
.org 0x2565
    MOV16 RP0,RP2 ; game.c:2387      MOV16 RP0,RP2
.org 0x2567
    MOV16 RP1,RP0 ; game.c:2388      MOV16 RP1,RP0
.org 0x2569
    POP16 RP0 ; game.c:2389      POP16 RP0
.org 0x256B
    ADD16 RP0,RP1 ; game.c:2390      ADD16 RP0,RP1
.org 0x256D
    PUSH16 RP0 ; game.c:2391      PUSH16 RP0
.org 0x256F
    LDI16 RP0,0x817C ; game.c:2392      LDI16 RP0,c_636F756E74
.org 0x2573
    LDXI R2,[RP3+4] ; game.c:2393      LDXI R2,[RP3+4]
.org 0x2576
    LDI R3,0x00 ; game.c:2394      LDI R3,0
.org 0x2579
    ADD16 RP0,RP1 ; game.c:2395      ADD16 RP0,RP1
.org 0x257B
    LDX R0,[RP0] ; game.c:2396      LDX R0,[RP0]
.org 0x257D
    LDI R1,0x00 ; game.c:2397      LDI R1,0
.org 0x2580
    LDI R1,0x00 ; game.c:2398      LDI R1,0
.org 0x2583
    POP16 RP1 ; game.c:2399      POP16 RP1
.org 0x2585
    STX [RP1],R0 ; game.c:2400      STX [RP1],R0
.org 0x2587
    LDXI16 RP0,[RP3+0] ; game.c:2401      LDXI16 RP0,[RP3+0]
.org 0x258A
    PUSH16 RP0 ; game.c:2402      PUSH16 RP0
.org 0x258C
    LDXI R0,[RP3+6] ; game.c:2403      LDXI R0,[RP3+6]
.org 0x258F
    LDI R1,0x00 ; game.c:2404      LDI R1,0
.org 0x2592
    MOV16 RP2,RP0 ; game.c:2405      MOV16 RP2,RP0
.org 0x2594
    INC16 RP0 ; game.c:2406      INC16 RP0
.org 0x2596
    LDI R1,0x00 ; game.c:2407      LDI R1,0
.org 0x2599
    STXI [RP3+6],R0 ; game.c:2408      STXI [RP3+6],R0
.org 0x259C
    MOV16 RP0,RP2 ; game.c:2409      MOV16 RP0,RP2
.org 0x259E
    MOV16 RP1,RP0 ; game.c:2410      MOV16 RP1,RP0
.org 0x25A0
    POP16 RP0 ; game.c:2411      POP16 RP0
.org 0x25A2
    ADD16 RP0,RP1 ; game.c:2412      ADD16 RP0,RP1
.org 0x25A4
    PUSH16 RP0 ; game.c:2413      PUSH16 RP0
.org 0x25A6
    LDI16 RP0,0x8183 ; game.c:2414      LDI16 RP0,c_68696464656E
.org 0x25AA
    LDXI R2,[RP3+4] ; game.c:2415      LDXI R2,[RP3+4]
.org 0x25AD
    LDI R3,0x00 ; game.c:2416      LDI R3,0
.org 0x25B0
    ADD16 RP0,RP1 ; game.c:2417      ADD16 RP0,RP1
.org 0x25B2
    LDX R0,[RP0] ; game.c:2418      LDX R0,[RP0]
.org 0x25B4
    LDI R1,0x00 ; game.c:2419      LDI R1,0
.org 0x25B7
    LDI R1,0x00 ; game.c:2420      LDI R1,0
.org 0x25BA
    POP16 RP1 ; game.c:2421      POP16 RP1
.org 0x25BC
    STX [RP1],R0 ; game.c:2422      STX [RP1],R0
.org 0x25BE
    LDXI R0,[RP3+4] ; game.c:2425      LDXI R0,[RP3+4]
.org 0x25C1
    LDI R1,0x00 ; game.c:2426      LDI R1,0
.org 0x25C4
    INC16 RP0 ; game.c:2427      INC16 RP0
.org 0x25C6
    LDI R1,0x00 ; game.c:2428      LDI R1,0
.org 0x25C9
    STXI [RP3+4],R0 ; game.c:2429      STXI [RP3+4],R0
.org 0x25CC
    LDXI R0,[RP3+4] ; game.c:2431      LDXI R0,[RP3+4]
.org 0x25CF
    LDI R1,0x00 ; game.c:2432      LDI R1,0
.org 0x25D2
    LDI16 RP1,0x0007 ; game.c:2433      LDI16 RP1,0x0007
.org 0x25D6
    CMP16 RP0,RP1 ; game.c:2434      CMP16 RP0,RP1
.org 0x25D8
    BGE +3 ; game.c:2435      BGE +3
.org 0x25DA
    JMP 0x2550 ; game.c:2436      JMP L_271
.org 0x25DD
    LDXI16 RP0,[RP3+0] ; game.c:2439      LDXI16 RP0,[RP3+0]
.org 0x25E0
    PUSH16 RP0 ; game.c:2440      PUSH16 RP0
.org 0x25E2
    LDXI R0,[RP3+6] ; game.c:2441      LDXI R0,[RP3+6]
.org 0x25E5
    LDI R1,0x00 ; game.c:2442      LDI R1,0
.org 0x25E8
    MOV16 RP2,RP0 ; game.c:2443      MOV16 RP2,RP0
.org 0x25EA
    INC16 RP0 ; game.c:2444      INC16 RP0
.org 0x25EC
    LDI R1,0x00 ; game.c:2445      LDI R1,0
.org 0x25EF
    STXI [RP3+6],R0 ; game.c:2446      STXI [RP3+6],R0
.org 0x25F2
    MOV16 RP0,RP2 ; game.c:2447      MOV16 RP0,RP2
.org 0x25F4
    MOV16 RP1,RP0 ; game.c:2448      MOV16 RP1,RP0
.org 0x25F6
    POP16 RP0 ; game.c:2449      POP16 RP0
.org 0x25F8
    ADD16 RP0,RP1 ; game.c:2450      ADD16 RP0,RP1
.org 0x25FA
    PUSH16 RP0 ; game.c:2451      PUSH16 RP0
.org 0x25FC
    LD R0,[0x81F2] ; game.c:2452      LD R0,[c_6E73]
.org 0x2600
    LDI R1,0x00 ; game.c:2453      LDI R1,0
.org 0x2603
    LDI R1,0x00 ; game.c:2454      LDI R1,0
.org 0x2606
    POP16 RP1 ; game.c:2455      POP16 RP1
.org 0x2608
    STX [RP1],R0 ; game.c:2456      STX [RP1],R0
.org 0x260A
    LDXI16 RP0,[RP3+0] ; game.c:2457      LDXI16 RP0,[RP3+0]
.org 0x260D
    PUSH16 RP0 ; game.c:2458      PUSH16 RP0
.org 0x260F
    LDXI R0,[RP3+6] ; game.c:2459      LDXI R0,[RP3+6]
.org 0x2612
    LDI R1,0x00 ; game.c:2460      LDI R1,0
.org 0x2615
    MOV16 RP2,RP0 ; game.c:2461      MOV16 RP2,RP0
.org 0x2617
    INC16 RP0 ; game.c:2462      INC16 RP0
.org 0x2619
    LDI R1,0x00 ; game.c:2463      LDI R1,0
.org 0x261C
    STXI [RP3+6],R0 ; game.c:2464      STXI [RP3+6],R0
.org 0x261F
    MOV16 RP0,RP2 ; game.c:2465      MOV16 RP0,RP2
.org 0x2621
    MOV16 RP1,RP0 ; game.c:2466      MOV16 RP1,RP0
.org 0x2623
    POP16 RP0 ; game.c:2467      POP16 RP0
.org 0x2625
    ADD16 RP0,RP1 ; game.c:2468      ADD16 RP0,RP1
.org 0x2627
    PUSH16 RP0 ; game.c:2469      PUSH16 RP0
.org 0x2629
    LD R0,[0x81F3] ; game.c:2470      LD R0,[c_6E77]
.org 0x262D
    LDI R1,0x00 ; game.c:2471      LDI R1,0
.org 0x2630
    LDI R1,0x00 ; game.c:2472      LDI R1,0
.org 0x2633
    POP16 RP1 ; game.c:2473      POP16 RP1
.org 0x2635
    STX [RP1],R0 ; game.c:2474      STX [RP1],R0
.org 0x2637
    LDI16 RP0,0x0000 ; game.c:2475      LDI16 RP0,0x0000
.org 0x263B
    LDI R1,0x00 ; game.c:2476      LDI R1,0
.org 0x263E
    STXI [RP3+4],R0 ; game.c:2477      STXI [RP3+4],R0
.org 0x2641
    JR +69 ; game.c:2478      JR L_280
.org 0x2643
    LDXI16 RP0,[RP3+0] ; game.c:2480      LDXI16 RP0,[RP3+0]
.org 0x2646
    PUSH16 RP0 ; game.c:2481      PUSH16 RP0
.org 0x2648
    LDXI R0,[RP3+6] ; game.c:2482      LDXI R0,[RP3+6]
.org 0x264B
    LDI R1,0x00 ; game.c:2483      LDI R1,0
.org 0x264E
    MOV16 RP2,RP0 ; game.c:2484      MOV16 RP2,RP0
.org 0x2650
    INC16 RP0 ; game.c:2485      INC16 RP0
.org 0x2652
    LDI R1,0x00 ; game.c:2486      LDI R1,0
.org 0x2655
    STXI [RP3+6],R0 ; game.c:2487      STXI [RP3+6],R0
.org 0x2658
    MOV16 RP0,RP2 ; game.c:2488      MOV16 RP0,RP2
.org 0x265A
    MOV16 RP1,RP0 ; game.c:2489      MOV16 RP1,RP0
.org 0x265C
    POP16 RP0 ; game.c:2490      POP16 RP0
.org 0x265E
    ADD16 RP0,RP1 ; game.c:2491      ADD16 RP0,RP1
.org 0x2660
    PUSH16 RP0 ; game.c:2492      PUSH16 RP0
.org 0x2662
    LDI16 RP0,0x81F4 ; game.c:2493      LDI16 RP0,c_666F756E646174696F6E
.org 0x2666
    LDXI R2,[RP3+4] ; game.c:2494      LDXI R2,[RP3+4]
.org 0x2669
    LDI R3,0x00 ; game.c:2495      LDI R3,0
.org 0x266C
    ADD16 RP0,RP1 ; game.c:2496      ADD16 RP0,RP1
.org 0x266E
    LDX R0,[RP0] ; game.c:2497      LDX R0,[RP0]
.org 0x2670
    LDI R1,0x00 ; game.c:2498      LDI R1,0
.org 0x2673
    LDI R1,0x00 ; game.c:2499      LDI R1,0
.org 0x2676
    POP16 RP1 ; game.c:2500      POP16 RP1
.org 0x2678
    STX [RP1],R0 ; game.c:2501      STX [RP1],R0
.org 0x267A
    LDXI R0,[RP3+4] ; game.c:2503      LDXI R0,[RP3+4]
.org 0x267D
    LDI R1,0x00 ; game.c:2504      LDI R1,0
.org 0x2680
    INC16 RP0 ; game.c:2505      INC16 RP0
.org 0x2682
    LDI R1,0x00 ; game.c:2506      LDI R1,0
.org 0x2685
    STXI [RP3+4],R0 ; game.c:2507      STXI [RP3+4],R0
.org 0x2688
    LDXI R0,[RP3+4] ; game.c:2509      LDXI R0,[RP3+4]
.org 0x268B
    LDI R1,0x00 ; game.c:2510      LDI R1,0
.org 0x268E
    LDI16 RP1,0x0004 ; game.c:2511      LDI16 RP1,0x0004
.org 0x2692
    CMP16 RP0,RP1 ; game.c:2512      CMP16 RP0,RP1
.org 0x2694
    BLT -83 ; game.c:2513      BLT L_277
.org 0x2696
    LDXI16 RP0,[RP3+0] ; game.c:2517      LDXI16 RP0,[RP3+0]
.org 0x2699
    PUSH16 RP0 ; game.c:2518      PUSH16 RP0
.org 0x269B
    LDXI R0,[RP3+6] ; game.c:2519      LDXI R0,[RP3+6]
.org 0x269E
    LDI R1,0x00 ; game.c:2520      LDI R1,0
.org 0x26A1
    MOV16 RP2,RP0 ; game.c:2521      MOV16 RP2,RP0
.org 0x26A3
    INC16 RP0 ; game.c:2522      INC16 RP0
.org 0x26A5
    LDI R1,0x00 ; game.c:2523      LDI R1,0
.org 0x26A8
    STXI [RP3+6],R0 ; game.c:2524      STXI [RP3+6],R0
.org 0x26AB
    MOV16 RP0,RP2 ; game.c:2525      MOV16 RP0,RP2
.org 0x26AD
    MOV16 RP1,RP0 ; game.c:2526      MOV16 RP1,RP0
.org 0x26AF
    POP16 RP0 ; game.c:2527      POP16 RP0
.org 0x26B1
    ADD16 RP0,RP1 ; game.c:2528      ADD16 RP0,RP1
.org 0x26B3
    PUSH16 RP0 ; game.c:2529      PUSH16 RP0
.org 0x26B5
    LD16 RP0,[0x81F8] ; game.c:2530      LD16 RP0,[c_6D6F766573]
.org 0x26B9
    LDI R1,0x00 ; game.c:2531      LDI R1,0
.org 0x26BC
    LDI R1,0x00 ; game.c:2532      LDI R1,0
.org 0x26BF
    POP16 RP1 ; game.c:2533      POP16 RP1
.org 0x26C1
    STX [RP1],R0 ; game.c:2534      STX [RP1],R0
.org 0x26C3
    LDXI16 RP0,[RP3+0] ; game.c:2535      LDXI16 RP0,[RP3+0]
.org 0x26C6
    PUSH16 RP0 ; game.c:2536      PUSH16 RP0
.org 0x26C8
    LDXI R0,[RP3+6] ; game.c:2537      LDXI R0,[RP3+6]
.org 0x26CB
    LDI R1,0x00 ; game.c:2538      LDI R1,0
.org 0x26CE
    MOV16 RP2,RP0 ; game.c:2539      MOV16 RP2,RP0
.org 0x26D0
    INC16 RP0 ; game.c:2540      INC16 RP0
.org 0x26D2
    LDI R1,0x00 ; game.c:2541      LDI R1,0
.org 0x26D5
    STXI [RP3+6],R0 ; game.c:2542      STXI [RP3+6],R0
.org 0x26D8
    MOV16 RP0,RP2 ; game.c:2543      MOV16 RP0,RP2
.org 0x26DA
    MOV16 RP1,RP0 ; game.c:2544      MOV16 RP1,RP0
.org 0x26DC
    POP16 RP0 ; game.c:2545      POP16 RP0
.org 0x26DE
    ADD16 RP0,RP1 ; game.c:2546      ADD16 RP0,RP1
.org 0x26E0
    PUSH16 RP0 ; game.c:2547      PUSH16 RP0
.org 0x26E2
    LD16 RP0,[0x81F8] ; game.c:2548      LD16 RP0,[c_6D6F766573]
.org 0x26E6
    MOV R0,R1 ; game.c:2549      MOV R0,R1
.org 0x26E8
    LDI R1,0x00 ; game.c:2550      LDI R1,0
.org 0x26EB
    LDI R1,0x00 ; game.c:2551      LDI R1,0
.org 0x26EE
    LDI R1,0x00 ; game.c:2552      LDI R1,0
.org 0x26F1
    POP16 RP1 ; game.c:2553      POP16 RP1
.org 0x26F3
    STX [RP1],R0 ; game.c:2554      STX [RP1],R0
.org 0x26F5
    LDXI16 RP0,[RP3+0] ; game.c:2555      LDXI16 RP0,[RP3+0]
.org 0x26F8
    PUSH16 RP0 ; game.c:2556      PUSH16 RP0
.org 0x26FA
    LDXI R0,[RP3+6] ; game.c:2557      LDXI R0,[RP3+6]
.org 0x26FD
    LDI R1,0x00 ; game.c:2558      LDI R1,0
.org 0x2700
    MOV16 RP2,RP0 ; game.c:2559      MOV16 RP2,RP0
.org 0x2702
    INC16 RP0 ; game.c:2560      INC16 RP0
.org 0x2704
    LDI R1,0x00 ; game.c:2561      LDI R1,0
.org 0x2707
    STXI [RP3+6],R0 ; game.c:2562      STXI [RP3+6],R0
.org 0x270A
    MOV16 RP0,RP2 ; game.c:2563      MOV16 RP0,RP2
.org 0x270C
    MOV16 RP1,RP0 ; game.c:2564      MOV16 RP1,RP0
.org 0x270E
    POP16 RP0 ; game.c:2565      POP16 RP0
.org 0x2710
    ADD16 RP0,RP1 ; game.c:2566      ADD16 RP0,RP1
.org 0x2712
    PUSH16 RP0 ; game.c:2567      PUSH16 RP0
.org 0x2714
    LD16 RP0,[0x81FA] ; game.c:2568      LD16 RP0,[c_73636F7265]
.org 0x2718
    LDI R1,0x00 ; game.c:2569      LDI R1,0
.org 0x271B
    LDI R1,0x00 ; game.c:2570      LDI R1,0
.org 0x271E
    POP16 RP1 ; game.c:2571      POP16 RP1
.org 0x2720
    STX [RP1],R0 ; game.c:2572      STX [RP1],R0
.org 0x2722
    LDXI16 RP0,[RP3+0] ; game.c:2573      LDXI16 RP0,[RP3+0]
.org 0x2725
    PUSH16 RP0 ; game.c:2574      PUSH16 RP0
.org 0x2727
    LDXI R0,[RP3+6] ; game.c:2575      LDXI R0,[RP3+6]
.org 0x272A
    LDI R1,0x00 ; game.c:2576      LDI R1,0
.org 0x272D
    MOV16 RP2,RP0 ; game.c:2577      MOV16 RP2,RP0
.org 0x272F
    INC16 RP0 ; game.c:2578      INC16 RP0
.org 0x2731
    LDI R1,0x00 ; game.c:2579      LDI R1,0
.org 0x2734
    STXI [RP3+6],R0 ; game.c:2580      STXI [RP3+6],R0
.org 0x2737
    MOV16 RP0,RP2 ; game.c:2581      MOV16 RP0,RP2
.org 0x2739
    MOV16 RP1,RP0 ; game.c:2582      MOV16 RP1,RP0
.org 0x273B
    POP16 RP0 ; game.c:2583      POP16 RP0
.org 0x273D
    ADD16 RP0,RP1 ; game.c:2584      ADD16 RP0,RP1
.org 0x273F
    PUSH16 RP0 ; game.c:2585      PUSH16 RP0
.org 0x2741
    LD16 RP0,[0x81FA] ; game.c:2586      LD16 RP0,[c_73636F7265]
.org 0x2745
    MOV R0,R1 ; game.c:2587      MOV R0,R1
.org 0x2747
    LDI R1,0x00 ; game.c:2588      LDI R1,0
.org 0x274A
    LDI R1,0x00 ; game.c:2589      LDI R1,0
.org 0x274D
    LDI R1,0x00 ; game.c:2590      LDI R1,0
.org 0x2750
    POP16 RP1 ; game.c:2591      POP16 RP1
.org 0x2752
    STX [RP1],R0 ; game.c:2592      STX [RP1],R0
.org 0x2754
    LDI16 RP0,0x0000 ; game.c:2593      LDI16 RP0,0x0000
.org 0x2758
    LDI R1,0x00 ; game.c:2594      LDI R1,0
.org 0x275B
    STXI [RP3+4],R0 ; game.c:2595      STXI [RP3+4],R0
.org 0x275E
    JMP 0x27F6 ; game.c:2596      JMP L_285
.org 0x2761
    LDI16 RP0,0x0000 ; game.c:2598      LDI16 RP0,0x0000
.org 0x2765
    LDI R1,0x00 ; game.c:2599      LDI R1,0
.org 0x2768
    STXI [RP3+5],R0 ; game.c:2600      STXI [RP3+5],R0
.org 0x276B
    JR +90 ; game.c:2601      JR L_290
.org 0x276D
    LDXI16 RP0,[RP3+0] ; game.c:2603      LDXI16 RP0,[RP3+0]
.org 0x2770
    PUSH16 RP0 ; game.c:2604      PUSH16 RP0
.org 0x2772
    LDXI R0,[RP3+6] ; game.c:2605      LDXI R0,[RP3+6]
.org 0x2775
    LDI R1,0x00 ; game.c:2606      LDI R1,0
.org 0x2778
    MOV16 RP2,RP0 ; game.c:2607      MOV16 RP2,RP0
.org 0x277A
    INC16 RP0 ; game.c:2608      INC16 RP0
.org 0x277C
    LDI R1,0x00 ; game.c:2609      LDI R1,0
.org 0x277F
    STXI [RP3+6],R0 ; game.c:2610      STXI [RP3+6],R0
.org 0x2782
    MOV16 RP0,RP2 ; game.c:2611      MOV16 RP0,RP2
.org 0x2784
    MOV16 RP1,RP0 ; game.c:2612      MOV16 RP1,RP0
.org 0x2786
    POP16 RP0 ; game.c:2613      POP16 RP0
.org 0x2788
    ADD16 RP0,RP1 ; game.c:2614      ADD16 RP0,RP1
.org 0x278A
    PUSH16 RP0 ; game.c:2615      PUSH16 RP0
.org 0x278C
    LDI16 RP0,0x8010 ; game.c:2616      LDI16 RP0,c_6361726473
.org 0x2790
    PUSH16 RP0 ; game.c:2617      PUSH16 RP0
.org 0x2792
    LDXI R0,[RP3+4] ; game.c:2618      LDXI R0,[RP3+4]
.org 0x2795
    LDI R1,0x00 ; game.c:2619      LDI R1,0
.org 0x2798
    LDI16 RP1,0x0034 ; game.c:2620      LDI16 RP1,0x0034
.org 0x279C
    CALL 0x2ADD ; game.c:2621      CALL __mul
.org 0x279F
    LDXI R2,[RP3+5] ; game.c:2622      LDXI R2,[RP3+5]
.org 0x27A2
    LDI R3,0x00 ; game.c:2623      LDI R3,0
.org 0x27A5
    ADD16 RP0,RP1 ; game.c:2624      ADD16 RP0,RP1
.org 0x27A7
    MOV16 RP1,RP0 ; game.c:2625      MOV16 RP1,RP0
.org 0x27A9
    POP16 RP0 ; game.c:2626      POP16 RP0
.org 0x27AB
    ADD16 RP0,RP1 ; game.c:2627      ADD16 RP0,RP1
.org 0x27AD
    LDX R0,[RP0] ; game.c:2628      LDX R0,[RP0]
.org 0x27AF
    LDI R1,0x00 ; game.c:2629      LDI R1,0
.org 0x27B2
    LDI R1,0x00 ; game.c:2630      LDI R1,0
.org 0x27B5
    POP16 RP1 ; game.c:2631      POP16 RP1
.org 0x27B7
    STX [RP1],R0 ; game.c:2632      STX [RP1],R0
.org 0x27B9
    LDXI R0,[RP3+5] ; game.c:2634      LDXI R0,[RP3+5]
.org 0x27BC
    LDI R1,0x00 ; game.c:2635      LDI R1,0
.org 0x27BF
    INC16 RP0 ; game.c:2636      INC16 RP0
.org 0x27C1
    LDI R1,0x00 ; game.c:2637      LDI R1,0
.org 0x27C4
    STXI [RP3+5],R0 ; game.c:2638      STXI [RP3+5],R0
.org 0x27C7
    LDXI R0,[RP3+5] ; game.c:2640      LDXI R0,[RP3+5]
.org 0x27CA
    LDI R1,0x00 ; game.c:2641      LDI R1,0
.org 0x27CD
    PUSH16 RP0 ; game.c:2642      PUSH16 RP0
.org 0x27CF
    LDI16 RP0,0x817C ; game.c:2643      LDI16 RP0,c_636F756E74
.org 0x27D3
    LDXI R2,[RP3+4] ; game.c:2644      LDXI R2,[RP3+4]
.org 0x27D6
    LDI R3,0x00 ; game.c:2645      LDI R3,0
.org 0x27D9
    ADD16 RP0,RP1 ; game.c:2646      ADD16 RP0,RP1
.org 0x27DB
    LDX R0,[RP0] ; game.c:2647      LDX R0,[RP0]
.org 0x27DD
    LDI R1,0x00 ; game.c:2648      LDI R1,0
.org 0x27E0
    MOV16 RP1,RP0 ; game.c:2649      MOV16 RP1,RP0
.org 0x27E2
    POP16 RP0 ; game.c:2650      POP16 RP0
.org 0x27E4
    CMP16 RP0,RP1 ; game.c:2651      CMP16 RP0,RP1
.org 0x27E6
    BLT -123 ; game.c:2652      BLT L_287
.org 0x27E8
    LDXI R0,[RP3+4] ; game.c:2657      LDXI R0,[RP3+4]
.org 0x27EB
    LDI R1,0x00 ; game.c:2658      LDI R1,0
.org 0x27EE
    INC16 RP0 ; game.c:2659      INC16 RP0
.org 0x27F0
    LDI R1,0x00 ; game.c:2660      LDI R1,0
.org 0x27F3
    STXI [RP3+4],R0 ; game.c:2661      STXI [RP3+4],R0
.org 0x27F6
    LDXI R0,[RP3+4] ; game.c:2663      LDXI R0,[RP3+4]
.org 0x27F9
    LDI R1,0x00 ; game.c:2664      LDI R1,0
.org 0x27FC
    LDI16 RP1,0x0007 ; game.c:2665      LDI16 RP1,0x0007
.org 0x2800
    CMP16 RP0,RP1 ; game.c:2666      CMP16 RP0,RP1
.org 0x2802
    BGE +3 ; game.c:2667      BGE +3
.org 0x2804
    JMP 0x2761 ; game.c:2668      JMP L_282
.org 0x2807
    LDI16 RP0,0x0000 ; game.c:2671      LDI16 RP0,0x0000
.org 0x280B
    LDI R1,0x00 ; game.c:2672      LDI R1,0
.org 0x280E
    STXI [RP3+4],R0 ; game.c:2673      STXI [RP3+4],R0
.org 0x2811
    JR +69 ; game.c:2674      JR L_295
.org 0x2813
    LDXI16 RP0,[RP3+0] ; game.c:2676      LDXI16 RP0,[RP3+0]
.org 0x2816
    PUSH16 RP0 ; game.c:2677      PUSH16 RP0
.org 0x2818
    LDXI R0,[RP3+6] ; game.c:2678      LDXI R0,[RP3+6]
.org 0x281B
    LDI R1,0x00 ; game.c:2679      LDI R1,0
.org 0x281E
    MOV16 RP2,RP0 ; game.c:2680      MOV16 RP2,RP0
.org 0x2820
    INC16 RP0 ; game.c:2681      INC16 RP0
.org 0x2822
    LDI R1,0x00 ; game.c:2682      LDI R1,0
.org 0x2825
    STXI [RP3+6],R0 ; game.c:2683      STXI [RP3+6],R0
.org 0x2828
    MOV16 RP0,RP2 ; game.c:2684      MOV16 RP0,RP2
.org 0x282A
    MOV16 RP1,RP0 ; game.c:2685      MOV16 RP1,RP0
.org 0x282C
    POP16 RP0 ; game.c:2686      POP16 RP0
.org 0x282E
    ADD16 RP0,RP1 ; game.c:2687      ADD16 RP0,RP1
.org 0x2830
    PUSH16 RP0 ; game.c:2688      PUSH16 RP0
.org 0x2832
    LDI16 RP0,0x818A ; game.c:2689      LDI16 RP0,c_73746F636B
.org 0x2836
    LDXI R2,[RP3+4] ; game.c:2690      LDXI R2,[RP3+4]
.org 0x2839
    LDI R3,0x00 ; game.c:2691      LDI R3,0
.org 0x283C
    ADD16 RP0,RP1 ; game.c:2692      ADD16 RP0,RP1
.org 0x283E
    LDX R0,[RP0] ; game.c:2693      LDX R0,[RP0]
.org 0x2840
    LDI R1,0x00 ; game.c:2694      LDI R1,0
.org 0x2843
    LDI R1,0x00 ; game.c:2695      LDI R1,0
.org 0x2846
    POP16 RP1 ; game.c:2696      POP16 RP1
.org 0x2848
    STX [RP1],R0 ; game.c:2697      STX [RP1],R0
.org 0x284A
    LDXI R0,[RP3+4] ; game.c:2699      LDXI R0,[RP3+4]
.org 0x284D
    LDI R1,0x00 ; game.c:2700      LDI R1,0
.org 0x2850
    INC16 RP0 ; game.c:2701      INC16 RP0
.org 0x2852
    LDI R1,0x00 ; game.c:2702      LDI R1,0
.org 0x2855
    STXI [RP3+4],R0 ; game.c:2703      STXI [RP3+4],R0
.org 0x2858
    LDXI R0,[RP3+4] ; game.c:2705      LDXI R0,[RP3+4]
.org 0x285B
    LDI R1,0x00 ; game.c:2706      LDI R1,0
.org 0x285E
    LD R2,[0x81F2] ; game.c:2707      LD R2,[c_6E73]
.org 0x2862
    LDI R3,0x00 ; game.c:2708      LDI R3,0
.org 0x2865
    CMP16 RP0,RP1 ; game.c:2709      CMP16 RP0,RP1
.org 0x2867
    BLT -86 ; game.c:2710      BLT L_292
.org 0x2869
    LDI16 RP0,0x0000 ; game.c:2714      LDI16 RP0,0x0000
.org 0x286D
    LDI R1,0x00 ; game.c:2715      LDI R1,0
.org 0x2870
    STXI [RP3+4],R0 ; game.c:2716      STXI [RP3+4],R0
.org 0x2873
    JR +69 ; game.c:2717      JR L_300
.org 0x2875
    LDXI16 RP0,[RP3+0] ; game.c:2719      LDXI16 RP0,[RP3+0]
.org 0x2878
    PUSH16 RP0 ; game.c:2720      PUSH16 RP0
.org 0x287A
    LDXI R0,[RP3+6] ; game.c:2721      LDXI R0,[RP3+6]
.org 0x287D
    LDI R1,0x00 ; game.c:2722      LDI R1,0
.org 0x2880
    MOV16 RP2,RP0 ; game.c:2723      MOV16 RP2,RP0
.org 0x2882
    INC16 RP0 ; game.c:2724      INC16 RP0
.org 0x2884
    LDI R1,0x00 ; game.c:2725      LDI R1,0
.org 0x2887
    STXI [RP3+6],R0 ; game.c:2726      STXI [RP3+6],R0
.org 0x288A
    MOV16 RP0,RP2 ; game.c:2727      MOV16 RP0,RP2
.org 0x288C
    MOV16 RP1,RP0 ; game.c:2728      MOV16 RP1,RP0
.org 0x288E
    POP16 RP0 ; game.c:2729      POP16 RP0
.org 0x2890
    ADD16 RP0,RP1 ; game.c:2730      ADD16 RP0,RP1
.org 0x2892
    PUSH16 RP0 ; game.c:2731      PUSH16 RP0
.org 0x2894
    LDI16 RP0,0x81BE ; game.c:2732      LDI16 RP0,c_7761737465
.org 0x2898
    LDXI R2,[RP3+4] ; game.c:2733      LDXI R2,[RP3+4]
.org 0x289B
    LDI R3,0x00 ; game.c:2734      LDI R3,0
.org 0x289E
    ADD16 RP0,RP1 ; game.c:2735      ADD16 RP0,RP1
.org 0x28A0
    LDX R0,[RP0] ; game.c:2736      LDX R0,[RP0]
.org 0x28A2
    LDI R1,0x00 ; game.c:2737      LDI R1,0
.org 0x28A5
    LDI R1,0x00 ; game.c:2738      LDI R1,0
.org 0x28A8
    POP16 RP1 ; game.c:2739      POP16 RP1
.org 0x28AA
    STX [RP1],R0 ; game.c:2740      STX [RP1],R0
.org 0x28AC
    LDXI R0,[RP3+4] ; game.c:2742      LDXI R0,[RP3+4]
.org 0x28AF
    LDI R1,0x00 ; game.c:2743      LDI R1,0
.org 0x28B2
    INC16 RP0 ; game.c:2744      INC16 RP0
.org 0x28B4
    LDI R1,0x00 ; game.c:2745      LDI R1,0
.org 0x28B7
    STXI [RP3+4],R0 ; game.c:2746      STXI [RP3+4],R0
.org 0x28BA
    LDXI R0,[RP3+4] ; game.c:2748      LDXI R0,[RP3+4]
.org 0x28BD
    LDI R1,0x00 ; game.c:2749      LDI R1,0
.org 0x28C0
    LD R2,[0x81F3] ; game.c:2750      LD R2,[c_6E77]
.org 0x28C4
    LDI R3,0x00 ; game.c:2751      LDI R3,0
.org 0x28C7
    CMP16 RP0,RP1 ; game.c:2752      CMP16 RP0,RP1
.org 0x28C9
    BLT -86 ; game.c:2753      BLT L_297
.org 0x28CB
    LDXI16 RP0,[RP3+2] ; game.c:2757      LDXI16 RP0,[RP3+2]
.org 0x28CE
    PUSH16 RP0 ; game.c:2758      PUSH16 RP0
.org 0x28D0
    CALL 0x0F8E ; game.c:2759      CALL c_61686E385F62616E6B5F73656C656374
.org 0x28D3
    ADJSP +2 ; game.c:2760      ADJSP +2
.org 0x28D5
    LD R0,[0x81FE] ; game.c:2761      LD R0,[g_head_494]
.org 0x28D9
    LDI R1,0x00 ; game.c:2762      LDI R1,0
.org 0x28DC
    INC16 RP0 ; game.c:2763      INC16 RP0
.org 0x28DE
    ANDI R0,0x7F ; game.c:2764      ANDI R0,127
.org 0x28E1
    LDI R1,0x00 ; game.c:2765      LDI R1,0
.org 0x28E4
    LDI R1,0x00 ; game.c:2766      LDI R1,0
.org 0x28E7
    ST [0x81FE],R0 ; game.c:2767      ST [g_head_494+0],R0
.org 0x28EB
    LD R0,[0x81FF] ; game.c:2768      LD R0,[g_depth_495]
.org 0x28EF
    LDI R1,0x00 ; game.c:2769      LDI R1,0
.org 0x28F2
    LDI16 RP1,0x0080 ; game.c:2770      LDI16 RP1,0x0080
.org 0x28F6
    CMP16 RP0,RP1 ; game.c:2771      CMP16 RP0,RP1
.org 0x28F8
    BGE +16 ; game.c:2772      BGE L_301
.org 0x28FA
    LD R0,[0x81FF] ; game.c:2774      LD R0,[g_depth_495]
.org 0x28FE
    LDI R1,0x00 ; game.c:2775      LDI R1,0
.org 0x2901
    INC16 RP0 ; game.c:2776      INC16 RP0
.org 0x2903
    LDI R1,0x00 ; game.c:2777      LDI R1,0
.org 0x2906
    ST [0x81FF],R0 ; game.c:2778      ST [g_depth_495+0],R0
.org 0x290A
    LDI16 RP0,0x0000 ; game.c:2781      LDI16 RP0,0
.org 0x290E
    LDI16 RP1,0x000A ; game.c:2783      LDI16 RP1,10
.org 0x2912
    ADD16 RP3,RP1 ; game.c:2784      ADD16 RP3,RP1
.org 0x2914
    RET ; game.c:2785      RET
.org 0x2915
    LDI16 RP1,0x0008 ; game.c:2789      LDI16 RP1,8
.org 0x2919
    SUB16 RP3,RP1 ; game.c:2790      SUB16 RP3,RP1
.org 0x291B
    LDI16 RP1,0xA000 ; game.c:2791      LDI16 RP1,0xA000
.org 0x291F
    CMP16 RP3,RP1 ; game.c:2792      CMP16 RP3,RP1
.org 0x2921
    BHS +3 ; game.c:2793      BHS +3
.org 0x2923
    JMP 0x2ADA ; game.c:2794      JMP __frame_fault
.org 0x2926
    LDS16 RP0,[SP+2] ; game.c:2795      LDS16 RP0,[SP+2]
.org 0x2929
    STXI [RP3+0],R0 ; game.c:2796      STXI [RP3+0],R0
.org 0x292C
    LD16 RP0,[0x81FA] ; game.c:2798      LD16 RP0,[c_73636F7265]
.org 0x2930
    PUSH16 RP0 ; game.c:2799      PUSH16 RP0
.org 0x2932
    LDI16 RP0,0xFFFF ; game.c:2800      LDI16 RP0,0xFFFF
.org 0x2936
    LDXI R2,[RP3+0] ; game.c:2801      LDXI R2,[RP3+0]
.org 0x2939
    LDI R3,0x00 ; game.c:2802      LDI R3,0
.org 0x293C
    SUB16 RP0,RP1 ; game.c:2803      SUB16 RP0,RP1
.org 0x293E
    MOV16 RP1,RP0 ; game.c:2804      MOV16 RP1,RP0
.org 0x2940
    POP16 RP0 ; game.c:2805      POP16 RP0
.org 0x2942
    CMP16 RP0,RP1 ; game.c:2806      CMP16 RP0,RP1
.org 0x2944
    BHI +16 ; game.c:2807      BHI L_306
.org 0x2946
    LD16 RP0,[0x81FA] ; game.c:2809      LD16 RP0,[c_73636F7265]
.org 0x294A
    LDXI R2,[RP3+0] ; game.c:2810      LDXI R2,[RP3+0]
.org 0x294D
    LDI R3,0x00 ; game.c:2811      LDI R3,0
.org 0x2950
    ADD16 RP0,RP1 ; game.c:2812      ADD16 RP0,RP1
.org 0x2952
    ST16 [0x81FA],RP0 ; game.c:2813      ST16 [c_73636F7265+0],RP0
.org 0x2956
    LDI16 RP0,0x0000 ; game.c:2816      LDI16 RP0,0
.org 0x295A
    LDI16 RP1,0x0008 ; game.c:2818      LDI16 RP1,8
.org 0x295E
    ADD16 RP3,RP1 ; game.c:2819      ADD16 RP3,RP1
.org 0x2960
    RET ; game.c:2820      RET
.org 0x2961
    LDI16 RP1,0x0008 ; game.c:2824      LDI16 RP1,8
.org 0x2965
    SUB16 RP3,RP1 ; game.c:2825      SUB16 RP3,RP1
.org 0x2967
    LDI16 RP1,0xA000 ; game.c:2826      LDI16 RP1,0xA000
.org 0x296B
    CMP16 RP3,RP1 ; game.c:2827      CMP16 RP3,RP1
.org 0x296D
    BHS +3 ; game.c:2828      BHS +3
.org 0x296F
    JMP 0x2ADA ; game.c:2829      JMP __frame_fault
.org 0x2972
    LDS16 RP0,[SP+2] ; game.c:2830      LDS16 RP0,[SP+2]
.org 0x2975
    STXI [RP3+0],R0 ; game.c:2831      STXI [RP3+0],R0
.org 0x2978
    LD16 RP0,[0x81FA] ; game.c:2833      LD16 RP0,[c_73636F7265]
.org 0x297C
    LDXI R2,[RP3+0] ; game.c:2834      LDXI R2,[RP3+0]
.org 0x297F
    LDI R3,0x00 ; game.c:2835      LDI R3,0
.org 0x2982
    CMP16 RP0,RP1 ; game.c:2836      CMP16 RP0,RP1
.org 0x2984
    BLO +18 ; game.c:2837      BLO L_311
.org 0x2986
    LD16 RP0,[0x81FA] ; game.c:2839      LD16 RP0,[c_73636F7265]
.org 0x298A
    LDXI R2,[RP3+0] ; game.c:2840      LDXI R2,[RP3+0]
.org 0x298D
    LDI R3,0x00 ; game.c:2841      LDI R3,0
.org 0x2990
    SUB16 RP0,RP1 ; game.c:2842      SUB16 RP0,RP1
.org 0x2992
    ST16 [0x81FA],RP0 ; game.c:2843      ST16 [c_73636F7265+0],RP0
.org 0x2996
    JR +8 ; game.c:2844      JR L_312
.org 0x2998
    LDI16 RP0,0x0000 ; game.c:2846      LDI16 RP0,0x0000
.org 0x299C
    ST16 [0x81FA],RP0 ; game.c:2847      ST16 [c_73636F7265+0],RP0
.org 0x29A0
    LDI16 RP0,0x0000 ; game.c:2850      LDI16 RP0,0
.org 0x29A4
    LDI16 RP1,0x0008 ; game.c:2852      LDI16 RP1,8
.org 0x29A8
    ADD16 RP3,RP1 ; game.c:2853      ADD16 RP3,RP1
.org 0x29AA
    RET ; game.c:2854      RET
.org 0x29AB
    LDI16 RP1,0x0008 ; game.c:2858      LDI16 RP1,8
.org 0x29AF
    SUB16 RP3,RP1 ; game.c:2859      SUB16 RP3,RP1
.org 0x29B1
    LDI16 RP1,0xA000 ; game.c:2860      LDI16 RP1,0xA000
.org 0x29B5
    CMP16 RP3,RP1 ; game.c:2861      CMP16 RP3,RP1
.org 0x29B7
    BHS +3 ; game.c:2862      BHS +3
.org 0x29B9
    JMP 0x2ADA ; game.c:2863      JMP __frame_fault
.org 0x29BC
    LD16 RP0,[0x8234] ; game.c:2865      LD16 RP0,[g_rng_548]
.org 0x29C0
    PUSH16 RP0 ; game.c:2866      PUSH16 RP0
.org 0x29C2
    LD16 RP0,[0x8234] ; game.c:2867      LD16 RP0,[g_rng_548]
.org 0x29C6
    SHL R0 ; game.c:2868      SHL R0
.org 0x29C8
    RCL R1 ; game.c:2869      RCL R1
.org 0x29CA
    SHL R0 ; game.c:2870      SHL R0
.org 0x29CC
    RCL R1 ; game.c:2871      RCL R1
.org 0x29CE
    SHL R0 ; game.c:2872      SHL R0
.org 0x29D0
    RCL R1 ; game.c:2873      RCL R1
.org 0x29D2
    SHL R0 ; game.c:2874      SHL R0
.org 0x29D4
    RCL R1 ; game.c:2875      RCL R1
.org 0x29D6
    SHL R0 ; game.c:2876      SHL R0
.org 0x29D8
    RCL R1 ; game.c:2877      RCL R1
.org 0x29DA
    SHL R0 ; game.c:2878      SHL R0
.org 0x29DC
    RCL R1 ; game.c:2879      RCL R1
.org 0x29DE
    SHL R0 ; game.c:2880      SHL R0
.org 0x29E0
    RCL R1 ; game.c:2881      RCL R1
.org 0x29E2
    MOV16 RP1,RP0 ; game.c:2882      MOV16 RP1,RP0
.org 0x29E4
    POP16 RP0 ; game.c:2883      POP16 RP0
.org 0x29E6
    XOR R0,R2 ; game.c:2884      XOR R0,R2
.org 0x29E8
    XOR R1,R3 ; game.c:2885      XOR R1,R3
.org 0x29EA
    ST16 [0x8234],RP0 ; game.c:2886      ST16 [g_rng_548+0],RP0
.org 0x29EE
    LD16 RP0,[0x8234] ; game.c:2887      LD16 RP0,[g_rng_548]
.org 0x29F2
    PUSH16 RP0 ; game.c:2888      PUSH16 RP0
.org 0x29F4
    LD16 RP0,[0x8234] ; game.c:2889      LD16 RP0,[g_rng_548]
.org 0x29F8
    MOV R0,R1 ; game.c:2890      MOV R0,R1
.org 0x29FA
    LDI R1,0x00 ; game.c:2891      LDI R1,0
.org 0x29FD
    SHR R1 ; game.c:2892      SHR R1
.org 0x29FF
    RCR R0 ; game.c:2893      RCR R0
.org 0x2A01
    MOV16 RP1,RP0 ; game.c:2894      MOV16 RP1,RP0
.org 0x2A03
    POP16 RP0 ; game.c:2895      POP16 RP0
.org 0x2A05
    XOR R0,R2 ; game.c:2896      XOR R0,R2
.org 0x2A07
    XOR R1,R3 ; game.c:2897      XOR R1,R3
.org 0x2A09
    ST16 [0x8234],RP0 ; game.c:2898      ST16 [g_rng_548+0],RP0
.org 0x2A0D
    LD16 RP0,[0x8234] ; game.c:2899      LD16 RP0,[g_rng_548]
.org 0x2A11
    PUSH16 RP0 ; game.c:2900      PUSH16 RP0
.org 0x2A13
    LD16 RP0,[0x8234] ; game.c:2901      LD16 RP0,[g_rng_548]
.org 0x2A17
    MOV R1,R0 ; game.c:2902      MOV R1,R0
.org 0x2A19
    LDI R0,0x00 ; game.c:2903      LDI R0,0
.org 0x2A1C
    MOV16 RP1,RP0 ; game.c:2904      MOV16 RP1,RP0
.org 0x2A1E
    POP16 RP0 ; game.c:2905      POP16 RP0
.org 0x2A20
    XOR R0,R2 ; game.c:2906      XOR R0,R2
.org 0x2A22
    XOR R1,R3 ; game.c:2907      XOR R1,R3
.org 0x2A24
    ST16 [0x8234],RP0 ; game.c:2908      ST16 [g_rng_548+0],RP0
.org 0x2A28
    LD16 RP0,[0x8234] ; game.c:2909      LD16 RP0,[g_rng_548]
.org 0x2A2C
    JR +4 ; game.c:2910      JR L_313
.org 0x2A2E
    LDI16 RP0,0x0000 ; game.c:2912      LDI16 RP0,0
.org 0x2A32
    LDI16 RP1,0x0008 ; game.c:2914      LDI16 RP1,8
.org 0x2A36
    ADD16 RP3,RP1 ; game.c:2915      ADD16 RP3,RP1
.org 0x2A38
    RET ; game.c:2916      RET
.org 0x2A39
    LDI16 RP1,0x0008 ; game.c:2920      LDI16 RP1,8
.org 0x2A3D
    SUB16 RP3,RP1 ; game.c:2921      SUB16 RP3,RP1
.org 0x2A3F
    LDI16 RP1,0xA000 ; game.c:2922      LDI16 RP1,0xA000
.org 0x2A43
    CMP16 RP3,RP1 ; game.c:2923      CMP16 RP3,RP1
.org 0x2A45
    BHS +3 ; game.c:2924      BHS +3
.org 0x2A47
    JMP 0x2ADA ; game.c:2925      JMP __frame_fault
.org 0x2A4A
    LDS16 RP0,[SP+2] ; game.c:2926      LDS16 RP0,[SP+2]
.org 0x2A4D
    STXI [RP3+0],R0 ; game.c:2927      STXI [RP3+0],R0
.org 0x2A50
    LDXI R0,[RP3+0] ; game.c:2929      LDXI R0,[RP3+0]
.org 0x2A53
    LDI R1,0x00 ; game.c:2930      LDI R1,0
.org 0x2A56
    LDI16 RP1,0x000D ; game.c:2931      LDI16 RP1,0x000D
.org 0x2A5A
    CALL 0x2AF6 ; game.c:2932      CALL __sdiv
.org 0x2A5D
    MOV16 RP0,RP2 ; game.c:2933      MOV16 RP0,RP2
.org 0x2A5F
    LDI R1,0x00 ; game.c:2934      LDI R1,0
.org 0x2A62
    JR +4 ; game.c:2935      JR L_316
.org 0x2A64
    LDI16 RP0,0x0000 ; game.c:2937      LDI16 RP0,0
.org 0x2A68
    LDI16 RP1,0x0008 ; game.c:2939      LDI16 RP1,8
.org 0x2A6C
    ADD16 RP3,RP1 ; game.c:2940      ADD16 RP3,RP1
.org 0x2A6E
    RET ; game.c:2941      RET
.org 0x2A6F
    LDI16 RP1,0x0008 ; game.c:2945      LDI16 RP1,8
.org 0x2A73
    SUB16 RP3,RP1 ; game.c:2946      SUB16 RP3,RP1
.org 0x2A75
    LDI16 RP1,0xA000 ; game.c:2947      LDI16 RP1,0xA000
.org 0x2A79
    CMP16 RP3,RP1 ; game.c:2948      CMP16 RP3,RP1
.org 0x2A7B
    BLO +93 ; game.c:2949      BLO __frame_fault
.org 0x2A7D
    LDS16 RP0,[SP+2] ; game.c:2951      LDS16 RP0,[SP+2]
.org 0x2A80
    STXI [RP3+0],R0 ; game.c:2952      STXI [RP3+0],R0
.org 0x2A83
    LDXI R0,[RP3+0] ; game.c:2954      LDXI R0,[RP3+0]
.org 0x2A86
    LDI R1,0x00 ; game.c:2955      LDI R1,0
.org 0x2A89
    LDI16 RP1,0x000D ; game.c:2956      LDI16 RP1,0x000D
.org 0x2A8D
    CALL 0x2AF6 ; game.c:2957      CALL __sdiv
.org 0x2A90
    LDI R1,0x00 ; game.c:2958      LDI R1,0
.org 0x2A93
    JR +4 ; game.c:2959      JR L_319
.org 0x2A95
    LDI16 RP0,0x0000 ; game.c:2961      LDI16 RP0,0
.org 0x2A99
    LDI16 RP1,0x0008 ; game.c:2963      LDI16 RP1,8
.org 0x2A9D
    ADD16 RP3,RP1 ; game.c:2964      ADD16 RP3,RP1
.org 0x2A9F
    RET ; game.c:2965      RET
.org 0x2AA0
    LDI16 RP1,0x0008 ; game.c:2969      LDI16 RP1,8
.org 0x2AA4
    SUB16 RP3,RP1 ; game.c:2970      SUB16 RP3,RP1
.org 0x2AA6
    LDI16 RP1,0xA000 ; game.c:2971      LDI16 RP1,0xA000
.org 0x2AAA
    CMP16 RP3,RP1 ; game.c:2972      CMP16 RP3,RP1
.org 0x2AAC
    BLO +44 ; game.c:2973      BLO __frame_fault
.org 0x2AAE
    LDS16 RP0,[SP+2] ; game.c:2975      LDS16 RP0,[SP+2]
.org 0x2AB1
    STXI [RP3+0],R0 ; game.c:2976      STXI [RP3+0],R0
.org 0x2AB4
    LDXI R0,[RP3+0] ; game.c:2978      LDXI R0,[RP3+0]
.org 0x2AB7
    LDI R1,0x00 ; game.c:2979      LDI R1,0
.org 0x2ABA
    LDI R1,0x00 ; game.c:2980      LDI R1,0
.org 0x2ABD
    PUSH16 RP0 ; game.c:2981      PUSH16 RP0
.org 0x2ABF
    CALL 0x2A6F ; game.c:2982      CALL fn_suit_49
.org 0x2AC2
    ADJSP +2 ; game.c:2983      ADJSP +2
.org 0x2AC4
    ANDI R0,0x01 ; game.c:2984      ANDI R0,1
.org 0x2AC7
    LDI R1,0x00 ; game.c:2985      LDI R1,0
.org 0x2ACA
    LDI R1,0x00 ; game.c:2986      LDI R1,0
.org 0x2ACD
    JR +4 ; game.c:2987      JR L_322
.org 0x2ACF
    LDI16 RP0,0x0000 ; game.c:2989      LDI16 RP0,0
.org 0x2AD3
    LDI16 RP1,0x0008 ; game.c:2991      LDI16 RP1,8
.org 0x2AD7
    ADD16 RP3,RP1 ; game.c:2992      ADD16 RP3,RP1
.org 0x2AD9
    RET ; game.c:2993      RET
.org 0x2ADA
    HALT ; game.c:2995      HALT
.org 0x2ADB
    JR -3 ; game.c:2996      JR __frame_fault
.org 0x2ADD
    LDI16 RP2,0x0000 ; game.c:2999      LDI16 RP2,0
.org 0x2AE1
    SHR R3 ; game.c:3001      SHR R3
.org 0x2AE3
    RCR R2 ; game.c:3002      RCR R2
.org 0x2AE5
    BCC +2 ; game.c:3003      BCC __mul_next
.org 0x2AE7
    ADD16 RP2,RP0 ; game.c:3004      ADD16 RP2,RP0
.org 0x2AE9
    ADD16 RP0,RP0 ; game.c:3006      ADD16 RP0,RP0
.org 0x2AEB
    TEST R3,R3 ; game.c:3007      TEST R3,R3
.org 0x2AED
    BNE -14 ; game.c:3008      BNE __mul_loop
.org 0x2AEF
    TEST R2,R2 ; game.c:3009      TEST R2,R2
.org 0x2AF1
    BNE -18 ; game.c:3010      BNE __mul_loop
.org 0x2AF3
    MOV16 RP0,RP2 ; game.c:3011      MOV16 RP0,RP2
.org 0x2AF5
    RET ; game.c:3012      RET
.org 0x2AF6
    PUSH16 RP3 ; game.c:3017      PUSH16 RP3
.org 0x2AF8
    LDI R7,0x00 ; game.c:3018      LDI R7,0
.org 0x2AFB
    TEST R1,R1 ; game.c:3019      TEST R1,R1
.org 0x2AFD
    BPL +9 ; game.c:3020      BPL __div_rhs
.org 0x2AFF
    NOT R0 ; game.c:3021      NOT R0
.org 0x2B01
    NOT R1 ; game.c:3022      NOT R1
.org 0x2B03
    INC16 RP0 ; game.c:3023      INC16 RP0
.org 0x2B05
    LDI R7,0x03 ; game.c:3024      LDI R7,3
.org 0x2B08
    TEST R3,R3 ; game.c:3026      TEST R3,R3
.org 0x2B0A
    BPL +16 ; game.c:3027      BPL __div_run
.org 0x2B0C
    NOT R2 ; game.c:3028      NOT R2
.org 0x2B0E
    NOT R3 ; game.c:3029      NOT R3
.org 0x2B10
    INC16 RP1 ; game.c:3030      INC16 RP1
.org 0x2B12
    XORI R7,0x01 ; game.c:3031      XORI R7,1
.org 0x2B15
    JR +5 ; game.c:3032      JR __div_run
.org 0x2B17
    PUSH16 RP3 ; game.c:3034      PUSH16 RP3
.org 0x2B19
    LDI R7,0x00 ; game.c:3035      LDI R7,0
.org 0x2B1C
    MOV R6,R2 ; game.c:3037      MOV R6,R2
.org 0x2B1E
    OR R6,R3 ; game.c:3038      OR R6,R3
.org 0x2B20
    BEQ +46 ; game.c:3039      BEQ __div_zero
.org 0x2B22
    LDI R6,0x10 ; game.c:3040      LDI R6,16
.org 0x2B25
    LDI16 RP2,0x0000 ; game.c:3041      LDI16 RP2,0
.org 0x2B29
    ADD16 RP0,RP0 ; game.c:3043      ADD16 RP0,RP0
.org 0x2B2B
    ADC16 RP2,RP2 ; game.c:3044      ADC16 RP2,RP2
.org 0x2B2D
    CMP16 RP2,RP1 ; game.c:3045      CMP16 RP2,RP1
.org 0x2B2F
    BLO +4 ; game.c:3046      BLO __div_next
.org 0x2B31
    SUB16 RP2,RP1 ; game.c:3047      SUB16 RP2,RP1
.org 0x2B33
    INC16 RP0 ; game.c:3048      INC16 RP0
.org 0x2B35
    DEC R6 ; game.c:3050      DEC R6
.org 0x2B37
    BNE -16 ; game.c:3051      BNE __div_loop
.org 0x2B39
    SHR R7 ; game.c:3052      SHR R7
.org 0x2B3B
    BCC +6 ; game.c:3053      BCC __div_sign_r
.org 0x2B3D
    NOT R0 ; game.c:3054      NOT R0
.org 0x2B3F
    NOT R1 ; game.c:3055      NOT R1
.org 0x2B41
    INC16 RP0 ; game.c:3056      INC16 RP0
.org 0x2B43
    SHR R7 ; game.c:3058      SHR R7
.org 0x2B45
    BCC +6 ; game.c:3059      BCC __div_done
.org 0x2B47
    NOT R4 ; game.c:3060      NOT R4
.org 0x2B49
    NOT R5 ; game.c:3061      NOT R5
.org 0x2B4B
    INC16 RP2 ; game.c:3062      INC16 RP2
.org 0x2B4D
    POP16 RP3 ; game.c:3064      POP16 RP3
.org 0x2B4F
    RET ; game.c:3065      RET
.org 0x2B50
    HALT ; game.c:3067      HALT
.org 0x2B51
    JR -3 ; game.c:3068      JR __div_zero
.org 0x2B53
    LDI16 RP0,0x8236 ; graphics.c:24      LDI16 RP0,g_art_0
.org 0x2B57
    LDI16 RP1,0x3889 ; graphics.c:25      LDI16 RP1,init_0
.org 0x2B5B
    LDI16 RP2,0x0500 ; graphics.c:26      LDI16 RP2,1280
.org 0x2B5F
    PUSH16 RP3 ; graphics.c:27      PUSH16 RP3
.org 0x2B61
    LDX R6,[RP1] ; graphics.c:29      LDX R6,[RP1]
.org 0x2B63
    STX [RP0],R6 ; graphics.c:30      STX [RP0],R6
.org 0x2B65
    INC16 RP0 ; graphics.c:31      INC16 RP0
.org 0x2B67
    INC16 RP1 ; graphics.c:32      INC16 RP1
.org 0x2B69
    DEC16 RP2 ; graphics.c:33      DEC16 RP2
.org 0x2B6B
    BNE -12 ; graphics.c:34      BNE L_1
.org 0x2B6D
    POP16 RP3 ; graphics.c:35      POP16 RP3
.org 0x2B6F
    LDI16 RP0,0x0001 ; graphics.c:37      LDI16 RP0,0x0001
.org 0x2B73
    LDI R1,0x00 ; graphics.c:38      LDI R1,0
.org 0x2B76
    ST [0x99F6],R0 ; graphics.c:39      ST [g_first_frame_6080+0],R0
.org 0x2B7A
    RET ; graphics.c:40      RET
.org 0x2B7B
    LDI16 RP1,0x000C ; graphics.c:44      LDI16 RP1,12
.org 0x2B7F
    SUB16 RP3,RP1 ; graphics.c:45      SUB16 RP3,RP1
.org 0x2B81
    LDI16 RP1,0xA000 ; graphics.c:46      LDI16 RP1,0xA000
.org 0x2B85
    CMP16 RP3,RP1 ; graphics.c:47      CMP16 RP3,RP1
.org 0x2B87
    BHS +3 ; graphics.c:48      BHS +3
.org 0x2B89
    JMP 0x386D ; graphics.c:49      JMP __frame_fault
.org 0x2B8C
    LDI16 RP0,0x0000 ; graphics.c:54      LDI16 RP0,0x0000
.org 0x2B90
    LDI R1,0x00 ; graphics.c:55      LDI R1,0
.org 0x2B93
    PUSH16 RP0 ; graphics.c:56      PUSH16 RP0
.org 0x2B95
    LDI16 RP0,0x0000 ; graphics.c:57      LDI16 RP0,0x0000
.org 0x2B99
    LDI R1,0x00 ; graphics.c:58      LDI R1,0
.org 0x2B9C
    PUSH16 RP0 ; graphics.c:59      PUSH16 RP0
.org 0x2B9E
    LDI16 RP0,0x0052 ; graphics.c:60      LDI16 RP0,0x0052
.org 0x2BA2
    PUSH16 RP0 ; graphics.c:61      PUSH16 RP0
.org 0x2BA4
    CALL 0x36FC ; graphics.c:62      CALL fn_color_44
.org 0x2BA7
    ADJSP +6 ; graphics.c:63      ADJSP +6
.org 0x2BA9
    LDI16 RP0,0x0000 ; graphics.c:64      LDI16 RP0,0x0000
.org 0x2BAD
    LDI R1,0x00 ; graphics.c:65      LDI R1,0
.org 0x2BB0
    PUSH16 RP0 ; graphics.c:66      PUSH16 RP0
.org 0x2BB2
    LDI16 RP0,0x0001 ; graphics.c:67      LDI16 RP0,0x0001
.org 0x2BB6
    LDI R1,0x00 ; graphics.c:68      LDI R1,0
.org 0x2BB9
    PUSH16 RP0 ; graphics.c:69      PUSH16 RP0
.org 0x2BBB
    LDI16 RP0,0x0FFF ; graphics.c:70      LDI16 RP0,0x0FFF
.org 0x2BBF
    PUSH16 RP0 ; graphics.c:71      PUSH16 RP0
.org 0x2BC1
    CALL 0x36FC ; graphics.c:72      CALL fn_color_44
.org 0x2BC4
    ADJSP +6 ; graphics.c:73      ADJSP +6
.org 0x2BC6
    LDI16 RP0,0x0001 ; graphics.c:74      LDI16 RP0,0x0001
.org 0x2BCA
    LDI R1,0x00 ; graphics.c:75      LDI R1,0
.org 0x2BCD
    STXI [RP3+2],R0 ; graphics.c:76      STXI [RP3+2],R0
.org 0x2BD0
    JMP 0x2D7F ; graphics.c:77      JMP L_11
.org 0x2BD3
    LDXI R0,[RP3+2] ; graphics.c:79      LDXI R0,[RP3+2]
.org 0x2BD6
    LDI R1,0x00 ; graphics.c:80      LDI R1,0
.org 0x2BD9
    LDI R1,0x00 ; graphics.c:81      LDI R1,0
.org 0x2BDC
    PUSH16 RP0 ; graphics.c:82      PUSH16 RP0
.org 0x2BDE
    LDI16 RP0,0x0000 ; graphics.c:83      LDI16 RP0,0x0000
.org 0x2BE2
    LDI R1,0x00 ; graphics.c:84      LDI R1,0
.org 0x2BE5
    PUSH16 RP0 ; graphics.c:85      PUSH16 RP0
.org 0x2BE7
    LDI16 RP0,0x0052 ; graphics.c:86      LDI16 RP0,0x0052
.org 0x2BEB
    PUSH16 RP0 ; graphics.c:87      PUSH16 RP0
.org 0x2BED
    CALL 0x36FC ; graphics.c:88      CALL fn_color_44
.org 0x2BF0
    ADJSP +6 ; graphics.c:89      ADJSP +6
.org 0x2BF2
    LDXI R0,[RP3+2] ; graphics.c:90      LDXI R0,[RP3+2]
.org 0x2BF5
    LDI R1,0x00 ; graphics.c:91      LDI R1,0
.org 0x2BF8
    LDI R1,0x00 ; graphics.c:92      LDI R1,0
.org 0x2BFB
    PUSH16 RP0 ; graphics.c:93      PUSH16 RP0
.org 0x2BFD
    LDI16 RP0,0x0001 ; graphics.c:94      LDI16 RP0,0x0001
.org 0x2C01
    LDI R1,0x00 ; graphics.c:95      LDI R1,0
.org 0x2C04
    PUSH16 RP0 ; graphics.c:96      PUSH16 RP0
.org 0x2C06
    LDXI R0,[RP3+2] ; graphics.c:97      LDXI R0,[RP3+2]
.org 0x2C09
    LDI R1,0x00 ; graphics.c:98      LDI R1,0
.org 0x2C0C
    LDI16 RP1,0x0005 ; graphics.c:99      LDI16 RP1,0x0005
.org 0x2C10
    CMP16 RP0,RP1 ; graphics.c:100      CMP16 RP0,RP1
.org 0x2C12
    BEQ +34 ; graphics.c:101      BEQ L_15
.org 0x2C14
    LDXI R0,[RP3+2] ; graphics.c:103      LDXI R0,[RP3+2]
.org 0x2C17
    LDI R1,0x00 ; graphics.c:104      LDI R1,0
.org 0x2C1A
    LDI16 RP1,0x0006 ; graphics.c:105      LDI16 RP1,0x0006
.org 0x2C1E
    CMP16 RP0,RP1 ; graphics.c:106      CMP16 RP0,RP1
.org 0x2C20
    LDI16 RP0,0x0001 ; graphics.c:107      LDI16 RP0,1
.org 0x2C24
    BEQ +4 ; graphics.c:108      BEQ +4
.org 0x2C26
    LDI16 RP0,0x0000 ; graphics.c:109      LDI16 RP0,0
.org 0x2C2A
    OR R0,R1 ; graphics.c:110      OR R0,R1
.org 0x2C2C
    LDI16 RP0,0x0000 ; graphics.c:111      LDI16 RP0,0
.org 0x2C30
    BEQ +2 ; graphics.c:112      BEQ +2
.org 0x2C32
    INC16 RP0 ; graphics.c:113      INC16 RP0
.org 0x2C34
    JR +4 ; graphics.c:114      JR L_16
.org 0x2C36
    LDI16 RP0,0x0001 ; graphics.c:116      LDI16 RP0,1
.org 0x2C3A
    OR R0,R1 ; graphics.c:118      OR R0,R1
.org 0x2C3C
    BEQ +6 ; graphics.c:119      BEQ L_13
.org 0x2C3E
    LDI16 RP0,0x0052 ; graphics.c:121      LDI16 RP0,0x0052
.org 0x2C42
    JR +4 ; graphics.c:122      JR L_14
.org 0x2C44
    LDI16 RP0,0x0FFF ; graphics.c:124      LDI16 RP0,0x0FFF
.org 0x2C48
    PUSH16 RP0 ; graphics.c:126      PUSH16 RP0
.org 0x2C4A
    CALL 0x36FC ; graphics.c:127      CALL fn_color_44
.org 0x2C4D
    ADJSP +6 ; graphics.c:128      ADJSP +6
.org 0x2C4F
    LDXI R0,[RP3+2] ; graphics.c:129      LDXI R0,[RP3+2]
.org 0x2C52
    LDI R1,0x00 ; graphics.c:130      LDI R1,0
.org 0x2C55
    LDI R1,0x00 ; graphics.c:131      LDI R1,0
.org 0x2C58
    PUSH16 RP0 ; graphics.c:132      PUSH16 RP0
.org 0x2C5A
    LDI16 RP0,0x0002 ; graphics.c:133      LDI16 RP0,0x0002
.org 0x2C5E
    LDI R1,0x00 ; graphics.c:134      LDI R1,0
.org 0x2C61
    PUSH16 RP0 ; graphics.c:135      PUSH16 RP0
.org 0x2C63
    LDXI R0,[RP3+2] ; graphics.c:136      LDXI R0,[RP3+2]
.org 0x2C66
    LDI R1,0x00 ; graphics.c:137      LDI R1,0
.org 0x2C69
    LDI16 RP1,0x0002 ; graphics.c:138      LDI16 RP1,0x0002
.org 0x2C6D
    CMP16 RP0,RP1 ; graphics.c:139      CMP16 RP0,RP1
.org 0x2C6F
    BEQ +34 ; graphics.c:140      BEQ L_19
.org 0x2C71
    LDXI R0,[RP3+2] ; graphics.c:142      LDXI R0,[RP3+2]
.org 0x2C74
    LDI R1,0x00 ; graphics.c:143      LDI R1,0
.org 0x2C77
    LDI16 RP1,0x0004 ; graphics.c:144      LDI16 RP1,0x0004
.org 0x2C7B
    CMP16 RP0,RP1 ; graphics.c:145      CMP16 RP0,RP1
.org 0x2C7D
    LDI16 RP0,0x0001 ; graphics.c:146      LDI16 RP0,1
.org 0x2C81
    BEQ +4 ; graphics.c:147      BEQ +4
.org 0x2C83
    LDI16 RP0,0x0000 ; graphics.c:148      LDI16 RP0,0
.org 0x2C87
    OR R0,R1 ; graphics.c:149      OR R0,R1
.org 0x2C89
    LDI16 RP0,0x0000 ; graphics.c:150      LDI16 RP0,0
.org 0x2C8D
    BEQ +2 ; graphics.c:151      BEQ +2
.org 0x2C8F
    INC16 RP0 ; graphics.c:152      INC16 RP0
.org 0x2C91
    JR +4 ; graphics.c:153      JR L_20
.org 0x2C93
    LDI16 RP0,0x0001 ; graphics.c:155      LDI16 RP0,1
.org 0x2C97
    OR R0,R1 ; graphics.c:157      OR R0,R1
.org 0x2C99
    BEQ +6 ; graphics.c:158      BEQ L_17
.org 0x2C9B
    LDI16 RP0,0x0C11 ; graphics.c:160      LDI16 RP0,0x0C11
.org 0x2C9F
    JR +4 ; graphics.c:161      JR L_18
.org 0x2CA1
    LDI16 RP0,0x0111 ; graphics.c:163      LDI16 RP0,0x0111
.org 0x2CA5
    PUSH16 RP0 ; graphics.c:165      PUSH16 RP0
.org 0x2CA7
    CALL 0x36FC ; graphics.c:166      CALL fn_color_44
.org 0x2CAA
    ADJSP +6 ; graphics.c:167      ADJSP +6
.org 0x2CAC
    LDXI R0,[RP3+2] ; graphics.c:168      LDXI R0,[RP3+2]
.org 0x2CAF
    LDI R1,0x00 ; graphics.c:169      LDI R1,0
.org 0x2CB2
    LDI R1,0x00 ; graphics.c:170      LDI R1,0
.org 0x2CB5
    PUSH16 RP0 ; graphics.c:171      PUSH16 RP0
.org 0x2CB7
    LDI16 RP0,0x0003 ; graphics.c:172      LDI16 RP0,0x0003
.org 0x2CBB
    LDI R1,0x00 ; graphics.c:173      LDI R1,0
.org 0x2CBE
    PUSH16 RP0 ; graphics.c:174      PUSH16 RP0
.org 0x2CC0
    LDXI R0,[RP3+2] ; graphics.c:175      LDXI R0,[RP3+2]
.org 0x2CC3
    LDI R1,0x00 ; graphics.c:176      LDI R1,0
.org 0x2CC6
    LDI16 RP1,0x0003 ; graphics.c:177      LDI16 RP1,0x0003
.org 0x2CCA
    CMP16 RP0,RP1 ; graphics.c:178      CMP16 RP0,RP1
.org 0x2CCC
    BEQ +34 ; graphics.c:179      BEQ L_25
.org 0x2CCE
    LDXI R0,[RP3+2] ; graphics.c:181      LDXI R0,[RP3+2]
.org 0x2CD1
    LDI R1,0x00 ; graphics.c:182      LDI R1,0
.org 0x2CD4
    LDI16 RP1,0x0004 ; graphics.c:183      LDI16 RP1,0x0004
.org 0x2CD8
    CMP16 RP0,RP1 ; graphics.c:184      CMP16 RP0,RP1
.org 0x2CDA
    LDI16 RP0,0x0001 ; graphics.c:185      LDI16 RP0,1
.org 0x2CDE
    BEQ +4 ; graphics.c:186      BEQ +4
.org 0x2CE0
    LDI16 RP0,0x0000 ; graphics.c:187      LDI16 RP0,0
.org 0x2CE4
    OR R0,R1 ; graphics.c:188      OR R0,R1
.org 0x2CE6
    LDI16 RP0,0x0000 ; graphics.c:189      LDI16 RP0,0
.org 0x2CEA
    BEQ +2 ; graphics.c:190      BEQ +2
.org 0x2CEC
    INC16 RP0 ; graphics.c:191      INC16 RP0
.org 0x2CEE
    JR +4 ; graphics.c:192      JR L_26
.org 0x2CF0
    LDI16 RP0,0x0001 ; graphics.c:194      LDI16 RP0,1
.org 0x2CF4
    OR R0,R1 ; graphics.c:196      OR R0,R1
.org 0x2CF6
    BNE +34 ; graphics.c:197      BNE L_23
.org 0x2CF8
    LDXI R0,[RP3+2] ; graphics.c:199      LDXI R0,[RP3+2]
.org 0x2CFB
    LDI R1,0x00 ; graphics.c:200      LDI R1,0
.org 0x2CFE
    LDI16 RP1,0x0006 ; graphics.c:201      LDI16 RP1,0x0006
.org 0x2D02
    CMP16 RP0,RP1 ; graphics.c:202      CMP16 RP0,RP1
.org 0x2D04
    LDI16 RP0,0x0001 ; graphics.c:203      LDI16 RP0,1
.org 0x2D08
    BEQ +4 ; graphics.c:204      BEQ +4
.org 0x2D0A
    LDI16 RP0,0x0000 ; graphics.c:205      LDI16 RP0,0
.org 0x2D0E
    OR R0,R1 ; graphics.c:206      OR R0,R1
.org 0x2D10
    LDI16 RP0,0x0000 ; graphics.c:207      LDI16 RP0,0
.org 0x2D14
    BEQ +2 ; graphics.c:208      BEQ +2
.org 0x2D16
    INC16 RP0 ; graphics.c:209      INC16 RP0
.org 0x2D18
    JR +4 ; graphics.c:210      JR L_24
.org 0x2D1A
    LDI16 RP0,0x0001 ; graphics.c:212      LDI16 RP0,1
.org 0x2D1E
    OR R0,R1 ; graphics.c:214      OR R0,R1
.org 0x2D20
    BEQ +6 ; graphics.c:215      BEQ L_21
.org 0x2D22
    LDI16 RP0,0x0FD4 ; graphics.c:217      LDI16 RP0,0x0FD4
.org 0x2D26
    JR +4 ; graphics.c:218      JR L_22
.org 0x2D28
    LDI16 RP0,0x0AAA ; graphics.c:220      LDI16 RP0,0x0AAA
.org 0x2D2C
    PUSH16 RP0 ; graphics.c:222      PUSH16 RP0
.org 0x2D2E
    CALL 0x36FC ; graphics.c:223      CALL fn_color_44
.org 0x2D31
    ADJSP +6 ; graphics.c:224      ADJSP +6
.org 0x2D33
    LDXI R0,[RP3+2] ; graphics.c:225      LDXI R0,[RP3+2]
.org 0x2D36
    LDI R1,0x00 ; graphics.c:226      LDI R1,0
.org 0x2D39
    LDI R1,0x00 ; graphics.c:227      LDI R1,0
.org 0x2D3C
    PUSH16 RP0 ; graphics.c:228      PUSH16 RP0
.org 0x2D3E
    LDI16 RP0,0x0004 ; graphics.c:229      LDI16 RP0,0x0004
.org 0x2D42
    LDI R1,0x00 ; graphics.c:230      LDI R1,0
.org 0x2D45
    PUSH16 RP0 ; graphics.c:231      PUSH16 RP0
.org 0x2D47
    LDI16 RP0,0x0159 ; graphics.c:232      LDI16 RP0,0x0159
.org 0x2D4B
    PUSH16 RP0 ; graphics.c:233      PUSH16 RP0
.org 0x2D4D
    CALL 0x36FC ; graphics.c:234      CALL fn_color_44
.org 0x2D50
    ADJSP +6 ; graphics.c:235      ADJSP +6
.org 0x2D52
    LDXI R0,[RP3+2] ; graphics.c:236      LDXI R0,[RP3+2]
.org 0x2D55
    LDI R1,0x00 ; graphics.c:237      LDI R1,0
.org 0x2D58
    LDI R1,0x00 ; graphics.c:238      LDI R1,0
.org 0x2D5B
    PUSH16 RP0 ; graphics.c:239      PUSH16 RP0
.org 0x2D5D
    LDI16 RP0,0x0005 ; graphics.c:240      LDI16 RP0,0x0005
.org 0x2D61
    LDI R1,0x00 ; graphics.c:241      LDI R1,0
.org 0x2D64
    PUSH16 RP0 ; graphics.c:242      PUSH16 RP0
.org 0x2D66
    LDI16 RP0,0x07BE ; graphics.c:243      LDI16 RP0,0x07BE
.org 0x2D6A
    PUSH16 RP0 ; graphics.c:244      PUSH16 RP0
.org 0x2D6C
    CALL 0x36FC ; graphics.c:245      CALL fn_color_44
.org 0x2D6F
    ADJSP +6 ; graphics.c:246      ADJSP +6
.org 0x2D71
    LDXI R0,[RP3+2] ; graphics.c:249      LDXI R0,[RP3+2]
.org 0x2D74
    LDI R1,0x00 ; graphics.c:250      LDI R1,0
.org 0x2D77
    INC16 RP0 ; graphics.c:251      INC16 RP0
.org 0x2D79
    LDI R1,0x00 ; graphics.c:252      LDI R1,0
.org 0x2D7C
    STXI [RP3+2],R0 ; graphics.c:253      STXI [RP3+2],R0
.org 0x2D7F
    LDXI R0,[RP3+2] ; graphics.c:255      LDXI R0,[RP3+2]
.org 0x2D82
    LDI R1,0x00 ; graphics.c:256      LDI R1,0
.org 0x2D85
    LDI16 RP1,0x0007 ; graphics.c:257      LDI16 RP1,0x0007
.org 0x2D89
    CMP16 RP0,RP1 ; graphics.c:258      CMP16 RP0,RP1
.org 0x2D8B
    BGE +3 ; graphics.c:259      BGE +3
.org 0x2D8D
    JMP 0x2BD3 ; graphics.c:260      JMP L_8
.org 0x2D90
    LDI16 RP0,0x0005 ; graphics.c:263      LDI16 RP0,0x0005
.org 0x2D94
    LDI R1,0x00 ; graphics.c:264      LDI R1,0
.org 0x2D97
    PUSH16 RP0 ; graphics.c:265      PUSH16 RP0
.org 0x2D99
    LDI16 RP0,0x0002 ; graphics.c:266      LDI16 RP0,0x0002
.org 0x2D9D
    LDI R1,0x00 ; graphics.c:267      LDI R1,0
.org 0x2DA0
    PUSH16 RP0 ; graphics.c:268      PUSH16 RP0
.org 0x2DA2
    LDI16 RP0,0x0FFF ; graphics.c:269      LDI16 RP0,0x0FFF
.org 0x2DA6
    PUSH16 RP0 ; graphics.c:270      PUSH16 RP0
.org 0x2DA8
    CALL 0x36FC ; graphics.c:271      CALL fn_color_44
.org 0x2DAB
    ADJSP +6 ; graphics.c:272      ADJSP +6
.org 0x2DAD
    LDI16 RP0,0xF107 ; graphics.c:273      LDI16 RP0,0xF107
.org 0x2DB1
    PUSH16 RP0 ; graphics.c:274      PUSH16 RP0
.org 0x2DB3
    LDI16 RP0,0x0001 ; graphics.c:275      LDI16 RP0,0x0001
.org 0x2DB7
    LDI R1,0x00 ; graphics.c:276      LDI R1,0
.org 0x2DBA
    POP16 RP1 ; graphics.c:277      POP16 RP1
.org 0x2DBC
    STX [RP1],R0 ; graphics.c:278      STX [RP1],R0
.org 0x2DBE
    LDI16 RP0,0xB600 ; graphics.c:279      LDI16 RP0,0xB600
.org 0x2DC2
    PUSH16 RP0 ; graphics.c:280      PUSH16 RP0
.org 0x2DC4
    CALL 0x36AF ; graphics.c:281      CALL fn_addr_43
.org 0x2DC7
    ADJSP +2 ; graphics.c:282      ADJSP +2
.org 0x2DC9
    LDI16 RP0,0x0000 ; graphics.c:283      LDI16 RP0,0x0000
.org 0x2DCD
    STXI16 [RP3+0],RP0 ; graphics.c:284      STXI16 [RP3+0],RP0
.org 0x2DD0
    JR +35 ; graphics.c:285      JR L_31
.org 0x2DD2
    LDI16 RP0,0xF106 ; graphics.c:287      LDI16 RP0,0xF106
.org 0x2DD6
    PUSH16 RP0 ; graphics.c:288      PUSH16 RP0
.org 0x2DD8
    LDI16 RP0,0x8236 ; graphics.c:289      LDI16 RP0,g_art_0
.org 0x2DDC
    LDXI16 RP1,[RP3+0] ; graphics.c:290      LDXI16 RP1,[RP3+0]
.org 0x2DDF
    ADD16 RP0,RP1 ; graphics.c:291      ADD16 RP0,RP1
.org 0x2DE1
    LDX R0,[RP0] ; graphics.c:292      LDX R0,[RP0]
.org 0x2DE3
    LDI R1,0x00 ; graphics.c:293      LDI R1,0
.org 0x2DE6
    LDI R1,0x00 ; graphics.c:294      LDI R1,0
.org 0x2DE9
    POP16 RP1 ; graphics.c:295      POP16 RP1
.org 0x2DEB
    STX [RP1],R0 ; graphics.c:296      STX [RP1],R0
.org 0x2DED
    LDXI16 RP0,[RP3+0] ; graphics.c:298      LDXI16 RP0,[RP3+0]
.org 0x2DF0
    INC16 RP0 ; graphics.c:299      INC16 RP0
.org 0x2DF2
    STXI16 [RP3+0],RP0 ; graphics.c:300      STXI16 [RP3+0],RP0
.org 0x2DF5
    LDXI16 RP0,[RP3+0] ; graphics.c:302      LDXI16 RP0,[RP3+0]
.org 0x2DF8
    LDI16 RP1,0x0500 ; graphics.c:303      LDI16 RP1,0x0500
.org 0x2DFC
    CMP16 RP0,RP1 ; graphics.c:304      CMP16 RP0,RP1
.org 0x2DFE
    BLO -46 ; graphics.c:305      BLO L_28
.org 0x2E00
    LDI16 RP0,0x0000 ; graphics.c:310      LDI16 RP0,0
.org 0x2E04
    LDI16 RP1,0x000C ; graphics.c:312      LDI16 RP1,12
.org 0x2E08
    ADD16 RP3,RP1 ; graphics.c:313      ADD16 RP3,RP1
.org 0x2E0A
    RET ; graphics.c:314      RET
.org 0x2E0B
    LDI16 RP1,0x0008 ; graphics.c:318      LDI16 RP1,8
.org 0x2E0F
    SUB16 RP3,RP1 ; graphics.c:319      SUB16 RP3,RP1
.org 0x2E11
    LDI16 RP1,0xA000 ; graphics.c:320      LDI16 RP1,0xA000
.org 0x2E15
    CMP16 RP3,RP1 ; graphics.c:321      CMP16 RP3,RP1
.org 0x2E17
    BHS +3 ; graphics.c:322      BHS +3
.org 0x2E19
    JMP 0x386D ; graphics.c:323      JMP __frame_fault
.org 0x2E1C
    LDI16 RP0,0x0000 ; graphics.c:327      LDI16 RP0,0x0000
.org 0x2E20
    STXI16 [RP3+0],RP0 ; graphics.c:328      STXI16 [RP3+0],RP0
.org 0x2E23
    JR +29 ; graphics.c:329      JR L_40
.org 0x2E25
    LDI16 RP0,0x8736 ; graphics.c:331      LDI16 RP0,g_desired_1280
.org 0x2E29
    LDXI16 RP1,[RP3+0] ; graphics.c:332      LDXI16 RP1,[RP3+0]
.org 0x2E2C
    ADD16 RP1,RP1 ; graphics.c:333      ADD16 RP1,RP1
.org 0x2E2E
    ADD16 RP0,RP1 ; graphics.c:334      ADD16 RP0,RP1
.org 0x2E30
    PUSH16 RP0 ; graphics.c:335      PUSH16 RP0
.org 0x2E32
    LDI16 RP0,0x0020 ; graphics.c:336      LDI16 RP0,0x0020
.org 0x2E36
    POP16 RP1 ; graphics.c:337      POP16 RP1
.org 0x2E38
    STX16 [RP1],RP0 ; graphics.c:338      STX16 [RP1],RP0
.org 0x2E3A
    LDXI16 RP0,[RP3+0] ; graphics.c:340      LDXI16 RP0,[RP3+0]
.org 0x2E3D
    INC16 RP0 ; graphics.c:341      INC16 RP0
.org 0x2E3F
    STXI16 [RP3+0],RP0 ; graphics.c:342      STXI16 [RP3+0],RP0
.org 0x2E42
    LDXI16 RP0,[RP3+0] ; graphics.c:344      LDXI16 RP0,[RP3+0]
.org 0x2E45
    LDI16 RP1,0x04B0 ; graphics.c:345      LDI16 RP1,0x04B0
.org 0x2E49
    CMP16 RP0,RP1 ; graphics.c:346      CMP16 RP0,RP1
.org 0x2E4B
    BLO -40 ; graphics.c:347      BLO L_37
.org 0x2E4D
    LDI16 RP0,0x0000 ; graphics.c:352      LDI16 RP0,0
.org 0x2E51
    LDI16 RP1,0x0008 ; graphics.c:354      LDI16 RP1,8
.org 0x2E55
    ADD16 RP3,RP1 ; graphics.c:355      ADD16 RP3,RP1
.org 0x2E57
    RET ; graphics.c:356      RET
.org 0x2E58
    LDI16 RP1,0x000A ; graphics.c:360      LDI16 RP1,10
.org 0x2E5C
    SUB16 RP3,RP1 ; graphics.c:361      SUB16 RP3,RP1
.org 0x2E5E
    LDI16 RP1,0xA000 ; graphics.c:362      LDI16 RP1,0xA000
.org 0x2E62
    CMP16 RP3,RP1 ; graphics.c:363      CMP16 RP3,RP1
.org 0x2E64
    BHS +3 ; graphics.c:364      BHS +3
.org 0x2E66
    JMP 0x386D ; graphics.c:365      JMP __frame_fault
.org 0x2E69
    LDS16 RP0,[SP+8] ; graphics.c:366      LDS16 RP0,[SP+8]
.org 0x2E6C
    STXI [RP3+0],R0 ; graphics.c:367      STXI [RP3+0],R0
.org 0x2E6F
    LDS16 RP0,[SP+6] ; graphics.c:368      LDS16 RP0,[SP+6]
.org 0x2E72
    STXI [RP3+1],R0 ; graphics.c:369      STXI [RP3+1],R0
.org 0x2E75
    LDS16 RP0,[SP+4] ; graphics.c:370      LDS16 RP0,[SP+4]
.org 0x2E78
    STXI [RP3+2],R0 ; graphics.c:371      STXI [RP3+2],R0
.org 0x2E7B
    LDS16 RP0,[SP+2] ; graphics.c:372      LDS16 RP0,[SP+2]
.org 0x2E7E
    STXI16 [RP3+3],RP0 ; graphics.c:373      STXI16 [RP3+3],RP0
.org 0x2E81
    LDXI R0,[RP3+2] ; graphics.c:378      LDXI R0,[RP3+2]
.org 0x2E84
    LDI R1,0x00 ; graphics.c:379      LDI R1,0
.org 0x2E87
    MOV R1,R0 ; graphics.c:380      MOV R1,R0
.org 0x2E89
    LDI R0,0x00 ; graphics.c:381      LDI R0,0
.org 0x2E8C
    SHL R0 ; graphics.c:382      SHL R0
.org 0x2E8E
    RCL R1 ; graphics.c:383      RCL R1
.org 0x2E90
    STXI16 [RP3+8],RP0 ; graphics.c:384      STXI16 [RP3+8],RP0
.org 0x2E93
    LDXI R0,[RP3+1] ; graphics.c:387      LDXI R0,[RP3+1]
.org 0x2E96
    LDI R1,0x00 ; graphics.c:388      LDI R1,0
.org 0x2E99
    LDI16 RP1,0x001E ; graphics.c:389      LDI16 RP1,0x001E
.org 0x2E9D
    CMP16 RP0,RP1 ; graphics.c:390      CMP16 RP0,RP1
.org 0x2E9F
    BGE +34 ; graphics.c:391      BGE L_49
.org 0x2EA1
    LDXI R0,[RP3+0] ; graphics.c:393      LDXI R0,[RP3+0]
.org 0x2EA4
    LDI R1,0x00 ; graphics.c:394      LDI R1,0
.org 0x2EA7
    LDI16 RP1,0x0028 ; graphics.c:395      LDI16 RP1,0x0028
.org 0x2EAB
    CMP16 RP0,RP1 ; graphics.c:396      CMP16 RP0,RP1
.org 0x2EAD
    LDI16 RP0,0x0001 ; graphics.c:397      LDI16 RP0,1
.org 0x2EB1
    BGE +4 ; graphics.c:398      BGE +4
.org 0x2EB3
    LDI16 RP0,0x0000 ; graphics.c:399      LDI16 RP0,0
.org 0x2EB7
    OR R0,R1 ; graphics.c:400      OR R0,R1
.org 0x2EB9
    LDI16 RP0,0x0000 ; graphics.c:401      LDI16 RP0,0
.org 0x2EBD
    BEQ +2 ; graphics.c:402      BEQ +2
.org 0x2EBF
    INC16 RP0 ; graphics.c:403      INC16 RP0
.org 0x2EC1
    JR +4 ; graphics.c:404      JR L_50
.org 0x2EC3
    LDI16 RP0,0x0001 ; graphics.c:406      LDI16 RP0,1
.org 0x2EC7
    OR R0,R1 ; graphics.c:408      OR R0,R1
.org 0x2EC9
    BEQ +7 ; graphics.c:409      BEQ L_47
.org 0x2ECB
    LDI16 RP0,0x0000 ; graphics.c:411      LDI16 RP0,0
.org 0x2ECF
    JMP 0x2FFC ; graphics.c:412      JMP L_41
.org 0x2ED2
    LDI16 RP0,0x8736 ; graphics.c:415      LDI16 RP0,g_desired_1280
.org 0x2ED6
    PUSH16 RP0 ; graphics.c:416      PUSH16 RP0
.org 0x2ED8
    LDXI R0,[RP3+1] ; graphics.c:417      LDXI R0,[RP3+1]
.org 0x2EDB
    LDI R1,0x00 ; graphics.c:418      LDI R1,0
.org 0x2EDE
    LDI16 RP1,0x0028 ; graphics.c:419      LDI16 RP1,0x0028
.org 0x2EE2
    CALL 0x3870 ; graphics.c:420      CALL __mul
.org 0x2EE5
    MOV16 RP1,RP0 ; graphics.c:421      MOV16 RP1,RP0
.org 0x2EE7
    POP16 RP0 ; graphics.c:422      POP16 RP0
.org 0x2EE9
    ADD16 RP1,RP1 ; graphics.c:423      ADD16 RP1,RP1
.org 0x2EEB
    ADD16 RP0,RP1 ; graphics.c:424      ADD16 RP0,RP1
.org 0x2EED
    LDXI R2,[RP3+0] ; graphics.c:425      LDXI R2,[RP3+0]
.org 0x2EF0
    LDI R3,0x00 ; graphics.c:426      LDI R3,0
.org 0x2EF3
    ADD16 RP1,RP1 ; graphics.c:427      ADD16 RP1,RP1
.org 0x2EF5
    ADD16 RP0,RP1 ; graphics.c:428      ADD16 RP0,RP1
.org 0x2EF7
    STXI16 [RP3+6],RP0 ; graphics.c:429      STXI16 [RP3+6],RP0
.org 0x2EFA
    JMP 0x2FCB ; graphics.c:431      JMP L_55
.org 0x2EFD
    LDXI16 RP0,[RP3+3] ; graphics.c:433      LDXI16 RP0,[RP3+3]
.org 0x2F00
    LDX R0,[RP0] ; graphics.c:434      LDX R0,[RP0]
.org 0x2F02
    LDI R1,0x00 ; graphics.c:435      LDI R1,0
.org 0x2F05
    LDI R1,0x00 ; graphics.c:436      LDI R1,0
.org 0x2F08
    STXI [RP3+5],R0 ; graphics.c:437      STXI [RP3+5],R0
.org 0x2F0B
    LDXI16 RP0,[RP3+3] ; graphics.c:438      LDXI16 RP0,[RP3+3]
.org 0x2F0E
    INC16 RP0 ; graphics.c:439      INC16 RP0
.org 0x2F10
    STXI16 [RP3+3],RP0 ; graphics.c:440      STXI16 [RP3+3],RP0
.org 0x2F13
    LDXI R0,[RP3+5] ; graphics.c:441      LDXI R0,[RP3+5]
.org 0x2F16
    LDI R1,0x00 ; graphics.c:442      LDI R1,0
.org 0x2F19
    LDI16 RP1,0x0061 ; graphics.c:443      LDI16 RP1,0x0061
.org 0x2F1D
    CMP16 RP0,RP1 ; graphics.c:444      CMP16 RP0,RP1
.org 0x2F1F
    BLT +34 ; graphics.c:445      BLT L_59
.org 0x2F21
    LDXI R0,[RP3+5] ; graphics.c:447      LDXI R0,[RP3+5]
.org 0x2F24
    LDI R1,0x00 ; graphics.c:448      LDI R1,0
.org 0x2F27
    LDI16 RP1,0x007A ; graphics.c:449      LDI16 RP1,0x007A
.org 0x2F2B
    CMP16 RP0,RP1 ; graphics.c:450      CMP16 RP0,RP1
.org 0x2F2D
    LDI16 RP0,0x0001 ; graphics.c:451      LDI16 RP0,1
.org 0x2F31
    BLE +4 ; graphics.c:452      BLE +4
.org 0x2F33
    LDI16 RP0,0x0000 ; graphics.c:453      LDI16 RP0,0
.org 0x2F37
    OR R0,R1 ; graphics.c:454      OR R0,R1
.org 0x2F39
    LDI16 RP0,0x0000 ; graphics.c:455      LDI16 RP0,0
.org 0x2F3D
    BEQ +2 ; graphics.c:456      BEQ +2
.org 0x2F3F
    INC16 RP0 ; graphics.c:457      INC16 RP0
.org 0x2F41
    JR +4 ; graphics.c:458      JR L_60
.org 0x2F43
    LDI16 RP0,0x0000 ; graphics.c:460      LDI16 RP0,0
.org 0x2F47
    OR R0,R1 ; graphics.c:462      OR R0,R1
.org 0x2F49
    BEQ +18 ; graphics.c:463      BEQ L_57
.org 0x2F4B
    LDXI R0,[RP3+5] ; graphics.c:465      LDXI R0,[RP3+5]
.org 0x2F4E
    LDI R1,0x00 ; graphics.c:466      LDI R1,0
.org 0x2F51
    LDI16 RP1,0x0020 ; graphics.c:467      LDI16 RP1,0x0020
.org 0x2F55
    SUB16 RP0,RP1 ; graphics.c:468      SUB16 RP0,RP1
.org 0x2F57
    LDI R1,0x00 ; graphics.c:469      LDI R1,0
.org 0x2F5A
    STXI [RP3+5],R0 ; graphics.c:470      STXI [RP3+5],R0
.org 0x2F5D
    LDXI R0,[RP3+5] ; graphics.c:472      LDXI R0,[RP3+5]
.org 0x2F60
    LDI R1,0x00 ; graphics.c:473      LDI R1,0
.org 0x2F63
    LDI16 RP1,0x0020 ; graphics.c:474      LDI16 RP1,0x0020
.org 0x2F67
    CMP16 RP0,RP1 ; graphics.c:475      CMP16 RP0,RP1
.org 0x2F69
    BLT +34 ; graphics.c:476      BLT L_63
.org 0x2F6B
    LDXI R0,[RP3+5] ; graphics.c:478      LDXI R0,[RP3+5]
.org 0x2F6E
    LDI R1,0x00 ; graphics.c:479      LDI R1,0
.org 0x2F71
    LDI16 RP1,0x005A ; graphics.c:480      LDI16 RP1,0x005A
.org 0x2F75
    CMP16 RP0,RP1 ; graphics.c:481      CMP16 RP0,RP1
.org 0x2F77
    LDI16 RP0,0x0001 ; graphics.c:482      LDI16 RP0,1
.org 0x2F7B
    BGT +4 ; graphics.c:483      BGT +4
.org 0x2F7D
    LDI16 RP0,0x0000 ; graphics.c:484      LDI16 RP0,0
.org 0x2F81
    OR R0,R1 ; graphics.c:485      OR R0,R1
.org 0x2F83
    LDI16 RP0,0x0000 ; graphics.c:486      LDI16 RP0,0
.org 0x2F87
    BEQ +2 ; graphics.c:487      BEQ +2
.org 0x2F89
    INC16 RP0 ; graphics.c:488      INC16 RP0
.org 0x2F8B
    JR +4 ; graphics.c:489      JR L_64
.org 0x2F8D
    LDI16 RP0,0x0001 ; graphics.c:491      LDI16 RP0,1
.org 0x2F91
    OR R0,R1 ; graphics.c:493      OR R0,R1
.org 0x2F93
    BEQ +10 ; graphics.c:494      BEQ L_61
.org 0x2F95
    LDI16 RP0,0x003F ; graphics.c:496      LDI16 RP0,0x003F
.org 0x2F99
    LDI R1,0x00 ; graphics.c:497      LDI R1,0
.org 0x2F9C
    STXI [RP3+5],R0 ; graphics.c:498      STXI [RP3+5],R0
.org 0x2F9F
    LDXI16 RP0,[RP3+6] ; graphics.c:500      LDXI16 RP0,[RP3+6]
.org 0x2FA2
    PUSH16 RP0 ; graphics.c:501      PUSH16 RP0
.org 0x2FA4
    LDXI16 RP0,[RP3+8] ; graphics.c:502      LDXI16 RP0,[RP3+8]
.org 0x2FA7
    LDXI R2,[RP3+5] ; graphics.c:503      LDXI R2,[RP3+5]
.org 0x2FAA
    LDI R3,0x00 ; graphics.c:504      LDI R3,0
.org 0x2FAD
    ADD16 RP0,RP1 ; graphics.c:505      ADD16 RP0,RP1
.org 0x2FAF
    POP16 RP1 ; graphics.c:506      POP16 RP1
.org 0x2FB1
    STX16 [RP1],RP0 ; graphics.c:507      STX16 [RP1],RP0
.org 0x2FB3
    LDXI16 RP0,[RP3+6] ; graphics.c:508      LDXI16 RP0,[RP3+6]
.org 0x2FB6
    INC16 RP0 ; graphics.c:509      INC16 RP0
.org 0x2FB8
    INC16 RP0 ; graphics.c:510      INC16 RP0
.org 0x2FBA
    STXI16 [RP3+6],RP0 ; graphics.c:511      STXI16 [RP3+6],RP0
.org 0x2FBD
    LDXI R0,[RP3+0] ; graphics.c:512      LDXI R0,[RP3+0]
.org 0x2FC0
    LDI R1,0x00 ; graphics.c:513      LDI R1,0
.org 0x2FC3
    INC16 RP0 ; graphics.c:514      INC16 RP0
.org 0x2FC5
    LDI R1,0x00 ; graphics.c:515      LDI R1,0
.org 0x2FC8
    STXI [RP3+0],R0 ; graphics.c:516      STXI [RP3+0],R0
.org 0x2FCB
    LDXI R0,[RP3+0] ; graphics.c:520      LDXI R0,[RP3+0]
.org 0x2FCE
    LDI R1,0x00 ; graphics.c:521      LDI R1,0
.org 0x2FD1
    LDI16 RP1,0x0028 ; graphics.c:522      LDI16 RP1,0x0028
.org 0x2FD5
    CMP16 RP0,RP1 ; graphics.c:523      CMP16 RP0,RP1
.org 0x2FD7
    BGE +20 ; graphics.c:524      BGE L_65
.org 0x2FD9
    LDXI16 RP0,[RP3+3] ; graphics.c:526      LDXI16 RP0,[RP3+3]
.org 0x2FDC
    LDX R0,[RP0] ; graphics.c:527      LDX R0,[RP0]
.org 0x2FDE
    LDI R1,0x00 ; graphics.c:528      LDI R1,0
.org 0x2FE1
    OR R0,R1 ; graphics.c:529      OR R0,R1
.org 0x2FE3
    LDI16 RP0,0x0000 ; graphics.c:530      LDI16 RP0,0
.org 0x2FE7
    BEQ +2 ; graphics.c:531      BEQ +2
.org 0x2FE9
    INC16 RP0 ; graphics.c:532      INC16 RP0
.org 0x2FEB
    JR +4 ; graphics.c:533      JR L_66
.org 0x2FED
    LDI16 RP0,0x0000 ; graphics.c:535      LDI16 RP0,0
.org 0x2FF1
    OR R0,R1 ; graphics.c:537      OR R0,R1
.org 0x2FF3
    BEQ +3 ; graphics.c:538      BEQ +3
.org 0x2FF5
    JMP 0x2EFD ; graphics.c:539      JMP L_52
.org 0x2FF8
    LDI16 RP0,0x0000 ; graphics.c:543      LDI16 RP0,0
.org 0x2FFC
    LDI16 RP1,0x000A ; graphics.c:545      LDI16 RP1,10
.org 0x3000
    ADD16 RP3,RP1 ; graphics.c:546      ADD16 RP3,RP1
.org 0x3002
    RET ; graphics.c:547      RET
.org 0x3003
    LDI16 RP1,0x000E ; graphics.c:551      LDI16 RP1,14
.org 0x3007
    SUB16 RP3,RP1 ; graphics.c:552      SUB16 RP3,RP1
.org 0x3009
    LDI16 RP1,0xA000 ; graphics.c:553      LDI16 RP1,0xA000
.org 0x300D
    CMP16 RP3,RP1 ; graphics.c:554      CMP16 RP3,RP1
.org 0x300F
    BHS +3 ; graphics.c:555      BHS +3
.org 0x3011
    JMP 0x386D ; graphics.c:556      JMP __frame_fault
.org 0x3014
    CALL 0x6675 ; graphics.c:559      CALL c_61686E385F776169745F76626C616E6B
.org 0x3017
    LDI16 RP0,0x0000 ; graphics.c:560      LDI16 RP0,0x0000
.org 0x301B
    LDI R1,0x00 ; graphics.c:561      LDI R1,0
.org 0x301E
    PUSH16 RP0 ; graphics.c:562      PUSH16 RP0
.org 0x3020
    LDI16 RP0,0x0000 ; graphics.c:563      LDI16 RP0,0x0000
.org 0x3024
    LDI R1,0x00 ; graphics.c:564      LDI R1,0
.org 0x3027
    PUSH16 RP0 ; graphics.c:565      PUSH16 RP0
.org 0x3029
    LDI16 RP0,0x0028 ; graphics.c:566      LDI16 RP0,0x0028
.org 0x302D
    LDI R1,0x00 ; graphics.c:567      LDI R1,0
.org 0x3030
    PUSH16 RP0 ; graphics.c:568      PUSH16 RP0
.org 0x3032
    LDI16 RP0,0x001E ; graphics.c:569      LDI16 RP0,0x001E
.org 0x3036
    LDI R1,0x00 ; graphics.c:570      LDI R1,0
.org 0x3039
    PUSH16 RP0 ; graphics.c:571      PUSH16 RP0
.org 0x303B
    CALL 0x312F ; graphics.c:572      CALL c_6766785F70726573656E745F726567696F6E
.org 0x303E
    ADJSP +8 ; graphics.c:573      ADJSP +8
.org 0x3040
    LDI16 RP0,0x0000 ; graphics.c:574      LDI16 RP0,0x0000
.org 0x3044
    LDI R1,0x00 ; graphics.c:575      LDI R1,0
.org 0x3047
    ST [0x99F6],R0 ; graphics.c:576      ST [g_first_frame_6080+0],R0
.org 0x304B
    LDI16 RP0,0x0000 ; graphics.c:578      LDI16 RP0,0
.org 0x304F
    LDI16 RP1,0x000E ; graphics.c:580      LDI16 RP1,14
.org 0x3053
    ADD16 RP3,RP1 ; graphics.c:581      ADD16 RP3,RP1
.org 0x3055
    RET ; graphics.c:582      RET
.org 0x3056
    LDI16 RP1,0x000A ; graphics.c:586      LDI16 RP1,10
.org 0x305A
    SUB16 RP3,RP1 ; graphics.c:587      SUB16 RP3,RP1
.org 0x305C
    LDI16 RP1,0xA000 ; graphics.c:588      LDI16 RP1,0xA000
.org 0x3060
    CMP16 RP3,RP1 ; graphics.c:589      CMP16 RP3,RP1
.org 0x3062
    BHS +3 ; graphics.c:590      BHS +3
.org 0x3064
    JMP 0x386D ; graphics.c:591      JMP __frame_fault
.org 0x3067
    LDS16 RP0,[SP+8] ; graphics.c:592      LDS16 RP0,[SP+8]
.org 0x306A
    STXI [RP3+0],R0 ; graphics.c:593      STXI [RP3+0],R0
.org 0x306D
    LDS16 RP0,[SP+6] ; graphics.c:594      LDS16 RP0,[SP+6]
.org 0x3070
    STXI [RP3+1],R0 ; graphics.c:595      STXI [RP3+1],R0
.org 0x3073
    LDS16 RP0,[SP+4] ; graphics.c:596      LDS16 RP0,[SP+4]
.org 0x3076
    STXI [RP3+2],R0 ; graphics.c:597      STXI [RP3+2],R0
.org 0x3079
    LDS16 RP0,[SP+2] ; graphics.c:598      LDS16 RP0,[SP+2]
.org 0x307C
    STXI [RP3+3],R0 ; graphics.c:599      STXI [RP3+3],R0
.org 0x307F
    LDI16 RP0,0x8736 ; graphics.c:604      LDI16 RP0,g_desired_1280
.org 0x3083
    PUSH16 RP0 ; graphics.c:605      PUSH16 RP0
.org 0x3085
    LDXI R0,[RP3+1] ; graphics.c:606      LDXI R0,[RP3+1]
.org 0x3088
    LDI R1,0x00 ; graphics.c:607      LDI R1,0
.org 0x308B
    LDI16 RP1,0x0028 ; graphics.c:608      LDI16 RP1,0x0028
.org 0x308F
    CALL 0x3870 ; graphics.c:609      CALL __mul
.org 0x3092
    MOV16 RP1,RP0 ; graphics.c:610      MOV16 RP1,RP0
.org 0x3094
    POP16 RP0 ; graphics.c:611      POP16 RP0
.org 0x3096
    ADD16 RP1,RP1 ; graphics.c:612      ADD16 RP1,RP1
.org 0x3098
    ADD16 RP0,RP1 ; graphics.c:613      ADD16 RP0,RP1
.org 0x309A
    LDXI R2,[RP3+0] ; graphics.c:614      LDXI R2,[RP3+0]
.org 0x309D
    LDI R3,0x00 ; graphics.c:615      LDI R3,0
.org 0x30A0
    ADD16 RP1,RP1 ; graphics.c:616      ADD16 RP1,RP1
.org 0x30A2
    ADD16 RP0,RP1 ; graphics.c:617      ADD16 RP0,RP1
.org 0x30A4
    STXI16 [RP3+6],RP0 ; graphics.c:618      STXI16 [RP3+6],RP0
.org 0x30A7
    LDI16 RP0,0x0000 ; graphics.c:622      LDI16 RP0,0x0000
.org 0x30AB
    LDI R1,0x00 ; graphics.c:623      LDI R1,0
.org 0x30AE
    STXI [RP3+4],R0 ; graphics.c:624      STXI [RP3+4],R0
.org 0x30B1
    JR +97 ; graphics.c:625      JR L_81
.org 0x30B3
    LDXI16 RP0,[RP3+6] ; graphics.c:627      LDXI16 RP0,[RP3+6]
.org 0x30B6
    STXI16 [RP3+8],RP0 ; graphics.c:628      STXI16 [RP3+8],RP0
.org 0x30B9
    LDI16 RP0,0x0000 ; graphics.c:629      LDI16 RP0,0x0000
.org 0x30BD
    LDI R1,0x00 ; graphics.c:630      LDI R1,0
.org 0x30C0
    STXI [RP3+5],R0 ; graphics.c:631      STXI [RP3+5],R0
.org 0x30C3
    JR +37 ; graphics.c:632      JR L_87
.org 0x30C5
    LDXI16 RP0,[RP3+8] ; graphics.c:634      LDXI16 RP0,[RP3+8]
.org 0x30C8
    PUSH16 RP0 ; graphics.c:635      PUSH16 RP0
.org 0x30CA
    LDI16 RP0,0x0020 ; graphics.c:636      LDI16 RP0,0x0020
.org 0x30CE
    POP16 RP1 ; graphics.c:637      POP16 RP1
.org 0x30D0
    STX16 [RP1],RP0 ; graphics.c:638      STX16 [RP1],RP0
.org 0x30D2
    LDXI16 RP0,[RP3+8] ; graphics.c:639      LDXI16 RP0,[RP3+8]
.org 0x30D5
    INC16 RP0 ; graphics.c:640      INC16 RP0
.org 0x30D7
    INC16 RP0 ; graphics.c:641      INC16 RP0
.org 0x30D9
    STXI16 [RP3+8],RP0 ; graphics.c:642      STXI16 [RP3+8],RP0
.org 0x30DC
    LDXI R0,[RP3+5] ; graphics.c:645      LDXI R0,[RP3+5]
.org 0x30DF
    LDI R1,0x00 ; graphics.c:646      LDI R1,0
.org 0x30E2
    INC16 RP0 ; graphics.c:647      INC16 RP0
.org 0x30E4
    LDI R1,0x00 ; graphics.c:648      LDI R1,0
.org 0x30E7
    STXI [RP3+5],R0 ; graphics.c:649      STXI [RP3+5],R0
.org 0x30EA
    LDXI R0,[RP3+5] ; graphics.c:651      LDXI R0,[RP3+5]
.org 0x30ED
    LDI R1,0x00 ; graphics.c:652      LDI R1,0
.org 0x30F0
    LDXI R2,[RP3+2] ; graphics.c:653      LDXI R2,[RP3+2]
.org 0x30F3
    LDI R3,0x00 ; graphics.c:654      LDI R3,0
.org 0x30F6
    CMP16 RP0,RP1 ; graphics.c:655      CMP16 RP0,RP1
.org 0x30F8
    BLT -53 ; graphics.c:656      BLT L_84
.org 0x30FA
    LDXI16 RP0,[RP3+6] ; graphics.c:660      LDXI16 RP0,[RP3+6]
.org 0x30FD
    LDI16 RP1,0x0050 ; graphics.c:661      LDI16 RP1,0x0050
.org 0x3101
    ADD16 RP0,RP1 ; graphics.c:662      ADD16 RP0,RP1
.org 0x3103
    STXI16 [RP3+6],RP0 ; graphics.c:663      STXI16 [RP3+6],RP0
.org 0x3106
    LDXI R0,[RP3+4] ; graphics.c:666      LDXI R0,[RP3+4]
.org 0x3109
    LDI R1,0x00 ; graphics.c:667      LDI R1,0
.org 0x310C
    INC16 RP0 ; graphics.c:668      INC16 RP0
.org 0x310E
    LDI R1,0x00 ; graphics.c:669      LDI R1,0
.org 0x3111
    STXI [RP3+4],R0 ; graphics.c:670      STXI [RP3+4],R0
.org 0x3114
    LDXI R0,[RP3+4] ; graphics.c:672      LDXI R0,[RP3+4]
.org 0x3117
    LDI R1,0x00 ; graphics.c:673      LDI R1,0
.org 0x311A
    LDXI R2,[RP3+3] ; graphics.c:674      LDXI R2,[RP3+3]
.org 0x311D
    LDI R3,0x00 ; graphics.c:675      LDI R3,0
.org 0x3120
    CMP16 RP0,RP1 ; graphics.c:676      CMP16 RP0,RP1
.org 0x3122
    BLT -113 ; graphics.c:677      BLT L_78
.org 0x3124
    LDI16 RP0,0x0000 ; graphics.c:682      LDI16 RP0,0
.org 0x3128
    LDI16 RP1,0x000A ; graphics.c:684      LDI16 RP1,10
.org 0x312C
    ADD16 RP3,RP1 ; graphics.c:685      ADD16 RP3,RP1
.org 0x312E
    RET ; graphics.c:686      RET
.org 0x312F
    LDI16 RP1,0x0010 ; graphics.c:690      LDI16 RP1,16
.org 0x3133
    SUB16 RP3,RP1 ; graphics.c:691      SUB16 RP3,RP1
.org 0x3135
    LDI16 RP1,0xA000 ; graphics.c:692      LDI16 RP1,0xA000
.org 0x3139
    CMP16 RP3,RP1 ; graphics.c:693      CMP16 RP3,RP1
.org 0x313B
    BHS +3 ; graphics.c:694      BHS +3
.org 0x313D
    JMP 0x386D ; graphics.c:695      JMP __frame_fault
.org 0x3140
    LDS16 RP0,[SP+8] ; graphics.c:696      LDS16 RP0,[SP+8]
.org 0x3143
    STXI [RP3+0],R0 ; graphics.c:697      STXI [RP3+0],R0
.org 0x3146
    LDS16 RP0,[SP+6] ; graphics.c:698      LDS16 RP0,[SP+6]
.org 0x3149
    STXI [RP3+1],R0 ; graphics.c:699      STXI [RP3+1],R0
.org 0x314C
    LDS16 RP0,[SP+4] ; graphics.c:700      LDS16 RP0,[SP+4]
.org 0x314F
    STXI [RP3+2],R0 ; graphics.c:701      STXI [RP3+2],R0
.org 0x3152
    LDS16 RP0,[SP+2] ; graphics.c:702      LDS16 RP0,[SP+2]
.org 0x3155
    STXI [RP3+3],R0 ; graphics.c:703      STXI [RP3+3],R0
.org 0x3158
    LDXI R0,[RP3+1] ; graphics.c:707      LDXI R0,[RP3+1]
.org 0x315B
    LDI R1,0x00 ; graphics.c:708      LDI R1,0
.org 0x315E
    LDI16 RP1,0x0028 ; graphics.c:709      LDI16 RP1,0x0028
.org 0x3162
    CALL 0x3870 ; graphics.c:710      CALL __mul
.org 0x3165
    LDXI R2,[RP3+0] ; graphics.c:711      LDXI R2,[RP3+0]
.org 0x3168
    LDI R3,0x00 ; graphics.c:712      LDI R3,0
.org 0x316B
    ADD16 RP0,RP1 ; graphics.c:713      ADD16 RP0,RP1
.org 0x316D
    STXI16 [RP3+5],RP0 ; graphics.c:714      STXI16 [RP3+5],RP0
.org 0x3170
    LDI16 RP0,0xD600 ; graphics.c:717      LDI16 RP0,0xD600
.org 0x3174
    PUSH16 RP0 ; graphics.c:718      PUSH16 RP0
.org 0x3176
    LDXI R0,[RP3+1] ; graphics.c:719      LDXI R0,[RP3+1]
.org 0x3179
    LDI R1,0x00 ; graphics.c:720      LDI R1,0
.org 0x317C
    SHL R0 ; graphics.c:721      SHL R0
.org 0x317E
    RCL R1 ; graphics.c:722      RCL R1
.org 0x3180
    SHL R0 ; graphics.c:723      SHL R0
.org 0x3182
    RCL R1 ; graphics.c:724      RCL R1
.org 0x3184
    SHL R0 ; graphics.c:725      SHL R0
.org 0x3186
    RCL R1 ; graphics.c:726      RCL R1
.org 0x3188
    SHL R0 ; graphics.c:727      SHL R0
.org 0x318A
    RCL R1 ; graphics.c:728      RCL R1
.org 0x318C
    SHL R0 ; graphics.c:729      SHL R0
.org 0x318E
    RCL R1 ; graphics.c:730      RCL R1
.org 0x3190
    SHL R0 ; graphics.c:731      SHL R0
.org 0x3192
    RCL R1 ; graphics.c:732      RCL R1
.org 0x3194
    SHL R0 ; graphics.c:733      SHL R0
.org 0x3196
    RCL R1 ; graphics.c:734      RCL R1
.org 0x3198
    MOV16 RP1,RP0 ; graphics.c:735      MOV16 RP1,RP0
.org 0x319A
    POP16 RP0 ; graphics.c:736      POP16 RP0
.org 0x319C
    ADD16 RP0,RP1 ; graphics.c:737      ADD16 RP0,RP1
.org 0x319E
    PUSH16 RP0 ; graphics.c:738      PUSH16 RP0
.org 0x31A0
    LDXI R0,[RP3+0] ; graphics.c:739      LDXI R0,[RP3+0]
.org 0x31A3
    LDI R1,0x00 ; graphics.c:740      LDI R1,0
.org 0x31A6
    SHL R0 ; graphics.c:741      SHL R0
.org 0x31A8
    RCL R1 ; graphics.c:742      RCL R1
.org 0x31AA
    MOV16 RP1,RP0 ; graphics.c:743      MOV16 RP1,RP0
.org 0x31AC
    POP16 RP0 ; graphics.c:744      POP16 RP0
.org 0x31AE
    ADD16 RP0,RP1 ; graphics.c:745      ADD16 RP0,RP1
.org 0x31B0
    STXI16 [RP3+7],RP0 ; graphics.c:746      STXI16 [RP3+7],RP0
.org 0x31B3
    LDXI R0,[RP3+2] ; graphics.c:748      LDXI R0,[RP3+2]
.org 0x31B6
    LDI R1,0x00 ; graphics.c:749      LDI R1,0
.org 0x31B9
    SHL R0 ; graphics.c:750      SHL R0
.org 0x31BB
    RCL R1 ; graphics.c:751      RCL R1
.org 0x31BD
    STXI16 [RP3+9],RP0 ; graphics.c:752      STXI16 [RP3+9],RP0
.org 0x31C0
    LDXI R0,[RP3+2] ; graphics.c:755      LDXI R0,[RP3+2]
.org 0x31C3
    LDI R1,0x00 ; graphics.c:756      LDI R1,0
.org 0x31C6
    OR R0,R1 ; graphics.c:757      OR R0,R1
.org 0x31C8
    LDI16 RP0,0x0000 ; graphics.c:758      LDI16 RP0,0
.org 0x31CC
    BNE +2 ; graphics.c:759      BNE +2
.org 0x31CE
    INC16 RP0 ; graphics.c:760      INC16 RP0
.org 0x31D0
    OR R0,R1 ; graphics.c:761      OR R0,R1
.org 0x31D2
    BNE +28 ; graphics.c:762      BNE L_98
.org 0x31D4
    LDXI R0,[RP3+3] ; graphics.c:764      LDXI R0,[RP3+3]
.org 0x31D7
    LDI R1,0x00 ; graphics.c:765      LDI R1,0
.org 0x31DA
    OR R0,R1 ; graphics.c:766      OR R0,R1
.org 0x31DC
    LDI16 RP0,0x0000 ; graphics.c:767      LDI16 RP0,0
.org 0x31E0
    BNE +2 ; graphics.c:768      BNE +2
.org 0x31E2
    INC16 RP0 ; graphics.c:769      INC16 RP0
.org 0x31E4
    OR R0,R1 ; graphics.c:770      OR R0,R1
.org 0x31E6
    LDI16 RP0,0x0000 ; graphics.c:771      LDI16 RP0,0
.org 0x31EA
    BEQ +2 ; graphics.c:772      BEQ +2
.org 0x31EC
    INC16 RP0 ; graphics.c:773      INC16 RP0
.org 0x31EE
    JR +4 ; graphics.c:774      JR L_99
.org 0x31F0
    LDI16 RP0,0x0001 ; graphics.c:776      LDI16 RP0,1
.org 0x31F4
    OR R0,R1 ; graphics.c:778      OR R0,R1
.org 0x31F6
    BEQ +7 ; graphics.c:779      BEQ L_96
.org 0x31F8
    LDI16 RP0,0x0000 ; graphics.c:781      LDI16 RP0,0
.org 0x31FC
    JMP 0x3288 ; graphics.c:782      JMP L_89
.org 0x31FF
    LDI16 RP0,0xF107 ; graphics.c:785      LDI16 RP0,0xF107
.org 0x3203
    PUSH16 RP0 ; graphics.c:786      PUSH16 RP0
.org 0x3205
    LDI16 RP0,0x0001 ; graphics.c:787      LDI16 RP0,0x0001
.org 0x3209
    LDI R1,0x00 ; graphics.c:788      LDI R1,0
.org 0x320C
    POP16 RP1 ; graphics.c:789      POP16 RP1
.org 0x320E
    STX [RP1],R0 ; graphics.c:790      STX [RP1],R0
.org 0x3210
    LDI16 RP0,0x0000 ; graphics.c:792      LDI16 RP0,0x0000
.org 0x3214
    LDI R1,0x00 ; graphics.c:793      LDI R1,0
.org 0x3217
    STXI [RP3+4],R0 ; graphics.c:794      STXI [RP3+4],R0
.org 0x321A
    JR +88 ; graphics.c:795      JR L_104
.org 0x321C
    LDI16 RP0,0x8736 ; graphics.c:797      LDI16 RP0,g_desired_1280
.org 0x3220
    LDXI16 RP1,[RP3+5] ; graphics.c:798      LDXI16 RP1,[RP3+5]
.org 0x3223
    ADD16 RP1,RP1 ; graphics.c:799      ADD16 RP1,RP1
.org 0x3225
    ADD16 RP0,RP1 ; graphics.c:800      ADD16 RP0,RP1
.org 0x3227
    PUSH16 RP0 ; graphics.c:801      PUSH16 RP0
.org 0x3229
    LDI16 RP0,0x9096 ; graphics.c:802      LDI16 RP0,g_shown_3680
.org 0x322D
    LDXI16 RP1,[RP3+5] ; graphics.c:803      LDXI16 RP1,[RP3+5]
.org 0x3230
    ADD16 RP1,RP1 ; graphics.c:804      ADD16 RP1,RP1
.org 0x3232
    ADD16 RP0,RP1 ; graphics.c:805      ADD16 RP0,RP1
.org 0x3234
    PUSH16 RP0 ; graphics.c:806      PUSH16 RP0
.org 0x3236
    LDXI16 RP0,[RP3+7] ; graphics.c:807      LDXI16 RP0,[RP3+7]
.org 0x3239
    PUSH16 RP0 ; graphics.c:808      PUSH16 RP0
.org 0x323B
    LDXI16 RP0,[RP3+9] ; graphics.c:809      LDXI16 RP0,[RP3+9]
.org 0x323E
    PUSH16 RP0 ; graphics.c:810      PUSH16 RP0
.org 0x3240
    LD R0,[0x99F6] ; graphics.c:811      LD R0,[g_first_frame_6080]
.org 0x3244
    LDI R1,0x00 ; graphics.c:812      LDI R1,0
.org 0x3247
    PUSH16 RP0 ; graphics.c:813      PUSH16 RP0
.org 0x3249
    CALL 0x65DF ; graphics.c:814      CALL c_6766785F666C7573685F726F77
.org 0x324C
    ADJSP +10 ; graphics.c:815      ADJSP +10
.org 0x324E
    LDXI16 RP0,[RP3+5] ; graphics.c:816      LDXI16 RP0,[RP3+5]
.org 0x3251
    LDI16 RP1,0x0028 ; graphics.c:817      LDI16 RP1,0x0028
.org 0x3255
    ADD16 RP0,RP1 ; graphics.c:818      ADD16 RP0,RP1
.org 0x3257
    STXI16 [RP3+5],RP0 ; graphics.c:819      STXI16 [RP3+5],RP0
.org 0x325A
    LDXI16 RP0,[RP3+7] ; graphics.c:820      LDXI16 RP0,[RP3+7]
.org 0x325D
    LDI16 RP1,0x0080 ; graphics.c:821      LDI16 RP1,0x0080
.org 0x3261
    ADD16 RP0,RP1 ; graphics.c:822      ADD16 RP0,RP1
.org 0x3263
    STXI16 [RP3+7],RP0 ; graphics.c:823      STXI16 [RP3+7],RP0
.org 0x3266
    LDXI R0,[RP3+4] ; graphics.c:826      LDXI R0,[RP3+4]
.org 0x3269
    LDI R1,0x00 ; graphics.c:827      LDI R1,0
.org 0x326C
    INC16 RP0 ; graphics.c:828      INC16 RP0
.org 0x326E
    LDI R1,0x00 ; graphics.c:829      LDI R1,0
.org 0x3271
    STXI [RP3+4],R0 ; graphics.c:830      STXI [RP3+4],R0
.org 0x3274
    LDXI R0,[RP3+4] ; graphics.c:832      LDXI R0,[RP3+4]
.org 0x3277
    LDI R1,0x00 ; graphics.c:833      LDI R1,0
.org 0x327A
    LDXI R2,[RP3+3] ; graphics.c:834      LDXI R2,[RP3+3]
.org 0x327D
    LDI R3,0x00 ; graphics.c:835      LDI R3,0
.org 0x3280
    CMP16 RP0,RP1 ; graphics.c:836      CMP16 RP0,RP1
.org 0x3282
    BLT -104 ; graphics.c:837      BLT L_101
.org 0x3284
    LDI16 RP0,0x0000 ; graphics.c:842      LDI16 RP0,0
.org 0x3288
    LDI16 RP1,0x0010 ; graphics.c:844      LDI16 RP1,16
.org 0x328C
    ADD16 RP3,RP1 ; graphics.c:845      ADD16 RP3,RP1
.org 0x328E
    RET ; graphics.c:846      RET
.org 0x328F
    LDI16 RP1,0x000D ; graphics.c:850      LDI16 RP1,13
.org 0x3293
    SUB16 RP3,RP1 ; graphics.c:851      SUB16 RP3,RP1
.org 0x3295
    LDI16 RP1,0xA000 ; graphics.c:852      LDI16 RP1,0xA000
.org 0x3299
    CMP16 RP3,RP1 ; graphics.c:853      CMP16 RP3,RP1
.org 0x329B
    BHS +3 ; graphics.c:854      BHS +3
.org 0x329D
    JMP 0x386D ; graphics.c:855      JMP __frame_fault
.org 0x32A0
    LDS16 RP0,[SP+10] ; graphics.c:856      LDS16 RP0,[SP+10]
.org 0x32A3
    STXI [RP3+0],R0 ; graphics.c:857      STXI [RP3+0],R0
.org 0x32A6
    LDS16 RP0,[SP+8] ; graphics.c:858      LDS16 RP0,[SP+8]
.org 0x32A9
    STXI [RP3+1],R0 ; graphics.c:859      STXI [RP3+1],R0
.org 0x32AC
    LDS16 RP0,[SP+6] ; graphics.c:860      LDS16 RP0,[SP+6]
.org 0x32AF
    STXI [RP3+2],R0 ; graphics.c:861      STXI [RP3+2],R0
.org 0x32B2
    LDS16 RP0,[SP+4] ; graphics.c:862      LDS16 RP0,[SP+4]
.org 0x32B5
    STXI [RP3+3],R0 ; graphics.c:863      STXI [RP3+3],R0
.org 0x32B8
    LDS16 RP0,[SP+2] ; graphics.c:864      LDS16 RP0,[SP+2]
.org 0x32BB
    STXI [RP3+4],R0 ; graphics.c:865      STXI [RP3+4],R0
.org 0x32BE
    LDI16 RP0,0x0001 ; graphics.c:868      LDI16 RP0,0x0001
.org 0x32C2
    LDI R1,0x00 ; graphics.c:869      LDI R1,0
.org 0x32C5
    STXI [RP3+5],R0 ; graphics.c:870      STXI [RP3+5],R0
.org 0x32C8
    LDI16 RP0,0x0000 ; graphics.c:872      LDI16 RP0,0x0000
.org 0x32CC
    LDI R1,0x00 ; graphics.c:873      LDI R1,0
.org 0x32CF
    STXI [RP3+6],R0 ; graphics.c:874      STXI [RP3+6],R0
.org 0x32D2
    LDI16 RP0,0x0000 ; graphics.c:876      LDI16 RP0,0x0000
.org 0x32D6
    LDI R1,0x00 ; graphics.c:877      LDI R1,0
.org 0x32D9
    STXI [RP3+7],R0 ; graphics.c:878      STXI [RP3+7],R0
.org 0x32DC
    LDI16 RP0,0x0000 ; graphics.c:880      LDI16 RP0,0x0000
.org 0x32E0
    LDI R1,0x00 ; graphics.c:881      LDI R1,0
.org 0x32E3
    STXI [RP3+8],R0 ; graphics.c:882      STXI [RP3+8],R0
.org 0x32E6
    LDXI R0,[RP3+2] ; graphics.c:887      LDXI R0,[RP3+2]
.org 0x32E9
    LDI R1,0x00 ; graphics.c:888      LDI R1,0
.org 0x32EC
    LDI16 RP1,0x00FF ; graphics.c:889      LDI16 RP1,0x00FF
.org 0x32F0
    CMP16 RP0,RP1 ; graphics.c:890      CMP16 RP0,RP1
.org 0x32F2
    BNE +29 ; graphics.c:891      BNE L_115
.org 0x32F4
    LDXI R0,[RP3+3] ; graphics.c:893      LDXI R0,[RP3+3]
.org 0x32F7
    LDI R1,0x00 ; graphics.c:894      LDI R1,0
.org 0x32FA
    OR R0,R1 ; graphics.c:895      OR R0,R1
.org 0x32FC
    BEQ +6 ; graphics.c:896      BEQ L_117
.org 0x32FE
    LDI16 RP0,0x0006 ; graphics.c:898      LDI16 RP0,0x0006
.org 0x3302
    JR +4 ; graphics.c:899      JR L_118
.org 0x3304
    LDI16 RP0,0x0005 ; graphics.c:901      LDI16 RP0,0x0005
.org 0x3308
    LDI R1,0x00 ; graphics.c:903      LDI R1,0
.org 0x330B
    STXI [RP3+5],R0 ; graphics.c:904      STXI [RP3+5],R0
.org 0x330E
    JMP 0x340C ; graphics.c:905      JMP L_116
.org 0x3311
    LDXI R0,[RP3+2] ; graphics.c:908      LDXI R0,[RP3+2]
.org 0x3314
    LDI R1,0x00 ; graphics.c:909      LDI R1,0
.org 0x3317
    LDI16 RP1,0x00FE ; graphics.c:910      LDI16 RP1,0x00FE
.org 0x331B
    CMP16 RP0,RP1 ; graphics.c:911      CMP16 RP0,RP1
.org 0x331D
    BNE +39 ; graphics.c:912      BNE L_119
.org 0x331F
    LDXI R0,[RP3+3] ; graphics.c:914      LDXI R0,[RP3+3]
.org 0x3322
    LDI R1,0x00 ; graphics.c:915      LDI R1,0
.org 0x3325
    OR R0,R1 ; graphics.c:916      OR R0,R1
.org 0x3327
    BEQ +6 ; graphics.c:917      BEQ L_122
.org 0x3329
    LDI16 RP0,0x0003 ; graphics.c:919      LDI16 RP0,0x0003
.org 0x332D
    JR +4 ; graphics.c:920      JR L_123
.org 0x332F
    LDI16 RP0,0x0001 ; graphics.c:922      LDI16 RP0,0x0001
.org 0x3333
    LDI R1,0x00 ; graphics.c:924      LDI R1,0
.org 0x3336
    STXI [RP3+5],R0 ; graphics.c:925      STXI [RP3+5],R0
.org 0x3339
    LDI16 RP0,0x001F ; graphics.c:926      LDI16 RP0,0x001F
.org 0x333D
    LDI R1,0x00 ; graphics.c:927      LDI R1,0
.org 0x3340
    STXI [RP3+6],R0 ; graphics.c:928      STXI [RP3+6],R0
.org 0x3343
    JMP 0x340C ; graphics.c:930      JMP L_120
.org 0x3346
    LDXI R0,[RP3+2] ; graphics.c:933      LDXI R0,[RP3+2]
.org 0x3349
    LDI R1,0x00 ; graphics.c:934      LDI R1,0
.org 0x334C
    LDI R1,0x00 ; graphics.c:935      LDI R1,0
.org 0x334F
    STXI [RP3+8],R0 ; graphics.c:936      STXI [RP3+8],R0
.org 0x3352
    LDXI R0,[RP3+2] ; graphics.c:938      LDXI R0,[RP3+2]
.org 0x3355
    LDI R1,0x00 ; graphics.c:939      LDI R1,0
.org 0x3358
    LDI16 RP1,0x0027 ; graphics.c:940      LDI16 RP1,0x0027
.org 0x335C
    CMP16 RP0,RP1 ; graphics.c:941      CMP16 RP0,RP1
.org 0x335E
    BLT +30 ; graphics.c:942      BLT L_125
.org 0x3360
    LDI16 RP0,0x0003 ; graphics.c:944      LDI16 RP0,0x0003
.org 0x3364
    LDI R1,0x00 ; graphics.c:945      LDI R1,0
.org 0x3367
    STXI [RP3+7],R0 ; graphics.c:946      STXI [RP3+7],R0
.org 0x336A
    LDXI R0,[RP3+2] ; graphics.c:947      LDXI R0,[RP3+2]
.org 0x336D
    LDI R1,0x00 ; graphics.c:948      LDI R1,0
.org 0x3370
    LDI16 RP1,0x0027 ; graphics.c:949      LDI16 RP1,0x0027
.org 0x3374
    SUB16 RP0,RP1 ; graphics.c:950      SUB16 RP0,RP1
.org 0x3376
    LDI R1,0x00 ; graphics.c:951      LDI R1,0
.org 0x3379
    STXI [RP3+8],R0 ; graphics.c:952      STXI [RP3+8],R0
.org 0x337C
    JR +86 ; graphics.c:954      JR L_126
.org 0x337E
    LDXI R0,[RP3+2] ; graphics.c:957      LDXI R0,[RP3+2]
.org 0x3381
    LDI R1,0x00 ; graphics.c:958      LDI R1,0
.org 0x3384
    LDI16 RP1,0x001A ; graphics.c:959      LDI16 RP1,0x001A
.org 0x3388
    CMP16 RP0,RP1 ; graphics.c:960      CMP16 RP0,RP1
.org 0x338A
    BLT +30 ; graphics.c:961      BLT L_128
.org 0x338C
    LDI16 RP0,0x0002 ; graphics.c:963      LDI16 RP0,0x0002
.org 0x3390
    LDI R1,0x00 ; graphics.c:964      LDI R1,0
.org 0x3393
    STXI [RP3+7],R0 ; graphics.c:965      STXI [RP3+7],R0
.org 0x3396
    LDXI R0,[RP3+2] ; graphics.c:966      LDXI R0,[RP3+2]
.org 0x3399
    LDI R1,0x00 ; graphics.c:967      LDI R1,0
.org 0x339C
    LDI16 RP1,0x001A ; graphics.c:968      LDI16 RP1,0x001A
.org 0x33A0
    SUB16 RP0,RP1 ; graphics.c:969      SUB16 RP0,RP1
.org 0x33A2
    LDI R1,0x00 ; graphics.c:970      LDI R1,0
.org 0x33A5
    STXI [RP3+8],R0 ; graphics.c:971      STXI [RP3+8],R0
.org 0x33A8
    JR +42 ; graphics.c:973      JR L_129
.org 0x33AA
    LDXI R0,[RP3+2] ; graphics.c:976      LDXI R0,[RP3+2]
.org 0x33AD
    LDI R1,0x00 ; graphics.c:977      LDI R1,0
.org 0x33B0
    LDI16 RP1,0x000D ; graphics.c:978      LDI16 RP1,0x000D
.org 0x33B4
    CMP16 RP0,RP1 ; graphics.c:979      CMP16 RP0,RP1
.org 0x33B6
    BLT +28 ; graphics.c:980      BLT L_131
.org 0x33B8
    LDI16 RP0,0x0001 ; graphics.c:982      LDI16 RP0,0x0001
.org 0x33BC
    LDI R1,0x00 ; graphics.c:983      LDI R1,0
.org 0x33BF
    STXI [RP3+7],R0 ; graphics.c:984      STXI [RP3+7],R0
.org 0x33C2
    LDXI R0,[RP3+2] ; graphics.c:985      LDXI R0,[RP3+2]
.org 0x33C5
    LDI R1,0x00 ; graphics.c:986      LDI R1,0
.org 0x33C8
    LDI16 RP1,0x000D ; graphics.c:987      LDI16 RP1,0x000D
.org 0x33CC
    SUB16 RP0,RP1 ; graphics.c:988      SUB16 RP0,RP1
.org 0x33CE
    LDI R1,0x00 ; graphics.c:989      LDI R1,0
.org 0x33D1
    STXI [RP3+8],R0 ; graphics.c:990      STXI [RP3+8],R0
.org 0x33D4
    LDI16 RP0,0x0001 ; graphics.c:996      LDI16 RP0,0x0001
.org 0x33D8
    PUSH16 RP0 ; graphics.c:997      PUSH16 RP0
.org 0x33DA
    LDXI R0,[RP3+7] ; graphics.c:998      LDXI R0,[RP3+7]
.org 0x33DD
    LDI R1,0x00 ; graphics.c:999      LDI R1,0
.org 0x33E0
    ANDI R0,0x01 ; graphics.c:1000      ANDI R0,1
.org 0x33E3
    LDI R1,0x00 ; graphics.c:1001      LDI R1,0
.org 0x33E6
    MOV16 RP1,RP0 ; graphics.c:1002      MOV16 RP1,RP0
.org 0x33E8
    POP16 RP0 ; graphics.c:1003      POP16 RP0
.org 0x33EA
    ADD16 RP0,RP1 ; graphics.c:1004      ADD16 RP0,RP1
.org 0x33EC
    LDI R1,0x00 ; graphics.c:1005      LDI R1,0
.org 0x33EF
    STXI [RP3+5],R0 ; graphics.c:1006      STXI [RP3+5],R0
.org 0x33F2
    LDXI R0,[RP3+3] ; graphics.c:1007      LDXI R0,[RP3+3]
.org 0x33F5
    LDI R1,0x00 ; graphics.c:1008      LDI R1,0
.org 0x33F8
    OR R0,R1 ; graphics.c:1009      OR R0,R1
.org 0x33FA
    BEQ +16 ; graphics.c:1010      BEQ L_134
.org 0x33FC
    LDXI R0,[RP3+5] ; graphics.c:1012      LDXI R0,[RP3+5]
.org 0x33FF
    LDI R1,0x00 ; graphics.c:1013      LDI R1,0
.org 0x3402
    INC16 RP0 ; graphics.c:1014      INC16 RP0
.org 0x3404
    INC16 RP0 ; graphics.c:1015      INC16 RP0
.org 0x3406
    LDI R1,0x00 ; graphics.c:1016      LDI R1,0
.org 0x3409
    STXI [RP3+5],R0 ; graphics.c:1017      STXI [RP3+5],R0
.org 0x340C
    LDI16 RP0,0x0100 ; graphics.c:1023      LDI16 RP0,0x0100
.org 0x3410
    PUSH16 RP0 ; graphics.c:1024      PUSH16 RP0
.org 0x3412
    LDXI R0,[RP3+5] ; graphics.c:1025      LDXI R0,[RP3+5]
.org 0x3415
    LDI R1,0x00 ; graphics.c:1026      LDI R1,0
.org 0x3418
    MOV R1,R0 ; graphics.c:1027      MOV R1,R0
.org 0x341A
    LDI R0,0x00 ; graphics.c:1028      LDI R0,0
.org 0x341D
    SHL R0 ; graphics.c:1029      SHL R0
.org 0x341F
    RCL R1 ; graphics.c:1030      RCL R1
.org 0x3421
    MOV16 RP1,RP0 ; graphics.c:1031      MOV16 RP1,RP0
.org 0x3423
    POP16 RP0 ; graphics.c:1032      POP16 RP0
.org 0x3425
    ADD16 RP0,RP1 ; graphics.c:1033      ADD16 RP0,RP1
.org 0x3427
    STXI16 [RP3+11],RP0 ; graphics.c:1034      STXI16 [RP3+11],RP0
.org 0x342A
    LDI16 RP0,0x8736 ; graphics.c:1036      LDI16 RP0,g_desired_1280
.org 0x342E
    PUSH16 RP0 ; graphics.c:1037      PUSH16 RP0
.org 0x3430
    LDXI R0,[RP3+1] ; graphics.c:1038      LDXI R0,[RP3+1]
.org 0x3433
    LDI R1,0x00 ; graphics.c:1039      LDI R1,0
.org 0x3436
    LDI16 RP1,0x0028 ; graphics.c:1040      LDI16 RP1,0x0028
.org 0x343A
    CALL 0x3870 ; graphics.c:1041      CALL __mul
.org 0x343D
    MOV16 RP1,RP0 ; graphics.c:1042      MOV16 RP1,RP0
.org 0x343F
    POP16 RP0 ; graphics.c:1043      POP16 RP0
.org 0x3441
    ADD16 RP1,RP1 ; graphics.c:1044      ADD16 RP1,RP1
.org 0x3443
    ADD16 RP0,RP1 ; graphics.c:1045      ADD16 RP0,RP1
.org 0x3445
    LDXI R2,[RP3+0] ; graphics.c:1046      LDXI R2,[RP3+0]
.org 0x3448
    LDI R3,0x00 ; graphics.c:1047      LDI R3,0
.org 0x344B
    ADD16 RP1,RP1 ; graphics.c:1048      ADD16 RP1,RP1
.org 0x344D
    ADD16 RP0,RP1 ; graphics.c:1049      ADD16 RP0,RP1
.org 0x344F
    STXI16 [RP3+9],RP0 ; graphics.c:1050      STXI16 [RP3+9],RP0
.org 0x3452
    LDXI16 RP0,[RP3+9] ; graphics.c:1052      LDXI16 RP0,[RP3+9]
.org 0x3455
    PUSH16 RP0 ; graphics.c:1053      PUSH16 RP0
.org 0x3457
    LDXI16 RP0,[RP3+11] ; graphics.c:1054      LDXI16 RP0,[RP3+11]
.org 0x345A
    LDXI R2,[RP3+6] ; graphics.c:1055      LDXI R2,[RP3+6]
.org 0x345D
    LDI R3,0x00 ; graphics.c:1056      LDI R3,0
.org 0x3460
    ADD16 RP0,RP1 ; graphics.c:1057      ADD16 RP0,RP1
.org 0x3462
    POP16 RP1 ; graphics.c:1058      POP16 RP1
.org 0x3464
    STX16 [RP1],RP0 ; graphics.c:1059      STX16 [RP1],RP0
.org 0x3466
    LDXI16 RP0,[RP3+9] ; graphics.c:1060      LDXI16 RP0,[RP3+9]
.org 0x3469
    LDI16 RP1,0x0006 ; graphics.c:1061      LDI16 RP1,0x0006
.org 0x346D
    ADD16 RP0,RP1 ; graphics.c:1062      ADD16 RP0,RP1
.org 0x346F
    PUSH16 RP0 ; graphics.c:1063      PUSH16 RP0
.org 0x3471
    LDXI16 RP0,[RP3+11] ; graphics.c:1064      LDXI16 RP0,[RP3+11]
.org 0x3474
    LDXI R2,[RP3+6] ; graphics.c:1065      LDXI R2,[RP3+6]
.org 0x3477
    LDI R3,0x00 ; graphics.c:1066      LDI R3,0
.org 0x347A
    ADD16 RP0,RP1 ; graphics.c:1067      ADD16 RP0,RP1
.org 0x347C
    INC16 RP0 ; graphics.c:1068      INC16 RP0
.org 0x347E
    POP16 RP1 ; graphics.c:1069      POP16 RP1
.org 0x3480
    STX16 [RP1],RP0 ; graphics.c:1070      STX16 [RP1],RP0
.org 0x3482
    LDXI R0,[RP3+2] ; graphics.c:1072      LDXI R0,[RP3+2]
.org 0x3485
    LDI R1,0x00 ; graphics.c:1073      LDI R1,0
.org 0x3488
    LDI16 RP1,0x0034 ; graphics.c:1074      LDI16 RP1,0x0034
.org 0x348C
    CMP16 RP0,RP1 ; graphics.c:1075      CMP16 RP0,RP1
.org 0x348E
    BGE +64 ; graphics.c:1076      BGE L_136
.org 0x3490
    LDXI16 RP0,[RP3+9] ; graphics.c:1078      LDXI16 RP0,[RP3+9]
.org 0x3493
    INC16 RP0 ; graphics.c:1079      INC16 RP0
.org 0x3495
    INC16 RP0 ; graphics.c:1080      INC16 RP0
.org 0x3497
    PUSH16 RP0 ; graphics.c:1081      PUSH16 RP0
.org 0x3499
    LDXI16 RP0,[RP3+11] ; graphics.c:1082      LDXI16 RP0,[RP3+11]
.org 0x349C
    LDI16 RP1,0x000E ; graphics.c:1083      LDI16 RP1,0x000E
.org 0x34A0
    ADD16 RP0,RP1 ; graphics.c:1084      ADD16 RP0,RP1
.org 0x34A2
    LDXI R2,[RP3+8] ; graphics.c:1085      LDXI R2,[RP3+8]
.org 0x34A5
    LDI R3,0x00 ; graphics.c:1086      LDI R3,0
.org 0x34A8
    ADD16 RP0,RP1 ; graphics.c:1087      ADD16 RP0,RP1
.org 0x34AA
    POP16 RP1 ; graphics.c:1088      POP16 RP1
.org 0x34AC
    STX16 [RP1],RP0 ; graphics.c:1089      STX16 [RP1],RP0
.org 0x34AE
    LDXI16 RP0,[RP3+9] ; graphics.c:1090      LDXI16 RP0,[RP3+9]
.org 0x34B1
    LDI16 RP1,0x0004 ; graphics.c:1091      LDI16 RP1,0x0004
.org 0x34B5
    ADD16 RP0,RP1 ; graphics.c:1092      ADD16 RP0,RP1
.org 0x34B7
    PUSH16 RP0 ; graphics.c:1093      PUSH16 RP0
.org 0x34B9
    LDXI16 RP0,[RP3+11] ; graphics.c:1094      LDXI16 RP0,[RP3+11]
.org 0x34BC
    LDI16 RP1,0x001B ; graphics.c:1095      LDI16 RP1,0x001B
.org 0x34C0
    ADD16 RP0,RP1 ; graphics.c:1096      ADD16 RP0,RP1
.org 0x34C2
    LDXI R2,[RP3+7] ; graphics.c:1097      LDXI R2,[RP3+7]
.org 0x34C5
    LDI R3,0x00 ; graphics.c:1098      LDI R3,0
.org 0x34C8
    ADD16 RP0,RP1 ; graphics.c:1099      ADD16 RP0,RP1
.org 0x34CA
    POP16 RP1 ; graphics.c:1100      POP16 RP1
.org 0x34CC
    STX16 [RP1],RP0 ; graphics.c:1101      STX16 [RP1],RP0
.org 0x34CE
    JR +58 ; graphics.c:1103      JR L_137
.org 0x34D0
    LDXI16 RP0,[RP3+9] ; graphics.c:1106      LDXI16 RP0,[RP3+9]
.org 0x34D3
    INC16 RP0 ; graphics.c:1107      INC16 RP0
.org 0x34D5
    INC16 RP0 ; graphics.c:1108      INC16 RP0
.org 0x34D7
    PUSH16 RP0 ; graphics.c:1109      PUSH16 RP0
.org 0x34D9
    LDXI16 RP0,[RP3+11] ; graphics.c:1110      LDXI16 RP0,[RP3+11]
.org 0x34DC
    LDXI R2,[RP3+6] ; graphics.c:1111      LDXI R2,[RP3+6]
.org 0x34DF
    LDI R3,0x00 ; graphics.c:1112      LDI R3,0
.org 0x34E2
    ADD16 RP0,RP1 ; graphics.c:1113      ADD16 RP0,RP1
.org 0x34E4
    INC16 RP0 ; graphics.c:1114      INC16 RP0
.org 0x34E6
    INC16 RP0 ; graphics.c:1115      INC16 RP0
.org 0x34E8
    POP16 RP1 ; graphics.c:1116      POP16 RP1
.org 0x34EA
    STX16 [RP1],RP0 ; graphics.c:1117      STX16 [RP1],RP0
.org 0x34EC
    LDXI16 RP0,[RP3+9] ; graphics.c:1118      LDXI16 RP0,[RP3+9]
.org 0x34EF
    LDI16 RP1,0x0004 ; graphics.c:1119      LDI16 RP1,0x0004
.org 0x34F3
    ADD16 RP0,RP1 ; graphics.c:1120      ADD16 RP0,RP1
.org 0x34F5
    PUSH16 RP0 ; graphics.c:1121      PUSH16 RP0
.org 0x34F7
    LDXI16 RP0,[RP3+11] ; graphics.c:1122      LDXI16 RP0,[RP3+11]
.org 0x34FA
    LDXI R2,[RP3+6] ; graphics.c:1123      LDXI R2,[RP3+6]
.org 0x34FD
    LDI R3,0x00 ; graphics.c:1124      LDI R3,0
.org 0x3500
    ADD16 RP0,RP1 ; graphics.c:1125      ADD16 RP0,RP1
.org 0x3502
    INC16 RP0 ; graphics.c:1126      INC16 RP0
.org 0x3504
    INC16 RP0 ; graphics.c:1127      INC16 RP0
.org 0x3506
    POP16 RP1 ; graphics.c:1128      POP16 RP1
.org 0x3508
    STX16 [RP1],RP0 ; graphics.c:1129      STX16 [RP1],RP0
.org 0x350A
    LDXI R0,[RP3+4] ; graphics.c:1133      LDXI R0,[RP3+4]
.org 0x350D
    LDI R1,0x00 ; graphics.c:1134      LDI R1,0
.org 0x3510
    OR R0,R1 ; graphics.c:1135      OR R0,R1
.org 0x3512
    BNE +3 ; graphics.c:1136      BNE +3
.org 0x3514
    JMP 0x3641 ; graphics.c:1137      JMP L_140
.org 0x3517
    LDXI16 RP0,[RP3+9] ; graphics.c:1139      LDXI16 RP0,[RP3+9]
.org 0x351A
    LDI16 RP1,0x0050 ; graphics.c:1140      LDI16 RP1,0x0050
.org 0x351E
    ADD16 RP0,RP1 ; graphics.c:1141      ADD16 RP0,RP1
.org 0x3520
    STXI16 [RP3+9],RP0 ; graphics.c:1142      STXI16 [RP3+9],RP0
.org 0x3523
    LDXI16 RP0,[RP3+9] ; graphics.c:1143      LDXI16 RP0,[RP3+9]
.org 0x3526
    PUSH16 RP0 ; graphics.c:1144      PUSH16 RP0
.org 0x3528
    LDXI16 RP0,[RP3+11] ; graphics.c:1145      LDXI16 RP0,[RP3+11]
.org 0x352B
    LDXI R2,[RP3+6] ; graphics.c:1146      LDXI R2,[RP3+6]
.org 0x352E
    LDI R3,0x00 ; graphics.c:1147      LDI R3,0
.org 0x3531
    ADD16 RP0,RP1 ; graphics.c:1148      ADD16 RP0,RP1
.org 0x3533
    LDI16 RP1,0x0003 ; graphics.c:1149      LDI16 RP1,0x0003
.org 0x3537
    ADD16 RP0,RP1 ; graphics.c:1150      ADD16 RP0,RP1
.org 0x3539
    POP16 RP1 ; graphics.c:1151      POP16 RP1
.org 0x353B
    STX16 [RP1],RP0 ; graphics.c:1152      STX16 [RP1],RP0
.org 0x353D
    LDXI16 RP0,[RP3+9] ; graphics.c:1153      LDXI16 RP0,[RP3+9]
.org 0x3540
    LDI16 RP1,0x0006 ; graphics.c:1154      LDI16 RP1,0x0006
.org 0x3544
    ADD16 RP0,RP1 ; graphics.c:1155      ADD16 RP0,RP1
.org 0x3546
    PUSH16 RP0 ; graphics.c:1156      PUSH16 RP0
.org 0x3548
    LDXI16 RP0,[RP3+11] ; graphics.c:1157      LDXI16 RP0,[RP3+11]
.org 0x354B
    LDXI R2,[RP3+6] ; graphics.c:1158      LDXI R2,[RP3+6]
.org 0x354E
    LDI R3,0x00 ; graphics.c:1159      LDI R3,0
.org 0x3551
    ADD16 RP0,RP1 ; graphics.c:1160      ADD16 RP0,RP1
.org 0x3553
    LDI16 RP1,0x0004 ; graphics.c:1161      LDI16 RP1,0x0004
.org 0x3557
    ADD16 RP0,RP1 ; graphics.c:1162      ADD16 RP0,RP1
.org 0x3559
    POP16 RP1 ; graphics.c:1163      POP16 RP1
.org 0x355B
    STX16 [RP1],RP0 ; graphics.c:1164      STX16 [RP1],RP0
.org 0x355D
    LDXI16 RP0,[RP3+9] ; graphics.c:1165      LDXI16 RP0,[RP3+9]
.org 0x3560
    INC16 RP0 ; graphics.c:1166      INC16 RP0
.org 0x3562
    INC16 RP0 ; graphics.c:1167      INC16 RP0
.org 0x3564
    PUSH16 RP0 ; graphics.c:1168      PUSH16 RP0
.org 0x3566
    LDXI16 RP0,[RP3+11] ; graphics.c:1169      LDXI16 RP0,[RP3+11]
.org 0x3569
    LDXI R2,[RP3+6] ; graphics.c:1170      LDXI R2,[RP3+6]
.org 0x356C
    LDI R3,0x00 ; graphics.c:1171      LDI R3,0
.org 0x356F
    ADD16 RP0,RP1 ; graphics.c:1172      ADD16 RP0,RP1
.org 0x3571
    LDI16 RP1,0x0005 ; graphics.c:1173      LDI16 RP1,0x0005
.org 0x3575
    ADD16 RP0,RP1 ; graphics.c:1174      ADD16 RP0,RP1
.org 0x3577
    POP16 RP1 ; graphics.c:1175      POP16 RP1
.org 0x3579
    STX16 [RP1],RP0 ; graphics.c:1176      STX16 [RP1],RP0
.org 0x357B
    LDXI16 RP0,[RP3+9] ; graphics.c:1177      LDXI16 RP0,[RP3+9]
.org 0x357E
    LDI16 RP1,0x0004 ; graphics.c:1178      LDI16 RP1,0x0004
.org 0x3582
    ADD16 RP0,RP1 ; graphics.c:1179      ADD16 RP0,RP1
.org 0x3584
    PUSH16 RP0 ; graphics.c:1180      PUSH16 RP0
.org 0x3586
    LDXI16 RP0,[RP3+11] ; graphics.c:1181      LDXI16 RP0,[RP3+11]
.org 0x3589
    PUSH16 RP0 ; graphics.c:1182      PUSH16 RP0
.org 0x358B
    LDXI R0,[RP3+2] ; graphics.c:1183      LDXI R0,[RP3+2]
.org 0x358E
    LDI R1,0x00 ; graphics.c:1184      LDI R1,0
.org 0x3591
    LDI16 RP1,0x0034 ; graphics.c:1185      LDI16 RP1,0x0034
.org 0x3595
    CMP16 RP0,RP1 ; graphics.c:1186      CMP16 RP0,RP1
.org 0x3597
    BGE +14 ; graphics.c:1187      BGE L_143
.org 0x3599
    LDI16 RP0,0x000A ; graphics.c:1189      LDI16 RP0,0x000A
.org 0x359D
    LDXI R2,[RP3+7] ; graphics.c:1190      LDXI R2,[RP3+7]
.org 0x35A0
    LDI R3,0x00 ; graphics.c:1191      LDI R3,0
.org 0x35A3
    ADD16 RP0,RP1 ; graphics.c:1192      ADD16 RP0,RP1
.org 0x35A5
    JR +12 ; graphics.c:1193      JR L_144
.org 0x35A7
    LDXI R0,[RP3+6] ; graphics.c:1195      LDXI R0,[RP3+6]
.org 0x35AA
    LDI R1,0x00 ; graphics.c:1196      LDI R1,0
.org 0x35AD
    LDI16 RP1,0x0005 ; graphics.c:1197      LDI16 RP1,0x0005
.org 0x35B1
    ADD16 RP0,RP1 ; graphics.c:1198      ADD16 RP0,RP1
.org 0x35B3
    MOV16 RP1,RP0 ; graphics.c:1200      MOV16 RP1,RP0
.org 0x35B5
    POP16 RP0 ; graphics.c:1201      POP16 RP0
.org 0x35B7
    ADD16 RP0,RP1 ; graphics.c:1202      ADD16 RP0,RP1
.org 0x35B9
    POP16 RP1 ; graphics.c:1203      POP16 RP1
.org 0x35BB
    STX16 [RP1],RP0 ; graphics.c:1204      STX16 [RP1],RP0
.org 0x35BD
    LDXI16 RP0,[RP3+9] ; graphics.c:1206      LDXI16 RP0,[RP3+9]
.org 0x35C0
    LDI16 RP1,0x0050 ; graphics.c:1207      LDI16 RP1,0x0050
.org 0x35C4
    ADD16 RP0,RP1 ; graphics.c:1208      ADD16 RP0,RP1
.org 0x35C6
    STXI16 [RP3+9],RP0 ; graphics.c:1209      STXI16 [RP3+9],RP0
.org 0x35C9
    LDXI16 RP0,[RP3+9] ; graphics.c:1210      LDXI16 RP0,[RP3+9]
.org 0x35CC
    PUSH16 RP0 ; graphics.c:1211      PUSH16 RP0
.org 0x35CE
    LDXI16 RP0,[RP3+11] ; graphics.c:1212      LDXI16 RP0,[RP3+11]
.org 0x35D1
    LDXI R2,[RP3+6] ; graphics.c:1213      LDXI R2,[RP3+6]
.org 0x35D4
    LDI R3,0x00 ; graphics.c:1214      LDI R3,0
.org 0x35D7
    ADD16 RP0,RP1 ; graphics.c:1215      ADD16 RP0,RP1
.org 0x35D9
    LDI16 RP1,0x0006 ; graphics.c:1216      LDI16 RP1,0x0006
.org 0x35DD
    ADD16 RP0,RP1 ; graphics.c:1217      ADD16 RP0,RP1
.org 0x35DF
    POP16 RP1 ; graphics.c:1218      POP16 RP1
.org 0x35E1
    STX16 [RP1],RP0 ; graphics.c:1219      STX16 [RP1],RP0
.org 0x35E3
    LDXI16 RP0,[RP3+9] ; graphics.c:1220      LDXI16 RP0,[RP3+9]
.org 0x35E6
    LDI16 RP1,0x0006 ; graphics.c:1221      LDI16 RP1,0x0006
.org 0x35EA
    ADD16 RP0,RP1 ; graphics.c:1222      ADD16 RP0,RP1
.org 0x35EC
    PUSH16 RP0 ; graphics.c:1223      PUSH16 RP0
.org 0x35EE
    LDXI16 RP0,[RP3+11] ; graphics.c:1224      LDXI16 RP0,[RP3+11]
.org 0x35F1
    LDXI R2,[RP3+6] ; graphics.c:1225      LDXI R2,[RP3+6]
.org 0x35F4
    LDI R3,0x00 ; graphics.c:1226      LDI R3,0
.org 0x35F7
    ADD16 RP0,RP1 ; graphics.c:1227      ADD16 RP0,RP1
.org 0x35F9
    LDI16 RP1,0x0007 ; graphics.c:1228      LDI16 RP1,0x0007
.org 0x35FD
    ADD16 RP0,RP1 ; graphics.c:1229      ADD16 RP0,RP1
.org 0x35FF
    POP16 RP1 ; graphics.c:1230      POP16 RP1
.org 0x3601
    STX16 [RP1],RP0 ; graphics.c:1231      STX16 [RP1],RP0
.org 0x3603
    LDXI16 RP0,[RP3+9] ; graphics.c:1232      LDXI16 RP0,[RP3+9]
.org 0x3606
    INC16 RP0 ; graphics.c:1233      INC16 RP0
.org 0x3608
    INC16 RP0 ; graphics.c:1234      INC16 RP0
.org 0x360A
    PUSH16 RP0 ; graphics.c:1235      PUSH16 RP0
.org 0x360C
    LDXI16 RP0,[RP3+11] ; graphics.c:1236      LDXI16 RP0,[RP3+11]
.org 0x360F
    LDXI R2,[RP3+6] ; graphics.c:1237      LDXI R2,[RP3+6]
.org 0x3612
    LDI R3,0x00 ; graphics.c:1238      LDI R3,0
.org 0x3615
    ADD16 RP0,RP1 ; graphics.c:1239      ADD16 RP0,RP1
.org 0x3617
    LDI16 RP1,0x0008 ; graphics.c:1240      LDI16 RP1,0x0008
.org 0x361B
    ADD16 RP0,RP1 ; graphics.c:1241      ADD16 RP0,RP1
.org 0x361D
    POP16 RP1 ; graphics.c:1242      POP16 RP1
.org 0x361F
    STX16 [RP1],RP0 ; graphics.c:1243      STX16 [RP1],RP0
.org 0x3621
    LDXI16 RP0,[RP3+9] ; graphics.c:1244      LDXI16 RP0,[RP3+9]
.org 0x3624
    LDI16 RP1,0x0004 ; graphics.c:1245      LDI16 RP1,0x0004
.org 0x3628
    ADD16 RP0,RP1 ; graphics.c:1246      ADD16 RP0,RP1
.org 0x362A
    PUSH16 RP0 ; graphics.c:1247      PUSH16 RP0
.org 0x362C
    LDXI16 RP0,[RP3+11] ; graphics.c:1248      LDXI16 RP0,[RP3+11]
.org 0x362F
    LDXI R2,[RP3+6] ; graphics.c:1249      LDXI R2,[RP3+6]
.org 0x3632
    LDI R3,0x00 ; graphics.c:1250      LDI R3,0
.org 0x3635
    ADD16 RP0,RP1 ; graphics.c:1251      ADD16 RP0,RP1
.org 0x3637
    LDI16 RP1,0x0008 ; graphics.c:1252      LDI16 RP1,0x0008
.org 0x363B
    ADD16 RP0,RP1 ; graphics.c:1253      ADD16 RP0,RP1
.org 0x363D
    POP16 RP1 ; graphics.c:1254      POP16 RP1
.org 0x363F
    STX16 [RP1],RP0 ; graphics.c:1255      STX16 [RP1],RP0
.org 0x3641
    LDI16 RP0,0x0000 ; graphics.c:1259      LDI16 RP0,0
.org 0x3645
    LDI16 RP1,0x000D ; graphics.c:1261      LDI16 RP1,13
.org 0x3649
    ADD16 RP3,RP1 ; graphics.c:1262      ADD16 RP3,RP1
.org 0x364B
    RET ; graphics.c:1263      RET
.org 0x364C
    LDI16 RP1,0x000E ; graphics.c:1267      LDI16 RP1,14
.org 0x3650
    SUB16 RP3,RP1 ; graphics.c:1268      SUB16 RP3,RP1
.org 0x3652
    LDI16 RP1,0xA000 ; graphics.c:1269      LDI16 RP1,0xA000
.org 0x3656
    CMP16 RP3,RP1 ; graphics.c:1270      CMP16 RP3,RP1
.org 0x3658
    BHS +3 ; graphics.c:1271      BHS +3
.org 0x365A
    JMP 0x386D ; graphics.c:1272      JMP __frame_fault
.org 0x365D
    LDS16 RP0,[SP+6] ; graphics.c:1273      LDS16 RP0,[SP+6]
.org 0x3660
    STXI [RP3+0],R0 ; graphics.c:1274      STXI [RP3+0],R0
.org 0x3663
    LDS16 RP0,[SP+4] ; graphics.c:1275      LDS16 RP0,[SP+4]
.org 0x3666
    STXI [RP3+1],R0 ; graphics.c:1276      STXI [RP3+1],R0
.org 0x3669
    LDS16 RP0,[SP+2] ; graphics.c:1277      LDS16 RP0,[SP+2]
.org 0x366C
    STXI [RP3+2],R0 ; graphics.c:1278      STXI [RP3+2],R0
.org 0x366F
    LDXI R0,[RP3+0] ; graphics.c:1281      LDXI R0,[RP3+0]
.org 0x3672
    LDI R1,0x00 ; graphics.c:1282      LDI R1,0
.org 0x3675
    LDI R1,0x00 ; graphics.c:1283      LDI R1,0
.org 0x3678
    PUSH16 RP0 ; graphics.c:1284      PUSH16 RP0
.org 0x367A
    LDXI R0,[RP3+1] ; graphics.c:1285      LDXI R0,[RP3+1]
.org 0x367D
    LDI R1,0x00 ; graphics.c:1286      LDI R1,0
.org 0x3680
    LDI R1,0x00 ; graphics.c:1287      LDI R1,0
.org 0x3683
    PUSH16 RP0 ; graphics.c:1288      PUSH16 RP0
.org 0x3685
    LDI16 RP0,0x000A ; graphics.c:1289      LDI16 RP0,0x000A
.org 0x3689
    LDXI R2,[RP3+2] ; graphics.c:1290      LDXI R2,[RP3+2]
.org 0x368C
    LDI R3,0x00 ; graphics.c:1291      LDI R3,0
.org 0x368F
    ADD16 RP0,RP1 ; graphics.c:1292      ADD16 RP0,RP1
.org 0x3691
    LDI R1,0x00 ; graphics.c:1293      LDI R1,0
.org 0x3694
    PUSH16 RP0 ; graphics.c:1294      PUSH16 RP0
.org 0x3696
    LDI16 RP0,0x0005 ; graphics.c:1295      LDI16 RP0,0x0005
.org 0x369A
    LDI R1,0x00 ; graphics.c:1296      LDI R1,0
.org 0x369D
    PUSH16 RP0 ; graphics.c:1297      PUSH16 RP0
.org 0x369F
    CALL 0x37AF ; graphics.c:1298      CALL fn_tile_45
.org 0x36A2
    ADJSP +8 ; graphics.c:1299      ADJSP +8
.org 0x36A4
    LDI16 RP0,0x0000 ; graphics.c:1301      LDI16 RP0,0
.org 0x36A8
    LDI16 RP1,0x000E ; graphics.c:1303      LDI16 RP1,14
.org 0x36AC
    ADD16 RP3,RP1 ; graphics.c:1304      ADD16 RP3,RP1
.org 0x36AE
    RET ; graphics.c:1305      RET
.org 0x36AF
    LDI16 RP1,0x0008 ; graphics.c:1309      LDI16 RP1,8
.org 0x36B3
    SUB16 RP3,RP1 ; graphics.c:1310      SUB16 RP3,RP1
.org 0x36B5
    LDI16 RP1,0xA000 ; graphics.c:1311      LDI16 RP1,0xA000
.org 0x36B9
    CMP16 RP3,RP1 ; graphics.c:1312      CMP16 RP3,RP1
.org 0x36BB
    BHS +3 ; graphics.c:1313      BHS +3
.org 0x36BD
    JMP 0x386D ; graphics.c:1314      JMP __frame_fault
.org 0x36C0
    LDS16 RP0,[SP+2] ; graphics.c:1315      LDS16 RP0,[SP+2]
.org 0x36C3
    STXI16 [RP3+0],RP0 ; graphics.c:1316      STXI16 [RP3+0],RP0
.org 0x36C6
    LDI16 RP0,0xF104 ; graphics.c:1318      LDI16 RP0,0xF104
.org 0x36CA
    PUSH16 RP0 ; graphics.c:1319      PUSH16 RP0
.org 0x36CC
    LDXI16 RP0,[RP3+0] ; graphics.c:1320      LDXI16 RP0,[RP3+0]
.org 0x36CF
    LDI R1,0x00 ; graphics.c:1321      LDI R1,0
.org 0x36D2
    LDI R1,0x00 ; graphics.c:1322      LDI R1,0
.org 0x36D5
    POP16 RP1 ; graphics.c:1323      POP16 RP1
.org 0x36D7
    STX [RP1],R0 ; graphics.c:1324      STX [RP1],R0
.org 0x36D9
    LDI16 RP0,0xF105 ; graphics.c:1325      LDI16 RP0,0xF105
.org 0x36DD
    PUSH16 RP0 ; graphics.c:1326      PUSH16 RP0
.org 0x36DF
    LDXI16 RP0,[RP3+0] ; graphics.c:1327      LDXI16 RP0,[RP3+0]
.org 0x36E2
    MOV R0,R1 ; graphics.c:1328      MOV R0,R1
.org 0x36E4
    LDI R1,0x00 ; graphics.c:1329      LDI R1,0
.org 0x36E7
    LDI R1,0x00 ; graphics.c:1330      LDI R1,0
.org 0x36EA
    LDI R1,0x00 ; graphics.c:1331      LDI R1,0
.org 0x36ED
    POP16 RP1 ; graphics.c:1332      POP16 RP1
.org 0x36EF
    STX [RP1],R0 ; graphics.c:1333      STX [RP1],R0
.org 0x36F1
    LDI16 RP0,0x0000 ; graphics.c:1335      LDI16 RP0,0
.org 0x36F5
    LDI16 RP1,0x0008 ; graphics.c:1337      LDI16 RP1,8
.org 0x36F9
    ADD16 RP3,RP1 ; graphics.c:1338      ADD16 RP3,RP1
.org 0x36FB
    RET ; graphics.c:1339      RET
.org 0x36FC
    LDI16 RP1,0x0008 ; graphics.c:1343      LDI16 RP1,8
.org 0x3700
    SUB16 RP3,RP1 ; graphics.c:1344      SUB16 RP3,RP1
.org 0x3702
    LDI16 RP1,0xA000 ; graphics.c:1345      LDI16 RP1,0xA000
.org 0x3706
    CMP16 RP3,RP1 ; graphics.c:1346      CMP16 RP3,RP1
.org 0x3708
    BHS +3 ; graphics.c:1347      BHS +3
.org 0x370A
    JMP 0x386D ; graphics.c:1348      JMP __frame_fault
.org 0x370D
    LDS16 RP0,[SP+6] ; graphics.c:1349      LDS16 RP0,[SP+6]
.org 0x3710
    STXI [RP3+0],R0 ; graphics.c:1350      STXI [RP3+0],R0
.org 0x3713
    LDS16 RP0,[SP+4] ; graphics.c:1351      LDS16 RP0,[SP+4]
.org 0x3716
    STXI [RP3+1],R0 ; graphics.c:1352      STXI [RP3+1],R0
.org 0x3719
    LDS16 RP0,[SP+2] ; graphics.c:1353      LDS16 RP0,[SP+2]
.org 0x371C
    STXI16 [RP3+2],RP0 ; graphics.c:1354      STXI16 [RP3+2],RP0
.org 0x371F
    LDXI R0,[RP3+0] ; graphics.c:1356      LDXI R0,[RP3+0]
.org 0x3722
    LDI R1,0x00 ; graphics.c:1357      LDI R1,0
.org 0x3725
    SHL R0 ; graphics.c:1358      SHL R0
.org 0x3727
    RCL R1 ; graphics.c:1359      RCL R1
.org 0x3729
    SHL R0 ; graphics.c:1360      SHL R0
.org 0x372B
    RCL R1 ; graphics.c:1361      RCL R1
.org 0x372D
    SHL R0 ; graphics.c:1362      SHL R0
.org 0x372F
    RCL R1 ; graphics.c:1363      RCL R1
.org 0x3731
    SHL R0 ; graphics.c:1364      SHL R0
.org 0x3733
    RCL R1 ; graphics.c:1365      RCL R1
.org 0x3735
    SHL R0 ; graphics.c:1366      SHL R0
.org 0x3737
    RCL R1 ; graphics.c:1367      RCL R1
.org 0x3739
    PUSH16 RP0 ; graphics.c:1368      PUSH16 RP0
.org 0x373B
    LDXI R0,[RP3+1] ; graphics.c:1369      LDXI R0,[RP3+1]
.org 0x373E
    LDI R1,0x00 ; graphics.c:1370      LDI R1,0
.org 0x3741
    SHL R0 ; graphics.c:1371      SHL R0
.org 0x3743
    RCL R1 ; graphics.c:1372      RCL R1
.org 0x3745
    MOV16 RP1,RP0 ; graphics.c:1373      MOV16 RP1,RP0
.org 0x3747
    POP16 RP0 ; graphics.c:1374      POP16 RP0
.org 0x3749
    ADD16 RP0,RP1 ; graphics.c:1375      ADD16 RP0,RP1
.org 0x374B
    STXI16 [RP3+4],RP0 ; graphics.c:1376      STXI16 [RP3+4],RP0
.org 0x374E
    LDI16 RP0,0xF110 ; graphics.c:1378      LDI16 RP0,0xF110
.org 0x3752
    PUSH16 RP0 ; graphics.c:1379      PUSH16 RP0
.org 0x3754
    LDXI16 RP0,[RP3+4] ; graphics.c:1380      LDXI16 RP0,[RP3+4]
.org 0x3757
    LDI R1,0x00 ; graphics.c:1381      LDI R1,0
.org 0x375A
    LDI R1,0x00 ; graphics.c:1382      LDI R1,0
.org 0x375D
    POP16 RP1 ; graphics.c:1383      POP16 RP1
.org 0x375F
    STX [RP1],R0 ; graphics.c:1384      STX [RP1],R0
.org 0x3761
    LDI16 RP0,0xF111 ; graphics.c:1385      LDI16 RP0,0xF111
.org 0x3765
    PUSH16 RP0 ; graphics.c:1386      PUSH16 RP0
.org 0x3767
    LDXI16 RP0,[RP3+4] ; graphics.c:1387      LDXI16 RP0,[RP3+4]
.org 0x376A
    MOV R0,R1 ; graphics.c:1388      MOV R0,R1
.org 0x376C
    LDI R1,0x00 ; graphics.c:1389      LDI R1,0
.org 0x376F
    LDI R1,0x00 ; graphics.c:1390      LDI R1,0
.org 0x3772
    LDI R1,0x00 ; graphics.c:1391      LDI R1,0
.org 0x3775
    POP16 RP1 ; graphics.c:1392      POP16 RP1
.org 0x3777
    STX [RP1],R0 ; graphics.c:1393      STX [RP1],R0
.org 0x3779
    LDI16 RP0,0xF112 ; graphics.c:1394      LDI16 RP0,0xF112
.org 0x377D
    PUSH16 RP0 ; graphics.c:1395      PUSH16 RP0
.org 0x377F
    LDXI16 RP0,[RP3+2] ; graphics.c:1396      LDXI16 RP0,[RP3+2]
.org 0x3782
    LDI R1,0x00 ; graphics.c:1397      LDI R1,0
.org 0x3785
    LDI R1,0x00 ; graphics.c:1398      LDI R1,0
.org 0x3788
    POP16 RP1 ; graphics.c:1399      POP16 RP1
.org 0x378A
    STX [RP1],R0 ; graphics.c:1400      STX [RP1],R0
.org 0x378C
    LDI16 RP0,0xF112 ; graphics.c:1401      LDI16 RP0,0xF112
.org 0x3790
    PUSH16 RP0 ; graphics.c:1402      PUSH16 RP0
.org 0x3792
    LDXI16 RP0,[RP3+2] ; graphics.c:1403      LDXI16 RP0,[RP3+2]
.org 0x3795
    MOV R0,R1 ; graphics.c:1404      MOV R0,R1
.org 0x3797
    LDI R1,0x00 ; graphics.c:1405      LDI R1,0
.org 0x379A
    LDI R1,0x00 ; graphics.c:1406      LDI R1,0
.org 0x379D
    LDI R1,0x00 ; graphics.c:1407      LDI R1,0
.org 0x37A0
    POP16 RP1 ; graphics.c:1408      POP16 RP1
.org 0x37A2
    STX [RP1],R0 ; graphics.c:1409      STX [RP1],R0
.org 0x37A4
    LDI16 RP0,0x0000 ; graphics.c:1411      LDI16 RP0,0
.org 0x37A8
    LDI16 RP1,0x0008 ; graphics.c:1413      LDI16 RP1,8
.org 0x37AC
    ADD16 RP3,RP1 ; graphics.c:1414      ADD16 RP3,RP1
.org 0x37AE
    RET ; graphics.c:1415      RET
.org 0x37AF
    LDI16 RP1,0x000C ; graphics.c:1419      LDI16 RP1,12
.org 0x37B3
    SUB16 RP3,RP1 ; graphics.c:1420      SUB16 RP3,RP1
.org 0x37B5
    LDI16 RP1,0xA000 ; graphics.c:1421      LDI16 RP1,0xA000
.org 0x37B9
    CMP16 RP3,RP1 ; graphics.c:1422      CMP16 RP3,RP1
.org 0x37BB
    BHS +3 ; graphics.c:1423      BHS +3
.org 0x37BD
    JMP 0x386D ; graphics.c:1424      JMP __frame_fault
.org 0x37C0
    LDS16 RP0,[SP+8] ; graphics.c:1425      LDS16 RP0,[SP+8]
.org 0x37C3
    STXI [RP3+0],R0 ; graphics.c:1426      STXI [RP3+0],R0
.org 0x37C6
    LDS16 RP0,[SP+6] ; graphics.c:1427      LDS16 RP0,[SP+6]
.org 0x37C9
    STXI [RP3+1],R0 ; graphics.c:1428      STXI [RP3+1],R0
.org 0x37CC
    LDS16 RP0,[SP+4] ; graphics.c:1429      LDS16 RP0,[SP+4]
.org 0x37CF
    STXI [RP3+2],R0 ; graphics.c:1430      STXI [RP3+2],R0
.org 0x37D2
    LDS16 RP0,[SP+2] ; graphics.c:1431      LDS16 RP0,[SP+2]
.org 0x37D5
    STXI [RP3+3],R0 ; graphics.c:1432      STXI [RP3+3],R0
.org 0x37D8
    LDXI R0,[RP3+0] ; graphics.c:1434      LDXI R0,[RP3+0]
.org 0x37DB
    LDI R1,0x00 ; graphics.c:1435      LDI R1,0
.org 0x37DE
    LDI16 RP1,0x0028 ; graphics.c:1436      LDI16 RP1,0x0028
.org 0x37E2
    CMP16 RP0,RP1 ; graphics.c:1437      CMP16 RP0,RP1
.org 0x37E4
    BGE +34 ; graphics.c:1438      BGE L_160
.org 0x37E6
    LDXI R0,[RP3+1] ; graphics.c:1440      LDXI R0,[RP3+1]
.org 0x37E9
    LDI R1,0x00 ; graphics.c:1441      LDI R1,0
.org 0x37EC
    LDI16 RP1,0x001E ; graphics.c:1442      LDI16 RP1,0x001E
.org 0x37F0
    CMP16 RP0,RP1 ; graphics.c:1443      CMP16 RP0,RP1
.org 0x37F2
    LDI16 RP0,0x0001 ; graphics.c:1444      LDI16 RP0,1
.org 0x37F6
    BLT +4 ; graphics.c:1445      BLT +4
.org 0x37F8
    LDI16 RP0,0x0000 ; graphics.c:1446      LDI16 RP0,0
.org 0x37FC
    OR R0,R1 ; graphics.c:1447      OR R0,R1
.org 0x37FE
    LDI16 RP0,0x0000 ; graphics.c:1448      LDI16 RP0,0
.org 0x3802
    BEQ +2 ; graphics.c:1449      BEQ +2
.org 0x3804
    INC16 RP0 ; graphics.c:1450      INC16 RP0
.org 0x3806
    JR +4 ; graphics.c:1451      JR L_161
.org 0x3808
    LDI16 RP0,0x0000 ; graphics.c:1453      LDI16 RP0,0
.org 0x380C
    OR R0,R1 ; graphics.c:1455      OR R0,R1
.org 0x380E
    BEQ +82 ; graphics.c:1456      BEQ L_158
.org 0x3810
    LDI16 RP0,0x8736 ; graphics.c:1458      LDI16 RP0,g_desired_1280
.org 0x3814
    PUSH16 RP0 ; graphics.c:1459      PUSH16 RP0
.org 0x3816
    LDXI R0,[RP3+1] ; graphics.c:1460      LDXI R0,[RP3+1]
.org 0x3819
    LDI R1,0x00 ; graphics.c:1461      LDI R1,0
.org 0x381C
    LDI16 RP1,0x0028 ; graphics.c:1462      LDI16 RP1,0x0028
.org 0x3820
    CALL 0x3870 ; graphics.c:1463      CALL __mul
.org 0x3823
    LDXI R2,[RP3+0] ; graphics.c:1464      LDXI R2,[RP3+0]
.org 0x3826
    LDI R3,0x00 ; graphics.c:1465      LDI R3,0
.org 0x3829
    ADD16 RP0,RP1 ; graphics.c:1466      ADD16 RP0,RP1
.org 0x382B
    MOV16 RP1,RP0 ; graphics.c:1467      MOV16 RP1,RP0
.org 0x382D
    POP16 RP0 ; graphics.c:1468      POP16 RP0
.org 0x382F
    ADD16 RP1,RP1 ; graphics.c:1469      ADD16 RP1,RP1
.org 0x3831
    ADD16 RP0,RP1 ; graphics.c:1470      ADD16 RP0,RP1
.org 0x3833
    PUSH16 RP0 ; graphics.c:1471      PUSH16 RP0
.org 0x3835
    LDXI R0,[RP3+2] ; graphics.c:1472      LDXI R0,[RP3+2]
.org 0x3838
    LDI R1,0x00 ; graphics.c:1473      LDI R1,0
.org 0x383B
    PUSH16 RP0 ; graphics.c:1474      PUSH16 RP0
.org 0x383D
    LDI16 RP0,0x0001 ; graphics.c:1475      LDI16 RP0,0x0001
.org 0x3841
    PUSH16 RP0 ; graphics.c:1476      PUSH16 RP0
.org 0x3843
    LDXI R0,[RP3+3] ; graphics.c:1477      LDXI R0,[RP3+3]
.org 0x3846
    LDI R1,0x00 ; graphics.c:1478      LDI R1,0
.org 0x3849
    SHL R0 ; graphics.c:1479      SHL R0
.org 0x384B
    RCL R1 ; graphics.c:1480      RCL R1
.org 0x384D
    MOV16 RP1,RP0 ; graphics.c:1481      MOV16 RP1,RP0
.org 0x384F
    POP16 RP0 ; graphics.c:1482      POP16 RP0
.org 0x3851
    ADD16 RP0,RP1 ; graphics.c:1483      ADD16 RP0,RP1
.org 0x3853
    MOV R1,R0 ; graphics.c:1484      MOV R1,R0
.org 0x3855
    LDI R0,0x00 ; graphics.c:1485      LDI R0,0
.org 0x3858
    MOV16 RP1,RP0 ; graphics.c:1486      MOV16 RP1,RP0
.org 0x385A
    POP16 RP0 ; graphics.c:1487      POP16 RP0
.org 0x385C
    ADD16 RP0,RP1 ; graphics.c:1488      ADD16 RP0,RP1
.org 0x385E
    POP16 RP1 ; graphics.c:1489      POP16 RP1
.org 0x3860
    STX16 [RP1],RP0 ; graphics.c:1490      STX16 [RP1],RP0
.org 0x3862
    LDI16 RP0,0x0000 ; graphics.c:1493      LDI16 RP0,0
.org 0x3866
    LDI16 RP1,0x000C ; graphics.c:1495      LDI16 RP1,12
.org 0x386A
    ADD16 RP3,RP1 ; graphics.c:1496      ADD16 RP3,RP1
.org 0x386C
    RET ; graphics.c:1497      RET
.org 0x386D
    HALT ; graphics.c:1499      HALT
.org 0x386E
    JR -3 ; graphics.c:1500      JR __frame_fault
.org 0x3870
    LDI16 RP2,0x0000 ; graphics.c:1503      LDI16 RP2,0
.org 0x3874
    SHR R3 ; graphics.c:1505      SHR R3
.org 0x3876
    RCR R2 ; graphics.c:1506      RCR R2
.org 0x3878
    BCC +2 ; graphics.c:1507      BCC __mul_next
.org 0x387A
    ADD16 RP2,RP0 ; graphics.c:1508      ADD16 RP2,RP0
.org 0x387C
    ADD16 RP0,RP0 ; graphics.c:1510      ADD16 RP0,RP0
.org 0x387E
    TEST R3,R3 ; graphics.c:1511      TEST R3,R3
.org 0x3880
    BNE -14 ; graphics.c:1512      BNE __mul_loop
.org 0x3882
    TEST R2,R2 ; graphics.c:1513      TEST R2,R2
.org 0x3884
    BNE -18 ; graphics.c:1514      BNE __mul_loop
.org 0x3886
    MOV16 RP0,RP2 ; graphics.c:1515      MOV16 RP0,RP2
.org 0x3888
    RET ; graphics.c:1516      RET
.org 0x3889
    .byte 0x03,0x33,0x33,0x33,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11
.org 0x3899
    .byte 0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11
.org 0x38A9
    .byte 0x33,0x33,0x33,0x30,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13
.org 0x38B9
    .byte 0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13
.org 0x38C9
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x38D9
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x38E9
    .byte 0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11
.org 0x38F9
    .byte 0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11
.org 0x3909
    .byte 0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13
.org 0x3919
    .byte 0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13
.org 0x3929
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3939
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3949
    .byte 0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11
.org 0x3959
    .byte 0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x31,0x11,0x11,0x11,0x03,0x33,0x33,0x33
.org 0x3969
    .byte 0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13
.org 0x3979
    .byte 0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x11,0x11,0x11,0x13,0x33,0x33,0x33,0x30
.org 0x3989
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3999
    .byte 0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x33,0x33,0x33,0x33
.org 0x39A9
    .byte 0x54,0x44,0x54,0x44,0x45,0x45,0x45,0x45,0x44,0x54,0x44,0x54,0x45,0x45,0x45,0x45
.org 0x39B9
    .byte 0x54,0x44,0x54,0x44,0x45,0x45,0x45,0x45,0x44,0x54,0x44,0x54,0x45,0x45,0x45,0x45
.org 0x39C9
    .byte 0x11,0x11,0x11,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x22,0x22,0x11
.org 0x39D9
    .byte 0x12,0x22,0x22,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x39E9
    .byte 0x11,0x11,0x11,0x11,0x11,0x21,0x21,0x11,0x12,0x22,0x22,0x11,0x12,0x22,0x22,0x11
.org 0x39F9
    .byte 0x11,0x22,0x21,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3A09
    .byte 0x11,0x11,0x11,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x12,0x12,0x11
.org 0x3A19
    .byte 0x12,0x22,0x22,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3A29
    .byte 0x11,0x11,0x11,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x22,0x22,0x11
.org 0x3A39
    .byte 0x11,0x22,0x21,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3A49
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x11,0x12,0x11
.org 0x3A59
    .byte 0x12,0x22,0x22,0x11,0x12,0x11,0x12,0x11,0x12,0x11,0x12,0x11,0x11,0x11,0x11,0x11
.org 0x3A69
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x11,0x12,0x11
.org 0x3A79
    .byte 0x11,0x12,0x21,0x11,0x11,0x21,0x11,0x11,0x12,0x22,0x22,0x11,0x11,0x11,0x11,0x11
.org 0x3A89
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x12,0x22,0x21,0x11,0x11,0x11,0x12,0x11
.org 0x3A99
    .byte 0x11,0x22,0x21,0x11,0x11,0x11,0x12,0x11,0x12,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3AA9
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x12,0x11,0x21,0x11,0x12,0x11,0x21,0x11
.org 0x3AB9
    .byte 0x12,0x22,0x22,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3AC9
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x12,0x22,0x22,0x11,0x12,0x11,0x11,0x11
.org 0x3AD9
    .byte 0x12,0x22,0x21,0x11,0x11,0x11,0x12,0x11,0x12,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3AE9
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x22,0x22,0x11,0x12,0x11,0x11,0x11
.org 0x3AF9
    .byte 0x12,0x22,0x21,0x11,0x12,0x11,0x12,0x11,0x11,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3B09
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x12,0x22,0x22,0x11,0x11,0x11,0x21,0x11
.org 0x3B19
    .byte 0x11,0x12,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x21,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3B29
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x11,0x12,0x11
.org 0x3B39
    .byte 0x11,0x22,0x21,0x11,0x12,0x11,0x12,0x11,0x11,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3B49
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x11,0x12,0x11
.org 0x3B59
    .byte 0x11,0x22,0x22,0x11,0x11,0x11,0x12,0x11,0x12,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3B69
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x12,0x12,0x22,0x11,0x12,0x12,0x12,0x11
.org 0x3B79
    .byte 0x12,0x12,0x12,0x11,0x12,0x12,0x12,0x11,0x12,0x12,0x22,0x11,0x11,0x11,0x11,0x11
.org 0x3B89
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x12,0x22,0x11,0x11,0x11,0x21,0x11
.org 0x3B99
    .byte 0x11,0x11,0x21,0x11,0x12,0x11,0x21,0x11,0x11,0x22,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3BA9
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x11,0x12,0x11
.org 0x3BB9
    .byte 0x12,0x11,0x12,0x11,0x12,0x12,0x12,0x11,0x11,0x22,0x22,0x11,0x11,0x11,0x11,0x11
.org 0x3BC9
    .byte 0x33,0x33,0x33,0x33,0x11,0x11,0x11,0x11,0x12,0x11,0x21,0x11,0x12,0x12,0x11,0x11
.org 0x3BD9
    .byte 0x12,0x21,0x11,0x11,0x12,0x12,0x11,0x11,0x12,0x11,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3BE9
    .byte 0x33,0x33,0x33,0x33,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x22,0x22,0x11
.org 0x3BF9
    .byte 0x12,0x22,0x22,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3C09
    .byte 0x33,0x33,0x33,0x33,0x11,0x21,0x21,0x11,0x12,0x22,0x22,0x11,0x12,0x22,0x22,0x11
.org 0x3C19
    .byte 0x11,0x22,0x21,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3C29
    .byte 0x33,0x33,0x33,0x33,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x12,0x12,0x11
.org 0x3C39
    .byte 0x12,0x22,0x22,0x11,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x11,0x11,0x11,0x11
.org 0x3C49
    .byte 0x33,0x33,0x33,0x33,0x11,0x12,0x11,0x11,0x11,0x22,0x21,0x11,0x12,0x22,0x22,0x11
.org 0x3C59
    .byte 0x11,0x22,0x21,0x11,0x11,0x12,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11,0x11
.org 0x3C69
    .byte 0x03,0x33,0x33,0x33,0x34,0x45,0x44,0x45,0x34,0x54,0x44,0x54,0x35,0x44,0x45,0x44
.org 0x3C79
    .byte 0x34,0x44,0x54,0x44,0x34,0x45,0x44,0x45,0x34,0x54,0x44,0x54,0x35,0x44,0x45,0x44
.org 0x3C89
    .byte 0x33,0x33,0x33,0x30,0x44,0x45,0x44,0x43,0x44,0x54,0x44,0x53,0x45,0x44,0x45,0x43
.org 0x3C99
    .byte 0x54,0x44,0x54,0x43,0x44,0x45,0x44,0x43,0x44,0x54,0x44,0x53,0x45,0x44,0x45,0x43
.org 0x3CA9
    .byte 0x33,0x33,0x33,0x33,0x44,0x45,0x44,0x45,0x44,0x54,0x44,0x54,0x45,0x44,0x45,0x44
.org 0x3CB9
    .byte 0x54,0x44,0x54,0x44,0x44,0x45,0x44,0x45,0x44,0x54,0x44,0x54,0x45,0x44,0x45,0x44
.org 0x3CC9
    .byte 0x34,0x44,0x54,0x44,0x34,0x45,0x44,0x45,0x34,0x54,0x44,0x54,0x35,0x44,0x45,0x44
.org 0x3CD9
    .byte 0x34,0x44,0x54,0x44,0x34,0x45,0x44,0x45,0x34,0x54,0x44,0x54,0x35,0x44,0x45,0x44
.org 0x3CE9
    .byte 0x54,0x44,0x54,0x43,0x44,0x45,0x44,0x43,0x44,0x54,0x44,0x53,0x45,0x44,0x45,0x43
.org 0x3CF9
    .byte 0x54,0x44,0x54,0x43,0x44,0x45,0x44,0x43,0x44,0x54,0x44,0x53,0x45,0x44,0x45,0x43
.org 0x3D09
    .byte 0x54,0x44,0x54,0x44,0x44,0x45,0x44,0x45,0x44,0x54,0x44,0x54,0x45,0x44,0x45,0x44
.org 0x3D19
    .byte 0x54,0x44,0x54,0x44,0x44,0x45,0x44,0x45,0x44,0x54,0x44,0x54,0x45,0x44,0x45,0x44
.org 0x3D29
    .byte 0x34,0x44,0x54,0x44,0x34,0x45,0x44,0x45,0x34,0x54,0x44,0x54,0x35,0x44,0x45,0x44
.org 0x3D39
    .byte 0x34,0x44,0x54,0x44,0x34,0x45,0x44,0x45,0x34,0x54,0x44,0x54,0x03,0x33,0x33,0x33
.org 0x3D49
    .byte 0x54,0x44,0x54,0x43,0x44,0x45,0x44,0x43,0x44,0x54,0x44,0x53,0x45,0x44,0x45,0x43
.org 0x3D59
    .byte 0x54,0x44,0x54,0x43,0x44,0x45,0x44,0x43,0x44,0x54,0x44,0x53,0x33,0x33,0x33,0x30
.org 0x3D69
    .byte 0x54,0x44,0x54,0x44,0x44,0x45,0x44,0x45,0x44,0x54,0x44,0x54,0x45,0x44,0x45,0x44
.org 0x3D79
    .byte 0x54,0x44,0x54,0x44,0x44,0x45,0x44,0x45,0x44,0x54,0x44,0x54,0x33,0x33,0x33,0x33
.org 0x3D89
    LDI16 RP0,0x0007 ; main.c:64      LDI16 RP0,0x0007
.org 0x3D8D
    LDI R1,0x00 ; main.c:65      LDI R1,0
.org 0x3D90
    ST [0x99F7],R0 ; main.c:66      ST [g_focus_0+0],R0
.org 0x3D94
    LDI16 RP0,0x0000 ; main.c:67      LDI16 RP0,0x0000
.org 0x3D98
    LDI R1,0x00 ; main.c:68      LDI R1,0
.org 0x3D9B
    ST [0x99F8],R0 ; main.c:69      ST [g_row_1+0],R0
.org 0x3D9F
    LDI16 RP0,0x00FF ; main.c:70      LDI16 RP0,0x00FF
.org 0x3DA3
    LDI R1,0x00 ; main.c:71      LDI R1,0
.org 0x3DA6
    ST [0x99F9],R0 ; main.c:72      ST [g_source_2+0],R0
.org 0x3DAA
    LDI16 RP0,0x0000 ; main.c:73      LDI16 RP0,0x0000
.org 0x3DAE
    LDI R1,0x00 ; main.c:74      LDI R1,0
.org 0x3DB1
    ST [0x99FA],R0 ; main.c:75      ST [g_source_row_3+0],R0
.org 0x3DB5
    LDI16 RP0,0x0001 ; main.c:77      LDI16 RP0,0x0001
.org 0x3DB9
    ST16 [0x99FB],RP0 ; main.c:78      ST16 [g_seed_4+0],RP0
.org 0x3DBD
    LDI16 RP0,0x0000 ; main.c:80      LDI16 RP0,0x0000
.org 0x3DC1
    LDI R1,0x00 ; main.c:81      LDI R1,0
.org 0x3DC4
    ST [0x99FD],R0 ; main.c:82      ST [g_notice_6+0],R0
.org 0x3DC8
    LDI16 RP0,0x0000 ; main.c:84      LDI16 RP0,0x0000
.org 0x3DCC
    LDI R1,0x00 ; main.c:85      LDI R1,0
.org 0x3DCF
    ST [0x99FE],R0 ; main.c:86      ST [g_column_7+0],R0
.org 0x3DD3
    LDI16 RP0,0x9A12 ; main.c:88      LDI16 RP0,g_stats_27
.org 0x3DD7
    LDI16 RP1,0x5A52 ; main.c:89      LDI16 RP1,init_0
.org 0x3DDB
    LDI16 RP2,0x0027 ; main.c:90      LDI16 RP2,39
.org 0x3DDF
    PUSH16 RP3 ; main.c:91      PUSH16 RP3
.org 0x3DE1
    LDX R6,[RP1] ; main.c:93      LDX R6,[RP1]
.org 0x3DE3
    STX [RP0],R6 ; main.c:94      STX [RP0],R6
.org 0x3DE5
    INC16 RP0 ; main.c:95      INC16 RP0
.org 0x3DE7
    INC16 RP1 ; main.c:96      INC16 RP1
.org 0x3DE9
    DEC16 RP2 ; main.c:97      DEC16 RP2
.org 0x3DEB
    BNE -12 ; main.c:98      BNE L_1
.org 0x3DED
    POP16 RP3 ; main.c:99      POP16 RP3
.org 0x3DEF
    RET ; main.c:100      RET
.org 0x3DF0
    LDI16 RP1,0x000A ; main.c:104      LDI16 RP1,10
.org 0x3DF4
    SUB16 RP3,RP1 ; main.c:105      SUB16 RP3,RP1
.org 0x3DF6
    LDI16 RP1,0xA000 ; main.c:106      LDI16 RP1,0xA000
.org 0x3DFA
    CMP16 RP3,RP1 ; main.c:107      CMP16 RP3,RP1
.org 0x3DFC
    BHS +3 ; main.c:108      BHS +3
.org 0x3DFE
    JMP 0x5895 ; main.c:109      JMP __frame_fault
.org 0x3E01
    LDS16 RP0,[SP+4] ; main.c:110      LDS16 RP0,[SP+4]
.org 0x3E04
    STXI [RP3+0],R0 ; main.c:111      STXI [RP3+0],R0
.org 0x3E07
    LDS16 RP0,[SP+2] ; main.c:112      LDS16 RP0,[SP+2]
.org 0x3E0A
    STXI16 [RP3+1],RP0 ; main.c:113      STXI16 [RP3+1],RP0
.org 0x3E0D
    LDI16 RP0,0x0000 ; main.c:116      LDI16 RP0,0x0000
.org 0x3E11
    LDI R1,0x00 ; main.c:117      LDI R1,0
.org 0x3E14
    STXI [RP3+3],R0 ; main.c:118      STXI [RP3+3],R0
.org 0x3E17
    JR +92 ; main.c:119      JR L_10
.org 0x3E19
    LDI16 RP0,0x9A12 ; main.c:121      LDI16 RP0,g_stats_27
.org 0x3E1D
    PUSH16 RP0 ; main.c:122      PUSH16 RP0
.org 0x3E1F
    LDXI R0,[RP3+0] ; main.c:123      LDXI R0,[RP3+0]
.org 0x3E22
    LDI R1,0x00 ; main.c:124      LDI R1,0
.org 0x3E25
    LDI16 RP1,0x0004 ; main.c:125      LDI16 RP1,0x0004
.org 0x3E29
    ADD16 RP0,RP1 ; main.c:126      ADD16 RP0,RP1
.org 0x3E2B
    LDXI R2,[RP3+3] ; main.c:127      LDXI R2,[RP3+3]
.org 0x3E2E
    LDI R3,0x00 ; main.c:128      LDI R3,0
.org 0x3E31
    SUB16 RP0,RP1 ; main.c:129      SUB16 RP0,RP1
.org 0x3E33
    MOV16 RP1,RP0 ; main.c:130      MOV16 RP1,RP0
.org 0x3E35
    POP16 RP0 ; main.c:131      POP16 RP0
.org 0x3E37
    ADD16 RP0,RP1 ; main.c:132      ADD16 RP0,RP1
.org 0x3E39
    PUSH16 RP0 ; main.c:133      PUSH16 RP0
.org 0x3E3B
    LDI16 RP0,0x0030 ; main.c:134      LDI16 RP0,0x0030
.org 0x3E3F
    PUSH16 RP0 ; main.c:135      PUSH16 RP0
.org 0x3E41
    LDXI16 RP0,[RP3+1] ; main.c:136      LDXI16 RP0,[RP3+1]
.org 0x3E44
    LDI16 RP1,0x000A ; main.c:137      LDI16 RP1,0x000A
.org 0x3E48
    CALL 0x58D2 ; main.c:138      CALL __udiv
.org 0x3E4B
    MOV16 RP0,RP2 ; main.c:139      MOV16 RP0,RP2
.org 0x3E4D
    MOV16 RP1,RP0 ; main.c:140      MOV16 RP1,RP0
.org 0x3E4F
    POP16 RP0 ; main.c:141      POP16 RP0
.org 0x3E51
    ADD16 RP0,RP1 ; main.c:142      ADD16 RP0,RP1
.org 0x3E53
    LDI R1,0x00 ; main.c:143      LDI R1,0
.org 0x3E56
    POP16 RP1 ; main.c:144      POP16 RP1
.org 0x3E58
    STX [RP1],R0 ; main.c:145      STX [RP1],R0
.org 0x3E5A
    LDXI16 RP0,[RP3+1] ; main.c:146      LDXI16 RP0,[RP3+1]
.org 0x3E5D
    LDI16 RP1,0x000A ; main.c:147      LDI16 RP1,0x000A
.org 0x3E61
    CALL 0x58D2 ; main.c:148      CALL __udiv
.org 0x3E64
    STXI16 [RP3+1],RP0 ; main.c:149      STXI16 [RP3+1],RP0
.org 0x3E67
    LDXI R0,[RP3+3] ; main.c:152      LDXI R0,[RP3+3]
.org 0x3E6A
    LDI R1,0x00 ; main.c:153      LDI R1,0
.org 0x3E6D
    INC16 RP0 ; main.c:154      INC16 RP0
.org 0x3E6F
    LDI R1,0x00 ; main.c:155      LDI R1,0
.org 0x3E72
    STXI [RP3+3],R0 ; main.c:156      STXI [RP3+3],R0
.org 0x3E75
    LDXI R0,[RP3+3] ; main.c:158      LDXI R0,[RP3+3]
.org 0x3E78
    LDI R1,0x00 ; main.c:159      LDI R1,0
.org 0x3E7B
    LDI16 RP1,0x0005 ; main.c:160      LDI16 RP1,0x0005
.org 0x3E7F
    CMP16 RP0,RP1 ; main.c:161      CMP16 RP0,RP1
.org 0x3E81
    BLT -106 ; main.c:162      BLT L_7
.org 0x3E83
    LDI16 RP0,0x0000 ; main.c:167      LDI16 RP0,0
.org 0x3E87
    LDI16 RP1,0x000A ; main.c:169      LDI16 RP1,10
.org 0x3E8B
    ADD16 RP3,RP1 ; main.c:170      ADD16 RP3,RP1
.org 0x3E8D
    RET ; main.c:171      RET
.org 0x3E8E
    LDI16 RP1,0x000E ; main.c:175      LDI16 RP1,14
.org 0x3E92
    SUB16 RP3,RP1 ; main.c:176      SUB16 RP3,RP1
.org 0x3E94
    LDI16 RP1,0xA000 ; main.c:177      LDI16 RP1,0xA000
.org 0x3E98
    CMP16 RP3,RP1 ; main.c:178      CMP16 RP3,RP1
.org 0x3E9A
    BHS +3 ; main.c:179      BHS +3
.org 0x3E9C
    JMP 0x5895 ; main.c:180      JMP __frame_fault
.org 0x3E9F
    LDI16 RP0,0x0006 ; main.c:182      LDI16 RP0,0x0006
.org 0x3EA3
    LDI R1,0x00 ; main.c:183      LDI R1,0
.org 0x3EA6
    PUSH16 RP0 ; main.c:184      PUSH16 RP0
.org 0x3EA8
    LD16 RP0,[0x81FA] ; main.c:185      LD16 RP0,[c_73636F7265]
.org 0x3EAC
    PUSH16 RP0 ; main.c:186      PUSH16 RP0
.org 0x3EAE
    CALL 0x3DF0 ; main.c:187      CALL fn_digits_56
.org 0x3EB1
    ADJSP +4 ; main.c:188      ADJSP +4
.org 0x3EB3
    LDI16 RP0,0x0013 ; main.c:189      LDI16 RP0,0x0013
.org 0x3EB7
    LDI R1,0x00 ; main.c:190      LDI R1,0
.org 0x3EBA
    PUSH16 RP0 ; main.c:191      PUSH16 RP0
.org 0x3EBC
    LD16 RP0,[0x81F8] ; main.c:192      LD16 RP0,[c_6D6F766573]
.org 0x3EC0
    PUSH16 RP0 ; main.c:193      PUSH16 RP0
.org 0x3EC2
    CALL 0x3DF0 ; main.c:194      CALL fn_digits_56
.org 0x3EC5
    ADJSP +4 ; main.c:195      ADJSP +4
.org 0x3EC7
    LDI16 RP0,0x001F ; main.c:196      LDI16 RP0,0x001F
.org 0x3ECB
    LDI R1,0x00 ; main.c:197      LDI R1,0
.org 0x3ECE
    PUSH16 RP0 ; main.c:198      PUSH16 RP0
.org 0x3ED0
    LD16 RP0,[0x9A0E] ; main.c:199      LD16 RP0,[g_elapsed_23]
.org 0x3ED4
    PUSH16 RP0 ; main.c:200      PUSH16 RP0
.org 0x3ED6
    CALL 0x3DF0 ; main.c:201      CALL fn_digits_56
.org 0x3ED9
    ADJSP +4 ; main.c:202      ADJSP +4
.org 0x3EDB
    LDI16 RP0,0x0000 ; main.c:203      LDI16 RP0,0x0000
.org 0x3EDF
    LDI R1,0x00 ; main.c:204      LDI R1,0
.org 0x3EE2
    PUSH16 RP0 ; main.c:205      PUSH16 RP0
.org 0x3EE4
    LDI16 RP0,0x0001 ; main.c:206      LDI16 RP0,0x0001
.org 0x3EE8
    LDI R1,0x00 ; main.c:207      LDI R1,0
.org 0x3EEB
    PUSH16 RP0 ; main.c:208      PUSH16 RP0
.org 0x3EED
    LDI16 RP0,0x0000 ; main.c:209      LDI16 RP0,0x0000
.org 0x3EF1
    LDI R1,0x00 ; main.c:210      LDI R1,0
.org 0x3EF4
    PUSH16 RP0 ; main.c:211      PUSH16 RP0
.org 0x3EF6
    LDI16 RP0,0x9A12 ; main.c:212      LDI16 RP0,g_stats_27
.org 0x3EFA
    PUSH16 RP0 ; main.c:213      PUSH16 RP0
.org 0x3EFC
    CALL 0x2E58 ; main.c:214      CALL c_6766785F74657874
.org 0x3EFF
    ADJSP +8 ; main.c:215      ADJSP +8
.org 0x3F01
    LDI16 RP0,0x0000 ; main.c:217      LDI16 RP0,0
.org 0x3F05
    LDI16 RP1,0x000E ; main.c:219      LDI16 RP1,14
.org 0x3F09
    ADD16 RP3,RP1 ; main.c:220      ADD16 RP3,RP1
.org 0x3F0B
    RET ; main.c:221      RET
.org 0x3F0C
    LDI16 RP1,0x0008 ; main.c:225      LDI16 RP1,8
.org 0x3F10
    SUB16 RP3,RP1 ; main.c:226      SUB16 RP3,RP1
.org 0x3F12
    LDI16 RP1,0xA000 ; main.c:227      LDI16 RP1,0xA000
.org 0x3F16
    CMP16 RP3,RP1 ; main.c:228      CMP16 RP3,RP1
.org 0x3F18
    BHS +3 ; main.c:229      BHS +3
.org 0x3F1A
    JMP 0x5895 ; main.c:230      JMP __frame_fault
.org 0x3F1D
    CALL 0x0F9D ; main.c:232      CALL c_61686E385F6D696C6C6973
.org 0x3F20
    ST16 [0x9A0C],RP0 ; main.c:233      ST16 [g_last_ms_21+0],RP0
.org 0x3F24
    LDI16 RP0,0x0000 ; main.c:234      LDI16 RP0,0x0000
.org 0x3F28
    ST16 [0x9A0E],RP0 ; main.c:235      ST16 [g_elapsed_23+0],RP0
.org 0x3F2C
    LDI16 RP0,0x0000 ; main.c:236      LDI16 RP0,0x0000
.org 0x3F30
    ST16 [0x9A10],RP0 ; main.c:237      ST16 [g_remainder_25+0],RP0
.org 0x3F34
    LDI16 RP0,0x0000 ; main.c:239      LDI16 RP0,0
.org 0x3F38
    LDI16 RP1,0x0008 ; main.c:241      LDI16 RP1,8
.org 0x3F3C
    ADD16 RP3,RP1 ; main.c:242      ADD16 RP3,RP1
.org 0x3F3E
    RET ; main.c:243      RET
.org 0x3F3F
    LDI16 RP1,0x000E ; main.c:247      LDI16 RP1,14
.org 0x3F43
    SUB16 RP3,RP1 ; main.c:248      SUB16 RP3,RP1
.org 0x3F45
    LDI16 RP1,0xA000 ; main.c:249      LDI16 RP1,0xA000
.org 0x3F49
    CMP16 RP3,RP1 ; main.c:250      CMP16 RP3,RP1
.org 0x3F4B
    BHS +3 ; main.c:251      BHS +3
.org 0x3F4D
    JMP 0x5895 ; main.c:252      JMP __frame_fault
.org 0x3F50
    CALL 0x0F9D ; main.c:254      CALL c_61686E385F6D696C6C6973
.org 0x3F53
    STXI16 [RP3+0],RP0 ; main.c:255      STXI16 [RP3+0],RP0
.org 0x3F56
    LD16 RP0,[0x9A0E] ; main.c:258      LD16 RP0,[g_elapsed_23]
.org 0x3F5A
    STXI16 [RP3+4],RP0 ; main.c:259      STXI16 [RP3+4],RP0
.org 0x3F5D
    LDXI16 RP0,[RP3+0] ; main.c:261      LDXI16 RP0,[RP3+0]
.org 0x3F60
    LD16 RP1,[0x9A0C] ; main.c:262      LD16 RP1,[g_last_ms_21]
.org 0x3F64
    SUB16 RP0,RP1 ; main.c:263      SUB16 RP0,RP1
.org 0x3F66
    STXI16 [RP3+2],RP0 ; main.c:264      STXI16 [RP3+2],RP0
.org 0x3F69
    LDXI16 RP0,[RP3+2] ; main.c:265      LDXI16 RP0,[RP3+2]
.org 0x3F6C
    LDI16 RP1,0x0064 ; main.c:266      LDI16 RP1,0x0064
.org 0x3F70
    CMP16 RP0,RP1 ; main.c:267      CMP16 RP0,RP1
.org 0x3F72
    BHS +7 ; main.c:268      BHS L_24
.org 0x3F74
    LDI16 RP0,0x0000 ; main.c:270      LDI16 RP0,0
.org 0x3F78
    JMP 0x4074 ; main.c:271      JMP L_18
.org 0x3F7B
    LDXI16 RP0,[RP3+0] ; main.c:273      LDXI16 RP0,[RP3+0]
.org 0x3F7E
    ST16 [0x9A0C],RP0 ; main.c:274      ST16 [g_last_ms_21+0],RP0
.org 0x3F82
    CALL 0x1FB1 ; main.c:275      CALL c_776F6E
.org 0x3F85
    OR R0,R1 ; main.c:276      OR R0,R1
.org 0x3F87
    BEQ +7 ; main.c:277      BEQ L_26
.org 0x3F89
    LDI16 RP0,0x0000 ; main.c:279      LDI16 RP0,0
.org 0x3F8D
    JMP 0x4074 ; main.c:280      JMP L_18
.org 0x3F90
    JR +34 ; main.c:282      JR L_32
.org 0x3F92
    LDXI16 RP0,[RP3+2] ; main.c:284      LDXI16 RP0,[RP3+2]
.org 0x3F95
    LDI16 RP1,0x03E8 ; main.c:285      LDI16 RP1,0x03E8
.org 0x3F99
    SUB16 RP0,RP1 ; main.c:286      SUB16 RP0,RP1
.org 0x3F9B
    STXI16 [RP3+2],RP0 ; main.c:287      STXI16 [RP3+2],RP0
.org 0x3F9E
    LD16 RP0,[0x9A0E] ; main.c:288      LD16 RP0,[g_elapsed_23]
.org 0x3FA2
    LDI16 RP1,0xFFFF ; main.c:289      LDI16 RP1,0xFFFF
.org 0x3FA6
    CMP16 RP0,RP1 ; main.c:290      CMP16 RP0,RP1
.org 0x3FA8
    BHS +10 ; main.c:291      BHS L_34
.org 0x3FAA
    LD16 RP0,[0x9A0E] ; main.c:293      LD16 RP0,[g_elapsed_23]
.org 0x3FAE
    INC16 RP0 ; main.c:294      INC16 RP0
.org 0x3FB0
    ST16 [0x9A0E],RP0 ; main.c:295      ST16 [g_elapsed_23+0],RP0
.org 0x3FB4
    LDXI16 RP0,[RP3+2] ; main.c:300      LDXI16 RP0,[RP3+2]
.org 0x3FB7
    LDI16 RP1,0x03E8 ; main.c:301      LDI16 RP1,0x03E8
.org 0x3FBB
    CMP16 RP0,RP1 ; main.c:302      CMP16 RP0,RP1
.org 0x3FBD
    BHS -45 ; main.c:303      BHS L_29
.org 0x3FBF
    LD16 RP0,[0x9A10] ; main.c:307      LD16 RP0,[g_remainder_25]
.org 0x3FC3
    LDXI16 RP1,[RP3+2] ; main.c:308      LDXI16 RP1,[RP3+2]
.org 0x3FC6
    ADD16 RP0,RP1 ; main.c:309      ADD16 RP0,RP1
.org 0x3FC8
    ST16 [0x9A10],RP0 ; main.c:310      ST16 [g_remainder_25+0],RP0
.org 0x3FCC
    LD16 RP0,[0x9A10] ; main.c:311      LD16 RP0,[g_remainder_25]
.org 0x3FD0
    LDI16 RP1,0x03E8 ; main.c:312      LDI16 RP1,0x03E8
.org 0x3FD4
    CMP16 RP0,RP1 ; main.c:313      CMP16 RP0,RP1
.org 0x3FD6
    BLO +36 ; main.c:314      BLO L_36
.org 0x3FD8
    LD16 RP0,[0x9A10] ; main.c:316      LD16 RP0,[g_remainder_25]
.org 0x3FDC
    LDI16 RP1,0x03E8 ; main.c:317      LDI16 RP1,0x03E8
.org 0x3FE0
    SUB16 RP0,RP1 ; main.c:318      SUB16 RP0,RP1
.org 0x3FE2
    ST16 [0x9A10],RP0 ; main.c:319      ST16 [g_remainder_25+0],RP0
.org 0x3FE6
    LD16 RP0,[0x9A0E] ; main.c:320      LD16 RP0,[g_elapsed_23]
.org 0x3FEA
    LDI16 RP1,0xFFFF ; main.c:321      LDI16 RP1,0xFFFF
.org 0x3FEE
    CMP16 RP0,RP1 ; main.c:322      CMP16 RP0,RP1
.org 0x3FF0
    BHS +10 ; main.c:323      BHS L_39
.org 0x3FF2
    LD16 RP0,[0x9A0E] ; main.c:325      LD16 RP0,[g_elapsed_23]
.org 0x3FF6
    INC16 RP0 ; main.c:326      INC16 RP0
.org 0x3FF8
    ST16 [0x9A0E],RP0 ; main.c:327      ST16 [g_elapsed_23+0],RP0
.org 0x3FFC
    LDXI16 RP0,[RP3+4] ; main.c:331      LDXI16 RP0,[RP3+4]
.org 0x3FFF
    LD16 RP1,[0x9A0E] ; main.c:332      LD16 RP1,[g_elapsed_23]
.org 0x4003
    CMP16 RP0,RP1 ; main.c:333      CMP16 RP0,RP1
.org 0x4005
    BEQ +105 ; main.c:334      BEQ L_41
.org 0x4007
    LDI16 RP0,0x001F ; main.c:336      LDI16 RP0,0x001F
.org 0x400B
    LDI R1,0x00 ; main.c:337      LDI R1,0
.org 0x400E
    PUSH16 RP0 ; main.c:338      PUSH16 RP0
.org 0x4010
    LD16 RP0,[0x9A0E] ; main.c:339      LD16 RP0,[g_elapsed_23]
.org 0x4014
    PUSH16 RP0 ; main.c:340      PUSH16 RP0
.org 0x4016
    CALL 0x3DF0 ; main.c:341      CALL fn_digits_56
.org 0x4019
    ADJSP +4 ; main.c:342      ADJSP +4
.org 0x401B
    LDI16 RP0,0x001F ; main.c:343      LDI16 RP0,0x001F
.org 0x401F
    LDI R1,0x00 ; main.c:344      LDI R1,0
.org 0x4022
    PUSH16 RP0 ; main.c:345      PUSH16 RP0
.org 0x4024
    LDI16 RP0,0x0001 ; main.c:346      LDI16 RP0,0x0001
.org 0x4028
    LDI R1,0x00 ; main.c:347      LDI R1,0
.org 0x402B
    PUSH16 RP0 ; main.c:348      PUSH16 RP0
.org 0x402D
    LDI16 RP0,0x0000 ; main.c:349      LDI16 RP0,0x0000
.org 0x4031
    LDI R1,0x00 ; main.c:350      LDI R1,0
.org 0x4034
    PUSH16 RP0 ; main.c:351      PUSH16 RP0
.org 0x4036
    LDI16 RP0,0x9A12 ; main.c:352      LDI16 RP0,g_stats_27
.org 0x403A
    LDI16 RP1,0x001F ; main.c:353      LDI16 RP1,0x001F
.org 0x403E
    ADD16 RP0,RP1 ; main.c:354      ADD16 RP0,RP1
.org 0x4040
    PUSH16 RP0 ; main.c:355      PUSH16 RP0
.org 0x4042
    CALL 0x2E58 ; main.c:356      CALL c_6766785F74657874
.org 0x4045
    ADJSP +8 ; main.c:357      ADJSP +8
.org 0x4047
    LDI16 RP0,0x001F ; main.c:358      LDI16 RP0,0x001F
.org 0x404B
    LDI R1,0x00 ; main.c:359      LDI R1,0
.org 0x404E
    PUSH16 RP0 ; main.c:360      PUSH16 RP0
.org 0x4050
    LDI16 RP0,0x0001 ; main.c:361      LDI16 RP0,0x0001
.org 0x4054
    LDI R1,0x00 ; main.c:362      LDI R1,0
.org 0x4057
    PUSH16 RP0 ; main.c:363      PUSH16 RP0
.org 0x4059
    LDI16 RP0,0x0005 ; main.c:364      LDI16 RP0,0x0005
.org 0x405D
    LDI R1,0x00 ; main.c:365      LDI R1,0
.org 0x4060
    PUSH16 RP0 ; main.c:366      PUSH16 RP0
.org 0x4062
    LDI16 RP0,0x0001 ; main.c:367      LDI16 RP0,0x0001
.org 0x4066
    LDI R1,0x00 ; main.c:368      LDI R1,0
.org 0x4069
    PUSH16 RP0 ; main.c:369      PUSH16 RP0
.org 0x406B
    CALL 0x312F ; main.c:370      CALL c_6766785F70726573656E745F726567696F6E
.org 0x406E
    ADJSP +8 ; main.c:371      ADJSP +8
.org 0x4070
    LDI16 RP0,0x0000 ; main.c:375      LDI16 RP0,0
.org 0x4074
    LDI16 RP1,0x000E ; main.c:377      LDI16 RP1,14
.org 0x4078
    ADD16 RP3,RP1 ; main.c:378      ADD16 RP3,RP1
.org 0x407A
    RET ; main.c:379      RET
.org 0x407B
    LDI16 RP1,0x0008 ; main.c:383      LDI16 RP1,8
.org 0x407F
    SUB16 RP3,RP1 ; main.c:384      SUB16 RP3,RP1
.org 0x4081
    LDI16 RP1,0xA000 ; main.c:385      LDI16 RP1,0xA000
.org 0x4085
    CMP16 RP3,RP1 ; main.c:386      CMP16 RP3,RP1
.org 0x4087
    BHS +3 ; main.c:387      BHS +3
.org 0x4089
    JMP 0x5895 ; main.c:388      JMP __frame_fault
.org 0x408C
    LDS16 RP0,[SP+4] ; main.c:389      LDS16 RP0,[SP+4]
.org 0x408F
    STXI [RP3+0],R0 ; main.c:390      STXI [RP3+0],R0
.org 0x4092
    LDS16 RP0,[SP+2] ; main.c:391      LDS16 RP0,[SP+2]
.org 0x4095
    STXI [RP3+1],R0 ; main.c:392      STXI [RP3+1],R0
.org 0x4098
    LD R0,[0x99F7] ; main.c:394      LD R0,[g_focus_0]
.org 0x409C
    LDI R1,0x00 ; main.c:395      LDI R1,0
.org 0x409F
    LDXI R2,[RP3+0] ; main.c:396      LDXI R2,[RP3+0]
.org 0x40A2
    LDI R3,0x00 ; main.c:397      LDI R3,0
.org 0x40A5
    CMP16 RP0,RP1 ; main.c:398      CMP16 RP0,RP1
.org 0x40A7
    BNE +37 ; main.c:399      BNE L_49
.org 0x40A9
    LD R0,[0x99F8] ; main.c:401      LD R0,[g_row_1]
.org 0x40AD
    LDI R1,0x00 ; main.c:402      LDI R1,0
.org 0x40B0
    LDXI R2,[RP3+1] ; main.c:403      LDXI R2,[RP3+1]
.org 0x40B3
    LDI R3,0x00 ; main.c:404      LDI R3,0
.org 0x40B6
    CMP16 RP0,RP1 ; main.c:405      CMP16 RP0,RP1
.org 0x40B8
    LDI16 RP0,0x0001 ; main.c:406      LDI16 RP0,1
.org 0x40BC
    BEQ +4 ; main.c:407      BEQ +4
.org 0x40BE
    LDI16 RP0,0x0000 ; main.c:408      LDI16 RP0,0
.org 0x40C2
    OR R0,R1 ; main.c:409      OR R0,R1
.org 0x40C4
    LDI16 RP0,0x0000 ; main.c:410      LDI16 RP0,0
.org 0x40C8
    BEQ +2 ; main.c:411      BEQ +2
.org 0x40CA
    INC16 RP0 ; main.c:412      INC16 RP0
.org 0x40CC
    JR +4 ; main.c:413      JR L_50
.org 0x40CE
    LDI16 RP0,0x0000 ; main.c:415      LDI16 RP0,0
.org 0x40D2
    OR R0,R1 ; main.c:417      OR R0,R1
.org 0x40D4
    BNE +70 ; main.c:418      BNE L_47
.org 0x40D6
    LD R0,[0x99F9] ; main.c:420      LD R0,[g_source_2]
.org 0x40DA
    LDI R1,0x00 ; main.c:421      LDI R1,0
.org 0x40DD
    LDXI R2,[RP3+0] ; main.c:422      LDXI R2,[RP3+0]
.org 0x40E0
    LDI R3,0x00 ; main.c:423      LDI R3,0
.org 0x40E3
    CMP16 RP0,RP1 ; main.c:424      CMP16 RP0,RP1
.org 0x40E5
    BNE +37 ; main.c:425      BNE L_51
.org 0x40E7
    LD R0,[0x99FA] ; main.c:427      LD R0,[g_source_row_3]
.org 0x40EB
    LDI R1,0x00 ; main.c:428      LDI R1,0
.org 0x40EE
    LDXI R2,[RP3+1] ; main.c:429      LDXI R2,[RP3+1]
.org 0x40F1
    LDI R3,0x00 ; main.c:430      LDI R3,0
.org 0x40F4
    CMP16 RP0,RP1 ; main.c:431      CMP16 RP0,RP1
.org 0x40F6
    LDI16 RP0,0x0001 ; main.c:432      LDI16 RP0,1
.org 0x40FA
    BEQ +4 ; main.c:433      BEQ +4
.org 0x40FC
    LDI16 RP0,0x0000 ; main.c:434      LDI16 RP0,0
.org 0x4100
    OR R0,R1 ; main.c:435      OR R0,R1
.org 0x4102
    LDI16 RP0,0x0000 ; main.c:436      LDI16 RP0,0
.org 0x4106
    BEQ +2 ; main.c:437      BEQ +2
.org 0x4108
    INC16 RP0 ; main.c:438      INC16 RP0
.org 0x410A
    JR +4 ; main.c:439      JR L_52
.org 0x410C
    LDI16 RP0,0x0000 ; main.c:441      LDI16 RP0,0
.org 0x4110
    OR R0,R1 ; main.c:443      OR R0,R1
.org 0x4112
    LDI16 RP0,0x0000 ; main.c:444      LDI16 RP0,0
.org 0x4116
    BEQ +2 ; main.c:445      BEQ +2
.org 0x4118
    INC16 RP0 ; main.c:446      INC16 RP0
.org 0x411A
    JR +4 ; main.c:447      JR L_48
.org 0x411C
    LDI16 RP0,0x0001 ; main.c:449      LDI16 RP0,1
.org 0x4120
    LDI R1,0x00 ; main.c:451      LDI R1,0
.org 0x4123
    JR +4 ; main.c:452      JR L_44
.org 0x4125
    LDI16 RP0,0x0000 ; main.c:454      LDI16 RP0,0
.org 0x4129
    LDI16 RP1,0x0008 ; main.c:456      LDI16 RP1,8
.org 0x412D
    ADD16 RP3,RP1 ; main.c:457      ADD16 RP3,RP1
.org 0x412F
    RET ; main.c:458      RET
.org 0x4130
    LDI16 RP1,0x0010 ; main.c:462      LDI16 RP1,16
.org 0x4134
    SUB16 RP3,RP1 ; main.c:463      SUB16 RP3,RP1
.org 0x4136
    LDI16 RP1,0xA000 ; main.c:464      LDI16 RP1,0xA000
.org 0x413A
    CMP16 RP3,RP1 ; main.c:465      CMP16 RP3,RP1
.org 0x413C
    BHS +3 ; main.c:466      BHS +3
.org 0x413E
    JMP 0x5895 ; main.c:467      JMP __frame_fault
.org 0x4141
    LDS16 RP0,[SP+2] ; main.c:468      LDS16 RP0,[SP+2]
.org 0x4144
    STXI [RP3+0],R0 ; main.c:469      STXI [RP3+0],R0
.org 0x4147
    LDXI R0,[RP3+0] ; main.c:476      LDXI R0,[RP3+0]
.org 0x414A
    LDI R1,0x00 ; main.c:477      LDI R1,0
.org 0x414D
    LDI16 RP1,0x0007 ; main.c:478      LDI16 RP1,0x0007
.org 0x4151
    CMP16 RP0,RP1 ; main.c:479      CMP16 RP0,RP1
.org 0x4153
    BLT +3 ; main.c:480      BLT +3
.org 0x4155
    JMP 0x4428 ; main.c:481      JMP L_60
.org 0x4158
    LDI16 RP0,0x0001 ; main.c:482      LDI16 RP0,0x0001
.org 0x415C
    PUSH16 RP0 ; main.c:483      PUSH16 RP0
.org 0x415E
    LDXI R0,[RP3+0] ; main.c:484      LDXI R0,[RP3+0]
.org 0x4161
    LDI R1,0x00 ; main.c:485      LDI R1,0
.org 0x4164
    MOV16 RP1,RP0 ; main.c:486      MOV16 RP1,RP0
.org 0x4166
    ADD16 RP0,RP0 ; main.c:487      ADD16 RP0,RP0
.org 0x4168
    ADD16 RP0,RP0 ; main.c:488      ADD16 RP0,RP0
.org 0x416A
    ADD16 RP0,RP1 ; main.c:489      ADD16 RP0,RP1
.org 0x416C
    MOV16 RP1,RP0 ; main.c:490      MOV16 RP1,RP0
.org 0x416E
    POP16 RP0 ; main.c:491      POP16 RP0
.org 0x4170
    ADD16 RP0,RP1 ; main.c:492      ADD16 RP0,RP1
.org 0x4172
    LDI R1,0x00 ; main.c:493      LDI R1,0
.org 0x4175
    STXI [RP3+4],R0 ; main.c:494      STXI [RP3+4],R0
.org 0x4178
    LDI16 RP0,0x0009 ; main.c:495      LDI16 RP0,0x0009
.org 0x417C
    LDI R1,0x00 ; main.c:496      LDI R1,0
.org 0x417F
    STXI [RP3+2],R0 ; main.c:497      STXI [RP3+2],R0
.org 0x4182
    LDI16 RP0,0x817C ; main.c:498      LDI16 RP0,c_636F756E74
.org 0x4186
    LDXI R2,[RP3+0] ; main.c:499      LDXI R2,[RP3+0]
.org 0x4189
    LDI R3,0x00 ; main.c:500      LDI R3,0
.org 0x418C
    ADD16 RP0,RP1 ; main.c:501      ADD16 RP0,RP1
.org 0x418E
    LDX R0,[RP0] ; main.c:502      LDX R0,[RP0]
.org 0x4190
    LDI R1,0x00 ; main.c:503      LDI R1,0
.org 0x4193
    OR R0,R1 ; main.c:504      OR R0,R1
.org 0x4195
    LDI16 RP0,0x0000 ; main.c:505      LDI16 RP0,0
.org 0x4199
    BNE +2 ; main.c:506      BNE +2
.org 0x419B
    INC16 RP0 ; main.c:507      INC16 RP0
.org 0x419D
    OR R0,R1 ; main.c:508      OR R0,R1
.org 0x419F
    BEQ +73 ; main.c:509      BEQ L_63
.org 0x41A1
    LDXI R0,[RP3+4] ; main.c:511      LDXI R0,[RP3+4]
.org 0x41A4
    LDI R1,0x00 ; main.c:512      LDI R1,0
.org 0x41A7
    LDI R1,0x00 ; main.c:513      LDI R1,0
.org 0x41AA
    PUSH16 RP0 ; main.c:514      PUSH16 RP0
.org 0x41AC
    LDI16 RP0,0x0009 ; main.c:515      LDI16 RP0,0x0009
.org 0x41B0
    LDI R1,0x00 ; main.c:516      LDI R1,0
.org 0x41B3
    PUSH16 RP0 ; main.c:517      PUSH16 RP0
.org 0x41B5
    LDI16 RP0,0x00FF ; main.c:518      LDI16 RP0,0x00FF
.org 0x41B9
    LDI R1,0x00 ; main.c:519      LDI R1,0
.org 0x41BC
    PUSH16 RP0 ; main.c:520      PUSH16 RP0
.org 0x41BE
    LDXI R0,[RP3+0] ; main.c:521      LDXI R0,[RP3+0]
.org 0x41C1
    LDI R1,0x00 ; main.c:522      LDI R1,0
.org 0x41C4
    LDI R1,0x00 ; main.c:523      LDI R1,0
.org 0x41C7
    PUSH16 RP0 ; main.c:524      PUSH16 RP0
.org 0x41C9
    LDI16 RP0,0x0000 ; main.c:525      LDI16 RP0,0x0000
.org 0x41CD
    LDI R1,0x00 ; main.c:526      LDI R1,0
.org 0x41D0
    PUSH16 RP0 ; main.c:527      PUSH16 RP0
.org 0x41D2
    CALL 0x407B ; main.c:528      CALL fn_marked_60
.org 0x41D5
    ADJSP +4 ; main.c:529      ADJSP +4
.org 0x41D7
    LDI R1,0x00 ; main.c:530      LDI R1,0
.org 0x41DA
    PUSH16 RP0 ; main.c:531      PUSH16 RP0
.org 0x41DC
    LDI16 RP0,0x0001 ; main.c:532      LDI16 RP0,0x0001
.org 0x41E0
    LDI R1,0x00 ; main.c:533      LDI R1,0
.org 0x41E3
    PUSH16 RP0 ; main.c:534      PUSH16 RP0
.org 0x41E5
    CALL 0x328F ; main.c:535      CALL c_6766785F63617264
.org 0x41E8
    ADJSP +10 ; main.c:536      ADJSP +10
.org 0x41EA
    LDI16 RP0,0x0000 ; main.c:538      LDI16 RP0,0x0000
.org 0x41EE
    LDI R1,0x00 ; main.c:539      LDI R1,0
.org 0x41F1
    STXI [RP3+1],R0 ; main.c:540      STXI [RP3+1],R0
.org 0x41F4
    JMP 0x43D3 ; main.c:541      JMP L_69
.org 0x41F7
    LDI16 RP0,0x0009 ; main.c:543      LDI16 RP0,0x0009
.org 0x41FB
    LDXI R2,[RP3+1] ; main.c:544      LDXI R2,[RP3+1]
.org 0x41FE
    LDI R3,0x00 ; main.c:545      LDI R3,0
.org 0x4201
    ADD16 RP0,RP1 ; main.c:546      ADD16 RP0,RP1
.org 0x4203
    LDI R1,0x00 ; main.c:547      LDI R1,0
.org 0x4206
    STXI [RP3+2],R0 ; main.c:548      STXI [RP3+2],R0
.org 0x4209
    LDI16 RP0,0x817C ; main.c:549      LDI16 RP0,c_636F756E74
.org 0x420D
    LDXI R2,[RP3+0] ; main.c:550      LDXI R2,[RP3+0]
.org 0x4210
    LDI R3,0x00 ; main.c:551      LDI R3,0
.org 0x4213
    ADD16 RP0,RP1 ; main.c:552      ADD16 RP0,RP1
.org 0x4215
    LDX R0,[RP0] ; main.c:553      LDX R0,[RP0]
.org 0x4217
    LDI R1,0x00 ; main.c:554      LDI R1,0
.org 0x421A
    LDI16 RP1,0x0011 ; main.c:555      LDI16 RP1,0x0011
.org 0x421E
    CMP16 RP0,RP1 ; main.c:556      CMP16 RP0,RP1
.org 0x4220
    BGT +3 ; main.c:557      BGT +3
.org 0x4222
    JMP 0x42C2 ; main.c:558      JMP L_71
.org 0x4225
    LDXI R0,[RP3+1] ; main.c:559      LDXI R0,[RP3+1]
.org 0x4228
    LDI R1,0x00 ; main.c:560      LDI R1,0
.org 0x422B
    PUSH16 RP0 ; main.c:561      PUSH16 RP0
.org 0x422D
    LDI16 RP0,0x8183 ; main.c:562      LDI16 RP0,c_68696464656E
.org 0x4231
    LDXI R2,[RP3+0] ; main.c:563      LDXI R2,[RP3+0]
.org 0x4234
    LDI R3,0x00 ; main.c:564      LDI R3,0
.org 0x4237
    ADD16 RP0,RP1 ; main.c:565      ADD16 RP0,RP1
.org 0x4239
    LDX R0,[RP0] ; main.c:566      LDX R0,[RP0]
.org 0x423B
    LDI R1,0x00 ; main.c:567      LDI R1,0
.org 0x423E
    MOV16 RP1,RP0 ; main.c:568      MOV16 RP1,RP0
.org 0x4240
    POP16 RP0 ; main.c:569      POP16 RP0
.org 0x4242
    CMP16 RP0,RP1 ; main.c:570      CMP16 RP0,RP1
.org 0x4244
    BGE +40 ; main.c:571      BGE L_74
.org 0x4246
    LDI16 RP0,0x0009 ; main.c:573      LDI16 RP0,0x0009
.org 0x424A
    PUSH16 RP0 ; main.c:574      PUSH16 RP0
.org 0x424C
    LDXI R0,[RP3+1] ; main.c:575      LDXI R0,[RP3+1]
.org 0x424F
    LDI R1,0x00 ; main.c:576      LDI R1,0
.org 0x4252
    TEST R1,R1 ; main.c:577      TEST R1,R1
.org 0x4254
    BPL +6 ; main.c:578      BPL L_76
.org 0x4256
    LDI16 RP1,0x0001 ; main.c:579      LDI16 RP1,1
.org 0x425A
    ADD16 RP0,RP1 ; main.c:580      ADD16 RP0,RP1
.org 0x425C
    SAR R1 ; main.c:582      SAR R1
.org 0x425E
    RCR R0 ; main.c:583      RCR R0
.org 0x4260
    MOV16 RP1,RP0 ; main.c:584      MOV16 RP1,RP0
.org 0x4262
    POP16 RP0 ; main.c:585      POP16 RP0
.org 0x4264
    ADD16 RP0,RP1 ; main.c:586      ADD16 RP0,RP1
.org 0x4266
    LDI R1,0x00 ; main.c:587      LDI R1,0
.org 0x4269
    STXI [RP3+2],R0 ; main.c:588      STXI [RP3+2],R0
.org 0x426C
    JR +84 ; main.c:589      JR L_75
.org 0x426E
    LDI16 RP0,0x0009 ; main.c:591      LDI16 RP0,0x0009
.org 0x4272
    PUSH16 RP0 ; main.c:592      PUSH16 RP0
.org 0x4274
    LDI16 RP0,0x8183 ; main.c:593      LDI16 RP0,c_68696464656E
.org 0x4278
    LDXI R2,[RP3+0] ; main.c:594      LDXI R2,[RP3+0]
.org 0x427B
    LDI R3,0x00 ; main.c:595      LDI R3,0
.org 0x427E
    ADD16 RP0,RP1 ; main.c:596      ADD16 RP0,RP1
.org 0x4280
    LDX R0,[RP0] ; main.c:597      LDX R0,[RP0]
.org 0x4282
    LDI R1,0x00 ; main.c:598      LDI R1,0
.org 0x4285
    INC16 RP0 ; main.c:599      INC16 RP0
.org 0x4287
    TEST R1,R1 ; main.c:600      TEST R1,R1
.org 0x4289
    BPL +6 ; main.c:601      BPL L_77
.org 0x428B
    LDI16 RP1,0x0001 ; main.c:602      LDI16 RP1,1
.org 0x428F
    ADD16 RP0,RP1 ; main.c:603      ADD16 RP0,RP1
.org 0x4291
    SAR R1 ; main.c:605      SAR R1
.org 0x4293
    RCR R0 ; main.c:606      RCR R0
.org 0x4295
    MOV16 RP1,RP0 ; main.c:607      MOV16 RP1,RP0
.org 0x4297
    POP16 RP0 ; main.c:608      POP16 RP0
.org 0x4299
    ADD16 RP0,RP1 ; main.c:609      ADD16 RP0,RP1
.org 0x429B
    LDXI R2,[RP3+1] ; main.c:610      LDXI R2,[RP3+1]
.org 0x429E
    LDI R3,0x00 ; main.c:611      LDI R3,0
.org 0x42A1
    ADD16 RP0,RP1 ; main.c:612      ADD16 RP0,RP1
.org 0x42A3
    PUSH16 RP0 ; main.c:613      PUSH16 RP0
.org 0x42A5
    LDI16 RP0,0x8183 ; main.c:614      LDI16 RP0,c_68696464656E
.org 0x42A9
    LDXI R2,[RP3+0] ; main.c:615      LDXI R2,[RP3+0]
.org 0x42AC
    LDI R3,0x00 ; main.c:616      LDI R3,0
.org 0x42AF
    ADD16 RP0,RP1 ; main.c:617      ADD16 RP0,RP1
.org 0x42B1
    LDX R0,[RP0] ; main.c:618      LDX R0,[RP0]
.org 0x42B3
    LDI R1,0x00 ; main.c:619      LDI R1,0
.org 0x42B6
    MOV16 RP1,RP0 ; main.c:620      MOV16 RP1,RP0
.org 0x42B8
    POP16 RP0 ; main.c:621      POP16 RP0
.org 0x42BA
    SUB16 RP0,RP1 ; main.c:622      SUB16 RP0,RP1
.org 0x42BC
    LDI R1,0x00 ; main.c:623      LDI R1,0
.org 0x42BF
    STXI [RP3+2],R0 ; main.c:624      STXI [RP3+2],R0
.org 0x42C2
    LDXI R0,[RP3+2] ; main.c:628      LDXI R0,[RP3+2]
.org 0x42C5
    LDI R1,0x00 ; main.c:629      LDI R1,0
.org 0x42C8
    LDI16 RP1,0x0019 ; main.c:630      LDI16 RP1,0x0019
.org 0x42CC
    CMP16 RP0,RP1 ; main.c:631      CMP16 RP0,RP1
.org 0x42CE
    BLE +10 ; main.c:632      BLE L_78
.org 0x42D0
    LDI16 RP0,0x0019 ; main.c:634      LDI16 RP0,0x0019
.org 0x42D4
    LDI R1,0x00 ; main.c:635      LDI R1,0
.org 0x42D7
    STXI [RP3+2],R0 ; main.c:636      STXI [RP3+2],R0
.org 0x42DA
    LDI16 RP0,0x00FE ; main.c:638      LDI16 RP0,0x00FE
.org 0x42DE
    LDI R1,0x00 ; main.c:639      LDI R1,0
.org 0x42E1
    STXI [RP3+3],R0 ; main.c:640      STXI [RP3+3],R0
.org 0x42E4
    LDXI R0,[RP3+1] ; main.c:641      LDXI R0,[RP3+1]
.org 0x42E7
    LDI R1,0x00 ; main.c:642      LDI R1,0
.org 0x42EA
    PUSH16 RP0 ; main.c:643      PUSH16 RP0
.org 0x42EC
    LDI16 RP0,0x8183 ; main.c:644      LDI16 RP0,c_68696464656E
.org 0x42F0
    LDXI R2,[RP3+0] ; main.c:645      LDXI R2,[RP3+0]
.org 0x42F3
    LDI R3,0x00 ; main.c:646      LDI R3,0
.org 0x42F6
    ADD16 RP0,RP1 ; main.c:647      ADD16 RP0,RP1
.org 0x42F8
    LDX R0,[RP0] ; main.c:648      LDX R0,[RP0]
.org 0x42FA
    LDI R1,0x00 ; main.c:649      LDI R1,0
.org 0x42FD
    MOV16 RP1,RP0 ; main.c:650      MOV16 RP1,RP0
.org 0x42FF
    POP16 RP0 ; main.c:651      POP16 RP0
.org 0x4301
    CMP16 RP0,RP1 ; main.c:652      CMP16 RP0,RP1
.org 0x4303
    BLT +44 ; main.c:653      BLT L_80
.org 0x4305
    LDI16 RP0,0x8010 ; main.c:655      LDI16 RP0,c_6361726473
.org 0x4309
    PUSH16 RP0 ; main.c:656      PUSH16 RP0
.org 0x430B
    LDXI R0,[RP3+0] ; main.c:657      LDXI R0,[RP3+0]
.org 0x430E
    LDI R1,0x00 ; main.c:658      LDI R1,0
.org 0x4311
    LDI16 RP1,0x0034 ; main.c:659      LDI16 RP1,0x0034
.org 0x4315
    CALL 0x5898 ; main.c:660      CALL __mul
.org 0x4318
    LDXI R2,[RP3+1] ; main.c:661      LDXI R2,[RP3+1]
.org 0x431B
    LDI R3,0x00 ; main.c:662      LDI R3,0
.org 0x431E
    ADD16 RP0,RP1 ; main.c:663      ADD16 RP0,RP1
.org 0x4320
    MOV16 RP1,RP0 ; main.c:664      MOV16 RP1,RP0
.org 0x4322
    POP16 RP0 ; main.c:665      POP16 RP0
.org 0x4324
    ADD16 RP0,RP1 ; main.c:666      ADD16 RP0,RP1
.org 0x4326
    LDX R0,[RP0] ; main.c:667      LDX R0,[RP0]
.org 0x4328
    LDI R1,0x00 ; main.c:668      LDI R1,0
.org 0x432B
    LDI R1,0x00 ; main.c:669      LDI R1,0
.org 0x432E
    STXI [RP3+3],R0 ; main.c:670      STXI [RP3+3],R0
.org 0x4331
    LDXI R0,[RP3+4] ; main.c:672      LDXI R0,[RP3+4]
.org 0x4334
    LDI R1,0x00 ; main.c:673      LDI R1,0
.org 0x4337
    LDI R1,0x00 ; main.c:674      LDI R1,0
.org 0x433A
    PUSH16 RP0 ; main.c:675      PUSH16 RP0
.org 0x433C
    LDXI R0,[RP3+2] ; main.c:676      LDXI R0,[RP3+2]
.org 0x433F
    LDI R1,0x00 ; main.c:677      LDI R1,0
.org 0x4342
    LDI R1,0x00 ; main.c:678      LDI R1,0
.org 0x4345
    PUSH16 RP0 ; main.c:679      PUSH16 RP0
.org 0x4347
    LDXI R0,[RP3+3] ; main.c:680      LDXI R0,[RP3+3]
.org 0x434A
    LDI R1,0x00 ; main.c:681      LDI R1,0
.org 0x434D
    LDI R1,0x00 ; main.c:682      LDI R1,0
.org 0x4350
    PUSH16 RP0 ; main.c:683      PUSH16 RP0
.org 0x4352
    LDXI R0,[RP3+0] ; main.c:684      LDXI R0,[RP3+0]
.org 0x4355
    LDI R1,0x00 ; main.c:685      LDI R1,0
.org 0x4358
    LDI R1,0x00 ; main.c:686      LDI R1,0
.org 0x435B
    PUSH16 RP0 ; main.c:687      PUSH16 RP0
.org 0x435D
    LDXI R0,[RP3+1] ; main.c:688      LDXI R0,[RP3+1]
.org 0x4360
    LDI R1,0x00 ; main.c:689      LDI R1,0
.org 0x4363
    LDI R1,0x00 ; main.c:690      LDI R1,0
.org 0x4366
    PUSH16 RP0 ; main.c:691      PUSH16 RP0
.org 0x4368
    CALL 0x407B ; main.c:692      CALL fn_marked_60
.org 0x436B
    ADJSP +4 ; main.c:693      ADJSP +4
.org 0x436D
    LDI R1,0x00 ; main.c:694      LDI R1,0
.org 0x4370
    PUSH16 RP0 ; main.c:695      PUSH16 RP0
.org 0x4372
    LDXI R0,[RP3+1] ; main.c:696      LDXI R0,[RP3+1]
.org 0x4375
    LDI R1,0x00 ; main.c:697      LDI R1,0
.org 0x4378
    PUSH16 RP0 ; main.c:698      PUSH16 RP0
.org 0x437A
    LDI16 RP0,0x817C ; main.c:699      LDI16 RP0,c_636F756E74
.org 0x437E
    LDXI R2,[RP3+0] ; main.c:700      LDXI R2,[RP3+0]
.org 0x4381
    LDI R3,0x00 ; main.c:701      LDI R3,0
.org 0x4384
    ADD16 RP0,RP1 ; main.c:702      ADD16 RP0,RP1
.org 0x4386
    LDX R0,[RP0] ; main.c:703      LDX R0,[RP0]
.org 0x4388
    LDI R1,0x00 ; main.c:704      LDI R1,0
.org 0x438B
    DEC16 RP0 ; main.c:705      DEC16 RP0
.org 0x438D
    MOV16 RP1,RP0 ; main.c:706      MOV16 RP1,RP0
.org 0x438F
    POP16 RP0 ; main.c:707      POP16 RP0
.org 0x4391
    CMP16 RP0,RP1 ; main.c:708      CMP16 RP0,RP1
.org 0x4393
    BNE +34 ; main.c:709      BNE L_82
.org 0x4395
    LDXI R0,[RP3+2] ; main.c:711      LDXI R0,[RP3+2]
.org 0x4398
    LDI R1,0x00 ; main.c:712      LDI R1,0
.org 0x439B
    LDI16 RP1,0x0019 ; main.c:713      LDI16 RP1,0x0019
.org 0x439F
    CMP16 RP0,RP1 ; main.c:714      CMP16 RP0,RP1
.org 0x43A1
    LDI16 RP0,0x0001 ; main.c:715      LDI16 RP0,1
.org 0x43A5
    BLT +4 ; main.c:716      BLT +4
.org 0x43A7
    LDI16 RP0,0x0000 ; main.c:717      LDI16 RP0,0
.org 0x43AB
    OR R0,R1 ; main.c:718      OR R0,R1
.org 0x43AD
    LDI16 RP0,0x0000 ; main.c:719      LDI16 RP0,0
.org 0x43B1
    BEQ +2 ; main.c:720      BEQ +2
.org 0x43B3
    INC16 RP0 ; main.c:721      INC16 RP0
.org 0x43B5
    JR +4 ; main.c:722      JR L_83
.org 0x43B7
    LDI16 RP0,0x0000 ; main.c:724      LDI16 RP0,0
.org 0x43BB
    LDI R1,0x00 ; main.c:726      LDI R1,0
.org 0x43BE
    PUSH16 RP0 ; main.c:727      PUSH16 RP0
.org 0x43C0
    CALL 0x328F ; main.c:728      CALL c_6766785F63617264
.org 0x43C3
    ADJSP +10 ; main.c:729      ADJSP +10
.org 0x43C5
    LDXI R0,[RP3+1] ; main.c:732      LDXI R0,[RP3+1]
.org 0x43C8
    LDI R1,0x00 ; main.c:733      LDI R1,0
.org 0x43CB
    INC16 RP0 ; main.c:734      INC16 RP0
.org 0x43CD
    LDI R1,0x00 ; main.c:735      LDI R1,0
.org 0x43D0
    STXI [RP3+1],R0 ; main.c:736      STXI [RP3+1],R0
.org 0x43D3
    LDXI R0,[RP3+1] ; main.c:738      LDXI R0,[RP3+1]
.org 0x43D6
    LDI R1,0x00 ; main.c:739      LDI R1,0
.org 0x43D9
    PUSH16 RP0 ; main.c:740      PUSH16 RP0
.org 0x43DB
    LDI16 RP0,0x817C ; main.c:741      LDI16 RP0,c_636F756E74
.org 0x43DF
    LDXI R2,[RP3+0] ; main.c:742      LDXI R2,[RP3+0]
.org 0x43E2
    LDI R3,0x00 ; main.c:743      LDI R3,0
.org 0x43E5
    ADD16 RP0,RP1 ; main.c:744      ADD16 RP0,RP1
.org 0x43E7
    LDX R0,[RP0] ; main.c:745      LDX R0,[RP0]
.org 0x43E9
    LDI R1,0x00 ; main.c:746      LDI R1,0
.org 0x43EC
    MOV16 RP1,RP0 ; main.c:747      MOV16 RP1,RP0
.org 0x43EE
    POP16 RP0 ; main.c:748      POP16 RP0
.org 0x43F0
    CMP16 RP0,RP1 ; main.c:749      CMP16 RP0,RP1
.org 0x43F2
    BGE +3 ; main.c:750      BGE +3
.org 0x43F4
    JMP 0x41F7 ; main.c:751      JMP L_66
.org 0x43F7
    LDXI R0,[RP3+2] ; main.c:754      LDXI R0,[RP3+2]
.org 0x43FA
    LDI R1,0x00 ; main.c:755      LDI R1,0
.org 0x43FD
    LDI16 RP1,0x0019 ; main.c:756      LDI16 RP1,0x0019
.org 0x4401
    CMP16 RP0,RP1 ; main.c:757      CMP16 RP0,RP1
.org 0x4403
    BGE +14 ; main.c:758      BGE L_84
.org 0x4405
    LDXI R0,[RP3+2] ; main.c:760      LDXI R0,[RP3+2]
.org 0x4408
    LDI R1,0x00 ; main.c:761      LDI R1,0
.org 0x440B
    LDI16 RP1,0x0006 ; main.c:762      LDI16 RP1,0x0006
.org 0x440F
    SUB16 RP0,RP1 ; main.c:763      SUB16 RP0,RP1
.org 0x4411
    JR +12 ; main.c:764      JR L_85
.org 0x4413
    LDXI R0,[RP3+2] ; main.c:766      LDXI R0,[RP3+2]
.org 0x4416
    LDI R1,0x00 ; main.c:767      LDI R1,0
.org 0x4419
    LDI16 RP1,0x0008 ; main.c:768      LDI16 RP1,0x0008
.org 0x441D
    SUB16 RP0,RP1 ; main.c:769      SUB16 RP0,RP1
.org 0x441F
    LDI R1,0x00 ; main.c:771      LDI R1,0
.org 0x4422
    JMP 0x45E9 ; main.c:772      JMP L_53
.org 0x4425
    JMP 0x45DC ; main.c:774      JMP L_61
.org 0x4428
    LDXI R0,[RP3+0] ; main.c:777      LDXI R0,[RP3+0]
.org 0x442B
    LDI R1,0x00 ; main.c:778      LDI R1,0
.org 0x442E
    LDI16 RP1,0x0007 ; main.c:779      LDI16 RP1,0x0007
.org 0x4432
    CMP16 RP0,RP1 ; main.c:780      CMP16 RP0,RP1
.org 0x4434
    BNE +89 ; main.c:781      BNE L_86
.org 0x4436
    LDI16 RP0,0x0001 ; main.c:783      LDI16 RP0,0x0001
.org 0x443A
    LDI R1,0x00 ; main.c:784      LDI R1,0
.org 0x443D
    PUSH16 RP0 ; main.c:785      PUSH16 RP0
.org 0x443F
    LDI16 RP0,0x0003 ; main.c:786      LDI16 RP0,0x0003
.org 0x4443
    LDI R1,0x00 ; main.c:787      LDI R1,0
.org 0x4446
    PUSH16 RP0 ; main.c:788      PUSH16 RP0
.org 0x4448
    LD R0,[0x81F2] ; main.c:789      LD R0,[c_6E73]
.org 0x444C
    LDI R1,0x00 ; main.c:790      LDI R1,0
.org 0x444F
    OR R0,R1 ; main.c:791      OR R0,R1
.org 0x4451
    BEQ +6 ; main.c:792      BEQ L_88
.org 0x4453
    LDI16 RP0,0x00FE ; main.c:794      LDI16 RP0,0x00FE
.org 0x4457
    JR +4 ; main.c:795      JR L_89
.org 0x4459
    LDI16 RP0,0x00FF ; main.c:797      LDI16 RP0,0x00FF
.org 0x445D
    LDI R1,0x00 ; main.c:799      LDI R1,0
.org 0x4460
    PUSH16 RP0 ; main.c:800      PUSH16 RP0
.org 0x4462
    LDI16 RP0,0x0007 ; main.c:801      LDI16 RP0,0x0007
.org 0x4466
    LDI R1,0x00 ; main.c:802      LDI R1,0
.org 0x4469
    PUSH16 RP0 ; main.c:803      PUSH16 RP0
.org 0x446B
    LDI16 RP0,0x0000 ; main.c:804      LDI16 RP0,0x0000
.org 0x446F
    LDI R1,0x00 ; main.c:805      LDI R1,0
.org 0x4472
    PUSH16 RP0 ; main.c:806      PUSH16 RP0
.org 0x4474
    CALL 0x407B ; main.c:807      CALL fn_marked_60
.org 0x4477
    ADJSP +4 ; main.c:808      ADJSP +4
.org 0x4479
    LDI R1,0x00 ; main.c:809      LDI R1,0
.org 0x447C
    PUSH16 RP0 ; main.c:810      PUSH16 RP0
.org 0x447E
    LDI16 RP0,0x0001 ; main.c:811      LDI16 RP0,0x0001
.org 0x4482
    LDI R1,0x00 ; main.c:812      LDI R1,0
.org 0x4485
    PUSH16 RP0 ; main.c:813      PUSH16 RP0
.org 0x4487
    CALL 0x328F ; main.c:814      CALL c_6766785F63617264
.org 0x448A
    ADJSP +10 ; main.c:815      ADJSP +10
.org 0x448C
    JMP 0x45DC ; main.c:816      JMP L_87
.org 0x448F
    LDXI R0,[RP3+0] ; main.c:819      LDXI R0,[RP3+0]
.org 0x4492
    LDI R1,0x00 ; main.c:820      LDI R1,0
.org 0x4495
    LDI16 RP1,0x0008 ; main.c:821      LDI16 RP1,0x0008
.org 0x4499
    CMP16 RP0,RP1 ; main.c:822      CMP16 RP0,RP1
.org 0x449B
    BNE +111 ; main.c:823      BNE L_90
.org 0x449D
    LDI16 RP0,0x0007 ; main.c:825      LDI16 RP0,0x0007
.org 0x44A1
    LDI R1,0x00 ; main.c:826      LDI R1,0
.org 0x44A4
    PUSH16 RP0 ; main.c:827      PUSH16 RP0
.org 0x44A6
    LDI16 RP0,0x0003 ; main.c:828      LDI16 RP0,0x0003
.org 0x44AA
    LDI R1,0x00 ; main.c:829      LDI R1,0
.org 0x44AD
    PUSH16 RP0 ; main.c:830      PUSH16 RP0
.org 0x44AF
    LD R0,[0x81F3] ; main.c:831      LD R0,[c_6E77]
.org 0x44B3
    LDI R1,0x00 ; main.c:832      LDI R1,0
.org 0x44B6
    OR R0,R1 ; main.c:833      OR R0,R1
.org 0x44B8
    BEQ +28 ; main.c:834      BEQ L_92
.org 0x44BA
    LDI16 RP0,0x81BE ; main.c:836      LDI16 RP0,c_7761737465
.org 0x44BE
    PUSH16 RP0 ; main.c:837      PUSH16 RP0
.org 0x44C0
    LD R0,[0x81F3] ; main.c:838      LD R0,[c_6E77]
.org 0x44C4
    LDI R1,0x00 ; main.c:839      LDI R1,0
.org 0x44C7
    DEC16 RP0 ; main.c:840      DEC16 RP0
.org 0x44C9
    MOV16 RP1,RP0 ; main.c:841      MOV16 RP1,RP0
.org 0x44CB
    POP16 RP0 ; main.c:842      POP16 RP0
.org 0x44CD
    ADD16 RP0,RP1 ; main.c:843      ADD16 RP0,RP1
.org 0x44CF
    LDX R0,[RP0] ; main.c:844      LDX R0,[RP0]
.org 0x44D1
    LDI R1,0x00 ; main.c:845      LDI R1,0
.org 0x44D4
    JR +4 ; main.c:846      JR L_93
.org 0x44D6
    LDI16 RP0,0x00FF ; main.c:848      LDI16 RP0,0x00FF
.org 0x44DA
    LDI R1,0x00 ; main.c:850      LDI R1,0
.org 0x44DD
    PUSH16 RP0 ; main.c:851      PUSH16 RP0
.org 0x44DF
    LDI16 RP0,0x0008 ; main.c:852      LDI16 RP0,0x0008
.org 0x44E3
    LDI R1,0x00 ; main.c:853      LDI R1,0
.org 0x44E6
    PUSH16 RP0 ; main.c:854      PUSH16 RP0
.org 0x44E8
    LDI16 RP0,0x0000 ; main.c:855      LDI16 RP0,0x0000
.org 0x44EC
    LDI R1,0x00 ; main.c:856      LDI R1,0
.org 0x44EF
    PUSH16 RP0 ; main.c:857      PUSH16 RP0
.org 0x44F1
    CALL 0x407B ; main.c:858      CALL fn_marked_60
.org 0x44F4
    ADJSP +4 ; main.c:859      ADJSP +4
.org 0x44F6
    LDI R1,0x00 ; main.c:860      LDI R1,0
.org 0x44F9
    PUSH16 RP0 ; main.c:861      PUSH16 RP0
.org 0x44FB
    LDI16 RP0,0x0001 ; main.c:862      LDI16 RP0,0x0001
.org 0x44FF
    LDI R1,0x00 ; main.c:863      LDI R1,0
.org 0x4502
    PUSH16 RP0 ; main.c:864      PUSH16 RP0
.org 0x4504
    CALL 0x328F ; main.c:865      CALL c_6766785F63617264
.org 0x4507
    ADJSP +10 ; main.c:866      ADJSP +10
.org 0x4509
    JMP 0x45DC ; main.c:867      JMP L_91
.org 0x450C
    LDI16 RP0,0x00FF ; main.c:870      LDI16 RP0,0x00FF
.org 0x4510
    LDI R1,0x00 ; main.c:871      LDI R1,0
.org 0x4513
    STXI [RP3+3],R0 ; main.c:872      STXI [RP3+3],R0
.org 0x4516
    LDI16 RP0,0x81F4 ; main.c:873      LDI16 RP0,c_666F756E646174696F6E
.org 0x451A
    PUSH16 RP0 ; main.c:874      PUSH16 RP0
.org 0x451C
    LDXI R0,[RP3+0] ; main.c:875      LDXI R0,[RP3+0]
.org 0x451F
    LDI R1,0x00 ; main.c:876      LDI R1,0
.org 0x4522
    LDI16 RP1,0x0009 ; main.c:877      LDI16 RP1,0x0009
.org 0x4526
    SUB16 RP0,RP1 ; main.c:878      SUB16 RP0,RP1
.org 0x4528
    MOV16 RP1,RP0 ; main.c:879      MOV16 RP1,RP0
.org 0x452A
    POP16 RP0 ; main.c:880      POP16 RP0
.org 0x452C
    ADD16 RP0,RP1 ; main.c:881      ADD16 RP0,RP1
.org 0x452E
    LDX R0,[RP0] ; main.c:882      LDX R0,[RP0]
.org 0x4530
    LDI R1,0x00 ; main.c:883      LDI R1,0
.org 0x4533
    OR R0,R1 ; main.c:884      OR R0,R1
.org 0x4535
    BEQ +64 ; main.c:885      BEQ L_95
.org 0x4537
    LDXI R0,[RP3+0] ; main.c:887      LDXI R0,[RP3+0]
.org 0x453A
    LDI R1,0x00 ; main.c:888      LDI R1,0
.org 0x453D
    LDI16 RP1,0x0009 ; main.c:889      LDI16 RP1,0x0009
.org 0x4541
    SUB16 RP0,RP1 ; main.c:890      SUB16 RP0,RP1
.org 0x4543
    LDI16 RP1,0x000D ; main.c:891      LDI16 RP1,0x000D
.org 0x4547
    CALL 0x5898 ; main.c:892      CALL __mul
.org 0x454A
    PUSH16 RP0 ; main.c:893      PUSH16 RP0
.org 0x454C
    LDI16 RP0,0x81F4 ; main.c:894      LDI16 RP0,c_666F756E646174696F6E
.org 0x4550
    PUSH16 RP0 ; main.c:895      PUSH16 RP0
.org 0x4552
    LDXI R0,[RP3+0] ; main.c:896      LDXI R0,[RP3+0]
.org 0x4555
    LDI R1,0x00 ; main.c:897      LDI R1,0
.org 0x4558
    LDI16 RP1,0x0009 ; main.c:898      LDI16 RP1,0x0009
.org 0x455C
    SUB16 RP0,RP1 ; main.c:899      SUB16 RP0,RP1
.org 0x455E
    MOV16 RP1,RP0 ; main.c:900      MOV16 RP1,RP0
.org 0x4560
    POP16 RP0 ; main.c:901      POP16 RP0
.org 0x4562
    ADD16 RP0,RP1 ; main.c:902      ADD16 RP0,RP1
.org 0x4564
    LDX R0,[RP0] ; main.c:903      LDX R0,[RP0]
.org 0x4566
    LDI R1,0x00 ; main.c:904      LDI R1,0
.org 0x4569
    MOV16 RP1,RP0 ; main.c:905      MOV16 RP1,RP0
.org 0x456B
    POP16 RP0 ; main.c:906      POP16 RP0
.org 0x456D
    ADD16 RP0,RP1 ; main.c:907      ADD16 RP0,RP1
.org 0x456F
    DEC16 RP0 ; main.c:908      DEC16 RP0
.org 0x4571
    LDI R1,0x00 ; main.c:909      LDI R1,0
.org 0x4574
    STXI [RP3+3],R0 ; main.c:910      STXI [RP3+3],R0
.org 0x4577
    LDI16 RP0,0x0011 ; main.c:912      LDI16 RP0,0x0011
.org 0x457B
    PUSH16 RP0 ; main.c:913      PUSH16 RP0
.org 0x457D
    LDXI R0,[RP3+0] ; main.c:914      LDXI R0,[RP3+0]
.org 0x4580
    LDI R1,0x00 ; main.c:915      LDI R1,0
.org 0x4583
    LDI16 RP1,0x0009 ; main.c:916      LDI16 RP1,0x0009
.org 0x4587
    SUB16 RP0,RP1 ; main.c:917      SUB16 RP0,RP1
.org 0x4589
    MOV16 RP1,RP0 ; main.c:918      MOV16 RP1,RP0
.org 0x458B
    ADD16 RP0,RP0 ; main.c:919      ADD16 RP0,RP0
.org 0x458D
    ADD16 RP0,RP0 ; main.c:920      ADD16 RP0,RP0
.org 0x458F
    ADD16 RP0,RP1 ; main.c:921      ADD16 RP0,RP1
.org 0x4591
    MOV16 RP1,RP0 ; main.c:922      MOV16 RP1,RP0
.org 0x4593
    POP16 RP0 ; main.c:923      POP16 RP0
.org 0x4595
    ADD16 RP0,RP1 ; main.c:924      ADD16 RP0,RP1
.org 0x4597
    LDI R1,0x00 ; main.c:925      LDI R1,0
.org 0x459A
    PUSH16 RP0 ; main.c:926      PUSH16 RP0
.org 0x459C
    LDI16 RP0,0x0003 ; main.c:927      LDI16 RP0,0x0003
.org 0x45A0
    LDI R1,0x00 ; main.c:928      LDI R1,0
.org 0x45A3
    PUSH16 RP0 ; main.c:929      PUSH16 RP0
.org 0x45A5
    LDXI R0,[RP3+3] ; main.c:930      LDXI R0,[RP3+3]
.org 0x45A8
    LDI R1,0x00 ; main.c:931      LDI R1,0
.org 0x45AB
    LDI R1,0x00 ; main.c:932      LDI R1,0
.org 0x45AE
    PUSH16 RP0 ; main.c:933      PUSH16 RP0
.org 0x45B0
    LDXI R0,[RP3+0] ; main.c:934      LDXI R0,[RP3+0]
.org 0x45B3
    LDI R1,0x00 ; main.c:935      LDI R1,0
.org 0x45B6
    LDI R1,0x00 ; main.c:936      LDI R1,0
.org 0x45B9
    PUSH16 RP0 ; main.c:937      PUSH16 RP0
.org 0x45BB
    LDI16 RP0,0x0000 ; main.c:938      LDI16 RP0,0x0000
.org 0x45BF
    LDI R1,0x00 ; main.c:939      LDI R1,0
.org 0x45C2
    PUSH16 RP0 ; main.c:940      PUSH16 RP0
.org 0x45C4
    CALL 0x407B ; main.c:941      CALL fn_marked_60
.org 0x45C7
    ADJSP +4 ; main.c:942      ADJSP +4
.org 0x45C9
    LDI R1,0x00 ; main.c:943      LDI R1,0
.org 0x45CC
    PUSH16 RP0 ; main.c:944      PUSH16 RP0
.org 0x45CE
    LDI16 RP0,0x0001 ; main.c:945      LDI16 RP0,0x0001
.org 0x45D2
    LDI R1,0x00 ; main.c:946      LDI R1,0
.org 0x45D5
    PUSH16 RP0 ; main.c:947      PUSH16 RP0
.org 0x45D7
    CALL 0x328F ; main.c:948      CALL c_6766785F63617264
.org 0x45DA
    ADJSP +10 ; main.c:949      ADJSP +10
.org 0x45DC
    LDI16 RP0,0x0003 ; main.c:955      LDI16 RP0,0x0003
.org 0x45E0
    LDI R1,0x00 ; main.c:956      LDI R1,0
.org 0x45E3
    JR +4 ; main.c:957      JR L_53
.org 0x45E5
    LDI16 RP0,0x0000 ; main.c:959      LDI16 RP0,0
.org 0x45E9
    LDI16 RP1,0x0010 ; main.c:961      LDI16 RP1,16
.org 0x45ED
    ADD16 RP3,RP1 ; main.c:962      ADD16 RP3,RP1
.org 0x45EF
    RET ; main.c:963      RET
.org 0x45F0
    LDI16 RP1,0x000E ; main.c:967      LDI16 RP1,14
.org 0x45F4
    SUB16 RP3,RP1 ; main.c:968      SUB16 RP3,RP1
.org 0x45F6
    LDI16 RP1,0xA000 ; main.c:969      LDI16 RP1,0xA000
.org 0x45FA
    CMP16 RP3,RP1 ; main.c:970      CMP16 RP3,RP1
.org 0x45FC
    BHS +3 ; main.c:971      BHS +3
.org 0x45FE
    JMP 0x5895 ; main.c:972      JMP __frame_fault
.org 0x4601
    CALL 0x1FB1 ; main.c:974      CALL c_776F6E
.org 0x4604
    OR R0,R1 ; main.c:975      OR R0,R1
.org 0x4606
    BEQ +41 ; main.c:976      BEQ L_100
.org 0x4608
    LDI16 RP0,0x0000 ; main.c:978      LDI16 RP0,0x0000
.org 0x460C
    LDI R1,0x00 ; main.c:979      LDI R1,0
.org 0x460F
    PUSH16 RP0 ; main.c:980      PUSH16 RP0
.org 0x4611
    LDI16 RP0,0x001B ; main.c:981      LDI16 RP0,0x001B
.org 0x4615
    LDI R1,0x00 ; main.c:982      LDI R1,0
.org 0x4618
    PUSH16 RP0 ; main.c:983      PUSH16 RP0
.org 0x461A
    LDI16 RP0,0x0000 ; main.c:984      LDI16 RP0,0x0000
.org 0x461E
    LDI R1,0x00 ; main.c:985      LDI R1,0
.org 0x4621
    PUSH16 RP0 ; main.c:986      PUSH16 RP0
.org 0x4623
    LDI16 RP0,0x590E ; main.c:987      LDI16 RP0,str_0
.org 0x4627
    PUSH16 RP0 ; main.c:988      PUSH16 RP0
.org 0x4629
    CALL 0x2E58 ; main.c:989      CALL c_6766785F74657874
.org 0x462C
    ADJSP +8 ; main.c:990      ADJSP +8
.org 0x462E
    JMP 0x47A5 ; main.c:991      JMP L_101
.org 0x4631
    LD R0,[0x99FD] ; main.c:993      LD R0,[g_notice_6]
.org 0x4635
    LDI R1,0x00 ; main.c:994      LDI R1,0
.org 0x4638
    LDI16 RP1,0x0001 ; main.c:995      LDI16 RP1,0x0001
.org 0x463C
    CMP16 RP0,RP1 ; main.c:996      CMP16 RP0,RP1
.org 0x463E
    BNE +41 ; main.c:997      BNE L_102
.org 0x4640
    LDI16 RP0,0x0000 ; main.c:999      LDI16 RP0,0x0000
.org 0x4644
    LDI R1,0x00 ; main.c:1000      LDI R1,0
.org 0x4647
    PUSH16 RP0 ; main.c:1001      PUSH16 RP0
.org 0x4649
    LDI16 RP0,0x001B ; main.c:1002      LDI16 RP0,0x001B
.org 0x464D
    LDI R1,0x00 ; main.c:1003      LDI R1,0
.org 0x4650
    PUSH16 RP0 ; main.c:1004      PUSH16 RP0
.org 0x4652
    LDI16 RP0,0x0000 ; main.c:1005      LDI16 RP0,0x0000
.org 0x4656
    LDI R1,0x00 ; main.c:1006      LDI R1,0
.org 0x4659
    PUSH16 RP0 ; main.c:1007      PUSH16 RP0
.org 0x465B
    LDI16 RP0,0x5923 ; main.c:1008      LDI16 RP0,str_1
.org 0x465F
    PUSH16 RP0 ; main.c:1009      PUSH16 RP0
.org 0x4661
    CALL 0x2E58 ; main.c:1010      CALL c_6766785F74657874
.org 0x4664
    ADJSP +8 ; main.c:1011      ADJSP +8
.org 0x4666
    JMP 0x47A5 ; main.c:1012      JMP L_103
.org 0x4669
    LD R0,[0x99FD] ; main.c:1014      LD R0,[g_notice_6]
.org 0x466D
    LDI R1,0x00 ; main.c:1015      LDI R1,0
.org 0x4670
    LDI16 RP1,0x0002 ; main.c:1016      LDI16 RP1,0x0002
.org 0x4674
    CMP16 RP0,RP1 ; main.c:1017      CMP16 RP0,RP1
.org 0x4676
    BNE +41 ; main.c:1018      BNE L_104
.org 0x4678
    LDI16 RP0,0x0000 ; main.c:1020      LDI16 RP0,0x0000
.org 0x467C
    LDI R1,0x00 ; main.c:1021      LDI R1,0
.org 0x467F
    PUSH16 RP0 ; main.c:1022      PUSH16 RP0
.org 0x4681
    LDI16 RP0,0x001B ; main.c:1023      LDI16 RP0,0x001B
.org 0x4685
    LDI R1,0x00 ; main.c:1024      LDI R1,0
.org 0x4688
    PUSH16 RP0 ; main.c:1025      PUSH16 RP0
.org 0x468A
    LDI16 RP0,0x0000 ; main.c:1026      LDI16 RP0,0x0000
.org 0x468E
    LDI R1,0x00 ; main.c:1027      LDI R1,0
.org 0x4691
    PUSH16 RP0 ; main.c:1028      PUSH16 RP0
.org 0x4693
    LDI16 RP0,0x593C ; main.c:1029      LDI16 RP0,str_2
.org 0x4697
    PUSH16 RP0 ; main.c:1030      PUSH16 RP0
.org 0x4699
    CALL 0x2E58 ; main.c:1031      CALL c_6766785F74657874
.org 0x469C
    ADJSP +8 ; main.c:1032      ADJSP +8
.org 0x469E
    JMP 0x47A5 ; main.c:1033      JMP L_105
.org 0x46A1
    LD R0,[0x99FD] ; main.c:1035      LD R0,[g_notice_6]
.org 0x46A5
    LDI R1,0x00 ; main.c:1036      LDI R1,0
.org 0x46A8
    LDI16 RP1,0x0004 ; main.c:1037      LDI16 RP1,0x0004
.org 0x46AC
    CMP16 RP0,RP1 ; main.c:1038      CMP16 RP0,RP1
.org 0x46AE
    BNE +41 ; main.c:1039      BNE L_106
.org 0x46B0
    LDI16 RP0,0x0000 ; main.c:1041      LDI16 RP0,0x0000
.org 0x46B4
    LDI R1,0x00 ; main.c:1042      LDI R1,0
.org 0x46B7
    PUSH16 RP0 ; main.c:1043      PUSH16 RP0
.org 0x46B9
    LDI16 RP0,0x001B ; main.c:1044      LDI16 RP0,0x001B
.org 0x46BD
    LDI R1,0x00 ; main.c:1045      LDI R1,0
.org 0x46C0
    PUSH16 RP0 ; main.c:1046      PUSH16 RP0
.org 0x46C2
    LDI16 RP0,0x0000 ; main.c:1047      LDI16 RP0,0x0000
.org 0x46C6
    LDI R1,0x00 ; main.c:1048      LDI R1,0
.org 0x46C9
    PUSH16 RP0 ; main.c:1049      PUSH16 RP0
.org 0x46CB
    LDI16 RP0,0x5955 ; main.c:1050      LDI16 RP0,str_3
.org 0x46CF
    PUSH16 RP0 ; main.c:1051      PUSH16 RP0
.org 0x46D1
    CALL 0x2E58 ; main.c:1052      CALL c_6766785F74657874
.org 0x46D4
    ADJSP +8 ; main.c:1053      ADJSP +8
.org 0x46D6
    JMP 0x47A5 ; main.c:1054      JMP L_107
.org 0x46D9
    LD R0,[0x99FD] ; main.c:1056      LD R0,[g_notice_6]
.org 0x46DD
    LDI R1,0x00 ; main.c:1057      LDI R1,0
.org 0x46E0
    LDI16 RP1,0x0005 ; main.c:1058      LDI16 RP1,0x0005
.org 0x46E4
    CMP16 RP0,RP1 ; main.c:1059      CMP16 RP0,RP1
.org 0x46E6
    BNE +41 ; main.c:1060      BNE L_108
.org 0x46E8
    LDI16 RP0,0x0000 ; main.c:1062      LDI16 RP0,0x0000
.org 0x46EC
    LDI R1,0x00 ; main.c:1063      LDI R1,0
.org 0x46EF
    PUSH16 RP0 ; main.c:1064      PUSH16 RP0
.org 0x46F1
    LDI16 RP0,0x001B ; main.c:1065      LDI16 RP0,0x001B
.org 0x46F5
    LDI R1,0x00 ; main.c:1066      LDI R1,0
.org 0x46F8
    PUSH16 RP0 ; main.c:1067      PUSH16 RP0
.org 0x46FA
    LDI16 RP0,0x0000 ; main.c:1068      LDI16 RP0,0x0000
.org 0x46FE
    LDI R1,0x00 ; main.c:1069      LDI R1,0
.org 0x4701
    PUSH16 RP0 ; main.c:1070      PUSH16 RP0
.org 0x4703
    LDI16 RP0,0x5961 ; main.c:1071      LDI16 RP0,str_4
.org 0x4707
    PUSH16 RP0 ; main.c:1072      PUSH16 RP0
.org 0x4709
    CALL 0x2E58 ; main.c:1073      CALL c_6766785F74657874
.org 0x470C
    ADJSP +8 ; main.c:1074      ADJSP +8
.org 0x470E
    JMP 0x47A5 ; main.c:1075      JMP L_109
.org 0x4711
    LD R0,[0x99FD] ; main.c:1077      LD R0,[g_notice_6]
.org 0x4715
    LDI R1,0x00 ; main.c:1078      LDI R1,0
.org 0x4718
    LDI16 RP1,0x0003 ; main.c:1079      LDI16 RP1,0x0003
.org 0x471C
    CMP16 RP0,RP1 ; main.c:1080      CMP16 RP0,RP1
.org 0x471E
    BNE +40 ; main.c:1081      BNE L_110
.org 0x4720
    LDI16 RP0,0x0000 ; main.c:1083      LDI16 RP0,0x0000
.org 0x4724
    LDI R1,0x00 ; main.c:1084      LDI R1,0
.org 0x4727
    PUSH16 RP0 ; main.c:1085      PUSH16 RP0
.org 0x4729
    LDI16 RP0,0x001B ; main.c:1086      LDI16 RP0,0x001B
.org 0x472D
    LDI R1,0x00 ; main.c:1087      LDI R1,0
.org 0x4730
    PUSH16 RP0 ; main.c:1088      PUSH16 RP0
.org 0x4732
    LDI16 RP0,0x0000 ; main.c:1089      LDI16 RP0,0x0000
.org 0x4736
    LDI R1,0x00 ; main.c:1090      LDI R1,0
.org 0x4739
    PUSH16 RP0 ; main.c:1091      PUSH16 RP0
.org 0x473B
    LDI16 RP0,0x5972 ; main.c:1092      LDI16 RP0,str_5
.org 0x473F
    PUSH16 RP0 ; main.c:1093      PUSH16 RP0
.org 0x4741
    CALL 0x2E58 ; main.c:1094      CALL c_6766785F74657874
.org 0x4744
    ADJSP +8 ; main.c:1095      ADJSP +8
.org 0x4746
    JR +93 ; main.c:1096      JR L_111
.org 0x4748
    LD R0,[0x99F9] ; main.c:1098      LD R0,[g_source_2]
.org 0x474C
    LDI R1,0x00 ; main.c:1099      LDI R1,0
.org 0x474F
    LDI16 RP1,0x00FF ; main.c:1100      LDI16 RP1,0x00FF
.org 0x4753
    CMP16 RP0,RP1 ; main.c:1101      CMP16 RP0,RP1
.org 0x4755
    BEQ +40 ; main.c:1102      BEQ L_112
.org 0x4757
    LDI16 RP0,0x0000 ; main.c:1104      LDI16 RP0,0x0000
.org 0x475B
    LDI R1,0x00 ; main.c:1105      LDI R1,0
.org 0x475E
    PUSH16 RP0 ; main.c:1106      PUSH16 RP0
.org 0x4760
    LDI16 RP0,0x001B ; main.c:1107      LDI16 RP0,0x001B
.org 0x4764
    LDI R1,0x00 ; main.c:1108      LDI R1,0
.org 0x4767
    PUSH16 RP0 ; main.c:1109      PUSH16 RP0
.org 0x4769
    LDI16 RP0,0x0000 ; main.c:1110      LDI16 RP0,0x0000
.org 0x476D
    LDI R1,0x00 ; main.c:1111      LDI R1,0
.org 0x4770
    PUSH16 RP0 ; main.c:1112      PUSH16 RP0
.org 0x4772
    LDI16 RP0,0x5992 ; main.c:1113      LDI16 RP0,str_6
.org 0x4776
    PUSH16 RP0 ; main.c:1114      PUSH16 RP0
.org 0x4778
    CALL 0x2E58 ; main.c:1115      CALL c_6766785F74657874
.org 0x477B
    ADJSP +8 ; main.c:1116      ADJSP +8
.org 0x477D
    JR +38 ; main.c:1117      JR L_113
.org 0x477F
    LDI16 RP0,0x0000 ; main.c:1119      LDI16 RP0,0x0000
.org 0x4783
    LDI R1,0x00 ; main.c:1120      LDI R1,0
.org 0x4786
    PUSH16 RP0 ; main.c:1121      PUSH16 RP0
.org 0x4788
    LDI16 RP0,0x001B ; main.c:1122      LDI16 RP0,0x001B
.org 0x478C
    LDI R1,0x00 ; main.c:1123      LDI R1,0
.org 0x478F
    PUSH16 RP0 ; main.c:1124      PUSH16 RP0
.org 0x4791
    LDI16 RP0,0x0000 ; main.c:1125      LDI16 RP0,0x0000
.org 0x4795
    LDI R1,0x00 ; main.c:1126      LDI R1,0
.org 0x4798
    PUSH16 RP0 ; main.c:1127      PUSH16 RP0
.org 0x479A
    LDI16 RP0,0x59B5 ; main.c:1128      LDI16 RP0,str_7
.org 0x479E
    PUSH16 RP0 ; main.c:1129      PUSH16 RP0
.org 0x47A0
    CALL 0x2E58 ; main.c:1130      CALL c_6766785F74657874
.org 0x47A3
    ADJSP +8 ; main.c:1131      ADJSP +8
.org 0x47A5
    LDI16 RP0,0x0000 ; main.c:1140      LDI16 RP0,0
.org 0x47A9
    LDI16 RP1,0x000E ; main.c:1142      LDI16 RP1,14
.org 0x47AD
    ADD16 RP3,RP1 ; main.c:1143      ADD16 RP3,RP1
.org 0x47AF
    RET ; main.c:1144      RET
.org 0x47B0
    LDI16 RP1,0x000E ; main.c:1148      LDI16 RP1,14
.org 0x47B4
    SUB16 RP3,RP1 ; main.c:1149      SUB16 RP3,RP1
.org 0x47B6
    LDI16 RP1,0xA000 ; main.c:1150      LDI16 RP1,0xA000
.org 0x47BA
    CMP16 RP3,RP1 ; main.c:1151      CMP16 RP3,RP1
.org 0x47BC
    BHS +3 ; main.c:1152      BHS +3
.org 0x47BE
    JMP 0x5895 ; main.c:1153      JMP __frame_fault
.org 0x47C1
    CALL 0x2E0B ; main.c:1156      CALL c_6766785F626567696E
.org 0x47C4
    LDI16 RP0,0x0000 ; main.c:1157      LDI16 RP0,0x0000
.org 0x47C8
    LDI R1,0x00 ; main.c:1158      LDI R1,0
.org 0x47CB
    PUSH16 RP0 ; main.c:1159      PUSH16 RP0
.org 0x47CD
    LDI16 RP0,0x0000 ; main.c:1160      LDI16 RP0,0x0000
.org 0x47D1
    LDI R1,0x00 ; main.c:1161      LDI R1,0
.org 0x47D4
    PUSH16 RP0 ; main.c:1162      PUSH16 RP0
.org 0x47D6
    LDI16 RP0,0x0000 ; main.c:1163      LDI16 RP0,0x0000
.org 0x47DA
    LDI R1,0x00 ; main.c:1164      LDI R1,0
.org 0x47DD
    PUSH16 RP0 ; main.c:1165      PUSH16 RP0
.org 0x47DF
    LDI16 RP0,0x59D8 ; main.c:1166      LDI16 RP0,str_8
.org 0x47E3
    PUSH16 RP0 ; main.c:1167      PUSH16 RP0
.org 0x47E5
    CALL 0x2E58 ; main.c:1168      CALL c_6766785F74657874
.org 0x47E8
    ADJSP +8 ; main.c:1169      ADJSP +8
.org 0x47EA
    CALL 0x3E8E ; main.c:1170      CALL fn_stats_draw_57
.org 0x47ED
    LDI16 RP0,0x0000 ; main.c:1171      LDI16 RP0,0x0000
.org 0x47F1
    LDI R1,0x00 ; main.c:1172      LDI R1,0
.org 0x47F4
    STXI [RP3+0],R0 ; main.c:1173      STXI [RP3+0],R0
.org 0x47F7
    JR +51 ; main.c:1174      JR L_122
.org 0x47F9
    LDI16 RP0,0x99FF ; main.c:1176      LDI16 RP0,g_pile_height_8
.org 0x47FD
    LDXI R2,[RP3+0] ; main.c:1177      LDXI R2,[RP3+0]
.org 0x4800
    LDI R3,0x00 ; main.c:1178      LDI R3,0
.org 0x4803
    ADD16 RP0,RP1 ; main.c:1179      ADD16 RP0,RP1
.org 0x4805
    PUSH16 RP0 ; main.c:1180      PUSH16 RP0
.org 0x4807
    LDXI R0,[RP3+0] ; main.c:1181      LDXI R0,[RP3+0]
.org 0x480A
    LDI R1,0x00 ; main.c:1182      LDI R1,0
.org 0x480D
    LDI R1,0x00 ; main.c:1183      LDI R1,0
.org 0x4810
    PUSH16 RP0 ; main.c:1184      PUSH16 RP0
.org 0x4812
    CALL 0x4130 ; main.c:1185      CALL fn_pile_61
.org 0x4815
    ADJSP +2 ; main.c:1186      ADJSP +2
.org 0x4817
    LDI R1,0x00 ; main.c:1187      LDI R1,0
.org 0x481A
    POP16 RP1 ; main.c:1188      POP16 RP1
.org 0x481C
    STX [RP1],R0 ; main.c:1189      STX [RP1],R0
.org 0x481E
    LDXI R0,[RP3+0] ; main.c:1191      LDXI R0,[RP3+0]
.org 0x4821
    LDI R1,0x00 ; main.c:1192      LDI R1,0
.org 0x4824
    INC16 RP0 ; main.c:1193      INC16 RP0
.org 0x4826
    LDI R1,0x00 ; main.c:1194      LDI R1,0
.org 0x4829
    STXI [RP3+0],R0 ; main.c:1195      STXI [RP3+0],R0
.org 0x482C
    LDXI R0,[RP3+0] ; main.c:1197      LDXI R0,[RP3+0]
.org 0x482F
    LDI R1,0x00 ; main.c:1198      LDI R1,0
.org 0x4832
    LDI16 RP1,0x000D ; main.c:1199      LDI16 RP1,0x000D
.org 0x4836
    CMP16 RP0,RP1 ; main.c:1200      CMP16 RP0,RP1
.org 0x4838
    BLT -65 ; main.c:1201      BLT L_119
.org 0x483A
    LDI16 RP0,0x0001 ; main.c:1205      LDI16 RP0,0x0001
.org 0x483E
    LDI R1,0x00 ; main.c:1206      LDI R1,0
.org 0x4841
    PUSH16 RP0 ; main.c:1207      PUSH16 RP0
.org 0x4843
    LDI16 RP0,0x0006 ; main.c:1208      LDI16 RP0,0x0006
.org 0x4847
    LDI R1,0x00 ; main.c:1209      LDI R1,0
.org 0x484A
    PUSH16 RP0 ; main.c:1210      PUSH16 RP0
.org 0x484C
    LDI16 RP0,0x0000 ; main.c:1211      LDI16 RP0,0x0000
.org 0x4850
    LDI R1,0x00 ; main.c:1212      LDI R1,0
.org 0x4853
    PUSH16 RP0 ; main.c:1213      PUSH16 RP0
.org 0x4855
    LDI16 RP0,0x59F8 ; main.c:1214      LDI16 RP0,str_9
.org 0x4859
    PUSH16 RP0 ; main.c:1215      PUSH16 RP0
.org 0x485B
    CALL 0x2E58 ; main.c:1216      CALL c_6766785F74657874
.org 0x485E
    ADJSP +8 ; main.c:1217      ADJSP +8
.org 0x4860
    LDI16 RP0,0x0000 ; main.c:1218      LDI16 RP0,0x0000
.org 0x4864
    LDI R1,0x00 ; main.c:1219      LDI R1,0
.org 0x4867
    STXI [RP3+0],R0 ; main.c:1220      STXI [RP3+0],R0
.org 0x486A
    JR +70 ; main.c:1221      JR L_127
.org 0x486C
    LDI16 RP0,0x0012 ; main.c:1223      LDI16 RP0,0x0012
.org 0x4870
    PUSH16 RP0 ; main.c:1224      PUSH16 RP0
.org 0x4872
    LDXI R0,[RP3+0] ; main.c:1225      LDXI R0,[RP3+0]
.org 0x4875
    LDI R1,0x00 ; main.c:1226      LDI R1,0
.org 0x4878
    MOV16 RP1,RP0 ; main.c:1227      MOV16 RP1,RP0
.org 0x487A
    ADD16 RP0,RP0 ; main.c:1228      ADD16 RP0,RP0
.org 0x487C
    ADD16 RP0,RP0 ; main.c:1229      ADD16 RP0,RP0
.org 0x487E
    ADD16 RP0,RP1 ; main.c:1230      ADD16 RP0,RP1
.org 0x4880
    MOV16 RP1,RP0 ; main.c:1231      MOV16 RP1,RP0
.org 0x4882
    POP16 RP0 ; main.c:1232      POP16 RP0
.org 0x4884
    ADD16 RP0,RP1 ; main.c:1233      ADD16 RP0,RP1
.org 0x4886
    LDI R1,0x00 ; main.c:1234      LDI R1,0
.org 0x4889
    PUSH16 RP0 ; main.c:1235      PUSH16 RP0
.org 0x488B
    LDI16 RP0,0x0006 ; main.c:1236      LDI16 RP0,0x0006
.org 0x488F
    LDI R1,0x00 ; main.c:1237      LDI R1,0
.org 0x4892
    PUSH16 RP0 ; main.c:1238      PUSH16 RP0
.org 0x4894
    LDXI R0,[RP3+0] ; main.c:1239      LDXI R0,[RP3+0]
.org 0x4897
    LDI R1,0x00 ; main.c:1240      LDI R1,0
.org 0x489A
    LDI R1,0x00 ; main.c:1241      LDI R1,0
.org 0x489D
    PUSH16 RP0 ; main.c:1242      PUSH16 RP0
.org 0x489F
    CALL 0x364C ; main.c:1243      CALL c_6766785F73756974
.org 0x48A2
    ADJSP +6 ; main.c:1244      ADJSP +6
.org 0x48A4
    LDXI R0,[RP3+0] ; main.c:1246      LDXI R0,[RP3+0]
.org 0x48A7
    LDI R1,0x00 ; main.c:1247      LDI R1,0
.org 0x48AA
    INC16 RP0 ; main.c:1248      INC16 RP0
.org 0x48AC
    LDI R1,0x00 ; main.c:1249      LDI R1,0
.org 0x48AF
    STXI [RP3+0],R0 ; main.c:1250      STXI [RP3+0],R0
.org 0x48B2
    LDXI R0,[RP3+0] ; main.c:1252      LDXI R0,[RP3+0]
.org 0x48B5
    LDI R1,0x00 ; main.c:1253      LDI R1,0
.org 0x48B8
    LDI16 RP1,0x0004 ; main.c:1254      LDI16 RP1,0x0004
.org 0x48BC
    CMP16 RP0,RP1 ; main.c:1255      CMP16 RP0,RP1
.org 0x48BE
    BLT -84 ; main.c:1256      BLT L_124
.org 0x48C0
    CALL 0x45F0 ; main.c:1260      CALL fn_status_62
.org 0x48C3
    LDI16 RP0,0x0000 ; main.c:1261      LDI16 RP0,0x0000
.org 0x48C7
    LDI R1,0x00 ; main.c:1262      LDI R1,0
.org 0x48CA
    PUSH16 RP0 ; main.c:1263      PUSH16 RP0
.org 0x48CC
    LDI16 RP0,0x001C ; main.c:1264      LDI16 RP0,0x001C
.org 0x48D0
    LDI R1,0x00 ; main.c:1265      LDI R1,0
.org 0x48D3
    PUSH16 RP0 ; main.c:1266      PUSH16 RP0
.org 0x48D5
    LDI16 RP0,0x0000 ; main.c:1267      LDI16 RP0,0x0000
.org 0x48D9
    LDI R1,0x00 ; main.c:1268      LDI R1,0
.org 0x48DC
    PUSH16 RP0 ; main.c:1269      PUSH16 RP0
.org 0x48DE
    LDI16 RP0,0x5A02 ; main.c:1270      LDI16 RP0,str_10
.org 0x48E2
    PUSH16 RP0 ; main.c:1271      PUSH16 RP0
.org 0x48E4
    CALL 0x2E58 ; main.c:1272      CALL c_6766785F74657874
.org 0x48E7
    ADJSP +8 ; main.c:1273      ADJSP +8
.org 0x48E9
    LDI16 RP0,0x0000 ; main.c:1274      LDI16 RP0,0x0000
.org 0x48ED
    LDI R1,0x00 ; main.c:1275      LDI R1,0
.org 0x48F0
    PUSH16 RP0 ; main.c:1276      PUSH16 RP0
.org 0x48F2
    LDI16 RP0,0x001D ; main.c:1277      LDI16 RP0,0x001D
.org 0x48F6
    LDI R1,0x00 ; main.c:1278      LDI R1,0
.org 0x48F9
    PUSH16 RP0 ; main.c:1279      PUSH16 RP0
.org 0x48FB
    LDI16 RP0,0x0000 ; main.c:1280      LDI16 RP0,0x0000
.org 0x48FF
    LDI R1,0x00 ; main.c:1281      LDI R1,0
.org 0x4902
    PUSH16 RP0 ; main.c:1282      PUSH16 RP0
.org 0x4904
    LDI16 RP0,0x5A2A ; main.c:1283      LDI16 RP0,str_11
.org 0x4908
    PUSH16 RP0 ; main.c:1284      PUSH16 RP0
.org 0x490A
    CALL 0x2E58 ; main.c:1285      CALL c_6766785F74657874
.org 0x490D
    ADJSP +8 ; main.c:1286      ADJSP +8
.org 0x490F
    CALL 0x3003 ; main.c:1287      CALL c_6766785F70726573656E74
.org 0x4912
    LDI16 RP0,0x0000 ; main.c:1288      LDI16 RP0,0x0000
.org 0x4916
    ST16 [0x81FC],RP0 ; main.c:1289      ST16 [c_67616D655F6469727479+0],RP0
.org 0x491A
    LDI16 RP0,0x0000 ; main.c:1291      LDI16 RP0,0
.org 0x491E
    LDI16 RP1,0x000E ; main.c:1293      LDI16 RP1,14
.org 0x4922
    ADD16 RP3,RP1 ; main.c:1294      ADD16 RP3,RP1
.org 0x4924
    RET ; main.c:1295      RET
.org 0x4925
    LDI16 RP1,0x000E ; main.c:1299      LDI16 RP1,14
.org 0x4929
    SUB16 RP3,RP1 ; main.c:1300      SUB16 RP3,RP1
.org 0x492B
    LDI16 RP1,0xA000 ; main.c:1301      LDI16 RP1,0xA000
.org 0x492F
    CMP16 RP3,RP1 ; main.c:1302      CMP16 RP3,RP1
.org 0x4931
    BHS +3 ; main.c:1303      BHS +3
.org 0x4933
    JMP 0x5895 ; main.c:1304      JMP __frame_fault
.org 0x4936
    LDS16 RP0,[SP+2] ; main.c:1305      LDS16 RP0,[SP+2]
.org 0x4939
    STXI [RP3+0],R0 ; main.c:1306      STXI [RP3+0],R0
.org 0x493C
    LDI16 RP0,0x99FF ; main.c:1312      LDI16 RP0,g_pile_height_8
.org 0x4940
    LDXI R2,[RP3+0] ; main.c:1313      LDXI R2,[RP3+0]
.org 0x4943
    LDI R3,0x00 ; main.c:1314      LDI R3,0
.org 0x4946
    ADD16 RP0,RP1 ; main.c:1315      ADD16 RP0,RP1
.org 0x4948
    LDX R0,[RP0] ; main.c:1316      LDX R0,[RP0]
.org 0x494A
    LDI R1,0x00 ; main.c:1317      LDI R1,0
.org 0x494D
    LDI R1,0x00 ; main.c:1318      LDI R1,0
.org 0x4950
    STXI [RP3+4],R0 ; main.c:1319      STXI [RP3+4],R0
.org 0x4953
    LDXI R0,[RP3+0] ; main.c:1322      LDXI R0,[RP3+0]
.org 0x4956
    LDI R1,0x00 ; main.c:1323      LDI R1,0
.org 0x4959
    LDI16 RP1,0x0007 ; main.c:1324      LDI16 RP1,0x0007
.org 0x495D
    CMP16 RP0,RP1 ; main.c:1325      CMP16 RP0,RP1
.org 0x495F
    BGE +44 ; main.c:1326      BGE L_135
.org 0x4961
    LDI16 RP0,0x0001 ; main.c:1328      LDI16 RP0,0x0001
.org 0x4965
    PUSH16 RP0 ; main.c:1329      PUSH16 RP0
.org 0x4967
    LDXI R0,[RP3+0] ; main.c:1330      LDXI R0,[RP3+0]
.org 0x496A
    LDI R1,0x00 ; main.c:1331      LDI R1,0
.org 0x496D
    MOV16 RP1,RP0 ; main.c:1332      MOV16 RP1,RP0
.org 0x496F
    ADD16 RP0,RP0 ; main.c:1333      ADD16 RP0,RP0
.org 0x4971
    ADD16 RP0,RP0 ; main.c:1334      ADD16 RP0,RP0
.org 0x4973
    ADD16 RP0,RP1 ; main.c:1335      ADD16 RP0,RP1
.org 0x4975
    MOV16 RP1,RP0 ; main.c:1336      MOV16 RP1,RP0
.org 0x4977
    POP16 RP0 ; main.c:1337      POP16 RP0
.org 0x4979
    ADD16 RP0,RP1 ; main.c:1338      ADD16 RP0,RP1
.org 0x497B
    LDI R1,0x00 ; main.c:1339      LDI R1,0
.org 0x497E
    STXI [RP3+1],R0 ; main.c:1340      STXI [RP3+1],R0
.org 0x4981
    LDI16 RP0,0x0009 ; main.c:1341      LDI16 RP0,0x0009
.org 0x4985
    LDI R1,0x00 ; main.c:1342      LDI R1,0
.org 0x4988
    STXI [RP3+2],R0 ; main.c:1343      STXI [RP3+2],R0
.org 0x498B
    JR +100 ; main.c:1345      JR L_136
.org 0x498D
    LDI16 RP0,0x0003 ; main.c:1348      LDI16 RP0,0x0003
.org 0x4991
    LDI R1,0x00 ; main.c:1349      LDI R1,0
.org 0x4994
    STXI [RP3+2],R0 ; main.c:1350      STXI [RP3+2],R0
.org 0x4997
    LDXI R0,[RP3+0] ; main.c:1351      LDXI R0,[RP3+0]
.org 0x499A
    LDI R1,0x00 ; main.c:1352      LDI R1,0
.org 0x499D
    LDI16 RP1,0x0007 ; main.c:1353      LDI16 RP1,0x0007
.org 0x49A1
    CMP16 RP0,RP1 ; main.c:1354      CMP16 RP0,RP1
.org 0x49A3
    BNE +12 ; main.c:1355      BNE L_139
.org 0x49A5
    LDI16 RP0,0x0001 ; main.c:1357      LDI16 RP0,0x0001
.org 0x49A9
    LDI R1,0x00 ; main.c:1358      LDI R1,0
.org 0x49AC
    STXI [RP3+1],R0 ; main.c:1359      STXI [RP3+1],R0
.org 0x49AF
    JR +64 ; main.c:1360      JR L_140
.org 0x49B1
    LDXI R0,[RP3+0] ; main.c:1362      LDXI R0,[RP3+0]
.org 0x49B4
    LDI R1,0x00 ; main.c:1363      LDI R1,0
.org 0x49B7
    LDI16 RP1,0x0008 ; main.c:1364      LDI16 RP1,0x0008
.org 0x49BB
    CMP16 RP0,RP1 ; main.c:1365      CMP16 RP0,RP1
.org 0x49BD
    BNE +12 ; main.c:1366      BNE L_141
.org 0x49BF
    LDI16 RP0,0x0007 ; main.c:1368      LDI16 RP0,0x0007
.org 0x49C3
    LDI R1,0x00 ; main.c:1369      LDI R1,0
.org 0x49C6
    STXI [RP3+1],R0 ; main.c:1370      STXI [RP3+1],R0
.org 0x49C9
    JR +38 ; main.c:1371      JR L_142
.org 0x49CB
    LDI16 RP0,0x0011 ; main.c:1373      LDI16 RP0,0x0011
.org 0x49CF
    PUSH16 RP0 ; main.c:1374      PUSH16 RP0
.org 0x49D1
    LDXI R0,[RP3+0] ; main.c:1375      LDXI R0,[RP3+0]
.org 0x49D4
    LDI R1,0x00 ; main.c:1376      LDI R1,0
.org 0x49D7
    LDI16 RP1,0x0009 ; main.c:1377      LDI16 RP1,0x0009
.org 0x49DB
    SUB16 RP0,RP1 ; main.c:1378      SUB16 RP0,RP1
.org 0x49DD
    MOV16 RP1,RP0 ; main.c:1379      MOV16 RP1,RP0
.org 0x49DF
    ADD16 RP0,RP0 ; main.c:1380      ADD16 RP0,RP0
.org 0x49E1
    ADD16 RP0,RP0 ; main.c:1381      ADD16 RP0,RP0
.org 0x49E3
    ADD16 RP0,RP1 ; main.c:1382      ADD16 RP0,RP1
.org 0x49E5
    MOV16 RP1,RP0 ; main.c:1383      MOV16 RP1,RP0
.org 0x49E7
    POP16 RP0 ; main.c:1384      POP16 RP0
.org 0x49E9
    ADD16 RP0,RP1 ; main.c:1385      ADD16 RP0,RP1
.org 0x49EB
    LDI R1,0x00 ; main.c:1386      LDI R1,0
.org 0x49EE
    STXI [RP3+1],R0 ; main.c:1387      STXI [RP3+1],R0
.org 0x49F1
    LDXI R0,[RP3+1] ; main.c:1393      LDXI R0,[RP3+1]
.org 0x49F4
    LDI R1,0x00 ; main.c:1394      LDI R1,0
.org 0x49F7
    LDI R1,0x00 ; main.c:1395      LDI R1,0
.org 0x49FA
    PUSH16 RP0 ; main.c:1396      PUSH16 RP0
.org 0x49FC
    LDXI R0,[RP3+2] ; main.c:1397      LDXI R0,[RP3+2]
.org 0x49FF
    LDI R1,0x00 ; main.c:1398      LDI R1,0
.org 0x4A02
    LDI R1,0x00 ; main.c:1399      LDI R1,0
.org 0x4A05
    PUSH16 RP0 ; main.c:1400      PUSH16 RP0
.org 0x4A07
    LDI16 RP0,0x0004 ; main.c:1401      LDI16 RP0,0x0004
.org 0x4A0B
    LDI R1,0x00 ; main.c:1402      LDI R1,0
.org 0x4A0E
    PUSH16 RP0 ; main.c:1403      PUSH16 RP0
.org 0x4A10
    LDXI R0,[RP3+4] ; main.c:1404      LDXI R0,[RP3+4]
.org 0x4A13
    LDI R1,0x00 ; main.c:1405      LDI R1,0
.org 0x4A16
    LDI R1,0x00 ; main.c:1406      LDI R1,0
.org 0x4A19
    PUSH16 RP0 ; main.c:1407      PUSH16 RP0
.org 0x4A1B
    CALL 0x3056 ; main.c:1408      CALL c_6766785F636C6561725F726567696F6E
.org 0x4A1E
    ADJSP +8 ; main.c:1409      ADJSP +8
.org 0x4A20
    LDXI R0,[RP3+0] ; main.c:1411      LDXI R0,[RP3+0]
.org 0x4A23
    LDI R1,0x00 ; main.c:1412      LDI R1,0
.org 0x4A26
    LDI R1,0x00 ; main.c:1413      LDI R1,0
.org 0x4A29
    PUSH16 RP0 ; main.c:1414      PUSH16 RP0
.org 0x4A2B
    CALL 0x4130 ; main.c:1415      CALL fn_pile_61
.org 0x4A2E
    ADJSP +2 ; main.c:1416      ADJSP +2
.org 0x4A30
    LDI R1,0x00 ; main.c:1417      LDI R1,0
.org 0x4A33
    STXI [RP3+3],R0 ; main.c:1418      STXI [RP3+3],R0
.org 0x4A36
    LDI16 RP0,0x99FF ; main.c:1419      LDI16 RP0,g_pile_height_8
.org 0x4A3A
    LDXI R2,[RP3+0] ; main.c:1420      LDXI R2,[RP3+0]
.org 0x4A3D
    LDI R3,0x00 ; main.c:1421      LDI R3,0
.org 0x4A40
    ADD16 RP0,RP1 ; main.c:1422      ADD16 RP0,RP1
.org 0x4A42
    PUSH16 RP0 ; main.c:1423      PUSH16 RP0
.org 0x4A44
    LDXI R0,[RP3+3] ; main.c:1424      LDXI R0,[RP3+3]
.org 0x4A47
    LDI R1,0x00 ; main.c:1425      LDI R1,0
.org 0x4A4A
    LDI R1,0x00 ; main.c:1426      LDI R1,0
.org 0x4A4D
    POP16 RP1 ; main.c:1427      POP16 RP1
.org 0x4A4F
    STX [RP1],R0 ; main.c:1428      STX [RP1],R0
.org 0x4A51
    LDXI R0,[RP3+3] ; main.c:1430      LDXI R0,[RP3+3]
.org 0x4A54
    LDI R1,0x00 ; main.c:1431      LDI R1,0
.org 0x4A57
    LDXI R2,[RP3+4] ; main.c:1432      LDXI R2,[RP3+4]
.org 0x4A5A
    LDI R3,0x00 ; main.c:1433      LDI R3,0
.org 0x4A5D
    CMP16 RP0,RP1 ; main.c:1434      CMP16 RP0,RP1
.org 0x4A5F
    BGE +12 ; main.c:1435      BGE L_143
.org 0x4A61
    LDXI R0,[RP3+4] ; main.c:1437      LDXI R0,[RP3+4]
.org 0x4A64
    LDI R1,0x00 ; main.c:1438      LDI R1,0
.org 0x4A67
    LDI R1,0x00 ; main.c:1439      LDI R1,0
.org 0x4A6A
    STXI [RP3+3],R0 ; main.c:1440      STXI [RP3+3],R0
.org 0x4A6D
    LDXI R0,[RP3+1] ; main.c:1443      LDXI R0,[RP3+1]
.org 0x4A70
    LDI R1,0x00 ; main.c:1444      LDI R1,0
.org 0x4A73
    LDI R1,0x00 ; main.c:1445      LDI R1,0
.org 0x4A76
    PUSH16 RP0 ; main.c:1446      PUSH16 RP0
.org 0x4A78
    LDXI R0,[RP3+2] ; main.c:1447      LDXI R0,[RP3+2]
.org 0x4A7B
    LDI R1,0x00 ; main.c:1448      LDI R1,0
.org 0x4A7E
    LDI R1,0x00 ; main.c:1449      LDI R1,0
.org 0x4A81
    PUSH16 RP0 ; main.c:1450      PUSH16 RP0
.org 0x4A83
    LDI16 RP0,0x0004 ; main.c:1451      LDI16 RP0,0x0004
.org 0x4A87
    LDI R1,0x00 ; main.c:1452      LDI R1,0
.org 0x4A8A
    PUSH16 RP0 ; main.c:1453      PUSH16 RP0
.org 0x4A8C
    LDXI R0,[RP3+3] ; main.c:1454      LDXI R0,[RP3+3]
.org 0x4A8F
    LDI R1,0x00 ; main.c:1455      LDI R1,0
.org 0x4A92
    LDI R1,0x00 ; main.c:1456      LDI R1,0
.org 0x4A95
    PUSH16 RP0 ; main.c:1457      PUSH16 RP0
.org 0x4A97
    CALL 0x312F ; main.c:1458      CALL c_6766785F70726573656E745F726567696F6E
.org 0x4A9A
    ADJSP +8 ; main.c:1459      ADJSP +8
.org 0x4A9C
    LDI16 RP0,0x0000 ; main.c:1461      LDI16 RP0,0
.org 0x4AA0
    LDI16 RP1,0x000E ; main.c:1463      LDI16 RP1,14
.org 0x4AA4
    ADD16 RP3,RP1 ; main.c:1464      ADD16 RP3,RP1
.org 0x4AA6
    RET ; main.c:1465      RET
.org 0x4AA7
    LDI16 RP1,0x000E ; main.c:1469      LDI16 RP1,14
.org 0x4AAB
    SUB16 RP3,RP1 ; main.c:1470      SUB16 RP3,RP1
.org 0x4AAD
    LDI16 RP1,0xA000 ; main.c:1471      LDI16 RP1,0xA000
.org 0x4AB1
    CMP16 RP3,RP1 ; main.c:1472      CMP16 RP3,RP1
.org 0x4AB3
    BHS +3 ; main.c:1473      BHS +3
.org 0x4AB5
    JMP 0x5895 ; main.c:1474      JMP __frame_fault
.org 0x4AB8
    LDS16 RP0,[SP+10] ; main.c:1475      LDS16 RP0,[SP+10]
.org 0x4ABB
    STXI [RP3+0],R0 ; main.c:1476      STXI [RP3+0],R0
.org 0x4ABE
    LDS16 RP0,[SP+8] ; main.c:1477      LDS16 RP0,[SP+8]
.org 0x4AC1
    STXI [RP3+1],R0 ; main.c:1478      STXI [RP3+1],R0
.org 0x4AC4
    LDS16 RP0,[SP+6] ; main.c:1479      LDS16 RP0,[SP+6]
.org 0x4AC7
    STXI [RP3+2],R0 ; main.c:1480      STXI [RP3+2],R0
.org 0x4ACA
    LDS16 RP0,[SP+4] ; main.c:1481      LDS16 RP0,[SP+4]
.org 0x4ACD
    STXI [RP3+3],R0 ; main.c:1482      STXI [RP3+3],R0
.org 0x4AD0
    LDS16 RP0,[SP+2] ; main.c:1483      LDS16 RP0,[SP+2]
.org 0x4AD3
    STXI [RP3+4],R0 ; main.c:1484      STXI [RP3+4],R0
.org 0x4AD6
    LDI16 RP0,0x0001 ; main.c:1488      LDI16 RP0,0x0001
.org 0x4ADA
    STXI16 [RP3+6],RP0 ; main.c:1489      STXI16 [RP3+6],RP0
.org 0x4ADD
    LD16 RP0,[0x81FC] ; main.c:1491      LD16 RP0,[c_67616D655F6469727479]
.org 0x4AE1
    STXI16 [RP3+8],RP0 ; main.c:1492      STXI16 [RP3+8],RP0
.org 0x4AE4
    LDXI16 RP0,[RP3+8] ; main.c:1494      LDXI16 RP0,[RP3+8]
.org 0x4AE7
    STXI16 [RP3+10],RP0 ; main.c:1495      STXI16 [RP3+10],RP0
.org 0x4AEA
    LDI16 RP0,0x0000 ; main.c:1498      LDI16 RP0,0x0000
.org 0x4AEE
    ST16 [0x81FC],RP0 ; main.c:1499      ST16 [c_67616D655F6469727479+0],RP0
.org 0x4AF2
    LDXI R0,[RP3+0] ; main.c:1501      LDXI R0,[RP3+0]
.org 0x4AF5
    LDI R1,0x00 ; main.c:1502      LDI R1,0
.org 0x4AF8
    LD R2,[0x99F7] ; main.c:1503      LD R2,[g_focus_0]
.org 0x4AFC
    LDI R3,0x00 ; main.c:1504      LDI R3,0
.org 0x4AFF
    CMP16 RP0,RP1 ; main.c:1505      CMP16 RP0,RP1
.org 0x4B01
    BNE +37 ; main.c:1506      BNE L_154
.org 0x4B03
    LDXI R0,[RP3+1] ; main.c:1508      LDXI R0,[RP3+1]
.org 0x4B06
    LDI R1,0x00 ; main.c:1509      LDI R1,0
.org 0x4B09
    LD R2,[0x99F8] ; main.c:1510      LD R2,[g_row_1]
.org 0x4B0D
    LDI R3,0x00 ; main.c:1511      LDI R3,0
.org 0x4B10
    CMP16 RP0,RP1 ; main.c:1512      CMP16 RP0,RP1
.org 0x4B12
    LDI16 RP0,0x0001 ; main.c:1513      LDI16 RP0,1
.org 0x4B16
    BNE +4 ; main.c:1514      BNE +4
.org 0x4B18
    LDI16 RP0,0x0000 ; main.c:1515      LDI16 RP0,0
.org 0x4B1C
    OR R0,R1 ; main.c:1516      OR R0,R1
.org 0x4B1E
    LDI16 RP0,0x0000 ; main.c:1517      LDI16 RP0,0
.org 0x4B22
    BEQ +2 ; main.c:1518      BEQ +2
.org 0x4B24
    INC16 RP0 ; main.c:1519      INC16 RP0
.org 0x4B26
    JR +4 ; main.c:1520      JR L_155
.org 0x4B28
    LDI16 RP0,0x0001 ; main.c:1522      LDI16 RP0,1
.org 0x4B2C
    OR R0,R1 ; main.c:1524      OR R0,R1
.org 0x4B2E
    BEQ +79 ; main.c:1525      BEQ L_152
.org 0x4B30
    LDXI16 RP0,[RP3+10] ; main.c:1527      LDXI16 RP0,[RP3+10]
.org 0x4B33
    PUSH16 RP0 ; main.c:1528      PUSH16 RP0
.org 0x4B35
    LDI16 RP0,0x0001 ; main.c:1529      LDI16 RP0,0x0001
.org 0x4B39
    LDXI R2,[RP3+0] ; main.c:1530      LDXI R2,[RP3+0]
.org 0x4B3C
    LDI R3,0x00 ; main.c:1531      LDI R3,0
.org 0x4B3F
    ANDI R2,0x0F ; main.c:1532      ANDI R2,15
.org 0x4B42
    BEQ +8 ; main.c:1533      BEQ L_158
.org 0x4B44
    SHL R0 ; main.c:1535      SHL R0
.org 0x4B46
    RCL R1 ; main.c:1536      RCL R1
.org 0x4B48
    DEC R2 ; main.c:1537      DEC R2
.org 0x4B4A
    BNE -8 ; main.c:1538      BNE L_157
.org 0x4B4C
    MOV16 RP1,RP0 ; main.c:1540      MOV16 RP1,RP0
.org 0x4B4E
    POP16 RP0 ; main.c:1541      POP16 RP0
.org 0x4B50
    OR R0,R2 ; main.c:1542      OR R0,R2
.org 0x4B52
    OR R1,R3 ; main.c:1543      OR R1,R3
.org 0x4B54
    STXI16 [RP3+10],RP0 ; main.c:1544      STXI16 [RP3+10],RP0
.org 0x4B57
    LDXI16 RP0,[RP3+10] ; main.c:1545      LDXI16 RP0,[RP3+10]
.org 0x4B5A
    PUSH16 RP0 ; main.c:1546      PUSH16 RP0
.org 0x4B5C
    LDI16 RP0,0x0001 ; main.c:1547      LDI16 RP0,0x0001
.org 0x4B60
    LD R2,[0x99F7] ; main.c:1548      LD R2,[g_focus_0]
.org 0x4B64
    LDI R3,0x00 ; main.c:1549      LDI R3,0
.org 0x4B67
    ANDI R2,0x0F ; main.c:1550      ANDI R2,15
.org 0x4B6A
    BEQ +8 ; main.c:1551      BEQ L_160
.org 0x4B6C
    SHL R0 ; main.c:1553      SHL R0
.org 0x4B6E
    RCL R1 ; main.c:1554      RCL R1
.org 0x4B70
    DEC R2 ; main.c:1555      DEC R2
.org 0x4B72
    BNE -8 ; main.c:1556      BNE L_159
.org 0x4B74
    MOV16 RP1,RP0 ; main.c:1558      MOV16 RP1,RP0
.org 0x4B76
    POP16 RP0 ; main.c:1559      POP16 RP0
.org 0x4B78
    OR R0,R2 ; main.c:1560      OR R0,R2
.org 0x4B7A
    OR R1,R3 ; main.c:1561      OR R1,R3
.org 0x4B7C
    STXI16 [RP3+10],RP0 ; main.c:1562      STXI16 [RP3+10],RP0
.org 0x4B7F
    LDXI R0,[RP3+2] ; main.c:1566      LDXI R0,[RP3+2]
.org 0x4B82
    LDI R1,0x00 ; main.c:1567      LDI R1,0
.org 0x4B85
    LD R2,[0x99F9] ; main.c:1568      LD R2,[g_source_2]
.org 0x4B89
    LDI R3,0x00 ; main.c:1569      LDI R3,0
.org 0x4B8C
    CMP16 RP0,RP1 ; main.c:1570      CMP16 RP0,RP1
.org 0x4B8E
    BNE +37 ; main.c:1571      BNE L_163
.org 0x4B90
    LDXI R0,[RP3+3] ; main.c:1573      LDXI R0,[RP3+3]
.org 0x4B93
    LDI R1,0x00 ; main.c:1574      LDI R1,0
.org 0x4B96
    LD R2,[0x99FA] ; main.c:1575      LD R2,[g_source_row_3]
.org 0x4B9A
    LDI R3,0x00 ; main.c:1576      LDI R3,0
.org 0x4B9D
    CMP16 RP0,RP1 ; main.c:1577      CMP16 RP0,RP1
.org 0x4B9F
    LDI16 RP0,0x0001 ; main.c:1578      LDI16 RP0,1
.org 0x4BA3
    BNE +4 ; main.c:1579      BNE +4
.org 0x4BA5
    LDI16 RP0,0x0000 ; main.c:1580      LDI16 RP0,0
.org 0x4BA9
    OR R0,R1 ; main.c:1581      OR R0,R1
.org 0x4BAB
    LDI16 RP0,0x0000 ; main.c:1582      LDI16 RP0,0
.org 0x4BAF
    BEQ +2 ; main.c:1583      BEQ +2
.org 0x4BB1
    INC16 RP0 ; main.c:1584      INC16 RP0
.org 0x4BB3
    JR +4 ; main.c:1585      JR L_164
.org 0x4BB5
    LDI16 RP0,0x0001 ; main.c:1587      LDI16 RP0,1
.org 0x4BB9
    OR R0,R1 ; main.c:1589      OR R0,R1
.org 0x4BBB
    BEQ +108 ; main.c:1590      BEQ L_161
.org 0x4BBD
    LDXI R0,[RP3+2] ; main.c:1593      LDXI R0,[RP3+2]
.org 0x4BC0
    LDI R1,0x00 ; main.c:1594      LDI R1,0
.org 0x4BC3
    LDI16 RP1,0x000D ; main.c:1595      LDI16 RP1,0x000D
.org 0x4BC7
    CMP16 RP0,RP1 ; main.c:1596      CMP16 RP0,RP1
.org 0x4BC9
    BGE +39 ; main.c:1597      BGE L_166
.org 0x4BCB
    LDXI16 RP0,[RP3+10] ; main.c:1599      LDXI16 RP0,[RP3+10]
.org 0x4BCE
    PUSH16 RP0 ; main.c:1600      PUSH16 RP0
.org 0x4BD0
    LDI16 RP0,0x0001 ; main.c:1601      LDI16 RP0,0x0001
.org 0x4BD4
    LDXI R2,[RP3+2] ; main.c:1602      LDXI R2,[RP3+2]
.org 0x4BD7
    LDI R3,0x00 ; main.c:1603      LDI R3,0
.org 0x4BDA
    ANDI R2,0x0F ; main.c:1604      ANDI R2,15
.org 0x4BDD
    BEQ +8 ; main.c:1605      BEQ L_169
.org 0x4BDF
    SHL R0 ; main.c:1607      SHL R0
.org 0x4BE1
    RCL R1 ; main.c:1608      RCL R1
.org 0x4BE3
    DEC R2 ; main.c:1609      DEC R2
.org 0x4BE5
    BNE -8 ; main.c:1610      BNE L_168
.org 0x4BE7
    MOV16 RP1,RP0 ; main.c:1612      MOV16 RP1,RP0
.org 0x4BE9
    POP16 RP0 ; main.c:1613      POP16 RP0
.org 0x4BEB
    OR R0,R2 ; main.c:1614      OR R0,R2
.org 0x4BED
    OR R1,R3 ; main.c:1615      OR R1,R3
.org 0x4BEF
    STXI16 [RP3+10],RP0 ; main.c:1616      STXI16 [RP3+10],RP0
.org 0x4BF2
    LD R0,[0x99F9] ; main.c:1619      LD R0,[g_source_2]
.org 0x4BF6
    LDI R1,0x00 ; main.c:1620      LDI R1,0
.org 0x4BF9
    LDI16 RP1,0x000D ; main.c:1621      LDI16 RP1,0x000D
.org 0x4BFD
    CMP16 RP0,RP1 ; main.c:1622      CMP16 RP0,RP1
.org 0x4BFF
    BGE +40 ; main.c:1623      BGE L_170
.org 0x4C01
    LDXI16 RP0,[RP3+10] ; main.c:1625      LDXI16 RP0,[RP3+10]
.org 0x4C04
    PUSH16 RP0 ; main.c:1626      PUSH16 RP0
.org 0x4C06
    LDI16 RP0,0x0001 ; main.c:1627      LDI16 RP0,0x0001
.org 0x4C0A
    LD R2,[0x99F9] ; main.c:1628      LD R2,[g_source_2]
.org 0x4C0E
    LDI R3,0x00 ; main.c:1629      LDI R3,0
.org 0x4C11
    ANDI R2,0x0F ; main.c:1630      ANDI R2,15
.org 0x4C14
    BEQ +8 ; main.c:1631      BEQ L_173
.org 0x4C16
    SHL R0 ; main.c:1633      SHL R0
.org 0x4C18
    RCL R1 ; main.c:1634      RCL R1
.org 0x4C1A
    DEC R2 ; main.c:1635      DEC R2
.org 0x4C1C
    BNE -8 ; main.c:1636      BNE L_172
.org 0x4C1E
    MOV16 RP1,RP0 ; main.c:1638      MOV16 RP1,RP0
.org 0x4C20
    POP16 RP0 ; main.c:1639      POP16 RP0
.org 0x4C22
    OR R0,R2 ; main.c:1640      OR R0,R2
.org 0x4C24
    OR R1,R3 ; main.c:1641      OR R1,R3
.org 0x4C26
    STXI16 [RP3+10],RP0 ; main.c:1642      STXI16 [RP3+10],RP0
.org 0x4C29
    LDI16 RP0,0x0000 ; main.c:1647      LDI16 RP0,0x0000
.org 0x4C2D
    LDI R1,0x00 ; main.c:1648      LDI R1,0
.org 0x4C30
    STXI [RP3+5],R0 ; main.c:1649      STXI [RP3+5],R0
.org 0x4C33
    JR +54 ; main.c:1650      JR L_178
.org 0x4C35
    LDXI16 RP0,[RP3+10] ; main.c:1652      LDXI16 RP0,[RP3+10]
.org 0x4C38
    LDXI16 RP1,[RP3+6] ; main.c:1653      LDXI16 RP1,[RP3+6]
.org 0x4C3B
    AND R0,R2 ; main.c:1654      AND R0,R2
.org 0x4C3D
    AND R1,R3 ; main.c:1655      AND R1,R3
.org 0x4C3F
    OR R0,R1 ; main.c:1656      OR R0,R1
.org 0x4C41
    BEQ +16 ; main.c:1657      BEQ L_180
.org 0x4C43
    LDXI R0,[RP3+5] ; main.c:1659      LDXI R0,[RP3+5]
.org 0x4C46
    LDI R1,0x00 ; main.c:1660      LDI R1,0
.org 0x4C49
    LDI R1,0x00 ; main.c:1661      LDI R1,0
.org 0x4C4C
    PUSH16 RP0 ; main.c:1662      PUSH16 RP0
.org 0x4C4E
    CALL 0x4925 ; main.c:1663      CALL fn_refresh_pile_64
.org 0x4C51
    ADJSP +2 ; main.c:1664      ADJSP +2
.org 0x4C53
    LDXI16 RP0,[RP3+6] ; main.c:1666      LDXI16 RP0,[RP3+6]
.org 0x4C56
    SHL R0 ; main.c:1667      SHL R0
.org 0x4C58
    RCL R1 ; main.c:1668      RCL R1
.org 0x4C5A
    STXI16 [RP3+6],RP0 ; main.c:1669      STXI16 [RP3+6],RP0
.org 0x4C5D
    LDXI R0,[RP3+5] ; main.c:1672      LDXI R0,[RP3+5]
.org 0x4C60
    LDI R1,0x00 ; main.c:1673      LDI R1,0
.org 0x4C63
    INC16 RP0 ; main.c:1674      INC16 RP0
.org 0x4C65
    LDI R1,0x00 ; main.c:1675      LDI R1,0
.org 0x4C68
    STXI [RP3+5],R0 ; main.c:1676      STXI [RP3+5],R0
.org 0x4C6B
    LDXI R0,[RP3+5] ; main.c:1678      LDXI R0,[RP3+5]
.org 0x4C6E
    LDI R1,0x00 ; main.c:1679      LDI R1,0
.org 0x4C71
    LDI16 RP1,0x000D ; main.c:1680      LDI16 RP1,0x000D
.org 0x4C75
    CMP16 RP0,RP1 ; main.c:1681      CMP16 RP0,RP1
.org 0x4C77
    BLT -68 ; main.c:1682      BLT L_175
.org 0x4C79
    LDXI16 RP0,[RP3+8] ; main.c:1687      LDXI16 RP0,[RP3+8]
.org 0x4C7C
    OR R0,R1 ; main.c:1688      OR R0,R1
.org 0x4C7E
    BNE +3 ; main.c:1689      BNE +3
.org 0x4C80
    JMP 0x4D00 ; main.c:1690      JMP L_182
.org 0x4C83
    LDI16 RP0,0x0006 ; main.c:1692      LDI16 RP0,0x0006
.org 0x4C87
    LDI R1,0x00 ; main.c:1693      LDI R1,0
.org 0x4C8A
    PUSH16 RP0 ; main.c:1694      PUSH16 RP0
.org 0x4C8C
    LD16 RP0,[0x81FA] ; main.c:1695      LD16 RP0,[c_73636F7265]
.org 0x4C90
    PUSH16 RP0 ; main.c:1696      PUSH16 RP0
.org 0x4C92
    CALL 0x3DF0 ; main.c:1697      CALL fn_digits_56
.org 0x4C95
    ADJSP +4 ; main.c:1698      ADJSP +4
.org 0x4C97
    LDI16 RP0,0x0013 ; main.c:1699      LDI16 RP0,0x0013
.org 0x4C9B
    LDI R1,0x00 ; main.c:1700      LDI R1,0
.org 0x4C9E
    PUSH16 RP0 ; main.c:1701      PUSH16 RP0
.org 0x4CA0
    LD16 RP0,[0x81F8] ; main.c:1702      LD16 RP0,[c_6D6F766573]
.org 0x4CA4
    PUSH16 RP0 ; main.c:1703      PUSH16 RP0
.org 0x4CA6
    CALL 0x3DF0 ; main.c:1704      CALL fn_digits_56
.org 0x4CA9
    ADJSP +4 ; main.c:1705      ADJSP +4
.org 0x4CAB
    LDI16 RP0,0x0006 ; main.c:1706      LDI16 RP0,0x0006
.org 0x4CAF
    LDI R1,0x00 ; main.c:1707      LDI R1,0
.org 0x4CB2
    PUSH16 RP0 ; main.c:1708      PUSH16 RP0
.org 0x4CB4
    LDI16 RP0,0x0001 ; main.c:1709      LDI16 RP0,0x0001
.org 0x4CB8
    LDI R1,0x00 ; main.c:1710      LDI R1,0
.org 0x4CBB
    PUSH16 RP0 ; main.c:1711      PUSH16 RP0
.org 0x4CBD
    LDI16 RP0,0x0000 ; main.c:1712      LDI16 RP0,0x0000
.org 0x4CC1
    LDI R1,0x00 ; main.c:1713      LDI R1,0
.org 0x4CC4
    PUSH16 RP0 ; main.c:1714      PUSH16 RP0
.org 0x4CC6
    LDI16 RP0,0x9A12 ; main.c:1715      LDI16 RP0,g_stats_27
.org 0x4CCA
    LDI16 RP1,0x0006 ; main.c:1716      LDI16 RP1,0x0006
.org 0x4CCE
    ADD16 RP0,RP1 ; main.c:1717      ADD16 RP0,RP1
.org 0x4CD0
    PUSH16 RP0 ; main.c:1718      PUSH16 RP0
.org 0x4CD2
    CALL 0x2E58 ; main.c:1719      CALL c_6766785F74657874
.org 0x4CD5
    ADJSP +8 ; main.c:1720      ADJSP +8
.org 0x4CD7
    LDI16 RP0,0x0006 ; main.c:1722      LDI16 RP0,0x0006
.org 0x4CDB
    LDI R1,0x00 ; main.c:1723      LDI R1,0
.org 0x4CDE
    PUSH16 RP0 ; main.c:1724      PUSH16 RP0
.org 0x4CE0
    LDI16 RP0,0x0001 ; main.c:1725      LDI16 RP0,0x0001
.org 0x4CE4
    LDI R1,0x00 ; main.c:1726      LDI R1,0
.org 0x4CE7
    PUSH16 RP0 ; main.c:1727      PUSH16 RP0
.org 0x4CE9
    LDI16 RP0,0x0012 ; main.c:1728      LDI16 RP0,0x0012
.org 0x4CED
    LDI R1,0x00 ; main.c:1729      LDI R1,0
.org 0x4CF0
    PUSH16 RP0 ; main.c:1730      PUSH16 RP0
.org 0x4CF2
    LDI16 RP0,0x0001 ; main.c:1731      LDI16 RP0,0x0001
.org 0x4CF6
    LDI R1,0x00 ; main.c:1732      LDI R1,0
.org 0x4CF9
    PUSH16 RP0 ; main.c:1733      PUSH16 RP0
.org 0x4CFB
    CALL 0x312F ; main.c:1734      CALL c_6766785F70726573656E745F726567696F6E
.org 0x4CFE
    ADJSP +8 ; main.c:1735      ADJSP +8
.org 0x4D00
    LDXI R0,[RP3+4] ; main.c:1739      LDXI R0,[RP3+4]
.org 0x4D03
    LDI R1,0x00 ; main.c:1740      LDI R1,0
.org 0x4D06
    LD R2,[0x99FD] ; main.c:1741      LD R2,[g_notice_6]
.org 0x4D0A
    LDI R3,0x00 ; main.c:1742      LDI R3,0
.org 0x4D0D
    CMP16 RP0,RP1 ; main.c:1743      CMP16 RP0,RP1
.org 0x4D0F
    BNE +37 ; main.c:1744      BNE L_189
.org 0x4D11
    LDXI R0,[RP3+2] ; main.c:1746      LDXI R0,[RP3+2]
.org 0x4D14
    LDI R1,0x00 ; main.c:1747      LDI R1,0
.org 0x4D17
    LD R2,[0x99F9] ; main.c:1748      LD R2,[g_source_2]
.org 0x4D1B
    LDI R3,0x00 ; main.c:1749      LDI R3,0
.org 0x4D1E
    CMP16 RP0,RP1 ; main.c:1750      CMP16 RP0,RP1
.org 0x4D20
    LDI16 RP0,0x0001 ; main.c:1751      LDI16 RP0,1
.org 0x4D24
    BNE +4 ; main.c:1752      BNE +4
.org 0x4D26
    LDI16 RP0,0x0000 ; main.c:1753      LDI16 RP0,0
.org 0x4D2A
    OR R0,R1 ; main.c:1754      OR R0,R1
.org 0x4D2C
    LDI16 RP0,0x0000 ; main.c:1755      LDI16 RP0,0
.org 0x4D30
    BEQ +2 ; main.c:1756      BEQ +2
.org 0x4D32
    INC16 RP0 ; main.c:1757      INC16 RP0
.org 0x4D34
    JR +4 ; main.c:1758      JR L_190
.org 0x4D36
    LDI16 RP0,0x0001 ; main.c:1760      LDI16 RP0,1
.org 0x4D3A
    OR R0,R1 ; main.c:1762      OR R0,R1
.org 0x4D3C
    BNE +15 ; main.c:1763      BNE L_187
.org 0x4D3E
    LDXI16 RP0,[RP3+8] ; main.c:1765      LDXI16 RP0,[RP3+8]
.org 0x4D41
    OR R0,R1 ; main.c:1766      OR R0,R1
.org 0x4D43
    LDI16 RP0,0x0000 ; main.c:1767      LDI16 RP0,0
.org 0x4D47
    BEQ +2 ; main.c:1768      BEQ +2
.org 0x4D49
    INC16 RP0 ; main.c:1769      INC16 RP0
.org 0x4D4B
    JR +4 ; main.c:1770      JR L_188
.org 0x4D4D
    LDI16 RP0,0x0001 ; main.c:1772      LDI16 RP0,1
.org 0x4D51
    OR R0,R1 ; main.c:1774      OR R0,R1
.org 0x4D53
    BEQ +85 ; main.c:1775      BEQ L_185
.org 0x4D55
    LDI16 RP0,0x0000 ; main.c:1778      LDI16 RP0,0x0000
.org 0x4D59
    LDI R1,0x00 ; main.c:1779      LDI R1,0
.org 0x4D5C
    PUSH16 RP0 ; main.c:1780      PUSH16 RP0
.org 0x4D5E
    LDI16 RP0,0x001B ; main.c:1781      LDI16 RP0,0x001B
.org 0x4D62
    LDI R1,0x00 ; main.c:1782      LDI R1,0
.org 0x4D65
    PUSH16 RP0 ; main.c:1783      PUSH16 RP0
.org 0x4D67
    LDI16 RP0,0x0028 ; main.c:1784      LDI16 RP0,0x0028
.org 0x4D6B
    LDI R1,0x00 ; main.c:1785      LDI R1,0
.org 0x4D6E
    PUSH16 RP0 ; main.c:1786      PUSH16 RP0
.org 0x4D70
    LDI16 RP0,0x0001 ; main.c:1787      LDI16 RP0,0x0001
.org 0x4D74
    LDI R1,0x00 ; main.c:1788      LDI R1,0
.org 0x4D77
    PUSH16 RP0 ; main.c:1789      PUSH16 RP0
.org 0x4D79
    CALL 0x3056 ; main.c:1790      CALL c_6766785F636C6561725F726567696F6E
.org 0x4D7C
    ADJSP +8 ; main.c:1791      ADJSP +8
.org 0x4D7E
    CALL 0x45F0 ; main.c:1792      CALL fn_status_62
.org 0x4D81
    LDI16 RP0,0x0000 ; main.c:1793      LDI16 RP0,0x0000
.org 0x4D85
    LDI R1,0x00 ; main.c:1794      LDI R1,0
.org 0x4D88
    PUSH16 RP0 ; main.c:1795      PUSH16 RP0
.org 0x4D8A
    LDI16 RP0,0x001B ; main.c:1796      LDI16 RP0,0x001B
.org 0x4D8E
    LDI R1,0x00 ; main.c:1797      LDI R1,0
.org 0x4D91
    PUSH16 RP0 ; main.c:1798      PUSH16 RP0
.org 0x4D93
    LDI16 RP0,0x0028 ; main.c:1799      LDI16 RP0,0x0028
.org 0x4D97
    LDI R1,0x00 ; main.c:1800      LDI R1,0
.org 0x4D9A
    PUSH16 RP0 ; main.c:1801      PUSH16 RP0
.org 0x4D9C
    LDI16 RP0,0x0001 ; main.c:1802      LDI16 RP0,0x0001
.org 0x4DA0
    LDI R1,0x00 ; main.c:1803      LDI R1,0
.org 0x4DA3
    PUSH16 RP0 ; main.c:1804      PUSH16 RP0
.org 0x4DA5
    CALL 0x312F ; main.c:1805      CALL c_6766785F70726573656E745F726567696F6E
.org 0x4DA8
    ADJSP +8 ; main.c:1806      ADJSP +8
.org 0x4DAA
    LDI16 RP0,0x0000 ; main.c:1810      LDI16 RP0,0
.org 0x4DAE
    LDI16 RP1,0x000E ; main.c:1812      LDI16 RP1,14
.org 0x4DB2
    ADD16 RP3,RP1 ; main.c:1813      ADD16 RP3,RP1
.org 0x4DB4
    RET ; main.c:1814      RET
.org 0x4DB5
    LDI16 RP1,0x0008 ; main.c:1818      LDI16 RP1,8
.org 0x4DB9
    SUB16 RP3,RP1 ; main.c:1819      SUB16 RP3,RP1
.org 0x4DBB
    LDI16 RP1,0xA000 ; main.c:1820      LDI16 RP1,0xA000
.org 0x4DBF
    CMP16 RP3,RP1 ; main.c:1821      CMP16 RP3,RP1
.org 0x4DC1
    BHS +3 ; main.c:1822      BHS +3
.org 0x4DC3
    JMP 0x5895 ; main.c:1823      JMP __frame_fault
.org 0x4DC6
    LDI16 RP0,0x0000 ; main.c:1825      LDI16 RP0,0x0000
.org 0x4DCA
    LDI R1,0x00 ; main.c:1826      LDI R1,0
.org 0x4DCD
    ST [0x99F8],R0 ; main.c:1827      ST [g_row_1+0],R0
.org 0x4DD1
    LD R0,[0x99F7] ; main.c:1828      LD R0,[g_focus_0]
.org 0x4DD5
    LDI R1,0x00 ; main.c:1829      LDI R1,0
.org 0x4DD8
    LDI16 RP1,0x0007 ; main.c:1830      LDI16 RP1,0x0007
.org 0x4DDC
    CMP16 RP0,RP1 ; main.c:1831      CMP16 RP0,RP1
.org 0x4DDE
    BGE +63 ; main.c:1832      BGE L_195
.org 0x4DE0
    LD R0,[0x99F7] ; main.c:1834      LD R0,[g_focus_0]
.org 0x4DE4
    LDI R1,0x00 ; main.c:1835      LDI R1,0
.org 0x4DE7
    LDI R1,0x00 ; main.c:1836      LDI R1,0
.org 0x4DEA
    ST [0x99FE],R0 ; main.c:1837      ST [g_column_7+0],R0
.org 0x4DEE
    LDI16 RP0,0x817C ; main.c:1838      LDI16 RP0,c_636F756E74
.org 0x4DF2
    LD R2,[0x99F7] ; main.c:1839      LD R2,[g_focus_0]
.org 0x4DF6
    LDI R3,0x00 ; main.c:1840      LDI R3,0
.org 0x4DF9
    ADD16 RP0,RP1 ; main.c:1841      ADD16 RP0,RP1
.org 0x4DFB
    LDX R0,[RP0] ; main.c:1842      LDX R0,[RP0]
.org 0x4DFD
    LDI R1,0x00 ; main.c:1843      LDI R1,0
.org 0x4E00
    OR R0,R1 ; main.c:1844      OR R0,R1
.org 0x4E02
    BEQ +27 ; main.c:1845      BEQ L_198
.org 0x4E04
    LDI16 RP0,0x817C ; main.c:1847      LDI16 RP0,c_636F756E74
.org 0x4E08
    LD R2,[0x99F7] ; main.c:1848      LD R2,[g_focus_0]
.org 0x4E0C
    LDI R3,0x00 ; main.c:1849      LDI R3,0
.org 0x4E0F
    ADD16 RP0,RP1 ; main.c:1850      ADD16 RP0,RP1
.org 0x4E11
    LDX R0,[RP0] ; main.c:1851      LDX R0,[RP0]
.org 0x4E13
    LDI R1,0x00 ; main.c:1852      LDI R1,0
.org 0x4E16
    DEC16 RP0 ; main.c:1853      DEC16 RP0
.org 0x4E18
    LDI R1,0x00 ; main.c:1854      LDI R1,0
.org 0x4E1B
    ST [0x99F8],R0 ; main.c:1855      ST [g_row_1+0],R0
.org 0x4E1F
    LDI16 RP0,0x0000 ; main.c:1860      LDI16 RP0,0
.org 0x4E23
    LDI16 RP1,0x0008 ; main.c:1862      LDI16 RP1,8
.org 0x4E27
    ADD16 RP3,RP1 ; main.c:1863      ADD16 RP3,RP1
.org 0x4E29
    RET ; main.c:1864      RET
.org 0x4E2A
    LDI16 RP1,0x0008 ; main.c:1868      LDI16 RP1,8
.org 0x4E2E
    SUB16 RP3,RP1 ; main.c:1869      SUB16 RP3,RP1
.org 0x4E30
    LDI16 RP1,0xA000 ; main.c:1870      LDI16 RP1,0xA000
.org 0x4E34
    CMP16 RP3,RP1 ; main.c:1871      CMP16 RP3,RP1
.org 0x4E36
    BHS +3 ; main.c:1872      BHS +3
.org 0x4E38
    JMP 0x5895 ; main.c:1873      JMP __frame_fault
.org 0x4E3B
    LDS16 RP0,[SP+2] ; main.c:1874      LDS16 RP0,[SP+2]
.org 0x4E3E
    STXI [RP3+0],R0 ; main.c:1875      STXI [RP3+0],R0
.org 0x4E41
    LD R0,[0x99F7] ; main.c:1878      LD R0,[g_focus_0]
.org 0x4E45
    LDI R1,0x00 ; main.c:1879      LDI R1,0
.org 0x4E48
    LDI16 RP1,0x0007 ; main.c:1880      LDI16 RP1,0x0007
.org 0x4E4C
    CMP16 RP0,RP1 ; main.c:1881      CMP16 RP0,RP1
.org 0x4E4E
    BGE +72 ; main.c:1882      BGE L_203
.org 0x4E50
    LDXI R0,[RP3+0] ; main.c:1884      LDXI R0,[RP3+0]
.org 0x4E53
    LDI R1,0x00 ; main.c:1885      LDI R1,0
.org 0x4E56
    OR R0,R1 ; main.c:1886      OR R0,R1
.org 0x4E58
    BEQ +33 ; main.c:1887      BEQ L_206
.org 0x4E5A
    LD R0,[0x99F7] ; main.c:1889      LD R0,[g_focus_0]
.org 0x4E5E
    LDI R1,0x00 ; main.c:1890      LDI R1,0
.org 0x4E61
    LDI16 RP1,0x0006 ; main.c:1891      LDI16 RP1,0x0006
.org 0x4E65
    CMP16 RP0,RP1 ; main.c:1892      CMP16 RP0,RP1
.org 0x4E67
    BGE +16 ; main.c:1893      BGE L_209
.org 0x4E69
    LD R0,[0x99F7] ; main.c:1895      LD R0,[g_focus_0]
.org 0x4E6D
    LDI R1,0x00 ; main.c:1896      LDI R1,0
.org 0x4E70
    INC16 RP0 ; main.c:1897      INC16 RP0
.org 0x4E72
    LDI R1,0x00 ; main.c:1898      LDI R1,0
.org 0x4E75
    ST [0x99F7],R0 ; main.c:1899      ST [g_focus_0+0],R0
.org 0x4E79
    JR +27 ; main.c:1902      JR L_207
.org 0x4E7B
    LD R0,[0x99F7] ; main.c:1904      LD R0,[g_focus_0]
.org 0x4E7F
    LDI R1,0x00 ; main.c:1905      LDI R1,0
.org 0x4E82
    OR R0,R1 ; main.c:1906      OR R0,R1
.org 0x4E84
    BEQ +16 ; main.c:1907      BEQ L_211
.org 0x4E86
    LD R0,[0x99F7] ; main.c:1909      LD R0,[g_focus_0]
.org 0x4E8A
    LDI R1,0x00 ; main.c:1910      LDI R1,0
.org 0x4E8D
    DEC16 RP0 ; main.c:1911      DEC16 RP0
.org 0x4E8F
    LDI R1,0x00 ; main.c:1912      LDI R1,0
.org 0x4E92
    ST [0x99F7],R0 ; main.c:1913      ST [g_focus_0+0],R0
.org 0x4E96
    JR +74 ; main.c:1917      JR L_204
.org 0x4E98
    LDXI R0,[RP3+0] ; main.c:1920      LDXI R0,[RP3+0]
.org 0x4E9B
    LDI R1,0x00 ; main.c:1921      LDI R1,0
.org 0x4E9E
    OR R0,R1 ; main.c:1922      OR R0,R1
.org 0x4EA0
    BEQ +33 ; main.c:1923      BEQ L_214
.org 0x4EA2
    LD R0,[0x99F7] ; main.c:1925      LD R0,[g_focus_0]
.org 0x4EA6
    LDI R1,0x00 ; main.c:1926      LDI R1,0
.org 0x4EA9
    LDI16 RP1,0x000C ; main.c:1927      LDI16 RP1,0x000C
.org 0x4EAD
    CMP16 RP0,RP1 ; main.c:1928      CMP16 RP0,RP1
.org 0x4EAF
    BGE +16 ; main.c:1929      BGE L_217
.org 0x4EB1
    LD R0,[0x99F7] ; main.c:1931      LD R0,[g_focus_0]
.org 0x4EB5
    LDI R1,0x00 ; main.c:1932      LDI R1,0
.org 0x4EB8
    INC16 RP0 ; main.c:1933      INC16 RP0
.org 0x4EBA
    LDI R1,0x00 ; main.c:1934      LDI R1,0
.org 0x4EBD
    ST [0x99F7],R0 ; main.c:1935      ST [g_focus_0+0],R0
.org 0x4EC1
    JR +31 ; main.c:1938      JR L_215
.org 0x4EC3
    LD R0,[0x99F7] ; main.c:1940      LD R0,[g_focus_0]
.org 0x4EC7
    LDI R1,0x00 ; main.c:1941      LDI R1,0
.org 0x4ECA
    LDI16 RP1,0x0007 ; main.c:1942      LDI16 RP1,0x0007
.org 0x4ECE
    CMP16 RP0,RP1 ; main.c:1943      CMP16 RP0,RP1
.org 0x4ED0
    BLE +16 ; main.c:1944      BLE L_219
.org 0x4ED2
    LD R0,[0x99F7] ; main.c:1946      LD R0,[g_focus_0]
.org 0x4ED6
    LDI R1,0x00 ; main.c:1947      LDI R1,0
.org 0x4ED9
    DEC16 RP0 ; main.c:1948      DEC16 RP0
.org 0x4EDB
    LDI R1,0x00 ; main.c:1949      LDI R1,0
.org 0x4EDE
    ST [0x99F7],R0 ; main.c:1950      ST [g_focus_0+0],R0
.org 0x4EE2
    CALL 0x4DB5 ; main.c:1956      CALL fn_setrow_66
.org 0x4EE5
    LDI16 RP0,0x0000 ; main.c:1958      LDI16 RP0,0
.org 0x4EE9
    LDI16 RP1,0x0008 ; main.c:1960      LDI16 RP1,8
.org 0x4EED
    ADD16 RP3,RP1 ; main.c:1961      ADD16 RP3,RP1
.org 0x4EEF
    RET ; main.c:1962      RET
.org 0x4EF0
    LDI16 RP1,0x0008 ; main.c:1966      LDI16 RP1,8
.org 0x4EF4
    SUB16 RP3,RP1 ; main.c:1967      SUB16 RP3,RP1
.org 0x4EF6
    LDI16 RP1,0xA000 ; main.c:1968      LDI16 RP1,0xA000
.org 0x4EFA
    CMP16 RP3,RP1 ; main.c:1969      CMP16 RP3,RP1
.org 0x4EFC
    BHS +3 ; main.c:1970      BHS +3
.org 0x4EFE
    JMP 0x5895 ; main.c:1971      JMP __frame_fault
.org 0x4F01
    LDS16 RP0,[SP+2] ; main.c:1972      LDS16 RP0,[SP+2]
.org 0x4F04
    STXI [RP3+0],R0 ; main.c:1973      STXI [RP3+0],R0
.org 0x4F07
    LD R0,[0x99F7] ; main.c:1976      LD R0,[g_focus_0]
.org 0x4F0B
    LDI R1,0x00 ; main.c:1977      LDI R1,0
.org 0x4F0E
    LDI16 RP1,0x0007 ; main.c:1978      LDI16 RP1,0x0007
.org 0x4F12
    CMP16 RP0,RP1 ; main.c:1979      CMP16 RP0,RP1
.org 0x4F14
    BLT +3 ; main.c:1980      BLT +3
.org 0x4F16
    JMP 0x5034 ; main.c:1981      JMP L_224
.org 0x4F19
    LDXI R0,[RP3+0] ; main.c:1983      LDXI R0,[RP3+0]
.org 0x4F1C
    LDI R1,0x00 ; main.c:1984      LDI R1,0
.org 0x4F1F
    OR R0,R1 ; main.c:1985      OR R0,R1
.org 0x4F21
    BEQ +56 ; main.c:1986      BEQ L_227
.org 0x4F23
    LD R0,[0x99F8] ; main.c:1988      LD R0,[g_row_1]
.org 0x4F27
    LDI R1,0x00 ; main.c:1989      LDI R1,0
.org 0x4F2A
    INC16 RP0 ; main.c:1990      INC16 RP0
.org 0x4F2C
    PUSH16 RP0 ; main.c:1991      PUSH16 RP0
.org 0x4F2E
    LDI16 RP0,0x817C ; main.c:1992      LDI16 RP0,c_636F756E74
.org 0x4F32
    LD R2,[0x99F7] ; main.c:1993      LD R2,[g_focus_0]
.org 0x4F36
    LDI R3,0x00 ; main.c:1994      LDI R3,0
.org 0x4F39
    ADD16 RP0,RP1 ; main.c:1995      ADD16 RP0,RP1
.org 0x4F3B
    LDX R0,[RP0] ; main.c:1996      LDX R0,[RP0]
.org 0x4F3D
    LDI R1,0x00 ; main.c:1997      LDI R1,0
.org 0x4F40
    MOV16 RP1,RP0 ; main.c:1998      MOV16 RP1,RP0
.org 0x4F42
    POP16 RP0 ; main.c:1999      POP16 RP0
.org 0x4F44
    CMP16 RP0,RP1 ; main.c:2000      CMP16 RP0,RP1
.org 0x4F46
    BGE +16 ; main.c:2001      BGE L_230
.org 0x4F48
    LD R0,[0x99F8] ; main.c:2003      LD R0,[g_row_1]
.org 0x4F4C
    LDI R1,0x00 ; main.c:2004      LDI R1,0
.org 0x4F4F
    INC16 RP0 ; main.c:2005      INC16 RP0
.org 0x4F51
    LDI R1,0x00 ; main.c:2006      LDI R1,0
.org 0x4F54
    ST [0x99F8],R0 ; main.c:2007      ST [g_row_1+0],R0
.org 0x4F58
    JMP 0x5031 ; main.c:2010      JMP L_228
.org 0x4F5B
    LD R0,[0x99F9] ; main.c:2013      LD R0,[g_source_2]
.org 0x4F5F
    LDI R1,0x00 ; main.c:2014      LDI R1,0
.org 0x4F62
    LDI16 RP1,0x00FF ; main.c:2015      LDI16 RP1,0x00FF
.org 0x4F66
    CMP16 RP0,RP1 ; main.c:2016      CMP16 RP0,RP1
.org 0x4F68
    BNE +55 ; main.c:2017      BNE L_234
.org 0x4F6A
    LD R0,[0x99F8] ; main.c:2019      LD R0,[g_row_1]
.org 0x4F6E
    LDI R1,0x00 ; main.c:2020      LDI R1,0
.org 0x4F71
    PUSH16 RP0 ; main.c:2021      PUSH16 RP0
.org 0x4F73
    LDI16 RP0,0x8183 ; main.c:2022      LDI16 RP0,c_68696464656E
.org 0x4F77
    LD R2,[0x99F7] ; main.c:2023      LD R2,[g_focus_0]
.org 0x4F7B
    LDI R3,0x00 ; main.c:2024      LDI R3,0
.org 0x4F7E
    ADD16 RP0,RP1 ; main.c:2025      ADD16 RP0,RP1
.org 0x4F80
    LDX R0,[RP0] ; main.c:2026      LDX R0,[RP0]
.org 0x4F82
    LDI R1,0x00 ; main.c:2027      LDI R1,0
.org 0x4F85
    MOV16 RP1,RP0 ; main.c:2028      MOV16 RP1,RP0
.org 0x4F87
    POP16 RP0 ; main.c:2029      POP16 RP0
.org 0x4F89
    CMP16 RP0,RP1 ; main.c:2030      CMP16 RP0,RP1
.org 0x4F8B
    LDI16 RP0,0x0001 ; main.c:2031      LDI16 RP0,1
.org 0x4F8F
    BGT +4 ; main.c:2032      BGT +4
.org 0x4F91
    LDI16 RP0,0x0000 ; main.c:2033      LDI16 RP0,0
.org 0x4F95
    OR R0,R1 ; main.c:2034      OR R0,R1
.org 0x4F97
    LDI16 RP0,0x0000 ; main.c:2035      LDI16 RP0,0
.org 0x4F9B
    BEQ +2 ; main.c:2036      BEQ +2
.org 0x4F9D
    INC16 RP0 ; main.c:2037      INC16 RP0
.org 0x4F9F
    JR +4 ; main.c:2038      JR L_235
.org 0x4FA1
    LDI16 RP0,0x0000 ; main.c:2040      LDI16 RP0,0
.org 0x4FA5
    OR R0,R1 ; main.c:2042      OR R0,R1
.org 0x4FA7
    BEQ +19 ; main.c:2043      BEQ L_232
.org 0x4FA9
    LD R0,[0x99F8] ; main.c:2045      LD R0,[g_row_1]
.org 0x4FAD
    LDI R1,0x00 ; main.c:2046      LDI R1,0
.org 0x4FB0
    DEC16 RP0 ; main.c:2047      DEC16 RP0
.org 0x4FB2
    LDI R1,0x00 ; main.c:2048      LDI R1,0
.org 0x4FB5
    ST [0x99F8],R0 ; main.c:2049      ST [g_row_1+0],R0
.org 0x4FB9
    JMP 0x5031 ; main.c:2050      JMP L_233
.org 0x4FBC
    LD R0,[0x99F7] ; main.c:2053      LD R0,[g_focus_0]
.org 0x4FC0
    LDI R1,0x00 ; main.c:2054      LDI R1,0
.org 0x4FC3
    LDI R1,0x00 ; main.c:2055      LDI R1,0
.org 0x4FC6
    ST [0x99FE],R0 ; main.c:2056      ST [g_column_7+0],R0
.org 0x4FCA
    LD R0,[0x99F7] ; main.c:2057      LD R0,[g_focus_0]
.org 0x4FCE
    LDI R1,0x00 ; main.c:2058      LDI R1,0
.org 0x4FD1
    OR R0,R1 ; main.c:2059      OR R0,R1
.org 0x4FD3
    BNE +13 ; main.c:2060      BNE L_237
.org 0x4FD5
    LDI16 RP0,0x0007 ; main.c:2062      LDI16 RP0,0x0007
.org 0x4FD9
    LDI R1,0x00 ; main.c:2063      LDI R1,0
.org 0x4FDC
    ST [0x99F7],R0 ; main.c:2064      ST [g_focus_0+0],R0
.org 0x4FE0
    JR +76 ; main.c:2065      JR L_238
.org 0x4FE2
    LD R0,[0x99F7] ; main.c:2067      LD R0,[g_focus_0]
.org 0x4FE6
    LDI R1,0x00 ; main.c:2068      LDI R1,0
.org 0x4FE9
    LDI16 RP1,0x0001 ; main.c:2069      LDI16 RP1,0x0001
.org 0x4FED
    CMP16 RP0,RP1 ; main.c:2070      CMP16 RP0,RP1
.org 0x4FEF
    BNE +13 ; main.c:2071      BNE L_239
.org 0x4FF1
    LDI16 RP0,0x0008 ; main.c:2073      LDI16 RP0,0x0008
.org 0x4FF5
    LDI R1,0x00 ; main.c:2074      LDI R1,0
.org 0x4FF8
    ST [0x99F7],R0 ; main.c:2075      ST [g_focus_0+0],R0
.org 0x4FFC
    JR +48 ; main.c:2076      JR L_240
.org 0x4FFE
    LD R0,[0x99F7] ; main.c:2078      LD R0,[g_focus_0]
.org 0x5002
    LDI R1,0x00 ; main.c:2079      LDI R1,0
.org 0x5005
    LDI16 RP1,0x0004 ; main.c:2080      LDI16 RP1,0x0004
.org 0x5009
    CMP16 RP0,RP1 ; main.c:2081      CMP16 RP0,RP1
.org 0x500B
    BGE +13 ; main.c:2082      BGE L_241
.org 0x500D
    LDI16 RP0,0x0009 ; main.c:2084      LDI16 RP0,0x0009
.org 0x5011
    LDI R1,0x00 ; main.c:2085      LDI R1,0
.org 0x5014
    ST [0x99F7],R0 ; main.c:2086      ST [g_focus_0+0],R0
.org 0x5018
    JR +20 ; main.c:2087      JR L_242
.org 0x501A
    LD R0,[0x99F7] ; main.c:2089      LD R0,[g_focus_0]
.org 0x501E
    LDI R1,0x00 ; main.c:2090      LDI R1,0
.org 0x5021
    LDI16 RP1,0x0006 ; main.c:2091      LDI16 RP1,0x0006
.org 0x5025
    ADD16 RP0,RP1 ; main.c:2092      ADD16 RP0,RP1
.org 0x5027
    LDI R1,0x00 ; main.c:2093      LDI R1,0
.org 0x502A
    ST [0x99F7],R0 ; main.c:2094      ST [g_focus_0+0],R0
.org 0x502E
    CALL 0x4DB5 ; main.c:2098      CALL fn_setrow_66
.org 0x5031
    JMP 0x50C6 ; main.c:2103      JMP L_225
.org 0x5034
    LDXI R0,[RP3+0] ; main.c:2106      LDXI R0,[RP3+0]
.org 0x5037
    LDI R1,0x00 ; main.c:2107      LDI R1,0
.org 0x503A
    OR R0,R1 ; main.c:2108      OR R0,R1
.org 0x503C
    BNE +3 ; main.c:2109      BNE +3
.org 0x503E
    JMP 0x50C6 ; main.c:2110      JMP L_243
.org 0x5041
    LD R0,[0x99F7] ; main.c:2111      LD R0,[g_focus_0]
.org 0x5045
    LDI R1,0x00 ; main.c:2112      LDI R1,0
.org 0x5048
    LDI16 RP1,0x0007 ; main.c:2113      LDI16 RP1,0x0007
.org 0x504C
    CMP16 RP0,RP1 ; main.c:2114      CMP16 RP0,RP1
.org 0x504E
    BNE +13 ; main.c:2115      BNE L_246
.org 0x5050
    LDI16 RP0,0x0000 ; main.c:2117      LDI16 RP0,0x0000
.org 0x5054
    LDI R1,0x00 ; main.c:2118      LDI R1,0
.org 0x5057
    ST [0x99F7],R0 ; main.c:2119      ST [g_focus_0+0],R0
.org 0x505B
    JR +102 ; main.c:2120      JR L_247
.org 0x505D
    LD R0,[0x99F7] ; main.c:2122      LD R0,[g_focus_0]
.org 0x5061
    LDI R1,0x00 ; main.c:2123      LDI R1,0
.org 0x5064
    LDI16 RP1,0x0008 ; main.c:2124      LDI16 RP1,0x0008
.org 0x5068
    CMP16 RP0,RP1 ; main.c:2125      CMP16 RP0,RP1
.org 0x506A
    BNE +13 ; main.c:2126      BNE L_248
.org 0x506C
    LDI16 RP0,0x0001 ; main.c:2128      LDI16 RP0,0x0001
.org 0x5070
    LDI R1,0x00 ; main.c:2129      LDI R1,0
.org 0x5073
    ST [0x99F7],R0 ; main.c:2130      ST [g_focus_0+0],R0
.org 0x5077
    JR +74 ; main.c:2131      JR L_249
.org 0x5079
    LD R0,[0x99F7] ; main.c:2133      LD R0,[g_focus_0]
.org 0x507D
    LDI R1,0x00 ; main.c:2134      LDI R1,0
.org 0x5080
    LDI16 RP1,0x0009 ; main.c:2135      LDI16 RP1,0x0009
.org 0x5084
    CMP16 RP0,RP1 ; main.c:2136      CMP16 RP0,RP1
.org 0x5086
    BNE +39 ; main.c:2137      BNE L_250
.org 0x5088
    LDI16 RP0,0x0003 ; main.c:2139      LDI16 RP0,0x0003
.org 0x508C
    LDI R1,0x00 ; main.c:2140      LDI R1,0
.org 0x508F
    ST [0x99F7],R0 ; main.c:2141      ST [g_focus_0+0],R0
.org 0x5093
    LD R0,[0x99FE] ; main.c:2142      LD R0,[g_column_7]
.org 0x5097
    LDI R1,0x00 ; main.c:2143      LDI R1,0
.org 0x509A
    LDI16 RP1,0x0002 ; main.c:2144      LDI16 RP1,0x0002
.org 0x509E
    CMP16 RP0,RP1 ; main.c:2145      CMP16 RP0,RP1
.org 0x50A0
    BNE +11 ; main.c:2146      BNE L_253
.org 0x50A2
    LDI16 RP0,0x0002 ; main.c:2148      LDI16 RP0,0x0002
.org 0x50A6
    LDI R1,0x00 ; main.c:2149      LDI R1,0
.org 0x50A9
    ST [0x99F7],R0 ; main.c:2150      ST [g_focus_0+0],R0
.org 0x50AD
    JR +20 ; main.c:2153      JR L_251
.org 0x50AF
    LD R0,[0x99F7] ; main.c:2155      LD R0,[g_focus_0]
.org 0x50B3
    LDI R1,0x00 ; main.c:2156      LDI R1,0
.org 0x50B6
    LDI16 RP1,0x0006 ; main.c:2157      LDI16 RP1,0x0006
.org 0x50BA
    SUB16 RP0,RP1 ; main.c:2158      SUB16 RP0,RP1
.org 0x50BC
    LDI R1,0x00 ; main.c:2159      LDI R1,0
.org 0x50BF
    ST [0x99F7],R0 ; main.c:2160      ST [g_focus_0+0],R0
.org 0x50C3
    CALL 0x4DB5 ; main.c:2164      CALL fn_setrow_66
.org 0x50C6
    LDI16 RP0,0x0000 ; main.c:2169      LDI16 RP0,0
.org 0x50CA
    LDI16 RP1,0x0008 ; main.c:2171      LDI16 RP1,8
.org 0x50CE
    ADD16 RP3,RP1 ; main.c:2172      ADD16 RP3,RP1
.org 0x50D0
    RET ; main.c:2173      RET
.org 0x50D1
    LDI16 RP1,0x0010 ; main.c:2177      LDI16 RP1,16
.org 0x50D5
    SUB16 RP3,RP1 ; main.c:2178      SUB16 RP3,RP1
.org 0x50D7
    LDI16 RP1,0xA000 ; main.c:2179      LDI16 RP1,0xA000
.org 0x50DB
    CMP16 RP3,RP1 ; main.c:2180      CMP16 RP3,RP1
.org 0x50DD
    BHS +3 ; main.c:2181      BHS +3
.org 0x50DF
    JMP 0x5895 ; main.c:2182      JMP __frame_fault
.org 0x50E2
    LDI16 RP0,0x0000 ; main.c:2185      LDI16 RP0,0x0000
.org 0x50E6
    LDI R1,0x00 ; main.c:2186      LDI R1,0
.org 0x50E9
    STXI [RP3+2],R0 ; main.c:2187      STXI [RP3+2],R0
.org 0x50EC
    LDI16 RP0,0x0000 ; main.c:2189      LDI16 RP0,0x0000
.org 0x50F0
    LDI R1,0x00 ; main.c:2190      LDI R1,0
.org 0x50F3
    STXI [RP3+3],R0 ; main.c:2191      STXI [RP3+3],R0
.org 0x50F6
    CALL 0x0F91 ; main.c:2199      CALL c_61686E385F746578745F7265736574
.org 0x50F9
    CALL 0x2B7B ; main.c:2200      CALL c_6766785F696E6974
.org 0x50FC
    LD16 RP0,[0x99FB] ; main.c:2201      LD16 RP0,[g_seed_4]
.org 0x5100
    PUSH16 RP0 ; main.c:2202      PUSH16 RP0
.org 0x5102
    CALL 0x14C7 ; main.c:2203      CALL c_6465616C
.org 0x5105
    ADJSP +2 ; main.c:2204      ADJSP +2
.org 0x5107
    CALL 0x3F0C ; main.c:2205      CALL fn_clock_reset_58
.org 0x510A
    CALL 0x47B0 ; main.c:2206      CALL fn_render_63
.org 0x510D
    CALL 0x5A96 ; main.c:2207      CALL c_6D757369635F696E6974
.org 0x5110
    JMP 0x5873 ; main.c:2208      JMP L_271
.org 0x5113
    CALL 0x5E63 ; main.c:2210      CALL c_6B65795F6972715F706F70
.org 0x5116
    STXI16 [RP3+0],RP0 ; main.c:2211      STXI16 [RP3+0],RP0
.org 0x5119
    CALL 0x3F3F ; main.c:2212      CALL fn_clock_poll_59
.org 0x511C
    LDXI16 RP0,[RP3+0] ; main.c:2213      LDXI16 RP0,[RP3+0]
.org 0x511F
    LDI16 RP1,0xFFFE ; main.c:2214      LDI16 RP1,0xFFFE
.org 0x5123
    CMP16 RP0,RP1 ; main.c:2215      CMP16 RP0,RP1
.org 0x5125
    BNE +23 ; main.c:2216      BNE L_273
.org 0x5127
    LDI16 RP0,0x0000 ; main.c:2218      LDI16 RP0,0x0000
.org 0x512B
    LDI R1,0x00 ; main.c:2219      LDI R1,0
.org 0x512E
    STXI [RP3+2],R0 ; main.c:2220      STXI [RP3+2],R0
.org 0x5131
    LDI16 RP0,0x0000 ; main.c:2221      LDI16 RP0,0x0000
.org 0x5135
    LDI R1,0x00 ; main.c:2222      LDI R1,0
.org 0x5138
    STXI [RP3+3],R0 ; main.c:2223      STXI [RP3+3],R0
.org 0x513B
    JMP 0x5873 ; main.c:2224      JMP L_269
.org 0x513E
    LDXI16 RP0,[RP3+0] ; main.c:2227      LDXI16 RP0,[RP3+0]
.org 0x5141
    LDI16 RP1,0xFFFF ; main.c:2228      LDI16 RP1,0xFFFF
.org 0x5145
    CMP16 RP0,RP1 ; main.c:2229      CMP16 RP0,RP1
.org 0x5147
    BNE +13 ; main.c:2230      BNE L_276
.org 0x5149
    LD16 RP0,[0x99FB] ; main.c:2232      LD16 RP0,[g_seed_4]
.org 0x514D
    INC16 RP0 ; main.c:2233      INC16 RP0
.org 0x514F
    ST16 [0x99FB],RP0 ; main.c:2234      ST16 [g_seed_4+0],RP0
.org 0x5153
    JMP 0x5873 ; main.c:2235      JMP L_269
.org 0x5156
    LDXI16 RP0,[RP3+0] ; main.c:2238      LDXI16 RP0,[RP3+0]
.org 0x5159
    LDI16 RP1,0x00E0 ; main.c:2239      LDI16 RP1,0x00E0
.org 0x515D
    CMP16 RP0,RP1 ; main.c:2240      CMP16 RP0,RP1
.org 0x515F
    BNE +13 ; main.c:2241      BNE L_279
.org 0x5161
    LDI16 RP0,0x0001 ; main.c:2243      LDI16 RP0,0x0001
.org 0x5165
    LDI R1,0x00 ; main.c:2244      LDI R1,0
.org 0x5168
    STXI [RP3+2],R0 ; main.c:2245      STXI [RP3+2],R0
.org 0x516B
    JMP 0x5873 ; main.c:2246      JMP L_269
.org 0x516E
    LDXI16 RP0,[RP3+0] ; main.c:2249      LDXI16 RP0,[RP3+0]
.org 0x5171
    LDI16 RP1,0x00F0 ; main.c:2250      LDI16 RP1,0x00F0
.org 0x5175
    CMP16 RP0,RP1 ; main.c:2251      CMP16 RP0,RP1
.org 0x5177
    BNE +13 ; main.c:2252      BNE L_282
.org 0x5179
    LDI16 RP0,0x0001 ; main.c:2254      LDI16 RP0,0x0001
.org 0x517D
    LDI R1,0x00 ; main.c:2255      LDI R1,0
.org 0x5180
    STXI [RP3+3],R0 ; main.c:2256      STXI [RP3+3],R0
.org 0x5183
    JMP 0x5873 ; main.c:2257      JMP L_269
.org 0x5186
    LDXI R0,[RP3+3] ; main.c:2260      LDXI R0,[RP3+3]
.org 0x5189
    LDI R1,0x00 ; main.c:2261      LDI R1,0
.org 0x518C
    OR R0,R1 ; main.c:2262      OR R0,R1
.org 0x518E
    LDI16 RP0,0x0000 ; main.c:2263      LDI16 RP0,0
.org 0x5192
    BNE +2 ; main.c:2264      BNE +2
.org 0x5194
    INC16 RP0 ; main.c:2265      INC16 RP0
.org 0x5196
    OR R0,R1 ; main.c:2266      OR R0,R1
.org 0x5198
    BNE +3 ; main.c:2267      BNE +3
.org 0x519A
    JMP 0x585F ; main.c:2268      JMP L_285
.org 0x519D
    LD R0,[0x99F7] ; main.c:2269      LD R0,[g_focus_0]
.org 0x51A1
    LDI R1,0x00 ; main.c:2270      LDI R1,0
.org 0x51A4
    LDI R1,0x00 ; main.c:2271      LDI R1,0
.org 0x51A7
    STXI [RP3+4],R0 ; main.c:2272      STXI [RP3+4],R0
.org 0x51AA
    LD R0,[0x99F8] ; main.c:2273      LD R0,[g_row_1]
.org 0x51AE
    LDI R1,0x00 ; main.c:2274      LDI R1,0
.org 0x51B1
    LDI R1,0x00 ; main.c:2275      LDI R1,0
.org 0x51B4
    STXI [RP3+5],R0 ; main.c:2276      STXI [RP3+5],R0
.org 0x51B7
    LD R0,[0x99F9] ; main.c:2277      LD R0,[g_source_2]
.org 0x51BB
    LDI R1,0x00 ; main.c:2278      LDI R1,0
.org 0x51BE
    LDI R1,0x00 ; main.c:2279      LDI R1,0
.org 0x51C1
    STXI [RP3+6],R0 ; main.c:2280      STXI [RP3+6],R0
.org 0x51C4
    LD R0,[0x99FA] ; main.c:2281      LD R0,[g_source_row_3]
.org 0x51C8
    LDI R1,0x00 ; main.c:2282      LDI R1,0
.org 0x51CB
    LDI R1,0x00 ; main.c:2283      LDI R1,0
.org 0x51CE
    STXI [RP3+7],R0 ; main.c:2284      STXI [RP3+7],R0
.org 0x51D1
    LD R0,[0x99FD] ; main.c:2285      LD R0,[g_notice_6]
.org 0x51D5
    LDI R1,0x00 ; main.c:2286      LDI R1,0
.org 0x51D8
    LDI R1,0x00 ; main.c:2287      LDI R1,0
.org 0x51DB
    STXI [RP3+8],R0 ; main.c:2288      STXI [RP3+8],R0
.org 0x51DE
    LDI16 RP0,0x0000 ; main.c:2289      LDI16 RP0,0x0000
.org 0x51E2
    LDI R1,0x00 ; main.c:2290      LDI R1,0
.org 0x51E5
    STXI [RP3+9],R0 ; main.c:2291      STXI [RP3+9],R0
.org 0x51E8
    LDI16 RP0,0x0000 ; main.c:2292      LDI16 RP0,0x0000
.org 0x51EC
    LDI R1,0x00 ; main.c:2293      LDI R1,0
.org 0x51EF
    ST [0x99FD],R0 ; main.c:2294      ST [g_notice_6+0],R0
.org 0x51F3
    LDXI R0,[RP3+2] ; main.c:2295      LDXI R0,[RP3+2]
.org 0x51F6
    LDI R1,0x00 ; main.c:2296      LDI R1,0
.org 0x51F9
    OR R0,R1 ; main.c:2297      OR R0,R1
.org 0x51FB
    LDI16 RP0,0x0000 ; main.c:2298      LDI16 RP0,0
.org 0x51FF
    BNE +2 ; main.c:2299      BNE +2
.org 0x5201
    INC16 RP0 ; main.c:2300      INC16 RP0
.org 0x5203
    OR R0,R1 ; main.c:2301      OR R0,R1
.org 0x5205
    BEQ +31 ; main.c:2302      BEQ L_290
.org 0x5207
    LDXI16 RP0,[RP3+0] ; main.c:2304      LDXI16 RP0,[RP3+0]
.org 0x520A
    LDI16 RP1,0x0009 ; main.c:2305      LDI16 RP1,0x0009
.org 0x520E
    CMP16 RP0,RP1 ; main.c:2306      CMP16 RP0,RP1
.org 0x5210
    LDI16 RP0,0x0001 ; main.c:2307      LDI16 RP0,1
.org 0x5214
    BEQ +4 ; main.c:2308      BEQ +4
.org 0x5216
    LDI16 RP0,0x0000 ; main.c:2309      LDI16 RP0,0
.org 0x521A
    OR R0,R1 ; main.c:2310      OR R0,R1
.org 0x521C
    LDI16 RP0,0x0000 ; main.c:2311      LDI16 RP0,0
.org 0x5220
    BEQ +2 ; main.c:2312      BEQ +2
.org 0x5222
    INC16 RP0 ; main.c:2313      INC16 RP0
.org 0x5224
    JR +4 ; main.c:2314      JR L_291
.org 0x5226
    LDI16 RP0,0x0000 ; main.c:2316      LDI16 RP0,0
.org 0x522A
    OR R0,R1 ; main.c:2318      OR R0,R1
.org 0x522C
    BEQ +3 ; main.c:2319      BEQ L_288
.org 0x522E
    JMP 0x587E ; main.c:2321      JMP L_270
.org 0x5231
    LDXI R0,[RP3+2] ; main.c:2323      LDXI R0,[RP3+2]
.org 0x5234
    LDI R1,0x00 ; main.c:2324      LDI R1,0
.org 0x5237
    OR R0,R1 ; main.c:2325      OR R0,R1
.org 0x5239
    LDI16 RP0,0x0000 ; main.c:2326      LDI16 RP0,0
.org 0x523D
    BNE +2 ; main.c:2327      BNE +2
.org 0x523F
    INC16 RP0 ; main.c:2328      INC16 RP0
.org 0x5241
    OR R0,R1 ; main.c:2329      OR R0,R1
.org 0x5243
    BEQ +31 ; main.c:2330      BEQ L_294
.org 0x5245
    LDXI16 RP0,[RP3+0] ; main.c:2332      LDXI16 RP0,[RP3+0]
.org 0x5248
    LDI16 RP1,0x0006 ; main.c:2333      LDI16 RP1,0x0006
.org 0x524C
    CMP16 RP0,RP1 ; main.c:2334      CMP16 RP0,RP1
.org 0x524E
    LDI16 RP0,0x0001 ; main.c:2335      LDI16 RP0,1
.org 0x5252
    BEQ +4 ; main.c:2336      BEQ +4
.org 0x5254
    LDI16 RP0,0x0000 ; main.c:2337      LDI16 RP0,0
.org 0x5258
    OR R0,R1 ; main.c:2338      OR R0,R1
.org 0x525A
    LDI16 RP0,0x0000 ; main.c:2339      LDI16 RP0,0
.org 0x525E
    BEQ +2 ; main.c:2340      BEQ +2
.org 0x5260
    INC16 RP0 ; main.c:2341      INC16 RP0
.org 0x5262
    JR +4 ; main.c:2342      JR L_295
.org 0x5264
    LDI16 RP0,0x0000 ; main.c:2344      LDI16 RP0,0
.org 0x5268
    OR R0,R1 ; main.c:2346      OR R0,R1
.org 0x526A
    BEQ +63 ; main.c:2347      BEQ L_292
.org 0x526C
    LDI16 RP0,0x0001 ; main.c:2349      LDI16 RP0,0x0001
.org 0x5270
    LDI R1,0x00 ; main.c:2350      LDI R1,0
.org 0x5273
    STXI [RP3+9],R0 ; main.c:2351      STXI [RP3+9],R0
.org 0x5276
    LD16 RP0,[0x99FB] ; main.c:2352      LD16 RP0,[g_seed_4]
.org 0x527A
    PUSH16 RP0 ; main.c:2353      PUSH16 RP0
.org 0x527C
    CALL 0x14C7 ; main.c:2354      CALL c_6465616C
.org 0x527F
    ADJSP +2 ; main.c:2355      ADJSP +2
.org 0x5281
    CALL 0x3F0C ; main.c:2356      CALL fn_clock_reset_58
.org 0x5284
    CALL 0x5BA0 ; main.c:2357      CALL c_6D757369635F7265736574
.org 0x5287
    LDI16 RP0,0x00FF ; main.c:2358      LDI16 RP0,0x00FF
.org 0x528B
    LDI R1,0x00 ; main.c:2359      LDI R1,0
.org 0x528E
    ST [0x99F9],R0 ; main.c:2360      ST [g_source_2+0],R0
.org 0x5292
    LDI16 RP0,0x0007 ; main.c:2361      LDI16 RP0,0x0007
.org 0x5296
    LDI R1,0x00 ; main.c:2362      LDI R1,0
.org 0x5299
    ST [0x99F7],R0 ; main.c:2363      ST [g_focus_0+0],R0
.org 0x529D
    LDI16 RP0,0x0000 ; main.c:2364      LDI16 RP0,0x0000
.org 0x52A1
    LDI R1,0x00 ; main.c:2365      LDI R1,0
.org 0x52A4
    ST [0x99F8],R0 ; main.c:2366      ST [g_row_1+0],R0
.org 0x52A8
    JMP 0x5807 ; main.c:2368      JMP L_293
.org 0x52AB
    LDXI R0,[RP3+2] ; main.c:2370      LDXI R0,[RP3+2]
.org 0x52AE
    LDI R1,0x00 ; main.c:2371      LDI R1,0
.org 0x52B1
    OR R0,R1 ; main.c:2372      OR R0,R1
.org 0x52B3
    LDI16 RP0,0x0000 ; main.c:2373      LDI16 RP0,0
.org 0x52B7
    BNE +2 ; main.c:2374      BNE +2
.org 0x52B9
    INC16 RP0 ; main.c:2375      INC16 RP0
.org 0x52BB
    OR R0,R1 ; main.c:2376      OR R0,R1
.org 0x52BD
    BEQ +31 ; main.c:2377      BEQ L_299
.org 0x52BF
    LDXI16 RP0,[RP3+0] ; main.c:2379      LDXI16 RP0,[RP3+0]
.org 0x52C2
    LDI16 RP1,0x000B ; main.c:2380      LDI16 RP1,0x000B
.org 0x52C6
    CMP16 RP0,RP1 ; main.c:2381      CMP16 RP0,RP1
.org 0x52C8
    LDI16 RP0,0x0001 ; main.c:2382      LDI16 RP0,1
.org 0x52CC
    BEQ +4 ; main.c:2383      BEQ +4
.org 0x52CE
    LDI16 RP0,0x0000 ; main.c:2384      LDI16 RP0,0
.org 0x52D2
    OR R0,R1 ; main.c:2385      OR R0,R1
.org 0x52D4
    LDI16 RP0,0x0000 ; main.c:2386      LDI16 RP0,0
.org 0x52D8
    BEQ +2 ; main.c:2387      BEQ +2
.org 0x52DA
    INC16 RP0 ; main.c:2388      INC16 RP0
.org 0x52DC
    JR +4 ; main.c:2389      JR L_300
.org 0x52DE
    LDI16 RP0,0x0000 ; main.c:2391      LDI16 RP0,0
.org 0x52E2
    OR R0,R1 ; main.c:2393      OR R0,R1
.org 0x52E4
    BEQ +6 ; main.c:2394      BEQ L_297
.org 0x52E6
    CALL 0x5CFD ; main.c:2396      CALL c_6D757369635F746F67676C65
.org 0x52E9
    JMP 0x5807 ; main.c:2397      JMP L_298
.org 0x52EC
    LDXI R0,[RP3+2] ; main.c:2399      LDXI R0,[RP3+2]
.org 0x52EF
    LDI R1,0x00 ; main.c:2400      LDI R1,0
.org 0x52F2
    OR R0,R1 ; main.c:2401      OR R0,R1
.org 0x52F4
    LDI16 RP0,0x0000 ; main.c:2402      LDI16 RP0,0
.org 0x52F8
    BNE +2 ; main.c:2403      BNE +2
.org 0x52FA
    INC16 RP0 ; main.c:2404      INC16 RP0
.org 0x52FC
    OR R0,R1 ; main.c:2405      OR R0,R1
.org 0x52FE
    BEQ +31 ; main.c:2406      BEQ L_303
.org 0x5300
    LDXI16 RP0,[RP3+0] ; main.c:2408      LDXI16 RP0,[RP3+0]
.org 0x5303
    LDI16 RP1,0x0003 ; main.c:2409      LDI16 RP1,0x0003
.org 0x5307
    CMP16 RP0,RP1 ; main.c:2410      CMP16 RP0,RP1
.org 0x5309
    LDI16 RP0,0x0001 ; main.c:2411      LDI16 RP0,1
.org 0x530D
    BEQ +4 ; main.c:2412      BEQ +4
.org 0x530F
    LDI16 RP0,0x0000 ; main.c:2413      LDI16 RP0,0
.org 0x5313
    OR R0,R1 ; main.c:2414      OR R0,R1
.org 0x5315
    LDI16 RP0,0x0000 ; main.c:2415      LDI16 RP0,0
.org 0x5319
    BEQ +2 ; main.c:2416      BEQ +2
.org 0x531B
    INC16 RP0 ; main.c:2417      INC16 RP0
.org 0x531D
    JR +4 ; main.c:2418      JR L_304
.org 0x531F
    LDI16 RP0,0x0000 ; main.c:2420      LDI16 RP0,0
.org 0x5323
    OR R0,R1 ; main.c:2422      OR R0,R1
.org 0x5325
    BEQ +48 ; main.c:2423      BEQ L_301
.org 0x5327
    CALL 0x1073 ; main.c:2425      CALL c_756E646F
.org 0x532A
    OR R0,R1 ; main.c:2426      OR R0,R1
.org 0x532C
    BEQ +27 ; main.c:2427      BEQ L_306
.org 0x532E
    LDI16 RP0,0x00FF ; main.c:2429      LDI16 RP0,0x00FF
.org 0x5332
    LDI R1,0x00 ; main.c:2430      LDI R1,0
.org 0x5335
    ST [0x99F9],R0 ; main.c:2431      ST [g_source_2+0],R0
.org 0x5339
    CALL 0x4DB5 ; main.c:2432      CALL fn_setrow_66
.org 0x533C
    LDI16 RP0,0x0004 ; main.c:2433      LDI16 RP0,0x0004
.org 0x5340
    LDI R1,0x00 ; main.c:2434      LDI R1,0
.org 0x5343
    ST [0x99FD],R0 ; main.c:2435      ST [g_notice_6+0],R0
.org 0x5347
    JR +11 ; main.c:2437      JR L_307
.org 0x5349
    LDI16 RP0,0x0005 ; main.c:2439      LDI16 RP0,0x0005
.org 0x534D
    LDI R1,0x00 ; main.c:2440      LDI R1,0
.org 0x5350
    ST [0x99FD],R0 ; main.c:2441      ST [g_notice_6+0],R0
.org 0x5354
    JMP 0x5807 ; main.c:2444      JMP L_302
.org 0x5357
    LDXI R0,[RP3+2] ; main.c:2446      LDXI R0,[RP3+2]
.org 0x535A
    LDI R1,0x00 ; main.c:2447      LDI R1,0
.org 0x535D
    OR R0,R1 ; main.c:2448      OR R0,R1
.org 0x535F
    LDI16 RP0,0x0000 ; main.c:2449      LDI16 RP0,0
.org 0x5363
    BNE +2 ; main.c:2450      BNE +2
.org 0x5365
    INC16 RP0 ; main.c:2451      INC16 RP0
.org 0x5367
    OR R0,R1 ; main.c:2452      OR R0,R1
.org 0x5369
    BEQ +31 ; main.c:2453      BEQ L_311
.org 0x536B
    LDXI16 RP0,[RP3+0] ; main.c:2455      LDXI16 RP0,[RP3+0]
.org 0x536E
    LDI16 RP1,0x0076 ; main.c:2456      LDI16 RP1,0x0076
.org 0x5372
    CMP16 RP0,RP1 ; main.c:2457      CMP16 RP0,RP1
.org 0x5374
    LDI16 RP0,0x0001 ; main.c:2458      LDI16 RP0,1
.org 0x5378
    BEQ +4 ; main.c:2459      BEQ +4
.org 0x537A
    LDI16 RP0,0x0000 ; main.c:2460      LDI16 RP0,0
.org 0x537E
    OR R0,R1 ; main.c:2461      OR R0,R1
.org 0x5380
    LDI16 RP0,0x0000 ; main.c:2462      LDI16 RP0,0
.org 0x5384
    BEQ +2 ; main.c:2463      BEQ +2
.org 0x5386
    INC16 RP0 ; main.c:2464      INC16 RP0
.org 0x5388
    JR +4 ; main.c:2465      JR L_312
.org 0x538A
    LDI16 RP0,0x0000 ; main.c:2467      LDI16 RP0,0
.org 0x538E
    OR R0,R1 ; main.c:2469      OR R0,R1
.org 0x5390
    BEQ +14 ; main.c:2470      BEQ L_309
.org 0x5392
    LDI16 RP0,0x00FF ; main.c:2472      LDI16 RP0,0x00FF
.org 0x5396
    LDI R1,0x00 ; main.c:2473      LDI R1,0
.org 0x5399
    ST [0x99F9],R0 ; main.c:2474      ST [g_source_2+0],R0
.org 0x539D
    JMP 0x5807 ; main.c:2475      JMP L_310
.org 0x53A0
    LDXI R0,[RP3+2] ; main.c:2477      LDXI R0,[RP3+2]
.org 0x53A3
    LDI R1,0x00 ; main.c:2478      LDI R1,0
.org 0x53A6
    OR R0,R1 ; main.c:2479      OR R0,R1
.org 0x53A8
    LDI16 RP0,0x0000 ; main.c:2480      LDI16 RP0,0
.org 0x53AC
    BNE +2 ; main.c:2481      BNE +2
.org 0x53AE
    INC16 RP0 ; main.c:2482      INC16 RP0
.org 0x53B0
    OR R0,R1 ; main.c:2483      OR R0,R1
.org 0x53B2
    BEQ +31 ; main.c:2484      BEQ L_315
.org 0x53B4
    LDXI16 RP0,[RP3+0] ; main.c:2486      LDXI16 RP0,[RP3+0]
.org 0x53B7
    LDI16 RP1,0x0029 ; main.c:2487      LDI16 RP1,0x0029
.org 0x53BB
    CMP16 RP0,RP1 ; main.c:2488      CMP16 RP0,RP1
.org 0x53BD
    LDI16 RP0,0x0001 ; main.c:2489      LDI16 RP0,1
.org 0x53C1
    BEQ +4 ; main.c:2490      BEQ +4
.org 0x53C3
    LDI16 RP0,0x0000 ; main.c:2491      LDI16 RP0,0
.org 0x53C7
    OR R0,R1 ; main.c:2492      OR R0,R1
.org 0x53C9
    LDI16 RP0,0x0000 ; main.c:2493      LDI16 RP0,0
.org 0x53CD
    BEQ +2 ; main.c:2494      BEQ +2
.org 0x53CF
    INC16 RP0 ; main.c:2495      INC16 RP0
.org 0x53D1
    JR +4 ; main.c:2496      JR L_316
.org 0x53D3
    LDI16 RP0,0x0000 ; main.c:2498      LDI16 RP0,0
.org 0x53D7
    OR R0,R1 ; main.c:2500      OR R0,R1
.org 0x53D9
    BEQ +20 ; main.c:2501      BEQ L_313
.org 0x53DB
    CALL 0x17B3 ; main.c:2503      CALL c_647261775F73746F636B
.org 0x53DE
    LDI16 RP0,0x00FF ; main.c:2504      LDI16 RP0,0x00FF
.org 0x53E2
    LDI R1,0x00 ; main.c:2505      LDI R1,0
.org 0x53E5
    ST [0x99F9],R0 ; main.c:2506      ST [g_source_2+0],R0
.org 0x53E9
    CALL 0x4DB5 ; main.c:2507      CALL fn_setrow_66
.org 0x53EC
    JMP 0x5807 ; main.c:2509      JMP L_314
.org 0x53EF
    LDXI R0,[RP3+2] ; main.c:2511      LDXI R0,[RP3+2]
.org 0x53F2
    LDI R1,0x00 ; main.c:2512      LDI R1,0
.org 0x53F5
    OR R0,R1 ; main.c:2513      OR R0,R1
.org 0x53F7
    LDI16 RP0,0x0000 ; main.c:2514      LDI16 RP0,0
.org 0x53FB
    BNE +2 ; main.c:2515      BNE +2
.org 0x53FD
    INC16 RP0 ; main.c:2516      INC16 RP0
.org 0x53FF
    OR R0,R1 ; main.c:2517      OR R0,R1
.org 0x5401
    BEQ +31 ; main.c:2518      BEQ L_320
.org 0x5403
    LDXI16 RP0,[RP3+0] ; main.c:2520      LDXI16 RP0,[RP3+0]
.org 0x5406
    LDI16 RP1,0x0004 ; main.c:2521      LDI16 RP1,0x0004
.org 0x540A
    CMP16 RP0,RP1 ; main.c:2522      CMP16 RP0,RP1
.org 0x540C
    LDI16 RP0,0x0001 ; main.c:2523      LDI16 RP0,1
.org 0x5410
    BEQ +4 ; main.c:2524      BEQ +4
.org 0x5412
    LDI16 RP0,0x0000 ; main.c:2525      LDI16 RP0,0
.org 0x5416
    OR R0,R1 ; main.c:2526      OR R0,R1
.org 0x5418
    LDI16 RP0,0x0000 ; main.c:2527      LDI16 RP0,0
.org 0x541C
    BEQ +2 ; main.c:2528      BEQ +2
.org 0x541E
    INC16 RP0 ; main.c:2529      INC16 RP0
.org 0x5420
    JR +4 ; main.c:2530      JR L_321
.org 0x5422
    LDI16 RP0,0x0000 ; main.c:2532      LDI16 RP0,0
.org 0x5426
    OR R0,R1 ; main.c:2534      OR R0,R1
.org 0x5428
    BEQ +74 ; main.c:2535      BEQ L_318
.org 0x542A
    LDI16 RP0,0x00FF ; main.c:2537      LDI16 RP0,0x00FF
.org 0x542E
    LDI R1,0x00 ; main.c:2538      LDI R1,0
.org 0x5431
    ST [0x99F9],R0 ; main.c:2539      ST [g_source_2+0],R0
.org 0x5435
    LD R0,[0x99F7] ; main.c:2540      LD R0,[g_focus_0]
.org 0x5439
    LDI R1,0x00 ; main.c:2541      LDI R1,0
.org 0x543C
    LDI R1,0x00 ; main.c:2542      LDI R1,0
.org 0x543F
    PUSH16 RP0 ; main.c:2543      PUSH16 RP0
.org 0x5441
    LD R0,[0x99F8] ; main.c:2544      LD R0,[g_row_1]
.org 0x5445
    LDI R1,0x00 ; main.c:2545      LDI R1,0
.org 0x5448
    LDI R1,0x00 ; main.c:2546      LDI R1,0
.org 0x544B
    PUSH16 RP0 ; main.c:2547      PUSH16 RP0
.org 0x544D
    CALL 0x202A ; main.c:2548      CALL c_6175746F5F666F756E646174696F6E
.org 0x5450
    ADJSP +4 ; main.c:2549      ADJSP +4
.org 0x5452
    OR R0,R1 ; main.c:2550      OR R0,R1
.org 0x5454
    BEQ +13 ; main.c:2551      BEQ L_323
.org 0x5456
    LDI16 RP0,0x0002 ; main.c:2553      LDI16 RP0,0x0002
.org 0x545A
    LDI R1,0x00 ; main.c:2554      LDI R1,0
.org 0x545D
    ST [0x99FD],R0 ; main.c:2555      ST [g_notice_6+0],R0
.org 0x5461
    JR +11 ; main.c:2556      JR L_324
.org 0x5463
    LDI16 RP0,0x0001 ; main.c:2558      LDI16 RP0,0x0001
.org 0x5467
    LDI R1,0x00 ; main.c:2559      LDI R1,0
.org 0x546A
    ST [0x99FD],R0 ; main.c:2560      ST [g_notice_6+0],R0
.org 0x546E
    CALL 0x4DB5 ; main.c:2562      CALL fn_setrow_66
.org 0x5471
    JMP 0x5807 ; main.c:2564      JMP L_319
.org 0x5474
    LDXI R0,[RP3+2] ; main.c:2566      LDXI R0,[RP3+2]
.org 0x5477
    LDI R1,0x00 ; main.c:2567      LDI R1,0
.org 0x547A
    OR R0,R1 ; main.c:2568      OR R0,R1
.org 0x547C
    LDI16 RP0,0x0000 ; main.c:2569      LDI16 RP0,0
.org 0x5480
    BNE +2 ; main.c:2570      BNE +2
.org 0x5482
    INC16 RP0 ; main.c:2571      INC16 RP0
.org 0x5484
    OR R0,R1 ; main.c:2572      OR R0,R1
.org 0x5486
    BEQ +31 ; main.c:2573      BEQ L_327
.org 0x5488
    LDXI16 RP0,[RP3+0] ; main.c:2575      LDXI16 RP0,[RP3+0]
.org 0x548B
    LDI16 RP1,0x000C ; main.c:2576      LDI16 RP1,0x000C
.org 0x548F
    CMP16 RP0,RP1 ; main.c:2577      CMP16 RP0,RP1
.org 0x5491
    LDI16 RP0,0x0001 ; main.c:2578      LDI16 RP0,1
.org 0x5495
    BEQ +4 ; main.c:2579      BEQ +4
.org 0x5497
    LDI16 RP0,0x0000 ; main.c:2580      LDI16 RP0,0
.org 0x549B
    OR R0,R1 ; main.c:2581      OR R0,R1
.org 0x549D
    LDI16 RP0,0x0000 ; main.c:2582      LDI16 RP0,0
.org 0x54A1
    BEQ +2 ; main.c:2583      BEQ +2
.org 0x54A3
    INC16 RP0 ; main.c:2584      INC16 RP0
.org 0x54A5
    JR +4 ; main.c:2585      JR L_328
.org 0x54A7
    LDI16 RP0,0x0000 ; main.c:2587      LDI16 RP0,0
.org 0x54AB
    OR R0,R1 ; main.c:2589      OR R0,R1
.org 0x54AD
    BEQ +48 ; main.c:2590      BEQ L_325
.org 0x54AF
    LDI16 RP0,0x00FF ; main.c:2592      LDI16 RP0,0x00FF
.org 0x54B3
    LDI R1,0x00 ; main.c:2593      LDI R1,0
.org 0x54B6
    ST [0x99F9],R0 ; main.c:2594      ST [g_source_2+0],R0
.org 0x54BA
    CALL 0x21CB ; main.c:2595      CALL c_6175746F5F73616665
.org 0x54BD
    OR R0,R1 ; main.c:2596      OR R0,R1
.org 0x54BF
    BEQ +13 ; main.c:2597      BEQ L_330
.org 0x54C1
    LDI16 RP0,0x0002 ; main.c:2599      LDI16 RP0,0x0002
.org 0x54C5
    LDI R1,0x00 ; main.c:2600      LDI R1,0
.org 0x54C8
    ST [0x99FD],R0 ; main.c:2601      ST [g_notice_6+0],R0
.org 0x54CC
    JR +11 ; main.c:2602      JR L_331
.org 0x54CE
    LDI16 RP0,0x0001 ; main.c:2604      LDI16 RP0,0x0001
.org 0x54D2
    LDI R1,0x00 ; main.c:2605      LDI R1,0
.org 0x54D5
    ST [0x99FD],R0 ; main.c:2606      ST [g_notice_6+0],R0
.org 0x54D9
    CALL 0x4DB5 ; main.c:2608      CALL fn_setrow_66
.org 0x54DC
    JMP 0x5807 ; main.c:2610      JMP L_326
.org 0x54DF
    LDXI R0,[RP3+2] ; main.c:2612      LDXI R0,[RP3+2]
.org 0x54E2
    LDI R1,0x00 ; main.c:2613      LDI R1,0
.org 0x54E5
    OR R0,R1 ; main.c:2614      OR R0,R1
.org 0x54E7
    LDI16 RP0,0x0000 ; main.c:2615      LDI16 RP0,0
.org 0x54EB
    BNE +2 ; main.c:2616      BNE +2
.org 0x54ED
    INC16 RP0 ; main.c:2617      INC16 RP0
.org 0x54EF
    OR R0,R1 ; main.c:2618      OR R0,R1
.org 0x54F1
    BEQ +31 ; main.c:2619      BEQ L_334
.org 0x54F3
    LDXI16 RP0,[RP3+0] ; main.c:2621      LDXI16 RP0,[RP3+0]
.org 0x54F6
    LDI16 RP1,0x000D ; main.c:2622      LDI16 RP1,0x000D
.org 0x54FA
    CMP16 RP0,RP1 ; main.c:2623      CMP16 RP0,RP1
.org 0x54FC
    LDI16 RP0,0x0001 ; main.c:2624      LDI16 RP0,1
.org 0x5500
    BEQ +4 ; main.c:2625      BEQ +4
.org 0x5502
    LDI16 RP0,0x0000 ; main.c:2626      LDI16 RP0,0
.org 0x5506
    OR R0,R1 ; main.c:2627      OR R0,R1
.org 0x5508
    LDI16 RP0,0x0000 ; main.c:2628      LDI16 RP0,0
.org 0x550C
    BEQ +2 ; main.c:2629      BEQ +2
.org 0x550E
    INC16 RP0 ; main.c:2630      INC16 RP0
.org 0x5510
    JR +4 ; main.c:2631      JR L_335
.org 0x5512
    LDI16 RP0,0x0000 ; main.c:2633      LDI16 RP0,0
.org 0x5516
    OR R0,R1 ; main.c:2635      OR R0,R1
.org 0x5518
    BEQ +48 ; main.c:2636      BEQ L_332
.org 0x551A
    LD R0,[0x99F7] ; main.c:2638      LD R0,[g_focus_0]
.org 0x551E
    LDI R1,0x00 ; main.c:2639      LDI R1,0
.org 0x5521
    INC16 RP0 ; main.c:2640      INC16 RP0
.org 0x5523
    LDI R1,0x00 ; main.c:2641      LDI R1,0
.org 0x5526
    ST [0x99F7],R0 ; main.c:2642      ST [g_focus_0+0],R0
.org 0x552A
    LD R0,[0x99F7] ; main.c:2643      LD R0,[g_focus_0]
.org 0x552E
    LDI R1,0x00 ; main.c:2644      LDI R1,0
.org 0x5531
    LDI16 RP1,0x000D ; main.c:2645      LDI16 RP1,0x000D
.org 0x5535
    CMP16 RP0,RP1 ; main.c:2646      CMP16 RP0,RP1
.org 0x5537
    BNE +11 ; main.c:2647      BNE L_337
.org 0x5539
    LDI16 RP0,0x0000 ; main.c:2649      LDI16 RP0,0x0000
.org 0x553D
    LDI R1,0x00 ; main.c:2650      LDI R1,0
.org 0x5540
    ST [0x99F7],R0 ; main.c:2651      ST [g_focus_0+0],R0
.org 0x5544
    CALL 0x4DB5 ; main.c:2653      CALL fn_setrow_66
.org 0x5547
    JMP 0x5807 ; main.c:2655      JMP L_333
.org 0x554A
    LDXI R0,[RP3+2] ; main.c:2657      LDXI R0,[RP3+2]
.org 0x554D
    LDI R1,0x00 ; main.c:2658      LDI R1,0
.org 0x5550
    OR R0,R1 ; main.c:2659      OR R0,R1
.org 0x5552
    BEQ +31 ; main.c:2660      BEQ L_341
.org 0x5554
    LDXI16 RP0,[RP3+0] ; main.c:2662      LDXI16 RP0,[RP3+0]
.org 0x5557
    LDI16 RP1,0x006B ; main.c:2663      LDI16 RP1,0x006B
.org 0x555B
    CMP16 RP0,RP1 ; main.c:2664      CMP16 RP0,RP1
.org 0x555D
    LDI16 RP0,0x0001 ; main.c:2665      LDI16 RP0,1
.org 0x5561
    BEQ +4 ; main.c:2666      BEQ +4
.org 0x5563
    LDI16 RP0,0x0000 ; main.c:2667      LDI16 RP0,0
.org 0x5567
    OR R0,R1 ; main.c:2668      OR R0,R1
.org 0x5569
    LDI16 RP0,0x0000 ; main.c:2669      LDI16 RP0,0
.org 0x556D
    BEQ +2 ; main.c:2670      BEQ +2
.org 0x556F
    INC16 RP0 ; main.c:2671      INC16 RP0
.org 0x5571
    JR +4 ; main.c:2672      JR L_342
.org 0x5573
    LDI16 RP0,0x0000 ; main.c:2674      LDI16 RP0,0
.org 0x5577
    OR R0,R1 ; main.c:2676      OR R0,R1
.org 0x5579
    BEQ +17 ; main.c:2677      BEQ L_339
.org 0x557B
    LDI16 RP0,0x0000 ; main.c:2679      LDI16 RP0,0x0000
.org 0x557F
    LDI R1,0x00 ; main.c:2680      LDI R1,0
.org 0x5582
    PUSH16 RP0 ; main.c:2681      PUSH16 RP0
.org 0x5584
    CALL 0x4E2A ; main.c:2682      CALL fn_horizontal_67
.org 0x5587
    ADJSP +2 ; main.c:2683      ADJSP +2
.org 0x5589
    JMP 0x5807 ; main.c:2684      JMP L_340
.org 0x558C
    LDXI R0,[RP3+2] ; main.c:2686      LDXI R0,[RP3+2]
.org 0x558F
    LDI R1,0x00 ; main.c:2687      LDI R1,0
.org 0x5592
    OR R0,R1 ; main.c:2688      OR R0,R1
.org 0x5594
    BEQ +31 ; main.c:2689      BEQ L_345
.org 0x5596
    LDXI16 RP0,[RP3+0] ; main.c:2691      LDXI16 RP0,[RP3+0]
.org 0x5599
    LDI16 RP1,0x0074 ; main.c:2692      LDI16 RP1,0x0074
.org 0x559D
    CMP16 RP0,RP1 ; main.c:2693      CMP16 RP0,RP1
.org 0x559F
    LDI16 RP0,0x0001 ; main.c:2694      LDI16 RP0,1
.org 0x55A3
    BEQ +4 ; main.c:2695      BEQ +4
.org 0x55A5
    LDI16 RP0,0x0000 ; main.c:2696      LDI16 RP0,0
.org 0x55A9
    OR R0,R1 ; main.c:2697      OR R0,R1
.org 0x55AB
    LDI16 RP0,0x0000 ; main.c:2698      LDI16 RP0,0
.org 0x55AF
    BEQ +2 ; main.c:2699      BEQ +2
.org 0x55B1
    INC16 RP0 ; main.c:2700      INC16 RP0
.org 0x55B3
    JR +4 ; main.c:2701      JR L_346
.org 0x55B5
    LDI16 RP0,0x0000 ; main.c:2703      LDI16 RP0,0
.org 0x55B9
    OR R0,R1 ; main.c:2705      OR R0,R1
.org 0x55BB
    BEQ +17 ; main.c:2706      BEQ L_343
.org 0x55BD
    LDI16 RP0,0x0001 ; main.c:2708      LDI16 RP0,0x0001
.org 0x55C1
    LDI R1,0x00 ; main.c:2709      LDI R1,0
.org 0x55C4
    PUSH16 RP0 ; main.c:2710      PUSH16 RP0
.org 0x55C6
    CALL 0x4E2A ; main.c:2711      CALL fn_horizontal_67
.org 0x55C9
    ADJSP +2 ; main.c:2712      ADJSP +2
.org 0x55CB
    JMP 0x5807 ; main.c:2713      JMP L_344
.org 0x55CE
    LDXI R0,[RP3+2] ; main.c:2715      LDXI R0,[RP3+2]
.org 0x55D1
    LDI R1,0x00 ; main.c:2716      LDI R1,0
.org 0x55D4
    OR R0,R1 ; main.c:2717      OR R0,R1
.org 0x55D6
    BEQ +31 ; main.c:2718      BEQ L_349
.org 0x55D8
    LDXI16 RP0,[RP3+0] ; main.c:2720      LDXI16 RP0,[RP3+0]
.org 0x55DB
    LDI16 RP1,0x0075 ; main.c:2721      LDI16 RP1,0x0075
.org 0x55DF
    CMP16 RP0,RP1 ; main.c:2722      CMP16 RP0,RP1
.org 0x55E1
    LDI16 RP0,0x0001 ; main.c:2723      LDI16 RP0,1
.org 0x55E5
    BEQ +4 ; main.c:2724      BEQ +4
.org 0x55E7
    LDI16 RP0,0x0000 ; main.c:2725      LDI16 RP0,0
.org 0x55EB
    OR R0,R1 ; main.c:2726      OR R0,R1
.org 0x55ED
    LDI16 RP0,0x0000 ; main.c:2727      LDI16 RP0,0
.org 0x55F1
    BEQ +2 ; main.c:2728      BEQ +2
.org 0x55F3
    INC16 RP0 ; main.c:2729      INC16 RP0
.org 0x55F5
    JR +4 ; main.c:2730      JR L_350
.org 0x55F7
    LDI16 RP0,0x0000 ; main.c:2732      LDI16 RP0,0
.org 0x55FB
    OR R0,R1 ; main.c:2734      OR R0,R1
.org 0x55FD
    BEQ +17 ; main.c:2735      BEQ L_347
.org 0x55FF
    LDI16 RP0,0x0000 ; main.c:2737      LDI16 RP0,0x0000
.org 0x5603
    LDI R1,0x00 ; main.c:2738      LDI R1,0
.org 0x5606
    PUSH16 RP0 ; main.c:2739      PUSH16 RP0
.org 0x5608
    CALL 0x4EF0 ; main.c:2740      CALL fn_vertical_68
.org 0x560B
    ADJSP +2 ; main.c:2741      ADJSP +2
.org 0x560D
    JMP 0x5807 ; main.c:2742      JMP L_348
.org 0x5610
    LDXI R0,[RP3+2] ; main.c:2744      LDXI R0,[RP3+2]
.org 0x5613
    LDI R1,0x00 ; main.c:2745      LDI R1,0
.org 0x5616
    OR R0,R1 ; main.c:2746      OR R0,R1
.org 0x5618
    BEQ +31 ; main.c:2747      BEQ L_353
.org 0x561A
    LDXI16 RP0,[RP3+0] ; main.c:2749      LDXI16 RP0,[RP3+0]
.org 0x561D
    LDI16 RP1,0x0072 ; main.c:2750      LDI16 RP1,0x0072
.org 0x5621
    CMP16 RP0,RP1 ; main.c:2751      CMP16 RP0,RP1
.org 0x5623
    LDI16 RP0,0x0001 ; main.c:2752      LDI16 RP0,1
.org 0x5627
    BEQ +4 ; main.c:2753      BEQ +4
.org 0x5629
    LDI16 RP0,0x0000 ; main.c:2754      LDI16 RP0,0
.org 0x562D
    OR R0,R1 ; main.c:2755      OR R0,R1
.org 0x562F
    LDI16 RP0,0x0000 ; main.c:2756      LDI16 RP0,0
.org 0x5633
    BEQ +2 ; main.c:2757      BEQ +2
.org 0x5635
    INC16 RP0 ; main.c:2758      INC16 RP0
.org 0x5637
    JR +4 ; main.c:2759      JR L_354
.org 0x5639
    LDI16 RP0,0x0000 ; main.c:2761      LDI16 RP0,0
.org 0x563D
    OR R0,R1 ; main.c:2763      OR R0,R1
.org 0x563F
    BEQ +17 ; main.c:2764      BEQ L_351
.org 0x5641
    LDI16 RP0,0x0001 ; main.c:2766      LDI16 RP0,0x0001
.org 0x5645
    LDI R1,0x00 ; main.c:2767      LDI R1,0
.org 0x5648
    PUSH16 RP0 ; main.c:2768      PUSH16 RP0
.org 0x564A
    CALL 0x4EF0 ; main.c:2769      CALL fn_vertical_68
.org 0x564D
    ADJSP +2 ; main.c:2770      ADJSP +2
.org 0x564F
    JMP 0x5807 ; main.c:2771      JMP L_352
.org 0x5652
    LDXI R0,[RP3+2] ; main.c:2773      LDXI R0,[RP3+2]
.org 0x5655
    LDI R1,0x00 ; main.c:2774      LDI R1,0
.org 0x5658
    OR R0,R1 ; main.c:2775      OR R0,R1
.org 0x565A
    LDI16 RP0,0x0000 ; main.c:2776      LDI16 RP0,0
.org 0x565E
    BNE +2 ; main.c:2777      BNE +2
.org 0x5660
    INC16 RP0 ; main.c:2778      INC16 RP0
.org 0x5662
    OR R0,R1 ; main.c:2779      OR R0,R1
.org 0x5664
    BEQ +31 ; main.c:2780      BEQ L_357
.org 0x5666
    LDXI16 RP0,[RP3+0] ; main.c:2782      LDXI16 RP0,[RP3+0]
.org 0x5669
    LDI16 RP1,0x005A ; main.c:2783      LDI16 RP1,0x005A
.org 0x566D
    CMP16 RP0,RP1 ; main.c:2784      CMP16 RP0,RP1
.org 0x566F
    LDI16 RP0,0x0001 ; main.c:2785      LDI16 RP0,1
.org 0x5673
    BEQ +4 ; main.c:2786      BEQ +4
.org 0x5675
    LDI16 RP0,0x0000 ; main.c:2787      LDI16 RP0,0
.org 0x5679
    OR R0,R1 ; main.c:2788      OR R0,R1
.org 0x567B
    LDI16 RP0,0x0000 ; main.c:2789      LDI16 RP0,0
.org 0x567F
    BEQ +2 ; main.c:2790      BEQ +2
.org 0x5681
    INC16 RP0 ; main.c:2791      INC16 RP0
.org 0x5683
    JR +4 ; main.c:2792      JR L_358
.org 0x5685
    LDI16 RP0,0x0000 ; main.c:2794      LDI16 RP0,0
.org 0x5689
    OR R0,R1 ; main.c:2796      OR R0,R1
.org 0x568B
    BNE +3 ; main.c:2797      BNE +3
.org 0x568D
    JMP 0x5807 ; main.c:2798      JMP L_355
.org 0x5690
    LD R0,[0x99F7] ; main.c:2799      LD R0,[g_focus_0]
.org 0x5694
    LDI R1,0x00 ; main.c:2800      LDI R1,0
.org 0x5697
    LDI16 RP1,0x0007 ; main.c:2801      LDI16 RP1,0x0007
.org 0x569B
    CMP16 RP0,RP1 ; main.c:2802      CMP16 RP0,RP1
.org 0x569D
    BNE +17 ; main.c:2803      BNE L_360
.org 0x569F
    CALL 0x17B3 ; main.c:2805      CALL c_647261775F73746F636B
.org 0x56A2
    LDI16 RP0,0x00FF ; main.c:2806      LDI16 RP0,0x00FF
.org 0x56A6
    LDI R1,0x00 ; main.c:2807      LDI R1,0
.org 0x56A9
    ST [0x99F9],R0 ; main.c:2808      ST [g_source_2+0],R0
.org 0x56AD
    JMP 0x5807 ; main.c:2810      JMP L_361
.org 0x56B0
    LD R0,[0x99F9] ; main.c:2812      LD R0,[g_source_2]
.org 0x56B4
    LDI R1,0x00 ; main.c:2813      LDI R1,0
.org 0x56B7
    LDI16 RP1,0x00FF ; main.c:2814      LDI16 RP1,0x00FF
.org 0x56BB
    CMP16 RP0,RP1 ; main.c:2815      CMP16 RP0,RP1
.org 0x56BD
    BEQ +3 ; main.c:2816      BEQ +3
.org 0x56BF
    JMP 0x57A0 ; main.c:2817      JMP L_363
.org 0x56C2
    LD R0,[0x99F7] ; main.c:2818      LD R0,[g_focus_0]
.org 0x56C6
    LDI R1,0x00 ; main.c:2819      LDI R1,0
.org 0x56C9
    LDI16 RP1,0x0007 ; main.c:2820      LDI16 RP1,0x0007
.org 0x56CD
    CMP16 RP0,RP1 ; main.c:2821      CMP16 RP0,RP1
.org 0x56CF
    BGE +30 ; main.c:2822      BGE L_372
.org 0x56D1
    LDI16 RP0,0x817C ; main.c:2824      LDI16 RP0,c_636F756E74
.org 0x56D5
    LD R2,[0x99F7] ; main.c:2825      LD R2,[g_focus_0]
.org 0x56D9
    LDI R3,0x00 ; main.c:2826      LDI R3,0
.org 0x56DC
    ADD16 RP0,RP1 ; main.c:2827      ADD16 RP0,RP1
.org 0x56DE
    LDX R0,[RP0] ; main.c:2828      LDX R0,[RP0]
.org 0x56E0
    LDI R1,0x00 ; main.c:2829      LDI R1,0
.org 0x56E3
    OR R0,R1 ; main.c:2830      OR R0,R1
.org 0x56E5
    LDI16 RP0,0x0000 ; main.c:2831      LDI16 RP0,0
.org 0x56E9
    BEQ +2 ; main.c:2832      BEQ +2
.org 0x56EB
    INC16 RP0 ; main.c:2833      INC16 RP0
.org 0x56ED
    JR +4 ; main.c:2834      JR L_373
.org 0x56EF
    LDI16 RP0,0x0000 ; main.c:2836      LDI16 RP0,0
.org 0x56F3
    OR R0,R1 ; main.c:2838      OR R0,R1
.org 0x56F5
    BNE +50 ; main.c:2839      BNE L_370
.org 0x56F7
    LD R0,[0x99F7] ; main.c:2841      LD R0,[g_focus_0]
.org 0x56FB
    LDI R1,0x00 ; main.c:2842      LDI R1,0
.org 0x56FE
    LDI16 RP1,0x0008 ; main.c:2843      LDI16 RP1,0x0008
.org 0x5702
    CMP16 RP0,RP1 ; main.c:2844      CMP16 RP0,RP1
.org 0x5704
    BNE +19 ; main.c:2845      BNE L_374
.org 0x5706
    LD R0,[0x81F3] ; main.c:2847      LD R0,[c_6E77]
.org 0x570A
    LDI R1,0x00 ; main.c:2848      LDI R1,0
.org 0x570D
    OR R0,R1 ; main.c:2849      OR R0,R1
.org 0x570F
    LDI16 RP0,0x0000 ; main.c:2850      LDI16 RP0,0
.org 0x5713
    BEQ +2 ; main.c:2851      BEQ +2
.org 0x5715
    INC16 RP0 ; main.c:2852      INC16 RP0
.org 0x5717
    JR +4 ; main.c:2853      JR L_375
.org 0x5719
    LDI16 RP0,0x0000 ; main.c:2855      LDI16 RP0,0
.org 0x571D
    OR R0,R1 ; main.c:2857      OR R0,R1
.org 0x571F
    LDI16 RP0,0x0000 ; main.c:2858      LDI16 RP0,0
.org 0x5723
    BEQ +2 ; main.c:2859      BEQ +2
.org 0x5725
    INC16 RP0 ; main.c:2860      INC16 RP0
.org 0x5727
    JR +4 ; main.c:2861      JR L_371
.org 0x5729
    LDI16 RP0,0x0001 ; main.c:2863      LDI16 RP0,1
.org 0x572D
    OR R0,R1 ; main.c:2865      OR R0,R1
.org 0x572F
    BNE +73 ; main.c:2866      BNE L_368
.org 0x5731
    LD R0,[0x99F7] ; main.c:2868      LD R0,[g_focus_0]
.org 0x5735
    LDI R1,0x00 ; main.c:2869      LDI R1,0
.org 0x5738
    LDI16 RP1,0x0009 ; main.c:2870      LDI16 RP1,0x0009
.org 0x573C
    CMP16 RP0,RP1 ; main.c:2871      CMP16 RP0,RP1
.org 0x573E
    BLT +42 ; main.c:2872      BLT L_376
.org 0x5740
    LDI16 RP0,0x81F4 ; main.c:2874      LDI16 RP0,c_666F756E646174696F6E
.org 0x5744
    PUSH16 RP0 ; main.c:2875      PUSH16 RP0
.org 0x5746
    LD R0,[0x99F7] ; main.c:2876      LD R0,[g_focus_0]
.org 0x574A
    LDI R1,0x00 ; main.c:2877      LDI R1,0
.org 0x574D
    LDI16 RP1,0x0009 ; main.c:2878      LDI16 RP1,0x0009
.org 0x5751
    SUB16 RP0,RP1 ; main.c:2879      SUB16 RP0,RP1
.org 0x5753
    MOV16 RP1,RP0 ; main.c:2880      MOV16 RP1,RP0
.org 0x5755
    POP16 RP0 ; main.c:2881      POP16 RP0
.org 0x5757
    ADD16 RP0,RP1 ; main.c:2882      ADD16 RP0,RP1
.org 0x5759
    LDX R0,[RP0] ; main.c:2883      LDX R0,[RP0]
.org 0x575B
    LDI R1,0x00 ; main.c:2884      LDI R1,0
.org 0x575E
    OR R0,R1 ; main.c:2885      OR R0,R1
.org 0x5760
    LDI16 RP0,0x0000 ; main.c:2886      LDI16 RP0,0
.org 0x5764
    BEQ +2 ; main.c:2887      BEQ +2
.org 0x5766
    INC16 RP0 ; main.c:2888      INC16 RP0
.org 0x5768
    JR +4 ; main.c:2889      JR L_377
.org 0x576A
    LDI16 RP0,0x0000 ; main.c:2891      LDI16 RP0,0
.org 0x576E
    OR R0,R1 ; main.c:2893      OR R0,R1
.org 0x5770
    LDI16 RP0,0x0000 ; main.c:2894      LDI16 RP0,0
.org 0x5774
    BEQ +2 ; main.c:2895      BEQ +2
.org 0x5776
    INC16 RP0 ; main.c:2896      INC16 RP0
.org 0x5778
    JR +4 ; main.c:2897      JR L_369
.org 0x577A
    LDI16 RP0,0x0001 ; main.c:2899      LDI16 RP0,1
.org 0x577E
    OR R0,R1 ; main.c:2901      OR R0,R1
.org 0x5780
    BEQ +28 ; main.c:2902      BEQ L_366
.org 0x5782
    LD R0,[0x99F7] ; main.c:2904      LD R0,[g_focus_0]
.org 0x5786
    LDI R1,0x00 ; main.c:2905      LDI R1,0
.org 0x5789
    LDI R1,0x00 ; main.c:2906      LDI R1,0
.org 0x578C
    ST [0x99F9],R0 ; main.c:2907      ST [g_source_2+0],R0
.org 0x5790
    LD R0,[0x99F8] ; main.c:2908      LD R0,[g_row_1]
.org 0x5794
    LDI R1,0x00 ; main.c:2909      LDI R1,0
.org 0x5797
    LDI R1,0x00 ; main.c:2910      LDI R1,0
.org 0x579A
    ST [0x99FA],R0 ; main.c:2911      ST [g_source_row_3+0],R0
.org 0x579E
    JR +103 ; main.c:2915      JR L_364
.org 0x57A0
    LD R0,[0x99F9] ; main.c:2917      LD R0,[g_source_2]
.org 0x57A4
    LDI R1,0x00 ; main.c:2918      LDI R1,0
.org 0x57A7
    LDI R1,0x00 ; main.c:2919      LDI R1,0
.org 0x57AA
    PUSH16 RP0 ; main.c:2920      PUSH16 RP0
.org 0x57AC
    LD R0,[0x99FA] ; main.c:2921      LD R0,[g_source_row_3]
.org 0x57B0
    LDI R1,0x00 ; main.c:2922      LDI R1,0
.org 0x57B3
    LDI R1,0x00 ; main.c:2923      LDI R1,0
.org 0x57B6
    PUSH16 RP0 ; main.c:2924      PUSH16 RP0
.org 0x57B8
    LD R0,[0x99F7] ; main.c:2925      LD R0,[g_focus_0]
.org 0x57BC
    LDI R1,0x00 ; main.c:2926      LDI R1,0
.org 0x57BF
    LDI R1,0x00 ; main.c:2927      LDI R1,0
.org 0x57C2
    PUSH16 RP0 ; main.c:2928      PUSH16 RP0
.org 0x57C4
    CALL 0x18D0 ; main.c:2929      CALL c_7472616E73666572
.org 0x57C7
    ADJSP +6 ; main.c:2930      ADJSP +6
.org 0x57C9
    OR R0,R1 ; main.c:2931      OR R0,R1
.org 0x57CB
    BEQ +16 ; main.c:2932      BEQ L_380
.org 0x57CD
    LDI16 RP0,0x00FF ; main.c:2934      LDI16 RP0,0x00FF
.org 0x57D1
    LDI R1,0x00 ; main.c:2935      LDI R1,0
.org 0x57D4
    ST [0x99F9],R0 ; main.c:2936      ST [g_source_2+0],R0
.org 0x57D8
    CALL 0x4DB5 ; main.c:2937      CALL fn_setrow_66
.org 0x57DB
    JR +42 ; main.c:2939      JR L_381
.org 0x57DD
    LD R0,[0x99F9] ; main.c:2941      LD R0,[g_source_2]
.org 0x57E1
    LDI R1,0x00 ; main.c:2942      LDI R1,0
.org 0x57E4
    LD R2,[0x99F7] ; main.c:2943      LD R2,[g_focus_0]
.org 0x57E8
    LDI R3,0x00 ; main.c:2944      LDI R3,0
.org 0x57EB
    CMP16 RP0,RP1 ; main.c:2945      CMP16 RP0,RP1
.org 0x57ED
    BNE +13 ; main.c:2946      BNE L_383
.org 0x57EF
    LDI16 RP0,0x00FF ; main.c:2948      LDI16 RP0,0x00FF
.org 0x57F3
    LDI R1,0x00 ; main.c:2949      LDI R1,0
.org 0x57F6
    ST [0x99F9],R0 ; main.c:2950      ST [g_source_2+0],R0
.org 0x57FA
    JR +11 ; main.c:2951      JR L_384
.org 0x57FC
    LDI16 RP0,0x0003 ; main.c:2953      LDI16 RP0,0x0003
.org 0x5800
    LDI R1,0x00 ; main.c:2954      LDI R1,0
.org 0x5803
    ST [0x99FD],R0 ; main.c:2955      ST [g_notice_6+0],R0
.org 0x5807
    CALL 0x1FB1 ; main.c:2975      CALL c_776F6E
.org 0x580A
    LDI R1,0x00 ; main.c:2976      LDI R1,0
.org 0x580D
    PUSH16 RP0 ; main.c:2977      PUSH16 RP0
.org 0x580F
    CALL 0x5BCA ; main.c:2978      CALL c_6D757369635F766963746F7279
.org 0x5812
    ADJSP +2 ; main.c:2979      ADJSP +2
.org 0x5814
    LDXI R0,[RP3+9] ; main.c:2980      LDXI R0,[RP3+9]
.org 0x5817
    LDI R1,0x00 ; main.c:2981      LDI R1,0
.org 0x581A
    OR R0,R1 ; main.c:2982      OR R0,R1
.org 0x581C
    BEQ +5 ; main.c:2983      BEQ L_385
.org 0x581E
    CALL 0x47B0 ; main.c:2985      CALL fn_render_63
.org 0x5821
    JR +60 ; main.c:2986      JR L_386
.org 0x5823
    LDXI R0,[RP3+4] ; main.c:2988      LDXI R0,[RP3+4]
.org 0x5826
    LDI R1,0x00 ; main.c:2989      LDI R1,0
.org 0x5829
    LDI R1,0x00 ; main.c:2990      LDI R1,0
.org 0x582C
    PUSH16 RP0 ; main.c:2991      PUSH16 RP0
.org 0x582E
    LDXI R0,[RP3+5] ; main.c:2992      LDXI R0,[RP3+5]
.org 0x5831
    LDI R1,0x00 ; main.c:2993      LDI R1,0
.org 0x5834
    LDI R1,0x00 ; main.c:2994      LDI R1,0
.org 0x5837
    PUSH16 RP0 ; main.c:2995      PUSH16 RP0
.org 0x5839
    LDXI R0,[RP3+6] ; main.c:2996      LDXI R0,[RP3+6]
.org 0x583C
    LDI R1,0x00 ; main.c:2997      LDI R1,0
.org 0x583F
    LDI R1,0x00 ; main.c:2998      LDI R1,0
.org 0x5842
    PUSH16 RP0 ; main.c:2999      PUSH16 RP0
.org 0x5844
    LDXI R0,[RP3+7] ; main.c:3000      LDXI R0,[RP3+7]
.org 0x5847
    LDI R1,0x00 ; main.c:3001      LDI R1,0
.org 0x584A
    LDI R1,0x00 ; main.c:3002      LDI R1,0
.org 0x584D
    PUSH16 RP0 ; main.c:3003      PUSH16 RP0
.org 0x584F
    LDXI R0,[RP3+8] ; main.c:3004      LDXI R0,[RP3+8]
.org 0x5852
    LDI R1,0x00 ; main.c:3005      LDI R1,0
.org 0x5855
    LDI R1,0x00 ; main.c:3006      LDI R1,0
.org 0x5858
    PUSH16 RP0 ; main.c:3007      PUSH16 RP0
.org 0x585A
    CALL 0x4AA7 ; main.c:3008      CALL fn_refresh_65
.org 0x585D
    ADJSP +10 ; main.c:3009      ADJSP +10
.org 0x585F
    LDI16 RP0,0x0000 ; main.c:3013      LDI16 RP0,0x0000
.org 0x5863
    LDI R1,0x00 ; main.c:3014      LDI R1,0
.org 0x5866
    STXI [RP3+2],R0 ; main.c:3015      STXI [RP3+2],R0
.org 0x5869
    LDI16 RP0,0x0000 ; main.c:3016      LDI16 RP0,0x0000
.org 0x586D
    LDI R1,0x00 ; main.c:3017      LDI R1,0
.org 0x5870
    STXI [RP3+3],R0 ; main.c:3018      STXI [RP3+3],R0
.org 0x5873
    LDI16 RP0,0x0001 ; main.c:3022      LDI16 RP0,0x0001
.org 0x5877
    OR R0,R1 ; main.c:3023      OR R0,R1
.org 0x5879
    BEQ +3 ; main.c:3024      BEQ +3
.org 0x587B
    JMP 0x5113 ; main.c:3025      JMP L_268
.org 0x587E
    CALL 0x5D42 ; main.c:3028      CALL c_6D757369635F73746F70
.org 0x5881
    CALL 0x0F91 ; main.c:3029      CALL c_61686E385F746578745F7265736574
.org 0x5884
    LDI16 RP0,0x0000 ; main.c:3030      LDI16 RP0,0x0000
.org 0x5888
    JR +4 ; main.c:3031      JR L_255
.org 0x588A
    LDI16 RP0,0x0000 ; main.c:3033      LDI16 RP0,0
.org 0x588E
    LDI16 RP1,0x0010 ; main.c:3035      LDI16 RP1,16
.org 0x5892
    ADD16 RP3,RP1 ; main.c:3036      ADD16 RP3,RP1
.org 0x5894
    RET ; main.c:3037      RET
.org 0x5895
    HALT ; main.c:3039      HALT
.org 0x5896
    JR -3 ; main.c:3040      JR __frame_fault
.org 0x5898
    LDI16 RP2,0x0000 ; main.c:3043      LDI16 RP2,0
.org 0x589C
    SHR R3 ; main.c:3045      SHR R3
.org 0x589E
    RCR R2 ; main.c:3046      RCR R2
.org 0x58A0
    BCC +2 ; main.c:3047      BCC __mul_next
.org 0x58A2
    ADD16 RP2,RP0 ; main.c:3048      ADD16 RP2,RP0
.org 0x58A4
    ADD16 RP0,RP0 ; main.c:3050      ADD16 RP0,RP0
.org 0x58A6
    TEST R3,R3 ; main.c:3051      TEST R3,R3
.org 0x58A8
    BNE -14 ; main.c:3052      BNE __mul_loop
.org 0x58AA
    TEST R2,R2 ; main.c:3053      TEST R2,R2
.org 0x58AC
    BNE -18 ; main.c:3054      BNE __mul_loop
.org 0x58AE
    MOV16 RP0,RP2 ; main.c:3055      MOV16 RP0,RP2
.org 0x58B0
    RET ; main.c:3056      RET
.org 0x58B1
    PUSH16 RP3 ; main.c:3061      PUSH16 RP3
.org 0x58B3
    LDI R7,0x00 ; main.c:3062      LDI R7,0
.org 0x58B6
    TEST R1,R1 ; main.c:3063      TEST R1,R1
.org 0x58B8
    BPL +9 ; main.c:3064      BPL __div_rhs
.org 0x58BA
    NOT R0 ; main.c:3065      NOT R0
.org 0x58BC
    NOT R1 ; main.c:3066      NOT R1
.org 0x58BE
    INC16 RP0 ; main.c:3067      INC16 RP0
.org 0x58C0
    LDI R7,0x03 ; main.c:3068      LDI R7,3
.org 0x58C3
    TEST R3,R3 ; main.c:3070      TEST R3,R3
.org 0x58C5
    BPL +16 ; main.c:3071      BPL __div_run
.org 0x58C7
    NOT R2 ; main.c:3072      NOT R2
.org 0x58C9
    NOT R3 ; main.c:3073      NOT R3
.org 0x58CB
    INC16 RP1 ; main.c:3074      INC16 RP1
.org 0x58CD
    XORI R7,0x01 ; main.c:3075      XORI R7,1
.org 0x58D0
    JR +5 ; main.c:3076      JR __div_run
.org 0x58D2
    PUSH16 RP3 ; main.c:3078      PUSH16 RP3
.org 0x58D4
    LDI R7,0x00 ; main.c:3079      LDI R7,0
.org 0x58D7
    MOV R6,R2 ; main.c:3081      MOV R6,R2
.org 0x58D9
    OR R6,R3 ; main.c:3082      OR R6,R3
.org 0x58DB
    BEQ +46 ; main.c:3083      BEQ __div_zero
.org 0x58DD
    LDI R6,0x10 ; main.c:3084      LDI R6,16
.org 0x58E0
    LDI16 RP2,0x0000 ; main.c:3085      LDI16 RP2,0
.org 0x58E4
    ADD16 RP0,RP0 ; main.c:3087      ADD16 RP0,RP0
.org 0x58E6
    ADC16 RP2,RP2 ; main.c:3088      ADC16 RP2,RP2
.org 0x58E8
    CMP16 RP2,RP1 ; main.c:3089      CMP16 RP2,RP1
.org 0x58EA
    BLO +4 ; main.c:3090      BLO __div_next
.org 0x58EC
    SUB16 RP2,RP1 ; main.c:3091      SUB16 RP2,RP1
.org 0x58EE
    INC16 RP0 ; main.c:3092      INC16 RP0
.org 0x58F0
    DEC R6 ; main.c:3094      DEC R6
.org 0x58F2
    BNE -16 ; main.c:3095      BNE __div_loop
.org 0x58F4
    SHR R7 ; main.c:3096      SHR R7
.org 0x58F6
    BCC +6 ; main.c:3097      BCC __div_sign_r
.org 0x58F8
    NOT R0 ; main.c:3098      NOT R0
.org 0x58FA
    NOT R1 ; main.c:3099      NOT R1
.org 0x58FC
    INC16 RP0 ; main.c:3100      INC16 RP0
.org 0x58FE
    SHR R7 ; main.c:3102      SHR R7
.org 0x5900
    BCC +6 ; main.c:3103      BCC __div_done
.org 0x5902
    NOT R4 ; main.c:3104      NOT R4
.org 0x5904
    NOT R5 ; main.c:3105      NOT R5
.org 0x5906
    INC16 RP2 ; main.c:3106      INC16 RP2
.org 0x5908
    POP16 RP3 ; main.c:3108      POP16 RP3
.org 0x590A
    RET ; main.c:3109      RET
.org 0x590B
    HALT ; main.c:3111      HALT
.org 0x590C
    JR -3 ; main.c:3112      JR __div_zero
.org 0x590E
    .byte 0x59,0x4F,0x55,0x20,0x57,0x49,0x4E,0x21,0x20,0x46,0x32,0x20,0x4E,0x45,0x57,0x20
.org 0x591E
    .byte 0x47,0x41,0x4D,0x45,0x00
.org 0x5923
    .byte 0x4E,0x4F,0x20,0x4C,0x45,0x47,0x41,0x4C,0x20,0x46,0x4F,0x55,0x4E,0x44,0x41,0x54
.org 0x5933
    .byte 0x49,0x4F,0x4E,0x20,0x4D,0x4F,0x56,0x45,0x00
.org 0x593C
    .byte 0x46,0x4F,0x55,0x4E,0x44,0x41,0x54,0x49,0x4F,0x4E,0x20,0x4D,0x4F,0x56,0x45,0x20
.org 0x594C
    .byte 0x43,0x4F,0x4D,0x50,0x4C,0x45,0x54,0x45,0x00
.org 0x5955
    .byte 0x4D,0x4F,0x56,0x45,0x20,0x55,0x4E,0x44,0x4F,0x4E,0x45,0x00
.org 0x5961
    .byte 0x4E,0x4F,0x20,0x4D,0x4F,0x56,0x45,0x53,0x20,0x54,0x4F,0x20,0x55,0x4E,0x44,0x4F
.org 0x5971
    .byte 0x00
.org 0x5972
    .byte 0x49,0x4E,0x56,0x41,0x4C,0x49,0x44,0x20,0x4D,0x4F,0x56,0x45,0x20,0x2D,0x20,0x54
.org 0x5982
    .byte 0x52,0x59,0x20,0x41,0x4E,0x4F,0x54,0x48,0x45,0x52,0x20,0x50,0x49,0x4C,0x45,0x00
.org 0x5992
    .byte 0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x44,0x45,0x53,0x54,0x49,0x4E,0x41,0x54,0x49
.org 0x59A2
    .byte 0x4F,0x4E,0x20,0x2D,0x20,0x45,0x4E,0x54,0x45,0x52,0x20,0x54,0x4F,0x20,0x4D,0x4F
.org 0x59B2
    .byte 0x56,0x45,0x00
.org 0x59B5
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x2F,0x20
.org 0x59C5
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x50,0x49,0x43,0x4B,0x20,0x4F,0x52,0x20,0x44,0x52
.org 0x59D5
    .byte 0x41,0x57,0x00
.org 0x59D8
    .byte 0x20,0x41,0x48,0x4E,0x20,0x53,0x4F,0x4C,0x49,0x54,0x41,0x49,0x52,0x45,0x20,0x30
.org 0x59E8
    .byte 0x2E,0x35,0x2E,0x37,0x20,0x2F,0x20,0x4B,0x4C,0x4F,0x4E,0x44,0x49,0x4B,0x45,0x00
.org 0x59F8
    .byte 0x53,0x54,0x4B,0x20,0x20,0x20,0x57,0x53,0x54,0x00
.org 0x5A02
    .byte 0x54,0x41,0x42,0x20,0x4E,0x45,0x58,0x54,0x20,0x53,0x50,0x41,0x43,0x45,0x20,0x44
.org 0x5A12
    .byte 0x52,0x41,0x57,0x20,0x46,0x36,0x20,0x4D,0x55,0x53,0x49,0x43,0x20,0x45,0x53,0x43
.org 0x5A22
    .byte 0x20,0x43,0x41,0x4E,0x43,0x45,0x4C,0x00
.org 0x5A2A
    .byte 0x46,0x32,0x20,0x4E,0x45,0x57,0x20,0x46,0x33,0x20,0x41,0x55,0x54,0x4F,0x20,0x46
.org 0x5A3A
    .byte 0x34,0x20,0x53,0x41,0x46,0x45,0x20,0x46,0x35,0x20,0x55,0x4E,0x44,0x4F,0x20,0x46
.org 0x5A4A
    .byte 0x31,0x30,0x20,0x45,0x58,0x49,0x54,0x00
.org 0x5A52
    .byte 0x53,0x43,0x4F,0x52,0x45,0x20,0x30,0x30,0x30,0x30,0x30,0x20,0x20,0x4D,0x4F,0x56
.org 0x5A62
    .byte 0x45,0x53,0x20,0x30,0x30,0x30,0x30,0x30,0x20,0x20,0x54,0x49,0x4D,0x45,0x20,0x30
.org 0x5A72
    .byte 0x30,0x30,0x30,0x30,0x20,0x53,0x00
.org 0x5A79
    LDI16 RP0,0x9A39 ; music.c:16      LDI16 RP0,g_patch_0
.org 0x5A7D
    LDI16 RP1,0x5C2B ; music.c:17      LDI16 RP1,init_0
.org 0x5A81
    LDI16 RP2,0x0078 ; music.c:18      LDI16 RP2,120
.org 0x5A85
    PUSH16 RP3 ; music.c:19      PUSH16 RP3
.org 0x5A87
    LDX R6,[RP1] ; music.c:21      LDX R6,[RP1]
.org 0x5A89
    STX [RP0],R6 ; music.c:22      STX [RP0],R6
.org 0x5A8B
    INC16 RP0 ; music.c:23      INC16 RP0
.org 0x5A8D
    INC16 RP1 ; music.c:24      INC16 RP1
.org 0x5A8F
    DEC16 RP2 ; music.c:25      DEC16 RP2
.org 0x5A91
    BNE -12 ; music.c:26      BNE L_1
.org 0x5A93
    POP16 RP3 ; music.c:27      POP16 RP3
.org 0x5A95
    RET ; music.c:28      RET
.org 0x5A96
    LDI16 RP1,0x000A ; music.c:32      LDI16 RP1,10
.org 0x5A9A
    SUB16 RP3,RP1 ; music.c:33      SUB16 RP3,RP1
.org 0x5A9C
    LDI16 RP1,0xA000 ; music.c:34      LDI16 RP1,0xA000
.org 0x5AA0
    CMP16 RP3,RP1 ; music.c:35      CMP16 RP3,RP1
.org 0x5AA2
    BHS +3 ; music.c:36      BHS +3
.org 0x5AA4
    JMP 0x5C28 ; music.c:37      JMP __frame_fault
.org 0x5AA7
    LDI16 RP0,0xF214 ; music.c:42      LDI16 RP0,0xF214
.org 0x5AAB
    STXI16 [RP3+2],RP0 ; music.c:43      STXI16 [RP3+2],RP0
.org 0x5AAE
    LDI16 RP0,0xF200 ; music.c:45      LDI16 RP0,0xF200
.org 0x5AB2
    PUSH16 RP0 ; music.c:46      PUSH16 RP0
.org 0x5AB4
    LDI16 RP0,0x0001 ; music.c:47      LDI16 RP0,0x0001
.org 0x5AB8
    LDI R1,0x00 ; music.c:48      LDI R1,0
.org 0x5ABB
    POP16 RP1 ; music.c:49      POP16 RP1
.org 0x5ABD
    STX [RP1],R0 ; music.c:50      STX [RP1],R0
.org 0x5ABF
    LDI16 RP0,0xF201 ; music.c:51      LDI16 RP0,0xF201
.org 0x5AC3
    PUSH16 RP0 ; music.c:52      PUSH16 RP0
.org 0x5AC5
    LDI16 RP0,0x00E6 ; music.c:53      LDI16 RP0,0x00E6
.org 0x5AC9
    LDI R1,0x00 ; music.c:54      LDI R1,0
.org 0x5ACC
    POP16 RP1 ; music.c:55      POP16 RP1
.org 0x5ACE
    STX [RP1],R0 ; music.c:56      STX [RP1],R0
.org 0x5AD0
    LDI16 RP0,0x0000 ; music.c:57      LDI16 RP0,0x0000
.org 0x5AD4
    LDI R1,0x00 ; music.c:58      LDI R1,0
.org 0x5AD7
    STXI [RP3+0],R0 ; music.c:59      STXI [RP3+0],R0
.org 0x5ADA
    JMP 0x5B76 ; music.c:60      JMP L_12
.org 0x5ADD
    LDI16 RP0,0xF202 ; music.c:62      LDI16 RP0,0xF202
.org 0x5AE1
    PUSH16 RP0 ; music.c:63      PUSH16 RP0
.org 0x5AE3
    LDXI R0,[RP3+0] ; music.c:64      LDXI R0,[RP3+0]
.org 0x5AE6
    LDI R1,0x00 ; music.c:65      LDI R1,0
.org 0x5AE9
    LDI R1,0x00 ; music.c:66      LDI R1,0
.org 0x5AEC
    POP16 RP1 ; music.c:67      POP16 RP1
.org 0x5AEE
    STX [RP1],R0 ; music.c:68      STX [RP1],R0
.org 0x5AF0
    LDI16 RP0,0xF213 ; music.c:69      LDI16 RP0,0xF213
.org 0x5AF4
    PUSH16 RP0 ; music.c:70      PUSH16 RP0
.org 0x5AF6
    LDI16 RP0,0x0008 ; music.c:71      LDI16 RP0,0x0008
.org 0x5AFA
    LDI R1,0x00 ; music.c:72      LDI R1,0
.org 0x5AFD
    POP16 RP1 ; music.c:73      POP16 RP1
.org 0x5AFF
    STX [RP1],R0 ; music.c:74      STX [RP1],R0
.org 0x5B01
    LDI16 RP0,0x0000 ; music.c:75      LDI16 RP0,0x0000
.org 0x5B05
    LDI R1,0x00 ; music.c:76      LDI R1,0
.org 0x5B08
    STXI [RP3+1],R0 ; music.c:77      STXI [RP3+1],R0
.org 0x5B0B
    JR +77 ; music.c:78      JR L_18
.org 0x5B0D
    LDXI16 RP0,[RP3+2] ; music.c:80      LDXI16 RP0,[RP3+2]
.org 0x5B10
    LDXI R2,[RP3+1] ; music.c:81      LDXI R2,[RP3+1]
.org 0x5B13
    LDI R3,0x00 ; music.c:82      LDI R3,0
.org 0x5B16
    ADD16 RP0,RP1 ; music.c:83      ADD16 RP0,RP1
.org 0x5B18
    PUSH16 RP0 ; music.c:84      PUSH16 RP0
.org 0x5B1A
    LDI16 RP0,0x9A39 ; music.c:85      LDI16 RP0,g_patch_0
.org 0x5B1E
    PUSH16 RP0 ; music.c:86      PUSH16 RP0
.org 0x5B20
    LDXI R0,[RP3+0] ; music.c:87      LDXI R0,[RP3+0]
.org 0x5B23
    LDI R1,0x00 ; music.c:88      LDI R1,0
.org 0x5B26
    MOV16 RP1,RP0 ; music.c:89      MOV16 RP1,RP0
.org 0x5B28
    ADD16 RP0,RP0 ; music.c:90      ADD16 RP0,RP0
.org 0x5B2A
    ADD16 RP0,RP0 ; music.c:91      ADD16 RP0,RP0
.org 0x5B2C
    ADD16 RP0,RP0 ; music.c:92      ADD16 RP0,RP0
.org 0x5B2E
    ADD16 RP0,RP0 ; music.c:93      ADD16 RP0,RP0
.org 0x5B30
    SUB16 RP0,RP1 ; music.c:94      SUB16 RP0,RP1
.org 0x5B32
    LDXI R2,[RP3+1] ; music.c:95      LDXI R2,[RP3+1]
.org 0x5B35
    LDI R3,0x00 ; music.c:96      LDI R3,0
.org 0x5B38
    ADD16 RP0,RP1 ; music.c:97      ADD16 RP0,RP1
.org 0x5B3A
    MOV16 RP1,RP0 ; music.c:98      MOV16 RP1,RP0
.org 0x5B3C
    POP16 RP0 ; music.c:99      POP16 RP0
.org 0x5B3E
    ADD16 RP0,RP1 ; music.c:100      ADD16 RP0,RP1
.org 0x5B40
    LDX R0,[RP0] ; music.c:101      LDX R0,[RP0]
.org 0x5B42
    LDI R1,0x00 ; music.c:102      LDI R1,0
.org 0x5B45
    LDI R1,0x00 ; music.c:103      LDI R1,0
.org 0x5B48
    POP16 RP1 ; music.c:104      POP16 RP1
.org 0x5B4A
    STX [RP1],R0 ; music.c:105      STX [RP1],R0
.org 0x5B4C
    LDXI R0,[RP3+1] ; music.c:107      LDXI R0,[RP3+1]
.org 0x5B4F
    LDI R1,0x00 ; music.c:108      LDI R1,0
.org 0x5B52
    INC16 RP0 ; music.c:109      INC16 RP0
.org 0x5B54
    LDI R1,0x00 ; music.c:110      LDI R1,0
.org 0x5B57
    STXI [RP3+1],R0 ; music.c:111      STXI [RP3+1],R0
.org 0x5B5A
    LDXI R0,[RP3+1] ; music.c:113      LDXI R0,[RP3+1]
.org 0x5B5D
    LDI R1,0x00 ; music.c:114      LDI R1,0
.org 0x5B60
    LDI16 RP1,0x000F ; music.c:115      LDI16 RP1,0x000F
.org 0x5B64
    CMP16 RP0,RP1 ; music.c:116      CMP16 RP0,RP1
.org 0x5B66
    BLT -91 ; music.c:117      BLT L_15
.org 0x5B68
    LDXI R0,[RP3+0] ; music.c:123      LDXI R0,[RP3+0]
.org 0x5B6B
    LDI R1,0x00 ; music.c:124      LDI R1,0
.org 0x5B6E
    INC16 RP0 ; music.c:125      INC16 RP0
.org 0x5B70
    LDI R1,0x00 ; music.c:126      LDI R1,0
.org 0x5B73
    STXI [RP3+0],R0 ; music.c:127      STXI [RP3+0],R0
.org 0x5B76
    LDXI R0,[RP3+0] ; music.c:129      LDXI R0,[RP3+0]
.org 0x5B79
    LDI R1,0x00 ; music.c:130      LDI R1,0
.org 0x5B7C
    LDI16 RP1,0x0008 ; music.c:131      LDI16 RP1,0x0008
.org 0x5B80
    CMP16 RP0,RP1 ; music.c:132      CMP16 RP0,RP1
.org 0x5B82
    BGE +3 ; music.c:133      BGE +3
.org 0x5B84
    JMP 0x5ADD ; music.c:134      JMP L_9
.org 0x5B87
    LDI16 RP0,0x0000 ; music.c:137      LDI16 RP0,0x0000
.org 0x5B8B
    LDI R1,0x00 ; music.c:138      LDI R1,0
.org 0x5B8E
    ST [0x9AB1],R0 ; music.c:139      ST [g_was_won_120+0],R0
.org 0x5B92
    CALL 0x5CA3 ; music.c:140      CALL c_6D757369635F6972715F7374617274
.org 0x5B95
    LDI16 RP0,0x0000 ; music.c:142      LDI16 RP0,0
.org 0x5B99
    LDI16 RP1,0x000A ; music.c:144      LDI16 RP1,10
.org 0x5B9D
    ADD16 RP3,RP1 ; music.c:145      ADD16 RP3,RP1
.org 0x5B9F
    RET ; music.c:146      RET
.org 0x5BA0
    LDI16 RP1,0x0008 ; music.c:150      LDI16 RP1,8
.org 0x5BA4
    SUB16 RP3,RP1 ; music.c:151      SUB16 RP3,RP1
.org 0x5BA6
    LDI16 RP1,0xA000 ; music.c:152      LDI16 RP1,0xA000
.org 0x5BAA
    CMP16 RP3,RP1 ; music.c:153      CMP16 RP3,RP1
.org 0x5BAC
    BHS +3 ; music.c:154      BHS +3
.org 0x5BAE
    JMP 0x5C28 ; music.c:155      JMP __frame_fault
.org 0x5BB1
    LDI16 RP0,0x0000 ; music.c:158      LDI16 RP0,0x0000
.org 0x5BB5
    LDI R1,0x00 ; music.c:159      LDI R1,0
.org 0x5BB8
    ST [0x9AB1],R0 ; music.c:160      ST [g_was_won_120+0],R0
.org 0x5BBC
    CALL 0x5CF7 ; music.c:161      CALL c_6D757369635F6972715F7265736574
.org 0x5BBF
    LDI16 RP0,0x0000 ; music.c:163      LDI16 RP0,0
.org 0x5BC3
    LDI16 RP1,0x0008 ; music.c:165      LDI16 RP1,8
.org 0x5BC7
    ADD16 RP3,RP1 ; music.c:166      ADD16 RP3,RP1
.org 0x5BC9
    RET ; music.c:167      RET
.org 0x5BCA
    LDI16 RP1,0x0008 ; music.c:171      LDI16 RP1,8
.org 0x5BCE
    SUB16 RP3,RP1 ; music.c:172      SUB16 RP3,RP1
.org 0x5BD0
    LDI16 RP1,0xA000 ; music.c:173      LDI16 RP1,0xA000
.org 0x5BD4
    CMP16 RP3,RP1 ; music.c:174      CMP16 RP3,RP1
.org 0x5BD6
    BLO +80 ; music.c:175      BLO __frame_fault
.org 0x5BD8
    LDS16 RP0,[SP+2] ; music.c:177      LDS16 RP0,[SP+2]
.org 0x5BDB
    STXI [RP3+0],R0 ; music.c:178      STXI [RP3+0],R0
.org 0x5BDE
    LDXI R0,[RP3+0] ; music.c:181      LDXI R0,[RP3+0]
.org 0x5BE1
    LDI R1,0x00 ; music.c:182      LDI R1,0
.org 0x5BE4
    OR R0,R1 ; music.c:183      OR R0,R1
.org 0x5BE6
    BEQ +29 ; music.c:184      BEQ L_27
.org 0x5BE8
    LD R0,[0x9AB1] ; music.c:186      LD R0,[g_was_won_120]
.org 0x5BEC
    LDI R1,0x00 ; music.c:187      LDI R1,0
.org 0x5BEF
    OR R0,R1 ; music.c:188      OR R0,R1
.org 0x5BF1
    LDI16 RP0,0x0000 ; music.c:189      LDI16 RP0,0
.org 0x5BF5
    BNE +2 ; music.c:190      BNE +2
.org 0x5BF7
    INC16 RP0 ; music.c:191      INC16 RP0
.org 0x5BF9
    OR R0,R1 ; music.c:192      OR R0,R1
.org 0x5BFB
    LDI16 RP0,0x0000 ; music.c:193      LDI16 RP0,0
.org 0x5BFF
    BEQ +2 ; music.c:194      BEQ +2
.org 0x5C01
    INC16 RP0 ; music.c:195      INC16 RP0
.org 0x5C03
    JR +4 ; music.c:196      JR L_28
.org 0x5C05
    LDI16 RP0,0x0000 ; music.c:198      LDI16 RP0,0
.org 0x5C09
    OR R0,R1 ; music.c:200      OR R0,R1
.org 0x5C0B
    BEQ +3 ; music.c:201      BEQ L_25
.org 0x5C0D
    CALL 0x5D22 ; music.c:203      CALL c_6D757369635F6972715F77696E
.org 0x5C10
    LDXI R0,[RP3+0] ; music.c:205      LDXI R0,[RP3+0]
.org 0x5C13
    LDI R1,0x00 ; music.c:206      LDI R1,0
.org 0x5C16
    LDI R1,0x00 ; music.c:207      LDI R1,0
.org 0x5C19
    ST [0x9AB1],R0 ; music.c:208      ST [g_was_won_120+0],R0
.org 0x5C1D
    LDI16 RP0,0x0000 ; music.c:210      LDI16 RP0,0
.org 0x5C21
    LDI16 RP1,0x0008 ; music.c:212      LDI16 RP1,8
.org 0x5C25
    ADD16 RP3,RP1 ; music.c:213      ADD16 RP3,RP1
.org 0x5C27
    RET ; music.c:214      RET
.org 0x5C28
    HALT ; music.c:216      HALT
.org 0x5C29
    JR -3 ; music.c:217      JR __frame_fault
.org 0x5C2B
    .byte 0x00,0x41,0x80,0x18,0x37,0x96,0x01,0x12,0x55,0x0C,0xFF,0x00,0x10,0x2D,0x08,0x00
.org 0x5C3B
    .byte 0x55,0x80,0x10,0x41,0xA0,0x00,0x0E,0x64,0x05,0xFF,0x00,0x0C,0x32,0x04,0x00,0x2A
.org 0x5C4B
    .byte 0x2D,0x20,0x37,0x8C,0x00,0x19,0x37,0x0F,0xFF,0x00,0x10,0x1E,0x0A,0x00,0x2A,0xD2
.org 0x5C5B
    .byte 0x20,0x37,0x8C,0x00,0x19,0x37,0x0F,0xFF,0x00,0x10,0x1E,0x0A,0x00,0x20,0x96,0x30
.org 0x5C6B
    .byte 0x28,0x82,0x00,0x16,0x32,0x0C,0xFF,0x00,0x0E,0x19,0x08,0x00,0x1C,0xCD,0x38,0x55
.org 0x5C7B
    .byte 0xAA,0x00,0x0C,0x00,0x08,0xFF,0x00,0x08,0x00,0x05,0x00,0x4B,0x80,0x10,0xB4,0xDC
.org 0x5C8B
    .byte 0x00,0x05,0x00,0x03,0xFF,0x00,0x03,0x00,0x02,0x00,0x18,0x37,0x70,0xDC,0xDC,0x00
.org 0x5C9B
    .byte 0x04,0x00,0x02,0xFF,0x00,0x03,0x00,0x02
.org 0x5CA3
    DI ; music_irq.asm:4      DI
.org 0x5CA4
    LDI R0,0x00 ; music_irq.asm:5      LDI R0,0
.org 0x5CA7
    ST [0xF382],R0 ; music_irq.asm:6      ST [0xF382],R0
.org 0x5CAB
    ST [0xF383],R0 ; music_irq.asm:7      ST [0xF383],R0
.org 0x5CAF
    ST [0xF300],R0 ; music_irq.asm:8      ST [0xF300],R0
.org 0x5CB3
    ST [0x9AB2],R0 ; music_irq.asm:9      ST [muted],R0
.org 0x5CB7
    ST [0x9AB8],R0 ; music_irq.asm:10      ST [key_head],R0
.org 0x5CBB
    ST [0x9AB9],R0 ; music_irq.asm:11      ST [key_tail],R0
.org 0x5CBF
    ST [0x9ABA],R0 ; music_irq.asm:12      ST [key_fault],R0
.org 0x5CC3
    CALL 0x5D65 ; music_irq.asm:13      CALL reset_state
.org 0x5CC6
    LDI16 RP0,0x5D98 ; music_irq.asm:14      LDI16 RP0,music_callback
.org 0x5CCA
    ST16 [0x800E],RP0 ; music_irq.asm:15      ST16 [0x800E],RP0
.org 0x5CCE
    LDI R0,0x01 ; music_irq.asm:16      LDI R0,1
.org 0x5CD1
    ST [0xF306],R0 ; music_irq.asm:17      ST [0xF306],R0
.org 0x5CD5
    LDI R0,0x02 ; music_irq.asm:18      LDI R0,2
.org 0x5CD8
    ST [0xF301],R0 ; music_irq.asm:19      ST [0xF301],R0
.org 0x5CDC
    ST [0xF382],R0 ; music_irq.asm:20      ST [0xF382],R0
.org 0x5CE0
    LDI R0,0x63 ; music_irq.asm:21      LDI R0,99
.org 0x5CE3
    ST [0xF302],R0 ; music_irq.asm:22      ST [0xF302],R0
.org 0x5CE7
    LDI R0,0x00 ; music_irq.asm:23      LDI R0,0
.org 0x5CEA
    ST [0xF303],R0 ; music_irq.asm:24      ST [0xF303],R0
.org 0x5CEE
    LDI R0,0x07 ; music_irq.asm:25      LDI R0,7
.org 0x5CF1
    ST [0xF300],R0 ; music_irq.asm:26      ST [0xF300],R0
.org 0x5CF5
    EI ; music_irq.asm:27      EI
.org 0x5CF6
    RET ; music_irq.asm:28      RET
.org 0x5CF7
    DI ; music_irq.asm:31      DI
.org 0x5CF8
    CALL 0x5D65 ; music_irq.asm:32      CALL reset_state
.org 0x5CFB
    EI ; music_irq.asm:33      EI
.org 0x5CFC
    RET ; music_irq.asm:34      RET
.org 0x5CFD
    DI ; music_irq.asm:37      DI
.org 0x5CFE
    LD R0,[0x9AB2] ; music_irq.asm:38      LD R0,[muted]
.org 0x5D02
    TEST R0,R0 ; music_irq.asm:39      TEST R0,R0
.org 0x5D04
    BEQ +16 ; music_irq.asm:40      BEQ mute_now
.org 0x5D06
    LDI R0,0x00 ; music_irq.asm:41      LDI R0,0
.org 0x5D09
    ST [0x9AB2],R0 ; music_irq.asm:42      ST [muted],R0
.org 0x5D0D
    LDI R0,0x01 ; music_irq.asm:43      LDI R0,1
.org 0x5D10
    ST [0x9AB5],R0 ; music_irq.asm:44      ST [delay_ticks],R0
.org 0x5D14
    EI ; music_irq.asm:45      EI
.org 0x5D15
    RET ; music_irq.asm:46      RET
.org 0x5D16
    LDI R0,0x01 ; music_irq.asm:48      LDI R0,1
.org 0x5D19
    ST [0x9AB2],R0 ; music_irq.asm:49      ST [muted],R0
.org 0x5D1D
    CALL 0x5D83 ; music_irq.asm:50      CALL silence
.org 0x5D20
    EI ; music_irq.asm:51      EI
.org 0x5D21
    RET ; music_irq.asm:52      RET
.org 0x5D22
    DI ; music_irq.asm:55      DI
.org 0x5D23
    CALL 0x5D83 ; music_irq.asm:56      CALL silence
.org 0x5D26
    LDI R0,0x01 ; music_irq.asm:57      LDI R0,1
.org 0x5D29
    ST [0x9AB3],R0 ; music_irq.asm:58      ST [mode],R0
.org 0x5D2D
    ST [0x9AB5],R0 ; music_irq.asm:59      ST [delay_ticks],R0
.org 0x5D31
    LDI R0,0x00 ; music_irq.asm:60      LDI R0,0
.org 0x5D34
    ST [0x9AB4],R0 ; music_irq.asm:61      ST [step],R0
.org 0x5D38
    LDI16 RP0,0x652B ; music_irq.asm:62      LDI16 RP0,fanfare_data
.org 0x5D3C
    ST16 [0x9AB6],RP0 ; music_irq.asm:63      ST16 [cursor],RP0
.org 0x5D40
    EI ; music_irq.asm:64      EI
.org 0x5D41
    RET ; music_irq.asm:65      RET
.org 0x5D42
    DI ; music_irq.asm:68      DI
.org 0x5D43
    LDI R0,0x00 ; music_irq.asm:69      LDI R0,0
.org 0x5D46
    ST [0xF382],R0 ; music_irq.asm:70      ST [0xF382],R0
.org 0x5D4A
    ST [0xF383],R0 ; music_irq.asm:71      ST [0xF383],R0
.org 0x5D4E
    ST [0xF300],R0 ; music_irq.asm:72      ST [0xF300],R0
.org 0x5D52
    ST [0x800E],R0 ; music_irq.asm:73      ST [0x800E],R0
.org 0x5D56
    ST [0x800F],R0 ; music_irq.asm:74      ST [0x800F],R0
.org 0x5D5A
    LDI R0,0x01 ; music_irq.asm:75      LDI R0,1
.org 0x5D5D
    ST [0xF306],R0 ; music_irq.asm:76      ST [0xF306],R0
.org 0x5D61
    CALL 0x5D83 ; music_irq.asm:77      CALL silence
.org 0x5D64
    RET ; music_irq.asm:78      RET
.org 0x5D65
    CALL 0x5D83 ; music_irq.asm:80      CALL silence
.org 0x5D68
    LDI R0,0x00 ; music_irq.asm:81      LDI R0,0
.org 0x5D6B
    ST [0x9AB4],R0 ; music_irq.asm:82      ST [step],R0
.org 0x5D6F
    ST [0x9AB3],R0 ; music_irq.asm:83      ST [mode],R0
.org 0x5D73
    LDI R0,0x01 ; music_irq.asm:84      LDI R0,1
.org 0x5D76
    ST [0x9AB5],R0 ; music_irq.asm:85      ST [delay_ticks],R0
.org 0x5D7A
    LDI16 RP0,0x5F2B ; music_irq.asm:86      LDI16 RP0,song_data
.org 0x5D7E
    ST16 [0x9AB6],RP0 ; music_irq.asm:87      ST16 [cursor],RP0
.org 0x5D82
    RET ; music_irq.asm:88      RET
.org 0x5D83
    LDI R0,0x00 ; music_irq.asm:90      LDI R0,0
.org 0x5D86
    LDI R1,0x08 ; music_irq.asm:91      LDI R1,8
.org 0x5D89
    ST [0xF202],R0 ; music_irq.asm:93      ST [0xF202],R0
.org 0x5D8D
    ST [0xF213],R1 ; music_irq.asm:94      ST [0xF213],R1
.org 0x5D91
    INC R0 ; music_irq.asm:95      INC R0
.org 0x5D93
    CMP R0,R1 ; music_irq.asm:96      CMP R0,R1
.org 0x5D95
    BLO -14 ; music_irq.asm:97      BLO silence_loop
.org 0x5D97
    RET ; music_irq.asm:98      RET
.org 0x5D98
    CALL 0x5EAA ; music_irq.asm:100      CALL key_capture
.org 0x5D9B
    LD R0,[0x9AB2] ; music_irq.asm:101      LD R0,[muted]
.org 0x5D9F
    TEST R0,R0 ; music_irq.asm:102      TEST R0,R0
.org 0x5DA1
    BEQ +1 ; music_irq.asm:103      BEQ check_mode
.org 0x5DA3
    RET ; music_irq.asm:104      RET
.org 0x5DA4
    LD R0,[0x9AB3] ; music_irq.asm:106      LD R0,[mode]
.org 0x5DA8
    LDI R1,0x02 ; music_irq.asm:107      LDI R1,2
.org 0x5DAB
    CMP R0,R1 ; music_irq.asm:108      CMP R0,R1
.org 0x5DAD
    BNE +1 ; music_irq.asm:109      BNE check_delay
.org 0x5DAF
    RET ; music_irq.asm:110      RET
.org 0x5DB0
    LD R0,[0x9AB5] ; music_irq.asm:112      LD R0,[delay_ticks]
.org 0x5DB4
    DEC R0 ; music_irq.asm:113      DEC R0
.org 0x5DB6
    ST [0x9AB5],R0 ; music_irq.asm:114      ST [delay_ticks],R0
.org 0x5DBA
    BEQ +1 ; music_irq.asm:115      BEQ event_due
.org 0x5DBC
    RET ; music_irq.asm:116      RET
.org 0x5DBD
    LD16 RP0,[0x9AB6] ; music_irq.asm:118      LD16 RP0,[cursor]
.org 0x5DC1
    LDI16 RP3,0x656B ; music_irq.asm:119      LDI16 RP3,pitch_table
.org 0x5DC5
    LDI R2,0x00 ; music_irq.asm:120      LDI R2,0
.org 0x5DC8
    LDI16 RP2,0x0000 ; music_irq.asm:122      LDI16 RP2,0
.org 0x5DCC
    LDX R4,[RP0] ; music_irq.asm:123      LDX R4,[RP0]
.org 0x5DCE
    INC16 RP0 ; music_irq.asm:124      INC16 RP0
.org 0x5DD0
    TEST R4,R4 ; music_irq.asm:125      TEST R4,R4
.org 0x5DD2
    BEQ +51 ; music_irq.asm:126      BEQ next_voice
.org 0x5DD4
    ST [0xF202],R2 ; music_irq.asm:127      ST [0xF202],R2
.org 0x5DD8
    LDI R3,0x01 ; music_irq.asm:128      LDI R3,1
.org 0x5DDB
    CMP R4,R3 ; music_irq.asm:129      CMP R4,R3
.org 0x5DDD
    BEQ +33 ; music_irq.asm:130      BEQ off_voice
.org 0x5DDF
    ADD16 RP2,RP3 ; music_irq.asm:131      ADD16 RP2,RP3
.org 0x5DE1
    LDX R3,[RP2] ; music_irq.asm:132      LDX R3,[RP2]
.org 0x5DE3
    ST [0xF210],R3 ; music_irq.asm:133      ST [0xF210],R3
.org 0x5DE7
    INC16 RP2 ; music_irq.asm:134      INC16 RP2
.org 0x5DE9
    LDX R3,[RP2] ; music_irq.asm:135      LDX R3,[RP2]
.org 0x5DEB
    ST [0xF211],R3 ; music_irq.asm:136      ST [0xF211],R3
.org 0x5DEF
    INC16 RP2 ; music_irq.asm:137      INC16 RP2
.org 0x5DF1
    LDX R3,[RP2] ; music_irq.asm:138      LDX R3,[RP2]
.org 0x5DF3
    ST [0xF212],R3 ; music_irq.asm:139      ST [0xF212],R3
.org 0x5DF7
    LDI R3,0x03 ; music_irq.asm:140      LDI R3,3
.org 0x5DFA
    ST [0xF213],R3 ; music_irq.asm:141      ST [0xF213],R3
.org 0x5DFE
    JR +7 ; music_irq.asm:142      JR next_voice
.org 0x5E00
    LDI R3,0x08 ; music_irq.asm:144      LDI R3,8
.org 0x5E03
    ST [0xF213],R3 ; music_irq.asm:145      ST [0xF213],R3
.org 0x5E07
    INC R2 ; music_irq.asm:147      INC R2
.org 0x5E09
    LDI R4,0x08 ; music_irq.asm:148      LDI R4,8
.org 0x5E0C
    CMP R2,R4 ; music_irq.asm:149      CMP R2,R4
.org 0x5E0E
    BLO -72 ; music_irq.asm:150      BLO voice_loop
.org 0x5E10
    ST16 [0x9AB6],RP0 ; music_irq.asm:151      ST16 [cursor],RP0
.org 0x5E14
    LD R0,[0x9AB4] ; music_irq.asm:152      LD R0,[step]
.org 0x5E18
    INC R0 ; music_irq.asm:153      INC R0
.org 0x5E1A
    ST [0x9AB4],R0 ; music_irq.asm:154      ST [step],R0
.org 0x5E1E
    LD R1,[0x9AB3] ; music_irq.asm:155      LD R1,[mode]
.org 0x5E22
    TEST R1,R1 ; music_irq.asm:156      TEST R1,R1
.org 0x5E24
    BEQ +18 ; music_irq.asm:157      BEQ song_next
.org 0x5E26
    LDI R1,0x08 ; music_irq.asm:158      LDI R1,8
.org 0x5E29
    CMP R0,R1 ; music_irq.asm:159      CMP R0,R1
.org 0x5E2B
    BNE +46 ; music_irq.asm:160      BNE short_delay
.org 0x5E2D
    LDI R0,0x02 ; music_irq.asm:161      LDI R0,2
.org 0x5E30
    ST [0x9AB3],R0 ; music_irq.asm:162      ST [mode],R0
.org 0x5E34
    CALL 0x5D83 ; music_irq.asm:163      CALL silence
.org 0x5E37
    RET ; music_irq.asm:164      RET
.org 0x5E38
    LDI R1,0xC0 ; music_irq.asm:166      LDI R1,192
.org 0x5E3B
    CMP R0,R1 ; music_irq.asm:167      CMP R0,R1
.org 0x5E3D
    BNE +15 ; music_irq.asm:168      BNE swing_delay
.org 0x5E3F
    LDI R0,0x00 ; music_irq.asm:169      LDI R0,0
.org 0x5E42
    ST [0x9AB4],R0 ; music_irq.asm:170      ST [step],R0
.org 0x5E46
    LDI16 RP1,0x5F2B ; music_irq.asm:171      LDI16 RP1,song_data
.org 0x5E4A
    ST16 [0x9AB6],RP1 ; music_irq.asm:172      ST16 [cursor],RP1
.org 0x5E4E
    ANDI R0,0x01 ; music_irq.asm:174      ANDI R0,1
.org 0x5E51
    BEQ +8 ; music_irq.asm:175      BEQ short_delay
.org 0x5E53
    LDI R0,0x26 ; music_irq.asm:176      LDI R0,38
.org 0x5E56
    ST [0x9AB5],R0 ; music_irq.asm:177      ST [delay_ticks],R0
.org 0x5E5A
    RET ; music_irq.asm:178      RET
.org 0x5E5B
    LDI R0,0x12 ; music_irq.asm:180      LDI R0,18
.org 0x5E5E
    ST [0x9AB5],R0 ; music_irq.asm:181      ST [delay_ticks],R0
.org 0x5E62
    RET ; music_irq.asm:182      RET
.org 0x5E63
    DI ; music_irq.asm:186      DI
.org 0x5E64
    LD R0,[0x9ABA] ; music_irq.asm:187      LD R0,[key_fault]
.org 0x5E68
    TEST R0,R0 ; music_irq.asm:188      TEST R0,R0
.org 0x5E6A
    BEQ +13 ; music_irq.asm:189      BEQ key_pop_normal
.org 0x5E6C
    LDI R0,0x00 ; music_irq.asm:190      LDI R0,0
.org 0x5E6F
    ST [0x9ABA],R0 ; music_irq.asm:191      ST [key_fault],R0
.org 0x5E73
    LDI16 RP0,0xFFFE ; music_irq.asm:192      LDI16 RP0,65534
.org 0x5E77
    EI ; music_irq.asm:193      EI
.org 0x5E78
    RET ; music_irq.asm:194      RET
.org 0x5E79
    LD R0,[0x9AB9] ; music_irq.asm:196      LD R0,[key_tail]
.org 0x5E7D
    LD R1,[0x9AB8] ; music_irq.asm:197      LD R1,[key_head]
.org 0x5E81
    CMP R0,R1 ; music_irq.asm:198      CMP R0,R1
.org 0x5E83
    BNE +6 ; music_irq.asm:199      BNE key_pop_data
.org 0x5E85
    LDI16 RP0,0xFFFF ; music_irq.asm:200      LDI16 RP0,65535
.org 0x5E89
    EI ; music_irq.asm:201      EI
.org 0x5E8A
    RET ; music_irq.asm:202      RET
.org 0x5E8B
    LDI16 RP1,0x0000 ; music_irq.asm:204      LDI16 RP1,0
.org 0x5E8F
    MOV R2,R0 ; music_irq.asm:205      MOV R2,R0
.org 0x5E91
    ANDI R2,0x1F ; music_irq.asm:206      ANDI R2,31
.org 0x5E94
    LDI16 RP2,0x9ABB ; music_irq.asm:207      LDI16 RP2,key_queue
.org 0x5E98
    ADD16 RP1,RP2 ; music_irq.asm:208      ADD16 RP1,RP2
.org 0x5E9A
    INC R0 ; music_irq.asm:209      INC R0
.org 0x5E9C
    ANDI R0,0x3F ; music_irq.asm:210      ANDI R0,63
.org 0x5E9F
    ST [0x9AB9],R0 ; music_irq.asm:211      ST [key_tail],R0
.org 0x5EA3
    LDX R0,[RP1] ; music_irq.asm:212      LDX R0,[RP1]
.org 0x5EA5
    LDI R1,0x00 ; music_irq.asm:213      LDI R1,0
.org 0x5EA8
    EI ; music_irq.asm:214      EI
.org 0x5EA9
    RET ; music_irq.asm:215      RET
.org 0x5EAA
    LD R0,[0xF401] ; music_irq.asm:217      LD R0,[0xF401]
.org 0x5EAE
    ANDI R0,0x0C ; music_irq.asm:218      ANDI R0,12
.org 0x5EB1
    BEQ +43 ; music_irq.asm:219      BEQ key_capture_ready
.org 0x5EB3
    ST [0xF401],R0 ; music_irq.asm:220      ST [0xF401],R0
.org 0x5EB7
    LDI R0,0x00 ; music_irq.asm:221      LDI R0,0
.org 0x5EBA
    ST [0x9AB8],R0 ; music_irq.asm:222      ST [key_head],R0
.org 0x5EBE
    ST [0x9AB9],R0 ; music_irq.asm:223      ST [key_tail],R0
.org 0x5EC2
    LDI R0,0x01 ; music_irq.asm:224      LDI R0,1
.org 0x5EC5
    ST [0x9ABA],R0 ; music_irq.asm:225      ST [key_fault],R0
.org 0x5EC9
    LDI R3,0x20 ; music_irq.asm:226      LDI R3,32
.org 0x5ECC
    LD R0,[0xF401] ; music_irq.asm:228      LD R0,[0xF401]
.org 0x5ED0
    ANDI R0,0x01 ; music_irq.asm:229      ANDI R0,1
.org 0x5ED3
    BEQ +85 ; music_irq.asm:230      BEQ key_capture_done
.org 0x5ED5
    LD R0,[0xF400] ; music_irq.asm:231      LD R0,[0xF400]
.org 0x5ED9
    DEC R3 ; music_irq.asm:232      DEC R3
.org 0x5EDB
    BNE -17 ; music_irq.asm:233      BNE key_flush
.org 0x5EDD
    RET ; music_irq.asm:234      RET
.org 0x5EDE
    LD R0,[0x9ABA] ; music_irq.asm:236      LD R0,[key_fault]
.org 0x5EE2
    TEST R0,R0 ; music_irq.asm:237      TEST R0,R0
.org 0x5EE4
    BNE +68 ; music_irq.asm:238      BNE key_capture_done
.org 0x5EE6
    LDI R3,0x20 ; music_irq.asm:239      LDI R3,32
.org 0x5EE9
    LD R0,[0xF401] ; music_irq.asm:241      LD R0,[0xF401]
.org 0x5EED
    ANDI R0,0x01 ; music_irq.asm:242      ANDI R0,1
.org 0x5EF0
    BEQ +56 ; music_irq.asm:243      BEQ key_capture_done
.org 0x5EF2
    LD R0,[0x9AB8] ; music_irq.asm:244      LD R0,[key_head]
.org 0x5EF6
    LD R1,[0x9AB9] ; music_irq.asm:245      LD R1,[key_tail]
.org 0x5EFA
    MOV R2,R0 ; music_irq.asm:246      MOV R2,R0
.org 0x5EFC
    SUB R2,R1 ; music_irq.asm:247      SUB R2,R1
.org 0x5EFE
    ANDI R2,0x3F ; music_irq.asm:248      ANDI R2,63
.org 0x5F01
    LDI R1,0x20 ; music_irq.asm:249      LDI R1,32
.org 0x5F04
    CMP R2,R1 ; music_irq.asm:250      CMP R2,R1
.org 0x5F06
    BEQ +34 ; music_irq.asm:251      BEQ key_capture_done
.org 0x5F08
    LDI16 RP2,0x0000 ; music_irq.asm:252      LDI16 RP2,0
.org 0x5F0C
    MOV R4,R0 ; music_irq.asm:253      MOV R4,R0
.org 0x5F0E
    ANDI R4,0x1F ; music_irq.asm:254      ANDI R4,31
.org 0x5F11
    LDI16 RP3,0x9ABB ; music_irq.asm:255      LDI16 RP3,key_queue
.org 0x5F15
    ADD16 RP2,RP3 ; music_irq.asm:256      ADD16 RP2,RP3
.org 0x5F17
    LD R1,[0xF400] ; music_irq.asm:257      LD R1,[0xF400]
.org 0x5F1B
    STX [RP2],R1 ; music_irq.asm:258      STX [RP2],R1
.org 0x5F1D
    INC R0 ; music_irq.asm:259      INC R0
.org 0x5F1F
    ANDI R0,0x3F ; music_irq.asm:260      ANDI R0,63
.org 0x5F22
    ST [0x9AB8],R0 ; music_irq.asm:261      ST [key_head],R0
.org 0x5F26
    DEC R3 ; music_irq.asm:262      DEC R3
.org 0x5F28
    BNE -65 ; music_irq.asm:263      BNE key_capture_loop
.org 0x5F2A
    RET ; music_irq.asm:265      RET
.org 0x5F2B
    .byte 0x35,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5F33
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x5F3B
    .byte 0x50,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x5F43
    .byte 0x29,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x5F4B
    .byte 0x32,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5F53
    .byte 0x00,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x5F5B
    .byte 0x47,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x5F63
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x5F6B
    .byte 0x50,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5F73
    .byte 0x05,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x5F7B
    .byte 0x3E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x5F83
    .byte 0x00,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x5F8B
    .byte 0x50,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5F93
    .byte 0x47,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x5F9B
    .byte 0x35,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x5FA3
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x5FAB
    .byte 0x01,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5FB3
    .byte 0x35,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x5FBB
    .byte 0x47,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x5FC3
    .byte 0x50,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x5FCB
    .byte 0x29,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5FD3
    .byte 0x32,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x5FDB
    .byte 0x00,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x5FE3
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x5FEB
    .byte 0x71,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x5FF3
    .byte 0x32,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x5FFB
    .byte 0x47,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6003
    .byte 0x35,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x600B
    .byte 0x01,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6013
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x601B
    .byte 0x35,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6023
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x602B
    .byte 0x50,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6033
    .byte 0x05,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x603B
    .byte 0x3E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6043
    .byte 0x6B,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x604B
    .byte 0x3E,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6053
    .byte 0x00,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x605B
    .byte 0x50,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6063
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x606B
    .byte 0x01,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6073
    .byte 0x50,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x607B
    .byte 0x47,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6083
    .byte 0x35,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x608B
    .byte 0x47,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6093
    .byte 0x50,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x609B
    .byte 0x00,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x60A3
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x60AB
    .byte 0x35,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x60B3
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x60BB
    .byte 0x29,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x60C3
    .byte 0x32,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x60CB
    .byte 0x71,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x60D3
    .byte 0x32,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x60DB
    .byte 0x47,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x60E3
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x60EB
    .byte 0x32,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x60F3
    .byte 0x50,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x60FB
    .byte 0x47,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6103
    .byte 0x35,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x610B
    .byte 0x00,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6113
    .byte 0x01,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x611B
    .byte 0x14,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6123
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x612B
    .byte 0x32,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6133
    .byte 0x71,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x613B
    .byte 0x53,0x44,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6143
    .byte 0x5F,0x00,0x01,0x01,0x01,0x50,0x01,0x6B
.org 0x614B
    .byte 0x6B,0x3B,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6153
    .byte 0x71,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x615B
    .byte 0x32,0x2F,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6163
    .byte 0x01,0x00,0x01,0x01,0x01,0x26,0x01,0x6B
.org 0x616B
    .byte 0x50,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6173
    .byte 0x05,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x617B
    .byte 0x3E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6183
    .byte 0x6B,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x618B
    .byte 0x3E,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6193
    .byte 0x50,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x619B
    .byte 0x47,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x61A3
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x61AB
    .byte 0x35,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x61B3
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x61BB
    .byte 0x50,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x61C3
    .byte 0x29,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x61CB
    .byte 0x32,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x61D3
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x61DB
    .byte 0x35,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x61E3
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x61EB
    .byte 0x14,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x61F3
    .byte 0x38,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x61FB
    .byte 0x26,0x44,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6203
    .byte 0x6E,0x00,0x01,0x01,0x01,0x50,0x01,0x6B
.org 0x620B
    .byte 0x50,0x3B,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6213
    .byte 0x47,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x621B
    .byte 0x26,0x2F,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6223
    .byte 0x01,0x00,0x01,0x01,0x01,0x26,0x01,0x6B
.org 0x622B
    .byte 0x6B,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6233
    .byte 0x0E,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x623B
    .byte 0x20,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6243
    .byte 0x29,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x624B
    .byte 0x32,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6253
    .byte 0x00,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x625B
    .byte 0x0E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6263
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x626B
    .byte 0x50,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6273
    .byte 0x05,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x627B
    .byte 0x3E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6283
    .byte 0x00,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x628B
    .byte 0x50,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6293
    .byte 0x47,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x629B
    .byte 0x35,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x62A3
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x62AB
    .byte 0x01,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x62B3
    .byte 0x35,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x62BB
    .byte 0x47,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x62C3
    .byte 0x50,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x62CB
    .byte 0x29,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x62D3
    .byte 0x32,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x62DB
    .byte 0x00,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x62E3
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x62EB
    .byte 0x71,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x62F3
    .byte 0x32,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x62FB
    .byte 0x0E,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6303
    .byte 0x6B,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x630B
    .byte 0x01,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6313
    .byte 0x0E,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x631B
    .byte 0x6B,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6323
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x632B
    .byte 0x50,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6333
    .byte 0x05,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x633B
    .byte 0x3E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6343
    .byte 0x6B,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x634B
    .byte 0x3E,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6353
    .byte 0x00,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x635B
    .byte 0x50,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6363
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x636B
    .byte 0x01,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6373
    .byte 0x50,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x637B
    .byte 0x47,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6383
    .byte 0x35,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x638B
    .byte 0x47,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6393
    .byte 0x50,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x639B
    .byte 0x00,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x63A3
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x63AB
    .byte 0x6B,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x63B3
    .byte 0x0E,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x63BB
    .byte 0x29,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x63C3
    .byte 0x32,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x63CB
    .byte 0x71,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x63D3
    .byte 0x32,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x63DB
    .byte 0x0E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x63E3
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x63EB
    .byte 0x32,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x63F3
    .byte 0x50,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x63FB
    .byte 0x47,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6403
    .byte 0x35,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x640B
    .byte 0x00,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6413
    .byte 0x01,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x641B
    .byte 0x14,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6423
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x642B
    .byte 0x32,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6433
    .byte 0x71,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x643B
    .byte 0x53,0x44,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6443
    .byte 0x5F,0x00,0x01,0x01,0x01,0x50,0x01,0x6B
.org 0x644B
    .byte 0x6B,0x3B,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6453
    .byte 0x71,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x645B
    .byte 0x32,0x2F,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6463
    .byte 0x01,0x00,0x01,0x01,0x01,0x26,0x01,0x6B
.org 0x646B
    .byte 0x20,0x17,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6473
    .byte 0x05,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x647B
    .byte 0x3E,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6483
    .byte 0x6B,0x00,0x01,0x01,0x01,0x47,0x01,0x6B
.org 0x648B
    .byte 0x3E,0x4D,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6493
    .byte 0x20,0x00,0x2C,0x5C,0x65,0x01,0x01,0x6B
.org 0x649B
    .byte 0x0E,0x3B,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x64A3
    .byte 0x01,0x00,0x01,0x01,0x01,0x59,0x01,0x6B
.org 0x64AB
    .byte 0x35,0x23,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x64B3
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x64BB
    .byte 0x50,0x41,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x64C3
    .byte 0x29,0x00,0x01,0x01,0x01,0x08,0x01,0x6B
.org 0x64CB
    .byte 0x32,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x64D3
    .byte 0x47,0x00,0x1D,0x02,0x14,0x01,0x01,0x6B
.org 0x64DB
    .byte 0x35,0x11,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x64E3
    .byte 0x01,0x00,0x01,0x01,0x01,0x38,0x01,0x6B
.org 0x64EB
    .byte 0x14,0x62,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x64F3
    .byte 0x38,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x64FB
    .byte 0x26,0x44,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6503
    .byte 0x6E,0x00,0x01,0x01,0x01,0x50,0x01,0x6B
.org 0x650B
    .byte 0x50,0x3B,0x01,0x01,0x01,0x01,0x23,0x01
.org 0x6513
    .byte 0x47,0x00,0x0B,0x65,0x59,0x01,0x01,0x6B
.org 0x651B
    .byte 0x26,0x2F,0x00,0x00,0x00,0x01,0x4D,0x01
.org 0x6523
    .byte 0x01,0x00,0x01,0x01,0x01,0x26,0x01,0x6B
.org 0x652B
    .byte 0x35,0x4D,0x02,0x14,0x26,0x6B,0x23,0x6B
.org 0x6533
    .byte 0x08,0x00,0x00,0x00,0x00,0x1A,0x01,0x01
.org 0x653B
    .byte 0x32,0x4A,0x65,0x59,0x6E,0x68,0x23,0x6B
.org 0x6543
    .byte 0x6B,0x00,0x00,0x00,0x00,0x56,0x01,0x01
.org 0x654B
    .byte 0x1A,0x4D,0x02,0x14,0x35,0x56,0x23,0x6B
.org 0x6553
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x01,0x01
.org 0x655B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x6563
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x656B
    .byte 0x00,0x00,0x0D,0xC2,0x01,0x0F,0x6E,0x04,0x1A,0x84,0x03,0x28,0x51,0x01,0x2B,0xA3,0x06,0x30,0x96,0x00,0x34,0x17,0x02,0x34
.org 0x6583
    .byte 0x77,0x00,0x35,0x08,0x07,0x3C,0x3E,0x01,0x40,0x73,0x07,0x4D,0x59,0x00,0x51,0xA2,0x02,0x55,0xF2,0x03,0x60,0x2C,0x01,0x68
.org 0x659B
    .byte 0xEE,0x00,0x69,0x2E,0x04,0x6A,0xCA,0x02,0x78,0x7C,0x02,0x7A,0xC8,0x00,0x7E,0xB1,0x04,0x83,0x70,0x00,0x94,0xA8,0x00,0x96
.org 0x65B3
    .byte 0x51,0x03,0x9A,0x0B,0x01,0x9A,0xB2,0x00,0xA0,0xB9,0x03,0xA1,0x44,0x05,0xA6,0x29,0x0B,0xBF,0x58,0x02,0xCB,0xA8,0x01,0xCD
.org 0x65CB
    .byte 0x43,0x06,0xCD,0x85,0x00,0xD0,0xDC,0x01,0xD1,0x5C,0x08,0xD3,0x94,0x05,0xE7,0x21,0x03,0xF0,0xF8,0x04
.org 0x65DF
    LDS16 RP0,[SP+10] ; video.asm:8      LDS16 RP0,[SP+10]
.org 0x65E2
    LDS16 RP1,[SP+8] ; video.asm:9      LDS16 RP1,[SP+8]
.org 0x65E5
    LDS16 RP2,[SP+4] ; video.asm:10      LDS16 RP2,[SP+4]
.org 0x65E8
    ADD16 RP2,RP0 ; video.asm:11      ADD16 RP2,RP0
.org 0x65EA
    PUSH16 RP3 ; video.asm:12      PUSH16 RP3
.org 0x65EC
    PUSH16 RP2 ; video.asm:13      PUSH16 RP2
.org 0x65EE
    LDS16 RP3,[SP+6] ; video.asm:14      LDS16 RP3,[SP+6]
.org 0x65F1
    TEST R6,R6 ; video.asm:15      TEST R6,R6
.org 0x65F3
    BEQ +40 ; video.asm:16      BEQ video_compare
.org 0x65F5
    LDS16 RP3,[SP+10] ; video.asm:18      LDS16 RP3,[SP+10]
.org 0x65F8
    ST [0xF104],R6 ; video.asm:19      ST [0xF104],R6
.org 0x65FC
    ST [0xF105],R7 ; video.asm:20      ST [0xF105],R7
.org 0x6600
    LDS16 RP2,[SP+0] ; video.asm:21      LDS16 RP2,[SP+0]
.org 0x6603
    LDX16 RP3,[RP0] ; video.asm:23      LDX16 RP3,[RP0]
.org 0x6605
    STX16 [RP1],RP3 ; video.asm:24      STX16 [RP1],RP3
.org 0x6607
    ST [0xF106],R6 ; video.asm:25      ST [0xF106],R6
.org 0x660B
    ST [0xF106],R7 ; video.asm:26      ST [0xF106],R7
.org 0x660F
    INC16 RP0 ; video.asm:27      INC16 RP0
.org 0x6611
    INC16 RP0 ; video.asm:28      INC16 RP0
.org 0x6613
    INC16 RP1 ; video.asm:29      INC16 RP1
.org 0x6615
    INC16 RP1 ; video.asm:30      INC16 RP1
.org 0x6617
    CMP16 RP0,RP2 ; video.asm:31      CMP16 RP0,RP2
.org 0x6619
    BNE -24 ; video.asm:32      BNE video_force
.org 0x661B
    JR +82 ; video.asm:33      JR video_done
.org 0x661D
    LDX16 RP2,[RP0] ; video.asm:35      LDX16 RP2,[RP0]
.org 0x661F
    LDX16 RP3,[RP1] ; video.asm:36      LDX16 RP3,[RP1]
.org 0x6621
    CMP16 RP2,RP3 ; video.asm:37      CMP16 RP2,RP3
.org 0x6623
    BNE +17 ; video.asm:38      BNE video_seek
.org 0x6625
    INC16 RP0 ; video.asm:40      INC16 RP0
.org 0x6627
    INC16 RP0 ; video.asm:41      INC16 RP0
.org 0x6629
    INC16 RP1 ; video.asm:42      INC16 RP1
.org 0x662B
    INC16 RP1 ; video.asm:43      INC16 RP1
.org 0x662D
    LDS16 RP2,[SP+0] ; video.asm:44      LDS16 RP2,[SP+0]
.org 0x6630
    CMP16 RP0,RP2 ; video.asm:45      CMP16 RP0,RP2
.org 0x6632
    BNE -23 ; video.asm:46      BNE video_compare
.org 0x6634
    JR +57 ; video.asm:47      JR video_done
.org 0x6636
    MOV16 RP3,RP0 ; video.asm:50      MOV16 RP3,RP0
.org 0x6638
    LDS16 RP2,[SP+14] ; video.asm:51      LDS16 RP2,[SP+14]
.org 0x663B
    SUB16 RP3,RP2 ; video.asm:52      SUB16 RP3,RP2
.org 0x663D
    LDS16 RP2,[SP+10] ; video.asm:53      LDS16 RP2,[SP+10]
.org 0x6640
    ADD16 RP3,RP2 ; video.asm:54      ADD16 RP3,RP2
.org 0x6642
    ST [0xF104],R6 ; video.asm:55      ST [0xF104],R6
.org 0x6646
    ST [0xF105],R7 ; video.asm:56      ST [0xF105],R7
.org 0x664A
    LDX16 RP3,[RP0] ; video.asm:58      LDX16 RP3,[RP0]
.org 0x664C
    STX16 [RP1],RP3 ; video.asm:59      STX16 [RP1],RP3
.org 0x664E
    ST [0xF106],R6 ; video.asm:60      ST [0xF106],R6
.org 0x6652
    ST [0xF106],R7 ; video.asm:61      ST [0xF106],R7
.org 0x6656
    INC16 RP0 ; video.asm:62      INC16 RP0
.org 0x6658
    INC16 RP0 ; video.asm:63      INC16 RP0
.org 0x665A
    INC16 RP1 ; video.asm:64      INC16 RP1
.org 0x665C
    INC16 RP1 ; video.asm:65      INC16 RP1
.org 0x665E
    LDS16 RP2,[SP+0] ; video.asm:66      LDS16 RP2,[SP+0]
.org 0x6661
    CMP16 RP0,RP2 ; video.asm:67      CMP16 RP0,RP2
.org 0x6663
    BEQ +10 ; video.asm:68      BEQ video_done
.org 0x6665
    LDX16 RP2,[RP0] ; video.asm:69      LDX16 RP2,[RP0]
.org 0x6667
    LDX16 RP3,[RP1] ; video.asm:70      LDX16 RP3,[RP1]
.org 0x6669
    CMP16 RP2,RP3 ; video.asm:71      CMP16 RP2,RP3
.org 0x666B
    BNE -35 ; video.asm:72      BNE video_write
.org 0x666D
    JR -74 ; video.asm:73      JR video_skip
.org 0x666F
    ADJSP +2 ; video.asm:75      ADJSP 2
.org 0x6671
    POP16 RP3 ; video.asm:76      POP16 RP3
.org 0x6673
    RET ; video.asm:77      RET
.org 0x6674
    RET ; ahn8_hal.c:7      RET
.org 0x6675
    LDI16 RP1,0x0008 ; ahn8_hal.c:11      LDI16 RP1,8
.org 0x6679
    SUB16 RP3,RP1 ; ahn8_hal.c:12      SUB16 RP3,RP1
.org 0x667B
    LDI16 RP1,0xA000 ; ahn8_hal.c:13      LDI16 RP1,0xA000
.org 0x667F
    CMP16 RP3,RP1 ; ahn8_hal.c:14      CMP16 RP3,RP1
.org 0x6681
    BHS +3 ; ahn8_hal.c:15      BHS +3
.org 0x6683
    JMP 0x66FD ; ahn8_hal.c:16      JMP __frame_fault
.org 0x6686
    CALL 0x0F9D ; ahn8_hal.c:19      CALL c_61686E385F6D696C6C6973
.org 0x6689
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:20      STXI16 [RP3+0],RP0
.org 0x668C
    JR +22 ; ahn8_hal.c:23      JR L_9
.org 0x668E
    CALL 0x0F9D ; ahn8_hal.c:26      CALL c_61686E385F6D696C6C6973
.org 0x6691
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:27      LDXI16 RP1,[RP3+0]
.org 0x6694
    SUB16 RP0,RP1 ; ahn8_hal.c:28      SUB16 RP0,RP1
.org 0x6696
    LDI16 RP1,0x0064 ; ahn8_hal.c:29      LDI16 RP1,0x0064
.org 0x669A
    CMP16 RP0,RP1 ; ahn8_hal.c:30      CMP16 RP0,RP1
.org 0x669C
    BLO +6 ; ahn8_hal.c:31      BLO L_10
.org 0x669E
    LDI16 RP0,0x0080 ; ahn8_hal.c:33      LDI16 RP0,0x0080
.org 0x66A2
    JR +82 ; ahn8_hal.c:34      JR L_1
.org 0x66A4
    LDI16 RP0,0xF101 ; ahn8_hal.c:39      LDI16 RP0,0xF101
.org 0x66A8
    LDX R0,[RP0] ; ahn8_hal.c:40      LDX R0,[RP0]
.org 0x66AA
    LDI R1,0x00 ; ahn8_hal.c:41      LDI R1,0
.org 0x66AD
    ANDI R0,0x01 ; ahn8_hal.c:42      ANDI R0,1
.org 0x66B0
    LDI R1,0x00 ; ahn8_hal.c:43      LDI R1,0
.org 0x66B3
    OR R0,R1 ; ahn8_hal.c:44      OR R0,R1
.org 0x66B5
    BNE -41 ; ahn8_hal.c:45      BNE L_6
.org 0x66B7
    JR +22 ; ahn8_hal.c:50      JR L_16
.org 0x66B9
    CALL 0x0F9D ; ahn8_hal.c:53      CALL c_61686E385F6D696C6C6973
.org 0x66BC
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:54      LDXI16 RP1,[RP3+0]
.org 0x66BF
    SUB16 RP0,RP1 ; ahn8_hal.c:55      SUB16 RP0,RP1
.org 0x66C1
    LDI16 RP1,0x0064 ; ahn8_hal.c:56      LDI16 RP1,0x0064
.org 0x66C5
    CMP16 RP0,RP1 ; ahn8_hal.c:57      CMP16 RP0,RP1
.org 0x66C7
    BLO +6 ; ahn8_hal.c:58      BLO L_17
.org 0x66C9
    LDI16 RP0,0x0080 ; ahn8_hal.c:60      LDI16 RP0,0x0080
.org 0x66CD
    JR +39 ; ahn8_hal.c:61      JR L_1
.org 0x66CF
    LDI16 RP0,0xF101 ; ahn8_hal.c:66      LDI16 RP0,0xF101
.org 0x66D3
    LDX R0,[RP0] ; ahn8_hal.c:67      LDX R0,[RP0]
.org 0x66D5
    LDI R1,0x00 ; ahn8_hal.c:68      LDI R1,0
.org 0x66D8
    ANDI R0,0x01 ; ahn8_hal.c:69      ANDI R0,1
.org 0x66DB
    LDI R1,0x00 ; ahn8_hal.c:70      LDI R1,0
.org 0x66DE
    OR R0,R1 ; ahn8_hal.c:71      OR R0,R1
.org 0x66E0
    LDI16 RP0,0x0000 ; ahn8_hal.c:72      LDI16 RP0,0
.org 0x66E4
    BNE +2 ; ahn8_hal.c:73      BNE +2
.org 0x66E6
    INC16 RP0 ; ahn8_hal.c:74      INC16 RP0
.org 0x66E8
    OR R0,R1 ; ahn8_hal.c:75      OR R0,R1
.org 0x66EA
    BNE -51 ; ahn8_hal.c:76      BNE L_13
.org 0x66EC
    LDI16 RP0,0x0000 ; ahn8_hal.c:81      LDI16 RP0,0x0000
.org 0x66F0
    JR +4 ; ahn8_hal.c:82      JR L_1
.org 0x66F2
    LDI16 RP0,0x0000 ; ahn8_hal.c:84      LDI16 RP0,0
.org 0x66F6
    LDI16 RP1,0x0008 ; ahn8_hal.c:86      LDI16 RP1,8
.org 0x66FA
    ADD16 RP3,RP1 ; ahn8_hal.c:87      ADD16 RP3,RP1
.org 0x66FC
    RET ; ahn8_hal.c:88      RET
.org 0x66FD
    HALT ; ahn8_hal.c:90      HALT
.org 0x66FE
    JR -3 ; ahn8_hal.c:91      JR __frame_fault
