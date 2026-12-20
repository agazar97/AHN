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
    LDI16 RP2,0x0B2C ; LDI16 RP2,2860
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1084 ; CALL 4228
.org 0x1060
    CALL 0x1DC8 ; CALL 7624
.org 0x1063
    CALL 0x207A ; CALL 8314
.org 0x1066
    CALL 0x4AD5 ; CALL 19157
.org 0x1069
    CALL 0x4ED9 ; CALL 20185
.org 0x106C
    CALL 0x591A ; CALL 22810
.org 0x106F
    CALL 0x5F3F ; CALL 24383
.org 0x1072
    CALL 0x6C6B ; CALL 27755
.org 0x1075
    CALL 0x6ED8 ; CALL 28376
.org 0x1078
    CALL 0x7054 ; CALL 28756
.org 0x107B
    CALL 0x7520 ; CALL 29984
.org 0x107E
    CALL 0x697B ; CALL 27003
.org 0x1081
    JMP 0x0208 ; JMP 0x0208
.org 0x1084
    LDI16 RP1,0x0006 ; dialog.c:14      LDI16 RP1,6
.org 0x1088
    SUB16 RP3,RP1 ; dialog.c:15      SUB16 RP3,RP1
.org 0x108A
    LDI16 RP1,0xA000 ; dialog.c:16      LDI16 RP1,0xA000
.org 0x108E
    CMP16 RP3,RP1 ; dialog.c:17      CMP16 RP3,RP1
.org 0x1090
    BHS +3 ; dialog.c:18      BHS +3
.org 0x1092
    JMP 0x1B68 ; dialog.c:19      JMP __frame_fault
.org 0x1095
    LDI16 RP1,0x0006 ; dialog.c:20      LDI16 RP1,6
.org 0x1099
    ADD16 RP3,RP1 ; dialog.c:21      ADD16 RP3,RP1
.org 0x109B
    RET ; dialog.c:22      RET
.org 0x109C
    LDI16 RP1,0x0008 ; dialog.c:26      LDI16 RP1,8
.org 0x10A0
    SUB16 RP3,RP1 ; dialog.c:27      SUB16 RP3,RP1
.org 0x10A2
    LDI16 RP1,0xA000 ; dialog.c:28      LDI16 RP1,0xA000
.org 0x10A6
    CMP16 RP3,RP1 ; dialog.c:29      CMP16 RP3,RP1
.org 0x10A8
    BHS +3 ; dialog.c:30      BHS +3
.org 0x10AA
    JMP 0x1B68 ; dialog.c:31      JMP __frame_fault
.org 0x10AD
    LDS16 RP0,[SP+2] ; dialog.c:32      LDS16 RP0,[SP+2]
.org 0x10B0
    STXI16 [RP3+0],RP0 ; dialog.c:33      STXI16 [RP3+0],RP0
.org 0x10B3
    LDI16 RP0,0x1B6B ; dialog.c:36      LDI16 RP0,str_0
.org 0x10B7
    STXI16 [RP3+2],RP0 ; dialog.c:37      STXI16 [RP3+2],RP0
.org 0x10BA
    LDI16 RP0,0x1BCA ; dialog.c:40      LDI16 RP0,str_1
.org 0x10BE
    STXI16 [RP3+4],RP0 ; dialog.c:41      STXI16 [RP3+4],RP0
.org 0x10C1
    LDXI16 RP0,[RP3+0] ; dialog.c:44      LDXI16 RP0,[RP3+0]
.org 0x10C4
    LDI16 RP1,0x005E ; dialog.c:45      LDI16 RP1,0x005E
.org 0x10C8
    CMP16 RP0,RP1 ; dialog.c:46      CMP16 RP0,RP1
.org 0x10CA
    BHS +68 ; dialog.c:47      BHS L_8
.org 0x10CC
    LDXI16 RP0,[RP3+0] ; dialog.c:49      LDXI16 RP0,[RP3+0]
.org 0x10CF
    LDI16 RP1,0x0029 ; dialog.c:50      LDI16 RP1,0x0029
.org 0x10D3
    CMP16 RP0,RP1 ; dialog.c:51      CMP16 RP0,RP1
.org 0x10D5
    BEQ +41 ; dialog.c:52      BEQ L_10
.org 0x10D7
    LDXI16 RP0,[RP3+2] ; dialog.c:54      LDXI16 RP0,[RP3+2]
.org 0x10DA
    LDXI16 RP1,[RP3+0] ; dialog.c:55      LDXI16 RP1,[RP3+0]
.org 0x10DD
    ADD16 RP0,RP1 ; dialog.c:56      ADD16 RP0,RP1
.org 0x10DF
    LDX R0,[RP0] ; dialog.c:57      LDX R0,[RP0]
.org 0x10E1
    LDI R1,0x00 ; dialog.c:58      LDI R1,0
.org 0x10E4
    LDI16 RP1,0x0020 ; dialog.c:59      LDI16 RP1,0x0020
.org 0x10E8
    CMP16 RP0,RP1 ; dialog.c:60      CMP16 RP0,RP1
.org 0x10EA
    LDI16 RP0,0x0001 ; dialog.c:61      LDI16 RP0,1
.org 0x10EE
    BEQ +4 ; dialog.c:62      BEQ +4
.org 0x10F0
    LDI16 RP0,0x0000 ; dialog.c:63      LDI16 RP0,0
.org 0x10F4
    OR R0,R1 ; dialog.c:64      OR R0,R1
.org 0x10F6
    LDI16 RP0,0x0000 ; dialog.c:65      LDI16 RP0,0
.org 0x10FA
    BEQ +2 ; dialog.c:66      BEQ +2
.org 0x10FC
    INC16 RP0 ; dialog.c:67      INC16 RP0
.org 0x10FE
    JR +4 ; dialog.c:68      JR L_11
.org 0x1100
    LDI16 RP0,0x0000 ; dialog.c:70      LDI16 RP0,0
.org 0x1104
    OR R0,R1 ; dialog.c:72      OR R0,R1
.org 0x1106
    LDI16 RP0,0x0000 ; dialog.c:73      LDI16 RP0,0
.org 0x110A
    BEQ +2 ; dialog.c:74      BEQ +2
.org 0x110C
    INC16 RP0 ; dialog.c:75      INC16 RP0
.org 0x110E
    JR +4 ; dialog.c:76      JR L_9
.org 0x1110
    LDI16 RP0,0x0001 ; dialog.c:78      LDI16 RP0,1
.org 0x1114
    OR R0,R1 ; dialog.c:80      OR R0,R1
.org 0x1116
    BEQ +9 ; dialog.c:81      BEQ L_6
.org 0x1118
    LDI16 RP0,0x0000 ; dialog.c:83      LDI16 RP0,0x0000
.org 0x111C
    LDI R1,0x00 ; dialog.c:84      LDI R1,0
.org 0x111F
    JR +48 ; dialog.c:85      JR L_1
.org 0x1121
    LD R0,[0x8AFA] ; dialog.c:88      LD R0,[c_73686966745F646F776E]
.org 0x1125
    LDI R1,0x00 ; dialog.c:89      LDI R1,0
.org 0x1128
    OR R0,R1 ; dialog.c:90      OR R0,R1
.org 0x112A
    BEQ +15 ; dialog.c:91      BEQ L_12
.org 0x112C
    LDXI16 RP0,[RP3+4] ; dialog.c:93      LDXI16 RP0,[RP3+4]
.org 0x112F
    LDXI16 RP1,[RP3+0] ; dialog.c:94      LDXI16 RP1,[RP3+0]
.org 0x1132
    ADD16 RP0,RP1 ; dialog.c:95      ADD16 RP0,RP1
.org 0x1134
    LDX R0,[RP0] ; dialog.c:96      LDX R0,[RP0]
.org 0x1136
    LDI R1,0x00 ; dialog.c:97      LDI R1,0
.org 0x1139
    JR +13 ; dialog.c:98      JR L_13
.org 0x113B
    LDXI16 RP0,[RP3+2] ; dialog.c:100      LDXI16 RP0,[RP3+2]
.org 0x113E
    LDXI16 RP1,[RP3+0] ; dialog.c:101      LDXI16 RP1,[RP3+0]
.org 0x1141
    ADD16 RP0,RP1 ; dialog.c:102      ADD16 RP0,RP1
.org 0x1143
    LDX R0,[RP0] ; dialog.c:103      LDX R0,[RP0]
.org 0x1145
    LDI R1,0x00 ; dialog.c:104      LDI R1,0
.org 0x1148
    LDI R1,0x00 ; dialog.c:106      LDI R1,0
.org 0x114B
    JR +4 ; dialog.c:107      JR L_1
.org 0x114D
    LDI16 RP0,0x0000 ; dialog.c:109      LDI16 RP0,0
.org 0x1151
    LDI16 RP1,0x0008 ; dialog.c:111      LDI16 RP1,8
.org 0x1155
    ADD16 RP3,RP1 ; dialog.c:112      ADD16 RP3,RP1
.org 0x1157
    RET ; dialog.c:113      RET
.org 0x1158
    LDI16 RP1,0x0018 ; dialog.c:117      LDI16 RP1,24
.org 0x115C
    SUB16 RP3,RP1 ; dialog.c:118      SUB16 RP3,RP1
.org 0x115E
    LDI16 RP1,0xA000 ; dialog.c:119      LDI16 RP1,0xA000
.org 0x1162
    CMP16 RP3,RP1 ; dialog.c:120      CMP16 RP3,RP1
.org 0x1164
    BHS +3 ; dialog.c:121      BHS +3
.org 0x1166
    JMP 0x1B68 ; dialog.c:122      JMP __frame_fault
.org 0x1169
    LDS16 RP0,[SP+4] ; dialog.c:123      LDS16 RP0,[SP+4]
.org 0x116C
    STXI [RP3+0],R0 ; dialog.c:124      STXI [RP3+0],R0
.org 0x116F
    LDS16 RP0,[SP+2] ; dialog.c:125      LDS16 RP0,[SP+2]
.org 0x1172
    STXI16 [RP3+1],RP0 ; dialog.c:126      STXI16 [RP3+1],RP0
.org 0x1175
    LDI16 RP0,0x0000 ; dialog.c:130      LDI16 RP0,0x0000
.org 0x1179
    LDI R1,0x00 ; dialog.c:131      LDI R1,0
.org 0x117C
    STXI [RP3+16],R0 ; dialog.c:132      STXI [RP3+16],R0
.org 0x117F
    LDI16 RP0,0x0000 ; dialog.c:141      LDI16 RP0,0x0000
.org 0x1183
    LDI R1,0x00 ; dialog.c:142      LDI R1,0
.org 0x1186
    STXI [RP3+17],R0 ; dialog.c:143      STXI [RP3+17],R0
.org 0x1189
    LDXI R0,[RP3+17] ; dialog.c:145      LDXI R0,[RP3+17]
.org 0x118C
    LDI R1,0x00 ; dialog.c:146      LDI R1,0
.org 0x118F
    LDI16 RP1,0x000B ; dialog.c:147      LDI16 RP1,0x000B
.org 0x1193
    CMP16 RP0,RP1 ; dialog.c:148      CMP16 RP0,RP1
.org 0x1195
    BGE +40 ; dialog.c:149      BGE L_28
.org 0x1197
    LDXI16 RP0,[RP3+1] ; dialog.c:151      LDXI16 RP0,[RP3+1]
.org 0x119A
    LDXI R2,[RP3+17] ; dialog.c:152      LDXI R2,[RP3+17]
.org 0x119D
    LDI R3,0x00 ; dialog.c:153      LDI R3,0
.org 0x11A0
    ADD16 RP0,RP1 ; dialog.c:154      ADD16 RP0,RP1
.org 0x11A2
    PUSH16 RP0 ; dialog.c:155      PUSH16 RP0
.org 0x11A4
    LDI16 RP0,0x0020 ; dialog.c:156      LDI16 RP0,0x0020
.org 0x11A8
    LDI R1,0x00 ; dialog.c:157      LDI R1,0
.org 0x11AB
    POP16 RP1 ; dialog.c:158      POP16 RP1
.org 0x11AD
    STX [RP1],R0 ; dialog.c:159      STX [RP1],R0
.org 0x11AF
    LDXI R0,[RP3+17] ; dialog.c:161      LDXI R0,[RP3+17]
.org 0x11B2
    LDI R1,0x00 ; dialog.c:162      LDI R1,0
.org 0x11B5
    INC16 RP0 ; dialog.c:163      INC16 RP0
.org 0x11B7
    LDI R1,0x00 ; dialog.c:164      LDI R1,0
.org 0x11BA
    STXI [RP3+17],R0 ; dialog.c:165      STXI [RP3+17],R0
.org 0x11BD
    JR -54 ; dialog.c:166      JR L_26
.org 0x11BF
    LDI16 RP0,0x0003 ; dialog.c:170      LDI16 RP0,3
.org 0x11C3
    ADD16 RP0,RP3 ; dialog.c:171      ADD16 RP0,RP3
.org 0x11C5
    PUSH16 RP0 ; dialog.c:172      PUSH16 RP0
.org 0x11C7
    LDI16 RP0,0x0000 ; dialog.c:173      LDI16 RP0,0x0000
.org 0x11CB
    LDI R1,0x00 ; dialog.c:174      LDI R1,0
.org 0x11CE
    POP16 RP1 ; dialog.c:175      POP16 RP1
.org 0x11D0
    STX [RP1],R0 ; dialog.c:176      STX [RP1],R0
.org 0x11D2
    LDXI R0,[RP3+0] ; dialog.c:178      LDXI R0,[RP3+0]
.org 0x11D5
    LDI R1,0x00 ; dialog.c:179      LDI R1,0
.org 0x11D8
    LDI16 RP1,0x0001 ; dialog.c:180      LDI16 RP1,0x0001
.org 0x11DC
    CMP16 RP0,RP1 ; dialog.c:181      CMP16 RP0,RP1
.org 0x11DE
    BNE +58 ; dialog.c:182      BNE L_29
.org 0x11E0
    LDI16 RP0,0x8880 ; dialog.c:184      LDI16 RP0,c_73656C6563746564
.org 0x11E4
    PUSH16 RP0 ; dialog.c:185      PUSH16 RP0
.org 0x11E6
    LDI16 RP0,0x0003 ; dialog.c:186      LDI16 RP0,3
.org 0x11EA
    ADD16 RP0,RP3 ; dialog.c:187      ADD16 RP0,RP3
.org 0x11EC
    PUSH16 RP0 ; dialog.c:188      PUSH16 RP0
.org 0x11EE
    CALL 0x5FF1 ; dialog.c:189      CALL c_646973706C61795F6E616D65
.org 0x11F1
    ADJSP +4 ; dialog.c:190      ADJSP +4
.org 0x11F3
    LDI16 RP0,0x0003 ; dialog.c:192      LDI16 RP0,3
.org 0x11F7
    ADD16 RP0,RP3 ; dialog.c:193      ADD16 RP0,RP3
.org 0x11F9
    LDXI R2,[RP3+16] ; dialog.c:194      LDXI R2,[RP3+16]
.org 0x11FC
    LDI R3,0x00 ; dialog.c:195      LDI R3,0
.org 0x11FF
    ADD16 RP0,RP1 ; dialog.c:196      ADD16 RP0,RP1
.org 0x1201
    LDX R0,[RP0] ; dialog.c:197      LDX R0,[RP0]
.org 0x1203
    LDI R1,0x00 ; dialog.c:198      LDI R1,0
.org 0x1206
    OR R0,R1 ; dialog.c:199      OR R0,R1
.org 0x1208
    BEQ +16 ; dialog.c:200      BEQ L_35
.org 0x120A
    LDXI R0,[RP3+16] ; dialog.c:202      LDXI R0,[RP3+16]
.org 0x120D
    LDI R1,0x00 ; dialog.c:203      LDI R1,0
.org 0x1210
    INC16 RP0 ; dialog.c:204      INC16 RP0
.org 0x1212
    LDI R1,0x00 ; dialog.c:205      LDI R1,0
.org 0x1215
    STXI [RP3+16],R0 ; dialog.c:206      STXI [RP3+16],R0
.org 0x1218
    JR -39 ; dialog.c:208      JR L_33
.org 0x121A
    LDI16 RP0,0x0003 ; dialog.c:214      LDI16 RP0,0x0003
.org 0x121E
    PUSH16 RP0 ; dialog.c:215      PUSH16 RP0
.org 0x1220
    LDI16 RP0,0x000A ; dialog.c:216      LDI16 RP0,0x000A
.org 0x1224
    PUSH16 RP0 ; dialog.c:217      PUSH16 RP0
.org 0x1226
    LDI16 RP0,0x0001 ; dialog.c:218      LDI16 RP0,0x0001
.org 0x122A
    PUSH16 RP0 ; dialog.c:219      PUSH16 RP0
.org 0x122C
    LDI16 RP0,0x1C29 ; dialog.c:220      LDI16 RP0,str_2
.org 0x1230
    PUSH16 RP0 ; dialog.c:221      PUSH16 RP0
.org 0x1232
    CALL 0x0F94 ; dialog.c:222      CALL c_61686E385F746578745F7772697465
.org 0x1235
    ADJSP +8 ; dialog.c:223      ADJSP +8
.org 0x1237
    LDI16 RP0,0x0003 ; dialog.c:225      LDI16 RP0,0x0003
.org 0x123B
    PUSH16 RP0 ; dialog.c:226      PUSH16 RP0
.org 0x123D
    LDI16 RP0,0x000B ; dialog.c:227      LDI16 RP0,0x000B
.org 0x1241
    PUSH16 RP0 ; dialog.c:228      PUSH16 RP0
.org 0x1243
    LDI16 RP0,0x0001 ; dialog.c:229      LDI16 RP0,0x0001
.org 0x1247
    PUSH16 RP0 ; dialog.c:230      PUSH16 RP0
.org 0x1249
    LDXI R0,[RP3+0] ; dialog.c:231      LDXI R0,[RP3+0]
.org 0x124C
    LDI R1,0x00 ; dialog.c:232      LDI R1,0
.org 0x124F
    LDI16 RP1,0x0001 ; dialog.c:233      LDI16 RP1,0x0001
.org 0x1253
    CMP16 RP0,RP1 ; dialog.c:234      CMP16 RP0,RP1
.org 0x1255
    BNE +6 ; dialog.c:235      BNE L_36
.org 0x1257
    LDI16 RP0,0x1C4C ; dialog.c:237      LDI16 RP0,str_3
.org 0x125B
    JR +24 ; dialog.c:238      JR L_37
.org 0x125D
    LDXI R0,[RP3+0] ; dialog.c:240      LDXI R0,[RP3+0]
.org 0x1260
    LDI R1,0x00 ; dialog.c:241      LDI R1,0
.org 0x1263
    LDI16 RP1,0x0002 ; dialog.c:242      LDI16 RP1,0x0002
.org 0x1267
    CMP16 RP0,RP1 ; dialog.c:243      CMP16 RP0,RP1
.org 0x1269
    BNE +6 ; dialog.c:244      BNE L_38
.org 0x126B
    LDI16 RP0,0x1C6F ; dialog.c:246      LDI16 RP0,str_4
.org 0x126F
    JR +4 ; dialog.c:247      JR L_39
.org 0x1271
    LDI16 RP0,0x1C93 ; dialog.c:249      LDI16 RP0,str_5
.org 0x1275
    PUSH16 RP0 ; dialog.c:252      PUSH16 RP0
.org 0x1277
    CALL 0x0F94 ; dialog.c:253      CALL c_61686E385F746578745F7772697465
.org 0x127A
    ADJSP +8 ; dialog.c:254      ADJSP +8
.org 0x127C
    LDI16 RP0,0x0003 ; dialog.c:256      LDI16 RP0,0x0003
.org 0x1280
    PUSH16 RP0 ; dialog.c:257      PUSH16 RP0
.org 0x1282
    LDI16 RP0,0x000C ; dialog.c:258      LDI16 RP0,0x000C
.org 0x1286
    PUSH16 RP0 ; dialog.c:259      PUSH16 RP0
.org 0x1288
    LDI16 RP0,0x0001 ; dialog.c:260      LDI16 RP0,0x0001
.org 0x128C
    PUSH16 RP0 ; dialog.c:261      PUSH16 RP0
.org 0x128E
    LDI16 RP0,0x1CB6 ; dialog.c:262      LDI16 RP0,str_6
.org 0x1292
    PUSH16 RP0 ; dialog.c:263      PUSH16 RP0
.org 0x1294
    CALL 0x0F94 ; dialog.c:264      CALL c_61686E385F746578745F7772697465
.org 0x1297
    ADJSP +8 ; dialog.c:265      ADJSP +8
.org 0x1299
    LDI16 RP0,0x0001 ; dialog.c:268      LDI16 RP0,0x0001
.org 0x129D
    OR R0,R1 ; dialog.c:269      OR R0,R1
.org 0x129F
    BNE +3 ; dialog.c:270      BNE +3
.org 0x12A1
    JMP 0x1622 ; dialog.c:271      JMP L_43
.org 0x12A4
    LDI16 RP0,0x0006 ; dialog.c:273      LDI16 RP0,0x0006
.org 0x12A8
    PUSH16 RP0 ; dialog.c:274      PUSH16 RP0
.org 0x12AA
    LDI16 RP0,0x000D ; dialog.c:275      LDI16 RP0,0x000D
.org 0x12AE
    PUSH16 RP0 ; dialog.c:276      PUSH16 RP0
.org 0x12B0
    LDI16 RP0,0x0000 ; dialog.c:277      LDI16 RP0,0x0000
.org 0x12B4
    PUSH16 RP0 ; dialog.c:278      PUSH16 RP0
.org 0x12B6
    LDI16 RP0,0x1CD9 ; dialog.c:279      LDI16 RP0,str_7
.org 0x12BA
    PUSH16 RP0 ; dialog.c:280      PUSH16 RP0
.org 0x12BC
    CALL 0x0F94 ; dialog.c:281      CALL c_61686E385F746578745F7772697465
.org 0x12BF
    ADJSP +8 ; dialog.c:282      ADJSP +8
.org 0x12C1
    LDI16 RP0,0x0006 ; dialog.c:283      LDI16 RP0,0x0006
.org 0x12C5
    PUSH16 RP0 ; dialog.c:284      PUSH16 RP0
.org 0x12C7
    LDI16 RP0,0x000D ; dialog.c:285      LDI16 RP0,0x000D
.org 0x12CB
    PUSH16 RP0 ; dialog.c:286      PUSH16 RP0
.org 0x12CD
    LDI16 RP0,0x0000 ; dialog.c:287      LDI16 RP0,0x0000
.org 0x12D1
    PUSH16 RP0 ; dialog.c:288      PUSH16 RP0
.org 0x12D3
    LDI16 RP0,0x0003 ; dialog.c:289      LDI16 RP0,3
.org 0x12D7
    ADD16 RP0,RP3 ; dialog.c:290      ADD16 RP0,RP3
.org 0x12D9
    PUSH16 RP0 ; dialog.c:291      PUSH16 RP0
.org 0x12DB
    CALL 0x0F94 ; dialog.c:292      CALL c_61686E385F746578745F7772697465
.org 0x12DE
    ADJSP +8 ; dialog.c:293      ADJSP +8
.org 0x12E0
    CALL 0x64DB ; dialog.c:295      CALL c_6B65795F77616974
.org 0x12E3
    STXI16 [RP3+22],RP0 ; dialog.c:296      STXI16 [RP3+22],RP0
.org 0x12E6
    LDXI16 RP0,[RP3+22] ; dialog.c:297      LDXI16 RP0,[RP3+22]
.org 0x12E9
    LDI16 RP1,0x0076 ; dialog.c:298      LDI16 RP1,0x0076
.org 0x12ED
    CMP16 RP0,RP1 ; dialog.c:299      CMP16 RP0,RP1
.org 0x12EF
    BNE +10 ; dialog.c:300      BNE L_45
.org 0x12F1
    LDI16 RP0,0x0000 ; dialog.c:302      LDI16 RP0,0x0000
.org 0x12F5
    LDI R1,0x00 ; dialog.c:303      LDI R1,0
.org 0x12F8
    JMP 0x16C4 ; dialog.c:304      JMP L_14
.org 0x12FB
    LDXI16 RP0,[RP3+22] ; dialog.c:307      LDXI16 RP0,[RP3+22]
.org 0x12FE
    LDI16 RP1,0x0066 ; dialog.c:308      LDI16 RP1,0x0066
.org 0x1302
    CMP16 RP0,RP1 ; dialog.c:309      CMP16 RP0,RP1
.org 0x1304
    BNE +18 ; dialog.c:310      BNE L_49
.org 0x1306
    LDXI R0,[RP3+16] ; dialog.c:312      LDXI R0,[RP3+16]
.org 0x1309
    LDI R1,0x00 ; dialog.c:313      LDI R1,0
.org 0x130C
    OR R0,R1 ; dialog.c:314      OR R0,R1
.org 0x130E
    LDI16 RP0,0x0000 ; dialog.c:315      LDI16 RP0,0
.org 0x1312
    BEQ +2 ; dialog.c:316      BEQ +2
.org 0x1314
    INC16 RP0 ; dialog.c:317      INC16 RP0
.org 0x1316
    JR +4 ; dialog.c:318      JR L_50
.org 0x1318
    LDI16 RP0,0x0000 ; dialog.c:320      LDI16 RP0,0
.org 0x131C
    OR R0,R1 ; dialog.c:322      OR R0,R1
.org 0x131E
    BEQ +44 ; dialog.c:323      BEQ L_47
.org 0x1320
    LDI16 RP0,0x0003 ; dialog.c:325      LDI16 RP0,3
.org 0x1324
    ADD16 RP0,RP3 ; dialog.c:326      ADD16 RP0,RP3
.org 0x1326
    PUSH16 RP0 ; dialog.c:327      PUSH16 RP0
.org 0x1328
    LDXI R0,[RP3+16] ; dialog.c:328      LDXI R0,[RP3+16]
.org 0x132B
    LDI R1,0x00 ; dialog.c:329      LDI R1,0
.org 0x132E
    DEC16 RP0 ; dialog.c:330      DEC16 RP0
.org 0x1330
    LDI R1,0x00 ; dialog.c:331      LDI R1,0
.org 0x1333
    STXI [RP3+16],R0 ; dialog.c:332      STXI [RP3+16],R0
.org 0x1336
    MOV16 RP1,RP0 ; dialog.c:333      MOV16 RP1,RP0
.org 0x1338
    POP16 RP0 ; dialog.c:334      POP16 RP0
.org 0x133A
    ADD16 RP0,RP1 ; dialog.c:335      ADD16 RP0,RP1
.org 0x133C
    PUSH16 RP0 ; dialog.c:336      PUSH16 RP0
.org 0x133E
    LDI16 RP0,0x0000 ; dialog.c:337      LDI16 RP0,0x0000
.org 0x1342
    LDI R1,0x00 ; dialog.c:338      LDI R1,0
.org 0x1345
    POP16 RP1 ; dialog.c:339      POP16 RP1
.org 0x1347
    STX [RP1],R0 ; dialog.c:340      STX [RP1],R0
.org 0x1349
    JMP 0x161F ; dialog.c:341      JMP L_42
.org 0x134C
    LDI16 RP0,0x0000 ; dialog.c:345      LDI16 RP0,0x0000
.org 0x1350
    LDI R1,0x00 ; dialog.c:346      LDI R1,0
.org 0x1353
    STXI [RP3+19],R0 ; dialog.c:347      STXI [RP3+19],R0
.org 0x1356
    LDI16 RP0,0x0000 ; dialog.c:348      LDI16 RP0,0x0000
.org 0x135A
    LDI R1,0x00 ; dialog.c:349      LDI R1,0
.org 0x135D
    STXI [RP3+20],R0 ; dialog.c:350      STXI [RP3+20],R0
.org 0x1360
    LDI16 RP0,0x0000 ; dialog.c:352      LDI16 RP0,0x0000
.org 0x1364
    LDI R1,0x00 ; dialog.c:353      LDI R1,0
.org 0x1367
    STXI [RP3+17],R0 ; dialog.c:354      STXI [RP3+17],R0
.org 0x136A
    LDXI R0,[RP3+17] ; dialog.c:356      LDXI R0,[RP3+17]
.org 0x136D
    LDI R1,0x00 ; dialog.c:357      LDI R1,0
.org 0x1370
    LDXI R2,[RP3+16] ; dialog.c:358      LDXI R2,[RP3+16]
.org 0x1373
    LDI R3,0x00 ; dialog.c:359      LDI R3,0
.org 0x1376
    CMP16 RP0,RP1 ; dialog.c:360      CMP16 RP0,RP1
.org 0x1378
    BGE +69 ; dialog.c:361      BGE L_55
.org 0x137A
    LDI16 RP0,0x0003 ; dialog.c:363      LDI16 RP0,3
.org 0x137E
    ADD16 RP0,RP3 ; dialog.c:364      ADD16 RP0,RP3
.org 0x1380
    LDXI R2,[RP3+17] ; dialog.c:365      LDXI R2,[RP3+17]
.org 0x1383
    LDI R3,0x00 ; dialog.c:366      LDI R3,0
.org 0x1386
    ADD16 RP0,RP1 ; dialog.c:367      ADD16 RP0,RP1
.org 0x1388
    LDX R0,[RP0] ; dialog.c:368      LDX R0,[RP0]
.org 0x138A
    LDI R1,0x00 ; dialog.c:369      LDI R1,0
.org 0x138D
    LDI16 RP1,0x002E ; dialog.c:370      LDI16 RP1,0x002E
.org 0x1391
    CMP16 RP0,RP1 ; dialog.c:371      CMP16 RP0,RP1
.org 0x1393
    BNE +12 ; dialog.c:372      BNE L_57
.org 0x1395
    LDI16 RP0,0x0001 ; dialog.c:374      LDI16 RP0,0x0001
.org 0x1399
    LDI R1,0x00 ; dialog.c:375      LDI R1,0
.org 0x139C
    STXI [RP3+20],R0 ; dialog.c:376      STXI [RP3+20],R0
.org 0x139F
    JR +30 ; dialog.c:377      JR L_55
.org 0x13A1
    LDXI R0,[RP3+19] ; dialog.c:380      LDXI R0,[RP3+19]
.org 0x13A4
    LDI R1,0x00 ; dialog.c:381      LDI R1,0
.org 0x13A7
    INC16 RP0 ; dialog.c:382      INC16 RP0
.org 0x13A9
    LDI R1,0x00 ; dialog.c:383      LDI R1,0
.org 0x13AC
    STXI [RP3+19],R0 ; dialog.c:384      STXI [RP3+19],R0
.org 0x13AF
    LDXI R0,[RP3+17] ; dialog.c:387      LDXI R0,[RP3+17]
.org 0x13B2
    LDI R1,0x00 ; dialog.c:388      LDI R1,0
.org 0x13B5
    INC16 RP0 ; dialog.c:389      INC16 RP0
.org 0x13B7
    LDI R1,0x00 ; dialog.c:390      LDI R1,0
.org 0x13BA
    STXI [RP3+17],R0 ; dialog.c:391      STXI [RP3+17],R0
.org 0x13BD
    JR -85 ; dialog.c:392      JR L_53
.org 0x13BF
    LDXI16 RP0,[RP3+22] ; dialog.c:396      LDXI16 RP0,[RP3+22]
.org 0x13C2
    LDI16 RP1,0x005A ; dialog.c:397      LDI16 RP1,0x005A
.org 0x13C6
    CMP16 RP0,RP1 ; dialog.c:398      CMP16 RP0,RP1
.org 0x13C8
    BNE +18 ; dialog.c:399      BNE L_64
.org 0x13CA
    LDXI R0,[RP3+19] ; dialog.c:401      LDXI R0,[RP3+19]
.org 0x13CD
    LDI R1,0x00 ; dialog.c:402      LDI R1,0
.org 0x13D0
    OR R0,R1 ; dialog.c:403      OR R0,R1
.org 0x13D2
    LDI16 RP0,0x0000 ; dialog.c:404      LDI16 RP0,0
.org 0x13D6
    BEQ +2 ; dialog.c:405      BEQ +2
.org 0x13D8
    INC16 RP0 ; dialog.c:406      INC16 RP0
.org 0x13DA
    JR +4 ; dialog.c:407      JR L_65
.org 0x13DC
    LDI16 RP0,0x0000 ; dialog.c:409      LDI16 RP0,0
.org 0x13E0
    OR R0,R1 ; dialog.c:411      OR R0,R1
.org 0x13E2
    BEQ +80 ; dialog.c:412      BEQ L_62
.org 0x13E4
    LDXI R0,[RP3+20] ; dialog.c:414      LDXI R0,[RP3+20]
.org 0x13E7
    LDI R1,0x00 ; dialog.c:415      LDI R1,0
.org 0x13EA
    OR R0,R1 ; dialog.c:416      OR R0,R1
.org 0x13EC
    LDI16 RP0,0x0000 ; dialog.c:417      LDI16 RP0,0
.org 0x13F0
    BNE +2 ; dialog.c:418      BNE +2
.org 0x13F2
    INC16 RP0 ; dialog.c:419      INC16 RP0
.org 0x13F4
    OR R0,R1 ; dialog.c:420      OR R0,R1
.org 0x13F6
    BNE +44 ; dialog.c:421      BNE L_66
.org 0x13F8
    LDXI R0,[RP3+16] ; dialog.c:423      LDXI R0,[RP3+16]
.org 0x13FB
    LDI R1,0x00 ; dialog.c:424      LDI R1,0
.org 0x13FE
    PUSH16 RP0 ; dialog.c:425      PUSH16 RP0
.org 0x1400
    LDXI R0,[RP3+19] ; dialog.c:426      LDXI R0,[RP3+19]
.org 0x1403
    LDI R1,0x00 ; dialog.c:427      LDI R1,0
.org 0x1406
    INC16 RP0 ; dialog.c:428      INC16 RP0
.org 0x1408
    MOV16 RP1,RP0 ; dialog.c:429      MOV16 RP1,RP0
.org 0x140A
    POP16 RP0 ; dialog.c:430      POP16 RP0
.org 0x140C
    CMP16 RP0,RP1 ; dialog.c:431      CMP16 RP0,RP1
.org 0x140E
    LDI16 RP0,0x0001 ; dialog.c:432      LDI16 RP0,1
.org 0x1412
    BGT +4 ; dialog.c:433      BGT +4
.org 0x1414
    LDI16 RP0,0x0000 ; dialog.c:434      LDI16 RP0,0
.org 0x1418
    OR R0,R1 ; dialog.c:435      OR R0,R1
.org 0x141A
    LDI16 RP0,0x0000 ; dialog.c:436      LDI16 RP0,0
.org 0x141E
    BEQ +2 ; dialog.c:437      BEQ +2
.org 0x1420
    INC16 RP0 ; dialog.c:438      INC16 RP0
.org 0x1422
    JR +4 ; dialog.c:439      JR L_67
.org 0x1424
    LDI16 RP0,0x0001 ; dialog.c:441      LDI16 RP0,1
.org 0x1428
    OR R0,R1 ; dialog.c:443      OR R0,R1
.org 0x142A
    LDI16 RP0,0x0000 ; dialog.c:444      LDI16 RP0,0
.org 0x142E
    BEQ +2 ; dialog.c:445      BEQ +2
.org 0x1430
    INC16 RP0 ; dialog.c:446      INC16 RP0
.org 0x1432
    JR +4 ; dialog.c:447      JR L_63
.org 0x1434
    LDI16 RP0,0x0000 ; dialog.c:449      LDI16 RP0,0
.org 0x1438
    OR R0,R1 ; dialog.c:451      OR R0,R1
.org 0x143A
    BEQ +3 ; dialog.c:452      BEQ L_60
.org 0x143C
    JMP 0x1622 ; dialog.c:454      JMP L_43
.org 0x143F
    LDXI16 RP0,[RP3+22] ; dialog.c:457      LDXI16 RP0,[RP3+22]
.org 0x1442
    PUSH16 RP0 ; dialog.c:458      PUSH16 RP0
.org 0x1444
    CALL 0x1A04 ; dialog.c:459      CALL fn_letter_104
.org 0x1447
    ADJSP +2 ; dialog.c:460      ADJSP +2
.org 0x1449
    LDI R1,0x00 ; dialog.c:461      LDI R1,0
.org 0x144C
    STXI [RP3+21],R0 ; dialog.c:462      STXI [RP3+21],R0
.org 0x144F
    LDXI16 RP0,[RP3+22] ; dialog.c:463      LDXI16 RP0,[RP3+22]
.org 0x1452
    LDI16 RP1,0x0049 ; dialog.c:464      LDI16 RP1,0x0049
.org 0x1456
    CMP16 RP0,RP1 ; dialog.c:465      CMP16 RP0,RP1
.org 0x1458
    BNE +18 ; dialog.c:466      BNE L_74
.org 0x145A
    LDXI R0,[RP3+0] ; dialog.c:468      LDXI R0,[RP3+0]
.org 0x145D
    LDI R1,0x00 ; dialog.c:469      LDI R1,0
.org 0x1460
    OR R0,R1 ; dialog.c:470      OR R0,R1
.org 0x1462
    LDI16 RP0,0x0000 ; dialog.c:471      LDI16 RP0,0
.org 0x1466
    BEQ +2 ; dialog.c:472      BEQ +2
.org 0x1468
    INC16 RP0 ; dialog.c:473      INC16 RP0
.org 0x146A
    JR +4 ; dialog.c:474      JR L_75
.org 0x146C
    LDI16 RP0,0x0000 ; dialog.c:476      LDI16 RP0,0
.org 0x1470
    OR R0,R1 ; dialog.c:478      OR R0,R1
.org 0x1472
    BEQ +18 ; dialog.c:479      BEQ L_72
.org 0x1474
    LDXI R0,[RP3+19] ; dialog.c:481      LDXI R0,[RP3+19]
.org 0x1477
    LDI R1,0x00 ; dialog.c:482      LDI R1,0
.org 0x147A
    OR R0,R1 ; dialog.c:483      OR R0,R1
.org 0x147C
    LDI16 RP0,0x0000 ; dialog.c:484      LDI16 RP0,0
.org 0x1480
    BEQ +2 ; dialog.c:485      BEQ +2
.org 0x1482
    INC16 RP0 ; dialog.c:486      INC16 RP0
.org 0x1484
    JR +4 ; dialog.c:487      JR L_73
.org 0x1486
    LDI16 RP0,0x0000 ; dialog.c:489      LDI16 RP0,0
.org 0x148A
    OR R0,R1 ; dialog.c:491      OR R0,R1
.org 0x148C
    BEQ +28 ; dialog.c:492      BEQ L_70
.org 0x148E
    LDXI R0,[RP3+20] ; dialog.c:494      LDXI R0,[RP3+20]
.org 0x1491
    LDI R1,0x00 ; dialog.c:495      LDI R1,0
.org 0x1494
    OR R0,R1 ; dialog.c:496      OR R0,R1
.org 0x1496
    LDI16 RP0,0x0000 ; dialog.c:497      LDI16 RP0,0
.org 0x149A
    BNE +2 ; dialog.c:498      BNE +2
.org 0x149C
    INC16 RP0 ; dialog.c:499      INC16 RP0
.org 0x149E
    OR R0,R1 ; dialog.c:500      OR R0,R1
.org 0x14A0
    LDI16 RP0,0x0000 ; dialog.c:501      LDI16 RP0,0
.org 0x14A4
    BEQ +2 ; dialog.c:502      BEQ +2
.org 0x14A6
    INC16 RP0 ; dialog.c:503      INC16 RP0
.org 0x14A8
    JR +4 ; dialog.c:504      JR L_71
.org 0x14AA
    LDI16 RP0,0x0000 ; dialog.c:506      LDI16 RP0,0
.org 0x14AE
    OR R0,R1 ; dialog.c:508      OR R0,R1
.org 0x14B0
    BEQ +10 ; dialog.c:509      BEQ L_68
.org 0x14B2
    LDI16 RP0,0x002E ; dialog.c:511      LDI16 RP0,0x002E
.org 0x14B6
    LDI R1,0x00 ; dialog.c:512      LDI R1,0
.org 0x14B9
    STXI [RP3+21],R0 ; dialog.c:513      STXI [RP3+21],R0
.org 0x14BC
    LDXI R0,[RP3+21] ; dialog.c:516      LDXI R0,[RP3+21]
.org 0x14BF
    LDI R1,0x00 ; dialog.c:517      LDI R1,0
.org 0x14C2
    OR R0,R1 ; dialog.c:518      OR R0,R1
.org 0x14C4
    BEQ +34 ; dialog.c:519      BEQ L_80
.org 0x14C6
    LDXI R0,[RP3+16] ; dialog.c:521      LDXI R0,[RP3+16]
.org 0x14C9
    LDI R1,0x00 ; dialog.c:522      LDI R1,0
.org 0x14CC
    LDI16 RP1,0x000C ; dialog.c:523      LDI16 RP1,0x000C
.org 0x14D0
    CMP16 RP0,RP1 ; dialog.c:524      CMP16 RP0,RP1
.org 0x14D2
    LDI16 RP0,0x0001 ; dialog.c:525      LDI16 RP0,1
.org 0x14D6
    BLT +4 ; dialog.c:526      BLT +4
.org 0x14D8
    LDI16 RP0,0x0000 ; dialog.c:527      LDI16 RP0,0
.org 0x14DC
    OR R0,R1 ; dialog.c:528      OR R0,R1
.org 0x14DE
    LDI16 RP0,0x0000 ; dialog.c:529      LDI16 RP0,0
.org 0x14E2
    BEQ +2 ; dialog.c:530      BEQ +2
.org 0x14E4
    INC16 RP0 ; dialog.c:531      INC16 RP0
.org 0x14E6
    JR +4 ; dialog.c:532      JR L_81
.org 0x14E8
    LDI16 RP0,0x0000 ; dialog.c:534      LDI16 RP0,0
.org 0x14EC
    OR R0,R1 ; dialog.c:536      OR R0,R1
.org 0x14EE
    BNE +3 ; dialog.c:537      BNE +3
.org 0x14F0
    JMP 0x15CD ; dialog.c:538      JMP L_78
.org 0x14F3
    LDXI R0,[RP3+20] ; dialog.c:539      LDXI R0,[RP3+20]
.org 0x14F6
    LDI R1,0x00 ; dialog.c:540      LDI R1,0
.org 0x14F9
    OR R0,R1 ; dialog.c:541      OR R0,R1
.org 0x14FB
    LDI16 RP0,0x0000 ; dialog.c:542      LDI16 RP0,0
.org 0x14FF
    BNE +2 ; dialog.c:543      BNE +2
.org 0x1501
    INC16 RP0 ; dialog.c:544      INC16 RP0
.org 0x1503
    OR R0,R1 ; dialog.c:545      OR R0,R1
.org 0x1505
    BEQ +64 ; dialog.c:546      BEQ L_84
.org 0x1507
    LDXI R0,[RP3+19] ; dialog.c:548      LDXI R0,[RP3+19]
.org 0x150A
    LDI R1,0x00 ; dialog.c:549      LDI R1,0
.org 0x150D
    LDI16 RP1,0x0008 ; dialog.c:550      LDI16 RP1,0x0008
.org 0x1511
    CMP16 RP0,RP1 ; dialog.c:551      CMP16 RP0,RP1
.org 0x1513
    BLT +34 ; dialog.c:552      BLT L_86
.org 0x1515
    LDXI R0,[RP3+21] ; dialog.c:554      LDXI R0,[RP3+21]
.org 0x1518
    LDI R1,0x00 ; dialog.c:555      LDI R1,0
.org 0x151B
    LDI16 RP1,0x002E ; dialog.c:556      LDI16 RP1,0x002E
.org 0x151F
    CMP16 RP0,RP1 ; dialog.c:557      CMP16 RP0,RP1
.org 0x1521
    LDI16 RP0,0x0001 ; dialog.c:558      LDI16 RP0,1
.org 0x1525
    BEQ +4 ; dialog.c:559      BEQ +4
.org 0x1527
    LDI16 RP0,0x0000 ; dialog.c:560      LDI16 RP0,0
.org 0x152B
    OR R0,R1 ; dialog.c:561      OR R0,R1
.org 0x152D
    LDI16 RP0,0x0000 ; dialog.c:562      LDI16 RP0,0
.org 0x1531
    BEQ +2 ; dialog.c:563      BEQ +2
.org 0x1533
    INC16 RP0 ; dialog.c:564      INC16 RP0
.org 0x1535
    JR +4 ; dialog.c:565      JR L_87
.org 0x1537
    LDI16 RP0,0x0001 ; dialog.c:567      LDI16 RP0,1
.org 0x153B
    OR R0,R1 ; dialog.c:569      OR R0,R1
.org 0x153D
    LDI16 RP0,0x0000 ; dialog.c:570      LDI16 RP0,0
.org 0x1541
    BEQ +2 ; dialog.c:571      BEQ +2
.org 0x1543
    INC16 RP0 ; dialog.c:572      INC16 RP0
.org 0x1545
    JR +4 ; dialog.c:573      JR L_85
.org 0x1547
    LDI16 RP0,0x0000 ; dialog.c:575      LDI16 RP0,0
.org 0x154B
    OR R0,R1 ; dialog.c:577      OR R0,R1
.org 0x154D
    BNE +110 ; dialog.c:578      BNE L_82
.org 0x154F
    LDXI R0,[RP3+20] ; dialog.c:580      LDXI R0,[RP3+20]
.org 0x1552
    LDI R1,0x00 ; dialog.c:581      LDI R1,0
.org 0x1555
    OR R0,R1 ; dialog.c:582      OR R0,R1
.org 0x1557
    BEQ +42 ; dialog.c:583      BEQ L_90
.org 0x1559
    LDXI R0,[RP3+16] ; dialog.c:585      LDXI R0,[RP3+16]
.org 0x155C
    LDI R1,0x00 ; dialog.c:586      LDI R1,0
.org 0x155F
    LDXI R2,[RP3+19] ; dialog.c:587      LDXI R2,[RP3+19]
.org 0x1562
    LDI R3,0x00 ; dialog.c:588      LDI R3,0
.org 0x1565
    SUB16 RP0,RP1 ; dialog.c:589      SUB16 RP0,RP1
.org 0x1567
    LDI16 RP1,0x0004 ; dialog.c:590      LDI16 RP1,0x0004
.org 0x156B
    CMP16 RP0,RP1 ; dialog.c:591      CMP16 RP0,RP1
.org 0x156D
    LDI16 RP0,0x0001 ; dialog.c:592      LDI16 RP0,1
.org 0x1571
    BLT +4 ; dialog.c:593      BLT +4
.org 0x1573
    LDI16 RP0,0x0000 ; dialog.c:594      LDI16 RP0,0
.org 0x1577
    OR R0,R1 ; dialog.c:595      OR R0,R1
.org 0x1579
    LDI16 RP0,0x0000 ; dialog.c:596      LDI16 RP0,0
.org 0x157D
    BEQ +2 ; dialog.c:597      BEQ +2
.org 0x157F
    INC16 RP0 ; dialog.c:598      INC16 RP0
.org 0x1581
    JR +4 ; dialog.c:599      JR L_91
.org 0x1583
    LDI16 RP0,0x0000 ; dialog.c:601      LDI16 RP0,0
.org 0x1587
    OR R0,R1 ; dialog.c:603      OR R0,R1
.org 0x1589
    BEQ +34 ; dialog.c:604      BEQ L_88
.org 0x158B
    LDXI R0,[RP3+21] ; dialog.c:606      LDXI R0,[RP3+21]
.org 0x158E
    LDI R1,0x00 ; dialog.c:607      LDI R1,0
.org 0x1591
    LDI16 RP1,0x002E ; dialog.c:608      LDI16 RP1,0x002E
.org 0x1595
    CMP16 RP0,RP1 ; dialog.c:609      CMP16 RP0,RP1
.org 0x1597
    LDI16 RP0,0x0001 ; dialog.c:610      LDI16 RP0,1
.org 0x159B
    BNE +4 ; dialog.c:611      BNE +4
.org 0x159D
    LDI16 RP0,0x0000 ; dialog.c:612      LDI16 RP0,0
.org 0x15A1
    OR R0,R1 ; dialog.c:613      OR R0,R1
.org 0x15A3
    LDI16 RP0,0x0000 ; dialog.c:614      LDI16 RP0,0
.org 0x15A7
    BEQ +2 ; dialog.c:615      BEQ +2
.org 0x15A9
    INC16 RP0 ; dialog.c:616      INC16 RP0
.org 0x15AB
    JR +4 ; dialog.c:617      JR L_89
.org 0x15AD
    LDI16 RP0,0x0000 ; dialog.c:619      LDI16 RP0,0
.org 0x15B1
    OR R0,R1 ; dialog.c:621      OR R0,R1
.org 0x15B3
    LDI16 RP0,0x0000 ; dialog.c:622      LDI16 RP0,0
.org 0x15B7
    BEQ +2 ; dialog.c:623      BEQ +2
.org 0x15B9
    INC16 RP0 ; dialog.c:624      INC16 RP0
.org 0x15BB
    JR +4 ; dialog.c:625      JR L_83
.org 0x15BD
    LDI16 RP0,0x0001 ; dialog.c:627      LDI16 RP0,1
.org 0x15C1
    OR R0,R1 ; dialog.c:629      OR R0,R1
.org 0x15C3
    LDI16 RP0,0x0000 ; dialog.c:630      LDI16 RP0,0
.org 0x15C7
    BEQ +2 ; dialog.c:631      BEQ +2
.org 0x15C9
    INC16 RP0 ; dialog.c:632      INC16 RP0
.org 0x15CB
    JR +4 ; dialog.c:633      JR L_79
.org 0x15CD
    LDI16 RP0,0x0000 ; dialog.c:635      LDI16 RP0,0
.org 0x15D1
    OR R0,R1 ; dialog.c:637      OR R0,R1
.org 0x15D3
    BEQ +74 ; dialog.c:638      BEQ L_76
.org 0x15D5
    LDI16 RP0,0x0003 ; dialog.c:640      LDI16 RP0,3
.org 0x15D9
    ADD16 RP0,RP3 ; dialog.c:641      ADD16 RP0,RP3
.org 0x15DB
    PUSH16 RP0 ; dialog.c:642      PUSH16 RP0
.org 0x15DD
    LDXI R0,[RP3+16] ; dialog.c:643      LDXI R0,[RP3+16]
.org 0x15E0
    LDI R1,0x00 ; dialog.c:644      LDI R1,0
.org 0x15E3
    MOV16 RP2,RP0 ; dialog.c:645      MOV16 RP2,RP0
.org 0x15E5
    INC16 RP0 ; dialog.c:646      INC16 RP0
.org 0x15E7
    LDI R1,0x00 ; dialog.c:647      LDI R1,0
.org 0x15EA
    STXI [RP3+16],R0 ; dialog.c:648      STXI [RP3+16],R0
.org 0x15ED
    MOV16 RP0,RP2 ; dialog.c:649      MOV16 RP0,RP2
.org 0x15EF
    MOV16 RP1,RP0 ; dialog.c:650      MOV16 RP1,RP0
.org 0x15F1
    POP16 RP0 ; dialog.c:651      POP16 RP0
.org 0x15F3
    ADD16 RP0,RP1 ; dialog.c:652      ADD16 RP0,RP1
.org 0x15F5
    PUSH16 RP0 ; dialog.c:653      PUSH16 RP0
.org 0x15F7
    LDXI R0,[RP3+21] ; dialog.c:654      LDXI R0,[RP3+21]
.org 0x15FA
    LDI R1,0x00 ; dialog.c:655      LDI R1,0
.org 0x15FD
    LDI R1,0x00 ; dialog.c:656      LDI R1,0
.org 0x1600
    POP16 RP1 ; dialog.c:657      POP16 RP1
.org 0x1602
    STX [RP1],R0 ; dialog.c:658      STX [RP1],R0
.org 0x1604
    LDI16 RP0,0x0003 ; dialog.c:659      LDI16 RP0,3
.org 0x1608
    ADD16 RP0,RP3 ; dialog.c:660      ADD16 RP0,RP3
.org 0x160A
    LDXI R2,[RP3+16] ; dialog.c:661      LDXI R2,[RP3+16]
.org 0x160D
    LDI R3,0x00 ; dialog.c:662      LDI R3,0
.org 0x1610
    ADD16 RP0,RP1 ; dialog.c:663      ADD16 RP0,RP1
.org 0x1612
    PUSH16 RP0 ; dialog.c:664      PUSH16 RP0
.org 0x1614
    LDI16 RP0,0x0000 ; dialog.c:665      LDI16 RP0,0x0000
.org 0x1618
    LDI R1,0x00 ; dialog.c:666      LDI R1,0
.org 0x161B
    POP16 RP1 ; dialog.c:667      POP16 RP1
.org 0x161D
    STX [RP1],R0 ; dialog.c:668      STX [RP1],R0
.org 0x161F
    JMP 0x1299 ; dialog.c:674      JMP L_41
.org 0x1622
    LDI16 RP0,0x0000 ; dialog.c:678      LDI16 RP0,0x0000
.org 0x1626
    LDI R1,0x00 ; dialog.c:679      LDI R1,0
.org 0x1629
    STXI [RP3+18],R0 ; dialog.c:680      STXI [RP3+18],R0
.org 0x162C
    LDI16 RP0,0x0000 ; dialog.c:681      LDI16 RP0,0x0000
.org 0x1630
    LDI R1,0x00 ; dialog.c:682      LDI R1,0
.org 0x1633
    STXI [RP3+17],R0 ; dialog.c:683      STXI [RP3+17],R0
.org 0x1636
    LDXI R0,[RP3+17] ; dialog.c:685      LDXI R0,[RP3+17]
.org 0x1639
    LDI R1,0x00 ; dialog.c:686      LDI R1,0
.org 0x163C
    LDXI R2,[RP3+16] ; dialog.c:687      LDXI R2,[RP3+16]
.org 0x163F
    LDI R3,0x00 ; dialog.c:688      LDI R3,0
.org 0x1642
    CMP16 RP0,RP1 ; dialog.c:689      CMP16 RP0,RP1
.org 0x1644
    BGE +113 ; dialog.c:690      BGE L_96
.org 0x1646
    LDI16 RP0,0x0003 ; dialog.c:692      LDI16 RP0,3
.org 0x164A
    ADD16 RP0,RP3 ; dialog.c:693      ADD16 RP0,RP3
.org 0x164C
    LDXI R2,[RP3+17] ; dialog.c:694      LDXI R2,[RP3+17]
.org 0x164F
    LDI R3,0x00 ; dialog.c:695      LDI R3,0
.org 0x1652
    ADD16 RP0,RP1 ; dialog.c:696      ADD16 RP0,RP1
.org 0x1654
    LDX R0,[RP0] ; dialog.c:697      LDX R0,[RP0]
.org 0x1656
    LDI R1,0x00 ; dialog.c:698      LDI R1,0
.org 0x1659
    LDI16 RP1,0x002E ; dialog.c:699      LDI16 RP1,0x002E
.org 0x165D
    CMP16 RP0,RP1 ; dialog.c:700      CMP16 RP0,RP1
.org 0x165F
    BNE +12 ; dialog.c:701      BNE L_98
.org 0x1661
    LDI16 RP0,0x0008 ; dialog.c:703      LDI16 RP0,0x0008
.org 0x1665
    LDI R1,0x00 ; dialog.c:704      LDI R1,0
.org 0x1668
    STXI [RP3+18],R0 ; dialog.c:705      STXI [RP3+18],R0
.org 0x166B
    JR +57 ; dialog.c:706      JR L_95
.org 0x166D
    LDXI16 RP0,[RP3+1] ; dialog.c:709      LDXI16 RP0,[RP3+1]
.org 0x1670
    PUSH16 RP0 ; dialog.c:710      PUSH16 RP0
.org 0x1672
    LDXI R0,[RP3+18] ; dialog.c:711      LDXI R0,[RP3+18]
.org 0x1675
    LDI R1,0x00 ; dialog.c:712      LDI R1,0
.org 0x1678
    MOV16 RP2,RP0 ; dialog.c:713      MOV16 RP2,RP0
.org 0x167A
    INC16 RP0 ; dialog.c:714      INC16 RP0
.org 0x167C
    LDI R1,0x00 ; dialog.c:715      LDI R1,0
.org 0x167F
    STXI [RP3+18],R0 ; dialog.c:716      STXI [RP3+18],R0
.org 0x1682
    MOV16 RP0,RP2 ; dialog.c:717      MOV16 RP0,RP2
.org 0x1684
    MOV16 RP1,RP0 ; dialog.c:718      MOV16 RP1,RP0
.org 0x1686
    POP16 RP0 ; dialog.c:719      POP16 RP0
.org 0x1688
    ADD16 RP0,RP1 ; dialog.c:720      ADD16 RP0,RP1
.org 0x168A
    PUSH16 RP0 ; dialog.c:721      PUSH16 RP0
.org 0x168C
    LDI16 RP0,0x0003 ; dialog.c:722      LDI16 RP0,3
.org 0x1690
    ADD16 RP0,RP3 ; dialog.c:723      ADD16 RP0,RP3
.org 0x1692
    LDXI R2,[RP3+17] ; dialog.c:724      LDXI R2,[RP3+17]
.org 0x1695
    LDI R3,0x00 ; dialog.c:725      LDI R3,0
.org 0x1698
    ADD16 RP0,RP1 ; dialog.c:726      ADD16 RP0,RP1
.org 0x169A
    LDX R0,[RP0] ; dialog.c:727      LDX R0,[RP0]
.org 0x169C
    LDI R1,0x00 ; dialog.c:728      LDI R1,0
.org 0x169F
    LDI R1,0x00 ; dialog.c:729      LDI R1,0
.org 0x16A2
    POP16 RP1 ; dialog.c:730      POP16 RP1
.org 0x16A4
    STX [RP1],R0 ; dialog.c:731      STX [RP1],R0
.org 0x16A6
    LDXI R0,[RP3+17] ; dialog.c:734      LDXI R0,[RP3+17]
.org 0x16A9
    LDI R1,0x00 ; dialog.c:735      LDI R1,0
.org 0x16AC
    INC16 RP0 ; dialog.c:736      INC16 RP0
.org 0x16AE
    LDI R1,0x00 ; dialog.c:737      LDI R1,0
.org 0x16B1
    STXI [RP3+17],R0 ; dialog.c:738      STXI [RP3+17],R0
.org 0x16B4
    JMP 0x1636 ; dialog.c:739      JMP L_94
.org 0x16B7
    LDI16 RP0,0x0001 ; dialog.c:743      LDI16 RP0,0x0001
.org 0x16BB
    LDI R1,0x00 ; dialog.c:744      LDI R1,0
.org 0x16BE
    JR +4 ; dialog.c:745      JR L_14
.org 0x16C0
    LDI16 RP0,0x0000 ; dialog.c:747      LDI16 RP0,0
.org 0x16C4
    LDI16 RP1,0x0018 ; dialog.c:749      LDI16 RP1,24
.org 0x16C8
    ADD16 RP3,RP1 ; dialog.c:750      ADD16 RP3,RP1
.org 0x16CA
    RET ; dialog.c:751      RET
.org 0x16CB
    LDI16 RP1,0x0013 ; dialog.c:755      LDI16 RP1,19
.org 0x16CF
    SUB16 RP3,RP1 ; dialog.c:756      SUB16 RP3,RP1
.org 0x16D1
    LDI16 RP1,0xA000 ; dialog.c:757      LDI16 RP1,0xA000
.org 0x16D5
    CMP16 RP3,RP1 ; dialog.c:758      CMP16 RP3,RP1
.org 0x16D7
    BHS +3 ; dialog.c:759      BHS +3
.org 0x16D9
    JMP 0x1B68 ; dialog.c:760      JMP __frame_fault
.org 0x16DC
    LDS16 RP0,[SP+4] ; dialog.c:761      LDS16 RP0,[SP+4]
.org 0x16DF
    STXI16 [RP3+0],RP0 ; dialog.c:762      STXI16 [RP3+0],RP0
.org 0x16E2
    LDS16 RP0,[SP+2] ; dialog.c:763      LDS16 RP0,[SP+2]
.org 0x16E5
    STXI16 [RP3+2],RP0 ; dialog.c:764      STXI16 [RP3+2],RP0
.org 0x16E8
    LDI16 RP0,0x0003 ; dialog.c:769      LDI16 RP0,0x0003
.org 0x16EC
    PUSH16 RP0 ; dialog.c:770      PUSH16 RP0
.org 0x16EE
    LDI16 RP0,0x000A ; dialog.c:771      LDI16 RP0,0x000A
.org 0x16F2
    PUSH16 RP0 ; dialog.c:772      PUSH16 RP0
.org 0x16F4
    LDI16 RP0,0x0001 ; dialog.c:773      LDI16 RP0,0x0001
.org 0x16F8
    PUSH16 RP0 ; dialog.c:774      PUSH16 RP0
.org 0x16FA
    LDI16 RP0,0x1CEA ; dialog.c:775      LDI16 RP0,str_8
.org 0x16FE
    PUSH16 RP0 ; dialog.c:776      PUSH16 RP0
.org 0x1700
    CALL 0x0F94 ; dialog.c:777      CALL c_61686E385F746578745F7772697465
.org 0x1703
    ADJSP +8 ; dialog.c:778      ADJSP +8
.org 0x1705
    LDI16 RP0,0x0003 ; dialog.c:780      LDI16 RP0,0x0003
.org 0x1709
    PUSH16 RP0 ; dialog.c:781      PUSH16 RP0
.org 0x170B
    LDI16 RP0,0x000B ; dialog.c:782      LDI16 RP0,0x000B
.org 0x170F
    PUSH16 RP0 ; dialog.c:783      PUSH16 RP0
.org 0x1711
    LDI16 RP0,0x0001 ; dialog.c:784      LDI16 RP0,0x0001
.org 0x1715
    PUSH16 RP0 ; dialog.c:785      PUSH16 RP0
.org 0x1717
    LDI16 RP0,0x1D0D ; dialog.c:786      LDI16 RP0,str_9
.org 0x171B
    PUSH16 RP0 ; dialog.c:787      PUSH16 RP0
.org 0x171D
    CALL 0x0F94 ; dialog.c:788      CALL c_61686E385F746578745F7772697465
.org 0x1720
    ADJSP +8 ; dialog.c:789      ADJSP +8
.org 0x1722
    LDI16 RP0,0x0005 ; dialog.c:790      LDI16 RP0,0x0005
.org 0x1726
    PUSH16 RP0 ; dialog.c:791      PUSH16 RP0
.org 0x1728
    LDI16 RP0,0x000B ; dialog.c:792      LDI16 RP0,0x000B
.org 0x172C
    PUSH16 RP0 ; dialog.c:793      PUSH16 RP0
.org 0x172E
    LDI16 RP0,0x0001 ; dialog.c:794      LDI16 RP0,0x0001
.org 0x1732
    PUSH16 RP0 ; dialog.c:795      PUSH16 RP0
.org 0x1734
    LDXI16 RP0,[RP3+0] ; dialog.c:796      LDXI16 RP0,[RP3+0]
.org 0x1737
    PUSH16 RP0 ; dialog.c:797      PUSH16 RP0
.org 0x1739
    CALL 0x0F94 ; dialog.c:798      CALL c_61686E385F746578745F7772697465
.org 0x173C
    ADJSP +8 ; dialog.c:799      ADJSP +8
.org 0x173E
    LDI16 RP0,0x0003 ; dialog.c:801      LDI16 RP0,0x0003
.org 0x1742
    PUSH16 RP0 ; dialog.c:802      PUSH16 RP0
.org 0x1744
    LDI16 RP0,0x000C ; dialog.c:803      LDI16 RP0,0x000C
.org 0x1748
    PUSH16 RP0 ; dialog.c:804      PUSH16 RP0
.org 0x174A
    LDI16 RP0,0x0001 ; dialog.c:805      LDI16 RP0,0x0001
.org 0x174E
    PUSH16 RP0 ; dialog.c:806      PUSH16 RP0
.org 0x1750
    LDI16 RP0,0x1D30 ; dialog.c:807      LDI16 RP0,str_10
.org 0x1754
    PUSH16 RP0 ; dialog.c:808      PUSH16 RP0
.org 0x1756
    CALL 0x0F94 ; dialog.c:809      CALL c_61686E385F746578745F7772697465
.org 0x1759
    ADJSP +8 ; dialog.c:810      ADJSP +8
.org 0x175B
    LDXI16 RP0,[RP3+2] ; dialog.c:811      LDXI16 RP0,[RP3+2]
.org 0x175E
    OR R0,R1 ; dialog.c:812      OR R0,R1
.org 0x1760
    BEQ +49 ; dialog.c:813      BEQ L_106
.org 0x1762
    LDXI16 RP0,[RP3+2] ; dialog.c:815      LDXI16 RP0,[RP3+2]
.org 0x1765
    PUSH16 RP0 ; dialog.c:816      PUSH16 RP0
.org 0x1767
    LDI16 RP0,0x0004 ; dialog.c:817      LDI16 RP0,4
.org 0x176B
    ADD16 RP0,RP3 ; dialog.c:818      ADD16 RP0,RP3
.org 0x176D
    PUSH16 RP0 ; dialog.c:819      PUSH16 RP0
.org 0x176F
    CALL 0x5FF1 ; dialog.c:820      CALL c_646973706C61795F6E616D65
.org 0x1772
    ADJSP +4 ; dialog.c:821      ADJSP +4
.org 0x1774
    LDI16 RP0,0x0005 ; dialog.c:822      LDI16 RP0,0x0005
.org 0x1778
    PUSH16 RP0 ; dialog.c:823      PUSH16 RP0
.org 0x177A
    LDI16 RP0,0x000C ; dialog.c:824      LDI16 RP0,0x000C
.org 0x177E
    PUSH16 RP0 ; dialog.c:825      PUSH16 RP0
.org 0x1780
    LDI16 RP0,0x0001 ; dialog.c:826      LDI16 RP0,0x0001
.org 0x1784
    PUSH16 RP0 ; dialog.c:827      PUSH16 RP0
.org 0x1786
    LDI16 RP0,0x0004 ; dialog.c:828      LDI16 RP0,4
.org 0x178A
    ADD16 RP0,RP3 ; dialog.c:829      ADD16 RP0,RP3
.org 0x178C
    PUSH16 RP0 ; dialog.c:830      PUSH16 RP0
.org 0x178E
    CALL 0x0F94 ; dialog.c:831      CALL c_61686E385F746578745F7772697465
.org 0x1791
    ADJSP +8 ; dialog.c:832      ADJSP +8
.org 0x1793
    LDI16 RP0,0x0003 ; dialog.c:836      LDI16 RP0,0x0003
.org 0x1797
    PUSH16 RP0 ; dialog.c:837      PUSH16 RP0
.org 0x1799
    LDI16 RP0,0x000D ; dialog.c:838      LDI16 RP0,0x000D
.org 0x179D
    PUSH16 RP0 ; dialog.c:839      PUSH16 RP0
.org 0x179F
    LDI16 RP0,0x0001 ; dialog.c:840      LDI16 RP0,0x0001
.org 0x17A3
    PUSH16 RP0 ; dialog.c:841      PUSH16 RP0
.org 0x17A5
    LDI16 RP0,0x1D53 ; dialog.c:842      LDI16 RP0,str_11
.org 0x17A9
    PUSH16 RP0 ; dialog.c:843      PUSH16 RP0
.org 0x17AB
    CALL 0x0F94 ; dialog.c:844      CALL c_61686E385F746578745F7772697465
.org 0x17AE
    ADJSP +8 ; dialog.c:845      ADJSP +8
.org 0x17B0
    CALL 0x64DB ; dialog.c:848      CALL c_6B65795F77616974
.org 0x17B3
    STXI16 [RP3+17],RP0 ; dialog.c:849      STXI16 [RP3+17],RP0
.org 0x17B6
    LDXI16 RP0,[RP3+17] ; dialog.c:852      LDXI16 RP0,[RP3+17]
.org 0x17B9
    LDI16 RP1,0x0035 ; dialog.c:853      LDI16 RP1,0x0035
.org 0x17BD
    CMP16 RP0,RP1 ; dialog.c:854      CMP16 RP0,RP1
.org 0x17BF
    BEQ +31 ; dialog.c:855      BEQ L_116
.org 0x17C1
    LDXI16 RP0,[RP3+17] ; dialog.c:857      LDXI16 RP0,[RP3+17]
.org 0x17C4
    LDI16 RP1,0x0031 ; dialog.c:858      LDI16 RP1,0x0031
.org 0x17C8
    CMP16 RP0,RP1 ; dialog.c:859      CMP16 RP0,RP1
.org 0x17CA
    LDI16 RP0,0x0001 ; dialog.c:860      LDI16 RP0,1
.org 0x17CE
    BNE +4 ; dialog.c:861      BNE +4
.org 0x17D0
    LDI16 RP0,0x0000 ; dialog.c:862      LDI16 RP0,0
.org 0x17D4
    OR R0,R1 ; dialog.c:863      OR R0,R1
.org 0x17D6
    LDI16 RP0,0x0000 ; dialog.c:864      LDI16 RP0,0
.org 0x17DA
    BEQ +2 ; dialog.c:865      BEQ +2
.org 0x17DC
    INC16 RP0 ; dialog.c:866      INC16 RP0
.org 0x17DE
    JR +4 ; dialog.c:867      JR L_117
.org 0x17E0
    LDI16 RP0,0x0000 ; dialog.c:869      LDI16 RP0,0
.org 0x17E4
    OR R0,R1 ; dialog.c:871      OR R0,R1
.org 0x17E6
    BEQ +31 ; dialog.c:872      BEQ L_114
.org 0x17E8
    LDXI16 RP0,[RP3+17] ; dialog.c:874      LDXI16 RP0,[RP3+17]
.org 0x17EB
    LDI16 RP1,0x0076 ; dialog.c:875      LDI16 RP1,0x0076
.org 0x17EF
    CMP16 RP0,RP1 ; dialog.c:876      CMP16 RP0,RP1
.org 0x17F1
    LDI16 RP0,0x0001 ; dialog.c:877      LDI16 RP0,1
.org 0x17F5
    BNE +4 ; dialog.c:878      BNE +4
.org 0x17F7
    LDI16 RP0,0x0000 ; dialog.c:879      LDI16 RP0,0
.org 0x17FB
    OR R0,R1 ; dialog.c:880      OR R0,R1
.org 0x17FD
    LDI16 RP0,0x0000 ; dialog.c:881      LDI16 RP0,0
.org 0x1801
    BEQ +2 ; dialog.c:882      BEQ +2
.org 0x1803
    INC16 RP0 ; dialog.c:883      INC16 RP0
.org 0x1805
    JR +4 ; dialog.c:884      JR L_115
.org 0x1807
    LDI16 RP0,0x0000 ; dialog.c:886      LDI16 RP0,0
.org 0x180B
    OR R0,R1 ; dialog.c:888      OR R0,R1
.org 0x180D
    BNE -95 ; dialog.c:889      BNE L_110
.org 0x180F
    LDXI16 RP0,[RP3+17] ; dialog.c:894      LDXI16 RP0,[RP3+17]
.org 0x1812
    LDI16 RP1,0x0035 ; dialog.c:895      LDI16 RP1,0x0035
.org 0x1816
    CMP16 RP0,RP1 ; dialog.c:896      CMP16 RP0,RP1
.org 0x1818
    LDI16 RP0,0x0001 ; dialog.c:897      LDI16 RP0,1
.org 0x181C
    BEQ +4 ; dialog.c:898      BEQ +4
.org 0x181E
    LDI16 RP0,0x0000 ; dialog.c:899      LDI16 RP0,0
.org 0x1822
    LDI R1,0x00 ; dialog.c:900      LDI R1,0
.org 0x1825
    JR +4 ; dialog.c:901      JR L_101
.org 0x1827
    LDI16 RP0,0x0000 ; dialog.c:903      LDI16 RP0,0
.org 0x182B
    LDI16 RP1,0x0013 ; dialog.c:905      LDI16 RP1,19
.org 0x182F
    ADD16 RP3,RP1 ; dialog.c:906      ADD16 RP3,RP1
.org 0x1831
    RET ; dialog.c:907      RET
.org 0x1832
    LDI16 RP1,0x000E ; dialog.c:911      LDI16 RP1,14
.org 0x1836
    SUB16 RP3,RP1 ; dialog.c:912      SUB16 RP3,RP1
.org 0x1838
    LDI16 RP1,0xA000 ; dialog.c:913      LDI16 RP1,0xA000
.org 0x183C
    CMP16 RP3,RP1 ; dialog.c:914      CMP16 RP3,RP1
.org 0x183E
    BHS +3 ; dialog.c:915      BHS +3
.org 0x1840
    JMP 0x1B68 ; dialog.c:916      JMP __frame_fault
.org 0x1843
    LDS16 RP0,[SP+6] ; dialog.c:917      LDS16 RP0,[SP+6]
.org 0x1846
    STXI16 [RP3+0],RP0 ; dialog.c:918      STXI16 [RP3+0],RP0
.org 0x1849
    LDS16 RP0,[SP+4] ; dialog.c:919      LDS16 RP0,[SP+4]
.org 0x184C
    STXI [RP3+2],R0 ; dialog.c:920      STXI [RP3+2],R0
.org 0x184F
    LDS16 RP0,[SP+2] ; dialog.c:921      LDS16 RP0,[SP+2]
.org 0x1852
    STXI16 [RP3+3],RP0 ; dialog.c:922      STXI16 [RP3+3],RP0
.org 0x1855
    LDI16 RP0,0x0000 ; dialog.c:925      LDI16 RP0,0x0000
.org 0x1859
    LDI R1,0x00 ; dialog.c:926      LDI R1,0
.org 0x185C
    STXI [RP3+5],R0 ; dialog.c:927      STXI [RP3+5],R0
.org 0x185F
    LDXI16 RP0,[RP3+0] ; dialog.c:931      LDXI16 RP0,[RP3+0]
.org 0x1862
    PUSH16 RP0 ; dialog.c:932      PUSH16 RP0
.org 0x1864
    LDI16 RP0,0x0000 ; dialog.c:933      LDI16 RP0,0x0000
.org 0x1868
    LDI R1,0x00 ; dialog.c:934      LDI R1,0
.org 0x186B
    POP16 RP1 ; dialog.c:935      POP16 RP1
.org 0x186D
    STX [RP1],R0 ; dialog.c:936      STX [RP1],R0
.org 0x186F
    LDI16 RP0,0x0000 ; dialog.c:938      LDI16 RP0,0x0000
.org 0x1873
    PUSH16 RP0 ; dialog.c:939      PUSH16 RP0
.org 0x1875
    LDI16 RP0,0x001B ; dialog.c:940      LDI16 RP0,0x001B
.org 0x1879
    PUSH16 RP0 ; dialog.c:941      PUSH16 RP0
.org 0x187B
    LDI16 RP0,0x0001 ; dialog.c:942      LDI16 RP0,0x0001
.org 0x187F
    PUSH16 RP0 ; dialog.c:943      PUSH16 RP0
.org 0x1881
    LDI16 RP0,0x1D76 ; dialog.c:944      LDI16 RP0,str_12
.org 0x1885
    PUSH16 RP0 ; dialog.c:945      PUSH16 RP0
.org 0x1887
    CALL 0x0F94 ; dialog.c:946      CALL c_61686E385F746578745F7772697465
.org 0x188A
    ADJSP +8 ; dialog.c:947      ADJSP +8
.org 0x188C
    LDI16 RP0,0x0000 ; dialog.c:948      LDI16 RP0,0x0000
.org 0x1890
    PUSH16 RP0 ; dialog.c:949      PUSH16 RP0
.org 0x1892
    LDI16 RP0,0x001B ; dialog.c:950      LDI16 RP0,0x001B
.org 0x1896
    PUSH16 RP0 ; dialog.c:951      PUSH16 RP0
.org 0x1898
    LDI16 RP0,0x0001 ; dialog.c:952      LDI16 RP0,0x0001
.org 0x189C
    PUSH16 RP0 ; dialog.c:953      PUSH16 RP0
.org 0x189E
    LDXI16 RP0,[RP3+3] ; dialog.c:954      LDXI16 RP0,[RP3+3]
.org 0x18A1
    PUSH16 RP0 ; dialog.c:955      PUSH16 RP0
.org 0x18A3
    CALL 0x0F94 ; dialog.c:956      CALL c_61686E385F746578745F7772697465
.org 0x18A6
    ADJSP +8 ; dialog.c:957      ADJSP +8
.org 0x18A8
    LDI16 RP0,0x0001 ; dialog.c:960      LDI16 RP0,0x0001
.org 0x18AC
    OR R0,R1 ; dialog.c:961      OR R0,R1
.org 0x18AE
    BNE +3 ; dialog.c:962      BNE +3
.org 0x18B0
    JMP 0x19F9 ; dialog.c:963      JMP L_127
.org 0x18B3
    LDI16 RP0,0x0000 ; dialog.c:965      LDI16 RP0,0x0000
.org 0x18B7
    PUSH16 RP0 ; dialog.c:966      PUSH16 RP0
.org 0x18B9
    LDI16 RP0,0x001C ; dialog.c:967      LDI16 RP0,0x001C
.org 0x18BD
    PUSH16 RP0 ; dialog.c:968      PUSH16 RP0
.org 0x18BF
    LDI16 RP0,0x0000 ; dialog.c:969      LDI16 RP0,0x0000
.org 0x18C3
    PUSH16 RP0 ; dialog.c:970      PUSH16 RP0
.org 0x18C5
    LDI16 RP0,0x1D9F ; dialog.c:971      LDI16 RP0,str_13
.org 0x18C9
    PUSH16 RP0 ; dialog.c:972      PUSH16 RP0
.org 0x18CB
    CALL 0x0F94 ; dialog.c:973      CALL c_61686E385F746578745F7772697465
.org 0x18CE
    ADJSP +8 ; dialog.c:974      ADJSP +8
.org 0x18D0
    LDI16 RP0,0x0000 ; dialog.c:975      LDI16 RP0,0x0000
.org 0x18D4
    PUSH16 RP0 ; dialog.c:976      PUSH16 RP0
.org 0x18D6
    LDI16 RP0,0x001C ; dialog.c:977      LDI16 RP0,0x001C
.org 0x18DA
    PUSH16 RP0 ; dialog.c:978      PUSH16 RP0
.org 0x18DC
    LDI16 RP0,0x0000 ; dialog.c:979      LDI16 RP0,0x0000
.org 0x18E0
    PUSH16 RP0 ; dialog.c:980      PUSH16 RP0
.org 0x18E2
    LDXI16 RP0,[RP3+0] ; dialog.c:981      LDXI16 RP0,[RP3+0]
.org 0x18E5
    PUSH16 RP0 ; dialog.c:982      PUSH16 RP0
.org 0x18E7
    CALL 0x0F94 ; dialog.c:983      CALL c_61686E385F746578745F7772697465
.org 0x18EA
    ADJSP +8 ; dialog.c:984      ADJSP +8
.org 0x18EC
    CALL 0x64DB ; dialog.c:986      CALL c_6B65795F77616974
.org 0x18EF
    STXI16 [RP3+7],RP0 ; dialog.c:987      STXI16 [RP3+7],RP0
.org 0x18F2
    LDXI16 RP0,[RP3+7] ; dialog.c:988      LDXI16 RP0,[RP3+7]
.org 0x18F5
    LDI16 RP1,0x0076 ; dialog.c:989      LDI16 RP1,0x0076
.org 0x18F9
    CMP16 RP0,RP1 ; dialog.c:990      CMP16 RP0,RP1
.org 0x18FB
    BNE +10 ; dialog.c:991      BNE L_129
.org 0x18FD
    LDI16 RP0,0x0000 ; dialog.c:993      LDI16 RP0,0x0000
.org 0x1901
    LDI R1,0x00 ; dialog.c:994      LDI R1,0
.org 0x1904
    JMP 0x19FD ; dialog.c:995      JMP L_118
.org 0x1907
    LDXI16 RP0,[RP3+7] ; dialog.c:997      LDXI16 RP0,[RP3+7]
.org 0x190A
    LDI16 RP1,0x005A ; dialog.c:998      LDI16 RP1,0x005A
.org 0x190E
    CMP16 RP0,RP1 ; dialog.c:999      CMP16 RP0,RP1
.org 0x1910
    BNE +28 ; dialog.c:1000      BNE L_131
.org 0x1912
    LDXI R0,[RP3+5] ; dialog.c:1002      LDXI R0,[RP3+5]
.org 0x1915
    LDI R1,0x00 ; dialog.c:1003      LDI R1,0
.org 0x1918
    LDI16 RP1,0x0000 ; dialog.c:1004      LDI16 RP1,0x0000
.org 0x191C
    CMP16 RP0,RP1 ; dialog.c:1005      CMP16 RP0,RP1
.org 0x191E
    LDI16 RP0,0x0001 ; dialog.c:1006      LDI16 RP0,1
.org 0x1922
    BNE +4 ; dialog.c:1007      BNE +4
.org 0x1924
    LDI16 RP0,0x0000 ; dialog.c:1008      LDI16 RP0,0
.org 0x1928
    LDI R1,0x00 ; dialog.c:1009      LDI R1,0
.org 0x192B
    JMP 0x19FD ; dialog.c:1010      JMP L_118
.org 0x192E
    LDXI16 RP0,[RP3+7] ; dialog.c:1013      LDXI16 RP0,[RP3+7]
.org 0x1931
    LDI16 RP1,0x0066 ; dialog.c:1014      LDI16 RP1,0x0066
.org 0x1935
    CMP16 RP0,RP1 ; dialog.c:1015      CMP16 RP0,RP1
.org 0x1937
    BNE +51 ; dialog.c:1016      BNE L_133
.org 0x1939
    LDXI R0,[RP3+5] ; dialog.c:1018      LDXI R0,[RP3+5]
.org 0x193C
    LDI R1,0x00 ; dialog.c:1019      LDI R1,0
.org 0x193F
    OR R0,R1 ; dialog.c:1020      OR R0,R1
.org 0x1941
    BEQ +38 ; dialog.c:1021      BEQ L_136
.org 0x1943
    LDXI16 RP0,[RP3+0] ; dialog.c:1023      LDXI16 RP0,[RP3+0]
.org 0x1946
    PUSH16 RP0 ; dialog.c:1024      PUSH16 RP0
.org 0x1948
    LDXI R0,[RP3+5] ; dialog.c:1025      LDXI R0,[RP3+5]
.org 0x194B
    LDI R1,0x00 ; dialog.c:1026      LDI R1,0
.org 0x194E
    DEC16 RP0 ; dialog.c:1027      DEC16 RP0
.org 0x1950
    LDI R1,0x00 ; dialog.c:1028      LDI R1,0
.org 0x1953
    STXI [RP3+5],R0 ; dialog.c:1029      STXI [RP3+5],R0
.org 0x1956
    MOV16 RP1,RP0 ; dialog.c:1030      MOV16 RP1,RP0
.org 0x1958
    POP16 RP0 ; dialog.c:1031      POP16 RP0
.org 0x195A
    ADD16 RP0,RP1 ; dialog.c:1032      ADD16 RP0,RP1
.org 0x195C
    PUSH16 RP0 ; dialog.c:1033      PUSH16 RP0
.org 0x195E
    LDI16 RP0,0x0000 ; dialog.c:1034      LDI16 RP0,0x0000
.org 0x1962
    LDI R1,0x00 ; dialog.c:1035      LDI R1,0
.org 0x1965
    POP16 RP1 ; dialog.c:1036      POP16 RP1
.org 0x1967
    STX [RP1],R0 ; dialog.c:1037      STX [RP1],R0
.org 0x1969
    JMP 0x19F6 ; dialog.c:1040      JMP L_134
.org 0x196C
    LDXI16 RP0,[RP3+7] ; dialog.c:1042      LDXI16 RP0,[RP3+7]
.org 0x196F
    PUSH16 RP0 ; dialog.c:1043      PUSH16 RP0
.org 0x1971
    CALL 0x109C ; dialog.c:1044      CALL c_6B65795F63686172
.org 0x1974
    ADJSP +2 ; dialog.c:1045      ADJSP +2
.org 0x1976
    LDI R1,0x00 ; dialog.c:1046      LDI R1,0
.org 0x1979
    STXI [RP3+6],R0 ; dialog.c:1047      STXI [RP3+6],R0
.org 0x197C
    LDXI R0,[RP3+6] ; dialog.c:1048      LDXI R0,[RP3+6]
.org 0x197F
    LDI R1,0x00 ; dialog.c:1049      LDI R1,0
.org 0x1982
    OR R0,R1 ; dialog.c:1050      OR R0,R1
.org 0x1984
    BEQ +36 ; dialog.c:1051      BEQ L_141
.org 0x1986
    LDXI R0,[RP3+5] ; dialog.c:1053      LDXI R0,[RP3+5]
.org 0x1989
    LDI R1,0x00 ; dialog.c:1054      LDI R1,0
.org 0x198C
    LDXI R2,[RP3+2] ; dialog.c:1055      LDXI R2,[RP3+2]
.org 0x198F
    LDI R3,0x00 ; dialog.c:1056      LDI R3,0
.org 0x1992
    CMP16 RP0,RP1 ; dialog.c:1057      CMP16 RP0,RP1
.org 0x1994
    LDI16 RP0,0x0001 ; dialog.c:1058      LDI16 RP0,1
.org 0x1998
    BLT +4 ; dialog.c:1059      BLT +4
.org 0x199A
    LDI16 RP0,0x0000 ; dialog.c:1060      LDI16 RP0,0
.org 0x199E
    OR R0,R1 ; dialog.c:1061      OR R0,R1
.org 0x19A0
    LDI16 RP0,0x0000 ; dialog.c:1062      LDI16 RP0,0
.org 0x19A4
    BEQ +2 ; dialog.c:1063      BEQ +2
.org 0x19A6
    INC16 RP0 ; dialog.c:1064      INC16 RP0
.org 0x19A8
    JR +4 ; dialog.c:1065      JR L_142
.org 0x19AA
    LDI16 RP0,0x0000 ; dialog.c:1067      LDI16 RP0,0
.org 0x19AE
    OR R0,R1 ; dialog.c:1069      OR R0,R1
.org 0x19B0
    BEQ +68 ; dialog.c:1070      BEQ L_139
.org 0x19B2
    LDXI16 RP0,[RP3+0] ; dialog.c:1072      LDXI16 RP0,[RP3+0]
.org 0x19B5
    PUSH16 RP0 ; dialog.c:1073      PUSH16 RP0
.org 0x19B7
    LDXI R0,[RP3+5] ; dialog.c:1074      LDXI R0,[RP3+5]
.org 0x19BA
    LDI R1,0x00 ; dialog.c:1075      LDI R1,0
.org 0x19BD
    MOV16 RP2,RP0 ; dialog.c:1076      MOV16 RP2,RP0
.org 0x19BF
    INC16 RP0 ; dialog.c:1077      INC16 RP0
.org 0x19C1
    LDI R1,0x00 ; dialog.c:1078      LDI R1,0
.org 0x19C4
    STXI [RP3+5],R0 ; dialog.c:1079      STXI [RP3+5],R0
.org 0x19C7
    MOV16 RP0,RP2 ; dialog.c:1080      MOV16 RP0,RP2
.org 0x19C9
    MOV16 RP1,RP0 ; dialog.c:1081      MOV16 RP1,RP0
.org 0x19CB
    POP16 RP0 ; dialog.c:1082      POP16 RP0
.org 0x19CD
    ADD16 RP0,RP1 ; dialog.c:1083      ADD16 RP0,RP1
.org 0x19CF
    PUSH16 RP0 ; dialog.c:1084      PUSH16 RP0
.org 0x19D1
    LDXI R0,[RP3+6] ; dialog.c:1085      LDXI R0,[RP3+6]
.org 0x19D4
    LDI R1,0x00 ; dialog.c:1086      LDI R1,0
.org 0x19D7
    LDI R1,0x00 ; dialog.c:1087      LDI R1,0
.org 0x19DA
    POP16 RP1 ; dialog.c:1088      POP16 RP1
.org 0x19DC
    STX [RP1],R0 ; dialog.c:1089      STX [RP1],R0
.org 0x19DE
    LDXI16 RP0,[RP3+0] ; dialog.c:1090      LDXI16 RP0,[RP3+0]
.org 0x19E1
    LDXI R2,[RP3+5] ; dialog.c:1091      LDXI R2,[RP3+5]
.org 0x19E4
    LDI R3,0x00 ; dialog.c:1092      LDI R3,0
.org 0x19E7
    ADD16 RP0,RP1 ; dialog.c:1093      ADD16 RP0,RP1
.org 0x19E9
    PUSH16 RP0 ; dialog.c:1094      PUSH16 RP0
.org 0x19EB
    LDI16 RP0,0x0000 ; dialog.c:1095      LDI16 RP0,0x0000
.org 0x19EF
    LDI R1,0x00 ; dialog.c:1096      LDI R1,0
.org 0x19F2
    POP16 RP1 ; dialog.c:1097      POP16 RP1
.org 0x19F4
    STX [RP1],R0 ; dialog.c:1098      STX [RP1],R0
.org 0x19F6
    JMP 0x18A8 ; dialog.c:1106      JMP L_125
.org 0x19F9
    LDI16 RP0,0x0000 ; dialog.c:1110      LDI16 RP0,0
.org 0x19FD
    LDI16 RP1,0x000E ; dialog.c:1112      LDI16 RP1,14
.org 0x1A01
    ADD16 RP3,RP1 ; dialog.c:1113      ADD16 RP3,RP1
.org 0x1A03
    RET ; dialog.c:1114      RET
.org 0x1A04
    LDI16 RP1,0x0008 ; dialog.c:1118      LDI16 RP1,8
.org 0x1A08
    SUB16 RP3,RP1 ; dialog.c:1119      SUB16 RP3,RP1
.org 0x1A0A
    LDI16 RP1,0xA000 ; dialog.c:1120      LDI16 RP1,0xA000
.org 0x1A0E
    CMP16 RP3,RP1 ; dialog.c:1121      CMP16 RP3,RP1
.org 0x1A10
    BHS +3 ; dialog.c:1122      BHS +3
.org 0x1A12
    JMP 0x1B68 ; dialog.c:1123      JMP __frame_fault
.org 0x1A15
    LDS16 RP0,[SP+2] ; dialog.c:1124      LDS16 RP0,[SP+2]
.org 0x1A18
    STXI16 [RP3+0],RP0 ; dialog.c:1125      STXI16 [RP3+0],RP0
.org 0x1A1B
    LDXI16 RP0,[RP3+0] ; dialog.c:1128      LDXI16 RP0,[RP3+0]
.org 0x1A1E
    PUSH16 RP0 ; dialog.c:1129      PUSH16 RP0
.org 0x1A20
    CALL 0x109C ; dialog.c:1130      CALL c_6B65795F63686172
.org 0x1A23
    ADJSP +2 ; dialog.c:1131      ADJSP +2
.org 0x1A25
    LDI R1,0x00 ; dialog.c:1132      LDI R1,0
.org 0x1A28
    STXI [RP3+2],R0 ; dialog.c:1133      STXI [RP3+2],R0
.org 0x1A2B
    LDXI R0,[RP3+2] ; dialog.c:1135      LDXI R0,[RP3+2]
.org 0x1A2E
    LDI R1,0x00 ; dialog.c:1136      LDI R1,0
.org 0x1A31
    LDI16 RP1,0x0061 ; dialog.c:1137      LDI16 RP1,0x0061
.org 0x1A35
    CMP16 RP0,RP1 ; dialog.c:1138      CMP16 RP0,RP1
.org 0x1A37
    BLT +34 ; dialog.c:1139      BLT L_150
.org 0x1A39
    LDXI R0,[RP3+2] ; dialog.c:1141      LDXI R0,[RP3+2]
.org 0x1A3C
    LDI R1,0x00 ; dialog.c:1142      LDI R1,0
.org 0x1A3F
    LDI16 RP1,0x007A ; dialog.c:1143      LDI16 RP1,0x007A
.org 0x1A43
    CMP16 RP0,RP1 ; dialog.c:1144      CMP16 RP0,RP1
.org 0x1A45
    LDI16 RP0,0x0001 ; dialog.c:1145      LDI16 RP0,1
.org 0x1A49
    BLE +4 ; dialog.c:1146      BLE +4
.org 0x1A4B
    LDI16 RP0,0x0000 ; dialog.c:1147      LDI16 RP0,0
.org 0x1A4F
    OR R0,R1 ; dialog.c:1148      OR R0,R1
.org 0x1A51
    LDI16 RP0,0x0000 ; dialog.c:1149      LDI16 RP0,0
.org 0x1A55
    BEQ +2 ; dialog.c:1150      BEQ +2
.org 0x1A57
    INC16 RP0 ; dialog.c:1151      INC16 RP0
.org 0x1A59
    JR +4 ; dialog.c:1152      JR L_151
.org 0x1A5B
    LDI16 RP0,0x0000 ; dialog.c:1154      LDI16 RP0,0
.org 0x1A5F
    OR R0,R1 ; dialog.c:1156      OR R0,R1
.org 0x1A61
    BEQ +18 ; dialog.c:1157      BEQ L_148
.org 0x1A63
    LDXI R0,[RP3+2] ; dialog.c:1159      LDXI R0,[RP3+2]
.org 0x1A66
    LDI R1,0x00 ; dialog.c:1160      LDI R1,0
.org 0x1A69
    LDI16 RP1,0x0020 ; dialog.c:1161      LDI16 RP1,0x0020
.org 0x1A6D
    SUB16 RP0,RP1 ; dialog.c:1162      SUB16 RP0,RP1
.org 0x1A6F
    LDI R1,0x00 ; dialog.c:1163      LDI R1,0
.org 0x1A72
    STXI [RP3+2],R0 ; dialog.c:1164      STXI [RP3+2],R0
.org 0x1A75
    LDXI R0,[RP3+2] ; dialog.c:1167      LDXI R0,[RP3+2]
.org 0x1A78
    LDI R1,0x00 ; dialog.c:1168      LDI R1,0
.org 0x1A7B
    LDI16 RP1,0x0041 ; dialog.c:1169      LDI16 RP1,0x0041
.org 0x1A7F
    CMP16 RP0,RP1 ; dialog.c:1170      CMP16 RP0,RP1
.org 0x1A81
    BLT +34 ; dialog.c:1171      BLT L_160
.org 0x1A83
    LDXI R0,[RP3+2] ; dialog.c:1173      LDXI R0,[RP3+2]
.org 0x1A86
    LDI R1,0x00 ; dialog.c:1174      LDI R1,0
.org 0x1A89
    LDI16 RP1,0x005A ; dialog.c:1175      LDI16 RP1,0x005A
.org 0x1A8D
    CMP16 RP0,RP1 ; dialog.c:1176      CMP16 RP0,RP1
.org 0x1A8F
    LDI16 RP0,0x0001 ; dialog.c:1177      LDI16 RP0,1
.org 0x1A93
    BLE +4 ; dialog.c:1178      BLE +4
.org 0x1A95
    LDI16 RP0,0x0000 ; dialog.c:1179      LDI16 RP0,0
.org 0x1A99
    OR R0,R1 ; dialog.c:1180      OR R0,R1
.org 0x1A9B
    LDI16 RP0,0x0000 ; dialog.c:1181      LDI16 RP0,0
.org 0x1A9F
    BEQ +2 ; dialog.c:1182      BEQ +2
.org 0x1AA1
    INC16 RP0 ; dialog.c:1183      INC16 RP0
.org 0x1AA3
    JR +4 ; dialog.c:1184      JR L_161
.org 0x1AA5
    LDI16 RP0,0x0000 ; dialog.c:1186      LDI16 RP0,0
.org 0x1AA9
    OR R0,R1 ; dialog.c:1188      OR R0,R1
.org 0x1AAB
    BNE +64 ; dialog.c:1189      BNE L_158
.org 0x1AAD
    LDXI R0,[RP3+2] ; dialog.c:1191      LDXI R0,[RP3+2]
.org 0x1AB0
    LDI R1,0x00 ; dialog.c:1192      LDI R1,0
.org 0x1AB3
    LDI16 RP1,0x0030 ; dialog.c:1193      LDI16 RP1,0x0030
.org 0x1AB7
    CMP16 RP0,RP1 ; dialog.c:1194      CMP16 RP0,RP1
.org 0x1AB9
    BLT +34 ; dialog.c:1195      BLT L_162
.org 0x1ABB
    LDXI R0,[RP3+2] ; dialog.c:1197      LDXI R0,[RP3+2]
.org 0x1ABE
    LDI R1,0x00 ; dialog.c:1198      LDI R1,0
.org 0x1AC1
    LDI16 RP1,0x0039 ; dialog.c:1199      LDI16 RP1,0x0039
.org 0x1AC5
    CMP16 RP0,RP1 ; dialog.c:1200      CMP16 RP0,RP1
.org 0x1AC7
    LDI16 RP0,0x0001 ; dialog.c:1201      LDI16 RP0,1
.org 0x1ACB
    BLE +4 ; dialog.c:1202      BLE +4
.org 0x1ACD
    LDI16 RP0,0x0000 ; dialog.c:1203      LDI16 RP0,0
.org 0x1AD1
    OR R0,R1 ; dialog.c:1204      OR R0,R1
.org 0x1AD3
    LDI16 RP0,0x0000 ; dialog.c:1205      LDI16 RP0,0
.org 0x1AD7
    BEQ +2 ; dialog.c:1206      BEQ +2
.org 0x1AD9
    INC16 RP0 ; dialog.c:1207      INC16 RP0
.org 0x1ADB
    JR +4 ; dialog.c:1208      JR L_163
.org 0x1ADD
    LDI16 RP0,0x0000 ; dialog.c:1210      LDI16 RP0,0
.org 0x1AE1
    OR R0,R1 ; dialog.c:1212      OR R0,R1
.org 0x1AE3
    LDI16 RP0,0x0000 ; dialog.c:1213      LDI16 RP0,0
.org 0x1AE7
    BEQ +2 ; dialog.c:1214      BEQ +2
.org 0x1AE9
    INC16 RP0 ; dialog.c:1215      INC16 RP0
.org 0x1AEB
    JR +4 ; dialog.c:1216      JR L_159
.org 0x1AED
    LDI16 RP0,0x0001 ; dialog.c:1218      LDI16 RP0,1
.org 0x1AF1
    OR R0,R1 ; dialog.c:1220      OR R0,R1
.org 0x1AF3
    BNE +34 ; dialog.c:1221      BNE L_156
.org 0x1AF5
    LDXI R0,[RP3+2] ; dialog.c:1223      LDXI R0,[RP3+2]
.org 0x1AF8
    LDI R1,0x00 ; dialog.c:1224      LDI R1,0
.org 0x1AFB
    LDI16 RP1,0x002D ; dialog.c:1225      LDI16 RP1,0x002D
.org 0x1AFF
    CMP16 RP0,RP1 ; dialog.c:1226      CMP16 RP0,RP1
.org 0x1B01
    LDI16 RP0,0x0001 ; dialog.c:1227      LDI16 RP0,1
.org 0x1B05
    BEQ +4 ; dialog.c:1228      BEQ +4
.org 0x1B07
    LDI16 RP0,0x0000 ; dialog.c:1229      LDI16 RP0,0
.org 0x1B0B
    OR R0,R1 ; dialog.c:1230      OR R0,R1
.org 0x1B0D
    LDI16 RP0,0x0000 ; dialog.c:1231      LDI16 RP0,0
.org 0x1B11
    BEQ +2 ; dialog.c:1232      BEQ +2
.org 0x1B13
    INC16 RP0 ; dialog.c:1233      INC16 RP0
.org 0x1B15
    JR +4 ; dialog.c:1234      JR L_157
.org 0x1B17
    LDI16 RP0,0x0001 ; dialog.c:1236      LDI16 RP0,1
.org 0x1B1B
    OR R0,R1 ; dialog.c:1238      OR R0,R1
.org 0x1B1D
    BNE +34 ; dialog.c:1239      BNE L_154
.org 0x1B1F
    LDXI R0,[RP3+2] ; dialog.c:1241      LDXI R0,[RP3+2]
.org 0x1B22
    LDI R1,0x00 ; dialog.c:1242      LDI R1,0
.org 0x1B25
    LDI16 RP1,0x005F ; dialog.c:1243      LDI16 RP1,0x005F
.org 0x1B29
    CMP16 RP0,RP1 ; dialog.c:1244      CMP16 RP0,RP1
.org 0x1B2B
    LDI16 RP0,0x0001 ; dialog.c:1245      LDI16 RP0,1
.org 0x1B2F
    BEQ +4 ; dialog.c:1246      BEQ +4
.org 0x1B31
    LDI16 RP0,0x0000 ; dialog.c:1247      LDI16 RP0,0
.org 0x1B35
    OR R0,R1 ; dialog.c:1248      OR R0,R1
.org 0x1B37
    LDI16 RP0,0x0000 ; dialog.c:1249      LDI16 RP0,0
.org 0x1B3B
    BEQ +2 ; dialog.c:1250      BEQ +2
.org 0x1B3D
    INC16 RP0 ; dialog.c:1251      INC16 RP0
.org 0x1B3F
    JR +4 ; dialog.c:1252      JR L_155
.org 0x1B41
    LDI16 RP0,0x0001 ; dialog.c:1254      LDI16 RP0,1
.org 0x1B45
    OR R0,R1 ; dialog.c:1256      OR R0,R1
.org 0x1B47
    BEQ +11 ; dialog.c:1257      BEQ L_152
.org 0x1B49
    LDXI R0,[RP3+2] ; dialog.c:1259      LDXI R0,[RP3+2]
.org 0x1B4C
    LDI R1,0x00 ; dialog.c:1260      LDI R1,0
.org 0x1B4F
    LDI R1,0x00 ; dialog.c:1261      LDI R1,0
.org 0x1B52
    JR +13 ; dialog.c:1262      JR L_144
.org 0x1B54
    LDI16 RP0,0x0000 ; dialog.c:1265      LDI16 RP0,0x0000
.org 0x1B58
    LDI R1,0x00 ; dialog.c:1266      LDI R1,0
.org 0x1B5B
    JR +4 ; dialog.c:1267      JR L_144
.org 0x1B5D
    LDI16 RP0,0x0000 ; dialog.c:1269      LDI16 RP0,0
.org 0x1B61
    LDI16 RP1,0x0008 ; dialog.c:1271      LDI16 RP1,8
.org 0x1B65
    ADD16 RP3,RP1 ; dialog.c:1272      ADD16 RP3,RP1
.org 0x1B67
    RET ; dialog.c:1273      RET
.org 0x1B68
    HALT ; dialog.c:1275      HALT
.org 0x1B69
    JR -3 ; dialog.c:1276      JR __frame_fault
.org 0x1B6B
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x60,0x20
.org 0x1B7B
    .byte 0x20,0x20,0x20,0x20,0x20,0x71,0x31,0x20,0x20,0x20,0x7A,0x73,0x61,0x77,0x32,0x20
.org 0x1B8B
    .byte 0x20,0x63,0x78,0x64,0x65,0x34,0x33,0x20,0x20,0x20,0x76,0x66,0x74,0x72,0x35,0x20
.org 0x1B9B
    .byte 0x20,0x6E,0x62,0x68,0x67,0x79,0x36,0x20,0x20,0x20,0x6D,0x6A,0x75,0x37,0x38,0x20
.org 0x1BAB
    .byte 0x20,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x20,0x20,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x20
.org 0x1BBB
    .byte 0x20,0x20,0x27,0x20,0x5B,0x3D,0x20,0x20,0x20,0x20,0x20,0x5D,0x20,0x5C,0x00
.org 0x1BCA
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x7E,0x20
.org 0x1BDA
    .byte 0x20,0x20,0x20,0x20,0x20,0x51,0x21,0x20,0x20,0x20,0x5A,0x53,0x41,0x57,0x40,0x20
.org 0x1BEA
    .byte 0x20,0x43,0x58,0x44,0x45,0x24,0x23,0x20,0x20,0x20,0x56,0x46,0x54,0x52,0x25,0x20
.org 0x1BFA
    .byte 0x20,0x4E,0x42,0x48,0x47,0x59,0x5E,0x20,0x20,0x20,0x4D,0x4A,0x55,0x26,0x2A,0x20
.org 0x1C0A
    .byte 0x20,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x20,0x20,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x20
.org 0x1C1A
    .byte 0x20,0x20,0x22,0x20,0x7B,0x2B,0x20,0x20,0x20,0x20,0x20,0x7D,0x20,0x7C,0x00
.org 0x1C29
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C39
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C49
    .byte 0x20,0x20,0x00
.org 0x1C4C
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x52,0x45,0x4E,0x41,0x4D,0x45
.org 0x1C5C
    .byte 0x20,0x45,0x4E,0x54,0x52,0x59,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C6C
    .byte 0x20,0x20,0x00
.org 0x1C6F
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x4E,0x45,0x57,0x20,0x54,0x45
.org 0x1C7F
    .byte 0x58,0x54,0x20,0x46,0x49,0x4C,0x45,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1C8F
    .byte 0x20,0x20,0x20,0x00
.org 0x1C93
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x4D,0x41,0x4B,0x45,0x20,0x44
.org 0x1CA3
    .byte 0x49,0x52,0x45,0x43,0x54,0x4F,0x52,0x59,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1CB3
    .byte 0x20,0x20,0x00
.org 0x1CB6
    .byte 0x20,0x20,0x53,0x68,0x6F,0x72,0x74,0x20,0x6E,0x61,0x6D,0x65,0x20,0x28,0x38,0x2E
.org 0x1CC6
    .byte 0x33,0x29,0x2C,0x20,0x45,0x4E,0x54,0x45,0x52,0x2F,0x45,0x53,0x43,0x20,0x20,0x20
.org 0x1CD6
    .byte 0x20,0x20,0x00
.org 0x1CD9
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1CE9
    .byte 0x00
.org 0x1CEA
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1CFA
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D0A
    .byte 0x20,0x20,0x00
.org 0x1D0D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D1D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D2D
    .byte 0x20,0x20,0x00
.org 0x1D30
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D40
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D50
    .byte 0x20,0x20,0x00
.org 0x1D53
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x59,0x20,0x43,0x6F,0x6E,0x66,0x69,0x72
.org 0x1D63
    .byte 0x6D,0x20,0x20,0x4E,0x2F,0x45,0x53,0x43,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x20
.org 0x1D73
    .byte 0x20,0x20,0x00
.org 0x1D76
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D86
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1D96
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x1D9F
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1DAF
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1DBF
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x1DC8
    LDI16 RP1,0x0006 ; doc.c:29      LDI16 RP1,6
.org 0x1DCC
    SUB16 RP3,RP1 ; doc.c:30      SUB16 RP3,RP1
.org 0x1DCE
    LDI16 RP1,0xA000 ; doc.c:31      LDI16 RP1,0xA000
.org 0x1DD2
    CMP16 RP3,RP1 ; doc.c:32      CMP16 RP3,RP1
.org 0x1DD4
    BHS +3 ; doc.c:33      BHS +3
.org 0x1DD6
    JMP 0x206A ; doc.c:34      JMP __frame_fault
.org 0x1DD9
    LDI16 RP1,0x0006 ; doc.c:35      LDI16 RP1,6
.org 0x1DDD
    ADD16 RP3,RP1 ; doc.c:36      ADD16 RP3,RP1
.org 0x1DDF
    RET ; doc.c:37      RET
.org 0x1DE0
    LDI16 RP1,0x001C ; doc.c:41      LDI16 RP1,28
.org 0x1DE4
    SUB16 RP3,RP1 ; doc.c:42      SUB16 RP3,RP1
.org 0x1DE6
    LDI16 RP1,0xA000 ; doc.c:43      LDI16 RP1,0xA000
.org 0x1DEA
    CMP16 RP3,RP1 ; doc.c:44      CMP16 RP3,RP1
.org 0x1DEC
    BHS +3 ; doc.c:45      BHS +3
.org 0x1DEE
    JMP 0x206A ; doc.c:46      JMP __frame_fault
.org 0x1DF1
    LDS16 RP0,[SP+4] ; doc.c:47      LDS16 RP0,[SP+4]
.org 0x1DF4
    STXI16 [RP3+0],RP0 ; doc.c:48      STXI16 [RP3+0],RP0
.org 0x1DF7
    LDS16 RP0,[SP+2] ; doc.c:49      LDS16 RP0,[SP+2]
.org 0x1DFA
    STXI16 [RP3+2],RP0 ; doc.c:50      STXI16 [RP3+2],RP0
.org 0x1DFD
    MOV16 RP0,RP3 ; doc.c:53      MOV16 RP0,RP3
.org 0x1DFF
    LDI16 RP1,0x000C ; doc.c:54      LDI16 RP1,12
.org 0x1E03
    ADD16 RP1,RP3 ; doc.c:55      ADD16 RP1,RP3
.org 0x1E05
    CALL 0x206D ; doc.c:56      CALL __os_copy4
.org 0x1E08
    MOV16 RP0,RP1 ; doc.c:57      MOV16 RP0,RP1
.org 0x1E0A
    LDI R4,0x00 ; doc.c:58      LDI R4,0
.org 0x1E0D
    STXI [RP0+0],R4 ; doc.c:59      STXI [RP0+0],R4
.org 0x1E10
    LDXI R4,[RP0+1] ; doc.c:60      LDXI R4,[RP0+1]
.org 0x1E13
    ANDI R4,0xFE ; doc.c:61      ANDI R4,254
.org 0x1E16
    STXI [RP0+1],R4 ; doc.c:62      STXI [RP0+1],R4
.org 0x1E19
    LDI16 RP1,0x0004 ; doc.c:63      LDI16 RP1,4
.org 0x1E1D
    ADD16 RP1,RP3 ; doc.c:64      ADD16 RP1,RP3
.org 0x1E1F
    CALL 0x206D ; doc.c:65      CALL __os_copy4
.org 0x1E22
    MOV16 RP0,RP3 ; doc.c:68      MOV16 RP0,RP3
.org 0x1E24
    LDI16 RP1,0x000C ; doc.c:69      LDI16 RP1,12
.org 0x1E28
    ADD16 RP1,RP3 ; doc.c:70      ADD16 RP1,RP3
.org 0x1E2A
    CALL 0x206D ; doc.c:71      CALL __os_copy4
.org 0x1E2D
    MOV16 RP0,RP1 ; doc.c:72      MOV16 RP0,RP1
.org 0x1E2F
    PUSH16 RP0 ; doc.c:73      PUSH16 RP0
.org 0x1E31
    LDI16 RP0,0x8010 ; doc.c:74      LDI16 RP0,c_646F635F73697A65
.org 0x1E35
    LDI16 RP1,0x0010 ; doc.c:75      LDI16 RP1,16
.org 0x1E39
    ADD16 RP1,RP3 ; doc.c:76      ADD16 RP1,RP3
.org 0x1E3B
    CALL 0x206D ; doc.c:77      CALL __os_copy4
.org 0x1E3E
    MOV16 RP0,RP1 ; doc.c:78      MOV16 RP0,RP1
.org 0x1E40
    MOV16 RP1,RP0 ; doc.c:79      MOV16 RP1,RP0
.org 0x1E42
    POP16 RP0 ; doc.c:80      POP16 RP0
.org 0x1E44
    PUSH16 RP3 ; doc.c:81      PUSH16 RP3
.org 0x1E46
    LDXI16 RP2,[RP0+2] ; doc.c:82      LDXI16 RP2,[RP0+2]
.org 0x1E49
    LDXI16 RP3,[RP1+2] ; doc.c:83      LDXI16 RP3,[RP1+2]
.org 0x1E4C
    CMP16 RP2,RP3 ; doc.c:84      CMP16 RP2,RP3
.org 0x1E4E
    BLO +16 ; doc.c:85      BLO L_7
.org 0x1E50
    BNE +20 ; doc.c:86      BNE L_8
.org 0x1E52
    LDXI16 RP2,[RP0+0] ; doc.c:87      LDXI16 RP2,[RP0+0]
.org 0x1E55
    LDXI16 RP3,[RP1+0] ; doc.c:88      LDXI16 RP3,[RP1+0]
.org 0x1E58
    CMP16 RP2,RP3 ; doc.c:89      CMP16 RP2,RP3
.org 0x1E5A
    BLO +4 ; doc.c:90      BLO L_7
.org 0x1E5C
    BNE +8 ; doc.c:91      BNE L_8
.org 0x1E5E
    JR +12 ; doc.c:92      JR L_9
.org 0x1E60
    LDI16 RP0,0x0000 ; doc.c:94      LDI16 RP0,0
.org 0x1E64
    JR +10 ; doc.c:95      JR L_10
.org 0x1E66
    LDI16 RP0,0x0001 ; doc.c:97      LDI16 RP0,1
.org 0x1E6A
    JR +4 ; doc.c:98      JR L_10
.org 0x1E6C
    LDI16 RP0,0x0001 ; doc.c:100      LDI16 RP0,1
.org 0x1E70
    POP16 RP3 ; doc.c:102      POP16 RP3
.org 0x1E72
    OR R0,R1 ; doc.c:103      OR R0,R1
.org 0x1E74
    BEQ +10 ; doc.c:104      BEQ L_5
.org 0x1E76
    LDI16 RP0,0x0000 ; doc.c:106      LDI16 RP0,0x0000
.org 0x1E7A
    LDI R1,0x00 ; doc.c:107      LDI R1,0
.org 0x1E7D
    JMP 0x2063 ; doc.c:108      JMP L_1
.org 0x1E80
    LDI16 RP0,0x801C ; doc.c:111      LDI16 RP0,c_646F635F6361636865
.org 0x1E84
    LDI16 RP1,0x000C ; doc.c:112      LDI16 RP1,12
.org 0x1E88
    ADD16 RP1,RP3 ; doc.c:113      ADD16 RP1,RP3
.org 0x1E8A
    CALL 0x206D ; doc.c:114      CALL __os_copy4
.org 0x1E8D
    MOV16 RP0,RP1 ; doc.c:115      MOV16 RP0,RP1
.org 0x1E8F
    PUSH16 RP0 ; doc.c:116      PUSH16 RP0
.org 0x1E91
    LDI16 RP0,0x0004 ; doc.c:117      LDI16 RP0,4
.org 0x1E95
    ADD16 RP0,RP3 ; doc.c:118      ADD16 RP0,RP3
.org 0x1E97
    LDI16 RP1,0x0010 ; doc.c:119      LDI16 RP1,16
.org 0x1E9B
    ADD16 RP1,RP3 ; doc.c:120      ADD16 RP1,RP3
.org 0x1E9D
    CALL 0x206D ; doc.c:121      CALL __os_copy4
.org 0x1EA0
    MOV16 RP0,RP1 ; doc.c:122      MOV16 RP0,RP1
.org 0x1EA2
    MOV16 RP1,RP0 ; doc.c:123      MOV16 RP1,RP0
.org 0x1EA4
    POP16 RP0 ; doc.c:124      POP16 RP0
.org 0x1EA6
    PUSH16 RP3 ; doc.c:125      PUSH16 RP3
.org 0x1EA8
    LDXI16 RP2,[RP0+2] ; doc.c:126      LDXI16 RP2,[RP0+2]
.org 0x1EAB
    LDXI16 RP3,[RP1+2] ; doc.c:127      LDXI16 RP3,[RP1+2]
.org 0x1EAE
    CMP16 RP2,RP3 ; doc.c:128      CMP16 RP2,RP3
.org 0x1EB0
    BLO +16 ; doc.c:129      BLO L_13
.org 0x1EB2
    BNE +20 ; doc.c:130      BNE L_14
.org 0x1EB4
    LDXI16 RP2,[RP0+0] ; doc.c:131      LDXI16 RP2,[RP0+0]
.org 0x1EB7
    LDXI16 RP3,[RP1+0] ; doc.c:132      LDXI16 RP3,[RP1+0]
.org 0x1EBA
    CMP16 RP2,RP3 ; doc.c:133      CMP16 RP2,RP3
.org 0x1EBC
    BLO +4 ; doc.c:134      BLO L_13
.org 0x1EBE
    BNE +8 ; doc.c:135      BNE L_14
.org 0x1EC0
    JR +12 ; doc.c:136      JR L_15
.org 0x1EC2
    LDI16 RP0,0x0001 ; doc.c:138      LDI16 RP0,1
.org 0x1EC6
    JR +10 ; doc.c:139      JR L_16
.org 0x1EC8
    LDI16 RP0,0x0001 ; doc.c:141      LDI16 RP0,1
.org 0x1ECC
    JR +4 ; doc.c:142      JR L_16
.org 0x1ECE
    LDI16 RP0,0x0000 ; doc.c:144      LDI16 RP0,0
.org 0x1ED2
    POP16 RP3 ; doc.c:146      POP16 RP3
.org 0x1ED4
    OR R0,R1 ; doc.c:147      OR R0,R1
.org 0x1ED6
    BNE +3 ; doc.c:148      BNE +3
.org 0x1ED8
    JMP 0x2026 ; doc.c:149      JMP L_11
.org 0x1EDB
    LD R0,[0x8020] ; doc.c:151      LD R0,[c_646F635F65646974]
.org 0x1EDF
    LDI R1,0x00 ; doc.c:152      LDI R1,0
.org 0x1EE2
    OR R0,R1 ; doc.c:153      OR R0,R1
.org 0x1EE4
    BEQ +51 ; doc.c:154      BEQ L_18
.org 0x1EE6
    LDI16 RP0,0x0019 ; doc.c:156      LDI16 RP0,0x0019
.org 0x1EEA
    PUSH16 RP0 ; doc.c:157      PUSH16 RP0
.org 0x1EEC
    LDI16 RP0,0x0004 ; doc.c:158      LDI16 RP0,4
.org 0x1EF0
    ADD16 RP0,RP3 ; doc.c:159      ADD16 RP0,RP3
.org 0x1EF2
    LDI16 RP1,0x0014 ; doc.c:160      LDI16 RP1,20
.org 0x1EF6
    ADD16 RP1,RP3 ; doc.c:161      ADD16 RP1,RP3
.org 0x1EF8
    CALL 0x206D ; doc.c:162      CALL __os_copy4
.org 0x1EFB
    MOV16 RP0,RP1 ; doc.c:163      MOV16 RP0,RP1
.org 0x1EFD
    LDX16 RP0,[RP0] ; doc.c:164      LDX16 RP0,[RP0]
.org 0x1EFF
    PUSH16 RP0 ; doc.c:165      PUSH16 RP0
.org 0x1F01
    LDI16 RP0,0x8222 ; doc.c:166      LDI16 RP0,c_7472616E73666572
.org 0x1F05
    PUSH16 RP0 ; doc.c:167      PUSH16 RP0
.org 0x1F07
    LDI16 RP0,0x0200 ; doc.c:168      LDI16 RP0,0x0200
.org 0x1F0B
    PUSH16 RP0 ; doc.c:169      PUSH16 RP0
.org 0x1F0D
    CALL 0x7521 ; doc.c:170      CALL c_61686E385F62616E6B5F72656164
.org 0x1F10
    ADJSP +8 ; doc.c:171      ADJSP +8
.org 0x1F12
    ST16 [0x8AF5],RP0 ; doc.c:172      ST16 [c_7669657765725F726573756C74+0],RP0
.org 0x1F16
    JMP 0x200E ; doc.c:173      JMP L_19
.org 0x1F19
    LDI16 RP0,0x0018 ; doc.c:177      LDI16 RP0,0x0018
.org 0x1F1D
    PUSH16 RP0 ; doc.c:178      PUSH16 RP0
.org 0x1F1F
    LDI16 RP0,0x0004 ; doc.c:179      LDI16 RP0,4
.org 0x1F23
    ADD16 RP0,RP3 ; doc.c:180      ADD16 RP0,RP3
.org 0x1F25
    LDI16 RP1,0x0014 ; doc.c:181      LDI16 RP1,20
.org 0x1F29
    ADD16 RP1,RP3 ; doc.c:182      ADD16 RP1,RP3
.org 0x1F2B
    CALL 0x206D ; doc.c:183      CALL __os_copy4
.org 0x1F2E
    MOV16 RP0,RP1 ; doc.c:184      MOV16 RP0,RP1
.org 0x1F30
    LDI R5,0x00 ; doc.c:185      LDI R5,0
.org 0x1F33
    LDXI R4,[RP0+1] ; doc.c:186      LDXI R4,[RP0+1]
.org 0x1F36
    STXI [RP0+0],R4 ; doc.c:187      STXI [RP0+0],R4
.org 0x1F39
    LDXI R4,[RP0+2] ; doc.c:188      LDXI R4,[RP0+2]
.org 0x1F3C
    STXI [RP0+1],R4 ; doc.c:189      STXI [RP0+1],R4
.org 0x1F3F
    LDXI R4,[RP0+3] ; doc.c:190      LDXI R4,[RP0+3]
.org 0x1F42
    STXI [RP0+2],R4 ; doc.c:191      STXI [RP0+2],R4
.org 0x1F45
    STXI [RP0+3],R5 ; doc.c:192      STXI [RP0+3],R5
.org 0x1F48
    LDXI R4,[RP0+3] ; doc.c:193      LDXI R4,[RP0+3]
.org 0x1F4B
    SHR R4 ; doc.c:194      SHR R4
.org 0x1F4D
    STXI [RP0+3],R4 ; doc.c:195      STXI [RP0+3],R4
.org 0x1F50
    LDXI R4,[RP0+2] ; doc.c:196      LDXI R4,[RP0+2]
.org 0x1F53
    RCR R4 ; doc.c:197      RCR R4
.org 0x1F55
    STXI [RP0+2],R4 ; doc.c:198      STXI [RP0+2],R4
.org 0x1F58
    LDXI R4,[RP0+1] ; doc.c:199      LDXI R4,[RP0+1]
.org 0x1F5B
    RCR R4 ; doc.c:200      RCR R4
.org 0x1F5D
    STXI [RP0+1],R4 ; doc.c:201      STXI [RP0+1],R4
.org 0x1F60
    LDXI R4,[RP0+0] ; doc.c:202      LDXI R4,[RP0+0]
.org 0x1F63
    RCR R4 ; doc.c:203      RCR R4
.org 0x1F65
    STXI [RP0+0],R4 ; doc.c:204      STXI [RP0+0],R4
.org 0x1F68
    LDX16 RP0,[RP0] ; doc.c:205      LDX16 RP0,[RP0]
.org 0x1F6A
    SHL R0 ; doc.c:206      SHL R0
.org 0x1F6C
    RCL R1 ; doc.c:207      RCL R1
.org 0x1F6E
    SHL R0 ; doc.c:208      SHL R0
.org 0x1F70
    RCL R1 ; doc.c:209      RCL R1
.org 0x1F72
    PUSH16 RP0 ; doc.c:210      PUSH16 RP0
.org 0x1F74
    LDI16 RP0,0x0008 ; doc.c:211      LDI16 RP0,8
.org 0x1F78
    ADD16 RP0,RP3 ; doc.c:212      ADD16 RP0,RP3
.org 0x1F7A
    PUSH16 RP0 ; doc.c:213      PUSH16 RP0
.org 0x1F7C
    LDI16 RP0,0x0004 ; doc.c:214      LDI16 RP0,0x0004
.org 0x1F80
    PUSH16 RP0 ; doc.c:215      PUSH16 RP0
.org 0x1F82
    CALL 0x7521 ; doc.c:216      CALL c_61686E385F62616E6B5F72656164
.org 0x1F85
    ADJSP +8 ; doc.c:217      ADJSP +8
.org 0x1F87
    ST16 [0x8AF5],RP0 ; doc.c:218      ST16 [c_7669657765725F726573756C74+0],RP0
.org 0x1F8B
    LD16 RP0,[0x8AF5] ; doc.c:220      LD16 RP0,[c_7669657765725F726573756C74]
.org 0x1F8F
    OR R0,R1 ; doc.c:221      OR R0,R1
.org 0x1F91
    LDI16 RP0,0x0000 ; doc.c:222      LDI16 RP0,0
.org 0x1F95
    BNE +2 ; doc.c:223      BNE +2
.org 0x1F97
    INC16 RP0 ; doc.c:224      INC16 RP0
.org 0x1F99
    OR R0,R1 ; doc.c:225      OR R0,R1
.org 0x1F9B
    BEQ +113 ; doc.c:226      BEQ L_22
.org 0x1F9D
    LDI16 RP0,0x8427 ; doc.c:228      LDI16 RP0,c_646174615F7374617274
.org 0x1FA1
    LDI16 RP1,0x0014 ; doc.c:229      LDI16 RP1,20
.org 0x1FA5
    ADD16 RP1,RP3 ; doc.c:230      ADD16 RP1,RP3
.org 0x1FA7
    CALL 0x206D ; doc.c:231      CALL __os_copy4
.org 0x1FAA
    MOV16 RP0,RP1 ; doc.c:232      MOV16 RP0,RP1
.org 0x1FAC
    PUSH16 RP0 ; doc.c:233      PUSH16 RP0
.org 0x1FAE
    LDI16 RP0,0x0008 ; doc.c:234      LDI16 RP0,8
.org 0x1FB2
    ADD16 RP0,RP3 ; doc.c:235      ADD16 RP0,RP3
.org 0x1FB4
    LDI16 RP1,0x0018 ; doc.c:236      LDI16 RP1,24
.org 0x1FB8
    ADD16 RP1,RP3 ; doc.c:237      ADD16 RP1,RP3
.org 0x1FBA
    CALL 0x206D ; doc.c:238      CALL __os_copy4
.org 0x1FBD
    MOV16 RP0,RP1 ; doc.c:239      MOV16 RP0,RP1
.org 0x1FBF
    MOV16 RP1,RP0 ; doc.c:240      MOV16 RP1,RP0
.org 0x1FC1
    POP16 RP0 ; doc.c:241      POP16 RP0
.org 0x1FC3
    PUSH16 RP3 ; doc.c:242      PUSH16 RP3
.org 0x1FC5
    LDXI16 RP2,[RP0+0] ; doc.c:243      LDXI16 RP2,[RP0+0]
.org 0x1FC8
    LDXI16 RP3,[RP1+0] ; doc.c:244      LDXI16 RP3,[RP1+0]
.org 0x1FCB
    ADD16 RP2,RP3 ; doc.c:245      ADD16 RP2,RP3
.org 0x1FCD
    STXI16 [RP0+0],RP2 ; doc.c:246      STXI16 [RP0+0],RP2
.org 0x1FD0
    LDXI16 RP2,[RP0+2] ; doc.c:247      LDXI16 RP2,[RP0+2]
.org 0x1FD3
    LDXI16 RP3,[RP1+2] ; doc.c:248      LDXI16 RP3,[RP1+2]
.org 0x1FD6
    ADC16 RP2,RP3 ; doc.c:249      ADC16 RP2,RP3
.org 0x1FD8
    STXI16 [RP0+2],RP2 ; doc.c:250      STXI16 [RP0+2],RP2
.org 0x1FDB
    POP16 RP3 ; doc.c:251      POP16 RP3
.org 0x1FDD
    LDI16 RP2,0x0002 ; doc.c:252      LDI16 RP2,2
.org 0x1FE1
    LDXI16 RP1,[RP0+0] ; doc.c:253      LDXI16 RP1,[RP0+0]
.org 0x1FE4
    SUB16 RP1,RP2 ; doc.c:254      SUB16 RP1,RP2
.org 0x1FE6
    STXI16 [RP0+0],RP1 ; doc.c:255      STXI16 [RP0+0],RP1
.org 0x1FE9
    LDI16 RP2,0x0000 ; doc.c:256      LDI16 RP2,0
.org 0x1FED
    LDXI16 RP1,[RP0+2] ; doc.c:257      LDXI16 RP1,[RP0+2]
.org 0x1FF0
    SBC16 RP1,RP2 ; doc.c:258      SBC16 RP1,RP2
.org 0x1FF2
    STXI16 [RP0+2],RP1 ; doc.c:259      STXI16 [RP0+2],RP1
.org 0x1FF5
    LDXI16 RP1,[RP0+0] ; doc.c:260      LDXI16 RP1,[RP0+0]
.org 0x1FF8
    PUSH16 RP1 ; doc.c:261      PUSH16 RP1
.org 0x1FFA
    LDXI16 RP1,[RP0+2] ; doc.c:262      LDXI16 RP1,[RP0+2]
.org 0x1FFD
    PUSH16 RP1 ; doc.c:263      PUSH16 RP1
.org 0x1FFF
    LDI16 RP0,0x8222 ; doc.c:264      LDI16 RP0,c_7472616E73666572
.org 0x2003
    PUSH16 RP0 ; doc.c:265      PUSH16 RP0
.org 0x2005
    CALL 0x3114 ; doc.c:266      CALL c_726561645F736563746F72
.org 0x2008
    ADJSP +6 ; doc.c:267      ADJSP +6
.org 0x200A
    ST16 [0x8AF5],RP0 ; doc.c:268      ST16 [c_7669657765725F726573756C74+0],RP0
.org 0x200E
    LDI16 RP0,0x0004 ; doc.c:273      LDI16 RP0,4
.org 0x2012
    ADD16 RP0,RP3 ; doc.c:274      ADD16 RP0,RP3
.org 0x2014
    LDI16 RP1,0x0014 ; doc.c:275      LDI16 RP1,20
.org 0x2018
    ADD16 RP1,RP3 ; doc.c:276      ADD16 RP1,RP3
.org 0x201A
    CALL 0x206D ; doc.c:277      CALL __os_copy4
.org 0x201D
    MOV16 RP0,RP1 ; doc.c:278      MOV16 RP0,RP1
.org 0x201F
    LDI16 RP1,0x801C ; doc.c:279      LDI16 RP1,c_646F635F6361636865+0
.org 0x2023
    CALL 0x206D ; doc.c:280      CALL __os_copy4
.org 0x2026
    LD16 RP0,[0x8AF5] ; doc.c:284      LD16 RP0,[c_7669657765725F726573756C74]
.org 0x202A
    OR R0,R1 ; doc.c:285      OR R0,R1
.org 0x202C
    BEQ +9 ; doc.c:286      BEQ L_24
.org 0x202E
    LDI16 RP0,0x0000 ; doc.c:288      LDI16 RP0,0x0000
.org 0x2032
    LDI R1,0x00 ; doc.c:289      LDI R1,0
.org 0x2035
    JR +44 ; doc.c:290      JR L_1
.org 0x2037
    LDI16 RP0,0x8222 ; doc.c:293      LDI16 RP0,c_7472616E73666572
.org 0x203B
    PUSH16 RP0 ; doc.c:294      PUSH16 RP0
.org 0x203D
    MOV16 RP0,RP3 ; doc.c:295      MOV16 RP0,RP3
.org 0x203F
    LDI16 RP1,0x000C ; doc.c:296      LDI16 RP1,12
.org 0x2043
    ADD16 RP1,RP3 ; doc.c:297      ADD16 RP1,RP3
.org 0x2045
    CALL 0x206D ; doc.c:298      CALL __os_copy4
.org 0x2048
    MOV16 RP0,RP1 ; doc.c:299      MOV16 RP0,RP1
.org 0x204A
    LDX16 RP0,[RP0] ; doc.c:300      LDX16 RP0,[RP0]
.org 0x204C
    ANDI R1,0x01 ; doc.c:301      ANDI R1,1
.org 0x204F
    MOV16 RP1,RP0 ; doc.c:302      MOV16 RP1,RP0
.org 0x2051
    POP16 RP0 ; doc.c:303      POP16 RP0
.org 0x2053
    ADD16 RP0,RP1 ; doc.c:304      ADD16 RP0,RP1
.org 0x2055
    LDX R0,[RP0] ; doc.c:305      LDX R0,[RP0]
.org 0x2057
    LDI R1,0x00 ; doc.c:306      LDI R1,0
.org 0x205A
    LDI R1,0x00 ; doc.c:307      LDI R1,0
.org 0x205D
    JR +4 ; doc.c:308      JR L_1
.org 0x205F
    LDI16 RP0,0x0000 ; doc.c:310      LDI16 RP0,0
.org 0x2063
    LDI16 RP1,0x001C ; doc.c:312      LDI16 RP1,28
.org 0x2067
    ADD16 RP3,RP1 ; doc.c:313      ADD16 RP3,RP1
.org 0x2069
    RET ; doc.c:314      RET
.org 0x206A
    HALT ; doc.c:316      HALT
.org 0x206B
    JR -3 ; doc.c:317      JR __frame_fault
.org 0x206D
    LDXI16 RP2,[RP0+0] ; doc.c:319      LDXI16 RP2,[RP0+0]
.org 0x2070
    STXI16 [RP1+0],RP2 ; doc.c:320      STXI16 [RP1+0],RP2
.org 0x2073
    LDXI16 RP2,[RP0+2] ; doc.c:321      LDXI16 RP2,[RP0+2]
.org 0x2076
    STXI16 [RP1+2],RP2 ; doc.c:322      STXI16 [RP1+2],RP2
.org 0x2079
    RET ; doc.c:323      RET
.org 0x207A
    LDI16 RP1,0x0006 ; fs.c:72      LDI16 RP1,6
.org 0x207E
    SUB16 RP3,RP1 ; fs.c:73      SUB16 RP3,RP1
.org 0x2080
    LDI16 RP1,0xA000 ; fs.c:74      LDI16 RP1,0xA000
.org 0x2084
    CMP16 RP3,RP1 ; fs.c:75      CMP16 RP3,RP1
.org 0x2086
    BHS +3 ; fs.c:76      BHS +3
.org 0x2088
    JMP 0x4AC5 ; fs.c:77      JMP __frame_fault
.org 0x208B
    LDI16 RP1,0x0006 ; fs.c:78      LDI16 RP1,6
.org 0x208F
    ADD16 RP3,RP1 ; fs.c:79      ADD16 RP3,RP1
.org 0x2091
    RET ; fs.c:80      RET
.org 0x2092
    LDI16 RP1,0x0038 ; fs.c:84      LDI16 RP1,56
.org 0x2096
    SUB16 RP3,RP1 ; fs.c:85      SUB16 RP3,RP1
.org 0x2098
    LDI16 RP1,0xA000 ; fs.c:86      LDI16 RP1,0xA000
.org 0x209C
    CMP16 RP3,RP1 ; fs.c:87      CMP16 RP3,RP1
.org 0x209E
    BHS +3 ; fs.c:88      BHS +3
.org 0x20A0
    JMP 0x4AC5 ; fs.c:89      JMP __frame_fault
.org 0x20A3
    LDI16 RP0,0x0000 ; fs.c:99      LDI16 RP0,0x0000
.org 0x20A7
    LDI R1,0x00 ; fs.c:100      LDI R1,0
.org 0x20AA
    ST [0x8422],R0 ; fs.c:101      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x20AE
    LDI16 RP0,0x0003 ; fs.c:102      LDI16 RP0,0x0003
.org 0x20B2
    MOV16 RP2,RP0 ; fs.c:103      MOV16 RP2,RP0
.org 0x20B4
    LDI16 RP0,0x0018 ; fs.c:104      LDI16 RP0,24
.org 0x20B8
    ADD16 RP0,RP3 ; fs.c:105      ADD16 RP0,RP3
.org 0x20BA
    STX16 [RP0],RP2 ; fs.c:106      STX16 [RP0],RP2
.org 0x20BC
    LDI16 RP1,0x0000 ; fs.c:107      LDI16 RP1,0
.org 0x20C0
    TEST R5,R5 ; fs.c:108      TEST R5,R5
.org 0x20C2
    BPL +4 ; fs.c:109      BPL +4
.org 0x20C4
    LDI16 RP1,0xFFFF ; fs.c:110      LDI16 RP1,65535
.org 0x20C8
    STXI16 [RP0+2],RP1 ; fs.c:111      STXI16 [RP0+2],RP1
.org 0x20CB
    LDI16 RP1,0x8433 ; fs.c:112      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x20CF
    CALL 0x4AC8 ; fs.c:113      CALL __os_copy4
.org 0x20D2
    LDI16 RP0,0x0000 ; fs.c:114      LDI16 RP0,0x0000
.org 0x20D6
    LDI R1,0x00 ; fs.c:115      LDI R1,0
.org 0x20D9
    ST [0x8843],R0 ; fs.c:116      ST [g_cache_valid_2081+0],R0
.org 0x20DD
    CALL 0x0FA3 ; fs.c:118      CALL c_61686E385F73645F696E6974
.org 0x20E0
    STXI16 [RP3+0],RP0 ; fs.c:119      STXI16 [RP3+0],RP0
.org 0x20E3
    LDXI16 RP0,[RP3+0] ; fs.c:120      LDXI16 RP0,[RP3+0]
.org 0x20E6
    OR R0,R1 ; fs.c:121      OR R0,R1
.org 0x20E8
    BEQ +6 ; fs.c:122      BEQ L_11
.org 0x20EA
    LDXI16 RP0,[RP3+0] ; fs.c:124      LDXI16 RP0,[RP3+0]
.org 0x20ED
    JMP 0x2C07 ; fs.c:125      JMP L_1
.org 0x20F0
    LDI16 RP0,0x0000 ; fs.c:128      LDI16 RP0,0x0000
.org 0x20F4
    PUSH16 RP0 ; fs.c:129      PUSH16 RP0
.org 0x20F6
    CALL 0x0FAC ; fs.c:130      CALL c_61686E385F73645F6361706163697479
.org 0x20F9
    ADJSP +2 ; fs.c:131      ADJSP +2
.org 0x20FB
    MOV16 RP2,RP0 ; fs.c:132      MOV16 RP2,RP0
.org 0x20FD
    LDI16 RP0,0x0018 ; fs.c:133      LDI16 RP0,24
.org 0x2101
    ADD16 RP0,RP3 ; fs.c:134      ADD16 RP0,RP3
.org 0x2103
    STX16 [RP0],RP2 ; fs.c:135      STX16 [RP0],RP2
.org 0x2105
    LDI16 RP1,0x0000 ; fs.c:136      LDI16 RP1,0
.org 0x2109
    STXI16 [RP0+2],RP1 ; fs.c:137      STXI16 [RP0+2],RP1
.org 0x210C
    PUSH16 RP0 ; fs.c:138      PUSH16 RP0
.org 0x210E
    LDI16 RP0,0x0001 ; fs.c:139      LDI16 RP0,0x0001
.org 0x2112
    PUSH16 RP0 ; fs.c:140      PUSH16 RP0
.org 0x2114
    CALL 0x0FAC ; fs.c:141      CALL c_61686E385F73645F6361706163697479
.org 0x2117
    ADJSP +2 ; fs.c:142      ADJSP +2
.org 0x2119
    MOV16 RP2,RP0 ; fs.c:143      MOV16 RP2,RP0
.org 0x211B
    LDI16 RP0,0x001C ; fs.c:144      LDI16 RP0,28
.org 0x211F
    ADD16 RP0,RP3 ; fs.c:145      ADD16 RP0,RP3
.org 0x2121
    STX16 [RP0],RP2 ; fs.c:146      STX16 [RP0],RP2
.org 0x2123
    LDI16 RP1,0x0000 ; fs.c:147      LDI16 RP1,0
.org 0x2127
    STXI16 [RP0+2],RP1 ; fs.c:148      STXI16 [RP0+2],RP1
.org 0x212A
    LDI R5,0x00 ; fs.c:149      LDI R5,0
.org 0x212D
    LDXI R4,[RP0+1] ; fs.c:150      LDXI R4,[RP0+1]
.org 0x2130
    STXI [RP0+3],R4 ; fs.c:151      STXI [RP0+3],R4
.org 0x2133
    LDXI R4,[RP0+0] ; fs.c:152      LDXI R4,[RP0+0]
.org 0x2136
    STXI [RP0+2],R4 ; fs.c:153      STXI [RP0+2],R4
.org 0x2139
    STXI [RP0+1],R5 ; fs.c:154      STXI [RP0+1],R5
.org 0x213C
    STXI [RP0+0],R5 ; fs.c:155      STXI [RP0+0],R5
.org 0x213F
    MOV16 RP1,RP0 ; fs.c:156      MOV16 RP1,RP0
.org 0x2141
    POP16 RP0 ; fs.c:157      POP16 RP0
.org 0x2143
    PUSH16 RP3 ; fs.c:158      PUSH16 RP3
.org 0x2145
    LDXI16 RP2,[RP0+0] ; fs.c:159      LDXI16 RP2,[RP0+0]
.org 0x2148
    LDXI16 RP3,[RP1+0] ; fs.c:160      LDXI16 RP3,[RP1+0]
.org 0x214B
    OR R4,R6 ; fs.c:161      OR R4,R6
.org 0x214D
    OR R5,R7 ; fs.c:162      OR R5,R7
.org 0x214F
    STXI16 [RP0+0],RP2 ; fs.c:163      STXI16 [RP0+0],RP2
.org 0x2152
    LDXI16 RP2,[RP0+2] ; fs.c:164      LDXI16 RP2,[RP0+2]
.org 0x2155
    LDXI16 RP3,[RP1+2] ; fs.c:165      LDXI16 RP3,[RP1+2]
.org 0x2158
    OR R4,R6 ; fs.c:166      OR R4,R6
.org 0x215A
    OR R5,R7 ; fs.c:167      OR R5,R7
.org 0x215C
    STXI16 [RP0+2],RP2 ; fs.c:168      STXI16 [RP0+2],RP2
.org 0x215F
    POP16 RP3 ; fs.c:169      POP16 RP3
.org 0x2161
    LDI16 RP1,0x000C ; fs.c:170      LDI16 RP1,12
.org 0x2165
    ADD16 RP1,RP3 ; fs.c:171      ADD16 RP1,RP3
.org 0x2167
    CALL 0x4AC8 ; fs.c:172      CALL __os_copy4
.org 0x216A
    LDI16 RP0,0x0000 ; fs.c:174      LDI16 RP0,0x0000
.org 0x216E
    MOV16 RP2,RP0 ; fs.c:175      MOV16 RP2,RP0
.org 0x2170
    LDI16 RP0,0x0018 ; fs.c:176      LDI16 RP0,24
.org 0x2174
    ADD16 RP0,RP3 ; fs.c:177      ADD16 RP0,RP3
.org 0x2176
    STX16 [RP0],RP2 ; fs.c:178      STX16 [RP0],RP2
.org 0x2178
    LDI16 RP1,0x0000 ; fs.c:179      LDI16 RP1,0
.org 0x217C
    TEST R5,R5 ; fs.c:180      TEST R5,R5
.org 0x217E
    BPL +4 ; fs.c:181      BPL +4
.org 0x2180
    LDI16 RP1,0xFFFF ; fs.c:182      LDI16 RP1,65535
.org 0x2184
    STXI16 [RP0+2],RP1 ; fs.c:183      STXI16 [RP0+2],RP1
.org 0x2187
    LDXI16 RP1,[RP0+0] ; fs.c:184      LDXI16 RP1,[RP0+0]
.org 0x218A
    PUSH16 RP1 ; fs.c:185      PUSH16 RP1
.org 0x218C
    LDXI16 RP1,[RP0+2] ; fs.c:186      LDXI16 RP1,[RP0+2]
.org 0x218F
    PUSH16 RP1 ; fs.c:187      PUSH16 RP1
.org 0x2191
    LDI16 RP0,0x8022 ; fs.c:188      LDI16 RP0,c_736563746F72
.org 0x2195
    PUSH16 RP0 ; fs.c:189      PUSH16 RP0
.org 0x2197
    CALL 0x3114 ; fs.c:190      CALL c_726561645F736563746F72
.org 0x219A
    ADJSP +6 ; fs.c:191      ADJSP +6
.org 0x219C
    STXI16 [RP3+0],RP0 ; fs.c:192      STXI16 [RP3+0],RP0
.org 0x219F
    LDXI16 RP0,[RP3+0] ; fs.c:193      LDXI16 RP0,[RP3+0]
.org 0x21A2
    OR R0,R1 ; fs.c:194      OR R0,R1
.org 0x21A4
    BEQ +6 ; fs.c:195      BEQ L_13
.org 0x21A6
    LDXI16 RP0,[RP3+0] ; fs.c:197      LDXI16 RP0,[RP3+0]
.org 0x21A9
    JMP 0x2C07 ; fs.c:198      JMP L_1
.org 0x21AC
    LDI16 RP0,0x8022 ; fs.c:201      LDI16 RP0,c_736563746F72
.org 0x21B0
    LDI16 RP1,0x01FE ; fs.c:202      LDI16 RP1,0x01FE
.org 0x21B4
    ADD16 RP0,RP1 ; fs.c:203      ADD16 RP0,RP1
.org 0x21B6
    PUSH16 RP0 ; fs.c:204      PUSH16 RP0
.org 0x21B8
    CALL 0x2DEF ; fs.c:205      CALL c_6765743136
.org 0x21BB
    ADJSP +2 ; fs.c:206      ADJSP +2
.org 0x21BD
    LDI16 RP1,0xAA55 ; fs.c:207      LDI16 RP1,0xAA55
.org 0x21C1
    CMP16 RP0,RP1 ; fs.c:208      CMP16 RP0,RP1
.org 0x21C3
    BNE +82 ; fs.c:209      BNE L_17
.org 0x21C5
    LDI16 RP0,0x8022 ; fs.c:211      LDI16 RP0,c_736563746F72
.org 0x21C9
    LDI16 RP1,0x01C2 ; fs.c:212      LDI16 RP1,0x01C2
.org 0x21CD
    ADD16 RP0,RP1 ; fs.c:213      ADD16 RP0,RP1
.org 0x21CF
    LDX R0,[RP0] ; fs.c:214      LDX R0,[RP0]
.org 0x21D1
    LDI R1,0x00 ; fs.c:215      LDI R1,0
.org 0x21D4
    LDI16 RP1,0x000B ; fs.c:216      LDI16 RP1,0x000B
.org 0x21D8
    CMP16 RP0,RP1 ; fs.c:217      CMP16 RP0,RP1
.org 0x21DA
    BEQ +43 ; fs.c:218      BEQ L_19
.org 0x21DC
    LDI16 RP0,0x8022 ; fs.c:220      LDI16 RP0,c_736563746F72
.org 0x21E0
    LDI16 RP1,0x01C2 ; fs.c:221      LDI16 RP1,0x01C2
.org 0x21E4
    ADD16 RP0,RP1 ; fs.c:222      ADD16 RP0,RP1
.org 0x21E6
    LDX R0,[RP0] ; fs.c:223      LDX R0,[RP0]
.org 0x21E8
    LDI R1,0x00 ; fs.c:224      LDI R1,0
.org 0x21EB
    LDI16 RP1,0x000C ; fs.c:225      LDI16 RP1,0x000C
.org 0x21EF
    CMP16 RP0,RP1 ; fs.c:226      CMP16 RP0,RP1
.org 0x21F1
    LDI16 RP0,0x0001 ; fs.c:227      LDI16 RP0,1
.org 0x21F5
    BNE +4 ; fs.c:228      BNE +4
.org 0x21F7
    LDI16 RP0,0x0000 ; fs.c:229      LDI16 RP0,0
.org 0x21FB
    OR R0,R1 ; fs.c:230      OR R0,R1
.org 0x21FD
    LDI16 RP0,0x0000 ; fs.c:231      LDI16 RP0,0
.org 0x2201
    BEQ +2 ; fs.c:232      BEQ +2
.org 0x2203
    INC16 RP0 ; fs.c:233      INC16 RP0
.org 0x2205
    JR +4 ; fs.c:234      JR L_20
.org 0x2207
    LDI16 RP0,0x0000 ; fs.c:236      LDI16 RP0,0
.org 0x220B
    OR R0,R1 ; fs.c:238      OR R0,R1
.org 0x220D
    LDI16 RP0,0x0000 ; fs.c:239      LDI16 RP0,0
.org 0x2211
    BEQ +2 ; fs.c:240      BEQ +2
.org 0x2213
    INC16 RP0 ; fs.c:241      INC16 RP0
.org 0x2215
    JR +4 ; fs.c:242      JR L_18
.org 0x2217
    LDI16 RP0,0x0001 ; fs.c:244      LDI16 RP0,1
.org 0x221B
    OR R0,R1 ; fs.c:246      OR R0,R1
.org 0x221D
    BEQ +7 ; fs.c:247      BEQ L_15
.org 0x221F
    LDI16 RP0,0x7201 ; fs.c:249      LDI16 RP0,0x7201
.org 0x2223
    JMP 0x2C07 ; fs.c:250      JMP L_1
.org 0x2226
    LDI16 RP0,0x0018 ; fs.c:253      LDI16 RP0,24
.org 0x222A
    ADD16 RP0,RP3 ; fs.c:254      ADD16 RP0,RP3
.org 0x222C
    PUSH16 RP0 ; fs.c:255      PUSH16 RP0
.org 0x222E
    LDI16 RP0,0x8022 ; fs.c:256      LDI16 RP0,c_736563746F72
.org 0x2232
    LDI16 RP1,0x01C6 ; fs.c:257      LDI16 RP1,0x01C6
.org 0x2236
    ADD16 RP0,RP1 ; fs.c:258      ADD16 RP0,RP1
.org 0x2238
    PUSH16 RP0 ; fs.c:259      PUSH16 RP0
.org 0x223A
    CALL 0x2C0E ; fs.c:260      CALL c_6765743332
.org 0x223D
    ADJSP +4 ; fs.c:261      ADJSP +4
.org 0x223F
    LDI16 RP0,0x0018 ; fs.c:262      LDI16 RP0,24
.org 0x2243
    ADD16 RP0,RP3 ; fs.c:263      ADD16 RP0,RP3
.org 0x2245
    LDI16 RP1,0x0004 ; fs.c:264      LDI16 RP1,4
.org 0x2249
    ADD16 RP1,RP3 ; fs.c:265      ADD16 RP1,RP3
.org 0x224B
    CALL 0x4AC8 ; fs.c:266      CALL __os_copy4
.org 0x224E
    LDI16 RP0,0x0018 ; fs.c:267      LDI16 RP0,24
.org 0x2252
    ADD16 RP0,RP3 ; fs.c:268      ADD16 RP0,RP3
.org 0x2254
    PUSH16 RP0 ; fs.c:269      PUSH16 RP0
.org 0x2256
    LDI16 RP0,0x8022 ; fs.c:270      LDI16 RP0,c_736563746F72
.org 0x225A
    LDI16 RP1,0x01CA ; fs.c:271      LDI16 RP1,0x01CA
.org 0x225E
    ADD16 RP0,RP1 ; fs.c:272      ADD16 RP0,RP1
.org 0x2260
    PUSH16 RP0 ; fs.c:273      PUSH16 RP0
.org 0x2262
    CALL 0x2C0E ; fs.c:274      CALL c_6765743332
.org 0x2265
    ADJSP +4 ; fs.c:275      ADJSP +4
.org 0x2267
    LDI16 RP0,0x0018 ; fs.c:276      LDI16 RP0,24
.org 0x226B
    ADD16 RP0,RP3 ; fs.c:277      ADD16 RP0,RP3
.org 0x226D
    LDI16 RP1,0x0010 ; fs.c:278      LDI16 RP1,16
.org 0x2271
    ADD16 RP1,RP3 ; fs.c:279      ADD16 RP1,RP3
.org 0x2273
    CALL 0x4AC8 ; fs.c:280      CALL __os_copy4
.org 0x2276
    LDI16 RP0,0x0004 ; fs.c:282      LDI16 RP0,4
.org 0x227A
    ADD16 RP0,RP3 ; fs.c:283      ADD16 RP0,RP3
.org 0x227C
    LDI16 RP1,0x0018 ; fs.c:284      LDI16 RP1,24
.org 0x2280
    ADD16 RP1,RP3 ; fs.c:285      ADD16 RP1,RP3
.org 0x2282
    CALL 0x4AC8 ; fs.c:286      CALL __os_copy4
.org 0x2285
    MOV16 RP0,RP1 ; fs.c:287      MOV16 RP0,RP1
.org 0x2287
    PUSH16 RP0 ; fs.c:288      PUSH16 RP0
.org 0x2289
    LDI16 RP0,0x0040 ; fs.c:289      LDI16 RP0,0x0040
.org 0x228D
    MOV16 RP2,RP0 ; fs.c:290      MOV16 RP2,RP0
.org 0x228F
    LDI16 RP0,0x001C ; fs.c:291      LDI16 RP0,28
.org 0x2293
    ADD16 RP0,RP3 ; fs.c:292      ADD16 RP0,RP3
.org 0x2295
    STX16 [RP0],RP2 ; fs.c:293      STX16 [RP0],RP2
.org 0x2297
    LDI16 RP1,0x0000 ; fs.c:294      LDI16 RP1,0
.org 0x229B
    TEST R5,R5 ; fs.c:295      TEST R5,R5
.org 0x229D
    BPL +4 ; fs.c:296      BPL +4
.org 0x229F
    LDI16 RP1,0xFFFF ; fs.c:297      LDI16 RP1,65535
.org 0x22A3
    STXI16 [RP0+2],RP1 ; fs.c:298      STXI16 [RP0+2],RP1
.org 0x22A6
    MOV16 RP1,RP0 ; fs.c:299      MOV16 RP1,RP0
.org 0x22A8
    POP16 RP0 ; fs.c:300      POP16 RP0
.org 0x22AA
    PUSH16 RP3 ; fs.c:301      PUSH16 RP3
.org 0x22AC
    LDXI16 RP2,[RP0+2] ; fs.c:302      LDXI16 RP2,[RP0+2]
.org 0x22AF
    LDXI16 RP3,[RP1+2] ; fs.c:303      LDXI16 RP3,[RP1+2]
.org 0x22B2
    CMP16 RP2,RP3 ; fs.c:304      CMP16 RP2,RP3
.org 0x22B4
    BLO +16 ; fs.c:305      BLO L_27
.org 0x22B6
    BNE +20 ; fs.c:306      BNE L_28
.org 0x22B8
    LDXI16 RP2,[RP0+0] ; fs.c:307      LDXI16 RP2,[RP0+0]
.org 0x22BB
    LDXI16 RP3,[RP1+0] ; fs.c:308      LDXI16 RP3,[RP1+0]
.org 0x22BE
    CMP16 RP2,RP3 ; fs.c:309      CMP16 RP2,RP3
.org 0x22C0
    BLO +4 ; fs.c:310      BLO L_27
.org 0x22C2
    BNE +8 ; fs.c:311      BNE L_28
.org 0x22C4
    JR +12 ; fs.c:312      JR L_29
.org 0x22C6
    LDI16 RP0,0x0001 ; fs.c:314      LDI16 RP0,1
.org 0x22CA
    JR +10 ; fs.c:315      JR L_30
.org 0x22CC
    LDI16 RP0,0x0000 ; fs.c:317      LDI16 RP0,0
.org 0x22D0
    JR +4 ; fs.c:318      JR L_30
.org 0x22D2
    LDI16 RP0,0x0000 ; fs.c:320      LDI16 RP0,0
.org 0x22D6
    POP16 RP3 ; fs.c:322      POP16 RP3
.org 0x22D8
    OR R0,R1 ; fs.c:323      OR R0,R1
.org 0x22DA
    BNE +98 ; fs.c:324      BNE L_25
.org 0x22DC
    LDI16 RP0,0x0004 ; fs.c:326      LDI16 RP0,4
.org 0x22E0
    ADD16 RP0,RP3 ; fs.c:327      ADD16 RP0,RP3
.org 0x22E2
    LDI16 RP1,0x0020 ; fs.c:328      LDI16 RP1,32
.org 0x22E6
    ADD16 RP1,RP3 ; fs.c:329      ADD16 RP1,RP3
.org 0x22E8
    CALL 0x4AC8 ; fs.c:330      CALL __os_copy4
.org 0x22EB
    MOV16 RP0,RP1 ; fs.c:331      MOV16 RP0,RP1
.org 0x22ED
    PUSH16 RP0 ; fs.c:332      PUSH16 RP0
.org 0x22EF
    LDI16 RP0,0x000C ; fs.c:333      LDI16 RP0,12
.org 0x22F3
    ADD16 RP0,RP3 ; fs.c:334      ADD16 RP0,RP3
.org 0x22F5
    LDI16 RP1,0x0024 ; fs.c:335      LDI16 RP1,36
.org 0x22F9
    ADD16 RP1,RP3 ; fs.c:336      ADD16 RP1,RP3
.org 0x22FB
    CALL 0x4AC8 ; fs.c:337      CALL __os_copy4
.org 0x22FE
    MOV16 RP0,RP1 ; fs.c:338      MOV16 RP0,RP1
.org 0x2300
    MOV16 RP1,RP0 ; fs.c:339      MOV16 RP1,RP0
.org 0x2302
    POP16 RP0 ; fs.c:340      POP16 RP0
.org 0x2304
    PUSH16 RP3 ; fs.c:341      PUSH16 RP3
.org 0x2306
    LDXI16 RP2,[RP0+2] ; fs.c:342      LDXI16 RP2,[RP0+2]
.org 0x2309
    LDXI16 RP3,[RP1+2] ; fs.c:343      LDXI16 RP3,[RP1+2]
.org 0x230C
    CMP16 RP2,RP3 ; fs.c:344      CMP16 RP2,RP3
.org 0x230E
    BLO +16 ; fs.c:345      BLO L_31
.org 0x2310
    BNE +20 ; fs.c:346      BNE L_32
.org 0x2312
    LDXI16 RP2,[RP0+0] ; fs.c:347      LDXI16 RP2,[RP0+0]
.org 0x2315
    LDXI16 RP3,[RP1+0] ; fs.c:348      LDXI16 RP3,[RP1+0]
.org 0x2318
    CMP16 RP2,RP3 ; fs.c:349      CMP16 RP2,RP3
.org 0x231A
    BLO +4 ; fs.c:350      BLO L_31
.org 0x231C
    BNE +8 ; fs.c:351      BNE L_32
.org 0x231E
    JR +12 ; fs.c:352      JR L_33
.org 0x2320
    LDI16 RP0,0x0000 ; fs.c:354      LDI16 RP0,0
.org 0x2324
    JR +10 ; fs.c:355      JR L_34
.org 0x2326
    LDI16 RP0,0x0001 ; fs.c:357      LDI16 RP0,1
.org 0x232A
    JR +4 ; fs.c:358      JR L_34
.org 0x232C
    LDI16 RP0,0x0001 ; fs.c:360      LDI16 RP0,1
.org 0x2330
    POP16 RP3 ; fs.c:362      POP16 RP3
.org 0x2332
    OR R0,R1 ; fs.c:363      OR R0,R1
.org 0x2334
    LDI16 RP0,0x0000 ; fs.c:364      LDI16 RP0,0
.org 0x2338
    BEQ +2 ; fs.c:365      BEQ +2
.org 0x233A
    INC16 RP0 ; fs.c:366      INC16 RP0
.org 0x233C
    JR +4 ; fs.c:367      JR L_26
.org 0x233E
    LDI16 RP0,0x0001 ; fs.c:369      LDI16 RP0,1
.org 0x2342
    OR R0,R1 ; fs.c:371      OR R0,R1
.org 0x2344
    BEQ +3 ; fs.c:372      BEQ +3
.org 0x2346
    JMP 0x23DC ; fs.c:373      JMP L_23
.org 0x2349
    LDI16 RP0,0x0010 ; fs.c:374      LDI16 RP0,16
.org 0x234D
    ADD16 RP0,RP3 ; fs.c:375      ADD16 RP0,RP3
.org 0x234F
    LDI16 RP1,0x0028 ; fs.c:376      LDI16 RP1,40
.org 0x2353
    ADD16 RP1,RP3 ; fs.c:377      ADD16 RP1,RP3
.org 0x2355
    CALL 0x4AC8 ; fs.c:378      CALL __os_copy4
.org 0x2358
    MOV16 RP0,RP1 ; fs.c:379      MOV16 RP0,RP1
.org 0x235A
    PUSH16 RP0 ; fs.c:380      PUSH16 RP0
.org 0x235C
    LDI16 RP0,0x000C ; fs.c:381      LDI16 RP0,12
.org 0x2360
    ADD16 RP0,RP3 ; fs.c:382      ADD16 RP0,RP3
.org 0x2362
    LDI16 RP1,0x002C ; fs.c:383      LDI16 RP1,44
.org 0x2366
    ADD16 RP1,RP3 ; fs.c:384      ADD16 RP1,RP3
.org 0x2368
    CALL 0x4AC8 ; fs.c:385      CALL __os_copy4
.org 0x236B
    MOV16 RP0,RP1 ; fs.c:386      MOV16 RP0,RP1
.org 0x236D
    PUSH16 RP0 ; fs.c:387      PUSH16 RP0
.org 0x236F
    LDI16 RP0,0x0004 ; fs.c:388      LDI16 RP0,4
.org 0x2373
    ADD16 RP0,RP3 ; fs.c:389      ADD16 RP0,RP3
.org 0x2375
    LDI16 RP1,0x0030 ; fs.c:390      LDI16 RP1,48
.org 0x2379
    ADD16 RP1,RP3 ; fs.c:391      ADD16 RP1,RP3
.org 0x237B
    CALL 0x4AC8 ; fs.c:392      CALL __os_copy4
.org 0x237E
    MOV16 RP0,RP1 ; fs.c:393      MOV16 RP0,RP1
.org 0x2380
    MOV16 RP1,RP0 ; fs.c:394      MOV16 RP1,RP0
.org 0x2382
    POP16 RP0 ; fs.c:395      POP16 RP0
.org 0x2384
    PUSH16 RP3 ; fs.c:396      PUSH16 RP3
.org 0x2386
    LDXI16 RP2,[RP0+0] ; fs.c:397      LDXI16 RP2,[RP0+0]
.org 0x2389
    LDXI16 RP3,[RP1+0] ; fs.c:398      LDXI16 RP3,[RP1+0]
.org 0x238C
    SUB16 RP2,RP3 ; fs.c:399      SUB16 RP2,RP3
.org 0x238E
    STXI16 [RP0+0],RP2 ; fs.c:400      STXI16 [RP0+0],RP2
.org 0x2391
    LDXI16 RP2,[RP0+2] ; fs.c:401      LDXI16 RP2,[RP0+2]
.org 0x2394
    LDXI16 RP3,[RP1+2] ; fs.c:402      LDXI16 RP3,[RP1+2]
.org 0x2397
    SBC16 RP2,RP3 ; fs.c:403      SBC16 RP2,RP3
.org 0x2399
    STXI16 [RP0+2],RP2 ; fs.c:404      STXI16 [RP0+2],RP2
.org 0x239C
    POP16 RP3 ; fs.c:405      POP16 RP3
.org 0x239E
    MOV16 RP1,RP0 ; fs.c:406      MOV16 RP1,RP0
.org 0x23A0
    POP16 RP0 ; fs.c:407      POP16 RP0
.org 0x23A2
    PUSH16 RP3 ; fs.c:408      PUSH16 RP3
.org 0x23A4
    LDXI16 RP2,[RP0+2] ; fs.c:409      LDXI16 RP2,[RP0+2]
.org 0x23A7
    LDXI16 RP3,[RP1+2] ; fs.c:410      LDXI16 RP3,[RP1+2]
.org 0x23AA
    CMP16 RP2,RP3 ; fs.c:411      CMP16 RP2,RP3
.org 0x23AC
    BLO +16 ; fs.c:412      BLO L_35
.org 0x23AE
    BNE +20 ; fs.c:413      BNE L_36
.org 0x23B0
    LDXI16 RP2,[RP0+0] ; fs.c:414      LDXI16 RP2,[RP0+0]
.org 0x23B3
    LDXI16 RP3,[RP1+0] ; fs.c:415      LDXI16 RP3,[RP1+0]
.org 0x23B6
    CMP16 RP2,RP3 ; fs.c:416      CMP16 RP2,RP3
.org 0x23B8
    BLO +4 ; fs.c:417      BLO L_35
.org 0x23BA
    BNE +8 ; fs.c:418      BNE L_36
.org 0x23BC
    JR +12 ; fs.c:419      JR L_37
.org 0x23BE
    LDI16 RP0,0x0000 ; fs.c:421      LDI16 RP0,0
.org 0x23C2
    JR +10 ; fs.c:422      JR L_38
.org 0x23C4
    LDI16 RP0,0x0001 ; fs.c:424      LDI16 RP0,1
.org 0x23C8
    JR +4 ; fs.c:425      JR L_38
.org 0x23CA
    LDI16 RP0,0x0000 ; fs.c:427      LDI16 RP0,0
.org 0x23CE
    POP16 RP3 ; fs.c:429      POP16 RP3
.org 0x23D0
    OR R0,R1 ; fs.c:430      OR R0,R1
.org 0x23D2
    LDI16 RP0,0x0000 ; fs.c:431      LDI16 RP0,0
.org 0x23D6
    BEQ +2 ; fs.c:432      BEQ +2
.org 0x23D8
    INC16 RP0 ; fs.c:433      INC16 RP0
.org 0x23DA
    JR +4 ; fs.c:434      JR L_24
.org 0x23DC
    LDI16 RP0,0x0001 ; fs.c:436      LDI16 RP0,1
.org 0x23E0
    OR R0,R1 ; fs.c:438      OR R0,R1
.org 0x23E2
    BEQ +7 ; fs.c:439      BEQ L_21
.org 0x23E4
    LDI16 RP0,0x7201 ; fs.c:441      LDI16 RP0,0x7201
.org 0x23E8
    JMP 0x2C07 ; fs.c:442      JMP L_1
.org 0x23EB
    LDI16 RP0,0x0004 ; fs.c:445      LDI16 RP0,4
.org 0x23EF
    ADD16 RP0,RP3 ; fs.c:446      ADD16 RP0,RP3
.org 0x23F1
    LDI16 RP1,0x0018 ; fs.c:447      LDI16 RP1,24
.org 0x23F5
    ADD16 RP1,RP3 ; fs.c:448      ADD16 RP1,RP3
.org 0x23F7
    CALL 0x4AC8 ; fs.c:449      CALL __os_copy4
.org 0x23FA
    MOV16 RP0,RP1 ; fs.c:450      MOV16 RP0,RP1
.org 0x23FC
    LDXI16 RP1,[RP0+0] ; fs.c:451      LDXI16 RP1,[RP0+0]
.org 0x23FF
    PUSH16 RP1 ; fs.c:452      PUSH16 RP1
.org 0x2401
    LDXI16 RP1,[RP0+2] ; fs.c:453      LDXI16 RP1,[RP0+2]
.org 0x2404
    PUSH16 RP1 ; fs.c:454      PUSH16 RP1
.org 0x2406
    LDI16 RP0,0x8022 ; fs.c:455      LDI16 RP0,c_736563746F72
.org 0x240A
    PUSH16 RP0 ; fs.c:456      PUSH16 RP0
.org 0x240C
    CALL 0x3114 ; fs.c:457      CALL c_726561645F736563746F72
.org 0x240F
    ADJSP +6 ; fs.c:458      ADJSP +6
.org 0x2411
    STXI16 [RP3+0],RP0 ; fs.c:459      STXI16 [RP3+0],RP0
.org 0x2414
    LDXI16 RP0,[RP3+0] ; fs.c:460      LDXI16 RP0,[RP3+0]
.org 0x2417
    OR R0,R1 ; fs.c:461      OR R0,R1
.org 0x2419
    BEQ +6 ; fs.c:462      BEQ L_39
.org 0x241B
    LDXI16 RP0,[RP3+0] ; fs.c:464      LDXI16 RP0,[RP3+0]
.org 0x241E
    JMP 0x2C07 ; fs.c:465      JMP L_1
.org 0x2421
    LDI16 RP0,0x8022 ; fs.c:468      LDI16 RP0,c_736563746F72
.org 0x2425
    LDI16 RP1,0x01FE ; fs.c:469      LDI16 RP1,0x01FE
.org 0x2429
    ADD16 RP0,RP1 ; fs.c:470      ADD16 RP0,RP1
.org 0x242B
    PUSH16 RP0 ; fs.c:471      PUSH16 RP0
.org 0x242D
    CALL 0x2DEF ; fs.c:472      CALL c_6765743136
.org 0x2430
    ADJSP +2 ; fs.c:473      ADJSP +2
.org 0x2432
    LDI16 RP1,0xAA55 ; fs.c:474      LDI16 RP1,0xAA55
.org 0x2436
    CMP16 RP0,RP1 ; fs.c:475      CMP16 RP0,RP1
.org 0x2438
    BNE +45 ; fs.c:476      BNE L_59
.org 0x243A
    LDI16 RP0,0x8022 ; fs.c:478      LDI16 RP0,c_736563746F72
.org 0x243E
    LDI16 RP1,0x000B ; fs.c:479      LDI16 RP1,0x000B
.org 0x2442
    ADD16 RP0,RP1 ; fs.c:480      ADD16 RP0,RP1
.org 0x2444
    PUSH16 RP0 ; fs.c:481      PUSH16 RP0
.org 0x2446
    CALL 0x2DEF ; fs.c:482      CALL c_6765743136
.org 0x2449
    ADJSP +2 ; fs.c:483      ADJSP +2
.org 0x244B
    LDI16 RP1,0x0200 ; fs.c:484      LDI16 RP1,0x0200
.org 0x244F
    CMP16 RP0,RP1 ; fs.c:485      CMP16 RP0,RP1
.org 0x2451
    LDI16 RP0,0x0001 ; fs.c:486      LDI16 RP0,1
.org 0x2455
    BNE +4 ; fs.c:487      BNE +4
.org 0x2457
    LDI16 RP0,0x0000 ; fs.c:488      LDI16 RP0,0
.org 0x245B
    OR R0,R1 ; fs.c:489      OR R0,R1
.org 0x245D
    LDI16 RP0,0x0000 ; fs.c:490      LDI16 RP0,0
.org 0x2461
    BEQ +2 ; fs.c:491      BEQ +2
.org 0x2463
    INC16 RP0 ; fs.c:492      INC16 RP0
.org 0x2465
    JR +4 ; fs.c:493      JR L_60
.org 0x2467
    LDI16 RP0,0x0001 ; fs.c:495      LDI16 RP0,1
.org 0x246B
    OR R0,R1 ; fs.c:497      OR R0,R1
.org 0x246D
    BNE +43 ; fs.c:498      BNE L_57
.org 0x246F
    LDI16 RP0,0x8022 ; fs.c:500      LDI16 RP0,c_736563746F72
.org 0x2473
    LDI16 RP1,0x000D ; fs.c:501      LDI16 RP1,0x000D
.org 0x2477
    ADD16 RP0,RP1 ; fs.c:502      ADD16 RP0,RP1
.org 0x2479
    LDX R0,[RP0] ; fs.c:503      LDX R0,[RP0]
.org 0x247B
    LDI R1,0x00 ; fs.c:504      LDI R1,0
.org 0x247E
    LDI16 RP1,0x0001 ; fs.c:505      LDI16 RP1,0x0001
.org 0x2482
    CMP16 RP0,RP1 ; fs.c:506      CMP16 RP0,RP1
.org 0x2484
    LDI16 RP0,0x0001 ; fs.c:507      LDI16 RP0,1
.org 0x2488
    BNE +4 ; fs.c:508      BNE +4
.org 0x248A
    LDI16 RP0,0x0000 ; fs.c:509      LDI16 RP0,0
.org 0x248E
    OR R0,R1 ; fs.c:510      OR R0,R1
.org 0x2490
    LDI16 RP0,0x0000 ; fs.c:511      LDI16 RP0,0
.org 0x2494
    BEQ +2 ; fs.c:512      BEQ +2
.org 0x2496
    INC16 RP0 ; fs.c:513      INC16 RP0
.org 0x2498
    JR +4 ; fs.c:514      JR L_58
.org 0x249A
    LDI16 RP0,0x0001 ; fs.c:516      LDI16 RP0,1
.org 0x249E
    OR R0,R1 ; fs.c:518      OR R0,R1
.org 0x24A0
    BNE +43 ; fs.c:519      BNE L_55
.org 0x24A2
    LDI16 RP0,0x8022 ; fs.c:521      LDI16 RP0,c_736563746F72
.org 0x24A6
    LDI16 RP1,0x0010 ; fs.c:522      LDI16 RP1,0x0010
.org 0x24AA
    ADD16 RP0,RP1 ; fs.c:523      ADD16 RP0,RP1
.org 0x24AC
    LDX R0,[RP0] ; fs.c:524      LDX R0,[RP0]
.org 0x24AE
    LDI R1,0x00 ; fs.c:525      LDI R1,0
.org 0x24B1
    LDI16 RP1,0x0002 ; fs.c:526      LDI16 RP1,0x0002
.org 0x24B5
    CMP16 RP0,RP1 ; fs.c:527      CMP16 RP0,RP1
.org 0x24B7
    LDI16 RP0,0x0001 ; fs.c:528      LDI16 RP0,1
.org 0x24BB
    BNE +4 ; fs.c:529      BNE +4
.org 0x24BD
    LDI16 RP0,0x0000 ; fs.c:530      LDI16 RP0,0
.org 0x24C1
    OR R0,R1 ; fs.c:531      OR R0,R1
.org 0x24C3
    LDI16 RP0,0x0000 ; fs.c:532      LDI16 RP0,0
.org 0x24C7
    BEQ +2 ; fs.c:533      BEQ +2
.org 0x24C9
    INC16 RP0 ; fs.c:534      INC16 RP0
.org 0x24CB
    JR +4 ; fs.c:535      JR L_56
.org 0x24CD
    LDI16 RP0,0x0001 ; fs.c:537      LDI16 RP0,1
.org 0x24D1
    OR R0,R1 ; fs.c:539      OR R0,R1
.org 0x24D3
    BNE +29 ; fs.c:540      BNE L_53
.org 0x24D5
    LDI16 RP0,0x8022 ; fs.c:542      LDI16 RP0,c_736563746F72
.org 0x24D9
    LDI16 RP1,0x0011 ; fs.c:543      LDI16 RP1,0x0011
.org 0x24DD
    ADD16 RP0,RP1 ; fs.c:544      ADD16 RP0,RP1
.org 0x24DF
    PUSH16 RP0 ; fs.c:545      PUSH16 RP0
.org 0x24E1
    CALL 0x2DEF ; fs.c:546      CALL c_6765743136
.org 0x24E4
    ADJSP +2 ; fs.c:547      ADJSP +2
.org 0x24E6
    OR R0,R1 ; fs.c:548      OR R0,R1
.org 0x24E8
    LDI16 RP0,0x0000 ; fs.c:549      LDI16 RP0,0
.org 0x24EC
    BEQ +2 ; fs.c:550      BEQ +2
.org 0x24EE
    INC16 RP0 ; fs.c:551      INC16 RP0
.org 0x24F0
    JR +4 ; fs.c:552      JR L_54
.org 0x24F2
    LDI16 RP0,0x0001 ; fs.c:554      LDI16 RP0,1
.org 0x24F6
    OR R0,R1 ; fs.c:556      OR R0,R1
.org 0x24F8
    BNE +29 ; fs.c:557      BNE L_51
.org 0x24FA
    LDI16 RP0,0x8022 ; fs.c:559      LDI16 RP0,c_736563746F72
.org 0x24FE
    LDI16 RP1,0x0013 ; fs.c:560      LDI16 RP1,0x0013
.org 0x2502
    ADD16 RP0,RP1 ; fs.c:561      ADD16 RP0,RP1
.org 0x2504
    PUSH16 RP0 ; fs.c:562      PUSH16 RP0
.org 0x2506
    CALL 0x2DEF ; fs.c:563      CALL c_6765743136
.org 0x2509
    ADJSP +2 ; fs.c:564      ADJSP +2
.org 0x250B
    OR R0,R1 ; fs.c:565      OR R0,R1
.org 0x250D
    LDI16 RP0,0x0000 ; fs.c:566      LDI16 RP0,0
.org 0x2511
    BEQ +2 ; fs.c:567      BEQ +2
.org 0x2513
    INC16 RP0 ; fs.c:568      INC16 RP0
.org 0x2515
    JR +4 ; fs.c:569      JR L_52
.org 0x2517
    LDI16 RP0,0x0001 ; fs.c:571      LDI16 RP0,1
.org 0x251B
    OR R0,R1 ; fs.c:573      OR R0,R1
.org 0x251D
    BNE +29 ; fs.c:574      BNE L_49
.org 0x251F
    LDI16 RP0,0x8022 ; fs.c:576      LDI16 RP0,c_736563746F72
.org 0x2523
    LDI16 RP1,0x0016 ; fs.c:577      LDI16 RP1,0x0016
.org 0x2527
    ADD16 RP0,RP1 ; fs.c:578      ADD16 RP0,RP1
.org 0x2529
    PUSH16 RP0 ; fs.c:579      PUSH16 RP0
.org 0x252B
    CALL 0x2DEF ; fs.c:580      CALL c_6765743136
.org 0x252E
    ADJSP +2 ; fs.c:581      ADJSP +2
.org 0x2530
    OR R0,R1 ; fs.c:582      OR R0,R1
.org 0x2532
    LDI16 RP0,0x0000 ; fs.c:583      LDI16 RP0,0
.org 0x2536
    BEQ +2 ; fs.c:584      BEQ +2
.org 0x2538
    INC16 RP0 ; fs.c:585      INC16 RP0
.org 0x253A
    JR +4 ; fs.c:586      JR L_50
.org 0x253C
    LDI16 RP0,0x0001 ; fs.c:588      LDI16 RP0,1
.org 0x2540
    OR R0,R1 ; fs.c:590      OR R0,R1
.org 0x2542
    BNE +29 ; fs.c:591      BNE L_47
.org 0x2544
    LDI16 RP0,0x8022 ; fs.c:593      LDI16 RP0,c_736563746F72
.org 0x2548
    LDI16 RP1,0x002A ; fs.c:594      LDI16 RP1,0x002A
.org 0x254C
    ADD16 RP0,RP1 ; fs.c:595      ADD16 RP0,RP1
.org 0x254E
    PUSH16 RP0 ; fs.c:596      PUSH16 RP0
.org 0x2550
    CALL 0x2DEF ; fs.c:597      CALL c_6765743136
.org 0x2553
    ADJSP +2 ; fs.c:598      ADJSP +2
.org 0x2555
    OR R0,R1 ; fs.c:599      OR R0,R1
.org 0x2557
    LDI16 RP0,0x0000 ; fs.c:600      LDI16 RP0,0
.org 0x255B
    BEQ +2 ; fs.c:601      BEQ +2
.org 0x255D
    INC16 RP0 ; fs.c:602      INC16 RP0
.org 0x255F
    JR +4 ; fs.c:603      JR L_48
.org 0x2561
    LDI16 RP0,0x0001 ; fs.c:605      LDI16 RP0,1
.org 0x2565
    OR R0,R1 ; fs.c:607      OR R0,R1
.org 0x2567
    BNE +35 ; fs.c:608      BNE L_45
.org 0x2569
    LDI16 RP0,0x8022 ; fs.c:610      LDI16 RP0,c_736563746F72
.org 0x256D
    LDI16 RP1,0x0028 ; fs.c:611      LDI16 RP1,0x0028
.org 0x2571
    ADD16 RP0,RP1 ; fs.c:612      ADD16 RP0,RP1
.org 0x2573
    PUSH16 RP0 ; fs.c:613      PUSH16 RP0
.org 0x2575
    CALL 0x2DEF ; fs.c:614      CALL c_6765743136
.org 0x2578
    ADJSP +2 ; fs.c:615      ADJSP +2
.org 0x257A
    ANDI R0,0x80 ; fs.c:616      ANDI R0,128
.org 0x257D
    LDI R1,0x00 ; fs.c:617      LDI R1,0
.org 0x2580
    OR R0,R1 ; fs.c:618      OR R0,R1
.org 0x2582
    LDI16 RP0,0x0000 ; fs.c:619      LDI16 RP0,0
.org 0x2586
    BEQ +2 ; fs.c:620      BEQ +2
.org 0x2588
    INC16 RP0 ; fs.c:621      INC16 RP0
.org 0x258A
    JR +4 ; fs.c:622      JR L_46
.org 0x258C
    LDI16 RP0,0x0001 ; fs.c:624      LDI16 RP0,1
.org 0x2590
    OR R0,R1 ; fs.c:626      OR R0,R1
.org 0x2592
    BEQ +3 ; fs.c:627      BEQ +3
.org 0x2594
    JMP 0x2613 ; fs.c:628      JMP L_43
.org 0x2597
    LDI16 RP0,0x0018 ; fs.c:629      LDI16 RP0,24
.org 0x259B
    ADD16 RP0,RP3 ; fs.c:630      ADD16 RP0,RP3
.org 0x259D
    PUSH16 RP0 ; fs.c:631      PUSH16 RP0
.org 0x259F
    LDI16 RP0,0x8022 ; fs.c:632      LDI16 RP0,c_736563746F72
.org 0x25A3
    LDI16 RP1,0x002C ; fs.c:633      LDI16 RP1,0x002C
.org 0x25A7
    ADD16 RP0,RP1 ; fs.c:634      ADD16 RP0,RP1
.org 0x25A9
    PUSH16 RP0 ; fs.c:635      PUSH16 RP0
.org 0x25AB
    CALL 0x2C0E ; fs.c:636      CALL c_6765743332
.org 0x25AE
    ADJSP +4 ; fs.c:637      ADJSP +4
.org 0x25B0
    LDI16 RP0,0x0018 ; fs.c:638      LDI16 RP0,24
.org 0x25B4
    ADD16 RP0,RP3 ; fs.c:639      ADD16 RP0,RP3
.org 0x25B6
    PUSH16 RP0 ; fs.c:640      PUSH16 RP0
.org 0x25B8
    LDI16 RP0,0x0002 ; fs.c:641      LDI16 RP0,0x0002
.org 0x25BC
    MOV16 RP2,RP0 ; fs.c:642      MOV16 RP2,RP0
.org 0x25BE
    LDI16 RP0,0x001C ; fs.c:643      LDI16 RP0,28
.org 0x25C2
    ADD16 RP0,RP3 ; fs.c:644      ADD16 RP0,RP3
.org 0x25C4
    STX16 [RP0],RP2 ; fs.c:645      STX16 [RP0],RP2
.org 0x25C6
    LDI16 RP1,0x0000 ; fs.c:646      LDI16 RP1,0
.org 0x25CA
    TEST R5,R5 ; fs.c:647      TEST R5,R5
.org 0x25CC
    BPL +4 ; fs.c:648      BPL +4
.org 0x25CE
    LDI16 RP1,0xFFFF ; fs.c:649      LDI16 RP1,65535
.org 0x25D2
    STXI16 [RP0+2],RP1 ; fs.c:650      STXI16 [RP0+2],RP1
.org 0x25D5
    MOV16 RP1,RP0 ; fs.c:651      MOV16 RP1,RP0
.org 0x25D7
    POP16 RP0 ; fs.c:652      POP16 RP0
.org 0x25D9
    PUSH16 RP3 ; fs.c:653      PUSH16 RP3
.org 0x25DB
    LDXI16 RP2,[RP0+2] ; fs.c:654      LDXI16 RP2,[RP0+2]
.org 0x25DE
    LDXI16 RP3,[RP1+2] ; fs.c:655      LDXI16 RP3,[RP1+2]
.org 0x25E1
    CMP16 RP2,RP3 ; fs.c:656      CMP16 RP2,RP3
.org 0x25E3
    BLO +16 ; fs.c:657      BLO L_61
.org 0x25E5
    BNE +20 ; fs.c:658      BNE L_62
.org 0x25E7
    LDXI16 RP2,[RP0+0] ; fs.c:659      LDXI16 RP2,[RP0+0]
.org 0x25EA
    LDXI16 RP3,[RP1+0] ; fs.c:660      LDXI16 RP3,[RP1+0]
.org 0x25ED
    CMP16 RP2,RP3 ; fs.c:661      CMP16 RP2,RP3
.org 0x25EF
    BLO +4 ; fs.c:662      BLO L_61
.org 0x25F1
    BNE +8 ; fs.c:663      BNE L_62
.org 0x25F3
    JR +12 ; fs.c:664      JR L_63
.org 0x25F5
    LDI16 RP0,0x0001 ; fs.c:666      LDI16 RP0,1
.org 0x25F9
    JR +10 ; fs.c:667      JR L_64
.org 0x25FB
    LDI16 RP0,0x0001 ; fs.c:669      LDI16 RP0,1
.org 0x25FF
    JR +4 ; fs.c:670      JR L_64
.org 0x2601
    LDI16 RP0,0x0000 ; fs.c:672      LDI16 RP0,0
.org 0x2605
    POP16 RP3 ; fs.c:674      POP16 RP3
.org 0x2607
    OR R0,R1 ; fs.c:675      OR R0,R1
.org 0x2609
    LDI16 RP0,0x0000 ; fs.c:676      LDI16 RP0,0
.org 0x260D
    BEQ +2 ; fs.c:677      BEQ +2
.org 0x260F
    INC16 RP0 ; fs.c:678      INC16 RP0
.org 0x2611
    JR +4 ; fs.c:679      JR L_44
.org 0x2613
    LDI16 RP0,0x0001 ; fs.c:681      LDI16 RP0,1
.org 0x2617
    OR R0,R1 ; fs.c:683      OR R0,R1
.org 0x2619
    BEQ +7 ; fs.c:684      BEQ L_41
.org 0x261B
    LDI16 RP0,0x7201 ; fs.c:686      LDI16 RP0,0x7201
.org 0x261F
    JMP 0x2C07 ; fs.c:687      JMP L_1
.org 0x2622
    LDI16 RP0,0x8022 ; fs.c:690      LDI16 RP0,c_736563746F72
.org 0x2626
    LDI16 RP1,0x000E ; fs.c:691      LDI16 RP1,0x000E
.org 0x262A
    ADD16 RP0,RP1 ; fs.c:692      ADD16 RP0,RP1
.org 0x262C
    PUSH16 RP0 ; fs.c:693      PUSH16 RP0
.org 0x262E
    CALL 0x2DEF ; fs.c:694      CALL c_6765743136
.org 0x2631
    ADJSP +2 ; fs.c:695      ADJSP +2
.org 0x2633
    STXI16 [RP3+2],RP0 ; fs.c:696      STXI16 [RP3+2],RP0
.org 0x2636
    LDI16 RP0,0x0018 ; fs.c:697      LDI16 RP0,24
.org 0x263A
    ADD16 RP0,RP3 ; fs.c:698      ADD16 RP0,RP3
.org 0x263C
    PUSH16 RP0 ; fs.c:699      PUSH16 RP0
.org 0x263E
    LDI16 RP0,0x8022 ; fs.c:700      LDI16 RP0,c_736563746F72
.org 0x2642
    LDI16 RP1,0x0024 ; fs.c:701      LDI16 RP1,0x0024
.org 0x2646
    ADD16 RP0,RP1 ; fs.c:702      ADD16 RP0,RP1
.org 0x2648
    PUSH16 RP0 ; fs.c:703      PUSH16 RP0
.org 0x264A
    CALL 0x2C0E ; fs.c:704      CALL c_6765743332
.org 0x264D
    ADJSP +4 ; fs.c:705      ADJSP +4
.org 0x264F
    LDI16 RP0,0x0018 ; fs.c:706      LDI16 RP0,24
.org 0x2653
    ADD16 RP0,RP3 ; fs.c:707      ADD16 RP0,RP3
.org 0x2655
    LDI16 RP1,0x842F ; fs.c:708      LDI16 RP1,c_6661745F73697A65+0
.org 0x2659
    CALL 0x4AC8 ; fs.c:709      CALL __os_copy4
.org 0x265C
    LDI16 RP0,0x0018 ; fs.c:710      LDI16 RP0,24
.org 0x2660
    ADD16 RP0,RP3 ; fs.c:711      ADD16 RP0,RP3
.org 0x2662
    PUSH16 RP0 ; fs.c:712      PUSH16 RP0
.org 0x2664
    LDI16 RP0,0x8022 ; fs.c:713      LDI16 RP0,c_736563746F72
.org 0x2668
    LDI16 RP1,0x0020 ; fs.c:714      LDI16 RP1,0x0020
.org 0x266C
    ADD16 RP0,RP1 ; fs.c:715      ADD16 RP0,RP1
.org 0x266E
    PUSH16 RP0 ; fs.c:716      PUSH16 RP0
.org 0x2670
    CALL 0x2C0E ; fs.c:717      CALL c_6765743332
.org 0x2673
    ADJSP +4 ; fs.c:718      ADJSP +4
.org 0x2675
    LDI16 RP0,0x0018 ; fs.c:719      LDI16 RP0,24
.org 0x2679
    ADD16 RP0,RP3 ; fs.c:720      ADD16 RP0,RP3
.org 0x267B
    LDI16 RP1,0x0008 ; fs.c:721      LDI16 RP1,8
.org 0x267F
    ADD16 RP1,RP3 ; fs.c:722      ADD16 RP1,RP3
.org 0x2681
    CALL 0x4AC8 ; fs.c:723      CALL __os_copy4
.org 0x2684
    LDXI16 RP0,[RP3+2] ; fs.c:725      LDXI16 RP0,[RP3+2]
.org 0x2687
    LDI16 RP1,0x0008 ; fs.c:726      LDI16 RP1,0x0008
.org 0x268B
    CMP16 RP0,RP1 ; fs.c:727      CMP16 RP0,RP1
.org 0x268D
    BLO +54 ; fs.c:728      BLO L_71
.org 0x268F
    LDI16 RP0,0x842F ; fs.c:730      LDI16 RP0,c_6661745F73697A65
.org 0x2693
    LDI16 RP1,0x0018 ; fs.c:731      LDI16 RP1,24
.org 0x2697
    ADD16 RP1,RP3 ; fs.c:732      ADD16 RP1,RP3
.org 0x2699
    CALL 0x4AC8 ; fs.c:733      CALL __os_copy4
.org 0x269C
    MOV16 RP0,RP1 ; fs.c:734      MOV16 RP0,RP1
.org 0x269E
    LDI R4,0x00 ; fs.c:735      LDI R4,0
.org 0x26A1
    LDXI16 RP1,[RP0+0] ; fs.c:736      LDXI16 RP1,[RP0+0]
.org 0x26A4
    OR R4,R2 ; fs.c:737      OR R4,R2
.org 0x26A6
    OR R4,R3 ; fs.c:738      OR R4,R3
.org 0x26A8
    LDXI16 RP1,[RP0+2] ; fs.c:739      LDXI16 RP1,[RP0+2]
.org 0x26AB
    OR R4,R2 ; fs.c:740      OR R4,R2
.org 0x26AD
    OR R4,R3 ; fs.c:741      OR R4,R3
.org 0x26AF
    TEST R4,R4 ; fs.c:742      TEST R4,R4
.org 0x26B1
    LDI16 RP0,0x0000 ; fs.c:743      LDI16 RP0,0
.org 0x26B5
    BNE +2 ; fs.c:744      BNE +2
.org 0x26B7
    INC16 RP0 ; fs.c:745      INC16 RP0
.org 0x26B9
    OR R0,R1 ; fs.c:746      OR R0,R1
.org 0x26BB
    LDI16 RP0,0x0000 ; fs.c:747      LDI16 RP0,0
.org 0x26BF
    BEQ +2 ; fs.c:748      BEQ +2
.org 0x26C1
    INC16 RP0 ; fs.c:749      INC16 RP0
.org 0x26C3
    JR +4 ; fs.c:750      JR L_72
.org 0x26C5
    LDI16 RP0,0x0001 ; fs.c:752      LDI16 RP0,1
.org 0x26C9
    OR R0,R1 ; fs.c:754      OR R0,R1
.org 0x26CB
    BNE +100 ; fs.c:755      BNE L_69
.org 0x26CD
    LDI16 RP0,0x842F ; fs.c:757      LDI16 RP0,c_6661745F73697A65
.org 0x26D1
    LDI16 RP1,0x001C ; fs.c:758      LDI16 RP1,28
.org 0x26D5
    ADD16 RP1,RP3 ; fs.c:759      ADD16 RP1,RP3
.org 0x26D7
    CALL 0x4AC8 ; fs.c:760      CALL __os_copy4
.org 0x26DA
    MOV16 RP0,RP1 ; fs.c:761      MOV16 RP0,RP1
.org 0x26DC
    PUSH16 RP0 ; fs.c:762      PUSH16 RP0
.org 0x26DE
    LDI16 RP0,0x8000 ; fs.c:763      LDI16 RP0,0x8000
.org 0x26E2
    MOV16 RP2,RP0 ; fs.c:764      MOV16 RP2,RP0
.org 0x26E4
    LDI16 RP0,0x0020 ; fs.c:765      LDI16 RP0,32
.org 0x26E8
    ADD16 RP0,RP3 ; fs.c:766      ADD16 RP0,RP3
.org 0x26EA
    STX16 [RP0],RP2 ; fs.c:767      STX16 [RP0],RP2
.org 0x26EC
    LDI16 RP1,0x0000 ; fs.c:768      LDI16 RP1,0
.org 0x26F0
    STXI16 [RP0+2],RP1 ; fs.c:769      STXI16 [RP0+2],RP1
.org 0x26F3
    MOV16 RP1,RP0 ; fs.c:770      MOV16 RP1,RP0
.org 0x26F5
    POP16 RP0 ; fs.c:771      POP16 RP0
.org 0x26F7
    PUSH16 RP3 ; fs.c:772      PUSH16 RP3
.org 0x26F9
    LDXI16 RP2,[RP0+2] ; fs.c:773      LDXI16 RP2,[RP0+2]
.org 0x26FC
    LDXI16 RP3,[RP1+2] ; fs.c:774      LDXI16 RP3,[RP1+2]
.org 0x26FF
    CMP16 RP2,RP3 ; fs.c:775      CMP16 RP2,RP3
.org 0x2701
    BLO +16 ; fs.c:776      BLO L_73
.org 0x2703
    BNE +20 ; fs.c:777      BNE L_74
.org 0x2705
    LDXI16 RP2,[RP0+0] ; fs.c:778      LDXI16 RP2,[RP0+0]
.org 0x2708
    LDXI16 RP3,[RP1+0] ; fs.c:779      LDXI16 RP3,[RP1+0]
.org 0x270B
    CMP16 RP2,RP3 ; fs.c:780      CMP16 RP2,RP3
.org 0x270D
    BLO +4 ; fs.c:781      BLO L_73
.org 0x270F
    BNE +8 ; fs.c:782      BNE L_74
.org 0x2711
    JR +12 ; fs.c:783      JR L_75
.org 0x2713
    LDI16 RP0,0x0000 ; fs.c:785      LDI16 RP0,0
.org 0x2717
    JR +10 ; fs.c:786      JR L_76
.org 0x2719
    LDI16 RP0,0x0001 ; fs.c:788      LDI16 RP0,1
.org 0x271D
    JR +4 ; fs.c:789      JR L_76
.org 0x271F
    LDI16 RP0,0x0000 ; fs.c:791      LDI16 RP0,0
.org 0x2723
    POP16 RP3 ; fs.c:793      POP16 RP3
.org 0x2725
    OR R0,R1 ; fs.c:794      OR R0,R1
.org 0x2727
    LDI16 RP0,0x0000 ; fs.c:795      LDI16 RP0,0
.org 0x272B
    BEQ +2 ; fs.c:796      BEQ +2
.org 0x272D
    INC16 RP0 ; fs.c:797      INC16 RP0
.org 0x272F
    JR +4 ; fs.c:798      JR L_70
.org 0x2731
    LDI16 RP0,0x0001 ; fs.c:800      LDI16 RP0,1
.org 0x2735
    OR R0,R1 ; fs.c:802      OR R0,R1
.org 0x2737
    BNE +98 ; fs.c:803      BNE L_67
.org 0x2739
    LDI16 RP0,0x0008 ; fs.c:805      LDI16 RP0,8
.org 0x273D
    ADD16 RP0,RP3 ; fs.c:806      ADD16 RP0,RP3
.org 0x273F
    LDI16 RP1,0x0024 ; fs.c:807      LDI16 RP1,36
.org 0x2743
    ADD16 RP1,RP3 ; fs.c:808      ADD16 RP1,RP3
.org 0x2745
    CALL 0x4AC8 ; fs.c:809      CALL __os_copy4
.org 0x2748
    MOV16 RP0,RP1 ; fs.c:810      MOV16 RP0,RP1
.org 0x274A
    PUSH16 RP0 ; fs.c:811      PUSH16 RP0
.org 0x274C
    LDI16 RP0,0x0010 ; fs.c:812      LDI16 RP0,16
.org 0x2750
    ADD16 RP0,RP3 ; fs.c:813      ADD16 RP0,RP3
.org 0x2752
    LDI16 RP1,0x0028 ; fs.c:814      LDI16 RP1,40
.org 0x2756
    ADD16 RP1,RP3 ; fs.c:815      ADD16 RP1,RP3
.org 0x2758
    CALL 0x4AC8 ; fs.c:816      CALL __os_copy4
.org 0x275B
    MOV16 RP0,RP1 ; fs.c:817      MOV16 RP0,RP1
.org 0x275D
    MOV16 RP1,RP0 ; fs.c:818      MOV16 RP1,RP0
.org 0x275F
    POP16 RP0 ; fs.c:819      POP16 RP0
.org 0x2761
    PUSH16 RP3 ; fs.c:820      PUSH16 RP3
.org 0x2763
    LDXI16 RP2,[RP0+2] ; fs.c:821      LDXI16 RP2,[RP0+2]
.org 0x2766
    LDXI16 RP3,[RP1+2] ; fs.c:822      LDXI16 RP3,[RP1+2]
.org 0x2769
    CMP16 RP2,RP3 ; fs.c:823      CMP16 RP2,RP3
.org 0x276B
    BLO +16 ; fs.c:824      BLO L_77
.org 0x276D
    BNE +20 ; fs.c:825      BNE L_78
.org 0x276F
    LDXI16 RP2,[RP0+0] ; fs.c:826      LDXI16 RP2,[RP0+0]
.org 0x2772
    LDXI16 RP3,[RP1+0] ; fs.c:827      LDXI16 RP3,[RP1+0]
.org 0x2775
    CMP16 RP2,RP3 ; fs.c:828      CMP16 RP2,RP3
.org 0x2777
    BLO +4 ; fs.c:829      BLO L_77
.org 0x2779
    BNE +8 ; fs.c:830      BNE L_78
.org 0x277B
    JR +12 ; fs.c:831      JR L_79
.org 0x277D
    LDI16 RP0,0x0000 ; fs.c:833      LDI16 RP0,0
.org 0x2781
    JR +10 ; fs.c:834      JR L_80
.org 0x2783
    LDI16 RP0,0x0001 ; fs.c:836      LDI16 RP0,1
.org 0x2787
    JR +4 ; fs.c:837      JR L_80
.org 0x2789
    LDI16 RP0,0x0000 ; fs.c:839      LDI16 RP0,0
.org 0x278D
    POP16 RP3 ; fs.c:841      POP16 RP3
.org 0x278F
    OR R0,R1 ; fs.c:842      OR R0,R1
.org 0x2791
    LDI16 RP0,0x0000 ; fs.c:843      LDI16 RP0,0
.org 0x2795
    BEQ +2 ; fs.c:844      BEQ +2
.org 0x2797
    INC16 RP0 ; fs.c:845      INC16 RP0
.org 0x2799
    JR +4 ; fs.c:846      JR L_68
.org 0x279B
    LDI16 RP0,0x0001 ; fs.c:848      LDI16 RP0,1
.org 0x279F
    OR R0,R1 ; fs.c:850      OR R0,R1
.org 0x27A1
    BEQ +7 ; fs.c:851      BEQ L_65
.org 0x27A3
    LDI16 RP0,0x7201 ; fs.c:853      LDI16 RP0,0x7201
.org 0x27A7
    JMP 0x2C07 ; fs.c:854      JMP L_1
.org 0x27AA
    LDXI16 RP0,[RP3+2] ; fs.c:857      LDXI16 RP0,[RP3+2]
.org 0x27AD
    MOV16 RP2,RP0 ; fs.c:858      MOV16 RP2,RP0
.org 0x27AF
    LDI16 RP0,0x0018 ; fs.c:859      LDI16 RP0,24
.org 0x27B3
    ADD16 RP0,RP3 ; fs.c:860      ADD16 RP0,RP3
.org 0x27B5
    STX16 [RP0],RP2 ; fs.c:861      STX16 [RP0],RP2
.org 0x27B7
    LDI16 RP1,0x0000 ; fs.c:862      LDI16 RP1,0
.org 0x27BB
    STXI16 [RP0+2],RP1 ; fs.c:863      STXI16 [RP0+2],RP1
.org 0x27BE
    PUSH16 RP0 ; fs.c:864      PUSH16 RP0
.org 0x27C0
    LDI16 RP0,0x842F ; fs.c:865      LDI16 RP0,c_6661745F73697A65
.org 0x27C4
    LDI16 RP1,0x001C ; fs.c:866      LDI16 RP1,28
.org 0x27C8
    ADD16 RP1,RP3 ; fs.c:867      ADD16 RP1,RP3
.org 0x27CA
    CALL 0x4AC8 ; fs.c:868      CALL __os_copy4
.org 0x27CD
    MOV16 RP0,RP1 ; fs.c:869      MOV16 RP0,RP1
.org 0x27CF
    MOV16 RP1,RP0 ; fs.c:870      MOV16 RP1,RP0
.org 0x27D1
    POP16 RP0 ; fs.c:871      POP16 RP0
.org 0x27D3
    PUSH16 RP3 ; fs.c:872      PUSH16 RP3
.org 0x27D5
    LDXI16 RP2,[RP0+0] ; fs.c:873      LDXI16 RP2,[RP0+0]
.org 0x27D8
    LDXI16 RP3,[RP1+0] ; fs.c:874      LDXI16 RP3,[RP1+0]
.org 0x27DB
    ADD16 RP2,RP3 ; fs.c:875      ADD16 RP2,RP3
.org 0x27DD
    STXI16 [RP0+0],RP2 ; fs.c:876      STXI16 [RP0+0],RP2
.org 0x27E0
    LDXI16 RP2,[RP0+2] ; fs.c:877      LDXI16 RP2,[RP0+2]
.org 0x27E3
    LDXI16 RP3,[RP1+2] ; fs.c:878      LDXI16 RP3,[RP1+2]
.org 0x27E6
    ADC16 RP2,RP3 ; fs.c:879      ADC16 RP2,RP3
.org 0x27E8
    STXI16 [RP0+2],RP2 ; fs.c:880      STXI16 [RP0+2],RP2
.org 0x27EB
    POP16 RP3 ; fs.c:881      POP16 RP3
.org 0x27ED
    PUSH16 RP0 ; fs.c:882      PUSH16 RP0
.org 0x27EF
    LDI16 RP0,0x842F ; fs.c:883      LDI16 RP0,c_6661745F73697A65
.org 0x27F3
    LDI16 RP1,0x0020 ; fs.c:884      LDI16 RP1,32
.org 0x27F7
    ADD16 RP1,RP3 ; fs.c:885      ADD16 RP1,RP3
.org 0x27F9
    CALL 0x4AC8 ; fs.c:886      CALL __os_copy4
.org 0x27FC
    MOV16 RP0,RP1 ; fs.c:887      MOV16 RP0,RP1
.org 0x27FE
    MOV16 RP1,RP0 ; fs.c:888      MOV16 RP1,RP0
.org 0x2800
    POP16 RP0 ; fs.c:889      POP16 RP0
.org 0x2802
    PUSH16 RP3 ; fs.c:890      PUSH16 RP3
.org 0x2804
    LDXI16 RP2,[RP0+0] ; fs.c:891      LDXI16 RP2,[RP0+0]
.org 0x2807
    LDXI16 RP3,[RP1+0] ; fs.c:892      LDXI16 RP3,[RP1+0]
.org 0x280A
    ADD16 RP2,RP3 ; fs.c:893      ADD16 RP2,RP3
.org 0x280C
    STXI16 [RP0+0],RP2 ; fs.c:894      STXI16 [RP0+0],RP2
.org 0x280F
    LDXI16 RP2,[RP0+2] ; fs.c:895      LDXI16 RP2,[RP0+2]
.org 0x2812
    LDXI16 RP3,[RP1+2] ; fs.c:896      LDXI16 RP3,[RP1+2]
.org 0x2815
    ADC16 RP2,RP3 ; fs.c:897      ADC16 RP2,RP3
.org 0x2817
    STXI16 [RP0+2],RP2 ; fs.c:898      STXI16 [RP0+2],RP2
.org 0x281A
    POP16 RP3 ; fs.c:899      POP16 RP3
.org 0x281C
    LDI16 RP1,0x0014 ; fs.c:900      LDI16 RP1,20
.org 0x2820
    ADD16 RP1,RP3 ; fs.c:901      ADD16 RP1,RP3
.org 0x2822
    CALL 0x4AC8 ; fs.c:902      CALL __os_copy4
.org 0x2825
    LDI16 RP0,0x0008 ; fs.c:904      LDI16 RP0,8
.org 0x2829
    ADD16 RP0,RP3 ; fs.c:905      ADD16 RP0,RP3
.org 0x282B
    LDI16 RP1,0x0018 ; fs.c:906      LDI16 RP1,24
.org 0x282F
    ADD16 RP1,RP3 ; fs.c:907      ADD16 RP1,RP3
.org 0x2831
    CALL 0x4AC8 ; fs.c:908      CALL __os_copy4
.org 0x2834
    MOV16 RP0,RP1 ; fs.c:909      MOV16 RP0,RP1
.org 0x2836
    PUSH16 RP0 ; fs.c:910      PUSH16 RP0
.org 0x2838
    LDI16 RP0,0x0014 ; fs.c:911      LDI16 RP0,20
.org 0x283C
    ADD16 RP0,RP3 ; fs.c:912      ADD16 RP0,RP3
.org 0x283E
    LDI16 RP1,0x001C ; fs.c:913      LDI16 RP1,28
.org 0x2842
    ADD16 RP1,RP3 ; fs.c:914      ADD16 RP1,RP3
.org 0x2844
    CALL 0x4AC8 ; fs.c:915      CALL __os_copy4
.org 0x2847
    MOV16 RP0,RP1 ; fs.c:916      MOV16 RP0,RP1
.org 0x2849
    MOV16 RP1,RP0 ; fs.c:917      MOV16 RP1,RP0
.org 0x284B
    POP16 RP0 ; fs.c:918      POP16 RP0
.org 0x284D
    PUSH16 RP3 ; fs.c:919      PUSH16 RP3
.org 0x284F
    LDXI16 RP2,[RP0+2] ; fs.c:920      LDXI16 RP2,[RP0+2]
.org 0x2852
    LDXI16 RP3,[RP1+2] ; fs.c:921      LDXI16 RP3,[RP1+2]
.org 0x2855
    CMP16 RP2,RP3 ; fs.c:922      CMP16 RP2,RP3
.org 0x2857
    BLO +16 ; fs.c:923      BLO L_87
.org 0x2859
    BNE +20 ; fs.c:924      BNE L_88
.org 0x285B
    LDXI16 RP2,[RP0+0] ; fs.c:925      LDXI16 RP2,[RP0+0]
.org 0x285E
    LDXI16 RP3,[RP1+0] ; fs.c:926      LDXI16 RP3,[RP1+0]
.org 0x2861
    CMP16 RP2,RP3 ; fs.c:927      CMP16 RP2,RP3
.org 0x2863
    BLO +4 ; fs.c:928      BLO L_87
.org 0x2865
    BNE +8 ; fs.c:929      BNE L_88
.org 0x2867
    JR +12 ; fs.c:930      JR L_89
.org 0x2869
    LDI16 RP0,0x0001 ; fs.c:932      LDI16 RP0,1
.org 0x286D
    JR +10 ; fs.c:933      JR L_90
.org 0x286F
    LDI16 RP0,0x0000 ; fs.c:935      LDI16 RP0,0
.org 0x2873
    JR +4 ; fs.c:936      JR L_90
.org 0x2875
    LDI16 RP0,0x0001 ; fs.c:938      LDI16 RP0,1
.org 0x2879
    POP16 RP3 ; fs.c:940      POP16 RP3
.org 0x287B
    OR R0,R1 ; fs.c:941      OR R0,R1
.org 0x287D
    BEQ +3 ; fs.c:942      BEQ +3
.org 0x287F
    JMP 0x2919 ; fs.c:943      JMP L_85
.org 0x2882
    LDI16 RP0,0x0008 ; fs.c:944      LDI16 RP0,8
.org 0x2886
    ADD16 RP0,RP3 ; fs.c:945      ADD16 RP0,RP3
.org 0x2888
    LDI16 RP1,0x0020 ; fs.c:946      LDI16 RP1,32
.org 0x288C
    ADD16 RP1,RP3 ; fs.c:947      ADD16 RP1,RP3
.org 0x288E
    CALL 0x4AC8 ; fs.c:948      CALL __os_copy4
.org 0x2891
    MOV16 RP0,RP1 ; fs.c:949      MOV16 RP0,RP1
.org 0x2893
    PUSH16 RP0 ; fs.c:950      PUSH16 RP0
.org 0x2895
    LDI16 RP0,0x0014 ; fs.c:951      LDI16 RP0,20
.org 0x2899
    ADD16 RP0,RP3 ; fs.c:952      ADD16 RP0,RP3
.org 0x289B
    LDI16 RP1,0x0024 ; fs.c:953      LDI16 RP1,36
.org 0x289F
    ADD16 RP1,RP3 ; fs.c:954      ADD16 RP1,RP3
.org 0x28A1
    CALL 0x4AC8 ; fs.c:955      CALL __os_copy4
.org 0x28A4
    MOV16 RP0,RP1 ; fs.c:956      MOV16 RP0,RP1
.org 0x28A6
    MOV16 RP1,RP0 ; fs.c:957      MOV16 RP1,RP0
.org 0x28A8
    POP16 RP0 ; fs.c:958      POP16 RP0
.org 0x28AA
    PUSH16 RP3 ; fs.c:959      PUSH16 RP3
.org 0x28AC
    LDXI16 RP2,[RP0+0] ; fs.c:960      LDXI16 RP2,[RP0+0]
.org 0x28AF
    LDXI16 RP3,[RP1+0] ; fs.c:961      LDXI16 RP3,[RP1+0]
.org 0x28B2
    SUB16 RP2,RP3 ; fs.c:962      SUB16 RP2,RP3
.org 0x28B4
    STXI16 [RP0+0],RP2 ; fs.c:963      STXI16 [RP0+0],RP2
.org 0x28B7
    LDXI16 RP2,[RP0+2] ; fs.c:964      LDXI16 RP2,[RP0+2]
.org 0x28BA
    LDXI16 RP3,[RP1+2] ; fs.c:965      LDXI16 RP3,[RP1+2]
.org 0x28BD
    SBC16 RP2,RP3 ; fs.c:966      SBC16 RP2,RP3
.org 0x28BF
    STXI16 [RP0+2],RP2 ; fs.c:967      STXI16 [RP0+2],RP2
.org 0x28C2
    POP16 RP3 ; fs.c:968      POP16 RP3
.org 0x28C4
    PUSH16 RP0 ; fs.c:969      PUSH16 RP0
.org 0x28C6
    LDI16 RP0,0xFFF5 ; fs.c:970      LDI16 RP0,0xFFF5
.org 0x28CA
    MOV16 RP2,RP0 ; fs.c:971      MOV16 RP2,RP0
.org 0x28CC
    LDI16 RP0,0x0028 ; fs.c:972      LDI16 RP0,40
.org 0x28D0
    ADD16 RP0,RP3 ; fs.c:973      ADD16 RP0,RP3
.org 0x28D2
    STX16 [RP0],RP2 ; fs.c:974      STX16 [RP0],RP2
.org 0x28D4
    LDI16 RP1,0x0000 ; fs.c:975      LDI16 RP1,0
.org 0x28D8
    STXI16 [RP0+2],RP1 ; fs.c:976      STXI16 [RP0+2],RP1
.org 0x28DB
    MOV16 RP1,RP0 ; fs.c:977      MOV16 RP1,RP0
.org 0x28DD
    POP16 RP0 ; fs.c:978      POP16 RP0
.org 0x28DF
    PUSH16 RP3 ; fs.c:979      PUSH16 RP3
.org 0x28E1
    LDXI16 RP2,[RP0+2] ; fs.c:980      LDXI16 RP2,[RP0+2]
.org 0x28E4
    LDXI16 RP3,[RP1+2] ; fs.c:981      LDXI16 RP3,[RP1+2]
.org 0x28E7
    CMP16 RP2,RP3 ; fs.c:982      CMP16 RP2,RP3
.org 0x28E9
    BLO +16 ; fs.c:983      BLO L_91
.org 0x28EB
    BNE +20 ; fs.c:984      BNE L_92
.org 0x28ED
    LDXI16 RP2,[RP0+0] ; fs.c:985      LDXI16 RP2,[RP0+0]
.org 0x28F0
    LDXI16 RP3,[RP1+0] ; fs.c:986      LDXI16 RP3,[RP1+0]
.org 0x28F3
    CMP16 RP2,RP3 ; fs.c:987      CMP16 RP2,RP3
.org 0x28F5
    BLO +4 ; fs.c:988      BLO L_91
.org 0x28F7
    BNE +8 ; fs.c:989      BNE L_92
.org 0x28F9
    JR +12 ; fs.c:990      JR L_93
.org 0x28FB
    LDI16 RP0,0x0001 ; fs.c:992      LDI16 RP0,1
.org 0x28FF
    JR +10 ; fs.c:993      JR L_94
.org 0x2901
    LDI16 RP0,0x0000 ; fs.c:995      LDI16 RP0,0
.org 0x2905
    JR +4 ; fs.c:996      JR L_94
.org 0x2907
    LDI16 RP0,0x0000 ; fs.c:998      LDI16 RP0,0
.org 0x290B
    POP16 RP3 ; fs.c:1000      POP16 RP3
.org 0x290D
    OR R0,R1 ; fs.c:1001      OR R0,R1
.org 0x290F
    LDI16 RP0,0x0000 ; fs.c:1002      LDI16 RP0,0
.org 0x2913
    BEQ +2 ; fs.c:1003      BEQ +2
.org 0x2915
    INC16 RP0 ; fs.c:1004      INC16 RP0
.org 0x2917
    JR +4 ; fs.c:1005      JR L_86
.org 0x2919
    LDI16 RP0,0x0001 ; fs.c:1007      LDI16 RP0,1
.org 0x291D
    OR R0,R1 ; fs.c:1009      OR R0,R1
.org 0x291F
    BEQ +3 ; fs.c:1010      BEQ +3
.org 0x2921
    JMP 0x29BA ; fs.c:1011      JMP L_83
.org 0x2924
    LDI16 RP0,0x0008 ; fs.c:1012      LDI16 RP0,8
.org 0x2928
    ADD16 RP0,RP3 ; fs.c:1013      ADD16 RP0,RP3
.org 0x292A
    LDI16 RP1,0x002C ; fs.c:1014      LDI16 RP1,44
.org 0x292E
    ADD16 RP1,RP3 ; fs.c:1015      ADD16 RP1,RP3
.org 0x2930
    CALL 0x4AC8 ; fs.c:1016      CALL __os_copy4
.org 0x2933
    MOV16 RP0,RP1 ; fs.c:1017      MOV16 RP0,RP1
.org 0x2935
    PUSH16 RP0 ; fs.c:1018      PUSH16 RP0
.org 0x2937
    LDI16 RP0,0x0014 ; fs.c:1019      LDI16 RP0,20
.org 0x293B
    ADD16 RP0,RP3 ; fs.c:1020      ADD16 RP0,RP3
.org 0x293D
    LDI16 RP1,0x0030 ; fs.c:1021      LDI16 RP1,48
.org 0x2941
    ADD16 RP1,RP3 ; fs.c:1022      ADD16 RP1,RP3
.org 0x2943
    CALL 0x4AC8 ; fs.c:1023      CALL __os_copy4
.org 0x2946
    MOV16 RP0,RP1 ; fs.c:1024      MOV16 RP0,RP1
.org 0x2948
    MOV16 RP1,RP0 ; fs.c:1025      MOV16 RP1,RP0
.org 0x294A
    POP16 RP0 ; fs.c:1026      POP16 RP0
.org 0x294C
    PUSH16 RP3 ; fs.c:1027      PUSH16 RP3
.org 0x294E
    LDXI16 RP2,[RP0+0] ; fs.c:1028      LDXI16 RP2,[RP0+0]
.org 0x2951
    LDXI16 RP3,[RP1+0] ; fs.c:1029      LDXI16 RP3,[RP1+0]
.org 0x2954
    SUB16 RP2,RP3 ; fs.c:1030      SUB16 RP2,RP3
.org 0x2956
    STXI16 [RP0+0],RP2 ; fs.c:1031      STXI16 [RP0+0],RP2
.org 0x2959
    LDXI16 RP2,[RP0+2] ; fs.c:1032      LDXI16 RP2,[RP0+2]
.org 0x295C
    LDXI16 RP3,[RP1+2] ; fs.c:1033      LDXI16 RP3,[RP1+2]
.org 0x295F
    SBC16 RP2,RP3 ; fs.c:1034      SBC16 RP2,RP3
.org 0x2961
    STXI16 [RP0+2],RP2 ; fs.c:1035      STXI16 [RP0+2],RP2
.org 0x2964
    POP16 RP3 ; fs.c:1036      POP16 RP3
.org 0x2966
    PUSH16 RP0 ; fs.c:1037      PUSH16 RP0
.org 0x2968
    LDI16 RP0,0x0034 ; fs.c:1038      LDI16 RP0,52
.org 0x296C
    ADD16 RP0,RP3 ; fs.c:1039      ADD16 RP0,RP3
.org 0x296E
    LDI16 RP1,0x0000 ; fs.c:1040      LDI16 RP1,0x0000
.org 0x2972
    STXI16 [RP0+0],RP1 ; fs.c:1041      STXI16 [RP0+0],RP1
.org 0x2975
    LDI16 RP1,0x0001 ; fs.c:1042      LDI16 RP1,0x0001
.org 0x2979
    STXI16 [RP0+2],RP1 ; fs.c:1043      STXI16 [RP0+2],RP1
.org 0x297C
    MOV16 RP1,RP0 ; fs.c:1044      MOV16 RP1,RP0
.org 0x297E
    POP16 RP0 ; fs.c:1045      POP16 RP0
.org 0x2980
    PUSH16 RP3 ; fs.c:1046      PUSH16 RP3
.org 0x2982
    LDXI16 RP2,[RP0+2] ; fs.c:1047      LDXI16 RP2,[RP0+2]
.org 0x2985
    LDXI16 RP3,[RP1+2] ; fs.c:1048      LDXI16 RP3,[RP1+2]
.org 0x2988
    CMP16 RP2,RP3 ; fs.c:1049      CMP16 RP2,RP3
.org 0x298A
    BLO +16 ; fs.c:1050      BLO L_95
.org 0x298C
    BNE +20 ; fs.c:1051      BNE L_96
.org 0x298E
    LDXI16 RP2,[RP0+0] ; fs.c:1052      LDXI16 RP2,[RP0+0]
.org 0x2991
    LDXI16 RP3,[RP1+0] ; fs.c:1053      LDXI16 RP3,[RP1+0]
.org 0x2994
    CMP16 RP2,RP3 ; fs.c:1054      CMP16 RP2,RP3
.org 0x2996
    BLO +4 ; fs.c:1055      BLO L_95
.org 0x2998
    BNE +8 ; fs.c:1056      BNE L_96
.org 0x299A
    JR +12 ; fs.c:1057      JR L_97
.org 0x299C
    LDI16 RP0,0x0000 ; fs.c:1059      LDI16 RP0,0
.org 0x29A0
    JR +10 ; fs.c:1060      JR L_98
.org 0x29A2
    LDI16 RP0,0x0001 ; fs.c:1062      LDI16 RP0,1
.org 0x29A6
    JR +4 ; fs.c:1063      JR L_98
.org 0x29A8
    LDI16 RP0,0x0000 ; fs.c:1065      LDI16 RP0,0
.org 0x29AC
    POP16 RP3 ; fs.c:1067      POP16 RP3
.org 0x29AE
    OR R0,R1 ; fs.c:1068      OR R0,R1
.org 0x29B0
    LDI16 RP0,0x0000 ; fs.c:1069      LDI16 RP0,0
.org 0x29B4
    BEQ +2 ; fs.c:1070      BEQ +2
.org 0x29B6
    INC16 RP0 ; fs.c:1071      INC16 RP0
.org 0x29B8
    JR +4 ; fs.c:1072      JR L_84
.org 0x29BA
    LDI16 RP0,0x0001 ; fs.c:1074      LDI16 RP0,1
.org 0x29BE
    OR R0,R1 ; fs.c:1076      OR R0,R1
.org 0x29C0
    BEQ +7 ; fs.c:1077      BEQ L_81
.org 0x29C2
    LDI16 RP0,0x7201 ; fs.c:1079      LDI16 RP0,0x7201
.org 0x29C6
    JMP 0x2C07 ; fs.c:1080      JMP L_1
.org 0x29C9
    LDI16 RP0,0x0008 ; fs.c:1083      LDI16 RP0,8
.org 0x29CD
    ADD16 RP0,RP3 ; fs.c:1084      ADD16 RP0,RP3
.org 0x29CF
    LDI16 RP1,0x0018 ; fs.c:1085      LDI16 RP1,24
.org 0x29D3
    ADD16 RP1,RP3 ; fs.c:1086      ADD16 RP1,RP3
.org 0x29D5
    CALL 0x4AC8 ; fs.c:1087      CALL __os_copy4
.org 0x29D8
    MOV16 RP0,RP1 ; fs.c:1088      MOV16 RP0,RP1
.org 0x29DA
    PUSH16 RP0 ; fs.c:1089      PUSH16 RP0
.org 0x29DC
    LDI16 RP0,0x0014 ; fs.c:1090      LDI16 RP0,20
.org 0x29E0
    ADD16 RP0,RP3 ; fs.c:1091      ADD16 RP0,RP3
.org 0x29E2
    LDI16 RP1,0x001C ; fs.c:1092      LDI16 RP1,28
.org 0x29E6
    ADD16 RP1,RP3 ; fs.c:1093      ADD16 RP1,RP3
.org 0x29E8
    CALL 0x4AC8 ; fs.c:1094      CALL __os_copy4
.org 0x29EB
    MOV16 RP0,RP1 ; fs.c:1095      MOV16 RP0,RP1
.org 0x29ED
    MOV16 RP1,RP0 ; fs.c:1096      MOV16 RP1,RP0
.org 0x29EF
    POP16 RP0 ; fs.c:1097      POP16 RP0
.org 0x29F1
    PUSH16 RP3 ; fs.c:1098      PUSH16 RP3
.org 0x29F3
    LDXI16 RP2,[RP0+0] ; fs.c:1099      LDXI16 RP2,[RP0+0]
.org 0x29F6
    LDXI16 RP3,[RP1+0] ; fs.c:1100      LDXI16 RP3,[RP1+0]
.org 0x29F9
    SUB16 RP2,RP3 ; fs.c:1101      SUB16 RP2,RP3
.org 0x29FB
    STXI16 [RP0+0],RP2 ; fs.c:1102      STXI16 [RP0+0],RP2
.org 0x29FE
    LDXI16 RP2,[RP0+2] ; fs.c:1103      LDXI16 RP2,[RP0+2]
.org 0x2A01
    LDXI16 RP3,[RP1+2] ; fs.c:1104      LDXI16 RP3,[RP1+2]
.org 0x2A04
    SBC16 RP2,RP3 ; fs.c:1105      SBC16 RP2,RP3
.org 0x2A06
    STXI16 [RP0+2],RP2 ; fs.c:1106      STXI16 [RP0+2],RP2
.org 0x2A09
    POP16 RP3 ; fs.c:1107      POP16 RP3
.org 0x2A0B
    LDI16 RP2,0x0001 ; fs.c:1108      LDI16 RP2,1
.org 0x2A0F
    LDXI16 RP1,[RP0+0] ; fs.c:1109      LDXI16 RP1,[RP0+0]
.org 0x2A12
    ADD16 RP1,RP2 ; fs.c:1110      ADD16 RP1,RP2
.org 0x2A14
    STXI16 [RP0+0],RP1 ; fs.c:1111      STXI16 [RP0+0],RP1
.org 0x2A17
    LDI16 RP2,0x0000 ; fs.c:1112      LDI16 RP2,0
.org 0x2A1B
    LDXI16 RP1,[RP0+2] ; fs.c:1113      LDXI16 RP1,[RP0+2]
.org 0x2A1E
    ADC16 RP1,RP2 ; fs.c:1114      ADC16 RP1,RP2
.org 0x2A20
    STXI16 [RP0+2],RP1 ; fs.c:1115      STXI16 [RP0+2],RP1
.org 0x2A23
    LDI16 RP1,0x8423 ; fs.c:1116      LDI16 RP1,c_6C6173745F636C7573746572+0
.org 0x2A27
    CALL 0x4AC8 ; fs.c:1117      CALL __os_copy4
.org 0x2A2A
    LDI16 RP0,0x842F ; fs.c:1119      LDI16 RP0,c_6661745F73697A65
.org 0x2A2E
    LDI16 RP1,0x0018 ; fs.c:1120      LDI16 RP1,24
.org 0x2A32
    ADD16 RP1,RP3 ; fs.c:1121      ADD16 RP1,RP3
.org 0x2A34
    CALL 0x4AC8 ; fs.c:1122      CALL __os_copy4
.org 0x2A37
    MOV16 RP0,RP1 ; fs.c:1123      MOV16 RP0,RP1
.org 0x2A39
    LDI R2,0x07 ; fs.c:1124      LDI R2,7
.org 0x2A3C
    ANDI R2,0x1F ; fs.c:1125      ANDI R2,31
.org 0x2A3F
    BEQ +36 ; fs.c:1126      BEQ L_102
.org 0x2A41
    LDXI R4,[RP0+0] ; fs.c:1128      LDXI R4,[RP0+0]
.org 0x2A44
    SHL R4 ; fs.c:1129      SHL R4
.org 0x2A46
    STXI [RP0+0],R4 ; fs.c:1130      STXI [RP0+0],R4
.org 0x2A49
    LDXI R4,[RP0+1] ; fs.c:1131      LDXI R4,[RP0+1]
.org 0x2A4C
    RCL R4 ; fs.c:1132      RCL R4
.org 0x2A4E
    STXI [RP0+1],R4 ; fs.c:1133      STXI [RP0+1],R4
.org 0x2A51
    LDXI R4,[RP0+2] ; fs.c:1134      LDXI R4,[RP0+2]
.org 0x2A54
    RCL R4 ; fs.c:1135      RCL R4
.org 0x2A56
    STXI [RP0+2],R4 ; fs.c:1136      STXI [RP0+2],R4
.org 0x2A59
    LDXI R4,[RP0+3] ; fs.c:1137      LDXI R4,[RP0+3]
.org 0x2A5C
    RCL R4 ; fs.c:1138      RCL R4
.org 0x2A5E
    STXI [RP0+3],R4 ; fs.c:1139      STXI [RP0+3],R4
.org 0x2A61
    DEC R2 ; fs.c:1140      DEC R2
.org 0x2A63
    BNE -36 ; fs.c:1141      BNE L_101
.org 0x2A65
    PUSH16 RP0 ; fs.c:1143      PUSH16 RP0
.org 0x2A67
    LDI16 RP0,0x8423 ; fs.c:1144      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x2A6B
    LDI16 RP1,0x001C ; fs.c:1145      LDI16 RP1,28
.org 0x2A6F
    ADD16 RP1,RP3 ; fs.c:1146      ADD16 RP1,RP3
.org 0x2A71
    CALL 0x4AC8 ; fs.c:1147      CALL __os_copy4
.org 0x2A74
    MOV16 RP0,RP1 ; fs.c:1148      MOV16 RP0,RP1
.org 0x2A76
    MOV16 RP1,RP0 ; fs.c:1149      MOV16 RP1,RP0
.org 0x2A78
    POP16 RP0 ; fs.c:1150      POP16 RP0
.org 0x2A7A
    PUSH16 RP3 ; fs.c:1151      PUSH16 RP3
.org 0x2A7C
    LDXI16 RP2,[RP0+2] ; fs.c:1152      LDXI16 RP2,[RP0+2]
.org 0x2A7F
    LDXI16 RP3,[RP1+2] ; fs.c:1153      LDXI16 RP3,[RP1+2]
.org 0x2A82
    CMP16 RP2,RP3 ; fs.c:1154      CMP16 RP2,RP3
.org 0x2A84
    BLO +16 ; fs.c:1155      BLO L_103
.org 0x2A86
    BNE +20 ; fs.c:1156      BNE L_104
.org 0x2A88
    LDXI16 RP2,[RP0+0] ; fs.c:1157      LDXI16 RP2,[RP0+0]
.org 0x2A8B
    LDXI16 RP3,[RP1+0] ; fs.c:1158      LDXI16 RP3,[RP1+0]
.org 0x2A8E
    CMP16 RP2,RP3 ; fs.c:1159      CMP16 RP2,RP3
.org 0x2A90
    BLO +4 ; fs.c:1160      BLO L_103
.org 0x2A92
    BNE +8 ; fs.c:1161      BNE L_104
.org 0x2A94
    JR +12 ; fs.c:1162      JR L_105
.org 0x2A96
    LDI16 RP0,0x0001 ; fs.c:1164      LDI16 RP0,1
.org 0x2A9A
    JR +10 ; fs.c:1165      JR L_106
.org 0x2A9C
    LDI16 RP0,0x0000 ; fs.c:1167      LDI16 RP0,0
.org 0x2AA0
    JR +4 ; fs.c:1168      JR L_106
.org 0x2AA2
    LDI16 RP0,0x0001 ; fs.c:1170      LDI16 RP0,1
.org 0x2AA6
    POP16 RP3 ; fs.c:1172      POP16 RP3
.org 0x2AA8
    OR R0,R1 ; fs.c:1173      OR R0,R1
.org 0x2AAA
    BEQ +7 ; fs.c:1174      BEQ L_99
.org 0x2AAC
    LDI16 RP0,0x7201 ; fs.c:1176      LDI16 RP0,0x7201
.org 0x2AB0
    JMP 0x2C07 ; fs.c:1177      JMP L_1
.org 0x2AB3
    LDI16 RP0,0x8022 ; fs.c:1180      LDI16 RP0,c_736563746F72
.org 0x2AB7
    LDI16 RP1,0x0030 ; fs.c:1181      LDI16 RP1,0x0030
.org 0x2ABB
    ADD16 RP0,RP1 ; fs.c:1182      ADD16 RP0,RP1
.org 0x2ABD
    PUSH16 RP0 ; fs.c:1183      PUSH16 RP0
.org 0x2ABF
    CALL 0x2DEF ; fs.c:1184      CALL c_6765743136
.org 0x2AC2
    ADJSP +2 ; fs.c:1185      ADJSP +2
.org 0x2AC4
    LDI16 RP1,0x0001 ; fs.c:1186      LDI16 RP1,0x0001
.org 0x2AC8
    CMP16 RP0,RP1 ; fs.c:1187      CMP16 RP0,RP1
.org 0x2ACA
    BNE +45 ; fs.c:1188      BNE L_109
.org 0x2ACC
    LDI16 RP0,0x8022 ; fs.c:1190      LDI16 RP0,c_736563746F72
.org 0x2AD0
    LDI16 RP1,0x0032 ; fs.c:1191      LDI16 RP1,0x0032
.org 0x2AD4
    ADD16 RP0,RP1 ; fs.c:1192      ADD16 RP0,RP1
.org 0x2AD6
    PUSH16 RP0 ; fs.c:1193      PUSH16 RP0
.org 0x2AD8
    CALL 0x2DEF ; fs.c:1194      CALL c_6765743136
.org 0x2ADB
    ADJSP +2 ; fs.c:1195      ADJSP +2
.org 0x2ADD
    LDI16 RP1,0x0006 ; fs.c:1196      LDI16 RP1,0x0006
.org 0x2AE1
    CMP16 RP0,RP1 ; fs.c:1197      CMP16 RP0,RP1
.org 0x2AE3
    LDI16 RP0,0x0001 ; fs.c:1198      LDI16 RP0,1
.org 0x2AE7
    BNE +4 ; fs.c:1199      BNE +4
.org 0x2AE9
    LDI16 RP0,0x0000 ; fs.c:1200      LDI16 RP0,0
.org 0x2AED
    OR R0,R1 ; fs.c:1201      OR R0,R1
.org 0x2AEF
    LDI16 RP0,0x0000 ; fs.c:1202      LDI16 RP0,0
.org 0x2AF3
    BEQ +2 ; fs.c:1203      BEQ +2
.org 0x2AF5
    INC16 RP0 ; fs.c:1204      INC16 RP0
.org 0x2AF7
    JR +4 ; fs.c:1205      JR L_110
.org 0x2AF9
    LDI16 RP0,0x0001 ; fs.c:1207      LDI16 RP0,1
.org 0x2AFD
    OR R0,R1 ; fs.c:1209      OR R0,R1
.org 0x2AFF
    BEQ +7 ; fs.c:1210      BEQ L_107
.org 0x2B01
    LDI16 RP0,0x7201 ; fs.c:1212      LDI16 RP0,0x7201
.org 0x2B05
    JMP 0x2C07 ; fs.c:1213      JMP L_1
.org 0x2B08
    LDI16 RP0,0x0004 ; fs.c:1216      LDI16 RP0,4
.org 0x2B0C
    ADD16 RP0,RP3 ; fs.c:1217      ADD16 RP0,RP3
.org 0x2B0E
    LDI16 RP1,0x0018 ; fs.c:1218      LDI16 RP1,24
.org 0x2B12
    ADD16 RP1,RP3 ; fs.c:1219      ADD16 RP1,RP3
.org 0x2B14
    CALL 0x4AC8 ; fs.c:1220      CALL __os_copy4
.org 0x2B17
    MOV16 RP0,RP1 ; fs.c:1221      MOV16 RP0,RP1
.org 0x2B19
    PUSH16 RP0 ; fs.c:1222      PUSH16 RP0
.org 0x2B1B
    LDXI16 RP0,[RP3+2] ; fs.c:1223      LDXI16 RP0,[RP3+2]
.org 0x2B1E
    MOV16 RP2,RP0 ; fs.c:1224      MOV16 RP2,RP0
.org 0x2B20
    LDI16 RP0,0x001C ; fs.c:1225      LDI16 RP0,28
.org 0x2B24
    ADD16 RP0,RP3 ; fs.c:1226      ADD16 RP0,RP3
.org 0x2B26
    STX16 [RP0],RP2 ; fs.c:1227      STX16 [RP0],RP2
.org 0x2B28
    LDI16 RP1,0x0000 ; fs.c:1228      LDI16 RP1,0
.org 0x2B2C
    STXI16 [RP0+2],RP1 ; fs.c:1229      STXI16 [RP0+2],RP1
.org 0x2B2F
    MOV16 RP1,RP0 ; fs.c:1230      MOV16 RP1,RP0
.org 0x2B31
    POP16 RP0 ; fs.c:1231      POP16 RP0
.org 0x2B33
    PUSH16 RP3 ; fs.c:1232      PUSH16 RP3
.org 0x2B35
    LDXI16 RP2,[RP0+0] ; fs.c:1233      LDXI16 RP2,[RP0+0]
.org 0x2B38
    LDXI16 RP3,[RP1+0] ; fs.c:1234      LDXI16 RP3,[RP1+0]
.org 0x2B3B
    ADD16 RP2,RP3 ; fs.c:1235      ADD16 RP2,RP3
.org 0x2B3D
    STXI16 [RP0+0],RP2 ; fs.c:1236      STXI16 [RP0+0],RP2
.org 0x2B40
    LDXI16 RP2,[RP0+2] ; fs.c:1237      LDXI16 RP2,[RP0+2]
.org 0x2B43
    LDXI16 RP3,[RP1+2] ; fs.c:1238      LDXI16 RP3,[RP1+2]
.org 0x2B46
    ADC16 RP2,RP3 ; fs.c:1239      ADC16 RP2,RP3
.org 0x2B48
    STXI16 [RP0+2],RP2 ; fs.c:1240      STXI16 [RP0+2],RP2
.org 0x2B4B
    POP16 RP3 ; fs.c:1241      POP16 RP3
.org 0x2B4D
    LDI16 RP1,0x842B ; fs.c:1242      LDI16 RP1,c_6661745F7374617274+0
.org 0x2B51
    CALL 0x4AC8 ; fs.c:1243      CALL __os_copy4
.org 0x2B54
    LDI16 RP0,0x0004 ; fs.c:1244      LDI16 RP0,4
.org 0x2B58
    ADD16 RP0,RP3 ; fs.c:1245      ADD16 RP0,RP3
.org 0x2B5A
    LDI16 RP1,0x0018 ; fs.c:1246      LDI16 RP1,24
.org 0x2B5E
    ADD16 RP1,RP3 ; fs.c:1247      ADD16 RP1,RP3
.org 0x2B60
    CALL 0x4AC8 ; fs.c:1248      CALL __os_copy4
.org 0x2B63
    MOV16 RP0,RP1 ; fs.c:1249      MOV16 RP0,RP1
.org 0x2B65
    PUSH16 RP0 ; fs.c:1250      PUSH16 RP0
.org 0x2B67
    LDI16 RP0,0x0014 ; fs.c:1251      LDI16 RP0,20
.org 0x2B6B
    ADD16 RP0,RP3 ; fs.c:1252      ADD16 RP0,RP3
.org 0x2B6D
    LDI16 RP1,0x001C ; fs.c:1253      LDI16 RP1,28
.org 0x2B71
    ADD16 RP1,RP3 ; fs.c:1254      ADD16 RP1,RP3
.org 0x2B73
    CALL 0x4AC8 ; fs.c:1255      CALL __os_copy4
.org 0x2B76
    MOV16 RP0,RP1 ; fs.c:1256      MOV16 RP0,RP1
.org 0x2B78
    MOV16 RP1,RP0 ; fs.c:1257      MOV16 RP1,RP0
.org 0x2B7A
    POP16 RP0 ; fs.c:1258      POP16 RP0
.org 0x2B7C
    PUSH16 RP3 ; fs.c:1259      PUSH16 RP3
.org 0x2B7E
    LDXI16 RP2,[RP0+0] ; fs.c:1260      LDXI16 RP2,[RP0+0]
.org 0x2B81
    LDXI16 RP3,[RP1+0] ; fs.c:1261      LDXI16 RP3,[RP1+0]
.org 0x2B84
    ADD16 RP2,RP3 ; fs.c:1262      ADD16 RP2,RP3
.org 0x2B86
    STXI16 [RP0+0],RP2 ; fs.c:1263      STXI16 [RP0+0],RP2
.org 0x2B89
    LDXI16 RP2,[RP0+2] ; fs.c:1264      LDXI16 RP2,[RP0+2]
.org 0x2B8C
    LDXI16 RP3,[RP1+2] ; fs.c:1265      LDXI16 RP3,[RP1+2]
.org 0x2B8F
    ADC16 RP2,RP3 ; fs.c:1266      ADC16 RP2,RP3
.org 0x2B91
    STXI16 [RP0+2],RP2 ; fs.c:1267      STXI16 [RP0+2],RP2
.org 0x2B94
    POP16 RP3 ; fs.c:1268      POP16 RP3
.org 0x2B96
    LDI16 RP1,0x8427 ; fs.c:1269      LDI16 RP1,c_646174615F7374617274+0
.org 0x2B9A
    CALL 0x4AC8 ; fs.c:1270      CALL __os_copy4
.org 0x2B9D
    LDI16 RP0,0x0004 ; fs.c:1271      LDI16 RP0,4
.org 0x2BA1
    ADD16 RP0,RP3 ; fs.c:1272      ADD16 RP0,RP3
.org 0x2BA3
    LDI16 RP1,0x0018 ; fs.c:1273      LDI16 RP1,24
.org 0x2BA7
    ADD16 RP1,RP3 ; fs.c:1274      ADD16 RP1,RP3
.org 0x2BA9
    CALL 0x4AC8 ; fs.c:1275      CALL __os_copy4
.org 0x2BAC
    MOV16 RP0,RP1 ; fs.c:1276      MOV16 RP0,RP1
.org 0x2BAE
    LDI16 RP2,0x0001 ; fs.c:1277      LDI16 RP2,1
.org 0x2BB2
    LDXI16 RP1,[RP0+0] ; fs.c:1278      LDXI16 RP1,[RP0+0]
.org 0x2BB5
    ADD16 RP1,RP2 ; fs.c:1279      ADD16 RP1,RP2
.org 0x2BB7
    STXI16 [RP0+0],RP1 ; fs.c:1280      STXI16 [RP0+0],RP1
.org 0x2BBA
    LDI16 RP2,0x0000 ; fs.c:1281      LDI16 RP2,0
.org 0x2BBE
    LDXI16 RP1,[RP0+2] ; fs.c:1282      LDXI16 RP1,[RP0+2]
.org 0x2BC1
    ADC16 RP1,RP2 ; fs.c:1283      ADC16 RP1,RP2
.org 0x2BC3
    STXI16 [RP0+2],RP1 ; fs.c:1284      STXI16 [RP0+2],RP1
.org 0x2BC6
    LDI16 RP1,0x8437 ; fs.c:1285      LDI16 RP1,g_info_lba_1045+0
.org 0x2BCA
    CALL 0x4AC8 ; fs.c:1286      CALL __os_copy4
.org 0x2BCD
    LDI16 RP0,0x0004 ; fs.c:1287      LDI16 RP0,4
.org 0x2BD1
    ADD16 RP0,RP3 ; fs.c:1288      ADD16 RP0,RP3
.org 0x2BD3
    LDI16 RP1,0x0018 ; fs.c:1289      LDI16 RP1,24
.org 0x2BD7
    ADD16 RP1,RP3 ; fs.c:1290      ADD16 RP1,RP3
.org 0x2BD9
    CALL 0x4AC8 ; fs.c:1291      CALL __os_copy4
.org 0x2BDC
    MOV16 RP0,RP1 ; fs.c:1292      MOV16 RP0,RP1
.org 0x2BDE
    LDI16 RP2,0x0007 ; fs.c:1293      LDI16 RP2,7
.org 0x2BE2
    LDXI16 RP1,[RP0+0] ; fs.c:1294      LDXI16 RP1,[RP0+0]
.org 0x2BE5
    ADD16 RP1,RP2 ; fs.c:1295      ADD16 RP1,RP2
.org 0x2BE7
    STXI16 [RP0+0],RP1 ; fs.c:1296      STXI16 [RP0+0],RP1
.org 0x2BEA
    LDI16 RP2,0x0000 ; fs.c:1297      LDI16 RP2,0
.org 0x2BEE
    LDXI16 RP1,[RP0+2] ; fs.c:1298      LDXI16 RP1,[RP0+2]
.org 0x2BF1
    ADC16 RP1,RP2 ; fs.c:1299      ADC16 RP1,RP2
.org 0x2BF3
    STXI16 [RP0+2],RP1 ; fs.c:1300      STXI16 [RP0+2],RP1
.org 0x2BF6
    LDI16 RP1,0x843B ; fs.c:1301      LDI16 RP1,g_backup_info_1049+0
.org 0x2BFA
    CALL 0x4AC8 ; fs.c:1302      CALL __os_copy4
.org 0x2BFD
    LDI16 RP0,0x0000 ; fs.c:1304      LDI16 RP0,0x0000
.org 0x2C01
    JR +4 ; fs.c:1305      JR L_1
.org 0x2C03
    LDI16 RP0,0x0000 ; fs.c:1307      LDI16 RP0,0
.org 0x2C07
    LDI16 RP1,0x0038 ; fs.c:1309      LDI16 RP1,56
.org 0x2C0B
    ADD16 RP3,RP1 ; fs.c:1310      ADD16 RP3,RP1
.org 0x2C0D
    RET ; fs.c:1311      RET
.org 0x2C0E
    LDI16 RP1,0x0010 ; fs.c:1315      LDI16 RP1,16
.org 0x2C12
    SUB16 RP3,RP1 ; fs.c:1316      SUB16 RP3,RP1
.org 0x2C14
    LDI16 RP1,0xA000 ; fs.c:1317      LDI16 RP1,0xA000
.org 0x2C18
    CMP16 RP3,RP1 ; fs.c:1318      CMP16 RP3,RP1
.org 0x2C1A
    BHS +3 ; fs.c:1319      BHS +3
.org 0x2C1C
    JMP 0x4AC5 ; fs.c:1320      JMP __frame_fault
.org 0x2C1F
    LDS16 RP0,[SP+2] ; fs.c:1321      LDS16 RP0,[SP+2]
.org 0x2C22
    STXI16 [RP3+0],RP0 ; fs.c:1322      STXI16 [RP3+0],RP0
.org 0x2C25
    LDXI16 RP0,[RP3+0] ; fs.c:1325      LDXI16 RP0,[RP3+0]
.org 0x2C28
    PUSH16 RP0 ; fs.c:1326      PUSH16 RP0
.org 0x2C2A
    CALL 0x2DEF ; fs.c:1327      CALL c_6765743136
.org 0x2C2D
    ADJSP +2 ; fs.c:1328      ADJSP +2
.org 0x2C2F
    MOV16 RP2,RP0 ; fs.c:1329      MOV16 RP2,RP0
.org 0x2C31
    LDI16 RP0,0x0008 ; fs.c:1330      LDI16 RP0,8
.org 0x2C35
    ADD16 RP0,RP3 ; fs.c:1331      ADD16 RP0,RP3
.org 0x2C37
    STX16 [RP0],RP2 ; fs.c:1332      STX16 [RP0],RP2
.org 0x2C39
    LDI16 RP1,0x0000 ; fs.c:1333      LDI16 RP1,0
.org 0x2C3D
    STXI16 [RP0+2],RP1 ; fs.c:1334      STXI16 [RP0+2],RP1
.org 0x2C40
    PUSH16 RP0 ; fs.c:1335      PUSH16 RP0
.org 0x2C42
    LDXI16 RP0,[RP3+0] ; fs.c:1336      LDXI16 RP0,[RP3+0]
.org 0x2C45
    INC16 RP0 ; fs.c:1337      INC16 RP0
.org 0x2C47
    INC16 RP0 ; fs.c:1338      INC16 RP0
.org 0x2C49
    PUSH16 RP0 ; fs.c:1339      PUSH16 RP0
.org 0x2C4B
    CALL 0x2DEF ; fs.c:1340      CALL c_6765743136
.org 0x2C4E
    ADJSP +2 ; fs.c:1341      ADJSP +2
.org 0x2C50
    MOV16 RP2,RP0 ; fs.c:1342      MOV16 RP2,RP0
.org 0x2C52
    LDI16 RP0,0x000C ; fs.c:1343      LDI16 RP0,12
.org 0x2C56
    ADD16 RP0,RP3 ; fs.c:1344      ADD16 RP0,RP3
.org 0x2C58
    STX16 [RP0],RP2 ; fs.c:1345      STX16 [RP0],RP2
.org 0x2C5A
    LDI16 RP1,0x0000 ; fs.c:1346      LDI16 RP1,0
.org 0x2C5E
    STXI16 [RP0+2],RP1 ; fs.c:1347      STXI16 [RP0+2],RP1
.org 0x2C61
    LDI R5,0x00 ; fs.c:1348      LDI R5,0
.org 0x2C64
    LDXI R4,[RP0+1] ; fs.c:1349      LDXI R4,[RP0+1]
.org 0x2C67
    STXI [RP0+3],R4 ; fs.c:1350      STXI [RP0+3],R4
.org 0x2C6A
    LDXI R4,[RP0+0] ; fs.c:1351      LDXI R4,[RP0+0]
.org 0x2C6D
    STXI [RP0+2],R4 ; fs.c:1352      STXI [RP0+2],R4
.org 0x2C70
    STXI [RP0+1],R5 ; fs.c:1353      STXI [RP0+1],R5
.org 0x2C73
    STXI [RP0+0],R5 ; fs.c:1354      STXI [RP0+0],R5
.org 0x2C76
    MOV16 RP1,RP0 ; fs.c:1355      MOV16 RP1,RP0
.org 0x2C78
    POP16 RP0 ; fs.c:1356      POP16 RP0
.org 0x2C7A
    PUSH16 RP3 ; fs.c:1357      PUSH16 RP3
.org 0x2C7C
    LDXI16 RP2,[RP0+0] ; fs.c:1358      LDXI16 RP2,[RP0+0]
.org 0x2C7F
    LDXI16 RP3,[RP1+0] ; fs.c:1359      LDXI16 RP3,[RP1+0]
.org 0x2C82
    OR R4,R6 ; fs.c:1360      OR R4,R6
.org 0x2C84
    OR R5,R7 ; fs.c:1361      OR R5,R7
.org 0x2C86
    STXI16 [RP0+0],RP2 ; fs.c:1362      STXI16 [RP0+0],RP2
.org 0x2C89
    LDXI16 RP2,[RP0+2] ; fs.c:1363      LDXI16 RP2,[RP0+2]
.org 0x2C8C
    LDXI16 RP3,[RP1+2] ; fs.c:1364      LDXI16 RP3,[RP1+2]
.org 0x2C8F
    OR R4,R6 ; fs.c:1365      OR R4,R6
.org 0x2C91
    OR R5,R7 ; fs.c:1366      OR R5,R7
.org 0x2C93
    STXI16 [RP0+2],RP2 ; fs.c:1367      STXI16 [RP0+2],RP2
.org 0x2C96
    POP16 RP3 ; fs.c:1368      POP16 RP3
.org 0x2C98
    LDS16 RP1,[SP+4] ; fs.c:1369      LDS16 RP1,[SP+4]
.org 0x2C9B
    CALL 0x4AC8 ; fs.c:1370      CALL __os_copy4
.org 0x2C9E
    JR +13 ; fs.c:1371      JR L_111
.org 0x2CA0
    LDS16 RP1,[SP+4] ; fs.c:1373      LDS16 RP1,[SP+4]
.org 0x2CA3
    LDI16 RP0,0x0000 ; fs.c:1374      LDI16 RP0,0
.org 0x2CA7
    STXI16 [RP1+0],RP0 ; fs.c:1375      STXI16 [RP1+0],RP0
.org 0x2CAA
    STXI16 [RP1+2],RP0 ; fs.c:1376      STXI16 [RP1+2],RP0
.org 0x2CAD
    LDI16 RP1,0x0010 ; fs.c:1378      LDI16 RP1,16
.org 0x2CB1
    ADD16 RP3,RP1 ; fs.c:1379      ADD16 RP3,RP1
.org 0x2CB3
    RET ; fs.c:1380      RET
.org 0x2CB4
    LDI16 RP1,0x0010 ; fs.c:1384      LDI16 RP1,16
.org 0x2CB8
    SUB16 RP3,RP1 ; fs.c:1385      SUB16 RP3,RP1
.org 0x2CBA
    LDI16 RP1,0xA000 ; fs.c:1386      LDI16 RP1,0xA000
.org 0x2CBE
    CMP16 RP3,RP1 ; fs.c:1387      CMP16 RP3,RP1
.org 0x2CC0
    BHS +3 ; fs.c:1388      BHS +3
.org 0x2CC2
    JMP 0x4AC5 ; fs.c:1389      JMP __frame_fault
.org 0x2CC5
    LDS16 RP0,[SP+2] ; fs.c:1390      LDS16 RP0,[SP+2]
.org 0x2CC8
    STXI16 [RP3+0],RP0 ; fs.c:1391      STXI16 [RP3+0],RP0
.org 0x2CCB
    LDXI16 RP0,[RP3+0] ; fs.c:1394      LDXI16 RP0,[RP3+0]
.org 0x2CCE
    LDI16 RP1,0x001A ; fs.c:1395      LDI16 RP1,0x001A
.org 0x2CD2
    ADD16 RP0,RP1 ; fs.c:1396      ADD16 RP0,RP1
.org 0x2CD4
    PUSH16 RP0 ; fs.c:1397      PUSH16 RP0
.org 0x2CD6
    CALL 0x2DEF ; fs.c:1398      CALL c_6765743136
.org 0x2CD9
    ADJSP +2 ; fs.c:1399      ADJSP +2
.org 0x2CDB
    MOV16 RP2,RP0 ; fs.c:1400      MOV16 RP2,RP0
.org 0x2CDD
    LDI16 RP0,0x0008 ; fs.c:1401      LDI16 RP0,8
.org 0x2CE1
    ADD16 RP0,RP3 ; fs.c:1402      ADD16 RP0,RP3
.org 0x2CE3
    STX16 [RP0],RP2 ; fs.c:1403      STX16 [RP0],RP2
.org 0x2CE5
    LDI16 RP1,0x0000 ; fs.c:1404      LDI16 RP1,0
.org 0x2CE9
    STXI16 [RP0+2],RP1 ; fs.c:1405      STXI16 [RP0+2],RP1
.org 0x2CEC
    PUSH16 RP0 ; fs.c:1406      PUSH16 RP0
.org 0x2CEE
    LDXI16 RP0,[RP3+0] ; fs.c:1407      LDXI16 RP0,[RP3+0]
.org 0x2CF1
    LDI16 RP1,0x0014 ; fs.c:1408      LDI16 RP1,0x0014
.org 0x2CF5
    ADD16 RP0,RP1 ; fs.c:1409      ADD16 RP0,RP1
.org 0x2CF7
    PUSH16 RP0 ; fs.c:1410      PUSH16 RP0
.org 0x2CF9
    CALL 0x2DEF ; fs.c:1411      CALL c_6765743136
.org 0x2CFC
    ADJSP +2 ; fs.c:1412      ADJSP +2
.org 0x2CFE
    MOV16 RP2,RP0 ; fs.c:1413      MOV16 RP2,RP0
.org 0x2D00
    LDI16 RP0,0x000C ; fs.c:1414      LDI16 RP0,12
.org 0x2D04
    ADD16 RP0,RP3 ; fs.c:1415      ADD16 RP0,RP3
.org 0x2D06
    STX16 [RP0],RP2 ; fs.c:1416      STX16 [RP0],RP2
.org 0x2D08
    LDI16 RP1,0x0000 ; fs.c:1417      LDI16 RP1,0
.org 0x2D0C
    STXI16 [RP0+2],RP1 ; fs.c:1418      STXI16 [RP0+2],RP1
.org 0x2D0F
    LDI R5,0x00 ; fs.c:1419      LDI R5,0
.org 0x2D12
    LDXI R4,[RP0+1] ; fs.c:1420      LDXI R4,[RP0+1]
.org 0x2D15
    STXI [RP0+3],R4 ; fs.c:1421      STXI [RP0+3],R4
.org 0x2D18
    LDXI R4,[RP0+0] ; fs.c:1422      LDXI R4,[RP0+0]
.org 0x2D1B
    STXI [RP0+2],R4 ; fs.c:1423      STXI [RP0+2],R4
.org 0x2D1E
    STXI [RP0+1],R5 ; fs.c:1424      STXI [RP0+1],R5
.org 0x2D21
    STXI [RP0+0],R5 ; fs.c:1425      STXI [RP0+0],R5
.org 0x2D24
    MOV16 RP1,RP0 ; fs.c:1426      MOV16 RP1,RP0
.org 0x2D26
    POP16 RP0 ; fs.c:1427      POP16 RP0
.org 0x2D28
    PUSH16 RP3 ; fs.c:1428      PUSH16 RP3
.org 0x2D2A
    LDXI16 RP2,[RP0+0] ; fs.c:1429      LDXI16 RP2,[RP0+0]
.org 0x2D2D
    LDXI16 RP3,[RP1+0] ; fs.c:1430      LDXI16 RP3,[RP1+0]
.org 0x2D30
    OR R4,R6 ; fs.c:1431      OR R4,R6
.org 0x2D32
    OR R5,R7 ; fs.c:1432      OR R5,R7
.org 0x2D34
    STXI16 [RP0+0],RP2 ; fs.c:1433      STXI16 [RP0+0],RP2
.org 0x2D37
    LDXI16 RP2,[RP0+2] ; fs.c:1434      LDXI16 RP2,[RP0+2]
.org 0x2D3A
    LDXI16 RP3,[RP1+2] ; fs.c:1435      LDXI16 RP3,[RP1+2]
.org 0x2D3D
    OR R4,R6 ; fs.c:1436      OR R4,R6
.org 0x2D3F
    OR R5,R7 ; fs.c:1437      OR R5,R7
.org 0x2D41
    STXI16 [RP0+2],RP2 ; fs.c:1438      STXI16 [RP0+2],RP2
.org 0x2D44
    POP16 RP3 ; fs.c:1439      POP16 RP3
.org 0x2D46
    LDS16 RP1,[SP+4] ; fs.c:1440      LDS16 RP1,[SP+4]
.org 0x2D49
    CALL 0x4AC8 ; fs.c:1441      CALL __os_copy4
.org 0x2D4C
    JR +13 ; fs.c:1442      JR L_114
.org 0x2D4E
    LDS16 RP1,[SP+4] ; fs.c:1444      LDS16 RP1,[SP+4]
.org 0x2D51
    LDI16 RP0,0x0000 ; fs.c:1445      LDI16 RP0,0
.org 0x2D55
    STXI16 [RP1+0],RP0 ; fs.c:1446      STXI16 [RP1+0],RP0
.org 0x2D58
    STXI16 [RP1+2],RP0 ; fs.c:1447      STXI16 [RP1+2],RP0
.org 0x2D5B
    LDI16 RP1,0x0010 ; fs.c:1449      LDI16 RP1,16
.org 0x2D5F
    ADD16 RP3,RP1 ; fs.c:1450      ADD16 RP3,RP1
.org 0x2D61
    RET ; fs.c:1451      RET
.org 0x2D62
    LDI16 RP1,0x000C ; fs.c:1455      LDI16 RP1,12
.org 0x2D66
    SUB16 RP3,RP1 ; fs.c:1456      SUB16 RP3,RP1
.org 0x2D68
    LDI16 RP1,0xA000 ; fs.c:1457      LDI16 RP1,0xA000
.org 0x2D6C
    CMP16 RP3,RP1 ; fs.c:1458      CMP16 RP3,RP1
.org 0x2D6E
    BHS +3 ; fs.c:1459      BHS +3
.org 0x2D70
    JMP 0x4AC5 ; fs.c:1460      JMP __frame_fault
.org 0x2D73
    LDS16 RP0,[SP+6] ; fs.c:1461      LDS16 RP0,[SP+6]
.org 0x2D76
    STXI16 [RP3+0],RP0 ; fs.c:1462      STXI16 [RP3+0],RP0
.org 0x2D79
    LDS16 RP0,[SP+4] ; fs.c:1463      LDS16 RP0,[SP+4]
.org 0x2D7C
    STXI16 [RP3+2],RP0 ; fs.c:1464      STXI16 [RP3+2],RP0
.org 0x2D7F
    LDS16 RP0,[SP+2] ; fs.c:1465      LDS16 RP0,[SP+2]
.org 0x2D82
    STXI16 [RP3+4],RP0 ; fs.c:1466      STXI16 [RP3+4],RP0
.org 0x2D85
    LDXI16 RP0,[RP3+0] ; fs.c:1469      LDXI16 RP0,[RP3+0]
.org 0x2D88
    LDI16 RP1,0x001A ; fs.c:1470      LDI16 RP1,0x001A
.org 0x2D8C
    ADD16 RP0,RP1 ; fs.c:1471      ADD16 RP0,RP1
.org 0x2D8E
    PUSH16 RP0 ; fs.c:1472      PUSH16 RP0
.org 0x2D90
    LDI16 RP0,0x0002 ; fs.c:1473      LDI16 RP0,2
.org 0x2D94
    ADD16 RP0,RP3 ; fs.c:1474      ADD16 RP0,RP3
.org 0x2D96
    LDI16 RP1,0x0008 ; fs.c:1475      LDI16 RP1,8
.org 0x2D9A
    ADD16 RP1,RP3 ; fs.c:1476      ADD16 RP1,RP3
.org 0x2D9C
    CALL 0x4AC8 ; fs.c:1477      CALL __os_copy4
.org 0x2D9F
    MOV16 RP0,RP1 ; fs.c:1478      MOV16 RP0,RP1
.org 0x2DA1
    LDX16 RP0,[RP0] ; fs.c:1479      LDX16 RP0,[RP0]
.org 0x2DA3
    PUSH16 RP0 ; fs.c:1480      PUSH16 RP0
.org 0x2DA5
    CALL 0x2EB9 ; fs.c:1481      CALL c_7075743136
.org 0x2DA8
    ADJSP +4 ; fs.c:1482      ADJSP +4
.org 0x2DAA
    LDXI16 RP0,[RP3+0] ; fs.c:1483      LDXI16 RP0,[RP3+0]
.org 0x2DAD
    LDI16 RP1,0x0014 ; fs.c:1484      LDI16 RP1,0x0014
.org 0x2DB1
    ADD16 RP0,RP1 ; fs.c:1485      ADD16 RP0,RP1
.org 0x2DB3
    PUSH16 RP0 ; fs.c:1486      PUSH16 RP0
.org 0x2DB5
    LDI16 RP0,0x0002 ; fs.c:1487      LDI16 RP0,2
.org 0x2DB9
    ADD16 RP0,RP3 ; fs.c:1488      ADD16 RP0,RP3
.org 0x2DBB
    LDI16 RP1,0x0008 ; fs.c:1489      LDI16 RP1,8
.org 0x2DBF
    ADD16 RP1,RP3 ; fs.c:1490      ADD16 RP1,RP3
.org 0x2DC1
    CALL 0x4AC8 ; fs.c:1491      CALL __os_copy4
.org 0x2DC4
    MOV16 RP0,RP1 ; fs.c:1492      MOV16 RP0,RP1
.org 0x2DC6
    LDI R5,0x00 ; fs.c:1493      LDI R5,0
.org 0x2DC9
    LDXI R4,[RP0+2] ; fs.c:1494      LDXI R4,[RP0+2]
.org 0x2DCC
    STXI [RP0+0],R4 ; fs.c:1495      STXI [RP0+0],R4
.org 0x2DCF
    LDXI R4,[RP0+3] ; fs.c:1496      LDXI R4,[RP0+3]
.org 0x2DD2
    STXI [RP0+1],R4 ; fs.c:1497      STXI [RP0+1],R4
.org 0x2DD5
    STXI [RP0+2],R5 ; fs.c:1498      STXI [RP0+2],R5
.org 0x2DD8
    STXI [RP0+3],R5 ; fs.c:1499      STXI [RP0+3],R5
.org 0x2DDB
    LDX16 RP0,[RP0] ; fs.c:1500      LDX16 RP0,[RP0]
.org 0x2DDD
    PUSH16 RP0 ; fs.c:1501      PUSH16 RP0
.org 0x2DDF
    CALL 0x2EB9 ; fs.c:1502      CALL c_7075743136
.org 0x2DE2
    ADJSP +4 ; fs.c:1503      ADJSP +4
.org 0x2DE4
    LDI16 RP0,0x0000 ; fs.c:1505      LDI16 RP0,0
.org 0x2DE8
    LDI16 RP1,0x000C ; fs.c:1507      LDI16 RP1,12
.org 0x2DEC
    ADD16 RP3,RP1 ; fs.c:1508      ADD16 RP3,RP1
.org 0x2DEE
    RET ; fs.c:1509      RET
.org 0x2DEF
    LDI16 RP1,0x0008 ; fs.c:1513      LDI16 RP1,8
.org 0x2DF3
    SUB16 RP3,RP1 ; fs.c:1514      SUB16 RP3,RP1
.org 0x2DF5
    LDI16 RP1,0xA000 ; fs.c:1515      LDI16 RP1,0xA000
.org 0x2DF9
    CMP16 RP3,RP1 ; fs.c:1516      CMP16 RP3,RP1
.org 0x2DFB
    BHS +3 ; fs.c:1517      BHS +3
.org 0x2DFD
    JMP 0x4AC5 ; fs.c:1518      JMP __frame_fault
.org 0x2E00
    LDS16 RP0,[SP+2] ; fs.c:1519      LDS16 RP0,[SP+2]
.org 0x2E03
    STXI16 [RP3+0],RP0 ; fs.c:1520      STXI16 [RP3+0],RP0
.org 0x2E06
    LDXI16 RP0,[RP3+0] ; fs.c:1523      LDXI16 RP0,[RP3+0]
.org 0x2E09
    LDX R0,[RP0] ; fs.c:1524      LDX R0,[RP0]
.org 0x2E0B
    LDI R1,0x00 ; fs.c:1525      LDI R1,0
.org 0x2E0E
    PUSH16 RP0 ; fs.c:1526      PUSH16 RP0
.org 0x2E10
    LDXI16 RP0,[RP3+0] ; fs.c:1527      LDXI16 RP0,[RP3+0]
.org 0x2E13
    INC16 RP0 ; fs.c:1528      INC16 RP0
.org 0x2E15
    LDX R0,[RP0] ; fs.c:1529      LDX R0,[RP0]
.org 0x2E17
    LDI R1,0x00 ; fs.c:1530      LDI R1,0
.org 0x2E1A
    MOV R1,R0 ; fs.c:1531      MOV R1,R0
.org 0x2E1C
    LDI R0,0x00 ; fs.c:1532      LDI R0,0
.org 0x2E1F
    MOV16 RP1,RP0 ; fs.c:1533      MOV16 RP1,RP0
.org 0x2E21
    POP16 RP0 ; fs.c:1534      POP16 RP0
.org 0x2E23
    OR R0,R2 ; fs.c:1535      OR R0,R2
.org 0x2E25
    OR R1,R3 ; fs.c:1536      OR R1,R3
.org 0x2E27
    JR +4 ; fs.c:1537      JR L_120
.org 0x2E29
    LDI16 RP0,0x0000 ; fs.c:1539      LDI16 RP0,0
.org 0x2E2D
    LDI16 RP1,0x0008 ; fs.c:1541      LDI16 RP1,8
.org 0x2E31
    ADD16 RP3,RP1 ; fs.c:1542      ADD16 RP3,RP1
.org 0x2E33
    RET ; fs.c:1543      RET
.org 0x2E34
    LDI16 RP1,0x000C ; fs.c:1547      LDI16 RP1,12
.org 0x2E38
    SUB16 RP3,RP1 ; fs.c:1548      SUB16 RP3,RP1
.org 0x2E3A
    LDI16 RP1,0xA000 ; fs.c:1549      LDI16 RP1,0xA000
.org 0x2E3E
    CMP16 RP3,RP1 ; fs.c:1550      CMP16 RP3,RP1
.org 0x2E40
    BHS +3 ; fs.c:1551      BHS +3
.org 0x2E42
    JMP 0x4AC5 ; fs.c:1552      JMP __frame_fault
.org 0x2E45
    LDS16 RP0,[SP+6] ; fs.c:1553      LDS16 RP0,[SP+6]
.org 0x2E48
    STXI16 [RP3+0],RP0 ; fs.c:1554      STXI16 [RP3+0],RP0
.org 0x2E4B
    LDS16 RP0,[SP+4] ; fs.c:1555      LDS16 RP0,[SP+4]
.org 0x2E4E
    STXI16 [RP3+2],RP0 ; fs.c:1556      STXI16 [RP3+2],RP0
.org 0x2E51
    LDS16 RP0,[SP+2] ; fs.c:1557      LDS16 RP0,[SP+2]
.org 0x2E54
    STXI16 [RP3+4],RP0 ; fs.c:1558      STXI16 [RP3+4],RP0
.org 0x2E57
    LDXI16 RP0,[RP3+0] ; fs.c:1561      LDXI16 RP0,[RP3+0]
.org 0x2E5A
    PUSH16 RP0 ; fs.c:1562      PUSH16 RP0
.org 0x2E5C
    LDI16 RP0,0x0002 ; fs.c:1563      LDI16 RP0,2
.org 0x2E60
    ADD16 RP0,RP3 ; fs.c:1564      ADD16 RP0,RP3
.org 0x2E62
    LDI16 RP1,0x0008 ; fs.c:1565      LDI16 RP1,8
.org 0x2E66
    ADD16 RP1,RP3 ; fs.c:1566      ADD16 RP1,RP3
.org 0x2E68
    CALL 0x4AC8 ; fs.c:1567      CALL __os_copy4
.org 0x2E6B
    MOV16 RP0,RP1 ; fs.c:1568      MOV16 RP0,RP1
.org 0x2E6D
    LDX16 RP0,[RP0] ; fs.c:1569      LDX16 RP0,[RP0]
.org 0x2E6F
    PUSH16 RP0 ; fs.c:1570      PUSH16 RP0
.org 0x2E71
    CALL 0x2EB9 ; fs.c:1571      CALL c_7075743136
.org 0x2E74
    ADJSP +4 ; fs.c:1572      ADJSP +4
.org 0x2E76
    LDXI16 RP0,[RP3+0] ; fs.c:1573      LDXI16 RP0,[RP3+0]
.org 0x2E79
    INC16 RP0 ; fs.c:1574      INC16 RP0
.org 0x2E7B
    INC16 RP0 ; fs.c:1575      INC16 RP0
.org 0x2E7D
    PUSH16 RP0 ; fs.c:1576      PUSH16 RP0
.org 0x2E7F
    LDI16 RP0,0x0002 ; fs.c:1577      LDI16 RP0,2
.org 0x2E83
    ADD16 RP0,RP3 ; fs.c:1578      ADD16 RP0,RP3
.org 0x2E85
    LDI16 RP1,0x0008 ; fs.c:1579      LDI16 RP1,8
.org 0x2E89
    ADD16 RP1,RP3 ; fs.c:1580      ADD16 RP1,RP3
.org 0x2E8B
    CALL 0x4AC8 ; fs.c:1581      CALL __os_copy4
.org 0x2E8E
    MOV16 RP0,RP1 ; fs.c:1582      MOV16 RP0,RP1
.org 0x2E90
    LDI R5,0x00 ; fs.c:1583      LDI R5,0
.org 0x2E93
    LDXI R4,[RP0+2] ; fs.c:1584      LDXI R4,[RP0+2]
.org 0x2E96
    STXI [RP0+0],R4 ; fs.c:1585      STXI [RP0+0],R4
.org 0x2E99
    LDXI R4,[RP0+3] ; fs.c:1586      LDXI R4,[RP0+3]
.org 0x2E9C
    STXI [RP0+1],R4 ; fs.c:1587      STXI [RP0+1],R4
.org 0x2E9F
    STXI [RP0+2],R5 ; fs.c:1588      STXI [RP0+2],R5
.org 0x2EA2
    STXI [RP0+3],R5 ; fs.c:1589      STXI [RP0+3],R5
.org 0x2EA5
    LDX16 RP0,[RP0] ; fs.c:1590      LDX16 RP0,[RP0]
.org 0x2EA7
    PUSH16 RP0 ; fs.c:1591      PUSH16 RP0
.org 0x2EA9
    CALL 0x2EB9 ; fs.c:1592      CALL c_7075743136
.org 0x2EAC
    ADJSP +4 ; fs.c:1593      ADJSP +4
.org 0x2EAE
    LDI16 RP0,0x0000 ; fs.c:1595      LDI16 RP0,0
.org 0x2EB2
    LDI16 RP1,0x000C ; fs.c:1597      LDI16 RP1,12
.org 0x2EB6
    ADD16 RP3,RP1 ; fs.c:1598      ADD16 RP3,RP1
.org 0x2EB8
    RET ; fs.c:1599      RET
.org 0x2EB9
    LDI16 RP1,0x0008 ; fs.c:1603      LDI16 RP1,8
.org 0x2EBD
    SUB16 RP3,RP1 ; fs.c:1604      SUB16 RP3,RP1
.org 0x2EBF
    LDI16 RP1,0xA000 ; fs.c:1605      LDI16 RP1,0xA000
.org 0x2EC3
    CMP16 RP3,RP1 ; fs.c:1606      CMP16 RP3,RP1
.org 0x2EC5
    BHS +3 ; fs.c:1607      BHS +3
.org 0x2EC7
    JMP 0x4AC5 ; fs.c:1608      JMP __frame_fault
.org 0x2ECA
    LDS16 RP0,[SP+4] ; fs.c:1609      LDS16 RP0,[SP+4]
.org 0x2ECD
    STXI16 [RP3+0],RP0 ; fs.c:1610      STXI16 [RP3+0],RP0
.org 0x2ED0
    LDS16 RP0,[SP+2] ; fs.c:1611      LDS16 RP0,[SP+2]
.org 0x2ED3
    STXI16 [RP3+2],RP0 ; fs.c:1612      STXI16 [RP3+2],RP0
.org 0x2ED6
    LDXI16 RP0,[RP3+0] ; fs.c:1615      LDXI16 RP0,[RP3+0]
.org 0x2ED9
    PUSH16 RP0 ; fs.c:1616      PUSH16 RP0
.org 0x2EDB
    LDXI16 RP0,[RP3+2] ; fs.c:1617      LDXI16 RP0,[RP3+2]
.org 0x2EDE
    LDI R1,0x00 ; fs.c:1618      LDI R1,0
.org 0x2EE1
    LDI R1,0x00 ; fs.c:1619      LDI R1,0
.org 0x2EE4
    POP16 RP1 ; fs.c:1620      POP16 RP1
.org 0x2EE6
    STX [RP1],R0 ; fs.c:1621      STX [RP1],R0
.org 0x2EE8
    LDXI16 RP0,[RP3+0] ; fs.c:1622      LDXI16 RP0,[RP3+0]
.org 0x2EEB
    INC16 RP0 ; fs.c:1623      INC16 RP0
.org 0x2EED
    PUSH16 RP0 ; fs.c:1624      PUSH16 RP0
.org 0x2EEF
    LDXI16 RP0,[RP3+2] ; fs.c:1625      LDXI16 RP0,[RP3+2]
.org 0x2EF2
    MOV R0,R1 ; fs.c:1626      MOV R0,R1
.org 0x2EF4
    LDI R1,0x00 ; fs.c:1627      LDI R1,0
.org 0x2EF7
    LDI R1,0x00 ; fs.c:1628      LDI R1,0
.org 0x2EFA
    LDI R1,0x00 ; fs.c:1629      LDI R1,0
.org 0x2EFD
    POP16 RP1 ; fs.c:1630      POP16 RP1
.org 0x2EFF
    STX [RP1],R0 ; fs.c:1631      STX [RP1],R0
.org 0x2F01
    LDI16 RP0,0x0000 ; fs.c:1633      LDI16 RP0,0
.org 0x2F05
    LDI16 RP1,0x0008 ; fs.c:1635      LDI16 RP1,8
.org 0x2F09
    ADD16 RP3,RP1 ; fs.c:1636      ADD16 RP3,RP1
.org 0x2F0B
    RET ; fs.c:1637      RET
.org 0x2F0C
    LDI16 RP1,0x000C ; fs.c:1641      LDI16 RP1,12
.org 0x2F10
    SUB16 RP3,RP1 ; fs.c:1642      SUB16 RP3,RP1
.org 0x2F12
    LDI16 RP1,0xA000 ; fs.c:1643      LDI16 RP1,0xA000
.org 0x2F16
    CMP16 RP3,RP1 ; fs.c:1644      CMP16 RP3,RP1
.org 0x2F18
    BHS +3 ; fs.c:1645      BHS +3
.org 0x2F1A
    JMP 0x4AC5 ; fs.c:1646      JMP __frame_fault
.org 0x2F1D
    LDS16 RP0,[SP+6] ; fs.c:1647      LDS16 RP0,[SP+6]
.org 0x2F20
    STXI16 [RP3+0],RP0 ; fs.c:1648      STXI16 [RP3+0],RP0
.org 0x2F23
    LDS16 RP0,[SP+4] ; fs.c:1649      LDS16 RP0,[SP+4]
.org 0x2F26
    STXI16 [RP3+2],RP0 ; fs.c:1650      STXI16 [RP3+2],RP0
.org 0x2F29
    LDS16 RP0,[SP+2] ; fs.c:1651      LDS16 RP0,[SP+2]
.org 0x2F2C
    STXI16 [RP3+4],RP0 ; fs.c:1652      STXI16 [RP3+4],RP0
.org 0x2F2F
    LDXI16 RP0,[RP3+0] ; fs.c:1655      LDXI16 RP0,[RP3+0]
.org 0x2F32
    PUSH16 RP0 ; fs.c:1656      PUSH16 RP0
.org 0x2F34
    LDXI16 RP0,[RP3+2] ; fs.c:1657      LDXI16 RP0,[RP3+2]
.org 0x2F37
    PUSH16 RP0 ; fs.c:1658      PUSH16 RP0
.org 0x2F39
    LDXI16 RP0,[RP3+4] ; fs.c:1659      LDXI16 RP0,[RP3+4]
.org 0x2F3C
    PUSH16 RP0 ; fs.c:1660      PUSH16 RP0
.org 0x2F3E
    CALL 0x6E75 ; fs.c:1661      CALL c_61686E385F66735F636F7079
.org 0x2F41
    ADJSP +6 ; fs.c:1662      ADJSP +6
.org 0x2F43
    LDI16 RP0,0x0000 ; fs.c:1664      LDI16 RP0,0
.org 0x2F47
    LDI16 RP1,0x000C ; fs.c:1666      LDI16 RP1,12
.org 0x2F4B
    ADD16 RP3,RP1 ; fs.c:1667      ADD16 RP3,RP1
.org 0x2F4D
    RET ; fs.c:1668      RET
.org 0x2F4E
    LDI16 RP1,0x0008 ; fs.c:1672      LDI16 RP1,8
.org 0x2F52
    SUB16 RP3,RP1 ; fs.c:1673      SUB16 RP3,RP1
.org 0x2F54
    LDI16 RP1,0xA000 ; fs.c:1674      LDI16 RP1,0xA000
.org 0x2F58
    CMP16 RP3,RP1 ; fs.c:1675      CMP16 RP3,RP1
.org 0x2F5A
    BHS +3 ; fs.c:1676      BHS +3
.org 0x2F5C
    JMP 0x4AC5 ; fs.c:1677      JMP __frame_fault
.org 0x2F5F
    LDS16 RP0,[SP+4] ; fs.c:1678      LDS16 RP0,[SP+4]
.org 0x2F62
    STXI16 [RP3+0],RP0 ; fs.c:1679      STXI16 [RP3+0],RP0
.org 0x2F65
    LDS16 RP0,[SP+2] ; fs.c:1680      LDS16 RP0,[SP+2]
.org 0x2F68
    STXI16 [RP3+2],RP0 ; fs.c:1681      STXI16 [RP3+2],RP0
.org 0x2F6B
    LDI16 RP0,0x0000 ; fs.c:1685      LDI16 RP0,0x0000
.org 0x2F6F
    STXI16 [RP3+4],RP0 ; fs.c:1686      STXI16 [RP3+4],RP0
.org 0x2F72
    LDXI16 RP0,[RP3+4] ; fs.c:1688      LDXI16 RP0,[RP3+4]
.org 0x2F75
    LDXI16 RP1,[RP3+2] ; fs.c:1689      LDXI16 RP1,[RP3+2]
.org 0x2F78
    CMP16 RP0,RP1 ; fs.c:1690      CMP16 RP0,RP1
.org 0x2F7A
    BHS +31 ; fs.c:1691      BHS L_139
.org 0x2F7C
    LDXI16 RP0,[RP3+0] ; fs.c:1693      LDXI16 RP0,[RP3+0]
.org 0x2F7F
    LDXI16 RP1,[RP3+4] ; fs.c:1694      LDXI16 RP1,[RP3+4]
.org 0x2F82
    ADD16 RP0,RP1 ; fs.c:1695      ADD16 RP0,RP1
.org 0x2F84
    PUSH16 RP0 ; fs.c:1696      PUSH16 RP0
.org 0x2F86
    LDI16 RP0,0x0000 ; fs.c:1697      LDI16 RP0,0x0000
.org 0x2F8A
    LDI R1,0x00 ; fs.c:1698      LDI R1,0
.org 0x2F8D
    POP16 RP1 ; fs.c:1699      POP16 RP1
.org 0x2F8F
    STX [RP1],R0 ; fs.c:1700      STX [RP1],R0
.org 0x2F91
    LDXI16 RP0,[RP3+4] ; fs.c:1702      LDXI16 RP0,[RP3+4]
.org 0x2F94
    INC16 RP0 ; fs.c:1703      INC16 RP0
.org 0x2F96
    STXI16 [RP3+4],RP0 ; fs.c:1704      STXI16 [RP3+4],RP0
.org 0x2F99
    JR -41 ; fs.c:1705      JR L_137
.org 0x2F9B
    LDI16 RP0,0x0000 ; fs.c:1709      LDI16 RP0,0
.org 0x2F9F
    LDI16 RP1,0x0008 ; fs.c:1711      LDI16 RP1,8
.org 0x2FA3
    ADD16 RP3,RP1 ; fs.c:1712      ADD16 RP3,RP1
.org 0x2FA5
    RET ; fs.c:1713      RET
.org 0x2FA6
    LDI16 RP1,0x0008 ; fs.c:1717      LDI16 RP1,8
.org 0x2FAA
    SUB16 RP3,RP1 ; fs.c:1718      SUB16 RP3,RP1
.org 0x2FAC
    LDI16 RP1,0xA000 ; fs.c:1719      LDI16 RP1,0xA000
.org 0x2FB0
    CMP16 RP3,RP1 ; fs.c:1720      CMP16 RP3,RP1
.org 0x2FB2
    BHS +3 ; fs.c:1721      BHS +3
.org 0x2FB4
    JMP 0x4AC5 ; fs.c:1722      JMP __frame_fault
.org 0x2FB7
    LDS16 RP0,[SP+6] ; fs.c:1723      LDS16 RP0,[SP+6]
.org 0x2FBA
    STXI16 [RP3+0],RP0 ; fs.c:1724      STXI16 [RP3+0],RP0
.org 0x2FBD
    LDS16 RP0,[SP+4] ; fs.c:1725      LDS16 RP0,[SP+4]
.org 0x2FC0
    STXI16 [RP3+2],RP0 ; fs.c:1726      STXI16 [RP3+2],RP0
.org 0x2FC3
    LDS16 RP0,[SP+2] ; fs.c:1727      LDS16 RP0,[SP+2]
.org 0x2FC6
    STXI16 [RP3+4],RP0 ; fs.c:1728      STXI16 [RP3+4],RP0
.org 0x2FC9
    LDI16 RP0,0x0000 ; fs.c:1732      LDI16 RP0,0x0000
.org 0x2FCD
    STXI16 [RP3+6],RP0 ; fs.c:1733      STXI16 [RP3+6],RP0
.org 0x2FD0
    LDXI16 RP0,[RP3+6] ; fs.c:1735      LDXI16 RP0,[RP3+6]
.org 0x2FD3
    LDXI16 RP1,[RP3+4] ; fs.c:1736      LDXI16 RP1,[RP3+4]
.org 0x2FD6
    CMP16 RP0,RP1 ; fs.c:1737      CMP16 RP0,RP1
.org 0x2FD8
    BHS +55 ; fs.c:1738      BHS L_147
.org 0x2FDA
    LDXI16 RP0,[RP3+0] ; fs.c:1740      LDXI16 RP0,[RP3+0]
.org 0x2FDD
    LDXI16 RP1,[RP3+6] ; fs.c:1741      LDXI16 RP1,[RP3+6]
.org 0x2FE0
    ADD16 RP0,RP1 ; fs.c:1742      ADD16 RP0,RP1
.org 0x2FE2
    LDX R0,[RP0] ; fs.c:1743      LDX R0,[RP0]
.org 0x2FE4
    LDI R1,0x00 ; fs.c:1744      LDI R1,0
.org 0x2FE7
    PUSH16 RP0 ; fs.c:1745      PUSH16 RP0
.org 0x2FE9
    LDXI16 RP0,[RP3+2] ; fs.c:1746      LDXI16 RP0,[RP3+2]
.org 0x2FEC
    LDXI16 RP1,[RP3+6] ; fs.c:1747      LDXI16 RP1,[RP3+6]
.org 0x2FEF
    ADD16 RP0,RP1 ; fs.c:1748      ADD16 RP0,RP1
.org 0x2FF1
    LDX R0,[RP0] ; fs.c:1749      LDX R0,[RP0]
.org 0x2FF3
    LDI R1,0x00 ; fs.c:1750      LDI R1,0
.org 0x2FF6
    MOV16 RP1,RP0 ; fs.c:1751      MOV16 RP1,RP0
.org 0x2FF8
    POP16 RP0 ; fs.c:1752      POP16 RP0
.org 0x2FFA
    CMP16 RP0,RP1 ; fs.c:1753      CMP16 RP0,RP1
.org 0x2FFC
    BEQ +9 ; fs.c:1754      BEQ L_148
.org 0x2FFE
    LDI16 RP0,0x0000 ; fs.c:1756      LDI16 RP0,0x0000
.org 0x3002
    LDI R1,0x00 ; fs.c:1757      LDI R1,0
.org 0x3005
    JR +23 ; fs.c:1758      JR L_140
.org 0x3007
    LDXI16 RP0,[RP3+6] ; fs.c:1761      LDXI16 RP0,[RP3+6]
.org 0x300A
    INC16 RP0 ; fs.c:1762      INC16 RP0
.org 0x300C
    STXI16 [RP3+6],RP0 ; fs.c:1763      STXI16 [RP3+6],RP0
.org 0x300F
    JR -65 ; fs.c:1764      JR L_145
.org 0x3011
    LDI16 RP0,0x0001 ; fs.c:1767      LDI16 RP0,0x0001
.org 0x3015
    LDI R1,0x00 ; fs.c:1768      LDI R1,0
.org 0x3018
    JR +4 ; fs.c:1769      JR L_140
.org 0x301A
    LDI16 RP0,0x0000 ; fs.c:1771      LDI16 RP0,0
.org 0x301E
    LDI16 RP1,0x0008 ; fs.c:1773      LDI16 RP1,8
.org 0x3022
    ADD16 RP3,RP1 ; fs.c:1774      ADD16 RP3,RP1
.org 0x3024
    RET ; fs.c:1775      RET
.org 0x3025
    LDI16 RP1,0x0018 ; fs.c:1779      LDI16 RP1,24
.org 0x3029
    SUB16 RP3,RP1 ; fs.c:1780      SUB16 RP3,RP1
.org 0x302B
    LDI16 RP1,0xA000 ; fs.c:1781      LDI16 RP1,0xA000
.org 0x302F
    CMP16 RP3,RP1 ; fs.c:1782      CMP16 RP3,RP1
.org 0x3031
    BHS +3 ; fs.c:1783      BHS +3
.org 0x3033
    JMP 0x4AC5 ; fs.c:1784      JMP __frame_fault
.org 0x3036
    LDS16 RP0,[SP+4] ; fs.c:1785      LDS16 RP0,[SP+4]
.org 0x3039
    STXI16 [RP3+0],RP0 ; fs.c:1786      STXI16 [RP3+0],RP0
.org 0x303C
    LDS16 RP0,[SP+2] ; fs.c:1787      LDS16 RP0,[SP+2]
.org 0x303F
    STXI16 [RP3+2],RP0 ; fs.c:1788      STXI16 [RP3+2],RP0
.org 0x3042
    MOV16 RP0,RP3 ; fs.c:1791      MOV16 RP0,RP3
.org 0x3044
    LDI16 RP1,0x0008 ; fs.c:1792      LDI16 RP1,8
.org 0x3048
    ADD16 RP1,RP3 ; fs.c:1793      ADD16 RP1,RP3
.org 0x304A
    CALL 0x4AC8 ; fs.c:1794      CALL __os_copy4
.org 0x304D
    MOV16 RP0,RP1 ; fs.c:1795      MOV16 RP0,RP1
.org 0x304F
    PUSH16 RP0 ; fs.c:1796      PUSH16 RP0
.org 0x3051
    LDI16 RP0,0x0002 ; fs.c:1797      LDI16 RP0,0x0002
.org 0x3055
    MOV16 RP2,RP0 ; fs.c:1798      MOV16 RP2,RP0
.org 0x3057
    LDI16 RP0,0x000C ; fs.c:1799      LDI16 RP0,12
.org 0x305B
    ADD16 RP0,RP3 ; fs.c:1800      ADD16 RP0,RP3
.org 0x305D
    STX16 [RP0],RP2 ; fs.c:1801      STX16 [RP0],RP2
.org 0x305F
    LDI16 RP1,0x0000 ; fs.c:1802      LDI16 RP1,0
.org 0x3063
    TEST R5,R5 ; fs.c:1803      TEST R5,R5
.org 0x3065
    BPL +4 ; fs.c:1804      BPL +4
.org 0x3067
    LDI16 RP1,0xFFFF ; fs.c:1805      LDI16 RP1,65535
.org 0x306B
    STXI16 [RP0+2],RP1 ; fs.c:1806      STXI16 [RP0+2],RP1
.org 0x306E
    MOV16 RP1,RP0 ; fs.c:1807      MOV16 RP1,RP0
.org 0x3070
    POP16 RP0 ; fs.c:1808      POP16 RP0
.org 0x3072
    PUSH16 RP3 ; fs.c:1809      PUSH16 RP3
.org 0x3074
    LDXI16 RP2,[RP0+2] ; fs.c:1810      LDXI16 RP2,[RP0+2]
.org 0x3077
    LDXI16 RP3,[RP1+2] ; fs.c:1811      LDXI16 RP3,[RP1+2]
.org 0x307A
    CMP16 RP2,RP3 ; fs.c:1812      CMP16 RP2,RP3
.org 0x307C
    BLO +16 ; fs.c:1813      BLO L_155
.org 0x307E
    BNE +20 ; fs.c:1814      BNE L_156
.org 0x3080
    LDXI16 RP2,[RP0+0] ; fs.c:1815      LDXI16 RP2,[RP0+0]
.org 0x3083
    LDXI16 RP3,[RP1+0] ; fs.c:1816      LDXI16 RP3,[RP1+0]
.org 0x3086
    CMP16 RP2,RP3 ; fs.c:1817      CMP16 RP2,RP3
.org 0x3088
    BLO +4 ; fs.c:1818      BLO L_155
.org 0x308A
    BNE +8 ; fs.c:1819      BNE L_156
.org 0x308C
    JR +12 ; fs.c:1820      JR L_157
.org 0x308E
    LDI16 RP0,0x0000 ; fs.c:1822      LDI16 RP0,0
.org 0x3092
    JR +10 ; fs.c:1823      JR L_158
.org 0x3094
    LDI16 RP0,0x0001 ; fs.c:1825      LDI16 RP0,1
.org 0x3098
    JR +4 ; fs.c:1826      JR L_158
.org 0x309A
    LDI16 RP0,0x0001 ; fs.c:1828      LDI16 RP0,1
.org 0x309E
    POP16 RP3 ; fs.c:1830      POP16 RP3
.org 0x30A0
    OR R0,R1 ; fs.c:1831      OR R0,R1
.org 0x30A2
    BEQ +92 ; fs.c:1832      BEQ L_153
.org 0x30A4
    MOV16 RP0,RP3 ; fs.c:1834      MOV16 RP0,RP3
.org 0x30A6
    LDI16 RP1,0x0010 ; fs.c:1835      LDI16 RP1,16
.org 0x30AA
    ADD16 RP1,RP3 ; fs.c:1836      ADD16 RP1,RP3
.org 0x30AC
    CALL 0x4AC8 ; fs.c:1837      CALL __os_copy4
.org 0x30AF
    MOV16 RP0,RP1 ; fs.c:1838      MOV16 RP0,RP1
.org 0x30B1
    PUSH16 RP0 ; fs.c:1839      PUSH16 RP0
.org 0x30B3
    LDI16 RP0,0x8423 ; fs.c:1840      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x30B7
    LDI16 RP1,0x0014 ; fs.c:1841      LDI16 RP1,20
.org 0x30BB
    ADD16 RP1,RP3 ; fs.c:1842      ADD16 RP1,RP3
.org 0x30BD
    CALL 0x4AC8 ; fs.c:1843      CALL __os_copy4
.org 0x30C0
    MOV16 RP0,RP1 ; fs.c:1844      MOV16 RP0,RP1
.org 0x30C2
    MOV16 RP1,RP0 ; fs.c:1845      MOV16 RP1,RP0
.org 0x30C4
    POP16 RP0 ; fs.c:1846      POP16 RP0
.org 0x30C6
    PUSH16 RP3 ; fs.c:1847      PUSH16 RP3
.org 0x30C8
    LDXI16 RP2,[RP0+2] ; fs.c:1848      LDXI16 RP2,[RP0+2]
.org 0x30CB
    LDXI16 RP3,[RP1+2] ; fs.c:1849      LDXI16 RP3,[RP1+2]
.org 0x30CE
    CMP16 RP2,RP3 ; fs.c:1850      CMP16 RP2,RP3
.org 0x30D0
    BLO +16 ; fs.c:1851      BLO L_159
.org 0x30D2
    BNE +20 ; fs.c:1852      BNE L_160
.org 0x30D4
    LDXI16 RP2,[RP0+0] ; fs.c:1853      LDXI16 RP2,[RP0+0]
.org 0x30D7
    LDXI16 RP3,[RP1+0] ; fs.c:1854      LDXI16 RP3,[RP1+0]
.org 0x30DA
    CMP16 RP2,RP3 ; fs.c:1855      CMP16 RP2,RP3
.org 0x30DC
    BLO +4 ; fs.c:1856      BLO L_159
.org 0x30DE
    BNE +8 ; fs.c:1857      BNE L_160
.org 0x30E0
    JR +12 ; fs.c:1858      JR L_161
.org 0x30E2
    LDI16 RP0,0x0001 ; fs.c:1860      LDI16 RP0,1
.org 0x30E6
    JR +10 ; fs.c:1861      JR L_162
.org 0x30E8
    LDI16 RP0,0x0000 ; fs.c:1863      LDI16 RP0,0
.org 0x30EC
    JR +4 ; fs.c:1864      JR L_162
.org 0x30EE
    LDI16 RP0,0x0001 ; fs.c:1866      LDI16 RP0,1
.org 0x30F2
    POP16 RP3 ; fs.c:1868      POP16 RP3
.org 0x30F4
    OR R0,R1 ; fs.c:1869      OR R0,R1
.org 0x30F6
    LDI16 RP0,0x0000 ; fs.c:1870      LDI16 RP0,0
.org 0x30FA
    BEQ +2 ; fs.c:1871      BEQ +2
.org 0x30FC
    INC16 RP0 ; fs.c:1872      INC16 RP0
.org 0x30FE
    JR +4 ; fs.c:1873      JR L_154
.org 0x3100
    LDI16 RP0,0x0000 ; fs.c:1875      LDI16 RP0,0
.org 0x3104
    LDI R1,0x00 ; fs.c:1877      LDI R1,0
.org 0x3107
    JR +4 ; fs.c:1878      JR L_150
.org 0x3109
    LDI16 RP0,0x0000 ; fs.c:1880      LDI16 RP0,0
.org 0x310D
    LDI16 RP1,0x0018 ; fs.c:1882      LDI16 RP1,24
.org 0x3111
    ADD16 RP3,RP1 ; fs.c:1883      ADD16 RP3,RP1
.org 0x3113
    RET ; fs.c:1884      RET
.org 0x3114
    LDI16 RP1,0x0010 ; fs.c:1888      LDI16 RP1,16
.org 0x3118
    SUB16 RP3,RP1 ; fs.c:1889      SUB16 RP3,RP1
.org 0x311A
    LDI16 RP1,0xA000 ; fs.c:1890      LDI16 RP1,0xA000
.org 0x311E
    CMP16 RP3,RP1 ; fs.c:1891      CMP16 RP3,RP1
.org 0x3120
    BHS +3 ; fs.c:1892      BHS +3
.org 0x3122
    JMP 0x4AC5 ; fs.c:1893      JMP __frame_fault
.org 0x3125
    LDS16 RP0,[SP+6] ; fs.c:1894      LDS16 RP0,[SP+6]
.org 0x3128
    STXI16 [RP3+0],RP0 ; fs.c:1895      STXI16 [RP3+0],RP0
.org 0x312B
    LDS16 RP0,[SP+4] ; fs.c:1896      LDS16 RP0,[SP+4]
.org 0x312E
    STXI16 [RP3+2],RP0 ; fs.c:1897      STXI16 [RP3+2],RP0
.org 0x3131
    LDS16 RP0,[SP+2] ; fs.c:1898      LDS16 RP0,[SP+2]
.org 0x3134
    STXI16 [RP3+4],RP0 ; fs.c:1899      STXI16 [RP3+4],RP0
.org 0x3137
    MOV16 RP0,RP3 ; fs.c:1902      MOV16 RP0,RP3
.org 0x3139
    LDI16 RP1,0x0008 ; fs.c:1903      LDI16 RP1,8
.org 0x313D
    ADD16 RP1,RP3 ; fs.c:1904      ADD16 RP1,RP3
.org 0x313F
    CALL 0x4AC8 ; fs.c:1905      CALL __os_copy4
.org 0x3142
    MOV16 RP0,RP1 ; fs.c:1906      MOV16 RP0,RP1
.org 0x3144
    LDX16 RP0,[RP0] ; fs.c:1907      LDX16 RP0,[RP0]
.org 0x3146
    PUSH16 RP0 ; fs.c:1908      PUSH16 RP0
.org 0x3148
    MOV16 RP0,RP3 ; fs.c:1909      MOV16 RP0,RP3
.org 0x314A
    LDI16 RP1,0x000C ; fs.c:1910      LDI16 RP1,12
.org 0x314E
    ADD16 RP1,RP3 ; fs.c:1911      ADD16 RP1,RP3
.org 0x3150
    CALL 0x4AC8 ; fs.c:1912      CALL __os_copy4
.org 0x3153
    MOV16 RP0,RP1 ; fs.c:1913      MOV16 RP0,RP1
.org 0x3155
    LDI R5,0x00 ; fs.c:1914      LDI R5,0
.org 0x3158
    LDXI R4,[RP0+2] ; fs.c:1915      LDXI R4,[RP0+2]
.org 0x315B
    STXI [RP0+0],R4 ; fs.c:1916      STXI [RP0+0],R4
.org 0x315E
    LDXI R4,[RP0+3] ; fs.c:1917      LDXI R4,[RP0+3]
.org 0x3161
    STXI [RP0+1],R4 ; fs.c:1918      STXI [RP0+1],R4
.org 0x3164
    STXI [RP0+2],R5 ; fs.c:1919      STXI [RP0+2],R5
.org 0x3167
    STXI [RP0+3],R5 ; fs.c:1920      STXI [RP0+3],R5
.org 0x316A
    LDX16 RP0,[RP0] ; fs.c:1921      LDX16 RP0,[RP0]
.org 0x316C
    PUSH16 RP0 ; fs.c:1922      PUSH16 RP0
.org 0x316E
    LDXI16 RP0,[RP3+4] ; fs.c:1923      LDXI16 RP0,[RP3+4]
.org 0x3171
    PUSH16 RP0 ; fs.c:1924      PUSH16 RP0
.org 0x3173
    CALL 0x0FA6 ; fs.c:1925      CALL c_61686E385F73645F72656164
.org 0x3176
    ADJSP +6 ; fs.c:1926      ADJSP +6
.org 0x3178
    JR +4 ; fs.c:1927      JR L_163
.org 0x317A
    LDI16 RP0,0x0000 ; fs.c:1929      LDI16 RP0,0
.org 0x317E
    LDI16 RP1,0x0010 ; fs.c:1931      LDI16 RP1,16
.org 0x3182
    ADD16 RP3,RP1 ; fs.c:1932      ADD16 RP3,RP1
.org 0x3184
    RET ; fs.c:1933      RET
.org 0x3185
    LDI16 RP1,0x020E ; fs.c:1937      LDI16 RP1,526
.org 0x3189
    SUB16 RP3,RP1 ; fs.c:1938      SUB16 RP3,RP1
.org 0x318B
    LDI16 RP1,0xA000 ; fs.c:1939      LDI16 RP1,0xA000
.org 0x318F
    CMP16 RP3,RP1 ; fs.c:1940      CMP16 RP3,RP1
.org 0x3191
    BHS +3 ; fs.c:1941      BHS +3
.org 0x3193
    JMP 0x4AC5 ; fs.c:1942      JMP __frame_fault
.org 0x3196
    LDS16 RP0,[SP+4] ; fs.c:1943      LDS16 RP0,[SP+4]
.org 0x3199
    STXI16 [RP3+0],RP0 ; fs.c:1944      STXI16 [RP3+0],RP0
.org 0x319C
    LDS16 RP0,[SP+2] ; fs.c:1945      LDS16 RP0,[SP+2]
.org 0x319F
    STXI16 [RP3+2],RP0 ; fs.c:1946      STXI16 [RP3+2],RP0
.org 0x31A2
    LD R0,[0x8422] ; fs.c:1951      LD R0,[c_77726974655F6C6F636B6564]
.org 0x31A6
    LDI R1,0x00 ; fs.c:1952      LDI R1,0
.org 0x31A9
    OR R0,R1 ; fs.c:1953      OR R0,R1
.org 0x31AB
    BEQ +7 ; fs.c:1954      BEQ L_171
.org 0x31AD
    LDI16 RP0,0x7206 ; fs.c:1956      LDI16 RP0,0x7206
.org 0x31B1
    JMP 0x329B ; fs.c:1957      JMP L_166
.org 0x31B4
    MOV16 RP0,RP3 ; fs.c:1960      MOV16 RP0,RP3
.org 0x31B6
    LDI16 RP1,0x0206 ; fs.c:1961      LDI16 RP1,518
.org 0x31BA
    ADD16 RP1,RP3 ; fs.c:1962      ADD16 RP1,RP3
.org 0x31BC
    CALL 0x4AC8 ; fs.c:1963      CALL __os_copy4
.org 0x31BF
    MOV16 RP0,RP1 ; fs.c:1964      MOV16 RP0,RP1
.org 0x31C1
    LDX16 RP0,[RP0] ; fs.c:1965      LDX16 RP0,[RP0]
.org 0x31C3
    PUSH16 RP0 ; fs.c:1966      PUSH16 RP0
.org 0x31C5
    MOV16 RP0,RP3 ; fs.c:1967      MOV16 RP0,RP3
.org 0x31C7
    LDI16 RP1,0x020A ; fs.c:1968      LDI16 RP1,522
.org 0x31CB
    ADD16 RP1,RP3 ; fs.c:1969      ADD16 RP1,RP3
.org 0x31CD
    CALL 0x4AC8 ; fs.c:1970      CALL __os_copy4
.org 0x31D0
    MOV16 RP0,RP1 ; fs.c:1971      MOV16 RP0,RP1
.org 0x31D2
    LDI R5,0x00 ; fs.c:1972      LDI R5,0
.org 0x31D5
    LDXI R4,[RP0+2] ; fs.c:1973      LDXI R4,[RP0+2]
.org 0x31D8
    STXI [RP0+0],R4 ; fs.c:1974      STXI [RP0+0],R4
.org 0x31DB
    LDXI R4,[RP0+3] ; fs.c:1975      LDXI R4,[RP0+3]
.org 0x31DE
    STXI [RP0+1],R4 ; fs.c:1976      STXI [RP0+1],R4
.org 0x31E1
    STXI [RP0+2],R5 ; fs.c:1977      STXI [RP0+2],R5
.org 0x31E4
    STXI [RP0+3],R5 ; fs.c:1978      STXI [RP0+3],R5
.org 0x31E7
    LDX16 RP0,[RP0] ; fs.c:1979      LDX16 RP0,[RP0]
.org 0x31E9
    PUSH16 RP0 ; fs.c:1980      PUSH16 RP0
.org 0x31EB
    LDI16 RP0,0x8022 ; fs.c:1981      LDI16 RP0,c_736563746F72
.org 0x31EF
    PUSH16 RP0 ; fs.c:1982      PUSH16 RP0
.org 0x31F1
    CALL 0x0FA9 ; fs.c:1983      CALL c_61686E385F73645F7772697465
.org 0x31F4
    ADJSP +6 ; fs.c:1984      ADJSP +6
.org 0x31F6
    STXI16 [RP3+4],RP0 ; fs.c:1985      STXI16 [RP3+4],RP0
.org 0x31F9
    LDXI16 RP0,[RP3+4] ; fs.c:1987      LDXI16 RP0,[RP3+4]
.org 0x31FC
    OR R0,R1 ; fs.c:1988      OR R0,R1
.org 0x31FE
    LDI16 RP0,0x0000 ; fs.c:1989      LDI16 RP0,0
.org 0x3202
    BNE +2 ; fs.c:1990      BNE +2
.org 0x3204
    INC16 RP0 ; fs.c:1991      INC16 RP0
.org 0x3206
    OR R0,R1 ; fs.c:1992      OR R0,R1
.org 0x3208
    BEQ +39 ; fs.c:1993      BEQ L_173
.org 0x320A
    MOV16 RP0,RP3 ; fs.c:1995      MOV16 RP0,RP3
.org 0x320C
    LDI16 RP1,0x0206 ; fs.c:1996      LDI16 RP1,518
.org 0x3210
    ADD16 RP1,RP3 ; fs.c:1997      ADD16 RP1,RP3
.org 0x3212
    CALL 0x4AC8 ; fs.c:1998      CALL __os_copy4
.org 0x3215
    MOV16 RP0,RP1 ; fs.c:1999      MOV16 RP0,RP1
.org 0x3217
    LDXI16 RP1,[RP0+0] ; fs.c:2000      LDXI16 RP1,[RP0+0]
.org 0x321A
    PUSH16 RP1 ; fs.c:2001      PUSH16 RP1
.org 0x321C
    LDXI16 RP1,[RP0+2] ; fs.c:2002      LDXI16 RP1,[RP0+2]
.org 0x321F
    PUSH16 RP1 ; fs.c:2003      PUSH16 RP1
.org 0x3221
    LDI16 RP0,0x0006 ; fs.c:2004      LDI16 RP0,6
.org 0x3225
    ADD16 RP0,RP3 ; fs.c:2005      ADD16 RP0,RP3
.org 0x3227
    PUSH16 RP0 ; fs.c:2006      PUSH16 RP0
.org 0x3229
    CALL 0x3114 ; fs.c:2007      CALL c_726561645F736563746F72
.org 0x322C
    ADJSP +6 ; fs.c:2008      ADJSP +6
.org 0x322E
    STXI16 [RP3+4],RP0 ; fs.c:2009      STXI16 [RP3+4],RP0
.org 0x3231
    LDXI16 RP0,[RP3+4] ; fs.c:2012      LDXI16 RP0,[RP3+4]
.org 0x3234
    OR R0,R1 ; fs.c:2013      OR R0,R1
.org 0x3236
    LDI16 RP0,0x0000 ; fs.c:2014      LDI16 RP0,0
.org 0x323A
    BNE +2 ; fs.c:2015      BNE +2
.org 0x323C
    INC16 RP0 ; fs.c:2016      INC16 RP0
.org 0x323E
    OR R0,R1 ; fs.c:2017      OR R0,R1
.org 0x3240
    BEQ +47 ; fs.c:2018      BEQ L_177
.org 0x3242
    LDI16 RP0,0x8022 ; fs.c:2020      LDI16 RP0,c_736563746F72
.org 0x3246
    PUSH16 RP0 ; fs.c:2021      PUSH16 RP0
.org 0x3248
    LDI16 RP0,0x0006 ; fs.c:2022      LDI16 RP0,6
.org 0x324C
    ADD16 RP0,RP3 ; fs.c:2023      ADD16 RP0,RP3
.org 0x324E
    PUSH16 RP0 ; fs.c:2024      PUSH16 RP0
.org 0x3250
    LDI16 RP0,0x0200 ; fs.c:2025      LDI16 RP0,0x0200
.org 0x3254
    PUSH16 RP0 ; fs.c:2026      PUSH16 RP0
.org 0x3256
    CALL 0x2FA6 ; fs.c:2027      CALL c_657175616C
.org 0x3259
    ADJSP +6 ; fs.c:2028      ADJSP +6
.org 0x325B
    OR R0,R1 ; fs.c:2029      OR R0,R1
.org 0x325D
    LDI16 RP0,0x0000 ; fs.c:2030      LDI16 RP0,0
.org 0x3261
    BNE +2 ; fs.c:2031      BNE +2
.org 0x3263
    INC16 RP0 ; fs.c:2032      INC16 RP0
.org 0x3265
    OR R0,R1 ; fs.c:2033      OR R0,R1
.org 0x3267
    LDI16 RP0,0x0000 ; fs.c:2034      LDI16 RP0,0
.org 0x326B
    BEQ +2 ; fs.c:2035      BEQ +2
.org 0x326D
    INC16 RP0 ; fs.c:2036      INC16 RP0
.org 0x326F
    JR +4 ; fs.c:2037      JR L_178
.org 0x3271
    LDI16 RP0,0x0000 ; fs.c:2039      LDI16 RP0,0
.org 0x3275
    OR R0,R1 ; fs.c:2041      OR R0,R1
.org 0x3277
    BEQ +7 ; fs.c:2042      BEQ L_175
.org 0x3279
    LDI16 RP0,0x7208 ; fs.c:2044      LDI16 RP0,0x7208
.org 0x327D
    STXI16 [RP3+4],RP0 ; fs.c:2045      STXI16 [RP3+4],RP0
.org 0x3280
    LDXI16 RP0,[RP3+4] ; fs.c:2048      LDXI16 RP0,[RP3+4]
.org 0x3283
    OR R0,R1 ; fs.c:2049      OR R0,R1
.org 0x3285
    BEQ +11 ; fs.c:2050      BEQ L_179
.org 0x3287
    LDI16 RP0,0x0001 ; fs.c:2052      LDI16 RP0,0x0001
.org 0x328B
    LDI R1,0x00 ; fs.c:2053      LDI R1,0
.org 0x328E
    ST [0x8422],R0 ; fs.c:2054      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x3292
    LDXI16 RP0,[RP3+4] ; fs.c:2057      LDXI16 RP0,[RP3+4]
.org 0x3295
    JR +4 ; fs.c:2058      JR L_166
.org 0x3297
    LDI16 RP0,0x0000 ; fs.c:2060      LDI16 RP0,0
.org 0x329B
    LDI16 RP1,0x020E ; fs.c:2062      LDI16 RP1,526
.org 0x329F
    ADD16 RP3,RP1 ; fs.c:2063      ADD16 RP3,RP1
.org 0x32A1
    RET ; fs.c:2064      RET
.org 0x32A2
    LDI16 RP1,0x0010 ; fs.c:2068      LDI16 RP1,16
.org 0x32A6
    SUB16 RP3,RP1 ; fs.c:2069      SUB16 RP3,RP1
.org 0x32A8
    LDI16 RP1,0xA000 ; fs.c:2070      LDI16 RP1,0xA000
.org 0x32AC
    CMP16 RP3,RP1 ; fs.c:2071      CMP16 RP3,RP1
.org 0x32AE
    BHS +3 ; fs.c:2072      BHS +3
.org 0x32B0
    JMP 0x4AC5 ; fs.c:2073      JMP __frame_fault
.org 0x32B3
    LDS16 RP0,[SP+4] ; fs.c:2074      LDS16 RP0,[SP+4]
.org 0x32B6
    STXI16 [RP3+0],RP0 ; fs.c:2075      STXI16 [RP3+0],RP0
.org 0x32B9
    LDS16 RP0,[SP+2] ; fs.c:2076      LDS16 RP0,[SP+2]
.org 0x32BC
    STXI16 [RP3+2],RP0 ; fs.c:2077      STXI16 [RP3+2],RP0
.org 0x32BF
    MOV16 RP0,RP3 ; fs.c:2080      MOV16 RP0,RP3
.org 0x32C1
    LDI16 RP1,0x0008 ; fs.c:2081      LDI16 RP1,8
.org 0x32C5
    ADD16 RP1,RP3 ; fs.c:2082      ADD16 RP1,RP3
.org 0x32C7
    CALL 0x4AC8 ; fs.c:2083      CALL __os_copy4
.org 0x32CA
    MOV16 RP0,RP1 ; fs.c:2084      MOV16 RP0,RP1
.org 0x32CC
    LDXI16 RP1,[RP0+0] ; fs.c:2085      LDXI16 RP1,[RP0+0]
.org 0x32CF
    PUSH16 RP1 ; fs.c:2086      PUSH16 RP1
.org 0x32D1
    LDXI16 RP1,[RP0+2] ; fs.c:2087      LDXI16 RP1,[RP0+2]
.org 0x32D4
    PUSH16 RP1 ; fs.c:2088      PUSH16 RP1
.org 0x32D6
    CALL 0x3025 ; fs.c:2089      CALL c_6C6567616C
.org 0x32D9
    ADJSP +4 ; fs.c:2090      ADJSP +4
.org 0x32DB
    OR R0,R1 ; fs.c:2091      OR R0,R1
.org 0x32DD
    LDI16 RP0,0x0000 ; fs.c:2092      LDI16 RP0,0
.org 0x32E1
    BNE +2 ; fs.c:2093      BNE +2
.org 0x32E3
    INC16 RP0 ; fs.c:2094      INC16 RP0
.org 0x32E5
    OR R0,R1 ; fs.c:2095      OR R0,R1
.org 0x32E7
    BEQ +6 ; fs.c:2096      BEQ L_184
.org 0x32E9
    LDI16 RP0,0x7202 ; fs.c:2098      LDI16 RP0,0x7202
.org 0x32ED
    JR +111 ; fs.c:2099      JR L_181
.org 0x32EF
    LDI16 RP0,0x8427 ; fs.c:2101      LDI16 RP0,c_646174615F7374617274
.org 0x32F3
    LDI16 RP1,0x0008 ; fs.c:2102      LDI16 RP1,8
.org 0x32F7
    ADD16 RP1,RP3 ; fs.c:2103      ADD16 RP1,RP3
.org 0x32F9
    CALL 0x4AC8 ; fs.c:2104      CALL __os_copy4
.org 0x32FC
    MOV16 RP0,RP1 ; fs.c:2105      MOV16 RP0,RP1
.org 0x32FE
    PUSH16 RP0 ; fs.c:2106      PUSH16 RP0
.org 0x3300
    MOV16 RP0,RP3 ; fs.c:2107      MOV16 RP0,RP3
.org 0x3302
    LDI16 RP1,0x000C ; fs.c:2108      LDI16 RP1,12
.org 0x3306
    ADD16 RP1,RP3 ; fs.c:2109      ADD16 RP1,RP3
.org 0x3308
    CALL 0x4AC8 ; fs.c:2110      CALL __os_copy4
.org 0x330B
    MOV16 RP0,RP1 ; fs.c:2111      MOV16 RP0,RP1
.org 0x330D
    MOV16 RP1,RP0 ; fs.c:2112      MOV16 RP1,RP0
.org 0x330F
    POP16 RP0 ; fs.c:2113      POP16 RP0
.org 0x3311
    PUSH16 RP3 ; fs.c:2114      PUSH16 RP3
.org 0x3313
    LDXI16 RP2,[RP0+0] ; fs.c:2115      LDXI16 RP2,[RP0+0]
.org 0x3316
    LDXI16 RP3,[RP1+0] ; fs.c:2116      LDXI16 RP3,[RP1+0]
.org 0x3319
    ADD16 RP2,RP3 ; fs.c:2117      ADD16 RP2,RP3
.org 0x331B
    STXI16 [RP0+0],RP2 ; fs.c:2118      STXI16 [RP0+0],RP2
.org 0x331E
    LDXI16 RP2,[RP0+2] ; fs.c:2119      LDXI16 RP2,[RP0+2]
.org 0x3321
    LDXI16 RP3,[RP1+2] ; fs.c:2120      LDXI16 RP3,[RP1+2]
.org 0x3324
    ADC16 RP2,RP3 ; fs.c:2121      ADC16 RP2,RP3
.org 0x3326
    STXI16 [RP0+2],RP2 ; fs.c:2122      STXI16 [RP0+2],RP2
.org 0x3329
    POP16 RP3 ; fs.c:2123      POP16 RP3
.org 0x332B
    LDI16 RP2,0x0002 ; fs.c:2124      LDI16 RP2,2
.org 0x332F
    LDXI16 RP1,[RP0+0] ; fs.c:2125      LDXI16 RP1,[RP0+0]
.org 0x3332
    SUB16 RP1,RP2 ; fs.c:2126      SUB16 RP1,RP2
.org 0x3334
    STXI16 [RP0+0],RP1 ; fs.c:2127      STXI16 [RP0+0],RP1
.org 0x3337
    LDI16 RP2,0x0000 ; fs.c:2128      LDI16 RP2,0
.org 0x333B
    LDXI16 RP1,[RP0+2] ; fs.c:2129      LDXI16 RP1,[RP0+2]
.org 0x333E
    SBC16 RP1,RP2 ; fs.c:2130      SBC16 RP1,RP2
.org 0x3340
    STXI16 [RP0+2],RP1 ; fs.c:2131      STXI16 [RP0+2],RP1
.org 0x3343
    LDXI16 RP1,[RP0+0] ; fs.c:2132      LDXI16 RP1,[RP0+0]
.org 0x3346
    PUSH16 RP1 ; fs.c:2133      PUSH16 RP1
.org 0x3348
    LDXI16 RP1,[RP0+2] ; fs.c:2134      LDXI16 RP1,[RP0+2]
.org 0x334B
    PUSH16 RP1 ; fs.c:2135      PUSH16 RP1
.org 0x334D
    LDI16 RP0,0x8022 ; fs.c:2136      LDI16 RP0,c_736563746F72
.org 0x3351
    PUSH16 RP0 ; fs.c:2137      PUSH16 RP0
.org 0x3353
    CALL 0x3114 ; fs.c:2138      CALL c_726561645F736563746F72
.org 0x3356
    ADJSP +6 ; fs.c:2139      ADJSP +6
.org 0x3358
    JR +4 ; fs.c:2140      JR L_181
.org 0x335A
    LDI16 RP0,0x0000 ; fs.c:2142      LDI16 RP0,0
.org 0x335E
    LDI16 RP1,0x0010 ; fs.c:2144      LDI16 RP1,16
.org 0x3362
    ADD16 RP3,RP1 ; fs.c:2145      ADD16 RP3,RP1
.org 0x3364
    RET ; fs.c:2146      RET
.org 0x3365
    LDI16 RP1,0x0024 ; fs.c:2150      LDI16 RP1,36
.org 0x3369
    SUB16 RP3,RP1 ; fs.c:2151      SUB16 RP3,RP1
.org 0x336B
    LDI16 RP1,0xA000 ; fs.c:2152      LDI16 RP1,0xA000
.org 0x336F
    CMP16 RP3,RP1 ; fs.c:2153      CMP16 RP3,RP1
.org 0x3371
    BHS +3 ; fs.c:2154      BHS +3
.org 0x3373
    JMP 0x4AC5 ; fs.c:2155      JMP __frame_fault
.org 0x3376
    LDS16 RP0,[SP+6] ; fs.c:2156      LDS16 RP0,[SP+6]
.org 0x3379
    STXI16 [RP3+0],RP0 ; fs.c:2157      STXI16 [RP3+0],RP0
.org 0x337C
    LDS16 RP0,[SP+4] ; fs.c:2158      LDS16 RP0,[SP+4]
.org 0x337F
    STXI16 [RP3+2],RP0 ; fs.c:2159      STXI16 [RP3+2],RP0
.org 0x3382
    LDS16 RP0,[SP+2] ; fs.c:2160      LDS16 RP0,[SP+2]
.org 0x3385
    STXI16 [RP3+4],RP0 ; fs.c:2161      STXI16 [RP3+4],RP0
.org 0x3388
    MOV16 RP0,RP3 ; fs.c:2166      MOV16 RP0,RP3
.org 0x338A
    LDI16 RP1,0x000C ; fs.c:2167      LDI16 RP1,12
.org 0x338E
    ADD16 RP1,RP3 ; fs.c:2168      ADD16 RP1,RP3
.org 0x3390
    CALL 0x4AC8 ; fs.c:2169      CALL __os_copy4
.org 0x3393
    MOV16 RP0,RP1 ; fs.c:2170      MOV16 RP0,RP1
.org 0x3395
    LDXI16 RP1,[RP0+0] ; fs.c:2171      LDXI16 RP1,[RP0+0]
.org 0x3398
    PUSH16 RP1 ; fs.c:2172      PUSH16 RP1
.org 0x339A
    LDXI16 RP1,[RP0+2] ; fs.c:2173      LDXI16 RP1,[RP0+2]
.org 0x339D
    PUSH16 RP1 ; fs.c:2174      PUSH16 RP1
.org 0x339F
    LDI16 RP0,0x0008 ; fs.c:2175      LDI16 RP0,8
.org 0x33A3
    ADD16 RP0,RP3 ; fs.c:2176      ADD16 RP0,RP3
.org 0x33A5
    PUSH16 RP0 ; fs.c:2177      PUSH16 RP0
.org 0x33A7
    CALL 0x4550 ; fs.c:2178      CALL fn_fat_raw_105
.org 0x33AA
    ADJSP +6 ; fs.c:2179      ADJSP +6
.org 0x33AC
    STXI16 [RP3+6],RP0 ; fs.c:2180      STXI16 [RP3+6],RP0
.org 0x33AF
    LDXI16 RP0,[RP3+6] ; fs.c:2181      LDXI16 RP0,[RP3+6]
.org 0x33B2
    OR R0,R1 ; fs.c:2182      OR R0,R1
.org 0x33B4
    BEQ +6 ; fs.c:2183      BEQ L_191
.org 0x33B6
    LDXI16 RP0,[RP3+6] ; fs.c:2185      LDXI16 RP0,[RP3+6]
.org 0x33B9
    JMP 0x35A5 ; fs.c:2186      JMP L_186
.org 0x33BC
    LDI16 RP0,0x0008 ; fs.c:2189      LDI16 RP0,8
.org 0x33C0
    ADD16 RP0,RP3 ; fs.c:2190      ADD16 RP0,RP3
.org 0x33C2
    LDI16 RP1,0x000C ; fs.c:2191      LDI16 RP1,12
.org 0x33C6
    ADD16 RP1,RP3 ; fs.c:2192      ADD16 RP1,RP3
.org 0x33C8
    CALL 0x4AC8 ; fs.c:2193      CALL __os_copy4
.org 0x33CB
    MOV16 RP0,RP1 ; fs.c:2194      MOV16 RP0,RP1
.org 0x33CD
    PUSH16 RP0 ; fs.c:2195      PUSH16 RP0
.org 0x33CF
    LDI16 RP0,0x0010 ; fs.c:2196      LDI16 RP0,16
.org 0x33D3
    ADD16 RP0,RP3 ; fs.c:2197      ADD16 RP0,RP3
.org 0x33D5
    LDI16 RP1,0xFFF8 ; fs.c:2198      LDI16 RP1,0xFFF8
.org 0x33D9
    STXI16 [RP0+0],RP1 ; fs.c:2199      STXI16 [RP0+0],RP1
.org 0x33DC
    LDI16 RP1,0x0FFF ; fs.c:2200      LDI16 RP1,0x0FFF
.org 0x33E0
    STXI16 [RP0+2],RP1 ; fs.c:2201      STXI16 [RP0+2],RP1
.org 0x33E3
    MOV16 RP1,RP0 ; fs.c:2202      MOV16 RP1,RP0
.org 0x33E5
    POP16 RP0 ; fs.c:2203      POP16 RP0
.org 0x33E7
    PUSH16 RP3 ; fs.c:2204      PUSH16 RP3
.org 0x33E9
    LDXI16 RP2,[RP0+2] ; fs.c:2205      LDXI16 RP2,[RP0+2]
.org 0x33EC
    LDXI16 RP3,[RP1+2] ; fs.c:2206      LDXI16 RP3,[RP1+2]
.org 0x33EF
    CMP16 RP2,RP3 ; fs.c:2207      CMP16 RP2,RP3
.org 0x33F1
    BLO +16 ; fs.c:2208      BLO L_195
.org 0x33F3
    BNE +20 ; fs.c:2209      BNE L_196
.org 0x33F5
    LDXI16 RP2,[RP0+0] ; fs.c:2210      LDXI16 RP2,[RP0+0]
.org 0x33F8
    LDXI16 RP3,[RP1+0] ; fs.c:2211      LDXI16 RP3,[RP1+0]
.org 0x33FB
    CMP16 RP2,RP3 ; fs.c:2212      CMP16 RP2,RP3
.org 0x33FD
    BLO +4 ; fs.c:2213      BLO L_195
.org 0x33FF
    BNE +8 ; fs.c:2214      BNE L_196
.org 0x3401
    JR +12 ; fs.c:2215      JR L_197
.org 0x3403
    LDI16 RP0,0x0000 ; fs.c:2217      LDI16 RP0,0
.org 0x3407
    JR +10 ; fs.c:2218      JR L_198
.org 0x3409
    LDI16 RP0,0x0001 ; fs.c:2220      LDI16 RP0,1
.org 0x340D
    JR +4 ; fs.c:2221      JR L_198
.org 0x340F
    LDI16 RP0,0x0001 ; fs.c:2223      LDI16 RP0,1
.org 0x3413
    POP16 RP3 ; fs.c:2225      POP16 RP3
.org 0x3415
    OR R0,R1 ; fs.c:2226      OR R0,R1
.org 0x3417
    BEQ +29 ; fs.c:2227      BEQ L_193
.org 0x3419
    LDI16 RP0,0x0014 ; fs.c:2229      LDI16 RP0,20
.org 0x341D
    ADD16 RP0,RP3 ; fs.c:2230      ADD16 RP0,RP3
.org 0x341F
    LDI16 RP1,0xFFFF ; fs.c:2231      LDI16 RP1,0xFFFF
.org 0x3423
    STXI16 [RP0+0],RP1 ; fs.c:2232      STXI16 [RP0+0],RP1
.org 0x3426
    LDI16 RP1,0x0FFF ; fs.c:2233      LDI16 RP1,0x0FFF
.org 0x342A
    STXI16 [RP0+2],RP1 ; fs.c:2234      STXI16 [RP0+2],RP1
.org 0x342D
    LDI16 RP1,0x0008 ; fs.c:2235      LDI16 RP1,8
.org 0x3431
    ADD16 RP1,RP3 ; fs.c:2236      ADD16 RP1,RP3
.org 0x3433
    CALL 0x4AC8 ; fs.c:2237      CALL __os_copy4
.org 0x3436
    LDI16 RP0,0x0008 ; fs.c:2240      LDI16 RP0,8
.org 0x343A
    ADD16 RP0,RP3 ; fs.c:2241      ADD16 RP0,RP3
.org 0x343C
    LDI16 RP1,0x000C ; fs.c:2242      LDI16 RP1,12
.org 0x3440
    ADD16 RP1,RP3 ; fs.c:2243      ADD16 RP1,RP3
.org 0x3442
    CALL 0x4AC8 ; fs.c:2244      CALL __os_copy4
.org 0x3445
    MOV16 RP0,RP1 ; fs.c:2245      MOV16 RP0,RP1
.org 0x3447
    LDI R4,0x00 ; fs.c:2246      LDI R4,0
.org 0x344A
    LDXI16 RP1,[RP0+0] ; fs.c:2247      LDXI16 RP1,[RP0+0]
.org 0x344D
    OR R4,R2 ; fs.c:2248      OR R4,R2
.org 0x344F
    OR R4,R3 ; fs.c:2249      OR R4,R3
.org 0x3451
    LDXI16 RP1,[RP0+2] ; fs.c:2250      LDXI16 RP1,[RP0+2]
.org 0x3454
    OR R4,R2 ; fs.c:2251      OR R4,R2
.org 0x3456
    OR R4,R3 ; fs.c:2252      OR R4,R3
.org 0x3458
    TEST R4,R4 ; fs.c:2253      TEST R4,R4
.org 0x345A
    LDI16 RP0,0x0000 ; fs.c:2254      LDI16 RP0,0
.org 0x345E
    BEQ +2 ; fs.c:2255      BEQ +2
.org 0x3460
    INC16 RP0 ; fs.c:2256      INC16 RP0
.org 0x3462
    OR R0,R1 ; fs.c:2257      OR R0,R1
.org 0x3464
    BEQ +101 ; fs.c:2258      BEQ L_203
.org 0x3466
    LDI16 RP0,0x0008 ; fs.c:2260      LDI16 RP0,8
.org 0x346A
    ADD16 RP0,RP3 ; fs.c:2261      ADD16 RP0,RP3
.org 0x346C
    LDI16 RP1,0x0010 ; fs.c:2262      LDI16 RP1,16
.org 0x3470
    ADD16 RP1,RP3 ; fs.c:2263      ADD16 RP1,RP3
.org 0x3472
    CALL 0x4AC8 ; fs.c:2264      CALL __os_copy4
.org 0x3475
    MOV16 RP0,RP1 ; fs.c:2265      MOV16 RP0,RP1
.org 0x3477
    PUSH16 RP0 ; fs.c:2266      PUSH16 RP0
.org 0x3479
    LDI16 RP0,0x0014 ; fs.c:2267      LDI16 RP0,20
.org 0x347D
    ADD16 RP0,RP3 ; fs.c:2268      ADD16 RP0,RP3
.org 0x347F
    LDI16 RP1,0xFFFF ; fs.c:2269      LDI16 RP1,0xFFFF
.org 0x3483
    STXI16 [RP0+0],RP1 ; fs.c:2270      STXI16 [RP0+0],RP1
.org 0x3486
    LDI16 RP1,0x0FFF ; fs.c:2271      LDI16 RP1,0x0FFF
.org 0x348A
    STXI16 [RP0+2],RP1 ; fs.c:2272      STXI16 [RP0+2],RP1
.org 0x348D
    MOV16 RP1,RP0 ; fs.c:2273      MOV16 RP1,RP0
.org 0x348F
    POP16 RP0 ; fs.c:2274      POP16 RP0
.org 0x3491
    PUSH16 RP3 ; fs.c:2275      PUSH16 RP3
.org 0x3493
    LDXI16 RP2,[RP0+2] ; fs.c:2276      LDXI16 RP2,[RP0+2]
.org 0x3496
    LDXI16 RP3,[RP1+2] ; fs.c:2277      LDXI16 RP3,[RP1+2]
.org 0x3499
    CMP16 RP2,RP3 ; fs.c:2278      CMP16 RP2,RP3
.org 0x349B
    BLO +16 ; fs.c:2279      BLO L_205
.org 0x349D
    BNE +20 ; fs.c:2280      BNE L_206
.org 0x349F
    LDXI16 RP2,[RP0+0] ; fs.c:2281      LDXI16 RP2,[RP0+0]
.org 0x34A2
    LDXI16 RP3,[RP1+0] ; fs.c:2282      LDXI16 RP3,[RP1+0]
.org 0x34A5
    CMP16 RP2,RP3 ; fs.c:2283      CMP16 RP2,RP3
.org 0x34A7
    BLO +4 ; fs.c:2284      BLO L_205
.org 0x34A9
    BNE +8 ; fs.c:2285      BNE L_206
.org 0x34AB
    JR +12 ; fs.c:2286      JR L_207
.org 0x34AD
    LDI16 RP0,0x0001 ; fs.c:2288      LDI16 RP0,1
.org 0x34B1
    JR +10 ; fs.c:2289      JR L_208
.org 0x34B3
    LDI16 RP0,0x0001 ; fs.c:2291      LDI16 RP0,1
.org 0x34B7
    JR +4 ; fs.c:2292      JR L_208
.org 0x34B9
    LDI16 RP0,0x0000 ; fs.c:2294      LDI16 RP0,0
.org 0x34BD
    POP16 RP3 ; fs.c:2296      POP16 RP3
.org 0x34BF
    OR R0,R1 ; fs.c:2297      OR R0,R1
.org 0x34C1
    LDI16 RP0,0x0000 ; fs.c:2298      LDI16 RP0,0
.org 0x34C5
    BEQ +2 ; fs.c:2299      BEQ +2
.org 0x34C7
    INC16 RP0 ; fs.c:2300      INC16 RP0
.org 0x34C9
    JR +4 ; fs.c:2301      JR L_204
.org 0x34CB
    LDI16 RP0,0x0000 ; fs.c:2303      LDI16 RP0,0
.org 0x34CF
    OR R0,R1 ; fs.c:2305      OR R0,R1
.org 0x34D1
    BNE +3 ; fs.c:2306      BNE +3
.org 0x34D3
    JMP 0x3572 ; fs.c:2307      JMP L_201
.org 0x34D6
    LDI16 RP0,0x0008 ; fs.c:2308      LDI16 RP0,8
.org 0x34DA
    ADD16 RP0,RP3 ; fs.c:2309      ADD16 RP0,RP3
.org 0x34DC
    LDI16 RP1,0x0018 ; fs.c:2310      LDI16 RP1,24
.org 0x34E0
    ADD16 RP1,RP3 ; fs.c:2311      ADD16 RP1,RP3
.org 0x34E2
    CALL 0x4AC8 ; fs.c:2312      CALL __os_copy4
.org 0x34E5
    MOV16 RP0,RP1 ; fs.c:2313      MOV16 RP0,RP1
.org 0x34E7
    LDXI16 RP1,[RP0+0] ; fs.c:2314      LDXI16 RP1,[RP0+0]
.org 0x34EA
    PUSH16 RP1 ; fs.c:2315      PUSH16 RP1
.org 0x34EC
    LDXI16 RP1,[RP0+2] ; fs.c:2316      LDXI16 RP1,[RP0+2]
.org 0x34EF
    PUSH16 RP1 ; fs.c:2317      PUSH16 RP1
.org 0x34F1
    CALL 0x3025 ; fs.c:2318      CALL c_6C6567616C
.org 0x34F4
    ADJSP +4 ; fs.c:2319      ADJSP +4
.org 0x34F6
    OR R0,R1 ; fs.c:2320      OR R0,R1
.org 0x34F8
    LDI16 RP0,0x0000 ; fs.c:2321      LDI16 RP0,0
.org 0x34FC
    BNE +2 ; fs.c:2322      BNE +2
.org 0x34FE
    INC16 RP0 ; fs.c:2323      INC16 RP0
.org 0x3500
    OR R0,R1 ; fs.c:2324      OR R0,R1
.org 0x3502
    BNE +94 ; fs.c:2325      BNE L_209
.org 0x3504
    LDI16 RP0,0x0008 ; fs.c:2327      LDI16 RP0,8
.org 0x3508
    ADD16 RP0,RP3 ; fs.c:2328      ADD16 RP0,RP3
.org 0x350A
    LDI16 RP1,0x001C ; fs.c:2329      LDI16 RP1,28
.org 0x350E
    ADD16 RP1,RP3 ; fs.c:2330      ADD16 RP1,RP3
.org 0x3510
    CALL 0x4AC8 ; fs.c:2331      CALL __os_copy4
.org 0x3513
    MOV16 RP0,RP1 ; fs.c:2332      MOV16 RP0,RP1
.org 0x3515
    PUSH16 RP0 ; fs.c:2333      PUSH16 RP0
.org 0x3517
    MOV16 RP0,RP3 ; fs.c:2334      MOV16 RP0,RP3
.org 0x3519
    LDI16 RP1,0x0020 ; fs.c:2335      LDI16 RP1,32
.org 0x351D
    ADD16 RP1,RP3 ; fs.c:2336      ADD16 RP1,RP3
.org 0x351F
    CALL 0x4AC8 ; fs.c:2337      CALL __os_copy4
.org 0x3522
    MOV16 RP0,RP1 ; fs.c:2338      MOV16 RP0,RP1
.org 0x3524
    MOV16 RP1,RP0 ; fs.c:2339      MOV16 RP1,RP0
.org 0x3526
    POP16 RP0 ; fs.c:2340      POP16 RP0
.org 0x3528
    PUSH16 RP3 ; fs.c:2341      PUSH16 RP3
.org 0x352A
    LDXI16 RP2,[RP0+2] ; fs.c:2342      LDXI16 RP2,[RP0+2]
.org 0x352D
    LDXI16 RP3,[RP1+2] ; fs.c:2343      LDXI16 RP3,[RP1+2]
.org 0x3530
    CMP16 RP2,RP3 ; fs.c:2344      CMP16 RP2,RP3
.org 0x3532
    BLO +16 ; fs.c:2345      BLO L_211
.org 0x3534
    BNE +20 ; fs.c:2346      BNE L_212
.org 0x3536
    LDXI16 RP2,[RP0+0] ; fs.c:2347      LDXI16 RP2,[RP0+0]
.org 0x3539
    LDXI16 RP3,[RP1+0] ; fs.c:2348      LDXI16 RP3,[RP1+0]
.org 0x353C
    CMP16 RP2,RP3 ; fs.c:2349      CMP16 RP2,RP3
.org 0x353E
    BLO +4 ; fs.c:2350      BLO L_211
.org 0x3540
    BNE +8 ; fs.c:2351      BNE L_212
.org 0x3542
    JR +12 ; fs.c:2352      JR L_213
.org 0x3544
    LDI16 RP0,0x0000 ; fs.c:2354      LDI16 RP0,0
.org 0x3548
    JR +10 ; fs.c:2355      JR L_214
.org 0x354A
    LDI16 RP0,0x0000 ; fs.c:2357      LDI16 RP0,0
.org 0x354E
    JR +4 ; fs.c:2358      JR L_214
.org 0x3550
    LDI16 RP0,0x0001 ; fs.c:2360      LDI16 RP0,1
.org 0x3554
    POP16 RP3 ; fs.c:2362      POP16 RP3
.org 0x3556
    OR R0,R1 ; fs.c:2363      OR R0,R1
.org 0x3558
    LDI16 RP0,0x0000 ; fs.c:2364      LDI16 RP0,0
.org 0x355C
    BEQ +2 ; fs.c:2365      BEQ +2
.org 0x355E
    INC16 RP0 ; fs.c:2366      INC16 RP0
.org 0x3560
    JR +4 ; fs.c:2367      JR L_210
.org 0x3562
    LDI16 RP0,0x0001 ; fs.c:2369      LDI16 RP0,1
.org 0x3566
    OR R0,R1 ; fs.c:2371      OR R0,R1
.org 0x3568
    LDI16 RP0,0x0000 ; fs.c:2372      LDI16 RP0,0
.org 0x356C
    BEQ +2 ; fs.c:2373      BEQ +2
.org 0x356E
    INC16 RP0 ; fs.c:2374      INC16 RP0
.org 0x3570
    JR +4 ; fs.c:2375      JR L_202
.org 0x3572
    LDI16 RP0,0x0000 ; fs.c:2377      LDI16 RP0,0
.org 0x3576
    OR R0,R1 ; fs.c:2379      OR R0,R1
.org 0x3578
    BEQ +6 ; fs.c:2380      BEQ L_199
.org 0x357A
    LDI16 RP0,0x7202 ; fs.c:2382      LDI16 RP0,0x7202
.org 0x357E
    JR +37 ; fs.c:2383      JR L_186
.org 0x3580
    LDXI16 RP0,[RP3+4] ; fs.c:2386      LDXI16 RP0,[RP3+4]
.org 0x3583
    PUSH16 RP0 ; fs.c:2387      PUSH16 RP0
.org 0x3585
    LDI16 RP0,0x0008 ; fs.c:2388      LDI16 RP0,8
.org 0x3589
    ADD16 RP0,RP3 ; fs.c:2389      ADD16 RP0,RP3
.org 0x358B
    LDI16 RP1,0x000C ; fs.c:2390      LDI16 RP1,12
.org 0x358F
    ADD16 RP1,RP3 ; fs.c:2391      ADD16 RP1,RP3
.org 0x3591
    CALL 0x4AC8 ; fs.c:2392      CALL __os_copy4
.org 0x3594
    MOV16 RP0,RP1 ; fs.c:2393      MOV16 RP0,RP1
.org 0x3596
    POP16 RP1 ; fs.c:2394      POP16 RP1
.org 0x3598
    CALL 0x4AC8 ; fs.c:2395      CALL __os_copy4
.org 0x359B
    LDI16 RP0,0x0000 ; fs.c:2396      LDI16 RP0,0x0000
.org 0x359F
    JR +4 ; fs.c:2397      JR L_186
.org 0x35A1
    LDI16 RP0,0x0000 ; fs.c:2399      LDI16 RP0,0
.org 0x35A5
    LDI16 RP1,0x0024 ; fs.c:2401      LDI16 RP1,36
.org 0x35A9
    ADD16 RP3,RP1 ; fs.c:2402      ADD16 RP3,RP1
.org 0x35AB
    RET ; fs.c:2403      RET
.org 0x35AC
    LDI16 RP1,0x0026 ; fs.c:2407      LDI16 RP1,38
.org 0x35B0
    SUB16 RP3,RP1 ; fs.c:2408      SUB16 RP3,RP1
.org 0x35B2
    LDI16 RP1,0xA000 ; fs.c:2409      LDI16 RP1,0xA000
.org 0x35B6
    CMP16 RP3,RP1 ; fs.c:2410      CMP16 RP3,RP1
.org 0x35B8
    BHS +3 ; fs.c:2411      BHS +3
.org 0x35BA
    JMP 0x4AC5 ; fs.c:2412      JMP __frame_fault
.org 0x35BD
    LDS16 RP0,[SP+12] ; fs.c:2413      LDS16 RP0,[SP+12]
.org 0x35C0
    STXI16 [RP3+0],RP0 ; fs.c:2414      STXI16 [RP3+0],RP0
.org 0x35C3
    LDS16 RP0,[SP+10] ; fs.c:2415      LDS16 RP0,[SP+10]
.org 0x35C6
    STXI16 [RP3+2],RP0 ; fs.c:2416      STXI16 [RP3+2],RP0
.org 0x35C9
    LDS16 RP0,[SP+8] ; fs.c:2417      LDS16 RP0,[SP+8]
.org 0x35CC
    STXI16 [RP3+4],RP0 ; fs.c:2418      STXI16 [RP3+4],RP0
.org 0x35CF
    LDS16 RP0,[SP+6] ; fs.c:2419      LDS16 RP0,[SP+6]
.org 0x35D2
    STXI16 [RP3+6],RP0 ; fs.c:2420      STXI16 [RP3+6],RP0
.org 0x35D5
    LDS16 RP0,[SP+4] ; fs.c:2421      LDS16 RP0,[SP+4]
.org 0x35D8
    STXI16 [RP3+8],RP0 ; fs.c:2422      STXI16 [RP3+8],RP0
.org 0x35DB
    LDS16 RP0,[SP+2] ; fs.c:2423      LDS16 RP0,[SP+2]
.org 0x35DE
    STXI16 [RP3+10],RP0 ; fs.c:2424      STXI16 [RP3+10],RP0
.org 0x35E1
    LD R0,[0x8422] ; fs.c:2433      LD R0,[c_77726974655F6C6F636B6564]
.org 0x35E5
    LDI R1,0x00 ; fs.c:2434      LDI R1,0
.org 0x35E8
    OR R0,R1 ; fs.c:2435      OR R0,R1
.org 0x35EA
    BEQ +7 ; fs.c:2436      BEQ L_224
.org 0x35EC
    LDI16 RP0,0x7206 ; fs.c:2438      LDI16 RP0,0x7206
.org 0x35F0
    JMP 0x38A9 ; fs.c:2439      JMP L_215
.org 0x35F3
    MOV16 RP0,RP3 ; fs.c:2442      MOV16 RP0,RP3
.org 0x35F5
    LDI16 RP1,0x001E ; fs.c:2443      LDI16 RP1,30
.org 0x35F9
    ADD16 RP1,RP3 ; fs.c:2444      ADD16 RP1,RP3
.org 0x35FB
    CALL 0x4AC8 ; fs.c:2445      CALL __os_copy4
.org 0x35FE
    MOV16 RP0,RP1 ; fs.c:2446      MOV16 RP0,RP1
.org 0x3600
    LDXI16 RP1,[RP0+0] ; fs.c:2447      LDXI16 RP1,[RP0+0]
.org 0x3603
    PUSH16 RP1 ; fs.c:2448      PUSH16 RP1
.org 0x3605
    LDXI16 RP1,[RP0+2] ; fs.c:2449      LDXI16 RP1,[RP0+2]
.org 0x3608
    PUSH16 RP1 ; fs.c:2450      PUSH16 RP1
.org 0x360A
    LDI16 RP0,0x000C ; fs.c:2451      LDI16 RP0,12
.org 0x360E
    ADD16 RP0,RP3 ; fs.c:2452      ADD16 RP0,RP3
.org 0x3610
    PUSH16 RP0 ; fs.c:2453      PUSH16 RP0
.org 0x3612
    CALL 0x3365 ; fs.c:2454      CALL c_6661745F676574
.org 0x3615
    ADJSP +6 ; fs.c:2455      ADJSP +6
.org 0x3617
    STXI16 [RP3+26],RP0 ; fs.c:2456      STXI16 [RP3+26],RP0
.org 0x361A
    LDXI16 RP0,[RP3+26] ; fs.c:2457      LDXI16 RP0,[RP3+26]
.org 0x361D
    OR R0,R1 ; fs.c:2458      OR R0,R1
.org 0x361F
    BEQ +6 ; fs.c:2459      BEQ L_226
.org 0x3621
    LDXI16 RP0,[RP3+26] ; fs.c:2461      LDXI16 RP0,[RP3+26]
.org 0x3624
    JMP 0x38A9 ; fs.c:2462      JMP L_215
.org 0x3627
    LDI16 RP0,0x000C ; fs.c:2465      LDI16 RP0,12
.org 0x362B
    ADD16 RP0,RP3 ; fs.c:2466      ADD16 RP0,RP3
.org 0x362D
    LDI16 RP1,0x001E ; fs.c:2467      LDI16 RP1,30
.org 0x3631
    ADD16 RP1,RP3 ; fs.c:2468      ADD16 RP1,RP3
.org 0x3633
    CALL 0x4AC8 ; fs.c:2469      CALL __os_copy4
.org 0x3636
    MOV16 RP0,RP1 ; fs.c:2470      MOV16 RP0,RP1
.org 0x3638
    PUSH16 RP0 ; fs.c:2471      PUSH16 RP0
.org 0x363A
    LDI16 RP0,0x0004 ; fs.c:2472      LDI16 RP0,4
.org 0x363E
    ADD16 RP0,RP3 ; fs.c:2473      ADD16 RP0,RP3
.org 0x3640
    LDI16 RP1,0x0022 ; fs.c:2474      LDI16 RP1,34
.org 0x3644
    ADD16 RP1,RP3 ; fs.c:2475      ADD16 RP1,RP3
.org 0x3646
    CALL 0x4AC8 ; fs.c:2476      CALL __os_copy4
.org 0x3649
    MOV16 RP0,RP1 ; fs.c:2477      MOV16 RP0,RP1
.org 0x364B
    MOV16 RP1,RP0 ; fs.c:2478      MOV16 RP1,RP0
.org 0x364D
    POP16 RP0 ; fs.c:2479      POP16 RP0
.org 0x364F
    PUSH16 RP3 ; fs.c:2480      PUSH16 RP3
.org 0x3651
    LDXI16 RP2,[RP0+2] ; fs.c:2481      LDXI16 RP2,[RP0+2]
.org 0x3654
    LDXI16 RP3,[RP1+2] ; fs.c:2482      LDXI16 RP3,[RP1+2]
.org 0x3657
    CMP16 RP2,RP3 ; fs.c:2483      CMP16 RP2,RP3
.org 0x3659
    BLO +16 ; fs.c:2484      BLO L_230
.org 0x365B
    BNE +20 ; fs.c:2485      BNE L_231
.org 0x365D
    LDXI16 RP2,[RP0+0] ; fs.c:2486      LDXI16 RP2,[RP0+0]
.org 0x3660
    LDXI16 RP3,[RP1+0] ; fs.c:2487      LDXI16 RP3,[RP1+0]
.org 0x3663
    CMP16 RP2,RP3 ; fs.c:2488      CMP16 RP2,RP3
.org 0x3665
    BLO +4 ; fs.c:2489      BLO L_230
.org 0x3667
    BNE +8 ; fs.c:2490      BNE L_231
.org 0x3669
    JR +12 ; fs.c:2491      JR L_232
.org 0x366B
    LDI16 RP0,0x0001 ; fs.c:2493      LDI16 RP0,1
.org 0x366F
    JR +10 ; fs.c:2494      JR L_233
.org 0x3671
    LDI16 RP0,0x0001 ; fs.c:2496      LDI16 RP0,1
.org 0x3675
    JR +4 ; fs.c:2497      JR L_233
.org 0x3677
    LDI16 RP0,0x0000 ; fs.c:2499      LDI16 RP0,0
.org 0x367B
    POP16 RP3 ; fs.c:2501      POP16 RP3
.org 0x367D
    OR R0,R1 ; fs.c:2502      OR R0,R1
.org 0x367F
    BEQ +7 ; fs.c:2503      BEQ L_228
.org 0x3681
    LDI16 RP0,0x7202 ; fs.c:2505      LDI16 RP0,0x7202
.org 0x3685
    JMP 0x38A9 ; fs.c:2506      JMP L_215
.org 0x3688
    LDI16 RP0,0x0000 ; fs.c:2509      LDI16 RP0,0x0000
.org 0x368C
    LDI R1,0x00 ; fs.c:2510      LDI R1,0
.org 0x368F
    ST [0x8843],R0 ; fs.c:2511      ST [g_cache_valid_2081+0],R0
.org 0x3693
    LDI16 RP0,0x842B ; fs.c:2512      LDI16 RP0,c_6661745F7374617274
.org 0x3697
    LDI16 RP1,0x001E ; fs.c:2513      LDI16 RP1,30
.org 0x369B
    ADD16 RP1,RP3 ; fs.c:2514      ADD16 RP1,RP3
.org 0x369D
    CALL 0x4AC8 ; fs.c:2515      CALL __os_copy4
.org 0x36A0
    MOV16 RP0,RP1 ; fs.c:2516      MOV16 RP0,RP1
.org 0x36A2
    PUSH16 RP0 ; fs.c:2517      PUSH16 RP0
.org 0x36A4
    MOV16 RP0,RP3 ; fs.c:2518      MOV16 RP0,RP3
.org 0x36A6
    LDI16 RP1,0x0022 ; fs.c:2519      LDI16 RP1,34
.org 0x36AA
    ADD16 RP1,RP3 ; fs.c:2520      ADD16 RP1,RP3
.org 0x36AC
    CALL 0x4AC8 ; fs.c:2521      CALL __os_copy4
.org 0x36AF
    MOV16 RP0,RP1 ; fs.c:2522      MOV16 RP0,RP1
.org 0x36B1
    LDI R2,0x07 ; fs.c:2523      LDI R2,7
.org 0x36B4
    ANDI R2,0x1F ; fs.c:2524      ANDI R2,31
.org 0x36B7
    BEQ +36 ; fs.c:2525      BEQ L_235
.org 0x36B9
    LDXI R4,[RP0+3] ; fs.c:2527      LDXI R4,[RP0+3]
.org 0x36BC
    SHR R4 ; fs.c:2528      SHR R4
.org 0x36BE
    STXI [RP0+3],R4 ; fs.c:2529      STXI [RP0+3],R4
.org 0x36C1
    LDXI R4,[RP0+2] ; fs.c:2530      LDXI R4,[RP0+2]
.org 0x36C4
    RCR R4 ; fs.c:2531      RCR R4
.org 0x36C6
    STXI [RP0+2],R4 ; fs.c:2532      STXI [RP0+2],R4
.org 0x36C9
    LDXI R4,[RP0+1] ; fs.c:2533      LDXI R4,[RP0+1]
.org 0x36CC
    RCR R4 ; fs.c:2534      RCR R4
.org 0x36CE
    STXI [RP0+1],R4 ; fs.c:2535      STXI [RP0+1],R4
.org 0x36D1
    LDXI R4,[RP0+0] ; fs.c:2536      LDXI R4,[RP0+0]
.org 0x36D4
    RCR R4 ; fs.c:2537      RCR R4
.org 0x36D6
    STXI [RP0+0],R4 ; fs.c:2538      STXI [RP0+0],R4
.org 0x36D9
    DEC R2 ; fs.c:2539      DEC R2
.org 0x36DB
    BNE -36 ; fs.c:2540      BNE L_234
.org 0x36DD
    MOV16 RP1,RP0 ; fs.c:2542      MOV16 RP1,RP0
.org 0x36DF
    POP16 RP0 ; fs.c:2543      POP16 RP0
.org 0x36E1
    PUSH16 RP3 ; fs.c:2544      PUSH16 RP3
.org 0x36E3
    LDXI16 RP2,[RP0+0] ; fs.c:2545      LDXI16 RP2,[RP0+0]
.org 0x36E6
    LDXI16 RP3,[RP1+0] ; fs.c:2546      LDXI16 RP3,[RP1+0]
.org 0x36E9
    ADD16 RP2,RP3 ; fs.c:2547      ADD16 RP2,RP3
.org 0x36EB
    STXI16 [RP0+0],RP2 ; fs.c:2548      STXI16 [RP0+0],RP2
.org 0x36EE
    LDXI16 RP2,[RP0+2] ; fs.c:2549      LDXI16 RP2,[RP0+2]
.org 0x36F1
    LDXI16 RP3,[RP1+2] ; fs.c:2550      LDXI16 RP3,[RP1+2]
.org 0x36F4
    ADC16 RP2,RP3 ; fs.c:2551      ADC16 RP2,RP3
.org 0x36F6
    STXI16 [RP0+2],RP2 ; fs.c:2552      STXI16 [RP0+2],RP2
.org 0x36F9
    POP16 RP3 ; fs.c:2553      POP16 RP3
.org 0x36FB
    LDI16 RP1,0x0010 ; fs.c:2554      LDI16 RP1,16
.org 0x36FF
    ADD16 RP1,RP3 ; fs.c:2555      ADD16 RP1,RP3
.org 0x3701
    CALL 0x4AC8 ; fs.c:2556      CALL __os_copy4
.org 0x3704
    MOV16 RP0,RP3 ; fs.c:2557      MOV16 RP0,RP3
.org 0x3706
    LDI16 RP1,0x001E ; fs.c:2558      LDI16 RP1,30
.org 0x370A
    ADD16 RP1,RP3 ; fs.c:2559      ADD16 RP1,RP3
.org 0x370C
    CALL 0x4AC8 ; fs.c:2560      CALL __os_copy4
.org 0x370F
    MOV16 RP0,RP1 ; fs.c:2561      MOV16 RP0,RP1
.org 0x3711
    LDX16 RP0,[RP0] ; fs.c:2562      LDX16 RP0,[RP0]
.org 0x3713
    ANDI R0,0x7F ; fs.c:2563      ANDI R0,127
.org 0x3716
    LDI R1,0x00 ; fs.c:2564      LDI R1,0
.org 0x3719
    SHL R0 ; fs.c:2565      SHL R0
.org 0x371B
    RCL R1 ; fs.c:2566      RCL R1
.org 0x371D
    SHL R0 ; fs.c:2567      SHL R0
.org 0x371F
    RCL R1 ; fs.c:2568      RCL R1
.org 0x3721
    STXI16 [RP3+24],RP0 ; fs.c:2569      STXI16 [RP3+24],RP0
.org 0x3724
    LDI16 RP0,0x0000 ; fs.c:2571      LDI16 RP0,0x0000
.org 0x3728
    STXI16 [RP3+28],RP0 ; fs.c:2572      STXI16 [RP3+28],RP0
.org 0x372B
    LDXI16 RP0,[RP3+28] ; fs.c:2574      LDXI16 RP0,[RP3+28]
.org 0x372E
    LDI16 RP1,0x0002 ; fs.c:2575      LDI16 RP1,0x0002
.org 0x3732
    CMP16 RP0,RP1 ; fs.c:2576      CMP16 RP0,RP1
.org 0x3734
    BLO +3 ; fs.c:2577      BLO +3
.org 0x3736
    JMP 0x389F ; fs.c:2578      JMP L_239
.org 0x3739
    LDI16 RP0,0x0010 ; fs.c:2580      LDI16 RP0,16
.org 0x373D
    ADD16 RP0,RP3 ; fs.c:2581      ADD16 RP0,RP3
.org 0x373F
    LDI16 RP1,0x001E ; fs.c:2582      LDI16 RP1,30
.org 0x3743
    ADD16 RP1,RP3 ; fs.c:2583      ADD16 RP1,RP3
.org 0x3745
    CALL 0x4AC8 ; fs.c:2584      CALL __os_copy4
.org 0x3748
    MOV16 RP0,RP1 ; fs.c:2585      MOV16 RP0,RP1
.org 0x374A
    LDXI16 RP1,[RP0+0] ; fs.c:2586      LDXI16 RP1,[RP0+0]
.org 0x374D
    PUSH16 RP1 ; fs.c:2587      PUSH16 RP1
.org 0x374F
    LDXI16 RP1,[RP0+2] ; fs.c:2588      LDXI16 RP1,[RP0+2]
.org 0x3752
    PUSH16 RP1 ; fs.c:2589      PUSH16 RP1
.org 0x3754
    LDI16 RP0,0x8022 ; fs.c:2590      LDI16 RP0,c_736563746F72
.org 0x3758
    PUSH16 RP0 ; fs.c:2591      PUSH16 RP0
.org 0x375A
    CALL 0x3114 ; fs.c:2592      CALL c_726561645F736563746F72
.org 0x375D
    ADJSP +6 ; fs.c:2593      ADJSP +6
.org 0x375F
    STXI16 [RP3+26],RP0 ; fs.c:2594      STXI16 [RP3+26],RP0
.org 0x3762
    LDXI16 RP0,[RP3+26] ; fs.c:2595      LDXI16 RP0,[RP3+26]
.org 0x3765
    OR R0,R1 ; fs.c:2596      OR R0,R1
.org 0x3767
    BEQ +17 ; fs.c:2597      BEQ L_241
.org 0x3769
    LDI16 RP0,0x0001 ; fs.c:2599      LDI16 RP0,0x0001
.org 0x376D
    LDI R1,0x00 ; fs.c:2600      LDI R1,0
.org 0x3770
    ST [0x8422],R0 ; fs.c:2601      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x3774
    LDXI16 RP0,[RP3+26] ; fs.c:2602      LDXI16 RP0,[RP3+26]
.org 0x3777
    JMP 0x38A9 ; fs.c:2603      JMP L_215
.org 0x377A
    LDI16 RP0,0x001E ; fs.c:2607      LDI16 RP0,30
.org 0x377E
    ADD16 RP0,RP3 ; fs.c:2608      ADD16 RP0,RP3
.org 0x3780
    PUSH16 RP0 ; fs.c:2609      PUSH16 RP0
.org 0x3782
    LDI16 RP0,0x8022 ; fs.c:2610      LDI16 RP0,c_736563746F72
.org 0x3786
    LDXI16 RP1,[RP3+24] ; fs.c:2611      LDXI16 RP1,[RP3+24]
.org 0x3789
    ADD16 RP0,RP1 ; fs.c:2612      ADD16 RP0,RP1
.org 0x378B
    PUSH16 RP0 ; fs.c:2613      PUSH16 RP0
.org 0x378D
    CALL 0x2C0E ; fs.c:2614      CALL c_6765743332
.org 0x3790
    ADJSP +4 ; fs.c:2615      ADJSP +4
.org 0x3792
    LDI16 RP0,0x001E ; fs.c:2616      LDI16 RP0,30
.org 0x3796
    ADD16 RP0,RP3 ; fs.c:2617      ADD16 RP0,RP3
.org 0x3798
    LDI R4,0x00 ; fs.c:2618      LDI R4,0
.org 0x379B
    STXI [RP0+0],R4 ; fs.c:2619      STXI [RP0+0],R4
.org 0x379E
    LDI R4,0x00 ; fs.c:2620      LDI R4,0
.org 0x37A1
    STXI [RP0+1],R4 ; fs.c:2621      STXI [RP0+1],R4
.org 0x37A4
    LDI R4,0x00 ; fs.c:2622      LDI R4,0
.org 0x37A7
    STXI [RP0+2],R4 ; fs.c:2623      STXI [RP0+2],R4
.org 0x37AA
    LDXI R4,[RP0+3] ; fs.c:2624      LDXI R4,[RP0+3]
.org 0x37AD
    ANDI R4,0xF0 ; fs.c:2625      ANDI R4,240
.org 0x37B0
    STXI [RP0+3],R4 ; fs.c:2626      STXI [RP0+3],R4
.org 0x37B3
    LDI16 RP1,0x0014 ; fs.c:2627      LDI16 RP1,20
.org 0x37B7
    ADD16 RP1,RP3 ; fs.c:2628      ADD16 RP1,RP3
.org 0x37B9
    CALL 0x4AC8 ; fs.c:2629      CALL __os_copy4
.org 0x37BC
    LDI16 RP0,0x8022 ; fs.c:2630      LDI16 RP0,c_736563746F72
.org 0x37C0
    LDXI16 RP1,[RP3+24] ; fs.c:2631      LDXI16 RP1,[RP3+24]
.org 0x37C3
    ADD16 RP0,RP1 ; fs.c:2632      ADD16 RP0,RP1
.org 0x37C5
    PUSH16 RP0 ; fs.c:2633      PUSH16 RP0
.org 0x37C7
    LDI16 RP0,0x0014 ; fs.c:2634      LDI16 RP0,20
.org 0x37CB
    ADD16 RP0,RP3 ; fs.c:2635      ADD16 RP0,RP3
.org 0x37CD
    LDI16 RP1,0x001E ; fs.c:2636      LDI16 RP1,30
.org 0x37D1
    ADD16 RP1,RP3 ; fs.c:2637      ADD16 RP1,RP3
.org 0x37D3
    CALL 0x4AC8 ; fs.c:2638      CALL __os_copy4
.org 0x37D6
    MOV16 RP0,RP1 ; fs.c:2639      MOV16 RP0,RP1
.org 0x37D8
    PUSH16 RP0 ; fs.c:2640      PUSH16 RP0
.org 0x37DA
    LDI16 RP0,0x0008 ; fs.c:2641      LDI16 RP0,8
.org 0x37DE
    ADD16 RP0,RP3 ; fs.c:2642      ADD16 RP0,RP3
.org 0x37E0
    LDI16 RP1,0x0022 ; fs.c:2643      LDI16 RP1,34
.org 0x37E4
    ADD16 RP1,RP3 ; fs.c:2644      ADD16 RP1,RP3
.org 0x37E6
    CALL 0x4AC8 ; fs.c:2645      CALL __os_copy4
.org 0x37E9
    MOV16 RP0,RP1 ; fs.c:2646      MOV16 RP0,RP1
.org 0x37EB
    MOV16 RP1,RP0 ; fs.c:2647      MOV16 RP1,RP0
.org 0x37ED
    POP16 RP0 ; fs.c:2648      POP16 RP0
.org 0x37EF
    PUSH16 RP3 ; fs.c:2649      PUSH16 RP3
.org 0x37F1
    LDXI16 RP2,[RP0+0] ; fs.c:2650      LDXI16 RP2,[RP0+0]
.org 0x37F4
    LDXI16 RP3,[RP1+0] ; fs.c:2651      LDXI16 RP3,[RP1+0]
.org 0x37F7
    OR R4,R6 ; fs.c:2652      OR R4,R6
.org 0x37F9
    OR R5,R7 ; fs.c:2653      OR R5,R7
.org 0x37FB
    STXI16 [RP0+0],RP2 ; fs.c:2654      STXI16 [RP0+0],RP2
.org 0x37FE
    LDXI16 RP2,[RP0+2] ; fs.c:2655      LDXI16 RP2,[RP0+2]
.org 0x3801
    LDXI16 RP3,[RP1+2] ; fs.c:2656      LDXI16 RP3,[RP1+2]
.org 0x3804
    OR R4,R6 ; fs.c:2657      OR R4,R6
.org 0x3806
    OR R5,R7 ; fs.c:2658      OR R5,R7
.org 0x3808
    STXI16 [RP0+2],RP2 ; fs.c:2659      STXI16 [RP0+2],RP2
.org 0x380B
    POP16 RP3 ; fs.c:2660      POP16 RP3
.org 0x380D
    LDXI16 RP1,[RP0+0] ; fs.c:2661      LDXI16 RP1,[RP0+0]
.org 0x3810
    PUSH16 RP1 ; fs.c:2662      PUSH16 RP1
.org 0x3812
    LDXI16 RP1,[RP0+2] ; fs.c:2663      LDXI16 RP1,[RP0+2]
.org 0x3815
    PUSH16 RP1 ; fs.c:2664      PUSH16 RP1
.org 0x3817
    CALL 0x2E34 ; fs.c:2665      CALL c_7075743332
.org 0x381A
    ADJSP +6 ; fs.c:2666      ADJSP +6
.org 0x381C
    LDI16 RP0,0x0010 ; fs.c:2668      LDI16 RP0,16
.org 0x3820
    ADD16 RP0,RP3 ; fs.c:2669      ADD16 RP0,RP3
.org 0x3822
    LDI16 RP1,0x001E ; fs.c:2670      LDI16 RP1,30
.org 0x3826
    ADD16 RP1,RP3 ; fs.c:2671      ADD16 RP1,RP3
.org 0x3828
    CALL 0x4AC8 ; fs.c:2672      CALL __os_copy4
.org 0x382B
    MOV16 RP0,RP1 ; fs.c:2673      MOV16 RP0,RP1
.org 0x382D
    LDXI16 RP1,[RP0+0] ; fs.c:2674      LDXI16 RP1,[RP0+0]
.org 0x3830
    PUSH16 RP1 ; fs.c:2675      PUSH16 RP1
.org 0x3832
    LDXI16 RP1,[RP0+2] ; fs.c:2676      LDXI16 RP1,[RP0+2]
.org 0x3835
    PUSH16 RP1 ; fs.c:2677      PUSH16 RP1
.org 0x3837
    CALL 0x3185 ; fs.c:2678      CALL c_77726974655F736563746F72
.org 0x383A
    ADJSP +4 ; fs.c:2679      ADJSP +4
.org 0x383C
    STXI16 [RP3+26],RP0 ; fs.c:2680      STXI16 [RP3+26],RP0
.org 0x383F
    LDXI16 RP0,[RP3+26] ; fs.c:2681      LDXI16 RP0,[RP3+26]
.org 0x3842
    OR R0,R1 ; fs.c:2682      OR R0,R1
.org 0x3844
    BEQ +5 ; fs.c:2683      BEQ L_244
.org 0x3846
    LDXI16 RP0,[RP3+26] ; fs.c:2685      LDXI16 RP0,[RP3+26]
.org 0x3849
    JR +94 ; fs.c:2686      JR L_215
.org 0x384B
    LDI16 RP0,0x0010 ; fs.c:2688      LDI16 RP0,16
.org 0x384F
    ADD16 RP0,RP3 ; fs.c:2689      ADD16 RP0,RP3
.org 0x3851
    LDI16 RP1,0x001E ; fs.c:2690      LDI16 RP1,30
.org 0x3855
    ADD16 RP1,RP3 ; fs.c:2691      ADD16 RP1,RP3
.org 0x3857
    CALL 0x4AC8 ; fs.c:2692      CALL __os_copy4
.org 0x385A
    MOV16 RP0,RP1 ; fs.c:2693      MOV16 RP0,RP1
.org 0x385C
    PUSH16 RP0 ; fs.c:2694      PUSH16 RP0
.org 0x385E
    LDI16 RP0,0x842F ; fs.c:2695      LDI16 RP0,c_6661745F73697A65
.org 0x3862
    LDI16 RP1,0x0022 ; fs.c:2696      LDI16 RP1,34
.org 0x3866
    ADD16 RP1,RP3 ; fs.c:2697      ADD16 RP1,RP3
.org 0x3868
    CALL 0x4AC8 ; fs.c:2698      CALL __os_copy4
.org 0x386B
    MOV16 RP0,RP1 ; fs.c:2699      MOV16 RP0,RP1
.org 0x386D
    MOV16 RP1,RP0 ; fs.c:2700      MOV16 RP1,RP0
.org 0x386F
    POP16 RP0 ; fs.c:2701      POP16 RP0
.org 0x3871
    PUSH16 RP3 ; fs.c:2702      PUSH16 RP3
.org 0x3873
    LDXI16 RP2,[RP0+0] ; fs.c:2703      LDXI16 RP2,[RP0+0]
.org 0x3876
    LDXI16 RP3,[RP1+0] ; fs.c:2704      LDXI16 RP3,[RP1+0]
.org 0x3879
    ADD16 RP2,RP3 ; fs.c:2705      ADD16 RP2,RP3
.org 0x387B
    STXI16 [RP0+0],RP2 ; fs.c:2706      STXI16 [RP0+0],RP2
.org 0x387E
    LDXI16 RP2,[RP0+2] ; fs.c:2707      LDXI16 RP2,[RP0+2]
.org 0x3881
    LDXI16 RP3,[RP1+2] ; fs.c:2708      LDXI16 RP3,[RP1+2]
.org 0x3884
    ADC16 RP2,RP3 ; fs.c:2709      ADC16 RP2,RP3
.org 0x3886
    STXI16 [RP0+2],RP2 ; fs.c:2710      STXI16 [RP0+2],RP2
.org 0x3889
    POP16 RP3 ; fs.c:2711      POP16 RP3
.org 0x388B
    LDI16 RP1,0x0010 ; fs.c:2712      LDI16 RP1,16
.org 0x388F
    ADD16 RP1,RP3 ; fs.c:2713      ADD16 RP1,RP3
.org 0x3891
    CALL 0x4AC8 ; fs.c:2714      CALL __os_copy4
.org 0x3894
    LDXI16 RP0,[RP3+28] ; fs.c:2718      LDXI16 RP0,[RP3+28]
.org 0x3897
    INC16 RP0 ; fs.c:2719      INC16 RP0
.org 0x3899
    STXI16 [RP3+28],RP0 ; fs.c:2720      STXI16 [RP3+28],RP0
.org 0x389C
    JMP 0x372B ; fs.c:2721      JMP L_237
.org 0x389F
    LDI16 RP0,0x0000 ; fs.c:2725      LDI16 RP0,0x0000
.org 0x38A3
    JR +4 ; fs.c:2726      JR L_215
.org 0x38A5
    LDI16 RP0,0x0000 ; fs.c:2728      LDI16 RP0,0
.org 0x38A9
    LDI16 RP1,0x0026 ; fs.c:2730      LDI16 RP1,38
.org 0x38AD
    ADD16 RP3,RP1 ; fs.c:2731      ADD16 RP3,RP1
.org 0x38AF
    RET ; fs.c:2732      RET
.org 0x38B0
    LDI16 RP1,0x0020 ; fs.c:2736      LDI16 RP1,32
.org 0x38B4
    SUB16 RP3,RP1 ; fs.c:2737      SUB16 RP3,RP1
.org 0x38B6
    LDI16 RP1,0xA000 ; fs.c:2738      LDI16 RP1,0xA000
.org 0x38BA
    CMP16 RP3,RP1 ; fs.c:2739      CMP16 RP3,RP1
.org 0x38BC
    BHS +3 ; fs.c:2740      BHS +3
.org 0x38BE
    JMP 0x4AC5 ; fs.c:2741      JMP __frame_fault
.org 0x38C1
    LDS16 RP0,[SP+2] ; fs.c:2742      LDS16 RP0,[SP+2]
.org 0x38C4
    STXI16 [RP3+0],RP0 ; fs.c:2743      STXI16 [RP3+0],RP0
.org 0x38C7
    LDI16 RP0,0x8433 ; fs.c:2750      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x38CB
    LDI16 RP1,0x0010 ; fs.c:2751      LDI16 RP1,16
.org 0x38CF
    ADD16 RP1,RP3 ; fs.c:2752      ADD16 RP1,RP3
.org 0x38D1
    CALL 0x4AC8 ; fs.c:2753      CALL __os_copy4
.org 0x38D4
    MOV16 RP0,RP1 ; fs.c:2754      MOV16 RP0,RP1
.org 0x38D6
    LDI16 RP1,0x000A ; fs.c:2755      LDI16 RP1,10
.org 0x38DA
    ADD16 RP1,RP3 ; fs.c:2756      ADD16 RP1,RP3
.org 0x38DC
    CALL 0x4AC8 ; fs.c:2757      CALL __os_copy4
.org 0x38DF
    LDI16 RP0,0x000A ; fs.c:2758      LDI16 RP0,10
.org 0x38E3
    ADD16 RP0,RP3 ; fs.c:2759      ADD16 RP0,RP3
.org 0x38E5
    LDI16 RP1,0x0010 ; fs.c:2760      LDI16 RP1,16
.org 0x38E9
    ADD16 RP1,RP3 ; fs.c:2761      ADD16 RP1,RP3
.org 0x38EB
    CALL 0x4AC8 ; fs.c:2762      CALL __os_copy4
.org 0x38EE
    MOV16 RP0,RP1 ; fs.c:2763      MOV16 RP0,RP1
.org 0x38F0
    LDI16 RP1,0x0006 ; fs.c:2764      LDI16 RP1,6
.org 0x38F4
    ADD16 RP1,RP3 ; fs.c:2765      ADD16 RP1,RP3
.org 0x38F6
    CALL 0x4AC8 ; fs.c:2766      CALL __os_copy4
.org 0x38F9
    LDI16 RP0,0x0006 ; fs.c:2769      LDI16 RP0,6
.org 0x38FD
    ADD16 RP0,RP3 ; fs.c:2770      ADD16 RP0,RP3
.org 0x38FF
    LDI16 RP1,0x0010 ; fs.c:2771      LDI16 RP1,16
.org 0x3903
    ADD16 RP1,RP3 ; fs.c:2772      ADD16 RP1,RP3
.org 0x3905
    CALL 0x4AC8 ; fs.c:2773      CALL __os_copy4
.org 0x3908
    MOV16 RP0,RP1 ; fs.c:2774      MOV16 RP0,RP1
.org 0x390A
    LDXI16 RP1,[RP0+0] ; fs.c:2775      LDXI16 RP1,[RP0+0]
.org 0x390D
    PUSH16 RP1 ; fs.c:2776      PUSH16 RP1
.org 0x390F
    LDXI16 RP1,[RP0+2] ; fs.c:2777      LDXI16 RP1,[RP0+2]
.org 0x3912
    PUSH16 RP1 ; fs.c:2778      PUSH16 RP1
.org 0x3914
    LDI16 RP0,0x0002 ; fs.c:2779      LDI16 RP0,2
.org 0x3918
    ADD16 RP0,RP3 ; fs.c:2780      ADD16 RP0,RP3
.org 0x391A
    PUSH16 RP0 ; fs.c:2781      PUSH16 RP0
.org 0x391C
    CALL 0x4550 ; fs.c:2782      CALL fn_fat_raw_105
.org 0x391F
    ADJSP +6 ; fs.c:2783      ADJSP +6
.org 0x3921
    STXI16 [RP3+14],RP0 ; fs.c:2784      STXI16 [RP3+14],RP0
.org 0x3924
    LDXI16 RP0,[RP3+14] ; fs.c:2785      LDXI16 RP0,[RP3+14]
.org 0x3927
    OR R0,R1 ; fs.c:2786      OR R0,R1
.org 0x3929
    BEQ +6 ; fs.c:2787      BEQ L_258
.org 0x392B
    LDXI16 RP0,[RP3+14] ; fs.c:2789      LDXI16 RP0,[RP3+14]
.org 0x392E
    JMP 0x3BBA ; fs.c:2790      JMP L_246
.org 0x3931
    LDI16 RP0,0x0002 ; fs.c:2793      LDI16 RP0,2
.org 0x3935
    ADD16 RP0,RP3 ; fs.c:2794      ADD16 RP0,RP3
.org 0x3937
    LDI16 RP1,0x0010 ; fs.c:2795      LDI16 RP1,16
.org 0x393B
    ADD16 RP1,RP3 ; fs.c:2796      ADD16 RP1,RP3
.org 0x393D
    CALL 0x4AC8 ; fs.c:2797      CALL __os_copy4
.org 0x3940
    MOV16 RP0,RP1 ; fs.c:2798      MOV16 RP0,RP1
.org 0x3942
    LDI R4,0x00 ; fs.c:2799      LDI R4,0
.org 0x3945
    LDXI16 RP1,[RP0+0] ; fs.c:2800      LDXI16 RP1,[RP0+0]
.org 0x3948
    OR R4,R2 ; fs.c:2801      OR R4,R2
.org 0x394A
    OR R4,R3 ; fs.c:2802      OR R4,R3
.org 0x394C
    LDXI16 RP1,[RP0+2] ; fs.c:2803      LDXI16 RP1,[RP0+2]
.org 0x394F
    OR R4,R2 ; fs.c:2804      OR R4,R2
.org 0x3951
    OR R4,R3 ; fs.c:2805      OR R4,R3
.org 0x3953
    TEST R4,R4 ; fs.c:2806      TEST R4,R4
.org 0x3955
    LDI16 RP0,0x0000 ; fs.c:2807      LDI16 RP0,0
.org 0x3959
    BNE +2 ; fs.c:2808      BNE +2
.org 0x395B
    INC16 RP0 ; fs.c:2809      INC16 RP0
.org 0x395D
    OR R0,R1 ; fs.c:2810      OR R0,R1
.org 0x395F
    BNE +3 ; fs.c:2811      BNE +3
.org 0x3961
    JMP 0x3AA5 ; fs.c:2812      JMP L_260
.org 0x3964
    LDI16 RP0,0x0006 ; fs.c:2813      LDI16 RP0,6
.org 0x3968
    ADD16 RP0,RP3 ; fs.c:2814      ADD16 RP0,RP3
.org 0x396A
    LDI16 RP1,0x0014 ; fs.c:2815      LDI16 RP1,20
.org 0x396E
    ADD16 RP1,RP3 ; fs.c:2816      ADD16 RP1,RP3
.org 0x3970
    CALL 0x4AC8 ; fs.c:2817      CALL __os_copy4
.org 0x3973
    MOV16 RP0,RP1 ; fs.c:2818      MOV16 RP0,RP1
.org 0x3975
    LDXI16 RP1,[RP0+0] ; fs.c:2819      LDXI16 RP1,[RP0+0]
.org 0x3978
    PUSH16 RP1 ; fs.c:2820      PUSH16 RP1
.org 0x397A
    LDXI16 RP1,[RP0+2] ; fs.c:2821      LDXI16 RP1,[RP0+2]
.org 0x397D
    PUSH16 RP1 ; fs.c:2822      PUSH16 RP1
.org 0x397F
    LDI16 RP0,0x0000 ; fs.c:2823      LDI16 RP0,0x0000
.org 0x3983
    MOV16 RP2,RP0 ; fs.c:2824      MOV16 RP2,RP0
.org 0x3985
    LDI16 RP0,0x0018 ; fs.c:2825      LDI16 RP0,24
.org 0x3989
    ADD16 RP0,RP3 ; fs.c:2826      ADD16 RP0,RP3
.org 0x398B
    STX16 [RP0],RP2 ; fs.c:2827      STX16 [RP0],RP2
.org 0x398D
    LDI16 RP1,0x0000 ; fs.c:2828      LDI16 RP1,0
.org 0x3991
    TEST R5,R5 ; fs.c:2829      TEST R5,R5
.org 0x3993
    BPL +4 ; fs.c:2830      BPL +4
.org 0x3995
    LDI16 RP1,0xFFFF ; fs.c:2831      LDI16 RP1,65535
.org 0x3999
    STXI16 [RP0+2],RP1 ; fs.c:2832      STXI16 [RP0+2],RP1
.org 0x399C
    LDXI16 RP1,[RP0+0] ; fs.c:2833      LDXI16 RP1,[RP0+0]
.org 0x399F
    PUSH16 RP1 ; fs.c:2834      PUSH16 RP1
.org 0x39A1
    LDXI16 RP1,[RP0+2] ; fs.c:2835      LDXI16 RP1,[RP0+2]
.org 0x39A4
    PUSH16 RP1 ; fs.c:2836      PUSH16 RP1
.org 0x39A6
    LDI16 RP0,0x001C ; fs.c:2837      LDI16 RP0,28
.org 0x39AA
    ADD16 RP0,RP3 ; fs.c:2838      ADD16 RP0,RP3
.org 0x39AC
    LDI16 RP1,0xFFFF ; fs.c:2839      LDI16 RP1,0xFFFF
.org 0x39B0
    STXI16 [RP0+0],RP1 ; fs.c:2840      STXI16 [RP0+0],RP1
.org 0x39B3
    LDI16 RP1,0x0FFF ; fs.c:2841      LDI16 RP1,0x0FFF
.org 0x39B7
    STXI16 [RP0+2],RP1 ; fs.c:2842      STXI16 [RP0+2],RP1
.org 0x39BA
    LDXI16 RP1,[RP0+0] ; fs.c:2843      LDXI16 RP1,[RP0+0]
.org 0x39BD
    PUSH16 RP1 ; fs.c:2844      PUSH16 RP1
.org 0x39BF
    LDXI16 RP1,[RP0+2] ; fs.c:2845      LDXI16 RP1,[RP0+2]
.org 0x39C2
    PUSH16 RP1 ; fs.c:2846      PUSH16 RP1
.org 0x39C4
    CALL 0x35AC ; fs.c:2847      CALL c_6661745F736574
.org 0x39C7
    ADJSP +12 ; fs.c:2848      ADJSP +12
.org 0x39C9
    STXI16 [RP3+14],RP0 ; fs.c:2849      STXI16 [RP3+14],RP0
.org 0x39CC
    LDXI16 RP0,[RP3+14] ; fs.c:2850      LDXI16 RP0,[RP3+14]
.org 0x39CF
    OR R0,R1 ; fs.c:2851      OR R0,R1
.org 0x39D1
    BEQ +6 ; fs.c:2852      BEQ L_263
.org 0x39D3
    LDXI16 RP0,[RP3+14] ; fs.c:2854      LDXI16 RP0,[RP3+14]
.org 0x39D6
    JMP 0x3BBA ; fs.c:2855      JMP L_246
.org 0x39D9
    LDXI16 RP0,[RP3+0] ; fs.c:2857      LDXI16 RP0,[RP3+0]
.org 0x39DC
    PUSH16 RP0 ; fs.c:2858      PUSH16 RP0
.org 0x39DE
    LDI16 RP0,0x0006 ; fs.c:2859      LDI16 RP0,6
.org 0x39E2
    ADD16 RP0,RP3 ; fs.c:2860      ADD16 RP0,RP3
.org 0x39E4
    LDI16 RP1,0x0014 ; fs.c:2861      LDI16 RP1,20
.org 0x39E8
    ADD16 RP1,RP3 ; fs.c:2862      ADD16 RP1,RP3
.org 0x39EA
    CALL 0x4AC8 ; fs.c:2863      CALL __os_copy4
.org 0x39ED
    MOV16 RP0,RP1 ; fs.c:2864      MOV16 RP0,RP1
.org 0x39EF
    POP16 RP1 ; fs.c:2865      POP16 RP1
.org 0x39F1
    CALL 0x4AC8 ; fs.c:2866      CALL __os_copy4
.org 0x39F4
    LDI16 RP0,0x0006 ; fs.c:2867      LDI16 RP0,6
.org 0x39F8
    ADD16 RP0,RP3 ; fs.c:2868      ADD16 RP0,RP3
.org 0x39FA
    LDI16 RP1,0x0014 ; fs.c:2869      LDI16 RP1,20
.org 0x39FE
    ADD16 RP1,RP3 ; fs.c:2870      ADD16 RP1,RP3
.org 0x3A00
    CALL 0x4AC8 ; fs.c:2871      CALL __os_copy4
.org 0x3A03
    MOV16 RP0,RP1 ; fs.c:2872      MOV16 RP0,RP1
.org 0x3A05
    LDI16 RP2,0x0001 ; fs.c:2873      LDI16 RP2,1
.org 0x3A09
    LDXI16 RP1,[RP0+0] ; fs.c:2874      LDXI16 RP1,[RP0+0]
.org 0x3A0C
    ADD16 RP1,RP2 ; fs.c:2875      ADD16 RP1,RP2
.org 0x3A0E
    STXI16 [RP0+0],RP1 ; fs.c:2876      STXI16 [RP0+0],RP1
.org 0x3A11
    LDI16 RP2,0x0000 ; fs.c:2877      LDI16 RP2,0
.org 0x3A15
    LDXI16 RP1,[RP0+2] ; fs.c:2878      LDXI16 RP1,[RP0+2]
.org 0x3A18
    ADC16 RP1,RP2 ; fs.c:2879      ADC16 RP1,RP2
.org 0x3A1A
    STXI16 [RP0+2],RP1 ; fs.c:2880      STXI16 [RP0+2],RP1
.org 0x3A1D
    LDI16 RP1,0x8433 ; fs.c:2881      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x3A21
    CALL 0x4AC8 ; fs.c:2882      CALL __os_copy4
.org 0x3A24
    LDI16 RP0,0x8433 ; fs.c:2883      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3A28
    LDI16 RP1,0x0014 ; fs.c:2884      LDI16 RP1,20
.org 0x3A2C
    ADD16 RP1,RP3 ; fs.c:2885      ADD16 RP1,RP3
.org 0x3A2E
    CALL 0x4AC8 ; fs.c:2886      CALL __os_copy4
.org 0x3A31
    MOV16 RP0,RP1 ; fs.c:2887      MOV16 RP0,RP1
.org 0x3A33
    PUSH16 RP0 ; fs.c:2888      PUSH16 RP0
.org 0x3A35
    LDI16 RP0,0x8423 ; fs.c:2889      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3A39
    LDI16 RP1,0x0018 ; fs.c:2890      LDI16 RP1,24
.org 0x3A3D
    ADD16 RP1,RP3 ; fs.c:2891      ADD16 RP1,RP3
.org 0x3A3F
    CALL 0x4AC8 ; fs.c:2892      CALL __os_copy4
.org 0x3A42
    MOV16 RP0,RP1 ; fs.c:2893      MOV16 RP0,RP1
.org 0x3A44
    MOV16 RP1,RP0 ; fs.c:2894      MOV16 RP1,RP0
.org 0x3A46
    POP16 RP0 ; fs.c:2895      POP16 RP0
.org 0x3A48
    PUSH16 RP3 ; fs.c:2896      PUSH16 RP3
.org 0x3A4A
    LDXI16 RP2,[RP0+2] ; fs.c:2897      LDXI16 RP2,[RP0+2]
.org 0x3A4D
    LDXI16 RP3,[RP1+2] ; fs.c:2898      LDXI16 RP3,[RP1+2]
.org 0x3A50
    CMP16 RP2,RP3 ; fs.c:2899      CMP16 RP2,RP3
.org 0x3A52
    BLO +16 ; fs.c:2900      BLO L_267
.org 0x3A54
    BNE +20 ; fs.c:2901      BNE L_268
.org 0x3A56
    LDXI16 RP2,[RP0+0] ; fs.c:2902      LDXI16 RP2,[RP0+0]
.org 0x3A59
    LDXI16 RP3,[RP1+0] ; fs.c:2903      LDXI16 RP3,[RP1+0]
.org 0x3A5C
    CMP16 RP2,RP3 ; fs.c:2904      CMP16 RP2,RP3
.org 0x3A5E
    BLO +4 ; fs.c:2905      BLO L_267
.org 0x3A60
    BNE +8 ; fs.c:2906      BNE L_268
.org 0x3A62
    JR +12 ; fs.c:2907      JR L_269
.org 0x3A64
    LDI16 RP0,0x0000 ; fs.c:2909      LDI16 RP0,0
.org 0x3A68
    JR +10 ; fs.c:2910      JR L_270
.org 0x3A6A
    LDI16 RP0,0x0001 ; fs.c:2912      LDI16 RP0,1
.org 0x3A6E
    JR +4 ; fs.c:2913      JR L_270
.org 0x3A70
    LDI16 RP0,0x0000 ; fs.c:2915      LDI16 RP0,0
.org 0x3A74
    POP16 RP3 ; fs.c:2917      POP16 RP3
.org 0x3A76
    OR R0,R1 ; fs.c:2918      OR R0,R1
.org 0x3A78
    BEQ +36 ; fs.c:2919      BEQ L_265
.org 0x3A7A
    LDI16 RP0,0x0003 ; fs.c:2921      LDI16 RP0,0x0003
.org 0x3A7E
    MOV16 RP2,RP0 ; fs.c:2922      MOV16 RP2,RP0
.org 0x3A80
    LDI16 RP0,0x001C ; fs.c:2923      LDI16 RP0,28
.org 0x3A84
    ADD16 RP0,RP3 ; fs.c:2924      ADD16 RP0,RP3
.org 0x3A86
    STX16 [RP0],RP2 ; fs.c:2925      STX16 [RP0],RP2
.org 0x3A88
    LDI16 RP1,0x0000 ; fs.c:2926      LDI16 RP1,0
.org 0x3A8C
    TEST R5,R5 ; fs.c:2927      TEST R5,R5
.org 0x3A8E
    BPL +4 ; fs.c:2928      BPL +4
.org 0x3A90
    LDI16 RP1,0xFFFF ; fs.c:2929      LDI16 RP1,65535
.org 0x3A94
    STXI16 [RP0+2],RP1 ; fs.c:2930      STXI16 [RP0+2],RP1
.org 0x3A97
    LDI16 RP1,0x8433 ; fs.c:2931      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x3A9B
    CALL 0x4AC8 ; fs.c:2932      CALL __os_copy4
.org 0x3A9E
    LDI16 RP0,0x0000 ; fs.c:2934      LDI16 RP0,0x0000
.org 0x3AA2
    JMP 0x3BBA ; fs.c:2935      JMP L_246
.org 0x3AA5
    LDI16 RP0,0x0006 ; fs.c:2939      LDI16 RP0,6
.org 0x3AA9
    ADD16 RP0,RP3 ; fs.c:2940      ADD16 RP0,RP3
.org 0x3AAB
    PUSH16 RP0 ; fs.c:2941      PUSH16 RP0
.org 0x3AAD
    LDI16 RP1,0x0010 ; fs.c:2942      LDI16 RP1,16
.org 0x3AB1
    ADD16 RP1,RP3 ; fs.c:2943      ADD16 RP1,RP3
.org 0x3AB3
    CALL 0x4AC8 ; fs.c:2944      CALL __os_copy4
.org 0x3AB6
    MOV16 RP0,RP1 ; fs.c:2945      MOV16 RP0,RP1
.org 0x3AB8
    LDI16 RP2,0x0001 ; fs.c:2946      LDI16 RP2,1
.org 0x3ABC
    LDXI16 RP1,[RP0+0] ; fs.c:2947      LDXI16 RP1,[RP0+0]
.org 0x3ABF
    ADD16 RP1,RP2 ; fs.c:2948      ADD16 RP1,RP2
.org 0x3AC1
    STXI16 [RP0+0],RP1 ; fs.c:2949      STXI16 [RP0+0],RP1
.org 0x3AC4
    LDI16 RP2,0x0000 ; fs.c:2950      LDI16 RP2,0
.org 0x3AC8
    LDXI16 RP1,[RP0+2] ; fs.c:2951      LDXI16 RP1,[RP0+2]
.org 0x3ACB
    ADC16 RP1,RP2 ; fs.c:2952      ADC16 RP1,RP2
.org 0x3ACD
    STXI16 [RP0+2],RP1 ; fs.c:2953      STXI16 [RP0+2],RP1
.org 0x3AD0
    POP16 RP1 ; fs.c:2954      POP16 RP1
.org 0x3AD2
    CALL 0x4AC8 ; fs.c:2955      CALL __os_copy4
.org 0x3AD5
    LDI16 RP0,0x0006 ; fs.c:2956      LDI16 RP0,6
.org 0x3AD9
    ADD16 RP0,RP3 ; fs.c:2957      ADD16 RP0,RP3
.org 0x3ADB
    LDI16 RP1,0x0010 ; fs.c:2958      LDI16 RP1,16
.org 0x3ADF
    ADD16 RP1,RP3 ; fs.c:2959      ADD16 RP1,RP3
.org 0x3AE1
    CALL 0x4AC8 ; fs.c:2960      CALL __os_copy4
.org 0x3AE4
    MOV16 RP0,RP1 ; fs.c:2961      MOV16 RP0,RP1
.org 0x3AE6
    PUSH16 RP0 ; fs.c:2962      PUSH16 RP0
.org 0x3AE8
    LDI16 RP0,0x8423 ; fs.c:2963      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3AEC
    LDI16 RP1,0x0014 ; fs.c:2964      LDI16 RP1,20
.org 0x3AF0
    ADD16 RP1,RP3 ; fs.c:2965      ADD16 RP1,RP3
.org 0x3AF2
    CALL 0x4AC8 ; fs.c:2966      CALL __os_copy4
.org 0x3AF5
    MOV16 RP0,RP1 ; fs.c:2967      MOV16 RP0,RP1
.org 0x3AF7
    MOV16 RP1,RP0 ; fs.c:2968      MOV16 RP1,RP0
.org 0x3AF9
    POP16 RP0 ; fs.c:2969      POP16 RP0
.org 0x3AFB
    PUSH16 RP3 ; fs.c:2970      PUSH16 RP3
.org 0x3AFD
    LDXI16 RP2,[RP0+2] ; fs.c:2971      LDXI16 RP2,[RP0+2]
.org 0x3B00
    LDXI16 RP3,[RP1+2] ; fs.c:2972      LDXI16 RP3,[RP1+2]
.org 0x3B03
    CMP16 RP2,RP3 ; fs.c:2973      CMP16 RP2,RP3
.org 0x3B05
    BLO +16 ; fs.c:2974      BLO L_273
.org 0x3B07
    BNE +20 ; fs.c:2975      BNE L_274
.org 0x3B09
    LDXI16 RP2,[RP0+0] ; fs.c:2976      LDXI16 RP2,[RP0+0]
.org 0x3B0C
    LDXI16 RP3,[RP1+0] ; fs.c:2977      LDXI16 RP3,[RP1+0]
.org 0x3B0F
    CMP16 RP2,RP3 ; fs.c:2978      CMP16 RP2,RP3
.org 0x3B11
    BLO +4 ; fs.c:2979      BLO L_273
.org 0x3B13
    BNE +8 ; fs.c:2980      BNE L_274
.org 0x3B15
    JR +12 ; fs.c:2981      JR L_275
.org 0x3B17
    LDI16 RP0,0x0000 ; fs.c:2983      LDI16 RP0,0
.org 0x3B1B
    JR +10 ; fs.c:2984      JR L_276
.org 0x3B1D
    LDI16 RP0,0x0001 ; fs.c:2986      LDI16 RP0,1
.org 0x3B21
    JR +4 ; fs.c:2987      JR L_276
.org 0x3B23
    LDI16 RP0,0x0000 ; fs.c:2989      LDI16 RP0,0
.org 0x3B27
    POP16 RP3 ; fs.c:2991      POP16 RP3
.org 0x3B29
    OR R0,R1 ; fs.c:2992      OR R0,R1
.org 0x3B2B
    BEQ +38 ; fs.c:2993      BEQ L_271
.org 0x3B2D
    LDI16 RP0,0x0003 ; fs.c:2995      LDI16 RP0,0x0003
.org 0x3B31
    MOV16 RP2,RP0 ; fs.c:2996      MOV16 RP2,RP0
.org 0x3B33
    LDI16 RP0,0x0018 ; fs.c:2997      LDI16 RP0,24
.org 0x3B37
    ADD16 RP0,RP3 ; fs.c:2998      ADD16 RP0,RP3
.org 0x3B39
    STX16 [RP0],RP2 ; fs.c:2999      STX16 [RP0],RP2
.org 0x3B3B
    LDI16 RP1,0x0000 ; fs.c:3000      LDI16 RP1,0
.org 0x3B3F
    TEST R5,R5 ; fs.c:3001      TEST R5,R5
.org 0x3B41
    BPL +4 ; fs.c:3002      BPL +4
.org 0x3B43
    LDI16 RP1,0xFFFF ; fs.c:3003      LDI16 RP1,65535
.org 0x3B47
    STXI16 [RP0+2],RP1 ; fs.c:3004      STXI16 [RP0+2],RP1
.org 0x3B4A
    LDI16 RP1,0x0006 ; fs.c:3005      LDI16 RP1,6
.org 0x3B4E
    ADD16 RP1,RP3 ; fs.c:3006      ADD16 RP1,RP3
.org 0x3B50
    CALL 0x4AC8 ; fs.c:3007      CALL __os_copy4
.org 0x3B53
    LDI16 RP0,0x0006 ; fs.c:3012      LDI16 RP0,6
.org 0x3B57
    ADD16 RP0,RP3 ; fs.c:3013      ADD16 RP0,RP3
.org 0x3B59
    LDI16 RP1,0x0010 ; fs.c:3014      LDI16 RP1,16
.org 0x3B5D
    ADD16 RP1,RP3 ; fs.c:3015      ADD16 RP1,RP3
.org 0x3B5F
    CALL 0x4AC8 ; fs.c:3016      CALL __os_copy4
.org 0x3B62
    MOV16 RP0,RP1 ; fs.c:3017      MOV16 RP0,RP1
.org 0x3B64
    PUSH16 RP0 ; fs.c:3018      PUSH16 RP0
.org 0x3B66
    LDI16 RP0,0x000A ; fs.c:3019      LDI16 RP0,10
.org 0x3B6A
    ADD16 RP0,RP3 ; fs.c:3020      ADD16 RP0,RP3
.org 0x3B6C
    LDI16 RP1,0x0014 ; fs.c:3021      LDI16 RP1,20
.org 0x3B70
    ADD16 RP1,RP3 ; fs.c:3022      ADD16 RP1,RP3
.org 0x3B72
    CALL 0x4AC8 ; fs.c:3023      CALL __os_copy4
.org 0x3B75
    MOV16 RP0,RP1 ; fs.c:3024      MOV16 RP0,RP1
.org 0x3B77
    MOV16 RP1,RP0 ; fs.c:3025      MOV16 RP1,RP0
.org 0x3B79
    POP16 RP0 ; fs.c:3026      POP16 RP0
.org 0x3B7B
    PUSH16 RP3 ; fs.c:3027      PUSH16 RP3
.org 0x3B7D
    LDXI16 RP2,[RP0+2] ; fs.c:3028      LDXI16 RP2,[RP0+2]
.org 0x3B80
    LDXI16 RP3,[RP1+2] ; fs.c:3029      LDXI16 RP3,[RP1+2]
.org 0x3B83
    CMP16 RP2,RP3 ; fs.c:3030      CMP16 RP2,RP3
.org 0x3B85
    BLO +16 ; fs.c:3031      BLO L_277
.org 0x3B87
    BNE +20 ; fs.c:3032      BNE L_278
.org 0x3B89
    LDXI16 RP2,[RP0+0] ; fs.c:3033      LDXI16 RP2,[RP0+0]
.org 0x3B8C
    LDXI16 RP3,[RP1+0] ; fs.c:3034      LDXI16 RP3,[RP1+0]
.org 0x3B8F
    CMP16 RP2,RP3 ; fs.c:3035      CMP16 RP2,RP3
.org 0x3B91
    BLO +4 ; fs.c:3036      BLO L_277
.org 0x3B93
    BNE +8 ; fs.c:3037      BNE L_278
.org 0x3B95
    JR +12 ; fs.c:3038      JR L_279
.org 0x3B97
    LDI16 RP0,0x0001 ; fs.c:3040      LDI16 RP0,1
.org 0x3B9B
    JR +10 ; fs.c:3041      JR L_280
.org 0x3B9D
    LDI16 RP0,0x0001 ; fs.c:3043      LDI16 RP0,1
.org 0x3BA1
    JR +4 ; fs.c:3044      JR L_280
.org 0x3BA3
    LDI16 RP0,0x0000 ; fs.c:3046      LDI16 RP0,0
.org 0x3BA7
    POP16 RP3 ; fs.c:3048      POP16 RP3
.org 0x3BA9
    OR R0,R1 ; fs.c:3050      OR R0,R1
.org 0x3BAB
    BEQ +3 ; fs.c:3051      BEQ +3
.org 0x3BAD
    JMP 0x38F9 ; fs.c:3052      JMP L_254
.org 0x3BB0
    LDI16 RP0,0x7205 ; fs.c:3056      LDI16 RP0,0x7205
.org 0x3BB4
    JR +4 ; fs.c:3057      JR L_246
.org 0x3BB6
    LDI16 RP0,0x0000 ; fs.c:3059      LDI16 RP0,0
.org 0x3BBA
    LDI16 RP1,0x0020 ; fs.c:3061      LDI16 RP1,32
.org 0x3BBE
    ADD16 RP3,RP1 ; fs.c:3062      ADD16 RP3,RP1
.org 0x3BC0
    RET ; fs.c:3063      RET
.org 0x3BC1
    LDI16 RP1,0x001E ; fs.c:3067      LDI16 RP1,30
.org 0x3BC5
    SUB16 RP3,RP1 ; fs.c:3068      SUB16 RP3,RP1
.org 0x3BC7
    LDI16 RP1,0xA000 ; fs.c:3069      LDI16 RP1,0xA000
.org 0x3BCB
    CMP16 RP3,RP1 ; fs.c:3070      CMP16 RP3,RP1
.org 0x3BCD
    BHS +3 ; fs.c:3071      BHS +3
.org 0x3BCF
    JMP 0x4AC5 ; fs.c:3072      JMP __frame_fault
.org 0x3BD2
    LDS16 RP0,[SP+4] ; fs.c:3073      LDS16 RP0,[SP+4]
.org 0x3BD5
    STXI16 [RP3+0],RP0 ; fs.c:3074      STXI16 [RP3+0],RP0
.org 0x3BD8
    LDS16 RP0,[SP+2] ; fs.c:3075      LDS16 RP0,[SP+2]
.org 0x3BDB
    STXI16 [RP3+2],RP0 ; fs.c:3076      STXI16 [RP3+2],RP0
.org 0x3BDE
    LDI16 RP0,0x8433 ; fs.c:3079      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3BE2
    LDI16 RP1,0x0012 ; fs.c:3080      LDI16 RP1,18
.org 0x3BE6
    ADD16 RP1,RP3 ; fs.c:3081      ADD16 RP1,RP3
.org 0x3BE8
    CALL 0x4AC8 ; fs.c:3082      CALL __os_copy4
.org 0x3BEB
    MOV16 RP0,RP1 ; fs.c:3083      MOV16 RP0,RP1
.org 0x3BED
    LDI16 RP1,0x0004 ; fs.c:3084      LDI16 RP1,4
.org 0x3BF1
    ADD16 RP1,RP3 ; fs.c:3085      ADD16 RP1,RP3
.org 0x3BF3
    CALL 0x4AC8 ; fs.c:3086      CALL __os_copy4
.org 0x3BF6
    LDI16 RP0,0x8433 ; fs.c:3088      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3BFA
    LDI16 RP1,0x0012 ; fs.c:3089      LDI16 RP1,18
.org 0x3BFE
    ADD16 RP1,RP3 ; fs.c:3090      ADD16 RP1,RP3
.org 0x3C00
    CALL 0x4AC8 ; fs.c:3091      CALL __os_copy4
.org 0x3C03
    MOV16 RP0,RP1 ; fs.c:3092      MOV16 RP0,RP1
.org 0x3C05
    LDI16 RP1,0x0008 ; fs.c:3093      LDI16 RP1,8
.org 0x3C09
    ADD16 RP1,RP3 ; fs.c:3094      ADD16 RP1,RP3
.org 0x3C0B
    CALL 0x4AC8 ; fs.c:3095      CALL __os_copy4
.org 0x3C0E
    MOV16 RP0,RP3 ; fs.c:3100      MOV16 RP0,RP3
.org 0x3C10
    LDI16 RP1,0x0012 ; fs.c:3101      LDI16 RP1,18
.org 0x3C14
    ADD16 RP1,RP3 ; fs.c:3102      ADD16 RP1,RP3
.org 0x3C16
    CALL 0x4AC8 ; fs.c:3103      CALL __os_copy4
.org 0x3C19
    MOV16 RP0,RP1 ; fs.c:3104      MOV16 RP0,RP1
.org 0x3C1B
    LDI R4,0x00 ; fs.c:3105      LDI R4,0
.org 0x3C1E
    LDXI16 RP1,[RP0+0] ; fs.c:3106      LDXI16 RP1,[RP0+0]
.org 0x3C21
    OR R4,R2 ; fs.c:3107      OR R4,R2
.org 0x3C23
    OR R4,R3 ; fs.c:3108      OR R4,R3
.org 0x3C25
    LDXI16 RP1,[RP0+2] ; fs.c:3109      LDXI16 RP1,[RP0+2]
.org 0x3C28
    OR R4,R2 ; fs.c:3110      OR R4,R2
.org 0x3C2A
    OR R4,R3 ; fs.c:3111      OR R4,R3
.org 0x3C2C
    TEST R4,R4 ; fs.c:3112      TEST R4,R4
.org 0x3C2E
    LDI16 RP0,0x0000 ; fs.c:3113      LDI16 RP0,0
.org 0x3C32
    BNE +2 ; fs.c:3114      BNE +2
.org 0x3C34
    INC16 RP0 ; fs.c:3115      INC16 RP0
.org 0x3C36
    OR R0,R1 ; fs.c:3116      OR R0,R1
.org 0x3C38
    BEQ +7 ; fs.c:3117      BEQ L_288
.org 0x3C3A
    LDI16 RP0,0x0000 ; fs.c:3119      LDI16 RP0,0x0000
.org 0x3C3E
    JMP 0x3E1D ; fs.c:3120      JMP L_281
.org 0x3C41
    LDI16 RP0,0x0004 ; fs.c:3124      LDI16 RP0,4
.org 0x3C45
    ADD16 RP0,RP3 ; fs.c:3125      ADD16 RP0,RP3
.org 0x3C47
    LDI16 RP1,0x0012 ; fs.c:3126      LDI16 RP1,18
.org 0x3C4B
    ADD16 RP1,RP3 ; fs.c:3127      ADD16 RP1,RP3
.org 0x3C4D
    CALL 0x4AC8 ; fs.c:3128      CALL __os_copy4
.org 0x3C50
    MOV16 RP0,RP1 ; fs.c:3129      MOV16 RP0,RP1
.org 0x3C52
    LDXI16 RP1,[RP0+0] ; fs.c:3130      LDXI16 RP1,[RP0+0]
.org 0x3C55
    PUSH16 RP1 ; fs.c:3131      PUSH16 RP1
.org 0x3C57
    LDXI16 RP1,[RP0+2] ; fs.c:3132      LDXI16 RP1,[RP0+2]
.org 0x3C5A
    PUSH16 RP1 ; fs.c:3133      PUSH16 RP1
.org 0x3C5C
    LDI16 RP0,0x000C ; fs.c:3134      LDI16 RP0,12
.org 0x3C60
    ADD16 RP0,RP3 ; fs.c:3135      ADD16 RP0,RP3
.org 0x3C62
    PUSH16 RP0 ; fs.c:3136      PUSH16 RP0
.org 0x3C64
    CALL 0x4550 ; fs.c:3137      CALL fn_fat_raw_105
.org 0x3C67
    ADJSP +6 ; fs.c:3138      ADJSP +6
.org 0x3C69
    STXI16 [RP3+16],RP0 ; fs.c:3139      STXI16 [RP3+16],RP0
.org 0x3C6C
    LDXI16 RP0,[RP3+16] ; fs.c:3140      LDXI16 RP0,[RP3+16]
.org 0x3C6F
    OR R0,R1 ; fs.c:3141      OR R0,R1
.org 0x3C71
    BEQ +6 ; fs.c:3142      BEQ L_295
.org 0x3C73
    LDXI16 RP0,[RP3+16] ; fs.c:3144      LDXI16 RP0,[RP3+16]
.org 0x3C76
    JMP 0x3E1D ; fs.c:3145      JMP L_281
.org 0x3C79
    LDI16 RP0,0x000C ; fs.c:3148      LDI16 RP0,12
.org 0x3C7D
    ADD16 RP0,RP3 ; fs.c:3149      ADD16 RP0,RP3
.org 0x3C7F
    LDI16 RP1,0x0012 ; fs.c:3150      LDI16 RP1,18
.org 0x3C83
    ADD16 RP1,RP3 ; fs.c:3151      ADD16 RP1,RP3
.org 0x3C85
    CALL 0x4AC8 ; fs.c:3152      CALL __os_copy4
.org 0x3C88
    MOV16 RP0,RP1 ; fs.c:3153      MOV16 RP0,RP1
.org 0x3C8A
    LDI R4,0x00 ; fs.c:3154      LDI R4,0
.org 0x3C8D
    LDXI16 RP1,[RP0+0] ; fs.c:3155      LDXI16 RP1,[RP0+0]
.org 0x3C90
    OR R4,R2 ; fs.c:3156      OR R4,R2
.org 0x3C92
    OR R4,R3 ; fs.c:3157      OR R4,R3
.org 0x3C94
    LDXI16 RP1,[RP0+2] ; fs.c:3158      LDXI16 RP1,[RP0+2]
.org 0x3C97
    OR R4,R2 ; fs.c:3159      OR R4,R2
.org 0x3C99
    OR R4,R3 ; fs.c:3160      OR R4,R3
.org 0x3C9B
    TEST R4,R4 ; fs.c:3161      TEST R4,R4
.org 0x3C9D
    LDI16 RP0,0x0000 ; fs.c:3162      LDI16 RP0,0
.org 0x3CA1
    BNE +2 ; fs.c:3163      BNE +2
.org 0x3CA3
    INC16 RP0 ; fs.c:3164      INC16 RP0
.org 0x3CA5
    OR R0,R1 ; fs.c:3165      OR R0,R1
.org 0x3CA7
    BEQ +95 ; fs.c:3166      BEQ L_297
.org 0x3CA9
    MOV16 RP0,RP3 ; fs.c:3168      MOV16 RP0,RP3
.org 0x3CAB
    PUSH16 RP0 ; fs.c:3169      PUSH16 RP0
.org 0x3CAD
    LDI16 RP1,0x0016 ; fs.c:3170      LDI16 RP1,22
.org 0x3CB1
    ADD16 RP1,RP3 ; fs.c:3171      ADD16 RP1,RP3
.org 0x3CB3
    CALL 0x4AC8 ; fs.c:3172      CALL __os_copy4
.org 0x3CB6
    MOV16 RP0,RP1 ; fs.c:3173      MOV16 RP0,RP1
.org 0x3CB8
    LDI16 RP2,0x0001 ; fs.c:3174      LDI16 RP2,1
.org 0x3CBC
    LDXI16 RP1,[RP0+0] ; fs.c:3175      LDXI16 RP1,[RP0+0]
.org 0x3CBF
    SUB16 RP1,RP2 ; fs.c:3176      SUB16 RP1,RP2
.org 0x3CC1
    STXI16 [RP0+0],RP1 ; fs.c:3177      STXI16 [RP0+0],RP1
.org 0x3CC4
    LDI16 RP2,0x0000 ; fs.c:3178      LDI16 RP2,0
.org 0x3CC8
    LDXI16 RP1,[RP0+2] ; fs.c:3179      LDXI16 RP1,[RP0+2]
.org 0x3CCB
    SBC16 RP1,RP2 ; fs.c:3180      SBC16 RP1,RP2
.org 0x3CCD
    STXI16 [RP0+2],RP1 ; fs.c:3181      STXI16 [RP0+2],RP1
.org 0x3CD0
    POP16 RP1 ; fs.c:3182      POP16 RP1
.org 0x3CD2
    CALL 0x4AC8 ; fs.c:3183      CALL __os_copy4
.org 0x3CD5
    MOV16 RP0,RP3 ; fs.c:3184      MOV16 RP0,RP3
.org 0x3CD7
    LDI16 RP1,0x0016 ; fs.c:3185      LDI16 RP1,22
.org 0x3CDB
    ADD16 RP1,RP3 ; fs.c:3186      ADD16 RP1,RP3
.org 0x3CDD
    CALL 0x4AC8 ; fs.c:3187      CALL __os_copy4
.org 0x3CE0
    MOV16 RP0,RP1 ; fs.c:3188      MOV16 RP0,RP1
.org 0x3CE2
    LDI R4,0x00 ; fs.c:3189      LDI R4,0
.org 0x3CE5
    LDXI16 RP1,[RP0+0] ; fs.c:3190      LDXI16 RP1,[RP0+0]
.org 0x3CE8
    OR R4,R2 ; fs.c:3191      OR R4,R2
.org 0x3CEA
    OR R4,R3 ; fs.c:3192      OR R4,R3
.org 0x3CEC
    LDXI16 RP1,[RP0+2] ; fs.c:3193      LDXI16 RP1,[RP0+2]
.org 0x3CEF
    OR R4,R2 ; fs.c:3194      OR R4,R2
.org 0x3CF1
    OR R4,R3 ; fs.c:3195      OR R4,R3
.org 0x3CF3
    TEST R4,R4 ; fs.c:3196      TEST R4,R4
.org 0x3CF5
    LDI16 RP0,0x0000 ; fs.c:3197      LDI16 RP0,0
.org 0x3CF9
    BNE +2 ; fs.c:3198      BNE +2
.org 0x3CFB
    INC16 RP0 ; fs.c:3199      INC16 RP0
.org 0x3CFD
    OR R0,R1 ; fs.c:3200      OR R0,R1
.org 0x3CFF
    BEQ +7 ; fs.c:3201      BEQ L_300
.org 0x3D01
    LDI16 RP0,0x0000 ; fs.c:3203      LDI16 RP0,0x0000
.org 0x3D05
    JMP 0x3E1D ; fs.c:3204      JMP L_281
.org 0x3D08
    LDI16 RP0,0x0004 ; fs.c:3209      LDI16 RP0,4
.org 0x3D0C
    ADD16 RP0,RP3 ; fs.c:3210      ADD16 RP0,RP3
.org 0x3D0E
    PUSH16 RP0 ; fs.c:3211      PUSH16 RP0
.org 0x3D10
    LDI16 RP1,0x0012 ; fs.c:3212      LDI16 RP1,18
.org 0x3D14
    ADD16 RP1,RP3 ; fs.c:3213      ADD16 RP1,RP3
.org 0x3D16
    CALL 0x4AC8 ; fs.c:3214      CALL __os_copy4
.org 0x3D19
    MOV16 RP0,RP1 ; fs.c:3215      MOV16 RP0,RP1
.org 0x3D1B
    LDI16 RP2,0x0001 ; fs.c:3216      LDI16 RP2,1
.org 0x3D1F
    LDXI16 RP1,[RP0+0] ; fs.c:3217      LDXI16 RP1,[RP0+0]
.org 0x3D22
    ADD16 RP1,RP2 ; fs.c:3218      ADD16 RP1,RP2
.org 0x3D24
    STXI16 [RP0+0],RP1 ; fs.c:3219      STXI16 [RP0+0],RP1
.org 0x3D27
    LDI16 RP2,0x0000 ; fs.c:3220      LDI16 RP2,0
.org 0x3D2B
    LDXI16 RP1,[RP0+2] ; fs.c:3221      LDXI16 RP1,[RP0+2]
.org 0x3D2E
    ADC16 RP1,RP2 ; fs.c:3222      ADC16 RP1,RP2
.org 0x3D30
    STXI16 [RP0+2],RP1 ; fs.c:3223      STXI16 [RP0+2],RP1
.org 0x3D33
    POP16 RP1 ; fs.c:3224      POP16 RP1
.org 0x3D35
    CALL 0x4AC8 ; fs.c:3225      CALL __os_copy4
.org 0x3D38
    LDI16 RP0,0x0004 ; fs.c:3226      LDI16 RP0,4
.org 0x3D3C
    ADD16 RP0,RP3 ; fs.c:3227      ADD16 RP0,RP3
.org 0x3D3E
    LDI16 RP1,0x0012 ; fs.c:3228      LDI16 RP1,18
.org 0x3D42
    ADD16 RP1,RP3 ; fs.c:3229      ADD16 RP1,RP3
.org 0x3D44
    CALL 0x4AC8 ; fs.c:3230      CALL __os_copy4
.org 0x3D47
    MOV16 RP0,RP1 ; fs.c:3231      MOV16 RP0,RP1
.org 0x3D49
    PUSH16 RP0 ; fs.c:3232      PUSH16 RP0
.org 0x3D4B
    LDI16 RP0,0x8423 ; fs.c:3233      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3D4F
    LDI16 RP1,0x0016 ; fs.c:3234      LDI16 RP1,22
.org 0x3D53
    ADD16 RP1,RP3 ; fs.c:3235      ADD16 RP1,RP3
.org 0x3D55
    CALL 0x4AC8 ; fs.c:3236      CALL __os_copy4
.org 0x3D58
    MOV16 RP0,RP1 ; fs.c:3237      MOV16 RP0,RP1
.org 0x3D5A
    MOV16 RP1,RP0 ; fs.c:3238      MOV16 RP1,RP0
.org 0x3D5C
    POP16 RP0 ; fs.c:3239      POP16 RP0
.org 0x3D5E
    PUSH16 RP3 ; fs.c:3240      PUSH16 RP3
.org 0x3D60
    LDXI16 RP2,[RP0+2] ; fs.c:3241      LDXI16 RP2,[RP0+2]
.org 0x3D63
    LDXI16 RP3,[RP1+2] ; fs.c:3242      LDXI16 RP3,[RP1+2]
.org 0x3D66
    CMP16 RP2,RP3 ; fs.c:3243      CMP16 RP2,RP3
.org 0x3D68
    BLO +16 ; fs.c:3244      BLO L_304
.org 0x3D6A
    BNE +20 ; fs.c:3245      BNE L_305
.org 0x3D6C
    LDXI16 RP2,[RP0+0] ; fs.c:3246      LDXI16 RP2,[RP0+0]
.org 0x3D6F
    LDXI16 RP3,[RP1+0] ; fs.c:3247      LDXI16 RP3,[RP1+0]
.org 0x3D72
    CMP16 RP2,RP3 ; fs.c:3248      CMP16 RP2,RP3
.org 0x3D74
    BLO +4 ; fs.c:3249      BLO L_304
.org 0x3D76
    BNE +8 ; fs.c:3250      BNE L_305
.org 0x3D78
    JR +12 ; fs.c:3251      JR L_306
.org 0x3D7A
    LDI16 RP0,0x0000 ; fs.c:3253      LDI16 RP0,0
.org 0x3D7E
    JR +10 ; fs.c:3254      JR L_307
.org 0x3D80
    LDI16 RP0,0x0001 ; fs.c:3256      LDI16 RP0,1
.org 0x3D84
    JR +4 ; fs.c:3257      JR L_307
.org 0x3D86
    LDI16 RP0,0x0000 ; fs.c:3259      LDI16 RP0,0
.org 0x3D8A
    POP16 RP3 ; fs.c:3261      POP16 RP3
.org 0x3D8C
    OR R0,R1 ; fs.c:3262      OR R0,R1
.org 0x3D8E
    BEQ +38 ; fs.c:3263      BEQ L_302
.org 0x3D90
    LDI16 RP0,0x0003 ; fs.c:3265      LDI16 RP0,0x0003
.org 0x3D94
    MOV16 RP2,RP0 ; fs.c:3266      MOV16 RP2,RP0
.org 0x3D96
    LDI16 RP0,0x001A ; fs.c:3267      LDI16 RP0,26
.org 0x3D9A
    ADD16 RP0,RP3 ; fs.c:3268      ADD16 RP0,RP3
.org 0x3D9C
    STX16 [RP0],RP2 ; fs.c:3269      STX16 [RP0],RP2
.org 0x3D9E
    LDI16 RP1,0x0000 ; fs.c:3270      LDI16 RP1,0
.org 0x3DA2
    TEST R5,R5 ; fs.c:3271      TEST R5,R5
.org 0x3DA4
    BPL +4 ; fs.c:3272      BPL +4
.org 0x3DA6
    LDI16 RP1,0xFFFF ; fs.c:3273      LDI16 RP1,65535
.org 0x3DAA
    STXI16 [RP0+2],RP1 ; fs.c:3274      STXI16 [RP0+2],RP1
.org 0x3DAD
    LDI16 RP1,0x0004 ; fs.c:3275      LDI16 RP1,4
.org 0x3DB1
    ADD16 RP1,RP3 ; fs.c:3276      ADD16 RP1,RP3
.org 0x3DB3
    CALL 0x4AC8 ; fs.c:3277      CALL __os_copy4
.org 0x3DB6
    LDI16 RP0,0x0004 ; fs.c:3282      LDI16 RP0,4
.org 0x3DBA
    ADD16 RP0,RP3 ; fs.c:3283      ADD16 RP0,RP3
.org 0x3DBC
    LDI16 RP1,0x0012 ; fs.c:3284      LDI16 RP1,18
.org 0x3DC0
    ADD16 RP1,RP3 ; fs.c:3285      ADD16 RP1,RP3
.org 0x3DC2
    CALL 0x4AC8 ; fs.c:3286      CALL __os_copy4
.org 0x3DC5
    MOV16 RP0,RP1 ; fs.c:3287      MOV16 RP0,RP1
.org 0x3DC7
    PUSH16 RP0 ; fs.c:3288      PUSH16 RP0
.org 0x3DC9
    LDI16 RP0,0x0008 ; fs.c:3289      LDI16 RP0,8
.org 0x3DCD
    ADD16 RP0,RP3 ; fs.c:3290      ADD16 RP0,RP3
.org 0x3DCF
    LDI16 RP1,0x0016 ; fs.c:3291      LDI16 RP1,22
.org 0x3DD3
    ADD16 RP1,RP3 ; fs.c:3292      ADD16 RP1,RP3
.org 0x3DD5
    CALL 0x4AC8 ; fs.c:3293      CALL __os_copy4
.org 0x3DD8
    MOV16 RP0,RP1 ; fs.c:3294      MOV16 RP0,RP1
.org 0x3DDA
    MOV16 RP1,RP0 ; fs.c:3295      MOV16 RP1,RP0
.org 0x3DDC
    POP16 RP0 ; fs.c:3296      POP16 RP0
.org 0x3DDE
    PUSH16 RP3 ; fs.c:3297      PUSH16 RP3
.org 0x3DE0
    LDXI16 RP2,[RP0+2] ; fs.c:3298      LDXI16 RP2,[RP0+2]
.org 0x3DE3
    LDXI16 RP3,[RP1+2] ; fs.c:3299      LDXI16 RP3,[RP1+2]
.org 0x3DE6
    CMP16 RP2,RP3 ; fs.c:3300      CMP16 RP2,RP3
.org 0x3DE8
    BLO +16 ; fs.c:3301      BLO L_308
.org 0x3DEA
    BNE +20 ; fs.c:3302      BNE L_309
.org 0x3DEC
    LDXI16 RP2,[RP0+0] ; fs.c:3303      LDXI16 RP2,[RP0+0]
.org 0x3DEF
    LDXI16 RP3,[RP1+0] ; fs.c:3304      LDXI16 RP3,[RP1+0]
.org 0x3DF2
    CMP16 RP2,RP3 ; fs.c:3305      CMP16 RP2,RP3
.org 0x3DF4
    BLO +4 ; fs.c:3306      BLO L_308
.org 0x3DF6
    BNE +8 ; fs.c:3307      BNE L_309
.org 0x3DF8
    JR +12 ; fs.c:3308      JR L_310
.org 0x3DFA
    LDI16 RP0,0x0001 ; fs.c:3310      LDI16 RP0,1
.org 0x3DFE
    JR +10 ; fs.c:3311      JR L_311
.org 0x3E00
    LDI16 RP0,0x0001 ; fs.c:3313      LDI16 RP0,1
.org 0x3E04
    JR +4 ; fs.c:3314      JR L_311
.org 0x3E06
    LDI16 RP0,0x0000 ; fs.c:3316      LDI16 RP0,0
.org 0x3E0A
    POP16 RP3 ; fs.c:3318      POP16 RP3
.org 0x3E0C
    OR R0,R1 ; fs.c:3320      OR R0,R1
.org 0x3E0E
    BEQ +3 ; fs.c:3321      BEQ +3
.org 0x3E10
    JMP 0x3C41 ; fs.c:3322      JMP L_291
.org 0x3E13
    LDI16 RP0,0x7205 ; fs.c:3326      LDI16 RP0,0x7205
.org 0x3E17
    JR +4 ; fs.c:3327      JR L_281
.org 0x3E19
    LDI16 RP0,0x0000 ; fs.c:3329      LDI16 RP0,0
.org 0x3E1D
    LDI16 RP1,0x001E ; fs.c:3331      LDI16 RP1,30
.org 0x3E21
    ADD16 RP3,RP1 ; fs.c:3332      ADD16 RP3,RP1
.org 0x3E23
    RET ; fs.c:3333      RET
.org 0x3E24
    LDI16 RP1,0x0026 ; fs.c:3337      LDI16 RP1,38
.org 0x3E28
    SUB16 RP3,RP1 ; fs.c:3338      SUB16 RP3,RP1
.org 0x3E2A
    LDI16 RP1,0xA000 ; fs.c:3339      LDI16 RP1,0xA000
.org 0x3E2E
    CMP16 RP3,RP1 ; fs.c:3340      CMP16 RP3,RP1
.org 0x3E30
    BHS +3 ; fs.c:3341      BHS +3
.org 0x3E32
    JMP 0x4AC5 ; fs.c:3342      JMP __frame_fault
.org 0x3E35
    LDS16 RP0,[SP+4] ; fs.c:3343      LDS16 RP0,[SP+4]
.org 0x3E38
    STXI16 [RP3+0],RP0 ; fs.c:3344      STXI16 [RP3+0],RP0
.org 0x3E3B
    LDS16 RP0,[SP+2] ; fs.c:3345      LDS16 RP0,[SP+2]
.org 0x3E3E
    STXI16 [RP3+2],RP0 ; fs.c:3346      STXI16 [RP3+2],RP0
.org 0x3E41
    LDI16 RP0,0x0000 ; fs.c:3350      LDI16 RP0,0x0000
.org 0x3E45
    MOV16 RP2,RP0 ; fs.c:3351      MOV16 RP2,RP0
.org 0x3E47
    LDI16 RP0,0x000E ; fs.c:3352      LDI16 RP0,14
.org 0x3E4B
    ADD16 RP0,RP3 ; fs.c:3353      ADD16 RP0,RP3
.org 0x3E4D
    STX16 [RP0],RP2 ; fs.c:3354      STX16 [RP0],RP2
.org 0x3E4F
    LDI16 RP1,0x0000 ; fs.c:3355      LDI16 RP1,0
.org 0x3E53
    TEST R5,R5 ; fs.c:3356      TEST R5,R5
.org 0x3E55
    BPL +4 ; fs.c:3357      BPL +4
.org 0x3E57
    LDI16 RP1,0xFFFF ; fs.c:3358      LDI16 RP1,65535
.org 0x3E5B
    STXI16 [RP0+2],RP1 ; fs.c:3359      STXI16 [RP0+2],RP1
.org 0x3E5E
    LDI16 RP1,0x0008 ; fs.c:3360      LDI16 RP1,8
.org 0x3E62
    ADD16 RP1,RP3 ; fs.c:3361      ADD16 RP1,RP3
.org 0x3E64
    CALL 0x4AC8 ; fs.c:3362      CALL __os_copy4
.org 0x3E67
    MOV16 RP0,RP3 ; fs.c:3367      MOV16 RP0,RP3
.org 0x3E69
    LDI16 RP1,0x000E ; fs.c:3368      LDI16 RP1,14
.org 0x3E6D
    ADD16 RP1,RP3 ; fs.c:3369      ADD16 RP1,RP3
.org 0x3E6F
    CALL 0x4AC8 ; fs.c:3370      CALL __os_copy4
.org 0x3E72
    MOV16 RP0,RP1 ; fs.c:3371      MOV16 RP0,RP1
.org 0x3E74
    LDI R4,0x00 ; fs.c:3372      LDI R4,0
.org 0x3E77
    LDXI16 RP1,[RP0+0] ; fs.c:3373      LDXI16 RP1,[RP0+0]
.org 0x3E7A
    OR R4,R2 ; fs.c:3374      OR R4,R2
.org 0x3E7C
    OR R4,R3 ; fs.c:3375      OR R4,R3
.org 0x3E7E
    LDXI16 RP1,[RP0+2] ; fs.c:3376      LDXI16 RP1,[RP0+2]
.org 0x3E81
    OR R4,R2 ; fs.c:3377      OR R4,R2
.org 0x3E83
    OR R4,R3 ; fs.c:3378      OR R4,R3
.org 0x3E85
    TEST R4,R4 ; fs.c:3379      TEST R4,R4
.org 0x3E87
    LDI16 RP0,0x0000 ; fs.c:3380      LDI16 RP0,0
.org 0x3E8B
    BEQ +2 ; fs.c:3381      BEQ +2
.org 0x3E8D
    INC16 RP0 ; fs.c:3382      INC16 RP0
.org 0x3E8F
    OR R0,R1 ; fs.c:3383      OR R0,R1
.org 0x3E91
    BEQ +97 ; fs.c:3384      BEQ L_322
.org 0x3E93
    MOV16 RP0,RP3 ; fs.c:3386      MOV16 RP0,RP3
.org 0x3E95
    LDI16 RP1,0x0012 ; fs.c:3387      LDI16 RP1,18
.org 0x3E99
    ADD16 RP1,RP3 ; fs.c:3388      ADD16 RP1,RP3
.org 0x3E9B
    CALL 0x4AC8 ; fs.c:3389      CALL __os_copy4
.org 0x3E9E
    MOV16 RP0,RP1 ; fs.c:3390      MOV16 RP0,RP1
.org 0x3EA0
    PUSH16 RP0 ; fs.c:3391      PUSH16 RP0
.org 0x3EA2
    LDI16 RP0,0x0016 ; fs.c:3392      LDI16 RP0,22
.org 0x3EA6
    ADD16 RP0,RP3 ; fs.c:3393      ADD16 RP0,RP3
.org 0x3EA8
    LDI16 RP1,0xFFFF ; fs.c:3394      LDI16 RP1,0xFFFF
.org 0x3EAC
    STXI16 [RP0+0],RP1 ; fs.c:3395      STXI16 [RP0+0],RP1
.org 0x3EAF
    LDI16 RP1,0x0FFF ; fs.c:3396      LDI16 RP1,0x0FFF
.org 0x3EB3
    STXI16 [RP0+2],RP1 ; fs.c:3397      STXI16 [RP0+2],RP1
.org 0x3EB6
    MOV16 RP1,RP0 ; fs.c:3398      MOV16 RP1,RP0
.org 0x3EB8
    POP16 RP0 ; fs.c:3399      POP16 RP0
.org 0x3EBA
    PUSH16 RP3 ; fs.c:3400      PUSH16 RP3
.org 0x3EBC
    LDXI16 RP2,[RP0+2] ; fs.c:3401      LDXI16 RP2,[RP0+2]
.org 0x3EBF
    LDXI16 RP3,[RP1+2] ; fs.c:3402      LDXI16 RP3,[RP1+2]
.org 0x3EC2
    CMP16 RP2,RP3 ; fs.c:3403      CMP16 RP2,RP3
.org 0x3EC4
    BLO +16 ; fs.c:3404      BLO L_324
.org 0x3EC6
    BNE +20 ; fs.c:3405      BNE L_325
.org 0x3EC8
    LDXI16 RP2,[RP0+0] ; fs.c:3406      LDXI16 RP2,[RP0+0]
.org 0x3ECB
    LDXI16 RP3,[RP1+0] ; fs.c:3407      LDXI16 RP3,[RP1+0]
.org 0x3ECE
    CMP16 RP2,RP3 ; fs.c:3408      CMP16 RP2,RP3
.org 0x3ED0
    BLO +4 ; fs.c:3409      BLO L_324
.org 0x3ED2
    BNE +8 ; fs.c:3410      BNE L_325
.org 0x3ED4
    JR +12 ; fs.c:3411      JR L_326
.org 0x3ED6
    LDI16 RP0,0x0001 ; fs.c:3413      LDI16 RP0,1
.org 0x3EDA
    JR +10 ; fs.c:3414      JR L_327
.org 0x3EDC
    LDI16 RP0,0x0001 ; fs.c:3416      LDI16 RP0,1
.org 0x3EE0
    JR +4 ; fs.c:3417      JR L_327
.org 0x3EE2
    LDI16 RP0,0x0000 ; fs.c:3419      LDI16 RP0,0
.org 0x3EE6
    POP16 RP3 ; fs.c:3421      POP16 RP3
.org 0x3EE8
    OR R0,R1 ; fs.c:3422      OR R0,R1
.org 0x3EEA
    LDI16 RP0,0x0000 ; fs.c:3423      LDI16 RP0,0
.org 0x3EEE
    BEQ +2 ; fs.c:3424      BEQ +2
.org 0x3EF0
    INC16 RP0 ; fs.c:3425      INC16 RP0
.org 0x3EF2
    JR +4 ; fs.c:3426      JR L_323
.org 0x3EF4
    LDI16 RP0,0x0000 ; fs.c:3428      LDI16 RP0,0
.org 0x3EF8
    OR R0,R1 ; fs.c:3430      OR R0,R1
.org 0x3EFA
    BNE +3 ; fs.c:3431      BNE +3
.org 0x3EFC
    JMP 0x40D7 ; fs.c:3432      JMP L_321
.org 0x3EFF
    LDI16 RP0,0x0008 ; fs.c:3434      LDI16 RP0,8
.org 0x3F03
    ADD16 RP0,RP3 ; fs.c:3435      ADD16 RP0,RP3
.org 0x3F05
    PUSH16 RP0 ; fs.c:3436      PUSH16 RP0
.org 0x3F07
    LDI16 RP1,0x001A ; fs.c:3437      LDI16 RP1,26
.org 0x3F0B
    ADD16 RP1,RP3 ; fs.c:3438      ADD16 RP1,RP3
.org 0x3F0D
    CALL 0x4AC8 ; fs.c:3439      CALL __os_copy4
.org 0x3F10
    MOV16 RP0,RP1 ; fs.c:3440      MOV16 RP0,RP1
.org 0x3F12
    LDI16 RP2,0x0001 ; fs.c:3441      LDI16 RP2,1
.org 0x3F16
    LDXI16 RP1,[RP0+0] ; fs.c:3442      LDXI16 RP1,[RP0+0]
.org 0x3F19
    ADD16 RP1,RP2 ; fs.c:3443      ADD16 RP1,RP2
.org 0x3F1B
    STXI16 [RP0+0],RP1 ; fs.c:3444      STXI16 [RP0+0],RP1
.org 0x3F1E
    LDI16 RP2,0x0000 ; fs.c:3445      LDI16 RP2,0
.org 0x3F22
    LDXI16 RP1,[RP0+2] ; fs.c:3446      LDXI16 RP1,[RP0+2]
.org 0x3F25
    ADC16 RP1,RP2 ; fs.c:3447      ADC16 RP1,RP2
.org 0x3F27
    STXI16 [RP0+2],RP1 ; fs.c:3448      STXI16 [RP0+2],RP1
.org 0x3F2A
    POP16 RP1 ; fs.c:3449      POP16 RP1
.org 0x3F2C
    CALL 0x4AC8 ; fs.c:3450      CALL __os_copy4
.org 0x3F2F
    PUSH16 RP0 ; fs.c:3451      PUSH16 RP0
.org 0x3F31
    LDI16 RP0,0x8423 ; fs.c:3452      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3F35
    LDI16 RP1,0x001E ; fs.c:3453      LDI16 RP1,30
.org 0x3F39
    ADD16 RP1,RP3 ; fs.c:3454      ADD16 RP1,RP3
.org 0x3F3B
    CALL 0x4AC8 ; fs.c:3455      CALL __os_copy4
.org 0x3F3E
    MOV16 RP0,RP1 ; fs.c:3456      MOV16 RP0,RP1
.org 0x3F40
    MOV16 RP1,RP0 ; fs.c:3457      MOV16 RP1,RP0
.org 0x3F42
    POP16 RP0 ; fs.c:3458      POP16 RP0
.org 0x3F44
    PUSH16 RP3 ; fs.c:3459      PUSH16 RP3
.org 0x3F46
    LDXI16 RP2,[RP0+2] ; fs.c:3460      LDXI16 RP2,[RP0+2]
.org 0x3F49
    LDXI16 RP3,[RP1+2] ; fs.c:3461      LDXI16 RP3,[RP1+2]
.org 0x3F4C
    CMP16 RP2,RP3 ; fs.c:3462      CMP16 RP2,RP3
.org 0x3F4E
    BLO +16 ; fs.c:3463      BLO L_331
.org 0x3F50
    BNE +20 ; fs.c:3464      BNE L_332
.org 0x3F52
    LDXI16 RP2,[RP0+0] ; fs.c:3465      LDXI16 RP2,[RP0+0]
.org 0x3F55
    LDXI16 RP3,[RP1+0] ; fs.c:3466      LDXI16 RP3,[RP1+0]
.org 0x3F58
    CMP16 RP2,RP3 ; fs.c:3467      CMP16 RP2,RP3
.org 0x3F5A
    BLO +4 ; fs.c:3468      BLO L_331
.org 0x3F5C
    BNE +8 ; fs.c:3469      BNE L_332
.org 0x3F5E
    JR +12 ; fs.c:3470      JR L_333
.org 0x3F60
    LDI16 RP0,0x0000 ; fs.c:3472      LDI16 RP0,0
.org 0x3F64
    JR +10 ; fs.c:3473      JR L_334
.org 0x3F66
    LDI16 RP0,0x0001 ; fs.c:3475      LDI16 RP0,1
.org 0x3F6A
    JR +4 ; fs.c:3476      JR L_334
.org 0x3F6C
    LDI16 RP0,0x0000 ; fs.c:3478      LDI16 RP0,0
.org 0x3F70
    POP16 RP3 ; fs.c:3480      POP16 RP3
.org 0x3F72
    OR R0,R1 ; fs.c:3481      OR R0,R1
.org 0x3F74
    BEQ +7 ; fs.c:3482      BEQ L_329
.org 0x3F76
    LDI16 RP0,0x7202 ; fs.c:3484      LDI16 RP0,0x7202
.org 0x3F7A
    JMP 0x40E1 ; fs.c:3485      JMP L_312
.org 0x3F7D
    MOV16 RP0,RP3 ; fs.c:3488      MOV16 RP0,RP3
.org 0x3F7F
    LDI16 RP1,0x001A ; fs.c:3489      LDI16 RP1,26
.org 0x3F83
    ADD16 RP1,RP3 ; fs.c:3490      ADD16 RP1,RP3
.org 0x3F85
    CALL 0x4AC8 ; fs.c:3491      CALL __os_copy4
.org 0x3F88
    MOV16 RP0,RP1 ; fs.c:3492      MOV16 RP0,RP1
.org 0x3F8A
    LDXI16 RP1,[RP0+0] ; fs.c:3493      LDXI16 RP1,[RP0+0]
.org 0x3F8D
    PUSH16 RP1 ; fs.c:3494      PUSH16 RP1
.org 0x3F8F
    LDXI16 RP1,[RP0+2] ; fs.c:3495      LDXI16 RP1,[RP0+2]
.org 0x3F92
    PUSH16 RP1 ; fs.c:3496      PUSH16 RP1
.org 0x3F94
    LDI16 RP0,0x0004 ; fs.c:3497      LDI16 RP0,4
.org 0x3F98
    ADD16 RP0,RP3 ; fs.c:3498      ADD16 RP0,RP3
.org 0x3F9A
    PUSH16 RP0 ; fs.c:3499      PUSH16 RP0
.org 0x3F9C
    CALL 0x3365 ; fs.c:3500      CALL c_6661745F676574
.org 0x3F9F
    ADJSP +6 ; fs.c:3501      ADJSP +6
.org 0x3FA1
    STXI16 [RP3+12],RP0 ; fs.c:3502      STXI16 [RP3+12],RP0
.org 0x3FA4
    LDXI16 RP0,[RP3+12] ; fs.c:3503      LDXI16 RP0,[RP3+12]
.org 0x3FA7
    OR R0,R1 ; fs.c:3504      OR R0,R1
.org 0x3FA9
    BEQ +6 ; fs.c:3505      BEQ L_335
.org 0x3FAB
    LDXI16 RP0,[RP3+12] ; fs.c:3507      LDXI16 RP0,[RP3+12]
.org 0x3FAE
    JMP 0x40E1 ; fs.c:3508      JMP L_312
.org 0x3FB1
    LDI16 RP0,0x0004 ; fs.c:3510      LDI16 RP0,4
.org 0x3FB5
    ADD16 RP0,RP3 ; fs.c:3511      ADD16 RP0,RP3
.org 0x3FB7
    LDI16 RP1,0x001A ; fs.c:3512      LDI16 RP1,26
.org 0x3FBB
    ADD16 RP1,RP3 ; fs.c:3513      ADD16 RP1,RP3
.org 0x3FBD
    CALL 0x4AC8 ; fs.c:3514      CALL __os_copy4
.org 0x3FC0
    MOV16 RP0,RP1 ; fs.c:3515      MOV16 RP0,RP1
.org 0x3FC2
    LDI R4,0x00 ; fs.c:3516      LDI R4,0
.org 0x3FC5
    LDXI16 RP1,[RP0+0] ; fs.c:3517      LDXI16 RP1,[RP0+0]
.org 0x3FC8
    OR R4,R2 ; fs.c:3518      OR R4,R2
.org 0x3FCA
    OR R4,R3 ; fs.c:3519      OR R4,R3
.org 0x3FCC
    LDXI16 RP1,[RP0+2] ; fs.c:3520      LDXI16 RP1,[RP0+2]
.org 0x3FCF
    OR R4,R2 ; fs.c:3521      OR R4,R2
.org 0x3FD1
    OR R4,R3 ; fs.c:3522      OR R4,R3
.org 0x3FD3
    TEST R4,R4 ; fs.c:3523      TEST R4,R4
.org 0x3FD5
    LDI16 RP0,0x0000 ; fs.c:3524      LDI16 RP0,0
.org 0x3FD9
    BNE +2 ; fs.c:3525      BNE +2
.org 0x3FDB
    INC16 RP0 ; fs.c:3526      INC16 RP0
.org 0x3FDD
    OR R0,R1 ; fs.c:3527      OR R0,R1
.org 0x3FDF
    BEQ +7 ; fs.c:3528      BEQ L_337
.org 0x3FE1
    LDI16 RP0,0x7202 ; fs.c:3530      LDI16 RP0,0x7202
.org 0x3FE5
    JMP 0x40E1 ; fs.c:3531      JMP L_312
.org 0x3FE8
    MOV16 RP0,RP3 ; fs.c:3534      MOV16 RP0,RP3
.org 0x3FEA
    LDI16 RP1,0x001A ; fs.c:3535      LDI16 RP1,26
.org 0x3FEE
    ADD16 RP1,RP3 ; fs.c:3536      ADD16 RP1,RP3
.org 0x3FF0
    CALL 0x4AC8 ; fs.c:3537      CALL __os_copy4
.org 0x3FF3
    MOV16 RP0,RP1 ; fs.c:3538      MOV16 RP0,RP1
.org 0x3FF5
    LDXI16 RP1,[RP0+0] ; fs.c:3539      LDXI16 RP1,[RP0+0]
.org 0x3FF8
    PUSH16 RP1 ; fs.c:3540      PUSH16 RP1
.org 0x3FFA
    LDXI16 RP1,[RP0+2] ; fs.c:3541      LDXI16 RP1,[RP0+2]
.org 0x3FFD
    PUSH16 RP1 ; fs.c:3542      PUSH16 RP1
.org 0x3FFF
    LDI16 RP0,0x0004 ; fs.c:3543      LDI16 RP0,4
.org 0x4003
    ADD16 RP0,RP3 ; fs.c:3544      ADD16 RP0,RP3
.org 0x4005
    LDI16 RP1,0x001E ; fs.c:3545      LDI16 RP1,30
.org 0x4009
    ADD16 RP1,RP3 ; fs.c:3546      ADD16 RP1,RP3
.org 0x400B
    CALL 0x4AC8 ; fs.c:3547      CALL __os_copy4
.org 0x400E
    MOV16 RP0,RP1 ; fs.c:3548      MOV16 RP0,RP1
.org 0x4010
    LDXI16 RP1,[RP0+0] ; fs.c:3549      LDXI16 RP1,[RP0+0]
.org 0x4013
    PUSH16 RP1 ; fs.c:3550      PUSH16 RP1
.org 0x4015
    LDXI16 RP1,[RP0+2] ; fs.c:3551      LDXI16 RP1,[RP0+2]
.org 0x4018
    PUSH16 RP1 ; fs.c:3552      PUSH16 RP1
.org 0x401A
    LDI16 RP0,0x0000 ; fs.c:3553      LDI16 RP0,0x0000
.org 0x401E
    MOV16 RP2,RP0 ; fs.c:3554      MOV16 RP2,RP0
.org 0x4020
    LDI16 RP0,0x0022 ; fs.c:3555      LDI16 RP0,34
.org 0x4024
    ADD16 RP0,RP3 ; fs.c:3556      ADD16 RP0,RP3
.org 0x4026
    STX16 [RP0],RP2 ; fs.c:3557      STX16 [RP0],RP2
.org 0x4028
    LDI16 RP1,0x0000 ; fs.c:3558      LDI16 RP1,0
.org 0x402C
    TEST R5,R5 ; fs.c:3559      TEST R5,R5
.org 0x402E
    BPL +4 ; fs.c:3560      BPL +4
.org 0x4030
    LDI16 RP1,0xFFFF ; fs.c:3561      LDI16 RP1,65535
.org 0x4034
    STXI16 [RP0+2],RP1 ; fs.c:3562      STXI16 [RP0+2],RP1
.org 0x4037
    LDXI16 RP1,[RP0+0] ; fs.c:3563      LDXI16 RP1,[RP0+0]
.org 0x403A
    PUSH16 RP1 ; fs.c:3564      PUSH16 RP1
.org 0x403C
    LDXI16 RP1,[RP0+2] ; fs.c:3565      LDXI16 RP1,[RP0+2]
.org 0x403F
    PUSH16 RP1 ; fs.c:3566      PUSH16 RP1
.org 0x4041
    CALL 0x35AC ; fs.c:3567      CALL c_6661745F736574
.org 0x4044
    ADJSP +12 ; fs.c:3568      ADJSP +12
.org 0x4046
    STXI16 [RP3+12],RP0 ; fs.c:3569      STXI16 [RP3+12],RP0
.org 0x4049
    LDXI16 RP0,[RP3+12] ; fs.c:3570      LDXI16 RP0,[RP3+12]
.org 0x404C
    OR R0,R1 ; fs.c:3571      OR R0,R1
.org 0x404E
    BEQ +6 ; fs.c:3572      BEQ L_339
.org 0x4050
    LDXI16 RP0,[RP3+12] ; fs.c:3574      LDXI16 RP0,[RP3+12]
.org 0x4053
    JMP 0x40E1 ; fs.c:3575      JMP L_312
.org 0x4056
    MOV16 RP0,RP3 ; fs.c:3577      MOV16 RP0,RP3
.org 0x4058
    LDI16 RP1,0x001A ; fs.c:3578      LDI16 RP1,26
.org 0x405C
    ADD16 RP1,RP3 ; fs.c:3579      ADD16 RP1,RP3
.org 0x405E
    CALL 0x4AC8 ; fs.c:3580      CALL __os_copy4
.org 0x4061
    MOV16 RP0,RP1 ; fs.c:3581      MOV16 RP0,RP1
.org 0x4063
    PUSH16 RP0 ; fs.c:3582      PUSH16 RP0
.org 0x4065
    LDI16 RP0,0x8433 ; fs.c:3583      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x4069
    LDI16 RP1,0x001E ; fs.c:3584      LDI16 RP1,30
.org 0x406D
    ADD16 RP1,RP3 ; fs.c:3585      ADD16 RP1,RP3
.org 0x406F
    CALL 0x4AC8 ; fs.c:3586      CALL __os_copy4
.org 0x4072
    MOV16 RP0,RP1 ; fs.c:3587      MOV16 RP0,RP1
.org 0x4074
    MOV16 RP1,RP0 ; fs.c:3588      MOV16 RP1,RP0
.org 0x4076
    POP16 RP0 ; fs.c:3589      POP16 RP0
.org 0x4078
    PUSH16 RP3 ; fs.c:3590      PUSH16 RP3
.org 0x407A
    LDXI16 RP2,[RP0+2] ; fs.c:3591      LDXI16 RP2,[RP0+2]
.org 0x407D
    LDXI16 RP3,[RP1+2] ; fs.c:3592      LDXI16 RP3,[RP1+2]
.org 0x4080
    CMP16 RP2,RP3 ; fs.c:3593      CMP16 RP2,RP3
.org 0x4082
    BLO +16 ; fs.c:3594      BLO L_343
.org 0x4084
    BNE +20 ; fs.c:3595      BNE L_344
.org 0x4086
    LDXI16 RP2,[RP0+0] ; fs.c:3596      LDXI16 RP2,[RP0+0]
.org 0x4089
    LDXI16 RP3,[RP1+0] ; fs.c:3597      LDXI16 RP3,[RP1+0]
.org 0x408C
    CMP16 RP2,RP3 ; fs.c:3598      CMP16 RP2,RP3
.org 0x408E
    BLO +4 ; fs.c:3599      BLO L_343
.org 0x4090
    BNE +8 ; fs.c:3600      BNE L_344
.org 0x4092
    JR +12 ; fs.c:3601      JR L_345
.org 0x4094
    LDI16 RP0,0x0001 ; fs.c:3603      LDI16 RP0,1
.org 0x4098
    JR +10 ; fs.c:3604      JR L_346
.org 0x409A
    LDI16 RP0,0x0000 ; fs.c:3606      LDI16 RP0,0
.org 0x409E
    JR +4 ; fs.c:3607      JR L_346
.org 0x40A0
    LDI16 RP0,0x0000 ; fs.c:3609      LDI16 RP0,0
.org 0x40A4
    POP16 RP3 ; fs.c:3611      POP16 RP3
.org 0x40A6
    OR R0,R1 ; fs.c:3612      OR R0,R1
.org 0x40A8
    BEQ +20 ; fs.c:3613      BEQ L_341
.org 0x40AA
    MOV16 RP0,RP3 ; fs.c:3615      MOV16 RP0,RP3
.org 0x40AC
    LDI16 RP1,0x0022 ; fs.c:3616      LDI16 RP1,34
.org 0x40B0
    ADD16 RP1,RP3 ; fs.c:3617      ADD16 RP1,RP3
.org 0x40B2
    CALL 0x4AC8 ; fs.c:3618      CALL __os_copy4
.org 0x40B5
    MOV16 RP0,RP1 ; fs.c:3619      MOV16 RP0,RP1
.org 0x40B7
    LDI16 RP1,0x8433 ; fs.c:3620      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x40BB
    CALL 0x4AC8 ; fs.c:3621      CALL __os_copy4
.org 0x40BE
    LDI16 RP0,0x0004 ; fs.c:3623      LDI16 RP0,4
.org 0x40C2
    ADD16 RP0,RP3 ; fs.c:3624      ADD16 RP0,RP3
.org 0x40C4
    LDI16 RP1,0x001A ; fs.c:3625      LDI16 RP1,26
.org 0x40C8
    ADD16 RP1,RP3 ; fs.c:3626      ADD16 RP1,RP3
.org 0x40CA
    CALL 0x4AC8 ; fs.c:3627      CALL __os_copy4
.org 0x40CD
    MOV16 RP0,RP1 ; fs.c:3628      MOV16 RP0,RP1
.org 0x40CF
    MOV16 RP1,RP3 ; fs.c:3629      MOV16 RP1,RP3
.org 0x40D1
    CALL 0x4AC8 ; fs.c:3630      CALL __os_copy4
.org 0x40D4
    JMP 0x3E67 ; fs.c:3634      JMP L_319
.org 0x40D7
    LDI16 RP0,0x0000 ; fs.c:3638      LDI16 RP0,0x0000
.org 0x40DB
    JR +4 ; fs.c:3639      JR L_312
.org 0x40DD
    LDI16 RP0,0x0000 ; fs.c:3641      LDI16 RP0,0
.org 0x40E1
    LDI16 RP1,0x0026 ; fs.c:3643      LDI16 RP1,38
.org 0x40E5
    ADD16 RP3,RP1 ; fs.c:3644      ADD16 RP3,RP1
.org 0x40E7
    RET ; fs.c:3645      RET
.org 0x40E8
    LDI16 RP1,0x000C ; fs.c:3649      LDI16 RP1,12
.org 0x40EC
    SUB16 RP3,RP1 ; fs.c:3650      SUB16 RP3,RP1
.org 0x40EE
    LDI16 RP1,0xA000 ; fs.c:3651      LDI16 RP1,0xA000
.org 0x40F2
    CMP16 RP3,RP1 ; fs.c:3652      CMP16 RP3,RP1
.org 0x40F4
    BHS +3 ; fs.c:3653      BHS +3
.org 0x40F6
    JMP 0x4AC5 ; fs.c:3654      JMP __frame_fault
.org 0x40F9
    LD R0,[0x8422] ; fs.c:3658      LD R0,[c_77726974655F6C6F636B6564]
.org 0x40FD
    LDI R1,0x00 ; fs.c:3659      LDI R1,0
.org 0x4100
    OR R0,R1 ; fs.c:3660      OR R0,R1
.org 0x4102
    BEQ +7 ; fs.c:3661      BEQ L_351
.org 0x4104
    LDI16 RP0,0x7206 ; fs.c:3663      LDI16 RP0,0x7206
.org 0x4108
    JMP 0x41DB ; fs.c:3664      JMP L_347
.org 0x410B
    LDI16 RP0,0x8437 ; fs.c:3667      LDI16 RP0,g_info_lba_1045
.org 0x410F
    LDI16 RP1,0x0008 ; fs.c:3668      LDI16 RP1,8
.org 0x4113
    ADD16 RP1,RP3 ; fs.c:3669      ADD16 RP1,RP3
.org 0x4115
    CALL 0x4AC8 ; fs.c:3670      CALL __os_copy4
.org 0x4118
    MOV16 RP0,RP1 ; fs.c:3671      MOV16 RP0,RP1
.org 0x411A
    LDXI16 RP1,[RP0+0] ; fs.c:3672      LDXI16 RP1,[RP0+0]
.org 0x411D
    PUSH16 RP1 ; fs.c:3673      PUSH16 RP1
.org 0x411F
    LDXI16 RP1,[RP0+2] ; fs.c:3674      LDXI16 RP1,[RP0+2]
.org 0x4122
    PUSH16 RP1 ; fs.c:3675      PUSH16 RP1
.org 0x4124
    LDI16 RP0,0x0000 ; fs.c:3676      LDI16 RP0,0x0000
.org 0x4128
    LDI R1,0x00 ; fs.c:3677      LDI R1,0
.org 0x412B
    PUSH16 RP0 ; fs.c:3678      PUSH16 RP0
.org 0x412D
    CALL 0x4875 ; fs.c:3679      CALL fn_info_106
.org 0x4130
    ADJSP +6 ; fs.c:3680      ADJSP +6
.org 0x4132
    STXI16 [RP3+0],RP0 ; fs.c:3681      STXI16 [RP3+0],RP0
.org 0x4135
    LDXI16 RP0,[RP3+0] ; fs.c:3682      LDXI16 RP0,[RP3+0]
.org 0x4138
    OR R0,R1 ; fs.c:3683      OR R0,R1
.org 0x413A
    BEQ +6 ; fs.c:3684      BEQ L_353
.org 0x413C
    LDXI16 RP0,[RP3+0] ; fs.c:3686      LDXI16 RP0,[RP3+0]
.org 0x413F
    JMP 0x41DB ; fs.c:3687      JMP L_347
.org 0x4142
    LDI16 RP0,0x843B ; fs.c:3689      LDI16 RP0,g_backup_info_1049
.org 0x4146
    LDI16 RP1,0x0008 ; fs.c:3690      LDI16 RP1,8
.org 0x414A
    ADD16 RP1,RP3 ; fs.c:3691      ADD16 RP1,RP3
.org 0x414C
    CALL 0x4AC8 ; fs.c:3692      CALL __os_copy4
.org 0x414F
    MOV16 RP0,RP1 ; fs.c:3693      MOV16 RP0,RP1
.org 0x4151
    LDXI16 RP1,[RP0+0] ; fs.c:3694      LDXI16 RP1,[RP0+0]
.org 0x4154
    PUSH16 RP1 ; fs.c:3695      PUSH16 RP1
.org 0x4156
    LDXI16 RP1,[RP0+2] ; fs.c:3696      LDXI16 RP1,[RP0+2]
.org 0x4159
    PUSH16 RP1 ; fs.c:3697      PUSH16 RP1
.org 0x415B
    LDI16 RP0,0x0000 ; fs.c:3698      LDI16 RP0,0x0000
.org 0x415F
    LDI R1,0x00 ; fs.c:3699      LDI R1,0
.org 0x4162
    PUSH16 RP0 ; fs.c:3700      PUSH16 RP0
.org 0x4164
    CALL 0x4875 ; fs.c:3701      CALL fn_info_106
.org 0x4167
    ADJSP +6 ; fs.c:3702      ADJSP +6
.org 0x4169
    STXI16 [RP3+0],RP0 ; fs.c:3703      STXI16 [RP3+0],RP0
.org 0x416C
    LDXI16 RP0,[RP3+0] ; fs.c:3704      LDXI16 RP0,[RP3+0]
.org 0x416F
    OR R0,R1 ; fs.c:3705      OR R0,R1
.org 0x4171
    BEQ +5 ; fs.c:3706      BEQ L_355
.org 0x4173
    LDXI16 RP0,[RP3+0] ; fs.c:3708      LDXI16 RP0,[RP3+0]
.org 0x4176
    JR +99 ; fs.c:3709      JR L_347
.org 0x4178
    LDI16 RP0,0x8437 ; fs.c:3712      LDI16 RP0,g_info_lba_1045
.org 0x417C
    LDI16 RP1,0x0008 ; fs.c:3713      LDI16 RP1,8
.org 0x4180
    ADD16 RP1,RP3 ; fs.c:3714      ADD16 RP1,RP3
.org 0x4182
    CALL 0x4AC8 ; fs.c:3715      CALL __os_copy4
.org 0x4185
    MOV16 RP0,RP1 ; fs.c:3716      MOV16 RP0,RP1
.org 0x4187
    LDXI16 RP1,[RP0+0] ; fs.c:3717      LDXI16 RP1,[RP0+0]
.org 0x418A
    PUSH16 RP1 ; fs.c:3718      PUSH16 RP1
.org 0x418C
    LDXI16 RP1,[RP0+2] ; fs.c:3719      LDXI16 RP1,[RP0+2]
.org 0x418F
    PUSH16 RP1 ; fs.c:3720      PUSH16 RP1
.org 0x4191
    LDI16 RP0,0x0001 ; fs.c:3721      LDI16 RP0,0x0001
.org 0x4195
    LDI R1,0x00 ; fs.c:3722      LDI R1,0
.org 0x4198
    PUSH16 RP0 ; fs.c:3723      PUSH16 RP0
.org 0x419A
    CALL 0x4875 ; fs.c:3724      CALL fn_info_106
.org 0x419D
    ADJSP +6 ; fs.c:3725      ADJSP +6
.org 0x419F
    STXI16 [RP3+0],RP0 ; fs.c:3726      STXI16 [RP3+0],RP0
.org 0x41A2
    LDXI16 RP0,[RP3+0] ; fs.c:3727      LDXI16 RP0,[RP3+0]
.org 0x41A5
    OR R0,R1 ; fs.c:3728      OR R0,R1
.org 0x41A7
    BEQ +5 ; fs.c:3729      BEQ L_357
.org 0x41A9
    LDXI16 RP0,[RP3+0] ; fs.c:3731      LDXI16 RP0,[RP3+0]
.org 0x41AC
    JR +45 ; fs.c:3732      JR L_347
.org 0x41AE
    LDI16 RP0,0x843B ; fs.c:3734      LDI16 RP0,g_backup_info_1049
.org 0x41B2
    LDI16 RP1,0x0008 ; fs.c:3735      LDI16 RP1,8
.org 0x41B6
    ADD16 RP1,RP3 ; fs.c:3736      ADD16 RP1,RP3
.org 0x41B8
    CALL 0x4AC8 ; fs.c:3737      CALL __os_copy4
.org 0x41BB
    MOV16 RP0,RP1 ; fs.c:3738      MOV16 RP0,RP1
.org 0x41BD
    LDXI16 RP1,[RP0+0] ; fs.c:3739      LDXI16 RP1,[RP0+0]
.org 0x41C0
    PUSH16 RP1 ; fs.c:3740      PUSH16 RP1
.org 0x41C2
    LDXI16 RP1,[RP0+2] ; fs.c:3741      LDXI16 RP1,[RP0+2]
.org 0x41C5
    PUSH16 RP1 ; fs.c:3742      PUSH16 RP1
.org 0x41C7
    LDI16 RP0,0x0001 ; fs.c:3743      LDI16 RP0,0x0001
.org 0x41CB
    LDI R1,0x00 ; fs.c:3744      LDI R1,0
.org 0x41CE
    PUSH16 RP0 ; fs.c:3745      PUSH16 RP0
.org 0x41D0
    CALL 0x4875 ; fs.c:3746      CALL fn_info_106
.org 0x41D3
    ADJSP +6 ; fs.c:3747      ADJSP +6
.org 0x41D5
    JR +4 ; fs.c:3748      JR L_347
.org 0x41D7
    LDI16 RP0,0x0000 ; fs.c:3750      LDI16 RP0,0
.org 0x41DB
    LDI16 RP1,0x000C ; fs.c:3752      LDI16 RP1,12
.org 0x41DF
    ADD16 RP3,RP1 ; fs.c:3753      ADD16 RP3,RP1
.org 0x41E1
    RET ; fs.c:3754      RET
.org 0x41E2
    LDI16 RP1,0x000E ; fs.c:3758      LDI16 RP1,14
.org 0x41E6
    SUB16 RP3,RP1 ; fs.c:3759      SUB16 RP3,RP1
.org 0x41E8
    LDI16 RP1,0xA000 ; fs.c:3760      LDI16 RP1,0xA000
.org 0x41EC
    CMP16 RP3,RP1 ; fs.c:3761      CMP16 RP3,RP1
.org 0x41EE
    BHS +3 ; fs.c:3762      BHS +3
.org 0x41F0
    JMP 0x4AC5 ; fs.c:3763      JMP __frame_fault
.org 0x41F3
    LDS16 RP0,[SP+6] ; fs.c:3764      LDS16 RP0,[SP+6]
.org 0x41F6
    STXI [RP3+0],R0 ; fs.c:3765      STXI [RP3+0],R0
.org 0x41F9
    LDS16 RP0,[SP+4] ; fs.c:3766      LDS16 RP0,[SP+4]
.org 0x41FC
    STXI16 [RP3+1],RP0 ; fs.c:3767      STXI16 [RP3+1],RP0
.org 0x41FF
    LDS16 RP0,[SP+2] ; fs.c:3768      LDS16 RP0,[SP+2]
.org 0x4202
    STXI16 [RP3+3],RP0 ; fs.c:3769      STXI16 [RP3+3],RP0
.org 0x4205
    LDI16 RP0,0x0010 ; fs.c:3772      LDI16 RP0,0x0010
.org 0x4209
    PUSH16 RP0 ; fs.c:3773      PUSH16 RP0
.org 0x420B
    LDXI R0,[RP3+0] ; fs.c:3774      LDXI R0,[RP3+0]
.org 0x420E
    LDI R1,0x00 ; fs.c:3775      LDI R1,0
.org 0x4211
    SHL R0 ; fs.c:3776      SHL R0
.org 0x4213
    RCL R1 ; fs.c:3777      RCL R1
.org 0x4215
    MOV16 RP1,RP0 ; fs.c:3778      MOV16 RP1,RP0
.org 0x4217
    POP16 RP0 ; fs.c:3779      POP16 RP0
.org 0x4219
    ADD16 RP0,RP1 ; fs.c:3780      ADD16 RP0,RP1
.org 0x421B
    PUSH16 RP0 ; fs.c:3781      PUSH16 RP0
.org 0x421D
    LDXI16 RP0,[RP3+1] ; fs.c:3782      LDXI16 RP0,[RP3+1]
.org 0x4220
    LDI R2,0x07 ; fs.c:3783      LDI R2,7
.org 0x4223
    SHR R1 ; fs.c:3785      SHR R1
.org 0x4225
    RCR R0 ; fs.c:3786      RCR R0
.org 0x4227
    DEC R2 ; fs.c:3787      DEC R2
.org 0x4229
    BNE -8 ; fs.c:3788      BNE L_362
.org 0x422B
    MOV16 RP1,RP0 ; fs.c:3789      MOV16 RP1,RP0
.org 0x422D
    POP16 RP0 ; fs.c:3790      POP16 RP0
.org 0x422F
    ADD16 RP0,RP1 ; fs.c:3791      ADD16 RP0,RP1
.org 0x4231
    PUSH16 RP0 ; fs.c:3792      PUSH16 RP0
.org 0x4233
    LDXI16 RP0,[RP3+1] ; fs.c:3793      LDXI16 RP0,[RP3+1]
.org 0x4236
    ANDI R0,0x7F ; fs.c:3794      ANDI R0,127
.org 0x4239
    LDI R1,0x00 ; fs.c:3795      LDI R1,0
.org 0x423C
    LDI R2,0x05 ; fs.c:3796      LDI R2,5
.org 0x423F
    SHL R0 ; fs.c:3798      SHL R0
.org 0x4241
    RCL R1 ; fs.c:3799      RCL R1
.org 0x4243
    DEC R2 ; fs.c:3800      DEC R2
.org 0x4245
    BNE -8 ; fs.c:3801      BNE L_363
.org 0x4247
    PUSH16 RP0 ; fs.c:3802      PUSH16 RP0
.org 0x4249
    LDXI16 RP0,[RP3+3] ; fs.c:3803      LDXI16 RP0,[RP3+3]
.org 0x424C
    PUSH16 RP0 ; fs.c:3804      PUSH16 RP0
.org 0x424E
    LDI16 RP0,0x0020 ; fs.c:3805      LDI16 RP0,0x0020
.org 0x4252
    PUSH16 RP0 ; fs.c:3806      PUSH16 RP0
.org 0x4254
    CALL 0x7521 ; fs.c:3807      CALL c_61686E385F62616E6B5F72656164
.org 0x4257
    ADJSP +8 ; fs.c:3808      ADJSP +8
.org 0x4259
    JR +4 ; fs.c:3809      JR L_359
.org 0x425B
    LDI16 RP0,0x0000 ; fs.c:3811      LDI16 RP0,0
.org 0x425F
    LDI16 RP1,0x000E ; fs.c:3813      LDI16 RP1,14
.org 0x4263
    ADD16 RP3,RP1 ; fs.c:3814      ADD16 RP3,RP1
.org 0x4265
    RET ; fs.c:3815      RET
.org 0x4266
    LDI16 RP1,0x000E ; fs.c:3819      LDI16 RP1,14
.org 0x426A
    SUB16 RP3,RP1 ; fs.c:3820      SUB16 RP3,RP1
.org 0x426C
    LDI16 RP1,0xA000 ; fs.c:3821      LDI16 RP1,0xA000
.org 0x4270
    CMP16 RP3,RP1 ; fs.c:3822      CMP16 RP3,RP1
.org 0x4272
    BHS +3 ; fs.c:3823      BHS +3
.org 0x4274
    JMP 0x4AC5 ; fs.c:3824      JMP __frame_fault
.org 0x4277
    LDS16 RP0,[SP+6] ; fs.c:3825      LDS16 RP0,[SP+6]
.org 0x427A
    STXI [RP3+0],R0 ; fs.c:3826      STXI [RP3+0],R0
.org 0x427D
    LDS16 RP0,[SP+4] ; fs.c:3827      LDS16 RP0,[SP+4]
.org 0x4280
    STXI16 [RP3+1],RP0 ; fs.c:3828      STXI16 [RP3+1],RP0
.org 0x4283
    LDS16 RP0,[SP+2] ; fs.c:3829      LDS16 RP0,[SP+2]
.org 0x4286
    STXI16 [RP3+3],RP0 ; fs.c:3830      STXI16 [RP3+3],RP0
.org 0x4289
    LDI16 RP0,0x0010 ; fs.c:3833      LDI16 RP0,0x0010
.org 0x428D
    PUSH16 RP0 ; fs.c:3834      PUSH16 RP0
.org 0x428F
    LDXI R0,[RP3+0] ; fs.c:3835      LDXI R0,[RP3+0]
.org 0x4292
    LDI R1,0x00 ; fs.c:3836      LDI R1,0
.org 0x4295
    SHL R0 ; fs.c:3837      SHL R0
.org 0x4297
    RCL R1 ; fs.c:3838      RCL R1
.org 0x4299
    MOV16 RP1,RP0 ; fs.c:3839      MOV16 RP1,RP0
.org 0x429B
    POP16 RP0 ; fs.c:3840      POP16 RP0
.org 0x429D
    ADD16 RP0,RP1 ; fs.c:3841      ADD16 RP0,RP1
.org 0x429F
    PUSH16 RP0 ; fs.c:3842      PUSH16 RP0
.org 0x42A1
    LDXI16 RP0,[RP3+1] ; fs.c:3843      LDXI16 RP0,[RP3+1]
.org 0x42A4
    LDI R2,0x07 ; fs.c:3844      LDI R2,7
.org 0x42A7
    SHR R1 ; fs.c:3846      SHR R1
.org 0x42A9
    RCR R0 ; fs.c:3847      RCR R0
.org 0x42AB
    DEC R2 ; fs.c:3848      DEC R2
.org 0x42AD
    BNE -8 ; fs.c:3849      BNE L_367
.org 0x42AF
    MOV16 RP1,RP0 ; fs.c:3850      MOV16 RP1,RP0
.org 0x42B1
    POP16 RP0 ; fs.c:3851      POP16 RP0
.org 0x42B3
    ADD16 RP0,RP1 ; fs.c:3852      ADD16 RP0,RP1
.org 0x42B5
    PUSH16 RP0 ; fs.c:3853      PUSH16 RP0
.org 0x42B7
    LDXI16 RP0,[RP3+1] ; fs.c:3854      LDXI16 RP0,[RP3+1]
.org 0x42BA
    ANDI R0,0x7F ; fs.c:3855      ANDI R0,127
.org 0x42BD
    LDI R1,0x00 ; fs.c:3856      LDI R1,0
.org 0x42C0
    LDI R2,0x05 ; fs.c:3857      LDI R2,5
.org 0x42C3
    SHL R0 ; fs.c:3859      SHL R0
.org 0x42C5
    RCL R1 ; fs.c:3860      RCL R1
.org 0x42C7
    DEC R2 ; fs.c:3861      DEC R2
.org 0x42C9
    BNE -8 ; fs.c:3862      BNE L_368
.org 0x42CB
    PUSH16 RP0 ; fs.c:3863      PUSH16 RP0
.org 0x42CD
    LDXI16 RP0,[RP3+3] ; fs.c:3864      LDXI16 RP0,[RP3+3]
.org 0x42D0
    PUSH16 RP0 ; fs.c:3865      PUSH16 RP0
.org 0x42D2
    LDI16 RP0,0x0020 ; fs.c:3866      LDI16 RP0,0x0020
.org 0x42D6
    PUSH16 RP0 ; fs.c:3867      PUSH16 RP0
.org 0x42D8
    CALL 0x765F ; fs.c:3868      CALL c_61686E385F62616E6B5F7772697465
.org 0x42DB
    ADJSP +8 ; fs.c:3869      ADJSP +8
.org 0x42DD
    JR +4 ; fs.c:3870      JR L_364
.org 0x42DF
    LDI16 RP0,0x0000 ; fs.c:3872      LDI16 RP0,0
.org 0x42E3
    LDI16 RP1,0x000E ; fs.c:3874      LDI16 RP1,14
.org 0x42E7
    ADD16 RP3,RP1 ; fs.c:3875      ADD16 RP3,RP1
.org 0x42E9
    RET ; fs.c:3876      RET
.org 0x42EA
    LDI16 RP1,0x0020 ; fs.c:3880      LDI16 RP1,32
.org 0x42EE
    SUB16 RP3,RP1 ; fs.c:3881      SUB16 RP3,RP1
.org 0x42F0
    LDI16 RP1,0xA000 ; fs.c:3882      LDI16 RP1,0xA000
.org 0x42F4
    CMP16 RP3,RP1 ; fs.c:3883      CMP16 RP3,RP1
.org 0x42F6
    BHS +3 ; fs.c:3884      BHS +3
.org 0x42F8
    JMP 0x4AC5 ; fs.c:3885      JMP __frame_fault
.org 0x42FB
    LDS16 RP0,[SP+2] ; fs.c:3886      LDS16 RP0,[SP+2]
.org 0x42FE
    STXI16 [RP3+0],RP0 ; fs.c:3887      STXI16 [RP3+0],RP0
.org 0x4301
    LDI16 RP0,0x0000 ; fs.c:3892      LDI16 RP0,0x0000
.org 0x4305
    MOV16 RP2,RP0 ; fs.c:3893      MOV16 RP2,RP0
.org 0x4307
    LDI16 RP0,0x0010 ; fs.c:3894      LDI16 RP0,16
.org 0x430B
    ADD16 RP0,RP3 ; fs.c:3895      ADD16 RP0,RP3
.org 0x430D
    STX16 [RP0],RP2 ; fs.c:3896      STX16 [RP0],RP2
.org 0x430F
    LDI16 RP1,0x0000 ; fs.c:3897      LDI16 RP1,0
.org 0x4313
    TEST R5,R5 ; fs.c:3898      TEST R5,R5
.org 0x4315
    BPL +4 ; fs.c:3899      BPL +4
.org 0x4317
    LDI16 RP1,0xFFFF ; fs.c:3900      LDI16 RP1,65535
.org 0x431B
    STXI16 [RP0+2],RP1 ; fs.c:3901      STXI16 [RP0+2],RP1
.org 0x431E
    LDI16 RP1,0x000A ; fs.c:3902      LDI16 RP1,10
.org 0x4322
    ADD16 RP1,RP3 ; fs.c:3903      ADD16 RP1,RP3
.org 0x4324
    CALL 0x4AC8 ; fs.c:3904      CALL __os_copy4
.org 0x4327
    LDI16 RP0,0x0003 ; fs.c:3908      LDI16 RP0,0x0003
.org 0x432B
    MOV16 RP2,RP0 ; fs.c:3909      MOV16 RP2,RP0
.org 0x432D
    LDI16 RP0,0x0010 ; fs.c:3910      LDI16 RP0,16
.org 0x4331
    ADD16 RP0,RP3 ; fs.c:3911      ADD16 RP0,RP3
.org 0x4333
    STX16 [RP0],RP2 ; fs.c:3912      STX16 [RP0],RP2
.org 0x4335
    LDI16 RP1,0x0000 ; fs.c:3913      LDI16 RP1,0
.org 0x4339
    TEST R5,R5 ; fs.c:3914      TEST R5,R5
.org 0x433B
    BPL +4 ; fs.c:3915      BPL +4
.org 0x433D
    LDI16 RP1,0xFFFF ; fs.c:3916      LDI16 RP1,65535
.org 0x4341
    STXI16 [RP0+2],RP1 ; fs.c:3917      STXI16 [RP0+2],RP1
.org 0x4344
    LDI16 RP1,0x0002 ; fs.c:3918      LDI16 RP1,2
.org 0x4348
    ADD16 RP1,RP3 ; fs.c:3919      ADD16 RP1,RP3
.org 0x434A
    CALL 0x4AC8 ; fs.c:3920      CALL __os_copy4
.org 0x434D
    LDI16 RP0,0x0002 ; fs.c:3922      LDI16 RP0,2
.org 0x4351
    ADD16 RP0,RP3 ; fs.c:3923      ADD16 RP0,RP3
.org 0x4353
    LDI16 RP1,0x0010 ; fs.c:3924      LDI16 RP1,16
.org 0x4357
    ADD16 RP1,RP3 ; fs.c:3925      ADD16 RP1,RP3
.org 0x4359
    CALL 0x4AC8 ; fs.c:3926      CALL __os_copy4
.org 0x435C
    MOV16 RP0,RP1 ; fs.c:3927      MOV16 RP0,RP1
.org 0x435E
    PUSH16 RP0 ; fs.c:3928      PUSH16 RP0
.org 0x4360
    LDI16 RP0,0x8423 ; fs.c:3929      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x4364
    LDI16 RP1,0x0014 ; fs.c:3930      LDI16 RP1,20
.org 0x4368
    ADD16 RP1,RP3 ; fs.c:3931      ADD16 RP1,RP3
.org 0x436A
    CALL 0x4AC8 ; fs.c:3932      CALL __os_copy4
.org 0x436D
    MOV16 RP0,RP1 ; fs.c:3933      MOV16 RP0,RP1
.org 0x436F
    MOV16 RP1,RP0 ; fs.c:3934      MOV16 RP1,RP0
.org 0x4371
    POP16 RP0 ; fs.c:3935      POP16 RP0
.org 0x4373
    PUSH16 RP3 ; fs.c:3936      PUSH16 RP3
.org 0x4375
    LDXI16 RP2,[RP0+2] ; fs.c:3937      LDXI16 RP2,[RP0+2]
.org 0x4378
    LDXI16 RP3,[RP1+2] ; fs.c:3938      LDXI16 RP3,[RP1+2]
.org 0x437B
    CMP16 RP2,RP3 ; fs.c:3939      CMP16 RP2,RP3
.org 0x437D
    BLO +16 ; fs.c:3940      BLO L_380
.org 0x437F
    BNE +20 ; fs.c:3941      BNE L_381
.org 0x4381
    LDXI16 RP2,[RP0+0] ; fs.c:3942      LDXI16 RP2,[RP0+0]
.org 0x4384
    LDXI16 RP3,[RP1+0] ; fs.c:3943      LDXI16 RP3,[RP1+0]
.org 0x4387
    CMP16 RP2,RP3 ; fs.c:3944      CMP16 RP2,RP3
.org 0x4389
    BLO +4 ; fs.c:3945      BLO L_380
.org 0x438B
    BNE +8 ; fs.c:3946      BNE L_381
.org 0x438D
    JR +12 ; fs.c:3947      JR L_382
.org 0x438F
    LDI16 RP0,0x0001 ; fs.c:3949      LDI16 RP0,1
.org 0x4393
    JR +10 ; fs.c:3950      JR L_383
.org 0x4395
    LDI16 RP0,0x0000 ; fs.c:3952      LDI16 RP0,0
.org 0x4399
    JR +4 ; fs.c:3953      JR L_383
.org 0x439B
    LDI16 RP0,0x0001 ; fs.c:3955      LDI16 RP0,1
.org 0x439F
    POP16 RP3 ; fs.c:3957      POP16 RP3
.org 0x43A1
    OR R0,R1 ; fs.c:3958      OR R0,R1
.org 0x43A3
    BNE +3 ; fs.c:3959      BNE +3
.org 0x43A5
    JMP 0x44EC ; fs.c:3960      JMP L_379
.org 0x43A8
    LDI16 RP0,0x0002 ; fs.c:3961      LDI16 RP0,2
.org 0x43AC
    ADD16 RP0,RP3 ; fs.c:3962      ADD16 RP0,RP3
.org 0x43AE
    LDI16 RP1,0x0018 ; fs.c:3963      LDI16 RP1,24
.org 0x43B2
    ADD16 RP1,RP3 ; fs.c:3964      ADD16 RP1,RP3
.org 0x43B4
    CALL 0x4AC8 ; fs.c:3965      CALL __os_copy4
.org 0x43B7
    MOV16 RP0,RP1 ; fs.c:3966      MOV16 RP0,RP1
.org 0x43B9
    LDXI16 RP1,[RP0+0] ; fs.c:3967      LDXI16 RP1,[RP0+0]
.org 0x43BC
    PUSH16 RP1 ; fs.c:3968      PUSH16 RP1
.org 0x43BE
    LDXI16 RP1,[RP0+2] ; fs.c:3969      LDXI16 RP1,[RP0+2]
.org 0x43C1
    PUSH16 RP1 ; fs.c:3970      PUSH16 RP1
.org 0x43C3
    LDI16 RP0,0x0006 ; fs.c:3971      LDI16 RP0,6
.org 0x43C7
    ADD16 RP0,RP3 ; fs.c:3972      ADD16 RP0,RP3
.org 0x43C9
    PUSH16 RP0 ; fs.c:3973      PUSH16 RP0
.org 0x43CB
    CALL 0x4550 ; fs.c:3974      CALL fn_fat_raw_105
.org 0x43CE
    ADJSP +6 ; fs.c:3975      ADJSP +6
.org 0x43D0
    STXI16 [RP3+14],RP0 ; fs.c:3976      STXI16 [RP3+14],RP0
.org 0x43D3
    LDXI16 RP0,[RP3+14] ; fs.c:3977      LDXI16 RP0,[RP3+14]
.org 0x43D6
    OR R0,R1 ; fs.c:3978      OR R0,R1
.org 0x43D8
    BEQ +6 ; fs.c:3979      BEQ L_385
.org 0x43DA
    LDXI16 RP0,[RP3+14] ; fs.c:3981      LDXI16 RP0,[RP3+14]
.org 0x43DD
    JMP 0x4549 ; fs.c:3982      JMP L_369
.org 0x43E0
    LDI16 RP0,0x0006 ; fs.c:3984      LDI16 RP0,6
.org 0x43E4
    ADD16 RP0,RP3 ; fs.c:3985      ADD16 RP0,RP3
.org 0x43E6
    LDI16 RP1,0x0018 ; fs.c:3986      LDI16 RP1,24
.org 0x43EA
    ADD16 RP1,RP3 ; fs.c:3987      ADD16 RP1,RP3
.org 0x43EC
    CALL 0x4AC8 ; fs.c:3988      CALL __os_copy4
.org 0x43EF
    MOV16 RP0,RP1 ; fs.c:3989      MOV16 RP0,RP1
.org 0x43F1
    LDI R4,0x00 ; fs.c:3990      LDI R4,0
.org 0x43F4
    LDXI16 RP1,[RP0+0] ; fs.c:3991      LDXI16 RP1,[RP0+0]
.org 0x43F7
    OR R4,R2 ; fs.c:3992      OR R4,R2
.org 0x43F9
    OR R4,R3 ; fs.c:3993      OR R4,R3
.org 0x43FB
    LDXI16 RP1,[RP0+2] ; fs.c:3994      LDXI16 RP1,[RP0+2]
.org 0x43FE
    OR R4,R2 ; fs.c:3995      OR R4,R2
.org 0x4400
    OR R4,R3 ; fs.c:3996      OR R4,R3
.org 0x4402
    TEST R4,R4 ; fs.c:3997      TEST R4,R4
.org 0x4404
    LDI16 RP0,0x0000 ; fs.c:3998      LDI16 RP0,0
.org 0x4408
    BNE +2 ; fs.c:3999      BNE +2
.org 0x440A
    INC16 RP0 ; fs.c:4000      INC16 RP0
.org 0x440C
    OR R0,R1 ; fs.c:4001      OR R0,R1
.org 0x440E
    BEQ +48 ; fs.c:4002      BEQ L_387
.org 0x4410
    LDI16 RP0,0x000A ; fs.c:4004      LDI16 RP0,10
.org 0x4414
    ADD16 RP0,RP3 ; fs.c:4005      ADD16 RP0,RP3
.org 0x4416
    PUSH16 RP0 ; fs.c:4006      PUSH16 RP0
.org 0x4418
    LDI16 RP1,0x001C ; fs.c:4007      LDI16 RP1,28
.org 0x441C
    ADD16 RP1,RP3 ; fs.c:4008      ADD16 RP1,RP3
.org 0x441E
    CALL 0x4AC8 ; fs.c:4009      CALL __os_copy4
.org 0x4421
    MOV16 RP0,RP1 ; fs.c:4010      MOV16 RP0,RP1
.org 0x4423
    LDI16 RP2,0x0001 ; fs.c:4011      LDI16 RP2,1
.org 0x4427
    LDXI16 RP1,[RP0+0] ; fs.c:4012      LDXI16 RP1,[RP0+0]
.org 0x442A
    ADD16 RP1,RP2 ; fs.c:4013      ADD16 RP1,RP2
.org 0x442C
    STXI16 [RP0+0],RP1 ; fs.c:4014      STXI16 [RP0+0],RP1
.org 0x442F
    LDI16 RP2,0x0000 ; fs.c:4015      LDI16 RP2,0
.org 0x4433
    LDXI16 RP1,[RP0+2] ; fs.c:4016      LDXI16 RP1,[RP0+2]
.org 0x4436
    ADC16 RP1,RP2 ; fs.c:4017      ADC16 RP1,RP2
.org 0x4438
    STXI16 [RP0+2],RP1 ; fs.c:4018      STXI16 [RP0+2],RP1
.org 0x443B
    POP16 RP1 ; fs.c:4019      POP16 RP1
.org 0x443D
    CALL 0x4AC8 ; fs.c:4020      CALL __os_copy4
.org 0x4440
    LDI16 RP0,0x0002 ; fs.c:4022      LDI16 RP0,2
.org 0x4444
    ADD16 RP0,RP3 ; fs.c:4023      ADD16 RP0,RP3
.org 0x4446
    LDI16 RP1,0x0018 ; fs.c:4024      LDI16 RP1,24
.org 0x444A
    ADD16 RP1,RP3 ; fs.c:4025      ADD16 RP1,RP3
.org 0x444C
    CALL 0x4AC8 ; fs.c:4026      CALL __os_copy4
.org 0x444F
    MOV16 RP0,RP1 ; fs.c:4027      MOV16 RP0,RP1
.org 0x4451
    LDXI R4,[RP0+0] ; fs.c:4028      LDXI R4,[RP0+0]
.org 0x4454
    ANDI R4,0x7F ; fs.c:4029      ANDI R4,127
.org 0x4457
    STXI [RP0+0],R4 ; fs.c:4030      STXI [RP0+0],R4
.org 0x445A
    LDI R4,0x00 ; fs.c:4031      LDI R4,0
.org 0x445D
    STXI [RP0+1],R4 ; fs.c:4032      STXI [RP0+1],R4
.org 0x4460
    LDI R4,0x00 ; fs.c:4033      LDI R4,0
.org 0x4463
    STXI [RP0+2],R4 ; fs.c:4034      STXI [RP0+2],R4
.org 0x4466
    LDI R4,0x00 ; fs.c:4035      LDI R4,0
.org 0x4469
    STXI [RP0+3],R4 ; fs.c:4036      STXI [RP0+3],R4
.org 0x446C
    LDI R4,0x00 ; fs.c:4037      LDI R4,0
.org 0x446F
    LDXI16 RP1,[RP0+0] ; fs.c:4038      LDXI16 RP1,[RP0+0]
.org 0x4472
    OR R4,R2 ; fs.c:4039      OR R4,R2
.org 0x4474
    OR R4,R3 ; fs.c:4040      OR R4,R3
.org 0x4476
    LDXI16 RP1,[RP0+2] ; fs.c:4041      LDXI16 RP1,[RP0+2]
.org 0x4479
    OR R4,R2 ; fs.c:4042      OR R4,R2
.org 0x447B
    OR R4,R3 ; fs.c:4043      OR R4,R3
.org 0x447D
    TEST R4,R4 ; fs.c:4044      TEST R4,R4
.org 0x447F
    LDI16 RP0,0x0000 ; fs.c:4045      LDI16 RP0,0
.org 0x4483
    BNE +2 ; fs.c:4046      BNE +2
.org 0x4485
    INC16 RP0 ; fs.c:4047      INC16 RP0
.org 0x4487
    OR R0,R1 ; fs.c:4048      OR R0,R1
.org 0x4489
    BEQ +31 ; fs.c:4049      BEQ L_391
.org 0x448B
    CALL 0x6355 ; fs.c:4051      CALL c_6B65795F706F6C6C
.org 0x448E
    LDI16 RP1,0x0076 ; fs.c:4052      LDI16 RP1,0x0076
.org 0x4492
    CMP16 RP0,RP1 ; fs.c:4053      CMP16 RP0,RP1
.org 0x4494
    LDI16 RP0,0x0001 ; fs.c:4054      LDI16 RP0,1
.org 0x4498
    BEQ +4 ; fs.c:4055      BEQ +4
.org 0x449A
    LDI16 RP0,0x0000 ; fs.c:4056      LDI16 RP0,0
.org 0x449E
    OR R0,R1 ; fs.c:4057      OR R0,R1
.org 0x44A0
    LDI16 RP0,0x0000 ; fs.c:4058      LDI16 RP0,0
.org 0x44A4
    BEQ +2 ; fs.c:4059      BEQ +2
.org 0x44A6
    INC16 RP0 ; fs.c:4060      INC16 RP0
.org 0x44A8
    JR +4 ; fs.c:4061      JR L_392
.org 0x44AA
    LDI16 RP0,0x0000 ; fs.c:4063      LDI16 RP0,0
.org 0x44AE
    OR R0,R1 ; fs.c:4065      OR R0,R1
.org 0x44B0
    BEQ +7 ; fs.c:4066      BEQ L_389
.org 0x44B2
    LDI16 RP0,0x7207 ; fs.c:4068      LDI16 RP0,0x7207
.org 0x44B6
    JMP 0x4549 ; fs.c:4069      JMP L_369
.org 0x44B9
    LDI16 RP0,0x0002 ; fs.c:4073      LDI16 RP0,2
.org 0x44BD
    ADD16 RP0,RP3 ; fs.c:4074      ADD16 RP0,RP3
.org 0x44BF
    PUSH16 RP0 ; fs.c:4075      PUSH16 RP0
.org 0x44C1
    LDI16 RP1,0x0018 ; fs.c:4076      LDI16 RP1,24
.org 0x44C5
    ADD16 RP1,RP3 ; fs.c:4077      ADD16 RP1,RP3
.org 0x44C7
    CALL 0x4AC8 ; fs.c:4078      CALL __os_copy4
.org 0x44CA
    MOV16 RP0,RP1 ; fs.c:4079      MOV16 RP0,RP1
.org 0x44CC
    LDI16 RP2,0x0001 ; fs.c:4080      LDI16 RP2,1
.org 0x44D0
    LDXI16 RP1,[RP0+0] ; fs.c:4081      LDXI16 RP1,[RP0+0]
.org 0x44D3
    ADD16 RP1,RP2 ; fs.c:4082      ADD16 RP1,RP2
.org 0x44D5
    STXI16 [RP0+0],RP1 ; fs.c:4083      STXI16 [RP0+0],RP1
.org 0x44D8
    LDI16 RP2,0x0000 ; fs.c:4084      LDI16 RP2,0
.org 0x44DC
    LDXI16 RP1,[RP0+2] ; fs.c:4085      LDXI16 RP1,[RP0+2]
.org 0x44DF
    ADC16 RP1,RP2 ; fs.c:4086      ADC16 RP1,RP2
.org 0x44E1
    STXI16 [RP0+2],RP1 ; fs.c:4087      STXI16 [RP0+2],RP1
.org 0x44E4
    POP16 RP1 ; fs.c:4088      POP16 RP1
.org 0x44E6
    CALL 0x4AC8 ; fs.c:4089      CALL __os_copy4
.org 0x44E9
    JMP 0x434D ; fs.c:4090      JMP L_377
.org 0x44EC
    LDXI16 RP0,[RP3+0] ; fs.c:4094      LDXI16 RP0,[RP3+0]
.org 0x44EF
    PUSH16 RP0 ; fs.c:4095      PUSH16 RP0
.org 0x44F1
    LDI16 RP0,0x000A ; fs.c:4096      LDI16 RP0,10
.org 0x44F5
    ADD16 RP0,RP3 ; fs.c:4097      ADD16 RP0,RP3
.org 0x44F7
    LDI16 RP1,0x0010 ; fs.c:4098      LDI16 RP1,16
.org 0x44FB
    ADD16 RP1,RP3 ; fs.c:4099      ADD16 RP1,RP3
.org 0x44FD
    CALL 0x4AC8 ; fs.c:4100      CALL __os_copy4
.org 0x4500
    MOV16 RP0,RP1 ; fs.c:4101      MOV16 RP0,RP1
.org 0x4502
    LDI R5,0x00 ; fs.c:4102      LDI R5,0
.org 0x4505
    LDXI R4,[RP0+2] ; fs.c:4103      LDXI R4,[RP0+2]
.org 0x4508
    STXI [RP0+3],R4 ; fs.c:4104      STXI [RP0+3],R4
.org 0x450B
    LDXI R4,[RP0+1] ; fs.c:4105      LDXI R4,[RP0+1]
.org 0x450E
    STXI [RP0+2],R4 ; fs.c:4106      STXI [RP0+2],R4
.org 0x4511
    LDXI R4,[RP0+0] ; fs.c:4107      LDXI R4,[RP0+0]
.org 0x4514
    STXI [RP0+1],R4 ; fs.c:4108      STXI [RP0+1],R4
.org 0x4517
    STXI [RP0+0],R5 ; fs.c:4109      STXI [RP0+0],R5
.org 0x451A
    LDXI R4,[RP0+0] ; fs.c:4110      LDXI R4,[RP0+0]
.org 0x451D
    SHL R4 ; fs.c:4111      SHL R4
.org 0x451F
    STXI [RP0+0],R4 ; fs.c:4112      STXI [RP0+0],R4
.org 0x4522
    LDXI R4,[RP0+1] ; fs.c:4113      LDXI R4,[RP0+1]
.org 0x4525
    RCL R4 ; fs.c:4114      RCL R4
.org 0x4527
    STXI [RP0+1],R4 ; fs.c:4115      STXI [RP0+1],R4
.org 0x452A
    LDXI R4,[RP0+2] ; fs.c:4116      LDXI R4,[RP0+2]
.org 0x452D
    RCL R4 ; fs.c:4117      RCL R4
.org 0x452F
    STXI [RP0+2],R4 ; fs.c:4118      STXI [RP0+2],R4
.org 0x4532
    LDXI R4,[RP0+3] ; fs.c:4119      LDXI R4,[RP0+3]
.org 0x4535
    RCL R4 ; fs.c:4120      RCL R4
.org 0x4537
    STXI [RP0+3],R4 ; fs.c:4121      STXI [RP0+3],R4
.org 0x453A
    POP16 RP1 ; fs.c:4122      POP16 RP1
.org 0x453C
    CALL 0x4AC8 ; fs.c:4123      CALL __os_copy4
.org 0x453F
    LDI16 RP0,0x0000 ; fs.c:4124      LDI16 RP0,0x0000
.org 0x4543
    JR +4 ; fs.c:4125      JR L_369
.org 0x4545
    LDI16 RP0,0x0000 ; fs.c:4127      LDI16 RP0,0
.org 0x4549
    LDI16 RP1,0x0020 ; fs.c:4129      LDI16 RP1,32
.org 0x454D
    ADD16 RP3,RP1 ; fs.c:4130      ADD16 RP3,RP1
.org 0x454F
    RET ; fs.c:4131      RET
.org 0x4550
    LDI16 RP1,0x0026 ; fs.c:4135      LDI16 RP1,38
.org 0x4554
    SUB16 RP3,RP1 ; fs.c:4136      SUB16 RP3,RP1
.org 0x4556
    LDI16 RP1,0xA000 ; fs.c:4137      LDI16 RP1,0xA000
.org 0x455A
    CMP16 RP3,RP1 ; fs.c:4138      CMP16 RP3,RP1
.org 0x455C
    BHS +3 ; fs.c:4139      BHS +3
.org 0x455E
    JMP 0x4AC5 ; fs.c:4140      JMP __frame_fault
.org 0x4561
    LDS16 RP0,[SP+6] ; fs.c:4141      LDS16 RP0,[SP+6]
.org 0x4564
    STXI16 [RP3+0],RP0 ; fs.c:4142      STXI16 [RP3+0],RP0
.org 0x4567
    LDS16 RP0,[SP+4] ; fs.c:4143      LDS16 RP0,[SP+4]
.org 0x456A
    STXI16 [RP3+2],RP0 ; fs.c:4144      STXI16 [RP3+2],RP0
.org 0x456D
    LDS16 RP0,[SP+2] ; fs.c:4145      LDS16 RP0,[SP+2]
.org 0x4570
    STXI16 [RP3+4],RP0 ; fs.c:4146      STXI16 [RP3+4],RP0
.org 0x4573
    MOV16 RP0,RP3 ; fs.c:4154      MOV16 RP0,RP3
.org 0x4575
    LDI16 RP1,0x0016 ; fs.c:4155      LDI16 RP1,22
.org 0x4579
    ADD16 RP1,RP3 ; fs.c:4156      ADD16 RP1,RP3
.org 0x457B
    CALL 0x4AC8 ; fs.c:4157      CALL __os_copy4
.org 0x457E
    MOV16 RP0,RP1 ; fs.c:4158      MOV16 RP0,RP1
.org 0x4580
    LDXI16 RP1,[RP0+0] ; fs.c:4159      LDXI16 RP1,[RP0+0]
.org 0x4583
    PUSH16 RP1 ; fs.c:4160      PUSH16 RP1
.org 0x4585
    LDXI16 RP1,[RP0+2] ; fs.c:4161      LDXI16 RP1,[RP0+2]
.org 0x4588
    PUSH16 RP1 ; fs.c:4162      PUSH16 RP1
.org 0x458A
    CALL 0x3025 ; fs.c:4163      CALL c_6C6567616C
.org 0x458D
    ADJSP +4 ; fs.c:4164      ADJSP +4
.org 0x458F
    OR R0,R1 ; fs.c:4165      OR R0,R1
.org 0x4591
    LDI16 RP0,0x0000 ; fs.c:4166      LDI16 RP0,0
.org 0x4595
    BNE +2 ; fs.c:4167      BNE +2
.org 0x4597
    INC16 RP0 ; fs.c:4168      INC16 RP0
.org 0x4599
    OR R0,R1 ; fs.c:4169      OR R0,R1
.org 0x459B
    BEQ +7 ; fs.c:4170      BEQ L_401
.org 0x459D
    LDI16 RP0,0x7202 ; fs.c:4172      LDI16 RP0,0x7202
.org 0x45A1
    JMP 0x486E ; fs.c:4173      JMP L_393
.org 0x45A4
    LDI16 RP0,0x842B ; fs.c:4176      LDI16 RP0,c_6661745F7374617274
.org 0x45A8
    LDI16 RP1,0x0016 ; fs.c:4177      LDI16 RP1,22
.org 0x45AC
    ADD16 RP1,RP3 ; fs.c:4178      ADD16 RP1,RP3
.org 0x45AE
    CALL 0x4AC8 ; fs.c:4179      CALL __os_copy4
.org 0x45B1
    MOV16 RP0,RP1 ; fs.c:4180      MOV16 RP0,RP1
.org 0x45B3
    PUSH16 RP0 ; fs.c:4181      PUSH16 RP0
.org 0x45B5
    MOV16 RP0,RP3 ; fs.c:4182      MOV16 RP0,RP3
.org 0x45B7
    LDI16 RP1,0x001A ; fs.c:4183      LDI16 RP1,26
.org 0x45BB
    ADD16 RP1,RP3 ; fs.c:4184      ADD16 RP1,RP3
.org 0x45BD
    CALL 0x4AC8 ; fs.c:4185      CALL __os_copy4
.org 0x45C0
    MOV16 RP0,RP1 ; fs.c:4186      MOV16 RP0,RP1
.org 0x45C2
    LDI R2,0x07 ; fs.c:4187      LDI R2,7
.org 0x45C5
    ANDI R2,0x1F ; fs.c:4188      ANDI R2,31
.org 0x45C8
    BEQ +36 ; fs.c:4189      BEQ L_404
.org 0x45CA
    LDXI R4,[RP0+3] ; fs.c:4191      LDXI R4,[RP0+3]
.org 0x45CD
    SHR R4 ; fs.c:4192      SHR R4
.org 0x45CF
    STXI [RP0+3],R4 ; fs.c:4193      STXI [RP0+3],R4
.org 0x45D2
    LDXI R4,[RP0+2] ; fs.c:4194      LDXI R4,[RP0+2]
.org 0x45D5
    RCR R4 ; fs.c:4195      RCR R4
.org 0x45D7
    STXI [RP0+2],R4 ; fs.c:4196      STXI [RP0+2],R4
.org 0x45DA
    LDXI R4,[RP0+1] ; fs.c:4197      LDXI R4,[RP0+1]
.org 0x45DD
    RCR R4 ; fs.c:4198      RCR R4
.org 0x45DF
    STXI [RP0+1],R4 ; fs.c:4199      STXI [RP0+1],R4
.org 0x45E2
    LDXI R4,[RP0+0] ; fs.c:4200      LDXI R4,[RP0+0]
.org 0x45E5
    RCR R4 ; fs.c:4201      RCR R4
.org 0x45E7
    STXI [RP0+0],R4 ; fs.c:4202      STXI [RP0+0],R4
.org 0x45EA
    DEC R2 ; fs.c:4203      DEC R2
.org 0x45EC
    BNE -36 ; fs.c:4204      BNE L_403
.org 0x45EE
    MOV16 RP1,RP0 ; fs.c:4206      MOV16 RP1,RP0
.org 0x45F0
    POP16 RP0 ; fs.c:4207      POP16 RP0
.org 0x45F2
    PUSH16 RP3 ; fs.c:4208      PUSH16 RP3
.org 0x45F4
    LDXI16 RP2,[RP0+0] ; fs.c:4209      LDXI16 RP2,[RP0+0]
.org 0x45F7
    LDXI16 RP3,[RP1+0] ; fs.c:4210      LDXI16 RP3,[RP1+0]
.org 0x45FA
    ADD16 RP2,RP3 ; fs.c:4211      ADD16 RP2,RP3
.org 0x45FC
    STXI16 [RP0+0],RP2 ; fs.c:4212      STXI16 [RP0+0],RP2
.org 0x45FF
    LDXI16 RP2,[RP0+2] ; fs.c:4213      LDXI16 RP2,[RP0+2]
.org 0x4602
    LDXI16 RP3,[RP1+2] ; fs.c:4214      LDXI16 RP3,[RP1+2]
.org 0x4605
    ADC16 RP2,RP3 ; fs.c:4215      ADC16 RP2,RP3
.org 0x4607
    STXI16 [RP0+2],RP2 ; fs.c:4216      STXI16 [RP0+2],RP2
.org 0x460A
    POP16 RP3 ; fs.c:4217      POP16 RP3
.org 0x460C
    LDI16 RP1,0x0006 ; fs.c:4218      LDI16 RP1,6
.org 0x4610
    ADD16 RP1,RP3 ; fs.c:4219      ADD16 RP1,RP3
.org 0x4612
    CALL 0x4AC8 ; fs.c:4220      CALL __os_copy4
.org 0x4615
    MOV16 RP0,RP3 ; fs.c:4221      MOV16 RP0,RP3
.org 0x4617
    LDI16 RP1,0x0016 ; fs.c:4222      LDI16 RP1,22
.org 0x461B
    ADD16 RP1,RP3 ; fs.c:4223      ADD16 RP1,RP3
.org 0x461D
    CALL 0x4AC8 ; fs.c:4224      CALL __os_copy4
.org 0x4620
    MOV16 RP0,RP1 ; fs.c:4225      MOV16 RP0,RP1
.org 0x4622
    LDX16 RP0,[RP0] ; fs.c:4226      LDX16 RP0,[RP0]
.org 0x4624
    ANDI R0,0x7F ; fs.c:4227      ANDI R0,127
.org 0x4627
    LDI R1,0x00 ; fs.c:4228      LDI R1,0
.org 0x462A
    SHL R0 ; fs.c:4229      SHL R0
.org 0x462C
    RCL R1 ; fs.c:4230      RCL R1
.org 0x462E
    SHL R0 ; fs.c:4231      SHL R0
.org 0x4630
    RCL R1 ; fs.c:4232      RCL R1
.org 0x4632
    STXI16 [RP3+18],RP0 ; fs.c:4233      STXI16 [RP3+18],RP0
.org 0x4635
    LD R0,[0x8843] ; fs.c:4235      LD R0,[g_cache_valid_2081]
.org 0x4639
    LDI R1,0x00 ; fs.c:4236      LDI R1,0
.org 0x463C
    OR R0,R1 ; fs.c:4237      OR R0,R1
.org 0x463E
    LDI16 RP0,0x0000 ; fs.c:4238      LDI16 RP0,0
.org 0x4642
    BNE +2 ; fs.c:4239      BNE +2
.org 0x4644
    INC16 RP0 ; fs.c:4240      INC16 RP0
.org 0x4646
    OR R0,R1 ; fs.c:4241      OR R0,R1
.org 0x4648
    BNE +96 ; fs.c:4242      BNE L_407
.org 0x464A
    LDI16 RP0,0x843F ; fs.c:4244      LDI16 RP0,g_cache_at_1053
.org 0x464E
    LDI16 RP1,0x0016 ; fs.c:4245      LDI16 RP1,22
.org 0x4652
    ADD16 RP1,RP3 ; fs.c:4246      ADD16 RP1,RP3
.org 0x4654
    CALL 0x4AC8 ; fs.c:4247      CALL __os_copy4
.org 0x4657
    MOV16 RP0,RP1 ; fs.c:4248      MOV16 RP0,RP1
.org 0x4659
    PUSH16 RP0 ; fs.c:4249      PUSH16 RP0
.org 0x465B
    LDI16 RP0,0x0006 ; fs.c:4250      LDI16 RP0,6
.org 0x465F
    ADD16 RP0,RP3 ; fs.c:4251      ADD16 RP0,RP3
.org 0x4661
    LDI16 RP1,0x001A ; fs.c:4252      LDI16 RP1,26
.org 0x4665
    ADD16 RP1,RP3 ; fs.c:4253      ADD16 RP1,RP3
.org 0x4667
    CALL 0x4AC8 ; fs.c:4254      CALL __os_copy4
.org 0x466A
    MOV16 RP0,RP1 ; fs.c:4255      MOV16 RP0,RP1
.org 0x466C
    MOV16 RP1,RP0 ; fs.c:4256      MOV16 RP1,RP0
.org 0x466E
    POP16 RP0 ; fs.c:4257      POP16 RP0
.org 0x4670
    PUSH16 RP3 ; fs.c:4258      PUSH16 RP3
.org 0x4672
    LDXI16 RP2,[RP0+2] ; fs.c:4259      LDXI16 RP2,[RP0+2]
.org 0x4675
    LDXI16 RP3,[RP1+2] ; fs.c:4260      LDXI16 RP3,[RP1+2]
.org 0x4678
    CMP16 RP2,RP3 ; fs.c:4261      CMP16 RP2,RP3
.org 0x467A
    BLO +16 ; fs.c:4262      BLO L_409
.org 0x467C
    BNE +20 ; fs.c:4263      BNE L_410
.org 0x467E
    LDXI16 RP2,[RP0+0] ; fs.c:4264      LDXI16 RP2,[RP0+0]
.org 0x4681
    LDXI16 RP3,[RP1+0] ; fs.c:4265      LDXI16 RP3,[RP1+0]
.org 0x4684
    CMP16 RP2,RP3 ; fs.c:4266      CMP16 RP2,RP3
.org 0x4686
    BLO +4 ; fs.c:4267      BLO L_409
.org 0x4688
    BNE +8 ; fs.c:4268      BNE L_410
.org 0x468A
    JR +12 ; fs.c:4269      JR L_411
.org 0x468C
    LDI16 RP0,0x0001 ; fs.c:4271      LDI16 RP0,1
.org 0x4690
    JR +10 ; fs.c:4272      JR L_412
.org 0x4692
    LDI16 RP0,0x0001 ; fs.c:4274      LDI16 RP0,1
.org 0x4696
    JR +4 ; fs.c:4275      JR L_412
.org 0x4698
    LDI16 RP0,0x0000 ; fs.c:4277      LDI16 RP0,0
.org 0x469C
    POP16 RP3 ; fs.c:4279      POP16 RP3
.org 0x469E
    OR R0,R1 ; fs.c:4280      OR R0,R1
.org 0x46A0
    LDI16 RP0,0x0000 ; fs.c:4281      LDI16 RP0,0
.org 0x46A4
    BEQ +2 ; fs.c:4282      BEQ +2
.org 0x46A6
    INC16 RP0 ; fs.c:4283      INC16 RP0
.org 0x46A8
    JR +4 ; fs.c:4284      JR L_408
.org 0x46AA
    LDI16 RP0,0x0001 ; fs.c:4286      LDI16 RP0,1
.org 0x46AE
    OR R0,R1 ; fs.c:4288      OR R0,R1
.org 0x46B0
    BNE +3 ; fs.c:4289      BNE +3
.org 0x46B2
    JMP 0x477E ; fs.c:4290      JMP L_405
.org 0x46B5
    LDI16 RP0,0x0000 ; fs.c:4292      LDI16 RP0,0x0000
.org 0x46B9
    LDI R1,0x00 ; fs.c:4293      LDI R1,0
.org 0x46BC
    ST [0x8843],R0 ; fs.c:4294      ST [g_cache_valid_2081+0],R0
.org 0x46C0
    LDI16 RP0,0x0006 ; fs.c:4295      LDI16 RP0,6
.org 0x46C4
    ADD16 RP0,RP3 ; fs.c:4296      ADD16 RP0,RP3
.org 0x46C6
    LDI16 RP1,0x001E ; fs.c:4297      LDI16 RP1,30
.org 0x46CA
    ADD16 RP1,RP3 ; fs.c:4298      ADD16 RP1,RP3
.org 0x46CC
    CALL 0x4AC8 ; fs.c:4299      CALL __os_copy4
.org 0x46CF
    MOV16 RP0,RP1 ; fs.c:4300      MOV16 RP0,RP1
.org 0x46D1
    LDXI16 RP1,[RP0+0] ; fs.c:4301      LDXI16 RP1,[RP0+0]
.org 0x46D4
    PUSH16 RP1 ; fs.c:4302      PUSH16 RP1
.org 0x46D6
    LDXI16 RP1,[RP0+2] ; fs.c:4303      LDXI16 RP1,[RP0+2]
.org 0x46D9
    PUSH16 RP1 ; fs.c:4304      PUSH16 RP1
.org 0x46DB
    LDI16 RP0,0x8443 ; fs.c:4305      LDI16 RP0,g_fat_a_1057
.org 0x46DF
    PUSH16 RP0 ; fs.c:4306      PUSH16 RP0
.org 0x46E1
    CALL 0x3114 ; fs.c:4307      CALL c_726561645F736563746F72
.org 0x46E4
    ADJSP +6 ; fs.c:4308      ADJSP +6
.org 0x46E6
    STXI16 [RP3+20],RP0 ; fs.c:4309      STXI16 [RP3+20],RP0
.org 0x46E9
    LDXI16 RP0,[RP3+20] ; fs.c:4310      LDXI16 RP0,[RP3+20]
.org 0x46EC
    OR R0,R1 ; fs.c:4311      OR R0,R1
.org 0x46EE
    BEQ +6 ; fs.c:4312      BEQ L_414
.org 0x46F0
    LDXI16 RP0,[RP3+20] ; fs.c:4314      LDXI16 RP0,[RP3+20]
.org 0x46F3
    JMP 0x486E ; fs.c:4315      JMP L_393
.org 0x46F6
    LDI16 RP0,0x0006 ; fs.c:4318      LDI16 RP0,6
.org 0x46FA
    ADD16 RP0,RP3 ; fs.c:4319      ADD16 RP0,RP3
.org 0x46FC
    LDI16 RP1,0x001E ; fs.c:4320      LDI16 RP1,30
.org 0x4700
    ADD16 RP1,RP3 ; fs.c:4321      ADD16 RP1,RP3
.org 0x4702
    CALL 0x4AC8 ; fs.c:4322      CALL __os_copy4
.org 0x4705
    MOV16 RP0,RP1 ; fs.c:4323      MOV16 RP0,RP1
.org 0x4707
    PUSH16 RP0 ; fs.c:4324      PUSH16 RP0
.org 0x4709
    LDI16 RP0,0x842F ; fs.c:4325      LDI16 RP0,c_6661745F73697A65
.org 0x470D
    LDI16 RP1,0x0022 ; fs.c:4326      LDI16 RP1,34
.org 0x4711
    ADD16 RP1,RP3 ; fs.c:4327      ADD16 RP1,RP3
.org 0x4713
    CALL 0x4AC8 ; fs.c:4328      CALL __os_copy4
.org 0x4716
    MOV16 RP0,RP1 ; fs.c:4329      MOV16 RP0,RP1
.org 0x4718
    MOV16 RP1,RP0 ; fs.c:4330      MOV16 RP1,RP0
.org 0x471A
    POP16 RP0 ; fs.c:4331      POP16 RP0
.org 0x471C
    PUSH16 RP3 ; fs.c:4332      PUSH16 RP3
.org 0x471E
    LDXI16 RP2,[RP0+0] ; fs.c:4333      LDXI16 RP2,[RP0+0]
.org 0x4721
    LDXI16 RP3,[RP1+0] ; fs.c:4334      LDXI16 RP3,[RP1+0]
.org 0x4724
    ADD16 RP2,RP3 ; fs.c:4335      ADD16 RP2,RP3
.org 0x4726
    STXI16 [RP0+0],RP2 ; fs.c:4336      STXI16 [RP0+0],RP2
.org 0x4729
    LDXI16 RP2,[RP0+2] ; fs.c:4337      LDXI16 RP2,[RP0+2]
.org 0x472C
    LDXI16 RP3,[RP1+2] ; fs.c:4338      LDXI16 RP3,[RP1+2]
.org 0x472F
    ADC16 RP2,RP3 ; fs.c:4339      ADC16 RP2,RP3
.org 0x4731
    STXI16 [RP0+2],RP2 ; fs.c:4340      STXI16 [RP0+2],RP2
.org 0x4734
    POP16 RP3 ; fs.c:4341      POP16 RP3
.org 0x4736
    LDXI16 RP1,[RP0+0] ; fs.c:4342      LDXI16 RP1,[RP0+0]
.org 0x4739
    PUSH16 RP1 ; fs.c:4343      PUSH16 RP1
.org 0x473B
    LDXI16 RP1,[RP0+2] ; fs.c:4344      LDXI16 RP1,[RP0+2]
.org 0x473E
    PUSH16 RP1 ; fs.c:4345      PUSH16 RP1
.org 0x4740
    LDI16 RP0,0x8643 ; fs.c:4346      LDI16 RP0,g_fat_b_1569
.org 0x4744
    PUSH16 RP0 ; fs.c:4347      PUSH16 RP0
.org 0x4746
    CALL 0x3114 ; fs.c:4348      CALL c_726561645F736563746F72
.org 0x4749
    ADJSP +6 ; fs.c:4349      ADJSP +6
.org 0x474B
    STXI16 [RP3+20],RP0 ; fs.c:4350      STXI16 [RP3+20],RP0
.org 0x474E
    LDXI16 RP0,[RP3+20] ; fs.c:4351      LDXI16 RP0,[RP3+20]
.org 0x4751
    OR R0,R1 ; fs.c:4352      OR R0,R1
.org 0x4753
    BEQ +6 ; fs.c:4353      BEQ L_416
.org 0x4755
    LDXI16 RP0,[RP3+20] ; fs.c:4355      LDXI16 RP0,[RP3+20]
.org 0x4758
    JMP 0x486E ; fs.c:4356      JMP L_393
.org 0x475B
    LDI16 RP0,0x0006 ; fs.c:4359      LDI16 RP0,6
.org 0x475F
    ADD16 RP0,RP3 ; fs.c:4360      ADD16 RP0,RP3
.org 0x4761
    LDI16 RP1,0x001E ; fs.c:4361      LDI16 RP1,30
.org 0x4765
    ADD16 RP1,RP3 ; fs.c:4362      ADD16 RP1,RP3
.org 0x4767
    CALL 0x4AC8 ; fs.c:4363      CALL __os_copy4
.org 0x476A
    MOV16 RP0,RP1 ; fs.c:4364      MOV16 RP0,RP1
.org 0x476C
    LDI16 RP1,0x843F ; fs.c:4365      LDI16 RP1,g_cache_at_1053+0
.org 0x4770
    CALL 0x4AC8 ; fs.c:4366      CALL __os_copy4
.org 0x4773
    LDI16 RP0,0x0001 ; fs.c:4367      LDI16 RP0,0x0001
.org 0x4777
    LDI R1,0x00 ; fs.c:4368      LDI R1,0
.org 0x477A
    ST [0x8843],R0 ; fs.c:4369      ST [g_cache_valid_2081+0],R0
.org 0x477E
    LDI16 RP0,0x0016 ; fs.c:4373      LDI16 RP0,22
.org 0x4782
    ADD16 RP0,RP3 ; fs.c:4374      ADD16 RP0,RP3
.org 0x4784
    PUSH16 RP0 ; fs.c:4375      PUSH16 RP0
.org 0x4786
    LDI16 RP0,0x8443 ; fs.c:4376      LDI16 RP0,g_fat_a_1057
.org 0x478A
    LDXI16 RP1,[RP3+18] ; fs.c:4377      LDXI16 RP1,[RP3+18]
.org 0x478D
    ADD16 RP0,RP1 ; fs.c:4378      ADD16 RP0,RP1
.org 0x478F
    PUSH16 RP0 ; fs.c:4379      PUSH16 RP0
.org 0x4791
    CALL 0x2C0E ; fs.c:4380      CALL c_6765743332
.org 0x4794
    ADJSP +4 ; fs.c:4381      ADJSP +4
.org 0x4796
    LDI16 RP0,0x0016 ; fs.c:4382      LDI16 RP0,22
.org 0x479A
    ADD16 RP0,RP3 ; fs.c:4383      ADD16 RP0,RP3
.org 0x479C
    LDXI R4,[RP0+3] ; fs.c:4384      LDXI R4,[RP0+3]
.org 0x479F
    ANDI R4,0x0F ; fs.c:4385      ANDI R4,15
.org 0x47A2
    STXI [RP0+3],R4 ; fs.c:4386      STXI [RP0+3],R4
.org 0x47A5
    LDI16 RP1,0x000A ; fs.c:4387      LDI16 RP1,10
.org 0x47A9
    ADD16 RP1,RP3 ; fs.c:4388      ADD16 RP1,RP3
.org 0x47AB
    CALL 0x4AC8 ; fs.c:4389      CALL __os_copy4
.org 0x47AE
    LDI16 RP0,0x0016 ; fs.c:4390      LDI16 RP0,22
.org 0x47B2
    ADD16 RP0,RP3 ; fs.c:4391      ADD16 RP0,RP3
.org 0x47B4
    PUSH16 RP0 ; fs.c:4392      PUSH16 RP0
.org 0x47B6
    LDI16 RP0,0x8643 ; fs.c:4393      LDI16 RP0,g_fat_b_1569
.org 0x47BA
    LDXI16 RP1,[RP3+18] ; fs.c:4394      LDXI16 RP1,[RP3+18]
.org 0x47BD
    ADD16 RP0,RP1 ; fs.c:4395      ADD16 RP0,RP1
.org 0x47BF
    PUSH16 RP0 ; fs.c:4396      PUSH16 RP0
.org 0x47C1
    CALL 0x2C0E ; fs.c:4397      CALL c_6765743332
.org 0x47C4
    ADJSP +4 ; fs.c:4398      ADJSP +4
.org 0x47C6
    LDI16 RP0,0x0016 ; fs.c:4399      LDI16 RP0,22
.org 0x47CA
    ADD16 RP0,RP3 ; fs.c:4400      ADD16 RP0,RP3
.org 0x47CC
    LDXI R4,[RP0+3] ; fs.c:4401      LDXI R4,[RP0+3]
.org 0x47CF
    ANDI R4,0x0F ; fs.c:4402      ANDI R4,15
.org 0x47D2
    STXI [RP0+3],R4 ; fs.c:4403      STXI [RP0+3],R4
.org 0x47D5
    LDI16 RP1,0x000E ; fs.c:4404      LDI16 RP1,14
.org 0x47D9
    ADD16 RP1,RP3 ; fs.c:4405      ADD16 RP1,RP3
.org 0x47DB
    CALL 0x4AC8 ; fs.c:4406      CALL __os_copy4
.org 0x47DE
    LDI16 RP0,0x000A ; fs.c:4408      LDI16 RP0,10
.org 0x47E2
    ADD16 RP0,RP3 ; fs.c:4409      ADD16 RP0,RP3
.org 0x47E4
    LDI16 RP1,0x0016 ; fs.c:4410      LDI16 RP1,22
.org 0x47E8
    ADD16 RP1,RP3 ; fs.c:4411      ADD16 RP1,RP3
.org 0x47EA
    CALL 0x4AC8 ; fs.c:4412      CALL __os_copy4
.org 0x47ED
    MOV16 RP0,RP1 ; fs.c:4413      MOV16 RP0,RP1
.org 0x47EF
    PUSH16 RP0 ; fs.c:4414      PUSH16 RP0
.org 0x47F1
    LDI16 RP0,0x000E ; fs.c:4415      LDI16 RP0,14
.org 0x47F5
    ADD16 RP0,RP3 ; fs.c:4416      ADD16 RP0,RP3
.org 0x47F7
    LDI16 RP1,0x001A ; fs.c:4417      LDI16 RP1,26
.org 0x47FB
    ADD16 RP1,RP3 ; fs.c:4418      ADD16 RP1,RP3
.org 0x47FD
    CALL 0x4AC8 ; fs.c:4419      CALL __os_copy4
.org 0x4800
    MOV16 RP0,RP1 ; fs.c:4420      MOV16 RP0,RP1
.org 0x4802
    MOV16 RP1,RP0 ; fs.c:4421      MOV16 RP1,RP0
.org 0x4804
    POP16 RP0 ; fs.c:4422      POP16 RP0
.org 0x4806
    PUSH16 RP3 ; fs.c:4423      PUSH16 RP3
.org 0x4808
    LDXI16 RP2,[RP0+2] ; fs.c:4424      LDXI16 RP2,[RP0+2]
.org 0x480B
    LDXI16 RP3,[RP1+2] ; fs.c:4425      LDXI16 RP3,[RP1+2]
.org 0x480E
    CMP16 RP2,RP3 ; fs.c:4426      CMP16 RP2,RP3
.org 0x4810
    BLO +16 ; fs.c:4427      BLO L_420
.org 0x4812
    BNE +20 ; fs.c:4428      BNE L_421
.org 0x4814
    LDXI16 RP2,[RP0+0] ; fs.c:4429      LDXI16 RP2,[RP0+0]
.org 0x4817
    LDXI16 RP3,[RP1+0] ; fs.c:4430      LDXI16 RP3,[RP1+0]
.org 0x481A
    CMP16 RP2,RP3 ; fs.c:4431      CMP16 RP2,RP3
.org 0x481C
    BLO +4 ; fs.c:4432      BLO L_420
.org 0x481E
    BNE +8 ; fs.c:4433      BNE L_421
.org 0x4820
    JR +12 ; fs.c:4434      JR L_422
.org 0x4822
    LDI16 RP0,0x0001 ; fs.c:4436      LDI16 RP0,1
.org 0x4826
    JR +10 ; fs.c:4437      JR L_423
.org 0x4828
    LDI16 RP0,0x0001 ; fs.c:4439      LDI16 RP0,1
.org 0x482C
    JR +4 ; fs.c:4440      JR L_423
.org 0x482E
    LDI16 RP0,0x0000 ; fs.c:4442      LDI16 RP0,0
.org 0x4832
    POP16 RP3 ; fs.c:4444      POP16 RP3
.org 0x4834
    OR R0,R1 ; fs.c:4445      OR R0,R1
.org 0x4836
    BEQ +17 ; fs.c:4446      BEQ L_418
.org 0x4838
    LDI16 RP0,0x0001 ; fs.c:4448      LDI16 RP0,0x0001
.org 0x483C
    LDI R1,0x00 ; fs.c:4449      LDI R1,0
.org 0x483F
    ST [0x8422],R0 ; fs.c:4450      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x4843
    LDI16 RP0,0x7202 ; fs.c:4451      LDI16 RP0,0x7202
.org 0x4847
    JR +37 ; fs.c:4452      JR L_393
.org 0x4849
    LDXI16 RP0,[RP3+4] ; fs.c:4456      LDXI16 RP0,[RP3+4]
.org 0x484C
    PUSH16 RP0 ; fs.c:4457      PUSH16 RP0
.org 0x484E
    LDI16 RP0,0x000A ; fs.c:4458      LDI16 RP0,10
.org 0x4852
    ADD16 RP0,RP3 ; fs.c:4459      ADD16 RP0,RP3
.org 0x4854
    LDI16 RP1,0x0016 ; fs.c:4460      LDI16 RP1,22
.org 0x4858
    ADD16 RP1,RP3 ; fs.c:4461      ADD16 RP1,RP3
.org 0x485A
    CALL 0x4AC8 ; fs.c:4462      CALL __os_copy4
.org 0x485D
    MOV16 RP0,RP1 ; fs.c:4463      MOV16 RP0,RP1
.org 0x485F
    POP16 RP1 ; fs.c:4464      POP16 RP1
.org 0x4861
    CALL 0x4AC8 ; fs.c:4465      CALL __os_copy4
.org 0x4864
    LDI16 RP0,0x0000 ; fs.c:4466      LDI16 RP0,0x0000
.org 0x4868
    JR +4 ; fs.c:4467      JR L_393
.org 0x486A
    LDI16 RP0,0x0000 ; fs.c:4469      LDI16 RP0,0
.org 0x486E
    LDI16 RP1,0x0026 ; fs.c:4471      LDI16 RP1,38
.org 0x4872
    ADD16 RP3,RP1 ; fs.c:4472      ADD16 RP3,RP1
.org 0x4874
    RET ; fs.c:4473      RET
.org 0x4875
    LDI16 RP1,0x0020 ; fs.c:4477      LDI16 RP1,32
.org 0x4879
    SUB16 RP3,RP1 ; fs.c:4478      SUB16 RP3,RP1
.org 0x487B
    LDI16 RP1,0xA000 ; fs.c:4479      LDI16 RP1,0xA000
.org 0x487F
    CMP16 RP3,RP1 ; fs.c:4480      CMP16 RP3,RP1
.org 0x4881
    BHS +3 ; fs.c:4481      BHS +3
.org 0x4883
    JMP 0x4AC5 ; fs.c:4482      JMP __frame_fault
.org 0x4886
    LDS16 RP0,[SP+6] ; fs.c:4483      LDS16 RP0,[SP+6]
.org 0x4889
    STXI16 [RP3+0],RP0 ; fs.c:4484      STXI16 [RP3+0],RP0
.org 0x488C
    LDS16 RP0,[SP+4] ; fs.c:4485      LDS16 RP0,[SP+4]
.org 0x488F
    STXI16 [RP3+2],RP0 ; fs.c:4486      STXI16 [RP3+2],RP0
.org 0x4892
    LDS16 RP0,[SP+2] ; fs.c:4487      LDS16 RP0,[SP+2]
.org 0x4895
    STXI [RP3+4],R0 ; fs.c:4488      STXI [RP3+4],R0
.org 0x4898
    MOV16 RP0,RP3 ; fs.c:4492      MOV16 RP0,RP3
.org 0x489A
    LDI16 RP1,0x0008 ; fs.c:4493      LDI16 RP1,8
.org 0x489E
    ADD16 RP1,RP3 ; fs.c:4494      ADD16 RP1,RP3
.org 0x48A0
    CALL 0x4AC8 ; fs.c:4495      CALL __os_copy4
.org 0x48A3
    MOV16 RP0,RP1 ; fs.c:4496      MOV16 RP0,RP1
.org 0x48A5
    LDXI16 RP1,[RP0+0] ; fs.c:4497      LDXI16 RP1,[RP0+0]
.org 0x48A8
    PUSH16 RP1 ; fs.c:4498      PUSH16 RP1
.org 0x48AA
    LDXI16 RP1,[RP0+2] ; fs.c:4499      LDXI16 RP1,[RP0+2]
.org 0x48AD
    PUSH16 RP1 ; fs.c:4500      PUSH16 RP1
.org 0x48AF
    LDI16 RP0,0x8022 ; fs.c:4501      LDI16 RP0,c_736563746F72
.org 0x48B3
    PUSH16 RP0 ; fs.c:4502      PUSH16 RP0
.org 0x48B5
    CALL 0x3114 ; fs.c:4503      CALL c_726561645F736563746F72
.org 0x48B8
    ADJSP +6 ; fs.c:4504      ADJSP +6
.org 0x48BA
    STXI16 [RP3+5],RP0 ; fs.c:4505      STXI16 [RP3+5],RP0
.org 0x48BD
    LDXI16 RP0,[RP3+5] ; fs.c:4506      LDXI16 RP0,[RP3+5]
.org 0x48C0
    OR R0,R1 ; fs.c:4507      OR R0,R1
.org 0x48C2
    BEQ +6 ; fs.c:4508      BEQ L_429
.org 0x48C4
    LDXI16 RP0,[RP3+5] ; fs.c:4510      LDXI16 RP0,[RP3+5]
.org 0x48C7
    JMP 0x4ABE ; fs.c:4511      JMP L_425
.org 0x48CA
    LDI16 RP0,0x0008 ; fs.c:4514      LDI16 RP0,8
.org 0x48CE
    ADD16 RP0,RP3 ; fs.c:4515      ADD16 RP0,RP3
.org 0x48D0
    PUSH16 RP0 ; fs.c:4516      PUSH16 RP0
.org 0x48D2
    LDI16 RP0,0x8022 ; fs.c:4517      LDI16 RP0,c_736563746F72
.org 0x48D6
    PUSH16 RP0 ; fs.c:4518      PUSH16 RP0
.org 0x48D8
    CALL 0x2C0E ; fs.c:4519      CALL c_6765743332
.org 0x48DB
    ADJSP +4 ; fs.c:4520      ADJSP +4
.org 0x48DD
    LDI16 RP0,0x0008 ; fs.c:4521      LDI16 RP0,8
.org 0x48E1
    ADD16 RP0,RP3 ; fs.c:4522      ADD16 RP0,RP3
.org 0x48E3
    PUSH16 RP0 ; fs.c:4523      PUSH16 RP0
.org 0x48E5
    LDI16 RP0,0x000C ; fs.c:4524      LDI16 RP0,12
.org 0x48E9
    ADD16 RP0,RP3 ; fs.c:4525      ADD16 RP0,RP3
.org 0x48EB
    LDI16 RP1,0x5252 ; fs.c:4526      LDI16 RP1,0x5252
.org 0x48EF
    STXI16 [RP0+0],RP1 ; fs.c:4527      STXI16 [RP0+0],RP1
.org 0x48F2
    LDI16 RP1,0x4161 ; fs.c:4528      LDI16 RP1,0x4161
.org 0x48F6
    STXI16 [RP0+2],RP1 ; fs.c:4529      STXI16 [RP0+2],RP1
.org 0x48F9
    MOV16 RP1,RP0 ; fs.c:4530      MOV16 RP1,RP0
.org 0x48FB
    POP16 RP0 ; fs.c:4531      POP16 RP0
.org 0x48FD
    PUSH16 RP3 ; fs.c:4532      PUSH16 RP3
.org 0x48FF
    LDXI16 RP2,[RP0+2] ; fs.c:4533      LDXI16 RP2,[RP0+2]
.org 0x4902
    LDXI16 RP3,[RP1+2] ; fs.c:4534      LDXI16 RP3,[RP1+2]
.org 0x4905
    CMP16 RP2,RP3 ; fs.c:4535      CMP16 RP2,RP3
.org 0x4907
    BLO +16 ; fs.c:4536      BLO L_437
.org 0x4909
    BNE +20 ; fs.c:4537      BNE L_438
.org 0x490B
    LDXI16 RP2,[RP0+0] ; fs.c:4538      LDXI16 RP2,[RP0+0]
.org 0x490E
    LDXI16 RP3,[RP1+0] ; fs.c:4539      LDXI16 RP3,[RP1+0]
.org 0x4911
    CMP16 RP2,RP3 ; fs.c:4540      CMP16 RP2,RP3
.org 0x4913
    BLO +4 ; fs.c:4541      BLO L_437
.org 0x4915
    BNE +8 ; fs.c:4542      BNE L_438
.org 0x4917
    JR +12 ; fs.c:4543      JR L_439
.org 0x4919
    LDI16 RP0,0x0001 ; fs.c:4545      LDI16 RP0,1
.org 0x491D
    JR +10 ; fs.c:4546      JR L_440
.org 0x491F
    LDI16 RP0,0x0001 ; fs.c:4548      LDI16 RP0,1
.org 0x4923
    JR +4 ; fs.c:4549      JR L_440
.org 0x4925
    LDI16 RP0,0x0000 ; fs.c:4551      LDI16 RP0,0
.org 0x4929
    POP16 RP3 ; fs.c:4553      POP16 RP3
.org 0x492B
    OR R0,R1 ; fs.c:4554      OR R0,R1
.org 0x492D
    BNE +115 ; fs.c:4555      BNE L_435
.org 0x492F
    LDI16 RP0,0x0010 ; fs.c:4557      LDI16 RP0,16
.org 0x4933
    ADD16 RP0,RP3 ; fs.c:4558      ADD16 RP0,RP3
.org 0x4935
    PUSH16 RP0 ; fs.c:4559      PUSH16 RP0
.org 0x4937
    LDI16 RP0,0x8022 ; fs.c:4560      LDI16 RP0,c_736563746F72
.org 0x493B
    LDI16 RP1,0x01E4 ; fs.c:4561      LDI16 RP1,0x01E4
.org 0x493F
    ADD16 RP0,RP1 ; fs.c:4562      ADD16 RP0,RP1
.org 0x4941
    PUSH16 RP0 ; fs.c:4563      PUSH16 RP0
.org 0x4943
    CALL 0x2C0E ; fs.c:4564      CALL c_6765743332
.org 0x4946
    ADJSP +4 ; fs.c:4565      ADJSP +4
.org 0x4948
    LDI16 RP0,0x0010 ; fs.c:4566      LDI16 RP0,16
.org 0x494C
    ADD16 RP0,RP3 ; fs.c:4567      ADD16 RP0,RP3
.org 0x494E
    PUSH16 RP0 ; fs.c:4568      PUSH16 RP0
.org 0x4950
    LDI16 RP0,0x0014 ; fs.c:4569      LDI16 RP0,20
.org 0x4954
    ADD16 RP0,RP3 ; fs.c:4570      ADD16 RP0,RP3
.org 0x4956
    LDI16 RP1,0x7272 ; fs.c:4571      LDI16 RP1,0x7272
.org 0x495A
    STXI16 [RP0+0],RP1 ; fs.c:4572      STXI16 [RP0+0],RP1
.org 0x495D
    LDI16 RP1,0x6141 ; fs.c:4573      LDI16 RP1,0x6141
.org 0x4961
    STXI16 [RP0+2],RP1 ; fs.c:4574      STXI16 [RP0+2],RP1
.org 0x4964
    MOV16 RP1,RP0 ; fs.c:4575      MOV16 RP1,RP0
.org 0x4966
    POP16 RP0 ; fs.c:4576      POP16 RP0
.org 0x4968
    PUSH16 RP3 ; fs.c:4577      PUSH16 RP3
.org 0x496A
    LDXI16 RP2,[RP0+2] ; fs.c:4578      LDXI16 RP2,[RP0+2]
.org 0x496D
    LDXI16 RP3,[RP1+2] ; fs.c:4579      LDXI16 RP3,[RP1+2]
.org 0x4970
    CMP16 RP2,RP3 ; fs.c:4580      CMP16 RP2,RP3
.org 0x4972
    BLO +16 ; fs.c:4581      BLO L_441
.org 0x4974
    BNE +20 ; fs.c:4582      BNE L_442
.org 0x4976
    LDXI16 RP2,[RP0+0] ; fs.c:4583      LDXI16 RP2,[RP0+0]
.org 0x4979
    LDXI16 RP3,[RP1+0] ; fs.c:4584      LDXI16 RP3,[RP1+0]
.org 0x497C
    CMP16 RP2,RP3 ; fs.c:4585      CMP16 RP2,RP3
.org 0x497E
    BLO +4 ; fs.c:4586      BLO L_441
.org 0x4980
    BNE +8 ; fs.c:4587      BNE L_442
.org 0x4982
    JR +12 ; fs.c:4588      JR L_443
.org 0x4984
    LDI16 RP0,0x0001 ; fs.c:4590      LDI16 RP0,1
.org 0x4988
    JR +10 ; fs.c:4591      JR L_444
.org 0x498A
    LDI16 RP0,0x0001 ; fs.c:4593      LDI16 RP0,1
.org 0x498E
    JR +4 ; fs.c:4594      JR L_444
.org 0x4990
    LDI16 RP0,0x0000 ; fs.c:4596      LDI16 RP0,0
.org 0x4994
    POP16 RP3 ; fs.c:4598      POP16 RP3
.org 0x4996
    OR R0,R1 ; fs.c:4599      OR R0,R1
.org 0x4998
    LDI16 RP0,0x0000 ; fs.c:4600      LDI16 RP0,0
.org 0x499C
    BEQ +2 ; fs.c:4601      BEQ +2
.org 0x499E
    INC16 RP0 ; fs.c:4602      INC16 RP0
.org 0x49A0
    JR +4 ; fs.c:4603      JR L_436
.org 0x49A2
    LDI16 RP0,0x0001 ; fs.c:4605      LDI16 RP0,1
.org 0x49A6
    OR R0,R1 ; fs.c:4607      OR R0,R1
.org 0x49A8
    BNE +115 ; fs.c:4608      BNE L_433
.org 0x49AA
    LDI16 RP0,0x0018 ; fs.c:4610      LDI16 RP0,24
.org 0x49AE
    ADD16 RP0,RP3 ; fs.c:4611      ADD16 RP0,RP3
.org 0x49B0
    PUSH16 RP0 ; fs.c:4612      PUSH16 RP0
.org 0x49B2
    LDI16 RP0,0x8022 ; fs.c:4613      LDI16 RP0,c_736563746F72
.org 0x49B6
    LDI16 RP1,0x01FC ; fs.c:4614      LDI16 RP1,0x01FC
.org 0x49BA
    ADD16 RP0,RP1 ; fs.c:4615      ADD16 RP0,RP1
.org 0x49BC
    PUSH16 RP0 ; fs.c:4616      PUSH16 RP0
.org 0x49BE
    CALL 0x2C0E ; fs.c:4617      CALL c_6765743332
.org 0x49C1
    ADJSP +4 ; fs.c:4618      ADJSP +4
.org 0x49C3
    LDI16 RP0,0x0018 ; fs.c:4619      LDI16 RP0,24
.org 0x49C7
    ADD16 RP0,RP3 ; fs.c:4620      ADD16 RP0,RP3
.org 0x49C9
    PUSH16 RP0 ; fs.c:4621      PUSH16 RP0
.org 0x49CB
    LDI16 RP0,0x001C ; fs.c:4622      LDI16 RP0,28
.org 0x49CF
    ADD16 RP0,RP3 ; fs.c:4623      ADD16 RP0,RP3
.org 0x49D1
    LDI16 RP1,0x0000 ; fs.c:4624      LDI16 RP1,0x0000
.org 0x49D5
    STXI16 [RP0+0],RP1 ; fs.c:4625      STXI16 [RP0+0],RP1
.org 0x49D8
    LDI16 RP1,0xAA55 ; fs.c:4626      LDI16 RP1,0xAA55
.org 0x49DC
    STXI16 [RP0+2],RP1 ; fs.c:4627      STXI16 [RP0+2],RP1
.org 0x49DF
    MOV16 RP1,RP0 ; fs.c:4628      MOV16 RP1,RP0
.org 0x49E1
    POP16 RP0 ; fs.c:4629      POP16 RP0
.org 0x49E3
    PUSH16 RP3 ; fs.c:4630      PUSH16 RP3
.org 0x49E5
    LDXI16 RP2,[RP0+2] ; fs.c:4631      LDXI16 RP2,[RP0+2]
.org 0x49E8
    LDXI16 RP3,[RP1+2] ; fs.c:4632      LDXI16 RP3,[RP1+2]
.org 0x49EB
    CMP16 RP2,RP3 ; fs.c:4633      CMP16 RP2,RP3
.org 0x49ED
    BLO +16 ; fs.c:4634      BLO L_445
.org 0x49EF
    BNE +20 ; fs.c:4635      BNE L_446
.org 0x49F1
    LDXI16 RP2,[RP0+0] ; fs.c:4636      LDXI16 RP2,[RP0+0]
.org 0x49F4
    LDXI16 RP3,[RP1+0] ; fs.c:4637      LDXI16 RP3,[RP1+0]
.org 0x49F7
    CMP16 RP2,RP3 ; fs.c:4638      CMP16 RP2,RP3
.org 0x49F9
    BLO +4 ; fs.c:4639      BLO L_445
.org 0x49FB
    BNE +8 ; fs.c:4640      BNE L_446
.org 0x49FD
    JR +12 ; fs.c:4641      JR L_447
.org 0x49FF
    LDI16 RP0,0x0001 ; fs.c:4643      LDI16 RP0,1
.org 0x4A03
    JR +10 ; fs.c:4644      JR L_448
.org 0x4A05
    LDI16 RP0,0x0001 ; fs.c:4646      LDI16 RP0,1
.org 0x4A09
    JR +4 ; fs.c:4647      JR L_448
.org 0x4A0B
    LDI16 RP0,0x0000 ; fs.c:4649      LDI16 RP0,0
.org 0x4A0F
    POP16 RP3 ; fs.c:4651      POP16 RP3
.org 0x4A11
    OR R0,R1 ; fs.c:4652      OR R0,R1
.org 0x4A13
    LDI16 RP0,0x0000 ; fs.c:4653      LDI16 RP0,0
.org 0x4A17
    BEQ +2 ; fs.c:4654      BEQ +2
.org 0x4A19
    INC16 RP0 ; fs.c:4655      INC16 RP0
.org 0x4A1B
    JR +4 ; fs.c:4656      JR L_434
.org 0x4A1D
    LDI16 RP0,0x0001 ; fs.c:4658      LDI16 RP0,1
.org 0x4A21
    OR R0,R1 ; fs.c:4660      OR R0,R1
.org 0x4A23
    BEQ +7 ; fs.c:4661      BEQ L_431
.org 0x4A25
    LDI16 RP0,0x7201 ; fs.c:4663      LDI16 RP0,0x7201
.org 0x4A29
    JMP 0x4ABE ; fs.c:4664      JMP L_425
.org 0x4A2C
    LDXI R0,[RP3+4] ; fs.c:4667      LDXI R0,[RP3+4]
.org 0x4A2F
    LDI R1,0x00 ; fs.c:4668      LDI R1,0
.org 0x4A32
    OR R0,R1 ; fs.c:4669      OR R0,R1
.org 0x4A34
    LDI16 RP0,0x0000 ; fs.c:4670      LDI16 RP0,0
.org 0x4A38
    BNE +2 ; fs.c:4671      BNE +2
.org 0x4A3A
    INC16 RP0 ; fs.c:4672      INC16 RP0
.org 0x4A3C
    OR R0,R1 ; fs.c:4673      OR R0,R1
.org 0x4A3E
    BEQ +6 ; fs.c:4674      BEQ L_449
.org 0x4A40
    LDI16 RP0,0x0000 ; fs.c:4676      LDI16 RP0,0x0000
.org 0x4A44
    JR +120 ; fs.c:4677      JR L_425
.org 0x4A46
    LDI16 RP0,0x8022 ; fs.c:4680      LDI16 RP0,c_736563746F72
.org 0x4A4A
    LDI16 RP1,0x01E8 ; fs.c:4681      LDI16 RP1,0x01E8
.org 0x4A4E
    ADD16 RP0,RP1 ; fs.c:4682      ADD16 RP0,RP1
.org 0x4A50
    PUSH16 RP0 ; fs.c:4683      PUSH16 RP0
.org 0x4A52
    LDI16 RP0,0x0008 ; fs.c:4684      LDI16 RP0,8
.org 0x4A56
    ADD16 RP0,RP3 ; fs.c:4685      ADD16 RP0,RP3
.org 0x4A58
    LDI16 RP1,0xFFFF ; fs.c:4686      LDI16 RP1,0xFFFF
.org 0x4A5C
    STXI16 [RP0+0],RP1 ; fs.c:4687      STXI16 [RP0+0],RP1
.org 0x4A5F
    STXI16 [RP0+2],RP1 ; fs.c:4688      STXI16 [RP0+2],RP1
.org 0x4A62
    LDXI16 RP1,[RP0+0] ; fs.c:4689      LDXI16 RP1,[RP0+0]
.org 0x4A65
    PUSH16 RP1 ; fs.c:4690      PUSH16 RP1
.org 0x4A67
    LDXI16 RP1,[RP0+2] ; fs.c:4691      LDXI16 RP1,[RP0+2]
.org 0x4A6A
    PUSH16 RP1 ; fs.c:4692      PUSH16 RP1
.org 0x4A6C
    CALL 0x2E34 ; fs.c:4693      CALL c_7075743332
.org 0x4A6F
    ADJSP +6 ; fs.c:4694      ADJSP +6
.org 0x4A71
    LDI16 RP0,0x8022 ; fs.c:4695      LDI16 RP0,c_736563746F72
.org 0x4A75
    LDI16 RP1,0x01EC ; fs.c:4696      LDI16 RP1,0x01EC
.org 0x4A79
    ADD16 RP0,RP1 ; fs.c:4697      ADD16 RP0,RP1
.org 0x4A7B
    PUSH16 RP0 ; fs.c:4698      PUSH16 RP0
.org 0x4A7D
    LDI16 RP0,0x0008 ; fs.c:4699      LDI16 RP0,8
.org 0x4A81
    ADD16 RP0,RP3 ; fs.c:4700      ADD16 RP0,RP3
.org 0x4A83
    LDI16 RP1,0xFFFF ; fs.c:4701      LDI16 RP1,0xFFFF
.org 0x4A87
    STXI16 [RP0+0],RP1 ; fs.c:4702      STXI16 [RP0+0],RP1
.org 0x4A8A
    STXI16 [RP0+2],RP1 ; fs.c:4703      STXI16 [RP0+2],RP1
.org 0x4A8D
    LDXI16 RP1,[RP0+0] ; fs.c:4704      LDXI16 RP1,[RP0+0]
.org 0x4A90
    PUSH16 RP1 ; fs.c:4705      PUSH16 RP1
.org 0x4A92
    LDXI16 RP1,[RP0+2] ; fs.c:4706      LDXI16 RP1,[RP0+2]
.org 0x4A95
    PUSH16 RP1 ; fs.c:4707      PUSH16 RP1
.org 0x4A97
    CALL 0x2E34 ; fs.c:4708      CALL c_7075743332
.org 0x4A9A
    ADJSP +6 ; fs.c:4709      ADJSP +6
.org 0x4A9C
    MOV16 RP0,RP3 ; fs.c:4711      MOV16 RP0,RP3
.org 0x4A9E
    LDI16 RP1,0x0008 ; fs.c:4712      LDI16 RP1,8
.org 0x4AA2
    ADD16 RP1,RP3 ; fs.c:4713      ADD16 RP1,RP3
.org 0x4AA4
    CALL 0x4AC8 ; fs.c:4714      CALL __os_copy4
.org 0x4AA7
    MOV16 RP0,RP1 ; fs.c:4715      MOV16 RP0,RP1
.org 0x4AA9
    LDXI16 RP1,[RP0+0] ; fs.c:4716      LDXI16 RP1,[RP0+0]
.org 0x4AAC
    PUSH16 RP1 ; fs.c:4717      PUSH16 RP1
.org 0x4AAE
    LDXI16 RP1,[RP0+2] ; fs.c:4718      LDXI16 RP1,[RP0+2]
.org 0x4AB1
    PUSH16 RP1 ; fs.c:4719      PUSH16 RP1
.org 0x4AB3
    CALL 0x3185 ; fs.c:4720      CALL c_77726974655F736563746F72
.org 0x4AB6
    ADJSP +4 ; fs.c:4721      ADJSP +4
.org 0x4AB8
    JR +4 ; fs.c:4722      JR L_425
.org 0x4ABA
    LDI16 RP0,0x0000 ; fs.c:4724      LDI16 RP0,0
.org 0x4ABE
    LDI16 RP1,0x0020 ; fs.c:4726      LDI16 RP1,32
.org 0x4AC2
    ADD16 RP3,RP1 ; fs.c:4727      ADD16 RP3,RP1
.org 0x4AC4
    RET ; fs.c:4728      RET
.org 0x4AC5
    HALT ; fs.c:4730      HALT
.org 0x4AC6
    JR -3 ; fs.c:4731      JR __frame_fault
.org 0x4AC8
    LDXI16 RP2,[RP0+0] ; fs.c:4733      LDXI16 RP2,[RP0+0]
.org 0x4ACB
    STXI16 [RP1+0],RP2 ; fs.c:4734      STXI16 [RP1+0],RP2
.org 0x4ACE
    LDXI16 RP2,[RP0+2] ; fs.c:4735      LDXI16 RP2,[RP0+2]
.org 0x4AD1
    STXI16 [RP1+2],RP2 ; fs.c:4736      STXI16 [RP1+2],RP2
.org 0x4AD4
    RET ; fs.c:4737      RET
.org 0x4AD5
    LDI16 RP1,0x0006 ; index.c:15      LDI16 RP1,6
.org 0x4AD9
    SUB16 RP3,RP1 ; index.c:16      SUB16 RP3,RP1
.org 0x4ADB
    LDI16 RP1,0xA000 ; index.c:17      LDI16 RP1,0xA000
.org 0x4ADF
    CMP16 RP3,RP1 ; index.c:18      CMP16 RP3,RP1
.org 0x4AE1
    BHS +3 ; index.c:19      BHS +3
.org 0x4AE3
    JMP 0x4EC9 ; index.c:20      JMP __frame_fault
.org 0x4AE6
    LDI16 RP1,0x0006 ; index.c:21      LDI16 RP1,6
.org 0x4AEA
    ADD16 RP3,RP1 ; index.c:22      ADD16 RP3,RP1
.org 0x4AEC
    RET ; index.c:23      RET
.org 0x4AED
    LDI16 RP1,0x001A ; index.c:27      LDI16 RP1,26
.org 0x4AF1
    SUB16 RP3,RP1 ; index.c:28      SUB16 RP3,RP1
.org 0x4AF3
    LDI16 RP1,0xA000 ; index.c:29      LDI16 RP1,0xA000
.org 0x4AF7
    CMP16 RP3,RP1 ; index.c:30      CMP16 RP3,RP1
.org 0x4AF9
    BHS +3 ; index.c:31      BHS +3
.org 0x4AFB
    JMP 0x4EC9 ; index.c:32      JMP __frame_fault
.org 0x4AFE
    LDS16 RP0,[SP+6] ; index.c:33      LDS16 RP0,[SP+6]
.org 0x4B01
    STXI16 [RP3+0],RP0 ; index.c:34      STXI16 [RP3+0],RP0
.org 0x4B04
    LDS16 RP0,[SP+4] ; index.c:35      LDS16 RP0,[SP+4]
.org 0x4B07
    STXI16 [RP3+2],RP0 ; index.c:36      STXI16 [RP3+2],RP0
.org 0x4B0A
    LDS16 RP0,[SP+2] ; index.c:37      LDS16 RP0,[SP+2]
.org 0x4B0D
    STXI16 [RP3+4],RP0 ; index.c:38      STXI16 [RP3+4],RP0
.org 0x4B10
    LDI16 RP0,0x0000 ; index.c:44      LDI16 RP0,0x0000
.org 0x4B14
    STXI16 [RP3+6],RP0 ; index.c:45      STXI16 [RP3+6],RP0
.org 0x4B17
    LDXI16 RP0,[RP3+6] ; index.c:47      LDXI16 RP0,[RP3+6]
.org 0x4B1A
    LDXI16 RP1,[RP3+4] ; index.c:48      LDXI16 RP1,[RP3+4]
.org 0x4B1D
    CMP16 RP0,RP1 ; index.c:49      CMP16 RP0,RP1
.org 0x4B1F
    BLO +3 ; index.c:50      BLO +3
.org 0x4B21
    JMP 0x4CD3 ; index.c:51      JMP L_10
.org 0x4B24
    MOV16 RP0,RP3 ; index.c:53      MOV16 RP0,RP3
.org 0x4B26
    LDI16 RP1,0x000E ; index.c:54      LDI16 RP1,14
.org 0x4B2A
    ADD16 RP1,RP3 ; index.c:55      ADD16 RP1,RP3
.org 0x4B2C
    CALL 0x4ECC ; index.c:56      CALL __os_copy4
.org 0x4B2F
    MOV16 RP0,RP1 ; index.c:57      MOV16 RP0,RP1
.org 0x4B31
    PUSH16 RP0 ; index.c:58      PUSH16 RP0
.org 0x4B33
    LDI16 RP0,0x0003 ; index.c:59      LDI16 RP0,0x0003
.org 0x4B37
    MOV16 RP2,RP0 ; index.c:60      MOV16 RP2,RP0
.org 0x4B39
    LDI16 RP0,0x0012 ; index.c:61      LDI16 RP0,18
.org 0x4B3D
    ADD16 RP0,RP3 ; index.c:62      ADD16 RP0,RP3
.org 0x4B3F
    STX16 [RP0],RP2 ; index.c:63      STX16 [RP0],RP2
.org 0x4B41
    LDI16 RP1,0x0000 ; index.c:64      LDI16 RP1,0
.org 0x4B45
    TEST R5,R5 ; index.c:65      TEST R5,R5
.org 0x4B47
    BPL +4 ; index.c:66      BPL +4
.org 0x4B49
    LDI16 RP1,0xFFFF ; index.c:67      LDI16 RP1,65535
.org 0x4B4D
    STXI16 [RP0+2],RP1 ; index.c:68      STXI16 [RP0+2],RP1
.org 0x4B50
    MOV16 RP1,RP0 ; index.c:69      MOV16 RP1,RP0
.org 0x4B52
    POP16 RP0 ; index.c:70      POP16 RP0
.org 0x4B54
    PUSH16 RP3 ; index.c:71      PUSH16 RP3
.org 0x4B56
    LDXI16 RP2,[RP0+2] ; index.c:72      LDXI16 RP2,[RP0+2]
.org 0x4B59
    LDXI16 RP3,[RP1+2] ; index.c:73      LDXI16 RP3,[RP1+2]
.org 0x4B5C
    CMP16 RP2,RP3 ; index.c:74      CMP16 RP2,RP3
.org 0x4B5E
    BLO +16 ; index.c:75      BLO L_16
.org 0x4B60
    BNE +20 ; index.c:76      BNE L_17
.org 0x4B62
    LDXI16 RP2,[RP0+0] ; index.c:77      LDXI16 RP2,[RP0+0]
.org 0x4B65
    LDXI16 RP3,[RP1+0] ; index.c:78      LDXI16 RP3,[RP1+0]
.org 0x4B68
    CMP16 RP2,RP3 ; index.c:79      CMP16 RP2,RP3
.org 0x4B6A
    BLO +4 ; index.c:80      BLO L_16
.org 0x4B6C
    BNE +8 ; index.c:81      BNE L_17
.org 0x4B6E
    JR +12 ; index.c:82      JR L_18
.org 0x4B70
    LDI16 RP0,0x0001 ; index.c:84      LDI16 RP0,1
.org 0x4B74
    JR +10 ; index.c:85      JR L_19
.org 0x4B76
    LDI16 RP0,0x0000 ; index.c:87      LDI16 RP0,0
.org 0x4B7A
    JR +4 ; index.c:88      JR L_19
.org 0x4B7C
    LDI16 RP0,0x0000 ; index.c:90      LDI16 RP0,0
.org 0x4B80
    POP16 RP3 ; index.c:92      POP16 RP3
.org 0x4B82
    OR R0,R1 ; index.c:93      OR R0,R1
.org 0x4B84
    BNE +50 ; index.c:94      BNE L_14
.org 0x4B86
    MOV16 RP0,RP3 ; index.c:96      MOV16 RP0,RP3
.org 0x4B88
    LDI16 RP1,0x0016 ; index.c:97      LDI16 RP1,22
.org 0x4B8C
    ADD16 RP1,RP3 ; index.c:98      ADD16 RP1,RP3
.org 0x4B8E
    CALL 0x4ECC ; index.c:99      CALL __os_copy4
.org 0x4B91
    MOV16 RP0,RP1 ; index.c:100      MOV16 RP0,RP1
.org 0x4B93
    LDXI16 RP1,[RP0+0] ; index.c:101      LDXI16 RP1,[RP0+0]
.org 0x4B96
    PUSH16 RP1 ; index.c:102      PUSH16 RP1
.org 0x4B98
    LDXI16 RP1,[RP0+2] ; index.c:103      LDXI16 RP1,[RP0+2]
.org 0x4B9B
    PUSH16 RP1 ; index.c:104      PUSH16 RP1
.org 0x4B9D
    CALL 0x3025 ; index.c:105      CALL c_6C6567616C
.org 0x4BA0
    ADJSP +4 ; index.c:106      ADJSP +4
.org 0x4BA2
    OR R0,R1 ; index.c:107      OR R0,R1
.org 0x4BA4
    LDI16 RP0,0x0000 ; index.c:108      LDI16 RP0,0
.org 0x4BA8
    BNE +2 ; index.c:109      BNE +2
.org 0x4BAA
    INC16 RP0 ; index.c:110      INC16 RP0
.org 0x4BAC
    OR R0,R1 ; index.c:111      OR R0,R1
.org 0x4BAE
    LDI16 RP0,0x0000 ; index.c:112      LDI16 RP0,0
.org 0x4BB2
    BEQ +2 ; index.c:113      BEQ +2
.org 0x4BB4
    INC16 RP0 ; index.c:114      INC16 RP0
.org 0x4BB6
    JR +4 ; index.c:115      JR L_15
.org 0x4BB8
    LDI16 RP0,0x0001 ; index.c:117      LDI16 RP0,1
.org 0x4BBC
    OR R0,R1 ; index.c:119      OR R0,R1
.org 0x4BBE
    BEQ +7 ; index.c:120      BEQ L_12
.org 0x4BC0
    LDI16 RP0,0x7202 ; index.c:122      LDI16 RP0,0x7202
.org 0x4BC4
    JMP 0x4CDD ; index.c:123      JMP L_1
.org 0x4BC7
    LDI16 RP0,0x0018 ; index.c:126      LDI16 RP0,0x0018
.org 0x4BCB
    PUSH16 RP0 ; index.c:127      PUSH16 RP0
.org 0x4BCD
    LDXI16 RP0,[RP3+6] ; index.c:128      LDXI16 RP0,[RP3+6]
.org 0x4BD0
    SHL R0 ; index.c:129      SHL R0
.org 0x4BD2
    RCL R1 ; index.c:130      RCL R1
.org 0x4BD4
    SHL R0 ; index.c:131      SHL R0
.org 0x4BD6
    RCL R1 ; index.c:132      RCL R1
.org 0x4BD8
    PUSH16 RP0 ; index.c:133      PUSH16 RP0
.org 0x4BDA
    MOV16 RP0,RP3 ; index.c:134      MOV16 RP0,RP3
.org 0x4BDC
    PUSH16 RP0 ; index.c:135      PUSH16 RP0
.org 0x4BDE
    LDI16 RP0,0x0004 ; index.c:136      LDI16 RP0,0x0004
.org 0x4BE2
    PUSH16 RP0 ; index.c:137      PUSH16 RP0
.org 0x4BE4
    CALL 0x765F ; index.c:138      CALL c_61686E385F62616E6B5F7772697465
.org 0x4BE7
    ADJSP +8 ; index.c:139      ADJSP +8
.org 0x4BE9
    STXI16 [RP3+8],RP0 ; index.c:140      STXI16 [RP3+8],RP0
.org 0x4BEC
    LDXI16 RP0,[RP3+8] ; index.c:141      LDXI16 RP0,[RP3+8]
.org 0x4BEF
    OR R0,R1 ; index.c:142      OR R0,R1
.org 0x4BF1
    BEQ +6 ; index.c:143      BEQ L_20
.org 0x4BF3
    LDXI16 RP0,[RP3+8] ; index.c:145      LDXI16 RP0,[RP3+8]
.org 0x4BF6
    JMP 0x4CDD ; index.c:146      JMP L_1
.org 0x4BF9
    MOV16 RP0,RP3 ; index.c:149      MOV16 RP0,RP3
.org 0x4BFB
    LDI16 RP1,0x000E ; index.c:150      LDI16 RP1,14
.org 0x4BFF
    ADD16 RP1,RP3 ; index.c:151      ADD16 RP1,RP3
.org 0x4C01
    CALL 0x4ECC ; index.c:152      CALL __os_copy4
.org 0x4C04
    MOV16 RP0,RP1 ; index.c:153      MOV16 RP0,RP1
.org 0x4C06
    LDXI16 RP1,[RP0+0] ; index.c:154      LDXI16 RP1,[RP0+0]
.org 0x4C09
    PUSH16 RP1 ; index.c:155      PUSH16 RP1
.org 0x4C0B
    LDXI16 RP1,[RP0+2] ; index.c:156      LDXI16 RP1,[RP0+2]
.org 0x4C0E
    PUSH16 RP1 ; index.c:157      PUSH16 RP1
.org 0x4C10
    LDI16 RP0,0x000A ; index.c:158      LDI16 RP0,10
.org 0x4C14
    ADD16 RP0,RP3 ; index.c:159      ADD16 RP0,RP3
.org 0x4C16
    PUSH16 RP0 ; index.c:160      PUSH16 RP0
.org 0x4C18
    CALL 0x3365 ; index.c:161      CALL c_6661745F676574
.org 0x4C1B
    ADJSP +6 ; index.c:162      ADJSP +6
.org 0x4C1D
    STXI16 [RP3+8],RP0 ; index.c:163      STXI16 [RP3+8],RP0
.org 0x4C20
    LDXI16 RP0,[RP3+8] ; index.c:164      LDXI16 RP0,[RP3+8]
.org 0x4C23
    OR R0,R1 ; index.c:165      OR R0,R1
.org 0x4C25
    BEQ +6 ; index.c:166      BEQ L_22
.org 0x4C27
    LDXI16 RP0,[RP3+8] ; index.c:168      LDXI16 RP0,[RP3+8]
.org 0x4C2A
    JMP 0x4CDD ; index.c:169      JMP L_1
.org 0x4C2D
    LDXI16 RP0,[RP3+6] ; index.c:172      LDXI16 RP0,[RP3+6]
.org 0x4C30
    PUSH16 RP0 ; index.c:173      PUSH16 RP0
.org 0x4C32
    LDXI16 RP0,[RP3+4] ; index.c:174      LDXI16 RP0,[RP3+4]
.org 0x4C35
    DEC16 RP0 ; index.c:175      DEC16 RP0
.org 0x4C37
    MOV16 RP1,RP0 ; index.c:176      MOV16 RP1,RP0
.org 0x4C39
    POP16 RP0 ; index.c:177      POP16 RP0
.org 0x4C3B
    CMP16 RP0,RP1 ; index.c:178      CMP16 RP0,RP1
.org 0x4C3D
    BNE +101 ; index.c:179      BNE L_26
.org 0x4C3F
    LDI16 RP0,0x000A ; index.c:181      LDI16 RP0,10
.org 0x4C43
    ADD16 RP0,RP3 ; index.c:182      ADD16 RP0,RP3
.org 0x4C45
    LDI16 RP1,0x000E ; index.c:183      LDI16 RP1,14
.org 0x4C49
    ADD16 RP1,RP3 ; index.c:184      ADD16 RP1,RP3
.org 0x4C4B
    CALL 0x4ECC ; index.c:185      CALL __os_copy4
.org 0x4C4E
    MOV16 RP0,RP1 ; index.c:186      MOV16 RP0,RP1
.org 0x4C50
    PUSH16 RP0 ; index.c:187      PUSH16 RP0
.org 0x4C52
    LDI16 RP0,0x0012 ; index.c:188      LDI16 RP0,18
.org 0x4C56
    ADD16 RP0,RP3 ; index.c:189      ADD16 RP0,RP3
.org 0x4C58
    LDI16 RP1,0xFFFF ; index.c:190      LDI16 RP1,0xFFFF
.org 0x4C5C
    STXI16 [RP0+0],RP1 ; index.c:191      STXI16 [RP0+0],RP1
.org 0x4C5F
    LDI16 RP1,0x0FFF ; index.c:192      LDI16 RP1,0x0FFF
.org 0x4C63
    STXI16 [RP0+2],RP1 ; index.c:193      STXI16 [RP0+2],RP1
.org 0x4C66
    MOV16 RP1,RP0 ; index.c:194      MOV16 RP1,RP0
.org 0x4C68
    POP16 RP0 ; index.c:195      POP16 RP0
.org 0x4C6A
    PUSH16 RP3 ; index.c:196      PUSH16 RP3
.org 0x4C6C
    LDXI16 RP2,[RP0+2] ; index.c:197      LDXI16 RP2,[RP0+2]
.org 0x4C6F
    LDXI16 RP3,[RP1+2] ; index.c:198      LDXI16 RP3,[RP1+2]
.org 0x4C72
    CMP16 RP2,RP3 ; index.c:199      CMP16 RP2,RP3
.org 0x4C74
    BLO +16 ; index.c:200      BLO L_28
.org 0x4C76
    BNE +20 ; index.c:201      BNE L_29
.org 0x4C78
    LDXI16 RP2,[RP0+0] ; index.c:202      LDXI16 RP2,[RP0+0]
.org 0x4C7B
    LDXI16 RP3,[RP1+0] ; index.c:203      LDXI16 RP3,[RP1+0]
.org 0x4C7E
    CMP16 RP2,RP3 ; index.c:204      CMP16 RP2,RP3
.org 0x4C80
    BLO +4 ; index.c:205      BLO L_28
.org 0x4C82
    BNE +8 ; index.c:206      BNE L_29
.org 0x4C84
    JR +12 ; index.c:207      JR L_30
.org 0x4C86
    LDI16 RP0,0x0001 ; index.c:209      LDI16 RP0,1
.org 0x4C8A
    JR +10 ; index.c:210      JR L_31
.org 0x4C8C
    LDI16 RP0,0x0001 ; index.c:212      LDI16 RP0,1
.org 0x4C90
    JR +4 ; index.c:213      JR L_31
.org 0x4C92
    LDI16 RP0,0x0000 ; index.c:215      LDI16 RP0,0
.org 0x4C96
    POP16 RP3 ; index.c:217      POP16 RP3
.org 0x4C98
    OR R0,R1 ; index.c:218      OR R0,R1
.org 0x4C9A
    LDI16 RP0,0x0000 ; index.c:219      LDI16 RP0,0
.org 0x4C9E
    BEQ +2 ; index.c:220      BEQ +2
.org 0x4CA0
    INC16 RP0 ; index.c:221      INC16 RP0
.org 0x4CA2
    JR +4 ; index.c:222      JR L_27
.org 0x4CA4
    LDI16 RP0,0x0000 ; index.c:224      LDI16 RP0,0
.org 0x4CA8
    OR R0,R1 ; index.c:226      OR R0,R1
.org 0x4CAA
    BEQ +6 ; index.c:227      BEQ L_24
.org 0x4CAC
    LDI16 RP0,0x7202 ; index.c:229      LDI16 RP0,0x7202
.org 0x4CB0
    JR +43 ; index.c:230      JR L_1
.org 0x4CB2
    LDI16 RP0,0x000A ; index.c:233      LDI16 RP0,10
.org 0x4CB6
    ADD16 RP0,RP3 ; index.c:234      ADD16 RP0,RP3
.org 0x4CB8
    LDI16 RP1,0x000E ; index.c:235      LDI16 RP1,14
.org 0x4CBC
    ADD16 RP1,RP3 ; index.c:236      ADD16 RP1,RP3
.org 0x4CBE
    CALL 0x4ECC ; index.c:237      CALL __os_copy4
.org 0x4CC1
    MOV16 RP0,RP1 ; index.c:238      MOV16 RP0,RP1
.org 0x4CC3
    MOV16 RP1,RP3 ; index.c:239      MOV16 RP1,RP3
.org 0x4CC5
    CALL 0x4ECC ; index.c:240      CALL __os_copy4
.org 0x4CC8
    LDXI16 RP0,[RP3+6] ; index.c:244      LDXI16 RP0,[RP3+6]
.org 0x4CCB
    INC16 RP0 ; index.c:245      INC16 RP0
.org 0x4CCD
    STXI16 [RP3+6],RP0 ; index.c:246      STXI16 [RP3+6],RP0
.org 0x4CD0
    JMP 0x4B17 ; index.c:247      JMP L_8
.org 0x4CD3
    LDI16 RP0,0x0000 ; index.c:251      LDI16 RP0,0x0000
.org 0x4CD7
    JR +4 ; index.c:252      JR L_1
.org 0x4CD9
    LDI16 RP0,0x0000 ; index.c:254      LDI16 RP0,0
.org 0x4CDD
    LDI16 RP1,0x001A ; index.c:256      LDI16 RP1,26
.org 0x4CE1
    ADD16 RP3,RP1 ; index.c:257      ADD16 RP3,RP1
.org 0x4CE3
    RET ; index.c:258      RET
.org 0x4CE4
    LDI16 RP1,0x001A ; index.c:262      LDI16 RP1,26
.org 0x4CE8
    SUB16 RP3,RP1 ; index.c:263      SUB16 RP3,RP1
.org 0x4CEA
    LDI16 RP1,0xA000 ; index.c:264      LDI16 RP1,0xA000
.org 0x4CEE
    CMP16 RP3,RP1 ; index.c:265      CMP16 RP3,RP1
.org 0x4CF0
    BHS +3 ; index.c:266      BHS +3
.org 0x4CF2
    JMP 0x4EC9 ; index.c:267      JMP __frame_fault
.org 0x4CF5
    LDS16 RP0,[SP+8] ; index.c:268      LDS16 RP0,[SP+8]
.org 0x4CF8
    STXI16 [RP3+0],RP0 ; index.c:269      STXI16 [RP3+0],RP0
.org 0x4CFB
    LDS16 RP0,[SP+6] ; index.c:270      LDS16 RP0,[SP+6]
.org 0x4CFE
    STXI16 [RP3+2],RP0 ; index.c:271      STXI16 [RP3+2],RP0
.org 0x4D01
    LDS16 RP0,[SP+4] ; index.c:272      LDS16 RP0,[SP+4]
.org 0x4D04
    STXI16 [RP3+4],RP0 ; index.c:273      STXI16 [RP3+4],RP0
.org 0x4D07
    LDS16 RP0,[SP+2] ; index.c:274      LDS16 RP0,[SP+2]
.org 0x4D0A
    STXI16 [RP3+6],RP0 ; index.c:275      STXI16 [RP3+6],RP0
.org 0x4D0D
    LDXI16 RP0,[RP3+6] ; index.c:283      LDXI16 RP0,[RP3+6]
.org 0x4D10
    OR R0,R1 ; index.c:284      OR R0,R1
.org 0x4D12
    BNE +3 ; index.c:285      BNE +3
.org 0x4D14
    JMP 0x4EB8 ; index.c:286      JMP L_42
.org 0x4D17
    MOV16 RP0,RP3 ; index.c:288      MOV16 RP0,RP3
.org 0x4D19
    LDI16 RP1,0x0012 ; index.c:289      LDI16 RP1,18
.org 0x4D1D
    ADD16 RP1,RP3 ; index.c:290      ADD16 RP1,RP3
.org 0x4D1F
    CALL 0x4ECC ; index.c:291      CALL __os_copy4
.org 0x4D22
    MOV16 RP0,RP1 ; index.c:292      MOV16 RP0,RP1
.org 0x4D24
    LDX16 RP0,[RP0] ; index.c:293      LDX16 RP0,[RP0]
.org 0x4D26
    ANDI R1,0x01 ; index.c:294      ANDI R1,1
.org 0x4D29
    STXI16 [RP3+14],RP0 ; index.c:295      STXI16 [RP3+14],RP0
.org 0x4D2C
    LDI16 RP0,0x0200 ; index.c:296      LDI16 RP0,0x0200
.org 0x4D30
    LDXI16 RP1,[RP3+14] ; index.c:297      LDXI16 RP1,[RP3+14]
.org 0x4D33
    SUB16 RP0,RP1 ; index.c:298      SUB16 RP0,RP1
.org 0x4D35
    STXI16 [RP3+16],RP0 ; index.c:299      STXI16 [RP3+16],RP0
.org 0x4D38
    LDXI16 RP0,[RP3+16] ; index.c:300      LDXI16 RP0,[RP3+16]
.org 0x4D3B
    LDXI16 RP1,[RP3+6] ; index.c:301      LDXI16 RP1,[RP3+6]
.org 0x4D3E
    CMP16 RP0,RP1 ; index.c:302      CMP16 RP0,RP1
.org 0x4D40
    BLS +6 ; index.c:303      BLS L_44
.org 0x4D42
    LDXI16 RP0,[RP3+6] ; index.c:305      LDXI16 RP0,[RP3+6]
.org 0x4D45
    STXI16 [RP3+16],RP0 ; index.c:306      STXI16 [RP3+16],RP0
.org 0x4D48
    LDI16 RP0,0x0018 ; index.c:309      LDI16 RP0,0x0018
.org 0x4D4C
    PUSH16 RP0 ; index.c:310      PUSH16 RP0
.org 0x4D4E
    MOV16 RP0,RP3 ; index.c:311      MOV16 RP0,RP3
.org 0x4D50
    LDI16 RP1,0x0012 ; index.c:312      LDI16 RP1,18
.org 0x4D54
    ADD16 RP1,RP3 ; index.c:313      ADD16 RP1,RP3
.org 0x4D56
    CALL 0x4ECC ; index.c:314      CALL __os_copy4
.org 0x4D59
    MOV16 RP0,RP1 ; index.c:315      MOV16 RP0,RP1
.org 0x4D5B
    LDI R5,0x00 ; index.c:316      LDI R5,0
.org 0x4D5E
    LDXI R4,[RP0+1] ; index.c:317      LDXI R4,[RP0+1]
.org 0x4D61
    STXI [RP0+0],R4 ; index.c:318      STXI [RP0+0],R4
.org 0x4D64
    LDXI R4,[RP0+2] ; index.c:319      LDXI R4,[RP0+2]
.org 0x4D67
    STXI [RP0+1],R4 ; index.c:320      STXI [RP0+1],R4
.org 0x4D6A
    LDXI R4,[RP0+3] ; index.c:321      LDXI R4,[RP0+3]
.org 0x4D6D
    STXI [RP0+2],R4 ; index.c:322      STXI [RP0+2],R4
.org 0x4D70
    STXI [RP0+3],R5 ; index.c:323      STXI [RP0+3],R5
.org 0x4D73
    LDXI R4,[RP0+3] ; index.c:324      LDXI R4,[RP0+3]
.org 0x4D76
    SHR R4 ; index.c:325      SHR R4
.org 0x4D78
    STXI [RP0+3],R4 ; index.c:326      STXI [RP0+3],R4
.org 0x4D7B
    LDXI R4,[RP0+2] ; index.c:327      LDXI R4,[RP0+2]
.org 0x4D7E
    RCR R4 ; index.c:328      RCR R4
.org 0x4D80
    STXI [RP0+2],R4 ; index.c:329      STXI [RP0+2],R4
.org 0x4D83
    LDXI R4,[RP0+1] ; index.c:330      LDXI R4,[RP0+1]
.org 0x4D86
    RCR R4 ; index.c:331      RCR R4
.org 0x4D88
    STXI [RP0+1],R4 ; index.c:332      STXI [RP0+1],R4
.org 0x4D8B
    LDXI R4,[RP0+0] ; index.c:333      LDXI R4,[RP0+0]
.org 0x4D8E
    RCR R4 ; index.c:334      RCR R4
.org 0x4D90
    STXI [RP0+0],R4 ; index.c:335      STXI [RP0+0],R4
.org 0x4D93
    LDX16 RP0,[RP0] ; index.c:336      LDX16 RP0,[RP0]
.org 0x4D95
    SHL R0 ; index.c:337      SHL R0
.org 0x4D97
    RCL R1 ; index.c:338      RCL R1
.org 0x4D99
    SHL R0 ; index.c:339      SHL R0
.org 0x4D9B
    RCL R1 ; index.c:340      RCL R1
.org 0x4D9D
    PUSH16 RP0 ; index.c:341      PUSH16 RP0
.org 0x4D9F
    LDI16 RP0,0x0008 ; index.c:342      LDI16 RP0,8
.org 0x4DA3
    ADD16 RP0,RP3 ; index.c:343      ADD16 RP0,RP3
.org 0x4DA5
    PUSH16 RP0 ; index.c:344      PUSH16 RP0
.org 0x4DA7
    LDI16 RP0,0x0004 ; index.c:345      LDI16 RP0,0x0004
.org 0x4DAB
    PUSH16 RP0 ; index.c:346      PUSH16 RP0
.org 0x4DAD
    CALL 0x7521 ; index.c:347      CALL c_61686E385F62616E6B5F72656164
.org 0x4DB0
    ADJSP +8 ; index.c:348      ADJSP +8
.org 0x4DB2
    STXI16 [RP3+12],RP0 ; index.c:349      STXI16 [RP3+12],RP0
.org 0x4DB5
    LDXI16 RP0,[RP3+12] ; index.c:350      LDXI16 RP0,[RP3+12]
.org 0x4DB8
    OR R0,R1 ; index.c:351      OR R0,R1
.org 0x4DBA
    BEQ +6 ; index.c:352      BEQ L_46
.org 0x4DBC
    LDXI16 RP0,[RP3+12] ; index.c:354      LDXI16 RP0,[RP3+12]
.org 0x4DBF
    JMP 0x4EC2 ; index.c:355      JMP L_32
.org 0x4DC2
    LDI16 RP0,0x8427 ; index.c:358      LDI16 RP0,c_646174615F7374617274
.org 0x4DC6
    LDI16 RP1,0x0012 ; index.c:359      LDI16 RP1,18
.org 0x4DCA
    ADD16 RP1,RP3 ; index.c:360      ADD16 RP1,RP3
.org 0x4DCC
    CALL 0x4ECC ; index.c:361      CALL __os_copy4
.org 0x4DCF
    MOV16 RP0,RP1 ; index.c:362      MOV16 RP0,RP1
.org 0x4DD1
    PUSH16 RP0 ; index.c:363      PUSH16 RP0
.org 0x4DD3
    LDI16 RP0,0x0008 ; index.c:364      LDI16 RP0,8
.org 0x4DD7
    ADD16 RP0,RP3 ; index.c:365      ADD16 RP0,RP3
.org 0x4DD9
    LDI16 RP1,0x0016 ; index.c:366      LDI16 RP1,22
.org 0x4DDD
    ADD16 RP1,RP3 ; index.c:367      ADD16 RP1,RP3
.org 0x4DDF
    CALL 0x4ECC ; index.c:368      CALL __os_copy4
.org 0x4DE2
    MOV16 RP0,RP1 ; index.c:369      MOV16 RP0,RP1
.org 0x4DE4
    MOV16 RP1,RP0 ; index.c:370      MOV16 RP1,RP0
.org 0x4DE6
    POP16 RP0 ; index.c:371      POP16 RP0
.org 0x4DE8
    PUSH16 RP3 ; index.c:372      PUSH16 RP3
.org 0x4DEA
    LDXI16 RP2,[RP0+0] ; index.c:373      LDXI16 RP2,[RP0+0]
.org 0x4DED
    LDXI16 RP3,[RP1+0] ; index.c:374      LDXI16 RP3,[RP1+0]
.org 0x4DF0
    ADD16 RP2,RP3 ; index.c:375      ADD16 RP2,RP3
.org 0x4DF2
    STXI16 [RP0+0],RP2 ; index.c:376      STXI16 [RP0+0],RP2
.org 0x4DF5
    LDXI16 RP2,[RP0+2] ; index.c:377      LDXI16 RP2,[RP0+2]
.org 0x4DF8
    LDXI16 RP3,[RP1+2] ; index.c:378      LDXI16 RP3,[RP1+2]
.org 0x4DFB
    ADC16 RP2,RP3 ; index.c:379      ADC16 RP2,RP3
.org 0x4DFD
    STXI16 [RP0+2],RP2 ; index.c:380      STXI16 [RP0+2],RP2
.org 0x4E00
    POP16 RP3 ; index.c:381      POP16 RP3
.org 0x4E02
    LDI16 RP2,0x0002 ; index.c:382      LDI16 RP2,2
.org 0x4E06
    LDXI16 RP1,[RP0+0] ; index.c:383      LDXI16 RP1,[RP0+0]
.org 0x4E09
    SUB16 RP1,RP2 ; index.c:384      SUB16 RP1,RP2
.org 0x4E0B
    STXI16 [RP0+0],RP1 ; index.c:385      STXI16 [RP0+0],RP1
.org 0x4E0E
    LDI16 RP2,0x0000 ; index.c:386      LDI16 RP2,0
.org 0x4E12
    LDXI16 RP1,[RP0+2] ; index.c:387      LDXI16 RP1,[RP0+2]
.org 0x4E15
    SBC16 RP1,RP2 ; index.c:388      SBC16 RP1,RP2
.org 0x4E17
    STXI16 [RP0+2],RP1 ; index.c:389      STXI16 [RP0+2],RP1
.org 0x4E1A
    LDXI16 RP1,[RP0+0] ; index.c:390      LDXI16 RP1,[RP0+0]
.org 0x4E1D
    PUSH16 RP1 ; index.c:391      PUSH16 RP1
.org 0x4E1F
    LDXI16 RP1,[RP0+2] ; index.c:392      LDXI16 RP1,[RP0+2]
.org 0x4E22
    PUSH16 RP1 ; index.c:393      PUSH16 RP1
.org 0x4E24
    LDI16 RP0,0x8222 ; index.c:394      LDI16 RP0,c_7472616E73666572
.org 0x4E28
    PUSH16 RP0 ; index.c:395      PUSH16 RP0
.org 0x4E2A
    CALL 0x3114 ; index.c:396      CALL c_726561645F736563746F72
.org 0x4E2D
    ADJSP +6 ; index.c:397      ADJSP +6
.org 0x4E2F
    STXI16 [RP3+12],RP0 ; index.c:398      STXI16 [RP3+12],RP0
.org 0x4E32
    LDXI16 RP0,[RP3+12] ; index.c:399      LDXI16 RP0,[RP3+12]
.org 0x4E35
    OR R0,R1 ; index.c:400      OR R0,R1
.org 0x4E37
    BEQ +6 ; index.c:401      BEQ L_48
.org 0x4E39
    LDXI16 RP0,[RP3+12] ; index.c:403      LDXI16 RP0,[RP3+12]
.org 0x4E3C
    JMP 0x4EC2 ; index.c:404      JMP L_32
.org 0x4E3F
    LDI16 RP0,0x8222 ; index.c:407      LDI16 RP0,c_7472616E73666572
.org 0x4E43
    LDXI16 RP1,[RP3+14] ; index.c:408      LDXI16 RP1,[RP3+14]
.org 0x4E46
    ADD16 RP0,RP1 ; index.c:409      ADD16 RP0,RP1
.org 0x4E48
    PUSH16 RP0 ; index.c:410      PUSH16 RP0
.org 0x4E4A
    LDXI16 RP0,[RP3+4] ; index.c:411      LDXI16 RP0,[RP3+4]
.org 0x4E4D
    PUSH16 RP0 ; index.c:412      PUSH16 RP0
.org 0x4E4F
    LDXI16 RP0,[RP3+16] ; index.c:413      LDXI16 RP0,[RP3+16]
.org 0x4E52
    PUSH16 RP0 ; index.c:414      PUSH16 RP0
.org 0x4E54
    CALL 0x2F0C ; index.c:415      CALL c_62797465735F636F7079
.org 0x4E57
    ADJSP +6 ; index.c:416      ADJSP +6
.org 0x4E59
    LDXI16 RP0,[RP3+4] ; index.c:417      LDXI16 RP0,[RP3+4]
.org 0x4E5C
    LDXI16 RP1,[RP3+16] ; index.c:418      LDXI16 RP1,[RP3+16]
.org 0x4E5F
    ADD16 RP0,RP1 ; index.c:419      ADD16 RP0,RP1
.org 0x4E61
    STXI16 [RP3+4],RP0 ; index.c:420      STXI16 [RP3+4],RP0
.org 0x4E64
    MOV16 RP0,RP3 ; index.c:421      MOV16 RP0,RP3
.org 0x4E66
    LDI16 RP1,0x0012 ; index.c:422      LDI16 RP1,18
.org 0x4E6A
    ADD16 RP1,RP3 ; index.c:423      ADD16 RP1,RP3
.org 0x4E6C
    CALL 0x4ECC ; index.c:424      CALL __os_copy4
.org 0x4E6F
    MOV16 RP0,RP1 ; index.c:425      MOV16 RP0,RP1
.org 0x4E71
    PUSH16 RP0 ; index.c:426      PUSH16 RP0
.org 0x4E73
    LDXI16 RP0,[RP3+16] ; index.c:427      LDXI16 RP0,[RP3+16]
.org 0x4E76
    MOV16 RP2,RP0 ; index.c:428      MOV16 RP2,RP0
.org 0x4E78
    LDI16 RP0,0x0016 ; index.c:429      LDI16 RP0,22
.org 0x4E7C
    ADD16 RP0,RP3 ; index.c:430      ADD16 RP0,RP3
.org 0x4E7E
    STX16 [RP0],RP2 ; index.c:431      STX16 [RP0],RP2
.org 0x4E80
    LDI16 RP1,0x0000 ; index.c:432      LDI16 RP1,0
.org 0x4E84
    STXI16 [RP0+2],RP1 ; index.c:433      STXI16 [RP0+2],RP1
.org 0x4E87
    MOV16 RP1,RP0 ; index.c:434      MOV16 RP1,RP0
.org 0x4E89
    POP16 RP0 ; index.c:435      POP16 RP0
.org 0x4E8B
    PUSH16 RP3 ; index.c:436      PUSH16 RP3
.org 0x4E8D
    LDXI16 RP2,[RP0+0] ; index.c:437      LDXI16 RP2,[RP0+0]
.org 0x4E90
    LDXI16 RP3,[RP1+0] ; index.c:438      LDXI16 RP3,[RP1+0]
.org 0x4E93
    ADD16 RP2,RP3 ; index.c:439      ADD16 RP2,RP3
.org 0x4E95
    STXI16 [RP0+0],RP2 ; index.c:440      STXI16 [RP0+0],RP2
.org 0x4E98
    LDXI16 RP2,[RP0+2] ; index.c:441      LDXI16 RP2,[RP0+2]
.org 0x4E9B
    LDXI16 RP3,[RP1+2] ; index.c:442      LDXI16 RP3,[RP1+2]
.org 0x4E9E
    ADC16 RP2,RP3 ; index.c:443      ADC16 RP2,RP3
.org 0x4EA0
    STXI16 [RP0+2],RP2 ; index.c:444      STXI16 [RP0+2],RP2
.org 0x4EA3
    POP16 RP3 ; index.c:445      POP16 RP3
.org 0x4EA5
    MOV16 RP1,RP3 ; index.c:446      MOV16 RP1,RP3
.org 0x4EA7
    CALL 0x4ECC ; index.c:447      CALL __os_copy4
.org 0x4EAA
    LDXI16 RP0,[RP3+6] ; index.c:448      LDXI16 RP0,[RP3+6]
.org 0x4EAD
    LDXI16 RP1,[RP3+16] ; index.c:449      LDXI16 RP1,[RP3+16]
.org 0x4EB0
    SUB16 RP0,RP1 ; index.c:450      SUB16 RP0,RP1
.org 0x4EB2
    STXI16 [RP3+6],RP0 ; index.c:451      STXI16 [RP3+6],RP0
.org 0x4EB5
    JMP 0x4D0D ; index.c:455      JMP L_40
.org 0x4EB8
    LDI16 RP0,0x0000 ; index.c:459      LDI16 RP0,0x0000
.org 0x4EBC
    JR +4 ; index.c:460      JR L_32
.org 0x4EBE
    LDI16 RP0,0x0000 ; index.c:462      LDI16 RP0,0
.org 0x4EC2
    LDI16 RP1,0x001A ; index.c:464      LDI16 RP1,26
.org 0x4EC6
    ADD16 RP3,RP1 ; index.c:465      ADD16 RP3,RP1
.org 0x4EC8
    RET ; index.c:466      RET
.org 0x4EC9
    HALT ; index.c:468      HALT
.org 0x4ECA
    JR -3 ; index.c:469      JR __frame_fault
.org 0x4ECC
    LDXI16 RP2,[RP0+0] ; index.c:471      LDXI16 RP2,[RP0+0]
.org 0x4ECF
    STXI16 [RP1+0],RP2 ; index.c:472      STXI16 [RP1+0],RP2
.org 0x4ED2
    LDXI16 RP2,[RP0+2] ; index.c:473      LDXI16 RP2,[RP0+2]
.org 0x4ED5
    STXI16 [RP1+2],RP2 ; index.c:474      STXI16 [RP1+2],RP2
.org 0x4ED8
    RET ; index.c:475      RET
.org 0x4ED9
    LDI16 RP1,0x0006 ; launch.c:24      LDI16 RP1,6
.org 0x4EDD
    SUB16 RP3,RP1 ; launch.c:25      SUB16 RP3,RP1
.org 0x4EDF
    LDI16 RP1,0xA000 ; launch.c:26      LDI16 RP1,0xA000
.org 0x4EE3
    CMP16 RP3,RP1 ; launch.c:27      CMP16 RP3,RP1
.org 0x4EE5
    BHS +3 ; launch.c:28      BHS +3
.org 0x4EE7
    JMP 0x5906 ; launch.c:29      JMP __frame_fault
.org 0x4EEA
    LDI16 RP1,0x0006 ; launch.c:30      LDI16 RP1,6
.org 0x4EEE
    ADD16 RP3,RP1 ; launch.c:31      ADD16 RP3,RP1
.org 0x4EF0
    RET ; launch.c:32      RET
.org 0x4EF1
    LDI16 RP1,0x0029 ; launch.c:36      LDI16 RP1,41
.org 0x4EF5
    SUB16 RP3,RP1 ; launch.c:37      SUB16 RP3,RP1
.org 0x4EF7
    LDI16 RP1,0xA000 ; launch.c:38      LDI16 RP1,0xA000
.org 0x4EFB
    CMP16 RP3,RP1 ; launch.c:39      CMP16 RP3,RP1
.org 0x4EFD
    BHS +3 ; launch.c:40      BHS +3
.org 0x4EFF
    JMP 0x5906 ; launch.c:41      JMP __frame_fault
.org 0x4F02
    LDS16 RP0,[SP+2] ; launch.c:42      LDS16 RP0,[SP+2]
.org 0x4F05
    STXI16 [RP3+0],RP0 ; launch.c:43      STXI16 [RP3+0],RP0
.org 0x4F08
    LDI16 RP0,0x0019 ; launch.c:46      LDI16 RP0,25
.org 0x4F0C
    ADD16 RP0,RP3 ; launch.c:47      ADD16 RP0,RP3
.org 0x4F0E
    PUSH16 RP0 ; launch.c:48      PUSH16 RP0
.org 0x4F10
    LDXI16 RP0,[RP3+0] ; launch.c:49      LDXI16 RP0,[RP3+0]
.org 0x4F13
    LDI16 RP1,0x001C ; launch.c:50      LDI16 RP1,0x001C
.org 0x4F17
    ADD16 RP0,RP1 ; launch.c:51      ADD16 RP0,RP1
.org 0x4F19
    PUSH16 RP0 ; launch.c:52      PUSH16 RP0
.org 0x4F1B
    CALL 0x2C0E ; launch.c:53      CALL c_6765743332
.org 0x4F1E
    ADJSP +4 ; launch.c:54      ADJSP +4
.org 0x4F20
    LDI16 RP0,0x0019 ; launch.c:55      LDI16 RP0,25
.org 0x4F24
    ADD16 RP0,RP3 ; launch.c:56      ADD16 RP0,RP3
.org 0x4F26
    LDI16 RP1,0x0002 ; launch.c:57      LDI16 RP1,2
.org 0x4F2A
    ADD16 RP1,RP3 ; launch.c:58      ADD16 RP1,RP3
.org 0x4F2C
    CALL 0x5909 ; launch.c:59      CALL __os_copy4
.org 0x4F2F
    LDI16 RP0,0x0002 ; launch.c:72      LDI16 RP0,2
.org 0x4F33
    ADD16 RP0,RP3 ; launch.c:73      ADD16 RP0,RP3
.org 0x4F35
    LDI16 RP1,0x0019 ; launch.c:74      LDI16 RP1,25
.org 0x4F39
    ADD16 RP1,RP3 ; launch.c:75      ADD16 RP1,RP3
.org 0x4F3B
    CALL 0x5909 ; launch.c:76      CALL __os_copy4
.org 0x4F3E
    MOV16 RP0,RP1 ; launch.c:77      MOV16 RP0,RP1
.org 0x4F40
    PUSH16 RP0 ; launch.c:78      PUSH16 RP0
.org 0x4F42
    LDI16 RP0,0x0011 ; launch.c:79      LDI16 RP0,0x0011
.org 0x4F46
    MOV16 RP2,RP0 ; launch.c:80      MOV16 RP2,RP0
.org 0x4F48
    LDI16 RP0,0x001D ; launch.c:81      LDI16 RP0,29
.org 0x4F4C
    ADD16 RP0,RP3 ; launch.c:82      ADD16 RP0,RP3
.org 0x4F4E
    STX16 [RP0],RP2 ; launch.c:83      STX16 [RP0],RP2
.org 0x4F50
    LDI16 RP1,0x0000 ; launch.c:84      LDI16 RP1,0
.org 0x4F54
    TEST R5,R5 ; launch.c:85      TEST R5,R5
.org 0x4F56
    BPL +4 ; launch.c:86      BPL +4
.org 0x4F58
    LDI16 RP1,0xFFFF ; launch.c:87      LDI16 RP1,65535
.org 0x4F5C
    STXI16 [RP0+2],RP1 ; launch.c:88      STXI16 [RP0+2],RP1
.org 0x4F5F
    MOV16 RP1,RP0 ; launch.c:89      MOV16 RP1,RP0
.org 0x4F61
    POP16 RP0 ; launch.c:90      POP16 RP0
.org 0x4F63
    PUSH16 RP3 ; launch.c:91      PUSH16 RP3
.org 0x4F65
    LDXI16 RP2,[RP0+2] ; launch.c:92      LDXI16 RP2,[RP0+2]
.org 0x4F68
    LDXI16 RP3,[RP1+2] ; launch.c:93      LDXI16 RP3,[RP1+2]
.org 0x4F6B
    CMP16 RP2,RP3 ; launch.c:94      CMP16 RP2,RP3
.org 0x4F6D
    BLO +16 ; launch.c:95      BLO L_21
.org 0x4F6F
    BNE +20 ; launch.c:96      BNE L_22
.org 0x4F71
    LDXI16 RP2,[RP0+0] ; launch.c:97      LDXI16 RP2,[RP0+0]
.org 0x4F74
    LDXI16 RP3,[RP1+0] ; launch.c:98      LDXI16 RP3,[RP1+0]
.org 0x4F77
    CMP16 RP2,RP3 ; launch.c:99      CMP16 RP2,RP3
.org 0x4F79
    BLO +4 ; launch.c:100      BLO L_21
.org 0x4F7B
    BNE +8 ; launch.c:101      BNE L_22
.org 0x4F7D
    JR +12 ; launch.c:102      JR L_23
.org 0x4F7F
    LDI16 RP0,0x0001 ; launch.c:104      LDI16 RP0,1
.org 0x4F83
    JR +10 ; launch.c:105      JR L_24
.org 0x4F85
    LDI16 RP0,0x0000 ; launch.c:107      LDI16 RP0,0
.org 0x4F89
    JR +4 ; launch.c:108      JR L_24
.org 0x4F8B
    LDI16 RP0,0x0000 ; launch.c:110      LDI16 RP0,0
.org 0x4F8F
    POP16 RP3 ; launch.c:112      POP16 RP3
.org 0x4F91
    OR R0,R1 ; launch.c:113      OR R0,R1
.org 0x4F93
    BNE +101 ; launch.c:114      BNE L_19
.org 0x4F95
    LDI16 RP0,0x0002 ; launch.c:116      LDI16 RP0,2
.org 0x4F99
    ADD16 RP0,RP3 ; launch.c:117      ADD16 RP0,RP3
.org 0x4F9B
    LDI16 RP1,0x0021 ; launch.c:118      LDI16 RP1,33
.org 0x4F9F
    ADD16 RP1,RP3 ; launch.c:119      ADD16 RP1,RP3
.org 0x4FA1
    CALL 0x5909 ; launch.c:120      CALL __os_copy4
.org 0x4FA4
    MOV16 RP0,RP1 ; launch.c:121      MOV16 RP0,RP1
.org 0x4FA6
    PUSH16 RP0 ; launch.c:122      PUSH16 RP0
.org 0x4FA8
    LDI16 RP0,0x0025 ; launch.c:123      LDI16 RP0,37
.org 0x4FAC
    ADD16 RP0,RP3 ; launch.c:124      ADD16 RP0,RP3
.org 0x4FAE
    LDI16 RP1,0xF020 ; launch.c:125      LDI16 RP1,0xF020
.org 0x4FB2
    STXI16 [RP0+0],RP1 ; launch.c:126      STXI16 [RP0+0],RP1
.org 0x4FB5
    LDI16 RP1,0x0000 ; launch.c:127      LDI16 RP1,0x0000
.org 0x4FB9
    STXI16 [RP0+2],RP1 ; launch.c:128      STXI16 [RP0+2],RP1
.org 0x4FBC
    MOV16 RP1,RP0 ; launch.c:129      MOV16 RP1,RP0
.org 0x4FBE
    POP16 RP0 ; launch.c:130      POP16 RP0
.org 0x4FC0
    PUSH16 RP3 ; launch.c:131      PUSH16 RP3
.org 0x4FC2
    LDXI16 RP2,[RP0+2] ; launch.c:132      LDXI16 RP2,[RP0+2]
.org 0x4FC5
    LDXI16 RP3,[RP1+2] ; launch.c:133      LDXI16 RP3,[RP1+2]
.org 0x4FC8
    CMP16 RP2,RP3 ; launch.c:134      CMP16 RP2,RP3
.org 0x4FCA
    BLO +16 ; launch.c:135      BLO L_25
.org 0x4FCC
    BNE +20 ; launch.c:136      BNE L_26
.org 0x4FCE
    LDXI16 RP2,[RP0+0] ; launch.c:137      LDXI16 RP2,[RP0+0]
.org 0x4FD1
    LDXI16 RP3,[RP1+0] ; launch.c:138      LDXI16 RP3,[RP1+0]
.org 0x4FD4
    CMP16 RP2,RP3 ; launch.c:139      CMP16 RP2,RP3
.org 0x4FD6
    BLO +4 ; launch.c:140      BLO L_25
.org 0x4FD8
    BNE +8 ; launch.c:141      BNE L_26
.org 0x4FDA
    JR +12 ; launch.c:142      JR L_27
.org 0x4FDC
    LDI16 RP0,0x0000 ; launch.c:144      LDI16 RP0,0
.org 0x4FE0
    JR +10 ; launch.c:145      JR L_28
.org 0x4FE2
    LDI16 RP0,0x0001 ; launch.c:147      LDI16 RP0,1
.org 0x4FE6
    JR +4 ; launch.c:148      JR L_28
.org 0x4FE8
    LDI16 RP0,0x0000 ; launch.c:150      LDI16 RP0,0
.org 0x4FEC
    POP16 RP3 ; launch.c:152      POP16 RP3
.org 0x4FEE
    OR R0,R1 ; launch.c:153      OR R0,R1
.org 0x4FF0
    LDI16 RP0,0x0000 ; launch.c:154      LDI16 RP0,0
.org 0x4FF4
    BEQ +2 ; launch.c:155      BEQ +2
.org 0x4FF6
    INC16 RP0 ; launch.c:156      INC16 RP0
.org 0x4FF8
    JR +4 ; launch.c:157      JR L_20
.org 0x4FFA
    LDI16 RP0,0x0001 ; launch.c:159      LDI16 RP0,1
.org 0x4FFE
    OR R0,R1 ; launch.c:161      OR R0,R1
.org 0x5000
    BNE +32 ; launch.c:162      BNE L_17
.org 0x5002
    LDXI16 RP0,[RP3+0] ; launch.c:164      LDXI16 RP0,[RP3+0]
.org 0x5005
    LDI16 RP1,0x000B ; launch.c:165      LDI16 RP1,0x000B
.org 0x5009
    ADD16 RP0,RP1 ; launch.c:166      ADD16 RP0,RP1
.org 0x500B
    LDX R0,[RP0] ; launch.c:167      LDX R0,[RP0]
.org 0x500D
    LDI R1,0x00 ; launch.c:168      LDI R1,0
.org 0x5010
    ANDI R0,0x10 ; launch.c:169      ANDI R0,16
.org 0x5013
    LDI R1,0x00 ; launch.c:170      LDI R1,0
.org 0x5016
    OR R0,R1 ; launch.c:171      OR R0,R1
.org 0x5018
    LDI16 RP0,0x0000 ; launch.c:172      LDI16 RP0,0
.org 0x501C
    BEQ +2 ; launch.c:173      BEQ +2
.org 0x501E
    INC16 RP0 ; launch.c:174      INC16 RP0
.org 0x5020
    JR +4 ; launch.c:175      JR L_18
.org 0x5022
    LDI16 RP0,0x0001 ; launch.c:177      LDI16 RP0,1
.org 0x5026
    OR R0,R1 ; launch.c:179      OR R0,R1
.org 0x5028
    BEQ +7 ; launch.c:180      BEQ L_15
.org 0x502A
    LDI16 RP0,0x7201 ; launch.c:182      LDI16 RP0,0x7201
.org 0x502E
    JMP 0x56AE ; launch.c:183      JMP L_1
.org 0x5031
    LDXI16 RP0,[RP3+0] ; launch.c:186      LDXI16 RP0,[RP3+0]
.org 0x5034
    PUSH16 RP0 ; launch.c:187      PUSH16 RP0
.org 0x5036
    LDI16 RP0,0x0006 ; launch.c:188      LDI16 RP0,6
.org 0x503A
    ADD16 RP0,RP3 ; launch.c:189      ADD16 RP0,RP3
.org 0x503C
    PUSH16 RP0 ; launch.c:190      PUSH16 RP0
.org 0x503E
    CALL 0x6D5F ; launch.c:191      CALL c_76616C69646174655F66696C65
.org 0x5041
    ADJSP +4 ; launch.c:192      ADJSP +4
.org 0x5043
    STXI16 [RP3+10],RP0 ; launch.c:193      STXI16 [RP3+10],RP0
.org 0x5046
    LDXI16 RP0,[RP3+10] ; launch.c:194      LDXI16 RP0,[RP3+10]
.org 0x5049
    OR R0,R1 ; launch.c:195      OR R0,R1
.org 0x504B
    BEQ +6 ; launch.c:196      BEQ L_29
.org 0x504D
    LDXI16 RP0,[RP3+10] ; launch.c:198      LDXI16 RP0,[RP3+10]
.org 0x5050
    JMP 0x56AE ; launch.c:199      JMP L_1
.org 0x5053
    LDI16 RP0,0x0019 ; launch.c:202      LDI16 RP0,25
.org 0x5057
    ADD16 RP0,RP3 ; launch.c:203      ADD16 RP0,RP3
.org 0x5059
    PUSH16 RP0 ; launch.c:204      PUSH16 RP0
.org 0x505B
    LDXI16 RP0,[RP3+0] ; launch.c:205      LDXI16 RP0,[RP3+0]
.org 0x505E
    PUSH16 RP0 ; launch.c:206      PUSH16 RP0
.org 0x5060
    CALL 0x2CB4 ; launch.c:207      CALL c_656E7472795F636C7573746572
.org 0x5063
    ADJSP +4 ; launch.c:208      ADJSP +4
.org 0x5065
    LDI16 RP0,0x0019 ; launch.c:209      LDI16 RP0,25
.org 0x5069
    ADD16 RP0,RP3 ; launch.c:210      ADD16 RP0,RP3
.org 0x506B
    LDXI16 RP1,[RP0+0] ; launch.c:211      LDXI16 RP1,[RP0+0]
.org 0x506E
    PUSH16 RP1 ; launch.c:212      PUSH16 RP1
.org 0x5070
    LDXI16 RP1,[RP0+2] ; launch.c:213      LDXI16 RP1,[RP0+2]
.org 0x5073
    PUSH16 RP1 ; launch.c:214      PUSH16 RP1
.org 0x5075
    LDI16 RP0,0x0002 ; launch.c:215      LDI16 RP0,2
.org 0x5079
    ADD16 RP0,RP3 ; launch.c:216      ADD16 RP0,RP3
.org 0x507B
    LDI16 RP1,0x001D ; launch.c:217      LDI16 RP1,29
.org 0x507F
    ADD16 RP1,RP3 ; launch.c:218      ADD16 RP1,RP3
.org 0x5081
    CALL 0x5909 ; launch.c:219      CALL __os_copy4
.org 0x5084
    MOV16 RP0,RP1 ; launch.c:220      MOV16 RP0,RP1
.org 0x5086
    LDI16 RP2,0x01FF ; launch.c:221      LDI16 RP2,511
.org 0x508A
    LDXI16 RP1,[RP0+0] ; launch.c:222      LDXI16 RP1,[RP0+0]
.org 0x508D
    ADD16 RP1,RP2 ; launch.c:223      ADD16 RP1,RP2
.org 0x508F
    STXI16 [RP0+0],RP1 ; launch.c:224      STXI16 [RP0+0],RP1
.org 0x5092
    LDI16 RP2,0x0000 ; launch.c:225      LDI16 RP2,0
.org 0x5096
    LDXI16 RP1,[RP0+2] ; launch.c:226      LDXI16 RP1,[RP0+2]
.org 0x5099
    ADC16 RP1,RP2 ; launch.c:227      ADC16 RP1,RP2
.org 0x509B
    STXI16 [RP0+2],RP1 ; launch.c:228      STXI16 [RP0+2],RP1
.org 0x509E
    LDI R5,0x00 ; launch.c:229      LDI R5,0
.org 0x50A1
    LDXI R4,[RP0+1] ; launch.c:230      LDXI R4,[RP0+1]
.org 0x50A4
    STXI [RP0+0],R4 ; launch.c:231      STXI [RP0+0],R4
.org 0x50A7
    LDXI R4,[RP0+2] ; launch.c:232      LDXI R4,[RP0+2]
.org 0x50AA
    STXI [RP0+1],R4 ; launch.c:233      STXI [RP0+1],R4
.org 0x50AD
    LDXI R4,[RP0+3] ; launch.c:234      LDXI R4,[RP0+3]
.org 0x50B0
    STXI [RP0+2],R4 ; launch.c:235      STXI [RP0+2],R4
.org 0x50B3
    STXI [RP0+3],R5 ; launch.c:236      STXI [RP0+3],R5
.org 0x50B6
    LDXI R4,[RP0+3] ; launch.c:237      LDXI R4,[RP0+3]
.org 0x50B9
    SHR R4 ; launch.c:238      SHR R4
.org 0x50BB
    STXI [RP0+3],R4 ; launch.c:239      STXI [RP0+3],R4
.org 0x50BE
    LDXI R4,[RP0+2] ; launch.c:240      LDXI R4,[RP0+2]
.org 0x50C1
    RCR R4 ; launch.c:241      RCR R4
.org 0x50C3
    STXI [RP0+2],R4 ; launch.c:242      STXI [RP0+2],R4
.org 0x50C6
    LDXI R4,[RP0+1] ; launch.c:243      LDXI R4,[RP0+1]
.org 0x50C9
    RCR R4 ; launch.c:244      RCR R4
.org 0x50CB
    STXI [RP0+1],R4 ; launch.c:245      STXI [RP0+1],R4
.org 0x50CE
    LDXI R4,[RP0+0] ; launch.c:246      LDXI R4,[RP0+0]
.org 0x50D1
    RCR R4 ; launch.c:247      RCR R4
.org 0x50D3
    STXI [RP0+0],R4 ; launch.c:248      STXI [RP0+0],R4
.org 0x50D6
    LDX16 RP0,[RP0] ; launch.c:249      LDX16 RP0,[RP0]
.org 0x50D8
    PUSH16 RP0 ; launch.c:250      PUSH16 RP0
.org 0x50DA
    CALL 0x4AED ; launch.c:251      CALL c_696E6465785F66696C65
.org 0x50DD
    ADJSP +6 ; launch.c:252      ADJSP +6
.org 0x50DF
    STXI16 [RP3+10],RP0 ; launch.c:253      STXI16 [RP3+10],RP0
.org 0x50E2
    LDXI16 RP0,[RP3+10] ; launch.c:254      LDXI16 RP0,[RP3+10]
.org 0x50E5
    OR R0,R1 ; launch.c:255      OR R0,R1
.org 0x50E7
    BEQ +6 ; launch.c:256      BEQ L_31
.org 0x50E9
    LDXI16 RP0,[RP3+10] ; launch.c:258      LDXI16 RP0,[RP3+10]
.org 0x50EC
    JMP 0x56AE ; launch.c:259      JMP L_1
.org 0x50EF
    LDI16 RP0,0x0000 ; launch.c:262      LDI16 RP0,0x0000
.org 0x50F3
    MOV16 RP2,RP0 ; launch.c:263      MOV16 RP2,RP0
.org 0x50F5
    LDI16 RP0,0x0019 ; launch.c:264      LDI16 RP0,25
.org 0x50F9
    ADD16 RP0,RP3 ; launch.c:265      ADD16 RP0,RP3
.org 0x50FB
    STX16 [RP0],RP2 ; launch.c:266      STX16 [RP0],RP2
.org 0x50FD
    LDI16 RP1,0x0000 ; launch.c:267      LDI16 RP1,0
.org 0x5101
    TEST R5,R5 ; launch.c:268      TEST R5,R5
.org 0x5103
    BPL +4 ; launch.c:269      BPL +4
.org 0x5105
    LDI16 RP1,0xFFFF ; launch.c:270      LDI16 RP1,65535
.org 0x5109
    STXI16 [RP0+2],RP1 ; launch.c:271      STXI16 [RP0+2],RP1
.org 0x510C
    LDXI16 RP1,[RP0+0] ; launch.c:272      LDXI16 RP1,[RP0+0]
.org 0x510F
    PUSH16 RP1 ; launch.c:273      PUSH16 RP1
.org 0x5111
    LDXI16 RP1,[RP0+2] ; launch.c:274      LDXI16 RP1,[RP0+2]
.org 0x5114
    PUSH16 RP1 ; launch.c:275      PUSH16 RP1
.org 0x5116
    LDI16 RP0,0x8022 ; launch.c:276      LDI16 RP0,c_736563746F72
.org 0x511A
    PUSH16 RP0 ; launch.c:277      PUSH16 RP0
.org 0x511C
    LDI16 RP0,0x0010 ; launch.c:278      LDI16 RP0,0x0010
.org 0x5120
    PUSH16 RP0 ; launch.c:279      PUSH16 RP0
.org 0x5122
    CALL 0x4CE4 ; launch.c:280      CALL c_696E64657865645F72656164
.org 0x5125
    ADJSP +8 ; launch.c:281      ADJSP +8
.org 0x5127
    STXI16 [RP3+10],RP0 ; launch.c:282      STXI16 [RP3+10],RP0
.org 0x512A
    LDXI16 RP0,[RP3+10] ; launch.c:283      LDXI16 RP0,[RP3+10]
.org 0x512D
    OR R0,R1 ; launch.c:284      OR R0,R1
.org 0x512F
    BEQ +6 ; launch.c:285      BEQ L_33
.org 0x5131
    LDXI16 RP0,[RP3+10] ; launch.c:287      LDXI16 RP0,[RP3+10]
.org 0x5134
    JMP 0x56AE ; launch.c:288      JMP L_1
.org 0x5137
    LDI16 RP0,0x8022 ; launch.c:291      LDI16 RP0,c_736563746F72
.org 0x513B
    PUSH16 RP0 ; launch.c:292      PUSH16 RP0
.org 0x513D
    LDI16 RP0,0x5916 ; launch.c:293      LDI16 RP0,str_0
.org 0x5141
    PUSH16 RP0 ; launch.c:294      PUSH16 RP0
.org 0x5143
    LDI16 RP0,0x0003 ; launch.c:295      LDI16 RP0,0x0003
.org 0x5147
    PUSH16 RP0 ; launch.c:296      PUSH16 RP0
.org 0x5149
    CALL 0x2FA6 ; launch.c:297      CALL c_657175616C
.org 0x514C
    ADJSP +6 ; launch.c:298      ADJSP +6
.org 0x514E
    OR R0,R1 ; launch.c:299      OR R0,R1
.org 0x5150
    LDI16 RP0,0x0000 ; launch.c:300      LDI16 RP0,0
.org 0x5154
    BNE +2 ; launch.c:301      BNE +2
.org 0x5156
    INC16 RP0 ; launch.c:302      INC16 RP0
.org 0x5158
    OR R0,R1 ; launch.c:303      OR R0,R1
.org 0x515A
    BNE +43 ; launch.c:304      BNE L_41
.org 0x515C
    LDI16 RP0,0x8022 ; launch.c:306      LDI16 RP0,c_736563746F72
.org 0x5160
    LDI16 RP1,0x0005 ; launch.c:307      LDI16 RP1,0x0005
.org 0x5164
    ADD16 RP0,RP1 ; launch.c:308      ADD16 RP0,RP1
.org 0x5166
    LDX R0,[RP0] ; launch.c:309      LDX R0,[RP0]
.org 0x5168
    LDI R1,0x00 ; launch.c:310      LDI R1,0
.org 0x516B
    LDI16 RP1,0x0001 ; launch.c:311      LDI16 RP1,0x0001
.org 0x516F
    CMP16 RP0,RP1 ; launch.c:312      CMP16 RP0,RP1
.org 0x5171
    LDI16 RP0,0x0001 ; launch.c:313      LDI16 RP0,1
.org 0x5175
    BNE +4 ; launch.c:314      BNE +4
.org 0x5177
    LDI16 RP0,0x0000 ; launch.c:315      LDI16 RP0,0
.org 0x517B
    OR R0,R1 ; launch.c:316      OR R0,R1
.org 0x517D
    LDI16 RP0,0x0000 ; launch.c:317      LDI16 RP0,0
.org 0x5181
    BEQ +2 ; launch.c:318      BEQ +2
.org 0x5183
    INC16 RP0 ; launch.c:319      INC16 RP0
.org 0x5185
    JR +4 ; launch.c:320      JR L_42
.org 0x5187
    LDI16 RP0,0x0001 ; launch.c:322      LDI16 RP0,1
.org 0x518B
    OR R0,R1 ; launch.c:324      OR R0,R1
.org 0x518D
    BNE +45 ; launch.c:325      BNE L_39
.org 0x518F
    LDI16 RP0,0x8022 ; launch.c:327      LDI16 RP0,c_736563746F72
.org 0x5193
    LDI16 RP1,0x000A ; launch.c:328      LDI16 RP1,0x000A
.org 0x5197
    ADD16 RP0,RP1 ; launch.c:329      ADD16 RP0,RP1
.org 0x5199
    PUSH16 RP0 ; launch.c:330      PUSH16 RP0
.org 0x519B
    CALL 0x2DEF ; launch.c:331      CALL c_6765743136
.org 0x519E
    ADJSP +2 ; launch.c:332      ADJSP +2
.org 0x51A0
    LDI16 RP1,0x1000 ; launch.c:333      LDI16 RP1,0x1000
.org 0x51A4
    CMP16 RP0,RP1 ; launch.c:334      CMP16 RP0,RP1
.org 0x51A6
    LDI16 RP0,0x0001 ; launch.c:335      LDI16 RP0,1
.org 0x51AA
    BNE +4 ; launch.c:336      BNE +4
.org 0x51AC
    LDI16 RP0,0x0000 ; launch.c:337      LDI16 RP0,0
.org 0x51B0
    OR R0,R1 ; launch.c:338      OR R0,R1
.org 0x51B2
    LDI16 RP0,0x0000 ; launch.c:339      LDI16 RP0,0
.org 0x51B6
    BEQ +2 ; launch.c:340      BEQ +2
.org 0x51B8
    INC16 RP0 ; launch.c:341      INC16 RP0
.org 0x51BA
    JR +4 ; launch.c:342      JR L_40
.org 0x51BC
    LDI16 RP0,0x0001 ; launch.c:344      LDI16 RP0,1
.org 0x51C0
    OR R0,R1 ; launch.c:346      OR R0,R1
.org 0x51C2
    BNE +29 ; launch.c:347      BNE L_37
.org 0x51C4
    LDI16 RP0,0x8022 ; launch.c:349      LDI16 RP0,c_736563746F72
.org 0x51C8
    LDI16 RP1,0x000E ; launch.c:350      LDI16 RP1,0x000E
.org 0x51CC
    ADD16 RP0,RP1 ; launch.c:351      ADD16 RP0,RP1
.org 0x51CE
    PUSH16 RP0 ; launch.c:352      PUSH16 RP0
.org 0x51D0
    CALL 0x2DEF ; launch.c:353      CALL c_6765743136
.org 0x51D3
    ADJSP +2 ; launch.c:354      ADJSP +2
.org 0x51D5
    OR R0,R1 ; launch.c:355      OR R0,R1
.org 0x51D7
    LDI16 RP0,0x0000 ; launch.c:356      LDI16 RP0,0
.org 0x51DB
    BEQ +2 ; launch.c:357      BEQ +2
.org 0x51DD
    INC16 RP0 ; launch.c:358      INC16 RP0
.org 0x51DF
    JR +4 ; launch.c:359      JR L_38
.org 0x51E1
    LDI16 RP0,0x0001 ; launch.c:361      LDI16 RP0,1
.org 0x51E5
    OR R0,R1 ; launch.c:363      OR R0,R1
.org 0x51E7
    BEQ +7 ; launch.c:364      BEQ L_35
.org 0x51E9
    LDI16 RP0,0x7201 ; launch.c:366      LDI16 RP0,0x7201
.org 0x51ED
    JMP 0x56AE ; launch.c:367      JMP L_1
.org 0x51F0
    LDI16 RP0,0x8022 ; launch.c:370      LDI16 RP0,c_736563746F72
.org 0x51F4
    LDI16 RP1,0x0007 ; launch.c:371      LDI16 RP1,0x0007
.org 0x51F8
    ADD16 RP0,RP1 ; launch.c:372      ADD16 RP0,RP1
.org 0x51FA
    LDX R0,[RP0] ; launch.c:373      LDX R0,[RP0]
.org 0x51FC
    LDI R1,0x00 ; launch.c:374      LDI R1,0
.org 0x51FF
    LDI R1,0x00 ; launch.c:375      LDI R1,0
.org 0x5202
    STXI [RP3+22],R0 ; launch.c:376      STXI [RP3+22],R0
.org 0x5205
    LDI16 RP0,0x8022 ; launch.c:377      LDI16 RP0,c_736563746F72
.org 0x5209
    LDI16 RP1,0x0008 ; launch.c:378      LDI16 RP1,0x0008
.org 0x520D
    ADD16 RP0,RP1 ; launch.c:379      ADD16 RP0,RP1
.org 0x520F
    PUSH16 RP0 ; launch.c:380      PUSH16 RP0
.org 0x5211
    CALL 0x2DEF ; launch.c:381      CALL c_6765743136
.org 0x5214
    ADJSP +2 ; launch.c:382      ADJSP +2
.org 0x5216
    STXI16 [RP3+12],RP0 ; launch.c:383      STXI16 [RP3+12],RP0
.org 0x5219
    LDI16 RP0,0x8022 ; launch.c:384      LDI16 RP0,c_736563746F72
.org 0x521D
    LDI16 RP1,0x000C ; launch.c:385      LDI16 RP1,0x000C
.org 0x5221
    ADD16 RP0,RP1 ; launch.c:386      ADD16 RP0,RP1
.org 0x5223
    PUSH16 RP0 ; launch.c:387      PUSH16 RP0
.org 0x5225
    CALL 0x2DEF ; launch.c:388      CALL c_6765743136
.org 0x5228
    ADJSP +2 ; launch.c:389      ADJSP +2
.org 0x522A
    STXI16 [RP3+14],RP0 ; launch.c:390      STXI16 [RP3+14],RP0
.org 0x522D
    LDI16 RP0,0x8022 ; launch.c:392      LDI16 RP0,c_736563746F72
.org 0x5231
    LDI16 RP1,0x0003 ; launch.c:393      LDI16 RP1,0x0003
.org 0x5235
    ADD16 RP0,RP1 ; launch.c:394      ADD16 RP0,RP1
.org 0x5237
    LDX R0,[RP0] ; launch.c:395      LDX R0,[RP0]
.org 0x5239
    LDI R1,0x00 ; launch.c:396      LDI R1,0
.org 0x523C
    LDI16 RP1,0x0031 ; launch.c:397      LDI16 RP1,0x0031
.org 0x5240
    CMP16 RP0,RP1 ; launch.c:398      CMP16 RP0,RP1
.org 0x5242
    BNE +43 ; launch.c:399      BNE L_49
.org 0x5244
    LDI16 RP0,0x8022 ; launch.c:401      LDI16 RP0,c_736563746F72
.org 0x5248
    LDI16 RP1,0x0004 ; launch.c:402      LDI16 RP1,0x0004
.org 0x524C
    ADD16 RP0,RP1 ; launch.c:403      ADD16 RP0,RP1
.org 0x524E
    LDX R0,[RP0] ; launch.c:404      LDX R0,[RP0]
.org 0x5250
    LDI R1,0x00 ; launch.c:405      LDI R1,0
.org 0x5253
    LDI16 RP1,0x0001 ; launch.c:406      LDI16 RP1,0x0001
.org 0x5257
    CMP16 RP0,RP1 ; launch.c:407      CMP16 RP0,RP1
.org 0x5259
    LDI16 RP0,0x0001 ; launch.c:408      LDI16 RP0,1
.org 0x525D
    BEQ +4 ; launch.c:409      BEQ +4
.org 0x525F
    LDI16 RP0,0x0000 ; launch.c:410      LDI16 RP0,0
.org 0x5263
    OR R0,R1 ; launch.c:411      OR R0,R1
.org 0x5265
    LDI16 RP0,0x0000 ; launch.c:412      LDI16 RP0,0
.org 0x5269
    BEQ +2 ; launch.c:413      BEQ +2
.org 0x526B
    INC16 RP0 ; launch.c:414      INC16 RP0
.org 0x526D
    JR +4 ; launch.c:415      JR L_50
.org 0x526F
    LDI16 RP0,0x0000 ; launch.c:417      LDI16 RP0,0
.org 0x5273
    OR R0,R1 ; launch.c:419      OR R0,R1
.org 0x5275
    BEQ +43 ; launch.c:420      BEQ L_47
.org 0x5277
    LDI16 RP0,0x8022 ; launch.c:422      LDI16 RP0,c_736563746F72
.org 0x527B
    LDI16 RP1,0x0006 ; launch.c:423      LDI16 RP1,0x0006
.org 0x527F
    ADD16 RP0,RP1 ; launch.c:424      ADD16 RP0,RP1
.org 0x5281
    LDX R0,[RP0] ; launch.c:425      LDX R0,[RP0]
.org 0x5283
    LDI R1,0x00 ; launch.c:426      LDI R1,0
.org 0x5286
    LDI16 RP1,0x0001 ; launch.c:427      LDI16 RP1,0x0001
.org 0x528A
    CMP16 RP0,RP1 ; launch.c:428      CMP16 RP0,RP1
.org 0x528C
    LDI16 RP0,0x0001 ; launch.c:429      LDI16 RP0,1
.org 0x5290
    BLE +4 ; launch.c:430      BLE +4
.org 0x5292
    LDI16 RP0,0x0000 ; launch.c:431      LDI16 RP0,0
.org 0x5296
    OR R0,R1 ; launch.c:432      OR R0,R1
.org 0x5298
    LDI16 RP0,0x0000 ; launch.c:433      LDI16 RP0,0
.org 0x529C
    BEQ +2 ; launch.c:434      BEQ +2
.org 0x529E
    INC16 RP0 ; launch.c:435      INC16 RP0
.org 0x52A0
    JR +4 ; launch.c:436      JR L_48
.org 0x52A2
    LDI16 RP0,0x0000 ; launch.c:438      LDI16 RP0,0
.org 0x52A6
    OR R0,R1 ; launch.c:440      OR R0,R1
.org 0x52A8
    BEQ +28 ; launch.c:441      BEQ L_45
.org 0x52AA
    LDXI R0,[RP3+22] ; launch.c:443      LDXI R0,[RP3+22]
.org 0x52AD
    LDI R1,0x00 ; launch.c:444      LDI R1,0
.org 0x52B0
    OR R0,R1 ; launch.c:445      OR R0,R1
.org 0x52B2
    LDI16 RP0,0x0000 ; launch.c:446      LDI16 RP0,0
.org 0x52B6
    BNE +2 ; launch.c:447      BNE +2
.org 0x52B8
    INC16 RP0 ; launch.c:448      INC16 RP0
.org 0x52BA
    OR R0,R1 ; launch.c:449      OR R0,R1
.org 0x52BC
    LDI16 RP0,0x0000 ; launch.c:450      LDI16 RP0,0
.org 0x52C0
    BEQ +2 ; launch.c:451      BEQ +2
.org 0x52C2
    INC16 RP0 ; launch.c:452      INC16 RP0
.org 0x52C4
    JR +4 ; launch.c:453      JR L_46
.org 0x52C6
    LDI16 RP0,0x0000 ; launch.c:455      LDI16 RP0,0
.org 0x52CA
    OR R0,R1 ; launch.c:457      OR R0,R1
.org 0x52CC
    BEQ +3 ; launch.c:458      BEQ L_43
.org 0x52CE
    JMP 0x53D2 ; launch.c:461      JMP L_44
.org 0x52D1
    LDI16 RP0,0x8022 ; launch.c:464      LDI16 RP0,c_736563746F72
.org 0x52D5
    LDI16 RP1,0x0003 ; launch.c:465      LDI16 RP1,0x0003
.org 0x52D9
    ADD16 RP0,RP1 ; launch.c:466      ADD16 RP0,RP1
.org 0x52DB
    LDX R0,[RP0] ; launch.c:467      LDX R0,[RP0]
.org 0x52DD
    LDI R1,0x00 ; launch.c:468      LDI R1,0
.org 0x52E0
    LDI16 RP1,0x0032 ; launch.c:469      LDI16 RP1,0x0032
.org 0x52E4
    CMP16 RP0,RP1 ; launch.c:470      CMP16 RP0,RP1
.org 0x52E6
    BNE +43 ; launch.c:471      BNE L_62
.org 0x52E8
    LDI16 RP0,0x8022 ; launch.c:473      LDI16 RP0,c_736563746F72
.org 0x52EC
    LDI16 RP1,0x0004 ; launch.c:474      LDI16 RP1,0x0004
.org 0x52F0
    ADD16 RP0,RP1 ; launch.c:475      ADD16 RP0,RP1
.org 0x52F2
    LDX R0,[RP0] ; launch.c:476      LDX R0,[RP0]
.org 0x52F4
    LDI R1,0x00 ; launch.c:477      LDI R1,0
.org 0x52F7
    LDI16 RP1,0x0002 ; launch.c:478      LDI16 RP1,0x0002
.org 0x52FB
    CMP16 RP0,RP1 ; launch.c:479      CMP16 RP0,RP1
.org 0x52FD
    LDI16 RP0,0x0001 ; launch.c:480      LDI16 RP0,1
.org 0x5301
    BEQ +4 ; launch.c:481      BEQ +4
.org 0x5303
    LDI16 RP0,0x0000 ; launch.c:482      LDI16 RP0,0
.org 0x5307
    OR R0,R1 ; launch.c:483      OR R0,R1
.org 0x5309
    LDI16 RP0,0x0000 ; launch.c:484      LDI16 RP0,0
.org 0x530D
    BEQ +2 ; launch.c:485      BEQ +2
.org 0x530F
    INC16 RP0 ; launch.c:486      INC16 RP0
.org 0x5311
    JR +4 ; launch.c:487      JR L_63
.org 0x5313
    LDI16 RP0,0x0000 ; launch.c:489      LDI16 RP0,0
.org 0x5317
    OR R0,R1 ; launch.c:491      OR R0,R1
.org 0x5319
    BEQ +43 ; launch.c:492      BEQ L_60
.org 0x531B
    LDI16 RP0,0x8022 ; launch.c:494      LDI16 RP0,c_736563746F72
.org 0x531F
    LDI16 RP1,0x0006 ; launch.c:495      LDI16 RP1,0x0006
.org 0x5323
    ADD16 RP0,RP1 ; launch.c:496      ADD16 RP0,RP1
.org 0x5325
    LDX R0,[RP0] ; launch.c:497      LDX R0,[RP0]
.org 0x5327
    LDI R1,0x00 ; launch.c:498      LDI R1,0
.org 0x532A
    LDI16 RP1,0x0003 ; launch.c:499      LDI16 RP1,0x0003
.org 0x532E
    CMP16 RP0,RP1 ; launch.c:500      CMP16 RP0,RP1
.org 0x5330
    LDI16 RP0,0x0001 ; launch.c:501      LDI16 RP0,1
.org 0x5334
    BEQ +4 ; launch.c:502      BEQ +4
.org 0x5336
    LDI16 RP0,0x0000 ; launch.c:503      LDI16 RP0,0
.org 0x533A
    OR R0,R1 ; launch.c:504      OR R0,R1
.org 0x533C
    LDI16 RP0,0x0000 ; launch.c:505      LDI16 RP0,0
.org 0x5340
    BEQ +2 ; launch.c:506      BEQ +2
.org 0x5342
    INC16 RP0 ; launch.c:507      INC16 RP0
.org 0x5344
    JR +4 ; launch.c:508      JR L_61
.org 0x5346
    LDI16 RP0,0x0000 ; launch.c:510      LDI16 RP0,0
.org 0x534A
    OR R0,R1 ; launch.c:512      OR R0,R1
.org 0x534C
    BEQ +34 ; launch.c:513      BEQ L_58
.org 0x534E
    LDXI R0,[RP3+22] ; launch.c:515      LDXI R0,[RP3+22]
.org 0x5351
    LDI R1,0x00 ; launch.c:516      LDI R1,0
.org 0x5354
    LDI16 RP1,0x0001 ; launch.c:517      LDI16 RP1,0x0001
.org 0x5358
    CMP16 RP0,RP1 ; launch.c:518      CMP16 RP0,RP1
.org 0x535A
    LDI16 RP0,0x0001 ; launch.c:519      LDI16 RP0,1
.org 0x535E
    BGE +4 ; launch.c:520      BGE +4
.org 0x5360
    LDI16 RP0,0x0000 ; launch.c:521      LDI16 RP0,0
.org 0x5364
    OR R0,R1 ; launch.c:522      OR R0,R1
.org 0x5366
    LDI16 RP0,0x0000 ; launch.c:523      LDI16 RP0,0
.org 0x536A
    BEQ +2 ; launch.c:524      BEQ +2
.org 0x536C
    INC16 RP0 ; launch.c:525      INC16 RP0
.org 0x536E
    JR +4 ; launch.c:526      JR L_59
.org 0x5370
    LDI16 RP0,0x0000 ; launch.c:528      LDI16 RP0,0
.org 0x5374
    OR R0,R1 ; launch.c:530      OR R0,R1
.org 0x5376
    BEQ +34 ; launch.c:531      BEQ L_56
.org 0x5378
    LDXI R0,[RP3+22] ; launch.c:533      LDXI R0,[RP3+22]
.org 0x537B
    LDI R1,0x00 ; launch.c:534      LDI R1,0
.org 0x537E
    LDI16 RP1,0x0008 ; launch.c:535      LDI16 RP1,0x0008
.org 0x5382
    CMP16 RP0,RP1 ; launch.c:536      CMP16 RP0,RP1
.org 0x5384
    LDI16 RP0,0x0001 ; launch.c:537      LDI16 RP0,1
.org 0x5388
    BLE +4 ; launch.c:538      BLE +4
.org 0x538A
    LDI16 RP0,0x0000 ; launch.c:539      LDI16 RP0,0
.org 0x538E
    OR R0,R1 ; launch.c:540      OR R0,R1
.org 0x5390
    LDI16 RP0,0x0000 ; launch.c:541      LDI16 RP0,0
.org 0x5394
    BEQ +2 ; launch.c:542      BEQ +2
.org 0x5396
    INC16 RP0 ; launch.c:543      INC16 RP0
.org 0x5398
    JR +4 ; launch.c:544      JR L_57
.org 0x539A
    LDI16 RP0,0x0000 ; launch.c:546      LDI16 RP0,0
.org 0x539E
    OR R0,R1 ; launch.c:548      OR R0,R1
.org 0x53A0
    BEQ +31 ; launch.c:549      BEQ L_54
.org 0x53A2
    CALL 0x0F88 ; launch.c:551      CALL c_61686E385F62696F735F76657273696F6E
.org 0x53A5
    LDI16 RP1,0x0103 ; launch.c:552      LDI16 RP1,0x0103
.org 0x53A9
    CMP16 RP0,RP1 ; launch.c:553      CMP16 RP0,RP1
.org 0x53AB
    LDI16 RP0,0x0001 ; launch.c:554      LDI16 RP0,1
.org 0x53AF
    BHS +4 ; launch.c:555      BHS +4
.org 0x53B1
    LDI16 RP0,0x0000 ; launch.c:556      LDI16 RP0,0
.org 0x53B5
    OR R0,R1 ; launch.c:557      OR R0,R1
.org 0x53B7
    LDI16 RP0,0x0000 ; launch.c:558      LDI16 RP0,0
.org 0x53BB
    BEQ +2 ; launch.c:559      BEQ +2
.org 0x53BD
    INC16 RP0 ; launch.c:560      INC16 RP0
.org 0x53BF
    JR +4 ; launch.c:561      JR L_55
.org 0x53C1
    LDI16 RP0,0x0000 ; launch.c:563      LDI16 RP0,0
.org 0x53C5
    OR R0,R1 ; launch.c:565      OR R0,R1
.org 0x53C7
    BEQ +2 ; launch.c:566      BEQ L_52
.org 0x53C9
    JR +7 ; launch.c:569      JR L_53
.org 0x53CB
    LDI16 RP0,0x7201 ; launch.c:572      LDI16 RP0,0x7201
.org 0x53CF
    JMP 0x56AE ; launch.c:573      JMP L_1
.org 0x53D2
    LDXI16 RP0,[RP3+12] ; launch.c:577      LDXI16 RP0,[RP3+12]
.org 0x53D5
    OR R0,R1 ; launch.c:578      OR R0,R1
.org 0x53D7
    LDI16 RP0,0x0000 ; launch.c:579      LDI16 RP0,0
.org 0x53DB
    BNE +2 ; launch.c:580      BNE +2
.org 0x53DD
    INC16 RP0 ; launch.c:581      INC16 RP0
.org 0x53DF
    OR R0,R1 ; launch.c:582      OR R0,R1
.org 0x53E1
    BNE +31 ; launch.c:583      BNE L_69
.org 0x53E3
    LDXI16 RP0,[RP3+12] ; launch.c:585      LDXI16 RP0,[RP3+12]
.org 0x53E6
    LDI16 RP1,0x7000 ; launch.c:586      LDI16 RP1,0x7000
.org 0x53EA
    CMP16 RP0,RP1 ; launch.c:587      CMP16 RP0,RP1
.org 0x53EC
    LDI16 RP0,0x0001 ; launch.c:588      LDI16 RP0,1
.org 0x53F0
    BHI +4 ; launch.c:589      BHI +4
.org 0x53F2
    LDI16 RP0,0x0000 ; launch.c:590      LDI16 RP0,0
.org 0x53F6
    OR R0,R1 ; launch.c:591      OR R0,R1
.org 0x53F8
    LDI16 RP0,0x0000 ; launch.c:592      LDI16 RP0,0
.org 0x53FC
    BEQ +2 ; launch.c:593      BEQ +2
.org 0x53FE
    INC16 RP0 ; launch.c:594      INC16 RP0
.org 0x5400
    JR +4 ; launch.c:595      JR L_70
.org 0x5402
    LDI16 RP0,0x0001 ; launch.c:597      LDI16 RP0,1
.org 0x5406
    OR R0,R1 ; launch.c:599      OR R0,R1
.org 0x5408
    BEQ +3 ; launch.c:600      BEQ +3
.org 0x540A
    JMP 0x54EE ; launch.c:601      JMP L_67
.org 0x540D
    LDI16 RP0,0x0002 ; launch.c:602      LDI16 RP0,2
.org 0x5411
    ADD16 RP0,RP3 ; launch.c:603      ADD16 RP0,RP3
.org 0x5413
    LDI16 RP1,0x0019 ; launch.c:604      LDI16 RP1,25
.org 0x5417
    ADD16 RP1,RP3 ; launch.c:605      ADD16 RP1,RP3
.org 0x5419
    CALL 0x5909 ; launch.c:606      CALL __os_copy4
.org 0x541C
    MOV16 RP0,RP1 ; launch.c:607      MOV16 RP0,RP1
.org 0x541E
    PUSH16 RP0 ; launch.c:608      PUSH16 RP0
.org 0x5420
    LDXI16 RP0,[RP3+12] ; launch.c:609      LDXI16 RP0,[RP3+12]
.org 0x5423
    MOV16 RP2,RP0 ; launch.c:610      MOV16 RP2,RP0
.org 0x5425
    LDI16 RP0,0x001D ; launch.c:611      LDI16 RP0,29
.org 0x5429
    ADD16 RP0,RP3 ; launch.c:612      ADD16 RP0,RP3
.org 0x542B
    STX16 [RP0],RP2 ; launch.c:613      STX16 [RP0],RP2
.org 0x542D
    LDI16 RP1,0x0000 ; launch.c:614      LDI16 RP1,0
.org 0x5431
    STXI16 [RP0+2],RP1 ; launch.c:615      STXI16 [RP0+2],RP1
.org 0x5434
    LDI16 RP2,0x0010 ; launch.c:616      LDI16 RP2,16
.org 0x5438
    LDXI16 RP1,[RP0+0] ; launch.c:617      LDXI16 RP1,[RP0+0]
.org 0x543B
    ADD16 RP1,RP2 ; launch.c:618      ADD16 RP1,RP2
.org 0x543D
    STXI16 [RP0+0],RP1 ; launch.c:619      STXI16 [RP0+0],RP1
.org 0x5440
    LDI16 RP2,0x0000 ; launch.c:620      LDI16 RP2,0
.org 0x5444
    LDXI16 RP1,[RP0+2] ; launch.c:621      LDXI16 RP1,[RP0+2]
.org 0x5447
    ADC16 RP1,RP2 ; launch.c:622      ADC16 RP1,RP2
.org 0x5449
    STXI16 [RP0+2],RP1 ; launch.c:623      STXI16 [RP0+2],RP1
.org 0x544C
    PUSH16 RP0 ; launch.c:624      PUSH16 RP0
.org 0x544E
    LDXI R0,[RP3+22] ; launch.c:625      LDXI R0,[RP3+22]
.org 0x5451
    LDI R1,0x00 ; launch.c:626      LDI R1,0
.org 0x5454
    MOV16 RP2,RP0 ; launch.c:627      MOV16 RP2,RP0
.org 0x5456
    LDI16 RP0,0x0021 ; launch.c:628      LDI16 RP0,33
.org 0x545A
    ADD16 RP0,RP3 ; launch.c:629      ADD16 RP0,RP3
.org 0x545C
    STX16 [RP0],RP2 ; launch.c:630      STX16 [RP0],RP2
.org 0x545E
    LDI16 RP1,0x0000 ; launch.c:631      LDI16 RP1,0
.org 0x5462
    STXI16 [RP0+2],RP1 ; launch.c:632      STXI16 [RP0+2],RP1
.org 0x5465
    PUSH16 RP0 ; launch.c:633      PUSH16 RP0
.org 0x5467
    LDI16 RP0,0x0025 ; launch.c:634      LDI16 RP0,37
.org 0x546B
    ADD16 RP0,RP3 ; launch.c:635      ADD16 RP0,RP3
.org 0x546D
    LDI16 RP1,0x1002 ; launch.c:636      LDI16 RP1,0x1002
.org 0x5471
    STXI16 [RP0+0],RP1 ; launch.c:637      STXI16 [RP0+0],RP1
.org 0x5474
    LDI16 RP1,0x0000 ; launch.c:638      LDI16 RP1,0x0000
.org 0x5478
    STXI16 [RP0+2],RP1 ; launch.c:639      STXI16 [RP0+2],RP1
.org 0x547B
    MOV16 RP1,RP0 ; launch.c:640      MOV16 RP1,RP0
.org 0x547D
    POP16 RP0 ; launch.c:641      POP16 RP0
.org 0x547F
    PUSH16 RP0 ; launch.c:642      PUSH16 RP0
.org 0x5481
    PUSH16 RP0 ; launch.c:643      PUSH16 RP0
.org 0x5483
    PUSH16 RP1 ; launch.c:644      PUSH16 RP1
.org 0x5485
    LDI16 RP0,0x0004 ; launch.c:645      LDI16 RP0,4
.org 0x5489
    PUSH16 RP0 ; launch.c:646      PUSH16 RP0
.org 0x548B
    CALL 0x6ED9 ; launch.c:647      CALL c_5F5F61686E385F776D756C
.org 0x548E
    ADJSP +6 ; launch.c:648      ADJSP +6
.org 0x5490
    POP16 RP0 ; launch.c:649      POP16 RP0
.org 0x5492
    MOV16 RP1,RP0 ; launch.c:650      MOV16 RP1,RP0
.org 0x5494
    POP16 RP0 ; launch.c:651      POP16 RP0
.org 0x5496
    PUSH16 RP3 ; launch.c:652      PUSH16 RP3
.org 0x5498
    LDXI16 RP2,[RP0+0] ; launch.c:653      LDXI16 RP2,[RP0+0]
.org 0x549B
    LDXI16 RP3,[RP1+0] ; launch.c:654      LDXI16 RP3,[RP1+0]
.org 0x549E
    ADD16 RP2,RP3 ; launch.c:655      ADD16 RP2,RP3
.org 0x54A0
    STXI16 [RP0+0],RP2 ; launch.c:656      STXI16 [RP0+0],RP2
.org 0x54A3
    LDXI16 RP2,[RP0+2] ; launch.c:657      LDXI16 RP2,[RP0+2]
.org 0x54A6
    LDXI16 RP3,[RP1+2] ; launch.c:658      LDXI16 RP3,[RP1+2]
.org 0x54A9
    ADC16 RP2,RP3 ; launch.c:659      ADC16 RP2,RP3
.org 0x54AB
    STXI16 [RP0+2],RP2 ; launch.c:660      STXI16 [RP0+2],RP2
.org 0x54AE
    POP16 RP3 ; launch.c:661      POP16 RP3
.org 0x54B0
    MOV16 RP1,RP0 ; launch.c:662      MOV16 RP1,RP0
.org 0x54B2
    POP16 RP0 ; launch.c:663      POP16 RP0
.org 0x54B4
    PUSH16 RP3 ; launch.c:664      PUSH16 RP3
.org 0x54B6
    LDXI16 RP2,[RP0+2] ; launch.c:665      LDXI16 RP2,[RP0+2]
.org 0x54B9
    LDXI16 RP3,[RP1+2] ; launch.c:666      LDXI16 RP3,[RP1+2]
.org 0x54BC
    CMP16 RP2,RP3 ; launch.c:667      CMP16 RP2,RP3
.org 0x54BE
    BLO +16 ; launch.c:668      BLO L_71
.org 0x54C0
    BNE +20 ; launch.c:669      BNE L_72
.org 0x54C2
    LDXI16 RP2,[RP0+0] ; launch.c:670      LDXI16 RP2,[RP0+0]
.org 0x54C5
    LDXI16 RP3,[RP1+0] ; launch.c:671      LDXI16 RP3,[RP1+0]
.org 0x54C8
    CMP16 RP2,RP3 ; launch.c:672      CMP16 RP2,RP3
.org 0x54CA
    BLO +4 ; launch.c:673      BLO L_71
.org 0x54CC
    BNE +8 ; launch.c:674      BNE L_72
.org 0x54CE
    JR +12 ; launch.c:675      JR L_73
.org 0x54D0
    LDI16 RP0,0x0001 ; launch.c:677      LDI16 RP0,1
.org 0x54D4
    JR +10 ; launch.c:678      JR L_74
.org 0x54D6
    LDI16 RP0,0x0001 ; launch.c:680      LDI16 RP0,1
.org 0x54DA
    JR +4 ; launch.c:681      JR L_74
.org 0x54DC
    LDI16 RP0,0x0000 ; launch.c:683      LDI16 RP0,0
.org 0x54E0
    POP16 RP3 ; launch.c:685      POP16 RP3
.org 0x54E2
    OR R0,R1 ; launch.c:686      OR R0,R1
.org 0x54E4
    LDI16 RP0,0x0000 ; launch.c:687      LDI16 RP0,0
.org 0x54E8
    BEQ +2 ; launch.c:688      BEQ +2
.org 0x54EA
    INC16 RP0 ; launch.c:689      INC16 RP0
.org 0x54EC
    JR +4 ; launch.c:690      JR L_68
.org 0x54EE
    LDI16 RP0,0x0001 ; launch.c:692      LDI16 RP0,1
.org 0x54F2
    OR R0,R1 ; launch.c:694      OR R0,R1
.org 0x54F4
    BEQ +7 ; launch.c:695      BEQ L_65
.org 0x54F6
    LDI16 RP0,0x7201 ; launch.c:697      LDI16 RP0,0x7201
.org 0x54FA
    JMP 0x56AE ; launch.c:698      JMP L_1
.org 0x54FD
    CALL 0x0FB2 ; launch.c:701      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x5500
    STXI16 [RP3+20],RP0 ; launch.c:702      STXI16 [RP3+20],RP0
.org 0x5503
    LDI16 RP0,0x0000 ; launch.c:704      LDI16 RP0,0x0000
.org 0x5507
    LDI R1,0x00 ; launch.c:705      LDI R1,0
.org 0x550A
    STXI [RP3+24],R0 ; launch.c:706      STXI [RP3+24],R0
.org 0x550D
    LDXI R0,[RP3+24] ; launch.c:708      LDXI R0,[RP3+24]
.org 0x5510
    LDI R1,0x00 ; launch.c:709      LDI R1,0
.org 0x5513
    LDI16 RP1,0x0002 ; launch.c:710      LDI16 RP1,0x0002
.org 0x5517
    CMP16 RP0,RP1 ; launch.c:711      CMP16 RP0,RP1
.org 0x5519
    BLT +3 ; launch.c:712      BLT +3
.org 0x551B
    JMP 0x5686 ; launch.c:713      JMP L_78
.org 0x551E
    LDI16 RP0,0x0010 ; launch.c:715      LDI16 RP0,0x0010
.org 0x5522
    PUSH16 RP0 ; launch.c:716      PUSH16 RP0
.org 0x5524
    LDXI16 RP0,[RP3+12] ; launch.c:717      LDXI16 RP0,[RP3+12]
.org 0x5527
    PUSH16 RP0 ; launch.c:718      PUSH16 RP0
.org 0x5529
    LDI16 RP0,0x0000 ; launch.c:719      LDI16 RP0,0x0000
.org 0x552D
    LDI R1,0x00 ; launch.c:720      LDI R1,0
.org 0x5530
    PUSH16 RP0 ; launch.c:721      PUSH16 RP0
.org 0x5532
    LDXI16 RP0,[RP3+14] ; launch.c:722      LDXI16 RP0,[RP3+14]
.org 0x5535
    PUSH16 RP0 ; launch.c:723      PUSH16 RP0
.org 0x5537
    LDXI R0,[RP3+24] ; launch.c:724      LDXI R0,[RP3+24]
.org 0x553A
    LDI R1,0x00 ; launch.c:725      LDI R1,0
.org 0x553D
    OR R0,R1 ; launch.c:726      OR R0,R1
.org 0x553F
    LDI16 RP0,0x0000 ; launch.c:727      LDI16 RP0,0
.org 0x5543
    BNE +2 ; launch.c:728      BNE +2
.org 0x5545
    INC16 RP0 ; launch.c:729      INC16 RP0
.org 0x5547
    LDI R1,0x00 ; launch.c:730      LDI R1,0
.org 0x554A
    PUSH16 RP0 ; launch.c:731      PUSH16 RP0
.org 0x554C
    CALL 0x578B ; launch.c:732      CALL fn_record_105
.org 0x554F
    ADJSP +10 ; launch.c:733      ADJSP +10
.org 0x5551
    STXI16 [RP3+10],RP0 ; launch.c:734      STXI16 [RP3+10],RP0
.org 0x5554
    LDXI16 RP0,[RP3+12] ; launch.c:735      LDXI16 RP0,[RP3+12]
.org 0x5557
    LDI16 RP1,0x0010 ; launch.c:736      LDI16 RP1,0x0010
.org 0x555B
    ADD16 RP0,RP1 ; launch.c:737      ADD16 RP0,RP1
.org 0x555D
    STXI16 [RP3+16],RP0 ; launch.c:738      STXI16 [RP3+16],RP0
.org 0x5560
    LDI16 RP0,0x0000 ; launch.c:740      LDI16 RP0,0x0000
.org 0x5564
    LDI R1,0x00 ; launch.c:741      LDI R1,0
.org 0x5567
    STXI [RP3+23],R0 ; launch.c:742      STXI [RP3+23],R0
.org 0x556A
    LDXI16 RP0,[RP3+10] ; launch.c:744      LDXI16 RP0,[RP3+10]
.org 0x556D
    OR R0,R1 ; launch.c:745      OR R0,R1
.org 0x556F
    LDI16 RP0,0x0000 ; launch.c:746      LDI16 RP0,0
.org 0x5573
    BNE +2 ; launch.c:747      BNE +2
.org 0x5575
    INC16 RP0 ; launch.c:748      INC16 RP0
.org 0x5577
    OR R0,R1 ; launch.c:749      OR R0,R1
.org 0x5579
    BEQ +36 ; launch.c:750      BEQ L_84
.org 0x557B
    LDXI R0,[RP3+23] ; launch.c:752      LDXI R0,[RP3+23]
.org 0x557E
    LDI R1,0x00 ; launch.c:753      LDI R1,0
.org 0x5581
    LDXI R2,[RP3+22] ; launch.c:754      LDXI R2,[RP3+22]
.org 0x5584
    LDI R3,0x00 ; launch.c:755      LDI R3,0
.org 0x5587
    CMP16 RP0,RP1 ; launch.c:756      CMP16 RP0,RP1
.org 0x5589
    LDI16 RP0,0x0001 ; launch.c:757      LDI16 RP0,1
.org 0x558D
    BLT +4 ; launch.c:758      BLT +4
.org 0x558F
    LDI16 RP0,0x0000 ; launch.c:759      LDI16 RP0,0
.org 0x5593
    OR R0,R1 ; launch.c:760      OR R0,R1
.org 0x5595
    LDI16 RP0,0x0000 ; launch.c:761      LDI16 RP0,0
.org 0x5599
    BEQ +2 ; launch.c:762      BEQ +2
.org 0x559B
    INC16 RP0 ; launch.c:763      INC16 RP0
.org 0x559D
    JR +4 ; launch.c:764      JR L_85
.org 0x559F
    LDI16 RP0,0x0000 ; launch.c:766      LDI16 RP0,0
.org 0x55A3
    OR R0,R1 ; launch.c:768      OR R0,R1
.org 0x55A5
    BNE +3 ; launch.c:769      BNE +3
.org 0x55A7
    JMP 0x5652 ; launch.c:770      JMP L_83
.org 0x55AA
    LDXI16 RP0,[RP3+16] ; launch.c:772      LDXI16 RP0,[RP3+16]
.org 0x55AD
    MOV16 RP2,RP0 ; launch.c:773      MOV16 RP2,RP0
.org 0x55AF
    LDI16 RP0,0x0019 ; launch.c:774      LDI16 RP0,25
.org 0x55B3
    ADD16 RP0,RP3 ; launch.c:775      ADD16 RP0,RP3
.org 0x55B5
    STX16 [RP0],RP2 ; launch.c:776      STX16 [RP0],RP2
.org 0x55B7
    LDI16 RP1,0x0000 ; launch.c:777      LDI16 RP1,0
.org 0x55BB
    STXI16 [RP0+2],RP1 ; launch.c:778      STXI16 [RP0+2],RP1
.org 0x55BE
    LDXI16 RP1,[RP0+0] ; launch.c:779      LDXI16 RP1,[RP0+0]
.org 0x55C1
    PUSH16 RP1 ; launch.c:780      PUSH16 RP1
.org 0x55C3
    LDXI16 RP1,[RP0+2] ; launch.c:781      LDXI16 RP1,[RP0+2]
.org 0x55C6
    PUSH16 RP1 ; launch.c:782      PUSH16 RP1
.org 0x55C8
    LDI16 RP0,0x8022 ; launch.c:783      LDI16 RP0,c_736563746F72
.org 0x55CC
    PUSH16 RP0 ; launch.c:784      PUSH16 RP0
.org 0x55CE
    LDI16 RP0,0x0002 ; launch.c:785      LDI16 RP0,0x0002
.org 0x55D2
    PUSH16 RP0 ; launch.c:786      PUSH16 RP0
.org 0x55D4
    CALL 0x4CE4 ; launch.c:787      CALL c_696E64657865645F72656164
.org 0x55D7
    ADJSP +8 ; launch.c:788      ADJSP +8
.org 0x55D9
    STXI16 [RP3+10],RP0 ; launch.c:789      STXI16 [RP3+10],RP0
.org 0x55DC
    LDXI16 RP0,[RP3+10] ; launch.c:790      LDXI16 RP0,[RP3+10]
.org 0x55DF
    OR R0,R1 ; launch.c:791      OR R0,R1
.org 0x55E1
    BEQ +2 ; launch.c:792      BEQ L_87
.org 0x55E3
    JR +109 ; launch.c:794      JR L_83
.org 0x55E5
    LDI16 RP0,0x8022 ; launch.c:796      LDI16 RP0,c_736563746F72
.org 0x55E9
    PUSH16 RP0 ; launch.c:797      PUSH16 RP0
.org 0x55EB
    CALL 0x2DEF ; launch.c:798      CALL c_6765743136
.org 0x55EE
    ADJSP +2 ; launch.c:799      ADJSP +2
.org 0x55F0
    STXI16 [RP3+18],RP0 ; launch.c:800      STXI16 [RP3+18],RP0
.org 0x55F3
    LDXI16 RP0,[RP3+16] ; launch.c:802      LDXI16 RP0,[RP3+16]
.org 0x55F6
    INC16 RP0 ; launch.c:803      INC16 RP0
.org 0x55F8
    INC16 RP0 ; launch.c:804      INC16 RP0
.org 0x55FA
    PUSH16 RP0 ; launch.c:805      PUSH16 RP0
.org 0x55FC
    LDI16 RP0,0x1000 ; launch.c:806      LDI16 RP0,0x1000
.org 0x5600
    PUSH16 RP0 ; launch.c:807      PUSH16 RP0
.org 0x5602
    LDI16 RP0,0x0070 ; launch.c:808      LDI16 RP0,0x0070
.org 0x5606
    LDXI R2,[RP3+23] ; launch.c:809      LDXI R2,[RP3+23]
.org 0x5609
    LDI R3,0x00 ; launch.c:810      LDI R3,0
.org 0x560C
    ADD16 RP0,RP1 ; launch.c:811      ADD16 RP0,RP1
.org 0x560E
    LDI R1,0x00 ; launch.c:812      LDI R1,0
.org 0x5611
    PUSH16 RP0 ; launch.c:813      PUSH16 RP0
.org 0x5613
    LDXI16 RP0,[RP3+18] ; launch.c:814      LDXI16 RP0,[RP3+18]
.org 0x5616
    PUSH16 RP0 ; launch.c:815      PUSH16 RP0
.org 0x5618
    LDXI R0,[RP3+24] ; launch.c:816      LDXI R0,[RP3+24]
.org 0x561B
    LDI R1,0x00 ; launch.c:817      LDI R1,0
.org 0x561E
    OR R0,R1 ; launch.c:818      OR R0,R1
.org 0x5620
    LDI16 RP0,0x0000 ; launch.c:819      LDI16 RP0,0
.org 0x5624
    BNE +2 ; launch.c:820      BNE +2
.org 0x5626
    INC16 RP0 ; launch.c:821      INC16 RP0
.org 0x5628
    LDI R1,0x00 ; launch.c:822      LDI R1,0
.org 0x562B
    PUSH16 RP0 ; launch.c:823      PUSH16 RP0
.org 0x562D
    CALL 0x578B ; launch.c:824      CALL fn_record_105
.org 0x5630
    ADJSP +10 ; launch.c:825      ADJSP +10
.org 0x5632
    STXI16 [RP3+10],RP0 ; launch.c:826      STXI16 [RP3+10],RP0
.org 0x5635
    LDXI16 RP0,[RP3+16] ; launch.c:827      LDXI16 RP0,[RP3+16]
.org 0x5638
    LDI16 RP1,0x1002 ; launch.c:828      LDI16 RP1,0x1002
.org 0x563C
    ADD16 RP0,RP1 ; launch.c:829      ADD16 RP0,RP1
.org 0x563E
    STXI16 [RP3+16],RP0 ; launch.c:830      STXI16 [RP3+16],RP0
.org 0x5641
    LDXI R0,[RP3+23] ; launch.c:834      LDXI R0,[RP3+23]
.org 0x5644
    LDI R1,0x00 ; launch.c:835      LDI R1,0
.org 0x5647
    INC16 RP0 ; launch.c:836      INC16 RP0
.org 0x5649
    LDI R1,0x00 ; launch.c:837      LDI R1,0
.org 0x564C
    STXI [RP3+23],R0 ; launch.c:838      STXI [RP3+23],R0
.org 0x564F
    JMP 0x556A ; launch.c:839      JMP L_81
.org 0x5652
    LDXI16 RP0,[RP3+10] ; launch.c:843      LDXI16 RP0,[RP3+10]
.org 0x5655
    OR R0,R1 ; launch.c:844      OR R0,R1
.org 0x5657
    BEQ +28 ; launch.c:845      BEQ L_89
.org 0x5659
    LDXI16 RP0,[RP3+20] ; launch.c:847      LDXI16 RP0,[RP3+20]
.org 0x565C
    PUSH16 RP0 ; launch.c:848      PUSH16 RP0
.org 0x565E
    CALL 0x0F8E ; launch.c:849      CALL c_61686E385F62616E6B5F73656C656374
.org 0x5661
    ADJSP +2 ; launch.c:850      ADJSP +2
.org 0x5663
    LDXI R0,[RP3+24] ; launch.c:851      LDXI R0,[RP3+24]
.org 0x5666
    LDI R1,0x00 ; launch.c:852      LDI R1,0
.org 0x5669
    OR R0,R1 ; launch.c:853      OR R0,R1
.org 0x566B
    BEQ +3 ; launch.c:854      BEQ L_92
.org 0x566D
    CALL 0x0FAF ; launch.c:856      CALL c_61686E385F7265626F6F74
.org 0x5670
    LDXI16 RP0,[RP3+10] ; launch.c:858      LDXI16 RP0,[RP3+10]
.org 0x5673
    JR +57 ; launch.c:859      JR L_1
.org 0x5675
    LDXI R0,[RP3+24] ; launch.c:865      LDXI R0,[RP3+24]
.org 0x5678
    LDI R1,0x00 ; launch.c:866      LDI R1,0
.org 0x567B
    INC16 RP0 ; launch.c:867      INC16 RP0
.org 0x567D
    LDI R1,0x00 ; launch.c:868      LDI R1,0
.org 0x5680
    STXI [RP3+24],R0 ; launch.c:869      STXI [RP3+24],R0
.org 0x5683
    JMP 0x550D ; launch.c:870      JMP L_76
.org 0x5686
    LDXI16 RP0,[RP3+20] ; launch.c:874      LDXI16 RP0,[RP3+20]
.org 0x5689
    PUSH16 RP0 ; launch.c:875      PUSH16 RP0
.org 0x568B
    CALL 0x0F8E ; launch.c:876      CALL c_61686E385F62616E6B5F73656C656374
.org 0x568E
    ADJSP +2 ; launch.c:877      ADJSP +2
.org 0x5690
    LDXI16 RP0,[RP3+12] ; launch.c:879      LDXI16 RP0,[RP3+12]
.org 0x5693
    PUSH16 RP0 ; launch.c:880      PUSH16 RP0
.org 0x5695
    LDXI16 RP0,[RP3+14] ; launch.c:881      LDXI16 RP0,[RP3+14]
.org 0x5698
    PUSH16 RP0 ; launch.c:882      PUSH16 RP0
.org 0x569A
    CALL 0x0FB5 ; launch.c:883      CALL c_61686E385F6C61756E63685F737461676564
.org 0x569D
    ADJSP +4 ; launch.c:884      ADJSP +4
.org 0x569F
    STXI16 [RP3+10],RP0 ; launch.c:885      STXI16 [RP3+10],RP0
.org 0x56A2
    CALL 0x0FAF ; launch.c:887      CALL c_61686E385F7265626F6F74
.org 0x56A5
    LDXI16 RP0,[RP3+10] ; launch.c:888      LDXI16 RP0,[RP3+10]
.org 0x56A8
    JR +4 ; launch.c:889      JR L_1
.org 0x56AA
    LDI16 RP0,0x0000 ; launch.c:891      LDI16 RP0,0
.org 0x56AE
    LDI16 RP1,0x0029 ; launch.c:893      LDI16 RP1,41
.org 0x56B2
    ADD16 RP3,RP1 ; launch.c:894      ADD16 RP3,RP1
.org 0x56B4
    RET ; launch.c:895      RET
.org 0x56B5
    LDI16 RP1,0x002F ; launch.c:899      LDI16 RP1,47
.org 0x56B9
    SUB16 RP3,RP1 ; launch.c:900      SUB16 RP3,RP1
.org 0x56BB
    LDI16 RP1,0xA000 ; launch.c:901      LDI16 RP1,0xA000
.org 0x56BF
    CMP16 RP3,RP1 ; launch.c:902      CMP16 RP3,RP1
.org 0x56C1
    BHS +3 ; launch.c:903      BHS +3
.org 0x56C3
    JMP 0x5906 ; launch.c:904      JMP __frame_fault
.org 0x56C6
    LDS16 RP0,[SP+2] ; launch.c:905      LDS16 RP0,[SP+2]
.org 0x56C9
    STXI16 [RP3+0],RP0 ; launch.c:906      STXI16 [RP3+0],RP0
.org 0x56CC
    LDI16 RP0,0x0002 ; launch.c:914      LDI16 RP0,0x0002
.org 0x56D0
    MOV16 RP2,RP0 ; launch.c:915      MOV16 RP2,RP0
.org 0x56D2
    LDI16 RP0,0x002B ; launch.c:916      LDI16 RP0,43
.org 0x56D6
    ADD16 RP0,RP3 ; launch.c:917      ADD16 RP0,RP3
.org 0x56D8
    STX16 [RP0],RP2 ; launch.c:918      STX16 [RP0],RP2
.org 0x56DA
    LDI16 RP1,0x0000 ; launch.c:919      LDI16 RP1,0
.org 0x56DE
    TEST R5,R5 ; launch.c:920      TEST R5,R5
.org 0x56E0
    BPL +4 ; launch.c:921      BPL +4
.org 0x56E2
    LDI16 RP1,0xFFFF ; launch.c:922      LDI16 RP1,65535
.org 0x56E6
    STXI16 [RP0+2],RP1 ; launch.c:923      STXI16 [RP0+2],RP1
.org 0x56E9
    LDXI16 RP1,[RP0+0] ; launch.c:924      LDXI16 RP1,[RP0+0]
.org 0x56EC
    PUSH16 RP1 ; launch.c:925      PUSH16 RP1
.org 0x56EE
    LDXI16 RP1,[RP0+2] ; launch.c:926      LDXI16 RP1,[RP0+2]
.org 0x56F1
    PUSH16 RP1 ; launch.c:927      PUSH16 RP1
.org 0x56F3
    LDXI16 RP0,[RP3+0] ; launch.c:928      LDXI16 RP0,[RP3+0]
.org 0x56F6
    PUSH16 RP0 ; launch.c:929      PUSH16 RP0
.org 0x56F8
    LDI16 RP0,0x0002 ; launch.c:930      LDI16 RP0,2
.org 0x56FC
    ADD16 RP0,RP3 ; launch.c:931      ADD16 RP0,RP3
.org 0x56FE
    PUSH16 RP0 ; launch.c:932      PUSH16 RP0
.org 0x5700
    LDI16 RP0,0x0006 ; launch.c:933      LDI16 RP0,6
.org 0x5704
    ADD16 RP0,RP3 ; launch.c:934      ADD16 RP0,RP3
.org 0x5706
    PUSH16 RP0 ; launch.c:935      PUSH16 RP0
.org 0x5708
    LDI16 RP0,0x000A ; launch.c:936      LDI16 RP0,10
.org 0x570C
    ADD16 RP0,RP3 ; launch.c:937      ADD16 RP0,RP3
.org 0x570E
    PUSH16 RP0 ; launch.c:938      PUSH16 RP0
.org 0x5710
    CALL 0x6D41 ; launch.c:939      CALL c_66696E645F656E747279
.org 0x5713
    ADJSP +12 ; launch.c:940      ADJSP +12
.org 0x5715
    STXI16 [RP3+8],RP0 ; launch.c:941      STXI16 [RP3+8],RP0
.org 0x5718
    LDXI16 RP0,[RP3+8] ; launch.c:942      LDXI16 RP0,[RP3+8]
.org 0x571B
    OR R0,R1 ; launch.c:943      OR R0,R1
.org 0x571D
    BEQ +5 ; launch.c:944      BEQ L_102
.org 0x571F
    LDXI16 RP0,[RP3+8] ; launch.c:946      LDXI16 RP0,[RP3+8]
.org 0x5722
    JR +96 ; launch.c:947      JR L_94
.org 0x5724
    LDI16 RP0,0x0002 ; launch.c:950      LDI16 RP0,2
.org 0x5728
    ADD16 RP0,RP3 ; launch.c:951      ADD16 RP0,RP3
.org 0x572A
    LDI16 RP1,0x002B ; launch.c:952      LDI16 RP1,43
.org 0x572E
    ADD16 RP1,RP3 ; launch.c:953      ADD16 RP1,RP3
.org 0x5730
    CALL 0x5909 ; launch.c:954      CALL __os_copy4
.org 0x5733
    MOV16 RP0,RP1 ; launch.c:955      MOV16 RP0,RP1
.org 0x5735
    LDXI16 RP1,[RP0+0] ; launch.c:956      LDXI16 RP1,[RP0+0]
.org 0x5738
    PUSH16 RP1 ; launch.c:957      PUSH16 RP1
.org 0x573A
    LDXI16 RP1,[RP0+2] ; launch.c:958      LDXI16 RP1,[RP0+2]
.org 0x573D
    PUSH16 RP1 ; launch.c:959      PUSH16 RP1
.org 0x573F
    CALL 0x32A2 ; launch.c:960      CALL c_726561645F636C7573746572
.org 0x5742
    ADJSP +4 ; launch.c:961      ADJSP +4
.org 0x5744
    STXI16 [RP3+8],RP0 ; launch.c:962      STXI16 [RP3+8],RP0
.org 0x5747
    LDXI16 RP0,[RP3+8] ; launch.c:963      LDXI16 RP0,[RP3+8]
.org 0x574A
    OR R0,R1 ; launch.c:964      OR R0,R1
.org 0x574C
    BEQ +5 ; launch.c:965      BEQ L_104
.org 0x574E
    LDXI16 RP0,[RP3+8] ; launch.c:967      LDXI16 RP0,[RP3+8]
.org 0x5751
    JR +49 ; launch.c:968      JR L_94
.org 0x5753
    LDI16 RP0,0x8022 ; launch.c:971      LDI16 RP0,c_736563746F72
.org 0x5757
    LDXI16 RP1,[RP3+6] ; launch.c:972      LDXI16 RP1,[RP3+6]
.org 0x575A
    ADD16 RP0,RP1 ; launch.c:973      ADD16 RP0,RP1
.org 0x575C
    PUSH16 RP0 ; launch.c:974      PUSH16 RP0
.org 0x575E
    LDI16 RP0,0x000B ; launch.c:975      LDI16 RP0,11
.org 0x5762
    ADD16 RP0,RP3 ; launch.c:976      ADD16 RP0,RP3
.org 0x5764
    PUSH16 RP0 ; launch.c:977      PUSH16 RP0
.org 0x5766
    LDI16 RP0,0x0020 ; launch.c:978      LDI16 RP0,0x0020
.org 0x576A
    PUSH16 RP0 ; launch.c:979      PUSH16 RP0
.org 0x576C
    CALL 0x2F0C ; launch.c:980      CALL c_62797465735F636F7079
.org 0x576F
    ADJSP +6 ; launch.c:981      ADJSP +6
.org 0x5771
    LDI16 RP0,0x000B ; launch.c:982      LDI16 RP0,11
.org 0x5775
    ADD16 RP0,RP3 ; launch.c:983      ADD16 RP0,RP3
.org 0x5777
    PUSH16 RP0 ; launch.c:984      PUSH16 RP0
.org 0x5779
    CALL 0x4EF1 ; launch.c:985      CALL c_6C61756E63685F66696C65
.org 0x577C
    ADJSP +2 ; launch.c:986      ADJSP +2
.org 0x577E
    JR +4 ; launch.c:987      JR L_94
.org 0x5780
    LDI16 RP0,0x0000 ; launch.c:989      LDI16 RP0,0
.org 0x5784
    LDI16 RP1,0x002F ; launch.c:991      LDI16 RP1,47
.org 0x5788
    ADD16 RP3,RP1 ; launch.c:992      ADD16 RP3,RP1
.org 0x578A
    RET ; launch.c:993      RET
.org 0x578B
    LDI16 RP1,0x0018 ; launch.c:997      LDI16 RP1,24
.org 0x578F
    SUB16 RP3,RP1 ; launch.c:998      SUB16 RP3,RP1
.org 0x5791
    LDI16 RP1,0xA000 ; launch.c:999      LDI16 RP1,0xA000
.org 0x5795
    CMP16 RP3,RP1 ; launch.c:1000      CMP16 RP3,RP1
.org 0x5797
    BHS +3 ; launch.c:1001      BHS +3
.org 0x5799
    JMP 0x5906 ; launch.c:1002      JMP __frame_fault
.org 0x579C
    LDS16 RP0,[SP+10] ; launch.c:1003      LDS16 RP0,[SP+10]
.org 0x579F
    STXI16 [RP3+0],RP0 ; launch.c:1004      STXI16 [RP3+0],RP0
.org 0x57A2
    LDS16 RP0,[SP+8] ; launch.c:1005      LDS16 RP0,[SP+8]
.org 0x57A5
    STXI16 [RP3+2],RP0 ; launch.c:1006      STXI16 [RP3+2],RP0
.org 0x57A8
    LDS16 RP0,[SP+6] ; launch.c:1007      LDS16 RP0,[SP+6]
.org 0x57AB
    STXI [RP3+4],R0 ; launch.c:1008      STXI [RP3+4],R0
.org 0x57AE
    LDS16 RP0,[SP+4] ; launch.c:1009      LDS16 RP0,[SP+4]
.org 0x57B1
    STXI16 [RP3+5],RP0 ; launch.c:1010      STXI16 [RP3+5],RP0
.org 0x57B4
    LDS16 RP0,[SP+2] ; launch.c:1011      LDS16 RP0,[SP+2]
.org 0x57B7
    STXI [RP3+7],R0 ; launch.c:1012      STXI [RP3+7],R0
.org 0x57BA
    LDI16 RP0,0x0000 ; launch.c:1015      LDI16 RP0,0x0000
.org 0x57BE
    STXI16 [RP3+8],RP0 ; launch.c:1016      STXI16 [RP3+8],RP0
.org 0x57C1
    LDI16 RP0,0xFFFF ; launch.c:1020      LDI16 RP0,0xFFFF
.org 0x57C5
    STXI16 [RP3+14],RP0 ; launch.c:1021      STXI16 [RP3+14],RP0
.org 0x57C8
    LDXI16 RP0,[RP3+8] ; launch.c:1025      LDXI16 RP0,[RP3+8]
.org 0x57CB
    LDXI16 RP1,[RP3+2] ; launch.c:1026      LDXI16 RP1,[RP3+2]
.org 0x57CE
    CMP16 RP0,RP1 ; launch.c:1027      CMP16 RP0,RP1
.org 0x57D0
    BLO +3 ; launch.c:1028      BLO +3
.org 0x57D2
    JMP 0x58E5 ; launch.c:1029      JMP L_116
.org 0x57D5
    LDXI16 RP0,[RP3+2] ; launch.c:1031      LDXI16 RP0,[RP3+2]
.org 0x57D8
    LDXI16 RP1,[RP3+8] ; launch.c:1032      LDXI16 RP1,[RP3+8]
.org 0x57DB
    SUB16 RP0,RP1 ; launch.c:1033      SUB16 RP0,RP1
.org 0x57DD
    STXI16 [RP3+10],RP0 ; launch.c:1034      STXI16 [RP3+10],RP0
.org 0x57E0
    LDXI16 RP0,[RP3+10] ; launch.c:1035      LDXI16 RP0,[RP3+10]
.org 0x57E3
    LDI16 RP1,0x0200 ; launch.c:1036      LDI16 RP1,0x0200
.org 0x57E7
    CMP16 RP0,RP1 ; launch.c:1037      CMP16 RP0,RP1
.org 0x57E9
    BLS +7 ; launch.c:1038      BLS L_118
.org 0x57EB
    LDI16 RP0,0x0200 ; launch.c:1040      LDI16 RP0,0x0200
.org 0x57EF
    STXI16 [RP3+10],RP0 ; launch.c:1041      STXI16 [RP3+10],RP0
.org 0x57F2
    LDXI16 RP0,[RP3+0] ; launch.c:1044      LDXI16 RP0,[RP3+0]
.org 0x57F5
    MOV16 RP2,RP0 ; launch.c:1045      MOV16 RP2,RP0
.org 0x57F7
    LDI16 RP0,0x0010 ; launch.c:1046      LDI16 RP0,16
.org 0x57FB
    ADD16 RP0,RP3 ; launch.c:1047      ADD16 RP0,RP3
.org 0x57FD
    STX16 [RP0],RP2 ; launch.c:1048      STX16 [RP0],RP2
.org 0x57FF
    LDI16 RP1,0x0000 ; launch.c:1049      LDI16 RP1,0
.org 0x5803
    STXI16 [RP0+2],RP1 ; launch.c:1050      STXI16 [RP0+2],RP1
.org 0x5806
    PUSH16 RP0 ; launch.c:1051      PUSH16 RP0
.org 0x5808
    LDXI16 RP0,[RP3+8] ; launch.c:1052      LDXI16 RP0,[RP3+8]
.org 0x580B
    MOV16 RP2,RP0 ; launch.c:1053      MOV16 RP2,RP0
.org 0x580D
    LDI16 RP0,0x0014 ; launch.c:1054      LDI16 RP0,20
.org 0x5811
    ADD16 RP0,RP3 ; launch.c:1055      ADD16 RP0,RP3
.org 0x5813
    STX16 [RP0],RP2 ; launch.c:1056      STX16 [RP0],RP2
.org 0x5815
    LDI16 RP1,0x0000 ; launch.c:1057      LDI16 RP1,0
.org 0x5819
    STXI16 [RP0+2],RP1 ; launch.c:1058      STXI16 [RP0+2],RP1
.org 0x581C
    MOV16 RP1,RP0 ; launch.c:1059      MOV16 RP1,RP0
.org 0x581E
    POP16 RP0 ; launch.c:1060      POP16 RP0
.org 0x5820
    PUSH16 RP3 ; launch.c:1061      PUSH16 RP3
.org 0x5822
    LDXI16 RP2,[RP0+0] ; launch.c:1062      LDXI16 RP2,[RP0+0]
.org 0x5825
    LDXI16 RP3,[RP1+0] ; launch.c:1063      LDXI16 RP3,[RP1+0]
.org 0x5828
    ADD16 RP2,RP3 ; launch.c:1064      ADD16 RP2,RP3
.org 0x582A
    STXI16 [RP0+0],RP2 ; launch.c:1065      STXI16 [RP0+0],RP2
.org 0x582D
    LDXI16 RP2,[RP0+2] ; launch.c:1066      LDXI16 RP2,[RP0+2]
.org 0x5830
    LDXI16 RP3,[RP1+2] ; launch.c:1067      LDXI16 RP3,[RP1+2]
.org 0x5833
    ADC16 RP2,RP3 ; launch.c:1068      ADC16 RP2,RP3
.org 0x5835
    STXI16 [RP0+2],RP2 ; launch.c:1069      STXI16 [RP0+2],RP2
.org 0x5838
    POP16 RP3 ; launch.c:1070      POP16 RP3
.org 0x583A
    LDXI16 RP1,[RP0+0] ; launch.c:1071      LDXI16 RP1,[RP0+0]
.org 0x583D
    PUSH16 RP1 ; launch.c:1072      PUSH16 RP1
.org 0x583F
    LDXI16 RP1,[RP0+2] ; launch.c:1073      LDXI16 RP1,[RP0+2]
.org 0x5842
    PUSH16 RP1 ; launch.c:1074      PUSH16 RP1
.org 0x5844
    LDI16 RP0,0x8022 ; launch.c:1075      LDI16 RP0,c_736563746F72
.org 0x5848
    PUSH16 RP0 ; launch.c:1076      PUSH16 RP0
.org 0x584A
    LDXI16 RP0,[RP3+10] ; launch.c:1077      LDXI16 RP0,[RP3+10]
.org 0x584D
    PUSH16 RP0 ; launch.c:1078      PUSH16 RP0
.org 0x584F
    CALL 0x4CE4 ; launch.c:1079      CALL c_696E64657865645F72656164
.org 0x5852
    ADJSP +8 ; launch.c:1080      ADJSP +8
.org 0x5854
    STXI16 [RP3+12],RP0 ; launch.c:1081      STXI16 [RP3+12],RP0
.org 0x5857
    LDXI16 RP0,[RP3+12] ; launch.c:1082      LDXI16 RP0,[RP3+12]
.org 0x585A
    OR R0,R1 ; launch.c:1083      OR R0,R1
.org 0x585C
    BEQ +6 ; launch.c:1084      BEQ L_120
.org 0x585E
    LDXI16 RP0,[RP3+12] ; launch.c:1086      LDXI16 RP0,[RP3+12]
.org 0x5861
    JMP 0x58FF ; launch.c:1087      JMP L_106
.org 0x5864
    LDXI R0,[RP3+7] ; launch.c:1090      LDXI R0,[RP3+7]
.org 0x5867
    LDI R1,0x00 ; launch.c:1091      LDI R1,0
.org 0x586A
    OR R0,R1 ; launch.c:1092      OR R0,R1
.org 0x586C
    BEQ +6 ; launch.c:1093      BEQ L_122
.org 0x586E
    LDI16 RP0,0x003C ; launch.c:1095      LDI16 RP0,0x003C
.org 0x5872
    JR +33 ; launch.c:1096      JR L_123
.org 0x5874
    LDXI R0,[RP3+4] ; launch.c:1098      LDXI R0,[RP3+4]
.org 0x5877
    LDI R1,0x00 ; launch.c:1099      LDI R1,0
.org 0x587A
    PUSH16 RP0 ; launch.c:1100      PUSH16 RP0
.org 0x587C
    LDXI16 RP0,[RP3+8] ; launch.c:1101      LDXI16 RP0,[RP3+8]
.org 0x587F
    MOV R0,R1 ; launch.c:1102      MOV R0,R1
.org 0x5881
    LDI R1,0x00 ; launch.c:1103      LDI R1,0
.org 0x5884
    LDI R2,0x04 ; launch.c:1104      LDI R2,4
.org 0x5887
    SHR R1 ; launch.c:1106      SHR R1
.org 0x5889
    RCR R0 ; launch.c:1107      RCR R0
.org 0x588B
    DEC R2 ; launch.c:1108      DEC R2
.org 0x588D
    BNE -8 ; launch.c:1109      BNE L_124
.org 0x588F
    MOV16 RP1,RP0 ; launch.c:1110      MOV16 RP1,RP0
.org 0x5891
    POP16 RP0 ; launch.c:1111      POP16 RP0
.org 0x5893
    ADD16 RP0,RP1 ; launch.c:1112      ADD16 RP0,RP1
.org 0x5895
    PUSH16 RP0 ; launch.c:1114      PUSH16 RP0
.org 0x5897
    CALL 0x0F8E ; launch.c:1115      CALL c_61686E385F62616E6B5F73656C656374
.org 0x589A
    ADJSP +2 ; launch.c:1116      ADJSP +2
.org 0x589C
    STXI16 [RP3+12],RP0 ; launch.c:1117      STXI16 [RP3+12],RP0
.org 0x589F
    LDXI16 RP0,[RP3+12] ; launch.c:1118      LDXI16 RP0,[RP3+12]
.org 0x58A2
    OR R0,R1 ; launch.c:1119      OR R0,R1
.org 0x58A4
    BEQ +5 ; launch.c:1120      BEQ L_125
.org 0x58A6
    LDXI16 RP0,[RP3+12] ; launch.c:1122      LDXI16 RP0,[RP3+12]
.org 0x58A9
    JR +84 ; launch.c:1123      JR L_106
.org 0x58AB
    LDI16 RP0,0x8022 ; launch.c:1126      LDI16 RP0,c_736563746F72
.org 0x58AF
    PUSH16 RP0 ; launch.c:1127      PUSH16 RP0
.org 0x58B1
    LDI16 RP0,0xE000 ; launch.c:1128      LDI16 RP0,0xE000
.org 0x58B5
    PUSH16 RP0 ; launch.c:1129      PUSH16 RP0
.org 0x58B7
    LDXI16 RP0,[RP3+8] ; launch.c:1130      LDXI16 RP0,[RP3+8]
.org 0x58BA
    ANDI R1,0x0F ; launch.c:1131      ANDI R1,15
.org 0x58BD
    MOV16 RP1,RP0 ; launch.c:1132      MOV16 RP1,RP0
.org 0x58BF
    POP16 RP0 ; launch.c:1133      POP16 RP0
.org 0x58C1
    ADD16 RP0,RP1 ; launch.c:1134      ADD16 RP0,RP1
.org 0x58C3
    PUSH16 RP0 ; launch.c:1135      PUSH16 RP0
.org 0x58C5
    LDXI16 RP0,[RP3+10] ; launch.c:1136      LDXI16 RP0,[RP3+10]
.org 0x58C8
    PUSH16 RP0 ; launch.c:1137      PUSH16 RP0
.org 0x58CA
    LDXI16 RP0,[RP3+14] ; launch.c:1138      LDXI16 RP0,[RP3+14]
.org 0x58CD
    PUSH16 RP0 ; launch.c:1139      PUSH16 RP0
.org 0x58CF
    CALL 0x6E97 ; launch.c:1140      CALL c_61686E385F73746167655F637263
.org 0x58D2
    ADJSP +8 ; launch.c:1141      ADJSP +8
.org 0x58D4
    STXI16 [RP3+14],RP0 ; launch.c:1142      STXI16 [RP3+14],RP0
.org 0x58D7
    LDXI16 RP0,[RP3+8] ; launch.c:1143      LDXI16 RP0,[RP3+8]
.org 0x58DA
    LDXI16 RP1,[RP3+10] ; launch.c:1144      LDXI16 RP1,[RP3+10]
.org 0x58DD
    ADD16 RP0,RP1 ; launch.c:1145      ADD16 RP0,RP1
.org 0x58DF
    STXI16 [RP3+8],RP0 ; launch.c:1146      STXI16 [RP3+8],RP0
.org 0x58E2
    JMP 0x57C8 ; launch.c:1150      JMP L_114
.org 0x58E5
    LDXI16 RP0,[RP3+14] ; launch.c:1154      LDXI16 RP0,[RP3+14]
.org 0x58E8
    LDXI16 RP1,[RP3+5] ; launch.c:1155      LDXI16 RP1,[RP3+5]
.org 0x58EB
    CMP16 RP0,RP1 ; launch.c:1156      CMP16 RP0,RP1
.org 0x58ED
    BNE +6 ; launch.c:1157      BNE L_127
.org 0x58EF
    LDI16 RP0,0x0000 ; launch.c:1159      LDI16 RP0,0x0000
.org 0x58F3
    JR +4 ; launch.c:1160      JR L_128
.org 0x58F5
    LDI16 RP0,0x7208 ; launch.c:1162      LDI16 RP0,0x7208
.org 0x58F9
    JR +4 ; launch.c:1164      JR L_106
.org 0x58FB
    LDI16 RP0,0x0000 ; launch.c:1166      LDI16 RP0,0
.org 0x58FF
    LDI16 RP1,0x0018 ; launch.c:1168      LDI16 RP1,24
.org 0x5903
    ADD16 RP3,RP1 ; launch.c:1169      ADD16 RP3,RP1
.org 0x5905
    RET ; launch.c:1170      RET
.org 0x5906
    HALT ; launch.c:1172      HALT
.org 0x5907
    JR -3 ; launch.c:1173      JR __frame_fault
.org 0x5909
    LDXI16 RP2,[RP0+0] ; launch.c:1175      LDXI16 RP2,[RP0+0]
.org 0x590C
    STXI16 [RP1+0],RP2 ; launch.c:1176      STXI16 [RP1+0],RP2
.org 0x590F
    LDXI16 RP2,[RP0+2] ; launch.c:1177      LDXI16 RP2,[RP0+2]
.org 0x5912
    STXI16 [RP1+2],RP2 ; launch.c:1178      STXI16 [RP1+2],RP2
.org 0x5915
    RET ; launch.c:1179      RET
.org 0x5916
    .byte 0x41,0x38,0x58,0x00
.org 0x591A
    LDI16 RP1,0x0006 ; mailbox.c:22      LDI16 RP1,6
.org 0x591E
    SUB16 RP3,RP1 ; mailbox.c:23      SUB16 RP3,RP1
.org 0x5920
    LDI16 RP1,0xA000 ; mailbox.c:24      LDI16 RP1,0xA000
.org 0x5924
    CMP16 RP3,RP1 ; mailbox.c:25      CMP16 RP3,RP1
.org 0x5926
    BHS +3 ; mailbox.c:26      BHS +3
.org 0x5928
    JMP 0x5F2F ; mailbox.c:27      JMP __frame_fault
.org 0x592B
    LDI16 RP1,0x0006 ; mailbox.c:28      LDI16 RP1,6
.org 0x592F
    ADD16 RP3,RP1 ; mailbox.c:29      ADD16 RP3,RP1
.org 0x5931
    RET ; mailbox.c:30      RET
.org 0x5932
    LDI16 RP1,0x000F ; mailbox.c:34      LDI16 RP1,15
.org 0x5936
    SUB16 RP3,RP1 ; mailbox.c:35      SUB16 RP3,RP1
.org 0x5938
    LDI16 RP1,0xA000 ; mailbox.c:36      LDI16 RP1,0xA000
.org 0x593C
    CMP16 RP3,RP1 ; mailbox.c:37      CMP16 RP3,RP1
.org 0x593E
    BHS +3 ; mailbox.c:38      BHS +3
.org 0x5940
    JMP 0x5F2F ; mailbox.c:39      JMP __frame_fault
.org 0x5943
    LDS16 RP0,[SP+2] ; mailbox.c:40      LDS16 RP0,[SP+2]
.org 0x5946
    STXI [RP3+0],R0 ; mailbox.c:41      STXI [RP3+0],R0
.org 0x5949
    LDI16 RP0,0x0001 ; mailbox.c:46      LDI16 RP0,1
.org 0x594D
    ADD16 RP0,RP3 ; mailbox.c:47      ADD16 RP0,RP3
.org 0x594F
    PUSH16 RP0 ; mailbox.c:48      PUSH16 RP0
.org 0x5951
    LDI16 RP0,0x0043 ; mailbox.c:49      LDI16 RP0,0x0043
.org 0x5955
    LDI R1,0x00 ; mailbox.c:50      LDI R1,0
.org 0x5958
    POP16 RP1 ; mailbox.c:51      POP16 RP1
.org 0x595A
    STX [RP1],R0 ; mailbox.c:52      STX [RP1],R0
.org 0x595C
    LDI16 RP0,0x0001 ; mailbox.c:53      LDI16 RP0,1
.org 0x5960
    ADD16 RP0,RP3 ; mailbox.c:54      ADD16 RP0,RP3
.org 0x5962
    INC16 RP0 ; mailbox.c:55      INC16 RP0
.org 0x5964
    PUSH16 RP0 ; mailbox.c:56      PUSH16 RP0
.org 0x5966
    LDI16 RP0,0x0039 ; mailbox.c:57      LDI16 RP0,0x0039
.org 0x596A
    LDI R1,0x00 ; mailbox.c:58      LDI R1,0
.org 0x596D
    POP16 RP1 ; mailbox.c:59      POP16 RP1
.org 0x596F
    STX [RP1],R0 ; mailbox.c:60      STX [RP1],R0
.org 0x5971
    LDI16 RP0,0x0001 ; mailbox.c:61      LDI16 RP0,1
.org 0x5975
    ADD16 RP0,RP3 ; mailbox.c:62      ADD16 RP0,RP3
.org 0x5977
    INC16 RP0 ; mailbox.c:63      INC16 RP0
.org 0x5979
    INC16 RP0 ; mailbox.c:64      INC16 RP0
.org 0x597B
    PUSH16 RP0 ; mailbox.c:65      PUSH16 RP0
.org 0x597D
    LDXI R0,[RP3+0] ; mailbox.c:66      LDXI R0,[RP3+0]
.org 0x5980
    LDI R1,0x00 ; mailbox.c:67      LDI R1,0
.org 0x5983
    LDI R1,0x00 ; mailbox.c:68      LDI R1,0
.org 0x5986
    POP16 RP1 ; mailbox.c:69      POP16 RP1
.org 0x5988
    STX [RP1],R0 ; mailbox.c:70      STX [RP1],R0
.org 0x598A
    LDI16 RP0,0x0001 ; mailbox.c:71      LDI16 RP0,1
.org 0x598E
    ADD16 RP0,RP3 ; mailbox.c:72      ADD16 RP0,RP3
.org 0x5990
    LDI16 RP1,0x0003 ; mailbox.c:73      LDI16 RP1,0x0003
.org 0x5994
    ADD16 RP0,RP1 ; mailbox.c:74      ADD16 RP0,RP1
.org 0x5996
    PUSH16 RP0 ; mailbox.c:75      PUSH16 RP0
.org 0x5998
    LD R0,[0x885B] ; mailbox.c:76      LD R0,[c_616374697665]
.org 0x599C
    LDI R1,0x00 ; mailbox.c:77      LDI R1,0
.org 0x599F
    LDI R1,0x00 ; mailbox.c:78      LDI R1,0
.org 0x59A2
    POP16 RP1 ; mailbox.c:79      POP16 RP1
.org 0x59A4
    STX [RP1],R0 ; mailbox.c:80      STX [RP1],R0
.org 0x59A6
    LDI16 RP0,0x0001 ; mailbox.c:81      LDI16 RP0,1
.org 0x59AA
    ADD16 RP0,RP3 ; mailbox.c:82      ADD16 RP0,RP3
.org 0x59AC
    LDI16 RP1,0x0004 ; mailbox.c:83      LDI16 RP1,0x0004
.org 0x59B0
    ADD16 RP0,RP1 ; mailbox.c:84      ADD16 RP0,RP1
.org 0x59B2
    PUSH16 RP0 ; mailbox.c:85      PUSH16 RP0
.org 0x59B4
    LDI16 RP0,0x885C ; mailbox.c:86      LDI16 RP0,c_6465707468
.org 0x59B8
    LDX R0,[RP0] ; mailbox.c:87      LDX R0,[RP0]
.org 0x59BA
    LDI R1,0x00 ; mailbox.c:88      LDI R1,0
.org 0x59BD
    LDI R1,0x00 ; mailbox.c:89      LDI R1,0
.org 0x59C0
    POP16 RP1 ; mailbox.c:90      POP16 RP1
.org 0x59C2
    STX [RP1],R0 ; mailbox.c:91      STX [RP1],R0
.org 0x59C4
    LDI16 RP0,0x0001 ; mailbox.c:92      LDI16 RP0,1
.org 0x59C8
    ADD16 RP0,RP3 ; mailbox.c:93      ADD16 RP0,RP3
.org 0x59CA
    LDI16 RP1,0x0005 ; mailbox.c:94      LDI16 RP1,0x0005
.org 0x59CE
    ADD16 RP0,RP1 ; mailbox.c:95      ADD16 RP0,RP1
.org 0x59D0
    PUSH16 RP0 ; mailbox.c:96      PUSH16 RP0
.org 0x59D2
    LDI16 RP0,0x885C ; mailbox.c:97      LDI16 RP0,c_6465707468
.org 0x59D6
    INC16 RP0 ; mailbox.c:98      INC16 RP0
.org 0x59D8
    LDX R0,[RP0] ; mailbox.c:99      LDX R0,[RP0]
.org 0x59DA
    LDI R1,0x00 ; mailbox.c:100      LDI R1,0
.org 0x59DD
    LDI R1,0x00 ; mailbox.c:101      LDI R1,0
.org 0x59E0
    POP16 RP1 ; mailbox.c:102      POP16 RP1
.org 0x59E2
    STX [RP1],R0 ; mailbox.c:103      STX [RP1],R0
.org 0x59E4
    LDI16 RP0,0x0001 ; mailbox.c:104      LDI16 RP0,1
.org 0x59E8
    ADD16 RP0,RP3 ; mailbox.c:105      ADD16 RP0,RP3
.org 0x59EA
    LDI16 RP1,0x0006 ; mailbox.c:106      LDI16 RP1,0x0006
.org 0x59EE
    ADD16 RP0,RP1 ; mailbox.c:107      ADD16 RP0,RP1
.org 0x59F0
    PUSH16 RP0 ; mailbox.c:108      PUSH16 RP0
.org 0x59F2
    LDI16 RP0,0x885E ; mailbox.c:109      LDI16 RP0,c_736F72745F6D6F6465
.org 0x59F6
    LDX R0,[RP0] ; mailbox.c:110      LDX R0,[RP0]
.org 0x59F8
    LDI R1,0x00 ; mailbox.c:111      LDI R1,0
.org 0x59FB
    LDI R1,0x00 ; mailbox.c:112      LDI R1,0
.org 0x59FE
    POP16 RP1 ; mailbox.c:113      POP16 RP1
.org 0x5A00
    STX [RP1],R0 ; mailbox.c:114      STX [RP1],R0
.org 0x5A02
    LDI16 RP0,0x0001 ; mailbox.c:115      LDI16 RP0,1
.org 0x5A06
    ADD16 RP0,RP3 ; mailbox.c:116      ADD16 RP0,RP3
.org 0x5A08
    LDI16 RP1,0x0007 ; mailbox.c:117      LDI16 RP1,0x0007
.org 0x5A0C
    ADD16 RP0,RP1 ; mailbox.c:118      ADD16 RP0,RP1
.org 0x5A0E
    PUSH16 RP0 ; mailbox.c:119      PUSH16 RP0
.org 0x5A10
    LDI16 RP0,0x885E ; mailbox.c:120      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5A14
    INC16 RP0 ; mailbox.c:121      INC16 RP0
.org 0x5A16
    LDX R0,[RP0] ; mailbox.c:122      LDX R0,[RP0]
.org 0x5A18
    LDI R1,0x00 ; mailbox.c:123      LDI R1,0
.org 0x5A1B
    LDI R1,0x00 ; mailbox.c:124      LDI R1,0
.org 0x5A1E
    POP16 RP1 ; mailbox.c:125      POP16 RP1
.org 0x5A20
    STX [RP1],R0 ; mailbox.c:126      STX [RP1],R0
.org 0x5A22
    LDI16 RP0,0x0001 ; mailbox.c:127      LDI16 RP0,1
.org 0x5A26
    ADD16 RP0,RP3 ; mailbox.c:128      ADD16 RP0,RP3
.org 0x5A28
    LDI16 RP1,0x0008 ; mailbox.c:129      LDI16 RP1,0x0008
.org 0x5A2C
    ADD16 RP0,RP1 ; mailbox.c:130      ADD16 RP0,RP1
.org 0x5A2E
    PUSH16 RP0 ; mailbox.c:131      PUSH16 RP0
.org 0x5A30
    LDI16 RP0,0x8849 ; mailbox.c:132      LDI16 RP0,c_637572736F72
.org 0x5A34
    LDX16 RP0,[RP0] ; mailbox.c:133      LDX16 RP0,[RP0]
.org 0x5A36
    PUSH16 RP0 ; mailbox.c:134      PUSH16 RP0
.org 0x5A38
    CALL 0x2EB9 ; mailbox.c:135      CALL c_7075743136
.org 0x5A3B
    ADJSP +4 ; mailbox.c:136      ADJSP +4
.org 0x5A3D
    LDI16 RP0,0x0001 ; mailbox.c:137      LDI16 RP0,1
.org 0x5A41
    ADD16 RP0,RP3 ; mailbox.c:138      ADD16 RP0,RP3
.org 0x5A43
    LDI16 RP1,0x000A ; mailbox.c:139      LDI16 RP1,0x000A
.org 0x5A47
    ADD16 RP0,RP1 ; mailbox.c:140      ADD16 RP0,RP1
.org 0x5A49
    PUSH16 RP0 ; mailbox.c:141      PUSH16 RP0
.org 0x5A4B
    LDI16 RP0,0x8849 ; mailbox.c:142      LDI16 RP0,c_637572736F72
.org 0x5A4F
    INC16 RP0 ; mailbox.c:143      INC16 RP0
.org 0x5A51
    INC16 RP0 ; mailbox.c:144      INC16 RP0
.org 0x5A53
    LDX16 RP0,[RP0] ; mailbox.c:145      LDX16 RP0,[RP0]
.org 0x5A55
    PUSH16 RP0 ; mailbox.c:146      PUSH16 RP0
.org 0x5A57
    CALL 0x2EB9 ; mailbox.c:147      CALL c_7075743136
.org 0x5A5A
    ADJSP +4 ; mailbox.c:148      ADJSP +4
.org 0x5A5C
    LDI16 RP0,0x001E ; mailbox.c:150      LDI16 RP0,0x001E
.org 0x5A60
    PUSH16 RP0 ; mailbox.c:151      PUSH16 RP0
.org 0x5A62
    LDI16 RP0,0x0010 ; mailbox.c:152      LDI16 RP0,0x0010
.org 0x5A66
    PUSH16 RP0 ; mailbox.c:153      PUSH16 RP0
.org 0x5A68
    LDI16 RP0,0x88A0 ; mailbox.c:154      LDI16 RP0,c_7061746873
.org 0x5A6C
    PUSH16 RP0 ; mailbox.c:155      PUSH16 RP0
.org 0x5A6E
    LDI16 RP0,0x0080 ; mailbox.c:156      LDI16 RP0,0x0080
.org 0x5A72
    PUSH16 RP0 ; mailbox.c:157      PUSH16 RP0
.org 0x5A74
    CALL 0x765F ; mailbox.c:158      CALL c_61686E385F62616E6B5F7772697465
.org 0x5A77
    ADJSP +8 ; mailbox.c:159      ADJSP +8
.org 0x5A79
    STXI16 [RP3+13],RP0 ; mailbox.c:160      STXI16 [RP3+13],RP0
.org 0x5A7C
    LDXI16 RP0,[RP3+13] ; mailbox.c:161      LDXI16 RP0,[RP3+13]
.org 0x5A7F
    OR R0,R1 ; mailbox.c:162      OR R0,R1
.org 0x5A81
    BEQ +6 ; mailbox.c:163      BEQ L_6
.org 0x5A83
    LDXI16 RP0,[RP3+13] ; mailbox.c:165      LDXI16 RP0,[RP3+13]
.org 0x5A86
    JMP 0x5B06 ; mailbox.c:166      JMP L_1
.org 0x5A89
    LDI16 RP0,0x001E ; mailbox.c:169      LDI16 RP0,0x001E
.org 0x5A8D
    PUSH16 RP0 ; mailbox.c:170      PUSH16 RP0
.org 0x5A8F
    LDI16 RP0,0x0090 ; mailbox.c:171      LDI16 RP0,0x0090
.org 0x5A93
    PUSH16 RP0 ; mailbox.c:172      PUSH16 RP0
.org 0x5A95
    LDI16 RP0,0x8928 ; mailbox.c:173      LDI16 RP0,c_706174685F6E616D6573
.org 0x5A99
    PUSH16 RP0 ; mailbox.c:174      PUSH16 RP0
.org 0x5A9B
    LDI16 RP0,0x01A0 ; mailbox.c:175      LDI16 RP0,0x01A0
.org 0x5A9F
    PUSH16 RP0 ; mailbox.c:176      PUSH16 RP0
.org 0x5AA1
    CALL 0x765F ; mailbox.c:177      CALL c_61686E385F62616E6B5F7772697465
.org 0x5AA4
    ADJSP +8 ; mailbox.c:178      ADJSP +8
.org 0x5AA6
    STXI16 [RP3+13],RP0 ; mailbox.c:179      STXI16 [RP3+13],RP0
.org 0x5AA9
    LDXI16 RP0,[RP3+13] ; mailbox.c:180      LDXI16 RP0,[RP3+13]
.org 0x5AAC
    OR R0,R1 ; mailbox.c:181      OR R0,R1
.org 0x5AAE
    BEQ +5 ; mailbox.c:182      BEQ L_8
.org 0x5AB0
    LDXI16 RP0,[RP3+13] ; mailbox.c:184      LDXI16 RP0,[RP3+13]
.org 0x5AB3
    JR +81 ; mailbox.c:185      JR L_1
.org 0x5AB5
    LDI16 RP0,0x001E ; mailbox.c:188      LDI16 RP0,0x001E
.org 0x5AB9
    PUSH16 RP0 ; mailbox.c:189      PUSH16 RP0
.org 0x5ABB
    LDI16 RP0,0x0230 ; mailbox.c:190      LDI16 RP0,0x0230
.org 0x5ABF
    PUSH16 RP0 ; mailbox.c:191      PUSH16 RP0
.org 0x5AC1
    LDI16 RP0,0x8880 ; mailbox.c:192      LDI16 RP0,c_73656C6563746564
.org 0x5AC5
    PUSH16 RP0 ; mailbox.c:193      PUSH16 RP0
.org 0x5AC7
    LDI16 RP0,0x0020 ; mailbox.c:194      LDI16 RP0,0x0020
.org 0x5ACB
    PUSH16 RP0 ; mailbox.c:195      PUSH16 RP0
.org 0x5ACD
    CALL 0x765F ; mailbox.c:196      CALL c_61686E385F62616E6B5F7772697465
.org 0x5AD0
    ADJSP +8 ; mailbox.c:197      ADJSP +8
.org 0x5AD2
    STXI16 [RP3+13],RP0 ; mailbox.c:198      STXI16 [RP3+13],RP0
.org 0x5AD5
    LDXI16 RP0,[RP3+13] ; mailbox.c:199      LDXI16 RP0,[RP3+13]
.org 0x5AD8
    OR R0,R1 ; mailbox.c:200      OR R0,R1
.org 0x5ADA
    BEQ +5 ; mailbox.c:201      BEQ L_10
.org 0x5ADC
    LDXI16 RP0,[RP3+13] ; mailbox.c:203      LDXI16 RP0,[RP3+13]
.org 0x5ADF
    JR +37 ; mailbox.c:204      JR L_1
.org 0x5AE1
    LDI16 RP0,0x001E ; mailbox.c:207      LDI16 RP0,0x001E
.org 0x5AE5
    PUSH16 RP0 ; mailbox.c:208      PUSH16 RP0
.org 0x5AE7
    LDI16 RP0,0x0000 ; mailbox.c:209      LDI16 RP0,0x0000
.org 0x5AEB
    PUSH16 RP0 ; mailbox.c:210      PUSH16 RP0
.org 0x5AED
    LDI16 RP0,0x0001 ; mailbox.c:211      LDI16 RP0,1
.org 0x5AF1
    ADD16 RP0,RP3 ; mailbox.c:212      ADD16 RP0,RP3
.org 0x5AF3
    PUSH16 RP0 ; mailbox.c:213      PUSH16 RP0
.org 0x5AF5
    LDI16 RP0,0x000C ; mailbox.c:214      LDI16 RP0,0x000C
.org 0x5AF9
    PUSH16 RP0 ; mailbox.c:215      PUSH16 RP0
.org 0x5AFB
    CALL 0x765F ; mailbox.c:216      CALL c_61686E385F62616E6B5F7772697465
.org 0x5AFE
    ADJSP +8 ; mailbox.c:217      ADJSP +8
.org 0x5B00
    JR +4 ; mailbox.c:218      JR L_1
.org 0x5B02
    LDI16 RP0,0x0000 ; mailbox.c:220      LDI16 RP0,0
.org 0x5B06
    LDI16 RP1,0x000F ; mailbox.c:222      LDI16 RP1,15
.org 0x5B0A
    ADD16 RP3,RP1 ; mailbox.c:223      ADD16 RP3,RP1
.org 0x5B0C
    RET ; mailbox.c:224      RET
.org 0x5B0D
    LDI16 RP1,0x001E ; mailbox.c:228      LDI16 RP1,30
.org 0x5B11
    SUB16 RP3,RP1 ; mailbox.c:229      SUB16 RP3,RP1
.org 0x5B13
    LDI16 RP1,0xA000 ; mailbox.c:230      LDI16 RP1,0xA000
.org 0x5B17
    CMP16 RP3,RP1 ; mailbox.c:231      CMP16 RP3,RP1
.org 0x5B19
    BHS +3 ; mailbox.c:232      BHS +3
.org 0x5B1B
    JMP 0x5F2F ; mailbox.c:233      JMP __frame_fault
.org 0x5B1E
    LDI16 RP0,0x001E ; mailbox.c:238      LDI16 RP0,0x001E
.org 0x5B22
    PUSH16 RP0 ; mailbox.c:239      PUSH16 RP0
.org 0x5B24
    LDI16 RP0,0x0000 ; mailbox.c:240      LDI16 RP0,0x0000
.org 0x5B28
    PUSH16 RP0 ; mailbox.c:241      PUSH16 RP0
.org 0x5B2A
    MOV16 RP0,RP3 ; mailbox.c:242      MOV16 RP0,RP3
.org 0x5B2C
    PUSH16 RP0 ; mailbox.c:243      PUSH16 RP0
.org 0x5B2E
    LDI16 RP0,0x000C ; mailbox.c:244      LDI16 RP0,0x000C
.org 0x5B32
    PUSH16 RP0 ; mailbox.c:245      PUSH16 RP0
.org 0x5B34
    CALL 0x7521 ; mailbox.c:246      CALL c_61686E385F62616E6B5F72656164
.org 0x5B37
    ADJSP +8 ; mailbox.c:247      ADJSP +8
.org 0x5B39
    STXI16 [RP3+12],RP0 ; mailbox.c:248      STXI16 [RP3+12],RP0
.org 0x5B3C
    LDXI16 RP0,[RP3+12] ; mailbox.c:250      LDXI16 RP0,[RP3+12]
.org 0x5B3F
    OR R0,R1 ; mailbox.c:251      OR R0,R1
.org 0x5B41
    BNE +35 ; mailbox.c:252      BNE L_31
.org 0x5B43
    MOV16 RP0,RP3 ; mailbox.c:254      MOV16 RP0,RP3
.org 0x5B45
    LDX R0,[RP0] ; mailbox.c:255      LDX R0,[RP0]
.org 0x5B47
    LDI R1,0x00 ; mailbox.c:256      LDI R1,0
.org 0x5B4A
    LDI16 RP1,0x0043 ; mailbox.c:257      LDI16 RP1,0x0043
.org 0x5B4E
    CMP16 RP0,RP1 ; mailbox.c:258      CMP16 RP0,RP1
.org 0x5B50
    LDI16 RP0,0x0001 ; mailbox.c:259      LDI16 RP0,1
.org 0x5B54
    BNE +4 ; mailbox.c:260      BNE +4
.org 0x5B56
    LDI16 RP0,0x0000 ; mailbox.c:261      LDI16 RP0,0
.org 0x5B5A
    OR R0,R1 ; mailbox.c:262      OR R0,R1
.org 0x5B5C
    LDI16 RP0,0x0000 ; mailbox.c:263      LDI16 RP0,0
.org 0x5B60
    BEQ +2 ; mailbox.c:264      BEQ +2
.org 0x5B62
    INC16 RP0 ; mailbox.c:265      INC16 RP0
.org 0x5B64
    JR +4 ; mailbox.c:266      JR L_32
.org 0x5B66
    LDI16 RP0,0x0001 ; mailbox.c:268      LDI16 RP0,1
.org 0x5B6A
    OR R0,R1 ; mailbox.c:270      OR R0,R1
.org 0x5B6C
    BNE +37 ; mailbox.c:271      BNE L_29
.org 0x5B6E
    MOV16 RP0,RP3 ; mailbox.c:273      MOV16 RP0,RP3
.org 0x5B70
    INC16 RP0 ; mailbox.c:274      INC16 RP0
.org 0x5B72
    LDX R0,[RP0] ; mailbox.c:275      LDX R0,[RP0]
.org 0x5B74
    LDI R1,0x00 ; mailbox.c:276      LDI R1,0
.org 0x5B77
    LDI16 RP1,0x0039 ; mailbox.c:277      LDI16 RP1,0x0039
.org 0x5B7B
    CMP16 RP0,RP1 ; mailbox.c:278      CMP16 RP0,RP1
.org 0x5B7D
    LDI16 RP0,0x0001 ; mailbox.c:279      LDI16 RP0,1
.org 0x5B81
    BNE +4 ; mailbox.c:280      BNE +4
.org 0x5B83
    LDI16 RP0,0x0000 ; mailbox.c:281      LDI16 RP0,0
.org 0x5B87
    OR R0,R1 ; mailbox.c:282      OR R0,R1
.org 0x5B89
    LDI16 RP0,0x0000 ; mailbox.c:283      LDI16 RP0,0
.org 0x5B8D
    BEQ +2 ; mailbox.c:284      BEQ +2
.org 0x5B8F
    INC16 RP0 ; mailbox.c:285      INC16 RP0
.org 0x5B91
    JR +4 ; mailbox.c:286      JR L_30
.org 0x5B93
    LDI16 RP0,0x0001 ; mailbox.c:288      LDI16 RP0,1
.org 0x5B97
    OR R0,R1 ; mailbox.c:290      OR R0,R1
.org 0x5B99
    BNE +41 ; mailbox.c:291      BNE L_27
.org 0x5B9B
    MOV16 RP0,RP3 ; mailbox.c:293      MOV16 RP0,RP3
.org 0x5B9D
    LDI16 RP1,0x0003 ; mailbox.c:294      LDI16 RP1,0x0003
.org 0x5BA1
    ADD16 RP0,RP1 ; mailbox.c:295      ADD16 RP0,RP1
.org 0x5BA3
    LDX R0,[RP0] ; mailbox.c:296      LDX R0,[RP0]
.org 0x5BA5
    LDI R1,0x00 ; mailbox.c:297      LDI R1,0
.org 0x5BA8
    LDI16 RP1,0x0001 ; mailbox.c:298      LDI16 RP1,0x0001
.org 0x5BAC
    CMP16 RP0,RP1 ; mailbox.c:299      CMP16 RP0,RP1
.org 0x5BAE
    LDI16 RP0,0x0001 ; mailbox.c:300      LDI16 RP0,1
.org 0x5BB2
    BGT +4 ; mailbox.c:301      BGT +4
.org 0x5BB4
    LDI16 RP0,0x0000 ; mailbox.c:302      LDI16 RP0,0
.org 0x5BB8
    OR R0,R1 ; mailbox.c:303      OR R0,R1
.org 0x5BBA
    LDI16 RP0,0x0000 ; mailbox.c:304      LDI16 RP0,0
.org 0x5BBE
    BEQ +2 ; mailbox.c:305      BEQ +2
.org 0x5BC0
    INC16 RP0 ; mailbox.c:306      INC16 RP0
.org 0x5BC2
    JR +4 ; mailbox.c:307      JR L_28
.org 0x5BC4
    LDI16 RP0,0x0001 ; mailbox.c:309      LDI16 RP0,1
.org 0x5BC8
    OR R0,R1 ; mailbox.c:311      OR R0,R1
.org 0x5BCA
    BNE +41 ; mailbox.c:312      BNE L_25
.org 0x5BCC
    MOV16 RP0,RP3 ; mailbox.c:314      MOV16 RP0,RP3
.org 0x5BCE
    LDI16 RP1,0x0004 ; mailbox.c:315      LDI16 RP1,0x0004
.org 0x5BD2
    ADD16 RP0,RP1 ; mailbox.c:316      ADD16 RP0,RP1
.org 0x5BD4
    LDX R0,[RP0] ; mailbox.c:317      LDX R0,[RP0]
.org 0x5BD6
    LDI R1,0x00 ; mailbox.c:318      LDI R1,0
.org 0x5BD9
    LDI16 RP1,0x000F ; mailbox.c:319      LDI16 RP1,0x000F
.org 0x5BDD
    CMP16 RP0,RP1 ; mailbox.c:320      CMP16 RP0,RP1
.org 0x5BDF
    LDI16 RP0,0x0001 ; mailbox.c:321      LDI16 RP0,1
.org 0x5BE3
    BGT +4 ; mailbox.c:322      BGT +4
.org 0x5BE5
    LDI16 RP0,0x0000 ; mailbox.c:323      LDI16 RP0,0
.org 0x5BE9
    OR R0,R1 ; mailbox.c:324      OR R0,R1
.org 0x5BEB
    LDI16 RP0,0x0000 ; mailbox.c:325      LDI16 RP0,0
.org 0x5BEF
    BEQ +2 ; mailbox.c:326      BEQ +2
.org 0x5BF1
    INC16 RP0 ; mailbox.c:327      INC16 RP0
.org 0x5BF3
    JR +4 ; mailbox.c:328      JR L_26
.org 0x5BF5
    LDI16 RP0,0x0001 ; mailbox.c:330      LDI16 RP0,1
.org 0x5BF9
    OR R0,R1 ; mailbox.c:332      OR R0,R1
.org 0x5BFB
    BNE +41 ; mailbox.c:333      BNE L_23
.org 0x5BFD
    MOV16 RP0,RP3 ; mailbox.c:335      MOV16 RP0,RP3
.org 0x5BFF
    LDI16 RP1,0x0005 ; mailbox.c:336      LDI16 RP1,0x0005
.org 0x5C03
    ADD16 RP0,RP1 ; mailbox.c:337      ADD16 RP0,RP1
.org 0x5C05
    LDX R0,[RP0] ; mailbox.c:338      LDX R0,[RP0]
.org 0x5C07
    LDI R1,0x00 ; mailbox.c:339      LDI R1,0
.org 0x5C0A
    LDI16 RP1,0x000F ; mailbox.c:340      LDI16 RP1,0x000F
.org 0x5C0E
    CMP16 RP0,RP1 ; mailbox.c:341      CMP16 RP0,RP1
.org 0x5C10
    LDI16 RP0,0x0001 ; mailbox.c:342      LDI16 RP0,1
.org 0x5C14
    BGT +4 ; mailbox.c:343      BGT +4
.org 0x5C16
    LDI16 RP0,0x0000 ; mailbox.c:344      LDI16 RP0,0
.org 0x5C1A
    OR R0,R1 ; mailbox.c:345      OR R0,R1
.org 0x5C1C
    LDI16 RP0,0x0000 ; mailbox.c:346      LDI16 RP0,0
.org 0x5C20
    BEQ +2 ; mailbox.c:347      BEQ +2
.org 0x5C22
    INC16 RP0 ; mailbox.c:348      INC16 RP0
.org 0x5C24
    JR +4 ; mailbox.c:349      JR L_24
.org 0x5C26
    LDI16 RP0,0x0001 ; mailbox.c:351      LDI16 RP0,1
.org 0x5C2A
    OR R0,R1 ; mailbox.c:353      OR R0,R1
.org 0x5C2C
    BNE +41 ; mailbox.c:354      BNE L_21
.org 0x5C2E
    MOV16 RP0,RP3 ; mailbox.c:356      MOV16 RP0,RP3
.org 0x5C30
    LDI16 RP1,0x0006 ; mailbox.c:357      LDI16 RP1,0x0006
.org 0x5C34
    ADD16 RP0,RP1 ; mailbox.c:358      ADD16 RP0,RP1
.org 0x5C36
    LDX R0,[RP0] ; mailbox.c:359      LDX R0,[RP0]
.org 0x5C38
    LDI R1,0x00 ; mailbox.c:360      LDI R1,0
.org 0x5C3B
    LDI16 RP1,0x0003 ; mailbox.c:361      LDI16 RP1,0x0003
.org 0x5C3F
    CMP16 RP0,RP1 ; mailbox.c:362      CMP16 RP0,RP1
.org 0x5C41
    LDI16 RP0,0x0001 ; mailbox.c:363      LDI16 RP0,1
.org 0x5C45
    BGT +4 ; mailbox.c:364      BGT +4
.org 0x5C47
    LDI16 RP0,0x0000 ; mailbox.c:365      LDI16 RP0,0
.org 0x5C4B
    OR R0,R1 ; mailbox.c:366      OR R0,R1
.org 0x5C4D
    LDI16 RP0,0x0000 ; mailbox.c:367      LDI16 RP0,0
.org 0x5C51
    BEQ +2 ; mailbox.c:368      BEQ +2
.org 0x5C53
    INC16 RP0 ; mailbox.c:369      INC16 RP0
.org 0x5C55
    JR +4 ; mailbox.c:370      JR L_22
.org 0x5C57
    LDI16 RP0,0x0001 ; mailbox.c:372      LDI16 RP0,1
.org 0x5C5B
    OR R0,R1 ; mailbox.c:374      OR R0,R1
.org 0x5C5D
    BNE +41 ; mailbox.c:375      BNE L_19
.org 0x5C5F
    MOV16 RP0,RP3 ; mailbox.c:377      MOV16 RP0,RP3
.org 0x5C61
    LDI16 RP1,0x0007 ; mailbox.c:378      LDI16 RP1,0x0007
.org 0x5C65
    ADD16 RP0,RP1 ; mailbox.c:379      ADD16 RP0,RP1
.org 0x5C67
    LDX R0,[RP0] ; mailbox.c:380      LDX R0,[RP0]
.org 0x5C69
    LDI R1,0x00 ; mailbox.c:381      LDI R1,0
.org 0x5C6C
    LDI16 RP1,0x0003 ; mailbox.c:382      LDI16 RP1,0x0003
.org 0x5C70
    CMP16 RP0,RP1 ; mailbox.c:383      CMP16 RP0,RP1
.org 0x5C72
    LDI16 RP0,0x0001 ; mailbox.c:384      LDI16 RP0,1
.org 0x5C76
    BGT +4 ; mailbox.c:385      BGT +4
.org 0x5C78
    LDI16 RP0,0x0000 ; mailbox.c:386      LDI16 RP0,0
.org 0x5C7C
    OR R0,R1 ; mailbox.c:387      OR R0,R1
.org 0x5C7E
    LDI16 RP0,0x0000 ; mailbox.c:388      LDI16 RP0,0
.org 0x5C82
    BEQ +2 ; mailbox.c:389      BEQ +2
.org 0x5C84
    INC16 RP0 ; mailbox.c:390      INC16 RP0
.org 0x5C86
    JR +4 ; mailbox.c:391      JR L_20
.org 0x5C88
    LDI16 RP0,0x0001 ; mailbox.c:393      LDI16 RP0,1
.org 0x5C8C
    OR R0,R1 ; mailbox.c:395      OR R0,R1
.org 0x5C8E
    BEQ +10 ; mailbox.c:396      BEQ L_17
.org 0x5C90
    LDI16 RP0,0x0000 ; mailbox.c:398      LDI16 RP0,0x0000
.org 0x5C94
    LDI R1,0x00 ; mailbox.c:399      LDI R1,0
.org 0x5C97
    JMP 0x5EEA ; mailbox.c:400      JMP L_12
.org 0x5C9A
    LDI16 RP0,0x001E ; mailbox.c:403      LDI16 RP0,0x001E
.org 0x5C9E
    PUSH16 RP0 ; mailbox.c:404      PUSH16 RP0
.org 0x5CA0
    LDI16 RP0,0x0010 ; mailbox.c:405      LDI16 RP0,0x0010
.org 0x5CA4
    PUSH16 RP0 ; mailbox.c:406      PUSH16 RP0
.org 0x5CA6
    LDI16 RP0,0x88A0 ; mailbox.c:407      LDI16 RP0,c_7061746873
.org 0x5CAA
    PUSH16 RP0 ; mailbox.c:408      PUSH16 RP0
.org 0x5CAC
    LDI16 RP0,0x0080 ; mailbox.c:409      LDI16 RP0,0x0080
.org 0x5CB0
    PUSH16 RP0 ; mailbox.c:410      PUSH16 RP0
.org 0x5CB2
    CALL 0x7521 ; mailbox.c:411      CALL c_61686E385F62616E6B5F72656164
.org 0x5CB5
    ADJSP +8 ; mailbox.c:412      ADJSP +8
.org 0x5CB7
    STXI16 [RP3+12],RP0 ; mailbox.c:413      STXI16 [RP3+12],RP0
.org 0x5CBA
    LDXI16 RP0,[RP3+12] ; mailbox.c:414      LDXI16 RP0,[RP3+12]
.org 0x5CBD
    OR R0,R1 ; mailbox.c:415      OR R0,R1
.org 0x5CBF
    BEQ +10 ; mailbox.c:416      BEQ L_33
.org 0x5CC1
    LDI16 RP0,0x0000 ; mailbox.c:418      LDI16 RP0,0x0000
.org 0x5CC5
    LDI R1,0x00 ; mailbox.c:419      LDI R1,0
.org 0x5CC8
    JMP 0x5EEA ; mailbox.c:420      JMP L_12
.org 0x5CCB
    LDI16 RP0,0x001E ; mailbox.c:423      LDI16 RP0,0x001E
.org 0x5CCF
    PUSH16 RP0 ; mailbox.c:424      PUSH16 RP0
.org 0x5CD1
    LDI16 RP0,0x0090 ; mailbox.c:425      LDI16 RP0,0x0090
.org 0x5CD5
    PUSH16 RP0 ; mailbox.c:426      PUSH16 RP0
.org 0x5CD7
    LDI16 RP0,0x8928 ; mailbox.c:427      LDI16 RP0,c_706174685F6E616D6573
.org 0x5CDB
    PUSH16 RP0 ; mailbox.c:428      PUSH16 RP0
.org 0x5CDD
    LDI16 RP0,0x01A0 ; mailbox.c:429      LDI16 RP0,0x01A0
.org 0x5CE1
    PUSH16 RP0 ; mailbox.c:430      PUSH16 RP0
.org 0x5CE3
    CALL 0x7521 ; mailbox.c:431      CALL c_61686E385F62616E6B5F72656164
.org 0x5CE6
    ADJSP +8 ; mailbox.c:432      ADJSP +8
.org 0x5CE8
    STXI16 [RP3+12],RP0 ; mailbox.c:433      STXI16 [RP3+12],RP0
.org 0x5CEB
    LDXI16 RP0,[RP3+12] ; mailbox.c:434      LDXI16 RP0,[RP3+12]
.org 0x5CEE
    OR R0,R1 ; mailbox.c:435      OR R0,R1
.org 0x5CF0
    BEQ +10 ; mailbox.c:436      BEQ L_35
.org 0x5CF2
    LDI16 RP0,0x0000 ; mailbox.c:438      LDI16 RP0,0x0000
.org 0x5CF6
    LDI R1,0x00 ; mailbox.c:439      LDI R1,0
.org 0x5CF9
    JMP 0x5EEA ; mailbox.c:440      JMP L_12
.org 0x5CFC
    LDI16 RP0,0x001E ; mailbox.c:443      LDI16 RP0,0x001E
.org 0x5D00
    PUSH16 RP0 ; mailbox.c:444      PUSH16 RP0
.org 0x5D02
    LDI16 RP0,0x0230 ; mailbox.c:445      LDI16 RP0,0x0230
.org 0x5D06
    PUSH16 RP0 ; mailbox.c:446      PUSH16 RP0
.org 0x5D08
    LDI16 RP0,0x8880 ; mailbox.c:447      LDI16 RP0,c_73656C6563746564
.org 0x5D0C
    PUSH16 RP0 ; mailbox.c:448      PUSH16 RP0
.org 0x5D0E
    LDI16 RP0,0x0020 ; mailbox.c:449      LDI16 RP0,0x0020
.org 0x5D12
    PUSH16 RP0 ; mailbox.c:450      PUSH16 RP0
.org 0x5D14
    CALL 0x7521 ; mailbox.c:451      CALL c_61686E385F62616E6B5F72656164
.org 0x5D17
    ADJSP +8 ; mailbox.c:452      ADJSP +8
.org 0x5D19
    STXI16 [RP3+12],RP0 ; mailbox.c:453      STXI16 [RP3+12],RP0
.org 0x5D1C
    LDXI16 RP0,[RP3+12] ; mailbox.c:454      LDXI16 RP0,[RP3+12]
.org 0x5D1F
    OR R0,R1 ; mailbox.c:455      OR R0,R1
.org 0x5D21
    BEQ +10 ; mailbox.c:456      BEQ L_37
.org 0x5D23
    LDI16 RP0,0x0000 ; mailbox.c:458      LDI16 RP0,0x0000
.org 0x5D27
    LDI R1,0x00 ; mailbox.c:459      LDI R1,0
.org 0x5D2A
    JMP 0x5EEA ; mailbox.c:460      JMP L_12
.org 0x5D2D
    LDI16 RP0,0x88A0 ; mailbox.c:463      LDI16 RP0,c_7061746873
.org 0x5D31
    LDI16 RP1,0x000E ; mailbox.c:464      LDI16 RP1,14
.org 0x5D35
    ADD16 RP1,RP3 ; mailbox.c:465      ADD16 RP1,RP3
.org 0x5D37
    CALL 0x5F32 ; mailbox.c:466      CALL __os_copy4
.org 0x5D3A
    MOV16 RP0,RP1 ; mailbox.c:467      MOV16 RP0,RP1
.org 0x5D3C
    PUSH16 RP0 ; mailbox.c:468      PUSH16 RP0
.org 0x5D3E
    LDI16 RP0,0x0002 ; mailbox.c:469      LDI16 RP0,0x0002
.org 0x5D42
    MOV16 RP2,RP0 ; mailbox.c:470      MOV16 RP2,RP0
.org 0x5D44
    LDI16 RP0,0x0012 ; mailbox.c:471      LDI16 RP0,18
.org 0x5D48
    ADD16 RP0,RP3 ; mailbox.c:472      ADD16 RP0,RP3
.org 0x5D4A
    STX16 [RP0],RP2 ; mailbox.c:473      STX16 [RP0],RP2
.org 0x5D4C
    LDI16 RP1,0x0000 ; mailbox.c:474      LDI16 RP1,0
.org 0x5D50
    TEST R5,R5 ; mailbox.c:475      TEST R5,R5
.org 0x5D52
    BPL +4 ; mailbox.c:476      BPL +4
.org 0x5D54
    LDI16 RP1,0xFFFF ; mailbox.c:477      LDI16 RP1,65535
.org 0x5D58
    STXI16 [RP0+2],RP1 ; mailbox.c:478      STXI16 [RP0+2],RP1
.org 0x5D5B
    MOV16 RP1,RP0 ; mailbox.c:479      MOV16 RP1,RP0
.org 0x5D5D
    POP16 RP0 ; mailbox.c:480      POP16 RP0
.org 0x5D5F
    PUSH16 RP3 ; mailbox.c:481      PUSH16 RP3
.org 0x5D61
    LDXI16 RP2,[RP0+2] ; mailbox.c:482      LDXI16 RP2,[RP0+2]
.org 0x5D64
    LDXI16 RP3,[RP1+2] ; mailbox.c:483      LDXI16 RP3,[RP1+2]
.org 0x5D67
    CMP16 RP2,RP3 ; mailbox.c:484      CMP16 RP2,RP3
.org 0x5D69
    BLO +16 ; mailbox.c:485      BLO L_43
.org 0x5D6B
    BNE +20 ; mailbox.c:486      BNE L_44
.org 0x5D6D
    LDXI16 RP2,[RP0+0] ; mailbox.c:487      LDXI16 RP2,[RP0+0]
.org 0x5D70
    LDXI16 RP3,[RP1+0] ; mailbox.c:488      LDXI16 RP3,[RP1+0]
.org 0x5D73
    CMP16 RP2,RP3 ; mailbox.c:489      CMP16 RP2,RP3
.org 0x5D75
    BLO +4 ; mailbox.c:490      BLO L_43
.org 0x5D77
    BNE +8 ; mailbox.c:491      BNE L_44
.org 0x5D79
    JR +12 ; mailbox.c:492      JR L_45
.org 0x5D7B
    LDI16 RP0,0x0001 ; mailbox.c:494      LDI16 RP0,1
.org 0x5D7F
    JR +10 ; mailbox.c:495      JR L_46
.org 0x5D81
    LDI16 RP0,0x0001 ; mailbox.c:497      LDI16 RP0,1
.org 0x5D85
    JR +4 ; mailbox.c:498      JR L_46
.org 0x5D87
    LDI16 RP0,0x0000 ; mailbox.c:500      LDI16 RP0,0
.org 0x5D8B
    POP16 RP3 ; mailbox.c:502      POP16 RP3
.org 0x5D8D
    OR R0,R1 ; mailbox.c:503      OR R0,R1
.org 0x5D8F
    BNE +114 ; mailbox.c:504      BNE L_41
.org 0x5D91
    LDI16 RP0,0x88A0 ; mailbox.c:506      LDI16 RP0,c_7061746873
.org 0x5D95
    LDI16 RP1,0x0040 ; mailbox.c:507      LDI16 RP1,0x0040
.org 0x5D99
    ADD16 RP0,RP1 ; mailbox.c:508      ADD16 RP0,RP1
.org 0x5D9B
    LDI16 RP1,0x0016 ; mailbox.c:509      LDI16 RP1,22
.org 0x5D9F
    ADD16 RP1,RP3 ; mailbox.c:510      ADD16 RP1,RP3
.org 0x5DA1
    CALL 0x5F32 ; mailbox.c:511      CALL __os_copy4
.org 0x5DA4
    MOV16 RP0,RP1 ; mailbox.c:512      MOV16 RP0,RP1
.org 0x5DA6
    PUSH16 RP0 ; mailbox.c:513      PUSH16 RP0
.org 0x5DA8
    LDI16 RP0,0x0002 ; mailbox.c:514      LDI16 RP0,0x0002
.org 0x5DAC
    MOV16 RP2,RP0 ; mailbox.c:515      MOV16 RP2,RP0
.org 0x5DAE
    LDI16 RP0,0x001A ; mailbox.c:516      LDI16 RP0,26
.org 0x5DB2
    ADD16 RP0,RP3 ; mailbox.c:517      ADD16 RP0,RP3
.org 0x5DB4
    STX16 [RP0],RP2 ; mailbox.c:518      STX16 [RP0],RP2
.org 0x5DB6
    LDI16 RP1,0x0000 ; mailbox.c:519      LDI16 RP1,0
.org 0x5DBA
    TEST R5,R5 ; mailbox.c:520      TEST R5,R5
.org 0x5DBC
    BPL +4 ; mailbox.c:521      BPL +4
.org 0x5DBE
    LDI16 RP1,0xFFFF ; mailbox.c:522      LDI16 RP1,65535
.org 0x5DC2
    STXI16 [RP0+2],RP1 ; mailbox.c:523      STXI16 [RP0+2],RP1
.org 0x5DC5
    MOV16 RP1,RP0 ; mailbox.c:524      MOV16 RP1,RP0
.org 0x5DC7
    POP16 RP0 ; mailbox.c:525      POP16 RP0
.org 0x5DC9
    PUSH16 RP3 ; mailbox.c:526      PUSH16 RP3
.org 0x5DCB
    LDXI16 RP2,[RP0+2] ; mailbox.c:527      LDXI16 RP2,[RP0+2]
.org 0x5DCE
    LDXI16 RP3,[RP1+2] ; mailbox.c:528      LDXI16 RP3,[RP1+2]
.org 0x5DD1
    CMP16 RP2,RP3 ; mailbox.c:529      CMP16 RP2,RP3
.org 0x5DD3
    BLO +16 ; mailbox.c:530      BLO L_47
.org 0x5DD5
    BNE +20 ; mailbox.c:531      BNE L_48
.org 0x5DD7
    LDXI16 RP2,[RP0+0] ; mailbox.c:532      LDXI16 RP2,[RP0+0]
.org 0x5DDA
    LDXI16 RP3,[RP1+0] ; mailbox.c:533      LDXI16 RP3,[RP1+0]
.org 0x5DDD
    CMP16 RP2,RP3 ; mailbox.c:534      CMP16 RP2,RP3
.org 0x5DDF
    BLO +4 ; mailbox.c:535      BLO L_47
.org 0x5DE1
    BNE +8 ; mailbox.c:536      BNE L_48
.org 0x5DE3
    JR +12 ; mailbox.c:537      JR L_49
.org 0x5DE5
    LDI16 RP0,0x0001 ; mailbox.c:539      LDI16 RP0,1
.org 0x5DE9
    JR +10 ; mailbox.c:540      JR L_50
.org 0x5DEB
    LDI16 RP0,0x0001 ; mailbox.c:542      LDI16 RP0,1
.org 0x5DEF
    JR +4 ; mailbox.c:543      JR L_50
.org 0x5DF1
    LDI16 RP0,0x0000 ; mailbox.c:545      LDI16 RP0,0
.org 0x5DF5
    POP16 RP3 ; mailbox.c:547      POP16 RP3
.org 0x5DF7
    OR R0,R1 ; mailbox.c:548      OR R0,R1
.org 0x5DF9
    LDI16 RP0,0x0000 ; mailbox.c:549      LDI16 RP0,0
.org 0x5DFD
    BEQ +2 ; mailbox.c:550      BEQ +2
.org 0x5DFF
    INC16 RP0 ; mailbox.c:551      INC16 RP0
.org 0x5E01
    JR +4 ; mailbox.c:552      JR L_42
.org 0x5E03
    LDI16 RP0,0x0001 ; mailbox.c:554      LDI16 RP0,1
.org 0x5E07
    OR R0,R1 ; mailbox.c:556      OR R0,R1
.org 0x5E09
    BEQ +10 ; mailbox.c:557      BEQ L_39
.org 0x5E0B
    LDI16 RP0,0x0000 ; mailbox.c:559      LDI16 RP0,0x0000
.org 0x5E0F
    LDI R1,0x00 ; mailbox.c:560      LDI R1,0
.org 0x5E12
    JMP 0x5EEA ; mailbox.c:561      JMP L_12
.org 0x5E15
    MOV16 RP0,RP3 ; mailbox.c:564      MOV16 RP0,RP3
.org 0x5E17
    LDI16 RP1,0x0003 ; mailbox.c:565      LDI16 RP1,0x0003
.org 0x5E1B
    ADD16 RP0,RP1 ; mailbox.c:566      ADD16 RP0,RP1
.org 0x5E1D
    LDX R0,[RP0] ; mailbox.c:567      LDX R0,[RP0]
.org 0x5E1F
    LDI R1,0x00 ; mailbox.c:568      LDI R1,0
.org 0x5E22
    LDI R1,0x00 ; mailbox.c:569      LDI R1,0
.org 0x5E25
    ST [0x885B],R0 ; mailbox.c:570      ST [c_616374697665+0],R0
.org 0x5E29
    LDI16 RP0,0x885C ; mailbox.c:571      LDI16 RP0,c_6465707468
.org 0x5E2D
    PUSH16 RP0 ; mailbox.c:572      PUSH16 RP0
.org 0x5E2F
    MOV16 RP0,RP3 ; mailbox.c:573      MOV16 RP0,RP3
.org 0x5E31
    LDI16 RP1,0x0004 ; mailbox.c:574      LDI16 RP1,0x0004
.org 0x5E35
    ADD16 RP0,RP1 ; mailbox.c:575      ADD16 RP0,RP1
.org 0x5E37
    LDX R0,[RP0] ; mailbox.c:576      LDX R0,[RP0]
.org 0x5E39
    LDI R1,0x00 ; mailbox.c:577      LDI R1,0
.org 0x5E3C
    LDI R1,0x00 ; mailbox.c:578      LDI R1,0
.org 0x5E3F
    POP16 RP1 ; mailbox.c:579      POP16 RP1
.org 0x5E41
    STX [RP1],R0 ; mailbox.c:580      STX [RP1],R0
.org 0x5E43
    LDI16 RP0,0x885C ; mailbox.c:581      LDI16 RP0,c_6465707468
.org 0x5E47
    INC16 RP0 ; mailbox.c:582      INC16 RP0
.org 0x5E49
    PUSH16 RP0 ; mailbox.c:583      PUSH16 RP0
.org 0x5E4B
    MOV16 RP0,RP3 ; mailbox.c:584      MOV16 RP0,RP3
.org 0x5E4D
    LDI16 RP1,0x0005 ; mailbox.c:585      LDI16 RP1,0x0005
.org 0x5E51
    ADD16 RP0,RP1 ; mailbox.c:586      ADD16 RP0,RP1
.org 0x5E53
    LDX R0,[RP0] ; mailbox.c:587      LDX R0,[RP0]
.org 0x5E55
    LDI R1,0x00 ; mailbox.c:588      LDI R1,0
.org 0x5E58
    LDI R1,0x00 ; mailbox.c:589      LDI R1,0
.org 0x5E5B
    POP16 RP1 ; mailbox.c:590      POP16 RP1
.org 0x5E5D
    STX [RP1],R0 ; mailbox.c:591      STX [RP1],R0
.org 0x5E5F
    LDI16 RP0,0x885E ; mailbox.c:592      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5E63
    PUSH16 RP0 ; mailbox.c:593      PUSH16 RP0
.org 0x5E65
    MOV16 RP0,RP3 ; mailbox.c:594      MOV16 RP0,RP3
.org 0x5E67
    LDI16 RP1,0x0006 ; mailbox.c:595      LDI16 RP1,0x0006
.org 0x5E6B
    ADD16 RP0,RP1 ; mailbox.c:596      ADD16 RP0,RP1
.org 0x5E6D
    LDX R0,[RP0] ; mailbox.c:597      LDX R0,[RP0]
.org 0x5E6F
    LDI R1,0x00 ; mailbox.c:598      LDI R1,0
.org 0x5E72
    LDI R1,0x00 ; mailbox.c:599      LDI R1,0
.org 0x5E75
    POP16 RP1 ; mailbox.c:600      POP16 RP1
.org 0x5E77
    STX [RP1],R0 ; mailbox.c:601      STX [RP1],R0
.org 0x5E79
    LDI16 RP0,0x885E ; mailbox.c:602      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5E7D
    INC16 RP0 ; mailbox.c:603      INC16 RP0
.org 0x5E7F
    PUSH16 RP0 ; mailbox.c:604      PUSH16 RP0
.org 0x5E81
    MOV16 RP0,RP3 ; mailbox.c:605      MOV16 RP0,RP3
.org 0x5E83
    LDI16 RP1,0x0007 ; mailbox.c:606      LDI16 RP1,0x0007
.org 0x5E87
    ADD16 RP0,RP1 ; mailbox.c:607      ADD16 RP0,RP1
.org 0x5E89
    LDX R0,[RP0] ; mailbox.c:608      LDX R0,[RP0]
.org 0x5E8B
    LDI R1,0x00 ; mailbox.c:609      LDI R1,0
.org 0x5E8E
    LDI R1,0x00 ; mailbox.c:610      LDI R1,0
.org 0x5E91
    POP16 RP1 ; mailbox.c:611      POP16 RP1
.org 0x5E93
    STX [RP1],R0 ; mailbox.c:612      STX [RP1],R0
.org 0x5E95
    LDI16 RP0,0x8849 ; mailbox.c:613      LDI16 RP0,c_637572736F72
.org 0x5E99
    PUSH16 RP0 ; mailbox.c:614      PUSH16 RP0
.org 0x5E9B
    MOV16 RP0,RP3 ; mailbox.c:615      MOV16 RP0,RP3
.org 0x5E9D
    LDI16 RP1,0x0008 ; mailbox.c:616      LDI16 RP1,0x0008
.org 0x5EA1
    ADD16 RP0,RP1 ; mailbox.c:617      ADD16 RP0,RP1
.org 0x5EA3
    PUSH16 RP0 ; mailbox.c:618      PUSH16 RP0
.org 0x5EA5
    CALL 0x2DEF ; mailbox.c:619      CALL c_6765743136
.org 0x5EA8
    ADJSP +2 ; mailbox.c:620      ADJSP +2
.org 0x5EAA
    POP16 RP1 ; mailbox.c:621      POP16 RP1
.org 0x5EAC
    STX16 [RP1],RP0 ; mailbox.c:622      STX16 [RP1],RP0
.org 0x5EAE
    LDI16 RP0,0x8849 ; mailbox.c:623      LDI16 RP0,c_637572736F72
.org 0x5EB2
    INC16 RP0 ; mailbox.c:624      INC16 RP0
.org 0x5EB4
    INC16 RP0 ; mailbox.c:625      INC16 RP0
.org 0x5EB6
    PUSH16 RP0 ; mailbox.c:626      PUSH16 RP0
.org 0x5EB8
    MOV16 RP0,RP3 ; mailbox.c:627      MOV16 RP0,RP3
.org 0x5EBA
    LDI16 RP1,0x000A ; mailbox.c:628      LDI16 RP1,0x000A
.org 0x5EBE
    ADD16 RP0,RP1 ; mailbox.c:629      ADD16 RP0,RP1
.org 0x5EC0
    PUSH16 RP0 ; mailbox.c:630      PUSH16 RP0
.org 0x5EC2
    CALL 0x2DEF ; mailbox.c:631      CALL c_6765743136
.org 0x5EC5
    ADJSP +2 ; mailbox.c:632      ADJSP +2
.org 0x5EC7
    POP16 RP1 ; mailbox.c:633      POP16 RP1
.org 0x5EC9
    STX16 [RP1],RP0 ; mailbox.c:634      STX16 [RP1],RP0
.org 0x5ECB
    MOV16 RP0,RP3 ; mailbox.c:635      MOV16 RP0,RP3
.org 0x5ECD
    INC16 RP0 ; mailbox.c:636      INC16 RP0
.org 0x5ECF
    INC16 RP0 ; mailbox.c:637      INC16 RP0
.org 0x5ED1
    LDX R0,[RP0] ; mailbox.c:638      LDX R0,[RP0]
.org 0x5ED3
    LDI R1,0x00 ; mailbox.c:639      LDI R1,0
.org 0x5ED6
    LDI R1,0x00 ; mailbox.c:640      LDI R1,0
.org 0x5ED9
    ST [0x8844],R0 ; mailbox.c:641      ST [c_6D61696C626F785F6D6F6465+0],R0
.org 0x5EDD
    LDI16 RP0,0x0001 ; mailbox.c:642      LDI16 RP0,0x0001
.org 0x5EE1
    LDI R1,0x00 ; mailbox.c:643      LDI R1,0
.org 0x5EE4
    JR +4 ; mailbox.c:644      JR L_12
.org 0x5EE6
    LDI16 RP0,0x0000 ; mailbox.c:646      LDI16 RP0,0
.org 0x5EEA
    LDI16 RP1,0x001E ; mailbox.c:648      LDI16 RP1,30
.org 0x5EEE
    ADD16 RP3,RP1 ; mailbox.c:649      ADD16 RP3,RP1
.org 0x5EF0
    RET ; mailbox.c:650      RET
.org 0x5EF1
    LDI16 RP1,0x000E ; mailbox.c:654      LDI16 RP1,14
.org 0x5EF5
    SUB16 RP3,RP1 ; mailbox.c:655      SUB16 RP3,RP1
.org 0x5EF7
    LDI16 RP1,0xA000 ; mailbox.c:656      LDI16 RP1,0xA000
.org 0x5EFB
    CMP16 RP3,RP1 ; mailbox.c:657      CMP16 RP3,RP1
.org 0x5EFD
    BLO +48 ; mailbox.c:658      BLO __frame_fault
.org 0x5EFF
    LDI16 RP0,0x0000 ; mailbox.c:662      LDI16 RP0,0x0000
.org 0x5F03
    LDI R1,0x00 ; mailbox.c:663      LDI R1,0
.org 0x5F06
    STXI [RP3+0],R0 ; mailbox.c:664      STXI [RP3+0],R0
.org 0x5F09
    LDI16 RP0,0x001E ; mailbox.c:666      LDI16 RP0,0x001E
.org 0x5F0D
    PUSH16 RP0 ; mailbox.c:667      PUSH16 RP0
.org 0x5F0F
    LDI16 RP0,0x0000 ; mailbox.c:668      LDI16 RP0,0x0000
.org 0x5F13
    PUSH16 RP0 ; mailbox.c:669      PUSH16 RP0
.org 0x5F15
    MOV16 RP0,RP3 ; mailbox.c:670      MOV16 RP0,RP3
.org 0x5F17
    PUSH16 RP0 ; mailbox.c:671      PUSH16 RP0
.org 0x5F19
    LDI16 RP0,0x0001 ; mailbox.c:672      LDI16 RP0,0x0001
.org 0x5F1D
    PUSH16 RP0 ; mailbox.c:673      PUSH16 RP0
.org 0x5F1F
    CALL 0x765F ; mailbox.c:674      CALL c_61686E385F62616E6B5F7772697465
.org 0x5F22
    ADJSP +8 ; mailbox.c:675      ADJSP +8
.org 0x5F24
    LDI16 RP0,0x0000 ; mailbox.c:677      LDI16 RP0,0
.org 0x5F28
    LDI16 RP1,0x000E ; mailbox.c:679      LDI16 RP1,14
.org 0x5F2C
    ADD16 RP3,RP1 ; mailbox.c:680      ADD16 RP3,RP1
.org 0x5F2E
    RET ; mailbox.c:681      RET
.org 0x5F2F
    HALT ; mailbox.c:683      HALT
.org 0x5F30
    JR -3 ; mailbox.c:684      JR __frame_fault
.org 0x5F32
    LDXI16 RP2,[RP0+0] ; mailbox.c:686      LDXI16 RP2,[RP0+0]
.org 0x5F35
    STXI16 [RP1+0],RP2 ; mailbox.c:687      STXI16 [RP1+0],RP2
.org 0x5F38
    LDXI16 RP2,[RP0+2] ; mailbox.c:688      LDXI16 RP2,[RP0+2]
.org 0x5F3B
    STXI16 [RP1+2],RP2 ; mailbox.c:689      STXI16 [RP1+2],RP2
.org 0x5F3E
    RET ; mailbox.c:690      RET
.org 0x5F3F
    LDI16 RP1,0x0006 ; main.c:90      LDI16 RP1,6
.org 0x5F43
    SUB16 RP3,RP1 ; main.c:91      SUB16 RP3,RP1
.org 0x5F45
    LDI16 RP1,0xA000 ; main.c:92      LDI16 RP1,0xA000
.org 0x5F49
    CMP16 RP3,RP1 ; main.c:93      CMP16 RP3,RP1
.org 0x5F4B
    BHS +3 ; main.c:94      BHS +3
.org 0x5F4D
    JMP 0x6B2A ; main.c:95      JMP __frame_fault
.org 0x5F50
    LDI16 RP1,0x0006 ; main.c:96      LDI16 RP1,6
.org 0x5F54
    ADD16 RP3,RP1 ; main.c:97      ADD16 RP3,RP1
.org 0x5F56
    RET ; main.c:98      RET
.org 0x5F57
    LDI16 RP1,0x000C ; main.c:102      LDI16 RP1,12
.org 0x5F5B
    SUB16 RP3,RP1 ; main.c:103      SUB16 RP3,RP1
.org 0x5F5D
    LDI16 RP1,0xA000 ; main.c:104      LDI16 RP1,0xA000
.org 0x5F61
    CMP16 RP3,RP1 ; main.c:105      CMP16 RP3,RP1
.org 0x5F63
    BHS +3 ; main.c:106      BHS +3
.org 0x5F65
    JMP 0x6B2A ; main.c:107      JMP __frame_fault
.org 0x5F68
    LDS16 RP0,[SP+2] ; main.c:108      LDS16 RP0,[SP+2]
.org 0x5F6B
    STXI [RP3+0],R0 ; main.c:109      STXI [RP3+0],R0
.org 0x5F6E
    LDI16 RP0,0x88A0 ; main.c:112      LDI16 RP0,c_7061746873
.org 0x5F72
    PUSH16 RP0 ; main.c:113      PUSH16 RP0
.org 0x5F74
    LDXI R0,[RP3+0] ; main.c:114      LDXI R0,[RP3+0]
.org 0x5F77
    LDI R1,0x00 ; main.c:115      LDI R1,0
.org 0x5F7A
    LDI R2,0x04 ; main.c:116      LDI R2,4
.org 0x5F7D
    SHL R0 ; main.c:118      SHL R0
.org 0x5F7F
    RCL R1 ; main.c:119      RCL R1
.org 0x5F81
    DEC R2 ; main.c:120      DEC R2
.org 0x5F83
    BNE -8 ; main.c:121      BNE L_4
.org 0x5F85
    PUSH16 RP0 ; main.c:122      PUSH16 RP0
.org 0x5F87
    LDI16 RP0,0x885C ; main.c:123      LDI16 RP0,c_6465707468
.org 0x5F8B
    LDXI R2,[RP3+0] ; main.c:124      LDXI R2,[RP3+0]
.org 0x5F8E
    LDI R3,0x00 ; main.c:125      LDI R3,0
.org 0x5F91
    ADD16 RP0,RP1 ; main.c:126      ADD16 RP0,RP1
.org 0x5F93
    LDX R0,[RP0] ; main.c:127      LDX R0,[RP0]
.org 0x5F95
    LDI R1,0x00 ; main.c:128      LDI R1,0
.org 0x5F98
    MOV16 RP1,RP0 ; main.c:129      MOV16 RP1,RP0
.org 0x5F9A
    POP16 RP0 ; main.c:130      POP16 RP0
.org 0x5F9C
    ADD16 RP0,RP1 ; main.c:131      ADD16 RP0,RP1
.org 0x5F9E
    MOV16 RP1,RP0 ; main.c:132      MOV16 RP1,RP0
.org 0x5FA0
    POP16 RP0 ; main.c:133      POP16 RP0
.org 0x5FA2
    ADD16 RP1,RP1 ; main.c:134      ADD16 RP1,RP1
.org 0x5FA4
    ADD16 RP1,RP1 ; main.c:135      ADD16 RP1,RP1
.org 0x5FA6
    ADD16 RP0,RP1 ; main.c:136      ADD16 RP0,RP1
.org 0x5FA8
    LDI16 RP1,0x0008 ; main.c:137      LDI16 RP1,8
.org 0x5FAC
    ADD16 RP1,RP3 ; main.c:138      ADD16 RP1,RP3
.org 0x5FAE
    CALL 0x6B8A ; main.c:139      CALL __os_copy4
.org 0x5FB1
    MOV16 RP0,RP1 ; main.c:140      MOV16 RP0,RP1
.org 0x5FB3
    LDS16 RP1,[SP+4] ; main.c:141      LDS16 RP1,[SP+4]
.org 0x5FB6
    CALL 0x6B8A ; main.c:142      CALL __os_copy4
.org 0x5FB9
    JR +13 ; main.c:143      JR L_1
.org 0x5FBB
    LDS16 RP1,[SP+4] ; main.c:145      LDS16 RP1,[SP+4]
.org 0x5FBE
    LDI16 RP0,0x0000 ; main.c:146      LDI16 RP0,0
.org 0x5FC2
    STXI16 [RP1+0],RP0 ; main.c:147      STXI16 [RP1+0],RP0
.org 0x5FC5
    STXI16 [RP1+2],RP0 ; main.c:148      STXI16 [RP1+2],RP0
.org 0x5FC8
    LDI16 RP1,0x000C ; main.c:150      LDI16 RP1,12
.org 0x5FCC
    ADD16 RP3,RP1 ; main.c:151      ADD16 RP3,RP1
.org 0x5FCE
    RET ; main.c:152      RET
.org 0x5FCF
    LDI16 RP1,0x0008 ; main.c:156      LDI16 RP1,8
.org 0x5FD3
    SUB16 RP3,RP1 ; main.c:157      SUB16 RP3,RP1
.org 0x5FD5
    LDI16 RP1,0xA000 ; main.c:158      LDI16 RP1,0xA000
.org 0x5FD9
    CMP16 RP3,RP1 ; main.c:159      CMP16 RP3,RP1
.org 0x5FDB
    BHS +3 ; main.c:160      BHS +3
.org 0x5FDD
    JMP 0x6B2A ; main.c:161      JMP __frame_fault
.org 0x5FE0
    LDS16 RP0,[SP+2] ; main.c:162      LDS16 RP0,[SP+2]
.org 0x5FE3
    STXI [RP3+0],R0 ; main.c:163      STXI [RP3+0],R0
.org 0x5FE6
    LDI16 RP0,0x0000 ; main.c:166      LDI16 RP0,0
.org 0x5FEA
    LDI16 RP1,0x0008 ; main.c:168      LDI16 RP1,8
.org 0x5FEE
    ADD16 RP3,RP1 ; main.c:169      ADD16 RP3,RP1
.org 0x5FF0
    RET ; main.c:170      RET
.org 0x5FF1
    LDI16 RP1,0x0008 ; main.c:174      LDI16 RP1,8
.org 0x5FF5
    SUB16 RP3,RP1 ; main.c:175      SUB16 RP3,RP1
.org 0x5FF7
    LDI16 RP1,0xA000 ; main.c:176      LDI16 RP1,0xA000
.org 0x5FFB
    CMP16 RP3,RP1 ; main.c:177      CMP16 RP3,RP1
.org 0x5FFD
    BHS +3 ; main.c:178      BHS +3
.org 0x5FFF
    JMP 0x6B2A ; main.c:179      JMP __frame_fault
.org 0x6002
    LDS16 RP0,[SP+4] ; main.c:180      LDS16 RP0,[SP+4]
.org 0x6005
    STXI16 [RP3+0],RP0 ; main.c:181      STXI16 [RP3+0],RP0
.org 0x6008
    LDS16 RP0,[SP+2] ; main.c:182      LDS16 RP0,[SP+2]
.org 0x600B
    STXI16 [RP3+2],RP0 ; main.c:183      STXI16 [RP3+2],RP0
.org 0x600E
    LDI16 RP0,0x0000 ; main.c:187      LDI16 RP0,0x0000
.org 0x6012
    LDI R1,0x00 ; main.c:188      LDI R1,0
.org 0x6015
    STXI [RP3+5],R0 ; main.c:189      STXI [RP3+5],R0
.org 0x6018
    LDI16 RP0,0x0000 ; main.c:192      LDI16 RP0,0x0000
.org 0x601C
    LDI R1,0x00 ; main.c:193      LDI R1,0
.org 0x601F
    STXI [RP3+4],R0 ; main.c:194      STXI [RP3+4],R0
.org 0x6022
    LDXI R0,[RP3+4] ; main.c:196      LDXI R0,[RP3+4]
.org 0x6025
    LDI R1,0x00 ; main.c:197      LDI R1,0
.org 0x6028
    LDI16 RP1,0x0008 ; main.c:198      LDI16 RP1,0x0008
.org 0x602C
    CMP16 RP0,RP1 ; main.c:199      CMP16 RP0,RP1
.org 0x602E
    BGE +94 ; main.c:200      BGE L_16
.org 0x6030
    LDXI16 RP0,[RP3+0] ; main.c:202      LDXI16 RP0,[RP3+0]
.org 0x6033
    LDXI R2,[RP3+4] ; main.c:203      LDXI R2,[RP3+4]
.org 0x6036
    LDI R3,0x00 ; main.c:204      LDI R3,0
.org 0x6039
    ADD16 RP0,RP1 ; main.c:205      ADD16 RP0,RP1
.org 0x603B
    LDX R0,[RP0] ; main.c:206      LDX R0,[RP0]
.org 0x603D
    LDI R1,0x00 ; main.c:207      LDI R1,0
.org 0x6040
    LDI16 RP1,0x0020 ; main.c:208      LDI16 RP1,0x0020
.org 0x6044
    CMP16 RP0,RP1 ; main.c:209      CMP16 RP0,RP1
.org 0x6046
    BEQ +54 ; main.c:210      BEQ L_17
.org 0x6048
    LDXI16 RP0,[RP3+2] ; main.c:212      LDXI16 RP0,[RP3+2]
.org 0x604B
    PUSH16 RP0 ; main.c:213      PUSH16 RP0
.org 0x604D
    LDXI R0,[RP3+5] ; main.c:214      LDXI R0,[RP3+5]
.org 0x6050
    LDI R1,0x00 ; main.c:215      LDI R1,0
.org 0x6053
    MOV16 RP2,RP0 ; main.c:216      MOV16 RP2,RP0
.org 0x6055
    INC16 RP0 ; main.c:217      INC16 RP0
.org 0x6057
    LDI R1,0x00 ; main.c:218      LDI R1,0
.org 0x605A
    STXI [RP3+5],R0 ; main.c:219      STXI [RP3+5],R0
.org 0x605D
    MOV16 RP0,RP2 ; main.c:220      MOV16 RP0,RP2
.org 0x605F
    MOV16 RP1,RP0 ; main.c:221      MOV16 RP1,RP0
.org 0x6061
    POP16 RP0 ; main.c:222      POP16 RP0
.org 0x6063
    ADD16 RP0,RP1 ; main.c:223      ADD16 RP0,RP1
.org 0x6065
    PUSH16 RP0 ; main.c:224      PUSH16 RP0
.org 0x6067
    LDXI16 RP0,[RP3+0] ; main.c:225      LDXI16 RP0,[RP3+0]
.org 0x606A
    LDXI R2,[RP3+4] ; main.c:226      LDXI R2,[RP3+4]
.org 0x606D
    LDI R3,0x00 ; main.c:227      LDI R3,0
.org 0x6070
    ADD16 RP0,RP1 ; main.c:228      ADD16 RP0,RP1
.org 0x6072
    LDX R0,[RP0] ; main.c:229      LDX R0,[RP0]
.org 0x6074
    LDI R1,0x00 ; main.c:230      LDI R1,0
.org 0x6077
    LDI R1,0x00 ; main.c:231      LDI R1,0
.org 0x607A
    POP16 RP1 ; main.c:232      POP16 RP1
.org 0x607C
    STX [RP1],R0 ; main.c:233      STX [RP1],R0
.org 0x607E
    LDXI R0,[RP3+4] ; main.c:236      LDXI R0,[RP3+4]
.org 0x6081
    LDI R1,0x00 ; main.c:237      LDI R1,0
.org 0x6084
    INC16 RP0 ; main.c:238      INC16 RP0
.org 0x6086
    LDI R1,0x00 ; main.c:239      LDI R1,0
.org 0x6089
    STXI [RP3+4],R0 ; main.c:240      STXI [RP3+4],R0
.org 0x608C
    JR -108 ; main.c:241      JR L_14
.org 0x608E
    LDXI16 RP0,[RP3+0] ; main.c:245      LDXI16 RP0,[RP3+0]
.org 0x6091
    LDI16 RP1,0x0008 ; main.c:246      LDI16 RP1,0x0008
.org 0x6095
    ADD16 RP0,RP1 ; main.c:247      ADD16 RP0,RP1
.org 0x6097
    LDX R0,[RP0] ; main.c:248      LDX R0,[RP0]
.org 0x6099
    LDI R1,0x00 ; main.c:249      LDI R1,0
.org 0x609C
    LDI16 RP1,0x0020 ; main.c:250      LDI16 RP1,0x0020
.org 0x60A0
    CMP16 RP0,RP1 ; main.c:251      CMP16 RP0,RP1
.org 0x60A2
    BNE +3 ; main.c:252      BNE +3
.org 0x60A4
    JMP 0x6147 ; main.c:253      JMP L_19
.org 0x60A7
    LDXI16 RP0,[RP3+2] ; main.c:254      LDXI16 RP0,[RP3+2]
.org 0x60AA
    PUSH16 RP0 ; main.c:255      PUSH16 RP0
.org 0x60AC
    LDXI R0,[RP3+5] ; main.c:256      LDXI R0,[RP3+5]
.org 0x60AF
    LDI R1,0x00 ; main.c:257      LDI R1,0
.org 0x60B2
    MOV16 RP2,RP0 ; main.c:258      MOV16 RP2,RP0
.org 0x60B4
    INC16 RP0 ; main.c:259      INC16 RP0
.org 0x60B6
    LDI R1,0x00 ; main.c:260      LDI R1,0
.org 0x60B9
    STXI [RP3+5],R0 ; main.c:261      STXI [RP3+5],R0
.org 0x60BC
    MOV16 RP0,RP2 ; main.c:262      MOV16 RP0,RP2
.org 0x60BE
    MOV16 RP1,RP0 ; main.c:263      MOV16 RP1,RP0
.org 0x60C0
    POP16 RP0 ; main.c:264      POP16 RP0
.org 0x60C2
    ADD16 RP0,RP1 ; main.c:265      ADD16 RP0,RP1
.org 0x60C4
    PUSH16 RP0 ; main.c:266      PUSH16 RP0
.org 0x60C6
    LDI16 RP0,0x002E ; main.c:267      LDI16 RP0,0x002E
.org 0x60CA
    LDI R1,0x00 ; main.c:268      LDI R1,0
.org 0x60CD
    POP16 RP1 ; main.c:269      POP16 RP1
.org 0x60CF
    STX [RP1],R0 ; main.c:270      STX [RP1],R0
.org 0x60D1
    LDI16 RP0,0x0008 ; main.c:271      LDI16 RP0,0x0008
.org 0x60D5
    LDI R1,0x00 ; main.c:272      LDI R1,0
.org 0x60D8
    STXI [RP3+4],R0 ; main.c:273      STXI [RP3+4],R0
.org 0x60DB
    LDXI R0,[RP3+4] ; main.c:275      LDXI R0,[RP3+4]
.org 0x60DE
    LDI R1,0x00 ; main.c:276      LDI R1,0
.org 0x60E1
    LDI16 RP1,0x000B ; main.c:277      LDI16 RP1,0x000B
.org 0x60E5
    CMP16 RP0,RP1 ; main.c:278      CMP16 RP0,RP1
.org 0x60E7
    BGE +94 ; main.c:279      BGE L_25
.org 0x60E9
    LDXI16 RP0,[RP3+0] ; main.c:281      LDXI16 RP0,[RP3+0]
.org 0x60EC
    LDXI R2,[RP3+4] ; main.c:282      LDXI R2,[RP3+4]
.org 0x60EF
    LDI R3,0x00 ; main.c:283      LDI R3,0
.org 0x60F2
    ADD16 RP0,RP1 ; main.c:284      ADD16 RP0,RP1
.org 0x60F4
    LDX R0,[RP0] ; main.c:285      LDX R0,[RP0]
.org 0x60F6
    LDI R1,0x00 ; main.c:286      LDI R1,0
.org 0x60F9
    LDI16 RP1,0x0020 ; main.c:287      LDI16 RP1,0x0020
.org 0x60FD
    CMP16 RP0,RP1 ; main.c:288      CMP16 RP0,RP1
.org 0x60FF
    BEQ +54 ; main.c:289      BEQ L_26
.org 0x6101
    LDXI16 RP0,[RP3+2] ; main.c:291      LDXI16 RP0,[RP3+2]
.org 0x6104
    PUSH16 RP0 ; main.c:292      PUSH16 RP0
.org 0x6106
    LDXI R0,[RP3+5] ; main.c:293      LDXI R0,[RP3+5]
.org 0x6109
    LDI R1,0x00 ; main.c:294      LDI R1,0
.org 0x610C
    MOV16 RP2,RP0 ; main.c:295      MOV16 RP2,RP0
.org 0x610E
    INC16 RP0 ; main.c:296      INC16 RP0
.org 0x6110
    LDI R1,0x00 ; main.c:297      LDI R1,0
.org 0x6113
    STXI [RP3+5],R0 ; main.c:298      STXI [RP3+5],R0
.org 0x6116
    MOV16 RP0,RP2 ; main.c:299      MOV16 RP0,RP2
.org 0x6118
    MOV16 RP1,RP0 ; main.c:300      MOV16 RP1,RP0
.org 0x611A
    POP16 RP0 ; main.c:301      POP16 RP0
.org 0x611C
    ADD16 RP0,RP1 ; main.c:302      ADD16 RP0,RP1
.org 0x611E
    PUSH16 RP0 ; main.c:303      PUSH16 RP0
.org 0x6120
    LDXI16 RP0,[RP3+0] ; main.c:304      LDXI16 RP0,[RP3+0]
.org 0x6123
    LDXI R2,[RP3+4] ; main.c:305      LDXI R2,[RP3+4]
.org 0x6126
    LDI R3,0x00 ; main.c:306      LDI R3,0
.org 0x6129
    ADD16 RP0,RP1 ; main.c:307      ADD16 RP0,RP1
.org 0x612B
    LDX R0,[RP0] ; main.c:308      LDX R0,[RP0]
.org 0x612D
    LDI R1,0x00 ; main.c:309      LDI R1,0
.org 0x6130
    LDI R1,0x00 ; main.c:310      LDI R1,0
.org 0x6133
    POP16 RP1 ; main.c:311      POP16 RP1
.org 0x6135
    STX [RP1],R0 ; main.c:312      STX [RP1],R0
.org 0x6137
    LDXI R0,[RP3+4] ; main.c:315      LDXI R0,[RP3+4]
.org 0x613A
    LDI R1,0x00 ; main.c:316      LDI R1,0
.org 0x613D
    INC16 RP0 ; main.c:317      INC16 RP0
.org 0x613F
    LDI R1,0x00 ; main.c:318      LDI R1,0
.org 0x6142
    STXI [RP3+4],R0 ; main.c:319      STXI [RP3+4],R0
.org 0x6145
    JR -108 ; main.c:320      JR L_23
.org 0x6147
    LDXI16 RP0,[RP3+2] ; main.c:326      LDXI16 RP0,[RP3+2]
.org 0x614A
    LDXI R2,[RP3+5] ; main.c:327      LDXI R2,[RP3+5]
.org 0x614D
    LDI R3,0x00 ; main.c:328      LDI R3,0
.org 0x6150
    ADD16 RP0,RP1 ; main.c:329      ADD16 RP0,RP1
.org 0x6152
    PUSH16 RP0 ; main.c:330      PUSH16 RP0
.org 0x6154
    LDI16 RP0,0x0000 ; main.c:331      LDI16 RP0,0x0000
.org 0x6158
    LDI R1,0x00 ; main.c:332      LDI R1,0
.org 0x615B
    POP16 RP1 ; main.c:333      POP16 RP1
.org 0x615D
    STX [RP1],R0 ; main.c:334      STX [RP1],R0
.org 0x615F
    LDI16 RP0,0x0000 ; main.c:336      LDI16 RP0,0
.org 0x6163
    LDI16 RP1,0x0008 ; main.c:338      LDI16 RP1,8
.org 0x6167
    ADD16 RP3,RP1 ; main.c:339      ADD16 RP3,RP1
.org 0x6169
    RET ; main.c:340      RET
.org 0x616A
    LDI16 RP1,0x0023 ; main.c:344      LDI16 RP1,35
.org 0x616E
    SUB16 RP3,RP1 ; main.c:345      SUB16 RP3,RP1
.org 0x6170
    LDI16 RP1,0xA000 ; main.c:346      LDI16 RP1,0xA000
.org 0x6174
    CMP16 RP3,RP1 ; main.c:347      CMP16 RP3,RP1
.org 0x6176
    BHS +3 ; main.c:348      BHS +3
.org 0x6178
    JMP 0x6B2A ; main.c:349      JMP __frame_fault
.org 0x617B
    LDS16 RP0,[SP+6] ; main.c:350      LDS16 RP0,[SP+6]
.org 0x617E
    STXI16 [RP3+0],RP0 ; main.c:351      STXI16 [RP3+0],RP0
.org 0x6181
    LDS16 RP0,[SP+4] ; main.c:352      LDS16 RP0,[SP+4]
.org 0x6184
    STXI16 [RP3+2],RP0 ; main.c:353      STXI16 [RP3+2],RP0
.org 0x6187
    LDS16 RP0,[SP+2] ; main.c:354      LDS16 RP0,[SP+2]
.org 0x618A
    STXI16 [RP3+4],RP0 ; main.c:355      STXI16 [RP3+4],RP0
.org 0x618D
    LDI16 RP0,0x0000 ; main.c:359      LDI16 RP0,0x0000
.org 0x6191
    LDI R1,0x00 ; main.c:360      LDI R1,0
.org 0x6194
    STXI [RP3+17],R0 ; main.c:361      STXI [RP3+17],R0
.org 0x6197
    MOV16 RP0,RP3 ; main.c:367      MOV16 RP0,RP3
.org 0x6199
    LDI16 RP1,0x0017 ; main.c:368      LDI16 RP1,23
.org 0x619D
    ADD16 RP1,RP3 ; main.c:369      ADD16 RP1,RP3
.org 0x619F
    CALL 0x6B8A ; main.c:370      CALL __os_copy4
.org 0x61A2
    MOV16 RP0,RP1 ; main.c:371      MOV16 RP0,RP1
.org 0x61A4
    PUSH16 RP0 ; main.c:372      PUSH16 RP0
.org 0x61A6
    LDI16 RP0,0x001B ; main.c:373      LDI16 RP0,27
.org 0x61AA
    ADD16 RP0,RP3 ; main.c:374      ADD16 RP0,RP3
.org 0x61AC
    LDI16 RP1,0x000A ; main.c:375      LDI16 RP1,0x000A
.org 0x61B0
    STXI16 [RP0+0],RP1 ; main.c:376      STXI16 [RP0+0],RP1
.org 0x61B3
    LDI16 RP1,0x0000 ; main.c:377      LDI16 RP1,0x0000
.org 0x61B7
    STXI16 [RP0+2],RP1 ; main.c:378      STXI16 [RP0+2],RP1
.org 0x61BA
    MOV16 RP1,RP0 ; main.c:379      MOV16 RP1,RP0
.org 0x61BC
    POP16 RP0 ; main.c:380      POP16 RP0
.org 0x61BE
    PUSH16 RP0 ; main.c:381      PUSH16 RP0
.org 0x61C0
    PUSH16 RP0 ; main.c:382      PUSH16 RP0
.org 0x61C2
    PUSH16 RP1 ; main.c:383      PUSH16 RP1
.org 0x61C4
    LDI16 RP0,0x0004 ; main.c:384      LDI16 RP0,4
.org 0x61C8
    PUSH16 RP0 ; main.c:385      PUSH16 RP0
.org 0x61CA
    LDI16 RP0,0x0000 ; main.c:386      LDI16 RP0,0
.org 0x61CE
    PUSH16 RP0 ; main.c:387      PUSH16 RP0
.org 0x61D0
    CALL 0x7181 ; main.c:388      CALL c_5F5F61686E385F77646976
.org 0x61D3
    ADJSP +8 ; main.c:389      ADJSP +8
.org 0x61D5
    OR R0,R1 ; main.c:390      OR R0,R1
.org 0x61D7
    BEQ +3 ; main.c:391      BEQ +3
.org 0x61D9
    JMP 0x6B87 ; main.c:392      JMP __div_zero
.org 0x61DC
    POP16 RP0 ; main.c:393      POP16 RP0
.org 0x61DE
    LDI16 RP1,0x0013 ; main.c:394      LDI16 RP1,19
.org 0x61E2
    ADD16 RP1,RP3 ; main.c:395      ADD16 RP1,RP3
.org 0x61E4
    CALL 0x6B8A ; main.c:396      CALL __os_copy4
.org 0x61E7
    LDI16 RP0,0x0006 ; main.c:397      LDI16 RP0,6
.org 0x61EB
    ADD16 RP0,RP3 ; main.c:398      ADD16 RP0,RP3
.org 0x61ED
    PUSH16 RP0 ; main.c:399      PUSH16 RP0
.org 0x61EF
    LDXI R0,[RP3+17] ; main.c:400      LDXI R0,[RP3+17]
.org 0x61F2
    LDI R1,0x00 ; main.c:401      LDI R1,0
.org 0x61F5
    MOV16 RP2,RP0 ; main.c:402      MOV16 RP2,RP0
.org 0x61F7
    INC16 RP0 ; main.c:403      INC16 RP0
.org 0x61F9
    LDI R1,0x00 ; main.c:404      LDI R1,0
.org 0x61FC
    STXI [RP3+17],R0 ; main.c:405      STXI [RP3+17],R0
.org 0x61FF
    MOV16 RP0,RP2 ; main.c:406      MOV16 RP0,RP2
.org 0x6201
    MOV16 RP1,RP0 ; main.c:407      MOV16 RP1,RP0
.org 0x6203
    POP16 RP0 ; main.c:408      POP16 RP0
.org 0x6205
    ADD16 RP0,RP1 ; main.c:409      ADD16 RP0,RP1
.org 0x6207
    PUSH16 RP0 ; main.c:410      PUSH16 RP0
.org 0x6209
    LDI16 RP0,0x0030 ; main.c:411      LDI16 RP0,0x0030
.org 0x620D
    PUSH16 RP0 ; main.c:412      PUSH16 RP0
.org 0x620F
    MOV16 RP0,RP3 ; main.c:413      MOV16 RP0,RP3
.org 0x6211
    LDI16 RP1,0x0017 ; main.c:414      LDI16 RP1,23
.org 0x6215
    ADD16 RP1,RP3 ; main.c:415      ADD16 RP1,RP3
.org 0x6217
    CALL 0x6B8A ; main.c:416      CALL __os_copy4
.org 0x621A
    MOV16 RP0,RP1 ; main.c:417      MOV16 RP0,RP1
.org 0x621C
    PUSH16 RP0 ; main.c:418      PUSH16 RP0
.org 0x621E
    LDI16 RP0,0x0013 ; main.c:419      LDI16 RP0,19
.org 0x6222
    ADD16 RP0,RP3 ; main.c:420      ADD16 RP0,RP3
.org 0x6224
    LDI16 RP1,0x001B ; main.c:421      LDI16 RP1,27
.org 0x6228
    ADD16 RP1,RP3 ; main.c:422      ADD16 RP1,RP3
.org 0x622A
    CALL 0x6B8A ; main.c:423      CALL __os_copy4
.org 0x622D
    MOV16 RP0,RP1 ; main.c:424      MOV16 RP0,RP1
.org 0x622F
    PUSH16 RP0 ; main.c:425      PUSH16 RP0
.org 0x6231
    LDI16 RP0,0x001F ; main.c:426      LDI16 RP0,31
.org 0x6235
    ADD16 RP0,RP3 ; main.c:427      ADD16 RP0,RP3
.org 0x6237
    LDI16 RP1,0x000A ; main.c:428      LDI16 RP1,0x000A
.org 0x623B
    STXI16 [RP0+0],RP1 ; main.c:429      STXI16 [RP0+0],RP1
.org 0x623E
    LDI16 RP1,0x0000 ; main.c:430      LDI16 RP1,0x0000
.org 0x6242
    STXI16 [RP0+2],RP1 ; main.c:431      STXI16 [RP0+2],RP1
.org 0x6245
    MOV16 RP1,RP0 ; main.c:432      MOV16 RP1,RP0
.org 0x6247
    POP16 RP0 ; main.c:433      POP16 RP0
.org 0x6249
    PUSH16 RP0 ; main.c:434      PUSH16 RP0
.org 0x624B
    PUSH16 RP0 ; main.c:435      PUSH16 RP0
.org 0x624D
    PUSH16 RP1 ; main.c:436      PUSH16 RP1
.org 0x624F
    LDI16 RP0,0x0004 ; main.c:437      LDI16 RP0,4
.org 0x6253
    PUSH16 RP0 ; main.c:438      PUSH16 RP0
.org 0x6255
    CALL 0x6ED9 ; main.c:439      CALL c_5F5F61686E385F776D756C
.org 0x6258
    ADJSP +6 ; main.c:440      ADJSP +6
.org 0x625A
    POP16 RP0 ; main.c:441      POP16 RP0
.org 0x625C
    MOV16 RP1,RP0 ; main.c:442      MOV16 RP1,RP0
.org 0x625E
    POP16 RP0 ; main.c:443      POP16 RP0
.org 0x6260
    PUSH16 RP3 ; main.c:444      PUSH16 RP3
.org 0x6262
    LDXI16 RP2,[RP0+0] ; main.c:445      LDXI16 RP2,[RP0+0]
.org 0x6265
    LDXI16 RP3,[RP1+0] ; main.c:446      LDXI16 RP3,[RP1+0]
.org 0x6268
    SUB16 RP2,RP3 ; main.c:447      SUB16 RP2,RP3
.org 0x626A
    STXI16 [RP0+0],RP2 ; main.c:448      STXI16 [RP0+0],RP2
.org 0x626D
    LDXI16 RP2,[RP0+2] ; main.c:449      LDXI16 RP2,[RP0+2]
.org 0x6270
    LDXI16 RP3,[RP1+2] ; main.c:450      LDXI16 RP3,[RP1+2]
.org 0x6273
    SBC16 RP2,RP3 ; main.c:451      SBC16 RP2,RP3
.org 0x6275
    STXI16 [RP0+2],RP2 ; main.c:452      STXI16 [RP0+2],RP2
.org 0x6278
    POP16 RP3 ; main.c:453      POP16 RP3
.org 0x627A
    LDX16 RP0,[RP0] ; main.c:454      LDX16 RP0,[RP0]
.org 0x627C
    LDI R1,0x00 ; main.c:455      LDI R1,0
.org 0x627F
    MOV16 RP1,RP0 ; main.c:456      MOV16 RP1,RP0
.org 0x6281
    POP16 RP0 ; main.c:457      POP16 RP0
.org 0x6283
    ADD16 RP0,RP1 ; main.c:458      ADD16 RP0,RP1
.org 0x6285
    LDI R1,0x00 ; main.c:459      LDI R1,0
.org 0x6288
    POP16 RP1 ; main.c:460      POP16 RP1
.org 0x628A
    STX [RP1],R0 ; main.c:461      STX [RP1],R0
.org 0x628C
    LDI16 RP0,0x0013 ; main.c:462      LDI16 RP0,19
.org 0x6290
    ADD16 RP0,RP3 ; main.c:463      ADD16 RP0,RP3
.org 0x6292
    LDI16 RP1,0x0017 ; main.c:464      LDI16 RP1,23
.org 0x6296
    ADD16 RP1,RP3 ; main.c:465      ADD16 RP1,RP3
.org 0x6298
    CALL 0x6B8A ; main.c:466      CALL __os_copy4
.org 0x629B
    MOV16 RP0,RP1 ; main.c:467      MOV16 RP0,RP1
.org 0x629D
    MOV16 RP1,RP3 ; main.c:468      MOV16 RP1,RP3
.org 0x629F
    CALL 0x6B8A ; main.c:469      CALL __os_copy4
.org 0x62A2
    MOV16 RP0,RP3 ; main.c:472      MOV16 RP0,RP3
.org 0x62A4
    LDI16 RP1,0x0017 ; main.c:473      LDI16 RP1,23
.org 0x62A8
    ADD16 RP1,RP3 ; main.c:474      ADD16 RP1,RP3
.org 0x62AA
    CALL 0x6B8A ; main.c:475      CALL __os_copy4
.org 0x62AD
    MOV16 RP0,RP1 ; main.c:476      MOV16 RP0,RP1
.org 0x62AF
    LDI R4,0x00 ; main.c:477      LDI R4,0
.org 0x62B2
    LDXI16 RP1,[RP0+0] ; main.c:478      LDXI16 RP1,[RP0+0]
.org 0x62B5
    OR R4,R2 ; main.c:479      OR R4,R2
.org 0x62B7
    OR R4,R3 ; main.c:480      OR R4,R3
.org 0x62B9
    LDXI16 RP1,[RP0+2] ; main.c:481      LDXI16 RP1,[RP0+2]
.org 0x62BC
    OR R4,R2 ; main.c:482      OR R4,R2
.org 0x62BE
    OR R4,R3 ; main.c:483      OR R4,R3
.org 0x62C0
    TEST R4,R4 ; main.c:484      TEST R4,R4
.org 0x62C2
    LDI16 RP0,0x0000 ; main.c:485      LDI16 RP0,0
.org 0x62C6
    BEQ +2 ; main.c:486      BEQ +2
.org 0x62C8
    INC16 RP0 ; main.c:487      INC16 RP0
.org 0x62CA
    OR R0,R1 ; main.c:488      OR R0,R1
.org 0x62CC
    BEQ +3 ; main.c:489      BEQ +3
.org 0x62CE
    JMP 0x6197 ; main.c:490      JMP L_36
.org 0x62D1
    LDI16 RP0,0x0000 ; main.c:494      LDI16 RP0,0x0000
.org 0x62D5
    LDI R1,0x00 ; main.c:495      LDI R1,0
.org 0x62D8
    STXI [RP3+18],R0 ; main.c:496      STXI [RP3+18],R0
.org 0x62DB
    LDXI R0,[RP3+18] ; main.c:498      LDXI R0,[RP3+18]
.org 0x62DE
    LDI R1,0x00 ; main.c:499      LDI R1,0
.org 0x62E1
    LDXI R2,[RP3+17] ; main.c:500      LDXI R2,[RP3+17]
.org 0x62E4
    LDI R3,0x00 ; main.c:501      LDI R3,0
.org 0x62E7
    CMP16 RP0,RP1 ; main.c:502      CMP16 RP0,RP1
.org 0x62E9
    BGE +71 ; main.c:503      BGE L_43
.org 0x62EB
    LDXI16 RP0,[RP3+4] ; main.c:505      LDXI16 RP0,[RP3+4]
.org 0x62EE
    LDXI R2,[RP3+18] ; main.c:506      LDXI R2,[RP3+18]
.org 0x62F1
    LDI R3,0x00 ; main.c:507      LDI R3,0
.org 0x62F4
    ADD16 RP0,RP1 ; main.c:508      ADD16 RP0,RP1
.org 0x62F6
    PUSH16 RP0 ; main.c:509      PUSH16 RP0
.org 0x62F8
    LDI16 RP0,0x0006 ; main.c:510      LDI16 RP0,6
.org 0x62FC
    ADD16 RP0,RP3 ; main.c:511      ADD16 RP0,RP3
.org 0x62FE
    PUSH16 RP0 ; main.c:512      PUSH16 RP0
.org 0x6300
    LDXI R0,[RP3+17] ; main.c:513      LDXI R0,[RP3+17]
.org 0x6303
    LDI R1,0x00 ; main.c:514      LDI R1,0
.org 0x6306
    LDXI R2,[RP3+18] ; main.c:515      LDXI R2,[RP3+18]
.org 0x6309
    LDI R3,0x00 ; main.c:516      LDI R3,0
.org 0x630C
    SUB16 RP0,RP1 ; main.c:517      SUB16 RP0,RP1
.org 0x630E
    DEC16 RP0 ; main.c:518      DEC16 RP0
.org 0x6310
    MOV16 RP1,RP0 ; main.c:519      MOV16 RP1,RP0
.org 0x6312
    POP16 RP0 ; main.c:520      POP16 RP0
.org 0x6314
    ADD16 RP0,RP1 ; main.c:521      ADD16 RP0,RP1
.org 0x6316
    LDX R0,[RP0] ; main.c:522      LDX R0,[RP0]
.org 0x6318
    LDI R1,0x00 ; main.c:523      LDI R1,0
.org 0x631B
    LDI R1,0x00 ; main.c:524      LDI R1,0
.org 0x631E
    POP16 RP1 ; main.c:525      POP16 RP1
.org 0x6320
    STX [RP1],R0 ; main.c:526      STX [RP1],R0
.org 0x6322
    LDXI R0,[RP3+18] ; main.c:528      LDXI R0,[RP3+18]
.org 0x6325
    LDI R1,0x00 ; main.c:529      LDI R1,0
.org 0x6328
    INC16 RP0 ; main.c:530      INC16 RP0
.org 0x632A
    LDI R1,0x00 ; main.c:531      LDI R1,0
.org 0x632D
    STXI [RP3+18],R0 ; main.c:532      STXI [RP3+18],R0
.org 0x6330
    JR -87 ; main.c:533      JR L_41
.org 0x6332
    LDXI16 RP0,[RP3+4] ; main.c:536      LDXI16 RP0,[RP3+4]
.org 0x6335
    LDXI R2,[RP3+17] ; main.c:537      LDXI R2,[RP3+17]
.org 0x6338
    LDI R3,0x00 ; main.c:538      LDI R3,0
.org 0x633B
    ADD16 RP0,RP1 ; main.c:539      ADD16 RP0,RP1
.org 0x633D
    PUSH16 RP0 ; main.c:540      PUSH16 RP0
.org 0x633F
    LDI16 RP0,0x0000 ; main.c:541      LDI16 RP0,0x0000
.org 0x6343
    LDI R1,0x00 ; main.c:542      LDI R1,0
.org 0x6346
    POP16 RP1 ; main.c:543      POP16 RP1
.org 0x6348
    STX [RP1],R0 ; main.c:544      STX [RP1],R0
.org 0x634A
    LDI16 RP0,0x0000 ; main.c:546      LDI16 RP0,0
.org 0x634E
    LDI16 RP1,0x0023 ; main.c:548      LDI16 RP1,35
.org 0x6352
    ADD16 RP3,RP1 ; main.c:549      ADD16 RP3,RP1
.org 0x6354
    RET ; main.c:550      RET
.org 0x6355
    LDI16 RP1,0x0008 ; main.c:554      LDI16 RP1,8
.org 0x6359
    SUB16 RP3,RP1 ; main.c:555      SUB16 RP3,RP1
.org 0x635B
    LDI16 RP1,0xA000 ; main.c:556      LDI16 RP1,0xA000
.org 0x635F
    CMP16 RP3,RP1 ; main.c:557      CMP16 RP3,RP1
.org 0x6361
    BHS +3 ; main.c:558      BHS +3
.org 0x6363
    JMP 0x6B2A ; main.c:559      JMP __frame_fault
.org 0x6366
    LDI16 RP0,0x0001 ; main.c:564      LDI16 RP0,0x0001
.org 0x636A
    OR R0,R1 ; main.c:565      OR R0,R1
.org 0x636C
    BNE +3 ; main.c:566      BNE +3
.org 0x636E
    JMP 0x64D0 ; main.c:567      JMP L_51
.org 0x6371
    CALL 0x0F9A ; main.c:569      CALL c_61686E385F6B6579
.org 0x6374
    STXI16 [RP3+0],RP0 ; main.c:570      STXI16 [RP3+0],RP0
.org 0x6377
    LDXI16 RP0,[RP3+0] ; main.c:571      LDXI16 RP0,[RP3+0]
.org 0x637A
    LDI16 RP1,0xFFFF ; main.c:572      LDI16 RP1,0xFFFF
.org 0x637E
    CMP16 RP0,RP1 ; main.c:573      CMP16 RP0,RP1
.org 0x6380
    BNE +6 ; main.c:574      BNE L_53
.org 0x6382
    LDXI16 RP0,[RP3+0] ; main.c:576      LDXI16 RP0,[RP3+0]
.org 0x6385
    JMP 0x64D4 ; main.c:577      JMP L_44
.org 0x6388
    LDXI16 RP0,[RP3+0] ; main.c:580      LDXI16 RP0,[RP3+0]
.org 0x638B
    LDI16 RP1,0x00E0 ; main.c:581      LDI16 RP1,0x00E0
.org 0x638F
    CMP16 RP0,RP1 ; main.c:582      CMP16 RP0,RP1
.org 0x6391
    BNE +14 ; main.c:583      BNE L_55
.org 0x6393
    LDI16 RP0,0x0001 ; main.c:585      LDI16 RP0,0x0001
.org 0x6397
    LDI R1,0x00 ; main.c:586      LDI R1,0
.org 0x639A
    ST [0x8AF7],R0 ; main.c:587      ST [g_prefix_690+0],R0
.org 0x639E
    JMP 0x64CD ; main.c:588      JMP L_50
.org 0x63A1
    LDXI16 RP0,[RP3+0] ; main.c:591      LDXI16 RP0,[RP3+0]
.org 0x63A4
    LDI16 RP1,0x00F0 ; main.c:592      LDI16 RP1,0x00F0
.org 0x63A8
    CMP16 RP0,RP1 ; main.c:593      CMP16 RP0,RP1
.org 0x63AA
    BNE +14 ; main.c:594      BNE L_58
.org 0x63AC
    LDI16 RP0,0x0001 ; main.c:596      LDI16 RP0,0x0001
.org 0x63B0
    LDI R1,0x00 ; main.c:597      LDI R1,0
.org 0x63B3
    ST [0x8AF8],R0 ; main.c:598      ST [g_release_691+0],R0
.org 0x63B7
    JMP 0x64CD ; main.c:599      JMP L_50
.org 0x63BA
    LD R0,[0x8AF7] ; main.c:603      LD R0,[g_prefix_690]
.org 0x63BE
    LDI R1,0x00 ; main.c:604      LDI R1,0
.org 0x63C1
    OR R0,R1 ; main.c:605      OR R0,R1
.org 0x63C3
    LDI16 RP0,0x0000 ; main.c:606      LDI16 RP0,0
.org 0x63C7
    BNE +2 ; main.c:607      BNE +2
.org 0x63C9
    INC16 RP0 ; main.c:608      INC16 RP0
.org 0x63CB
    OR R0,R1 ; main.c:609      OR R0,R1
.org 0x63CD
    BEQ +58 ; main.c:610      BEQ L_63
.org 0x63CF
    LDXI16 RP0,[RP3+0] ; main.c:612      LDXI16 RP0,[RP3+0]
.org 0x63D2
    LDI16 RP1,0x0012 ; main.c:613      LDI16 RP1,0x0012
.org 0x63D6
    CMP16 RP0,RP1 ; main.c:614      CMP16 RP0,RP1
.org 0x63D8
    BEQ +31 ; main.c:615      BEQ L_65
.org 0x63DA
    LDXI16 RP0,[RP3+0] ; main.c:617      LDXI16 RP0,[RP3+0]
.org 0x63DD
    LDI16 RP1,0x0059 ; main.c:618      LDI16 RP1,0x0059
.org 0x63E1
    CMP16 RP0,RP1 ; main.c:619      CMP16 RP0,RP1
.org 0x63E3
    LDI16 RP0,0x0001 ; main.c:620      LDI16 RP0,1
.org 0x63E7
    BEQ +4 ; main.c:621      BEQ +4
.org 0x63E9
    LDI16 RP0,0x0000 ; main.c:622      LDI16 RP0,0
.org 0x63ED
    OR R0,R1 ; main.c:623      OR R0,R1
.org 0x63EF
    LDI16 RP0,0x0000 ; main.c:624      LDI16 RP0,0
.org 0x63F3
    BEQ +2 ; main.c:625      BEQ +2
.org 0x63F5
    INC16 RP0 ; main.c:626      INC16 RP0
.org 0x63F7
    JR +4 ; main.c:627      JR L_66
.org 0x63F9
    LDI16 RP0,0x0001 ; main.c:629      LDI16 RP0,1
.org 0x63FD
    OR R0,R1 ; main.c:631      OR R0,R1
.org 0x63FF
    LDI16 RP0,0x0000 ; main.c:632      LDI16 RP0,0
.org 0x6403
    BEQ +2 ; main.c:633      BEQ +2
.org 0x6405
    INC16 RP0 ; main.c:634      INC16 RP0
.org 0x6407
    JR +4 ; main.c:635      JR L_64
.org 0x6409
    LDI16 RP0,0x0000 ; main.c:637      LDI16 RP0,0
.org 0x640D
    OR R0,R1 ; main.c:639      OR R0,R1
.org 0x640F
    BEQ +38 ; main.c:640      BEQ L_61
.org 0x6411
    LD R0,[0x8AF8] ; main.c:642      LD R0,[g_release_691]
.org 0x6415
    LDI R1,0x00 ; main.c:643      LDI R1,0
.org 0x6418
    OR R0,R1 ; main.c:644      OR R0,R1
.org 0x641A
    LDI16 RP0,0x0000 ; main.c:645      LDI16 RP0,0
.org 0x641E
    BNE +2 ; main.c:646      BNE +2
.org 0x6420
    INC16 RP0 ; main.c:647      INC16 RP0
.org 0x6422
    LDI R1,0x00 ; main.c:648      LDI R1,0
.org 0x6425
    ST [0x8AFA],R0 ; main.c:649      ST [c_73686966745F646F776E+0],R0
.org 0x6429
    LDI16 RP0,0x0000 ; main.c:650      LDI16 RP0,0x0000
.org 0x642D
    LDI R1,0x00 ; main.c:651      LDI R1,0
.org 0x6430
    ST [0x8AF8],R0 ; main.c:652      ST [g_release_691+0],R0
.org 0x6434
    JMP 0x64CD ; main.c:653      JMP L_50
.org 0x6437
    LDXI16 RP0,[RP3+0] ; main.c:657      LDXI16 RP0,[RP3+0]
.org 0x643A
    LDI16 RP1,0x0014 ; main.c:658      LDI16 RP1,0x0014
.org 0x643E
    CMP16 RP0,RP1 ; main.c:659      CMP16 RP0,RP1
.org 0x6440
    BNE +48 ; main.c:660      BNE L_68
.org 0x6442
    LD R0,[0x8AF8] ; main.c:662      LD R0,[g_release_691]
.org 0x6446
    LDI R1,0x00 ; main.c:663      LDI R1,0
.org 0x6449
    OR R0,R1 ; main.c:664      OR R0,R1
.org 0x644B
    LDI16 RP0,0x0000 ; main.c:665      LDI16 RP0,0
.org 0x644F
    BNE +2 ; main.c:666      BNE +2
.org 0x6451
    INC16 RP0 ; main.c:667      INC16 RP0
.org 0x6453
    LDI R1,0x00 ; main.c:668      LDI R1,0
.org 0x6456
    ST [0x8AF9],R0 ; main.c:669      ST [g_control_692+0],R0
.org 0x645A
    LDI16 RP0,0x0000 ; main.c:670      LDI16 RP0,0x0000
.org 0x645E
    LDI R1,0x00 ; main.c:671      LDI R1,0
.org 0x6461
    ST [0x8AF7],R0 ; main.c:672      ST [g_prefix_690+0],R0
.org 0x6465
    LDI16 RP0,0x0000 ; main.c:673      LDI16 RP0,0x0000
.org 0x6469
    LDI R1,0x00 ; main.c:674      LDI R1,0
.org 0x646C
    ST [0x8AF8],R0 ; main.c:675      ST [g_release_691+0],R0
.org 0x6470
    JR +91 ; main.c:676      JR L_50
.org 0x6472
    LD R0,[0x8AF8] ; main.c:680      LD R0,[g_release_691]
.org 0x6476
    LDI R1,0x00 ; main.c:681      LDI R1,0
.org 0x6479
    OR R0,R1 ; main.c:682      OR R0,R1
.org 0x647B
    BEQ +24 ; main.c:683      BEQ L_71
.org 0x647D
    LDI16 RP0,0x0000 ; main.c:685      LDI16 RP0,0x0000
.org 0x6481
    LDI R1,0x00 ; main.c:686      LDI R1,0
.org 0x6484
    ST [0x8AF7],R0 ; main.c:687      ST [g_prefix_690+0],R0
.org 0x6488
    LDI16 RP0,0x0000 ; main.c:688      LDI16 RP0,0x0000
.org 0x648C
    LDI R1,0x00 ; main.c:689      LDI R1,0
.org 0x648F
    ST [0x8AF8],R0 ; main.c:690      ST [g_release_691+0],R0
.org 0x6493
    JR +56 ; main.c:691      JR L_50
.org 0x6495
    LD R0,[0x8AF7] ; main.c:695      LD R0,[g_prefix_690]
.org 0x6499
    LDI R1,0x00 ; main.c:696      LDI R1,0
.org 0x649C
    OR R0,R1 ; main.c:697      OR R0,R1
.org 0x649E
    BEQ +9 ; main.c:698      BEQ L_74
.org 0x64A0
    LDXI16 RP0,[RP3+0] ; main.c:700      LDXI16 RP0,[RP3+0]
.org 0x64A3
    ORI R1,0x01 ; main.c:701      ORI R1,1
.org 0x64A6
    STXI16 [RP3+0],RP0 ; main.c:702      STXI16 [RP3+0],RP0
.org 0x64A9
    LD R0,[0x8AF9] ; main.c:704      LD R0,[g_control_692]
.org 0x64AD
    LDI R1,0x00 ; main.c:705      LDI R1,0
.org 0x64B0
    OR R0,R1 ; main.c:706      OR R0,R1
.org 0x64B2
    BEQ +9 ; main.c:707      BEQ L_76
.org 0x64B4
    LDXI16 RP0,[RP3+0] ; main.c:709      LDXI16 RP0,[RP3+0]
.org 0x64B7
    ORI R1,0x02 ; main.c:710      ORI R1,2
.org 0x64BA
    STXI16 [RP3+0],RP0 ; main.c:711      STXI16 [RP3+0],RP0
.org 0x64BD
    LDI16 RP0,0x0000 ; main.c:713      LDI16 RP0,0x0000
.org 0x64C1
    LDI R1,0x00 ; main.c:714      LDI R1,0
.org 0x64C4
    ST [0x8AF7],R0 ; main.c:715      ST [g_prefix_690+0],R0
.org 0x64C8
    LDXI16 RP0,[RP3+0] ; main.c:716      LDXI16 RP0,[RP3+0]
.org 0x64CB
    JR +7 ; main.c:717      JR L_44
.org 0x64CD
    JMP 0x6366 ; main.c:721      JMP L_49
.org 0x64D0
    LDI16 RP0,0x0000 ; main.c:725      LDI16 RP0,0
.org 0x64D4
    LDI16 RP1,0x0008 ; main.c:727      LDI16 RP1,8
.org 0x64D8
    ADD16 RP3,RP1 ; main.c:728      ADD16 RP3,RP1
.org 0x64DA
    RET ; main.c:729      RET
.org 0x64DB
    LDI16 RP1,0x0008 ; main.c:733      LDI16 RP1,8
.org 0x64DF
    SUB16 RP3,RP1 ; main.c:734      SUB16 RP3,RP1
.org 0x64E1
    LDI16 RP1,0xA000 ; main.c:735      LDI16 RP1,0xA000
.org 0x64E5
    CMP16 RP3,RP1 ; main.c:736      CMP16 RP3,RP1
.org 0x64E7
    BHS +3 ; main.c:737      BHS +3
.org 0x64E9
    JMP 0x6B2A ; main.c:738      JMP __frame_fault
.org 0x64EC
    CALL 0x6355 ; main.c:743      CALL c_6B65795F706F6C6C
.org 0x64EF
    STXI16 [RP3+0],RP0 ; main.c:744      STXI16 [RP3+0],RP0
.org 0x64F2
    LDXI16 RP0,[RP3+0] ; main.c:747      LDXI16 RP0,[RP3+0]
.org 0x64F5
    LDI16 RP1,0xFFFF ; main.c:748      LDI16 RP1,0xFFFF
.org 0x64F9
    CMP16 RP0,RP1 ; main.c:749      CMP16 RP0,RP1
.org 0x64FB
    BEQ -17 ; main.c:750      BEQ L_83
.org 0x64FD
    LDXI16 RP0,[RP3+0] ; main.c:754      LDXI16 RP0,[RP3+0]
.org 0x6500
    JR +4 ; main.c:755      JR L_78
.org 0x6502
    LDI16 RP0,0x0000 ; main.c:757      LDI16 RP0,0
.org 0x6506
    LDI16 RP1,0x0008 ; main.c:759      LDI16 RP1,8
.org 0x650A
    ADD16 RP3,RP1 ; main.c:760      ADD16 RP3,RP1
.org 0x650C
    RET ; main.c:761      RET
.org 0x650D
    LDI16 RP1,0x0046 ; main.c:765      LDI16 RP1,70
.org 0x6511
    SUB16 RP3,RP1 ; main.c:766      SUB16 RP3,RP1
.org 0x6513
    LDI16 RP1,0xA000 ; main.c:767      LDI16 RP1,0xA000
.org 0x6517
    CMP16 RP3,RP1 ; main.c:768      CMP16 RP3,RP1
.org 0x6519
    BHS +3 ; main.c:769      BHS +3
.org 0x651B
    JMP 0x6B2A ; main.c:770      JMP __frame_fault
.org 0x651E
    LDS16 RP0,[SP+8] ; main.c:771      LDS16 RP0,[SP+8]
.org 0x6521
    STXI16 [RP3+0],RP0 ; main.c:772      STXI16 [RP3+0],RP0
.org 0x6524
    LDS16 RP0,[SP+6] ; main.c:773      LDS16 RP0,[SP+6]
.org 0x6527
    STXI16 [RP3+2],RP0 ; main.c:774      STXI16 [RP3+2],RP0
.org 0x652A
    LDS16 RP0,[SP+4] ; main.c:775      LDS16 RP0,[SP+4]
.org 0x652D
    STXI16 [RP3+4],RP0 ; main.c:776      STXI16 [RP3+4],RP0
.org 0x6530
    LDS16 RP0,[SP+2] ; main.c:777      LDS16 RP0,[SP+2]
.org 0x6533
    STXI16 [RP3+6],RP0 ; main.c:778      STXI16 [RP3+6],RP0
.org 0x6536
    LDI16 RP0,0x0004 ; main.c:785      LDI16 RP0,4
.org 0x653A
    ADD16 RP0,RP3 ; main.c:786      ADD16 RP0,RP3
.org 0x653C
    LDI16 RP1,0x002E ; main.c:787      LDI16 RP1,46
.org 0x6540
    ADD16 RP1,RP3 ; main.c:788      ADD16 RP1,RP3
.org 0x6542
    CALL 0x6B8A ; main.c:789      CALL __os_copy4
.org 0x6545
    MOV16 RP0,RP1 ; main.c:790      MOV16 RP0,RP1
.org 0x6547
    PUSH16 RP0 ; main.c:791      PUSH16 RP0
.org 0x6549
    LDI16 RP0,0x0032 ; main.c:792      LDI16 RP0,50
.org 0x654D
    ADD16 RP0,RP3 ; main.c:793      ADD16 RP0,RP3
.org 0x654F
    LDI16 RP1,0x000A ; main.c:794      LDI16 RP1,0x000A
.org 0x6553
    STXI16 [RP0+0],RP1 ; main.c:795      STXI16 [RP0+0],RP1
.org 0x6556
    LDI16 RP1,0x0000 ; main.c:796      LDI16 RP1,0x0000
.org 0x655A
    STXI16 [RP0+2],RP1 ; main.c:797      STXI16 [RP0+2],RP1
.org 0x655D
    MOV16 RP1,RP0 ; main.c:798      MOV16 RP1,RP0
.org 0x655F
    POP16 RP0 ; main.c:799      POP16 RP0
.org 0x6561
    PUSH16 RP0 ; main.c:800      PUSH16 RP0
.org 0x6563
    PUSH16 RP0 ; main.c:801      PUSH16 RP0
.org 0x6565
    PUSH16 RP1 ; main.c:802      PUSH16 RP1
.org 0x6567
    LDI16 RP0,0x0004 ; main.c:803      LDI16 RP0,4
.org 0x656B
    PUSH16 RP0 ; main.c:804      PUSH16 RP0
.org 0x656D
    LDI16 RP0,0x0000 ; main.c:805      LDI16 RP0,0
.org 0x6571
    PUSH16 RP0 ; main.c:806      PUSH16 RP0
.org 0x6573
    CALL 0x7181 ; main.c:807      CALL c_5F5F61686E385F77646976
.org 0x6576
    ADJSP +8 ; main.c:808      ADJSP +8
.org 0x6578
    OR R0,R1 ; main.c:809      OR R0,R1
.org 0x657A
    BEQ +3 ; main.c:810      BEQ +3
.org 0x657C
    JMP 0x6B87 ; main.c:811      JMP __div_zero
.org 0x657F
    POP16 RP0 ; main.c:812      POP16 RP0
.org 0x6581
    LDI16 RP1,0x002A ; main.c:813      LDI16 RP1,42
.org 0x6585
    ADD16 RP1,RP3 ; main.c:814      ADD16 RP1,RP3
.org 0x6587
    CALL 0x6B8A ; main.c:815      CALL __os_copy4
.org 0x658A
    MOV16 RP0,RP3 ; main.c:817      MOV16 RP0,RP3
.org 0x658C
    LDI16 RP1,0x002E ; main.c:818      LDI16 RP1,46
.org 0x6590
    ADD16 RP1,RP3 ; main.c:819      ADD16 RP1,RP3
.org 0x6592
    CALL 0x6B8A ; main.c:820      CALL __os_copy4
.org 0x6595
    MOV16 RP0,RP1 ; main.c:821      MOV16 RP0,RP1
.org 0x6597
    LDXI16 RP1,[RP0+0] ; main.c:822      LDXI16 RP1,[RP0+0]
.org 0x659A
    PUSH16 RP1 ; main.c:823      PUSH16 RP1
.org 0x659C
    LDXI16 RP1,[RP0+2] ; main.c:824      LDXI16 RP1,[RP0+2]
.org 0x659F
    PUSH16 RP1 ; main.c:825      PUSH16 RP1
.org 0x65A1
    LDI16 RP0,0x0008 ; main.c:826      LDI16 RP0,8
.org 0x65A5
    ADD16 RP0,RP3 ; main.c:827      ADD16 RP0,RP3
.org 0x65A7
    PUSH16 RP0 ; main.c:828      PUSH16 RP0
.org 0x65A9
    CALL 0x616A ; main.c:829      CALL c_646563696D616C
.org 0x65AC
    ADJSP +6 ; main.c:830      ADJSP +6
.org 0x65AE
    LDI16 RP0,0x0004 ; main.c:831      LDI16 RP0,4
.org 0x65B2
    ADD16 RP0,RP3 ; main.c:832      ADD16 RP0,RP3
.org 0x65B4
    LDI16 RP1,0x002E ; main.c:833      LDI16 RP1,46
.org 0x65B8
    ADD16 RP1,RP3 ; main.c:834      ADD16 RP1,RP3
.org 0x65BA
    CALL 0x6B8A ; main.c:835      CALL __os_copy4
.org 0x65BD
    MOV16 RP0,RP1 ; main.c:836      MOV16 RP0,RP1
.org 0x65BF
    LDXI16 RP1,[RP0+0] ; main.c:837      LDXI16 RP1,[RP0+0]
.org 0x65C2
    PUSH16 RP1 ; main.c:838      PUSH16 RP1
.org 0x65C4
    LDXI16 RP1,[RP0+2] ; main.c:839      LDXI16 RP1,[RP0+2]
.org 0x65C7
    PUSH16 RP1 ; main.c:840      PUSH16 RP1
.org 0x65C9
    LDI16 RP0,0x0013 ; main.c:841      LDI16 RP0,19
.org 0x65CD
    ADD16 RP0,RP3 ; main.c:842      ADD16 RP0,RP3
.org 0x65CF
    PUSH16 RP0 ; main.c:843      PUSH16 RP0
.org 0x65D1
    CALL 0x616A ; main.c:844      CALL c_646563696D616C
.org 0x65D4
    ADJSP +6 ; main.c:845      ADJSP +6
.org 0x65D6
    LDI16 RP0,0x0000 ; main.c:847      LDI16 RP0,0x0000
.org 0x65DA
    LDI R1,0x00 ; main.c:848      LDI R1,0
.org 0x65DD
    STXI [RP3+41],R0 ; main.c:849      STXI [RP3+41],R0
.org 0x65E0
    LDXI R0,[RP3+41] ; main.c:851      LDXI R0,[RP3+41]
.org 0x65E3
    LDI R1,0x00 ; main.c:852      LDI R1,0
.org 0x65E6
    LDI16 RP1,0x000A ; main.c:853      LDI16 RP1,0x000A
.org 0x65EA
    CMP16 RP0,RP1 ; main.c:854      CMP16 RP0,RP1
.org 0x65EC
    BLT +3 ; main.c:855      BLT +3
.org 0x65EE
    JMP 0x675F ; main.c:856      JMP L_98
.org 0x65F1
    LDI16 RP0,0x001E ; main.c:857      LDI16 RP0,30
.org 0x65F5
    ADD16 RP0,RP3 ; main.c:858      ADD16 RP0,RP3
.org 0x65F7
    LDXI R2,[RP3+41] ; main.c:859      LDXI R2,[RP3+41]
.org 0x65FA
    LDI R3,0x00 ; main.c:860      LDI R3,0
.org 0x65FD
    ADD16 RP0,RP1 ; main.c:861      ADD16 RP0,RP1
.org 0x65FF
    PUSH16 RP0 ; main.c:862      PUSH16 RP0
.org 0x6601
    MOV16 RP0,RP3 ; main.c:863      MOV16 RP0,RP3
.org 0x6603
    LDI16 RP1,0x002E ; main.c:864      LDI16 RP1,46
.org 0x6607
    ADD16 RP1,RP3 ; main.c:865      ADD16 RP1,RP3
.org 0x6609
    CALL 0x6B8A ; main.c:866      CALL __os_copy4
.org 0x660C
    MOV16 RP0,RP1 ; main.c:867      MOV16 RP0,RP1
.org 0x660E
    PUSH16 RP0 ; main.c:868      PUSH16 RP0
.org 0x6610
    LDI16 RP0,0x0004 ; main.c:869      LDI16 RP0,4
.org 0x6614
    ADD16 RP0,RP3 ; main.c:870      ADD16 RP0,RP3
.org 0x6616
    LDI16 RP1,0x0032 ; main.c:871      LDI16 RP1,50
.org 0x661A
    ADD16 RP1,RP3 ; main.c:872      ADD16 RP1,RP3
.org 0x661C
    CALL 0x6B8A ; main.c:873      CALL __os_copy4
.org 0x661F
    MOV16 RP0,RP1 ; main.c:874      MOV16 RP0,RP1
.org 0x6621
    MOV16 RP1,RP0 ; main.c:875      MOV16 RP1,RP0
.org 0x6623
    POP16 RP0 ; main.c:876      POP16 RP0
.org 0x6625
    PUSH16 RP3 ; main.c:877      PUSH16 RP3
.org 0x6627
    LDXI16 RP2,[RP0+2] ; main.c:878      LDXI16 RP2,[RP0+2]
.org 0x662A
    LDXI16 RP3,[RP1+2] ; main.c:879      LDXI16 RP3,[RP1+2]
.org 0x662D
    CMP16 RP2,RP3 ; main.c:880      CMP16 RP2,RP3
.org 0x662F
    BLO +16 ; main.c:881      BLO L_103
.org 0x6631
    BNE +20 ; main.c:882      BNE L_104
.org 0x6633
    LDXI16 RP2,[RP0+0] ; main.c:883      LDXI16 RP2,[RP0+0]
.org 0x6636
    LDXI16 RP3,[RP1+0] ; main.c:884      LDXI16 RP3,[RP1+0]
.org 0x6639
    CMP16 RP2,RP3 ; main.c:885      CMP16 RP2,RP3
.org 0x663B
    BLO +4 ; main.c:886      BLO L_103
.org 0x663D
    BNE +8 ; main.c:887      BNE L_104
.org 0x663F
    JR +12 ; main.c:888      JR L_105
.org 0x6641
    LDI16 RP0,0x0000 ; main.c:890      LDI16 RP0,0
.org 0x6645
    JR +10 ; main.c:891      JR L_106
.org 0x6647
    LDI16 RP0,0x0000 ; main.c:893      LDI16 RP0,0
.org 0x664B
    JR +4 ; main.c:894      JR L_106
.org 0x664D
    LDI16 RP0,0x0001 ; main.c:896      LDI16 RP0,1
.org 0x6651
    POP16 RP3 ; main.c:898      POP16 RP3
.org 0x6653
    OR R0,R1 ; main.c:899      OR R0,R1
.org 0x6655
    BEQ +3 ; main.c:900      BEQ +3
.org 0x6657
    JMP 0x6735 ; main.c:901      JMP L_101
.org 0x665A
    LDI16 RP0,0x002A ; main.c:902      LDI16 RP0,42
.org 0x665E
    ADD16 RP0,RP3 ; main.c:903      ADD16 RP0,RP3
.org 0x6660
    LDI16 RP1,0x0036 ; main.c:904      LDI16 RP1,54
.org 0x6664
    ADD16 RP1,RP3 ; main.c:905      ADD16 RP1,RP3
.org 0x6666
    CALL 0x6B8A ; main.c:906      CALL __os_copy4
.org 0x6669
    MOV16 RP0,RP1 ; main.c:907      MOV16 RP0,RP1
.org 0x666B
    LDI R4,0x00 ; main.c:908      LDI R4,0
.org 0x666E
    LDXI16 RP1,[RP0+0] ; main.c:909      LDXI16 RP1,[RP0+0]
.org 0x6671
    OR R4,R2 ; main.c:910      OR R4,R2
.org 0x6673
    OR R4,R3 ; main.c:911      OR R4,R3
.org 0x6675
    LDXI16 RP1,[RP0+2] ; main.c:912      LDXI16 RP1,[RP0+2]
.org 0x6678
    OR R4,R2 ; main.c:913      OR R4,R2
.org 0x667A
    OR R4,R3 ; main.c:914      OR R4,R3
.org 0x667C
    TEST R4,R4 ; main.c:915      TEST R4,R4
.org 0x667E
    LDI16 RP0,0x0000 ; main.c:916      LDI16 RP0,0
.org 0x6682
    BEQ +2 ; main.c:917      BEQ +2
.org 0x6684
    INC16 RP0 ; main.c:918      INC16 RP0
.org 0x6686
    OR R0,R1 ; main.c:919      OR R0,R1
.org 0x6688
    BNE +3 ; main.c:920      BNE +3
.org 0x668A
    JMP 0x6725 ; main.c:921      JMP L_107
.org 0x668D
    MOV16 RP0,RP3 ; main.c:922      MOV16 RP0,RP3
.org 0x668F
    LDI16 RP1,0x003A ; main.c:923      LDI16 RP1,58
.org 0x6693
    ADD16 RP1,RP3 ; main.c:924      ADD16 RP1,RP3
.org 0x6695
    CALL 0x6B8A ; main.c:925      CALL __os_copy4
.org 0x6698
    MOV16 RP0,RP1 ; main.c:926      MOV16 RP0,RP1
.org 0x669A
    PUSH16 RP0 ; main.c:927      PUSH16 RP0
.org 0x669C
    LDI16 RP0,0x002A ; main.c:928      LDI16 RP0,42
.org 0x66A0
    ADD16 RP0,RP3 ; main.c:929      ADD16 RP0,RP3
.org 0x66A2
    LDI16 RP1,0x003E ; main.c:930      LDI16 RP1,62
.org 0x66A6
    ADD16 RP1,RP3 ; main.c:931      ADD16 RP1,RP3
.org 0x66A8
    CALL 0x6B8A ; main.c:932      CALL __os_copy4
.org 0x66AB
    MOV16 RP0,RP1 ; main.c:933      MOV16 RP0,RP1
.org 0x66AD
    PUSH16 RP0 ; main.c:934      PUSH16 RP0
.org 0x66AF
    LDXI R0,[RP3+41] ; main.c:935      LDXI R0,[RP3+41]
.org 0x66B2
    LDI R1,0x00 ; main.c:936      LDI R1,0
.org 0x66B5
    INC16 RP0 ; main.c:937      INC16 RP0
.org 0x66B7
    MOV16 RP2,RP0 ; main.c:938      MOV16 RP2,RP0
.org 0x66B9
    LDI16 RP0,0x0042 ; main.c:939      LDI16 RP0,66
.org 0x66BD
    ADD16 RP0,RP3 ; main.c:940      ADD16 RP0,RP3
.org 0x66BF
    STX16 [RP0],RP2 ; main.c:941      STX16 [RP0],RP2
.org 0x66C1
    LDI16 RP1,0x0000 ; main.c:942      LDI16 RP1,0
.org 0x66C5
    TEST R5,R5 ; main.c:943      TEST R5,R5
.org 0x66C7
    BPL +4 ; main.c:944      BPL +4
.org 0x66C9
    LDI16 RP1,0xFFFF ; main.c:945      LDI16 RP1,65535
.org 0x66CD
    STXI16 [RP0+2],RP1 ; main.c:946      STXI16 [RP0+2],RP1
.org 0x66D0
    MOV16 RP1,RP0 ; main.c:947      MOV16 RP1,RP0
.org 0x66D2
    POP16 RP0 ; main.c:948      POP16 RP0
.org 0x66D4
    PUSH16 RP0 ; main.c:949      PUSH16 RP0
.org 0x66D6
    PUSH16 RP0 ; main.c:950      PUSH16 RP0
.org 0x66D8
    PUSH16 RP1 ; main.c:951      PUSH16 RP1
.org 0x66DA
    LDI16 RP0,0x0004 ; main.c:952      LDI16 RP0,4
.org 0x66DE
    PUSH16 RP0 ; main.c:953      PUSH16 RP0
.org 0x66E0
    CALL 0x6ED9 ; main.c:954      CALL c_5F5F61686E385F776D756C
.org 0x66E3
    ADJSP +6 ; main.c:955      ADJSP +6
.org 0x66E5
    POP16 RP0 ; main.c:956      POP16 RP0
.org 0x66E7
    MOV16 RP1,RP0 ; main.c:957      MOV16 RP1,RP0
.org 0x66E9
    POP16 RP0 ; main.c:958      POP16 RP0
.org 0x66EB
    PUSH16 RP3 ; main.c:959      PUSH16 RP3
.org 0x66ED
    LDXI16 RP2,[RP0+2] ; main.c:960      LDXI16 RP2,[RP0+2]
.org 0x66F0
    LDXI16 RP3,[RP1+2] ; main.c:961      LDXI16 RP3,[RP1+2]
.org 0x66F3
    CMP16 RP2,RP3 ; main.c:962      CMP16 RP2,RP3
.org 0x66F5
    BLO +16 ; main.c:963      BLO L_109
.org 0x66F7
    BNE +20 ; main.c:964      BNE L_110
.org 0x66F9
    LDXI16 RP2,[RP0+0] ; main.c:965      LDXI16 RP2,[RP0+0]
.org 0x66FC
    LDXI16 RP3,[RP1+0] ; main.c:966      LDXI16 RP3,[RP1+0]
.org 0x66FF
    CMP16 RP2,RP3 ; main.c:967      CMP16 RP2,RP3
.org 0x6701
    BLO +4 ; main.c:968      BLO L_109
.org 0x6703
    BNE +8 ; main.c:969      BNE L_110
.org 0x6705
    JR +12 ; main.c:970      JR L_111
.org 0x6707
    LDI16 RP0,0x0000 ; main.c:972      LDI16 RP0,0
.org 0x670B
    JR +10 ; main.c:973      JR L_112
.org 0x670D
    LDI16 RP0,0x0001 ; main.c:975      LDI16 RP0,1
.org 0x6711
    JR +4 ; main.c:976      JR L_112
.org 0x6713
    LDI16 RP0,0x0001 ; main.c:978      LDI16 RP0,1
.org 0x6717
    POP16 RP3 ; main.c:980      POP16 RP3
.org 0x6719
    OR R0,R1 ; main.c:981      OR R0,R1
.org 0x671B
    LDI16 RP0,0x0000 ; main.c:982      LDI16 RP0,0
.org 0x671F
    BEQ +2 ; main.c:983      BEQ +2
.org 0x6721
    INC16 RP0 ; main.c:984      INC16 RP0
.org 0x6723
    JR +4 ; main.c:985      JR L_108
.org 0x6725
    LDI16 RP0,0x0000 ; main.c:987      LDI16 RP0,0
.org 0x6729
    OR R0,R1 ; main.c:989      OR R0,R1
.org 0x672B
    LDI16 RP0,0x0000 ; main.c:990      LDI16 RP0,0
.org 0x672F
    BEQ +2 ; main.c:991      BEQ +2
.org 0x6731
    INC16 RP0 ; main.c:992      INC16 RP0
.org 0x6733
    JR +4 ; main.c:993      JR L_102
.org 0x6735
    LDI16 RP0,0x0001 ; main.c:995      LDI16 RP0,1
.org 0x6739
    OR R0,R1 ; main.c:997      OR R0,R1
.org 0x673B
    BEQ +6 ; main.c:998      BEQ L_99
.org 0x673D
    LDI16 RP0,0x0023 ; main.c:1000      LDI16 RP0,0x0023
.org 0x6741
    JR +4 ; main.c:1001      JR L_100
.org 0x6743
    LDI16 RP0,0x002D ; main.c:1003      LDI16 RP0,0x002D
.org 0x6747
    LDI R1,0x00 ; main.c:1005      LDI R1,0
.org 0x674A
    POP16 RP1 ; main.c:1006      POP16 RP1
.org 0x674C
    STX [RP1],R0 ; main.c:1007      STX [RP1],R0
.org 0x674E
    LDXI R0,[RP3+41] ; main.c:1009      LDXI R0,[RP3+41]
.org 0x6751
    LDI R1,0x00 ; main.c:1010      LDI R1,0
.org 0x6754
    INC16 RP0 ; main.c:1011      INC16 RP0
.org 0x6756
    LDI R1,0x00 ; main.c:1012      LDI R1,0
.org 0x6759
    STXI [RP3+41],R0 ; main.c:1013      STXI [RP3+41],R0
.org 0x675C
    JMP 0x65E0 ; main.c:1014      JMP L_96
.org 0x675F
    LDI16 RP0,0x001E ; main.c:1017      LDI16 RP0,30
.org 0x6763
    ADD16 RP0,RP3 ; main.c:1018      ADD16 RP0,RP3
.org 0x6765
    LDI16 RP1,0x000A ; main.c:1019      LDI16 RP1,0x000A
.org 0x6769
    ADD16 RP0,RP1 ; main.c:1020      ADD16 RP0,RP1
.org 0x676B
    PUSH16 RP0 ; main.c:1021      PUSH16 RP0
.org 0x676D
    LDI16 RP0,0x0000 ; main.c:1022      LDI16 RP0,0x0000
.org 0x6771
    LDI R1,0x00 ; main.c:1023      LDI R1,0
.org 0x6774
    POP16 RP1 ; main.c:1024      POP16 RP1
.org 0x6776
    STX [RP1],R0 ; main.c:1025      STX [RP1],R0
.org 0x6778
    LDI16 RP0,0x0000 ; main.c:1027      LDI16 RP0,0x0000
.org 0x677C
    PUSH16 RP0 ; main.c:1028      PUSH16 RP0
.org 0x677E
    LDI16 RP0,0x001B ; main.c:1029      LDI16 RP0,0x001B
.org 0x6782
    PUSH16 RP0 ; main.c:1030      PUSH16 RP0
.org 0x6784
    LDI16 RP0,0x0001 ; main.c:1031      LDI16 RP0,0x0001
.org 0x6788
    PUSH16 RP0 ; main.c:1032      PUSH16 RP0
.org 0x678A
    LDI16 RP0,0x6BC0 ; main.c:1033      LDI16 RP0,str_1
.org 0x678E
    PUSH16 RP0 ; main.c:1034      PUSH16 RP0
.org 0x6790
    CALL 0x0F94 ; main.c:1035      CALL c_61686E385F746578745F7772697465
.org 0x6793
    ADJSP +8 ; main.c:1036      ADJSP +8
.org 0x6795
    LDI16 RP0,0x0006 ; main.c:1038      LDI16 RP0,0x0006
.org 0x6799
    PUSH16 RP0 ; main.c:1039      PUSH16 RP0
.org 0x679B
    LDI16 RP0,0x001B ; main.c:1040      LDI16 RP0,0x001B
.org 0x679F
    PUSH16 RP0 ; main.c:1041      PUSH16 RP0
.org 0x67A1
    LDI16 RP0,0x0001 ; main.c:1042      LDI16 RP0,0x0001
.org 0x67A5
    PUSH16 RP0 ; main.c:1043      PUSH16 RP0
.org 0x67A7
    LDI16 RP0,0x0008 ; main.c:1044      LDI16 RP0,8
.org 0x67AB
    ADD16 RP0,RP3 ; main.c:1045      ADD16 RP0,RP3
.org 0x67AD
    PUSH16 RP0 ; main.c:1046      PUSH16 RP0
.org 0x67AF
    CALL 0x0F94 ; main.c:1047      CALL c_61686E385F746578745F7772697465
.org 0x67B2
    ADJSP +8 ; main.c:1048      ADJSP +8
.org 0x67B4
    LDI16 RP0,0x0011 ; main.c:1049      LDI16 RP0,0x0011
.org 0x67B8
    PUSH16 RP0 ; main.c:1050      PUSH16 RP0
.org 0x67BA
    LDI16 RP0,0x001B ; main.c:1051      LDI16 RP0,0x001B
.org 0x67BE
    PUSH16 RP0 ; main.c:1052      PUSH16 RP0
.org 0x67C0
    LDI16 RP0,0x0001 ; main.c:1053      LDI16 RP0,0x0001
.org 0x67C4
    PUSH16 RP0 ; main.c:1054      PUSH16 RP0
.org 0x67C6
    LDI16 RP0,0x6BE9 ; main.c:1055      LDI16 RP0,str_2
.org 0x67CA
    PUSH16 RP0 ; main.c:1056      PUSH16 RP0
.org 0x67CC
    CALL 0x0F94 ; main.c:1057      CALL c_61686E385F746578745F7772697465
.org 0x67CF
    ADJSP +8 ; main.c:1058      ADJSP +8
.org 0x67D1
    LDI16 RP0,0x0013 ; main.c:1059      LDI16 RP0,0x0013
.org 0x67D5
    PUSH16 RP0 ; main.c:1060      PUSH16 RP0
.org 0x67D7
    LDI16 RP0,0x001B ; main.c:1061      LDI16 RP0,0x001B
.org 0x67DB
    PUSH16 RP0 ; main.c:1062      PUSH16 RP0
.org 0x67DD
    LDI16 RP0,0x0001 ; main.c:1063      LDI16 RP0,0x0001
.org 0x67E1
    PUSH16 RP0 ; main.c:1064      PUSH16 RP0
.org 0x67E3
    LDI16 RP0,0x0013 ; main.c:1065      LDI16 RP0,19
.org 0x67E7
    ADD16 RP0,RP3 ; main.c:1066      ADD16 RP0,RP3
.org 0x67E9
    PUSH16 RP0 ; main.c:1067      PUSH16 RP0
.org 0x67EB
    CALL 0x0F94 ; main.c:1068      CALL c_61686E385F746578745F7772697465
.org 0x67EE
    ADJSP +8 ; main.c:1069      ADJSP +8
.org 0x67F0
    LDI16 RP0,0x001E ; main.c:1070      LDI16 RP0,0x001E
.org 0x67F4
    PUSH16 RP0 ; main.c:1071      PUSH16 RP0
.org 0x67F6
    LDI16 RP0,0x001B ; main.c:1072      LDI16 RP0,0x001B
.org 0x67FA
    PUSH16 RP0 ; main.c:1073      PUSH16 RP0
.org 0x67FC
    LDI16 RP0,0x0001 ; main.c:1074      LDI16 RP0,0x0001
.org 0x6800
    PUSH16 RP0 ; main.c:1075      PUSH16 RP0
.org 0x6802
    LDI16 RP0,0x001E ; main.c:1076      LDI16 RP0,30
.org 0x6806
    ADD16 RP0,RP3 ; main.c:1077      ADD16 RP0,RP3
.org 0x6808
    PUSH16 RP0 ; main.c:1078      PUSH16 RP0
.org 0x680A
    CALL 0x0F94 ; main.c:1079      CALL c_61686E385F746578745F7772697465
.org 0x680D
    ADJSP +8 ; main.c:1080      ADJSP +8
.org 0x680F
    LDI16 RP0,0x0000 ; main.c:1082      LDI16 RP0,0x0000
.org 0x6813
    PUSH16 RP0 ; main.c:1083      PUSH16 RP0
.org 0x6815
    LDI16 RP0,0x001C ; main.c:1084      LDI16 RP0,0x001C
.org 0x6819
    PUSH16 RP0 ; main.c:1085      PUSH16 RP0
.org 0x681B
    LDI16 RP0,0x0002 ; main.c:1086      LDI16 RP0,0x0002
.org 0x681F
    PUSH16 RP0 ; main.c:1087      PUSH16 RP0
.org 0x6821
    LDI16 RP0,0x6BEB ; main.c:1088      LDI16 RP0,str_3
.org 0x6825
    PUSH16 RP0 ; main.c:1089      PUSH16 RP0
.org 0x6827
    CALL 0x0F94 ; main.c:1090      CALL c_61686E385F746578745F7772697465
.org 0x682A
    ADJSP +8 ; main.c:1091      ADJSP +8
.org 0x682C
    LDI16 RP0,0x0000 ; main.c:1093      LDI16 RP0,0
.org 0x6830
    LDI16 RP1,0x0046 ; main.c:1095      LDI16 RP1,70
.org 0x6834
    ADD16 RP3,RP1 ; main.c:1096      ADD16 RP3,RP1
.org 0x6836
    RET ; main.c:1097      RET
.org 0x6837
    LDI16 RP1,0x000E ; main.c:1101      LDI16 RP1,14
.org 0x683B
    SUB16 RP3,RP1 ; main.c:1102      SUB16 RP3,RP1
.org 0x683D
    LDI16 RP1,0xA000 ; main.c:1103      LDI16 RP1,0xA000
.org 0x6841
    CMP16 RP3,RP1 ; main.c:1104      CMP16 RP3,RP1
.org 0x6843
    BHS +3 ; main.c:1105      BHS +3
.org 0x6845
    JMP 0x6B2A ; main.c:1106      JMP __frame_fault
.org 0x6848
    LDS16 RP0,[SP+4] ; main.c:1107      LDS16 RP0,[SP+4]
.org 0x684B
    STXI16 [RP3+0],RP0 ; main.c:1108      STXI16 [RP3+0],RP0
.org 0x684E
    LDS16 RP0,[SP+2] ; main.c:1109      LDS16 RP0,[SP+2]
.org 0x6851
    STXI16 [RP3+2],RP0 ; main.c:1110      STXI16 [RP3+2],RP0
.org 0x6854
    LDI16 RP0,0x0000 ; main.c:1116      LDI16 RP0,0x0000
.org 0x6858
    PUSH16 RP0 ; main.c:1117      PUSH16 RP0
.org 0x685A
    LDI16 RP0,0x001C ; main.c:1118      LDI16 RP0,0x001C
.org 0x685E
    PUSH16 RP0 ; main.c:1119      PUSH16 RP0
.org 0x6860
    LDI16 RP0,0x0002 ; main.c:1120      LDI16 RP0,0x0002
.org 0x6864
    PUSH16 RP0 ; main.c:1121      PUSH16 RP0
.org 0x6866
    LDI16 RP0,0x6B97 ; main.c:1122      LDI16 RP0,str_0
.org 0x686A
    PUSH16 RP0 ; main.c:1123      PUSH16 RP0
.org 0x686C
    CALL 0x0F94 ; main.c:1124      CALL c_61686E385F746578745F7772697465
.org 0x686F
    ADJSP +8 ; main.c:1125      ADJSP +8
.org 0x6871
    LDI16 RP0,0x0000 ; main.c:1127      LDI16 RP0,0x0000
.org 0x6875
    PUSH16 RP0 ; main.c:1128      PUSH16 RP0
.org 0x6877
    LDI16 RP0,0x001C ; main.c:1129      LDI16 RP0,0x001C
.org 0x687B
    PUSH16 RP0 ; main.c:1130      PUSH16 RP0
.org 0x687D
    LDI16 RP0,0x0002 ; main.c:1131      LDI16 RP0,0x0002
.org 0x6881
    PUSH16 RP0 ; main.c:1132      PUSH16 RP0
.org 0x6883
    LDXI16 RP0,[RP3+0] ; main.c:1133      LDXI16 RP0,[RP3+0]
.org 0x6886
    PUSH16 RP0 ; main.c:1134      PUSH16 RP0
.org 0x6888
    CALL 0x0F94 ; main.c:1135      CALL c_61686E385F746578745F7772697465
.org 0x688B
    ADJSP +8 ; main.c:1136      ADJSP +8
.org 0x688D
    LDXI16 RP0,[RP3+2] ; main.c:1138      LDXI16 RP0,[RP3+2]
.org 0x6890
    OR R0,R1 ; main.c:1139      OR R0,R1
.org 0x6892
    BNE +3 ; main.c:1140      BNE +3
.org 0x6894
    JMP 0x6970 ; main.c:1141      JMP L_119
.org 0x6897
    LDI16 RP0,0x0000 ; main.c:1142      LDI16 RP0,0x0000
.org 0x689B
    LDI R1,0x00 ; main.c:1143      LDI R1,0
.org 0x689E
    STXI [RP3+9],R0 ; main.c:1144      STXI [RP3+9],R0
.org 0x68A1
    LDXI R0,[RP3+9] ; main.c:1146      LDXI R0,[RP3+9]
.org 0x68A4
    LDI R1,0x00 ; main.c:1147      LDI R1,0
.org 0x68A7
    LDI16 RP1,0x0004 ; main.c:1148      LDI16 RP1,0x0004
.org 0x68AB
    CMP16 RP0,RP1 ; main.c:1149      CMP16 RP0,RP1
.org 0x68AD
    BLT +3 ; main.c:1150      BLT +3
.org 0x68AF
    JMP 0x6938 ; main.c:1151      JMP L_125
.org 0x68B2
    LDXI16 RP0,[RP3+2] ; main.c:1152      LDXI16 RP0,[RP3+2]
.org 0x68B5
    PUSH16 RP0 ; main.c:1153      PUSH16 RP0
.org 0x68B7
    LDI16 RP0,0x0003 ; main.c:1154      LDI16 RP0,0x0003
.org 0x68BB
    LDXI R2,[RP3+9] ; main.c:1155      LDXI R2,[RP3+9]
.org 0x68BE
    LDI R3,0x00 ; main.c:1156      LDI R3,0
.org 0x68C1
    SUB16 RP0,RP1 ; main.c:1157      SUB16 RP0,RP1
.org 0x68C3
    SHL R0 ; main.c:1158      SHL R0
.org 0x68C5
    RCL R1 ; main.c:1159      RCL R1
.org 0x68C7
    SHL R0 ; main.c:1160      SHL R0
.org 0x68C9
    RCL R1 ; main.c:1161      RCL R1
.org 0x68CB
    MOV16 RP1,RP0 ; main.c:1162      MOV16 RP1,RP0
.org 0x68CD
    POP16 RP0 ; main.c:1163      POP16 RP0
.org 0x68CF
    ANDI R2,0x0F ; main.c:1164      ANDI R2,15
.org 0x68D2
    BEQ +8 ; main.c:1165      BEQ L_128
.org 0x68D4
    SHR R1 ; main.c:1167      SHR R1
.org 0x68D6
    RCR R0 ; main.c:1168      RCR R0
.org 0x68D8
    DEC R2 ; main.c:1169      DEC R2
.org 0x68DA
    BNE -8 ; main.c:1170      BNE L_127
.org 0x68DC
    ANDI R0,0x0F ; main.c:1172      ANDI R0,15
.org 0x68DF
    LDI R1,0x00 ; main.c:1173      LDI R1,0
.org 0x68E2
    LDI R1,0x00 ; main.c:1174      LDI R1,0
.org 0x68E5
    STXI [RP3+10],R0 ; main.c:1175      STXI [RP3+10],R0
.org 0x68E8
    LDI16 RP0,0x0004 ; main.c:1176      LDI16 RP0,4
.org 0x68EC
    ADD16 RP0,RP3 ; main.c:1177      ADD16 RP0,RP3
.org 0x68EE
    LDXI R2,[RP3+9] ; main.c:1178      LDXI R2,[RP3+9]
.org 0x68F1
    LDI R3,0x00 ; main.c:1179      LDI R3,0
.org 0x68F4
    ADD16 RP0,RP1 ; main.c:1180      ADD16 RP0,RP1
.org 0x68F6
    PUSH16 RP0 ; main.c:1181      PUSH16 RP0
.org 0x68F8
    LDXI R0,[RP3+10] ; main.c:1182      LDXI R0,[RP3+10]
.org 0x68FB
    LDI R1,0x00 ; main.c:1183      LDI R1,0
.org 0x68FE
    LDI16 RP1,0x000A ; main.c:1184      LDI16 RP1,0x000A
.org 0x6902
    CMP16 RP0,RP1 ; main.c:1185      CMP16 RP0,RP1
.org 0x6904
    BGE +14 ; main.c:1186      BGE L_129
.org 0x6906
    LDI16 RP0,0x0030 ; main.c:1188      LDI16 RP0,0x0030
.org 0x690A
    LDXI R2,[RP3+10] ; main.c:1189      LDXI R2,[RP3+10]
.org 0x690D
    LDI R3,0x00 ; main.c:1190      LDI R3,0
.org 0x6910
    ADD16 RP0,RP1 ; main.c:1191      ADD16 RP0,RP1
.org 0x6912
    JR +12 ; main.c:1192      JR L_130
.org 0x6914
    LDI16 RP0,0x0037 ; main.c:1194      LDI16 RP0,0x0037
.org 0x6918
    LDXI R2,[RP3+10] ; main.c:1195      LDXI R2,[RP3+10]
.org 0x691B
    LDI R3,0x00 ; main.c:1196      LDI R3,0
.org 0x691E
    ADD16 RP0,RP1 ; main.c:1197      ADD16 RP0,RP1
.org 0x6920
    LDI R1,0x00 ; main.c:1199      LDI R1,0
.org 0x6923
    POP16 RP1 ; main.c:1200      POP16 RP1
.org 0x6925
    STX [RP1],R0 ; main.c:1201      STX [RP1],R0
.org 0x6927
    LDXI R0,[RP3+9] ; main.c:1204      LDXI R0,[RP3+9]
.org 0x692A
    LDI R1,0x00 ; main.c:1205      LDI R1,0
.org 0x692D
    INC16 RP0 ; main.c:1206      INC16 RP0
.org 0x692F
    LDI R1,0x00 ; main.c:1207      LDI R1,0
.org 0x6932
    STXI [RP3+9],R0 ; main.c:1208      STXI [RP3+9],R0
.org 0x6935
    JMP 0x68A1 ; main.c:1209      JMP L_123
.org 0x6938
    LDI16 RP0,0x0004 ; main.c:1212      LDI16 RP0,4
.org 0x693C
    ADD16 RP0,RP3 ; main.c:1213      ADD16 RP0,RP3
.org 0x693E
    LDI16 RP1,0x0004 ; main.c:1214      LDI16 RP1,0x0004
.org 0x6942
    ADD16 RP0,RP1 ; main.c:1215      ADD16 RP0,RP1
.org 0x6944
    PUSH16 RP0 ; main.c:1216      PUSH16 RP0
.org 0x6946
    LDI16 RP0,0x0000 ; main.c:1217      LDI16 RP0,0x0000
.org 0x694A
    LDI R1,0x00 ; main.c:1218      LDI R1,0
.org 0x694D
    POP16 RP1 ; main.c:1219      POP16 RP1
.org 0x694F
    STX [RP1],R0 ; main.c:1220      STX [RP1],R0
.org 0x6951
    LDI16 RP0,0x0023 ; main.c:1221      LDI16 RP0,0x0023
.org 0x6955
    PUSH16 RP0 ; main.c:1222      PUSH16 RP0
.org 0x6957
    LDI16 RP0,0x001C ; main.c:1223      LDI16 RP0,0x001C
.org 0x695B
    PUSH16 RP0 ; main.c:1224      PUSH16 RP0
.org 0x695D
    LDI16 RP0,0x0002 ; main.c:1225      LDI16 RP0,0x0002
.org 0x6961
    PUSH16 RP0 ; main.c:1226      PUSH16 RP0
.org 0x6963
    LDI16 RP0,0x0004 ; main.c:1227      LDI16 RP0,4
.org 0x6967
    ADD16 RP0,RP3 ; main.c:1228      ADD16 RP0,RP3
.org 0x6969
    PUSH16 RP0 ; main.c:1229      PUSH16 RP0
.org 0x696B
    CALL 0x0F94 ; main.c:1230      CALL c_61686E385F746578745F7772697465
.org 0x696E
    ADJSP +8 ; main.c:1231      ADJSP +8
.org 0x6970
    LDI16 RP0,0x0000 ; main.c:1235      LDI16 RP0,0
.org 0x6974
    LDI16 RP1,0x000E ; main.c:1237      LDI16 RP1,14
.org 0x6978
    ADD16 RP3,RP1 ; main.c:1238      ADD16 RP3,RP1
.org 0x697A
    RET ; main.c:1239      RET
.org 0x697B
    LDI16 RP1,0x000A ; main.c:1243      LDI16 RP1,10
.org 0x697F
    SUB16 RP3,RP1 ; main.c:1244      SUB16 RP3,RP1
.org 0x6981
    LDI16 RP1,0xA000 ; main.c:1245      LDI16 RP1,0xA000
.org 0x6985
    CMP16 RP3,RP1 ; main.c:1246      CMP16 RP3,RP1
.org 0x6987
    BHS +3 ; main.c:1247      BHS +3
.org 0x6989
    JMP 0x6B2A ; main.c:1248      JMP __frame_fault
.org 0x698C
    CALL 0x0F91 ; main.c:1252      CALL c_61686E385F746578745F7265736574
.org 0x698F
    CALL 0x2092 ; main.c:1254      CALL c_6469736B5F6D6F756E74
.org 0x6992
    STXI16 [RP3+0],RP0 ; main.c:1255      STXI16 [RP3+0],RP0
.org 0x6995
    LDXI16 RP0,[RP3+0] ; main.c:1257      LDXI16 RP0,[RP3+0]
.org 0x6998
    OR R0,R1 ; main.c:1258      OR R0,R1
.org 0x699A
    BNE +25 ; main.c:1259      BNE L_141
.org 0x699C
    CALL 0x5B0D ; main.c:1261      CALL c_6D61696C626F785F72656164
.org 0x699F
    OR R0,R1 ; main.c:1262      OR R0,R1
.org 0x69A1
    LDI16 RP0,0x0000 ; main.c:1263      LDI16 RP0,0
.org 0x69A5
    BNE +2 ; main.c:1264      BNE +2
.org 0x69A7
    INC16 RP0 ; main.c:1265      INC16 RP0
.org 0x69A9
    OR R0,R1 ; main.c:1266      OR R0,R1
.org 0x69AB
    LDI16 RP0,0x0000 ; main.c:1267      LDI16 RP0,0
.org 0x69AF
    BEQ +2 ; main.c:1268      BEQ +2
.org 0x69B1
    INC16 RP0 ; main.c:1269      INC16 RP0
.org 0x69B3
    JR +4 ; main.c:1270      JR L_142
.org 0x69B5
    LDI16 RP0,0x0001 ; main.c:1272      LDI16 RP0,1
.org 0x69B9
    OR R0,R1 ; main.c:1274      OR R0,R1
.org 0x69BB
    BNE +35 ; main.c:1275      BNE L_139
.org 0x69BD
    LD R0,[0x8844] ; main.c:1277      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x69C1
    LDI R1,0x00 ; main.c:1278      LDI R1,0
.org 0x69C4
    LDI16 RP1,0x0001 ; main.c:1279      LDI16 RP1,0x0001
.org 0x69C8
    CMP16 RP0,RP1 ; main.c:1280      CMP16 RP0,RP1
.org 0x69CA
    LDI16 RP0,0x0001 ; main.c:1281      LDI16 RP0,1
.org 0x69CE
    BLT +4 ; main.c:1282      BLT +4
.org 0x69D0
    LDI16 RP0,0x0000 ; main.c:1283      LDI16 RP0,0
.org 0x69D4
    OR R0,R1 ; main.c:1284      OR R0,R1
.org 0x69D6
    LDI16 RP0,0x0000 ; main.c:1285      LDI16 RP0,0
.org 0x69DA
    BEQ +2 ; main.c:1286      BEQ +2
.org 0x69DC
    INC16 RP0 ; main.c:1287      INC16 RP0
.org 0x69DE
    JR +4 ; main.c:1288      JR L_140
.org 0x69E0
    LDI16 RP0,0x0001 ; main.c:1290      LDI16 RP0,1
.org 0x69E4
    OR R0,R1 ; main.c:1292      OR R0,R1
.org 0x69E6
    BNE +35 ; main.c:1293      BNE L_137
.org 0x69E8
    LD R0,[0x8844] ; main.c:1295      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x69EC
    LDI R1,0x00 ; main.c:1296      LDI R1,0
.org 0x69EF
    LDI16 RP1,0x0005 ; main.c:1297      LDI16 RP1,0x0005
.org 0x69F3
    CMP16 RP0,RP1 ; main.c:1298      CMP16 RP0,RP1
.org 0x69F5
    LDI16 RP0,0x0001 ; main.c:1299      LDI16 RP0,1
.org 0x69F9
    BGT +4 ; main.c:1300      BGT +4
.org 0x69FB
    LDI16 RP0,0x0000 ; main.c:1301      LDI16 RP0,0
.org 0x69FF
    OR R0,R1 ; main.c:1302      OR R0,R1
.org 0x6A01
    LDI16 RP0,0x0000 ; main.c:1303      LDI16 RP0,0
.org 0x6A05
    BEQ +2 ; main.c:1304      BEQ +2
.org 0x6A07
    INC16 RP0 ; main.c:1305      INC16 RP0
.org 0x6A09
    JR +4 ; main.c:1306      JR L_138
.org 0x6A0B
    LDI16 RP0,0x0001 ; main.c:1308      LDI16 RP0,1
.org 0x6A0F
    OR R0,R1 ; main.c:1310      OR R0,R1
.org 0x6A11
    BEQ +26 ; main.c:1311      BEQ L_135
.org 0x6A13
    LDI16 RP0,0x6C14 ; main.c:1313      LDI16 RP0,str_4
.org 0x6A17
    PUSH16 RP0 ; main.c:1314      PUSH16 RP0
.org 0x6A19
    LDXI16 RP0,[RP3+0] ; main.c:1315      LDXI16 RP0,[RP3+0]
.org 0x6A1C
    PUSH16 RP0 ; main.c:1316      PUSH16 RP0
.org 0x6A1E
    CALL 0x6837 ; main.c:1317      CALL c_7365745F737461747573
.org 0x6A21
    ADJSP +4 ; main.c:1318      ADJSP +4
.org 0x6A23
    CALL 0x64DB ; main.c:1319      CALL c_6B65795F77616974
.org 0x6A26
    LDI16 RP0,0x0000 ; main.c:1320      LDI16 RP0,0x0000
.org 0x6A2A
    JMP 0x6B23 ; main.c:1321      JMP L_131
.org 0x6A2D
    LDI16 RP0,0x8845 ; main.c:1325      LDI16 RP0,c_636F756E7473
.org 0x6A31
    LD R2,[0x885B] ; main.c:1326      LD R2,[c_616374697665]
.org 0x6A35
    LDI R3,0x00 ; main.c:1327      LDI R3,0
.org 0x6A38
    ADD16 RP1,RP1 ; main.c:1328      ADD16 RP1,RP1
.org 0x6A3A
    ADD16 RP0,RP1 ; main.c:1329      ADD16 RP0,RP1
.org 0x6A3C
    PUSH16 RP0 ; main.c:1330      PUSH16 RP0
.org 0x6A3E
    LDI16 RP0,0x8849 ; main.c:1331      LDI16 RP0,c_637572736F72
.org 0x6A42
    LD R2,[0x885B] ; main.c:1332      LD R2,[c_616374697665]
.org 0x6A46
    LDI R3,0x00 ; main.c:1333      LDI R3,0
.org 0x6A49
    ADD16 RP1,RP1 ; main.c:1334      ADD16 RP1,RP1
.org 0x6A4B
    ADD16 RP0,RP1 ; main.c:1335      ADD16 RP0,RP1
.org 0x6A4D
    LDX16 RP0,[RP0] ; main.c:1336      LDX16 RP0,[RP0]
.org 0x6A4F
    INC16 RP0 ; main.c:1337      INC16 RP0
.org 0x6A51
    POP16 RP1 ; main.c:1338      POP16 RP1
.org 0x6A53
    STX16 [RP1],RP0 ; main.c:1339      STX16 [RP1],RP0
.org 0x6A55
    LD R0,[0x8844] ; main.c:1341      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x6A59
    LDI R1,0x00 ; main.c:1342      LDI R1,0
.org 0x6A5C
    LDI16 RP1,0x0001 ; main.c:1343      LDI16 RP1,0x0001
.org 0x6A60
    CMP16 RP0,RP1 ; main.c:1344      CMP16 RP0,RP1
.org 0x6A62
    BNE +13 ; main.c:1345      BNE L_144
.org 0x6A64
    LDI16 RP0,0x8880 ; main.c:1347      LDI16 RP0,c_73656C6563746564
.org 0x6A68
    PUSH16 RP0 ; main.c:1348      PUSH16 RP0
.org 0x6A6A
    CALL 0x6DAF ; main.c:1349      CALL c_7669657765725F6F70656E
.org 0x6A6D
    ADJSP +2 ; main.c:1350      ADJSP +2
.org 0x6A6F
    JR +73 ; main.c:1351      JR L_145
.org 0x6A71
    LD R0,[0x8844] ; main.c:1353      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x6A75
    LDI R1,0x00 ; main.c:1354      LDI R1,0
.org 0x6A78
    LDI16 RP1,0x0004 ; main.c:1355      LDI16 RP1,0x0004
.org 0x6A7C
    CMP16 RP0,RP1 ; main.c:1356      CMP16 RP0,RP1
.org 0x6A7E
    BNE +5 ; main.c:1357      BNE L_146
.org 0x6A80
    CALL 0x6DF5 ; main.c:1359      CALL c_66696C655F696E666F
.org 0x6A83
    JR +53 ; main.c:1360      JR L_147
.org 0x6A85
    LD R0,[0x8844] ; main.c:1362      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x6A89
    LDI R1,0x00 ; main.c:1363      LDI R1,0
.org 0x6A8C
    LDI16 RP1,0x0005 ; main.c:1364      LDI16 RP1,0x0005
.org 0x6A90
    CMP16 RP0,RP1 ; main.c:1365      CMP16 RP0,RP1
.org 0x6A92
    BNE +5 ; main.c:1366      BNE L_148
.org 0x6A94
    CALL 0x6DC3 ; main.c:1368      CALL c_6170705F6D656E75
.org 0x6A97
    JR +33 ; main.c:1369      JR L_149
.org 0x6A99
    LD R0,[0x8844] ; main.c:1371      LD R0,[c_6D61696C626F785F6D6F6465]
.org 0x6A9D
    LDI R1,0x00 ; main.c:1372      LDI R1,0
.org 0x6AA0
    LDI16 RP1,0x0003 ; main.c:1373      LDI16 RP1,0x0003
.org 0x6AA4
    CMP16 RP0,RP1 ; main.c:1374      CMP16 RP0,RP1
.org 0x6AA6
    LDI16 RP0,0x0001 ; main.c:1375      LDI16 RP0,1
.org 0x6AAA
    BEQ +4 ; main.c:1376      BEQ +4
.org 0x6AAC
    LDI16 RP0,0x0000 ; main.c:1377      LDI16 RP0,0
.org 0x6AB0
    LDI R1,0x00 ; main.c:1378      LDI R1,0
.org 0x6AB3
    PUSH16 RP0 ; main.c:1379      PUSH16 RP0
.org 0x6AB5
    CALL 0x6DB9 ; main.c:1380      CALL c_656469746F725F6F70656E
.org 0x6AB8
    ADJSP +2 ; main.c:1381      ADJSP +2
.org 0x6ABA
    LDI16 RP0,0x0000 ; main.c:1386      LDI16 RP0,0x0000
.org 0x6ABE
    LDI R1,0x00 ; main.c:1387      LDI R1,0
.org 0x6AC1
    PUSH16 RP0 ; main.c:1388      PUSH16 RP0
.org 0x6AC3
    CALL 0x5932 ; main.c:1389      CALL c_6D61696C626F785F7772697465
.org 0x6AC6
    ADJSP +2 ; main.c:1390      ADJSP +2
.org 0x6AC8
    STXI16 [RP3+0],RP0 ; main.c:1391      STXI16 [RP3+0],RP0
.org 0x6ACB
    LDXI16 RP0,[RP3+0] ; main.c:1392      LDXI16 RP0,[RP3+0]
.org 0x6ACE
    OR R0,R1 ; main.c:1393      OR R0,R1
.org 0x6AD0
    LDI16 RP0,0x0000 ; main.c:1394      LDI16 RP0,0
.org 0x6AD4
    BNE +2 ; main.c:1395      BNE +2
.org 0x6AD6
    INC16 RP0 ; main.c:1396      INC16 RP0
.org 0x6AD8
    OR R0,R1 ; main.c:1397      OR R0,R1
.org 0x6ADA
    BEQ +14 ; main.c:1398      BEQ L_150
.org 0x6ADC
    LDI16 RP0,0x6C33 ; main.c:1400      LDI16 RP0,str_5
.org 0x6AE0
    PUSH16 RP0 ; main.c:1401      PUSH16 RP0
.org 0x6AE2
    CALL 0x56B5 ; main.c:1402      CALL c_6C61756E63685F6E616D6564
.org 0x6AE5
    ADJSP +2 ; main.c:1403      ADJSP +2
.org 0x6AE7
    STXI16 [RP3+0],RP0 ; main.c:1404      STXI16 [RP3+0],RP0
.org 0x6AEA
    LDXI16 RP0,[RP3+0] ; main.c:1407      LDXI16 RP0,[RP3+0]
.org 0x6AED
    LDI16 RP1,0x7203 ; main.c:1408      LDI16 RP1,0x7203
.org 0x6AF1
    CMP16 RP0,RP1 ; main.c:1409      CMP16 RP0,RP1
.org 0x6AF3
    BNE +14 ; main.c:1410      BNE L_152
.org 0x6AF5
    LDI16 RP0,0x6C3F ; main.c:1412      LDI16 RP0,str_6
.org 0x6AF9
    PUSH16 RP0 ; main.c:1413      PUSH16 RP0
.org 0x6AFB
    CALL 0x56B5 ; main.c:1414      CALL c_6C61756E63685F6E616D6564
.org 0x6AFE
    ADJSP +2 ; main.c:1415      ADJSP +2
.org 0x6B00
    STXI16 [RP3+0],RP0 ; main.c:1416      STXI16 [RP3+0],RP0
.org 0x6B03
    CALL 0x5EF1 ; main.c:1419      CALL c_6D61696C626F785F636C656172
.org 0x6B06
    LDI16 RP0,0x6C4B ; main.c:1420      LDI16 RP0,str_7
.org 0x6B0A
    PUSH16 RP0 ; main.c:1421      PUSH16 RP0
.org 0x6B0C
    LDXI16 RP0,[RP3+0] ; main.c:1422      LDXI16 RP0,[RP3+0]
.org 0x6B0F
    PUSH16 RP0 ; main.c:1423      PUSH16 RP0
.org 0x6B11
    CALL 0x6837 ; main.c:1424      CALL c_7365745F737461747573
.org 0x6B14
    ADJSP +4 ; main.c:1425      ADJSP +4
.org 0x6B16
    CALL 0x64DB ; main.c:1426      CALL c_6B65795F77616974
.org 0x6B19
    LDI16 RP0,0x0000 ; main.c:1427      LDI16 RP0,0x0000
.org 0x6B1D
    JR +4 ; main.c:1428      JR L_131
.org 0x6B1F
    LDI16 RP0,0x0000 ; main.c:1430      LDI16 RP0,0
.org 0x6B23
    LDI16 RP1,0x000A ; main.c:1432      LDI16 RP1,10
.org 0x6B27
    ADD16 RP3,RP1 ; main.c:1433      ADD16 RP3,RP1
.org 0x6B29
    RET ; main.c:1434      RET
.org 0x6B2A
    HALT ; main.c:1436      HALT
.org 0x6B2B
    JR -3 ; main.c:1437      JR __frame_fault
.org 0x6B2D
    PUSH16 RP3 ; main.c:1442      PUSH16 RP3
.org 0x6B2F
    LDI R7,0x00 ; main.c:1443      LDI R7,0
.org 0x6B32
    TEST R1,R1 ; main.c:1444      TEST R1,R1
.org 0x6B34
    BPL +9 ; main.c:1445      BPL __div_rhs
.org 0x6B36
    NOT R0 ; main.c:1446      NOT R0
.org 0x6B38
    NOT R1 ; main.c:1447      NOT R1
.org 0x6B3A
    INC16 RP0 ; main.c:1448      INC16 RP0
.org 0x6B3C
    LDI R7,0x03 ; main.c:1449      LDI R7,3
.org 0x6B3F
    TEST R3,R3 ; main.c:1451      TEST R3,R3
.org 0x6B41
    BPL +16 ; main.c:1452      BPL __div_run
.org 0x6B43
    NOT R2 ; main.c:1453      NOT R2
.org 0x6B45
    NOT R3 ; main.c:1454      NOT R3
.org 0x6B47
    INC16 RP1 ; main.c:1455      INC16 RP1
.org 0x6B49
    XORI R7,0x01 ; main.c:1456      XORI R7,1
.org 0x6B4C
    JR +5 ; main.c:1457      JR __div_run
.org 0x6B4E
    PUSH16 RP3 ; main.c:1459      PUSH16 RP3
.org 0x6B50
    LDI R7,0x00 ; main.c:1460      LDI R7,0
.org 0x6B53
    MOV R6,R2 ; main.c:1462      MOV R6,R2
.org 0x6B55
    OR R6,R3 ; main.c:1463      OR R6,R3
.org 0x6B57
    BEQ +46 ; main.c:1464      BEQ __div_zero
.org 0x6B59
    LDI R6,0x10 ; main.c:1465      LDI R6,16
.org 0x6B5C
    LDI16 RP2,0x0000 ; main.c:1466      LDI16 RP2,0
.org 0x6B60
    ADD16 RP0,RP0 ; main.c:1468      ADD16 RP0,RP0
.org 0x6B62
    ADC16 RP2,RP2 ; main.c:1469      ADC16 RP2,RP2
.org 0x6B64
    CMP16 RP2,RP1 ; main.c:1470      CMP16 RP2,RP1
.org 0x6B66
    BLO +4 ; main.c:1471      BLO __div_next
.org 0x6B68
    SUB16 RP2,RP1 ; main.c:1472      SUB16 RP2,RP1
.org 0x6B6A
    INC16 RP0 ; main.c:1473      INC16 RP0
.org 0x6B6C
    DEC R6 ; main.c:1475      DEC R6
.org 0x6B6E
    BNE -16 ; main.c:1476      BNE __div_loop
.org 0x6B70
    SHR R7 ; main.c:1477      SHR R7
.org 0x6B72
    BCC +6 ; main.c:1478      BCC __div_sign_r
.org 0x6B74
    NOT R0 ; main.c:1479      NOT R0
.org 0x6B76
    NOT R1 ; main.c:1480      NOT R1
.org 0x6B78
    INC16 RP0 ; main.c:1481      INC16 RP0
.org 0x6B7A
    SHR R7 ; main.c:1483      SHR R7
.org 0x6B7C
    BCC +6 ; main.c:1484      BCC __div_done
.org 0x6B7E
    NOT R4 ; main.c:1485      NOT R4
.org 0x6B80
    NOT R5 ; main.c:1486      NOT R5
.org 0x6B82
    INC16 RP2 ; main.c:1487      INC16 RP2
.org 0x6B84
    POP16 RP3 ; main.c:1489      POP16 RP3
.org 0x6B86
    RET ; main.c:1490      RET
.org 0x6B87
    HALT ; main.c:1492      HALT
.org 0x6B88
    JR -3 ; main.c:1493      JR __div_zero
.org 0x6B8A
    LDXI16 RP2,[RP0+0] ; main.c:1495      LDXI16 RP2,[RP0+0]
.org 0x6B8D
    STXI16 [RP1+0],RP2 ; main.c:1496      STXI16 [RP1+0],RP2
.org 0x6B90
    LDXI16 RP2,[RP0+2] ; main.c:1497      LDXI16 RP2,[RP0+2]
.org 0x6B93
    STXI16 [RP1+2],RP2 ; main.c:1498      STXI16 [RP1+2],RP2
.org 0x6B96
    RET ; main.c:1499      RET
.org 0x6B97
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6BA7
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6BB7
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6BC0
    .byte 0x43,0x4F,0x50,0x59,0x3A,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6BD0
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6BE0
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6BE9
    .byte 0x2F,0x00
.org 0x6BEB
    .byte 0x45,0x53,0x43,0x20,0x43,0x41,0x4E,0x43,0x45,0x4C,0x20,0x28,0x43,0x55,0x52,0x52
.org 0x6BFB
    .byte 0x45,0x4E,0x54,0x20,0x46,0x49,0x4C,0x45,0x29,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6C0B
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6C14
    .byte 0x53,0x54,0x41,0x52,0x54,0x20,0x54,0x4F,0x4F,0x4C,0x53,0x20,0x46,0x52,0x4F,0x4D
.org 0x6C24
    .byte 0x20,0x41,0x48,0x4E,0x20,0x43,0x4F,0x4D,0x4D,0x41,0x4E,0x44,0x45,0x52,0x00
.org 0x6C33
    .byte 0x41,0x48,0x4E,0x43,0x4D,0x44,0x20,0x20,0x41,0x38,0x58,0x00
.org 0x6C3F
    .byte 0x4D,0x59,0x41,0x50,0x50,0x20,0x20,0x20,0x41,0x38,0x58,0x00
.org 0x6C4B
    .byte 0x52,0x45,0x54,0x55,0x52,0x4E,0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x20,0x2D,0x20
.org 0x6C5B
    .byte 0x52,0x45,0x42,0x4F,0x4F,0x54,0x20,0x54,0x4F,0x20,0x53,0x48,0x45,0x4C,0x4C,0x00
.org 0x6C6B
    LDI16 RP1,0x0006 ; screen.c:8      LDI16 RP1,6
.org 0x6C6F
    SUB16 RP3,RP1 ; screen.c:9      SUB16 RP3,RP1
.org 0x6C71
    LDI16 RP1,0xA000 ; screen.c:10      LDI16 RP1,0xA000
.org 0x6C75
    CMP16 RP3,RP1 ; screen.c:11      CMP16 RP3,RP1
.org 0x6C77
    BHS +3 ; screen.c:12      BHS +3
.org 0x6C79
    JMP 0x6D3E ; screen.c:13      JMP __frame_fault
.org 0x6C7C
    LDI16 RP1,0x0006 ; screen.c:14      LDI16 RP1,6
.org 0x6C80
    ADD16 RP3,RP1 ; screen.c:15      ADD16 RP3,RP1
.org 0x6C82
    RET ; screen.c:16      RET
.org 0x6C83
    LDI16 RP1,0x000E ; screen.c:20      LDI16 RP1,14
.org 0x6C87
    SUB16 RP3,RP1 ; screen.c:21      SUB16 RP3,RP1
.org 0x6C89
    LDI16 RP1,0xA000 ; screen.c:22      LDI16 RP1,0xA000
.org 0x6C8D
    CMP16 RP3,RP1 ; screen.c:23      CMP16 RP3,RP1
.org 0x6C8F
    BHS +3 ; screen.c:24      BHS +3
.org 0x6C91
    JMP 0x6D3E ; screen.c:25      JMP __frame_fault
.org 0x6C94
    LDI16 RP0,0x0000 ; screen.c:29      LDI16 RP0,0x0000
.org 0x6C98
    LDI R1,0x00 ; screen.c:30      LDI R1,0
.org 0x6C9B
    STXI [RP3+0],R0 ; screen.c:31      STXI [RP3+0],R0
.org 0x6C9E
    LDXI R0,[RP3+0] ; screen.c:33      LDXI R0,[RP3+0]
.org 0x6CA1
    LDI R1,0x00 ; screen.c:34      LDI R1,0
.org 0x6CA4
    LDI16 RP1,0x0028 ; screen.c:35      LDI16 RP1,0x0028
.org 0x6CA8
    CMP16 RP0,RP1 ; screen.c:36      CMP16 RP0,RP1
.org 0x6CAA
    BGE +41 ; screen.c:37      BGE L_8
.org 0x6CAC
    LDI16 RP0,0x8AC8 ; screen.c:39      LDI16 RP0,c_7669657765725F726F77
.org 0x6CB0
    LDXI R2,[RP3+0] ; screen.c:40      LDXI R2,[RP3+0]
.org 0x6CB3
    LDI R3,0x00 ; screen.c:41      LDI R3,0
.org 0x6CB6
    ADD16 RP0,RP1 ; screen.c:42      ADD16 RP0,RP1
.org 0x6CB8
    PUSH16 RP0 ; screen.c:43      PUSH16 RP0
.org 0x6CBA
    LDI16 RP0,0x0020 ; screen.c:44      LDI16 RP0,0x0020
.org 0x6CBE
    LDI R1,0x00 ; screen.c:45      LDI R1,0
.org 0x6CC1
    POP16 RP1 ; screen.c:46      POP16 RP1
.org 0x6CC3
    STX [RP1],R0 ; screen.c:47      STX [RP1],R0
.org 0x6CC5
    LDXI R0,[RP3+0] ; screen.c:49      LDXI R0,[RP3+0]
.org 0x6CC8
    LDI R1,0x00 ; screen.c:50      LDI R1,0
.org 0x6CCB
    INC16 RP0 ; screen.c:51      INC16 RP0
.org 0x6CCD
    LDI R1,0x00 ; screen.c:52      LDI R1,0
.org 0x6CD0
    STXI [RP3+0],R0 ; screen.c:53      STXI [RP3+0],R0
.org 0x6CD3
    JR -55 ; screen.c:54      JR L_6
.org 0x6CD5
    LDI16 RP0,0x8AC8 ; screen.c:57      LDI16 RP0,c_7669657765725F726F77
.org 0x6CD9
    LDI16 RP1,0x0028 ; screen.c:58      LDI16 RP1,0x0028
.org 0x6CDD
    ADD16 RP0,RP1 ; screen.c:59      ADD16 RP0,RP1
.org 0x6CDF
    PUSH16 RP0 ; screen.c:60      PUSH16 RP0
.org 0x6CE1
    LDI16 RP0,0x0000 ; screen.c:61      LDI16 RP0,0x0000
.org 0x6CE5
    LDI R1,0x00 ; screen.c:62      LDI R1,0
.org 0x6CE8
    POP16 RP1 ; screen.c:63      POP16 RP1
.org 0x6CEA
    STX [RP1],R0 ; screen.c:64      STX [RP1],R0
.org 0x6CEC
    LDI16 RP0,0x0000 ; screen.c:65      LDI16 RP0,0x0000
.org 0x6CF0
    LDI R1,0x00 ; screen.c:66      LDI R1,0
.org 0x6CF3
    STXI [RP3+0],R0 ; screen.c:67      STXI [RP3+0],R0
.org 0x6CF6
    LDXI R0,[RP3+0] ; screen.c:69      LDXI R0,[RP3+0]
.org 0x6CF9
    LDI R1,0x00 ; screen.c:70      LDI R1,0
.org 0x6CFC
    LDI16 RP1,0x001E ; screen.c:71      LDI16 RP1,0x001E
.org 0x6D00
    CMP16 RP0,RP1 ; screen.c:72      CMP16 RP0,RP1
.org 0x6D02
    BGE +47 ; screen.c:73      BGE L_12
.org 0x6D04
    LDI16 RP0,0x0000 ; screen.c:75      LDI16 RP0,0x0000
.org 0x6D08
    PUSH16 RP0 ; screen.c:76      PUSH16 RP0
.org 0x6D0A
    LDXI R0,[RP3+0] ; screen.c:77      LDXI R0,[RP3+0]
.org 0x6D0D
    LDI R1,0x00 ; screen.c:78      LDI R1,0
.org 0x6D10
    PUSH16 RP0 ; screen.c:79      PUSH16 RP0
.org 0x6D12
    LDI16 RP0,0x0000 ; screen.c:80      LDI16 RP0,0x0000
.org 0x6D16
    PUSH16 RP0 ; screen.c:81      PUSH16 RP0
.org 0x6D18
    LDI16 RP0,0x8AC8 ; screen.c:82      LDI16 RP0,c_7669657765725F726F77
.org 0x6D1C
    PUSH16 RP0 ; screen.c:83      PUSH16 RP0
.org 0x6D1E
    CALL 0x0F94 ; screen.c:84      CALL c_61686E385F746578745F7772697465
.org 0x6D21
    ADJSP +8 ; screen.c:85      ADJSP +8
.org 0x6D23
    LDXI R0,[RP3+0] ; screen.c:87      LDXI R0,[RP3+0]
.org 0x6D26
    LDI R1,0x00 ; screen.c:88      LDI R1,0
.org 0x6D29
    INC16 RP0 ; screen.c:89      INC16 RP0
.org 0x6D2B
    LDI R1,0x00 ; screen.c:90      LDI R1,0
.org 0x6D2E
    STXI [RP3+0],R0 ; screen.c:91      STXI [RP3+0],R0
.org 0x6D31
    JR -61 ; screen.c:92      JR L_10
.org 0x6D33
    LDI16 RP0,0x0000 ; screen.c:96      LDI16 RP0,0
.org 0x6D37
    LDI16 RP1,0x000E ; screen.c:98      LDI16 RP1,14
.org 0x6D3B
    ADD16 RP3,RP1 ; screen.c:99      ADD16 RP3,RP1
.org 0x6D3D
    RET ; screen.c:100      RET
.org 0x6D3E
    HALT ; screen.c:102      HALT
.org 0x6D3F
    JR -3 ; screen.c:103      JR __frame_fault
.org 0x6D41
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:4   LDI16 RP0,57368
.org 0x6D45
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x6D48
    JMP 0x6DFF ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x6D4B
    LDI16 RP0,0xE3FD ; __overlay_dispatch.asm:9   LDI16 RP0,58365
.org 0x6D4F
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x6D52
    JMP 0x6DFF ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x6D55
    LDI16 RP0,0xEAE7 ; __overlay_dispatch.asm:14   LDI16 RP0,60135
.org 0x6D59
    LDI R4,0x70 ; __overlay_dispatch.asm:15   LDI R4,112
.org 0x6D5C
    JMP 0x6DFF ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x6D5F
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:19   LDI16 RP0,57368
.org 0x6D63
    LDI R4,0x71 ; __overlay_dispatch.asm:20   LDI R4,113
.org 0x6D66
    JMP 0x6DFF ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x6D69
    LDI16 RP0,0xE40A ; __overlay_dispatch.asm:24   LDI16 RP0,58378
.org 0x6D6D
    LDI R4,0x71 ; __overlay_dispatch.asm:25   LDI R4,113
.org 0x6D70
    JMP 0x6DFF ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x6D73
    LDI16 RP0,0xE64C ; __overlay_dispatch.asm:29   LDI16 RP0,58956
.org 0x6D77
    LDI R4,0x71 ; __overlay_dispatch.asm:30   LDI R4,113
.org 0x6D7A
    JMP 0x6DFF ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x6D7D
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:34   LDI16 RP0,57368
.org 0x6D81
    LDI R4,0x72 ; __overlay_dispatch.asm:35   LDI R4,114
.org 0x6D84
    JMP 0x6DFF ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x6D87
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:39   LDI16 RP0,57368
.org 0x6D8B
    LDI R4,0x73 ; __overlay_dispatch.asm:40   LDI R4,115
.org 0x6D8E
    JMP 0x6DFF ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x6D91
    LDI16 RP0,0xE067 ; __overlay_dispatch.asm:44   LDI16 RP0,57447
.org 0x6D95
    LDI R4,0x73 ; __overlay_dispatch.asm:45   LDI R4,115
.org 0x6D98
    JMP 0x6DFF ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x6D9B
    LDI16 RP0,0xE104 ; __overlay_dispatch.asm:49   LDI16 RP0,57604
.org 0x6D9F
    LDI R4,0x73 ; __overlay_dispatch.asm:50   LDI R4,115
.org 0x6DA2
    JMP 0x6DFF ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x6DA5
    LDI16 RP0,0xE178 ; __overlay_dispatch.asm:54   LDI16 RP0,57720
.org 0x6DA9
    LDI R4,0x73 ; __overlay_dispatch.asm:55   LDI R4,115
.org 0x6DAC
    JMP 0x6DFF ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x6DAF
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:59   LDI16 RP0,57368
.org 0x6DB3
    LDI R4,0x74 ; __overlay_dispatch.asm:60   LDI R4,116
.org 0x6DB6
    JMP 0x6DFF ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x6DB9
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:64   LDI16 RP0,57368
.org 0x6DBD
    LDI R4,0x75 ; __overlay_dispatch.asm:65   LDI R4,117
.org 0x6DC0
    JMP 0x6DFF ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x6DC3
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:69   LDI16 RP0,57368
.org 0x6DC7
    LDI R4,0x76 ; __overlay_dispatch.asm:70   LDI R4,118
.org 0x6DCA
    JMP 0x6DFF ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x6DCD
    LDI16 RP0,0xE6AA ; __overlay_dispatch.asm:74   LDI16 RP0,59050
.org 0x6DD1
    LDI R4,0x76 ; __overlay_dispatch.asm:75   LDI R4,118
.org 0x6DD4
    JMP 0x6DFF ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x6DD7
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:79   LDI16 RP0,57368
.org 0x6DDB
    LDI R4,0x77 ; __overlay_dispatch.asm:80   LDI R4,119
.org 0x6DDE
    JMP 0x6DFF ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x6DE1
    LDI16 RP0,0xE2F9 ; __overlay_dispatch.asm:84   LDI16 RP0,58105
.org 0x6DE5
    LDI R4,0x77 ; __overlay_dispatch.asm:85   LDI R4,119
.org 0x6DE8
    JMP 0x6DFF ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x6DEB
    LDI16 RP0,0xE624 ; __overlay_dispatch.asm:89   LDI16 RP0,58916
.org 0x6DEF
    LDI R4,0x77 ; __overlay_dispatch.asm:90   LDI R4,119
.org 0x6DF2
    JMP 0x6DFF ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x6DF5
    LDI16 RP0,0xE718 ; __overlay_dispatch.asm:94   LDI16 RP0,59160
.org 0x6DF9
    LDI R4,0x77 ; __overlay_dispatch.asm:95   LDI R4,119
.org 0x6DFC
    JMP 0x6DFF ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x6DFF
    POP16 RP1 ; __overlay_dispatch.asm:101      POP16 RP1
.org 0x6E01
    PUSH16 RP0 ; __overlay_dispatch.asm:102      PUSH16 RP0
.org 0x6E03
    PUSH16 RP2 ; __overlay_dispatch.asm:103      PUSH16 RP2
.org 0x6E05
    LD R0,[0x8AFB] ; __overlay_dispatch.asm:104      LD R0,[__ovl_depth]
.org 0x6E09
    LDI R1,0x10 ; __overlay_dispatch.asm:105      LDI R1,16
.org 0x6E0C
    CMP R0,R1 ; __overlay_dispatch.asm:106      CMP R0,R1
.org 0x6E0E
    BLO +3 ; __overlay_dispatch.asm:107      BLO __ovl_room
.org 0x6E10
    JMP 0x6E71 ; __overlay_dispatch.asm:108      JMP __ovl_fault
.org 0x6E13
    LDI R1,0x00 ; __overlay_dispatch.asm:110      LDI R1,0
.org 0x6E16
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:111      ADD16 RP0,RP0
.org 0x6E18
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:112      ADD16 RP0,RP0
.org 0x6E1A
    LDI16 RP2,0x8AFC ; __overlay_dispatch.asm:113      LDI16 RP2,__ovl_records
.org 0x6E1E
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:114      ADD16 RP0,RP2
.org 0x6E20
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:115      STX16 [RP0],RP1
.org 0x6E22
    INC16 RP0 ; __overlay_dispatch.asm:116      INC16 RP0
.org 0x6E24
    INC16 RP0 ; __overlay_dispatch.asm:117      INC16 RP0
.org 0x6E26
    LD R4,[0xF000] ; __overlay_dispatch.asm:118      LD R4,[0xF000]
.org 0x6E2A
    STX [RP0],R4 ; __overlay_dispatch.asm:119      STX [RP0],R4
.org 0x6E2C
    LD R0,[0x8AFB] ; __overlay_dispatch.asm:120      LD R0,[__ovl_depth]
.org 0x6E30
    INC R0 ; __overlay_dispatch.asm:121      INC R0
.org 0x6E32
    ST [0x8AFB],R0 ; __overlay_dispatch.asm:122      ST [__ovl_depth],R0
.org 0x6E36
    POP16 RP2 ; __overlay_dispatch.asm:123      POP16 RP2
.org 0x6E38
    ST [0xF000],R4 ; __overlay_dispatch.asm:124      ST [0xF000],R4
.org 0x6E3C
    POP16 RP0 ; __overlay_dispatch.asm:125      POP16 RP0
.org 0x6E3E
    LDI16 RP1,0x6E47 ; __overlay_dispatch.asm:126      LDI16 RP1,__ovl_return
.org 0x6E42
    PUSH16 RP1 ; __overlay_dispatch.asm:127      PUSH16 RP1
.org 0x6E44
    PUSH16 RP0 ; __overlay_dispatch.asm:128      PUSH16 RP0
.org 0x6E46
    RET ; __overlay_dispatch.asm:129      RET
.org 0x6E47
    PUSH16 RP0 ; __overlay_dispatch.asm:131      PUSH16 RP0
.org 0x6E49
    LD R0,[0x8AFB] ; __overlay_dispatch.asm:132      LD R0,[__ovl_depth]
.org 0x6E4D
    DEC R0 ; __overlay_dispatch.asm:133      DEC R0
.org 0x6E4F
    ST [0x8AFB],R0 ; __overlay_dispatch.asm:134      ST [__ovl_depth],R0
.org 0x6E53
    LDI R1,0x00 ; __overlay_dispatch.asm:135      LDI R1,0
.org 0x6E56
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:136      ADD16 RP0,RP0
.org 0x6E58
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:137      ADD16 RP0,RP0
.org 0x6E5A
    LDI16 RP2,0x8AFC ; __overlay_dispatch.asm:138      LDI16 RP2,__ovl_records
.org 0x6E5E
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:139      ADD16 RP0,RP2
.org 0x6E60
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:140      LDX16 RP1,[RP0]
.org 0x6E62
    INC16 RP0 ; __overlay_dispatch.asm:141      INC16 RP0
.org 0x6E64
    INC16 RP0 ; __overlay_dispatch.asm:142      INC16 RP0
.org 0x6E66
    LDX R4,[RP0] ; __overlay_dispatch.asm:143      LDX R4,[RP0]
.org 0x6E68
    ST [0xF000],R4 ; __overlay_dispatch.asm:144      ST [0xF000],R4
.org 0x6E6C
    POP16 RP0 ; __overlay_dispatch.asm:145      POP16 RP0
.org 0x6E6E
    PUSH16 RP1 ; __overlay_dispatch.asm:146      PUSH16 RP1
.org 0x6E70
    RET ; __overlay_dispatch.asm:147      RET
.org 0x6E71
    DI ; __overlay_dispatch.asm:149      DI
.org 0x6E72
    HALT ; __overlay_dispatch.asm:150      HALT
.org 0x6E73
    JR -4 ; __overlay_dispatch.asm:151      JR __ovl_fault
.org 0x6E75
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x6E77
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x6E7A
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x6E7D
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x6E80
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x6E84
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x6E86
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x6E88
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x6E8A
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x6E8C
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x6E8E
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x6E90
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x6E92
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x6E94
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x6E96
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x6E97
    LDS16 RP0,[SP+8] ; ahn8_stage.asm:5      LDS16 RP0,[SP+8]
.org 0x6E9A
    LDS16 RP1,[SP+6] ; ahn8_stage.asm:6      LDS16 RP1,[SP+6]
.org 0x6E9D
    LDS16 RP2,[SP+4] ; ahn8_stage.asm:7      LDS16 RP2,[SP+4]
.org 0x6EA0
    ADD16 RP2,RP0 ; ahn8_stage.asm:8      ADD16 RP2,RP0
.org 0x6EA2
    PUSH16 RP3 ; ahn8_stage.asm:9      PUSH16 RP3
.org 0x6EA4
    LDS16 RP3,[SP+4] ; ahn8_stage.asm:10      LDS16 RP3,[SP+4]
.org 0x6EA7
    PUSH16 RP2 ; ahn8_stage.asm:11      PUSH16 RP2
.org 0x6EA9
    LDX R4,[RP0] ; ahn8_stage.asm:13      LDX R4,[RP0]
.org 0x6EAB
    STX [RP1],R4 ; ahn8_stage.asm:14      STX [RP1],R4
.org 0x6EAD
    LDX R4,[RP1] ; ahn8_stage.asm:15      LDX R4,[RP1]
.org 0x6EAF
    XOR R7,R4 ; ahn8_stage.asm:16      XOR R7,R4
.org 0x6EB1
    LDI R5,0x08 ; ahn8_stage.asm:17      LDI R5,8
.org 0x6EB4
    SHL R6 ; ahn8_stage.asm:19      SHL R6
.org 0x6EB6
    RCL R7 ; ahn8_stage.asm:20      RCL R7
.org 0x6EB8
    BCC +6 ; ahn8_stage.asm:21      BCC stage_no_xor
.org 0x6EBA
    XORI R6,0x21 ; ahn8_stage.asm:22      XORI R6,0x21
.org 0x6EBD
    XORI R7,0x10 ; ahn8_stage.asm:23      XORI R7,0x10
.org 0x6EC0
    DEC R5 ; ahn8_stage.asm:25      DEC R5
.org 0x6EC2
    BNE -16 ; ahn8_stage.asm:26      BNE stage_bit
.org 0x6EC4
    INC16 RP0 ; ahn8_stage.asm:27      INC16 RP0
.org 0x6EC6
    INC16 RP1 ; ahn8_stage.asm:28      INC16 RP1
.org 0x6EC8
    LDS16 RP2,[SP+0] ; ahn8_stage.asm:29      LDS16 RP2,[SP+0]
.org 0x6ECB
    CMP16 RP0,RP2 ; ahn8_stage.asm:30      CMP16 RP0,RP2
.org 0x6ECD
    BNE -38 ; ahn8_stage.asm:31      BNE stage_byte
.org 0x6ECF
    ADJSP +2 ; ahn8_stage.asm:32      ADJSP 2
.org 0x6ED1
    MOV R0,R6 ; ahn8_stage.asm:33      MOV R0,R6
.org 0x6ED3
    MOV R1,R7 ; ahn8_stage.asm:34      MOV R1,R7
.org 0x6ED5
    POP16 RP3 ; ahn8_stage.asm:35      POP16 RP3
.org 0x6ED7
    RET ; ahn8_stage.asm:36      RET
.org 0x6ED8
    RET ; ahn8_wmul.c:6      RET
.org 0x6ED9
    LDI16 RP1,0x0018 ; ahn8_wmul.c:10      LDI16 RP1,24
.org 0x6EDD
    SUB16 RP3,RP1 ; ahn8_wmul.c:11      SUB16 RP3,RP1
.org 0x6EDF
    LDI16 RP1,0xA000 ; ahn8_wmul.c:12      LDI16 RP1,0xA000
.org 0x6EE3
    CMP16 RP3,RP1 ; ahn8_wmul.c:13      CMP16 RP3,RP1
.org 0x6EE5
    BHS +3 ; ahn8_wmul.c:14      BHS +3
.org 0x6EE7
    JMP 0x7030 ; ahn8_wmul.c:15      JMP __frame_fault
.org 0x6EEA
    LDS16 RP0,[SP+6] ; ahn8_wmul.c:16      LDS16 RP0,[SP+6]
.org 0x6EED
    STXI16 [RP3+0],RP0 ; ahn8_wmul.c:17      STXI16 [RP3+0],RP0
.org 0x6EF0
    LDS16 RP0,[SP+4] ; ahn8_wmul.c:18      LDS16 RP0,[SP+4]
.org 0x6EF3
    STXI16 [RP3+2],RP0 ; ahn8_wmul.c:19      STXI16 [RP3+2],RP0
.org 0x6EF6
    LDS16 RP0,[SP+2] ; ahn8_wmul.c:20      LDS16 RP0,[SP+2]
.org 0x6EF9
    STXI16 [RP3+4],RP0 ; ahn8_wmul.c:21      STXI16 [RP3+4],RP0
.org 0x6EFC
    LDI16 RP0,0x0006 ; ahn8_wmul.c:24      LDI16 RP0,6
.org 0x6F00
    ADD16 RP0,RP3 ; ahn8_wmul.c:25      ADD16 RP0,RP3
.org 0x6F02
    LDI16 RP1,0x704C ; ahn8_wmul.c:26      LDI16 RP1,init_0
.org 0x6F06
    LDI16 RP2,0x0008 ; ahn8_wmul.c:27      LDI16 RP2,8
.org 0x6F0A
    PUSH16 RP3 ; ahn8_wmul.c:28      PUSH16 RP3
.org 0x6F0C
    LDX R6,[RP1] ; ahn8_wmul.c:30      LDX R6,[RP1]
.org 0x6F0E
    STX [RP0],R6 ; ahn8_wmul.c:31      STX [RP0],R6
.org 0x6F10
    INC16 RP0 ; ahn8_wmul.c:32      INC16 RP0
.org 0x6F12
    INC16 RP1 ; ahn8_wmul.c:33      INC16 RP1
.org 0x6F14
    DEC16 RP2 ; ahn8_wmul.c:34      DEC16 RP2
.org 0x6F16
    BNE -12 ; ahn8_wmul.c:35      BNE L_4
.org 0x6F18
    POP16 RP3 ; ahn8_wmul.c:36      POP16 RP3
.org 0x6F1A
    LDI16 RP0,0x0000 ; ahn8_wmul.c:44      LDI16 RP0,0x0000
.org 0x6F1E
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:45      STXI16 [RP3+14],RP0
.org 0x6F21
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:47      LDXI16 RP0,[RP3+14]
.org 0x6F24
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:48      LDXI16 RP1,[RP3+4]
.org 0x6F27
    CMP16 RP0,RP1 ; ahn8_wmul.c:49      CMP16 RP0,RP1
.org 0x6F29
    BLO +3 ; ahn8_wmul.c:50      BLO +3
.org 0x6F2B
    JMP 0x6FE5 ; ahn8_wmul.c:51      JMP L_14
.org 0x6F2E
    LDI16 RP0,0x0000 ; ahn8_wmul.c:53      LDI16 RP0,0x0000
.org 0x6F32
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:54      STXI16 [RP3+20],RP0
.org 0x6F35
    LDI16 RP0,0x0000 ; ahn8_wmul.c:56      LDI16 RP0,0x0000
.org 0x6F39
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:57      STXI16 [RP3+16],RP0
.org 0x6F3C
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:59      LDXI16 RP0,[RP3+16]
.org 0x6F3F
    PUSH16 RP0 ; ahn8_wmul.c:60      PUSH16 RP0
.org 0x6F41
    LDXI16 RP0,[RP3+4] ; ahn8_wmul.c:61      LDXI16 RP0,[RP3+4]
.org 0x6F44
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:62      LDXI16 RP1,[RP3+14]
.org 0x6F47
    SUB16 RP0,RP1 ; ahn8_wmul.c:63      SUB16 RP0,RP1
.org 0x6F49
    MOV16 RP1,RP0 ; ahn8_wmul.c:64      MOV16 RP1,RP0
.org 0x6F4B
    POP16 RP0 ; ahn8_wmul.c:65      POP16 RP0
.org 0x6F4D
    CMP16 RP0,RP1 ; ahn8_wmul.c:66      CMP16 RP0,RP1
.org 0x6F4F
    BLO +3 ; ahn8_wmul.c:67      BLO +3
.org 0x6F51
    JMP 0x6FD6 ; ahn8_wmul.c:68      JMP L_19
.org 0x6F54
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:70      LDXI16 RP0,[RP3+14]
.org 0x6F57
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:71      LDXI16 RP1,[RP3+16]
.org 0x6F5A
    ADD16 RP0,RP1 ; ahn8_wmul.c:72      ADD16 RP0,RP1
.org 0x6F5C
    STXI16 [RP3+18],RP0 ; ahn8_wmul.c:73      STXI16 [RP3+18],RP0
.org 0x6F5F
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:75      LDXI16 RP0,[RP3+0]
.org 0x6F62
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:76      LDXI16 RP1,[RP3+14]
.org 0x6F65
    ADD16 RP0,RP1 ; ahn8_wmul.c:77      ADD16 RP0,RP1
.org 0x6F67
    LDX R0,[RP0] ; ahn8_wmul.c:78      LDX R0,[RP0]
.org 0x6F69
    LDI R1,0x00 ; ahn8_wmul.c:79      LDI R1,0
.org 0x6F6C
    PUSH16 RP0 ; ahn8_wmul.c:80      PUSH16 RP0
.org 0x6F6E
    LDXI16 RP0,[RP3+2] ; ahn8_wmul.c:81      LDXI16 RP0,[RP3+2]
.org 0x6F71
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:82      LDXI16 RP1,[RP3+16]
.org 0x6F74
    ADD16 RP0,RP1 ; ahn8_wmul.c:83      ADD16 RP0,RP1
.org 0x6F76
    LDX R0,[RP0] ; ahn8_wmul.c:84      LDX R0,[RP0]
.org 0x6F78
    LDI R1,0x00 ; ahn8_wmul.c:85      LDI R1,0
.org 0x6F7B
    MOV16 RP1,RP0 ; ahn8_wmul.c:86      MOV16 RP1,RP0
.org 0x6F7D
    POP16 RP0 ; ahn8_wmul.c:87      POP16 RP0
.org 0x6F7F
    CALL 0x7033 ; ahn8_wmul.c:88      CALL __mul
.org 0x6F82
    PUSH16 RP0 ; ahn8_wmul.c:89      PUSH16 RP0
.org 0x6F84
    LDI16 RP0,0x0006 ; ahn8_wmul.c:90      LDI16 RP0,6
.org 0x6F88
    ADD16 RP0,RP3 ; ahn8_wmul.c:91      ADD16 RP0,RP3
.org 0x6F8A
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:92      LDXI16 RP1,[RP3+18]
.org 0x6F8D
    ADD16 RP0,RP1 ; ahn8_wmul.c:93      ADD16 RP0,RP1
.org 0x6F8F
    LDX R0,[RP0] ; ahn8_wmul.c:94      LDX R0,[RP0]
.org 0x6F91
    LDI R1,0x00 ; ahn8_wmul.c:95      LDI R1,0
.org 0x6F94
    MOV16 RP1,RP0 ; ahn8_wmul.c:96      MOV16 RP1,RP0
.org 0x6F96
    POP16 RP0 ; ahn8_wmul.c:97      POP16 RP0
.org 0x6F98
    ADD16 RP0,RP1 ; ahn8_wmul.c:98      ADD16 RP0,RP1
.org 0x6F9A
    LDXI16 RP1,[RP3+20] ; ahn8_wmul.c:99      LDXI16 RP1,[RP3+20]
.org 0x6F9D
    ADD16 RP0,RP1 ; ahn8_wmul.c:100      ADD16 RP0,RP1
.org 0x6F9F
    STXI16 [RP3+22],RP0 ; ahn8_wmul.c:101      STXI16 [RP3+22],RP0
.org 0x6FA2
    LDI16 RP0,0x0006 ; ahn8_wmul.c:103      LDI16 RP0,6
.org 0x6FA6
    ADD16 RP0,RP3 ; ahn8_wmul.c:104      ADD16 RP0,RP3
.org 0x6FA8
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:105      LDXI16 RP1,[RP3+18]
.org 0x6FAB
    ADD16 RP0,RP1 ; ahn8_wmul.c:106      ADD16 RP0,RP1
.org 0x6FAD
    PUSH16 RP0 ; ahn8_wmul.c:107      PUSH16 RP0
.org 0x6FAF
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:108      LDXI16 RP0,[RP3+22]
.org 0x6FB2
    LDI R1,0x00 ; ahn8_wmul.c:109      LDI R1,0
.org 0x6FB5
    LDI R1,0x00 ; ahn8_wmul.c:110      LDI R1,0
.org 0x6FB8
    POP16 RP1 ; ahn8_wmul.c:111      POP16 RP1
.org 0x6FBA
    STX [RP1],R0 ; ahn8_wmul.c:112      STX [RP1],R0
.org 0x6FBC
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:114      LDXI16 RP0,[RP3+22]
.org 0x6FBF
    MOV R0,R1 ; ahn8_wmul.c:115      MOV R0,R1
.org 0x6FC1
    LDI R1,0x00 ; ahn8_wmul.c:116      LDI R1,0
.org 0x6FC4
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:117      STXI16 [RP3+20],RP0
.org 0x6FC7
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:121      LDXI16 RP0,[RP3+16]
.org 0x6FCA
    MOV16 RP2,RP0 ; ahn8_wmul.c:122      MOV16 RP2,RP0
.org 0x6FCC
    INC16 RP0 ; ahn8_wmul.c:123      INC16 RP0
.org 0x6FCE
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:124      STXI16 [RP3+16],RP0
.org 0x6FD1
    MOV16 RP0,RP2 ; ahn8_wmul.c:125      MOV16 RP0,RP2
.org 0x6FD3
    JMP 0x6F3C ; ahn8_wmul.c:126      JMP L_17
.org 0x6FD6
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:132      LDXI16 RP0,[RP3+14]
.org 0x6FD9
    MOV16 RP2,RP0 ; ahn8_wmul.c:133      MOV16 RP2,RP0
.org 0x6FDB
    INC16 RP0 ; ahn8_wmul.c:134      INC16 RP0
.org 0x6FDD
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:135      STXI16 [RP3+14],RP0
.org 0x6FE0
    MOV16 RP0,RP2 ; ahn8_wmul.c:136      MOV16 RP0,RP2
.org 0x6FE2
    JMP 0x6F21 ; ahn8_wmul.c:137      JMP L_12
.org 0x6FE5
    LDI16 RP0,0x0000 ; ahn8_wmul.c:141      LDI16 RP0,0x0000
.org 0x6FE9
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:142      STXI16 [RP3+14],RP0
.org 0x6FEC
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:144      LDXI16 RP0,[RP3+14]
.org 0x6FEF
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:145      LDXI16 RP1,[RP3+4]
.org 0x6FF2
    CMP16 RP0,RP1 ; ahn8_wmul.c:146      CMP16 RP0,RP1
.org 0x6FF4
    BHS +47 ; ahn8_wmul.c:147      BHS L_24
.org 0x6FF6
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:149      LDXI16 RP0,[RP3+0]
.org 0x6FF9
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:150      LDXI16 RP1,[RP3+14]
.org 0x6FFC
    ADD16 RP0,RP1 ; ahn8_wmul.c:151      ADD16 RP0,RP1
.org 0x6FFE
    PUSH16 RP0 ; ahn8_wmul.c:152      PUSH16 RP0
.org 0x7000
    LDI16 RP0,0x0006 ; ahn8_wmul.c:153      LDI16 RP0,6
.org 0x7004
    ADD16 RP0,RP3 ; ahn8_wmul.c:154      ADD16 RP0,RP3
.org 0x7006
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:155      LDXI16 RP1,[RP3+14]
.org 0x7009
    ADD16 RP0,RP1 ; ahn8_wmul.c:156      ADD16 RP0,RP1
.org 0x700B
    LDX R0,[RP0] ; ahn8_wmul.c:157      LDX R0,[RP0]
.org 0x700D
    LDI R1,0x00 ; ahn8_wmul.c:158      LDI R1,0
.org 0x7010
    LDI R1,0x00 ; ahn8_wmul.c:159      LDI R1,0
.org 0x7013
    POP16 RP1 ; ahn8_wmul.c:160      POP16 RP1
.org 0x7015
    STX [RP1],R0 ; ahn8_wmul.c:161      STX [RP1],R0
.org 0x7017
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:163      LDXI16 RP0,[RP3+14]
.org 0x701A
    MOV16 RP2,RP0 ; ahn8_wmul.c:164      MOV16 RP2,RP0
.org 0x701C
    INC16 RP0 ; ahn8_wmul.c:165      INC16 RP0
.org 0x701E
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:166      STXI16 [RP3+14],RP0
.org 0x7021
    MOV16 RP0,RP2 ; ahn8_wmul.c:167      MOV16 RP0,RP2
.org 0x7023
    JR -57 ; ahn8_wmul.c:168      JR L_22
.org 0x7025
    LDI16 RP0,0x0000 ; ahn8_wmul.c:172      LDI16 RP0,0
.org 0x7029
    LDI16 RP1,0x0018 ; ahn8_wmul.c:174      LDI16 RP1,24
.org 0x702D
    ADD16 RP3,RP1 ; ahn8_wmul.c:175      ADD16 RP3,RP1
.org 0x702F
    RET ; ahn8_wmul.c:176      RET
.org 0x7030
    HALT ; ahn8_wmul.c:178      HALT
.org 0x7031
    JR -3 ; ahn8_wmul.c:179      JR __frame_fault
.org 0x7033
    LDI16 RP2,0x0000 ; ahn8_wmul.c:182      LDI16 RP2,0
.org 0x7037
    SHR R3 ; ahn8_wmul.c:184      SHR R3
.org 0x7039
    RCR R2 ; ahn8_wmul.c:185      RCR R2
.org 0x703B
    BCC +2 ; ahn8_wmul.c:186      BCC __mul_next
.org 0x703D
    ADD16 RP2,RP0 ; ahn8_wmul.c:187      ADD16 RP2,RP0
.org 0x703F
    ADD16 RP0,RP0 ; ahn8_wmul.c:189      ADD16 RP0,RP0
.org 0x7041
    TEST R3,R3 ; ahn8_wmul.c:190      TEST R3,R3
.org 0x7043
    BNE -14 ; ahn8_wmul.c:191      BNE __mul_loop
.org 0x7045
    TEST R2,R2 ; ahn8_wmul.c:192      TEST R2,R2
.org 0x7047
    BNE -18 ; ahn8_wmul.c:193      BNE __mul_loop
.org 0x7049
    MOV16 RP0,RP2 ; ahn8_wmul.c:194      MOV16 RP0,RP2
.org 0x704B
    RET ; ahn8_wmul.c:195      RET
.org 0x704C
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7054
    RET ; ahn8_wdiv.c:6      RET
.org 0x7055
    LDI16 RP1,0x000A ; ahn8_wdiv.c:10      LDI16 RP1,10
.org 0x7059
    SUB16 RP3,RP1 ; ahn8_wdiv.c:11      SUB16 RP3,RP1
.org 0x705B
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:12      LDI16 RP1,0xA000
.org 0x705F
    CMP16 RP3,RP1 ; ahn8_wdiv.c:13      CMP16 RP3,RP1
.org 0x7061
    BHS +3 ; ahn8_wdiv.c:14      BHS +3
.org 0x7063
    JMP 0x7515 ; ahn8_wdiv.c:15      JMP __frame_fault
.org 0x7066
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:16      LDS16 RP0,[SP+4]
.org 0x7069
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:17      STXI16 [RP3+0],RP0
.org 0x706C
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:18      LDS16 RP0,[SP+2]
.org 0x706F
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:19      STXI16 [RP3+2],RP0
.org 0x7072
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:23      LDI16 RP0,0x0001
.org 0x7076
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:24      STXI16 [RP3+6],RP0
.org 0x7079
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:28      LDI16 RP0,0x0000
.org 0x707D
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:29      STXI16 [RP3+4],RP0
.org 0x7080
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:31      LDXI16 RP0,[RP3+4]
.org 0x7083
    LDXI16 RP1,[RP3+2] ; ahn8_wdiv.c:32      LDXI16 RP1,[RP3+2]
.org 0x7086
    CMP16 RP0,RP1 ; ahn8_wdiv.c:33      CMP16 RP0,RP1
.org 0x7088
    BHS +81 ; ahn8_wdiv.c:34      BHS L_10
.org 0x708A
    LDI16 RP0,0x00FF ; ahn8_wdiv.c:36      LDI16 RP0,0x00FF
.org 0x708E
    PUSH16 RP0 ; ahn8_wdiv.c:37      PUSH16 RP0
.org 0x7090
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:38      LDXI16 RP0,[RP3+0]
.org 0x7093
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:39      LDXI16 RP1,[RP3+4]
.org 0x7096
    ADD16 RP0,RP1 ; ahn8_wdiv.c:40      ADD16 RP0,RP1
.org 0x7098
    LDX R0,[RP0] ; ahn8_wdiv.c:41      LDX R0,[RP0]
.org 0x709A
    LDI R1,0x00 ; ahn8_wdiv.c:42      LDI R1,0
.org 0x709D
    MOV16 RP1,RP0 ; ahn8_wdiv.c:43      MOV16 RP1,RP0
.org 0x709F
    POP16 RP0 ; ahn8_wdiv.c:44      POP16 RP0
.org 0x70A1
    SUB16 RP0,RP1 ; ahn8_wdiv.c:45      SUB16 RP0,RP1
.org 0x70A3
    LDXI16 RP1,[RP3+6] ; ahn8_wdiv.c:46      LDXI16 RP1,[RP3+6]
.org 0x70A6
    ADD16 RP0,RP1 ; ahn8_wdiv.c:47      ADD16 RP0,RP1
.org 0x70A8
    STXI16 [RP3+8],RP0 ; ahn8_wdiv.c:48      STXI16 [RP3+8],RP0
.org 0x70AB
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:49      LDXI16 RP0,[RP3+0]
.org 0x70AE
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:50      LDXI16 RP1,[RP3+4]
.org 0x70B1
    ADD16 RP0,RP1 ; ahn8_wdiv.c:51      ADD16 RP0,RP1
.org 0x70B3
    PUSH16 RP0 ; ahn8_wdiv.c:52      PUSH16 RP0
.org 0x70B5
    LDXI16 RP0,[RP3+8] ; ahn8_wdiv.c:53      LDXI16 RP0,[RP3+8]
.org 0x70B8
    LDI R1,0x00 ; ahn8_wdiv.c:54      LDI R1,0
.org 0x70BB
    LDI R1,0x00 ; ahn8_wdiv.c:55      LDI R1,0
.org 0x70BE
    POP16 RP1 ; ahn8_wdiv.c:56      POP16 RP1
.org 0x70C0
    STX [RP1],R0 ; ahn8_wdiv.c:57      STX [RP1],R0
.org 0x70C2
    LDXI16 RP0,[RP3+8] ; ahn8_wdiv.c:58      LDXI16 RP0,[RP3+8]
.org 0x70C5
    MOV R0,R1 ; ahn8_wdiv.c:59      MOV R0,R1
.org 0x70C7
    LDI R1,0x00 ; ahn8_wdiv.c:60      LDI R1,0
.org 0x70CA
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:61      STXI16 [RP3+6],RP0
.org 0x70CD
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:64      LDXI16 RP0,[RP3+4]
.org 0x70D0
    MOV16 RP2,RP0 ; ahn8_wdiv.c:65      MOV16 RP2,RP0
.org 0x70D2
    INC16 RP0 ; ahn8_wdiv.c:66      INC16 RP0
.org 0x70D4
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:67      STXI16 [RP3+4],RP0
.org 0x70D7
    MOV16 RP0,RP2 ; ahn8_wdiv.c:68      MOV16 RP0,RP2
.org 0x70D9
    JR -91 ; ahn8_wdiv.c:69      JR L_8
.org 0x70DB
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:73      LDI16 RP0,0
.org 0x70DF
    LDI16 RP1,0x000A ; ahn8_wdiv.c:75      LDI16 RP1,10
.org 0x70E3
    ADD16 RP3,RP1 ; ahn8_wdiv.c:76      ADD16 RP3,RP1
.org 0x70E5
    RET ; ahn8_wdiv.c:77      RET
.org 0x70E6
    LDI16 RP1,0x0008 ; ahn8_wdiv.c:81      LDI16 RP1,8
.org 0x70EA
    SUB16 RP3,RP1 ; ahn8_wdiv.c:82      SUB16 RP3,RP1
.org 0x70EC
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:83      LDI16 RP1,0xA000
.org 0x70F0
    CMP16 RP3,RP1 ; ahn8_wdiv.c:84      CMP16 RP3,RP1
.org 0x70F2
    BHS +3 ; ahn8_wdiv.c:85      BHS +3
.org 0x70F4
    JMP 0x7515 ; ahn8_wdiv.c:86      JMP __frame_fault
.org 0x70F7
    LDS16 RP0,[SP+6] ; ahn8_wdiv.c:87      LDS16 RP0,[SP+6]
.org 0x70FA
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:88      STXI16 [RP3+0],RP0
.org 0x70FD
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:89      LDS16 RP0,[SP+4]
.org 0x7100
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:90      STXI16 [RP3+2],RP0
.org 0x7103
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:91      LDS16 RP0,[SP+2]
.org 0x7106
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:92      STXI16 [RP3+4],RP0
.org 0x7109
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:96      LDXI16 RP0,[RP3+4]
.org 0x710C
    OR R0,R1 ; ahn8_wdiv.c:97      OR R0,R1
.org 0x710E
    BEQ +96 ; ahn8_wdiv.c:98      BEQ L_18
.org 0x7110
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:100      LDXI16 RP0,[RP3+4]
.org 0x7113
    MOV16 RP2,RP0 ; ahn8_wdiv.c:101      MOV16 RP2,RP0
.org 0x7115
    DEC16 RP0 ; ahn8_wdiv.c:102      DEC16 RP0
.org 0x7117
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:103      STXI16 [RP3+4],RP0
.org 0x711A
    MOV16 RP0,RP2 ; ahn8_wdiv.c:104      MOV16 RP0,RP2
.org 0x711C
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:105      LDXI16 RP0,[RP3+0]
.org 0x711F
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:106      LDXI16 RP1,[RP3+4]
.org 0x7122
    ADD16 RP0,RP1 ; ahn8_wdiv.c:107      ADD16 RP0,RP1
.org 0x7124
    LDX R0,[RP0] ; ahn8_wdiv.c:108      LDX R0,[RP0]
.org 0x7126
    LDI R1,0x00 ; ahn8_wdiv.c:109      LDI R1,0
.org 0x7129
    PUSH16 RP0 ; ahn8_wdiv.c:110      PUSH16 RP0
.org 0x712B
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:111      LDXI16 RP0,[RP3+2]
.org 0x712E
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:112      LDXI16 RP1,[RP3+4]
.org 0x7131
    ADD16 RP0,RP1 ; ahn8_wdiv.c:113      ADD16 RP0,RP1
.org 0x7133
    LDX R0,[RP0] ; ahn8_wdiv.c:114      LDX R0,[RP0]
.org 0x7135
    LDI R1,0x00 ; ahn8_wdiv.c:115      LDI R1,0
.org 0x7138
    MOV16 RP1,RP0 ; ahn8_wdiv.c:116      MOV16 RP1,RP0
.org 0x713A
    POP16 RP0 ; ahn8_wdiv.c:117      POP16 RP0
.org 0x713C
    CMP16 RP0,RP1 ; ahn8_wdiv.c:118      CMP16 RP0,RP1
.org 0x713E
    BEQ +46 ; ahn8_wdiv.c:119      BEQ L_20
.org 0x7140
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:121      LDXI16 RP0,[RP3+0]
.org 0x7143
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:122      LDXI16 RP1,[RP3+4]
.org 0x7146
    ADD16 RP0,RP1 ; ahn8_wdiv.c:123      ADD16 RP0,RP1
.org 0x7148
    LDX R0,[RP0] ; ahn8_wdiv.c:124      LDX R0,[RP0]
.org 0x714A
    LDI R1,0x00 ; ahn8_wdiv.c:125      LDI R1,0
.org 0x714D
    PUSH16 RP0 ; ahn8_wdiv.c:126      PUSH16 RP0
.org 0x714F
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:127      LDXI16 RP0,[RP3+2]
.org 0x7152
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:128      LDXI16 RP1,[RP3+4]
.org 0x7155
    ADD16 RP0,RP1 ; ahn8_wdiv.c:129      ADD16 RP0,RP1
.org 0x7157
    LDX R0,[RP0] ; ahn8_wdiv.c:130      LDX R0,[RP0]
.org 0x7159
    LDI R1,0x00 ; ahn8_wdiv.c:131      LDI R1,0
.org 0x715C
    MOV16 RP1,RP0 ; ahn8_wdiv.c:132      MOV16 RP1,RP0
.org 0x715E
    POP16 RP0 ; ahn8_wdiv.c:133      POP16 RP0
.org 0x7160
    CMP16 RP0,RP1 ; ahn8_wdiv.c:134      CMP16 RP0,RP1
.org 0x7162
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:135      LDI16 RP0,1
.org 0x7166
    BGT +4 ; ahn8_wdiv.c:136      BGT +4
.org 0x7168
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:137      LDI16 RP0,0
.org 0x716C
    JR +12 ; ahn8_wdiv.c:138      JR L_12
.org 0x716E
    JR -103 ; ahn8_wdiv.c:142      JR L_16
.org 0x7170
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:146      LDI16 RP0,0x0001
.org 0x7174
    JR +4 ; ahn8_wdiv.c:147      JR L_12
.org 0x7176
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:149      LDI16 RP0,0
.org 0x717A
    LDI16 RP1,0x0008 ; ahn8_wdiv.c:151      LDI16 RP1,8
.org 0x717E
    ADD16 RP3,RP1 ; ahn8_wdiv.c:152      ADD16 RP3,RP1
.org 0x7180
    RET ; ahn8_wdiv.c:153      RET
.org 0x7181
    LDI16 RP1,0x0020 ; ahn8_wdiv.c:157      LDI16 RP1,32
.org 0x7185
    SUB16 RP3,RP1 ; ahn8_wdiv.c:158      SUB16 RP3,RP1
.org 0x7187
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:159      LDI16 RP1,0xA000
.org 0x718B
    CMP16 RP3,RP1 ; ahn8_wdiv.c:160      CMP16 RP3,RP1
.org 0x718D
    BHS +3 ; ahn8_wdiv.c:161      BHS +3
.org 0x718F
    JMP 0x7515 ; ahn8_wdiv.c:162      JMP __frame_fault
.org 0x7192
    LDS16 RP0,[SP+8] ; ahn8_wdiv.c:163      LDS16 RP0,[SP+8]
.org 0x7195
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:164      STXI16 [RP3+0],RP0
.org 0x7198
    LDS16 RP0,[SP+6] ; ahn8_wdiv.c:165      LDS16 RP0,[SP+6]
.org 0x719B
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:166      STXI16 [RP3+2],RP0
.org 0x719E
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:167      LDS16 RP0,[SP+4]
.org 0x71A1
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:168      STXI16 [RP3+4],RP0
.org 0x71A4
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:169      LDS16 RP0,[SP+2]
.org 0x71A7
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:170      STXI16 [RP3+6],RP0
.org 0x71AA
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:173      LDI16 RP0,8
.org 0x71AE
    ADD16 RP0,RP3 ; ahn8_wdiv.c:174      ADD16 RP0,RP3
.org 0x71B0
    LDI16 RP1,0x7518 ; ahn8_wdiv.c:175      LDI16 RP1,init_0
.org 0x71B4
    LDI16 RP2,0x0008 ; ahn8_wdiv.c:176      LDI16 RP2,8
.org 0x71B8
    PUSH16 RP3 ; ahn8_wdiv.c:177      PUSH16 RP3
.org 0x71BA
    LDX R6,[RP1] ; ahn8_wdiv.c:179      LDX R6,[RP1]
.org 0x71BC
    STX [RP0],R6 ; ahn8_wdiv.c:180      STX [RP0],R6
.org 0x71BE
    INC16 RP0 ; ahn8_wdiv.c:181      INC16 RP0
.org 0x71C0
    INC16 RP1 ; ahn8_wdiv.c:182      INC16 RP1
.org 0x71C2
    DEC16 RP2 ; ahn8_wdiv.c:183      DEC16 RP2
.org 0x71C4
    BNE -12 ; ahn8_wdiv.c:184      BNE L_25
.org 0x71C6
    POP16 RP3 ; ahn8_wdiv.c:185      POP16 RP3
.org 0x71C8
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:193      LDI16 RP0,0x0000
.org 0x71CC
    STXI16 [RP3+26],RP0 ; ahn8_wdiv.c:194      STXI16 [RP3+26],RP0
.org 0x71CF
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:196      LDI16 RP0,0x0000
.org 0x71D3
    STXI16 [RP3+28],RP0 ; ahn8_wdiv.c:197      STXI16 [RP3+28],RP0
.org 0x71D6
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:199      LDI16 RP0,0x0000
.org 0x71DA
    STXI16 [RP3+30],RP0 ; ahn8_wdiv.c:200      STXI16 [RP3+30],RP0
.org 0x71DD
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:203      LDI16 RP0,0x0000
.org 0x71E1
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:204      STXI16 [RP3+16],RP0
.org 0x71E4
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:206      LDXI16 RP0,[RP3+16]
.org 0x71E7
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:207      LDXI16 RP1,[RP3+4]
.org 0x71EA
    CMP16 RP0,RP1 ; ahn8_wdiv.c:208      CMP16 RP0,RP1
.org 0x71EC
    BHS +43 ; ahn8_wdiv.c:209      BHS L_38
.org 0x71EE
    LDXI16 RP0,[RP3+30] ; ahn8_wdiv.c:211      LDXI16 RP0,[RP3+30]
.org 0x71F1
    PUSH16 RP0 ; ahn8_wdiv.c:212      PUSH16 RP0
.org 0x71F3
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:213      LDXI16 RP0,[RP3+2]
.org 0x71F6
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:214      LDXI16 RP1,[RP3+16]
.org 0x71F9
    ADD16 RP0,RP1 ; ahn8_wdiv.c:215      ADD16 RP0,RP1
.org 0x71FB
    LDX R0,[RP0] ; ahn8_wdiv.c:216      LDX R0,[RP0]
.org 0x71FD
    LDI R1,0x00 ; ahn8_wdiv.c:217      LDI R1,0
.org 0x7200
    MOV16 RP1,RP0 ; ahn8_wdiv.c:218      MOV16 RP1,RP0
.org 0x7202
    POP16 RP0 ; ahn8_wdiv.c:219      POP16 RP0
.org 0x7204
    OR R0,R2 ; ahn8_wdiv.c:220      OR R0,R2
.org 0x7206
    OR R1,R3 ; ahn8_wdiv.c:221      OR R1,R3
.org 0x7208
    STXI16 [RP3+30],RP0 ; ahn8_wdiv.c:222      STXI16 [RP3+30],RP0
.org 0x720B
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:224      LDXI16 RP0,[RP3+16]
.org 0x720E
    MOV16 RP2,RP0 ; ahn8_wdiv.c:225      MOV16 RP2,RP0
.org 0x7210
    INC16 RP0 ; ahn8_wdiv.c:226      INC16 RP0
.org 0x7212
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:227      STXI16 [RP3+16],RP0
.org 0x7215
    MOV16 RP0,RP2 ; ahn8_wdiv.c:228      MOV16 RP0,RP2
.org 0x7217
    JR -53 ; ahn8_wdiv.c:229      JR L_36
.org 0x7219
    LDXI16 RP0,[RP3+30] ; ahn8_wdiv.c:233      LDXI16 RP0,[RP3+30]
.org 0x721C
    OR R0,R1 ; ahn8_wdiv.c:234      OR R0,R1
.org 0x721E
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:235      LDI16 RP0,0
.org 0x7222
    BNE +2 ; ahn8_wdiv.c:236      BNE +2
.org 0x7224
    INC16 RP0 ; ahn8_wdiv.c:237      INC16 RP0
.org 0x7226
    OR R0,R1 ; ahn8_wdiv.c:238      OR R0,R1
.org 0x7228
    BEQ +7 ; ahn8_wdiv.c:239      BEQ L_39
.org 0x722A
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:241      LDI16 RP0,0x0001
.org 0x722E
    JMP 0x750E ; ahn8_wdiv.c:242      JMP L_22
.org 0x7231
    LDXI16 RP0,[RP3+6] ; ahn8_wdiv.c:245      LDXI16 RP0,[RP3+6]
.org 0x7234
    ANDI R0,0x01 ; ahn8_wdiv.c:246      ANDI R0,1
.org 0x7237
    LDI R1,0x00 ; ahn8_wdiv.c:247      LDI R1,0
.org 0x723A
    OR R0,R1 ; ahn8_wdiv.c:248      OR R0,R1
.org 0x723C
    BNE +3 ; ahn8_wdiv.c:249      BNE +3
.org 0x723E
    JMP 0x72C9 ; ahn8_wdiv.c:250      JMP L_41
.org 0x7241
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:252      LDXI16 RP0,[RP3+0]
.org 0x7244
    PUSH16 RP0 ; ahn8_wdiv.c:253      PUSH16 RP0
.org 0x7246
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:254      LDXI16 RP0,[RP3+4]
.org 0x7249
    DEC16 RP0 ; ahn8_wdiv.c:255      DEC16 RP0
.org 0x724B
    MOV16 RP1,RP0 ; ahn8_wdiv.c:256      MOV16 RP1,RP0
.org 0x724D
    POP16 RP0 ; ahn8_wdiv.c:257      POP16 RP0
.org 0x724F
    ADD16 RP0,RP1 ; ahn8_wdiv.c:258      ADD16 RP0,RP1
.org 0x7251
    LDX R0,[RP0] ; ahn8_wdiv.c:259      LDX R0,[RP0]
.org 0x7253
    LDI R1,0x00 ; ahn8_wdiv.c:260      LDI R1,0
.org 0x7256
    ANDI R0,0x80 ; ahn8_wdiv.c:261      ANDI R0,128
.org 0x7259
    LDI R1,0x00 ; ahn8_wdiv.c:262      LDI R1,0
.org 0x725C
    LDI16 RP1,0x0000 ; ahn8_wdiv.c:263      LDI16 RP1,0x0000
.org 0x7260
    CMP16 RP0,RP1 ; ahn8_wdiv.c:264      CMP16 RP0,RP1
.org 0x7262
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:265      LDI16 RP0,1
.org 0x7266
    BNE +4 ; ahn8_wdiv.c:266      BNE +4
.org 0x7268
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:267      LDI16 RP0,0
.org 0x726C
    STXI16 [RP3+26],RP0 ; ahn8_wdiv.c:268      STXI16 [RP3+26],RP0
.org 0x726F
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:269      LDXI16 RP0,[RP3+2]
.org 0x7272
    PUSH16 RP0 ; ahn8_wdiv.c:270      PUSH16 RP0
.org 0x7274
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:271      LDXI16 RP0,[RP3+4]
.org 0x7277
    DEC16 RP0 ; ahn8_wdiv.c:272      DEC16 RP0
.org 0x7279
    MOV16 RP1,RP0 ; ahn8_wdiv.c:273      MOV16 RP1,RP0
.org 0x727B
    POP16 RP0 ; ahn8_wdiv.c:274      POP16 RP0
.org 0x727D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:275      ADD16 RP0,RP1
.org 0x727F
    LDX R0,[RP0] ; ahn8_wdiv.c:276      LDX R0,[RP0]
.org 0x7281
    LDI R1,0x00 ; ahn8_wdiv.c:277      LDI R1,0
.org 0x7284
    ANDI R0,0x80 ; ahn8_wdiv.c:278      ANDI R0,128
.org 0x7287
    LDI R1,0x00 ; ahn8_wdiv.c:279      LDI R1,0
.org 0x728A
    LDI16 RP1,0x0000 ; ahn8_wdiv.c:280      LDI16 RP1,0x0000
.org 0x728E
    CMP16 RP0,RP1 ; ahn8_wdiv.c:281      CMP16 RP0,RP1
.org 0x7290
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:282      LDI16 RP0,1
.org 0x7294
    BNE +4 ; ahn8_wdiv.c:283      BNE +4
.org 0x7296
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:284      LDI16 RP0,0
.org 0x729A
    STXI16 [RP3+28],RP0 ; ahn8_wdiv.c:285      STXI16 [RP3+28],RP0
.org 0x729D
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:287      LDXI16 RP0,[RP3+26]
.org 0x72A0
    OR R0,R1 ; ahn8_wdiv.c:288      OR R0,R1
.org 0x72A2
    BEQ +15 ; ahn8_wdiv.c:289      BEQ L_44
.org 0x72A4
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:291      LDXI16 RP0,[RP3+0]
.org 0x72A7
    PUSH16 RP0 ; ahn8_wdiv.c:292      PUSH16 RP0
.org 0x72A9
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:293      LDXI16 RP0,[RP3+4]
.org 0x72AC
    PUSH16 RP0 ; ahn8_wdiv.c:294      PUSH16 RP0
.org 0x72AE
    CALL 0x7055 ; ahn8_wdiv.c:295      CALL fn_negate_0
.org 0x72B1
    ADJSP +4 ; ahn8_wdiv.c:296      ADJSP +4
.org 0x72B3
    LDXI16 RP0,[RP3+28] ; ahn8_wdiv.c:298      LDXI16 RP0,[RP3+28]
.org 0x72B6
    OR R0,R1 ; ahn8_wdiv.c:299      OR R0,R1
.org 0x72B8
    BEQ +15 ; ahn8_wdiv.c:300      BEQ L_46
.org 0x72BA
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:302      LDXI16 RP0,[RP3+2]
.org 0x72BD
    PUSH16 RP0 ; ahn8_wdiv.c:303      PUSH16 RP0
.org 0x72BF
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:304      LDXI16 RP0,[RP3+4]
.org 0x72C2
    PUSH16 RP0 ; ahn8_wdiv.c:305      PUSH16 RP0
.org 0x72C4
    CALL 0x7055 ; ahn8_wdiv.c:306      CALL fn_negate_0
.org 0x72C7
    ADJSP +4 ; ahn8_wdiv.c:307      ADJSP +4
.org 0x72C9
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:312      LDI16 RP0,0x0000
.org 0x72CD
    STXI16 [RP3+18],RP0 ; ahn8_wdiv.c:313      STXI16 [RP3+18],RP0
.org 0x72D0
    LDXI16 RP0,[RP3+18] ; ahn8_wdiv.c:315      LDXI16 RP0,[RP3+18]
.org 0x72D3
    PUSH16 RP0 ; ahn8_wdiv.c:316      PUSH16 RP0
.org 0x72D5
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:317      LDXI16 RP0,[RP3+4]
.org 0x72D8
    SHL R0 ; ahn8_wdiv.c:318      SHL R0
.org 0x72DA
    RCL R1 ; ahn8_wdiv.c:319      RCL R1
.org 0x72DC
    SHL R0 ; ahn8_wdiv.c:320      SHL R0
.org 0x72DE
    RCL R1 ; ahn8_wdiv.c:321      RCL R1
.org 0x72E0
    SHL R0 ; ahn8_wdiv.c:322      SHL R0
.org 0x72E2
    RCL R1 ; ahn8_wdiv.c:323      RCL R1
.org 0x72E4
    MOV16 RP1,RP0 ; ahn8_wdiv.c:324      MOV16 RP1,RP0
.org 0x72E6
    POP16 RP0 ; ahn8_wdiv.c:325      POP16 RP0
.org 0x72E8
    CMP16 RP0,RP1 ; ahn8_wdiv.c:326      CMP16 RP0,RP1
.org 0x72EA
    BLO +3 ; ahn8_wdiv.c:327      BLO +3
.org 0x72EC
    JMP 0x7486 ; ahn8_wdiv.c:328      JMP L_51
.org 0x72EF
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:330      LDI16 RP0,0x0000
.org 0x72F3
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:331      STXI16 [RP3+22],RP0
.org 0x72F6
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:333      LDI16 RP0,0x0000
.org 0x72FA
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:334      STXI16 [RP3+16],RP0
.org 0x72FD
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:336      LDXI16 RP0,[RP3+16]
.org 0x7300
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:337      LDXI16 RP1,[RP3+4]
.org 0x7303
    CMP16 RP0,RP1 ; ahn8_wdiv.c:338      CMP16 RP0,RP1
.org 0x7305
    BHS +73 ; ahn8_wdiv.c:339      BHS L_56
.org 0x7307
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:341      LDXI16 RP0,[RP3+0]
.org 0x730A
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:342      LDXI16 RP1,[RP3+16]
.org 0x730D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:343      ADD16 RP0,RP1
.org 0x730F
    LDX R0,[RP0] ; ahn8_wdiv.c:344      LDX R0,[RP0]
.org 0x7311
    LDI R1,0x00 ; ahn8_wdiv.c:345      LDI R1,0
.org 0x7314
    SHL R0 ; ahn8_wdiv.c:346      SHL R0
.org 0x7316
    RCL R1 ; ahn8_wdiv.c:347      RCL R1
.org 0x7318
    LDXI16 RP1,[RP3+22] ; ahn8_wdiv.c:348      LDXI16 RP1,[RP3+22]
.org 0x731B
    ADD16 RP0,RP1 ; ahn8_wdiv.c:349      ADD16 RP0,RP1
.org 0x731D
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:350      STXI16 [RP3+20],RP0
.org 0x7320
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:351      LDXI16 RP0,[RP3+0]
.org 0x7323
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:352      LDXI16 RP1,[RP3+16]
.org 0x7326
    ADD16 RP0,RP1 ; ahn8_wdiv.c:353      ADD16 RP0,RP1
.org 0x7328
    PUSH16 RP0 ; ahn8_wdiv.c:354      PUSH16 RP0
.org 0x732A
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:355      LDXI16 RP0,[RP3+20]
.org 0x732D
    LDI R1,0x00 ; ahn8_wdiv.c:356      LDI R1,0
.org 0x7330
    LDI R1,0x00 ; ahn8_wdiv.c:357      LDI R1,0
.org 0x7333
    POP16 RP1 ; ahn8_wdiv.c:358      POP16 RP1
.org 0x7335
    STX [RP1],R0 ; ahn8_wdiv.c:359      STX [RP1],R0
.org 0x7337
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:360      LDXI16 RP0,[RP3+20]
.org 0x733A
    MOV R0,R1 ; ahn8_wdiv.c:361      MOV R0,R1
.org 0x733C
    LDI R1,0x00 ; ahn8_wdiv.c:362      LDI R1,0
.org 0x733F
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:363      STXI16 [RP3+22],RP0
.org 0x7342
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:366      LDXI16 RP0,[RP3+16]
.org 0x7345
    MOV16 RP2,RP0 ; ahn8_wdiv.c:367      MOV16 RP2,RP0
.org 0x7347
    INC16 RP0 ; ahn8_wdiv.c:368      INC16 RP0
.org 0x7349
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:369      STXI16 [RP3+16],RP0
.org 0x734C
    MOV16 RP0,RP2 ; ahn8_wdiv.c:370      MOV16 RP0,RP2
.org 0x734E
    JR -83 ; ahn8_wdiv.c:371      JR L_54
.org 0x7350
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:375      LDI16 RP0,0x0000
.org 0x7354
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:376      STXI16 [RP3+16],RP0
.org 0x7357
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:378      LDXI16 RP0,[RP3+16]
.org 0x735A
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:379      LDXI16 RP1,[RP3+4]
.org 0x735D
    CMP16 RP0,RP1 ; ahn8_wdiv.c:380      CMP16 RP0,RP1
.org 0x735F
    BHS +79 ; ahn8_wdiv.c:381      BHS L_61
.org 0x7361
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:383      LDI16 RP0,8
.org 0x7365
    ADD16 RP0,RP3 ; ahn8_wdiv.c:384      ADD16 RP0,RP3
.org 0x7367
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:385      LDXI16 RP1,[RP3+16]
.org 0x736A
    ADD16 RP0,RP1 ; ahn8_wdiv.c:386      ADD16 RP0,RP1
.org 0x736C
    LDX R0,[RP0] ; ahn8_wdiv.c:387      LDX R0,[RP0]
.org 0x736E
    LDI R1,0x00 ; ahn8_wdiv.c:388      LDI R1,0
.org 0x7371
    SHL R0 ; ahn8_wdiv.c:389      SHL R0
.org 0x7373
    RCL R1 ; ahn8_wdiv.c:390      RCL R1
.org 0x7375
    LDXI16 RP1,[RP3+22] ; ahn8_wdiv.c:391      LDXI16 RP1,[RP3+22]
.org 0x7378
    ADD16 RP0,RP1 ; ahn8_wdiv.c:392      ADD16 RP0,RP1
.org 0x737A
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:393      STXI16 [RP3+20],RP0
.org 0x737D
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:394      LDI16 RP0,8
.org 0x7381
    ADD16 RP0,RP3 ; ahn8_wdiv.c:395      ADD16 RP0,RP3
.org 0x7383
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:396      LDXI16 RP1,[RP3+16]
.org 0x7386
    ADD16 RP0,RP1 ; ahn8_wdiv.c:397      ADD16 RP0,RP1
.org 0x7388
    PUSH16 RP0 ; ahn8_wdiv.c:398      PUSH16 RP0
.org 0x738A
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:399      LDXI16 RP0,[RP3+20]
.org 0x738D
    LDI R1,0x00 ; ahn8_wdiv.c:400      LDI R1,0
.org 0x7390
    LDI R1,0x00 ; ahn8_wdiv.c:401      LDI R1,0
.org 0x7393
    POP16 RP1 ; ahn8_wdiv.c:402      POP16 RP1
.org 0x7395
    STX [RP1],R0 ; ahn8_wdiv.c:403      STX [RP1],R0
.org 0x7397
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:404      LDXI16 RP0,[RP3+20]
.org 0x739A
    MOV R0,R1 ; ahn8_wdiv.c:405      MOV R0,R1
.org 0x739C
    LDI R1,0x00 ; ahn8_wdiv.c:406      LDI R1,0
.org 0x739F
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:407      STXI16 [RP3+22],RP0
.org 0x73A2
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:410      LDXI16 RP0,[RP3+16]
.org 0x73A5
    MOV16 RP2,RP0 ; ahn8_wdiv.c:411      MOV16 RP2,RP0
.org 0x73A7
    INC16 RP0 ; ahn8_wdiv.c:412      INC16 RP0
.org 0x73A9
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:413      STXI16 [RP3+16],RP0
.org 0x73AC
    MOV16 RP0,RP2 ; ahn8_wdiv.c:414      MOV16 RP0,RP2
.org 0x73AE
    JR -89 ; ahn8_wdiv.c:415      JR L_59
.org 0x73B0
    LDXI16 RP0,[RP3+22] ; ahn8_wdiv.c:419      LDXI16 RP0,[RP3+22]
.org 0x73B3
    OR R0,R1 ; ahn8_wdiv.c:420      OR R0,R1
.org 0x73B5
    BNE +35 ; ahn8_wdiv.c:421      BNE L_65
.org 0x73B7
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:423      LDI16 RP0,8
.org 0x73BB
    ADD16 RP0,RP3 ; ahn8_wdiv.c:424      ADD16 RP0,RP3
.org 0x73BD
    PUSH16 RP0 ; ahn8_wdiv.c:425      PUSH16 RP0
.org 0x73BF
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:426      LDXI16 RP0,[RP3+2]
.org 0x73C2
    PUSH16 RP0 ; ahn8_wdiv.c:427      PUSH16 RP0
.org 0x73C4
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:428      LDXI16 RP0,[RP3+4]
.org 0x73C7
    PUSH16 RP0 ; ahn8_wdiv.c:429      PUSH16 RP0
.org 0x73C9
    CALL 0x70E6 ; ahn8_wdiv.c:430      CALL fn_ge_1
.org 0x73CC
    ADJSP +6 ; ahn8_wdiv.c:431      ADJSP +6
.org 0x73CE
    OR R0,R1 ; ahn8_wdiv.c:432      OR R0,R1
.org 0x73D0
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:433      LDI16 RP0,0
.org 0x73D4
    BEQ +2 ; ahn8_wdiv.c:434      BEQ +2
.org 0x73D6
    INC16 RP0 ; ahn8_wdiv.c:435      INC16 RP0
.org 0x73D8
    JR +4 ; ahn8_wdiv.c:436      JR L_66
.org 0x73DA
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:438      LDI16 RP0,1
.org 0x73DE
    OR R0,R1 ; ahn8_wdiv.c:440      OR R0,R1
.org 0x73E0
    BNE +3 ; ahn8_wdiv.c:441      BNE +3
.org 0x73E2
    JMP 0x7477 ; ahn8_wdiv.c:442      JMP L_63
.org 0x73E5
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:444      LDI16 RP0,0x0000
.org 0x73E9
    STXI16 [RP3+24],RP0 ; ahn8_wdiv.c:445      STXI16 [RP3+24],RP0
.org 0x73EC
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:447      LDI16 RP0,0x0000
.org 0x73F0
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:448      STXI16 [RP3+16],RP0
.org 0x73F3
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:450      LDXI16 RP0,[RP3+16]
.org 0x73F6
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:451      LDXI16 RP1,[RP3+4]
.org 0x73F9
    CMP16 RP0,RP1 ; ahn8_wdiv.c:452      CMP16 RP0,RP1
.org 0x73FB
    BHS +102 ; ahn8_wdiv.c:453      BHS L_71
.org 0x73FD
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:456      LDI16 RP0,8
.org 0x7401
    ADD16 RP0,RP3 ; ahn8_wdiv.c:457      ADD16 RP0,RP3
.org 0x7403
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:458      LDXI16 RP1,[RP3+16]
.org 0x7406
    ADD16 RP0,RP1 ; ahn8_wdiv.c:459      ADD16 RP0,RP1
.org 0x7408
    LDX R0,[RP0] ; ahn8_wdiv.c:460      LDX R0,[RP0]
.org 0x740A
    LDI R1,0x00 ; ahn8_wdiv.c:461      LDI R1,0
.org 0x740D
    PUSH16 RP0 ; ahn8_wdiv.c:462      PUSH16 RP0
.org 0x740F
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:463      LDXI16 RP0,[RP3+2]
.org 0x7412
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:464      LDXI16 RP1,[RP3+16]
.org 0x7415
    ADD16 RP0,RP1 ; ahn8_wdiv.c:465      ADD16 RP0,RP1
.org 0x7417
    LDX R0,[RP0] ; ahn8_wdiv.c:466      LDX R0,[RP0]
.org 0x7419
    LDI R1,0x00 ; ahn8_wdiv.c:467      LDI R1,0
.org 0x741C
    MOV16 RP1,RP0 ; ahn8_wdiv.c:468      MOV16 RP1,RP0
.org 0x741E
    POP16 RP0 ; ahn8_wdiv.c:469      POP16 RP0
.org 0x7420
    SUB16 RP0,RP1 ; ahn8_wdiv.c:470      SUB16 RP0,RP1
.org 0x7422
    LDXI16 RP1,[RP3+24] ; ahn8_wdiv.c:471      LDXI16 RP1,[RP3+24]
.org 0x7425
    SUB16 RP0,RP1 ; ahn8_wdiv.c:472      SUB16 RP0,RP1
.org 0x7427
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:473      STXI16 [RP3+20],RP0
.org 0x742A
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:475      LDI16 RP0,8
.org 0x742E
    ADD16 RP0,RP3 ; ahn8_wdiv.c:476      ADD16 RP0,RP3
.org 0x7430
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:477      LDXI16 RP1,[RP3+16]
.org 0x7433
    ADD16 RP0,RP1 ; ahn8_wdiv.c:478      ADD16 RP0,RP1
.org 0x7435
    PUSH16 RP0 ; ahn8_wdiv.c:479      PUSH16 RP0
.org 0x7437
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:480      LDXI16 RP0,[RP3+20]
.org 0x743A
    LDI R1,0x00 ; ahn8_wdiv.c:481      LDI R1,0
.org 0x743D
    LDI R1,0x00 ; ahn8_wdiv.c:482      LDI R1,0
.org 0x7440
    POP16 RP1 ; ahn8_wdiv.c:483      POP16 RP1
.org 0x7442
    STX [RP1],R0 ; ahn8_wdiv.c:484      STX [RP1],R0
.org 0x7444
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:485      LDXI16 RP0,[RP3+20]
.org 0x7447
    MOV R0,R1 ; ahn8_wdiv.c:486      MOV R0,R1
.org 0x7449
    LDI R1,0x00 ; ahn8_wdiv.c:487      LDI R1,0
.org 0x744C
    ANDI R0,0x01 ; ahn8_wdiv.c:488      ANDI R0,1
.org 0x744F
    LDI R1,0x00 ; ahn8_wdiv.c:489      LDI R1,0
.org 0x7452
    STXI16 [RP3+24],RP0 ; ahn8_wdiv.c:490      STXI16 [RP3+24],RP0
.org 0x7455
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:494      LDXI16 RP0,[RP3+16]
.org 0x7458
    MOV16 RP2,RP0 ; ahn8_wdiv.c:495      MOV16 RP2,RP0
.org 0x745A
    INC16 RP0 ; ahn8_wdiv.c:496      INC16 RP0
.org 0x745C
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:497      STXI16 [RP3+16],RP0
.org 0x745F
    MOV16 RP0,RP2 ; ahn8_wdiv.c:498      MOV16 RP0,RP2
.org 0x7461
    JR -112 ; ahn8_wdiv.c:499      JR L_69
.org 0x7463
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:503      LDXI16 RP0,[RP3+0]
.org 0x7466
    PUSH16 RP0 ; ahn8_wdiv.c:504      PUSH16 RP0
.org 0x7468
    LDX R0,[RP0] ; ahn8_wdiv.c:505      LDX R0,[RP0]
.org 0x746A
    LDI R1,0x00 ; ahn8_wdiv.c:506      LDI R1,0
.org 0x746D
    ORI R0,0x01 ; ahn8_wdiv.c:507      ORI R0,1
.org 0x7470
    LDI R1,0x00 ; ahn8_wdiv.c:508      LDI R1,0
.org 0x7473
    POP16 RP1 ; ahn8_wdiv.c:509      POP16 RP1
.org 0x7475
    STX [RP1],R0 ; ahn8_wdiv.c:510      STX [RP1],R0
.org 0x7477
    LDXI16 RP0,[RP3+18] ; ahn8_wdiv.c:516      LDXI16 RP0,[RP3+18]
.org 0x747A
    MOV16 RP2,RP0 ; ahn8_wdiv.c:517      MOV16 RP2,RP0
.org 0x747C
    INC16 RP0 ; ahn8_wdiv.c:518      INC16 RP0
.org 0x747E
    STXI16 [RP3+18],RP0 ; ahn8_wdiv.c:519      STXI16 [RP3+18],RP0
.org 0x7481
    MOV16 RP0,RP2 ; ahn8_wdiv.c:520      MOV16 RP0,RP2
.org 0x7483
    JMP 0x72D0 ; ahn8_wdiv.c:521      JMP L_49
.org 0x7486
    LDXI16 RP0,[RP3+6] ; ahn8_wdiv.c:525      LDXI16 RP0,[RP3+6]
.org 0x7489
    ANDI R0,0x02 ; ahn8_wdiv.c:526      ANDI R0,2
.org 0x748C
    LDI R1,0x00 ; ahn8_wdiv.c:527      LDI R1,0
.org 0x748F
    OR R0,R1 ; ahn8_wdiv.c:528      OR R0,R1
.org 0x7491
    BEQ +88 ; ahn8_wdiv.c:529      BEQ L_73
.org 0x7493
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:532      LDI16 RP0,0x0000
.org 0x7497
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:533      STXI16 [RP3+16],RP0
.org 0x749A
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:535      LDXI16 RP0,[RP3+16]
.org 0x749D
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:536      LDXI16 RP1,[RP3+4]
.org 0x74A0
    CMP16 RP0,RP1 ; ahn8_wdiv.c:537      CMP16 RP0,RP1
.org 0x74A2
    BHS +47 ; ahn8_wdiv.c:538      BHS L_79
.org 0x74A4
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:540      LDXI16 RP0,[RP3+0]
.org 0x74A7
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:541      LDXI16 RP1,[RP3+16]
.org 0x74AA
    ADD16 RP0,RP1 ; ahn8_wdiv.c:542      ADD16 RP0,RP1
.org 0x74AC
    PUSH16 RP0 ; ahn8_wdiv.c:543      PUSH16 RP0
.org 0x74AE
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:544      LDI16 RP0,8
.org 0x74B2
    ADD16 RP0,RP3 ; ahn8_wdiv.c:545      ADD16 RP0,RP3
.org 0x74B4
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:546      LDXI16 RP1,[RP3+16]
.org 0x74B7
    ADD16 RP0,RP1 ; ahn8_wdiv.c:547      ADD16 RP0,RP1
.org 0x74B9
    LDX R0,[RP0] ; ahn8_wdiv.c:548      LDX R0,[RP0]
.org 0x74BB
    LDI R1,0x00 ; ahn8_wdiv.c:549      LDI R1,0
.org 0x74BE
    LDI R1,0x00 ; ahn8_wdiv.c:550      LDI R1,0
.org 0x74C1
    POP16 RP1 ; ahn8_wdiv.c:551      POP16 RP1
.org 0x74C3
    STX [RP1],R0 ; ahn8_wdiv.c:552      STX [RP1],R0
.org 0x74C5
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:554      LDXI16 RP0,[RP3+16]
.org 0x74C8
    MOV16 RP2,RP0 ; ahn8_wdiv.c:555      MOV16 RP2,RP0
.org 0x74CA
    INC16 RP0 ; ahn8_wdiv.c:556      INC16 RP0
.org 0x74CC
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:557      STXI16 [RP3+16],RP0
.org 0x74CF
    MOV16 RP0,RP2 ; ahn8_wdiv.c:558      MOV16 RP0,RP2
.org 0x74D1
    JR -57 ; ahn8_wdiv.c:559      JR L_77
.org 0x74D3
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:563      LDXI16 RP0,[RP3+26]
.org 0x74D6
    OR R0,R1 ; ahn8_wdiv.c:564      OR R0,R1
.org 0x74D8
    BEQ +15 ; ahn8_wdiv.c:565      BEQ L_80
.org 0x74DA
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:567      LDXI16 RP0,[RP3+0]
.org 0x74DD
    PUSH16 RP0 ; ahn8_wdiv.c:568      PUSH16 RP0
.org 0x74DF
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:569      LDXI16 RP0,[RP3+4]
.org 0x74E2
    PUSH16 RP0 ; ahn8_wdiv.c:570      PUSH16 RP0
.org 0x74E4
    CALL 0x7055 ; ahn8_wdiv.c:571      CALL fn_negate_0
.org 0x74E7
    ADJSP +4 ; ahn8_wdiv.c:572      ADJSP +4
.org 0x74E9
    JR +25 ; ahn8_wdiv.c:575      JR L_74
.org 0x74EB
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:578      LDXI16 RP0,[RP3+26]
.org 0x74EE
    LDXI16 RP1,[RP3+28] ; ahn8_wdiv.c:579      LDXI16 RP1,[RP3+28]
.org 0x74F1
    CMP16 RP0,RP1 ; ahn8_wdiv.c:580      CMP16 RP0,RP1
.org 0x74F3
    BEQ +15 ; ahn8_wdiv.c:581      BEQ L_82
.org 0x74F5
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:583      LDXI16 RP0,[RP3+0]
.org 0x74F8
    PUSH16 RP0 ; ahn8_wdiv.c:584      PUSH16 RP0
.org 0x74FA
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:585      LDXI16 RP0,[RP3+4]
.org 0x74FD
    PUSH16 RP0 ; ahn8_wdiv.c:586      PUSH16 RP0
.org 0x74FF
    CALL 0x7055 ; ahn8_wdiv.c:587      CALL fn_negate_0
.org 0x7502
    ADJSP +4 ; ahn8_wdiv.c:588      ADJSP +4
.org 0x7504
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:592      LDI16 RP0,0x0000
.org 0x7508
    JR +4 ; ahn8_wdiv.c:593      JR L_22
.org 0x750A
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:595      LDI16 RP0,0
.org 0x750E
    LDI16 RP1,0x0020 ; ahn8_wdiv.c:597      LDI16 RP1,32
.org 0x7512
    ADD16 RP3,RP1 ; ahn8_wdiv.c:598      ADD16 RP3,RP1
.org 0x7514
    RET ; ahn8_wdiv.c:599      RET
.org 0x7515
    HALT ; ahn8_wdiv.c:601      HALT
.org 0x7516
    JR -3 ; ahn8_wdiv.c:602      JR __frame_fault
.org 0x7518
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7520
    RET ; ahn8_bank.c:11      RET
.org 0x7521
    LDI16 RP1,0x000E ; ahn8_bank.c:15      LDI16 RP1,14
.org 0x7525
    SUB16 RP3,RP1 ; ahn8_bank.c:16      SUB16 RP3,RP1
.org 0x7527
    LDI16 RP1,0xA000 ; ahn8_bank.c:17      LDI16 RP1,0xA000
.org 0x752B
    CMP16 RP3,RP1 ; ahn8_bank.c:18      CMP16 RP3,RP1
.org 0x752D
    BHS +3 ; ahn8_bank.c:19      BHS +3
.org 0x752F
    JMP 0x7885 ; ahn8_bank.c:20      JMP __frame_fault
.org 0x7532
    LDS16 RP0,[SP+8] ; ahn8_bank.c:21      LDS16 RP0,[SP+8]
.org 0x7535
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:22      STXI16 [RP3+0],RP0
.org 0x7538
    LDS16 RP0,[SP+6] ; ahn8_bank.c:23      LDS16 RP0,[SP+6]
.org 0x753B
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:24      STXI16 [RP3+2],RP0
.org 0x753E
    LDS16 RP0,[SP+4] ; ahn8_bank.c:25      LDS16 RP0,[SP+4]
.org 0x7541
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:26      STXI16 [RP3+4],RP0
.org 0x7544
    LDS16 RP0,[SP+2] ; ahn8_bank.c:27      LDS16 RP0,[SP+2]
.org 0x7547
    STXI16 [RP3+6],RP0 ; ahn8_bank.c:28      STXI16 [RP3+6],RP0
.org 0x754A
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:33      LDXI16 RP0,[RP3+4]
.org 0x754D
    STXI16 [RP3+12],RP0 ; ahn8_bank.c:34      STXI16 [RP3+12],RP0
.org 0x7550
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:37      LDXI16 RP0,[RP3+0]
.org 0x7553
    PUSH16 RP0 ; ahn8_bank.c:38      PUSH16 RP0
.org 0x7555
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:39      LDXI16 RP0,[RP3+2]
.org 0x7558
    PUSH16 RP0 ; ahn8_bank.c:40      PUSH16 RP0
.org 0x755A
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:41      LDXI16 RP0,[RP3+6]
.org 0x755D
    PUSH16 RP0 ; ahn8_bank.c:42      PUSH16 RP0
.org 0x755F
    CALL 0x779D ; ahn8_bank.c:43      CALL fn_allowed_39
.org 0x7562
    ADJSP +6 ; ahn8_bank.c:44      ADJSP +6
.org 0x7564
    OR R0,R1 ; ahn8_bank.c:45      OR R0,R1
.org 0x7566
    LDI16 RP0,0x0000 ; ahn8_bank.c:46      LDI16 RP0,0
.org 0x756A
    BNE +2 ; ahn8_bank.c:47      BNE +2
.org 0x756C
    INC16 RP0 ; ahn8_bank.c:48      INC16 RP0
.org 0x756E
    OR R0,R1 ; ahn8_bank.c:49      OR R0,R1
.org 0x7570
    BNE +31 ; ahn8_bank.c:50      BNE L_13
.org 0x7572
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:52      LDXI16 RP0,[RP3+12]
.org 0x7575
    LDI16 RP1,0x8010 ; ahn8_bank.c:53      LDI16 RP1,0x8010
.org 0x7579
    CMP16 RP0,RP1 ; ahn8_bank.c:54      CMP16 RP0,RP1
.org 0x757B
    LDI16 RP0,0x0001 ; ahn8_bank.c:55      LDI16 RP0,1
.org 0x757F
    BLO +4 ; ahn8_bank.c:56      BLO +4
.org 0x7581
    LDI16 RP0,0x0000 ; ahn8_bank.c:57      LDI16 RP0,0
.org 0x7585
    OR R0,R1 ; ahn8_bank.c:58      OR R0,R1
.org 0x7587
    LDI16 RP0,0x0000 ; ahn8_bank.c:59      LDI16 RP0,0
.org 0x758B
    BEQ +2 ; ahn8_bank.c:60      BEQ +2
.org 0x758D
    INC16 RP0 ; ahn8_bank.c:61      INC16 RP0
.org 0x758F
    JR +4 ; ahn8_bank.c:62      JR L_14
.org 0x7591
    LDI16 RP0,0x0001 ; ahn8_bank.c:64      LDI16 RP0,1
.org 0x7595
    OR R0,R1 ; ahn8_bank.c:66      OR R0,R1
.org 0x7597
    BNE +31 ; ahn8_bank.c:67      BNE L_11
.org 0x7599
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:69      LDXI16 RP0,[RP3+12]
.org 0x759C
    LDI16 RP1,0xE000 ; ahn8_bank.c:70      LDI16 RP1,0xE000
.org 0x75A0
    CMP16 RP0,RP1 ; ahn8_bank.c:71      CMP16 RP0,RP1
.org 0x75A2
    LDI16 RP0,0x0001 ; ahn8_bank.c:72      LDI16 RP0,1
.org 0x75A6
    BHS +4 ; ahn8_bank.c:73      BHS +4
.org 0x75A8
    LDI16 RP0,0x0000 ; ahn8_bank.c:74      LDI16 RP0,0
.org 0x75AC
    OR R0,R1 ; ahn8_bank.c:75      OR R0,R1
.org 0x75AE
    LDI16 RP0,0x0000 ; ahn8_bank.c:76      LDI16 RP0,0
.org 0x75B2
    BEQ +2 ; ahn8_bank.c:77      BEQ +2
.org 0x75B4
    INC16 RP0 ; ahn8_bank.c:78      INC16 RP0
.org 0x75B6
    JR +4 ; ahn8_bank.c:79      JR L_12
.org 0x75B8
    LDI16 RP0,0x0001 ; ahn8_bank.c:81      LDI16 RP0,1
.org 0x75BC
    OR R0,R1 ; ahn8_bank.c:83      OR R0,R1
.org 0x75BE
    BNE +42 ; ahn8_bank.c:84      BNE L_9
.org 0x75C0
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:86      LDXI16 RP0,[RP3+6]
.org 0x75C3
    PUSH16 RP0 ; ahn8_bank.c:87      PUSH16 RP0
.org 0x75C5
    LDI16 RP0,0xE000 ; ahn8_bank.c:88      LDI16 RP0,0xE000
.org 0x75C9
    LDXI16 RP1,[RP3+12] ; ahn8_bank.c:89      LDXI16 RP1,[RP3+12]
.org 0x75CC
    SUB16 RP0,RP1 ; ahn8_bank.c:90      SUB16 RP0,RP1
.org 0x75CE
    MOV16 RP1,RP0 ; ahn8_bank.c:91      MOV16 RP1,RP0
.org 0x75D0
    POP16 RP0 ; ahn8_bank.c:92      POP16 RP0
.org 0x75D2
    CMP16 RP0,RP1 ; ahn8_bank.c:93      CMP16 RP0,RP1
.org 0x75D4
    LDI16 RP0,0x0001 ; ahn8_bank.c:94      LDI16 RP0,1
.org 0x75D8
    BHI +4 ; ahn8_bank.c:95      BHI +4
.org 0x75DA
    LDI16 RP0,0x0000 ; ahn8_bank.c:96      LDI16 RP0,0
.org 0x75DE
    OR R0,R1 ; ahn8_bank.c:97      OR R0,R1
.org 0x75E0
    LDI16 RP0,0x0000 ; ahn8_bank.c:98      LDI16 RP0,0
.org 0x75E4
    BEQ +2 ; ahn8_bank.c:99      BEQ +2
.org 0x75E6
    INC16 RP0 ; ahn8_bank.c:100      INC16 RP0
.org 0x75E8
    JR +4 ; ahn8_bank.c:101      JR L_10
.org 0x75EA
    LDI16 RP0,0x0001 ; ahn8_bank.c:103      LDI16 RP0,1
.org 0x75EE
    OR R0,R1 ; ahn8_bank.c:105      OR R0,R1
.org 0x75F0
    BEQ +6 ; ahn8_bank.c:106      BEQ L_7
.org 0x75F2
    LDI16 RP0,0x0082 ; ahn8_bank.c:108      LDI16 RP0,0x0082
.org 0x75F6
    JR +96 ; ahn8_bank.c:109      JR L_1
.org 0x75F8
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:112      LDXI16 RP0,[RP3+6]
.org 0x75FB
    OR R0,R1 ; ahn8_bank.c:113      OR R0,R1
.org 0x75FD
    LDI16 RP0,0x0000 ; ahn8_bank.c:114      LDI16 RP0,0
.org 0x7601
    BNE +2 ; ahn8_bank.c:115      BNE +2
.org 0x7603
    INC16 RP0 ; ahn8_bank.c:116      INC16 RP0
.org 0x7605
    OR R0,R1 ; ahn8_bank.c:117      OR R0,R1
.org 0x7607
    BEQ +6 ; ahn8_bank.c:118      BEQ L_15
.org 0x7609
    LDI16 RP0,0x0000 ; ahn8_bank.c:120      LDI16 RP0,0x0000
.org 0x760D
    JR +73 ; ahn8_bank.c:121      JR L_1
.org 0x760F
    CALL 0x0FB2 ; ahn8_bank.c:124      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x7612
    STXI16 [RP3+8],RP0 ; ahn8_bank.c:125      STXI16 [RP3+8],RP0
.org 0x7615
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:126      LDXI16 RP0,[RP3+0]
.org 0x7618
    PUSH16 RP0 ; ahn8_bank.c:127      PUSH16 RP0
.org 0x761A
    CALL 0x0F8E ; ahn8_bank.c:128      CALL c_61686E385F62616E6B5F73656C656374
.org 0x761D
    ADJSP +2 ; ahn8_bank.c:129      ADJSP +2
.org 0x761F
    STXI16 [RP3+10],RP0 ; ahn8_bank.c:130      STXI16 [RP3+10],RP0
.org 0x7622
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:131      LDXI16 RP0,[RP3+10]
.org 0x7625
    OR R0,R1 ; ahn8_bank.c:132      OR R0,R1
.org 0x7627
    BEQ +5 ; ahn8_bank.c:133      BEQ L_17
.org 0x7629
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:135      LDXI16 RP0,[RP3+10]
.org 0x762C
    JR +42 ; ahn8_bank.c:136      JR L_1
.org 0x762E
    LDI16 RP0,0xE000 ; ahn8_bank.c:139      LDI16 RP0,0xE000
.org 0x7632
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:140      LDXI16 RP1,[RP3+2]
.org 0x7635
    ADD16 RP0,RP1 ; ahn8_bank.c:141      ADD16 RP0,RP1
.org 0x7637
    PUSH16 RP0 ; ahn8_bank.c:142      PUSH16 RP0
.org 0x7639
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:143      LDXI16 RP0,[RP3+4]
.org 0x763C
    PUSH16 RP0 ; ahn8_bank.c:144      PUSH16 RP0
.org 0x763E
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:145      LDXI16 RP0,[RP3+6]
.org 0x7641
    PUSH16 RP0 ; ahn8_bank.c:146      PUSH16 RP0
.org 0x7643
    CALL 0x6E75 ; ahn8_bank.c:147      CALL c_61686E385F66735F636F7079
.org 0x7646
    ADJSP +6 ; ahn8_bank.c:148      ADJSP +6
.org 0x7648
    LDXI16 RP0,[RP3+8] ; ahn8_bank.c:150      LDXI16 RP0,[RP3+8]
.org 0x764B
    PUSH16 RP0 ; ahn8_bank.c:151      PUSH16 RP0
.org 0x764D
    CALL 0x0F8E ; ahn8_bank.c:152      CALL c_61686E385F62616E6B5F73656C656374
.org 0x7650
    ADJSP +2 ; ahn8_bank.c:153      ADJSP +2
.org 0x7652
    JR +4 ; ahn8_bank.c:154      JR L_1
.org 0x7654
    LDI16 RP0,0x0000 ; ahn8_bank.c:156      LDI16 RP0,0
.org 0x7658
    LDI16 RP1,0x000E ; ahn8_bank.c:158      LDI16 RP1,14
.org 0x765C
    ADD16 RP3,RP1 ; ahn8_bank.c:159      ADD16 RP3,RP1
.org 0x765E
    RET ; ahn8_bank.c:160      RET
.org 0x765F
    LDI16 RP1,0x000E ; ahn8_bank.c:164      LDI16 RP1,14
.org 0x7663
    SUB16 RP3,RP1 ; ahn8_bank.c:165      SUB16 RP3,RP1
.org 0x7665
    LDI16 RP1,0xA000 ; ahn8_bank.c:166      LDI16 RP1,0xA000
.org 0x7669
    CMP16 RP3,RP1 ; ahn8_bank.c:167      CMP16 RP3,RP1
.org 0x766B
    BHS +3 ; ahn8_bank.c:168      BHS +3
.org 0x766D
    JMP 0x7885 ; ahn8_bank.c:169      JMP __frame_fault
.org 0x7670
    LDS16 RP0,[SP+8] ; ahn8_bank.c:170      LDS16 RP0,[SP+8]
.org 0x7673
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:171      STXI16 [RP3+0],RP0
.org 0x7676
    LDS16 RP0,[SP+6] ; ahn8_bank.c:172      LDS16 RP0,[SP+6]
.org 0x7679
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:173      STXI16 [RP3+2],RP0
.org 0x767C
    LDS16 RP0,[SP+4] ; ahn8_bank.c:174      LDS16 RP0,[SP+4]
.org 0x767F
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:175      STXI16 [RP3+4],RP0
.org 0x7682
    LDS16 RP0,[SP+2] ; ahn8_bank.c:176      LDS16 RP0,[SP+2]
.org 0x7685
    STXI16 [RP3+6],RP0 ; ahn8_bank.c:177      STXI16 [RP3+6],RP0
.org 0x7688
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:182      LDXI16 RP0,[RP3+4]
.org 0x768B
    STXI16 [RP3+12],RP0 ; ahn8_bank.c:183      STXI16 [RP3+12],RP0
.org 0x768E
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:186      LDXI16 RP0,[RP3+0]
.org 0x7691
    PUSH16 RP0 ; ahn8_bank.c:187      PUSH16 RP0
.org 0x7693
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:188      LDXI16 RP0,[RP3+2]
.org 0x7696
    PUSH16 RP0 ; ahn8_bank.c:189      PUSH16 RP0
.org 0x7698
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:190      LDXI16 RP0,[RP3+6]
.org 0x769B
    PUSH16 RP0 ; ahn8_bank.c:191      PUSH16 RP0
.org 0x769D
    CALL 0x779D ; ahn8_bank.c:192      CALL fn_allowed_39
.org 0x76A0
    ADJSP +6 ; ahn8_bank.c:193      ADJSP +6
.org 0x76A2
    OR R0,R1 ; ahn8_bank.c:194      OR R0,R1
.org 0x76A4
    LDI16 RP0,0x0000 ; ahn8_bank.c:195      LDI16 RP0,0
.org 0x76A8
    BNE +2 ; ahn8_bank.c:196      BNE +2
.org 0x76AA
    INC16 RP0 ; ahn8_bank.c:197      INC16 RP0
.org 0x76AC
    OR R0,R1 ; ahn8_bank.c:198      OR R0,R1
.org 0x76AE
    BNE +31 ; ahn8_bank.c:199      BNE L_31
.org 0x76B0
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:201      LDXI16 RP0,[RP3+12]
.org 0x76B3
    LDI16 RP1,0x1000 ; ahn8_bank.c:202      LDI16 RP1,0x1000
.org 0x76B7
    CMP16 RP0,RP1 ; ahn8_bank.c:203      CMP16 RP0,RP1
.org 0x76B9
    LDI16 RP0,0x0001 ; ahn8_bank.c:204      LDI16 RP0,1
.org 0x76BD
    BLO +4 ; ahn8_bank.c:205      BLO +4
.org 0x76BF
    LDI16 RP0,0x0000 ; ahn8_bank.c:206      LDI16 RP0,0
.org 0x76C3
    OR R0,R1 ; ahn8_bank.c:207      OR R0,R1
.org 0x76C5
    LDI16 RP0,0x0000 ; ahn8_bank.c:208      LDI16 RP0,0
.org 0x76C9
    BEQ +2 ; ahn8_bank.c:209      BEQ +2
.org 0x76CB
    INC16 RP0 ; ahn8_bank.c:210      INC16 RP0
.org 0x76CD
    JR +4 ; ahn8_bank.c:211      JR L_32
.org 0x76CF
    LDI16 RP0,0x0001 ; ahn8_bank.c:213      LDI16 RP0,1
.org 0x76D3
    OR R0,R1 ; ahn8_bank.c:215      OR R0,R1
.org 0x76D5
    BNE +31 ; ahn8_bank.c:216      BNE L_29
.org 0x76D7
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:218      LDXI16 RP0,[RP3+12]
.org 0x76DA
    LDI16 RP1,0xE000 ; ahn8_bank.c:219      LDI16 RP1,0xE000
.org 0x76DE
    CMP16 RP0,RP1 ; ahn8_bank.c:220      CMP16 RP0,RP1
.org 0x76E0
    LDI16 RP0,0x0001 ; ahn8_bank.c:221      LDI16 RP0,1
.org 0x76E4
    BHS +4 ; ahn8_bank.c:222      BHS +4
.org 0x76E6
    LDI16 RP0,0x0000 ; ahn8_bank.c:223      LDI16 RP0,0
.org 0x76EA
    OR R0,R1 ; ahn8_bank.c:224      OR R0,R1
.org 0x76EC
    LDI16 RP0,0x0000 ; ahn8_bank.c:225      LDI16 RP0,0
.org 0x76F0
    BEQ +2 ; ahn8_bank.c:226      BEQ +2
.org 0x76F2
    INC16 RP0 ; ahn8_bank.c:227      INC16 RP0
.org 0x76F4
    JR +4 ; ahn8_bank.c:228      JR L_30
.org 0x76F6
    LDI16 RP0,0x0001 ; ahn8_bank.c:230      LDI16 RP0,1
.org 0x76FA
    OR R0,R1 ; ahn8_bank.c:232      OR R0,R1
.org 0x76FC
    BNE +42 ; ahn8_bank.c:233      BNE L_27
.org 0x76FE
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:235      LDXI16 RP0,[RP3+6]
.org 0x7701
    PUSH16 RP0 ; ahn8_bank.c:236      PUSH16 RP0
.org 0x7703
    LDI16 RP0,0xE000 ; ahn8_bank.c:237      LDI16 RP0,0xE000
.org 0x7707
    LDXI16 RP1,[RP3+12] ; ahn8_bank.c:238      LDXI16 RP1,[RP3+12]
.org 0x770A
    SUB16 RP0,RP1 ; ahn8_bank.c:239      SUB16 RP0,RP1
.org 0x770C
    MOV16 RP1,RP0 ; ahn8_bank.c:240      MOV16 RP1,RP0
.org 0x770E
    POP16 RP0 ; ahn8_bank.c:241      POP16 RP0
.org 0x7710
    CMP16 RP0,RP1 ; ahn8_bank.c:242      CMP16 RP0,RP1
.org 0x7712
    LDI16 RP0,0x0001 ; ahn8_bank.c:243      LDI16 RP0,1
.org 0x7716
    BHI +4 ; ahn8_bank.c:244      BHI +4
.org 0x7718
    LDI16 RP0,0x0000 ; ahn8_bank.c:245      LDI16 RP0,0
.org 0x771C
    OR R0,R1 ; ahn8_bank.c:246      OR R0,R1
.org 0x771E
    LDI16 RP0,0x0000 ; ahn8_bank.c:247      LDI16 RP0,0
.org 0x7722
    BEQ +2 ; ahn8_bank.c:248      BEQ +2
.org 0x7724
    INC16 RP0 ; ahn8_bank.c:249      INC16 RP0
.org 0x7726
    JR +4 ; ahn8_bank.c:250      JR L_28
.org 0x7728
    LDI16 RP0,0x0001 ; ahn8_bank.c:252      LDI16 RP0,1
.org 0x772C
    OR R0,R1 ; ahn8_bank.c:254      OR R0,R1
.org 0x772E
    BEQ +6 ; ahn8_bank.c:255      BEQ L_25
.org 0x7730
    LDI16 RP0,0x0082 ; ahn8_bank.c:257      LDI16 RP0,0x0082
.org 0x7734
    JR +96 ; ahn8_bank.c:258      JR L_19
.org 0x7736
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:261      LDXI16 RP0,[RP3+6]
.org 0x7739
    OR R0,R1 ; ahn8_bank.c:262      OR R0,R1
.org 0x773B
    LDI16 RP0,0x0000 ; ahn8_bank.c:263      LDI16 RP0,0
.org 0x773F
    BNE +2 ; ahn8_bank.c:264      BNE +2
.org 0x7741
    INC16 RP0 ; ahn8_bank.c:265      INC16 RP0
.org 0x7743
    OR R0,R1 ; ahn8_bank.c:266      OR R0,R1
.org 0x7745
    BEQ +6 ; ahn8_bank.c:267      BEQ L_33
.org 0x7747
    LDI16 RP0,0x0000 ; ahn8_bank.c:269      LDI16 RP0,0x0000
.org 0x774B
    JR +73 ; ahn8_bank.c:270      JR L_19
.org 0x774D
    CALL 0x0FB2 ; ahn8_bank.c:273      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x7750
    STXI16 [RP3+8],RP0 ; ahn8_bank.c:274      STXI16 [RP3+8],RP0
.org 0x7753
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:275      LDXI16 RP0,[RP3+0]
.org 0x7756
    PUSH16 RP0 ; ahn8_bank.c:276      PUSH16 RP0
.org 0x7758
    CALL 0x0F8E ; ahn8_bank.c:277      CALL c_61686E385F62616E6B5F73656C656374
.org 0x775B
    ADJSP +2 ; ahn8_bank.c:278      ADJSP +2
.org 0x775D
    STXI16 [RP3+10],RP0 ; ahn8_bank.c:279      STXI16 [RP3+10],RP0
.org 0x7760
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:280      LDXI16 RP0,[RP3+10]
.org 0x7763
    OR R0,R1 ; ahn8_bank.c:281      OR R0,R1
.org 0x7765
    BEQ +5 ; ahn8_bank.c:282      BEQ L_35
.org 0x7767
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:284      LDXI16 RP0,[RP3+10]
.org 0x776A
    JR +42 ; ahn8_bank.c:285      JR L_19
.org 0x776C
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:288      LDXI16 RP0,[RP3+4]
.org 0x776F
    PUSH16 RP0 ; ahn8_bank.c:289      PUSH16 RP0
.org 0x7771
    LDI16 RP0,0xE000 ; ahn8_bank.c:290      LDI16 RP0,0xE000
.org 0x7775
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:291      LDXI16 RP1,[RP3+2]
.org 0x7778
    ADD16 RP0,RP1 ; ahn8_bank.c:292      ADD16 RP0,RP1
.org 0x777A
    PUSH16 RP0 ; ahn8_bank.c:293      PUSH16 RP0
.org 0x777C
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:294      LDXI16 RP0,[RP3+6]
.org 0x777F
    PUSH16 RP0 ; ahn8_bank.c:295      PUSH16 RP0
.org 0x7781
    CALL 0x6E75 ; ahn8_bank.c:296      CALL c_61686E385F66735F636F7079
.org 0x7784
    ADJSP +6 ; ahn8_bank.c:297      ADJSP +6
.org 0x7786
    LDXI16 RP0,[RP3+8] ; ahn8_bank.c:299      LDXI16 RP0,[RP3+8]
.org 0x7789
    PUSH16 RP0 ; ahn8_bank.c:300      PUSH16 RP0
.org 0x778B
    CALL 0x0F8E ; ahn8_bank.c:301      CALL c_61686E385F62616E6B5F73656C656374
.org 0x778E
    ADJSP +2 ; ahn8_bank.c:302      ADJSP +2
.org 0x7790
    JR +4 ; ahn8_bank.c:303      JR L_19
.org 0x7792
    LDI16 RP0,0x0000 ; ahn8_bank.c:305      LDI16 RP0,0
.org 0x7796
    LDI16 RP1,0x000E ; ahn8_bank.c:307      LDI16 RP1,14
.org 0x779A
    ADD16 RP3,RP1 ; ahn8_bank.c:308      ADD16 RP3,RP1
.org 0x779C
    RET ; ahn8_bank.c:309      RET
.org 0x779D
    LDI16 RP1,0x0008 ; ahn8_bank.c:313      LDI16 RP1,8
.org 0x77A1
    SUB16 RP3,RP1 ; ahn8_bank.c:314      SUB16 RP3,RP1
.org 0x77A3
    LDI16 RP1,0xA000 ; ahn8_bank.c:315      LDI16 RP1,0xA000
.org 0x77A7
    CMP16 RP3,RP1 ; ahn8_bank.c:316      CMP16 RP3,RP1
.org 0x77A9
    BHS +3 ; ahn8_bank.c:317      BHS +3
.org 0x77AB
    JMP 0x7885 ; ahn8_bank.c:318      JMP __frame_fault
.org 0x77AE
    LDS16 RP0,[SP+6] ; ahn8_bank.c:319      LDS16 RP0,[SP+6]
.org 0x77B1
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:320      STXI16 [RP3+0],RP0
.org 0x77B4
    LDS16 RP0,[SP+4] ; ahn8_bank.c:321      LDS16 RP0,[SP+4]
.org 0x77B7
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:322      STXI16 [RP3+2],RP0
.org 0x77BA
    LDS16 RP0,[SP+2] ; ahn8_bank.c:323      LDS16 RP0,[SP+2]
.org 0x77BD
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:324      STXI16 [RP3+4],RP0
.org 0x77C0
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:327      LDXI16 RP0,[RP3+0]
.org 0x77C3
    LDI16 RP1,0x0010 ; ahn8_bank.c:328      LDI16 RP1,0x0010
.org 0x77C7
    CMP16 RP0,RP1 ; ahn8_bank.c:329      CMP16 RP0,RP1
.org 0x77C9
    BLO +58 ; ahn8_bank.c:330      BLO L_44
.org 0x77CB
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:332      LDXI16 RP0,[RP3+0]
.org 0x77CE
    LDI16 RP1,0x0070 ; ahn8_bank.c:333      LDI16 RP1,0x0070
.org 0x77D2
    CMP16 RP0,RP1 ; ahn8_bank.c:334      CMP16 RP0,RP1
.org 0x77D4
    BLO +31 ; ahn8_bank.c:335      BLO L_46
.org 0x77D6
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:337      LDXI16 RP0,[RP3+0]
.org 0x77D9
    LDI16 RP1,0x0078 ; ahn8_bank.c:338      LDI16 RP1,0x0078
.org 0x77DD
    CMP16 RP0,RP1 ; ahn8_bank.c:339      CMP16 RP0,RP1
.org 0x77DF
    LDI16 RP0,0x0001 ; ahn8_bank.c:340      LDI16 RP0,1
.org 0x77E3
    BLO +4 ; ahn8_bank.c:341      BLO +4
.org 0x77E5
    LDI16 RP0,0x0000 ; ahn8_bank.c:342      LDI16 RP0,0
.org 0x77E9
    OR R0,R1 ; ahn8_bank.c:343      OR R0,R1
.org 0x77EB
    LDI16 RP0,0x0000 ; ahn8_bank.c:344      LDI16 RP0,0
.org 0x77EF
    BEQ +2 ; ahn8_bank.c:345      BEQ +2
.org 0x77F1
    INC16 RP0 ; ahn8_bank.c:346      INC16 RP0
.org 0x77F3
    JR +4 ; ahn8_bank.c:347      JR L_47
.org 0x77F5
    LDI16 RP0,0x0000 ; ahn8_bank.c:349      LDI16 RP0,0
.org 0x77F9
    OR R0,R1 ; ahn8_bank.c:351      OR R0,R1
.org 0x77FB
    LDI16 RP0,0x0000 ; ahn8_bank.c:352      LDI16 RP0,0
.org 0x77FF
    BEQ +2 ; ahn8_bank.c:353      BEQ +2
.org 0x7801
    INC16 RP0 ; ahn8_bank.c:354      INC16 RP0
.org 0x7803
    JR +4 ; ahn8_bank.c:355      JR L_45
.org 0x7805
    LDI16 RP0,0x0001 ; ahn8_bank.c:357      LDI16 RP0,1
.org 0x7809
    OR R0,R1 ; ahn8_bank.c:359      OR R0,R1
.org 0x780B
    BNE +36 ; ahn8_bank.c:360      BNE L_42
.org 0x780D
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:362      LDXI16 RP0,[RP3+0]
.org 0x7810
    PUSH16 RP0 ; ahn8_bank.c:363      PUSH16 RP0
.org 0x7812
    CALL 0x0F8B ; ahn8_bank.c:364      CALL c_61686E385F62616E6B5F636F756E74
.org 0x7815
    MOV16 RP1,RP0 ; ahn8_bank.c:365      MOV16 RP1,RP0
.org 0x7817
    POP16 RP0 ; ahn8_bank.c:366      POP16 RP0
.org 0x7819
    CMP16 RP0,RP1 ; ahn8_bank.c:367      CMP16 RP0,RP1
.org 0x781B
    LDI16 RP0,0x0001 ; ahn8_bank.c:368      LDI16 RP0,1
.org 0x781F
    BHS +4 ; ahn8_bank.c:369      BHS +4
.org 0x7821
    LDI16 RP0,0x0000 ; ahn8_bank.c:370      LDI16 RP0,0
.org 0x7825
    OR R0,R1 ; ahn8_bank.c:371      OR R0,R1
.org 0x7827
    LDI16 RP0,0x0000 ; ahn8_bank.c:372      LDI16 RP0,0
.org 0x782B
    BEQ +2 ; ahn8_bank.c:373      BEQ +2
.org 0x782D
    INC16 RP0 ; ahn8_bank.c:374      INC16 RP0
.org 0x782F
    JR +4 ; ahn8_bank.c:375      JR L_43
.org 0x7831
    LDI16 RP0,0x0001 ; ahn8_bank.c:377      LDI16 RP0,1
.org 0x7835
    OR R0,R1 ; ahn8_bank.c:379      OR R0,R1
.org 0x7837
    BEQ +6 ; ahn8_bank.c:380      BEQ L_40
.org 0x7839
    LDI16 RP0,0x0000 ; ahn8_bank.c:382      LDI16 RP0,0x0000
.org 0x783D
    JR +63 ; ahn8_bank.c:383      JR L_37
.org 0x783F
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:386      LDXI16 RP0,[RP3+2]
.org 0x7842
    LDI16 RP1,0x1000 ; ahn8_bank.c:387      LDI16 RP1,0x1000
.org 0x7846
    CMP16 RP0,RP1 ; ahn8_bank.c:388      CMP16 RP0,RP1
.org 0x7848
    BHI +42 ; ahn8_bank.c:389      BHI L_48
.org 0x784A
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:391      LDXI16 RP0,[RP3+4]
.org 0x784D
    PUSH16 RP0 ; ahn8_bank.c:392      PUSH16 RP0
.org 0x784F
    LDI16 RP0,0x1000 ; ahn8_bank.c:393      LDI16 RP0,0x1000
.org 0x7853
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:394      LDXI16 RP1,[RP3+2]
.org 0x7856
    SUB16 RP0,RP1 ; ahn8_bank.c:395      SUB16 RP0,RP1
.org 0x7858
    MOV16 RP1,RP0 ; ahn8_bank.c:396      MOV16 RP1,RP0
.org 0x785A
    POP16 RP0 ; ahn8_bank.c:397      POP16 RP0
.org 0x785C
    CMP16 RP0,RP1 ; ahn8_bank.c:398      CMP16 RP0,RP1
.org 0x785E
    LDI16 RP0,0x0001 ; ahn8_bank.c:399      LDI16 RP0,1
.org 0x7862
    BLS +4 ; ahn8_bank.c:400      BLS +4
.org 0x7864
    LDI16 RP0,0x0000 ; ahn8_bank.c:401      LDI16 RP0,0
.org 0x7868
    OR R0,R1 ; ahn8_bank.c:402      OR R0,R1
.org 0x786A
    LDI16 RP0,0x0000 ; ahn8_bank.c:403      LDI16 RP0,0
.org 0x786E
    BEQ +2 ; ahn8_bank.c:404      BEQ +2
.org 0x7870
    INC16 RP0 ; ahn8_bank.c:405      INC16 RP0
.org 0x7872
    JR +4 ; ahn8_bank.c:406      JR L_49
.org 0x7874
    LDI16 RP0,0x0000 ; ahn8_bank.c:408      LDI16 RP0,0
.org 0x7878
    JR +4 ; ahn8_bank.c:410      JR L_37
.org 0x787A
    LDI16 RP0,0x0000 ; ahn8_bank.c:412      LDI16 RP0,0
.org 0x787E
    LDI16 RP1,0x0008 ; ahn8_bank.c:414      LDI16 RP1,8
.org 0x7882
    ADD16 RP3,RP1 ; ahn8_bank.c:415      ADD16 RP3,RP1
.org 0x7884
    RET ; ahn8_bank.c:416      RET
.org 0x7885
    HALT ; ahn8_bank.c:418      HALT
.org 0x7886
    JR -3 ; ahn8_bank.c:419      JR __frame_fault
