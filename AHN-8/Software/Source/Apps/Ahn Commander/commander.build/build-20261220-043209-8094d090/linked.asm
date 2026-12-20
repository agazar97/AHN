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
    LDI16 RP2,0x0B26 ; LDI16 RP2,2854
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
    CALL 0x1C4B ; CALL 7243
.org 0x1063
    CALL 0x4440 ; CALL 17472
.org 0x1066
    CALL 0x4844 ; CALL 18500
.org 0x1069
    CALL 0x5285 ; CALL 21125
.org 0x106C
    CALL 0x52DB ; CALL 21211
.org 0x106F
    CALL 0x6EFF ; CALL 28415
.org 0x1072
    CALL 0x734F ; CALL 29519
.org 0x1075
    CALL 0x74CB ; CALL 29899
.org 0x1078
    CALL 0x7997 ; CALL 31127
.org 0x107B
    CALL 0x6151 ; CALL 24913
.org 0x107E
    JMP 0x0208 ; JMP 0x0208
.org 0x1081
    LDI16 RP1,0x0006 ; dialog.c:13      LDI16 RP1,6
.org 0x1085
    SUB16 RP3,RP1 ; dialog.c:14      SUB16 RP3,RP1
.org 0x1087
    LDI16 RP1,0xA000 ; dialog.c:15      LDI16 RP1,0xA000
.org 0x108B
    CMP16 RP3,RP1 ; dialog.c:16      CMP16 RP3,RP1
.org 0x108D
    BHS +3 ; dialog.c:17      BHS +3
.org 0x108F
    JMP 0x1AA9 ; dialog.c:18      JMP __frame_fault
.org 0x1092
    LDI16 RP1,0x0006 ; dialog.c:19      LDI16 RP1,6
.org 0x1096
    ADD16 RP3,RP1 ; dialog.c:20      ADD16 RP3,RP1
.org 0x1098
    RET ; dialog.c:21      RET
.org 0x1099
    LDI16 RP1,0x0018 ; dialog.c:25      LDI16 RP1,24
.org 0x109D
    SUB16 RP3,RP1 ; dialog.c:26      SUB16 RP3,RP1
.org 0x109F
    LDI16 RP1,0xA000 ; dialog.c:27      LDI16 RP1,0xA000
.org 0x10A3
    CMP16 RP3,RP1 ; dialog.c:28      CMP16 RP3,RP1
.org 0x10A5
    BHS +3 ; dialog.c:29      BHS +3
.org 0x10A7
    JMP 0x1AA9 ; dialog.c:30      JMP __frame_fault
.org 0x10AA
    LDS16 RP0,[SP+4] ; dialog.c:31      LDS16 RP0,[SP+4]
.org 0x10AD
    STXI [RP3+0],R0 ; dialog.c:32      STXI [RP3+0],R0
.org 0x10B0
    LDS16 RP0,[SP+2] ; dialog.c:33      LDS16 RP0,[SP+2]
.org 0x10B3
    STXI16 [RP3+1],RP0 ; dialog.c:34      STXI16 [RP3+1],RP0
.org 0x10B6
    LDI16 RP0,0x0000 ; dialog.c:38      LDI16 RP0,0x0000
.org 0x10BA
    LDI R1,0x00 ; dialog.c:39      LDI R1,0
.org 0x10BD
    STXI [RP3+16],R0 ; dialog.c:40      STXI [RP3+16],R0
.org 0x10C0
    LDI16 RP0,0x0000 ; dialog.c:49      LDI16 RP0,0x0000
.org 0x10C4
    LDI R1,0x00 ; dialog.c:50      LDI R1,0
.org 0x10C7
    STXI [RP3+17],R0 ; dialog.c:51      STXI [RP3+17],R0
.org 0x10CA
    LDXI R0,[RP3+17] ; dialog.c:53      LDXI R0,[RP3+17]
.org 0x10CD
    LDI R1,0x00 ; dialog.c:54      LDI R1,0
.org 0x10D0
    LDI16 RP1,0x000B ; dialog.c:55      LDI16 RP1,0x000B
.org 0x10D4
    CMP16 RP0,RP1 ; dialog.c:56      CMP16 RP0,RP1
.org 0x10D6
    BGE +40 ; dialog.c:57      BGE L_15
.org 0x10D8
    LDXI16 RP0,[RP3+1] ; dialog.c:59      LDXI16 RP0,[RP3+1]
.org 0x10DB
    LDXI R2,[RP3+17] ; dialog.c:60      LDXI R2,[RP3+17]
.org 0x10DE
    LDI R3,0x00 ; dialog.c:61      LDI R3,0
.org 0x10E1
    ADD16 RP0,RP1 ; dialog.c:62      ADD16 RP0,RP1
.org 0x10E3
    PUSH16 RP0 ; dialog.c:63      PUSH16 RP0
.org 0x10E5
    LDI16 RP0,0x0020 ; dialog.c:64      LDI16 RP0,0x0020
.org 0x10E9
    LDI R1,0x00 ; dialog.c:65      LDI R1,0
.org 0x10EC
    POP16 RP1 ; dialog.c:66      POP16 RP1
.org 0x10EE
    STX [RP1],R0 ; dialog.c:67      STX [RP1],R0
.org 0x10F0
    LDXI R0,[RP3+17] ; dialog.c:69      LDXI R0,[RP3+17]
.org 0x10F3
    LDI R1,0x00 ; dialog.c:70      LDI R1,0
.org 0x10F6
    INC16 RP0 ; dialog.c:71      INC16 RP0
.org 0x10F8
    LDI R1,0x00 ; dialog.c:72      LDI R1,0
.org 0x10FB
    STXI [RP3+17],R0 ; dialog.c:73      STXI [RP3+17],R0
.org 0x10FE
    JR -54 ; dialog.c:74      JR L_13
.org 0x1100
    LDI16 RP0,0x0003 ; dialog.c:78      LDI16 RP0,3
.org 0x1104
    ADD16 RP0,RP3 ; dialog.c:79      ADD16 RP0,RP3
.org 0x1106
    PUSH16 RP0 ; dialog.c:80      PUSH16 RP0
.org 0x1108
    LDI16 RP0,0x0000 ; dialog.c:81      LDI16 RP0,0x0000
.org 0x110C
    LDI R1,0x00 ; dialog.c:82      LDI R1,0
.org 0x110F
    POP16 RP1 ; dialog.c:83      POP16 RP1
.org 0x1111
    STX [RP1],R0 ; dialog.c:84      STX [RP1],R0
.org 0x1113
    LDXI R0,[RP3+0] ; dialog.c:86      LDXI R0,[RP3+0]
.org 0x1116
    LDI R1,0x00 ; dialog.c:87      LDI R1,0
.org 0x1119
    LDI16 RP1,0x0001 ; dialog.c:88      LDI16 RP1,0x0001
.org 0x111D
    CMP16 RP0,RP1 ; dialog.c:89      CMP16 RP0,RP1
.org 0x111F
    BNE +58 ; dialog.c:90      BNE L_16
.org 0x1121
    LDI16 RP0,0x886E ; dialog.c:92      LDI16 RP0,c_73656C6563746564
.org 0x1125
    PUSH16 RP0 ; dialog.c:93      PUSH16 RP0
.org 0x1127
    LDI16 RP0,0x0003 ; dialog.c:94      LDI16 RP0,3
.org 0x112B
    ADD16 RP0,RP3 ; dialog.c:95      ADD16 RP0,RP3
.org 0x112D
    PUSH16 RP0 ; dialog.c:96      PUSH16 RP0
.org 0x112F
    CALL 0x7190 ; dialog.c:97      CALL c_646973706C61795F6E616D65
.org 0x1132
    ADJSP +4 ; dialog.c:98      ADJSP +4
.org 0x1134
    LDI16 RP0,0x0003 ; dialog.c:100      LDI16 RP0,3
.org 0x1138
    ADD16 RP0,RP3 ; dialog.c:101      ADD16 RP0,RP3
.org 0x113A
    LDXI R2,[RP3+16] ; dialog.c:102      LDXI R2,[RP3+16]
.org 0x113D
    LDI R3,0x00 ; dialog.c:103      LDI R3,0
.org 0x1140
    ADD16 RP0,RP1 ; dialog.c:104      ADD16 RP0,RP1
.org 0x1142
    LDX R0,[RP0] ; dialog.c:105      LDX R0,[RP0]
.org 0x1144
    LDI R1,0x00 ; dialog.c:106      LDI R1,0
.org 0x1147
    OR R0,R1 ; dialog.c:107      OR R0,R1
.org 0x1149
    BEQ +16 ; dialog.c:108      BEQ L_22
.org 0x114B
    LDXI R0,[RP3+16] ; dialog.c:110      LDXI R0,[RP3+16]
.org 0x114E
    LDI R1,0x00 ; dialog.c:111      LDI R1,0
.org 0x1151
    INC16 RP0 ; dialog.c:112      INC16 RP0
.org 0x1153
    LDI R1,0x00 ; dialog.c:113      LDI R1,0
.org 0x1156
    STXI [RP3+16],R0 ; dialog.c:114      STXI [RP3+16],R0
.org 0x1159
    JR -39 ; dialog.c:116      JR L_20
.org 0x115B
    LDI16 RP0,0x0003 ; dialog.c:122      LDI16 RP0,0x0003
.org 0x115F
    PUSH16 RP0 ; dialog.c:123      PUSH16 RP0
.org 0x1161
    LDI16 RP0,0x000A ; dialog.c:124      LDI16 RP0,0x000A
.org 0x1165
    PUSH16 RP0 ; dialog.c:125      PUSH16 RP0
.org 0x1167
    LDI16 RP0,0x0001 ; dialog.c:126      LDI16 RP0,0x0001
.org 0x116B
    PUSH16 RP0 ; dialog.c:127      PUSH16 RP0
.org 0x116D
    LDI16 RP0,0x1AAC ; dialog.c:128      LDI16 RP0,str_0
.org 0x1171
    PUSH16 RP0 ; dialog.c:129      PUSH16 RP0
.org 0x1173
    CALL 0x0F94 ; dialog.c:130      CALL c_61686E385F746578745F7772697465
.org 0x1176
    ADJSP +8 ; dialog.c:131      ADJSP +8
.org 0x1178
    LDI16 RP0,0x0003 ; dialog.c:133      LDI16 RP0,0x0003
.org 0x117C
    PUSH16 RP0 ; dialog.c:134      PUSH16 RP0
.org 0x117E
    LDI16 RP0,0x000B ; dialog.c:135      LDI16 RP0,0x000B
.org 0x1182
    PUSH16 RP0 ; dialog.c:136      PUSH16 RP0
.org 0x1184
    LDI16 RP0,0x0001 ; dialog.c:137      LDI16 RP0,0x0001
.org 0x1188
    PUSH16 RP0 ; dialog.c:138      PUSH16 RP0
.org 0x118A
    LDXI R0,[RP3+0] ; dialog.c:139      LDXI R0,[RP3+0]
.org 0x118D
    LDI R1,0x00 ; dialog.c:140      LDI R1,0
.org 0x1190
    LDI16 RP1,0x0001 ; dialog.c:141      LDI16 RP1,0x0001
.org 0x1194
    CMP16 RP0,RP1 ; dialog.c:142      CMP16 RP0,RP1
.org 0x1196
    BNE +6 ; dialog.c:143      BNE L_23
.org 0x1198
    LDI16 RP0,0x1ACF ; dialog.c:145      LDI16 RP0,str_1
.org 0x119C
    JR +24 ; dialog.c:146      JR L_24
.org 0x119E
    LDXI R0,[RP3+0] ; dialog.c:148      LDXI R0,[RP3+0]
.org 0x11A1
    LDI R1,0x00 ; dialog.c:149      LDI R1,0
.org 0x11A4
    LDI16 RP1,0x0002 ; dialog.c:150      LDI16 RP1,0x0002
.org 0x11A8
    CMP16 RP0,RP1 ; dialog.c:151      CMP16 RP0,RP1
.org 0x11AA
    BNE +6 ; dialog.c:152      BNE L_25
.org 0x11AC
    LDI16 RP0,0x1AF2 ; dialog.c:154      LDI16 RP0,str_2
.org 0x11B0
    JR +4 ; dialog.c:155      JR L_26
.org 0x11B2
    LDI16 RP0,0x1B16 ; dialog.c:157      LDI16 RP0,str_3
.org 0x11B6
    PUSH16 RP0 ; dialog.c:160      PUSH16 RP0
.org 0x11B8
    CALL 0x0F94 ; dialog.c:161      CALL c_61686E385F746578745F7772697465
.org 0x11BB
    ADJSP +8 ; dialog.c:162      ADJSP +8
.org 0x11BD
    LDI16 RP0,0x0003 ; dialog.c:164      LDI16 RP0,0x0003
.org 0x11C1
    PUSH16 RP0 ; dialog.c:165      PUSH16 RP0
.org 0x11C3
    LDI16 RP0,0x000C ; dialog.c:166      LDI16 RP0,0x000C
.org 0x11C7
    PUSH16 RP0 ; dialog.c:167      PUSH16 RP0
.org 0x11C9
    LDI16 RP0,0x0001 ; dialog.c:168      LDI16 RP0,0x0001
.org 0x11CD
    PUSH16 RP0 ; dialog.c:169      PUSH16 RP0
.org 0x11CF
    LDI16 RP0,0x1B39 ; dialog.c:170      LDI16 RP0,str_4
.org 0x11D3
    PUSH16 RP0 ; dialog.c:171      PUSH16 RP0
.org 0x11D5
    CALL 0x0F94 ; dialog.c:172      CALL c_61686E385F746578745F7772697465
.org 0x11D8
    ADJSP +8 ; dialog.c:173      ADJSP +8
.org 0x11DA
    LDI16 RP0,0x0001 ; dialog.c:176      LDI16 RP0,0x0001
.org 0x11DE
    OR R0,R1 ; dialog.c:177      OR R0,R1
.org 0x11E0
    BNE +3 ; dialog.c:178      BNE +3
.org 0x11E2
    JMP 0x1563 ; dialog.c:179      JMP L_30
.org 0x11E5
    LDI16 RP0,0x0006 ; dialog.c:181      LDI16 RP0,0x0006
.org 0x11E9
    PUSH16 RP0 ; dialog.c:182      PUSH16 RP0
.org 0x11EB
    LDI16 RP0,0x000D ; dialog.c:183      LDI16 RP0,0x000D
.org 0x11EF
    PUSH16 RP0 ; dialog.c:184      PUSH16 RP0
.org 0x11F1
    LDI16 RP0,0x0000 ; dialog.c:185      LDI16 RP0,0x0000
.org 0x11F5
    PUSH16 RP0 ; dialog.c:186      PUSH16 RP0
.org 0x11F7
    LDI16 RP0,0x1B5C ; dialog.c:187      LDI16 RP0,str_5
.org 0x11FB
    PUSH16 RP0 ; dialog.c:188      PUSH16 RP0
.org 0x11FD
    CALL 0x0F94 ; dialog.c:189      CALL c_61686E385F746578745F7772697465
.org 0x1200
    ADJSP +8 ; dialog.c:190      ADJSP +8
.org 0x1202
    LDI16 RP0,0x0006 ; dialog.c:191      LDI16 RP0,0x0006
.org 0x1206
    PUSH16 RP0 ; dialog.c:192      PUSH16 RP0
.org 0x1208
    LDI16 RP0,0x000D ; dialog.c:193      LDI16 RP0,0x000D
.org 0x120C
    PUSH16 RP0 ; dialog.c:194      PUSH16 RP0
.org 0x120E
    LDI16 RP0,0x0000 ; dialog.c:195      LDI16 RP0,0x0000
.org 0x1212
    PUSH16 RP0 ; dialog.c:196      PUSH16 RP0
.org 0x1214
    LDI16 RP0,0x0003 ; dialog.c:197      LDI16 RP0,3
.org 0x1218
    ADD16 RP0,RP3 ; dialog.c:198      ADD16 RP0,RP3
.org 0x121A
    PUSH16 RP0 ; dialog.c:199      PUSH16 RP0
.org 0x121C
    CALL 0x0F94 ; dialog.c:200      CALL c_61686E385F746578745F7772697465
.org 0x121F
    ADJSP +8 ; dialog.c:201      ADJSP +8
.org 0x1221
    CALL 0x56DC ; dialog.c:203      CALL c_6B65795F77616974
.org 0x1224
    STXI16 [RP3+22],RP0 ; dialog.c:204      STXI16 [RP3+22],RP0
.org 0x1227
    LDXI16 RP0,[RP3+22] ; dialog.c:205      LDXI16 RP0,[RP3+22]
.org 0x122A
    LDI16 RP1,0x0076 ; dialog.c:206      LDI16 RP1,0x0076
.org 0x122E
    CMP16 RP0,RP1 ; dialog.c:207      CMP16 RP0,RP1
.org 0x1230
    BNE +10 ; dialog.c:208      BNE L_32
.org 0x1232
    LDI16 RP0,0x0000 ; dialog.c:210      LDI16 RP0,0x0000
.org 0x1236
    LDI R1,0x00 ; dialog.c:211      LDI R1,0
.org 0x1239
    JMP 0x1605 ; dialog.c:212      JMP L_1
.org 0x123C
    LDXI16 RP0,[RP3+22] ; dialog.c:215      LDXI16 RP0,[RP3+22]
.org 0x123F
    LDI16 RP1,0x0066 ; dialog.c:216      LDI16 RP1,0x0066
.org 0x1243
    CMP16 RP0,RP1 ; dialog.c:217      CMP16 RP0,RP1
.org 0x1245
    BNE +18 ; dialog.c:218      BNE L_36
.org 0x1247
    LDXI R0,[RP3+16] ; dialog.c:220      LDXI R0,[RP3+16]
.org 0x124A
    LDI R1,0x00 ; dialog.c:221      LDI R1,0
.org 0x124D
    OR R0,R1 ; dialog.c:222      OR R0,R1
.org 0x124F
    LDI16 RP0,0x0000 ; dialog.c:223      LDI16 RP0,0
.org 0x1253
    BEQ +2 ; dialog.c:224      BEQ +2
.org 0x1255
    INC16 RP0 ; dialog.c:225      INC16 RP0
.org 0x1257
    JR +4 ; dialog.c:226      JR L_37
.org 0x1259
    LDI16 RP0,0x0000 ; dialog.c:228      LDI16 RP0,0
.org 0x125D
    OR R0,R1 ; dialog.c:230      OR R0,R1
.org 0x125F
    BEQ +44 ; dialog.c:231      BEQ L_34
.org 0x1261
    LDI16 RP0,0x0003 ; dialog.c:233      LDI16 RP0,3
.org 0x1265
    ADD16 RP0,RP3 ; dialog.c:234      ADD16 RP0,RP3
.org 0x1267
    PUSH16 RP0 ; dialog.c:235      PUSH16 RP0
.org 0x1269
    LDXI R0,[RP3+16] ; dialog.c:236      LDXI R0,[RP3+16]
.org 0x126C
    LDI R1,0x00 ; dialog.c:237      LDI R1,0
.org 0x126F
    DEC16 RP0 ; dialog.c:238      DEC16 RP0
.org 0x1271
    LDI R1,0x00 ; dialog.c:239      LDI R1,0
.org 0x1274
    STXI [RP3+16],R0 ; dialog.c:240      STXI [RP3+16],R0
.org 0x1277
    MOV16 RP1,RP0 ; dialog.c:241      MOV16 RP1,RP0
.org 0x1279
    POP16 RP0 ; dialog.c:242      POP16 RP0
.org 0x127B
    ADD16 RP0,RP1 ; dialog.c:243      ADD16 RP0,RP1
.org 0x127D
    PUSH16 RP0 ; dialog.c:244      PUSH16 RP0
.org 0x127F
    LDI16 RP0,0x0000 ; dialog.c:245      LDI16 RP0,0x0000
.org 0x1283
    LDI R1,0x00 ; dialog.c:246      LDI R1,0
.org 0x1286
    POP16 RP1 ; dialog.c:247      POP16 RP1
.org 0x1288
    STX [RP1],R0 ; dialog.c:248      STX [RP1],R0
.org 0x128A
    JMP 0x1560 ; dialog.c:249      JMP L_29
.org 0x128D
    LDI16 RP0,0x0000 ; dialog.c:253      LDI16 RP0,0x0000
.org 0x1291
    LDI R1,0x00 ; dialog.c:254      LDI R1,0
.org 0x1294
    STXI [RP3+19],R0 ; dialog.c:255      STXI [RP3+19],R0
.org 0x1297
    LDI16 RP0,0x0000 ; dialog.c:256      LDI16 RP0,0x0000
.org 0x129B
    LDI R1,0x00 ; dialog.c:257      LDI R1,0
.org 0x129E
    STXI [RP3+20],R0 ; dialog.c:258      STXI [RP3+20],R0
.org 0x12A1
    LDI16 RP0,0x0000 ; dialog.c:260      LDI16 RP0,0x0000
.org 0x12A5
    LDI R1,0x00 ; dialog.c:261      LDI R1,0
.org 0x12A8
    STXI [RP3+17],R0 ; dialog.c:262      STXI [RP3+17],R0
.org 0x12AB
    LDXI R0,[RP3+17] ; dialog.c:264      LDXI R0,[RP3+17]
.org 0x12AE
    LDI R1,0x00 ; dialog.c:265      LDI R1,0
.org 0x12B1
    LDXI R2,[RP3+16] ; dialog.c:266      LDXI R2,[RP3+16]
.org 0x12B4
    LDI R3,0x00 ; dialog.c:267      LDI R3,0
.org 0x12B7
    CMP16 RP0,RP1 ; dialog.c:268      CMP16 RP0,RP1
.org 0x12B9
    BGE +69 ; dialog.c:269      BGE L_42
.org 0x12BB
    LDI16 RP0,0x0003 ; dialog.c:271      LDI16 RP0,3
.org 0x12BF
    ADD16 RP0,RP3 ; dialog.c:272      ADD16 RP0,RP3
.org 0x12C1
    LDXI R2,[RP3+17] ; dialog.c:273      LDXI R2,[RP3+17]
.org 0x12C4
    LDI R3,0x00 ; dialog.c:274      LDI R3,0
.org 0x12C7
    ADD16 RP0,RP1 ; dialog.c:275      ADD16 RP0,RP1
.org 0x12C9
    LDX R0,[RP0] ; dialog.c:276      LDX R0,[RP0]
.org 0x12CB
    LDI R1,0x00 ; dialog.c:277      LDI R1,0
.org 0x12CE
    LDI16 RP1,0x002E ; dialog.c:278      LDI16 RP1,0x002E
.org 0x12D2
    CMP16 RP0,RP1 ; dialog.c:279      CMP16 RP0,RP1
.org 0x12D4
    BNE +12 ; dialog.c:280      BNE L_44
.org 0x12D6
    LDI16 RP0,0x0001 ; dialog.c:282      LDI16 RP0,0x0001
.org 0x12DA
    LDI R1,0x00 ; dialog.c:283      LDI R1,0
.org 0x12DD
    STXI [RP3+20],R0 ; dialog.c:284      STXI [RP3+20],R0
.org 0x12E0
    JR +30 ; dialog.c:285      JR L_42
.org 0x12E2
    LDXI R0,[RP3+19] ; dialog.c:288      LDXI R0,[RP3+19]
.org 0x12E5
    LDI R1,0x00 ; dialog.c:289      LDI R1,0
.org 0x12E8
    INC16 RP0 ; dialog.c:290      INC16 RP0
.org 0x12EA
    LDI R1,0x00 ; dialog.c:291      LDI R1,0
.org 0x12ED
    STXI [RP3+19],R0 ; dialog.c:292      STXI [RP3+19],R0
.org 0x12F0
    LDXI R0,[RP3+17] ; dialog.c:295      LDXI R0,[RP3+17]
.org 0x12F3
    LDI R1,0x00 ; dialog.c:296      LDI R1,0
.org 0x12F6
    INC16 RP0 ; dialog.c:297      INC16 RP0
.org 0x12F8
    LDI R1,0x00 ; dialog.c:298      LDI R1,0
.org 0x12FB
    STXI [RP3+17],R0 ; dialog.c:299      STXI [RP3+17],R0
.org 0x12FE
    JR -85 ; dialog.c:300      JR L_40
.org 0x1300
    LDXI16 RP0,[RP3+22] ; dialog.c:304      LDXI16 RP0,[RP3+22]
.org 0x1303
    LDI16 RP1,0x005A ; dialog.c:305      LDI16 RP1,0x005A
.org 0x1307
    CMP16 RP0,RP1 ; dialog.c:306      CMP16 RP0,RP1
.org 0x1309
    BNE +18 ; dialog.c:307      BNE L_51
.org 0x130B
    LDXI R0,[RP3+19] ; dialog.c:309      LDXI R0,[RP3+19]
.org 0x130E
    LDI R1,0x00 ; dialog.c:310      LDI R1,0
.org 0x1311
    OR R0,R1 ; dialog.c:311      OR R0,R1
.org 0x1313
    LDI16 RP0,0x0000 ; dialog.c:312      LDI16 RP0,0
.org 0x1317
    BEQ +2 ; dialog.c:313      BEQ +2
.org 0x1319
    INC16 RP0 ; dialog.c:314      INC16 RP0
.org 0x131B
    JR +4 ; dialog.c:315      JR L_52
.org 0x131D
    LDI16 RP0,0x0000 ; dialog.c:317      LDI16 RP0,0
.org 0x1321
    OR R0,R1 ; dialog.c:319      OR R0,R1
.org 0x1323
    BEQ +80 ; dialog.c:320      BEQ L_49
.org 0x1325
    LDXI R0,[RP3+20] ; dialog.c:322      LDXI R0,[RP3+20]
.org 0x1328
    LDI R1,0x00 ; dialog.c:323      LDI R1,0
.org 0x132B
    OR R0,R1 ; dialog.c:324      OR R0,R1
.org 0x132D
    LDI16 RP0,0x0000 ; dialog.c:325      LDI16 RP0,0
.org 0x1331
    BNE +2 ; dialog.c:326      BNE +2
.org 0x1333
    INC16 RP0 ; dialog.c:327      INC16 RP0
.org 0x1335
    OR R0,R1 ; dialog.c:328      OR R0,R1
.org 0x1337
    BNE +44 ; dialog.c:329      BNE L_53
.org 0x1339
    LDXI R0,[RP3+16] ; dialog.c:331      LDXI R0,[RP3+16]
.org 0x133C
    LDI R1,0x00 ; dialog.c:332      LDI R1,0
.org 0x133F
    PUSH16 RP0 ; dialog.c:333      PUSH16 RP0
.org 0x1341
    LDXI R0,[RP3+19] ; dialog.c:334      LDXI R0,[RP3+19]
.org 0x1344
    LDI R1,0x00 ; dialog.c:335      LDI R1,0
.org 0x1347
    INC16 RP0 ; dialog.c:336      INC16 RP0
.org 0x1349
    MOV16 RP1,RP0 ; dialog.c:337      MOV16 RP1,RP0
.org 0x134B
    POP16 RP0 ; dialog.c:338      POP16 RP0
.org 0x134D
    CMP16 RP0,RP1 ; dialog.c:339      CMP16 RP0,RP1
.org 0x134F
    LDI16 RP0,0x0001 ; dialog.c:340      LDI16 RP0,1
.org 0x1353
    BGT +4 ; dialog.c:341      BGT +4
.org 0x1355
    LDI16 RP0,0x0000 ; dialog.c:342      LDI16 RP0,0
.org 0x1359
    OR R0,R1 ; dialog.c:343      OR R0,R1
.org 0x135B
    LDI16 RP0,0x0000 ; dialog.c:344      LDI16 RP0,0
.org 0x135F
    BEQ +2 ; dialog.c:345      BEQ +2
.org 0x1361
    INC16 RP0 ; dialog.c:346      INC16 RP0
.org 0x1363
    JR +4 ; dialog.c:347      JR L_54
.org 0x1365
    LDI16 RP0,0x0001 ; dialog.c:349      LDI16 RP0,1
.org 0x1369
    OR R0,R1 ; dialog.c:351      OR R0,R1
.org 0x136B
    LDI16 RP0,0x0000 ; dialog.c:352      LDI16 RP0,0
.org 0x136F
    BEQ +2 ; dialog.c:353      BEQ +2
.org 0x1371
    INC16 RP0 ; dialog.c:354      INC16 RP0
.org 0x1373
    JR +4 ; dialog.c:355      JR L_50
.org 0x1375
    LDI16 RP0,0x0000 ; dialog.c:357      LDI16 RP0,0
.org 0x1379
    OR R0,R1 ; dialog.c:359      OR R0,R1
.org 0x137B
    BEQ +3 ; dialog.c:360      BEQ L_47
.org 0x137D
    JMP 0x1563 ; dialog.c:362      JMP L_30
.org 0x1380
    LDXI16 RP0,[RP3+22] ; dialog.c:365      LDXI16 RP0,[RP3+22]
.org 0x1383
    PUSH16 RP0 ; dialog.c:366      PUSH16 RP0
.org 0x1385
    CALL 0x1945 ; dialog.c:367      CALL fn_letter_104
.org 0x1388
    ADJSP +2 ; dialog.c:368      ADJSP +2
.org 0x138A
    LDI R1,0x00 ; dialog.c:369      LDI R1,0
.org 0x138D
    STXI [RP3+21],R0 ; dialog.c:370      STXI [RP3+21],R0
.org 0x1390
    LDXI16 RP0,[RP3+22] ; dialog.c:371      LDXI16 RP0,[RP3+22]
.org 0x1393
    LDI16 RP1,0x0049 ; dialog.c:372      LDI16 RP1,0x0049
.org 0x1397
    CMP16 RP0,RP1 ; dialog.c:373      CMP16 RP0,RP1
.org 0x1399
    BNE +18 ; dialog.c:374      BNE L_61
.org 0x139B
    LDXI R0,[RP3+0] ; dialog.c:376      LDXI R0,[RP3+0]
.org 0x139E
    LDI R1,0x00 ; dialog.c:377      LDI R1,0
.org 0x13A1
    OR R0,R1 ; dialog.c:378      OR R0,R1
.org 0x13A3
    LDI16 RP0,0x0000 ; dialog.c:379      LDI16 RP0,0
.org 0x13A7
    BEQ +2 ; dialog.c:380      BEQ +2
.org 0x13A9
    INC16 RP0 ; dialog.c:381      INC16 RP0
.org 0x13AB
    JR +4 ; dialog.c:382      JR L_62
.org 0x13AD
    LDI16 RP0,0x0000 ; dialog.c:384      LDI16 RP0,0
.org 0x13B1
    OR R0,R1 ; dialog.c:386      OR R0,R1
.org 0x13B3
    BEQ +18 ; dialog.c:387      BEQ L_59
.org 0x13B5
    LDXI R0,[RP3+19] ; dialog.c:389      LDXI R0,[RP3+19]
.org 0x13B8
    LDI R1,0x00 ; dialog.c:390      LDI R1,0
.org 0x13BB
    OR R0,R1 ; dialog.c:391      OR R0,R1
.org 0x13BD
    LDI16 RP0,0x0000 ; dialog.c:392      LDI16 RP0,0
.org 0x13C1
    BEQ +2 ; dialog.c:393      BEQ +2
.org 0x13C3
    INC16 RP0 ; dialog.c:394      INC16 RP0
.org 0x13C5
    JR +4 ; dialog.c:395      JR L_60
.org 0x13C7
    LDI16 RP0,0x0000 ; dialog.c:397      LDI16 RP0,0
.org 0x13CB
    OR R0,R1 ; dialog.c:399      OR R0,R1
.org 0x13CD
    BEQ +28 ; dialog.c:400      BEQ L_57
.org 0x13CF
    LDXI R0,[RP3+20] ; dialog.c:402      LDXI R0,[RP3+20]
.org 0x13D2
    LDI R1,0x00 ; dialog.c:403      LDI R1,0
.org 0x13D5
    OR R0,R1 ; dialog.c:404      OR R0,R1
.org 0x13D7
    LDI16 RP0,0x0000 ; dialog.c:405      LDI16 RP0,0
.org 0x13DB
    BNE +2 ; dialog.c:406      BNE +2
.org 0x13DD
    INC16 RP0 ; dialog.c:407      INC16 RP0
.org 0x13DF
    OR R0,R1 ; dialog.c:408      OR R0,R1
.org 0x13E1
    LDI16 RP0,0x0000 ; dialog.c:409      LDI16 RP0,0
.org 0x13E5
    BEQ +2 ; dialog.c:410      BEQ +2
.org 0x13E7
    INC16 RP0 ; dialog.c:411      INC16 RP0
.org 0x13E9
    JR +4 ; dialog.c:412      JR L_58
.org 0x13EB
    LDI16 RP0,0x0000 ; dialog.c:414      LDI16 RP0,0
.org 0x13EF
    OR R0,R1 ; dialog.c:416      OR R0,R1
.org 0x13F1
    BEQ +10 ; dialog.c:417      BEQ L_55
.org 0x13F3
    LDI16 RP0,0x002E ; dialog.c:419      LDI16 RP0,0x002E
.org 0x13F7
    LDI R1,0x00 ; dialog.c:420      LDI R1,0
.org 0x13FA
    STXI [RP3+21],R0 ; dialog.c:421      STXI [RP3+21],R0
.org 0x13FD
    LDXI R0,[RP3+21] ; dialog.c:424      LDXI R0,[RP3+21]
.org 0x1400
    LDI R1,0x00 ; dialog.c:425      LDI R1,0
.org 0x1403
    OR R0,R1 ; dialog.c:426      OR R0,R1
.org 0x1405
    BEQ +34 ; dialog.c:427      BEQ L_67
.org 0x1407
    LDXI R0,[RP3+16] ; dialog.c:429      LDXI R0,[RP3+16]
.org 0x140A
    LDI R1,0x00 ; dialog.c:430      LDI R1,0
.org 0x140D
    LDI16 RP1,0x000C ; dialog.c:431      LDI16 RP1,0x000C
.org 0x1411
    CMP16 RP0,RP1 ; dialog.c:432      CMP16 RP0,RP1
.org 0x1413
    LDI16 RP0,0x0001 ; dialog.c:433      LDI16 RP0,1
.org 0x1417
    BLT +4 ; dialog.c:434      BLT +4
.org 0x1419
    LDI16 RP0,0x0000 ; dialog.c:435      LDI16 RP0,0
.org 0x141D
    OR R0,R1 ; dialog.c:436      OR R0,R1
.org 0x141F
    LDI16 RP0,0x0000 ; dialog.c:437      LDI16 RP0,0
.org 0x1423
    BEQ +2 ; dialog.c:438      BEQ +2
.org 0x1425
    INC16 RP0 ; dialog.c:439      INC16 RP0
.org 0x1427
    JR +4 ; dialog.c:440      JR L_68
.org 0x1429
    LDI16 RP0,0x0000 ; dialog.c:442      LDI16 RP0,0
.org 0x142D
    OR R0,R1 ; dialog.c:444      OR R0,R1
.org 0x142F
    BNE +3 ; dialog.c:445      BNE +3
.org 0x1431
    JMP 0x150E ; dialog.c:446      JMP L_65
.org 0x1434
    LDXI R0,[RP3+20] ; dialog.c:447      LDXI R0,[RP3+20]
.org 0x1437
    LDI R1,0x00 ; dialog.c:448      LDI R1,0
.org 0x143A
    OR R0,R1 ; dialog.c:449      OR R0,R1
.org 0x143C
    LDI16 RP0,0x0000 ; dialog.c:450      LDI16 RP0,0
.org 0x1440
    BNE +2 ; dialog.c:451      BNE +2
.org 0x1442
    INC16 RP0 ; dialog.c:452      INC16 RP0
.org 0x1444
    OR R0,R1 ; dialog.c:453      OR R0,R1
.org 0x1446
    BEQ +64 ; dialog.c:454      BEQ L_71
.org 0x1448
    LDXI R0,[RP3+19] ; dialog.c:456      LDXI R0,[RP3+19]
.org 0x144B
    LDI R1,0x00 ; dialog.c:457      LDI R1,0
.org 0x144E
    LDI16 RP1,0x0008 ; dialog.c:458      LDI16 RP1,0x0008
.org 0x1452
    CMP16 RP0,RP1 ; dialog.c:459      CMP16 RP0,RP1
.org 0x1454
    BLT +34 ; dialog.c:460      BLT L_73
.org 0x1456
    LDXI R0,[RP3+21] ; dialog.c:462      LDXI R0,[RP3+21]
.org 0x1459
    LDI R1,0x00 ; dialog.c:463      LDI R1,0
.org 0x145C
    LDI16 RP1,0x002E ; dialog.c:464      LDI16 RP1,0x002E
.org 0x1460
    CMP16 RP0,RP1 ; dialog.c:465      CMP16 RP0,RP1
.org 0x1462
    LDI16 RP0,0x0001 ; dialog.c:466      LDI16 RP0,1
.org 0x1466
    BEQ +4 ; dialog.c:467      BEQ +4
.org 0x1468
    LDI16 RP0,0x0000 ; dialog.c:468      LDI16 RP0,0
.org 0x146C
    OR R0,R1 ; dialog.c:469      OR R0,R1
.org 0x146E
    LDI16 RP0,0x0000 ; dialog.c:470      LDI16 RP0,0
.org 0x1472
    BEQ +2 ; dialog.c:471      BEQ +2
.org 0x1474
    INC16 RP0 ; dialog.c:472      INC16 RP0
.org 0x1476
    JR +4 ; dialog.c:473      JR L_74
.org 0x1478
    LDI16 RP0,0x0001 ; dialog.c:475      LDI16 RP0,1
.org 0x147C
    OR R0,R1 ; dialog.c:477      OR R0,R1
.org 0x147E
    LDI16 RP0,0x0000 ; dialog.c:478      LDI16 RP0,0
.org 0x1482
    BEQ +2 ; dialog.c:479      BEQ +2
.org 0x1484
    INC16 RP0 ; dialog.c:480      INC16 RP0
.org 0x1486
    JR +4 ; dialog.c:481      JR L_72
.org 0x1488
    LDI16 RP0,0x0000 ; dialog.c:483      LDI16 RP0,0
.org 0x148C
    OR R0,R1 ; dialog.c:485      OR R0,R1
.org 0x148E
    BNE +110 ; dialog.c:486      BNE L_69
.org 0x1490
    LDXI R0,[RP3+20] ; dialog.c:488      LDXI R0,[RP3+20]
.org 0x1493
    LDI R1,0x00 ; dialog.c:489      LDI R1,0
.org 0x1496
    OR R0,R1 ; dialog.c:490      OR R0,R1
.org 0x1498
    BEQ +42 ; dialog.c:491      BEQ L_77
.org 0x149A
    LDXI R0,[RP3+16] ; dialog.c:493      LDXI R0,[RP3+16]
.org 0x149D
    LDI R1,0x00 ; dialog.c:494      LDI R1,0
.org 0x14A0
    LDXI R2,[RP3+19] ; dialog.c:495      LDXI R2,[RP3+19]
.org 0x14A3
    LDI R3,0x00 ; dialog.c:496      LDI R3,0
.org 0x14A6
    SUB16 RP0,RP1 ; dialog.c:497      SUB16 RP0,RP1
.org 0x14A8
    LDI16 RP1,0x0004 ; dialog.c:498      LDI16 RP1,0x0004
.org 0x14AC
    CMP16 RP0,RP1 ; dialog.c:499      CMP16 RP0,RP1
.org 0x14AE
    LDI16 RP0,0x0001 ; dialog.c:500      LDI16 RP0,1
.org 0x14B2
    BLT +4 ; dialog.c:501      BLT +4
.org 0x14B4
    LDI16 RP0,0x0000 ; dialog.c:502      LDI16 RP0,0
.org 0x14B8
    OR R0,R1 ; dialog.c:503      OR R0,R1
.org 0x14BA
    LDI16 RP0,0x0000 ; dialog.c:504      LDI16 RP0,0
.org 0x14BE
    BEQ +2 ; dialog.c:505      BEQ +2
.org 0x14C0
    INC16 RP0 ; dialog.c:506      INC16 RP0
.org 0x14C2
    JR +4 ; dialog.c:507      JR L_78
.org 0x14C4
    LDI16 RP0,0x0000 ; dialog.c:509      LDI16 RP0,0
.org 0x14C8
    OR R0,R1 ; dialog.c:511      OR R0,R1
.org 0x14CA
    BEQ +34 ; dialog.c:512      BEQ L_75
.org 0x14CC
    LDXI R0,[RP3+21] ; dialog.c:514      LDXI R0,[RP3+21]
.org 0x14CF
    LDI R1,0x00 ; dialog.c:515      LDI R1,0
.org 0x14D2
    LDI16 RP1,0x002E ; dialog.c:516      LDI16 RP1,0x002E
.org 0x14D6
    CMP16 RP0,RP1 ; dialog.c:517      CMP16 RP0,RP1
.org 0x14D8
    LDI16 RP0,0x0001 ; dialog.c:518      LDI16 RP0,1
.org 0x14DC
    BNE +4 ; dialog.c:519      BNE +4
.org 0x14DE
    LDI16 RP0,0x0000 ; dialog.c:520      LDI16 RP0,0
.org 0x14E2
    OR R0,R1 ; dialog.c:521      OR R0,R1
.org 0x14E4
    LDI16 RP0,0x0000 ; dialog.c:522      LDI16 RP0,0
.org 0x14E8
    BEQ +2 ; dialog.c:523      BEQ +2
.org 0x14EA
    INC16 RP0 ; dialog.c:524      INC16 RP0
.org 0x14EC
    JR +4 ; dialog.c:525      JR L_76
.org 0x14EE
    LDI16 RP0,0x0000 ; dialog.c:527      LDI16 RP0,0
.org 0x14F2
    OR R0,R1 ; dialog.c:529      OR R0,R1
.org 0x14F4
    LDI16 RP0,0x0000 ; dialog.c:530      LDI16 RP0,0
.org 0x14F8
    BEQ +2 ; dialog.c:531      BEQ +2
.org 0x14FA
    INC16 RP0 ; dialog.c:532      INC16 RP0
.org 0x14FC
    JR +4 ; dialog.c:533      JR L_70
.org 0x14FE
    LDI16 RP0,0x0001 ; dialog.c:535      LDI16 RP0,1
.org 0x1502
    OR R0,R1 ; dialog.c:537      OR R0,R1
.org 0x1504
    LDI16 RP0,0x0000 ; dialog.c:538      LDI16 RP0,0
.org 0x1508
    BEQ +2 ; dialog.c:539      BEQ +2
.org 0x150A
    INC16 RP0 ; dialog.c:540      INC16 RP0
.org 0x150C
    JR +4 ; dialog.c:541      JR L_66
.org 0x150E
    LDI16 RP0,0x0000 ; dialog.c:543      LDI16 RP0,0
.org 0x1512
    OR R0,R1 ; dialog.c:545      OR R0,R1
.org 0x1514
    BEQ +74 ; dialog.c:546      BEQ L_63
.org 0x1516
    LDI16 RP0,0x0003 ; dialog.c:548      LDI16 RP0,3
.org 0x151A
    ADD16 RP0,RP3 ; dialog.c:549      ADD16 RP0,RP3
.org 0x151C
    PUSH16 RP0 ; dialog.c:550      PUSH16 RP0
.org 0x151E
    LDXI R0,[RP3+16] ; dialog.c:551      LDXI R0,[RP3+16]
.org 0x1521
    LDI R1,0x00 ; dialog.c:552      LDI R1,0
.org 0x1524
    MOV16 RP2,RP0 ; dialog.c:553      MOV16 RP2,RP0
.org 0x1526
    INC16 RP0 ; dialog.c:554      INC16 RP0
.org 0x1528
    LDI R1,0x00 ; dialog.c:555      LDI R1,0
.org 0x152B
    STXI [RP3+16],R0 ; dialog.c:556      STXI [RP3+16],R0
.org 0x152E
    MOV16 RP0,RP2 ; dialog.c:557      MOV16 RP0,RP2
.org 0x1530
    MOV16 RP1,RP0 ; dialog.c:558      MOV16 RP1,RP0
.org 0x1532
    POP16 RP0 ; dialog.c:559      POP16 RP0
.org 0x1534
    ADD16 RP0,RP1 ; dialog.c:560      ADD16 RP0,RP1
.org 0x1536
    PUSH16 RP0 ; dialog.c:561      PUSH16 RP0
.org 0x1538
    LDXI R0,[RP3+21] ; dialog.c:562      LDXI R0,[RP3+21]
.org 0x153B
    LDI R1,0x00 ; dialog.c:563      LDI R1,0
.org 0x153E
    LDI R1,0x00 ; dialog.c:564      LDI R1,0
.org 0x1541
    POP16 RP1 ; dialog.c:565      POP16 RP1
.org 0x1543
    STX [RP1],R0 ; dialog.c:566      STX [RP1],R0
.org 0x1545
    LDI16 RP0,0x0003 ; dialog.c:567      LDI16 RP0,3
.org 0x1549
    ADD16 RP0,RP3 ; dialog.c:568      ADD16 RP0,RP3
.org 0x154B
    LDXI R2,[RP3+16] ; dialog.c:569      LDXI R2,[RP3+16]
.org 0x154E
    LDI R3,0x00 ; dialog.c:570      LDI R3,0
.org 0x1551
    ADD16 RP0,RP1 ; dialog.c:571      ADD16 RP0,RP1
.org 0x1553
    PUSH16 RP0 ; dialog.c:572      PUSH16 RP0
.org 0x1555
    LDI16 RP0,0x0000 ; dialog.c:573      LDI16 RP0,0x0000
.org 0x1559
    LDI R1,0x00 ; dialog.c:574      LDI R1,0
.org 0x155C
    POP16 RP1 ; dialog.c:575      POP16 RP1
.org 0x155E
    STX [RP1],R0 ; dialog.c:576      STX [RP1],R0
.org 0x1560
    JMP 0x11DA ; dialog.c:582      JMP L_28
.org 0x1563
    LDI16 RP0,0x0000 ; dialog.c:586      LDI16 RP0,0x0000
.org 0x1567
    LDI R1,0x00 ; dialog.c:587      LDI R1,0
.org 0x156A
    STXI [RP3+18],R0 ; dialog.c:588      STXI [RP3+18],R0
.org 0x156D
    LDI16 RP0,0x0000 ; dialog.c:589      LDI16 RP0,0x0000
.org 0x1571
    LDI R1,0x00 ; dialog.c:590      LDI R1,0
.org 0x1574
    STXI [RP3+17],R0 ; dialog.c:591      STXI [RP3+17],R0
.org 0x1577
    LDXI R0,[RP3+17] ; dialog.c:593      LDXI R0,[RP3+17]
.org 0x157A
    LDI R1,0x00 ; dialog.c:594      LDI R1,0
.org 0x157D
    LDXI R2,[RP3+16] ; dialog.c:595      LDXI R2,[RP3+16]
.org 0x1580
    LDI R3,0x00 ; dialog.c:596      LDI R3,0
.org 0x1583
    CMP16 RP0,RP1 ; dialog.c:597      CMP16 RP0,RP1
.org 0x1585
    BGE +113 ; dialog.c:598      BGE L_83
.org 0x1587
    LDI16 RP0,0x0003 ; dialog.c:600      LDI16 RP0,3
.org 0x158B
    ADD16 RP0,RP3 ; dialog.c:601      ADD16 RP0,RP3
.org 0x158D
    LDXI R2,[RP3+17] ; dialog.c:602      LDXI R2,[RP3+17]
.org 0x1590
    LDI R3,0x00 ; dialog.c:603      LDI R3,0
.org 0x1593
    ADD16 RP0,RP1 ; dialog.c:604      ADD16 RP0,RP1
.org 0x1595
    LDX R0,[RP0] ; dialog.c:605      LDX R0,[RP0]
.org 0x1597
    LDI R1,0x00 ; dialog.c:606      LDI R1,0
.org 0x159A
    LDI16 RP1,0x002E ; dialog.c:607      LDI16 RP1,0x002E
.org 0x159E
    CMP16 RP0,RP1 ; dialog.c:608      CMP16 RP0,RP1
.org 0x15A0
    BNE +12 ; dialog.c:609      BNE L_85
.org 0x15A2
    LDI16 RP0,0x0008 ; dialog.c:611      LDI16 RP0,0x0008
.org 0x15A6
    LDI R1,0x00 ; dialog.c:612      LDI R1,0
.org 0x15A9
    STXI [RP3+18],R0 ; dialog.c:613      STXI [RP3+18],R0
.org 0x15AC
    JR +57 ; dialog.c:614      JR L_82
.org 0x15AE
    LDXI16 RP0,[RP3+1] ; dialog.c:617      LDXI16 RP0,[RP3+1]
.org 0x15B1
    PUSH16 RP0 ; dialog.c:618      PUSH16 RP0
.org 0x15B3
    LDXI R0,[RP3+18] ; dialog.c:619      LDXI R0,[RP3+18]
.org 0x15B6
    LDI R1,0x00 ; dialog.c:620      LDI R1,0
.org 0x15B9
    MOV16 RP2,RP0 ; dialog.c:621      MOV16 RP2,RP0
.org 0x15BB
    INC16 RP0 ; dialog.c:622      INC16 RP0
.org 0x15BD
    LDI R1,0x00 ; dialog.c:623      LDI R1,0
.org 0x15C0
    STXI [RP3+18],R0 ; dialog.c:624      STXI [RP3+18],R0
.org 0x15C3
    MOV16 RP0,RP2 ; dialog.c:625      MOV16 RP0,RP2
.org 0x15C5
    MOV16 RP1,RP0 ; dialog.c:626      MOV16 RP1,RP0
.org 0x15C7
    POP16 RP0 ; dialog.c:627      POP16 RP0
.org 0x15C9
    ADD16 RP0,RP1 ; dialog.c:628      ADD16 RP0,RP1
.org 0x15CB
    PUSH16 RP0 ; dialog.c:629      PUSH16 RP0
.org 0x15CD
    LDI16 RP0,0x0003 ; dialog.c:630      LDI16 RP0,3
.org 0x15D1
    ADD16 RP0,RP3 ; dialog.c:631      ADD16 RP0,RP3
.org 0x15D3
    LDXI R2,[RP3+17] ; dialog.c:632      LDXI R2,[RP3+17]
.org 0x15D6
    LDI R3,0x00 ; dialog.c:633      LDI R3,0
.org 0x15D9
    ADD16 RP0,RP1 ; dialog.c:634      ADD16 RP0,RP1
.org 0x15DB
    LDX R0,[RP0] ; dialog.c:635      LDX R0,[RP0]
.org 0x15DD
    LDI R1,0x00 ; dialog.c:636      LDI R1,0
.org 0x15E0
    LDI R1,0x00 ; dialog.c:637      LDI R1,0
.org 0x15E3
    POP16 RP1 ; dialog.c:638      POP16 RP1
.org 0x15E5
    STX [RP1],R0 ; dialog.c:639      STX [RP1],R0
.org 0x15E7
    LDXI R0,[RP3+17] ; dialog.c:642      LDXI R0,[RP3+17]
.org 0x15EA
    LDI R1,0x00 ; dialog.c:643      LDI R1,0
.org 0x15ED
    INC16 RP0 ; dialog.c:644      INC16 RP0
.org 0x15EF
    LDI R1,0x00 ; dialog.c:645      LDI R1,0
.org 0x15F2
    STXI [RP3+17],R0 ; dialog.c:646      STXI [RP3+17],R0
.org 0x15F5
    JMP 0x1577 ; dialog.c:647      JMP L_81
.org 0x15F8
    LDI16 RP0,0x0001 ; dialog.c:651      LDI16 RP0,0x0001
.org 0x15FC
    LDI R1,0x00 ; dialog.c:652      LDI R1,0
.org 0x15FF
    JR +4 ; dialog.c:653      JR L_1
.org 0x1601
    LDI16 RP0,0x0000 ; dialog.c:655      LDI16 RP0,0
.org 0x1605
    LDI16 RP1,0x0018 ; dialog.c:657      LDI16 RP1,24
.org 0x1609
    ADD16 RP3,RP1 ; dialog.c:658      ADD16 RP3,RP1
.org 0x160B
    RET ; dialog.c:659      RET
.org 0x160C
    LDI16 RP1,0x0013 ; dialog.c:663      LDI16 RP1,19
.org 0x1610
    SUB16 RP3,RP1 ; dialog.c:664      SUB16 RP3,RP1
.org 0x1612
    LDI16 RP1,0xA000 ; dialog.c:665      LDI16 RP1,0xA000
.org 0x1616
    CMP16 RP3,RP1 ; dialog.c:666      CMP16 RP3,RP1
.org 0x1618
    BHS +3 ; dialog.c:667      BHS +3
.org 0x161A
    JMP 0x1AA9 ; dialog.c:668      JMP __frame_fault
.org 0x161D
    LDS16 RP0,[SP+4] ; dialog.c:669      LDS16 RP0,[SP+4]
.org 0x1620
    STXI16 [RP3+0],RP0 ; dialog.c:670      STXI16 [RP3+0],RP0
.org 0x1623
    LDS16 RP0,[SP+2] ; dialog.c:671      LDS16 RP0,[SP+2]
.org 0x1626
    STXI16 [RP3+2],RP0 ; dialog.c:672      STXI16 [RP3+2],RP0
.org 0x1629
    LDI16 RP0,0x0003 ; dialog.c:677      LDI16 RP0,0x0003
.org 0x162D
    PUSH16 RP0 ; dialog.c:678      PUSH16 RP0
.org 0x162F
    LDI16 RP0,0x000A ; dialog.c:679      LDI16 RP0,0x000A
.org 0x1633
    PUSH16 RP0 ; dialog.c:680      PUSH16 RP0
.org 0x1635
    LDI16 RP0,0x0001 ; dialog.c:681      LDI16 RP0,0x0001
.org 0x1639
    PUSH16 RP0 ; dialog.c:682      PUSH16 RP0
.org 0x163B
    LDI16 RP0,0x1B6D ; dialog.c:683      LDI16 RP0,str_6
.org 0x163F
    PUSH16 RP0 ; dialog.c:684      PUSH16 RP0
.org 0x1641
    CALL 0x0F94 ; dialog.c:685      CALL c_61686E385F746578745F7772697465
.org 0x1644
    ADJSP +8 ; dialog.c:686      ADJSP +8
.org 0x1646
    LDI16 RP0,0x0003 ; dialog.c:688      LDI16 RP0,0x0003
.org 0x164A
    PUSH16 RP0 ; dialog.c:689      PUSH16 RP0
.org 0x164C
    LDI16 RP0,0x000B ; dialog.c:690      LDI16 RP0,0x000B
.org 0x1650
    PUSH16 RP0 ; dialog.c:691      PUSH16 RP0
.org 0x1652
    LDI16 RP0,0x0001 ; dialog.c:692      LDI16 RP0,0x0001
.org 0x1656
    PUSH16 RP0 ; dialog.c:693      PUSH16 RP0
.org 0x1658
    LDI16 RP0,0x1B90 ; dialog.c:694      LDI16 RP0,str_7
.org 0x165C
    PUSH16 RP0 ; dialog.c:695      PUSH16 RP0
.org 0x165E
    CALL 0x0F94 ; dialog.c:696      CALL c_61686E385F746578745F7772697465
.org 0x1661
    ADJSP +8 ; dialog.c:697      ADJSP +8
.org 0x1663
    LDI16 RP0,0x0005 ; dialog.c:698      LDI16 RP0,0x0005
.org 0x1667
    PUSH16 RP0 ; dialog.c:699      PUSH16 RP0
.org 0x1669
    LDI16 RP0,0x000B ; dialog.c:700      LDI16 RP0,0x000B
.org 0x166D
    PUSH16 RP0 ; dialog.c:701      PUSH16 RP0
.org 0x166F
    LDI16 RP0,0x0001 ; dialog.c:702      LDI16 RP0,0x0001
.org 0x1673
    PUSH16 RP0 ; dialog.c:703      PUSH16 RP0
.org 0x1675
    LDXI16 RP0,[RP3+0] ; dialog.c:704      LDXI16 RP0,[RP3+0]
.org 0x1678
    PUSH16 RP0 ; dialog.c:705      PUSH16 RP0
.org 0x167A
    CALL 0x0F94 ; dialog.c:706      CALL c_61686E385F746578745F7772697465
.org 0x167D
    ADJSP +8 ; dialog.c:707      ADJSP +8
.org 0x167F
    LDI16 RP0,0x0003 ; dialog.c:709      LDI16 RP0,0x0003
.org 0x1683
    PUSH16 RP0 ; dialog.c:710      PUSH16 RP0
.org 0x1685
    LDI16 RP0,0x000C ; dialog.c:711      LDI16 RP0,0x000C
.org 0x1689
    PUSH16 RP0 ; dialog.c:712      PUSH16 RP0
.org 0x168B
    LDI16 RP0,0x0001 ; dialog.c:713      LDI16 RP0,0x0001
.org 0x168F
    PUSH16 RP0 ; dialog.c:714      PUSH16 RP0
.org 0x1691
    LDI16 RP0,0x1BB3 ; dialog.c:715      LDI16 RP0,str_8
.org 0x1695
    PUSH16 RP0 ; dialog.c:716      PUSH16 RP0
.org 0x1697
    CALL 0x0F94 ; dialog.c:717      CALL c_61686E385F746578745F7772697465
.org 0x169A
    ADJSP +8 ; dialog.c:718      ADJSP +8
.org 0x169C
    LDXI16 RP0,[RP3+2] ; dialog.c:719      LDXI16 RP0,[RP3+2]
.org 0x169F
    OR R0,R1 ; dialog.c:720      OR R0,R1
.org 0x16A1
    BEQ +49 ; dialog.c:721      BEQ L_93
.org 0x16A3
    LDXI16 RP0,[RP3+2] ; dialog.c:723      LDXI16 RP0,[RP3+2]
.org 0x16A6
    PUSH16 RP0 ; dialog.c:724      PUSH16 RP0
.org 0x16A8
    LDI16 RP0,0x0004 ; dialog.c:725      LDI16 RP0,4
.org 0x16AC
    ADD16 RP0,RP3 ; dialog.c:726      ADD16 RP0,RP3
.org 0x16AE
    PUSH16 RP0 ; dialog.c:727      PUSH16 RP0
.org 0x16B0
    CALL 0x7190 ; dialog.c:728      CALL c_646973706C61795F6E616D65
.org 0x16B3
    ADJSP +4 ; dialog.c:729      ADJSP +4
.org 0x16B5
    LDI16 RP0,0x0005 ; dialog.c:730      LDI16 RP0,0x0005
.org 0x16B9
    PUSH16 RP0 ; dialog.c:731      PUSH16 RP0
.org 0x16BB
    LDI16 RP0,0x000C ; dialog.c:732      LDI16 RP0,0x000C
.org 0x16BF
    PUSH16 RP0 ; dialog.c:733      PUSH16 RP0
.org 0x16C1
    LDI16 RP0,0x0001 ; dialog.c:734      LDI16 RP0,0x0001
.org 0x16C5
    PUSH16 RP0 ; dialog.c:735      PUSH16 RP0
.org 0x16C7
    LDI16 RP0,0x0004 ; dialog.c:736      LDI16 RP0,4
.org 0x16CB
    ADD16 RP0,RP3 ; dialog.c:737      ADD16 RP0,RP3
.org 0x16CD
    PUSH16 RP0 ; dialog.c:738      PUSH16 RP0
.org 0x16CF
    CALL 0x0F94 ; dialog.c:739      CALL c_61686E385F746578745F7772697465
.org 0x16D2
    ADJSP +8 ; dialog.c:740      ADJSP +8
.org 0x16D4
    LDI16 RP0,0x0003 ; dialog.c:744      LDI16 RP0,0x0003
.org 0x16D8
    PUSH16 RP0 ; dialog.c:745      PUSH16 RP0
.org 0x16DA
    LDI16 RP0,0x000D ; dialog.c:746      LDI16 RP0,0x000D
.org 0x16DE
    PUSH16 RP0 ; dialog.c:747      PUSH16 RP0
.org 0x16E0
    LDI16 RP0,0x0001 ; dialog.c:748      LDI16 RP0,0x0001
.org 0x16E4
    PUSH16 RP0 ; dialog.c:749      PUSH16 RP0
.org 0x16E6
    LDI16 RP0,0x1BD6 ; dialog.c:750      LDI16 RP0,str_9
.org 0x16EA
    PUSH16 RP0 ; dialog.c:751      PUSH16 RP0
.org 0x16EC
    CALL 0x0F94 ; dialog.c:752      CALL c_61686E385F746578745F7772697465
.org 0x16EF
    ADJSP +8 ; dialog.c:753      ADJSP +8
.org 0x16F1
    CALL 0x56DC ; dialog.c:756      CALL c_6B65795F77616974
.org 0x16F4
    STXI16 [RP3+17],RP0 ; dialog.c:757      STXI16 [RP3+17],RP0
.org 0x16F7
    LDXI16 RP0,[RP3+17] ; dialog.c:760      LDXI16 RP0,[RP3+17]
.org 0x16FA
    LDI16 RP1,0x0035 ; dialog.c:761      LDI16 RP1,0x0035
.org 0x16FE
    CMP16 RP0,RP1 ; dialog.c:762      CMP16 RP0,RP1
.org 0x1700
    BEQ +31 ; dialog.c:763      BEQ L_103
.org 0x1702
    LDXI16 RP0,[RP3+17] ; dialog.c:765      LDXI16 RP0,[RP3+17]
.org 0x1705
    LDI16 RP1,0x0031 ; dialog.c:766      LDI16 RP1,0x0031
.org 0x1709
    CMP16 RP0,RP1 ; dialog.c:767      CMP16 RP0,RP1
.org 0x170B
    LDI16 RP0,0x0001 ; dialog.c:768      LDI16 RP0,1
.org 0x170F
    BNE +4 ; dialog.c:769      BNE +4
.org 0x1711
    LDI16 RP0,0x0000 ; dialog.c:770      LDI16 RP0,0
.org 0x1715
    OR R0,R1 ; dialog.c:771      OR R0,R1
.org 0x1717
    LDI16 RP0,0x0000 ; dialog.c:772      LDI16 RP0,0
.org 0x171B
    BEQ +2 ; dialog.c:773      BEQ +2
.org 0x171D
    INC16 RP0 ; dialog.c:774      INC16 RP0
.org 0x171F
    JR +4 ; dialog.c:775      JR L_104
.org 0x1721
    LDI16 RP0,0x0000 ; dialog.c:777      LDI16 RP0,0
.org 0x1725
    OR R0,R1 ; dialog.c:779      OR R0,R1
.org 0x1727
    BEQ +31 ; dialog.c:780      BEQ L_101
.org 0x1729
    LDXI16 RP0,[RP3+17] ; dialog.c:782      LDXI16 RP0,[RP3+17]
.org 0x172C
    LDI16 RP1,0x0076 ; dialog.c:783      LDI16 RP1,0x0076
.org 0x1730
    CMP16 RP0,RP1 ; dialog.c:784      CMP16 RP0,RP1
.org 0x1732
    LDI16 RP0,0x0001 ; dialog.c:785      LDI16 RP0,1
.org 0x1736
    BNE +4 ; dialog.c:786      BNE +4
.org 0x1738
    LDI16 RP0,0x0000 ; dialog.c:787      LDI16 RP0,0
.org 0x173C
    OR R0,R1 ; dialog.c:788      OR R0,R1
.org 0x173E
    LDI16 RP0,0x0000 ; dialog.c:789      LDI16 RP0,0
.org 0x1742
    BEQ +2 ; dialog.c:790      BEQ +2
.org 0x1744
    INC16 RP0 ; dialog.c:791      INC16 RP0
.org 0x1746
    JR +4 ; dialog.c:792      JR L_102
.org 0x1748
    LDI16 RP0,0x0000 ; dialog.c:794      LDI16 RP0,0
.org 0x174C
    OR R0,R1 ; dialog.c:796      OR R0,R1
.org 0x174E
    BNE -95 ; dialog.c:797      BNE L_97
.org 0x1750
    LDXI16 RP0,[RP3+17] ; dialog.c:802      LDXI16 RP0,[RP3+17]
.org 0x1753
    LDI16 RP1,0x0035 ; dialog.c:803      LDI16 RP1,0x0035
.org 0x1757
    CMP16 RP0,RP1 ; dialog.c:804      CMP16 RP0,RP1
.org 0x1759
    LDI16 RP0,0x0001 ; dialog.c:805      LDI16 RP0,1
.org 0x175D
    BEQ +4 ; dialog.c:806      BEQ +4
.org 0x175F
    LDI16 RP0,0x0000 ; dialog.c:807      LDI16 RP0,0
.org 0x1763
    LDI R1,0x00 ; dialog.c:808      LDI R1,0
.org 0x1766
    JR +4 ; dialog.c:809      JR L_88
.org 0x1768
    LDI16 RP0,0x0000 ; dialog.c:811      LDI16 RP0,0
.org 0x176C
    LDI16 RP1,0x0013 ; dialog.c:813      LDI16 RP1,19
.org 0x1770
    ADD16 RP3,RP1 ; dialog.c:814      ADD16 RP3,RP1
.org 0x1772
    RET ; dialog.c:815      RET
.org 0x1773
    LDI16 RP1,0x000E ; dialog.c:819      LDI16 RP1,14
.org 0x1777
    SUB16 RP3,RP1 ; dialog.c:820      SUB16 RP3,RP1
.org 0x1779
    LDI16 RP1,0xA000 ; dialog.c:821      LDI16 RP1,0xA000
.org 0x177D
    CMP16 RP3,RP1 ; dialog.c:822      CMP16 RP3,RP1
.org 0x177F
    BHS +3 ; dialog.c:823      BHS +3
.org 0x1781
    JMP 0x1AA9 ; dialog.c:824      JMP __frame_fault
.org 0x1784
    LDS16 RP0,[SP+6] ; dialog.c:825      LDS16 RP0,[SP+6]
.org 0x1787
    STXI16 [RP3+0],RP0 ; dialog.c:826      STXI16 [RP3+0],RP0
.org 0x178A
    LDS16 RP0,[SP+4] ; dialog.c:827      LDS16 RP0,[SP+4]
.org 0x178D
    STXI [RP3+2],R0 ; dialog.c:828      STXI [RP3+2],R0
.org 0x1790
    LDS16 RP0,[SP+2] ; dialog.c:829      LDS16 RP0,[SP+2]
.org 0x1793
    STXI16 [RP3+3],RP0 ; dialog.c:830      STXI16 [RP3+3],RP0
.org 0x1796
    LDI16 RP0,0x0000 ; dialog.c:833      LDI16 RP0,0x0000
.org 0x179A
    LDI R1,0x00 ; dialog.c:834      LDI R1,0
.org 0x179D
    STXI [RP3+5],R0 ; dialog.c:835      STXI [RP3+5],R0
.org 0x17A0
    LDXI16 RP0,[RP3+0] ; dialog.c:839      LDXI16 RP0,[RP3+0]
.org 0x17A3
    PUSH16 RP0 ; dialog.c:840      PUSH16 RP0
.org 0x17A5
    LDI16 RP0,0x0000 ; dialog.c:841      LDI16 RP0,0x0000
.org 0x17A9
    LDI R1,0x00 ; dialog.c:842      LDI R1,0
.org 0x17AC
    POP16 RP1 ; dialog.c:843      POP16 RP1
.org 0x17AE
    STX [RP1],R0 ; dialog.c:844      STX [RP1],R0
.org 0x17B0
    LDI16 RP0,0x0000 ; dialog.c:846      LDI16 RP0,0x0000
.org 0x17B4
    PUSH16 RP0 ; dialog.c:847      PUSH16 RP0
.org 0x17B6
    LDI16 RP0,0x001B ; dialog.c:848      LDI16 RP0,0x001B
.org 0x17BA
    PUSH16 RP0 ; dialog.c:849      PUSH16 RP0
.org 0x17BC
    LDI16 RP0,0x0001 ; dialog.c:850      LDI16 RP0,0x0001
.org 0x17C0
    PUSH16 RP0 ; dialog.c:851      PUSH16 RP0
.org 0x17C2
    LDI16 RP0,0x1BF9 ; dialog.c:852      LDI16 RP0,str_10
.org 0x17C6
    PUSH16 RP0 ; dialog.c:853      PUSH16 RP0
.org 0x17C8
    CALL 0x0F94 ; dialog.c:854      CALL c_61686E385F746578745F7772697465
.org 0x17CB
    ADJSP +8 ; dialog.c:855      ADJSP +8
.org 0x17CD
    LDI16 RP0,0x0000 ; dialog.c:856      LDI16 RP0,0x0000
.org 0x17D1
    PUSH16 RP0 ; dialog.c:857      PUSH16 RP0
.org 0x17D3
    LDI16 RP0,0x001B ; dialog.c:858      LDI16 RP0,0x001B
.org 0x17D7
    PUSH16 RP0 ; dialog.c:859      PUSH16 RP0
.org 0x17D9
    LDI16 RP0,0x0001 ; dialog.c:860      LDI16 RP0,0x0001
.org 0x17DD
    PUSH16 RP0 ; dialog.c:861      PUSH16 RP0
.org 0x17DF
    LDXI16 RP0,[RP3+3] ; dialog.c:862      LDXI16 RP0,[RP3+3]
.org 0x17E2
    PUSH16 RP0 ; dialog.c:863      PUSH16 RP0
.org 0x17E4
    CALL 0x0F94 ; dialog.c:864      CALL c_61686E385F746578745F7772697465
.org 0x17E7
    ADJSP +8 ; dialog.c:865      ADJSP +8
.org 0x17E9
    LDI16 RP0,0x0001 ; dialog.c:868      LDI16 RP0,0x0001
.org 0x17ED
    OR R0,R1 ; dialog.c:869      OR R0,R1
.org 0x17EF
    BNE +3 ; dialog.c:870      BNE +3
.org 0x17F1
    JMP 0x193A ; dialog.c:871      JMP L_114
.org 0x17F4
    LDI16 RP0,0x0000 ; dialog.c:873      LDI16 RP0,0x0000
.org 0x17F8
    PUSH16 RP0 ; dialog.c:874      PUSH16 RP0
.org 0x17FA
    LDI16 RP0,0x001C ; dialog.c:875      LDI16 RP0,0x001C
.org 0x17FE
    PUSH16 RP0 ; dialog.c:876      PUSH16 RP0
.org 0x1800
    LDI16 RP0,0x0000 ; dialog.c:877      LDI16 RP0,0x0000
.org 0x1804
    PUSH16 RP0 ; dialog.c:878      PUSH16 RP0
.org 0x1806
    LDI16 RP0,0x1C22 ; dialog.c:879      LDI16 RP0,str_11
.org 0x180A
    PUSH16 RP0 ; dialog.c:880      PUSH16 RP0
.org 0x180C
    CALL 0x0F94 ; dialog.c:881      CALL c_61686E385F746578745F7772697465
.org 0x180F
    ADJSP +8 ; dialog.c:882      ADJSP +8
.org 0x1811
    LDI16 RP0,0x0000 ; dialog.c:883      LDI16 RP0,0x0000
.org 0x1815
    PUSH16 RP0 ; dialog.c:884      PUSH16 RP0
.org 0x1817
    LDI16 RP0,0x001C ; dialog.c:885      LDI16 RP0,0x001C
.org 0x181B
    PUSH16 RP0 ; dialog.c:886      PUSH16 RP0
.org 0x181D
    LDI16 RP0,0x0000 ; dialog.c:887      LDI16 RP0,0x0000
.org 0x1821
    PUSH16 RP0 ; dialog.c:888      PUSH16 RP0
.org 0x1823
    LDXI16 RP0,[RP3+0] ; dialog.c:889      LDXI16 RP0,[RP3+0]
.org 0x1826
    PUSH16 RP0 ; dialog.c:890      PUSH16 RP0
.org 0x1828
    CALL 0x0F94 ; dialog.c:891      CALL c_61686E385F746578745F7772697465
.org 0x182B
    ADJSP +8 ; dialog.c:892      ADJSP +8
.org 0x182D
    CALL 0x56DC ; dialog.c:894      CALL c_6B65795F77616974
.org 0x1830
    STXI16 [RP3+7],RP0 ; dialog.c:895      STXI16 [RP3+7],RP0
.org 0x1833
    LDXI16 RP0,[RP3+7] ; dialog.c:896      LDXI16 RP0,[RP3+7]
.org 0x1836
    LDI16 RP1,0x0076 ; dialog.c:897      LDI16 RP1,0x0076
.org 0x183A
    CMP16 RP0,RP1 ; dialog.c:898      CMP16 RP0,RP1
.org 0x183C
    BNE +10 ; dialog.c:899      BNE L_116
.org 0x183E
    LDI16 RP0,0x0000 ; dialog.c:901      LDI16 RP0,0x0000
.org 0x1842
    LDI R1,0x00 ; dialog.c:902      LDI R1,0
.org 0x1845
    JMP 0x193E ; dialog.c:903      JMP L_105
.org 0x1848
    LDXI16 RP0,[RP3+7] ; dialog.c:905      LDXI16 RP0,[RP3+7]
.org 0x184B
    LDI16 RP1,0x005A ; dialog.c:906      LDI16 RP1,0x005A
.org 0x184F
    CMP16 RP0,RP1 ; dialog.c:907      CMP16 RP0,RP1
.org 0x1851
    BNE +28 ; dialog.c:908      BNE L_118
.org 0x1853
    LDXI R0,[RP3+5] ; dialog.c:910      LDXI R0,[RP3+5]
.org 0x1856
    LDI R1,0x00 ; dialog.c:911      LDI R1,0
.org 0x1859
    LDI16 RP1,0x0000 ; dialog.c:912      LDI16 RP1,0x0000
.org 0x185D
    CMP16 RP0,RP1 ; dialog.c:913      CMP16 RP0,RP1
.org 0x185F
    LDI16 RP0,0x0001 ; dialog.c:914      LDI16 RP0,1
.org 0x1863
    BNE +4 ; dialog.c:915      BNE +4
.org 0x1865
    LDI16 RP0,0x0000 ; dialog.c:916      LDI16 RP0,0
.org 0x1869
    LDI R1,0x00 ; dialog.c:917      LDI R1,0
.org 0x186C
    JMP 0x193E ; dialog.c:918      JMP L_105
.org 0x186F
    LDXI16 RP0,[RP3+7] ; dialog.c:921      LDXI16 RP0,[RP3+7]
.org 0x1872
    LDI16 RP1,0x0066 ; dialog.c:922      LDI16 RP1,0x0066
.org 0x1876
    CMP16 RP0,RP1 ; dialog.c:923      CMP16 RP0,RP1
.org 0x1878
    BNE +51 ; dialog.c:924      BNE L_120
.org 0x187A
    LDXI R0,[RP3+5] ; dialog.c:926      LDXI R0,[RP3+5]
.org 0x187D
    LDI R1,0x00 ; dialog.c:927      LDI R1,0
.org 0x1880
    OR R0,R1 ; dialog.c:928      OR R0,R1
.org 0x1882
    BEQ +38 ; dialog.c:929      BEQ L_123
.org 0x1884
    LDXI16 RP0,[RP3+0] ; dialog.c:931      LDXI16 RP0,[RP3+0]
.org 0x1887
    PUSH16 RP0 ; dialog.c:932      PUSH16 RP0
.org 0x1889
    LDXI R0,[RP3+5] ; dialog.c:933      LDXI R0,[RP3+5]
.org 0x188C
    LDI R1,0x00 ; dialog.c:934      LDI R1,0
.org 0x188F
    DEC16 RP0 ; dialog.c:935      DEC16 RP0
.org 0x1891
    LDI R1,0x00 ; dialog.c:936      LDI R1,0
.org 0x1894
    STXI [RP3+5],R0 ; dialog.c:937      STXI [RP3+5],R0
.org 0x1897
    MOV16 RP1,RP0 ; dialog.c:938      MOV16 RP1,RP0
.org 0x1899
    POP16 RP0 ; dialog.c:939      POP16 RP0
.org 0x189B
    ADD16 RP0,RP1 ; dialog.c:940      ADD16 RP0,RP1
.org 0x189D
    PUSH16 RP0 ; dialog.c:941      PUSH16 RP0
.org 0x189F
    LDI16 RP0,0x0000 ; dialog.c:942      LDI16 RP0,0x0000
.org 0x18A3
    LDI R1,0x00 ; dialog.c:943      LDI R1,0
.org 0x18A6
    POP16 RP1 ; dialog.c:944      POP16 RP1
.org 0x18A8
    STX [RP1],R0 ; dialog.c:945      STX [RP1],R0
.org 0x18AA
    JMP 0x1937 ; dialog.c:948      JMP L_121
.org 0x18AD
    LDXI16 RP0,[RP3+7] ; dialog.c:950      LDXI16 RP0,[RP3+7]
.org 0x18B0
    PUSH16 RP0 ; dialog.c:951      PUSH16 RP0
.org 0x18B2
    CALL 0x71F4 ; dialog.c:952      CALL c_6B65795F63686172
.org 0x18B5
    ADJSP +2 ; dialog.c:953      ADJSP +2
.org 0x18B7
    LDI R1,0x00 ; dialog.c:954      LDI R1,0
.org 0x18BA
    STXI [RP3+6],R0 ; dialog.c:955      STXI [RP3+6],R0
.org 0x18BD
    LDXI R0,[RP3+6] ; dialog.c:956      LDXI R0,[RP3+6]
.org 0x18C0
    LDI R1,0x00 ; dialog.c:957      LDI R1,0
.org 0x18C3
    OR R0,R1 ; dialog.c:958      OR R0,R1
.org 0x18C5
    BEQ +36 ; dialog.c:959      BEQ L_128
.org 0x18C7
    LDXI R0,[RP3+5] ; dialog.c:961      LDXI R0,[RP3+5]
.org 0x18CA
    LDI R1,0x00 ; dialog.c:962      LDI R1,0
.org 0x18CD
    LDXI R2,[RP3+2] ; dialog.c:963      LDXI R2,[RP3+2]
.org 0x18D0
    LDI R3,0x00 ; dialog.c:964      LDI R3,0
.org 0x18D3
    CMP16 RP0,RP1 ; dialog.c:965      CMP16 RP0,RP1
.org 0x18D5
    LDI16 RP0,0x0001 ; dialog.c:966      LDI16 RP0,1
.org 0x18D9
    BLT +4 ; dialog.c:967      BLT +4
.org 0x18DB
    LDI16 RP0,0x0000 ; dialog.c:968      LDI16 RP0,0
.org 0x18DF
    OR R0,R1 ; dialog.c:969      OR R0,R1
.org 0x18E1
    LDI16 RP0,0x0000 ; dialog.c:970      LDI16 RP0,0
.org 0x18E5
    BEQ +2 ; dialog.c:971      BEQ +2
.org 0x18E7
    INC16 RP0 ; dialog.c:972      INC16 RP0
.org 0x18E9
    JR +4 ; dialog.c:973      JR L_129
.org 0x18EB
    LDI16 RP0,0x0000 ; dialog.c:975      LDI16 RP0,0
.org 0x18EF
    OR R0,R1 ; dialog.c:977      OR R0,R1
.org 0x18F1
    BEQ +68 ; dialog.c:978      BEQ L_126
.org 0x18F3
    LDXI16 RP0,[RP3+0] ; dialog.c:980      LDXI16 RP0,[RP3+0]
.org 0x18F6
    PUSH16 RP0 ; dialog.c:981      PUSH16 RP0
.org 0x18F8
    LDXI R0,[RP3+5] ; dialog.c:982      LDXI R0,[RP3+5]
.org 0x18FB
    LDI R1,0x00 ; dialog.c:983      LDI R1,0
.org 0x18FE
    MOV16 RP2,RP0 ; dialog.c:984      MOV16 RP2,RP0
.org 0x1900
    INC16 RP0 ; dialog.c:985      INC16 RP0
.org 0x1902
    LDI R1,0x00 ; dialog.c:986      LDI R1,0
.org 0x1905
    STXI [RP3+5],R0 ; dialog.c:987      STXI [RP3+5],R0
.org 0x1908
    MOV16 RP0,RP2 ; dialog.c:988      MOV16 RP0,RP2
.org 0x190A
    MOV16 RP1,RP0 ; dialog.c:989      MOV16 RP1,RP0
.org 0x190C
    POP16 RP0 ; dialog.c:990      POP16 RP0
.org 0x190E
    ADD16 RP0,RP1 ; dialog.c:991      ADD16 RP0,RP1
.org 0x1910
    PUSH16 RP0 ; dialog.c:992      PUSH16 RP0
.org 0x1912
    LDXI R0,[RP3+6] ; dialog.c:993      LDXI R0,[RP3+6]
.org 0x1915
    LDI R1,0x00 ; dialog.c:994      LDI R1,0
.org 0x1918
    LDI R1,0x00 ; dialog.c:995      LDI R1,0
.org 0x191B
    POP16 RP1 ; dialog.c:996      POP16 RP1
.org 0x191D
    STX [RP1],R0 ; dialog.c:997      STX [RP1],R0
.org 0x191F
    LDXI16 RP0,[RP3+0] ; dialog.c:998      LDXI16 RP0,[RP3+0]
.org 0x1922
    LDXI R2,[RP3+5] ; dialog.c:999      LDXI R2,[RP3+5]
.org 0x1925
    LDI R3,0x00 ; dialog.c:1000      LDI R3,0
.org 0x1928
    ADD16 RP0,RP1 ; dialog.c:1001      ADD16 RP0,RP1
.org 0x192A
    PUSH16 RP0 ; dialog.c:1002      PUSH16 RP0
.org 0x192C
    LDI16 RP0,0x0000 ; dialog.c:1003      LDI16 RP0,0x0000
.org 0x1930
    LDI R1,0x00 ; dialog.c:1004      LDI R1,0
.org 0x1933
    POP16 RP1 ; dialog.c:1005      POP16 RP1
.org 0x1935
    STX [RP1],R0 ; dialog.c:1006      STX [RP1],R0
.org 0x1937
    JMP 0x17E9 ; dialog.c:1014      JMP L_112
.org 0x193A
    LDI16 RP0,0x0000 ; dialog.c:1018      LDI16 RP0,0
.org 0x193E
    LDI16 RP1,0x000E ; dialog.c:1020      LDI16 RP1,14
.org 0x1942
    ADD16 RP3,RP1 ; dialog.c:1021      ADD16 RP3,RP1
.org 0x1944
    RET ; dialog.c:1022      RET
.org 0x1945
    LDI16 RP1,0x0008 ; dialog.c:1026      LDI16 RP1,8
.org 0x1949
    SUB16 RP3,RP1 ; dialog.c:1027      SUB16 RP3,RP1
.org 0x194B
    LDI16 RP1,0xA000 ; dialog.c:1028      LDI16 RP1,0xA000
.org 0x194F
    CMP16 RP3,RP1 ; dialog.c:1029      CMP16 RP3,RP1
.org 0x1951
    BHS +3 ; dialog.c:1030      BHS +3
.org 0x1953
    JMP 0x1AA9 ; dialog.c:1031      JMP __frame_fault
.org 0x1956
    LDS16 RP0,[SP+2] ; dialog.c:1032      LDS16 RP0,[SP+2]
.org 0x1959
    STXI16 [RP3+0],RP0 ; dialog.c:1033      STXI16 [RP3+0],RP0
.org 0x195C
    LDXI16 RP0,[RP3+0] ; dialog.c:1036      LDXI16 RP0,[RP3+0]
.org 0x195F
    PUSH16 RP0 ; dialog.c:1037      PUSH16 RP0
.org 0x1961
    CALL 0x71F4 ; dialog.c:1038      CALL c_6B65795F63686172
.org 0x1964
    ADJSP +2 ; dialog.c:1039      ADJSP +2
.org 0x1966
    LDI R1,0x00 ; dialog.c:1040      LDI R1,0
.org 0x1969
    STXI [RP3+2],R0 ; dialog.c:1041      STXI [RP3+2],R0
.org 0x196C
    LDXI R0,[RP3+2] ; dialog.c:1043      LDXI R0,[RP3+2]
.org 0x196F
    LDI R1,0x00 ; dialog.c:1044      LDI R1,0
.org 0x1972
    LDI16 RP1,0x0061 ; dialog.c:1045      LDI16 RP1,0x0061
.org 0x1976
    CMP16 RP0,RP1 ; dialog.c:1046      CMP16 RP0,RP1
.org 0x1978
    BLT +34 ; dialog.c:1047      BLT L_137
.org 0x197A
    LDXI R0,[RP3+2] ; dialog.c:1049      LDXI R0,[RP3+2]
.org 0x197D
    LDI R1,0x00 ; dialog.c:1050      LDI R1,0
.org 0x1980
    LDI16 RP1,0x007A ; dialog.c:1051      LDI16 RP1,0x007A
.org 0x1984
    CMP16 RP0,RP1 ; dialog.c:1052      CMP16 RP0,RP1
.org 0x1986
    LDI16 RP0,0x0001 ; dialog.c:1053      LDI16 RP0,1
.org 0x198A
    BLE +4 ; dialog.c:1054      BLE +4
.org 0x198C
    LDI16 RP0,0x0000 ; dialog.c:1055      LDI16 RP0,0
.org 0x1990
    OR R0,R1 ; dialog.c:1056      OR R0,R1
.org 0x1992
    LDI16 RP0,0x0000 ; dialog.c:1057      LDI16 RP0,0
.org 0x1996
    BEQ +2 ; dialog.c:1058      BEQ +2
.org 0x1998
    INC16 RP0 ; dialog.c:1059      INC16 RP0
.org 0x199A
    JR +4 ; dialog.c:1060      JR L_138
.org 0x199C
    LDI16 RP0,0x0000 ; dialog.c:1062      LDI16 RP0,0
.org 0x19A0
    OR R0,R1 ; dialog.c:1064      OR R0,R1
.org 0x19A2
    BEQ +18 ; dialog.c:1065      BEQ L_135
.org 0x19A4
    LDXI R0,[RP3+2] ; dialog.c:1067      LDXI R0,[RP3+2]
.org 0x19A7
    LDI R1,0x00 ; dialog.c:1068      LDI R1,0
.org 0x19AA
    LDI16 RP1,0x0020 ; dialog.c:1069      LDI16 RP1,0x0020
.org 0x19AE
    SUB16 RP0,RP1 ; dialog.c:1070      SUB16 RP0,RP1
.org 0x19B0
    LDI R1,0x00 ; dialog.c:1071      LDI R1,0
.org 0x19B3
    STXI [RP3+2],R0 ; dialog.c:1072      STXI [RP3+2],R0
.org 0x19B6
    LDXI R0,[RP3+2] ; dialog.c:1075      LDXI R0,[RP3+2]
.org 0x19B9
    LDI R1,0x00 ; dialog.c:1076      LDI R1,0
.org 0x19BC
    LDI16 RP1,0x0041 ; dialog.c:1077      LDI16 RP1,0x0041
.org 0x19C0
    CMP16 RP0,RP1 ; dialog.c:1078      CMP16 RP0,RP1
.org 0x19C2
    BLT +34 ; dialog.c:1079      BLT L_147
.org 0x19C4
    LDXI R0,[RP3+2] ; dialog.c:1081      LDXI R0,[RP3+2]
.org 0x19C7
    LDI R1,0x00 ; dialog.c:1082      LDI R1,0
.org 0x19CA
    LDI16 RP1,0x005A ; dialog.c:1083      LDI16 RP1,0x005A
.org 0x19CE
    CMP16 RP0,RP1 ; dialog.c:1084      CMP16 RP0,RP1
.org 0x19D0
    LDI16 RP0,0x0001 ; dialog.c:1085      LDI16 RP0,1
.org 0x19D4
    BLE +4 ; dialog.c:1086      BLE +4
.org 0x19D6
    LDI16 RP0,0x0000 ; dialog.c:1087      LDI16 RP0,0
.org 0x19DA
    OR R0,R1 ; dialog.c:1088      OR R0,R1
.org 0x19DC
    LDI16 RP0,0x0000 ; dialog.c:1089      LDI16 RP0,0
.org 0x19E0
    BEQ +2 ; dialog.c:1090      BEQ +2
.org 0x19E2
    INC16 RP0 ; dialog.c:1091      INC16 RP0
.org 0x19E4
    JR +4 ; dialog.c:1092      JR L_148
.org 0x19E6
    LDI16 RP0,0x0000 ; dialog.c:1094      LDI16 RP0,0
.org 0x19EA
    OR R0,R1 ; dialog.c:1096      OR R0,R1
.org 0x19EC
    BNE +64 ; dialog.c:1097      BNE L_145
.org 0x19EE
    LDXI R0,[RP3+2] ; dialog.c:1099      LDXI R0,[RP3+2]
.org 0x19F1
    LDI R1,0x00 ; dialog.c:1100      LDI R1,0
.org 0x19F4
    LDI16 RP1,0x0030 ; dialog.c:1101      LDI16 RP1,0x0030
.org 0x19F8
    CMP16 RP0,RP1 ; dialog.c:1102      CMP16 RP0,RP1
.org 0x19FA
    BLT +34 ; dialog.c:1103      BLT L_149
.org 0x19FC
    LDXI R0,[RP3+2] ; dialog.c:1105      LDXI R0,[RP3+2]
.org 0x19FF
    LDI R1,0x00 ; dialog.c:1106      LDI R1,0
.org 0x1A02
    LDI16 RP1,0x0039 ; dialog.c:1107      LDI16 RP1,0x0039
.org 0x1A06
    CMP16 RP0,RP1 ; dialog.c:1108      CMP16 RP0,RP1
.org 0x1A08
    LDI16 RP0,0x0001 ; dialog.c:1109      LDI16 RP0,1
.org 0x1A0C
    BLE +4 ; dialog.c:1110      BLE +4
.org 0x1A0E
    LDI16 RP0,0x0000 ; dialog.c:1111      LDI16 RP0,0
.org 0x1A12
    OR R0,R1 ; dialog.c:1112      OR R0,R1
.org 0x1A14
    LDI16 RP0,0x0000 ; dialog.c:1113      LDI16 RP0,0
.org 0x1A18
    BEQ +2 ; dialog.c:1114      BEQ +2
.org 0x1A1A
    INC16 RP0 ; dialog.c:1115      INC16 RP0
.org 0x1A1C
    JR +4 ; dialog.c:1116      JR L_150
.org 0x1A1E
    LDI16 RP0,0x0000 ; dialog.c:1118      LDI16 RP0,0
.org 0x1A22
    OR R0,R1 ; dialog.c:1120      OR R0,R1
.org 0x1A24
    LDI16 RP0,0x0000 ; dialog.c:1121      LDI16 RP0,0
.org 0x1A28
    BEQ +2 ; dialog.c:1122      BEQ +2
.org 0x1A2A
    INC16 RP0 ; dialog.c:1123      INC16 RP0
.org 0x1A2C
    JR +4 ; dialog.c:1124      JR L_146
.org 0x1A2E
    LDI16 RP0,0x0001 ; dialog.c:1126      LDI16 RP0,1
.org 0x1A32
    OR R0,R1 ; dialog.c:1128      OR R0,R1
.org 0x1A34
    BNE +34 ; dialog.c:1129      BNE L_143
.org 0x1A36
    LDXI R0,[RP3+2] ; dialog.c:1131      LDXI R0,[RP3+2]
.org 0x1A39
    LDI R1,0x00 ; dialog.c:1132      LDI R1,0
.org 0x1A3C
    LDI16 RP1,0x002D ; dialog.c:1133      LDI16 RP1,0x002D
.org 0x1A40
    CMP16 RP0,RP1 ; dialog.c:1134      CMP16 RP0,RP1
.org 0x1A42
    LDI16 RP0,0x0001 ; dialog.c:1135      LDI16 RP0,1
.org 0x1A46
    BEQ +4 ; dialog.c:1136      BEQ +4
.org 0x1A48
    LDI16 RP0,0x0000 ; dialog.c:1137      LDI16 RP0,0
.org 0x1A4C
    OR R0,R1 ; dialog.c:1138      OR R0,R1
.org 0x1A4E
    LDI16 RP0,0x0000 ; dialog.c:1139      LDI16 RP0,0
.org 0x1A52
    BEQ +2 ; dialog.c:1140      BEQ +2
.org 0x1A54
    INC16 RP0 ; dialog.c:1141      INC16 RP0
.org 0x1A56
    JR +4 ; dialog.c:1142      JR L_144
.org 0x1A58
    LDI16 RP0,0x0001 ; dialog.c:1144      LDI16 RP0,1
.org 0x1A5C
    OR R0,R1 ; dialog.c:1146      OR R0,R1
.org 0x1A5E
    BNE +34 ; dialog.c:1147      BNE L_141
.org 0x1A60
    LDXI R0,[RP3+2] ; dialog.c:1149      LDXI R0,[RP3+2]
.org 0x1A63
    LDI R1,0x00 ; dialog.c:1150      LDI R1,0
.org 0x1A66
    LDI16 RP1,0x005F ; dialog.c:1151      LDI16 RP1,0x005F
.org 0x1A6A
    CMP16 RP0,RP1 ; dialog.c:1152      CMP16 RP0,RP1
.org 0x1A6C
    LDI16 RP0,0x0001 ; dialog.c:1153      LDI16 RP0,1
.org 0x1A70
    BEQ +4 ; dialog.c:1154      BEQ +4
.org 0x1A72
    LDI16 RP0,0x0000 ; dialog.c:1155      LDI16 RP0,0
.org 0x1A76
    OR R0,R1 ; dialog.c:1156      OR R0,R1
.org 0x1A78
    LDI16 RP0,0x0000 ; dialog.c:1157      LDI16 RP0,0
.org 0x1A7C
    BEQ +2 ; dialog.c:1158      BEQ +2
.org 0x1A7E
    INC16 RP0 ; dialog.c:1159      INC16 RP0
.org 0x1A80
    JR +4 ; dialog.c:1160      JR L_142
.org 0x1A82
    LDI16 RP0,0x0001 ; dialog.c:1162      LDI16 RP0,1
.org 0x1A86
    OR R0,R1 ; dialog.c:1164      OR R0,R1
.org 0x1A88
    BEQ +11 ; dialog.c:1165      BEQ L_139
.org 0x1A8A
    LDXI R0,[RP3+2] ; dialog.c:1167      LDXI R0,[RP3+2]
.org 0x1A8D
    LDI R1,0x00 ; dialog.c:1168      LDI R1,0
.org 0x1A90
    LDI R1,0x00 ; dialog.c:1169      LDI R1,0
.org 0x1A93
    JR +13 ; dialog.c:1170      JR L_131
.org 0x1A95
    LDI16 RP0,0x0000 ; dialog.c:1173      LDI16 RP0,0x0000
.org 0x1A99
    LDI R1,0x00 ; dialog.c:1174      LDI R1,0
.org 0x1A9C
    JR +4 ; dialog.c:1175      JR L_131
.org 0x1A9E
    LDI16 RP0,0x0000 ; dialog.c:1177      LDI16 RP0,0
.org 0x1AA2
    LDI16 RP1,0x0008 ; dialog.c:1179      LDI16 RP1,8
.org 0x1AA6
    ADD16 RP3,RP1 ; dialog.c:1180      ADD16 RP3,RP1
.org 0x1AA8
    RET ; dialog.c:1181      RET
.org 0x1AA9
    HALT ; dialog.c:1183      HALT
.org 0x1AAA
    JR -3 ; dialog.c:1184      JR __frame_fault
.org 0x1AAC
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1ABC
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1ACC
    .byte 0x20,0x20,0x00
.org 0x1ACF
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x52,0x45,0x4E,0x41,0x4D,0x45
.org 0x1ADF
    .byte 0x20,0x45,0x4E,0x54,0x52,0x59,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1AEF
    .byte 0x20,0x20,0x00
.org 0x1AF2
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x4E,0x45,0x57,0x20,0x54,0x45
.org 0x1B02
    .byte 0x58,0x54,0x20,0x46,0x49,0x4C,0x45,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B12
    .byte 0x20,0x20,0x20,0x00
.org 0x1B16
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x4D,0x41,0x4B,0x45,0x20,0x44
.org 0x1B26
    .byte 0x49,0x52,0x45,0x43,0x54,0x4F,0x52,0x59,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B36
    .byte 0x20,0x20,0x00
.org 0x1B39
    .byte 0x20,0x20,0x53,0x68,0x6F,0x72,0x74,0x20,0x6E,0x61,0x6D,0x65,0x20,0x28,0x38,0x2E
.org 0x1B49
    .byte 0x33,0x29,0x2C,0x20,0x45,0x4E,0x54,0x45,0x52,0x2F,0x45,0x53,0x43,0x20,0x20,0x20
.org 0x1B59
    .byte 0x20,0x20,0x00
.org 0x1B5C
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B6C
    .byte 0x00
.org 0x1B6D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B7D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B8D
    .byte 0x20,0x20,0x00
.org 0x1B90
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1BA0
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1BB0
    .byte 0x20,0x20,0x00
.org 0x1BB3
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1BC3
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1BD3
    .byte 0x20,0x20,0x00
.org 0x1BD6
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x59,0x20,0x43,0x6F,0x6E,0x66,0x69,0x72
.org 0x1BE6
    .byte 0x6D,0x20,0x20,0x4E,0x2F,0x45,0x53,0x43,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x20
.org 0x1BF6
    .byte 0x20,0x20,0x00
.org 0x1BF9
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C09
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C19
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x1C22
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C32
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C42
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x1C4B
    LDI16 RP1,0x0006 ; fs.c:71      LDI16 RP1,6
.org 0x1C4F
    SUB16 RP3,RP1 ; fs.c:72      SUB16 RP3,RP1
.org 0x1C51
    LDI16 RP1,0xA000 ; fs.c:73      LDI16 RP1,0xA000
.org 0x1C55
    CMP16 RP3,RP1 ; fs.c:74      CMP16 RP3,RP1
.org 0x1C57
    BHS +3 ; fs.c:75      BHS +3
.org 0x1C59
    JMP 0x4430 ; fs.c:76      JMP __frame_fault
.org 0x1C5C
    LDI16 RP1,0x0006 ; fs.c:77      LDI16 RP1,6
.org 0x1C60
    ADD16 RP3,RP1 ; fs.c:78      ADD16 RP3,RP1
.org 0x1C62
    RET ; fs.c:79      RET
.org 0x1C63
    LDI16 RP1,0x0038 ; fs.c:83      LDI16 RP1,56
.org 0x1C67
    SUB16 RP3,RP1 ; fs.c:84      SUB16 RP3,RP1
.org 0x1C69
    LDI16 RP1,0xA000 ; fs.c:85      LDI16 RP1,0xA000
.org 0x1C6D
    CMP16 RP3,RP1 ; fs.c:86      CMP16 RP3,RP1
.org 0x1C6F
    BHS +3 ; fs.c:87      BHS +3
.org 0x1C71
    JMP 0x4430 ; fs.c:88      JMP __frame_fault
.org 0x1C74
    LDI16 RP0,0x0000 ; fs.c:98      LDI16 RP0,0x0000
.org 0x1C78
    LDI R1,0x00 ; fs.c:99      LDI R1,0
.org 0x1C7B
    ST [0x8410],R0 ; fs.c:100      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x1C7F
    LDI16 RP0,0x0003 ; fs.c:101      LDI16 RP0,0x0003
.org 0x1C83
    MOV16 RP2,RP0 ; fs.c:102      MOV16 RP2,RP0
.org 0x1C85
    LDI16 RP0,0x0018 ; fs.c:103      LDI16 RP0,24
.org 0x1C89
    ADD16 RP0,RP3 ; fs.c:104      ADD16 RP0,RP3
.org 0x1C8B
    STX16 [RP0],RP2 ; fs.c:105      STX16 [RP0],RP2
.org 0x1C8D
    LDI16 RP1,0x0000 ; fs.c:106      LDI16 RP1,0
.org 0x1C91
    TEST R5,R5 ; fs.c:107      TEST R5,R5
.org 0x1C93
    BPL +4 ; fs.c:108      BPL +4
.org 0x1C95
    LDI16 RP1,0xFFFF ; fs.c:109      LDI16 RP1,65535
.org 0x1C99
    STXI16 [RP0+2],RP1 ; fs.c:110      STXI16 [RP0+2],RP1
.org 0x1C9C
    LDI16 RP1,0x8421 ; fs.c:111      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x1CA0
    CALL 0x4433 ; fs.c:112      CALL __os_copy4
.org 0x1CA3
    LDI16 RP0,0x0000 ; fs.c:113      LDI16 RP0,0x0000
.org 0x1CA7
    LDI R1,0x00 ; fs.c:114      LDI R1,0
.org 0x1CAA
    ST [0x8831],R0 ; fs.c:115      ST [g_cache_valid_2081+0],R0
.org 0x1CAE
    CALL 0x0FA3 ; fs.c:117      CALL c_61686E385F73645F696E6974
.org 0x1CB1
    STXI16 [RP3+0],RP0 ; fs.c:118      STXI16 [RP3+0],RP0
.org 0x1CB4
    LDXI16 RP0,[RP3+0] ; fs.c:119      LDXI16 RP0,[RP3+0]
.org 0x1CB7
    OR R0,R1 ; fs.c:120      OR R0,R1
.org 0x1CB9
    BEQ +6 ; fs.c:121      BEQ L_11
.org 0x1CBB
    LDXI16 RP0,[RP3+0] ; fs.c:123      LDXI16 RP0,[RP3+0]
.org 0x1CBE
    JMP 0x27D8 ; fs.c:124      JMP L_1
.org 0x1CC1
    LDI16 RP0,0x0000 ; fs.c:127      LDI16 RP0,0x0000
.org 0x1CC5
    PUSH16 RP0 ; fs.c:128      PUSH16 RP0
.org 0x1CC7
    CALL 0x0FAC ; fs.c:129      CALL c_61686E385F73645F6361706163697479
.org 0x1CCA
    ADJSP +2 ; fs.c:130      ADJSP +2
.org 0x1CCC
    MOV16 RP2,RP0 ; fs.c:131      MOV16 RP2,RP0
.org 0x1CCE
    LDI16 RP0,0x0018 ; fs.c:132      LDI16 RP0,24
.org 0x1CD2
    ADD16 RP0,RP3 ; fs.c:133      ADD16 RP0,RP3
.org 0x1CD4
    STX16 [RP0],RP2 ; fs.c:134      STX16 [RP0],RP2
.org 0x1CD6
    LDI16 RP1,0x0000 ; fs.c:135      LDI16 RP1,0
.org 0x1CDA
    STXI16 [RP0+2],RP1 ; fs.c:136      STXI16 [RP0+2],RP1
.org 0x1CDD
    PUSH16 RP0 ; fs.c:137      PUSH16 RP0
.org 0x1CDF
    LDI16 RP0,0x0001 ; fs.c:138      LDI16 RP0,0x0001
.org 0x1CE3
    PUSH16 RP0 ; fs.c:139      PUSH16 RP0
.org 0x1CE5
    CALL 0x0FAC ; fs.c:140      CALL c_61686E385F73645F6361706163697479
.org 0x1CE8
    ADJSP +2 ; fs.c:141      ADJSP +2
.org 0x1CEA
    MOV16 RP2,RP0 ; fs.c:142      MOV16 RP2,RP0
.org 0x1CEC
    LDI16 RP0,0x001C ; fs.c:143      LDI16 RP0,28
.org 0x1CF0
    ADD16 RP0,RP3 ; fs.c:144      ADD16 RP0,RP3
.org 0x1CF2
    STX16 [RP0],RP2 ; fs.c:145      STX16 [RP0],RP2
.org 0x1CF4
    LDI16 RP1,0x0000 ; fs.c:146      LDI16 RP1,0
.org 0x1CF8
    STXI16 [RP0+2],RP1 ; fs.c:147      STXI16 [RP0+2],RP1
.org 0x1CFB
    LDI R5,0x00 ; fs.c:148      LDI R5,0
.org 0x1CFE
    LDXI R4,[RP0+1] ; fs.c:149      LDXI R4,[RP0+1]
.org 0x1D01
    STXI [RP0+3],R4 ; fs.c:150      STXI [RP0+3],R4
.org 0x1D04
    LDXI R4,[RP0+0] ; fs.c:151      LDXI R4,[RP0+0]
.org 0x1D07
    STXI [RP0+2],R4 ; fs.c:152      STXI [RP0+2],R4
.org 0x1D0A
    STXI [RP0+1],R5 ; fs.c:153      STXI [RP0+1],R5
.org 0x1D0D
    STXI [RP0+0],R5 ; fs.c:154      STXI [RP0+0],R5
.org 0x1D10
    MOV16 RP1,RP0 ; fs.c:155      MOV16 RP1,RP0
.org 0x1D12
    POP16 RP0 ; fs.c:156      POP16 RP0
.org 0x1D14
    PUSH16 RP3 ; fs.c:157      PUSH16 RP3
.org 0x1D16
    LDXI16 RP2,[RP0+0] ; fs.c:158      LDXI16 RP2,[RP0+0]
.org 0x1D19
    LDXI16 RP3,[RP1+0] ; fs.c:159      LDXI16 RP3,[RP1+0]
.org 0x1D1C
    OR R4,R6 ; fs.c:160      OR R4,R6
.org 0x1D1E
    OR R5,R7 ; fs.c:161      OR R5,R7
.org 0x1D20
    STXI16 [RP0+0],RP2 ; fs.c:162      STXI16 [RP0+0],RP2
.org 0x1D23
    LDXI16 RP2,[RP0+2] ; fs.c:163      LDXI16 RP2,[RP0+2]
.org 0x1D26
    LDXI16 RP3,[RP1+2] ; fs.c:164      LDXI16 RP3,[RP1+2]
.org 0x1D29
    OR R4,R6 ; fs.c:165      OR R4,R6
.org 0x1D2B
    OR R5,R7 ; fs.c:166      OR R5,R7
.org 0x1D2D
    STXI16 [RP0+2],RP2 ; fs.c:167      STXI16 [RP0+2],RP2
.org 0x1D30
    POP16 RP3 ; fs.c:168      POP16 RP3
.org 0x1D32
    LDI16 RP1,0x000C ; fs.c:169      LDI16 RP1,12
.org 0x1D36
    ADD16 RP1,RP3 ; fs.c:170      ADD16 RP1,RP3
.org 0x1D38
    CALL 0x4433 ; fs.c:171      CALL __os_copy4
.org 0x1D3B
    LDI16 RP0,0x0000 ; fs.c:173      LDI16 RP0,0x0000
.org 0x1D3F
    MOV16 RP2,RP0 ; fs.c:174      MOV16 RP2,RP0
.org 0x1D41
    LDI16 RP0,0x0018 ; fs.c:175      LDI16 RP0,24
.org 0x1D45
    ADD16 RP0,RP3 ; fs.c:176      ADD16 RP0,RP3
.org 0x1D47
    STX16 [RP0],RP2 ; fs.c:177      STX16 [RP0],RP2
.org 0x1D49
    LDI16 RP1,0x0000 ; fs.c:178      LDI16 RP1,0
.org 0x1D4D
    TEST R5,R5 ; fs.c:179      TEST R5,R5
.org 0x1D4F
    BPL +4 ; fs.c:180      BPL +4
.org 0x1D51
    LDI16 RP1,0xFFFF ; fs.c:181      LDI16 RP1,65535
.org 0x1D55
    STXI16 [RP0+2],RP1 ; fs.c:182      STXI16 [RP0+2],RP1
.org 0x1D58
    LDXI16 RP1,[RP0+0] ; fs.c:183      LDXI16 RP1,[RP0+0]
.org 0x1D5B
    PUSH16 RP1 ; fs.c:184      PUSH16 RP1
.org 0x1D5D
    LDXI16 RP1,[RP0+2] ; fs.c:185      LDXI16 RP1,[RP0+2]
.org 0x1D60
    PUSH16 RP1 ; fs.c:186      PUSH16 RP1
.org 0x1D62
    LDI16 RP0,0x8010 ; fs.c:187      LDI16 RP0,c_736563746F72
.org 0x1D66
    PUSH16 RP0 ; fs.c:188      PUSH16 RP0
.org 0x1D68
    CALL 0x2CE5 ; fs.c:189      CALL c_726561645F736563746F72
.org 0x1D6B
    ADJSP +6 ; fs.c:190      ADJSP +6
.org 0x1D6D
    STXI16 [RP3+0],RP0 ; fs.c:191      STXI16 [RP3+0],RP0
.org 0x1D70
    LDXI16 RP0,[RP3+0] ; fs.c:192      LDXI16 RP0,[RP3+0]
.org 0x1D73
    OR R0,R1 ; fs.c:193      OR R0,R1
.org 0x1D75
    BEQ +6 ; fs.c:194      BEQ L_13
.org 0x1D77
    LDXI16 RP0,[RP3+0] ; fs.c:196      LDXI16 RP0,[RP3+0]
.org 0x1D7A
    JMP 0x27D8 ; fs.c:197      JMP L_1
.org 0x1D7D
    LDI16 RP0,0x8010 ; fs.c:200      LDI16 RP0,c_736563746F72
.org 0x1D81
    LDI16 RP1,0x01FE ; fs.c:201      LDI16 RP1,0x01FE
.org 0x1D85
    ADD16 RP0,RP1 ; fs.c:202      ADD16 RP0,RP1
.org 0x1D87
    PUSH16 RP0 ; fs.c:203      PUSH16 RP0
.org 0x1D89
    CALL 0x29C0 ; fs.c:204      CALL c_6765743136
.org 0x1D8C
    ADJSP +2 ; fs.c:205      ADJSP +2
.org 0x1D8E
    LDI16 RP1,0xAA55 ; fs.c:206      LDI16 RP1,0xAA55
.org 0x1D92
    CMP16 RP0,RP1 ; fs.c:207      CMP16 RP0,RP1
.org 0x1D94
    BNE +82 ; fs.c:208      BNE L_17
.org 0x1D96
    LDI16 RP0,0x8010 ; fs.c:210      LDI16 RP0,c_736563746F72
.org 0x1D9A
    LDI16 RP1,0x01C2 ; fs.c:211      LDI16 RP1,0x01C2
.org 0x1D9E
    ADD16 RP0,RP1 ; fs.c:212      ADD16 RP0,RP1
.org 0x1DA0
    LDX R0,[RP0] ; fs.c:213      LDX R0,[RP0]
.org 0x1DA2
    LDI R1,0x00 ; fs.c:214      LDI R1,0
.org 0x1DA5
    LDI16 RP1,0x000B ; fs.c:215      LDI16 RP1,0x000B
.org 0x1DA9
    CMP16 RP0,RP1 ; fs.c:216      CMP16 RP0,RP1
.org 0x1DAB
    BEQ +43 ; fs.c:217      BEQ L_19
.org 0x1DAD
    LDI16 RP0,0x8010 ; fs.c:219      LDI16 RP0,c_736563746F72
.org 0x1DB1
    LDI16 RP1,0x01C2 ; fs.c:220      LDI16 RP1,0x01C2
.org 0x1DB5
    ADD16 RP0,RP1 ; fs.c:221      ADD16 RP0,RP1
.org 0x1DB7
    LDX R0,[RP0] ; fs.c:222      LDX R0,[RP0]
.org 0x1DB9
    LDI R1,0x00 ; fs.c:223      LDI R1,0
.org 0x1DBC
    LDI16 RP1,0x000C ; fs.c:224      LDI16 RP1,0x000C
.org 0x1DC0
    CMP16 RP0,RP1 ; fs.c:225      CMP16 RP0,RP1
.org 0x1DC2
    LDI16 RP0,0x0001 ; fs.c:226      LDI16 RP0,1
.org 0x1DC6
    BNE +4 ; fs.c:227      BNE +4
.org 0x1DC8
    LDI16 RP0,0x0000 ; fs.c:228      LDI16 RP0,0
.org 0x1DCC
    OR R0,R1 ; fs.c:229      OR R0,R1
.org 0x1DCE
    LDI16 RP0,0x0000 ; fs.c:230      LDI16 RP0,0
.org 0x1DD2
    BEQ +2 ; fs.c:231      BEQ +2
.org 0x1DD4
    INC16 RP0 ; fs.c:232      INC16 RP0
.org 0x1DD6
    JR +4 ; fs.c:233      JR L_20
.org 0x1DD8
    LDI16 RP0,0x0000 ; fs.c:235      LDI16 RP0,0
.org 0x1DDC
    OR R0,R1 ; fs.c:237      OR R0,R1
.org 0x1DDE
    LDI16 RP0,0x0000 ; fs.c:238      LDI16 RP0,0
.org 0x1DE2
    BEQ +2 ; fs.c:239      BEQ +2
.org 0x1DE4
    INC16 RP0 ; fs.c:240      INC16 RP0
.org 0x1DE6
    JR +4 ; fs.c:241      JR L_18
.org 0x1DE8
    LDI16 RP0,0x0001 ; fs.c:243      LDI16 RP0,1
.org 0x1DEC
    OR R0,R1 ; fs.c:245      OR R0,R1
.org 0x1DEE
    BEQ +7 ; fs.c:246      BEQ L_15
.org 0x1DF0
    LDI16 RP0,0x7201 ; fs.c:248      LDI16 RP0,0x7201
.org 0x1DF4
    JMP 0x27D8 ; fs.c:249      JMP L_1
.org 0x1DF7
    LDI16 RP0,0x0018 ; fs.c:252      LDI16 RP0,24
.org 0x1DFB
    ADD16 RP0,RP3 ; fs.c:253      ADD16 RP0,RP3
.org 0x1DFD
    PUSH16 RP0 ; fs.c:254      PUSH16 RP0
.org 0x1DFF
    LDI16 RP0,0x8010 ; fs.c:255      LDI16 RP0,c_736563746F72
.org 0x1E03
    LDI16 RP1,0x01C6 ; fs.c:256      LDI16 RP1,0x01C6
.org 0x1E07
    ADD16 RP0,RP1 ; fs.c:257      ADD16 RP0,RP1
.org 0x1E09
    PUSH16 RP0 ; fs.c:258      PUSH16 RP0
.org 0x1E0B
    CALL 0x27DF ; fs.c:259      CALL c_6765743332
.org 0x1E0E
    ADJSP +4 ; fs.c:260      ADJSP +4
.org 0x1E10
    LDI16 RP0,0x0018 ; fs.c:261      LDI16 RP0,24
.org 0x1E14
    ADD16 RP0,RP3 ; fs.c:262      ADD16 RP0,RP3
.org 0x1E16
    LDI16 RP1,0x0004 ; fs.c:263      LDI16 RP1,4
.org 0x1E1A
    ADD16 RP1,RP3 ; fs.c:264      ADD16 RP1,RP3
.org 0x1E1C
    CALL 0x4433 ; fs.c:265      CALL __os_copy4
.org 0x1E1F
    LDI16 RP0,0x0018 ; fs.c:266      LDI16 RP0,24
.org 0x1E23
    ADD16 RP0,RP3 ; fs.c:267      ADD16 RP0,RP3
.org 0x1E25
    PUSH16 RP0 ; fs.c:268      PUSH16 RP0
.org 0x1E27
    LDI16 RP0,0x8010 ; fs.c:269      LDI16 RP0,c_736563746F72
.org 0x1E2B
    LDI16 RP1,0x01CA ; fs.c:270      LDI16 RP1,0x01CA
.org 0x1E2F
    ADD16 RP0,RP1 ; fs.c:271      ADD16 RP0,RP1
.org 0x1E31
    PUSH16 RP0 ; fs.c:272      PUSH16 RP0
.org 0x1E33
    CALL 0x27DF ; fs.c:273      CALL c_6765743332
.org 0x1E36
    ADJSP +4 ; fs.c:274      ADJSP +4
.org 0x1E38
    LDI16 RP0,0x0018 ; fs.c:275      LDI16 RP0,24
.org 0x1E3C
    ADD16 RP0,RP3 ; fs.c:276      ADD16 RP0,RP3
.org 0x1E3E
    LDI16 RP1,0x0010 ; fs.c:277      LDI16 RP1,16
.org 0x1E42
    ADD16 RP1,RP3 ; fs.c:278      ADD16 RP1,RP3
.org 0x1E44
    CALL 0x4433 ; fs.c:279      CALL __os_copy4
.org 0x1E47
    LDI16 RP0,0x0004 ; fs.c:281      LDI16 RP0,4
.org 0x1E4B
    ADD16 RP0,RP3 ; fs.c:282      ADD16 RP0,RP3
.org 0x1E4D
    LDI16 RP1,0x0018 ; fs.c:283      LDI16 RP1,24
.org 0x1E51
    ADD16 RP1,RP3 ; fs.c:284      ADD16 RP1,RP3
.org 0x1E53
    CALL 0x4433 ; fs.c:285      CALL __os_copy4
.org 0x1E56
    MOV16 RP0,RP1 ; fs.c:286      MOV16 RP0,RP1
.org 0x1E58
    PUSH16 RP0 ; fs.c:287      PUSH16 RP0
.org 0x1E5A
    LDI16 RP0,0x0040 ; fs.c:288      LDI16 RP0,0x0040
.org 0x1E5E
    MOV16 RP2,RP0 ; fs.c:289      MOV16 RP2,RP0
.org 0x1E60
    LDI16 RP0,0x001C ; fs.c:290      LDI16 RP0,28
.org 0x1E64
    ADD16 RP0,RP3 ; fs.c:291      ADD16 RP0,RP3
.org 0x1E66
    STX16 [RP0],RP2 ; fs.c:292      STX16 [RP0],RP2
.org 0x1E68
    LDI16 RP1,0x0000 ; fs.c:293      LDI16 RP1,0
.org 0x1E6C
    TEST R5,R5 ; fs.c:294      TEST R5,R5
.org 0x1E6E
    BPL +4 ; fs.c:295      BPL +4
.org 0x1E70
    LDI16 RP1,0xFFFF ; fs.c:296      LDI16 RP1,65535
.org 0x1E74
    STXI16 [RP0+2],RP1 ; fs.c:297      STXI16 [RP0+2],RP1
.org 0x1E77
    MOV16 RP1,RP0 ; fs.c:298      MOV16 RP1,RP0
.org 0x1E79
    POP16 RP0 ; fs.c:299      POP16 RP0
.org 0x1E7B
    PUSH16 RP3 ; fs.c:300      PUSH16 RP3
.org 0x1E7D
    LDXI16 RP2,[RP0+2] ; fs.c:301      LDXI16 RP2,[RP0+2]
.org 0x1E80
    LDXI16 RP3,[RP1+2] ; fs.c:302      LDXI16 RP3,[RP1+2]
.org 0x1E83
    CMP16 RP2,RP3 ; fs.c:303      CMP16 RP2,RP3
.org 0x1E85
    BLO +16 ; fs.c:304      BLO L_27
.org 0x1E87
    BNE +20 ; fs.c:305      BNE L_28
.org 0x1E89
    LDXI16 RP2,[RP0+0] ; fs.c:306      LDXI16 RP2,[RP0+0]
.org 0x1E8C
    LDXI16 RP3,[RP1+0] ; fs.c:307      LDXI16 RP3,[RP1+0]
.org 0x1E8F
    CMP16 RP2,RP3 ; fs.c:308      CMP16 RP2,RP3
.org 0x1E91
    BLO +4 ; fs.c:309      BLO L_27
.org 0x1E93
    BNE +8 ; fs.c:310      BNE L_28
.org 0x1E95
    JR +12 ; fs.c:311      JR L_29
.org 0x1E97
    LDI16 RP0,0x0001 ; fs.c:313      LDI16 RP0,1
.org 0x1E9B
    JR +10 ; fs.c:314      JR L_30
.org 0x1E9D
    LDI16 RP0,0x0000 ; fs.c:316      LDI16 RP0,0
.org 0x1EA1
    JR +4 ; fs.c:317      JR L_30
.org 0x1EA3
    LDI16 RP0,0x0000 ; fs.c:319      LDI16 RP0,0
.org 0x1EA7
    POP16 RP3 ; fs.c:321      POP16 RP3
.org 0x1EA9
    OR R0,R1 ; fs.c:322      OR R0,R1
.org 0x1EAB
    BNE +98 ; fs.c:323      BNE L_25
.org 0x1EAD
    LDI16 RP0,0x0004 ; fs.c:325      LDI16 RP0,4
.org 0x1EB1
    ADD16 RP0,RP3 ; fs.c:326      ADD16 RP0,RP3
.org 0x1EB3
    LDI16 RP1,0x0020 ; fs.c:327      LDI16 RP1,32
.org 0x1EB7
    ADD16 RP1,RP3 ; fs.c:328      ADD16 RP1,RP3
.org 0x1EB9
    CALL 0x4433 ; fs.c:329      CALL __os_copy4
.org 0x1EBC
    MOV16 RP0,RP1 ; fs.c:330      MOV16 RP0,RP1
.org 0x1EBE
    PUSH16 RP0 ; fs.c:331      PUSH16 RP0
.org 0x1EC0
    LDI16 RP0,0x000C ; fs.c:332      LDI16 RP0,12
.org 0x1EC4
    ADD16 RP0,RP3 ; fs.c:333      ADD16 RP0,RP3
.org 0x1EC6
    LDI16 RP1,0x0024 ; fs.c:334      LDI16 RP1,36
.org 0x1ECA
    ADD16 RP1,RP3 ; fs.c:335      ADD16 RP1,RP3
.org 0x1ECC
    CALL 0x4433 ; fs.c:336      CALL __os_copy4
.org 0x1ECF
    MOV16 RP0,RP1 ; fs.c:337      MOV16 RP0,RP1
.org 0x1ED1
    MOV16 RP1,RP0 ; fs.c:338      MOV16 RP1,RP0
.org 0x1ED3
    POP16 RP0 ; fs.c:339      POP16 RP0
.org 0x1ED5
    PUSH16 RP3 ; fs.c:340      PUSH16 RP3
.org 0x1ED7
    LDXI16 RP2,[RP0+2] ; fs.c:341      LDXI16 RP2,[RP0+2]
.org 0x1EDA
    LDXI16 RP3,[RP1+2] ; fs.c:342      LDXI16 RP3,[RP1+2]
.org 0x1EDD
    CMP16 RP2,RP3 ; fs.c:343      CMP16 RP2,RP3
.org 0x1EDF
    BLO +16 ; fs.c:344      BLO L_31
.org 0x1EE1
    BNE +20 ; fs.c:345      BNE L_32
.org 0x1EE3
    LDXI16 RP2,[RP0+0] ; fs.c:346      LDXI16 RP2,[RP0+0]
.org 0x1EE6
    LDXI16 RP3,[RP1+0] ; fs.c:347      LDXI16 RP3,[RP1+0]
.org 0x1EE9
    CMP16 RP2,RP3 ; fs.c:348      CMP16 RP2,RP3
.org 0x1EEB
    BLO +4 ; fs.c:349      BLO L_31
.org 0x1EED
    BNE +8 ; fs.c:350      BNE L_32
.org 0x1EEF
    JR +12 ; fs.c:351      JR L_33
.org 0x1EF1
    LDI16 RP0,0x0000 ; fs.c:353      LDI16 RP0,0
.org 0x1EF5
    JR +10 ; fs.c:354      JR L_34
.org 0x1EF7
    LDI16 RP0,0x0001 ; fs.c:356      LDI16 RP0,1
.org 0x1EFB
    JR +4 ; fs.c:357      JR L_34
.org 0x1EFD
    LDI16 RP0,0x0001 ; fs.c:359      LDI16 RP0,1
.org 0x1F01
    POP16 RP3 ; fs.c:361      POP16 RP3
.org 0x1F03
    OR R0,R1 ; fs.c:362      OR R0,R1
.org 0x1F05
    LDI16 RP0,0x0000 ; fs.c:363      LDI16 RP0,0
.org 0x1F09
    BEQ +2 ; fs.c:364      BEQ +2
.org 0x1F0B
    INC16 RP0 ; fs.c:365      INC16 RP0
.org 0x1F0D
    JR +4 ; fs.c:366      JR L_26
.org 0x1F0F
    LDI16 RP0,0x0001 ; fs.c:368      LDI16 RP0,1
.org 0x1F13
    OR R0,R1 ; fs.c:370      OR R0,R1
.org 0x1F15
    BEQ +3 ; fs.c:371      BEQ +3
.org 0x1F17
    JMP 0x1FAD ; fs.c:372      JMP L_23
.org 0x1F1A
    LDI16 RP0,0x0010 ; fs.c:373      LDI16 RP0,16
.org 0x1F1E
    ADD16 RP0,RP3 ; fs.c:374      ADD16 RP0,RP3
.org 0x1F20
    LDI16 RP1,0x0028 ; fs.c:375      LDI16 RP1,40
.org 0x1F24
    ADD16 RP1,RP3 ; fs.c:376      ADD16 RP1,RP3
.org 0x1F26
    CALL 0x4433 ; fs.c:377      CALL __os_copy4
.org 0x1F29
    MOV16 RP0,RP1 ; fs.c:378      MOV16 RP0,RP1
.org 0x1F2B
    PUSH16 RP0 ; fs.c:379      PUSH16 RP0
.org 0x1F2D
    LDI16 RP0,0x000C ; fs.c:380      LDI16 RP0,12
.org 0x1F31
    ADD16 RP0,RP3 ; fs.c:381      ADD16 RP0,RP3
.org 0x1F33
    LDI16 RP1,0x002C ; fs.c:382      LDI16 RP1,44
.org 0x1F37
    ADD16 RP1,RP3 ; fs.c:383      ADD16 RP1,RP3
.org 0x1F39
    CALL 0x4433 ; fs.c:384      CALL __os_copy4
.org 0x1F3C
    MOV16 RP0,RP1 ; fs.c:385      MOV16 RP0,RP1
.org 0x1F3E
    PUSH16 RP0 ; fs.c:386      PUSH16 RP0
.org 0x1F40
    LDI16 RP0,0x0004 ; fs.c:387      LDI16 RP0,4
.org 0x1F44
    ADD16 RP0,RP3 ; fs.c:388      ADD16 RP0,RP3
.org 0x1F46
    LDI16 RP1,0x0030 ; fs.c:389      LDI16 RP1,48
.org 0x1F4A
    ADD16 RP1,RP3 ; fs.c:390      ADD16 RP1,RP3
.org 0x1F4C
    CALL 0x4433 ; fs.c:391      CALL __os_copy4
.org 0x1F4F
    MOV16 RP0,RP1 ; fs.c:392      MOV16 RP0,RP1
.org 0x1F51
    MOV16 RP1,RP0 ; fs.c:393      MOV16 RP1,RP0
.org 0x1F53
    POP16 RP0 ; fs.c:394      POP16 RP0
.org 0x1F55
    PUSH16 RP3 ; fs.c:395      PUSH16 RP3
.org 0x1F57
    LDXI16 RP2,[RP0+0] ; fs.c:396      LDXI16 RP2,[RP0+0]
.org 0x1F5A
    LDXI16 RP3,[RP1+0] ; fs.c:397      LDXI16 RP3,[RP1+0]
.org 0x1F5D
    SUB16 RP2,RP3 ; fs.c:398      SUB16 RP2,RP3
.org 0x1F5F
    STXI16 [RP0+0],RP2 ; fs.c:399      STXI16 [RP0+0],RP2
.org 0x1F62
    LDXI16 RP2,[RP0+2] ; fs.c:400      LDXI16 RP2,[RP0+2]
.org 0x1F65
    LDXI16 RP3,[RP1+2] ; fs.c:401      LDXI16 RP3,[RP1+2]
.org 0x1F68
    SBC16 RP2,RP3 ; fs.c:402      SBC16 RP2,RP3
.org 0x1F6A
    STXI16 [RP0+2],RP2 ; fs.c:403      STXI16 [RP0+2],RP2
.org 0x1F6D
    POP16 RP3 ; fs.c:404      POP16 RP3
.org 0x1F6F
    MOV16 RP1,RP0 ; fs.c:405      MOV16 RP1,RP0
.org 0x1F71
    POP16 RP0 ; fs.c:406      POP16 RP0
.org 0x1F73
    PUSH16 RP3 ; fs.c:407      PUSH16 RP3
.org 0x1F75
    LDXI16 RP2,[RP0+2] ; fs.c:408      LDXI16 RP2,[RP0+2]
.org 0x1F78
    LDXI16 RP3,[RP1+2] ; fs.c:409      LDXI16 RP3,[RP1+2]
.org 0x1F7B
    CMP16 RP2,RP3 ; fs.c:410      CMP16 RP2,RP3
.org 0x1F7D
    BLO +16 ; fs.c:411      BLO L_35
.org 0x1F7F
    BNE +20 ; fs.c:412      BNE L_36
.org 0x1F81
    LDXI16 RP2,[RP0+0] ; fs.c:413      LDXI16 RP2,[RP0+0]
.org 0x1F84
    LDXI16 RP3,[RP1+0] ; fs.c:414      LDXI16 RP3,[RP1+0]
.org 0x1F87
    CMP16 RP2,RP3 ; fs.c:415      CMP16 RP2,RP3
.org 0x1F89
    BLO +4 ; fs.c:416      BLO L_35
.org 0x1F8B
    BNE +8 ; fs.c:417      BNE L_36
.org 0x1F8D
    JR +12 ; fs.c:418      JR L_37
.org 0x1F8F
    LDI16 RP0,0x0000 ; fs.c:420      LDI16 RP0,0
.org 0x1F93
    JR +10 ; fs.c:421      JR L_38
.org 0x1F95
    LDI16 RP0,0x0001 ; fs.c:423      LDI16 RP0,1
.org 0x1F99
    JR +4 ; fs.c:424      JR L_38
.org 0x1F9B
    LDI16 RP0,0x0000 ; fs.c:426      LDI16 RP0,0
.org 0x1F9F
    POP16 RP3 ; fs.c:428      POP16 RP3
.org 0x1FA1
    OR R0,R1 ; fs.c:429      OR R0,R1
.org 0x1FA3
    LDI16 RP0,0x0000 ; fs.c:430      LDI16 RP0,0
.org 0x1FA7
    BEQ +2 ; fs.c:431      BEQ +2
.org 0x1FA9
    INC16 RP0 ; fs.c:432      INC16 RP0
.org 0x1FAB
    JR +4 ; fs.c:433      JR L_24
.org 0x1FAD
    LDI16 RP0,0x0001 ; fs.c:435      LDI16 RP0,1
.org 0x1FB1
    OR R0,R1 ; fs.c:437      OR R0,R1
.org 0x1FB3
    BEQ +7 ; fs.c:438      BEQ L_21
.org 0x1FB5
    LDI16 RP0,0x7201 ; fs.c:440      LDI16 RP0,0x7201
.org 0x1FB9
    JMP 0x27D8 ; fs.c:441      JMP L_1
.org 0x1FBC
    LDI16 RP0,0x0004 ; fs.c:444      LDI16 RP0,4
.org 0x1FC0
    ADD16 RP0,RP3 ; fs.c:445      ADD16 RP0,RP3
.org 0x1FC2
    LDI16 RP1,0x0018 ; fs.c:446      LDI16 RP1,24
.org 0x1FC6
    ADD16 RP1,RP3 ; fs.c:447      ADD16 RP1,RP3
.org 0x1FC8
    CALL 0x4433 ; fs.c:448      CALL __os_copy4
.org 0x1FCB
    MOV16 RP0,RP1 ; fs.c:449      MOV16 RP0,RP1
.org 0x1FCD
    LDXI16 RP1,[RP0+0] ; fs.c:450      LDXI16 RP1,[RP0+0]
.org 0x1FD0
    PUSH16 RP1 ; fs.c:451      PUSH16 RP1
.org 0x1FD2
    LDXI16 RP1,[RP0+2] ; fs.c:452      LDXI16 RP1,[RP0+2]
.org 0x1FD5
    PUSH16 RP1 ; fs.c:453      PUSH16 RP1
.org 0x1FD7
    LDI16 RP0,0x8010 ; fs.c:454      LDI16 RP0,c_736563746F72
.org 0x1FDB
    PUSH16 RP0 ; fs.c:455      PUSH16 RP0
.org 0x1FDD
    CALL 0x2CE5 ; fs.c:456      CALL c_726561645F736563746F72
.org 0x1FE0
    ADJSP +6 ; fs.c:457      ADJSP +6
.org 0x1FE2
    STXI16 [RP3+0],RP0 ; fs.c:458      STXI16 [RP3+0],RP0
.org 0x1FE5
    LDXI16 RP0,[RP3+0] ; fs.c:459      LDXI16 RP0,[RP3+0]
.org 0x1FE8
    OR R0,R1 ; fs.c:460      OR R0,R1
.org 0x1FEA
    BEQ +6 ; fs.c:461      BEQ L_39
.org 0x1FEC
    LDXI16 RP0,[RP3+0] ; fs.c:463      LDXI16 RP0,[RP3+0]
.org 0x1FEF
    JMP 0x27D8 ; fs.c:464      JMP L_1
.org 0x1FF2
    LDI16 RP0,0x8010 ; fs.c:467      LDI16 RP0,c_736563746F72
.org 0x1FF6
    LDI16 RP1,0x01FE ; fs.c:468      LDI16 RP1,0x01FE
.org 0x1FFA
    ADD16 RP0,RP1 ; fs.c:469      ADD16 RP0,RP1
.org 0x1FFC
    PUSH16 RP0 ; fs.c:470      PUSH16 RP0
.org 0x1FFE
    CALL 0x29C0 ; fs.c:471      CALL c_6765743136
.org 0x2001
    ADJSP +2 ; fs.c:472      ADJSP +2
.org 0x2003
    LDI16 RP1,0xAA55 ; fs.c:473      LDI16 RP1,0xAA55
.org 0x2007
    CMP16 RP0,RP1 ; fs.c:474      CMP16 RP0,RP1
.org 0x2009
    BNE +45 ; fs.c:475      BNE L_59
.org 0x200B
    LDI16 RP0,0x8010 ; fs.c:477      LDI16 RP0,c_736563746F72
.org 0x200F
    LDI16 RP1,0x000B ; fs.c:478      LDI16 RP1,0x000B
.org 0x2013
    ADD16 RP0,RP1 ; fs.c:479      ADD16 RP0,RP1
.org 0x2015
    PUSH16 RP0 ; fs.c:480      PUSH16 RP0
.org 0x2017
    CALL 0x29C0 ; fs.c:481      CALL c_6765743136
.org 0x201A
    ADJSP +2 ; fs.c:482      ADJSP +2
.org 0x201C
    LDI16 RP1,0x0200 ; fs.c:483      LDI16 RP1,0x0200
.org 0x2020
    CMP16 RP0,RP1 ; fs.c:484      CMP16 RP0,RP1
.org 0x2022
    LDI16 RP0,0x0001 ; fs.c:485      LDI16 RP0,1
.org 0x2026
    BNE +4 ; fs.c:486      BNE +4
.org 0x2028
    LDI16 RP0,0x0000 ; fs.c:487      LDI16 RP0,0
.org 0x202C
    OR R0,R1 ; fs.c:488      OR R0,R1
.org 0x202E
    LDI16 RP0,0x0000 ; fs.c:489      LDI16 RP0,0
.org 0x2032
    BEQ +2 ; fs.c:490      BEQ +2
.org 0x2034
    INC16 RP0 ; fs.c:491      INC16 RP0
.org 0x2036
    JR +4 ; fs.c:492      JR L_60
.org 0x2038
    LDI16 RP0,0x0001 ; fs.c:494      LDI16 RP0,1
.org 0x203C
    OR R0,R1 ; fs.c:496      OR R0,R1
.org 0x203E
    BNE +43 ; fs.c:497      BNE L_57
.org 0x2040
    LDI16 RP0,0x8010 ; fs.c:499      LDI16 RP0,c_736563746F72
.org 0x2044
    LDI16 RP1,0x000D ; fs.c:500      LDI16 RP1,0x000D
.org 0x2048
    ADD16 RP0,RP1 ; fs.c:501      ADD16 RP0,RP1
.org 0x204A
    LDX R0,[RP0] ; fs.c:502      LDX R0,[RP0]
.org 0x204C
    LDI R1,0x00 ; fs.c:503      LDI R1,0
.org 0x204F
    LDI16 RP1,0x0001 ; fs.c:504      LDI16 RP1,0x0001
.org 0x2053
    CMP16 RP0,RP1 ; fs.c:505      CMP16 RP0,RP1
.org 0x2055
    LDI16 RP0,0x0001 ; fs.c:506      LDI16 RP0,1
.org 0x2059
    BNE +4 ; fs.c:507      BNE +4
.org 0x205B
    LDI16 RP0,0x0000 ; fs.c:508      LDI16 RP0,0
.org 0x205F
    OR R0,R1 ; fs.c:509      OR R0,R1
.org 0x2061
    LDI16 RP0,0x0000 ; fs.c:510      LDI16 RP0,0
.org 0x2065
    BEQ +2 ; fs.c:511      BEQ +2
.org 0x2067
    INC16 RP0 ; fs.c:512      INC16 RP0
.org 0x2069
    JR +4 ; fs.c:513      JR L_58
.org 0x206B
    LDI16 RP0,0x0001 ; fs.c:515      LDI16 RP0,1
.org 0x206F
    OR R0,R1 ; fs.c:517      OR R0,R1
.org 0x2071
    BNE +43 ; fs.c:518      BNE L_55
.org 0x2073
    LDI16 RP0,0x8010 ; fs.c:520      LDI16 RP0,c_736563746F72
.org 0x2077
    LDI16 RP1,0x0010 ; fs.c:521      LDI16 RP1,0x0010
.org 0x207B
    ADD16 RP0,RP1 ; fs.c:522      ADD16 RP0,RP1
.org 0x207D
    LDX R0,[RP0] ; fs.c:523      LDX R0,[RP0]
.org 0x207F
    LDI R1,0x00 ; fs.c:524      LDI R1,0
.org 0x2082
    LDI16 RP1,0x0002 ; fs.c:525      LDI16 RP1,0x0002
.org 0x2086
    CMP16 RP0,RP1 ; fs.c:526      CMP16 RP0,RP1
.org 0x2088
    LDI16 RP0,0x0001 ; fs.c:527      LDI16 RP0,1
.org 0x208C
    BNE +4 ; fs.c:528      BNE +4
.org 0x208E
    LDI16 RP0,0x0000 ; fs.c:529      LDI16 RP0,0
.org 0x2092
    OR R0,R1 ; fs.c:530      OR R0,R1
.org 0x2094
    LDI16 RP0,0x0000 ; fs.c:531      LDI16 RP0,0
.org 0x2098
    BEQ +2 ; fs.c:532      BEQ +2
.org 0x209A
    INC16 RP0 ; fs.c:533      INC16 RP0
.org 0x209C
    JR +4 ; fs.c:534      JR L_56
.org 0x209E
    LDI16 RP0,0x0001 ; fs.c:536      LDI16 RP0,1
.org 0x20A2
    OR R0,R1 ; fs.c:538      OR R0,R1
.org 0x20A4
    BNE +29 ; fs.c:539      BNE L_53
.org 0x20A6
    LDI16 RP0,0x8010 ; fs.c:541      LDI16 RP0,c_736563746F72
.org 0x20AA
    LDI16 RP1,0x0011 ; fs.c:542      LDI16 RP1,0x0011
.org 0x20AE
    ADD16 RP0,RP1 ; fs.c:543      ADD16 RP0,RP1
.org 0x20B0
    PUSH16 RP0 ; fs.c:544      PUSH16 RP0
.org 0x20B2
    CALL 0x29C0 ; fs.c:545      CALL c_6765743136
.org 0x20B5
    ADJSP +2 ; fs.c:546      ADJSP +2
.org 0x20B7
    OR R0,R1 ; fs.c:547      OR R0,R1
.org 0x20B9
    LDI16 RP0,0x0000 ; fs.c:548      LDI16 RP0,0
.org 0x20BD
    BEQ +2 ; fs.c:549      BEQ +2
.org 0x20BF
    INC16 RP0 ; fs.c:550      INC16 RP0
.org 0x20C1
    JR +4 ; fs.c:551      JR L_54
.org 0x20C3
    LDI16 RP0,0x0001 ; fs.c:553      LDI16 RP0,1
.org 0x20C7
    OR R0,R1 ; fs.c:555      OR R0,R1
.org 0x20C9
    BNE +29 ; fs.c:556      BNE L_51
.org 0x20CB
    LDI16 RP0,0x8010 ; fs.c:558      LDI16 RP0,c_736563746F72
.org 0x20CF
    LDI16 RP1,0x0013 ; fs.c:559      LDI16 RP1,0x0013
.org 0x20D3
    ADD16 RP0,RP1 ; fs.c:560      ADD16 RP0,RP1
.org 0x20D5
    PUSH16 RP0 ; fs.c:561      PUSH16 RP0
.org 0x20D7
    CALL 0x29C0 ; fs.c:562      CALL c_6765743136
.org 0x20DA
    ADJSP +2 ; fs.c:563      ADJSP +2
.org 0x20DC
    OR R0,R1 ; fs.c:564      OR R0,R1
.org 0x20DE
    LDI16 RP0,0x0000 ; fs.c:565      LDI16 RP0,0
.org 0x20E2
    BEQ +2 ; fs.c:566      BEQ +2
.org 0x20E4
    INC16 RP0 ; fs.c:567      INC16 RP0
.org 0x20E6
    JR +4 ; fs.c:568      JR L_52
.org 0x20E8
    LDI16 RP0,0x0001 ; fs.c:570      LDI16 RP0,1
.org 0x20EC
    OR R0,R1 ; fs.c:572      OR R0,R1
.org 0x20EE
    BNE +29 ; fs.c:573      BNE L_49
.org 0x20F0
    LDI16 RP0,0x8010 ; fs.c:575      LDI16 RP0,c_736563746F72
.org 0x20F4
    LDI16 RP1,0x0016 ; fs.c:576      LDI16 RP1,0x0016
.org 0x20F8
    ADD16 RP0,RP1 ; fs.c:577      ADD16 RP0,RP1
.org 0x20FA
    PUSH16 RP0 ; fs.c:578      PUSH16 RP0
.org 0x20FC
    CALL 0x29C0 ; fs.c:579      CALL c_6765743136
.org 0x20FF
    ADJSP +2 ; fs.c:580      ADJSP +2
.org 0x2101
    OR R0,R1 ; fs.c:581      OR R0,R1
.org 0x2103
    LDI16 RP0,0x0000 ; fs.c:582      LDI16 RP0,0
.org 0x2107
    BEQ +2 ; fs.c:583      BEQ +2
.org 0x2109
    INC16 RP0 ; fs.c:584      INC16 RP0
.org 0x210B
    JR +4 ; fs.c:585      JR L_50
.org 0x210D
    LDI16 RP0,0x0001 ; fs.c:587      LDI16 RP0,1
.org 0x2111
    OR R0,R1 ; fs.c:589      OR R0,R1
.org 0x2113
    BNE +29 ; fs.c:590      BNE L_47
.org 0x2115
    LDI16 RP0,0x8010 ; fs.c:592      LDI16 RP0,c_736563746F72
.org 0x2119
    LDI16 RP1,0x002A ; fs.c:593      LDI16 RP1,0x002A
.org 0x211D
    ADD16 RP0,RP1 ; fs.c:594      ADD16 RP0,RP1
.org 0x211F
    PUSH16 RP0 ; fs.c:595      PUSH16 RP0
.org 0x2121
    CALL 0x29C0 ; fs.c:596      CALL c_6765743136
.org 0x2124
    ADJSP +2 ; fs.c:597      ADJSP +2
.org 0x2126
    OR R0,R1 ; fs.c:598      OR R0,R1
.org 0x2128
    LDI16 RP0,0x0000 ; fs.c:599      LDI16 RP0,0
.org 0x212C
    BEQ +2 ; fs.c:600      BEQ +2
.org 0x212E
    INC16 RP0 ; fs.c:601      INC16 RP0
.org 0x2130
    JR +4 ; fs.c:602      JR L_48
.org 0x2132
    LDI16 RP0,0x0001 ; fs.c:604      LDI16 RP0,1
.org 0x2136
    OR R0,R1 ; fs.c:606      OR R0,R1
.org 0x2138
    BNE +35 ; fs.c:607      BNE L_45
.org 0x213A
    LDI16 RP0,0x8010 ; fs.c:609      LDI16 RP0,c_736563746F72
.org 0x213E
    LDI16 RP1,0x0028 ; fs.c:610      LDI16 RP1,0x0028
.org 0x2142
    ADD16 RP0,RP1 ; fs.c:611      ADD16 RP0,RP1
.org 0x2144
    PUSH16 RP0 ; fs.c:612      PUSH16 RP0
.org 0x2146
    CALL 0x29C0 ; fs.c:613      CALL c_6765743136
.org 0x2149
    ADJSP +2 ; fs.c:614      ADJSP +2
.org 0x214B
    ANDI R0,0x80 ; fs.c:615      ANDI R0,128
.org 0x214E
    LDI R1,0x00 ; fs.c:616      LDI R1,0
.org 0x2151
    OR R0,R1 ; fs.c:617      OR R0,R1
.org 0x2153
    LDI16 RP0,0x0000 ; fs.c:618      LDI16 RP0,0
.org 0x2157
    BEQ +2 ; fs.c:619      BEQ +2
.org 0x2159
    INC16 RP0 ; fs.c:620      INC16 RP0
.org 0x215B
    JR +4 ; fs.c:621      JR L_46
.org 0x215D
    LDI16 RP0,0x0001 ; fs.c:623      LDI16 RP0,1
.org 0x2161
    OR R0,R1 ; fs.c:625      OR R0,R1
.org 0x2163
    BEQ +3 ; fs.c:626      BEQ +3
.org 0x2165
    JMP 0x21E4 ; fs.c:627      JMP L_43
.org 0x2168
    LDI16 RP0,0x0018 ; fs.c:628      LDI16 RP0,24
.org 0x216C
    ADD16 RP0,RP3 ; fs.c:629      ADD16 RP0,RP3
.org 0x216E
    PUSH16 RP0 ; fs.c:630      PUSH16 RP0
.org 0x2170
    LDI16 RP0,0x8010 ; fs.c:631      LDI16 RP0,c_736563746F72
.org 0x2174
    LDI16 RP1,0x002C ; fs.c:632      LDI16 RP1,0x002C
.org 0x2178
    ADD16 RP0,RP1 ; fs.c:633      ADD16 RP0,RP1
.org 0x217A
    PUSH16 RP0 ; fs.c:634      PUSH16 RP0
.org 0x217C
    CALL 0x27DF ; fs.c:635      CALL c_6765743332
.org 0x217F
    ADJSP +4 ; fs.c:636      ADJSP +4
.org 0x2181
    LDI16 RP0,0x0018 ; fs.c:637      LDI16 RP0,24
.org 0x2185
    ADD16 RP0,RP3 ; fs.c:638      ADD16 RP0,RP3
.org 0x2187
    PUSH16 RP0 ; fs.c:639      PUSH16 RP0
.org 0x2189
    LDI16 RP0,0x0002 ; fs.c:640      LDI16 RP0,0x0002
.org 0x218D
    MOV16 RP2,RP0 ; fs.c:641      MOV16 RP2,RP0
.org 0x218F
    LDI16 RP0,0x001C ; fs.c:642      LDI16 RP0,28
.org 0x2193
    ADD16 RP0,RP3 ; fs.c:643      ADD16 RP0,RP3
.org 0x2195
    STX16 [RP0],RP2 ; fs.c:644      STX16 [RP0],RP2
.org 0x2197
    LDI16 RP1,0x0000 ; fs.c:645      LDI16 RP1,0
.org 0x219B
    TEST R5,R5 ; fs.c:646      TEST R5,R5
.org 0x219D
    BPL +4 ; fs.c:647      BPL +4
.org 0x219F
    LDI16 RP1,0xFFFF ; fs.c:648      LDI16 RP1,65535
.org 0x21A3
    STXI16 [RP0+2],RP1 ; fs.c:649      STXI16 [RP0+2],RP1
.org 0x21A6
    MOV16 RP1,RP0 ; fs.c:650      MOV16 RP1,RP0
.org 0x21A8
    POP16 RP0 ; fs.c:651      POP16 RP0
.org 0x21AA
    PUSH16 RP3 ; fs.c:652      PUSH16 RP3
.org 0x21AC
    LDXI16 RP2,[RP0+2] ; fs.c:653      LDXI16 RP2,[RP0+2]
.org 0x21AF
    LDXI16 RP3,[RP1+2] ; fs.c:654      LDXI16 RP3,[RP1+2]
.org 0x21B2
    CMP16 RP2,RP3 ; fs.c:655      CMP16 RP2,RP3
.org 0x21B4
    BLO +16 ; fs.c:656      BLO L_61
.org 0x21B6
    BNE +20 ; fs.c:657      BNE L_62
.org 0x21B8
    LDXI16 RP2,[RP0+0] ; fs.c:658      LDXI16 RP2,[RP0+0]
.org 0x21BB
    LDXI16 RP3,[RP1+0] ; fs.c:659      LDXI16 RP3,[RP1+0]
.org 0x21BE
    CMP16 RP2,RP3 ; fs.c:660      CMP16 RP2,RP3
.org 0x21C0
    BLO +4 ; fs.c:661      BLO L_61
.org 0x21C2
    BNE +8 ; fs.c:662      BNE L_62
.org 0x21C4
    JR +12 ; fs.c:663      JR L_63
.org 0x21C6
    LDI16 RP0,0x0001 ; fs.c:665      LDI16 RP0,1
.org 0x21CA
    JR +10 ; fs.c:666      JR L_64
.org 0x21CC
    LDI16 RP0,0x0001 ; fs.c:668      LDI16 RP0,1
.org 0x21D0
    JR +4 ; fs.c:669      JR L_64
.org 0x21D2
    LDI16 RP0,0x0000 ; fs.c:671      LDI16 RP0,0
.org 0x21D6
    POP16 RP3 ; fs.c:673      POP16 RP3
.org 0x21D8
    OR R0,R1 ; fs.c:674      OR R0,R1
.org 0x21DA
    LDI16 RP0,0x0000 ; fs.c:675      LDI16 RP0,0
.org 0x21DE
    BEQ +2 ; fs.c:676      BEQ +2
.org 0x21E0
    INC16 RP0 ; fs.c:677      INC16 RP0
.org 0x21E2
    JR +4 ; fs.c:678      JR L_44
.org 0x21E4
    LDI16 RP0,0x0001 ; fs.c:680      LDI16 RP0,1
.org 0x21E8
    OR R0,R1 ; fs.c:682      OR R0,R1
.org 0x21EA
    BEQ +7 ; fs.c:683      BEQ L_41
.org 0x21EC
    LDI16 RP0,0x7201 ; fs.c:685      LDI16 RP0,0x7201
.org 0x21F0
    JMP 0x27D8 ; fs.c:686      JMP L_1
.org 0x21F3
    LDI16 RP0,0x8010 ; fs.c:689      LDI16 RP0,c_736563746F72
.org 0x21F7
    LDI16 RP1,0x000E ; fs.c:690      LDI16 RP1,0x000E
.org 0x21FB
    ADD16 RP0,RP1 ; fs.c:691      ADD16 RP0,RP1
.org 0x21FD
    PUSH16 RP0 ; fs.c:692      PUSH16 RP0
.org 0x21FF
    CALL 0x29C0 ; fs.c:693      CALL c_6765743136
.org 0x2202
    ADJSP +2 ; fs.c:694      ADJSP +2
.org 0x2204
    STXI16 [RP3+2],RP0 ; fs.c:695      STXI16 [RP3+2],RP0
.org 0x2207
    LDI16 RP0,0x0018 ; fs.c:696      LDI16 RP0,24
.org 0x220B
    ADD16 RP0,RP3 ; fs.c:697      ADD16 RP0,RP3
.org 0x220D
    PUSH16 RP0 ; fs.c:698      PUSH16 RP0
.org 0x220F
    LDI16 RP0,0x8010 ; fs.c:699      LDI16 RP0,c_736563746F72
.org 0x2213
    LDI16 RP1,0x0024 ; fs.c:700      LDI16 RP1,0x0024
.org 0x2217
    ADD16 RP0,RP1 ; fs.c:701      ADD16 RP0,RP1
.org 0x2219
    PUSH16 RP0 ; fs.c:702      PUSH16 RP0
.org 0x221B
    CALL 0x27DF ; fs.c:703      CALL c_6765743332
.org 0x221E
    ADJSP +4 ; fs.c:704      ADJSP +4
.org 0x2220
    LDI16 RP0,0x0018 ; fs.c:705      LDI16 RP0,24
.org 0x2224
    ADD16 RP0,RP3 ; fs.c:706      ADD16 RP0,RP3
.org 0x2226
    LDI16 RP1,0x841D ; fs.c:707      LDI16 RP1,c_6661745F73697A65+0
.org 0x222A
    CALL 0x4433 ; fs.c:708      CALL __os_copy4
.org 0x222D
    LDI16 RP0,0x0018 ; fs.c:709      LDI16 RP0,24
.org 0x2231
    ADD16 RP0,RP3 ; fs.c:710      ADD16 RP0,RP3
.org 0x2233
    PUSH16 RP0 ; fs.c:711      PUSH16 RP0
.org 0x2235
    LDI16 RP0,0x8010 ; fs.c:712      LDI16 RP0,c_736563746F72
.org 0x2239
    LDI16 RP1,0x0020 ; fs.c:713      LDI16 RP1,0x0020
.org 0x223D
    ADD16 RP0,RP1 ; fs.c:714      ADD16 RP0,RP1
.org 0x223F
    PUSH16 RP0 ; fs.c:715      PUSH16 RP0
.org 0x2241
    CALL 0x27DF ; fs.c:716      CALL c_6765743332
.org 0x2244
    ADJSP +4 ; fs.c:717      ADJSP +4
.org 0x2246
    LDI16 RP0,0x0018 ; fs.c:718      LDI16 RP0,24
.org 0x224A
    ADD16 RP0,RP3 ; fs.c:719      ADD16 RP0,RP3
.org 0x224C
    LDI16 RP1,0x0008 ; fs.c:720      LDI16 RP1,8
.org 0x2250
    ADD16 RP1,RP3 ; fs.c:721      ADD16 RP1,RP3
.org 0x2252
    CALL 0x4433 ; fs.c:722      CALL __os_copy4
.org 0x2255
    LDXI16 RP0,[RP3+2] ; fs.c:724      LDXI16 RP0,[RP3+2]
.org 0x2258
    LDI16 RP1,0x0008 ; fs.c:725      LDI16 RP1,0x0008
.org 0x225C
    CMP16 RP0,RP1 ; fs.c:726      CMP16 RP0,RP1
.org 0x225E
    BLO +54 ; fs.c:727      BLO L_71
.org 0x2260
    LDI16 RP0,0x841D ; fs.c:729      LDI16 RP0,c_6661745F73697A65
.org 0x2264
    LDI16 RP1,0x0018 ; fs.c:730      LDI16 RP1,24
.org 0x2268
    ADD16 RP1,RP3 ; fs.c:731      ADD16 RP1,RP3
.org 0x226A
    CALL 0x4433 ; fs.c:732      CALL __os_copy4
.org 0x226D
    MOV16 RP0,RP1 ; fs.c:733      MOV16 RP0,RP1
.org 0x226F
    LDI R4,0x00 ; fs.c:734      LDI R4,0
.org 0x2272
    LDXI16 RP1,[RP0+0] ; fs.c:735      LDXI16 RP1,[RP0+0]
.org 0x2275
    OR R4,R2 ; fs.c:736      OR R4,R2
.org 0x2277
    OR R4,R3 ; fs.c:737      OR R4,R3
.org 0x2279
    LDXI16 RP1,[RP0+2] ; fs.c:738      LDXI16 RP1,[RP0+2]
.org 0x227C
    OR R4,R2 ; fs.c:739      OR R4,R2
.org 0x227E
    OR R4,R3 ; fs.c:740      OR R4,R3
.org 0x2280
    TEST R4,R4 ; fs.c:741      TEST R4,R4
.org 0x2282
    LDI16 RP0,0x0000 ; fs.c:742      LDI16 RP0,0
.org 0x2286
    BNE +2 ; fs.c:743      BNE +2
.org 0x2288
    INC16 RP0 ; fs.c:744      INC16 RP0
.org 0x228A
    OR R0,R1 ; fs.c:745      OR R0,R1
.org 0x228C
    LDI16 RP0,0x0000 ; fs.c:746      LDI16 RP0,0
.org 0x2290
    BEQ +2 ; fs.c:747      BEQ +2
.org 0x2292
    INC16 RP0 ; fs.c:748      INC16 RP0
.org 0x2294
    JR +4 ; fs.c:749      JR L_72
.org 0x2296
    LDI16 RP0,0x0001 ; fs.c:751      LDI16 RP0,1
.org 0x229A
    OR R0,R1 ; fs.c:753      OR R0,R1
.org 0x229C
    BNE +100 ; fs.c:754      BNE L_69
.org 0x229E
    LDI16 RP0,0x841D ; fs.c:756      LDI16 RP0,c_6661745F73697A65
.org 0x22A2
    LDI16 RP1,0x001C ; fs.c:757      LDI16 RP1,28
.org 0x22A6
    ADD16 RP1,RP3 ; fs.c:758      ADD16 RP1,RP3
.org 0x22A8
    CALL 0x4433 ; fs.c:759      CALL __os_copy4
.org 0x22AB
    MOV16 RP0,RP1 ; fs.c:760      MOV16 RP0,RP1
.org 0x22AD
    PUSH16 RP0 ; fs.c:761      PUSH16 RP0
.org 0x22AF
    LDI16 RP0,0x8000 ; fs.c:762      LDI16 RP0,0x8000
.org 0x22B3
    MOV16 RP2,RP0 ; fs.c:763      MOV16 RP2,RP0
.org 0x22B5
    LDI16 RP0,0x0020 ; fs.c:764      LDI16 RP0,32
.org 0x22B9
    ADD16 RP0,RP3 ; fs.c:765      ADD16 RP0,RP3
.org 0x22BB
    STX16 [RP0],RP2 ; fs.c:766      STX16 [RP0],RP2
.org 0x22BD
    LDI16 RP1,0x0000 ; fs.c:767      LDI16 RP1,0
.org 0x22C1
    STXI16 [RP0+2],RP1 ; fs.c:768      STXI16 [RP0+2],RP1
.org 0x22C4
    MOV16 RP1,RP0 ; fs.c:769      MOV16 RP1,RP0
.org 0x22C6
    POP16 RP0 ; fs.c:770      POP16 RP0
.org 0x22C8
    PUSH16 RP3 ; fs.c:771      PUSH16 RP3
.org 0x22CA
    LDXI16 RP2,[RP0+2] ; fs.c:772      LDXI16 RP2,[RP0+2]
.org 0x22CD
    LDXI16 RP3,[RP1+2] ; fs.c:773      LDXI16 RP3,[RP1+2]
.org 0x22D0
    CMP16 RP2,RP3 ; fs.c:774      CMP16 RP2,RP3
.org 0x22D2
    BLO +16 ; fs.c:775      BLO L_73
.org 0x22D4
    BNE +20 ; fs.c:776      BNE L_74
.org 0x22D6
    LDXI16 RP2,[RP0+0] ; fs.c:777      LDXI16 RP2,[RP0+0]
.org 0x22D9
    LDXI16 RP3,[RP1+0] ; fs.c:778      LDXI16 RP3,[RP1+0]
.org 0x22DC
    CMP16 RP2,RP3 ; fs.c:779      CMP16 RP2,RP3
.org 0x22DE
    BLO +4 ; fs.c:780      BLO L_73
.org 0x22E0
    BNE +8 ; fs.c:781      BNE L_74
.org 0x22E2
    JR +12 ; fs.c:782      JR L_75
.org 0x22E4
    LDI16 RP0,0x0000 ; fs.c:784      LDI16 RP0,0
.org 0x22E8
    JR +10 ; fs.c:785      JR L_76
.org 0x22EA
    LDI16 RP0,0x0001 ; fs.c:787      LDI16 RP0,1
.org 0x22EE
    JR +4 ; fs.c:788      JR L_76
.org 0x22F0
    LDI16 RP0,0x0000 ; fs.c:790      LDI16 RP0,0
.org 0x22F4
    POP16 RP3 ; fs.c:792      POP16 RP3
.org 0x22F6
    OR R0,R1 ; fs.c:793      OR R0,R1
.org 0x22F8
    LDI16 RP0,0x0000 ; fs.c:794      LDI16 RP0,0
.org 0x22FC
    BEQ +2 ; fs.c:795      BEQ +2
.org 0x22FE
    INC16 RP0 ; fs.c:796      INC16 RP0
.org 0x2300
    JR +4 ; fs.c:797      JR L_70
.org 0x2302
    LDI16 RP0,0x0001 ; fs.c:799      LDI16 RP0,1
.org 0x2306
    OR R0,R1 ; fs.c:801      OR R0,R1
.org 0x2308
    BNE +98 ; fs.c:802      BNE L_67
.org 0x230A
    LDI16 RP0,0x0008 ; fs.c:804      LDI16 RP0,8
.org 0x230E
    ADD16 RP0,RP3 ; fs.c:805      ADD16 RP0,RP3
.org 0x2310
    LDI16 RP1,0x0024 ; fs.c:806      LDI16 RP1,36
.org 0x2314
    ADD16 RP1,RP3 ; fs.c:807      ADD16 RP1,RP3
.org 0x2316
    CALL 0x4433 ; fs.c:808      CALL __os_copy4
.org 0x2319
    MOV16 RP0,RP1 ; fs.c:809      MOV16 RP0,RP1
.org 0x231B
    PUSH16 RP0 ; fs.c:810      PUSH16 RP0
.org 0x231D
    LDI16 RP0,0x0010 ; fs.c:811      LDI16 RP0,16
.org 0x2321
    ADD16 RP0,RP3 ; fs.c:812      ADD16 RP0,RP3
.org 0x2323
    LDI16 RP1,0x0028 ; fs.c:813      LDI16 RP1,40
.org 0x2327
    ADD16 RP1,RP3 ; fs.c:814      ADD16 RP1,RP3
.org 0x2329
    CALL 0x4433 ; fs.c:815      CALL __os_copy4
.org 0x232C
    MOV16 RP0,RP1 ; fs.c:816      MOV16 RP0,RP1
.org 0x232E
    MOV16 RP1,RP0 ; fs.c:817      MOV16 RP1,RP0
.org 0x2330
    POP16 RP0 ; fs.c:818      POP16 RP0
.org 0x2332
    PUSH16 RP3 ; fs.c:819      PUSH16 RP3
.org 0x2334
    LDXI16 RP2,[RP0+2] ; fs.c:820      LDXI16 RP2,[RP0+2]
.org 0x2337
    LDXI16 RP3,[RP1+2] ; fs.c:821      LDXI16 RP3,[RP1+2]
.org 0x233A
    CMP16 RP2,RP3 ; fs.c:822      CMP16 RP2,RP3
.org 0x233C
    BLO +16 ; fs.c:823      BLO L_77
.org 0x233E
    BNE +20 ; fs.c:824      BNE L_78
.org 0x2340
    LDXI16 RP2,[RP0+0] ; fs.c:825      LDXI16 RP2,[RP0+0]
.org 0x2343
    LDXI16 RP3,[RP1+0] ; fs.c:826      LDXI16 RP3,[RP1+0]
.org 0x2346
    CMP16 RP2,RP3 ; fs.c:827      CMP16 RP2,RP3
.org 0x2348
    BLO +4 ; fs.c:828      BLO L_77
.org 0x234A
    BNE +8 ; fs.c:829      BNE L_78
.org 0x234C
    JR +12 ; fs.c:830      JR L_79
.org 0x234E
    LDI16 RP0,0x0000 ; fs.c:832      LDI16 RP0,0
.org 0x2352
    JR +10 ; fs.c:833      JR L_80
.org 0x2354
    LDI16 RP0,0x0001 ; fs.c:835      LDI16 RP0,1
.org 0x2358
    JR +4 ; fs.c:836      JR L_80
.org 0x235A
    LDI16 RP0,0x0000 ; fs.c:838      LDI16 RP0,0
.org 0x235E
    POP16 RP3 ; fs.c:840      POP16 RP3
.org 0x2360
    OR R0,R1 ; fs.c:841      OR R0,R1
.org 0x2362
    LDI16 RP0,0x0000 ; fs.c:842      LDI16 RP0,0
.org 0x2366
    BEQ +2 ; fs.c:843      BEQ +2
.org 0x2368
    INC16 RP0 ; fs.c:844      INC16 RP0
.org 0x236A
    JR +4 ; fs.c:845      JR L_68
.org 0x236C
    LDI16 RP0,0x0001 ; fs.c:847      LDI16 RP0,1
.org 0x2370
    OR R0,R1 ; fs.c:849      OR R0,R1
.org 0x2372
    BEQ +7 ; fs.c:850      BEQ L_65
.org 0x2374
    LDI16 RP0,0x7201 ; fs.c:852      LDI16 RP0,0x7201
.org 0x2378
    JMP 0x27D8 ; fs.c:853      JMP L_1
.org 0x237B
    LDXI16 RP0,[RP3+2] ; fs.c:856      LDXI16 RP0,[RP3+2]
.org 0x237E
    MOV16 RP2,RP0 ; fs.c:857      MOV16 RP2,RP0
.org 0x2380
    LDI16 RP0,0x0018 ; fs.c:858      LDI16 RP0,24
.org 0x2384
    ADD16 RP0,RP3 ; fs.c:859      ADD16 RP0,RP3
.org 0x2386
    STX16 [RP0],RP2 ; fs.c:860      STX16 [RP0],RP2
.org 0x2388
    LDI16 RP1,0x0000 ; fs.c:861      LDI16 RP1,0
.org 0x238C
    STXI16 [RP0+2],RP1 ; fs.c:862      STXI16 [RP0+2],RP1
.org 0x238F
    PUSH16 RP0 ; fs.c:863      PUSH16 RP0
.org 0x2391
    LDI16 RP0,0x841D ; fs.c:864      LDI16 RP0,c_6661745F73697A65
.org 0x2395
    LDI16 RP1,0x001C ; fs.c:865      LDI16 RP1,28
.org 0x2399
    ADD16 RP1,RP3 ; fs.c:866      ADD16 RP1,RP3
.org 0x239B
    CALL 0x4433 ; fs.c:867      CALL __os_copy4
.org 0x239E
    MOV16 RP0,RP1 ; fs.c:868      MOV16 RP0,RP1
.org 0x23A0
    MOV16 RP1,RP0 ; fs.c:869      MOV16 RP1,RP0
.org 0x23A2
    POP16 RP0 ; fs.c:870      POP16 RP0
.org 0x23A4
    PUSH16 RP3 ; fs.c:871      PUSH16 RP3
.org 0x23A6
    LDXI16 RP2,[RP0+0] ; fs.c:872      LDXI16 RP2,[RP0+0]
.org 0x23A9
    LDXI16 RP3,[RP1+0] ; fs.c:873      LDXI16 RP3,[RP1+0]
.org 0x23AC
    ADD16 RP2,RP3 ; fs.c:874      ADD16 RP2,RP3
.org 0x23AE
    STXI16 [RP0+0],RP2 ; fs.c:875      STXI16 [RP0+0],RP2
.org 0x23B1
    LDXI16 RP2,[RP0+2] ; fs.c:876      LDXI16 RP2,[RP0+2]
.org 0x23B4
    LDXI16 RP3,[RP1+2] ; fs.c:877      LDXI16 RP3,[RP1+2]
.org 0x23B7
    ADC16 RP2,RP3 ; fs.c:878      ADC16 RP2,RP3
.org 0x23B9
    STXI16 [RP0+2],RP2 ; fs.c:879      STXI16 [RP0+2],RP2
.org 0x23BC
    POP16 RP3 ; fs.c:880      POP16 RP3
.org 0x23BE
    PUSH16 RP0 ; fs.c:881      PUSH16 RP0
.org 0x23C0
    LDI16 RP0,0x841D ; fs.c:882      LDI16 RP0,c_6661745F73697A65
.org 0x23C4
    LDI16 RP1,0x0020 ; fs.c:883      LDI16 RP1,32
.org 0x23C8
    ADD16 RP1,RP3 ; fs.c:884      ADD16 RP1,RP3
.org 0x23CA
    CALL 0x4433 ; fs.c:885      CALL __os_copy4
.org 0x23CD
    MOV16 RP0,RP1 ; fs.c:886      MOV16 RP0,RP1
.org 0x23CF
    MOV16 RP1,RP0 ; fs.c:887      MOV16 RP1,RP0
.org 0x23D1
    POP16 RP0 ; fs.c:888      POP16 RP0
.org 0x23D3
    PUSH16 RP3 ; fs.c:889      PUSH16 RP3
.org 0x23D5
    LDXI16 RP2,[RP0+0] ; fs.c:890      LDXI16 RP2,[RP0+0]
.org 0x23D8
    LDXI16 RP3,[RP1+0] ; fs.c:891      LDXI16 RP3,[RP1+0]
.org 0x23DB
    ADD16 RP2,RP3 ; fs.c:892      ADD16 RP2,RP3
.org 0x23DD
    STXI16 [RP0+0],RP2 ; fs.c:893      STXI16 [RP0+0],RP2
.org 0x23E0
    LDXI16 RP2,[RP0+2] ; fs.c:894      LDXI16 RP2,[RP0+2]
.org 0x23E3
    LDXI16 RP3,[RP1+2] ; fs.c:895      LDXI16 RP3,[RP1+2]
.org 0x23E6
    ADC16 RP2,RP3 ; fs.c:896      ADC16 RP2,RP3
.org 0x23E8
    STXI16 [RP0+2],RP2 ; fs.c:897      STXI16 [RP0+2],RP2
.org 0x23EB
    POP16 RP3 ; fs.c:898      POP16 RP3
.org 0x23ED
    LDI16 RP1,0x0014 ; fs.c:899      LDI16 RP1,20
.org 0x23F1
    ADD16 RP1,RP3 ; fs.c:900      ADD16 RP1,RP3
.org 0x23F3
    CALL 0x4433 ; fs.c:901      CALL __os_copy4
.org 0x23F6
    LDI16 RP0,0x0008 ; fs.c:903      LDI16 RP0,8
.org 0x23FA
    ADD16 RP0,RP3 ; fs.c:904      ADD16 RP0,RP3
.org 0x23FC
    LDI16 RP1,0x0018 ; fs.c:905      LDI16 RP1,24
.org 0x2400
    ADD16 RP1,RP3 ; fs.c:906      ADD16 RP1,RP3
.org 0x2402
    CALL 0x4433 ; fs.c:907      CALL __os_copy4
.org 0x2405
    MOV16 RP0,RP1 ; fs.c:908      MOV16 RP0,RP1
.org 0x2407
    PUSH16 RP0 ; fs.c:909      PUSH16 RP0
.org 0x2409
    LDI16 RP0,0x0014 ; fs.c:910      LDI16 RP0,20
.org 0x240D
    ADD16 RP0,RP3 ; fs.c:911      ADD16 RP0,RP3
.org 0x240F
    LDI16 RP1,0x001C ; fs.c:912      LDI16 RP1,28
.org 0x2413
    ADD16 RP1,RP3 ; fs.c:913      ADD16 RP1,RP3
.org 0x2415
    CALL 0x4433 ; fs.c:914      CALL __os_copy4
.org 0x2418
    MOV16 RP0,RP1 ; fs.c:915      MOV16 RP0,RP1
.org 0x241A
    MOV16 RP1,RP0 ; fs.c:916      MOV16 RP1,RP0
.org 0x241C
    POP16 RP0 ; fs.c:917      POP16 RP0
.org 0x241E
    PUSH16 RP3 ; fs.c:918      PUSH16 RP3
.org 0x2420
    LDXI16 RP2,[RP0+2] ; fs.c:919      LDXI16 RP2,[RP0+2]
.org 0x2423
    LDXI16 RP3,[RP1+2] ; fs.c:920      LDXI16 RP3,[RP1+2]
.org 0x2426
    CMP16 RP2,RP3 ; fs.c:921      CMP16 RP2,RP3
.org 0x2428
    BLO +16 ; fs.c:922      BLO L_87
.org 0x242A
    BNE +20 ; fs.c:923      BNE L_88
.org 0x242C
    LDXI16 RP2,[RP0+0] ; fs.c:924      LDXI16 RP2,[RP0+0]
.org 0x242F
    LDXI16 RP3,[RP1+0] ; fs.c:925      LDXI16 RP3,[RP1+0]
.org 0x2432
    CMP16 RP2,RP3 ; fs.c:926      CMP16 RP2,RP3
.org 0x2434
    BLO +4 ; fs.c:927      BLO L_87
.org 0x2436
    BNE +8 ; fs.c:928      BNE L_88
.org 0x2438
    JR +12 ; fs.c:929      JR L_89
.org 0x243A
    LDI16 RP0,0x0001 ; fs.c:931      LDI16 RP0,1
.org 0x243E
    JR +10 ; fs.c:932      JR L_90
.org 0x2440
    LDI16 RP0,0x0000 ; fs.c:934      LDI16 RP0,0
.org 0x2444
    JR +4 ; fs.c:935      JR L_90
.org 0x2446
    LDI16 RP0,0x0001 ; fs.c:937      LDI16 RP0,1
.org 0x244A
    POP16 RP3 ; fs.c:939      POP16 RP3
.org 0x244C
    OR R0,R1 ; fs.c:940      OR R0,R1
.org 0x244E
    BEQ +3 ; fs.c:941      BEQ +3
.org 0x2450
    JMP 0x24EA ; fs.c:942      JMP L_85
.org 0x2453
    LDI16 RP0,0x0008 ; fs.c:943      LDI16 RP0,8
.org 0x2457
    ADD16 RP0,RP3 ; fs.c:944      ADD16 RP0,RP3
.org 0x2459
    LDI16 RP1,0x0020 ; fs.c:945      LDI16 RP1,32
.org 0x245D
    ADD16 RP1,RP3 ; fs.c:946      ADD16 RP1,RP3
.org 0x245F
    CALL 0x4433 ; fs.c:947      CALL __os_copy4
.org 0x2462
    MOV16 RP0,RP1 ; fs.c:948      MOV16 RP0,RP1
.org 0x2464
    PUSH16 RP0 ; fs.c:949      PUSH16 RP0
.org 0x2466
    LDI16 RP0,0x0014 ; fs.c:950      LDI16 RP0,20
.org 0x246A
    ADD16 RP0,RP3 ; fs.c:951      ADD16 RP0,RP3
.org 0x246C
    LDI16 RP1,0x0024 ; fs.c:952      LDI16 RP1,36
.org 0x2470
    ADD16 RP1,RP3 ; fs.c:953      ADD16 RP1,RP3
.org 0x2472
    CALL 0x4433 ; fs.c:954      CALL __os_copy4
.org 0x2475
    MOV16 RP0,RP1 ; fs.c:955      MOV16 RP0,RP1
.org 0x2477
    MOV16 RP1,RP0 ; fs.c:956      MOV16 RP1,RP0
.org 0x2479
    POP16 RP0 ; fs.c:957      POP16 RP0
.org 0x247B
    PUSH16 RP3 ; fs.c:958      PUSH16 RP3
.org 0x247D
    LDXI16 RP2,[RP0+0] ; fs.c:959      LDXI16 RP2,[RP0+0]
.org 0x2480
    LDXI16 RP3,[RP1+0] ; fs.c:960      LDXI16 RP3,[RP1+0]
.org 0x2483
    SUB16 RP2,RP3 ; fs.c:961      SUB16 RP2,RP3
.org 0x2485
    STXI16 [RP0+0],RP2 ; fs.c:962      STXI16 [RP0+0],RP2
.org 0x2488
    LDXI16 RP2,[RP0+2] ; fs.c:963      LDXI16 RP2,[RP0+2]
.org 0x248B
    LDXI16 RP3,[RP1+2] ; fs.c:964      LDXI16 RP3,[RP1+2]
.org 0x248E
    SBC16 RP2,RP3 ; fs.c:965      SBC16 RP2,RP3
.org 0x2490
    STXI16 [RP0+2],RP2 ; fs.c:966      STXI16 [RP0+2],RP2
.org 0x2493
    POP16 RP3 ; fs.c:967      POP16 RP3
.org 0x2495
    PUSH16 RP0 ; fs.c:968      PUSH16 RP0
.org 0x2497
    LDI16 RP0,0xFFF5 ; fs.c:969      LDI16 RP0,0xFFF5
.org 0x249B
    MOV16 RP2,RP0 ; fs.c:970      MOV16 RP2,RP0
.org 0x249D
    LDI16 RP0,0x0028 ; fs.c:971      LDI16 RP0,40
.org 0x24A1
    ADD16 RP0,RP3 ; fs.c:972      ADD16 RP0,RP3
.org 0x24A3
    STX16 [RP0],RP2 ; fs.c:973      STX16 [RP0],RP2
.org 0x24A5
    LDI16 RP1,0x0000 ; fs.c:974      LDI16 RP1,0
.org 0x24A9
    STXI16 [RP0+2],RP1 ; fs.c:975      STXI16 [RP0+2],RP1
.org 0x24AC
    MOV16 RP1,RP0 ; fs.c:976      MOV16 RP1,RP0
.org 0x24AE
    POP16 RP0 ; fs.c:977      POP16 RP0
.org 0x24B0
    PUSH16 RP3 ; fs.c:978      PUSH16 RP3
.org 0x24B2
    LDXI16 RP2,[RP0+2] ; fs.c:979      LDXI16 RP2,[RP0+2]
.org 0x24B5
    LDXI16 RP3,[RP1+2] ; fs.c:980      LDXI16 RP3,[RP1+2]
.org 0x24B8
    CMP16 RP2,RP3 ; fs.c:981      CMP16 RP2,RP3
.org 0x24BA
    BLO +16 ; fs.c:982      BLO L_91
.org 0x24BC
    BNE +20 ; fs.c:983      BNE L_92
.org 0x24BE
    LDXI16 RP2,[RP0+0] ; fs.c:984      LDXI16 RP2,[RP0+0]
.org 0x24C1
    LDXI16 RP3,[RP1+0] ; fs.c:985      LDXI16 RP3,[RP1+0]
.org 0x24C4
    CMP16 RP2,RP3 ; fs.c:986      CMP16 RP2,RP3
.org 0x24C6
    BLO +4 ; fs.c:987      BLO L_91
.org 0x24C8
    BNE +8 ; fs.c:988      BNE L_92
.org 0x24CA
    JR +12 ; fs.c:989      JR L_93
.org 0x24CC
    LDI16 RP0,0x0001 ; fs.c:991      LDI16 RP0,1
.org 0x24D0
    JR +10 ; fs.c:992      JR L_94
.org 0x24D2
    LDI16 RP0,0x0000 ; fs.c:994      LDI16 RP0,0
.org 0x24D6
    JR +4 ; fs.c:995      JR L_94
.org 0x24D8
    LDI16 RP0,0x0000 ; fs.c:997      LDI16 RP0,0
.org 0x24DC
    POP16 RP3 ; fs.c:999      POP16 RP3
.org 0x24DE
    OR R0,R1 ; fs.c:1000      OR R0,R1
.org 0x24E0
    LDI16 RP0,0x0000 ; fs.c:1001      LDI16 RP0,0
.org 0x24E4
    BEQ +2 ; fs.c:1002      BEQ +2
.org 0x24E6
    INC16 RP0 ; fs.c:1003      INC16 RP0
.org 0x24E8
    JR +4 ; fs.c:1004      JR L_86
.org 0x24EA
    LDI16 RP0,0x0001 ; fs.c:1006      LDI16 RP0,1
.org 0x24EE
    OR R0,R1 ; fs.c:1008      OR R0,R1
.org 0x24F0
    BEQ +3 ; fs.c:1009      BEQ +3
.org 0x24F2
    JMP 0x258B ; fs.c:1010      JMP L_83
.org 0x24F5
    LDI16 RP0,0x0008 ; fs.c:1011      LDI16 RP0,8
.org 0x24F9
    ADD16 RP0,RP3 ; fs.c:1012      ADD16 RP0,RP3
.org 0x24FB
    LDI16 RP1,0x002C ; fs.c:1013      LDI16 RP1,44
.org 0x24FF
    ADD16 RP1,RP3 ; fs.c:1014      ADD16 RP1,RP3
.org 0x2501
    CALL 0x4433 ; fs.c:1015      CALL __os_copy4
.org 0x2504
    MOV16 RP0,RP1 ; fs.c:1016      MOV16 RP0,RP1
.org 0x2506
    PUSH16 RP0 ; fs.c:1017      PUSH16 RP0
.org 0x2508
    LDI16 RP0,0x0014 ; fs.c:1018      LDI16 RP0,20
.org 0x250C
    ADD16 RP0,RP3 ; fs.c:1019      ADD16 RP0,RP3
.org 0x250E
    LDI16 RP1,0x0030 ; fs.c:1020      LDI16 RP1,48
.org 0x2512
    ADD16 RP1,RP3 ; fs.c:1021      ADD16 RP1,RP3
.org 0x2514
    CALL 0x4433 ; fs.c:1022      CALL __os_copy4
.org 0x2517
    MOV16 RP0,RP1 ; fs.c:1023      MOV16 RP0,RP1
.org 0x2519
    MOV16 RP1,RP0 ; fs.c:1024      MOV16 RP1,RP0
.org 0x251B
    POP16 RP0 ; fs.c:1025      POP16 RP0
.org 0x251D
    PUSH16 RP3 ; fs.c:1026      PUSH16 RP3
.org 0x251F
    LDXI16 RP2,[RP0+0] ; fs.c:1027      LDXI16 RP2,[RP0+0]
.org 0x2522
    LDXI16 RP3,[RP1+0] ; fs.c:1028      LDXI16 RP3,[RP1+0]
.org 0x2525
    SUB16 RP2,RP3 ; fs.c:1029      SUB16 RP2,RP3
.org 0x2527
    STXI16 [RP0+0],RP2 ; fs.c:1030      STXI16 [RP0+0],RP2
.org 0x252A
    LDXI16 RP2,[RP0+2] ; fs.c:1031      LDXI16 RP2,[RP0+2]
.org 0x252D
    LDXI16 RP3,[RP1+2] ; fs.c:1032      LDXI16 RP3,[RP1+2]
.org 0x2530
    SBC16 RP2,RP3 ; fs.c:1033      SBC16 RP2,RP3
.org 0x2532
    STXI16 [RP0+2],RP2 ; fs.c:1034      STXI16 [RP0+2],RP2
.org 0x2535
    POP16 RP3 ; fs.c:1035      POP16 RP3
.org 0x2537
    PUSH16 RP0 ; fs.c:1036      PUSH16 RP0
.org 0x2539
    LDI16 RP0,0x0034 ; fs.c:1037      LDI16 RP0,52
.org 0x253D
    ADD16 RP0,RP3 ; fs.c:1038      ADD16 RP0,RP3
.org 0x253F
    LDI16 RP1,0x0000 ; fs.c:1039      LDI16 RP1,0x0000
.org 0x2543
    STXI16 [RP0+0],RP1 ; fs.c:1040      STXI16 [RP0+0],RP1
.org 0x2546
    LDI16 RP1,0x0001 ; fs.c:1041      LDI16 RP1,0x0001
.org 0x254A
    STXI16 [RP0+2],RP1 ; fs.c:1042      STXI16 [RP0+2],RP1
.org 0x254D
    MOV16 RP1,RP0 ; fs.c:1043      MOV16 RP1,RP0
.org 0x254F
    POP16 RP0 ; fs.c:1044      POP16 RP0
.org 0x2551
    PUSH16 RP3 ; fs.c:1045      PUSH16 RP3
.org 0x2553
    LDXI16 RP2,[RP0+2] ; fs.c:1046      LDXI16 RP2,[RP0+2]
.org 0x2556
    LDXI16 RP3,[RP1+2] ; fs.c:1047      LDXI16 RP3,[RP1+2]
.org 0x2559
    CMP16 RP2,RP3 ; fs.c:1048      CMP16 RP2,RP3
.org 0x255B
    BLO +16 ; fs.c:1049      BLO L_95
.org 0x255D
    BNE +20 ; fs.c:1050      BNE L_96
.org 0x255F
    LDXI16 RP2,[RP0+0] ; fs.c:1051      LDXI16 RP2,[RP0+0]
.org 0x2562
    LDXI16 RP3,[RP1+0] ; fs.c:1052      LDXI16 RP3,[RP1+0]
.org 0x2565
    CMP16 RP2,RP3 ; fs.c:1053      CMP16 RP2,RP3
.org 0x2567
    BLO +4 ; fs.c:1054      BLO L_95
.org 0x2569
    BNE +8 ; fs.c:1055      BNE L_96
.org 0x256B
    JR +12 ; fs.c:1056      JR L_97
.org 0x256D
    LDI16 RP0,0x0000 ; fs.c:1058      LDI16 RP0,0
.org 0x2571
    JR +10 ; fs.c:1059      JR L_98
.org 0x2573
    LDI16 RP0,0x0001 ; fs.c:1061      LDI16 RP0,1
.org 0x2577
    JR +4 ; fs.c:1062      JR L_98
.org 0x2579
    LDI16 RP0,0x0000 ; fs.c:1064      LDI16 RP0,0
.org 0x257D
    POP16 RP3 ; fs.c:1066      POP16 RP3
.org 0x257F
    OR R0,R1 ; fs.c:1067      OR R0,R1
.org 0x2581
    LDI16 RP0,0x0000 ; fs.c:1068      LDI16 RP0,0
.org 0x2585
    BEQ +2 ; fs.c:1069      BEQ +2
.org 0x2587
    INC16 RP0 ; fs.c:1070      INC16 RP0
.org 0x2589
    JR +4 ; fs.c:1071      JR L_84
.org 0x258B
    LDI16 RP0,0x0001 ; fs.c:1073      LDI16 RP0,1
.org 0x258F
    OR R0,R1 ; fs.c:1075      OR R0,R1
.org 0x2591
    BEQ +7 ; fs.c:1076      BEQ L_81
.org 0x2593
    LDI16 RP0,0x7201 ; fs.c:1078      LDI16 RP0,0x7201
.org 0x2597
    JMP 0x27D8 ; fs.c:1079      JMP L_1
.org 0x259A
    LDI16 RP0,0x0008 ; fs.c:1082      LDI16 RP0,8
.org 0x259E
    ADD16 RP0,RP3 ; fs.c:1083      ADD16 RP0,RP3
.org 0x25A0
    LDI16 RP1,0x0018 ; fs.c:1084      LDI16 RP1,24
.org 0x25A4
    ADD16 RP1,RP3 ; fs.c:1085      ADD16 RP1,RP3
.org 0x25A6
    CALL 0x4433 ; fs.c:1086      CALL __os_copy4
.org 0x25A9
    MOV16 RP0,RP1 ; fs.c:1087      MOV16 RP0,RP1
.org 0x25AB
    PUSH16 RP0 ; fs.c:1088      PUSH16 RP0
.org 0x25AD
    LDI16 RP0,0x0014 ; fs.c:1089      LDI16 RP0,20
.org 0x25B1
    ADD16 RP0,RP3 ; fs.c:1090      ADD16 RP0,RP3
.org 0x25B3
    LDI16 RP1,0x001C ; fs.c:1091      LDI16 RP1,28
.org 0x25B7
    ADD16 RP1,RP3 ; fs.c:1092      ADD16 RP1,RP3
.org 0x25B9
    CALL 0x4433 ; fs.c:1093      CALL __os_copy4
.org 0x25BC
    MOV16 RP0,RP1 ; fs.c:1094      MOV16 RP0,RP1
.org 0x25BE
    MOV16 RP1,RP0 ; fs.c:1095      MOV16 RP1,RP0
.org 0x25C0
    POP16 RP0 ; fs.c:1096      POP16 RP0
.org 0x25C2
    PUSH16 RP3 ; fs.c:1097      PUSH16 RP3
.org 0x25C4
    LDXI16 RP2,[RP0+0] ; fs.c:1098      LDXI16 RP2,[RP0+0]
.org 0x25C7
    LDXI16 RP3,[RP1+0] ; fs.c:1099      LDXI16 RP3,[RP1+0]
.org 0x25CA
    SUB16 RP2,RP3 ; fs.c:1100      SUB16 RP2,RP3
.org 0x25CC
    STXI16 [RP0+0],RP2 ; fs.c:1101      STXI16 [RP0+0],RP2
.org 0x25CF
    LDXI16 RP2,[RP0+2] ; fs.c:1102      LDXI16 RP2,[RP0+2]
.org 0x25D2
    LDXI16 RP3,[RP1+2] ; fs.c:1103      LDXI16 RP3,[RP1+2]
.org 0x25D5
    SBC16 RP2,RP3 ; fs.c:1104      SBC16 RP2,RP3
.org 0x25D7
    STXI16 [RP0+2],RP2 ; fs.c:1105      STXI16 [RP0+2],RP2
.org 0x25DA
    POP16 RP3 ; fs.c:1106      POP16 RP3
.org 0x25DC
    LDI16 RP2,0x0001 ; fs.c:1107      LDI16 RP2,1
.org 0x25E0
    LDXI16 RP1,[RP0+0] ; fs.c:1108      LDXI16 RP1,[RP0+0]
.org 0x25E3
    ADD16 RP1,RP2 ; fs.c:1109      ADD16 RP1,RP2
.org 0x25E5
    STXI16 [RP0+0],RP1 ; fs.c:1110      STXI16 [RP0+0],RP1
.org 0x25E8
    LDI16 RP2,0x0000 ; fs.c:1111      LDI16 RP2,0
.org 0x25EC
    LDXI16 RP1,[RP0+2] ; fs.c:1112      LDXI16 RP1,[RP0+2]
.org 0x25EF
    ADC16 RP1,RP2 ; fs.c:1113      ADC16 RP1,RP2
.org 0x25F1
    STXI16 [RP0+2],RP1 ; fs.c:1114      STXI16 [RP0+2],RP1
.org 0x25F4
    LDI16 RP1,0x8411 ; fs.c:1115      LDI16 RP1,c_6C6173745F636C7573746572+0
.org 0x25F8
    CALL 0x4433 ; fs.c:1116      CALL __os_copy4
.org 0x25FB
    LDI16 RP0,0x841D ; fs.c:1118      LDI16 RP0,c_6661745F73697A65
.org 0x25FF
    LDI16 RP1,0x0018 ; fs.c:1119      LDI16 RP1,24
.org 0x2603
    ADD16 RP1,RP3 ; fs.c:1120      ADD16 RP1,RP3
.org 0x2605
    CALL 0x4433 ; fs.c:1121      CALL __os_copy4
.org 0x2608
    MOV16 RP0,RP1 ; fs.c:1122      MOV16 RP0,RP1
.org 0x260A
    LDI R2,0x07 ; fs.c:1123      LDI R2,7
.org 0x260D
    ANDI R2,0x1F ; fs.c:1124      ANDI R2,31
.org 0x2610
    BEQ +36 ; fs.c:1125      BEQ L_102
.org 0x2612
    LDXI R4,[RP0+0] ; fs.c:1127      LDXI R4,[RP0+0]
.org 0x2615
    SHL R4 ; fs.c:1128      SHL R4
.org 0x2617
    STXI [RP0+0],R4 ; fs.c:1129      STXI [RP0+0],R4
.org 0x261A
    LDXI R4,[RP0+1] ; fs.c:1130      LDXI R4,[RP0+1]
.org 0x261D
    RCL R4 ; fs.c:1131      RCL R4
.org 0x261F
    STXI [RP0+1],R4 ; fs.c:1132      STXI [RP0+1],R4
.org 0x2622
    LDXI R4,[RP0+2] ; fs.c:1133      LDXI R4,[RP0+2]
.org 0x2625
    RCL R4 ; fs.c:1134      RCL R4
.org 0x2627
    STXI [RP0+2],R4 ; fs.c:1135      STXI [RP0+2],R4
.org 0x262A
    LDXI R4,[RP0+3] ; fs.c:1136      LDXI R4,[RP0+3]
.org 0x262D
    RCL R4 ; fs.c:1137      RCL R4
.org 0x262F
    STXI [RP0+3],R4 ; fs.c:1138      STXI [RP0+3],R4
.org 0x2632
    DEC R2 ; fs.c:1139      DEC R2
.org 0x2634
    BNE -36 ; fs.c:1140      BNE L_101
.org 0x2636
    PUSH16 RP0 ; fs.c:1142      PUSH16 RP0
.org 0x2638
    LDI16 RP0,0x8411 ; fs.c:1143      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x263C
    LDI16 RP1,0x001C ; fs.c:1144      LDI16 RP1,28
.org 0x2640
    ADD16 RP1,RP3 ; fs.c:1145      ADD16 RP1,RP3
.org 0x2642
    CALL 0x4433 ; fs.c:1146      CALL __os_copy4
.org 0x2645
    MOV16 RP0,RP1 ; fs.c:1147      MOV16 RP0,RP1
.org 0x2647
    MOV16 RP1,RP0 ; fs.c:1148      MOV16 RP1,RP0
.org 0x2649
    POP16 RP0 ; fs.c:1149      POP16 RP0
.org 0x264B
    PUSH16 RP3 ; fs.c:1150      PUSH16 RP3
.org 0x264D
    LDXI16 RP2,[RP0+2] ; fs.c:1151      LDXI16 RP2,[RP0+2]
.org 0x2650
    LDXI16 RP3,[RP1+2] ; fs.c:1152      LDXI16 RP3,[RP1+2]
.org 0x2653
    CMP16 RP2,RP3 ; fs.c:1153      CMP16 RP2,RP3
.org 0x2655
    BLO +16 ; fs.c:1154      BLO L_103
.org 0x2657
    BNE +20 ; fs.c:1155      BNE L_104
.org 0x2659
    LDXI16 RP2,[RP0+0] ; fs.c:1156      LDXI16 RP2,[RP0+0]
.org 0x265C
    LDXI16 RP3,[RP1+0] ; fs.c:1157      LDXI16 RP3,[RP1+0]
.org 0x265F
    CMP16 RP2,RP3 ; fs.c:1158      CMP16 RP2,RP3
.org 0x2661
    BLO +4 ; fs.c:1159      BLO L_103
.org 0x2663
    BNE +8 ; fs.c:1160      BNE L_104
.org 0x2665
    JR +12 ; fs.c:1161      JR L_105
.org 0x2667
    LDI16 RP0,0x0001 ; fs.c:1163      LDI16 RP0,1
.org 0x266B
    JR +10 ; fs.c:1164      JR L_106
.org 0x266D
    LDI16 RP0,0x0000 ; fs.c:1166      LDI16 RP0,0
.org 0x2671
    JR +4 ; fs.c:1167      JR L_106
.org 0x2673
    LDI16 RP0,0x0001 ; fs.c:1169      LDI16 RP0,1
.org 0x2677
    POP16 RP3 ; fs.c:1171      POP16 RP3
.org 0x2679
    OR R0,R1 ; fs.c:1172      OR R0,R1
.org 0x267B
    BEQ +7 ; fs.c:1173      BEQ L_99
.org 0x267D
    LDI16 RP0,0x7201 ; fs.c:1175      LDI16 RP0,0x7201
.org 0x2681
    JMP 0x27D8 ; fs.c:1176      JMP L_1
.org 0x2684
    LDI16 RP0,0x8010 ; fs.c:1179      LDI16 RP0,c_736563746F72
.org 0x2688
    LDI16 RP1,0x0030 ; fs.c:1180      LDI16 RP1,0x0030
.org 0x268C
    ADD16 RP0,RP1 ; fs.c:1181      ADD16 RP0,RP1
.org 0x268E
    PUSH16 RP0 ; fs.c:1182      PUSH16 RP0
.org 0x2690
    CALL 0x29C0 ; fs.c:1183      CALL c_6765743136
.org 0x2693
    ADJSP +2 ; fs.c:1184      ADJSP +2
.org 0x2695
    LDI16 RP1,0x0001 ; fs.c:1185      LDI16 RP1,0x0001
.org 0x2699
    CMP16 RP0,RP1 ; fs.c:1186      CMP16 RP0,RP1
.org 0x269B
    BNE +45 ; fs.c:1187      BNE L_109
.org 0x269D
    LDI16 RP0,0x8010 ; fs.c:1189      LDI16 RP0,c_736563746F72
.org 0x26A1
    LDI16 RP1,0x0032 ; fs.c:1190      LDI16 RP1,0x0032
.org 0x26A5
    ADD16 RP0,RP1 ; fs.c:1191      ADD16 RP0,RP1
.org 0x26A7
    PUSH16 RP0 ; fs.c:1192      PUSH16 RP0
.org 0x26A9
    CALL 0x29C0 ; fs.c:1193      CALL c_6765743136
.org 0x26AC
    ADJSP +2 ; fs.c:1194      ADJSP +2
.org 0x26AE
    LDI16 RP1,0x0006 ; fs.c:1195      LDI16 RP1,0x0006
.org 0x26B2
    CMP16 RP0,RP1 ; fs.c:1196      CMP16 RP0,RP1
.org 0x26B4
    LDI16 RP0,0x0001 ; fs.c:1197      LDI16 RP0,1
.org 0x26B8
    BNE +4 ; fs.c:1198      BNE +4
.org 0x26BA
    LDI16 RP0,0x0000 ; fs.c:1199      LDI16 RP0,0
.org 0x26BE
    OR R0,R1 ; fs.c:1200      OR R0,R1
.org 0x26C0
    LDI16 RP0,0x0000 ; fs.c:1201      LDI16 RP0,0
.org 0x26C4
    BEQ +2 ; fs.c:1202      BEQ +2
.org 0x26C6
    INC16 RP0 ; fs.c:1203      INC16 RP0
.org 0x26C8
    JR +4 ; fs.c:1204      JR L_110
.org 0x26CA
    LDI16 RP0,0x0001 ; fs.c:1206      LDI16 RP0,1
.org 0x26CE
    OR R0,R1 ; fs.c:1208      OR R0,R1
.org 0x26D0
    BEQ +7 ; fs.c:1209      BEQ L_107
.org 0x26D2
    LDI16 RP0,0x7201 ; fs.c:1211      LDI16 RP0,0x7201
.org 0x26D6
    JMP 0x27D8 ; fs.c:1212      JMP L_1
.org 0x26D9
    LDI16 RP0,0x0004 ; fs.c:1215      LDI16 RP0,4
.org 0x26DD
    ADD16 RP0,RP3 ; fs.c:1216      ADD16 RP0,RP3
.org 0x26DF
    LDI16 RP1,0x0018 ; fs.c:1217      LDI16 RP1,24
.org 0x26E3
    ADD16 RP1,RP3 ; fs.c:1218      ADD16 RP1,RP3
.org 0x26E5
    CALL 0x4433 ; fs.c:1219      CALL __os_copy4
.org 0x26E8
    MOV16 RP0,RP1 ; fs.c:1220      MOV16 RP0,RP1
.org 0x26EA
    PUSH16 RP0 ; fs.c:1221      PUSH16 RP0
.org 0x26EC
    LDXI16 RP0,[RP3+2] ; fs.c:1222      LDXI16 RP0,[RP3+2]
.org 0x26EF
    MOV16 RP2,RP0 ; fs.c:1223      MOV16 RP2,RP0
.org 0x26F1
    LDI16 RP0,0x001C ; fs.c:1224      LDI16 RP0,28
.org 0x26F5
    ADD16 RP0,RP3 ; fs.c:1225      ADD16 RP0,RP3
.org 0x26F7
    STX16 [RP0],RP2 ; fs.c:1226      STX16 [RP0],RP2
.org 0x26F9
    LDI16 RP1,0x0000 ; fs.c:1227      LDI16 RP1,0
.org 0x26FD
    STXI16 [RP0+2],RP1 ; fs.c:1228      STXI16 [RP0+2],RP1
.org 0x2700
    MOV16 RP1,RP0 ; fs.c:1229      MOV16 RP1,RP0
.org 0x2702
    POP16 RP0 ; fs.c:1230      POP16 RP0
.org 0x2704
    PUSH16 RP3 ; fs.c:1231      PUSH16 RP3
.org 0x2706
    LDXI16 RP2,[RP0+0] ; fs.c:1232      LDXI16 RP2,[RP0+0]
.org 0x2709
    LDXI16 RP3,[RP1+0] ; fs.c:1233      LDXI16 RP3,[RP1+0]
.org 0x270C
    ADD16 RP2,RP3 ; fs.c:1234      ADD16 RP2,RP3
.org 0x270E
    STXI16 [RP0+0],RP2 ; fs.c:1235      STXI16 [RP0+0],RP2
.org 0x2711
    LDXI16 RP2,[RP0+2] ; fs.c:1236      LDXI16 RP2,[RP0+2]
.org 0x2714
    LDXI16 RP3,[RP1+2] ; fs.c:1237      LDXI16 RP3,[RP1+2]
.org 0x2717
    ADC16 RP2,RP3 ; fs.c:1238      ADC16 RP2,RP3
.org 0x2719
    STXI16 [RP0+2],RP2 ; fs.c:1239      STXI16 [RP0+2],RP2
.org 0x271C
    POP16 RP3 ; fs.c:1240      POP16 RP3
.org 0x271E
    LDI16 RP1,0x8419 ; fs.c:1241      LDI16 RP1,c_6661745F7374617274+0
.org 0x2722
    CALL 0x4433 ; fs.c:1242      CALL __os_copy4
.org 0x2725
    LDI16 RP0,0x0004 ; fs.c:1243      LDI16 RP0,4
.org 0x2729
    ADD16 RP0,RP3 ; fs.c:1244      ADD16 RP0,RP3
.org 0x272B
    LDI16 RP1,0x0018 ; fs.c:1245      LDI16 RP1,24
.org 0x272F
    ADD16 RP1,RP3 ; fs.c:1246      ADD16 RP1,RP3
.org 0x2731
    CALL 0x4433 ; fs.c:1247      CALL __os_copy4
.org 0x2734
    MOV16 RP0,RP1 ; fs.c:1248      MOV16 RP0,RP1
.org 0x2736
    PUSH16 RP0 ; fs.c:1249      PUSH16 RP0
.org 0x2738
    LDI16 RP0,0x0014 ; fs.c:1250      LDI16 RP0,20
.org 0x273C
    ADD16 RP0,RP3 ; fs.c:1251      ADD16 RP0,RP3
.org 0x273E
    LDI16 RP1,0x001C ; fs.c:1252      LDI16 RP1,28
.org 0x2742
    ADD16 RP1,RP3 ; fs.c:1253      ADD16 RP1,RP3
.org 0x2744
    CALL 0x4433 ; fs.c:1254      CALL __os_copy4
.org 0x2747
    MOV16 RP0,RP1 ; fs.c:1255      MOV16 RP0,RP1
.org 0x2749
    MOV16 RP1,RP0 ; fs.c:1256      MOV16 RP1,RP0
.org 0x274B
    POP16 RP0 ; fs.c:1257      POP16 RP0
.org 0x274D
    PUSH16 RP3 ; fs.c:1258      PUSH16 RP3
.org 0x274F
    LDXI16 RP2,[RP0+0] ; fs.c:1259      LDXI16 RP2,[RP0+0]
.org 0x2752
    LDXI16 RP3,[RP1+0] ; fs.c:1260      LDXI16 RP3,[RP1+0]
.org 0x2755
    ADD16 RP2,RP3 ; fs.c:1261      ADD16 RP2,RP3
.org 0x2757
    STXI16 [RP0+0],RP2 ; fs.c:1262      STXI16 [RP0+0],RP2
.org 0x275A
    LDXI16 RP2,[RP0+2] ; fs.c:1263      LDXI16 RP2,[RP0+2]
.org 0x275D
    LDXI16 RP3,[RP1+2] ; fs.c:1264      LDXI16 RP3,[RP1+2]
.org 0x2760
    ADC16 RP2,RP3 ; fs.c:1265      ADC16 RP2,RP3
.org 0x2762
    STXI16 [RP0+2],RP2 ; fs.c:1266      STXI16 [RP0+2],RP2
.org 0x2765
    POP16 RP3 ; fs.c:1267      POP16 RP3
.org 0x2767
    LDI16 RP1,0x8415 ; fs.c:1268      LDI16 RP1,c_646174615F7374617274+0
.org 0x276B
    CALL 0x4433 ; fs.c:1269      CALL __os_copy4
.org 0x276E
    LDI16 RP0,0x0004 ; fs.c:1270      LDI16 RP0,4
.org 0x2772
    ADD16 RP0,RP3 ; fs.c:1271      ADD16 RP0,RP3
.org 0x2774
    LDI16 RP1,0x0018 ; fs.c:1272      LDI16 RP1,24
.org 0x2778
    ADD16 RP1,RP3 ; fs.c:1273      ADD16 RP1,RP3
.org 0x277A
    CALL 0x4433 ; fs.c:1274      CALL __os_copy4
.org 0x277D
    MOV16 RP0,RP1 ; fs.c:1275      MOV16 RP0,RP1
.org 0x277F
    LDI16 RP2,0x0001 ; fs.c:1276      LDI16 RP2,1
.org 0x2783
    LDXI16 RP1,[RP0+0] ; fs.c:1277      LDXI16 RP1,[RP0+0]
.org 0x2786
    ADD16 RP1,RP2 ; fs.c:1278      ADD16 RP1,RP2
.org 0x2788
    STXI16 [RP0+0],RP1 ; fs.c:1279      STXI16 [RP0+0],RP1
.org 0x278B
    LDI16 RP2,0x0000 ; fs.c:1280      LDI16 RP2,0
.org 0x278F
    LDXI16 RP1,[RP0+2] ; fs.c:1281      LDXI16 RP1,[RP0+2]
.org 0x2792
    ADC16 RP1,RP2 ; fs.c:1282      ADC16 RP1,RP2
.org 0x2794
    STXI16 [RP0+2],RP1 ; fs.c:1283      STXI16 [RP0+2],RP1
.org 0x2797
    LDI16 RP1,0x8425 ; fs.c:1284      LDI16 RP1,g_info_lba_1045+0
.org 0x279B
    CALL 0x4433 ; fs.c:1285      CALL __os_copy4
.org 0x279E
    LDI16 RP0,0x0004 ; fs.c:1286      LDI16 RP0,4
.org 0x27A2
    ADD16 RP0,RP3 ; fs.c:1287      ADD16 RP0,RP3
.org 0x27A4
    LDI16 RP1,0x0018 ; fs.c:1288      LDI16 RP1,24
.org 0x27A8
    ADD16 RP1,RP3 ; fs.c:1289      ADD16 RP1,RP3
.org 0x27AA
    CALL 0x4433 ; fs.c:1290      CALL __os_copy4
.org 0x27AD
    MOV16 RP0,RP1 ; fs.c:1291      MOV16 RP0,RP1
.org 0x27AF
    LDI16 RP2,0x0007 ; fs.c:1292      LDI16 RP2,7
.org 0x27B3
    LDXI16 RP1,[RP0+0] ; fs.c:1293      LDXI16 RP1,[RP0+0]
.org 0x27B6
    ADD16 RP1,RP2 ; fs.c:1294      ADD16 RP1,RP2
.org 0x27B8
    STXI16 [RP0+0],RP1 ; fs.c:1295      STXI16 [RP0+0],RP1
.org 0x27BB
    LDI16 RP2,0x0000 ; fs.c:1296      LDI16 RP2,0
.org 0x27BF
    LDXI16 RP1,[RP0+2] ; fs.c:1297      LDXI16 RP1,[RP0+2]
.org 0x27C2
    ADC16 RP1,RP2 ; fs.c:1298      ADC16 RP1,RP2
.org 0x27C4
    STXI16 [RP0+2],RP1 ; fs.c:1299      STXI16 [RP0+2],RP1
.org 0x27C7
    LDI16 RP1,0x8429 ; fs.c:1300      LDI16 RP1,g_backup_info_1049+0
.org 0x27CB
    CALL 0x4433 ; fs.c:1301      CALL __os_copy4
.org 0x27CE
    LDI16 RP0,0x0000 ; fs.c:1303      LDI16 RP0,0x0000
.org 0x27D2
    JR +4 ; fs.c:1304      JR L_1
.org 0x27D4
    LDI16 RP0,0x0000 ; fs.c:1306      LDI16 RP0,0
.org 0x27D8
    LDI16 RP1,0x0038 ; fs.c:1308      LDI16 RP1,56
.org 0x27DC
    ADD16 RP3,RP1 ; fs.c:1309      ADD16 RP3,RP1
.org 0x27DE
    RET ; fs.c:1310      RET
.org 0x27DF
    LDI16 RP1,0x0010 ; fs.c:1314      LDI16 RP1,16
.org 0x27E3
    SUB16 RP3,RP1 ; fs.c:1315      SUB16 RP3,RP1
.org 0x27E5
    LDI16 RP1,0xA000 ; fs.c:1316      LDI16 RP1,0xA000
.org 0x27E9
    CMP16 RP3,RP1 ; fs.c:1317      CMP16 RP3,RP1
.org 0x27EB
    BHS +3 ; fs.c:1318      BHS +3
.org 0x27ED
    JMP 0x4430 ; fs.c:1319      JMP __frame_fault
.org 0x27F0
    LDS16 RP0,[SP+2] ; fs.c:1320      LDS16 RP0,[SP+2]
.org 0x27F3
    STXI16 [RP3+0],RP0 ; fs.c:1321      STXI16 [RP3+0],RP0
.org 0x27F6
    LDXI16 RP0,[RP3+0] ; fs.c:1324      LDXI16 RP0,[RP3+0]
.org 0x27F9
    PUSH16 RP0 ; fs.c:1325      PUSH16 RP0
.org 0x27FB
    CALL 0x29C0 ; fs.c:1326      CALL c_6765743136
.org 0x27FE
    ADJSP +2 ; fs.c:1327      ADJSP +2
.org 0x2800
    MOV16 RP2,RP0 ; fs.c:1328      MOV16 RP2,RP0
.org 0x2802
    LDI16 RP0,0x0008 ; fs.c:1329      LDI16 RP0,8
.org 0x2806
    ADD16 RP0,RP3 ; fs.c:1330      ADD16 RP0,RP3
.org 0x2808
    STX16 [RP0],RP2 ; fs.c:1331      STX16 [RP0],RP2
.org 0x280A
    LDI16 RP1,0x0000 ; fs.c:1332      LDI16 RP1,0
.org 0x280E
    STXI16 [RP0+2],RP1 ; fs.c:1333      STXI16 [RP0+2],RP1
.org 0x2811
    PUSH16 RP0 ; fs.c:1334      PUSH16 RP0
.org 0x2813
    LDXI16 RP0,[RP3+0] ; fs.c:1335      LDXI16 RP0,[RP3+0]
.org 0x2816
    INC16 RP0 ; fs.c:1336      INC16 RP0
.org 0x2818
    INC16 RP0 ; fs.c:1337      INC16 RP0
.org 0x281A
    PUSH16 RP0 ; fs.c:1338      PUSH16 RP0
.org 0x281C
    CALL 0x29C0 ; fs.c:1339      CALL c_6765743136
.org 0x281F
    ADJSP +2 ; fs.c:1340      ADJSP +2
.org 0x2821
    MOV16 RP2,RP0 ; fs.c:1341      MOV16 RP2,RP0
.org 0x2823
    LDI16 RP0,0x000C ; fs.c:1342      LDI16 RP0,12
.org 0x2827
    ADD16 RP0,RP3 ; fs.c:1343      ADD16 RP0,RP3
.org 0x2829
    STX16 [RP0],RP2 ; fs.c:1344      STX16 [RP0],RP2
.org 0x282B
    LDI16 RP1,0x0000 ; fs.c:1345      LDI16 RP1,0
.org 0x282F
    STXI16 [RP0+2],RP1 ; fs.c:1346      STXI16 [RP0+2],RP1
.org 0x2832
    LDI R5,0x00 ; fs.c:1347      LDI R5,0
.org 0x2835
    LDXI R4,[RP0+1] ; fs.c:1348      LDXI R4,[RP0+1]
.org 0x2838
    STXI [RP0+3],R4 ; fs.c:1349      STXI [RP0+3],R4
.org 0x283B
    LDXI R4,[RP0+0] ; fs.c:1350      LDXI R4,[RP0+0]
.org 0x283E
    STXI [RP0+2],R4 ; fs.c:1351      STXI [RP0+2],R4
.org 0x2841
    STXI [RP0+1],R5 ; fs.c:1352      STXI [RP0+1],R5
.org 0x2844
    STXI [RP0+0],R5 ; fs.c:1353      STXI [RP0+0],R5
.org 0x2847
    MOV16 RP1,RP0 ; fs.c:1354      MOV16 RP1,RP0
.org 0x2849
    POP16 RP0 ; fs.c:1355      POP16 RP0
.org 0x284B
    PUSH16 RP3 ; fs.c:1356      PUSH16 RP3
.org 0x284D
    LDXI16 RP2,[RP0+0] ; fs.c:1357      LDXI16 RP2,[RP0+0]
.org 0x2850
    LDXI16 RP3,[RP1+0] ; fs.c:1358      LDXI16 RP3,[RP1+0]
.org 0x2853
    OR R4,R6 ; fs.c:1359      OR R4,R6
.org 0x2855
    OR R5,R7 ; fs.c:1360      OR R5,R7
.org 0x2857
    STXI16 [RP0+0],RP2 ; fs.c:1361      STXI16 [RP0+0],RP2
.org 0x285A
    LDXI16 RP2,[RP0+2] ; fs.c:1362      LDXI16 RP2,[RP0+2]
.org 0x285D
    LDXI16 RP3,[RP1+2] ; fs.c:1363      LDXI16 RP3,[RP1+2]
.org 0x2860
    OR R4,R6 ; fs.c:1364      OR R4,R6
.org 0x2862
    OR R5,R7 ; fs.c:1365      OR R5,R7
.org 0x2864
    STXI16 [RP0+2],RP2 ; fs.c:1366      STXI16 [RP0+2],RP2
.org 0x2867
    POP16 RP3 ; fs.c:1367      POP16 RP3
.org 0x2869
    LDS16 RP1,[SP+4] ; fs.c:1368      LDS16 RP1,[SP+4]
.org 0x286C
    CALL 0x4433 ; fs.c:1369      CALL __os_copy4
.org 0x286F
    JR +13 ; fs.c:1370      JR L_111
.org 0x2871
    LDS16 RP1,[SP+4] ; fs.c:1372      LDS16 RP1,[SP+4]
.org 0x2874
    LDI16 RP0,0x0000 ; fs.c:1373      LDI16 RP0,0
.org 0x2878
    STXI16 [RP1+0],RP0 ; fs.c:1374      STXI16 [RP1+0],RP0
.org 0x287B
    STXI16 [RP1+2],RP0 ; fs.c:1375      STXI16 [RP1+2],RP0
.org 0x287E
    LDI16 RP1,0x0010 ; fs.c:1377      LDI16 RP1,16
.org 0x2882
    ADD16 RP3,RP1 ; fs.c:1378      ADD16 RP3,RP1
.org 0x2884
    RET ; fs.c:1379      RET
.org 0x2885
    LDI16 RP1,0x0010 ; fs.c:1383      LDI16 RP1,16
.org 0x2889
    SUB16 RP3,RP1 ; fs.c:1384      SUB16 RP3,RP1
.org 0x288B
    LDI16 RP1,0xA000 ; fs.c:1385      LDI16 RP1,0xA000
.org 0x288F
    CMP16 RP3,RP1 ; fs.c:1386      CMP16 RP3,RP1
.org 0x2891
    BHS +3 ; fs.c:1387      BHS +3
.org 0x2893
    JMP 0x4430 ; fs.c:1388      JMP __frame_fault
.org 0x2896
    LDS16 RP0,[SP+2] ; fs.c:1389      LDS16 RP0,[SP+2]
.org 0x2899
    STXI16 [RP3+0],RP0 ; fs.c:1390      STXI16 [RP3+0],RP0
.org 0x289C
    LDXI16 RP0,[RP3+0] ; fs.c:1393      LDXI16 RP0,[RP3+0]
.org 0x289F
    LDI16 RP1,0x001A ; fs.c:1394      LDI16 RP1,0x001A
.org 0x28A3
    ADD16 RP0,RP1 ; fs.c:1395      ADD16 RP0,RP1
.org 0x28A5
    PUSH16 RP0 ; fs.c:1396      PUSH16 RP0
.org 0x28A7
    CALL 0x29C0 ; fs.c:1397      CALL c_6765743136
.org 0x28AA
    ADJSP +2 ; fs.c:1398      ADJSP +2
.org 0x28AC
    MOV16 RP2,RP0 ; fs.c:1399      MOV16 RP2,RP0
.org 0x28AE
    LDI16 RP0,0x0008 ; fs.c:1400      LDI16 RP0,8
.org 0x28B2
    ADD16 RP0,RP3 ; fs.c:1401      ADD16 RP0,RP3
.org 0x28B4
    STX16 [RP0],RP2 ; fs.c:1402      STX16 [RP0],RP2
.org 0x28B6
    LDI16 RP1,0x0000 ; fs.c:1403      LDI16 RP1,0
.org 0x28BA
    STXI16 [RP0+2],RP1 ; fs.c:1404      STXI16 [RP0+2],RP1
.org 0x28BD
    PUSH16 RP0 ; fs.c:1405      PUSH16 RP0
.org 0x28BF
    LDXI16 RP0,[RP3+0] ; fs.c:1406      LDXI16 RP0,[RP3+0]
.org 0x28C2
    LDI16 RP1,0x0014 ; fs.c:1407      LDI16 RP1,0x0014
.org 0x28C6
    ADD16 RP0,RP1 ; fs.c:1408      ADD16 RP0,RP1
.org 0x28C8
    PUSH16 RP0 ; fs.c:1409      PUSH16 RP0
.org 0x28CA
    CALL 0x29C0 ; fs.c:1410      CALL c_6765743136
.org 0x28CD
    ADJSP +2 ; fs.c:1411      ADJSP +2
.org 0x28CF
    MOV16 RP2,RP0 ; fs.c:1412      MOV16 RP2,RP0
.org 0x28D1
    LDI16 RP0,0x000C ; fs.c:1413      LDI16 RP0,12
.org 0x28D5
    ADD16 RP0,RP3 ; fs.c:1414      ADD16 RP0,RP3
.org 0x28D7
    STX16 [RP0],RP2 ; fs.c:1415      STX16 [RP0],RP2
.org 0x28D9
    LDI16 RP1,0x0000 ; fs.c:1416      LDI16 RP1,0
.org 0x28DD
    STXI16 [RP0+2],RP1 ; fs.c:1417      STXI16 [RP0+2],RP1
.org 0x28E0
    LDI R5,0x00 ; fs.c:1418      LDI R5,0
.org 0x28E3
    LDXI R4,[RP0+1] ; fs.c:1419      LDXI R4,[RP0+1]
.org 0x28E6
    STXI [RP0+3],R4 ; fs.c:1420      STXI [RP0+3],R4
.org 0x28E9
    LDXI R4,[RP0+0] ; fs.c:1421      LDXI R4,[RP0+0]
.org 0x28EC
    STXI [RP0+2],R4 ; fs.c:1422      STXI [RP0+2],R4
.org 0x28EF
    STXI [RP0+1],R5 ; fs.c:1423      STXI [RP0+1],R5
.org 0x28F2
    STXI [RP0+0],R5 ; fs.c:1424      STXI [RP0+0],R5
.org 0x28F5
    MOV16 RP1,RP0 ; fs.c:1425      MOV16 RP1,RP0
.org 0x28F7
    POP16 RP0 ; fs.c:1426      POP16 RP0
.org 0x28F9
    PUSH16 RP3 ; fs.c:1427      PUSH16 RP3
.org 0x28FB
    LDXI16 RP2,[RP0+0] ; fs.c:1428      LDXI16 RP2,[RP0+0]
.org 0x28FE
    LDXI16 RP3,[RP1+0] ; fs.c:1429      LDXI16 RP3,[RP1+0]
.org 0x2901
    OR R4,R6 ; fs.c:1430      OR R4,R6
.org 0x2903
    OR R5,R7 ; fs.c:1431      OR R5,R7
.org 0x2905
    STXI16 [RP0+0],RP2 ; fs.c:1432      STXI16 [RP0+0],RP2
.org 0x2908
    LDXI16 RP2,[RP0+2] ; fs.c:1433      LDXI16 RP2,[RP0+2]
.org 0x290B
    LDXI16 RP3,[RP1+2] ; fs.c:1434      LDXI16 RP3,[RP1+2]
.org 0x290E
    OR R4,R6 ; fs.c:1435      OR R4,R6
.org 0x2910
    OR R5,R7 ; fs.c:1436      OR R5,R7
.org 0x2912
    STXI16 [RP0+2],RP2 ; fs.c:1437      STXI16 [RP0+2],RP2
.org 0x2915
    POP16 RP3 ; fs.c:1438      POP16 RP3
.org 0x2917
    LDS16 RP1,[SP+4] ; fs.c:1439      LDS16 RP1,[SP+4]
.org 0x291A
    CALL 0x4433 ; fs.c:1440      CALL __os_copy4
.org 0x291D
    JR +13 ; fs.c:1441      JR L_114
.org 0x291F
    LDS16 RP1,[SP+4] ; fs.c:1443      LDS16 RP1,[SP+4]
.org 0x2922
    LDI16 RP0,0x0000 ; fs.c:1444      LDI16 RP0,0
.org 0x2926
    STXI16 [RP1+0],RP0 ; fs.c:1445      STXI16 [RP1+0],RP0
.org 0x2929
    STXI16 [RP1+2],RP0 ; fs.c:1446      STXI16 [RP1+2],RP0
.org 0x292C
    LDI16 RP1,0x0010 ; fs.c:1448      LDI16 RP1,16
.org 0x2930
    ADD16 RP3,RP1 ; fs.c:1449      ADD16 RP3,RP1
.org 0x2932
    RET ; fs.c:1450      RET
.org 0x2933
    LDI16 RP1,0x000C ; fs.c:1454      LDI16 RP1,12
.org 0x2937
    SUB16 RP3,RP1 ; fs.c:1455      SUB16 RP3,RP1
.org 0x2939
    LDI16 RP1,0xA000 ; fs.c:1456      LDI16 RP1,0xA000
.org 0x293D
    CMP16 RP3,RP1 ; fs.c:1457      CMP16 RP3,RP1
.org 0x293F
    BHS +3 ; fs.c:1458      BHS +3
.org 0x2941
    JMP 0x4430 ; fs.c:1459      JMP __frame_fault
.org 0x2944
    LDS16 RP0,[SP+6] ; fs.c:1460      LDS16 RP0,[SP+6]
.org 0x2947
    STXI16 [RP3+0],RP0 ; fs.c:1461      STXI16 [RP3+0],RP0
.org 0x294A
    LDS16 RP0,[SP+4] ; fs.c:1462      LDS16 RP0,[SP+4]
.org 0x294D
    STXI16 [RP3+2],RP0 ; fs.c:1463      STXI16 [RP3+2],RP0
.org 0x2950
    LDS16 RP0,[SP+2] ; fs.c:1464      LDS16 RP0,[SP+2]
.org 0x2953
    STXI16 [RP3+4],RP0 ; fs.c:1465      STXI16 [RP3+4],RP0
.org 0x2956
    LDXI16 RP0,[RP3+0] ; fs.c:1468      LDXI16 RP0,[RP3+0]
.org 0x2959
    LDI16 RP1,0x001A ; fs.c:1469      LDI16 RP1,0x001A
.org 0x295D
    ADD16 RP0,RP1 ; fs.c:1470      ADD16 RP0,RP1
.org 0x295F
    PUSH16 RP0 ; fs.c:1471      PUSH16 RP0
.org 0x2961
    LDI16 RP0,0x0002 ; fs.c:1472      LDI16 RP0,2
.org 0x2965
    ADD16 RP0,RP3 ; fs.c:1473      ADD16 RP0,RP3
.org 0x2967
    LDI16 RP1,0x0008 ; fs.c:1474      LDI16 RP1,8
.org 0x296B
    ADD16 RP1,RP3 ; fs.c:1475      ADD16 RP1,RP3
.org 0x296D
    CALL 0x4433 ; fs.c:1476      CALL __os_copy4
.org 0x2970
    MOV16 RP0,RP1 ; fs.c:1477      MOV16 RP0,RP1
.org 0x2972
    LDX16 RP0,[RP0] ; fs.c:1478      LDX16 RP0,[RP0]
.org 0x2974
    PUSH16 RP0 ; fs.c:1479      PUSH16 RP0
.org 0x2976
    CALL 0x2A8A ; fs.c:1480      CALL c_7075743136
.org 0x2979
    ADJSP +4 ; fs.c:1481      ADJSP +4
.org 0x297B
    LDXI16 RP0,[RP3+0] ; fs.c:1482      LDXI16 RP0,[RP3+0]
.org 0x297E
    LDI16 RP1,0x0014 ; fs.c:1483      LDI16 RP1,0x0014
.org 0x2982
    ADD16 RP0,RP1 ; fs.c:1484      ADD16 RP0,RP1
.org 0x2984
    PUSH16 RP0 ; fs.c:1485      PUSH16 RP0
.org 0x2986
    LDI16 RP0,0x0002 ; fs.c:1486      LDI16 RP0,2
.org 0x298A
    ADD16 RP0,RP3 ; fs.c:1487      ADD16 RP0,RP3
.org 0x298C
    LDI16 RP1,0x0008 ; fs.c:1488      LDI16 RP1,8
.org 0x2990
    ADD16 RP1,RP3 ; fs.c:1489      ADD16 RP1,RP3
.org 0x2992
    CALL 0x4433 ; fs.c:1490      CALL __os_copy4
.org 0x2995
    MOV16 RP0,RP1 ; fs.c:1491      MOV16 RP0,RP1
.org 0x2997
    LDI R5,0x00 ; fs.c:1492      LDI R5,0
.org 0x299A
    LDXI R4,[RP0+2] ; fs.c:1493      LDXI R4,[RP0+2]
.org 0x299D
    STXI [RP0+0],R4 ; fs.c:1494      STXI [RP0+0],R4
.org 0x29A0
    LDXI R4,[RP0+3] ; fs.c:1495      LDXI R4,[RP0+3]
.org 0x29A3
    STXI [RP0+1],R4 ; fs.c:1496      STXI [RP0+1],R4
.org 0x29A6
    STXI [RP0+2],R5 ; fs.c:1497      STXI [RP0+2],R5
.org 0x29A9
    STXI [RP0+3],R5 ; fs.c:1498      STXI [RP0+3],R5
.org 0x29AC
    LDX16 RP0,[RP0] ; fs.c:1499      LDX16 RP0,[RP0]
.org 0x29AE
    PUSH16 RP0 ; fs.c:1500      PUSH16 RP0
.org 0x29B0
    CALL 0x2A8A ; fs.c:1501      CALL c_7075743136
.org 0x29B3
    ADJSP +4 ; fs.c:1502      ADJSP +4
.org 0x29B5
    LDI16 RP0,0x0000 ; fs.c:1504      LDI16 RP0,0
.org 0x29B9
    LDI16 RP1,0x000C ; fs.c:1506      LDI16 RP1,12
.org 0x29BD
    ADD16 RP3,RP1 ; fs.c:1507      ADD16 RP3,RP1
.org 0x29BF
    RET ; fs.c:1508      RET
.org 0x29C0
    LDI16 RP1,0x0008 ; fs.c:1512      LDI16 RP1,8
.org 0x29C4
    SUB16 RP3,RP1 ; fs.c:1513      SUB16 RP3,RP1
.org 0x29C6
    LDI16 RP1,0xA000 ; fs.c:1514      LDI16 RP1,0xA000
.org 0x29CA
    CMP16 RP3,RP1 ; fs.c:1515      CMP16 RP3,RP1
.org 0x29CC
    BHS +3 ; fs.c:1516      BHS +3
.org 0x29CE
    JMP 0x4430 ; fs.c:1517      JMP __frame_fault
.org 0x29D1
    LDS16 RP0,[SP+2] ; fs.c:1518      LDS16 RP0,[SP+2]
.org 0x29D4
    STXI16 [RP3+0],RP0 ; fs.c:1519      STXI16 [RP3+0],RP0
.org 0x29D7
    LDXI16 RP0,[RP3+0] ; fs.c:1522      LDXI16 RP0,[RP3+0]
.org 0x29DA
    LDX R0,[RP0] ; fs.c:1523      LDX R0,[RP0]
.org 0x29DC
    LDI R1,0x00 ; fs.c:1524      LDI R1,0
.org 0x29DF
    PUSH16 RP0 ; fs.c:1525      PUSH16 RP0
.org 0x29E1
    LDXI16 RP0,[RP3+0] ; fs.c:1526      LDXI16 RP0,[RP3+0]
.org 0x29E4
    INC16 RP0 ; fs.c:1527      INC16 RP0
.org 0x29E6
    LDX R0,[RP0] ; fs.c:1528      LDX R0,[RP0]
.org 0x29E8
    LDI R1,0x00 ; fs.c:1529      LDI R1,0
.org 0x29EB
    MOV R1,R0 ; fs.c:1530      MOV R1,R0
.org 0x29ED
    LDI R0,0x00 ; fs.c:1531      LDI R0,0
.org 0x29F0
    MOV16 RP1,RP0 ; fs.c:1532      MOV16 RP1,RP0
.org 0x29F2
    POP16 RP0 ; fs.c:1533      POP16 RP0
.org 0x29F4
    OR R0,R2 ; fs.c:1534      OR R0,R2
.org 0x29F6
    OR R1,R3 ; fs.c:1535      OR R1,R3
.org 0x29F8
    JR +4 ; fs.c:1536      JR L_120
.org 0x29FA
    LDI16 RP0,0x0000 ; fs.c:1538      LDI16 RP0,0
.org 0x29FE
    LDI16 RP1,0x0008 ; fs.c:1540      LDI16 RP1,8
.org 0x2A02
    ADD16 RP3,RP1 ; fs.c:1541      ADD16 RP3,RP1
.org 0x2A04
    RET ; fs.c:1542      RET
.org 0x2A05
    LDI16 RP1,0x000C ; fs.c:1546      LDI16 RP1,12
.org 0x2A09
    SUB16 RP3,RP1 ; fs.c:1547      SUB16 RP3,RP1
.org 0x2A0B
    LDI16 RP1,0xA000 ; fs.c:1548      LDI16 RP1,0xA000
.org 0x2A0F
    CMP16 RP3,RP1 ; fs.c:1549      CMP16 RP3,RP1
.org 0x2A11
    BHS +3 ; fs.c:1550      BHS +3
.org 0x2A13
    JMP 0x4430 ; fs.c:1551      JMP __frame_fault
.org 0x2A16
    LDS16 RP0,[SP+6] ; fs.c:1552      LDS16 RP0,[SP+6]
.org 0x2A19
    STXI16 [RP3+0],RP0 ; fs.c:1553      STXI16 [RP3+0],RP0
.org 0x2A1C
    LDS16 RP0,[SP+4] ; fs.c:1554      LDS16 RP0,[SP+4]
.org 0x2A1F
    STXI16 [RP3+2],RP0 ; fs.c:1555      STXI16 [RP3+2],RP0
.org 0x2A22
    LDS16 RP0,[SP+2] ; fs.c:1556      LDS16 RP0,[SP+2]
.org 0x2A25
    STXI16 [RP3+4],RP0 ; fs.c:1557      STXI16 [RP3+4],RP0
.org 0x2A28
    LDXI16 RP0,[RP3+0] ; fs.c:1560      LDXI16 RP0,[RP3+0]
.org 0x2A2B
    PUSH16 RP0 ; fs.c:1561      PUSH16 RP0
.org 0x2A2D
    LDI16 RP0,0x0002 ; fs.c:1562      LDI16 RP0,2
.org 0x2A31
    ADD16 RP0,RP3 ; fs.c:1563      ADD16 RP0,RP3
.org 0x2A33
    LDI16 RP1,0x0008 ; fs.c:1564      LDI16 RP1,8
.org 0x2A37
    ADD16 RP1,RP3 ; fs.c:1565      ADD16 RP1,RP3
.org 0x2A39
    CALL 0x4433 ; fs.c:1566      CALL __os_copy4
.org 0x2A3C
    MOV16 RP0,RP1 ; fs.c:1567      MOV16 RP0,RP1
.org 0x2A3E
    LDX16 RP0,[RP0] ; fs.c:1568      LDX16 RP0,[RP0]
.org 0x2A40
    PUSH16 RP0 ; fs.c:1569      PUSH16 RP0
.org 0x2A42
    CALL 0x2A8A ; fs.c:1570      CALL c_7075743136
.org 0x2A45
    ADJSP +4 ; fs.c:1571      ADJSP +4
.org 0x2A47
    LDXI16 RP0,[RP3+0] ; fs.c:1572      LDXI16 RP0,[RP3+0]
.org 0x2A4A
    INC16 RP0 ; fs.c:1573      INC16 RP0
.org 0x2A4C
    INC16 RP0 ; fs.c:1574      INC16 RP0
.org 0x2A4E
    PUSH16 RP0 ; fs.c:1575      PUSH16 RP0
.org 0x2A50
    LDI16 RP0,0x0002 ; fs.c:1576      LDI16 RP0,2
.org 0x2A54
    ADD16 RP0,RP3 ; fs.c:1577      ADD16 RP0,RP3
.org 0x2A56
    LDI16 RP1,0x0008 ; fs.c:1578      LDI16 RP1,8
.org 0x2A5A
    ADD16 RP1,RP3 ; fs.c:1579      ADD16 RP1,RP3
.org 0x2A5C
    CALL 0x4433 ; fs.c:1580      CALL __os_copy4
.org 0x2A5F
    MOV16 RP0,RP1 ; fs.c:1581      MOV16 RP0,RP1
.org 0x2A61
    LDI R5,0x00 ; fs.c:1582      LDI R5,0
.org 0x2A64
    LDXI R4,[RP0+2] ; fs.c:1583      LDXI R4,[RP0+2]
.org 0x2A67
    STXI [RP0+0],R4 ; fs.c:1584      STXI [RP0+0],R4
.org 0x2A6A
    LDXI R4,[RP0+3] ; fs.c:1585      LDXI R4,[RP0+3]
.org 0x2A6D
    STXI [RP0+1],R4 ; fs.c:1586      STXI [RP0+1],R4
.org 0x2A70
    STXI [RP0+2],R5 ; fs.c:1587      STXI [RP0+2],R5
.org 0x2A73
    STXI [RP0+3],R5 ; fs.c:1588      STXI [RP0+3],R5
.org 0x2A76
    LDX16 RP0,[RP0] ; fs.c:1589      LDX16 RP0,[RP0]
.org 0x2A78
    PUSH16 RP0 ; fs.c:1590      PUSH16 RP0
.org 0x2A7A
    CALL 0x2A8A ; fs.c:1591      CALL c_7075743136
.org 0x2A7D
    ADJSP +4 ; fs.c:1592      ADJSP +4
.org 0x2A7F
    LDI16 RP0,0x0000 ; fs.c:1594      LDI16 RP0,0
.org 0x2A83
    LDI16 RP1,0x000C ; fs.c:1596      LDI16 RP1,12
.org 0x2A87
    ADD16 RP3,RP1 ; fs.c:1597      ADD16 RP3,RP1
.org 0x2A89
    RET ; fs.c:1598      RET
.org 0x2A8A
    LDI16 RP1,0x0008 ; fs.c:1602      LDI16 RP1,8
.org 0x2A8E
    SUB16 RP3,RP1 ; fs.c:1603      SUB16 RP3,RP1
.org 0x2A90
    LDI16 RP1,0xA000 ; fs.c:1604      LDI16 RP1,0xA000
.org 0x2A94
    CMP16 RP3,RP1 ; fs.c:1605      CMP16 RP3,RP1
.org 0x2A96
    BHS +3 ; fs.c:1606      BHS +3
.org 0x2A98
    JMP 0x4430 ; fs.c:1607      JMP __frame_fault
.org 0x2A9B
    LDS16 RP0,[SP+4] ; fs.c:1608      LDS16 RP0,[SP+4]
.org 0x2A9E
    STXI16 [RP3+0],RP0 ; fs.c:1609      STXI16 [RP3+0],RP0
.org 0x2AA1
    LDS16 RP0,[SP+2] ; fs.c:1610      LDS16 RP0,[SP+2]
.org 0x2AA4
    STXI16 [RP3+2],RP0 ; fs.c:1611      STXI16 [RP3+2],RP0
.org 0x2AA7
    LDXI16 RP0,[RP3+0] ; fs.c:1614      LDXI16 RP0,[RP3+0]
.org 0x2AAA
    PUSH16 RP0 ; fs.c:1615      PUSH16 RP0
.org 0x2AAC
    LDXI16 RP0,[RP3+2] ; fs.c:1616      LDXI16 RP0,[RP3+2]
.org 0x2AAF
    LDI R1,0x00 ; fs.c:1617      LDI R1,0
.org 0x2AB2
    LDI R1,0x00 ; fs.c:1618      LDI R1,0
.org 0x2AB5
    POP16 RP1 ; fs.c:1619      POP16 RP1
.org 0x2AB7
    STX [RP1],R0 ; fs.c:1620      STX [RP1],R0
.org 0x2AB9
    LDXI16 RP0,[RP3+0] ; fs.c:1621      LDXI16 RP0,[RP3+0]
.org 0x2ABC
    INC16 RP0 ; fs.c:1622      INC16 RP0
.org 0x2ABE
    PUSH16 RP0 ; fs.c:1623      PUSH16 RP0
.org 0x2AC0
    LDXI16 RP0,[RP3+2] ; fs.c:1624      LDXI16 RP0,[RP3+2]
.org 0x2AC3
    MOV R0,R1 ; fs.c:1625      MOV R0,R1
.org 0x2AC5
    LDI R1,0x00 ; fs.c:1626      LDI R1,0
.org 0x2AC8
    LDI R1,0x00 ; fs.c:1627      LDI R1,0
.org 0x2ACB
    LDI R1,0x00 ; fs.c:1628      LDI R1,0
.org 0x2ACE
    POP16 RP1 ; fs.c:1629      POP16 RP1
.org 0x2AD0
    STX [RP1],R0 ; fs.c:1630      STX [RP1],R0
.org 0x2AD2
    LDI16 RP0,0x0000 ; fs.c:1632      LDI16 RP0,0
.org 0x2AD6
    LDI16 RP1,0x0008 ; fs.c:1634      LDI16 RP1,8
.org 0x2ADA
    ADD16 RP3,RP1 ; fs.c:1635      ADD16 RP3,RP1
.org 0x2ADC
    RET ; fs.c:1636      RET
.org 0x2ADD
    LDI16 RP1,0x000C ; fs.c:1640      LDI16 RP1,12
.org 0x2AE1
    SUB16 RP3,RP1 ; fs.c:1641      SUB16 RP3,RP1
.org 0x2AE3
    LDI16 RP1,0xA000 ; fs.c:1642      LDI16 RP1,0xA000
.org 0x2AE7
    CMP16 RP3,RP1 ; fs.c:1643      CMP16 RP3,RP1
.org 0x2AE9
    BHS +3 ; fs.c:1644      BHS +3
.org 0x2AEB
    JMP 0x4430 ; fs.c:1645      JMP __frame_fault
.org 0x2AEE
    LDS16 RP0,[SP+6] ; fs.c:1646      LDS16 RP0,[SP+6]
.org 0x2AF1
    STXI16 [RP3+0],RP0 ; fs.c:1647      STXI16 [RP3+0],RP0
.org 0x2AF4
    LDS16 RP0,[SP+4] ; fs.c:1648      LDS16 RP0,[SP+4]
.org 0x2AF7
    STXI16 [RP3+2],RP0 ; fs.c:1649      STXI16 [RP3+2],RP0
.org 0x2AFA
    LDS16 RP0,[SP+2] ; fs.c:1650      LDS16 RP0,[SP+2]
.org 0x2AFD
    STXI16 [RP3+4],RP0 ; fs.c:1651      STXI16 [RP3+4],RP0
.org 0x2B00
    LDXI16 RP0,[RP3+0] ; fs.c:1654      LDXI16 RP0,[RP3+0]
.org 0x2B03
    PUSH16 RP0 ; fs.c:1655      PUSH16 RP0
.org 0x2B05
    LDXI16 RP0,[RP3+2] ; fs.c:1656      LDXI16 RP0,[RP3+2]
.org 0x2B08
    PUSH16 RP0 ; fs.c:1657      PUSH16 RP0
.org 0x2B0A
    LDXI16 RP0,[RP3+4] ; fs.c:1658      LDXI16 RP0,[RP3+4]
.org 0x2B0D
    PUSH16 RP0 ; fs.c:1659      PUSH16 RP0
.org 0x2B0F
    CALL 0x72EC ; fs.c:1660      CALL c_61686E385F66735F636F7079
.org 0x2B12
    ADJSP +6 ; fs.c:1661      ADJSP +6
.org 0x2B14
    LDI16 RP0,0x0000 ; fs.c:1663      LDI16 RP0,0
.org 0x2B18
    LDI16 RP1,0x000C ; fs.c:1665      LDI16 RP1,12
.org 0x2B1C
    ADD16 RP3,RP1 ; fs.c:1666      ADD16 RP3,RP1
.org 0x2B1E
    RET ; fs.c:1667      RET
.org 0x2B1F
    LDI16 RP1,0x0008 ; fs.c:1671      LDI16 RP1,8
.org 0x2B23
    SUB16 RP3,RP1 ; fs.c:1672      SUB16 RP3,RP1
.org 0x2B25
    LDI16 RP1,0xA000 ; fs.c:1673      LDI16 RP1,0xA000
.org 0x2B29
    CMP16 RP3,RP1 ; fs.c:1674      CMP16 RP3,RP1
.org 0x2B2B
    BHS +3 ; fs.c:1675      BHS +3
.org 0x2B2D
    JMP 0x4430 ; fs.c:1676      JMP __frame_fault
.org 0x2B30
    LDS16 RP0,[SP+4] ; fs.c:1677      LDS16 RP0,[SP+4]
.org 0x2B33
    STXI16 [RP3+0],RP0 ; fs.c:1678      STXI16 [RP3+0],RP0
.org 0x2B36
    LDS16 RP0,[SP+2] ; fs.c:1679      LDS16 RP0,[SP+2]
.org 0x2B39
    STXI16 [RP3+2],RP0 ; fs.c:1680      STXI16 [RP3+2],RP0
.org 0x2B3C
    LDI16 RP0,0x0000 ; fs.c:1684      LDI16 RP0,0x0000
.org 0x2B40
    STXI16 [RP3+4],RP0 ; fs.c:1685      STXI16 [RP3+4],RP0
.org 0x2B43
    LDXI16 RP0,[RP3+4] ; fs.c:1687      LDXI16 RP0,[RP3+4]
.org 0x2B46
    LDXI16 RP1,[RP3+2] ; fs.c:1688      LDXI16 RP1,[RP3+2]
.org 0x2B49
    CMP16 RP0,RP1 ; fs.c:1689      CMP16 RP0,RP1
.org 0x2B4B
    BHS +31 ; fs.c:1690      BHS L_139
.org 0x2B4D
    LDXI16 RP0,[RP3+0] ; fs.c:1692      LDXI16 RP0,[RP3+0]
.org 0x2B50
    LDXI16 RP1,[RP3+4] ; fs.c:1693      LDXI16 RP1,[RP3+4]
.org 0x2B53
    ADD16 RP0,RP1 ; fs.c:1694      ADD16 RP0,RP1
.org 0x2B55
    PUSH16 RP0 ; fs.c:1695      PUSH16 RP0
.org 0x2B57
    LDI16 RP0,0x0000 ; fs.c:1696      LDI16 RP0,0x0000
.org 0x2B5B
    LDI R1,0x00 ; fs.c:1697      LDI R1,0
.org 0x2B5E
    POP16 RP1 ; fs.c:1698      POP16 RP1
.org 0x2B60
    STX [RP1],R0 ; fs.c:1699      STX [RP1],R0
.org 0x2B62
    LDXI16 RP0,[RP3+4] ; fs.c:1701      LDXI16 RP0,[RP3+4]
.org 0x2B65
    INC16 RP0 ; fs.c:1702      INC16 RP0
.org 0x2B67
    STXI16 [RP3+4],RP0 ; fs.c:1703      STXI16 [RP3+4],RP0
.org 0x2B6A
    JR -41 ; fs.c:1704      JR L_137
.org 0x2B6C
    LDI16 RP0,0x0000 ; fs.c:1708      LDI16 RP0,0
.org 0x2B70
    LDI16 RP1,0x0008 ; fs.c:1710      LDI16 RP1,8
.org 0x2B74
    ADD16 RP3,RP1 ; fs.c:1711      ADD16 RP3,RP1
.org 0x2B76
    RET ; fs.c:1712      RET
.org 0x2B77
    LDI16 RP1,0x0008 ; fs.c:1716      LDI16 RP1,8
.org 0x2B7B
    SUB16 RP3,RP1 ; fs.c:1717      SUB16 RP3,RP1
.org 0x2B7D
    LDI16 RP1,0xA000 ; fs.c:1718      LDI16 RP1,0xA000
.org 0x2B81
    CMP16 RP3,RP1 ; fs.c:1719      CMP16 RP3,RP1
.org 0x2B83
    BHS +3 ; fs.c:1720      BHS +3
.org 0x2B85
    JMP 0x4430 ; fs.c:1721      JMP __frame_fault
.org 0x2B88
    LDS16 RP0,[SP+6] ; fs.c:1722      LDS16 RP0,[SP+6]
.org 0x2B8B
    STXI16 [RP3+0],RP0 ; fs.c:1723      STXI16 [RP3+0],RP0
.org 0x2B8E
    LDS16 RP0,[SP+4] ; fs.c:1724      LDS16 RP0,[SP+4]
.org 0x2B91
    STXI16 [RP3+2],RP0 ; fs.c:1725      STXI16 [RP3+2],RP0
.org 0x2B94
    LDS16 RP0,[SP+2] ; fs.c:1726      LDS16 RP0,[SP+2]
.org 0x2B97
    STXI16 [RP3+4],RP0 ; fs.c:1727      STXI16 [RP3+4],RP0
.org 0x2B9A
    LDI16 RP0,0x0000 ; fs.c:1731      LDI16 RP0,0x0000
.org 0x2B9E
    STXI16 [RP3+6],RP0 ; fs.c:1732      STXI16 [RP3+6],RP0
.org 0x2BA1
    LDXI16 RP0,[RP3+6] ; fs.c:1734      LDXI16 RP0,[RP3+6]
.org 0x2BA4
    LDXI16 RP1,[RP3+4] ; fs.c:1735      LDXI16 RP1,[RP3+4]
.org 0x2BA7
    CMP16 RP0,RP1 ; fs.c:1736      CMP16 RP0,RP1
.org 0x2BA9
    BHS +55 ; fs.c:1737      BHS L_147
.org 0x2BAB
    LDXI16 RP0,[RP3+0] ; fs.c:1739      LDXI16 RP0,[RP3+0]
.org 0x2BAE
    LDXI16 RP1,[RP3+6] ; fs.c:1740      LDXI16 RP1,[RP3+6]
.org 0x2BB1
    ADD16 RP0,RP1 ; fs.c:1741      ADD16 RP0,RP1
.org 0x2BB3
    LDX R0,[RP0] ; fs.c:1742      LDX R0,[RP0]
.org 0x2BB5
    LDI R1,0x00 ; fs.c:1743      LDI R1,0
.org 0x2BB8
    PUSH16 RP0 ; fs.c:1744      PUSH16 RP0
.org 0x2BBA
    LDXI16 RP0,[RP3+2] ; fs.c:1745      LDXI16 RP0,[RP3+2]
.org 0x2BBD
    LDXI16 RP1,[RP3+6] ; fs.c:1746      LDXI16 RP1,[RP3+6]
.org 0x2BC0
    ADD16 RP0,RP1 ; fs.c:1747      ADD16 RP0,RP1
.org 0x2BC2
    LDX R0,[RP0] ; fs.c:1748      LDX R0,[RP0]
.org 0x2BC4
    LDI R1,0x00 ; fs.c:1749      LDI R1,0
.org 0x2BC7
    MOV16 RP1,RP0 ; fs.c:1750      MOV16 RP1,RP0
.org 0x2BC9
    POP16 RP0 ; fs.c:1751      POP16 RP0
.org 0x2BCB
    CMP16 RP0,RP1 ; fs.c:1752      CMP16 RP0,RP1
.org 0x2BCD
    BEQ +9 ; fs.c:1753      BEQ L_148
.org 0x2BCF
    LDI16 RP0,0x0000 ; fs.c:1755      LDI16 RP0,0x0000
.org 0x2BD3
    LDI R1,0x00 ; fs.c:1756      LDI R1,0
.org 0x2BD6
    JR +23 ; fs.c:1757      JR L_140
.org 0x2BD8
    LDXI16 RP0,[RP3+6] ; fs.c:1760      LDXI16 RP0,[RP3+6]
.org 0x2BDB
    INC16 RP0 ; fs.c:1761      INC16 RP0
.org 0x2BDD
    STXI16 [RP3+6],RP0 ; fs.c:1762      STXI16 [RP3+6],RP0
.org 0x2BE0
    JR -65 ; fs.c:1763      JR L_145
.org 0x2BE2
    LDI16 RP0,0x0001 ; fs.c:1766      LDI16 RP0,0x0001
.org 0x2BE6
    LDI R1,0x00 ; fs.c:1767      LDI R1,0
.org 0x2BE9
    JR +4 ; fs.c:1768      JR L_140
.org 0x2BEB
    LDI16 RP0,0x0000 ; fs.c:1770      LDI16 RP0,0
.org 0x2BEF
    LDI16 RP1,0x0008 ; fs.c:1772      LDI16 RP1,8
.org 0x2BF3
    ADD16 RP3,RP1 ; fs.c:1773      ADD16 RP3,RP1
.org 0x2BF5
    RET ; fs.c:1774      RET
.org 0x2BF6
    LDI16 RP1,0x0018 ; fs.c:1778      LDI16 RP1,24
.org 0x2BFA
    SUB16 RP3,RP1 ; fs.c:1779      SUB16 RP3,RP1
.org 0x2BFC
    LDI16 RP1,0xA000 ; fs.c:1780      LDI16 RP1,0xA000
.org 0x2C00
    CMP16 RP3,RP1 ; fs.c:1781      CMP16 RP3,RP1
.org 0x2C02
    BHS +3 ; fs.c:1782      BHS +3
.org 0x2C04
    JMP 0x4430 ; fs.c:1783      JMP __frame_fault
.org 0x2C07
    LDS16 RP0,[SP+4] ; fs.c:1784      LDS16 RP0,[SP+4]
.org 0x2C0A
    STXI16 [RP3+0],RP0 ; fs.c:1785      STXI16 [RP3+0],RP0
.org 0x2C0D
    LDS16 RP0,[SP+2] ; fs.c:1786      LDS16 RP0,[SP+2]
.org 0x2C10
    STXI16 [RP3+2],RP0 ; fs.c:1787      STXI16 [RP3+2],RP0
.org 0x2C13
    MOV16 RP0,RP3 ; fs.c:1790      MOV16 RP0,RP3
.org 0x2C15
    LDI16 RP1,0x0008 ; fs.c:1791      LDI16 RP1,8
.org 0x2C19
    ADD16 RP1,RP3 ; fs.c:1792      ADD16 RP1,RP3
.org 0x2C1B
    CALL 0x4433 ; fs.c:1793      CALL __os_copy4
.org 0x2C1E
    MOV16 RP0,RP1 ; fs.c:1794      MOV16 RP0,RP1
.org 0x2C20
    PUSH16 RP0 ; fs.c:1795      PUSH16 RP0
.org 0x2C22
    LDI16 RP0,0x0002 ; fs.c:1796      LDI16 RP0,0x0002
.org 0x2C26
    MOV16 RP2,RP0 ; fs.c:1797      MOV16 RP2,RP0
.org 0x2C28
    LDI16 RP0,0x000C ; fs.c:1798      LDI16 RP0,12
.org 0x2C2C
    ADD16 RP0,RP3 ; fs.c:1799      ADD16 RP0,RP3
.org 0x2C2E
    STX16 [RP0],RP2 ; fs.c:1800      STX16 [RP0],RP2
.org 0x2C30
    LDI16 RP1,0x0000 ; fs.c:1801      LDI16 RP1,0
.org 0x2C34
    TEST R5,R5 ; fs.c:1802      TEST R5,R5
.org 0x2C36
    BPL +4 ; fs.c:1803      BPL +4
.org 0x2C38
    LDI16 RP1,0xFFFF ; fs.c:1804      LDI16 RP1,65535
.org 0x2C3C
    STXI16 [RP0+2],RP1 ; fs.c:1805      STXI16 [RP0+2],RP1
.org 0x2C3F
    MOV16 RP1,RP0 ; fs.c:1806      MOV16 RP1,RP0
.org 0x2C41
    POP16 RP0 ; fs.c:1807      POP16 RP0
.org 0x2C43
    PUSH16 RP3 ; fs.c:1808      PUSH16 RP3
.org 0x2C45
    LDXI16 RP2,[RP0+2] ; fs.c:1809      LDXI16 RP2,[RP0+2]
.org 0x2C48
    LDXI16 RP3,[RP1+2] ; fs.c:1810      LDXI16 RP3,[RP1+2]
.org 0x2C4B
    CMP16 RP2,RP3 ; fs.c:1811      CMP16 RP2,RP3
.org 0x2C4D
    BLO +16 ; fs.c:1812      BLO L_155
.org 0x2C4F
    BNE +20 ; fs.c:1813      BNE L_156
.org 0x2C51
    LDXI16 RP2,[RP0+0] ; fs.c:1814      LDXI16 RP2,[RP0+0]
.org 0x2C54
    LDXI16 RP3,[RP1+0] ; fs.c:1815      LDXI16 RP3,[RP1+0]
.org 0x2C57
    CMP16 RP2,RP3 ; fs.c:1816      CMP16 RP2,RP3
.org 0x2C59
    BLO +4 ; fs.c:1817      BLO L_155
.org 0x2C5B
    BNE +8 ; fs.c:1818      BNE L_156
.org 0x2C5D
    JR +12 ; fs.c:1819      JR L_157
.org 0x2C5F
    LDI16 RP0,0x0000 ; fs.c:1821      LDI16 RP0,0
.org 0x2C63
    JR +10 ; fs.c:1822      JR L_158
.org 0x2C65
    LDI16 RP0,0x0001 ; fs.c:1824      LDI16 RP0,1
.org 0x2C69
    JR +4 ; fs.c:1825      JR L_158
.org 0x2C6B
    LDI16 RP0,0x0001 ; fs.c:1827      LDI16 RP0,1
.org 0x2C6F
    POP16 RP3 ; fs.c:1829      POP16 RP3
.org 0x2C71
    OR R0,R1 ; fs.c:1830      OR R0,R1
.org 0x2C73
    BEQ +92 ; fs.c:1831      BEQ L_153
.org 0x2C75
    MOV16 RP0,RP3 ; fs.c:1833      MOV16 RP0,RP3
.org 0x2C77
    LDI16 RP1,0x0010 ; fs.c:1834      LDI16 RP1,16
.org 0x2C7B
    ADD16 RP1,RP3 ; fs.c:1835      ADD16 RP1,RP3
.org 0x2C7D
    CALL 0x4433 ; fs.c:1836      CALL __os_copy4
.org 0x2C80
    MOV16 RP0,RP1 ; fs.c:1837      MOV16 RP0,RP1
.org 0x2C82
    PUSH16 RP0 ; fs.c:1838      PUSH16 RP0
.org 0x2C84
    LDI16 RP0,0x8411 ; fs.c:1839      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x2C88
    LDI16 RP1,0x0014 ; fs.c:1840      LDI16 RP1,20
.org 0x2C8C
    ADD16 RP1,RP3 ; fs.c:1841      ADD16 RP1,RP3
.org 0x2C8E
    CALL 0x4433 ; fs.c:1842      CALL __os_copy4
.org 0x2C91
    MOV16 RP0,RP1 ; fs.c:1843      MOV16 RP0,RP1
.org 0x2C93
    MOV16 RP1,RP0 ; fs.c:1844      MOV16 RP1,RP0
.org 0x2C95
    POP16 RP0 ; fs.c:1845      POP16 RP0
.org 0x2C97
    PUSH16 RP3 ; fs.c:1846      PUSH16 RP3
.org 0x2C99
    LDXI16 RP2,[RP0+2] ; fs.c:1847      LDXI16 RP2,[RP0+2]
.org 0x2C9C
    LDXI16 RP3,[RP1+2] ; fs.c:1848      LDXI16 RP3,[RP1+2]
.org 0x2C9F
    CMP16 RP2,RP3 ; fs.c:1849      CMP16 RP2,RP3
.org 0x2CA1
    BLO +16 ; fs.c:1850      BLO L_159
.org 0x2CA3
    BNE +20 ; fs.c:1851      BNE L_160
.org 0x2CA5
    LDXI16 RP2,[RP0+0] ; fs.c:1852      LDXI16 RP2,[RP0+0]
.org 0x2CA8
    LDXI16 RP3,[RP1+0] ; fs.c:1853      LDXI16 RP3,[RP1+0]
.org 0x2CAB
    CMP16 RP2,RP3 ; fs.c:1854      CMP16 RP2,RP3
.org 0x2CAD
    BLO +4 ; fs.c:1855      BLO L_159
.org 0x2CAF
    BNE +8 ; fs.c:1856      BNE L_160
.org 0x2CB1
    JR +12 ; fs.c:1857      JR L_161
.org 0x2CB3
    LDI16 RP0,0x0001 ; fs.c:1859      LDI16 RP0,1
.org 0x2CB7
    JR +10 ; fs.c:1860      JR L_162
.org 0x2CB9
    LDI16 RP0,0x0000 ; fs.c:1862      LDI16 RP0,0
.org 0x2CBD
    JR +4 ; fs.c:1863      JR L_162
.org 0x2CBF
    LDI16 RP0,0x0001 ; fs.c:1865      LDI16 RP0,1
.org 0x2CC3
    POP16 RP3 ; fs.c:1867      POP16 RP3
.org 0x2CC5
    OR R0,R1 ; fs.c:1868      OR R0,R1
.org 0x2CC7
    LDI16 RP0,0x0000 ; fs.c:1869      LDI16 RP0,0
.org 0x2CCB
    BEQ +2 ; fs.c:1870      BEQ +2
.org 0x2CCD
    INC16 RP0 ; fs.c:1871      INC16 RP0
.org 0x2CCF
    JR +4 ; fs.c:1872      JR L_154
.org 0x2CD1
    LDI16 RP0,0x0000 ; fs.c:1874      LDI16 RP0,0
.org 0x2CD5
    LDI R1,0x00 ; fs.c:1876      LDI R1,0
.org 0x2CD8
    JR +4 ; fs.c:1877      JR L_150
.org 0x2CDA
    LDI16 RP0,0x0000 ; fs.c:1879      LDI16 RP0,0
.org 0x2CDE
    LDI16 RP1,0x0018 ; fs.c:1881      LDI16 RP1,24
.org 0x2CE2
    ADD16 RP3,RP1 ; fs.c:1882      ADD16 RP3,RP1
.org 0x2CE4
    RET ; fs.c:1883      RET
.org 0x2CE5
    LDI16 RP1,0x0010 ; fs.c:1887      LDI16 RP1,16
.org 0x2CE9
    SUB16 RP3,RP1 ; fs.c:1888      SUB16 RP3,RP1
.org 0x2CEB
    LDI16 RP1,0xA000 ; fs.c:1889      LDI16 RP1,0xA000
.org 0x2CEF
    CMP16 RP3,RP1 ; fs.c:1890      CMP16 RP3,RP1
.org 0x2CF1
    BHS +3 ; fs.c:1891      BHS +3
.org 0x2CF3
    JMP 0x4430 ; fs.c:1892      JMP __frame_fault
.org 0x2CF6
    LDS16 RP0,[SP+6] ; fs.c:1893      LDS16 RP0,[SP+6]
.org 0x2CF9
    STXI16 [RP3+0],RP0 ; fs.c:1894      STXI16 [RP3+0],RP0
.org 0x2CFC
    LDS16 RP0,[SP+4] ; fs.c:1895      LDS16 RP0,[SP+4]
.org 0x2CFF
    STXI16 [RP3+2],RP0 ; fs.c:1896      STXI16 [RP3+2],RP0
.org 0x2D02
    LDS16 RP0,[SP+2] ; fs.c:1897      LDS16 RP0,[SP+2]
.org 0x2D05
    STXI16 [RP3+4],RP0 ; fs.c:1898      STXI16 [RP3+4],RP0
.org 0x2D08
    MOV16 RP0,RP3 ; fs.c:1901      MOV16 RP0,RP3
.org 0x2D0A
    LDI16 RP1,0x0008 ; fs.c:1902      LDI16 RP1,8
.org 0x2D0E
    ADD16 RP1,RP3 ; fs.c:1903      ADD16 RP1,RP3
.org 0x2D10
    CALL 0x4433 ; fs.c:1904      CALL __os_copy4
.org 0x2D13
    MOV16 RP0,RP1 ; fs.c:1905      MOV16 RP0,RP1
.org 0x2D15
    LDX16 RP0,[RP0] ; fs.c:1906      LDX16 RP0,[RP0]
.org 0x2D17
    PUSH16 RP0 ; fs.c:1907      PUSH16 RP0
.org 0x2D19
    MOV16 RP0,RP3 ; fs.c:1908      MOV16 RP0,RP3
.org 0x2D1B
    LDI16 RP1,0x000C ; fs.c:1909      LDI16 RP1,12
.org 0x2D1F
    ADD16 RP1,RP3 ; fs.c:1910      ADD16 RP1,RP3
.org 0x2D21
    CALL 0x4433 ; fs.c:1911      CALL __os_copy4
.org 0x2D24
    MOV16 RP0,RP1 ; fs.c:1912      MOV16 RP0,RP1
.org 0x2D26
    LDI R5,0x00 ; fs.c:1913      LDI R5,0
.org 0x2D29
    LDXI R4,[RP0+2] ; fs.c:1914      LDXI R4,[RP0+2]
.org 0x2D2C
    STXI [RP0+0],R4 ; fs.c:1915      STXI [RP0+0],R4
.org 0x2D2F
    LDXI R4,[RP0+3] ; fs.c:1916      LDXI R4,[RP0+3]
.org 0x2D32
    STXI [RP0+1],R4 ; fs.c:1917      STXI [RP0+1],R4
.org 0x2D35
    STXI [RP0+2],R5 ; fs.c:1918      STXI [RP0+2],R5
.org 0x2D38
    STXI [RP0+3],R5 ; fs.c:1919      STXI [RP0+3],R5
.org 0x2D3B
    LDX16 RP0,[RP0] ; fs.c:1920      LDX16 RP0,[RP0]
.org 0x2D3D
    PUSH16 RP0 ; fs.c:1921      PUSH16 RP0
.org 0x2D3F
    LDXI16 RP0,[RP3+4] ; fs.c:1922      LDXI16 RP0,[RP3+4]
.org 0x2D42
    PUSH16 RP0 ; fs.c:1923      PUSH16 RP0
.org 0x2D44
    CALL 0x0FA6 ; fs.c:1924      CALL c_61686E385F73645F72656164
.org 0x2D47
    ADJSP +6 ; fs.c:1925      ADJSP +6
.org 0x2D49
    JR +4 ; fs.c:1926      JR L_163
.org 0x2D4B
    LDI16 RP0,0x0000 ; fs.c:1928      LDI16 RP0,0
.org 0x2D4F
    LDI16 RP1,0x0010 ; fs.c:1930      LDI16 RP1,16
.org 0x2D53
    ADD16 RP3,RP1 ; fs.c:1931      ADD16 RP3,RP1
.org 0x2D55
    RET ; fs.c:1932      RET
.org 0x2D56
    LDI16 RP1,0x020E ; fs.c:1936      LDI16 RP1,526
.org 0x2D5A
    SUB16 RP3,RP1 ; fs.c:1937      SUB16 RP3,RP1
.org 0x2D5C
    LDI16 RP1,0xA000 ; fs.c:1938      LDI16 RP1,0xA000
.org 0x2D60
    CMP16 RP3,RP1 ; fs.c:1939      CMP16 RP3,RP1
.org 0x2D62
    BHS +3 ; fs.c:1940      BHS +3
.org 0x2D64
    JMP 0x4430 ; fs.c:1941      JMP __frame_fault
.org 0x2D67
    LDS16 RP0,[SP+4] ; fs.c:1942      LDS16 RP0,[SP+4]
.org 0x2D6A
    STXI16 [RP3+0],RP0 ; fs.c:1943      STXI16 [RP3+0],RP0
.org 0x2D6D
    LDS16 RP0,[SP+2] ; fs.c:1944      LDS16 RP0,[SP+2]
.org 0x2D70
    STXI16 [RP3+2],RP0 ; fs.c:1945      STXI16 [RP3+2],RP0
.org 0x2D73
    LD R0,[0x8410] ; fs.c:1950      LD R0,[c_77726974655F6C6F636B6564]
.org 0x2D77
    LDI R1,0x00 ; fs.c:1951      LDI R1,0
.org 0x2D7A
    OR R0,R1 ; fs.c:1952      OR R0,R1
.org 0x2D7C
    BEQ +7 ; fs.c:1953      BEQ L_171
.org 0x2D7E
    LDI16 RP0,0x7206 ; fs.c:1955      LDI16 RP0,0x7206
.org 0x2D82
    JMP 0x2E6C ; fs.c:1956      JMP L_166
.org 0x2D85
    MOV16 RP0,RP3 ; fs.c:1959      MOV16 RP0,RP3
.org 0x2D87
    LDI16 RP1,0x0206 ; fs.c:1960      LDI16 RP1,518
.org 0x2D8B
    ADD16 RP1,RP3 ; fs.c:1961      ADD16 RP1,RP3
.org 0x2D8D
    CALL 0x4433 ; fs.c:1962      CALL __os_copy4
.org 0x2D90
    MOV16 RP0,RP1 ; fs.c:1963      MOV16 RP0,RP1
.org 0x2D92
    LDX16 RP0,[RP0] ; fs.c:1964      LDX16 RP0,[RP0]
.org 0x2D94
    PUSH16 RP0 ; fs.c:1965      PUSH16 RP0
.org 0x2D96
    MOV16 RP0,RP3 ; fs.c:1966      MOV16 RP0,RP3
.org 0x2D98
    LDI16 RP1,0x020A ; fs.c:1967      LDI16 RP1,522
.org 0x2D9C
    ADD16 RP1,RP3 ; fs.c:1968      ADD16 RP1,RP3
.org 0x2D9E
    CALL 0x4433 ; fs.c:1969      CALL __os_copy4
.org 0x2DA1
    MOV16 RP0,RP1 ; fs.c:1970      MOV16 RP0,RP1
.org 0x2DA3
    LDI R5,0x00 ; fs.c:1971      LDI R5,0
.org 0x2DA6
    LDXI R4,[RP0+2] ; fs.c:1972      LDXI R4,[RP0+2]
.org 0x2DA9
    STXI [RP0+0],R4 ; fs.c:1973      STXI [RP0+0],R4
.org 0x2DAC
    LDXI R4,[RP0+3] ; fs.c:1974      LDXI R4,[RP0+3]
.org 0x2DAF
    STXI [RP0+1],R4 ; fs.c:1975      STXI [RP0+1],R4
.org 0x2DB2
    STXI [RP0+2],R5 ; fs.c:1976      STXI [RP0+2],R5
.org 0x2DB5
    STXI [RP0+3],R5 ; fs.c:1977      STXI [RP0+3],R5
.org 0x2DB8
    LDX16 RP0,[RP0] ; fs.c:1978      LDX16 RP0,[RP0]
.org 0x2DBA
    PUSH16 RP0 ; fs.c:1979      PUSH16 RP0
.org 0x2DBC
    LDI16 RP0,0x8010 ; fs.c:1980      LDI16 RP0,c_736563746F72
.org 0x2DC0
    PUSH16 RP0 ; fs.c:1981      PUSH16 RP0
.org 0x2DC2
    CALL 0x0FA9 ; fs.c:1982      CALL c_61686E385F73645F7772697465
.org 0x2DC5
    ADJSP +6 ; fs.c:1983      ADJSP +6
.org 0x2DC7
    STXI16 [RP3+4],RP0 ; fs.c:1984      STXI16 [RP3+4],RP0
.org 0x2DCA
    LDXI16 RP0,[RP3+4] ; fs.c:1986      LDXI16 RP0,[RP3+4]
.org 0x2DCD
    OR R0,R1 ; fs.c:1987      OR R0,R1
.org 0x2DCF
    LDI16 RP0,0x0000 ; fs.c:1988      LDI16 RP0,0
.org 0x2DD3
    BNE +2 ; fs.c:1989      BNE +2
.org 0x2DD5
    INC16 RP0 ; fs.c:1990      INC16 RP0
.org 0x2DD7
    OR R0,R1 ; fs.c:1991      OR R0,R1
.org 0x2DD9
    BEQ +39 ; fs.c:1992      BEQ L_173
.org 0x2DDB
    MOV16 RP0,RP3 ; fs.c:1994      MOV16 RP0,RP3
.org 0x2DDD
    LDI16 RP1,0x0206 ; fs.c:1995      LDI16 RP1,518
.org 0x2DE1
    ADD16 RP1,RP3 ; fs.c:1996      ADD16 RP1,RP3
.org 0x2DE3
    CALL 0x4433 ; fs.c:1997      CALL __os_copy4
.org 0x2DE6
    MOV16 RP0,RP1 ; fs.c:1998      MOV16 RP0,RP1
.org 0x2DE8
    LDXI16 RP1,[RP0+0] ; fs.c:1999      LDXI16 RP1,[RP0+0]
.org 0x2DEB
    PUSH16 RP1 ; fs.c:2000      PUSH16 RP1
.org 0x2DED
    LDXI16 RP1,[RP0+2] ; fs.c:2001      LDXI16 RP1,[RP0+2]
.org 0x2DF0
    PUSH16 RP1 ; fs.c:2002      PUSH16 RP1
.org 0x2DF2
    LDI16 RP0,0x0006 ; fs.c:2003      LDI16 RP0,6
.org 0x2DF6
    ADD16 RP0,RP3 ; fs.c:2004      ADD16 RP0,RP3
.org 0x2DF8
    PUSH16 RP0 ; fs.c:2005      PUSH16 RP0
.org 0x2DFA
    CALL 0x2CE5 ; fs.c:2006      CALL c_726561645F736563746F72
.org 0x2DFD
    ADJSP +6 ; fs.c:2007      ADJSP +6
.org 0x2DFF
    STXI16 [RP3+4],RP0 ; fs.c:2008      STXI16 [RP3+4],RP0
.org 0x2E02
    LDXI16 RP0,[RP3+4] ; fs.c:2011      LDXI16 RP0,[RP3+4]
.org 0x2E05
    OR R0,R1 ; fs.c:2012      OR R0,R1
.org 0x2E07
    LDI16 RP0,0x0000 ; fs.c:2013      LDI16 RP0,0
.org 0x2E0B
    BNE +2 ; fs.c:2014      BNE +2
.org 0x2E0D
    INC16 RP0 ; fs.c:2015      INC16 RP0
.org 0x2E0F
    OR R0,R1 ; fs.c:2016      OR R0,R1
.org 0x2E11
    BEQ +47 ; fs.c:2017      BEQ L_177
.org 0x2E13
    LDI16 RP0,0x8010 ; fs.c:2019      LDI16 RP0,c_736563746F72
.org 0x2E17
    PUSH16 RP0 ; fs.c:2020      PUSH16 RP0
.org 0x2E19
    LDI16 RP0,0x0006 ; fs.c:2021      LDI16 RP0,6
.org 0x2E1D
    ADD16 RP0,RP3 ; fs.c:2022      ADD16 RP0,RP3
.org 0x2E1F
    PUSH16 RP0 ; fs.c:2023      PUSH16 RP0
.org 0x2E21
    LDI16 RP0,0x0200 ; fs.c:2024      LDI16 RP0,0x0200
.org 0x2E25
    PUSH16 RP0 ; fs.c:2025      PUSH16 RP0
.org 0x2E27
    CALL 0x2B77 ; fs.c:2026      CALL c_657175616C
.org 0x2E2A
    ADJSP +6 ; fs.c:2027      ADJSP +6
.org 0x2E2C
    OR R0,R1 ; fs.c:2028      OR R0,R1
.org 0x2E2E
    LDI16 RP0,0x0000 ; fs.c:2029      LDI16 RP0,0
.org 0x2E32
    BNE +2 ; fs.c:2030      BNE +2
.org 0x2E34
    INC16 RP0 ; fs.c:2031      INC16 RP0
.org 0x2E36
    OR R0,R1 ; fs.c:2032      OR R0,R1
.org 0x2E38
    LDI16 RP0,0x0000 ; fs.c:2033      LDI16 RP0,0
.org 0x2E3C
    BEQ +2 ; fs.c:2034      BEQ +2
.org 0x2E3E
    INC16 RP0 ; fs.c:2035      INC16 RP0
.org 0x2E40
    JR +4 ; fs.c:2036      JR L_178
.org 0x2E42
    LDI16 RP0,0x0000 ; fs.c:2038      LDI16 RP0,0
.org 0x2E46
    OR R0,R1 ; fs.c:2040      OR R0,R1
.org 0x2E48
    BEQ +7 ; fs.c:2041      BEQ L_175
.org 0x2E4A
    LDI16 RP0,0x7208 ; fs.c:2043      LDI16 RP0,0x7208
.org 0x2E4E
    STXI16 [RP3+4],RP0 ; fs.c:2044      STXI16 [RP3+4],RP0
.org 0x2E51
    LDXI16 RP0,[RP3+4] ; fs.c:2047      LDXI16 RP0,[RP3+4]
.org 0x2E54
    OR R0,R1 ; fs.c:2048      OR R0,R1
.org 0x2E56
    BEQ +11 ; fs.c:2049      BEQ L_179
.org 0x2E58
    LDI16 RP0,0x0001 ; fs.c:2051      LDI16 RP0,0x0001
.org 0x2E5C
    LDI R1,0x00 ; fs.c:2052      LDI R1,0
.org 0x2E5F
    ST [0x8410],R0 ; fs.c:2053      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x2E63
    LDXI16 RP0,[RP3+4] ; fs.c:2056      LDXI16 RP0,[RP3+4]
.org 0x2E66
    JR +4 ; fs.c:2057      JR L_166
.org 0x2E68
    LDI16 RP0,0x0000 ; fs.c:2059      LDI16 RP0,0
.org 0x2E6C
    LDI16 RP1,0x020E ; fs.c:2061      LDI16 RP1,526
.org 0x2E70
    ADD16 RP3,RP1 ; fs.c:2062      ADD16 RP3,RP1
.org 0x2E72
    RET ; fs.c:2063      RET
.org 0x2E73
    LDI16 RP1,0x0010 ; fs.c:2067      LDI16 RP1,16
.org 0x2E77
    SUB16 RP3,RP1 ; fs.c:2068      SUB16 RP3,RP1
.org 0x2E79
    LDI16 RP1,0xA000 ; fs.c:2069      LDI16 RP1,0xA000
.org 0x2E7D
    CMP16 RP3,RP1 ; fs.c:2070      CMP16 RP3,RP1
.org 0x2E7F
    BHS +3 ; fs.c:2071      BHS +3
.org 0x2E81
    JMP 0x4430 ; fs.c:2072      JMP __frame_fault
.org 0x2E84
    LDS16 RP0,[SP+4] ; fs.c:2073      LDS16 RP0,[SP+4]
.org 0x2E87
    STXI16 [RP3+0],RP0 ; fs.c:2074      STXI16 [RP3+0],RP0
.org 0x2E8A
    LDS16 RP0,[SP+2] ; fs.c:2075      LDS16 RP0,[SP+2]
.org 0x2E8D
    STXI16 [RP3+2],RP0 ; fs.c:2076      STXI16 [RP3+2],RP0
.org 0x2E90
    MOV16 RP0,RP3 ; fs.c:2079      MOV16 RP0,RP3
.org 0x2E92
    LDI16 RP1,0x0008 ; fs.c:2080      LDI16 RP1,8
.org 0x2E96
    ADD16 RP1,RP3 ; fs.c:2081      ADD16 RP1,RP3
.org 0x2E98
    CALL 0x4433 ; fs.c:2082      CALL __os_copy4
.org 0x2E9B
    MOV16 RP0,RP1 ; fs.c:2083      MOV16 RP0,RP1
.org 0x2E9D
    LDXI16 RP1,[RP0+0] ; fs.c:2084      LDXI16 RP1,[RP0+0]
.org 0x2EA0
    PUSH16 RP1 ; fs.c:2085      PUSH16 RP1
.org 0x2EA2
    LDXI16 RP1,[RP0+2] ; fs.c:2086      LDXI16 RP1,[RP0+2]
.org 0x2EA5
    PUSH16 RP1 ; fs.c:2087      PUSH16 RP1
.org 0x2EA7
    CALL 0x2BF6 ; fs.c:2088      CALL c_6C6567616C
.org 0x2EAA
    ADJSP +4 ; fs.c:2089      ADJSP +4
.org 0x2EAC
    OR R0,R1 ; fs.c:2090      OR R0,R1
.org 0x2EAE
    LDI16 RP0,0x0000 ; fs.c:2091      LDI16 RP0,0
.org 0x2EB2
    BNE +2 ; fs.c:2092      BNE +2
.org 0x2EB4
    INC16 RP0 ; fs.c:2093      INC16 RP0
.org 0x2EB6
    OR R0,R1 ; fs.c:2094      OR R0,R1
.org 0x2EB8
    BEQ +6 ; fs.c:2095      BEQ L_184
.org 0x2EBA
    LDI16 RP0,0x7202 ; fs.c:2097      LDI16 RP0,0x7202
.org 0x2EBE
    JR +111 ; fs.c:2098      JR L_181
.org 0x2EC0
    LDI16 RP0,0x8415 ; fs.c:2100      LDI16 RP0,c_646174615F7374617274
.org 0x2EC4
    LDI16 RP1,0x0008 ; fs.c:2101      LDI16 RP1,8
.org 0x2EC8
    ADD16 RP1,RP3 ; fs.c:2102      ADD16 RP1,RP3
.org 0x2ECA
    CALL 0x4433 ; fs.c:2103      CALL __os_copy4
.org 0x2ECD
    MOV16 RP0,RP1 ; fs.c:2104      MOV16 RP0,RP1
.org 0x2ECF
    PUSH16 RP0 ; fs.c:2105      PUSH16 RP0
.org 0x2ED1
    MOV16 RP0,RP3 ; fs.c:2106      MOV16 RP0,RP3
.org 0x2ED3
    LDI16 RP1,0x000C ; fs.c:2107      LDI16 RP1,12
.org 0x2ED7
    ADD16 RP1,RP3 ; fs.c:2108      ADD16 RP1,RP3
.org 0x2ED9
    CALL 0x4433 ; fs.c:2109      CALL __os_copy4
.org 0x2EDC
    MOV16 RP0,RP1 ; fs.c:2110      MOV16 RP0,RP1
.org 0x2EDE
    MOV16 RP1,RP0 ; fs.c:2111      MOV16 RP1,RP0
.org 0x2EE0
    POP16 RP0 ; fs.c:2112      POP16 RP0
.org 0x2EE2
    PUSH16 RP3 ; fs.c:2113      PUSH16 RP3
.org 0x2EE4
    LDXI16 RP2,[RP0+0] ; fs.c:2114      LDXI16 RP2,[RP0+0]
.org 0x2EE7
    LDXI16 RP3,[RP1+0] ; fs.c:2115      LDXI16 RP3,[RP1+0]
.org 0x2EEA
    ADD16 RP2,RP3 ; fs.c:2116      ADD16 RP2,RP3
.org 0x2EEC
    STXI16 [RP0+0],RP2 ; fs.c:2117      STXI16 [RP0+0],RP2
.org 0x2EEF
    LDXI16 RP2,[RP0+2] ; fs.c:2118      LDXI16 RP2,[RP0+2]
.org 0x2EF2
    LDXI16 RP3,[RP1+2] ; fs.c:2119      LDXI16 RP3,[RP1+2]
.org 0x2EF5
    ADC16 RP2,RP3 ; fs.c:2120      ADC16 RP2,RP3
.org 0x2EF7
    STXI16 [RP0+2],RP2 ; fs.c:2121      STXI16 [RP0+2],RP2
.org 0x2EFA
    POP16 RP3 ; fs.c:2122      POP16 RP3
.org 0x2EFC
    LDI16 RP2,0x0002 ; fs.c:2123      LDI16 RP2,2
.org 0x2F00
    LDXI16 RP1,[RP0+0] ; fs.c:2124      LDXI16 RP1,[RP0+0]
.org 0x2F03
    SUB16 RP1,RP2 ; fs.c:2125      SUB16 RP1,RP2
.org 0x2F05
    STXI16 [RP0+0],RP1 ; fs.c:2126      STXI16 [RP0+0],RP1
.org 0x2F08
    LDI16 RP2,0x0000 ; fs.c:2127      LDI16 RP2,0
.org 0x2F0C
    LDXI16 RP1,[RP0+2] ; fs.c:2128      LDXI16 RP1,[RP0+2]
.org 0x2F0F
    SBC16 RP1,RP2 ; fs.c:2129      SBC16 RP1,RP2
.org 0x2F11
    STXI16 [RP0+2],RP1 ; fs.c:2130      STXI16 [RP0+2],RP1
.org 0x2F14
    LDXI16 RP1,[RP0+0] ; fs.c:2131      LDXI16 RP1,[RP0+0]
.org 0x2F17
    PUSH16 RP1 ; fs.c:2132      PUSH16 RP1
.org 0x2F19
    LDXI16 RP1,[RP0+2] ; fs.c:2133      LDXI16 RP1,[RP0+2]
.org 0x2F1C
    PUSH16 RP1 ; fs.c:2134      PUSH16 RP1
.org 0x2F1E
    LDI16 RP0,0x8010 ; fs.c:2135      LDI16 RP0,c_736563746F72
.org 0x2F22
    PUSH16 RP0 ; fs.c:2136      PUSH16 RP0
.org 0x2F24
    CALL 0x2CE5 ; fs.c:2137      CALL c_726561645F736563746F72
.org 0x2F27
    ADJSP +6 ; fs.c:2138      ADJSP +6
.org 0x2F29
    JR +4 ; fs.c:2139      JR L_181
.org 0x2F2B
    LDI16 RP0,0x0000 ; fs.c:2141      LDI16 RP0,0
.org 0x2F2F
    LDI16 RP1,0x0010 ; fs.c:2143      LDI16 RP1,16
.org 0x2F33
    ADD16 RP3,RP1 ; fs.c:2144      ADD16 RP3,RP1
.org 0x2F35
    RET ; fs.c:2145      RET
.org 0x2F36
    LDI16 RP1,0x0024 ; fs.c:2149      LDI16 RP1,36
.org 0x2F3A
    SUB16 RP3,RP1 ; fs.c:2150      SUB16 RP3,RP1
.org 0x2F3C
    LDI16 RP1,0xA000 ; fs.c:2151      LDI16 RP1,0xA000
.org 0x2F40
    CMP16 RP3,RP1 ; fs.c:2152      CMP16 RP3,RP1
.org 0x2F42
    BHS +3 ; fs.c:2153      BHS +3
.org 0x2F44
    JMP 0x4430 ; fs.c:2154      JMP __frame_fault
.org 0x2F47
    LDS16 RP0,[SP+6] ; fs.c:2155      LDS16 RP0,[SP+6]
.org 0x2F4A
    STXI16 [RP3+0],RP0 ; fs.c:2156      STXI16 [RP3+0],RP0
.org 0x2F4D
    LDS16 RP0,[SP+4] ; fs.c:2157      LDS16 RP0,[SP+4]
.org 0x2F50
    STXI16 [RP3+2],RP0 ; fs.c:2158      STXI16 [RP3+2],RP0
.org 0x2F53
    LDS16 RP0,[SP+2] ; fs.c:2159      LDS16 RP0,[SP+2]
.org 0x2F56
    STXI16 [RP3+4],RP0 ; fs.c:2160      STXI16 [RP3+4],RP0
.org 0x2F59
    MOV16 RP0,RP3 ; fs.c:2165      MOV16 RP0,RP3
.org 0x2F5B
    LDI16 RP1,0x000C ; fs.c:2166      LDI16 RP1,12
.org 0x2F5F
    ADD16 RP1,RP3 ; fs.c:2167      ADD16 RP1,RP3
.org 0x2F61
    CALL 0x4433 ; fs.c:2168      CALL __os_copy4
.org 0x2F64
    MOV16 RP0,RP1 ; fs.c:2169      MOV16 RP0,RP1
.org 0x2F66
    LDXI16 RP1,[RP0+0] ; fs.c:2170      LDXI16 RP1,[RP0+0]
.org 0x2F69
    PUSH16 RP1 ; fs.c:2171      PUSH16 RP1
.org 0x2F6B
    LDXI16 RP1,[RP0+2] ; fs.c:2172      LDXI16 RP1,[RP0+2]
.org 0x2F6E
    PUSH16 RP1 ; fs.c:2173      PUSH16 RP1
.org 0x2F70
    LDI16 RP0,0x0008 ; fs.c:2174      LDI16 RP0,8
.org 0x2F74
    ADD16 RP0,RP3 ; fs.c:2175      ADD16 RP0,RP3
.org 0x2F76
    PUSH16 RP0 ; fs.c:2176      PUSH16 RP0
.org 0x2F78
    CALL 0x3EBB ; fs.c:2177      CALL c_6661745F726177
.org 0x2F7B
    ADJSP +6 ; fs.c:2178      ADJSP +6
.org 0x2F7D
    STXI16 [RP3+6],RP0 ; fs.c:2179      STXI16 [RP3+6],RP0
.org 0x2F80
    LDXI16 RP0,[RP3+6] ; fs.c:2180      LDXI16 RP0,[RP3+6]
.org 0x2F83
    OR R0,R1 ; fs.c:2181      OR R0,R1
.org 0x2F85
    BEQ +6 ; fs.c:2182      BEQ L_191
.org 0x2F87
    LDXI16 RP0,[RP3+6] ; fs.c:2184      LDXI16 RP0,[RP3+6]
.org 0x2F8A
    JMP 0x3176 ; fs.c:2185      JMP L_186
.org 0x2F8D
    LDI16 RP0,0x0008 ; fs.c:2188      LDI16 RP0,8
.org 0x2F91
    ADD16 RP0,RP3 ; fs.c:2189      ADD16 RP0,RP3
.org 0x2F93
    LDI16 RP1,0x000C ; fs.c:2190      LDI16 RP1,12
.org 0x2F97
    ADD16 RP1,RP3 ; fs.c:2191      ADD16 RP1,RP3
.org 0x2F99
    CALL 0x4433 ; fs.c:2192      CALL __os_copy4
.org 0x2F9C
    MOV16 RP0,RP1 ; fs.c:2193      MOV16 RP0,RP1
.org 0x2F9E
    PUSH16 RP0 ; fs.c:2194      PUSH16 RP0
.org 0x2FA0
    LDI16 RP0,0x0010 ; fs.c:2195      LDI16 RP0,16
.org 0x2FA4
    ADD16 RP0,RP3 ; fs.c:2196      ADD16 RP0,RP3
.org 0x2FA6
    LDI16 RP1,0xFFF8 ; fs.c:2197      LDI16 RP1,0xFFF8
.org 0x2FAA
    STXI16 [RP0+0],RP1 ; fs.c:2198      STXI16 [RP0+0],RP1
.org 0x2FAD
    LDI16 RP1,0x0FFF ; fs.c:2199      LDI16 RP1,0x0FFF
.org 0x2FB1
    STXI16 [RP0+2],RP1 ; fs.c:2200      STXI16 [RP0+2],RP1
.org 0x2FB4
    MOV16 RP1,RP0 ; fs.c:2201      MOV16 RP1,RP0
.org 0x2FB6
    POP16 RP0 ; fs.c:2202      POP16 RP0
.org 0x2FB8
    PUSH16 RP3 ; fs.c:2203      PUSH16 RP3
.org 0x2FBA
    LDXI16 RP2,[RP0+2] ; fs.c:2204      LDXI16 RP2,[RP0+2]
.org 0x2FBD
    LDXI16 RP3,[RP1+2] ; fs.c:2205      LDXI16 RP3,[RP1+2]
.org 0x2FC0
    CMP16 RP2,RP3 ; fs.c:2206      CMP16 RP2,RP3
.org 0x2FC2
    BLO +16 ; fs.c:2207      BLO L_195
.org 0x2FC4
    BNE +20 ; fs.c:2208      BNE L_196
.org 0x2FC6
    LDXI16 RP2,[RP0+0] ; fs.c:2209      LDXI16 RP2,[RP0+0]
.org 0x2FC9
    LDXI16 RP3,[RP1+0] ; fs.c:2210      LDXI16 RP3,[RP1+0]
.org 0x2FCC
    CMP16 RP2,RP3 ; fs.c:2211      CMP16 RP2,RP3
.org 0x2FCE
    BLO +4 ; fs.c:2212      BLO L_195
.org 0x2FD0
    BNE +8 ; fs.c:2213      BNE L_196
.org 0x2FD2
    JR +12 ; fs.c:2214      JR L_197
.org 0x2FD4
    LDI16 RP0,0x0000 ; fs.c:2216      LDI16 RP0,0
.org 0x2FD8
    JR +10 ; fs.c:2217      JR L_198
.org 0x2FDA
    LDI16 RP0,0x0001 ; fs.c:2219      LDI16 RP0,1
.org 0x2FDE
    JR +4 ; fs.c:2220      JR L_198
.org 0x2FE0
    LDI16 RP0,0x0001 ; fs.c:2222      LDI16 RP0,1
.org 0x2FE4
    POP16 RP3 ; fs.c:2224      POP16 RP3
.org 0x2FE6
    OR R0,R1 ; fs.c:2225      OR R0,R1
.org 0x2FE8
    BEQ +29 ; fs.c:2226      BEQ L_193
.org 0x2FEA
    LDI16 RP0,0x0014 ; fs.c:2228      LDI16 RP0,20
.org 0x2FEE
    ADD16 RP0,RP3 ; fs.c:2229      ADD16 RP0,RP3
.org 0x2FF0
    LDI16 RP1,0xFFFF ; fs.c:2230      LDI16 RP1,0xFFFF
.org 0x2FF4
    STXI16 [RP0+0],RP1 ; fs.c:2231      STXI16 [RP0+0],RP1
.org 0x2FF7
    LDI16 RP1,0x0FFF ; fs.c:2232      LDI16 RP1,0x0FFF
.org 0x2FFB
    STXI16 [RP0+2],RP1 ; fs.c:2233      STXI16 [RP0+2],RP1
.org 0x2FFE
    LDI16 RP1,0x0008 ; fs.c:2234      LDI16 RP1,8
.org 0x3002
    ADD16 RP1,RP3 ; fs.c:2235      ADD16 RP1,RP3
.org 0x3004
    CALL 0x4433 ; fs.c:2236      CALL __os_copy4
.org 0x3007
    LDI16 RP0,0x0008 ; fs.c:2239      LDI16 RP0,8
.org 0x300B
    ADD16 RP0,RP3 ; fs.c:2240      ADD16 RP0,RP3
.org 0x300D
    LDI16 RP1,0x000C ; fs.c:2241      LDI16 RP1,12
.org 0x3011
    ADD16 RP1,RP3 ; fs.c:2242      ADD16 RP1,RP3
.org 0x3013
    CALL 0x4433 ; fs.c:2243      CALL __os_copy4
.org 0x3016
    MOV16 RP0,RP1 ; fs.c:2244      MOV16 RP0,RP1
.org 0x3018
    LDI R4,0x00 ; fs.c:2245      LDI R4,0
.org 0x301B
    LDXI16 RP1,[RP0+0] ; fs.c:2246      LDXI16 RP1,[RP0+0]
.org 0x301E
    OR R4,R2 ; fs.c:2247      OR R4,R2
.org 0x3020
    OR R4,R3 ; fs.c:2248      OR R4,R3
.org 0x3022
    LDXI16 RP1,[RP0+2] ; fs.c:2249      LDXI16 RP1,[RP0+2]
.org 0x3025
    OR R4,R2 ; fs.c:2250      OR R4,R2
.org 0x3027
    OR R4,R3 ; fs.c:2251      OR R4,R3
.org 0x3029
    TEST R4,R4 ; fs.c:2252      TEST R4,R4
.org 0x302B
    LDI16 RP0,0x0000 ; fs.c:2253      LDI16 RP0,0
.org 0x302F
    BEQ +2 ; fs.c:2254      BEQ +2
.org 0x3031
    INC16 RP0 ; fs.c:2255      INC16 RP0
.org 0x3033
    OR R0,R1 ; fs.c:2256      OR R0,R1
.org 0x3035
    BEQ +101 ; fs.c:2257      BEQ L_203
.org 0x3037
    LDI16 RP0,0x0008 ; fs.c:2259      LDI16 RP0,8
.org 0x303B
    ADD16 RP0,RP3 ; fs.c:2260      ADD16 RP0,RP3
.org 0x303D
    LDI16 RP1,0x0010 ; fs.c:2261      LDI16 RP1,16
.org 0x3041
    ADD16 RP1,RP3 ; fs.c:2262      ADD16 RP1,RP3
.org 0x3043
    CALL 0x4433 ; fs.c:2263      CALL __os_copy4
.org 0x3046
    MOV16 RP0,RP1 ; fs.c:2264      MOV16 RP0,RP1
.org 0x3048
    PUSH16 RP0 ; fs.c:2265      PUSH16 RP0
.org 0x304A
    LDI16 RP0,0x0014 ; fs.c:2266      LDI16 RP0,20
.org 0x304E
    ADD16 RP0,RP3 ; fs.c:2267      ADD16 RP0,RP3
.org 0x3050
    LDI16 RP1,0xFFFF ; fs.c:2268      LDI16 RP1,0xFFFF
.org 0x3054
    STXI16 [RP0+0],RP1 ; fs.c:2269      STXI16 [RP0+0],RP1
.org 0x3057
    LDI16 RP1,0x0FFF ; fs.c:2270      LDI16 RP1,0x0FFF
.org 0x305B
    STXI16 [RP0+2],RP1 ; fs.c:2271      STXI16 [RP0+2],RP1
.org 0x305E
    MOV16 RP1,RP0 ; fs.c:2272      MOV16 RP1,RP0
.org 0x3060
    POP16 RP0 ; fs.c:2273      POP16 RP0
.org 0x3062
    PUSH16 RP3 ; fs.c:2274      PUSH16 RP3
.org 0x3064
    LDXI16 RP2,[RP0+2] ; fs.c:2275      LDXI16 RP2,[RP0+2]
.org 0x3067
    LDXI16 RP3,[RP1+2] ; fs.c:2276      LDXI16 RP3,[RP1+2]
.org 0x306A
    CMP16 RP2,RP3 ; fs.c:2277      CMP16 RP2,RP3
.org 0x306C
    BLO +16 ; fs.c:2278      BLO L_205
.org 0x306E
    BNE +20 ; fs.c:2279      BNE L_206
.org 0x3070
    LDXI16 RP2,[RP0+0] ; fs.c:2280      LDXI16 RP2,[RP0+0]
.org 0x3073
    LDXI16 RP3,[RP1+0] ; fs.c:2281      LDXI16 RP3,[RP1+0]
.org 0x3076
    CMP16 RP2,RP3 ; fs.c:2282      CMP16 RP2,RP3
.org 0x3078
    BLO +4 ; fs.c:2283      BLO L_205
.org 0x307A
    BNE +8 ; fs.c:2284      BNE L_206
.org 0x307C
    JR +12 ; fs.c:2285      JR L_207
.org 0x307E
    LDI16 RP0,0x0001 ; fs.c:2287      LDI16 RP0,1
.org 0x3082
    JR +10 ; fs.c:2288      JR L_208
.org 0x3084
    LDI16 RP0,0x0001 ; fs.c:2290      LDI16 RP0,1
.org 0x3088
    JR +4 ; fs.c:2291      JR L_208
.org 0x308A
    LDI16 RP0,0x0000 ; fs.c:2293      LDI16 RP0,0
.org 0x308E
    POP16 RP3 ; fs.c:2295      POP16 RP3
.org 0x3090
    OR R0,R1 ; fs.c:2296      OR R0,R1
.org 0x3092
    LDI16 RP0,0x0000 ; fs.c:2297      LDI16 RP0,0
.org 0x3096
    BEQ +2 ; fs.c:2298      BEQ +2
.org 0x3098
    INC16 RP0 ; fs.c:2299      INC16 RP0
.org 0x309A
    JR +4 ; fs.c:2300      JR L_204
.org 0x309C
    LDI16 RP0,0x0000 ; fs.c:2302      LDI16 RP0,0
.org 0x30A0
    OR R0,R1 ; fs.c:2304      OR R0,R1
.org 0x30A2
    BNE +3 ; fs.c:2305      BNE +3
.org 0x30A4
    JMP 0x3143 ; fs.c:2306      JMP L_201
.org 0x30A7
    LDI16 RP0,0x0008 ; fs.c:2307      LDI16 RP0,8
.org 0x30AB
    ADD16 RP0,RP3 ; fs.c:2308      ADD16 RP0,RP3
.org 0x30AD
    LDI16 RP1,0x0018 ; fs.c:2309      LDI16 RP1,24
.org 0x30B1
    ADD16 RP1,RP3 ; fs.c:2310      ADD16 RP1,RP3
.org 0x30B3
    CALL 0x4433 ; fs.c:2311      CALL __os_copy4
.org 0x30B6
    MOV16 RP0,RP1 ; fs.c:2312      MOV16 RP0,RP1
.org 0x30B8
    LDXI16 RP1,[RP0+0] ; fs.c:2313      LDXI16 RP1,[RP0+0]
.org 0x30BB
    PUSH16 RP1 ; fs.c:2314      PUSH16 RP1
.org 0x30BD
    LDXI16 RP1,[RP0+2] ; fs.c:2315      LDXI16 RP1,[RP0+2]
.org 0x30C0
    PUSH16 RP1 ; fs.c:2316      PUSH16 RP1
.org 0x30C2
    CALL 0x2BF6 ; fs.c:2317      CALL c_6C6567616C
.org 0x30C5
    ADJSP +4 ; fs.c:2318      ADJSP +4
.org 0x30C7
    OR R0,R1 ; fs.c:2319      OR R0,R1
.org 0x30C9
    LDI16 RP0,0x0000 ; fs.c:2320      LDI16 RP0,0
.org 0x30CD
    BNE +2 ; fs.c:2321      BNE +2
.org 0x30CF
    INC16 RP0 ; fs.c:2322      INC16 RP0
.org 0x30D1
    OR R0,R1 ; fs.c:2323      OR R0,R1
.org 0x30D3
    BNE +94 ; fs.c:2324      BNE L_209
.org 0x30D5
    LDI16 RP0,0x0008 ; fs.c:2326      LDI16 RP0,8
.org 0x30D9
    ADD16 RP0,RP3 ; fs.c:2327      ADD16 RP0,RP3
.org 0x30DB
    LDI16 RP1,0x001C ; fs.c:2328      LDI16 RP1,28
.org 0x30DF
    ADD16 RP1,RP3 ; fs.c:2329      ADD16 RP1,RP3
.org 0x30E1
    CALL 0x4433 ; fs.c:2330      CALL __os_copy4
.org 0x30E4
    MOV16 RP0,RP1 ; fs.c:2331      MOV16 RP0,RP1
.org 0x30E6
    PUSH16 RP0 ; fs.c:2332      PUSH16 RP0
.org 0x30E8
    MOV16 RP0,RP3 ; fs.c:2333      MOV16 RP0,RP3
.org 0x30EA
    LDI16 RP1,0x0020 ; fs.c:2334      LDI16 RP1,32
.org 0x30EE
    ADD16 RP1,RP3 ; fs.c:2335      ADD16 RP1,RP3
.org 0x30F0
    CALL 0x4433 ; fs.c:2336      CALL __os_copy4
.org 0x30F3
    MOV16 RP0,RP1 ; fs.c:2337      MOV16 RP0,RP1
.org 0x30F5
    MOV16 RP1,RP0 ; fs.c:2338      MOV16 RP1,RP0
.org 0x30F7
    POP16 RP0 ; fs.c:2339      POP16 RP0
.org 0x30F9
    PUSH16 RP3 ; fs.c:2340      PUSH16 RP3
.org 0x30FB
    LDXI16 RP2,[RP0+2] ; fs.c:2341      LDXI16 RP2,[RP0+2]
.org 0x30FE
    LDXI16 RP3,[RP1+2] ; fs.c:2342      LDXI16 RP3,[RP1+2]
.org 0x3101
    CMP16 RP2,RP3 ; fs.c:2343      CMP16 RP2,RP3
.org 0x3103
    BLO +16 ; fs.c:2344      BLO L_211
.org 0x3105
    BNE +20 ; fs.c:2345      BNE L_212
.org 0x3107
    LDXI16 RP2,[RP0+0] ; fs.c:2346      LDXI16 RP2,[RP0+0]
.org 0x310A
    LDXI16 RP3,[RP1+0] ; fs.c:2347      LDXI16 RP3,[RP1+0]
.org 0x310D
    CMP16 RP2,RP3 ; fs.c:2348      CMP16 RP2,RP3
.org 0x310F
    BLO +4 ; fs.c:2349      BLO L_211
.org 0x3111
    BNE +8 ; fs.c:2350      BNE L_212
.org 0x3113
    JR +12 ; fs.c:2351      JR L_213
.org 0x3115
    LDI16 RP0,0x0000 ; fs.c:2353      LDI16 RP0,0
.org 0x3119
    JR +10 ; fs.c:2354      JR L_214
.org 0x311B
    LDI16 RP0,0x0000 ; fs.c:2356      LDI16 RP0,0
.org 0x311F
    JR +4 ; fs.c:2357      JR L_214
.org 0x3121
    LDI16 RP0,0x0001 ; fs.c:2359      LDI16 RP0,1
.org 0x3125
    POP16 RP3 ; fs.c:2361      POP16 RP3
.org 0x3127
    OR R0,R1 ; fs.c:2362      OR R0,R1
.org 0x3129
    LDI16 RP0,0x0000 ; fs.c:2363      LDI16 RP0,0
.org 0x312D
    BEQ +2 ; fs.c:2364      BEQ +2
.org 0x312F
    INC16 RP0 ; fs.c:2365      INC16 RP0
.org 0x3131
    JR +4 ; fs.c:2366      JR L_210
.org 0x3133
    LDI16 RP0,0x0001 ; fs.c:2368      LDI16 RP0,1
.org 0x3137
    OR R0,R1 ; fs.c:2370      OR R0,R1
.org 0x3139
    LDI16 RP0,0x0000 ; fs.c:2371      LDI16 RP0,0
.org 0x313D
    BEQ +2 ; fs.c:2372      BEQ +2
.org 0x313F
    INC16 RP0 ; fs.c:2373      INC16 RP0
.org 0x3141
    JR +4 ; fs.c:2374      JR L_202
.org 0x3143
    LDI16 RP0,0x0000 ; fs.c:2376      LDI16 RP0,0
.org 0x3147
    OR R0,R1 ; fs.c:2378      OR R0,R1
.org 0x3149
    BEQ +6 ; fs.c:2379      BEQ L_199
.org 0x314B
    LDI16 RP0,0x7202 ; fs.c:2381      LDI16 RP0,0x7202
.org 0x314F
    JR +37 ; fs.c:2382      JR L_186
.org 0x3151
    LDXI16 RP0,[RP3+4] ; fs.c:2385      LDXI16 RP0,[RP3+4]
.org 0x3154
    PUSH16 RP0 ; fs.c:2386      PUSH16 RP0
.org 0x3156
    LDI16 RP0,0x0008 ; fs.c:2387      LDI16 RP0,8
.org 0x315A
    ADD16 RP0,RP3 ; fs.c:2388      ADD16 RP0,RP3
.org 0x315C
    LDI16 RP1,0x000C ; fs.c:2389      LDI16 RP1,12
.org 0x3160
    ADD16 RP1,RP3 ; fs.c:2390      ADD16 RP1,RP3
.org 0x3162
    CALL 0x4433 ; fs.c:2391      CALL __os_copy4
.org 0x3165
    MOV16 RP0,RP1 ; fs.c:2392      MOV16 RP0,RP1
.org 0x3167
    POP16 RP1 ; fs.c:2393      POP16 RP1
.org 0x3169
    CALL 0x4433 ; fs.c:2394      CALL __os_copy4
.org 0x316C
    LDI16 RP0,0x0000 ; fs.c:2395      LDI16 RP0,0x0000
.org 0x3170
    JR +4 ; fs.c:2396      JR L_186
.org 0x3172
    LDI16 RP0,0x0000 ; fs.c:2398      LDI16 RP0,0
.org 0x3176
    LDI16 RP1,0x0024 ; fs.c:2400      LDI16 RP1,36
.org 0x317A
    ADD16 RP3,RP1 ; fs.c:2401      ADD16 RP3,RP1
.org 0x317C
    RET ; fs.c:2402      RET
.org 0x317D
    LDI16 RP1,0x0026 ; fs.c:2406      LDI16 RP1,38
.org 0x3181
    SUB16 RP3,RP1 ; fs.c:2407      SUB16 RP3,RP1
.org 0x3183
    LDI16 RP1,0xA000 ; fs.c:2408      LDI16 RP1,0xA000
.org 0x3187
    CMP16 RP3,RP1 ; fs.c:2409      CMP16 RP3,RP1
.org 0x3189
    BHS +3 ; fs.c:2410      BHS +3
.org 0x318B
    JMP 0x4430 ; fs.c:2411      JMP __frame_fault
.org 0x318E
    LDS16 RP0,[SP+12] ; fs.c:2412      LDS16 RP0,[SP+12]
.org 0x3191
    STXI16 [RP3+0],RP0 ; fs.c:2413      STXI16 [RP3+0],RP0
.org 0x3194
    LDS16 RP0,[SP+10] ; fs.c:2414      LDS16 RP0,[SP+10]
.org 0x3197
    STXI16 [RP3+2],RP0 ; fs.c:2415      STXI16 [RP3+2],RP0
.org 0x319A
    LDS16 RP0,[SP+8] ; fs.c:2416      LDS16 RP0,[SP+8]
.org 0x319D
    STXI16 [RP3+4],RP0 ; fs.c:2417      STXI16 [RP3+4],RP0
.org 0x31A0
    LDS16 RP0,[SP+6] ; fs.c:2418      LDS16 RP0,[SP+6]
.org 0x31A3
    STXI16 [RP3+6],RP0 ; fs.c:2419      STXI16 [RP3+6],RP0
.org 0x31A6
    LDS16 RP0,[SP+4] ; fs.c:2420      LDS16 RP0,[SP+4]
.org 0x31A9
    STXI16 [RP3+8],RP0 ; fs.c:2421      STXI16 [RP3+8],RP0
.org 0x31AC
    LDS16 RP0,[SP+2] ; fs.c:2422      LDS16 RP0,[SP+2]
.org 0x31AF
    STXI16 [RP3+10],RP0 ; fs.c:2423      STXI16 [RP3+10],RP0
.org 0x31B2
    LD R0,[0x8410] ; fs.c:2432      LD R0,[c_77726974655F6C6F636B6564]
.org 0x31B6
    LDI R1,0x00 ; fs.c:2433      LDI R1,0
.org 0x31B9
    OR R0,R1 ; fs.c:2434      OR R0,R1
.org 0x31BB
    BEQ +7 ; fs.c:2435      BEQ L_224
.org 0x31BD
    LDI16 RP0,0x7206 ; fs.c:2437      LDI16 RP0,0x7206
.org 0x31C1
    JMP 0x347A ; fs.c:2438      JMP L_215
.org 0x31C4
    MOV16 RP0,RP3 ; fs.c:2441      MOV16 RP0,RP3
.org 0x31C6
    LDI16 RP1,0x001E ; fs.c:2442      LDI16 RP1,30
.org 0x31CA
    ADD16 RP1,RP3 ; fs.c:2443      ADD16 RP1,RP3
.org 0x31CC
    CALL 0x4433 ; fs.c:2444      CALL __os_copy4
.org 0x31CF
    MOV16 RP0,RP1 ; fs.c:2445      MOV16 RP0,RP1
.org 0x31D1
    LDXI16 RP1,[RP0+0] ; fs.c:2446      LDXI16 RP1,[RP0+0]
.org 0x31D4
    PUSH16 RP1 ; fs.c:2447      PUSH16 RP1
.org 0x31D6
    LDXI16 RP1,[RP0+2] ; fs.c:2448      LDXI16 RP1,[RP0+2]
.org 0x31D9
    PUSH16 RP1 ; fs.c:2449      PUSH16 RP1
.org 0x31DB
    LDI16 RP0,0x000C ; fs.c:2450      LDI16 RP0,12
.org 0x31DF
    ADD16 RP0,RP3 ; fs.c:2451      ADD16 RP0,RP3
.org 0x31E1
    PUSH16 RP0 ; fs.c:2452      PUSH16 RP0
.org 0x31E3
    CALL 0x2F36 ; fs.c:2453      CALL c_6661745F676574
.org 0x31E6
    ADJSP +6 ; fs.c:2454      ADJSP +6
.org 0x31E8
    STXI16 [RP3+26],RP0 ; fs.c:2455      STXI16 [RP3+26],RP0
.org 0x31EB
    LDXI16 RP0,[RP3+26] ; fs.c:2456      LDXI16 RP0,[RP3+26]
.org 0x31EE
    OR R0,R1 ; fs.c:2457      OR R0,R1
.org 0x31F0
    BEQ +6 ; fs.c:2458      BEQ L_226
.org 0x31F2
    LDXI16 RP0,[RP3+26] ; fs.c:2460      LDXI16 RP0,[RP3+26]
.org 0x31F5
    JMP 0x347A ; fs.c:2461      JMP L_215
.org 0x31F8
    LDI16 RP0,0x000C ; fs.c:2464      LDI16 RP0,12
.org 0x31FC
    ADD16 RP0,RP3 ; fs.c:2465      ADD16 RP0,RP3
.org 0x31FE
    LDI16 RP1,0x001E ; fs.c:2466      LDI16 RP1,30
.org 0x3202
    ADD16 RP1,RP3 ; fs.c:2467      ADD16 RP1,RP3
.org 0x3204
    CALL 0x4433 ; fs.c:2468      CALL __os_copy4
.org 0x3207
    MOV16 RP0,RP1 ; fs.c:2469      MOV16 RP0,RP1
.org 0x3209
    PUSH16 RP0 ; fs.c:2470      PUSH16 RP0
.org 0x320B
    LDI16 RP0,0x0004 ; fs.c:2471      LDI16 RP0,4
.org 0x320F
    ADD16 RP0,RP3 ; fs.c:2472      ADD16 RP0,RP3
.org 0x3211
    LDI16 RP1,0x0022 ; fs.c:2473      LDI16 RP1,34
.org 0x3215
    ADD16 RP1,RP3 ; fs.c:2474      ADD16 RP1,RP3
.org 0x3217
    CALL 0x4433 ; fs.c:2475      CALL __os_copy4
.org 0x321A
    MOV16 RP0,RP1 ; fs.c:2476      MOV16 RP0,RP1
.org 0x321C
    MOV16 RP1,RP0 ; fs.c:2477      MOV16 RP1,RP0
.org 0x321E
    POP16 RP0 ; fs.c:2478      POP16 RP0
.org 0x3220
    PUSH16 RP3 ; fs.c:2479      PUSH16 RP3
.org 0x3222
    LDXI16 RP2,[RP0+2] ; fs.c:2480      LDXI16 RP2,[RP0+2]
.org 0x3225
    LDXI16 RP3,[RP1+2] ; fs.c:2481      LDXI16 RP3,[RP1+2]
.org 0x3228
    CMP16 RP2,RP3 ; fs.c:2482      CMP16 RP2,RP3
.org 0x322A
    BLO +16 ; fs.c:2483      BLO L_230
.org 0x322C
    BNE +20 ; fs.c:2484      BNE L_231
.org 0x322E
    LDXI16 RP2,[RP0+0] ; fs.c:2485      LDXI16 RP2,[RP0+0]
.org 0x3231
    LDXI16 RP3,[RP1+0] ; fs.c:2486      LDXI16 RP3,[RP1+0]
.org 0x3234
    CMP16 RP2,RP3 ; fs.c:2487      CMP16 RP2,RP3
.org 0x3236
    BLO +4 ; fs.c:2488      BLO L_230
.org 0x3238
    BNE +8 ; fs.c:2489      BNE L_231
.org 0x323A
    JR +12 ; fs.c:2490      JR L_232
.org 0x323C
    LDI16 RP0,0x0001 ; fs.c:2492      LDI16 RP0,1
.org 0x3240
    JR +10 ; fs.c:2493      JR L_233
.org 0x3242
    LDI16 RP0,0x0001 ; fs.c:2495      LDI16 RP0,1
.org 0x3246
    JR +4 ; fs.c:2496      JR L_233
.org 0x3248
    LDI16 RP0,0x0000 ; fs.c:2498      LDI16 RP0,0
.org 0x324C
    POP16 RP3 ; fs.c:2500      POP16 RP3
.org 0x324E
    OR R0,R1 ; fs.c:2501      OR R0,R1
.org 0x3250
    BEQ +7 ; fs.c:2502      BEQ L_228
.org 0x3252
    LDI16 RP0,0x7202 ; fs.c:2504      LDI16 RP0,0x7202
.org 0x3256
    JMP 0x347A ; fs.c:2505      JMP L_215
.org 0x3259
    LDI16 RP0,0x0000 ; fs.c:2508      LDI16 RP0,0x0000
.org 0x325D
    LDI R1,0x00 ; fs.c:2509      LDI R1,0
.org 0x3260
    ST [0x8831],R0 ; fs.c:2510      ST [g_cache_valid_2081+0],R0
.org 0x3264
    LDI16 RP0,0x8419 ; fs.c:2511      LDI16 RP0,c_6661745F7374617274
.org 0x3268
    LDI16 RP1,0x001E ; fs.c:2512      LDI16 RP1,30
.org 0x326C
    ADD16 RP1,RP3 ; fs.c:2513      ADD16 RP1,RP3
.org 0x326E
    CALL 0x4433 ; fs.c:2514      CALL __os_copy4
.org 0x3271
    MOV16 RP0,RP1 ; fs.c:2515      MOV16 RP0,RP1
.org 0x3273
    PUSH16 RP0 ; fs.c:2516      PUSH16 RP0
.org 0x3275
    MOV16 RP0,RP3 ; fs.c:2517      MOV16 RP0,RP3
.org 0x3277
    LDI16 RP1,0x0022 ; fs.c:2518      LDI16 RP1,34
.org 0x327B
    ADD16 RP1,RP3 ; fs.c:2519      ADD16 RP1,RP3
.org 0x327D
    CALL 0x4433 ; fs.c:2520      CALL __os_copy4
.org 0x3280
    MOV16 RP0,RP1 ; fs.c:2521      MOV16 RP0,RP1
.org 0x3282
    LDI R2,0x07 ; fs.c:2522      LDI R2,7
.org 0x3285
    ANDI R2,0x1F ; fs.c:2523      ANDI R2,31
.org 0x3288
    BEQ +36 ; fs.c:2524      BEQ L_235
.org 0x328A
    LDXI R4,[RP0+3] ; fs.c:2526      LDXI R4,[RP0+3]
.org 0x328D
    SHR R4 ; fs.c:2527      SHR R4
.org 0x328F
    STXI [RP0+3],R4 ; fs.c:2528      STXI [RP0+3],R4
.org 0x3292
    LDXI R4,[RP0+2] ; fs.c:2529      LDXI R4,[RP0+2]
.org 0x3295
    RCR R4 ; fs.c:2530      RCR R4
.org 0x3297
    STXI [RP0+2],R4 ; fs.c:2531      STXI [RP0+2],R4
.org 0x329A
    LDXI R4,[RP0+1] ; fs.c:2532      LDXI R4,[RP0+1]
.org 0x329D
    RCR R4 ; fs.c:2533      RCR R4
.org 0x329F
    STXI [RP0+1],R4 ; fs.c:2534      STXI [RP0+1],R4
.org 0x32A2
    LDXI R4,[RP0+0] ; fs.c:2535      LDXI R4,[RP0+0]
.org 0x32A5
    RCR R4 ; fs.c:2536      RCR R4
.org 0x32A7
    STXI [RP0+0],R4 ; fs.c:2537      STXI [RP0+0],R4
.org 0x32AA
    DEC R2 ; fs.c:2538      DEC R2
.org 0x32AC
    BNE -36 ; fs.c:2539      BNE L_234
.org 0x32AE
    MOV16 RP1,RP0 ; fs.c:2541      MOV16 RP1,RP0
.org 0x32B0
    POP16 RP0 ; fs.c:2542      POP16 RP0
.org 0x32B2
    PUSH16 RP3 ; fs.c:2543      PUSH16 RP3
.org 0x32B4
    LDXI16 RP2,[RP0+0] ; fs.c:2544      LDXI16 RP2,[RP0+0]
.org 0x32B7
    LDXI16 RP3,[RP1+0] ; fs.c:2545      LDXI16 RP3,[RP1+0]
.org 0x32BA
    ADD16 RP2,RP3 ; fs.c:2546      ADD16 RP2,RP3
.org 0x32BC
    STXI16 [RP0+0],RP2 ; fs.c:2547      STXI16 [RP0+0],RP2
.org 0x32BF
    LDXI16 RP2,[RP0+2] ; fs.c:2548      LDXI16 RP2,[RP0+2]
.org 0x32C2
    LDXI16 RP3,[RP1+2] ; fs.c:2549      LDXI16 RP3,[RP1+2]
.org 0x32C5
    ADC16 RP2,RP3 ; fs.c:2550      ADC16 RP2,RP3
.org 0x32C7
    STXI16 [RP0+2],RP2 ; fs.c:2551      STXI16 [RP0+2],RP2
.org 0x32CA
    POP16 RP3 ; fs.c:2552      POP16 RP3
.org 0x32CC
    LDI16 RP1,0x0010 ; fs.c:2553      LDI16 RP1,16
.org 0x32D0
    ADD16 RP1,RP3 ; fs.c:2554      ADD16 RP1,RP3
.org 0x32D2
    CALL 0x4433 ; fs.c:2555      CALL __os_copy4
.org 0x32D5
    MOV16 RP0,RP3 ; fs.c:2556      MOV16 RP0,RP3
.org 0x32D7
    LDI16 RP1,0x001E ; fs.c:2557      LDI16 RP1,30
.org 0x32DB
    ADD16 RP1,RP3 ; fs.c:2558      ADD16 RP1,RP3
.org 0x32DD
    CALL 0x4433 ; fs.c:2559      CALL __os_copy4
.org 0x32E0
    MOV16 RP0,RP1 ; fs.c:2560      MOV16 RP0,RP1
.org 0x32E2
    LDX16 RP0,[RP0] ; fs.c:2561      LDX16 RP0,[RP0]
.org 0x32E4
    ANDI R0,0x7F ; fs.c:2562      ANDI R0,127
.org 0x32E7
    LDI R1,0x00 ; fs.c:2563      LDI R1,0
.org 0x32EA
    SHL R0 ; fs.c:2564      SHL R0
.org 0x32EC
    RCL R1 ; fs.c:2565      RCL R1
.org 0x32EE
    SHL R0 ; fs.c:2566      SHL R0
.org 0x32F0
    RCL R1 ; fs.c:2567      RCL R1
.org 0x32F2
    STXI16 [RP3+24],RP0 ; fs.c:2568      STXI16 [RP3+24],RP0
.org 0x32F5
    LDI16 RP0,0x0000 ; fs.c:2570      LDI16 RP0,0x0000
.org 0x32F9
    STXI16 [RP3+28],RP0 ; fs.c:2571      STXI16 [RP3+28],RP0
.org 0x32FC
    LDXI16 RP0,[RP3+28] ; fs.c:2573      LDXI16 RP0,[RP3+28]
.org 0x32FF
    LDI16 RP1,0x0002 ; fs.c:2574      LDI16 RP1,0x0002
.org 0x3303
    CMP16 RP0,RP1 ; fs.c:2575      CMP16 RP0,RP1
.org 0x3305
    BLO +3 ; fs.c:2576      BLO +3
.org 0x3307
    JMP 0x3470 ; fs.c:2577      JMP L_239
.org 0x330A
    LDI16 RP0,0x0010 ; fs.c:2579      LDI16 RP0,16
.org 0x330E
    ADD16 RP0,RP3 ; fs.c:2580      ADD16 RP0,RP3
.org 0x3310
    LDI16 RP1,0x001E ; fs.c:2581      LDI16 RP1,30
.org 0x3314
    ADD16 RP1,RP3 ; fs.c:2582      ADD16 RP1,RP3
.org 0x3316
    CALL 0x4433 ; fs.c:2583      CALL __os_copy4
.org 0x3319
    MOV16 RP0,RP1 ; fs.c:2584      MOV16 RP0,RP1
.org 0x331B
    LDXI16 RP1,[RP0+0] ; fs.c:2585      LDXI16 RP1,[RP0+0]
.org 0x331E
    PUSH16 RP1 ; fs.c:2586      PUSH16 RP1
.org 0x3320
    LDXI16 RP1,[RP0+2] ; fs.c:2587      LDXI16 RP1,[RP0+2]
.org 0x3323
    PUSH16 RP1 ; fs.c:2588      PUSH16 RP1
.org 0x3325
    LDI16 RP0,0x8010 ; fs.c:2589      LDI16 RP0,c_736563746F72
.org 0x3329
    PUSH16 RP0 ; fs.c:2590      PUSH16 RP0
.org 0x332B
    CALL 0x2CE5 ; fs.c:2591      CALL c_726561645F736563746F72
.org 0x332E
    ADJSP +6 ; fs.c:2592      ADJSP +6
.org 0x3330
    STXI16 [RP3+26],RP0 ; fs.c:2593      STXI16 [RP3+26],RP0
.org 0x3333
    LDXI16 RP0,[RP3+26] ; fs.c:2594      LDXI16 RP0,[RP3+26]
.org 0x3336
    OR R0,R1 ; fs.c:2595      OR R0,R1
.org 0x3338
    BEQ +17 ; fs.c:2596      BEQ L_241
.org 0x333A
    LDI16 RP0,0x0001 ; fs.c:2598      LDI16 RP0,0x0001
.org 0x333E
    LDI R1,0x00 ; fs.c:2599      LDI R1,0
.org 0x3341
    ST [0x8410],R0 ; fs.c:2600      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x3345
    LDXI16 RP0,[RP3+26] ; fs.c:2601      LDXI16 RP0,[RP3+26]
.org 0x3348
    JMP 0x347A ; fs.c:2602      JMP L_215
.org 0x334B
    LDI16 RP0,0x001E ; fs.c:2606      LDI16 RP0,30
.org 0x334F
    ADD16 RP0,RP3 ; fs.c:2607      ADD16 RP0,RP3
.org 0x3351
    PUSH16 RP0 ; fs.c:2608      PUSH16 RP0
.org 0x3353
    LDI16 RP0,0x8010 ; fs.c:2609      LDI16 RP0,c_736563746F72
.org 0x3357
    LDXI16 RP1,[RP3+24] ; fs.c:2610      LDXI16 RP1,[RP3+24]
.org 0x335A
    ADD16 RP0,RP1 ; fs.c:2611      ADD16 RP0,RP1
.org 0x335C
    PUSH16 RP0 ; fs.c:2612      PUSH16 RP0
.org 0x335E
    CALL 0x27DF ; fs.c:2613      CALL c_6765743332
.org 0x3361
    ADJSP +4 ; fs.c:2614      ADJSP +4
.org 0x3363
    LDI16 RP0,0x001E ; fs.c:2615      LDI16 RP0,30
.org 0x3367
    ADD16 RP0,RP3 ; fs.c:2616      ADD16 RP0,RP3
.org 0x3369
    LDI R4,0x00 ; fs.c:2617      LDI R4,0
.org 0x336C
    STXI [RP0+0],R4 ; fs.c:2618      STXI [RP0+0],R4
.org 0x336F
    LDI R4,0x00 ; fs.c:2619      LDI R4,0
.org 0x3372
    STXI [RP0+1],R4 ; fs.c:2620      STXI [RP0+1],R4
.org 0x3375
    LDI R4,0x00 ; fs.c:2621      LDI R4,0
.org 0x3378
    STXI [RP0+2],R4 ; fs.c:2622      STXI [RP0+2],R4
.org 0x337B
    LDXI R4,[RP0+3] ; fs.c:2623      LDXI R4,[RP0+3]
.org 0x337E
    ANDI R4,0xF0 ; fs.c:2624      ANDI R4,240
.org 0x3381
    STXI [RP0+3],R4 ; fs.c:2625      STXI [RP0+3],R4
.org 0x3384
    LDI16 RP1,0x0014 ; fs.c:2626      LDI16 RP1,20
.org 0x3388
    ADD16 RP1,RP3 ; fs.c:2627      ADD16 RP1,RP3
.org 0x338A
    CALL 0x4433 ; fs.c:2628      CALL __os_copy4
.org 0x338D
    LDI16 RP0,0x8010 ; fs.c:2629      LDI16 RP0,c_736563746F72
.org 0x3391
    LDXI16 RP1,[RP3+24] ; fs.c:2630      LDXI16 RP1,[RP3+24]
.org 0x3394
    ADD16 RP0,RP1 ; fs.c:2631      ADD16 RP0,RP1
.org 0x3396
    PUSH16 RP0 ; fs.c:2632      PUSH16 RP0
.org 0x3398
    LDI16 RP0,0x0014 ; fs.c:2633      LDI16 RP0,20
.org 0x339C
    ADD16 RP0,RP3 ; fs.c:2634      ADD16 RP0,RP3
.org 0x339E
    LDI16 RP1,0x001E ; fs.c:2635      LDI16 RP1,30
.org 0x33A2
    ADD16 RP1,RP3 ; fs.c:2636      ADD16 RP1,RP3
.org 0x33A4
    CALL 0x4433 ; fs.c:2637      CALL __os_copy4
.org 0x33A7
    MOV16 RP0,RP1 ; fs.c:2638      MOV16 RP0,RP1
.org 0x33A9
    PUSH16 RP0 ; fs.c:2639      PUSH16 RP0
.org 0x33AB
    LDI16 RP0,0x0008 ; fs.c:2640      LDI16 RP0,8
.org 0x33AF
    ADD16 RP0,RP3 ; fs.c:2641      ADD16 RP0,RP3
.org 0x33B1
    LDI16 RP1,0x0022 ; fs.c:2642      LDI16 RP1,34
.org 0x33B5
    ADD16 RP1,RP3 ; fs.c:2643      ADD16 RP1,RP3
.org 0x33B7
    CALL 0x4433 ; fs.c:2644      CALL __os_copy4
.org 0x33BA
    MOV16 RP0,RP1 ; fs.c:2645      MOV16 RP0,RP1
.org 0x33BC
    MOV16 RP1,RP0 ; fs.c:2646      MOV16 RP1,RP0
.org 0x33BE
    POP16 RP0 ; fs.c:2647      POP16 RP0
.org 0x33C0
    PUSH16 RP3 ; fs.c:2648      PUSH16 RP3
.org 0x33C2
    LDXI16 RP2,[RP0+0] ; fs.c:2649      LDXI16 RP2,[RP0+0]
.org 0x33C5
    LDXI16 RP3,[RP1+0] ; fs.c:2650      LDXI16 RP3,[RP1+0]
.org 0x33C8
    OR R4,R6 ; fs.c:2651      OR R4,R6
.org 0x33CA
    OR R5,R7 ; fs.c:2652      OR R5,R7
.org 0x33CC
    STXI16 [RP0+0],RP2 ; fs.c:2653      STXI16 [RP0+0],RP2
.org 0x33CF
    LDXI16 RP2,[RP0+2] ; fs.c:2654      LDXI16 RP2,[RP0+2]
.org 0x33D2
    LDXI16 RP3,[RP1+2] ; fs.c:2655      LDXI16 RP3,[RP1+2]
.org 0x33D5
    OR R4,R6 ; fs.c:2656      OR R4,R6
.org 0x33D7
    OR R5,R7 ; fs.c:2657      OR R5,R7
.org 0x33D9
    STXI16 [RP0+2],RP2 ; fs.c:2658      STXI16 [RP0+2],RP2
.org 0x33DC
    POP16 RP3 ; fs.c:2659      POP16 RP3
.org 0x33DE
    LDXI16 RP1,[RP0+0] ; fs.c:2660      LDXI16 RP1,[RP0+0]
.org 0x33E1
    PUSH16 RP1 ; fs.c:2661      PUSH16 RP1
.org 0x33E3
    LDXI16 RP1,[RP0+2] ; fs.c:2662      LDXI16 RP1,[RP0+2]
.org 0x33E6
    PUSH16 RP1 ; fs.c:2663      PUSH16 RP1
.org 0x33E8
    CALL 0x2A05 ; fs.c:2664      CALL c_7075743332
.org 0x33EB
    ADJSP +6 ; fs.c:2665      ADJSP +6
.org 0x33ED
    LDI16 RP0,0x0010 ; fs.c:2667      LDI16 RP0,16
.org 0x33F1
    ADD16 RP0,RP3 ; fs.c:2668      ADD16 RP0,RP3
.org 0x33F3
    LDI16 RP1,0x001E ; fs.c:2669      LDI16 RP1,30
.org 0x33F7
    ADD16 RP1,RP3 ; fs.c:2670      ADD16 RP1,RP3
.org 0x33F9
    CALL 0x4433 ; fs.c:2671      CALL __os_copy4
.org 0x33FC
    MOV16 RP0,RP1 ; fs.c:2672      MOV16 RP0,RP1
.org 0x33FE
    LDXI16 RP1,[RP0+0] ; fs.c:2673      LDXI16 RP1,[RP0+0]
.org 0x3401
    PUSH16 RP1 ; fs.c:2674      PUSH16 RP1
.org 0x3403
    LDXI16 RP1,[RP0+2] ; fs.c:2675      LDXI16 RP1,[RP0+2]
.org 0x3406
    PUSH16 RP1 ; fs.c:2676      PUSH16 RP1
.org 0x3408
    CALL 0x2D56 ; fs.c:2677      CALL c_77726974655F736563746F72
.org 0x340B
    ADJSP +4 ; fs.c:2678      ADJSP +4
.org 0x340D
    STXI16 [RP3+26],RP0 ; fs.c:2679      STXI16 [RP3+26],RP0
.org 0x3410
    LDXI16 RP0,[RP3+26] ; fs.c:2680      LDXI16 RP0,[RP3+26]
.org 0x3413
    OR R0,R1 ; fs.c:2681      OR R0,R1
.org 0x3415
    BEQ +5 ; fs.c:2682      BEQ L_244
.org 0x3417
    LDXI16 RP0,[RP3+26] ; fs.c:2684      LDXI16 RP0,[RP3+26]
.org 0x341A
    JR +94 ; fs.c:2685      JR L_215
.org 0x341C
    LDI16 RP0,0x0010 ; fs.c:2687      LDI16 RP0,16
.org 0x3420
    ADD16 RP0,RP3 ; fs.c:2688      ADD16 RP0,RP3
.org 0x3422
    LDI16 RP1,0x001E ; fs.c:2689      LDI16 RP1,30
.org 0x3426
    ADD16 RP1,RP3 ; fs.c:2690      ADD16 RP1,RP3
.org 0x3428
    CALL 0x4433 ; fs.c:2691      CALL __os_copy4
.org 0x342B
    MOV16 RP0,RP1 ; fs.c:2692      MOV16 RP0,RP1
.org 0x342D
    PUSH16 RP0 ; fs.c:2693      PUSH16 RP0
.org 0x342F
    LDI16 RP0,0x841D ; fs.c:2694      LDI16 RP0,c_6661745F73697A65
.org 0x3433
    LDI16 RP1,0x0022 ; fs.c:2695      LDI16 RP1,34
.org 0x3437
    ADD16 RP1,RP3 ; fs.c:2696      ADD16 RP1,RP3
.org 0x3439
    CALL 0x4433 ; fs.c:2697      CALL __os_copy4
.org 0x343C
    MOV16 RP0,RP1 ; fs.c:2698      MOV16 RP0,RP1
.org 0x343E
    MOV16 RP1,RP0 ; fs.c:2699      MOV16 RP1,RP0
.org 0x3440
    POP16 RP0 ; fs.c:2700      POP16 RP0
.org 0x3442
    PUSH16 RP3 ; fs.c:2701      PUSH16 RP3
.org 0x3444
    LDXI16 RP2,[RP0+0] ; fs.c:2702      LDXI16 RP2,[RP0+0]
.org 0x3447
    LDXI16 RP3,[RP1+0] ; fs.c:2703      LDXI16 RP3,[RP1+0]
.org 0x344A
    ADD16 RP2,RP3 ; fs.c:2704      ADD16 RP2,RP3
.org 0x344C
    STXI16 [RP0+0],RP2 ; fs.c:2705      STXI16 [RP0+0],RP2
.org 0x344F
    LDXI16 RP2,[RP0+2] ; fs.c:2706      LDXI16 RP2,[RP0+2]
.org 0x3452
    LDXI16 RP3,[RP1+2] ; fs.c:2707      LDXI16 RP3,[RP1+2]
.org 0x3455
    ADC16 RP2,RP3 ; fs.c:2708      ADC16 RP2,RP3
.org 0x3457
    STXI16 [RP0+2],RP2 ; fs.c:2709      STXI16 [RP0+2],RP2
.org 0x345A
    POP16 RP3 ; fs.c:2710      POP16 RP3
.org 0x345C
    LDI16 RP1,0x0010 ; fs.c:2711      LDI16 RP1,16
.org 0x3460
    ADD16 RP1,RP3 ; fs.c:2712      ADD16 RP1,RP3
.org 0x3462
    CALL 0x4433 ; fs.c:2713      CALL __os_copy4
.org 0x3465
    LDXI16 RP0,[RP3+28] ; fs.c:2717      LDXI16 RP0,[RP3+28]
.org 0x3468
    INC16 RP0 ; fs.c:2718      INC16 RP0
.org 0x346A
    STXI16 [RP3+28],RP0 ; fs.c:2719      STXI16 [RP3+28],RP0
.org 0x346D
    JMP 0x32FC ; fs.c:2720      JMP L_237
.org 0x3470
    LDI16 RP0,0x0000 ; fs.c:2724      LDI16 RP0,0x0000
.org 0x3474
    JR +4 ; fs.c:2725      JR L_215
.org 0x3476
    LDI16 RP0,0x0000 ; fs.c:2727      LDI16 RP0,0
.org 0x347A
    LDI16 RP1,0x0026 ; fs.c:2729      LDI16 RP1,38
.org 0x347E
    ADD16 RP3,RP1 ; fs.c:2730      ADD16 RP3,RP1
.org 0x3480
    RET ; fs.c:2731      RET
.org 0x3481
    LDI16 RP1,0x0020 ; fs.c:2735      LDI16 RP1,32
.org 0x3485
    SUB16 RP3,RP1 ; fs.c:2736      SUB16 RP3,RP1
.org 0x3487
    LDI16 RP1,0xA000 ; fs.c:2737      LDI16 RP1,0xA000
.org 0x348B
    CMP16 RP3,RP1 ; fs.c:2738      CMP16 RP3,RP1
.org 0x348D
    BHS +3 ; fs.c:2739      BHS +3
.org 0x348F
    JMP 0x4430 ; fs.c:2740      JMP __frame_fault
.org 0x3492
    LDS16 RP0,[SP+2] ; fs.c:2741      LDS16 RP0,[SP+2]
.org 0x3495
    STXI16 [RP3+0],RP0 ; fs.c:2742      STXI16 [RP3+0],RP0
.org 0x3498
    LDI16 RP0,0x8421 ; fs.c:2749      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x349C
    LDI16 RP1,0x0010 ; fs.c:2750      LDI16 RP1,16
.org 0x34A0
    ADD16 RP1,RP3 ; fs.c:2751      ADD16 RP1,RP3
.org 0x34A2
    CALL 0x4433 ; fs.c:2752      CALL __os_copy4
.org 0x34A5
    MOV16 RP0,RP1 ; fs.c:2753      MOV16 RP0,RP1
.org 0x34A7
    LDI16 RP1,0x000A ; fs.c:2754      LDI16 RP1,10
.org 0x34AB
    ADD16 RP1,RP3 ; fs.c:2755      ADD16 RP1,RP3
.org 0x34AD
    CALL 0x4433 ; fs.c:2756      CALL __os_copy4
.org 0x34B0
    LDI16 RP0,0x000A ; fs.c:2757      LDI16 RP0,10
.org 0x34B4
    ADD16 RP0,RP3 ; fs.c:2758      ADD16 RP0,RP3
.org 0x34B6
    LDI16 RP1,0x0010 ; fs.c:2759      LDI16 RP1,16
.org 0x34BA
    ADD16 RP1,RP3 ; fs.c:2760      ADD16 RP1,RP3
.org 0x34BC
    CALL 0x4433 ; fs.c:2761      CALL __os_copy4
.org 0x34BF
    MOV16 RP0,RP1 ; fs.c:2762      MOV16 RP0,RP1
.org 0x34C1
    LDI16 RP1,0x0006 ; fs.c:2763      LDI16 RP1,6
.org 0x34C5
    ADD16 RP1,RP3 ; fs.c:2764      ADD16 RP1,RP3
.org 0x34C7
    CALL 0x4433 ; fs.c:2765      CALL __os_copy4
.org 0x34CA
    LDI16 RP0,0x0006 ; fs.c:2768      LDI16 RP0,6
.org 0x34CE
    ADD16 RP0,RP3 ; fs.c:2769      ADD16 RP0,RP3
.org 0x34D0
    LDI16 RP1,0x0010 ; fs.c:2770      LDI16 RP1,16
.org 0x34D4
    ADD16 RP1,RP3 ; fs.c:2771      ADD16 RP1,RP3
.org 0x34D6
    CALL 0x4433 ; fs.c:2772      CALL __os_copy4
.org 0x34D9
    MOV16 RP0,RP1 ; fs.c:2773      MOV16 RP0,RP1
.org 0x34DB
    LDXI16 RP1,[RP0+0] ; fs.c:2774      LDXI16 RP1,[RP0+0]
.org 0x34DE
    PUSH16 RP1 ; fs.c:2775      PUSH16 RP1
.org 0x34E0
    LDXI16 RP1,[RP0+2] ; fs.c:2776      LDXI16 RP1,[RP0+2]
.org 0x34E3
    PUSH16 RP1 ; fs.c:2777      PUSH16 RP1
.org 0x34E5
    LDI16 RP0,0x0002 ; fs.c:2778      LDI16 RP0,2
.org 0x34E9
    ADD16 RP0,RP3 ; fs.c:2779      ADD16 RP0,RP3
.org 0x34EB
    PUSH16 RP0 ; fs.c:2780      PUSH16 RP0
.org 0x34ED
    CALL 0x3EBB ; fs.c:2781      CALL c_6661745F726177
.org 0x34F0
    ADJSP +6 ; fs.c:2782      ADJSP +6
.org 0x34F2
    STXI16 [RP3+14],RP0 ; fs.c:2783      STXI16 [RP3+14],RP0
.org 0x34F5
    LDXI16 RP0,[RP3+14] ; fs.c:2784      LDXI16 RP0,[RP3+14]
.org 0x34F8
    OR R0,R1 ; fs.c:2785      OR R0,R1
.org 0x34FA
    BEQ +6 ; fs.c:2786      BEQ L_258
.org 0x34FC
    LDXI16 RP0,[RP3+14] ; fs.c:2788      LDXI16 RP0,[RP3+14]
.org 0x34FF
    JMP 0x378B ; fs.c:2789      JMP L_246
.org 0x3502
    LDI16 RP0,0x0002 ; fs.c:2792      LDI16 RP0,2
.org 0x3506
    ADD16 RP0,RP3 ; fs.c:2793      ADD16 RP0,RP3
.org 0x3508
    LDI16 RP1,0x0010 ; fs.c:2794      LDI16 RP1,16
.org 0x350C
    ADD16 RP1,RP3 ; fs.c:2795      ADD16 RP1,RP3
.org 0x350E
    CALL 0x4433 ; fs.c:2796      CALL __os_copy4
.org 0x3511
    MOV16 RP0,RP1 ; fs.c:2797      MOV16 RP0,RP1
.org 0x3513
    LDI R4,0x00 ; fs.c:2798      LDI R4,0
.org 0x3516
    LDXI16 RP1,[RP0+0] ; fs.c:2799      LDXI16 RP1,[RP0+0]
.org 0x3519
    OR R4,R2 ; fs.c:2800      OR R4,R2
.org 0x351B
    OR R4,R3 ; fs.c:2801      OR R4,R3
.org 0x351D
    LDXI16 RP1,[RP0+2] ; fs.c:2802      LDXI16 RP1,[RP0+2]
.org 0x3520
    OR R4,R2 ; fs.c:2803      OR R4,R2
.org 0x3522
    OR R4,R3 ; fs.c:2804      OR R4,R3
.org 0x3524
    TEST R4,R4 ; fs.c:2805      TEST R4,R4
.org 0x3526
    LDI16 RP0,0x0000 ; fs.c:2806      LDI16 RP0,0
.org 0x352A
    BNE +2 ; fs.c:2807      BNE +2
.org 0x352C
    INC16 RP0 ; fs.c:2808      INC16 RP0
.org 0x352E
    OR R0,R1 ; fs.c:2809      OR R0,R1
.org 0x3530
    BNE +3 ; fs.c:2810      BNE +3
.org 0x3532
    JMP 0x3676 ; fs.c:2811      JMP L_260
.org 0x3535
    LDI16 RP0,0x0006 ; fs.c:2812      LDI16 RP0,6
.org 0x3539
    ADD16 RP0,RP3 ; fs.c:2813      ADD16 RP0,RP3
.org 0x353B
    LDI16 RP1,0x0014 ; fs.c:2814      LDI16 RP1,20
.org 0x353F
    ADD16 RP1,RP3 ; fs.c:2815      ADD16 RP1,RP3
.org 0x3541
    CALL 0x4433 ; fs.c:2816      CALL __os_copy4
.org 0x3544
    MOV16 RP0,RP1 ; fs.c:2817      MOV16 RP0,RP1
.org 0x3546
    LDXI16 RP1,[RP0+0] ; fs.c:2818      LDXI16 RP1,[RP0+0]
.org 0x3549
    PUSH16 RP1 ; fs.c:2819      PUSH16 RP1
.org 0x354B
    LDXI16 RP1,[RP0+2] ; fs.c:2820      LDXI16 RP1,[RP0+2]
.org 0x354E
    PUSH16 RP1 ; fs.c:2821      PUSH16 RP1
.org 0x3550
    LDI16 RP0,0x0000 ; fs.c:2822      LDI16 RP0,0x0000
.org 0x3554
    MOV16 RP2,RP0 ; fs.c:2823      MOV16 RP2,RP0
.org 0x3556
    LDI16 RP0,0x0018 ; fs.c:2824      LDI16 RP0,24
.org 0x355A
    ADD16 RP0,RP3 ; fs.c:2825      ADD16 RP0,RP3
.org 0x355C
    STX16 [RP0],RP2 ; fs.c:2826      STX16 [RP0],RP2
.org 0x355E
    LDI16 RP1,0x0000 ; fs.c:2827      LDI16 RP1,0
.org 0x3562
    TEST R5,R5 ; fs.c:2828      TEST R5,R5
.org 0x3564
    BPL +4 ; fs.c:2829      BPL +4
.org 0x3566
    LDI16 RP1,0xFFFF ; fs.c:2830      LDI16 RP1,65535
.org 0x356A
    STXI16 [RP0+2],RP1 ; fs.c:2831      STXI16 [RP0+2],RP1
.org 0x356D
    LDXI16 RP1,[RP0+0] ; fs.c:2832      LDXI16 RP1,[RP0+0]
.org 0x3570
    PUSH16 RP1 ; fs.c:2833      PUSH16 RP1
.org 0x3572
    LDXI16 RP1,[RP0+2] ; fs.c:2834      LDXI16 RP1,[RP0+2]
.org 0x3575
    PUSH16 RP1 ; fs.c:2835      PUSH16 RP1
.org 0x3577
    LDI16 RP0,0x001C ; fs.c:2836      LDI16 RP0,28
.org 0x357B
    ADD16 RP0,RP3 ; fs.c:2837      ADD16 RP0,RP3
.org 0x357D
    LDI16 RP1,0xFFFF ; fs.c:2838      LDI16 RP1,0xFFFF
.org 0x3581
    STXI16 [RP0+0],RP1 ; fs.c:2839      STXI16 [RP0+0],RP1
.org 0x3584
    LDI16 RP1,0x0FFF ; fs.c:2840      LDI16 RP1,0x0FFF
.org 0x3588
    STXI16 [RP0+2],RP1 ; fs.c:2841      STXI16 [RP0+2],RP1
.org 0x358B
    LDXI16 RP1,[RP0+0] ; fs.c:2842      LDXI16 RP1,[RP0+0]
.org 0x358E
    PUSH16 RP1 ; fs.c:2843      PUSH16 RP1
.org 0x3590
    LDXI16 RP1,[RP0+2] ; fs.c:2844      LDXI16 RP1,[RP0+2]
.org 0x3593
    PUSH16 RP1 ; fs.c:2845      PUSH16 RP1
.org 0x3595
    CALL 0x317D ; fs.c:2846      CALL c_6661745F736574
.org 0x3598
    ADJSP +12 ; fs.c:2847      ADJSP +12
.org 0x359A
    STXI16 [RP3+14],RP0 ; fs.c:2848      STXI16 [RP3+14],RP0
.org 0x359D
    LDXI16 RP0,[RP3+14] ; fs.c:2849      LDXI16 RP0,[RP3+14]
.org 0x35A0
    OR R0,R1 ; fs.c:2850      OR R0,R1
.org 0x35A2
    BEQ +6 ; fs.c:2851      BEQ L_263
.org 0x35A4
    LDXI16 RP0,[RP3+14] ; fs.c:2853      LDXI16 RP0,[RP3+14]
.org 0x35A7
    JMP 0x378B ; fs.c:2854      JMP L_246
.org 0x35AA
    LDXI16 RP0,[RP3+0] ; fs.c:2856      LDXI16 RP0,[RP3+0]
.org 0x35AD
    PUSH16 RP0 ; fs.c:2857      PUSH16 RP0
.org 0x35AF
    LDI16 RP0,0x0006 ; fs.c:2858      LDI16 RP0,6
.org 0x35B3
    ADD16 RP0,RP3 ; fs.c:2859      ADD16 RP0,RP3
.org 0x35B5
    LDI16 RP1,0x0014 ; fs.c:2860      LDI16 RP1,20
.org 0x35B9
    ADD16 RP1,RP3 ; fs.c:2861      ADD16 RP1,RP3
.org 0x35BB
    CALL 0x4433 ; fs.c:2862      CALL __os_copy4
.org 0x35BE
    MOV16 RP0,RP1 ; fs.c:2863      MOV16 RP0,RP1
.org 0x35C0
    POP16 RP1 ; fs.c:2864      POP16 RP1
.org 0x35C2
    CALL 0x4433 ; fs.c:2865      CALL __os_copy4
.org 0x35C5
    LDI16 RP0,0x0006 ; fs.c:2866      LDI16 RP0,6
.org 0x35C9
    ADD16 RP0,RP3 ; fs.c:2867      ADD16 RP0,RP3
.org 0x35CB
    LDI16 RP1,0x0014 ; fs.c:2868      LDI16 RP1,20
.org 0x35CF
    ADD16 RP1,RP3 ; fs.c:2869      ADD16 RP1,RP3
.org 0x35D1
    CALL 0x4433 ; fs.c:2870      CALL __os_copy4
.org 0x35D4
    MOV16 RP0,RP1 ; fs.c:2871      MOV16 RP0,RP1
.org 0x35D6
    LDI16 RP2,0x0001 ; fs.c:2872      LDI16 RP2,1
.org 0x35DA
    LDXI16 RP1,[RP0+0] ; fs.c:2873      LDXI16 RP1,[RP0+0]
.org 0x35DD
    ADD16 RP1,RP2 ; fs.c:2874      ADD16 RP1,RP2
.org 0x35DF
    STXI16 [RP0+0],RP1 ; fs.c:2875      STXI16 [RP0+0],RP1
.org 0x35E2
    LDI16 RP2,0x0000 ; fs.c:2876      LDI16 RP2,0
.org 0x35E6
    LDXI16 RP1,[RP0+2] ; fs.c:2877      LDXI16 RP1,[RP0+2]
.org 0x35E9
    ADC16 RP1,RP2 ; fs.c:2878      ADC16 RP1,RP2
.org 0x35EB
    STXI16 [RP0+2],RP1 ; fs.c:2879      STXI16 [RP0+2],RP1
.org 0x35EE
    LDI16 RP1,0x8421 ; fs.c:2880      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x35F2
    CALL 0x4433 ; fs.c:2881      CALL __os_copy4
.org 0x35F5
    LDI16 RP0,0x8421 ; fs.c:2882      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x35F9
    LDI16 RP1,0x0014 ; fs.c:2883      LDI16 RP1,20
.org 0x35FD
    ADD16 RP1,RP3 ; fs.c:2884      ADD16 RP1,RP3
.org 0x35FF
    CALL 0x4433 ; fs.c:2885      CALL __os_copy4
.org 0x3602
    MOV16 RP0,RP1 ; fs.c:2886      MOV16 RP0,RP1
.org 0x3604
    PUSH16 RP0 ; fs.c:2887      PUSH16 RP0
.org 0x3606
    LDI16 RP0,0x8411 ; fs.c:2888      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x360A
    LDI16 RP1,0x0018 ; fs.c:2889      LDI16 RP1,24
.org 0x360E
    ADD16 RP1,RP3 ; fs.c:2890      ADD16 RP1,RP3
.org 0x3610
    CALL 0x4433 ; fs.c:2891      CALL __os_copy4
.org 0x3613
    MOV16 RP0,RP1 ; fs.c:2892      MOV16 RP0,RP1
.org 0x3615
    MOV16 RP1,RP0 ; fs.c:2893      MOV16 RP1,RP0
.org 0x3617
    POP16 RP0 ; fs.c:2894      POP16 RP0
.org 0x3619
    PUSH16 RP3 ; fs.c:2895      PUSH16 RP3
.org 0x361B
    LDXI16 RP2,[RP0+2] ; fs.c:2896      LDXI16 RP2,[RP0+2]
.org 0x361E
    LDXI16 RP3,[RP1+2] ; fs.c:2897      LDXI16 RP3,[RP1+2]
.org 0x3621
    CMP16 RP2,RP3 ; fs.c:2898      CMP16 RP2,RP3
.org 0x3623
    BLO +16 ; fs.c:2899      BLO L_267
.org 0x3625
    BNE +20 ; fs.c:2900      BNE L_268
.org 0x3627
    LDXI16 RP2,[RP0+0] ; fs.c:2901      LDXI16 RP2,[RP0+0]
.org 0x362A
    LDXI16 RP3,[RP1+0] ; fs.c:2902      LDXI16 RP3,[RP1+0]
.org 0x362D
    CMP16 RP2,RP3 ; fs.c:2903      CMP16 RP2,RP3
.org 0x362F
    BLO +4 ; fs.c:2904      BLO L_267
.org 0x3631
    BNE +8 ; fs.c:2905      BNE L_268
.org 0x3633
    JR +12 ; fs.c:2906      JR L_269
.org 0x3635
    LDI16 RP0,0x0000 ; fs.c:2908      LDI16 RP0,0
.org 0x3639
    JR +10 ; fs.c:2909      JR L_270
.org 0x363B
    LDI16 RP0,0x0001 ; fs.c:2911      LDI16 RP0,1
.org 0x363F
    JR +4 ; fs.c:2912      JR L_270
.org 0x3641
    LDI16 RP0,0x0000 ; fs.c:2914      LDI16 RP0,0
.org 0x3645
    POP16 RP3 ; fs.c:2916      POP16 RP3
.org 0x3647
    OR R0,R1 ; fs.c:2917      OR R0,R1
.org 0x3649
    BEQ +36 ; fs.c:2918      BEQ L_265
.org 0x364B
    LDI16 RP0,0x0003 ; fs.c:2920      LDI16 RP0,0x0003
.org 0x364F
    MOV16 RP2,RP0 ; fs.c:2921      MOV16 RP2,RP0
.org 0x3651
    LDI16 RP0,0x001C ; fs.c:2922      LDI16 RP0,28
.org 0x3655
    ADD16 RP0,RP3 ; fs.c:2923      ADD16 RP0,RP3
.org 0x3657
    STX16 [RP0],RP2 ; fs.c:2924      STX16 [RP0],RP2
.org 0x3659
    LDI16 RP1,0x0000 ; fs.c:2925      LDI16 RP1,0
.org 0x365D
    TEST R5,R5 ; fs.c:2926      TEST R5,R5
.org 0x365F
    BPL +4 ; fs.c:2927      BPL +4
.org 0x3661
    LDI16 RP1,0xFFFF ; fs.c:2928      LDI16 RP1,65535
.org 0x3665
    STXI16 [RP0+2],RP1 ; fs.c:2929      STXI16 [RP0+2],RP1
.org 0x3668
    LDI16 RP1,0x8421 ; fs.c:2930      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x366C
    CALL 0x4433 ; fs.c:2931      CALL __os_copy4
.org 0x366F
    LDI16 RP0,0x0000 ; fs.c:2933      LDI16 RP0,0x0000
.org 0x3673
    JMP 0x378B ; fs.c:2934      JMP L_246
.org 0x3676
    LDI16 RP0,0x0006 ; fs.c:2938      LDI16 RP0,6
.org 0x367A
    ADD16 RP0,RP3 ; fs.c:2939      ADD16 RP0,RP3
.org 0x367C
    PUSH16 RP0 ; fs.c:2940      PUSH16 RP0
.org 0x367E
    LDI16 RP1,0x0010 ; fs.c:2941      LDI16 RP1,16
.org 0x3682
    ADD16 RP1,RP3 ; fs.c:2942      ADD16 RP1,RP3
.org 0x3684
    CALL 0x4433 ; fs.c:2943      CALL __os_copy4
.org 0x3687
    MOV16 RP0,RP1 ; fs.c:2944      MOV16 RP0,RP1
.org 0x3689
    LDI16 RP2,0x0001 ; fs.c:2945      LDI16 RP2,1
.org 0x368D
    LDXI16 RP1,[RP0+0] ; fs.c:2946      LDXI16 RP1,[RP0+0]
.org 0x3690
    ADD16 RP1,RP2 ; fs.c:2947      ADD16 RP1,RP2
.org 0x3692
    STXI16 [RP0+0],RP1 ; fs.c:2948      STXI16 [RP0+0],RP1
.org 0x3695
    LDI16 RP2,0x0000 ; fs.c:2949      LDI16 RP2,0
.org 0x3699
    LDXI16 RP1,[RP0+2] ; fs.c:2950      LDXI16 RP1,[RP0+2]
.org 0x369C
    ADC16 RP1,RP2 ; fs.c:2951      ADC16 RP1,RP2
.org 0x369E
    STXI16 [RP0+2],RP1 ; fs.c:2952      STXI16 [RP0+2],RP1
.org 0x36A1
    POP16 RP1 ; fs.c:2953      POP16 RP1
.org 0x36A3
    CALL 0x4433 ; fs.c:2954      CALL __os_copy4
.org 0x36A6
    LDI16 RP0,0x0006 ; fs.c:2955      LDI16 RP0,6
.org 0x36AA
    ADD16 RP0,RP3 ; fs.c:2956      ADD16 RP0,RP3
.org 0x36AC
    LDI16 RP1,0x0010 ; fs.c:2957      LDI16 RP1,16
.org 0x36B0
    ADD16 RP1,RP3 ; fs.c:2958      ADD16 RP1,RP3
.org 0x36B2
    CALL 0x4433 ; fs.c:2959      CALL __os_copy4
.org 0x36B5
    MOV16 RP0,RP1 ; fs.c:2960      MOV16 RP0,RP1
.org 0x36B7
    PUSH16 RP0 ; fs.c:2961      PUSH16 RP0
.org 0x36B9
    LDI16 RP0,0x8411 ; fs.c:2962      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x36BD
    LDI16 RP1,0x0014 ; fs.c:2963      LDI16 RP1,20
.org 0x36C1
    ADD16 RP1,RP3 ; fs.c:2964      ADD16 RP1,RP3
.org 0x36C3
    CALL 0x4433 ; fs.c:2965      CALL __os_copy4
.org 0x36C6
    MOV16 RP0,RP1 ; fs.c:2966      MOV16 RP0,RP1
.org 0x36C8
    MOV16 RP1,RP0 ; fs.c:2967      MOV16 RP1,RP0
.org 0x36CA
    POP16 RP0 ; fs.c:2968      POP16 RP0
.org 0x36CC
    PUSH16 RP3 ; fs.c:2969      PUSH16 RP3
.org 0x36CE
    LDXI16 RP2,[RP0+2] ; fs.c:2970      LDXI16 RP2,[RP0+2]
.org 0x36D1
    LDXI16 RP3,[RP1+2] ; fs.c:2971      LDXI16 RP3,[RP1+2]
.org 0x36D4
    CMP16 RP2,RP3 ; fs.c:2972      CMP16 RP2,RP3
.org 0x36D6
    BLO +16 ; fs.c:2973      BLO L_273
.org 0x36D8
    BNE +20 ; fs.c:2974      BNE L_274
.org 0x36DA
    LDXI16 RP2,[RP0+0] ; fs.c:2975      LDXI16 RP2,[RP0+0]
.org 0x36DD
    LDXI16 RP3,[RP1+0] ; fs.c:2976      LDXI16 RP3,[RP1+0]
.org 0x36E0
    CMP16 RP2,RP3 ; fs.c:2977      CMP16 RP2,RP3
.org 0x36E2
    BLO +4 ; fs.c:2978      BLO L_273
.org 0x36E4
    BNE +8 ; fs.c:2979      BNE L_274
.org 0x36E6
    JR +12 ; fs.c:2980      JR L_275
.org 0x36E8
    LDI16 RP0,0x0000 ; fs.c:2982      LDI16 RP0,0
.org 0x36EC
    JR +10 ; fs.c:2983      JR L_276
.org 0x36EE
    LDI16 RP0,0x0001 ; fs.c:2985      LDI16 RP0,1
.org 0x36F2
    JR +4 ; fs.c:2986      JR L_276
.org 0x36F4
    LDI16 RP0,0x0000 ; fs.c:2988      LDI16 RP0,0
.org 0x36F8
    POP16 RP3 ; fs.c:2990      POP16 RP3
.org 0x36FA
    OR R0,R1 ; fs.c:2991      OR R0,R1
.org 0x36FC
    BEQ +38 ; fs.c:2992      BEQ L_271
.org 0x36FE
    LDI16 RP0,0x0003 ; fs.c:2994      LDI16 RP0,0x0003
.org 0x3702
    MOV16 RP2,RP0 ; fs.c:2995      MOV16 RP2,RP0
.org 0x3704
    LDI16 RP0,0x0018 ; fs.c:2996      LDI16 RP0,24
.org 0x3708
    ADD16 RP0,RP3 ; fs.c:2997      ADD16 RP0,RP3
.org 0x370A
    STX16 [RP0],RP2 ; fs.c:2998      STX16 [RP0],RP2
.org 0x370C
    LDI16 RP1,0x0000 ; fs.c:2999      LDI16 RP1,0
.org 0x3710
    TEST R5,R5 ; fs.c:3000      TEST R5,R5
.org 0x3712
    BPL +4 ; fs.c:3001      BPL +4
.org 0x3714
    LDI16 RP1,0xFFFF ; fs.c:3002      LDI16 RP1,65535
.org 0x3718
    STXI16 [RP0+2],RP1 ; fs.c:3003      STXI16 [RP0+2],RP1
.org 0x371B
    LDI16 RP1,0x0006 ; fs.c:3004      LDI16 RP1,6
.org 0x371F
    ADD16 RP1,RP3 ; fs.c:3005      ADD16 RP1,RP3
.org 0x3721
    CALL 0x4433 ; fs.c:3006      CALL __os_copy4
.org 0x3724
    LDI16 RP0,0x0006 ; fs.c:3011      LDI16 RP0,6
.org 0x3728
    ADD16 RP0,RP3 ; fs.c:3012      ADD16 RP0,RP3
.org 0x372A
    LDI16 RP1,0x0010 ; fs.c:3013      LDI16 RP1,16
.org 0x372E
    ADD16 RP1,RP3 ; fs.c:3014      ADD16 RP1,RP3
.org 0x3730
    CALL 0x4433 ; fs.c:3015      CALL __os_copy4
.org 0x3733
    MOV16 RP0,RP1 ; fs.c:3016      MOV16 RP0,RP1
.org 0x3735
    PUSH16 RP0 ; fs.c:3017      PUSH16 RP0
.org 0x3737
    LDI16 RP0,0x000A ; fs.c:3018      LDI16 RP0,10
.org 0x373B
    ADD16 RP0,RP3 ; fs.c:3019      ADD16 RP0,RP3
.org 0x373D
    LDI16 RP1,0x0014 ; fs.c:3020      LDI16 RP1,20
.org 0x3741
    ADD16 RP1,RP3 ; fs.c:3021      ADD16 RP1,RP3
.org 0x3743
    CALL 0x4433 ; fs.c:3022      CALL __os_copy4
.org 0x3746
    MOV16 RP0,RP1 ; fs.c:3023      MOV16 RP0,RP1
.org 0x3748
    MOV16 RP1,RP0 ; fs.c:3024      MOV16 RP1,RP0
.org 0x374A
    POP16 RP0 ; fs.c:3025      POP16 RP0
.org 0x374C
    PUSH16 RP3 ; fs.c:3026      PUSH16 RP3
.org 0x374E
    LDXI16 RP2,[RP0+2] ; fs.c:3027      LDXI16 RP2,[RP0+2]
.org 0x3751
    LDXI16 RP3,[RP1+2] ; fs.c:3028      LDXI16 RP3,[RP1+2]
.org 0x3754
    CMP16 RP2,RP3 ; fs.c:3029      CMP16 RP2,RP3
.org 0x3756
    BLO +16 ; fs.c:3030      BLO L_277
.org 0x3758
    BNE +20 ; fs.c:3031      BNE L_278
.org 0x375A
    LDXI16 RP2,[RP0+0] ; fs.c:3032      LDXI16 RP2,[RP0+0]
.org 0x375D
    LDXI16 RP3,[RP1+0] ; fs.c:3033      LDXI16 RP3,[RP1+0]
.org 0x3760
    CMP16 RP2,RP3 ; fs.c:3034      CMP16 RP2,RP3
.org 0x3762
    BLO +4 ; fs.c:3035      BLO L_277
.org 0x3764
    BNE +8 ; fs.c:3036      BNE L_278
.org 0x3766
    JR +12 ; fs.c:3037      JR L_279
.org 0x3768
    LDI16 RP0,0x0001 ; fs.c:3039      LDI16 RP0,1
.org 0x376C
    JR +10 ; fs.c:3040      JR L_280
.org 0x376E
    LDI16 RP0,0x0001 ; fs.c:3042      LDI16 RP0,1
.org 0x3772
    JR +4 ; fs.c:3043      JR L_280
.org 0x3774
    LDI16 RP0,0x0000 ; fs.c:3045      LDI16 RP0,0
.org 0x3778
    POP16 RP3 ; fs.c:3047      POP16 RP3
.org 0x377A
    OR R0,R1 ; fs.c:3049      OR R0,R1
.org 0x377C
    BEQ +3 ; fs.c:3050      BEQ +3
.org 0x377E
    JMP 0x34CA ; fs.c:3051      JMP L_254
.org 0x3781
    LDI16 RP0,0x7205 ; fs.c:3055      LDI16 RP0,0x7205
.org 0x3785
    JR +4 ; fs.c:3056      JR L_246
.org 0x3787
    LDI16 RP0,0x0000 ; fs.c:3058      LDI16 RP0,0
.org 0x378B
    LDI16 RP1,0x0020 ; fs.c:3060      LDI16 RP1,32
.org 0x378F
    ADD16 RP3,RP1 ; fs.c:3061      ADD16 RP3,RP1
.org 0x3791
    RET ; fs.c:3062      RET
.org 0x3792
    LDI16 RP1,0x001E ; fs.c:3066      LDI16 RP1,30
.org 0x3796
    SUB16 RP3,RP1 ; fs.c:3067      SUB16 RP3,RP1
.org 0x3798
    LDI16 RP1,0xA000 ; fs.c:3068      LDI16 RP1,0xA000
.org 0x379C
    CMP16 RP3,RP1 ; fs.c:3069      CMP16 RP3,RP1
.org 0x379E
    BHS +3 ; fs.c:3070      BHS +3
.org 0x37A0
    JMP 0x4430 ; fs.c:3071      JMP __frame_fault
.org 0x37A3
    LDS16 RP0,[SP+4] ; fs.c:3072      LDS16 RP0,[SP+4]
.org 0x37A6
    STXI16 [RP3+0],RP0 ; fs.c:3073      STXI16 [RP3+0],RP0
.org 0x37A9
    LDS16 RP0,[SP+2] ; fs.c:3074      LDS16 RP0,[SP+2]
.org 0x37AC
    STXI16 [RP3+2],RP0 ; fs.c:3075      STXI16 [RP3+2],RP0
.org 0x37AF
    LDI16 RP0,0x8421 ; fs.c:3078      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x37B3
    LDI16 RP1,0x0012 ; fs.c:3079      LDI16 RP1,18
.org 0x37B7
    ADD16 RP1,RP3 ; fs.c:3080      ADD16 RP1,RP3
.org 0x37B9
    CALL 0x4433 ; fs.c:3081      CALL __os_copy4
.org 0x37BC
    MOV16 RP0,RP1 ; fs.c:3082      MOV16 RP0,RP1
.org 0x37BE
    LDI16 RP1,0x0004 ; fs.c:3083      LDI16 RP1,4
.org 0x37C2
    ADD16 RP1,RP3 ; fs.c:3084      ADD16 RP1,RP3
.org 0x37C4
    CALL 0x4433 ; fs.c:3085      CALL __os_copy4
.org 0x37C7
    LDI16 RP0,0x8421 ; fs.c:3087      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x37CB
    LDI16 RP1,0x0012 ; fs.c:3088      LDI16 RP1,18
.org 0x37CF
    ADD16 RP1,RP3 ; fs.c:3089      ADD16 RP1,RP3
.org 0x37D1
    CALL 0x4433 ; fs.c:3090      CALL __os_copy4
.org 0x37D4
    MOV16 RP0,RP1 ; fs.c:3091      MOV16 RP0,RP1
.org 0x37D6
    LDI16 RP1,0x0008 ; fs.c:3092      LDI16 RP1,8
.org 0x37DA
    ADD16 RP1,RP3 ; fs.c:3093      ADD16 RP1,RP3
.org 0x37DC
    CALL 0x4433 ; fs.c:3094      CALL __os_copy4
.org 0x37DF
    MOV16 RP0,RP3 ; fs.c:3099      MOV16 RP0,RP3
.org 0x37E1
    LDI16 RP1,0x0012 ; fs.c:3100      LDI16 RP1,18
.org 0x37E5
    ADD16 RP1,RP3 ; fs.c:3101      ADD16 RP1,RP3
.org 0x37E7
    CALL 0x4433 ; fs.c:3102      CALL __os_copy4
.org 0x37EA
    MOV16 RP0,RP1 ; fs.c:3103      MOV16 RP0,RP1
.org 0x37EC
    LDI R4,0x00 ; fs.c:3104      LDI R4,0
.org 0x37EF
    LDXI16 RP1,[RP0+0] ; fs.c:3105      LDXI16 RP1,[RP0+0]
.org 0x37F2
    OR R4,R2 ; fs.c:3106      OR R4,R2
.org 0x37F4
    OR R4,R3 ; fs.c:3107      OR R4,R3
.org 0x37F6
    LDXI16 RP1,[RP0+2] ; fs.c:3108      LDXI16 RP1,[RP0+2]
.org 0x37F9
    OR R4,R2 ; fs.c:3109      OR R4,R2
.org 0x37FB
    OR R4,R3 ; fs.c:3110      OR R4,R3
.org 0x37FD
    TEST R4,R4 ; fs.c:3111      TEST R4,R4
.org 0x37FF
    LDI16 RP0,0x0000 ; fs.c:3112      LDI16 RP0,0
.org 0x3803
    BNE +2 ; fs.c:3113      BNE +2
.org 0x3805
    INC16 RP0 ; fs.c:3114      INC16 RP0
.org 0x3807
    OR R0,R1 ; fs.c:3115      OR R0,R1
.org 0x3809
    BEQ +7 ; fs.c:3116      BEQ L_288
.org 0x380B
    LDI16 RP0,0x0000 ; fs.c:3118      LDI16 RP0,0x0000
.org 0x380F
    JMP 0x39EE ; fs.c:3119      JMP L_281
.org 0x3812
    LDI16 RP0,0x0004 ; fs.c:3123      LDI16 RP0,4
.org 0x3816
    ADD16 RP0,RP3 ; fs.c:3124      ADD16 RP0,RP3
.org 0x3818
    LDI16 RP1,0x0012 ; fs.c:3125      LDI16 RP1,18
.org 0x381C
    ADD16 RP1,RP3 ; fs.c:3126      ADD16 RP1,RP3
.org 0x381E
    CALL 0x4433 ; fs.c:3127      CALL __os_copy4
.org 0x3821
    MOV16 RP0,RP1 ; fs.c:3128      MOV16 RP0,RP1
.org 0x3823
    LDXI16 RP1,[RP0+0] ; fs.c:3129      LDXI16 RP1,[RP0+0]
.org 0x3826
    PUSH16 RP1 ; fs.c:3130      PUSH16 RP1
.org 0x3828
    LDXI16 RP1,[RP0+2] ; fs.c:3131      LDXI16 RP1,[RP0+2]
.org 0x382B
    PUSH16 RP1 ; fs.c:3132      PUSH16 RP1
.org 0x382D
    LDI16 RP0,0x000C ; fs.c:3133      LDI16 RP0,12
.org 0x3831
    ADD16 RP0,RP3 ; fs.c:3134      ADD16 RP0,RP3
.org 0x3833
    PUSH16 RP0 ; fs.c:3135      PUSH16 RP0
.org 0x3835
    CALL 0x3EBB ; fs.c:3136      CALL c_6661745F726177
.org 0x3838
    ADJSP +6 ; fs.c:3137      ADJSP +6
.org 0x383A
    STXI16 [RP3+16],RP0 ; fs.c:3138      STXI16 [RP3+16],RP0
.org 0x383D
    LDXI16 RP0,[RP3+16] ; fs.c:3139      LDXI16 RP0,[RP3+16]
.org 0x3840
    OR R0,R1 ; fs.c:3140      OR R0,R1
.org 0x3842
    BEQ +6 ; fs.c:3141      BEQ L_295
.org 0x3844
    LDXI16 RP0,[RP3+16] ; fs.c:3143      LDXI16 RP0,[RP3+16]
.org 0x3847
    JMP 0x39EE ; fs.c:3144      JMP L_281
.org 0x384A
    LDI16 RP0,0x000C ; fs.c:3147      LDI16 RP0,12
.org 0x384E
    ADD16 RP0,RP3 ; fs.c:3148      ADD16 RP0,RP3
.org 0x3850
    LDI16 RP1,0x0012 ; fs.c:3149      LDI16 RP1,18
.org 0x3854
    ADD16 RP1,RP3 ; fs.c:3150      ADD16 RP1,RP3
.org 0x3856
    CALL 0x4433 ; fs.c:3151      CALL __os_copy4
.org 0x3859
    MOV16 RP0,RP1 ; fs.c:3152      MOV16 RP0,RP1
.org 0x385B
    LDI R4,0x00 ; fs.c:3153      LDI R4,0
.org 0x385E
    LDXI16 RP1,[RP0+0] ; fs.c:3154      LDXI16 RP1,[RP0+0]
.org 0x3861
    OR R4,R2 ; fs.c:3155      OR R4,R2
.org 0x3863
    OR R4,R3 ; fs.c:3156      OR R4,R3
.org 0x3865
    LDXI16 RP1,[RP0+2] ; fs.c:3157      LDXI16 RP1,[RP0+2]
.org 0x3868
    OR R4,R2 ; fs.c:3158      OR R4,R2
.org 0x386A
    OR R4,R3 ; fs.c:3159      OR R4,R3
.org 0x386C
    TEST R4,R4 ; fs.c:3160      TEST R4,R4
.org 0x386E
    LDI16 RP0,0x0000 ; fs.c:3161      LDI16 RP0,0
.org 0x3872
    BNE +2 ; fs.c:3162      BNE +2
.org 0x3874
    INC16 RP0 ; fs.c:3163      INC16 RP0
.org 0x3876
    OR R0,R1 ; fs.c:3164      OR R0,R1
.org 0x3878
    BEQ +95 ; fs.c:3165      BEQ L_297
.org 0x387A
    MOV16 RP0,RP3 ; fs.c:3167      MOV16 RP0,RP3
.org 0x387C
    PUSH16 RP0 ; fs.c:3168      PUSH16 RP0
.org 0x387E
    LDI16 RP1,0x0016 ; fs.c:3169      LDI16 RP1,22
.org 0x3882
    ADD16 RP1,RP3 ; fs.c:3170      ADD16 RP1,RP3
.org 0x3884
    CALL 0x4433 ; fs.c:3171      CALL __os_copy4
.org 0x3887
    MOV16 RP0,RP1 ; fs.c:3172      MOV16 RP0,RP1
.org 0x3889
    LDI16 RP2,0x0001 ; fs.c:3173      LDI16 RP2,1
.org 0x388D
    LDXI16 RP1,[RP0+0] ; fs.c:3174      LDXI16 RP1,[RP0+0]
.org 0x3890
    SUB16 RP1,RP2 ; fs.c:3175      SUB16 RP1,RP2
.org 0x3892
    STXI16 [RP0+0],RP1 ; fs.c:3176      STXI16 [RP0+0],RP1
.org 0x3895
    LDI16 RP2,0x0000 ; fs.c:3177      LDI16 RP2,0
.org 0x3899
    LDXI16 RP1,[RP0+2] ; fs.c:3178      LDXI16 RP1,[RP0+2]
.org 0x389C
    SBC16 RP1,RP2 ; fs.c:3179      SBC16 RP1,RP2
.org 0x389E
    STXI16 [RP0+2],RP1 ; fs.c:3180      STXI16 [RP0+2],RP1
.org 0x38A1
    POP16 RP1 ; fs.c:3181      POP16 RP1
.org 0x38A3
    CALL 0x4433 ; fs.c:3182      CALL __os_copy4
.org 0x38A6
    MOV16 RP0,RP3 ; fs.c:3183      MOV16 RP0,RP3
.org 0x38A8
    LDI16 RP1,0x0016 ; fs.c:3184      LDI16 RP1,22
.org 0x38AC
    ADD16 RP1,RP3 ; fs.c:3185      ADD16 RP1,RP3
.org 0x38AE
    CALL 0x4433 ; fs.c:3186      CALL __os_copy4
.org 0x38B1
    MOV16 RP0,RP1 ; fs.c:3187      MOV16 RP0,RP1
.org 0x38B3
    LDI R4,0x00 ; fs.c:3188      LDI R4,0
.org 0x38B6
    LDXI16 RP1,[RP0+0] ; fs.c:3189      LDXI16 RP1,[RP0+0]
.org 0x38B9
    OR R4,R2 ; fs.c:3190      OR R4,R2
.org 0x38BB
    OR R4,R3 ; fs.c:3191      OR R4,R3
.org 0x38BD
    LDXI16 RP1,[RP0+2] ; fs.c:3192      LDXI16 RP1,[RP0+2]
.org 0x38C0
    OR R4,R2 ; fs.c:3193      OR R4,R2
.org 0x38C2
    OR R4,R3 ; fs.c:3194      OR R4,R3
.org 0x38C4
    TEST R4,R4 ; fs.c:3195      TEST R4,R4
.org 0x38C6
    LDI16 RP0,0x0000 ; fs.c:3196      LDI16 RP0,0
.org 0x38CA
    BNE +2 ; fs.c:3197      BNE +2
.org 0x38CC
    INC16 RP0 ; fs.c:3198      INC16 RP0
.org 0x38CE
    OR R0,R1 ; fs.c:3199      OR R0,R1
.org 0x38D0
    BEQ +7 ; fs.c:3200      BEQ L_300
.org 0x38D2
    LDI16 RP0,0x0000 ; fs.c:3202      LDI16 RP0,0x0000
.org 0x38D6
    JMP 0x39EE ; fs.c:3203      JMP L_281
.org 0x38D9
    LDI16 RP0,0x0004 ; fs.c:3208      LDI16 RP0,4
.org 0x38DD
    ADD16 RP0,RP3 ; fs.c:3209      ADD16 RP0,RP3
.org 0x38DF
    PUSH16 RP0 ; fs.c:3210      PUSH16 RP0
.org 0x38E1
    LDI16 RP1,0x0012 ; fs.c:3211      LDI16 RP1,18
.org 0x38E5
    ADD16 RP1,RP3 ; fs.c:3212      ADD16 RP1,RP3
.org 0x38E7
    CALL 0x4433 ; fs.c:3213      CALL __os_copy4
.org 0x38EA
    MOV16 RP0,RP1 ; fs.c:3214      MOV16 RP0,RP1
.org 0x38EC
    LDI16 RP2,0x0001 ; fs.c:3215      LDI16 RP2,1
.org 0x38F0
    LDXI16 RP1,[RP0+0] ; fs.c:3216      LDXI16 RP1,[RP0+0]
.org 0x38F3
    ADD16 RP1,RP2 ; fs.c:3217      ADD16 RP1,RP2
.org 0x38F5
    STXI16 [RP0+0],RP1 ; fs.c:3218      STXI16 [RP0+0],RP1
.org 0x38F8
    LDI16 RP2,0x0000 ; fs.c:3219      LDI16 RP2,0
.org 0x38FC
    LDXI16 RP1,[RP0+2] ; fs.c:3220      LDXI16 RP1,[RP0+2]
.org 0x38FF
    ADC16 RP1,RP2 ; fs.c:3221      ADC16 RP1,RP2
.org 0x3901
    STXI16 [RP0+2],RP1 ; fs.c:3222      STXI16 [RP0+2],RP1
.org 0x3904
    POP16 RP1 ; fs.c:3223      POP16 RP1
.org 0x3906
    CALL 0x4433 ; fs.c:3224      CALL __os_copy4
.org 0x3909
    LDI16 RP0,0x0004 ; fs.c:3225      LDI16 RP0,4
.org 0x390D
    ADD16 RP0,RP3 ; fs.c:3226      ADD16 RP0,RP3
.org 0x390F
    LDI16 RP1,0x0012 ; fs.c:3227      LDI16 RP1,18
.org 0x3913
    ADD16 RP1,RP3 ; fs.c:3228      ADD16 RP1,RP3
.org 0x3915
    CALL 0x4433 ; fs.c:3229      CALL __os_copy4
.org 0x3918
    MOV16 RP0,RP1 ; fs.c:3230      MOV16 RP0,RP1
.org 0x391A
    PUSH16 RP0 ; fs.c:3231      PUSH16 RP0
.org 0x391C
    LDI16 RP0,0x8411 ; fs.c:3232      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3920
    LDI16 RP1,0x0016 ; fs.c:3233      LDI16 RP1,22
.org 0x3924
    ADD16 RP1,RP3 ; fs.c:3234      ADD16 RP1,RP3
.org 0x3926
    CALL 0x4433 ; fs.c:3235      CALL __os_copy4
.org 0x3929
    MOV16 RP0,RP1 ; fs.c:3236      MOV16 RP0,RP1
.org 0x392B
    MOV16 RP1,RP0 ; fs.c:3237      MOV16 RP1,RP0
.org 0x392D
    POP16 RP0 ; fs.c:3238      POP16 RP0
.org 0x392F
    PUSH16 RP3 ; fs.c:3239      PUSH16 RP3
.org 0x3931
    LDXI16 RP2,[RP0+2] ; fs.c:3240      LDXI16 RP2,[RP0+2]
.org 0x3934
    LDXI16 RP3,[RP1+2] ; fs.c:3241      LDXI16 RP3,[RP1+2]
.org 0x3937
    CMP16 RP2,RP3 ; fs.c:3242      CMP16 RP2,RP3
.org 0x3939
    BLO +16 ; fs.c:3243      BLO L_304
.org 0x393B
    BNE +20 ; fs.c:3244      BNE L_305
.org 0x393D
    LDXI16 RP2,[RP0+0] ; fs.c:3245      LDXI16 RP2,[RP0+0]
.org 0x3940
    LDXI16 RP3,[RP1+0] ; fs.c:3246      LDXI16 RP3,[RP1+0]
.org 0x3943
    CMP16 RP2,RP3 ; fs.c:3247      CMP16 RP2,RP3
.org 0x3945
    BLO +4 ; fs.c:3248      BLO L_304
.org 0x3947
    BNE +8 ; fs.c:3249      BNE L_305
.org 0x3949
    JR +12 ; fs.c:3250      JR L_306
.org 0x394B
    LDI16 RP0,0x0000 ; fs.c:3252      LDI16 RP0,0
.org 0x394F
    JR +10 ; fs.c:3253      JR L_307
.org 0x3951
    LDI16 RP0,0x0001 ; fs.c:3255      LDI16 RP0,1
.org 0x3955
    JR +4 ; fs.c:3256      JR L_307
.org 0x3957
    LDI16 RP0,0x0000 ; fs.c:3258      LDI16 RP0,0
.org 0x395B
    POP16 RP3 ; fs.c:3260      POP16 RP3
.org 0x395D
    OR R0,R1 ; fs.c:3261      OR R0,R1
.org 0x395F
    BEQ +38 ; fs.c:3262      BEQ L_302
.org 0x3961
    LDI16 RP0,0x0003 ; fs.c:3264      LDI16 RP0,0x0003
.org 0x3965
    MOV16 RP2,RP0 ; fs.c:3265      MOV16 RP2,RP0
.org 0x3967
    LDI16 RP0,0x001A ; fs.c:3266      LDI16 RP0,26
.org 0x396B
    ADD16 RP0,RP3 ; fs.c:3267      ADD16 RP0,RP3
.org 0x396D
    STX16 [RP0],RP2 ; fs.c:3268      STX16 [RP0],RP2
.org 0x396F
    LDI16 RP1,0x0000 ; fs.c:3269      LDI16 RP1,0
.org 0x3973
    TEST R5,R5 ; fs.c:3270      TEST R5,R5
.org 0x3975
    BPL +4 ; fs.c:3271      BPL +4
.org 0x3977
    LDI16 RP1,0xFFFF ; fs.c:3272      LDI16 RP1,65535
.org 0x397B
    STXI16 [RP0+2],RP1 ; fs.c:3273      STXI16 [RP0+2],RP1
.org 0x397E
    LDI16 RP1,0x0004 ; fs.c:3274      LDI16 RP1,4
.org 0x3982
    ADD16 RP1,RP3 ; fs.c:3275      ADD16 RP1,RP3
.org 0x3984
    CALL 0x4433 ; fs.c:3276      CALL __os_copy4
.org 0x3987
    LDI16 RP0,0x0004 ; fs.c:3281      LDI16 RP0,4
.org 0x398B
    ADD16 RP0,RP3 ; fs.c:3282      ADD16 RP0,RP3
.org 0x398D
    LDI16 RP1,0x0012 ; fs.c:3283      LDI16 RP1,18
.org 0x3991
    ADD16 RP1,RP3 ; fs.c:3284      ADD16 RP1,RP3
.org 0x3993
    CALL 0x4433 ; fs.c:3285      CALL __os_copy4
.org 0x3996
    MOV16 RP0,RP1 ; fs.c:3286      MOV16 RP0,RP1
.org 0x3998
    PUSH16 RP0 ; fs.c:3287      PUSH16 RP0
.org 0x399A
    LDI16 RP0,0x0008 ; fs.c:3288      LDI16 RP0,8
.org 0x399E
    ADD16 RP0,RP3 ; fs.c:3289      ADD16 RP0,RP3
.org 0x39A0
    LDI16 RP1,0x0016 ; fs.c:3290      LDI16 RP1,22
.org 0x39A4
    ADD16 RP1,RP3 ; fs.c:3291      ADD16 RP1,RP3
.org 0x39A6
    CALL 0x4433 ; fs.c:3292      CALL __os_copy4
.org 0x39A9
    MOV16 RP0,RP1 ; fs.c:3293      MOV16 RP0,RP1
.org 0x39AB
    MOV16 RP1,RP0 ; fs.c:3294      MOV16 RP1,RP0
.org 0x39AD
    POP16 RP0 ; fs.c:3295      POP16 RP0
.org 0x39AF
    PUSH16 RP3 ; fs.c:3296      PUSH16 RP3
.org 0x39B1
    LDXI16 RP2,[RP0+2] ; fs.c:3297      LDXI16 RP2,[RP0+2]
.org 0x39B4
    LDXI16 RP3,[RP1+2] ; fs.c:3298      LDXI16 RP3,[RP1+2]
.org 0x39B7
    CMP16 RP2,RP3 ; fs.c:3299      CMP16 RP2,RP3
.org 0x39B9
    BLO +16 ; fs.c:3300      BLO L_308
.org 0x39BB
    BNE +20 ; fs.c:3301      BNE L_309
.org 0x39BD
    LDXI16 RP2,[RP0+0] ; fs.c:3302      LDXI16 RP2,[RP0+0]
.org 0x39C0
    LDXI16 RP3,[RP1+0] ; fs.c:3303      LDXI16 RP3,[RP1+0]
.org 0x39C3
    CMP16 RP2,RP3 ; fs.c:3304      CMP16 RP2,RP3
.org 0x39C5
    BLO +4 ; fs.c:3305      BLO L_308
.org 0x39C7
    BNE +8 ; fs.c:3306      BNE L_309
.org 0x39C9
    JR +12 ; fs.c:3307      JR L_310
.org 0x39CB
    LDI16 RP0,0x0001 ; fs.c:3309      LDI16 RP0,1
.org 0x39CF
    JR +10 ; fs.c:3310      JR L_311
.org 0x39D1
    LDI16 RP0,0x0001 ; fs.c:3312      LDI16 RP0,1
.org 0x39D5
    JR +4 ; fs.c:3313      JR L_311
.org 0x39D7
    LDI16 RP0,0x0000 ; fs.c:3315      LDI16 RP0,0
.org 0x39DB
    POP16 RP3 ; fs.c:3317      POP16 RP3
.org 0x39DD
    OR R0,R1 ; fs.c:3319      OR R0,R1
.org 0x39DF
    BEQ +3 ; fs.c:3320      BEQ +3
.org 0x39E1
    JMP 0x3812 ; fs.c:3321      JMP L_291
.org 0x39E4
    LDI16 RP0,0x7205 ; fs.c:3325      LDI16 RP0,0x7205
.org 0x39E8
    JR +4 ; fs.c:3326      JR L_281
.org 0x39EA
    LDI16 RP0,0x0000 ; fs.c:3328      LDI16 RP0,0
.org 0x39EE
    LDI16 RP1,0x001E ; fs.c:3330      LDI16 RP1,30
.org 0x39F2
    ADD16 RP3,RP1 ; fs.c:3331      ADD16 RP3,RP1
.org 0x39F4
    RET ; fs.c:3332      RET
.org 0x39F5
    LDI16 RP1,0x0026 ; fs.c:3336      LDI16 RP1,38
.org 0x39F9
    SUB16 RP3,RP1 ; fs.c:3337      SUB16 RP3,RP1
.org 0x39FB
    LDI16 RP1,0xA000 ; fs.c:3338      LDI16 RP1,0xA000
.org 0x39FF
    CMP16 RP3,RP1 ; fs.c:3339      CMP16 RP3,RP1
.org 0x3A01
    BHS +3 ; fs.c:3340      BHS +3
.org 0x3A03
    JMP 0x4430 ; fs.c:3341      JMP __frame_fault
.org 0x3A06
    LDS16 RP0,[SP+4] ; fs.c:3342      LDS16 RP0,[SP+4]
.org 0x3A09
    STXI16 [RP3+0],RP0 ; fs.c:3343      STXI16 [RP3+0],RP0
.org 0x3A0C
    LDS16 RP0,[SP+2] ; fs.c:3344      LDS16 RP0,[SP+2]
.org 0x3A0F
    STXI16 [RP3+2],RP0 ; fs.c:3345      STXI16 [RP3+2],RP0
.org 0x3A12
    LDI16 RP0,0x0000 ; fs.c:3349      LDI16 RP0,0x0000
.org 0x3A16
    MOV16 RP2,RP0 ; fs.c:3350      MOV16 RP2,RP0
.org 0x3A18
    LDI16 RP0,0x000E ; fs.c:3351      LDI16 RP0,14
.org 0x3A1C
    ADD16 RP0,RP3 ; fs.c:3352      ADD16 RP0,RP3
.org 0x3A1E
    STX16 [RP0],RP2 ; fs.c:3353      STX16 [RP0],RP2
.org 0x3A20
    LDI16 RP1,0x0000 ; fs.c:3354      LDI16 RP1,0
.org 0x3A24
    TEST R5,R5 ; fs.c:3355      TEST R5,R5
.org 0x3A26
    BPL +4 ; fs.c:3356      BPL +4
.org 0x3A28
    LDI16 RP1,0xFFFF ; fs.c:3357      LDI16 RP1,65535
.org 0x3A2C
    STXI16 [RP0+2],RP1 ; fs.c:3358      STXI16 [RP0+2],RP1
.org 0x3A2F
    LDI16 RP1,0x0008 ; fs.c:3359      LDI16 RP1,8
.org 0x3A33
    ADD16 RP1,RP3 ; fs.c:3360      ADD16 RP1,RP3
.org 0x3A35
    CALL 0x4433 ; fs.c:3361      CALL __os_copy4
.org 0x3A38
    MOV16 RP0,RP3 ; fs.c:3366      MOV16 RP0,RP3
.org 0x3A3A
    LDI16 RP1,0x000E ; fs.c:3367      LDI16 RP1,14
.org 0x3A3E
    ADD16 RP1,RP3 ; fs.c:3368      ADD16 RP1,RP3
.org 0x3A40
    CALL 0x4433 ; fs.c:3369      CALL __os_copy4
.org 0x3A43
    MOV16 RP0,RP1 ; fs.c:3370      MOV16 RP0,RP1
.org 0x3A45
    LDI R4,0x00 ; fs.c:3371      LDI R4,0
.org 0x3A48
    LDXI16 RP1,[RP0+0] ; fs.c:3372      LDXI16 RP1,[RP0+0]
.org 0x3A4B
    OR R4,R2 ; fs.c:3373      OR R4,R2
.org 0x3A4D
    OR R4,R3 ; fs.c:3374      OR R4,R3
.org 0x3A4F
    LDXI16 RP1,[RP0+2] ; fs.c:3375      LDXI16 RP1,[RP0+2]
.org 0x3A52
    OR R4,R2 ; fs.c:3376      OR R4,R2
.org 0x3A54
    OR R4,R3 ; fs.c:3377      OR R4,R3
.org 0x3A56
    TEST R4,R4 ; fs.c:3378      TEST R4,R4
.org 0x3A58
    LDI16 RP0,0x0000 ; fs.c:3379      LDI16 RP0,0
.org 0x3A5C
    BEQ +2 ; fs.c:3380      BEQ +2
.org 0x3A5E
    INC16 RP0 ; fs.c:3381      INC16 RP0
.org 0x3A60
    OR R0,R1 ; fs.c:3382      OR R0,R1
.org 0x3A62
    BEQ +97 ; fs.c:3383      BEQ L_322
.org 0x3A64
    MOV16 RP0,RP3 ; fs.c:3385      MOV16 RP0,RP3
.org 0x3A66
    LDI16 RP1,0x0012 ; fs.c:3386      LDI16 RP1,18
.org 0x3A6A
    ADD16 RP1,RP3 ; fs.c:3387      ADD16 RP1,RP3
.org 0x3A6C
    CALL 0x4433 ; fs.c:3388      CALL __os_copy4
.org 0x3A6F
    MOV16 RP0,RP1 ; fs.c:3389      MOV16 RP0,RP1
.org 0x3A71
    PUSH16 RP0 ; fs.c:3390      PUSH16 RP0
.org 0x3A73
    LDI16 RP0,0x0016 ; fs.c:3391      LDI16 RP0,22
.org 0x3A77
    ADD16 RP0,RP3 ; fs.c:3392      ADD16 RP0,RP3
.org 0x3A79
    LDI16 RP1,0xFFFF ; fs.c:3393      LDI16 RP1,0xFFFF
.org 0x3A7D
    STXI16 [RP0+0],RP1 ; fs.c:3394      STXI16 [RP0+0],RP1
.org 0x3A80
    LDI16 RP1,0x0FFF ; fs.c:3395      LDI16 RP1,0x0FFF
.org 0x3A84
    STXI16 [RP0+2],RP1 ; fs.c:3396      STXI16 [RP0+2],RP1
.org 0x3A87
    MOV16 RP1,RP0 ; fs.c:3397      MOV16 RP1,RP0
.org 0x3A89
    POP16 RP0 ; fs.c:3398      POP16 RP0
.org 0x3A8B
    PUSH16 RP3 ; fs.c:3399      PUSH16 RP3
.org 0x3A8D
    LDXI16 RP2,[RP0+2] ; fs.c:3400      LDXI16 RP2,[RP0+2]
.org 0x3A90
    LDXI16 RP3,[RP1+2] ; fs.c:3401      LDXI16 RP3,[RP1+2]
.org 0x3A93
    CMP16 RP2,RP3 ; fs.c:3402      CMP16 RP2,RP3
.org 0x3A95
    BLO +16 ; fs.c:3403      BLO L_324
.org 0x3A97
    BNE +20 ; fs.c:3404      BNE L_325
.org 0x3A99
    LDXI16 RP2,[RP0+0] ; fs.c:3405      LDXI16 RP2,[RP0+0]
.org 0x3A9C
    LDXI16 RP3,[RP1+0] ; fs.c:3406      LDXI16 RP3,[RP1+0]
.org 0x3A9F
    CMP16 RP2,RP3 ; fs.c:3407      CMP16 RP2,RP3
.org 0x3AA1
    BLO +4 ; fs.c:3408      BLO L_324
.org 0x3AA3
    BNE +8 ; fs.c:3409      BNE L_325
.org 0x3AA5
    JR +12 ; fs.c:3410      JR L_326
.org 0x3AA7
    LDI16 RP0,0x0001 ; fs.c:3412      LDI16 RP0,1
.org 0x3AAB
    JR +10 ; fs.c:3413      JR L_327
.org 0x3AAD
    LDI16 RP0,0x0001 ; fs.c:3415      LDI16 RP0,1
.org 0x3AB1
    JR +4 ; fs.c:3416      JR L_327
.org 0x3AB3
    LDI16 RP0,0x0000 ; fs.c:3418      LDI16 RP0,0
.org 0x3AB7
    POP16 RP3 ; fs.c:3420      POP16 RP3
.org 0x3AB9
    OR R0,R1 ; fs.c:3421      OR R0,R1
.org 0x3ABB
    LDI16 RP0,0x0000 ; fs.c:3422      LDI16 RP0,0
.org 0x3ABF
    BEQ +2 ; fs.c:3423      BEQ +2
.org 0x3AC1
    INC16 RP0 ; fs.c:3424      INC16 RP0
.org 0x3AC3
    JR +4 ; fs.c:3425      JR L_323
.org 0x3AC5
    LDI16 RP0,0x0000 ; fs.c:3427      LDI16 RP0,0
.org 0x3AC9
    OR R0,R1 ; fs.c:3429      OR R0,R1
.org 0x3ACB
    BNE +3 ; fs.c:3430      BNE +3
.org 0x3ACD
    JMP 0x3CA8 ; fs.c:3431      JMP L_321
.org 0x3AD0
    LDI16 RP0,0x0008 ; fs.c:3433      LDI16 RP0,8
.org 0x3AD4
    ADD16 RP0,RP3 ; fs.c:3434      ADD16 RP0,RP3
.org 0x3AD6
    PUSH16 RP0 ; fs.c:3435      PUSH16 RP0
.org 0x3AD8
    LDI16 RP1,0x001A ; fs.c:3436      LDI16 RP1,26
.org 0x3ADC
    ADD16 RP1,RP3 ; fs.c:3437      ADD16 RP1,RP3
.org 0x3ADE
    CALL 0x4433 ; fs.c:3438      CALL __os_copy4
.org 0x3AE1
    MOV16 RP0,RP1 ; fs.c:3439      MOV16 RP0,RP1
.org 0x3AE3
    LDI16 RP2,0x0001 ; fs.c:3440      LDI16 RP2,1
.org 0x3AE7
    LDXI16 RP1,[RP0+0] ; fs.c:3441      LDXI16 RP1,[RP0+0]
.org 0x3AEA
    ADD16 RP1,RP2 ; fs.c:3442      ADD16 RP1,RP2
.org 0x3AEC
    STXI16 [RP0+0],RP1 ; fs.c:3443      STXI16 [RP0+0],RP1
.org 0x3AEF
    LDI16 RP2,0x0000 ; fs.c:3444      LDI16 RP2,0
.org 0x3AF3
    LDXI16 RP1,[RP0+2] ; fs.c:3445      LDXI16 RP1,[RP0+2]
.org 0x3AF6
    ADC16 RP1,RP2 ; fs.c:3446      ADC16 RP1,RP2
.org 0x3AF8
    STXI16 [RP0+2],RP1 ; fs.c:3447      STXI16 [RP0+2],RP1
.org 0x3AFB
    POP16 RP1 ; fs.c:3448      POP16 RP1
.org 0x3AFD
    CALL 0x4433 ; fs.c:3449      CALL __os_copy4
.org 0x3B00
    PUSH16 RP0 ; fs.c:3450      PUSH16 RP0
.org 0x3B02
    LDI16 RP0,0x8411 ; fs.c:3451      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3B06
    LDI16 RP1,0x001E ; fs.c:3452      LDI16 RP1,30
.org 0x3B0A
    ADD16 RP1,RP3 ; fs.c:3453      ADD16 RP1,RP3
.org 0x3B0C
    CALL 0x4433 ; fs.c:3454      CALL __os_copy4
.org 0x3B0F
    MOV16 RP0,RP1 ; fs.c:3455      MOV16 RP0,RP1
.org 0x3B11
    MOV16 RP1,RP0 ; fs.c:3456      MOV16 RP1,RP0
.org 0x3B13
    POP16 RP0 ; fs.c:3457      POP16 RP0
.org 0x3B15
    PUSH16 RP3 ; fs.c:3458      PUSH16 RP3
.org 0x3B17
    LDXI16 RP2,[RP0+2] ; fs.c:3459      LDXI16 RP2,[RP0+2]
.org 0x3B1A
    LDXI16 RP3,[RP1+2] ; fs.c:3460      LDXI16 RP3,[RP1+2]
.org 0x3B1D
    CMP16 RP2,RP3 ; fs.c:3461      CMP16 RP2,RP3
.org 0x3B1F
    BLO +16 ; fs.c:3462      BLO L_331
.org 0x3B21
    BNE +20 ; fs.c:3463      BNE L_332
.org 0x3B23
    LDXI16 RP2,[RP0+0] ; fs.c:3464      LDXI16 RP2,[RP0+0]
.org 0x3B26
    LDXI16 RP3,[RP1+0] ; fs.c:3465      LDXI16 RP3,[RP1+0]
.org 0x3B29
    CMP16 RP2,RP3 ; fs.c:3466      CMP16 RP2,RP3
.org 0x3B2B
    BLO +4 ; fs.c:3467      BLO L_331
.org 0x3B2D
    BNE +8 ; fs.c:3468      BNE L_332
.org 0x3B2F
    JR +12 ; fs.c:3469      JR L_333
.org 0x3B31
    LDI16 RP0,0x0000 ; fs.c:3471      LDI16 RP0,0
.org 0x3B35
    JR +10 ; fs.c:3472      JR L_334
.org 0x3B37
    LDI16 RP0,0x0001 ; fs.c:3474      LDI16 RP0,1
.org 0x3B3B
    JR +4 ; fs.c:3475      JR L_334
.org 0x3B3D
    LDI16 RP0,0x0000 ; fs.c:3477      LDI16 RP0,0
.org 0x3B41
    POP16 RP3 ; fs.c:3479      POP16 RP3
.org 0x3B43
    OR R0,R1 ; fs.c:3480      OR R0,R1
.org 0x3B45
    BEQ +7 ; fs.c:3481      BEQ L_329
.org 0x3B47
    LDI16 RP0,0x7202 ; fs.c:3483      LDI16 RP0,0x7202
.org 0x3B4B
    JMP 0x3CB2 ; fs.c:3484      JMP L_312
.org 0x3B4E
    MOV16 RP0,RP3 ; fs.c:3487      MOV16 RP0,RP3
.org 0x3B50
    LDI16 RP1,0x001A ; fs.c:3488      LDI16 RP1,26
.org 0x3B54
    ADD16 RP1,RP3 ; fs.c:3489      ADD16 RP1,RP3
.org 0x3B56
    CALL 0x4433 ; fs.c:3490      CALL __os_copy4
.org 0x3B59
    MOV16 RP0,RP1 ; fs.c:3491      MOV16 RP0,RP1
.org 0x3B5B
    LDXI16 RP1,[RP0+0] ; fs.c:3492      LDXI16 RP1,[RP0+0]
.org 0x3B5E
    PUSH16 RP1 ; fs.c:3493      PUSH16 RP1
.org 0x3B60
    LDXI16 RP1,[RP0+2] ; fs.c:3494      LDXI16 RP1,[RP0+2]
.org 0x3B63
    PUSH16 RP1 ; fs.c:3495      PUSH16 RP1
.org 0x3B65
    LDI16 RP0,0x0004 ; fs.c:3496      LDI16 RP0,4
.org 0x3B69
    ADD16 RP0,RP3 ; fs.c:3497      ADD16 RP0,RP3
.org 0x3B6B
    PUSH16 RP0 ; fs.c:3498      PUSH16 RP0
.org 0x3B6D
    CALL 0x2F36 ; fs.c:3499      CALL c_6661745F676574
.org 0x3B70
    ADJSP +6 ; fs.c:3500      ADJSP +6
.org 0x3B72
    STXI16 [RP3+12],RP0 ; fs.c:3501      STXI16 [RP3+12],RP0
.org 0x3B75
    LDXI16 RP0,[RP3+12] ; fs.c:3502      LDXI16 RP0,[RP3+12]
.org 0x3B78
    OR R0,R1 ; fs.c:3503      OR R0,R1
.org 0x3B7A
    BEQ +6 ; fs.c:3504      BEQ L_335
.org 0x3B7C
    LDXI16 RP0,[RP3+12] ; fs.c:3506      LDXI16 RP0,[RP3+12]
.org 0x3B7F
    JMP 0x3CB2 ; fs.c:3507      JMP L_312
.org 0x3B82
    LDI16 RP0,0x0004 ; fs.c:3509      LDI16 RP0,4
.org 0x3B86
    ADD16 RP0,RP3 ; fs.c:3510      ADD16 RP0,RP3
.org 0x3B88
    LDI16 RP1,0x001A ; fs.c:3511      LDI16 RP1,26
.org 0x3B8C
    ADD16 RP1,RP3 ; fs.c:3512      ADD16 RP1,RP3
.org 0x3B8E
    CALL 0x4433 ; fs.c:3513      CALL __os_copy4
.org 0x3B91
    MOV16 RP0,RP1 ; fs.c:3514      MOV16 RP0,RP1
.org 0x3B93
    LDI R4,0x00 ; fs.c:3515      LDI R4,0
.org 0x3B96
    LDXI16 RP1,[RP0+0] ; fs.c:3516      LDXI16 RP1,[RP0+0]
.org 0x3B99
    OR R4,R2 ; fs.c:3517      OR R4,R2
.org 0x3B9B
    OR R4,R3 ; fs.c:3518      OR R4,R3
.org 0x3B9D
    LDXI16 RP1,[RP0+2] ; fs.c:3519      LDXI16 RP1,[RP0+2]
.org 0x3BA0
    OR R4,R2 ; fs.c:3520      OR R4,R2
.org 0x3BA2
    OR R4,R3 ; fs.c:3521      OR R4,R3
.org 0x3BA4
    TEST R4,R4 ; fs.c:3522      TEST R4,R4
.org 0x3BA6
    LDI16 RP0,0x0000 ; fs.c:3523      LDI16 RP0,0
.org 0x3BAA
    BNE +2 ; fs.c:3524      BNE +2
.org 0x3BAC
    INC16 RP0 ; fs.c:3525      INC16 RP0
.org 0x3BAE
    OR R0,R1 ; fs.c:3526      OR R0,R1
.org 0x3BB0
    BEQ +7 ; fs.c:3527      BEQ L_337
.org 0x3BB2
    LDI16 RP0,0x7202 ; fs.c:3529      LDI16 RP0,0x7202
.org 0x3BB6
    JMP 0x3CB2 ; fs.c:3530      JMP L_312
.org 0x3BB9
    MOV16 RP0,RP3 ; fs.c:3533      MOV16 RP0,RP3
.org 0x3BBB
    LDI16 RP1,0x001A ; fs.c:3534      LDI16 RP1,26
.org 0x3BBF
    ADD16 RP1,RP3 ; fs.c:3535      ADD16 RP1,RP3
.org 0x3BC1
    CALL 0x4433 ; fs.c:3536      CALL __os_copy4
.org 0x3BC4
    MOV16 RP0,RP1 ; fs.c:3537      MOV16 RP0,RP1
.org 0x3BC6
    LDXI16 RP1,[RP0+0] ; fs.c:3538      LDXI16 RP1,[RP0+0]
.org 0x3BC9
    PUSH16 RP1 ; fs.c:3539      PUSH16 RP1
.org 0x3BCB
    LDXI16 RP1,[RP0+2] ; fs.c:3540      LDXI16 RP1,[RP0+2]
.org 0x3BCE
    PUSH16 RP1 ; fs.c:3541      PUSH16 RP1
.org 0x3BD0
    LDI16 RP0,0x0004 ; fs.c:3542      LDI16 RP0,4
.org 0x3BD4
    ADD16 RP0,RP3 ; fs.c:3543      ADD16 RP0,RP3
.org 0x3BD6
    LDI16 RP1,0x001E ; fs.c:3544      LDI16 RP1,30
.org 0x3BDA
    ADD16 RP1,RP3 ; fs.c:3545      ADD16 RP1,RP3
.org 0x3BDC
    CALL 0x4433 ; fs.c:3546      CALL __os_copy4
.org 0x3BDF
    MOV16 RP0,RP1 ; fs.c:3547      MOV16 RP0,RP1
.org 0x3BE1
    LDXI16 RP1,[RP0+0] ; fs.c:3548      LDXI16 RP1,[RP0+0]
.org 0x3BE4
    PUSH16 RP1 ; fs.c:3549      PUSH16 RP1
.org 0x3BE6
    LDXI16 RP1,[RP0+2] ; fs.c:3550      LDXI16 RP1,[RP0+2]
.org 0x3BE9
    PUSH16 RP1 ; fs.c:3551      PUSH16 RP1
.org 0x3BEB
    LDI16 RP0,0x0000 ; fs.c:3552      LDI16 RP0,0x0000
.org 0x3BEF
    MOV16 RP2,RP0 ; fs.c:3553      MOV16 RP2,RP0
.org 0x3BF1
    LDI16 RP0,0x0022 ; fs.c:3554      LDI16 RP0,34
.org 0x3BF5
    ADD16 RP0,RP3 ; fs.c:3555      ADD16 RP0,RP3
.org 0x3BF7
    STX16 [RP0],RP2 ; fs.c:3556      STX16 [RP0],RP2
.org 0x3BF9
    LDI16 RP1,0x0000 ; fs.c:3557      LDI16 RP1,0
.org 0x3BFD
    TEST R5,R5 ; fs.c:3558      TEST R5,R5
.org 0x3BFF
    BPL +4 ; fs.c:3559      BPL +4
.org 0x3C01
    LDI16 RP1,0xFFFF ; fs.c:3560      LDI16 RP1,65535
.org 0x3C05
    STXI16 [RP0+2],RP1 ; fs.c:3561      STXI16 [RP0+2],RP1
.org 0x3C08
    LDXI16 RP1,[RP0+0] ; fs.c:3562      LDXI16 RP1,[RP0+0]
.org 0x3C0B
    PUSH16 RP1 ; fs.c:3563      PUSH16 RP1
.org 0x3C0D
    LDXI16 RP1,[RP0+2] ; fs.c:3564      LDXI16 RP1,[RP0+2]
.org 0x3C10
    PUSH16 RP1 ; fs.c:3565      PUSH16 RP1
.org 0x3C12
    CALL 0x317D ; fs.c:3566      CALL c_6661745F736574
.org 0x3C15
    ADJSP +12 ; fs.c:3567      ADJSP +12
.org 0x3C17
    STXI16 [RP3+12],RP0 ; fs.c:3568      STXI16 [RP3+12],RP0
.org 0x3C1A
    LDXI16 RP0,[RP3+12] ; fs.c:3569      LDXI16 RP0,[RP3+12]
.org 0x3C1D
    OR R0,R1 ; fs.c:3570      OR R0,R1
.org 0x3C1F
    BEQ +6 ; fs.c:3571      BEQ L_339
.org 0x3C21
    LDXI16 RP0,[RP3+12] ; fs.c:3573      LDXI16 RP0,[RP3+12]
.org 0x3C24
    JMP 0x3CB2 ; fs.c:3574      JMP L_312
.org 0x3C27
    MOV16 RP0,RP3 ; fs.c:3576      MOV16 RP0,RP3
.org 0x3C29
    LDI16 RP1,0x001A ; fs.c:3577      LDI16 RP1,26
.org 0x3C2D
    ADD16 RP1,RP3 ; fs.c:3578      ADD16 RP1,RP3
.org 0x3C2F
    CALL 0x4433 ; fs.c:3579      CALL __os_copy4
.org 0x3C32
    MOV16 RP0,RP1 ; fs.c:3580      MOV16 RP0,RP1
.org 0x3C34
    PUSH16 RP0 ; fs.c:3581      PUSH16 RP0
.org 0x3C36
    LDI16 RP0,0x8421 ; fs.c:3582      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3C3A
    LDI16 RP1,0x001E ; fs.c:3583      LDI16 RP1,30
.org 0x3C3E
    ADD16 RP1,RP3 ; fs.c:3584      ADD16 RP1,RP3
.org 0x3C40
    CALL 0x4433 ; fs.c:3585      CALL __os_copy4
.org 0x3C43
    MOV16 RP0,RP1 ; fs.c:3586      MOV16 RP0,RP1
.org 0x3C45
    MOV16 RP1,RP0 ; fs.c:3587      MOV16 RP1,RP0
.org 0x3C47
    POP16 RP0 ; fs.c:3588      POP16 RP0
.org 0x3C49
    PUSH16 RP3 ; fs.c:3589      PUSH16 RP3
.org 0x3C4B
    LDXI16 RP2,[RP0+2] ; fs.c:3590      LDXI16 RP2,[RP0+2]
.org 0x3C4E
    LDXI16 RP3,[RP1+2] ; fs.c:3591      LDXI16 RP3,[RP1+2]
.org 0x3C51
    CMP16 RP2,RP3 ; fs.c:3592      CMP16 RP2,RP3
.org 0x3C53
    BLO +16 ; fs.c:3593      BLO L_343
.org 0x3C55
    BNE +20 ; fs.c:3594      BNE L_344
.org 0x3C57
    LDXI16 RP2,[RP0+0] ; fs.c:3595      LDXI16 RP2,[RP0+0]
.org 0x3C5A
    LDXI16 RP3,[RP1+0] ; fs.c:3596      LDXI16 RP3,[RP1+0]
.org 0x3C5D
    CMP16 RP2,RP3 ; fs.c:3597      CMP16 RP2,RP3
.org 0x3C5F
    BLO +4 ; fs.c:3598      BLO L_343
.org 0x3C61
    BNE +8 ; fs.c:3599      BNE L_344
.org 0x3C63
    JR +12 ; fs.c:3600      JR L_345
.org 0x3C65
    LDI16 RP0,0x0001 ; fs.c:3602      LDI16 RP0,1
.org 0x3C69
    JR +10 ; fs.c:3603      JR L_346
.org 0x3C6B
    LDI16 RP0,0x0000 ; fs.c:3605      LDI16 RP0,0
.org 0x3C6F
    JR +4 ; fs.c:3606      JR L_346
.org 0x3C71
    LDI16 RP0,0x0000 ; fs.c:3608      LDI16 RP0,0
.org 0x3C75
    POP16 RP3 ; fs.c:3610      POP16 RP3
.org 0x3C77
    OR R0,R1 ; fs.c:3611      OR R0,R1
.org 0x3C79
    BEQ +20 ; fs.c:3612      BEQ L_341
.org 0x3C7B
    MOV16 RP0,RP3 ; fs.c:3614      MOV16 RP0,RP3
.org 0x3C7D
    LDI16 RP1,0x0022 ; fs.c:3615      LDI16 RP1,34
.org 0x3C81
    ADD16 RP1,RP3 ; fs.c:3616      ADD16 RP1,RP3
.org 0x3C83
    CALL 0x4433 ; fs.c:3617      CALL __os_copy4
.org 0x3C86
    MOV16 RP0,RP1 ; fs.c:3618      MOV16 RP0,RP1
.org 0x3C88
    LDI16 RP1,0x8421 ; fs.c:3619      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x3C8C
    CALL 0x4433 ; fs.c:3620      CALL __os_copy4
.org 0x3C8F
    LDI16 RP0,0x0004 ; fs.c:3622      LDI16 RP0,4
.org 0x3C93
    ADD16 RP0,RP3 ; fs.c:3623      ADD16 RP0,RP3
.org 0x3C95
    LDI16 RP1,0x001A ; fs.c:3624      LDI16 RP1,26
.org 0x3C99
    ADD16 RP1,RP3 ; fs.c:3625      ADD16 RP1,RP3
.org 0x3C9B
    CALL 0x4433 ; fs.c:3626      CALL __os_copy4
.org 0x3C9E
    MOV16 RP0,RP1 ; fs.c:3627      MOV16 RP0,RP1
.org 0x3CA0
    MOV16 RP1,RP3 ; fs.c:3628      MOV16 RP1,RP3
.org 0x3CA2
    CALL 0x4433 ; fs.c:3629      CALL __os_copy4
.org 0x3CA5
    JMP 0x3A38 ; fs.c:3633      JMP L_319
.org 0x3CA8
    LDI16 RP0,0x0000 ; fs.c:3637      LDI16 RP0,0x0000
.org 0x3CAC
    JR +4 ; fs.c:3638      JR L_312
.org 0x3CAE
    LDI16 RP0,0x0000 ; fs.c:3640      LDI16 RP0,0
.org 0x3CB2
    LDI16 RP1,0x0026 ; fs.c:3642      LDI16 RP1,38
.org 0x3CB6
    ADD16 RP3,RP1 ; fs.c:3643      ADD16 RP3,RP1
.org 0x3CB8
    RET ; fs.c:3644      RET
.org 0x3CB9
    LDI16 RP1,0x000C ; fs.c:3648      LDI16 RP1,12
.org 0x3CBD
    SUB16 RP3,RP1 ; fs.c:3649      SUB16 RP3,RP1
.org 0x3CBF
    LDI16 RP1,0xA000 ; fs.c:3650      LDI16 RP1,0xA000
.org 0x3CC3
    CMP16 RP3,RP1 ; fs.c:3651      CMP16 RP3,RP1
.org 0x3CC5
    BHS +3 ; fs.c:3652      BHS +3
.org 0x3CC7
    JMP 0x4430 ; fs.c:3653      JMP __frame_fault
.org 0x3CCA
    LD R0,[0x8410] ; fs.c:3657      LD R0,[c_77726974655F6C6F636B6564]
.org 0x3CCE
    LDI R1,0x00 ; fs.c:3658      LDI R1,0
.org 0x3CD1
    OR R0,R1 ; fs.c:3659      OR R0,R1
.org 0x3CD3
    BEQ +7 ; fs.c:3660      BEQ L_351
.org 0x3CD5
    LDI16 RP0,0x7206 ; fs.c:3662      LDI16 RP0,0x7206
.org 0x3CD9
    JMP 0x3DAC ; fs.c:3663      JMP L_347
.org 0x3CDC
    LDI16 RP0,0x8425 ; fs.c:3666      LDI16 RP0,g_info_lba_1045
.org 0x3CE0
    LDI16 RP1,0x0008 ; fs.c:3667      LDI16 RP1,8
.org 0x3CE4
    ADD16 RP1,RP3 ; fs.c:3668      ADD16 RP1,RP3
.org 0x3CE6
    CALL 0x4433 ; fs.c:3669      CALL __os_copy4
.org 0x3CE9
    MOV16 RP0,RP1 ; fs.c:3670      MOV16 RP0,RP1
.org 0x3CEB
    LDXI16 RP1,[RP0+0] ; fs.c:3671      LDXI16 RP1,[RP0+0]
.org 0x3CEE
    PUSH16 RP1 ; fs.c:3672      PUSH16 RP1
.org 0x3CF0
    LDXI16 RP1,[RP0+2] ; fs.c:3673      LDXI16 RP1,[RP0+2]
.org 0x3CF3
    PUSH16 RP1 ; fs.c:3674      PUSH16 RP1
.org 0x3CF5
    LDI16 RP0,0x0000 ; fs.c:3675      LDI16 RP0,0x0000
.org 0x3CF9
    LDI R1,0x00 ; fs.c:3676      LDI R1,0
.org 0x3CFC
    PUSH16 RP0 ; fs.c:3677      PUSH16 RP0
.org 0x3CFE
    CALL 0x41E0 ; fs.c:3678      CALL fn_info_106
.org 0x3D01
    ADJSP +6 ; fs.c:3679      ADJSP +6
.org 0x3D03
    STXI16 [RP3+0],RP0 ; fs.c:3680      STXI16 [RP3+0],RP0
.org 0x3D06
    LDXI16 RP0,[RP3+0] ; fs.c:3681      LDXI16 RP0,[RP3+0]
.org 0x3D09
    OR R0,R1 ; fs.c:3682      OR R0,R1
.org 0x3D0B
    BEQ +6 ; fs.c:3683      BEQ L_353
.org 0x3D0D
    LDXI16 RP0,[RP3+0] ; fs.c:3685      LDXI16 RP0,[RP3+0]
.org 0x3D10
    JMP 0x3DAC ; fs.c:3686      JMP L_347
.org 0x3D13
    LDI16 RP0,0x8429 ; fs.c:3688      LDI16 RP0,g_backup_info_1049
.org 0x3D17
    LDI16 RP1,0x0008 ; fs.c:3689      LDI16 RP1,8
.org 0x3D1B
    ADD16 RP1,RP3 ; fs.c:3690      ADD16 RP1,RP3
.org 0x3D1D
    CALL 0x4433 ; fs.c:3691      CALL __os_copy4
.org 0x3D20
    MOV16 RP0,RP1 ; fs.c:3692      MOV16 RP0,RP1
.org 0x3D22
    LDXI16 RP1,[RP0+0] ; fs.c:3693      LDXI16 RP1,[RP0+0]
.org 0x3D25
    PUSH16 RP1 ; fs.c:3694      PUSH16 RP1
.org 0x3D27
    LDXI16 RP1,[RP0+2] ; fs.c:3695      LDXI16 RP1,[RP0+2]
.org 0x3D2A
    PUSH16 RP1 ; fs.c:3696      PUSH16 RP1
.org 0x3D2C
    LDI16 RP0,0x0000 ; fs.c:3697      LDI16 RP0,0x0000
.org 0x3D30
    LDI R1,0x00 ; fs.c:3698      LDI R1,0
.org 0x3D33
    PUSH16 RP0 ; fs.c:3699      PUSH16 RP0
.org 0x3D35
    CALL 0x41E0 ; fs.c:3700      CALL fn_info_106
.org 0x3D38
    ADJSP +6 ; fs.c:3701      ADJSP +6
.org 0x3D3A
    STXI16 [RP3+0],RP0 ; fs.c:3702      STXI16 [RP3+0],RP0
.org 0x3D3D
    LDXI16 RP0,[RP3+0] ; fs.c:3703      LDXI16 RP0,[RP3+0]
.org 0x3D40
    OR R0,R1 ; fs.c:3704      OR R0,R1
.org 0x3D42
    BEQ +5 ; fs.c:3705      BEQ L_355
.org 0x3D44
    LDXI16 RP0,[RP3+0] ; fs.c:3707      LDXI16 RP0,[RP3+0]
.org 0x3D47
    JR +99 ; fs.c:3708      JR L_347
.org 0x3D49
    LDI16 RP0,0x8425 ; fs.c:3711      LDI16 RP0,g_info_lba_1045
.org 0x3D4D
    LDI16 RP1,0x0008 ; fs.c:3712      LDI16 RP1,8
.org 0x3D51
    ADD16 RP1,RP3 ; fs.c:3713      ADD16 RP1,RP3
.org 0x3D53
    CALL 0x4433 ; fs.c:3714      CALL __os_copy4
.org 0x3D56
    MOV16 RP0,RP1 ; fs.c:3715      MOV16 RP0,RP1
.org 0x3D58
    LDXI16 RP1,[RP0+0] ; fs.c:3716      LDXI16 RP1,[RP0+0]
.org 0x3D5B
    PUSH16 RP1 ; fs.c:3717      PUSH16 RP1
.org 0x3D5D
    LDXI16 RP1,[RP0+2] ; fs.c:3718      LDXI16 RP1,[RP0+2]
.org 0x3D60
    PUSH16 RP1 ; fs.c:3719      PUSH16 RP1
.org 0x3D62
    LDI16 RP0,0x0001 ; fs.c:3720      LDI16 RP0,0x0001
.org 0x3D66
    LDI R1,0x00 ; fs.c:3721      LDI R1,0
.org 0x3D69
    PUSH16 RP0 ; fs.c:3722      PUSH16 RP0
.org 0x3D6B
    CALL 0x41E0 ; fs.c:3723      CALL fn_info_106
.org 0x3D6E
    ADJSP +6 ; fs.c:3724      ADJSP +6
.org 0x3D70
    STXI16 [RP3+0],RP0 ; fs.c:3725      STXI16 [RP3+0],RP0
.org 0x3D73
    LDXI16 RP0,[RP3+0] ; fs.c:3726      LDXI16 RP0,[RP3+0]
.org 0x3D76
    OR R0,R1 ; fs.c:3727      OR R0,R1
.org 0x3D78
    BEQ +5 ; fs.c:3728      BEQ L_357
.org 0x3D7A
    LDXI16 RP0,[RP3+0] ; fs.c:3730      LDXI16 RP0,[RP3+0]
.org 0x3D7D
    JR +45 ; fs.c:3731      JR L_347
.org 0x3D7F
    LDI16 RP0,0x8429 ; fs.c:3733      LDI16 RP0,g_backup_info_1049
.org 0x3D83
    LDI16 RP1,0x0008 ; fs.c:3734      LDI16 RP1,8
.org 0x3D87
    ADD16 RP1,RP3 ; fs.c:3735      ADD16 RP1,RP3
.org 0x3D89
    CALL 0x4433 ; fs.c:3736      CALL __os_copy4
.org 0x3D8C
    MOV16 RP0,RP1 ; fs.c:3737      MOV16 RP0,RP1
.org 0x3D8E
    LDXI16 RP1,[RP0+0] ; fs.c:3738      LDXI16 RP1,[RP0+0]
.org 0x3D91
    PUSH16 RP1 ; fs.c:3739      PUSH16 RP1
.org 0x3D93
    LDXI16 RP1,[RP0+2] ; fs.c:3740      LDXI16 RP1,[RP0+2]
.org 0x3D96
    PUSH16 RP1 ; fs.c:3741      PUSH16 RP1
.org 0x3D98
    LDI16 RP0,0x0001 ; fs.c:3742      LDI16 RP0,0x0001
.org 0x3D9C
    LDI R1,0x00 ; fs.c:3743      LDI R1,0
.org 0x3D9F
    PUSH16 RP0 ; fs.c:3744      PUSH16 RP0
.org 0x3DA1
    CALL 0x41E0 ; fs.c:3745      CALL fn_info_106
.org 0x3DA4
    ADJSP +6 ; fs.c:3746      ADJSP +6
.org 0x3DA6
    JR +4 ; fs.c:3747      JR L_347
.org 0x3DA8
    LDI16 RP0,0x0000 ; fs.c:3749      LDI16 RP0,0
.org 0x3DAC
    LDI16 RP1,0x000C ; fs.c:3751      LDI16 RP1,12
.org 0x3DB0
    ADD16 RP3,RP1 ; fs.c:3752      ADD16 RP3,RP1
.org 0x3DB2
    RET ; fs.c:3753      RET
.org 0x3DB3
    LDI16 RP1,0x000E ; fs.c:3757      LDI16 RP1,14
.org 0x3DB7
    SUB16 RP3,RP1 ; fs.c:3758      SUB16 RP3,RP1
.org 0x3DB9
    LDI16 RP1,0xA000 ; fs.c:3759      LDI16 RP1,0xA000
.org 0x3DBD
    CMP16 RP3,RP1 ; fs.c:3760      CMP16 RP3,RP1
.org 0x3DBF
    BHS +3 ; fs.c:3761      BHS +3
.org 0x3DC1
    JMP 0x4430 ; fs.c:3762      JMP __frame_fault
.org 0x3DC4
    LDS16 RP0,[SP+6] ; fs.c:3763      LDS16 RP0,[SP+6]
.org 0x3DC7
    STXI [RP3+0],R0 ; fs.c:3764      STXI [RP3+0],R0
.org 0x3DCA
    LDS16 RP0,[SP+4] ; fs.c:3765      LDS16 RP0,[SP+4]
.org 0x3DCD
    STXI16 [RP3+1],RP0 ; fs.c:3766      STXI16 [RP3+1],RP0
.org 0x3DD0
    LDS16 RP0,[SP+2] ; fs.c:3767      LDS16 RP0,[SP+2]
.org 0x3DD3
    STXI16 [RP3+3],RP0 ; fs.c:3768      STXI16 [RP3+3],RP0
.org 0x3DD6
    LDI16 RP0,0x0010 ; fs.c:3771      LDI16 RP0,0x0010
.org 0x3DDA
    PUSH16 RP0 ; fs.c:3772      PUSH16 RP0
.org 0x3DDC
    LDXI R0,[RP3+0] ; fs.c:3773      LDXI R0,[RP3+0]
.org 0x3DDF
    LDI R1,0x00 ; fs.c:3774      LDI R1,0
.org 0x3DE2
    SHL R0 ; fs.c:3775      SHL R0
.org 0x3DE4
    RCL R1 ; fs.c:3776      RCL R1
.org 0x3DE6
    MOV16 RP1,RP0 ; fs.c:3777      MOV16 RP1,RP0
.org 0x3DE8
    POP16 RP0 ; fs.c:3778      POP16 RP0
.org 0x3DEA
    ADD16 RP0,RP1 ; fs.c:3779      ADD16 RP0,RP1
.org 0x3DEC
    PUSH16 RP0 ; fs.c:3780      PUSH16 RP0
.org 0x3DEE
    LDXI16 RP0,[RP3+1] ; fs.c:3781      LDXI16 RP0,[RP3+1]
.org 0x3DF1
    LDI R2,0x07 ; fs.c:3782      LDI R2,7
.org 0x3DF4
    SHR R1 ; fs.c:3784      SHR R1
.org 0x3DF6
    RCR R0 ; fs.c:3785      RCR R0
.org 0x3DF8
    DEC R2 ; fs.c:3786      DEC R2
.org 0x3DFA
    BNE -8 ; fs.c:3787      BNE L_362
.org 0x3DFC
    MOV16 RP1,RP0 ; fs.c:3788      MOV16 RP1,RP0
.org 0x3DFE
    POP16 RP0 ; fs.c:3789      POP16 RP0
.org 0x3E00
    ADD16 RP0,RP1 ; fs.c:3790      ADD16 RP0,RP1
.org 0x3E02
    PUSH16 RP0 ; fs.c:3791      PUSH16 RP0
.org 0x3E04
    LDXI16 RP0,[RP3+1] ; fs.c:3792      LDXI16 RP0,[RP3+1]
.org 0x3E07
    ANDI R0,0x7F ; fs.c:3793      ANDI R0,127
.org 0x3E0A
    LDI R1,0x00 ; fs.c:3794      LDI R1,0
.org 0x3E0D
    LDI R2,0x05 ; fs.c:3795      LDI R2,5
.org 0x3E10
    SHL R0 ; fs.c:3797      SHL R0
.org 0x3E12
    RCL R1 ; fs.c:3798      RCL R1
.org 0x3E14
    DEC R2 ; fs.c:3799      DEC R2
.org 0x3E16
    BNE -8 ; fs.c:3800      BNE L_363
.org 0x3E18
    PUSH16 RP0 ; fs.c:3801      PUSH16 RP0
.org 0x3E1A
    LDXI16 RP0,[RP3+3] ; fs.c:3802      LDXI16 RP0,[RP3+3]
.org 0x3E1D
    PUSH16 RP0 ; fs.c:3803      PUSH16 RP0
.org 0x3E1F
    LDI16 RP0,0x0020 ; fs.c:3804      LDI16 RP0,0x0020
.org 0x3E23
    PUSH16 RP0 ; fs.c:3805      PUSH16 RP0
.org 0x3E25
    CALL 0x7998 ; fs.c:3806      CALL c_61686E385F62616E6B5F72656164
.org 0x3E28
    ADJSP +8 ; fs.c:3807      ADJSP +8
.org 0x3E2A
    JR +4 ; fs.c:3808      JR L_359
.org 0x3E2C
    LDI16 RP0,0x0000 ; fs.c:3810      LDI16 RP0,0
.org 0x3E30
    LDI16 RP1,0x000E ; fs.c:3812      LDI16 RP1,14
.org 0x3E34
    ADD16 RP3,RP1 ; fs.c:3813      ADD16 RP3,RP1
.org 0x3E36
    RET ; fs.c:3814      RET
.org 0x3E37
    LDI16 RP1,0x000E ; fs.c:3818      LDI16 RP1,14
.org 0x3E3B
    SUB16 RP3,RP1 ; fs.c:3819      SUB16 RP3,RP1
.org 0x3E3D
    LDI16 RP1,0xA000 ; fs.c:3820      LDI16 RP1,0xA000
.org 0x3E41
    CMP16 RP3,RP1 ; fs.c:3821      CMP16 RP3,RP1
.org 0x3E43
    BHS +3 ; fs.c:3822      BHS +3
.org 0x3E45
    JMP 0x4430 ; fs.c:3823      JMP __frame_fault
.org 0x3E48
    LDS16 RP0,[SP+6] ; fs.c:3824      LDS16 RP0,[SP+6]
.org 0x3E4B
    STXI [RP3+0],R0 ; fs.c:3825      STXI [RP3+0],R0
.org 0x3E4E
    LDS16 RP0,[SP+4] ; fs.c:3826      LDS16 RP0,[SP+4]
.org 0x3E51
    STXI16 [RP3+1],RP0 ; fs.c:3827      STXI16 [RP3+1],RP0
.org 0x3E54
    LDS16 RP0,[SP+2] ; fs.c:3828      LDS16 RP0,[SP+2]
.org 0x3E57
    STXI16 [RP3+3],RP0 ; fs.c:3829      STXI16 [RP3+3],RP0
.org 0x3E5A
    LDI16 RP0,0x0010 ; fs.c:3832      LDI16 RP0,0x0010
.org 0x3E5E
    PUSH16 RP0 ; fs.c:3833      PUSH16 RP0
.org 0x3E60
    LDXI R0,[RP3+0] ; fs.c:3834      LDXI R0,[RP3+0]
.org 0x3E63
    LDI R1,0x00 ; fs.c:3835      LDI R1,0
.org 0x3E66
    SHL R0 ; fs.c:3836      SHL R0
.org 0x3E68
    RCL R1 ; fs.c:3837      RCL R1
.org 0x3E6A
    MOV16 RP1,RP0 ; fs.c:3838      MOV16 RP1,RP0
.org 0x3E6C
    POP16 RP0 ; fs.c:3839      POP16 RP0
.org 0x3E6E
    ADD16 RP0,RP1 ; fs.c:3840      ADD16 RP0,RP1
.org 0x3E70
    PUSH16 RP0 ; fs.c:3841      PUSH16 RP0
.org 0x3E72
    LDXI16 RP0,[RP3+1] ; fs.c:3842      LDXI16 RP0,[RP3+1]
.org 0x3E75
    LDI R2,0x07 ; fs.c:3843      LDI R2,7
.org 0x3E78
    SHR R1 ; fs.c:3845      SHR R1
.org 0x3E7A
    RCR R0 ; fs.c:3846      RCR R0
.org 0x3E7C
    DEC R2 ; fs.c:3847      DEC R2
.org 0x3E7E
    BNE -8 ; fs.c:3848      BNE L_367
.org 0x3E80
    MOV16 RP1,RP0 ; fs.c:3849      MOV16 RP1,RP0
.org 0x3E82
    POP16 RP0 ; fs.c:3850      POP16 RP0
.org 0x3E84
    ADD16 RP0,RP1 ; fs.c:3851      ADD16 RP0,RP1
.org 0x3E86
    PUSH16 RP0 ; fs.c:3852      PUSH16 RP0
.org 0x3E88
    LDXI16 RP0,[RP3+1] ; fs.c:3853      LDXI16 RP0,[RP3+1]
.org 0x3E8B
    ANDI R0,0x7F ; fs.c:3854      ANDI R0,127
.org 0x3E8E
    LDI R1,0x00 ; fs.c:3855      LDI R1,0
.org 0x3E91
    LDI R2,0x05 ; fs.c:3856      LDI R2,5
.org 0x3E94
    SHL R0 ; fs.c:3858      SHL R0
.org 0x3E96
    RCL R1 ; fs.c:3859      RCL R1
.org 0x3E98
    DEC R2 ; fs.c:3860      DEC R2
.org 0x3E9A
    BNE -8 ; fs.c:3861      BNE L_368
.org 0x3E9C
    PUSH16 RP0 ; fs.c:3862      PUSH16 RP0
.org 0x3E9E
    LDXI16 RP0,[RP3+3] ; fs.c:3863      LDXI16 RP0,[RP3+3]
.org 0x3EA1
    PUSH16 RP0 ; fs.c:3864      PUSH16 RP0
.org 0x3EA3
    LDI16 RP0,0x0020 ; fs.c:3865      LDI16 RP0,0x0020
.org 0x3EA7
    PUSH16 RP0 ; fs.c:3866      PUSH16 RP0
.org 0x3EA9
    CALL 0x7AD6 ; fs.c:3867      CALL c_61686E385F62616E6B5F7772697465
.org 0x3EAC
    ADJSP +8 ; fs.c:3868      ADJSP +8
.org 0x3EAE
    JR +4 ; fs.c:3869      JR L_364
.org 0x3EB0
    LDI16 RP0,0x0000 ; fs.c:3871      LDI16 RP0,0
.org 0x3EB4
    LDI16 RP1,0x000E ; fs.c:3873      LDI16 RP1,14
.org 0x3EB8
    ADD16 RP3,RP1 ; fs.c:3874      ADD16 RP3,RP1
.org 0x3EBA
    RET ; fs.c:3875      RET
.org 0x3EBB
    LDI16 RP1,0x0026 ; fs.c:3879      LDI16 RP1,38
.org 0x3EBF
    SUB16 RP3,RP1 ; fs.c:3880      SUB16 RP3,RP1
.org 0x3EC1
    LDI16 RP1,0xA000 ; fs.c:3881      LDI16 RP1,0xA000
.org 0x3EC5
    CMP16 RP3,RP1 ; fs.c:3882      CMP16 RP3,RP1
.org 0x3EC7
    BHS +3 ; fs.c:3883      BHS +3
.org 0x3EC9
    JMP 0x4430 ; fs.c:3884      JMP __frame_fault
.org 0x3ECC
    LDS16 RP0,[SP+6] ; fs.c:3885      LDS16 RP0,[SP+6]
.org 0x3ECF
    STXI16 [RP3+0],RP0 ; fs.c:3886      STXI16 [RP3+0],RP0
.org 0x3ED2
    LDS16 RP0,[SP+4] ; fs.c:3887      LDS16 RP0,[SP+4]
.org 0x3ED5
    STXI16 [RP3+2],RP0 ; fs.c:3888      STXI16 [RP3+2],RP0
.org 0x3ED8
    LDS16 RP0,[SP+2] ; fs.c:3889      LDS16 RP0,[SP+2]
.org 0x3EDB
    STXI16 [RP3+4],RP0 ; fs.c:3890      STXI16 [RP3+4],RP0
.org 0x3EDE
    MOV16 RP0,RP3 ; fs.c:3898      MOV16 RP0,RP3
.org 0x3EE0
    LDI16 RP1,0x0016 ; fs.c:3899      LDI16 RP1,22
.org 0x3EE4
    ADD16 RP1,RP3 ; fs.c:3900      ADD16 RP1,RP3
.org 0x3EE6
    CALL 0x4433 ; fs.c:3901      CALL __os_copy4
.org 0x3EE9
    MOV16 RP0,RP1 ; fs.c:3902      MOV16 RP0,RP1
.org 0x3EEB
    LDXI16 RP1,[RP0+0] ; fs.c:3903      LDXI16 RP1,[RP0+0]
.org 0x3EEE
    PUSH16 RP1 ; fs.c:3904      PUSH16 RP1
.org 0x3EF0
    LDXI16 RP1,[RP0+2] ; fs.c:3905      LDXI16 RP1,[RP0+2]
.org 0x3EF3
    PUSH16 RP1 ; fs.c:3906      PUSH16 RP1
.org 0x3EF5
    CALL 0x2BF6 ; fs.c:3907      CALL c_6C6567616C
.org 0x3EF8
    ADJSP +4 ; fs.c:3908      ADJSP +4
.org 0x3EFA
    OR R0,R1 ; fs.c:3909      OR R0,R1
.org 0x3EFC
    LDI16 RP0,0x0000 ; fs.c:3910      LDI16 RP0,0
.org 0x3F00
    BNE +2 ; fs.c:3911      BNE +2
.org 0x3F02
    INC16 RP0 ; fs.c:3912      INC16 RP0
.org 0x3F04
    OR R0,R1 ; fs.c:3913      OR R0,R1
.org 0x3F06
    BEQ +7 ; fs.c:3914      BEQ L_377
.org 0x3F08
    LDI16 RP0,0x7202 ; fs.c:3916      LDI16 RP0,0x7202
.org 0x3F0C
    JMP 0x41D9 ; fs.c:3917      JMP L_369
.org 0x3F0F
    LDI16 RP0,0x8419 ; fs.c:3920      LDI16 RP0,c_6661745F7374617274
.org 0x3F13
    LDI16 RP1,0x0016 ; fs.c:3921      LDI16 RP1,22
.org 0x3F17
    ADD16 RP1,RP3 ; fs.c:3922      ADD16 RP1,RP3
.org 0x3F19
    CALL 0x4433 ; fs.c:3923      CALL __os_copy4
.org 0x3F1C
    MOV16 RP0,RP1 ; fs.c:3924      MOV16 RP0,RP1
.org 0x3F1E
    PUSH16 RP0 ; fs.c:3925      PUSH16 RP0
.org 0x3F20
    MOV16 RP0,RP3 ; fs.c:3926      MOV16 RP0,RP3
.org 0x3F22
    LDI16 RP1,0x001A ; fs.c:3927      LDI16 RP1,26
.org 0x3F26
    ADD16 RP1,RP3 ; fs.c:3928      ADD16 RP1,RP3
.org 0x3F28
    CALL 0x4433 ; fs.c:3929      CALL __os_copy4
.org 0x3F2B
    MOV16 RP0,RP1 ; fs.c:3930      MOV16 RP0,RP1
.org 0x3F2D
    LDI R2,0x07 ; fs.c:3931      LDI R2,7
.org 0x3F30
    ANDI R2,0x1F ; fs.c:3932      ANDI R2,31
.org 0x3F33
    BEQ +36 ; fs.c:3933      BEQ L_380
.org 0x3F35
    LDXI R4,[RP0+3] ; fs.c:3935      LDXI R4,[RP0+3]
.org 0x3F38
    SHR R4 ; fs.c:3936      SHR R4
.org 0x3F3A
    STXI [RP0+3],R4 ; fs.c:3937      STXI [RP0+3],R4
.org 0x3F3D
    LDXI R4,[RP0+2] ; fs.c:3938      LDXI R4,[RP0+2]
.org 0x3F40
    RCR R4 ; fs.c:3939      RCR R4
.org 0x3F42
    STXI [RP0+2],R4 ; fs.c:3940      STXI [RP0+2],R4
.org 0x3F45
    LDXI R4,[RP0+1] ; fs.c:3941      LDXI R4,[RP0+1]
.org 0x3F48
    RCR R4 ; fs.c:3942      RCR R4
.org 0x3F4A
    STXI [RP0+1],R4 ; fs.c:3943      STXI [RP0+1],R4
.org 0x3F4D
    LDXI R4,[RP0+0] ; fs.c:3944      LDXI R4,[RP0+0]
.org 0x3F50
    RCR R4 ; fs.c:3945      RCR R4
.org 0x3F52
    STXI [RP0+0],R4 ; fs.c:3946      STXI [RP0+0],R4
.org 0x3F55
    DEC R2 ; fs.c:3947      DEC R2
.org 0x3F57
    BNE -36 ; fs.c:3948      BNE L_379
.org 0x3F59
    MOV16 RP1,RP0 ; fs.c:3950      MOV16 RP1,RP0
.org 0x3F5B
    POP16 RP0 ; fs.c:3951      POP16 RP0
.org 0x3F5D
    PUSH16 RP3 ; fs.c:3952      PUSH16 RP3
.org 0x3F5F
    LDXI16 RP2,[RP0+0] ; fs.c:3953      LDXI16 RP2,[RP0+0]
.org 0x3F62
    LDXI16 RP3,[RP1+0] ; fs.c:3954      LDXI16 RP3,[RP1+0]
.org 0x3F65
    ADD16 RP2,RP3 ; fs.c:3955      ADD16 RP2,RP3
.org 0x3F67
    STXI16 [RP0+0],RP2 ; fs.c:3956      STXI16 [RP0+0],RP2
.org 0x3F6A
    LDXI16 RP2,[RP0+2] ; fs.c:3957      LDXI16 RP2,[RP0+2]
.org 0x3F6D
    LDXI16 RP3,[RP1+2] ; fs.c:3958      LDXI16 RP3,[RP1+2]
.org 0x3F70
    ADC16 RP2,RP3 ; fs.c:3959      ADC16 RP2,RP3
.org 0x3F72
    STXI16 [RP0+2],RP2 ; fs.c:3960      STXI16 [RP0+2],RP2
.org 0x3F75
    POP16 RP3 ; fs.c:3961      POP16 RP3
.org 0x3F77
    LDI16 RP1,0x0006 ; fs.c:3962      LDI16 RP1,6
.org 0x3F7B
    ADD16 RP1,RP3 ; fs.c:3963      ADD16 RP1,RP3
.org 0x3F7D
    CALL 0x4433 ; fs.c:3964      CALL __os_copy4
.org 0x3F80
    MOV16 RP0,RP3 ; fs.c:3965      MOV16 RP0,RP3
.org 0x3F82
    LDI16 RP1,0x0016 ; fs.c:3966      LDI16 RP1,22
.org 0x3F86
    ADD16 RP1,RP3 ; fs.c:3967      ADD16 RP1,RP3
.org 0x3F88
    CALL 0x4433 ; fs.c:3968      CALL __os_copy4
.org 0x3F8B
    MOV16 RP0,RP1 ; fs.c:3969      MOV16 RP0,RP1
.org 0x3F8D
    LDX16 RP0,[RP0] ; fs.c:3970      LDX16 RP0,[RP0]
.org 0x3F8F
    ANDI R0,0x7F ; fs.c:3971      ANDI R0,127
.org 0x3F92
    LDI R1,0x00 ; fs.c:3972      LDI R1,0
.org 0x3F95
    SHL R0 ; fs.c:3973      SHL R0
.org 0x3F97
    RCL R1 ; fs.c:3974      RCL R1
.org 0x3F99
    SHL R0 ; fs.c:3975      SHL R0
.org 0x3F9B
    RCL R1 ; fs.c:3976      RCL R1
.org 0x3F9D
    STXI16 [RP3+18],RP0 ; fs.c:3977      STXI16 [RP3+18],RP0
.org 0x3FA0
    LD R0,[0x8831] ; fs.c:3979      LD R0,[g_cache_valid_2081]
.org 0x3FA4
    LDI R1,0x00 ; fs.c:3980      LDI R1,0
.org 0x3FA7
    OR R0,R1 ; fs.c:3981      OR R0,R1
.org 0x3FA9
    LDI16 RP0,0x0000 ; fs.c:3982      LDI16 RP0,0
.org 0x3FAD
    BNE +2 ; fs.c:3983      BNE +2
.org 0x3FAF
    INC16 RP0 ; fs.c:3984      INC16 RP0
.org 0x3FB1
    OR R0,R1 ; fs.c:3985      OR R0,R1
.org 0x3FB3
    BNE +96 ; fs.c:3986      BNE L_383
.org 0x3FB5
    LDI16 RP0,0x842D ; fs.c:3988      LDI16 RP0,g_cache_at_1053
.org 0x3FB9
    LDI16 RP1,0x0016 ; fs.c:3989      LDI16 RP1,22
.org 0x3FBD
    ADD16 RP1,RP3 ; fs.c:3990      ADD16 RP1,RP3
.org 0x3FBF
    CALL 0x4433 ; fs.c:3991      CALL __os_copy4
.org 0x3FC2
    MOV16 RP0,RP1 ; fs.c:3992      MOV16 RP0,RP1
.org 0x3FC4
    PUSH16 RP0 ; fs.c:3993      PUSH16 RP0
.org 0x3FC6
    LDI16 RP0,0x0006 ; fs.c:3994      LDI16 RP0,6
.org 0x3FCA
    ADD16 RP0,RP3 ; fs.c:3995      ADD16 RP0,RP3
.org 0x3FCC
    LDI16 RP1,0x001A ; fs.c:3996      LDI16 RP1,26
.org 0x3FD0
    ADD16 RP1,RP3 ; fs.c:3997      ADD16 RP1,RP3
.org 0x3FD2
    CALL 0x4433 ; fs.c:3998      CALL __os_copy4
.org 0x3FD5
    MOV16 RP0,RP1 ; fs.c:3999      MOV16 RP0,RP1
.org 0x3FD7
    MOV16 RP1,RP0 ; fs.c:4000      MOV16 RP1,RP0
.org 0x3FD9
    POP16 RP0 ; fs.c:4001      POP16 RP0
.org 0x3FDB
    PUSH16 RP3 ; fs.c:4002      PUSH16 RP3
.org 0x3FDD
    LDXI16 RP2,[RP0+2] ; fs.c:4003      LDXI16 RP2,[RP0+2]
.org 0x3FE0
    LDXI16 RP3,[RP1+2] ; fs.c:4004      LDXI16 RP3,[RP1+2]
.org 0x3FE3
    CMP16 RP2,RP3 ; fs.c:4005      CMP16 RP2,RP3
.org 0x3FE5
    BLO +16 ; fs.c:4006      BLO L_385
.org 0x3FE7
    BNE +20 ; fs.c:4007      BNE L_386
.org 0x3FE9
    LDXI16 RP2,[RP0+0] ; fs.c:4008      LDXI16 RP2,[RP0+0]
.org 0x3FEC
    LDXI16 RP3,[RP1+0] ; fs.c:4009      LDXI16 RP3,[RP1+0]
.org 0x3FEF
    CMP16 RP2,RP3 ; fs.c:4010      CMP16 RP2,RP3
.org 0x3FF1
    BLO +4 ; fs.c:4011      BLO L_385
.org 0x3FF3
    BNE +8 ; fs.c:4012      BNE L_386
.org 0x3FF5
    JR +12 ; fs.c:4013      JR L_387
.org 0x3FF7
    LDI16 RP0,0x0001 ; fs.c:4015      LDI16 RP0,1
.org 0x3FFB
    JR +10 ; fs.c:4016      JR L_388
.org 0x3FFD
    LDI16 RP0,0x0001 ; fs.c:4018      LDI16 RP0,1
.org 0x4001
    JR +4 ; fs.c:4019      JR L_388
.org 0x4003
    LDI16 RP0,0x0000 ; fs.c:4021      LDI16 RP0,0
.org 0x4007
    POP16 RP3 ; fs.c:4023      POP16 RP3
.org 0x4009
    OR R0,R1 ; fs.c:4024      OR R0,R1
.org 0x400B
    LDI16 RP0,0x0000 ; fs.c:4025      LDI16 RP0,0
.org 0x400F
    BEQ +2 ; fs.c:4026      BEQ +2
.org 0x4011
    INC16 RP0 ; fs.c:4027      INC16 RP0
.org 0x4013
    JR +4 ; fs.c:4028      JR L_384
.org 0x4015
    LDI16 RP0,0x0001 ; fs.c:4030      LDI16 RP0,1
.org 0x4019
    OR R0,R1 ; fs.c:4032      OR R0,R1
.org 0x401B
    BNE +3 ; fs.c:4033      BNE +3
.org 0x401D
    JMP 0x40E9 ; fs.c:4034      JMP L_381
.org 0x4020
    LDI16 RP0,0x0000 ; fs.c:4036      LDI16 RP0,0x0000
.org 0x4024
    LDI R1,0x00 ; fs.c:4037      LDI R1,0
.org 0x4027
    ST [0x8831],R0 ; fs.c:4038      ST [g_cache_valid_2081+0],R0
.org 0x402B
    LDI16 RP0,0x0006 ; fs.c:4039      LDI16 RP0,6
.org 0x402F
    ADD16 RP0,RP3 ; fs.c:4040      ADD16 RP0,RP3
.org 0x4031
    LDI16 RP1,0x001E ; fs.c:4041      LDI16 RP1,30
.org 0x4035
    ADD16 RP1,RP3 ; fs.c:4042      ADD16 RP1,RP3
.org 0x4037
    CALL 0x4433 ; fs.c:4043      CALL __os_copy4
.org 0x403A
    MOV16 RP0,RP1 ; fs.c:4044      MOV16 RP0,RP1
.org 0x403C
    LDXI16 RP1,[RP0+0] ; fs.c:4045      LDXI16 RP1,[RP0+0]
.org 0x403F
    PUSH16 RP1 ; fs.c:4046      PUSH16 RP1
.org 0x4041
    LDXI16 RP1,[RP0+2] ; fs.c:4047      LDXI16 RP1,[RP0+2]
.org 0x4044
    PUSH16 RP1 ; fs.c:4048      PUSH16 RP1
.org 0x4046
    LDI16 RP0,0x8431 ; fs.c:4049      LDI16 RP0,g_fat_a_1057
.org 0x404A
    PUSH16 RP0 ; fs.c:4050      PUSH16 RP0
.org 0x404C
    CALL 0x2CE5 ; fs.c:4051      CALL c_726561645F736563746F72
.org 0x404F
    ADJSP +6 ; fs.c:4052      ADJSP +6
.org 0x4051
    STXI16 [RP3+20],RP0 ; fs.c:4053      STXI16 [RP3+20],RP0
.org 0x4054
    LDXI16 RP0,[RP3+20] ; fs.c:4054      LDXI16 RP0,[RP3+20]
.org 0x4057
    OR R0,R1 ; fs.c:4055      OR R0,R1
.org 0x4059
    BEQ +6 ; fs.c:4056      BEQ L_390
.org 0x405B
    LDXI16 RP0,[RP3+20] ; fs.c:4058      LDXI16 RP0,[RP3+20]
.org 0x405E
    JMP 0x41D9 ; fs.c:4059      JMP L_369
.org 0x4061
    LDI16 RP0,0x0006 ; fs.c:4062      LDI16 RP0,6
.org 0x4065
    ADD16 RP0,RP3 ; fs.c:4063      ADD16 RP0,RP3
.org 0x4067
    LDI16 RP1,0x001E ; fs.c:4064      LDI16 RP1,30
.org 0x406B
    ADD16 RP1,RP3 ; fs.c:4065      ADD16 RP1,RP3
.org 0x406D
    CALL 0x4433 ; fs.c:4066      CALL __os_copy4
.org 0x4070
    MOV16 RP0,RP1 ; fs.c:4067      MOV16 RP0,RP1
.org 0x4072
    PUSH16 RP0 ; fs.c:4068      PUSH16 RP0
.org 0x4074
    LDI16 RP0,0x841D ; fs.c:4069      LDI16 RP0,c_6661745F73697A65
.org 0x4078
    LDI16 RP1,0x0022 ; fs.c:4070      LDI16 RP1,34
.org 0x407C
    ADD16 RP1,RP3 ; fs.c:4071      ADD16 RP1,RP3
.org 0x407E
    CALL 0x4433 ; fs.c:4072      CALL __os_copy4
.org 0x4081
    MOV16 RP0,RP1 ; fs.c:4073      MOV16 RP0,RP1
.org 0x4083
    MOV16 RP1,RP0 ; fs.c:4074      MOV16 RP1,RP0
.org 0x4085
    POP16 RP0 ; fs.c:4075      POP16 RP0
.org 0x4087
    PUSH16 RP3 ; fs.c:4076      PUSH16 RP3
.org 0x4089
    LDXI16 RP2,[RP0+0] ; fs.c:4077      LDXI16 RP2,[RP0+0]
.org 0x408C
    LDXI16 RP3,[RP1+0] ; fs.c:4078      LDXI16 RP3,[RP1+0]
.org 0x408F
    ADD16 RP2,RP3 ; fs.c:4079      ADD16 RP2,RP3
.org 0x4091
    STXI16 [RP0+0],RP2 ; fs.c:4080      STXI16 [RP0+0],RP2
.org 0x4094
    LDXI16 RP2,[RP0+2] ; fs.c:4081      LDXI16 RP2,[RP0+2]
.org 0x4097
    LDXI16 RP3,[RP1+2] ; fs.c:4082      LDXI16 RP3,[RP1+2]
.org 0x409A
    ADC16 RP2,RP3 ; fs.c:4083      ADC16 RP2,RP3
.org 0x409C
    STXI16 [RP0+2],RP2 ; fs.c:4084      STXI16 [RP0+2],RP2
.org 0x409F
    POP16 RP3 ; fs.c:4085      POP16 RP3
.org 0x40A1
    LDXI16 RP1,[RP0+0] ; fs.c:4086      LDXI16 RP1,[RP0+0]
.org 0x40A4
    PUSH16 RP1 ; fs.c:4087      PUSH16 RP1
.org 0x40A6
    LDXI16 RP1,[RP0+2] ; fs.c:4088      LDXI16 RP1,[RP0+2]
.org 0x40A9
    PUSH16 RP1 ; fs.c:4089      PUSH16 RP1
.org 0x40AB
    LDI16 RP0,0x8631 ; fs.c:4090      LDI16 RP0,g_fat_b_1569
.org 0x40AF
    PUSH16 RP0 ; fs.c:4091      PUSH16 RP0
.org 0x40B1
    CALL 0x2CE5 ; fs.c:4092      CALL c_726561645F736563746F72
.org 0x40B4
    ADJSP +6 ; fs.c:4093      ADJSP +6
.org 0x40B6
    STXI16 [RP3+20],RP0 ; fs.c:4094      STXI16 [RP3+20],RP0
.org 0x40B9
    LDXI16 RP0,[RP3+20] ; fs.c:4095      LDXI16 RP0,[RP3+20]
.org 0x40BC
    OR R0,R1 ; fs.c:4096      OR R0,R1
.org 0x40BE
    BEQ +6 ; fs.c:4097      BEQ L_392
.org 0x40C0
    LDXI16 RP0,[RP3+20] ; fs.c:4099      LDXI16 RP0,[RP3+20]
.org 0x40C3
    JMP 0x41D9 ; fs.c:4100      JMP L_369
.org 0x40C6
    LDI16 RP0,0x0006 ; fs.c:4103      LDI16 RP0,6
.org 0x40CA
    ADD16 RP0,RP3 ; fs.c:4104      ADD16 RP0,RP3
.org 0x40CC
    LDI16 RP1,0x001E ; fs.c:4105      LDI16 RP1,30
.org 0x40D0
    ADD16 RP1,RP3 ; fs.c:4106      ADD16 RP1,RP3
.org 0x40D2
    CALL 0x4433 ; fs.c:4107      CALL __os_copy4
.org 0x40D5
    MOV16 RP0,RP1 ; fs.c:4108      MOV16 RP0,RP1
.org 0x40D7
    LDI16 RP1,0x842D ; fs.c:4109      LDI16 RP1,g_cache_at_1053+0
.org 0x40DB
    CALL 0x4433 ; fs.c:4110      CALL __os_copy4
.org 0x40DE
    LDI16 RP0,0x0001 ; fs.c:4111      LDI16 RP0,0x0001
.org 0x40E2
    LDI R1,0x00 ; fs.c:4112      LDI R1,0
.org 0x40E5
    ST [0x8831],R0 ; fs.c:4113      ST [g_cache_valid_2081+0],R0
.org 0x40E9
    LDI16 RP0,0x0016 ; fs.c:4117      LDI16 RP0,22
.org 0x40ED
    ADD16 RP0,RP3 ; fs.c:4118      ADD16 RP0,RP3
.org 0x40EF
    PUSH16 RP0 ; fs.c:4119      PUSH16 RP0
.org 0x40F1
    LDI16 RP0,0x8431 ; fs.c:4120      LDI16 RP0,g_fat_a_1057
.org 0x40F5
    LDXI16 RP1,[RP3+18] ; fs.c:4121      LDXI16 RP1,[RP3+18]
.org 0x40F8
    ADD16 RP0,RP1 ; fs.c:4122      ADD16 RP0,RP1
.org 0x40FA
    PUSH16 RP0 ; fs.c:4123      PUSH16 RP0
.org 0x40FC
    CALL 0x27DF ; fs.c:4124      CALL c_6765743332
.org 0x40FF
    ADJSP +4 ; fs.c:4125      ADJSP +4
.org 0x4101
    LDI16 RP0,0x0016 ; fs.c:4126      LDI16 RP0,22
.org 0x4105
    ADD16 RP0,RP3 ; fs.c:4127      ADD16 RP0,RP3
.org 0x4107
    LDXI R4,[RP0+3] ; fs.c:4128      LDXI R4,[RP0+3]
.org 0x410A
    ANDI R4,0x0F ; fs.c:4129      ANDI R4,15
.org 0x410D
    STXI [RP0+3],R4 ; fs.c:4130      STXI [RP0+3],R4
.org 0x4110
    LDI16 RP1,0x000A ; fs.c:4131      LDI16 RP1,10
.org 0x4114
    ADD16 RP1,RP3 ; fs.c:4132      ADD16 RP1,RP3
.org 0x4116
    CALL 0x4433 ; fs.c:4133      CALL __os_copy4
.org 0x4119
    LDI16 RP0,0x0016 ; fs.c:4134      LDI16 RP0,22
.org 0x411D
    ADD16 RP0,RP3 ; fs.c:4135      ADD16 RP0,RP3
.org 0x411F
    PUSH16 RP0 ; fs.c:4136      PUSH16 RP0
.org 0x4121
    LDI16 RP0,0x8631 ; fs.c:4137      LDI16 RP0,g_fat_b_1569
.org 0x4125
    LDXI16 RP1,[RP3+18] ; fs.c:4138      LDXI16 RP1,[RP3+18]
.org 0x4128
    ADD16 RP0,RP1 ; fs.c:4139      ADD16 RP0,RP1
.org 0x412A
    PUSH16 RP0 ; fs.c:4140      PUSH16 RP0
.org 0x412C
    CALL 0x27DF ; fs.c:4141      CALL c_6765743332
.org 0x412F
    ADJSP +4 ; fs.c:4142      ADJSP +4
.org 0x4131
    LDI16 RP0,0x0016 ; fs.c:4143      LDI16 RP0,22
.org 0x4135
    ADD16 RP0,RP3 ; fs.c:4144      ADD16 RP0,RP3
.org 0x4137
    LDXI R4,[RP0+3] ; fs.c:4145      LDXI R4,[RP0+3]
.org 0x413A
    ANDI R4,0x0F ; fs.c:4146      ANDI R4,15
.org 0x413D
    STXI [RP0+3],R4 ; fs.c:4147      STXI [RP0+3],R4
.org 0x4140
    LDI16 RP1,0x000E ; fs.c:4148      LDI16 RP1,14
.org 0x4144
    ADD16 RP1,RP3 ; fs.c:4149      ADD16 RP1,RP3
.org 0x4146
    CALL 0x4433 ; fs.c:4150      CALL __os_copy4
.org 0x4149
    LDI16 RP0,0x000A ; fs.c:4152      LDI16 RP0,10
.org 0x414D
    ADD16 RP0,RP3 ; fs.c:4153      ADD16 RP0,RP3
.org 0x414F
    LDI16 RP1,0x0016 ; fs.c:4154      LDI16 RP1,22
.org 0x4153
    ADD16 RP1,RP3 ; fs.c:4155      ADD16 RP1,RP3
.org 0x4155
    CALL 0x4433 ; fs.c:4156      CALL __os_copy4
.org 0x4158
    MOV16 RP0,RP1 ; fs.c:4157      MOV16 RP0,RP1
.org 0x415A
    PUSH16 RP0 ; fs.c:4158      PUSH16 RP0
.org 0x415C
    LDI16 RP0,0x000E ; fs.c:4159      LDI16 RP0,14
.org 0x4160
    ADD16 RP0,RP3 ; fs.c:4160      ADD16 RP0,RP3
.org 0x4162
    LDI16 RP1,0x001A ; fs.c:4161      LDI16 RP1,26
.org 0x4166
    ADD16 RP1,RP3 ; fs.c:4162      ADD16 RP1,RP3
.org 0x4168
    CALL 0x4433 ; fs.c:4163      CALL __os_copy4
.org 0x416B
    MOV16 RP0,RP1 ; fs.c:4164      MOV16 RP0,RP1
.org 0x416D
    MOV16 RP1,RP0 ; fs.c:4165      MOV16 RP1,RP0
.org 0x416F
    POP16 RP0 ; fs.c:4166      POP16 RP0
.org 0x4171
    PUSH16 RP3 ; fs.c:4167      PUSH16 RP3
.org 0x4173
    LDXI16 RP2,[RP0+2] ; fs.c:4168      LDXI16 RP2,[RP0+2]
.org 0x4176
    LDXI16 RP3,[RP1+2] ; fs.c:4169      LDXI16 RP3,[RP1+2]
.org 0x4179
    CMP16 RP2,RP3 ; fs.c:4170      CMP16 RP2,RP3
.org 0x417B
    BLO +16 ; fs.c:4171      BLO L_396
.org 0x417D
    BNE +20 ; fs.c:4172      BNE L_397
.org 0x417F
    LDXI16 RP2,[RP0+0] ; fs.c:4173      LDXI16 RP2,[RP0+0]
.org 0x4182
    LDXI16 RP3,[RP1+0] ; fs.c:4174      LDXI16 RP3,[RP1+0]
.org 0x4185
    CMP16 RP2,RP3 ; fs.c:4175      CMP16 RP2,RP3
.org 0x4187
    BLO +4 ; fs.c:4176      BLO L_396
.org 0x4189
    BNE +8 ; fs.c:4177      BNE L_397
.org 0x418B
    JR +12 ; fs.c:4178      JR L_398
.org 0x418D
    LDI16 RP0,0x0001 ; fs.c:4180      LDI16 RP0,1
.org 0x4191
    JR +10 ; fs.c:4181      JR L_399
.org 0x4193
    LDI16 RP0,0x0001 ; fs.c:4183      LDI16 RP0,1
.org 0x4197
    JR +4 ; fs.c:4184      JR L_399
.org 0x4199
    LDI16 RP0,0x0000 ; fs.c:4186      LDI16 RP0,0
.org 0x419D
    POP16 RP3 ; fs.c:4188      POP16 RP3
.org 0x419F
    OR R0,R1 ; fs.c:4189      OR R0,R1
.org 0x41A1
    BEQ +17 ; fs.c:4190      BEQ L_394
.org 0x41A3
    LDI16 RP0,0x0001 ; fs.c:4192      LDI16 RP0,0x0001
.org 0x41A7
    LDI R1,0x00 ; fs.c:4193      LDI R1,0
.org 0x41AA
    ST [0x8410],R0 ; fs.c:4194      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x41AE
    LDI16 RP0,0x7202 ; fs.c:4195      LDI16 RP0,0x7202
.org 0x41B2
    JR +37 ; fs.c:4196      JR L_369
.org 0x41B4
    LDXI16 RP0,[RP3+4] ; fs.c:4200      LDXI16 RP0,[RP3+4]
.org 0x41B7
    PUSH16 RP0 ; fs.c:4201      PUSH16 RP0
.org 0x41B9
    LDI16 RP0,0x000A ; fs.c:4202      LDI16 RP0,10
.org 0x41BD
    ADD16 RP0,RP3 ; fs.c:4203      ADD16 RP0,RP3
.org 0x41BF
    LDI16 RP1,0x0016 ; fs.c:4204      LDI16 RP1,22
.org 0x41C3
    ADD16 RP1,RP3 ; fs.c:4205      ADD16 RP1,RP3
.org 0x41C5
    CALL 0x4433 ; fs.c:4206      CALL __os_copy4
.org 0x41C8
    MOV16 RP0,RP1 ; fs.c:4207      MOV16 RP0,RP1
.org 0x41CA
    POP16 RP1 ; fs.c:4208      POP16 RP1
.org 0x41CC
    CALL 0x4433 ; fs.c:4209      CALL __os_copy4
.org 0x41CF
    LDI16 RP0,0x0000 ; fs.c:4210      LDI16 RP0,0x0000
.org 0x41D3
    JR +4 ; fs.c:4211      JR L_369
.org 0x41D5
    LDI16 RP0,0x0000 ; fs.c:4213      LDI16 RP0,0
.org 0x41D9
    LDI16 RP1,0x0026 ; fs.c:4215      LDI16 RP1,38
.org 0x41DD
    ADD16 RP3,RP1 ; fs.c:4216      ADD16 RP3,RP1
.org 0x41DF
    RET ; fs.c:4217      RET
.org 0x41E0
    LDI16 RP1,0x0020 ; fs.c:4221      LDI16 RP1,32
.org 0x41E4
    SUB16 RP3,RP1 ; fs.c:4222      SUB16 RP3,RP1
.org 0x41E6
    LDI16 RP1,0xA000 ; fs.c:4223      LDI16 RP1,0xA000
.org 0x41EA
    CMP16 RP3,RP1 ; fs.c:4224      CMP16 RP3,RP1
.org 0x41EC
    BHS +3 ; fs.c:4225      BHS +3
.org 0x41EE
    JMP 0x4430 ; fs.c:4226      JMP __frame_fault
.org 0x41F1
    LDS16 RP0,[SP+6] ; fs.c:4227      LDS16 RP0,[SP+6]
.org 0x41F4
    STXI16 [RP3+0],RP0 ; fs.c:4228      STXI16 [RP3+0],RP0
.org 0x41F7
    LDS16 RP0,[SP+4] ; fs.c:4229      LDS16 RP0,[SP+4]
.org 0x41FA
    STXI16 [RP3+2],RP0 ; fs.c:4230      STXI16 [RP3+2],RP0
.org 0x41FD
    LDS16 RP0,[SP+2] ; fs.c:4231      LDS16 RP0,[SP+2]
.org 0x4200
    STXI [RP3+4],R0 ; fs.c:4232      STXI [RP3+4],R0
.org 0x4203
    MOV16 RP0,RP3 ; fs.c:4236      MOV16 RP0,RP3
.org 0x4205
    LDI16 RP1,0x0008 ; fs.c:4237      LDI16 RP1,8
.org 0x4209
    ADD16 RP1,RP3 ; fs.c:4238      ADD16 RP1,RP3
.org 0x420B
    CALL 0x4433 ; fs.c:4239      CALL __os_copy4
.org 0x420E
    MOV16 RP0,RP1 ; fs.c:4240      MOV16 RP0,RP1
.org 0x4210
    LDXI16 RP1,[RP0+0] ; fs.c:4241      LDXI16 RP1,[RP0+0]
.org 0x4213
    PUSH16 RP1 ; fs.c:4242      PUSH16 RP1
.org 0x4215
    LDXI16 RP1,[RP0+2] ; fs.c:4243      LDXI16 RP1,[RP0+2]
.org 0x4218
    PUSH16 RP1 ; fs.c:4244      PUSH16 RP1
.org 0x421A
    LDI16 RP0,0x8010 ; fs.c:4245      LDI16 RP0,c_736563746F72
.org 0x421E
    PUSH16 RP0 ; fs.c:4246      PUSH16 RP0
.org 0x4220
    CALL 0x2CE5 ; fs.c:4247      CALL c_726561645F736563746F72
.org 0x4223
    ADJSP +6 ; fs.c:4248      ADJSP +6
.org 0x4225
    STXI16 [RP3+5],RP0 ; fs.c:4249      STXI16 [RP3+5],RP0
.org 0x4228
    LDXI16 RP0,[RP3+5] ; fs.c:4250      LDXI16 RP0,[RP3+5]
.org 0x422B
    OR R0,R1 ; fs.c:4251      OR R0,R1
.org 0x422D
    BEQ +6 ; fs.c:4252      BEQ L_405
.org 0x422F
    LDXI16 RP0,[RP3+5] ; fs.c:4254      LDXI16 RP0,[RP3+5]
.org 0x4232
    JMP 0x4429 ; fs.c:4255      JMP L_401
.org 0x4235
    LDI16 RP0,0x0008 ; fs.c:4258      LDI16 RP0,8
.org 0x4239
    ADD16 RP0,RP3 ; fs.c:4259      ADD16 RP0,RP3
.org 0x423B
    PUSH16 RP0 ; fs.c:4260      PUSH16 RP0
.org 0x423D
    LDI16 RP0,0x8010 ; fs.c:4261      LDI16 RP0,c_736563746F72
.org 0x4241
    PUSH16 RP0 ; fs.c:4262      PUSH16 RP0
.org 0x4243
    CALL 0x27DF ; fs.c:4263      CALL c_6765743332
.org 0x4246
    ADJSP +4 ; fs.c:4264      ADJSP +4
.org 0x4248
    LDI16 RP0,0x0008 ; fs.c:4265      LDI16 RP0,8
.org 0x424C
    ADD16 RP0,RP3 ; fs.c:4266      ADD16 RP0,RP3
.org 0x424E
    PUSH16 RP0 ; fs.c:4267      PUSH16 RP0
.org 0x4250
    LDI16 RP0,0x000C ; fs.c:4268      LDI16 RP0,12
.org 0x4254
    ADD16 RP0,RP3 ; fs.c:4269      ADD16 RP0,RP3
.org 0x4256
    LDI16 RP1,0x5252 ; fs.c:4270      LDI16 RP1,0x5252
.org 0x425A
    STXI16 [RP0+0],RP1 ; fs.c:4271      STXI16 [RP0+0],RP1
.org 0x425D
    LDI16 RP1,0x4161 ; fs.c:4272      LDI16 RP1,0x4161
.org 0x4261
    STXI16 [RP0+2],RP1 ; fs.c:4273      STXI16 [RP0+2],RP1
.org 0x4264
    MOV16 RP1,RP0 ; fs.c:4274      MOV16 RP1,RP0
.org 0x4266
    POP16 RP0 ; fs.c:4275      POP16 RP0
.org 0x4268
    PUSH16 RP3 ; fs.c:4276      PUSH16 RP3
.org 0x426A
    LDXI16 RP2,[RP0+2] ; fs.c:4277      LDXI16 RP2,[RP0+2]
.org 0x426D
    LDXI16 RP3,[RP1+2] ; fs.c:4278      LDXI16 RP3,[RP1+2]
.org 0x4270
    CMP16 RP2,RP3 ; fs.c:4279      CMP16 RP2,RP3
.org 0x4272
    BLO +16 ; fs.c:4280      BLO L_413
.org 0x4274
    BNE +20 ; fs.c:4281      BNE L_414
.org 0x4276
    LDXI16 RP2,[RP0+0] ; fs.c:4282      LDXI16 RP2,[RP0+0]
.org 0x4279
    LDXI16 RP3,[RP1+0] ; fs.c:4283      LDXI16 RP3,[RP1+0]
.org 0x427C
    CMP16 RP2,RP3 ; fs.c:4284      CMP16 RP2,RP3
.org 0x427E
    BLO +4 ; fs.c:4285      BLO L_413
.org 0x4280
    BNE +8 ; fs.c:4286      BNE L_414
.org 0x4282
    JR +12 ; fs.c:4287      JR L_415
.org 0x4284
    LDI16 RP0,0x0001 ; fs.c:4289      LDI16 RP0,1
.org 0x4288
    JR +10 ; fs.c:4290      JR L_416
.org 0x428A
    LDI16 RP0,0x0001 ; fs.c:4292      LDI16 RP0,1
.org 0x428E
    JR +4 ; fs.c:4293      JR L_416
.org 0x4290
    LDI16 RP0,0x0000 ; fs.c:4295      LDI16 RP0,0
.org 0x4294
    POP16 RP3 ; fs.c:4297      POP16 RP3
.org 0x4296
    OR R0,R1 ; fs.c:4298      OR R0,R1
.org 0x4298
    BNE +115 ; fs.c:4299      BNE L_411
.org 0x429A
    LDI16 RP0,0x0010 ; fs.c:4301      LDI16 RP0,16
.org 0x429E
    ADD16 RP0,RP3 ; fs.c:4302      ADD16 RP0,RP3
.org 0x42A0
    PUSH16 RP0 ; fs.c:4303      PUSH16 RP0
.org 0x42A2
    LDI16 RP0,0x8010 ; fs.c:4304      LDI16 RP0,c_736563746F72
.org 0x42A6
    LDI16 RP1,0x01E4 ; fs.c:4305      LDI16 RP1,0x01E4
.org 0x42AA
    ADD16 RP0,RP1 ; fs.c:4306      ADD16 RP0,RP1
.org 0x42AC
    PUSH16 RP0 ; fs.c:4307      PUSH16 RP0
.org 0x42AE
    CALL 0x27DF ; fs.c:4308      CALL c_6765743332
.org 0x42B1
    ADJSP +4 ; fs.c:4309      ADJSP +4
.org 0x42B3
    LDI16 RP0,0x0010 ; fs.c:4310      LDI16 RP0,16
.org 0x42B7
    ADD16 RP0,RP3 ; fs.c:4311      ADD16 RP0,RP3
.org 0x42B9
    PUSH16 RP0 ; fs.c:4312      PUSH16 RP0
.org 0x42BB
    LDI16 RP0,0x0014 ; fs.c:4313      LDI16 RP0,20
.org 0x42BF
    ADD16 RP0,RP3 ; fs.c:4314      ADD16 RP0,RP3
.org 0x42C1
    LDI16 RP1,0x7272 ; fs.c:4315      LDI16 RP1,0x7272
.org 0x42C5
    STXI16 [RP0+0],RP1 ; fs.c:4316      STXI16 [RP0+0],RP1
.org 0x42C8
    LDI16 RP1,0x6141 ; fs.c:4317      LDI16 RP1,0x6141
.org 0x42CC
    STXI16 [RP0+2],RP1 ; fs.c:4318      STXI16 [RP0+2],RP1
.org 0x42CF
    MOV16 RP1,RP0 ; fs.c:4319      MOV16 RP1,RP0
.org 0x42D1
    POP16 RP0 ; fs.c:4320      POP16 RP0
.org 0x42D3
    PUSH16 RP3 ; fs.c:4321      PUSH16 RP3
.org 0x42D5
    LDXI16 RP2,[RP0+2] ; fs.c:4322      LDXI16 RP2,[RP0+2]
.org 0x42D8
    LDXI16 RP3,[RP1+2] ; fs.c:4323      LDXI16 RP3,[RP1+2]
.org 0x42DB
    CMP16 RP2,RP3 ; fs.c:4324      CMP16 RP2,RP3
.org 0x42DD
    BLO +16 ; fs.c:4325      BLO L_417
.org 0x42DF
    BNE +20 ; fs.c:4326      BNE L_418
.org 0x42E1
    LDXI16 RP2,[RP0+0] ; fs.c:4327      LDXI16 RP2,[RP0+0]
.org 0x42E4
    LDXI16 RP3,[RP1+0] ; fs.c:4328      LDXI16 RP3,[RP1+0]
.org 0x42E7
    CMP16 RP2,RP3 ; fs.c:4329      CMP16 RP2,RP3
.org 0x42E9
    BLO +4 ; fs.c:4330      BLO L_417
.org 0x42EB
    BNE +8 ; fs.c:4331      BNE L_418
.org 0x42ED
    JR +12 ; fs.c:4332      JR L_419
.org 0x42EF
    LDI16 RP0,0x0001 ; fs.c:4334      LDI16 RP0,1
.org 0x42F3
    JR +10 ; fs.c:4335      JR L_420
.org 0x42F5
    LDI16 RP0,0x0001 ; fs.c:4337      LDI16 RP0,1
.org 0x42F9
    JR +4 ; fs.c:4338      JR L_420
.org 0x42FB
    LDI16 RP0,0x0000 ; fs.c:4340      LDI16 RP0,0
.org 0x42FF
    POP16 RP3 ; fs.c:4342      POP16 RP3
.org 0x4301
    OR R0,R1 ; fs.c:4343      OR R0,R1
.org 0x4303
    LDI16 RP0,0x0000 ; fs.c:4344      LDI16 RP0,0
.org 0x4307
    BEQ +2 ; fs.c:4345      BEQ +2
.org 0x4309
    INC16 RP0 ; fs.c:4346      INC16 RP0
.org 0x430B
    JR +4 ; fs.c:4347      JR L_412
.org 0x430D
    LDI16 RP0,0x0001 ; fs.c:4349      LDI16 RP0,1
.org 0x4311
    OR R0,R1 ; fs.c:4351      OR R0,R1
.org 0x4313
    BNE +115 ; fs.c:4352      BNE L_409
.org 0x4315
    LDI16 RP0,0x0018 ; fs.c:4354      LDI16 RP0,24
.org 0x4319
    ADD16 RP0,RP3 ; fs.c:4355      ADD16 RP0,RP3
.org 0x431B
    PUSH16 RP0 ; fs.c:4356      PUSH16 RP0
.org 0x431D
    LDI16 RP0,0x8010 ; fs.c:4357      LDI16 RP0,c_736563746F72
.org 0x4321
    LDI16 RP1,0x01FC ; fs.c:4358      LDI16 RP1,0x01FC
.org 0x4325
    ADD16 RP0,RP1 ; fs.c:4359      ADD16 RP0,RP1
.org 0x4327
    PUSH16 RP0 ; fs.c:4360      PUSH16 RP0
.org 0x4329
    CALL 0x27DF ; fs.c:4361      CALL c_6765743332
.org 0x432C
    ADJSP +4 ; fs.c:4362      ADJSP +4
.org 0x432E
    LDI16 RP0,0x0018 ; fs.c:4363      LDI16 RP0,24
.org 0x4332
    ADD16 RP0,RP3 ; fs.c:4364      ADD16 RP0,RP3
.org 0x4334
    PUSH16 RP0 ; fs.c:4365      PUSH16 RP0
.org 0x4336
    LDI16 RP0,0x001C ; fs.c:4366      LDI16 RP0,28
.org 0x433A
    ADD16 RP0,RP3 ; fs.c:4367      ADD16 RP0,RP3
.org 0x433C
    LDI16 RP1,0x0000 ; fs.c:4368      LDI16 RP1,0x0000
.org 0x4340
    STXI16 [RP0+0],RP1 ; fs.c:4369      STXI16 [RP0+0],RP1
.org 0x4343
    LDI16 RP1,0xAA55 ; fs.c:4370      LDI16 RP1,0xAA55
.org 0x4347
    STXI16 [RP0+2],RP1 ; fs.c:4371      STXI16 [RP0+2],RP1
.org 0x434A
    MOV16 RP1,RP0 ; fs.c:4372      MOV16 RP1,RP0
.org 0x434C
    POP16 RP0 ; fs.c:4373      POP16 RP0
.org 0x434E
    PUSH16 RP3 ; fs.c:4374      PUSH16 RP3
.org 0x4350
    LDXI16 RP2,[RP0+2] ; fs.c:4375      LDXI16 RP2,[RP0+2]
.org 0x4353
    LDXI16 RP3,[RP1+2] ; fs.c:4376      LDXI16 RP3,[RP1+2]
.org 0x4356
    CMP16 RP2,RP3 ; fs.c:4377      CMP16 RP2,RP3
.org 0x4358
    BLO +16 ; fs.c:4378      BLO L_421
.org 0x435A
    BNE +20 ; fs.c:4379      BNE L_422
.org 0x435C
    LDXI16 RP2,[RP0+0] ; fs.c:4380      LDXI16 RP2,[RP0+0]
.org 0x435F
    LDXI16 RP3,[RP1+0] ; fs.c:4381      LDXI16 RP3,[RP1+0]
.org 0x4362
    CMP16 RP2,RP3 ; fs.c:4382      CMP16 RP2,RP3
.org 0x4364
    BLO +4 ; fs.c:4383      BLO L_421
.org 0x4366
    BNE +8 ; fs.c:4384      BNE L_422
.org 0x4368
    JR +12 ; fs.c:4385      JR L_423
.org 0x436A
    LDI16 RP0,0x0001 ; fs.c:4387      LDI16 RP0,1
.org 0x436E
    JR +10 ; fs.c:4388      JR L_424
.org 0x4370
    LDI16 RP0,0x0001 ; fs.c:4390      LDI16 RP0,1
.org 0x4374
    JR +4 ; fs.c:4391      JR L_424
.org 0x4376
    LDI16 RP0,0x0000 ; fs.c:4393      LDI16 RP0,0
.org 0x437A
    POP16 RP3 ; fs.c:4395      POP16 RP3
.org 0x437C
    OR R0,R1 ; fs.c:4396      OR R0,R1
.org 0x437E
    LDI16 RP0,0x0000 ; fs.c:4397      LDI16 RP0,0
.org 0x4382
    BEQ +2 ; fs.c:4398      BEQ +2
.org 0x4384
    INC16 RP0 ; fs.c:4399      INC16 RP0
.org 0x4386
    JR +4 ; fs.c:4400      JR L_410
.org 0x4388
    LDI16 RP0,0x0001 ; fs.c:4402      LDI16 RP0,1
.org 0x438C
    OR R0,R1 ; fs.c:4404      OR R0,R1
.org 0x438E
    BEQ +7 ; fs.c:4405      BEQ L_407
.org 0x4390
    LDI16 RP0,0x7201 ; fs.c:4407      LDI16 RP0,0x7201
.org 0x4394
    JMP 0x4429 ; fs.c:4408      JMP L_401
.org 0x4397
    LDXI R0,[RP3+4] ; fs.c:4411      LDXI R0,[RP3+4]
.org 0x439A
    LDI R1,0x00 ; fs.c:4412      LDI R1,0
.org 0x439D
    OR R0,R1 ; fs.c:4413      OR R0,R1
.org 0x439F
    LDI16 RP0,0x0000 ; fs.c:4414      LDI16 RP0,0
.org 0x43A3
    BNE +2 ; fs.c:4415      BNE +2
.org 0x43A5
    INC16 RP0 ; fs.c:4416      INC16 RP0
.org 0x43A7
    OR R0,R1 ; fs.c:4417      OR R0,R1
.org 0x43A9
    BEQ +6 ; fs.c:4418      BEQ L_425
.org 0x43AB
    LDI16 RP0,0x0000 ; fs.c:4420      LDI16 RP0,0x0000
.org 0x43AF
    JR +120 ; fs.c:4421      JR L_401
.org 0x43B1
    LDI16 RP0,0x8010 ; fs.c:4424      LDI16 RP0,c_736563746F72
.org 0x43B5
    LDI16 RP1,0x01E8 ; fs.c:4425      LDI16 RP1,0x01E8
.org 0x43B9
    ADD16 RP0,RP1 ; fs.c:4426      ADD16 RP0,RP1
.org 0x43BB
    PUSH16 RP0 ; fs.c:4427      PUSH16 RP0
.org 0x43BD
    LDI16 RP0,0x0008 ; fs.c:4428      LDI16 RP0,8
.org 0x43C1
    ADD16 RP0,RP3 ; fs.c:4429      ADD16 RP0,RP3
.org 0x43C3
    LDI16 RP1,0xFFFF ; fs.c:4430      LDI16 RP1,0xFFFF
.org 0x43C7
    STXI16 [RP0+0],RP1 ; fs.c:4431      STXI16 [RP0+0],RP1
.org 0x43CA
    STXI16 [RP0+2],RP1 ; fs.c:4432      STXI16 [RP0+2],RP1
.org 0x43CD
    LDXI16 RP1,[RP0+0] ; fs.c:4433      LDXI16 RP1,[RP0+0]
.org 0x43D0
    PUSH16 RP1 ; fs.c:4434      PUSH16 RP1
.org 0x43D2
    LDXI16 RP1,[RP0+2] ; fs.c:4435      LDXI16 RP1,[RP0+2]
.org 0x43D5
    PUSH16 RP1 ; fs.c:4436      PUSH16 RP1
.org 0x43D7
    CALL 0x2A05 ; fs.c:4437      CALL c_7075743332
.org 0x43DA
    ADJSP +6 ; fs.c:4438      ADJSP +6
.org 0x43DC
    LDI16 RP0,0x8010 ; fs.c:4439      LDI16 RP0,c_736563746F72
.org 0x43E0
    LDI16 RP1,0x01EC ; fs.c:4440      LDI16 RP1,0x01EC
.org 0x43E4
    ADD16 RP0,RP1 ; fs.c:4441      ADD16 RP0,RP1
.org 0x43E6
    PUSH16 RP0 ; fs.c:4442      PUSH16 RP0
.org 0x43E8
    LDI16 RP0,0x0008 ; fs.c:4443      LDI16 RP0,8
.org 0x43EC
    ADD16 RP0,RP3 ; fs.c:4444      ADD16 RP0,RP3
.org 0x43EE
    LDI16 RP1,0xFFFF ; fs.c:4445      LDI16 RP1,0xFFFF
.org 0x43F2
    STXI16 [RP0+0],RP1 ; fs.c:4446      STXI16 [RP0+0],RP1
.org 0x43F5
    STXI16 [RP0+2],RP1 ; fs.c:4447      STXI16 [RP0+2],RP1
.org 0x43F8
    LDXI16 RP1,[RP0+0] ; fs.c:4448      LDXI16 RP1,[RP0+0]
.org 0x43FB
    PUSH16 RP1 ; fs.c:4449      PUSH16 RP1
.org 0x43FD
    LDXI16 RP1,[RP0+2] ; fs.c:4450      LDXI16 RP1,[RP0+2]
.org 0x4400
    PUSH16 RP1 ; fs.c:4451      PUSH16 RP1
.org 0x4402
    CALL 0x2A05 ; fs.c:4452      CALL c_7075743332
.org 0x4405
    ADJSP +6 ; fs.c:4453      ADJSP +6
.org 0x4407
    MOV16 RP0,RP3 ; fs.c:4455      MOV16 RP0,RP3
.org 0x4409
    LDI16 RP1,0x0008 ; fs.c:4456      LDI16 RP1,8
.org 0x440D
    ADD16 RP1,RP3 ; fs.c:4457      ADD16 RP1,RP3
.org 0x440F
    CALL 0x4433 ; fs.c:4458      CALL __os_copy4
.org 0x4412
    MOV16 RP0,RP1 ; fs.c:4459      MOV16 RP0,RP1
.org 0x4414
    LDXI16 RP1,[RP0+0] ; fs.c:4460      LDXI16 RP1,[RP0+0]
.org 0x4417
    PUSH16 RP1 ; fs.c:4461      PUSH16 RP1
.org 0x4419
    LDXI16 RP1,[RP0+2] ; fs.c:4462      LDXI16 RP1,[RP0+2]
.org 0x441C
    PUSH16 RP1 ; fs.c:4463      PUSH16 RP1
.org 0x441E
    CALL 0x2D56 ; fs.c:4464      CALL c_77726974655F736563746F72
.org 0x4421
    ADJSP +4 ; fs.c:4465      ADJSP +4
.org 0x4423
    JR +4 ; fs.c:4466      JR L_401
.org 0x4425
    LDI16 RP0,0x0000 ; fs.c:4468      LDI16 RP0,0
.org 0x4429
    LDI16 RP1,0x0020 ; fs.c:4470      LDI16 RP1,32
.org 0x442D
    ADD16 RP3,RP1 ; fs.c:4471      ADD16 RP3,RP1
.org 0x442F
    RET ; fs.c:4472      RET
.org 0x4430
    HALT ; fs.c:4474      HALT
.org 0x4431
    JR -3 ; fs.c:4475      JR __frame_fault
.org 0x4433
    LDXI16 RP2,[RP0+0] ; fs.c:4477      LDXI16 RP2,[RP0+0]
.org 0x4436
    STXI16 [RP1+0],RP2 ; fs.c:4478      STXI16 [RP1+0],RP2
.org 0x4439
    LDXI16 RP2,[RP0+2] ; fs.c:4479      LDXI16 RP2,[RP0+2]
.org 0x443C
    STXI16 [RP1+2],RP2 ; fs.c:4480      STXI16 [RP1+2],RP2
.org 0x443F
    RET ; fs.c:4481      RET
.org 0x4440
    LDI16 RP1,0x0006 ; index.c:15      LDI16 RP1,6
.org 0x4444
    SUB16 RP3,RP1 ; index.c:16      SUB16 RP3,RP1
.org 0x4446
    LDI16 RP1,0xA000 ; index.c:17      LDI16 RP1,0xA000
.org 0x444A
    CMP16 RP3,RP1 ; index.c:18      CMP16 RP3,RP1
.org 0x444C
    BHS +3 ; index.c:19      BHS +3
.org 0x444E
    JMP 0x4834 ; index.c:20      JMP __frame_fault
.org 0x4451
    LDI16 RP1,0x0006 ; index.c:21      LDI16 RP1,6
.org 0x4455
    ADD16 RP3,RP1 ; index.c:22      ADD16 RP3,RP1
.org 0x4457
    RET ; index.c:23      RET
.org 0x4458
    LDI16 RP1,0x001A ; index.c:27      LDI16 RP1,26
.org 0x445C
    SUB16 RP3,RP1 ; index.c:28      SUB16 RP3,RP1
.org 0x445E
    LDI16 RP1,0xA000 ; index.c:29      LDI16 RP1,0xA000
.org 0x4462
    CMP16 RP3,RP1 ; index.c:30      CMP16 RP3,RP1
.org 0x4464
    BHS +3 ; index.c:31      BHS +3
.org 0x4466
    JMP 0x4834 ; index.c:32      JMP __frame_fault
.org 0x4469
    LDS16 RP0,[SP+6] ; index.c:33      LDS16 RP0,[SP+6]
.org 0x446C
    STXI16 [RP3+0],RP0 ; index.c:34      STXI16 [RP3+0],RP0
.org 0x446F
    LDS16 RP0,[SP+4] ; index.c:35      LDS16 RP0,[SP+4]
.org 0x4472
    STXI16 [RP3+2],RP0 ; index.c:36      STXI16 [RP3+2],RP0
.org 0x4475
    LDS16 RP0,[SP+2] ; index.c:37      LDS16 RP0,[SP+2]
.org 0x4478
    STXI16 [RP3+4],RP0 ; index.c:38      STXI16 [RP3+4],RP0
.org 0x447B
    LDI16 RP0,0x0000 ; index.c:44      LDI16 RP0,0x0000
.org 0x447F
    STXI16 [RP3+6],RP0 ; index.c:45      STXI16 [RP3+6],RP0
.org 0x4482
    LDXI16 RP0,[RP3+6] ; index.c:47      LDXI16 RP0,[RP3+6]
.org 0x4485
    LDXI16 RP1,[RP3+4] ; index.c:48      LDXI16 RP1,[RP3+4]
.org 0x4488
    CMP16 RP0,RP1 ; index.c:49      CMP16 RP0,RP1
.org 0x448A
    BLO +3 ; index.c:50      BLO +3
.org 0x448C
    JMP 0x463E ; index.c:51      JMP L_10
.org 0x448F
    MOV16 RP0,RP3 ; index.c:53      MOV16 RP0,RP3
.org 0x4491
    LDI16 RP1,0x000E ; index.c:54      LDI16 RP1,14
.org 0x4495
    ADD16 RP1,RP3 ; index.c:55      ADD16 RP1,RP3
.org 0x4497
    CALL 0x4837 ; index.c:56      CALL __os_copy4
.org 0x449A
    MOV16 RP0,RP1 ; index.c:57      MOV16 RP0,RP1
.org 0x449C
    PUSH16 RP0 ; index.c:58      PUSH16 RP0
.org 0x449E
    LDI16 RP0,0x0003 ; index.c:59      LDI16 RP0,0x0003
.org 0x44A2
    MOV16 RP2,RP0 ; index.c:60      MOV16 RP2,RP0
.org 0x44A4
    LDI16 RP0,0x0012 ; index.c:61      LDI16 RP0,18
.org 0x44A8
    ADD16 RP0,RP3 ; index.c:62      ADD16 RP0,RP3
.org 0x44AA
    STX16 [RP0],RP2 ; index.c:63      STX16 [RP0],RP2
.org 0x44AC
    LDI16 RP1,0x0000 ; index.c:64      LDI16 RP1,0
.org 0x44B0
    TEST R5,R5 ; index.c:65      TEST R5,R5
.org 0x44B2
    BPL +4 ; index.c:66      BPL +4
.org 0x44B4
    LDI16 RP1,0xFFFF ; index.c:67      LDI16 RP1,65535
.org 0x44B8
    STXI16 [RP0+2],RP1 ; index.c:68      STXI16 [RP0+2],RP1
.org 0x44BB
    MOV16 RP1,RP0 ; index.c:69      MOV16 RP1,RP0
.org 0x44BD
    POP16 RP0 ; index.c:70      POP16 RP0
.org 0x44BF
    PUSH16 RP3 ; index.c:71      PUSH16 RP3
.org 0x44C1
    LDXI16 RP2,[RP0+2] ; index.c:72      LDXI16 RP2,[RP0+2]
.org 0x44C4
    LDXI16 RP3,[RP1+2] ; index.c:73      LDXI16 RP3,[RP1+2]
.org 0x44C7
    CMP16 RP2,RP3 ; index.c:74      CMP16 RP2,RP3
.org 0x44C9
    BLO +16 ; index.c:75      BLO L_16
.org 0x44CB
    BNE +20 ; index.c:76      BNE L_17
.org 0x44CD
    LDXI16 RP2,[RP0+0] ; index.c:77      LDXI16 RP2,[RP0+0]
.org 0x44D0
    LDXI16 RP3,[RP1+0] ; index.c:78      LDXI16 RP3,[RP1+0]
.org 0x44D3
    CMP16 RP2,RP3 ; index.c:79      CMP16 RP2,RP3
.org 0x44D5
    BLO +4 ; index.c:80      BLO L_16
.org 0x44D7
    BNE +8 ; index.c:81      BNE L_17
.org 0x44D9
    JR +12 ; index.c:82      JR L_18
.org 0x44DB
    LDI16 RP0,0x0001 ; index.c:84      LDI16 RP0,1
.org 0x44DF
    JR +10 ; index.c:85      JR L_19
.org 0x44E1
    LDI16 RP0,0x0000 ; index.c:87      LDI16 RP0,0
.org 0x44E5
    JR +4 ; index.c:88      JR L_19
.org 0x44E7
    LDI16 RP0,0x0000 ; index.c:90      LDI16 RP0,0
.org 0x44EB
    POP16 RP3 ; index.c:92      POP16 RP3
.org 0x44ED
    OR R0,R1 ; index.c:93      OR R0,R1
.org 0x44EF
    BNE +50 ; index.c:94      BNE L_14
.org 0x44F1
    MOV16 RP0,RP3 ; index.c:96      MOV16 RP0,RP3
.org 0x44F3
    LDI16 RP1,0x0016 ; index.c:97      LDI16 RP1,22
.org 0x44F7
    ADD16 RP1,RP3 ; index.c:98      ADD16 RP1,RP3
.org 0x44F9
    CALL 0x4837 ; index.c:99      CALL __os_copy4
.org 0x44FC
    MOV16 RP0,RP1 ; index.c:100      MOV16 RP0,RP1
.org 0x44FE
    LDXI16 RP1,[RP0+0] ; index.c:101      LDXI16 RP1,[RP0+0]
.org 0x4501
    PUSH16 RP1 ; index.c:102      PUSH16 RP1
.org 0x4503
    LDXI16 RP1,[RP0+2] ; index.c:103      LDXI16 RP1,[RP0+2]
.org 0x4506
    PUSH16 RP1 ; index.c:104      PUSH16 RP1
.org 0x4508
    CALL 0x2BF6 ; index.c:105      CALL c_6C6567616C
.org 0x450B
    ADJSP +4 ; index.c:106      ADJSP +4
.org 0x450D
    OR R0,R1 ; index.c:107      OR R0,R1
.org 0x450F
    LDI16 RP0,0x0000 ; index.c:108      LDI16 RP0,0
.org 0x4513
    BNE +2 ; index.c:109      BNE +2
.org 0x4515
    INC16 RP0 ; index.c:110      INC16 RP0
.org 0x4517
    OR R0,R1 ; index.c:111      OR R0,R1
.org 0x4519
    LDI16 RP0,0x0000 ; index.c:112      LDI16 RP0,0
.org 0x451D
    BEQ +2 ; index.c:113      BEQ +2
.org 0x451F
    INC16 RP0 ; index.c:114      INC16 RP0
.org 0x4521
    JR +4 ; index.c:115      JR L_15
.org 0x4523
    LDI16 RP0,0x0001 ; index.c:117      LDI16 RP0,1
.org 0x4527
    OR R0,R1 ; index.c:119      OR R0,R1
.org 0x4529
    BEQ +7 ; index.c:120      BEQ L_12
.org 0x452B
    LDI16 RP0,0x7202 ; index.c:122      LDI16 RP0,0x7202
.org 0x452F
    JMP 0x4648 ; index.c:123      JMP L_1
.org 0x4532
    LDI16 RP0,0x0018 ; index.c:126      LDI16 RP0,0x0018
.org 0x4536
    PUSH16 RP0 ; index.c:127      PUSH16 RP0
.org 0x4538
    LDXI16 RP0,[RP3+6] ; index.c:128      LDXI16 RP0,[RP3+6]
.org 0x453B
    SHL R0 ; index.c:129      SHL R0
.org 0x453D
    RCL R1 ; index.c:130      RCL R1
.org 0x453F
    SHL R0 ; index.c:131      SHL R0
.org 0x4541
    RCL R1 ; index.c:132      RCL R1
.org 0x4543
    PUSH16 RP0 ; index.c:133      PUSH16 RP0
.org 0x4545
    MOV16 RP0,RP3 ; index.c:134      MOV16 RP0,RP3
.org 0x4547
    PUSH16 RP0 ; index.c:135      PUSH16 RP0
.org 0x4549
    LDI16 RP0,0x0004 ; index.c:136      LDI16 RP0,0x0004
.org 0x454D
    PUSH16 RP0 ; index.c:137      PUSH16 RP0
.org 0x454F
    CALL 0x7AD6 ; index.c:138      CALL c_61686E385F62616E6B5F7772697465
.org 0x4552
    ADJSP +8 ; index.c:139      ADJSP +8
.org 0x4554
    STXI16 [RP3+8],RP0 ; index.c:140      STXI16 [RP3+8],RP0
.org 0x4557
    LDXI16 RP0,[RP3+8] ; index.c:141      LDXI16 RP0,[RP3+8]
.org 0x455A
    OR R0,R1 ; index.c:142      OR R0,R1
.org 0x455C
    BEQ +6 ; index.c:143      BEQ L_20
.org 0x455E
    LDXI16 RP0,[RP3+8] ; index.c:145      LDXI16 RP0,[RP3+8]
.org 0x4561
    JMP 0x4648 ; index.c:146      JMP L_1
.org 0x4564
    MOV16 RP0,RP3 ; index.c:149      MOV16 RP0,RP3
.org 0x4566
    LDI16 RP1,0x000E ; index.c:150      LDI16 RP1,14
.org 0x456A
    ADD16 RP1,RP3 ; index.c:151      ADD16 RP1,RP3
.org 0x456C
    CALL 0x4837 ; index.c:152      CALL __os_copy4
.org 0x456F
    MOV16 RP0,RP1 ; index.c:153      MOV16 RP0,RP1
.org 0x4571
    LDXI16 RP1,[RP0+0] ; index.c:154      LDXI16 RP1,[RP0+0]
.org 0x4574
    PUSH16 RP1 ; index.c:155      PUSH16 RP1
.org 0x4576
    LDXI16 RP1,[RP0+2] ; index.c:156      LDXI16 RP1,[RP0+2]
.org 0x4579
    PUSH16 RP1 ; index.c:157      PUSH16 RP1
.org 0x457B
    LDI16 RP0,0x000A ; index.c:158      LDI16 RP0,10
.org 0x457F
    ADD16 RP0,RP3 ; index.c:159      ADD16 RP0,RP3
.org 0x4581
    PUSH16 RP0 ; index.c:160      PUSH16 RP0
.org 0x4583
    CALL 0x2F36 ; index.c:161      CALL c_6661745F676574
.org 0x4586
    ADJSP +6 ; index.c:162      ADJSP +6
.org 0x4588
    STXI16 [RP3+8],RP0 ; index.c:163      STXI16 [RP3+8],RP0
.org 0x458B
    LDXI16 RP0,[RP3+8] ; index.c:164      LDXI16 RP0,[RP3+8]
.org 0x458E
    OR R0,R1 ; index.c:165      OR R0,R1
.org 0x4590
    BEQ +6 ; index.c:166      BEQ L_22
.org 0x4592
    LDXI16 RP0,[RP3+8] ; index.c:168      LDXI16 RP0,[RP3+8]
.org 0x4595
    JMP 0x4648 ; index.c:169      JMP L_1
.org 0x4598
    LDXI16 RP0,[RP3+6] ; index.c:172      LDXI16 RP0,[RP3+6]
.org 0x459B
    PUSH16 RP0 ; index.c:173      PUSH16 RP0
.org 0x459D
    LDXI16 RP0,[RP3+4] ; index.c:174      LDXI16 RP0,[RP3+4]
.org 0x45A0
    DEC16 RP0 ; index.c:175      DEC16 RP0
.org 0x45A2
    MOV16 RP1,RP0 ; index.c:176      MOV16 RP1,RP0
.org 0x45A4
    POP16 RP0 ; index.c:177      POP16 RP0
.org 0x45A6
    CMP16 RP0,RP1 ; index.c:178      CMP16 RP0,RP1
.org 0x45A8
    BNE +101 ; index.c:179      BNE L_26
.org 0x45AA
    LDI16 RP0,0x000A ; index.c:181      LDI16 RP0,10
.org 0x45AE
    ADD16 RP0,RP3 ; index.c:182      ADD16 RP0,RP3
.org 0x45B0
    LDI16 RP1,0x000E ; index.c:183      LDI16 RP1,14
.org 0x45B4
    ADD16 RP1,RP3 ; index.c:184      ADD16 RP1,RP3
.org 0x45B6
    CALL 0x4837 ; index.c:185      CALL __os_copy4
.org 0x45B9
    MOV16 RP0,RP1 ; index.c:186      MOV16 RP0,RP1
.org 0x45BB
    PUSH16 RP0 ; index.c:187      PUSH16 RP0
.org 0x45BD
    LDI16 RP0,0x0012 ; index.c:188      LDI16 RP0,18
.org 0x45C1
    ADD16 RP0,RP3 ; index.c:189      ADD16 RP0,RP3
.org 0x45C3
    LDI16 RP1,0xFFFF ; index.c:190      LDI16 RP1,0xFFFF
.org 0x45C7
    STXI16 [RP0+0],RP1 ; index.c:191      STXI16 [RP0+0],RP1
.org 0x45CA
    LDI16 RP1,0x0FFF ; index.c:192      LDI16 RP1,0x0FFF
.org 0x45CE
    STXI16 [RP0+2],RP1 ; index.c:193      STXI16 [RP0+2],RP1
.org 0x45D1
    MOV16 RP1,RP0 ; index.c:194      MOV16 RP1,RP0
.org 0x45D3
    POP16 RP0 ; index.c:195      POP16 RP0
.org 0x45D5
    PUSH16 RP3 ; index.c:196      PUSH16 RP3
.org 0x45D7
    LDXI16 RP2,[RP0+2] ; index.c:197      LDXI16 RP2,[RP0+2]
.org 0x45DA
    LDXI16 RP3,[RP1+2] ; index.c:198      LDXI16 RP3,[RP1+2]
.org 0x45DD
    CMP16 RP2,RP3 ; index.c:199      CMP16 RP2,RP3
.org 0x45DF
    BLO +16 ; index.c:200      BLO L_28
.org 0x45E1
    BNE +20 ; index.c:201      BNE L_29
.org 0x45E3
    LDXI16 RP2,[RP0+0] ; index.c:202      LDXI16 RP2,[RP0+0]
.org 0x45E6
    LDXI16 RP3,[RP1+0] ; index.c:203      LDXI16 RP3,[RP1+0]
.org 0x45E9
    CMP16 RP2,RP3 ; index.c:204      CMP16 RP2,RP3
.org 0x45EB
    BLO +4 ; index.c:205      BLO L_28
.org 0x45ED
    BNE +8 ; index.c:206      BNE L_29
.org 0x45EF
    JR +12 ; index.c:207      JR L_30
.org 0x45F1
    LDI16 RP0,0x0001 ; index.c:209      LDI16 RP0,1
.org 0x45F5
    JR +10 ; index.c:210      JR L_31
.org 0x45F7
    LDI16 RP0,0x0001 ; index.c:212      LDI16 RP0,1
.org 0x45FB
    JR +4 ; index.c:213      JR L_31
.org 0x45FD
    LDI16 RP0,0x0000 ; index.c:215      LDI16 RP0,0
.org 0x4601
    POP16 RP3 ; index.c:217      POP16 RP3
.org 0x4603
    OR R0,R1 ; index.c:218      OR R0,R1
.org 0x4605
    LDI16 RP0,0x0000 ; index.c:219      LDI16 RP0,0
.org 0x4609
    BEQ +2 ; index.c:220      BEQ +2
.org 0x460B
    INC16 RP0 ; index.c:221      INC16 RP0
.org 0x460D
    JR +4 ; index.c:222      JR L_27
.org 0x460F
    LDI16 RP0,0x0000 ; index.c:224      LDI16 RP0,0
.org 0x4613
    OR R0,R1 ; index.c:226      OR R0,R1
.org 0x4615
    BEQ +6 ; index.c:227      BEQ L_24
.org 0x4617
    LDI16 RP0,0x7202 ; index.c:229      LDI16 RP0,0x7202
.org 0x461B
    JR +43 ; index.c:230      JR L_1
.org 0x461D
    LDI16 RP0,0x000A ; index.c:233      LDI16 RP0,10
.org 0x4621
    ADD16 RP0,RP3 ; index.c:234      ADD16 RP0,RP3
.org 0x4623
    LDI16 RP1,0x000E ; index.c:235      LDI16 RP1,14
.org 0x4627
    ADD16 RP1,RP3 ; index.c:236      ADD16 RP1,RP3
.org 0x4629
    CALL 0x4837 ; index.c:237      CALL __os_copy4
.org 0x462C
    MOV16 RP0,RP1 ; index.c:238      MOV16 RP0,RP1
.org 0x462E
    MOV16 RP1,RP3 ; index.c:239      MOV16 RP1,RP3
.org 0x4630
    CALL 0x4837 ; index.c:240      CALL __os_copy4
.org 0x4633
    LDXI16 RP0,[RP3+6] ; index.c:244      LDXI16 RP0,[RP3+6]
.org 0x4636
    INC16 RP0 ; index.c:245      INC16 RP0
.org 0x4638
    STXI16 [RP3+6],RP0 ; index.c:246      STXI16 [RP3+6],RP0
.org 0x463B
    JMP 0x4482 ; index.c:247      JMP L_8
.org 0x463E
    LDI16 RP0,0x0000 ; index.c:251      LDI16 RP0,0x0000
.org 0x4642
    JR +4 ; index.c:252      JR L_1
.org 0x4644
    LDI16 RP0,0x0000 ; index.c:254      LDI16 RP0,0
.org 0x4648
    LDI16 RP1,0x001A ; index.c:256      LDI16 RP1,26
.org 0x464C
    ADD16 RP3,RP1 ; index.c:257      ADD16 RP3,RP1
.org 0x464E
    RET ; index.c:258      RET
.org 0x464F
    LDI16 RP1,0x001A ; index.c:262      LDI16 RP1,26
.org 0x4653
    SUB16 RP3,RP1 ; index.c:263      SUB16 RP3,RP1
.org 0x4655
    LDI16 RP1,0xA000 ; index.c:264      LDI16 RP1,0xA000
.org 0x4659
    CMP16 RP3,RP1 ; index.c:265      CMP16 RP3,RP1
.org 0x465B
    BHS +3 ; index.c:266      BHS +3
.org 0x465D
    JMP 0x4834 ; index.c:267      JMP __frame_fault
.org 0x4660
    LDS16 RP0,[SP+8] ; index.c:268      LDS16 RP0,[SP+8]
.org 0x4663
    STXI16 [RP3+0],RP0 ; index.c:269      STXI16 [RP3+0],RP0
.org 0x4666
    LDS16 RP0,[SP+6] ; index.c:270      LDS16 RP0,[SP+6]
.org 0x4669
    STXI16 [RP3+2],RP0 ; index.c:271      STXI16 [RP3+2],RP0
.org 0x466C
    LDS16 RP0,[SP+4] ; index.c:272      LDS16 RP0,[SP+4]
.org 0x466F
    STXI16 [RP3+4],RP0 ; index.c:273      STXI16 [RP3+4],RP0
.org 0x4672
    LDS16 RP0,[SP+2] ; index.c:274      LDS16 RP0,[SP+2]
.org 0x4675
    STXI16 [RP3+6],RP0 ; index.c:275      STXI16 [RP3+6],RP0
.org 0x4678
    LDXI16 RP0,[RP3+6] ; index.c:283      LDXI16 RP0,[RP3+6]
.org 0x467B
    OR R0,R1 ; index.c:284      OR R0,R1
.org 0x467D
    BNE +3 ; index.c:285      BNE +3
.org 0x467F
    JMP 0x4823 ; index.c:286      JMP L_42
.org 0x4682
    MOV16 RP0,RP3 ; index.c:288      MOV16 RP0,RP3
.org 0x4684
    LDI16 RP1,0x0012 ; index.c:289      LDI16 RP1,18
.org 0x4688
    ADD16 RP1,RP3 ; index.c:290      ADD16 RP1,RP3
.org 0x468A
    CALL 0x4837 ; index.c:291      CALL __os_copy4
.org 0x468D
    MOV16 RP0,RP1 ; index.c:292      MOV16 RP0,RP1
.org 0x468F
    LDX16 RP0,[RP0] ; index.c:293      LDX16 RP0,[RP0]
.org 0x4691
    ANDI R1,0x01 ; index.c:294      ANDI R1,1
.org 0x4694
    STXI16 [RP3+14],RP0 ; index.c:295      STXI16 [RP3+14],RP0
.org 0x4697
    LDI16 RP0,0x0200 ; index.c:296      LDI16 RP0,0x0200
.org 0x469B
    LDXI16 RP1,[RP3+14] ; index.c:297      LDXI16 RP1,[RP3+14]
.org 0x469E
    SUB16 RP0,RP1 ; index.c:298      SUB16 RP0,RP1
.org 0x46A0
    STXI16 [RP3+16],RP0 ; index.c:299      STXI16 [RP3+16],RP0
.org 0x46A3
    LDXI16 RP0,[RP3+16] ; index.c:300      LDXI16 RP0,[RP3+16]
.org 0x46A6
    LDXI16 RP1,[RP3+6] ; index.c:301      LDXI16 RP1,[RP3+6]
.org 0x46A9
    CMP16 RP0,RP1 ; index.c:302      CMP16 RP0,RP1
.org 0x46AB
    BLS +6 ; index.c:303      BLS L_44
.org 0x46AD
    LDXI16 RP0,[RP3+6] ; index.c:305      LDXI16 RP0,[RP3+6]
.org 0x46B0
    STXI16 [RP3+16],RP0 ; index.c:306      STXI16 [RP3+16],RP0
.org 0x46B3
    LDI16 RP0,0x0018 ; index.c:309      LDI16 RP0,0x0018
.org 0x46B7
    PUSH16 RP0 ; index.c:310      PUSH16 RP0
.org 0x46B9
    MOV16 RP0,RP3 ; index.c:311      MOV16 RP0,RP3
.org 0x46BB
    LDI16 RP1,0x0012 ; index.c:312      LDI16 RP1,18
.org 0x46BF
    ADD16 RP1,RP3 ; index.c:313      ADD16 RP1,RP3
.org 0x46C1
    CALL 0x4837 ; index.c:314      CALL __os_copy4
.org 0x46C4
    MOV16 RP0,RP1 ; index.c:315      MOV16 RP0,RP1
.org 0x46C6
    LDI R5,0x00 ; index.c:316      LDI R5,0
.org 0x46C9
    LDXI R4,[RP0+1] ; index.c:317      LDXI R4,[RP0+1]
.org 0x46CC
    STXI [RP0+0],R4 ; index.c:318      STXI [RP0+0],R4
.org 0x46CF
    LDXI R4,[RP0+2] ; index.c:319      LDXI R4,[RP0+2]
.org 0x46D2
    STXI [RP0+1],R4 ; index.c:320      STXI [RP0+1],R4
.org 0x46D5
    LDXI R4,[RP0+3] ; index.c:321      LDXI R4,[RP0+3]
.org 0x46D8
    STXI [RP0+2],R4 ; index.c:322      STXI [RP0+2],R4
.org 0x46DB
    STXI [RP0+3],R5 ; index.c:323      STXI [RP0+3],R5
.org 0x46DE
    LDXI R4,[RP0+3] ; index.c:324      LDXI R4,[RP0+3]
.org 0x46E1
    SHR R4 ; index.c:325      SHR R4
.org 0x46E3
    STXI [RP0+3],R4 ; index.c:326      STXI [RP0+3],R4
.org 0x46E6
    LDXI R4,[RP0+2] ; index.c:327      LDXI R4,[RP0+2]
.org 0x46E9
    RCR R4 ; index.c:328      RCR R4
.org 0x46EB
    STXI [RP0+2],R4 ; index.c:329      STXI [RP0+2],R4
.org 0x46EE
    LDXI R4,[RP0+1] ; index.c:330      LDXI R4,[RP0+1]
.org 0x46F1
    RCR R4 ; index.c:331      RCR R4
.org 0x46F3
    STXI [RP0+1],R4 ; index.c:332      STXI [RP0+1],R4
.org 0x46F6
    LDXI R4,[RP0+0] ; index.c:333      LDXI R4,[RP0+0]
.org 0x46F9
    RCR R4 ; index.c:334      RCR R4
.org 0x46FB
    STXI [RP0+0],R4 ; index.c:335      STXI [RP0+0],R4
.org 0x46FE
    LDX16 RP0,[RP0] ; index.c:336      LDX16 RP0,[RP0]
.org 0x4700
    SHL R0 ; index.c:337      SHL R0
.org 0x4702
    RCL R1 ; index.c:338      RCL R1
.org 0x4704
    SHL R0 ; index.c:339      SHL R0
.org 0x4706
    RCL R1 ; index.c:340      RCL R1
.org 0x4708
    PUSH16 RP0 ; index.c:341      PUSH16 RP0
.org 0x470A
    LDI16 RP0,0x0008 ; index.c:342      LDI16 RP0,8
.org 0x470E
    ADD16 RP0,RP3 ; index.c:343      ADD16 RP0,RP3
.org 0x4710
    PUSH16 RP0 ; index.c:344      PUSH16 RP0
.org 0x4712
    LDI16 RP0,0x0004 ; index.c:345      LDI16 RP0,0x0004
.org 0x4716
    PUSH16 RP0 ; index.c:346      PUSH16 RP0
.org 0x4718
    CALL 0x7998 ; index.c:347      CALL c_61686E385F62616E6B5F72656164
.org 0x471B
    ADJSP +8 ; index.c:348      ADJSP +8
.org 0x471D
    STXI16 [RP3+12],RP0 ; index.c:349      STXI16 [RP3+12],RP0
.org 0x4720
    LDXI16 RP0,[RP3+12] ; index.c:350      LDXI16 RP0,[RP3+12]
.org 0x4723
    OR R0,R1 ; index.c:351      OR R0,R1
.org 0x4725
    BEQ +6 ; index.c:352      BEQ L_46
.org 0x4727
    LDXI16 RP0,[RP3+12] ; index.c:354      LDXI16 RP0,[RP3+12]
.org 0x472A
    JMP 0x482D ; index.c:355      JMP L_32
.org 0x472D
    LDI16 RP0,0x8415 ; index.c:358      LDI16 RP0,c_646174615F7374617274
.org 0x4731
    LDI16 RP1,0x0012 ; index.c:359      LDI16 RP1,18
.org 0x4735
    ADD16 RP1,RP3 ; index.c:360      ADD16 RP1,RP3
.org 0x4737
    CALL 0x4837 ; index.c:361      CALL __os_copy4
.org 0x473A
    MOV16 RP0,RP1 ; index.c:362      MOV16 RP0,RP1
.org 0x473C
    PUSH16 RP0 ; index.c:363      PUSH16 RP0
.org 0x473E
    LDI16 RP0,0x0008 ; index.c:364      LDI16 RP0,8
.org 0x4742
    ADD16 RP0,RP3 ; index.c:365      ADD16 RP0,RP3
.org 0x4744
    LDI16 RP1,0x0016 ; index.c:366      LDI16 RP1,22
.org 0x4748
    ADD16 RP1,RP3 ; index.c:367      ADD16 RP1,RP3
.org 0x474A
    CALL 0x4837 ; index.c:368      CALL __os_copy4
.org 0x474D
    MOV16 RP0,RP1 ; index.c:369      MOV16 RP0,RP1
.org 0x474F
    MOV16 RP1,RP0 ; index.c:370      MOV16 RP1,RP0
.org 0x4751
    POP16 RP0 ; index.c:371      POP16 RP0
.org 0x4753
    PUSH16 RP3 ; index.c:372      PUSH16 RP3
.org 0x4755
    LDXI16 RP2,[RP0+0] ; index.c:373      LDXI16 RP2,[RP0+0]
.org 0x4758
    LDXI16 RP3,[RP1+0] ; index.c:374      LDXI16 RP3,[RP1+0]
.org 0x475B
    ADD16 RP2,RP3 ; index.c:375      ADD16 RP2,RP3
.org 0x475D
    STXI16 [RP0+0],RP2 ; index.c:376      STXI16 [RP0+0],RP2
.org 0x4760
    LDXI16 RP2,[RP0+2] ; index.c:377      LDXI16 RP2,[RP0+2]
.org 0x4763
    LDXI16 RP3,[RP1+2] ; index.c:378      LDXI16 RP3,[RP1+2]
.org 0x4766
    ADC16 RP2,RP3 ; index.c:379      ADC16 RP2,RP3
.org 0x4768
    STXI16 [RP0+2],RP2 ; index.c:380      STXI16 [RP0+2],RP2
.org 0x476B
    POP16 RP3 ; index.c:381      POP16 RP3
.org 0x476D
    LDI16 RP2,0x0002 ; index.c:382      LDI16 RP2,2
.org 0x4771
    LDXI16 RP1,[RP0+0] ; index.c:383      LDXI16 RP1,[RP0+0]
.org 0x4774
    SUB16 RP1,RP2 ; index.c:384      SUB16 RP1,RP2
.org 0x4776
    STXI16 [RP0+0],RP1 ; index.c:385      STXI16 [RP0+0],RP1
.org 0x4779
    LDI16 RP2,0x0000 ; index.c:386      LDI16 RP2,0
.org 0x477D
    LDXI16 RP1,[RP0+2] ; index.c:387      LDXI16 RP1,[RP0+2]
.org 0x4780
    SBC16 RP1,RP2 ; index.c:388      SBC16 RP1,RP2
.org 0x4782
    STXI16 [RP0+2],RP1 ; index.c:389      STXI16 [RP0+2],RP1
.org 0x4785
    LDXI16 RP1,[RP0+0] ; index.c:390      LDXI16 RP1,[RP0+0]
.org 0x4788
    PUSH16 RP1 ; index.c:391      PUSH16 RP1
.org 0x478A
    LDXI16 RP1,[RP0+2] ; index.c:392      LDXI16 RP1,[RP0+2]
.org 0x478D
    PUSH16 RP1 ; index.c:393      PUSH16 RP1
.org 0x478F
    LDI16 RP0,0x8210 ; index.c:394      LDI16 RP0,c_7472616E73666572
.org 0x4793
    PUSH16 RP0 ; index.c:395      PUSH16 RP0
.org 0x4795
    CALL 0x2CE5 ; index.c:396      CALL c_726561645F736563746F72
.org 0x4798
    ADJSP +6 ; index.c:397      ADJSP +6
.org 0x479A
    STXI16 [RP3+12],RP0 ; index.c:398      STXI16 [RP3+12],RP0
.org 0x479D
    LDXI16 RP0,[RP3+12] ; index.c:399      LDXI16 RP0,[RP3+12]
.org 0x47A0
    OR R0,R1 ; index.c:400      OR R0,R1
.org 0x47A2
    BEQ +6 ; index.c:401      BEQ L_48
.org 0x47A4
    LDXI16 RP0,[RP3+12] ; index.c:403      LDXI16 RP0,[RP3+12]
.org 0x47A7
    JMP 0x482D ; index.c:404      JMP L_32
.org 0x47AA
    LDI16 RP0,0x8210 ; index.c:407      LDI16 RP0,c_7472616E73666572
.org 0x47AE
    LDXI16 RP1,[RP3+14] ; index.c:408      LDXI16 RP1,[RP3+14]
.org 0x47B1
    ADD16 RP0,RP1 ; index.c:409      ADD16 RP0,RP1
.org 0x47B3
    PUSH16 RP0 ; index.c:410      PUSH16 RP0
.org 0x47B5
    LDXI16 RP0,[RP3+4] ; index.c:411      LDXI16 RP0,[RP3+4]
.org 0x47B8
    PUSH16 RP0 ; index.c:412      PUSH16 RP0
.org 0x47BA
    LDXI16 RP0,[RP3+16] ; index.c:413      LDXI16 RP0,[RP3+16]
.org 0x47BD
    PUSH16 RP0 ; index.c:414      PUSH16 RP0
.org 0x47BF
    CALL 0x2ADD ; index.c:415      CALL c_62797465735F636F7079
.org 0x47C2
    ADJSP +6 ; index.c:416      ADJSP +6
.org 0x47C4
    LDXI16 RP0,[RP3+4] ; index.c:417      LDXI16 RP0,[RP3+4]
.org 0x47C7
    LDXI16 RP1,[RP3+16] ; index.c:418      LDXI16 RP1,[RP3+16]
.org 0x47CA
    ADD16 RP0,RP1 ; index.c:419      ADD16 RP0,RP1
.org 0x47CC
    STXI16 [RP3+4],RP0 ; index.c:420      STXI16 [RP3+4],RP0
.org 0x47CF
    MOV16 RP0,RP3 ; index.c:421      MOV16 RP0,RP3
.org 0x47D1
    LDI16 RP1,0x0012 ; index.c:422      LDI16 RP1,18
.org 0x47D5
    ADD16 RP1,RP3 ; index.c:423      ADD16 RP1,RP3
.org 0x47D7
    CALL 0x4837 ; index.c:424      CALL __os_copy4
.org 0x47DA
    MOV16 RP0,RP1 ; index.c:425      MOV16 RP0,RP1
.org 0x47DC
    PUSH16 RP0 ; index.c:426      PUSH16 RP0
.org 0x47DE
    LDXI16 RP0,[RP3+16] ; index.c:427      LDXI16 RP0,[RP3+16]
.org 0x47E1
    MOV16 RP2,RP0 ; index.c:428      MOV16 RP2,RP0
.org 0x47E3
    LDI16 RP0,0x0016 ; index.c:429      LDI16 RP0,22
.org 0x47E7
    ADD16 RP0,RP3 ; index.c:430      ADD16 RP0,RP3
.org 0x47E9
    STX16 [RP0],RP2 ; index.c:431      STX16 [RP0],RP2
.org 0x47EB
    LDI16 RP1,0x0000 ; index.c:432      LDI16 RP1,0
.org 0x47EF
    STXI16 [RP0+2],RP1 ; index.c:433      STXI16 [RP0+2],RP1
.org 0x47F2
    MOV16 RP1,RP0 ; index.c:434      MOV16 RP1,RP0
.org 0x47F4
    POP16 RP0 ; index.c:435      POP16 RP0
.org 0x47F6
    PUSH16 RP3 ; index.c:436      PUSH16 RP3
.org 0x47F8
    LDXI16 RP2,[RP0+0] ; index.c:437      LDXI16 RP2,[RP0+0]
.org 0x47FB
    LDXI16 RP3,[RP1+0] ; index.c:438      LDXI16 RP3,[RP1+0]
.org 0x47FE
    ADD16 RP2,RP3 ; index.c:439      ADD16 RP2,RP3
.org 0x4800
    STXI16 [RP0+0],RP2 ; index.c:440      STXI16 [RP0+0],RP2
.org 0x4803
    LDXI16 RP2,[RP0+2] ; index.c:441      LDXI16 RP2,[RP0+2]
.org 0x4806
    LDXI16 RP3,[RP1+2] ; index.c:442      LDXI16 RP3,[RP1+2]
.org 0x4809
    ADC16 RP2,RP3 ; index.c:443      ADC16 RP2,RP3
.org 0x480B
    STXI16 [RP0+2],RP2 ; index.c:444      STXI16 [RP0+2],RP2
.org 0x480E
    POP16 RP3 ; index.c:445      POP16 RP3
.org 0x4810
    MOV16 RP1,RP3 ; index.c:446      MOV16 RP1,RP3
.org 0x4812
    CALL 0x4837 ; index.c:447      CALL __os_copy4
.org 0x4815
    LDXI16 RP0,[RP3+6] ; index.c:448      LDXI16 RP0,[RP3+6]
.org 0x4818
    LDXI16 RP1,[RP3+16] ; index.c:449      LDXI16 RP1,[RP3+16]
.org 0x481B
    SUB16 RP0,RP1 ; index.c:450      SUB16 RP0,RP1
.org 0x481D
    STXI16 [RP3+6],RP0 ; index.c:451      STXI16 [RP3+6],RP0
.org 0x4820
    JMP 0x4678 ; index.c:455      JMP L_40
.org 0x4823
    LDI16 RP0,0x0000 ; index.c:459      LDI16 RP0,0x0000
.org 0x4827
    JR +4 ; index.c:460      JR L_32
.org 0x4829
    LDI16 RP0,0x0000 ; index.c:462      LDI16 RP0,0
.org 0x482D
    LDI16 RP1,0x001A ; index.c:464      LDI16 RP1,26
.org 0x4831
    ADD16 RP3,RP1 ; index.c:465      ADD16 RP3,RP1
.org 0x4833
    RET ; index.c:466      RET
.org 0x4834
    HALT ; index.c:468      HALT
.org 0x4835
    JR -3 ; index.c:469      JR __frame_fault
.org 0x4837
    LDXI16 RP2,[RP0+0] ; index.c:471      LDXI16 RP2,[RP0+0]
.org 0x483A
    STXI16 [RP1+0],RP2 ; index.c:472      STXI16 [RP1+0],RP2
.org 0x483D
    LDXI16 RP2,[RP0+2] ; index.c:473      LDXI16 RP2,[RP0+2]
.org 0x4840
    STXI16 [RP1+2],RP2 ; index.c:474      STXI16 [RP1+2],RP2
.org 0x4843
    RET ; index.c:475      RET
.org 0x4844
    LDI16 RP1,0x0006 ; launch.c:24      LDI16 RP1,6
.org 0x4848
    SUB16 RP3,RP1 ; launch.c:25      SUB16 RP3,RP1
.org 0x484A
    LDI16 RP1,0xA000 ; launch.c:26      LDI16 RP1,0xA000
.org 0x484E
    CMP16 RP3,RP1 ; launch.c:27      CMP16 RP3,RP1
.org 0x4850
    BHS +3 ; launch.c:28      BHS +3
.org 0x4852
    JMP 0x5271 ; launch.c:29      JMP __frame_fault
.org 0x4855
    LDI16 RP1,0x0006 ; launch.c:30      LDI16 RP1,6
.org 0x4859
    ADD16 RP3,RP1 ; launch.c:31      ADD16 RP3,RP1
.org 0x485B
    RET ; launch.c:32      RET
.org 0x485C
    LDI16 RP1,0x0029 ; launch.c:36      LDI16 RP1,41
.org 0x4860
    SUB16 RP3,RP1 ; launch.c:37      SUB16 RP3,RP1
.org 0x4862
    LDI16 RP1,0xA000 ; launch.c:38      LDI16 RP1,0xA000
.org 0x4866
    CMP16 RP3,RP1 ; launch.c:39      CMP16 RP3,RP1
.org 0x4868
    BHS +3 ; launch.c:40      BHS +3
.org 0x486A
    JMP 0x5271 ; launch.c:41      JMP __frame_fault
.org 0x486D
    LDS16 RP0,[SP+2] ; launch.c:42      LDS16 RP0,[SP+2]
.org 0x4870
    STXI16 [RP3+0],RP0 ; launch.c:43      STXI16 [RP3+0],RP0
.org 0x4873
    LDI16 RP0,0x0019 ; launch.c:46      LDI16 RP0,25
.org 0x4877
    ADD16 RP0,RP3 ; launch.c:47      ADD16 RP0,RP3
.org 0x4879
    PUSH16 RP0 ; launch.c:48      PUSH16 RP0
.org 0x487B
    LDXI16 RP0,[RP3+0] ; launch.c:49      LDXI16 RP0,[RP3+0]
.org 0x487E
    LDI16 RP1,0x001C ; launch.c:50      LDI16 RP1,0x001C
.org 0x4882
    ADD16 RP0,RP1 ; launch.c:51      ADD16 RP0,RP1
.org 0x4884
    PUSH16 RP0 ; launch.c:52      PUSH16 RP0
.org 0x4886
    CALL 0x27DF ; launch.c:53      CALL c_6765743332
.org 0x4889
    ADJSP +4 ; launch.c:54      ADJSP +4
.org 0x488B
    LDI16 RP0,0x0019 ; launch.c:55      LDI16 RP0,25
.org 0x488F
    ADD16 RP0,RP3 ; launch.c:56      ADD16 RP0,RP3
.org 0x4891
    LDI16 RP1,0x0002 ; launch.c:57      LDI16 RP1,2
.org 0x4895
    ADD16 RP1,RP3 ; launch.c:58      ADD16 RP1,RP3
.org 0x4897
    CALL 0x5274 ; launch.c:59      CALL __os_copy4
.org 0x489A
    LDI16 RP0,0x0002 ; launch.c:72      LDI16 RP0,2
.org 0x489E
    ADD16 RP0,RP3 ; launch.c:73      ADD16 RP0,RP3
.org 0x48A0
    LDI16 RP1,0x0019 ; launch.c:74      LDI16 RP1,25
.org 0x48A4
    ADD16 RP1,RP3 ; launch.c:75      ADD16 RP1,RP3
.org 0x48A6
    CALL 0x5274 ; launch.c:76      CALL __os_copy4
.org 0x48A9
    MOV16 RP0,RP1 ; launch.c:77      MOV16 RP0,RP1
.org 0x48AB
    PUSH16 RP0 ; launch.c:78      PUSH16 RP0
.org 0x48AD
    LDI16 RP0,0x0011 ; launch.c:79      LDI16 RP0,0x0011
.org 0x48B1
    MOV16 RP2,RP0 ; launch.c:80      MOV16 RP2,RP0
.org 0x48B3
    LDI16 RP0,0x001D ; launch.c:81      LDI16 RP0,29
.org 0x48B7
    ADD16 RP0,RP3 ; launch.c:82      ADD16 RP0,RP3
.org 0x48B9
    STX16 [RP0],RP2 ; launch.c:83      STX16 [RP0],RP2
.org 0x48BB
    LDI16 RP1,0x0000 ; launch.c:84      LDI16 RP1,0
.org 0x48BF
    TEST R5,R5 ; launch.c:85      TEST R5,R5
.org 0x48C1
    BPL +4 ; launch.c:86      BPL +4
.org 0x48C3
    LDI16 RP1,0xFFFF ; launch.c:87      LDI16 RP1,65535
.org 0x48C7
    STXI16 [RP0+2],RP1 ; launch.c:88      STXI16 [RP0+2],RP1
.org 0x48CA
    MOV16 RP1,RP0 ; launch.c:89      MOV16 RP1,RP0
.org 0x48CC
    POP16 RP0 ; launch.c:90      POP16 RP0
.org 0x48CE
    PUSH16 RP3 ; launch.c:91      PUSH16 RP3
.org 0x48D0
    LDXI16 RP2,[RP0+2] ; launch.c:92      LDXI16 RP2,[RP0+2]
.org 0x48D3
    LDXI16 RP3,[RP1+2] ; launch.c:93      LDXI16 RP3,[RP1+2]
.org 0x48D6
    CMP16 RP2,RP3 ; launch.c:94      CMP16 RP2,RP3
.org 0x48D8
    BLO +16 ; launch.c:95      BLO L_21
.org 0x48DA
    BNE +20 ; launch.c:96      BNE L_22
.org 0x48DC
    LDXI16 RP2,[RP0+0] ; launch.c:97      LDXI16 RP2,[RP0+0]
.org 0x48DF
    LDXI16 RP3,[RP1+0] ; launch.c:98      LDXI16 RP3,[RP1+0]
.org 0x48E2
    CMP16 RP2,RP3 ; launch.c:99      CMP16 RP2,RP3
.org 0x48E4
    BLO +4 ; launch.c:100      BLO L_21
.org 0x48E6
    BNE +8 ; launch.c:101      BNE L_22
.org 0x48E8
    JR +12 ; launch.c:102      JR L_23
.org 0x48EA
    LDI16 RP0,0x0001 ; launch.c:104      LDI16 RP0,1
.org 0x48EE
    JR +10 ; launch.c:105      JR L_24
.org 0x48F0
    LDI16 RP0,0x0000 ; launch.c:107      LDI16 RP0,0
.org 0x48F4
    JR +4 ; launch.c:108      JR L_24
.org 0x48F6
    LDI16 RP0,0x0000 ; launch.c:110      LDI16 RP0,0
.org 0x48FA
    POP16 RP3 ; launch.c:112      POP16 RP3
.org 0x48FC
    OR R0,R1 ; launch.c:113      OR R0,R1
.org 0x48FE
    BNE +101 ; launch.c:114      BNE L_19
.org 0x4900
    LDI16 RP0,0x0002 ; launch.c:116      LDI16 RP0,2
.org 0x4904
    ADD16 RP0,RP3 ; launch.c:117      ADD16 RP0,RP3
.org 0x4906
    LDI16 RP1,0x0021 ; launch.c:118      LDI16 RP1,33
.org 0x490A
    ADD16 RP1,RP3 ; launch.c:119      ADD16 RP1,RP3
.org 0x490C
    CALL 0x5274 ; launch.c:120      CALL __os_copy4
.org 0x490F
    MOV16 RP0,RP1 ; launch.c:121      MOV16 RP0,RP1
.org 0x4911
    PUSH16 RP0 ; launch.c:122      PUSH16 RP0
.org 0x4913
    LDI16 RP0,0x0025 ; launch.c:123      LDI16 RP0,37
.org 0x4917
    ADD16 RP0,RP3 ; launch.c:124      ADD16 RP0,RP3
.org 0x4919
    LDI16 RP1,0xF020 ; launch.c:125      LDI16 RP1,0xF020
.org 0x491D
    STXI16 [RP0+0],RP1 ; launch.c:126      STXI16 [RP0+0],RP1
.org 0x4920
    LDI16 RP1,0x0000 ; launch.c:127      LDI16 RP1,0x0000
.org 0x4924
    STXI16 [RP0+2],RP1 ; launch.c:128      STXI16 [RP0+2],RP1
.org 0x4927
    MOV16 RP1,RP0 ; launch.c:129      MOV16 RP1,RP0
.org 0x4929
    POP16 RP0 ; launch.c:130      POP16 RP0
.org 0x492B
    PUSH16 RP3 ; launch.c:131      PUSH16 RP3
.org 0x492D
    LDXI16 RP2,[RP0+2] ; launch.c:132      LDXI16 RP2,[RP0+2]
.org 0x4930
    LDXI16 RP3,[RP1+2] ; launch.c:133      LDXI16 RP3,[RP1+2]
.org 0x4933
    CMP16 RP2,RP3 ; launch.c:134      CMP16 RP2,RP3
.org 0x4935
    BLO +16 ; launch.c:135      BLO L_25
.org 0x4937
    BNE +20 ; launch.c:136      BNE L_26
.org 0x4939
    LDXI16 RP2,[RP0+0] ; launch.c:137      LDXI16 RP2,[RP0+0]
.org 0x493C
    LDXI16 RP3,[RP1+0] ; launch.c:138      LDXI16 RP3,[RP1+0]
.org 0x493F
    CMP16 RP2,RP3 ; launch.c:139      CMP16 RP2,RP3
.org 0x4941
    BLO +4 ; launch.c:140      BLO L_25
.org 0x4943
    BNE +8 ; launch.c:141      BNE L_26
.org 0x4945
    JR +12 ; launch.c:142      JR L_27
.org 0x4947
    LDI16 RP0,0x0000 ; launch.c:144      LDI16 RP0,0
.org 0x494B
    JR +10 ; launch.c:145      JR L_28
.org 0x494D
    LDI16 RP0,0x0001 ; launch.c:147      LDI16 RP0,1
.org 0x4951
    JR +4 ; launch.c:148      JR L_28
.org 0x4953
    LDI16 RP0,0x0000 ; launch.c:150      LDI16 RP0,0
.org 0x4957
    POP16 RP3 ; launch.c:152      POP16 RP3
.org 0x4959
    OR R0,R1 ; launch.c:153      OR R0,R1
.org 0x495B
    LDI16 RP0,0x0000 ; launch.c:154      LDI16 RP0,0
.org 0x495F
    BEQ +2 ; launch.c:155      BEQ +2
.org 0x4961
    INC16 RP0 ; launch.c:156      INC16 RP0
.org 0x4963
    JR +4 ; launch.c:157      JR L_20
.org 0x4965
    LDI16 RP0,0x0001 ; launch.c:159      LDI16 RP0,1
.org 0x4969
    OR R0,R1 ; launch.c:161      OR R0,R1
.org 0x496B
    BNE +32 ; launch.c:162      BNE L_17
.org 0x496D
    LDXI16 RP0,[RP3+0] ; launch.c:164      LDXI16 RP0,[RP3+0]
.org 0x4970
    LDI16 RP1,0x000B ; launch.c:165      LDI16 RP1,0x000B
.org 0x4974
    ADD16 RP0,RP1 ; launch.c:166      ADD16 RP0,RP1
.org 0x4976
    LDX R0,[RP0] ; launch.c:167      LDX R0,[RP0]
.org 0x4978
    LDI R1,0x00 ; launch.c:168      LDI R1,0
.org 0x497B
    ANDI R0,0x10 ; launch.c:169      ANDI R0,16
.org 0x497E
    LDI R1,0x00 ; launch.c:170      LDI R1,0
.org 0x4981
    OR R0,R1 ; launch.c:171      OR R0,R1
.org 0x4983
    LDI16 RP0,0x0000 ; launch.c:172      LDI16 RP0,0
.org 0x4987
    BEQ +2 ; launch.c:173      BEQ +2
.org 0x4989
    INC16 RP0 ; launch.c:174      INC16 RP0
.org 0x498B
    JR +4 ; launch.c:175      JR L_18
.org 0x498D
    LDI16 RP0,0x0001 ; launch.c:177      LDI16 RP0,1
.org 0x4991
    OR R0,R1 ; launch.c:179      OR R0,R1
.org 0x4993
    BEQ +7 ; launch.c:180      BEQ L_15
.org 0x4995
    LDI16 RP0,0x7201 ; launch.c:182      LDI16 RP0,0x7201
.org 0x4999
    JMP 0x5019 ; launch.c:183      JMP L_1
.org 0x499C
    LDXI16 RP0,[RP3+0] ; launch.c:186      LDXI16 RP0,[RP3+0]
.org 0x499F
    PUSH16 RP0 ; launch.c:187      PUSH16 RP0
.org 0x49A1
    LDI16 RP0,0x0006 ; launch.c:188      LDI16 RP0,6
.org 0x49A5
    ADD16 RP0,RP3 ; launch.c:189      ADD16 RP0,RP3
.org 0x49A7
    PUSH16 RP0 ; launch.c:190      PUSH16 RP0
.org 0x49A9
    CALL 0x71CC ; launch.c:191      CALL c_76616C69646174655F66696C65
.org 0x49AC
    ADJSP +4 ; launch.c:192      ADJSP +4
.org 0x49AE
    STXI16 [RP3+10],RP0 ; launch.c:193      STXI16 [RP3+10],RP0
.org 0x49B1
    LDXI16 RP0,[RP3+10] ; launch.c:194      LDXI16 RP0,[RP3+10]
.org 0x49B4
    OR R0,R1 ; launch.c:195      OR R0,R1
.org 0x49B6
    BEQ +6 ; launch.c:196      BEQ L_29
.org 0x49B8
    LDXI16 RP0,[RP3+10] ; launch.c:198      LDXI16 RP0,[RP3+10]
.org 0x49BB
    JMP 0x5019 ; launch.c:199      JMP L_1
.org 0x49BE
    LDI16 RP0,0x0019 ; launch.c:202      LDI16 RP0,25
.org 0x49C2
    ADD16 RP0,RP3 ; launch.c:203      ADD16 RP0,RP3
.org 0x49C4
    PUSH16 RP0 ; launch.c:204      PUSH16 RP0
.org 0x49C6
    LDXI16 RP0,[RP3+0] ; launch.c:205      LDXI16 RP0,[RP3+0]
.org 0x49C9
    PUSH16 RP0 ; launch.c:206      PUSH16 RP0
.org 0x49CB
    CALL 0x2885 ; launch.c:207      CALL c_656E7472795F636C7573746572
.org 0x49CE
    ADJSP +4 ; launch.c:208      ADJSP +4
.org 0x49D0
    LDI16 RP0,0x0019 ; launch.c:209      LDI16 RP0,25
.org 0x49D4
    ADD16 RP0,RP3 ; launch.c:210      ADD16 RP0,RP3
.org 0x49D6
    LDXI16 RP1,[RP0+0] ; launch.c:211      LDXI16 RP1,[RP0+0]
.org 0x49D9
    PUSH16 RP1 ; launch.c:212      PUSH16 RP1
.org 0x49DB
    LDXI16 RP1,[RP0+2] ; launch.c:213      LDXI16 RP1,[RP0+2]
.org 0x49DE
    PUSH16 RP1 ; launch.c:214      PUSH16 RP1
.org 0x49E0
    LDI16 RP0,0x0002 ; launch.c:215      LDI16 RP0,2
.org 0x49E4
    ADD16 RP0,RP3 ; launch.c:216      ADD16 RP0,RP3
.org 0x49E6
    LDI16 RP1,0x001D ; launch.c:217      LDI16 RP1,29
.org 0x49EA
    ADD16 RP1,RP3 ; launch.c:218      ADD16 RP1,RP3
.org 0x49EC
    CALL 0x5274 ; launch.c:219      CALL __os_copy4
.org 0x49EF
    MOV16 RP0,RP1 ; launch.c:220      MOV16 RP0,RP1
.org 0x49F1
    LDI16 RP2,0x01FF ; launch.c:221      LDI16 RP2,511
.org 0x49F5
    LDXI16 RP1,[RP0+0] ; launch.c:222      LDXI16 RP1,[RP0+0]
.org 0x49F8
    ADD16 RP1,RP2 ; launch.c:223      ADD16 RP1,RP2
.org 0x49FA
    STXI16 [RP0+0],RP1 ; launch.c:224      STXI16 [RP0+0],RP1
.org 0x49FD
    LDI16 RP2,0x0000 ; launch.c:225      LDI16 RP2,0
.org 0x4A01
    LDXI16 RP1,[RP0+2] ; launch.c:226      LDXI16 RP1,[RP0+2]
.org 0x4A04
    ADC16 RP1,RP2 ; launch.c:227      ADC16 RP1,RP2
.org 0x4A06
    STXI16 [RP0+2],RP1 ; launch.c:228      STXI16 [RP0+2],RP1
.org 0x4A09
    LDI R5,0x00 ; launch.c:229      LDI R5,0
.org 0x4A0C
    LDXI R4,[RP0+1] ; launch.c:230      LDXI R4,[RP0+1]
.org 0x4A0F
    STXI [RP0+0],R4 ; launch.c:231      STXI [RP0+0],R4
.org 0x4A12
    LDXI R4,[RP0+2] ; launch.c:232      LDXI R4,[RP0+2]
.org 0x4A15
    STXI [RP0+1],R4 ; launch.c:233      STXI [RP0+1],R4
.org 0x4A18
    LDXI R4,[RP0+3] ; launch.c:234      LDXI R4,[RP0+3]
.org 0x4A1B
    STXI [RP0+2],R4 ; launch.c:235      STXI [RP0+2],R4
.org 0x4A1E
    STXI [RP0+3],R5 ; launch.c:236      STXI [RP0+3],R5
.org 0x4A21
    LDXI R4,[RP0+3] ; launch.c:237      LDXI R4,[RP0+3]
.org 0x4A24
    SHR R4 ; launch.c:238      SHR R4
.org 0x4A26
    STXI [RP0+3],R4 ; launch.c:239      STXI [RP0+3],R4
.org 0x4A29
    LDXI R4,[RP0+2] ; launch.c:240      LDXI R4,[RP0+2]
.org 0x4A2C
    RCR R4 ; launch.c:241      RCR R4
.org 0x4A2E
    STXI [RP0+2],R4 ; launch.c:242      STXI [RP0+2],R4
.org 0x4A31
    LDXI R4,[RP0+1] ; launch.c:243      LDXI R4,[RP0+1]
.org 0x4A34
    RCR R4 ; launch.c:244      RCR R4
.org 0x4A36
    STXI [RP0+1],R4 ; launch.c:245      STXI [RP0+1],R4
.org 0x4A39
    LDXI R4,[RP0+0] ; launch.c:246      LDXI R4,[RP0+0]
.org 0x4A3C
    RCR R4 ; launch.c:247      RCR R4
.org 0x4A3E
    STXI [RP0+0],R4 ; launch.c:248      STXI [RP0+0],R4
.org 0x4A41
    LDX16 RP0,[RP0] ; launch.c:249      LDX16 RP0,[RP0]
.org 0x4A43
    PUSH16 RP0 ; launch.c:250      PUSH16 RP0
.org 0x4A45
    CALL 0x4458 ; launch.c:251      CALL c_696E6465785F66696C65
.org 0x4A48
    ADJSP +6 ; launch.c:252      ADJSP +6
.org 0x4A4A
    STXI16 [RP3+10],RP0 ; launch.c:253      STXI16 [RP3+10],RP0
.org 0x4A4D
    LDXI16 RP0,[RP3+10] ; launch.c:254      LDXI16 RP0,[RP3+10]
.org 0x4A50
    OR R0,R1 ; launch.c:255      OR R0,R1
.org 0x4A52
    BEQ +6 ; launch.c:256      BEQ L_31
.org 0x4A54
    LDXI16 RP0,[RP3+10] ; launch.c:258      LDXI16 RP0,[RP3+10]
.org 0x4A57
    JMP 0x5019 ; launch.c:259      JMP L_1
.org 0x4A5A
    LDI16 RP0,0x0000 ; launch.c:262      LDI16 RP0,0x0000
.org 0x4A5E
    MOV16 RP2,RP0 ; launch.c:263      MOV16 RP2,RP0
.org 0x4A60
    LDI16 RP0,0x0019 ; launch.c:264      LDI16 RP0,25
.org 0x4A64
    ADD16 RP0,RP3 ; launch.c:265      ADD16 RP0,RP3
.org 0x4A66
    STX16 [RP0],RP2 ; launch.c:266      STX16 [RP0],RP2
.org 0x4A68
    LDI16 RP1,0x0000 ; launch.c:267      LDI16 RP1,0
.org 0x4A6C
    TEST R5,R5 ; launch.c:268      TEST R5,R5
.org 0x4A6E
    BPL +4 ; launch.c:269      BPL +4
.org 0x4A70
    LDI16 RP1,0xFFFF ; launch.c:270      LDI16 RP1,65535
.org 0x4A74
    STXI16 [RP0+2],RP1 ; launch.c:271      STXI16 [RP0+2],RP1
.org 0x4A77
    LDXI16 RP1,[RP0+0] ; launch.c:272      LDXI16 RP1,[RP0+0]
.org 0x4A7A
    PUSH16 RP1 ; launch.c:273      PUSH16 RP1
.org 0x4A7C
    LDXI16 RP1,[RP0+2] ; launch.c:274      LDXI16 RP1,[RP0+2]
.org 0x4A7F
    PUSH16 RP1 ; launch.c:275      PUSH16 RP1
.org 0x4A81
    LDI16 RP0,0x8010 ; launch.c:276      LDI16 RP0,c_736563746F72
.org 0x4A85
    PUSH16 RP0 ; launch.c:277      PUSH16 RP0
.org 0x4A87
    LDI16 RP0,0x0010 ; launch.c:278      LDI16 RP0,0x0010
.org 0x4A8B
    PUSH16 RP0 ; launch.c:279      PUSH16 RP0
.org 0x4A8D
    CALL 0x464F ; launch.c:280      CALL c_696E64657865645F72656164
.org 0x4A90
    ADJSP +8 ; launch.c:281      ADJSP +8
.org 0x4A92
    STXI16 [RP3+10],RP0 ; launch.c:282      STXI16 [RP3+10],RP0
.org 0x4A95
    LDXI16 RP0,[RP3+10] ; launch.c:283      LDXI16 RP0,[RP3+10]
.org 0x4A98
    OR R0,R1 ; launch.c:284      OR R0,R1
.org 0x4A9A
    BEQ +6 ; launch.c:285      BEQ L_33
.org 0x4A9C
    LDXI16 RP0,[RP3+10] ; launch.c:287      LDXI16 RP0,[RP3+10]
.org 0x4A9F
    JMP 0x5019 ; launch.c:288      JMP L_1
.org 0x4AA2
    LDI16 RP0,0x8010 ; launch.c:291      LDI16 RP0,c_736563746F72
.org 0x4AA6
    PUSH16 RP0 ; launch.c:292      PUSH16 RP0
.org 0x4AA8
    LDI16 RP0,0x5281 ; launch.c:293      LDI16 RP0,str_0
.org 0x4AAC
    PUSH16 RP0 ; launch.c:294      PUSH16 RP0
.org 0x4AAE
    LDI16 RP0,0x0003 ; launch.c:295      LDI16 RP0,0x0003
.org 0x4AB2
    PUSH16 RP0 ; launch.c:296      PUSH16 RP0
.org 0x4AB4
    CALL 0x2B77 ; launch.c:297      CALL c_657175616C
.org 0x4AB7
    ADJSP +6 ; launch.c:298      ADJSP +6
.org 0x4AB9
    OR R0,R1 ; launch.c:299      OR R0,R1
.org 0x4ABB
    LDI16 RP0,0x0000 ; launch.c:300      LDI16 RP0,0
.org 0x4ABF
    BNE +2 ; launch.c:301      BNE +2
.org 0x4AC1
    INC16 RP0 ; launch.c:302      INC16 RP0
.org 0x4AC3
    OR R0,R1 ; launch.c:303      OR R0,R1
.org 0x4AC5
    BNE +43 ; launch.c:304      BNE L_41
.org 0x4AC7
    LDI16 RP0,0x8010 ; launch.c:306      LDI16 RP0,c_736563746F72
.org 0x4ACB
    LDI16 RP1,0x0005 ; launch.c:307      LDI16 RP1,0x0005
.org 0x4ACF
    ADD16 RP0,RP1 ; launch.c:308      ADD16 RP0,RP1
.org 0x4AD1
    LDX R0,[RP0] ; launch.c:309      LDX R0,[RP0]
.org 0x4AD3
    LDI R1,0x00 ; launch.c:310      LDI R1,0
.org 0x4AD6
    LDI16 RP1,0x0001 ; launch.c:311      LDI16 RP1,0x0001
.org 0x4ADA
    CMP16 RP0,RP1 ; launch.c:312      CMP16 RP0,RP1
.org 0x4ADC
    LDI16 RP0,0x0001 ; launch.c:313      LDI16 RP0,1
.org 0x4AE0
    BNE +4 ; launch.c:314      BNE +4
.org 0x4AE2
    LDI16 RP0,0x0000 ; launch.c:315      LDI16 RP0,0
.org 0x4AE6
    OR R0,R1 ; launch.c:316      OR R0,R1
.org 0x4AE8
    LDI16 RP0,0x0000 ; launch.c:317      LDI16 RP0,0
.org 0x4AEC
    BEQ +2 ; launch.c:318      BEQ +2
.org 0x4AEE
    INC16 RP0 ; launch.c:319      INC16 RP0
.org 0x4AF0
    JR +4 ; launch.c:320      JR L_42
.org 0x4AF2
    LDI16 RP0,0x0001 ; launch.c:322      LDI16 RP0,1
.org 0x4AF6
    OR R0,R1 ; launch.c:324      OR R0,R1
.org 0x4AF8
    BNE +45 ; launch.c:325      BNE L_39
.org 0x4AFA
    LDI16 RP0,0x8010 ; launch.c:327      LDI16 RP0,c_736563746F72
.org 0x4AFE
    LDI16 RP1,0x000A ; launch.c:328      LDI16 RP1,0x000A
.org 0x4B02
    ADD16 RP0,RP1 ; launch.c:329      ADD16 RP0,RP1
.org 0x4B04
    PUSH16 RP0 ; launch.c:330      PUSH16 RP0
.org 0x4B06
    CALL 0x29C0 ; launch.c:331      CALL c_6765743136
.org 0x4B09
    ADJSP +2 ; launch.c:332      ADJSP +2
.org 0x4B0B
    LDI16 RP1,0x1000 ; launch.c:333      LDI16 RP1,0x1000
.org 0x4B0F
    CMP16 RP0,RP1 ; launch.c:334      CMP16 RP0,RP1
.org 0x4B11
    LDI16 RP0,0x0001 ; launch.c:335      LDI16 RP0,1
.org 0x4B15
    BNE +4 ; launch.c:336      BNE +4
.org 0x4B17
    LDI16 RP0,0x0000 ; launch.c:337      LDI16 RP0,0
.org 0x4B1B
    OR R0,R1 ; launch.c:338      OR R0,R1
.org 0x4B1D
    LDI16 RP0,0x0000 ; launch.c:339      LDI16 RP0,0
.org 0x4B21
    BEQ +2 ; launch.c:340      BEQ +2
.org 0x4B23
    INC16 RP0 ; launch.c:341      INC16 RP0
.org 0x4B25
    JR +4 ; launch.c:342      JR L_40
.org 0x4B27
    LDI16 RP0,0x0001 ; launch.c:344      LDI16 RP0,1
.org 0x4B2B
    OR R0,R1 ; launch.c:346      OR R0,R1
.org 0x4B2D
    BNE +29 ; launch.c:347      BNE L_37
.org 0x4B2F
    LDI16 RP0,0x8010 ; launch.c:349      LDI16 RP0,c_736563746F72
.org 0x4B33
    LDI16 RP1,0x000E ; launch.c:350      LDI16 RP1,0x000E
.org 0x4B37
    ADD16 RP0,RP1 ; launch.c:351      ADD16 RP0,RP1
.org 0x4B39
    PUSH16 RP0 ; launch.c:352      PUSH16 RP0
.org 0x4B3B
    CALL 0x29C0 ; launch.c:353      CALL c_6765743136
.org 0x4B3E
    ADJSP +2 ; launch.c:354      ADJSP +2
.org 0x4B40
    OR R0,R1 ; launch.c:355      OR R0,R1
.org 0x4B42
    LDI16 RP0,0x0000 ; launch.c:356      LDI16 RP0,0
.org 0x4B46
    BEQ +2 ; launch.c:357      BEQ +2
.org 0x4B48
    INC16 RP0 ; launch.c:358      INC16 RP0
.org 0x4B4A
    JR +4 ; launch.c:359      JR L_38
.org 0x4B4C
    LDI16 RP0,0x0001 ; launch.c:361      LDI16 RP0,1
.org 0x4B50
    OR R0,R1 ; launch.c:363      OR R0,R1
.org 0x4B52
    BEQ +7 ; launch.c:364      BEQ L_35
.org 0x4B54
    LDI16 RP0,0x7201 ; launch.c:366      LDI16 RP0,0x7201
.org 0x4B58
    JMP 0x5019 ; launch.c:367      JMP L_1
.org 0x4B5B
    LDI16 RP0,0x8010 ; launch.c:370      LDI16 RP0,c_736563746F72
.org 0x4B5F
    LDI16 RP1,0x0007 ; launch.c:371      LDI16 RP1,0x0007
.org 0x4B63
    ADD16 RP0,RP1 ; launch.c:372      ADD16 RP0,RP1
.org 0x4B65
    LDX R0,[RP0] ; launch.c:373      LDX R0,[RP0]
.org 0x4B67
    LDI R1,0x00 ; launch.c:374      LDI R1,0
.org 0x4B6A
    LDI R1,0x00 ; launch.c:375      LDI R1,0
.org 0x4B6D
    STXI [RP3+22],R0 ; launch.c:376      STXI [RP3+22],R0
.org 0x4B70
    LDI16 RP0,0x8010 ; launch.c:377      LDI16 RP0,c_736563746F72
.org 0x4B74
    LDI16 RP1,0x0008 ; launch.c:378      LDI16 RP1,0x0008
.org 0x4B78
    ADD16 RP0,RP1 ; launch.c:379      ADD16 RP0,RP1
.org 0x4B7A
    PUSH16 RP0 ; launch.c:380      PUSH16 RP0
.org 0x4B7C
    CALL 0x29C0 ; launch.c:381      CALL c_6765743136
.org 0x4B7F
    ADJSP +2 ; launch.c:382      ADJSP +2
.org 0x4B81
    STXI16 [RP3+12],RP0 ; launch.c:383      STXI16 [RP3+12],RP0
.org 0x4B84
    LDI16 RP0,0x8010 ; launch.c:384      LDI16 RP0,c_736563746F72
.org 0x4B88
    LDI16 RP1,0x000C ; launch.c:385      LDI16 RP1,0x000C
.org 0x4B8C
    ADD16 RP0,RP1 ; launch.c:386      ADD16 RP0,RP1
.org 0x4B8E
    PUSH16 RP0 ; launch.c:387      PUSH16 RP0
.org 0x4B90
    CALL 0x29C0 ; launch.c:388      CALL c_6765743136
.org 0x4B93
    ADJSP +2 ; launch.c:389      ADJSP +2
.org 0x4B95
    STXI16 [RP3+14],RP0 ; launch.c:390      STXI16 [RP3+14],RP0
.org 0x4B98
    LDI16 RP0,0x8010 ; launch.c:392      LDI16 RP0,c_736563746F72
.org 0x4B9C
    LDI16 RP1,0x0003 ; launch.c:393      LDI16 RP1,0x0003
.org 0x4BA0
    ADD16 RP0,RP1 ; launch.c:394      ADD16 RP0,RP1
.org 0x4BA2
    LDX R0,[RP0] ; launch.c:395      LDX R0,[RP0]
.org 0x4BA4
    LDI R1,0x00 ; launch.c:396      LDI R1,0
.org 0x4BA7
    LDI16 RP1,0x0031 ; launch.c:397      LDI16 RP1,0x0031
.org 0x4BAB
    CMP16 RP0,RP1 ; launch.c:398      CMP16 RP0,RP1
.org 0x4BAD
    BNE +43 ; launch.c:399      BNE L_49
.org 0x4BAF
    LDI16 RP0,0x8010 ; launch.c:401      LDI16 RP0,c_736563746F72
.org 0x4BB3
    LDI16 RP1,0x0004 ; launch.c:402      LDI16 RP1,0x0004
.org 0x4BB7
    ADD16 RP0,RP1 ; launch.c:403      ADD16 RP0,RP1
.org 0x4BB9
    LDX R0,[RP0] ; launch.c:404      LDX R0,[RP0]
.org 0x4BBB
    LDI R1,0x00 ; launch.c:405      LDI R1,0
.org 0x4BBE
    LDI16 RP1,0x0001 ; launch.c:406      LDI16 RP1,0x0001
.org 0x4BC2
    CMP16 RP0,RP1 ; launch.c:407      CMP16 RP0,RP1
.org 0x4BC4
    LDI16 RP0,0x0001 ; launch.c:408      LDI16 RP0,1
.org 0x4BC8
    BEQ +4 ; launch.c:409      BEQ +4
.org 0x4BCA
    LDI16 RP0,0x0000 ; launch.c:410      LDI16 RP0,0
.org 0x4BCE
    OR R0,R1 ; launch.c:411      OR R0,R1
.org 0x4BD0
    LDI16 RP0,0x0000 ; launch.c:412      LDI16 RP0,0
.org 0x4BD4
    BEQ +2 ; launch.c:413      BEQ +2
.org 0x4BD6
    INC16 RP0 ; launch.c:414      INC16 RP0
.org 0x4BD8
    JR +4 ; launch.c:415      JR L_50
.org 0x4BDA
    LDI16 RP0,0x0000 ; launch.c:417      LDI16 RP0,0
.org 0x4BDE
    OR R0,R1 ; launch.c:419      OR R0,R1
.org 0x4BE0
    BEQ +43 ; launch.c:420      BEQ L_47
.org 0x4BE2
    LDI16 RP0,0x8010 ; launch.c:422      LDI16 RP0,c_736563746F72
.org 0x4BE6
    LDI16 RP1,0x0006 ; launch.c:423      LDI16 RP1,0x0006
.org 0x4BEA
    ADD16 RP0,RP1 ; launch.c:424      ADD16 RP0,RP1
.org 0x4BEC
    LDX R0,[RP0] ; launch.c:425      LDX R0,[RP0]
.org 0x4BEE
    LDI R1,0x00 ; launch.c:426      LDI R1,0
.org 0x4BF1
    LDI16 RP1,0x0001 ; launch.c:427      LDI16 RP1,0x0001
.org 0x4BF5
    CMP16 RP0,RP1 ; launch.c:428      CMP16 RP0,RP1
.org 0x4BF7
    LDI16 RP0,0x0001 ; launch.c:429      LDI16 RP0,1
.org 0x4BFB
    BLE +4 ; launch.c:430      BLE +4
.org 0x4BFD
    LDI16 RP0,0x0000 ; launch.c:431      LDI16 RP0,0
.org 0x4C01
    OR R0,R1 ; launch.c:432      OR R0,R1
.org 0x4C03
    LDI16 RP0,0x0000 ; launch.c:433      LDI16 RP0,0
.org 0x4C07
    BEQ +2 ; launch.c:434      BEQ +2
.org 0x4C09
    INC16 RP0 ; launch.c:435      INC16 RP0
.org 0x4C0B
    JR +4 ; launch.c:436      JR L_48
.org 0x4C0D
    LDI16 RP0,0x0000 ; launch.c:438      LDI16 RP0,0
.org 0x4C11
    OR R0,R1 ; launch.c:440      OR R0,R1
.org 0x4C13
    BEQ +28 ; launch.c:441      BEQ L_45
.org 0x4C15
    LDXI R0,[RP3+22] ; launch.c:443      LDXI R0,[RP3+22]
.org 0x4C18
    LDI R1,0x00 ; launch.c:444      LDI R1,0
.org 0x4C1B
    OR R0,R1 ; launch.c:445      OR R0,R1
.org 0x4C1D
    LDI16 RP0,0x0000 ; launch.c:446      LDI16 RP0,0
.org 0x4C21
    BNE +2 ; launch.c:447      BNE +2
.org 0x4C23
    INC16 RP0 ; launch.c:448      INC16 RP0
.org 0x4C25
    OR R0,R1 ; launch.c:449      OR R0,R1
.org 0x4C27
    LDI16 RP0,0x0000 ; launch.c:450      LDI16 RP0,0
.org 0x4C2B
    BEQ +2 ; launch.c:451      BEQ +2
.org 0x4C2D
    INC16 RP0 ; launch.c:452      INC16 RP0
.org 0x4C2F
    JR +4 ; launch.c:453      JR L_46
.org 0x4C31
    LDI16 RP0,0x0000 ; launch.c:455      LDI16 RP0,0
.org 0x4C35
    OR R0,R1 ; launch.c:457      OR R0,R1
.org 0x4C37
    BEQ +3 ; launch.c:458      BEQ L_43
.org 0x4C39
    JMP 0x4D3D ; launch.c:461      JMP L_44
.org 0x4C3C
    LDI16 RP0,0x8010 ; launch.c:464      LDI16 RP0,c_736563746F72
.org 0x4C40
    LDI16 RP1,0x0003 ; launch.c:465      LDI16 RP1,0x0003
.org 0x4C44
    ADD16 RP0,RP1 ; launch.c:466      ADD16 RP0,RP1
.org 0x4C46
    LDX R0,[RP0] ; launch.c:467      LDX R0,[RP0]
.org 0x4C48
    LDI R1,0x00 ; launch.c:468      LDI R1,0
.org 0x4C4B
    LDI16 RP1,0x0032 ; launch.c:469      LDI16 RP1,0x0032
.org 0x4C4F
    CMP16 RP0,RP1 ; launch.c:470      CMP16 RP0,RP1
.org 0x4C51
    BNE +43 ; launch.c:471      BNE L_62
.org 0x4C53
    LDI16 RP0,0x8010 ; launch.c:473      LDI16 RP0,c_736563746F72
.org 0x4C57
    LDI16 RP1,0x0004 ; launch.c:474      LDI16 RP1,0x0004
.org 0x4C5B
    ADD16 RP0,RP1 ; launch.c:475      ADD16 RP0,RP1
.org 0x4C5D
    LDX R0,[RP0] ; launch.c:476      LDX R0,[RP0]
.org 0x4C5F
    LDI R1,0x00 ; launch.c:477      LDI R1,0
.org 0x4C62
    LDI16 RP1,0x0002 ; launch.c:478      LDI16 RP1,0x0002
.org 0x4C66
    CMP16 RP0,RP1 ; launch.c:479      CMP16 RP0,RP1
.org 0x4C68
    LDI16 RP0,0x0001 ; launch.c:480      LDI16 RP0,1
.org 0x4C6C
    BEQ +4 ; launch.c:481      BEQ +4
.org 0x4C6E
    LDI16 RP0,0x0000 ; launch.c:482      LDI16 RP0,0
.org 0x4C72
    OR R0,R1 ; launch.c:483      OR R0,R1
.org 0x4C74
    LDI16 RP0,0x0000 ; launch.c:484      LDI16 RP0,0
.org 0x4C78
    BEQ +2 ; launch.c:485      BEQ +2
.org 0x4C7A
    INC16 RP0 ; launch.c:486      INC16 RP0
.org 0x4C7C
    JR +4 ; launch.c:487      JR L_63
.org 0x4C7E
    LDI16 RP0,0x0000 ; launch.c:489      LDI16 RP0,0
.org 0x4C82
    OR R0,R1 ; launch.c:491      OR R0,R1
.org 0x4C84
    BEQ +43 ; launch.c:492      BEQ L_60
.org 0x4C86
    LDI16 RP0,0x8010 ; launch.c:494      LDI16 RP0,c_736563746F72
.org 0x4C8A
    LDI16 RP1,0x0006 ; launch.c:495      LDI16 RP1,0x0006
.org 0x4C8E
    ADD16 RP0,RP1 ; launch.c:496      ADD16 RP0,RP1
.org 0x4C90
    LDX R0,[RP0] ; launch.c:497      LDX R0,[RP0]
.org 0x4C92
    LDI R1,0x00 ; launch.c:498      LDI R1,0
.org 0x4C95
    LDI16 RP1,0x0003 ; launch.c:499      LDI16 RP1,0x0003
.org 0x4C99
    CMP16 RP0,RP1 ; launch.c:500      CMP16 RP0,RP1
.org 0x4C9B
    LDI16 RP0,0x0001 ; launch.c:501      LDI16 RP0,1
.org 0x4C9F
    BEQ +4 ; launch.c:502      BEQ +4
.org 0x4CA1
    LDI16 RP0,0x0000 ; launch.c:503      LDI16 RP0,0
.org 0x4CA5
    OR R0,R1 ; launch.c:504      OR R0,R1
.org 0x4CA7
    LDI16 RP0,0x0000 ; launch.c:505      LDI16 RP0,0
.org 0x4CAB
    BEQ +2 ; launch.c:506      BEQ +2
.org 0x4CAD
    INC16 RP0 ; launch.c:507      INC16 RP0
.org 0x4CAF
    JR +4 ; launch.c:508      JR L_61
.org 0x4CB1
    LDI16 RP0,0x0000 ; launch.c:510      LDI16 RP0,0
.org 0x4CB5
    OR R0,R1 ; launch.c:512      OR R0,R1
.org 0x4CB7
    BEQ +34 ; launch.c:513      BEQ L_58
.org 0x4CB9
    LDXI R0,[RP3+22] ; launch.c:515      LDXI R0,[RP3+22]
.org 0x4CBC
    LDI R1,0x00 ; launch.c:516      LDI R1,0
.org 0x4CBF
    LDI16 RP1,0x0001 ; launch.c:517      LDI16 RP1,0x0001
.org 0x4CC3
    CMP16 RP0,RP1 ; launch.c:518      CMP16 RP0,RP1
.org 0x4CC5
    LDI16 RP0,0x0001 ; launch.c:519      LDI16 RP0,1
.org 0x4CC9
    BGE +4 ; launch.c:520      BGE +4
.org 0x4CCB
    LDI16 RP0,0x0000 ; launch.c:521      LDI16 RP0,0
.org 0x4CCF
    OR R0,R1 ; launch.c:522      OR R0,R1
.org 0x4CD1
    LDI16 RP0,0x0000 ; launch.c:523      LDI16 RP0,0
.org 0x4CD5
    BEQ +2 ; launch.c:524      BEQ +2
.org 0x4CD7
    INC16 RP0 ; launch.c:525      INC16 RP0
.org 0x4CD9
    JR +4 ; launch.c:526      JR L_59
.org 0x4CDB
    LDI16 RP0,0x0000 ; launch.c:528      LDI16 RP0,0
.org 0x4CDF
    OR R0,R1 ; launch.c:530      OR R0,R1
.org 0x4CE1
    BEQ +34 ; launch.c:531      BEQ L_56
.org 0x4CE3
    LDXI R0,[RP3+22] ; launch.c:533      LDXI R0,[RP3+22]
.org 0x4CE6
    LDI R1,0x00 ; launch.c:534      LDI R1,0
.org 0x4CE9
    LDI16 RP1,0x0008 ; launch.c:535      LDI16 RP1,0x0008
.org 0x4CED
    CMP16 RP0,RP1 ; launch.c:536      CMP16 RP0,RP1
.org 0x4CEF
    LDI16 RP0,0x0001 ; launch.c:537      LDI16 RP0,1
.org 0x4CF3
    BLE +4 ; launch.c:538      BLE +4
.org 0x4CF5
    LDI16 RP0,0x0000 ; launch.c:539      LDI16 RP0,0
.org 0x4CF9
    OR R0,R1 ; launch.c:540      OR R0,R1
.org 0x4CFB
    LDI16 RP0,0x0000 ; launch.c:541      LDI16 RP0,0
.org 0x4CFF
    BEQ +2 ; launch.c:542      BEQ +2
.org 0x4D01
    INC16 RP0 ; launch.c:543      INC16 RP0
.org 0x4D03
    JR +4 ; launch.c:544      JR L_57
.org 0x4D05
    LDI16 RP0,0x0000 ; launch.c:546      LDI16 RP0,0
.org 0x4D09
    OR R0,R1 ; launch.c:548      OR R0,R1
.org 0x4D0B
    BEQ +31 ; launch.c:549      BEQ L_54
.org 0x4D0D
    CALL 0x0F88 ; launch.c:551      CALL c_61686E385F62696F735F76657273696F6E
.org 0x4D10
    LDI16 RP1,0x0103 ; launch.c:552      LDI16 RP1,0x0103
.org 0x4D14
    CMP16 RP0,RP1 ; launch.c:553      CMP16 RP0,RP1
.org 0x4D16
    LDI16 RP0,0x0001 ; launch.c:554      LDI16 RP0,1
.org 0x4D1A
    BHS +4 ; launch.c:555      BHS +4
.org 0x4D1C
    LDI16 RP0,0x0000 ; launch.c:556      LDI16 RP0,0
.org 0x4D20
    OR R0,R1 ; launch.c:557      OR R0,R1
.org 0x4D22
    LDI16 RP0,0x0000 ; launch.c:558      LDI16 RP0,0
.org 0x4D26
    BEQ +2 ; launch.c:559      BEQ +2
.org 0x4D28
    INC16 RP0 ; launch.c:560      INC16 RP0
.org 0x4D2A
    JR +4 ; launch.c:561      JR L_55
.org 0x4D2C
    LDI16 RP0,0x0000 ; launch.c:563      LDI16 RP0,0
.org 0x4D30
    OR R0,R1 ; launch.c:565      OR R0,R1
.org 0x4D32
    BEQ +2 ; launch.c:566      BEQ L_52
.org 0x4D34
    JR +7 ; launch.c:569      JR L_53
.org 0x4D36
    LDI16 RP0,0x7201 ; launch.c:572      LDI16 RP0,0x7201
.org 0x4D3A
    JMP 0x5019 ; launch.c:573      JMP L_1
.org 0x4D3D
    LDXI16 RP0,[RP3+12] ; launch.c:577      LDXI16 RP0,[RP3+12]
.org 0x4D40
    OR R0,R1 ; launch.c:578      OR R0,R1
.org 0x4D42
    LDI16 RP0,0x0000 ; launch.c:579      LDI16 RP0,0
.org 0x4D46
    BNE +2 ; launch.c:580      BNE +2
.org 0x4D48
    INC16 RP0 ; launch.c:581      INC16 RP0
.org 0x4D4A
    OR R0,R1 ; launch.c:582      OR R0,R1
.org 0x4D4C
    BNE +31 ; launch.c:583      BNE L_69
.org 0x4D4E
    LDXI16 RP0,[RP3+12] ; launch.c:585      LDXI16 RP0,[RP3+12]
.org 0x4D51
    LDI16 RP1,0x7000 ; launch.c:586      LDI16 RP1,0x7000
.org 0x4D55
    CMP16 RP0,RP1 ; launch.c:587      CMP16 RP0,RP1
.org 0x4D57
    LDI16 RP0,0x0001 ; launch.c:588      LDI16 RP0,1
.org 0x4D5B
    BHI +4 ; launch.c:589      BHI +4
.org 0x4D5D
    LDI16 RP0,0x0000 ; launch.c:590      LDI16 RP0,0
.org 0x4D61
    OR R0,R1 ; launch.c:591      OR R0,R1
.org 0x4D63
    LDI16 RP0,0x0000 ; launch.c:592      LDI16 RP0,0
.org 0x4D67
    BEQ +2 ; launch.c:593      BEQ +2
.org 0x4D69
    INC16 RP0 ; launch.c:594      INC16 RP0
.org 0x4D6B
    JR +4 ; launch.c:595      JR L_70
.org 0x4D6D
    LDI16 RP0,0x0001 ; launch.c:597      LDI16 RP0,1
.org 0x4D71
    OR R0,R1 ; launch.c:599      OR R0,R1
.org 0x4D73
    BEQ +3 ; launch.c:600      BEQ +3
.org 0x4D75
    JMP 0x4E59 ; launch.c:601      JMP L_67
.org 0x4D78
    LDI16 RP0,0x0002 ; launch.c:602      LDI16 RP0,2
.org 0x4D7C
    ADD16 RP0,RP3 ; launch.c:603      ADD16 RP0,RP3
.org 0x4D7E
    LDI16 RP1,0x0019 ; launch.c:604      LDI16 RP1,25
.org 0x4D82
    ADD16 RP1,RP3 ; launch.c:605      ADD16 RP1,RP3
.org 0x4D84
    CALL 0x5274 ; launch.c:606      CALL __os_copy4
.org 0x4D87
    MOV16 RP0,RP1 ; launch.c:607      MOV16 RP0,RP1
.org 0x4D89
    PUSH16 RP0 ; launch.c:608      PUSH16 RP0
.org 0x4D8B
    LDXI16 RP0,[RP3+12] ; launch.c:609      LDXI16 RP0,[RP3+12]
.org 0x4D8E
    MOV16 RP2,RP0 ; launch.c:610      MOV16 RP2,RP0
.org 0x4D90
    LDI16 RP0,0x001D ; launch.c:611      LDI16 RP0,29
.org 0x4D94
    ADD16 RP0,RP3 ; launch.c:612      ADD16 RP0,RP3
.org 0x4D96
    STX16 [RP0],RP2 ; launch.c:613      STX16 [RP0],RP2
.org 0x4D98
    LDI16 RP1,0x0000 ; launch.c:614      LDI16 RP1,0
.org 0x4D9C
    STXI16 [RP0+2],RP1 ; launch.c:615      STXI16 [RP0+2],RP1
.org 0x4D9F
    LDI16 RP2,0x0010 ; launch.c:616      LDI16 RP2,16
.org 0x4DA3
    LDXI16 RP1,[RP0+0] ; launch.c:617      LDXI16 RP1,[RP0+0]
.org 0x4DA6
    ADD16 RP1,RP2 ; launch.c:618      ADD16 RP1,RP2
.org 0x4DA8
    STXI16 [RP0+0],RP1 ; launch.c:619      STXI16 [RP0+0],RP1
.org 0x4DAB
    LDI16 RP2,0x0000 ; launch.c:620      LDI16 RP2,0
.org 0x4DAF
    LDXI16 RP1,[RP0+2] ; launch.c:621      LDXI16 RP1,[RP0+2]
.org 0x4DB2
    ADC16 RP1,RP2 ; launch.c:622      ADC16 RP1,RP2
.org 0x4DB4
    STXI16 [RP0+2],RP1 ; launch.c:623      STXI16 [RP0+2],RP1
.org 0x4DB7
    PUSH16 RP0 ; launch.c:624      PUSH16 RP0
.org 0x4DB9
    LDXI R0,[RP3+22] ; launch.c:625      LDXI R0,[RP3+22]
.org 0x4DBC
    LDI R1,0x00 ; launch.c:626      LDI R1,0
.org 0x4DBF
    MOV16 RP2,RP0 ; launch.c:627      MOV16 RP2,RP0
.org 0x4DC1
    LDI16 RP0,0x0021 ; launch.c:628      LDI16 RP0,33
.org 0x4DC5
    ADD16 RP0,RP3 ; launch.c:629      ADD16 RP0,RP3
.org 0x4DC7
    STX16 [RP0],RP2 ; launch.c:630      STX16 [RP0],RP2
.org 0x4DC9
    LDI16 RP1,0x0000 ; launch.c:631      LDI16 RP1,0
.org 0x4DCD
    STXI16 [RP0+2],RP1 ; launch.c:632      STXI16 [RP0+2],RP1
.org 0x4DD0
    PUSH16 RP0 ; launch.c:633      PUSH16 RP0
.org 0x4DD2
    LDI16 RP0,0x0025 ; launch.c:634      LDI16 RP0,37
.org 0x4DD6
    ADD16 RP0,RP3 ; launch.c:635      ADD16 RP0,RP3
.org 0x4DD8
    LDI16 RP1,0x1002 ; launch.c:636      LDI16 RP1,0x1002
.org 0x4DDC
    STXI16 [RP0+0],RP1 ; launch.c:637      STXI16 [RP0+0],RP1
.org 0x4DDF
    LDI16 RP1,0x0000 ; launch.c:638      LDI16 RP1,0x0000
.org 0x4DE3
    STXI16 [RP0+2],RP1 ; launch.c:639      STXI16 [RP0+2],RP1
.org 0x4DE6
    MOV16 RP1,RP0 ; launch.c:640      MOV16 RP1,RP0
.org 0x4DE8
    POP16 RP0 ; launch.c:641      POP16 RP0
.org 0x4DEA
    PUSH16 RP0 ; launch.c:642      PUSH16 RP0
.org 0x4DEC
    PUSH16 RP0 ; launch.c:643      PUSH16 RP0
.org 0x4DEE
    PUSH16 RP1 ; launch.c:644      PUSH16 RP1
.org 0x4DF0
    LDI16 RP0,0x0004 ; launch.c:645      LDI16 RP0,4
.org 0x4DF4
    PUSH16 RP0 ; launch.c:646      PUSH16 RP0
.org 0x4DF6
    CALL 0x7350 ; launch.c:647      CALL c_5F5F61686E385F776D756C
.org 0x4DF9
    ADJSP +6 ; launch.c:648      ADJSP +6
.org 0x4DFB
    POP16 RP0 ; launch.c:649      POP16 RP0
.org 0x4DFD
    MOV16 RP1,RP0 ; launch.c:650      MOV16 RP1,RP0
.org 0x4DFF
    POP16 RP0 ; launch.c:651      POP16 RP0
.org 0x4E01
    PUSH16 RP3 ; launch.c:652      PUSH16 RP3
.org 0x4E03
    LDXI16 RP2,[RP0+0] ; launch.c:653      LDXI16 RP2,[RP0+0]
.org 0x4E06
    LDXI16 RP3,[RP1+0] ; launch.c:654      LDXI16 RP3,[RP1+0]
.org 0x4E09
    ADD16 RP2,RP3 ; launch.c:655      ADD16 RP2,RP3
.org 0x4E0B
    STXI16 [RP0+0],RP2 ; launch.c:656      STXI16 [RP0+0],RP2
.org 0x4E0E
    LDXI16 RP2,[RP0+2] ; launch.c:657      LDXI16 RP2,[RP0+2]
.org 0x4E11
    LDXI16 RP3,[RP1+2] ; launch.c:658      LDXI16 RP3,[RP1+2]
.org 0x4E14
    ADC16 RP2,RP3 ; launch.c:659      ADC16 RP2,RP3
.org 0x4E16
    STXI16 [RP0+2],RP2 ; launch.c:660      STXI16 [RP0+2],RP2
.org 0x4E19
    POP16 RP3 ; launch.c:661      POP16 RP3
.org 0x4E1B
    MOV16 RP1,RP0 ; launch.c:662      MOV16 RP1,RP0
.org 0x4E1D
    POP16 RP0 ; launch.c:663      POP16 RP0
.org 0x4E1F
    PUSH16 RP3 ; launch.c:664      PUSH16 RP3
.org 0x4E21
    LDXI16 RP2,[RP0+2] ; launch.c:665      LDXI16 RP2,[RP0+2]
.org 0x4E24
    LDXI16 RP3,[RP1+2] ; launch.c:666      LDXI16 RP3,[RP1+2]
.org 0x4E27
    CMP16 RP2,RP3 ; launch.c:667      CMP16 RP2,RP3
.org 0x4E29
    BLO +16 ; launch.c:668      BLO L_71
.org 0x4E2B
    BNE +20 ; launch.c:669      BNE L_72
.org 0x4E2D
    LDXI16 RP2,[RP0+0] ; launch.c:670      LDXI16 RP2,[RP0+0]
.org 0x4E30
    LDXI16 RP3,[RP1+0] ; launch.c:671      LDXI16 RP3,[RP1+0]
.org 0x4E33
    CMP16 RP2,RP3 ; launch.c:672      CMP16 RP2,RP3
.org 0x4E35
    BLO +4 ; launch.c:673      BLO L_71
.org 0x4E37
    BNE +8 ; launch.c:674      BNE L_72
.org 0x4E39
    JR +12 ; launch.c:675      JR L_73
.org 0x4E3B
    LDI16 RP0,0x0001 ; launch.c:677      LDI16 RP0,1
.org 0x4E3F
    JR +10 ; launch.c:678      JR L_74
.org 0x4E41
    LDI16 RP0,0x0001 ; launch.c:680      LDI16 RP0,1
.org 0x4E45
    JR +4 ; launch.c:681      JR L_74
.org 0x4E47
    LDI16 RP0,0x0000 ; launch.c:683      LDI16 RP0,0
.org 0x4E4B
    POP16 RP3 ; launch.c:685      POP16 RP3
.org 0x4E4D
    OR R0,R1 ; launch.c:686      OR R0,R1
.org 0x4E4F
    LDI16 RP0,0x0000 ; launch.c:687      LDI16 RP0,0
.org 0x4E53
    BEQ +2 ; launch.c:688      BEQ +2
.org 0x4E55
    INC16 RP0 ; launch.c:689      INC16 RP0
.org 0x4E57
    JR +4 ; launch.c:690      JR L_68
.org 0x4E59
    LDI16 RP0,0x0001 ; launch.c:692      LDI16 RP0,1
.org 0x4E5D
    OR R0,R1 ; launch.c:694      OR R0,R1
.org 0x4E5F
    BEQ +7 ; launch.c:695      BEQ L_65
.org 0x4E61
    LDI16 RP0,0x7201 ; launch.c:697      LDI16 RP0,0x7201
.org 0x4E65
    JMP 0x5019 ; launch.c:698      JMP L_1
.org 0x4E68
    CALL 0x0FB2 ; launch.c:701      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x4E6B
    STXI16 [RP3+20],RP0 ; launch.c:702      STXI16 [RP3+20],RP0
.org 0x4E6E
    LDI16 RP0,0x0000 ; launch.c:704      LDI16 RP0,0x0000
.org 0x4E72
    LDI R1,0x00 ; launch.c:705      LDI R1,0
.org 0x4E75
    STXI [RP3+24],R0 ; launch.c:706      STXI [RP3+24],R0
.org 0x4E78
    LDXI R0,[RP3+24] ; launch.c:708      LDXI R0,[RP3+24]
.org 0x4E7B
    LDI R1,0x00 ; launch.c:709      LDI R1,0
.org 0x4E7E
    LDI16 RP1,0x0002 ; launch.c:710      LDI16 RP1,0x0002
.org 0x4E82
    CMP16 RP0,RP1 ; launch.c:711      CMP16 RP0,RP1
.org 0x4E84
    BLT +3 ; launch.c:712      BLT +3
.org 0x4E86
    JMP 0x4FF1 ; launch.c:713      JMP L_78
.org 0x4E89
    LDI16 RP0,0x0010 ; launch.c:715      LDI16 RP0,0x0010
.org 0x4E8D
    PUSH16 RP0 ; launch.c:716      PUSH16 RP0
.org 0x4E8F
    LDXI16 RP0,[RP3+12] ; launch.c:717      LDXI16 RP0,[RP3+12]
.org 0x4E92
    PUSH16 RP0 ; launch.c:718      PUSH16 RP0
.org 0x4E94
    LDI16 RP0,0x0000 ; launch.c:719      LDI16 RP0,0x0000
.org 0x4E98
    LDI R1,0x00 ; launch.c:720      LDI R1,0
.org 0x4E9B
    PUSH16 RP0 ; launch.c:721      PUSH16 RP0
.org 0x4E9D
    LDXI16 RP0,[RP3+14] ; launch.c:722      LDXI16 RP0,[RP3+14]
.org 0x4EA0
    PUSH16 RP0 ; launch.c:723      PUSH16 RP0
.org 0x4EA2
    LDXI R0,[RP3+24] ; launch.c:724      LDXI R0,[RP3+24]
.org 0x4EA5
    LDI R1,0x00 ; launch.c:725      LDI R1,0
.org 0x4EA8
    OR R0,R1 ; launch.c:726      OR R0,R1
.org 0x4EAA
    LDI16 RP0,0x0000 ; launch.c:727      LDI16 RP0,0
.org 0x4EAE
    BNE +2 ; launch.c:728      BNE +2
.org 0x4EB0
    INC16 RP0 ; launch.c:729      INC16 RP0
.org 0x4EB2
    LDI R1,0x00 ; launch.c:730      LDI R1,0
.org 0x4EB5
    PUSH16 RP0 ; launch.c:731      PUSH16 RP0
.org 0x4EB7
    CALL 0x50F6 ; launch.c:732      CALL fn_record_105
.org 0x4EBA
    ADJSP +10 ; launch.c:733      ADJSP +10
.org 0x4EBC
    STXI16 [RP3+10],RP0 ; launch.c:734      STXI16 [RP3+10],RP0
.org 0x4EBF
    LDXI16 RP0,[RP3+12] ; launch.c:735      LDXI16 RP0,[RP3+12]
.org 0x4EC2
    LDI16 RP1,0x0010 ; launch.c:736      LDI16 RP1,0x0010
.org 0x4EC6
    ADD16 RP0,RP1 ; launch.c:737      ADD16 RP0,RP1
.org 0x4EC8
    STXI16 [RP3+16],RP0 ; launch.c:738      STXI16 [RP3+16],RP0
.org 0x4ECB
    LDI16 RP0,0x0000 ; launch.c:740      LDI16 RP0,0x0000
.org 0x4ECF
    LDI R1,0x00 ; launch.c:741      LDI R1,0
.org 0x4ED2
    STXI [RP3+23],R0 ; launch.c:742      STXI [RP3+23],R0
.org 0x4ED5
    LDXI16 RP0,[RP3+10] ; launch.c:744      LDXI16 RP0,[RP3+10]
.org 0x4ED8
    OR R0,R1 ; launch.c:745      OR R0,R1
.org 0x4EDA
    LDI16 RP0,0x0000 ; launch.c:746      LDI16 RP0,0
.org 0x4EDE
    BNE +2 ; launch.c:747      BNE +2
.org 0x4EE0
    INC16 RP0 ; launch.c:748      INC16 RP0
.org 0x4EE2
    OR R0,R1 ; launch.c:749      OR R0,R1
.org 0x4EE4
    BEQ +36 ; launch.c:750      BEQ L_84
.org 0x4EE6
    LDXI R0,[RP3+23] ; launch.c:752      LDXI R0,[RP3+23]
.org 0x4EE9
    LDI R1,0x00 ; launch.c:753      LDI R1,0
.org 0x4EEC
    LDXI R2,[RP3+22] ; launch.c:754      LDXI R2,[RP3+22]
.org 0x4EEF
    LDI R3,0x00 ; launch.c:755      LDI R3,0
.org 0x4EF2
    CMP16 RP0,RP1 ; launch.c:756      CMP16 RP0,RP1
.org 0x4EF4
    LDI16 RP0,0x0001 ; launch.c:757      LDI16 RP0,1
.org 0x4EF8
    BLT +4 ; launch.c:758      BLT +4
.org 0x4EFA
    LDI16 RP0,0x0000 ; launch.c:759      LDI16 RP0,0
.org 0x4EFE
    OR R0,R1 ; launch.c:760      OR R0,R1
.org 0x4F00
    LDI16 RP0,0x0000 ; launch.c:761      LDI16 RP0,0
.org 0x4F04
    BEQ +2 ; launch.c:762      BEQ +2
.org 0x4F06
    INC16 RP0 ; launch.c:763      INC16 RP0
.org 0x4F08
    JR +4 ; launch.c:764      JR L_85
.org 0x4F0A
    LDI16 RP0,0x0000 ; launch.c:766      LDI16 RP0,0
.org 0x4F0E
    OR R0,R1 ; launch.c:768      OR R0,R1
.org 0x4F10
    BNE +3 ; launch.c:769      BNE +3
.org 0x4F12
    JMP 0x4FBD ; launch.c:770      JMP L_83
.org 0x4F15
    LDXI16 RP0,[RP3+16] ; launch.c:772      LDXI16 RP0,[RP3+16]
.org 0x4F18
    MOV16 RP2,RP0 ; launch.c:773      MOV16 RP2,RP0
.org 0x4F1A
    LDI16 RP0,0x0019 ; launch.c:774      LDI16 RP0,25
.org 0x4F1E
    ADD16 RP0,RP3 ; launch.c:775      ADD16 RP0,RP3
.org 0x4F20
    STX16 [RP0],RP2 ; launch.c:776      STX16 [RP0],RP2
.org 0x4F22
    LDI16 RP1,0x0000 ; launch.c:777      LDI16 RP1,0
.org 0x4F26
    STXI16 [RP0+2],RP1 ; launch.c:778      STXI16 [RP0+2],RP1
.org 0x4F29
    LDXI16 RP1,[RP0+0] ; launch.c:779      LDXI16 RP1,[RP0+0]
.org 0x4F2C
    PUSH16 RP1 ; launch.c:780      PUSH16 RP1
.org 0x4F2E
    LDXI16 RP1,[RP0+2] ; launch.c:781      LDXI16 RP1,[RP0+2]
.org 0x4F31
    PUSH16 RP1 ; launch.c:782      PUSH16 RP1
.org 0x4F33
    LDI16 RP0,0x8010 ; launch.c:783      LDI16 RP0,c_736563746F72
.org 0x4F37
    PUSH16 RP0 ; launch.c:784      PUSH16 RP0
.org 0x4F39
    LDI16 RP0,0x0002 ; launch.c:785      LDI16 RP0,0x0002
.org 0x4F3D
    PUSH16 RP0 ; launch.c:786      PUSH16 RP0
.org 0x4F3F
    CALL 0x464F ; launch.c:787      CALL c_696E64657865645F72656164
.org 0x4F42
    ADJSP +8 ; launch.c:788      ADJSP +8
.org 0x4F44
    STXI16 [RP3+10],RP0 ; launch.c:789      STXI16 [RP3+10],RP0
.org 0x4F47
    LDXI16 RP0,[RP3+10] ; launch.c:790      LDXI16 RP0,[RP3+10]
.org 0x4F4A
    OR R0,R1 ; launch.c:791      OR R0,R1
.org 0x4F4C
    BEQ +2 ; launch.c:792      BEQ L_87
.org 0x4F4E
    JR +109 ; launch.c:794      JR L_83
.org 0x4F50
    LDI16 RP0,0x8010 ; launch.c:796      LDI16 RP0,c_736563746F72
.org 0x4F54
    PUSH16 RP0 ; launch.c:797      PUSH16 RP0
.org 0x4F56
    CALL 0x29C0 ; launch.c:798      CALL c_6765743136
.org 0x4F59
    ADJSP +2 ; launch.c:799      ADJSP +2
.org 0x4F5B
    STXI16 [RP3+18],RP0 ; launch.c:800      STXI16 [RP3+18],RP0
.org 0x4F5E
    LDXI16 RP0,[RP3+16] ; launch.c:802      LDXI16 RP0,[RP3+16]
.org 0x4F61
    INC16 RP0 ; launch.c:803      INC16 RP0
.org 0x4F63
    INC16 RP0 ; launch.c:804      INC16 RP0
.org 0x4F65
    PUSH16 RP0 ; launch.c:805      PUSH16 RP0
.org 0x4F67
    LDI16 RP0,0x1000 ; launch.c:806      LDI16 RP0,0x1000
.org 0x4F6B
    PUSH16 RP0 ; launch.c:807      PUSH16 RP0
.org 0x4F6D
    LDI16 RP0,0x0070 ; launch.c:808      LDI16 RP0,0x0070
.org 0x4F71
    LDXI R2,[RP3+23] ; launch.c:809      LDXI R2,[RP3+23]
.org 0x4F74
    LDI R3,0x00 ; launch.c:810      LDI R3,0
.org 0x4F77
    ADD16 RP0,RP1 ; launch.c:811      ADD16 RP0,RP1
.org 0x4F79
    LDI R1,0x00 ; launch.c:812      LDI R1,0
.org 0x4F7C
    PUSH16 RP0 ; launch.c:813      PUSH16 RP0
.org 0x4F7E
    LDXI16 RP0,[RP3+18] ; launch.c:814      LDXI16 RP0,[RP3+18]
.org 0x4F81
    PUSH16 RP0 ; launch.c:815      PUSH16 RP0
.org 0x4F83
    LDXI R0,[RP3+24] ; launch.c:816      LDXI R0,[RP3+24]
.org 0x4F86
    LDI R1,0x00 ; launch.c:817      LDI R1,0
.org 0x4F89
    OR R0,R1 ; launch.c:818      OR R0,R1
.org 0x4F8B
    LDI16 RP0,0x0000 ; launch.c:819      LDI16 RP0,0
.org 0x4F8F
    BNE +2 ; launch.c:820      BNE +2
.org 0x4F91
    INC16 RP0 ; launch.c:821      INC16 RP0
.org 0x4F93
    LDI R1,0x00 ; launch.c:822      LDI R1,0
.org 0x4F96
    PUSH16 RP0 ; launch.c:823      PUSH16 RP0
.org 0x4F98
    CALL 0x50F6 ; launch.c:824      CALL fn_record_105
.org 0x4F9B
    ADJSP +10 ; launch.c:825      ADJSP +10
.org 0x4F9D
    STXI16 [RP3+10],RP0 ; launch.c:826      STXI16 [RP3+10],RP0
.org 0x4FA0
    LDXI16 RP0,[RP3+16] ; launch.c:827      LDXI16 RP0,[RP3+16]
.org 0x4FA3
    LDI16 RP1,0x1002 ; launch.c:828      LDI16 RP1,0x1002
.org 0x4FA7
    ADD16 RP0,RP1 ; launch.c:829      ADD16 RP0,RP1
.org 0x4FA9
    STXI16 [RP3+16],RP0 ; launch.c:830      STXI16 [RP3+16],RP0
.org 0x4FAC
    LDXI R0,[RP3+23] ; launch.c:834      LDXI R0,[RP3+23]
.org 0x4FAF
    LDI R1,0x00 ; launch.c:835      LDI R1,0
.org 0x4FB2
    INC16 RP0 ; launch.c:836      INC16 RP0
.org 0x4FB4
    LDI R1,0x00 ; launch.c:837      LDI R1,0
.org 0x4FB7
    STXI [RP3+23],R0 ; launch.c:838      STXI [RP3+23],R0
.org 0x4FBA
    JMP 0x4ED5 ; launch.c:839      JMP L_81
.org 0x4FBD
    LDXI16 RP0,[RP3+10] ; launch.c:843      LDXI16 RP0,[RP3+10]
.org 0x4FC0
    OR R0,R1 ; launch.c:844      OR R0,R1
.org 0x4FC2
    BEQ +28 ; launch.c:845      BEQ L_89
.org 0x4FC4
    LDXI16 RP0,[RP3+20] ; launch.c:847      LDXI16 RP0,[RP3+20]
.org 0x4FC7
    PUSH16 RP0 ; launch.c:848      PUSH16 RP0
.org 0x4FC9
    CALL 0x0F8E ; launch.c:849      CALL c_61686E385F62616E6B5F73656C656374
.org 0x4FCC
    ADJSP +2 ; launch.c:850      ADJSP +2
.org 0x4FCE
    LDXI R0,[RP3+24] ; launch.c:851      LDXI R0,[RP3+24]
.org 0x4FD1
    LDI R1,0x00 ; launch.c:852      LDI R1,0
.org 0x4FD4
    OR R0,R1 ; launch.c:853      OR R0,R1
.org 0x4FD6
    BEQ +3 ; launch.c:854      BEQ L_92
.org 0x4FD8
    CALL 0x0FAF ; launch.c:856      CALL c_61686E385F7265626F6F74
.org 0x4FDB
    LDXI16 RP0,[RP3+10] ; launch.c:858      LDXI16 RP0,[RP3+10]
.org 0x4FDE
    JR +57 ; launch.c:859      JR L_1
.org 0x4FE0
    LDXI R0,[RP3+24] ; launch.c:865      LDXI R0,[RP3+24]
.org 0x4FE3
    LDI R1,0x00 ; launch.c:866      LDI R1,0
.org 0x4FE6
    INC16 RP0 ; launch.c:867      INC16 RP0
.org 0x4FE8
    LDI R1,0x00 ; launch.c:868      LDI R1,0
.org 0x4FEB
    STXI [RP3+24],R0 ; launch.c:869      STXI [RP3+24],R0
.org 0x4FEE
    JMP 0x4E78 ; launch.c:870      JMP L_76
.org 0x4FF1
    LDXI16 RP0,[RP3+20] ; launch.c:874      LDXI16 RP0,[RP3+20]
.org 0x4FF4
    PUSH16 RP0 ; launch.c:875      PUSH16 RP0
.org 0x4FF6
    CALL 0x0F8E ; launch.c:876      CALL c_61686E385F62616E6B5F73656C656374
.org 0x4FF9
    ADJSP +2 ; launch.c:877      ADJSP +2
.org 0x4FFB
    LDXI16 RP0,[RP3+12] ; launch.c:879      LDXI16 RP0,[RP3+12]
.org 0x4FFE
    PUSH16 RP0 ; launch.c:880      PUSH16 RP0
.org 0x5000
    LDXI16 RP0,[RP3+14] ; launch.c:881      LDXI16 RP0,[RP3+14]
.org 0x5003
    PUSH16 RP0 ; launch.c:882      PUSH16 RP0
.org 0x5005
    CALL 0x0FB5 ; launch.c:883      CALL c_61686E385F6C61756E63685F737461676564
.org 0x5008
    ADJSP +4 ; launch.c:884      ADJSP +4
.org 0x500A
    STXI16 [RP3+10],RP0 ; launch.c:885      STXI16 [RP3+10],RP0
.org 0x500D
    CALL 0x0FAF ; launch.c:887      CALL c_61686E385F7265626F6F74
.org 0x5010
    LDXI16 RP0,[RP3+10] ; launch.c:888      LDXI16 RP0,[RP3+10]
.org 0x5013
    JR +4 ; launch.c:889      JR L_1
.org 0x5015
    LDI16 RP0,0x0000 ; launch.c:891      LDI16 RP0,0
.org 0x5019
    LDI16 RP1,0x0029 ; launch.c:893      LDI16 RP1,41
.org 0x501D
    ADD16 RP3,RP1 ; launch.c:894      ADD16 RP3,RP1
.org 0x501F
    RET ; launch.c:895      RET
.org 0x5020
    LDI16 RP1,0x002F ; launch.c:899      LDI16 RP1,47
.org 0x5024
    SUB16 RP3,RP1 ; launch.c:900      SUB16 RP3,RP1
.org 0x5026
    LDI16 RP1,0xA000 ; launch.c:901      LDI16 RP1,0xA000
.org 0x502A
    CMP16 RP3,RP1 ; launch.c:902      CMP16 RP3,RP1
.org 0x502C
    BHS +3 ; launch.c:903      BHS +3
.org 0x502E
    JMP 0x5271 ; launch.c:904      JMP __frame_fault
.org 0x5031
    LDS16 RP0,[SP+2] ; launch.c:905      LDS16 RP0,[SP+2]
.org 0x5034
    STXI16 [RP3+0],RP0 ; launch.c:906      STXI16 [RP3+0],RP0
.org 0x5037
    LDI16 RP0,0x0002 ; launch.c:914      LDI16 RP0,0x0002
.org 0x503B
    MOV16 RP2,RP0 ; launch.c:915      MOV16 RP2,RP0
.org 0x503D
    LDI16 RP0,0x002B ; launch.c:916      LDI16 RP0,43
.org 0x5041
    ADD16 RP0,RP3 ; launch.c:917      ADD16 RP0,RP3
.org 0x5043
    STX16 [RP0],RP2 ; launch.c:918      STX16 [RP0],RP2
.org 0x5045
    LDI16 RP1,0x0000 ; launch.c:919      LDI16 RP1,0
.org 0x5049
    TEST R5,R5 ; launch.c:920      TEST R5,R5
.org 0x504B
    BPL +4 ; launch.c:921      BPL +4
.org 0x504D
    LDI16 RP1,0xFFFF ; launch.c:922      LDI16 RP1,65535
.org 0x5051
    STXI16 [RP0+2],RP1 ; launch.c:923      STXI16 [RP0+2],RP1
.org 0x5054
    LDXI16 RP1,[RP0+0] ; launch.c:924      LDXI16 RP1,[RP0+0]
.org 0x5057
    PUSH16 RP1 ; launch.c:925      PUSH16 RP1
.org 0x5059
    LDXI16 RP1,[RP0+2] ; launch.c:926      LDXI16 RP1,[RP0+2]
.org 0x505C
    PUSH16 RP1 ; launch.c:927      PUSH16 RP1
.org 0x505E
    LDXI16 RP0,[RP3+0] ; launch.c:928      LDXI16 RP0,[RP3+0]
.org 0x5061
    PUSH16 RP0 ; launch.c:929      PUSH16 RP0
.org 0x5063
    LDI16 RP0,0x0002 ; launch.c:930      LDI16 RP0,2
.org 0x5067
    ADD16 RP0,RP3 ; launch.c:931      ADD16 RP0,RP3
.org 0x5069
    PUSH16 RP0 ; launch.c:932      PUSH16 RP0
.org 0x506B
    LDI16 RP0,0x0006 ; launch.c:933      LDI16 RP0,6
.org 0x506F
    ADD16 RP0,RP3 ; launch.c:934      ADD16 RP0,RP3
.org 0x5071
    PUSH16 RP0 ; launch.c:935      PUSH16 RP0
.org 0x5073
    LDI16 RP0,0x000A ; launch.c:936      LDI16 RP0,10
.org 0x5077
    ADD16 RP0,RP3 ; launch.c:937      ADD16 RP0,RP3
.org 0x5079
    PUSH16 RP0 ; launch.c:938      PUSH16 RP0
.org 0x507B
    CALL 0x71AE ; launch.c:939      CALL c_66696E645F656E747279
.org 0x507E
    ADJSP +12 ; launch.c:940      ADJSP +12
.org 0x5080
    STXI16 [RP3+8],RP0 ; launch.c:941      STXI16 [RP3+8],RP0
.org 0x5083
    LDXI16 RP0,[RP3+8] ; launch.c:942      LDXI16 RP0,[RP3+8]
.org 0x5086
    OR R0,R1 ; launch.c:943      OR R0,R1
.org 0x5088
    BEQ +5 ; launch.c:944      BEQ L_102
.org 0x508A
    LDXI16 RP0,[RP3+8] ; launch.c:946      LDXI16 RP0,[RP3+8]
.org 0x508D
    JR +96 ; launch.c:947      JR L_94
.org 0x508F
    LDI16 RP0,0x0002 ; launch.c:950      LDI16 RP0,2
.org 0x5093
    ADD16 RP0,RP3 ; launch.c:951      ADD16 RP0,RP3
.org 0x5095
    LDI16 RP1,0x002B ; launch.c:952      LDI16 RP1,43
.org 0x5099
    ADD16 RP1,RP3 ; launch.c:953      ADD16 RP1,RP3
.org 0x509B
    CALL 0x5274 ; launch.c:954      CALL __os_copy4
.org 0x509E
    MOV16 RP0,RP1 ; launch.c:955      MOV16 RP0,RP1
.org 0x50A0
    LDXI16 RP1,[RP0+0] ; launch.c:956      LDXI16 RP1,[RP0+0]
.org 0x50A3
    PUSH16 RP1 ; launch.c:957      PUSH16 RP1
.org 0x50A5
    LDXI16 RP1,[RP0+2] ; launch.c:958      LDXI16 RP1,[RP0+2]
.org 0x50A8
    PUSH16 RP1 ; launch.c:959      PUSH16 RP1
.org 0x50AA
    CALL 0x2E73 ; launch.c:960      CALL c_726561645F636C7573746572
.org 0x50AD
    ADJSP +4 ; launch.c:961      ADJSP +4
.org 0x50AF
    STXI16 [RP3+8],RP0 ; launch.c:962      STXI16 [RP3+8],RP0
.org 0x50B2
    LDXI16 RP0,[RP3+8] ; launch.c:963      LDXI16 RP0,[RP3+8]
.org 0x50B5
    OR R0,R1 ; launch.c:964      OR R0,R1
.org 0x50B7
    BEQ +5 ; launch.c:965      BEQ L_104
.org 0x50B9
    LDXI16 RP0,[RP3+8] ; launch.c:967      LDXI16 RP0,[RP3+8]
.org 0x50BC
    JR +49 ; launch.c:968      JR L_94
.org 0x50BE
    LDI16 RP0,0x8010 ; launch.c:971      LDI16 RP0,c_736563746F72
.org 0x50C2
    LDXI16 RP1,[RP3+6] ; launch.c:972      LDXI16 RP1,[RP3+6]
.org 0x50C5
    ADD16 RP0,RP1 ; launch.c:973      ADD16 RP0,RP1
.org 0x50C7
    PUSH16 RP0 ; launch.c:974      PUSH16 RP0
.org 0x50C9
    LDI16 RP0,0x000B ; launch.c:975      LDI16 RP0,11
.org 0x50CD
    ADD16 RP0,RP3 ; launch.c:976      ADD16 RP0,RP3
.org 0x50CF
    PUSH16 RP0 ; launch.c:977      PUSH16 RP0
.org 0x50D1
    LDI16 RP0,0x0020 ; launch.c:978      LDI16 RP0,0x0020
.org 0x50D5
    PUSH16 RP0 ; launch.c:979      PUSH16 RP0
.org 0x50D7
    CALL 0x2ADD ; launch.c:980      CALL c_62797465735F636F7079
.org 0x50DA
    ADJSP +6 ; launch.c:981      ADJSP +6
.org 0x50DC
    LDI16 RP0,0x000B ; launch.c:982      LDI16 RP0,11
.org 0x50E0
    ADD16 RP0,RP3 ; launch.c:983      ADD16 RP0,RP3
.org 0x50E2
    PUSH16 RP0 ; launch.c:984      PUSH16 RP0
.org 0x50E4
    CALL 0x485C ; launch.c:985      CALL c_6C61756E63685F66696C65
.org 0x50E7
    ADJSP +2 ; launch.c:986      ADJSP +2
.org 0x50E9
    JR +4 ; launch.c:987      JR L_94
.org 0x50EB
    LDI16 RP0,0x0000 ; launch.c:989      LDI16 RP0,0
.org 0x50EF
    LDI16 RP1,0x002F ; launch.c:991      LDI16 RP1,47
.org 0x50F3
    ADD16 RP3,RP1 ; launch.c:992      ADD16 RP3,RP1
.org 0x50F5
    RET ; launch.c:993      RET
.org 0x50F6
    LDI16 RP1,0x0018 ; launch.c:997      LDI16 RP1,24
.org 0x50FA
    SUB16 RP3,RP1 ; launch.c:998      SUB16 RP3,RP1
.org 0x50FC
    LDI16 RP1,0xA000 ; launch.c:999      LDI16 RP1,0xA000
.org 0x5100
    CMP16 RP3,RP1 ; launch.c:1000      CMP16 RP3,RP1
.org 0x5102
    BHS +3 ; launch.c:1001      BHS +3
.org 0x5104
    JMP 0x5271 ; launch.c:1002      JMP __frame_fault
.org 0x5107
    LDS16 RP0,[SP+10] ; launch.c:1003      LDS16 RP0,[SP+10]
.org 0x510A
    STXI16 [RP3+0],RP0 ; launch.c:1004      STXI16 [RP3+0],RP0
.org 0x510D
    LDS16 RP0,[SP+8] ; launch.c:1005      LDS16 RP0,[SP+8]
.org 0x5110
    STXI16 [RP3+2],RP0 ; launch.c:1006      STXI16 [RP3+2],RP0
.org 0x5113
    LDS16 RP0,[SP+6] ; launch.c:1007      LDS16 RP0,[SP+6]
.org 0x5116
    STXI [RP3+4],R0 ; launch.c:1008      STXI [RP3+4],R0
.org 0x5119
    LDS16 RP0,[SP+4] ; launch.c:1009      LDS16 RP0,[SP+4]
.org 0x511C
    STXI16 [RP3+5],RP0 ; launch.c:1010      STXI16 [RP3+5],RP0
.org 0x511F
    LDS16 RP0,[SP+2] ; launch.c:1011      LDS16 RP0,[SP+2]
.org 0x5122
    STXI [RP3+7],R0 ; launch.c:1012      STXI [RP3+7],R0
.org 0x5125
    LDI16 RP0,0x0000 ; launch.c:1015      LDI16 RP0,0x0000
.org 0x5129
    STXI16 [RP3+8],RP0 ; launch.c:1016      STXI16 [RP3+8],RP0
.org 0x512C
    LDI16 RP0,0xFFFF ; launch.c:1020      LDI16 RP0,0xFFFF
.org 0x5130
    STXI16 [RP3+14],RP0 ; launch.c:1021      STXI16 [RP3+14],RP0
.org 0x5133
    LDXI16 RP0,[RP3+8] ; launch.c:1025      LDXI16 RP0,[RP3+8]
.org 0x5136
    LDXI16 RP1,[RP3+2] ; launch.c:1026      LDXI16 RP1,[RP3+2]
.org 0x5139
    CMP16 RP0,RP1 ; launch.c:1027      CMP16 RP0,RP1
.org 0x513B
    BLO +3 ; launch.c:1028      BLO +3
.org 0x513D
    JMP 0x5250 ; launch.c:1029      JMP L_116
.org 0x5140
    LDXI16 RP0,[RP3+2] ; launch.c:1031      LDXI16 RP0,[RP3+2]
.org 0x5143
    LDXI16 RP1,[RP3+8] ; launch.c:1032      LDXI16 RP1,[RP3+8]
.org 0x5146
    SUB16 RP0,RP1 ; launch.c:1033      SUB16 RP0,RP1
.org 0x5148
    STXI16 [RP3+10],RP0 ; launch.c:1034      STXI16 [RP3+10],RP0
.org 0x514B
    LDXI16 RP0,[RP3+10] ; launch.c:1035      LDXI16 RP0,[RP3+10]
.org 0x514E
    LDI16 RP1,0x0200 ; launch.c:1036      LDI16 RP1,0x0200
.org 0x5152
    CMP16 RP0,RP1 ; launch.c:1037      CMP16 RP0,RP1
.org 0x5154
    BLS +7 ; launch.c:1038      BLS L_118
.org 0x5156
    LDI16 RP0,0x0200 ; launch.c:1040      LDI16 RP0,0x0200
.org 0x515A
    STXI16 [RP3+10],RP0 ; launch.c:1041      STXI16 [RP3+10],RP0
.org 0x515D
    LDXI16 RP0,[RP3+0] ; launch.c:1044      LDXI16 RP0,[RP3+0]
.org 0x5160
    MOV16 RP2,RP0 ; launch.c:1045      MOV16 RP2,RP0
.org 0x5162
    LDI16 RP0,0x0010 ; launch.c:1046      LDI16 RP0,16
.org 0x5166
    ADD16 RP0,RP3 ; launch.c:1047      ADD16 RP0,RP3
.org 0x5168
    STX16 [RP0],RP2 ; launch.c:1048      STX16 [RP0],RP2
.org 0x516A
    LDI16 RP1,0x0000 ; launch.c:1049      LDI16 RP1,0
.org 0x516E
    STXI16 [RP0+2],RP1 ; launch.c:1050      STXI16 [RP0+2],RP1
.org 0x5171
    PUSH16 RP0 ; launch.c:1051      PUSH16 RP0
.org 0x5173
    LDXI16 RP0,[RP3+8] ; launch.c:1052      LDXI16 RP0,[RP3+8]
.org 0x5176
    MOV16 RP2,RP0 ; launch.c:1053      MOV16 RP2,RP0
.org 0x5178
    LDI16 RP0,0x0014 ; launch.c:1054      LDI16 RP0,20
.org 0x517C
    ADD16 RP0,RP3 ; launch.c:1055      ADD16 RP0,RP3
.org 0x517E
    STX16 [RP0],RP2 ; launch.c:1056      STX16 [RP0],RP2
.org 0x5180
    LDI16 RP1,0x0000 ; launch.c:1057      LDI16 RP1,0
.org 0x5184
    STXI16 [RP0+2],RP1 ; launch.c:1058      STXI16 [RP0+2],RP1
.org 0x5187
    MOV16 RP1,RP0 ; launch.c:1059      MOV16 RP1,RP0
.org 0x5189
    POP16 RP0 ; launch.c:1060      POP16 RP0
.org 0x518B
    PUSH16 RP3 ; launch.c:1061      PUSH16 RP3
.org 0x518D
    LDXI16 RP2,[RP0+0] ; launch.c:1062      LDXI16 RP2,[RP0+0]
.org 0x5190
    LDXI16 RP3,[RP1+0] ; launch.c:1063      LDXI16 RP3,[RP1+0]
.org 0x5193
    ADD16 RP2,RP3 ; launch.c:1064      ADD16 RP2,RP3
.org 0x5195
    STXI16 [RP0+0],RP2 ; launch.c:1065      STXI16 [RP0+0],RP2
.org 0x5198
    LDXI16 RP2,[RP0+2] ; launch.c:1066      LDXI16 RP2,[RP0+2]
.org 0x519B
    LDXI16 RP3,[RP1+2] ; launch.c:1067      LDXI16 RP3,[RP1+2]
.org 0x519E
    ADC16 RP2,RP3 ; launch.c:1068      ADC16 RP2,RP3
.org 0x51A0
    STXI16 [RP0+2],RP2 ; launch.c:1069      STXI16 [RP0+2],RP2
.org 0x51A3
    POP16 RP3 ; launch.c:1070      POP16 RP3
.org 0x51A5
    LDXI16 RP1,[RP0+0] ; launch.c:1071      LDXI16 RP1,[RP0+0]
.org 0x51A8
    PUSH16 RP1 ; launch.c:1072      PUSH16 RP1
.org 0x51AA
    LDXI16 RP1,[RP0+2] ; launch.c:1073      LDXI16 RP1,[RP0+2]
.org 0x51AD
    PUSH16 RP1 ; launch.c:1074      PUSH16 RP1
.org 0x51AF
    LDI16 RP0,0x8010 ; launch.c:1075      LDI16 RP0,c_736563746F72
.org 0x51B3
    PUSH16 RP0 ; launch.c:1076      PUSH16 RP0
.org 0x51B5
    LDXI16 RP0,[RP3+10] ; launch.c:1077      LDXI16 RP0,[RP3+10]
.org 0x51B8
    PUSH16 RP0 ; launch.c:1078      PUSH16 RP0
.org 0x51BA
    CALL 0x464F ; launch.c:1079      CALL c_696E64657865645F72656164
.org 0x51BD
    ADJSP +8 ; launch.c:1080      ADJSP +8
.org 0x51BF
    STXI16 [RP3+12],RP0 ; launch.c:1081      STXI16 [RP3+12],RP0
.org 0x51C2
    LDXI16 RP0,[RP3+12] ; launch.c:1082      LDXI16 RP0,[RP3+12]
.org 0x51C5
    OR R0,R1 ; launch.c:1083      OR R0,R1
.org 0x51C7
    BEQ +6 ; launch.c:1084      BEQ L_120
.org 0x51C9
    LDXI16 RP0,[RP3+12] ; launch.c:1086      LDXI16 RP0,[RP3+12]
.org 0x51CC
    JMP 0x526A ; launch.c:1087      JMP L_106
.org 0x51CF
    LDXI R0,[RP3+7] ; launch.c:1090      LDXI R0,[RP3+7]
.org 0x51D2
    LDI R1,0x00 ; launch.c:1091      LDI R1,0
.org 0x51D5
    OR R0,R1 ; launch.c:1092      OR R0,R1
.org 0x51D7
    BEQ +6 ; launch.c:1093      BEQ L_122
.org 0x51D9
    LDI16 RP0,0x003C ; launch.c:1095      LDI16 RP0,0x003C
.org 0x51DD
    JR +33 ; launch.c:1096      JR L_123
.org 0x51DF
    LDXI R0,[RP3+4] ; launch.c:1098      LDXI R0,[RP3+4]
.org 0x51E2
    LDI R1,0x00 ; launch.c:1099      LDI R1,0
.org 0x51E5
    PUSH16 RP0 ; launch.c:1100      PUSH16 RP0
.org 0x51E7
    LDXI16 RP0,[RP3+8] ; launch.c:1101      LDXI16 RP0,[RP3+8]
.org 0x51EA
    MOV R0,R1 ; launch.c:1102      MOV R0,R1
.org 0x51EC
    LDI R1,0x00 ; launch.c:1103      LDI R1,0
.org 0x51EF
    LDI R2,0x04 ; launch.c:1104      LDI R2,4
.org 0x51F2
    SHR R1 ; launch.c:1106      SHR R1
.org 0x51F4
    RCR R0 ; launch.c:1107      RCR R0
.org 0x51F6
    DEC R2 ; launch.c:1108      DEC R2
.org 0x51F8
    BNE -8 ; launch.c:1109      BNE L_124
.org 0x51FA
    MOV16 RP1,RP0 ; launch.c:1110      MOV16 RP1,RP0
.org 0x51FC
    POP16 RP0 ; launch.c:1111      POP16 RP0
.org 0x51FE
    ADD16 RP0,RP1 ; launch.c:1112      ADD16 RP0,RP1
.org 0x5200
    PUSH16 RP0 ; launch.c:1114      PUSH16 RP0
.org 0x5202
    CALL 0x0F8E ; launch.c:1115      CALL c_61686E385F62616E6B5F73656C656374
.org 0x5205
    ADJSP +2 ; launch.c:1116      ADJSP +2
.org 0x5207
    STXI16 [RP3+12],RP0 ; launch.c:1117      STXI16 [RP3+12],RP0
.org 0x520A
    LDXI16 RP0,[RP3+12] ; launch.c:1118      LDXI16 RP0,[RP3+12]
.org 0x520D
    OR R0,R1 ; launch.c:1119      OR R0,R1
.org 0x520F
    BEQ +5 ; launch.c:1120      BEQ L_125
.org 0x5211
    LDXI16 RP0,[RP3+12] ; launch.c:1122      LDXI16 RP0,[RP3+12]
.org 0x5214
    JR +84 ; launch.c:1123      JR L_106
.org 0x5216
    LDI16 RP0,0x8010 ; launch.c:1126      LDI16 RP0,c_736563746F72
.org 0x521A
    PUSH16 RP0 ; launch.c:1127      PUSH16 RP0
.org 0x521C
    LDI16 RP0,0xE000 ; launch.c:1128      LDI16 RP0,0xE000
.org 0x5220
    PUSH16 RP0 ; launch.c:1129      PUSH16 RP0
.org 0x5222
    LDXI16 RP0,[RP3+8] ; launch.c:1130      LDXI16 RP0,[RP3+8]
.org 0x5225
    ANDI R1,0x0F ; launch.c:1131      ANDI R1,15
.org 0x5228
    MOV16 RP1,RP0 ; launch.c:1132      MOV16 RP1,RP0
.org 0x522A
    POP16 RP0 ; launch.c:1133      POP16 RP0
.org 0x522C
    ADD16 RP0,RP1 ; launch.c:1134      ADD16 RP0,RP1
.org 0x522E
    PUSH16 RP0 ; launch.c:1135      PUSH16 RP0
.org 0x5230
    LDXI16 RP0,[RP3+10] ; launch.c:1136      LDXI16 RP0,[RP3+10]
.org 0x5233
    PUSH16 RP0 ; launch.c:1137      PUSH16 RP0
.org 0x5235
    LDXI16 RP0,[RP3+14] ; launch.c:1138      LDXI16 RP0,[RP3+14]
.org 0x5238
    PUSH16 RP0 ; launch.c:1139      PUSH16 RP0
.org 0x523A
    CALL 0x730E ; launch.c:1140      CALL c_61686E385F73746167655F637263
.org 0x523D
    ADJSP +8 ; launch.c:1141      ADJSP +8
.org 0x523F
    STXI16 [RP3+14],RP0 ; launch.c:1142      STXI16 [RP3+14],RP0
.org 0x5242
    LDXI16 RP0,[RP3+8] ; launch.c:1143      LDXI16 RP0,[RP3+8]
.org 0x5245
    LDXI16 RP1,[RP3+10] ; launch.c:1144      LDXI16 RP1,[RP3+10]
.org 0x5248
    ADD16 RP0,RP1 ; launch.c:1145      ADD16 RP0,RP1
.org 0x524A
    STXI16 [RP3+8],RP0 ; launch.c:1146      STXI16 [RP3+8],RP0
.org 0x524D
    JMP 0x5133 ; launch.c:1150      JMP L_114
.org 0x5250
    LDXI16 RP0,[RP3+14] ; launch.c:1154      LDXI16 RP0,[RP3+14]
.org 0x5253
    LDXI16 RP1,[RP3+5] ; launch.c:1155      LDXI16 RP1,[RP3+5]
.org 0x5256
    CMP16 RP0,RP1 ; launch.c:1156      CMP16 RP0,RP1
.org 0x5258
    BNE +6 ; launch.c:1157      BNE L_127
.org 0x525A
    LDI16 RP0,0x0000 ; launch.c:1159      LDI16 RP0,0x0000
.org 0x525E
    JR +4 ; launch.c:1160      JR L_128
.org 0x5260
    LDI16 RP0,0x7208 ; launch.c:1162      LDI16 RP0,0x7208
.org 0x5264
    JR +4 ; launch.c:1164      JR L_106
.org 0x5266
    LDI16 RP0,0x0000 ; launch.c:1166      LDI16 RP0,0
.org 0x526A
    LDI16 RP1,0x0018 ; launch.c:1168      LDI16 RP1,24
.org 0x526E
    ADD16 RP3,RP1 ; launch.c:1169      ADD16 RP3,RP1
.org 0x5270
    RET ; launch.c:1170      RET
.org 0x5271
    HALT ; launch.c:1172      HALT
.org 0x5272
    JR -3 ; launch.c:1173      JR __frame_fault
.org 0x5274
    LDXI16 RP2,[RP0+0] ; launch.c:1175      LDXI16 RP2,[RP0+0]
.org 0x5277
    STXI16 [RP1+0],RP2 ; launch.c:1176      STXI16 [RP1+0],RP2
.org 0x527A
    LDXI16 RP2,[RP0+2] ; launch.c:1177      LDXI16 RP2,[RP0+2]
.org 0x527D
    STXI16 [RP1+2],RP2 ; launch.c:1178      STXI16 [RP1+2],RP2
.org 0x5280
    RET ; launch.c:1179      RET
.org 0x5281
    .byte 0x41,0x38,0x58,0x00
.org 0x5285
    LDI16 RP1,0x0006 ; mailbox.c:10      LDI16 RP1,6
.org 0x5289
    SUB16 RP3,RP1 ; mailbox.c:11      SUB16 RP3,RP1
.org 0x528B
    LDI16 RP1,0xA000 ; mailbox.c:12      LDI16 RP1,0xA000
.org 0x528F
    CMP16 RP3,RP1 ; mailbox.c:13      CMP16 RP3,RP1
.org 0x5291
    BLO +69 ; mailbox.c:14      BLO __frame_fault
.org 0x5293
    LDI16 RP1,0x0006 ; mailbox.c:16      LDI16 RP1,6
.org 0x5297
    ADD16 RP3,RP1 ; mailbox.c:17      ADD16 RP3,RP1
.org 0x5299
    RET ; mailbox.c:18      RET
.org 0x529A
    LDI16 RP1,0x000E ; mailbox.c:22      LDI16 RP1,14
.org 0x529E
    SUB16 RP3,RP1 ; mailbox.c:23      SUB16 RP3,RP1
.org 0x52A0
    LDI16 RP1,0xA000 ; mailbox.c:24      LDI16 RP1,0xA000
.org 0x52A4
    CMP16 RP3,RP1 ; mailbox.c:25      CMP16 RP3,RP1
.org 0x52A6
    BLO +48 ; mailbox.c:26      BLO __frame_fault
.org 0x52A8
    LDI16 RP0,0x0000 ; mailbox.c:30      LDI16 RP0,0x0000
.org 0x52AC
    LDI R1,0x00 ; mailbox.c:31      LDI R1,0
.org 0x52AF
    STXI [RP3+0],R0 ; mailbox.c:32      STXI [RP3+0],R0
.org 0x52B2
    LDI16 RP0,0x001E ; mailbox.c:34      LDI16 RP0,0x001E
.org 0x52B6
    PUSH16 RP0 ; mailbox.c:35      PUSH16 RP0
.org 0x52B8
    LDI16 RP0,0x0000 ; mailbox.c:36      LDI16 RP0,0x0000
.org 0x52BC
    PUSH16 RP0 ; mailbox.c:37      PUSH16 RP0
.org 0x52BE
    MOV16 RP0,RP3 ; mailbox.c:38      MOV16 RP0,RP3
.org 0x52C0
    PUSH16 RP0 ; mailbox.c:39      PUSH16 RP0
.org 0x52C2
    LDI16 RP0,0x0001 ; mailbox.c:40      LDI16 RP0,0x0001
.org 0x52C6
    PUSH16 RP0 ; mailbox.c:41      PUSH16 RP0
.org 0x52C8
    CALL 0x7AD6 ; mailbox.c:42      CALL c_61686E385F62616E6B5F7772697465
.org 0x52CB
    ADJSP +8 ; mailbox.c:43      ADJSP +8
.org 0x52CD
    LDI16 RP0,0x0000 ; mailbox.c:45      LDI16 RP0,0
.org 0x52D1
    LDI16 RP1,0x000E ; mailbox.c:47      LDI16 RP1,14
.org 0x52D5
    ADD16 RP3,RP1 ; mailbox.c:48      ADD16 RP3,RP1
.org 0x52D7
    RET ; mailbox.c:49      RET
.org 0x52D8
    HALT ; mailbox.c:51      HALT
.org 0x52D9
    JR -3 ; mailbox.c:52      JR __frame_fault
.org 0x52DB
    LDI16 RP1,0x0006 ; main.c:101      LDI16 RP1,6
.org 0x52DF
    SUB16 RP3,RP1 ; main.c:102      SUB16 RP3,RP1
.org 0x52E1
    LDI16 RP1,0xA000 ; main.c:103      LDI16 RP1,0xA000
.org 0x52E5
    CMP16 RP3,RP1 ; main.c:104      CMP16 RP3,RP1
.org 0x52E7
    BHS +3 ; main.c:105      BHS +3
.org 0x52E9
    JMP 0x6CFA ; main.c:106      JMP __frame_fault
.org 0x52EC
    LDI16 RP1,0x0006 ; main.c:107      LDI16 RP1,6
.org 0x52F0
    ADD16 RP3,RP1 ; main.c:108      ADD16 RP3,RP1
.org 0x52F2
    RET ; main.c:109      RET
.org 0x52F3
    LDI16 RP1,0x000C ; main.c:113      LDI16 RP1,12
.org 0x52F7
    SUB16 RP3,RP1 ; main.c:114      SUB16 RP3,RP1
.org 0x52F9
    LDI16 RP1,0xA000 ; main.c:115      LDI16 RP1,0xA000
.org 0x52FD
    CMP16 RP3,RP1 ; main.c:116      CMP16 RP3,RP1
.org 0x52FF
    BHS +3 ; main.c:117      BHS +3
.org 0x5301
    JMP 0x6CFA ; main.c:118      JMP __frame_fault
.org 0x5304
    LDS16 RP0,[SP+2] ; main.c:119      LDS16 RP0,[SP+2]
.org 0x5307
    STXI [RP3+0],R0 ; main.c:120      STXI [RP3+0],R0
.org 0x530A
    LDI16 RP0,0x888E ; main.c:123      LDI16 RP0,c_7061746873
.org 0x530E
    PUSH16 RP0 ; main.c:124      PUSH16 RP0
.org 0x5310
    LDXI R0,[RP3+0] ; main.c:125      LDXI R0,[RP3+0]
.org 0x5313
    LDI R1,0x00 ; main.c:126      LDI R1,0
.org 0x5316
    LDI R2,0x04 ; main.c:127      LDI R2,4
.org 0x5319
    SHL R0 ; main.c:129      SHL R0
.org 0x531B
    RCL R1 ; main.c:130      RCL R1
.org 0x531D
    DEC R2 ; main.c:131      DEC R2
.org 0x531F
    BNE -8 ; main.c:132      BNE L_4
.org 0x5321
    PUSH16 RP0 ; main.c:133      PUSH16 RP0
.org 0x5323
    LDI16 RP0,0x884A ; main.c:134      LDI16 RP0,c_6465707468
.org 0x5327
    LDXI R2,[RP3+0] ; main.c:135      LDXI R2,[RP3+0]
.org 0x532A
    LDI R3,0x00 ; main.c:136      LDI R3,0
.org 0x532D
    ADD16 RP0,RP1 ; main.c:137      ADD16 RP0,RP1
.org 0x532F
    LDX R0,[RP0] ; main.c:138      LDX R0,[RP0]
.org 0x5331
    LDI R1,0x00 ; main.c:139      LDI R1,0
.org 0x5334
    MOV16 RP1,RP0 ; main.c:140      MOV16 RP1,RP0
.org 0x5336
    POP16 RP0 ; main.c:141      POP16 RP0
.org 0x5338
    ADD16 RP0,RP1 ; main.c:142      ADD16 RP0,RP1
.org 0x533A
    MOV16 RP1,RP0 ; main.c:143      MOV16 RP1,RP0
.org 0x533C
    POP16 RP0 ; main.c:144      POP16 RP0
.org 0x533E
    ADD16 RP1,RP1 ; main.c:145      ADD16 RP1,RP1
.org 0x5340
    ADD16 RP1,RP1 ; main.c:146      ADD16 RP1,RP1
.org 0x5342
    ADD16 RP0,RP1 ; main.c:147      ADD16 RP0,RP1
.org 0x5344
    LDI16 RP1,0x0008 ; main.c:148      LDI16 RP1,8
.org 0x5348
    ADD16 RP1,RP3 ; main.c:149      ADD16 RP1,RP3
.org 0x534A
    CALL 0x6D73 ; main.c:150      CALL __os_copy4
.org 0x534D
    MOV16 RP0,RP1 ; main.c:151      MOV16 RP0,RP1
.org 0x534F
    LDS16 RP1,[SP+4] ; main.c:152      LDS16 RP1,[SP+4]
.org 0x5352
    CALL 0x6D73 ; main.c:153      CALL __os_copy4
.org 0x5355
    JR +13 ; main.c:154      JR L_1
.org 0x5357
    LDS16 RP1,[SP+4] ; main.c:156      LDS16 RP1,[SP+4]
.org 0x535A
    LDI16 RP0,0x0000 ; main.c:157      LDI16 RP0,0
.org 0x535E
    STXI16 [RP1+0],RP0 ; main.c:158      STXI16 [RP1+0],RP0
.org 0x5361
    STXI16 [RP1+2],RP0 ; main.c:159      STXI16 [RP1+2],RP0
.org 0x5364
    LDI16 RP1,0x000C ; main.c:161      LDI16 RP1,12
.org 0x5368
    ADD16 RP3,RP1 ; main.c:162      ADD16 RP3,RP1
.org 0x536A
    RET ; main.c:163      RET
.org 0x536B
    LDI16 RP1,0x0023 ; main.c:167      LDI16 RP1,35
.org 0x536F
    SUB16 RP3,RP1 ; main.c:168      SUB16 RP3,RP1
.org 0x5371
    LDI16 RP1,0xA000 ; main.c:169      LDI16 RP1,0xA000
.org 0x5375
    CMP16 RP3,RP1 ; main.c:170      CMP16 RP3,RP1
.org 0x5377
    BHS +3 ; main.c:171      BHS +3
.org 0x5379
    JMP 0x6CFA ; main.c:172      JMP __frame_fault
.org 0x537C
    LDS16 RP0,[SP+6] ; main.c:173      LDS16 RP0,[SP+6]
.org 0x537F
    STXI16 [RP3+0],RP0 ; main.c:174      STXI16 [RP3+0],RP0
.org 0x5382
    LDS16 RP0,[SP+4] ; main.c:175      LDS16 RP0,[SP+4]
.org 0x5385
    STXI16 [RP3+2],RP0 ; main.c:176      STXI16 [RP3+2],RP0
.org 0x5388
    LDS16 RP0,[SP+2] ; main.c:177      LDS16 RP0,[SP+2]
.org 0x538B
    STXI16 [RP3+4],RP0 ; main.c:178      STXI16 [RP3+4],RP0
.org 0x538E
    LDI16 RP0,0x0000 ; main.c:182      LDI16 RP0,0x0000
.org 0x5392
    LDI R1,0x00 ; main.c:183      LDI R1,0
.org 0x5395
    STXI [RP3+17],R0 ; main.c:184      STXI [RP3+17],R0
.org 0x5398
    MOV16 RP0,RP3 ; main.c:190      MOV16 RP0,RP3
.org 0x539A
    LDI16 RP1,0x0017 ; main.c:191      LDI16 RP1,23
.org 0x539E
    ADD16 RP1,RP3 ; main.c:192      ADD16 RP1,RP3
.org 0x53A0
    CALL 0x6D73 ; main.c:193      CALL __os_copy4
.org 0x53A3
    MOV16 RP0,RP1 ; main.c:194      MOV16 RP0,RP1
.org 0x53A5
    PUSH16 RP0 ; main.c:195      PUSH16 RP0
.org 0x53A7
    LDI16 RP0,0x001B ; main.c:196      LDI16 RP0,27
.org 0x53AB
    ADD16 RP0,RP3 ; main.c:197      ADD16 RP0,RP3
.org 0x53AD
    LDI16 RP1,0x000A ; main.c:198      LDI16 RP1,0x000A
.org 0x53B1
    STXI16 [RP0+0],RP1 ; main.c:199      STXI16 [RP0+0],RP1
.org 0x53B4
    LDI16 RP1,0x0000 ; main.c:200      LDI16 RP1,0x0000
.org 0x53B8
    STXI16 [RP0+2],RP1 ; main.c:201      STXI16 [RP0+2],RP1
.org 0x53BB
    MOV16 RP1,RP0 ; main.c:202      MOV16 RP1,RP0
.org 0x53BD
    POP16 RP0 ; main.c:203      POP16 RP0
.org 0x53BF
    PUSH16 RP0 ; main.c:204      PUSH16 RP0
.org 0x53C1
    PUSH16 RP0 ; main.c:205      PUSH16 RP0
.org 0x53C3
    PUSH16 RP1 ; main.c:206      PUSH16 RP1
.org 0x53C5
    LDI16 RP0,0x0004 ; main.c:207      LDI16 RP0,4
.org 0x53C9
    PUSH16 RP0 ; main.c:208      PUSH16 RP0
.org 0x53CB
    LDI16 RP0,0x0000 ; main.c:209      LDI16 RP0,0
.org 0x53CF
    PUSH16 RP0 ; main.c:210      PUSH16 RP0
.org 0x53D1
    CALL 0x75F8 ; main.c:211      CALL c_5F5F61686E385F77646976
.org 0x53D4
    ADJSP +8 ; main.c:212      ADJSP +8
.org 0x53D6
    OR R0,R1 ; main.c:213      OR R0,R1
.org 0x53D8
    BEQ +3 ; main.c:214      BEQ +3
.org 0x53DA
    JMP 0x6D70 ; main.c:215      JMP __div_zero
.org 0x53DD
    POP16 RP0 ; main.c:216      POP16 RP0
.org 0x53DF
    LDI16 RP1,0x0013 ; main.c:217      LDI16 RP1,19
.org 0x53E3
    ADD16 RP1,RP3 ; main.c:218      ADD16 RP1,RP3
.org 0x53E5
    CALL 0x6D73 ; main.c:219      CALL __os_copy4
.org 0x53E8
    LDI16 RP0,0x0006 ; main.c:220      LDI16 RP0,6
.org 0x53EC
    ADD16 RP0,RP3 ; main.c:221      ADD16 RP0,RP3
.org 0x53EE
    PUSH16 RP0 ; main.c:222      PUSH16 RP0
.org 0x53F0
    LDXI R0,[RP3+17] ; main.c:223      LDXI R0,[RP3+17]
.org 0x53F3
    LDI R1,0x00 ; main.c:224      LDI R1,0
.org 0x53F6
    MOV16 RP2,RP0 ; main.c:225      MOV16 RP2,RP0
.org 0x53F8
    INC16 RP0 ; main.c:226      INC16 RP0
.org 0x53FA
    LDI R1,0x00 ; main.c:227      LDI R1,0
.org 0x53FD
    STXI [RP3+17],R0 ; main.c:228      STXI [RP3+17],R0
.org 0x5400
    MOV16 RP0,RP2 ; main.c:229      MOV16 RP0,RP2
.org 0x5402
    MOV16 RP1,RP0 ; main.c:230      MOV16 RP1,RP0
.org 0x5404
    POP16 RP0 ; main.c:231      POP16 RP0
.org 0x5406
    ADD16 RP0,RP1 ; main.c:232      ADD16 RP0,RP1
.org 0x5408
    PUSH16 RP0 ; main.c:233      PUSH16 RP0
.org 0x540A
    LDI16 RP0,0x0030 ; main.c:234      LDI16 RP0,0x0030
.org 0x540E
    PUSH16 RP0 ; main.c:235      PUSH16 RP0
.org 0x5410
    MOV16 RP0,RP3 ; main.c:236      MOV16 RP0,RP3
.org 0x5412
    LDI16 RP1,0x0017 ; main.c:237      LDI16 RP1,23
.org 0x5416
    ADD16 RP1,RP3 ; main.c:238      ADD16 RP1,RP3
.org 0x5418
    CALL 0x6D73 ; main.c:239      CALL __os_copy4
.org 0x541B
    MOV16 RP0,RP1 ; main.c:240      MOV16 RP0,RP1
.org 0x541D
    PUSH16 RP0 ; main.c:241      PUSH16 RP0
.org 0x541F
    LDI16 RP0,0x0013 ; main.c:242      LDI16 RP0,19
.org 0x5423
    ADD16 RP0,RP3 ; main.c:243      ADD16 RP0,RP3
.org 0x5425
    LDI16 RP1,0x001B ; main.c:244      LDI16 RP1,27
.org 0x5429
    ADD16 RP1,RP3 ; main.c:245      ADD16 RP1,RP3
.org 0x542B
    CALL 0x6D73 ; main.c:246      CALL __os_copy4
.org 0x542E
    MOV16 RP0,RP1 ; main.c:247      MOV16 RP0,RP1
.org 0x5430
    PUSH16 RP0 ; main.c:248      PUSH16 RP0
.org 0x5432
    LDI16 RP0,0x001F ; main.c:249      LDI16 RP0,31
.org 0x5436
    ADD16 RP0,RP3 ; main.c:250      ADD16 RP0,RP3
.org 0x5438
    LDI16 RP1,0x000A ; main.c:251      LDI16 RP1,0x000A
.org 0x543C
    STXI16 [RP0+0],RP1 ; main.c:252      STXI16 [RP0+0],RP1
.org 0x543F
    LDI16 RP1,0x0000 ; main.c:253      LDI16 RP1,0x0000
.org 0x5443
    STXI16 [RP0+2],RP1 ; main.c:254      STXI16 [RP0+2],RP1
.org 0x5446
    MOV16 RP1,RP0 ; main.c:255      MOV16 RP1,RP0
.org 0x5448
    POP16 RP0 ; main.c:256      POP16 RP0
.org 0x544A
    PUSH16 RP0 ; main.c:257      PUSH16 RP0
.org 0x544C
    PUSH16 RP0 ; main.c:258      PUSH16 RP0
.org 0x544E
    PUSH16 RP1 ; main.c:259      PUSH16 RP1
.org 0x5450
    LDI16 RP0,0x0004 ; main.c:260      LDI16 RP0,4
.org 0x5454
    PUSH16 RP0 ; main.c:261      PUSH16 RP0
.org 0x5456
    CALL 0x7350 ; main.c:262      CALL c_5F5F61686E385F776D756C
.org 0x5459
    ADJSP +6 ; main.c:263      ADJSP +6
.org 0x545B
    POP16 RP0 ; main.c:264      POP16 RP0
.org 0x545D
    MOV16 RP1,RP0 ; main.c:265      MOV16 RP1,RP0
.org 0x545F
    POP16 RP0 ; main.c:266      POP16 RP0
.org 0x5461
    PUSH16 RP3 ; main.c:267      PUSH16 RP3
.org 0x5463
    LDXI16 RP2,[RP0+0] ; main.c:268      LDXI16 RP2,[RP0+0]
.org 0x5466
    LDXI16 RP3,[RP1+0] ; main.c:269      LDXI16 RP3,[RP1+0]
.org 0x5469
    SUB16 RP2,RP3 ; main.c:270      SUB16 RP2,RP3
.org 0x546B
    STXI16 [RP0+0],RP2 ; main.c:271      STXI16 [RP0+0],RP2
.org 0x546E
    LDXI16 RP2,[RP0+2] ; main.c:272      LDXI16 RP2,[RP0+2]
.org 0x5471
    LDXI16 RP3,[RP1+2] ; main.c:273      LDXI16 RP3,[RP1+2]
.org 0x5474
    SBC16 RP2,RP3 ; main.c:274      SBC16 RP2,RP3
.org 0x5476
    STXI16 [RP0+2],RP2 ; main.c:275      STXI16 [RP0+2],RP2
.org 0x5479
    POP16 RP3 ; main.c:276      POP16 RP3
.org 0x547B
    LDX16 RP0,[RP0] ; main.c:277      LDX16 RP0,[RP0]
.org 0x547D
    LDI R1,0x00 ; main.c:278      LDI R1,0
.org 0x5480
    MOV16 RP1,RP0 ; main.c:279      MOV16 RP1,RP0
.org 0x5482
    POP16 RP0 ; main.c:280      POP16 RP0
.org 0x5484
    ADD16 RP0,RP1 ; main.c:281      ADD16 RP0,RP1
.org 0x5486
    LDI R1,0x00 ; main.c:282      LDI R1,0
.org 0x5489
    POP16 RP1 ; main.c:283      POP16 RP1
.org 0x548B
    STX [RP1],R0 ; main.c:284      STX [RP1],R0
.org 0x548D
    LDI16 RP0,0x0013 ; main.c:285      LDI16 RP0,19
.org 0x5491
    ADD16 RP0,RP3 ; main.c:286      ADD16 RP0,RP3
.org 0x5493
    LDI16 RP1,0x0017 ; main.c:287      LDI16 RP1,23
.org 0x5497
    ADD16 RP1,RP3 ; main.c:288      ADD16 RP1,RP3
.org 0x5499
    CALL 0x6D73 ; main.c:289      CALL __os_copy4
.org 0x549C
    MOV16 RP0,RP1 ; main.c:290      MOV16 RP0,RP1
.org 0x549E
    MOV16 RP1,RP3 ; main.c:291      MOV16 RP1,RP3
.org 0x54A0
    CALL 0x6D73 ; main.c:292      CALL __os_copy4
.org 0x54A3
    MOV16 RP0,RP3 ; main.c:295      MOV16 RP0,RP3
.org 0x54A5
    LDI16 RP1,0x0017 ; main.c:296      LDI16 RP1,23
.org 0x54A9
    ADD16 RP1,RP3 ; main.c:297      ADD16 RP1,RP3
.org 0x54AB
    CALL 0x6D73 ; main.c:298      CALL __os_copy4
.org 0x54AE
    MOV16 RP0,RP1 ; main.c:299      MOV16 RP0,RP1
.org 0x54B0
    LDI R4,0x00 ; main.c:300      LDI R4,0
.org 0x54B3
    LDXI16 RP1,[RP0+0] ; main.c:301      LDXI16 RP1,[RP0+0]
.org 0x54B6
    OR R4,R2 ; main.c:302      OR R4,R2
.org 0x54B8
    OR R4,R3 ; main.c:303      OR R4,R3
.org 0x54BA
    LDXI16 RP1,[RP0+2] ; main.c:304      LDXI16 RP1,[RP0+2]
.org 0x54BD
    OR R4,R2 ; main.c:305      OR R4,R2
.org 0x54BF
    OR R4,R3 ; main.c:306      OR R4,R3
.org 0x54C1
    TEST R4,R4 ; main.c:307      TEST R4,R4
.org 0x54C3
    LDI16 RP0,0x0000 ; main.c:308      LDI16 RP0,0
.org 0x54C7
    BEQ +2 ; main.c:309      BEQ +2
.org 0x54C9
    INC16 RP0 ; main.c:310      INC16 RP0
.org 0x54CB
    OR R0,R1 ; main.c:311      OR R0,R1
.org 0x54CD
    BEQ +3 ; main.c:312      BEQ +3
.org 0x54CF
    JMP 0x5398 ; main.c:313      JMP L_13
.org 0x54D2
    LDI16 RP0,0x0000 ; main.c:317      LDI16 RP0,0x0000
.org 0x54D6
    LDI R1,0x00 ; main.c:318      LDI R1,0
.org 0x54D9
    STXI [RP3+18],R0 ; main.c:319      STXI [RP3+18],R0
.org 0x54DC
    LDXI R0,[RP3+18] ; main.c:321      LDXI R0,[RP3+18]
.org 0x54DF
    LDI R1,0x00 ; main.c:322      LDI R1,0
.org 0x54E2
    LDXI R2,[RP3+17] ; main.c:323      LDXI R2,[RP3+17]
.org 0x54E5
    LDI R3,0x00 ; main.c:324      LDI R3,0
.org 0x54E8
    CMP16 RP0,RP1 ; main.c:325      CMP16 RP0,RP1
.org 0x54EA
    BGE +71 ; main.c:326      BGE L_20
.org 0x54EC
    LDXI16 RP0,[RP3+4] ; main.c:328      LDXI16 RP0,[RP3+4]
.org 0x54EF
    LDXI R2,[RP3+18] ; main.c:329      LDXI R2,[RP3+18]
.org 0x54F2
    LDI R3,0x00 ; main.c:330      LDI R3,0
.org 0x54F5
    ADD16 RP0,RP1 ; main.c:331      ADD16 RP0,RP1
.org 0x54F7
    PUSH16 RP0 ; main.c:332      PUSH16 RP0
.org 0x54F9
    LDI16 RP0,0x0006 ; main.c:333      LDI16 RP0,6
.org 0x54FD
    ADD16 RP0,RP3 ; main.c:334      ADD16 RP0,RP3
.org 0x54FF
    PUSH16 RP0 ; main.c:335      PUSH16 RP0
.org 0x5501
    LDXI R0,[RP3+17] ; main.c:336      LDXI R0,[RP3+17]
.org 0x5504
    LDI R1,0x00 ; main.c:337      LDI R1,0
.org 0x5507
    LDXI R2,[RP3+18] ; main.c:338      LDXI R2,[RP3+18]
.org 0x550A
    LDI R3,0x00 ; main.c:339      LDI R3,0
.org 0x550D
    SUB16 RP0,RP1 ; main.c:340      SUB16 RP0,RP1
.org 0x550F
    DEC16 RP0 ; main.c:341      DEC16 RP0
.org 0x5511
    MOV16 RP1,RP0 ; main.c:342      MOV16 RP1,RP0
.org 0x5513
    POP16 RP0 ; main.c:343      POP16 RP0
.org 0x5515
    ADD16 RP0,RP1 ; main.c:344      ADD16 RP0,RP1
.org 0x5517
    LDX R0,[RP0] ; main.c:345      LDX R0,[RP0]
.org 0x5519
    LDI R1,0x00 ; main.c:346      LDI R1,0
.org 0x551C
    LDI R1,0x00 ; main.c:347      LDI R1,0
.org 0x551F
    POP16 RP1 ; main.c:348      POP16 RP1
.org 0x5521
    STX [RP1],R0 ; main.c:349      STX [RP1],R0
.org 0x5523
    LDXI R0,[RP3+18] ; main.c:351      LDXI R0,[RP3+18]
.org 0x5526
    LDI R1,0x00 ; main.c:352      LDI R1,0
.org 0x5529
    INC16 RP0 ; main.c:353      INC16 RP0
.org 0x552B
    LDI R1,0x00 ; main.c:354      LDI R1,0
.org 0x552E
    STXI [RP3+18],R0 ; main.c:355      STXI [RP3+18],R0
.org 0x5531
    JR -87 ; main.c:356      JR L_18
.org 0x5533
    LDXI16 RP0,[RP3+4] ; main.c:359      LDXI16 RP0,[RP3+4]
.org 0x5536
    LDXI R2,[RP3+17] ; main.c:360      LDXI R2,[RP3+17]
.org 0x5539
    LDI R3,0x00 ; main.c:361      LDI R3,0
.org 0x553C
    ADD16 RP0,RP1 ; main.c:362      ADD16 RP0,RP1
.org 0x553E
    PUSH16 RP0 ; main.c:363      PUSH16 RP0
.org 0x5540
    LDI16 RP0,0x0000 ; main.c:364      LDI16 RP0,0x0000
.org 0x5544
    LDI R1,0x00 ; main.c:365      LDI R1,0
.org 0x5547
    POP16 RP1 ; main.c:366      POP16 RP1
.org 0x5549
    STX [RP1],R0 ; main.c:367      STX [RP1],R0
.org 0x554B
    LDI16 RP0,0x0000 ; main.c:369      LDI16 RP0,0
.org 0x554F
    LDI16 RP1,0x0023 ; main.c:371      LDI16 RP1,35
.org 0x5553
    ADD16 RP3,RP1 ; main.c:372      ADD16 RP3,RP1
.org 0x5555
    RET ; main.c:373      RET
.org 0x5556
    LDI16 RP1,0x0008 ; main.c:377      LDI16 RP1,8
.org 0x555A
    SUB16 RP3,RP1 ; main.c:378      SUB16 RP3,RP1
.org 0x555C
    LDI16 RP1,0xA000 ; main.c:379      LDI16 RP1,0xA000
.org 0x5560
    CMP16 RP3,RP1 ; main.c:380      CMP16 RP3,RP1
.org 0x5562
    BHS +3 ; main.c:381      BHS +3
.org 0x5564
    JMP 0x6CFA ; main.c:382      JMP __frame_fault
.org 0x5567
    LDI16 RP0,0x0001 ; main.c:387      LDI16 RP0,0x0001
.org 0x556B
    OR R0,R1 ; main.c:388      OR R0,R1
.org 0x556D
    BNE +3 ; main.c:389      BNE +3
.org 0x556F
    JMP 0x56D1 ; main.c:390      JMP L_28
.org 0x5572
    CALL 0x0F9A ; main.c:392      CALL c_61686E385F6B6579
.org 0x5575
    STXI16 [RP3+0],RP0 ; main.c:393      STXI16 [RP3+0],RP0
.org 0x5578
    LDXI16 RP0,[RP3+0] ; main.c:394      LDXI16 RP0,[RP3+0]
.org 0x557B
    LDI16 RP1,0xFFFF ; main.c:395      LDI16 RP1,0xFFFF
.org 0x557F
    CMP16 RP0,RP1 ; main.c:396      CMP16 RP0,RP1
.org 0x5581
    BNE +6 ; main.c:397      BNE L_30
.org 0x5583
    LDXI16 RP0,[RP3+0] ; main.c:399      LDXI16 RP0,[RP3+0]
.org 0x5586
    JMP 0x56D5 ; main.c:400      JMP L_21
.org 0x5589
    LDXI16 RP0,[RP3+0] ; main.c:403      LDXI16 RP0,[RP3+0]
.org 0x558C
    LDI16 RP1,0x00E0 ; main.c:404      LDI16 RP1,0x00E0
.org 0x5590
    CMP16 RP0,RP1 ; main.c:405      CMP16 RP0,RP1
.org 0x5592
    BNE +14 ; main.c:406      BNE L_32
.org 0x5594
    LDI16 RP0,0x0001 ; main.c:408      LDI16 RP0,0x0001
.org 0x5598
    LDI R1,0x00 ; main.c:409      LDI R1,0
.org 0x559B
    ST [0x8AE5],R0 ; main.c:410      ST [g_prefix_690+0],R0
.org 0x559F
    JMP 0x56CE ; main.c:411      JMP L_27
.org 0x55A2
    LDXI16 RP0,[RP3+0] ; main.c:414      LDXI16 RP0,[RP3+0]
.org 0x55A5
    LDI16 RP1,0x00F0 ; main.c:415      LDI16 RP1,0x00F0
.org 0x55A9
    CMP16 RP0,RP1 ; main.c:416      CMP16 RP0,RP1
.org 0x55AB
    BNE +14 ; main.c:417      BNE L_35
.org 0x55AD
    LDI16 RP0,0x0001 ; main.c:419      LDI16 RP0,0x0001
.org 0x55B1
    LDI R1,0x00 ; main.c:420      LDI R1,0
.org 0x55B4
    ST [0x8AE6],R0 ; main.c:421      ST [g_release_691+0],R0
.org 0x55B8
    JMP 0x56CE ; main.c:422      JMP L_27
.org 0x55BB
    LD R0,[0x8AE5] ; main.c:426      LD R0,[g_prefix_690]
.org 0x55BF
    LDI R1,0x00 ; main.c:427      LDI R1,0
.org 0x55C2
    OR R0,R1 ; main.c:428      OR R0,R1
.org 0x55C4
    LDI16 RP0,0x0000 ; main.c:429      LDI16 RP0,0
.org 0x55C8
    BNE +2 ; main.c:430      BNE +2
.org 0x55CA
    INC16 RP0 ; main.c:431      INC16 RP0
.org 0x55CC
    OR R0,R1 ; main.c:432      OR R0,R1
.org 0x55CE
    BEQ +58 ; main.c:433      BEQ L_40
.org 0x55D0
    LDXI16 RP0,[RP3+0] ; main.c:435      LDXI16 RP0,[RP3+0]
.org 0x55D3
    LDI16 RP1,0x0012 ; main.c:436      LDI16 RP1,0x0012
.org 0x55D7
    CMP16 RP0,RP1 ; main.c:437      CMP16 RP0,RP1
.org 0x55D9
    BEQ +31 ; main.c:438      BEQ L_42
.org 0x55DB
    LDXI16 RP0,[RP3+0] ; main.c:440      LDXI16 RP0,[RP3+0]
.org 0x55DE
    LDI16 RP1,0x0059 ; main.c:441      LDI16 RP1,0x0059
.org 0x55E2
    CMP16 RP0,RP1 ; main.c:442      CMP16 RP0,RP1
.org 0x55E4
    LDI16 RP0,0x0001 ; main.c:443      LDI16 RP0,1
.org 0x55E8
    BEQ +4 ; main.c:444      BEQ +4
.org 0x55EA
    LDI16 RP0,0x0000 ; main.c:445      LDI16 RP0,0
.org 0x55EE
    OR R0,R1 ; main.c:446      OR R0,R1
.org 0x55F0
    LDI16 RP0,0x0000 ; main.c:447      LDI16 RP0,0
.org 0x55F4
    BEQ +2 ; main.c:448      BEQ +2
.org 0x55F6
    INC16 RP0 ; main.c:449      INC16 RP0
.org 0x55F8
    JR +4 ; main.c:450      JR L_43
.org 0x55FA
    LDI16 RP0,0x0001 ; main.c:452      LDI16 RP0,1
.org 0x55FE
    OR R0,R1 ; main.c:454      OR R0,R1
.org 0x5600
    LDI16 RP0,0x0000 ; main.c:455      LDI16 RP0,0
.org 0x5604
    BEQ +2 ; main.c:456      BEQ +2
.org 0x5606
    INC16 RP0 ; main.c:457      INC16 RP0
.org 0x5608
    JR +4 ; main.c:458      JR L_41
.org 0x560A
    LDI16 RP0,0x0000 ; main.c:460      LDI16 RP0,0
.org 0x560E
    OR R0,R1 ; main.c:462      OR R0,R1
.org 0x5610
    BEQ +38 ; main.c:463      BEQ L_38
.org 0x5612
    LD R0,[0x8AE6] ; main.c:465      LD R0,[g_release_691]
.org 0x5616
    LDI R1,0x00 ; main.c:466      LDI R1,0
.org 0x5619
    OR R0,R1 ; main.c:467      OR R0,R1
.org 0x561B
    LDI16 RP0,0x0000 ; main.c:468      LDI16 RP0,0
.org 0x561F
    BNE +2 ; main.c:469      BNE +2
.org 0x5621
    INC16 RP0 ; main.c:470      INC16 RP0
.org 0x5623
    LDI R1,0x00 ; main.c:471      LDI R1,0
.org 0x5626
    ST [0x8AE8],R0 ; main.c:472      ST [c_73686966745F646F776E+0],R0
.org 0x562A
    LDI16 RP0,0x0000 ; main.c:473      LDI16 RP0,0x0000
.org 0x562E
    LDI R1,0x00 ; main.c:474      LDI R1,0
.org 0x5631
    ST [0x8AE6],R0 ; main.c:475      ST [g_release_691+0],R0
.org 0x5635
    JMP 0x56CE ; main.c:476      JMP L_27
.org 0x5638
    LDXI16 RP0,[RP3+0] ; main.c:480      LDXI16 RP0,[RP3+0]
.org 0x563B
    LDI16 RP1,0x0014 ; main.c:481      LDI16 RP1,0x0014
.org 0x563F
    CMP16 RP0,RP1 ; main.c:482      CMP16 RP0,RP1
.org 0x5641
    BNE +48 ; main.c:483      BNE L_45
.org 0x5643
    LD R0,[0x8AE6] ; main.c:485      LD R0,[g_release_691]
.org 0x5647
    LDI R1,0x00 ; main.c:486      LDI R1,0
.org 0x564A
    OR R0,R1 ; main.c:487      OR R0,R1
.org 0x564C
    LDI16 RP0,0x0000 ; main.c:488      LDI16 RP0,0
.org 0x5650
    BNE +2 ; main.c:489      BNE +2
.org 0x5652
    INC16 RP0 ; main.c:490      INC16 RP0
.org 0x5654
    LDI R1,0x00 ; main.c:491      LDI R1,0
.org 0x5657
    ST [0x8AE7],R0 ; main.c:492      ST [g_control_692+0],R0
.org 0x565B
    LDI16 RP0,0x0000 ; main.c:493      LDI16 RP0,0x0000
.org 0x565F
    LDI R1,0x00 ; main.c:494      LDI R1,0
.org 0x5662
    ST [0x8AE5],R0 ; main.c:495      ST [g_prefix_690+0],R0
.org 0x5666
    LDI16 RP0,0x0000 ; main.c:496      LDI16 RP0,0x0000
.org 0x566A
    LDI R1,0x00 ; main.c:497      LDI R1,0
.org 0x566D
    ST [0x8AE6],R0 ; main.c:498      ST [g_release_691+0],R0
.org 0x5671
    JR +91 ; main.c:499      JR L_27
.org 0x5673
    LD R0,[0x8AE6] ; main.c:503      LD R0,[g_release_691]
.org 0x5677
    LDI R1,0x00 ; main.c:504      LDI R1,0
.org 0x567A
    OR R0,R1 ; main.c:505      OR R0,R1
.org 0x567C
    BEQ +24 ; main.c:506      BEQ L_48
.org 0x567E
    LDI16 RP0,0x0000 ; main.c:508      LDI16 RP0,0x0000
.org 0x5682
    LDI R1,0x00 ; main.c:509      LDI R1,0
.org 0x5685
    ST [0x8AE5],R0 ; main.c:510      ST [g_prefix_690+0],R0
.org 0x5689
    LDI16 RP0,0x0000 ; main.c:511      LDI16 RP0,0x0000
.org 0x568D
    LDI R1,0x00 ; main.c:512      LDI R1,0
.org 0x5690
    ST [0x8AE6],R0 ; main.c:513      ST [g_release_691+0],R0
.org 0x5694
    JR +56 ; main.c:514      JR L_27
.org 0x5696
    LD R0,[0x8AE5] ; main.c:518      LD R0,[g_prefix_690]
.org 0x569A
    LDI R1,0x00 ; main.c:519      LDI R1,0
.org 0x569D
    OR R0,R1 ; main.c:520      OR R0,R1
.org 0x569F
    BEQ +9 ; main.c:521      BEQ L_51
.org 0x56A1
    LDXI16 RP0,[RP3+0] ; main.c:523      LDXI16 RP0,[RP3+0]
.org 0x56A4
    ORI R1,0x01 ; main.c:524      ORI R1,1
.org 0x56A7
    STXI16 [RP3+0],RP0 ; main.c:525      STXI16 [RP3+0],RP0
.org 0x56AA
    LD R0,[0x8AE7] ; main.c:527      LD R0,[g_control_692]
.org 0x56AE
    LDI R1,0x00 ; main.c:528      LDI R1,0
.org 0x56B1
    OR R0,R1 ; main.c:529      OR R0,R1
.org 0x56B3
    BEQ +9 ; main.c:530      BEQ L_53
.org 0x56B5
    LDXI16 RP0,[RP3+0] ; main.c:532      LDXI16 RP0,[RP3+0]
.org 0x56B8
    ORI R1,0x02 ; main.c:533      ORI R1,2
.org 0x56BB
    STXI16 [RP3+0],RP0 ; main.c:534      STXI16 [RP3+0],RP0
.org 0x56BE
    LDI16 RP0,0x0000 ; main.c:536      LDI16 RP0,0x0000
.org 0x56C2
    LDI R1,0x00 ; main.c:537      LDI R1,0
.org 0x56C5
    ST [0x8AE5],R0 ; main.c:538      ST [g_prefix_690+0],R0
.org 0x56C9
    LDXI16 RP0,[RP3+0] ; main.c:539      LDXI16 RP0,[RP3+0]
.org 0x56CC
    JR +7 ; main.c:540      JR L_21
.org 0x56CE
    JMP 0x5567 ; main.c:544      JMP L_26
.org 0x56D1
    LDI16 RP0,0x0000 ; main.c:548      LDI16 RP0,0
.org 0x56D5
    LDI16 RP1,0x0008 ; main.c:550      LDI16 RP1,8
.org 0x56D9
    ADD16 RP3,RP1 ; main.c:551      ADD16 RP3,RP1
.org 0x56DB
    RET ; main.c:552      RET
.org 0x56DC
    LDI16 RP1,0x0008 ; main.c:556      LDI16 RP1,8
.org 0x56E0
    SUB16 RP3,RP1 ; main.c:557      SUB16 RP3,RP1
.org 0x56E2
    LDI16 RP1,0xA000 ; main.c:558      LDI16 RP1,0xA000
.org 0x56E6
    CMP16 RP3,RP1 ; main.c:559      CMP16 RP3,RP1
.org 0x56E8
    BHS +3 ; main.c:560      BHS +3
.org 0x56EA
    JMP 0x6CFA ; main.c:561      JMP __frame_fault
.org 0x56ED
    CALL 0x5556 ; main.c:566      CALL c_6B65795F706F6C6C
.org 0x56F0
    STXI16 [RP3+0],RP0 ; main.c:567      STXI16 [RP3+0],RP0
.org 0x56F3
    LDXI16 RP0,[RP3+0] ; main.c:570      LDXI16 RP0,[RP3+0]
.org 0x56F6
    LDI16 RP1,0xFFFF ; main.c:571      LDI16 RP1,0xFFFF
.org 0x56FA
    CMP16 RP0,RP1 ; main.c:572      CMP16 RP0,RP1
.org 0x56FC
    BEQ -17 ; main.c:573      BEQ L_60
.org 0x56FE
    LDXI16 RP0,[RP3+0] ; main.c:577      LDXI16 RP0,[RP3+0]
.org 0x5701
    JR +4 ; main.c:578      JR L_55
.org 0x5703
    LDI16 RP0,0x0000 ; main.c:580      LDI16 RP0,0
.org 0x5707
    LDI16 RP1,0x0008 ; main.c:582      LDI16 RP1,8
.org 0x570B
    ADD16 RP3,RP1 ; main.c:583      ADD16 RP3,RP1
.org 0x570D
    RET ; main.c:584      RET
.org 0x570E
    LDI16 RP1,0x0046 ; main.c:588      LDI16 RP1,70
.org 0x5712
    SUB16 RP3,RP1 ; main.c:589      SUB16 RP3,RP1
.org 0x5714
    LDI16 RP1,0xA000 ; main.c:590      LDI16 RP1,0xA000
.org 0x5718
    CMP16 RP3,RP1 ; main.c:591      CMP16 RP3,RP1
.org 0x571A
    BHS +3 ; main.c:592      BHS +3
.org 0x571C
    JMP 0x6CFA ; main.c:593      JMP __frame_fault
.org 0x571F
    LDS16 RP0,[SP+8] ; main.c:594      LDS16 RP0,[SP+8]
.org 0x5722
    STXI16 [RP3+0],RP0 ; main.c:595      STXI16 [RP3+0],RP0
.org 0x5725
    LDS16 RP0,[SP+6] ; main.c:596      LDS16 RP0,[SP+6]
.org 0x5728
    STXI16 [RP3+2],RP0 ; main.c:597      STXI16 [RP3+2],RP0
.org 0x572B
    LDS16 RP0,[SP+4] ; main.c:598      LDS16 RP0,[SP+4]
.org 0x572E
    STXI16 [RP3+4],RP0 ; main.c:599      STXI16 [RP3+4],RP0
.org 0x5731
    LDS16 RP0,[SP+2] ; main.c:600      LDS16 RP0,[SP+2]
.org 0x5734
    STXI16 [RP3+6],RP0 ; main.c:601      STXI16 [RP3+6],RP0
.org 0x5737
    LDI16 RP0,0x0004 ; main.c:608      LDI16 RP0,4
.org 0x573B
    ADD16 RP0,RP3 ; main.c:609      ADD16 RP0,RP3
.org 0x573D
    LDI16 RP1,0x002E ; main.c:610      LDI16 RP1,46
.org 0x5741
    ADD16 RP1,RP3 ; main.c:611      ADD16 RP1,RP3
.org 0x5743
    CALL 0x6D73 ; main.c:612      CALL __os_copy4
.org 0x5746
    MOV16 RP0,RP1 ; main.c:613      MOV16 RP0,RP1
.org 0x5748
    PUSH16 RP0 ; main.c:614      PUSH16 RP0
.org 0x574A
    LDI16 RP0,0x0032 ; main.c:615      LDI16 RP0,50
.org 0x574E
    ADD16 RP0,RP3 ; main.c:616      ADD16 RP0,RP3
.org 0x5750
    LDI16 RP1,0x000A ; main.c:617      LDI16 RP1,0x000A
.org 0x5754
    STXI16 [RP0+0],RP1 ; main.c:618      STXI16 [RP0+0],RP1
.org 0x5757
    LDI16 RP1,0x0000 ; main.c:619      LDI16 RP1,0x0000
.org 0x575B
    STXI16 [RP0+2],RP1 ; main.c:620      STXI16 [RP0+2],RP1
.org 0x575E
    MOV16 RP1,RP0 ; main.c:621      MOV16 RP1,RP0
.org 0x5760
    POP16 RP0 ; main.c:622      POP16 RP0
.org 0x5762
    PUSH16 RP0 ; main.c:623      PUSH16 RP0
.org 0x5764
    PUSH16 RP0 ; main.c:624      PUSH16 RP0
.org 0x5766
    PUSH16 RP1 ; main.c:625      PUSH16 RP1
.org 0x5768
    LDI16 RP0,0x0004 ; main.c:626      LDI16 RP0,4
.org 0x576C
    PUSH16 RP0 ; main.c:627      PUSH16 RP0
.org 0x576E
    LDI16 RP0,0x0000 ; main.c:628      LDI16 RP0,0
.org 0x5772
    PUSH16 RP0 ; main.c:629      PUSH16 RP0
.org 0x5774
    CALL 0x75F8 ; main.c:630      CALL c_5F5F61686E385F77646976
.org 0x5777
    ADJSP +8 ; main.c:631      ADJSP +8
.org 0x5779
    OR R0,R1 ; main.c:632      OR R0,R1
.org 0x577B
    BEQ +3 ; main.c:633      BEQ +3
.org 0x577D
    JMP 0x6D70 ; main.c:634      JMP __div_zero
.org 0x5780
    POP16 RP0 ; main.c:635      POP16 RP0
.org 0x5782
    LDI16 RP1,0x002A ; main.c:636      LDI16 RP1,42
.org 0x5786
    ADD16 RP1,RP3 ; main.c:637      ADD16 RP1,RP3
.org 0x5788
    CALL 0x6D73 ; main.c:638      CALL __os_copy4
.org 0x578B
    MOV16 RP0,RP3 ; main.c:640      MOV16 RP0,RP3
.org 0x578D
    LDI16 RP1,0x002E ; main.c:641      LDI16 RP1,46
.org 0x5791
    ADD16 RP1,RP3 ; main.c:642      ADD16 RP1,RP3
.org 0x5793
    CALL 0x6D73 ; main.c:643      CALL __os_copy4
.org 0x5796
    MOV16 RP0,RP1 ; main.c:644      MOV16 RP0,RP1
.org 0x5798
    LDXI16 RP1,[RP0+0] ; main.c:645      LDXI16 RP1,[RP0+0]
.org 0x579B
    PUSH16 RP1 ; main.c:646      PUSH16 RP1
.org 0x579D
    LDXI16 RP1,[RP0+2] ; main.c:647      LDXI16 RP1,[RP0+2]
.org 0x57A0
    PUSH16 RP1 ; main.c:648      PUSH16 RP1
.org 0x57A2
    LDI16 RP0,0x0008 ; main.c:649      LDI16 RP0,8
.org 0x57A6
    ADD16 RP0,RP3 ; main.c:650      ADD16 RP0,RP3
.org 0x57A8
    PUSH16 RP0 ; main.c:651      PUSH16 RP0
.org 0x57AA
    CALL 0x536B ; main.c:652      CALL c_646563696D616C
.org 0x57AD
    ADJSP +6 ; main.c:653      ADJSP +6
.org 0x57AF
    LDI16 RP0,0x0004 ; main.c:654      LDI16 RP0,4
.org 0x57B3
    ADD16 RP0,RP3 ; main.c:655      ADD16 RP0,RP3
.org 0x57B5
    LDI16 RP1,0x002E ; main.c:656      LDI16 RP1,46
.org 0x57B9
    ADD16 RP1,RP3 ; main.c:657      ADD16 RP1,RP3
.org 0x57BB
    CALL 0x6D73 ; main.c:658      CALL __os_copy4
.org 0x57BE
    MOV16 RP0,RP1 ; main.c:659      MOV16 RP0,RP1
.org 0x57C0
    LDXI16 RP1,[RP0+0] ; main.c:660      LDXI16 RP1,[RP0+0]
.org 0x57C3
    PUSH16 RP1 ; main.c:661      PUSH16 RP1
.org 0x57C5
    LDXI16 RP1,[RP0+2] ; main.c:662      LDXI16 RP1,[RP0+2]
.org 0x57C8
    PUSH16 RP1 ; main.c:663      PUSH16 RP1
.org 0x57CA
    LDI16 RP0,0x0013 ; main.c:664      LDI16 RP0,19
.org 0x57CE
    ADD16 RP0,RP3 ; main.c:665      ADD16 RP0,RP3
.org 0x57D0
    PUSH16 RP0 ; main.c:666      PUSH16 RP0
.org 0x57D2
    CALL 0x536B ; main.c:667      CALL c_646563696D616C
.org 0x57D5
    ADJSP +6 ; main.c:668      ADJSP +6
.org 0x57D7
    LDI16 RP0,0x0000 ; main.c:670      LDI16 RP0,0x0000
.org 0x57DB
    LDI R1,0x00 ; main.c:671      LDI R1,0
.org 0x57DE
    STXI [RP3+41],R0 ; main.c:672      STXI [RP3+41],R0
.org 0x57E1
    LDXI R0,[RP3+41] ; main.c:674      LDXI R0,[RP3+41]
.org 0x57E4
    LDI R1,0x00 ; main.c:675      LDI R1,0
.org 0x57E7
    LDI16 RP1,0x000A ; main.c:676      LDI16 RP1,0x000A
.org 0x57EB
    CMP16 RP0,RP1 ; main.c:677      CMP16 RP0,RP1
.org 0x57ED
    BLT +3 ; main.c:678      BLT +3
.org 0x57EF
    JMP 0x5960 ; main.c:679      JMP L_75
.org 0x57F2
    LDI16 RP0,0x001E ; main.c:680      LDI16 RP0,30
.org 0x57F6
    ADD16 RP0,RP3 ; main.c:681      ADD16 RP0,RP3
.org 0x57F8
    LDXI R2,[RP3+41] ; main.c:682      LDXI R2,[RP3+41]
.org 0x57FB
    LDI R3,0x00 ; main.c:683      LDI R3,0
.org 0x57FE
    ADD16 RP0,RP1 ; main.c:684      ADD16 RP0,RP1
.org 0x5800
    PUSH16 RP0 ; main.c:685      PUSH16 RP0
.org 0x5802
    MOV16 RP0,RP3 ; main.c:686      MOV16 RP0,RP3
.org 0x5804
    LDI16 RP1,0x002E ; main.c:687      LDI16 RP1,46
.org 0x5808
    ADD16 RP1,RP3 ; main.c:688      ADD16 RP1,RP3
.org 0x580A
    CALL 0x6D73 ; main.c:689      CALL __os_copy4
.org 0x580D
    MOV16 RP0,RP1 ; main.c:690      MOV16 RP0,RP1
.org 0x580F
    PUSH16 RP0 ; main.c:691      PUSH16 RP0
.org 0x5811
    LDI16 RP0,0x0004 ; main.c:692      LDI16 RP0,4
.org 0x5815
    ADD16 RP0,RP3 ; main.c:693      ADD16 RP0,RP3
.org 0x5817
    LDI16 RP1,0x0032 ; main.c:694      LDI16 RP1,50
.org 0x581B
    ADD16 RP1,RP3 ; main.c:695      ADD16 RP1,RP3
.org 0x581D
    CALL 0x6D73 ; main.c:696      CALL __os_copy4
.org 0x5820
    MOV16 RP0,RP1 ; main.c:697      MOV16 RP0,RP1
.org 0x5822
    MOV16 RP1,RP0 ; main.c:698      MOV16 RP1,RP0
.org 0x5824
    POP16 RP0 ; main.c:699      POP16 RP0
.org 0x5826
    PUSH16 RP3 ; main.c:700      PUSH16 RP3
.org 0x5828
    LDXI16 RP2,[RP0+2] ; main.c:701      LDXI16 RP2,[RP0+2]
.org 0x582B
    LDXI16 RP3,[RP1+2] ; main.c:702      LDXI16 RP3,[RP1+2]
.org 0x582E
    CMP16 RP2,RP3 ; main.c:703      CMP16 RP2,RP3
.org 0x5830
    BLO +16 ; main.c:704      BLO L_80
.org 0x5832
    BNE +20 ; main.c:705      BNE L_81
.org 0x5834
    LDXI16 RP2,[RP0+0] ; main.c:706      LDXI16 RP2,[RP0+0]
.org 0x5837
    LDXI16 RP3,[RP1+0] ; main.c:707      LDXI16 RP3,[RP1+0]
.org 0x583A
    CMP16 RP2,RP3 ; main.c:708      CMP16 RP2,RP3
.org 0x583C
    BLO +4 ; main.c:709      BLO L_80
.org 0x583E
    BNE +8 ; main.c:710      BNE L_81
.org 0x5840
    JR +12 ; main.c:711      JR L_82
.org 0x5842
    LDI16 RP0,0x0000 ; main.c:713      LDI16 RP0,0
.org 0x5846
    JR +10 ; main.c:714      JR L_83
.org 0x5848
    LDI16 RP0,0x0000 ; main.c:716      LDI16 RP0,0
.org 0x584C
    JR +4 ; main.c:717      JR L_83
.org 0x584E
    LDI16 RP0,0x0001 ; main.c:719      LDI16 RP0,1
.org 0x5852
    POP16 RP3 ; main.c:721      POP16 RP3
.org 0x5854
    OR R0,R1 ; main.c:722      OR R0,R1
.org 0x5856
    BEQ +3 ; main.c:723      BEQ +3
.org 0x5858
    JMP 0x5936 ; main.c:724      JMP L_78
.org 0x585B
    LDI16 RP0,0x002A ; main.c:725      LDI16 RP0,42
.org 0x585F
    ADD16 RP0,RP3 ; main.c:726      ADD16 RP0,RP3
.org 0x5861
    LDI16 RP1,0x0036 ; main.c:727      LDI16 RP1,54
.org 0x5865
    ADD16 RP1,RP3 ; main.c:728      ADD16 RP1,RP3
.org 0x5867
    CALL 0x6D73 ; main.c:729      CALL __os_copy4
.org 0x586A
    MOV16 RP0,RP1 ; main.c:730      MOV16 RP0,RP1
.org 0x586C
    LDI R4,0x00 ; main.c:731      LDI R4,0
.org 0x586F
    LDXI16 RP1,[RP0+0] ; main.c:732      LDXI16 RP1,[RP0+0]
.org 0x5872
    OR R4,R2 ; main.c:733      OR R4,R2
.org 0x5874
    OR R4,R3 ; main.c:734      OR R4,R3
.org 0x5876
    LDXI16 RP1,[RP0+2] ; main.c:735      LDXI16 RP1,[RP0+2]
.org 0x5879
    OR R4,R2 ; main.c:736      OR R4,R2
.org 0x587B
    OR R4,R3 ; main.c:737      OR R4,R3
.org 0x587D
    TEST R4,R4 ; main.c:738      TEST R4,R4
.org 0x587F
    LDI16 RP0,0x0000 ; main.c:739      LDI16 RP0,0
.org 0x5883
    BEQ +2 ; main.c:740      BEQ +2
.org 0x5885
    INC16 RP0 ; main.c:741      INC16 RP0
.org 0x5887
    OR R0,R1 ; main.c:742      OR R0,R1
.org 0x5889
    BNE +3 ; main.c:743      BNE +3
.org 0x588B
    JMP 0x5926 ; main.c:744      JMP L_84
.org 0x588E
    MOV16 RP0,RP3 ; main.c:745      MOV16 RP0,RP3
.org 0x5890
    LDI16 RP1,0x003A ; main.c:746      LDI16 RP1,58
.org 0x5894
    ADD16 RP1,RP3 ; main.c:747      ADD16 RP1,RP3
.org 0x5896
    CALL 0x6D73 ; main.c:748      CALL __os_copy4
.org 0x5899
    MOV16 RP0,RP1 ; main.c:749      MOV16 RP0,RP1
.org 0x589B
    PUSH16 RP0 ; main.c:750      PUSH16 RP0
.org 0x589D
    LDI16 RP0,0x002A ; main.c:751      LDI16 RP0,42
.org 0x58A1
    ADD16 RP0,RP3 ; main.c:752      ADD16 RP0,RP3
.org 0x58A3
    LDI16 RP1,0x003E ; main.c:753      LDI16 RP1,62
.org 0x58A7
    ADD16 RP1,RP3 ; main.c:754      ADD16 RP1,RP3
.org 0x58A9
    CALL 0x6D73 ; main.c:755      CALL __os_copy4
.org 0x58AC
    MOV16 RP0,RP1 ; main.c:756      MOV16 RP0,RP1
.org 0x58AE
    PUSH16 RP0 ; main.c:757      PUSH16 RP0
.org 0x58B0
    LDXI R0,[RP3+41] ; main.c:758      LDXI R0,[RP3+41]
.org 0x58B3
    LDI R1,0x00 ; main.c:759      LDI R1,0
.org 0x58B6
    INC16 RP0 ; main.c:760      INC16 RP0
.org 0x58B8
    MOV16 RP2,RP0 ; main.c:761      MOV16 RP2,RP0
.org 0x58BA
    LDI16 RP0,0x0042 ; main.c:762      LDI16 RP0,66
.org 0x58BE
    ADD16 RP0,RP3 ; main.c:763      ADD16 RP0,RP3
.org 0x58C0
    STX16 [RP0],RP2 ; main.c:764      STX16 [RP0],RP2
.org 0x58C2
    LDI16 RP1,0x0000 ; main.c:765      LDI16 RP1,0
.org 0x58C6
    TEST R5,R5 ; main.c:766      TEST R5,R5
.org 0x58C8
    BPL +4 ; main.c:767      BPL +4
.org 0x58CA
    LDI16 RP1,0xFFFF ; main.c:768      LDI16 RP1,65535
.org 0x58CE
    STXI16 [RP0+2],RP1 ; main.c:769      STXI16 [RP0+2],RP1
.org 0x58D1
    MOV16 RP1,RP0 ; main.c:770      MOV16 RP1,RP0
.org 0x58D3
    POP16 RP0 ; main.c:771      POP16 RP0
.org 0x58D5
    PUSH16 RP0 ; main.c:772      PUSH16 RP0
.org 0x58D7
    PUSH16 RP0 ; main.c:773      PUSH16 RP0
.org 0x58D9
    PUSH16 RP1 ; main.c:774      PUSH16 RP1
.org 0x58DB
    LDI16 RP0,0x0004 ; main.c:775      LDI16 RP0,4
.org 0x58DF
    PUSH16 RP0 ; main.c:776      PUSH16 RP0
.org 0x58E1
    CALL 0x7350 ; main.c:777      CALL c_5F5F61686E385F776D756C
.org 0x58E4
    ADJSP +6 ; main.c:778      ADJSP +6
.org 0x58E6
    POP16 RP0 ; main.c:779      POP16 RP0
.org 0x58E8
    MOV16 RP1,RP0 ; main.c:780      MOV16 RP1,RP0
.org 0x58EA
    POP16 RP0 ; main.c:781      POP16 RP0
.org 0x58EC
    PUSH16 RP3 ; main.c:782      PUSH16 RP3
.org 0x58EE
    LDXI16 RP2,[RP0+2] ; main.c:783      LDXI16 RP2,[RP0+2]
.org 0x58F1
    LDXI16 RP3,[RP1+2] ; main.c:784      LDXI16 RP3,[RP1+2]
.org 0x58F4
    CMP16 RP2,RP3 ; main.c:785      CMP16 RP2,RP3
.org 0x58F6
    BLO +16 ; main.c:786      BLO L_86
.org 0x58F8
    BNE +20 ; main.c:787      BNE L_87
.org 0x58FA
    LDXI16 RP2,[RP0+0] ; main.c:788      LDXI16 RP2,[RP0+0]
.org 0x58FD
    LDXI16 RP3,[RP1+0] ; main.c:789      LDXI16 RP3,[RP1+0]
.org 0x5900
    CMP16 RP2,RP3 ; main.c:790      CMP16 RP2,RP3
.org 0x5902
    BLO +4 ; main.c:791      BLO L_86
.org 0x5904
    BNE +8 ; main.c:792      BNE L_87
.org 0x5906
    JR +12 ; main.c:793      JR L_88
.org 0x5908
    LDI16 RP0,0x0000 ; main.c:795      LDI16 RP0,0
.org 0x590C
    JR +10 ; main.c:796      JR L_89
.org 0x590E
    LDI16 RP0,0x0001 ; main.c:798      LDI16 RP0,1
.org 0x5912
    JR +4 ; main.c:799      JR L_89
.org 0x5914
    LDI16 RP0,0x0001 ; main.c:801      LDI16 RP0,1
.org 0x5918
    POP16 RP3 ; main.c:803      POP16 RP3
.org 0x591A
    OR R0,R1 ; main.c:804      OR R0,R1
.org 0x591C
    LDI16 RP0,0x0000 ; main.c:805      LDI16 RP0,0
.org 0x5920
    BEQ +2 ; main.c:806      BEQ +2
.org 0x5922
    INC16 RP0 ; main.c:807      INC16 RP0
.org 0x5924
    JR +4 ; main.c:808      JR L_85
.org 0x5926
    LDI16 RP0,0x0000 ; main.c:810      LDI16 RP0,0
.org 0x592A
    OR R0,R1 ; main.c:812      OR R0,R1
.org 0x592C
    LDI16 RP0,0x0000 ; main.c:813      LDI16 RP0,0
.org 0x5930
    BEQ +2 ; main.c:814      BEQ +2
.org 0x5932
    INC16 RP0 ; main.c:815      INC16 RP0
.org 0x5934
    JR +4 ; main.c:816      JR L_79
.org 0x5936
    LDI16 RP0,0x0001 ; main.c:818      LDI16 RP0,1
.org 0x593A
    OR R0,R1 ; main.c:820      OR R0,R1
.org 0x593C
    BEQ +6 ; main.c:821      BEQ L_76
.org 0x593E
    LDI16 RP0,0x0023 ; main.c:823      LDI16 RP0,0x0023
.org 0x5942
    JR +4 ; main.c:824      JR L_77
.org 0x5944
    LDI16 RP0,0x002D ; main.c:826      LDI16 RP0,0x002D
.org 0x5948
    LDI R1,0x00 ; main.c:828      LDI R1,0
.org 0x594B
    POP16 RP1 ; main.c:829      POP16 RP1
.org 0x594D
    STX [RP1],R0 ; main.c:830      STX [RP1],R0
.org 0x594F
    LDXI R0,[RP3+41] ; main.c:832      LDXI R0,[RP3+41]
.org 0x5952
    LDI R1,0x00 ; main.c:833      LDI R1,0
.org 0x5955
    INC16 RP0 ; main.c:834      INC16 RP0
.org 0x5957
    LDI R1,0x00 ; main.c:835      LDI R1,0
.org 0x595A
    STXI [RP3+41],R0 ; main.c:836      STXI [RP3+41],R0
.org 0x595D
    JMP 0x57E1 ; main.c:837      JMP L_73
.org 0x5960
    LDI16 RP0,0x001E ; main.c:840      LDI16 RP0,30
.org 0x5964
    ADD16 RP0,RP3 ; main.c:841      ADD16 RP0,RP3
.org 0x5966
    LDI16 RP1,0x000A ; main.c:842      LDI16 RP1,0x000A
.org 0x596A
    ADD16 RP0,RP1 ; main.c:843      ADD16 RP0,RP1
.org 0x596C
    PUSH16 RP0 ; main.c:844      PUSH16 RP0
.org 0x596E
    LDI16 RP0,0x0000 ; main.c:845      LDI16 RP0,0x0000
.org 0x5972
    LDI R1,0x00 ; main.c:846      LDI R1,0
.org 0x5975
    POP16 RP1 ; main.c:847      POP16 RP1
.org 0x5977
    STX [RP1],R0 ; main.c:848      STX [RP1],R0
.org 0x5979
    LDI16 RP0,0x0000 ; main.c:850      LDI16 RP0,0x0000
.org 0x597D
    PUSH16 RP0 ; main.c:851      PUSH16 RP0
.org 0x597F
    LDI16 RP0,0x001B ; main.c:852      LDI16 RP0,0x001B
.org 0x5983
    PUSH16 RP0 ; main.c:853      PUSH16 RP0
.org 0x5985
    LDI16 RP0,0x0001 ; main.c:854      LDI16 RP0,0x0001
.org 0x5989
    PUSH16 RP0 ; main.c:855      PUSH16 RP0
.org 0x598B
    LDI16 RP0,0x6DA9 ; main.c:856      LDI16 RP0,str_1
.org 0x598F
    PUSH16 RP0 ; main.c:857      PUSH16 RP0
.org 0x5991
    CALL 0x0F94 ; main.c:858      CALL c_61686E385F746578745F7772697465
.org 0x5994
    ADJSP +8 ; main.c:859      ADJSP +8
.org 0x5996
    LDI16 RP0,0x0006 ; main.c:861      LDI16 RP0,0x0006
.org 0x599A
    PUSH16 RP0 ; main.c:862      PUSH16 RP0
.org 0x599C
    LDI16 RP0,0x001B ; main.c:863      LDI16 RP0,0x001B
.org 0x59A0
    PUSH16 RP0 ; main.c:864      PUSH16 RP0
.org 0x59A2
    LDI16 RP0,0x0001 ; main.c:865      LDI16 RP0,0x0001
.org 0x59A6
    PUSH16 RP0 ; main.c:866      PUSH16 RP0
.org 0x59A8
    LDI16 RP0,0x0008 ; main.c:867      LDI16 RP0,8
.org 0x59AC
    ADD16 RP0,RP3 ; main.c:868      ADD16 RP0,RP3
.org 0x59AE
    PUSH16 RP0 ; main.c:869      PUSH16 RP0
.org 0x59B0
    CALL 0x0F94 ; main.c:870      CALL c_61686E385F746578745F7772697465
.org 0x59B3
    ADJSP +8 ; main.c:871      ADJSP +8
.org 0x59B5
    LDI16 RP0,0x0011 ; main.c:872      LDI16 RP0,0x0011
.org 0x59B9
    PUSH16 RP0 ; main.c:873      PUSH16 RP0
.org 0x59BB
    LDI16 RP0,0x001B ; main.c:874      LDI16 RP0,0x001B
.org 0x59BF
    PUSH16 RP0 ; main.c:875      PUSH16 RP0
.org 0x59C1
    LDI16 RP0,0x0001 ; main.c:876      LDI16 RP0,0x0001
.org 0x59C5
    PUSH16 RP0 ; main.c:877      PUSH16 RP0
.org 0x59C7
    LDI16 RP0,0x6DD2 ; main.c:878      LDI16 RP0,str_2
.org 0x59CB
    PUSH16 RP0 ; main.c:879      PUSH16 RP0
.org 0x59CD
    CALL 0x0F94 ; main.c:880      CALL c_61686E385F746578745F7772697465
.org 0x59D0
    ADJSP +8 ; main.c:881      ADJSP +8
.org 0x59D2
    LDI16 RP0,0x0013 ; main.c:882      LDI16 RP0,0x0013
.org 0x59D6
    PUSH16 RP0 ; main.c:883      PUSH16 RP0
.org 0x59D8
    LDI16 RP0,0x001B ; main.c:884      LDI16 RP0,0x001B
.org 0x59DC
    PUSH16 RP0 ; main.c:885      PUSH16 RP0
.org 0x59DE
    LDI16 RP0,0x0001 ; main.c:886      LDI16 RP0,0x0001
.org 0x59E2
    PUSH16 RP0 ; main.c:887      PUSH16 RP0
.org 0x59E4
    LDI16 RP0,0x0013 ; main.c:888      LDI16 RP0,19
.org 0x59E8
    ADD16 RP0,RP3 ; main.c:889      ADD16 RP0,RP3
.org 0x59EA
    PUSH16 RP0 ; main.c:890      PUSH16 RP0
.org 0x59EC
    CALL 0x0F94 ; main.c:891      CALL c_61686E385F746578745F7772697465
.org 0x59EF
    ADJSP +8 ; main.c:892      ADJSP +8
.org 0x59F1
    LDI16 RP0,0x001E ; main.c:893      LDI16 RP0,0x001E
.org 0x59F5
    PUSH16 RP0 ; main.c:894      PUSH16 RP0
.org 0x59F7
    LDI16 RP0,0x001B ; main.c:895      LDI16 RP0,0x001B
.org 0x59FB
    PUSH16 RP0 ; main.c:896      PUSH16 RP0
.org 0x59FD
    LDI16 RP0,0x0001 ; main.c:897      LDI16 RP0,0x0001
.org 0x5A01
    PUSH16 RP0 ; main.c:898      PUSH16 RP0
.org 0x5A03
    LDI16 RP0,0x001E ; main.c:899      LDI16 RP0,30
.org 0x5A07
    ADD16 RP0,RP3 ; main.c:900      ADD16 RP0,RP3
.org 0x5A09
    PUSH16 RP0 ; main.c:901      PUSH16 RP0
.org 0x5A0B
    CALL 0x0F94 ; main.c:902      CALL c_61686E385F746578745F7772697465
.org 0x5A0E
    ADJSP +8 ; main.c:903      ADJSP +8
.org 0x5A10
    LDI16 RP0,0x0000 ; main.c:905      LDI16 RP0,0x0000
.org 0x5A14
    PUSH16 RP0 ; main.c:906      PUSH16 RP0
.org 0x5A16
    LDI16 RP0,0x001C ; main.c:907      LDI16 RP0,0x001C
.org 0x5A1A
    PUSH16 RP0 ; main.c:908      PUSH16 RP0
.org 0x5A1C
    LDI16 RP0,0x0002 ; main.c:909      LDI16 RP0,0x0002
.org 0x5A20
    PUSH16 RP0 ; main.c:910      PUSH16 RP0
.org 0x5A22
    LDI16 RP0,0x6DD4 ; main.c:911      LDI16 RP0,str_3
.org 0x5A26
    PUSH16 RP0 ; main.c:912      PUSH16 RP0
.org 0x5A28
    CALL 0x0F94 ; main.c:913      CALL c_61686E385F746578745F7772697465
.org 0x5A2B
    ADJSP +8 ; main.c:914      ADJSP +8
.org 0x5A2D
    LDI16 RP0,0x0000 ; main.c:916      LDI16 RP0,0
.org 0x5A31
    LDI16 RP1,0x0046 ; main.c:918      LDI16 RP1,70
.org 0x5A35
    ADD16 RP3,RP1 ; main.c:919      ADD16 RP3,RP1
.org 0x5A37
    RET ; main.c:920      RET
.org 0x5A38
    LDI16 RP1,0x000E ; main.c:924      LDI16 RP1,14
.org 0x5A3C
    SUB16 RP3,RP1 ; main.c:925      SUB16 RP3,RP1
.org 0x5A3E
    LDI16 RP1,0xA000 ; main.c:926      LDI16 RP1,0xA000
.org 0x5A42
    CMP16 RP3,RP1 ; main.c:927      CMP16 RP3,RP1
.org 0x5A44
    BHS +3 ; main.c:928      BHS +3
.org 0x5A46
    JMP 0x6CFA ; main.c:929      JMP __frame_fault
.org 0x5A49
    LDS16 RP0,[SP+4] ; main.c:930      LDS16 RP0,[SP+4]
.org 0x5A4C
    STXI16 [RP3+0],RP0 ; main.c:931      STXI16 [RP3+0],RP0
.org 0x5A4F
    LDS16 RP0,[SP+2] ; main.c:932      LDS16 RP0,[SP+2]
.org 0x5A52
    STXI16 [RP3+2],RP0 ; main.c:933      STXI16 [RP3+2],RP0
.org 0x5A55
    LDI16 RP0,0x0000 ; main.c:939      LDI16 RP0,0x0000
.org 0x5A59
    PUSH16 RP0 ; main.c:940      PUSH16 RP0
.org 0x5A5B
    LDI16 RP0,0x001C ; main.c:941      LDI16 RP0,0x001C
.org 0x5A5F
    PUSH16 RP0 ; main.c:942      PUSH16 RP0
.org 0x5A61
    LDI16 RP0,0x0002 ; main.c:943      LDI16 RP0,0x0002
.org 0x5A65
    PUSH16 RP0 ; main.c:944      PUSH16 RP0
.org 0x5A67
    LDI16 RP0,0x6D80 ; main.c:945      LDI16 RP0,str_0
.org 0x5A6B
    PUSH16 RP0 ; main.c:946      PUSH16 RP0
.org 0x5A6D
    CALL 0x0F94 ; main.c:947      CALL c_61686E385F746578745F7772697465
.org 0x5A70
    ADJSP +8 ; main.c:948      ADJSP +8
.org 0x5A72
    LDI16 RP0,0x0000 ; main.c:950      LDI16 RP0,0x0000
.org 0x5A76
    PUSH16 RP0 ; main.c:951      PUSH16 RP0
.org 0x5A78
    LDI16 RP0,0x001C ; main.c:952      LDI16 RP0,0x001C
.org 0x5A7C
    PUSH16 RP0 ; main.c:953      PUSH16 RP0
.org 0x5A7E
    LDI16 RP0,0x0002 ; main.c:954      LDI16 RP0,0x0002
.org 0x5A82
    PUSH16 RP0 ; main.c:955      PUSH16 RP0
.org 0x5A84
    LDXI16 RP0,[RP3+0] ; main.c:956      LDXI16 RP0,[RP3+0]
.org 0x5A87
    PUSH16 RP0 ; main.c:957      PUSH16 RP0
.org 0x5A89
    CALL 0x0F94 ; main.c:958      CALL c_61686E385F746578745F7772697465
.org 0x5A8C
    ADJSP +8 ; main.c:959      ADJSP +8
.org 0x5A8E
    LDXI16 RP0,[RP3+2] ; main.c:961      LDXI16 RP0,[RP3+2]
.org 0x5A91
    OR R0,R1 ; main.c:962      OR R0,R1
.org 0x5A93
    BNE +3 ; main.c:963      BNE +3
.org 0x5A95
    JMP 0x5B71 ; main.c:964      JMP L_96
.org 0x5A98
    LDI16 RP0,0x0000 ; main.c:965      LDI16 RP0,0x0000
.org 0x5A9C
    LDI R1,0x00 ; main.c:966      LDI R1,0
.org 0x5A9F
    STXI [RP3+9],R0 ; main.c:967      STXI [RP3+9],R0
.org 0x5AA2
    LDXI R0,[RP3+9] ; main.c:969      LDXI R0,[RP3+9]
.org 0x5AA5
    LDI R1,0x00 ; main.c:970      LDI R1,0
.org 0x5AA8
    LDI16 RP1,0x0004 ; main.c:971      LDI16 RP1,0x0004
.org 0x5AAC
    CMP16 RP0,RP1 ; main.c:972      CMP16 RP0,RP1
.org 0x5AAE
    BLT +3 ; main.c:973      BLT +3
.org 0x5AB0
    JMP 0x5B39 ; main.c:974      JMP L_102
.org 0x5AB3
    LDXI16 RP0,[RP3+2] ; main.c:975      LDXI16 RP0,[RP3+2]
.org 0x5AB6
    PUSH16 RP0 ; main.c:976      PUSH16 RP0
.org 0x5AB8
    LDI16 RP0,0x0003 ; main.c:977      LDI16 RP0,0x0003
.org 0x5ABC
    LDXI R2,[RP3+9] ; main.c:978      LDXI R2,[RP3+9]
.org 0x5ABF
    LDI R3,0x00 ; main.c:979      LDI R3,0
.org 0x5AC2
    SUB16 RP0,RP1 ; main.c:980      SUB16 RP0,RP1
.org 0x5AC4
    SHL R0 ; main.c:981      SHL R0
.org 0x5AC6
    RCL R1 ; main.c:982      RCL R1
.org 0x5AC8
    SHL R0 ; main.c:983      SHL R0
.org 0x5ACA
    RCL R1 ; main.c:984      RCL R1
.org 0x5ACC
    MOV16 RP1,RP0 ; main.c:985      MOV16 RP1,RP0
.org 0x5ACE
    POP16 RP0 ; main.c:986      POP16 RP0
.org 0x5AD0
    ANDI R2,0x0F ; main.c:987      ANDI R2,15
.org 0x5AD3
    BEQ +8 ; main.c:988      BEQ L_105
.org 0x5AD5
    SHR R1 ; main.c:990      SHR R1
.org 0x5AD7
    RCR R0 ; main.c:991      RCR R0
.org 0x5AD9
    DEC R2 ; main.c:992      DEC R2
.org 0x5ADB
    BNE -8 ; main.c:993      BNE L_104
.org 0x5ADD
    ANDI R0,0x0F ; main.c:995      ANDI R0,15
.org 0x5AE0
    LDI R1,0x00 ; main.c:996      LDI R1,0
.org 0x5AE3
    LDI R1,0x00 ; main.c:997      LDI R1,0
.org 0x5AE6
    STXI [RP3+10],R0 ; main.c:998      STXI [RP3+10],R0
.org 0x5AE9
    LDI16 RP0,0x0004 ; main.c:999      LDI16 RP0,4
.org 0x5AED
    ADD16 RP0,RP3 ; main.c:1000      ADD16 RP0,RP3
.org 0x5AEF
    LDXI R2,[RP3+9] ; main.c:1001      LDXI R2,[RP3+9]
.org 0x5AF2
    LDI R3,0x00 ; main.c:1002      LDI R3,0
.org 0x5AF5
    ADD16 RP0,RP1 ; main.c:1003      ADD16 RP0,RP1
.org 0x5AF7
    PUSH16 RP0 ; main.c:1004      PUSH16 RP0
.org 0x5AF9
    LDXI R0,[RP3+10] ; main.c:1005      LDXI R0,[RP3+10]
.org 0x5AFC
    LDI R1,0x00 ; main.c:1006      LDI R1,0
.org 0x5AFF
    LDI16 RP1,0x000A ; main.c:1007      LDI16 RP1,0x000A
.org 0x5B03
    CMP16 RP0,RP1 ; main.c:1008      CMP16 RP0,RP1
.org 0x5B05
    BGE +14 ; main.c:1009      BGE L_106
.org 0x5B07
    LDI16 RP0,0x0030 ; main.c:1011      LDI16 RP0,0x0030
.org 0x5B0B
    LDXI R2,[RP3+10] ; main.c:1012      LDXI R2,[RP3+10]
.org 0x5B0E
    LDI R3,0x00 ; main.c:1013      LDI R3,0
.org 0x5B11
    ADD16 RP0,RP1 ; main.c:1014      ADD16 RP0,RP1
.org 0x5B13
    JR +12 ; main.c:1015      JR L_107
.org 0x5B15
    LDI16 RP0,0x0037 ; main.c:1017      LDI16 RP0,0x0037
.org 0x5B19
    LDXI R2,[RP3+10] ; main.c:1018      LDXI R2,[RP3+10]
.org 0x5B1C
    LDI R3,0x00 ; main.c:1019      LDI R3,0
.org 0x5B1F
    ADD16 RP0,RP1 ; main.c:1020      ADD16 RP0,RP1
.org 0x5B21
    LDI R1,0x00 ; main.c:1022      LDI R1,0
.org 0x5B24
    POP16 RP1 ; main.c:1023      POP16 RP1
.org 0x5B26
    STX [RP1],R0 ; main.c:1024      STX [RP1],R0
.org 0x5B28
    LDXI R0,[RP3+9] ; main.c:1027      LDXI R0,[RP3+9]
.org 0x5B2B
    LDI R1,0x00 ; main.c:1028      LDI R1,0
.org 0x5B2E
    INC16 RP0 ; main.c:1029      INC16 RP0
.org 0x5B30
    LDI R1,0x00 ; main.c:1030      LDI R1,0
.org 0x5B33
    STXI [RP3+9],R0 ; main.c:1031      STXI [RP3+9],R0
.org 0x5B36
    JMP 0x5AA2 ; main.c:1032      JMP L_100
.org 0x5B39
    LDI16 RP0,0x0004 ; main.c:1035      LDI16 RP0,4
.org 0x5B3D
    ADD16 RP0,RP3 ; main.c:1036      ADD16 RP0,RP3
.org 0x5B3F
    LDI16 RP1,0x0004 ; main.c:1037      LDI16 RP1,0x0004
.org 0x5B43
    ADD16 RP0,RP1 ; main.c:1038      ADD16 RP0,RP1
.org 0x5B45
    PUSH16 RP0 ; main.c:1039      PUSH16 RP0
.org 0x5B47
    LDI16 RP0,0x0000 ; main.c:1040      LDI16 RP0,0x0000
.org 0x5B4B
    LDI R1,0x00 ; main.c:1041      LDI R1,0
.org 0x5B4E
    POP16 RP1 ; main.c:1042      POP16 RP1
.org 0x5B50
    STX [RP1],R0 ; main.c:1043      STX [RP1],R0
.org 0x5B52
    LDI16 RP0,0x0023 ; main.c:1044      LDI16 RP0,0x0023
.org 0x5B56
    PUSH16 RP0 ; main.c:1045      PUSH16 RP0
.org 0x5B58
    LDI16 RP0,0x001C ; main.c:1046      LDI16 RP0,0x001C
.org 0x5B5C
    PUSH16 RP0 ; main.c:1047      PUSH16 RP0
.org 0x5B5E
    LDI16 RP0,0x0002 ; main.c:1048      LDI16 RP0,0x0002
.org 0x5B62
    PUSH16 RP0 ; main.c:1049      PUSH16 RP0
.org 0x5B64
    LDI16 RP0,0x0004 ; main.c:1050      LDI16 RP0,4
.org 0x5B68
    ADD16 RP0,RP3 ; main.c:1051      ADD16 RP0,RP3
.org 0x5B6A
    PUSH16 RP0 ; main.c:1052      PUSH16 RP0
.org 0x5B6C
    CALL 0x0F94 ; main.c:1053      CALL c_61686E385F746578745F7772697465
.org 0x5B6F
    ADJSP +8 ; main.c:1054      ADJSP +8
.org 0x5B71
    LDI16 RP0,0x0000 ; main.c:1058      LDI16 RP0,0
.org 0x5B75
    LDI16 RP1,0x000E ; main.c:1060      LDI16 RP1,14
.org 0x5B79
    ADD16 RP3,RP1 ; main.c:1061      ADD16 RP3,RP1
.org 0x5B7B
    RET ; main.c:1062      RET
.org 0x5B7C
    LDI16 RP1,0x000E ; main.c:1066      LDI16 RP1,14
.org 0x5B80
    SUB16 RP3,RP1 ; main.c:1067      SUB16 RP3,RP1
.org 0x5B82
    LDI16 RP1,0xA000 ; main.c:1068      LDI16 RP1,0xA000
.org 0x5B86
    CMP16 RP3,RP1 ; main.c:1069      CMP16 RP3,RP1
.org 0x5B88
    BHS +3 ; main.c:1070      BHS +3
.org 0x5B8A
    JMP 0x6CFA ; main.c:1071      JMP __frame_fault
.org 0x5B8D
    LDI16 RP0,0x0000 ; main.c:1074      LDI16 RP0,0x0000
.org 0x5B91
    PUSH16 RP0 ; main.c:1075      PUSH16 RP0
.org 0x5B93
    LDI16 RP0,0x0000 ; main.c:1076      LDI16 RP0,0x0000
.org 0x5B97
    PUSH16 RP0 ; main.c:1077      PUSH16 RP0
.org 0x5B99
    LDI16 RP0,0x0001 ; main.c:1078      LDI16 RP0,0x0001
.org 0x5B9D
    PUSH16 RP0 ; main.c:1079      PUSH16 RP0
.org 0x5B9F
    LDI16 RP0,0x6E2B ; main.c:1080      LDI16 RP0,str_8
.org 0x5BA3
    PUSH16 RP0 ; main.c:1081      PUSH16 RP0
.org 0x5BA5
    CALL 0x0F94 ; main.c:1082      CALL c_61686E385F746578745F7772697465
.org 0x5BA8
    ADJSP +8 ; main.c:1083      ADJSP +8
.org 0x5BAA
    LDI16 RP0,0x0000 ; main.c:1085      LDI16 RP0,0x0000
.org 0x5BAE
    LDI R1,0x00 ; main.c:1086      LDI R1,0
.org 0x5BB1
    PUSH16 RP0 ; main.c:1087      PUSH16 RP0
.org 0x5BB3
    CALL 0x5DB9 ; main.c:1088      CALL fn_frame_106
.org 0x5BB6
    ADJSP +2 ; main.c:1089      ADJSP +2
.org 0x5BB8
    LDI16 RP0,0x0014 ; main.c:1090      LDI16 RP0,0x0014
.org 0x5BBC
    LDI R1,0x00 ; main.c:1091      LDI R1,0
.org 0x5BBF
    PUSH16 RP0 ; main.c:1092      PUSH16 RP0
.org 0x5BC1
    CALL 0x5DB9 ; main.c:1093      CALL fn_frame_106
.org 0x5BC4
    ADJSP +2 ; main.c:1094      ADJSP +2
.org 0x5BC6
    LDI16 RP0,0x0000 ; main.c:1096      LDI16 RP0,0x0000
.org 0x5BCA
    PUSH16 RP0 ; main.c:1097      PUSH16 RP0
.org 0x5BCC
    LDI16 RP0,0x001B ; main.c:1098      LDI16 RP0,0x001B
.org 0x5BD0
    PUSH16 RP0 ; main.c:1099      PUSH16 RP0
.org 0x5BD2
    LDI16 RP0,0x0000 ; main.c:1100      LDI16 RP0,0x0000
.org 0x5BD6
    PUSH16 RP0 ; main.c:1101      PUSH16 RP0
.org 0x5BD8
    LDI16 RP0,0x6E54 ; main.c:1102      LDI16 RP0,str_9
.org 0x5BDC
    PUSH16 RP0 ; main.c:1103      PUSH16 RP0
.org 0x5BDE
    CALL 0x0F94 ; main.c:1104      CALL c_61686E385F746578745F7772697465
.org 0x5BE1
    ADJSP +8 ; main.c:1105      ADJSP +8
.org 0x5BE3
    LDI16 RP0,0x0000 ; main.c:1107      LDI16 RP0,0x0000
.org 0x5BE7
    PUSH16 RP0 ; main.c:1108      PUSH16 RP0
.org 0x5BE9
    LDI16 RP0,0x001D ; main.c:1109      LDI16 RP0,0x001D
.org 0x5BED
    PUSH16 RP0 ; main.c:1110      PUSH16 RP0
.org 0x5BEF
    LDI16 RP0,0x0001 ; main.c:1111      LDI16 RP0,0x0001
.org 0x5BF3
    PUSH16 RP0 ; main.c:1112      PUSH16 RP0
.org 0x5BF5
    LDI16 RP0,0x6E7D ; main.c:1113      LDI16 RP0,str_10
.org 0x5BF9
    PUSH16 RP0 ; main.c:1114      PUSH16 RP0
.org 0x5BFB
    CALL 0x0F94 ; main.c:1115      CALL c_61686E385F746578745F7772697465
.org 0x5BFE
    ADJSP +8 ; main.c:1116      ADJSP +8
.org 0x5C00
    LDI16 RP0,0x0000 ; main.c:1118      LDI16 RP0,0
.org 0x5C04
    LDI16 RP1,0x000E ; main.c:1120      LDI16 RP1,14
.org 0x5C08
    ADD16 RP3,RP1 ; main.c:1121      ADD16 RP3,RP1
.org 0x5C0A
    RET ; main.c:1122      RET
.org 0x5C0B
    LDI16 RP1,0x0008 ; main.c:1126      LDI16 RP1,8
.org 0x5C0F
    SUB16 RP3,RP1 ; main.c:1127      SUB16 RP3,RP1
.org 0x5C11
    LDI16 RP1,0xA000 ; main.c:1128      LDI16 RP1,0xA000
.org 0x5C15
    CMP16 RP3,RP1 ; main.c:1129      CMP16 RP3,RP1
.org 0x5C17
    BHS +3 ; main.c:1130      BHS +3
.org 0x5C19
    JMP 0x6CFA ; main.c:1131      JMP __frame_fault
.org 0x5C1C
    LDS16 RP0,[SP+6] ; main.c:1132      LDS16 RP0,[SP+6]
.org 0x5C1F
    STXI [RP3+0],R0 ; main.c:1133      STXI [RP3+0],R0
.org 0x5C22
    LDS16 RP0,[SP+4] ; main.c:1134      LDS16 RP0,[SP+4]
.org 0x5C25
    STXI [RP3+1],R0 ; main.c:1135      STXI [RP3+1],R0
.org 0x5C28
    LDS16 RP0,[SP+2] ; main.c:1136      LDS16 RP0,[SP+2]
.org 0x5C2B
    STXI16 [RP3+2],RP0 ; main.c:1137      STXI16 [RP3+2],RP0
.org 0x5C2E
    LDXI R0,[RP3+0] ; main.c:1140      LDXI R0,[RP3+0]
.org 0x5C31
    LDI R1,0x00 ; main.c:1141      LDI R1,0
.org 0x5C34
    LDI R2,0x05 ; main.c:1142      LDI R2,5
.org 0x5C37
    SHL R0 ; main.c:1144      SHL R0
.org 0x5C39
    RCL R1 ; main.c:1145      RCL R1
.org 0x5C3B
    DEC R2 ; main.c:1146      DEC R2
.org 0x5C3D
    BNE -8 ; main.c:1147      BNE L_114
.org 0x5C3F
    PUSH16 RP0 ; main.c:1148      PUSH16 RP0
.org 0x5C41
    LDXI R0,[RP3+1] ; main.c:1149      LDXI R0,[RP3+1]
.org 0x5C44
    LDI R1,0x00 ; main.c:1150      LDI R1,0
.org 0x5C47
    SHL R0 ; main.c:1151      SHL R0
.org 0x5C49
    RCL R1 ; main.c:1152      RCL R1
.org 0x5C4B
    MOV16 RP1,RP0 ; main.c:1153      MOV16 RP1,RP0
.org 0x5C4D
    POP16 RP0 ; main.c:1154      POP16 RP0
.org 0x5C4F
    ADD16 RP0,RP1 ; main.c:1155      ADD16 RP0,RP1
.org 0x5C51
    STXI16 [RP3+4],RP0 ; main.c:1156      STXI16 [RP3+4],RP0
.org 0x5C54
    LDI16 RP0,0xF110 ; main.c:1159      LDI16 RP0,0xF110
.org 0x5C58
    PUSH16 RP0 ; main.c:1160      PUSH16 RP0
.org 0x5C5A
    LDXI16 RP0,[RP3+4] ; main.c:1161      LDXI16 RP0,[RP3+4]
.org 0x5C5D
    LDI R1,0x00 ; main.c:1162      LDI R1,0
.org 0x5C60
    LDI R1,0x00 ; main.c:1163      LDI R1,0
.org 0x5C63
    POP16 RP1 ; main.c:1164      POP16 RP1
.org 0x5C65
    STX [RP1],R0 ; main.c:1165      STX [RP1],R0
.org 0x5C67
    LDI16 RP0,0xF111 ; main.c:1166      LDI16 RP0,0xF111
.org 0x5C6B
    PUSH16 RP0 ; main.c:1167      PUSH16 RP0
.org 0x5C6D
    LDXI16 RP0,[RP3+4] ; main.c:1168      LDXI16 RP0,[RP3+4]
.org 0x5C70
    MOV R0,R1 ; main.c:1169      MOV R0,R1
.org 0x5C72
    LDI R1,0x00 ; main.c:1170      LDI R1,0
.org 0x5C75
    LDI R1,0x00 ; main.c:1171      LDI R1,0
.org 0x5C78
    LDI R1,0x00 ; main.c:1172      LDI R1,0
.org 0x5C7B
    POP16 RP1 ; main.c:1173      POP16 RP1
.org 0x5C7D
    STX [RP1],R0 ; main.c:1174      STX [RP1],R0
.org 0x5C7F
    LDI16 RP0,0xF112 ; main.c:1176      LDI16 RP0,0xF112
.org 0x5C83
    PUSH16 RP0 ; main.c:1177      PUSH16 RP0
.org 0x5C85
    LDXI16 RP0,[RP3+2] ; main.c:1178      LDXI16 RP0,[RP3+2]
.org 0x5C88
    LDI R1,0x00 ; main.c:1179      LDI R1,0
.org 0x5C8B
    LDI R1,0x00 ; main.c:1180      LDI R1,0
.org 0x5C8E
    POP16 RP1 ; main.c:1181      POP16 RP1
.org 0x5C90
    STX [RP1],R0 ; main.c:1182      STX [RP1],R0
.org 0x5C92
    LDI16 RP0,0xF112 ; main.c:1183      LDI16 RP0,0xF112
.org 0x5C96
    PUSH16 RP0 ; main.c:1184      PUSH16 RP0
.org 0x5C98
    LDXI16 RP0,[RP3+2] ; main.c:1185      LDXI16 RP0,[RP3+2]
.org 0x5C9B
    MOV R0,R1 ; main.c:1186      MOV R0,R1
.org 0x5C9D
    LDI R1,0x00 ; main.c:1187      LDI R1,0
.org 0x5CA0
    LDI R1,0x00 ; main.c:1188      LDI R1,0
.org 0x5CA3
    LDI R1,0x00 ; main.c:1189      LDI R1,0
.org 0x5CA6
    POP16 RP1 ; main.c:1190      POP16 RP1
.org 0x5CA8
    STX [RP1],R0 ; main.c:1191      STX [RP1],R0
.org 0x5CAA
    LDI16 RP0,0x0000 ; main.c:1193      LDI16 RP0,0
.org 0x5CAE
    LDI16 RP1,0x0008 ; main.c:1195      LDI16 RP1,8
.org 0x5CB2
    ADD16 RP3,RP1 ; main.c:1196      ADD16 RP3,RP1
.org 0x5CB4
    RET ; main.c:1197      RET
.org 0x5CB5
    LDI16 RP1,0x000C ; main.c:1201      LDI16 RP1,12
.org 0x5CB9
    SUB16 RP3,RP1 ; main.c:1202      SUB16 RP3,RP1
.org 0x5CBB
    LDI16 RP1,0xA000 ; main.c:1203      LDI16 RP1,0xA000
.org 0x5CBF
    CMP16 RP3,RP1 ; main.c:1204      CMP16 RP3,RP1
.org 0x5CC1
    BHS +3 ; main.c:1205      BHS +3
.org 0x5CC3
    JMP 0x6CFA ; main.c:1206      JMP __frame_fault
.org 0x5CC6
    LDI16 RP0,0x0000 ; main.c:1209      LDI16 RP0,0x0000
.org 0x5CCA
    LDI R1,0x00 ; main.c:1210      LDI R1,0
.org 0x5CCD
    PUSH16 RP0 ; main.c:1211      PUSH16 RP0
.org 0x5CCF
    LDI16 RP0,0x0000 ; main.c:1212      LDI16 RP0,0x0000
.org 0x5CD3
    LDI R1,0x00 ; main.c:1213      LDI R1,0
.org 0x5CD6
    PUSH16 RP0 ; main.c:1214      PUSH16 RP0
.org 0x5CD8
    LDI16 RP0,0x0008 ; main.c:1215      LDI16 RP0,0x0008
.org 0x5CDC
    PUSH16 RP0 ; main.c:1216      PUSH16 RP0
.org 0x5CDE
    CALL 0x5C0B ; main.c:1217      CALL fn_color_104
.org 0x5CE1
    ADJSP +6 ; main.c:1218      ADJSP +6
.org 0x5CE3
    LDI16 RP0,0x0000 ; main.c:1219      LDI16 RP0,0x0000
.org 0x5CE7
    LDI R1,0x00 ; main.c:1220      LDI R1,0
.org 0x5CEA
    PUSH16 RP0 ; main.c:1221      PUSH16 RP0
.org 0x5CEC
    LDI16 RP0,0x0001 ; main.c:1222      LDI16 RP0,0x0001
.org 0x5CF0
    LDI R1,0x00 ; main.c:1223      LDI R1,0
.org 0x5CF3
    PUSH16 RP0 ; main.c:1224      PUSH16 RP0
.org 0x5CF5
    LDI16 RP0,0x0FFF ; main.c:1225      LDI16 RP0,0x0FFF
.org 0x5CF9
    PUSH16 RP0 ; main.c:1226      PUSH16 RP0
.org 0x5CFB
    CALL 0x5C0B ; main.c:1227      CALL fn_color_104
.org 0x5CFE
    ADJSP +6 ; main.c:1228      ADJSP +6
.org 0x5D00
    LDI16 RP0,0x0001 ; main.c:1229      LDI16 RP0,0x0001
.org 0x5D04
    LDI R1,0x00 ; main.c:1230      LDI R1,0
.org 0x5D07
    PUSH16 RP0 ; main.c:1231      PUSH16 RP0
.org 0x5D09
    LDI16 RP0,0x0000 ; main.c:1232      LDI16 RP0,0x0000
.org 0x5D0D
    LDI R1,0x00 ; main.c:1233      LDI R1,0
.org 0x5D10
    PUSH16 RP0 ; main.c:1234      PUSH16 RP0
.org 0x5D12
    LDI16 RP0,0x00AA ; main.c:1235      LDI16 RP0,0x00AA
.org 0x5D16
    PUSH16 RP0 ; main.c:1236      PUSH16 RP0
.org 0x5D18
    CALL 0x5C0B ; main.c:1237      CALL fn_color_104
.org 0x5D1B
    ADJSP +6 ; main.c:1238      ADJSP +6
.org 0x5D1D
    LDI16 RP0,0x0001 ; main.c:1239      LDI16 RP0,0x0001
.org 0x5D21
    LDI R1,0x00 ; main.c:1240      LDI R1,0
.org 0x5D24
    PUSH16 RP0 ; main.c:1241      PUSH16 RP0
.org 0x5D26
    LDI16 RP0,0x0001 ; main.c:1242      LDI16 RP0,0x0001
.org 0x5D2A
    LDI R1,0x00 ; main.c:1243      LDI R1,0
.org 0x5D2D
    PUSH16 RP0 ; main.c:1244      PUSH16 RP0
.org 0x5D2F
    LDI16 RP0,0x0000 ; main.c:1245      LDI16 RP0,0x0000
.org 0x5D33
    PUSH16 RP0 ; main.c:1246      PUSH16 RP0
.org 0x5D35
    CALL 0x5C0B ; main.c:1247      CALL fn_color_104
.org 0x5D38
    ADJSP +6 ; main.c:1248      ADJSP +6
.org 0x5D3A
    LDI16 RP0,0x0002 ; main.c:1250      LDI16 RP0,0x0002
.org 0x5D3E
    LDI R1,0x00 ; main.c:1251      LDI R1,0
.org 0x5D41
    PUSH16 RP0 ; main.c:1252      PUSH16 RP0
.org 0x5D43
    LDI16 RP0,0x0000 ; main.c:1253      LDI16 RP0,0x0000
.org 0x5D47
    LDI R1,0x00 ; main.c:1254      LDI R1,0
.org 0x5D4A
    PUSH16 RP0 ; main.c:1255      PUSH16 RP0
.org 0x5D4C
    LDI16 RP0,0x0008 ; main.c:1256      LDI16 RP0,0x0008
.org 0x5D50
    PUSH16 RP0 ; main.c:1257      PUSH16 RP0
.org 0x5D52
    CALL 0x5C0B ; main.c:1258      CALL fn_color_104
.org 0x5D55
    ADJSP +6 ; main.c:1259      ADJSP +6
.org 0x5D57
    LDI16 RP0,0x0002 ; main.c:1260      LDI16 RP0,0x0002
.org 0x5D5B
    LDI R1,0x00 ; main.c:1261      LDI R1,0
.org 0x5D5E
    PUSH16 RP0 ; main.c:1262      PUSH16 RP0
.org 0x5D60
    LDI16 RP0,0x0001 ; main.c:1263      LDI16 RP0,0x0001
.org 0x5D64
    LDI R1,0x00 ; main.c:1264      LDI R1,0
.org 0x5D67
    PUSH16 RP0 ; main.c:1265      PUSH16 RP0
.org 0x5D69
    LDI16 RP0,0x0FF5 ; main.c:1266      LDI16 RP0,0x0FF5
.org 0x5D6D
    PUSH16 RP0 ; main.c:1267      PUSH16 RP0
.org 0x5D6F
    CALL 0x5C0B ; main.c:1268      CALL fn_color_104
.org 0x5D72
    ADJSP +6 ; main.c:1269      ADJSP +6
.org 0x5D74
    LDI16 RP0,0x0003 ; main.c:1270      LDI16 RP0,0x0003
.org 0x5D78
    LDI R1,0x00 ; main.c:1271      LDI R1,0
.org 0x5D7B
    PUSH16 RP0 ; main.c:1272      PUSH16 RP0
.org 0x5D7D
    LDI16 RP0,0x0000 ; main.c:1273      LDI16 RP0,0x0000
.org 0x5D81
    LDI R1,0x00 ; main.c:1274      LDI R1,0
.org 0x5D84
    PUSH16 RP0 ; main.c:1275      PUSH16 RP0
.org 0x5D86
    LDI16 RP0,0x0008 ; main.c:1276      LDI16 RP0,0x0008
.org 0x5D8A
    PUSH16 RP0 ; main.c:1277      PUSH16 RP0
.org 0x5D8C
    CALL 0x5C0B ; main.c:1278      CALL fn_color_104
.org 0x5D8F
    ADJSP +6 ; main.c:1279      ADJSP +6
.org 0x5D91
    LDI16 RP0,0x0003 ; main.c:1280      LDI16 RP0,0x0003
.org 0x5D95
    LDI R1,0x00 ; main.c:1281      LDI R1,0
.org 0x5D98
    PUSH16 RP0 ; main.c:1282      PUSH16 RP0
.org 0x5D9A
    LDI16 RP0,0x0001 ; main.c:1283      LDI16 RP0,0x0001
.org 0x5D9E
    LDI R1,0x00 ; main.c:1284      LDI R1,0
.org 0x5DA1
    PUSH16 RP0 ; main.c:1285      PUSH16 RP0
.org 0x5DA3
    LDI16 RP0,0x05FF ; main.c:1286      LDI16 RP0,0x05FF
.org 0x5DA7
    PUSH16 RP0 ; main.c:1287      PUSH16 RP0
.org 0x5DA9
    CALL 0x5C0B ; main.c:1288      CALL fn_color_104
.org 0x5DAC
    ADJSP +6 ; main.c:1289      ADJSP +6
.org 0x5DAE
    LDI16 RP0,0x0000 ; main.c:1291      LDI16 RP0,0
.org 0x5DB2
    LDI16 RP1,0x000C ; main.c:1293      LDI16 RP1,12
.org 0x5DB6
    ADD16 RP3,RP1 ; main.c:1294      ADD16 RP3,RP1
.org 0x5DB8
    RET ; main.c:1295      RET
.org 0x5DB9
    LDI16 RP1,0x000E ; main.c:1299      LDI16 RP1,14
.org 0x5DBD
    SUB16 RP3,RP1 ; main.c:1300      SUB16 RP3,RP1
.org 0x5DBF
    LDI16 RP1,0xA000 ; main.c:1301      LDI16 RP1,0xA000
.org 0x5DC3
    CMP16 RP3,RP1 ; main.c:1302      CMP16 RP3,RP1
.org 0x5DC5
    BHS +3 ; main.c:1303      BHS +3
.org 0x5DC7
    JMP 0x6CFA ; main.c:1304      JMP __frame_fault
.org 0x5DCA
    LDS16 RP0,[SP+2] ; main.c:1305      LDS16 RP0,[SP+2]
.org 0x5DCD
    STXI [RP3+0],R0 ; main.c:1306      STXI [RP3+0],R0
.org 0x5DD0
    LDXI R0,[RP3+0] ; main.c:1310      LDXI R0,[RP3+0]
.org 0x5DD3
    LDI R1,0x00 ; main.c:1311      LDI R1,0
.org 0x5DD6
    PUSH16 RP0 ; main.c:1312      PUSH16 RP0
.org 0x5DD8
    LDI16 RP0,0x0001 ; main.c:1313      LDI16 RP0,0x0001
.org 0x5DDC
    PUSH16 RP0 ; main.c:1314      PUSH16 RP0
.org 0x5DDE
    LDI16 RP0,0x0002 ; main.c:1315      LDI16 RP0,0x0002
.org 0x5DE2
    PUSH16 RP0 ; main.c:1316      PUSH16 RP0
.org 0x5DE4
    LDI16 RP0,0x6DFD ; main.c:1317      LDI16 RP0,str_4
.org 0x5DE8
    PUSH16 RP0 ; main.c:1318      PUSH16 RP0
.org 0x5DEA
    CALL 0x0F94 ; main.c:1319      CALL c_61686E385F746578745F7772697465
.org 0x5DED
    ADJSP +8 ; main.c:1320      ADJSP +8
.org 0x5DEF
    LDXI R0,[RP3+0] ; main.c:1322      LDXI R0,[RP3+0]
.org 0x5DF2
    LDI R1,0x00 ; main.c:1323      LDI R1,0
.org 0x5DF5
    PUSH16 RP0 ; main.c:1324      PUSH16 RP0
.org 0x5DF7
    LDI16 RP0,0x0019 ; main.c:1325      LDI16 RP0,0x0019
.org 0x5DFB
    PUSH16 RP0 ; main.c:1326      PUSH16 RP0
.org 0x5DFD
    LDI16 RP0,0x0002 ; main.c:1327      LDI16 RP0,0x0002
.org 0x5E01
    PUSH16 RP0 ; main.c:1328      PUSH16 RP0
.org 0x5E03
    LDI16 RP0,0x6E12 ; main.c:1329      LDI16 RP0,str_5
.org 0x5E07
    PUSH16 RP0 ; main.c:1330      PUSH16 RP0
.org 0x5E09
    CALL 0x0F94 ; main.c:1331      CALL c_61686E385F746578745F7772697465
.org 0x5E0C
    ADJSP +8 ; main.c:1332      ADJSP +8
.org 0x5E0E
    LDI16 RP0,0x0002 ; main.c:1334      LDI16 RP0,0x0002
.org 0x5E12
    LDI R1,0x00 ; main.c:1335      LDI R1,0
.org 0x5E15
    STXI [RP3+1],R0 ; main.c:1336      STXI [RP3+1],R0
.org 0x5E18
    LDXI R0,[RP3+1] ; main.c:1338      LDXI R0,[RP3+1]
.org 0x5E1B
    LDI R1,0x00 ; main.c:1339      LDI R1,0
.org 0x5E1E
    LDI16 RP1,0x0019 ; main.c:1340      LDI16 RP1,0x0019
.org 0x5E22
    CMP16 RP0,RP1 ; main.c:1341      CMP16 RP0,RP1
.org 0x5E24
    BGE +88 ; main.c:1342      BGE L_126
.org 0x5E26
    LDXI R0,[RP3+0] ; main.c:1344      LDXI R0,[RP3+0]
.org 0x5E29
    LDI R1,0x00 ; main.c:1345      LDI R1,0
.org 0x5E2C
    PUSH16 RP0 ; main.c:1346      PUSH16 RP0
.org 0x5E2E
    LDXI R0,[RP3+1] ; main.c:1347      LDXI R0,[RP3+1]
.org 0x5E31
    LDI R1,0x00 ; main.c:1348      LDI R1,0
.org 0x5E34
    PUSH16 RP0 ; main.c:1349      PUSH16 RP0
.org 0x5E36
    LDI16 RP0,0x0002 ; main.c:1350      LDI16 RP0,0x0002
.org 0x5E3A
    PUSH16 RP0 ; main.c:1351      PUSH16 RP0
.org 0x5E3C
    LDI16 RP0,0x6E27 ; main.c:1352      LDI16 RP0,str_6
.org 0x5E40
    PUSH16 RP0 ; main.c:1353      PUSH16 RP0
.org 0x5E42
    CALL 0x0F94 ; main.c:1354      CALL c_61686E385F746578745F7772697465
.org 0x5E45
    ADJSP +8 ; main.c:1355      ADJSP +8
.org 0x5E47
    LDXI R0,[RP3+0] ; main.c:1356      LDXI R0,[RP3+0]
.org 0x5E4A
    LDI R1,0x00 ; main.c:1357      LDI R1,0
.org 0x5E4D
    LDI16 RP1,0x0013 ; main.c:1358      LDI16 RP1,0x0013
.org 0x5E51
    ADD16 RP0,RP1 ; main.c:1359      ADD16 RP0,RP1
.org 0x5E53
    PUSH16 RP0 ; main.c:1360      PUSH16 RP0
.org 0x5E55
    LDXI R0,[RP3+1] ; main.c:1361      LDXI R0,[RP3+1]
.org 0x5E58
    LDI R1,0x00 ; main.c:1362      LDI R1,0
.org 0x5E5B
    PUSH16 RP0 ; main.c:1363      PUSH16 RP0
.org 0x5E5D
    LDI16 RP0,0x0002 ; main.c:1364      LDI16 RP0,0x0002
.org 0x5E61
    PUSH16 RP0 ; main.c:1365      PUSH16 RP0
.org 0x5E63
    LDI16 RP0,0x6E29 ; main.c:1366      LDI16 RP0,str_7
.org 0x5E67
    PUSH16 RP0 ; main.c:1367      PUSH16 RP0
.org 0x5E69
    CALL 0x0F94 ; main.c:1368      CALL c_61686E385F746578745F7772697465
.org 0x5E6C
    ADJSP +8 ; main.c:1369      ADJSP +8
.org 0x5E6E
    LDXI R0,[RP3+1] ; main.c:1372      LDXI R0,[RP3+1]
.org 0x5E71
    LDI R1,0x00 ; main.c:1373      LDI R1,0
.org 0x5E74
    INC16 RP0 ; main.c:1374      INC16 RP0
.org 0x5E76
    LDI R1,0x00 ; main.c:1375      LDI R1,0
.org 0x5E79
    STXI [RP3+1],R0 ; main.c:1376      STXI [RP3+1],R0
.org 0x5E7C
    JR -102 ; main.c:1377      JR L_124
.org 0x5E7E
    LDI16 RP0,0x0000 ; main.c:1381      LDI16 RP0,0
.org 0x5E82
    LDI16 RP1,0x000E ; main.c:1383      LDI16 RP1,14
.org 0x5E86
    ADD16 RP3,RP1 ; main.c:1384      ADD16 RP3,RP1
.org 0x5E88
    RET ; main.c:1385      RET
.org 0x5E89
    LDI16 RP1,0x0014 ; main.c:1389      LDI16 RP1,20
.org 0x5E8D
    SUB16 RP3,RP1 ; main.c:1390      SUB16 RP3,RP1
.org 0x5E8F
    LDI16 RP1,0xA000 ; main.c:1391      LDI16 RP1,0xA000
.org 0x5E93
    CMP16 RP3,RP1 ; main.c:1392      CMP16 RP3,RP1
.org 0x5E95
    BHS +3 ; main.c:1393      BHS +3
.org 0x5E97
    JMP 0x6CFA ; main.c:1394      JMP __frame_fault
.org 0x5E9A
    LDI16 RP0,0x8833 ; main.c:1399      LDI16 RP0,c_636F756E7473
.org 0x5E9E
    LD R2,[0x8849] ; main.c:1400      LD R2,[c_616374697665]
.org 0x5EA2
    LDI R3,0x00 ; main.c:1401      LDI R3,0
.org 0x5EA5
    ADD16 RP1,RP1 ; main.c:1402      ADD16 RP1,RP1
.org 0x5EA7
    ADD16 RP0,RP1 ; main.c:1403      ADD16 RP0,RP1
.org 0x5EA9
    LDX16 RP0,[RP0] ; main.c:1404      LDX16 RP0,[RP0]
.org 0x5EAB
    OR R0,R1 ; main.c:1405      OR R0,R1
.org 0x5EAD
    LDI16 RP0,0x0000 ; main.c:1406      LDI16 RP0,0
.org 0x5EB1
    BNE +2 ; main.c:1407      BNE +2
.org 0x5EB3
    INC16 RP0 ; main.c:1408      INC16 RP0
.org 0x5EB5
    OR R0,R1 ; main.c:1409      OR R0,R1
.org 0x5EB7
    BNE +29 ; main.c:1410      BNE L_137
.org 0x5EB9
    LDI16 RP0,0x883F ; main.c:1412      LDI16 RP0,c_6469725F726573756C74
.org 0x5EBD
    LD R2,[0x8849] ; main.c:1413      LD R2,[c_616374697665]
.org 0x5EC1
    LDI R3,0x00 ; main.c:1414      LDI R3,0
.org 0x5EC4
    ADD16 RP1,RP1 ; main.c:1415      ADD16 RP1,RP1
.org 0x5EC6
    ADD16 RP0,RP1 ; main.c:1416      ADD16 RP0,RP1
.org 0x5EC8
    LDX16 RP0,[RP0] ; main.c:1417      LDX16 RP0,[RP0]
.org 0x5ECA
    OR R0,R1 ; main.c:1418      OR R0,R1
.org 0x5ECC
    LDI16 RP0,0x0000 ; main.c:1419      LDI16 RP0,0
.org 0x5ED0
    BEQ +2 ; main.c:1420      BEQ +2
.org 0x5ED2
    INC16 RP0 ; main.c:1421      INC16 RP0
.org 0x5ED4
    JR +4 ; main.c:1422      JR L_138
.org 0x5ED6
    LDI16 RP0,0x0001 ; main.c:1424      LDI16 RP0,1
.org 0x5EDA
    OR R0,R1 ; main.c:1426      OR R0,R1
.org 0x5EDC
    BNE +46 ; main.c:1427      BNE L_135
.org 0x5EDE
    LDI16 RP0,0x884A ; main.c:1429      LDI16 RP0,c_6465707468
.org 0x5EE2
    LD R2,[0x8849] ; main.c:1430      LD R2,[c_616374697665]
.org 0x5EE6
    LDI R3,0x00 ; main.c:1431      LDI R3,0
.org 0x5EE9
    ADD16 RP0,RP1 ; main.c:1432      ADD16 RP0,RP1
.org 0x5EEB
    LDX R0,[RP0] ; main.c:1433      LDX R0,[RP0]
.org 0x5EED
    LDI R1,0x00 ; main.c:1434      LDI R1,0
.org 0x5EF0
    LDI16 RP1,0x000F ; main.c:1435      LDI16 RP1,0x000F
.org 0x5EF4
    CMP16 RP0,RP1 ; main.c:1436      CMP16 RP0,RP1
.org 0x5EF6
    LDI16 RP0,0x0001 ; main.c:1437      LDI16 RP0,1
.org 0x5EFA
    BEQ +4 ; main.c:1438      BEQ +4
.org 0x5EFC
    LDI16 RP0,0x0000 ; main.c:1439      LDI16 RP0,0
.org 0x5F00
    OR R0,R1 ; main.c:1440      OR R0,R1
.org 0x5F02
    LDI16 RP0,0x0000 ; main.c:1441      LDI16 RP0,0
.org 0x5F06
    BEQ +2 ; main.c:1442      BEQ +2
.org 0x5F08
    INC16 RP0 ; main.c:1443      INC16 RP0
.org 0x5F0A
    JR +4 ; main.c:1444      JR L_136
.org 0x5F0C
    LDI16 RP0,0x0001 ; main.c:1446      LDI16 RP0,1
.org 0x5F10
    OR R0,R1 ; main.c:1448      OR R0,R1
.org 0x5F12
    BEQ +7 ; main.c:1449      BEQ L_133
.org 0x5F14
    LDI16 RP0,0x0000 ; main.c:1451      LDI16 RP0,0
.org 0x5F18
    JMP 0x610F ; main.c:1452      JMP L_128
.org 0x5F1B
    LD R0,[0x8849] ; main.c:1455      LD R0,[c_616374697665]
.org 0x5F1F
    LDI R1,0x00 ; main.c:1456      LDI R1,0
.org 0x5F22
    LDI R1,0x00 ; main.c:1457      LDI R1,0
.org 0x5F25
    PUSH16 RP0 ; main.c:1458      PUSH16 RP0
.org 0x5F27
    LDI16 RP0,0x8837 ; main.c:1459      LDI16 RP0,c_637572736F72
.org 0x5F2B
    LD R2,[0x8849] ; main.c:1460      LD R2,[c_616374697665]
.org 0x5F2F
    LDI R3,0x00 ; main.c:1461      LDI R3,0
.org 0x5F32
    ADD16 RP1,RP1 ; main.c:1462      ADD16 RP1,RP1
.org 0x5F34
    ADD16 RP0,RP1 ; main.c:1463      ADD16 RP0,RP1
.org 0x5F36
    LDX16 RP0,[RP0] ; main.c:1464      LDX16 RP0,[RP0]
.org 0x5F38
    PUSH16 RP0 ; main.c:1465      PUSH16 RP0
.org 0x5F3A
    LDI16 RP0,0x884E ; main.c:1466      LDI16 RP0,c_656E747279
.org 0x5F3E
    PUSH16 RP0 ; main.c:1467      PUSH16 RP0
.org 0x5F40
    CALL 0x3DB3 ; main.c:1468      CALL c_63616368655F72656164
.org 0x5F43
    ADJSP +6 ; main.c:1469      ADJSP +6
.org 0x5F45
    OR R0,R1 ; main.c:1470      OR R0,R1
.org 0x5F47
    BEQ +7 ; main.c:1471      BEQ L_139
.org 0x5F49
    LDI16 RP0,0x0000 ; main.c:1473      LDI16 RP0,0
.org 0x5F4D
    JMP 0x610F ; main.c:1474      JMP L_128
.org 0x5F50
    LDI16 RP0,0x884E ; main.c:1477      LDI16 RP0,c_656E747279
.org 0x5F54
    LDI16 RP1,0x000B ; main.c:1478      LDI16 RP1,0x000B
.org 0x5F58
    ADD16 RP0,RP1 ; main.c:1479      ADD16 RP0,RP1
.org 0x5F5A
    LDX R0,[RP0] ; main.c:1480      LDX R0,[RP0]
.org 0x5F5C
    LDI R1,0x00 ; main.c:1481      LDI R1,0
.org 0x5F5F
    ANDI R0,0x10 ; main.c:1482      ANDI R0,16
.org 0x5F62
    LDI R1,0x00 ; main.c:1483      LDI R1,0
.org 0x5F65
    OR R0,R1 ; main.c:1484      OR R0,R1
.org 0x5F67
    LDI16 RP0,0x0000 ; main.c:1485      LDI16 RP0,0
.org 0x5F6B
    BNE +2 ; main.c:1486      BNE +2
.org 0x5F6D
    INC16 RP0 ; main.c:1487      INC16 RP0
.org 0x5F6F
    OR R0,R1 ; main.c:1488      OR R0,R1
.org 0x5F71
    BEQ +7 ; main.c:1489      BEQ L_141
.org 0x5F73
    LDI16 RP0,0x0000 ; main.c:1491      LDI16 RP0,0
.org 0x5F77
    JMP 0x610F ; main.c:1492      JMP L_128
.org 0x5F7A
    LDI16 RP0,0x0008 ; main.c:1495      LDI16 RP0,8
.org 0x5F7E
    ADD16 RP0,RP3 ; main.c:1496      ADD16 RP0,RP3
.org 0x5F80
    PUSH16 RP0 ; main.c:1497      PUSH16 RP0
.org 0x5F82
    LDI16 RP0,0x884E ; main.c:1498      LDI16 RP0,c_656E747279
.org 0x5F86
    PUSH16 RP0 ; main.c:1499      PUSH16 RP0
.org 0x5F88
    CALL 0x2885 ; main.c:1500      CALL c_656E7472795F636C7573746572
.org 0x5F8B
    ADJSP +4 ; main.c:1501      ADJSP +4
.org 0x5F8D
    LDI16 RP0,0x0008 ; main.c:1502      LDI16 RP0,8
.org 0x5F91
    ADD16 RP0,RP3 ; main.c:1503      ADD16 RP0,RP3
.org 0x5F93
    MOV16 RP1,RP3 ; main.c:1504      MOV16 RP1,RP3
.org 0x5F95
    CALL 0x6D73 ; main.c:1505      CALL __os_copy4
.org 0x5F98
    MOV16 RP0,RP3 ; main.c:1506      MOV16 RP0,RP3
.org 0x5F9A
    LDI16 RP1,0x0008 ; main.c:1507      LDI16 RP1,8
.org 0x5F9E
    ADD16 RP1,RP3 ; main.c:1508      ADD16 RP1,RP3
.org 0x5FA0
    CALL 0x6D73 ; main.c:1509      CALL __os_copy4
.org 0x5FA3
    MOV16 RP0,RP1 ; main.c:1510      MOV16 RP0,RP1
.org 0x5FA5
    PUSH16 RP0 ; main.c:1511      PUSH16 RP0
.org 0x5FA7
    LDI16 RP0,0x0003 ; main.c:1512      LDI16 RP0,0x0003
.org 0x5FAB
    MOV16 RP2,RP0 ; main.c:1513      MOV16 RP2,RP0
.org 0x5FAD
    LDI16 RP0,0x000C ; main.c:1514      LDI16 RP0,12
.org 0x5FB1
    ADD16 RP0,RP3 ; main.c:1515      ADD16 RP0,RP3
.org 0x5FB3
    STX16 [RP0],RP2 ; main.c:1516      STX16 [RP0],RP2
.org 0x5FB5
    LDI16 RP1,0x0000 ; main.c:1517      LDI16 RP1,0
.org 0x5FB9
    TEST R5,R5 ; main.c:1518      TEST R5,R5
.org 0x5FBB
    BPL +4 ; main.c:1519      BPL +4
.org 0x5FBD
    LDI16 RP1,0xFFFF ; main.c:1520      LDI16 RP1,65535
.org 0x5FC1
    STXI16 [RP0+2],RP1 ; main.c:1521      STXI16 [RP0+2],RP1
.org 0x5FC4
    MOV16 RP1,RP0 ; main.c:1522      MOV16 RP1,RP0
.org 0x5FC6
    POP16 RP0 ; main.c:1523      POP16 RP0
.org 0x5FC8
    PUSH16 RP3 ; main.c:1524      PUSH16 RP3
.org 0x5FCA
    LDXI16 RP2,[RP0+2] ; main.c:1525      LDXI16 RP2,[RP0+2]
.org 0x5FCD
    LDXI16 RP3,[RP1+2] ; main.c:1526      LDXI16 RP3,[RP1+2]
.org 0x5FD0
    CMP16 RP2,RP3 ; main.c:1527      CMP16 RP2,RP3
.org 0x5FD2
    BLO +16 ; main.c:1528      BLO L_147
.org 0x5FD4
    BNE +20 ; main.c:1529      BNE L_148
.org 0x5FD6
    LDXI16 RP2,[RP0+0] ; main.c:1530      LDXI16 RP2,[RP0+0]
.org 0x5FD9
    LDXI16 RP3,[RP1+0] ; main.c:1531      LDXI16 RP3,[RP1+0]
.org 0x5FDC
    CMP16 RP2,RP3 ; main.c:1532      CMP16 RP2,RP3
.org 0x5FDE
    BLO +4 ; main.c:1533      BLO L_147
.org 0x5FE0
    BNE +8 ; main.c:1534      BNE L_148
.org 0x5FE2
    JR +12 ; main.c:1535      JR L_149
.org 0x5FE4
    LDI16 RP0,0x0001 ; main.c:1537      LDI16 RP0,1
.org 0x5FE8
    JR +10 ; main.c:1538      JR L_150
.org 0x5FEA
    LDI16 RP0,0x0000 ; main.c:1540      LDI16 RP0,0
.org 0x5FEE
    JR +4 ; main.c:1541      JR L_150
.org 0x5FF0
    LDI16 RP0,0x0000 ; main.c:1543      LDI16 RP0,0
.org 0x5FF4
    POP16 RP3 ; main.c:1545      POP16 RP3
.org 0x5FF6
    OR R0,R1 ; main.c:1546      OR R0,R1
.org 0x5FF8
    BNE +50 ; main.c:1547      BNE L_145
.org 0x5FFA
    MOV16 RP0,RP3 ; main.c:1549      MOV16 RP0,RP3
.org 0x5FFC
    LDI16 RP1,0x0010 ; main.c:1550      LDI16 RP1,16
.org 0x6000
    ADD16 RP1,RP3 ; main.c:1551      ADD16 RP1,RP3
.org 0x6002
    CALL 0x6D73 ; main.c:1552      CALL __os_copy4
.org 0x6005
    MOV16 RP0,RP1 ; main.c:1553      MOV16 RP0,RP1
.org 0x6007
    LDXI16 RP1,[RP0+0] ; main.c:1554      LDXI16 RP1,[RP0+0]
.org 0x600A
    PUSH16 RP1 ; main.c:1555      PUSH16 RP1
.org 0x600C
    LDXI16 RP1,[RP0+2] ; main.c:1556      LDXI16 RP1,[RP0+2]
.org 0x600F
    PUSH16 RP1 ; main.c:1557      PUSH16 RP1
.org 0x6011
    CALL 0x2BF6 ; main.c:1558      CALL c_6C6567616C
.org 0x6014
    ADJSP +4 ; main.c:1559      ADJSP +4
.org 0x6016
    OR R0,R1 ; main.c:1560      OR R0,R1
.org 0x6018
    LDI16 RP0,0x0000 ; main.c:1561      LDI16 RP0,0
.org 0x601C
    BNE +2 ; main.c:1562      BNE +2
.org 0x601E
    INC16 RP0 ; main.c:1563      INC16 RP0
.org 0x6020
    OR R0,R1 ; main.c:1564      OR R0,R1
.org 0x6022
    LDI16 RP0,0x0000 ; main.c:1565      LDI16 RP0,0
.org 0x6026
    BEQ +2 ; main.c:1566      BEQ +2
.org 0x6028
    INC16 RP0 ; main.c:1567      INC16 RP0
.org 0x602A
    JR +4 ; main.c:1568      JR L_146
.org 0x602C
    LDI16 RP0,0x0001 ; main.c:1570      LDI16 RP0,1
.org 0x6030
    OR R0,R1 ; main.c:1572      OR R0,R1
.org 0x6032
    BEQ +7 ; main.c:1573      BEQ L_143
.org 0x6034
    LDI16 RP0,0x0000 ; main.c:1575      LDI16 RP0,0
.org 0x6038
    JMP 0x610F ; main.c:1576      JMP L_128
.org 0x603B
    LDI16 RP0,0x884A ; main.c:1579      LDI16 RP0,c_6465707468
.org 0x603F
    LD R2,[0x8849] ; main.c:1580      LD R2,[c_616374697665]
.org 0x6043
    LDI R3,0x00 ; main.c:1581      LDI R3,0
.org 0x6046
    ADD16 RP0,RP1 ; main.c:1582      ADD16 RP0,RP1
.org 0x6048
    PUSH16 RP0 ; main.c:1583      PUSH16 RP0
.org 0x604A
    LDX R0,[RP0] ; main.c:1584      LDX R0,[RP0]
.org 0x604C
    LDI R1,0x00 ; main.c:1585      LDI R1,0
.org 0x604F
    INC16 RP0 ; main.c:1586      INC16 RP0
.org 0x6051
    LDI R1,0x00 ; main.c:1587      LDI R1,0
.org 0x6054
    POP16 RP1 ; main.c:1588      POP16 RP1
.org 0x6056
    STX [RP1],R0 ; main.c:1589      STX [RP1],R0
.org 0x6058
    LDI16 RP0,0x888E ; main.c:1590      LDI16 RP0,c_7061746873
.org 0x605C
    PUSH16 RP0 ; main.c:1591      PUSH16 RP0
.org 0x605E
    LD R0,[0x8849] ; main.c:1592      LD R0,[c_616374697665]
.org 0x6062
    LDI R1,0x00 ; main.c:1593      LDI R1,0
.org 0x6065
    LDI R2,0x04 ; main.c:1594      LDI R2,4
.org 0x6068
    SHL R0 ; main.c:1596      SHL R0
.org 0x606A
    RCL R1 ; main.c:1597      RCL R1
.org 0x606C
    DEC R2 ; main.c:1598      DEC R2
.org 0x606E
    BNE -8 ; main.c:1599      BNE L_151
.org 0x6070
    PUSH16 RP0 ; main.c:1600      PUSH16 RP0
.org 0x6072
    LDI16 RP0,0x884A ; main.c:1601      LDI16 RP0,c_6465707468
.org 0x6076
    LD R2,[0x8849] ; main.c:1602      LD R2,[c_616374697665]
.org 0x607A
    LDI R3,0x00 ; main.c:1603      LDI R3,0
.org 0x607D
    ADD16 RP0,RP1 ; main.c:1604      ADD16 RP0,RP1
.org 0x607F
    LDX R0,[RP0] ; main.c:1605      LDX R0,[RP0]
.org 0x6081
    LDI R1,0x00 ; main.c:1606      LDI R1,0
.org 0x6084
    MOV16 RP1,RP0 ; main.c:1607      MOV16 RP1,RP0
.org 0x6086
    POP16 RP0 ; main.c:1608      POP16 RP0
.org 0x6088
    ADD16 RP0,RP1 ; main.c:1609      ADD16 RP0,RP1
.org 0x608A
    MOV16 RP1,RP0 ; main.c:1610      MOV16 RP1,RP0
.org 0x608C
    POP16 RP0 ; main.c:1611      POP16 RP0
.org 0x608E
    ADD16 RP1,RP1 ; main.c:1612      ADD16 RP1,RP1
.org 0x6090
    ADD16 RP1,RP1 ; main.c:1613      ADD16 RP1,RP1
.org 0x6092
    ADD16 RP0,RP1 ; main.c:1614      ADD16 RP0,RP1
.org 0x6094
    PUSH16 RP0 ; main.c:1615      PUSH16 RP0
.org 0x6096
    MOV16 RP0,RP3 ; main.c:1616      MOV16 RP0,RP3
.org 0x6098
    LDI16 RP1,0x0008 ; main.c:1617      LDI16 RP1,8
.org 0x609C
    ADD16 RP1,RP3 ; main.c:1618      ADD16 RP1,RP3
.org 0x609E
    CALL 0x6D73 ; main.c:1619      CALL __os_copy4
.org 0x60A1
    MOV16 RP0,RP1 ; main.c:1620      MOV16 RP0,RP1
.org 0x60A3
    POP16 RP1 ; main.c:1621      POP16 RP1
.org 0x60A5
    CALL 0x6D73 ; main.c:1622      CALL __os_copy4
.org 0x60A8
    LDI16 RP0,0x8916 ; main.c:1624      LDI16 RP0,c_706174685F6E616D6573
.org 0x60AC
    PUSH16 RP0 ; main.c:1625      PUSH16 RP0
.org 0x60AE
    LD R0,[0x8849] ; main.c:1626      LD R0,[c_616374697665]
.org 0x60B2
    LDI R1,0x00 ; main.c:1627      LDI R1,0
.org 0x60B5
    LDI R2,0x04 ; main.c:1628      LDI R2,4
.org 0x60B8
    SHL R0 ; main.c:1630      SHL R0
.org 0x60BA
    RCL R1 ; main.c:1631      RCL R1
.org 0x60BC
    DEC R2 ; main.c:1632      DEC R2
.org 0x60BE
    BNE -8 ; main.c:1633      BNE L_152
.org 0x60C0
    PUSH16 RP0 ; main.c:1634      PUSH16 RP0
.org 0x60C2
    LDI16 RP0,0x884A ; main.c:1635      LDI16 RP0,c_6465707468
.org 0x60C6
    LD R2,[0x8849] ; main.c:1636      LD R2,[c_616374697665]
.org 0x60CA
    LDI R3,0x00 ; main.c:1637      LDI R3,0
.org 0x60CD
    ADD16 RP0,RP1 ; main.c:1638      ADD16 RP0,RP1
.org 0x60CF
    LDX R0,[RP0] ; main.c:1639      LDX R0,[RP0]
.org 0x60D1
    LDI R1,0x00 ; main.c:1640      LDI R1,0
.org 0x60D4
    MOV16 RP1,RP0 ; main.c:1641      MOV16 RP1,RP0
.org 0x60D6
    POP16 RP0 ; main.c:1642      POP16 RP0
.org 0x60D8
    ADD16 RP0,RP1 ; main.c:1643      ADD16 RP0,RP1
.org 0x60DA
    LDI16 RP1,0x000D ; main.c:1644      LDI16 RP1,0x000D
.org 0x60DE
    CALL 0x6CFD ; main.c:1645      CALL __mul
.org 0x60E1
    MOV16 RP1,RP0 ; main.c:1646      MOV16 RP1,RP0
.org 0x60E3
    POP16 RP0 ; main.c:1647      POP16 RP0
.org 0x60E5
    ADD16 RP0,RP1 ; main.c:1648      ADD16 RP0,RP1
.org 0x60E7
    STXI16 [RP3+4],RP0 ; main.c:1649      STXI16 [RP3+4],RP0
.org 0x60EA
    LDI16 RP0,0x884E ; main.c:1650      LDI16 RP0,c_656E747279
.org 0x60EE
    PUSH16 RP0 ; main.c:1651      PUSH16 RP0
.org 0x60F0
    LDXI16 RP0,[RP3+4] ; main.c:1652      LDXI16 RP0,[RP3+4]
.org 0x60F3
    PUSH16 RP0 ; main.c:1653      PUSH16 RP0
.org 0x60F5
    CALL 0x7190 ; main.c:1654      CALL c_646973706C61795F6E616D65
.org 0x60F8
    ADJSP +4 ; main.c:1655      ADJSP +4
.org 0x60FA
    LD R0,[0x8849] ; main.c:1656      LD R0,[c_616374697665]
.org 0x60FE
    LDI R1,0x00 ; main.c:1657      LDI R1,0
.org 0x6101
    LDI R1,0x00 ; main.c:1658      LDI R1,0
.org 0x6104
    PUSH16 RP0 ; main.c:1659      PUSH16 RP0
.org 0x6106
    CALL 0x71A4 ; main.c:1660      CALL c_72656672657368
.org 0x6109
    ADJSP +2 ; main.c:1661      ADJSP +2
.org 0x610B
    LDI16 RP0,0x0000 ; main.c:1663      LDI16 RP0,0
.org 0x610F
    LDI16 RP1,0x0014 ; main.c:1665      LDI16 RP1,20
.org 0x6113
    ADD16 RP3,RP1 ; main.c:1666      ADD16 RP3,RP1
.org 0x6115
    RET ; main.c:1667      RET
.org 0x6116
    LDI16 RP1,0x0008 ; main.c:1671      LDI16 RP1,8
.org 0x611A
    SUB16 RP3,RP1 ; main.c:1672      SUB16 RP3,RP1
.org 0x611C
    LDI16 RP1,0xA000 ; main.c:1673      LDI16 RP1,0xA000
.org 0x6120
    CMP16 RP3,RP1 ; main.c:1674      CMP16 RP3,RP1
.org 0x6122
    BHS +3 ; main.c:1675      BHS +3
.org 0x6124
    JMP 0x6CFA ; main.c:1676      JMP __frame_fault
.org 0x6127
    LDI16 RP0,0x0000 ; main.c:1678      LDI16 RP0,0x0000
.org 0x612B
    LDI R1,0x00 ; main.c:1679      LDI R1,0
.org 0x612E
    PUSH16 RP0 ; main.c:1680      PUSH16 RP0
.org 0x6130
    CALL 0x723A ; main.c:1681      CALL c_647261775F70616E656C
.org 0x6133
    ADJSP +2 ; main.c:1682      ADJSP +2
.org 0x6135
    LDI16 RP0,0x0001 ; main.c:1683      LDI16 RP0,0x0001
.org 0x6139
    LDI R1,0x00 ; main.c:1684      LDI R1,0
.org 0x613C
    PUSH16 RP0 ; main.c:1685      PUSH16 RP0
.org 0x613E
    CALL 0x723A ; main.c:1686      CALL c_647261775F70616E656C
.org 0x6141
    ADJSP +2 ; main.c:1687      ADJSP +2
.org 0x6143
    CALL 0x7212 ; main.c:1688      CALL c_647261775F737461747573
.org 0x6146
    LDI16 RP0,0x0000 ; main.c:1690      LDI16 RP0,0
.org 0x614A
    LDI16 RP1,0x0008 ; main.c:1692      LDI16 RP1,8
.org 0x614E
    ADD16 RP3,RP1 ; main.c:1693      ADD16 RP3,RP1
.org 0x6150
    RET ; main.c:1694      RET
.org 0x6151
    LDI16 RP1,0x000C ; main.c:1698      LDI16 RP1,12
.org 0x6155
    SUB16 RP3,RP1 ; main.c:1699      SUB16 RP3,RP1
.org 0x6157
    LDI16 RP1,0xA000 ; main.c:1700      LDI16 RP1,0xA000
.org 0x615B
    CMP16 RP3,RP1 ; main.c:1701      CMP16 RP3,RP1
.org 0x615D
    BHS +3 ; main.c:1702      BHS +3
.org 0x615F
    JMP 0x6CFA ; main.c:1703      JMP __frame_fault
.org 0x6162
    CALL 0x0F91 ; main.c:1708      CALL c_61686E385F746578745F7265736574
.org 0x6165
    CALL 0x5CB5 ; main.c:1709      CALL fn_theme_105
.org 0x6168
    CALL 0x5B7C ; main.c:1710      CALL c_6368726F6D65
.org 0x616B
    CALL 0x1C63 ; main.c:1712      CALL c_6469736B5F6D6F756E74
.org 0x616E
    ST16 [0x8ADF],RP0 ; main.c:1713      ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
.org 0x6172
    LD16 RP0,[0x8ADF] ; main.c:1715      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x6176
    OR R0,R1 ; main.c:1716      OR R0,R1
.org 0x6178
    LDI16 RP0,0x0000 ; main.c:1717      LDI16 RP0,0
.org 0x617C
    BNE +2 ; main.c:1718      BNE +2
.org 0x617E
    INC16 RP0 ; main.c:1719      INC16 RP0
.org 0x6180
    OR R0,R1 ; main.c:1720      OR R0,R1
.org 0x6182
    BEQ +31 ; main.c:1721      BEQ L_163
.org 0x6184
    CALL 0x0F8B ; main.c:1723      CALL c_61686E385F62616E6B5F636F756E74
.org 0x6187
    LDI16 RP1,0x0078 ; main.c:1724      LDI16 RP1,0x0078
.org 0x618B
    CMP16 RP0,RP1 ; main.c:1725      CMP16 RP0,RP1
.org 0x618D
    LDI16 RP0,0x0001 ; main.c:1726      LDI16 RP0,1
.org 0x6191
    BLO +4 ; main.c:1727      BLO +4
.org 0x6193
    LDI16 RP0,0x0000 ; main.c:1728      LDI16 RP0,0
.org 0x6197
    OR R0,R1 ; main.c:1729      OR R0,R1
.org 0x6199
    LDI16 RP0,0x0000 ; main.c:1730      LDI16 RP0,0
.org 0x619D
    BEQ +2 ; main.c:1731      BEQ +2
.org 0x619F
    INC16 RP0 ; main.c:1732      INC16 RP0
.org 0x61A1
    JR +4 ; main.c:1733      JR L_164
.org 0x61A3
    LDI16 RP0,0x0000 ; main.c:1735      LDI16 RP0,0
.org 0x61A7
    OR R0,R1 ; main.c:1737      OR R0,R1
.org 0x61A9
    BEQ +8 ; main.c:1738      BEQ L_161
.org 0x61AB
    LDI16 RP0,0x7209 ; main.c:1740      LDI16 RP0,0x7209
.org 0x61AF
    ST16 [0x8ADF],RP0 ; main.c:1741      ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
.org 0x61B3
    LD16 RP0,[0x8ADF] ; main.c:1744      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x61B7
    OR R0,R1 ; main.c:1745      OR R0,R1
.org 0x61B9
    BEQ +20 ; main.c:1746      BEQ L_165
.org 0x61BB
    LDI16 RP0,0x6EA6 ; main.c:1748      LDI16 RP0,str_11
.org 0x61BF
    PUSH16 RP0 ; main.c:1749      PUSH16 RP0
.org 0x61C1
    LD16 RP0,[0x8ADF] ; main.c:1750      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x61C5
    PUSH16 RP0 ; main.c:1751      PUSH16 RP0
.org 0x61C7
    CALL 0x5A38 ; main.c:1752      CALL c_7365745F737461747573
.org 0x61CA
    ADJSP +4 ; main.c:1753      ADJSP +4
.org 0x61CC
    JMP 0x63CD ; main.c:1755      JMP L_166
.org 0x61CF
    CALL 0x724E ; main.c:1760      CALL c_6C6F61645F73657474696E6773
.org 0x61D2
    LDI16 RP0,0x888E ; main.c:1761      LDI16 RP0,c_7061746873
.org 0x61D6
    PUSH16 RP0 ; main.c:1762      PUSH16 RP0
.org 0x61D8
    LDI16 RP0,0x0002 ; main.c:1763      LDI16 RP0,0x0002
.org 0x61DC
    MOV16 RP2,RP0 ; main.c:1764      MOV16 RP2,RP0
.org 0x61DE
    LDI16 RP0,0x0008 ; main.c:1765      LDI16 RP0,8
.org 0x61E2
    ADD16 RP0,RP3 ; main.c:1766      ADD16 RP0,RP3
.org 0x61E4
    STX16 [RP0],RP2 ; main.c:1767      STX16 [RP0],RP2
.org 0x61E6
    LDI16 RP1,0x0000 ; main.c:1768      LDI16 RP1,0
.org 0x61EA
    TEST R5,R5 ; main.c:1769      TEST R5,R5
.org 0x61EC
    BPL +4 ; main.c:1770      BPL +4
.org 0x61EE
    LDI16 RP1,0xFFFF ; main.c:1771      LDI16 RP1,65535
.org 0x61F2
    STXI16 [RP0+2],RP1 ; main.c:1772      STXI16 [RP0+2],RP1
.org 0x61F5
    POP16 RP1 ; main.c:1773      POP16 RP1
.org 0x61F7
    CALL 0x6D73 ; main.c:1774      CALL __os_copy4
.org 0x61FA
    LDI16 RP0,0x888E ; main.c:1775      LDI16 RP0,c_7061746873
.org 0x61FE
    LDI16 RP1,0x0040 ; main.c:1776      LDI16 RP1,0x0040
.org 0x6202
    ADD16 RP0,RP1 ; main.c:1777      ADD16 RP0,RP1
.org 0x6204
    PUSH16 RP0 ; main.c:1778      PUSH16 RP0
.org 0x6206
    LDI16 RP0,0x0002 ; main.c:1779      LDI16 RP0,0x0002
.org 0x620A
    MOV16 RP2,RP0 ; main.c:1780      MOV16 RP2,RP0
.org 0x620C
    LDI16 RP0,0x0008 ; main.c:1781      LDI16 RP0,8
.org 0x6210
    ADD16 RP0,RP3 ; main.c:1782      ADD16 RP0,RP3
.org 0x6212
    STX16 [RP0],RP2 ; main.c:1783      STX16 [RP0],RP2
.org 0x6214
    LDI16 RP1,0x0000 ; main.c:1784      LDI16 RP1,0
.org 0x6218
    TEST R5,R5 ; main.c:1785      TEST R5,R5
.org 0x621A
    BPL +4 ; main.c:1786      BPL +4
.org 0x621C
    LDI16 RP1,0xFFFF ; main.c:1787      LDI16 RP1,65535
.org 0x6220
    STXI16 [RP0+2],RP1 ; main.c:1788      STXI16 [RP0+2],RP1
.org 0x6223
    POP16 RP1 ; main.c:1789      POP16 RP1
.org 0x6225
    CALL 0x6D73 ; main.c:1790      CALL __os_copy4
.org 0x6228
    CALL 0x7262 ; main.c:1792      CALL c_6D61696C626F785F72656164
.org 0x622B
    OR R0,R1 ; main.c:1793      OR R0,R1
.org 0x622D
    BEQ +35 ; main.c:1794      BEQ L_173
.org 0x622F
    LD R0,[0x8832] ; main.c:1796      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x6233
    LDI R1,0x00 ; main.c:1797      LDI R1,0
.org 0x6236
    LDI16 RP1,0x0000 ; main.c:1798      LDI16 RP1,0x0000
.org 0x623A
    CMP16 RP0,RP1 ; main.c:1799      CMP16 RP0,RP1
.org 0x623C
    LDI16 RP0,0x0001 ; main.c:1800      LDI16 RP0,1
.org 0x6240
    BEQ +4 ; main.c:1801      BEQ +4
.org 0x6242
    LDI16 RP0,0x0000 ; main.c:1802      LDI16 RP0,0
.org 0x6246
    OR R0,R1 ; main.c:1803      OR R0,R1
.org 0x6248
    LDI16 RP0,0x0000 ; main.c:1804      LDI16 RP0,0
.org 0x624C
    BEQ +2 ; main.c:1805      BEQ +2
.org 0x624E
    INC16 RP0 ; main.c:1806      INC16 RP0
.org 0x6250
    JR +4 ; main.c:1807      JR L_174
.org 0x6252
    LDI16 RP0,0x0000 ; main.c:1809      LDI16 RP0,0
.org 0x6256
    OR R0,R1 ; main.c:1811      OR R0,R1
.org 0x6258
    BNE +3 ; main.c:1812      BNE +3
.org 0x625A
    JMP 0x6331 ; main.c:1813      JMP L_171
.org 0x625D
    LDI16 RP0,0x8837 ; main.c:1814      LDI16 RP0,c_637572736F72
.org 0x6261
    LDX16 RP0,[RP0] ; main.c:1815      LDX16 RP0,[RP0]
.org 0x6263
    STXI16 [RP3+3],RP0 ; main.c:1816      STXI16 [RP3+3],RP0
.org 0x6266
    LDI16 RP0,0x8837 ; main.c:1817      LDI16 RP0,c_637572736F72
.org 0x626A
    INC16 RP0 ; main.c:1818      INC16 RP0
.org 0x626C
    INC16 RP0 ; main.c:1819      INC16 RP0
.org 0x626E
    LDX16 RP0,[RP0] ; main.c:1820      LDX16 RP0,[RP0]
.org 0x6270
    STXI16 [RP3+5],RP0 ; main.c:1821      STXI16 [RP3+5],RP0
.org 0x6273
    CALL 0x529A ; main.c:1822      CALL c_6D61696C626F785F636C656172
.org 0x6276
    LDI16 RP0,0x0000 ; main.c:1823      LDI16 RP0,0x0000
.org 0x627A
    LDI R1,0x00 ; main.c:1824      LDI R1,0
.org 0x627D
    PUSH16 RP0 ; main.c:1825      PUSH16 RP0
.org 0x627F
    CALL 0x71A4 ; main.c:1826      CALL c_72656672657368
.org 0x6282
    ADJSP +2 ; main.c:1827      ADJSP +2
.org 0x6284
    LDI16 RP0,0x0001 ; main.c:1828      LDI16 RP0,0x0001
.org 0x6288
    LDI R1,0x00 ; main.c:1829      LDI R1,0
.org 0x628B
    PUSH16 RP0 ; main.c:1830      PUSH16 RP0
.org 0x628D
    CALL 0x71A4 ; main.c:1831      CALL c_72656672657368
.org 0x6290
    ADJSP +2 ; main.c:1832      ADJSP +2
.org 0x6292
    LDXI16 RP0,[RP3+3] ; main.c:1833      LDXI16 RP0,[RP3+3]
.org 0x6295
    PUSH16 RP0 ; main.c:1834      PUSH16 RP0
.org 0x6297
    LDI16 RP0,0x8833 ; main.c:1835      LDI16 RP0,c_636F756E7473
.org 0x629B
    LDX16 RP0,[RP0] ; main.c:1836      LDX16 RP0,[RP0]
.org 0x629D
    MOV16 RP1,RP0 ; main.c:1837      MOV16 RP1,RP0
.org 0x629F
    POP16 RP0 ; main.c:1838      POP16 RP0
.org 0x62A1
    CMP16 RP0,RP1 ; main.c:1839      CMP16 RP0,RP1
.org 0x62A3
    BHS +13 ; main.c:1840      BHS L_176
.org 0x62A5
    LDI16 RP0,0x8837 ; main.c:1842      LDI16 RP0,c_637572736F72
.org 0x62A9
    PUSH16 RP0 ; main.c:1843      PUSH16 RP0
.org 0x62AB
    LDXI16 RP0,[RP3+3] ; main.c:1844      LDXI16 RP0,[RP3+3]
.org 0x62AE
    POP16 RP1 ; main.c:1845      POP16 RP1
.org 0x62B0
    STX16 [RP1],RP0 ; main.c:1846      STX16 [RP1],RP0
.org 0x62B2
    LDXI16 RP0,[RP3+5] ; main.c:1848      LDXI16 RP0,[RP3+5]
.org 0x62B5
    PUSH16 RP0 ; main.c:1849      PUSH16 RP0
.org 0x62B7
    LDI16 RP0,0x8833 ; main.c:1850      LDI16 RP0,c_636F756E7473
.org 0x62BB
    INC16 RP0 ; main.c:1851      INC16 RP0
.org 0x62BD
    INC16 RP0 ; main.c:1852      INC16 RP0
.org 0x62BF
    LDX16 RP0,[RP0] ; main.c:1853      LDX16 RP0,[RP0]
.org 0x62C1
    MOV16 RP1,RP0 ; main.c:1854      MOV16 RP1,RP0
.org 0x62C3
    POP16 RP0 ; main.c:1855      POP16 RP0
.org 0x62C5
    CMP16 RP0,RP1 ; main.c:1856      CMP16 RP0,RP1
.org 0x62C7
    BHS +17 ; main.c:1857      BHS L_178
.org 0x62C9
    LDI16 RP0,0x8837 ; main.c:1859      LDI16 RP0,c_637572736F72
.org 0x62CD
    INC16 RP0 ; main.c:1860      INC16 RP0
.org 0x62CF
    INC16 RP0 ; main.c:1861      INC16 RP0
.org 0x62D1
    PUSH16 RP0 ; main.c:1862      PUSH16 RP0
.org 0x62D3
    LDXI16 RP0,[RP3+5] ; main.c:1863      LDXI16 RP0,[RP3+5]
.org 0x62D6
    POP16 RP1 ; main.c:1864      POP16 RP1
.org 0x62D8
    STX16 [RP1],RP0 ; main.c:1865      STX16 [RP1],RP0
.org 0x62DA
    LDI16 RP0,0x8837 ; main.c:1867      LDI16 RP0,c_637572736F72
.org 0x62DE
    LDX16 RP0,[RP0] ; main.c:1868      LDX16 RP0,[RP0]
.org 0x62E0
    LDI16 RP1,0x0014 ; main.c:1869      LDI16 RP1,0x0014
.org 0x62E4
    CMP16 RP0,RP1 ; main.c:1870      CMP16 RP0,RP1
.org 0x62E6
    BLO +22 ; main.c:1871      BLO L_180
.org 0x62E8
    LDI16 RP0,0x883B ; main.c:1873      LDI16 RP0,c_746F70
.org 0x62EC
    PUSH16 RP0 ; main.c:1874      PUSH16 RP0
.org 0x62EE
    LDI16 RP0,0x8837 ; main.c:1875      LDI16 RP0,c_637572736F72
.org 0x62F2
    LDX16 RP0,[RP0] ; main.c:1876      LDX16 RP0,[RP0]
.org 0x62F4
    LDI16 RP1,0x0013 ; main.c:1877      LDI16 RP1,0x0013
.org 0x62F8
    SUB16 RP0,RP1 ; main.c:1878      SUB16 RP0,RP1
.org 0x62FA
    POP16 RP1 ; main.c:1879      POP16 RP1
.org 0x62FC
    STX16 [RP1],RP0 ; main.c:1880      STX16 [RP1],RP0
.org 0x62FE
    LDI16 RP0,0x8837 ; main.c:1882      LDI16 RP0,c_637572736F72
.org 0x6302
    INC16 RP0 ; main.c:1883      INC16 RP0
.org 0x6304
    INC16 RP0 ; main.c:1884      INC16 RP0
.org 0x6306
    LDX16 RP0,[RP0] ; main.c:1885      LDX16 RP0,[RP0]
.org 0x6308
    LDI16 RP1,0x0014 ; main.c:1886      LDI16 RP1,0x0014
.org 0x630C
    CMP16 RP0,RP1 ; main.c:1887      CMP16 RP0,RP1
.org 0x630E
    BLO +30 ; main.c:1888      BLO L_182
.org 0x6310
    LDI16 RP0,0x883B ; main.c:1890      LDI16 RP0,c_746F70
.org 0x6314
    INC16 RP0 ; main.c:1891      INC16 RP0
.org 0x6316
    INC16 RP0 ; main.c:1892      INC16 RP0
.org 0x6318
    PUSH16 RP0 ; main.c:1893      PUSH16 RP0
.org 0x631A
    LDI16 RP0,0x8837 ; main.c:1894      LDI16 RP0,c_637572736F72
.org 0x631E
    INC16 RP0 ; main.c:1895      INC16 RP0
.org 0x6320
    INC16 RP0 ; main.c:1896      INC16 RP0
.org 0x6322
    LDX16 RP0,[RP0] ; main.c:1897      LDX16 RP0,[RP0]
.org 0x6324
    LDI16 RP1,0x0013 ; main.c:1898      LDI16 RP1,0x0013
.org 0x6328
    SUB16 RP0,RP1 ; main.c:1899      SUB16 RP0,RP1
.org 0x632A
    POP16 RP1 ; main.c:1900      POP16 RP1
.org 0x632C
    STX16 [RP1],RP0 ; main.c:1901      STX16 [RP1],RP0
.org 0x632E
    JMP 0x63CA ; main.c:1904      JMP L_172
.org 0x6331
    CALL 0x529A ; main.c:1907      CALL c_6D61696C626F785F636C656172
.org 0x6334
    LDI16 RP0,0x888E ; main.c:1908      LDI16 RP0,c_7061746873
.org 0x6338
    PUSH16 RP0 ; main.c:1909      PUSH16 RP0
.org 0x633A
    LDI16 RP0,0x0002 ; main.c:1910      LDI16 RP0,0x0002
.org 0x633E
    MOV16 RP2,RP0 ; main.c:1911      MOV16 RP2,RP0
.org 0x6340
    LDI16 RP0,0x0008 ; main.c:1912      LDI16 RP0,8
.org 0x6344
    ADD16 RP0,RP3 ; main.c:1913      ADD16 RP0,RP3
.org 0x6346
    STX16 [RP0],RP2 ; main.c:1914      STX16 [RP0],RP2
.org 0x6348
    LDI16 RP1,0x0000 ; main.c:1915      LDI16 RP1,0
.org 0x634C
    TEST R5,R5 ; main.c:1916      TEST R5,R5
.org 0x634E
    BPL +4 ; main.c:1917      BPL +4
.org 0x6350
    LDI16 RP1,0xFFFF ; main.c:1918      LDI16 RP1,65535
.org 0x6354
    STXI16 [RP0+2],RP1 ; main.c:1919      STXI16 [RP0+2],RP1
.org 0x6357
    POP16 RP1 ; main.c:1920      POP16 RP1
.org 0x6359
    CALL 0x6D73 ; main.c:1921      CALL __os_copy4
.org 0x635C
    LDI16 RP0,0x888E ; main.c:1922      LDI16 RP0,c_7061746873
.org 0x6360
    LDI16 RP1,0x0040 ; main.c:1923      LDI16 RP1,0x0040
.org 0x6364
    ADD16 RP0,RP1 ; main.c:1924      ADD16 RP0,RP1
.org 0x6366
    PUSH16 RP0 ; main.c:1925      PUSH16 RP0
.org 0x6368
    LDI16 RP0,0x0002 ; main.c:1926      LDI16 RP0,0x0002
.org 0x636C
    MOV16 RP2,RP0 ; main.c:1927      MOV16 RP2,RP0
.org 0x636E
    LDI16 RP0,0x0008 ; main.c:1928      LDI16 RP0,8
.org 0x6372
    ADD16 RP0,RP3 ; main.c:1929      ADD16 RP0,RP3
.org 0x6374
    STX16 [RP0],RP2 ; main.c:1930      STX16 [RP0],RP2
.org 0x6376
    LDI16 RP1,0x0000 ; main.c:1931      LDI16 RP1,0
.org 0x637A
    TEST R5,R5 ; main.c:1932      TEST R5,R5
.org 0x637C
    BPL +4 ; main.c:1933      BPL +4
.org 0x637E
    LDI16 RP1,0xFFFF ; main.c:1934      LDI16 RP1,65535
.org 0x6382
    STXI16 [RP0+2],RP1 ; main.c:1935      STXI16 [RP0+2],RP1
.org 0x6385
    POP16 RP1 ; main.c:1936      POP16 RP1
.org 0x6387
    CALL 0x6D73 ; main.c:1937      CALL __os_copy4
.org 0x638A
    LDI16 RP0,0x884A ; main.c:1938      LDI16 RP0,c_6465707468
.org 0x638E
    PUSH16 RP0 ; main.c:1939      PUSH16 RP0
.org 0x6390
    LDI16 RP0,0x0000 ; main.c:1940      LDI16 RP0,0x0000
.org 0x6394
    LDI R1,0x00 ; main.c:1941      LDI R1,0
.org 0x6397
    POP16 RP1 ; main.c:1942      POP16 RP1
.org 0x6399
    STX [RP1],R0 ; main.c:1943      STX [RP1],R0
.org 0x639B
    LDI16 RP0,0x884A ; main.c:1944      LDI16 RP0,c_6465707468
.org 0x639F
    INC16 RP0 ; main.c:1945      INC16 RP0
.org 0x63A1
    PUSH16 RP0 ; main.c:1946      PUSH16 RP0
.org 0x63A3
    LDI16 RP0,0x0000 ; main.c:1947      LDI16 RP0,0x0000
.org 0x63A7
    LDI R1,0x00 ; main.c:1948      LDI R1,0
.org 0x63AA
    POP16 RP1 ; main.c:1949      POP16 RP1
.org 0x63AC
    STX [RP1],R0 ; main.c:1950      STX [RP1],R0
.org 0x63AE
    LDI16 RP0,0x0000 ; main.c:1951      LDI16 RP0,0x0000
.org 0x63B2
    LDI R1,0x00 ; main.c:1952      LDI R1,0
.org 0x63B5
    PUSH16 RP0 ; main.c:1953      PUSH16 RP0
.org 0x63B7
    CALL 0x71A4 ; main.c:1954      CALL c_72656672657368
.org 0x63BA
    ADJSP +2 ; main.c:1955      ADJSP +2
.org 0x63BC
    LDI16 RP0,0x0001 ; main.c:1956      LDI16 RP0,0x0001
.org 0x63C0
    LDI R1,0x00 ; main.c:1957      LDI R1,0
.org 0x63C3
    PUSH16 RP0 ; main.c:1958      PUSH16 RP0
.org 0x63C5
    CALL 0x71A4 ; main.c:1959      CALL c_72656672657368
.org 0x63C8
    ADJSP +2 ; main.c:1960      ADJSP +2
.org 0x63CA
    CALL 0x6116 ; main.c:1964      CALL fn_draw_109
.org 0x63CD
    LDI16 RP0,0x0001 ; main.c:1969      LDI16 RP0,0x0001
.org 0x63D1
    OR R0,R1 ; main.c:1970      OR R0,R1
.org 0x63D3
    BNE +3 ; main.c:1971      BNE +3
.org 0x63D5
    JMP 0x6CE9 ; main.c:1972      JMP L_188
.org 0x63D8
    CALL 0x56DC ; main.c:1974      CALL c_6B65795F77616974
.org 0x63DB
    STXI16 [RP3+0],RP0 ; main.c:1975      STXI16 [RP3+0],RP0
.org 0x63DE
    LDI16 RP0,0x0001 ; main.c:1976      LDI16 RP0,0x0001
.org 0x63E2
    LDI R1,0x00 ; main.c:1977      LDI R1,0
.org 0x63E5
    STXI [RP3+2],R0 ; main.c:1978      STXI [RP3+2],R0
.org 0x63E8
    LDXI16 RP0,[RP3+0] ; main.c:1980      LDXI16 RP0,[RP3+0]
.org 0x63EB
    LDI16 RP1,0x0009 ; main.c:1981      LDI16 RP1,0x0009
.org 0x63EF
    CMP16 RP0,RP1 ; main.c:1982      CMP16 RP0,RP1
.org 0x63F1
    BEQ +31 ; main.c:1983      BEQ L_192
.org 0x63F3
    LDXI16 RP0,[RP3+0] ; main.c:1985      LDXI16 RP0,[RP3+0]
.org 0x63F6
    LDI16 RP1,0x0076 ; main.c:1986      LDI16 RP1,0x0076
.org 0x63FA
    CMP16 RP0,RP1 ; main.c:1987      CMP16 RP0,RP1
.org 0x63FC
    LDI16 RP0,0x0001 ; main.c:1988      LDI16 RP0,1
.org 0x6400
    BEQ +4 ; main.c:1989      BEQ +4
.org 0x6402
    LDI16 RP0,0x0000 ; main.c:1990      LDI16 RP0,0
.org 0x6406
    OR R0,R1 ; main.c:1991      OR R0,R1
.org 0x6408
    LDI16 RP0,0x0000 ; main.c:1992      LDI16 RP0,0
.org 0x640C
    BEQ +2 ; main.c:1993      BEQ +2
.org 0x640E
    INC16 RP0 ; main.c:1994      INC16 RP0
.org 0x6410
    JR +4 ; main.c:1995      JR L_193
.org 0x6412
    LDI16 RP0,0x0001 ; main.c:1997      LDI16 RP0,1
.org 0x6416
    OR R0,R1 ; main.c:1999      OR R0,R1
.org 0x6418
    BEQ +10 ; main.c:2000      BEQ L_190
.org 0x641A
    CALL 0x0F91 ; main.c:2002      CALL c_61686E385F746578745F7265736574
.org 0x641D
    LDI16 RP0,0x0000 ; main.c:2003      LDI16 RP0,0x0000
.org 0x6421
    JMP 0x6CF3 ; main.c:2004      JMP L_156
.org 0x6424
    LD16 RP0,[0x8ADF] ; main.c:2008      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x6428
    OR R0,R1 ; main.c:2009      OR R0,R1
.org 0x642A
    BEQ +3 ; main.c:2010      BEQ L_195
.org 0x642C
    JMP 0x6CE6 ; main.c:2012      JMP L_187
.org 0x642F
    LDXI16 RP0,[RP3+0] ; main.c:2015      LDXI16 RP0,[RP3+0]
.org 0x6432
    LDI16 RP1,0x0005 ; main.c:2016      LDI16 RP1,0x0005
.org 0x6436
    CMP16 RP0,RP1 ; main.c:2017      CMP16 RP0,RP1
.org 0x6438
    BEQ +31 ; main.c:2018      BEQ L_201
.org 0x643A
    LDXI16 RP0,[RP3+0] ; main.c:2020      LDXI16 RP0,[RP3+0]
.org 0x643D
    LDI16 RP1,0x0001 ; main.c:2021      LDI16 RP1,0x0001
.org 0x6441
    CMP16 RP0,RP1 ; main.c:2022      CMP16 RP0,RP1
.org 0x6443
    LDI16 RP0,0x0001 ; main.c:2023      LDI16 RP0,1
.org 0x6447
    BEQ +4 ; main.c:2024      BEQ +4
.org 0x6449
    LDI16 RP0,0x0000 ; main.c:2025      LDI16 RP0,0
.org 0x644D
    OR R0,R1 ; main.c:2026      OR R0,R1
.org 0x644F
    LDI16 RP0,0x0000 ; main.c:2027      LDI16 RP0,0
.org 0x6453
    BEQ +2 ; main.c:2028      BEQ +2
.org 0x6455
    INC16 RP0 ; main.c:2029      INC16 RP0
.org 0x6457
    JR +4 ; main.c:2030      JR L_202
.org 0x6459
    LDI16 RP0,0x0001 ; main.c:2032      LDI16 RP0,1
.org 0x645D
    OR R0,R1 ; main.c:2034      OR R0,R1
.org 0x645F
    BNE +31 ; main.c:2035      BNE L_199
.org 0x6461
    LDXI16 RP0,[RP3+0] ; main.c:2037      LDXI16 RP0,[RP3+0]
.org 0x6464
    LDI16 RP1,0x022B ; main.c:2038      LDI16 RP1,0x022B
.org 0x6468
    CMP16 RP0,RP1 ; main.c:2039      CMP16 RP0,RP1
.org 0x646A
    LDI16 RP0,0x0001 ; main.c:2040      LDI16 RP0,1
.org 0x646E
    BEQ +4 ; main.c:2041      BEQ +4
.org 0x6470
    LDI16 RP0,0x0000 ; main.c:2042      LDI16 RP0,0
.org 0x6474
    OR R0,R1 ; main.c:2043      OR R0,R1
.org 0x6476
    LDI16 RP0,0x0000 ; main.c:2044      LDI16 RP0,0
.org 0x647A
    BEQ +2 ; main.c:2045      BEQ +2
.org 0x647C
    INC16 RP0 ; main.c:2046      INC16 RP0
.org 0x647E
    JR +4 ; main.c:2047      JR L_200
.org 0x6480
    LDI16 RP0,0x0001 ; main.c:2049      LDI16 RP0,1
.org 0x6484
    OR R0,R1 ; main.c:2051      OR R0,R1
.org 0x6486
    BEQ +16 ; main.c:2052      BEQ L_197
.org 0x6488
    LDXI16 RP0,[RP3+0] ; main.c:2054      LDXI16 RP0,[RP3+0]
.org 0x648B
    PUSH16 RP0 ; main.c:2055      PUSH16 RP0
.org 0x648D
    CALL 0x7226 ; main.c:2056      CALL c_746F6F6C735F6D656E75
.org 0x6490
    ADJSP +2 ; main.c:2057      ADJSP +2
.org 0x6492
    CALL 0x5B7C ; main.c:2058      CALL c_6368726F6D65
.org 0x6495
    JMP 0x6C29 ; main.c:2060      JMP L_198
.org 0x6498
    LDXI16 RP0,[RP3+0] ; main.c:2063      LDXI16 RP0,[RP3+0]
.org 0x649B
    LDI16 RP1,0x000C ; main.c:2064      LDI16 RP1,0x000C
.org 0x649F
    CMP16 RP0,RP1 ; main.c:2065      CMP16 RP0,RP1
.org 0x64A1
    BEQ +31 ; main.c:2066      BEQ L_206
.org 0x64A3
    LDXI16 RP0,[RP3+0] ; main.c:2068      LDXI16 RP0,[RP3+0]
.org 0x64A6
    LDI16 RP1,0x0231 ; main.c:2069      LDI16 RP1,0x0231
.org 0x64AA
    CMP16 RP0,RP1 ; main.c:2070      CMP16 RP0,RP1
.org 0x64AC
    LDI16 RP0,0x0001 ; main.c:2071      LDI16 RP0,1
.org 0x64B0
    BEQ +4 ; main.c:2072      BEQ +4
.org 0x64B2
    LDI16 RP0,0x0000 ; main.c:2073      LDI16 RP0,0
.org 0x64B6
    OR R0,R1 ; main.c:2074      OR R0,R1
.org 0x64B8
    LDI16 RP0,0x0000 ; main.c:2075      LDI16 RP0,0
.org 0x64BC
    BEQ +2 ; main.c:2076      BEQ +2
.org 0x64BE
    INC16 RP0 ; main.c:2077      INC16 RP0
.org 0x64C0
    JR +4 ; main.c:2078      JR L_207
.org 0x64C2
    LDI16 RP0,0x0001 ; main.c:2080      LDI16 RP0,1
.org 0x64C6
    OR R0,R1 ; main.c:2082      OR R0,R1
.org 0x64C8
    BEQ +37 ; main.c:2083      BEQ L_204
.org 0x64CA
    LDXI16 RP0,[RP3+0] ; main.c:2085      LDXI16 RP0,[RP3+0]
.org 0x64CD
    LDI16 RP1,0x0231 ; main.c:2086      LDI16 RP1,0x0231
.org 0x64D1
    CMP16 RP0,RP1 ; main.c:2087      CMP16 RP0,RP1
.org 0x64D3
    BNE +6 ; main.c:2088      BNE L_209
.org 0x64D5
    LDI16 RP0,0x0003 ; main.c:2090      LDI16 RP0,0x0003
.org 0x64D9
    JR +4 ; main.c:2091      JR L_210
.org 0x64DB
    LDI16 RP0,0x0002 ; main.c:2093      LDI16 RP0,0x0002
.org 0x64DF
    LDI R1,0x00 ; main.c:2095      LDI R1,0
.org 0x64E2
    PUSH16 RP0 ; main.c:2096      PUSH16 RP0
.org 0x64E4
    CALL 0x6F96 ; main.c:2097      CALL c_6F70656E5F746F6F6C
.org 0x64E7
    ADJSP +2 ; main.c:2098      ADJSP +2
.org 0x64E9
    CALL 0x5B7C ; main.c:2099      CALL c_6368726F6D65
.org 0x64EC
    JMP 0x6C29 ; main.c:2101      JMP L_205
.org 0x64EF
    LDXI16 RP0,[RP3+0] ; main.c:2104      LDXI16 RP0,[RP3+0]
.org 0x64F2
    LDI16 RP1,0x000D ; main.c:2105      LDI16 RP1,0x000D
.org 0x64F6
    CMP16 RP0,RP1 ; main.c:2106      CMP16 RP0,RP1
.org 0x64F8
    BNE +23 ; main.c:2107      BNE L_211
.org 0x64FA
    LDI16 RP0,0x0001 ; main.c:2109      LDI16 RP0,0x0001
.org 0x64FE
    LD R2,[0x8849] ; main.c:2110      LD R2,[c_616374697665]
.org 0x6502
    LDI R3,0x00 ; main.c:2111      LDI R3,0
.org 0x6505
    SUB16 RP0,RP1 ; main.c:2112      SUB16 RP0,RP1
.org 0x6507
    LDI R1,0x00 ; main.c:2113      LDI R1,0
.org 0x650A
    ST [0x8849],R0 ; main.c:2114      ST [c_616374697665+0],R0
.org 0x650E
    JMP 0x6C29 ; main.c:2115      JMP L_212
.org 0x6511
    LDXI16 RP0,[RP3+0] ; main.c:2118      LDXI16 RP0,[RP3+0]
.org 0x6514
    LDI16 RP1,0x0175 ; main.c:2119      LDI16 RP1,0x0175
.org 0x6518
    CMP16 RP0,RP1 ; main.c:2120      CMP16 RP0,RP1
.org 0x651A
    BNE +29 ; main.c:2121      BNE L_215
.org 0x651C
    LDI16 RP0,0x8837 ; main.c:2123      LDI16 RP0,c_637572736F72
.org 0x6520
    LD R2,[0x8849] ; main.c:2124      LD R2,[c_616374697665]
.org 0x6524
    LDI R3,0x00 ; main.c:2125      LDI R3,0
.org 0x6527
    ADD16 RP1,RP1 ; main.c:2126      ADD16 RP1,RP1
.org 0x6529
    ADD16 RP0,RP1 ; main.c:2127      ADD16 RP0,RP1
.org 0x652B
    LDX16 RP0,[RP0] ; main.c:2128      LDX16 RP0,[RP0]
.org 0x652D
    OR R0,R1 ; main.c:2129      OR R0,R1
.org 0x652F
    LDI16 RP0,0x0000 ; main.c:2130      LDI16 RP0,0
.org 0x6533
    BEQ +2 ; main.c:2131      BEQ +2
.org 0x6535
    INC16 RP0 ; main.c:2132      INC16 RP0
.org 0x6537
    JR +4 ; main.c:2133      JR L_216
.org 0x6539
    LDI16 RP0,0x0000 ; main.c:2135      LDI16 RP0,0
.org 0x653D
    OR R0,R1 ; main.c:2137      OR R0,R1
.org 0x653F
    BEQ +28 ; main.c:2138      BEQ L_213
.org 0x6541
    LDI16 RP0,0x8837 ; main.c:2140      LDI16 RP0,c_637572736F72
.org 0x6545
    LD R2,[0x8849] ; main.c:2141      LD R2,[c_616374697665]
.org 0x6549
    LDI R3,0x00 ; main.c:2142      LDI R3,0
.org 0x654C
    ADD16 RP1,RP1 ; main.c:2143      ADD16 RP1,RP1
.org 0x654E
    ADD16 RP0,RP1 ; main.c:2144      ADD16 RP0,RP1
.org 0x6550
    PUSH16 RP0 ; main.c:2145      PUSH16 RP0
.org 0x6552
    LDX16 RP0,[RP0] ; main.c:2146      LDX16 RP0,[RP0]
.org 0x6554
    DEC16 RP0 ; main.c:2147      DEC16 RP0
.org 0x6556
    POP16 RP1 ; main.c:2148      POP16 RP1
.org 0x6558
    STX16 [RP1],RP0 ; main.c:2149      STX16 [RP1],RP0
.org 0x655A
    JMP 0x6C29 ; main.c:2150      JMP L_214
.org 0x655D
    LDXI16 RP0,[RP3+0] ; main.c:2153      LDXI16 RP0,[RP3+0]
.org 0x6560
    LDI16 RP1,0x0172 ; main.c:2154      LDI16 RP1,0x0172
.org 0x6564
    CMP16 RP0,RP1 ; main.c:2155      CMP16 RP0,RP1
.org 0x6566
    BNE +66 ; main.c:2156      BNE L_219
.org 0x6568
    LDI16 RP0,0x8837 ; main.c:2158      LDI16 RP0,c_637572736F72
.org 0x656C
    LD R2,[0x8849] ; main.c:2159      LD R2,[c_616374697665]
.org 0x6570
    LDI R3,0x00 ; main.c:2160      LDI R3,0
.org 0x6573
    ADD16 RP1,RP1 ; main.c:2161      ADD16 RP1,RP1
.org 0x6575
    ADD16 RP0,RP1 ; main.c:2162      ADD16 RP0,RP1
.org 0x6577
    LDX16 RP0,[RP0] ; main.c:2163      LDX16 RP0,[RP0]
.org 0x6579
    INC16 RP0 ; main.c:2164      INC16 RP0
.org 0x657B
    PUSH16 RP0 ; main.c:2165      PUSH16 RP0
.org 0x657D
    LDI16 RP0,0x8833 ; main.c:2166      LDI16 RP0,c_636F756E7473
.org 0x6581
    LD R2,[0x8849] ; main.c:2167      LD R2,[c_616374697665]
.org 0x6585
    LDI R3,0x00 ; main.c:2168      LDI R3,0
.org 0x6588
    ADD16 RP1,RP1 ; main.c:2169      ADD16 RP1,RP1
.org 0x658A
    ADD16 RP0,RP1 ; main.c:2170      ADD16 RP0,RP1
.org 0x658C
    LDX16 RP0,[RP0] ; main.c:2171      LDX16 RP0,[RP0]
.org 0x658E
    MOV16 RP1,RP0 ; main.c:2172      MOV16 RP1,RP0
.org 0x6590
    POP16 RP0 ; main.c:2173      POP16 RP0
.org 0x6592
    CMP16 RP0,RP1 ; main.c:2174      CMP16 RP0,RP1
.org 0x6594
    LDI16 RP0,0x0001 ; main.c:2175      LDI16 RP0,1
.org 0x6598
    BLO +4 ; main.c:2176      BLO +4
.org 0x659A
    LDI16 RP0,0x0000 ; main.c:2177      LDI16 RP0,0
.org 0x659E
    OR R0,R1 ; main.c:2178      OR R0,R1
.org 0x65A0
    LDI16 RP0,0x0000 ; main.c:2179      LDI16 RP0,0
.org 0x65A4
    BEQ +2 ; main.c:2180      BEQ +2
.org 0x65A6
    INC16 RP0 ; main.c:2181      INC16 RP0
.org 0x65A8
    JR +4 ; main.c:2182      JR L_220
.org 0x65AA
    LDI16 RP0,0x0000 ; main.c:2184      LDI16 RP0,0
.org 0x65AE
    OR R0,R1 ; main.c:2186      OR R0,R1
.org 0x65B0
    BEQ +28 ; main.c:2187      BEQ L_217
.org 0x65B2
    LDI16 RP0,0x8837 ; main.c:2189      LDI16 RP0,c_637572736F72
.org 0x65B6
    LD R2,[0x8849] ; main.c:2190      LD R2,[c_616374697665]
.org 0x65BA
    LDI R3,0x00 ; main.c:2191      LDI R3,0
.org 0x65BD
    ADD16 RP1,RP1 ; main.c:2192      ADD16 RP1,RP1
.org 0x65BF
    ADD16 RP0,RP1 ; main.c:2193      ADD16 RP0,RP1
.org 0x65C1
    PUSH16 RP0 ; main.c:2194      PUSH16 RP0
.org 0x65C3
    LDX16 RP0,[RP0] ; main.c:2195      LDX16 RP0,[RP0]
.org 0x65C5
    INC16 RP0 ; main.c:2196      INC16 RP0
.org 0x65C7
    POP16 RP1 ; main.c:2197      POP16 RP1
.org 0x65C9
    STX16 [RP1],RP0 ; main.c:2198      STX16 [RP1],RP0
.org 0x65CB
    JMP 0x6C29 ; main.c:2199      JMP L_218
.org 0x65CE
    LDXI16 RP0,[RP3+0] ; main.c:2202      LDXI16 RP0,[RP3+0]
.org 0x65D1
    LDI16 RP1,0x017D ; main.c:2203      LDI16 RP1,0x017D
.org 0x65D5
    CMP16 RP0,RP1 ; main.c:2204      CMP16 RP0,RP1
.org 0x65D7
    BNE +84 ; main.c:2205      BNE L_221
.org 0x65D9
    LDI16 RP0,0x8837 ; main.c:2207      LDI16 RP0,c_637572736F72
.org 0x65DD
    LD R2,[0x8849] ; main.c:2208      LD R2,[c_616374697665]
.org 0x65E1
    LDI R3,0x00 ; main.c:2209      LDI R3,0
.org 0x65E4
    ADD16 RP1,RP1 ; main.c:2210      ADD16 RP1,RP1
.org 0x65E6
    ADD16 RP0,RP1 ; main.c:2211      ADD16 RP0,RP1
.org 0x65E8
    LDX16 RP0,[RP0] ; main.c:2212      LDX16 RP0,[RP0]
.org 0x65EA
    LDI16 RP1,0x0014 ; main.c:2213      LDI16 RP1,0x0014
.org 0x65EE
    CMP16 RP0,RP1 ; main.c:2214      CMP16 RP0,RP1
.org 0x65F0
    BLS +31 ; main.c:2215      BLS L_224
.org 0x65F2
    LDI16 RP0,0x8837 ; main.c:2217      LDI16 RP0,c_637572736F72
.org 0x65F6
    LD R2,[0x8849] ; main.c:2218      LD R2,[c_616374697665]
.org 0x65FA
    LDI R3,0x00 ; main.c:2219      LDI R3,0
.org 0x65FD
    ADD16 RP1,RP1 ; main.c:2220      ADD16 RP1,RP1
.org 0x65FF
    ADD16 RP0,RP1 ; main.c:2221      ADD16 RP0,RP1
.org 0x6601
    PUSH16 RP0 ; main.c:2222      PUSH16 RP0
.org 0x6603
    LDX16 RP0,[RP0] ; main.c:2223      LDX16 RP0,[RP0]
.org 0x6605
    LDI16 RP1,0x0014 ; main.c:2224      LDI16 RP1,0x0014
.org 0x6609
    SUB16 RP0,RP1 ; main.c:2225      SUB16 RP0,RP1
.org 0x660B
    POP16 RP1 ; main.c:2226      POP16 RP1
.org 0x660D
    STX16 [RP1],RP0 ; main.c:2227      STX16 [RP1],RP0
.org 0x660F
    JR +25 ; main.c:2228      JR L_225
.org 0x6611
    LDI16 RP0,0x8837 ; main.c:2230      LDI16 RP0,c_637572736F72
.org 0x6615
    LD R2,[0x8849] ; main.c:2231      LD R2,[c_616374697665]
.org 0x6619
    LDI R3,0x00 ; main.c:2232      LDI R3,0
.org 0x661C
    ADD16 RP1,RP1 ; main.c:2233      ADD16 RP1,RP1
.org 0x661E
    ADD16 RP0,RP1 ; main.c:2234      ADD16 RP0,RP1
.org 0x6620
    PUSH16 RP0 ; main.c:2235      PUSH16 RP0
.org 0x6622
    LDI16 RP0,0x0000 ; main.c:2236      LDI16 RP0,0x0000
.org 0x6626
    POP16 RP1 ; main.c:2237      POP16 RP1
.org 0x6628
    STX16 [RP1],RP0 ; main.c:2238      STX16 [RP1],RP0
.org 0x662A
    JMP 0x6C29 ; main.c:2241      JMP L_222
.org 0x662D
    LDXI16 RP0,[RP3+0] ; main.c:2244      LDXI16 RP0,[RP3+0]
.org 0x6630
    LDI16 RP1,0x017A ; main.c:2245      LDI16 RP1,0x017A
.org 0x6634
    CMP16 RP0,RP1 ; main.c:2246      CMP16 RP0,RP1
.org 0x6636
    BNE +29 ; main.c:2247      BNE L_228
.org 0x6638
    LDI16 RP0,0x8833 ; main.c:2249      LDI16 RP0,c_636F756E7473
.org 0x663C
    LD R2,[0x8849] ; main.c:2250      LD R2,[c_616374697665]
.org 0x6640
    LDI R3,0x00 ; main.c:2251      LDI R3,0
.org 0x6643
    ADD16 RP1,RP1 ; main.c:2252      ADD16 RP1,RP1
.org 0x6645
    ADD16 RP0,RP1 ; main.c:2253      ADD16 RP0,RP1
.org 0x6647
    LDX16 RP0,[RP0] ; main.c:2254      LDX16 RP0,[RP0]
.org 0x6649
    OR R0,R1 ; main.c:2255      OR R0,R1
.org 0x664B
    LDI16 RP0,0x0000 ; main.c:2256      LDI16 RP0,0
.org 0x664F
    BEQ +2 ; main.c:2257      BEQ +2
.org 0x6651
    INC16 RP0 ; main.c:2258      INC16 RP0
.org 0x6653
    JR +4 ; main.c:2259      JR L_229
.org 0x6655
    LDI16 RP0,0x0000 ; main.c:2261      LDI16 RP0,0
.org 0x6659
    OR R0,R1 ; main.c:2263      OR R0,R1
.org 0x665B
    BEQ +116 ; main.c:2264      BEQ L_226
.org 0x665D
    LDI16 RP0,0x8837 ; main.c:2266      LDI16 RP0,c_637572736F72
.org 0x6661
    LD R2,[0x8849] ; main.c:2267      LD R2,[c_616374697665]
.org 0x6665
    LDI R3,0x00 ; main.c:2268      LDI R3,0
.org 0x6668
    ADD16 RP1,RP1 ; main.c:2269      ADD16 RP1,RP1
.org 0x666A
    ADD16 RP0,RP1 ; main.c:2270      ADD16 RP0,RP1
.org 0x666C
    PUSH16 RP0 ; main.c:2271      PUSH16 RP0
.org 0x666E
    LDX16 RP0,[RP0] ; main.c:2272      LDX16 RP0,[RP0]
.org 0x6670
    LDI16 RP1,0x0014 ; main.c:2273      LDI16 RP1,0x0014
.org 0x6674
    ADD16 RP0,RP1 ; main.c:2274      ADD16 RP0,RP1
.org 0x6676
    POP16 RP1 ; main.c:2275      POP16 RP1
.org 0x6678
    STX16 [RP1],RP0 ; main.c:2276      STX16 [RP1],RP0
.org 0x667A
    LDI16 RP0,0x8837 ; main.c:2277      LDI16 RP0,c_637572736F72
.org 0x667E
    LD R2,[0x8849] ; main.c:2278      LD R2,[c_616374697665]
.org 0x6682
    LDI R3,0x00 ; main.c:2279      LDI R3,0
.org 0x6685
    ADD16 RP1,RP1 ; main.c:2280      ADD16 RP1,RP1
.org 0x6687
    ADD16 RP0,RP1 ; main.c:2281      ADD16 RP0,RP1
.org 0x6689
    LDX16 RP0,[RP0] ; main.c:2282      LDX16 RP0,[RP0]
.org 0x668B
    PUSH16 RP0 ; main.c:2283      PUSH16 RP0
.org 0x668D
    LDI16 RP0,0x8833 ; main.c:2284      LDI16 RP0,c_636F756E7473
.org 0x6691
    LD R2,[0x8849] ; main.c:2285      LD R2,[c_616374697665]
.org 0x6695
    LDI R3,0x00 ; main.c:2286      LDI R3,0
.org 0x6698
    ADD16 RP1,RP1 ; main.c:2287      ADD16 RP1,RP1
.org 0x669A
    ADD16 RP0,RP1 ; main.c:2288      ADD16 RP0,RP1
.org 0x669C
    LDX16 RP0,[RP0] ; main.c:2289      LDX16 RP0,[RP0]
.org 0x669E
    MOV16 RP1,RP0 ; main.c:2290      MOV16 RP1,RP0
.org 0x66A0
    POP16 RP0 ; main.c:2291      POP16 RP0
.org 0x66A2
    CMP16 RP0,RP1 ; main.c:2292      CMP16 RP0,RP1
.org 0x66A4
    BLO +40 ; main.c:2293      BLO L_231
.org 0x66A6
    LDI16 RP0,0x8837 ; main.c:2295      LDI16 RP0,c_637572736F72
.org 0x66AA
    LD R2,[0x8849] ; main.c:2296      LD R2,[c_616374697665]
.org 0x66AE
    LDI R3,0x00 ; main.c:2297      LDI R3,0
.org 0x66B1
    ADD16 RP1,RP1 ; main.c:2298      ADD16 RP1,RP1
.org 0x66B3
    ADD16 RP0,RP1 ; main.c:2299      ADD16 RP0,RP1
.org 0x66B5
    PUSH16 RP0 ; main.c:2300      PUSH16 RP0
.org 0x66B7
    LDI16 RP0,0x8833 ; main.c:2301      LDI16 RP0,c_636F756E7473
.org 0x66BB
    LD R2,[0x8849] ; main.c:2302      LD R2,[c_616374697665]
.org 0x66BF
    LDI R3,0x00 ; main.c:2303      LDI R3,0
.org 0x66C2
    ADD16 RP1,RP1 ; main.c:2304      ADD16 RP1,RP1
.org 0x66C4
    ADD16 RP0,RP1 ; main.c:2305      ADD16 RP0,RP1
.org 0x66C6
    LDX16 RP0,[RP0] ; main.c:2306      LDX16 RP0,[RP0]
.org 0x66C8
    DEC16 RP0 ; main.c:2307      DEC16 RP0
.org 0x66CA
    POP16 RP1 ; main.c:2308      POP16 RP1
.org 0x66CC
    STX16 [RP1],RP0 ; main.c:2309      STX16 [RP1],RP0
.org 0x66CE
    JMP 0x6C29 ; main.c:2312      JMP L_227
.org 0x66D1
    LDXI16 RP0,[RP3+0] ; main.c:2315      LDXI16 RP0,[RP3+0]
.org 0x66D4
    LDI16 RP1,0x016C ; main.c:2316      LDI16 RP1,0x016C
.org 0x66D8
    CMP16 RP0,RP1 ; main.c:2317      CMP16 RP0,RP1
.org 0x66DA
    BNE +28 ; main.c:2318      BNE L_233
.org 0x66DC
    LDI16 RP0,0x8837 ; main.c:2320      LDI16 RP0,c_637572736F72
.org 0x66E0
    LD R2,[0x8849] ; main.c:2321      LD R2,[c_616374697665]
.org 0x66E4
    LDI R3,0x00 ; main.c:2322      LDI R3,0
.org 0x66E7
    ADD16 RP1,RP1 ; main.c:2323      ADD16 RP1,RP1
.org 0x66E9
    ADD16 RP0,RP1 ; main.c:2324      ADD16 RP0,RP1
.org 0x66EB
    PUSH16 RP0 ; main.c:2325      PUSH16 RP0
.org 0x66ED
    LDI16 RP0,0x0000 ; main.c:2326      LDI16 RP0,0x0000
.org 0x66F1
    POP16 RP1 ; main.c:2327      POP16 RP1
.org 0x66F3
    STX16 [RP1],RP0 ; main.c:2328      STX16 [RP1],RP0
.org 0x66F5
    JMP 0x6C29 ; main.c:2329      JMP L_234
.org 0x66F8
    LDXI16 RP0,[RP3+0] ; main.c:2332      LDXI16 RP0,[RP3+0]
.org 0x66FB
    LDI16 RP1,0x0169 ; main.c:2333      LDI16 RP1,0x0169
.org 0x66FF
    CMP16 RP0,RP1 ; main.c:2334      CMP16 RP0,RP1
.org 0x6701
    BNE +29 ; main.c:2335      BNE L_237
.org 0x6703
    LDI16 RP0,0x8833 ; main.c:2337      LDI16 RP0,c_636F756E7473
.org 0x6707
    LD R2,[0x8849] ; main.c:2338      LD R2,[c_616374697665]
.org 0x670B
    LDI R3,0x00 ; main.c:2339      LDI R3,0
.org 0x670E
    ADD16 RP1,RP1 ; main.c:2340      ADD16 RP1,RP1
.org 0x6710
    ADD16 RP0,RP1 ; main.c:2341      ADD16 RP0,RP1
.org 0x6712
    LDX16 RP0,[RP0] ; main.c:2342      LDX16 RP0,[RP0]
.org 0x6714
    OR R0,R1 ; main.c:2343      OR R0,R1
.org 0x6716
    LDI16 RP0,0x0000 ; main.c:2344      LDI16 RP0,0
.org 0x671A
    BEQ +2 ; main.c:2345      BEQ +2
.org 0x671C
    INC16 RP0 ; main.c:2346      INC16 RP0
.org 0x671E
    JR +4 ; main.c:2347      JR L_238
.org 0x6720
    LDI16 RP0,0x0000 ; main.c:2349      LDI16 RP0,0
.org 0x6724
    OR R0,R1 ; main.c:2351      OR R0,R1
.org 0x6726
    BEQ +43 ; main.c:2352      BEQ L_235
.org 0x6728
    LDI16 RP0,0x8837 ; main.c:2354      LDI16 RP0,c_637572736F72
.org 0x672C
    LD R2,[0x8849] ; main.c:2355      LD R2,[c_616374697665]
.org 0x6730
    LDI R3,0x00 ; main.c:2356      LDI R3,0
.org 0x6733
    ADD16 RP1,RP1 ; main.c:2357      ADD16 RP1,RP1
.org 0x6735
    ADD16 RP0,RP1 ; main.c:2358      ADD16 RP0,RP1
.org 0x6737
    PUSH16 RP0 ; main.c:2359      PUSH16 RP0
.org 0x6739
    LDI16 RP0,0x8833 ; main.c:2360      LDI16 RP0,c_636F756E7473
.org 0x673D
    LD R2,[0x8849] ; main.c:2361      LD R2,[c_616374697665]
.org 0x6741
    LDI R3,0x00 ; main.c:2362      LDI R3,0
.org 0x6744
    ADD16 RP1,RP1 ; main.c:2363      ADD16 RP1,RP1
.org 0x6746
    ADD16 RP0,RP1 ; main.c:2364      ADD16 RP0,RP1
.org 0x6748
    LDX16 RP0,[RP0] ; main.c:2365      LDX16 RP0,[RP0]
.org 0x674A
    DEC16 RP0 ; main.c:2366      DEC16 RP0
.org 0x674C
    POP16 RP1 ; main.c:2367      POP16 RP1
.org 0x674E
    STX16 [RP1],RP0 ; main.c:2368      STX16 [RP1],RP0
.org 0x6750
    JMP 0x6C29 ; main.c:2369      JMP L_236
.org 0x6753
    LDXI16 RP0,[RP3+0] ; main.c:2372      LDXI16 RP0,[RP3+0]
.org 0x6756
    LDI16 RP1,0x005A ; main.c:2373      LDI16 RP1,0x005A
.org 0x675A
    CMP16 RP0,RP1 ; main.c:2374      CMP16 RP0,RP1
.org 0x675C
    BEQ +3 ; main.c:2375      BEQ +3
.org 0x675E
    JMP 0x6838 ; main.c:2376      JMP L_239
.org 0x6761
    LDI16 RP0,0x8833 ; main.c:2377      LDI16 RP0,c_636F756E7473
.org 0x6765
    LD R2,[0x8849] ; main.c:2378      LD R2,[c_616374697665]
.org 0x6769
    LDI R3,0x00 ; main.c:2379      LDI R3,0
.org 0x676C
    ADD16 RP1,RP1 ; main.c:2380      ADD16 RP1,RP1
.org 0x676E
    ADD16 RP0,RP1 ; main.c:2381      ADD16 RP0,RP1
.org 0x6770
    LDX16 RP0,[RP0] ; main.c:2382      LDX16 RP0,[RP0]
.org 0x6772
    OR R0,R1 ; main.c:2383      OR R0,R1
.org 0x6774
    BEQ +64 ; main.c:2384      BEQ L_246
.org 0x6776
    LD R0,[0x8849] ; main.c:2386      LD R0,[c_616374697665]
.org 0x677A
    LDI R1,0x00 ; main.c:2387      LDI R1,0
.org 0x677D
    LDI R1,0x00 ; main.c:2388      LDI R1,0
.org 0x6780
    PUSH16 RP0 ; main.c:2389      PUSH16 RP0
.org 0x6782
    LDI16 RP0,0x8837 ; main.c:2390      LDI16 RP0,c_637572736F72
.org 0x6786
    LD R2,[0x8849] ; main.c:2391      LD R2,[c_616374697665]
.org 0x678A
    LDI R3,0x00 ; main.c:2392      LDI R3,0
.org 0x678D
    ADD16 RP1,RP1 ; main.c:2393      ADD16 RP1,RP1
.org 0x678F
    ADD16 RP0,RP1 ; main.c:2394      ADD16 RP0,RP1
.org 0x6791
    LDX16 RP0,[RP0] ; main.c:2395      LDX16 RP0,[RP0]
.org 0x6793
    PUSH16 RP0 ; main.c:2396      PUSH16 RP0
.org 0x6795
    LDI16 RP0,0x884E ; main.c:2397      LDI16 RP0,c_656E747279
.org 0x6799
    PUSH16 RP0 ; main.c:2398      PUSH16 RP0
.org 0x679B
    CALL 0x3DB3 ; main.c:2399      CALL c_63616368655F72656164
.org 0x679E
    ADJSP +6 ; main.c:2400      ADJSP +6
.org 0x67A0
    OR R0,R1 ; main.c:2401      OR R0,R1
.org 0x67A2
    LDI16 RP0,0x0000 ; main.c:2402      LDI16 RP0,0
.org 0x67A6
    BNE +2 ; main.c:2403      BNE +2
.org 0x67A8
    INC16 RP0 ; main.c:2404      INC16 RP0
.org 0x67AA
    OR R0,R1 ; main.c:2405      OR R0,R1
.org 0x67AC
    LDI16 RP0,0x0000 ; main.c:2406      LDI16 RP0,0
.org 0x67B0
    BEQ +2 ; main.c:2407      BEQ +2
.org 0x67B2
    INC16 RP0 ; main.c:2408      INC16 RP0
.org 0x67B4
    JR +4 ; main.c:2409      JR L_247
.org 0x67B6
    LDI16 RP0,0x0000 ; main.c:2411      LDI16 RP0,0
.org 0x67BA
    OR R0,R1 ; main.c:2413      OR R0,R1
.org 0x67BC
    BEQ +43 ; main.c:2414      BEQ L_244
.org 0x67BE
    LDI16 RP0,0x884E ; main.c:2416      LDI16 RP0,c_656E747279
.org 0x67C2
    LDI16 RP1,0x000B ; main.c:2417      LDI16 RP1,0x000B
.org 0x67C6
    ADD16 RP0,RP1 ; main.c:2418      ADD16 RP0,RP1
.org 0x67C8
    LDX R0,[RP0] ; main.c:2419      LDX R0,[RP0]
.org 0x67CA
    LDI R1,0x00 ; main.c:2420      LDI R1,0
.org 0x67CD
    ANDI R0,0x10 ; main.c:2421      ANDI R0,16
.org 0x67D0
    LDI R1,0x00 ; main.c:2422      LDI R1,0
.org 0x67D3
    OR R0,R1 ; main.c:2423      OR R0,R1
.org 0x67D5
    LDI16 RP0,0x0000 ; main.c:2424      LDI16 RP0,0
.org 0x67D9
    BNE +2 ; main.c:2425      BNE +2
.org 0x67DB
    INC16 RP0 ; main.c:2426      INC16 RP0
.org 0x67DD
    OR R0,R1 ; main.c:2427      OR R0,R1
.org 0x67DF
    LDI16 RP0,0x0000 ; main.c:2428      LDI16 RP0,0
.org 0x67E3
    BEQ +2 ; main.c:2429      BEQ +2
.org 0x67E5
    INC16 RP0 ; main.c:2430      INC16 RP0
.org 0x67E7
    JR +4 ; main.c:2431      JR L_245
.org 0x67E9
    LDI16 RP0,0x0000 ; main.c:2433      LDI16 RP0,0
.org 0x67ED
    OR R0,R1 ; main.c:2435      OR R0,R1
.org 0x67EF
    BEQ +65 ; main.c:2436      BEQ L_242
.org 0x67F1
    LDI16 RP0,0x884E ; main.c:2438      LDI16 RP0,c_656E747279
.org 0x67F5
    LDI16 RP1,0x0008 ; main.c:2439      LDI16 RP1,0x0008
.org 0x67F9
    ADD16 RP0,RP1 ; main.c:2440      ADD16 RP0,RP1
.org 0x67FB
    PUSH16 RP0 ; main.c:2441      PUSH16 RP0
.org 0x67FD
    LDI16 RP0,0x6EBD ; main.c:2442      LDI16 RP0,str_12
.org 0x6801
    PUSH16 RP0 ; main.c:2443      PUSH16 RP0
.org 0x6803
    LDI16 RP0,0x0003 ; main.c:2444      LDI16 RP0,0x0003
.org 0x6807
    PUSH16 RP0 ; main.c:2445      PUSH16 RP0
.org 0x6809
    CALL 0x2B77 ; main.c:2446      CALL c_657175616C
.org 0x680C
    ADJSP +6 ; main.c:2447      ADJSP +6
.org 0x680E
    OR R0,R1 ; main.c:2448      OR R0,R1
.org 0x6810
    BEQ +13 ; main.c:2449      BEQ L_249
.org 0x6812
    LDI16 RP0,0x884E ; main.c:2451      LDI16 RP0,c_656E747279
.org 0x6816
    PUSH16 RP0 ; main.c:2452      PUSH16 RP0
.org 0x6818
    CALL 0x6F33 ; main.c:2453      CALL c_6C61756E63685F617070
.org 0x681B
    ADJSP +2 ; main.c:2454      ADJSP +2
.org 0x681D
    JR +14 ; main.c:2455      JR L_250
.org 0x681F
    LDI16 RP0,0x0001 ; main.c:2457      LDI16 RP0,0x0001
.org 0x6823
    LDI R1,0x00 ; main.c:2458      LDI R1,0
.org 0x6826
    PUSH16 RP0 ; main.c:2459      PUSH16 RP0
.org 0x6828
    CALL 0x6F96 ; main.c:2460      CALL c_6F70656E5F746F6F6C
.org 0x682B
    ADJSP +2 ; main.c:2461      ADJSP +2
.org 0x682D
    CALL 0x5B7C ; main.c:2463      CALL c_6368726F6D65
.org 0x6830
    JR +3 ; main.c:2465      JR L_243
.org 0x6832
    CALL 0x5E89 ; main.c:2467      CALL fn_enter_107
.org 0x6835
    JMP 0x6C29 ; main.c:2470      JMP L_240
.org 0x6838
    LDXI16 RP0,[RP3+0] ; main.c:2473      LDXI16 RP0,[RP3+0]
.org 0x683B
    LDI16 RP1,0x0066 ; main.c:2474      LDI16 RP1,0x0066
.org 0x683F
    CMP16 RP0,RP1 ; main.c:2475      CMP16 RP0,RP1
.org 0x6841
    BNE +6 ; main.c:2476      BNE L_251
.org 0x6843
    CALL 0x7230 ; main.c:2478      CALL c_7570646972
.org 0x6846
    JMP 0x6C29 ; main.c:2479      JMP L_252
.org 0x6849
    LDXI16 RP0,[RP3+0] ; main.c:2482      LDXI16 RP0,[RP3+0]
.org 0x684C
    LDI16 RP1,0x022D ; main.c:2483      LDI16 RP1,0x022D
.org 0x6850
    CMP16 RP0,RP1 ; main.c:2484      CMP16 RP0,RP1
.org 0x6852
    BNE +20 ; main.c:2485      BNE L_253
.org 0x6854
    LD R0,[0x8849] ; main.c:2487      LD R0,[c_616374697665]
.org 0x6858
    LDI R1,0x00 ; main.c:2488      LDI R1,0
.org 0x685B
    LDI R1,0x00 ; main.c:2489      LDI R1,0
.org 0x685E
    PUSH16 RP0 ; main.c:2490      PUSH16 RP0
.org 0x6860
    CALL 0x71A4 ; main.c:2491      CALL c_72656672657368
.org 0x6863
    ADJSP +2 ; main.c:2492      ADJSP +2
.org 0x6865
    JMP 0x6C29 ; main.c:2493      JMP L_254
.org 0x6868
    LDXI16 RP0,[RP3+0] ; main.c:2496      LDXI16 RP0,[RP3+0]
.org 0x686B
    LDI16 RP1,0x0170 ; main.c:2497      LDI16 RP1,0x0170
.org 0x686F
    CMP16 RP0,RP1 ; main.c:2498      CMP16 RP0,RP1
.org 0x6871
    BNE +29 ; main.c:2499      BNE L_257
.org 0x6873
    LDI16 RP0,0x8833 ; main.c:2501      LDI16 RP0,c_636F756E7473
.org 0x6877
    LD R2,[0x8849] ; main.c:2502      LD R2,[c_616374697665]
.org 0x687B
    LDI R3,0x00 ; main.c:2503      LDI R3,0
.org 0x687E
    ADD16 RP1,RP1 ; main.c:2504      ADD16 RP1,RP1
.org 0x6880
    ADD16 RP0,RP1 ; main.c:2505      ADD16 RP0,RP1
.org 0x6882
    LDX16 RP0,[RP0] ; main.c:2506      LDX16 RP0,[RP0]
.org 0x6884
    OR R0,R1 ; main.c:2507      OR R0,R1
.org 0x6886
    LDI16 RP0,0x0000 ; main.c:2508      LDI16 RP0,0
.org 0x688A
    BEQ +2 ; main.c:2509      BEQ +2
.org 0x688C
    INC16 RP0 ; main.c:2510      INC16 RP0
.org 0x688E
    JR +4 ; main.c:2511      JR L_258
.org 0x6890
    LDI16 RP0,0x0000 ; main.c:2513      LDI16 RP0,0
.org 0x6894
    OR R0,R1 ; main.c:2515      OR R0,R1
.org 0x6896
    BEQ +110 ; main.c:2516      BEQ L_255
.org 0x6898
    LD R0,[0x8849] ; main.c:2518      LD R0,[c_616374697665]
.org 0x689C
    LDI R1,0x00 ; main.c:2519      LDI R1,0
.org 0x689F
    LDI R1,0x00 ; main.c:2520      LDI R1,0
.org 0x68A2
    PUSH16 RP0 ; main.c:2521      PUSH16 RP0
.org 0x68A4
    LDI16 RP0,0x8837 ; main.c:2522      LDI16 RP0,c_637572736F72
.org 0x68A8
    LD R2,[0x8849] ; main.c:2523      LD R2,[c_616374697665]
.org 0x68AC
    LDI R3,0x00 ; main.c:2524      LDI R3,0
.org 0x68AF
    ADD16 RP1,RP1 ; main.c:2525      ADD16 RP1,RP1
.org 0x68B1
    ADD16 RP0,RP1 ; main.c:2526      ADD16 RP0,RP1
.org 0x68B3
    LDX16 RP0,[RP0] ; main.c:2527      LDX16 RP0,[RP0]
.org 0x68B5
    PUSH16 RP0 ; main.c:2528      PUSH16 RP0
.org 0x68B7
    CALL 0x717C ; main.c:2529      CALL c_6D61726B5F746F67676C65
.org 0x68BA
    ADJSP +4 ; main.c:2530      ADJSP +4
.org 0x68BC
    LDI16 RP0,0x8837 ; main.c:2531      LDI16 RP0,c_637572736F72
.org 0x68C0
    LD R2,[0x8849] ; main.c:2532      LD R2,[c_616374697665]
.org 0x68C4
    LDI R3,0x00 ; main.c:2533      LDI R3,0
.org 0x68C7
    ADD16 RP1,RP1 ; main.c:2534      ADD16 RP1,RP1
.org 0x68C9
    ADD16 RP0,RP1 ; main.c:2535      ADD16 RP0,RP1
.org 0x68CB
    LDX16 RP0,[RP0] ; main.c:2536      LDX16 RP0,[RP0]
.org 0x68CD
    INC16 RP0 ; main.c:2537      INC16 RP0
.org 0x68CF
    PUSH16 RP0 ; main.c:2538      PUSH16 RP0
.org 0x68D1
    LDI16 RP0,0x8833 ; main.c:2539      LDI16 RP0,c_636F756E7473
.org 0x68D5
    LD R2,[0x8849] ; main.c:2540      LD R2,[c_616374697665]
.org 0x68D9
    LDI R3,0x00 ; main.c:2541      LDI R3,0
.org 0x68DC
    ADD16 RP1,RP1 ; main.c:2542      ADD16 RP1,RP1
.org 0x68DE
    ADD16 RP0,RP1 ; main.c:2543      ADD16 RP0,RP1
.org 0x68E0
    LDX16 RP0,[RP0] ; main.c:2544      LDX16 RP0,[RP0]
.org 0x68E2
    MOV16 RP1,RP0 ; main.c:2545      MOV16 RP1,RP0
.org 0x68E4
    POP16 RP0 ; main.c:2546      POP16 RP0
.org 0x68E6
    CMP16 RP0,RP1 ; main.c:2547      CMP16 RP0,RP1
.org 0x68E8
    BHS +25 ; main.c:2548      BHS L_260
.org 0x68EA
    LDI16 RP0,0x8837 ; main.c:2550      LDI16 RP0,c_637572736F72
.org 0x68EE
    LD R2,[0x8849] ; main.c:2551      LD R2,[c_616374697665]
.org 0x68F2
    LDI R3,0x00 ; main.c:2552      LDI R3,0
.org 0x68F5
    ADD16 RP1,RP1 ; main.c:2553      ADD16 RP1,RP1
.org 0x68F7
    ADD16 RP0,RP1 ; main.c:2554      ADD16 RP0,RP1
.org 0x68F9
    PUSH16 RP0 ; main.c:2555      PUSH16 RP0
.org 0x68FB
    LDX16 RP0,[RP0] ; main.c:2556      LDX16 RP0,[RP0]
.org 0x68FD
    INC16 RP0 ; main.c:2557      INC16 RP0
.org 0x68FF
    POP16 RP1 ; main.c:2558      POP16 RP1
.org 0x6901
    STX16 [RP1],RP0 ; main.c:2559      STX16 [RP1],RP0
.org 0x6903
    JMP 0x6C29 ; main.c:2562      JMP L_256
.org 0x6906
    LDXI16 RP0,[RP3+0] ; main.c:2565      LDXI16 RP0,[RP3+0]
.org 0x6909
    LDI16 RP1,0x021C ; main.c:2566      LDI16 RP1,0x021C
.org 0x690D
    CMP16 RP0,RP1 ; main.c:2567      CMP16 RP0,RP1
.org 0x690F
    BNE +20 ; main.c:2568      BNE L_262
.org 0x6911
    LD R0,[0x8849] ; main.c:2570      LD R0,[c_616374697665]
.org 0x6915
    LDI R1,0x00 ; main.c:2571      LDI R1,0
.org 0x6918
    LDI R1,0x00 ; main.c:2572      LDI R1,0
.org 0x691B
    PUSH16 RP0 ; main.c:2573      PUSH16 RP0
.org 0x691D
    CALL 0x7186 ; main.c:2574      CALL c_6D61726B5F616C6C
.org 0x6920
    ADJSP +2 ; main.c:2575      ADJSP +2
.org 0x6922
    JMP 0x6C29 ; main.c:2576      JMP L_263
.org 0x6925
    LDXI16 RP0,[RP3+0] ; main.c:2579      LDXI16 RP0,[RP3+0]
.org 0x6928
    LDI16 RP1,0x0006 ; main.c:2580      LDI16 RP1,0x0006
.org 0x692C
    CMP16 RP0,RP1 ; main.c:2581      CMP16 RP0,RP1
.org 0x692E
    BEQ +3 ; main.c:2582      BEQ +3
.org 0x6930
    JMP 0x6A52 ; main.c:2583      JMP L_264
.org 0x6933
    LDI16 RP0,0x884C ; main.c:2584      LDI16 RP0,c_736F72745F6D6F6465
.org 0x6937
    LD R2,[0x8849] ; main.c:2585      LD R2,[c_616374697665]
.org 0x693B
    LDI R3,0x00 ; main.c:2586      LDI R3,0
.org 0x693E
    ADD16 RP0,RP1 ; main.c:2587      ADD16 RP0,RP1
.org 0x6940
    PUSH16 RP0 ; main.c:2588      PUSH16 RP0
.org 0x6942
    LDI16 RP0,0x884C ; main.c:2589      LDI16 RP0,c_736F72745F6D6F6465
.org 0x6946
    LD R2,[0x8849] ; main.c:2590      LD R2,[c_616374697665]
.org 0x694A
    LDI R3,0x00 ; main.c:2591      LDI R3,0
.org 0x694D
    ADD16 RP0,RP1 ; main.c:2592      ADD16 RP0,RP1
.org 0x694F
    LDX R0,[RP0] ; main.c:2593      LDX R0,[RP0]
.org 0x6951
    LDI R1,0x00 ; main.c:2594      LDI R1,0
.org 0x6954
    INC16 RP0 ; main.c:2595      INC16 RP0
.org 0x6956
    ANDI R0,0x03 ; main.c:2596      ANDI R0,3
.org 0x6959
    LDI R1,0x00 ; main.c:2597      LDI R1,0
.org 0x695C
    LDI R1,0x00 ; main.c:2598      LDI R1,0
.org 0x695F
    POP16 RP1 ; main.c:2599      POP16 RP1
.org 0x6961
    STX [RP1],R0 ; main.c:2600      STX [RP1],R0
.org 0x6963
    LDI16 RP0,0x883F ; main.c:2601      LDI16 RP0,c_6469725F726573756C74
.org 0x6967
    LD R2,[0x8849] ; main.c:2602      LD R2,[c_616374697665]
.org 0x696B
    LDI R3,0x00 ; main.c:2603      LDI R3,0
.org 0x696E
    ADD16 RP1,RP1 ; main.c:2604      ADD16 RP1,RP1
.org 0x6970
    ADD16 RP0,RP1 ; main.c:2605      ADD16 RP0,RP1
.org 0x6972
    PUSH16 RP0 ; main.c:2606      PUSH16 RP0
.org 0x6974
    LD R0,[0x8849] ; main.c:2607      LD R0,[c_616374697665]
.org 0x6978
    LDI R1,0x00 ; main.c:2608      LDI R1,0
.org 0x697B
    LDI R1,0x00 ; main.c:2609      LDI R1,0
.org 0x697E
    PUSH16 RP0 ; main.c:2610      PUSH16 RP0
.org 0x6980
    CALL 0x7172 ; main.c:2611      CALL c_736F72745F70616E656C
.org 0x6983
    ADJSP +2 ; main.c:2612      ADJSP +2
.org 0x6985
    POP16 RP1 ; main.c:2613      POP16 RP1
.org 0x6987
    STX16 [RP1],RP0 ; main.c:2614      STX16 [RP1],RP0
.org 0x6989
    LDI16 RP0,0x8837 ; main.c:2615      LDI16 RP0,c_637572736F72
.org 0x698D
    LD R2,[0x8849] ; main.c:2616      LD R2,[c_616374697665]
.org 0x6991
    LDI R3,0x00 ; main.c:2617      LDI R3,0
.org 0x6994
    ADD16 RP1,RP1 ; main.c:2618      ADD16 RP1,RP1
.org 0x6996
    ADD16 RP0,RP1 ; main.c:2619      ADD16 RP0,RP1
.org 0x6998
    PUSH16 RP0 ; main.c:2620      PUSH16 RP0
.org 0x699A
    LDI16 RP0,0x0000 ; main.c:2621      LDI16 RP0,0x0000
.org 0x699E
    POP16 RP1 ; main.c:2622      POP16 RP1
.org 0x69A0
    STX16 [RP1],RP0 ; main.c:2623      STX16 [RP1],RP0
.org 0x69A2
    LDI16 RP0,0x883B ; main.c:2624      LDI16 RP0,c_746F70
.org 0x69A6
    LD R2,[0x8849] ; main.c:2625      LD R2,[c_616374697665]
.org 0x69AA
    LDI R3,0x00 ; main.c:2626      LDI R3,0
.org 0x69AD
    ADD16 RP1,RP1 ; main.c:2627      ADD16 RP1,RP1
.org 0x69AF
    ADD16 RP0,RP1 ; main.c:2628      ADD16 RP0,RP1
.org 0x69B1
    PUSH16 RP0 ; main.c:2629      PUSH16 RP0
.org 0x69B3
    LDI16 RP0,0x0000 ; main.c:2630      LDI16 RP0,0x0000
.org 0x69B7
    POP16 RP1 ; main.c:2631      POP16 RP1
.org 0x69B9
    STX16 [RP1],RP0 ; main.c:2632      STX16 [RP1],RP0
.org 0x69BB
    LDI16 RP0,0x884C ; main.c:2634      LDI16 RP0,c_736F72745F6D6F6465
.org 0x69BF
    LD R2,[0x8849] ; main.c:2635      LD R2,[c_616374697665]
.org 0x69C3
    LDI R3,0x00 ; main.c:2636      LDI R3,0
.org 0x69C6
    ADD16 RP0,RP1 ; main.c:2637      ADD16 RP0,RP1
.org 0x69C8
    LDX R0,[RP0] ; main.c:2638      LDX R0,[RP0]
.org 0x69CA
    LDI R1,0x00 ; main.c:2639      LDI R1,0
.org 0x69CD
    OR R0,R1 ; main.c:2640      OR R0,R1
.org 0x69CF
    BNE +19 ; main.c:2641      BNE L_267
.org 0x69D1
    LDI16 RP0,0x6EC1 ; main.c:2643      LDI16 RP0,str_13
.org 0x69D5
    PUSH16 RP0 ; main.c:2644      PUSH16 RP0
.org 0x69D7
    LDI16 RP0,0x0000 ; main.c:2645      LDI16 RP0,0x0000
.org 0x69DB
    PUSH16 RP0 ; main.c:2646      PUSH16 RP0
.org 0x69DD
    CALL 0x5A38 ; main.c:2647      CALL c_7365745F737461747573
.org 0x69E0
    ADJSP +4 ; main.c:2648      ADJSP +4
.org 0x69E2
    JR +107 ; main.c:2649      JR L_268
.org 0x69E4
    LDI16 RP0,0x884C ; main.c:2651      LDI16 RP0,c_736F72745F6D6F6465
.org 0x69E8
    LD R2,[0x8849] ; main.c:2652      LD R2,[c_616374697665]
.org 0x69EC
    LDI R3,0x00 ; main.c:2653      LDI R3,0
.org 0x69EF
    ADD16 RP0,RP1 ; main.c:2654      ADD16 RP0,RP1
.org 0x69F1
    LDX R0,[RP0] ; main.c:2655      LDX R0,[RP0]
.org 0x69F3
    LDI R1,0x00 ; main.c:2656      LDI R1,0
.org 0x69F6
    LDI16 RP1,0x0001 ; main.c:2657      LDI16 RP1,0x0001
.org 0x69FA
    CMP16 RP0,RP1 ; main.c:2658      CMP16 RP0,RP1
.org 0x69FC
    BNE +19 ; main.c:2659      BNE L_269
.org 0x69FE
    LDI16 RP0,0x6ECC ; main.c:2661      LDI16 RP0,str_14
.org 0x6A02
    PUSH16 RP0 ; main.c:2662      PUSH16 RP0
.org 0x6A04
    LDI16 RP0,0x0000 ; main.c:2663      LDI16 RP0,0x0000
.org 0x6A08
    PUSH16 RP0 ; main.c:2664      PUSH16 RP0
.org 0x6A0A
    CALL 0x5A38 ; main.c:2665      CALL c_7365745F737461747573
.org 0x6A0D
    ADJSP +4 ; main.c:2666      ADJSP +4
.org 0x6A0F
    JR +62 ; main.c:2667      JR L_270
.org 0x6A11
    LDI16 RP0,0x884C ; main.c:2669      LDI16 RP0,c_736F72745F6D6F6465
.org 0x6A15
    LD R2,[0x8849] ; main.c:2670      LD R2,[c_616374697665]
.org 0x6A19
    LDI R3,0x00 ; main.c:2671      LDI R3,0
.org 0x6A1C
    ADD16 RP0,RP1 ; main.c:2672      ADD16 RP0,RP1
.org 0x6A1E
    LDX R0,[RP0] ; main.c:2673      LDX R0,[RP0]
.org 0x6A20
    LDI R1,0x00 ; main.c:2674      LDI R1,0
.org 0x6A23
    LDI16 RP1,0x0002 ; main.c:2675      LDI16 RP1,0x0002
.org 0x6A27
    CMP16 RP0,RP1 ; main.c:2676      CMP16 RP0,RP1
.org 0x6A29
    BNE +19 ; main.c:2677      BNE L_271
.org 0x6A2B
    LDI16 RP0,0x6EDC ; main.c:2679      LDI16 RP0,str_15
.org 0x6A2F
    PUSH16 RP0 ; main.c:2680      PUSH16 RP0
.org 0x6A31
    LDI16 RP0,0x0000 ; main.c:2681      LDI16 RP0,0x0000
.org 0x6A35
    PUSH16 RP0 ; main.c:2682      PUSH16 RP0
.org 0x6A37
    CALL 0x5A38 ; main.c:2683      CALL c_7365745F737461747573
.org 0x6A3A
    ADJSP +4 ; main.c:2684      ADJSP +4
.org 0x6A3C
    JR +17 ; main.c:2685      JR L_272
.org 0x6A3E
    LDI16 RP0,0x6EE7 ; main.c:2687      LDI16 RP0,str_16
.org 0x6A42
    PUSH16 RP0 ; main.c:2688      PUSH16 RP0
.org 0x6A44
    LDI16 RP0,0x0000 ; main.c:2689      LDI16 RP0,0x0000
.org 0x6A48
    PUSH16 RP0 ; main.c:2690      PUSH16 RP0
.org 0x6A4A
    CALL 0x5A38 ; main.c:2691      CALL c_7365745F737461747573
.org 0x6A4D
    ADJSP +4 ; main.c:2692      ADJSP +4
.org 0x6A4F
    JMP 0x6C29 ; main.c:2697      JMP L_265
.org 0x6A52
    LDXI16 RP0,[RP3+0] ; main.c:2700      LDXI16 RP0,[RP3+0]
.org 0x6A55
    LDI16 RP1,0x0003 ; main.c:2701      LDI16 RP1,0x0003
.org 0x6A59
    CMP16 RP0,RP1 ; main.c:2702      CMP16 RP0,RP1
.org 0x6A5B
    BEQ +31 ; main.c:2703      BEQ L_279
.org 0x6A5D
    LDXI16 RP0,[RP3+0] ; main.c:2705      LDXI16 RP0,[RP3+0]
.org 0x6A60
    LDI16 RP1,0x000B ; main.c:2706      LDI16 RP1,0x000B
.org 0x6A64
    CMP16 RP0,RP1 ; main.c:2707      CMP16 RP0,RP1
.org 0x6A66
    LDI16 RP0,0x0001 ; main.c:2708      LDI16 RP0,1
.org 0x6A6A
    BEQ +4 ; main.c:2709      BEQ +4
.org 0x6A6C
    LDI16 RP0,0x0000 ; main.c:2710      LDI16 RP0,0
.org 0x6A70
    OR R0,R1 ; main.c:2711      OR R0,R1
.org 0x6A72
    LDI16 RP0,0x0000 ; main.c:2712      LDI16 RP0,0
.org 0x6A76
    BEQ +2 ; main.c:2713      BEQ +2
.org 0x6A78
    INC16 RP0 ; main.c:2714      INC16 RP0
.org 0x6A7A
    JR +4 ; main.c:2715      JR L_280
.org 0x6A7C
    LDI16 RP0,0x0001 ; main.c:2717      LDI16 RP0,1
.org 0x6A80
    OR R0,R1 ; main.c:2719      OR R0,R1
.org 0x6A82
    BNE +31 ; main.c:2720      BNE L_277
.org 0x6A84
    LDXI16 RP0,[RP3+0] ; main.c:2722      LDXI16 RP0,[RP3+0]
.org 0x6A87
    LDI16 RP1,0x0083 ; main.c:2723      LDI16 RP1,0x0083
.org 0x6A8B
    CMP16 RP0,RP1 ; main.c:2724      CMP16 RP0,RP1
.org 0x6A8D
    LDI16 RP0,0x0001 ; main.c:2725      LDI16 RP0,1
.org 0x6A91
    BEQ +4 ; main.c:2726      BEQ +4
.org 0x6A93
    LDI16 RP0,0x0000 ; main.c:2727      LDI16 RP0,0
.org 0x6A97
    OR R0,R1 ; main.c:2728      OR R0,R1
.org 0x6A99
    LDI16 RP0,0x0000 ; main.c:2729      LDI16 RP0,0
.org 0x6A9D
    BEQ +2 ; main.c:2730      BEQ +2
.org 0x6A9F
    INC16 RP0 ; main.c:2731      INC16 RP0
.org 0x6AA1
    JR +4 ; main.c:2732      JR L_278
.org 0x6AA3
    LDI16 RP0,0x0001 ; main.c:2734      LDI16 RP0,1
.org 0x6AA7
    OR R0,R1 ; main.c:2736      OR R0,R1
.org 0x6AA9
    BNE +31 ; main.c:2737      BNE L_275
.org 0x6AAB
    LDXI16 RP0,[RP3+0] ; main.c:2739      LDXI16 RP0,[RP3+0]
.org 0x6AAE
    LDI16 RP1,0x000A ; main.c:2740      LDI16 RP1,0x000A
.org 0x6AB2
    CMP16 RP0,RP1 ; main.c:2741      CMP16 RP0,RP1
.org 0x6AB4
    LDI16 RP0,0x0001 ; main.c:2742      LDI16 RP0,1
.org 0x6AB8
    BEQ +4 ; main.c:2743      BEQ +4
.org 0x6ABA
    LDI16 RP0,0x0000 ; main.c:2744      LDI16 RP0,0
.org 0x6ABE
    OR R0,R1 ; main.c:2745      OR R0,R1
.org 0x6AC0
    LDI16 RP0,0x0000 ; main.c:2746      LDI16 RP0,0
.org 0x6AC4
    BEQ +2 ; main.c:2747      BEQ +2
.org 0x6AC6
    INC16 RP0 ; main.c:2748      INC16 RP0
.org 0x6AC8
    JR +4 ; main.c:2749      JR L_276
.org 0x6ACA
    LDI16 RP0,0x0001 ; main.c:2751      LDI16 RP0,1
.org 0x6ACE
    OR R0,R1 ; main.c:2753      OR R0,R1
.org 0x6AD0
    BEQ +109 ; main.c:2754      BEQ L_273
.org 0x6AD2
    LDI16 RP0,0x883F ; main.c:2757      LDI16 RP0,c_6469725F726573756C74
.org 0x6AD6
    LD R2,[0x8849] ; main.c:2758      LD R2,[c_616374697665]
.org 0x6ADA
    LDI R3,0x00 ; main.c:2759      LDI R3,0
.org 0x6ADD
    ADD16 RP1,RP1 ; main.c:2760      ADD16 RP1,RP1
.org 0x6ADF
    ADD16 RP0,RP1 ; main.c:2761      ADD16 RP0,RP1
.org 0x6AE1
    LDX16 RP0,[RP0] ; main.c:2762      LDX16 RP0,[RP0]
.org 0x6AE3
    OR R0,R1 ; main.c:2763      OR R0,R1
.org 0x6AE5
    LDI16 RP0,0x0000 ; main.c:2764      LDI16 RP0,0
.org 0x6AE9
    BNE +2 ; main.c:2765      BNE +2
.org 0x6AEB
    INC16 RP0 ; main.c:2766      INC16 RP0
.org 0x6AED
    OR R0,R1 ; main.c:2767      OR R0,R1
.org 0x6AEF
    BEQ +51 ; main.c:2768      BEQ L_284
.org 0x6AF1
    LDI16 RP0,0x883F ; main.c:2770      LDI16 RP0,c_6469725F726573756C74
.org 0x6AF5
    PUSH16 RP0 ; main.c:2771      PUSH16 RP0
.org 0x6AF7
    LDI16 RP0,0x0001 ; main.c:2772      LDI16 RP0,0x0001
.org 0x6AFB
    LD R2,[0x8849] ; main.c:2773      LD R2,[c_616374697665]
.org 0x6AFF
    LDI R3,0x00 ; main.c:2774      LDI R3,0
.org 0x6B02
    SUB16 RP0,RP1 ; main.c:2775      SUB16 RP0,RP1
.org 0x6B04
    MOV16 RP1,RP0 ; main.c:2776      MOV16 RP1,RP0
.org 0x6B06
    POP16 RP0 ; main.c:2777      POP16 RP0
.org 0x6B08
    ADD16 RP1,RP1 ; main.c:2778      ADD16 RP1,RP1
.org 0x6B0A
    ADD16 RP0,RP1 ; main.c:2779      ADD16 RP0,RP1
.org 0x6B0C
    LDX16 RP0,[RP0] ; main.c:2780      LDX16 RP0,[RP0]
.org 0x6B0E
    OR R0,R1 ; main.c:2781      OR R0,R1
.org 0x6B10
    LDI16 RP0,0x0000 ; main.c:2782      LDI16 RP0,0
.org 0x6B14
    BNE +2 ; main.c:2783      BNE +2
.org 0x6B16
    INC16 RP0 ; main.c:2784      INC16 RP0
.org 0x6B18
    OR R0,R1 ; main.c:2785      OR R0,R1
.org 0x6B1A
    LDI16 RP0,0x0000 ; main.c:2786      LDI16 RP0,0
.org 0x6B1E
    BEQ +2 ; main.c:2787      BEQ +2
.org 0x6B20
    INC16 RP0 ; main.c:2788      INC16 RP0
.org 0x6B22
    JR +4 ; main.c:2789      JR L_285
.org 0x6B24
    LDI16 RP0,0x0000 ; main.c:2791      LDI16 RP0,0
.org 0x6B28
    OR R0,R1 ; main.c:2793      OR R0,R1
.org 0x6B2A
    BEQ +16 ; main.c:2794      BEQ L_282
.org 0x6B2C
    LDXI16 RP0,[RP3+0] ; main.c:2796      LDXI16 RP0,[RP3+0]
.org 0x6B2F
    LDI R1,0x00 ; main.c:2797      LDI R1,0
.org 0x6B32
    PUSH16 RP0 ; main.c:2798      PUSH16 RP0
.org 0x6B34
    CALL 0x726C ; main.c:2799      CALL c_6F7065726174696F6E
.org 0x6B37
    ADJSP +2 ; main.c:2800      ADJSP +2
.org 0x6B39
    CALL 0x5B7C ; main.c:2801      CALL c_6368726F6D65
.org 0x6B3C
    JMP 0x6C29 ; main.c:2805      JMP L_274
.org 0x6B3F
    LDXI16 RP0,[RP3+0] ; main.c:2808      LDXI16 RP0,[RP3+0]
.org 0x6B42
    LDI16 RP1,0x0004 ; main.c:2809      LDI16 RP1,0x0004
.org 0x6B46
    CMP16 RP0,RP1 ; main.c:2810      CMP16 RP0,RP1
.org 0x6B48
    BNE +39 ; main.c:2811      BNE L_291
.org 0x6B4A
    LDI16 RP0,0x883F ; main.c:2813      LDI16 RP0,c_6469725F726573756C74
.org 0x6B4E
    LD R2,[0x8849] ; main.c:2814      LD R2,[c_616374697665]
.org 0x6B52
    LDI R3,0x00 ; main.c:2815      LDI R3,0
.org 0x6B55
    ADD16 RP1,RP1 ; main.c:2816      ADD16 RP1,RP1
.org 0x6B57
    ADD16 RP0,RP1 ; main.c:2817      ADD16 RP0,RP1
.org 0x6B59
    LDX16 RP0,[RP0] ; main.c:2818      LDX16 RP0,[RP0]
.org 0x6B5B
    OR R0,R1 ; main.c:2819      OR R0,R1
.org 0x6B5D
    LDI16 RP0,0x0000 ; main.c:2820      LDI16 RP0,0
.org 0x6B61
    BNE +2 ; main.c:2821      BNE +2
.org 0x6B63
    INC16 RP0 ; main.c:2822      INC16 RP0
.org 0x6B65
    OR R0,R1 ; main.c:2823      OR R0,R1
.org 0x6B67
    LDI16 RP0,0x0000 ; main.c:2824      LDI16 RP0,0
.org 0x6B6B
    BEQ +2 ; main.c:2825      BEQ +2
.org 0x6B6D
    INC16 RP0 ; main.c:2826      INC16 RP0
.org 0x6B6F
    JR +4 ; main.c:2827      JR L_292
.org 0x6B71
    LDI16 RP0,0x0000 ; main.c:2829      LDI16 RP0,0
.org 0x6B75
    OR R0,R1 ; main.c:2831      OR R0,R1
.org 0x6B77
    BEQ +29 ; main.c:2832      BEQ L_289
.org 0x6B79
    LDI16 RP0,0x8833 ; main.c:2834      LDI16 RP0,c_636F756E7473
.org 0x6B7D
    LD R2,[0x8849] ; main.c:2835      LD R2,[c_616374697665]
.org 0x6B81
    LDI R3,0x00 ; main.c:2836      LDI R3,0
.org 0x6B84
    ADD16 RP1,RP1 ; main.c:2837      ADD16 RP1,RP1
.org 0x6B86
    ADD16 RP0,RP1 ; main.c:2838      ADD16 RP0,RP1
.org 0x6B88
    LDX16 RP0,[RP0] ; main.c:2839      LDX16 RP0,[RP0]
.org 0x6B8A
    OR R0,R1 ; main.c:2840      OR R0,R1
.org 0x6B8C
    LDI16 RP0,0x0000 ; main.c:2841      LDI16 RP0,0
.org 0x6B90
    BEQ +2 ; main.c:2842      BEQ +2
.org 0x6B92
    INC16 RP0 ; main.c:2843      INC16 RP0
.org 0x6B94
    JR +4 ; main.c:2844      JR L_290
.org 0x6B96
    LDI16 RP0,0x0000 ; main.c:2846      LDI16 RP0,0
.org 0x6B9A
    OR R0,R1 ; main.c:2848      OR R0,R1
.org 0x6B9C
    BNE +3 ; main.c:2849      BNE +3
.org 0x6B9E
    JMP 0x6C1F ; main.c:2850      JMP L_287
.org 0x6BA1
    LD R0,[0x8849] ; main.c:2852      LD R0,[c_616374697665]
.org 0x6BA5
    LDI R1,0x00 ; main.c:2853      LDI R1,0
.org 0x6BA8
    LDI R1,0x00 ; main.c:2854      LDI R1,0
.org 0x6BAB
    PUSH16 RP0 ; main.c:2855      PUSH16 RP0
.org 0x6BAD
    LDI16 RP0,0x8837 ; main.c:2856      LDI16 RP0,c_637572736F72
.org 0x6BB1
    LD R2,[0x8849] ; main.c:2857      LD R2,[c_616374697665]
.org 0x6BB5
    LDI R3,0x00 ; main.c:2858      LDI R3,0
.org 0x6BB8
    ADD16 RP1,RP1 ; main.c:2859      ADD16 RP1,RP1
.org 0x6BBA
    ADD16 RP0,RP1 ; main.c:2860      ADD16 RP0,RP1
.org 0x6BBC
    LDX16 RP0,[RP0] ; main.c:2861      LDX16 RP0,[RP0]
.org 0x6BBE
    PUSH16 RP0 ; main.c:2862      PUSH16 RP0
.org 0x6BC0
    LDI16 RP0,0x884E ; main.c:2863      LDI16 RP0,c_656E747279
.org 0x6BC4
    PUSH16 RP0 ; main.c:2864      PUSH16 RP0
.org 0x6BC6
    CALL 0x3DB3 ; main.c:2865      CALL c_63616368655F72656164
.org 0x6BC9
    ADJSP +6 ; main.c:2866      ADJSP +6
.org 0x6BCB
    OR R0,R1 ; main.c:2867      OR R0,R1
.org 0x6BCD
    LDI16 RP0,0x0000 ; main.c:2868      LDI16 RP0,0
.org 0x6BD1
    BNE +2 ; main.c:2869      BNE +2
.org 0x6BD3
    INC16 RP0 ; main.c:2870      INC16 RP0
.org 0x6BD5
    OR R0,R1 ; main.c:2871      OR R0,R1
.org 0x6BD7
    BEQ +43 ; main.c:2872      BEQ L_296
.org 0x6BD9
    LDI16 RP0,0x884E ; main.c:2874      LDI16 RP0,c_656E747279
.org 0x6BDD
    LDI16 RP1,0x000B ; main.c:2875      LDI16 RP1,0x000B
.org 0x6BE1
    ADD16 RP0,RP1 ; main.c:2876      ADD16 RP0,RP1
.org 0x6BE3
    LDX R0,[RP0] ; main.c:2877      LDX R0,[RP0]
.org 0x6BE5
    LDI R1,0x00 ; main.c:2878      LDI R1,0
.org 0x6BE8
    ANDI R0,0x10 ; main.c:2879      ANDI R0,16
.org 0x6BEB
    LDI R1,0x00 ; main.c:2880      LDI R1,0
.org 0x6BEE
    OR R0,R1 ; main.c:2881      OR R0,R1
.org 0x6BF0
    LDI16 RP0,0x0000 ; main.c:2882      LDI16 RP0,0
.org 0x6BF4
    BNE +2 ; main.c:2883      BNE +2
.org 0x6BF6
    INC16 RP0 ; main.c:2884      INC16 RP0
.org 0x6BF8
    OR R0,R1 ; main.c:2885      OR R0,R1
.org 0x6BFA
    LDI16 RP0,0x0000 ; main.c:2886      LDI16 RP0,0
.org 0x6BFE
    BEQ +2 ; main.c:2887      BEQ +2
.org 0x6C00
    INC16 RP0 ; main.c:2888      INC16 RP0
.org 0x6C02
    JR +4 ; main.c:2889      JR L_297
.org 0x6C04
    LDI16 RP0,0x0000 ; main.c:2891      LDI16 RP0,0
.org 0x6C08
    OR R0,R1 ; main.c:2893      OR R0,R1
.org 0x6C0A
    BEQ +17 ; main.c:2894      BEQ L_294
.org 0x6C0C
    LDI16 RP0,0x0001 ; main.c:2896      LDI16 RP0,0x0001
.org 0x6C10
    LDI R1,0x00 ; main.c:2897      LDI R1,0
.org 0x6C13
    PUSH16 RP0 ; main.c:2898      PUSH16 RP0
.org 0x6C15
    CALL 0x6F96 ; main.c:2899      CALL c_6F70656E5F746F6F6C
.org 0x6C18
    ADJSP +2 ; main.c:2900      ADJSP +2
.org 0x6C1A
    CALL 0x5B7C ; main.c:2901      CALL c_6368726F6D65
.org 0x6C1D
    JR +10 ; main.c:2905      JR L_288
.org 0x6C1F
    LDI16 RP0,0x0000 ; main.c:2908      LDI16 RP0,0x0000
.org 0x6C23
    LDI R1,0x00 ; main.c:2909      LDI R1,0
.org 0x6C26
    STXI [RP3+2],R0 ; main.c:2910      STXI [RP3+2],R0
.org 0x6C29
    LDI16 RP0,0x8837 ; main.c:2929      LDI16 RP0,c_637572736F72
.org 0x6C2D
    LD R2,[0x8849] ; main.c:2930      LD R2,[c_616374697665]
.org 0x6C31
    LDI R3,0x00 ; main.c:2931      LDI R3,0
.org 0x6C34
    ADD16 RP1,RP1 ; main.c:2932      ADD16 RP1,RP1
.org 0x6C36
    ADD16 RP0,RP1 ; main.c:2933      ADD16 RP0,RP1
.org 0x6C38
    LDX16 RP0,[RP0] ; main.c:2934      LDX16 RP0,[RP0]
.org 0x6C3A
    PUSH16 RP0 ; main.c:2935      PUSH16 RP0
.org 0x6C3C
    LDI16 RP0,0x883B ; main.c:2936      LDI16 RP0,c_746F70
.org 0x6C40
    LD R2,[0x8849] ; main.c:2937      LD R2,[c_616374697665]
.org 0x6C44
    LDI R3,0x00 ; main.c:2938      LDI R3,0
.org 0x6C47
    ADD16 RP1,RP1 ; main.c:2939      ADD16 RP1,RP1
.org 0x6C49
    ADD16 RP0,RP1 ; main.c:2940      ADD16 RP0,RP1
.org 0x6C4B
    LDX16 RP0,[RP0] ; main.c:2941      LDX16 RP0,[RP0]
.org 0x6C4D
    MOV16 RP1,RP0 ; main.c:2942      MOV16 RP1,RP0
.org 0x6C4F
    POP16 RP0 ; main.c:2943      POP16 RP0
.org 0x6C51
    CMP16 RP0,RP1 ; main.c:2944      CMP16 RP0,RP1
.org 0x6C53
    BHS +38 ; main.c:2945      BHS L_299
.org 0x6C55
    LDI16 RP0,0x883B ; main.c:2947      LDI16 RP0,c_746F70
.org 0x6C59
    LD R2,[0x8849] ; main.c:2948      LD R2,[c_616374697665]
.org 0x6C5D
    LDI R3,0x00 ; main.c:2949      LDI R3,0
.org 0x6C60
    ADD16 RP1,RP1 ; main.c:2950      ADD16 RP1,RP1
.org 0x6C62
    ADD16 RP0,RP1 ; main.c:2951      ADD16 RP0,RP1
.org 0x6C64
    PUSH16 RP0 ; main.c:2952      PUSH16 RP0
.org 0x6C66
    LDI16 RP0,0x8837 ; main.c:2953      LDI16 RP0,c_637572736F72
.org 0x6C6A
    LD R2,[0x8849] ; main.c:2954      LD R2,[c_616374697665]
.org 0x6C6E
    LDI R3,0x00 ; main.c:2955      LDI R3,0
.org 0x6C71
    ADD16 RP1,RP1 ; main.c:2956      ADD16 RP1,RP1
.org 0x6C73
    ADD16 RP0,RP1 ; main.c:2957      ADD16 RP0,RP1
.org 0x6C75
    LDX16 RP0,[RP0] ; main.c:2958      LDX16 RP0,[RP0]
.org 0x6C77
    POP16 RP1 ; main.c:2959      POP16 RP1
.org 0x6C79
    STX16 [RP1],RP0 ; main.c:2960      STX16 [RP1],RP0
.org 0x6C7B
    LDI16 RP0,0x8837 ; main.c:2963      LDI16 RP0,c_637572736F72
.org 0x6C7F
    LD R2,[0x8849] ; main.c:2964      LD R2,[c_616374697665]
.org 0x6C83
    LDI R3,0x00 ; main.c:2965      LDI R3,0
.org 0x6C86
    ADD16 RP1,RP1 ; main.c:2966      ADD16 RP1,RP1
.org 0x6C88
    ADD16 RP0,RP1 ; main.c:2967      ADD16 RP0,RP1
.org 0x6C8A
    LDX16 RP0,[RP0] ; main.c:2968      LDX16 RP0,[RP0]
.org 0x6C8C
    PUSH16 RP0 ; main.c:2969      PUSH16 RP0
.org 0x6C8E
    LDI16 RP0,0x883B ; main.c:2970      LDI16 RP0,c_746F70
.org 0x6C92
    LD R2,[0x8849] ; main.c:2971      LD R2,[c_616374697665]
.org 0x6C96
    LDI R3,0x00 ; main.c:2972      LDI R3,0
.org 0x6C99
    ADD16 RP1,RP1 ; main.c:2973      ADD16 RP1,RP1
.org 0x6C9B
    ADD16 RP0,RP1 ; main.c:2974      ADD16 RP0,RP1
.org 0x6C9D
    LDX16 RP0,[RP0] ; main.c:2975      LDX16 RP0,[RP0]
.org 0x6C9F
    LDI16 RP1,0x0014 ; main.c:2976      LDI16 RP1,0x0014
.org 0x6CA3
    ADD16 RP0,RP1 ; main.c:2977      ADD16 RP0,RP1
.org 0x6CA5
    MOV16 RP1,RP0 ; main.c:2978      MOV16 RP1,RP0
.org 0x6CA7
    POP16 RP0 ; main.c:2979      POP16 RP0
.org 0x6CA9
    CMP16 RP0,RP1 ; main.c:2980      CMP16 RP0,RP1
.org 0x6CAB
    BLO +44 ; main.c:2981      BLO L_301
.org 0x6CAD
    LDI16 RP0,0x883B ; main.c:2983      LDI16 RP0,c_746F70
.org 0x6CB1
    LD R2,[0x8849] ; main.c:2984      LD R2,[c_616374697665]
.org 0x6CB5
    LDI R3,0x00 ; main.c:2985      LDI R3,0
.org 0x6CB8
    ADD16 RP1,RP1 ; main.c:2986      ADD16 RP1,RP1
.org 0x6CBA
    ADD16 RP0,RP1 ; main.c:2987      ADD16 RP0,RP1
.org 0x6CBC
    PUSH16 RP0 ; main.c:2988      PUSH16 RP0
.org 0x6CBE
    LDI16 RP0,0x8837 ; main.c:2989      LDI16 RP0,c_637572736F72
.org 0x6CC2
    LD R2,[0x8849] ; main.c:2990      LD R2,[c_616374697665]
.org 0x6CC6
    LDI R3,0x00 ; main.c:2991      LDI R3,0
.org 0x6CC9
    ADD16 RP1,RP1 ; main.c:2992      ADD16 RP1,RP1
.org 0x6CCB
    ADD16 RP0,RP1 ; main.c:2993      ADD16 RP0,RP1
.org 0x6CCD
    LDX16 RP0,[RP0] ; main.c:2994      LDX16 RP0,[RP0]
.org 0x6CCF
    LDI16 RP1,0x0013 ; main.c:2995      LDI16 RP1,0x0013
.org 0x6CD3
    SUB16 RP0,RP1 ; main.c:2996      SUB16 RP0,RP1
.org 0x6CD5
    POP16 RP1 ; main.c:2997      POP16 RP1
.org 0x6CD7
    STX16 [RP1],RP0 ; main.c:2998      STX16 [RP1],RP0
.org 0x6CD9
    LDXI R0,[RP3+2] ; main.c:3001      LDXI R0,[RP3+2]
.org 0x6CDC
    LDI R1,0x00 ; main.c:3002      LDI R1,0
.org 0x6CDF
    OR R0,R1 ; main.c:3003      OR R0,R1
.org 0x6CE1
    BEQ +3 ; main.c:3004      BEQ L_303
.org 0x6CE3
    CALL 0x6116 ; main.c:3006      CALL fn_draw_109
.org 0x6CE6
    JMP 0x63CD ; main.c:3011      JMP L_186
.org 0x6CE9
    LDI16 RP0,0x0000 ; main.c:3015      LDI16 RP0,0x0000
.org 0x6CED
    JR +4 ; main.c:3016      JR L_156
.org 0x6CEF
    LDI16 RP0,0x0000 ; main.c:3018      LDI16 RP0,0
.org 0x6CF3
    LDI16 RP1,0x000C ; main.c:3020      LDI16 RP1,12
.org 0x6CF7
    ADD16 RP3,RP1 ; main.c:3021      ADD16 RP3,RP1
.org 0x6CF9
    RET ; main.c:3022      RET
.org 0x6CFA
    HALT ; main.c:3024      HALT
.org 0x6CFB
    JR -3 ; main.c:3025      JR __frame_fault
.org 0x6CFD
    LDI16 RP2,0x0000 ; main.c:3028      LDI16 RP2,0
.org 0x6D01
    SHR R3 ; main.c:3030      SHR R3
.org 0x6D03
    RCR R2 ; main.c:3031      RCR R2
.org 0x6D05
    BCC +2 ; main.c:3032      BCC __mul_next
.org 0x6D07
    ADD16 RP2,RP0 ; main.c:3033      ADD16 RP2,RP0
.org 0x6D09
    ADD16 RP0,RP0 ; main.c:3035      ADD16 RP0,RP0
.org 0x6D0B
    TEST R3,R3 ; main.c:3036      TEST R3,R3
.org 0x6D0D
    BNE -14 ; main.c:3037      BNE __mul_loop
.org 0x6D0F
    TEST R2,R2 ; main.c:3038      TEST R2,R2
.org 0x6D11
    BNE -18 ; main.c:3039      BNE __mul_loop
.org 0x6D13
    MOV16 RP0,RP2 ; main.c:3040      MOV16 RP0,RP2
.org 0x6D15
    RET ; main.c:3041      RET
.org 0x6D16
    PUSH16 RP3 ; main.c:3046      PUSH16 RP3
.org 0x6D18
    LDI R7,0x00 ; main.c:3047      LDI R7,0
.org 0x6D1B
    TEST R1,R1 ; main.c:3048      TEST R1,R1
.org 0x6D1D
    BPL +9 ; main.c:3049      BPL __div_rhs
.org 0x6D1F
    NOT R0 ; main.c:3050      NOT R0
.org 0x6D21
    NOT R1 ; main.c:3051      NOT R1
.org 0x6D23
    INC16 RP0 ; main.c:3052      INC16 RP0
.org 0x6D25
    LDI R7,0x03 ; main.c:3053      LDI R7,3
.org 0x6D28
    TEST R3,R3 ; main.c:3055      TEST R3,R3
.org 0x6D2A
    BPL +16 ; main.c:3056      BPL __div_run
.org 0x6D2C
    NOT R2 ; main.c:3057      NOT R2
.org 0x6D2E
    NOT R3 ; main.c:3058      NOT R3
.org 0x6D30
    INC16 RP1 ; main.c:3059      INC16 RP1
.org 0x6D32
    XORI R7,0x01 ; main.c:3060      XORI R7,1
.org 0x6D35
    JR +5 ; main.c:3061      JR __div_run
.org 0x6D37
    PUSH16 RP3 ; main.c:3063      PUSH16 RP3
.org 0x6D39
    LDI R7,0x00 ; main.c:3064      LDI R7,0
.org 0x6D3C
    MOV R6,R2 ; main.c:3066      MOV R6,R2
.org 0x6D3E
    OR R6,R3 ; main.c:3067      OR R6,R3
.org 0x6D40
    BEQ +46 ; main.c:3068      BEQ __div_zero
.org 0x6D42
    LDI R6,0x10 ; main.c:3069      LDI R6,16
.org 0x6D45
    LDI16 RP2,0x0000 ; main.c:3070      LDI16 RP2,0
.org 0x6D49
    ADD16 RP0,RP0 ; main.c:3072      ADD16 RP0,RP0
.org 0x6D4B
    ADC16 RP2,RP2 ; main.c:3073      ADC16 RP2,RP2
.org 0x6D4D
    CMP16 RP2,RP1 ; main.c:3074      CMP16 RP2,RP1
.org 0x6D4F
    BLO +4 ; main.c:3075      BLO __div_next
.org 0x6D51
    SUB16 RP2,RP1 ; main.c:3076      SUB16 RP2,RP1
.org 0x6D53
    INC16 RP0 ; main.c:3077      INC16 RP0
.org 0x6D55
    DEC R6 ; main.c:3079      DEC R6
.org 0x6D57
    BNE -16 ; main.c:3080      BNE __div_loop
.org 0x6D59
    SHR R7 ; main.c:3081      SHR R7
.org 0x6D5B
    BCC +6 ; main.c:3082      BCC __div_sign_r
.org 0x6D5D
    NOT R0 ; main.c:3083      NOT R0
.org 0x6D5F
    NOT R1 ; main.c:3084      NOT R1
.org 0x6D61
    INC16 RP0 ; main.c:3085      INC16 RP0
.org 0x6D63
    SHR R7 ; main.c:3087      SHR R7
.org 0x6D65
    BCC +6 ; main.c:3088      BCC __div_done
.org 0x6D67
    NOT R4 ; main.c:3089      NOT R4
.org 0x6D69
    NOT R5 ; main.c:3090      NOT R5
.org 0x6D6B
    INC16 RP2 ; main.c:3091      INC16 RP2
.org 0x6D6D
    POP16 RP3 ; main.c:3093      POP16 RP3
.org 0x6D6F
    RET ; main.c:3094      RET
.org 0x6D70
    HALT ; main.c:3096      HALT
.org 0x6D71
    JR -3 ; main.c:3097      JR __div_zero
.org 0x6D73
    LDXI16 RP2,[RP0+0] ; main.c:3099      LDXI16 RP2,[RP0+0]
.org 0x6D76
    STXI16 [RP1+0],RP2 ; main.c:3100      STXI16 [RP1+0],RP2
.org 0x6D79
    LDXI16 RP2,[RP0+2] ; main.c:3101      LDXI16 RP2,[RP0+2]
.org 0x6D7C
    STXI16 [RP1+2],RP2 ; main.c:3102      STXI16 [RP1+2],RP2
.org 0x6D7F
    RET ; main.c:3103      RET
.org 0x6D80
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6D90
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6DA0
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6DA9
    .byte 0x43,0x4F,0x50,0x59,0x3A,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6DB9
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6DC9
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6DD2
    .byte 0x2F,0x00
.org 0x6DD4
    .byte 0x45,0x53,0x43,0x20,0x43,0x41,0x4E,0x43,0x45,0x4C,0x20,0x28,0x43,0x55,0x52,0x52
.org 0x6DE4
    .byte 0x45,0x4E,0x54,0x20,0x46,0x49,0x4C,0x45,0x29,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6DF4
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6DFD
    .byte 0x2B,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D
.org 0x6E0D
    .byte 0x2D,0x2D,0x2D,0x2B,0x00
.org 0x6E12
    .byte 0x2B,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D
.org 0x6E22
    .byte 0x2D,0x2D,0x2D,0x2B,0x00
.org 0x6E27
    .byte 0x7C,0x00
.org 0x6E29
    .byte 0x7C,0x00
.org 0x6E2B
    .byte 0x20,0x41,0x48,0x4E,0x20,0x43,0x4F,0x4D,0x4D,0x41,0x4E,0x44,0x45,0x52,0x20,0x30
.org 0x6E3B
    .byte 0x2E,0x39,0x2E,0x30,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x46,0x49
.org 0x6E4B
    .byte 0x4C,0x45,0x53,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6E54
    .byte 0x46,0x31,0x20,0x48,0x45,0x4C,0x50,0x20,0x46,0x32,0x20,0x53,0x4F,0x52,0x54,0x20
.org 0x6E64
    .byte 0x46,0x34,0x20,0x45,0x44,0x49,0x54,0x20,0x46,0x39,0x20,0x4D,0x45,0x4E,0x55,0x20
.org 0x6E74
    .byte 0x43,0x54,0x52,0x4C,0x2B,0x46,0x20,0x20,0x00
.org 0x6E7D
    .byte 0x46,0x33,0x20,0x56,0x49,0x45,0x57,0x20,0x46,0x35,0x20,0x43,0x50,0x59,0x20,0x46
.org 0x6E8D
    .byte 0x36,0x20,0x52,0x45,0x4E,0x20,0x46,0x37,0x20,0x4D,0x4B,0x20,0x46,0x38,0x20,0x44
.org 0x6E9D
    .byte 0x45,0x4C,0x20,0x46,0x31,0x30,0x20,0x58,0x00
.org 0x6EA6
    .byte 0x44,0x49,0x53,0x4B,0x2F,0x42,0x41,0x4E,0x4B,0x20,0x4D,0x4F,0x55,0x4E,0x54,0x20
.org 0x6EB6
    .byte 0x46,0x41,0x49,0x4C,0x45,0x44,0x00
.org 0x6EBD
    .byte 0x41,0x38,0x58,0x00
.org 0x6EC1
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x4E,0x41,0x4D,0x45,0x00
.org 0x6ECC
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x45,0x58,0x54,0x45,0x4E,0x53,0x49,0x4F,0x4E,0x00
.org 0x6EDC
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x53,0x49,0x5A,0x45,0x00
.org 0x6EE7
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x4D,0x4F,0x44,0x49,0x46,0x49,0x43,0x41,0x54,0x49
.org 0x6EF7
    .byte 0x4F,0x4E,0x20,0x44,0x41,0x54,0x45,0x00
.org 0x6EFF
    LDI16 RP1,0x0008 ; tools.c:21      LDI16 RP1,8
.org 0x6F03
    SUB16 RP3,RP1 ; tools.c:22      SUB16 RP3,RP1
.org 0x6F05
    LDI16 RP1,0xA000 ; tools.c:23      LDI16 RP1,0xA000
.org 0x6F09
    CMP16 RP3,RP1 ; tools.c:24      CMP16 RP3,RP1
.org 0x6F0B
    BHS +3 ; tools.c:25      BHS +3
.org 0x6F0D
    JMP 0x70EE ; tools.c:26      JMP __frame_fault
.org 0x6F10
    LDI16 RP0,0x8AE9 ; tools.c:28      LDI16 RP0,c_6366676E616D65
.org 0x6F14
    LDI16 RP1,0x715C ; tools.c:29      LDI16 RP1,init_0
.org 0x6F18
    LDI16 RP2,0x000C ; tools.c:30      LDI16 RP2,12
.org 0x6F1C
    PUSH16 RP3 ; tools.c:31      PUSH16 RP3
.org 0x6F1E
    LDX R6,[RP1] ; tools.c:33      LDX R6,[RP1]
.org 0x6F20
    STX [RP0],R6 ; tools.c:34      STX [RP0],R6
.org 0x6F22
    INC16 RP0 ; tools.c:35      INC16 RP0
.org 0x6F24
    INC16 RP1 ; tools.c:36      INC16 RP1
.org 0x6F26
    DEC16 RP2 ; tools.c:37      DEC16 RP2
.org 0x6F28
    BNE -12 ; tools.c:38      BNE L_1
.org 0x6F2A
    POP16 RP3 ; tools.c:39      POP16 RP3
.org 0x6F2C
    LDI16 RP1,0x0008 ; tools.c:40      LDI16 RP1,8
.org 0x6F30
    ADD16 RP3,RP1 ; tools.c:41      ADD16 RP3,RP1
.org 0x6F32
    RET ; tools.c:42      RET
.org 0x6F33
    LDI16 RP1,0x000A ; tools.c:46      LDI16 RP1,10
.org 0x6F37
    SUB16 RP3,RP1 ; tools.c:47      SUB16 RP3,RP1
.org 0x6F39
    LDI16 RP1,0xA000 ; tools.c:48      LDI16 RP1,0xA000
.org 0x6F3D
    CMP16 RP3,RP1 ; tools.c:49      CMP16 RP3,RP1
.org 0x6F3F
    BHS +3 ; tools.c:50      BHS +3
.org 0x6F41
    JMP 0x70EE ; tools.c:51      JMP __frame_fault
.org 0x6F44
    LDS16 RP0,[SP+2] ; tools.c:52      LDS16 RP0,[SP+2]
.org 0x6F47
    STXI16 [RP3+0],RP0 ; tools.c:53      STXI16 [RP3+0],RP0
.org 0x6F4A
    LDI16 RP0,0x7122 ; tools.c:57      LDI16 RP0,str_2
.org 0x6F4E
    PUSH16 RP0 ; tools.c:58      PUSH16 RP0
.org 0x6F50
    LDXI16 RP0,[RP3+0] ; tools.c:59      LDXI16 RP0,[RP3+0]
.org 0x6F53
    PUSH16 RP0 ; tools.c:60      PUSH16 RP0
.org 0x6F55
    CALL 0x160C ; tools.c:61      CALL c_636F6E6669726D
.org 0x6F58
    ADJSP +4 ; tools.c:62      ADJSP +4
.org 0x6F5A
    OR R0,R1 ; tools.c:63      OR R0,R1
.org 0x6F5C
    LDI16 RP0,0x0000 ; tools.c:64      LDI16 RP0,0
.org 0x6F60
    BNE +2 ; tools.c:65      BNE +2
.org 0x6F62
    INC16 RP0 ; tools.c:66      INC16 RP0
.org 0x6F64
    OR R0,R1 ; tools.c:67      OR R0,R1
.org 0x6F66
    BEQ +6 ; tools.c:68      BEQ L_6
.org 0x6F68
    LDI16 RP0,0x0000 ; tools.c:70      LDI16 RP0,0
.org 0x6F6C
    JR +33 ; tools.c:71      JR L_2
.org 0x6F6E
    LDXI16 RP0,[RP3+0] ; tools.c:74      LDXI16 RP0,[RP3+0]
.org 0x6F71
    PUSH16 RP0 ; tools.c:75      PUSH16 RP0
.org 0x6F73
    CALL 0x485C ; tools.c:76      CALL c_6C61756E63685F66696C65
.org 0x6F76
    ADJSP +2 ; tools.c:77      ADJSP +2
.org 0x6F78
    STXI16 [RP3+2],RP0 ; tools.c:78      STXI16 [RP3+2],RP0
.org 0x6F7B
    LDI16 RP0,0x7144 ; tools.c:79      LDI16 RP0,str_3
.org 0x6F7F
    PUSH16 RP0 ; tools.c:80      PUSH16 RP0
.org 0x6F81
    LDXI16 RP0,[RP3+2] ; tools.c:81      LDXI16 RP0,[RP3+2]
.org 0x6F84
    PUSH16 RP0 ; tools.c:82      PUSH16 RP0
.org 0x6F86
    CALL 0x5A38 ; tools.c:83      CALL c_7365745F737461747573
.org 0x6F89
    ADJSP +4 ; tools.c:84      ADJSP +4
.org 0x6F8B
    LDI16 RP0,0x0000 ; tools.c:86      LDI16 RP0,0
.org 0x6F8F
    LDI16 RP1,0x000A ; tools.c:88      LDI16 RP1,10
.org 0x6F93
    ADD16 RP3,RP1 ; tools.c:89      ADD16 RP3,RP1
.org 0x6F95
    RET ; tools.c:90      RET
.org 0x6F96
    LDI16 RP1,0x000C ; tools.c:94      LDI16 RP1,12
.org 0x6F9A
    SUB16 RP3,RP1 ; tools.c:95      SUB16 RP3,RP1
.org 0x6F9C
    LDI16 RP1,0xA000 ; tools.c:96      LDI16 RP1,0xA000
.org 0x6FA0
    CMP16 RP3,RP1 ; tools.c:97      CMP16 RP3,RP1
.org 0x6FA2
    BHS +3 ; tools.c:98      BHS +3
.org 0x6FA4
    JMP 0x70EE ; tools.c:99      JMP __frame_fault
.org 0x6FA7
    LDS16 RP0,[SP+2] ; tools.c:100      LDS16 RP0,[SP+2]
.org 0x6FAA
    STXI [RP3+0],R0 ; tools.c:101      STXI [RP3+0],R0
.org 0x6FAD
    LDXI R0,[RP3+0] ; tools.c:105      LDXI R0,[RP3+0]
.org 0x6FB0
    LDI R1,0x00 ; tools.c:106      LDI R1,0
.org 0x6FB3
    LDI16 RP1,0x0003 ; tools.c:107      LDI16 RP1,0x0003
.org 0x6FB7
    CMP16 RP0,RP1 ; tools.c:108      CMP16 RP0,RP1
.org 0x6FB9
    BEQ +34 ; tools.c:109      BEQ L_14
.org 0x6FBB
    LDXI R0,[RP3+0] ; tools.c:111      LDXI R0,[RP3+0]
.org 0x6FBE
    LDI R1,0x00 ; tools.c:112      LDI R1,0
.org 0x6FC1
    LDI16 RP1,0x0005 ; tools.c:113      LDI16 RP1,0x0005
.org 0x6FC5
    CMP16 RP0,RP1 ; tools.c:114      CMP16 RP0,RP1
.org 0x6FC7
    LDI16 RP0,0x0001 ; tools.c:115      LDI16 RP0,1
.org 0x6FCB
    BNE +4 ; tools.c:116      BNE +4
.org 0x6FCD
    LDI16 RP0,0x0000 ; tools.c:117      LDI16 RP0,0
.org 0x6FD1
    OR R0,R1 ; tools.c:118      OR R0,R1
.org 0x6FD3
    LDI16 RP0,0x0000 ; tools.c:119      LDI16 RP0,0
.org 0x6FD7
    BEQ +2 ; tools.c:120      BEQ +2
.org 0x6FD9
    INC16 RP0 ; tools.c:121      INC16 RP0
.org 0x6FDB
    JR +4 ; tools.c:122      JR L_15
.org 0x6FDD
    LDI16 RP0,0x0000 ; tools.c:124      LDI16 RP0,0
.org 0x6FE1
    OR R0,R1 ; tools.c:126      OR R0,R1
.org 0x6FE3
    BNE +3 ; tools.c:127      BNE +3
.org 0x6FE5
    JMP 0x709E ; tools.c:128      JMP L_12
.org 0x6FE8
    LDI16 RP0,0x8833 ; tools.c:129      LDI16 RP0,c_636F756E7473
.org 0x6FEC
    LD R2,[0x8849] ; tools.c:130      LD R2,[c_616374697665]
.org 0x6FF0
    LDI R3,0x00 ; tools.c:131      LDI R3,0
.org 0x6FF3
    ADD16 RP1,RP1 ; tools.c:132      ADD16 RP1,RP1
.org 0x6FF5
    ADD16 RP0,RP1 ; tools.c:133      ADD16 RP0,RP1
.org 0x6FF7
    LDX16 RP0,[RP0] ; tools.c:134      LDX16 RP0,[RP0]
.org 0x6FF9
    OR R0,R1 ; tools.c:135      OR R0,R1
.org 0x6FFB
    LDI16 RP0,0x0000 ; tools.c:136      LDI16 RP0,0
.org 0x6FFF
    BNE +2 ; tools.c:137      BNE +2
.org 0x7001
    INC16 RP0 ; tools.c:138      INC16 RP0
.org 0x7003
    OR R0,R1 ; tools.c:139      OR R0,R1
.org 0x7005
    BNE +54 ; tools.c:140      BNE L_21
.org 0x7007
    LD R0,[0x8849] ; tools.c:142      LD R0,[c_616374697665]
.org 0x700B
    LDI R1,0x00 ; tools.c:143      LDI R1,0
.org 0x700E
    LDI R1,0x00 ; tools.c:144      LDI R1,0
.org 0x7011
    PUSH16 RP0 ; tools.c:145      PUSH16 RP0
.org 0x7013
    LDI16 RP0,0x8837 ; tools.c:146      LDI16 RP0,c_637572736F72
.org 0x7017
    LD R2,[0x8849] ; tools.c:147      LD R2,[c_616374697665]
.org 0x701B
    LDI R3,0x00 ; tools.c:148      LDI R3,0
.org 0x701E
    ADD16 RP1,RP1 ; tools.c:149      ADD16 RP1,RP1
.org 0x7020
    ADD16 RP0,RP1 ; tools.c:150      ADD16 RP0,RP1
.org 0x7022
    LDX16 RP0,[RP0] ; tools.c:151      LDX16 RP0,[RP0]
.org 0x7024
    PUSH16 RP0 ; tools.c:152      PUSH16 RP0
.org 0x7026
    LDI16 RP0,0x886E ; tools.c:153      LDI16 RP0,c_73656C6563746564
.org 0x702A
    PUSH16 RP0 ; tools.c:154      PUSH16 RP0
.org 0x702C
    CALL 0x3DB3 ; tools.c:155      CALL c_63616368655F72656164
.org 0x702F
    ADJSP +6 ; tools.c:156      ADJSP +6
.org 0x7031
    OR R0,R1 ; tools.c:157      OR R0,R1
.org 0x7033
    LDI16 RP0,0x0000 ; tools.c:158      LDI16 RP0,0
.org 0x7037
    BEQ +2 ; tools.c:159      BEQ +2
.org 0x7039
    INC16 RP0 ; tools.c:160      INC16 RP0
.org 0x703B
    JR +4 ; tools.c:161      JR L_22
.org 0x703D
    LDI16 RP0,0x0001 ; tools.c:163      LDI16 RP0,1
.org 0x7041
    OR R0,R1 ; tools.c:165      OR R0,R1
.org 0x7043
    BNE +75 ; tools.c:166      BNE L_19
.org 0x7045
    LDI16 RP0,0x886E ; tools.c:168      LDI16 RP0,c_73656C6563746564
.org 0x7049
    LDI16 RP1,0x000B ; tools.c:169      LDI16 RP1,0x000B
.org 0x704D
    ADD16 RP0,RP1 ; tools.c:170      ADD16 RP0,RP1
.org 0x704F
    LDX R0,[RP0] ; tools.c:171      LDX R0,[RP0]
.org 0x7051
    LDI R1,0x00 ; tools.c:172      LDI R1,0
.org 0x7054
    ANDI R0,0x10 ; tools.c:173      ANDI R0,16
.org 0x7057
    LDI R1,0x00 ; tools.c:174      LDI R1,0
.org 0x705A
    OR R0,R1 ; tools.c:175      OR R0,R1
.org 0x705C
    BEQ +34 ; tools.c:176      BEQ L_23
.org 0x705E
    LDXI R0,[RP3+0] ; tools.c:178      LDXI R0,[RP3+0]
.org 0x7061
    LDI R1,0x00 ; tools.c:179      LDI R1,0
.org 0x7064
    LDI16 RP1,0x0004 ; tools.c:180      LDI16 RP1,0x0004
.org 0x7068
    CMP16 RP0,RP1 ; tools.c:181      CMP16 RP0,RP1
.org 0x706A
    LDI16 RP0,0x0001 ; tools.c:182      LDI16 RP0,1
.org 0x706E
    BNE +4 ; tools.c:183      BNE +4
.org 0x7070
    LDI16 RP0,0x0000 ; tools.c:184      LDI16 RP0,0
.org 0x7074
    OR R0,R1 ; tools.c:185      OR R0,R1
.org 0x7076
    LDI16 RP0,0x0000 ; tools.c:186      LDI16 RP0,0
.org 0x707A
    BEQ +2 ; tools.c:187      BEQ +2
.org 0x707C
    INC16 RP0 ; tools.c:188      INC16 RP0
.org 0x707E
    JR +4 ; tools.c:189      JR L_24
.org 0x7080
    LDI16 RP0,0x0000 ; tools.c:191      LDI16 RP0,0
.org 0x7084
    OR R0,R1 ; tools.c:193      OR R0,R1
.org 0x7086
    LDI16 RP0,0x0000 ; tools.c:194      LDI16 RP0,0
.org 0x708A
    BEQ +2 ; tools.c:195      BEQ +2
.org 0x708C
    INC16 RP0 ; tools.c:196      INC16 RP0
.org 0x708E
    JR +4 ; tools.c:197      JR L_20
.org 0x7090
    LDI16 RP0,0x0001 ; tools.c:199      LDI16 RP0,1
.org 0x7094
    OR R0,R1 ; tools.c:201      OR R0,R1
.org 0x7096
    BEQ +6 ; tools.c:202      BEQ L_17
.org 0x7098
    LDI16 RP0,0x0000 ; tools.c:204      LDI16 RP0,0
.org 0x709C
    JR +73 ; tools.c:205      JR L_8
.org 0x709E
    LDXI R0,[RP3+0] ; tools.c:210      LDXI R0,[RP3+0]
.org 0x70A1
    LDI R1,0x00 ; tools.c:211      LDI R1,0
.org 0x70A4
    LDI R1,0x00 ; tools.c:212      LDI R1,0
.org 0x70A7
    PUSH16 RP0 ; tools.c:213      PUSH16 RP0
.org 0x70A9
    CALL 0x719A ; tools.c:214      CALL c_6D61696C626F785F7772697465
.org 0x70AC
    ADJSP +2 ; tools.c:215      ADJSP +2
.org 0x70AE
    STXI16 [RP3+1],RP0 ; tools.c:216      STXI16 [RP3+1],RP0
.org 0x70B1
    LDXI16 RP0,[RP3+1] ; tools.c:217      LDXI16 RP0,[RP3+1]
.org 0x70B4
    OR R0,R1 ; tools.c:218      OR R0,R1
.org 0x70B6
    LDI16 RP0,0x0000 ; tools.c:219      LDI16 RP0,0
.org 0x70BA
    BNE +2 ; tools.c:220      BNE +2
.org 0x70BC
    INC16 RP0 ; tools.c:221      INC16 RP0
.org 0x70BE
    OR R0,R1 ; tools.c:222      OR R0,R1
.org 0x70C0
    BEQ +14 ; tools.c:223      BEQ L_25
.org 0x70C2
    LDI16 RP0,0x70F1 ; tools.c:225      LDI16 RP0,str_0
.org 0x70C6
    PUSH16 RP0 ; tools.c:226      PUSH16 RP0
.org 0x70C8
    CALL 0x5020 ; tools.c:227      CALL c_6C61756E63685F6E616D6564
.org 0x70CB
    ADJSP +2 ; tools.c:228      ADJSP +2
.org 0x70CD
    STXI16 [RP3+1],RP0 ; tools.c:229      STXI16 [RP3+1],RP0
.org 0x70D0
    CALL 0x529A ; tools.c:232      CALL c_6D61696C626F785F636C656172
.org 0x70D3
    LDI16 RP0,0x70FD ; tools.c:233      LDI16 RP0,str_1
.org 0x70D7
    PUSH16 RP0 ; tools.c:234      PUSH16 RP0
.org 0x70D9
    LDXI16 RP0,[RP3+1] ; tools.c:235      LDXI16 RP0,[RP3+1]
.org 0x70DC
    PUSH16 RP0 ; tools.c:236      PUSH16 RP0
.org 0x70DE
    CALL 0x5A38 ; tools.c:237      CALL c_7365745F737461747573
.org 0x70E1
    ADJSP +4 ; tools.c:238      ADJSP +4
.org 0x70E3
    LDI16 RP0,0x0000 ; tools.c:240      LDI16 RP0,0
.org 0x70E7
    LDI16 RP1,0x000C ; tools.c:242      LDI16 RP1,12
.org 0x70EB
    ADD16 RP3,RP1 ; tools.c:243      ADD16 RP3,RP1
.org 0x70ED
    RET ; tools.c:244      RET
.org 0x70EE
    HALT ; tools.c:246      HALT
.org 0x70EF
    JR -3 ; tools.c:247      JR __frame_fault
.org 0x70F1
    .byte 0x41,0x48,0x4E,0x54,0x4F,0x4F,0x4C,0x53,0x41,0x38,0x58,0x00
.org 0x70FD
    .byte 0x54,0x4F,0x4F,0x4C,0x53,0x20,0x4C,0x4F,0x41,0x44,0x20,0x46,0x41,0x49,0x4C,0x45
.org 0x710D
    .byte 0x44,0x20,0x2D,0x20,0x49,0x4E,0x53,0x54,0x41,0x4C,0x4C,0x20,0x41,0x48,0x4E,0x54
.org 0x711D
    .byte 0x4F,0x4F,0x4C,0x53,0x00
.org 0x7122
    .byte 0x52,0x55,0x4E,0x20,0x41,0x50,0x50,0x4C,0x49,0x43,0x41,0x54,0x49,0x4F,0x4E,0x3F
.org 0x7132
    .byte 0x20,0x52,0x45,0x54,0x55,0x52,0x4E,0x53,0x20,0x54,0x4F,0x20,0x53,0x48,0x45,0x4C
.org 0x7142
    .byte 0x4C,0x00
.org 0x7144
    .byte 0x41,0x50,0x50,0x4C,0x49,0x43,0x41,0x54,0x49,0x4F,0x4E,0x20,0x4C,0x4F,0x41,0x44
.org 0x7154
    .byte 0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x00
.org 0x715C
    .byte 0x41,0x48,0x4E,0x43,0x4D,0x44,0x20,0x20,0x43,0x46,0x47,0x00
.org 0x7168
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:4   LDI16 RP0,57368
.org 0x716C
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x716F
    JMP 0x7276 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x7172
    LDI16 RP0,0xE42F ; __overlay_dispatch.asm:9   LDI16 RP0,58415
.org 0x7176
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x7179
    JMP 0x7276 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x717C
    LDI16 RP0,0xE5C9 ; __overlay_dispatch.asm:14   LDI16 RP0,58825
.org 0x7180
    LDI R4,0x70 ; __overlay_dispatch.asm:15   LDI R4,112
.org 0x7183
    JMP 0x7276 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x7186
    LDI16 RP0,0xE78B ; __overlay_dispatch.asm:19   LDI16 RP0,59275
.org 0x718A
    LDI R4,0x70 ; __overlay_dispatch.asm:20   LDI R4,112
.org 0x718D
    JMP 0x7276 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x7190
    LDI16 RP0,0xEDB0 ; __overlay_dispatch.asm:24   LDI16 RP0,60848
.org 0x7194
    LDI R4,0x70 ; __overlay_dispatch.asm:25   LDI R4,112
.org 0x7197
    JMP 0x7276 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x719A
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:29   LDI16 RP0,57368
.org 0x719E
    LDI R4,0x71 ; __overlay_dispatch.asm:30   LDI R4,113
.org 0x71A1
    JMP 0x7276 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x71A4
    LDI16 RP0,0xE20E ; __overlay_dispatch.asm:34   LDI16 RP0,57870
.org 0x71A8
    LDI R4,0x71 ; __overlay_dispatch.asm:35   LDI R4,113
.org 0x71AB
    JMP 0x7276 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x71AE
    LDI16 RP0,0xE2C7 ; __overlay_dispatch.asm:39   LDI16 RP0,58055
.org 0x71B2
    LDI R4,0x71 ; __overlay_dispatch.asm:40   LDI R4,113
.org 0x71B5
    JMP 0x7276 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x71B8
    LDI16 RP0,0xE6AC ; __overlay_dispatch.asm:44   LDI16 RP0,59052
.org 0x71BC
    LDI R4,0x71 ; __overlay_dispatch.asm:45   LDI R4,113
.org 0x71BF
    JMP 0x7276 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x71C2
    LDI16 RP0,0xED96 ; __overlay_dispatch.asm:49   LDI16 RP0,60822
.org 0x71C6
    LDI R4,0x71 ; __overlay_dispatch.asm:50   LDI R4,113
.org 0x71C9
    JMP 0x7276 ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x71CC
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:54   LDI16 RP0,57368
.org 0x71D0
    LDI R4,0x72 ; __overlay_dispatch.asm:55   LDI R4,114
.org 0x71D3
    JMP 0x7276 ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x71D6
    LDI16 RP0,0xE40A ; __overlay_dispatch.asm:59   LDI16 RP0,58378
.org 0x71DA
    LDI R4,0x72 ; __overlay_dispatch.asm:60   LDI R4,114
.org 0x71DD
    JMP 0x7276 ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x71E0
    LDI16 RP0,0xE64C ; __overlay_dispatch.asm:64   LDI16 RP0,58956
.org 0x71E4
    LDI R4,0x72 ; __overlay_dispatch.asm:65   LDI R4,114
.org 0x71E7
    JMP 0x7276 ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x71EA
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:69   LDI16 RP0,57368
.org 0x71EE
    LDI R4,0x73 ; __overlay_dispatch.asm:70   LDI R4,115
.org 0x71F1
    JMP 0x7276 ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x71F4
    LDI16 RP0,0xEDA5 ; __overlay_dispatch.asm:74   LDI16 RP0,60837
.org 0x71F8
    LDI R4,0x73 ; __overlay_dispatch.asm:75   LDI R4,115
.org 0x71FB
    JMP 0x7276 ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x71FE
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:79   LDI16 RP0,57368
.org 0x7202
    LDI R4,0x74 ; __overlay_dispatch.asm:80   LDI R4,116
.org 0x7205
    JMP 0x7276 ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x7208
    LDI16 RP0,0xE2A6 ; __overlay_dispatch.asm:84   LDI16 RP0,58022
.org 0x720C
    LDI R4,0x74 ; __overlay_dispatch.asm:85   LDI R4,116
.org 0x720F
    JMP 0x7276 ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x7212
    LDI16 RP0,0xE83D ; __overlay_dispatch.asm:89   LDI16 RP0,59453
.org 0x7216
    LDI R4,0x74 ; __overlay_dispatch.asm:90   LDI R4,116
.org 0x7219
    JMP 0x7276 ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x721C
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:94   LDI16 RP0,57368
.org 0x7220
    LDI R4,0x75 ; __overlay_dispatch.asm:95   LDI R4,117
.org 0x7223
    JMP 0x7276 ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x7226
    LDI16 RP0,0xE379 ; __overlay_dispatch.asm:99   LDI16 RP0,58233
.org 0x722A
    LDI R4,0x75 ; __overlay_dispatch.asm:100   LDI R4,117
.org 0x722D
    JMP 0x7276 ; __overlay_dispatch.asm:101   JMP __ovl_enter
.org 0x7230
    LDI16 RP0,0xEE63 ; __overlay_dispatch.asm:104   LDI16 RP0,61027
.org 0x7234
    LDI R4,0x75 ; __overlay_dispatch.asm:105   LDI R4,117
.org 0x7237
    JMP 0x7276 ; __overlay_dispatch.asm:106   JMP __ovl_enter
.org 0x723A
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:109   LDI16 RP0,57368
.org 0x723E
    LDI R4,0x76 ; __overlay_dispatch.asm:110   LDI R4,118
.org 0x7241
    JMP 0x7276 ; __overlay_dispatch.asm:111   JMP __ovl_enter
.org 0x7244
    LDI16 RP0,0xEB90 ; __overlay_dispatch.asm:114   LDI16 RP0,60304
.org 0x7248
    LDI R4,0x76 ; __overlay_dispatch.asm:115   LDI R4,118
.org 0x724B
    JMP 0x7276 ; __overlay_dispatch.asm:116   JMP __ovl_enter
.org 0x724E
    LDI16 RP0,0xEC66 ; __overlay_dispatch.asm:119   LDI16 RP0,60518
.org 0x7252
    LDI R4,0x76 ; __overlay_dispatch.asm:120   LDI R4,118
.org 0x7255
    JMP 0x7276 ; __overlay_dispatch.asm:121   JMP __ovl_enter
.org 0x7258
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:124   LDI16 RP0,57368
.org 0x725C
    LDI R4,0x77 ; __overlay_dispatch.asm:125   LDI R4,119
.org 0x725F
    JMP 0x7276 ; __overlay_dispatch.asm:126   JMP __ovl_enter
.org 0x7262
    LDI16 RP0,0xE475 ; __overlay_dispatch.asm:129   LDI16 RP0,58485
.org 0x7266
    LDI R4,0x77 ; __overlay_dispatch.asm:130   LDI R4,119
.org 0x7269
    JMP 0x7276 ; __overlay_dispatch.asm:131   JMP __ovl_enter
.org 0x726C
    LDI16 RP0,0xE84D ; __overlay_dispatch.asm:134   LDI16 RP0,59469
.org 0x7270
    LDI R4,0x77 ; __overlay_dispatch.asm:135   LDI R4,119
.org 0x7273
    JMP 0x7276 ; __overlay_dispatch.asm:136   JMP __ovl_enter
.org 0x7276
    POP16 RP1 ; __overlay_dispatch.asm:142      POP16 RP1
.org 0x7278
    PUSH16 RP0 ; __overlay_dispatch.asm:143      PUSH16 RP0
.org 0x727A
    PUSH16 RP2 ; __overlay_dispatch.asm:144      PUSH16 RP2
.org 0x727C
    LD R0,[0x8AF5] ; __overlay_dispatch.asm:145      LD R0,[__ovl_depth]
.org 0x7280
    LDI R1,0x10 ; __overlay_dispatch.asm:146      LDI R1,16
.org 0x7283
    CMP R0,R1 ; __overlay_dispatch.asm:147      CMP R0,R1
.org 0x7285
    BLO +3 ; __overlay_dispatch.asm:148      BLO __ovl_room
.org 0x7287
    JMP 0x72E8 ; __overlay_dispatch.asm:149      JMP __ovl_fault
.org 0x728A
    LDI R1,0x00 ; __overlay_dispatch.asm:151      LDI R1,0
.org 0x728D
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:152      ADD16 RP0,RP0
.org 0x728F
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:153      ADD16 RP0,RP0
.org 0x7291
    LDI16 RP2,0x8AF6 ; __overlay_dispatch.asm:154      LDI16 RP2,__ovl_records
.org 0x7295
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:155      ADD16 RP0,RP2
.org 0x7297
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:156      STX16 [RP0],RP1
.org 0x7299
    INC16 RP0 ; __overlay_dispatch.asm:157      INC16 RP0
.org 0x729B
    INC16 RP0 ; __overlay_dispatch.asm:158      INC16 RP0
.org 0x729D
    LD R4,[0xF000] ; __overlay_dispatch.asm:159      LD R4,[0xF000]
.org 0x72A1
    STX [RP0],R4 ; __overlay_dispatch.asm:160      STX [RP0],R4
.org 0x72A3
    LD R0,[0x8AF5] ; __overlay_dispatch.asm:161      LD R0,[__ovl_depth]
.org 0x72A7
    INC R0 ; __overlay_dispatch.asm:162      INC R0
.org 0x72A9
    ST [0x8AF5],R0 ; __overlay_dispatch.asm:163      ST [__ovl_depth],R0
.org 0x72AD
    POP16 RP2 ; __overlay_dispatch.asm:164      POP16 RP2
.org 0x72AF
    ST [0xF000],R4 ; __overlay_dispatch.asm:165      ST [0xF000],R4
.org 0x72B3
    POP16 RP0 ; __overlay_dispatch.asm:166      POP16 RP0
.org 0x72B5
    LDI16 RP1,0x72BE ; __overlay_dispatch.asm:167      LDI16 RP1,__ovl_return
.org 0x72B9
    PUSH16 RP1 ; __overlay_dispatch.asm:168      PUSH16 RP1
.org 0x72BB
    PUSH16 RP0 ; __overlay_dispatch.asm:169      PUSH16 RP0
.org 0x72BD
    RET ; __overlay_dispatch.asm:170      RET
.org 0x72BE
    PUSH16 RP0 ; __overlay_dispatch.asm:172      PUSH16 RP0
.org 0x72C0
    LD R0,[0x8AF5] ; __overlay_dispatch.asm:173      LD R0,[__ovl_depth]
.org 0x72C4
    DEC R0 ; __overlay_dispatch.asm:174      DEC R0
.org 0x72C6
    ST [0x8AF5],R0 ; __overlay_dispatch.asm:175      ST [__ovl_depth],R0
.org 0x72CA
    LDI R1,0x00 ; __overlay_dispatch.asm:176      LDI R1,0
.org 0x72CD
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:177      ADD16 RP0,RP0
.org 0x72CF
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:178      ADD16 RP0,RP0
.org 0x72D1
    LDI16 RP2,0x8AF6 ; __overlay_dispatch.asm:179      LDI16 RP2,__ovl_records
.org 0x72D5
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:180      ADD16 RP0,RP2
.org 0x72D7
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:181      LDX16 RP1,[RP0]
.org 0x72D9
    INC16 RP0 ; __overlay_dispatch.asm:182      INC16 RP0
.org 0x72DB
    INC16 RP0 ; __overlay_dispatch.asm:183      INC16 RP0
.org 0x72DD
    LDX R4,[RP0] ; __overlay_dispatch.asm:184      LDX R4,[RP0]
.org 0x72DF
    ST [0xF000],R4 ; __overlay_dispatch.asm:185      ST [0xF000],R4
.org 0x72E3
    POP16 RP0 ; __overlay_dispatch.asm:186      POP16 RP0
.org 0x72E5
    PUSH16 RP1 ; __overlay_dispatch.asm:187      PUSH16 RP1
.org 0x72E7
    RET ; __overlay_dispatch.asm:188      RET
.org 0x72E8
    DI ; __overlay_dispatch.asm:190      DI
.org 0x72E9
    HALT ; __overlay_dispatch.asm:191      HALT
.org 0x72EA
    JR -4 ; __overlay_dispatch.asm:192      JR __ovl_fault
.org 0x72EC
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x72EE
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x72F1
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x72F4
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x72F7
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x72FB
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x72FD
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x72FF
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x7301
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x7303
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x7305
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x7307
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x7309
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x730B
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x730D
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x730E
    LDS16 RP0,[SP+8] ; ahn8_stage.asm:5      LDS16 RP0,[SP+8]
.org 0x7311
    LDS16 RP1,[SP+6] ; ahn8_stage.asm:6      LDS16 RP1,[SP+6]
.org 0x7314
    LDS16 RP2,[SP+4] ; ahn8_stage.asm:7      LDS16 RP2,[SP+4]
.org 0x7317
    ADD16 RP2,RP0 ; ahn8_stage.asm:8      ADD16 RP2,RP0
.org 0x7319
    PUSH16 RP3 ; ahn8_stage.asm:9      PUSH16 RP3
.org 0x731B
    LDS16 RP3,[SP+4] ; ahn8_stage.asm:10      LDS16 RP3,[SP+4]
.org 0x731E
    PUSH16 RP2 ; ahn8_stage.asm:11      PUSH16 RP2
.org 0x7320
    LDX R4,[RP0] ; ahn8_stage.asm:13      LDX R4,[RP0]
.org 0x7322
    STX [RP1],R4 ; ahn8_stage.asm:14      STX [RP1],R4
.org 0x7324
    LDX R4,[RP1] ; ahn8_stage.asm:15      LDX R4,[RP1]
.org 0x7326
    XOR R7,R4 ; ahn8_stage.asm:16      XOR R7,R4
.org 0x7328
    LDI R5,0x08 ; ahn8_stage.asm:17      LDI R5,8
.org 0x732B
    SHL R6 ; ahn8_stage.asm:19      SHL R6
.org 0x732D
    RCL R7 ; ahn8_stage.asm:20      RCL R7
.org 0x732F
    BCC +6 ; ahn8_stage.asm:21      BCC stage_no_xor
.org 0x7331
    XORI R6,0x21 ; ahn8_stage.asm:22      XORI R6,0x21
.org 0x7334
    XORI R7,0x10 ; ahn8_stage.asm:23      XORI R7,0x10
.org 0x7337
    DEC R5 ; ahn8_stage.asm:25      DEC R5
.org 0x7339
    BNE -16 ; ahn8_stage.asm:26      BNE stage_bit
.org 0x733B
    INC16 RP0 ; ahn8_stage.asm:27      INC16 RP0
.org 0x733D
    INC16 RP1 ; ahn8_stage.asm:28      INC16 RP1
.org 0x733F
    LDS16 RP2,[SP+0] ; ahn8_stage.asm:29      LDS16 RP2,[SP+0]
.org 0x7342
    CMP16 RP0,RP2 ; ahn8_stage.asm:30      CMP16 RP0,RP2
.org 0x7344
    BNE -38 ; ahn8_stage.asm:31      BNE stage_byte
.org 0x7346
    ADJSP +2 ; ahn8_stage.asm:32      ADJSP 2
.org 0x7348
    MOV R0,R6 ; ahn8_stage.asm:33      MOV R0,R6
.org 0x734A
    MOV R1,R7 ; ahn8_stage.asm:34      MOV R1,R7
.org 0x734C
    POP16 RP3 ; ahn8_stage.asm:35      POP16 RP3
.org 0x734E
    RET ; ahn8_stage.asm:36      RET
.org 0x734F
    RET ; ahn8_wmul.c:6      RET
.org 0x7350
    LDI16 RP1,0x0018 ; ahn8_wmul.c:10      LDI16 RP1,24
.org 0x7354
    SUB16 RP3,RP1 ; ahn8_wmul.c:11      SUB16 RP3,RP1
.org 0x7356
    LDI16 RP1,0xA000 ; ahn8_wmul.c:12      LDI16 RP1,0xA000
.org 0x735A
    CMP16 RP3,RP1 ; ahn8_wmul.c:13      CMP16 RP3,RP1
.org 0x735C
    BHS +3 ; ahn8_wmul.c:14      BHS +3
.org 0x735E
    JMP 0x74A7 ; ahn8_wmul.c:15      JMP __frame_fault
.org 0x7361
    LDS16 RP0,[SP+6] ; ahn8_wmul.c:16      LDS16 RP0,[SP+6]
.org 0x7364
    STXI16 [RP3+0],RP0 ; ahn8_wmul.c:17      STXI16 [RP3+0],RP0
.org 0x7367
    LDS16 RP0,[SP+4] ; ahn8_wmul.c:18      LDS16 RP0,[SP+4]
.org 0x736A
    STXI16 [RP3+2],RP0 ; ahn8_wmul.c:19      STXI16 [RP3+2],RP0
.org 0x736D
    LDS16 RP0,[SP+2] ; ahn8_wmul.c:20      LDS16 RP0,[SP+2]
.org 0x7370
    STXI16 [RP3+4],RP0 ; ahn8_wmul.c:21      STXI16 [RP3+4],RP0
.org 0x7373
    LDI16 RP0,0x0006 ; ahn8_wmul.c:24      LDI16 RP0,6
.org 0x7377
    ADD16 RP0,RP3 ; ahn8_wmul.c:25      ADD16 RP0,RP3
.org 0x7379
    LDI16 RP1,0x74C3 ; ahn8_wmul.c:26      LDI16 RP1,init_0
.org 0x737D
    LDI16 RP2,0x0008 ; ahn8_wmul.c:27      LDI16 RP2,8
.org 0x7381
    PUSH16 RP3 ; ahn8_wmul.c:28      PUSH16 RP3
.org 0x7383
    LDX R6,[RP1] ; ahn8_wmul.c:30      LDX R6,[RP1]
.org 0x7385
    STX [RP0],R6 ; ahn8_wmul.c:31      STX [RP0],R6
.org 0x7387
    INC16 RP0 ; ahn8_wmul.c:32      INC16 RP0
.org 0x7389
    INC16 RP1 ; ahn8_wmul.c:33      INC16 RP1
.org 0x738B
    DEC16 RP2 ; ahn8_wmul.c:34      DEC16 RP2
.org 0x738D
    BNE -12 ; ahn8_wmul.c:35      BNE L_4
.org 0x738F
    POP16 RP3 ; ahn8_wmul.c:36      POP16 RP3
.org 0x7391
    LDI16 RP0,0x0000 ; ahn8_wmul.c:44      LDI16 RP0,0x0000
.org 0x7395
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:45      STXI16 [RP3+14],RP0
.org 0x7398
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:47      LDXI16 RP0,[RP3+14]
.org 0x739B
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:48      LDXI16 RP1,[RP3+4]
.org 0x739E
    CMP16 RP0,RP1 ; ahn8_wmul.c:49      CMP16 RP0,RP1
.org 0x73A0
    BLO +3 ; ahn8_wmul.c:50      BLO +3
.org 0x73A2
    JMP 0x745C ; ahn8_wmul.c:51      JMP L_14
.org 0x73A5
    LDI16 RP0,0x0000 ; ahn8_wmul.c:53      LDI16 RP0,0x0000
.org 0x73A9
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:54      STXI16 [RP3+20],RP0
.org 0x73AC
    LDI16 RP0,0x0000 ; ahn8_wmul.c:56      LDI16 RP0,0x0000
.org 0x73B0
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:57      STXI16 [RP3+16],RP0
.org 0x73B3
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:59      LDXI16 RP0,[RP3+16]
.org 0x73B6
    PUSH16 RP0 ; ahn8_wmul.c:60      PUSH16 RP0
.org 0x73B8
    LDXI16 RP0,[RP3+4] ; ahn8_wmul.c:61      LDXI16 RP0,[RP3+4]
.org 0x73BB
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:62      LDXI16 RP1,[RP3+14]
.org 0x73BE
    SUB16 RP0,RP1 ; ahn8_wmul.c:63      SUB16 RP0,RP1
.org 0x73C0
    MOV16 RP1,RP0 ; ahn8_wmul.c:64      MOV16 RP1,RP0
.org 0x73C2
    POP16 RP0 ; ahn8_wmul.c:65      POP16 RP0
.org 0x73C4
    CMP16 RP0,RP1 ; ahn8_wmul.c:66      CMP16 RP0,RP1
.org 0x73C6
    BLO +3 ; ahn8_wmul.c:67      BLO +3
.org 0x73C8
    JMP 0x744D ; ahn8_wmul.c:68      JMP L_19
.org 0x73CB
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:70      LDXI16 RP0,[RP3+14]
.org 0x73CE
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:71      LDXI16 RP1,[RP3+16]
.org 0x73D1
    ADD16 RP0,RP1 ; ahn8_wmul.c:72      ADD16 RP0,RP1
.org 0x73D3
    STXI16 [RP3+18],RP0 ; ahn8_wmul.c:73      STXI16 [RP3+18],RP0
.org 0x73D6
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:75      LDXI16 RP0,[RP3+0]
.org 0x73D9
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:76      LDXI16 RP1,[RP3+14]
.org 0x73DC
    ADD16 RP0,RP1 ; ahn8_wmul.c:77      ADD16 RP0,RP1
.org 0x73DE
    LDX R0,[RP0] ; ahn8_wmul.c:78      LDX R0,[RP0]
.org 0x73E0
    LDI R1,0x00 ; ahn8_wmul.c:79      LDI R1,0
.org 0x73E3
    PUSH16 RP0 ; ahn8_wmul.c:80      PUSH16 RP0
.org 0x73E5
    LDXI16 RP0,[RP3+2] ; ahn8_wmul.c:81      LDXI16 RP0,[RP3+2]
.org 0x73E8
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:82      LDXI16 RP1,[RP3+16]
.org 0x73EB
    ADD16 RP0,RP1 ; ahn8_wmul.c:83      ADD16 RP0,RP1
.org 0x73ED
    LDX R0,[RP0] ; ahn8_wmul.c:84      LDX R0,[RP0]
.org 0x73EF
    LDI R1,0x00 ; ahn8_wmul.c:85      LDI R1,0
.org 0x73F2
    MOV16 RP1,RP0 ; ahn8_wmul.c:86      MOV16 RP1,RP0
.org 0x73F4
    POP16 RP0 ; ahn8_wmul.c:87      POP16 RP0
.org 0x73F6
    CALL 0x74AA ; ahn8_wmul.c:88      CALL __mul
.org 0x73F9
    PUSH16 RP0 ; ahn8_wmul.c:89      PUSH16 RP0
.org 0x73FB
    LDI16 RP0,0x0006 ; ahn8_wmul.c:90      LDI16 RP0,6
.org 0x73FF
    ADD16 RP0,RP3 ; ahn8_wmul.c:91      ADD16 RP0,RP3
.org 0x7401
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:92      LDXI16 RP1,[RP3+18]
.org 0x7404
    ADD16 RP0,RP1 ; ahn8_wmul.c:93      ADD16 RP0,RP1
.org 0x7406
    LDX R0,[RP0] ; ahn8_wmul.c:94      LDX R0,[RP0]
.org 0x7408
    LDI R1,0x00 ; ahn8_wmul.c:95      LDI R1,0
.org 0x740B
    MOV16 RP1,RP0 ; ahn8_wmul.c:96      MOV16 RP1,RP0
.org 0x740D
    POP16 RP0 ; ahn8_wmul.c:97      POP16 RP0
.org 0x740F
    ADD16 RP0,RP1 ; ahn8_wmul.c:98      ADD16 RP0,RP1
.org 0x7411
    LDXI16 RP1,[RP3+20] ; ahn8_wmul.c:99      LDXI16 RP1,[RP3+20]
.org 0x7414
    ADD16 RP0,RP1 ; ahn8_wmul.c:100      ADD16 RP0,RP1
.org 0x7416
    STXI16 [RP3+22],RP0 ; ahn8_wmul.c:101      STXI16 [RP3+22],RP0
.org 0x7419
    LDI16 RP0,0x0006 ; ahn8_wmul.c:103      LDI16 RP0,6
.org 0x741D
    ADD16 RP0,RP3 ; ahn8_wmul.c:104      ADD16 RP0,RP3
.org 0x741F
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:105      LDXI16 RP1,[RP3+18]
.org 0x7422
    ADD16 RP0,RP1 ; ahn8_wmul.c:106      ADD16 RP0,RP1
.org 0x7424
    PUSH16 RP0 ; ahn8_wmul.c:107      PUSH16 RP0
.org 0x7426
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:108      LDXI16 RP0,[RP3+22]
.org 0x7429
    LDI R1,0x00 ; ahn8_wmul.c:109      LDI R1,0
.org 0x742C
    LDI R1,0x00 ; ahn8_wmul.c:110      LDI R1,0
.org 0x742F
    POP16 RP1 ; ahn8_wmul.c:111      POP16 RP1
.org 0x7431
    STX [RP1],R0 ; ahn8_wmul.c:112      STX [RP1],R0
.org 0x7433
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:114      LDXI16 RP0,[RP3+22]
.org 0x7436
    MOV R0,R1 ; ahn8_wmul.c:115      MOV R0,R1
.org 0x7438
    LDI R1,0x00 ; ahn8_wmul.c:116      LDI R1,0
.org 0x743B
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:117      STXI16 [RP3+20],RP0
.org 0x743E
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:121      LDXI16 RP0,[RP3+16]
.org 0x7441
    MOV16 RP2,RP0 ; ahn8_wmul.c:122      MOV16 RP2,RP0
.org 0x7443
    INC16 RP0 ; ahn8_wmul.c:123      INC16 RP0
.org 0x7445
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:124      STXI16 [RP3+16],RP0
.org 0x7448
    MOV16 RP0,RP2 ; ahn8_wmul.c:125      MOV16 RP0,RP2
.org 0x744A
    JMP 0x73B3 ; ahn8_wmul.c:126      JMP L_17
.org 0x744D
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:132      LDXI16 RP0,[RP3+14]
.org 0x7450
    MOV16 RP2,RP0 ; ahn8_wmul.c:133      MOV16 RP2,RP0
.org 0x7452
    INC16 RP0 ; ahn8_wmul.c:134      INC16 RP0
.org 0x7454
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:135      STXI16 [RP3+14],RP0
.org 0x7457
    MOV16 RP0,RP2 ; ahn8_wmul.c:136      MOV16 RP0,RP2
.org 0x7459
    JMP 0x7398 ; ahn8_wmul.c:137      JMP L_12
.org 0x745C
    LDI16 RP0,0x0000 ; ahn8_wmul.c:141      LDI16 RP0,0x0000
.org 0x7460
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:142      STXI16 [RP3+14],RP0
.org 0x7463
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:144      LDXI16 RP0,[RP3+14]
.org 0x7466
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:145      LDXI16 RP1,[RP3+4]
.org 0x7469
    CMP16 RP0,RP1 ; ahn8_wmul.c:146      CMP16 RP0,RP1
.org 0x746B
    BHS +47 ; ahn8_wmul.c:147      BHS L_24
.org 0x746D
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:149      LDXI16 RP0,[RP3+0]
.org 0x7470
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:150      LDXI16 RP1,[RP3+14]
.org 0x7473
    ADD16 RP0,RP1 ; ahn8_wmul.c:151      ADD16 RP0,RP1
.org 0x7475
    PUSH16 RP0 ; ahn8_wmul.c:152      PUSH16 RP0
.org 0x7477
    LDI16 RP0,0x0006 ; ahn8_wmul.c:153      LDI16 RP0,6
.org 0x747B
    ADD16 RP0,RP3 ; ahn8_wmul.c:154      ADD16 RP0,RP3
.org 0x747D
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:155      LDXI16 RP1,[RP3+14]
.org 0x7480
    ADD16 RP0,RP1 ; ahn8_wmul.c:156      ADD16 RP0,RP1
.org 0x7482
    LDX R0,[RP0] ; ahn8_wmul.c:157      LDX R0,[RP0]
.org 0x7484
    LDI R1,0x00 ; ahn8_wmul.c:158      LDI R1,0
.org 0x7487
    LDI R1,0x00 ; ahn8_wmul.c:159      LDI R1,0
.org 0x748A
    POP16 RP1 ; ahn8_wmul.c:160      POP16 RP1
.org 0x748C
    STX [RP1],R0 ; ahn8_wmul.c:161      STX [RP1],R0
.org 0x748E
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:163      LDXI16 RP0,[RP3+14]
.org 0x7491
    MOV16 RP2,RP0 ; ahn8_wmul.c:164      MOV16 RP2,RP0
.org 0x7493
    INC16 RP0 ; ahn8_wmul.c:165      INC16 RP0
.org 0x7495
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:166      STXI16 [RP3+14],RP0
.org 0x7498
    MOV16 RP0,RP2 ; ahn8_wmul.c:167      MOV16 RP0,RP2
.org 0x749A
    JR -57 ; ahn8_wmul.c:168      JR L_22
.org 0x749C
    LDI16 RP0,0x0000 ; ahn8_wmul.c:172      LDI16 RP0,0
.org 0x74A0
    LDI16 RP1,0x0018 ; ahn8_wmul.c:174      LDI16 RP1,24
.org 0x74A4
    ADD16 RP3,RP1 ; ahn8_wmul.c:175      ADD16 RP3,RP1
.org 0x74A6
    RET ; ahn8_wmul.c:176      RET
.org 0x74A7
    HALT ; ahn8_wmul.c:178      HALT
.org 0x74A8
    JR -3 ; ahn8_wmul.c:179      JR __frame_fault
.org 0x74AA
    LDI16 RP2,0x0000 ; ahn8_wmul.c:182      LDI16 RP2,0
.org 0x74AE
    SHR R3 ; ahn8_wmul.c:184      SHR R3
.org 0x74B0
    RCR R2 ; ahn8_wmul.c:185      RCR R2
.org 0x74B2
    BCC +2 ; ahn8_wmul.c:186      BCC __mul_next
.org 0x74B4
    ADD16 RP2,RP0 ; ahn8_wmul.c:187      ADD16 RP2,RP0
.org 0x74B6
    ADD16 RP0,RP0 ; ahn8_wmul.c:189      ADD16 RP0,RP0
.org 0x74B8
    TEST R3,R3 ; ahn8_wmul.c:190      TEST R3,R3
.org 0x74BA
    BNE -14 ; ahn8_wmul.c:191      BNE __mul_loop
.org 0x74BC
    TEST R2,R2 ; ahn8_wmul.c:192      TEST R2,R2
.org 0x74BE
    BNE -18 ; ahn8_wmul.c:193      BNE __mul_loop
.org 0x74C0
    MOV16 RP0,RP2 ; ahn8_wmul.c:194      MOV16 RP0,RP2
.org 0x74C2
    RET ; ahn8_wmul.c:195      RET
.org 0x74C3
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x74CB
    RET ; ahn8_wdiv.c:6      RET
.org 0x74CC
    LDI16 RP1,0x000A ; ahn8_wdiv.c:10      LDI16 RP1,10
.org 0x74D0
    SUB16 RP3,RP1 ; ahn8_wdiv.c:11      SUB16 RP3,RP1
.org 0x74D2
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:12      LDI16 RP1,0xA000
.org 0x74D6
    CMP16 RP3,RP1 ; ahn8_wdiv.c:13      CMP16 RP3,RP1
.org 0x74D8
    BHS +3 ; ahn8_wdiv.c:14      BHS +3
.org 0x74DA
    JMP 0x798C ; ahn8_wdiv.c:15      JMP __frame_fault
.org 0x74DD
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:16      LDS16 RP0,[SP+4]
.org 0x74E0
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:17      STXI16 [RP3+0],RP0
.org 0x74E3
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:18      LDS16 RP0,[SP+2]
.org 0x74E6
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:19      STXI16 [RP3+2],RP0
.org 0x74E9
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:23      LDI16 RP0,0x0001
.org 0x74ED
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:24      STXI16 [RP3+6],RP0
.org 0x74F0
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:28      LDI16 RP0,0x0000
.org 0x74F4
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:29      STXI16 [RP3+4],RP0
.org 0x74F7
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:31      LDXI16 RP0,[RP3+4]
.org 0x74FA
    LDXI16 RP1,[RP3+2] ; ahn8_wdiv.c:32      LDXI16 RP1,[RP3+2]
.org 0x74FD
    CMP16 RP0,RP1 ; ahn8_wdiv.c:33      CMP16 RP0,RP1
.org 0x74FF
    BHS +81 ; ahn8_wdiv.c:34      BHS L_10
.org 0x7501
    LDI16 RP0,0x00FF ; ahn8_wdiv.c:36      LDI16 RP0,0x00FF
.org 0x7505
    PUSH16 RP0 ; ahn8_wdiv.c:37      PUSH16 RP0
.org 0x7507
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:38      LDXI16 RP0,[RP3+0]
.org 0x750A
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:39      LDXI16 RP1,[RP3+4]
.org 0x750D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:40      ADD16 RP0,RP1
.org 0x750F
    LDX R0,[RP0] ; ahn8_wdiv.c:41      LDX R0,[RP0]
.org 0x7511
    LDI R1,0x00 ; ahn8_wdiv.c:42      LDI R1,0
.org 0x7514
    MOV16 RP1,RP0 ; ahn8_wdiv.c:43      MOV16 RP1,RP0
.org 0x7516
    POP16 RP0 ; ahn8_wdiv.c:44      POP16 RP0
.org 0x7518
    SUB16 RP0,RP1 ; ahn8_wdiv.c:45      SUB16 RP0,RP1
.org 0x751A
    LDXI16 RP1,[RP3+6] ; ahn8_wdiv.c:46      LDXI16 RP1,[RP3+6]
.org 0x751D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:47      ADD16 RP0,RP1
.org 0x751F
    STXI16 [RP3+8],RP0 ; ahn8_wdiv.c:48      STXI16 [RP3+8],RP0
.org 0x7522
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:49      LDXI16 RP0,[RP3+0]
.org 0x7525
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:50      LDXI16 RP1,[RP3+4]
.org 0x7528
    ADD16 RP0,RP1 ; ahn8_wdiv.c:51      ADD16 RP0,RP1
.org 0x752A
    PUSH16 RP0 ; ahn8_wdiv.c:52      PUSH16 RP0
.org 0x752C
    LDXI16 RP0,[RP3+8] ; ahn8_wdiv.c:53      LDXI16 RP0,[RP3+8]
.org 0x752F
    LDI R1,0x00 ; ahn8_wdiv.c:54      LDI R1,0
.org 0x7532
    LDI R1,0x00 ; ahn8_wdiv.c:55      LDI R1,0
.org 0x7535
    POP16 RP1 ; ahn8_wdiv.c:56      POP16 RP1
.org 0x7537
    STX [RP1],R0 ; ahn8_wdiv.c:57      STX [RP1],R0
.org 0x7539
    LDXI16 RP0,[RP3+8] ; ahn8_wdiv.c:58      LDXI16 RP0,[RP3+8]
.org 0x753C
    MOV R0,R1 ; ahn8_wdiv.c:59      MOV R0,R1
.org 0x753E
    LDI R1,0x00 ; ahn8_wdiv.c:60      LDI R1,0
.org 0x7541
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:61      STXI16 [RP3+6],RP0
.org 0x7544
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:64      LDXI16 RP0,[RP3+4]
.org 0x7547
    MOV16 RP2,RP0 ; ahn8_wdiv.c:65      MOV16 RP2,RP0
.org 0x7549
    INC16 RP0 ; ahn8_wdiv.c:66      INC16 RP0
.org 0x754B
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:67      STXI16 [RP3+4],RP0
.org 0x754E
    MOV16 RP0,RP2 ; ahn8_wdiv.c:68      MOV16 RP0,RP2
.org 0x7550
    JR -91 ; ahn8_wdiv.c:69      JR L_8
.org 0x7552
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:73      LDI16 RP0,0
.org 0x7556
    LDI16 RP1,0x000A ; ahn8_wdiv.c:75      LDI16 RP1,10
.org 0x755A
    ADD16 RP3,RP1 ; ahn8_wdiv.c:76      ADD16 RP3,RP1
.org 0x755C
    RET ; ahn8_wdiv.c:77      RET
.org 0x755D
    LDI16 RP1,0x0008 ; ahn8_wdiv.c:81      LDI16 RP1,8
.org 0x7561
    SUB16 RP3,RP1 ; ahn8_wdiv.c:82      SUB16 RP3,RP1
.org 0x7563
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:83      LDI16 RP1,0xA000
.org 0x7567
    CMP16 RP3,RP1 ; ahn8_wdiv.c:84      CMP16 RP3,RP1
.org 0x7569
    BHS +3 ; ahn8_wdiv.c:85      BHS +3
.org 0x756B
    JMP 0x798C ; ahn8_wdiv.c:86      JMP __frame_fault
.org 0x756E
    LDS16 RP0,[SP+6] ; ahn8_wdiv.c:87      LDS16 RP0,[SP+6]
.org 0x7571
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:88      STXI16 [RP3+0],RP0
.org 0x7574
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:89      LDS16 RP0,[SP+4]
.org 0x7577
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:90      STXI16 [RP3+2],RP0
.org 0x757A
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:91      LDS16 RP0,[SP+2]
.org 0x757D
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:92      STXI16 [RP3+4],RP0
.org 0x7580
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:96      LDXI16 RP0,[RP3+4]
.org 0x7583
    OR R0,R1 ; ahn8_wdiv.c:97      OR R0,R1
.org 0x7585
    BEQ +96 ; ahn8_wdiv.c:98      BEQ L_18
.org 0x7587
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:100      LDXI16 RP0,[RP3+4]
.org 0x758A
    MOV16 RP2,RP0 ; ahn8_wdiv.c:101      MOV16 RP2,RP0
.org 0x758C
    DEC16 RP0 ; ahn8_wdiv.c:102      DEC16 RP0
.org 0x758E
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:103      STXI16 [RP3+4],RP0
.org 0x7591
    MOV16 RP0,RP2 ; ahn8_wdiv.c:104      MOV16 RP0,RP2
.org 0x7593
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:105      LDXI16 RP0,[RP3+0]
.org 0x7596
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:106      LDXI16 RP1,[RP3+4]
.org 0x7599
    ADD16 RP0,RP1 ; ahn8_wdiv.c:107      ADD16 RP0,RP1
.org 0x759B
    LDX R0,[RP0] ; ahn8_wdiv.c:108      LDX R0,[RP0]
.org 0x759D
    LDI R1,0x00 ; ahn8_wdiv.c:109      LDI R1,0
.org 0x75A0
    PUSH16 RP0 ; ahn8_wdiv.c:110      PUSH16 RP0
.org 0x75A2
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:111      LDXI16 RP0,[RP3+2]
.org 0x75A5
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:112      LDXI16 RP1,[RP3+4]
.org 0x75A8
    ADD16 RP0,RP1 ; ahn8_wdiv.c:113      ADD16 RP0,RP1
.org 0x75AA
    LDX R0,[RP0] ; ahn8_wdiv.c:114      LDX R0,[RP0]
.org 0x75AC
    LDI R1,0x00 ; ahn8_wdiv.c:115      LDI R1,0
.org 0x75AF
    MOV16 RP1,RP0 ; ahn8_wdiv.c:116      MOV16 RP1,RP0
.org 0x75B1
    POP16 RP0 ; ahn8_wdiv.c:117      POP16 RP0
.org 0x75B3
    CMP16 RP0,RP1 ; ahn8_wdiv.c:118      CMP16 RP0,RP1
.org 0x75B5
    BEQ +46 ; ahn8_wdiv.c:119      BEQ L_20
.org 0x75B7
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:121      LDXI16 RP0,[RP3+0]
.org 0x75BA
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:122      LDXI16 RP1,[RP3+4]
.org 0x75BD
    ADD16 RP0,RP1 ; ahn8_wdiv.c:123      ADD16 RP0,RP1
.org 0x75BF
    LDX R0,[RP0] ; ahn8_wdiv.c:124      LDX R0,[RP0]
.org 0x75C1
    LDI R1,0x00 ; ahn8_wdiv.c:125      LDI R1,0
.org 0x75C4
    PUSH16 RP0 ; ahn8_wdiv.c:126      PUSH16 RP0
.org 0x75C6
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:127      LDXI16 RP0,[RP3+2]
.org 0x75C9
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:128      LDXI16 RP1,[RP3+4]
.org 0x75CC
    ADD16 RP0,RP1 ; ahn8_wdiv.c:129      ADD16 RP0,RP1
.org 0x75CE
    LDX R0,[RP0] ; ahn8_wdiv.c:130      LDX R0,[RP0]
.org 0x75D0
    LDI R1,0x00 ; ahn8_wdiv.c:131      LDI R1,0
.org 0x75D3
    MOV16 RP1,RP0 ; ahn8_wdiv.c:132      MOV16 RP1,RP0
.org 0x75D5
    POP16 RP0 ; ahn8_wdiv.c:133      POP16 RP0
.org 0x75D7
    CMP16 RP0,RP1 ; ahn8_wdiv.c:134      CMP16 RP0,RP1
.org 0x75D9
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:135      LDI16 RP0,1
.org 0x75DD
    BGT +4 ; ahn8_wdiv.c:136      BGT +4
.org 0x75DF
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:137      LDI16 RP0,0
.org 0x75E3
    JR +12 ; ahn8_wdiv.c:138      JR L_12
.org 0x75E5
    JR -103 ; ahn8_wdiv.c:142      JR L_16
.org 0x75E7
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:146      LDI16 RP0,0x0001
.org 0x75EB
    JR +4 ; ahn8_wdiv.c:147      JR L_12
.org 0x75ED
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:149      LDI16 RP0,0
.org 0x75F1
    LDI16 RP1,0x0008 ; ahn8_wdiv.c:151      LDI16 RP1,8
.org 0x75F5
    ADD16 RP3,RP1 ; ahn8_wdiv.c:152      ADD16 RP3,RP1
.org 0x75F7
    RET ; ahn8_wdiv.c:153      RET
.org 0x75F8
    LDI16 RP1,0x0020 ; ahn8_wdiv.c:157      LDI16 RP1,32
.org 0x75FC
    SUB16 RP3,RP1 ; ahn8_wdiv.c:158      SUB16 RP3,RP1
.org 0x75FE
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:159      LDI16 RP1,0xA000
.org 0x7602
    CMP16 RP3,RP1 ; ahn8_wdiv.c:160      CMP16 RP3,RP1
.org 0x7604
    BHS +3 ; ahn8_wdiv.c:161      BHS +3
.org 0x7606
    JMP 0x798C ; ahn8_wdiv.c:162      JMP __frame_fault
.org 0x7609
    LDS16 RP0,[SP+8] ; ahn8_wdiv.c:163      LDS16 RP0,[SP+8]
.org 0x760C
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:164      STXI16 [RP3+0],RP0
.org 0x760F
    LDS16 RP0,[SP+6] ; ahn8_wdiv.c:165      LDS16 RP0,[SP+6]
.org 0x7612
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:166      STXI16 [RP3+2],RP0
.org 0x7615
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:167      LDS16 RP0,[SP+4]
.org 0x7618
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:168      STXI16 [RP3+4],RP0
.org 0x761B
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:169      LDS16 RP0,[SP+2]
.org 0x761E
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:170      STXI16 [RP3+6],RP0
.org 0x7621
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:173      LDI16 RP0,8
.org 0x7625
    ADD16 RP0,RP3 ; ahn8_wdiv.c:174      ADD16 RP0,RP3
.org 0x7627
    LDI16 RP1,0x798F ; ahn8_wdiv.c:175      LDI16 RP1,init_0
.org 0x762B
    LDI16 RP2,0x0008 ; ahn8_wdiv.c:176      LDI16 RP2,8
.org 0x762F
    PUSH16 RP3 ; ahn8_wdiv.c:177      PUSH16 RP3
.org 0x7631
    LDX R6,[RP1] ; ahn8_wdiv.c:179      LDX R6,[RP1]
.org 0x7633
    STX [RP0],R6 ; ahn8_wdiv.c:180      STX [RP0],R6
.org 0x7635
    INC16 RP0 ; ahn8_wdiv.c:181      INC16 RP0
.org 0x7637
    INC16 RP1 ; ahn8_wdiv.c:182      INC16 RP1
.org 0x7639
    DEC16 RP2 ; ahn8_wdiv.c:183      DEC16 RP2
.org 0x763B
    BNE -12 ; ahn8_wdiv.c:184      BNE L_25
.org 0x763D
    POP16 RP3 ; ahn8_wdiv.c:185      POP16 RP3
.org 0x763F
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:193      LDI16 RP0,0x0000
.org 0x7643
    STXI16 [RP3+26],RP0 ; ahn8_wdiv.c:194      STXI16 [RP3+26],RP0
.org 0x7646
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:196      LDI16 RP0,0x0000
.org 0x764A
    STXI16 [RP3+28],RP0 ; ahn8_wdiv.c:197      STXI16 [RP3+28],RP0
.org 0x764D
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:199      LDI16 RP0,0x0000
.org 0x7651
    STXI16 [RP3+30],RP0 ; ahn8_wdiv.c:200      STXI16 [RP3+30],RP0
.org 0x7654
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:203      LDI16 RP0,0x0000
.org 0x7658
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:204      STXI16 [RP3+16],RP0
.org 0x765B
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:206      LDXI16 RP0,[RP3+16]
.org 0x765E
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:207      LDXI16 RP1,[RP3+4]
.org 0x7661
    CMP16 RP0,RP1 ; ahn8_wdiv.c:208      CMP16 RP0,RP1
.org 0x7663
    BHS +43 ; ahn8_wdiv.c:209      BHS L_38
.org 0x7665
    LDXI16 RP0,[RP3+30] ; ahn8_wdiv.c:211      LDXI16 RP0,[RP3+30]
.org 0x7668
    PUSH16 RP0 ; ahn8_wdiv.c:212      PUSH16 RP0
.org 0x766A
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:213      LDXI16 RP0,[RP3+2]
.org 0x766D
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:214      LDXI16 RP1,[RP3+16]
.org 0x7670
    ADD16 RP0,RP1 ; ahn8_wdiv.c:215      ADD16 RP0,RP1
.org 0x7672
    LDX R0,[RP0] ; ahn8_wdiv.c:216      LDX R0,[RP0]
.org 0x7674
    LDI R1,0x00 ; ahn8_wdiv.c:217      LDI R1,0
.org 0x7677
    MOV16 RP1,RP0 ; ahn8_wdiv.c:218      MOV16 RP1,RP0
.org 0x7679
    POP16 RP0 ; ahn8_wdiv.c:219      POP16 RP0
.org 0x767B
    OR R0,R2 ; ahn8_wdiv.c:220      OR R0,R2
.org 0x767D
    OR R1,R3 ; ahn8_wdiv.c:221      OR R1,R3
.org 0x767F
    STXI16 [RP3+30],RP0 ; ahn8_wdiv.c:222      STXI16 [RP3+30],RP0
.org 0x7682
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:224      LDXI16 RP0,[RP3+16]
.org 0x7685
    MOV16 RP2,RP0 ; ahn8_wdiv.c:225      MOV16 RP2,RP0
.org 0x7687
    INC16 RP0 ; ahn8_wdiv.c:226      INC16 RP0
.org 0x7689
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:227      STXI16 [RP3+16],RP0
.org 0x768C
    MOV16 RP0,RP2 ; ahn8_wdiv.c:228      MOV16 RP0,RP2
.org 0x768E
    JR -53 ; ahn8_wdiv.c:229      JR L_36
.org 0x7690
    LDXI16 RP0,[RP3+30] ; ahn8_wdiv.c:233      LDXI16 RP0,[RP3+30]
.org 0x7693
    OR R0,R1 ; ahn8_wdiv.c:234      OR R0,R1
.org 0x7695
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:235      LDI16 RP0,0
.org 0x7699
    BNE +2 ; ahn8_wdiv.c:236      BNE +2
.org 0x769B
    INC16 RP0 ; ahn8_wdiv.c:237      INC16 RP0
.org 0x769D
    OR R0,R1 ; ahn8_wdiv.c:238      OR R0,R1
.org 0x769F
    BEQ +7 ; ahn8_wdiv.c:239      BEQ L_39
.org 0x76A1
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:241      LDI16 RP0,0x0001
.org 0x76A5
    JMP 0x7985 ; ahn8_wdiv.c:242      JMP L_22
.org 0x76A8
    LDXI16 RP0,[RP3+6] ; ahn8_wdiv.c:245      LDXI16 RP0,[RP3+6]
.org 0x76AB
    ANDI R0,0x01 ; ahn8_wdiv.c:246      ANDI R0,1
.org 0x76AE
    LDI R1,0x00 ; ahn8_wdiv.c:247      LDI R1,0
.org 0x76B1
    OR R0,R1 ; ahn8_wdiv.c:248      OR R0,R1
.org 0x76B3
    BNE +3 ; ahn8_wdiv.c:249      BNE +3
.org 0x76B5
    JMP 0x7740 ; ahn8_wdiv.c:250      JMP L_41
.org 0x76B8
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:252      LDXI16 RP0,[RP3+0]
.org 0x76BB
    PUSH16 RP0 ; ahn8_wdiv.c:253      PUSH16 RP0
.org 0x76BD
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:254      LDXI16 RP0,[RP3+4]
.org 0x76C0
    DEC16 RP0 ; ahn8_wdiv.c:255      DEC16 RP0
.org 0x76C2
    MOV16 RP1,RP0 ; ahn8_wdiv.c:256      MOV16 RP1,RP0
.org 0x76C4
    POP16 RP0 ; ahn8_wdiv.c:257      POP16 RP0
.org 0x76C6
    ADD16 RP0,RP1 ; ahn8_wdiv.c:258      ADD16 RP0,RP1
.org 0x76C8
    LDX R0,[RP0] ; ahn8_wdiv.c:259      LDX R0,[RP0]
.org 0x76CA
    LDI R1,0x00 ; ahn8_wdiv.c:260      LDI R1,0
.org 0x76CD
    ANDI R0,0x80 ; ahn8_wdiv.c:261      ANDI R0,128
.org 0x76D0
    LDI R1,0x00 ; ahn8_wdiv.c:262      LDI R1,0
.org 0x76D3
    LDI16 RP1,0x0000 ; ahn8_wdiv.c:263      LDI16 RP1,0x0000
.org 0x76D7
    CMP16 RP0,RP1 ; ahn8_wdiv.c:264      CMP16 RP0,RP1
.org 0x76D9
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:265      LDI16 RP0,1
.org 0x76DD
    BNE +4 ; ahn8_wdiv.c:266      BNE +4
.org 0x76DF
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:267      LDI16 RP0,0
.org 0x76E3
    STXI16 [RP3+26],RP0 ; ahn8_wdiv.c:268      STXI16 [RP3+26],RP0
.org 0x76E6
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:269      LDXI16 RP0,[RP3+2]
.org 0x76E9
    PUSH16 RP0 ; ahn8_wdiv.c:270      PUSH16 RP0
.org 0x76EB
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:271      LDXI16 RP0,[RP3+4]
.org 0x76EE
    DEC16 RP0 ; ahn8_wdiv.c:272      DEC16 RP0
.org 0x76F0
    MOV16 RP1,RP0 ; ahn8_wdiv.c:273      MOV16 RP1,RP0
.org 0x76F2
    POP16 RP0 ; ahn8_wdiv.c:274      POP16 RP0
.org 0x76F4
    ADD16 RP0,RP1 ; ahn8_wdiv.c:275      ADD16 RP0,RP1
.org 0x76F6
    LDX R0,[RP0] ; ahn8_wdiv.c:276      LDX R0,[RP0]
.org 0x76F8
    LDI R1,0x00 ; ahn8_wdiv.c:277      LDI R1,0
.org 0x76FB
    ANDI R0,0x80 ; ahn8_wdiv.c:278      ANDI R0,128
.org 0x76FE
    LDI R1,0x00 ; ahn8_wdiv.c:279      LDI R1,0
.org 0x7701
    LDI16 RP1,0x0000 ; ahn8_wdiv.c:280      LDI16 RP1,0x0000
.org 0x7705
    CMP16 RP0,RP1 ; ahn8_wdiv.c:281      CMP16 RP0,RP1
.org 0x7707
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:282      LDI16 RP0,1
.org 0x770B
    BNE +4 ; ahn8_wdiv.c:283      BNE +4
.org 0x770D
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:284      LDI16 RP0,0
.org 0x7711
    STXI16 [RP3+28],RP0 ; ahn8_wdiv.c:285      STXI16 [RP3+28],RP0
.org 0x7714
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:287      LDXI16 RP0,[RP3+26]
.org 0x7717
    OR R0,R1 ; ahn8_wdiv.c:288      OR R0,R1
.org 0x7719
    BEQ +15 ; ahn8_wdiv.c:289      BEQ L_44
.org 0x771B
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:291      LDXI16 RP0,[RP3+0]
.org 0x771E
    PUSH16 RP0 ; ahn8_wdiv.c:292      PUSH16 RP0
.org 0x7720
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:293      LDXI16 RP0,[RP3+4]
.org 0x7723
    PUSH16 RP0 ; ahn8_wdiv.c:294      PUSH16 RP0
.org 0x7725
    CALL 0x74CC ; ahn8_wdiv.c:295      CALL fn_negate_0
.org 0x7728
    ADJSP +4 ; ahn8_wdiv.c:296      ADJSP +4
.org 0x772A
    LDXI16 RP0,[RP3+28] ; ahn8_wdiv.c:298      LDXI16 RP0,[RP3+28]
.org 0x772D
    OR R0,R1 ; ahn8_wdiv.c:299      OR R0,R1
.org 0x772F
    BEQ +15 ; ahn8_wdiv.c:300      BEQ L_46
.org 0x7731
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:302      LDXI16 RP0,[RP3+2]
.org 0x7734
    PUSH16 RP0 ; ahn8_wdiv.c:303      PUSH16 RP0
.org 0x7736
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:304      LDXI16 RP0,[RP3+4]
.org 0x7739
    PUSH16 RP0 ; ahn8_wdiv.c:305      PUSH16 RP0
.org 0x773B
    CALL 0x74CC ; ahn8_wdiv.c:306      CALL fn_negate_0
.org 0x773E
    ADJSP +4 ; ahn8_wdiv.c:307      ADJSP +4
.org 0x7740
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:312      LDI16 RP0,0x0000
.org 0x7744
    STXI16 [RP3+18],RP0 ; ahn8_wdiv.c:313      STXI16 [RP3+18],RP0
.org 0x7747
    LDXI16 RP0,[RP3+18] ; ahn8_wdiv.c:315      LDXI16 RP0,[RP3+18]
.org 0x774A
    PUSH16 RP0 ; ahn8_wdiv.c:316      PUSH16 RP0
.org 0x774C
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:317      LDXI16 RP0,[RP3+4]
.org 0x774F
    SHL R0 ; ahn8_wdiv.c:318      SHL R0
.org 0x7751
    RCL R1 ; ahn8_wdiv.c:319      RCL R1
.org 0x7753
    SHL R0 ; ahn8_wdiv.c:320      SHL R0
.org 0x7755
    RCL R1 ; ahn8_wdiv.c:321      RCL R1
.org 0x7757
    SHL R0 ; ahn8_wdiv.c:322      SHL R0
.org 0x7759
    RCL R1 ; ahn8_wdiv.c:323      RCL R1
.org 0x775B
    MOV16 RP1,RP0 ; ahn8_wdiv.c:324      MOV16 RP1,RP0
.org 0x775D
    POP16 RP0 ; ahn8_wdiv.c:325      POP16 RP0
.org 0x775F
    CMP16 RP0,RP1 ; ahn8_wdiv.c:326      CMP16 RP0,RP1
.org 0x7761
    BLO +3 ; ahn8_wdiv.c:327      BLO +3
.org 0x7763
    JMP 0x78FD ; ahn8_wdiv.c:328      JMP L_51
.org 0x7766
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:330      LDI16 RP0,0x0000
.org 0x776A
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:331      STXI16 [RP3+22],RP0
.org 0x776D
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:333      LDI16 RP0,0x0000
.org 0x7771
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:334      STXI16 [RP3+16],RP0
.org 0x7774
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:336      LDXI16 RP0,[RP3+16]
.org 0x7777
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:337      LDXI16 RP1,[RP3+4]
.org 0x777A
    CMP16 RP0,RP1 ; ahn8_wdiv.c:338      CMP16 RP0,RP1
.org 0x777C
    BHS +73 ; ahn8_wdiv.c:339      BHS L_56
.org 0x777E
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:341      LDXI16 RP0,[RP3+0]
.org 0x7781
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:342      LDXI16 RP1,[RP3+16]
.org 0x7784
    ADD16 RP0,RP1 ; ahn8_wdiv.c:343      ADD16 RP0,RP1
.org 0x7786
    LDX R0,[RP0] ; ahn8_wdiv.c:344      LDX R0,[RP0]
.org 0x7788
    LDI R1,0x00 ; ahn8_wdiv.c:345      LDI R1,0
.org 0x778B
    SHL R0 ; ahn8_wdiv.c:346      SHL R0
.org 0x778D
    RCL R1 ; ahn8_wdiv.c:347      RCL R1
.org 0x778F
    LDXI16 RP1,[RP3+22] ; ahn8_wdiv.c:348      LDXI16 RP1,[RP3+22]
.org 0x7792
    ADD16 RP0,RP1 ; ahn8_wdiv.c:349      ADD16 RP0,RP1
.org 0x7794
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:350      STXI16 [RP3+20],RP0
.org 0x7797
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:351      LDXI16 RP0,[RP3+0]
.org 0x779A
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:352      LDXI16 RP1,[RP3+16]
.org 0x779D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:353      ADD16 RP0,RP1
.org 0x779F
    PUSH16 RP0 ; ahn8_wdiv.c:354      PUSH16 RP0
.org 0x77A1
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:355      LDXI16 RP0,[RP3+20]
.org 0x77A4
    LDI R1,0x00 ; ahn8_wdiv.c:356      LDI R1,0
.org 0x77A7
    LDI R1,0x00 ; ahn8_wdiv.c:357      LDI R1,0
.org 0x77AA
    POP16 RP1 ; ahn8_wdiv.c:358      POP16 RP1
.org 0x77AC
    STX [RP1],R0 ; ahn8_wdiv.c:359      STX [RP1],R0
.org 0x77AE
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:360      LDXI16 RP0,[RP3+20]
.org 0x77B1
    MOV R0,R1 ; ahn8_wdiv.c:361      MOV R0,R1
.org 0x77B3
    LDI R1,0x00 ; ahn8_wdiv.c:362      LDI R1,0
.org 0x77B6
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:363      STXI16 [RP3+22],RP0
.org 0x77B9
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:366      LDXI16 RP0,[RP3+16]
.org 0x77BC
    MOV16 RP2,RP0 ; ahn8_wdiv.c:367      MOV16 RP2,RP0
.org 0x77BE
    INC16 RP0 ; ahn8_wdiv.c:368      INC16 RP0
.org 0x77C0
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:369      STXI16 [RP3+16],RP0
.org 0x77C3
    MOV16 RP0,RP2 ; ahn8_wdiv.c:370      MOV16 RP0,RP2
.org 0x77C5
    JR -83 ; ahn8_wdiv.c:371      JR L_54
.org 0x77C7
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:375      LDI16 RP0,0x0000
.org 0x77CB
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:376      STXI16 [RP3+16],RP0
.org 0x77CE
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:378      LDXI16 RP0,[RP3+16]
.org 0x77D1
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:379      LDXI16 RP1,[RP3+4]
.org 0x77D4
    CMP16 RP0,RP1 ; ahn8_wdiv.c:380      CMP16 RP0,RP1
.org 0x77D6
    BHS +79 ; ahn8_wdiv.c:381      BHS L_61
.org 0x77D8
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:383      LDI16 RP0,8
.org 0x77DC
    ADD16 RP0,RP3 ; ahn8_wdiv.c:384      ADD16 RP0,RP3
.org 0x77DE
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:385      LDXI16 RP1,[RP3+16]
.org 0x77E1
    ADD16 RP0,RP1 ; ahn8_wdiv.c:386      ADD16 RP0,RP1
.org 0x77E3
    LDX R0,[RP0] ; ahn8_wdiv.c:387      LDX R0,[RP0]
.org 0x77E5
    LDI R1,0x00 ; ahn8_wdiv.c:388      LDI R1,0
.org 0x77E8
    SHL R0 ; ahn8_wdiv.c:389      SHL R0
.org 0x77EA
    RCL R1 ; ahn8_wdiv.c:390      RCL R1
.org 0x77EC
    LDXI16 RP1,[RP3+22] ; ahn8_wdiv.c:391      LDXI16 RP1,[RP3+22]
.org 0x77EF
    ADD16 RP0,RP1 ; ahn8_wdiv.c:392      ADD16 RP0,RP1
.org 0x77F1
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:393      STXI16 [RP3+20],RP0
.org 0x77F4
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:394      LDI16 RP0,8
.org 0x77F8
    ADD16 RP0,RP3 ; ahn8_wdiv.c:395      ADD16 RP0,RP3
.org 0x77FA
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:396      LDXI16 RP1,[RP3+16]
.org 0x77FD
    ADD16 RP0,RP1 ; ahn8_wdiv.c:397      ADD16 RP0,RP1
.org 0x77FF
    PUSH16 RP0 ; ahn8_wdiv.c:398      PUSH16 RP0
.org 0x7801
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:399      LDXI16 RP0,[RP3+20]
.org 0x7804
    LDI R1,0x00 ; ahn8_wdiv.c:400      LDI R1,0
.org 0x7807
    LDI R1,0x00 ; ahn8_wdiv.c:401      LDI R1,0
.org 0x780A
    POP16 RP1 ; ahn8_wdiv.c:402      POP16 RP1
.org 0x780C
    STX [RP1],R0 ; ahn8_wdiv.c:403      STX [RP1],R0
.org 0x780E
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:404      LDXI16 RP0,[RP3+20]
.org 0x7811
    MOV R0,R1 ; ahn8_wdiv.c:405      MOV R0,R1
.org 0x7813
    LDI R1,0x00 ; ahn8_wdiv.c:406      LDI R1,0
.org 0x7816
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:407      STXI16 [RP3+22],RP0
.org 0x7819
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:410      LDXI16 RP0,[RP3+16]
.org 0x781C
    MOV16 RP2,RP0 ; ahn8_wdiv.c:411      MOV16 RP2,RP0
.org 0x781E
    INC16 RP0 ; ahn8_wdiv.c:412      INC16 RP0
.org 0x7820
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:413      STXI16 [RP3+16],RP0
.org 0x7823
    MOV16 RP0,RP2 ; ahn8_wdiv.c:414      MOV16 RP0,RP2
.org 0x7825
    JR -89 ; ahn8_wdiv.c:415      JR L_59
.org 0x7827
    LDXI16 RP0,[RP3+22] ; ahn8_wdiv.c:419      LDXI16 RP0,[RP3+22]
.org 0x782A
    OR R0,R1 ; ahn8_wdiv.c:420      OR R0,R1
.org 0x782C
    BNE +35 ; ahn8_wdiv.c:421      BNE L_65
.org 0x782E
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:423      LDI16 RP0,8
.org 0x7832
    ADD16 RP0,RP3 ; ahn8_wdiv.c:424      ADD16 RP0,RP3
.org 0x7834
    PUSH16 RP0 ; ahn8_wdiv.c:425      PUSH16 RP0
.org 0x7836
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:426      LDXI16 RP0,[RP3+2]
.org 0x7839
    PUSH16 RP0 ; ahn8_wdiv.c:427      PUSH16 RP0
.org 0x783B
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:428      LDXI16 RP0,[RP3+4]
.org 0x783E
    PUSH16 RP0 ; ahn8_wdiv.c:429      PUSH16 RP0
.org 0x7840
    CALL 0x755D ; ahn8_wdiv.c:430      CALL fn_ge_1
.org 0x7843
    ADJSP +6 ; ahn8_wdiv.c:431      ADJSP +6
.org 0x7845
    OR R0,R1 ; ahn8_wdiv.c:432      OR R0,R1
.org 0x7847
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:433      LDI16 RP0,0
.org 0x784B
    BEQ +2 ; ahn8_wdiv.c:434      BEQ +2
.org 0x784D
    INC16 RP0 ; ahn8_wdiv.c:435      INC16 RP0
.org 0x784F
    JR +4 ; ahn8_wdiv.c:436      JR L_66
.org 0x7851
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:438      LDI16 RP0,1
.org 0x7855
    OR R0,R1 ; ahn8_wdiv.c:440      OR R0,R1
.org 0x7857
    BNE +3 ; ahn8_wdiv.c:441      BNE +3
.org 0x7859
    JMP 0x78EE ; ahn8_wdiv.c:442      JMP L_63
.org 0x785C
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:444      LDI16 RP0,0x0000
.org 0x7860
    STXI16 [RP3+24],RP0 ; ahn8_wdiv.c:445      STXI16 [RP3+24],RP0
.org 0x7863
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:447      LDI16 RP0,0x0000
.org 0x7867
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:448      STXI16 [RP3+16],RP0
.org 0x786A
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:450      LDXI16 RP0,[RP3+16]
.org 0x786D
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:451      LDXI16 RP1,[RP3+4]
.org 0x7870
    CMP16 RP0,RP1 ; ahn8_wdiv.c:452      CMP16 RP0,RP1
.org 0x7872
    BHS +102 ; ahn8_wdiv.c:453      BHS L_71
.org 0x7874
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:456      LDI16 RP0,8
.org 0x7878
    ADD16 RP0,RP3 ; ahn8_wdiv.c:457      ADD16 RP0,RP3
.org 0x787A
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:458      LDXI16 RP1,[RP3+16]
.org 0x787D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:459      ADD16 RP0,RP1
.org 0x787F
    LDX R0,[RP0] ; ahn8_wdiv.c:460      LDX R0,[RP0]
.org 0x7881
    LDI R1,0x00 ; ahn8_wdiv.c:461      LDI R1,0
.org 0x7884
    PUSH16 RP0 ; ahn8_wdiv.c:462      PUSH16 RP0
.org 0x7886
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:463      LDXI16 RP0,[RP3+2]
.org 0x7889
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:464      LDXI16 RP1,[RP3+16]
.org 0x788C
    ADD16 RP0,RP1 ; ahn8_wdiv.c:465      ADD16 RP0,RP1
.org 0x788E
    LDX R0,[RP0] ; ahn8_wdiv.c:466      LDX R0,[RP0]
.org 0x7890
    LDI R1,0x00 ; ahn8_wdiv.c:467      LDI R1,0
.org 0x7893
    MOV16 RP1,RP0 ; ahn8_wdiv.c:468      MOV16 RP1,RP0
.org 0x7895
    POP16 RP0 ; ahn8_wdiv.c:469      POP16 RP0
.org 0x7897
    SUB16 RP0,RP1 ; ahn8_wdiv.c:470      SUB16 RP0,RP1
.org 0x7899
    LDXI16 RP1,[RP3+24] ; ahn8_wdiv.c:471      LDXI16 RP1,[RP3+24]
.org 0x789C
    SUB16 RP0,RP1 ; ahn8_wdiv.c:472      SUB16 RP0,RP1
.org 0x789E
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:473      STXI16 [RP3+20],RP0
.org 0x78A1
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:475      LDI16 RP0,8
.org 0x78A5
    ADD16 RP0,RP3 ; ahn8_wdiv.c:476      ADD16 RP0,RP3
.org 0x78A7
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:477      LDXI16 RP1,[RP3+16]
.org 0x78AA
    ADD16 RP0,RP1 ; ahn8_wdiv.c:478      ADD16 RP0,RP1
.org 0x78AC
    PUSH16 RP0 ; ahn8_wdiv.c:479      PUSH16 RP0
.org 0x78AE
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:480      LDXI16 RP0,[RP3+20]
.org 0x78B1
    LDI R1,0x00 ; ahn8_wdiv.c:481      LDI R1,0
.org 0x78B4
    LDI R1,0x00 ; ahn8_wdiv.c:482      LDI R1,0
.org 0x78B7
    POP16 RP1 ; ahn8_wdiv.c:483      POP16 RP1
.org 0x78B9
    STX [RP1],R0 ; ahn8_wdiv.c:484      STX [RP1],R0
.org 0x78BB
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:485      LDXI16 RP0,[RP3+20]
.org 0x78BE
    MOV R0,R1 ; ahn8_wdiv.c:486      MOV R0,R1
.org 0x78C0
    LDI R1,0x00 ; ahn8_wdiv.c:487      LDI R1,0
.org 0x78C3
    ANDI R0,0x01 ; ahn8_wdiv.c:488      ANDI R0,1
.org 0x78C6
    LDI R1,0x00 ; ahn8_wdiv.c:489      LDI R1,0
.org 0x78C9
    STXI16 [RP3+24],RP0 ; ahn8_wdiv.c:490      STXI16 [RP3+24],RP0
.org 0x78CC
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:494      LDXI16 RP0,[RP3+16]
.org 0x78CF
    MOV16 RP2,RP0 ; ahn8_wdiv.c:495      MOV16 RP2,RP0
.org 0x78D1
    INC16 RP0 ; ahn8_wdiv.c:496      INC16 RP0
.org 0x78D3
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:497      STXI16 [RP3+16],RP0
.org 0x78D6
    MOV16 RP0,RP2 ; ahn8_wdiv.c:498      MOV16 RP0,RP2
.org 0x78D8
    JR -112 ; ahn8_wdiv.c:499      JR L_69
.org 0x78DA
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:503      LDXI16 RP0,[RP3+0]
.org 0x78DD
    PUSH16 RP0 ; ahn8_wdiv.c:504      PUSH16 RP0
.org 0x78DF
    LDX R0,[RP0] ; ahn8_wdiv.c:505      LDX R0,[RP0]
.org 0x78E1
    LDI R1,0x00 ; ahn8_wdiv.c:506      LDI R1,0
.org 0x78E4
    ORI R0,0x01 ; ahn8_wdiv.c:507      ORI R0,1
.org 0x78E7
    LDI R1,0x00 ; ahn8_wdiv.c:508      LDI R1,0
.org 0x78EA
    POP16 RP1 ; ahn8_wdiv.c:509      POP16 RP1
.org 0x78EC
    STX [RP1],R0 ; ahn8_wdiv.c:510      STX [RP1],R0
.org 0x78EE
    LDXI16 RP0,[RP3+18] ; ahn8_wdiv.c:516      LDXI16 RP0,[RP3+18]
.org 0x78F1
    MOV16 RP2,RP0 ; ahn8_wdiv.c:517      MOV16 RP2,RP0
.org 0x78F3
    INC16 RP0 ; ahn8_wdiv.c:518      INC16 RP0
.org 0x78F5
    STXI16 [RP3+18],RP0 ; ahn8_wdiv.c:519      STXI16 [RP3+18],RP0
.org 0x78F8
    MOV16 RP0,RP2 ; ahn8_wdiv.c:520      MOV16 RP0,RP2
.org 0x78FA
    JMP 0x7747 ; ahn8_wdiv.c:521      JMP L_49
.org 0x78FD
    LDXI16 RP0,[RP3+6] ; ahn8_wdiv.c:525      LDXI16 RP0,[RP3+6]
.org 0x7900
    ANDI R0,0x02 ; ahn8_wdiv.c:526      ANDI R0,2
.org 0x7903
    LDI R1,0x00 ; ahn8_wdiv.c:527      LDI R1,0
.org 0x7906
    OR R0,R1 ; ahn8_wdiv.c:528      OR R0,R1
.org 0x7908
    BEQ +88 ; ahn8_wdiv.c:529      BEQ L_73
.org 0x790A
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:532      LDI16 RP0,0x0000
.org 0x790E
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:533      STXI16 [RP3+16],RP0
.org 0x7911
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:535      LDXI16 RP0,[RP3+16]
.org 0x7914
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:536      LDXI16 RP1,[RP3+4]
.org 0x7917
    CMP16 RP0,RP1 ; ahn8_wdiv.c:537      CMP16 RP0,RP1
.org 0x7919
    BHS +47 ; ahn8_wdiv.c:538      BHS L_79
.org 0x791B
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:540      LDXI16 RP0,[RP3+0]
.org 0x791E
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:541      LDXI16 RP1,[RP3+16]
.org 0x7921
    ADD16 RP0,RP1 ; ahn8_wdiv.c:542      ADD16 RP0,RP1
.org 0x7923
    PUSH16 RP0 ; ahn8_wdiv.c:543      PUSH16 RP0
.org 0x7925
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:544      LDI16 RP0,8
.org 0x7929
    ADD16 RP0,RP3 ; ahn8_wdiv.c:545      ADD16 RP0,RP3
.org 0x792B
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:546      LDXI16 RP1,[RP3+16]
.org 0x792E
    ADD16 RP0,RP1 ; ahn8_wdiv.c:547      ADD16 RP0,RP1
.org 0x7930
    LDX R0,[RP0] ; ahn8_wdiv.c:548      LDX R0,[RP0]
.org 0x7932
    LDI R1,0x00 ; ahn8_wdiv.c:549      LDI R1,0
.org 0x7935
    LDI R1,0x00 ; ahn8_wdiv.c:550      LDI R1,0
.org 0x7938
    POP16 RP1 ; ahn8_wdiv.c:551      POP16 RP1
.org 0x793A
    STX [RP1],R0 ; ahn8_wdiv.c:552      STX [RP1],R0
.org 0x793C
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:554      LDXI16 RP0,[RP3+16]
.org 0x793F
    MOV16 RP2,RP0 ; ahn8_wdiv.c:555      MOV16 RP2,RP0
.org 0x7941
    INC16 RP0 ; ahn8_wdiv.c:556      INC16 RP0
.org 0x7943
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:557      STXI16 [RP3+16],RP0
.org 0x7946
    MOV16 RP0,RP2 ; ahn8_wdiv.c:558      MOV16 RP0,RP2
.org 0x7948
    JR -57 ; ahn8_wdiv.c:559      JR L_77
.org 0x794A
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:563      LDXI16 RP0,[RP3+26]
.org 0x794D
    OR R0,R1 ; ahn8_wdiv.c:564      OR R0,R1
.org 0x794F
    BEQ +15 ; ahn8_wdiv.c:565      BEQ L_80
.org 0x7951
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:567      LDXI16 RP0,[RP3+0]
.org 0x7954
    PUSH16 RP0 ; ahn8_wdiv.c:568      PUSH16 RP0
.org 0x7956
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:569      LDXI16 RP0,[RP3+4]
.org 0x7959
    PUSH16 RP0 ; ahn8_wdiv.c:570      PUSH16 RP0
.org 0x795B
    CALL 0x74CC ; ahn8_wdiv.c:571      CALL fn_negate_0
.org 0x795E
    ADJSP +4 ; ahn8_wdiv.c:572      ADJSP +4
.org 0x7960
    JR +25 ; ahn8_wdiv.c:575      JR L_74
.org 0x7962
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:578      LDXI16 RP0,[RP3+26]
.org 0x7965
    LDXI16 RP1,[RP3+28] ; ahn8_wdiv.c:579      LDXI16 RP1,[RP3+28]
.org 0x7968
    CMP16 RP0,RP1 ; ahn8_wdiv.c:580      CMP16 RP0,RP1
.org 0x796A
    BEQ +15 ; ahn8_wdiv.c:581      BEQ L_82
.org 0x796C
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:583      LDXI16 RP0,[RP3+0]
.org 0x796F
    PUSH16 RP0 ; ahn8_wdiv.c:584      PUSH16 RP0
.org 0x7971
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:585      LDXI16 RP0,[RP3+4]
.org 0x7974
    PUSH16 RP0 ; ahn8_wdiv.c:586      PUSH16 RP0
.org 0x7976
    CALL 0x74CC ; ahn8_wdiv.c:587      CALL fn_negate_0
.org 0x7979
    ADJSP +4 ; ahn8_wdiv.c:588      ADJSP +4
.org 0x797B
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:592      LDI16 RP0,0x0000
.org 0x797F
    JR +4 ; ahn8_wdiv.c:593      JR L_22
.org 0x7981
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:595      LDI16 RP0,0
.org 0x7985
    LDI16 RP1,0x0020 ; ahn8_wdiv.c:597      LDI16 RP1,32
.org 0x7989
    ADD16 RP3,RP1 ; ahn8_wdiv.c:598      ADD16 RP3,RP1
.org 0x798B
    RET ; ahn8_wdiv.c:599      RET
.org 0x798C
    HALT ; ahn8_wdiv.c:601      HALT
.org 0x798D
    JR -3 ; ahn8_wdiv.c:602      JR __frame_fault
.org 0x798F
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7997
    RET ; ahn8_bank.c:11      RET
.org 0x7998
    LDI16 RP1,0x000E ; ahn8_bank.c:15      LDI16 RP1,14
.org 0x799C
    SUB16 RP3,RP1 ; ahn8_bank.c:16      SUB16 RP3,RP1
.org 0x799E
    LDI16 RP1,0xA000 ; ahn8_bank.c:17      LDI16 RP1,0xA000
.org 0x79A2
    CMP16 RP3,RP1 ; ahn8_bank.c:18      CMP16 RP3,RP1
.org 0x79A4
    BHS +3 ; ahn8_bank.c:19      BHS +3
.org 0x79A6
    JMP 0x7CFC ; ahn8_bank.c:20      JMP __frame_fault
.org 0x79A9
    LDS16 RP0,[SP+8] ; ahn8_bank.c:21      LDS16 RP0,[SP+8]
.org 0x79AC
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:22      STXI16 [RP3+0],RP0
.org 0x79AF
    LDS16 RP0,[SP+6] ; ahn8_bank.c:23      LDS16 RP0,[SP+6]
.org 0x79B2
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:24      STXI16 [RP3+2],RP0
.org 0x79B5
    LDS16 RP0,[SP+4] ; ahn8_bank.c:25      LDS16 RP0,[SP+4]
.org 0x79B8
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:26      STXI16 [RP3+4],RP0
.org 0x79BB
    LDS16 RP0,[SP+2] ; ahn8_bank.c:27      LDS16 RP0,[SP+2]
.org 0x79BE
    STXI16 [RP3+6],RP0 ; ahn8_bank.c:28      STXI16 [RP3+6],RP0
.org 0x79C1
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:33      LDXI16 RP0,[RP3+4]
.org 0x79C4
    STXI16 [RP3+12],RP0 ; ahn8_bank.c:34      STXI16 [RP3+12],RP0
.org 0x79C7
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:37      LDXI16 RP0,[RP3+0]
.org 0x79CA
    PUSH16 RP0 ; ahn8_bank.c:38      PUSH16 RP0
.org 0x79CC
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:39      LDXI16 RP0,[RP3+2]
.org 0x79CF
    PUSH16 RP0 ; ahn8_bank.c:40      PUSH16 RP0
.org 0x79D1
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:41      LDXI16 RP0,[RP3+6]
.org 0x79D4
    PUSH16 RP0 ; ahn8_bank.c:42      PUSH16 RP0
.org 0x79D6
    CALL 0x7C14 ; ahn8_bank.c:43      CALL fn_allowed_39
.org 0x79D9
    ADJSP +6 ; ahn8_bank.c:44      ADJSP +6
.org 0x79DB
    OR R0,R1 ; ahn8_bank.c:45      OR R0,R1
.org 0x79DD
    LDI16 RP0,0x0000 ; ahn8_bank.c:46      LDI16 RP0,0
.org 0x79E1
    BNE +2 ; ahn8_bank.c:47      BNE +2
.org 0x79E3
    INC16 RP0 ; ahn8_bank.c:48      INC16 RP0
.org 0x79E5
    OR R0,R1 ; ahn8_bank.c:49      OR R0,R1
.org 0x79E7
    BNE +31 ; ahn8_bank.c:50      BNE L_13
.org 0x79E9
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:52      LDXI16 RP0,[RP3+12]
.org 0x79EC
    LDI16 RP1,0x8010 ; ahn8_bank.c:53      LDI16 RP1,0x8010
.org 0x79F0
    CMP16 RP0,RP1 ; ahn8_bank.c:54      CMP16 RP0,RP1
.org 0x79F2
    LDI16 RP0,0x0001 ; ahn8_bank.c:55      LDI16 RP0,1
.org 0x79F6
    BLO +4 ; ahn8_bank.c:56      BLO +4
.org 0x79F8
    LDI16 RP0,0x0000 ; ahn8_bank.c:57      LDI16 RP0,0
.org 0x79FC
    OR R0,R1 ; ahn8_bank.c:58      OR R0,R1
.org 0x79FE
    LDI16 RP0,0x0000 ; ahn8_bank.c:59      LDI16 RP0,0
.org 0x7A02
    BEQ +2 ; ahn8_bank.c:60      BEQ +2
.org 0x7A04
    INC16 RP0 ; ahn8_bank.c:61      INC16 RP0
.org 0x7A06
    JR +4 ; ahn8_bank.c:62      JR L_14
.org 0x7A08
    LDI16 RP0,0x0001 ; ahn8_bank.c:64      LDI16 RP0,1
.org 0x7A0C
    OR R0,R1 ; ahn8_bank.c:66      OR R0,R1
.org 0x7A0E
    BNE +31 ; ahn8_bank.c:67      BNE L_11
.org 0x7A10
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:69      LDXI16 RP0,[RP3+12]
.org 0x7A13
    LDI16 RP1,0xE000 ; ahn8_bank.c:70      LDI16 RP1,0xE000
.org 0x7A17
    CMP16 RP0,RP1 ; ahn8_bank.c:71      CMP16 RP0,RP1
.org 0x7A19
    LDI16 RP0,0x0001 ; ahn8_bank.c:72      LDI16 RP0,1
.org 0x7A1D
    BHS +4 ; ahn8_bank.c:73      BHS +4
.org 0x7A1F
    LDI16 RP0,0x0000 ; ahn8_bank.c:74      LDI16 RP0,0
.org 0x7A23
    OR R0,R1 ; ahn8_bank.c:75      OR R0,R1
.org 0x7A25
    LDI16 RP0,0x0000 ; ahn8_bank.c:76      LDI16 RP0,0
.org 0x7A29
    BEQ +2 ; ahn8_bank.c:77      BEQ +2
.org 0x7A2B
    INC16 RP0 ; ahn8_bank.c:78      INC16 RP0
.org 0x7A2D
    JR +4 ; ahn8_bank.c:79      JR L_12
.org 0x7A2F
    LDI16 RP0,0x0001 ; ahn8_bank.c:81      LDI16 RP0,1
.org 0x7A33
    OR R0,R1 ; ahn8_bank.c:83      OR R0,R1
.org 0x7A35
    BNE +42 ; ahn8_bank.c:84      BNE L_9
.org 0x7A37
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:86      LDXI16 RP0,[RP3+6]
.org 0x7A3A
    PUSH16 RP0 ; ahn8_bank.c:87      PUSH16 RP0
.org 0x7A3C
    LDI16 RP0,0xE000 ; ahn8_bank.c:88      LDI16 RP0,0xE000
.org 0x7A40
    LDXI16 RP1,[RP3+12] ; ahn8_bank.c:89      LDXI16 RP1,[RP3+12]
.org 0x7A43
    SUB16 RP0,RP1 ; ahn8_bank.c:90      SUB16 RP0,RP1
.org 0x7A45
    MOV16 RP1,RP0 ; ahn8_bank.c:91      MOV16 RP1,RP0
.org 0x7A47
    POP16 RP0 ; ahn8_bank.c:92      POP16 RP0
.org 0x7A49
    CMP16 RP0,RP1 ; ahn8_bank.c:93      CMP16 RP0,RP1
.org 0x7A4B
    LDI16 RP0,0x0001 ; ahn8_bank.c:94      LDI16 RP0,1
.org 0x7A4F
    BHI +4 ; ahn8_bank.c:95      BHI +4
.org 0x7A51
    LDI16 RP0,0x0000 ; ahn8_bank.c:96      LDI16 RP0,0
.org 0x7A55
    OR R0,R1 ; ahn8_bank.c:97      OR R0,R1
.org 0x7A57
    LDI16 RP0,0x0000 ; ahn8_bank.c:98      LDI16 RP0,0
.org 0x7A5B
    BEQ +2 ; ahn8_bank.c:99      BEQ +2
.org 0x7A5D
    INC16 RP0 ; ahn8_bank.c:100      INC16 RP0
.org 0x7A5F
    JR +4 ; ahn8_bank.c:101      JR L_10
.org 0x7A61
    LDI16 RP0,0x0001 ; ahn8_bank.c:103      LDI16 RP0,1
.org 0x7A65
    OR R0,R1 ; ahn8_bank.c:105      OR R0,R1
.org 0x7A67
    BEQ +6 ; ahn8_bank.c:106      BEQ L_7
.org 0x7A69
    LDI16 RP0,0x0082 ; ahn8_bank.c:108      LDI16 RP0,0x0082
.org 0x7A6D
    JR +96 ; ahn8_bank.c:109      JR L_1
.org 0x7A6F
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:112      LDXI16 RP0,[RP3+6]
.org 0x7A72
    OR R0,R1 ; ahn8_bank.c:113      OR R0,R1
.org 0x7A74
    LDI16 RP0,0x0000 ; ahn8_bank.c:114      LDI16 RP0,0
.org 0x7A78
    BNE +2 ; ahn8_bank.c:115      BNE +2
.org 0x7A7A
    INC16 RP0 ; ahn8_bank.c:116      INC16 RP0
.org 0x7A7C
    OR R0,R1 ; ahn8_bank.c:117      OR R0,R1
.org 0x7A7E
    BEQ +6 ; ahn8_bank.c:118      BEQ L_15
.org 0x7A80
    LDI16 RP0,0x0000 ; ahn8_bank.c:120      LDI16 RP0,0x0000
.org 0x7A84
    JR +73 ; ahn8_bank.c:121      JR L_1
.org 0x7A86
    CALL 0x0FB2 ; ahn8_bank.c:124      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x7A89
    STXI16 [RP3+8],RP0 ; ahn8_bank.c:125      STXI16 [RP3+8],RP0
.org 0x7A8C
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:126      LDXI16 RP0,[RP3+0]
.org 0x7A8F
    PUSH16 RP0 ; ahn8_bank.c:127      PUSH16 RP0
.org 0x7A91
    CALL 0x0F8E ; ahn8_bank.c:128      CALL c_61686E385F62616E6B5F73656C656374
.org 0x7A94
    ADJSP +2 ; ahn8_bank.c:129      ADJSP +2
.org 0x7A96
    STXI16 [RP3+10],RP0 ; ahn8_bank.c:130      STXI16 [RP3+10],RP0
.org 0x7A99
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:131      LDXI16 RP0,[RP3+10]
.org 0x7A9C
    OR R0,R1 ; ahn8_bank.c:132      OR R0,R1
.org 0x7A9E
    BEQ +5 ; ahn8_bank.c:133      BEQ L_17
.org 0x7AA0
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:135      LDXI16 RP0,[RP3+10]
.org 0x7AA3
    JR +42 ; ahn8_bank.c:136      JR L_1
.org 0x7AA5
    LDI16 RP0,0xE000 ; ahn8_bank.c:139      LDI16 RP0,0xE000
.org 0x7AA9
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:140      LDXI16 RP1,[RP3+2]
.org 0x7AAC
    ADD16 RP0,RP1 ; ahn8_bank.c:141      ADD16 RP0,RP1
.org 0x7AAE
    PUSH16 RP0 ; ahn8_bank.c:142      PUSH16 RP0
.org 0x7AB0
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:143      LDXI16 RP0,[RP3+4]
.org 0x7AB3
    PUSH16 RP0 ; ahn8_bank.c:144      PUSH16 RP0
.org 0x7AB5
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:145      LDXI16 RP0,[RP3+6]
.org 0x7AB8
    PUSH16 RP0 ; ahn8_bank.c:146      PUSH16 RP0
.org 0x7ABA
    CALL 0x72EC ; ahn8_bank.c:147      CALL c_61686E385F66735F636F7079
.org 0x7ABD
    ADJSP +6 ; ahn8_bank.c:148      ADJSP +6
.org 0x7ABF
    LDXI16 RP0,[RP3+8] ; ahn8_bank.c:150      LDXI16 RP0,[RP3+8]
.org 0x7AC2
    PUSH16 RP0 ; ahn8_bank.c:151      PUSH16 RP0
.org 0x7AC4
    CALL 0x0F8E ; ahn8_bank.c:152      CALL c_61686E385F62616E6B5F73656C656374
.org 0x7AC7
    ADJSP +2 ; ahn8_bank.c:153      ADJSP +2
.org 0x7AC9
    JR +4 ; ahn8_bank.c:154      JR L_1
.org 0x7ACB
    LDI16 RP0,0x0000 ; ahn8_bank.c:156      LDI16 RP0,0
.org 0x7ACF
    LDI16 RP1,0x000E ; ahn8_bank.c:158      LDI16 RP1,14
.org 0x7AD3
    ADD16 RP3,RP1 ; ahn8_bank.c:159      ADD16 RP3,RP1
.org 0x7AD5
    RET ; ahn8_bank.c:160      RET
.org 0x7AD6
    LDI16 RP1,0x000E ; ahn8_bank.c:164      LDI16 RP1,14
.org 0x7ADA
    SUB16 RP3,RP1 ; ahn8_bank.c:165      SUB16 RP3,RP1
.org 0x7ADC
    LDI16 RP1,0xA000 ; ahn8_bank.c:166      LDI16 RP1,0xA000
.org 0x7AE0
    CMP16 RP3,RP1 ; ahn8_bank.c:167      CMP16 RP3,RP1
.org 0x7AE2
    BHS +3 ; ahn8_bank.c:168      BHS +3
.org 0x7AE4
    JMP 0x7CFC ; ahn8_bank.c:169      JMP __frame_fault
.org 0x7AE7
    LDS16 RP0,[SP+8] ; ahn8_bank.c:170      LDS16 RP0,[SP+8]
.org 0x7AEA
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:171      STXI16 [RP3+0],RP0
.org 0x7AED
    LDS16 RP0,[SP+6] ; ahn8_bank.c:172      LDS16 RP0,[SP+6]
.org 0x7AF0
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:173      STXI16 [RP3+2],RP0
.org 0x7AF3
    LDS16 RP0,[SP+4] ; ahn8_bank.c:174      LDS16 RP0,[SP+4]
.org 0x7AF6
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:175      STXI16 [RP3+4],RP0
.org 0x7AF9
    LDS16 RP0,[SP+2] ; ahn8_bank.c:176      LDS16 RP0,[SP+2]
.org 0x7AFC
    STXI16 [RP3+6],RP0 ; ahn8_bank.c:177      STXI16 [RP3+6],RP0
.org 0x7AFF
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:182      LDXI16 RP0,[RP3+4]
.org 0x7B02
    STXI16 [RP3+12],RP0 ; ahn8_bank.c:183      STXI16 [RP3+12],RP0
.org 0x7B05
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:186      LDXI16 RP0,[RP3+0]
.org 0x7B08
    PUSH16 RP0 ; ahn8_bank.c:187      PUSH16 RP0
.org 0x7B0A
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:188      LDXI16 RP0,[RP3+2]
.org 0x7B0D
    PUSH16 RP0 ; ahn8_bank.c:189      PUSH16 RP0
.org 0x7B0F
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:190      LDXI16 RP0,[RP3+6]
.org 0x7B12
    PUSH16 RP0 ; ahn8_bank.c:191      PUSH16 RP0
.org 0x7B14
    CALL 0x7C14 ; ahn8_bank.c:192      CALL fn_allowed_39
.org 0x7B17
    ADJSP +6 ; ahn8_bank.c:193      ADJSP +6
.org 0x7B19
    OR R0,R1 ; ahn8_bank.c:194      OR R0,R1
.org 0x7B1B
    LDI16 RP0,0x0000 ; ahn8_bank.c:195      LDI16 RP0,0
.org 0x7B1F
    BNE +2 ; ahn8_bank.c:196      BNE +2
.org 0x7B21
    INC16 RP0 ; ahn8_bank.c:197      INC16 RP0
.org 0x7B23
    OR R0,R1 ; ahn8_bank.c:198      OR R0,R1
.org 0x7B25
    BNE +31 ; ahn8_bank.c:199      BNE L_31
.org 0x7B27
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:201      LDXI16 RP0,[RP3+12]
.org 0x7B2A
    LDI16 RP1,0x1000 ; ahn8_bank.c:202      LDI16 RP1,0x1000
.org 0x7B2E
    CMP16 RP0,RP1 ; ahn8_bank.c:203      CMP16 RP0,RP1
.org 0x7B30
    LDI16 RP0,0x0001 ; ahn8_bank.c:204      LDI16 RP0,1
.org 0x7B34
    BLO +4 ; ahn8_bank.c:205      BLO +4
.org 0x7B36
    LDI16 RP0,0x0000 ; ahn8_bank.c:206      LDI16 RP0,0
.org 0x7B3A
    OR R0,R1 ; ahn8_bank.c:207      OR R0,R1
.org 0x7B3C
    LDI16 RP0,0x0000 ; ahn8_bank.c:208      LDI16 RP0,0
.org 0x7B40
    BEQ +2 ; ahn8_bank.c:209      BEQ +2
.org 0x7B42
    INC16 RP0 ; ahn8_bank.c:210      INC16 RP0
.org 0x7B44
    JR +4 ; ahn8_bank.c:211      JR L_32
.org 0x7B46
    LDI16 RP0,0x0001 ; ahn8_bank.c:213      LDI16 RP0,1
.org 0x7B4A
    OR R0,R1 ; ahn8_bank.c:215      OR R0,R1
.org 0x7B4C
    BNE +31 ; ahn8_bank.c:216      BNE L_29
.org 0x7B4E
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:218      LDXI16 RP0,[RP3+12]
.org 0x7B51
    LDI16 RP1,0xE000 ; ahn8_bank.c:219      LDI16 RP1,0xE000
.org 0x7B55
    CMP16 RP0,RP1 ; ahn8_bank.c:220      CMP16 RP0,RP1
.org 0x7B57
    LDI16 RP0,0x0001 ; ahn8_bank.c:221      LDI16 RP0,1
.org 0x7B5B
    BHS +4 ; ahn8_bank.c:222      BHS +4
.org 0x7B5D
    LDI16 RP0,0x0000 ; ahn8_bank.c:223      LDI16 RP0,0
.org 0x7B61
    OR R0,R1 ; ahn8_bank.c:224      OR R0,R1
.org 0x7B63
    LDI16 RP0,0x0000 ; ahn8_bank.c:225      LDI16 RP0,0
.org 0x7B67
    BEQ +2 ; ahn8_bank.c:226      BEQ +2
.org 0x7B69
    INC16 RP0 ; ahn8_bank.c:227      INC16 RP0
.org 0x7B6B
    JR +4 ; ahn8_bank.c:228      JR L_30
.org 0x7B6D
    LDI16 RP0,0x0001 ; ahn8_bank.c:230      LDI16 RP0,1
.org 0x7B71
    OR R0,R1 ; ahn8_bank.c:232      OR R0,R1
.org 0x7B73
    BNE +42 ; ahn8_bank.c:233      BNE L_27
.org 0x7B75
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:235      LDXI16 RP0,[RP3+6]
.org 0x7B78
    PUSH16 RP0 ; ahn8_bank.c:236      PUSH16 RP0
.org 0x7B7A
    LDI16 RP0,0xE000 ; ahn8_bank.c:237      LDI16 RP0,0xE000
.org 0x7B7E
    LDXI16 RP1,[RP3+12] ; ahn8_bank.c:238      LDXI16 RP1,[RP3+12]
.org 0x7B81
    SUB16 RP0,RP1 ; ahn8_bank.c:239      SUB16 RP0,RP1
.org 0x7B83
    MOV16 RP1,RP0 ; ahn8_bank.c:240      MOV16 RP1,RP0
.org 0x7B85
    POP16 RP0 ; ahn8_bank.c:241      POP16 RP0
.org 0x7B87
    CMP16 RP0,RP1 ; ahn8_bank.c:242      CMP16 RP0,RP1
.org 0x7B89
    LDI16 RP0,0x0001 ; ahn8_bank.c:243      LDI16 RP0,1
.org 0x7B8D
    BHI +4 ; ahn8_bank.c:244      BHI +4
.org 0x7B8F
    LDI16 RP0,0x0000 ; ahn8_bank.c:245      LDI16 RP0,0
.org 0x7B93
    OR R0,R1 ; ahn8_bank.c:246      OR R0,R1
.org 0x7B95
    LDI16 RP0,0x0000 ; ahn8_bank.c:247      LDI16 RP0,0
.org 0x7B99
    BEQ +2 ; ahn8_bank.c:248      BEQ +2
.org 0x7B9B
    INC16 RP0 ; ahn8_bank.c:249      INC16 RP0
.org 0x7B9D
    JR +4 ; ahn8_bank.c:250      JR L_28
.org 0x7B9F
    LDI16 RP0,0x0001 ; ahn8_bank.c:252      LDI16 RP0,1
.org 0x7BA3
    OR R0,R1 ; ahn8_bank.c:254      OR R0,R1
.org 0x7BA5
    BEQ +6 ; ahn8_bank.c:255      BEQ L_25
.org 0x7BA7
    LDI16 RP0,0x0082 ; ahn8_bank.c:257      LDI16 RP0,0x0082
.org 0x7BAB
    JR +96 ; ahn8_bank.c:258      JR L_19
.org 0x7BAD
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:261      LDXI16 RP0,[RP3+6]
.org 0x7BB0
    OR R0,R1 ; ahn8_bank.c:262      OR R0,R1
.org 0x7BB2
    LDI16 RP0,0x0000 ; ahn8_bank.c:263      LDI16 RP0,0
.org 0x7BB6
    BNE +2 ; ahn8_bank.c:264      BNE +2
.org 0x7BB8
    INC16 RP0 ; ahn8_bank.c:265      INC16 RP0
.org 0x7BBA
    OR R0,R1 ; ahn8_bank.c:266      OR R0,R1
.org 0x7BBC
    BEQ +6 ; ahn8_bank.c:267      BEQ L_33
.org 0x7BBE
    LDI16 RP0,0x0000 ; ahn8_bank.c:269      LDI16 RP0,0x0000
.org 0x7BC2
    JR +73 ; ahn8_bank.c:270      JR L_19
.org 0x7BC4
    CALL 0x0FB2 ; ahn8_bank.c:273      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x7BC7
    STXI16 [RP3+8],RP0 ; ahn8_bank.c:274      STXI16 [RP3+8],RP0
.org 0x7BCA
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:275      LDXI16 RP0,[RP3+0]
.org 0x7BCD
    PUSH16 RP0 ; ahn8_bank.c:276      PUSH16 RP0
.org 0x7BCF
    CALL 0x0F8E ; ahn8_bank.c:277      CALL c_61686E385F62616E6B5F73656C656374
.org 0x7BD2
    ADJSP +2 ; ahn8_bank.c:278      ADJSP +2
.org 0x7BD4
    STXI16 [RP3+10],RP0 ; ahn8_bank.c:279      STXI16 [RP3+10],RP0
.org 0x7BD7
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:280      LDXI16 RP0,[RP3+10]
.org 0x7BDA
    OR R0,R1 ; ahn8_bank.c:281      OR R0,R1
.org 0x7BDC
    BEQ +5 ; ahn8_bank.c:282      BEQ L_35
.org 0x7BDE
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:284      LDXI16 RP0,[RP3+10]
.org 0x7BE1
    JR +42 ; ahn8_bank.c:285      JR L_19
.org 0x7BE3
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:288      LDXI16 RP0,[RP3+4]
.org 0x7BE6
    PUSH16 RP0 ; ahn8_bank.c:289      PUSH16 RP0
.org 0x7BE8
    LDI16 RP0,0xE000 ; ahn8_bank.c:290      LDI16 RP0,0xE000
.org 0x7BEC
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:291      LDXI16 RP1,[RP3+2]
.org 0x7BEF
    ADD16 RP0,RP1 ; ahn8_bank.c:292      ADD16 RP0,RP1
.org 0x7BF1
    PUSH16 RP0 ; ahn8_bank.c:293      PUSH16 RP0
.org 0x7BF3
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:294      LDXI16 RP0,[RP3+6]
.org 0x7BF6
    PUSH16 RP0 ; ahn8_bank.c:295      PUSH16 RP0
.org 0x7BF8
    CALL 0x72EC ; ahn8_bank.c:296      CALL c_61686E385F66735F636F7079
.org 0x7BFB
    ADJSP +6 ; ahn8_bank.c:297      ADJSP +6
.org 0x7BFD
    LDXI16 RP0,[RP3+8] ; ahn8_bank.c:299      LDXI16 RP0,[RP3+8]
.org 0x7C00
    PUSH16 RP0 ; ahn8_bank.c:300      PUSH16 RP0
.org 0x7C02
    CALL 0x0F8E ; ahn8_bank.c:301      CALL c_61686E385F62616E6B5F73656C656374
.org 0x7C05
    ADJSP +2 ; ahn8_bank.c:302      ADJSP +2
.org 0x7C07
    JR +4 ; ahn8_bank.c:303      JR L_19
.org 0x7C09
    LDI16 RP0,0x0000 ; ahn8_bank.c:305      LDI16 RP0,0
.org 0x7C0D
    LDI16 RP1,0x000E ; ahn8_bank.c:307      LDI16 RP1,14
.org 0x7C11
    ADD16 RP3,RP1 ; ahn8_bank.c:308      ADD16 RP3,RP1
.org 0x7C13
    RET ; ahn8_bank.c:309      RET
.org 0x7C14
    LDI16 RP1,0x0008 ; ahn8_bank.c:313      LDI16 RP1,8
.org 0x7C18
    SUB16 RP3,RP1 ; ahn8_bank.c:314      SUB16 RP3,RP1
.org 0x7C1A
    LDI16 RP1,0xA000 ; ahn8_bank.c:315      LDI16 RP1,0xA000
.org 0x7C1E
    CMP16 RP3,RP1 ; ahn8_bank.c:316      CMP16 RP3,RP1
.org 0x7C20
    BHS +3 ; ahn8_bank.c:317      BHS +3
.org 0x7C22
    JMP 0x7CFC ; ahn8_bank.c:318      JMP __frame_fault
.org 0x7C25
    LDS16 RP0,[SP+6] ; ahn8_bank.c:319      LDS16 RP0,[SP+6]
.org 0x7C28
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:320      STXI16 [RP3+0],RP0
.org 0x7C2B
    LDS16 RP0,[SP+4] ; ahn8_bank.c:321      LDS16 RP0,[SP+4]
.org 0x7C2E
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:322      STXI16 [RP3+2],RP0
.org 0x7C31
    LDS16 RP0,[SP+2] ; ahn8_bank.c:323      LDS16 RP0,[SP+2]
.org 0x7C34
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:324      STXI16 [RP3+4],RP0
.org 0x7C37
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:327      LDXI16 RP0,[RP3+0]
.org 0x7C3A
    LDI16 RP1,0x0010 ; ahn8_bank.c:328      LDI16 RP1,0x0010
.org 0x7C3E
    CMP16 RP0,RP1 ; ahn8_bank.c:329      CMP16 RP0,RP1
.org 0x7C40
    BLO +58 ; ahn8_bank.c:330      BLO L_44
.org 0x7C42
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:332      LDXI16 RP0,[RP3+0]
.org 0x7C45
    LDI16 RP1,0x0070 ; ahn8_bank.c:333      LDI16 RP1,0x0070
.org 0x7C49
    CMP16 RP0,RP1 ; ahn8_bank.c:334      CMP16 RP0,RP1
.org 0x7C4B
    BLO +31 ; ahn8_bank.c:335      BLO L_46
.org 0x7C4D
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:337      LDXI16 RP0,[RP3+0]
.org 0x7C50
    LDI16 RP1,0x0090 ; ahn8_bank.c:338      LDI16 RP1,0x0090
.org 0x7C54
    CMP16 RP0,RP1 ; ahn8_bank.c:339      CMP16 RP0,RP1
.org 0x7C56
    LDI16 RP0,0x0001 ; ahn8_bank.c:340      LDI16 RP0,1
.org 0x7C5A
    BLO +4 ; ahn8_bank.c:341      BLO +4
.org 0x7C5C
    LDI16 RP0,0x0000 ; ahn8_bank.c:342      LDI16 RP0,0
.org 0x7C60
    OR R0,R1 ; ahn8_bank.c:343      OR R0,R1
.org 0x7C62
    LDI16 RP0,0x0000 ; ahn8_bank.c:344      LDI16 RP0,0
.org 0x7C66
    BEQ +2 ; ahn8_bank.c:345      BEQ +2
.org 0x7C68
    INC16 RP0 ; ahn8_bank.c:346      INC16 RP0
.org 0x7C6A
    JR +4 ; ahn8_bank.c:347      JR L_47
.org 0x7C6C
    LDI16 RP0,0x0000 ; ahn8_bank.c:349      LDI16 RP0,0
.org 0x7C70
    OR R0,R1 ; ahn8_bank.c:351      OR R0,R1
.org 0x7C72
    LDI16 RP0,0x0000 ; ahn8_bank.c:352      LDI16 RP0,0
.org 0x7C76
    BEQ +2 ; ahn8_bank.c:353      BEQ +2
.org 0x7C78
    INC16 RP0 ; ahn8_bank.c:354      INC16 RP0
.org 0x7C7A
    JR +4 ; ahn8_bank.c:355      JR L_45
.org 0x7C7C
    LDI16 RP0,0x0001 ; ahn8_bank.c:357      LDI16 RP0,1
.org 0x7C80
    OR R0,R1 ; ahn8_bank.c:359      OR R0,R1
.org 0x7C82
    BNE +36 ; ahn8_bank.c:360      BNE L_42
.org 0x7C84
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:362      LDXI16 RP0,[RP3+0]
.org 0x7C87
    PUSH16 RP0 ; ahn8_bank.c:363      PUSH16 RP0
.org 0x7C89
    CALL 0x0F8B ; ahn8_bank.c:364      CALL c_61686E385F62616E6B5F636F756E74
.org 0x7C8C
    MOV16 RP1,RP0 ; ahn8_bank.c:365      MOV16 RP1,RP0
.org 0x7C8E
    POP16 RP0 ; ahn8_bank.c:366      POP16 RP0
.org 0x7C90
    CMP16 RP0,RP1 ; ahn8_bank.c:367      CMP16 RP0,RP1
.org 0x7C92
    LDI16 RP0,0x0001 ; ahn8_bank.c:368      LDI16 RP0,1
.org 0x7C96
    BHS +4 ; ahn8_bank.c:369      BHS +4
.org 0x7C98
    LDI16 RP0,0x0000 ; ahn8_bank.c:370      LDI16 RP0,0
.org 0x7C9C
    OR R0,R1 ; ahn8_bank.c:371      OR R0,R1
.org 0x7C9E
    LDI16 RP0,0x0000 ; ahn8_bank.c:372      LDI16 RP0,0
.org 0x7CA2
    BEQ +2 ; ahn8_bank.c:373      BEQ +2
.org 0x7CA4
    INC16 RP0 ; ahn8_bank.c:374      INC16 RP0
.org 0x7CA6
    JR +4 ; ahn8_bank.c:375      JR L_43
.org 0x7CA8
    LDI16 RP0,0x0001 ; ahn8_bank.c:377      LDI16 RP0,1
.org 0x7CAC
    OR R0,R1 ; ahn8_bank.c:379      OR R0,R1
.org 0x7CAE
    BEQ +6 ; ahn8_bank.c:380      BEQ L_40
.org 0x7CB0
    LDI16 RP0,0x0000 ; ahn8_bank.c:382      LDI16 RP0,0x0000
.org 0x7CB4
    JR +63 ; ahn8_bank.c:383      JR L_37
.org 0x7CB6
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:386      LDXI16 RP0,[RP3+2]
.org 0x7CB9
    LDI16 RP1,0x1000 ; ahn8_bank.c:387      LDI16 RP1,0x1000
.org 0x7CBD
    CMP16 RP0,RP1 ; ahn8_bank.c:388      CMP16 RP0,RP1
.org 0x7CBF
    BHI +42 ; ahn8_bank.c:389      BHI L_48
.org 0x7CC1
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:391      LDXI16 RP0,[RP3+4]
.org 0x7CC4
    PUSH16 RP0 ; ahn8_bank.c:392      PUSH16 RP0
.org 0x7CC6
    LDI16 RP0,0x1000 ; ahn8_bank.c:393      LDI16 RP0,0x1000
.org 0x7CCA
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:394      LDXI16 RP1,[RP3+2]
.org 0x7CCD
    SUB16 RP0,RP1 ; ahn8_bank.c:395      SUB16 RP0,RP1
.org 0x7CCF
    MOV16 RP1,RP0 ; ahn8_bank.c:396      MOV16 RP1,RP0
.org 0x7CD1
    POP16 RP0 ; ahn8_bank.c:397      POP16 RP0
.org 0x7CD3
    CMP16 RP0,RP1 ; ahn8_bank.c:398      CMP16 RP0,RP1
.org 0x7CD5
    LDI16 RP0,0x0001 ; ahn8_bank.c:399      LDI16 RP0,1
.org 0x7CD9
    BLS +4 ; ahn8_bank.c:400      BLS +4
.org 0x7CDB
    LDI16 RP0,0x0000 ; ahn8_bank.c:401      LDI16 RP0,0
.org 0x7CDF
    OR R0,R1 ; ahn8_bank.c:402      OR R0,R1
.org 0x7CE1
    LDI16 RP0,0x0000 ; ahn8_bank.c:403      LDI16 RP0,0
.org 0x7CE5
    BEQ +2 ; ahn8_bank.c:404      BEQ +2
.org 0x7CE7
    INC16 RP0 ; ahn8_bank.c:405      INC16 RP0
.org 0x7CE9
    JR +4 ; ahn8_bank.c:406      JR L_49
.org 0x7CEB
    LDI16 RP0,0x0000 ; ahn8_bank.c:408      LDI16 RP0,0
.org 0x7CEF
    JR +4 ; ahn8_bank.c:410      JR L_37
.org 0x7CF1
    LDI16 RP0,0x0000 ; ahn8_bank.c:412      LDI16 RP0,0
.org 0x7CF5
    LDI16 RP1,0x0008 ; ahn8_bank.c:414      LDI16 RP1,8
.org 0x7CF9
    ADD16 RP3,RP1 ; ahn8_bank.c:415      ADD16 RP3,RP1
.org 0x7CFB
    RET ; ahn8_bank.c:416      RET
.org 0x7CFC
    HALT ; ahn8_bank.c:418      HALT
.org 0x7CFD
    JR -3 ; ahn8_bank.c:419      JR __frame_fault
