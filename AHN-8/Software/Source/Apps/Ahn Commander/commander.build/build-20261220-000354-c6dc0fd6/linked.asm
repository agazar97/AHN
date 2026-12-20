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
    LDI16 RP2,0x0B18 ; LDI16 RP2,2840
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1075 ; CALL 4213
.org 0x1060
    CALL 0x1BA6 ; CALL 7078
.org 0x1063
    CALL 0x439B ; CALL 17307
.org 0x1066
    CALL 0x65D8 ; CALL 26072
.org 0x1069
    CALL 0x6754 ; CALL 26452
.org 0x106C
    CALL 0x6C20 ; CALL 27680
.org 0x106F
    CALL 0x5A1D ; CALL 23069
.org 0x1072
    JMP 0x0208 ; JMP 0x0208
.org 0x1075
    LDI16 RP1,0x0006 ; dialog.c:11      LDI16 RP1,6
.org 0x1079
    SUB16 RP3,RP1 ; dialog.c:12      SUB16 RP3,RP1
.org 0x107B
    LDI16 RP1,0xA000 ; dialog.c:13      LDI16 RP1,0xA000
.org 0x107F
    CMP16 RP3,RP1 ; dialog.c:14      CMP16 RP3,RP1
.org 0x1081
    BHS +3 ; dialog.c:15      BHS +3
.org 0x1083
    JMP 0x1A7A ; dialog.c:16      JMP __frame_fault
.org 0x1086
    LDI16 RP1,0x0006 ; dialog.c:17      LDI16 RP1,6
.org 0x108A
    ADD16 RP3,RP1 ; dialog.c:18      ADD16 RP3,RP1
.org 0x108C
    RET ; dialog.c:19      RET
.org 0x108D
    LDI16 RP1,0x0008 ; dialog.c:23      LDI16 RP1,8
.org 0x1091
    SUB16 RP3,RP1 ; dialog.c:24      SUB16 RP3,RP1
.org 0x1093
    LDI16 RP1,0xA000 ; dialog.c:25      LDI16 RP1,0xA000
.org 0x1097
    CMP16 RP3,RP1 ; dialog.c:26      CMP16 RP3,RP1
.org 0x1099
    BHS +3 ; dialog.c:27      BHS +3
.org 0x109B
    JMP 0x1A7A ; dialog.c:28      JMP __frame_fault
.org 0x109E
    LDS16 RP0,[SP+2] ; dialog.c:29      LDS16 RP0,[SP+2]
.org 0x10A1
    STXI16 [RP3+0],RP0 ; dialog.c:30      STXI16 [RP3+0],RP0
.org 0x10A4
    LDXI16 RP0,[RP3+0] ; dialog.c:33      LDXI16 RP0,[RP3+0]
.org 0x10A7
    LDI16 RP1,0x001C ; dialog.c:34      LDI16 RP1,0x001C
.org 0x10AB
    CMP16 RP0,RP1 ; dialog.c:35      CMP16 RP0,RP1
.org 0x10AD
    BNE +10 ; dialog.c:36      BNE L_4
.org 0x10AF
    LDI16 RP0,0x0041 ; dialog.c:38      LDI16 RP0,0x0041
.org 0x10B3
    LDI R1,0x00 ; dialog.c:39      LDI R1,0
.org 0x10B6
    JMP 0x13B5 ; dialog.c:40      JMP L_1
.org 0x10B9
    LDXI16 RP0,[RP3+0] ; dialog.c:42      LDXI16 RP0,[RP3+0]
.org 0x10BC
    LDI16 RP1,0x0032 ; dialog.c:43      LDI16 RP1,0x0032
.org 0x10C0
    CMP16 RP0,RP1 ; dialog.c:44      CMP16 RP0,RP1
.org 0x10C2
    BNE +10 ; dialog.c:45      BNE L_6
.org 0x10C4
    LDI16 RP0,0x0042 ; dialog.c:47      LDI16 RP0,0x0042
.org 0x10C8
    LDI R1,0x00 ; dialog.c:48      LDI R1,0
.org 0x10CB
    JMP 0x13B5 ; dialog.c:49      JMP L_1
.org 0x10CE
    LDXI16 RP0,[RP3+0] ; dialog.c:51      LDXI16 RP0,[RP3+0]
.org 0x10D1
    LDI16 RP1,0x0021 ; dialog.c:52      LDI16 RP1,0x0021
.org 0x10D5
    CMP16 RP0,RP1 ; dialog.c:53      CMP16 RP0,RP1
.org 0x10D7
    BNE +10 ; dialog.c:54      BNE L_8
.org 0x10D9
    LDI16 RP0,0x0043 ; dialog.c:56      LDI16 RP0,0x0043
.org 0x10DD
    LDI R1,0x00 ; dialog.c:57      LDI R1,0
.org 0x10E0
    JMP 0x13B5 ; dialog.c:58      JMP L_1
.org 0x10E3
    LDXI16 RP0,[RP3+0] ; dialog.c:60      LDXI16 RP0,[RP3+0]
.org 0x10E6
    LDI16 RP1,0x0023 ; dialog.c:61      LDI16 RP1,0x0023
.org 0x10EA
    CMP16 RP0,RP1 ; dialog.c:62      CMP16 RP0,RP1
.org 0x10EC
    BNE +10 ; dialog.c:63      BNE L_10
.org 0x10EE
    LDI16 RP0,0x0044 ; dialog.c:65      LDI16 RP0,0x0044
.org 0x10F2
    LDI R1,0x00 ; dialog.c:66      LDI R1,0
.org 0x10F5
    JMP 0x13B5 ; dialog.c:67      JMP L_1
.org 0x10F8
    LDXI16 RP0,[RP3+0] ; dialog.c:69      LDXI16 RP0,[RP3+0]
.org 0x10FB
    LDI16 RP1,0x0024 ; dialog.c:70      LDI16 RP1,0x0024
.org 0x10FF
    CMP16 RP0,RP1 ; dialog.c:71      CMP16 RP0,RP1
.org 0x1101
    BNE +10 ; dialog.c:72      BNE L_12
.org 0x1103
    LDI16 RP0,0x0045 ; dialog.c:74      LDI16 RP0,0x0045
.org 0x1107
    LDI R1,0x00 ; dialog.c:75      LDI R1,0
.org 0x110A
    JMP 0x13B5 ; dialog.c:76      JMP L_1
.org 0x110D
    LDXI16 RP0,[RP3+0] ; dialog.c:78      LDXI16 RP0,[RP3+0]
.org 0x1110
    LDI16 RP1,0x002B ; dialog.c:79      LDI16 RP1,0x002B
.org 0x1114
    CMP16 RP0,RP1 ; dialog.c:80      CMP16 RP0,RP1
.org 0x1116
    BNE +10 ; dialog.c:81      BNE L_14
.org 0x1118
    LDI16 RP0,0x0046 ; dialog.c:83      LDI16 RP0,0x0046
.org 0x111C
    LDI R1,0x00 ; dialog.c:84      LDI R1,0
.org 0x111F
    JMP 0x13B5 ; dialog.c:85      JMP L_1
.org 0x1122
    LDXI16 RP0,[RP3+0] ; dialog.c:87      LDXI16 RP0,[RP3+0]
.org 0x1125
    LDI16 RP1,0x0034 ; dialog.c:88      LDI16 RP1,0x0034
.org 0x1129
    CMP16 RP0,RP1 ; dialog.c:89      CMP16 RP0,RP1
.org 0x112B
    BNE +10 ; dialog.c:90      BNE L_16
.org 0x112D
    LDI16 RP0,0x0047 ; dialog.c:92      LDI16 RP0,0x0047
.org 0x1131
    LDI R1,0x00 ; dialog.c:93      LDI R1,0
.org 0x1134
    JMP 0x13B5 ; dialog.c:94      JMP L_1
.org 0x1137
    LDXI16 RP0,[RP3+0] ; dialog.c:96      LDXI16 RP0,[RP3+0]
.org 0x113A
    LDI16 RP1,0x0033 ; dialog.c:97      LDI16 RP1,0x0033
.org 0x113E
    CMP16 RP0,RP1 ; dialog.c:98      CMP16 RP0,RP1
.org 0x1140
    BNE +10 ; dialog.c:99      BNE L_18
.org 0x1142
    LDI16 RP0,0x0048 ; dialog.c:101      LDI16 RP0,0x0048
.org 0x1146
    LDI R1,0x00 ; dialog.c:102      LDI R1,0
.org 0x1149
    JMP 0x13B5 ; dialog.c:103      JMP L_1
.org 0x114C
    LDXI16 RP0,[RP3+0] ; dialog.c:105      LDXI16 RP0,[RP3+0]
.org 0x114F
    LDI16 RP1,0x0043 ; dialog.c:106      LDI16 RP1,0x0043
.org 0x1153
    CMP16 RP0,RP1 ; dialog.c:107      CMP16 RP0,RP1
.org 0x1155
    BNE +10 ; dialog.c:108      BNE L_20
.org 0x1157
    LDI16 RP0,0x0049 ; dialog.c:110      LDI16 RP0,0x0049
.org 0x115B
    LDI R1,0x00 ; dialog.c:111      LDI R1,0
.org 0x115E
    JMP 0x13B5 ; dialog.c:112      JMP L_1
.org 0x1161
    LDXI16 RP0,[RP3+0] ; dialog.c:114      LDXI16 RP0,[RP3+0]
.org 0x1164
    LDI16 RP1,0x003B ; dialog.c:115      LDI16 RP1,0x003B
.org 0x1168
    CMP16 RP0,RP1 ; dialog.c:116      CMP16 RP0,RP1
.org 0x116A
    BNE +10 ; dialog.c:117      BNE L_22
.org 0x116C
    LDI16 RP0,0x004A ; dialog.c:119      LDI16 RP0,0x004A
.org 0x1170
    LDI R1,0x00 ; dialog.c:120      LDI R1,0
.org 0x1173
    JMP 0x13B5 ; dialog.c:121      JMP L_1
.org 0x1176
    LDXI16 RP0,[RP3+0] ; dialog.c:123      LDXI16 RP0,[RP3+0]
.org 0x1179
    LDI16 RP1,0x0042 ; dialog.c:124      LDI16 RP1,0x0042
.org 0x117D
    CMP16 RP0,RP1 ; dialog.c:125      CMP16 RP0,RP1
.org 0x117F
    BNE +10 ; dialog.c:126      BNE L_24
.org 0x1181
    LDI16 RP0,0x004B ; dialog.c:128      LDI16 RP0,0x004B
.org 0x1185
    LDI R1,0x00 ; dialog.c:129      LDI R1,0
.org 0x1188
    JMP 0x13B5 ; dialog.c:130      JMP L_1
.org 0x118B
    LDXI16 RP0,[RP3+0] ; dialog.c:132      LDXI16 RP0,[RP3+0]
.org 0x118E
    LDI16 RP1,0x004B ; dialog.c:133      LDI16 RP1,0x004B
.org 0x1192
    CMP16 RP0,RP1 ; dialog.c:134      CMP16 RP0,RP1
.org 0x1194
    BNE +10 ; dialog.c:135      BNE L_26
.org 0x1196
    LDI16 RP0,0x004C ; dialog.c:137      LDI16 RP0,0x004C
.org 0x119A
    LDI R1,0x00 ; dialog.c:138      LDI R1,0
.org 0x119D
    JMP 0x13B5 ; dialog.c:139      JMP L_1
.org 0x11A0
    LDXI16 RP0,[RP3+0] ; dialog.c:141      LDXI16 RP0,[RP3+0]
.org 0x11A3
    LDI16 RP1,0x003A ; dialog.c:142      LDI16 RP1,0x003A
.org 0x11A7
    CMP16 RP0,RP1 ; dialog.c:143      CMP16 RP0,RP1
.org 0x11A9
    BNE +10 ; dialog.c:144      BNE L_28
.org 0x11AB
    LDI16 RP0,0x004D ; dialog.c:146      LDI16 RP0,0x004D
.org 0x11AF
    LDI R1,0x00 ; dialog.c:147      LDI R1,0
.org 0x11B2
    JMP 0x13B5 ; dialog.c:148      JMP L_1
.org 0x11B5
    LDXI16 RP0,[RP3+0] ; dialog.c:150      LDXI16 RP0,[RP3+0]
.org 0x11B8
    LDI16 RP1,0x0031 ; dialog.c:151      LDI16 RP1,0x0031
.org 0x11BC
    CMP16 RP0,RP1 ; dialog.c:152      CMP16 RP0,RP1
.org 0x11BE
    BNE +10 ; dialog.c:153      BNE L_30
.org 0x11C0
    LDI16 RP0,0x004E ; dialog.c:155      LDI16 RP0,0x004E
.org 0x11C4
    LDI R1,0x00 ; dialog.c:156      LDI R1,0
.org 0x11C7
    JMP 0x13B5 ; dialog.c:157      JMP L_1
.org 0x11CA
    LDXI16 RP0,[RP3+0] ; dialog.c:159      LDXI16 RP0,[RP3+0]
.org 0x11CD
    LDI16 RP1,0x0044 ; dialog.c:160      LDI16 RP1,0x0044
.org 0x11D1
    CMP16 RP0,RP1 ; dialog.c:161      CMP16 RP0,RP1
.org 0x11D3
    BNE +10 ; dialog.c:162      BNE L_32
.org 0x11D5
    LDI16 RP0,0x004F ; dialog.c:164      LDI16 RP0,0x004F
.org 0x11D9
    LDI R1,0x00 ; dialog.c:165      LDI R1,0
.org 0x11DC
    JMP 0x13B5 ; dialog.c:166      JMP L_1
.org 0x11DF
    LDXI16 RP0,[RP3+0] ; dialog.c:168      LDXI16 RP0,[RP3+0]
.org 0x11E2
    LDI16 RP1,0x004D ; dialog.c:169      LDI16 RP1,0x004D
.org 0x11E6
    CMP16 RP0,RP1 ; dialog.c:170      CMP16 RP0,RP1
.org 0x11E8
    BNE +10 ; dialog.c:171      BNE L_34
.org 0x11EA
    LDI16 RP0,0x0050 ; dialog.c:173      LDI16 RP0,0x0050
.org 0x11EE
    LDI R1,0x00 ; dialog.c:174      LDI R1,0
.org 0x11F1
    JMP 0x13B5 ; dialog.c:175      JMP L_1
.org 0x11F4
    LDXI16 RP0,[RP3+0] ; dialog.c:177      LDXI16 RP0,[RP3+0]
.org 0x11F7
    LDI16 RP1,0x0015 ; dialog.c:178      LDI16 RP1,0x0015
.org 0x11FB
    CMP16 RP0,RP1 ; dialog.c:179      CMP16 RP0,RP1
.org 0x11FD
    BNE +10 ; dialog.c:180      BNE L_36
.org 0x11FF
    LDI16 RP0,0x0051 ; dialog.c:182      LDI16 RP0,0x0051
.org 0x1203
    LDI R1,0x00 ; dialog.c:183      LDI R1,0
.org 0x1206
    JMP 0x13B5 ; dialog.c:184      JMP L_1
.org 0x1209
    LDXI16 RP0,[RP3+0] ; dialog.c:186      LDXI16 RP0,[RP3+0]
.org 0x120C
    LDI16 RP1,0x002D ; dialog.c:187      LDI16 RP1,0x002D
.org 0x1210
    CMP16 RP0,RP1 ; dialog.c:188      CMP16 RP0,RP1
.org 0x1212
    BNE +10 ; dialog.c:189      BNE L_38
.org 0x1214
    LDI16 RP0,0x0052 ; dialog.c:191      LDI16 RP0,0x0052
.org 0x1218
    LDI R1,0x00 ; dialog.c:192      LDI R1,0
.org 0x121B
    JMP 0x13B5 ; dialog.c:193      JMP L_1
.org 0x121E
    LDXI16 RP0,[RP3+0] ; dialog.c:195      LDXI16 RP0,[RP3+0]
.org 0x1221
    LDI16 RP1,0x001B ; dialog.c:196      LDI16 RP1,0x001B
.org 0x1225
    CMP16 RP0,RP1 ; dialog.c:197      CMP16 RP0,RP1
.org 0x1227
    BNE +10 ; dialog.c:198      BNE L_40
.org 0x1229
    LDI16 RP0,0x0053 ; dialog.c:200      LDI16 RP0,0x0053
.org 0x122D
    LDI R1,0x00 ; dialog.c:201      LDI R1,0
.org 0x1230
    JMP 0x13B5 ; dialog.c:202      JMP L_1
.org 0x1233
    LDXI16 RP0,[RP3+0] ; dialog.c:204      LDXI16 RP0,[RP3+0]
.org 0x1236
    LDI16 RP1,0x002C ; dialog.c:205      LDI16 RP1,0x002C
.org 0x123A
    CMP16 RP0,RP1 ; dialog.c:206      CMP16 RP0,RP1
.org 0x123C
    BNE +10 ; dialog.c:207      BNE L_42
.org 0x123E
    LDI16 RP0,0x0054 ; dialog.c:209      LDI16 RP0,0x0054
.org 0x1242
    LDI R1,0x00 ; dialog.c:210      LDI R1,0
.org 0x1245
    JMP 0x13B5 ; dialog.c:211      JMP L_1
.org 0x1248
    LDXI16 RP0,[RP3+0] ; dialog.c:213      LDXI16 RP0,[RP3+0]
.org 0x124B
    LDI16 RP1,0x003C ; dialog.c:214      LDI16 RP1,0x003C
.org 0x124F
    CMP16 RP0,RP1 ; dialog.c:215      CMP16 RP0,RP1
.org 0x1251
    BNE +10 ; dialog.c:216      BNE L_44
.org 0x1253
    LDI16 RP0,0x0055 ; dialog.c:218      LDI16 RP0,0x0055
.org 0x1257
    LDI R1,0x00 ; dialog.c:219      LDI R1,0
.org 0x125A
    JMP 0x13B5 ; dialog.c:220      JMP L_1
.org 0x125D
    LDXI16 RP0,[RP3+0] ; dialog.c:222      LDXI16 RP0,[RP3+0]
.org 0x1260
    LDI16 RP1,0x002A ; dialog.c:223      LDI16 RP1,0x002A
.org 0x1264
    CMP16 RP0,RP1 ; dialog.c:224      CMP16 RP0,RP1
.org 0x1266
    BNE +10 ; dialog.c:225      BNE L_46
.org 0x1268
    LDI16 RP0,0x0056 ; dialog.c:227      LDI16 RP0,0x0056
.org 0x126C
    LDI R1,0x00 ; dialog.c:228      LDI R1,0
.org 0x126F
    JMP 0x13B5 ; dialog.c:229      JMP L_1
.org 0x1272
    LDXI16 RP0,[RP3+0] ; dialog.c:231      LDXI16 RP0,[RP3+0]
.org 0x1275
    LDI16 RP1,0x001D ; dialog.c:232      LDI16 RP1,0x001D
.org 0x1279
    CMP16 RP0,RP1 ; dialog.c:233      CMP16 RP0,RP1
.org 0x127B
    BNE +10 ; dialog.c:234      BNE L_48
.org 0x127D
    LDI16 RP0,0x0057 ; dialog.c:236      LDI16 RP0,0x0057
.org 0x1281
    LDI R1,0x00 ; dialog.c:237      LDI R1,0
.org 0x1284
    JMP 0x13B5 ; dialog.c:238      JMP L_1
.org 0x1287
    LDXI16 RP0,[RP3+0] ; dialog.c:240      LDXI16 RP0,[RP3+0]
.org 0x128A
    LDI16 RP1,0x0022 ; dialog.c:241      LDI16 RP1,0x0022
.org 0x128E
    CMP16 RP0,RP1 ; dialog.c:242      CMP16 RP0,RP1
.org 0x1290
    BNE +10 ; dialog.c:243      BNE L_50
.org 0x1292
    LDI16 RP0,0x0058 ; dialog.c:245      LDI16 RP0,0x0058
.org 0x1296
    LDI R1,0x00 ; dialog.c:246      LDI R1,0
.org 0x1299
    JMP 0x13B5 ; dialog.c:247      JMP L_1
.org 0x129C
    LDXI16 RP0,[RP3+0] ; dialog.c:249      LDXI16 RP0,[RP3+0]
.org 0x129F
    LDI16 RP1,0x0035 ; dialog.c:250      LDI16 RP1,0x0035
.org 0x12A3
    CMP16 RP0,RP1 ; dialog.c:251      CMP16 RP0,RP1
.org 0x12A5
    BNE +10 ; dialog.c:252      BNE L_52
.org 0x12A7
    LDI16 RP0,0x0059 ; dialog.c:254      LDI16 RP0,0x0059
.org 0x12AB
    LDI R1,0x00 ; dialog.c:255      LDI R1,0
.org 0x12AE
    JMP 0x13B5 ; dialog.c:256      JMP L_1
.org 0x12B1
    LDXI16 RP0,[RP3+0] ; dialog.c:258      LDXI16 RP0,[RP3+0]
.org 0x12B4
    LDI16 RP1,0x001A ; dialog.c:259      LDI16 RP1,0x001A
.org 0x12B8
    CMP16 RP0,RP1 ; dialog.c:260      CMP16 RP0,RP1
.org 0x12BA
    BNE +10 ; dialog.c:261      BNE L_54
.org 0x12BC
    LDI16 RP0,0x005A ; dialog.c:263      LDI16 RP0,0x005A
.org 0x12C0
    LDI R1,0x00 ; dialog.c:264      LDI R1,0
.org 0x12C3
    JMP 0x13B5 ; dialog.c:265      JMP L_1
.org 0x12C6
    LDXI16 RP0,[RP3+0] ; dialog.c:268      LDXI16 RP0,[RP3+0]
.org 0x12C9
    LDI16 RP1,0x0045 ; dialog.c:269      LDI16 RP1,0x0045
.org 0x12CD
    CMP16 RP0,RP1 ; dialog.c:270      CMP16 RP0,RP1
.org 0x12CF
    BNE +10 ; dialog.c:271      BNE L_56
.org 0x12D1
    LDI16 RP0,0x0030 ; dialog.c:273      LDI16 RP0,0x0030
.org 0x12D5
    LDI R1,0x00 ; dialog.c:274      LDI R1,0
.org 0x12D8
    JMP 0x13B5 ; dialog.c:275      JMP L_1
.org 0x12DB
    LDXI16 RP0,[RP3+0] ; dialog.c:277      LDXI16 RP0,[RP3+0]
.org 0x12DE
    LDI16 RP1,0x0016 ; dialog.c:278      LDI16 RP1,0x0016
.org 0x12E2
    CMP16 RP0,RP1 ; dialog.c:279      CMP16 RP0,RP1
.org 0x12E4
    BNE +10 ; dialog.c:280      BNE L_58
.org 0x12E6
    LDI16 RP0,0x0031 ; dialog.c:282      LDI16 RP0,0x0031
.org 0x12EA
    LDI R1,0x00 ; dialog.c:283      LDI R1,0
.org 0x12ED
    JMP 0x13B5 ; dialog.c:284      JMP L_1
.org 0x12F0
    LDXI16 RP0,[RP3+0] ; dialog.c:286      LDXI16 RP0,[RP3+0]
.org 0x12F3
    LDI16 RP1,0x001E ; dialog.c:287      LDI16 RP1,0x001E
.org 0x12F7
    CMP16 RP0,RP1 ; dialog.c:288      CMP16 RP0,RP1
.org 0x12F9
    BNE +10 ; dialog.c:289      BNE L_60
.org 0x12FB
    LDI16 RP0,0x0032 ; dialog.c:291      LDI16 RP0,0x0032
.org 0x12FF
    LDI R1,0x00 ; dialog.c:292      LDI R1,0
.org 0x1302
    JMP 0x13B5 ; dialog.c:293      JMP L_1
.org 0x1305
    LDXI16 RP0,[RP3+0] ; dialog.c:295      LDXI16 RP0,[RP3+0]
.org 0x1308
    LDI16 RP1,0x0026 ; dialog.c:296      LDI16 RP1,0x0026
.org 0x130C
    CMP16 RP0,RP1 ; dialog.c:297      CMP16 RP0,RP1
.org 0x130E
    BNE +10 ; dialog.c:298      BNE L_62
.org 0x1310
    LDI16 RP0,0x0033 ; dialog.c:300      LDI16 RP0,0x0033
.org 0x1314
    LDI R1,0x00 ; dialog.c:301      LDI R1,0
.org 0x1317
    JMP 0x13B5 ; dialog.c:302      JMP L_1
.org 0x131A
    LDXI16 RP0,[RP3+0] ; dialog.c:304      LDXI16 RP0,[RP3+0]
.org 0x131D
    LDI16 RP1,0x0025 ; dialog.c:305      LDI16 RP1,0x0025
.org 0x1321
    CMP16 RP0,RP1 ; dialog.c:306      CMP16 RP0,RP1
.org 0x1323
    BNE +10 ; dialog.c:307      BNE L_64
.org 0x1325
    LDI16 RP0,0x0034 ; dialog.c:309      LDI16 RP0,0x0034
.org 0x1329
    LDI R1,0x00 ; dialog.c:310      LDI R1,0
.org 0x132C
    JMP 0x13B5 ; dialog.c:311      JMP L_1
.org 0x132F
    LDXI16 RP0,[RP3+0] ; dialog.c:313      LDXI16 RP0,[RP3+0]
.org 0x1332
    LDI16 RP1,0x002E ; dialog.c:314      LDI16 RP1,0x002E
.org 0x1336
    CMP16 RP0,RP1 ; dialog.c:315      CMP16 RP0,RP1
.org 0x1338
    BNE +10 ; dialog.c:316      BNE L_66
.org 0x133A
    LDI16 RP0,0x0035 ; dialog.c:318      LDI16 RP0,0x0035
.org 0x133E
    LDI R1,0x00 ; dialog.c:319      LDI R1,0
.org 0x1341
    JMP 0x13B5 ; dialog.c:320      JMP L_1
.org 0x1344
    LDXI16 RP0,[RP3+0] ; dialog.c:322      LDXI16 RP0,[RP3+0]
.org 0x1347
    LDI16 RP1,0x0036 ; dialog.c:323      LDI16 RP1,0x0036
.org 0x134B
    CMP16 RP0,RP1 ; dialog.c:324      CMP16 RP0,RP1
.org 0x134D
    BNE +9 ; dialog.c:325      BNE L_68
.org 0x134F
    LDI16 RP0,0x0036 ; dialog.c:327      LDI16 RP0,0x0036
.org 0x1353
    LDI R1,0x00 ; dialog.c:328      LDI R1,0
.org 0x1356
    JR +93 ; dialog.c:329      JR L_1
.org 0x1358
    LDXI16 RP0,[RP3+0] ; dialog.c:331      LDXI16 RP0,[RP3+0]
.org 0x135B
    LDI16 RP1,0x003D ; dialog.c:332      LDI16 RP1,0x003D
.org 0x135F
    CMP16 RP0,RP1 ; dialog.c:333      CMP16 RP0,RP1
.org 0x1361
    BNE +9 ; dialog.c:334      BNE L_70
.org 0x1363
    LDI16 RP0,0x0037 ; dialog.c:336      LDI16 RP0,0x0037
.org 0x1367
    LDI R1,0x00 ; dialog.c:337      LDI R1,0
.org 0x136A
    JR +73 ; dialog.c:338      JR L_1
.org 0x136C
    LDXI16 RP0,[RP3+0] ; dialog.c:340      LDXI16 RP0,[RP3+0]
.org 0x136F
    LDI16 RP1,0x003E ; dialog.c:341      LDI16 RP1,0x003E
.org 0x1373
    CMP16 RP0,RP1 ; dialog.c:342      CMP16 RP0,RP1
.org 0x1375
    BNE +9 ; dialog.c:343      BNE L_72
.org 0x1377
    LDI16 RP0,0x0038 ; dialog.c:345      LDI16 RP0,0x0038
.org 0x137B
    LDI R1,0x00 ; dialog.c:346      LDI R1,0
.org 0x137E
    JR +53 ; dialog.c:347      JR L_1
.org 0x1380
    LDXI16 RP0,[RP3+0] ; dialog.c:349      LDXI16 RP0,[RP3+0]
.org 0x1383
    LDI16 RP1,0x0046 ; dialog.c:350      LDI16 RP1,0x0046
.org 0x1387
    CMP16 RP0,RP1 ; dialog.c:351      CMP16 RP0,RP1
.org 0x1389
    BNE +9 ; dialog.c:352      BNE L_74
.org 0x138B
    LDI16 RP0,0x0039 ; dialog.c:354      LDI16 RP0,0x0039
.org 0x138F
    LDI R1,0x00 ; dialog.c:355      LDI R1,0
.org 0x1392
    JR +33 ; dialog.c:356      JR L_1
.org 0x1394
    LDXI16 RP0,[RP3+0] ; dialog.c:358      LDXI16 RP0,[RP3+0]
.org 0x1397
    LDI16 RP1,0x004E ; dialog.c:359      LDI16 RP1,0x004E
.org 0x139B
    CMP16 RP0,RP1 ; dialog.c:360      CMP16 RP0,RP1
.org 0x139D
    BNE +9 ; dialog.c:361      BNE L_76
.org 0x139F
    LDI16 RP0,0x002D ; dialog.c:363      LDI16 RP0,0x002D
.org 0x13A3
    LDI R1,0x00 ; dialog.c:364      LDI R1,0
.org 0x13A6
    JR +13 ; dialog.c:365      JR L_1
.org 0x13A8
    LDI16 RP0,0x0000 ; dialog.c:367      LDI16 RP0,0x0000
.org 0x13AC
    LDI R1,0x00 ; dialog.c:368      LDI R1,0
.org 0x13AF
    JR +4 ; dialog.c:369      JR L_1
.org 0x13B1
    LDI16 RP0,0x0000 ; dialog.c:371      LDI16 RP0,0
.org 0x13B5
    LDI16 RP1,0x0008 ; dialog.c:373      LDI16 RP1,8
.org 0x13B9
    ADD16 RP3,RP1 ; dialog.c:374      ADD16 RP3,RP1
.org 0x13BB
    RET ; dialog.c:375      RET
.org 0x13BC
    LDI16 RP1,0x0018 ; dialog.c:379      LDI16 RP1,24
.org 0x13C0
    SUB16 RP3,RP1 ; dialog.c:380      SUB16 RP3,RP1
.org 0x13C2
    LDI16 RP1,0xA000 ; dialog.c:381      LDI16 RP1,0xA000
.org 0x13C6
    CMP16 RP3,RP1 ; dialog.c:382      CMP16 RP3,RP1
.org 0x13C8
    BHS +3 ; dialog.c:383      BHS +3
.org 0x13CA
    JMP 0x1A7A ; dialog.c:384      JMP __frame_fault
.org 0x13CD
    LDS16 RP0,[SP+4] ; dialog.c:385      LDS16 RP0,[SP+4]
.org 0x13D0
    STXI [RP3+0],R0 ; dialog.c:386      STXI [RP3+0],R0
.org 0x13D3
    LDS16 RP0,[SP+2] ; dialog.c:387      LDS16 RP0,[SP+2]
.org 0x13D6
    STXI16 [RP3+1],RP0 ; dialog.c:388      STXI16 [RP3+1],RP0
.org 0x13D9
    LDI16 RP0,0x0000 ; dialog.c:392      LDI16 RP0,0x0000
.org 0x13DD
    LDI R1,0x00 ; dialog.c:393      LDI R1,0
.org 0x13E0
    STXI [RP3+16],R0 ; dialog.c:394      STXI [RP3+16],R0
.org 0x13E3
    LDI16 RP0,0x0000 ; dialog.c:403      LDI16 RP0,0x0000
.org 0x13E7
    LDI R1,0x00 ; dialog.c:404      LDI R1,0
.org 0x13EA
    STXI [RP3+17],R0 ; dialog.c:405      STXI [RP3+17],R0
.org 0x13ED
    LDXI R0,[RP3+17] ; dialog.c:407      LDXI R0,[RP3+17]
.org 0x13F0
    LDI R1,0x00 ; dialog.c:408      LDI R1,0
.org 0x13F3
    LDI16 RP1,0x000B ; dialog.c:409      LDI16 RP1,0x000B
.org 0x13F7
    CMP16 RP0,RP1 ; dialog.c:410      CMP16 RP0,RP1
.org 0x13F9
    BGE +40 ; dialog.c:411      BGE L_92
.org 0x13FB
    LDXI16 RP0,[RP3+1] ; dialog.c:413      LDXI16 RP0,[RP3+1]
.org 0x13FE
    LDXI R2,[RP3+17] ; dialog.c:414      LDXI R2,[RP3+17]
.org 0x1401
    LDI R3,0x00 ; dialog.c:415      LDI R3,0
.org 0x1404
    ADD16 RP0,RP1 ; dialog.c:416      ADD16 RP0,RP1
.org 0x1406
    PUSH16 RP0 ; dialog.c:417      PUSH16 RP0
.org 0x1408
    LDI16 RP0,0x0020 ; dialog.c:418      LDI16 RP0,0x0020
.org 0x140C
    LDI R1,0x00 ; dialog.c:419      LDI R1,0
.org 0x140F
    POP16 RP1 ; dialog.c:420      POP16 RP1
.org 0x1411
    STX [RP1],R0 ; dialog.c:421      STX [RP1],R0
.org 0x1413
    LDXI R0,[RP3+17] ; dialog.c:423      LDXI R0,[RP3+17]
.org 0x1416
    LDI R1,0x00 ; dialog.c:424      LDI R1,0
.org 0x1419
    INC16 RP0 ; dialog.c:425      INC16 RP0
.org 0x141B
    LDI R1,0x00 ; dialog.c:426      LDI R1,0
.org 0x141E
    STXI [RP3+17],R0 ; dialog.c:427      STXI [RP3+17],R0
.org 0x1421
    JR -54 ; dialog.c:428      JR L_90
.org 0x1423
    LDI16 RP0,0x0003 ; dialog.c:432      LDI16 RP0,3
.org 0x1427
    ADD16 RP0,RP3 ; dialog.c:433      ADD16 RP0,RP3
.org 0x1429
    PUSH16 RP0 ; dialog.c:434      PUSH16 RP0
.org 0x142B
    LDI16 RP0,0x0000 ; dialog.c:435      LDI16 RP0,0x0000
.org 0x142F
    LDI R1,0x00 ; dialog.c:436      LDI R1,0
.org 0x1432
    POP16 RP1 ; dialog.c:437      POP16 RP1
.org 0x1434
    STX [RP1],R0 ; dialog.c:438      STX [RP1],R0
.org 0x1436
    LDXI R0,[RP3+0] ; dialog.c:440      LDXI R0,[RP3+0]
.org 0x1439
    LDI R1,0x00 ; dialog.c:441      LDI R1,0
.org 0x143C
    OR R0,R1 ; dialog.c:442      OR R0,R1
.org 0x143E
    BEQ +58 ; dialog.c:443      BEQ L_93
.org 0x1440
    LDI16 RP0,0x886D ; dialog.c:445      LDI16 RP0,c_73656C6563746564
.org 0x1444
    PUSH16 RP0 ; dialog.c:446      PUSH16 RP0
.org 0x1446
    LDI16 RP0,0x0003 ; dialog.c:447      LDI16 RP0,3
.org 0x144A
    ADD16 RP0,RP3 ; dialog.c:448      ADD16 RP0,RP3
.org 0x144C
    PUSH16 RP0 ; dialog.c:449      PUSH16 RP0
.org 0x144E
    CALL 0x44C9 ; dialog.c:450      CALL c_646973706C61795F6E616D65
.org 0x1451
    ADJSP +4 ; dialog.c:451      ADJSP +4
.org 0x1453
    LDI16 RP0,0x0003 ; dialog.c:453      LDI16 RP0,3
.org 0x1457
    ADD16 RP0,RP3 ; dialog.c:454      ADD16 RP0,RP3
.org 0x1459
    LDXI R2,[RP3+16] ; dialog.c:455      LDXI R2,[RP3+16]
.org 0x145C
    LDI R3,0x00 ; dialog.c:456      LDI R3,0
.org 0x145F
    ADD16 RP0,RP1 ; dialog.c:457      ADD16 RP0,RP1
.org 0x1461
    LDX R0,[RP0] ; dialog.c:458      LDX R0,[RP0]
.org 0x1463
    LDI R1,0x00 ; dialog.c:459      LDI R1,0
.org 0x1466
    OR R0,R1 ; dialog.c:460      OR R0,R1
.org 0x1468
    BEQ +16 ; dialog.c:461      BEQ L_99
.org 0x146A
    LDXI R0,[RP3+16] ; dialog.c:463      LDXI R0,[RP3+16]
.org 0x146D
    LDI R1,0x00 ; dialog.c:464      LDI R1,0
.org 0x1470
    INC16 RP0 ; dialog.c:465      INC16 RP0
.org 0x1472
    LDI R1,0x00 ; dialog.c:466      LDI R1,0
.org 0x1475
    STXI [RP3+16],R0 ; dialog.c:467      STXI [RP3+16],R0
.org 0x1478
    JR -39 ; dialog.c:469      JR L_97
.org 0x147A
    LDI16 RP0,0x0003 ; dialog.c:475      LDI16 RP0,0x0003
.org 0x147E
    PUSH16 RP0 ; dialog.c:476      PUSH16 RP0
.org 0x1480
    LDI16 RP0,0x000A ; dialog.c:477      LDI16 RP0,0x000A
.org 0x1484
    PUSH16 RP0 ; dialog.c:478      PUSH16 RP0
.org 0x1486
    LDI16 RP0,0x0001 ; dialog.c:479      LDI16 RP0,0x0001
.org 0x148A
    PUSH16 RP0 ; dialog.c:480      PUSH16 RP0
.org 0x148C
    LDI16 RP0,0x1A7D ; dialog.c:481      LDI16 RP0,str_0
.org 0x1490
    PUSH16 RP0 ; dialog.c:482      PUSH16 RP0
.org 0x1492
    CALL 0x0F94 ; dialog.c:483      CALL c_61686E385F746578745F7772697465
.org 0x1495
    ADJSP +8 ; dialog.c:484      ADJSP +8
.org 0x1497
    LDI16 RP0,0x0003 ; dialog.c:486      LDI16 RP0,0x0003
.org 0x149B
    PUSH16 RP0 ; dialog.c:487      PUSH16 RP0
.org 0x149D
    LDI16 RP0,0x000B ; dialog.c:488      LDI16 RP0,0x000B
.org 0x14A1
    PUSH16 RP0 ; dialog.c:489      PUSH16 RP0
.org 0x14A3
    LDI16 RP0,0x0001 ; dialog.c:490      LDI16 RP0,0x0001
.org 0x14A7
    PUSH16 RP0 ; dialog.c:491      PUSH16 RP0
.org 0x14A9
    LDXI R0,[RP3+0] ; dialog.c:492      LDXI R0,[RP3+0]
.org 0x14AC
    LDI R1,0x00 ; dialog.c:493      LDI R1,0
.org 0x14AF
    OR R0,R1 ; dialog.c:494      OR R0,R1
.org 0x14B1
    BEQ +6 ; dialog.c:495      BEQ L_100
.org 0x14B3
    LDI16 RP0,0x1AA0 ; dialog.c:497      LDI16 RP0,str_1
.org 0x14B7
    JR +4 ; dialog.c:498      JR L_101
.org 0x14B9
    LDI16 RP0,0x1AC3 ; dialog.c:500      LDI16 RP0,str_2
.org 0x14BD
    PUSH16 RP0 ; dialog.c:502      PUSH16 RP0
.org 0x14BF
    CALL 0x0F94 ; dialog.c:503      CALL c_61686E385F746578745F7772697465
.org 0x14C2
    ADJSP +8 ; dialog.c:504      ADJSP +8
.org 0x14C4
    LDI16 RP0,0x0003 ; dialog.c:506      LDI16 RP0,0x0003
.org 0x14C8
    PUSH16 RP0 ; dialog.c:507      PUSH16 RP0
.org 0x14CA
    LDI16 RP0,0x000C ; dialog.c:508      LDI16 RP0,0x000C
.org 0x14CE
    PUSH16 RP0 ; dialog.c:509      PUSH16 RP0
.org 0x14D0
    LDI16 RP0,0x0001 ; dialog.c:510      LDI16 RP0,0x0001
.org 0x14D4
    PUSH16 RP0 ; dialog.c:511      PUSH16 RP0
.org 0x14D6
    LDI16 RP0,0x1AE6 ; dialog.c:512      LDI16 RP0,str_3
.org 0x14DA
    PUSH16 RP0 ; dialog.c:513      PUSH16 RP0
.org 0x14DC
    CALL 0x0F94 ; dialog.c:514      CALL c_61686E385F746578745F7772697465
.org 0x14DF
    ADJSP +8 ; dialog.c:515      ADJSP +8
.org 0x14E1
    LDI16 RP0,0x0001 ; dialog.c:518      LDI16 RP0,0x0001
.org 0x14E5
    OR R0,R1 ; dialog.c:519      OR R0,R1
.org 0x14E7
    BNE +3 ; dialog.c:520      BNE +3
.org 0x14E9
    JMP 0x186A ; dialog.c:521      JMP L_105
.org 0x14EC
    LDI16 RP0,0x0006 ; dialog.c:523      LDI16 RP0,0x0006
.org 0x14F0
    PUSH16 RP0 ; dialog.c:524      PUSH16 RP0
.org 0x14F2
    LDI16 RP0,0x000D ; dialog.c:525      LDI16 RP0,0x000D
.org 0x14F6
    PUSH16 RP0 ; dialog.c:526      PUSH16 RP0
.org 0x14F8
    LDI16 RP0,0x0000 ; dialog.c:527      LDI16 RP0,0x0000
.org 0x14FC
    PUSH16 RP0 ; dialog.c:528      PUSH16 RP0
.org 0x14FE
    LDI16 RP0,0x1B09 ; dialog.c:529      LDI16 RP0,str_4
.org 0x1502
    PUSH16 RP0 ; dialog.c:530      PUSH16 RP0
.org 0x1504
    CALL 0x0F94 ; dialog.c:531      CALL c_61686E385F746578745F7772697465
.org 0x1507
    ADJSP +8 ; dialog.c:532      ADJSP +8
.org 0x1509
    LDI16 RP0,0x0006 ; dialog.c:533      LDI16 RP0,0x0006
.org 0x150D
    PUSH16 RP0 ; dialog.c:534      PUSH16 RP0
.org 0x150F
    LDI16 RP0,0x000D ; dialog.c:535      LDI16 RP0,0x000D
.org 0x1513
    PUSH16 RP0 ; dialog.c:536      PUSH16 RP0
.org 0x1515
    LDI16 RP0,0x0000 ; dialog.c:537      LDI16 RP0,0x0000
.org 0x1519
    PUSH16 RP0 ; dialog.c:538      PUSH16 RP0
.org 0x151B
    LDI16 RP0,0x0003 ; dialog.c:539      LDI16 RP0,3
.org 0x151F
    ADD16 RP0,RP3 ; dialog.c:540      ADD16 RP0,RP3
.org 0x1521
    PUSH16 RP0 ; dialog.c:541      PUSH16 RP0
.org 0x1523
    CALL 0x0F94 ; dialog.c:542      CALL c_61686E385F746578745F7772697465
.org 0x1526
    ADJSP +8 ; dialog.c:543      ADJSP +8
.org 0x1528
    CALL 0x4936 ; dialog.c:545      CALL c_6B65795F77616974
.org 0x152B
    STXI16 [RP3+22],RP0 ; dialog.c:546      STXI16 [RP3+22],RP0
.org 0x152E
    LDXI16 RP0,[RP3+22] ; dialog.c:547      LDXI16 RP0,[RP3+22]
.org 0x1531
    LDI16 RP1,0x0076 ; dialog.c:548      LDI16 RP1,0x0076
.org 0x1535
    CMP16 RP0,RP1 ; dialog.c:549      CMP16 RP0,RP1
.org 0x1537
    BNE +10 ; dialog.c:550      BNE L_107
.org 0x1539
    LDI16 RP0,0x0000 ; dialog.c:552      LDI16 RP0,0x0000
.org 0x153D
    LDI R1,0x00 ; dialog.c:553      LDI R1,0
.org 0x1540
    JMP 0x190C ; dialog.c:554      JMP L_78
.org 0x1543
    LDXI16 RP0,[RP3+22] ; dialog.c:557      LDXI16 RP0,[RP3+22]
.org 0x1546
    LDI16 RP1,0x0066 ; dialog.c:558      LDI16 RP1,0x0066
.org 0x154A
    CMP16 RP0,RP1 ; dialog.c:559      CMP16 RP0,RP1
.org 0x154C
    BNE +18 ; dialog.c:560      BNE L_111
.org 0x154E
    LDXI R0,[RP3+16] ; dialog.c:562      LDXI R0,[RP3+16]
.org 0x1551
    LDI R1,0x00 ; dialog.c:563      LDI R1,0
.org 0x1554
    OR R0,R1 ; dialog.c:564      OR R0,R1
.org 0x1556
    LDI16 RP0,0x0000 ; dialog.c:565      LDI16 RP0,0
.org 0x155A
    BEQ +2 ; dialog.c:566      BEQ +2
.org 0x155C
    INC16 RP0 ; dialog.c:567      INC16 RP0
.org 0x155E
    JR +4 ; dialog.c:568      JR L_112
.org 0x1560
    LDI16 RP0,0x0000 ; dialog.c:570      LDI16 RP0,0
.org 0x1564
    OR R0,R1 ; dialog.c:572      OR R0,R1
.org 0x1566
    BEQ +44 ; dialog.c:573      BEQ L_109
.org 0x1568
    LDI16 RP0,0x0003 ; dialog.c:575      LDI16 RP0,3
.org 0x156C
    ADD16 RP0,RP3 ; dialog.c:576      ADD16 RP0,RP3
.org 0x156E
    PUSH16 RP0 ; dialog.c:577      PUSH16 RP0
.org 0x1570
    LDXI R0,[RP3+16] ; dialog.c:578      LDXI R0,[RP3+16]
.org 0x1573
    LDI R1,0x00 ; dialog.c:579      LDI R1,0
.org 0x1576
    DEC16 RP0 ; dialog.c:580      DEC16 RP0
.org 0x1578
    LDI R1,0x00 ; dialog.c:581      LDI R1,0
.org 0x157B
    STXI [RP3+16],R0 ; dialog.c:582      STXI [RP3+16],R0
.org 0x157E
    MOV16 RP1,RP0 ; dialog.c:583      MOV16 RP1,RP0
.org 0x1580
    POP16 RP0 ; dialog.c:584      POP16 RP0
.org 0x1582
    ADD16 RP0,RP1 ; dialog.c:585      ADD16 RP0,RP1
.org 0x1584
    PUSH16 RP0 ; dialog.c:586      PUSH16 RP0
.org 0x1586
    LDI16 RP0,0x0000 ; dialog.c:587      LDI16 RP0,0x0000
.org 0x158A
    LDI R1,0x00 ; dialog.c:588      LDI R1,0
.org 0x158D
    POP16 RP1 ; dialog.c:589      POP16 RP1
.org 0x158F
    STX [RP1],R0 ; dialog.c:590      STX [RP1],R0
.org 0x1591
    JMP 0x1867 ; dialog.c:591      JMP L_104
.org 0x1594
    LDI16 RP0,0x0000 ; dialog.c:595      LDI16 RP0,0x0000
.org 0x1598
    LDI R1,0x00 ; dialog.c:596      LDI R1,0
.org 0x159B
    STXI [RP3+19],R0 ; dialog.c:597      STXI [RP3+19],R0
.org 0x159E
    LDI16 RP0,0x0000 ; dialog.c:598      LDI16 RP0,0x0000
.org 0x15A2
    LDI R1,0x00 ; dialog.c:599      LDI R1,0
.org 0x15A5
    STXI [RP3+20],R0 ; dialog.c:600      STXI [RP3+20],R0
.org 0x15A8
    LDI16 RP0,0x0000 ; dialog.c:602      LDI16 RP0,0x0000
.org 0x15AC
    LDI R1,0x00 ; dialog.c:603      LDI R1,0
.org 0x15AF
    STXI [RP3+17],R0 ; dialog.c:604      STXI [RP3+17],R0
.org 0x15B2
    LDXI R0,[RP3+17] ; dialog.c:606      LDXI R0,[RP3+17]
.org 0x15B5
    LDI R1,0x00 ; dialog.c:607      LDI R1,0
.org 0x15B8
    LDXI R2,[RP3+16] ; dialog.c:608      LDXI R2,[RP3+16]
.org 0x15BB
    LDI R3,0x00 ; dialog.c:609      LDI R3,0
.org 0x15BE
    CMP16 RP0,RP1 ; dialog.c:610      CMP16 RP0,RP1
.org 0x15C0
    BGE +69 ; dialog.c:611      BGE L_117
.org 0x15C2
    LDI16 RP0,0x0003 ; dialog.c:613      LDI16 RP0,3
.org 0x15C6
    ADD16 RP0,RP3 ; dialog.c:614      ADD16 RP0,RP3
.org 0x15C8
    LDXI R2,[RP3+17] ; dialog.c:615      LDXI R2,[RP3+17]
.org 0x15CB
    LDI R3,0x00 ; dialog.c:616      LDI R3,0
.org 0x15CE
    ADD16 RP0,RP1 ; dialog.c:617      ADD16 RP0,RP1
.org 0x15D0
    LDX R0,[RP0] ; dialog.c:618      LDX R0,[RP0]
.org 0x15D2
    LDI R1,0x00 ; dialog.c:619      LDI R1,0
.org 0x15D5
    LDI16 RP1,0x002E ; dialog.c:620      LDI16 RP1,0x002E
.org 0x15D9
    CMP16 RP0,RP1 ; dialog.c:621      CMP16 RP0,RP1
.org 0x15DB
    BNE +12 ; dialog.c:622      BNE L_119
.org 0x15DD
    LDI16 RP0,0x0001 ; dialog.c:624      LDI16 RP0,0x0001
.org 0x15E1
    LDI R1,0x00 ; dialog.c:625      LDI R1,0
.org 0x15E4
    STXI [RP3+20],R0 ; dialog.c:626      STXI [RP3+20],R0
.org 0x15E7
    JR +30 ; dialog.c:627      JR L_117
.org 0x15E9
    LDXI R0,[RP3+19] ; dialog.c:630      LDXI R0,[RP3+19]
.org 0x15EC
    LDI R1,0x00 ; dialog.c:631      LDI R1,0
.org 0x15EF
    INC16 RP0 ; dialog.c:632      INC16 RP0
.org 0x15F1
    LDI R1,0x00 ; dialog.c:633      LDI R1,0
.org 0x15F4
    STXI [RP3+19],R0 ; dialog.c:634      STXI [RP3+19],R0
.org 0x15F7
    LDXI R0,[RP3+17] ; dialog.c:637      LDXI R0,[RP3+17]
.org 0x15FA
    LDI R1,0x00 ; dialog.c:638      LDI R1,0
.org 0x15FD
    INC16 RP0 ; dialog.c:639      INC16 RP0
.org 0x15FF
    LDI R1,0x00 ; dialog.c:640      LDI R1,0
.org 0x1602
    STXI [RP3+17],R0 ; dialog.c:641      STXI [RP3+17],R0
.org 0x1605
    JR -85 ; dialog.c:642      JR L_115
.org 0x1607
    LDXI16 RP0,[RP3+22] ; dialog.c:646      LDXI16 RP0,[RP3+22]
.org 0x160A
    LDI16 RP1,0x005A ; dialog.c:647      LDI16 RP1,0x005A
.org 0x160E
    CMP16 RP0,RP1 ; dialog.c:648      CMP16 RP0,RP1
.org 0x1610
    BNE +18 ; dialog.c:649      BNE L_126
.org 0x1612
    LDXI R0,[RP3+19] ; dialog.c:651      LDXI R0,[RP3+19]
.org 0x1615
    LDI R1,0x00 ; dialog.c:652      LDI R1,0
.org 0x1618
    OR R0,R1 ; dialog.c:653      OR R0,R1
.org 0x161A
    LDI16 RP0,0x0000 ; dialog.c:654      LDI16 RP0,0
.org 0x161E
    BEQ +2 ; dialog.c:655      BEQ +2
.org 0x1620
    INC16 RP0 ; dialog.c:656      INC16 RP0
.org 0x1622
    JR +4 ; dialog.c:657      JR L_127
.org 0x1624
    LDI16 RP0,0x0000 ; dialog.c:659      LDI16 RP0,0
.org 0x1628
    OR R0,R1 ; dialog.c:661      OR R0,R1
.org 0x162A
    BEQ +80 ; dialog.c:662      BEQ L_124
.org 0x162C
    LDXI R0,[RP3+20] ; dialog.c:664      LDXI R0,[RP3+20]
.org 0x162F
    LDI R1,0x00 ; dialog.c:665      LDI R1,0
.org 0x1632
    OR R0,R1 ; dialog.c:666      OR R0,R1
.org 0x1634
    LDI16 RP0,0x0000 ; dialog.c:667      LDI16 RP0,0
.org 0x1638
    BNE +2 ; dialog.c:668      BNE +2
.org 0x163A
    INC16 RP0 ; dialog.c:669      INC16 RP0
.org 0x163C
    OR R0,R1 ; dialog.c:670      OR R0,R1
.org 0x163E
    BNE +44 ; dialog.c:671      BNE L_128
.org 0x1640
    LDXI R0,[RP3+16] ; dialog.c:673      LDXI R0,[RP3+16]
.org 0x1643
    LDI R1,0x00 ; dialog.c:674      LDI R1,0
.org 0x1646
    PUSH16 RP0 ; dialog.c:675      PUSH16 RP0
.org 0x1648
    LDXI R0,[RP3+19] ; dialog.c:676      LDXI R0,[RP3+19]
.org 0x164B
    LDI R1,0x00 ; dialog.c:677      LDI R1,0
.org 0x164E
    INC16 RP0 ; dialog.c:678      INC16 RP0
.org 0x1650
    MOV16 RP1,RP0 ; dialog.c:679      MOV16 RP1,RP0
.org 0x1652
    POP16 RP0 ; dialog.c:680      POP16 RP0
.org 0x1654
    CMP16 RP0,RP1 ; dialog.c:681      CMP16 RP0,RP1
.org 0x1656
    LDI16 RP0,0x0001 ; dialog.c:682      LDI16 RP0,1
.org 0x165A
    BGT +4 ; dialog.c:683      BGT +4
.org 0x165C
    LDI16 RP0,0x0000 ; dialog.c:684      LDI16 RP0,0
.org 0x1660
    OR R0,R1 ; dialog.c:685      OR R0,R1
.org 0x1662
    LDI16 RP0,0x0000 ; dialog.c:686      LDI16 RP0,0
.org 0x1666
    BEQ +2 ; dialog.c:687      BEQ +2
.org 0x1668
    INC16 RP0 ; dialog.c:688      INC16 RP0
.org 0x166A
    JR +4 ; dialog.c:689      JR L_129
.org 0x166C
    LDI16 RP0,0x0001 ; dialog.c:691      LDI16 RP0,1
.org 0x1670
    OR R0,R1 ; dialog.c:693      OR R0,R1
.org 0x1672
    LDI16 RP0,0x0000 ; dialog.c:694      LDI16 RP0,0
.org 0x1676
    BEQ +2 ; dialog.c:695      BEQ +2
.org 0x1678
    INC16 RP0 ; dialog.c:696      INC16 RP0
.org 0x167A
    JR +4 ; dialog.c:697      JR L_125
.org 0x167C
    LDI16 RP0,0x0000 ; dialog.c:699      LDI16 RP0,0
.org 0x1680
    OR R0,R1 ; dialog.c:701      OR R0,R1
.org 0x1682
    BEQ +3 ; dialog.c:702      BEQ L_122
.org 0x1684
    JMP 0x186A ; dialog.c:704      JMP L_105
.org 0x1687
    LDXI16 RP0,[RP3+22] ; dialog.c:707      LDXI16 RP0,[RP3+22]
.org 0x168A
    PUSH16 RP0 ; dialog.c:708      PUSH16 RP0
.org 0x168C
    CALL 0x108D ; dialog.c:709      CALL fn_letter_85
.org 0x168F
    ADJSP +2 ; dialog.c:710      ADJSP +2
.org 0x1691
    LDI R1,0x00 ; dialog.c:711      LDI R1,0
.org 0x1694
    STXI [RP3+21],R0 ; dialog.c:712      STXI [RP3+21],R0
.org 0x1697
    LDXI16 RP0,[RP3+22] ; dialog.c:713      LDXI16 RP0,[RP3+22]
.org 0x169A
    LDI16 RP1,0x0049 ; dialog.c:714      LDI16 RP1,0x0049
.org 0x169E
    CMP16 RP0,RP1 ; dialog.c:715      CMP16 RP0,RP1
.org 0x16A0
    BNE +18 ; dialog.c:716      BNE L_136
.org 0x16A2
    LDXI R0,[RP3+0] ; dialog.c:718      LDXI R0,[RP3+0]
.org 0x16A5
    LDI R1,0x00 ; dialog.c:719      LDI R1,0
.org 0x16A8
    OR R0,R1 ; dialog.c:720      OR R0,R1
.org 0x16AA
    LDI16 RP0,0x0000 ; dialog.c:721      LDI16 RP0,0
.org 0x16AE
    BEQ +2 ; dialog.c:722      BEQ +2
.org 0x16B0
    INC16 RP0 ; dialog.c:723      INC16 RP0
.org 0x16B2
    JR +4 ; dialog.c:724      JR L_137
.org 0x16B4
    LDI16 RP0,0x0000 ; dialog.c:726      LDI16 RP0,0
.org 0x16B8
    OR R0,R1 ; dialog.c:728      OR R0,R1
.org 0x16BA
    BEQ +18 ; dialog.c:729      BEQ L_134
.org 0x16BC
    LDXI R0,[RP3+19] ; dialog.c:731      LDXI R0,[RP3+19]
.org 0x16BF
    LDI R1,0x00 ; dialog.c:732      LDI R1,0
.org 0x16C2
    OR R0,R1 ; dialog.c:733      OR R0,R1
.org 0x16C4
    LDI16 RP0,0x0000 ; dialog.c:734      LDI16 RP0,0
.org 0x16C8
    BEQ +2 ; dialog.c:735      BEQ +2
.org 0x16CA
    INC16 RP0 ; dialog.c:736      INC16 RP0
.org 0x16CC
    JR +4 ; dialog.c:737      JR L_135
.org 0x16CE
    LDI16 RP0,0x0000 ; dialog.c:739      LDI16 RP0,0
.org 0x16D2
    OR R0,R1 ; dialog.c:741      OR R0,R1
.org 0x16D4
    BEQ +28 ; dialog.c:742      BEQ L_132
.org 0x16D6
    LDXI R0,[RP3+20] ; dialog.c:744      LDXI R0,[RP3+20]
.org 0x16D9
    LDI R1,0x00 ; dialog.c:745      LDI R1,0
.org 0x16DC
    OR R0,R1 ; dialog.c:746      OR R0,R1
.org 0x16DE
    LDI16 RP0,0x0000 ; dialog.c:747      LDI16 RP0,0
.org 0x16E2
    BNE +2 ; dialog.c:748      BNE +2
.org 0x16E4
    INC16 RP0 ; dialog.c:749      INC16 RP0
.org 0x16E6
    OR R0,R1 ; dialog.c:750      OR R0,R1
.org 0x16E8
    LDI16 RP0,0x0000 ; dialog.c:751      LDI16 RP0,0
.org 0x16EC
    BEQ +2 ; dialog.c:752      BEQ +2
.org 0x16EE
    INC16 RP0 ; dialog.c:753      INC16 RP0
.org 0x16F0
    JR +4 ; dialog.c:754      JR L_133
.org 0x16F2
    LDI16 RP0,0x0000 ; dialog.c:756      LDI16 RP0,0
.org 0x16F6
    OR R0,R1 ; dialog.c:758      OR R0,R1
.org 0x16F8
    BEQ +10 ; dialog.c:759      BEQ L_130
.org 0x16FA
    LDI16 RP0,0x002E ; dialog.c:761      LDI16 RP0,0x002E
.org 0x16FE
    LDI R1,0x00 ; dialog.c:762      LDI R1,0
.org 0x1701
    STXI [RP3+21],R0 ; dialog.c:763      STXI [RP3+21],R0
.org 0x1704
    LDXI R0,[RP3+21] ; dialog.c:766      LDXI R0,[RP3+21]
.org 0x1707
    LDI R1,0x00 ; dialog.c:767      LDI R1,0
.org 0x170A
    OR R0,R1 ; dialog.c:768      OR R0,R1
.org 0x170C
    BEQ +34 ; dialog.c:769      BEQ L_142
.org 0x170E
    LDXI R0,[RP3+16] ; dialog.c:771      LDXI R0,[RP3+16]
.org 0x1711
    LDI R1,0x00 ; dialog.c:772      LDI R1,0
.org 0x1714
    LDI16 RP1,0x000C ; dialog.c:773      LDI16 RP1,0x000C
.org 0x1718
    CMP16 RP0,RP1 ; dialog.c:774      CMP16 RP0,RP1
.org 0x171A
    LDI16 RP0,0x0001 ; dialog.c:775      LDI16 RP0,1
.org 0x171E
    BLT +4 ; dialog.c:776      BLT +4
.org 0x1720
    LDI16 RP0,0x0000 ; dialog.c:777      LDI16 RP0,0
.org 0x1724
    OR R0,R1 ; dialog.c:778      OR R0,R1
.org 0x1726
    LDI16 RP0,0x0000 ; dialog.c:779      LDI16 RP0,0
.org 0x172A
    BEQ +2 ; dialog.c:780      BEQ +2
.org 0x172C
    INC16 RP0 ; dialog.c:781      INC16 RP0
.org 0x172E
    JR +4 ; dialog.c:782      JR L_143
.org 0x1730
    LDI16 RP0,0x0000 ; dialog.c:784      LDI16 RP0,0
.org 0x1734
    OR R0,R1 ; dialog.c:786      OR R0,R1
.org 0x1736
    BNE +3 ; dialog.c:787      BNE +3
.org 0x1738
    JMP 0x1815 ; dialog.c:788      JMP L_140
.org 0x173B
    LDXI R0,[RP3+20] ; dialog.c:789      LDXI R0,[RP3+20]
.org 0x173E
    LDI R1,0x00 ; dialog.c:790      LDI R1,0
.org 0x1741
    OR R0,R1 ; dialog.c:791      OR R0,R1
.org 0x1743
    LDI16 RP0,0x0000 ; dialog.c:792      LDI16 RP0,0
.org 0x1747
    BNE +2 ; dialog.c:793      BNE +2
.org 0x1749
    INC16 RP0 ; dialog.c:794      INC16 RP0
.org 0x174B
    OR R0,R1 ; dialog.c:795      OR R0,R1
.org 0x174D
    BEQ +64 ; dialog.c:796      BEQ L_146
.org 0x174F
    LDXI R0,[RP3+19] ; dialog.c:798      LDXI R0,[RP3+19]
.org 0x1752
    LDI R1,0x00 ; dialog.c:799      LDI R1,0
.org 0x1755
    LDI16 RP1,0x0008 ; dialog.c:800      LDI16 RP1,0x0008
.org 0x1759
    CMP16 RP0,RP1 ; dialog.c:801      CMP16 RP0,RP1
.org 0x175B
    BLT +34 ; dialog.c:802      BLT L_148
.org 0x175D
    LDXI R0,[RP3+21] ; dialog.c:804      LDXI R0,[RP3+21]
.org 0x1760
    LDI R1,0x00 ; dialog.c:805      LDI R1,0
.org 0x1763
    LDI16 RP1,0x002E ; dialog.c:806      LDI16 RP1,0x002E
.org 0x1767
    CMP16 RP0,RP1 ; dialog.c:807      CMP16 RP0,RP1
.org 0x1769
    LDI16 RP0,0x0001 ; dialog.c:808      LDI16 RP0,1
.org 0x176D
    BEQ +4 ; dialog.c:809      BEQ +4
.org 0x176F
    LDI16 RP0,0x0000 ; dialog.c:810      LDI16 RP0,0
.org 0x1773
    OR R0,R1 ; dialog.c:811      OR R0,R1
.org 0x1775
    LDI16 RP0,0x0000 ; dialog.c:812      LDI16 RP0,0
.org 0x1779
    BEQ +2 ; dialog.c:813      BEQ +2
.org 0x177B
    INC16 RP0 ; dialog.c:814      INC16 RP0
.org 0x177D
    JR +4 ; dialog.c:815      JR L_149
.org 0x177F
    LDI16 RP0,0x0001 ; dialog.c:817      LDI16 RP0,1
.org 0x1783
    OR R0,R1 ; dialog.c:819      OR R0,R1
.org 0x1785
    LDI16 RP0,0x0000 ; dialog.c:820      LDI16 RP0,0
.org 0x1789
    BEQ +2 ; dialog.c:821      BEQ +2
.org 0x178B
    INC16 RP0 ; dialog.c:822      INC16 RP0
.org 0x178D
    JR +4 ; dialog.c:823      JR L_147
.org 0x178F
    LDI16 RP0,0x0000 ; dialog.c:825      LDI16 RP0,0
.org 0x1793
    OR R0,R1 ; dialog.c:827      OR R0,R1
.org 0x1795
    BNE +110 ; dialog.c:828      BNE L_144
.org 0x1797
    LDXI R0,[RP3+20] ; dialog.c:830      LDXI R0,[RP3+20]
.org 0x179A
    LDI R1,0x00 ; dialog.c:831      LDI R1,0
.org 0x179D
    OR R0,R1 ; dialog.c:832      OR R0,R1
.org 0x179F
    BEQ +42 ; dialog.c:833      BEQ L_152
.org 0x17A1
    LDXI R0,[RP3+16] ; dialog.c:835      LDXI R0,[RP3+16]
.org 0x17A4
    LDI R1,0x00 ; dialog.c:836      LDI R1,0
.org 0x17A7
    LDXI R2,[RP3+19] ; dialog.c:837      LDXI R2,[RP3+19]
.org 0x17AA
    LDI R3,0x00 ; dialog.c:838      LDI R3,0
.org 0x17AD
    SUB16 RP0,RP1 ; dialog.c:839      SUB16 RP0,RP1
.org 0x17AF
    LDI16 RP1,0x0004 ; dialog.c:840      LDI16 RP1,0x0004
.org 0x17B3
    CMP16 RP0,RP1 ; dialog.c:841      CMP16 RP0,RP1
.org 0x17B5
    LDI16 RP0,0x0001 ; dialog.c:842      LDI16 RP0,1
.org 0x17B9
    BLT +4 ; dialog.c:843      BLT +4
.org 0x17BB
    LDI16 RP0,0x0000 ; dialog.c:844      LDI16 RP0,0
.org 0x17BF
    OR R0,R1 ; dialog.c:845      OR R0,R1
.org 0x17C1
    LDI16 RP0,0x0000 ; dialog.c:846      LDI16 RP0,0
.org 0x17C5
    BEQ +2 ; dialog.c:847      BEQ +2
.org 0x17C7
    INC16 RP0 ; dialog.c:848      INC16 RP0
.org 0x17C9
    JR +4 ; dialog.c:849      JR L_153
.org 0x17CB
    LDI16 RP0,0x0000 ; dialog.c:851      LDI16 RP0,0
.org 0x17CF
    OR R0,R1 ; dialog.c:853      OR R0,R1
.org 0x17D1
    BEQ +34 ; dialog.c:854      BEQ L_150
.org 0x17D3
    LDXI R0,[RP3+21] ; dialog.c:856      LDXI R0,[RP3+21]
.org 0x17D6
    LDI R1,0x00 ; dialog.c:857      LDI R1,0
.org 0x17D9
    LDI16 RP1,0x002E ; dialog.c:858      LDI16 RP1,0x002E
.org 0x17DD
    CMP16 RP0,RP1 ; dialog.c:859      CMP16 RP0,RP1
.org 0x17DF
    LDI16 RP0,0x0001 ; dialog.c:860      LDI16 RP0,1
.org 0x17E3
    BNE +4 ; dialog.c:861      BNE +4
.org 0x17E5
    LDI16 RP0,0x0000 ; dialog.c:862      LDI16 RP0,0
.org 0x17E9
    OR R0,R1 ; dialog.c:863      OR R0,R1
.org 0x17EB
    LDI16 RP0,0x0000 ; dialog.c:864      LDI16 RP0,0
.org 0x17EF
    BEQ +2 ; dialog.c:865      BEQ +2
.org 0x17F1
    INC16 RP0 ; dialog.c:866      INC16 RP0
.org 0x17F3
    JR +4 ; dialog.c:867      JR L_151
.org 0x17F5
    LDI16 RP0,0x0000 ; dialog.c:869      LDI16 RP0,0
.org 0x17F9
    OR R0,R1 ; dialog.c:871      OR R0,R1
.org 0x17FB
    LDI16 RP0,0x0000 ; dialog.c:872      LDI16 RP0,0
.org 0x17FF
    BEQ +2 ; dialog.c:873      BEQ +2
.org 0x1801
    INC16 RP0 ; dialog.c:874      INC16 RP0
.org 0x1803
    JR +4 ; dialog.c:875      JR L_145
.org 0x1805
    LDI16 RP0,0x0001 ; dialog.c:877      LDI16 RP0,1
.org 0x1809
    OR R0,R1 ; dialog.c:879      OR R0,R1
.org 0x180B
    LDI16 RP0,0x0000 ; dialog.c:880      LDI16 RP0,0
.org 0x180F
    BEQ +2 ; dialog.c:881      BEQ +2
.org 0x1811
    INC16 RP0 ; dialog.c:882      INC16 RP0
.org 0x1813
    JR +4 ; dialog.c:883      JR L_141
.org 0x1815
    LDI16 RP0,0x0000 ; dialog.c:885      LDI16 RP0,0
.org 0x1819
    OR R0,R1 ; dialog.c:887      OR R0,R1
.org 0x181B
    BEQ +74 ; dialog.c:888      BEQ L_138
.org 0x181D
    LDI16 RP0,0x0003 ; dialog.c:890      LDI16 RP0,3
.org 0x1821
    ADD16 RP0,RP3 ; dialog.c:891      ADD16 RP0,RP3
.org 0x1823
    PUSH16 RP0 ; dialog.c:892      PUSH16 RP0
.org 0x1825
    LDXI R0,[RP3+16] ; dialog.c:893      LDXI R0,[RP3+16]
.org 0x1828
    LDI R1,0x00 ; dialog.c:894      LDI R1,0
.org 0x182B
    MOV16 RP2,RP0 ; dialog.c:895      MOV16 RP2,RP0
.org 0x182D
    INC16 RP0 ; dialog.c:896      INC16 RP0
.org 0x182F
    LDI R1,0x00 ; dialog.c:897      LDI R1,0
.org 0x1832
    STXI [RP3+16],R0 ; dialog.c:898      STXI [RP3+16],R0
.org 0x1835
    MOV16 RP0,RP2 ; dialog.c:899      MOV16 RP0,RP2
.org 0x1837
    MOV16 RP1,RP0 ; dialog.c:900      MOV16 RP1,RP0
.org 0x1839
    POP16 RP0 ; dialog.c:901      POP16 RP0
.org 0x183B
    ADD16 RP0,RP1 ; dialog.c:902      ADD16 RP0,RP1
.org 0x183D
    PUSH16 RP0 ; dialog.c:903      PUSH16 RP0
.org 0x183F
    LDXI R0,[RP3+21] ; dialog.c:904      LDXI R0,[RP3+21]
.org 0x1842
    LDI R1,0x00 ; dialog.c:905      LDI R1,0
.org 0x1845
    LDI R1,0x00 ; dialog.c:906      LDI R1,0
.org 0x1848
    POP16 RP1 ; dialog.c:907      POP16 RP1
.org 0x184A
    STX [RP1],R0 ; dialog.c:908      STX [RP1],R0
.org 0x184C
    LDI16 RP0,0x0003 ; dialog.c:909      LDI16 RP0,3
.org 0x1850
    ADD16 RP0,RP3 ; dialog.c:910      ADD16 RP0,RP3
.org 0x1852
    LDXI R2,[RP3+16] ; dialog.c:911      LDXI R2,[RP3+16]
.org 0x1855
    LDI R3,0x00 ; dialog.c:912      LDI R3,0
.org 0x1858
    ADD16 RP0,RP1 ; dialog.c:913      ADD16 RP0,RP1
.org 0x185A
    PUSH16 RP0 ; dialog.c:914      PUSH16 RP0
.org 0x185C
    LDI16 RP0,0x0000 ; dialog.c:915      LDI16 RP0,0x0000
.org 0x1860
    LDI R1,0x00 ; dialog.c:916      LDI R1,0
.org 0x1863
    POP16 RP1 ; dialog.c:917      POP16 RP1
.org 0x1865
    STX [RP1],R0 ; dialog.c:918      STX [RP1],R0
.org 0x1867
    JMP 0x14E1 ; dialog.c:924      JMP L_103
.org 0x186A
    LDI16 RP0,0x0000 ; dialog.c:928      LDI16 RP0,0x0000
.org 0x186E
    LDI R1,0x00 ; dialog.c:929      LDI R1,0
.org 0x1871
    STXI [RP3+18],R0 ; dialog.c:930      STXI [RP3+18],R0
.org 0x1874
    LDI16 RP0,0x0000 ; dialog.c:931      LDI16 RP0,0x0000
.org 0x1878
    LDI R1,0x00 ; dialog.c:932      LDI R1,0
.org 0x187B
    STXI [RP3+17],R0 ; dialog.c:933      STXI [RP3+17],R0
.org 0x187E
    LDXI R0,[RP3+17] ; dialog.c:935      LDXI R0,[RP3+17]
.org 0x1881
    LDI R1,0x00 ; dialog.c:936      LDI R1,0
.org 0x1884
    LDXI R2,[RP3+16] ; dialog.c:937      LDXI R2,[RP3+16]
.org 0x1887
    LDI R3,0x00 ; dialog.c:938      LDI R3,0
.org 0x188A
    CMP16 RP0,RP1 ; dialog.c:939      CMP16 RP0,RP1
.org 0x188C
    BGE +113 ; dialog.c:940      BGE L_158
.org 0x188E
    LDI16 RP0,0x0003 ; dialog.c:942      LDI16 RP0,3
.org 0x1892
    ADD16 RP0,RP3 ; dialog.c:943      ADD16 RP0,RP3
.org 0x1894
    LDXI R2,[RP3+17] ; dialog.c:944      LDXI R2,[RP3+17]
.org 0x1897
    LDI R3,0x00 ; dialog.c:945      LDI R3,0
.org 0x189A
    ADD16 RP0,RP1 ; dialog.c:946      ADD16 RP0,RP1
.org 0x189C
    LDX R0,[RP0] ; dialog.c:947      LDX R0,[RP0]
.org 0x189E
    LDI R1,0x00 ; dialog.c:948      LDI R1,0
.org 0x18A1
    LDI16 RP1,0x002E ; dialog.c:949      LDI16 RP1,0x002E
.org 0x18A5
    CMP16 RP0,RP1 ; dialog.c:950      CMP16 RP0,RP1
.org 0x18A7
    BNE +12 ; dialog.c:951      BNE L_160
.org 0x18A9
    LDI16 RP0,0x0008 ; dialog.c:953      LDI16 RP0,0x0008
.org 0x18AD
    LDI R1,0x00 ; dialog.c:954      LDI R1,0
.org 0x18B0
    STXI [RP3+18],R0 ; dialog.c:955      STXI [RP3+18],R0
.org 0x18B3
    JR +57 ; dialog.c:956      JR L_157
.org 0x18B5
    LDXI16 RP0,[RP3+1] ; dialog.c:959      LDXI16 RP0,[RP3+1]
.org 0x18B8
    PUSH16 RP0 ; dialog.c:960      PUSH16 RP0
.org 0x18BA
    LDXI R0,[RP3+18] ; dialog.c:961      LDXI R0,[RP3+18]
.org 0x18BD
    LDI R1,0x00 ; dialog.c:962      LDI R1,0
.org 0x18C0
    MOV16 RP2,RP0 ; dialog.c:963      MOV16 RP2,RP0
.org 0x18C2
    INC16 RP0 ; dialog.c:964      INC16 RP0
.org 0x18C4
    LDI R1,0x00 ; dialog.c:965      LDI R1,0
.org 0x18C7
    STXI [RP3+18],R0 ; dialog.c:966      STXI [RP3+18],R0
.org 0x18CA
    MOV16 RP0,RP2 ; dialog.c:967      MOV16 RP0,RP2
.org 0x18CC
    MOV16 RP1,RP0 ; dialog.c:968      MOV16 RP1,RP0
.org 0x18CE
    POP16 RP0 ; dialog.c:969      POP16 RP0
.org 0x18D0
    ADD16 RP0,RP1 ; dialog.c:970      ADD16 RP0,RP1
.org 0x18D2
    PUSH16 RP0 ; dialog.c:971      PUSH16 RP0
.org 0x18D4
    LDI16 RP0,0x0003 ; dialog.c:972      LDI16 RP0,3
.org 0x18D8
    ADD16 RP0,RP3 ; dialog.c:973      ADD16 RP0,RP3
.org 0x18DA
    LDXI R2,[RP3+17] ; dialog.c:974      LDXI R2,[RP3+17]
.org 0x18DD
    LDI R3,0x00 ; dialog.c:975      LDI R3,0
.org 0x18E0
    ADD16 RP0,RP1 ; dialog.c:976      ADD16 RP0,RP1
.org 0x18E2
    LDX R0,[RP0] ; dialog.c:977      LDX R0,[RP0]
.org 0x18E4
    LDI R1,0x00 ; dialog.c:978      LDI R1,0
.org 0x18E7
    LDI R1,0x00 ; dialog.c:979      LDI R1,0
.org 0x18EA
    POP16 RP1 ; dialog.c:980      POP16 RP1
.org 0x18EC
    STX [RP1],R0 ; dialog.c:981      STX [RP1],R0
.org 0x18EE
    LDXI R0,[RP3+17] ; dialog.c:984      LDXI R0,[RP3+17]
.org 0x18F1
    LDI R1,0x00 ; dialog.c:985      LDI R1,0
.org 0x18F4
    INC16 RP0 ; dialog.c:986      INC16 RP0
.org 0x18F6
    LDI R1,0x00 ; dialog.c:987      LDI R1,0
.org 0x18F9
    STXI [RP3+17],R0 ; dialog.c:988      STXI [RP3+17],R0
.org 0x18FC
    JMP 0x187E ; dialog.c:989      JMP L_156
.org 0x18FF
    LDI16 RP0,0x0001 ; dialog.c:993      LDI16 RP0,0x0001
.org 0x1903
    LDI R1,0x00 ; dialog.c:994      LDI R1,0
.org 0x1906
    JR +4 ; dialog.c:995      JR L_78
.org 0x1908
    LDI16 RP0,0x0000 ; dialog.c:997      LDI16 RP0,0
.org 0x190C
    LDI16 RP1,0x0018 ; dialog.c:999      LDI16 RP1,24
.org 0x1910
    ADD16 RP3,RP1 ; dialog.c:1000      ADD16 RP3,RP1
.org 0x1912
    RET ; dialog.c:1001      RET
.org 0x1913
    LDI16 RP1,0x0013 ; dialog.c:1005      LDI16 RP1,19
.org 0x1917
    SUB16 RP3,RP1 ; dialog.c:1006      SUB16 RP3,RP1
.org 0x1919
    LDI16 RP1,0xA000 ; dialog.c:1007      LDI16 RP1,0xA000
.org 0x191D
    CMP16 RP3,RP1 ; dialog.c:1008      CMP16 RP3,RP1
.org 0x191F
    BHS +3 ; dialog.c:1009      BHS +3
.org 0x1921
    JMP 0x1A7A ; dialog.c:1010      JMP __frame_fault
.org 0x1924
    LDS16 RP0,[SP+4] ; dialog.c:1011      LDS16 RP0,[SP+4]
.org 0x1927
    STXI16 [RP3+0],RP0 ; dialog.c:1012      STXI16 [RP3+0],RP0
.org 0x192A
    LDS16 RP0,[SP+2] ; dialog.c:1013      LDS16 RP0,[SP+2]
.org 0x192D
    STXI16 [RP3+2],RP0 ; dialog.c:1014      STXI16 [RP3+2],RP0
.org 0x1930
    LDI16 RP0,0x0003 ; dialog.c:1019      LDI16 RP0,0x0003
.org 0x1934
    PUSH16 RP0 ; dialog.c:1020      PUSH16 RP0
.org 0x1936
    LDI16 RP0,0x000A ; dialog.c:1021      LDI16 RP0,0x000A
.org 0x193A
    PUSH16 RP0 ; dialog.c:1022      PUSH16 RP0
.org 0x193C
    LDI16 RP0,0x0001 ; dialog.c:1023      LDI16 RP0,0x0001
.org 0x1940
    PUSH16 RP0 ; dialog.c:1024      PUSH16 RP0
.org 0x1942
    LDI16 RP0,0x1B1A ; dialog.c:1025      LDI16 RP0,str_5
.org 0x1946
    PUSH16 RP0 ; dialog.c:1026      PUSH16 RP0
.org 0x1948
    CALL 0x0F94 ; dialog.c:1027      CALL c_61686E385F746578745F7772697465
.org 0x194B
    ADJSP +8 ; dialog.c:1028      ADJSP +8
.org 0x194D
    LDI16 RP0,0x0003 ; dialog.c:1030      LDI16 RP0,0x0003
.org 0x1951
    PUSH16 RP0 ; dialog.c:1031      PUSH16 RP0
.org 0x1953
    LDI16 RP0,0x000B ; dialog.c:1032      LDI16 RP0,0x000B
.org 0x1957
    PUSH16 RP0 ; dialog.c:1033      PUSH16 RP0
.org 0x1959
    LDI16 RP0,0x0001 ; dialog.c:1034      LDI16 RP0,0x0001
.org 0x195D
    PUSH16 RP0 ; dialog.c:1035      PUSH16 RP0
.org 0x195F
    LDI16 RP0,0x1B3D ; dialog.c:1036      LDI16 RP0,str_6
.org 0x1963
    PUSH16 RP0 ; dialog.c:1037      PUSH16 RP0
.org 0x1965
    CALL 0x0F94 ; dialog.c:1038      CALL c_61686E385F746578745F7772697465
.org 0x1968
    ADJSP +8 ; dialog.c:1039      ADJSP +8
.org 0x196A
    LDI16 RP0,0x0005 ; dialog.c:1040      LDI16 RP0,0x0005
.org 0x196E
    PUSH16 RP0 ; dialog.c:1041      PUSH16 RP0
.org 0x1970
    LDI16 RP0,0x000B ; dialog.c:1042      LDI16 RP0,0x000B
.org 0x1974
    PUSH16 RP0 ; dialog.c:1043      PUSH16 RP0
.org 0x1976
    LDI16 RP0,0x0001 ; dialog.c:1044      LDI16 RP0,0x0001
.org 0x197A
    PUSH16 RP0 ; dialog.c:1045      PUSH16 RP0
.org 0x197C
    LDXI16 RP0,[RP3+0] ; dialog.c:1046      LDXI16 RP0,[RP3+0]
.org 0x197F
    PUSH16 RP0 ; dialog.c:1047      PUSH16 RP0
.org 0x1981
    CALL 0x0F94 ; dialog.c:1048      CALL c_61686E385F746578745F7772697465
.org 0x1984
    ADJSP +8 ; dialog.c:1049      ADJSP +8
.org 0x1986
    LDI16 RP0,0x0003 ; dialog.c:1051      LDI16 RP0,0x0003
.org 0x198A
    PUSH16 RP0 ; dialog.c:1052      PUSH16 RP0
.org 0x198C
    LDI16 RP0,0x000C ; dialog.c:1053      LDI16 RP0,0x000C
.org 0x1990
    PUSH16 RP0 ; dialog.c:1054      PUSH16 RP0
.org 0x1992
    LDI16 RP0,0x0001 ; dialog.c:1055      LDI16 RP0,0x0001
.org 0x1996
    PUSH16 RP0 ; dialog.c:1056      PUSH16 RP0
.org 0x1998
    LDI16 RP0,0x1B60 ; dialog.c:1057      LDI16 RP0,str_7
.org 0x199C
    PUSH16 RP0 ; dialog.c:1058      PUSH16 RP0
.org 0x199E
    CALL 0x0F94 ; dialog.c:1059      CALL c_61686E385F746578745F7772697465
.org 0x19A1
    ADJSP +8 ; dialog.c:1060      ADJSP +8
.org 0x19A3
    LDXI16 RP0,[RP3+2] ; dialog.c:1061      LDXI16 RP0,[RP3+2]
.org 0x19A6
    OR R0,R1 ; dialog.c:1062      OR R0,R1
.org 0x19A8
    BEQ +49 ; dialog.c:1063      BEQ L_168
.org 0x19AA
    LDXI16 RP0,[RP3+2] ; dialog.c:1065      LDXI16 RP0,[RP3+2]
.org 0x19AD
    PUSH16 RP0 ; dialog.c:1066      PUSH16 RP0
.org 0x19AF
    LDI16 RP0,0x0004 ; dialog.c:1067      LDI16 RP0,4
.org 0x19B3
    ADD16 RP0,RP3 ; dialog.c:1068      ADD16 RP0,RP3
.org 0x19B5
    PUSH16 RP0 ; dialog.c:1069      PUSH16 RP0
.org 0x19B7
    CALL 0x44C9 ; dialog.c:1070      CALL c_646973706C61795F6E616D65
.org 0x19BA
    ADJSP +4 ; dialog.c:1071      ADJSP +4
.org 0x19BC
    LDI16 RP0,0x0005 ; dialog.c:1072      LDI16 RP0,0x0005
.org 0x19C0
    PUSH16 RP0 ; dialog.c:1073      PUSH16 RP0
.org 0x19C2
    LDI16 RP0,0x000C ; dialog.c:1074      LDI16 RP0,0x000C
.org 0x19C6
    PUSH16 RP0 ; dialog.c:1075      PUSH16 RP0
.org 0x19C8
    LDI16 RP0,0x0001 ; dialog.c:1076      LDI16 RP0,0x0001
.org 0x19CC
    PUSH16 RP0 ; dialog.c:1077      PUSH16 RP0
.org 0x19CE
    LDI16 RP0,0x0004 ; dialog.c:1078      LDI16 RP0,4
.org 0x19D2
    ADD16 RP0,RP3 ; dialog.c:1079      ADD16 RP0,RP3
.org 0x19D4
    PUSH16 RP0 ; dialog.c:1080      PUSH16 RP0
.org 0x19D6
    CALL 0x0F94 ; dialog.c:1081      CALL c_61686E385F746578745F7772697465
.org 0x19D9
    ADJSP +8 ; dialog.c:1082      ADJSP +8
.org 0x19DB
    LDI16 RP0,0x0003 ; dialog.c:1086      LDI16 RP0,0x0003
.org 0x19DF
    PUSH16 RP0 ; dialog.c:1087      PUSH16 RP0
.org 0x19E1
    LDI16 RP0,0x000D ; dialog.c:1088      LDI16 RP0,0x000D
.org 0x19E5
    PUSH16 RP0 ; dialog.c:1089      PUSH16 RP0
.org 0x19E7
    LDI16 RP0,0x0001 ; dialog.c:1090      LDI16 RP0,0x0001
.org 0x19EB
    PUSH16 RP0 ; dialog.c:1091      PUSH16 RP0
.org 0x19ED
    LDI16 RP0,0x1B83 ; dialog.c:1092      LDI16 RP0,str_8
.org 0x19F1
    PUSH16 RP0 ; dialog.c:1093      PUSH16 RP0
.org 0x19F3
    CALL 0x0F94 ; dialog.c:1094      CALL c_61686E385F746578745F7772697465
.org 0x19F6
    ADJSP +8 ; dialog.c:1095      ADJSP +8
.org 0x19F8
    CALL 0x4936 ; dialog.c:1098      CALL c_6B65795F77616974
.org 0x19FB
    STXI16 [RP3+17],RP0 ; dialog.c:1099      STXI16 [RP3+17],RP0
.org 0x19FE
    LDXI16 RP0,[RP3+17] ; dialog.c:1102      LDXI16 RP0,[RP3+17]
.org 0x1A01
    LDI16 RP1,0x0035 ; dialog.c:1103      LDI16 RP1,0x0035
.org 0x1A05
    CMP16 RP0,RP1 ; dialog.c:1104      CMP16 RP0,RP1
.org 0x1A07
    BEQ +31 ; dialog.c:1105      BEQ L_178
.org 0x1A09
    LDXI16 RP0,[RP3+17] ; dialog.c:1107      LDXI16 RP0,[RP3+17]
.org 0x1A0C
    LDI16 RP1,0x0031 ; dialog.c:1108      LDI16 RP1,0x0031
.org 0x1A10
    CMP16 RP0,RP1 ; dialog.c:1109      CMP16 RP0,RP1
.org 0x1A12
    LDI16 RP0,0x0001 ; dialog.c:1110      LDI16 RP0,1
.org 0x1A16
    BNE +4 ; dialog.c:1111      BNE +4
.org 0x1A18
    LDI16 RP0,0x0000 ; dialog.c:1112      LDI16 RP0,0
.org 0x1A1C
    OR R0,R1 ; dialog.c:1113      OR R0,R1
.org 0x1A1E
    LDI16 RP0,0x0000 ; dialog.c:1114      LDI16 RP0,0
.org 0x1A22
    BEQ +2 ; dialog.c:1115      BEQ +2
.org 0x1A24
    INC16 RP0 ; dialog.c:1116      INC16 RP0
.org 0x1A26
    JR +4 ; dialog.c:1117      JR L_179
.org 0x1A28
    LDI16 RP0,0x0000 ; dialog.c:1119      LDI16 RP0,0
.org 0x1A2C
    OR R0,R1 ; dialog.c:1121      OR R0,R1
.org 0x1A2E
    BEQ +31 ; dialog.c:1122      BEQ L_176
.org 0x1A30
    LDXI16 RP0,[RP3+17] ; dialog.c:1124      LDXI16 RP0,[RP3+17]
.org 0x1A33
    LDI16 RP1,0x0076 ; dialog.c:1125      LDI16 RP1,0x0076
.org 0x1A37
    CMP16 RP0,RP1 ; dialog.c:1126      CMP16 RP0,RP1
.org 0x1A39
    LDI16 RP0,0x0001 ; dialog.c:1127      LDI16 RP0,1
.org 0x1A3D
    BNE +4 ; dialog.c:1128      BNE +4
.org 0x1A3F
    LDI16 RP0,0x0000 ; dialog.c:1129      LDI16 RP0,0
.org 0x1A43
    OR R0,R1 ; dialog.c:1130      OR R0,R1
.org 0x1A45
    LDI16 RP0,0x0000 ; dialog.c:1131      LDI16 RP0,0
.org 0x1A49
    BEQ +2 ; dialog.c:1132      BEQ +2
.org 0x1A4B
    INC16 RP0 ; dialog.c:1133      INC16 RP0
.org 0x1A4D
    JR +4 ; dialog.c:1134      JR L_177
.org 0x1A4F
    LDI16 RP0,0x0000 ; dialog.c:1136      LDI16 RP0,0
.org 0x1A53
    OR R0,R1 ; dialog.c:1138      OR R0,R1
.org 0x1A55
    BNE -95 ; dialog.c:1139      BNE L_172
.org 0x1A57
    LDXI16 RP0,[RP3+17] ; dialog.c:1144      LDXI16 RP0,[RP3+17]
.org 0x1A5A
    LDI16 RP1,0x0035 ; dialog.c:1145      LDI16 RP1,0x0035
.org 0x1A5E
    CMP16 RP0,RP1 ; dialog.c:1146      CMP16 RP0,RP1
.org 0x1A60
    LDI16 RP0,0x0001 ; dialog.c:1147      LDI16 RP0,1
.org 0x1A64
    BEQ +4 ; dialog.c:1148      BEQ +4
.org 0x1A66
    LDI16 RP0,0x0000 ; dialog.c:1149      LDI16 RP0,0
.org 0x1A6A
    LDI R1,0x00 ; dialog.c:1150      LDI R1,0
.org 0x1A6D
    JR +4 ; dialog.c:1151      JR L_163
.org 0x1A6F
    LDI16 RP0,0x0000 ; dialog.c:1153      LDI16 RP0,0
.org 0x1A73
    LDI16 RP1,0x0013 ; dialog.c:1155      LDI16 RP1,19
.org 0x1A77
    ADD16 RP3,RP1 ; dialog.c:1156      ADD16 RP3,RP1
.org 0x1A79
    RET ; dialog.c:1157      RET
.org 0x1A7A
    HALT ; dialog.c:1159      HALT
.org 0x1A7B
    JR -3 ; dialog.c:1160      JR __frame_fault
.org 0x1A7D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1A8D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1A9D
    .byte 0x20,0x20,0x00
.org 0x1AA0
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x52,0x45,0x4E,0x41,0x4D,0x45
.org 0x1AB0
    .byte 0x20,0x45,0x4E,0x54,0x52,0x59,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1AC0
    .byte 0x20,0x20,0x00
.org 0x1AC3
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x4D,0x41,0x4B,0x45,0x20,0x44
.org 0x1AD3
    .byte 0x49,0x52,0x45,0x43,0x54,0x4F,0x52,0x59,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1AE3
    .byte 0x20,0x20,0x00
.org 0x1AE6
    .byte 0x20,0x20,0x53,0x68,0x6F,0x72,0x74,0x20,0x6E,0x61,0x6D,0x65,0x20,0x28,0x38,0x2E
.org 0x1AF6
    .byte 0x33,0x29,0x2C,0x20,0x45,0x4E,0x54,0x45,0x52,0x2F,0x45,0x53,0x43,0x20,0x20,0x20
.org 0x1B06
    .byte 0x20,0x20,0x00
.org 0x1B09
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B19
    .byte 0x00
.org 0x1B1A
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B2A
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B3A
    .byte 0x20,0x20,0x00
.org 0x1B3D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B4D
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B5D
    .byte 0x20,0x20,0x00
.org 0x1B60
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B70
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x1B80
    .byte 0x20,0x20,0x00
.org 0x1B83
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x59,0x20,0x43,0x6F,0x6E,0x66,0x69,0x72
.org 0x1B93
    .byte 0x6D,0x20,0x20,0x4E,0x2F,0x45,0x53,0x43,0x20,0x43,0x61,0x6E,0x63,0x65,0x6C,0x20
.org 0x1BA3
    .byte 0x20,0x20,0x00
.org 0x1BA6
    LDI16 RP1,0x0006 ; fs.c:70      LDI16 RP1,6
.org 0x1BAA
    SUB16 RP3,RP1 ; fs.c:71      SUB16 RP3,RP1
.org 0x1BAC
    LDI16 RP1,0xA000 ; fs.c:72      LDI16 RP1,0xA000
.org 0x1BB0
    CMP16 RP3,RP1 ; fs.c:73      CMP16 RP3,RP1
.org 0x1BB2
    BHS +3 ; fs.c:74      BHS +3
.org 0x1BB4
    JMP 0x438B ; fs.c:75      JMP __frame_fault
.org 0x1BB7
    LDI16 RP1,0x0006 ; fs.c:76      LDI16 RP1,6
.org 0x1BBB
    ADD16 RP3,RP1 ; fs.c:77      ADD16 RP3,RP1
.org 0x1BBD
    RET ; fs.c:78      RET
.org 0x1BBE
    LDI16 RP1,0x0038 ; fs.c:82      LDI16 RP1,56
.org 0x1BC2
    SUB16 RP3,RP1 ; fs.c:83      SUB16 RP3,RP1
.org 0x1BC4
    LDI16 RP1,0xA000 ; fs.c:84      LDI16 RP1,0xA000
.org 0x1BC8
    CMP16 RP3,RP1 ; fs.c:85      CMP16 RP3,RP1
.org 0x1BCA
    BHS +3 ; fs.c:86      BHS +3
.org 0x1BCC
    JMP 0x438B ; fs.c:87      JMP __frame_fault
.org 0x1BCF
    LDI16 RP0,0x0000 ; fs.c:97      LDI16 RP0,0x0000
.org 0x1BD3
    LDI R1,0x00 ; fs.c:98      LDI R1,0
.org 0x1BD6
    ST [0x8410],R0 ; fs.c:99      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x1BDA
    LDI16 RP0,0x0003 ; fs.c:100      LDI16 RP0,0x0003
.org 0x1BDE
    MOV16 RP2,RP0 ; fs.c:101      MOV16 RP2,RP0
.org 0x1BE0
    LDI16 RP0,0x0018 ; fs.c:102      LDI16 RP0,24
.org 0x1BE4
    ADD16 RP0,RP3 ; fs.c:103      ADD16 RP0,RP3
.org 0x1BE6
    STX16 [RP0],RP2 ; fs.c:104      STX16 [RP0],RP2
.org 0x1BE8
    LDI16 RP1,0x0000 ; fs.c:105      LDI16 RP1,0
.org 0x1BEC
    TEST R5,R5 ; fs.c:106      TEST R5,R5
.org 0x1BEE
    BPL +4 ; fs.c:107      BPL +4
.org 0x1BF0
    LDI16 RP1,0xFFFF ; fs.c:108      LDI16 RP1,65535
.org 0x1BF4
    STXI16 [RP0+2],RP1 ; fs.c:109      STXI16 [RP0+2],RP1
.org 0x1BF7
    LDI16 RP1,0x8421 ; fs.c:110      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x1BFB
    CALL 0x438E ; fs.c:111      CALL __os_copy4
.org 0x1BFE
    LDI16 RP0,0x0000 ; fs.c:112      LDI16 RP0,0x0000
.org 0x1C02
    LDI R1,0x00 ; fs.c:113      LDI R1,0
.org 0x1C05
    ST [0x8831],R0 ; fs.c:114      ST [g_cache_valid_2081+0],R0
.org 0x1C09
    CALL 0x0FA3 ; fs.c:116      CALL c_61686E385F73645F696E6974
.org 0x1C0C
    STXI16 [RP3+0],RP0 ; fs.c:117      STXI16 [RP3+0],RP0
.org 0x1C0F
    LDXI16 RP0,[RP3+0] ; fs.c:118      LDXI16 RP0,[RP3+0]
.org 0x1C12
    OR R0,R1 ; fs.c:119      OR R0,R1
.org 0x1C14
    BEQ +6 ; fs.c:120      BEQ L_11
.org 0x1C16
    LDXI16 RP0,[RP3+0] ; fs.c:122      LDXI16 RP0,[RP3+0]
.org 0x1C19
    JMP 0x2733 ; fs.c:123      JMP L_1
.org 0x1C1C
    LDI16 RP0,0x0000 ; fs.c:126      LDI16 RP0,0x0000
.org 0x1C20
    PUSH16 RP0 ; fs.c:127      PUSH16 RP0
.org 0x1C22
    CALL 0x0FAC ; fs.c:128      CALL c_61686E385F73645F6361706163697479
.org 0x1C25
    ADJSP +2 ; fs.c:129      ADJSP +2
.org 0x1C27
    MOV16 RP2,RP0 ; fs.c:130      MOV16 RP2,RP0
.org 0x1C29
    LDI16 RP0,0x0018 ; fs.c:131      LDI16 RP0,24
.org 0x1C2D
    ADD16 RP0,RP3 ; fs.c:132      ADD16 RP0,RP3
.org 0x1C2F
    STX16 [RP0],RP2 ; fs.c:133      STX16 [RP0],RP2
.org 0x1C31
    LDI16 RP1,0x0000 ; fs.c:134      LDI16 RP1,0
.org 0x1C35
    STXI16 [RP0+2],RP1 ; fs.c:135      STXI16 [RP0+2],RP1
.org 0x1C38
    PUSH16 RP0 ; fs.c:136      PUSH16 RP0
.org 0x1C3A
    LDI16 RP0,0x0001 ; fs.c:137      LDI16 RP0,0x0001
.org 0x1C3E
    PUSH16 RP0 ; fs.c:138      PUSH16 RP0
.org 0x1C40
    CALL 0x0FAC ; fs.c:139      CALL c_61686E385F73645F6361706163697479
.org 0x1C43
    ADJSP +2 ; fs.c:140      ADJSP +2
.org 0x1C45
    MOV16 RP2,RP0 ; fs.c:141      MOV16 RP2,RP0
.org 0x1C47
    LDI16 RP0,0x001C ; fs.c:142      LDI16 RP0,28
.org 0x1C4B
    ADD16 RP0,RP3 ; fs.c:143      ADD16 RP0,RP3
.org 0x1C4D
    STX16 [RP0],RP2 ; fs.c:144      STX16 [RP0],RP2
.org 0x1C4F
    LDI16 RP1,0x0000 ; fs.c:145      LDI16 RP1,0
.org 0x1C53
    STXI16 [RP0+2],RP1 ; fs.c:146      STXI16 [RP0+2],RP1
.org 0x1C56
    LDI R5,0x00 ; fs.c:147      LDI R5,0
.org 0x1C59
    LDXI R4,[RP0+1] ; fs.c:148      LDXI R4,[RP0+1]
.org 0x1C5C
    STXI [RP0+3],R4 ; fs.c:149      STXI [RP0+3],R4
.org 0x1C5F
    LDXI R4,[RP0+0] ; fs.c:150      LDXI R4,[RP0+0]
.org 0x1C62
    STXI [RP0+2],R4 ; fs.c:151      STXI [RP0+2],R4
.org 0x1C65
    STXI [RP0+1],R5 ; fs.c:152      STXI [RP0+1],R5
.org 0x1C68
    STXI [RP0+0],R5 ; fs.c:153      STXI [RP0+0],R5
.org 0x1C6B
    MOV16 RP1,RP0 ; fs.c:154      MOV16 RP1,RP0
.org 0x1C6D
    POP16 RP0 ; fs.c:155      POP16 RP0
.org 0x1C6F
    PUSH16 RP3 ; fs.c:156      PUSH16 RP3
.org 0x1C71
    LDXI16 RP2,[RP0+0] ; fs.c:157      LDXI16 RP2,[RP0+0]
.org 0x1C74
    LDXI16 RP3,[RP1+0] ; fs.c:158      LDXI16 RP3,[RP1+0]
.org 0x1C77
    OR R4,R6 ; fs.c:159      OR R4,R6
.org 0x1C79
    OR R5,R7 ; fs.c:160      OR R5,R7
.org 0x1C7B
    STXI16 [RP0+0],RP2 ; fs.c:161      STXI16 [RP0+0],RP2
.org 0x1C7E
    LDXI16 RP2,[RP0+2] ; fs.c:162      LDXI16 RP2,[RP0+2]
.org 0x1C81
    LDXI16 RP3,[RP1+2] ; fs.c:163      LDXI16 RP3,[RP1+2]
.org 0x1C84
    OR R4,R6 ; fs.c:164      OR R4,R6
.org 0x1C86
    OR R5,R7 ; fs.c:165      OR R5,R7
.org 0x1C88
    STXI16 [RP0+2],RP2 ; fs.c:166      STXI16 [RP0+2],RP2
.org 0x1C8B
    POP16 RP3 ; fs.c:167      POP16 RP3
.org 0x1C8D
    LDI16 RP1,0x000C ; fs.c:168      LDI16 RP1,12
.org 0x1C91
    ADD16 RP1,RP3 ; fs.c:169      ADD16 RP1,RP3
.org 0x1C93
    CALL 0x438E ; fs.c:170      CALL __os_copy4
.org 0x1C96
    LDI16 RP0,0x0000 ; fs.c:172      LDI16 RP0,0x0000
.org 0x1C9A
    MOV16 RP2,RP0 ; fs.c:173      MOV16 RP2,RP0
.org 0x1C9C
    LDI16 RP0,0x0018 ; fs.c:174      LDI16 RP0,24
.org 0x1CA0
    ADD16 RP0,RP3 ; fs.c:175      ADD16 RP0,RP3
.org 0x1CA2
    STX16 [RP0],RP2 ; fs.c:176      STX16 [RP0],RP2
.org 0x1CA4
    LDI16 RP1,0x0000 ; fs.c:177      LDI16 RP1,0
.org 0x1CA8
    TEST R5,R5 ; fs.c:178      TEST R5,R5
.org 0x1CAA
    BPL +4 ; fs.c:179      BPL +4
.org 0x1CAC
    LDI16 RP1,0xFFFF ; fs.c:180      LDI16 RP1,65535
.org 0x1CB0
    STXI16 [RP0+2],RP1 ; fs.c:181      STXI16 [RP0+2],RP1
.org 0x1CB3
    LDXI16 RP1,[RP0+0] ; fs.c:182      LDXI16 RP1,[RP0+0]
.org 0x1CB6
    PUSH16 RP1 ; fs.c:183      PUSH16 RP1
.org 0x1CB8
    LDXI16 RP1,[RP0+2] ; fs.c:184      LDXI16 RP1,[RP0+2]
.org 0x1CBB
    PUSH16 RP1 ; fs.c:185      PUSH16 RP1
.org 0x1CBD
    LDI16 RP0,0x8010 ; fs.c:186      LDI16 RP0,c_736563746F72
.org 0x1CC1
    PUSH16 RP0 ; fs.c:187      PUSH16 RP0
.org 0x1CC3
    CALL 0x2C40 ; fs.c:188      CALL c_726561645F736563746F72
.org 0x1CC6
    ADJSP +6 ; fs.c:189      ADJSP +6
.org 0x1CC8
    STXI16 [RP3+0],RP0 ; fs.c:190      STXI16 [RP3+0],RP0
.org 0x1CCB
    LDXI16 RP0,[RP3+0] ; fs.c:191      LDXI16 RP0,[RP3+0]
.org 0x1CCE
    OR R0,R1 ; fs.c:192      OR R0,R1
.org 0x1CD0
    BEQ +6 ; fs.c:193      BEQ L_13
.org 0x1CD2
    LDXI16 RP0,[RP3+0] ; fs.c:195      LDXI16 RP0,[RP3+0]
.org 0x1CD5
    JMP 0x2733 ; fs.c:196      JMP L_1
.org 0x1CD8
    LDI16 RP0,0x8010 ; fs.c:199      LDI16 RP0,c_736563746F72
.org 0x1CDC
    LDI16 RP1,0x01FE ; fs.c:200      LDI16 RP1,0x01FE
.org 0x1CE0
    ADD16 RP0,RP1 ; fs.c:201      ADD16 RP0,RP1
.org 0x1CE2
    PUSH16 RP0 ; fs.c:202      PUSH16 RP0
.org 0x1CE4
    CALL 0x291B ; fs.c:203      CALL c_6765743136
.org 0x1CE7
    ADJSP +2 ; fs.c:204      ADJSP +2
.org 0x1CE9
    LDI16 RP1,0xAA55 ; fs.c:205      LDI16 RP1,0xAA55
.org 0x1CED
    CMP16 RP0,RP1 ; fs.c:206      CMP16 RP0,RP1
.org 0x1CEF
    BNE +82 ; fs.c:207      BNE L_17
.org 0x1CF1
    LDI16 RP0,0x8010 ; fs.c:209      LDI16 RP0,c_736563746F72
.org 0x1CF5
    LDI16 RP1,0x01C2 ; fs.c:210      LDI16 RP1,0x01C2
.org 0x1CF9
    ADD16 RP0,RP1 ; fs.c:211      ADD16 RP0,RP1
.org 0x1CFB
    LDX R0,[RP0] ; fs.c:212      LDX R0,[RP0]
.org 0x1CFD
    LDI R1,0x00 ; fs.c:213      LDI R1,0
.org 0x1D00
    LDI16 RP1,0x000B ; fs.c:214      LDI16 RP1,0x000B
.org 0x1D04
    CMP16 RP0,RP1 ; fs.c:215      CMP16 RP0,RP1
.org 0x1D06
    BEQ +43 ; fs.c:216      BEQ L_19
.org 0x1D08
    LDI16 RP0,0x8010 ; fs.c:218      LDI16 RP0,c_736563746F72
.org 0x1D0C
    LDI16 RP1,0x01C2 ; fs.c:219      LDI16 RP1,0x01C2
.org 0x1D10
    ADD16 RP0,RP1 ; fs.c:220      ADD16 RP0,RP1
.org 0x1D12
    LDX R0,[RP0] ; fs.c:221      LDX R0,[RP0]
.org 0x1D14
    LDI R1,0x00 ; fs.c:222      LDI R1,0
.org 0x1D17
    LDI16 RP1,0x000C ; fs.c:223      LDI16 RP1,0x000C
.org 0x1D1B
    CMP16 RP0,RP1 ; fs.c:224      CMP16 RP0,RP1
.org 0x1D1D
    LDI16 RP0,0x0001 ; fs.c:225      LDI16 RP0,1
.org 0x1D21
    BNE +4 ; fs.c:226      BNE +4
.org 0x1D23
    LDI16 RP0,0x0000 ; fs.c:227      LDI16 RP0,0
.org 0x1D27
    OR R0,R1 ; fs.c:228      OR R0,R1
.org 0x1D29
    LDI16 RP0,0x0000 ; fs.c:229      LDI16 RP0,0
.org 0x1D2D
    BEQ +2 ; fs.c:230      BEQ +2
.org 0x1D2F
    INC16 RP0 ; fs.c:231      INC16 RP0
.org 0x1D31
    JR +4 ; fs.c:232      JR L_20
.org 0x1D33
    LDI16 RP0,0x0000 ; fs.c:234      LDI16 RP0,0
.org 0x1D37
    OR R0,R1 ; fs.c:236      OR R0,R1
.org 0x1D39
    LDI16 RP0,0x0000 ; fs.c:237      LDI16 RP0,0
.org 0x1D3D
    BEQ +2 ; fs.c:238      BEQ +2
.org 0x1D3F
    INC16 RP0 ; fs.c:239      INC16 RP0
.org 0x1D41
    JR +4 ; fs.c:240      JR L_18
.org 0x1D43
    LDI16 RP0,0x0001 ; fs.c:242      LDI16 RP0,1
.org 0x1D47
    OR R0,R1 ; fs.c:244      OR R0,R1
.org 0x1D49
    BEQ +7 ; fs.c:245      BEQ L_15
.org 0x1D4B
    LDI16 RP0,0x7201 ; fs.c:247      LDI16 RP0,0x7201
.org 0x1D4F
    JMP 0x2733 ; fs.c:248      JMP L_1
.org 0x1D52
    LDI16 RP0,0x0018 ; fs.c:251      LDI16 RP0,24
.org 0x1D56
    ADD16 RP0,RP3 ; fs.c:252      ADD16 RP0,RP3
.org 0x1D58
    PUSH16 RP0 ; fs.c:253      PUSH16 RP0
.org 0x1D5A
    LDI16 RP0,0x8010 ; fs.c:254      LDI16 RP0,c_736563746F72
.org 0x1D5E
    LDI16 RP1,0x01C6 ; fs.c:255      LDI16 RP1,0x01C6
.org 0x1D62
    ADD16 RP0,RP1 ; fs.c:256      ADD16 RP0,RP1
.org 0x1D64
    PUSH16 RP0 ; fs.c:257      PUSH16 RP0
.org 0x1D66
    CALL 0x273A ; fs.c:258      CALL c_6765743332
.org 0x1D69
    ADJSP +4 ; fs.c:259      ADJSP +4
.org 0x1D6B
    LDI16 RP0,0x0018 ; fs.c:260      LDI16 RP0,24
.org 0x1D6F
    ADD16 RP0,RP3 ; fs.c:261      ADD16 RP0,RP3
.org 0x1D71
    LDI16 RP1,0x0004 ; fs.c:262      LDI16 RP1,4
.org 0x1D75
    ADD16 RP1,RP3 ; fs.c:263      ADD16 RP1,RP3
.org 0x1D77
    CALL 0x438E ; fs.c:264      CALL __os_copy4
.org 0x1D7A
    LDI16 RP0,0x0018 ; fs.c:265      LDI16 RP0,24
.org 0x1D7E
    ADD16 RP0,RP3 ; fs.c:266      ADD16 RP0,RP3
.org 0x1D80
    PUSH16 RP0 ; fs.c:267      PUSH16 RP0
.org 0x1D82
    LDI16 RP0,0x8010 ; fs.c:268      LDI16 RP0,c_736563746F72
.org 0x1D86
    LDI16 RP1,0x01CA ; fs.c:269      LDI16 RP1,0x01CA
.org 0x1D8A
    ADD16 RP0,RP1 ; fs.c:270      ADD16 RP0,RP1
.org 0x1D8C
    PUSH16 RP0 ; fs.c:271      PUSH16 RP0
.org 0x1D8E
    CALL 0x273A ; fs.c:272      CALL c_6765743332
.org 0x1D91
    ADJSP +4 ; fs.c:273      ADJSP +4
.org 0x1D93
    LDI16 RP0,0x0018 ; fs.c:274      LDI16 RP0,24
.org 0x1D97
    ADD16 RP0,RP3 ; fs.c:275      ADD16 RP0,RP3
.org 0x1D99
    LDI16 RP1,0x0010 ; fs.c:276      LDI16 RP1,16
.org 0x1D9D
    ADD16 RP1,RP3 ; fs.c:277      ADD16 RP1,RP3
.org 0x1D9F
    CALL 0x438E ; fs.c:278      CALL __os_copy4
.org 0x1DA2
    LDI16 RP0,0x0004 ; fs.c:280      LDI16 RP0,4
.org 0x1DA6
    ADD16 RP0,RP3 ; fs.c:281      ADD16 RP0,RP3
.org 0x1DA8
    LDI16 RP1,0x0018 ; fs.c:282      LDI16 RP1,24
.org 0x1DAC
    ADD16 RP1,RP3 ; fs.c:283      ADD16 RP1,RP3
.org 0x1DAE
    CALL 0x438E ; fs.c:284      CALL __os_copy4
.org 0x1DB1
    MOV16 RP0,RP1 ; fs.c:285      MOV16 RP0,RP1
.org 0x1DB3
    PUSH16 RP0 ; fs.c:286      PUSH16 RP0
.org 0x1DB5
    LDI16 RP0,0x0040 ; fs.c:287      LDI16 RP0,0x0040
.org 0x1DB9
    MOV16 RP2,RP0 ; fs.c:288      MOV16 RP2,RP0
.org 0x1DBB
    LDI16 RP0,0x001C ; fs.c:289      LDI16 RP0,28
.org 0x1DBF
    ADD16 RP0,RP3 ; fs.c:290      ADD16 RP0,RP3
.org 0x1DC1
    STX16 [RP0],RP2 ; fs.c:291      STX16 [RP0],RP2
.org 0x1DC3
    LDI16 RP1,0x0000 ; fs.c:292      LDI16 RP1,0
.org 0x1DC7
    TEST R5,R5 ; fs.c:293      TEST R5,R5
.org 0x1DC9
    BPL +4 ; fs.c:294      BPL +4
.org 0x1DCB
    LDI16 RP1,0xFFFF ; fs.c:295      LDI16 RP1,65535
.org 0x1DCF
    STXI16 [RP0+2],RP1 ; fs.c:296      STXI16 [RP0+2],RP1
.org 0x1DD2
    MOV16 RP1,RP0 ; fs.c:297      MOV16 RP1,RP0
.org 0x1DD4
    POP16 RP0 ; fs.c:298      POP16 RP0
.org 0x1DD6
    PUSH16 RP3 ; fs.c:299      PUSH16 RP3
.org 0x1DD8
    LDXI16 RP2,[RP0+2] ; fs.c:300      LDXI16 RP2,[RP0+2]
.org 0x1DDB
    LDXI16 RP3,[RP1+2] ; fs.c:301      LDXI16 RP3,[RP1+2]
.org 0x1DDE
    CMP16 RP2,RP3 ; fs.c:302      CMP16 RP2,RP3
.org 0x1DE0
    BLO +16 ; fs.c:303      BLO L_27
.org 0x1DE2
    BNE +20 ; fs.c:304      BNE L_28
.org 0x1DE4
    LDXI16 RP2,[RP0+0] ; fs.c:305      LDXI16 RP2,[RP0+0]
.org 0x1DE7
    LDXI16 RP3,[RP1+0] ; fs.c:306      LDXI16 RP3,[RP1+0]
.org 0x1DEA
    CMP16 RP2,RP3 ; fs.c:307      CMP16 RP2,RP3
.org 0x1DEC
    BLO +4 ; fs.c:308      BLO L_27
.org 0x1DEE
    BNE +8 ; fs.c:309      BNE L_28
.org 0x1DF0
    JR +12 ; fs.c:310      JR L_29
.org 0x1DF2
    LDI16 RP0,0x0001 ; fs.c:312      LDI16 RP0,1
.org 0x1DF6
    JR +10 ; fs.c:313      JR L_30
.org 0x1DF8
    LDI16 RP0,0x0000 ; fs.c:315      LDI16 RP0,0
.org 0x1DFC
    JR +4 ; fs.c:316      JR L_30
.org 0x1DFE
    LDI16 RP0,0x0000 ; fs.c:318      LDI16 RP0,0
.org 0x1E02
    POP16 RP3 ; fs.c:320      POP16 RP3
.org 0x1E04
    OR R0,R1 ; fs.c:321      OR R0,R1
.org 0x1E06
    BNE +98 ; fs.c:322      BNE L_25
.org 0x1E08
    LDI16 RP0,0x0004 ; fs.c:324      LDI16 RP0,4
.org 0x1E0C
    ADD16 RP0,RP3 ; fs.c:325      ADD16 RP0,RP3
.org 0x1E0E
    LDI16 RP1,0x0020 ; fs.c:326      LDI16 RP1,32
.org 0x1E12
    ADD16 RP1,RP3 ; fs.c:327      ADD16 RP1,RP3
.org 0x1E14
    CALL 0x438E ; fs.c:328      CALL __os_copy4
.org 0x1E17
    MOV16 RP0,RP1 ; fs.c:329      MOV16 RP0,RP1
.org 0x1E19
    PUSH16 RP0 ; fs.c:330      PUSH16 RP0
.org 0x1E1B
    LDI16 RP0,0x000C ; fs.c:331      LDI16 RP0,12
.org 0x1E1F
    ADD16 RP0,RP3 ; fs.c:332      ADD16 RP0,RP3
.org 0x1E21
    LDI16 RP1,0x0024 ; fs.c:333      LDI16 RP1,36
.org 0x1E25
    ADD16 RP1,RP3 ; fs.c:334      ADD16 RP1,RP3
.org 0x1E27
    CALL 0x438E ; fs.c:335      CALL __os_copy4
.org 0x1E2A
    MOV16 RP0,RP1 ; fs.c:336      MOV16 RP0,RP1
.org 0x1E2C
    MOV16 RP1,RP0 ; fs.c:337      MOV16 RP1,RP0
.org 0x1E2E
    POP16 RP0 ; fs.c:338      POP16 RP0
.org 0x1E30
    PUSH16 RP3 ; fs.c:339      PUSH16 RP3
.org 0x1E32
    LDXI16 RP2,[RP0+2] ; fs.c:340      LDXI16 RP2,[RP0+2]
.org 0x1E35
    LDXI16 RP3,[RP1+2] ; fs.c:341      LDXI16 RP3,[RP1+2]
.org 0x1E38
    CMP16 RP2,RP3 ; fs.c:342      CMP16 RP2,RP3
.org 0x1E3A
    BLO +16 ; fs.c:343      BLO L_31
.org 0x1E3C
    BNE +20 ; fs.c:344      BNE L_32
.org 0x1E3E
    LDXI16 RP2,[RP0+0] ; fs.c:345      LDXI16 RP2,[RP0+0]
.org 0x1E41
    LDXI16 RP3,[RP1+0] ; fs.c:346      LDXI16 RP3,[RP1+0]
.org 0x1E44
    CMP16 RP2,RP3 ; fs.c:347      CMP16 RP2,RP3
.org 0x1E46
    BLO +4 ; fs.c:348      BLO L_31
.org 0x1E48
    BNE +8 ; fs.c:349      BNE L_32
.org 0x1E4A
    JR +12 ; fs.c:350      JR L_33
.org 0x1E4C
    LDI16 RP0,0x0000 ; fs.c:352      LDI16 RP0,0
.org 0x1E50
    JR +10 ; fs.c:353      JR L_34
.org 0x1E52
    LDI16 RP0,0x0001 ; fs.c:355      LDI16 RP0,1
.org 0x1E56
    JR +4 ; fs.c:356      JR L_34
.org 0x1E58
    LDI16 RP0,0x0001 ; fs.c:358      LDI16 RP0,1
.org 0x1E5C
    POP16 RP3 ; fs.c:360      POP16 RP3
.org 0x1E5E
    OR R0,R1 ; fs.c:361      OR R0,R1
.org 0x1E60
    LDI16 RP0,0x0000 ; fs.c:362      LDI16 RP0,0
.org 0x1E64
    BEQ +2 ; fs.c:363      BEQ +2
.org 0x1E66
    INC16 RP0 ; fs.c:364      INC16 RP0
.org 0x1E68
    JR +4 ; fs.c:365      JR L_26
.org 0x1E6A
    LDI16 RP0,0x0001 ; fs.c:367      LDI16 RP0,1
.org 0x1E6E
    OR R0,R1 ; fs.c:369      OR R0,R1
.org 0x1E70
    BEQ +3 ; fs.c:370      BEQ +3
.org 0x1E72
    JMP 0x1F08 ; fs.c:371      JMP L_23
.org 0x1E75
    LDI16 RP0,0x0010 ; fs.c:372      LDI16 RP0,16
.org 0x1E79
    ADD16 RP0,RP3 ; fs.c:373      ADD16 RP0,RP3
.org 0x1E7B
    LDI16 RP1,0x0028 ; fs.c:374      LDI16 RP1,40
.org 0x1E7F
    ADD16 RP1,RP3 ; fs.c:375      ADD16 RP1,RP3
.org 0x1E81
    CALL 0x438E ; fs.c:376      CALL __os_copy4
.org 0x1E84
    MOV16 RP0,RP1 ; fs.c:377      MOV16 RP0,RP1
.org 0x1E86
    PUSH16 RP0 ; fs.c:378      PUSH16 RP0
.org 0x1E88
    LDI16 RP0,0x000C ; fs.c:379      LDI16 RP0,12
.org 0x1E8C
    ADD16 RP0,RP3 ; fs.c:380      ADD16 RP0,RP3
.org 0x1E8E
    LDI16 RP1,0x002C ; fs.c:381      LDI16 RP1,44
.org 0x1E92
    ADD16 RP1,RP3 ; fs.c:382      ADD16 RP1,RP3
.org 0x1E94
    CALL 0x438E ; fs.c:383      CALL __os_copy4
.org 0x1E97
    MOV16 RP0,RP1 ; fs.c:384      MOV16 RP0,RP1
.org 0x1E99
    PUSH16 RP0 ; fs.c:385      PUSH16 RP0
.org 0x1E9B
    LDI16 RP0,0x0004 ; fs.c:386      LDI16 RP0,4
.org 0x1E9F
    ADD16 RP0,RP3 ; fs.c:387      ADD16 RP0,RP3
.org 0x1EA1
    LDI16 RP1,0x0030 ; fs.c:388      LDI16 RP1,48
.org 0x1EA5
    ADD16 RP1,RP3 ; fs.c:389      ADD16 RP1,RP3
.org 0x1EA7
    CALL 0x438E ; fs.c:390      CALL __os_copy4
.org 0x1EAA
    MOV16 RP0,RP1 ; fs.c:391      MOV16 RP0,RP1
.org 0x1EAC
    MOV16 RP1,RP0 ; fs.c:392      MOV16 RP1,RP0
.org 0x1EAE
    POP16 RP0 ; fs.c:393      POP16 RP0
.org 0x1EB0
    PUSH16 RP3 ; fs.c:394      PUSH16 RP3
.org 0x1EB2
    LDXI16 RP2,[RP0+0] ; fs.c:395      LDXI16 RP2,[RP0+0]
.org 0x1EB5
    LDXI16 RP3,[RP1+0] ; fs.c:396      LDXI16 RP3,[RP1+0]
.org 0x1EB8
    SUB16 RP2,RP3 ; fs.c:397      SUB16 RP2,RP3
.org 0x1EBA
    STXI16 [RP0+0],RP2 ; fs.c:398      STXI16 [RP0+0],RP2
.org 0x1EBD
    LDXI16 RP2,[RP0+2] ; fs.c:399      LDXI16 RP2,[RP0+2]
.org 0x1EC0
    LDXI16 RP3,[RP1+2] ; fs.c:400      LDXI16 RP3,[RP1+2]
.org 0x1EC3
    SBC16 RP2,RP3 ; fs.c:401      SBC16 RP2,RP3
.org 0x1EC5
    STXI16 [RP0+2],RP2 ; fs.c:402      STXI16 [RP0+2],RP2
.org 0x1EC8
    POP16 RP3 ; fs.c:403      POP16 RP3
.org 0x1ECA
    MOV16 RP1,RP0 ; fs.c:404      MOV16 RP1,RP0
.org 0x1ECC
    POP16 RP0 ; fs.c:405      POP16 RP0
.org 0x1ECE
    PUSH16 RP3 ; fs.c:406      PUSH16 RP3
.org 0x1ED0
    LDXI16 RP2,[RP0+2] ; fs.c:407      LDXI16 RP2,[RP0+2]
.org 0x1ED3
    LDXI16 RP3,[RP1+2] ; fs.c:408      LDXI16 RP3,[RP1+2]
.org 0x1ED6
    CMP16 RP2,RP3 ; fs.c:409      CMP16 RP2,RP3
.org 0x1ED8
    BLO +16 ; fs.c:410      BLO L_35
.org 0x1EDA
    BNE +20 ; fs.c:411      BNE L_36
.org 0x1EDC
    LDXI16 RP2,[RP0+0] ; fs.c:412      LDXI16 RP2,[RP0+0]
.org 0x1EDF
    LDXI16 RP3,[RP1+0] ; fs.c:413      LDXI16 RP3,[RP1+0]
.org 0x1EE2
    CMP16 RP2,RP3 ; fs.c:414      CMP16 RP2,RP3
.org 0x1EE4
    BLO +4 ; fs.c:415      BLO L_35
.org 0x1EE6
    BNE +8 ; fs.c:416      BNE L_36
.org 0x1EE8
    JR +12 ; fs.c:417      JR L_37
.org 0x1EEA
    LDI16 RP0,0x0000 ; fs.c:419      LDI16 RP0,0
.org 0x1EEE
    JR +10 ; fs.c:420      JR L_38
.org 0x1EF0
    LDI16 RP0,0x0001 ; fs.c:422      LDI16 RP0,1
.org 0x1EF4
    JR +4 ; fs.c:423      JR L_38
.org 0x1EF6
    LDI16 RP0,0x0000 ; fs.c:425      LDI16 RP0,0
.org 0x1EFA
    POP16 RP3 ; fs.c:427      POP16 RP3
.org 0x1EFC
    OR R0,R1 ; fs.c:428      OR R0,R1
.org 0x1EFE
    LDI16 RP0,0x0000 ; fs.c:429      LDI16 RP0,0
.org 0x1F02
    BEQ +2 ; fs.c:430      BEQ +2
.org 0x1F04
    INC16 RP0 ; fs.c:431      INC16 RP0
.org 0x1F06
    JR +4 ; fs.c:432      JR L_24
.org 0x1F08
    LDI16 RP0,0x0001 ; fs.c:434      LDI16 RP0,1
.org 0x1F0C
    OR R0,R1 ; fs.c:436      OR R0,R1
.org 0x1F0E
    BEQ +7 ; fs.c:437      BEQ L_21
.org 0x1F10
    LDI16 RP0,0x7201 ; fs.c:439      LDI16 RP0,0x7201
.org 0x1F14
    JMP 0x2733 ; fs.c:440      JMP L_1
.org 0x1F17
    LDI16 RP0,0x0004 ; fs.c:443      LDI16 RP0,4
.org 0x1F1B
    ADD16 RP0,RP3 ; fs.c:444      ADD16 RP0,RP3
.org 0x1F1D
    LDI16 RP1,0x0018 ; fs.c:445      LDI16 RP1,24
.org 0x1F21
    ADD16 RP1,RP3 ; fs.c:446      ADD16 RP1,RP3
.org 0x1F23
    CALL 0x438E ; fs.c:447      CALL __os_copy4
.org 0x1F26
    MOV16 RP0,RP1 ; fs.c:448      MOV16 RP0,RP1
.org 0x1F28
    LDXI16 RP1,[RP0+0] ; fs.c:449      LDXI16 RP1,[RP0+0]
.org 0x1F2B
    PUSH16 RP1 ; fs.c:450      PUSH16 RP1
.org 0x1F2D
    LDXI16 RP1,[RP0+2] ; fs.c:451      LDXI16 RP1,[RP0+2]
.org 0x1F30
    PUSH16 RP1 ; fs.c:452      PUSH16 RP1
.org 0x1F32
    LDI16 RP0,0x8010 ; fs.c:453      LDI16 RP0,c_736563746F72
.org 0x1F36
    PUSH16 RP0 ; fs.c:454      PUSH16 RP0
.org 0x1F38
    CALL 0x2C40 ; fs.c:455      CALL c_726561645F736563746F72
.org 0x1F3B
    ADJSP +6 ; fs.c:456      ADJSP +6
.org 0x1F3D
    STXI16 [RP3+0],RP0 ; fs.c:457      STXI16 [RP3+0],RP0
.org 0x1F40
    LDXI16 RP0,[RP3+0] ; fs.c:458      LDXI16 RP0,[RP3+0]
.org 0x1F43
    OR R0,R1 ; fs.c:459      OR R0,R1
.org 0x1F45
    BEQ +6 ; fs.c:460      BEQ L_39
.org 0x1F47
    LDXI16 RP0,[RP3+0] ; fs.c:462      LDXI16 RP0,[RP3+0]
.org 0x1F4A
    JMP 0x2733 ; fs.c:463      JMP L_1
.org 0x1F4D
    LDI16 RP0,0x8010 ; fs.c:466      LDI16 RP0,c_736563746F72
.org 0x1F51
    LDI16 RP1,0x01FE ; fs.c:467      LDI16 RP1,0x01FE
.org 0x1F55
    ADD16 RP0,RP1 ; fs.c:468      ADD16 RP0,RP1
.org 0x1F57
    PUSH16 RP0 ; fs.c:469      PUSH16 RP0
.org 0x1F59
    CALL 0x291B ; fs.c:470      CALL c_6765743136
.org 0x1F5C
    ADJSP +2 ; fs.c:471      ADJSP +2
.org 0x1F5E
    LDI16 RP1,0xAA55 ; fs.c:472      LDI16 RP1,0xAA55
.org 0x1F62
    CMP16 RP0,RP1 ; fs.c:473      CMP16 RP0,RP1
.org 0x1F64
    BNE +45 ; fs.c:474      BNE L_59
.org 0x1F66
    LDI16 RP0,0x8010 ; fs.c:476      LDI16 RP0,c_736563746F72
.org 0x1F6A
    LDI16 RP1,0x000B ; fs.c:477      LDI16 RP1,0x000B
.org 0x1F6E
    ADD16 RP0,RP1 ; fs.c:478      ADD16 RP0,RP1
.org 0x1F70
    PUSH16 RP0 ; fs.c:479      PUSH16 RP0
.org 0x1F72
    CALL 0x291B ; fs.c:480      CALL c_6765743136
.org 0x1F75
    ADJSP +2 ; fs.c:481      ADJSP +2
.org 0x1F77
    LDI16 RP1,0x0200 ; fs.c:482      LDI16 RP1,0x0200
.org 0x1F7B
    CMP16 RP0,RP1 ; fs.c:483      CMP16 RP0,RP1
.org 0x1F7D
    LDI16 RP0,0x0001 ; fs.c:484      LDI16 RP0,1
.org 0x1F81
    BNE +4 ; fs.c:485      BNE +4
.org 0x1F83
    LDI16 RP0,0x0000 ; fs.c:486      LDI16 RP0,0
.org 0x1F87
    OR R0,R1 ; fs.c:487      OR R0,R1
.org 0x1F89
    LDI16 RP0,0x0000 ; fs.c:488      LDI16 RP0,0
.org 0x1F8D
    BEQ +2 ; fs.c:489      BEQ +2
.org 0x1F8F
    INC16 RP0 ; fs.c:490      INC16 RP0
.org 0x1F91
    JR +4 ; fs.c:491      JR L_60
.org 0x1F93
    LDI16 RP0,0x0001 ; fs.c:493      LDI16 RP0,1
.org 0x1F97
    OR R0,R1 ; fs.c:495      OR R0,R1
.org 0x1F99
    BNE +43 ; fs.c:496      BNE L_57
.org 0x1F9B
    LDI16 RP0,0x8010 ; fs.c:498      LDI16 RP0,c_736563746F72
.org 0x1F9F
    LDI16 RP1,0x000D ; fs.c:499      LDI16 RP1,0x000D
.org 0x1FA3
    ADD16 RP0,RP1 ; fs.c:500      ADD16 RP0,RP1
.org 0x1FA5
    LDX R0,[RP0] ; fs.c:501      LDX R0,[RP0]
.org 0x1FA7
    LDI R1,0x00 ; fs.c:502      LDI R1,0
.org 0x1FAA
    LDI16 RP1,0x0001 ; fs.c:503      LDI16 RP1,0x0001
.org 0x1FAE
    CMP16 RP0,RP1 ; fs.c:504      CMP16 RP0,RP1
.org 0x1FB0
    LDI16 RP0,0x0001 ; fs.c:505      LDI16 RP0,1
.org 0x1FB4
    BNE +4 ; fs.c:506      BNE +4
.org 0x1FB6
    LDI16 RP0,0x0000 ; fs.c:507      LDI16 RP0,0
.org 0x1FBA
    OR R0,R1 ; fs.c:508      OR R0,R1
.org 0x1FBC
    LDI16 RP0,0x0000 ; fs.c:509      LDI16 RP0,0
.org 0x1FC0
    BEQ +2 ; fs.c:510      BEQ +2
.org 0x1FC2
    INC16 RP0 ; fs.c:511      INC16 RP0
.org 0x1FC4
    JR +4 ; fs.c:512      JR L_58
.org 0x1FC6
    LDI16 RP0,0x0001 ; fs.c:514      LDI16 RP0,1
.org 0x1FCA
    OR R0,R1 ; fs.c:516      OR R0,R1
.org 0x1FCC
    BNE +43 ; fs.c:517      BNE L_55
.org 0x1FCE
    LDI16 RP0,0x8010 ; fs.c:519      LDI16 RP0,c_736563746F72
.org 0x1FD2
    LDI16 RP1,0x0010 ; fs.c:520      LDI16 RP1,0x0010
.org 0x1FD6
    ADD16 RP0,RP1 ; fs.c:521      ADD16 RP0,RP1
.org 0x1FD8
    LDX R0,[RP0] ; fs.c:522      LDX R0,[RP0]
.org 0x1FDA
    LDI R1,0x00 ; fs.c:523      LDI R1,0
.org 0x1FDD
    LDI16 RP1,0x0002 ; fs.c:524      LDI16 RP1,0x0002
.org 0x1FE1
    CMP16 RP0,RP1 ; fs.c:525      CMP16 RP0,RP1
.org 0x1FE3
    LDI16 RP0,0x0001 ; fs.c:526      LDI16 RP0,1
.org 0x1FE7
    BNE +4 ; fs.c:527      BNE +4
.org 0x1FE9
    LDI16 RP0,0x0000 ; fs.c:528      LDI16 RP0,0
.org 0x1FED
    OR R0,R1 ; fs.c:529      OR R0,R1
.org 0x1FEF
    LDI16 RP0,0x0000 ; fs.c:530      LDI16 RP0,0
.org 0x1FF3
    BEQ +2 ; fs.c:531      BEQ +2
.org 0x1FF5
    INC16 RP0 ; fs.c:532      INC16 RP0
.org 0x1FF7
    JR +4 ; fs.c:533      JR L_56
.org 0x1FF9
    LDI16 RP0,0x0001 ; fs.c:535      LDI16 RP0,1
.org 0x1FFD
    OR R0,R1 ; fs.c:537      OR R0,R1
.org 0x1FFF
    BNE +29 ; fs.c:538      BNE L_53
.org 0x2001
    LDI16 RP0,0x8010 ; fs.c:540      LDI16 RP0,c_736563746F72
.org 0x2005
    LDI16 RP1,0x0011 ; fs.c:541      LDI16 RP1,0x0011
.org 0x2009
    ADD16 RP0,RP1 ; fs.c:542      ADD16 RP0,RP1
.org 0x200B
    PUSH16 RP0 ; fs.c:543      PUSH16 RP0
.org 0x200D
    CALL 0x291B ; fs.c:544      CALL c_6765743136
.org 0x2010
    ADJSP +2 ; fs.c:545      ADJSP +2
.org 0x2012
    OR R0,R1 ; fs.c:546      OR R0,R1
.org 0x2014
    LDI16 RP0,0x0000 ; fs.c:547      LDI16 RP0,0
.org 0x2018
    BEQ +2 ; fs.c:548      BEQ +2
.org 0x201A
    INC16 RP0 ; fs.c:549      INC16 RP0
.org 0x201C
    JR +4 ; fs.c:550      JR L_54
.org 0x201E
    LDI16 RP0,0x0001 ; fs.c:552      LDI16 RP0,1
.org 0x2022
    OR R0,R1 ; fs.c:554      OR R0,R1
.org 0x2024
    BNE +29 ; fs.c:555      BNE L_51
.org 0x2026
    LDI16 RP0,0x8010 ; fs.c:557      LDI16 RP0,c_736563746F72
.org 0x202A
    LDI16 RP1,0x0013 ; fs.c:558      LDI16 RP1,0x0013
.org 0x202E
    ADD16 RP0,RP1 ; fs.c:559      ADD16 RP0,RP1
.org 0x2030
    PUSH16 RP0 ; fs.c:560      PUSH16 RP0
.org 0x2032
    CALL 0x291B ; fs.c:561      CALL c_6765743136
.org 0x2035
    ADJSP +2 ; fs.c:562      ADJSP +2
.org 0x2037
    OR R0,R1 ; fs.c:563      OR R0,R1
.org 0x2039
    LDI16 RP0,0x0000 ; fs.c:564      LDI16 RP0,0
.org 0x203D
    BEQ +2 ; fs.c:565      BEQ +2
.org 0x203F
    INC16 RP0 ; fs.c:566      INC16 RP0
.org 0x2041
    JR +4 ; fs.c:567      JR L_52
.org 0x2043
    LDI16 RP0,0x0001 ; fs.c:569      LDI16 RP0,1
.org 0x2047
    OR R0,R1 ; fs.c:571      OR R0,R1
.org 0x2049
    BNE +29 ; fs.c:572      BNE L_49
.org 0x204B
    LDI16 RP0,0x8010 ; fs.c:574      LDI16 RP0,c_736563746F72
.org 0x204F
    LDI16 RP1,0x0016 ; fs.c:575      LDI16 RP1,0x0016
.org 0x2053
    ADD16 RP0,RP1 ; fs.c:576      ADD16 RP0,RP1
.org 0x2055
    PUSH16 RP0 ; fs.c:577      PUSH16 RP0
.org 0x2057
    CALL 0x291B ; fs.c:578      CALL c_6765743136
.org 0x205A
    ADJSP +2 ; fs.c:579      ADJSP +2
.org 0x205C
    OR R0,R1 ; fs.c:580      OR R0,R1
.org 0x205E
    LDI16 RP0,0x0000 ; fs.c:581      LDI16 RP0,0
.org 0x2062
    BEQ +2 ; fs.c:582      BEQ +2
.org 0x2064
    INC16 RP0 ; fs.c:583      INC16 RP0
.org 0x2066
    JR +4 ; fs.c:584      JR L_50
.org 0x2068
    LDI16 RP0,0x0001 ; fs.c:586      LDI16 RP0,1
.org 0x206C
    OR R0,R1 ; fs.c:588      OR R0,R1
.org 0x206E
    BNE +29 ; fs.c:589      BNE L_47
.org 0x2070
    LDI16 RP0,0x8010 ; fs.c:591      LDI16 RP0,c_736563746F72
.org 0x2074
    LDI16 RP1,0x002A ; fs.c:592      LDI16 RP1,0x002A
.org 0x2078
    ADD16 RP0,RP1 ; fs.c:593      ADD16 RP0,RP1
.org 0x207A
    PUSH16 RP0 ; fs.c:594      PUSH16 RP0
.org 0x207C
    CALL 0x291B ; fs.c:595      CALL c_6765743136
.org 0x207F
    ADJSP +2 ; fs.c:596      ADJSP +2
.org 0x2081
    OR R0,R1 ; fs.c:597      OR R0,R1
.org 0x2083
    LDI16 RP0,0x0000 ; fs.c:598      LDI16 RP0,0
.org 0x2087
    BEQ +2 ; fs.c:599      BEQ +2
.org 0x2089
    INC16 RP0 ; fs.c:600      INC16 RP0
.org 0x208B
    JR +4 ; fs.c:601      JR L_48
.org 0x208D
    LDI16 RP0,0x0001 ; fs.c:603      LDI16 RP0,1
.org 0x2091
    OR R0,R1 ; fs.c:605      OR R0,R1
.org 0x2093
    BNE +35 ; fs.c:606      BNE L_45
.org 0x2095
    LDI16 RP0,0x8010 ; fs.c:608      LDI16 RP0,c_736563746F72
.org 0x2099
    LDI16 RP1,0x0028 ; fs.c:609      LDI16 RP1,0x0028
.org 0x209D
    ADD16 RP0,RP1 ; fs.c:610      ADD16 RP0,RP1
.org 0x209F
    PUSH16 RP0 ; fs.c:611      PUSH16 RP0
.org 0x20A1
    CALL 0x291B ; fs.c:612      CALL c_6765743136
.org 0x20A4
    ADJSP +2 ; fs.c:613      ADJSP +2
.org 0x20A6
    ANDI R0,0x80 ; fs.c:614      ANDI R0,128
.org 0x20A9
    LDI R1,0x00 ; fs.c:615      LDI R1,0
.org 0x20AC
    OR R0,R1 ; fs.c:616      OR R0,R1
.org 0x20AE
    LDI16 RP0,0x0000 ; fs.c:617      LDI16 RP0,0
.org 0x20B2
    BEQ +2 ; fs.c:618      BEQ +2
.org 0x20B4
    INC16 RP0 ; fs.c:619      INC16 RP0
.org 0x20B6
    JR +4 ; fs.c:620      JR L_46
.org 0x20B8
    LDI16 RP0,0x0001 ; fs.c:622      LDI16 RP0,1
.org 0x20BC
    OR R0,R1 ; fs.c:624      OR R0,R1
.org 0x20BE
    BEQ +3 ; fs.c:625      BEQ +3
.org 0x20C0
    JMP 0x213F ; fs.c:626      JMP L_43
.org 0x20C3
    LDI16 RP0,0x0018 ; fs.c:627      LDI16 RP0,24
.org 0x20C7
    ADD16 RP0,RP3 ; fs.c:628      ADD16 RP0,RP3
.org 0x20C9
    PUSH16 RP0 ; fs.c:629      PUSH16 RP0
.org 0x20CB
    LDI16 RP0,0x8010 ; fs.c:630      LDI16 RP0,c_736563746F72
.org 0x20CF
    LDI16 RP1,0x002C ; fs.c:631      LDI16 RP1,0x002C
.org 0x20D3
    ADD16 RP0,RP1 ; fs.c:632      ADD16 RP0,RP1
.org 0x20D5
    PUSH16 RP0 ; fs.c:633      PUSH16 RP0
.org 0x20D7
    CALL 0x273A ; fs.c:634      CALL c_6765743332
.org 0x20DA
    ADJSP +4 ; fs.c:635      ADJSP +4
.org 0x20DC
    LDI16 RP0,0x0018 ; fs.c:636      LDI16 RP0,24
.org 0x20E0
    ADD16 RP0,RP3 ; fs.c:637      ADD16 RP0,RP3
.org 0x20E2
    PUSH16 RP0 ; fs.c:638      PUSH16 RP0
.org 0x20E4
    LDI16 RP0,0x0002 ; fs.c:639      LDI16 RP0,0x0002
.org 0x20E8
    MOV16 RP2,RP0 ; fs.c:640      MOV16 RP2,RP0
.org 0x20EA
    LDI16 RP0,0x001C ; fs.c:641      LDI16 RP0,28
.org 0x20EE
    ADD16 RP0,RP3 ; fs.c:642      ADD16 RP0,RP3
.org 0x20F0
    STX16 [RP0],RP2 ; fs.c:643      STX16 [RP0],RP2
.org 0x20F2
    LDI16 RP1,0x0000 ; fs.c:644      LDI16 RP1,0
.org 0x20F6
    TEST R5,R5 ; fs.c:645      TEST R5,R5
.org 0x20F8
    BPL +4 ; fs.c:646      BPL +4
.org 0x20FA
    LDI16 RP1,0xFFFF ; fs.c:647      LDI16 RP1,65535
.org 0x20FE
    STXI16 [RP0+2],RP1 ; fs.c:648      STXI16 [RP0+2],RP1
.org 0x2101
    MOV16 RP1,RP0 ; fs.c:649      MOV16 RP1,RP0
.org 0x2103
    POP16 RP0 ; fs.c:650      POP16 RP0
.org 0x2105
    PUSH16 RP3 ; fs.c:651      PUSH16 RP3
.org 0x2107
    LDXI16 RP2,[RP0+2] ; fs.c:652      LDXI16 RP2,[RP0+2]
.org 0x210A
    LDXI16 RP3,[RP1+2] ; fs.c:653      LDXI16 RP3,[RP1+2]
.org 0x210D
    CMP16 RP2,RP3 ; fs.c:654      CMP16 RP2,RP3
.org 0x210F
    BLO +16 ; fs.c:655      BLO L_61
.org 0x2111
    BNE +20 ; fs.c:656      BNE L_62
.org 0x2113
    LDXI16 RP2,[RP0+0] ; fs.c:657      LDXI16 RP2,[RP0+0]
.org 0x2116
    LDXI16 RP3,[RP1+0] ; fs.c:658      LDXI16 RP3,[RP1+0]
.org 0x2119
    CMP16 RP2,RP3 ; fs.c:659      CMP16 RP2,RP3
.org 0x211B
    BLO +4 ; fs.c:660      BLO L_61
.org 0x211D
    BNE +8 ; fs.c:661      BNE L_62
.org 0x211F
    JR +12 ; fs.c:662      JR L_63
.org 0x2121
    LDI16 RP0,0x0001 ; fs.c:664      LDI16 RP0,1
.org 0x2125
    JR +10 ; fs.c:665      JR L_64
.org 0x2127
    LDI16 RP0,0x0001 ; fs.c:667      LDI16 RP0,1
.org 0x212B
    JR +4 ; fs.c:668      JR L_64
.org 0x212D
    LDI16 RP0,0x0000 ; fs.c:670      LDI16 RP0,0
.org 0x2131
    POP16 RP3 ; fs.c:672      POP16 RP3
.org 0x2133
    OR R0,R1 ; fs.c:673      OR R0,R1
.org 0x2135
    LDI16 RP0,0x0000 ; fs.c:674      LDI16 RP0,0
.org 0x2139
    BEQ +2 ; fs.c:675      BEQ +2
.org 0x213B
    INC16 RP0 ; fs.c:676      INC16 RP0
.org 0x213D
    JR +4 ; fs.c:677      JR L_44
.org 0x213F
    LDI16 RP0,0x0001 ; fs.c:679      LDI16 RP0,1
.org 0x2143
    OR R0,R1 ; fs.c:681      OR R0,R1
.org 0x2145
    BEQ +7 ; fs.c:682      BEQ L_41
.org 0x2147
    LDI16 RP0,0x7201 ; fs.c:684      LDI16 RP0,0x7201
.org 0x214B
    JMP 0x2733 ; fs.c:685      JMP L_1
.org 0x214E
    LDI16 RP0,0x8010 ; fs.c:688      LDI16 RP0,c_736563746F72
.org 0x2152
    LDI16 RP1,0x000E ; fs.c:689      LDI16 RP1,0x000E
.org 0x2156
    ADD16 RP0,RP1 ; fs.c:690      ADD16 RP0,RP1
.org 0x2158
    PUSH16 RP0 ; fs.c:691      PUSH16 RP0
.org 0x215A
    CALL 0x291B ; fs.c:692      CALL c_6765743136
.org 0x215D
    ADJSP +2 ; fs.c:693      ADJSP +2
.org 0x215F
    STXI16 [RP3+2],RP0 ; fs.c:694      STXI16 [RP3+2],RP0
.org 0x2162
    LDI16 RP0,0x0018 ; fs.c:695      LDI16 RP0,24
.org 0x2166
    ADD16 RP0,RP3 ; fs.c:696      ADD16 RP0,RP3
.org 0x2168
    PUSH16 RP0 ; fs.c:697      PUSH16 RP0
.org 0x216A
    LDI16 RP0,0x8010 ; fs.c:698      LDI16 RP0,c_736563746F72
.org 0x216E
    LDI16 RP1,0x0024 ; fs.c:699      LDI16 RP1,0x0024
.org 0x2172
    ADD16 RP0,RP1 ; fs.c:700      ADD16 RP0,RP1
.org 0x2174
    PUSH16 RP0 ; fs.c:701      PUSH16 RP0
.org 0x2176
    CALL 0x273A ; fs.c:702      CALL c_6765743332
.org 0x2179
    ADJSP +4 ; fs.c:703      ADJSP +4
.org 0x217B
    LDI16 RP0,0x0018 ; fs.c:704      LDI16 RP0,24
.org 0x217F
    ADD16 RP0,RP3 ; fs.c:705      ADD16 RP0,RP3
.org 0x2181
    LDI16 RP1,0x841D ; fs.c:706      LDI16 RP1,c_6661745F73697A65+0
.org 0x2185
    CALL 0x438E ; fs.c:707      CALL __os_copy4
.org 0x2188
    LDI16 RP0,0x0018 ; fs.c:708      LDI16 RP0,24
.org 0x218C
    ADD16 RP0,RP3 ; fs.c:709      ADD16 RP0,RP3
.org 0x218E
    PUSH16 RP0 ; fs.c:710      PUSH16 RP0
.org 0x2190
    LDI16 RP0,0x8010 ; fs.c:711      LDI16 RP0,c_736563746F72
.org 0x2194
    LDI16 RP1,0x0020 ; fs.c:712      LDI16 RP1,0x0020
.org 0x2198
    ADD16 RP0,RP1 ; fs.c:713      ADD16 RP0,RP1
.org 0x219A
    PUSH16 RP0 ; fs.c:714      PUSH16 RP0
.org 0x219C
    CALL 0x273A ; fs.c:715      CALL c_6765743332
.org 0x219F
    ADJSP +4 ; fs.c:716      ADJSP +4
.org 0x21A1
    LDI16 RP0,0x0018 ; fs.c:717      LDI16 RP0,24
.org 0x21A5
    ADD16 RP0,RP3 ; fs.c:718      ADD16 RP0,RP3
.org 0x21A7
    LDI16 RP1,0x0008 ; fs.c:719      LDI16 RP1,8
.org 0x21AB
    ADD16 RP1,RP3 ; fs.c:720      ADD16 RP1,RP3
.org 0x21AD
    CALL 0x438E ; fs.c:721      CALL __os_copy4
.org 0x21B0
    LDXI16 RP0,[RP3+2] ; fs.c:723      LDXI16 RP0,[RP3+2]
.org 0x21B3
    LDI16 RP1,0x0008 ; fs.c:724      LDI16 RP1,0x0008
.org 0x21B7
    CMP16 RP0,RP1 ; fs.c:725      CMP16 RP0,RP1
.org 0x21B9
    BLO +54 ; fs.c:726      BLO L_71
.org 0x21BB
    LDI16 RP0,0x841D ; fs.c:728      LDI16 RP0,c_6661745F73697A65
.org 0x21BF
    LDI16 RP1,0x0018 ; fs.c:729      LDI16 RP1,24
.org 0x21C3
    ADD16 RP1,RP3 ; fs.c:730      ADD16 RP1,RP3
.org 0x21C5
    CALL 0x438E ; fs.c:731      CALL __os_copy4
.org 0x21C8
    MOV16 RP0,RP1 ; fs.c:732      MOV16 RP0,RP1
.org 0x21CA
    LDI R4,0x00 ; fs.c:733      LDI R4,0
.org 0x21CD
    LDXI16 RP1,[RP0+0] ; fs.c:734      LDXI16 RP1,[RP0+0]
.org 0x21D0
    OR R4,R2 ; fs.c:735      OR R4,R2
.org 0x21D2
    OR R4,R3 ; fs.c:736      OR R4,R3
.org 0x21D4
    LDXI16 RP1,[RP0+2] ; fs.c:737      LDXI16 RP1,[RP0+2]
.org 0x21D7
    OR R4,R2 ; fs.c:738      OR R4,R2
.org 0x21D9
    OR R4,R3 ; fs.c:739      OR R4,R3
.org 0x21DB
    TEST R4,R4 ; fs.c:740      TEST R4,R4
.org 0x21DD
    LDI16 RP0,0x0000 ; fs.c:741      LDI16 RP0,0
.org 0x21E1
    BNE +2 ; fs.c:742      BNE +2
.org 0x21E3
    INC16 RP0 ; fs.c:743      INC16 RP0
.org 0x21E5
    OR R0,R1 ; fs.c:744      OR R0,R1
.org 0x21E7
    LDI16 RP0,0x0000 ; fs.c:745      LDI16 RP0,0
.org 0x21EB
    BEQ +2 ; fs.c:746      BEQ +2
.org 0x21ED
    INC16 RP0 ; fs.c:747      INC16 RP0
.org 0x21EF
    JR +4 ; fs.c:748      JR L_72
.org 0x21F1
    LDI16 RP0,0x0001 ; fs.c:750      LDI16 RP0,1
.org 0x21F5
    OR R0,R1 ; fs.c:752      OR R0,R1
.org 0x21F7
    BNE +100 ; fs.c:753      BNE L_69
.org 0x21F9
    LDI16 RP0,0x841D ; fs.c:755      LDI16 RP0,c_6661745F73697A65
.org 0x21FD
    LDI16 RP1,0x001C ; fs.c:756      LDI16 RP1,28
.org 0x2201
    ADD16 RP1,RP3 ; fs.c:757      ADD16 RP1,RP3
.org 0x2203
    CALL 0x438E ; fs.c:758      CALL __os_copy4
.org 0x2206
    MOV16 RP0,RP1 ; fs.c:759      MOV16 RP0,RP1
.org 0x2208
    PUSH16 RP0 ; fs.c:760      PUSH16 RP0
.org 0x220A
    LDI16 RP0,0x8000 ; fs.c:761      LDI16 RP0,0x8000
.org 0x220E
    MOV16 RP2,RP0 ; fs.c:762      MOV16 RP2,RP0
.org 0x2210
    LDI16 RP0,0x0020 ; fs.c:763      LDI16 RP0,32
.org 0x2214
    ADD16 RP0,RP3 ; fs.c:764      ADD16 RP0,RP3
.org 0x2216
    STX16 [RP0],RP2 ; fs.c:765      STX16 [RP0],RP2
.org 0x2218
    LDI16 RP1,0x0000 ; fs.c:766      LDI16 RP1,0
.org 0x221C
    STXI16 [RP0+2],RP1 ; fs.c:767      STXI16 [RP0+2],RP1
.org 0x221F
    MOV16 RP1,RP0 ; fs.c:768      MOV16 RP1,RP0
.org 0x2221
    POP16 RP0 ; fs.c:769      POP16 RP0
.org 0x2223
    PUSH16 RP3 ; fs.c:770      PUSH16 RP3
.org 0x2225
    LDXI16 RP2,[RP0+2] ; fs.c:771      LDXI16 RP2,[RP0+2]
.org 0x2228
    LDXI16 RP3,[RP1+2] ; fs.c:772      LDXI16 RP3,[RP1+2]
.org 0x222B
    CMP16 RP2,RP3 ; fs.c:773      CMP16 RP2,RP3
.org 0x222D
    BLO +16 ; fs.c:774      BLO L_73
.org 0x222F
    BNE +20 ; fs.c:775      BNE L_74
.org 0x2231
    LDXI16 RP2,[RP0+0] ; fs.c:776      LDXI16 RP2,[RP0+0]
.org 0x2234
    LDXI16 RP3,[RP1+0] ; fs.c:777      LDXI16 RP3,[RP1+0]
.org 0x2237
    CMP16 RP2,RP3 ; fs.c:778      CMP16 RP2,RP3
.org 0x2239
    BLO +4 ; fs.c:779      BLO L_73
.org 0x223B
    BNE +8 ; fs.c:780      BNE L_74
.org 0x223D
    JR +12 ; fs.c:781      JR L_75
.org 0x223F
    LDI16 RP0,0x0000 ; fs.c:783      LDI16 RP0,0
.org 0x2243
    JR +10 ; fs.c:784      JR L_76
.org 0x2245
    LDI16 RP0,0x0001 ; fs.c:786      LDI16 RP0,1
.org 0x2249
    JR +4 ; fs.c:787      JR L_76
.org 0x224B
    LDI16 RP0,0x0000 ; fs.c:789      LDI16 RP0,0
.org 0x224F
    POP16 RP3 ; fs.c:791      POP16 RP3
.org 0x2251
    OR R0,R1 ; fs.c:792      OR R0,R1
.org 0x2253
    LDI16 RP0,0x0000 ; fs.c:793      LDI16 RP0,0
.org 0x2257
    BEQ +2 ; fs.c:794      BEQ +2
.org 0x2259
    INC16 RP0 ; fs.c:795      INC16 RP0
.org 0x225B
    JR +4 ; fs.c:796      JR L_70
.org 0x225D
    LDI16 RP0,0x0001 ; fs.c:798      LDI16 RP0,1
.org 0x2261
    OR R0,R1 ; fs.c:800      OR R0,R1
.org 0x2263
    BNE +98 ; fs.c:801      BNE L_67
.org 0x2265
    LDI16 RP0,0x0008 ; fs.c:803      LDI16 RP0,8
.org 0x2269
    ADD16 RP0,RP3 ; fs.c:804      ADD16 RP0,RP3
.org 0x226B
    LDI16 RP1,0x0024 ; fs.c:805      LDI16 RP1,36
.org 0x226F
    ADD16 RP1,RP3 ; fs.c:806      ADD16 RP1,RP3
.org 0x2271
    CALL 0x438E ; fs.c:807      CALL __os_copy4
.org 0x2274
    MOV16 RP0,RP1 ; fs.c:808      MOV16 RP0,RP1
.org 0x2276
    PUSH16 RP0 ; fs.c:809      PUSH16 RP0
.org 0x2278
    LDI16 RP0,0x0010 ; fs.c:810      LDI16 RP0,16
.org 0x227C
    ADD16 RP0,RP3 ; fs.c:811      ADD16 RP0,RP3
.org 0x227E
    LDI16 RP1,0x0028 ; fs.c:812      LDI16 RP1,40
.org 0x2282
    ADD16 RP1,RP3 ; fs.c:813      ADD16 RP1,RP3
.org 0x2284
    CALL 0x438E ; fs.c:814      CALL __os_copy4
.org 0x2287
    MOV16 RP0,RP1 ; fs.c:815      MOV16 RP0,RP1
.org 0x2289
    MOV16 RP1,RP0 ; fs.c:816      MOV16 RP1,RP0
.org 0x228B
    POP16 RP0 ; fs.c:817      POP16 RP0
.org 0x228D
    PUSH16 RP3 ; fs.c:818      PUSH16 RP3
.org 0x228F
    LDXI16 RP2,[RP0+2] ; fs.c:819      LDXI16 RP2,[RP0+2]
.org 0x2292
    LDXI16 RP3,[RP1+2] ; fs.c:820      LDXI16 RP3,[RP1+2]
.org 0x2295
    CMP16 RP2,RP3 ; fs.c:821      CMP16 RP2,RP3
.org 0x2297
    BLO +16 ; fs.c:822      BLO L_77
.org 0x2299
    BNE +20 ; fs.c:823      BNE L_78
.org 0x229B
    LDXI16 RP2,[RP0+0] ; fs.c:824      LDXI16 RP2,[RP0+0]
.org 0x229E
    LDXI16 RP3,[RP1+0] ; fs.c:825      LDXI16 RP3,[RP1+0]
.org 0x22A1
    CMP16 RP2,RP3 ; fs.c:826      CMP16 RP2,RP3
.org 0x22A3
    BLO +4 ; fs.c:827      BLO L_77
.org 0x22A5
    BNE +8 ; fs.c:828      BNE L_78
.org 0x22A7
    JR +12 ; fs.c:829      JR L_79
.org 0x22A9
    LDI16 RP0,0x0000 ; fs.c:831      LDI16 RP0,0
.org 0x22AD
    JR +10 ; fs.c:832      JR L_80
.org 0x22AF
    LDI16 RP0,0x0001 ; fs.c:834      LDI16 RP0,1
.org 0x22B3
    JR +4 ; fs.c:835      JR L_80
.org 0x22B5
    LDI16 RP0,0x0000 ; fs.c:837      LDI16 RP0,0
.org 0x22B9
    POP16 RP3 ; fs.c:839      POP16 RP3
.org 0x22BB
    OR R0,R1 ; fs.c:840      OR R0,R1
.org 0x22BD
    LDI16 RP0,0x0000 ; fs.c:841      LDI16 RP0,0
.org 0x22C1
    BEQ +2 ; fs.c:842      BEQ +2
.org 0x22C3
    INC16 RP0 ; fs.c:843      INC16 RP0
.org 0x22C5
    JR +4 ; fs.c:844      JR L_68
.org 0x22C7
    LDI16 RP0,0x0001 ; fs.c:846      LDI16 RP0,1
.org 0x22CB
    OR R0,R1 ; fs.c:848      OR R0,R1
.org 0x22CD
    BEQ +7 ; fs.c:849      BEQ L_65
.org 0x22CF
    LDI16 RP0,0x7201 ; fs.c:851      LDI16 RP0,0x7201
.org 0x22D3
    JMP 0x2733 ; fs.c:852      JMP L_1
.org 0x22D6
    LDXI16 RP0,[RP3+2] ; fs.c:855      LDXI16 RP0,[RP3+2]
.org 0x22D9
    MOV16 RP2,RP0 ; fs.c:856      MOV16 RP2,RP0
.org 0x22DB
    LDI16 RP0,0x0018 ; fs.c:857      LDI16 RP0,24
.org 0x22DF
    ADD16 RP0,RP3 ; fs.c:858      ADD16 RP0,RP3
.org 0x22E1
    STX16 [RP0],RP2 ; fs.c:859      STX16 [RP0],RP2
.org 0x22E3
    LDI16 RP1,0x0000 ; fs.c:860      LDI16 RP1,0
.org 0x22E7
    STXI16 [RP0+2],RP1 ; fs.c:861      STXI16 [RP0+2],RP1
.org 0x22EA
    PUSH16 RP0 ; fs.c:862      PUSH16 RP0
.org 0x22EC
    LDI16 RP0,0x841D ; fs.c:863      LDI16 RP0,c_6661745F73697A65
.org 0x22F0
    LDI16 RP1,0x001C ; fs.c:864      LDI16 RP1,28
.org 0x22F4
    ADD16 RP1,RP3 ; fs.c:865      ADD16 RP1,RP3
.org 0x22F6
    CALL 0x438E ; fs.c:866      CALL __os_copy4
.org 0x22F9
    MOV16 RP0,RP1 ; fs.c:867      MOV16 RP0,RP1
.org 0x22FB
    MOV16 RP1,RP0 ; fs.c:868      MOV16 RP1,RP0
.org 0x22FD
    POP16 RP0 ; fs.c:869      POP16 RP0
.org 0x22FF
    PUSH16 RP3 ; fs.c:870      PUSH16 RP3
.org 0x2301
    LDXI16 RP2,[RP0+0] ; fs.c:871      LDXI16 RP2,[RP0+0]
.org 0x2304
    LDXI16 RP3,[RP1+0] ; fs.c:872      LDXI16 RP3,[RP1+0]
.org 0x2307
    ADD16 RP2,RP3 ; fs.c:873      ADD16 RP2,RP3
.org 0x2309
    STXI16 [RP0+0],RP2 ; fs.c:874      STXI16 [RP0+0],RP2
.org 0x230C
    LDXI16 RP2,[RP0+2] ; fs.c:875      LDXI16 RP2,[RP0+2]
.org 0x230F
    LDXI16 RP3,[RP1+2] ; fs.c:876      LDXI16 RP3,[RP1+2]
.org 0x2312
    ADC16 RP2,RP3 ; fs.c:877      ADC16 RP2,RP3
.org 0x2314
    STXI16 [RP0+2],RP2 ; fs.c:878      STXI16 [RP0+2],RP2
.org 0x2317
    POP16 RP3 ; fs.c:879      POP16 RP3
.org 0x2319
    PUSH16 RP0 ; fs.c:880      PUSH16 RP0
.org 0x231B
    LDI16 RP0,0x841D ; fs.c:881      LDI16 RP0,c_6661745F73697A65
.org 0x231F
    LDI16 RP1,0x0020 ; fs.c:882      LDI16 RP1,32
.org 0x2323
    ADD16 RP1,RP3 ; fs.c:883      ADD16 RP1,RP3
.org 0x2325
    CALL 0x438E ; fs.c:884      CALL __os_copy4
.org 0x2328
    MOV16 RP0,RP1 ; fs.c:885      MOV16 RP0,RP1
.org 0x232A
    MOV16 RP1,RP0 ; fs.c:886      MOV16 RP1,RP0
.org 0x232C
    POP16 RP0 ; fs.c:887      POP16 RP0
.org 0x232E
    PUSH16 RP3 ; fs.c:888      PUSH16 RP3
.org 0x2330
    LDXI16 RP2,[RP0+0] ; fs.c:889      LDXI16 RP2,[RP0+0]
.org 0x2333
    LDXI16 RP3,[RP1+0] ; fs.c:890      LDXI16 RP3,[RP1+0]
.org 0x2336
    ADD16 RP2,RP3 ; fs.c:891      ADD16 RP2,RP3
.org 0x2338
    STXI16 [RP0+0],RP2 ; fs.c:892      STXI16 [RP0+0],RP2
.org 0x233B
    LDXI16 RP2,[RP0+2] ; fs.c:893      LDXI16 RP2,[RP0+2]
.org 0x233E
    LDXI16 RP3,[RP1+2] ; fs.c:894      LDXI16 RP3,[RP1+2]
.org 0x2341
    ADC16 RP2,RP3 ; fs.c:895      ADC16 RP2,RP3
.org 0x2343
    STXI16 [RP0+2],RP2 ; fs.c:896      STXI16 [RP0+2],RP2
.org 0x2346
    POP16 RP3 ; fs.c:897      POP16 RP3
.org 0x2348
    LDI16 RP1,0x0014 ; fs.c:898      LDI16 RP1,20
.org 0x234C
    ADD16 RP1,RP3 ; fs.c:899      ADD16 RP1,RP3
.org 0x234E
    CALL 0x438E ; fs.c:900      CALL __os_copy4
.org 0x2351
    LDI16 RP0,0x0008 ; fs.c:902      LDI16 RP0,8
.org 0x2355
    ADD16 RP0,RP3 ; fs.c:903      ADD16 RP0,RP3
.org 0x2357
    LDI16 RP1,0x0018 ; fs.c:904      LDI16 RP1,24
.org 0x235B
    ADD16 RP1,RP3 ; fs.c:905      ADD16 RP1,RP3
.org 0x235D
    CALL 0x438E ; fs.c:906      CALL __os_copy4
.org 0x2360
    MOV16 RP0,RP1 ; fs.c:907      MOV16 RP0,RP1
.org 0x2362
    PUSH16 RP0 ; fs.c:908      PUSH16 RP0
.org 0x2364
    LDI16 RP0,0x0014 ; fs.c:909      LDI16 RP0,20
.org 0x2368
    ADD16 RP0,RP3 ; fs.c:910      ADD16 RP0,RP3
.org 0x236A
    LDI16 RP1,0x001C ; fs.c:911      LDI16 RP1,28
.org 0x236E
    ADD16 RP1,RP3 ; fs.c:912      ADD16 RP1,RP3
.org 0x2370
    CALL 0x438E ; fs.c:913      CALL __os_copy4
.org 0x2373
    MOV16 RP0,RP1 ; fs.c:914      MOV16 RP0,RP1
.org 0x2375
    MOV16 RP1,RP0 ; fs.c:915      MOV16 RP1,RP0
.org 0x2377
    POP16 RP0 ; fs.c:916      POP16 RP0
.org 0x2379
    PUSH16 RP3 ; fs.c:917      PUSH16 RP3
.org 0x237B
    LDXI16 RP2,[RP0+2] ; fs.c:918      LDXI16 RP2,[RP0+2]
.org 0x237E
    LDXI16 RP3,[RP1+2] ; fs.c:919      LDXI16 RP3,[RP1+2]
.org 0x2381
    CMP16 RP2,RP3 ; fs.c:920      CMP16 RP2,RP3
.org 0x2383
    BLO +16 ; fs.c:921      BLO L_87
.org 0x2385
    BNE +20 ; fs.c:922      BNE L_88
.org 0x2387
    LDXI16 RP2,[RP0+0] ; fs.c:923      LDXI16 RP2,[RP0+0]
.org 0x238A
    LDXI16 RP3,[RP1+0] ; fs.c:924      LDXI16 RP3,[RP1+0]
.org 0x238D
    CMP16 RP2,RP3 ; fs.c:925      CMP16 RP2,RP3
.org 0x238F
    BLO +4 ; fs.c:926      BLO L_87
.org 0x2391
    BNE +8 ; fs.c:927      BNE L_88
.org 0x2393
    JR +12 ; fs.c:928      JR L_89
.org 0x2395
    LDI16 RP0,0x0001 ; fs.c:930      LDI16 RP0,1
.org 0x2399
    JR +10 ; fs.c:931      JR L_90
.org 0x239B
    LDI16 RP0,0x0000 ; fs.c:933      LDI16 RP0,0
.org 0x239F
    JR +4 ; fs.c:934      JR L_90
.org 0x23A1
    LDI16 RP0,0x0001 ; fs.c:936      LDI16 RP0,1
.org 0x23A5
    POP16 RP3 ; fs.c:938      POP16 RP3
.org 0x23A7
    OR R0,R1 ; fs.c:939      OR R0,R1
.org 0x23A9
    BEQ +3 ; fs.c:940      BEQ +3
.org 0x23AB
    JMP 0x2445 ; fs.c:941      JMP L_85
.org 0x23AE
    LDI16 RP0,0x0008 ; fs.c:942      LDI16 RP0,8
.org 0x23B2
    ADD16 RP0,RP3 ; fs.c:943      ADD16 RP0,RP3
.org 0x23B4
    LDI16 RP1,0x0020 ; fs.c:944      LDI16 RP1,32
.org 0x23B8
    ADD16 RP1,RP3 ; fs.c:945      ADD16 RP1,RP3
.org 0x23BA
    CALL 0x438E ; fs.c:946      CALL __os_copy4
.org 0x23BD
    MOV16 RP0,RP1 ; fs.c:947      MOV16 RP0,RP1
.org 0x23BF
    PUSH16 RP0 ; fs.c:948      PUSH16 RP0
.org 0x23C1
    LDI16 RP0,0x0014 ; fs.c:949      LDI16 RP0,20
.org 0x23C5
    ADD16 RP0,RP3 ; fs.c:950      ADD16 RP0,RP3
.org 0x23C7
    LDI16 RP1,0x0024 ; fs.c:951      LDI16 RP1,36
.org 0x23CB
    ADD16 RP1,RP3 ; fs.c:952      ADD16 RP1,RP3
.org 0x23CD
    CALL 0x438E ; fs.c:953      CALL __os_copy4
.org 0x23D0
    MOV16 RP0,RP1 ; fs.c:954      MOV16 RP0,RP1
.org 0x23D2
    MOV16 RP1,RP0 ; fs.c:955      MOV16 RP1,RP0
.org 0x23D4
    POP16 RP0 ; fs.c:956      POP16 RP0
.org 0x23D6
    PUSH16 RP3 ; fs.c:957      PUSH16 RP3
.org 0x23D8
    LDXI16 RP2,[RP0+0] ; fs.c:958      LDXI16 RP2,[RP0+0]
.org 0x23DB
    LDXI16 RP3,[RP1+0] ; fs.c:959      LDXI16 RP3,[RP1+0]
.org 0x23DE
    SUB16 RP2,RP3 ; fs.c:960      SUB16 RP2,RP3
.org 0x23E0
    STXI16 [RP0+0],RP2 ; fs.c:961      STXI16 [RP0+0],RP2
.org 0x23E3
    LDXI16 RP2,[RP0+2] ; fs.c:962      LDXI16 RP2,[RP0+2]
.org 0x23E6
    LDXI16 RP3,[RP1+2] ; fs.c:963      LDXI16 RP3,[RP1+2]
.org 0x23E9
    SBC16 RP2,RP3 ; fs.c:964      SBC16 RP2,RP3
.org 0x23EB
    STXI16 [RP0+2],RP2 ; fs.c:965      STXI16 [RP0+2],RP2
.org 0x23EE
    POP16 RP3 ; fs.c:966      POP16 RP3
.org 0x23F0
    PUSH16 RP0 ; fs.c:967      PUSH16 RP0
.org 0x23F2
    LDI16 RP0,0xFFF5 ; fs.c:968      LDI16 RP0,0xFFF5
.org 0x23F6
    MOV16 RP2,RP0 ; fs.c:969      MOV16 RP2,RP0
.org 0x23F8
    LDI16 RP0,0x0028 ; fs.c:970      LDI16 RP0,40
.org 0x23FC
    ADD16 RP0,RP3 ; fs.c:971      ADD16 RP0,RP3
.org 0x23FE
    STX16 [RP0],RP2 ; fs.c:972      STX16 [RP0],RP2
.org 0x2400
    LDI16 RP1,0x0000 ; fs.c:973      LDI16 RP1,0
.org 0x2404
    STXI16 [RP0+2],RP1 ; fs.c:974      STXI16 [RP0+2],RP1
.org 0x2407
    MOV16 RP1,RP0 ; fs.c:975      MOV16 RP1,RP0
.org 0x2409
    POP16 RP0 ; fs.c:976      POP16 RP0
.org 0x240B
    PUSH16 RP3 ; fs.c:977      PUSH16 RP3
.org 0x240D
    LDXI16 RP2,[RP0+2] ; fs.c:978      LDXI16 RP2,[RP0+2]
.org 0x2410
    LDXI16 RP3,[RP1+2] ; fs.c:979      LDXI16 RP3,[RP1+2]
.org 0x2413
    CMP16 RP2,RP3 ; fs.c:980      CMP16 RP2,RP3
.org 0x2415
    BLO +16 ; fs.c:981      BLO L_91
.org 0x2417
    BNE +20 ; fs.c:982      BNE L_92
.org 0x2419
    LDXI16 RP2,[RP0+0] ; fs.c:983      LDXI16 RP2,[RP0+0]
.org 0x241C
    LDXI16 RP3,[RP1+0] ; fs.c:984      LDXI16 RP3,[RP1+0]
.org 0x241F
    CMP16 RP2,RP3 ; fs.c:985      CMP16 RP2,RP3
.org 0x2421
    BLO +4 ; fs.c:986      BLO L_91
.org 0x2423
    BNE +8 ; fs.c:987      BNE L_92
.org 0x2425
    JR +12 ; fs.c:988      JR L_93
.org 0x2427
    LDI16 RP0,0x0001 ; fs.c:990      LDI16 RP0,1
.org 0x242B
    JR +10 ; fs.c:991      JR L_94
.org 0x242D
    LDI16 RP0,0x0000 ; fs.c:993      LDI16 RP0,0
.org 0x2431
    JR +4 ; fs.c:994      JR L_94
.org 0x2433
    LDI16 RP0,0x0000 ; fs.c:996      LDI16 RP0,0
.org 0x2437
    POP16 RP3 ; fs.c:998      POP16 RP3
.org 0x2439
    OR R0,R1 ; fs.c:999      OR R0,R1
.org 0x243B
    LDI16 RP0,0x0000 ; fs.c:1000      LDI16 RP0,0
.org 0x243F
    BEQ +2 ; fs.c:1001      BEQ +2
.org 0x2441
    INC16 RP0 ; fs.c:1002      INC16 RP0
.org 0x2443
    JR +4 ; fs.c:1003      JR L_86
.org 0x2445
    LDI16 RP0,0x0001 ; fs.c:1005      LDI16 RP0,1
.org 0x2449
    OR R0,R1 ; fs.c:1007      OR R0,R1
.org 0x244B
    BEQ +3 ; fs.c:1008      BEQ +3
.org 0x244D
    JMP 0x24E6 ; fs.c:1009      JMP L_83
.org 0x2450
    LDI16 RP0,0x0008 ; fs.c:1010      LDI16 RP0,8
.org 0x2454
    ADD16 RP0,RP3 ; fs.c:1011      ADD16 RP0,RP3
.org 0x2456
    LDI16 RP1,0x002C ; fs.c:1012      LDI16 RP1,44
.org 0x245A
    ADD16 RP1,RP3 ; fs.c:1013      ADD16 RP1,RP3
.org 0x245C
    CALL 0x438E ; fs.c:1014      CALL __os_copy4
.org 0x245F
    MOV16 RP0,RP1 ; fs.c:1015      MOV16 RP0,RP1
.org 0x2461
    PUSH16 RP0 ; fs.c:1016      PUSH16 RP0
.org 0x2463
    LDI16 RP0,0x0014 ; fs.c:1017      LDI16 RP0,20
.org 0x2467
    ADD16 RP0,RP3 ; fs.c:1018      ADD16 RP0,RP3
.org 0x2469
    LDI16 RP1,0x0030 ; fs.c:1019      LDI16 RP1,48
.org 0x246D
    ADD16 RP1,RP3 ; fs.c:1020      ADD16 RP1,RP3
.org 0x246F
    CALL 0x438E ; fs.c:1021      CALL __os_copy4
.org 0x2472
    MOV16 RP0,RP1 ; fs.c:1022      MOV16 RP0,RP1
.org 0x2474
    MOV16 RP1,RP0 ; fs.c:1023      MOV16 RP1,RP0
.org 0x2476
    POP16 RP0 ; fs.c:1024      POP16 RP0
.org 0x2478
    PUSH16 RP3 ; fs.c:1025      PUSH16 RP3
.org 0x247A
    LDXI16 RP2,[RP0+0] ; fs.c:1026      LDXI16 RP2,[RP0+0]
.org 0x247D
    LDXI16 RP3,[RP1+0] ; fs.c:1027      LDXI16 RP3,[RP1+0]
.org 0x2480
    SUB16 RP2,RP3 ; fs.c:1028      SUB16 RP2,RP3
.org 0x2482
    STXI16 [RP0+0],RP2 ; fs.c:1029      STXI16 [RP0+0],RP2
.org 0x2485
    LDXI16 RP2,[RP0+2] ; fs.c:1030      LDXI16 RP2,[RP0+2]
.org 0x2488
    LDXI16 RP3,[RP1+2] ; fs.c:1031      LDXI16 RP3,[RP1+2]
.org 0x248B
    SBC16 RP2,RP3 ; fs.c:1032      SBC16 RP2,RP3
.org 0x248D
    STXI16 [RP0+2],RP2 ; fs.c:1033      STXI16 [RP0+2],RP2
.org 0x2490
    POP16 RP3 ; fs.c:1034      POP16 RP3
.org 0x2492
    PUSH16 RP0 ; fs.c:1035      PUSH16 RP0
.org 0x2494
    LDI16 RP0,0x0034 ; fs.c:1036      LDI16 RP0,52
.org 0x2498
    ADD16 RP0,RP3 ; fs.c:1037      ADD16 RP0,RP3
.org 0x249A
    LDI16 RP1,0x0000 ; fs.c:1038      LDI16 RP1,0x0000
.org 0x249E
    STXI16 [RP0+0],RP1 ; fs.c:1039      STXI16 [RP0+0],RP1
.org 0x24A1
    LDI16 RP1,0x0001 ; fs.c:1040      LDI16 RP1,0x0001
.org 0x24A5
    STXI16 [RP0+2],RP1 ; fs.c:1041      STXI16 [RP0+2],RP1
.org 0x24A8
    MOV16 RP1,RP0 ; fs.c:1042      MOV16 RP1,RP0
.org 0x24AA
    POP16 RP0 ; fs.c:1043      POP16 RP0
.org 0x24AC
    PUSH16 RP3 ; fs.c:1044      PUSH16 RP3
.org 0x24AE
    LDXI16 RP2,[RP0+2] ; fs.c:1045      LDXI16 RP2,[RP0+2]
.org 0x24B1
    LDXI16 RP3,[RP1+2] ; fs.c:1046      LDXI16 RP3,[RP1+2]
.org 0x24B4
    CMP16 RP2,RP3 ; fs.c:1047      CMP16 RP2,RP3
.org 0x24B6
    BLO +16 ; fs.c:1048      BLO L_95
.org 0x24B8
    BNE +20 ; fs.c:1049      BNE L_96
.org 0x24BA
    LDXI16 RP2,[RP0+0] ; fs.c:1050      LDXI16 RP2,[RP0+0]
.org 0x24BD
    LDXI16 RP3,[RP1+0] ; fs.c:1051      LDXI16 RP3,[RP1+0]
.org 0x24C0
    CMP16 RP2,RP3 ; fs.c:1052      CMP16 RP2,RP3
.org 0x24C2
    BLO +4 ; fs.c:1053      BLO L_95
.org 0x24C4
    BNE +8 ; fs.c:1054      BNE L_96
.org 0x24C6
    JR +12 ; fs.c:1055      JR L_97
.org 0x24C8
    LDI16 RP0,0x0000 ; fs.c:1057      LDI16 RP0,0
.org 0x24CC
    JR +10 ; fs.c:1058      JR L_98
.org 0x24CE
    LDI16 RP0,0x0001 ; fs.c:1060      LDI16 RP0,1
.org 0x24D2
    JR +4 ; fs.c:1061      JR L_98
.org 0x24D4
    LDI16 RP0,0x0000 ; fs.c:1063      LDI16 RP0,0
.org 0x24D8
    POP16 RP3 ; fs.c:1065      POP16 RP3
.org 0x24DA
    OR R0,R1 ; fs.c:1066      OR R0,R1
.org 0x24DC
    LDI16 RP0,0x0000 ; fs.c:1067      LDI16 RP0,0
.org 0x24E0
    BEQ +2 ; fs.c:1068      BEQ +2
.org 0x24E2
    INC16 RP0 ; fs.c:1069      INC16 RP0
.org 0x24E4
    JR +4 ; fs.c:1070      JR L_84
.org 0x24E6
    LDI16 RP0,0x0001 ; fs.c:1072      LDI16 RP0,1
.org 0x24EA
    OR R0,R1 ; fs.c:1074      OR R0,R1
.org 0x24EC
    BEQ +7 ; fs.c:1075      BEQ L_81
.org 0x24EE
    LDI16 RP0,0x7201 ; fs.c:1077      LDI16 RP0,0x7201
.org 0x24F2
    JMP 0x2733 ; fs.c:1078      JMP L_1
.org 0x24F5
    LDI16 RP0,0x0008 ; fs.c:1081      LDI16 RP0,8
.org 0x24F9
    ADD16 RP0,RP3 ; fs.c:1082      ADD16 RP0,RP3
.org 0x24FB
    LDI16 RP1,0x0018 ; fs.c:1083      LDI16 RP1,24
.org 0x24FF
    ADD16 RP1,RP3 ; fs.c:1084      ADD16 RP1,RP3
.org 0x2501
    CALL 0x438E ; fs.c:1085      CALL __os_copy4
.org 0x2504
    MOV16 RP0,RP1 ; fs.c:1086      MOV16 RP0,RP1
.org 0x2506
    PUSH16 RP0 ; fs.c:1087      PUSH16 RP0
.org 0x2508
    LDI16 RP0,0x0014 ; fs.c:1088      LDI16 RP0,20
.org 0x250C
    ADD16 RP0,RP3 ; fs.c:1089      ADD16 RP0,RP3
.org 0x250E
    LDI16 RP1,0x001C ; fs.c:1090      LDI16 RP1,28
.org 0x2512
    ADD16 RP1,RP3 ; fs.c:1091      ADD16 RP1,RP3
.org 0x2514
    CALL 0x438E ; fs.c:1092      CALL __os_copy4
.org 0x2517
    MOV16 RP0,RP1 ; fs.c:1093      MOV16 RP0,RP1
.org 0x2519
    MOV16 RP1,RP0 ; fs.c:1094      MOV16 RP1,RP0
.org 0x251B
    POP16 RP0 ; fs.c:1095      POP16 RP0
.org 0x251D
    PUSH16 RP3 ; fs.c:1096      PUSH16 RP3
.org 0x251F
    LDXI16 RP2,[RP0+0] ; fs.c:1097      LDXI16 RP2,[RP0+0]
.org 0x2522
    LDXI16 RP3,[RP1+0] ; fs.c:1098      LDXI16 RP3,[RP1+0]
.org 0x2525
    SUB16 RP2,RP3 ; fs.c:1099      SUB16 RP2,RP3
.org 0x2527
    STXI16 [RP0+0],RP2 ; fs.c:1100      STXI16 [RP0+0],RP2
.org 0x252A
    LDXI16 RP2,[RP0+2] ; fs.c:1101      LDXI16 RP2,[RP0+2]
.org 0x252D
    LDXI16 RP3,[RP1+2] ; fs.c:1102      LDXI16 RP3,[RP1+2]
.org 0x2530
    SBC16 RP2,RP3 ; fs.c:1103      SBC16 RP2,RP3
.org 0x2532
    STXI16 [RP0+2],RP2 ; fs.c:1104      STXI16 [RP0+2],RP2
.org 0x2535
    POP16 RP3 ; fs.c:1105      POP16 RP3
.org 0x2537
    LDI16 RP2,0x0001 ; fs.c:1106      LDI16 RP2,1
.org 0x253B
    LDXI16 RP1,[RP0+0] ; fs.c:1107      LDXI16 RP1,[RP0+0]
.org 0x253E
    ADD16 RP1,RP2 ; fs.c:1108      ADD16 RP1,RP2
.org 0x2540
    STXI16 [RP0+0],RP1 ; fs.c:1109      STXI16 [RP0+0],RP1
.org 0x2543
    LDI16 RP2,0x0000 ; fs.c:1110      LDI16 RP2,0
.org 0x2547
    LDXI16 RP1,[RP0+2] ; fs.c:1111      LDXI16 RP1,[RP0+2]
.org 0x254A
    ADC16 RP1,RP2 ; fs.c:1112      ADC16 RP1,RP2
.org 0x254C
    STXI16 [RP0+2],RP1 ; fs.c:1113      STXI16 [RP0+2],RP1
.org 0x254F
    LDI16 RP1,0x8411 ; fs.c:1114      LDI16 RP1,c_6C6173745F636C7573746572+0
.org 0x2553
    CALL 0x438E ; fs.c:1115      CALL __os_copy4
.org 0x2556
    LDI16 RP0,0x841D ; fs.c:1117      LDI16 RP0,c_6661745F73697A65
.org 0x255A
    LDI16 RP1,0x0018 ; fs.c:1118      LDI16 RP1,24
.org 0x255E
    ADD16 RP1,RP3 ; fs.c:1119      ADD16 RP1,RP3
.org 0x2560
    CALL 0x438E ; fs.c:1120      CALL __os_copy4
.org 0x2563
    MOV16 RP0,RP1 ; fs.c:1121      MOV16 RP0,RP1
.org 0x2565
    LDI R2,0x07 ; fs.c:1122      LDI R2,7
.org 0x2568
    ANDI R2,0x1F ; fs.c:1123      ANDI R2,31
.org 0x256B
    BEQ +36 ; fs.c:1124      BEQ L_102
.org 0x256D
    LDXI R4,[RP0+0] ; fs.c:1126      LDXI R4,[RP0+0]
.org 0x2570
    SHL R4 ; fs.c:1127      SHL R4
.org 0x2572
    STXI [RP0+0],R4 ; fs.c:1128      STXI [RP0+0],R4
.org 0x2575
    LDXI R4,[RP0+1] ; fs.c:1129      LDXI R4,[RP0+1]
.org 0x2578
    RCL R4 ; fs.c:1130      RCL R4
.org 0x257A
    STXI [RP0+1],R4 ; fs.c:1131      STXI [RP0+1],R4
.org 0x257D
    LDXI R4,[RP0+2] ; fs.c:1132      LDXI R4,[RP0+2]
.org 0x2580
    RCL R4 ; fs.c:1133      RCL R4
.org 0x2582
    STXI [RP0+2],R4 ; fs.c:1134      STXI [RP0+2],R4
.org 0x2585
    LDXI R4,[RP0+3] ; fs.c:1135      LDXI R4,[RP0+3]
.org 0x2588
    RCL R4 ; fs.c:1136      RCL R4
.org 0x258A
    STXI [RP0+3],R4 ; fs.c:1137      STXI [RP0+3],R4
.org 0x258D
    DEC R2 ; fs.c:1138      DEC R2
.org 0x258F
    BNE -36 ; fs.c:1139      BNE L_101
.org 0x2591
    PUSH16 RP0 ; fs.c:1141      PUSH16 RP0
.org 0x2593
    LDI16 RP0,0x8411 ; fs.c:1142      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x2597
    LDI16 RP1,0x001C ; fs.c:1143      LDI16 RP1,28
.org 0x259B
    ADD16 RP1,RP3 ; fs.c:1144      ADD16 RP1,RP3
.org 0x259D
    CALL 0x438E ; fs.c:1145      CALL __os_copy4
.org 0x25A0
    MOV16 RP0,RP1 ; fs.c:1146      MOV16 RP0,RP1
.org 0x25A2
    MOV16 RP1,RP0 ; fs.c:1147      MOV16 RP1,RP0
.org 0x25A4
    POP16 RP0 ; fs.c:1148      POP16 RP0
.org 0x25A6
    PUSH16 RP3 ; fs.c:1149      PUSH16 RP3
.org 0x25A8
    LDXI16 RP2,[RP0+2] ; fs.c:1150      LDXI16 RP2,[RP0+2]
.org 0x25AB
    LDXI16 RP3,[RP1+2] ; fs.c:1151      LDXI16 RP3,[RP1+2]
.org 0x25AE
    CMP16 RP2,RP3 ; fs.c:1152      CMP16 RP2,RP3
.org 0x25B0
    BLO +16 ; fs.c:1153      BLO L_103
.org 0x25B2
    BNE +20 ; fs.c:1154      BNE L_104
.org 0x25B4
    LDXI16 RP2,[RP0+0] ; fs.c:1155      LDXI16 RP2,[RP0+0]
.org 0x25B7
    LDXI16 RP3,[RP1+0] ; fs.c:1156      LDXI16 RP3,[RP1+0]
.org 0x25BA
    CMP16 RP2,RP3 ; fs.c:1157      CMP16 RP2,RP3
.org 0x25BC
    BLO +4 ; fs.c:1158      BLO L_103
.org 0x25BE
    BNE +8 ; fs.c:1159      BNE L_104
.org 0x25C0
    JR +12 ; fs.c:1160      JR L_105
.org 0x25C2
    LDI16 RP0,0x0001 ; fs.c:1162      LDI16 RP0,1
.org 0x25C6
    JR +10 ; fs.c:1163      JR L_106
.org 0x25C8
    LDI16 RP0,0x0000 ; fs.c:1165      LDI16 RP0,0
.org 0x25CC
    JR +4 ; fs.c:1166      JR L_106
.org 0x25CE
    LDI16 RP0,0x0001 ; fs.c:1168      LDI16 RP0,1
.org 0x25D2
    POP16 RP3 ; fs.c:1170      POP16 RP3
.org 0x25D4
    OR R0,R1 ; fs.c:1171      OR R0,R1
.org 0x25D6
    BEQ +7 ; fs.c:1172      BEQ L_99
.org 0x25D8
    LDI16 RP0,0x7201 ; fs.c:1174      LDI16 RP0,0x7201
.org 0x25DC
    JMP 0x2733 ; fs.c:1175      JMP L_1
.org 0x25DF
    LDI16 RP0,0x8010 ; fs.c:1178      LDI16 RP0,c_736563746F72
.org 0x25E3
    LDI16 RP1,0x0030 ; fs.c:1179      LDI16 RP1,0x0030
.org 0x25E7
    ADD16 RP0,RP1 ; fs.c:1180      ADD16 RP0,RP1
.org 0x25E9
    PUSH16 RP0 ; fs.c:1181      PUSH16 RP0
.org 0x25EB
    CALL 0x291B ; fs.c:1182      CALL c_6765743136
.org 0x25EE
    ADJSP +2 ; fs.c:1183      ADJSP +2
.org 0x25F0
    LDI16 RP1,0x0001 ; fs.c:1184      LDI16 RP1,0x0001
.org 0x25F4
    CMP16 RP0,RP1 ; fs.c:1185      CMP16 RP0,RP1
.org 0x25F6
    BNE +45 ; fs.c:1186      BNE L_109
.org 0x25F8
    LDI16 RP0,0x8010 ; fs.c:1188      LDI16 RP0,c_736563746F72
.org 0x25FC
    LDI16 RP1,0x0032 ; fs.c:1189      LDI16 RP1,0x0032
.org 0x2600
    ADD16 RP0,RP1 ; fs.c:1190      ADD16 RP0,RP1
.org 0x2602
    PUSH16 RP0 ; fs.c:1191      PUSH16 RP0
.org 0x2604
    CALL 0x291B ; fs.c:1192      CALL c_6765743136
.org 0x2607
    ADJSP +2 ; fs.c:1193      ADJSP +2
.org 0x2609
    LDI16 RP1,0x0006 ; fs.c:1194      LDI16 RP1,0x0006
.org 0x260D
    CMP16 RP0,RP1 ; fs.c:1195      CMP16 RP0,RP1
.org 0x260F
    LDI16 RP0,0x0001 ; fs.c:1196      LDI16 RP0,1
.org 0x2613
    BNE +4 ; fs.c:1197      BNE +4
.org 0x2615
    LDI16 RP0,0x0000 ; fs.c:1198      LDI16 RP0,0
.org 0x2619
    OR R0,R1 ; fs.c:1199      OR R0,R1
.org 0x261B
    LDI16 RP0,0x0000 ; fs.c:1200      LDI16 RP0,0
.org 0x261F
    BEQ +2 ; fs.c:1201      BEQ +2
.org 0x2621
    INC16 RP0 ; fs.c:1202      INC16 RP0
.org 0x2623
    JR +4 ; fs.c:1203      JR L_110
.org 0x2625
    LDI16 RP0,0x0001 ; fs.c:1205      LDI16 RP0,1
.org 0x2629
    OR R0,R1 ; fs.c:1207      OR R0,R1
.org 0x262B
    BEQ +7 ; fs.c:1208      BEQ L_107
.org 0x262D
    LDI16 RP0,0x7201 ; fs.c:1210      LDI16 RP0,0x7201
.org 0x2631
    JMP 0x2733 ; fs.c:1211      JMP L_1
.org 0x2634
    LDI16 RP0,0x0004 ; fs.c:1214      LDI16 RP0,4
.org 0x2638
    ADD16 RP0,RP3 ; fs.c:1215      ADD16 RP0,RP3
.org 0x263A
    LDI16 RP1,0x0018 ; fs.c:1216      LDI16 RP1,24
.org 0x263E
    ADD16 RP1,RP3 ; fs.c:1217      ADD16 RP1,RP3
.org 0x2640
    CALL 0x438E ; fs.c:1218      CALL __os_copy4
.org 0x2643
    MOV16 RP0,RP1 ; fs.c:1219      MOV16 RP0,RP1
.org 0x2645
    PUSH16 RP0 ; fs.c:1220      PUSH16 RP0
.org 0x2647
    LDXI16 RP0,[RP3+2] ; fs.c:1221      LDXI16 RP0,[RP3+2]
.org 0x264A
    MOV16 RP2,RP0 ; fs.c:1222      MOV16 RP2,RP0
.org 0x264C
    LDI16 RP0,0x001C ; fs.c:1223      LDI16 RP0,28
.org 0x2650
    ADD16 RP0,RP3 ; fs.c:1224      ADD16 RP0,RP3
.org 0x2652
    STX16 [RP0],RP2 ; fs.c:1225      STX16 [RP0],RP2
.org 0x2654
    LDI16 RP1,0x0000 ; fs.c:1226      LDI16 RP1,0
.org 0x2658
    STXI16 [RP0+2],RP1 ; fs.c:1227      STXI16 [RP0+2],RP1
.org 0x265B
    MOV16 RP1,RP0 ; fs.c:1228      MOV16 RP1,RP0
.org 0x265D
    POP16 RP0 ; fs.c:1229      POP16 RP0
.org 0x265F
    PUSH16 RP3 ; fs.c:1230      PUSH16 RP3
.org 0x2661
    LDXI16 RP2,[RP0+0] ; fs.c:1231      LDXI16 RP2,[RP0+0]
.org 0x2664
    LDXI16 RP3,[RP1+0] ; fs.c:1232      LDXI16 RP3,[RP1+0]
.org 0x2667
    ADD16 RP2,RP3 ; fs.c:1233      ADD16 RP2,RP3
.org 0x2669
    STXI16 [RP0+0],RP2 ; fs.c:1234      STXI16 [RP0+0],RP2
.org 0x266C
    LDXI16 RP2,[RP0+2] ; fs.c:1235      LDXI16 RP2,[RP0+2]
.org 0x266F
    LDXI16 RP3,[RP1+2] ; fs.c:1236      LDXI16 RP3,[RP1+2]
.org 0x2672
    ADC16 RP2,RP3 ; fs.c:1237      ADC16 RP2,RP3
.org 0x2674
    STXI16 [RP0+2],RP2 ; fs.c:1238      STXI16 [RP0+2],RP2
.org 0x2677
    POP16 RP3 ; fs.c:1239      POP16 RP3
.org 0x2679
    LDI16 RP1,0x8419 ; fs.c:1240      LDI16 RP1,c_6661745F7374617274+0
.org 0x267D
    CALL 0x438E ; fs.c:1241      CALL __os_copy4
.org 0x2680
    LDI16 RP0,0x0004 ; fs.c:1242      LDI16 RP0,4
.org 0x2684
    ADD16 RP0,RP3 ; fs.c:1243      ADD16 RP0,RP3
.org 0x2686
    LDI16 RP1,0x0018 ; fs.c:1244      LDI16 RP1,24
.org 0x268A
    ADD16 RP1,RP3 ; fs.c:1245      ADD16 RP1,RP3
.org 0x268C
    CALL 0x438E ; fs.c:1246      CALL __os_copy4
.org 0x268F
    MOV16 RP0,RP1 ; fs.c:1247      MOV16 RP0,RP1
.org 0x2691
    PUSH16 RP0 ; fs.c:1248      PUSH16 RP0
.org 0x2693
    LDI16 RP0,0x0014 ; fs.c:1249      LDI16 RP0,20
.org 0x2697
    ADD16 RP0,RP3 ; fs.c:1250      ADD16 RP0,RP3
.org 0x2699
    LDI16 RP1,0x001C ; fs.c:1251      LDI16 RP1,28
.org 0x269D
    ADD16 RP1,RP3 ; fs.c:1252      ADD16 RP1,RP3
.org 0x269F
    CALL 0x438E ; fs.c:1253      CALL __os_copy4
.org 0x26A2
    MOV16 RP0,RP1 ; fs.c:1254      MOV16 RP0,RP1
.org 0x26A4
    MOV16 RP1,RP0 ; fs.c:1255      MOV16 RP1,RP0
.org 0x26A6
    POP16 RP0 ; fs.c:1256      POP16 RP0
.org 0x26A8
    PUSH16 RP3 ; fs.c:1257      PUSH16 RP3
.org 0x26AA
    LDXI16 RP2,[RP0+0] ; fs.c:1258      LDXI16 RP2,[RP0+0]
.org 0x26AD
    LDXI16 RP3,[RP1+0] ; fs.c:1259      LDXI16 RP3,[RP1+0]
.org 0x26B0
    ADD16 RP2,RP3 ; fs.c:1260      ADD16 RP2,RP3
.org 0x26B2
    STXI16 [RP0+0],RP2 ; fs.c:1261      STXI16 [RP0+0],RP2
.org 0x26B5
    LDXI16 RP2,[RP0+2] ; fs.c:1262      LDXI16 RP2,[RP0+2]
.org 0x26B8
    LDXI16 RP3,[RP1+2] ; fs.c:1263      LDXI16 RP3,[RP1+2]
.org 0x26BB
    ADC16 RP2,RP3 ; fs.c:1264      ADC16 RP2,RP3
.org 0x26BD
    STXI16 [RP0+2],RP2 ; fs.c:1265      STXI16 [RP0+2],RP2
.org 0x26C0
    POP16 RP3 ; fs.c:1266      POP16 RP3
.org 0x26C2
    LDI16 RP1,0x8415 ; fs.c:1267      LDI16 RP1,c_646174615F7374617274+0
.org 0x26C6
    CALL 0x438E ; fs.c:1268      CALL __os_copy4
.org 0x26C9
    LDI16 RP0,0x0004 ; fs.c:1269      LDI16 RP0,4
.org 0x26CD
    ADD16 RP0,RP3 ; fs.c:1270      ADD16 RP0,RP3
.org 0x26CF
    LDI16 RP1,0x0018 ; fs.c:1271      LDI16 RP1,24
.org 0x26D3
    ADD16 RP1,RP3 ; fs.c:1272      ADD16 RP1,RP3
.org 0x26D5
    CALL 0x438E ; fs.c:1273      CALL __os_copy4
.org 0x26D8
    MOV16 RP0,RP1 ; fs.c:1274      MOV16 RP0,RP1
.org 0x26DA
    LDI16 RP2,0x0001 ; fs.c:1275      LDI16 RP2,1
.org 0x26DE
    LDXI16 RP1,[RP0+0] ; fs.c:1276      LDXI16 RP1,[RP0+0]
.org 0x26E1
    ADD16 RP1,RP2 ; fs.c:1277      ADD16 RP1,RP2
.org 0x26E3
    STXI16 [RP0+0],RP1 ; fs.c:1278      STXI16 [RP0+0],RP1
.org 0x26E6
    LDI16 RP2,0x0000 ; fs.c:1279      LDI16 RP2,0
.org 0x26EA
    LDXI16 RP1,[RP0+2] ; fs.c:1280      LDXI16 RP1,[RP0+2]
.org 0x26ED
    ADC16 RP1,RP2 ; fs.c:1281      ADC16 RP1,RP2
.org 0x26EF
    STXI16 [RP0+2],RP1 ; fs.c:1282      STXI16 [RP0+2],RP1
.org 0x26F2
    LDI16 RP1,0x8425 ; fs.c:1283      LDI16 RP1,g_info_lba_1045+0
.org 0x26F6
    CALL 0x438E ; fs.c:1284      CALL __os_copy4
.org 0x26F9
    LDI16 RP0,0x0004 ; fs.c:1285      LDI16 RP0,4
.org 0x26FD
    ADD16 RP0,RP3 ; fs.c:1286      ADD16 RP0,RP3
.org 0x26FF
    LDI16 RP1,0x0018 ; fs.c:1287      LDI16 RP1,24
.org 0x2703
    ADD16 RP1,RP3 ; fs.c:1288      ADD16 RP1,RP3
.org 0x2705
    CALL 0x438E ; fs.c:1289      CALL __os_copy4
.org 0x2708
    MOV16 RP0,RP1 ; fs.c:1290      MOV16 RP0,RP1
.org 0x270A
    LDI16 RP2,0x0007 ; fs.c:1291      LDI16 RP2,7
.org 0x270E
    LDXI16 RP1,[RP0+0] ; fs.c:1292      LDXI16 RP1,[RP0+0]
.org 0x2711
    ADD16 RP1,RP2 ; fs.c:1293      ADD16 RP1,RP2
.org 0x2713
    STXI16 [RP0+0],RP1 ; fs.c:1294      STXI16 [RP0+0],RP1
.org 0x2716
    LDI16 RP2,0x0000 ; fs.c:1295      LDI16 RP2,0
.org 0x271A
    LDXI16 RP1,[RP0+2] ; fs.c:1296      LDXI16 RP1,[RP0+2]
.org 0x271D
    ADC16 RP1,RP2 ; fs.c:1297      ADC16 RP1,RP2
.org 0x271F
    STXI16 [RP0+2],RP1 ; fs.c:1298      STXI16 [RP0+2],RP1
.org 0x2722
    LDI16 RP1,0x8429 ; fs.c:1299      LDI16 RP1,g_backup_info_1049+0
.org 0x2726
    CALL 0x438E ; fs.c:1300      CALL __os_copy4
.org 0x2729
    LDI16 RP0,0x0000 ; fs.c:1302      LDI16 RP0,0x0000
.org 0x272D
    JR +4 ; fs.c:1303      JR L_1
.org 0x272F
    LDI16 RP0,0x0000 ; fs.c:1305      LDI16 RP0,0
.org 0x2733
    LDI16 RP1,0x0038 ; fs.c:1307      LDI16 RP1,56
.org 0x2737
    ADD16 RP3,RP1 ; fs.c:1308      ADD16 RP3,RP1
.org 0x2739
    RET ; fs.c:1309      RET
.org 0x273A
    LDI16 RP1,0x0010 ; fs.c:1313      LDI16 RP1,16
.org 0x273E
    SUB16 RP3,RP1 ; fs.c:1314      SUB16 RP3,RP1
.org 0x2740
    LDI16 RP1,0xA000 ; fs.c:1315      LDI16 RP1,0xA000
.org 0x2744
    CMP16 RP3,RP1 ; fs.c:1316      CMP16 RP3,RP1
.org 0x2746
    BHS +3 ; fs.c:1317      BHS +3
.org 0x2748
    JMP 0x438B ; fs.c:1318      JMP __frame_fault
.org 0x274B
    LDS16 RP0,[SP+2] ; fs.c:1319      LDS16 RP0,[SP+2]
.org 0x274E
    STXI16 [RP3+0],RP0 ; fs.c:1320      STXI16 [RP3+0],RP0
.org 0x2751
    LDXI16 RP0,[RP3+0] ; fs.c:1323      LDXI16 RP0,[RP3+0]
.org 0x2754
    PUSH16 RP0 ; fs.c:1324      PUSH16 RP0
.org 0x2756
    CALL 0x291B ; fs.c:1325      CALL c_6765743136
.org 0x2759
    ADJSP +2 ; fs.c:1326      ADJSP +2
.org 0x275B
    MOV16 RP2,RP0 ; fs.c:1327      MOV16 RP2,RP0
.org 0x275D
    LDI16 RP0,0x0008 ; fs.c:1328      LDI16 RP0,8
.org 0x2761
    ADD16 RP0,RP3 ; fs.c:1329      ADD16 RP0,RP3
.org 0x2763
    STX16 [RP0],RP2 ; fs.c:1330      STX16 [RP0],RP2
.org 0x2765
    LDI16 RP1,0x0000 ; fs.c:1331      LDI16 RP1,0
.org 0x2769
    STXI16 [RP0+2],RP1 ; fs.c:1332      STXI16 [RP0+2],RP1
.org 0x276C
    PUSH16 RP0 ; fs.c:1333      PUSH16 RP0
.org 0x276E
    LDXI16 RP0,[RP3+0] ; fs.c:1334      LDXI16 RP0,[RP3+0]
.org 0x2771
    INC16 RP0 ; fs.c:1335      INC16 RP0
.org 0x2773
    INC16 RP0 ; fs.c:1336      INC16 RP0
.org 0x2775
    PUSH16 RP0 ; fs.c:1337      PUSH16 RP0
.org 0x2777
    CALL 0x291B ; fs.c:1338      CALL c_6765743136
.org 0x277A
    ADJSP +2 ; fs.c:1339      ADJSP +2
.org 0x277C
    MOV16 RP2,RP0 ; fs.c:1340      MOV16 RP2,RP0
.org 0x277E
    LDI16 RP0,0x000C ; fs.c:1341      LDI16 RP0,12
.org 0x2782
    ADD16 RP0,RP3 ; fs.c:1342      ADD16 RP0,RP3
.org 0x2784
    STX16 [RP0],RP2 ; fs.c:1343      STX16 [RP0],RP2
.org 0x2786
    LDI16 RP1,0x0000 ; fs.c:1344      LDI16 RP1,0
.org 0x278A
    STXI16 [RP0+2],RP1 ; fs.c:1345      STXI16 [RP0+2],RP1
.org 0x278D
    LDI R5,0x00 ; fs.c:1346      LDI R5,0
.org 0x2790
    LDXI R4,[RP0+1] ; fs.c:1347      LDXI R4,[RP0+1]
.org 0x2793
    STXI [RP0+3],R4 ; fs.c:1348      STXI [RP0+3],R4
.org 0x2796
    LDXI R4,[RP0+0] ; fs.c:1349      LDXI R4,[RP0+0]
.org 0x2799
    STXI [RP0+2],R4 ; fs.c:1350      STXI [RP0+2],R4
.org 0x279C
    STXI [RP0+1],R5 ; fs.c:1351      STXI [RP0+1],R5
.org 0x279F
    STXI [RP0+0],R5 ; fs.c:1352      STXI [RP0+0],R5
.org 0x27A2
    MOV16 RP1,RP0 ; fs.c:1353      MOV16 RP1,RP0
.org 0x27A4
    POP16 RP0 ; fs.c:1354      POP16 RP0
.org 0x27A6
    PUSH16 RP3 ; fs.c:1355      PUSH16 RP3
.org 0x27A8
    LDXI16 RP2,[RP0+0] ; fs.c:1356      LDXI16 RP2,[RP0+0]
.org 0x27AB
    LDXI16 RP3,[RP1+0] ; fs.c:1357      LDXI16 RP3,[RP1+0]
.org 0x27AE
    OR R4,R6 ; fs.c:1358      OR R4,R6
.org 0x27B0
    OR R5,R7 ; fs.c:1359      OR R5,R7
.org 0x27B2
    STXI16 [RP0+0],RP2 ; fs.c:1360      STXI16 [RP0+0],RP2
.org 0x27B5
    LDXI16 RP2,[RP0+2] ; fs.c:1361      LDXI16 RP2,[RP0+2]
.org 0x27B8
    LDXI16 RP3,[RP1+2] ; fs.c:1362      LDXI16 RP3,[RP1+2]
.org 0x27BB
    OR R4,R6 ; fs.c:1363      OR R4,R6
.org 0x27BD
    OR R5,R7 ; fs.c:1364      OR R5,R7
.org 0x27BF
    STXI16 [RP0+2],RP2 ; fs.c:1365      STXI16 [RP0+2],RP2
.org 0x27C2
    POP16 RP3 ; fs.c:1366      POP16 RP3
.org 0x27C4
    LDS16 RP1,[SP+4] ; fs.c:1367      LDS16 RP1,[SP+4]
.org 0x27C7
    CALL 0x438E ; fs.c:1368      CALL __os_copy4
.org 0x27CA
    JR +13 ; fs.c:1369      JR L_111
.org 0x27CC
    LDS16 RP1,[SP+4] ; fs.c:1371      LDS16 RP1,[SP+4]
.org 0x27CF
    LDI16 RP0,0x0000 ; fs.c:1372      LDI16 RP0,0
.org 0x27D3
    STXI16 [RP1+0],RP0 ; fs.c:1373      STXI16 [RP1+0],RP0
.org 0x27D6
    STXI16 [RP1+2],RP0 ; fs.c:1374      STXI16 [RP1+2],RP0
.org 0x27D9
    LDI16 RP1,0x0010 ; fs.c:1376      LDI16 RP1,16
.org 0x27DD
    ADD16 RP3,RP1 ; fs.c:1377      ADD16 RP3,RP1
.org 0x27DF
    RET ; fs.c:1378      RET
.org 0x27E0
    LDI16 RP1,0x0010 ; fs.c:1382      LDI16 RP1,16
.org 0x27E4
    SUB16 RP3,RP1 ; fs.c:1383      SUB16 RP3,RP1
.org 0x27E6
    LDI16 RP1,0xA000 ; fs.c:1384      LDI16 RP1,0xA000
.org 0x27EA
    CMP16 RP3,RP1 ; fs.c:1385      CMP16 RP3,RP1
.org 0x27EC
    BHS +3 ; fs.c:1386      BHS +3
.org 0x27EE
    JMP 0x438B ; fs.c:1387      JMP __frame_fault
.org 0x27F1
    LDS16 RP0,[SP+2] ; fs.c:1388      LDS16 RP0,[SP+2]
.org 0x27F4
    STXI16 [RP3+0],RP0 ; fs.c:1389      STXI16 [RP3+0],RP0
.org 0x27F7
    LDXI16 RP0,[RP3+0] ; fs.c:1392      LDXI16 RP0,[RP3+0]
.org 0x27FA
    LDI16 RP1,0x001A ; fs.c:1393      LDI16 RP1,0x001A
.org 0x27FE
    ADD16 RP0,RP1 ; fs.c:1394      ADD16 RP0,RP1
.org 0x2800
    PUSH16 RP0 ; fs.c:1395      PUSH16 RP0
.org 0x2802
    CALL 0x291B ; fs.c:1396      CALL c_6765743136
.org 0x2805
    ADJSP +2 ; fs.c:1397      ADJSP +2
.org 0x2807
    MOV16 RP2,RP0 ; fs.c:1398      MOV16 RP2,RP0
.org 0x2809
    LDI16 RP0,0x0008 ; fs.c:1399      LDI16 RP0,8
.org 0x280D
    ADD16 RP0,RP3 ; fs.c:1400      ADD16 RP0,RP3
.org 0x280F
    STX16 [RP0],RP2 ; fs.c:1401      STX16 [RP0],RP2
.org 0x2811
    LDI16 RP1,0x0000 ; fs.c:1402      LDI16 RP1,0
.org 0x2815
    STXI16 [RP0+2],RP1 ; fs.c:1403      STXI16 [RP0+2],RP1
.org 0x2818
    PUSH16 RP0 ; fs.c:1404      PUSH16 RP0
.org 0x281A
    LDXI16 RP0,[RP3+0] ; fs.c:1405      LDXI16 RP0,[RP3+0]
.org 0x281D
    LDI16 RP1,0x0014 ; fs.c:1406      LDI16 RP1,0x0014
.org 0x2821
    ADD16 RP0,RP1 ; fs.c:1407      ADD16 RP0,RP1
.org 0x2823
    PUSH16 RP0 ; fs.c:1408      PUSH16 RP0
.org 0x2825
    CALL 0x291B ; fs.c:1409      CALL c_6765743136
.org 0x2828
    ADJSP +2 ; fs.c:1410      ADJSP +2
.org 0x282A
    MOV16 RP2,RP0 ; fs.c:1411      MOV16 RP2,RP0
.org 0x282C
    LDI16 RP0,0x000C ; fs.c:1412      LDI16 RP0,12
.org 0x2830
    ADD16 RP0,RP3 ; fs.c:1413      ADD16 RP0,RP3
.org 0x2832
    STX16 [RP0],RP2 ; fs.c:1414      STX16 [RP0],RP2
.org 0x2834
    LDI16 RP1,0x0000 ; fs.c:1415      LDI16 RP1,0
.org 0x2838
    STXI16 [RP0+2],RP1 ; fs.c:1416      STXI16 [RP0+2],RP1
.org 0x283B
    LDI R5,0x00 ; fs.c:1417      LDI R5,0
.org 0x283E
    LDXI R4,[RP0+1] ; fs.c:1418      LDXI R4,[RP0+1]
.org 0x2841
    STXI [RP0+3],R4 ; fs.c:1419      STXI [RP0+3],R4
.org 0x2844
    LDXI R4,[RP0+0] ; fs.c:1420      LDXI R4,[RP0+0]
.org 0x2847
    STXI [RP0+2],R4 ; fs.c:1421      STXI [RP0+2],R4
.org 0x284A
    STXI [RP0+1],R5 ; fs.c:1422      STXI [RP0+1],R5
.org 0x284D
    STXI [RP0+0],R5 ; fs.c:1423      STXI [RP0+0],R5
.org 0x2850
    MOV16 RP1,RP0 ; fs.c:1424      MOV16 RP1,RP0
.org 0x2852
    POP16 RP0 ; fs.c:1425      POP16 RP0
.org 0x2854
    PUSH16 RP3 ; fs.c:1426      PUSH16 RP3
.org 0x2856
    LDXI16 RP2,[RP0+0] ; fs.c:1427      LDXI16 RP2,[RP0+0]
.org 0x2859
    LDXI16 RP3,[RP1+0] ; fs.c:1428      LDXI16 RP3,[RP1+0]
.org 0x285C
    OR R4,R6 ; fs.c:1429      OR R4,R6
.org 0x285E
    OR R5,R7 ; fs.c:1430      OR R5,R7
.org 0x2860
    STXI16 [RP0+0],RP2 ; fs.c:1431      STXI16 [RP0+0],RP2
.org 0x2863
    LDXI16 RP2,[RP0+2] ; fs.c:1432      LDXI16 RP2,[RP0+2]
.org 0x2866
    LDXI16 RP3,[RP1+2] ; fs.c:1433      LDXI16 RP3,[RP1+2]
.org 0x2869
    OR R4,R6 ; fs.c:1434      OR R4,R6
.org 0x286B
    OR R5,R7 ; fs.c:1435      OR R5,R7
.org 0x286D
    STXI16 [RP0+2],RP2 ; fs.c:1436      STXI16 [RP0+2],RP2
.org 0x2870
    POP16 RP3 ; fs.c:1437      POP16 RP3
.org 0x2872
    LDS16 RP1,[SP+4] ; fs.c:1438      LDS16 RP1,[SP+4]
.org 0x2875
    CALL 0x438E ; fs.c:1439      CALL __os_copy4
.org 0x2878
    JR +13 ; fs.c:1440      JR L_114
.org 0x287A
    LDS16 RP1,[SP+4] ; fs.c:1442      LDS16 RP1,[SP+4]
.org 0x287D
    LDI16 RP0,0x0000 ; fs.c:1443      LDI16 RP0,0
.org 0x2881
    STXI16 [RP1+0],RP0 ; fs.c:1444      STXI16 [RP1+0],RP0
.org 0x2884
    STXI16 [RP1+2],RP0 ; fs.c:1445      STXI16 [RP1+2],RP0
.org 0x2887
    LDI16 RP1,0x0010 ; fs.c:1447      LDI16 RP1,16
.org 0x288B
    ADD16 RP3,RP1 ; fs.c:1448      ADD16 RP3,RP1
.org 0x288D
    RET ; fs.c:1449      RET
.org 0x288E
    LDI16 RP1,0x000C ; fs.c:1453      LDI16 RP1,12
.org 0x2892
    SUB16 RP3,RP1 ; fs.c:1454      SUB16 RP3,RP1
.org 0x2894
    LDI16 RP1,0xA000 ; fs.c:1455      LDI16 RP1,0xA000
.org 0x2898
    CMP16 RP3,RP1 ; fs.c:1456      CMP16 RP3,RP1
.org 0x289A
    BHS +3 ; fs.c:1457      BHS +3
.org 0x289C
    JMP 0x438B ; fs.c:1458      JMP __frame_fault
.org 0x289F
    LDS16 RP0,[SP+6] ; fs.c:1459      LDS16 RP0,[SP+6]
.org 0x28A2
    STXI16 [RP3+0],RP0 ; fs.c:1460      STXI16 [RP3+0],RP0
.org 0x28A5
    LDS16 RP0,[SP+4] ; fs.c:1461      LDS16 RP0,[SP+4]
.org 0x28A8
    STXI16 [RP3+2],RP0 ; fs.c:1462      STXI16 [RP3+2],RP0
.org 0x28AB
    LDS16 RP0,[SP+2] ; fs.c:1463      LDS16 RP0,[SP+2]
.org 0x28AE
    STXI16 [RP3+4],RP0 ; fs.c:1464      STXI16 [RP3+4],RP0
.org 0x28B1
    LDXI16 RP0,[RP3+0] ; fs.c:1467      LDXI16 RP0,[RP3+0]
.org 0x28B4
    LDI16 RP1,0x001A ; fs.c:1468      LDI16 RP1,0x001A
.org 0x28B8
    ADD16 RP0,RP1 ; fs.c:1469      ADD16 RP0,RP1
.org 0x28BA
    PUSH16 RP0 ; fs.c:1470      PUSH16 RP0
.org 0x28BC
    LDI16 RP0,0x0002 ; fs.c:1471      LDI16 RP0,2
.org 0x28C0
    ADD16 RP0,RP3 ; fs.c:1472      ADD16 RP0,RP3
.org 0x28C2
    LDI16 RP1,0x0008 ; fs.c:1473      LDI16 RP1,8
.org 0x28C6
    ADD16 RP1,RP3 ; fs.c:1474      ADD16 RP1,RP3
.org 0x28C8
    CALL 0x438E ; fs.c:1475      CALL __os_copy4
.org 0x28CB
    MOV16 RP0,RP1 ; fs.c:1476      MOV16 RP0,RP1
.org 0x28CD
    LDX16 RP0,[RP0] ; fs.c:1477      LDX16 RP0,[RP0]
.org 0x28CF
    PUSH16 RP0 ; fs.c:1478      PUSH16 RP0
.org 0x28D1
    CALL 0x29E5 ; fs.c:1479      CALL c_7075743136
.org 0x28D4
    ADJSP +4 ; fs.c:1480      ADJSP +4
.org 0x28D6
    LDXI16 RP0,[RP3+0] ; fs.c:1481      LDXI16 RP0,[RP3+0]
.org 0x28D9
    LDI16 RP1,0x0014 ; fs.c:1482      LDI16 RP1,0x0014
.org 0x28DD
    ADD16 RP0,RP1 ; fs.c:1483      ADD16 RP0,RP1
.org 0x28DF
    PUSH16 RP0 ; fs.c:1484      PUSH16 RP0
.org 0x28E1
    LDI16 RP0,0x0002 ; fs.c:1485      LDI16 RP0,2
.org 0x28E5
    ADD16 RP0,RP3 ; fs.c:1486      ADD16 RP0,RP3
.org 0x28E7
    LDI16 RP1,0x0008 ; fs.c:1487      LDI16 RP1,8
.org 0x28EB
    ADD16 RP1,RP3 ; fs.c:1488      ADD16 RP1,RP3
.org 0x28ED
    CALL 0x438E ; fs.c:1489      CALL __os_copy4
.org 0x28F0
    MOV16 RP0,RP1 ; fs.c:1490      MOV16 RP0,RP1
.org 0x28F2
    LDI R5,0x00 ; fs.c:1491      LDI R5,0
.org 0x28F5
    LDXI R4,[RP0+2] ; fs.c:1492      LDXI R4,[RP0+2]
.org 0x28F8
    STXI [RP0+0],R4 ; fs.c:1493      STXI [RP0+0],R4
.org 0x28FB
    LDXI R4,[RP0+3] ; fs.c:1494      LDXI R4,[RP0+3]
.org 0x28FE
    STXI [RP0+1],R4 ; fs.c:1495      STXI [RP0+1],R4
.org 0x2901
    STXI [RP0+2],R5 ; fs.c:1496      STXI [RP0+2],R5
.org 0x2904
    STXI [RP0+3],R5 ; fs.c:1497      STXI [RP0+3],R5
.org 0x2907
    LDX16 RP0,[RP0] ; fs.c:1498      LDX16 RP0,[RP0]
.org 0x2909
    PUSH16 RP0 ; fs.c:1499      PUSH16 RP0
.org 0x290B
    CALL 0x29E5 ; fs.c:1500      CALL c_7075743136
.org 0x290E
    ADJSP +4 ; fs.c:1501      ADJSP +4
.org 0x2910
    LDI16 RP0,0x0000 ; fs.c:1503      LDI16 RP0,0
.org 0x2914
    LDI16 RP1,0x000C ; fs.c:1505      LDI16 RP1,12
.org 0x2918
    ADD16 RP3,RP1 ; fs.c:1506      ADD16 RP3,RP1
.org 0x291A
    RET ; fs.c:1507      RET
.org 0x291B
    LDI16 RP1,0x0008 ; fs.c:1511      LDI16 RP1,8
.org 0x291F
    SUB16 RP3,RP1 ; fs.c:1512      SUB16 RP3,RP1
.org 0x2921
    LDI16 RP1,0xA000 ; fs.c:1513      LDI16 RP1,0xA000
.org 0x2925
    CMP16 RP3,RP1 ; fs.c:1514      CMP16 RP3,RP1
.org 0x2927
    BHS +3 ; fs.c:1515      BHS +3
.org 0x2929
    JMP 0x438B ; fs.c:1516      JMP __frame_fault
.org 0x292C
    LDS16 RP0,[SP+2] ; fs.c:1517      LDS16 RP0,[SP+2]
.org 0x292F
    STXI16 [RP3+0],RP0 ; fs.c:1518      STXI16 [RP3+0],RP0
.org 0x2932
    LDXI16 RP0,[RP3+0] ; fs.c:1521      LDXI16 RP0,[RP3+0]
.org 0x2935
    LDX R0,[RP0] ; fs.c:1522      LDX R0,[RP0]
.org 0x2937
    LDI R1,0x00 ; fs.c:1523      LDI R1,0
.org 0x293A
    PUSH16 RP0 ; fs.c:1524      PUSH16 RP0
.org 0x293C
    LDXI16 RP0,[RP3+0] ; fs.c:1525      LDXI16 RP0,[RP3+0]
.org 0x293F
    INC16 RP0 ; fs.c:1526      INC16 RP0
.org 0x2941
    LDX R0,[RP0] ; fs.c:1527      LDX R0,[RP0]
.org 0x2943
    LDI R1,0x00 ; fs.c:1528      LDI R1,0
.org 0x2946
    MOV R1,R0 ; fs.c:1529      MOV R1,R0
.org 0x2948
    LDI R0,0x00 ; fs.c:1530      LDI R0,0
.org 0x294B
    MOV16 RP1,RP0 ; fs.c:1531      MOV16 RP1,RP0
.org 0x294D
    POP16 RP0 ; fs.c:1532      POP16 RP0
.org 0x294F
    OR R0,R2 ; fs.c:1533      OR R0,R2
.org 0x2951
    OR R1,R3 ; fs.c:1534      OR R1,R3
.org 0x2953
    JR +4 ; fs.c:1535      JR L_120
.org 0x2955
    LDI16 RP0,0x0000 ; fs.c:1537      LDI16 RP0,0
.org 0x2959
    LDI16 RP1,0x0008 ; fs.c:1539      LDI16 RP1,8
.org 0x295D
    ADD16 RP3,RP1 ; fs.c:1540      ADD16 RP3,RP1
.org 0x295F
    RET ; fs.c:1541      RET
.org 0x2960
    LDI16 RP1,0x000C ; fs.c:1545      LDI16 RP1,12
.org 0x2964
    SUB16 RP3,RP1 ; fs.c:1546      SUB16 RP3,RP1
.org 0x2966
    LDI16 RP1,0xA000 ; fs.c:1547      LDI16 RP1,0xA000
.org 0x296A
    CMP16 RP3,RP1 ; fs.c:1548      CMP16 RP3,RP1
.org 0x296C
    BHS +3 ; fs.c:1549      BHS +3
.org 0x296E
    JMP 0x438B ; fs.c:1550      JMP __frame_fault
.org 0x2971
    LDS16 RP0,[SP+6] ; fs.c:1551      LDS16 RP0,[SP+6]
.org 0x2974
    STXI16 [RP3+0],RP0 ; fs.c:1552      STXI16 [RP3+0],RP0
.org 0x2977
    LDS16 RP0,[SP+4] ; fs.c:1553      LDS16 RP0,[SP+4]
.org 0x297A
    STXI16 [RP3+2],RP0 ; fs.c:1554      STXI16 [RP3+2],RP0
.org 0x297D
    LDS16 RP0,[SP+2] ; fs.c:1555      LDS16 RP0,[SP+2]
.org 0x2980
    STXI16 [RP3+4],RP0 ; fs.c:1556      STXI16 [RP3+4],RP0
.org 0x2983
    LDXI16 RP0,[RP3+0] ; fs.c:1559      LDXI16 RP0,[RP3+0]
.org 0x2986
    PUSH16 RP0 ; fs.c:1560      PUSH16 RP0
.org 0x2988
    LDI16 RP0,0x0002 ; fs.c:1561      LDI16 RP0,2
.org 0x298C
    ADD16 RP0,RP3 ; fs.c:1562      ADD16 RP0,RP3
.org 0x298E
    LDI16 RP1,0x0008 ; fs.c:1563      LDI16 RP1,8
.org 0x2992
    ADD16 RP1,RP3 ; fs.c:1564      ADD16 RP1,RP3
.org 0x2994
    CALL 0x438E ; fs.c:1565      CALL __os_copy4
.org 0x2997
    MOV16 RP0,RP1 ; fs.c:1566      MOV16 RP0,RP1
.org 0x2999
    LDX16 RP0,[RP0] ; fs.c:1567      LDX16 RP0,[RP0]
.org 0x299B
    PUSH16 RP0 ; fs.c:1568      PUSH16 RP0
.org 0x299D
    CALL 0x29E5 ; fs.c:1569      CALL c_7075743136
.org 0x29A0
    ADJSP +4 ; fs.c:1570      ADJSP +4
.org 0x29A2
    LDXI16 RP0,[RP3+0] ; fs.c:1571      LDXI16 RP0,[RP3+0]
.org 0x29A5
    INC16 RP0 ; fs.c:1572      INC16 RP0
.org 0x29A7
    INC16 RP0 ; fs.c:1573      INC16 RP0
.org 0x29A9
    PUSH16 RP0 ; fs.c:1574      PUSH16 RP0
.org 0x29AB
    LDI16 RP0,0x0002 ; fs.c:1575      LDI16 RP0,2
.org 0x29AF
    ADD16 RP0,RP3 ; fs.c:1576      ADD16 RP0,RP3
.org 0x29B1
    LDI16 RP1,0x0008 ; fs.c:1577      LDI16 RP1,8
.org 0x29B5
    ADD16 RP1,RP3 ; fs.c:1578      ADD16 RP1,RP3
.org 0x29B7
    CALL 0x438E ; fs.c:1579      CALL __os_copy4
.org 0x29BA
    MOV16 RP0,RP1 ; fs.c:1580      MOV16 RP0,RP1
.org 0x29BC
    LDI R5,0x00 ; fs.c:1581      LDI R5,0
.org 0x29BF
    LDXI R4,[RP0+2] ; fs.c:1582      LDXI R4,[RP0+2]
.org 0x29C2
    STXI [RP0+0],R4 ; fs.c:1583      STXI [RP0+0],R4
.org 0x29C5
    LDXI R4,[RP0+3] ; fs.c:1584      LDXI R4,[RP0+3]
.org 0x29C8
    STXI [RP0+1],R4 ; fs.c:1585      STXI [RP0+1],R4
.org 0x29CB
    STXI [RP0+2],R5 ; fs.c:1586      STXI [RP0+2],R5
.org 0x29CE
    STXI [RP0+3],R5 ; fs.c:1587      STXI [RP0+3],R5
.org 0x29D1
    LDX16 RP0,[RP0] ; fs.c:1588      LDX16 RP0,[RP0]
.org 0x29D3
    PUSH16 RP0 ; fs.c:1589      PUSH16 RP0
.org 0x29D5
    CALL 0x29E5 ; fs.c:1590      CALL c_7075743136
.org 0x29D8
    ADJSP +4 ; fs.c:1591      ADJSP +4
.org 0x29DA
    LDI16 RP0,0x0000 ; fs.c:1593      LDI16 RP0,0
.org 0x29DE
    LDI16 RP1,0x000C ; fs.c:1595      LDI16 RP1,12
.org 0x29E2
    ADD16 RP3,RP1 ; fs.c:1596      ADD16 RP3,RP1
.org 0x29E4
    RET ; fs.c:1597      RET
.org 0x29E5
    LDI16 RP1,0x0008 ; fs.c:1601      LDI16 RP1,8
.org 0x29E9
    SUB16 RP3,RP1 ; fs.c:1602      SUB16 RP3,RP1
.org 0x29EB
    LDI16 RP1,0xA000 ; fs.c:1603      LDI16 RP1,0xA000
.org 0x29EF
    CMP16 RP3,RP1 ; fs.c:1604      CMP16 RP3,RP1
.org 0x29F1
    BHS +3 ; fs.c:1605      BHS +3
.org 0x29F3
    JMP 0x438B ; fs.c:1606      JMP __frame_fault
.org 0x29F6
    LDS16 RP0,[SP+4] ; fs.c:1607      LDS16 RP0,[SP+4]
.org 0x29F9
    STXI16 [RP3+0],RP0 ; fs.c:1608      STXI16 [RP3+0],RP0
.org 0x29FC
    LDS16 RP0,[SP+2] ; fs.c:1609      LDS16 RP0,[SP+2]
.org 0x29FF
    STXI16 [RP3+2],RP0 ; fs.c:1610      STXI16 [RP3+2],RP0
.org 0x2A02
    LDXI16 RP0,[RP3+0] ; fs.c:1613      LDXI16 RP0,[RP3+0]
.org 0x2A05
    PUSH16 RP0 ; fs.c:1614      PUSH16 RP0
.org 0x2A07
    LDXI16 RP0,[RP3+2] ; fs.c:1615      LDXI16 RP0,[RP3+2]
.org 0x2A0A
    LDI R1,0x00 ; fs.c:1616      LDI R1,0
.org 0x2A0D
    LDI R1,0x00 ; fs.c:1617      LDI R1,0
.org 0x2A10
    POP16 RP1 ; fs.c:1618      POP16 RP1
.org 0x2A12
    STX [RP1],R0 ; fs.c:1619      STX [RP1],R0
.org 0x2A14
    LDXI16 RP0,[RP3+0] ; fs.c:1620      LDXI16 RP0,[RP3+0]
.org 0x2A17
    INC16 RP0 ; fs.c:1621      INC16 RP0
.org 0x2A19
    PUSH16 RP0 ; fs.c:1622      PUSH16 RP0
.org 0x2A1B
    LDXI16 RP0,[RP3+2] ; fs.c:1623      LDXI16 RP0,[RP3+2]
.org 0x2A1E
    MOV R0,R1 ; fs.c:1624      MOV R0,R1
.org 0x2A20
    LDI R1,0x00 ; fs.c:1625      LDI R1,0
.org 0x2A23
    LDI R1,0x00 ; fs.c:1626      LDI R1,0
.org 0x2A26
    LDI R1,0x00 ; fs.c:1627      LDI R1,0
.org 0x2A29
    POP16 RP1 ; fs.c:1628      POP16 RP1
.org 0x2A2B
    STX [RP1],R0 ; fs.c:1629      STX [RP1],R0
.org 0x2A2D
    LDI16 RP0,0x0000 ; fs.c:1631      LDI16 RP0,0
.org 0x2A31
    LDI16 RP1,0x0008 ; fs.c:1633      LDI16 RP1,8
.org 0x2A35
    ADD16 RP3,RP1 ; fs.c:1634      ADD16 RP3,RP1
.org 0x2A37
    RET ; fs.c:1635      RET
.org 0x2A38
    LDI16 RP1,0x000C ; fs.c:1639      LDI16 RP1,12
.org 0x2A3C
    SUB16 RP3,RP1 ; fs.c:1640      SUB16 RP3,RP1
.org 0x2A3E
    LDI16 RP1,0xA000 ; fs.c:1641      LDI16 RP1,0xA000
.org 0x2A42
    CMP16 RP3,RP1 ; fs.c:1642      CMP16 RP3,RP1
.org 0x2A44
    BHS +3 ; fs.c:1643      BHS +3
.org 0x2A46
    JMP 0x438B ; fs.c:1644      JMP __frame_fault
.org 0x2A49
    LDS16 RP0,[SP+6] ; fs.c:1645      LDS16 RP0,[SP+6]
.org 0x2A4C
    STXI16 [RP3+0],RP0 ; fs.c:1646      STXI16 [RP3+0],RP0
.org 0x2A4F
    LDS16 RP0,[SP+4] ; fs.c:1647      LDS16 RP0,[SP+4]
.org 0x2A52
    STXI16 [RP3+2],RP0 ; fs.c:1648      STXI16 [RP3+2],RP0
.org 0x2A55
    LDS16 RP0,[SP+2] ; fs.c:1649      LDS16 RP0,[SP+2]
.org 0x2A58
    STXI16 [RP3+4],RP0 ; fs.c:1650      STXI16 [RP3+4],RP0
.org 0x2A5B
    LDXI16 RP0,[RP3+0] ; fs.c:1653      LDXI16 RP0,[RP3+0]
.org 0x2A5E
    PUSH16 RP0 ; fs.c:1654      PUSH16 RP0
.org 0x2A60
    LDXI16 RP0,[RP3+2] ; fs.c:1655      LDXI16 RP0,[RP3+2]
.org 0x2A63
    PUSH16 RP0 ; fs.c:1656      PUSH16 RP0
.org 0x2A65
    LDXI16 RP0,[RP3+4] ; fs.c:1657      LDXI16 RP0,[RP3+4]
.org 0x2A68
    PUSH16 RP0 ; fs.c:1658      PUSH16 RP0
.org 0x2A6A
    CALL 0x65B6 ; fs.c:1659      CALL c_61686E385F66735F636F7079
.org 0x2A6D
    ADJSP +6 ; fs.c:1660      ADJSP +6
.org 0x2A6F
    LDI16 RP0,0x0000 ; fs.c:1662      LDI16 RP0,0
.org 0x2A73
    LDI16 RP1,0x000C ; fs.c:1664      LDI16 RP1,12
.org 0x2A77
    ADD16 RP3,RP1 ; fs.c:1665      ADD16 RP3,RP1
.org 0x2A79
    RET ; fs.c:1666      RET
.org 0x2A7A
    LDI16 RP1,0x0008 ; fs.c:1670      LDI16 RP1,8
.org 0x2A7E
    SUB16 RP3,RP1 ; fs.c:1671      SUB16 RP3,RP1
.org 0x2A80
    LDI16 RP1,0xA000 ; fs.c:1672      LDI16 RP1,0xA000
.org 0x2A84
    CMP16 RP3,RP1 ; fs.c:1673      CMP16 RP3,RP1
.org 0x2A86
    BHS +3 ; fs.c:1674      BHS +3
.org 0x2A88
    JMP 0x438B ; fs.c:1675      JMP __frame_fault
.org 0x2A8B
    LDS16 RP0,[SP+4] ; fs.c:1676      LDS16 RP0,[SP+4]
.org 0x2A8E
    STXI16 [RP3+0],RP0 ; fs.c:1677      STXI16 [RP3+0],RP0
.org 0x2A91
    LDS16 RP0,[SP+2] ; fs.c:1678      LDS16 RP0,[SP+2]
.org 0x2A94
    STXI16 [RP3+2],RP0 ; fs.c:1679      STXI16 [RP3+2],RP0
.org 0x2A97
    LDI16 RP0,0x0000 ; fs.c:1683      LDI16 RP0,0x0000
.org 0x2A9B
    STXI16 [RP3+4],RP0 ; fs.c:1684      STXI16 [RP3+4],RP0
.org 0x2A9E
    LDXI16 RP0,[RP3+4] ; fs.c:1686      LDXI16 RP0,[RP3+4]
.org 0x2AA1
    LDXI16 RP1,[RP3+2] ; fs.c:1687      LDXI16 RP1,[RP3+2]
.org 0x2AA4
    CMP16 RP0,RP1 ; fs.c:1688      CMP16 RP0,RP1
.org 0x2AA6
    BHS +31 ; fs.c:1689      BHS L_139
.org 0x2AA8
    LDXI16 RP0,[RP3+0] ; fs.c:1691      LDXI16 RP0,[RP3+0]
.org 0x2AAB
    LDXI16 RP1,[RP3+4] ; fs.c:1692      LDXI16 RP1,[RP3+4]
.org 0x2AAE
    ADD16 RP0,RP1 ; fs.c:1693      ADD16 RP0,RP1
.org 0x2AB0
    PUSH16 RP0 ; fs.c:1694      PUSH16 RP0
.org 0x2AB2
    LDI16 RP0,0x0000 ; fs.c:1695      LDI16 RP0,0x0000
.org 0x2AB6
    LDI R1,0x00 ; fs.c:1696      LDI R1,0
.org 0x2AB9
    POP16 RP1 ; fs.c:1697      POP16 RP1
.org 0x2ABB
    STX [RP1],R0 ; fs.c:1698      STX [RP1],R0
.org 0x2ABD
    LDXI16 RP0,[RP3+4] ; fs.c:1700      LDXI16 RP0,[RP3+4]
.org 0x2AC0
    INC16 RP0 ; fs.c:1701      INC16 RP0
.org 0x2AC2
    STXI16 [RP3+4],RP0 ; fs.c:1702      STXI16 [RP3+4],RP0
.org 0x2AC5
    JR -41 ; fs.c:1703      JR L_137
.org 0x2AC7
    LDI16 RP0,0x0000 ; fs.c:1707      LDI16 RP0,0
.org 0x2ACB
    LDI16 RP1,0x0008 ; fs.c:1709      LDI16 RP1,8
.org 0x2ACF
    ADD16 RP3,RP1 ; fs.c:1710      ADD16 RP3,RP1
.org 0x2AD1
    RET ; fs.c:1711      RET
.org 0x2AD2
    LDI16 RP1,0x0008 ; fs.c:1715      LDI16 RP1,8
.org 0x2AD6
    SUB16 RP3,RP1 ; fs.c:1716      SUB16 RP3,RP1
.org 0x2AD8
    LDI16 RP1,0xA000 ; fs.c:1717      LDI16 RP1,0xA000
.org 0x2ADC
    CMP16 RP3,RP1 ; fs.c:1718      CMP16 RP3,RP1
.org 0x2ADE
    BHS +3 ; fs.c:1719      BHS +3
.org 0x2AE0
    JMP 0x438B ; fs.c:1720      JMP __frame_fault
.org 0x2AE3
    LDS16 RP0,[SP+6] ; fs.c:1721      LDS16 RP0,[SP+6]
.org 0x2AE6
    STXI16 [RP3+0],RP0 ; fs.c:1722      STXI16 [RP3+0],RP0
.org 0x2AE9
    LDS16 RP0,[SP+4] ; fs.c:1723      LDS16 RP0,[SP+4]
.org 0x2AEC
    STXI16 [RP3+2],RP0 ; fs.c:1724      STXI16 [RP3+2],RP0
.org 0x2AEF
    LDS16 RP0,[SP+2] ; fs.c:1725      LDS16 RP0,[SP+2]
.org 0x2AF2
    STXI16 [RP3+4],RP0 ; fs.c:1726      STXI16 [RP3+4],RP0
.org 0x2AF5
    LDI16 RP0,0x0000 ; fs.c:1730      LDI16 RP0,0x0000
.org 0x2AF9
    STXI16 [RP3+6],RP0 ; fs.c:1731      STXI16 [RP3+6],RP0
.org 0x2AFC
    LDXI16 RP0,[RP3+6] ; fs.c:1733      LDXI16 RP0,[RP3+6]
.org 0x2AFF
    LDXI16 RP1,[RP3+4] ; fs.c:1734      LDXI16 RP1,[RP3+4]
.org 0x2B02
    CMP16 RP0,RP1 ; fs.c:1735      CMP16 RP0,RP1
.org 0x2B04
    BHS +55 ; fs.c:1736      BHS L_147
.org 0x2B06
    LDXI16 RP0,[RP3+0] ; fs.c:1738      LDXI16 RP0,[RP3+0]
.org 0x2B09
    LDXI16 RP1,[RP3+6] ; fs.c:1739      LDXI16 RP1,[RP3+6]
.org 0x2B0C
    ADD16 RP0,RP1 ; fs.c:1740      ADD16 RP0,RP1
.org 0x2B0E
    LDX R0,[RP0] ; fs.c:1741      LDX R0,[RP0]
.org 0x2B10
    LDI R1,0x00 ; fs.c:1742      LDI R1,0
.org 0x2B13
    PUSH16 RP0 ; fs.c:1743      PUSH16 RP0
.org 0x2B15
    LDXI16 RP0,[RP3+2] ; fs.c:1744      LDXI16 RP0,[RP3+2]
.org 0x2B18
    LDXI16 RP1,[RP3+6] ; fs.c:1745      LDXI16 RP1,[RP3+6]
.org 0x2B1B
    ADD16 RP0,RP1 ; fs.c:1746      ADD16 RP0,RP1
.org 0x2B1D
    LDX R0,[RP0] ; fs.c:1747      LDX R0,[RP0]
.org 0x2B1F
    LDI R1,0x00 ; fs.c:1748      LDI R1,0
.org 0x2B22
    MOV16 RP1,RP0 ; fs.c:1749      MOV16 RP1,RP0
.org 0x2B24
    POP16 RP0 ; fs.c:1750      POP16 RP0
.org 0x2B26
    CMP16 RP0,RP1 ; fs.c:1751      CMP16 RP0,RP1
.org 0x2B28
    BEQ +9 ; fs.c:1752      BEQ L_148
.org 0x2B2A
    LDI16 RP0,0x0000 ; fs.c:1754      LDI16 RP0,0x0000
.org 0x2B2E
    LDI R1,0x00 ; fs.c:1755      LDI R1,0
.org 0x2B31
    JR +23 ; fs.c:1756      JR L_140
.org 0x2B33
    LDXI16 RP0,[RP3+6] ; fs.c:1759      LDXI16 RP0,[RP3+6]
.org 0x2B36
    INC16 RP0 ; fs.c:1760      INC16 RP0
.org 0x2B38
    STXI16 [RP3+6],RP0 ; fs.c:1761      STXI16 [RP3+6],RP0
.org 0x2B3B
    JR -65 ; fs.c:1762      JR L_145
.org 0x2B3D
    LDI16 RP0,0x0001 ; fs.c:1765      LDI16 RP0,0x0001
.org 0x2B41
    LDI R1,0x00 ; fs.c:1766      LDI R1,0
.org 0x2B44
    JR +4 ; fs.c:1767      JR L_140
.org 0x2B46
    LDI16 RP0,0x0000 ; fs.c:1769      LDI16 RP0,0
.org 0x2B4A
    LDI16 RP1,0x0008 ; fs.c:1771      LDI16 RP1,8
.org 0x2B4E
    ADD16 RP3,RP1 ; fs.c:1772      ADD16 RP3,RP1
.org 0x2B50
    RET ; fs.c:1773      RET
.org 0x2B51
    LDI16 RP1,0x0018 ; fs.c:1777      LDI16 RP1,24
.org 0x2B55
    SUB16 RP3,RP1 ; fs.c:1778      SUB16 RP3,RP1
.org 0x2B57
    LDI16 RP1,0xA000 ; fs.c:1779      LDI16 RP1,0xA000
.org 0x2B5B
    CMP16 RP3,RP1 ; fs.c:1780      CMP16 RP3,RP1
.org 0x2B5D
    BHS +3 ; fs.c:1781      BHS +3
.org 0x2B5F
    JMP 0x438B ; fs.c:1782      JMP __frame_fault
.org 0x2B62
    LDS16 RP0,[SP+4] ; fs.c:1783      LDS16 RP0,[SP+4]
.org 0x2B65
    STXI16 [RP3+0],RP0 ; fs.c:1784      STXI16 [RP3+0],RP0
.org 0x2B68
    LDS16 RP0,[SP+2] ; fs.c:1785      LDS16 RP0,[SP+2]
.org 0x2B6B
    STXI16 [RP3+2],RP0 ; fs.c:1786      STXI16 [RP3+2],RP0
.org 0x2B6E
    MOV16 RP0,RP3 ; fs.c:1789      MOV16 RP0,RP3
.org 0x2B70
    LDI16 RP1,0x0008 ; fs.c:1790      LDI16 RP1,8
.org 0x2B74
    ADD16 RP1,RP3 ; fs.c:1791      ADD16 RP1,RP3
.org 0x2B76
    CALL 0x438E ; fs.c:1792      CALL __os_copy4
.org 0x2B79
    MOV16 RP0,RP1 ; fs.c:1793      MOV16 RP0,RP1
.org 0x2B7B
    PUSH16 RP0 ; fs.c:1794      PUSH16 RP0
.org 0x2B7D
    LDI16 RP0,0x0002 ; fs.c:1795      LDI16 RP0,0x0002
.org 0x2B81
    MOV16 RP2,RP0 ; fs.c:1796      MOV16 RP2,RP0
.org 0x2B83
    LDI16 RP0,0x000C ; fs.c:1797      LDI16 RP0,12
.org 0x2B87
    ADD16 RP0,RP3 ; fs.c:1798      ADD16 RP0,RP3
.org 0x2B89
    STX16 [RP0],RP2 ; fs.c:1799      STX16 [RP0],RP2
.org 0x2B8B
    LDI16 RP1,0x0000 ; fs.c:1800      LDI16 RP1,0
.org 0x2B8F
    TEST R5,R5 ; fs.c:1801      TEST R5,R5
.org 0x2B91
    BPL +4 ; fs.c:1802      BPL +4
.org 0x2B93
    LDI16 RP1,0xFFFF ; fs.c:1803      LDI16 RP1,65535
.org 0x2B97
    STXI16 [RP0+2],RP1 ; fs.c:1804      STXI16 [RP0+2],RP1
.org 0x2B9A
    MOV16 RP1,RP0 ; fs.c:1805      MOV16 RP1,RP0
.org 0x2B9C
    POP16 RP0 ; fs.c:1806      POP16 RP0
.org 0x2B9E
    PUSH16 RP3 ; fs.c:1807      PUSH16 RP3
.org 0x2BA0
    LDXI16 RP2,[RP0+2] ; fs.c:1808      LDXI16 RP2,[RP0+2]
.org 0x2BA3
    LDXI16 RP3,[RP1+2] ; fs.c:1809      LDXI16 RP3,[RP1+2]
.org 0x2BA6
    CMP16 RP2,RP3 ; fs.c:1810      CMP16 RP2,RP3
.org 0x2BA8
    BLO +16 ; fs.c:1811      BLO L_155
.org 0x2BAA
    BNE +20 ; fs.c:1812      BNE L_156
.org 0x2BAC
    LDXI16 RP2,[RP0+0] ; fs.c:1813      LDXI16 RP2,[RP0+0]
.org 0x2BAF
    LDXI16 RP3,[RP1+0] ; fs.c:1814      LDXI16 RP3,[RP1+0]
.org 0x2BB2
    CMP16 RP2,RP3 ; fs.c:1815      CMP16 RP2,RP3
.org 0x2BB4
    BLO +4 ; fs.c:1816      BLO L_155
.org 0x2BB6
    BNE +8 ; fs.c:1817      BNE L_156
.org 0x2BB8
    JR +12 ; fs.c:1818      JR L_157
.org 0x2BBA
    LDI16 RP0,0x0000 ; fs.c:1820      LDI16 RP0,0
.org 0x2BBE
    JR +10 ; fs.c:1821      JR L_158
.org 0x2BC0
    LDI16 RP0,0x0001 ; fs.c:1823      LDI16 RP0,1
.org 0x2BC4
    JR +4 ; fs.c:1824      JR L_158
.org 0x2BC6
    LDI16 RP0,0x0001 ; fs.c:1826      LDI16 RP0,1
.org 0x2BCA
    POP16 RP3 ; fs.c:1828      POP16 RP3
.org 0x2BCC
    OR R0,R1 ; fs.c:1829      OR R0,R1
.org 0x2BCE
    BEQ +92 ; fs.c:1830      BEQ L_153
.org 0x2BD0
    MOV16 RP0,RP3 ; fs.c:1832      MOV16 RP0,RP3
.org 0x2BD2
    LDI16 RP1,0x0010 ; fs.c:1833      LDI16 RP1,16
.org 0x2BD6
    ADD16 RP1,RP3 ; fs.c:1834      ADD16 RP1,RP3
.org 0x2BD8
    CALL 0x438E ; fs.c:1835      CALL __os_copy4
.org 0x2BDB
    MOV16 RP0,RP1 ; fs.c:1836      MOV16 RP0,RP1
.org 0x2BDD
    PUSH16 RP0 ; fs.c:1837      PUSH16 RP0
.org 0x2BDF
    LDI16 RP0,0x8411 ; fs.c:1838      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x2BE3
    LDI16 RP1,0x0014 ; fs.c:1839      LDI16 RP1,20
.org 0x2BE7
    ADD16 RP1,RP3 ; fs.c:1840      ADD16 RP1,RP3
.org 0x2BE9
    CALL 0x438E ; fs.c:1841      CALL __os_copy4
.org 0x2BEC
    MOV16 RP0,RP1 ; fs.c:1842      MOV16 RP0,RP1
.org 0x2BEE
    MOV16 RP1,RP0 ; fs.c:1843      MOV16 RP1,RP0
.org 0x2BF0
    POP16 RP0 ; fs.c:1844      POP16 RP0
.org 0x2BF2
    PUSH16 RP3 ; fs.c:1845      PUSH16 RP3
.org 0x2BF4
    LDXI16 RP2,[RP0+2] ; fs.c:1846      LDXI16 RP2,[RP0+2]
.org 0x2BF7
    LDXI16 RP3,[RP1+2] ; fs.c:1847      LDXI16 RP3,[RP1+2]
.org 0x2BFA
    CMP16 RP2,RP3 ; fs.c:1848      CMP16 RP2,RP3
.org 0x2BFC
    BLO +16 ; fs.c:1849      BLO L_159
.org 0x2BFE
    BNE +20 ; fs.c:1850      BNE L_160
.org 0x2C00
    LDXI16 RP2,[RP0+0] ; fs.c:1851      LDXI16 RP2,[RP0+0]
.org 0x2C03
    LDXI16 RP3,[RP1+0] ; fs.c:1852      LDXI16 RP3,[RP1+0]
.org 0x2C06
    CMP16 RP2,RP3 ; fs.c:1853      CMP16 RP2,RP3
.org 0x2C08
    BLO +4 ; fs.c:1854      BLO L_159
.org 0x2C0A
    BNE +8 ; fs.c:1855      BNE L_160
.org 0x2C0C
    JR +12 ; fs.c:1856      JR L_161
.org 0x2C0E
    LDI16 RP0,0x0001 ; fs.c:1858      LDI16 RP0,1
.org 0x2C12
    JR +10 ; fs.c:1859      JR L_162
.org 0x2C14
    LDI16 RP0,0x0000 ; fs.c:1861      LDI16 RP0,0
.org 0x2C18
    JR +4 ; fs.c:1862      JR L_162
.org 0x2C1A
    LDI16 RP0,0x0001 ; fs.c:1864      LDI16 RP0,1
.org 0x2C1E
    POP16 RP3 ; fs.c:1866      POP16 RP3
.org 0x2C20
    OR R0,R1 ; fs.c:1867      OR R0,R1
.org 0x2C22
    LDI16 RP0,0x0000 ; fs.c:1868      LDI16 RP0,0
.org 0x2C26
    BEQ +2 ; fs.c:1869      BEQ +2
.org 0x2C28
    INC16 RP0 ; fs.c:1870      INC16 RP0
.org 0x2C2A
    JR +4 ; fs.c:1871      JR L_154
.org 0x2C2C
    LDI16 RP0,0x0000 ; fs.c:1873      LDI16 RP0,0
.org 0x2C30
    LDI R1,0x00 ; fs.c:1875      LDI R1,0
.org 0x2C33
    JR +4 ; fs.c:1876      JR L_150
.org 0x2C35
    LDI16 RP0,0x0000 ; fs.c:1878      LDI16 RP0,0
.org 0x2C39
    LDI16 RP1,0x0018 ; fs.c:1880      LDI16 RP1,24
.org 0x2C3D
    ADD16 RP3,RP1 ; fs.c:1881      ADD16 RP3,RP1
.org 0x2C3F
    RET ; fs.c:1882      RET
.org 0x2C40
    LDI16 RP1,0x0010 ; fs.c:1886      LDI16 RP1,16
.org 0x2C44
    SUB16 RP3,RP1 ; fs.c:1887      SUB16 RP3,RP1
.org 0x2C46
    LDI16 RP1,0xA000 ; fs.c:1888      LDI16 RP1,0xA000
.org 0x2C4A
    CMP16 RP3,RP1 ; fs.c:1889      CMP16 RP3,RP1
.org 0x2C4C
    BHS +3 ; fs.c:1890      BHS +3
.org 0x2C4E
    JMP 0x438B ; fs.c:1891      JMP __frame_fault
.org 0x2C51
    LDS16 RP0,[SP+6] ; fs.c:1892      LDS16 RP0,[SP+6]
.org 0x2C54
    STXI16 [RP3+0],RP0 ; fs.c:1893      STXI16 [RP3+0],RP0
.org 0x2C57
    LDS16 RP0,[SP+4] ; fs.c:1894      LDS16 RP0,[SP+4]
.org 0x2C5A
    STXI16 [RP3+2],RP0 ; fs.c:1895      STXI16 [RP3+2],RP0
.org 0x2C5D
    LDS16 RP0,[SP+2] ; fs.c:1896      LDS16 RP0,[SP+2]
.org 0x2C60
    STXI16 [RP3+4],RP0 ; fs.c:1897      STXI16 [RP3+4],RP0
.org 0x2C63
    MOV16 RP0,RP3 ; fs.c:1900      MOV16 RP0,RP3
.org 0x2C65
    LDI16 RP1,0x0008 ; fs.c:1901      LDI16 RP1,8
.org 0x2C69
    ADD16 RP1,RP3 ; fs.c:1902      ADD16 RP1,RP3
.org 0x2C6B
    CALL 0x438E ; fs.c:1903      CALL __os_copy4
.org 0x2C6E
    MOV16 RP0,RP1 ; fs.c:1904      MOV16 RP0,RP1
.org 0x2C70
    LDX16 RP0,[RP0] ; fs.c:1905      LDX16 RP0,[RP0]
.org 0x2C72
    PUSH16 RP0 ; fs.c:1906      PUSH16 RP0
.org 0x2C74
    MOV16 RP0,RP3 ; fs.c:1907      MOV16 RP0,RP3
.org 0x2C76
    LDI16 RP1,0x000C ; fs.c:1908      LDI16 RP1,12
.org 0x2C7A
    ADD16 RP1,RP3 ; fs.c:1909      ADD16 RP1,RP3
.org 0x2C7C
    CALL 0x438E ; fs.c:1910      CALL __os_copy4
.org 0x2C7F
    MOV16 RP0,RP1 ; fs.c:1911      MOV16 RP0,RP1
.org 0x2C81
    LDI R5,0x00 ; fs.c:1912      LDI R5,0
.org 0x2C84
    LDXI R4,[RP0+2] ; fs.c:1913      LDXI R4,[RP0+2]
.org 0x2C87
    STXI [RP0+0],R4 ; fs.c:1914      STXI [RP0+0],R4
.org 0x2C8A
    LDXI R4,[RP0+3] ; fs.c:1915      LDXI R4,[RP0+3]
.org 0x2C8D
    STXI [RP0+1],R4 ; fs.c:1916      STXI [RP0+1],R4
.org 0x2C90
    STXI [RP0+2],R5 ; fs.c:1917      STXI [RP0+2],R5
.org 0x2C93
    STXI [RP0+3],R5 ; fs.c:1918      STXI [RP0+3],R5
.org 0x2C96
    LDX16 RP0,[RP0] ; fs.c:1919      LDX16 RP0,[RP0]
.org 0x2C98
    PUSH16 RP0 ; fs.c:1920      PUSH16 RP0
.org 0x2C9A
    LDXI16 RP0,[RP3+4] ; fs.c:1921      LDXI16 RP0,[RP3+4]
.org 0x2C9D
    PUSH16 RP0 ; fs.c:1922      PUSH16 RP0
.org 0x2C9F
    CALL 0x0FA6 ; fs.c:1923      CALL c_61686E385F73645F72656164
.org 0x2CA2
    ADJSP +6 ; fs.c:1924      ADJSP +6
.org 0x2CA4
    JR +4 ; fs.c:1925      JR L_163
.org 0x2CA6
    LDI16 RP0,0x0000 ; fs.c:1927      LDI16 RP0,0
.org 0x2CAA
    LDI16 RP1,0x0010 ; fs.c:1929      LDI16 RP1,16
.org 0x2CAE
    ADD16 RP3,RP1 ; fs.c:1930      ADD16 RP3,RP1
.org 0x2CB0
    RET ; fs.c:1931      RET
.org 0x2CB1
    LDI16 RP1,0x020E ; fs.c:1935      LDI16 RP1,526
.org 0x2CB5
    SUB16 RP3,RP1 ; fs.c:1936      SUB16 RP3,RP1
.org 0x2CB7
    LDI16 RP1,0xA000 ; fs.c:1937      LDI16 RP1,0xA000
.org 0x2CBB
    CMP16 RP3,RP1 ; fs.c:1938      CMP16 RP3,RP1
.org 0x2CBD
    BHS +3 ; fs.c:1939      BHS +3
.org 0x2CBF
    JMP 0x438B ; fs.c:1940      JMP __frame_fault
.org 0x2CC2
    LDS16 RP0,[SP+4] ; fs.c:1941      LDS16 RP0,[SP+4]
.org 0x2CC5
    STXI16 [RP3+0],RP0 ; fs.c:1942      STXI16 [RP3+0],RP0
.org 0x2CC8
    LDS16 RP0,[SP+2] ; fs.c:1943      LDS16 RP0,[SP+2]
.org 0x2CCB
    STXI16 [RP3+2],RP0 ; fs.c:1944      STXI16 [RP3+2],RP0
.org 0x2CCE
    LD R0,[0x8410] ; fs.c:1949      LD R0,[c_77726974655F6C6F636B6564]
.org 0x2CD2
    LDI R1,0x00 ; fs.c:1950      LDI R1,0
.org 0x2CD5
    OR R0,R1 ; fs.c:1951      OR R0,R1
.org 0x2CD7
    BEQ +7 ; fs.c:1952      BEQ L_171
.org 0x2CD9
    LDI16 RP0,0x7206 ; fs.c:1954      LDI16 RP0,0x7206
.org 0x2CDD
    JMP 0x2DC7 ; fs.c:1955      JMP L_166
.org 0x2CE0
    MOV16 RP0,RP3 ; fs.c:1958      MOV16 RP0,RP3
.org 0x2CE2
    LDI16 RP1,0x0206 ; fs.c:1959      LDI16 RP1,518
.org 0x2CE6
    ADD16 RP1,RP3 ; fs.c:1960      ADD16 RP1,RP3
.org 0x2CE8
    CALL 0x438E ; fs.c:1961      CALL __os_copy4
.org 0x2CEB
    MOV16 RP0,RP1 ; fs.c:1962      MOV16 RP0,RP1
.org 0x2CED
    LDX16 RP0,[RP0] ; fs.c:1963      LDX16 RP0,[RP0]
.org 0x2CEF
    PUSH16 RP0 ; fs.c:1964      PUSH16 RP0
.org 0x2CF1
    MOV16 RP0,RP3 ; fs.c:1965      MOV16 RP0,RP3
.org 0x2CF3
    LDI16 RP1,0x020A ; fs.c:1966      LDI16 RP1,522
.org 0x2CF7
    ADD16 RP1,RP3 ; fs.c:1967      ADD16 RP1,RP3
.org 0x2CF9
    CALL 0x438E ; fs.c:1968      CALL __os_copy4
.org 0x2CFC
    MOV16 RP0,RP1 ; fs.c:1969      MOV16 RP0,RP1
.org 0x2CFE
    LDI R5,0x00 ; fs.c:1970      LDI R5,0
.org 0x2D01
    LDXI R4,[RP0+2] ; fs.c:1971      LDXI R4,[RP0+2]
.org 0x2D04
    STXI [RP0+0],R4 ; fs.c:1972      STXI [RP0+0],R4
.org 0x2D07
    LDXI R4,[RP0+3] ; fs.c:1973      LDXI R4,[RP0+3]
.org 0x2D0A
    STXI [RP0+1],R4 ; fs.c:1974      STXI [RP0+1],R4
.org 0x2D0D
    STXI [RP0+2],R5 ; fs.c:1975      STXI [RP0+2],R5
.org 0x2D10
    STXI [RP0+3],R5 ; fs.c:1976      STXI [RP0+3],R5
.org 0x2D13
    LDX16 RP0,[RP0] ; fs.c:1977      LDX16 RP0,[RP0]
.org 0x2D15
    PUSH16 RP0 ; fs.c:1978      PUSH16 RP0
.org 0x2D17
    LDI16 RP0,0x8010 ; fs.c:1979      LDI16 RP0,c_736563746F72
.org 0x2D1B
    PUSH16 RP0 ; fs.c:1980      PUSH16 RP0
.org 0x2D1D
    CALL 0x0FA9 ; fs.c:1981      CALL c_61686E385F73645F7772697465
.org 0x2D20
    ADJSP +6 ; fs.c:1982      ADJSP +6
.org 0x2D22
    STXI16 [RP3+4],RP0 ; fs.c:1983      STXI16 [RP3+4],RP0
.org 0x2D25
    LDXI16 RP0,[RP3+4] ; fs.c:1985      LDXI16 RP0,[RP3+4]
.org 0x2D28
    OR R0,R1 ; fs.c:1986      OR R0,R1
.org 0x2D2A
    LDI16 RP0,0x0000 ; fs.c:1987      LDI16 RP0,0
.org 0x2D2E
    BNE +2 ; fs.c:1988      BNE +2
.org 0x2D30
    INC16 RP0 ; fs.c:1989      INC16 RP0
.org 0x2D32
    OR R0,R1 ; fs.c:1990      OR R0,R1
.org 0x2D34
    BEQ +39 ; fs.c:1991      BEQ L_173
.org 0x2D36
    MOV16 RP0,RP3 ; fs.c:1993      MOV16 RP0,RP3
.org 0x2D38
    LDI16 RP1,0x0206 ; fs.c:1994      LDI16 RP1,518
.org 0x2D3C
    ADD16 RP1,RP3 ; fs.c:1995      ADD16 RP1,RP3
.org 0x2D3E
    CALL 0x438E ; fs.c:1996      CALL __os_copy4
.org 0x2D41
    MOV16 RP0,RP1 ; fs.c:1997      MOV16 RP0,RP1
.org 0x2D43
    LDXI16 RP1,[RP0+0] ; fs.c:1998      LDXI16 RP1,[RP0+0]
.org 0x2D46
    PUSH16 RP1 ; fs.c:1999      PUSH16 RP1
.org 0x2D48
    LDXI16 RP1,[RP0+2] ; fs.c:2000      LDXI16 RP1,[RP0+2]
.org 0x2D4B
    PUSH16 RP1 ; fs.c:2001      PUSH16 RP1
.org 0x2D4D
    LDI16 RP0,0x0006 ; fs.c:2002      LDI16 RP0,6
.org 0x2D51
    ADD16 RP0,RP3 ; fs.c:2003      ADD16 RP0,RP3
.org 0x2D53
    PUSH16 RP0 ; fs.c:2004      PUSH16 RP0
.org 0x2D55
    CALL 0x2C40 ; fs.c:2005      CALL c_726561645F736563746F72
.org 0x2D58
    ADJSP +6 ; fs.c:2006      ADJSP +6
.org 0x2D5A
    STXI16 [RP3+4],RP0 ; fs.c:2007      STXI16 [RP3+4],RP0
.org 0x2D5D
    LDXI16 RP0,[RP3+4] ; fs.c:2010      LDXI16 RP0,[RP3+4]
.org 0x2D60
    OR R0,R1 ; fs.c:2011      OR R0,R1
.org 0x2D62
    LDI16 RP0,0x0000 ; fs.c:2012      LDI16 RP0,0
.org 0x2D66
    BNE +2 ; fs.c:2013      BNE +2
.org 0x2D68
    INC16 RP0 ; fs.c:2014      INC16 RP0
.org 0x2D6A
    OR R0,R1 ; fs.c:2015      OR R0,R1
.org 0x2D6C
    BEQ +47 ; fs.c:2016      BEQ L_177
.org 0x2D6E
    LDI16 RP0,0x8010 ; fs.c:2018      LDI16 RP0,c_736563746F72
.org 0x2D72
    PUSH16 RP0 ; fs.c:2019      PUSH16 RP0
.org 0x2D74
    LDI16 RP0,0x0006 ; fs.c:2020      LDI16 RP0,6
.org 0x2D78
    ADD16 RP0,RP3 ; fs.c:2021      ADD16 RP0,RP3
.org 0x2D7A
    PUSH16 RP0 ; fs.c:2022      PUSH16 RP0
.org 0x2D7C
    LDI16 RP0,0x0200 ; fs.c:2023      LDI16 RP0,0x0200
.org 0x2D80
    PUSH16 RP0 ; fs.c:2024      PUSH16 RP0
.org 0x2D82
    CALL 0x2AD2 ; fs.c:2025      CALL c_657175616C
.org 0x2D85
    ADJSP +6 ; fs.c:2026      ADJSP +6
.org 0x2D87
    OR R0,R1 ; fs.c:2027      OR R0,R1
.org 0x2D89
    LDI16 RP0,0x0000 ; fs.c:2028      LDI16 RP0,0
.org 0x2D8D
    BNE +2 ; fs.c:2029      BNE +2
.org 0x2D8F
    INC16 RP0 ; fs.c:2030      INC16 RP0
.org 0x2D91
    OR R0,R1 ; fs.c:2031      OR R0,R1
.org 0x2D93
    LDI16 RP0,0x0000 ; fs.c:2032      LDI16 RP0,0
.org 0x2D97
    BEQ +2 ; fs.c:2033      BEQ +2
.org 0x2D99
    INC16 RP0 ; fs.c:2034      INC16 RP0
.org 0x2D9B
    JR +4 ; fs.c:2035      JR L_178
.org 0x2D9D
    LDI16 RP0,0x0000 ; fs.c:2037      LDI16 RP0,0
.org 0x2DA1
    OR R0,R1 ; fs.c:2039      OR R0,R1
.org 0x2DA3
    BEQ +7 ; fs.c:2040      BEQ L_175
.org 0x2DA5
    LDI16 RP0,0x7208 ; fs.c:2042      LDI16 RP0,0x7208
.org 0x2DA9
    STXI16 [RP3+4],RP0 ; fs.c:2043      STXI16 [RP3+4],RP0
.org 0x2DAC
    LDXI16 RP0,[RP3+4] ; fs.c:2046      LDXI16 RP0,[RP3+4]
.org 0x2DAF
    OR R0,R1 ; fs.c:2047      OR R0,R1
.org 0x2DB1
    BEQ +11 ; fs.c:2048      BEQ L_179
.org 0x2DB3
    LDI16 RP0,0x0001 ; fs.c:2050      LDI16 RP0,0x0001
.org 0x2DB7
    LDI R1,0x00 ; fs.c:2051      LDI R1,0
.org 0x2DBA
    ST [0x8410],R0 ; fs.c:2052      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x2DBE
    LDXI16 RP0,[RP3+4] ; fs.c:2055      LDXI16 RP0,[RP3+4]
.org 0x2DC1
    JR +4 ; fs.c:2056      JR L_166
.org 0x2DC3
    LDI16 RP0,0x0000 ; fs.c:2058      LDI16 RP0,0
.org 0x2DC7
    LDI16 RP1,0x020E ; fs.c:2060      LDI16 RP1,526
.org 0x2DCB
    ADD16 RP3,RP1 ; fs.c:2061      ADD16 RP3,RP1
.org 0x2DCD
    RET ; fs.c:2062      RET
.org 0x2DCE
    LDI16 RP1,0x0010 ; fs.c:2066      LDI16 RP1,16
.org 0x2DD2
    SUB16 RP3,RP1 ; fs.c:2067      SUB16 RP3,RP1
.org 0x2DD4
    LDI16 RP1,0xA000 ; fs.c:2068      LDI16 RP1,0xA000
.org 0x2DD8
    CMP16 RP3,RP1 ; fs.c:2069      CMP16 RP3,RP1
.org 0x2DDA
    BHS +3 ; fs.c:2070      BHS +3
.org 0x2DDC
    JMP 0x438B ; fs.c:2071      JMP __frame_fault
.org 0x2DDF
    LDS16 RP0,[SP+4] ; fs.c:2072      LDS16 RP0,[SP+4]
.org 0x2DE2
    STXI16 [RP3+0],RP0 ; fs.c:2073      STXI16 [RP3+0],RP0
.org 0x2DE5
    LDS16 RP0,[SP+2] ; fs.c:2074      LDS16 RP0,[SP+2]
.org 0x2DE8
    STXI16 [RP3+2],RP0 ; fs.c:2075      STXI16 [RP3+2],RP0
.org 0x2DEB
    MOV16 RP0,RP3 ; fs.c:2078      MOV16 RP0,RP3
.org 0x2DED
    LDI16 RP1,0x0008 ; fs.c:2079      LDI16 RP1,8
.org 0x2DF1
    ADD16 RP1,RP3 ; fs.c:2080      ADD16 RP1,RP3
.org 0x2DF3
    CALL 0x438E ; fs.c:2081      CALL __os_copy4
.org 0x2DF6
    MOV16 RP0,RP1 ; fs.c:2082      MOV16 RP0,RP1
.org 0x2DF8
    LDXI16 RP1,[RP0+0] ; fs.c:2083      LDXI16 RP1,[RP0+0]
.org 0x2DFB
    PUSH16 RP1 ; fs.c:2084      PUSH16 RP1
.org 0x2DFD
    LDXI16 RP1,[RP0+2] ; fs.c:2085      LDXI16 RP1,[RP0+2]
.org 0x2E00
    PUSH16 RP1 ; fs.c:2086      PUSH16 RP1
.org 0x2E02
    CALL 0x2B51 ; fs.c:2087      CALL c_6C6567616C
.org 0x2E05
    ADJSP +4 ; fs.c:2088      ADJSP +4
.org 0x2E07
    OR R0,R1 ; fs.c:2089      OR R0,R1
.org 0x2E09
    LDI16 RP0,0x0000 ; fs.c:2090      LDI16 RP0,0
.org 0x2E0D
    BNE +2 ; fs.c:2091      BNE +2
.org 0x2E0F
    INC16 RP0 ; fs.c:2092      INC16 RP0
.org 0x2E11
    OR R0,R1 ; fs.c:2093      OR R0,R1
.org 0x2E13
    BEQ +6 ; fs.c:2094      BEQ L_184
.org 0x2E15
    LDI16 RP0,0x7202 ; fs.c:2096      LDI16 RP0,0x7202
.org 0x2E19
    JR +111 ; fs.c:2097      JR L_181
.org 0x2E1B
    LDI16 RP0,0x8415 ; fs.c:2099      LDI16 RP0,c_646174615F7374617274
.org 0x2E1F
    LDI16 RP1,0x0008 ; fs.c:2100      LDI16 RP1,8
.org 0x2E23
    ADD16 RP1,RP3 ; fs.c:2101      ADD16 RP1,RP3
.org 0x2E25
    CALL 0x438E ; fs.c:2102      CALL __os_copy4
.org 0x2E28
    MOV16 RP0,RP1 ; fs.c:2103      MOV16 RP0,RP1
.org 0x2E2A
    PUSH16 RP0 ; fs.c:2104      PUSH16 RP0
.org 0x2E2C
    MOV16 RP0,RP3 ; fs.c:2105      MOV16 RP0,RP3
.org 0x2E2E
    LDI16 RP1,0x000C ; fs.c:2106      LDI16 RP1,12
.org 0x2E32
    ADD16 RP1,RP3 ; fs.c:2107      ADD16 RP1,RP3
.org 0x2E34
    CALL 0x438E ; fs.c:2108      CALL __os_copy4
.org 0x2E37
    MOV16 RP0,RP1 ; fs.c:2109      MOV16 RP0,RP1
.org 0x2E39
    MOV16 RP1,RP0 ; fs.c:2110      MOV16 RP1,RP0
.org 0x2E3B
    POP16 RP0 ; fs.c:2111      POP16 RP0
.org 0x2E3D
    PUSH16 RP3 ; fs.c:2112      PUSH16 RP3
.org 0x2E3F
    LDXI16 RP2,[RP0+0] ; fs.c:2113      LDXI16 RP2,[RP0+0]
.org 0x2E42
    LDXI16 RP3,[RP1+0] ; fs.c:2114      LDXI16 RP3,[RP1+0]
.org 0x2E45
    ADD16 RP2,RP3 ; fs.c:2115      ADD16 RP2,RP3
.org 0x2E47
    STXI16 [RP0+0],RP2 ; fs.c:2116      STXI16 [RP0+0],RP2
.org 0x2E4A
    LDXI16 RP2,[RP0+2] ; fs.c:2117      LDXI16 RP2,[RP0+2]
.org 0x2E4D
    LDXI16 RP3,[RP1+2] ; fs.c:2118      LDXI16 RP3,[RP1+2]
.org 0x2E50
    ADC16 RP2,RP3 ; fs.c:2119      ADC16 RP2,RP3
.org 0x2E52
    STXI16 [RP0+2],RP2 ; fs.c:2120      STXI16 [RP0+2],RP2
.org 0x2E55
    POP16 RP3 ; fs.c:2121      POP16 RP3
.org 0x2E57
    LDI16 RP2,0x0002 ; fs.c:2122      LDI16 RP2,2
.org 0x2E5B
    LDXI16 RP1,[RP0+0] ; fs.c:2123      LDXI16 RP1,[RP0+0]
.org 0x2E5E
    SUB16 RP1,RP2 ; fs.c:2124      SUB16 RP1,RP2
.org 0x2E60
    STXI16 [RP0+0],RP1 ; fs.c:2125      STXI16 [RP0+0],RP1
.org 0x2E63
    LDI16 RP2,0x0000 ; fs.c:2126      LDI16 RP2,0
.org 0x2E67
    LDXI16 RP1,[RP0+2] ; fs.c:2127      LDXI16 RP1,[RP0+2]
.org 0x2E6A
    SBC16 RP1,RP2 ; fs.c:2128      SBC16 RP1,RP2
.org 0x2E6C
    STXI16 [RP0+2],RP1 ; fs.c:2129      STXI16 [RP0+2],RP1
.org 0x2E6F
    LDXI16 RP1,[RP0+0] ; fs.c:2130      LDXI16 RP1,[RP0+0]
.org 0x2E72
    PUSH16 RP1 ; fs.c:2131      PUSH16 RP1
.org 0x2E74
    LDXI16 RP1,[RP0+2] ; fs.c:2132      LDXI16 RP1,[RP0+2]
.org 0x2E77
    PUSH16 RP1 ; fs.c:2133      PUSH16 RP1
.org 0x2E79
    LDI16 RP0,0x8010 ; fs.c:2134      LDI16 RP0,c_736563746F72
.org 0x2E7D
    PUSH16 RP0 ; fs.c:2135      PUSH16 RP0
.org 0x2E7F
    CALL 0x2C40 ; fs.c:2136      CALL c_726561645F736563746F72
.org 0x2E82
    ADJSP +6 ; fs.c:2137      ADJSP +6
.org 0x2E84
    JR +4 ; fs.c:2138      JR L_181
.org 0x2E86
    LDI16 RP0,0x0000 ; fs.c:2140      LDI16 RP0,0
.org 0x2E8A
    LDI16 RP1,0x0010 ; fs.c:2142      LDI16 RP1,16
.org 0x2E8E
    ADD16 RP3,RP1 ; fs.c:2143      ADD16 RP3,RP1
.org 0x2E90
    RET ; fs.c:2144      RET
.org 0x2E91
    LDI16 RP1,0x0024 ; fs.c:2148      LDI16 RP1,36
.org 0x2E95
    SUB16 RP3,RP1 ; fs.c:2149      SUB16 RP3,RP1
.org 0x2E97
    LDI16 RP1,0xA000 ; fs.c:2150      LDI16 RP1,0xA000
.org 0x2E9B
    CMP16 RP3,RP1 ; fs.c:2151      CMP16 RP3,RP1
.org 0x2E9D
    BHS +3 ; fs.c:2152      BHS +3
.org 0x2E9F
    JMP 0x438B ; fs.c:2153      JMP __frame_fault
.org 0x2EA2
    LDS16 RP0,[SP+6] ; fs.c:2154      LDS16 RP0,[SP+6]
.org 0x2EA5
    STXI16 [RP3+0],RP0 ; fs.c:2155      STXI16 [RP3+0],RP0
.org 0x2EA8
    LDS16 RP0,[SP+4] ; fs.c:2156      LDS16 RP0,[SP+4]
.org 0x2EAB
    STXI16 [RP3+2],RP0 ; fs.c:2157      STXI16 [RP3+2],RP0
.org 0x2EAE
    LDS16 RP0,[SP+2] ; fs.c:2158      LDS16 RP0,[SP+2]
.org 0x2EB1
    STXI16 [RP3+4],RP0 ; fs.c:2159      STXI16 [RP3+4],RP0
.org 0x2EB4
    MOV16 RP0,RP3 ; fs.c:2164      MOV16 RP0,RP3
.org 0x2EB6
    LDI16 RP1,0x000C ; fs.c:2165      LDI16 RP1,12
.org 0x2EBA
    ADD16 RP1,RP3 ; fs.c:2166      ADD16 RP1,RP3
.org 0x2EBC
    CALL 0x438E ; fs.c:2167      CALL __os_copy4
.org 0x2EBF
    MOV16 RP0,RP1 ; fs.c:2168      MOV16 RP0,RP1
.org 0x2EC1
    LDXI16 RP1,[RP0+0] ; fs.c:2169      LDXI16 RP1,[RP0+0]
.org 0x2EC4
    PUSH16 RP1 ; fs.c:2170      PUSH16 RP1
.org 0x2EC6
    LDXI16 RP1,[RP0+2] ; fs.c:2171      LDXI16 RP1,[RP0+2]
.org 0x2EC9
    PUSH16 RP1 ; fs.c:2172      PUSH16 RP1
.org 0x2ECB
    LDI16 RP0,0x0008 ; fs.c:2173      LDI16 RP0,8
.org 0x2ECF
    ADD16 RP0,RP3 ; fs.c:2174      ADD16 RP0,RP3
.org 0x2ED1
    PUSH16 RP0 ; fs.c:2175      PUSH16 RP0
.org 0x2ED3
    CALL 0x3E16 ; fs.c:2176      CALL fn_fat_raw_86
.org 0x2ED6
    ADJSP +6 ; fs.c:2177      ADJSP +6
.org 0x2ED8
    STXI16 [RP3+6],RP0 ; fs.c:2178      STXI16 [RP3+6],RP0
.org 0x2EDB
    LDXI16 RP0,[RP3+6] ; fs.c:2179      LDXI16 RP0,[RP3+6]
.org 0x2EDE
    OR R0,R1 ; fs.c:2180      OR R0,R1
.org 0x2EE0
    BEQ +6 ; fs.c:2181      BEQ L_191
.org 0x2EE2
    LDXI16 RP0,[RP3+6] ; fs.c:2183      LDXI16 RP0,[RP3+6]
.org 0x2EE5
    JMP 0x30D1 ; fs.c:2184      JMP L_186
.org 0x2EE8
    LDI16 RP0,0x0008 ; fs.c:2187      LDI16 RP0,8
.org 0x2EEC
    ADD16 RP0,RP3 ; fs.c:2188      ADD16 RP0,RP3
.org 0x2EEE
    LDI16 RP1,0x000C ; fs.c:2189      LDI16 RP1,12
.org 0x2EF2
    ADD16 RP1,RP3 ; fs.c:2190      ADD16 RP1,RP3
.org 0x2EF4
    CALL 0x438E ; fs.c:2191      CALL __os_copy4
.org 0x2EF7
    MOV16 RP0,RP1 ; fs.c:2192      MOV16 RP0,RP1
.org 0x2EF9
    PUSH16 RP0 ; fs.c:2193      PUSH16 RP0
.org 0x2EFB
    LDI16 RP0,0x0010 ; fs.c:2194      LDI16 RP0,16
.org 0x2EFF
    ADD16 RP0,RP3 ; fs.c:2195      ADD16 RP0,RP3
.org 0x2F01
    LDI16 RP1,0xFFF8 ; fs.c:2196      LDI16 RP1,0xFFF8
.org 0x2F05
    STXI16 [RP0+0],RP1 ; fs.c:2197      STXI16 [RP0+0],RP1
.org 0x2F08
    LDI16 RP1,0x0FFF ; fs.c:2198      LDI16 RP1,0x0FFF
.org 0x2F0C
    STXI16 [RP0+2],RP1 ; fs.c:2199      STXI16 [RP0+2],RP1
.org 0x2F0F
    MOV16 RP1,RP0 ; fs.c:2200      MOV16 RP1,RP0
.org 0x2F11
    POP16 RP0 ; fs.c:2201      POP16 RP0
.org 0x2F13
    PUSH16 RP3 ; fs.c:2202      PUSH16 RP3
.org 0x2F15
    LDXI16 RP2,[RP0+2] ; fs.c:2203      LDXI16 RP2,[RP0+2]
.org 0x2F18
    LDXI16 RP3,[RP1+2] ; fs.c:2204      LDXI16 RP3,[RP1+2]
.org 0x2F1B
    CMP16 RP2,RP3 ; fs.c:2205      CMP16 RP2,RP3
.org 0x2F1D
    BLO +16 ; fs.c:2206      BLO L_195
.org 0x2F1F
    BNE +20 ; fs.c:2207      BNE L_196
.org 0x2F21
    LDXI16 RP2,[RP0+0] ; fs.c:2208      LDXI16 RP2,[RP0+0]
.org 0x2F24
    LDXI16 RP3,[RP1+0] ; fs.c:2209      LDXI16 RP3,[RP1+0]
.org 0x2F27
    CMP16 RP2,RP3 ; fs.c:2210      CMP16 RP2,RP3
.org 0x2F29
    BLO +4 ; fs.c:2211      BLO L_195
.org 0x2F2B
    BNE +8 ; fs.c:2212      BNE L_196
.org 0x2F2D
    JR +12 ; fs.c:2213      JR L_197
.org 0x2F2F
    LDI16 RP0,0x0000 ; fs.c:2215      LDI16 RP0,0
.org 0x2F33
    JR +10 ; fs.c:2216      JR L_198
.org 0x2F35
    LDI16 RP0,0x0001 ; fs.c:2218      LDI16 RP0,1
.org 0x2F39
    JR +4 ; fs.c:2219      JR L_198
.org 0x2F3B
    LDI16 RP0,0x0001 ; fs.c:2221      LDI16 RP0,1
.org 0x2F3F
    POP16 RP3 ; fs.c:2223      POP16 RP3
.org 0x2F41
    OR R0,R1 ; fs.c:2224      OR R0,R1
.org 0x2F43
    BEQ +29 ; fs.c:2225      BEQ L_193
.org 0x2F45
    LDI16 RP0,0x0014 ; fs.c:2227      LDI16 RP0,20
.org 0x2F49
    ADD16 RP0,RP3 ; fs.c:2228      ADD16 RP0,RP3
.org 0x2F4B
    LDI16 RP1,0xFFFF ; fs.c:2229      LDI16 RP1,0xFFFF
.org 0x2F4F
    STXI16 [RP0+0],RP1 ; fs.c:2230      STXI16 [RP0+0],RP1
.org 0x2F52
    LDI16 RP1,0x0FFF ; fs.c:2231      LDI16 RP1,0x0FFF
.org 0x2F56
    STXI16 [RP0+2],RP1 ; fs.c:2232      STXI16 [RP0+2],RP1
.org 0x2F59
    LDI16 RP1,0x0008 ; fs.c:2233      LDI16 RP1,8
.org 0x2F5D
    ADD16 RP1,RP3 ; fs.c:2234      ADD16 RP1,RP3
.org 0x2F5F
    CALL 0x438E ; fs.c:2235      CALL __os_copy4
.org 0x2F62
    LDI16 RP0,0x0008 ; fs.c:2238      LDI16 RP0,8
.org 0x2F66
    ADD16 RP0,RP3 ; fs.c:2239      ADD16 RP0,RP3
.org 0x2F68
    LDI16 RP1,0x000C ; fs.c:2240      LDI16 RP1,12
.org 0x2F6C
    ADD16 RP1,RP3 ; fs.c:2241      ADD16 RP1,RP3
.org 0x2F6E
    CALL 0x438E ; fs.c:2242      CALL __os_copy4
.org 0x2F71
    MOV16 RP0,RP1 ; fs.c:2243      MOV16 RP0,RP1
.org 0x2F73
    LDI R4,0x00 ; fs.c:2244      LDI R4,0
.org 0x2F76
    LDXI16 RP1,[RP0+0] ; fs.c:2245      LDXI16 RP1,[RP0+0]
.org 0x2F79
    OR R4,R2 ; fs.c:2246      OR R4,R2
.org 0x2F7B
    OR R4,R3 ; fs.c:2247      OR R4,R3
.org 0x2F7D
    LDXI16 RP1,[RP0+2] ; fs.c:2248      LDXI16 RP1,[RP0+2]
.org 0x2F80
    OR R4,R2 ; fs.c:2249      OR R4,R2
.org 0x2F82
    OR R4,R3 ; fs.c:2250      OR R4,R3
.org 0x2F84
    TEST R4,R4 ; fs.c:2251      TEST R4,R4
.org 0x2F86
    LDI16 RP0,0x0000 ; fs.c:2252      LDI16 RP0,0
.org 0x2F8A
    BEQ +2 ; fs.c:2253      BEQ +2
.org 0x2F8C
    INC16 RP0 ; fs.c:2254      INC16 RP0
.org 0x2F8E
    OR R0,R1 ; fs.c:2255      OR R0,R1
.org 0x2F90
    BEQ +101 ; fs.c:2256      BEQ L_203
.org 0x2F92
    LDI16 RP0,0x0008 ; fs.c:2258      LDI16 RP0,8
.org 0x2F96
    ADD16 RP0,RP3 ; fs.c:2259      ADD16 RP0,RP3
.org 0x2F98
    LDI16 RP1,0x0010 ; fs.c:2260      LDI16 RP1,16
.org 0x2F9C
    ADD16 RP1,RP3 ; fs.c:2261      ADD16 RP1,RP3
.org 0x2F9E
    CALL 0x438E ; fs.c:2262      CALL __os_copy4
.org 0x2FA1
    MOV16 RP0,RP1 ; fs.c:2263      MOV16 RP0,RP1
.org 0x2FA3
    PUSH16 RP0 ; fs.c:2264      PUSH16 RP0
.org 0x2FA5
    LDI16 RP0,0x0014 ; fs.c:2265      LDI16 RP0,20
.org 0x2FA9
    ADD16 RP0,RP3 ; fs.c:2266      ADD16 RP0,RP3
.org 0x2FAB
    LDI16 RP1,0xFFFF ; fs.c:2267      LDI16 RP1,0xFFFF
.org 0x2FAF
    STXI16 [RP0+0],RP1 ; fs.c:2268      STXI16 [RP0+0],RP1
.org 0x2FB2
    LDI16 RP1,0x0FFF ; fs.c:2269      LDI16 RP1,0x0FFF
.org 0x2FB6
    STXI16 [RP0+2],RP1 ; fs.c:2270      STXI16 [RP0+2],RP1
.org 0x2FB9
    MOV16 RP1,RP0 ; fs.c:2271      MOV16 RP1,RP0
.org 0x2FBB
    POP16 RP0 ; fs.c:2272      POP16 RP0
.org 0x2FBD
    PUSH16 RP3 ; fs.c:2273      PUSH16 RP3
.org 0x2FBF
    LDXI16 RP2,[RP0+2] ; fs.c:2274      LDXI16 RP2,[RP0+2]
.org 0x2FC2
    LDXI16 RP3,[RP1+2] ; fs.c:2275      LDXI16 RP3,[RP1+2]
.org 0x2FC5
    CMP16 RP2,RP3 ; fs.c:2276      CMP16 RP2,RP3
.org 0x2FC7
    BLO +16 ; fs.c:2277      BLO L_205
.org 0x2FC9
    BNE +20 ; fs.c:2278      BNE L_206
.org 0x2FCB
    LDXI16 RP2,[RP0+0] ; fs.c:2279      LDXI16 RP2,[RP0+0]
.org 0x2FCE
    LDXI16 RP3,[RP1+0] ; fs.c:2280      LDXI16 RP3,[RP1+0]
.org 0x2FD1
    CMP16 RP2,RP3 ; fs.c:2281      CMP16 RP2,RP3
.org 0x2FD3
    BLO +4 ; fs.c:2282      BLO L_205
.org 0x2FD5
    BNE +8 ; fs.c:2283      BNE L_206
.org 0x2FD7
    JR +12 ; fs.c:2284      JR L_207
.org 0x2FD9
    LDI16 RP0,0x0001 ; fs.c:2286      LDI16 RP0,1
.org 0x2FDD
    JR +10 ; fs.c:2287      JR L_208
.org 0x2FDF
    LDI16 RP0,0x0001 ; fs.c:2289      LDI16 RP0,1
.org 0x2FE3
    JR +4 ; fs.c:2290      JR L_208
.org 0x2FE5
    LDI16 RP0,0x0000 ; fs.c:2292      LDI16 RP0,0
.org 0x2FE9
    POP16 RP3 ; fs.c:2294      POP16 RP3
.org 0x2FEB
    OR R0,R1 ; fs.c:2295      OR R0,R1
.org 0x2FED
    LDI16 RP0,0x0000 ; fs.c:2296      LDI16 RP0,0
.org 0x2FF1
    BEQ +2 ; fs.c:2297      BEQ +2
.org 0x2FF3
    INC16 RP0 ; fs.c:2298      INC16 RP0
.org 0x2FF5
    JR +4 ; fs.c:2299      JR L_204
.org 0x2FF7
    LDI16 RP0,0x0000 ; fs.c:2301      LDI16 RP0,0
.org 0x2FFB
    OR R0,R1 ; fs.c:2303      OR R0,R1
.org 0x2FFD
    BNE +3 ; fs.c:2304      BNE +3
.org 0x2FFF
    JMP 0x309E ; fs.c:2305      JMP L_201
.org 0x3002
    LDI16 RP0,0x0008 ; fs.c:2306      LDI16 RP0,8
.org 0x3006
    ADD16 RP0,RP3 ; fs.c:2307      ADD16 RP0,RP3
.org 0x3008
    LDI16 RP1,0x0018 ; fs.c:2308      LDI16 RP1,24
.org 0x300C
    ADD16 RP1,RP3 ; fs.c:2309      ADD16 RP1,RP3
.org 0x300E
    CALL 0x438E ; fs.c:2310      CALL __os_copy4
.org 0x3011
    MOV16 RP0,RP1 ; fs.c:2311      MOV16 RP0,RP1
.org 0x3013
    LDXI16 RP1,[RP0+0] ; fs.c:2312      LDXI16 RP1,[RP0+0]
.org 0x3016
    PUSH16 RP1 ; fs.c:2313      PUSH16 RP1
.org 0x3018
    LDXI16 RP1,[RP0+2] ; fs.c:2314      LDXI16 RP1,[RP0+2]
.org 0x301B
    PUSH16 RP1 ; fs.c:2315      PUSH16 RP1
.org 0x301D
    CALL 0x2B51 ; fs.c:2316      CALL c_6C6567616C
.org 0x3020
    ADJSP +4 ; fs.c:2317      ADJSP +4
.org 0x3022
    OR R0,R1 ; fs.c:2318      OR R0,R1
.org 0x3024
    LDI16 RP0,0x0000 ; fs.c:2319      LDI16 RP0,0
.org 0x3028
    BNE +2 ; fs.c:2320      BNE +2
.org 0x302A
    INC16 RP0 ; fs.c:2321      INC16 RP0
.org 0x302C
    OR R0,R1 ; fs.c:2322      OR R0,R1
.org 0x302E
    BNE +94 ; fs.c:2323      BNE L_209
.org 0x3030
    LDI16 RP0,0x0008 ; fs.c:2325      LDI16 RP0,8
.org 0x3034
    ADD16 RP0,RP3 ; fs.c:2326      ADD16 RP0,RP3
.org 0x3036
    LDI16 RP1,0x001C ; fs.c:2327      LDI16 RP1,28
.org 0x303A
    ADD16 RP1,RP3 ; fs.c:2328      ADD16 RP1,RP3
.org 0x303C
    CALL 0x438E ; fs.c:2329      CALL __os_copy4
.org 0x303F
    MOV16 RP0,RP1 ; fs.c:2330      MOV16 RP0,RP1
.org 0x3041
    PUSH16 RP0 ; fs.c:2331      PUSH16 RP0
.org 0x3043
    MOV16 RP0,RP3 ; fs.c:2332      MOV16 RP0,RP3
.org 0x3045
    LDI16 RP1,0x0020 ; fs.c:2333      LDI16 RP1,32
.org 0x3049
    ADD16 RP1,RP3 ; fs.c:2334      ADD16 RP1,RP3
.org 0x304B
    CALL 0x438E ; fs.c:2335      CALL __os_copy4
.org 0x304E
    MOV16 RP0,RP1 ; fs.c:2336      MOV16 RP0,RP1
.org 0x3050
    MOV16 RP1,RP0 ; fs.c:2337      MOV16 RP1,RP0
.org 0x3052
    POP16 RP0 ; fs.c:2338      POP16 RP0
.org 0x3054
    PUSH16 RP3 ; fs.c:2339      PUSH16 RP3
.org 0x3056
    LDXI16 RP2,[RP0+2] ; fs.c:2340      LDXI16 RP2,[RP0+2]
.org 0x3059
    LDXI16 RP3,[RP1+2] ; fs.c:2341      LDXI16 RP3,[RP1+2]
.org 0x305C
    CMP16 RP2,RP3 ; fs.c:2342      CMP16 RP2,RP3
.org 0x305E
    BLO +16 ; fs.c:2343      BLO L_211
.org 0x3060
    BNE +20 ; fs.c:2344      BNE L_212
.org 0x3062
    LDXI16 RP2,[RP0+0] ; fs.c:2345      LDXI16 RP2,[RP0+0]
.org 0x3065
    LDXI16 RP3,[RP1+0] ; fs.c:2346      LDXI16 RP3,[RP1+0]
.org 0x3068
    CMP16 RP2,RP3 ; fs.c:2347      CMP16 RP2,RP3
.org 0x306A
    BLO +4 ; fs.c:2348      BLO L_211
.org 0x306C
    BNE +8 ; fs.c:2349      BNE L_212
.org 0x306E
    JR +12 ; fs.c:2350      JR L_213
.org 0x3070
    LDI16 RP0,0x0000 ; fs.c:2352      LDI16 RP0,0
.org 0x3074
    JR +10 ; fs.c:2353      JR L_214
.org 0x3076
    LDI16 RP0,0x0000 ; fs.c:2355      LDI16 RP0,0
.org 0x307A
    JR +4 ; fs.c:2356      JR L_214
.org 0x307C
    LDI16 RP0,0x0001 ; fs.c:2358      LDI16 RP0,1
.org 0x3080
    POP16 RP3 ; fs.c:2360      POP16 RP3
.org 0x3082
    OR R0,R1 ; fs.c:2361      OR R0,R1
.org 0x3084
    LDI16 RP0,0x0000 ; fs.c:2362      LDI16 RP0,0
.org 0x3088
    BEQ +2 ; fs.c:2363      BEQ +2
.org 0x308A
    INC16 RP0 ; fs.c:2364      INC16 RP0
.org 0x308C
    JR +4 ; fs.c:2365      JR L_210
.org 0x308E
    LDI16 RP0,0x0001 ; fs.c:2367      LDI16 RP0,1
.org 0x3092
    OR R0,R1 ; fs.c:2369      OR R0,R1
.org 0x3094
    LDI16 RP0,0x0000 ; fs.c:2370      LDI16 RP0,0
.org 0x3098
    BEQ +2 ; fs.c:2371      BEQ +2
.org 0x309A
    INC16 RP0 ; fs.c:2372      INC16 RP0
.org 0x309C
    JR +4 ; fs.c:2373      JR L_202
.org 0x309E
    LDI16 RP0,0x0000 ; fs.c:2375      LDI16 RP0,0
.org 0x30A2
    OR R0,R1 ; fs.c:2377      OR R0,R1
.org 0x30A4
    BEQ +6 ; fs.c:2378      BEQ L_199
.org 0x30A6
    LDI16 RP0,0x7202 ; fs.c:2380      LDI16 RP0,0x7202
.org 0x30AA
    JR +37 ; fs.c:2381      JR L_186
.org 0x30AC
    LDXI16 RP0,[RP3+4] ; fs.c:2384      LDXI16 RP0,[RP3+4]
.org 0x30AF
    PUSH16 RP0 ; fs.c:2385      PUSH16 RP0
.org 0x30B1
    LDI16 RP0,0x0008 ; fs.c:2386      LDI16 RP0,8
.org 0x30B5
    ADD16 RP0,RP3 ; fs.c:2387      ADD16 RP0,RP3
.org 0x30B7
    LDI16 RP1,0x000C ; fs.c:2388      LDI16 RP1,12
.org 0x30BB
    ADD16 RP1,RP3 ; fs.c:2389      ADD16 RP1,RP3
.org 0x30BD
    CALL 0x438E ; fs.c:2390      CALL __os_copy4
.org 0x30C0
    MOV16 RP0,RP1 ; fs.c:2391      MOV16 RP0,RP1
.org 0x30C2
    POP16 RP1 ; fs.c:2392      POP16 RP1
.org 0x30C4
    CALL 0x438E ; fs.c:2393      CALL __os_copy4
.org 0x30C7
    LDI16 RP0,0x0000 ; fs.c:2394      LDI16 RP0,0x0000
.org 0x30CB
    JR +4 ; fs.c:2395      JR L_186
.org 0x30CD
    LDI16 RP0,0x0000 ; fs.c:2397      LDI16 RP0,0
.org 0x30D1
    LDI16 RP1,0x0024 ; fs.c:2399      LDI16 RP1,36
.org 0x30D5
    ADD16 RP3,RP1 ; fs.c:2400      ADD16 RP3,RP1
.org 0x30D7
    RET ; fs.c:2401      RET
.org 0x30D8
    LDI16 RP1,0x0026 ; fs.c:2405      LDI16 RP1,38
.org 0x30DC
    SUB16 RP3,RP1 ; fs.c:2406      SUB16 RP3,RP1
.org 0x30DE
    LDI16 RP1,0xA000 ; fs.c:2407      LDI16 RP1,0xA000
.org 0x30E2
    CMP16 RP3,RP1 ; fs.c:2408      CMP16 RP3,RP1
.org 0x30E4
    BHS +3 ; fs.c:2409      BHS +3
.org 0x30E6
    JMP 0x438B ; fs.c:2410      JMP __frame_fault
.org 0x30E9
    LDS16 RP0,[SP+12] ; fs.c:2411      LDS16 RP0,[SP+12]
.org 0x30EC
    STXI16 [RP3+0],RP0 ; fs.c:2412      STXI16 [RP3+0],RP0
.org 0x30EF
    LDS16 RP0,[SP+10] ; fs.c:2413      LDS16 RP0,[SP+10]
.org 0x30F2
    STXI16 [RP3+2],RP0 ; fs.c:2414      STXI16 [RP3+2],RP0
.org 0x30F5
    LDS16 RP0,[SP+8] ; fs.c:2415      LDS16 RP0,[SP+8]
.org 0x30F8
    STXI16 [RP3+4],RP0 ; fs.c:2416      STXI16 [RP3+4],RP0
.org 0x30FB
    LDS16 RP0,[SP+6] ; fs.c:2417      LDS16 RP0,[SP+6]
.org 0x30FE
    STXI16 [RP3+6],RP0 ; fs.c:2418      STXI16 [RP3+6],RP0
.org 0x3101
    LDS16 RP0,[SP+4] ; fs.c:2419      LDS16 RP0,[SP+4]
.org 0x3104
    STXI16 [RP3+8],RP0 ; fs.c:2420      STXI16 [RP3+8],RP0
.org 0x3107
    LDS16 RP0,[SP+2] ; fs.c:2421      LDS16 RP0,[SP+2]
.org 0x310A
    STXI16 [RP3+10],RP0 ; fs.c:2422      STXI16 [RP3+10],RP0
.org 0x310D
    LD R0,[0x8410] ; fs.c:2431      LD R0,[c_77726974655F6C6F636B6564]
.org 0x3111
    LDI R1,0x00 ; fs.c:2432      LDI R1,0
.org 0x3114
    OR R0,R1 ; fs.c:2433      OR R0,R1
.org 0x3116
    BEQ +7 ; fs.c:2434      BEQ L_224
.org 0x3118
    LDI16 RP0,0x7206 ; fs.c:2436      LDI16 RP0,0x7206
.org 0x311C
    JMP 0x33D5 ; fs.c:2437      JMP L_215
.org 0x311F
    MOV16 RP0,RP3 ; fs.c:2440      MOV16 RP0,RP3
.org 0x3121
    LDI16 RP1,0x001E ; fs.c:2441      LDI16 RP1,30
.org 0x3125
    ADD16 RP1,RP3 ; fs.c:2442      ADD16 RP1,RP3
.org 0x3127
    CALL 0x438E ; fs.c:2443      CALL __os_copy4
.org 0x312A
    MOV16 RP0,RP1 ; fs.c:2444      MOV16 RP0,RP1
.org 0x312C
    LDXI16 RP1,[RP0+0] ; fs.c:2445      LDXI16 RP1,[RP0+0]
.org 0x312F
    PUSH16 RP1 ; fs.c:2446      PUSH16 RP1
.org 0x3131
    LDXI16 RP1,[RP0+2] ; fs.c:2447      LDXI16 RP1,[RP0+2]
.org 0x3134
    PUSH16 RP1 ; fs.c:2448      PUSH16 RP1
.org 0x3136
    LDI16 RP0,0x000C ; fs.c:2449      LDI16 RP0,12
.org 0x313A
    ADD16 RP0,RP3 ; fs.c:2450      ADD16 RP0,RP3
.org 0x313C
    PUSH16 RP0 ; fs.c:2451      PUSH16 RP0
.org 0x313E
    CALL 0x2E91 ; fs.c:2452      CALL c_6661745F676574
.org 0x3141
    ADJSP +6 ; fs.c:2453      ADJSP +6
.org 0x3143
    STXI16 [RP3+26],RP0 ; fs.c:2454      STXI16 [RP3+26],RP0
.org 0x3146
    LDXI16 RP0,[RP3+26] ; fs.c:2455      LDXI16 RP0,[RP3+26]
.org 0x3149
    OR R0,R1 ; fs.c:2456      OR R0,R1
.org 0x314B
    BEQ +6 ; fs.c:2457      BEQ L_226
.org 0x314D
    LDXI16 RP0,[RP3+26] ; fs.c:2459      LDXI16 RP0,[RP3+26]
.org 0x3150
    JMP 0x33D5 ; fs.c:2460      JMP L_215
.org 0x3153
    LDI16 RP0,0x000C ; fs.c:2463      LDI16 RP0,12
.org 0x3157
    ADD16 RP0,RP3 ; fs.c:2464      ADD16 RP0,RP3
.org 0x3159
    LDI16 RP1,0x001E ; fs.c:2465      LDI16 RP1,30
.org 0x315D
    ADD16 RP1,RP3 ; fs.c:2466      ADD16 RP1,RP3
.org 0x315F
    CALL 0x438E ; fs.c:2467      CALL __os_copy4
.org 0x3162
    MOV16 RP0,RP1 ; fs.c:2468      MOV16 RP0,RP1
.org 0x3164
    PUSH16 RP0 ; fs.c:2469      PUSH16 RP0
.org 0x3166
    LDI16 RP0,0x0004 ; fs.c:2470      LDI16 RP0,4
.org 0x316A
    ADD16 RP0,RP3 ; fs.c:2471      ADD16 RP0,RP3
.org 0x316C
    LDI16 RP1,0x0022 ; fs.c:2472      LDI16 RP1,34
.org 0x3170
    ADD16 RP1,RP3 ; fs.c:2473      ADD16 RP1,RP3
.org 0x3172
    CALL 0x438E ; fs.c:2474      CALL __os_copy4
.org 0x3175
    MOV16 RP0,RP1 ; fs.c:2475      MOV16 RP0,RP1
.org 0x3177
    MOV16 RP1,RP0 ; fs.c:2476      MOV16 RP1,RP0
.org 0x3179
    POP16 RP0 ; fs.c:2477      POP16 RP0
.org 0x317B
    PUSH16 RP3 ; fs.c:2478      PUSH16 RP3
.org 0x317D
    LDXI16 RP2,[RP0+2] ; fs.c:2479      LDXI16 RP2,[RP0+2]
.org 0x3180
    LDXI16 RP3,[RP1+2] ; fs.c:2480      LDXI16 RP3,[RP1+2]
.org 0x3183
    CMP16 RP2,RP3 ; fs.c:2481      CMP16 RP2,RP3
.org 0x3185
    BLO +16 ; fs.c:2482      BLO L_230
.org 0x3187
    BNE +20 ; fs.c:2483      BNE L_231
.org 0x3189
    LDXI16 RP2,[RP0+0] ; fs.c:2484      LDXI16 RP2,[RP0+0]
.org 0x318C
    LDXI16 RP3,[RP1+0] ; fs.c:2485      LDXI16 RP3,[RP1+0]
.org 0x318F
    CMP16 RP2,RP3 ; fs.c:2486      CMP16 RP2,RP3
.org 0x3191
    BLO +4 ; fs.c:2487      BLO L_230
.org 0x3193
    BNE +8 ; fs.c:2488      BNE L_231
.org 0x3195
    JR +12 ; fs.c:2489      JR L_232
.org 0x3197
    LDI16 RP0,0x0001 ; fs.c:2491      LDI16 RP0,1
.org 0x319B
    JR +10 ; fs.c:2492      JR L_233
.org 0x319D
    LDI16 RP0,0x0001 ; fs.c:2494      LDI16 RP0,1
.org 0x31A1
    JR +4 ; fs.c:2495      JR L_233
.org 0x31A3
    LDI16 RP0,0x0000 ; fs.c:2497      LDI16 RP0,0
.org 0x31A7
    POP16 RP3 ; fs.c:2499      POP16 RP3
.org 0x31A9
    OR R0,R1 ; fs.c:2500      OR R0,R1
.org 0x31AB
    BEQ +7 ; fs.c:2501      BEQ L_228
.org 0x31AD
    LDI16 RP0,0x7202 ; fs.c:2503      LDI16 RP0,0x7202
.org 0x31B1
    JMP 0x33D5 ; fs.c:2504      JMP L_215
.org 0x31B4
    LDI16 RP0,0x0000 ; fs.c:2507      LDI16 RP0,0x0000
.org 0x31B8
    LDI R1,0x00 ; fs.c:2508      LDI R1,0
.org 0x31BB
    ST [0x8831],R0 ; fs.c:2509      ST [g_cache_valid_2081+0],R0
.org 0x31BF
    LDI16 RP0,0x8419 ; fs.c:2510      LDI16 RP0,c_6661745F7374617274
.org 0x31C3
    LDI16 RP1,0x001E ; fs.c:2511      LDI16 RP1,30
.org 0x31C7
    ADD16 RP1,RP3 ; fs.c:2512      ADD16 RP1,RP3
.org 0x31C9
    CALL 0x438E ; fs.c:2513      CALL __os_copy4
.org 0x31CC
    MOV16 RP0,RP1 ; fs.c:2514      MOV16 RP0,RP1
.org 0x31CE
    PUSH16 RP0 ; fs.c:2515      PUSH16 RP0
.org 0x31D0
    MOV16 RP0,RP3 ; fs.c:2516      MOV16 RP0,RP3
.org 0x31D2
    LDI16 RP1,0x0022 ; fs.c:2517      LDI16 RP1,34
.org 0x31D6
    ADD16 RP1,RP3 ; fs.c:2518      ADD16 RP1,RP3
.org 0x31D8
    CALL 0x438E ; fs.c:2519      CALL __os_copy4
.org 0x31DB
    MOV16 RP0,RP1 ; fs.c:2520      MOV16 RP0,RP1
.org 0x31DD
    LDI R2,0x07 ; fs.c:2521      LDI R2,7
.org 0x31E0
    ANDI R2,0x1F ; fs.c:2522      ANDI R2,31
.org 0x31E3
    BEQ +36 ; fs.c:2523      BEQ L_235
.org 0x31E5
    LDXI R4,[RP0+3] ; fs.c:2525      LDXI R4,[RP0+3]
.org 0x31E8
    SHR R4 ; fs.c:2526      SHR R4
.org 0x31EA
    STXI [RP0+3],R4 ; fs.c:2527      STXI [RP0+3],R4
.org 0x31ED
    LDXI R4,[RP0+2] ; fs.c:2528      LDXI R4,[RP0+2]
.org 0x31F0
    RCR R4 ; fs.c:2529      RCR R4
.org 0x31F2
    STXI [RP0+2],R4 ; fs.c:2530      STXI [RP0+2],R4
.org 0x31F5
    LDXI R4,[RP0+1] ; fs.c:2531      LDXI R4,[RP0+1]
.org 0x31F8
    RCR R4 ; fs.c:2532      RCR R4
.org 0x31FA
    STXI [RP0+1],R4 ; fs.c:2533      STXI [RP0+1],R4
.org 0x31FD
    LDXI R4,[RP0+0] ; fs.c:2534      LDXI R4,[RP0+0]
.org 0x3200
    RCR R4 ; fs.c:2535      RCR R4
.org 0x3202
    STXI [RP0+0],R4 ; fs.c:2536      STXI [RP0+0],R4
.org 0x3205
    DEC R2 ; fs.c:2537      DEC R2
.org 0x3207
    BNE -36 ; fs.c:2538      BNE L_234
.org 0x3209
    MOV16 RP1,RP0 ; fs.c:2540      MOV16 RP1,RP0
.org 0x320B
    POP16 RP0 ; fs.c:2541      POP16 RP0
.org 0x320D
    PUSH16 RP3 ; fs.c:2542      PUSH16 RP3
.org 0x320F
    LDXI16 RP2,[RP0+0] ; fs.c:2543      LDXI16 RP2,[RP0+0]
.org 0x3212
    LDXI16 RP3,[RP1+0] ; fs.c:2544      LDXI16 RP3,[RP1+0]
.org 0x3215
    ADD16 RP2,RP3 ; fs.c:2545      ADD16 RP2,RP3
.org 0x3217
    STXI16 [RP0+0],RP2 ; fs.c:2546      STXI16 [RP0+0],RP2
.org 0x321A
    LDXI16 RP2,[RP0+2] ; fs.c:2547      LDXI16 RP2,[RP0+2]
.org 0x321D
    LDXI16 RP3,[RP1+2] ; fs.c:2548      LDXI16 RP3,[RP1+2]
.org 0x3220
    ADC16 RP2,RP3 ; fs.c:2549      ADC16 RP2,RP3
.org 0x3222
    STXI16 [RP0+2],RP2 ; fs.c:2550      STXI16 [RP0+2],RP2
.org 0x3225
    POP16 RP3 ; fs.c:2551      POP16 RP3
.org 0x3227
    LDI16 RP1,0x0010 ; fs.c:2552      LDI16 RP1,16
.org 0x322B
    ADD16 RP1,RP3 ; fs.c:2553      ADD16 RP1,RP3
.org 0x322D
    CALL 0x438E ; fs.c:2554      CALL __os_copy4
.org 0x3230
    MOV16 RP0,RP3 ; fs.c:2555      MOV16 RP0,RP3
.org 0x3232
    LDI16 RP1,0x001E ; fs.c:2556      LDI16 RP1,30
.org 0x3236
    ADD16 RP1,RP3 ; fs.c:2557      ADD16 RP1,RP3
.org 0x3238
    CALL 0x438E ; fs.c:2558      CALL __os_copy4
.org 0x323B
    MOV16 RP0,RP1 ; fs.c:2559      MOV16 RP0,RP1
.org 0x323D
    LDX16 RP0,[RP0] ; fs.c:2560      LDX16 RP0,[RP0]
.org 0x323F
    ANDI R0,0x7F ; fs.c:2561      ANDI R0,127
.org 0x3242
    LDI R1,0x00 ; fs.c:2562      LDI R1,0
.org 0x3245
    SHL R0 ; fs.c:2563      SHL R0
.org 0x3247
    RCL R1 ; fs.c:2564      RCL R1
.org 0x3249
    SHL R0 ; fs.c:2565      SHL R0
.org 0x324B
    RCL R1 ; fs.c:2566      RCL R1
.org 0x324D
    STXI16 [RP3+24],RP0 ; fs.c:2567      STXI16 [RP3+24],RP0
.org 0x3250
    LDI16 RP0,0x0000 ; fs.c:2569      LDI16 RP0,0x0000
.org 0x3254
    STXI16 [RP3+28],RP0 ; fs.c:2570      STXI16 [RP3+28],RP0
.org 0x3257
    LDXI16 RP0,[RP3+28] ; fs.c:2572      LDXI16 RP0,[RP3+28]
.org 0x325A
    LDI16 RP1,0x0002 ; fs.c:2573      LDI16 RP1,0x0002
.org 0x325E
    CMP16 RP0,RP1 ; fs.c:2574      CMP16 RP0,RP1
.org 0x3260
    BLO +3 ; fs.c:2575      BLO +3
.org 0x3262
    JMP 0x33CB ; fs.c:2576      JMP L_239
.org 0x3265
    LDI16 RP0,0x0010 ; fs.c:2578      LDI16 RP0,16
.org 0x3269
    ADD16 RP0,RP3 ; fs.c:2579      ADD16 RP0,RP3
.org 0x326B
    LDI16 RP1,0x001E ; fs.c:2580      LDI16 RP1,30
.org 0x326F
    ADD16 RP1,RP3 ; fs.c:2581      ADD16 RP1,RP3
.org 0x3271
    CALL 0x438E ; fs.c:2582      CALL __os_copy4
.org 0x3274
    MOV16 RP0,RP1 ; fs.c:2583      MOV16 RP0,RP1
.org 0x3276
    LDXI16 RP1,[RP0+0] ; fs.c:2584      LDXI16 RP1,[RP0+0]
.org 0x3279
    PUSH16 RP1 ; fs.c:2585      PUSH16 RP1
.org 0x327B
    LDXI16 RP1,[RP0+2] ; fs.c:2586      LDXI16 RP1,[RP0+2]
.org 0x327E
    PUSH16 RP1 ; fs.c:2587      PUSH16 RP1
.org 0x3280
    LDI16 RP0,0x8010 ; fs.c:2588      LDI16 RP0,c_736563746F72
.org 0x3284
    PUSH16 RP0 ; fs.c:2589      PUSH16 RP0
.org 0x3286
    CALL 0x2C40 ; fs.c:2590      CALL c_726561645F736563746F72
.org 0x3289
    ADJSP +6 ; fs.c:2591      ADJSP +6
.org 0x328B
    STXI16 [RP3+26],RP0 ; fs.c:2592      STXI16 [RP3+26],RP0
.org 0x328E
    LDXI16 RP0,[RP3+26] ; fs.c:2593      LDXI16 RP0,[RP3+26]
.org 0x3291
    OR R0,R1 ; fs.c:2594      OR R0,R1
.org 0x3293
    BEQ +17 ; fs.c:2595      BEQ L_241
.org 0x3295
    LDI16 RP0,0x0001 ; fs.c:2597      LDI16 RP0,0x0001
.org 0x3299
    LDI R1,0x00 ; fs.c:2598      LDI R1,0
.org 0x329C
    ST [0x8410],R0 ; fs.c:2599      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x32A0
    LDXI16 RP0,[RP3+26] ; fs.c:2600      LDXI16 RP0,[RP3+26]
.org 0x32A3
    JMP 0x33D5 ; fs.c:2601      JMP L_215
.org 0x32A6
    LDI16 RP0,0x001E ; fs.c:2605      LDI16 RP0,30
.org 0x32AA
    ADD16 RP0,RP3 ; fs.c:2606      ADD16 RP0,RP3
.org 0x32AC
    PUSH16 RP0 ; fs.c:2607      PUSH16 RP0
.org 0x32AE
    LDI16 RP0,0x8010 ; fs.c:2608      LDI16 RP0,c_736563746F72
.org 0x32B2
    LDXI16 RP1,[RP3+24] ; fs.c:2609      LDXI16 RP1,[RP3+24]
.org 0x32B5
    ADD16 RP0,RP1 ; fs.c:2610      ADD16 RP0,RP1
.org 0x32B7
    PUSH16 RP0 ; fs.c:2611      PUSH16 RP0
.org 0x32B9
    CALL 0x273A ; fs.c:2612      CALL c_6765743332
.org 0x32BC
    ADJSP +4 ; fs.c:2613      ADJSP +4
.org 0x32BE
    LDI16 RP0,0x001E ; fs.c:2614      LDI16 RP0,30
.org 0x32C2
    ADD16 RP0,RP3 ; fs.c:2615      ADD16 RP0,RP3
.org 0x32C4
    LDI R4,0x00 ; fs.c:2616      LDI R4,0
.org 0x32C7
    STXI [RP0+0],R4 ; fs.c:2617      STXI [RP0+0],R4
.org 0x32CA
    LDI R4,0x00 ; fs.c:2618      LDI R4,0
.org 0x32CD
    STXI [RP0+1],R4 ; fs.c:2619      STXI [RP0+1],R4
.org 0x32D0
    LDI R4,0x00 ; fs.c:2620      LDI R4,0
.org 0x32D3
    STXI [RP0+2],R4 ; fs.c:2621      STXI [RP0+2],R4
.org 0x32D6
    LDXI R4,[RP0+3] ; fs.c:2622      LDXI R4,[RP0+3]
.org 0x32D9
    ANDI R4,0xF0 ; fs.c:2623      ANDI R4,240
.org 0x32DC
    STXI [RP0+3],R4 ; fs.c:2624      STXI [RP0+3],R4
.org 0x32DF
    LDI16 RP1,0x0014 ; fs.c:2625      LDI16 RP1,20
.org 0x32E3
    ADD16 RP1,RP3 ; fs.c:2626      ADD16 RP1,RP3
.org 0x32E5
    CALL 0x438E ; fs.c:2627      CALL __os_copy4
.org 0x32E8
    LDI16 RP0,0x8010 ; fs.c:2628      LDI16 RP0,c_736563746F72
.org 0x32EC
    LDXI16 RP1,[RP3+24] ; fs.c:2629      LDXI16 RP1,[RP3+24]
.org 0x32EF
    ADD16 RP0,RP1 ; fs.c:2630      ADD16 RP0,RP1
.org 0x32F1
    PUSH16 RP0 ; fs.c:2631      PUSH16 RP0
.org 0x32F3
    LDI16 RP0,0x0014 ; fs.c:2632      LDI16 RP0,20
.org 0x32F7
    ADD16 RP0,RP3 ; fs.c:2633      ADD16 RP0,RP3
.org 0x32F9
    LDI16 RP1,0x001E ; fs.c:2634      LDI16 RP1,30
.org 0x32FD
    ADD16 RP1,RP3 ; fs.c:2635      ADD16 RP1,RP3
.org 0x32FF
    CALL 0x438E ; fs.c:2636      CALL __os_copy4
.org 0x3302
    MOV16 RP0,RP1 ; fs.c:2637      MOV16 RP0,RP1
.org 0x3304
    PUSH16 RP0 ; fs.c:2638      PUSH16 RP0
.org 0x3306
    LDI16 RP0,0x0008 ; fs.c:2639      LDI16 RP0,8
.org 0x330A
    ADD16 RP0,RP3 ; fs.c:2640      ADD16 RP0,RP3
.org 0x330C
    LDI16 RP1,0x0022 ; fs.c:2641      LDI16 RP1,34
.org 0x3310
    ADD16 RP1,RP3 ; fs.c:2642      ADD16 RP1,RP3
.org 0x3312
    CALL 0x438E ; fs.c:2643      CALL __os_copy4
.org 0x3315
    MOV16 RP0,RP1 ; fs.c:2644      MOV16 RP0,RP1
.org 0x3317
    MOV16 RP1,RP0 ; fs.c:2645      MOV16 RP1,RP0
.org 0x3319
    POP16 RP0 ; fs.c:2646      POP16 RP0
.org 0x331B
    PUSH16 RP3 ; fs.c:2647      PUSH16 RP3
.org 0x331D
    LDXI16 RP2,[RP0+0] ; fs.c:2648      LDXI16 RP2,[RP0+0]
.org 0x3320
    LDXI16 RP3,[RP1+0] ; fs.c:2649      LDXI16 RP3,[RP1+0]
.org 0x3323
    OR R4,R6 ; fs.c:2650      OR R4,R6
.org 0x3325
    OR R5,R7 ; fs.c:2651      OR R5,R7
.org 0x3327
    STXI16 [RP0+0],RP2 ; fs.c:2652      STXI16 [RP0+0],RP2
.org 0x332A
    LDXI16 RP2,[RP0+2] ; fs.c:2653      LDXI16 RP2,[RP0+2]
.org 0x332D
    LDXI16 RP3,[RP1+2] ; fs.c:2654      LDXI16 RP3,[RP1+2]
.org 0x3330
    OR R4,R6 ; fs.c:2655      OR R4,R6
.org 0x3332
    OR R5,R7 ; fs.c:2656      OR R5,R7
.org 0x3334
    STXI16 [RP0+2],RP2 ; fs.c:2657      STXI16 [RP0+2],RP2
.org 0x3337
    POP16 RP3 ; fs.c:2658      POP16 RP3
.org 0x3339
    LDXI16 RP1,[RP0+0] ; fs.c:2659      LDXI16 RP1,[RP0+0]
.org 0x333C
    PUSH16 RP1 ; fs.c:2660      PUSH16 RP1
.org 0x333E
    LDXI16 RP1,[RP0+2] ; fs.c:2661      LDXI16 RP1,[RP0+2]
.org 0x3341
    PUSH16 RP1 ; fs.c:2662      PUSH16 RP1
.org 0x3343
    CALL 0x2960 ; fs.c:2663      CALL c_7075743332
.org 0x3346
    ADJSP +6 ; fs.c:2664      ADJSP +6
.org 0x3348
    LDI16 RP0,0x0010 ; fs.c:2666      LDI16 RP0,16
.org 0x334C
    ADD16 RP0,RP3 ; fs.c:2667      ADD16 RP0,RP3
.org 0x334E
    LDI16 RP1,0x001E ; fs.c:2668      LDI16 RP1,30
.org 0x3352
    ADD16 RP1,RP3 ; fs.c:2669      ADD16 RP1,RP3
.org 0x3354
    CALL 0x438E ; fs.c:2670      CALL __os_copy4
.org 0x3357
    MOV16 RP0,RP1 ; fs.c:2671      MOV16 RP0,RP1
.org 0x3359
    LDXI16 RP1,[RP0+0] ; fs.c:2672      LDXI16 RP1,[RP0+0]
.org 0x335C
    PUSH16 RP1 ; fs.c:2673      PUSH16 RP1
.org 0x335E
    LDXI16 RP1,[RP0+2] ; fs.c:2674      LDXI16 RP1,[RP0+2]
.org 0x3361
    PUSH16 RP1 ; fs.c:2675      PUSH16 RP1
.org 0x3363
    CALL 0x2CB1 ; fs.c:2676      CALL c_77726974655F736563746F72
.org 0x3366
    ADJSP +4 ; fs.c:2677      ADJSP +4
.org 0x3368
    STXI16 [RP3+26],RP0 ; fs.c:2678      STXI16 [RP3+26],RP0
.org 0x336B
    LDXI16 RP0,[RP3+26] ; fs.c:2679      LDXI16 RP0,[RP3+26]
.org 0x336E
    OR R0,R1 ; fs.c:2680      OR R0,R1
.org 0x3370
    BEQ +5 ; fs.c:2681      BEQ L_244
.org 0x3372
    LDXI16 RP0,[RP3+26] ; fs.c:2683      LDXI16 RP0,[RP3+26]
.org 0x3375
    JR +94 ; fs.c:2684      JR L_215
.org 0x3377
    LDI16 RP0,0x0010 ; fs.c:2686      LDI16 RP0,16
.org 0x337B
    ADD16 RP0,RP3 ; fs.c:2687      ADD16 RP0,RP3
.org 0x337D
    LDI16 RP1,0x001E ; fs.c:2688      LDI16 RP1,30
.org 0x3381
    ADD16 RP1,RP3 ; fs.c:2689      ADD16 RP1,RP3
.org 0x3383
    CALL 0x438E ; fs.c:2690      CALL __os_copy4
.org 0x3386
    MOV16 RP0,RP1 ; fs.c:2691      MOV16 RP0,RP1
.org 0x3388
    PUSH16 RP0 ; fs.c:2692      PUSH16 RP0
.org 0x338A
    LDI16 RP0,0x841D ; fs.c:2693      LDI16 RP0,c_6661745F73697A65
.org 0x338E
    LDI16 RP1,0x0022 ; fs.c:2694      LDI16 RP1,34
.org 0x3392
    ADD16 RP1,RP3 ; fs.c:2695      ADD16 RP1,RP3
.org 0x3394
    CALL 0x438E ; fs.c:2696      CALL __os_copy4
.org 0x3397
    MOV16 RP0,RP1 ; fs.c:2697      MOV16 RP0,RP1
.org 0x3399
    MOV16 RP1,RP0 ; fs.c:2698      MOV16 RP1,RP0
.org 0x339B
    POP16 RP0 ; fs.c:2699      POP16 RP0
.org 0x339D
    PUSH16 RP3 ; fs.c:2700      PUSH16 RP3
.org 0x339F
    LDXI16 RP2,[RP0+0] ; fs.c:2701      LDXI16 RP2,[RP0+0]
.org 0x33A2
    LDXI16 RP3,[RP1+0] ; fs.c:2702      LDXI16 RP3,[RP1+0]
.org 0x33A5
    ADD16 RP2,RP3 ; fs.c:2703      ADD16 RP2,RP3
.org 0x33A7
    STXI16 [RP0+0],RP2 ; fs.c:2704      STXI16 [RP0+0],RP2
.org 0x33AA
    LDXI16 RP2,[RP0+2] ; fs.c:2705      LDXI16 RP2,[RP0+2]
.org 0x33AD
    LDXI16 RP3,[RP1+2] ; fs.c:2706      LDXI16 RP3,[RP1+2]
.org 0x33B0
    ADC16 RP2,RP3 ; fs.c:2707      ADC16 RP2,RP3
.org 0x33B2
    STXI16 [RP0+2],RP2 ; fs.c:2708      STXI16 [RP0+2],RP2
.org 0x33B5
    POP16 RP3 ; fs.c:2709      POP16 RP3
.org 0x33B7
    LDI16 RP1,0x0010 ; fs.c:2710      LDI16 RP1,16
.org 0x33BB
    ADD16 RP1,RP3 ; fs.c:2711      ADD16 RP1,RP3
.org 0x33BD
    CALL 0x438E ; fs.c:2712      CALL __os_copy4
.org 0x33C0
    LDXI16 RP0,[RP3+28] ; fs.c:2716      LDXI16 RP0,[RP3+28]
.org 0x33C3
    INC16 RP0 ; fs.c:2717      INC16 RP0
.org 0x33C5
    STXI16 [RP3+28],RP0 ; fs.c:2718      STXI16 [RP3+28],RP0
.org 0x33C8
    JMP 0x3257 ; fs.c:2719      JMP L_237
.org 0x33CB
    LDI16 RP0,0x0000 ; fs.c:2723      LDI16 RP0,0x0000
.org 0x33CF
    JR +4 ; fs.c:2724      JR L_215
.org 0x33D1
    LDI16 RP0,0x0000 ; fs.c:2726      LDI16 RP0,0
.org 0x33D5
    LDI16 RP1,0x0026 ; fs.c:2728      LDI16 RP1,38
.org 0x33D9
    ADD16 RP3,RP1 ; fs.c:2729      ADD16 RP3,RP1
.org 0x33DB
    RET ; fs.c:2730      RET
.org 0x33DC
    LDI16 RP1,0x0020 ; fs.c:2734      LDI16 RP1,32
.org 0x33E0
    SUB16 RP3,RP1 ; fs.c:2735      SUB16 RP3,RP1
.org 0x33E2
    LDI16 RP1,0xA000 ; fs.c:2736      LDI16 RP1,0xA000
.org 0x33E6
    CMP16 RP3,RP1 ; fs.c:2737      CMP16 RP3,RP1
.org 0x33E8
    BHS +3 ; fs.c:2738      BHS +3
.org 0x33EA
    JMP 0x438B ; fs.c:2739      JMP __frame_fault
.org 0x33ED
    LDS16 RP0,[SP+2] ; fs.c:2740      LDS16 RP0,[SP+2]
.org 0x33F0
    STXI16 [RP3+0],RP0 ; fs.c:2741      STXI16 [RP3+0],RP0
.org 0x33F3
    LDI16 RP0,0x8421 ; fs.c:2748      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x33F7
    LDI16 RP1,0x0010 ; fs.c:2749      LDI16 RP1,16
.org 0x33FB
    ADD16 RP1,RP3 ; fs.c:2750      ADD16 RP1,RP3
.org 0x33FD
    CALL 0x438E ; fs.c:2751      CALL __os_copy4
.org 0x3400
    MOV16 RP0,RP1 ; fs.c:2752      MOV16 RP0,RP1
.org 0x3402
    LDI16 RP1,0x000A ; fs.c:2753      LDI16 RP1,10
.org 0x3406
    ADD16 RP1,RP3 ; fs.c:2754      ADD16 RP1,RP3
.org 0x3408
    CALL 0x438E ; fs.c:2755      CALL __os_copy4
.org 0x340B
    LDI16 RP0,0x000A ; fs.c:2756      LDI16 RP0,10
.org 0x340F
    ADD16 RP0,RP3 ; fs.c:2757      ADD16 RP0,RP3
.org 0x3411
    LDI16 RP1,0x0010 ; fs.c:2758      LDI16 RP1,16
.org 0x3415
    ADD16 RP1,RP3 ; fs.c:2759      ADD16 RP1,RP3
.org 0x3417
    CALL 0x438E ; fs.c:2760      CALL __os_copy4
.org 0x341A
    MOV16 RP0,RP1 ; fs.c:2761      MOV16 RP0,RP1
.org 0x341C
    LDI16 RP1,0x0006 ; fs.c:2762      LDI16 RP1,6
.org 0x3420
    ADD16 RP1,RP3 ; fs.c:2763      ADD16 RP1,RP3
.org 0x3422
    CALL 0x438E ; fs.c:2764      CALL __os_copy4
.org 0x3425
    LDI16 RP0,0x0006 ; fs.c:2767      LDI16 RP0,6
.org 0x3429
    ADD16 RP0,RP3 ; fs.c:2768      ADD16 RP0,RP3
.org 0x342B
    LDI16 RP1,0x0010 ; fs.c:2769      LDI16 RP1,16
.org 0x342F
    ADD16 RP1,RP3 ; fs.c:2770      ADD16 RP1,RP3
.org 0x3431
    CALL 0x438E ; fs.c:2771      CALL __os_copy4
.org 0x3434
    MOV16 RP0,RP1 ; fs.c:2772      MOV16 RP0,RP1
.org 0x3436
    LDXI16 RP1,[RP0+0] ; fs.c:2773      LDXI16 RP1,[RP0+0]
.org 0x3439
    PUSH16 RP1 ; fs.c:2774      PUSH16 RP1
.org 0x343B
    LDXI16 RP1,[RP0+2] ; fs.c:2775      LDXI16 RP1,[RP0+2]
.org 0x343E
    PUSH16 RP1 ; fs.c:2776      PUSH16 RP1
.org 0x3440
    LDI16 RP0,0x0002 ; fs.c:2777      LDI16 RP0,2
.org 0x3444
    ADD16 RP0,RP3 ; fs.c:2778      ADD16 RP0,RP3
.org 0x3446
    PUSH16 RP0 ; fs.c:2779      PUSH16 RP0
.org 0x3448
    CALL 0x3E16 ; fs.c:2780      CALL fn_fat_raw_86
.org 0x344B
    ADJSP +6 ; fs.c:2781      ADJSP +6
.org 0x344D
    STXI16 [RP3+14],RP0 ; fs.c:2782      STXI16 [RP3+14],RP0
.org 0x3450
    LDXI16 RP0,[RP3+14] ; fs.c:2783      LDXI16 RP0,[RP3+14]
.org 0x3453
    OR R0,R1 ; fs.c:2784      OR R0,R1
.org 0x3455
    BEQ +6 ; fs.c:2785      BEQ L_258
.org 0x3457
    LDXI16 RP0,[RP3+14] ; fs.c:2787      LDXI16 RP0,[RP3+14]
.org 0x345A
    JMP 0x36E6 ; fs.c:2788      JMP L_246
.org 0x345D
    LDI16 RP0,0x0002 ; fs.c:2791      LDI16 RP0,2
.org 0x3461
    ADD16 RP0,RP3 ; fs.c:2792      ADD16 RP0,RP3
.org 0x3463
    LDI16 RP1,0x0010 ; fs.c:2793      LDI16 RP1,16
.org 0x3467
    ADD16 RP1,RP3 ; fs.c:2794      ADD16 RP1,RP3
.org 0x3469
    CALL 0x438E ; fs.c:2795      CALL __os_copy4
.org 0x346C
    MOV16 RP0,RP1 ; fs.c:2796      MOV16 RP0,RP1
.org 0x346E
    LDI R4,0x00 ; fs.c:2797      LDI R4,0
.org 0x3471
    LDXI16 RP1,[RP0+0] ; fs.c:2798      LDXI16 RP1,[RP0+0]
.org 0x3474
    OR R4,R2 ; fs.c:2799      OR R4,R2
.org 0x3476
    OR R4,R3 ; fs.c:2800      OR R4,R3
.org 0x3478
    LDXI16 RP1,[RP0+2] ; fs.c:2801      LDXI16 RP1,[RP0+2]
.org 0x347B
    OR R4,R2 ; fs.c:2802      OR R4,R2
.org 0x347D
    OR R4,R3 ; fs.c:2803      OR R4,R3
.org 0x347F
    TEST R4,R4 ; fs.c:2804      TEST R4,R4
.org 0x3481
    LDI16 RP0,0x0000 ; fs.c:2805      LDI16 RP0,0
.org 0x3485
    BNE +2 ; fs.c:2806      BNE +2
.org 0x3487
    INC16 RP0 ; fs.c:2807      INC16 RP0
.org 0x3489
    OR R0,R1 ; fs.c:2808      OR R0,R1
.org 0x348B
    BNE +3 ; fs.c:2809      BNE +3
.org 0x348D
    JMP 0x35D1 ; fs.c:2810      JMP L_260
.org 0x3490
    LDI16 RP0,0x0006 ; fs.c:2811      LDI16 RP0,6
.org 0x3494
    ADD16 RP0,RP3 ; fs.c:2812      ADD16 RP0,RP3
.org 0x3496
    LDI16 RP1,0x0014 ; fs.c:2813      LDI16 RP1,20
.org 0x349A
    ADD16 RP1,RP3 ; fs.c:2814      ADD16 RP1,RP3
.org 0x349C
    CALL 0x438E ; fs.c:2815      CALL __os_copy4
.org 0x349F
    MOV16 RP0,RP1 ; fs.c:2816      MOV16 RP0,RP1
.org 0x34A1
    LDXI16 RP1,[RP0+0] ; fs.c:2817      LDXI16 RP1,[RP0+0]
.org 0x34A4
    PUSH16 RP1 ; fs.c:2818      PUSH16 RP1
.org 0x34A6
    LDXI16 RP1,[RP0+2] ; fs.c:2819      LDXI16 RP1,[RP0+2]
.org 0x34A9
    PUSH16 RP1 ; fs.c:2820      PUSH16 RP1
.org 0x34AB
    LDI16 RP0,0x0000 ; fs.c:2821      LDI16 RP0,0x0000
.org 0x34AF
    MOV16 RP2,RP0 ; fs.c:2822      MOV16 RP2,RP0
.org 0x34B1
    LDI16 RP0,0x0018 ; fs.c:2823      LDI16 RP0,24
.org 0x34B5
    ADD16 RP0,RP3 ; fs.c:2824      ADD16 RP0,RP3
.org 0x34B7
    STX16 [RP0],RP2 ; fs.c:2825      STX16 [RP0],RP2
.org 0x34B9
    LDI16 RP1,0x0000 ; fs.c:2826      LDI16 RP1,0
.org 0x34BD
    TEST R5,R5 ; fs.c:2827      TEST R5,R5
.org 0x34BF
    BPL +4 ; fs.c:2828      BPL +4
.org 0x34C1
    LDI16 RP1,0xFFFF ; fs.c:2829      LDI16 RP1,65535
.org 0x34C5
    STXI16 [RP0+2],RP1 ; fs.c:2830      STXI16 [RP0+2],RP1
.org 0x34C8
    LDXI16 RP1,[RP0+0] ; fs.c:2831      LDXI16 RP1,[RP0+0]
.org 0x34CB
    PUSH16 RP1 ; fs.c:2832      PUSH16 RP1
.org 0x34CD
    LDXI16 RP1,[RP0+2] ; fs.c:2833      LDXI16 RP1,[RP0+2]
.org 0x34D0
    PUSH16 RP1 ; fs.c:2834      PUSH16 RP1
.org 0x34D2
    LDI16 RP0,0x001C ; fs.c:2835      LDI16 RP0,28
.org 0x34D6
    ADD16 RP0,RP3 ; fs.c:2836      ADD16 RP0,RP3
.org 0x34D8
    LDI16 RP1,0xFFFF ; fs.c:2837      LDI16 RP1,0xFFFF
.org 0x34DC
    STXI16 [RP0+0],RP1 ; fs.c:2838      STXI16 [RP0+0],RP1
.org 0x34DF
    LDI16 RP1,0x0FFF ; fs.c:2839      LDI16 RP1,0x0FFF
.org 0x34E3
    STXI16 [RP0+2],RP1 ; fs.c:2840      STXI16 [RP0+2],RP1
.org 0x34E6
    LDXI16 RP1,[RP0+0] ; fs.c:2841      LDXI16 RP1,[RP0+0]
.org 0x34E9
    PUSH16 RP1 ; fs.c:2842      PUSH16 RP1
.org 0x34EB
    LDXI16 RP1,[RP0+2] ; fs.c:2843      LDXI16 RP1,[RP0+2]
.org 0x34EE
    PUSH16 RP1 ; fs.c:2844      PUSH16 RP1
.org 0x34F0
    CALL 0x30D8 ; fs.c:2845      CALL c_6661745F736574
.org 0x34F3
    ADJSP +12 ; fs.c:2846      ADJSP +12
.org 0x34F5
    STXI16 [RP3+14],RP0 ; fs.c:2847      STXI16 [RP3+14],RP0
.org 0x34F8
    LDXI16 RP0,[RP3+14] ; fs.c:2848      LDXI16 RP0,[RP3+14]
.org 0x34FB
    OR R0,R1 ; fs.c:2849      OR R0,R1
.org 0x34FD
    BEQ +6 ; fs.c:2850      BEQ L_263
.org 0x34FF
    LDXI16 RP0,[RP3+14] ; fs.c:2852      LDXI16 RP0,[RP3+14]
.org 0x3502
    JMP 0x36E6 ; fs.c:2853      JMP L_246
.org 0x3505
    LDXI16 RP0,[RP3+0] ; fs.c:2855      LDXI16 RP0,[RP3+0]
.org 0x3508
    PUSH16 RP0 ; fs.c:2856      PUSH16 RP0
.org 0x350A
    LDI16 RP0,0x0006 ; fs.c:2857      LDI16 RP0,6
.org 0x350E
    ADD16 RP0,RP3 ; fs.c:2858      ADD16 RP0,RP3
.org 0x3510
    LDI16 RP1,0x0014 ; fs.c:2859      LDI16 RP1,20
.org 0x3514
    ADD16 RP1,RP3 ; fs.c:2860      ADD16 RP1,RP3
.org 0x3516
    CALL 0x438E ; fs.c:2861      CALL __os_copy4
.org 0x3519
    MOV16 RP0,RP1 ; fs.c:2862      MOV16 RP0,RP1
.org 0x351B
    POP16 RP1 ; fs.c:2863      POP16 RP1
.org 0x351D
    CALL 0x438E ; fs.c:2864      CALL __os_copy4
.org 0x3520
    LDI16 RP0,0x0006 ; fs.c:2865      LDI16 RP0,6
.org 0x3524
    ADD16 RP0,RP3 ; fs.c:2866      ADD16 RP0,RP3
.org 0x3526
    LDI16 RP1,0x0014 ; fs.c:2867      LDI16 RP1,20
.org 0x352A
    ADD16 RP1,RP3 ; fs.c:2868      ADD16 RP1,RP3
.org 0x352C
    CALL 0x438E ; fs.c:2869      CALL __os_copy4
.org 0x352F
    MOV16 RP0,RP1 ; fs.c:2870      MOV16 RP0,RP1
.org 0x3531
    LDI16 RP2,0x0001 ; fs.c:2871      LDI16 RP2,1
.org 0x3535
    LDXI16 RP1,[RP0+0] ; fs.c:2872      LDXI16 RP1,[RP0+0]
.org 0x3538
    ADD16 RP1,RP2 ; fs.c:2873      ADD16 RP1,RP2
.org 0x353A
    STXI16 [RP0+0],RP1 ; fs.c:2874      STXI16 [RP0+0],RP1
.org 0x353D
    LDI16 RP2,0x0000 ; fs.c:2875      LDI16 RP2,0
.org 0x3541
    LDXI16 RP1,[RP0+2] ; fs.c:2876      LDXI16 RP1,[RP0+2]
.org 0x3544
    ADC16 RP1,RP2 ; fs.c:2877      ADC16 RP1,RP2
.org 0x3546
    STXI16 [RP0+2],RP1 ; fs.c:2878      STXI16 [RP0+2],RP1
.org 0x3549
    LDI16 RP1,0x8421 ; fs.c:2879      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x354D
    CALL 0x438E ; fs.c:2880      CALL __os_copy4
.org 0x3550
    LDI16 RP0,0x8421 ; fs.c:2881      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3554
    LDI16 RP1,0x0014 ; fs.c:2882      LDI16 RP1,20
.org 0x3558
    ADD16 RP1,RP3 ; fs.c:2883      ADD16 RP1,RP3
.org 0x355A
    CALL 0x438E ; fs.c:2884      CALL __os_copy4
.org 0x355D
    MOV16 RP0,RP1 ; fs.c:2885      MOV16 RP0,RP1
.org 0x355F
    PUSH16 RP0 ; fs.c:2886      PUSH16 RP0
.org 0x3561
    LDI16 RP0,0x8411 ; fs.c:2887      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3565
    LDI16 RP1,0x0018 ; fs.c:2888      LDI16 RP1,24
.org 0x3569
    ADD16 RP1,RP3 ; fs.c:2889      ADD16 RP1,RP3
.org 0x356B
    CALL 0x438E ; fs.c:2890      CALL __os_copy4
.org 0x356E
    MOV16 RP0,RP1 ; fs.c:2891      MOV16 RP0,RP1
.org 0x3570
    MOV16 RP1,RP0 ; fs.c:2892      MOV16 RP1,RP0
.org 0x3572
    POP16 RP0 ; fs.c:2893      POP16 RP0
.org 0x3574
    PUSH16 RP3 ; fs.c:2894      PUSH16 RP3
.org 0x3576
    LDXI16 RP2,[RP0+2] ; fs.c:2895      LDXI16 RP2,[RP0+2]
.org 0x3579
    LDXI16 RP3,[RP1+2] ; fs.c:2896      LDXI16 RP3,[RP1+2]
.org 0x357C
    CMP16 RP2,RP3 ; fs.c:2897      CMP16 RP2,RP3
.org 0x357E
    BLO +16 ; fs.c:2898      BLO L_267
.org 0x3580
    BNE +20 ; fs.c:2899      BNE L_268
.org 0x3582
    LDXI16 RP2,[RP0+0] ; fs.c:2900      LDXI16 RP2,[RP0+0]
.org 0x3585
    LDXI16 RP3,[RP1+0] ; fs.c:2901      LDXI16 RP3,[RP1+0]
.org 0x3588
    CMP16 RP2,RP3 ; fs.c:2902      CMP16 RP2,RP3
.org 0x358A
    BLO +4 ; fs.c:2903      BLO L_267
.org 0x358C
    BNE +8 ; fs.c:2904      BNE L_268
.org 0x358E
    JR +12 ; fs.c:2905      JR L_269
.org 0x3590
    LDI16 RP0,0x0000 ; fs.c:2907      LDI16 RP0,0
.org 0x3594
    JR +10 ; fs.c:2908      JR L_270
.org 0x3596
    LDI16 RP0,0x0001 ; fs.c:2910      LDI16 RP0,1
.org 0x359A
    JR +4 ; fs.c:2911      JR L_270
.org 0x359C
    LDI16 RP0,0x0000 ; fs.c:2913      LDI16 RP0,0
.org 0x35A0
    POP16 RP3 ; fs.c:2915      POP16 RP3
.org 0x35A2
    OR R0,R1 ; fs.c:2916      OR R0,R1
.org 0x35A4
    BEQ +36 ; fs.c:2917      BEQ L_265
.org 0x35A6
    LDI16 RP0,0x0003 ; fs.c:2919      LDI16 RP0,0x0003
.org 0x35AA
    MOV16 RP2,RP0 ; fs.c:2920      MOV16 RP2,RP0
.org 0x35AC
    LDI16 RP0,0x001C ; fs.c:2921      LDI16 RP0,28
.org 0x35B0
    ADD16 RP0,RP3 ; fs.c:2922      ADD16 RP0,RP3
.org 0x35B2
    STX16 [RP0],RP2 ; fs.c:2923      STX16 [RP0],RP2
.org 0x35B4
    LDI16 RP1,0x0000 ; fs.c:2924      LDI16 RP1,0
.org 0x35B8
    TEST R5,R5 ; fs.c:2925      TEST R5,R5
.org 0x35BA
    BPL +4 ; fs.c:2926      BPL +4
.org 0x35BC
    LDI16 RP1,0xFFFF ; fs.c:2927      LDI16 RP1,65535
.org 0x35C0
    STXI16 [RP0+2],RP1 ; fs.c:2928      STXI16 [RP0+2],RP1
.org 0x35C3
    LDI16 RP1,0x8421 ; fs.c:2929      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x35C7
    CALL 0x438E ; fs.c:2930      CALL __os_copy4
.org 0x35CA
    LDI16 RP0,0x0000 ; fs.c:2932      LDI16 RP0,0x0000
.org 0x35CE
    JMP 0x36E6 ; fs.c:2933      JMP L_246
.org 0x35D1
    LDI16 RP0,0x0006 ; fs.c:2937      LDI16 RP0,6
.org 0x35D5
    ADD16 RP0,RP3 ; fs.c:2938      ADD16 RP0,RP3
.org 0x35D7
    PUSH16 RP0 ; fs.c:2939      PUSH16 RP0
.org 0x35D9
    LDI16 RP1,0x0010 ; fs.c:2940      LDI16 RP1,16
.org 0x35DD
    ADD16 RP1,RP3 ; fs.c:2941      ADD16 RP1,RP3
.org 0x35DF
    CALL 0x438E ; fs.c:2942      CALL __os_copy4
.org 0x35E2
    MOV16 RP0,RP1 ; fs.c:2943      MOV16 RP0,RP1
.org 0x35E4
    LDI16 RP2,0x0001 ; fs.c:2944      LDI16 RP2,1
.org 0x35E8
    LDXI16 RP1,[RP0+0] ; fs.c:2945      LDXI16 RP1,[RP0+0]
.org 0x35EB
    ADD16 RP1,RP2 ; fs.c:2946      ADD16 RP1,RP2
.org 0x35ED
    STXI16 [RP0+0],RP1 ; fs.c:2947      STXI16 [RP0+0],RP1
.org 0x35F0
    LDI16 RP2,0x0000 ; fs.c:2948      LDI16 RP2,0
.org 0x35F4
    LDXI16 RP1,[RP0+2] ; fs.c:2949      LDXI16 RP1,[RP0+2]
.org 0x35F7
    ADC16 RP1,RP2 ; fs.c:2950      ADC16 RP1,RP2
.org 0x35F9
    STXI16 [RP0+2],RP1 ; fs.c:2951      STXI16 [RP0+2],RP1
.org 0x35FC
    POP16 RP1 ; fs.c:2952      POP16 RP1
.org 0x35FE
    CALL 0x438E ; fs.c:2953      CALL __os_copy4
.org 0x3601
    LDI16 RP0,0x0006 ; fs.c:2954      LDI16 RP0,6
.org 0x3605
    ADD16 RP0,RP3 ; fs.c:2955      ADD16 RP0,RP3
.org 0x3607
    LDI16 RP1,0x0010 ; fs.c:2956      LDI16 RP1,16
.org 0x360B
    ADD16 RP1,RP3 ; fs.c:2957      ADD16 RP1,RP3
.org 0x360D
    CALL 0x438E ; fs.c:2958      CALL __os_copy4
.org 0x3610
    MOV16 RP0,RP1 ; fs.c:2959      MOV16 RP0,RP1
.org 0x3612
    PUSH16 RP0 ; fs.c:2960      PUSH16 RP0
.org 0x3614
    LDI16 RP0,0x8411 ; fs.c:2961      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3618
    LDI16 RP1,0x0014 ; fs.c:2962      LDI16 RP1,20
.org 0x361C
    ADD16 RP1,RP3 ; fs.c:2963      ADD16 RP1,RP3
.org 0x361E
    CALL 0x438E ; fs.c:2964      CALL __os_copy4
.org 0x3621
    MOV16 RP0,RP1 ; fs.c:2965      MOV16 RP0,RP1
.org 0x3623
    MOV16 RP1,RP0 ; fs.c:2966      MOV16 RP1,RP0
.org 0x3625
    POP16 RP0 ; fs.c:2967      POP16 RP0
.org 0x3627
    PUSH16 RP3 ; fs.c:2968      PUSH16 RP3
.org 0x3629
    LDXI16 RP2,[RP0+2] ; fs.c:2969      LDXI16 RP2,[RP0+2]
.org 0x362C
    LDXI16 RP3,[RP1+2] ; fs.c:2970      LDXI16 RP3,[RP1+2]
.org 0x362F
    CMP16 RP2,RP3 ; fs.c:2971      CMP16 RP2,RP3
.org 0x3631
    BLO +16 ; fs.c:2972      BLO L_273
.org 0x3633
    BNE +20 ; fs.c:2973      BNE L_274
.org 0x3635
    LDXI16 RP2,[RP0+0] ; fs.c:2974      LDXI16 RP2,[RP0+0]
.org 0x3638
    LDXI16 RP3,[RP1+0] ; fs.c:2975      LDXI16 RP3,[RP1+0]
.org 0x363B
    CMP16 RP2,RP3 ; fs.c:2976      CMP16 RP2,RP3
.org 0x363D
    BLO +4 ; fs.c:2977      BLO L_273
.org 0x363F
    BNE +8 ; fs.c:2978      BNE L_274
.org 0x3641
    JR +12 ; fs.c:2979      JR L_275
.org 0x3643
    LDI16 RP0,0x0000 ; fs.c:2981      LDI16 RP0,0
.org 0x3647
    JR +10 ; fs.c:2982      JR L_276
.org 0x3649
    LDI16 RP0,0x0001 ; fs.c:2984      LDI16 RP0,1
.org 0x364D
    JR +4 ; fs.c:2985      JR L_276
.org 0x364F
    LDI16 RP0,0x0000 ; fs.c:2987      LDI16 RP0,0
.org 0x3653
    POP16 RP3 ; fs.c:2989      POP16 RP3
.org 0x3655
    OR R0,R1 ; fs.c:2990      OR R0,R1
.org 0x3657
    BEQ +38 ; fs.c:2991      BEQ L_271
.org 0x3659
    LDI16 RP0,0x0003 ; fs.c:2993      LDI16 RP0,0x0003
.org 0x365D
    MOV16 RP2,RP0 ; fs.c:2994      MOV16 RP2,RP0
.org 0x365F
    LDI16 RP0,0x0018 ; fs.c:2995      LDI16 RP0,24
.org 0x3663
    ADD16 RP0,RP3 ; fs.c:2996      ADD16 RP0,RP3
.org 0x3665
    STX16 [RP0],RP2 ; fs.c:2997      STX16 [RP0],RP2
.org 0x3667
    LDI16 RP1,0x0000 ; fs.c:2998      LDI16 RP1,0
.org 0x366B
    TEST R5,R5 ; fs.c:2999      TEST R5,R5
.org 0x366D
    BPL +4 ; fs.c:3000      BPL +4
.org 0x366F
    LDI16 RP1,0xFFFF ; fs.c:3001      LDI16 RP1,65535
.org 0x3673
    STXI16 [RP0+2],RP1 ; fs.c:3002      STXI16 [RP0+2],RP1
.org 0x3676
    LDI16 RP1,0x0006 ; fs.c:3003      LDI16 RP1,6
.org 0x367A
    ADD16 RP1,RP3 ; fs.c:3004      ADD16 RP1,RP3
.org 0x367C
    CALL 0x438E ; fs.c:3005      CALL __os_copy4
.org 0x367F
    LDI16 RP0,0x0006 ; fs.c:3010      LDI16 RP0,6
.org 0x3683
    ADD16 RP0,RP3 ; fs.c:3011      ADD16 RP0,RP3
.org 0x3685
    LDI16 RP1,0x0010 ; fs.c:3012      LDI16 RP1,16
.org 0x3689
    ADD16 RP1,RP3 ; fs.c:3013      ADD16 RP1,RP3
.org 0x368B
    CALL 0x438E ; fs.c:3014      CALL __os_copy4
.org 0x368E
    MOV16 RP0,RP1 ; fs.c:3015      MOV16 RP0,RP1
.org 0x3690
    PUSH16 RP0 ; fs.c:3016      PUSH16 RP0
.org 0x3692
    LDI16 RP0,0x000A ; fs.c:3017      LDI16 RP0,10
.org 0x3696
    ADD16 RP0,RP3 ; fs.c:3018      ADD16 RP0,RP3
.org 0x3698
    LDI16 RP1,0x0014 ; fs.c:3019      LDI16 RP1,20
.org 0x369C
    ADD16 RP1,RP3 ; fs.c:3020      ADD16 RP1,RP3
.org 0x369E
    CALL 0x438E ; fs.c:3021      CALL __os_copy4
.org 0x36A1
    MOV16 RP0,RP1 ; fs.c:3022      MOV16 RP0,RP1
.org 0x36A3
    MOV16 RP1,RP0 ; fs.c:3023      MOV16 RP1,RP0
.org 0x36A5
    POP16 RP0 ; fs.c:3024      POP16 RP0
.org 0x36A7
    PUSH16 RP3 ; fs.c:3025      PUSH16 RP3
.org 0x36A9
    LDXI16 RP2,[RP0+2] ; fs.c:3026      LDXI16 RP2,[RP0+2]
.org 0x36AC
    LDXI16 RP3,[RP1+2] ; fs.c:3027      LDXI16 RP3,[RP1+2]
.org 0x36AF
    CMP16 RP2,RP3 ; fs.c:3028      CMP16 RP2,RP3
.org 0x36B1
    BLO +16 ; fs.c:3029      BLO L_277
.org 0x36B3
    BNE +20 ; fs.c:3030      BNE L_278
.org 0x36B5
    LDXI16 RP2,[RP0+0] ; fs.c:3031      LDXI16 RP2,[RP0+0]
.org 0x36B8
    LDXI16 RP3,[RP1+0] ; fs.c:3032      LDXI16 RP3,[RP1+0]
.org 0x36BB
    CMP16 RP2,RP3 ; fs.c:3033      CMP16 RP2,RP3
.org 0x36BD
    BLO +4 ; fs.c:3034      BLO L_277
.org 0x36BF
    BNE +8 ; fs.c:3035      BNE L_278
.org 0x36C1
    JR +12 ; fs.c:3036      JR L_279
.org 0x36C3
    LDI16 RP0,0x0001 ; fs.c:3038      LDI16 RP0,1
.org 0x36C7
    JR +10 ; fs.c:3039      JR L_280
.org 0x36C9
    LDI16 RP0,0x0001 ; fs.c:3041      LDI16 RP0,1
.org 0x36CD
    JR +4 ; fs.c:3042      JR L_280
.org 0x36CF
    LDI16 RP0,0x0000 ; fs.c:3044      LDI16 RP0,0
.org 0x36D3
    POP16 RP3 ; fs.c:3046      POP16 RP3
.org 0x36D5
    OR R0,R1 ; fs.c:3048      OR R0,R1
.org 0x36D7
    BEQ +3 ; fs.c:3049      BEQ +3
.org 0x36D9
    JMP 0x3425 ; fs.c:3050      JMP L_254
.org 0x36DC
    LDI16 RP0,0x7205 ; fs.c:3054      LDI16 RP0,0x7205
.org 0x36E0
    JR +4 ; fs.c:3055      JR L_246
.org 0x36E2
    LDI16 RP0,0x0000 ; fs.c:3057      LDI16 RP0,0
.org 0x36E6
    LDI16 RP1,0x0020 ; fs.c:3059      LDI16 RP1,32
.org 0x36EA
    ADD16 RP3,RP1 ; fs.c:3060      ADD16 RP3,RP1
.org 0x36EC
    RET ; fs.c:3061      RET
.org 0x36ED
    LDI16 RP1,0x001E ; fs.c:3065      LDI16 RP1,30
.org 0x36F1
    SUB16 RP3,RP1 ; fs.c:3066      SUB16 RP3,RP1
.org 0x36F3
    LDI16 RP1,0xA000 ; fs.c:3067      LDI16 RP1,0xA000
.org 0x36F7
    CMP16 RP3,RP1 ; fs.c:3068      CMP16 RP3,RP1
.org 0x36F9
    BHS +3 ; fs.c:3069      BHS +3
.org 0x36FB
    JMP 0x438B ; fs.c:3070      JMP __frame_fault
.org 0x36FE
    LDS16 RP0,[SP+4] ; fs.c:3071      LDS16 RP0,[SP+4]
.org 0x3701
    STXI16 [RP3+0],RP0 ; fs.c:3072      STXI16 [RP3+0],RP0
.org 0x3704
    LDS16 RP0,[SP+2] ; fs.c:3073      LDS16 RP0,[SP+2]
.org 0x3707
    STXI16 [RP3+2],RP0 ; fs.c:3074      STXI16 [RP3+2],RP0
.org 0x370A
    LDI16 RP0,0x8421 ; fs.c:3077      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x370E
    LDI16 RP1,0x0012 ; fs.c:3078      LDI16 RP1,18
.org 0x3712
    ADD16 RP1,RP3 ; fs.c:3079      ADD16 RP1,RP3
.org 0x3714
    CALL 0x438E ; fs.c:3080      CALL __os_copy4
.org 0x3717
    MOV16 RP0,RP1 ; fs.c:3081      MOV16 RP0,RP1
.org 0x3719
    LDI16 RP1,0x0004 ; fs.c:3082      LDI16 RP1,4
.org 0x371D
    ADD16 RP1,RP3 ; fs.c:3083      ADD16 RP1,RP3
.org 0x371F
    CALL 0x438E ; fs.c:3084      CALL __os_copy4
.org 0x3722
    LDI16 RP0,0x8421 ; fs.c:3086      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3726
    LDI16 RP1,0x0012 ; fs.c:3087      LDI16 RP1,18
.org 0x372A
    ADD16 RP1,RP3 ; fs.c:3088      ADD16 RP1,RP3
.org 0x372C
    CALL 0x438E ; fs.c:3089      CALL __os_copy4
.org 0x372F
    MOV16 RP0,RP1 ; fs.c:3090      MOV16 RP0,RP1
.org 0x3731
    LDI16 RP1,0x0008 ; fs.c:3091      LDI16 RP1,8
.org 0x3735
    ADD16 RP1,RP3 ; fs.c:3092      ADD16 RP1,RP3
.org 0x3737
    CALL 0x438E ; fs.c:3093      CALL __os_copy4
.org 0x373A
    MOV16 RP0,RP3 ; fs.c:3098      MOV16 RP0,RP3
.org 0x373C
    LDI16 RP1,0x0012 ; fs.c:3099      LDI16 RP1,18
.org 0x3740
    ADD16 RP1,RP3 ; fs.c:3100      ADD16 RP1,RP3
.org 0x3742
    CALL 0x438E ; fs.c:3101      CALL __os_copy4
.org 0x3745
    MOV16 RP0,RP1 ; fs.c:3102      MOV16 RP0,RP1
.org 0x3747
    LDI R4,0x00 ; fs.c:3103      LDI R4,0
.org 0x374A
    LDXI16 RP1,[RP0+0] ; fs.c:3104      LDXI16 RP1,[RP0+0]
.org 0x374D
    OR R4,R2 ; fs.c:3105      OR R4,R2
.org 0x374F
    OR R4,R3 ; fs.c:3106      OR R4,R3
.org 0x3751
    LDXI16 RP1,[RP0+2] ; fs.c:3107      LDXI16 RP1,[RP0+2]
.org 0x3754
    OR R4,R2 ; fs.c:3108      OR R4,R2
.org 0x3756
    OR R4,R3 ; fs.c:3109      OR R4,R3
.org 0x3758
    TEST R4,R4 ; fs.c:3110      TEST R4,R4
.org 0x375A
    LDI16 RP0,0x0000 ; fs.c:3111      LDI16 RP0,0
.org 0x375E
    BNE +2 ; fs.c:3112      BNE +2
.org 0x3760
    INC16 RP0 ; fs.c:3113      INC16 RP0
.org 0x3762
    OR R0,R1 ; fs.c:3114      OR R0,R1
.org 0x3764
    BEQ +7 ; fs.c:3115      BEQ L_288
.org 0x3766
    LDI16 RP0,0x0000 ; fs.c:3117      LDI16 RP0,0x0000
.org 0x376A
    JMP 0x3949 ; fs.c:3118      JMP L_281
.org 0x376D
    LDI16 RP0,0x0004 ; fs.c:3122      LDI16 RP0,4
.org 0x3771
    ADD16 RP0,RP3 ; fs.c:3123      ADD16 RP0,RP3
.org 0x3773
    LDI16 RP1,0x0012 ; fs.c:3124      LDI16 RP1,18
.org 0x3777
    ADD16 RP1,RP3 ; fs.c:3125      ADD16 RP1,RP3
.org 0x3779
    CALL 0x438E ; fs.c:3126      CALL __os_copy4
.org 0x377C
    MOV16 RP0,RP1 ; fs.c:3127      MOV16 RP0,RP1
.org 0x377E
    LDXI16 RP1,[RP0+0] ; fs.c:3128      LDXI16 RP1,[RP0+0]
.org 0x3781
    PUSH16 RP1 ; fs.c:3129      PUSH16 RP1
.org 0x3783
    LDXI16 RP1,[RP0+2] ; fs.c:3130      LDXI16 RP1,[RP0+2]
.org 0x3786
    PUSH16 RP1 ; fs.c:3131      PUSH16 RP1
.org 0x3788
    LDI16 RP0,0x000C ; fs.c:3132      LDI16 RP0,12
.org 0x378C
    ADD16 RP0,RP3 ; fs.c:3133      ADD16 RP0,RP3
.org 0x378E
    PUSH16 RP0 ; fs.c:3134      PUSH16 RP0
.org 0x3790
    CALL 0x3E16 ; fs.c:3135      CALL fn_fat_raw_86
.org 0x3793
    ADJSP +6 ; fs.c:3136      ADJSP +6
.org 0x3795
    STXI16 [RP3+16],RP0 ; fs.c:3137      STXI16 [RP3+16],RP0
.org 0x3798
    LDXI16 RP0,[RP3+16] ; fs.c:3138      LDXI16 RP0,[RP3+16]
.org 0x379B
    OR R0,R1 ; fs.c:3139      OR R0,R1
.org 0x379D
    BEQ +6 ; fs.c:3140      BEQ L_295
.org 0x379F
    LDXI16 RP0,[RP3+16] ; fs.c:3142      LDXI16 RP0,[RP3+16]
.org 0x37A2
    JMP 0x3949 ; fs.c:3143      JMP L_281
.org 0x37A5
    LDI16 RP0,0x000C ; fs.c:3146      LDI16 RP0,12
.org 0x37A9
    ADD16 RP0,RP3 ; fs.c:3147      ADD16 RP0,RP3
.org 0x37AB
    LDI16 RP1,0x0012 ; fs.c:3148      LDI16 RP1,18
.org 0x37AF
    ADD16 RP1,RP3 ; fs.c:3149      ADD16 RP1,RP3
.org 0x37B1
    CALL 0x438E ; fs.c:3150      CALL __os_copy4
.org 0x37B4
    MOV16 RP0,RP1 ; fs.c:3151      MOV16 RP0,RP1
.org 0x37B6
    LDI R4,0x00 ; fs.c:3152      LDI R4,0
.org 0x37B9
    LDXI16 RP1,[RP0+0] ; fs.c:3153      LDXI16 RP1,[RP0+0]
.org 0x37BC
    OR R4,R2 ; fs.c:3154      OR R4,R2
.org 0x37BE
    OR R4,R3 ; fs.c:3155      OR R4,R3
.org 0x37C0
    LDXI16 RP1,[RP0+2] ; fs.c:3156      LDXI16 RP1,[RP0+2]
.org 0x37C3
    OR R4,R2 ; fs.c:3157      OR R4,R2
.org 0x37C5
    OR R4,R3 ; fs.c:3158      OR R4,R3
.org 0x37C7
    TEST R4,R4 ; fs.c:3159      TEST R4,R4
.org 0x37C9
    LDI16 RP0,0x0000 ; fs.c:3160      LDI16 RP0,0
.org 0x37CD
    BNE +2 ; fs.c:3161      BNE +2
.org 0x37CF
    INC16 RP0 ; fs.c:3162      INC16 RP0
.org 0x37D1
    OR R0,R1 ; fs.c:3163      OR R0,R1
.org 0x37D3
    BEQ +95 ; fs.c:3164      BEQ L_297
.org 0x37D5
    MOV16 RP0,RP3 ; fs.c:3166      MOV16 RP0,RP3
.org 0x37D7
    PUSH16 RP0 ; fs.c:3167      PUSH16 RP0
.org 0x37D9
    LDI16 RP1,0x0016 ; fs.c:3168      LDI16 RP1,22
.org 0x37DD
    ADD16 RP1,RP3 ; fs.c:3169      ADD16 RP1,RP3
.org 0x37DF
    CALL 0x438E ; fs.c:3170      CALL __os_copy4
.org 0x37E2
    MOV16 RP0,RP1 ; fs.c:3171      MOV16 RP0,RP1
.org 0x37E4
    LDI16 RP2,0x0001 ; fs.c:3172      LDI16 RP2,1
.org 0x37E8
    LDXI16 RP1,[RP0+0] ; fs.c:3173      LDXI16 RP1,[RP0+0]
.org 0x37EB
    SUB16 RP1,RP2 ; fs.c:3174      SUB16 RP1,RP2
.org 0x37ED
    STXI16 [RP0+0],RP1 ; fs.c:3175      STXI16 [RP0+0],RP1
.org 0x37F0
    LDI16 RP2,0x0000 ; fs.c:3176      LDI16 RP2,0
.org 0x37F4
    LDXI16 RP1,[RP0+2] ; fs.c:3177      LDXI16 RP1,[RP0+2]
.org 0x37F7
    SBC16 RP1,RP2 ; fs.c:3178      SBC16 RP1,RP2
.org 0x37F9
    STXI16 [RP0+2],RP1 ; fs.c:3179      STXI16 [RP0+2],RP1
.org 0x37FC
    POP16 RP1 ; fs.c:3180      POP16 RP1
.org 0x37FE
    CALL 0x438E ; fs.c:3181      CALL __os_copy4
.org 0x3801
    MOV16 RP0,RP3 ; fs.c:3182      MOV16 RP0,RP3
.org 0x3803
    LDI16 RP1,0x0016 ; fs.c:3183      LDI16 RP1,22
.org 0x3807
    ADD16 RP1,RP3 ; fs.c:3184      ADD16 RP1,RP3
.org 0x3809
    CALL 0x438E ; fs.c:3185      CALL __os_copy4
.org 0x380C
    MOV16 RP0,RP1 ; fs.c:3186      MOV16 RP0,RP1
.org 0x380E
    LDI R4,0x00 ; fs.c:3187      LDI R4,0
.org 0x3811
    LDXI16 RP1,[RP0+0] ; fs.c:3188      LDXI16 RP1,[RP0+0]
.org 0x3814
    OR R4,R2 ; fs.c:3189      OR R4,R2
.org 0x3816
    OR R4,R3 ; fs.c:3190      OR R4,R3
.org 0x3818
    LDXI16 RP1,[RP0+2] ; fs.c:3191      LDXI16 RP1,[RP0+2]
.org 0x381B
    OR R4,R2 ; fs.c:3192      OR R4,R2
.org 0x381D
    OR R4,R3 ; fs.c:3193      OR R4,R3
.org 0x381F
    TEST R4,R4 ; fs.c:3194      TEST R4,R4
.org 0x3821
    LDI16 RP0,0x0000 ; fs.c:3195      LDI16 RP0,0
.org 0x3825
    BNE +2 ; fs.c:3196      BNE +2
.org 0x3827
    INC16 RP0 ; fs.c:3197      INC16 RP0
.org 0x3829
    OR R0,R1 ; fs.c:3198      OR R0,R1
.org 0x382B
    BEQ +7 ; fs.c:3199      BEQ L_300
.org 0x382D
    LDI16 RP0,0x0000 ; fs.c:3201      LDI16 RP0,0x0000
.org 0x3831
    JMP 0x3949 ; fs.c:3202      JMP L_281
.org 0x3834
    LDI16 RP0,0x0004 ; fs.c:3207      LDI16 RP0,4
.org 0x3838
    ADD16 RP0,RP3 ; fs.c:3208      ADD16 RP0,RP3
.org 0x383A
    PUSH16 RP0 ; fs.c:3209      PUSH16 RP0
.org 0x383C
    LDI16 RP1,0x0012 ; fs.c:3210      LDI16 RP1,18
.org 0x3840
    ADD16 RP1,RP3 ; fs.c:3211      ADD16 RP1,RP3
.org 0x3842
    CALL 0x438E ; fs.c:3212      CALL __os_copy4
.org 0x3845
    MOV16 RP0,RP1 ; fs.c:3213      MOV16 RP0,RP1
.org 0x3847
    LDI16 RP2,0x0001 ; fs.c:3214      LDI16 RP2,1
.org 0x384B
    LDXI16 RP1,[RP0+0] ; fs.c:3215      LDXI16 RP1,[RP0+0]
.org 0x384E
    ADD16 RP1,RP2 ; fs.c:3216      ADD16 RP1,RP2
.org 0x3850
    STXI16 [RP0+0],RP1 ; fs.c:3217      STXI16 [RP0+0],RP1
.org 0x3853
    LDI16 RP2,0x0000 ; fs.c:3218      LDI16 RP2,0
.org 0x3857
    LDXI16 RP1,[RP0+2] ; fs.c:3219      LDXI16 RP1,[RP0+2]
.org 0x385A
    ADC16 RP1,RP2 ; fs.c:3220      ADC16 RP1,RP2
.org 0x385C
    STXI16 [RP0+2],RP1 ; fs.c:3221      STXI16 [RP0+2],RP1
.org 0x385F
    POP16 RP1 ; fs.c:3222      POP16 RP1
.org 0x3861
    CALL 0x438E ; fs.c:3223      CALL __os_copy4
.org 0x3864
    LDI16 RP0,0x0004 ; fs.c:3224      LDI16 RP0,4
.org 0x3868
    ADD16 RP0,RP3 ; fs.c:3225      ADD16 RP0,RP3
.org 0x386A
    LDI16 RP1,0x0012 ; fs.c:3226      LDI16 RP1,18
.org 0x386E
    ADD16 RP1,RP3 ; fs.c:3227      ADD16 RP1,RP3
.org 0x3870
    CALL 0x438E ; fs.c:3228      CALL __os_copy4
.org 0x3873
    MOV16 RP0,RP1 ; fs.c:3229      MOV16 RP0,RP1
.org 0x3875
    PUSH16 RP0 ; fs.c:3230      PUSH16 RP0
.org 0x3877
    LDI16 RP0,0x8411 ; fs.c:3231      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x387B
    LDI16 RP1,0x0016 ; fs.c:3232      LDI16 RP1,22
.org 0x387F
    ADD16 RP1,RP3 ; fs.c:3233      ADD16 RP1,RP3
.org 0x3881
    CALL 0x438E ; fs.c:3234      CALL __os_copy4
.org 0x3884
    MOV16 RP0,RP1 ; fs.c:3235      MOV16 RP0,RP1
.org 0x3886
    MOV16 RP1,RP0 ; fs.c:3236      MOV16 RP1,RP0
.org 0x3888
    POP16 RP0 ; fs.c:3237      POP16 RP0
.org 0x388A
    PUSH16 RP3 ; fs.c:3238      PUSH16 RP3
.org 0x388C
    LDXI16 RP2,[RP0+2] ; fs.c:3239      LDXI16 RP2,[RP0+2]
.org 0x388F
    LDXI16 RP3,[RP1+2] ; fs.c:3240      LDXI16 RP3,[RP1+2]
.org 0x3892
    CMP16 RP2,RP3 ; fs.c:3241      CMP16 RP2,RP3
.org 0x3894
    BLO +16 ; fs.c:3242      BLO L_304
.org 0x3896
    BNE +20 ; fs.c:3243      BNE L_305
.org 0x3898
    LDXI16 RP2,[RP0+0] ; fs.c:3244      LDXI16 RP2,[RP0+0]
.org 0x389B
    LDXI16 RP3,[RP1+0] ; fs.c:3245      LDXI16 RP3,[RP1+0]
.org 0x389E
    CMP16 RP2,RP3 ; fs.c:3246      CMP16 RP2,RP3
.org 0x38A0
    BLO +4 ; fs.c:3247      BLO L_304
.org 0x38A2
    BNE +8 ; fs.c:3248      BNE L_305
.org 0x38A4
    JR +12 ; fs.c:3249      JR L_306
.org 0x38A6
    LDI16 RP0,0x0000 ; fs.c:3251      LDI16 RP0,0
.org 0x38AA
    JR +10 ; fs.c:3252      JR L_307
.org 0x38AC
    LDI16 RP0,0x0001 ; fs.c:3254      LDI16 RP0,1
.org 0x38B0
    JR +4 ; fs.c:3255      JR L_307
.org 0x38B2
    LDI16 RP0,0x0000 ; fs.c:3257      LDI16 RP0,0
.org 0x38B6
    POP16 RP3 ; fs.c:3259      POP16 RP3
.org 0x38B8
    OR R0,R1 ; fs.c:3260      OR R0,R1
.org 0x38BA
    BEQ +38 ; fs.c:3261      BEQ L_302
.org 0x38BC
    LDI16 RP0,0x0003 ; fs.c:3263      LDI16 RP0,0x0003
.org 0x38C0
    MOV16 RP2,RP0 ; fs.c:3264      MOV16 RP2,RP0
.org 0x38C2
    LDI16 RP0,0x001A ; fs.c:3265      LDI16 RP0,26
.org 0x38C6
    ADD16 RP0,RP3 ; fs.c:3266      ADD16 RP0,RP3
.org 0x38C8
    STX16 [RP0],RP2 ; fs.c:3267      STX16 [RP0],RP2
.org 0x38CA
    LDI16 RP1,0x0000 ; fs.c:3268      LDI16 RP1,0
.org 0x38CE
    TEST R5,R5 ; fs.c:3269      TEST R5,R5
.org 0x38D0
    BPL +4 ; fs.c:3270      BPL +4
.org 0x38D2
    LDI16 RP1,0xFFFF ; fs.c:3271      LDI16 RP1,65535
.org 0x38D6
    STXI16 [RP0+2],RP1 ; fs.c:3272      STXI16 [RP0+2],RP1
.org 0x38D9
    LDI16 RP1,0x0004 ; fs.c:3273      LDI16 RP1,4
.org 0x38DD
    ADD16 RP1,RP3 ; fs.c:3274      ADD16 RP1,RP3
.org 0x38DF
    CALL 0x438E ; fs.c:3275      CALL __os_copy4
.org 0x38E2
    LDI16 RP0,0x0004 ; fs.c:3280      LDI16 RP0,4
.org 0x38E6
    ADD16 RP0,RP3 ; fs.c:3281      ADD16 RP0,RP3
.org 0x38E8
    LDI16 RP1,0x0012 ; fs.c:3282      LDI16 RP1,18
.org 0x38EC
    ADD16 RP1,RP3 ; fs.c:3283      ADD16 RP1,RP3
.org 0x38EE
    CALL 0x438E ; fs.c:3284      CALL __os_copy4
.org 0x38F1
    MOV16 RP0,RP1 ; fs.c:3285      MOV16 RP0,RP1
.org 0x38F3
    PUSH16 RP0 ; fs.c:3286      PUSH16 RP0
.org 0x38F5
    LDI16 RP0,0x0008 ; fs.c:3287      LDI16 RP0,8
.org 0x38F9
    ADD16 RP0,RP3 ; fs.c:3288      ADD16 RP0,RP3
.org 0x38FB
    LDI16 RP1,0x0016 ; fs.c:3289      LDI16 RP1,22
.org 0x38FF
    ADD16 RP1,RP3 ; fs.c:3290      ADD16 RP1,RP3
.org 0x3901
    CALL 0x438E ; fs.c:3291      CALL __os_copy4
.org 0x3904
    MOV16 RP0,RP1 ; fs.c:3292      MOV16 RP0,RP1
.org 0x3906
    MOV16 RP1,RP0 ; fs.c:3293      MOV16 RP1,RP0
.org 0x3908
    POP16 RP0 ; fs.c:3294      POP16 RP0
.org 0x390A
    PUSH16 RP3 ; fs.c:3295      PUSH16 RP3
.org 0x390C
    LDXI16 RP2,[RP0+2] ; fs.c:3296      LDXI16 RP2,[RP0+2]
.org 0x390F
    LDXI16 RP3,[RP1+2] ; fs.c:3297      LDXI16 RP3,[RP1+2]
.org 0x3912
    CMP16 RP2,RP3 ; fs.c:3298      CMP16 RP2,RP3
.org 0x3914
    BLO +16 ; fs.c:3299      BLO L_308
.org 0x3916
    BNE +20 ; fs.c:3300      BNE L_309
.org 0x3918
    LDXI16 RP2,[RP0+0] ; fs.c:3301      LDXI16 RP2,[RP0+0]
.org 0x391B
    LDXI16 RP3,[RP1+0] ; fs.c:3302      LDXI16 RP3,[RP1+0]
.org 0x391E
    CMP16 RP2,RP3 ; fs.c:3303      CMP16 RP2,RP3
.org 0x3920
    BLO +4 ; fs.c:3304      BLO L_308
.org 0x3922
    BNE +8 ; fs.c:3305      BNE L_309
.org 0x3924
    JR +12 ; fs.c:3306      JR L_310
.org 0x3926
    LDI16 RP0,0x0001 ; fs.c:3308      LDI16 RP0,1
.org 0x392A
    JR +10 ; fs.c:3309      JR L_311
.org 0x392C
    LDI16 RP0,0x0001 ; fs.c:3311      LDI16 RP0,1
.org 0x3930
    JR +4 ; fs.c:3312      JR L_311
.org 0x3932
    LDI16 RP0,0x0000 ; fs.c:3314      LDI16 RP0,0
.org 0x3936
    POP16 RP3 ; fs.c:3316      POP16 RP3
.org 0x3938
    OR R0,R1 ; fs.c:3318      OR R0,R1
.org 0x393A
    BEQ +3 ; fs.c:3319      BEQ +3
.org 0x393C
    JMP 0x376D ; fs.c:3320      JMP L_291
.org 0x393F
    LDI16 RP0,0x7205 ; fs.c:3324      LDI16 RP0,0x7205
.org 0x3943
    JR +4 ; fs.c:3325      JR L_281
.org 0x3945
    LDI16 RP0,0x0000 ; fs.c:3327      LDI16 RP0,0
.org 0x3949
    LDI16 RP1,0x001E ; fs.c:3329      LDI16 RP1,30
.org 0x394D
    ADD16 RP3,RP1 ; fs.c:3330      ADD16 RP3,RP1
.org 0x394F
    RET ; fs.c:3331      RET
.org 0x3950
    LDI16 RP1,0x0026 ; fs.c:3335      LDI16 RP1,38
.org 0x3954
    SUB16 RP3,RP1 ; fs.c:3336      SUB16 RP3,RP1
.org 0x3956
    LDI16 RP1,0xA000 ; fs.c:3337      LDI16 RP1,0xA000
.org 0x395A
    CMP16 RP3,RP1 ; fs.c:3338      CMP16 RP3,RP1
.org 0x395C
    BHS +3 ; fs.c:3339      BHS +3
.org 0x395E
    JMP 0x438B ; fs.c:3340      JMP __frame_fault
.org 0x3961
    LDS16 RP0,[SP+4] ; fs.c:3341      LDS16 RP0,[SP+4]
.org 0x3964
    STXI16 [RP3+0],RP0 ; fs.c:3342      STXI16 [RP3+0],RP0
.org 0x3967
    LDS16 RP0,[SP+2] ; fs.c:3343      LDS16 RP0,[SP+2]
.org 0x396A
    STXI16 [RP3+2],RP0 ; fs.c:3344      STXI16 [RP3+2],RP0
.org 0x396D
    LDI16 RP0,0x0000 ; fs.c:3348      LDI16 RP0,0x0000
.org 0x3971
    MOV16 RP2,RP0 ; fs.c:3349      MOV16 RP2,RP0
.org 0x3973
    LDI16 RP0,0x000E ; fs.c:3350      LDI16 RP0,14
.org 0x3977
    ADD16 RP0,RP3 ; fs.c:3351      ADD16 RP0,RP3
.org 0x3979
    STX16 [RP0],RP2 ; fs.c:3352      STX16 [RP0],RP2
.org 0x397B
    LDI16 RP1,0x0000 ; fs.c:3353      LDI16 RP1,0
.org 0x397F
    TEST R5,R5 ; fs.c:3354      TEST R5,R5
.org 0x3981
    BPL +4 ; fs.c:3355      BPL +4
.org 0x3983
    LDI16 RP1,0xFFFF ; fs.c:3356      LDI16 RP1,65535
.org 0x3987
    STXI16 [RP0+2],RP1 ; fs.c:3357      STXI16 [RP0+2],RP1
.org 0x398A
    LDI16 RP1,0x0008 ; fs.c:3358      LDI16 RP1,8
.org 0x398E
    ADD16 RP1,RP3 ; fs.c:3359      ADD16 RP1,RP3
.org 0x3990
    CALL 0x438E ; fs.c:3360      CALL __os_copy4
.org 0x3993
    MOV16 RP0,RP3 ; fs.c:3365      MOV16 RP0,RP3
.org 0x3995
    LDI16 RP1,0x000E ; fs.c:3366      LDI16 RP1,14
.org 0x3999
    ADD16 RP1,RP3 ; fs.c:3367      ADD16 RP1,RP3
.org 0x399B
    CALL 0x438E ; fs.c:3368      CALL __os_copy4
.org 0x399E
    MOV16 RP0,RP1 ; fs.c:3369      MOV16 RP0,RP1
.org 0x39A0
    LDI R4,0x00 ; fs.c:3370      LDI R4,0
.org 0x39A3
    LDXI16 RP1,[RP0+0] ; fs.c:3371      LDXI16 RP1,[RP0+0]
.org 0x39A6
    OR R4,R2 ; fs.c:3372      OR R4,R2
.org 0x39A8
    OR R4,R3 ; fs.c:3373      OR R4,R3
.org 0x39AA
    LDXI16 RP1,[RP0+2] ; fs.c:3374      LDXI16 RP1,[RP0+2]
.org 0x39AD
    OR R4,R2 ; fs.c:3375      OR R4,R2
.org 0x39AF
    OR R4,R3 ; fs.c:3376      OR R4,R3
.org 0x39B1
    TEST R4,R4 ; fs.c:3377      TEST R4,R4
.org 0x39B3
    LDI16 RP0,0x0000 ; fs.c:3378      LDI16 RP0,0
.org 0x39B7
    BEQ +2 ; fs.c:3379      BEQ +2
.org 0x39B9
    INC16 RP0 ; fs.c:3380      INC16 RP0
.org 0x39BB
    OR R0,R1 ; fs.c:3381      OR R0,R1
.org 0x39BD
    BEQ +97 ; fs.c:3382      BEQ L_322
.org 0x39BF
    MOV16 RP0,RP3 ; fs.c:3384      MOV16 RP0,RP3
.org 0x39C1
    LDI16 RP1,0x0012 ; fs.c:3385      LDI16 RP1,18
.org 0x39C5
    ADD16 RP1,RP3 ; fs.c:3386      ADD16 RP1,RP3
.org 0x39C7
    CALL 0x438E ; fs.c:3387      CALL __os_copy4
.org 0x39CA
    MOV16 RP0,RP1 ; fs.c:3388      MOV16 RP0,RP1
.org 0x39CC
    PUSH16 RP0 ; fs.c:3389      PUSH16 RP0
.org 0x39CE
    LDI16 RP0,0x0016 ; fs.c:3390      LDI16 RP0,22
.org 0x39D2
    ADD16 RP0,RP3 ; fs.c:3391      ADD16 RP0,RP3
.org 0x39D4
    LDI16 RP1,0xFFFF ; fs.c:3392      LDI16 RP1,0xFFFF
.org 0x39D8
    STXI16 [RP0+0],RP1 ; fs.c:3393      STXI16 [RP0+0],RP1
.org 0x39DB
    LDI16 RP1,0x0FFF ; fs.c:3394      LDI16 RP1,0x0FFF
.org 0x39DF
    STXI16 [RP0+2],RP1 ; fs.c:3395      STXI16 [RP0+2],RP1
.org 0x39E2
    MOV16 RP1,RP0 ; fs.c:3396      MOV16 RP1,RP0
.org 0x39E4
    POP16 RP0 ; fs.c:3397      POP16 RP0
.org 0x39E6
    PUSH16 RP3 ; fs.c:3398      PUSH16 RP3
.org 0x39E8
    LDXI16 RP2,[RP0+2] ; fs.c:3399      LDXI16 RP2,[RP0+2]
.org 0x39EB
    LDXI16 RP3,[RP1+2] ; fs.c:3400      LDXI16 RP3,[RP1+2]
.org 0x39EE
    CMP16 RP2,RP3 ; fs.c:3401      CMP16 RP2,RP3
.org 0x39F0
    BLO +16 ; fs.c:3402      BLO L_324
.org 0x39F2
    BNE +20 ; fs.c:3403      BNE L_325
.org 0x39F4
    LDXI16 RP2,[RP0+0] ; fs.c:3404      LDXI16 RP2,[RP0+0]
.org 0x39F7
    LDXI16 RP3,[RP1+0] ; fs.c:3405      LDXI16 RP3,[RP1+0]
.org 0x39FA
    CMP16 RP2,RP3 ; fs.c:3406      CMP16 RP2,RP3
.org 0x39FC
    BLO +4 ; fs.c:3407      BLO L_324
.org 0x39FE
    BNE +8 ; fs.c:3408      BNE L_325
.org 0x3A00
    JR +12 ; fs.c:3409      JR L_326
.org 0x3A02
    LDI16 RP0,0x0001 ; fs.c:3411      LDI16 RP0,1
.org 0x3A06
    JR +10 ; fs.c:3412      JR L_327
.org 0x3A08
    LDI16 RP0,0x0001 ; fs.c:3414      LDI16 RP0,1
.org 0x3A0C
    JR +4 ; fs.c:3415      JR L_327
.org 0x3A0E
    LDI16 RP0,0x0000 ; fs.c:3417      LDI16 RP0,0
.org 0x3A12
    POP16 RP3 ; fs.c:3419      POP16 RP3
.org 0x3A14
    OR R0,R1 ; fs.c:3420      OR R0,R1
.org 0x3A16
    LDI16 RP0,0x0000 ; fs.c:3421      LDI16 RP0,0
.org 0x3A1A
    BEQ +2 ; fs.c:3422      BEQ +2
.org 0x3A1C
    INC16 RP0 ; fs.c:3423      INC16 RP0
.org 0x3A1E
    JR +4 ; fs.c:3424      JR L_323
.org 0x3A20
    LDI16 RP0,0x0000 ; fs.c:3426      LDI16 RP0,0
.org 0x3A24
    OR R0,R1 ; fs.c:3428      OR R0,R1
.org 0x3A26
    BNE +3 ; fs.c:3429      BNE +3
.org 0x3A28
    JMP 0x3C03 ; fs.c:3430      JMP L_321
.org 0x3A2B
    LDI16 RP0,0x0008 ; fs.c:3432      LDI16 RP0,8
.org 0x3A2F
    ADD16 RP0,RP3 ; fs.c:3433      ADD16 RP0,RP3
.org 0x3A31
    PUSH16 RP0 ; fs.c:3434      PUSH16 RP0
.org 0x3A33
    LDI16 RP1,0x001A ; fs.c:3435      LDI16 RP1,26
.org 0x3A37
    ADD16 RP1,RP3 ; fs.c:3436      ADD16 RP1,RP3
.org 0x3A39
    CALL 0x438E ; fs.c:3437      CALL __os_copy4
.org 0x3A3C
    MOV16 RP0,RP1 ; fs.c:3438      MOV16 RP0,RP1
.org 0x3A3E
    LDI16 RP2,0x0001 ; fs.c:3439      LDI16 RP2,1
.org 0x3A42
    LDXI16 RP1,[RP0+0] ; fs.c:3440      LDXI16 RP1,[RP0+0]
.org 0x3A45
    ADD16 RP1,RP2 ; fs.c:3441      ADD16 RP1,RP2
.org 0x3A47
    STXI16 [RP0+0],RP1 ; fs.c:3442      STXI16 [RP0+0],RP1
.org 0x3A4A
    LDI16 RP2,0x0000 ; fs.c:3443      LDI16 RP2,0
.org 0x3A4E
    LDXI16 RP1,[RP0+2] ; fs.c:3444      LDXI16 RP1,[RP0+2]
.org 0x3A51
    ADC16 RP1,RP2 ; fs.c:3445      ADC16 RP1,RP2
.org 0x3A53
    STXI16 [RP0+2],RP1 ; fs.c:3446      STXI16 [RP0+2],RP1
.org 0x3A56
    POP16 RP1 ; fs.c:3447      POP16 RP1
.org 0x3A58
    CALL 0x438E ; fs.c:3448      CALL __os_copy4
.org 0x3A5B
    PUSH16 RP0 ; fs.c:3449      PUSH16 RP0
.org 0x3A5D
    LDI16 RP0,0x8411 ; fs.c:3450      LDI16 RP0,c_6C6173745F636C7573746572
.org 0x3A61
    LDI16 RP1,0x001E ; fs.c:3451      LDI16 RP1,30
.org 0x3A65
    ADD16 RP1,RP3 ; fs.c:3452      ADD16 RP1,RP3
.org 0x3A67
    CALL 0x438E ; fs.c:3453      CALL __os_copy4
.org 0x3A6A
    MOV16 RP0,RP1 ; fs.c:3454      MOV16 RP0,RP1
.org 0x3A6C
    MOV16 RP1,RP0 ; fs.c:3455      MOV16 RP1,RP0
.org 0x3A6E
    POP16 RP0 ; fs.c:3456      POP16 RP0
.org 0x3A70
    PUSH16 RP3 ; fs.c:3457      PUSH16 RP3
.org 0x3A72
    LDXI16 RP2,[RP0+2] ; fs.c:3458      LDXI16 RP2,[RP0+2]
.org 0x3A75
    LDXI16 RP3,[RP1+2] ; fs.c:3459      LDXI16 RP3,[RP1+2]
.org 0x3A78
    CMP16 RP2,RP3 ; fs.c:3460      CMP16 RP2,RP3
.org 0x3A7A
    BLO +16 ; fs.c:3461      BLO L_331
.org 0x3A7C
    BNE +20 ; fs.c:3462      BNE L_332
.org 0x3A7E
    LDXI16 RP2,[RP0+0] ; fs.c:3463      LDXI16 RP2,[RP0+0]
.org 0x3A81
    LDXI16 RP3,[RP1+0] ; fs.c:3464      LDXI16 RP3,[RP1+0]
.org 0x3A84
    CMP16 RP2,RP3 ; fs.c:3465      CMP16 RP2,RP3
.org 0x3A86
    BLO +4 ; fs.c:3466      BLO L_331
.org 0x3A88
    BNE +8 ; fs.c:3467      BNE L_332
.org 0x3A8A
    JR +12 ; fs.c:3468      JR L_333
.org 0x3A8C
    LDI16 RP0,0x0000 ; fs.c:3470      LDI16 RP0,0
.org 0x3A90
    JR +10 ; fs.c:3471      JR L_334
.org 0x3A92
    LDI16 RP0,0x0001 ; fs.c:3473      LDI16 RP0,1
.org 0x3A96
    JR +4 ; fs.c:3474      JR L_334
.org 0x3A98
    LDI16 RP0,0x0000 ; fs.c:3476      LDI16 RP0,0
.org 0x3A9C
    POP16 RP3 ; fs.c:3478      POP16 RP3
.org 0x3A9E
    OR R0,R1 ; fs.c:3479      OR R0,R1
.org 0x3AA0
    BEQ +7 ; fs.c:3480      BEQ L_329
.org 0x3AA2
    LDI16 RP0,0x7202 ; fs.c:3482      LDI16 RP0,0x7202
.org 0x3AA6
    JMP 0x3C0D ; fs.c:3483      JMP L_312
.org 0x3AA9
    MOV16 RP0,RP3 ; fs.c:3486      MOV16 RP0,RP3
.org 0x3AAB
    LDI16 RP1,0x001A ; fs.c:3487      LDI16 RP1,26
.org 0x3AAF
    ADD16 RP1,RP3 ; fs.c:3488      ADD16 RP1,RP3
.org 0x3AB1
    CALL 0x438E ; fs.c:3489      CALL __os_copy4
.org 0x3AB4
    MOV16 RP0,RP1 ; fs.c:3490      MOV16 RP0,RP1
.org 0x3AB6
    LDXI16 RP1,[RP0+0] ; fs.c:3491      LDXI16 RP1,[RP0+0]
.org 0x3AB9
    PUSH16 RP1 ; fs.c:3492      PUSH16 RP1
.org 0x3ABB
    LDXI16 RP1,[RP0+2] ; fs.c:3493      LDXI16 RP1,[RP0+2]
.org 0x3ABE
    PUSH16 RP1 ; fs.c:3494      PUSH16 RP1
.org 0x3AC0
    LDI16 RP0,0x0004 ; fs.c:3495      LDI16 RP0,4
.org 0x3AC4
    ADD16 RP0,RP3 ; fs.c:3496      ADD16 RP0,RP3
.org 0x3AC6
    PUSH16 RP0 ; fs.c:3497      PUSH16 RP0
.org 0x3AC8
    CALL 0x2E91 ; fs.c:3498      CALL c_6661745F676574
.org 0x3ACB
    ADJSP +6 ; fs.c:3499      ADJSP +6
.org 0x3ACD
    STXI16 [RP3+12],RP0 ; fs.c:3500      STXI16 [RP3+12],RP0
.org 0x3AD0
    LDXI16 RP0,[RP3+12] ; fs.c:3501      LDXI16 RP0,[RP3+12]
.org 0x3AD3
    OR R0,R1 ; fs.c:3502      OR R0,R1
.org 0x3AD5
    BEQ +6 ; fs.c:3503      BEQ L_335
.org 0x3AD7
    LDXI16 RP0,[RP3+12] ; fs.c:3505      LDXI16 RP0,[RP3+12]
.org 0x3ADA
    JMP 0x3C0D ; fs.c:3506      JMP L_312
.org 0x3ADD
    LDI16 RP0,0x0004 ; fs.c:3508      LDI16 RP0,4
.org 0x3AE1
    ADD16 RP0,RP3 ; fs.c:3509      ADD16 RP0,RP3
.org 0x3AE3
    LDI16 RP1,0x001A ; fs.c:3510      LDI16 RP1,26
.org 0x3AE7
    ADD16 RP1,RP3 ; fs.c:3511      ADD16 RP1,RP3
.org 0x3AE9
    CALL 0x438E ; fs.c:3512      CALL __os_copy4
.org 0x3AEC
    MOV16 RP0,RP1 ; fs.c:3513      MOV16 RP0,RP1
.org 0x3AEE
    LDI R4,0x00 ; fs.c:3514      LDI R4,0
.org 0x3AF1
    LDXI16 RP1,[RP0+0] ; fs.c:3515      LDXI16 RP1,[RP0+0]
.org 0x3AF4
    OR R4,R2 ; fs.c:3516      OR R4,R2
.org 0x3AF6
    OR R4,R3 ; fs.c:3517      OR R4,R3
.org 0x3AF8
    LDXI16 RP1,[RP0+2] ; fs.c:3518      LDXI16 RP1,[RP0+2]
.org 0x3AFB
    OR R4,R2 ; fs.c:3519      OR R4,R2
.org 0x3AFD
    OR R4,R3 ; fs.c:3520      OR R4,R3
.org 0x3AFF
    TEST R4,R4 ; fs.c:3521      TEST R4,R4
.org 0x3B01
    LDI16 RP0,0x0000 ; fs.c:3522      LDI16 RP0,0
.org 0x3B05
    BNE +2 ; fs.c:3523      BNE +2
.org 0x3B07
    INC16 RP0 ; fs.c:3524      INC16 RP0
.org 0x3B09
    OR R0,R1 ; fs.c:3525      OR R0,R1
.org 0x3B0B
    BEQ +7 ; fs.c:3526      BEQ L_337
.org 0x3B0D
    LDI16 RP0,0x7202 ; fs.c:3528      LDI16 RP0,0x7202
.org 0x3B11
    JMP 0x3C0D ; fs.c:3529      JMP L_312
.org 0x3B14
    MOV16 RP0,RP3 ; fs.c:3532      MOV16 RP0,RP3
.org 0x3B16
    LDI16 RP1,0x001A ; fs.c:3533      LDI16 RP1,26
.org 0x3B1A
    ADD16 RP1,RP3 ; fs.c:3534      ADD16 RP1,RP3
.org 0x3B1C
    CALL 0x438E ; fs.c:3535      CALL __os_copy4
.org 0x3B1F
    MOV16 RP0,RP1 ; fs.c:3536      MOV16 RP0,RP1
.org 0x3B21
    LDXI16 RP1,[RP0+0] ; fs.c:3537      LDXI16 RP1,[RP0+0]
.org 0x3B24
    PUSH16 RP1 ; fs.c:3538      PUSH16 RP1
.org 0x3B26
    LDXI16 RP1,[RP0+2] ; fs.c:3539      LDXI16 RP1,[RP0+2]
.org 0x3B29
    PUSH16 RP1 ; fs.c:3540      PUSH16 RP1
.org 0x3B2B
    LDI16 RP0,0x0004 ; fs.c:3541      LDI16 RP0,4
.org 0x3B2F
    ADD16 RP0,RP3 ; fs.c:3542      ADD16 RP0,RP3
.org 0x3B31
    LDI16 RP1,0x001E ; fs.c:3543      LDI16 RP1,30
.org 0x3B35
    ADD16 RP1,RP3 ; fs.c:3544      ADD16 RP1,RP3
.org 0x3B37
    CALL 0x438E ; fs.c:3545      CALL __os_copy4
.org 0x3B3A
    MOV16 RP0,RP1 ; fs.c:3546      MOV16 RP0,RP1
.org 0x3B3C
    LDXI16 RP1,[RP0+0] ; fs.c:3547      LDXI16 RP1,[RP0+0]
.org 0x3B3F
    PUSH16 RP1 ; fs.c:3548      PUSH16 RP1
.org 0x3B41
    LDXI16 RP1,[RP0+2] ; fs.c:3549      LDXI16 RP1,[RP0+2]
.org 0x3B44
    PUSH16 RP1 ; fs.c:3550      PUSH16 RP1
.org 0x3B46
    LDI16 RP0,0x0000 ; fs.c:3551      LDI16 RP0,0x0000
.org 0x3B4A
    MOV16 RP2,RP0 ; fs.c:3552      MOV16 RP2,RP0
.org 0x3B4C
    LDI16 RP0,0x0022 ; fs.c:3553      LDI16 RP0,34
.org 0x3B50
    ADD16 RP0,RP3 ; fs.c:3554      ADD16 RP0,RP3
.org 0x3B52
    STX16 [RP0],RP2 ; fs.c:3555      STX16 [RP0],RP2
.org 0x3B54
    LDI16 RP1,0x0000 ; fs.c:3556      LDI16 RP1,0
.org 0x3B58
    TEST R5,R5 ; fs.c:3557      TEST R5,R5
.org 0x3B5A
    BPL +4 ; fs.c:3558      BPL +4
.org 0x3B5C
    LDI16 RP1,0xFFFF ; fs.c:3559      LDI16 RP1,65535
.org 0x3B60
    STXI16 [RP0+2],RP1 ; fs.c:3560      STXI16 [RP0+2],RP1
.org 0x3B63
    LDXI16 RP1,[RP0+0] ; fs.c:3561      LDXI16 RP1,[RP0+0]
.org 0x3B66
    PUSH16 RP1 ; fs.c:3562      PUSH16 RP1
.org 0x3B68
    LDXI16 RP1,[RP0+2] ; fs.c:3563      LDXI16 RP1,[RP0+2]
.org 0x3B6B
    PUSH16 RP1 ; fs.c:3564      PUSH16 RP1
.org 0x3B6D
    CALL 0x30D8 ; fs.c:3565      CALL c_6661745F736574
.org 0x3B70
    ADJSP +12 ; fs.c:3566      ADJSP +12
.org 0x3B72
    STXI16 [RP3+12],RP0 ; fs.c:3567      STXI16 [RP3+12],RP0
.org 0x3B75
    LDXI16 RP0,[RP3+12] ; fs.c:3568      LDXI16 RP0,[RP3+12]
.org 0x3B78
    OR R0,R1 ; fs.c:3569      OR R0,R1
.org 0x3B7A
    BEQ +6 ; fs.c:3570      BEQ L_339
.org 0x3B7C
    LDXI16 RP0,[RP3+12] ; fs.c:3572      LDXI16 RP0,[RP3+12]
.org 0x3B7F
    JMP 0x3C0D ; fs.c:3573      JMP L_312
.org 0x3B82
    MOV16 RP0,RP3 ; fs.c:3575      MOV16 RP0,RP3
.org 0x3B84
    LDI16 RP1,0x001A ; fs.c:3576      LDI16 RP1,26
.org 0x3B88
    ADD16 RP1,RP3 ; fs.c:3577      ADD16 RP1,RP3
.org 0x3B8A
    CALL 0x438E ; fs.c:3578      CALL __os_copy4
.org 0x3B8D
    MOV16 RP0,RP1 ; fs.c:3579      MOV16 RP0,RP1
.org 0x3B8F
    PUSH16 RP0 ; fs.c:3580      PUSH16 RP0
.org 0x3B91
    LDI16 RP0,0x8421 ; fs.c:3581      LDI16 RP0,c_616C6C6F635F68696E74
.org 0x3B95
    LDI16 RP1,0x001E ; fs.c:3582      LDI16 RP1,30
.org 0x3B99
    ADD16 RP1,RP3 ; fs.c:3583      ADD16 RP1,RP3
.org 0x3B9B
    CALL 0x438E ; fs.c:3584      CALL __os_copy4
.org 0x3B9E
    MOV16 RP0,RP1 ; fs.c:3585      MOV16 RP0,RP1
.org 0x3BA0
    MOV16 RP1,RP0 ; fs.c:3586      MOV16 RP1,RP0
.org 0x3BA2
    POP16 RP0 ; fs.c:3587      POP16 RP0
.org 0x3BA4
    PUSH16 RP3 ; fs.c:3588      PUSH16 RP3
.org 0x3BA6
    LDXI16 RP2,[RP0+2] ; fs.c:3589      LDXI16 RP2,[RP0+2]
.org 0x3BA9
    LDXI16 RP3,[RP1+2] ; fs.c:3590      LDXI16 RP3,[RP1+2]
.org 0x3BAC
    CMP16 RP2,RP3 ; fs.c:3591      CMP16 RP2,RP3
.org 0x3BAE
    BLO +16 ; fs.c:3592      BLO L_343
.org 0x3BB0
    BNE +20 ; fs.c:3593      BNE L_344
.org 0x3BB2
    LDXI16 RP2,[RP0+0] ; fs.c:3594      LDXI16 RP2,[RP0+0]
.org 0x3BB5
    LDXI16 RP3,[RP1+0] ; fs.c:3595      LDXI16 RP3,[RP1+0]
.org 0x3BB8
    CMP16 RP2,RP3 ; fs.c:3596      CMP16 RP2,RP3
.org 0x3BBA
    BLO +4 ; fs.c:3597      BLO L_343
.org 0x3BBC
    BNE +8 ; fs.c:3598      BNE L_344
.org 0x3BBE
    JR +12 ; fs.c:3599      JR L_345
.org 0x3BC0
    LDI16 RP0,0x0001 ; fs.c:3601      LDI16 RP0,1
.org 0x3BC4
    JR +10 ; fs.c:3602      JR L_346
.org 0x3BC6
    LDI16 RP0,0x0000 ; fs.c:3604      LDI16 RP0,0
.org 0x3BCA
    JR +4 ; fs.c:3605      JR L_346
.org 0x3BCC
    LDI16 RP0,0x0000 ; fs.c:3607      LDI16 RP0,0
.org 0x3BD0
    POP16 RP3 ; fs.c:3609      POP16 RP3
.org 0x3BD2
    OR R0,R1 ; fs.c:3610      OR R0,R1
.org 0x3BD4
    BEQ +20 ; fs.c:3611      BEQ L_341
.org 0x3BD6
    MOV16 RP0,RP3 ; fs.c:3613      MOV16 RP0,RP3
.org 0x3BD8
    LDI16 RP1,0x0022 ; fs.c:3614      LDI16 RP1,34
.org 0x3BDC
    ADD16 RP1,RP3 ; fs.c:3615      ADD16 RP1,RP3
.org 0x3BDE
    CALL 0x438E ; fs.c:3616      CALL __os_copy4
.org 0x3BE1
    MOV16 RP0,RP1 ; fs.c:3617      MOV16 RP0,RP1
.org 0x3BE3
    LDI16 RP1,0x8421 ; fs.c:3618      LDI16 RP1,c_616C6C6F635F68696E74+0
.org 0x3BE7
    CALL 0x438E ; fs.c:3619      CALL __os_copy4
.org 0x3BEA
    LDI16 RP0,0x0004 ; fs.c:3621      LDI16 RP0,4
.org 0x3BEE
    ADD16 RP0,RP3 ; fs.c:3622      ADD16 RP0,RP3
.org 0x3BF0
    LDI16 RP1,0x001A ; fs.c:3623      LDI16 RP1,26
.org 0x3BF4
    ADD16 RP1,RP3 ; fs.c:3624      ADD16 RP1,RP3
.org 0x3BF6
    CALL 0x438E ; fs.c:3625      CALL __os_copy4
.org 0x3BF9
    MOV16 RP0,RP1 ; fs.c:3626      MOV16 RP0,RP1
.org 0x3BFB
    MOV16 RP1,RP3 ; fs.c:3627      MOV16 RP1,RP3
.org 0x3BFD
    CALL 0x438E ; fs.c:3628      CALL __os_copy4
.org 0x3C00
    JMP 0x3993 ; fs.c:3632      JMP L_319
.org 0x3C03
    LDI16 RP0,0x0000 ; fs.c:3636      LDI16 RP0,0x0000
.org 0x3C07
    JR +4 ; fs.c:3637      JR L_312
.org 0x3C09
    LDI16 RP0,0x0000 ; fs.c:3639      LDI16 RP0,0
.org 0x3C0D
    LDI16 RP1,0x0026 ; fs.c:3641      LDI16 RP1,38
.org 0x3C11
    ADD16 RP3,RP1 ; fs.c:3642      ADD16 RP3,RP1
.org 0x3C13
    RET ; fs.c:3643      RET
.org 0x3C14
    LDI16 RP1,0x000C ; fs.c:3647      LDI16 RP1,12
.org 0x3C18
    SUB16 RP3,RP1 ; fs.c:3648      SUB16 RP3,RP1
.org 0x3C1A
    LDI16 RP1,0xA000 ; fs.c:3649      LDI16 RP1,0xA000
.org 0x3C1E
    CMP16 RP3,RP1 ; fs.c:3650      CMP16 RP3,RP1
.org 0x3C20
    BHS +3 ; fs.c:3651      BHS +3
.org 0x3C22
    JMP 0x438B ; fs.c:3652      JMP __frame_fault
.org 0x3C25
    LD R0,[0x8410] ; fs.c:3656      LD R0,[c_77726974655F6C6F636B6564]
.org 0x3C29
    LDI R1,0x00 ; fs.c:3657      LDI R1,0
.org 0x3C2C
    OR R0,R1 ; fs.c:3658      OR R0,R1
.org 0x3C2E
    BEQ +7 ; fs.c:3659      BEQ L_351
.org 0x3C30
    LDI16 RP0,0x7206 ; fs.c:3661      LDI16 RP0,0x7206
.org 0x3C34
    JMP 0x3D07 ; fs.c:3662      JMP L_347
.org 0x3C37
    LDI16 RP0,0x8425 ; fs.c:3665      LDI16 RP0,g_info_lba_1045
.org 0x3C3B
    LDI16 RP1,0x0008 ; fs.c:3666      LDI16 RP1,8
.org 0x3C3F
    ADD16 RP1,RP3 ; fs.c:3667      ADD16 RP1,RP3
.org 0x3C41
    CALL 0x438E ; fs.c:3668      CALL __os_copy4
.org 0x3C44
    MOV16 RP0,RP1 ; fs.c:3669      MOV16 RP0,RP1
.org 0x3C46
    LDXI16 RP1,[RP0+0] ; fs.c:3670      LDXI16 RP1,[RP0+0]
.org 0x3C49
    PUSH16 RP1 ; fs.c:3671      PUSH16 RP1
.org 0x3C4B
    LDXI16 RP1,[RP0+2] ; fs.c:3672      LDXI16 RP1,[RP0+2]
.org 0x3C4E
    PUSH16 RP1 ; fs.c:3673      PUSH16 RP1
.org 0x3C50
    LDI16 RP0,0x0000 ; fs.c:3674      LDI16 RP0,0x0000
.org 0x3C54
    LDI R1,0x00 ; fs.c:3675      LDI R1,0
.org 0x3C57
    PUSH16 RP0 ; fs.c:3676      PUSH16 RP0
.org 0x3C59
    CALL 0x413B ; fs.c:3677      CALL fn_info_87
.org 0x3C5C
    ADJSP +6 ; fs.c:3678      ADJSP +6
.org 0x3C5E
    STXI16 [RP3+0],RP0 ; fs.c:3679      STXI16 [RP3+0],RP0
.org 0x3C61
    LDXI16 RP0,[RP3+0] ; fs.c:3680      LDXI16 RP0,[RP3+0]
.org 0x3C64
    OR R0,R1 ; fs.c:3681      OR R0,R1
.org 0x3C66
    BEQ +6 ; fs.c:3682      BEQ L_353
.org 0x3C68
    LDXI16 RP0,[RP3+0] ; fs.c:3684      LDXI16 RP0,[RP3+0]
.org 0x3C6B
    JMP 0x3D07 ; fs.c:3685      JMP L_347
.org 0x3C6E
    LDI16 RP0,0x8429 ; fs.c:3687      LDI16 RP0,g_backup_info_1049
.org 0x3C72
    LDI16 RP1,0x0008 ; fs.c:3688      LDI16 RP1,8
.org 0x3C76
    ADD16 RP1,RP3 ; fs.c:3689      ADD16 RP1,RP3
.org 0x3C78
    CALL 0x438E ; fs.c:3690      CALL __os_copy4
.org 0x3C7B
    MOV16 RP0,RP1 ; fs.c:3691      MOV16 RP0,RP1
.org 0x3C7D
    LDXI16 RP1,[RP0+0] ; fs.c:3692      LDXI16 RP1,[RP0+0]
.org 0x3C80
    PUSH16 RP1 ; fs.c:3693      PUSH16 RP1
.org 0x3C82
    LDXI16 RP1,[RP0+2] ; fs.c:3694      LDXI16 RP1,[RP0+2]
.org 0x3C85
    PUSH16 RP1 ; fs.c:3695      PUSH16 RP1
.org 0x3C87
    LDI16 RP0,0x0000 ; fs.c:3696      LDI16 RP0,0x0000
.org 0x3C8B
    LDI R1,0x00 ; fs.c:3697      LDI R1,0
.org 0x3C8E
    PUSH16 RP0 ; fs.c:3698      PUSH16 RP0
.org 0x3C90
    CALL 0x413B ; fs.c:3699      CALL fn_info_87
.org 0x3C93
    ADJSP +6 ; fs.c:3700      ADJSP +6
.org 0x3C95
    STXI16 [RP3+0],RP0 ; fs.c:3701      STXI16 [RP3+0],RP0
.org 0x3C98
    LDXI16 RP0,[RP3+0] ; fs.c:3702      LDXI16 RP0,[RP3+0]
.org 0x3C9B
    OR R0,R1 ; fs.c:3703      OR R0,R1
.org 0x3C9D
    BEQ +5 ; fs.c:3704      BEQ L_355
.org 0x3C9F
    LDXI16 RP0,[RP3+0] ; fs.c:3706      LDXI16 RP0,[RP3+0]
.org 0x3CA2
    JR +99 ; fs.c:3707      JR L_347
.org 0x3CA4
    LDI16 RP0,0x8425 ; fs.c:3710      LDI16 RP0,g_info_lba_1045
.org 0x3CA8
    LDI16 RP1,0x0008 ; fs.c:3711      LDI16 RP1,8
.org 0x3CAC
    ADD16 RP1,RP3 ; fs.c:3712      ADD16 RP1,RP3
.org 0x3CAE
    CALL 0x438E ; fs.c:3713      CALL __os_copy4
.org 0x3CB1
    MOV16 RP0,RP1 ; fs.c:3714      MOV16 RP0,RP1
.org 0x3CB3
    LDXI16 RP1,[RP0+0] ; fs.c:3715      LDXI16 RP1,[RP0+0]
.org 0x3CB6
    PUSH16 RP1 ; fs.c:3716      PUSH16 RP1
.org 0x3CB8
    LDXI16 RP1,[RP0+2] ; fs.c:3717      LDXI16 RP1,[RP0+2]
.org 0x3CBB
    PUSH16 RP1 ; fs.c:3718      PUSH16 RP1
.org 0x3CBD
    LDI16 RP0,0x0001 ; fs.c:3719      LDI16 RP0,0x0001
.org 0x3CC1
    LDI R1,0x00 ; fs.c:3720      LDI R1,0
.org 0x3CC4
    PUSH16 RP0 ; fs.c:3721      PUSH16 RP0
.org 0x3CC6
    CALL 0x413B ; fs.c:3722      CALL fn_info_87
.org 0x3CC9
    ADJSP +6 ; fs.c:3723      ADJSP +6
.org 0x3CCB
    STXI16 [RP3+0],RP0 ; fs.c:3724      STXI16 [RP3+0],RP0
.org 0x3CCE
    LDXI16 RP0,[RP3+0] ; fs.c:3725      LDXI16 RP0,[RP3+0]
.org 0x3CD1
    OR R0,R1 ; fs.c:3726      OR R0,R1
.org 0x3CD3
    BEQ +5 ; fs.c:3727      BEQ L_357
.org 0x3CD5
    LDXI16 RP0,[RP3+0] ; fs.c:3729      LDXI16 RP0,[RP3+0]
.org 0x3CD8
    JR +45 ; fs.c:3730      JR L_347
.org 0x3CDA
    LDI16 RP0,0x8429 ; fs.c:3732      LDI16 RP0,g_backup_info_1049
.org 0x3CDE
    LDI16 RP1,0x0008 ; fs.c:3733      LDI16 RP1,8
.org 0x3CE2
    ADD16 RP1,RP3 ; fs.c:3734      ADD16 RP1,RP3
.org 0x3CE4
    CALL 0x438E ; fs.c:3735      CALL __os_copy4
.org 0x3CE7
    MOV16 RP0,RP1 ; fs.c:3736      MOV16 RP0,RP1
.org 0x3CE9
    LDXI16 RP1,[RP0+0] ; fs.c:3737      LDXI16 RP1,[RP0+0]
.org 0x3CEC
    PUSH16 RP1 ; fs.c:3738      PUSH16 RP1
.org 0x3CEE
    LDXI16 RP1,[RP0+2] ; fs.c:3739      LDXI16 RP1,[RP0+2]
.org 0x3CF1
    PUSH16 RP1 ; fs.c:3740      PUSH16 RP1
.org 0x3CF3
    LDI16 RP0,0x0001 ; fs.c:3741      LDI16 RP0,0x0001
.org 0x3CF7
    LDI R1,0x00 ; fs.c:3742      LDI R1,0
.org 0x3CFA
    PUSH16 RP0 ; fs.c:3743      PUSH16 RP0
.org 0x3CFC
    CALL 0x413B ; fs.c:3744      CALL fn_info_87
.org 0x3CFF
    ADJSP +6 ; fs.c:3745      ADJSP +6
.org 0x3D01
    JR +4 ; fs.c:3746      JR L_347
.org 0x3D03
    LDI16 RP0,0x0000 ; fs.c:3748      LDI16 RP0,0
.org 0x3D07
    LDI16 RP1,0x000C ; fs.c:3750      LDI16 RP1,12
.org 0x3D0B
    ADD16 RP3,RP1 ; fs.c:3751      ADD16 RP3,RP1
.org 0x3D0D
    RET ; fs.c:3752      RET
.org 0x3D0E
    LDI16 RP1,0x000E ; fs.c:3756      LDI16 RP1,14
.org 0x3D12
    SUB16 RP3,RP1 ; fs.c:3757      SUB16 RP3,RP1
.org 0x3D14
    LDI16 RP1,0xA000 ; fs.c:3758      LDI16 RP1,0xA000
.org 0x3D18
    CMP16 RP3,RP1 ; fs.c:3759      CMP16 RP3,RP1
.org 0x3D1A
    BHS +3 ; fs.c:3760      BHS +3
.org 0x3D1C
    JMP 0x438B ; fs.c:3761      JMP __frame_fault
.org 0x3D1F
    LDS16 RP0,[SP+6] ; fs.c:3762      LDS16 RP0,[SP+6]
.org 0x3D22
    STXI [RP3+0],R0 ; fs.c:3763      STXI [RP3+0],R0
.org 0x3D25
    LDS16 RP0,[SP+4] ; fs.c:3764      LDS16 RP0,[SP+4]
.org 0x3D28
    STXI16 [RP3+1],RP0 ; fs.c:3765      STXI16 [RP3+1],RP0
.org 0x3D2B
    LDS16 RP0,[SP+2] ; fs.c:3766      LDS16 RP0,[SP+2]
.org 0x3D2E
    STXI16 [RP3+3],RP0 ; fs.c:3767      STXI16 [RP3+3],RP0
.org 0x3D31
    LDI16 RP0,0x0010 ; fs.c:3770      LDI16 RP0,0x0010
.org 0x3D35
    PUSH16 RP0 ; fs.c:3771      PUSH16 RP0
.org 0x3D37
    LDXI R0,[RP3+0] ; fs.c:3772      LDXI R0,[RP3+0]
.org 0x3D3A
    LDI R1,0x00 ; fs.c:3773      LDI R1,0
.org 0x3D3D
    SHL R0 ; fs.c:3774      SHL R0
.org 0x3D3F
    RCL R1 ; fs.c:3775      RCL R1
.org 0x3D41
    MOV16 RP1,RP0 ; fs.c:3776      MOV16 RP1,RP0
.org 0x3D43
    POP16 RP0 ; fs.c:3777      POP16 RP0
.org 0x3D45
    ADD16 RP0,RP1 ; fs.c:3778      ADD16 RP0,RP1
.org 0x3D47
    PUSH16 RP0 ; fs.c:3779      PUSH16 RP0
.org 0x3D49
    LDXI16 RP0,[RP3+1] ; fs.c:3780      LDXI16 RP0,[RP3+1]
.org 0x3D4C
    LDI R2,0x07 ; fs.c:3781      LDI R2,7
.org 0x3D4F
    SHR R1 ; fs.c:3783      SHR R1
.org 0x3D51
    RCR R0 ; fs.c:3784      RCR R0
.org 0x3D53
    DEC R2 ; fs.c:3785      DEC R2
.org 0x3D55
    BNE -8 ; fs.c:3786      BNE L_362
.org 0x3D57
    MOV16 RP1,RP0 ; fs.c:3787      MOV16 RP1,RP0
.org 0x3D59
    POP16 RP0 ; fs.c:3788      POP16 RP0
.org 0x3D5B
    ADD16 RP0,RP1 ; fs.c:3789      ADD16 RP0,RP1
.org 0x3D5D
    PUSH16 RP0 ; fs.c:3790      PUSH16 RP0
.org 0x3D5F
    LDXI16 RP0,[RP3+1] ; fs.c:3791      LDXI16 RP0,[RP3+1]
.org 0x3D62
    ANDI R0,0x7F ; fs.c:3792      ANDI R0,127
.org 0x3D65
    LDI R1,0x00 ; fs.c:3793      LDI R1,0
.org 0x3D68
    LDI R2,0x05 ; fs.c:3794      LDI R2,5
.org 0x3D6B
    SHL R0 ; fs.c:3796      SHL R0
.org 0x3D6D
    RCL R1 ; fs.c:3797      RCL R1
.org 0x3D6F
    DEC R2 ; fs.c:3798      DEC R2
.org 0x3D71
    BNE -8 ; fs.c:3799      BNE L_363
.org 0x3D73
    PUSH16 RP0 ; fs.c:3800      PUSH16 RP0
.org 0x3D75
    LDXI16 RP0,[RP3+3] ; fs.c:3801      LDXI16 RP0,[RP3+3]
.org 0x3D78
    PUSH16 RP0 ; fs.c:3802      PUSH16 RP0
.org 0x3D7A
    LDI16 RP0,0x0020 ; fs.c:3803      LDI16 RP0,0x0020
.org 0x3D7E
    PUSH16 RP0 ; fs.c:3804      PUSH16 RP0
.org 0x3D80
    CALL 0x6C21 ; fs.c:3805      CALL c_61686E385F62616E6B5F72656164
.org 0x3D83
    ADJSP +8 ; fs.c:3806      ADJSP +8
.org 0x3D85
    JR +4 ; fs.c:3807      JR L_359
.org 0x3D87
    LDI16 RP0,0x0000 ; fs.c:3809      LDI16 RP0,0
.org 0x3D8B
    LDI16 RP1,0x000E ; fs.c:3811      LDI16 RP1,14
.org 0x3D8F
    ADD16 RP3,RP1 ; fs.c:3812      ADD16 RP3,RP1
.org 0x3D91
    RET ; fs.c:3813      RET
.org 0x3D92
    LDI16 RP1,0x000E ; fs.c:3817      LDI16 RP1,14
.org 0x3D96
    SUB16 RP3,RP1 ; fs.c:3818      SUB16 RP3,RP1
.org 0x3D98
    LDI16 RP1,0xA000 ; fs.c:3819      LDI16 RP1,0xA000
.org 0x3D9C
    CMP16 RP3,RP1 ; fs.c:3820      CMP16 RP3,RP1
.org 0x3D9E
    BHS +3 ; fs.c:3821      BHS +3
.org 0x3DA0
    JMP 0x438B ; fs.c:3822      JMP __frame_fault
.org 0x3DA3
    LDS16 RP0,[SP+6] ; fs.c:3823      LDS16 RP0,[SP+6]
.org 0x3DA6
    STXI [RP3+0],R0 ; fs.c:3824      STXI [RP3+0],R0
.org 0x3DA9
    LDS16 RP0,[SP+4] ; fs.c:3825      LDS16 RP0,[SP+4]
.org 0x3DAC
    STXI16 [RP3+1],RP0 ; fs.c:3826      STXI16 [RP3+1],RP0
.org 0x3DAF
    LDS16 RP0,[SP+2] ; fs.c:3827      LDS16 RP0,[SP+2]
.org 0x3DB2
    STXI16 [RP3+3],RP0 ; fs.c:3828      STXI16 [RP3+3],RP0
.org 0x3DB5
    LDI16 RP0,0x0010 ; fs.c:3831      LDI16 RP0,0x0010
.org 0x3DB9
    PUSH16 RP0 ; fs.c:3832      PUSH16 RP0
.org 0x3DBB
    LDXI R0,[RP3+0] ; fs.c:3833      LDXI R0,[RP3+0]
.org 0x3DBE
    LDI R1,0x00 ; fs.c:3834      LDI R1,0
.org 0x3DC1
    SHL R0 ; fs.c:3835      SHL R0
.org 0x3DC3
    RCL R1 ; fs.c:3836      RCL R1
.org 0x3DC5
    MOV16 RP1,RP0 ; fs.c:3837      MOV16 RP1,RP0
.org 0x3DC7
    POP16 RP0 ; fs.c:3838      POP16 RP0
.org 0x3DC9
    ADD16 RP0,RP1 ; fs.c:3839      ADD16 RP0,RP1
.org 0x3DCB
    PUSH16 RP0 ; fs.c:3840      PUSH16 RP0
.org 0x3DCD
    LDXI16 RP0,[RP3+1] ; fs.c:3841      LDXI16 RP0,[RP3+1]
.org 0x3DD0
    LDI R2,0x07 ; fs.c:3842      LDI R2,7
.org 0x3DD3
    SHR R1 ; fs.c:3844      SHR R1
.org 0x3DD5
    RCR R0 ; fs.c:3845      RCR R0
.org 0x3DD7
    DEC R2 ; fs.c:3846      DEC R2
.org 0x3DD9
    BNE -8 ; fs.c:3847      BNE L_367
.org 0x3DDB
    MOV16 RP1,RP0 ; fs.c:3848      MOV16 RP1,RP0
.org 0x3DDD
    POP16 RP0 ; fs.c:3849      POP16 RP0
.org 0x3DDF
    ADD16 RP0,RP1 ; fs.c:3850      ADD16 RP0,RP1
.org 0x3DE1
    PUSH16 RP0 ; fs.c:3851      PUSH16 RP0
.org 0x3DE3
    LDXI16 RP0,[RP3+1] ; fs.c:3852      LDXI16 RP0,[RP3+1]
.org 0x3DE6
    ANDI R0,0x7F ; fs.c:3853      ANDI R0,127
.org 0x3DE9
    LDI R1,0x00 ; fs.c:3854      LDI R1,0
.org 0x3DEC
    LDI R2,0x05 ; fs.c:3855      LDI R2,5
.org 0x3DEF
    SHL R0 ; fs.c:3857      SHL R0
.org 0x3DF1
    RCL R1 ; fs.c:3858      RCL R1
.org 0x3DF3
    DEC R2 ; fs.c:3859      DEC R2
.org 0x3DF5
    BNE -8 ; fs.c:3860      BNE L_368
.org 0x3DF7
    PUSH16 RP0 ; fs.c:3861      PUSH16 RP0
.org 0x3DF9
    LDXI16 RP0,[RP3+3] ; fs.c:3862      LDXI16 RP0,[RP3+3]
.org 0x3DFC
    PUSH16 RP0 ; fs.c:3863      PUSH16 RP0
.org 0x3DFE
    LDI16 RP0,0x0020 ; fs.c:3864      LDI16 RP0,0x0020
.org 0x3E02
    PUSH16 RP0 ; fs.c:3865      PUSH16 RP0
.org 0x3E04
    CALL 0x6D5F ; fs.c:3866      CALL c_61686E385F62616E6B5F7772697465
.org 0x3E07
    ADJSP +8 ; fs.c:3867      ADJSP +8
.org 0x3E09
    JR +4 ; fs.c:3868      JR L_364
.org 0x3E0B
    LDI16 RP0,0x0000 ; fs.c:3870      LDI16 RP0,0
.org 0x3E0F
    LDI16 RP1,0x000E ; fs.c:3872      LDI16 RP1,14
.org 0x3E13
    ADD16 RP3,RP1 ; fs.c:3873      ADD16 RP3,RP1
.org 0x3E15
    RET ; fs.c:3874      RET
.org 0x3E16
    LDI16 RP1,0x0026 ; fs.c:3878      LDI16 RP1,38
.org 0x3E1A
    SUB16 RP3,RP1 ; fs.c:3879      SUB16 RP3,RP1
.org 0x3E1C
    LDI16 RP1,0xA000 ; fs.c:3880      LDI16 RP1,0xA000
.org 0x3E20
    CMP16 RP3,RP1 ; fs.c:3881      CMP16 RP3,RP1
.org 0x3E22
    BHS +3 ; fs.c:3882      BHS +3
.org 0x3E24
    JMP 0x438B ; fs.c:3883      JMP __frame_fault
.org 0x3E27
    LDS16 RP0,[SP+6] ; fs.c:3884      LDS16 RP0,[SP+6]
.org 0x3E2A
    STXI16 [RP3+0],RP0 ; fs.c:3885      STXI16 [RP3+0],RP0
.org 0x3E2D
    LDS16 RP0,[SP+4] ; fs.c:3886      LDS16 RP0,[SP+4]
.org 0x3E30
    STXI16 [RP3+2],RP0 ; fs.c:3887      STXI16 [RP3+2],RP0
.org 0x3E33
    LDS16 RP0,[SP+2] ; fs.c:3888      LDS16 RP0,[SP+2]
.org 0x3E36
    STXI16 [RP3+4],RP0 ; fs.c:3889      STXI16 [RP3+4],RP0
.org 0x3E39
    MOV16 RP0,RP3 ; fs.c:3897      MOV16 RP0,RP3
.org 0x3E3B
    LDI16 RP1,0x0016 ; fs.c:3898      LDI16 RP1,22
.org 0x3E3F
    ADD16 RP1,RP3 ; fs.c:3899      ADD16 RP1,RP3
.org 0x3E41
    CALL 0x438E ; fs.c:3900      CALL __os_copy4
.org 0x3E44
    MOV16 RP0,RP1 ; fs.c:3901      MOV16 RP0,RP1
.org 0x3E46
    LDXI16 RP1,[RP0+0] ; fs.c:3902      LDXI16 RP1,[RP0+0]
.org 0x3E49
    PUSH16 RP1 ; fs.c:3903      PUSH16 RP1
.org 0x3E4B
    LDXI16 RP1,[RP0+2] ; fs.c:3904      LDXI16 RP1,[RP0+2]
.org 0x3E4E
    PUSH16 RP1 ; fs.c:3905      PUSH16 RP1
.org 0x3E50
    CALL 0x2B51 ; fs.c:3906      CALL c_6C6567616C
.org 0x3E53
    ADJSP +4 ; fs.c:3907      ADJSP +4
.org 0x3E55
    OR R0,R1 ; fs.c:3908      OR R0,R1
.org 0x3E57
    LDI16 RP0,0x0000 ; fs.c:3909      LDI16 RP0,0
.org 0x3E5B
    BNE +2 ; fs.c:3910      BNE +2
.org 0x3E5D
    INC16 RP0 ; fs.c:3911      INC16 RP0
.org 0x3E5F
    OR R0,R1 ; fs.c:3912      OR R0,R1
.org 0x3E61
    BEQ +7 ; fs.c:3913      BEQ L_377
.org 0x3E63
    LDI16 RP0,0x7202 ; fs.c:3915      LDI16 RP0,0x7202
.org 0x3E67
    JMP 0x4134 ; fs.c:3916      JMP L_369
.org 0x3E6A
    LDI16 RP0,0x8419 ; fs.c:3919      LDI16 RP0,c_6661745F7374617274
.org 0x3E6E
    LDI16 RP1,0x0016 ; fs.c:3920      LDI16 RP1,22
.org 0x3E72
    ADD16 RP1,RP3 ; fs.c:3921      ADD16 RP1,RP3
.org 0x3E74
    CALL 0x438E ; fs.c:3922      CALL __os_copy4
.org 0x3E77
    MOV16 RP0,RP1 ; fs.c:3923      MOV16 RP0,RP1
.org 0x3E79
    PUSH16 RP0 ; fs.c:3924      PUSH16 RP0
.org 0x3E7B
    MOV16 RP0,RP3 ; fs.c:3925      MOV16 RP0,RP3
.org 0x3E7D
    LDI16 RP1,0x001A ; fs.c:3926      LDI16 RP1,26
.org 0x3E81
    ADD16 RP1,RP3 ; fs.c:3927      ADD16 RP1,RP3
.org 0x3E83
    CALL 0x438E ; fs.c:3928      CALL __os_copy4
.org 0x3E86
    MOV16 RP0,RP1 ; fs.c:3929      MOV16 RP0,RP1
.org 0x3E88
    LDI R2,0x07 ; fs.c:3930      LDI R2,7
.org 0x3E8B
    ANDI R2,0x1F ; fs.c:3931      ANDI R2,31
.org 0x3E8E
    BEQ +36 ; fs.c:3932      BEQ L_380
.org 0x3E90
    LDXI R4,[RP0+3] ; fs.c:3934      LDXI R4,[RP0+3]
.org 0x3E93
    SHR R4 ; fs.c:3935      SHR R4
.org 0x3E95
    STXI [RP0+3],R4 ; fs.c:3936      STXI [RP0+3],R4
.org 0x3E98
    LDXI R4,[RP0+2] ; fs.c:3937      LDXI R4,[RP0+2]
.org 0x3E9B
    RCR R4 ; fs.c:3938      RCR R4
.org 0x3E9D
    STXI [RP0+2],R4 ; fs.c:3939      STXI [RP0+2],R4
.org 0x3EA0
    LDXI R4,[RP0+1] ; fs.c:3940      LDXI R4,[RP0+1]
.org 0x3EA3
    RCR R4 ; fs.c:3941      RCR R4
.org 0x3EA5
    STXI [RP0+1],R4 ; fs.c:3942      STXI [RP0+1],R4
.org 0x3EA8
    LDXI R4,[RP0+0] ; fs.c:3943      LDXI R4,[RP0+0]
.org 0x3EAB
    RCR R4 ; fs.c:3944      RCR R4
.org 0x3EAD
    STXI [RP0+0],R4 ; fs.c:3945      STXI [RP0+0],R4
.org 0x3EB0
    DEC R2 ; fs.c:3946      DEC R2
.org 0x3EB2
    BNE -36 ; fs.c:3947      BNE L_379
.org 0x3EB4
    MOV16 RP1,RP0 ; fs.c:3949      MOV16 RP1,RP0
.org 0x3EB6
    POP16 RP0 ; fs.c:3950      POP16 RP0
.org 0x3EB8
    PUSH16 RP3 ; fs.c:3951      PUSH16 RP3
.org 0x3EBA
    LDXI16 RP2,[RP0+0] ; fs.c:3952      LDXI16 RP2,[RP0+0]
.org 0x3EBD
    LDXI16 RP3,[RP1+0] ; fs.c:3953      LDXI16 RP3,[RP1+0]
.org 0x3EC0
    ADD16 RP2,RP3 ; fs.c:3954      ADD16 RP2,RP3
.org 0x3EC2
    STXI16 [RP0+0],RP2 ; fs.c:3955      STXI16 [RP0+0],RP2
.org 0x3EC5
    LDXI16 RP2,[RP0+2] ; fs.c:3956      LDXI16 RP2,[RP0+2]
.org 0x3EC8
    LDXI16 RP3,[RP1+2] ; fs.c:3957      LDXI16 RP3,[RP1+2]
.org 0x3ECB
    ADC16 RP2,RP3 ; fs.c:3958      ADC16 RP2,RP3
.org 0x3ECD
    STXI16 [RP0+2],RP2 ; fs.c:3959      STXI16 [RP0+2],RP2
.org 0x3ED0
    POP16 RP3 ; fs.c:3960      POP16 RP3
.org 0x3ED2
    LDI16 RP1,0x0006 ; fs.c:3961      LDI16 RP1,6
.org 0x3ED6
    ADD16 RP1,RP3 ; fs.c:3962      ADD16 RP1,RP3
.org 0x3ED8
    CALL 0x438E ; fs.c:3963      CALL __os_copy4
.org 0x3EDB
    MOV16 RP0,RP3 ; fs.c:3964      MOV16 RP0,RP3
.org 0x3EDD
    LDI16 RP1,0x0016 ; fs.c:3965      LDI16 RP1,22
.org 0x3EE1
    ADD16 RP1,RP3 ; fs.c:3966      ADD16 RP1,RP3
.org 0x3EE3
    CALL 0x438E ; fs.c:3967      CALL __os_copy4
.org 0x3EE6
    MOV16 RP0,RP1 ; fs.c:3968      MOV16 RP0,RP1
.org 0x3EE8
    LDX16 RP0,[RP0] ; fs.c:3969      LDX16 RP0,[RP0]
.org 0x3EEA
    ANDI R0,0x7F ; fs.c:3970      ANDI R0,127
.org 0x3EED
    LDI R1,0x00 ; fs.c:3971      LDI R1,0
.org 0x3EF0
    SHL R0 ; fs.c:3972      SHL R0
.org 0x3EF2
    RCL R1 ; fs.c:3973      RCL R1
.org 0x3EF4
    SHL R0 ; fs.c:3974      SHL R0
.org 0x3EF6
    RCL R1 ; fs.c:3975      RCL R1
.org 0x3EF8
    STXI16 [RP3+18],RP0 ; fs.c:3976      STXI16 [RP3+18],RP0
.org 0x3EFB
    LD R0,[0x8831] ; fs.c:3978      LD R0,[g_cache_valid_2081]
.org 0x3EFF
    LDI R1,0x00 ; fs.c:3979      LDI R1,0
.org 0x3F02
    OR R0,R1 ; fs.c:3980      OR R0,R1
.org 0x3F04
    LDI16 RP0,0x0000 ; fs.c:3981      LDI16 RP0,0
.org 0x3F08
    BNE +2 ; fs.c:3982      BNE +2
.org 0x3F0A
    INC16 RP0 ; fs.c:3983      INC16 RP0
.org 0x3F0C
    OR R0,R1 ; fs.c:3984      OR R0,R1
.org 0x3F0E
    BNE +96 ; fs.c:3985      BNE L_383
.org 0x3F10
    LDI16 RP0,0x842D ; fs.c:3987      LDI16 RP0,g_cache_at_1053
.org 0x3F14
    LDI16 RP1,0x0016 ; fs.c:3988      LDI16 RP1,22
.org 0x3F18
    ADD16 RP1,RP3 ; fs.c:3989      ADD16 RP1,RP3
.org 0x3F1A
    CALL 0x438E ; fs.c:3990      CALL __os_copy4
.org 0x3F1D
    MOV16 RP0,RP1 ; fs.c:3991      MOV16 RP0,RP1
.org 0x3F1F
    PUSH16 RP0 ; fs.c:3992      PUSH16 RP0
.org 0x3F21
    LDI16 RP0,0x0006 ; fs.c:3993      LDI16 RP0,6
.org 0x3F25
    ADD16 RP0,RP3 ; fs.c:3994      ADD16 RP0,RP3
.org 0x3F27
    LDI16 RP1,0x001A ; fs.c:3995      LDI16 RP1,26
.org 0x3F2B
    ADD16 RP1,RP3 ; fs.c:3996      ADD16 RP1,RP3
.org 0x3F2D
    CALL 0x438E ; fs.c:3997      CALL __os_copy4
.org 0x3F30
    MOV16 RP0,RP1 ; fs.c:3998      MOV16 RP0,RP1
.org 0x3F32
    MOV16 RP1,RP0 ; fs.c:3999      MOV16 RP1,RP0
.org 0x3F34
    POP16 RP0 ; fs.c:4000      POP16 RP0
.org 0x3F36
    PUSH16 RP3 ; fs.c:4001      PUSH16 RP3
.org 0x3F38
    LDXI16 RP2,[RP0+2] ; fs.c:4002      LDXI16 RP2,[RP0+2]
.org 0x3F3B
    LDXI16 RP3,[RP1+2] ; fs.c:4003      LDXI16 RP3,[RP1+2]
.org 0x3F3E
    CMP16 RP2,RP3 ; fs.c:4004      CMP16 RP2,RP3
.org 0x3F40
    BLO +16 ; fs.c:4005      BLO L_385
.org 0x3F42
    BNE +20 ; fs.c:4006      BNE L_386
.org 0x3F44
    LDXI16 RP2,[RP0+0] ; fs.c:4007      LDXI16 RP2,[RP0+0]
.org 0x3F47
    LDXI16 RP3,[RP1+0] ; fs.c:4008      LDXI16 RP3,[RP1+0]
.org 0x3F4A
    CMP16 RP2,RP3 ; fs.c:4009      CMP16 RP2,RP3
.org 0x3F4C
    BLO +4 ; fs.c:4010      BLO L_385
.org 0x3F4E
    BNE +8 ; fs.c:4011      BNE L_386
.org 0x3F50
    JR +12 ; fs.c:4012      JR L_387
.org 0x3F52
    LDI16 RP0,0x0001 ; fs.c:4014      LDI16 RP0,1
.org 0x3F56
    JR +10 ; fs.c:4015      JR L_388
.org 0x3F58
    LDI16 RP0,0x0001 ; fs.c:4017      LDI16 RP0,1
.org 0x3F5C
    JR +4 ; fs.c:4018      JR L_388
.org 0x3F5E
    LDI16 RP0,0x0000 ; fs.c:4020      LDI16 RP0,0
.org 0x3F62
    POP16 RP3 ; fs.c:4022      POP16 RP3
.org 0x3F64
    OR R0,R1 ; fs.c:4023      OR R0,R1
.org 0x3F66
    LDI16 RP0,0x0000 ; fs.c:4024      LDI16 RP0,0
.org 0x3F6A
    BEQ +2 ; fs.c:4025      BEQ +2
.org 0x3F6C
    INC16 RP0 ; fs.c:4026      INC16 RP0
.org 0x3F6E
    JR +4 ; fs.c:4027      JR L_384
.org 0x3F70
    LDI16 RP0,0x0001 ; fs.c:4029      LDI16 RP0,1
.org 0x3F74
    OR R0,R1 ; fs.c:4031      OR R0,R1
.org 0x3F76
    BNE +3 ; fs.c:4032      BNE +3
.org 0x3F78
    JMP 0x4044 ; fs.c:4033      JMP L_381
.org 0x3F7B
    LDI16 RP0,0x0000 ; fs.c:4035      LDI16 RP0,0x0000
.org 0x3F7F
    LDI R1,0x00 ; fs.c:4036      LDI R1,0
.org 0x3F82
    ST [0x8831],R0 ; fs.c:4037      ST [g_cache_valid_2081+0],R0
.org 0x3F86
    LDI16 RP0,0x0006 ; fs.c:4038      LDI16 RP0,6
.org 0x3F8A
    ADD16 RP0,RP3 ; fs.c:4039      ADD16 RP0,RP3
.org 0x3F8C
    LDI16 RP1,0x001E ; fs.c:4040      LDI16 RP1,30
.org 0x3F90
    ADD16 RP1,RP3 ; fs.c:4041      ADD16 RP1,RP3
.org 0x3F92
    CALL 0x438E ; fs.c:4042      CALL __os_copy4
.org 0x3F95
    MOV16 RP0,RP1 ; fs.c:4043      MOV16 RP0,RP1
.org 0x3F97
    LDXI16 RP1,[RP0+0] ; fs.c:4044      LDXI16 RP1,[RP0+0]
.org 0x3F9A
    PUSH16 RP1 ; fs.c:4045      PUSH16 RP1
.org 0x3F9C
    LDXI16 RP1,[RP0+2] ; fs.c:4046      LDXI16 RP1,[RP0+2]
.org 0x3F9F
    PUSH16 RP1 ; fs.c:4047      PUSH16 RP1
.org 0x3FA1
    LDI16 RP0,0x8431 ; fs.c:4048      LDI16 RP0,g_fat_a_1057
.org 0x3FA5
    PUSH16 RP0 ; fs.c:4049      PUSH16 RP0
.org 0x3FA7
    CALL 0x2C40 ; fs.c:4050      CALL c_726561645F736563746F72
.org 0x3FAA
    ADJSP +6 ; fs.c:4051      ADJSP +6
.org 0x3FAC
    STXI16 [RP3+20],RP0 ; fs.c:4052      STXI16 [RP3+20],RP0
.org 0x3FAF
    LDXI16 RP0,[RP3+20] ; fs.c:4053      LDXI16 RP0,[RP3+20]
.org 0x3FB2
    OR R0,R1 ; fs.c:4054      OR R0,R1
.org 0x3FB4
    BEQ +6 ; fs.c:4055      BEQ L_390
.org 0x3FB6
    LDXI16 RP0,[RP3+20] ; fs.c:4057      LDXI16 RP0,[RP3+20]
.org 0x3FB9
    JMP 0x4134 ; fs.c:4058      JMP L_369
.org 0x3FBC
    LDI16 RP0,0x0006 ; fs.c:4061      LDI16 RP0,6
.org 0x3FC0
    ADD16 RP0,RP3 ; fs.c:4062      ADD16 RP0,RP3
.org 0x3FC2
    LDI16 RP1,0x001E ; fs.c:4063      LDI16 RP1,30
.org 0x3FC6
    ADD16 RP1,RP3 ; fs.c:4064      ADD16 RP1,RP3
.org 0x3FC8
    CALL 0x438E ; fs.c:4065      CALL __os_copy4
.org 0x3FCB
    MOV16 RP0,RP1 ; fs.c:4066      MOV16 RP0,RP1
.org 0x3FCD
    PUSH16 RP0 ; fs.c:4067      PUSH16 RP0
.org 0x3FCF
    LDI16 RP0,0x841D ; fs.c:4068      LDI16 RP0,c_6661745F73697A65
.org 0x3FD3
    LDI16 RP1,0x0022 ; fs.c:4069      LDI16 RP1,34
.org 0x3FD7
    ADD16 RP1,RP3 ; fs.c:4070      ADD16 RP1,RP3
.org 0x3FD9
    CALL 0x438E ; fs.c:4071      CALL __os_copy4
.org 0x3FDC
    MOV16 RP0,RP1 ; fs.c:4072      MOV16 RP0,RP1
.org 0x3FDE
    MOV16 RP1,RP0 ; fs.c:4073      MOV16 RP1,RP0
.org 0x3FE0
    POP16 RP0 ; fs.c:4074      POP16 RP0
.org 0x3FE2
    PUSH16 RP3 ; fs.c:4075      PUSH16 RP3
.org 0x3FE4
    LDXI16 RP2,[RP0+0] ; fs.c:4076      LDXI16 RP2,[RP0+0]
.org 0x3FE7
    LDXI16 RP3,[RP1+0] ; fs.c:4077      LDXI16 RP3,[RP1+0]
.org 0x3FEA
    ADD16 RP2,RP3 ; fs.c:4078      ADD16 RP2,RP3
.org 0x3FEC
    STXI16 [RP0+0],RP2 ; fs.c:4079      STXI16 [RP0+0],RP2
.org 0x3FEF
    LDXI16 RP2,[RP0+2] ; fs.c:4080      LDXI16 RP2,[RP0+2]
.org 0x3FF2
    LDXI16 RP3,[RP1+2] ; fs.c:4081      LDXI16 RP3,[RP1+2]
.org 0x3FF5
    ADC16 RP2,RP3 ; fs.c:4082      ADC16 RP2,RP3
.org 0x3FF7
    STXI16 [RP0+2],RP2 ; fs.c:4083      STXI16 [RP0+2],RP2
.org 0x3FFA
    POP16 RP3 ; fs.c:4084      POP16 RP3
.org 0x3FFC
    LDXI16 RP1,[RP0+0] ; fs.c:4085      LDXI16 RP1,[RP0+0]
.org 0x3FFF
    PUSH16 RP1 ; fs.c:4086      PUSH16 RP1
.org 0x4001
    LDXI16 RP1,[RP0+2] ; fs.c:4087      LDXI16 RP1,[RP0+2]
.org 0x4004
    PUSH16 RP1 ; fs.c:4088      PUSH16 RP1
.org 0x4006
    LDI16 RP0,0x8631 ; fs.c:4089      LDI16 RP0,g_fat_b_1569
.org 0x400A
    PUSH16 RP0 ; fs.c:4090      PUSH16 RP0
.org 0x400C
    CALL 0x2C40 ; fs.c:4091      CALL c_726561645F736563746F72
.org 0x400F
    ADJSP +6 ; fs.c:4092      ADJSP +6
.org 0x4011
    STXI16 [RP3+20],RP0 ; fs.c:4093      STXI16 [RP3+20],RP0
.org 0x4014
    LDXI16 RP0,[RP3+20] ; fs.c:4094      LDXI16 RP0,[RP3+20]
.org 0x4017
    OR R0,R1 ; fs.c:4095      OR R0,R1
.org 0x4019
    BEQ +6 ; fs.c:4096      BEQ L_392
.org 0x401B
    LDXI16 RP0,[RP3+20] ; fs.c:4098      LDXI16 RP0,[RP3+20]
.org 0x401E
    JMP 0x4134 ; fs.c:4099      JMP L_369
.org 0x4021
    LDI16 RP0,0x0006 ; fs.c:4102      LDI16 RP0,6
.org 0x4025
    ADD16 RP0,RP3 ; fs.c:4103      ADD16 RP0,RP3
.org 0x4027
    LDI16 RP1,0x001E ; fs.c:4104      LDI16 RP1,30
.org 0x402B
    ADD16 RP1,RP3 ; fs.c:4105      ADD16 RP1,RP3
.org 0x402D
    CALL 0x438E ; fs.c:4106      CALL __os_copy4
.org 0x4030
    MOV16 RP0,RP1 ; fs.c:4107      MOV16 RP0,RP1
.org 0x4032
    LDI16 RP1,0x842D ; fs.c:4108      LDI16 RP1,g_cache_at_1053+0
.org 0x4036
    CALL 0x438E ; fs.c:4109      CALL __os_copy4
.org 0x4039
    LDI16 RP0,0x0001 ; fs.c:4110      LDI16 RP0,0x0001
.org 0x403D
    LDI R1,0x00 ; fs.c:4111      LDI R1,0
.org 0x4040
    ST [0x8831],R0 ; fs.c:4112      ST [g_cache_valid_2081+0],R0
.org 0x4044
    LDI16 RP0,0x0016 ; fs.c:4116      LDI16 RP0,22
.org 0x4048
    ADD16 RP0,RP3 ; fs.c:4117      ADD16 RP0,RP3
.org 0x404A
    PUSH16 RP0 ; fs.c:4118      PUSH16 RP0
.org 0x404C
    LDI16 RP0,0x8431 ; fs.c:4119      LDI16 RP0,g_fat_a_1057
.org 0x4050
    LDXI16 RP1,[RP3+18] ; fs.c:4120      LDXI16 RP1,[RP3+18]
.org 0x4053
    ADD16 RP0,RP1 ; fs.c:4121      ADD16 RP0,RP1
.org 0x4055
    PUSH16 RP0 ; fs.c:4122      PUSH16 RP0
.org 0x4057
    CALL 0x273A ; fs.c:4123      CALL c_6765743332
.org 0x405A
    ADJSP +4 ; fs.c:4124      ADJSP +4
.org 0x405C
    LDI16 RP0,0x0016 ; fs.c:4125      LDI16 RP0,22
.org 0x4060
    ADD16 RP0,RP3 ; fs.c:4126      ADD16 RP0,RP3
.org 0x4062
    LDXI R4,[RP0+3] ; fs.c:4127      LDXI R4,[RP0+3]
.org 0x4065
    ANDI R4,0x0F ; fs.c:4128      ANDI R4,15
.org 0x4068
    STXI [RP0+3],R4 ; fs.c:4129      STXI [RP0+3],R4
.org 0x406B
    LDI16 RP1,0x000A ; fs.c:4130      LDI16 RP1,10
.org 0x406F
    ADD16 RP1,RP3 ; fs.c:4131      ADD16 RP1,RP3
.org 0x4071
    CALL 0x438E ; fs.c:4132      CALL __os_copy4
.org 0x4074
    LDI16 RP0,0x0016 ; fs.c:4133      LDI16 RP0,22
.org 0x4078
    ADD16 RP0,RP3 ; fs.c:4134      ADD16 RP0,RP3
.org 0x407A
    PUSH16 RP0 ; fs.c:4135      PUSH16 RP0
.org 0x407C
    LDI16 RP0,0x8631 ; fs.c:4136      LDI16 RP0,g_fat_b_1569
.org 0x4080
    LDXI16 RP1,[RP3+18] ; fs.c:4137      LDXI16 RP1,[RP3+18]
.org 0x4083
    ADD16 RP0,RP1 ; fs.c:4138      ADD16 RP0,RP1
.org 0x4085
    PUSH16 RP0 ; fs.c:4139      PUSH16 RP0
.org 0x4087
    CALL 0x273A ; fs.c:4140      CALL c_6765743332
.org 0x408A
    ADJSP +4 ; fs.c:4141      ADJSP +4
.org 0x408C
    LDI16 RP0,0x0016 ; fs.c:4142      LDI16 RP0,22
.org 0x4090
    ADD16 RP0,RP3 ; fs.c:4143      ADD16 RP0,RP3
.org 0x4092
    LDXI R4,[RP0+3] ; fs.c:4144      LDXI R4,[RP0+3]
.org 0x4095
    ANDI R4,0x0F ; fs.c:4145      ANDI R4,15
.org 0x4098
    STXI [RP0+3],R4 ; fs.c:4146      STXI [RP0+3],R4
.org 0x409B
    LDI16 RP1,0x000E ; fs.c:4147      LDI16 RP1,14
.org 0x409F
    ADD16 RP1,RP3 ; fs.c:4148      ADD16 RP1,RP3
.org 0x40A1
    CALL 0x438E ; fs.c:4149      CALL __os_copy4
.org 0x40A4
    LDI16 RP0,0x000A ; fs.c:4151      LDI16 RP0,10
.org 0x40A8
    ADD16 RP0,RP3 ; fs.c:4152      ADD16 RP0,RP3
.org 0x40AA
    LDI16 RP1,0x0016 ; fs.c:4153      LDI16 RP1,22
.org 0x40AE
    ADD16 RP1,RP3 ; fs.c:4154      ADD16 RP1,RP3
.org 0x40B0
    CALL 0x438E ; fs.c:4155      CALL __os_copy4
.org 0x40B3
    MOV16 RP0,RP1 ; fs.c:4156      MOV16 RP0,RP1
.org 0x40B5
    PUSH16 RP0 ; fs.c:4157      PUSH16 RP0
.org 0x40B7
    LDI16 RP0,0x000E ; fs.c:4158      LDI16 RP0,14
.org 0x40BB
    ADD16 RP0,RP3 ; fs.c:4159      ADD16 RP0,RP3
.org 0x40BD
    LDI16 RP1,0x001A ; fs.c:4160      LDI16 RP1,26
.org 0x40C1
    ADD16 RP1,RP3 ; fs.c:4161      ADD16 RP1,RP3
.org 0x40C3
    CALL 0x438E ; fs.c:4162      CALL __os_copy4
.org 0x40C6
    MOV16 RP0,RP1 ; fs.c:4163      MOV16 RP0,RP1
.org 0x40C8
    MOV16 RP1,RP0 ; fs.c:4164      MOV16 RP1,RP0
.org 0x40CA
    POP16 RP0 ; fs.c:4165      POP16 RP0
.org 0x40CC
    PUSH16 RP3 ; fs.c:4166      PUSH16 RP3
.org 0x40CE
    LDXI16 RP2,[RP0+2] ; fs.c:4167      LDXI16 RP2,[RP0+2]
.org 0x40D1
    LDXI16 RP3,[RP1+2] ; fs.c:4168      LDXI16 RP3,[RP1+2]
.org 0x40D4
    CMP16 RP2,RP3 ; fs.c:4169      CMP16 RP2,RP3
.org 0x40D6
    BLO +16 ; fs.c:4170      BLO L_396
.org 0x40D8
    BNE +20 ; fs.c:4171      BNE L_397
.org 0x40DA
    LDXI16 RP2,[RP0+0] ; fs.c:4172      LDXI16 RP2,[RP0+0]
.org 0x40DD
    LDXI16 RP3,[RP1+0] ; fs.c:4173      LDXI16 RP3,[RP1+0]
.org 0x40E0
    CMP16 RP2,RP3 ; fs.c:4174      CMP16 RP2,RP3
.org 0x40E2
    BLO +4 ; fs.c:4175      BLO L_396
.org 0x40E4
    BNE +8 ; fs.c:4176      BNE L_397
.org 0x40E6
    JR +12 ; fs.c:4177      JR L_398
.org 0x40E8
    LDI16 RP0,0x0001 ; fs.c:4179      LDI16 RP0,1
.org 0x40EC
    JR +10 ; fs.c:4180      JR L_399
.org 0x40EE
    LDI16 RP0,0x0001 ; fs.c:4182      LDI16 RP0,1
.org 0x40F2
    JR +4 ; fs.c:4183      JR L_399
.org 0x40F4
    LDI16 RP0,0x0000 ; fs.c:4185      LDI16 RP0,0
.org 0x40F8
    POP16 RP3 ; fs.c:4187      POP16 RP3
.org 0x40FA
    OR R0,R1 ; fs.c:4188      OR R0,R1
.org 0x40FC
    BEQ +17 ; fs.c:4189      BEQ L_394
.org 0x40FE
    LDI16 RP0,0x0001 ; fs.c:4191      LDI16 RP0,0x0001
.org 0x4102
    LDI R1,0x00 ; fs.c:4192      LDI R1,0
.org 0x4105
    ST [0x8410],R0 ; fs.c:4193      ST [c_77726974655F6C6F636B6564+0],R0
.org 0x4109
    LDI16 RP0,0x7202 ; fs.c:4194      LDI16 RP0,0x7202
.org 0x410D
    JR +37 ; fs.c:4195      JR L_369
.org 0x410F
    LDXI16 RP0,[RP3+4] ; fs.c:4199      LDXI16 RP0,[RP3+4]
.org 0x4112
    PUSH16 RP0 ; fs.c:4200      PUSH16 RP0
.org 0x4114
    LDI16 RP0,0x000A ; fs.c:4201      LDI16 RP0,10
.org 0x4118
    ADD16 RP0,RP3 ; fs.c:4202      ADD16 RP0,RP3
.org 0x411A
    LDI16 RP1,0x0016 ; fs.c:4203      LDI16 RP1,22
.org 0x411E
    ADD16 RP1,RP3 ; fs.c:4204      ADD16 RP1,RP3
.org 0x4120
    CALL 0x438E ; fs.c:4205      CALL __os_copy4
.org 0x4123
    MOV16 RP0,RP1 ; fs.c:4206      MOV16 RP0,RP1
.org 0x4125
    POP16 RP1 ; fs.c:4207      POP16 RP1
.org 0x4127
    CALL 0x438E ; fs.c:4208      CALL __os_copy4
.org 0x412A
    LDI16 RP0,0x0000 ; fs.c:4209      LDI16 RP0,0x0000
.org 0x412E
    JR +4 ; fs.c:4210      JR L_369
.org 0x4130
    LDI16 RP0,0x0000 ; fs.c:4212      LDI16 RP0,0
.org 0x4134
    LDI16 RP1,0x0026 ; fs.c:4214      LDI16 RP1,38
.org 0x4138
    ADD16 RP3,RP1 ; fs.c:4215      ADD16 RP3,RP1
.org 0x413A
    RET ; fs.c:4216      RET
.org 0x413B
    LDI16 RP1,0x0020 ; fs.c:4220      LDI16 RP1,32
.org 0x413F
    SUB16 RP3,RP1 ; fs.c:4221      SUB16 RP3,RP1
.org 0x4141
    LDI16 RP1,0xA000 ; fs.c:4222      LDI16 RP1,0xA000
.org 0x4145
    CMP16 RP3,RP1 ; fs.c:4223      CMP16 RP3,RP1
.org 0x4147
    BHS +3 ; fs.c:4224      BHS +3
.org 0x4149
    JMP 0x438B ; fs.c:4225      JMP __frame_fault
.org 0x414C
    LDS16 RP0,[SP+6] ; fs.c:4226      LDS16 RP0,[SP+6]
.org 0x414F
    STXI16 [RP3+0],RP0 ; fs.c:4227      STXI16 [RP3+0],RP0
.org 0x4152
    LDS16 RP0,[SP+4] ; fs.c:4228      LDS16 RP0,[SP+4]
.org 0x4155
    STXI16 [RP3+2],RP0 ; fs.c:4229      STXI16 [RP3+2],RP0
.org 0x4158
    LDS16 RP0,[SP+2] ; fs.c:4230      LDS16 RP0,[SP+2]
.org 0x415B
    STXI [RP3+4],R0 ; fs.c:4231      STXI [RP3+4],R0
.org 0x415E
    MOV16 RP0,RP3 ; fs.c:4235      MOV16 RP0,RP3
.org 0x4160
    LDI16 RP1,0x0008 ; fs.c:4236      LDI16 RP1,8
.org 0x4164
    ADD16 RP1,RP3 ; fs.c:4237      ADD16 RP1,RP3
.org 0x4166
    CALL 0x438E ; fs.c:4238      CALL __os_copy4
.org 0x4169
    MOV16 RP0,RP1 ; fs.c:4239      MOV16 RP0,RP1
.org 0x416B
    LDXI16 RP1,[RP0+0] ; fs.c:4240      LDXI16 RP1,[RP0+0]
.org 0x416E
    PUSH16 RP1 ; fs.c:4241      PUSH16 RP1
.org 0x4170
    LDXI16 RP1,[RP0+2] ; fs.c:4242      LDXI16 RP1,[RP0+2]
.org 0x4173
    PUSH16 RP1 ; fs.c:4243      PUSH16 RP1
.org 0x4175
    LDI16 RP0,0x8010 ; fs.c:4244      LDI16 RP0,c_736563746F72
.org 0x4179
    PUSH16 RP0 ; fs.c:4245      PUSH16 RP0
.org 0x417B
    CALL 0x2C40 ; fs.c:4246      CALL c_726561645F736563746F72
.org 0x417E
    ADJSP +6 ; fs.c:4247      ADJSP +6
.org 0x4180
    STXI16 [RP3+5],RP0 ; fs.c:4248      STXI16 [RP3+5],RP0
.org 0x4183
    LDXI16 RP0,[RP3+5] ; fs.c:4249      LDXI16 RP0,[RP3+5]
.org 0x4186
    OR R0,R1 ; fs.c:4250      OR R0,R1
.org 0x4188
    BEQ +6 ; fs.c:4251      BEQ L_405
.org 0x418A
    LDXI16 RP0,[RP3+5] ; fs.c:4253      LDXI16 RP0,[RP3+5]
.org 0x418D
    JMP 0x4384 ; fs.c:4254      JMP L_401
.org 0x4190
    LDI16 RP0,0x0008 ; fs.c:4257      LDI16 RP0,8
.org 0x4194
    ADD16 RP0,RP3 ; fs.c:4258      ADD16 RP0,RP3
.org 0x4196
    PUSH16 RP0 ; fs.c:4259      PUSH16 RP0
.org 0x4198
    LDI16 RP0,0x8010 ; fs.c:4260      LDI16 RP0,c_736563746F72
.org 0x419C
    PUSH16 RP0 ; fs.c:4261      PUSH16 RP0
.org 0x419E
    CALL 0x273A ; fs.c:4262      CALL c_6765743332
.org 0x41A1
    ADJSP +4 ; fs.c:4263      ADJSP +4
.org 0x41A3
    LDI16 RP0,0x0008 ; fs.c:4264      LDI16 RP0,8
.org 0x41A7
    ADD16 RP0,RP3 ; fs.c:4265      ADD16 RP0,RP3
.org 0x41A9
    PUSH16 RP0 ; fs.c:4266      PUSH16 RP0
.org 0x41AB
    LDI16 RP0,0x000C ; fs.c:4267      LDI16 RP0,12
.org 0x41AF
    ADD16 RP0,RP3 ; fs.c:4268      ADD16 RP0,RP3
.org 0x41B1
    LDI16 RP1,0x5252 ; fs.c:4269      LDI16 RP1,0x5252
.org 0x41B5
    STXI16 [RP0+0],RP1 ; fs.c:4270      STXI16 [RP0+0],RP1
.org 0x41B8
    LDI16 RP1,0x4161 ; fs.c:4271      LDI16 RP1,0x4161
.org 0x41BC
    STXI16 [RP0+2],RP1 ; fs.c:4272      STXI16 [RP0+2],RP1
.org 0x41BF
    MOV16 RP1,RP0 ; fs.c:4273      MOV16 RP1,RP0
.org 0x41C1
    POP16 RP0 ; fs.c:4274      POP16 RP0
.org 0x41C3
    PUSH16 RP3 ; fs.c:4275      PUSH16 RP3
.org 0x41C5
    LDXI16 RP2,[RP0+2] ; fs.c:4276      LDXI16 RP2,[RP0+2]
.org 0x41C8
    LDXI16 RP3,[RP1+2] ; fs.c:4277      LDXI16 RP3,[RP1+2]
.org 0x41CB
    CMP16 RP2,RP3 ; fs.c:4278      CMP16 RP2,RP3
.org 0x41CD
    BLO +16 ; fs.c:4279      BLO L_413
.org 0x41CF
    BNE +20 ; fs.c:4280      BNE L_414
.org 0x41D1
    LDXI16 RP2,[RP0+0] ; fs.c:4281      LDXI16 RP2,[RP0+0]
.org 0x41D4
    LDXI16 RP3,[RP1+0] ; fs.c:4282      LDXI16 RP3,[RP1+0]
.org 0x41D7
    CMP16 RP2,RP3 ; fs.c:4283      CMP16 RP2,RP3
.org 0x41D9
    BLO +4 ; fs.c:4284      BLO L_413
.org 0x41DB
    BNE +8 ; fs.c:4285      BNE L_414
.org 0x41DD
    JR +12 ; fs.c:4286      JR L_415
.org 0x41DF
    LDI16 RP0,0x0001 ; fs.c:4288      LDI16 RP0,1
.org 0x41E3
    JR +10 ; fs.c:4289      JR L_416
.org 0x41E5
    LDI16 RP0,0x0001 ; fs.c:4291      LDI16 RP0,1
.org 0x41E9
    JR +4 ; fs.c:4292      JR L_416
.org 0x41EB
    LDI16 RP0,0x0000 ; fs.c:4294      LDI16 RP0,0
.org 0x41EF
    POP16 RP3 ; fs.c:4296      POP16 RP3
.org 0x41F1
    OR R0,R1 ; fs.c:4297      OR R0,R1
.org 0x41F3
    BNE +115 ; fs.c:4298      BNE L_411
.org 0x41F5
    LDI16 RP0,0x0010 ; fs.c:4300      LDI16 RP0,16
.org 0x41F9
    ADD16 RP0,RP3 ; fs.c:4301      ADD16 RP0,RP3
.org 0x41FB
    PUSH16 RP0 ; fs.c:4302      PUSH16 RP0
.org 0x41FD
    LDI16 RP0,0x8010 ; fs.c:4303      LDI16 RP0,c_736563746F72
.org 0x4201
    LDI16 RP1,0x01E4 ; fs.c:4304      LDI16 RP1,0x01E4
.org 0x4205
    ADD16 RP0,RP1 ; fs.c:4305      ADD16 RP0,RP1
.org 0x4207
    PUSH16 RP0 ; fs.c:4306      PUSH16 RP0
.org 0x4209
    CALL 0x273A ; fs.c:4307      CALL c_6765743332
.org 0x420C
    ADJSP +4 ; fs.c:4308      ADJSP +4
.org 0x420E
    LDI16 RP0,0x0010 ; fs.c:4309      LDI16 RP0,16
.org 0x4212
    ADD16 RP0,RP3 ; fs.c:4310      ADD16 RP0,RP3
.org 0x4214
    PUSH16 RP0 ; fs.c:4311      PUSH16 RP0
.org 0x4216
    LDI16 RP0,0x0014 ; fs.c:4312      LDI16 RP0,20
.org 0x421A
    ADD16 RP0,RP3 ; fs.c:4313      ADD16 RP0,RP3
.org 0x421C
    LDI16 RP1,0x7272 ; fs.c:4314      LDI16 RP1,0x7272
.org 0x4220
    STXI16 [RP0+0],RP1 ; fs.c:4315      STXI16 [RP0+0],RP1
.org 0x4223
    LDI16 RP1,0x6141 ; fs.c:4316      LDI16 RP1,0x6141
.org 0x4227
    STXI16 [RP0+2],RP1 ; fs.c:4317      STXI16 [RP0+2],RP1
.org 0x422A
    MOV16 RP1,RP0 ; fs.c:4318      MOV16 RP1,RP0
.org 0x422C
    POP16 RP0 ; fs.c:4319      POP16 RP0
.org 0x422E
    PUSH16 RP3 ; fs.c:4320      PUSH16 RP3
.org 0x4230
    LDXI16 RP2,[RP0+2] ; fs.c:4321      LDXI16 RP2,[RP0+2]
.org 0x4233
    LDXI16 RP3,[RP1+2] ; fs.c:4322      LDXI16 RP3,[RP1+2]
.org 0x4236
    CMP16 RP2,RP3 ; fs.c:4323      CMP16 RP2,RP3
.org 0x4238
    BLO +16 ; fs.c:4324      BLO L_417
.org 0x423A
    BNE +20 ; fs.c:4325      BNE L_418
.org 0x423C
    LDXI16 RP2,[RP0+0] ; fs.c:4326      LDXI16 RP2,[RP0+0]
.org 0x423F
    LDXI16 RP3,[RP1+0] ; fs.c:4327      LDXI16 RP3,[RP1+0]
.org 0x4242
    CMP16 RP2,RP3 ; fs.c:4328      CMP16 RP2,RP3
.org 0x4244
    BLO +4 ; fs.c:4329      BLO L_417
.org 0x4246
    BNE +8 ; fs.c:4330      BNE L_418
.org 0x4248
    JR +12 ; fs.c:4331      JR L_419
.org 0x424A
    LDI16 RP0,0x0001 ; fs.c:4333      LDI16 RP0,1
.org 0x424E
    JR +10 ; fs.c:4334      JR L_420
.org 0x4250
    LDI16 RP0,0x0001 ; fs.c:4336      LDI16 RP0,1
.org 0x4254
    JR +4 ; fs.c:4337      JR L_420
.org 0x4256
    LDI16 RP0,0x0000 ; fs.c:4339      LDI16 RP0,0
.org 0x425A
    POP16 RP3 ; fs.c:4341      POP16 RP3
.org 0x425C
    OR R0,R1 ; fs.c:4342      OR R0,R1
.org 0x425E
    LDI16 RP0,0x0000 ; fs.c:4343      LDI16 RP0,0
.org 0x4262
    BEQ +2 ; fs.c:4344      BEQ +2
.org 0x4264
    INC16 RP0 ; fs.c:4345      INC16 RP0
.org 0x4266
    JR +4 ; fs.c:4346      JR L_412
.org 0x4268
    LDI16 RP0,0x0001 ; fs.c:4348      LDI16 RP0,1
.org 0x426C
    OR R0,R1 ; fs.c:4350      OR R0,R1
.org 0x426E
    BNE +115 ; fs.c:4351      BNE L_409
.org 0x4270
    LDI16 RP0,0x0018 ; fs.c:4353      LDI16 RP0,24
.org 0x4274
    ADD16 RP0,RP3 ; fs.c:4354      ADD16 RP0,RP3
.org 0x4276
    PUSH16 RP0 ; fs.c:4355      PUSH16 RP0
.org 0x4278
    LDI16 RP0,0x8010 ; fs.c:4356      LDI16 RP0,c_736563746F72
.org 0x427C
    LDI16 RP1,0x01FC ; fs.c:4357      LDI16 RP1,0x01FC
.org 0x4280
    ADD16 RP0,RP1 ; fs.c:4358      ADD16 RP0,RP1
.org 0x4282
    PUSH16 RP0 ; fs.c:4359      PUSH16 RP0
.org 0x4284
    CALL 0x273A ; fs.c:4360      CALL c_6765743332
.org 0x4287
    ADJSP +4 ; fs.c:4361      ADJSP +4
.org 0x4289
    LDI16 RP0,0x0018 ; fs.c:4362      LDI16 RP0,24
.org 0x428D
    ADD16 RP0,RP3 ; fs.c:4363      ADD16 RP0,RP3
.org 0x428F
    PUSH16 RP0 ; fs.c:4364      PUSH16 RP0
.org 0x4291
    LDI16 RP0,0x001C ; fs.c:4365      LDI16 RP0,28
.org 0x4295
    ADD16 RP0,RP3 ; fs.c:4366      ADD16 RP0,RP3
.org 0x4297
    LDI16 RP1,0x0000 ; fs.c:4367      LDI16 RP1,0x0000
.org 0x429B
    STXI16 [RP0+0],RP1 ; fs.c:4368      STXI16 [RP0+0],RP1
.org 0x429E
    LDI16 RP1,0xAA55 ; fs.c:4369      LDI16 RP1,0xAA55
.org 0x42A2
    STXI16 [RP0+2],RP1 ; fs.c:4370      STXI16 [RP0+2],RP1
.org 0x42A5
    MOV16 RP1,RP0 ; fs.c:4371      MOV16 RP1,RP0
.org 0x42A7
    POP16 RP0 ; fs.c:4372      POP16 RP0
.org 0x42A9
    PUSH16 RP3 ; fs.c:4373      PUSH16 RP3
.org 0x42AB
    LDXI16 RP2,[RP0+2] ; fs.c:4374      LDXI16 RP2,[RP0+2]
.org 0x42AE
    LDXI16 RP3,[RP1+2] ; fs.c:4375      LDXI16 RP3,[RP1+2]
.org 0x42B1
    CMP16 RP2,RP3 ; fs.c:4376      CMP16 RP2,RP3
.org 0x42B3
    BLO +16 ; fs.c:4377      BLO L_421
.org 0x42B5
    BNE +20 ; fs.c:4378      BNE L_422
.org 0x42B7
    LDXI16 RP2,[RP0+0] ; fs.c:4379      LDXI16 RP2,[RP0+0]
.org 0x42BA
    LDXI16 RP3,[RP1+0] ; fs.c:4380      LDXI16 RP3,[RP1+0]
.org 0x42BD
    CMP16 RP2,RP3 ; fs.c:4381      CMP16 RP2,RP3
.org 0x42BF
    BLO +4 ; fs.c:4382      BLO L_421
.org 0x42C1
    BNE +8 ; fs.c:4383      BNE L_422
.org 0x42C3
    JR +12 ; fs.c:4384      JR L_423
.org 0x42C5
    LDI16 RP0,0x0001 ; fs.c:4386      LDI16 RP0,1
.org 0x42C9
    JR +10 ; fs.c:4387      JR L_424
.org 0x42CB
    LDI16 RP0,0x0001 ; fs.c:4389      LDI16 RP0,1
.org 0x42CF
    JR +4 ; fs.c:4390      JR L_424
.org 0x42D1
    LDI16 RP0,0x0000 ; fs.c:4392      LDI16 RP0,0
.org 0x42D5
    POP16 RP3 ; fs.c:4394      POP16 RP3
.org 0x42D7
    OR R0,R1 ; fs.c:4395      OR R0,R1
.org 0x42D9
    LDI16 RP0,0x0000 ; fs.c:4396      LDI16 RP0,0
.org 0x42DD
    BEQ +2 ; fs.c:4397      BEQ +2
.org 0x42DF
    INC16 RP0 ; fs.c:4398      INC16 RP0
.org 0x42E1
    JR +4 ; fs.c:4399      JR L_410
.org 0x42E3
    LDI16 RP0,0x0001 ; fs.c:4401      LDI16 RP0,1
.org 0x42E7
    OR R0,R1 ; fs.c:4403      OR R0,R1
.org 0x42E9
    BEQ +7 ; fs.c:4404      BEQ L_407
.org 0x42EB
    LDI16 RP0,0x7201 ; fs.c:4406      LDI16 RP0,0x7201
.org 0x42EF
    JMP 0x4384 ; fs.c:4407      JMP L_401
.org 0x42F2
    LDXI R0,[RP3+4] ; fs.c:4410      LDXI R0,[RP3+4]
.org 0x42F5
    LDI R1,0x00 ; fs.c:4411      LDI R1,0
.org 0x42F8
    OR R0,R1 ; fs.c:4412      OR R0,R1
.org 0x42FA
    LDI16 RP0,0x0000 ; fs.c:4413      LDI16 RP0,0
.org 0x42FE
    BNE +2 ; fs.c:4414      BNE +2
.org 0x4300
    INC16 RP0 ; fs.c:4415      INC16 RP0
.org 0x4302
    OR R0,R1 ; fs.c:4416      OR R0,R1
.org 0x4304
    BEQ +6 ; fs.c:4417      BEQ L_425
.org 0x4306
    LDI16 RP0,0x0000 ; fs.c:4419      LDI16 RP0,0x0000
.org 0x430A
    JR +120 ; fs.c:4420      JR L_401
.org 0x430C
    LDI16 RP0,0x8010 ; fs.c:4423      LDI16 RP0,c_736563746F72
.org 0x4310
    LDI16 RP1,0x01E8 ; fs.c:4424      LDI16 RP1,0x01E8
.org 0x4314
    ADD16 RP0,RP1 ; fs.c:4425      ADD16 RP0,RP1
.org 0x4316
    PUSH16 RP0 ; fs.c:4426      PUSH16 RP0
.org 0x4318
    LDI16 RP0,0x0008 ; fs.c:4427      LDI16 RP0,8
.org 0x431C
    ADD16 RP0,RP3 ; fs.c:4428      ADD16 RP0,RP3
.org 0x431E
    LDI16 RP1,0xFFFF ; fs.c:4429      LDI16 RP1,0xFFFF
.org 0x4322
    STXI16 [RP0+0],RP1 ; fs.c:4430      STXI16 [RP0+0],RP1
.org 0x4325
    STXI16 [RP0+2],RP1 ; fs.c:4431      STXI16 [RP0+2],RP1
.org 0x4328
    LDXI16 RP1,[RP0+0] ; fs.c:4432      LDXI16 RP1,[RP0+0]
.org 0x432B
    PUSH16 RP1 ; fs.c:4433      PUSH16 RP1
.org 0x432D
    LDXI16 RP1,[RP0+2] ; fs.c:4434      LDXI16 RP1,[RP0+2]
.org 0x4330
    PUSH16 RP1 ; fs.c:4435      PUSH16 RP1
.org 0x4332
    CALL 0x2960 ; fs.c:4436      CALL c_7075743332
.org 0x4335
    ADJSP +6 ; fs.c:4437      ADJSP +6
.org 0x4337
    LDI16 RP0,0x8010 ; fs.c:4438      LDI16 RP0,c_736563746F72
.org 0x433B
    LDI16 RP1,0x01EC ; fs.c:4439      LDI16 RP1,0x01EC
.org 0x433F
    ADD16 RP0,RP1 ; fs.c:4440      ADD16 RP0,RP1
.org 0x4341
    PUSH16 RP0 ; fs.c:4441      PUSH16 RP0
.org 0x4343
    LDI16 RP0,0x0008 ; fs.c:4442      LDI16 RP0,8
.org 0x4347
    ADD16 RP0,RP3 ; fs.c:4443      ADD16 RP0,RP3
.org 0x4349
    LDI16 RP1,0xFFFF ; fs.c:4444      LDI16 RP1,0xFFFF
.org 0x434D
    STXI16 [RP0+0],RP1 ; fs.c:4445      STXI16 [RP0+0],RP1
.org 0x4350
    STXI16 [RP0+2],RP1 ; fs.c:4446      STXI16 [RP0+2],RP1
.org 0x4353
    LDXI16 RP1,[RP0+0] ; fs.c:4447      LDXI16 RP1,[RP0+0]
.org 0x4356
    PUSH16 RP1 ; fs.c:4448      PUSH16 RP1
.org 0x4358
    LDXI16 RP1,[RP0+2] ; fs.c:4449      LDXI16 RP1,[RP0+2]
.org 0x435B
    PUSH16 RP1 ; fs.c:4450      PUSH16 RP1
.org 0x435D
    CALL 0x2960 ; fs.c:4451      CALL c_7075743332
.org 0x4360
    ADJSP +6 ; fs.c:4452      ADJSP +6
.org 0x4362
    MOV16 RP0,RP3 ; fs.c:4454      MOV16 RP0,RP3
.org 0x4364
    LDI16 RP1,0x0008 ; fs.c:4455      LDI16 RP1,8
.org 0x4368
    ADD16 RP1,RP3 ; fs.c:4456      ADD16 RP1,RP3
.org 0x436A
    CALL 0x438E ; fs.c:4457      CALL __os_copy4
.org 0x436D
    MOV16 RP0,RP1 ; fs.c:4458      MOV16 RP0,RP1
.org 0x436F
    LDXI16 RP1,[RP0+0] ; fs.c:4459      LDXI16 RP1,[RP0+0]
.org 0x4372
    PUSH16 RP1 ; fs.c:4460      PUSH16 RP1
.org 0x4374
    LDXI16 RP1,[RP0+2] ; fs.c:4461      LDXI16 RP1,[RP0+2]
.org 0x4377
    PUSH16 RP1 ; fs.c:4462      PUSH16 RP1
.org 0x4379
    CALL 0x2CB1 ; fs.c:4463      CALL c_77726974655F736563746F72
.org 0x437C
    ADJSP +4 ; fs.c:4464      ADJSP +4
.org 0x437E
    JR +4 ; fs.c:4465      JR L_401
.org 0x4380
    LDI16 RP0,0x0000 ; fs.c:4467      LDI16 RP0,0
.org 0x4384
    LDI16 RP1,0x0020 ; fs.c:4469      LDI16 RP1,32
.org 0x4388
    ADD16 RP3,RP1 ; fs.c:4470      ADD16 RP3,RP1
.org 0x438A
    RET ; fs.c:4471      RET
.org 0x438B
    HALT ; fs.c:4473      HALT
.org 0x438C
    JR -3 ; fs.c:4474      JR __frame_fault
.org 0x438E
    LDXI16 RP2,[RP0+0] ; fs.c:4476      LDXI16 RP2,[RP0+0]
.org 0x4391
    STXI16 [RP1+0],RP2 ; fs.c:4477      STXI16 [RP1+0],RP2
.org 0x4394
    LDXI16 RP2,[RP0+2] ; fs.c:4478      LDXI16 RP2,[RP0+2]
.org 0x4397
    STXI16 [RP1+2],RP2 ; fs.c:4479      STXI16 [RP1+2],RP2
.org 0x439A
    RET ; fs.c:4480      RET
.org 0x439B
    LDI16 RP1,0x0006 ; main.c:91      LDI16 RP1,6
.org 0x439F
    SUB16 RP3,RP1 ; main.c:92      SUB16 RP3,RP1
.org 0x43A1
    LDI16 RP1,0xA000 ; main.c:93      LDI16 RP1,0xA000
.org 0x43A5
    CMP16 RP3,RP1 ; main.c:94      CMP16 RP3,RP1
.org 0x43A7
    BHS +3 ; main.c:95      BHS +3
.org 0x43A9
    JMP 0x62A5 ; main.c:96      JMP __frame_fault
.org 0x43AC
    LDI16 RP1,0x0006 ; main.c:97      LDI16 RP1,6
.org 0x43B0
    ADD16 RP3,RP1 ; main.c:98      ADD16 RP3,RP1
.org 0x43B2
    RET ; main.c:99      RET
.org 0x43B3
    LDI16 RP1,0x000C ; main.c:103      LDI16 RP1,12
.org 0x43B7
    SUB16 RP3,RP1 ; main.c:104      SUB16 RP3,RP1
.org 0x43B9
    LDI16 RP1,0xA000 ; main.c:105      LDI16 RP1,0xA000
.org 0x43BD
    CMP16 RP3,RP1 ; main.c:106      CMP16 RP3,RP1
.org 0x43BF
    BHS +3 ; main.c:107      BHS +3
.org 0x43C1
    JMP 0x62A5 ; main.c:108      JMP __frame_fault
.org 0x43C4
    LDS16 RP0,[SP+2] ; main.c:109      LDS16 RP0,[SP+2]
.org 0x43C7
    STXI [RP3+0],R0 ; main.c:110      STXI [RP3+0],R0
.org 0x43CA
    LDI16 RP0,0x888D ; main.c:113      LDI16 RP0,c_7061746873
.org 0x43CE
    PUSH16 RP0 ; main.c:114      PUSH16 RP0
.org 0x43D0
    LDXI R0,[RP3+0] ; main.c:115      LDXI R0,[RP3+0]
.org 0x43D3
    LDI R1,0x00 ; main.c:116      LDI R1,0
.org 0x43D6
    LDI R2,0x04 ; main.c:117      LDI R2,4
.org 0x43D9
    SHL R0 ; main.c:119      SHL R0
.org 0x43DB
    RCL R1 ; main.c:120      RCL R1
.org 0x43DD
    DEC R2 ; main.c:121      DEC R2
.org 0x43DF
    BNE -8 ; main.c:122      BNE L_4
.org 0x43E1
    PUSH16 RP0 ; main.c:123      PUSH16 RP0
.org 0x43E3
    LDI16 RP0,0x8849 ; main.c:124      LDI16 RP0,c_6465707468
.org 0x43E7
    LDXI R2,[RP3+0] ; main.c:125      LDXI R2,[RP3+0]
.org 0x43EA
    LDI R3,0x00 ; main.c:126      LDI R3,0
.org 0x43ED
    ADD16 RP0,RP1 ; main.c:127      ADD16 RP0,RP1
.org 0x43EF
    LDX R0,[RP0] ; main.c:128      LDX R0,[RP0]
.org 0x43F1
    LDI R1,0x00 ; main.c:129      LDI R1,0
.org 0x43F4
    MOV16 RP1,RP0 ; main.c:130      MOV16 RP1,RP0
.org 0x43F6
    POP16 RP0 ; main.c:131      POP16 RP0
.org 0x43F8
    ADD16 RP0,RP1 ; main.c:132      ADD16 RP0,RP1
.org 0x43FA
    MOV16 RP1,RP0 ; main.c:133      MOV16 RP1,RP0
.org 0x43FC
    POP16 RP0 ; main.c:134      POP16 RP0
.org 0x43FE
    ADD16 RP1,RP1 ; main.c:135      ADD16 RP1,RP1
.org 0x4400
    ADD16 RP1,RP1 ; main.c:136      ADD16 RP1,RP1
.org 0x4402
    ADD16 RP0,RP1 ; main.c:137      ADD16 RP0,RP1
.org 0x4404
    LDI16 RP1,0x0008 ; main.c:138      LDI16 RP1,8
.org 0x4408
    ADD16 RP1,RP3 ; main.c:139      ADD16 RP1,RP3
.org 0x440A
    CALL 0x631E ; main.c:140      CALL __os_copy4
.org 0x440D
    MOV16 RP0,RP1 ; main.c:141      MOV16 RP0,RP1
.org 0x440F
    LDS16 RP1,[SP+4] ; main.c:142      LDS16 RP1,[SP+4]
.org 0x4412
    CALL 0x631E ; main.c:143      CALL __os_copy4
.org 0x4415
    JR +13 ; main.c:144      JR L_1
.org 0x4417
    LDS16 RP1,[SP+4] ; main.c:146      LDS16 RP1,[SP+4]
.org 0x441A
    LDI16 RP0,0x0000 ; main.c:147      LDI16 RP0,0
.org 0x441E
    STXI16 [RP1+0],RP0 ; main.c:148      STXI16 [RP1+0],RP0
.org 0x4421
    STXI16 [RP1+2],RP0 ; main.c:149      STXI16 [RP1+2],RP0
.org 0x4424
    LDI16 RP1,0x000C ; main.c:151      LDI16 RP1,12
.org 0x4428
    ADD16 RP3,RP1 ; main.c:152      ADD16 RP3,RP1
.org 0x442A
    RET ; main.c:153      RET
.org 0x442B
    LDI16 RP1,0x000E ; main.c:157      LDI16 RP1,14
.org 0x442F
    SUB16 RP3,RP1 ; main.c:158      SUB16 RP3,RP1
.org 0x4431
    LDI16 RP1,0xA000 ; main.c:159      LDI16 RP1,0xA000
.org 0x4435
    CMP16 RP3,RP1 ; main.c:160      CMP16 RP3,RP1
.org 0x4437
    BHS +3 ; main.c:161      BHS +3
.org 0x4439
    JMP 0x62A5 ; main.c:162      JMP __frame_fault
.org 0x443C
    LDS16 RP0,[SP+2] ; main.c:163      LDS16 RP0,[SP+2]
.org 0x443F
    STXI [RP3+0],R0 ; main.c:164      STXI [RP3+0],R0
.org 0x4442
    LDI16 RP0,0x8836 ; main.c:167      LDI16 RP0,c_637572736F72
.org 0x4446
    LDXI R2,[RP3+0] ; main.c:168      LDXI R2,[RP3+0]
.org 0x4449
    LDI R3,0x00 ; main.c:169      LDI R3,0
.org 0x444C
    ADD16 RP1,RP1 ; main.c:170      ADD16 RP1,RP1
.org 0x444E
    ADD16 RP0,RP1 ; main.c:171      ADD16 RP0,RP1
.org 0x4450
    PUSH16 RP0 ; main.c:172      PUSH16 RP0
.org 0x4452
    LDI16 RP0,0x0000 ; main.c:173      LDI16 RP0,0x0000
.org 0x4456
    POP16 RP1 ; main.c:174      POP16 RP1
.org 0x4458
    STX16 [RP1],RP0 ; main.c:175      STX16 [RP1],RP0
.org 0x445A
    LDI16 RP0,0x883A ; main.c:176      LDI16 RP0,c_746F70
.org 0x445E
    LDXI R2,[RP3+0] ; main.c:177      LDXI R2,[RP3+0]
.org 0x4461
    LDI R3,0x00 ; main.c:178      LDI R3,0
.org 0x4464
    ADD16 RP1,RP1 ; main.c:179      ADD16 RP1,RP1
.org 0x4466
    ADD16 RP0,RP1 ; main.c:180      ADD16 RP0,RP1
.org 0x4468
    PUSH16 RP0 ; main.c:181      PUSH16 RP0
.org 0x446A
    LDI16 RP0,0x0000 ; main.c:182      LDI16 RP0,0x0000
.org 0x446E
    POP16 RP1 ; main.c:183      POP16 RP1
.org 0x4470
    STX16 [RP1],RP0 ; main.c:184      STX16 [RP1],RP0
.org 0x4472
    LDI16 RP0,0x883E ; main.c:185      LDI16 RP0,c_6469725F726573756C74
.org 0x4476
    LDXI R2,[RP3+0] ; main.c:186      LDXI R2,[RP3+0]
.org 0x4479
    LDI R3,0x00 ; main.c:187      LDI R3,0
.org 0x447C
    ADD16 RP1,RP1 ; main.c:188      ADD16 RP1,RP1
.org 0x447E
    ADD16 RP0,RP1 ; main.c:189      ADD16 RP0,RP1
.org 0x4480
    PUSH16 RP0 ; main.c:190      PUSH16 RP0
.org 0x4482
    LDXI R0,[RP3+0] ; main.c:191      LDXI R0,[RP3+0]
.org 0x4485
    LDI R1,0x00 ; main.c:192      LDI R1,0
.org 0x4488
    LDI R1,0x00 ; main.c:193      LDI R1,0
.org 0x448B
    PUSH16 RP0 ; main.c:194      PUSH16 RP0
.org 0x448D
    LDI16 RP0,0x0008 ; main.c:195      LDI16 RP0,8
.org 0x4491
    ADD16 RP0,RP3 ; main.c:196      ADD16 RP0,RP3
.org 0x4493
    PUSH16 RP0 ; main.c:197      PUSH16 RP0
.org 0x4495
    LDXI R0,[RP3+0] ; main.c:198      LDXI R0,[RP3+0]
.org 0x4498
    LDI R1,0x00 ; main.c:199      LDI R1,0
.org 0x449B
    LDI R1,0x00 ; main.c:200      LDI R1,0
.org 0x449E
    PUSH16 RP0 ; main.c:201      PUSH16 RP0
.org 0x44A0
    CALL 0x43B3 ; main.c:202      CALL c_63757272656E74
.org 0x44A3
    ADJSP +4 ; main.c:203      ADJSP +4
.org 0x44A5
    LDI16 RP0,0x0008 ; main.c:204      LDI16 RP0,8
.org 0x44A9
    ADD16 RP0,RP3 ; main.c:205      ADD16 RP0,RP3
.org 0x44AB
    LDXI16 RP1,[RP0+0] ; main.c:206      LDXI16 RP1,[RP0+0]
.org 0x44AE
    PUSH16 RP1 ; main.c:207      PUSH16 RP1
.org 0x44B0
    LDXI16 RP1,[RP0+2] ; main.c:208      LDXI16 RP1,[RP0+2]
.org 0x44B3
    PUSH16 RP1 ; main.c:209      PUSH16 RP1
.org 0x44B5
    CALL 0x6478 ; main.c:210      CALL c_6469725F72656164
.org 0x44B8
    ADJSP +6 ; main.c:211      ADJSP +6
.org 0x44BA
    POP16 RP1 ; main.c:212      POP16 RP1
.org 0x44BC
    STX16 [RP1],RP0 ; main.c:213      STX16 [RP1],RP0
.org 0x44BE
    LDI16 RP0,0x0000 ; main.c:215      LDI16 RP0,0
.org 0x44C2
    LDI16 RP1,0x000E ; main.c:217      LDI16 RP1,14
.org 0x44C6
    ADD16 RP3,RP1 ; main.c:218      ADD16 RP3,RP1
.org 0x44C8
    RET ; main.c:219      RET
.org 0x44C9
    LDI16 RP1,0x0008 ; main.c:223      LDI16 RP1,8
.org 0x44CD
    SUB16 RP3,RP1 ; main.c:224      SUB16 RP3,RP1
.org 0x44CF
    LDI16 RP1,0xA000 ; main.c:225      LDI16 RP1,0xA000
.org 0x44D3
    CMP16 RP3,RP1 ; main.c:226      CMP16 RP3,RP1
.org 0x44D5
    BHS +3 ; main.c:227      BHS +3
.org 0x44D7
    JMP 0x62A5 ; main.c:228      JMP __frame_fault
.org 0x44DA
    LDS16 RP0,[SP+4] ; main.c:229      LDS16 RP0,[SP+4]
.org 0x44DD
    STXI16 [RP3+0],RP0 ; main.c:230      STXI16 [RP3+0],RP0
.org 0x44E0
    LDS16 RP0,[SP+2] ; main.c:231      LDS16 RP0,[SP+2]
.org 0x44E3
    STXI16 [RP3+2],RP0 ; main.c:232      STXI16 [RP3+2],RP0
.org 0x44E6
    LDI16 RP0,0x0000 ; main.c:236      LDI16 RP0,0x0000
.org 0x44EA
    LDI R1,0x00 ; main.c:237      LDI R1,0
.org 0x44ED
    STXI [RP3+5],R0 ; main.c:238      STXI [RP3+5],R0
.org 0x44F0
    LDI16 RP0,0x0000 ; main.c:241      LDI16 RP0,0x0000
.org 0x44F4
    LDI R1,0x00 ; main.c:242      LDI R1,0
.org 0x44F7
    STXI [RP3+4],R0 ; main.c:243      STXI [RP3+4],R0
.org 0x44FA
    LDXI R0,[RP3+4] ; main.c:245      LDXI R0,[RP3+4]
.org 0x44FD
    LDI R1,0x00 ; main.c:246      LDI R1,0
.org 0x4500
    LDI16 RP1,0x0008 ; main.c:247      LDI16 RP1,0x0008
.org 0x4504
    CMP16 RP0,RP1 ; main.c:248      CMP16 RP0,RP1
.org 0x4506
    BGE +94 ; main.c:249      BGE L_16
.org 0x4508
    LDXI16 RP0,[RP3+0] ; main.c:251      LDXI16 RP0,[RP3+0]
.org 0x450B
    LDXI R2,[RP3+4] ; main.c:252      LDXI R2,[RP3+4]
.org 0x450E
    LDI R3,0x00 ; main.c:253      LDI R3,0
.org 0x4511
    ADD16 RP0,RP1 ; main.c:254      ADD16 RP0,RP1
.org 0x4513
    LDX R0,[RP0] ; main.c:255      LDX R0,[RP0]
.org 0x4515
    LDI R1,0x00 ; main.c:256      LDI R1,0
.org 0x4518
    LDI16 RP1,0x0020 ; main.c:257      LDI16 RP1,0x0020
.org 0x451C
    CMP16 RP0,RP1 ; main.c:258      CMP16 RP0,RP1
.org 0x451E
    BEQ +54 ; main.c:259      BEQ L_17
.org 0x4520
    LDXI16 RP0,[RP3+2] ; main.c:261      LDXI16 RP0,[RP3+2]
.org 0x4523
    PUSH16 RP0 ; main.c:262      PUSH16 RP0
.org 0x4525
    LDXI R0,[RP3+5] ; main.c:263      LDXI R0,[RP3+5]
.org 0x4528
    LDI R1,0x00 ; main.c:264      LDI R1,0
.org 0x452B
    MOV16 RP2,RP0 ; main.c:265      MOV16 RP2,RP0
.org 0x452D
    INC16 RP0 ; main.c:266      INC16 RP0
.org 0x452F
    LDI R1,0x00 ; main.c:267      LDI R1,0
.org 0x4532
    STXI [RP3+5],R0 ; main.c:268      STXI [RP3+5],R0
.org 0x4535
    MOV16 RP0,RP2 ; main.c:269      MOV16 RP0,RP2
.org 0x4537
    MOV16 RP1,RP0 ; main.c:270      MOV16 RP1,RP0
.org 0x4539
    POP16 RP0 ; main.c:271      POP16 RP0
.org 0x453B
    ADD16 RP0,RP1 ; main.c:272      ADD16 RP0,RP1
.org 0x453D
    PUSH16 RP0 ; main.c:273      PUSH16 RP0
.org 0x453F
    LDXI16 RP0,[RP3+0] ; main.c:274      LDXI16 RP0,[RP3+0]
.org 0x4542
    LDXI R2,[RP3+4] ; main.c:275      LDXI R2,[RP3+4]
.org 0x4545
    LDI R3,0x00 ; main.c:276      LDI R3,0
.org 0x4548
    ADD16 RP0,RP1 ; main.c:277      ADD16 RP0,RP1
.org 0x454A
    LDX R0,[RP0] ; main.c:278      LDX R0,[RP0]
.org 0x454C
    LDI R1,0x00 ; main.c:279      LDI R1,0
.org 0x454F
    LDI R1,0x00 ; main.c:280      LDI R1,0
.org 0x4552
    POP16 RP1 ; main.c:281      POP16 RP1
.org 0x4554
    STX [RP1],R0 ; main.c:282      STX [RP1],R0
.org 0x4556
    LDXI R0,[RP3+4] ; main.c:285      LDXI R0,[RP3+4]
.org 0x4559
    LDI R1,0x00 ; main.c:286      LDI R1,0
.org 0x455C
    INC16 RP0 ; main.c:287      INC16 RP0
.org 0x455E
    LDI R1,0x00 ; main.c:288      LDI R1,0
.org 0x4561
    STXI [RP3+4],R0 ; main.c:289      STXI [RP3+4],R0
.org 0x4564
    JR -108 ; main.c:290      JR L_14
.org 0x4566
    LDXI16 RP0,[RP3+0] ; main.c:294      LDXI16 RP0,[RP3+0]
.org 0x4569
    LDI16 RP1,0x0008 ; main.c:295      LDI16 RP1,0x0008
.org 0x456D
    ADD16 RP0,RP1 ; main.c:296      ADD16 RP0,RP1
.org 0x456F
    LDX R0,[RP0] ; main.c:297      LDX R0,[RP0]
.org 0x4571
    LDI R1,0x00 ; main.c:298      LDI R1,0
.org 0x4574
    LDI16 RP1,0x0020 ; main.c:299      LDI16 RP1,0x0020
.org 0x4578
    CMP16 RP0,RP1 ; main.c:300      CMP16 RP0,RP1
.org 0x457A
    BNE +3 ; main.c:301      BNE +3
.org 0x457C
    JMP 0x461F ; main.c:302      JMP L_19
.org 0x457F
    LDXI16 RP0,[RP3+2] ; main.c:303      LDXI16 RP0,[RP3+2]
.org 0x4582
    PUSH16 RP0 ; main.c:304      PUSH16 RP0
.org 0x4584
    LDXI R0,[RP3+5] ; main.c:305      LDXI R0,[RP3+5]
.org 0x4587
    LDI R1,0x00 ; main.c:306      LDI R1,0
.org 0x458A
    MOV16 RP2,RP0 ; main.c:307      MOV16 RP2,RP0
.org 0x458C
    INC16 RP0 ; main.c:308      INC16 RP0
.org 0x458E
    LDI R1,0x00 ; main.c:309      LDI R1,0
.org 0x4591
    STXI [RP3+5],R0 ; main.c:310      STXI [RP3+5],R0
.org 0x4594
    MOV16 RP0,RP2 ; main.c:311      MOV16 RP0,RP2
.org 0x4596
    MOV16 RP1,RP0 ; main.c:312      MOV16 RP1,RP0
.org 0x4598
    POP16 RP0 ; main.c:313      POP16 RP0
.org 0x459A
    ADD16 RP0,RP1 ; main.c:314      ADD16 RP0,RP1
.org 0x459C
    PUSH16 RP0 ; main.c:315      PUSH16 RP0
.org 0x459E
    LDI16 RP0,0x002E ; main.c:316      LDI16 RP0,0x002E
.org 0x45A2
    LDI R1,0x00 ; main.c:317      LDI R1,0
.org 0x45A5
    POP16 RP1 ; main.c:318      POP16 RP1
.org 0x45A7
    STX [RP1],R0 ; main.c:319      STX [RP1],R0
.org 0x45A9
    LDI16 RP0,0x0008 ; main.c:320      LDI16 RP0,0x0008
.org 0x45AD
    LDI R1,0x00 ; main.c:321      LDI R1,0
.org 0x45B0
    STXI [RP3+4],R0 ; main.c:322      STXI [RP3+4],R0
.org 0x45B3
    LDXI R0,[RP3+4] ; main.c:324      LDXI R0,[RP3+4]
.org 0x45B6
    LDI R1,0x00 ; main.c:325      LDI R1,0
.org 0x45B9
    LDI16 RP1,0x000B ; main.c:326      LDI16 RP1,0x000B
.org 0x45BD
    CMP16 RP0,RP1 ; main.c:327      CMP16 RP0,RP1
.org 0x45BF
    BGE +94 ; main.c:328      BGE L_25
.org 0x45C1
    LDXI16 RP0,[RP3+0] ; main.c:330      LDXI16 RP0,[RP3+0]
.org 0x45C4
    LDXI R2,[RP3+4] ; main.c:331      LDXI R2,[RP3+4]
.org 0x45C7
    LDI R3,0x00 ; main.c:332      LDI R3,0
.org 0x45CA
    ADD16 RP0,RP1 ; main.c:333      ADD16 RP0,RP1
.org 0x45CC
    LDX R0,[RP0] ; main.c:334      LDX R0,[RP0]
.org 0x45CE
    LDI R1,0x00 ; main.c:335      LDI R1,0
.org 0x45D1
    LDI16 RP1,0x0020 ; main.c:336      LDI16 RP1,0x0020
.org 0x45D5
    CMP16 RP0,RP1 ; main.c:337      CMP16 RP0,RP1
.org 0x45D7
    BEQ +54 ; main.c:338      BEQ L_26
.org 0x45D9
    LDXI16 RP0,[RP3+2] ; main.c:340      LDXI16 RP0,[RP3+2]
.org 0x45DC
    PUSH16 RP0 ; main.c:341      PUSH16 RP0
.org 0x45DE
    LDXI R0,[RP3+5] ; main.c:342      LDXI R0,[RP3+5]
.org 0x45E1
    LDI R1,0x00 ; main.c:343      LDI R1,0
.org 0x45E4
    MOV16 RP2,RP0 ; main.c:344      MOV16 RP2,RP0
.org 0x45E6
    INC16 RP0 ; main.c:345      INC16 RP0
.org 0x45E8
    LDI R1,0x00 ; main.c:346      LDI R1,0
.org 0x45EB
    STXI [RP3+5],R0 ; main.c:347      STXI [RP3+5],R0
.org 0x45EE
    MOV16 RP0,RP2 ; main.c:348      MOV16 RP0,RP2
.org 0x45F0
    MOV16 RP1,RP0 ; main.c:349      MOV16 RP1,RP0
.org 0x45F2
    POP16 RP0 ; main.c:350      POP16 RP0
.org 0x45F4
    ADD16 RP0,RP1 ; main.c:351      ADD16 RP0,RP1
.org 0x45F6
    PUSH16 RP0 ; main.c:352      PUSH16 RP0
.org 0x45F8
    LDXI16 RP0,[RP3+0] ; main.c:353      LDXI16 RP0,[RP3+0]
.org 0x45FB
    LDXI R2,[RP3+4] ; main.c:354      LDXI R2,[RP3+4]
.org 0x45FE
    LDI R3,0x00 ; main.c:355      LDI R3,0
.org 0x4601
    ADD16 RP0,RP1 ; main.c:356      ADD16 RP0,RP1
.org 0x4603
    LDX R0,[RP0] ; main.c:357      LDX R0,[RP0]
.org 0x4605
    LDI R1,0x00 ; main.c:358      LDI R1,0
.org 0x4608
    LDI R1,0x00 ; main.c:359      LDI R1,0
.org 0x460B
    POP16 RP1 ; main.c:360      POP16 RP1
.org 0x460D
    STX [RP1],R0 ; main.c:361      STX [RP1],R0
.org 0x460F
    LDXI R0,[RP3+4] ; main.c:364      LDXI R0,[RP3+4]
.org 0x4612
    LDI R1,0x00 ; main.c:365      LDI R1,0
.org 0x4615
    INC16 RP0 ; main.c:366      INC16 RP0
.org 0x4617
    LDI R1,0x00 ; main.c:367      LDI R1,0
.org 0x461A
    STXI [RP3+4],R0 ; main.c:368      STXI [RP3+4],R0
.org 0x461D
    JR -108 ; main.c:369      JR L_23
.org 0x461F
    LDXI16 RP0,[RP3+2] ; main.c:375      LDXI16 RP0,[RP3+2]
.org 0x4622
    LDXI R2,[RP3+5] ; main.c:376      LDXI R2,[RP3+5]
.org 0x4625
    LDI R3,0x00 ; main.c:377      LDI R3,0
.org 0x4628
    ADD16 RP0,RP1 ; main.c:378      ADD16 RP0,RP1
.org 0x462A
    PUSH16 RP0 ; main.c:379      PUSH16 RP0
.org 0x462C
    LDI16 RP0,0x0000 ; main.c:380      LDI16 RP0,0x0000
.org 0x4630
    LDI R1,0x00 ; main.c:381      LDI R1,0
.org 0x4633
    POP16 RP1 ; main.c:382      POP16 RP1
.org 0x4635
    STX [RP1],R0 ; main.c:383      STX [RP1],R0
.org 0x4637
    LDI16 RP0,0x0000 ; main.c:385      LDI16 RP0,0
.org 0x463B
    LDI16 RP1,0x0008 ; main.c:387      LDI16 RP1,8
.org 0x463F
    ADD16 RP3,RP1 ; main.c:388      ADD16 RP3,RP1
.org 0x4641
    RET ; main.c:389      RET
.org 0x4642
    LDI16 RP1,0x0023 ; main.c:393      LDI16 RP1,35
.org 0x4646
    SUB16 RP3,RP1 ; main.c:394      SUB16 RP3,RP1
.org 0x4648
    LDI16 RP1,0xA000 ; main.c:395      LDI16 RP1,0xA000
.org 0x464C
    CMP16 RP3,RP1 ; main.c:396      CMP16 RP3,RP1
.org 0x464E
    BHS +3 ; main.c:397      BHS +3
.org 0x4650
    JMP 0x62A5 ; main.c:398      JMP __frame_fault
.org 0x4653
    LDS16 RP0,[SP+6] ; main.c:399      LDS16 RP0,[SP+6]
.org 0x4656
    STXI16 [RP3+0],RP0 ; main.c:400      STXI16 [RP3+0],RP0
.org 0x4659
    LDS16 RP0,[SP+4] ; main.c:401      LDS16 RP0,[SP+4]
.org 0x465C
    STXI16 [RP3+2],RP0 ; main.c:402      STXI16 [RP3+2],RP0
.org 0x465F
    LDS16 RP0,[SP+2] ; main.c:403      LDS16 RP0,[SP+2]
.org 0x4662
    STXI16 [RP3+4],RP0 ; main.c:404      STXI16 [RP3+4],RP0
.org 0x4665
    LDI16 RP0,0x0000 ; main.c:408      LDI16 RP0,0x0000
.org 0x4669
    LDI R1,0x00 ; main.c:409      LDI R1,0
.org 0x466C
    STXI [RP3+17],R0 ; main.c:410      STXI [RP3+17],R0
.org 0x466F
    MOV16 RP0,RP3 ; main.c:416      MOV16 RP0,RP3
.org 0x4671
    LDI16 RP1,0x0017 ; main.c:417      LDI16 RP1,23
.org 0x4675
    ADD16 RP1,RP3 ; main.c:418      ADD16 RP1,RP3
.org 0x4677
    CALL 0x631E ; main.c:419      CALL __os_copy4
.org 0x467A
    MOV16 RP0,RP1 ; main.c:420      MOV16 RP0,RP1
.org 0x467C
    PUSH16 RP0 ; main.c:421      PUSH16 RP0
.org 0x467E
    LDI16 RP0,0x001B ; main.c:422      LDI16 RP0,27
.org 0x4682
    ADD16 RP0,RP3 ; main.c:423      ADD16 RP0,RP3
.org 0x4684
    LDI16 RP1,0x000A ; main.c:424      LDI16 RP1,0x000A
.org 0x4688
    STXI16 [RP0+0],RP1 ; main.c:425      STXI16 [RP0+0],RP1
.org 0x468B
    LDI16 RP1,0x0000 ; main.c:426      LDI16 RP1,0x0000
.org 0x468F
    STXI16 [RP0+2],RP1 ; main.c:427      STXI16 [RP0+2],RP1
.org 0x4692
    MOV16 RP1,RP0 ; main.c:428      MOV16 RP1,RP0
.org 0x4694
    POP16 RP0 ; main.c:429      POP16 RP0
.org 0x4696
    PUSH16 RP0 ; main.c:430      PUSH16 RP0
.org 0x4698
    PUSH16 RP0 ; main.c:431      PUSH16 RP0
.org 0x469A
    PUSH16 RP1 ; main.c:432      PUSH16 RP1
.org 0x469C
    LDI16 RP0,0x0004 ; main.c:433      LDI16 RP0,4
.org 0x46A0
    PUSH16 RP0 ; main.c:434      PUSH16 RP0
.org 0x46A2
    LDI16 RP0,0x0000 ; main.c:435      LDI16 RP0,0
.org 0x46A6
    PUSH16 RP0 ; main.c:436      PUSH16 RP0
.org 0x46A8
    CALL 0x6881 ; main.c:437      CALL c_5F5F61686E385F77646976
.org 0x46AB
    ADJSP +8 ; main.c:438      ADJSP +8
.org 0x46AD
    OR R0,R1 ; main.c:439      OR R0,R1
.org 0x46AF
    BEQ +3 ; main.c:440      BEQ +3
.org 0x46B1
    JMP 0x631B ; main.c:441      JMP __div_zero
.org 0x46B4
    POP16 RP0 ; main.c:442      POP16 RP0
.org 0x46B6
    LDI16 RP1,0x0013 ; main.c:443      LDI16 RP1,19
.org 0x46BA
    ADD16 RP1,RP3 ; main.c:444      ADD16 RP1,RP3
.org 0x46BC
    CALL 0x631E ; main.c:445      CALL __os_copy4
.org 0x46BF
    LDI16 RP0,0x0006 ; main.c:446      LDI16 RP0,6
.org 0x46C3
    ADD16 RP0,RP3 ; main.c:447      ADD16 RP0,RP3
.org 0x46C5
    PUSH16 RP0 ; main.c:448      PUSH16 RP0
.org 0x46C7
    LDXI R0,[RP3+17] ; main.c:449      LDXI R0,[RP3+17]
.org 0x46CA
    LDI R1,0x00 ; main.c:450      LDI R1,0
.org 0x46CD
    MOV16 RP2,RP0 ; main.c:451      MOV16 RP2,RP0
.org 0x46CF
    INC16 RP0 ; main.c:452      INC16 RP0
.org 0x46D1
    LDI R1,0x00 ; main.c:453      LDI R1,0
.org 0x46D4
    STXI [RP3+17],R0 ; main.c:454      STXI [RP3+17],R0
.org 0x46D7
    MOV16 RP0,RP2 ; main.c:455      MOV16 RP0,RP2
.org 0x46D9
    MOV16 RP1,RP0 ; main.c:456      MOV16 RP1,RP0
.org 0x46DB
    POP16 RP0 ; main.c:457      POP16 RP0
.org 0x46DD
    ADD16 RP0,RP1 ; main.c:458      ADD16 RP0,RP1
.org 0x46DF
    PUSH16 RP0 ; main.c:459      PUSH16 RP0
.org 0x46E1
    LDI16 RP0,0x0030 ; main.c:460      LDI16 RP0,0x0030
.org 0x46E5
    PUSH16 RP0 ; main.c:461      PUSH16 RP0
.org 0x46E7
    MOV16 RP0,RP3 ; main.c:462      MOV16 RP0,RP3
.org 0x46E9
    LDI16 RP1,0x0017 ; main.c:463      LDI16 RP1,23
.org 0x46ED
    ADD16 RP1,RP3 ; main.c:464      ADD16 RP1,RP3
.org 0x46EF
    CALL 0x631E ; main.c:465      CALL __os_copy4
.org 0x46F2
    MOV16 RP0,RP1 ; main.c:466      MOV16 RP0,RP1
.org 0x46F4
    PUSH16 RP0 ; main.c:467      PUSH16 RP0
.org 0x46F6
    LDI16 RP0,0x0013 ; main.c:468      LDI16 RP0,19
.org 0x46FA
    ADD16 RP0,RP3 ; main.c:469      ADD16 RP0,RP3
.org 0x46FC
    LDI16 RP1,0x001B ; main.c:470      LDI16 RP1,27
.org 0x4700
    ADD16 RP1,RP3 ; main.c:471      ADD16 RP1,RP3
.org 0x4702
    CALL 0x631E ; main.c:472      CALL __os_copy4
.org 0x4705
    MOV16 RP0,RP1 ; main.c:473      MOV16 RP0,RP1
.org 0x4707
    PUSH16 RP0 ; main.c:474      PUSH16 RP0
.org 0x4709
    LDI16 RP0,0x001F ; main.c:475      LDI16 RP0,31
.org 0x470D
    ADD16 RP0,RP3 ; main.c:476      ADD16 RP0,RP3
.org 0x470F
    LDI16 RP1,0x000A ; main.c:477      LDI16 RP1,0x000A
.org 0x4713
    STXI16 [RP0+0],RP1 ; main.c:478      STXI16 [RP0+0],RP1
.org 0x4716
    LDI16 RP1,0x0000 ; main.c:479      LDI16 RP1,0x0000
.org 0x471A
    STXI16 [RP0+2],RP1 ; main.c:480      STXI16 [RP0+2],RP1
.org 0x471D
    MOV16 RP1,RP0 ; main.c:481      MOV16 RP1,RP0
.org 0x471F
    POP16 RP0 ; main.c:482      POP16 RP0
.org 0x4721
    PUSH16 RP0 ; main.c:483      PUSH16 RP0
.org 0x4723
    PUSH16 RP0 ; main.c:484      PUSH16 RP0
.org 0x4725
    PUSH16 RP1 ; main.c:485      PUSH16 RP1
.org 0x4727
    LDI16 RP0,0x0004 ; main.c:486      LDI16 RP0,4
.org 0x472B
    PUSH16 RP0 ; main.c:487      PUSH16 RP0
.org 0x472D
    CALL 0x65D9 ; main.c:488      CALL c_5F5F61686E385F776D756C
.org 0x4730
    ADJSP +6 ; main.c:489      ADJSP +6
.org 0x4732
    POP16 RP0 ; main.c:490      POP16 RP0
.org 0x4734
    MOV16 RP1,RP0 ; main.c:491      MOV16 RP1,RP0
.org 0x4736
    POP16 RP0 ; main.c:492      POP16 RP0
.org 0x4738
    PUSH16 RP3 ; main.c:493      PUSH16 RP3
.org 0x473A
    LDXI16 RP2,[RP0+0] ; main.c:494      LDXI16 RP2,[RP0+0]
.org 0x473D
    LDXI16 RP3,[RP1+0] ; main.c:495      LDXI16 RP3,[RP1+0]
.org 0x4740
    SUB16 RP2,RP3 ; main.c:496      SUB16 RP2,RP3
.org 0x4742
    STXI16 [RP0+0],RP2 ; main.c:497      STXI16 [RP0+0],RP2
.org 0x4745
    LDXI16 RP2,[RP0+2] ; main.c:498      LDXI16 RP2,[RP0+2]
.org 0x4748
    LDXI16 RP3,[RP1+2] ; main.c:499      LDXI16 RP3,[RP1+2]
.org 0x474B
    SBC16 RP2,RP3 ; main.c:500      SBC16 RP2,RP3
.org 0x474D
    STXI16 [RP0+2],RP2 ; main.c:501      STXI16 [RP0+2],RP2
.org 0x4750
    POP16 RP3 ; main.c:502      POP16 RP3
.org 0x4752
    LDX16 RP0,[RP0] ; main.c:503      LDX16 RP0,[RP0]
.org 0x4754
    LDI R1,0x00 ; main.c:504      LDI R1,0
.org 0x4757
    MOV16 RP1,RP0 ; main.c:505      MOV16 RP1,RP0
.org 0x4759
    POP16 RP0 ; main.c:506      POP16 RP0
.org 0x475B
    ADD16 RP0,RP1 ; main.c:507      ADD16 RP0,RP1
.org 0x475D
    LDI R1,0x00 ; main.c:508      LDI R1,0
.org 0x4760
    POP16 RP1 ; main.c:509      POP16 RP1
.org 0x4762
    STX [RP1],R0 ; main.c:510      STX [RP1],R0
.org 0x4764
    LDI16 RP0,0x0013 ; main.c:511      LDI16 RP0,19
.org 0x4768
    ADD16 RP0,RP3 ; main.c:512      ADD16 RP0,RP3
.org 0x476A
    LDI16 RP1,0x0017 ; main.c:513      LDI16 RP1,23
.org 0x476E
    ADD16 RP1,RP3 ; main.c:514      ADD16 RP1,RP3
.org 0x4770
    CALL 0x631E ; main.c:515      CALL __os_copy4
.org 0x4773
    MOV16 RP0,RP1 ; main.c:516      MOV16 RP0,RP1
.org 0x4775
    MOV16 RP1,RP3 ; main.c:517      MOV16 RP1,RP3
.org 0x4777
    CALL 0x631E ; main.c:518      CALL __os_copy4
.org 0x477A
    MOV16 RP0,RP3 ; main.c:521      MOV16 RP0,RP3
.org 0x477C
    LDI16 RP1,0x0017 ; main.c:522      LDI16 RP1,23
.org 0x4780
    ADD16 RP1,RP3 ; main.c:523      ADD16 RP1,RP3
.org 0x4782
    CALL 0x631E ; main.c:524      CALL __os_copy4
.org 0x4785
    MOV16 RP0,RP1 ; main.c:525      MOV16 RP0,RP1
.org 0x4787
    LDI R4,0x00 ; main.c:526      LDI R4,0
.org 0x478A
    LDXI16 RP1,[RP0+0] ; main.c:527      LDXI16 RP1,[RP0+0]
.org 0x478D
    OR R4,R2 ; main.c:528      OR R4,R2
.org 0x478F
    OR R4,R3 ; main.c:529      OR R4,R3
.org 0x4791
    LDXI16 RP1,[RP0+2] ; main.c:530      LDXI16 RP1,[RP0+2]
.org 0x4794
    OR R4,R2 ; main.c:531      OR R4,R2
.org 0x4796
    OR R4,R3 ; main.c:532      OR R4,R3
.org 0x4798
    TEST R4,R4 ; main.c:533      TEST R4,R4
.org 0x479A
    LDI16 RP0,0x0000 ; main.c:534      LDI16 RP0,0
.org 0x479E
    BEQ +2 ; main.c:535      BEQ +2
.org 0x47A0
    INC16 RP0 ; main.c:536      INC16 RP0
.org 0x47A2
    OR R0,R1 ; main.c:537      OR R0,R1
.org 0x47A4
    BEQ +3 ; main.c:538      BEQ +3
.org 0x47A6
    JMP 0x466F ; main.c:539      JMP L_36
.org 0x47A9
    LDI16 RP0,0x0000 ; main.c:543      LDI16 RP0,0x0000
.org 0x47AD
    LDI R1,0x00 ; main.c:544      LDI R1,0
.org 0x47B0
    STXI [RP3+18],R0 ; main.c:545      STXI [RP3+18],R0
.org 0x47B3
    LDXI R0,[RP3+18] ; main.c:547      LDXI R0,[RP3+18]
.org 0x47B6
    LDI R1,0x00 ; main.c:548      LDI R1,0
.org 0x47B9
    LDXI R2,[RP3+17] ; main.c:549      LDXI R2,[RP3+17]
.org 0x47BC
    LDI R3,0x00 ; main.c:550      LDI R3,0
.org 0x47BF
    CMP16 RP0,RP1 ; main.c:551      CMP16 RP0,RP1
.org 0x47C1
    BGE +71 ; main.c:552      BGE L_43
.org 0x47C3
    LDXI16 RP0,[RP3+4] ; main.c:554      LDXI16 RP0,[RP3+4]
.org 0x47C6
    LDXI R2,[RP3+18] ; main.c:555      LDXI R2,[RP3+18]
.org 0x47C9
    LDI R3,0x00 ; main.c:556      LDI R3,0
.org 0x47CC
    ADD16 RP0,RP1 ; main.c:557      ADD16 RP0,RP1
.org 0x47CE
    PUSH16 RP0 ; main.c:558      PUSH16 RP0
.org 0x47D0
    LDI16 RP0,0x0006 ; main.c:559      LDI16 RP0,6
.org 0x47D4
    ADD16 RP0,RP3 ; main.c:560      ADD16 RP0,RP3
.org 0x47D6
    PUSH16 RP0 ; main.c:561      PUSH16 RP0
.org 0x47D8
    LDXI R0,[RP3+17] ; main.c:562      LDXI R0,[RP3+17]
.org 0x47DB
    LDI R1,0x00 ; main.c:563      LDI R1,0
.org 0x47DE
    LDXI R2,[RP3+18] ; main.c:564      LDXI R2,[RP3+18]
.org 0x47E1
    LDI R3,0x00 ; main.c:565      LDI R3,0
.org 0x47E4
    SUB16 RP0,RP1 ; main.c:566      SUB16 RP0,RP1
.org 0x47E6
    DEC16 RP0 ; main.c:567      DEC16 RP0
.org 0x47E8
    MOV16 RP1,RP0 ; main.c:568      MOV16 RP1,RP0
.org 0x47EA
    POP16 RP0 ; main.c:569      POP16 RP0
.org 0x47EC
    ADD16 RP0,RP1 ; main.c:570      ADD16 RP0,RP1
.org 0x47EE
    LDX R0,[RP0] ; main.c:571      LDX R0,[RP0]
.org 0x47F0
    LDI R1,0x00 ; main.c:572      LDI R1,0
.org 0x47F3
    LDI R1,0x00 ; main.c:573      LDI R1,0
.org 0x47F6
    POP16 RP1 ; main.c:574      POP16 RP1
.org 0x47F8
    STX [RP1],R0 ; main.c:575      STX [RP1],R0
.org 0x47FA
    LDXI R0,[RP3+18] ; main.c:577      LDXI R0,[RP3+18]
.org 0x47FD
    LDI R1,0x00 ; main.c:578      LDI R1,0
.org 0x4800
    INC16 RP0 ; main.c:579      INC16 RP0
.org 0x4802
    LDI R1,0x00 ; main.c:580      LDI R1,0
.org 0x4805
    STXI [RP3+18],R0 ; main.c:581      STXI [RP3+18],R0
.org 0x4808
    JR -87 ; main.c:582      JR L_41
.org 0x480A
    LDXI16 RP0,[RP3+4] ; main.c:585      LDXI16 RP0,[RP3+4]
.org 0x480D
    LDXI R2,[RP3+17] ; main.c:586      LDXI R2,[RP3+17]
.org 0x4810
    LDI R3,0x00 ; main.c:587      LDI R3,0
.org 0x4813
    ADD16 RP0,RP1 ; main.c:588      ADD16 RP0,RP1
.org 0x4815
    PUSH16 RP0 ; main.c:589      PUSH16 RP0
.org 0x4817
    LDI16 RP0,0x0000 ; main.c:590      LDI16 RP0,0x0000
.org 0x481B
    LDI R1,0x00 ; main.c:591      LDI R1,0
.org 0x481E
    POP16 RP1 ; main.c:592      POP16 RP1
.org 0x4820
    STX [RP1],R0 ; main.c:593      STX [RP1],R0
.org 0x4822
    LDI16 RP0,0x0000 ; main.c:595      LDI16 RP0,0
.org 0x4826
    LDI16 RP1,0x0023 ; main.c:597      LDI16 RP1,35
.org 0x482A
    ADD16 RP3,RP1 ; main.c:598      ADD16 RP3,RP1
.org 0x482C
    RET ; main.c:599      RET
.org 0x482D
    LDI16 RP1,0x0008 ; main.c:603      LDI16 RP1,8
.org 0x4831
    SUB16 RP3,RP1 ; main.c:604      SUB16 RP3,RP1
.org 0x4833
    LDI16 RP1,0xA000 ; main.c:605      LDI16 RP1,0xA000
.org 0x4837
    CMP16 RP3,RP1 ; main.c:606      CMP16 RP3,RP1
.org 0x4839
    BHS +3 ; main.c:607      BHS +3
.org 0x483B
    JMP 0x62A5 ; main.c:608      JMP __frame_fault
.org 0x483E
    LDI16 RP0,0x0001 ; main.c:613      LDI16 RP0,0x0001
.org 0x4842
    OR R0,R1 ; main.c:614      OR R0,R1
.org 0x4844
    BNE +3 ; main.c:615      BNE +3
.org 0x4846
    JMP 0x492B ; main.c:616      JMP L_51
.org 0x4849
    CALL 0x0F9A ; main.c:618      CALL c_61686E385F6B6579
.org 0x484C
    STXI16 [RP3+0],RP0 ; main.c:619      STXI16 [RP3+0],RP0
.org 0x484F
    LDXI16 RP0,[RP3+0] ; main.c:620      LDXI16 RP0,[RP3+0]
.org 0x4852
    LDI16 RP1,0xFFFF ; main.c:621      LDI16 RP1,0xFFFF
.org 0x4856
    CMP16 RP0,RP1 ; main.c:622      CMP16 RP0,RP1
.org 0x4858
    BNE +6 ; main.c:623      BNE L_53
.org 0x485A
    LDXI16 RP0,[RP3+0] ; main.c:625      LDXI16 RP0,[RP3+0]
.org 0x485D
    JMP 0x492F ; main.c:626      JMP L_44
.org 0x4860
    LDXI16 RP0,[RP3+0] ; main.c:629      LDXI16 RP0,[RP3+0]
.org 0x4863
    LDI16 RP1,0x00E0 ; main.c:630      LDI16 RP1,0x00E0
.org 0x4867
    CMP16 RP0,RP1 ; main.c:631      CMP16 RP0,RP1
.org 0x4869
    BNE +14 ; main.c:632      BNE L_55
.org 0x486B
    LDI16 RP0,0x0001 ; main.c:634      LDI16 RP0,0x0001
.org 0x486F
    LDI R1,0x00 ; main.c:635      LDI R1,0
.org 0x4872
    ST [0x8AE4],R0 ; main.c:636      ST [g_prefix_690+0],R0
.org 0x4876
    JMP 0x4928 ; main.c:637      JMP L_50
.org 0x4879
    LDXI16 RP0,[RP3+0] ; main.c:640      LDXI16 RP0,[RP3+0]
.org 0x487C
    LDI16 RP1,0x00F0 ; main.c:641      LDI16 RP1,0x00F0
.org 0x4880
    CMP16 RP0,RP1 ; main.c:642      CMP16 RP0,RP1
.org 0x4882
    BNE +14 ; main.c:643      BNE L_58
.org 0x4884
    LDI16 RP0,0x0001 ; main.c:645      LDI16 RP0,0x0001
.org 0x4888
    LDI R1,0x00 ; main.c:646      LDI R1,0
.org 0x488B
    ST [0x8AE5],R0 ; main.c:647      ST [g_release_691+0],R0
.org 0x488F
    JMP 0x4928 ; main.c:648      JMP L_50
.org 0x4892
    LDXI16 RP0,[RP3+0] ; main.c:652      LDXI16 RP0,[RP3+0]
.org 0x4895
    LDI16 RP1,0x0014 ; main.c:653      LDI16 RP1,0x0014
.org 0x4899
    CMP16 RP0,RP1 ; main.c:654      CMP16 RP0,RP1
.org 0x489B
    BNE +48 ; main.c:655      BNE L_61
.org 0x489D
    LD R0,[0x8AE5] ; main.c:657      LD R0,[g_release_691]
.org 0x48A1
    LDI R1,0x00 ; main.c:658      LDI R1,0
.org 0x48A4
    OR R0,R1 ; main.c:659      OR R0,R1
.org 0x48A6
    LDI16 RP0,0x0000 ; main.c:660      LDI16 RP0,0
.org 0x48AA
    BNE +2 ; main.c:661      BNE +2
.org 0x48AC
    INC16 RP0 ; main.c:662      INC16 RP0
.org 0x48AE
    LDI R1,0x00 ; main.c:663      LDI R1,0
.org 0x48B1
    ST [0x8AE6],R0 ; main.c:664      ST [g_control_692+0],R0
.org 0x48B5
    LDI16 RP0,0x0000 ; main.c:665      LDI16 RP0,0x0000
.org 0x48B9
    LDI R1,0x00 ; main.c:666      LDI R1,0
.org 0x48BC
    ST [0x8AE4],R0 ; main.c:667      ST [g_prefix_690+0],R0
.org 0x48C0
    LDI16 RP0,0x0000 ; main.c:668      LDI16 RP0,0x0000
.org 0x48C4
    LDI R1,0x00 ; main.c:669      LDI R1,0
.org 0x48C7
    ST [0x8AE5],R0 ; main.c:670      ST [g_release_691+0],R0
.org 0x48CB
    JR +91 ; main.c:671      JR L_50
.org 0x48CD
    LD R0,[0x8AE5] ; main.c:675      LD R0,[g_release_691]
.org 0x48D1
    LDI R1,0x00 ; main.c:676      LDI R1,0
.org 0x48D4
    OR R0,R1 ; main.c:677      OR R0,R1
.org 0x48D6
    BEQ +24 ; main.c:678      BEQ L_64
.org 0x48D8
    LDI16 RP0,0x0000 ; main.c:680      LDI16 RP0,0x0000
.org 0x48DC
    LDI R1,0x00 ; main.c:681      LDI R1,0
.org 0x48DF
    ST [0x8AE4],R0 ; main.c:682      ST [g_prefix_690+0],R0
.org 0x48E3
    LDI16 RP0,0x0000 ; main.c:683      LDI16 RP0,0x0000
.org 0x48E7
    LDI R1,0x00 ; main.c:684      LDI R1,0
.org 0x48EA
    ST [0x8AE5],R0 ; main.c:685      ST [g_release_691+0],R0
.org 0x48EE
    JR +56 ; main.c:686      JR L_50
.org 0x48F0
    LD R0,[0x8AE4] ; main.c:690      LD R0,[g_prefix_690]
.org 0x48F4
    LDI R1,0x00 ; main.c:691      LDI R1,0
.org 0x48F7
    OR R0,R1 ; main.c:692      OR R0,R1
.org 0x48F9
    BEQ +9 ; main.c:693      BEQ L_67
.org 0x48FB
    LDXI16 RP0,[RP3+0] ; main.c:695      LDXI16 RP0,[RP3+0]
.org 0x48FE
    ORI R1,0x01 ; main.c:696      ORI R1,1
.org 0x4901
    STXI16 [RP3+0],RP0 ; main.c:697      STXI16 [RP3+0],RP0
.org 0x4904
    LD R0,[0x8AE6] ; main.c:699      LD R0,[g_control_692]
.org 0x4908
    LDI R1,0x00 ; main.c:700      LDI R1,0
.org 0x490B
    OR R0,R1 ; main.c:701      OR R0,R1
.org 0x490D
    BEQ +9 ; main.c:702      BEQ L_69
.org 0x490F
    LDXI16 RP0,[RP3+0] ; main.c:704      LDXI16 RP0,[RP3+0]
.org 0x4912
    ORI R1,0x02 ; main.c:705      ORI R1,2
.org 0x4915
    STXI16 [RP3+0],RP0 ; main.c:706      STXI16 [RP3+0],RP0
.org 0x4918
    LDI16 RP0,0x0000 ; main.c:708      LDI16 RP0,0x0000
.org 0x491C
    LDI R1,0x00 ; main.c:709      LDI R1,0
.org 0x491F
    ST [0x8AE4],R0 ; main.c:710      ST [g_prefix_690+0],R0
.org 0x4923
    LDXI16 RP0,[RP3+0] ; main.c:711      LDXI16 RP0,[RP3+0]
.org 0x4926
    JR +7 ; main.c:712      JR L_44
.org 0x4928
    JMP 0x483E ; main.c:716      JMP L_49
.org 0x492B
    LDI16 RP0,0x0000 ; main.c:720      LDI16 RP0,0
.org 0x492F
    LDI16 RP1,0x0008 ; main.c:722      LDI16 RP1,8
.org 0x4933
    ADD16 RP3,RP1 ; main.c:723      ADD16 RP3,RP1
.org 0x4935
    RET ; main.c:724      RET
.org 0x4936
    LDI16 RP1,0x0008 ; main.c:728      LDI16 RP1,8
.org 0x493A
    SUB16 RP3,RP1 ; main.c:729      SUB16 RP3,RP1
.org 0x493C
    LDI16 RP1,0xA000 ; main.c:730      LDI16 RP1,0xA000
.org 0x4940
    CMP16 RP3,RP1 ; main.c:731      CMP16 RP3,RP1
.org 0x4942
    BHS +3 ; main.c:732      BHS +3
.org 0x4944
    JMP 0x62A5 ; main.c:733      JMP __frame_fault
.org 0x4947
    CALL 0x482D ; main.c:738      CALL c_6B65795F706F6C6C
.org 0x494A
    STXI16 [RP3+0],RP0 ; main.c:739      STXI16 [RP3+0],RP0
.org 0x494D
    LDXI16 RP0,[RP3+0] ; main.c:742      LDXI16 RP0,[RP3+0]
.org 0x4950
    LDI16 RP1,0xFFFF ; main.c:743      LDI16 RP1,0xFFFF
.org 0x4954
    CMP16 RP0,RP1 ; main.c:744      CMP16 RP0,RP1
.org 0x4956
    BEQ -17 ; main.c:745      BEQ L_76
.org 0x4958
    LDXI16 RP0,[RP3+0] ; main.c:749      LDXI16 RP0,[RP3+0]
.org 0x495B
    JR +4 ; main.c:750      JR L_71
.org 0x495D
    LDI16 RP0,0x0000 ; main.c:752      LDI16 RP0,0
.org 0x4961
    LDI16 RP1,0x0008 ; main.c:754      LDI16 RP1,8
.org 0x4965
    ADD16 RP3,RP1 ; main.c:755      ADD16 RP3,RP1
.org 0x4967
    RET ; main.c:756      RET
.org 0x4968
    LDI16 RP1,0x0046 ; main.c:760      LDI16 RP1,70
.org 0x496C
    SUB16 RP3,RP1 ; main.c:761      SUB16 RP3,RP1
.org 0x496E
    LDI16 RP1,0xA000 ; main.c:762      LDI16 RP1,0xA000
.org 0x4972
    CMP16 RP3,RP1 ; main.c:763      CMP16 RP3,RP1
.org 0x4974
    BHS +3 ; main.c:764      BHS +3
.org 0x4976
    JMP 0x62A5 ; main.c:765      JMP __frame_fault
.org 0x4979
    LDS16 RP0,[SP+8] ; main.c:766      LDS16 RP0,[SP+8]
.org 0x497C
    STXI16 [RP3+0],RP0 ; main.c:767      STXI16 [RP3+0],RP0
.org 0x497F
    LDS16 RP0,[SP+6] ; main.c:768      LDS16 RP0,[SP+6]
.org 0x4982
    STXI16 [RP3+2],RP0 ; main.c:769      STXI16 [RP3+2],RP0
.org 0x4985
    LDS16 RP0,[SP+4] ; main.c:770      LDS16 RP0,[SP+4]
.org 0x4988
    STXI16 [RP3+4],RP0 ; main.c:771      STXI16 [RP3+4],RP0
.org 0x498B
    LDS16 RP0,[SP+2] ; main.c:772      LDS16 RP0,[SP+2]
.org 0x498E
    STXI16 [RP3+6],RP0 ; main.c:773      STXI16 [RP3+6],RP0
.org 0x4991
    LDI16 RP0,0x0004 ; main.c:780      LDI16 RP0,4
.org 0x4995
    ADD16 RP0,RP3 ; main.c:781      ADD16 RP0,RP3
.org 0x4997
    LDI16 RP1,0x002E ; main.c:782      LDI16 RP1,46
.org 0x499B
    ADD16 RP1,RP3 ; main.c:783      ADD16 RP1,RP3
.org 0x499D
    CALL 0x631E ; main.c:784      CALL __os_copy4
.org 0x49A0
    MOV16 RP0,RP1 ; main.c:785      MOV16 RP0,RP1
.org 0x49A2
    PUSH16 RP0 ; main.c:786      PUSH16 RP0
.org 0x49A4
    LDI16 RP0,0x0032 ; main.c:787      LDI16 RP0,50
.org 0x49A8
    ADD16 RP0,RP3 ; main.c:788      ADD16 RP0,RP3
.org 0x49AA
    LDI16 RP1,0x000A ; main.c:789      LDI16 RP1,0x000A
.org 0x49AE
    STXI16 [RP0+0],RP1 ; main.c:790      STXI16 [RP0+0],RP1
.org 0x49B1
    LDI16 RP1,0x0000 ; main.c:791      LDI16 RP1,0x0000
.org 0x49B5
    STXI16 [RP0+2],RP1 ; main.c:792      STXI16 [RP0+2],RP1
.org 0x49B8
    MOV16 RP1,RP0 ; main.c:793      MOV16 RP1,RP0
.org 0x49BA
    POP16 RP0 ; main.c:794      POP16 RP0
.org 0x49BC
    PUSH16 RP0 ; main.c:795      PUSH16 RP0
.org 0x49BE
    PUSH16 RP0 ; main.c:796      PUSH16 RP0
.org 0x49C0
    PUSH16 RP1 ; main.c:797      PUSH16 RP1
.org 0x49C2
    LDI16 RP0,0x0004 ; main.c:798      LDI16 RP0,4
.org 0x49C6
    PUSH16 RP0 ; main.c:799      PUSH16 RP0
.org 0x49C8
    LDI16 RP0,0x0000 ; main.c:800      LDI16 RP0,0
.org 0x49CC
    PUSH16 RP0 ; main.c:801      PUSH16 RP0
.org 0x49CE
    CALL 0x6881 ; main.c:802      CALL c_5F5F61686E385F77646976
.org 0x49D1
    ADJSP +8 ; main.c:803      ADJSP +8
.org 0x49D3
    OR R0,R1 ; main.c:804      OR R0,R1
.org 0x49D5
    BEQ +3 ; main.c:805      BEQ +3
.org 0x49D7
    JMP 0x631B ; main.c:806      JMP __div_zero
.org 0x49DA
    POP16 RP0 ; main.c:807      POP16 RP0
.org 0x49DC
    LDI16 RP1,0x002A ; main.c:808      LDI16 RP1,42
.org 0x49E0
    ADD16 RP1,RP3 ; main.c:809      ADD16 RP1,RP3
.org 0x49E2
    CALL 0x631E ; main.c:810      CALL __os_copy4
.org 0x49E5
    MOV16 RP0,RP3 ; main.c:812      MOV16 RP0,RP3
.org 0x49E7
    LDI16 RP1,0x002E ; main.c:813      LDI16 RP1,46
.org 0x49EB
    ADD16 RP1,RP3 ; main.c:814      ADD16 RP1,RP3
.org 0x49ED
    CALL 0x631E ; main.c:815      CALL __os_copy4
.org 0x49F0
    MOV16 RP0,RP1 ; main.c:816      MOV16 RP0,RP1
.org 0x49F2
    LDXI16 RP1,[RP0+0] ; main.c:817      LDXI16 RP1,[RP0+0]
.org 0x49F5
    PUSH16 RP1 ; main.c:818      PUSH16 RP1
.org 0x49F7
    LDXI16 RP1,[RP0+2] ; main.c:819      LDXI16 RP1,[RP0+2]
.org 0x49FA
    PUSH16 RP1 ; main.c:820      PUSH16 RP1
.org 0x49FC
    LDI16 RP0,0x0008 ; main.c:821      LDI16 RP0,8
.org 0x4A00
    ADD16 RP0,RP3 ; main.c:822      ADD16 RP0,RP3
.org 0x4A02
    PUSH16 RP0 ; main.c:823      PUSH16 RP0
.org 0x4A04
    CALL 0x4642 ; main.c:824      CALL c_646563696D616C
.org 0x4A07
    ADJSP +6 ; main.c:825      ADJSP +6
.org 0x4A09
    LDI16 RP0,0x0004 ; main.c:826      LDI16 RP0,4
.org 0x4A0D
    ADD16 RP0,RP3 ; main.c:827      ADD16 RP0,RP3
.org 0x4A0F
    LDI16 RP1,0x002E ; main.c:828      LDI16 RP1,46
.org 0x4A13
    ADD16 RP1,RP3 ; main.c:829      ADD16 RP1,RP3
.org 0x4A15
    CALL 0x631E ; main.c:830      CALL __os_copy4
.org 0x4A18
    MOV16 RP0,RP1 ; main.c:831      MOV16 RP0,RP1
.org 0x4A1A
    LDXI16 RP1,[RP0+0] ; main.c:832      LDXI16 RP1,[RP0+0]
.org 0x4A1D
    PUSH16 RP1 ; main.c:833      PUSH16 RP1
.org 0x4A1F
    LDXI16 RP1,[RP0+2] ; main.c:834      LDXI16 RP1,[RP0+2]
.org 0x4A22
    PUSH16 RP1 ; main.c:835      PUSH16 RP1
.org 0x4A24
    LDI16 RP0,0x0013 ; main.c:836      LDI16 RP0,19
.org 0x4A28
    ADD16 RP0,RP3 ; main.c:837      ADD16 RP0,RP3
.org 0x4A2A
    PUSH16 RP0 ; main.c:838      PUSH16 RP0
.org 0x4A2C
    CALL 0x4642 ; main.c:839      CALL c_646563696D616C
.org 0x4A2F
    ADJSP +6 ; main.c:840      ADJSP +6
.org 0x4A31
    LDI16 RP0,0x0000 ; main.c:842      LDI16 RP0,0x0000
.org 0x4A35
    LDI R1,0x00 ; main.c:843      LDI R1,0
.org 0x4A38
    STXI [RP3+41],R0 ; main.c:844      STXI [RP3+41],R0
.org 0x4A3B
    LDXI R0,[RP3+41] ; main.c:846      LDXI R0,[RP3+41]
.org 0x4A3E
    LDI R1,0x00 ; main.c:847      LDI R1,0
.org 0x4A41
    LDI16 RP1,0x000A ; main.c:848      LDI16 RP1,0x000A
.org 0x4A45
    CMP16 RP0,RP1 ; main.c:849      CMP16 RP0,RP1
.org 0x4A47
    BLT +3 ; main.c:850      BLT +3
.org 0x4A49
    JMP 0x4BBA ; main.c:851      JMP L_91
.org 0x4A4C
    LDI16 RP0,0x001E ; main.c:852      LDI16 RP0,30
.org 0x4A50
    ADD16 RP0,RP3 ; main.c:853      ADD16 RP0,RP3
.org 0x4A52
    LDXI R2,[RP3+41] ; main.c:854      LDXI R2,[RP3+41]
.org 0x4A55
    LDI R3,0x00 ; main.c:855      LDI R3,0
.org 0x4A58
    ADD16 RP0,RP1 ; main.c:856      ADD16 RP0,RP1
.org 0x4A5A
    PUSH16 RP0 ; main.c:857      PUSH16 RP0
.org 0x4A5C
    MOV16 RP0,RP3 ; main.c:858      MOV16 RP0,RP3
.org 0x4A5E
    LDI16 RP1,0x002E ; main.c:859      LDI16 RP1,46
.org 0x4A62
    ADD16 RP1,RP3 ; main.c:860      ADD16 RP1,RP3
.org 0x4A64
    CALL 0x631E ; main.c:861      CALL __os_copy4
.org 0x4A67
    MOV16 RP0,RP1 ; main.c:862      MOV16 RP0,RP1
.org 0x4A69
    PUSH16 RP0 ; main.c:863      PUSH16 RP0
.org 0x4A6B
    LDI16 RP0,0x0004 ; main.c:864      LDI16 RP0,4
.org 0x4A6F
    ADD16 RP0,RP3 ; main.c:865      ADD16 RP0,RP3
.org 0x4A71
    LDI16 RP1,0x0032 ; main.c:866      LDI16 RP1,50
.org 0x4A75
    ADD16 RP1,RP3 ; main.c:867      ADD16 RP1,RP3
.org 0x4A77
    CALL 0x631E ; main.c:868      CALL __os_copy4
.org 0x4A7A
    MOV16 RP0,RP1 ; main.c:869      MOV16 RP0,RP1
.org 0x4A7C
    MOV16 RP1,RP0 ; main.c:870      MOV16 RP1,RP0
.org 0x4A7E
    POP16 RP0 ; main.c:871      POP16 RP0
.org 0x4A80
    PUSH16 RP3 ; main.c:872      PUSH16 RP3
.org 0x4A82
    LDXI16 RP2,[RP0+2] ; main.c:873      LDXI16 RP2,[RP0+2]
.org 0x4A85
    LDXI16 RP3,[RP1+2] ; main.c:874      LDXI16 RP3,[RP1+2]
.org 0x4A88
    CMP16 RP2,RP3 ; main.c:875      CMP16 RP2,RP3
.org 0x4A8A
    BLO +16 ; main.c:876      BLO L_96
.org 0x4A8C
    BNE +20 ; main.c:877      BNE L_97
.org 0x4A8E
    LDXI16 RP2,[RP0+0] ; main.c:878      LDXI16 RP2,[RP0+0]
.org 0x4A91
    LDXI16 RP3,[RP1+0] ; main.c:879      LDXI16 RP3,[RP1+0]
.org 0x4A94
    CMP16 RP2,RP3 ; main.c:880      CMP16 RP2,RP3
.org 0x4A96
    BLO +4 ; main.c:881      BLO L_96
.org 0x4A98
    BNE +8 ; main.c:882      BNE L_97
.org 0x4A9A
    JR +12 ; main.c:883      JR L_98
.org 0x4A9C
    LDI16 RP0,0x0000 ; main.c:885      LDI16 RP0,0
.org 0x4AA0
    JR +10 ; main.c:886      JR L_99
.org 0x4AA2
    LDI16 RP0,0x0000 ; main.c:888      LDI16 RP0,0
.org 0x4AA6
    JR +4 ; main.c:889      JR L_99
.org 0x4AA8
    LDI16 RP0,0x0001 ; main.c:891      LDI16 RP0,1
.org 0x4AAC
    POP16 RP3 ; main.c:893      POP16 RP3
.org 0x4AAE
    OR R0,R1 ; main.c:894      OR R0,R1
.org 0x4AB0
    BEQ +3 ; main.c:895      BEQ +3
.org 0x4AB2
    JMP 0x4B90 ; main.c:896      JMP L_94
.org 0x4AB5
    LDI16 RP0,0x002A ; main.c:897      LDI16 RP0,42
.org 0x4AB9
    ADD16 RP0,RP3 ; main.c:898      ADD16 RP0,RP3
.org 0x4ABB
    LDI16 RP1,0x0036 ; main.c:899      LDI16 RP1,54
.org 0x4ABF
    ADD16 RP1,RP3 ; main.c:900      ADD16 RP1,RP3
.org 0x4AC1
    CALL 0x631E ; main.c:901      CALL __os_copy4
.org 0x4AC4
    MOV16 RP0,RP1 ; main.c:902      MOV16 RP0,RP1
.org 0x4AC6
    LDI R4,0x00 ; main.c:903      LDI R4,0
.org 0x4AC9
    LDXI16 RP1,[RP0+0] ; main.c:904      LDXI16 RP1,[RP0+0]
.org 0x4ACC
    OR R4,R2 ; main.c:905      OR R4,R2
.org 0x4ACE
    OR R4,R3 ; main.c:906      OR R4,R3
.org 0x4AD0
    LDXI16 RP1,[RP0+2] ; main.c:907      LDXI16 RP1,[RP0+2]
.org 0x4AD3
    OR R4,R2 ; main.c:908      OR R4,R2
.org 0x4AD5
    OR R4,R3 ; main.c:909      OR R4,R3
.org 0x4AD7
    TEST R4,R4 ; main.c:910      TEST R4,R4
.org 0x4AD9
    LDI16 RP0,0x0000 ; main.c:911      LDI16 RP0,0
.org 0x4ADD
    BEQ +2 ; main.c:912      BEQ +2
.org 0x4ADF
    INC16 RP0 ; main.c:913      INC16 RP0
.org 0x4AE1
    OR R0,R1 ; main.c:914      OR R0,R1
.org 0x4AE3
    BNE +3 ; main.c:915      BNE +3
.org 0x4AE5
    JMP 0x4B80 ; main.c:916      JMP L_100
.org 0x4AE8
    MOV16 RP0,RP3 ; main.c:917      MOV16 RP0,RP3
.org 0x4AEA
    LDI16 RP1,0x003A ; main.c:918      LDI16 RP1,58
.org 0x4AEE
    ADD16 RP1,RP3 ; main.c:919      ADD16 RP1,RP3
.org 0x4AF0
    CALL 0x631E ; main.c:920      CALL __os_copy4
.org 0x4AF3
    MOV16 RP0,RP1 ; main.c:921      MOV16 RP0,RP1
.org 0x4AF5
    PUSH16 RP0 ; main.c:922      PUSH16 RP0
.org 0x4AF7
    LDI16 RP0,0x002A ; main.c:923      LDI16 RP0,42
.org 0x4AFB
    ADD16 RP0,RP3 ; main.c:924      ADD16 RP0,RP3
.org 0x4AFD
    LDI16 RP1,0x003E ; main.c:925      LDI16 RP1,62
.org 0x4B01
    ADD16 RP1,RP3 ; main.c:926      ADD16 RP1,RP3
.org 0x4B03
    CALL 0x631E ; main.c:927      CALL __os_copy4
.org 0x4B06
    MOV16 RP0,RP1 ; main.c:928      MOV16 RP0,RP1
.org 0x4B08
    PUSH16 RP0 ; main.c:929      PUSH16 RP0
.org 0x4B0A
    LDXI R0,[RP3+41] ; main.c:930      LDXI R0,[RP3+41]
.org 0x4B0D
    LDI R1,0x00 ; main.c:931      LDI R1,0
.org 0x4B10
    INC16 RP0 ; main.c:932      INC16 RP0
.org 0x4B12
    MOV16 RP2,RP0 ; main.c:933      MOV16 RP2,RP0
.org 0x4B14
    LDI16 RP0,0x0042 ; main.c:934      LDI16 RP0,66
.org 0x4B18
    ADD16 RP0,RP3 ; main.c:935      ADD16 RP0,RP3
.org 0x4B1A
    STX16 [RP0],RP2 ; main.c:936      STX16 [RP0],RP2
.org 0x4B1C
    LDI16 RP1,0x0000 ; main.c:937      LDI16 RP1,0
.org 0x4B20
    TEST R5,R5 ; main.c:938      TEST R5,R5
.org 0x4B22
    BPL +4 ; main.c:939      BPL +4
.org 0x4B24
    LDI16 RP1,0xFFFF ; main.c:940      LDI16 RP1,65535
.org 0x4B28
    STXI16 [RP0+2],RP1 ; main.c:941      STXI16 [RP0+2],RP1
.org 0x4B2B
    MOV16 RP1,RP0 ; main.c:942      MOV16 RP1,RP0
.org 0x4B2D
    POP16 RP0 ; main.c:943      POP16 RP0
.org 0x4B2F
    PUSH16 RP0 ; main.c:944      PUSH16 RP0
.org 0x4B31
    PUSH16 RP0 ; main.c:945      PUSH16 RP0
.org 0x4B33
    PUSH16 RP1 ; main.c:946      PUSH16 RP1
.org 0x4B35
    LDI16 RP0,0x0004 ; main.c:947      LDI16 RP0,4
.org 0x4B39
    PUSH16 RP0 ; main.c:948      PUSH16 RP0
.org 0x4B3B
    CALL 0x65D9 ; main.c:949      CALL c_5F5F61686E385F776D756C
.org 0x4B3E
    ADJSP +6 ; main.c:950      ADJSP +6
.org 0x4B40
    POP16 RP0 ; main.c:951      POP16 RP0
.org 0x4B42
    MOV16 RP1,RP0 ; main.c:952      MOV16 RP1,RP0
.org 0x4B44
    POP16 RP0 ; main.c:953      POP16 RP0
.org 0x4B46
    PUSH16 RP3 ; main.c:954      PUSH16 RP3
.org 0x4B48
    LDXI16 RP2,[RP0+2] ; main.c:955      LDXI16 RP2,[RP0+2]
.org 0x4B4B
    LDXI16 RP3,[RP1+2] ; main.c:956      LDXI16 RP3,[RP1+2]
.org 0x4B4E
    CMP16 RP2,RP3 ; main.c:957      CMP16 RP2,RP3
.org 0x4B50
    BLO +16 ; main.c:958      BLO L_102
.org 0x4B52
    BNE +20 ; main.c:959      BNE L_103
.org 0x4B54
    LDXI16 RP2,[RP0+0] ; main.c:960      LDXI16 RP2,[RP0+0]
.org 0x4B57
    LDXI16 RP3,[RP1+0] ; main.c:961      LDXI16 RP3,[RP1+0]
.org 0x4B5A
    CMP16 RP2,RP3 ; main.c:962      CMP16 RP2,RP3
.org 0x4B5C
    BLO +4 ; main.c:963      BLO L_102
.org 0x4B5E
    BNE +8 ; main.c:964      BNE L_103
.org 0x4B60
    JR +12 ; main.c:965      JR L_104
.org 0x4B62
    LDI16 RP0,0x0000 ; main.c:967      LDI16 RP0,0
.org 0x4B66
    JR +10 ; main.c:968      JR L_105
.org 0x4B68
    LDI16 RP0,0x0001 ; main.c:970      LDI16 RP0,1
.org 0x4B6C
    JR +4 ; main.c:971      JR L_105
.org 0x4B6E
    LDI16 RP0,0x0001 ; main.c:973      LDI16 RP0,1
.org 0x4B72
    POP16 RP3 ; main.c:975      POP16 RP3
.org 0x4B74
    OR R0,R1 ; main.c:976      OR R0,R1
.org 0x4B76
    LDI16 RP0,0x0000 ; main.c:977      LDI16 RP0,0
.org 0x4B7A
    BEQ +2 ; main.c:978      BEQ +2
.org 0x4B7C
    INC16 RP0 ; main.c:979      INC16 RP0
.org 0x4B7E
    JR +4 ; main.c:980      JR L_101
.org 0x4B80
    LDI16 RP0,0x0000 ; main.c:982      LDI16 RP0,0
.org 0x4B84
    OR R0,R1 ; main.c:984      OR R0,R1
.org 0x4B86
    LDI16 RP0,0x0000 ; main.c:985      LDI16 RP0,0
.org 0x4B8A
    BEQ +2 ; main.c:986      BEQ +2
.org 0x4B8C
    INC16 RP0 ; main.c:987      INC16 RP0
.org 0x4B8E
    JR +4 ; main.c:988      JR L_95
.org 0x4B90
    LDI16 RP0,0x0001 ; main.c:990      LDI16 RP0,1
.org 0x4B94
    OR R0,R1 ; main.c:992      OR R0,R1
.org 0x4B96
    BEQ +6 ; main.c:993      BEQ L_92
.org 0x4B98
    LDI16 RP0,0x0023 ; main.c:995      LDI16 RP0,0x0023
.org 0x4B9C
    JR +4 ; main.c:996      JR L_93
.org 0x4B9E
    LDI16 RP0,0x002D ; main.c:998      LDI16 RP0,0x002D
.org 0x4BA2
    LDI R1,0x00 ; main.c:1000      LDI R1,0
.org 0x4BA5
    POP16 RP1 ; main.c:1001      POP16 RP1
.org 0x4BA7
    STX [RP1],R0 ; main.c:1002      STX [RP1],R0
.org 0x4BA9
    LDXI R0,[RP3+41] ; main.c:1004      LDXI R0,[RP3+41]
.org 0x4BAC
    LDI R1,0x00 ; main.c:1005      LDI R1,0
.org 0x4BAF
    INC16 RP0 ; main.c:1006      INC16 RP0
.org 0x4BB1
    LDI R1,0x00 ; main.c:1007      LDI R1,0
.org 0x4BB4
    STXI [RP3+41],R0 ; main.c:1008      STXI [RP3+41],R0
.org 0x4BB7
    JMP 0x4A3B ; main.c:1009      JMP L_89
.org 0x4BBA
    LDI16 RP0,0x001E ; main.c:1012      LDI16 RP0,30
.org 0x4BBE
    ADD16 RP0,RP3 ; main.c:1013      ADD16 RP0,RP3
.org 0x4BC0
    LDI16 RP1,0x000A ; main.c:1014      LDI16 RP1,0x000A
.org 0x4BC4
    ADD16 RP0,RP1 ; main.c:1015      ADD16 RP0,RP1
.org 0x4BC6
    PUSH16 RP0 ; main.c:1016      PUSH16 RP0
.org 0x4BC8
    LDI16 RP0,0x0000 ; main.c:1017      LDI16 RP0,0x0000
.org 0x4BCC
    LDI R1,0x00 ; main.c:1018      LDI R1,0
.org 0x4BCF
    POP16 RP1 ; main.c:1019      POP16 RP1
.org 0x4BD1
    STX [RP1],R0 ; main.c:1020      STX [RP1],R0
.org 0x4BD3
    LDI16 RP0,0x0000 ; main.c:1022      LDI16 RP0,0x0000
.org 0x4BD7
    PUSH16 RP0 ; main.c:1023      PUSH16 RP0
.org 0x4BD9
    LDI16 RP0,0x001B ; main.c:1024      LDI16 RP0,0x001B
.org 0x4BDD
    PUSH16 RP0 ; main.c:1025      PUSH16 RP0
.org 0x4BDF
    LDI16 RP0,0x0001 ; main.c:1026      LDI16 RP0,0x0001
.org 0x4BE3
    PUSH16 RP0 ; main.c:1027      PUSH16 RP0
.org 0x4BE5
    LDI16 RP0,0x6354 ; main.c:1028      LDI16 RP0,str_1
.org 0x4BE9
    PUSH16 RP0 ; main.c:1029      PUSH16 RP0
.org 0x4BEB
    CALL 0x0F94 ; main.c:1030      CALL c_61686E385F746578745F7772697465
.org 0x4BEE
    ADJSP +8 ; main.c:1031      ADJSP +8
.org 0x4BF0
    LDI16 RP0,0x0006 ; main.c:1033      LDI16 RP0,0x0006
.org 0x4BF4
    PUSH16 RP0 ; main.c:1034      PUSH16 RP0
.org 0x4BF6
    LDI16 RP0,0x001B ; main.c:1035      LDI16 RP0,0x001B
.org 0x4BFA
    PUSH16 RP0 ; main.c:1036      PUSH16 RP0
.org 0x4BFC
    LDI16 RP0,0x0001 ; main.c:1037      LDI16 RP0,0x0001
.org 0x4C00
    PUSH16 RP0 ; main.c:1038      PUSH16 RP0
.org 0x4C02
    LDI16 RP0,0x0008 ; main.c:1039      LDI16 RP0,8
.org 0x4C06
    ADD16 RP0,RP3 ; main.c:1040      ADD16 RP0,RP3
.org 0x4C08
    PUSH16 RP0 ; main.c:1041      PUSH16 RP0
.org 0x4C0A
    CALL 0x0F94 ; main.c:1042      CALL c_61686E385F746578745F7772697465
.org 0x4C0D
    ADJSP +8 ; main.c:1043      ADJSP +8
.org 0x4C0F
    LDI16 RP0,0x0011 ; main.c:1044      LDI16 RP0,0x0011
.org 0x4C13
    PUSH16 RP0 ; main.c:1045      PUSH16 RP0
.org 0x4C15
    LDI16 RP0,0x001B ; main.c:1046      LDI16 RP0,0x001B
.org 0x4C19
    PUSH16 RP0 ; main.c:1047      PUSH16 RP0
.org 0x4C1B
    LDI16 RP0,0x0001 ; main.c:1048      LDI16 RP0,0x0001
.org 0x4C1F
    PUSH16 RP0 ; main.c:1049      PUSH16 RP0
.org 0x4C21
    LDI16 RP0,0x637D ; main.c:1050      LDI16 RP0,str_2
.org 0x4C25
    PUSH16 RP0 ; main.c:1051      PUSH16 RP0
.org 0x4C27
    CALL 0x0F94 ; main.c:1052      CALL c_61686E385F746578745F7772697465
.org 0x4C2A
    ADJSP +8 ; main.c:1053      ADJSP +8
.org 0x4C2C
    LDI16 RP0,0x0013 ; main.c:1054      LDI16 RP0,0x0013
.org 0x4C30
    PUSH16 RP0 ; main.c:1055      PUSH16 RP0
.org 0x4C32
    LDI16 RP0,0x001B ; main.c:1056      LDI16 RP0,0x001B
.org 0x4C36
    PUSH16 RP0 ; main.c:1057      PUSH16 RP0
.org 0x4C38
    LDI16 RP0,0x0001 ; main.c:1058      LDI16 RP0,0x0001
.org 0x4C3C
    PUSH16 RP0 ; main.c:1059      PUSH16 RP0
.org 0x4C3E
    LDI16 RP0,0x0013 ; main.c:1060      LDI16 RP0,19
.org 0x4C42
    ADD16 RP0,RP3 ; main.c:1061      ADD16 RP0,RP3
.org 0x4C44
    PUSH16 RP0 ; main.c:1062      PUSH16 RP0
.org 0x4C46
    CALL 0x0F94 ; main.c:1063      CALL c_61686E385F746578745F7772697465
.org 0x4C49
    ADJSP +8 ; main.c:1064      ADJSP +8
.org 0x4C4B
    LDI16 RP0,0x001E ; main.c:1065      LDI16 RP0,0x001E
.org 0x4C4F
    PUSH16 RP0 ; main.c:1066      PUSH16 RP0
.org 0x4C51
    LDI16 RP0,0x001B ; main.c:1067      LDI16 RP0,0x001B
.org 0x4C55
    PUSH16 RP0 ; main.c:1068      PUSH16 RP0
.org 0x4C57
    LDI16 RP0,0x0001 ; main.c:1069      LDI16 RP0,0x0001
.org 0x4C5B
    PUSH16 RP0 ; main.c:1070      PUSH16 RP0
.org 0x4C5D
    LDI16 RP0,0x001E ; main.c:1071      LDI16 RP0,30
.org 0x4C61
    ADD16 RP0,RP3 ; main.c:1072      ADD16 RP0,RP3
.org 0x4C63
    PUSH16 RP0 ; main.c:1073      PUSH16 RP0
.org 0x4C65
    CALL 0x0F94 ; main.c:1074      CALL c_61686E385F746578745F7772697465
.org 0x4C68
    ADJSP +8 ; main.c:1075      ADJSP +8
.org 0x4C6A
    LDI16 RP0,0x0000 ; main.c:1077      LDI16 RP0,0x0000
.org 0x4C6E
    PUSH16 RP0 ; main.c:1078      PUSH16 RP0
.org 0x4C70
    LDI16 RP0,0x001C ; main.c:1079      LDI16 RP0,0x001C
.org 0x4C74
    PUSH16 RP0 ; main.c:1080      PUSH16 RP0
.org 0x4C76
    LDI16 RP0,0x0002 ; main.c:1081      LDI16 RP0,0x0002
.org 0x4C7A
    PUSH16 RP0 ; main.c:1082      PUSH16 RP0
.org 0x4C7C
    LDI16 RP0,0x637F ; main.c:1083      LDI16 RP0,str_3
.org 0x4C80
    PUSH16 RP0 ; main.c:1084      PUSH16 RP0
.org 0x4C82
    CALL 0x0F94 ; main.c:1085      CALL c_61686E385F746578745F7772697465
.org 0x4C85
    ADJSP +8 ; main.c:1086      ADJSP +8
.org 0x4C87
    LDI16 RP0,0x0000 ; main.c:1088      LDI16 RP0,0
.org 0x4C8B
    LDI16 RP1,0x0046 ; main.c:1090      LDI16 RP1,70
.org 0x4C8F
    ADD16 RP3,RP1 ; main.c:1091      ADD16 RP3,RP1
.org 0x4C91
    RET ; main.c:1092      RET
.org 0x4C92
    LDI16 RP1,0x000E ; main.c:1096      LDI16 RP1,14
.org 0x4C96
    SUB16 RP3,RP1 ; main.c:1097      SUB16 RP3,RP1
.org 0x4C98
    LDI16 RP1,0xA000 ; main.c:1098      LDI16 RP1,0xA000
.org 0x4C9C
    CMP16 RP3,RP1 ; main.c:1099      CMP16 RP3,RP1
.org 0x4C9E
    BHS +3 ; main.c:1100      BHS +3
.org 0x4CA0
    JMP 0x62A5 ; main.c:1101      JMP __frame_fault
.org 0x4CA3
    LDS16 RP0,[SP+4] ; main.c:1102      LDS16 RP0,[SP+4]
.org 0x4CA6
    STXI16 [RP3+0],RP0 ; main.c:1103      STXI16 [RP3+0],RP0
.org 0x4CA9
    LDS16 RP0,[SP+2] ; main.c:1104      LDS16 RP0,[SP+2]
.org 0x4CAC
    STXI16 [RP3+2],RP0 ; main.c:1105      STXI16 [RP3+2],RP0
.org 0x4CAF
    LDI16 RP0,0x0000 ; main.c:1111      LDI16 RP0,0x0000
.org 0x4CB3
    PUSH16 RP0 ; main.c:1112      PUSH16 RP0
.org 0x4CB5
    LDI16 RP0,0x001C ; main.c:1113      LDI16 RP0,0x001C
.org 0x4CB9
    PUSH16 RP0 ; main.c:1114      PUSH16 RP0
.org 0x4CBB
    LDI16 RP0,0x0002 ; main.c:1115      LDI16 RP0,0x0002
.org 0x4CBF
    PUSH16 RP0 ; main.c:1116      PUSH16 RP0
.org 0x4CC1
    LDI16 RP0,0x632B ; main.c:1117      LDI16 RP0,str_0
.org 0x4CC5
    PUSH16 RP0 ; main.c:1118      PUSH16 RP0
.org 0x4CC7
    CALL 0x0F94 ; main.c:1119      CALL c_61686E385F746578745F7772697465
.org 0x4CCA
    ADJSP +8 ; main.c:1120      ADJSP +8
.org 0x4CCC
    LDI16 RP0,0x0000 ; main.c:1122      LDI16 RP0,0x0000
.org 0x4CD0
    PUSH16 RP0 ; main.c:1123      PUSH16 RP0
.org 0x4CD2
    LDI16 RP0,0x001C ; main.c:1124      LDI16 RP0,0x001C
.org 0x4CD6
    PUSH16 RP0 ; main.c:1125      PUSH16 RP0
.org 0x4CD8
    LDI16 RP0,0x0002 ; main.c:1126      LDI16 RP0,0x0002
.org 0x4CDC
    PUSH16 RP0 ; main.c:1127      PUSH16 RP0
.org 0x4CDE
    LDXI16 RP0,[RP3+0] ; main.c:1128      LDXI16 RP0,[RP3+0]
.org 0x4CE1
    PUSH16 RP0 ; main.c:1129      PUSH16 RP0
.org 0x4CE3
    CALL 0x0F94 ; main.c:1130      CALL c_61686E385F746578745F7772697465
.org 0x4CE6
    ADJSP +8 ; main.c:1131      ADJSP +8
.org 0x4CE8
    LDXI16 RP0,[RP3+2] ; main.c:1133      LDXI16 RP0,[RP3+2]
.org 0x4CEB
    OR R0,R1 ; main.c:1134      OR R0,R1
.org 0x4CED
    BNE +3 ; main.c:1135      BNE +3
.org 0x4CEF
    JMP 0x4DCB ; main.c:1136      JMP L_112
.org 0x4CF2
    LDI16 RP0,0x0000 ; main.c:1137      LDI16 RP0,0x0000
.org 0x4CF6
    LDI R1,0x00 ; main.c:1138      LDI R1,0
.org 0x4CF9
    STXI [RP3+9],R0 ; main.c:1139      STXI [RP3+9],R0
.org 0x4CFC
    LDXI R0,[RP3+9] ; main.c:1141      LDXI R0,[RP3+9]
.org 0x4CFF
    LDI R1,0x00 ; main.c:1142      LDI R1,0
.org 0x4D02
    LDI16 RP1,0x0004 ; main.c:1143      LDI16 RP1,0x0004
.org 0x4D06
    CMP16 RP0,RP1 ; main.c:1144      CMP16 RP0,RP1
.org 0x4D08
    BLT +3 ; main.c:1145      BLT +3
.org 0x4D0A
    JMP 0x4D93 ; main.c:1146      JMP L_118
.org 0x4D0D
    LDXI16 RP0,[RP3+2] ; main.c:1147      LDXI16 RP0,[RP3+2]
.org 0x4D10
    PUSH16 RP0 ; main.c:1148      PUSH16 RP0
.org 0x4D12
    LDI16 RP0,0x0003 ; main.c:1149      LDI16 RP0,0x0003
.org 0x4D16
    LDXI R2,[RP3+9] ; main.c:1150      LDXI R2,[RP3+9]
.org 0x4D19
    LDI R3,0x00 ; main.c:1151      LDI R3,0
.org 0x4D1C
    SUB16 RP0,RP1 ; main.c:1152      SUB16 RP0,RP1
.org 0x4D1E
    SHL R0 ; main.c:1153      SHL R0
.org 0x4D20
    RCL R1 ; main.c:1154      RCL R1
.org 0x4D22
    SHL R0 ; main.c:1155      SHL R0
.org 0x4D24
    RCL R1 ; main.c:1156      RCL R1
.org 0x4D26
    MOV16 RP1,RP0 ; main.c:1157      MOV16 RP1,RP0
.org 0x4D28
    POP16 RP0 ; main.c:1158      POP16 RP0
.org 0x4D2A
    ANDI R2,0x0F ; main.c:1159      ANDI R2,15
.org 0x4D2D
    BEQ +8 ; main.c:1160      BEQ L_121
.org 0x4D2F
    SHR R1 ; main.c:1162      SHR R1
.org 0x4D31
    RCR R0 ; main.c:1163      RCR R0
.org 0x4D33
    DEC R2 ; main.c:1164      DEC R2
.org 0x4D35
    BNE -8 ; main.c:1165      BNE L_120
.org 0x4D37
    ANDI R0,0x0F ; main.c:1167      ANDI R0,15
.org 0x4D3A
    LDI R1,0x00 ; main.c:1168      LDI R1,0
.org 0x4D3D
    LDI R1,0x00 ; main.c:1169      LDI R1,0
.org 0x4D40
    STXI [RP3+10],R0 ; main.c:1170      STXI [RP3+10],R0
.org 0x4D43
    LDI16 RP0,0x0004 ; main.c:1171      LDI16 RP0,4
.org 0x4D47
    ADD16 RP0,RP3 ; main.c:1172      ADD16 RP0,RP3
.org 0x4D49
    LDXI R2,[RP3+9] ; main.c:1173      LDXI R2,[RP3+9]
.org 0x4D4C
    LDI R3,0x00 ; main.c:1174      LDI R3,0
.org 0x4D4F
    ADD16 RP0,RP1 ; main.c:1175      ADD16 RP0,RP1
.org 0x4D51
    PUSH16 RP0 ; main.c:1176      PUSH16 RP0
.org 0x4D53
    LDXI R0,[RP3+10] ; main.c:1177      LDXI R0,[RP3+10]
.org 0x4D56
    LDI R1,0x00 ; main.c:1178      LDI R1,0
.org 0x4D59
    LDI16 RP1,0x000A ; main.c:1179      LDI16 RP1,0x000A
.org 0x4D5D
    CMP16 RP0,RP1 ; main.c:1180      CMP16 RP0,RP1
.org 0x4D5F
    BGE +14 ; main.c:1181      BGE L_122
.org 0x4D61
    LDI16 RP0,0x0030 ; main.c:1183      LDI16 RP0,0x0030
.org 0x4D65
    LDXI R2,[RP3+10] ; main.c:1184      LDXI R2,[RP3+10]
.org 0x4D68
    LDI R3,0x00 ; main.c:1185      LDI R3,0
.org 0x4D6B
    ADD16 RP0,RP1 ; main.c:1186      ADD16 RP0,RP1
.org 0x4D6D
    JR +12 ; main.c:1187      JR L_123
.org 0x4D6F
    LDI16 RP0,0x0037 ; main.c:1189      LDI16 RP0,0x0037
.org 0x4D73
    LDXI R2,[RP3+10] ; main.c:1190      LDXI R2,[RP3+10]
.org 0x4D76
    LDI R3,0x00 ; main.c:1191      LDI R3,0
.org 0x4D79
    ADD16 RP0,RP1 ; main.c:1192      ADD16 RP0,RP1
.org 0x4D7B
    LDI R1,0x00 ; main.c:1194      LDI R1,0
.org 0x4D7E
    POP16 RP1 ; main.c:1195      POP16 RP1
.org 0x4D80
    STX [RP1],R0 ; main.c:1196      STX [RP1],R0
.org 0x4D82
    LDXI R0,[RP3+9] ; main.c:1199      LDXI R0,[RP3+9]
.org 0x4D85
    LDI R1,0x00 ; main.c:1200      LDI R1,0
.org 0x4D88
    INC16 RP0 ; main.c:1201      INC16 RP0
.org 0x4D8A
    LDI R1,0x00 ; main.c:1202      LDI R1,0
.org 0x4D8D
    STXI [RP3+9],R0 ; main.c:1203      STXI [RP3+9],R0
.org 0x4D90
    JMP 0x4CFC ; main.c:1204      JMP L_116
.org 0x4D93
    LDI16 RP0,0x0004 ; main.c:1207      LDI16 RP0,4
.org 0x4D97
    ADD16 RP0,RP3 ; main.c:1208      ADD16 RP0,RP3
.org 0x4D99
    LDI16 RP1,0x0004 ; main.c:1209      LDI16 RP1,0x0004
.org 0x4D9D
    ADD16 RP0,RP1 ; main.c:1210      ADD16 RP0,RP1
.org 0x4D9F
    PUSH16 RP0 ; main.c:1211      PUSH16 RP0
.org 0x4DA1
    LDI16 RP0,0x0000 ; main.c:1212      LDI16 RP0,0x0000
.org 0x4DA5
    LDI R1,0x00 ; main.c:1213      LDI R1,0
.org 0x4DA8
    POP16 RP1 ; main.c:1214      POP16 RP1
.org 0x4DAA
    STX [RP1],R0 ; main.c:1215      STX [RP1],R0
.org 0x4DAC
    LDI16 RP0,0x0023 ; main.c:1216      LDI16 RP0,0x0023
.org 0x4DB0
    PUSH16 RP0 ; main.c:1217      PUSH16 RP0
.org 0x4DB2
    LDI16 RP0,0x001C ; main.c:1218      LDI16 RP0,0x001C
.org 0x4DB6
    PUSH16 RP0 ; main.c:1219      PUSH16 RP0
.org 0x4DB8
    LDI16 RP0,0x0002 ; main.c:1220      LDI16 RP0,0x0002
.org 0x4DBC
    PUSH16 RP0 ; main.c:1221      PUSH16 RP0
.org 0x4DBE
    LDI16 RP0,0x0004 ; main.c:1222      LDI16 RP0,4
.org 0x4DC2
    ADD16 RP0,RP3 ; main.c:1223      ADD16 RP0,RP3
.org 0x4DC4
    PUSH16 RP0 ; main.c:1224      PUSH16 RP0
.org 0x4DC6
    CALL 0x0F94 ; main.c:1225      CALL c_61686E385F746578745F7772697465
.org 0x4DC9
    ADJSP +8 ; main.c:1226      ADJSP +8
.org 0x4DCB
    LDI16 RP0,0x0000 ; main.c:1230      LDI16 RP0,0
.org 0x4DCF
    LDI16 RP1,0x000E ; main.c:1232      LDI16 RP1,14
.org 0x4DD3
    ADD16 RP3,RP1 ; main.c:1233      ADD16 RP3,RP1
.org 0x4DD5
    RET ; main.c:1234      RET
.org 0x4DD6
    LDI16 RP1,0x000E ; main.c:1238      LDI16 RP1,14
.org 0x4DDA
    SUB16 RP3,RP1 ; main.c:1239      SUB16 RP3,RP1
.org 0x4DDC
    LDI16 RP1,0xA000 ; main.c:1240      LDI16 RP1,0xA000
.org 0x4DE0
    CMP16 RP3,RP1 ; main.c:1241      CMP16 RP3,RP1
.org 0x4DE2
    BHS +3 ; main.c:1242      BHS +3
.org 0x4DE4
    JMP 0x62A5 ; main.c:1243      JMP __frame_fault
.org 0x4DE7
    LDI16 RP0,0x0000 ; main.c:1246      LDI16 RP0,0x0000
.org 0x4DEB
    PUSH16 RP0 ; main.c:1247      PUSH16 RP0
.org 0x4DED
    LDI16 RP0,0x0000 ; main.c:1248      LDI16 RP0,0x0000
.org 0x4DF1
    PUSH16 RP0 ; main.c:1249      PUSH16 RP0
.org 0x4DF3
    LDI16 RP0,0x0001 ; main.c:1250      LDI16 RP0,0x0001
.org 0x4DF7
    PUSH16 RP0 ; main.c:1251      PUSH16 RP0
.org 0x4DF9
    LDI16 RP0,0x63A8 ; main.c:1252      LDI16 RP0,str_4
.org 0x4DFD
    PUSH16 RP0 ; main.c:1253      PUSH16 RP0
.org 0x4DFF
    CALL 0x0F94 ; main.c:1254      CALL c_61686E385F746578745F7772697465
.org 0x4E02
    ADJSP +8 ; main.c:1255      ADJSP +8
.org 0x4E04
    LDI16 RP0,0x0000 ; main.c:1257      LDI16 RP0,0x0000
.org 0x4E08
    LDI R1,0x00 ; main.c:1258      LDI R1,0
.org 0x4E0B
    PUSH16 RP0 ; main.c:1259      PUSH16 RP0
.org 0x4E0D
    CALL 0x54EA ; main.c:1260      CALL fn_frame_89
.org 0x4E10
    ADJSP +2 ; main.c:1261      ADJSP +2
.org 0x4E12
    LDI16 RP0,0x0014 ; main.c:1262      LDI16 RP0,0x0014
.org 0x4E16
    LDI R1,0x00 ; main.c:1263      LDI R1,0
.org 0x4E19
    PUSH16 RP0 ; main.c:1264      PUSH16 RP0
.org 0x4E1B
    CALL 0x54EA ; main.c:1265      CALL fn_frame_89
.org 0x4E1E
    ADJSP +2 ; main.c:1266      ADJSP +2
.org 0x4E20
    LDI16 RP0,0x0000 ; main.c:1268      LDI16 RP0,0x0000
.org 0x4E24
    PUSH16 RP0 ; main.c:1269      PUSH16 RP0
.org 0x4E26
    LDI16 RP0,0x001B ; main.c:1270      LDI16 RP0,0x001B
.org 0x4E2A
    PUSH16 RP0 ; main.c:1271      PUSH16 RP0
.org 0x4E2C
    LDI16 RP0,0x0000 ; main.c:1272      LDI16 RP0,0x0000
.org 0x4E30
    PUSH16 RP0 ; main.c:1273      PUSH16 RP0
.org 0x4E32
    LDI16 RP0,0x63D1 ; main.c:1274      LDI16 RP0,str_5
.org 0x4E36
    PUSH16 RP0 ; main.c:1275      PUSH16 RP0
.org 0x4E38
    CALL 0x0F94 ; main.c:1276      CALL c_61686E385F746578745F7772697465
.org 0x4E3B
    ADJSP +8 ; main.c:1277      ADJSP +8
.org 0x4E3D
    LDI16 RP0,0x0000 ; main.c:1279      LDI16 RP0,0x0000
.org 0x4E41
    PUSH16 RP0 ; main.c:1280      PUSH16 RP0
.org 0x4E43
    LDI16 RP0,0x001D ; main.c:1281      LDI16 RP0,0x001D
.org 0x4E47
    PUSH16 RP0 ; main.c:1282      PUSH16 RP0
.org 0x4E49
    LDI16 RP0,0x0001 ; main.c:1283      LDI16 RP0,0x0001
.org 0x4E4D
    PUSH16 RP0 ; main.c:1284      PUSH16 RP0
.org 0x4E4F
    LDI16 RP0,0x63FA ; main.c:1285      LDI16 RP0,str_6
.org 0x4E53
    PUSH16 RP0 ; main.c:1286      PUSH16 RP0
.org 0x4E55
    CALL 0x0F94 ; main.c:1287      CALL c_61686E385F746578745F7772697465
.org 0x4E58
    ADJSP +8 ; main.c:1288      ADJSP +8
.org 0x4E5A
    LDI16 RP0,0x0000 ; main.c:1290      LDI16 RP0,0
.org 0x4E5E
    LDI16 RP1,0x000E ; main.c:1292      LDI16 RP1,14
.org 0x4E62
    ADD16 RP3,RP1 ; main.c:1293      ADD16 RP3,RP1
.org 0x4E64
    RET ; main.c:1294      RET
.org 0x4E65
    LDI16 RP1,0x0008 ; main.c:1298      LDI16 RP1,8
.org 0x4E69
    SUB16 RP3,RP1 ; main.c:1299      SUB16 RP3,RP1
.org 0x4E6B
    LDI16 RP1,0xA000 ; main.c:1300      LDI16 RP1,0xA000
.org 0x4E6F
    CMP16 RP3,RP1 ; main.c:1301      CMP16 RP3,RP1
.org 0x4E71
    BHS +3 ; main.c:1302      BHS +3
.org 0x4E73
    JMP 0x62A5 ; main.c:1303      JMP __frame_fault
.org 0x4E76
    LDS16 RP0,[SP+2] ; main.c:1304      LDS16 RP0,[SP+2]
.org 0x4E79
    STXI16 [RP3+0],RP0 ; main.c:1305      STXI16 [RP3+0],RP0
.org 0x4E7C
    LDI16 RP0,0xF104 ; main.c:1307      LDI16 RP0,0xF104
.org 0x4E80
    PUSH16 RP0 ; main.c:1308      PUSH16 RP0
.org 0x4E82
    LDXI16 RP0,[RP3+0] ; main.c:1309      LDXI16 RP0,[RP3+0]
.org 0x4E85
    LDI R1,0x00 ; main.c:1310      LDI R1,0
.org 0x4E88
    LDI R1,0x00 ; main.c:1311      LDI R1,0
.org 0x4E8B
    POP16 RP1 ; main.c:1312      POP16 RP1
.org 0x4E8D
    STX [RP1],R0 ; main.c:1313      STX [RP1],R0
.org 0x4E8F
    LDI16 RP0,0xF105 ; main.c:1314      LDI16 RP0,0xF105
.org 0x4E93
    PUSH16 RP0 ; main.c:1315      PUSH16 RP0
.org 0x4E95
    LDXI16 RP0,[RP3+0] ; main.c:1316      LDXI16 RP0,[RP3+0]
.org 0x4E98
    MOV R0,R1 ; main.c:1317      MOV R0,R1
.org 0x4E9A
    LDI R1,0x00 ; main.c:1318      LDI R1,0
.org 0x4E9D
    LDI R1,0x00 ; main.c:1319      LDI R1,0
.org 0x4EA0
    LDI R1,0x00 ; main.c:1320      LDI R1,0
.org 0x4EA3
    POP16 RP1 ; main.c:1321      POP16 RP1
.org 0x4EA5
    STX [RP1],R0 ; main.c:1322      STX [RP1],R0
.org 0x4EA7
    LDI16 RP0,0x0000 ; main.c:1324      LDI16 RP0,0
.org 0x4EAB
    LDI16 RP1,0x0008 ; main.c:1326      LDI16 RP1,8
.org 0x4EAF
    ADD16 RP3,RP1 ; main.c:1327      ADD16 RP3,RP1
.org 0x4EB1
    RET ; main.c:1328      RET
.org 0x4EB2
    LDI16 RP1,0x0008 ; main.c:1332      LDI16 RP1,8
.org 0x4EB6
    SUB16 RP3,RP1 ; main.c:1333      SUB16 RP3,RP1
.org 0x4EB8
    LDI16 RP1,0xA000 ; main.c:1334      LDI16 RP1,0xA000
.org 0x4EBC
    CMP16 RP3,RP1 ; main.c:1335      CMP16 RP3,RP1
.org 0x4EBE
    BHS +3 ; main.c:1336      BHS +3
.org 0x4EC0
    JMP 0x62A5 ; main.c:1337      JMP __frame_fault
.org 0x4EC3
    LDS16 RP0,[SP+6] ; main.c:1338      LDS16 RP0,[SP+6]
.org 0x4EC6
    STXI [RP3+0],R0 ; main.c:1339      STXI [RP3+0],R0
.org 0x4EC9
    LDS16 RP0,[SP+4] ; main.c:1340      LDS16 RP0,[SP+4]
.org 0x4ECC
    STXI [RP3+1],R0 ; main.c:1341      STXI [RP3+1],R0
.org 0x4ECF
    LDS16 RP0,[SP+2] ; main.c:1342      LDS16 RP0,[SP+2]
.org 0x4ED2
    STXI16 [RP3+2],RP0 ; main.c:1343      STXI16 [RP3+2],RP0
.org 0x4ED5
    LDXI R0,[RP3+0] ; main.c:1346      LDXI R0,[RP3+0]
.org 0x4ED8
    LDI R1,0x00 ; main.c:1347      LDI R1,0
.org 0x4EDB
    LDI R2,0x05 ; main.c:1348      LDI R2,5
.org 0x4EDE
    SHL R0 ; main.c:1350      SHL R0
.org 0x4EE0
    RCL R1 ; main.c:1351      RCL R1
.org 0x4EE2
    DEC R2 ; main.c:1352      DEC R2
.org 0x4EE4
    BNE -8 ; main.c:1353      BNE L_133
.org 0x4EE6
    PUSH16 RP0 ; main.c:1354      PUSH16 RP0
.org 0x4EE8
    LDXI R0,[RP3+1] ; main.c:1355      LDXI R0,[RP3+1]
.org 0x4EEB
    LDI R1,0x00 ; main.c:1356      LDI R1,0
.org 0x4EEE
    SHL R0 ; main.c:1357      SHL R0
.org 0x4EF0
    RCL R1 ; main.c:1358      RCL R1
.org 0x4EF2
    MOV16 RP1,RP0 ; main.c:1359      MOV16 RP1,RP0
.org 0x4EF4
    POP16 RP0 ; main.c:1360      POP16 RP0
.org 0x4EF6
    ADD16 RP0,RP1 ; main.c:1361      ADD16 RP0,RP1
.org 0x4EF8
    STXI16 [RP3+4],RP0 ; main.c:1362      STXI16 [RP3+4],RP0
.org 0x4EFB
    LDI16 RP0,0xF110 ; main.c:1365      LDI16 RP0,0xF110
.org 0x4EFF
    PUSH16 RP0 ; main.c:1366      PUSH16 RP0
.org 0x4F01
    LDXI16 RP0,[RP3+4] ; main.c:1367      LDXI16 RP0,[RP3+4]
.org 0x4F04
    LDI R1,0x00 ; main.c:1368      LDI R1,0
.org 0x4F07
    LDI R1,0x00 ; main.c:1369      LDI R1,0
.org 0x4F0A
    POP16 RP1 ; main.c:1370      POP16 RP1
.org 0x4F0C
    STX [RP1],R0 ; main.c:1371      STX [RP1],R0
.org 0x4F0E
    LDI16 RP0,0xF111 ; main.c:1372      LDI16 RP0,0xF111
.org 0x4F12
    PUSH16 RP0 ; main.c:1373      PUSH16 RP0
.org 0x4F14
    LDXI16 RP0,[RP3+4] ; main.c:1374      LDXI16 RP0,[RP3+4]
.org 0x4F17
    MOV R0,R1 ; main.c:1375      MOV R0,R1
.org 0x4F19
    LDI R1,0x00 ; main.c:1376      LDI R1,0
.org 0x4F1C
    LDI R1,0x00 ; main.c:1377      LDI R1,0
.org 0x4F1F
    LDI R1,0x00 ; main.c:1378      LDI R1,0
.org 0x4F22
    POP16 RP1 ; main.c:1379      POP16 RP1
.org 0x4F24
    STX [RP1],R0 ; main.c:1380      STX [RP1],R0
.org 0x4F26
    LDI16 RP0,0xF112 ; main.c:1382      LDI16 RP0,0xF112
.org 0x4F2A
    PUSH16 RP0 ; main.c:1383      PUSH16 RP0
.org 0x4F2C
    LDXI16 RP0,[RP3+2] ; main.c:1384      LDXI16 RP0,[RP3+2]
.org 0x4F2F
    LDI R1,0x00 ; main.c:1385      LDI R1,0
.org 0x4F32
    LDI R1,0x00 ; main.c:1386      LDI R1,0
.org 0x4F35
    POP16 RP1 ; main.c:1387      POP16 RP1
.org 0x4F37
    STX [RP1],R0 ; main.c:1388      STX [RP1],R0
.org 0x4F39
    LDI16 RP0,0xF112 ; main.c:1389      LDI16 RP0,0xF112
.org 0x4F3D
    PUSH16 RP0 ; main.c:1390      PUSH16 RP0
.org 0x4F3F
    LDXI16 RP0,[RP3+2] ; main.c:1391      LDXI16 RP0,[RP3+2]
.org 0x4F42
    MOV R0,R1 ; main.c:1392      MOV R0,R1
.org 0x4F44
    LDI R1,0x00 ; main.c:1393      LDI R1,0
.org 0x4F47
    LDI R1,0x00 ; main.c:1394      LDI R1,0
.org 0x4F4A
    LDI R1,0x00 ; main.c:1395      LDI R1,0
.org 0x4F4D
    POP16 RP1 ; main.c:1396      POP16 RP1
.org 0x4F4F
    STX [RP1],R0 ; main.c:1397      STX [RP1],R0
.org 0x4F51
    LDI16 RP0,0x0000 ; main.c:1399      LDI16 RP0,0
.org 0x4F55
    LDI16 RP1,0x0008 ; main.c:1401      LDI16 RP1,8
.org 0x4F59
    ADD16 RP3,RP1 ; main.c:1402      ADD16 RP3,RP1
.org 0x4F5B
    RET ; main.c:1403      RET
.org 0x4F5C
    LDI16 RP1,0x0008 ; main.c:1407      LDI16 RP1,8
.org 0x4F60
    SUB16 RP3,RP1 ; main.c:1408      SUB16 RP3,RP1
.org 0x4F62
    LDI16 RP1,0xA000 ; main.c:1409      LDI16 RP1,0xA000
.org 0x4F66
    CMP16 RP3,RP1 ; main.c:1410      CMP16 RP3,RP1
.org 0x4F68
    BHS +3 ; main.c:1411      BHS +3
.org 0x4F6A
    JMP 0x62A5 ; main.c:1412      JMP __frame_fault
.org 0x4F6D
    LDS16 RP0,[SP+6] ; main.c:1413      LDS16 RP0,[SP+6]
.org 0x4F70
    STXI [RP3+0],R0 ; main.c:1414      STXI [RP3+0],R0
.org 0x4F73
    LDS16 RP0,[SP+4] ; main.c:1415      LDS16 RP0,[SP+4]
.org 0x4F76
    STXI [RP3+1],R0 ; main.c:1416      STXI [RP3+1],R0
.org 0x4F79
    LDS16 RP0,[SP+2] ; main.c:1417      LDS16 RP0,[SP+2]
.org 0x4F7C
    STXI [RP3+2],R0 ; main.c:1418      STXI [RP3+2],R0
.org 0x4F7F
    LDI16 RP0,0xD600 ; main.c:1421      LDI16 RP0,0xD600
.org 0x4F83
    PUSH16 RP0 ; main.c:1422      PUSH16 RP0
.org 0x4F85
    LDXI R0,[RP3+1] ; main.c:1423      LDXI R0,[RP3+1]
.org 0x4F88
    LDI R1,0x00 ; main.c:1424      LDI R1,0
.org 0x4F8B
    LDI R2,0x07 ; main.c:1425      LDI R2,7
.org 0x4F8E
    SHL R0 ; main.c:1427      SHL R0
.org 0x4F90
    RCL R1 ; main.c:1428      RCL R1
.org 0x4F92
    DEC R2 ; main.c:1429      DEC R2
.org 0x4F94
    BNE -8 ; main.c:1430      BNE L_138
.org 0x4F96
    MOV16 RP1,RP0 ; main.c:1431      MOV16 RP1,RP0
.org 0x4F98
    POP16 RP0 ; main.c:1432      POP16 RP0
.org 0x4F9A
    ADD16 RP0,RP1 ; main.c:1433      ADD16 RP0,RP1
.org 0x4F9C
    PUSH16 RP0 ; main.c:1434      PUSH16 RP0
.org 0x4F9E
    LDXI R0,[RP3+0] ; main.c:1435      LDXI R0,[RP3+0]
.org 0x4FA1
    LDI R1,0x00 ; main.c:1436      LDI R1,0
.org 0x4FA4
    SHL R0 ; main.c:1437      SHL R0
.org 0x4FA6
    RCL R1 ; main.c:1438      RCL R1
.org 0x4FA8
    MOV16 RP1,RP0 ; main.c:1439      MOV16 RP1,RP0
.org 0x4FAA
    POP16 RP0 ; main.c:1440      POP16 RP0
.org 0x4FAC
    ADD16 RP0,RP1 ; main.c:1441      ADD16 RP0,RP1
.org 0x4FAE
    PUSH16 RP0 ; main.c:1442      PUSH16 RP0
.org 0x4FB0
    CALL 0x4E65 ; main.c:1443      CALL fn_vaddr_85
.org 0x4FB3
    ADJSP +2 ; main.c:1444      ADJSP +2
.org 0x4FB5
    LDI16 RP0,0xF106 ; main.c:1446      LDI16 RP0,0xF106
.org 0x4FB9
    PUSH16 RP0 ; main.c:1447      PUSH16 RP0
.org 0x4FBB
    LDXI R0,[RP3+2] ; main.c:1448      LDXI R0,[RP3+2]
.org 0x4FBE
    LDI R1,0x00 ; main.c:1449      LDI R1,0
.org 0x4FC1
    LDI R1,0x00 ; main.c:1450      LDI R1,0
.org 0x4FC4
    POP16 RP1 ; main.c:1451      POP16 RP1
.org 0x4FC6
    STX [RP1],R0 ; main.c:1452      STX [RP1],R0
.org 0x4FC8
    LDI16 RP0,0xF106 ; main.c:1453      LDI16 RP0,0xF106
.org 0x4FCC
    PUSH16 RP0 ; main.c:1454      PUSH16 RP0
.org 0x4FCE
    LDI16 RP0,0x0007 ; main.c:1455      LDI16 RP0,0x0007
.org 0x4FD2
    LDI R1,0x00 ; main.c:1456      LDI R1,0
.org 0x4FD5
    POP16 RP1 ; main.c:1457      POP16 RP1
.org 0x4FD7
    STX [RP1],R0 ; main.c:1458      STX [RP1],R0
.org 0x4FD9
    LDI16 RP0,0x0000 ; main.c:1460      LDI16 RP0,0
.org 0x4FDD
    LDI16 RP1,0x0008 ; main.c:1462      LDI16 RP1,8
.org 0x4FE1
    ADD16 RP3,RP1 ; main.c:1463      ADD16 RP3,RP1
.org 0x4FE3
    RET ; main.c:1464      RET
.org 0x4FE4
    LDI16 RP1,0x000C ; main.c:1468      LDI16 RP1,12
.org 0x4FE8
    SUB16 RP3,RP1 ; main.c:1469      SUB16 RP3,RP1
.org 0x4FEA
    LDI16 RP1,0xA000 ; main.c:1470      LDI16 RP1,0xA000
.org 0x4FEE
    CMP16 RP3,RP1 ; main.c:1471      CMP16 RP3,RP1
.org 0x4FF0
    BHS +3 ; main.c:1472      BHS +3
.org 0x4FF2
    JMP 0x62A5 ; main.c:1473      JMP __frame_fault
.org 0x4FF5
    LDI16 RP0,0x0000 ; main.c:1481      LDI16 RP0,0x0000
.org 0x4FF9
    LDI R1,0x00 ; main.c:1482      LDI R1,0
.org 0x4FFC
    PUSH16 RP0 ; main.c:1483      PUSH16 RP0
.org 0x4FFE
    LDI16 RP0,0x0000 ; main.c:1484      LDI16 RP0,0x0000
.org 0x5002
    LDI R1,0x00 ; main.c:1485      LDI R1,0
.org 0x5005
    PUSH16 RP0 ; main.c:1486      PUSH16 RP0
.org 0x5007
    LDI16 RP0,0x0008 ; main.c:1487      LDI16 RP0,0x0008
.org 0x500B
    PUSH16 RP0 ; main.c:1488      PUSH16 RP0
.org 0x500D
    CALL 0x4EB2 ; main.c:1489      CALL fn_color_86
.org 0x5010
    ADJSP +6 ; main.c:1490      ADJSP +6
.org 0x5012
    LDI16 RP0,0x0000 ; main.c:1491      LDI16 RP0,0x0000
.org 0x5016
    LDI R1,0x00 ; main.c:1492      LDI R1,0
.org 0x5019
    PUSH16 RP0 ; main.c:1493      PUSH16 RP0
.org 0x501B
    LDI16 RP0,0x0001 ; main.c:1494      LDI16 RP0,0x0001
.org 0x501F
    LDI R1,0x00 ; main.c:1495      LDI R1,0
.org 0x5022
    PUSH16 RP0 ; main.c:1496      PUSH16 RP0
.org 0x5024
    LDI16 RP0,0x0FFF ; main.c:1497      LDI16 RP0,0x0FFF
.org 0x5028
    PUSH16 RP0 ; main.c:1498      PUSH16 RP0
.org 0x502A
    CALL 0x4EB2 ; main.c:1499      CALL fn_color_86
.org 0x502D
    ADJSP +6 ; main.c:1500      ADJSP +6
.org 0x502F
    LDI16 RP0,0x0001 ; main.c:1502      LDI16 RP0,0x0001
.org 0x5033
    LDI R1,0x00 ; main.c:1503      LDI R1,0
.org 0x5036
    PUSH16 RP0 ; main.c:1504      PUSH16 RP0
.org 0x5038
    LDI16 RP0,0x0000 ; main.c:1505      LDI16 RP0,0x0000
.org 0x503C
    LDI R1,0x00 ; main.c:1506      LDI R1,0
.org 0x503F
    PUSH16 RP0 ; main.c:1507      PUSH16 RP0
.org 0x5041
    LDI16 RP0,0x00AA ; main.c:1508      LDI16 RP0,0x00AA
.org 0x5045
    PUSH16 RP0 ; main.c:1509      PUSH16 RP0
.org 0x5047
    CALL 0x4EB2 ; main.c:1510      CALL fn_color_86
.org 0x504A
    ADJSP +6 ; main.c:1511      ADJSP +6
.org 0x504C
    LDI16 RP0,0x0001 ; main.c:1512      LDI16 RP0,0x0001
.org 0x5050
    LDI R1,0x00 ; main.c:1513      LDI R1,0
.org 0x5053
    PUSH16 RP0 ; main.c:1514      PUSH16 RP0
.org 0x5055
    LDI16 RP0,0x0001 ; main.c:1515      LDI16 RP0,0x0001
.org 0x5059
    LDI R1,0x00 ; main.c:1516      LDI R1,0
.org 0x505C
    PUSH16 RP0 ; main.c:1517      PUSH16 RP0
.org 0x505E
    LDI16 RP0,0x0000 ; main.c:1518      LDI16 RP0,0x0000
.org 0x5062
    PUSH16 RP0 ; main.c:1519      PUSH16 RP0
.org 0x5064
    CALL 0x4EB2 ; main.c:1520      CALL fn_color_86
.org 0x5067
    ADJSP +6 ; main.c:1521      ADJSP +6
.org 0x5069
    LDI16 RP0,0x0002 ; main.c:1523      LDI16 RP0,0x0002
.org 0x506D
    LDI R1,0x00 ; main.c:1524      LDI R1,0
.org 0x5070
    PUSH16 RP0 ; main.c:1525      PUSH16 RP0
.org 0x5072
    LDI16 RP0,0x0000 ; main.c:1526      LDI16 RP0,0x0000
.org 0x5076
    LDI R1,0x00 ; main.c:1527      LDI R1,0
.org 0x5079
    PUSH16 RP0 ; main.c:1528      PUSH16 RP0
.org 0x507B
    LDI16 RP0,0x0008 ; main.c:1529      LDI16 RP0,0x0008
.org 0x507F
    PUSH16 RP0 ; main.c:1530      PUSH16 RP0
.org 0x5081
    CALL 0x4EB2 ; main.c:1531      CALL fn_color_86
.org 0x5084
    ADJSP +6 ; main.c:1532      ADJSP +6
.org 0x5086
    LDI16 RP0,0x0002 ; main.c:1533      LDI16 RP0,0x0002
.org 0x508A
    LDI R1,0x00 ; main.c:1534      LDI R1,0
.org 0x508D
    PUSH16 RP0 ; main.c:1535      PUSH16 RP0
.org 0x508F
    LDI16 RP0,0x0001 ; main.c:1536      LDI16 RP0,0x0001
.org 0x5093
    LDI R1,0x00 ; main.c:1537      LDI R1,0
.org 0x5096
    PUSH16 RP0 ; main.c:1538      PUSH16 RP0
.org 0x5098
    LDI16 RP0,0x0FF5 ; main.c:1539      LDI16 RP0,0x0FF5
.org 0x509C
    PUSH16 RP0 ; main.c:1540      PUSH16 RP0
.org 0x509E
    CALL 0x4EB2 ; main.c:1541      CALL fn_color_86
.org 0x50A1
    ADJSP +6 ; main.c:1542      ADJSP +6
.org 0x50A3
    LDI16 RP0,0x0003 ; main.c:1544      LDI16 RP0,0x0003
.org 0x50A7
    LDI R1,0x00 ; main.c:1545      LDI R1,0
.org 0x50AA
    PUSH16 RP0 ; main.c:1546      PUSH16 RP0
.org 0x50AC
    LDI16 RP0,0x0000 ; main.c:1547      LDI16 RP0,0x0000
.org 0x50B0
    LDI R1,0x00 ; main.c:1548      LDI R1,0
.org 0x50B3
    PUSH16 RP0 ; main.c:1549      PUSH16 RP0
.org 0x50B5
    LDI16 RP0,0x0008 ; main.c:1550      LDI16 RP0,0x0008
.org 0x50B9
    PUSH16 RP0 ; main.c:1551      PUSH16 RP0
.org 0x50BB
    CALL 0x4EB2 ; main.c:1552      CALL fn_color_86
.org 0x50BE
    ADJSP +6 ; main.c:1553      ADJSP +6
.org 0x50C0
    LDI16 RP0,0x0003 ; main.c:1554      LDI16 RP0,0x0003
.org 0x50C4
    LDI R1,0x00 ; main.c:1555      LDI R1,0
.org 0x50C7
    PUSH16 RP0 ; main.c:1556      PUSH16 RP0
.org 0x50C9
    LDI16 RP0,0x0001 ; main.c:1557      LDI16 RP0,0x0001
.org 0x50CD
    LDI R1,0x00 ; main.c:1558      LDI R1,0
.org 0x50D0
    PUSH16 RP0 ; main.c:1559      PUSH16 RP0
.org 0x50D2
    LDI16 RP0,0x05FF ; main.c:1560      LDI16 RP0,0x05FF
.org 0x50D6
    PUSH16 RP0 ; main.c:1561      PUSH16 RP0
.org 0x50D8
    CALL 0x4EB2 ; main.c:1562      CALL fn_color_86
.org 0x50DB
    ADJSP +6 ; main.c:1563      ADJSP +6
.org 0x50DD
    LDI16 RP0,0xF107 ; main.c:1565      LDI16 RP0,0xF107
.org 0x50E1
    PUSH16 RP0 ; main.c:1566      PUSH16 RP0
.org 0x50E3
    LDI16 RP0,0x0001 ; main.c:1567      LDI16 RP0,0x0001
.org 0x50E7
    LDI R1,0x00 ; main.c:1568      LDI R1,0
.org 0x50EA
    POP16 RP1 ; main.c:1569      POP16 RP1
.org 0x50EC
    STX [RP1],R0 ; main.c:1570      STX [RP1],R0
.org 0x50EE
    LDI16 RP0,0xB600 ; main.c:1571      LDI16 RP0,0xB600
.org 0x50F2
    PUSH16 RP0 ; main.c:1572      PUSH16 RP0
.org 0x50F4
    CALL 0x4E65 ; main.c:1573      CALL fn_vaddr_85
.org 0x50F7
    ADJSP +2 ; main.c:1574      ADJSP +2
.org 0x50F9
    LDI16 RP0,0x0000 ; main.c:1576      LDI16 RP0,0x0000
.org 0x50FD
    LDI R1,0x00 ; main.c:1577      LDI R1,0
.org 0x5100
    STXI [RP3+0],R0 ; main.c:1578      STXI [RP3+0],R0
.org 0x5103
    LDXI R0,[RP3+0] ; main.c:1580      LDXI R0,[RP3+0]
.org 0x5106
    LDI R1,0x00 ; main.c:1581      LDI R1,0
.org 0x5109
    LDI16 RP1,0x0006 ; main.c:1582      LDI16 RP1,0x0006
.org 0x510D
    CMP16 RP0,RP1 ; main.c:1583      CMP16 RP0,RP1
.org 0x510F
    BLT +3 ; main.c:1584      BLT +3
.org 0x5111
    JMP 0x54DF ; main.c:1585      JMP L_150
.org 0x5114
    LDI16 RP0,0x0000 ; main.c:1586      LDI16 RP0,0x0000
.org 0x5118
    LDI R1,0x00 ; main.c:1587      LDI R1,0
.org 0x511B
    STXI [RP3+1],R0 ; main.c:1588      STXI [RP3+1],R0
.org 0x511E
    LDXI R0,[RP3+1] ; main.c:1590      LDXI R0,[RP3+1]
.org 0x5121
    LDI R1,0x00 ; main.c:1591      LDI R1,0
.org 0x5124
    LDI16 RP1,0x0008 ; main.c:1592      LDI16 RP1,0x0008
.org 0x5128
    CMP16 RP0,RP1 ; main.c:1593      CMP16 RP0,RP1
.org 0x512A
    BLT +3 ; main.c:1594      BLT +3
.org 0x512C
    JMP 0x54CE ; main.c:1595      JMP L_154
.org 0x512F
    LDI16 RP0,0x0000 ; main.c:1596      LDI16 RP0,0x0000
.org 0x5133
    LDI R1,0x00 ; main.c:1597      LDI R1,0
.org 0x5136
    STXI [RP3+2],R0 ; main.c:1598      STXI [RP3+2],R0
.org 0x5139
    LDXI R0,[RP3+2] ; main.c:1600      LDXI R0,[RP3+2]
.org 0x513C
    LDI R1,0x00 ; main.c:1601      LDI R1,0
.org 0x513F
    LDI16 RP1,0x0008 ; main.c:1602      LDI16 RP1,0x0008
.org 0x5143
    CMP16 RP0,RP1 ; main.c:1603      CMP16 RP0,RP1
.org 0x5145
    BLT +3 ; main.c:1604      BLT +3
.org 0x5147
    JMP 0x54BD ; main.c:1605      JMP L_158
.org 0x514A
    LDI16 RP0,0x0000 ; main.c:1607      LDI16 RP0,0x0000
.org 0x514E
    LDI R1,0x00 ; main.c:1608      LDI R1,0
.org 0x5151
    STXI [RP3+3],R0 ; main.c:1609      STXI [RP3+3],R0
.org 0x5154
    LDI16 RP0,0x0000 ; main.c:1610      LDI16 RP0,0x0000
.org 0x5158
    LDI R1,0x00 ; main.c:1611      LDI R1,0
.org 0x515B
    STXI [RP3+4],R0 ; main.c:1612      STXI [RP3+4],R0
.org 0x515E
    LDXI R0,[RP3+0] ; main.c:1614      LDXI R0,[RP3+0]
.org 0x5161
    LDI R1,0x00 ; main.c:1615      LDI R1,0
.org 0x5164
    OR R0,R1 ; main.c:1616      OR R0,R1
.org 0x5166
    BEQ +64 ; main.c:1617      BEQ L_170
.org 0x5168
    LDXI R0,[RP3+0] ; main.c:1619      LDXI R0,[RP3+0]
.org 0x516B
    LDI R1,0x00 ; main.c:1620      LDI R1,0
.org 0x516E
    LDI16 RP1,0x0002 ; main.c:1621      LDI16 RP1,0x0002
.org 0x5172
    CMP16 RP0,RP1 ; main.c:1622      CMP16 RP0,RP1
.org 0x5174
    BNE +34 ; main.c:1623      BNE L_172
.org 0x5176
    LDXI R0,[RP3+2] ; main.c:1625      LDXI R0,[RP3+2]
.org 0x5179
    LDI R1,0x00 ; main.c:1626      LDI R1,0
.org 0x517C
    LDI16 RP1,0x0004 ; main.c:1627      LDI16 RP1,0x0004
.org 0x5180
    CMP16 RP0,RP1 ; main.c:1628      CMP16 RP0,RP1
.org 0x5182
    LDI16 RP0,0x0001 ; main.c:1629      LDI16 RP0,1
.org 0x5186
    BGE +4 ; main.c:1630      BGE +4
.org 0x5188
    LDI16 RP0,0x0000 ; main.c:1631      LDI16 RP0,0
.org 0x518C
    OR R0,R1 ; main.c:1632      OR R0,R1
.org 0x518E
    LDI16 RP0,0x0000 ; main.c:1633      LDI16 RP0,0
.org 0x5192
    BEQ +2 ; main.c:1634      BEQ +2
.org 0x5194
    INC16 RP0 ; main.c:1635      INC16 RP0
.org 0x5196
    JR +4 ; main.c:1636      JR L_173
.org 0x5198
    LDI16 RP0,0x0000 ; main.c:1638      LDI16 RP0,0
.org 0x519C
    OR R0,R1 ; main.c:1640      OR R0,R1
.org 0x519E
    LDI16 RP0,0x0000 ; main.c:1641      LDI16 RP0,0
.org 0x51A2
    BEQ +2 ; main.c:1642      BEQ +2
.org 0x51A4
    INC16 RP0 ; main.c:1643      INC16 RP0
.org 0x51A6
    JR +4 ; main.c:1644      JR L_171
.org 0x51A8
    LDI16 RP0,0x0001 ; main.c:1646      LDI16 RP0,1
.org 0x51AC
    OR R0,R1 ; main.c:1648      OR R0,R1
.org 0x51AE
    BNE +64 ; main.c:1649      BNE L_168
.org 0x51B0
    LDXI R0,[RP3+0] ; main.c:1651      LDXI R0,[RP3+0]
.org 0x51B3
    LDI R1,0x00 ; main.c:1652      LDI R1,0
.org 0x51B6
    LDI16 RP1,0x0003 ; main.c:1653      LDI16 RP1,0x0003
.org 0x51BA
    CMP16 RP0,RP1 ; main.c:1654      CMP16 RP0,RP1
.org 0x51BC
    BNE +34 ; main.c:1655      BNE L_174
.org 0x51BE
    LDXI R0,[RP3+2] ; main.c:1657      LDXI R0,[RP3+2]
.org 0x51C1
    LDI R1,0x00 ; main.c:1658      LDI R1,0
.org 0x51C4
    LDI16 RP1,0x0002 ; main.c:1659      LDI16 RP1,0x0002
.org 0x51C8
    CMP16 RP0,RP1 ; main.c:1660      CMP16 RP0,RP1
.org 0x51CA
    LDI16 RP0,0x0001 ; main.c:1661      LDI16 RP0,1
.org 0x51CE
    BLE +4 ; main.c:1662      BLE +4
.org 0x51D0
    LDI16 RP0,0x0000 ; main.c:1663      LDI16 RP0,0
.org 0x51D4
    OR R0,R1 ; main.c:1664      OR R0,R1
.org 0x51D6
    LDI16 RP0,0x0000 ; main.c:1665      LDI16 RP0,0
.org 0x51DA
    BEQ +2 ; main.c:1666      BEQ +2
.org 0x51DC
    INC16 RP0 ; main.c:1667      INC16 RP0
.org 0x51DE
    JR +4 ; main.c:1668      JR L_175
.org 0x51E0
    LDI16 RP0,0x0000 ; main.c:1670      LDI16 RP0,0
.org 0x51E4
    OR R0,R1 ; main.c:1672      OR R0,R1
.org 0x51E6
    LDI16 RP0,0x0000 ; main.c:1673      LDI16 RP0,0
.org 0x51EA
    BEQ +2 ; main.c:1674      BEQ +2
.org 0x51EC
    INC16 RP0 ; main.c:1675      INC16 RP0
.org 0x51EE
    JR +4 ; main.c:1676      JR L_169
.org 0x51F0
    LDI16 RP0,0x0001 ; main.c:1678      LDI16 RP0,1
.org 0x51F4
    OR R0,R1 ; main.c:1680      OR R0,R1
.org 0x51F6
    BNE +64 ; main.c:1681      BNE L_166
.org 0x51F8
    LDXI R0,[RP3+0] ; main.c:1683      LDXI R0,[RP3+0]
.org 0x51FB
    LDI R1,0x00 ; main.c:1684      LDI R1,0
.org 0x51FE
    LDI16 RP1,0x0004 ; main.c:1685      LDI16 RP1,0x0004
.org 0x5202
    CMP16 RP0,RP1 ; main.c:1686      CMP16 RP0,RP1
.org 0x5204
    BNE +34 ; main.c:1687      BNE L_176
.org 0x5206
    LDXI R0,[RP3+2] ; main.c:1689      LDXI R0,[RP3+2]
.org 0x5209
    LDI R1,0x00 ; main.c:1690      LDI R1,0
.org 0x520C
    LDI16 RP1,0x0004 ; main.c:1691      LDI16 RP1,0x0004
.org 0x5210
    CMP16 RP0,RP1 ; main.c:1692      CMP16 RP0,RP1
.org 0x5212
    LDI16 RP0,0x0001 ; main.c:1693      LDI16 RP0,1
.org 0x5216
    BGE +4 ; main.c:1694      BGE +4
.org 0x5218
    LDI16 RP0,0x0000 ; main.c:1695      LDI16 RP0,0
.org 0x521C
    OR R0,R1 ; main.c:1696      OR R0,R1
.org 0x521E
    LDI16 RP0,0x0000 ; main.c:1697      LDI16 RP0,0
.org 0x5222
    BEQ +2 ; main.c:1698      BEQ +2
.org 0x5224
    INC16 RP0 ; main.c:1699      INC16 RP0
.org 0x5226
    JR +4 ; main.c:1700      JR L_177
.org 0x5228
    LDI16 RP0,0x0000 ; main.c:1702      LDI16 RP0,0
.org 0x522C
    OR R0,R1 ; main.c:1704      OR R0,R1
.org 0x522E
    LDI16 RP0,0x0000 ; main.c:1705      LDI16 RP0,0
.org 0x5232
    BEQ +2 ; main.c:1706      BEQ +2
.org 0x5234
    INC16 RP0 ; main.c:1707      INC16 RP0
.org 0x5236
    JR +4 ; main.c:1708      JR L_167
.org 0x5238
    LDI16 RP0,0x0001 ; main.c:1710      LDI16 RP0,1
.org 0x523C
    OR R0,R1 ; main.c:1712      OR R0,R1
.org 0x523E
    BNE +64 ; main.c:1713      BNE L_164
.org 0x5240
    LDXI R0,[RP3+0] ; main.c:1715      LDXI R0,[RP3+0]
.org 0x5243
    LDI R1,0x00 ; main.c:1716      LDI R1,0
.org 0x5246
    LDI16 RP1,0x0005 ; main.c:1717      LDI16 RP1,0x0005
.org 0x524A
    CMP16 RP0,RP1 ; main.c:1718      CMP16 RP0,RP1
.org 0x524C
    BNE +34 ; main.c:1719      BNE L_178
.org 0x524E
    LDXI R0,[RP3+2] ; main.c:1721      LDXI R0,[RP3+2]
.org 0x5251
    LDI R1,0x00 ; main.c:1722      LDI R1,0
.org 0x5254
    LDI16 RP1,0x0002 ; main.c:1723      LDI16 RP1,0x0002
.org 0x5258
    CMP16 RP0,RP1 ; main.c:1724      CMP16 RP0,RP1
.org 0x525A
    LDI16 RP0,0x0001 ; main.c:1725      LDI16 RP0,1
.org 0x525E
    BLE +4 ; main.c:1726      BLE +4
.org 0x5260
    LDI16 RP0,0x0000 ; main.c:1727      LDI16 RP0,0
.org 0x5264
    OR R0,R1 ; main.c:1728      OR R0,R1
.org 0x5266
    LDI16 RP0,0x0000 ; main.c:1729      LDI16 RP0,0
.org 0x526A
    BEQ +2 ; main.c:1730      BEQ +2
.org 0x526C
    INC16 RP0 ; main.c:1731      INC16 RP0
.org 0x526E
    JR +4 ; main.c:1732      JR L_179
.org 0x5270
    LDI16 RP0,0x0000 ; main.c:1734      LDI16 RP0,0
.org 0x5274
    OR R0,R1 ; main.c:1736      OR R0,R1
.org 0x5276
    LDI16 RP0,0x0000 ; main.c:1737      LDI16 RP0,0
.org 0x527A
    BEQ +2 ; main.c:1738      BEQ +2
.org 0x527C
    INC16 RP0 ; main.c:1739      INC16 RP0
.org 0x527E
    JR +4 ; main.c:1740      JR L_165
.org 0x5280
    LDI16 RP0,0x0001 ; main.c:1742      LDI16 RP0,1
.org 0x5284
    OR R0,R1 ; main.c:1744      OR R0,R1
.org 0x5286
    BEQ +34 ; main.c:1745      BEQ L_162
.org 0x5288
    LDXI R0,[RP3+1] ; main.c:1747      LDXI R0,[RP3+1]
.org 0x528B
    LDI R1,0x00 ; main.c:1748      LDI R1,0
.org 0x528E
    LDI16 RP1,0x0003 ; main.c:1749      LDI16 RP1,0x0003
.org 0x5292
    CMP16 RP0,RP1 ; main.c:1750      CMP16 RP0,RP1
.org 0x5294
    LDI16 RP0,0x0001 ; main.c:1751      LDI16 RP0,1
.org 0x5298
    BEQ +4 ; main.c:1752      BEQ +4
.org 0x529A
    LDI16 RP0,0x0000 ; main.c:1753      LDI16 RP0,0
.org 0x529E
    OR R0,R1 ; main.c:1754      OR R0,R1
.org 0x52A0
    LDI16 RP0,0x0000 ; main.c:1755      LDI16 RP0,0
.org 0x52A4
    BEQ +2 ; main.c:1756      BEQ +2
.org 0x52A6
    INC16 RP0 ; main.c:1757      INC16 RP0
.org 0x52A8
    JR +4 ; main.c:1758      JR L_163
.org 0x52AA
    LDI16 RP0,0x0000 ; main.c:1760      LDI16 RP0,0
.org 0x52AE
    OR R0,R1 ; main.c:1762      OR R0,R1
.org 0x52B0
    BEQ +20 ; main.c:1763      BEQ L_160
.org 0x52B2
    LDI16 RP0,0x0001 ; main.c:1765      LDI16 RP0,0x0001
.org 0x52B6
    LDI R1,0x00 ; main.c:1766      LDI R1,0
.org 0x52B9
    STXI [RP3+3],R0 ; main.c:1767      STXI [RP3+3],R0
.org 0x52BC
    LDI16 RP0,0x0001 ; main.c:1768      LDI16 RP0,0x0001
.org 0x52C0
    LDI R1,0x00 ; main.c:1769      LDI R1,0
.org 0x52C3
    STXI [RP3+4],R0 ; main.c:1770      STXI [RP3+4],R0
.org 0x52C6
    LDXI R0,[RP3+0] ; main.c:1774      LDXI R0,[RP3+0]
.org 0x52C9
    LDI R1,0x00 ; main.c:1775      LDI R1,0
.org 0x52CC
    LDI16 RP1,0x0001 ; main.c:1776      LDI16 RP1,0x0001
.org 0x52D0
    CMP16 RP0,RP1 ; main.c:1777      CMP16 RP0,RP1
.org 0x52D2
    BEQ +106 ; main.c:1778      BEQ L_187
.org 0x52D4
    LDXI R0,[RP3+0] ; main.c:1780      LDXI R0,[RP3+0]
.org 0x52D7
    LDI R1,0x00 ; main.c:1781      LDI R1,0
.org 0x52DA
    LDI16 RP1,0x0002 ; main.c:1782      LDI16 RP1,0x0002
.org 0x52DE
    CMP16 RP0,RP1 ; main.c:1783      CMP16 RP0,RP1
.org 0x52E0
    BEQ +34 ; main.c:1784      BEQ L_191
.org 0x52E2
    LDXI R0,[RP3+0] ; main.c:1786      LDXI R0,[RP3+0]
.org 0x52E5
    LDI R1,0x00 ; main.c:1787      LDI R1,0
.org 0x52E8
    LDI16 RP1,0x0003 ; main.c:1788      LDI16 RP1,0x0003
.org 0x52EC
    CMP16 RP0,RP1 ; main.c:1789      CMP16 RP0,RP1
.org 0x52EE
    LDI16 RP0,0x0001 ; main.c:1790      LDI16 RP0,1
.org 0x52F2
    BEQ +4 ; main.c:1791      BEQ +4
.org 0x52F4
    LDI16 RP0,0x0000 ; main.c:1792      LDI16 RP0,0
.org 0x52F8
    OR R0,R1 ; main.c:1793      OR R0,R1
.org 0x52FA
    LDI16 RP0,0x0000 ; main.c:1794      LDI16 RP0,0
.org 0x52FE
    BEQ +2 ; main.c:1795      BEQ +2
.org 0x5300
    INC16 RP0 ; main.c:1796      INC16 RP0
.org 0x5302
    JR +4 ; main.c:1797      JR L_192
.org 0x5304
    LDI16 RP0,0x0001 ; main.c:1799      LDI16 RP0,1
.org 0x5308
    OR R0,R1 ; main.c:1801      OR R0,R1
.org 0x530A
    BEQ +34 ; main.c:1802      BEQ L_189
.org 0x530C
    LDXI R0,[RP3+1] ; main.c:1804      LDXI R0,[RP3+1]
.org 0x530F
    LDI R1,0x00 ; main.c:1805      LDI R1,0
.org 0x5312
    LDI16 RP1,0x0003 ; main.c:1806      LDI16 RP1,0x0003
.org 0x5316
    CMP16 RP0,RP1 ; main.c:1807      CMP16 RP0,RP1
.org 0x5318
    LDI16 RP0,0x0001 ; main.c:1808      LDI16 RP0,1
.org 0x531C
    BGE +4 ; main.c:1809      BGE +4
.org 0x531E
    LDI16 RP0,0x0000 ; main.c:1810      LDI16 RP0,0
.org 0x5322
    OR R0,R1 ; main.c:1811      OR R0,R1
.org 0x5324
    LDI16 RP0,0x0000 ; main.c:1812      LDI16 RP0,0
.org 0x5328
    BEQ +2 ; main.c:1813      BEQ +2
.org 0x532A
    INC16 RP0 ; main.c:1814      INC16 RP0
.org 0x532C
    JR +4 ; main.c:1815      JR L_190
.org 0x532E
    LDI16 RP0,0x0000 ; main.c:1817      LDI16 RP0,0
.org 0x5332
    OR R0,R1 ; main.c:1819      OR R0,R1
.org 0x5334
    LDI16 RP0,0x0000 ; main.c:1820      LDI16 RP0,0
.org 0x5338
    BEQ +2 ; main.c:1821      BEQ +2
.org 0x533A
    INC16 RP0 ; main.c:1822      INC16 RP0
.org 0x533C
    JR +4 ; main.c:1823      JR L_188
.org 0x533E
    LDI16 RP0,0x0001 ; main.c:1825      LDI16 RP0,1
.org 0x5342
    OR R0,R1 ; main.c:1827      OR R0,R1
.org 0x5344
    BNE +106 ; main.c:1828      BNE L_185
.org 0x5346
    LDXI R0,[RP3+0] ; main.c:1830      LDXI R0,[RP3+0]
.org 0x5349
    LDI R1,0x00 ; main.c:1831      LDI R1,0
.org 0x534C
    LDI16 RP1,0x0004 ; main.c:1832      LDI16 RP1,0x0004
.org 0x5350
    CMP16 RP0,RP1 ; main.c:1833      CMP16 RP0,RP1
.org 0x5352
    BEQ +34 ; main.c:1834      BEQ L_195
.org 0x5354
    LDXI R0,[RP3+0] ; main.c:1836      LDXI R0,[RP3+0]
.org 0x5357
    LDI R1,0x00 ; main.c:1837      LDI R1,0
.org 0x535A
    LDI16 RP1,0x0005 ; main.c:1838      LDI16 RP1,0x0005
.org 0x535E
    CMP16 RP0,RP1 ; main.c:1839      CMP16 RP0,RP1
.org 0x5360
    LDI16 RP0,0x0001 ; main.c:1840      LDI16 RP0,1
.org 0x5364
    BEQ +4 ; main.c:1841      BEQ +4
.org 0x5366
    LDI16 RP0,0x0000 ; main.c:1842      LDI16 RP0,0
.org 0x536A
    OR R0,R1 ; main.c:1843      OR R0,R1
.org 0x536C
    LDI16 RP0,0x0000 ; main.c:1844      LDI16 RP0,0
.org 0x5370
    BEQ +2 ; main.c:1845      BEQ +2
.org 0x5372
    INC16 RP0 ; main.c:1846      INC16 RP0
.org 0x5374
    JR +4 ; main.c:1847      JR L_196
.org 0x5376
    LDI16 RP0,0x0001 ; main.c:1849      LDI16 RP0,1
.org 0x537A
    OR R0,R1 ; main.c:1851      OR R0,R1
.org 0x537C
    BEQ +34 ; main.c:1852      BEQ L_193
.org 0x537E
    LDXI R0,[RP3+1] ; main.c:1854      LDXI R0,[RP3+1]
.org 0x5381
    LDI R1,0x00 ; main.c:1855      LDI R1,0
.org 0x5384
    LDI16 RP1,0x0003 ; main.c:1856      LDI16 RP1,0x0003
.org 0x5388
    CMP16 RP0,RP1 ; main.c:1857      CMP16 RP0,RP1
.org 0x538A
    LDI16 RP0,0x0001 ; main.c:1858      LDI16 RP0,1
.org 0x538E
    BLE +4 ; main.c:1859      BLE +4
.org 0x5390
    LDI16 RP0,0x0000 ; main.c:1860      LDI16 RP0,0
.org 0x5394
    OR R0,R1 ; main.c:1861      OR R0,R1
.org 0x5396
    LDI16 RP0,0x0000 ; main.c:1862      LDI16 RP0,0
.org 0x539A
    BEQ +2 ; main.c:1863      BEQ +2
.org 0x539C
    INC16 RP0 ; main.c:1864      INC16 RP0
.org 0x539E
    JR +4 ; main.c:1865      JR L_194
.org 0x53A0
    LDI16 RP0,0x0000 ; main.c:1867      LDI16 RP0,0
.org 0x53A4
    OR R0,R1 ; main.c:1869      OR R0,R1
.org 0x53A6
    LDI16 RP0,0x0000 ; main.c:1870      LDI16 RP0,0
.org 0x53AA
    BEQ +2 ; main.c:1871      BEQ +2
.org 0x53AC
    INC16 RP0 ; main.c:1872      INC16 RP0
.org 0x53AE
    JR +4 ; main.c:1873      JR L_186
.org 0x53B0
    LDI16 RP0,0x0001 ; main.c:1875      LDI16 RP0,1
.org 0x53B4
    OR R0,R1 ; main.c:1877      OR R0,R1
.org 0x53B6
    BEQ +34 ; main.c:1878      BEQ L_183
.org 0x53B8
    LDXI R0,[RP3+2] ; main.c:1880      LDXI R0,[RP3+2]
.org 0x53BB
    LDI R1,0x00 ; main.c:1881      LDI R1,0
.org 0x53BE
    LDI16 RP1,0x0004 ; main.c:1882      LDI16 RP1,0x0004
.org 0x53C2
    CMP16 RP0,RP1 ; main.c:1883      CMP16 RP0,RP1
.org 0x53C4
    LDI16 RP0,0x0001 ; main.c:1884      LDI16 RP0,1
.org 0x53C8
    BEQ +4 ; main.c:1885      BEQ +4
.org 0x53CA
    LDI16 RP0,0x0000 ; main.c:1886      LDI16 RP0,0
.org 0x53CE
    OR R0,R1 ; main.c:1887      OR R0,R1
.org 0x53D0
    LDI16 RP0,0x0000 ; main.c:1888      LDI16 RP0,0
.org 0x53D4
    BEQ +2 ; main.c:1889      BEQ +2
.org 0x53D6
    INC16 RP0 ; main.c:1890      INC16 RP0
.org 0x53D8
    JR +4 ; main.c:1891      JR L_184
.org 0x53DA
    LDI16 RP0,0x0000 ; main.c:1893      LDI16 RP0,0
.org 0x53DE
    OR R0,R1 ; main.c:1895      OR R0,R1
.org 0x53E0
    BEQ +10 ; main.c:1896      BEQ L_181
.org 0x53E2
    LDI16 RP0,0x0001 ; main.c:1898      LDI16 RP0,0x0001
.org 0x53E6
    LDI R1,0x00 ; main.c:1899      LDI R1,0
.org 0x53E9
    STXI [RP3+3],R0 ; main.c:1900      STXI [RP3+3],R0
.org 0x53EC
    LDXI R0,[RP3+0] ; main.c:1903      LDXI R0,[RP3+0]
.org 0x53EF
    LDI R1,0x00 ; main.c:1904      LDI R1,0
.org 0x53F2
    LDI16 RP1,0x0003 ; main.c:1905      LDI16 RP1,0x0003
.org 0x53F6
    CMP16 RP0,RP1 ; main.c:1906      CMP16 RP0,RP1
.org 0x53F8
    BEQ +34 ; main.c:1907      BEQ L_203
.org 0x53FA
    LDXI R0,[RP3+0] ; main.c:1909      LDXI R0,[RP3+0]
.org 0x53FD
    LDI R1,0x00 ; main.c:1910      LDI R1,0
.org 0x5400
    LDI16 RP1,0x0005 ; main.c:1911      LDI16 RP1,0x0005
.org 0x5404
    CMP16 RP0,RP1 ; main.c:1912      CMP16 RP0,RP1
.org 0x5406
    LDI16 RP0,0x0001 ; main.c:1913      LDI16 RP0,1
.org 0x540A
    BEQ +4 ; main.c:1914      BEQ +4
.org 0x540C
    LDI16 RP0,0x0000 ; main.c:1915      LDI16 RP0,0
.org 0x5410
    OR R0,R1 ; main.c:1916      OR R0,R1
.org 0x5412
    LDI16 RP0,0x0000 ; main.c:1917      LDI16 RP0,0
.org 0x5416
    BEQ +2 ; main.c:1918      BEQ +2
.org 0x5418
    INC16 RP0 ; main.c:1919      INC16 RP0
.org 0x541A
    JR +4 ; main.c:1920      JR L_204
.org 0x541C
    LDI16 RP0,0x0001 ; main.c:1922      LDI16 RP0,1
.org 0x5420
    OR R0,R1 ; main.c:1924      OR R0,R1
.org 0x5422
    BEQ +34 ; main.c:1925      BEQ L_201
.org 0x5424
    LDXI R0,[RP3+2] ; main.c:1927      LDXI R0,[RP3+2]
.org 0x5427
    LDI R1,0x00 ; main.c:1928      LDI R1,0
.org 0x542A
    LDI16 RP1,0x0004 ; main.c:1929      LDI16 RP1,0x0004
.org 0x542E
    CMP16 RP0,RP1 ; main.c:1930      CMP16 RP0,RP1
.org 0x5430
    LDI16 RP0,0x0001 ; main.c:1931      LDI16 RP0,1
.org 0x5434
    BEQ +4 ; main.c:1932      BEQ +4
.org 0x5436
    LDI16 RP0,0x0000 ; main.c:1933      LDI16 RP0,0
.org 0x543A
    OR R0,R1 ; main.c:1934      OR R0,R1
.org 0x543C
    LDI16 RP0,0x0000 ; main.c:1935      LDI16 RP0,0
.org 0x5440
    BEQ +2 ; main.c:1936      BEQ +2
.org 0x5442
    INC16 RP0 ; main.c:1937      INC16 RP0
.org 0x5444
    JR +4 ; main.c:1938      JR L_202
.org 0x5446
    LDI16 RP0,0x0000 ; main.c:1940      LDI16 RP0,0
.org 0x544A
    OR R0,R1 ; main.c:1942      OR R0,R1
.org 0x544C
    BEQ +34 ; main.c:1943      BEQ L_199
.org 0x544E
    LDXI R0,[RP3+1] ; main.c:1945      LDXI R0,[RP3+1]
.org 0x5451
    LDI R1,0x00 ; main.c:1946      LDI R1,0
.org 0x5454
    LDI16 RP1,0x0003 ; main.c:1947      LDI16 RP1,0x0003
.org 0x5458
    CMP16 RP0,RP1 ; main.c:1948      CMP16 RP0,RP1
.org 0x545A
    LDI16 RP0,0x0001 ; main.c:1949      LDI16 RP0,1
.org 0x545E
    BEQ +4 ; main.c:1950      BEQ +4
.org 0x5460
    LDI16 RP0,0x0000 ; main.c:1951      LDI16 RP0,0
.org 0x5464
    OR R0,R1 ; main.c:1952      OR R0,R1
.org 0x5466
    LDI16 RP0,0x0000 ; main.c:1953      LDI16 RP0,0
.org 0x546A
    BEQ +2 ; main.c:1954      BEQ +2
.org 0x546C
    INC16 RP0 ; main.c:1955      INC16 RP0
.org 0x546E
    JR +4 ; main.c:1956      JR L_200
.org 0x5470
    LDI16 RP0,0x0000 ; main.c:1958      LDI16 RP0,0
.org 0x5474
    OR R0,R1 ; main.c:1960      OR R0,R1
.org 0x5476
    BEQ +10 ; main.c:1961      BEQ L_197
.org 0x5478
    LDI16 RP0,0x0001 ; main.c:1963      LDI16 RP0,0x0001
.org 0x547C
    LDI R1,0x00 ; main.c:1964      LDI R1,0
.org 0x547F
    STXI [RP3+3],R0 ; main.c:1965      STXI [RP3+3],R0
.org 0x5482
    LDI16 RP0,0xF106 ; main.c:1968      LDI16 RP0,0xF106
.org 0x5486
    PUSH16 RP0 ; main.c:1969      PUSH16 RP0
.org 0x5488
    LDXI R0,[RP3+3] ; main.c:1970      LDXI R0,[RP3+3]
.org 0x548B
    LDI R1,0x00 ; main.c:1971      LDI R1,0
.org 0x548E
    LDI R2,0x04 ; main.c:1972      LDI R2,4
.org 0x5491
    SHL R0 ; main.c:1974      SHL R0
.org 0x5493
    RCL R1 ; main.c:1975      RCL R1
.org 0x5495
    DEC R2 ; main.c:1976      DEC R2
.org 0x5497
    BNE -8 ; main.c:1977      BNE L_205
.org 0x5499
    LDXI R2,[RP3+4] ; main.c:1978      LDXI R2,[RP3+4]
.org 0x549C
    LDI R3,0x00 ; main.c:1979      LDI R3,0
.org 0x549F
    OR R0,R2 ; main.c:1980      OR R0,R2
.org 0x54A1
    OR R1,R3 ; main.c:1981      OR R1,R3
.org 0x54A3
    LDI R1,0x00 ; main.c:1982      LDI R1,0
.org 0x54A6
    POP16 RP1 ; main.c:1983      POP16 RP1
.org 0x54A8
    STX [RP1],R0 ; main.c:1984      STX [RP1],R0
.org 0x54AA
    LDXI R0,[RP3+2] ; main.c:1988      LDXI R0,[RP3+2]
.org 0x54AD
    LDI R1,0x00 ; main.c:1989      LDI R1,0
.org 0x54B0
    INC16 RP0 ; main.c:1990      INC16 RP0
.org 0x54B2
    INC16 RP0 ; main.c:1991      INC16 RP0
.org 0x54B4
    LDI R1,0x00 ; main.c:1992      LDI R1,0
.org 0x54B7
    STXI [RP3+2],R0 ; main.c:1993      STXI [RP3+2],R0
.org 0x54BA
    JMP 0x5139 ; main.c:1994      JMP L_156
.org 0x54BD
    LDXI R0,[RP3+1] ; main.c:1998      LDXI R0,[RP3+1]
.org 0x54C0
    LDI R1,0x00 ; main.c:1999      LDI R1,0
.org 0x54C3
    INC16 RP0 ; main.c:2000      INC16 RP0
.org 0x54C5
    LDI R1,0x00 ; main.c:2001      LDI R1,0
.org 0x54C8
    STXI [RP3+1],R0 ; main.c:2002      STXI [RP3+1],R0
.org 0x54CB
    JMP 0x511E ; main.c:2003      JMP L_152
.org 0x54CE
    LDXI R0,[RP3+0] ; main.c:2007      LDXI R0,[RP3+0]
.org 0x54D1
    LDI R1,0x00 ; main.c:2008      LDI R1,0
.org 0x54D4
    INC16 RP0 ; main.c:2009      INC16 RP0
.org 0x54D6
    LDI R1,0x00 ; main.c:2010      LDI R1,0
.org 0x54D9
    STXI [RP3+0],R0 ; main.c:2011      STXI [RP3+0],R0
.org 0x54DC
    JMP 0x5103 ; main.c:2012      JMP L_148
.org 0x54DF
    LDI16 RP0,0x0000 ; main.c:2016      LDI16 RP0,0
.org 0x54E3
    LDI16 RP1,0x000C ; main.c:2018      LDI16 RP1,12
.org 0x54E7
    ADD16 RP3,RP1 ; main.c:2019      ADD16 RP3,RP1
.org 0x54E9
    RET ; main.c:2020      RET
.org 0x54EA
    LDI16 RP1,0x000C ; main.c:2024      LDI16 RP1,12
.org 0x54EE
    SUB16 RP3,RP1 ; main.c:2025      SUB16 RP3,RP1
.org 0x54F0
    LDI16 RP1,0xA000 ; main.c:2026      LDI16 RP1,0xA000
.org 0x54F4
    CMP16 RP3,RP1 ; main.c:2027      CMP16 RP3,RP1
.org 0x54F6
    BHS +3 ; main.c:2028      BHS +3
.org 0x54F8
    JMP 0x62A5 ; main.c:2029      JMP __frame_fault
.org 0x54FB
    LDS16 RP0,[SP+2] ; main.c:2030      LDS16 RP0,[SP+2]
.org 0x54FE
    STXI [RP3+0],R0 ; main.c:2031      STXI [RP3+0],R0
.org 0x5501
    LDXI R0,[RP3+0] ; main.c:2035      LDXI R0,[RP3+0]
.org 0x5504
    LDI R1,0x00 ; main.c:2036      LDI R1,0
.org 0x5507
    LDI R1,0x00 ; main.c:2037      LDI R1,0
.org 0x550A
    PUSH16 RP0 ; main.c:2038      PUSH16 RP0
.org 0x550C
    LDI16 RP0,0x0001 ; main.c:2039      LDI16 RP0,0x0001
.org 0x5510
    LDI R1,0x00 ; main.c:2040      LDI R1,0
.org 0x5513
    PUSH16 RP0 ; main.c:2041      PUSH16 RP0
.org 0x5515
    LDI16 RP0,0x0002 ; main.c:2042      LDI16 RP0,0x0002
.org 0x5519
    LDI R1,0x00 ; main.c:2043      LDI R1,0
.org 0x551C
    PUSH16 RP0 ; main.c:2044      PUSH16 RP0
.org 0x551E
    CALL 0x4F5C ; main.c:2045      CALL fn_box_tile_87
.org 0x5521
    ADJSP +6 ; main.c:2046      ADJSP +6
.org 0x5523
    LDXI R0,[RP3+0] ; main.c:2047      LDXI R0,[RP3+0]
.org 0x5526
    LDI R1,0x00 ; main.c:2048      LDI R1,0
.org 0x5529
    LDI16 RP1,0x0013 ; main.c:2049      LDI16 RP1,0x0013
.org 0x552D
    ADD16 RP0,RP1 ; main.c:2050      ADD16 RP0,RP1
.org 0x552F
    LDI R1,0x00 ; main.c:2051      LDI R1,0
.org 0x5532
    PUSH16 RP0 ; main.c:2052      PUSH16 RP0
.org 0x5534
    LDI16 RP0,0x0001 ; main.c:2053      LDI16 RP0,0x0001
.org 0x5538
    LDI R1,0x00 ; main.c:2054      LDI R1,0
.org 0x553B
    PUSH16 RP0 ; main.c:2055      PUSH16 RP0
.org 0x553D
    LDI16 RP0,0x0003 ; main.c:2056      LDI16 RP0,0x0003
.org 0x5541
    LDI R1,0x00 ; main.c:2057      LDI R1,0
.org 0x5544
    PUSH16 RP0 ; main.c:2058      PUSH16 RP0
.org 0x5546
    CALL 0x4F5C ; main.c:2059      CALL fn_box_tile_87
.org 0x5549
    ADJSP +6 ; main.c:2060      ADJSP +6
.org 0x554B
    LDXI R0,[RP3+0] ; main.c:2062      LDXI R0,[RP3+0]
.org 0x554E
    LDI R1,0x00 ; main.c:2063      LDI R1,0
.org 0x5551
    LDI R1,0x00 ; main.c:2064      LDI R1,0
.org 0x5554
    PUSH16 RP0 ; main.c:2065      PUSH16 RP0
.org 0x5556
    LDI16 RP0,0x0019 ; main.c:2066      LDI16 RP0,0x0019
.org 0x555A
    LDI R1,0x00 ; main.c:2067      LDI R1,0
.org 0x555D
    PUSH16 RP0 ; main.c:2068      PUSH16 RP0
.org 0x555F
    LDI16 RP0,0x0004 ; main.c:2069      LDI16 RP0,0x0004
.org 0x5563
    LDI R1,0x00 ; main.c:2070      LDI R1,0
.org 0x5566
    PUSH16 RP0 ; main.c:2071      PUSH16 RP0
.org 0x5568
    CALL 0x4F5C ; main.c:2072      CALL fn_box_tile_87
.org 0x556B
    ADJSP +6 ; main.c:2073      ADJSP +6
.org 0x556D
    LDXI R0,[RP3+0] ; main.c:2074      LDXI R0,[RP3+0]
.org 0x5570
    LDI R1,0x00 ; main.c:2075      LDI R1,0
.org 0x5573
    LDI16 RP1,0x0013 ; main.c:2076      LDI16 RP1,0x0013
.org 0x5577
    ADD16 RP0,RP1 ; main.c:2077      ADD16 RP0,RP1
.org 0x5579
    LDI R1,0x00 ; main.c:2078      LDI R1,0
.org 0x557C
    PUSH16 RP0 ; main.c:2079      PUSH16 RP0
.org 0x557E
    LDI16 RP0,0x0019 ; main.c:2080      LDI16 RP0,0x0019
.org 0x5582
    LDI R1,0x00 ; main.c:2081      LDI R1,0
.org 0x5585
    PUSH16 RP0 ; main.c:2082      PUSH16 RP0
.org 0x5587
    LDI16 RP0,0x0005 ; main.c:2083      LDI16 RP0,0x0005
.org 0x558B
    LDI R1,0x00 ; main.c:2084      LDI R1,0
.org 0x558E
    PUSH16 RP0 ; main.c:2085      PUSH16 RP0
.org 0x5590
    CALL 0x4F5C ; main.c:2086      CALL fn_box_tile_87
.org 0x5593
    ADJSP +6 ; main.c:2087      ADJSP +6
.org 0x5595
    LDI16 RP0,0x0001 ; main.c:2089      LDI16 RP0,0x0001
.org 0x5599
    LDI R1,0x00 ; main.c:2090      LDI R1,0
.org 0x559C
    STXI [RP3+1],R0 ; main.c:2091      STXI [RP3+1],R0
.org 0x559F
    LDXI R0,[RP3+1] ; main.c:2093      LDXI R0,[RP3+1]
.org 0x55A2
    LDI R1,0x00 ; main.c:2094      LDI R1,0
.org 0x55A5
    LDI16 RP1,0x0013 ; main.c:2095      LDI16 RP1,0x0013
.org 0x55A9
    CMP16 RP0,RP1 ; main.c:2096      CMP16 RP0,RP1
.org 0x55AB
    BGE +100 ; main.c:2097      BGE L_213
.org 0x55AD
    LDXI R0,[RP3+0] ; main.c:2099      LDXI R0,[RP3+0]
.org 0x55B0
    LDI R1,0x00 ; main.c:2100      LDI R1,0
.org 0x55B3
    LDXI R2,[RP3+1] ; main.c:2101      LDXI R2,[RP3+1]
.org 0x55B6
    LDI R3,0x00 ; main.c:2102      LDI R3,0
.org 0x55B9
    ADD16 RP0,RP1 ; main.c:2103      ADD16 RP0,RP1
.org 0x55BB
    LDI R1,0x00 ; main.c:2104      LDI R1,0
.org 0x55BE
    PUSH16 RP0 ; main.c:2105      PUSH16 RP0
.org 0x55C0
    LDI16 RP0,0x0001 ; main.c:2106      LDI16 RP0,0x0001
.org 0x55C4
    LDI R1,0x00 ; main.c:2107      LDI R1,0
.org 0x55C7
    PUSH16 RP0 ; main.c:2108      PUSH16 RP0
.org 0x55C9
    LDI16 RP0,0x0000 ; main.c:2109      LDI16 RP0,0x0000
.org 0x55CD
    LDI R1,0x00 ; main.c:2110      LDI R1,0
.org 0x55D0
    PUSH16 RP0 ; main.c:2111      PUSH16 RP0
.org 0x55D2
    CALL 0x4F5C ; main.c:2112      CALL fn_box_tile_87
.org 0x55D5
    ADJSP +6 ; main.c:2113      ADJSP +6
.org 0x55D7
    LDXI R0,[RP3+0] ; main.c:2114      LDXI R0,[RP3+0]
.org 0x55DA
    LDI R1,0x00 ; main.c:2115      LDI R1,0
.org 0x55DD
    LDXI R2,[RP3+1] ; main.c:2116      LDXI R2,[RP3+1]
.org 0x55E0
    LDI R3,0x00 ; main.c:2117      LDI R3,0
.org 0x55E3
    ADD16 RP0,RP1 ; main.c:2118      ADD16 RP0,RP1
.org 0x55E5
    LDI R1,0x00 ; main.c:2119      LDI R1,0
.org 0x55E8
    PUSH16 RP0 ; main.c:2120      PUSH16 RP0
.org 0x55EA
    LDI16 RP0,0x0019 ; main.c:2121      LDI16 RP0,0x0019
.org 0x55EE
    LDI R1,0x00 ; main.c:2122      LDI R1,0
.org 0x55F1
    PUSH16 RP0 ; main.c:2123      PUSH16 RP0
.org 0x55F3
    LDI16 RP0,0x0000 ; main.c:2124      LDI16 RP0,0x0000
.org 0x55F7
    LDI R1,0x00 ; main.c:2125      LDI R1,0
.org 0x55FA
    PUSH16 RP0 ; main.c:2126      PUSH16 RP0
.org 0x55FC
    CALL 0x4F5C ; main.c:2127      CALL fn_box_tile_87
.org 0x55FF
    ADJSP +6 ; main.c:2128      ADJSP +6
.org 0x5601
    LDXI R0,[RP3+1] ; main.c:2131      LDXI R0,[RP3+1]
.org 0x5604
    LDI R1,0x00 ; main.c:2132      LDI R1,0
.org 0x5607
    INC16 RP0 ; main.c:2133      INC16 RP0
.org 0x5609
    LDI R1,0x00 ; main.c:2134      LDI R1,0
.org 0x560C
    STXI [RP3+1],R0 ; main.c:2135      STXI [RP3+1],R0
.org 0x560F
    JR -114 ; main.c:2136      JR L_211
.org 0x5611
    LDI16 RP0,0x0002 ; main.c:2140      LDI16 RP0,0x0002
.org 0x5615
    LDI R1,0x00 ; main.c:2141      LDI R1,0
.org 0x5618
    STXI [RP3+1],R0 ; main.c:2142      STXI [RP3+1],R0
.org 0x561B
    LDXI R0,[RP3+1] ; main.c:2144      LDXI R0,[RP3+1]
.org 0x561E
    LDI R1,0x00 ; main.c:2145      LDI R1,0
.org 0x5621
    LDI16 RP1,0x0019 ; main.c:2146      LDI16 RP1,0x0019
.org 0x5625
    CMP16 RP0,RP1 ; main.c:2147      CMP16 RP0,RP1
.org 0x5627
    BGE +94 ; main.c:2148      BGE L_218
.org 0x5629
    LDXI R0,[RP3+0] ; main.c:2150      LDXI R0,[RP3+0]
.org 0x562C
    LDI R1,0x00 ; main.c:2151      LDI R1,0
.org 0x562F
    LDI R1,0x00 ; main.c:2152      LDI R1,0
.org 0x5632
    PUSH16 RP0 ; main.c:2153      PUSH16 RP0
.org 0x5634
    LDXI R0,[RP3+1] ; main.c:2154      LDXI R0,[RP3+1]
.org 0x5637
    LDI R1,0x00 ; main.c:2155      LDI R1,0
.org 0x563A
    LDI R1,0x00 ; main.c:2156      LDI R1,0
.org 0x563D
    PUSH16 RP0 ; main.c:2157      PUSH16 RP0
.org 0x563F
    LDI16 RP0,0x0001 ; main.c:2158      LDI16 RP0,0x0001
.org 0x5643
    LDI R1,0x00 ; main.c:2159      LDI R1,0
.org 0x5646
    PUSH16 RP0 ; main.c:2160      PUSH16 RP0
.org 0x5648
    CALL 0x4F5C ; main.c:2161      CALL fn_box_tile_87
.org 0x564B
    ADJSP +6 ; main.c:2162      ADJSP +6
.org 0x564D
    LDXI R0,[RP3+0] ; main.c:2163      LDXI R0,[RP3+0]
.org 0x5650
    LDI R1,0x00 ; main.c:2164      LDI R1,0
.org 0x5653
    LDI16 RP1,0x0013 ; main.c:2165      LDI16 RP1,0x0013
.org 0x5657
    ADD16 RP0,RP1 ; main.c:2166      ADD16 RP0,RP1
.org 0x5659
    LDI R1,0x00 ; main.c:2167      LDI R1,0
.org 0x565C
    PUSH16 RP0 ; main.c:2168      PUSH16 RP0
.org 0x565E
    LDXI R0,[RP3+1] ; main.c:2169      LDXI R0,[RP3+1]
.org 0x5661
    LDI R1,0x00 ; main.c:2170      LDI R1,0
.org 0x5664
    LDI R1,0x00 ; main.c:2171      LDI R1,0
.org 0x5667
    PUSH16 RP0 ; main.c:2172      PUSH16 RP0
.org 0x5669
    LDI16 RP0,0x0001 ; main.c:2173      LDI16 RP0,0x0001
.org 0x566D
    LDI R1,0x00 ; main.c:2174      LDI R1,0
.org 0x5670
    PUSH16 RP0 ; main.c:2175      PUSH16 RP0
.org 0x5672
    CALL 0x4F5C ; main.c:2176      CALL fn_box_tile_87
.org 0x5675
    ADJSP +6 ; main.c:2177      ADJSP +6
.org 0x5677
    LDXI R0,[RP3+1] ; main.c:2180      LDXI R0,[RP3+1]
.org 0x567A
    LDI R1,0x00 ; main.c:2181      LDI R1,0
.org 0x567D
    INC16 RP0 ; main.c:2182      INC16 RP0
.org 0x567F
    LDI R1,0x00 ; main.c:2183      LDI R1,0
.org 0x5682
    STXI [RP3+1],R0 ; main.c:2184      STXI [RP3+1],R0
.org 0x5685
    JR -108 ; main.c:2185      JR L_216
.org 0x5687
    LDI16 RP0,0x0000 ; main.c:2189      LDI16 RP0,0
.org 0x568B
    LDI16 RP1,0x000C ; main.c:2191      LDI16 RP1,12
.org 0x568F
    ADD16 RP3,RP1 ; main.c:2192      ADD16 RP3,RP1
.org 0x5691
    RET ; main.c:2193      RET
.org 0x5692
    LDI16 RP1,0x0014 ; main.c:2197      LDI16 RP1,20
.org 0x5696
    SUB16 RP3,RP1 ; main.c:2198      SUB16 RP3,RP1
.org 0x5698
    LDI16 RP1,0xA000 ; main.c:2199      LDI16 RP1,0xA000
.org 0x569C
    CMP16 RP3,RP1 ; main.c:2200      CMP16 RP3,RP1
.org 0x569E
    BHS +3 ; main.c:2201      BHS +3
.org 0x56A0
    JMP 0x62A5 ; main.c:2202      JMP __frame_fault
.org 0x56A3
    LDI16 RP0,0x8832 ; main.c:2207      LDI16 RP0,c_636F756E7473
.org 0x56A7
    LD R2,[0x8848] ; main.c:2208      LD R2,[c_616374697665]
.org 0x56AB
    LDI R3,0x00 ; main.c:2209      LDI R3,0
.org 0x56AE
    ADD16 RP1,RP1 ; main.c:2210      ADD16 RP1,RP1
.org 0x56B0
    ADD16 RP0,RP1 ; main.c:2211      ADD16 RP0,RP1
.org 0x56B2
    LDX16 RP0,[RP0] ; main.c:2212      LDX16 RP0,[RP0]
.org 0x56B4
    OR R0,R1 ; main.c:2213      OR R0,R1
.org 0x56B6
    LDI16 RP0,0x0000 ; main.c:2214      LDI16 RP0,0
.org 0x56BA
    BNE +2 ; main.c:2215      BNE +2
.org 0x56BC
    INC16 RP0 ; main.c:2216      INC16 RP0
.org 0x56BE
    OR R0,R1 ; main.c:2217      OR R0,R1
.org 0x56C0
    BNE +29 ; main.c:2218      BNE L_229
.org 0x56C2
    LDI16 RP0,0x883E ; main.c:2220      LDI16 RP0,c_6469725F726573756C74
.org 0x56C6
    LD R2,[0x8848] ; main.c:2221      LD R2,[c_616374697665]
.org 0x56CA
    LDI R3,0x00 ; main.c:2222      LDI R3,0
.org 0x56CD
    ADD16 RP1,RP1 ; main.c:2223      ADD16 RP1,RP1
.org 0x56CF
    ADD16 RP0,RP1 ; main.c:2224      ADD16 RP0,RP1
.org 0x56D1
    LDX16 RP0,[RP0] ; main.c:2225      LDX16 RP0,[RP0]
.org 0x56D3
    OR R0,R1 ; main.c:2226      OR R0,R1
.org 0x56D5
    LDI16 RP0,0x0000 ; main.c:2227      LDI16 RP0,0
.org 0x56D9
    BEQ +2 ; main.c:2228      BEQ +2
.org 0x56DB
    INC16 RP0 ; main.c:2229      INC16 RP0
.org 0x56DD
    JR +4 ; main.c:2230      JR L_230
.org 0x56DF
    LDI16 RP0,0x0001 ; main.c:2232      LDI16 RP0,1
.org 0x56E3
    OR R0,R1 ; main.c:2234      OR R0,R1
.org 0x56E5
    BNE +46 ; main.c:2235      BNE L_227
.org 0x56E7
    LDI16 RP0,0x8849 ; main.c:2237      LDI16 RP0,c_6465707468
.org 0x56EB
    LD R2,[0x8848] ; main.c:2238      LD R2,[c_616374697665]
.org 0x56EF
    LDI R3,0x00 ; main.c:2239      LDI R3,0
.org 0x56F2
    ADD16 RP0,RP1 ; main.c:2240      ADD16 RP0,RP1
.org 0x56F4
    LDX R0,[RP0] ; main.c:2241      LDX R0,[RP0]
.org 0x56F6
    LDI R1,0x00 ; main.c:2242      LDI R1,0
.org 0x56F9
    LDI16 RP1,0x000F ; main.c:2243      LDI16 RP1,0x000F
.org 0x56FD
    CMP16 RP0,RP1 ; main.c:2244      CMP16 RP0,RP1
.org 0x56FF
    LDI16 RP0,0x0001 ; main.c:2245      LDI16 RP0,1
.org 0x5703
    BEQ +4 ; main.c:2246      BEQ +4
.org 0x5705
    LDI16 RP0,0x0000 ; main.c:2247      LDI16 RP0,0
.org 0x5709
    OR R0,R1 ; main.c:2248      OR R0,R1
.org 0x570B
    LDI16 RP0,0x0000 ; main.c:2249      LDI16 RP0,0
.org 0x570F
    BEQ +2 ; main.c:2250      BEQ +2
.org 0x5711
    INC16 RP0 ; main.c:2251      INC16 RP0
.org 0x5713
    JR +4 ; main.c:2252      JR L_228
.org 0x5715
    LDI16 RP0,0x0001 ; main.c:2254      LDI16 RP0,1
.org 0x5719
    OR R0,R1 ; main.c:2256      OR R0,R1
.org 0x571B
    BEQ +7 ; main.c:2257      BEQ L_225
.org 0x571D
    LDI16 RP0,0x0000 ; main.c:2259      LDI16 RP0,0
.org 0x5721
    JMP 0x5918 ; main.c:2260      JMP L_220
.org 0x5724
    LD R0,[0x8848] ; main.c:2263      LD R0,[c_616374697665]
.org 0x5728
    LDI R1,0x00 ; main.c:2264      LDI R1,0
.org 0x572B
    LDI R1,0x00 ; main.c:2265      LDI R1,0
.org 0x572E
    PUSH16 RP0 ; main.c:2266      PUSH16 RP0
.org 0x5730
    LDI16 RP0,0x8836 ; main.c:2267      LDI16 RP0,c_637572736F72
.org 0x5734
    LD R2,[0x8848] ; main.c:2268      LD R2,[c_616374697665]
.org 0x5738
    LDI R3,0x00 ; main.c:2269      LDI R3,0
.org 0x573B
    ADD16 RP1,RP1 ; main.c:2270      ADD16 RP1,RP1
.org 0x573D
    ADD16 RP0,RP1 ; main.c:2271      ADD16 RP0,RP1
.org 0x573F
    LDX16 RP0,[RP0] ; main.c:2272      LDX16 RP0,[RP0]
.org 0x5741
    PUSH16 RP0 ; main.c:2273      PUSH16 RP0
.org 0x5743
    LDI16 RP0,0x884D ; main.c:2274      LDI16 RP0,c_656E747279
.org 0x5747
    PUSH16 RP0 ; main.c:2275      PUSH16 RP0
.org 0x5749
    CALL 0x3D0E ; main.c:2276      CALL c_63616368655F72656164
.org 0x574C
    ADJSP +6 ; main.c:2277      ADJSP +6
.org 0x574E
    OR R0,R1 ; main.c:2278      OR R0,R1
.org 0x5750
    BEQ +7 ; main.c:2279      BEQ L_231
.org 0x5752
    LDI16 RP0,0x0000 ; main.c:2281      LDI16 RP0,0
.org 0x5756
    JMP 0x5918 ; main.c:2282      JMP L_220
.org 0x5759
    LDI16 RP0,0x884D ; main.c:2285      LDI16 RP0,c_656E747279
.org 0x575D
    LDI16 RP1,0x000B ; main.c:2286      LDI16 RP1,0x000B
.org 0x5761
    ADD16 RP0,RP1 ; main.c:2287      ADD16 RP0,RP1
.org 0x5763
    LDX R0,[RP0] ; main.c:2288      LDX R0,[RP0]
.org 0x5765
    LDI R1,0x00 ; main.c:2289      LDI R1,0
.org 0x5768
    ANDI R0,0x10 ; main.c:2290      ANDI R0,16
.org 0x576B
    LDI R1,0x00 ; main.c:2291      LDI R1,0
.org 0x576E
    OR R0,R1 ; main.c:2292      OR R0,R1
.org 0x5770
    LDI16 RP0,0x0000 ; main.c:2293      LDI16 RP0,0
.org 0x5774
    BNE +2 ; main.c:2294      BNE +2
.org 0x5776
    INC16 RP0 ; main.c:2295      INC16 RP0
.org 0x5778
    OR R0,R1 ; main.c:2296      OR R0,R1
.org 0x577A
    BEQ +7 ; main.c:2297      BEQ L_233
.org 0x577C
    LDI16 RP0,0x0000 ; main.c:2299      LDI16 RP0,0
.org 0x5780
    JMP 0x5918 ; main.c:2300      JMP L_220
.org 0x5783
    LDI16 RP0,0x0008 ; main.c:2303      LDI16 RP0,8
.org 0x5787
    ADD16 RP0,RP3 ; main.c:2304      ADD16 RP0,RP3
.org 0x5789
    PUSH16 RP0 ; main.c:2305      PUSH16 RP0
.org 0x578B
    LDI16 RP0,0x884D ; main.c:2306      LDI16 RP0,c_656E747279
.org 0x578F
    PUSH16 RP0 ; main.c:2307      PUSH16 RP0
.org 0x5791
    CALL 0x27E0 ; main.c:2308      CALL c_656E7472795F636C7573746572
.org 0x5794
    ADJSP +4 ; main.c:2309      ADJSP +4
.org 0x5796
    LDI16 RP0,0x0008 ; main.c:2310      LDI16 RP0,8
.org 0x579A
    ADD16 RP0,RP3 ; main.c:2311      ADD16 RP0,RP3
.org 0x579C
    MOV16 RP1,RP3 ; main.c:2312      MOV16 RP1,RP3
.org 0x579E
    CALL 0x631E ; main.c:2313      CALL __os_copy4
.org 0x57A1
    MOV16 RP0,RP3 ; main.c:2314      MOV16 RP0,RP3
.org 0x57A3
    LDI16 RP1,0x0008 ; main.c:2315      LDI16 RP1,8
.org 0x57A7
    ADD16 RP1,RP3 ; main.c:2316      ADD16 RP1,RP3
.org 0x57A9
    CALL 0x631E ; main.c:2317      CALL __os_copy4
.org 0x57AC
    MOV16 RP0,RP1 ; main.c:2318      MOV16 RP0,RP1
.org 0x57AE
    PUSH16 RP0 ; main.c:2319      PUSH16 RP0
.org 0x57B0
    LDI16 RP0,0x0003 ; main.c:2320      LDI16 RP0,0x0003
.org 0x57B4
    MOV16 RP2,RP0 ; main.c:2321      MOV16 RP2,RP0
.org 0x57B6
    LDI16 RP0,0x000C ; main.c:2322      LDI16 RP0,12
.org 0x57BA
    ADD16 RP0,RP3 ; main.c:2323      ADD16 RP0,RP3
.org 0x57BC
    STX16 [RP0],RP2 ; main.c:2324      STX16 [RP0],RP2
.org 0x57BE
    LDI16 RP1,0x0000 ; main.c:2325      LDI16 RP1,0
.org 0x57C2
    TEST R5,R5 ; main.c:2326      TEST R5,R5
.org 0x57C4
    BPL +4 ; main.c:2327      BPL +4
.org 0x57C6
    LDI16 RP1,0xFFFF ; main.c:2328      LDI16 RP1,65535
.org 0x57CA
    STXI16 [RP0+2],RP1 ; main.c:2329      STXI16 [RP0+2],RP1
.org 0x57CD
    MOV16 RP1,RP0 ; main.c:2330      MOV16 RP1,RP0
.org 0x57CF
    POP16 RP0 ; main.c:2331      POP16 RP0
.org 0x57D1
    PUSH16 RP3 ; main.c:2332      PUSH16 RP3
.org 0x57D3
    LDXI16 RP2,[RP0+2] ; main.c:2333      LDXI16 RP2,[RP0+2]
.org 0x57D6
    LDXI16 RP3,[RP1+2] ; main.c:2334      LDXI16 RP3,[RP1+2]
.org 0x57D9
    CMP16 RP2,RP3 ; main.c:2335      CMP16 RP2,RP3
.org 0x57DB
    BLO +16 ; main.c:2336      BLO L_239
.org 0x57DD
    BNE +20 ; main.c:2337      BNE L_240
.org 0x57DF
    LDXI16 RP2,[RP0+0] ; main.c:2338      LDXI16 RP2,[RP0+0]
.org 0x57E2
    LDXI16 RP3,[RP1+0] ; main.c:2339      LDXI16 RP3,[RP1+0]
.org 0x57E5
    CMP16 RP2,RP3 ; main.c:2340      CMP16 RP2,RP3
.org 0x57E7
    BLO +4 ; main.c:2341      BLO L_239
.org 0x57E9
    BNE +8 ; main.c:2342      BNE L_240
.org 0x57EB
    JR +12 ; main.c:2343      JR L_241
.org 0x57ED
    LDI16 RP0,0x0001 ; main.c:2345      LDI16 RP0,1
.org 0x57F1
    JR +10 ; main.c:2346      JR L_242
.org 0x57F3
    LDI16 RP0,0x0000 ; main.c:2348      LDI16 RP0,0
.org 0x57F7
    JR +4 ; main.c:2349      JR L_242
.org 0x57F9
    LDI16 RP0,0x0000 ; main.c:2351      LDI16 RP0,0
.org 0x57FD
    POP16 RP3 ; main.c:2353      POP16 RP3
.org 0x57FF
    OR R0,R1 ; main.c:2354      OR R0,R1
.org 0x5801
    BNE +50 ; main.c:2355      BNE L_237
.org 0x5803
    MOV16 RP0,RP3 ; main.c:2357      MOV16 RP0,RP3
.org 0x5805
    LDI16 RP1,0x0010 ; main.c:2358      LDI16 RP1,16
.org 0x5809
    ADD16 RP1,RP3 ; main.c:2359      ADD16 RP1,RP3
.org 0x580B
    CALL 0x631E ; main.c:2360      CALL __os_copy4
.org 0x580E
    MOV16 RP0,RP1 ; main.c:2361      MOV16 RP0,RP1
.org 0x5810
    LDXI16 RP1,[RP0+0] ; main.c:2362      LDXI16 RP1,[RP0+0]
.org 0x5813
    PUSH16 RP1 ; main.c:2363      PUSH16 RP1
.org 0x5815
    LDXI16 RP1,[RP0+2] ; main.c:2364      LDXI16 RP1,[RP0+2]
.org 0x5818
    PUSH16 RP1 ; main.c:2365      PUSH16 RP1
.org 0x581A
    CALL 0x2B51 ; main.c:2366      CALL c_6C6567616C
.org 0x581D
    ADJSP +4 ; main.c:2367      ADJSP +4
.org 0x581F
    OR R0,R1 ; main.c:2368      OR R0,R1
.org 0x5821
    LDI16 RP0,0x0000 ; main.c:2369      LDI16 RP0,0
.org 0x5825
    BNE +2 ; main.c:2370      BNE +2
.org 0x5827
    INC16 RP0 ; main.c:2371      INC16 RP0
.org 0x5829
    OR R0,R1 ; main.c:2372      OR R0,R1
.org 0x582B
    LDI16 RP0,0x0000 ; main.c:2373      LDI16 RP0,0
.org 0x582F
    BEQ +2 ; main.c:2374      BEQ +2
.org 0x5831
    INC16 RP0 ; main.c:2375      INC16 RP0
.org 0x5833
    JR +4 ; main.c:2376      JR L_238
.org 0x5835
    LDI16 RP0,0x0001 ; main.c:2378      LDI16 RP0,1
.org 0x5839
    OR R0,R1 ; main.c:2380      OR R0,R1
.org 0x583B
    BEQ +7 ; main.c:2381      BEQ L_235
.org 0x583D
    LDI16 RP0,0x0000 ; main.c:2383      LDI16 RP0,0
.org 0x5841
    JMP 0x5918 ; main.c:2384      JMP L_220
.org 0x5844
    LDI16 RP0,0x8849 ; main.c:2387      LDI16 RP0,c_6465707468
.org 0x5848
    LD R2,[0x8848] ; main.c:2388      LD R2,[c_616374697665]
.org 0x584C
    LDI R3,0x00 ; main.c:2389      LDI R3,0
.org 0x584F
    ADD16 RP0,RP1 ; main.c:2390      ADD16 RP0,RP1
.org 0x5851
    PUSH16 RP0 ; main.c:2391      PUSH16 RP0
.org 0x5853
    LDX R0,[RP0] ; main.c:2392      LDX R0,[RP0]
.org 0x5855
    LDI R1,0x00 ; main.c:2393      LDI R1,0
.org 0x5858
    INC16 RP0 ; main.c:2394      INC16 RP0
.org 0x585A
    LDI R1,0x00 ; main.c:2395      LDI R1,0
.org 0x585D
    POP16 RP1 ; main.c:2396      POP16 RP1
.org 0x585F
    STX [RP1],R0 ; main.c:2397      STX [RP1],R0
.org 0x5861
    LDI16 RP0,0x888D ; main.c:2398      LDI16 RP0,c_7061746873
.org 0x5865
    PUSH16 RP0 ; main.c:2399      PUSH16 RP0
.org 0x5867
    LD R0,[0x8848] ; main.c:2400      LD R0,[c_616374697665]
.org 0x586B
    LDI R1,0x00 ; main.c:2401      LDI R1,0
.org 0x586E
    LDI R2,0x04 ; main.c:2402      LDI R2,4
.org 0x5871
    SHL R0 ; main.c:2404      SHL R0
.org 0x5873
    RCL R1 ; main.c:2405      RCL R1
.org 0x5875
    DEC R2 ; main.c:2406      DEC R2
.org 0x5877
    BNE -8 ; main.c:2407      BNE L_243
.org 0x5879
    PUSH16 RP0 ; main.c:2408      PUSH16 RP0
.org 0x587B
    LDI16 RP0,0x8849 ; main.c:2409      LDI16 RP0,c_6465707468
.org 0x587F
    LD R2,[0x8848] ; main.c:2410      LD R2,[c_616374697665]
.org 0x5883
    LDI R3,0x00 ; main.c:2411      LDI R3,0
.org 0x5886
    ADD16 RP0,RP1 ; main.c:2412      ADD16 RP0,RP1
.org 0x5888
    LDX R0,[RP0] ; main.c:2413      LDX R0,[RP0]
.org 0x588A
    LDI R1,0x00 ; main.c:2414      LDI R1,0
.org 0x588D
    MOV16 RP1,RP0 ; main.c:2415      MOV16 RP1,RP0
.org 0x588F
    POP16 RP0 ; main.c:2416      POP16 RP0
.org 0x5891
    ADD16 RP0,RP1 ; main.c:2417      ADD16 RP0,RP1
.org 0x5893
    MOV16 RP1,RP0 ; main.c:2418      MOV16 RP1,RP0
.org 0x5895
    POP16 RP0 ; main.c:2419      POP16 RP0
.org 0x5897
    ADD16 RP1,RP1 ; main.c:2420      ADD16 RP1,RP1
.org 0x5899
    ADD16 RP1,RP1 ; main.c:2421      ADD16 RP1,RP1
.org 0x589B
    ADD16 RP0,RP1 ; main.c:2422      ADD16 RP0,RP1
.org 0x589D
    PUSH16 RP0 ; main.c:2423      PUSH16 RP0
.org 0x589F
    MOV16 RP0,RP3 ; main.c:2424      MOV16 RP0,RP3
.org 0x58A1
    LDI16 RP1,0x0008 ; main.c:2425      LDI16 RP1,8
.org 0x58A5
    ADD16 RP1,RP3 ; main.c:2426      ADD16 RP1,RP3
.org 0x58A7
    CALL 0x631E ; main.c:2427      CALL __os_copy4
.org 0x58AA
    MOV16 RP0,RP1 ; main.c:2428      MOV16 RP0,RP1
.org 0x58AC
    POP16 RP1 ; main.c:2429      POP16 RP1
.org 0x58AE
    CALL 0x631E ; main.c:2430      CALL __os_copy4
.org 0x58B1
    LDI16 RP0,0x8915 ; main.c:2432      LDI16 RP0,c_706174685F6E616D6573
.org 0x58B5
    PUSH16 RP0 ; main.c:2433      PUSH16 RP0
.org 0x58B7
    LD R0,[0x8848] ; main.c:2434      LD R0,[c_616374697665]
.org 0x58BB
    LDI R1,0x00 ; main.c:2435      LDI R1,0
.org 0x58BE
    LDI R2,0x04 ; main.c:2436      LDI R2,4
.org 0x58C1
    SHL R0 ; main.c:2438      SHL R0
.org 0x58C3
    RCL R1 ; main.c:2439      RCL R1
.org 0x58C5
    DEC R2 ; main.c:2440      DEC R2
.org 0x58C7
    BNE -8 ; main.c:2441      BNE L_244
.org 0x58C9
    PUSH16 RP0 ; main.c:2442      PUSH16 RP0
.org 0x58CB
    LDI16 RP0,0x8849 ; main.c:2443      LDI16 RP0,c_6465707468
.org 0x58CF
    LD R2,[0x8848] ; main.c:2444      LD R2,[c_616374697665]
.org 0x58D3
    LDI R3,0x00 ; main.c:2445      LDI R3,0
.org 0x58D6
    ADD16 RP0,RP1 ; main.c:2446      ADD16 RP0,RP1
.org 0x58D8
    LDX R0,[RP0] ; main.c:2447      LDX R0,[RP0]
.org 0x58DA
    LDI R1,0x00 ; main.c:2448      LDI R1,0
.org 0x58DD
    MOV16 RP1,RP0 ; main.c:2449      MOV16 RP1,RP0
.org 0x58DF
    POP16 RP0 ; main.c:2450      POP16 RP0
.org 0x58E1
    ADD16 RP0,RP1 ; main.c:2451      ADD16 RP0,RP1
.org 0x58E3
    LDI16 RP1,0x000D ; main.c:2452      LDI16 RP1,0x000D
.org 0x58E7
    CALL 0x62A8 ; main.c:2453      CALL __mul
.org 0x58EA
    MOV16 RP1,RP0 ; main.c:2454      MOV16 RP1,RP0
.org 0x58EC
    POP16 RP0 ; main.c:2455      POP16 RP0
.org 0x58EE
    ADD16 RP0,RP1 ; main.c:2456      ADD16 RP0,RP1
.org 0x58F0
    STXI16 [RP3+4],RP0 ; main.c:2457      STXI16 [RP3+4],RP0
.org 0x58F3
    LDI16 RP0,0x884D ; main.c:2458      LDI16 RP0,c_656E747279
.org 0x58F7
    PUSH16 RP0 ; main.c:2459      PUSH16 RP0
.org 0x58F9
    LDXI16 RP0,[RP3+4] ; main.c:2460      LDXI16 RP0,[RP3+4]
.org 0x58FC
    PUSH16 RP0 ; main.c:2461      PUSH16 RP0
.org 0x58FE
    CALL 0x44C9 ; main.c:2462      CALL c_646973706C61795F6E616D65
.org 0x5901
    ADJSP +4 ; main.c:2463      ADJSP +4
.org 0x5903
    LD R0,[0x8848] ; main.c:2464      LD R0,[c_616374697665]
.org 0x5907
    LDI R1,0x00 ; main.c:2465      LDI R1,0
.org 0x590A
    LDI R1,0x00 ; main.c:2466      LDI R1,0
.org 0x590D
    PUSH16 RP0 ; main.c:2467      PUSH16 RP0
.org 0x590F
    CALL 0x442B ; main.c:2468      CALL c_72656672657368
.org 0x5912
    ADJSP +2 ; main.c:2469      ADJSP +2
.org 0x5914
    LDI16 RP0,0x0000 ; main.c:2471      LDI16 RP0,0
.org 0x5918
    LDI16 RP1,0x0014 ; main.c:2473      LDI16 RP1,20
.org 0x591C
    ADD16 RP3,RP1 ; main.c:2474      ADD16 RP3,RP1
.org 0x591E
    RET ; main.c:2475      RET
.org 0x591F
    LDI16 RP1,0x000C ; main.c:2479      LDI16 RP1,12
.org 0x5923
    SUB16 RP3,RP1 ; main.c:2480      SUB16 RP3,RP1
.org 0x5925
    LDI16 RP1,0xA000 ; main.c:2481      LDI16 RP1,0xA000
.org 0x5929
    CMP16 RP3,RP1 ; main.c:2482      CMP16 RP3,RP1
.org 0x592B
    BHS +3 ; main.c:2483      BHS +3
.org 0x592D
    JMP 0x62A5 ; main.c:2484      JMP __frame_fault
.org 0x5930
    LDI16 RP0,0x8849 ; main.c:2487      LDI16 RP0,c_6465707468
.org 0x5934
    LD R2,[0x8848] ; main.c:2488      LD R2,[c_616374697665]
.org 0x5938
    LDI R3,0x00 ; main.c:2489      LDI R3,0
.org 0x593B
    ADD16 RP0,RP1 ; main.c:2490      ADD16 RP0,RP1
.org 0x593D
    LDX R0,[RP0] ; main.c:2491      LDX R0,[RP0]
.org 0x593F
    LDI R1,0x00 ; main.c:2492      LDI R1,0
.org 0x5942
    OR R0,R1 ; main.c:2493      OR R0,R1
.org 0x5944
    BNE +3 ; main.c:2494      BNE +3
.org 0x5946
    JMP 0x59D7 ; main.c:2495      JMP L_248
.org 0x5949
    LDI16 RP0,0x888D ; main.c:2496      LDI16 RP0,c_7061746873
.org 0x594D
    PUSH16 RP0 ; main.c:2497      PUSH16 RP0
.org 0x594F
    LD R0,[0x8848] ; main.c:2498      LD R0,[c_616374697665]
.org 0x5953
    LDI R1,0x00 ; main.c:2499      LDI R1,0
.org 0x5956
    LDI R2,0x04 ; main.c:2500      LDI R2,4
.org 0x5959
    SHL R0 ; main.c:2502      SHL R0
.org 0x595B
    RCL R1 ; main.c:2503      RCL R1
.org 0x595D
    DEC R2 ; main.c:2504      DEC R2
.org 0x595F
    BNE -8 ; main.c:2505      BNE L_251
.org 0x5961
    PUSH16 RP0 ; main.c:2506      PUSH16 RP0
.org 0x5963
    LDI16 RP0,0x8849 ; main.c:2507      LDI16 RP0,c_6465707468
.org 0x5967
    LD R2,[0x8848] ; main.c:2508      LD R2,[c_616374697665]
.org 0x596B
    LDI R3,0x00 ; main.c:2509      LDI R3,0
.org 0x596E
    ADD16 RP0,RP1 ; main.c:2510      ADD16 RP0,RP1
.org 0x5970
    LDX R0,[RP0] ; main.c:2511      LDX R0,[RP0]
.org 0x5972
    LDI R1,0x00 ; main.c:2512      LDI R1,0
.org 0x5975
    MOV16 RP1,RP0 ; main.c:2513      MOV16 RP1,RP0
.org 0x5977
    POP16 RP0 ; main.c:2514      POP16 RP0
.org 0x5979
    ADD16 RP0,RP1 ; main.c:2515      ADD16 RP0,RP1
.org 0x597B
    MOV16 RP1,RP0 ; main.c:2516      MOV16 RP1,RP0
.org 0x597D
    POP16 RP0 ; main.c:2517      POP16 RP0
.org 0x597F
    ADD16 RP1,RP1 ; main.c:2518      ADD16 RP1,RP1
.org 0x5981
    ADD16 RP1,RP1 ; main.c:2519      ADD16 RP1,RP1
.org 0x5983
    ADD16 RP0,RP1 ; main.c:2520      ADD16 RP0,RP1
.org 0x5985
    PUSH16 RP0 ; main.c:2521      PUSH16 RP0
.org 0x5987
    LDI16 RP0,0x0000 ; main.c:2522      LDI16 RP0,0x0000
.org 0x598B
    MOV16 RP2,RP0 ; main.c:2523      MOV16 RP2,RP0
.org 0x598D
    LDI16 RP0,0x0008 ; main.c:2524      LDI16 RP0,8
.org 0x5991
    ADD16 RP0,RP3 ; main.c:2525      ADD16 RP0,RP3
.org 0x5993
    STX16 [RP0],RP2 ; main.c:2526      STX16 [RP0],RP2
.org 0x5995
    LDI16 RP1,0x0000 ; main.c:2527      LDI16 RP1,0
.org 0x5999
    TEST R5,R5 ; main.c:2528      TEST R5,R5
.org 0x599B
    BPL +4 ; main.c:2529      BPL +4
.org 0x599D
    LDI16 RP1,0xFFFF ; main.c:2530      LDI16 RP1,65535
.org 0x59A1
    STXI16 [RP0+2],RP1 ; main.c:2531      STXI16 [RP0+2],RP1
.org 0x59A4
    POP16 RP1 ; main.c:2532      POP16 RP1
.org 0x59A6
    CALL 0x631E ; main.c:2533      CALL __os_copy4
.org 0x59A9
    LDI16 RP0,0x8849 ; main.c:2534      LDI16 RP0,c_6465707468
.org 0x59AD
    LD R2,[0x8848] ; main.c:2535      LD R2,[c_616374697665]
.org 0x59B1
    LDI R3,0x00 ; main.c:2536      LDI R3,0
.org 0x59B4
    ADD16 RP0,RP1 ; main.c:2537      ADD16 RP0,RP1
.org 0x59B6
    PUSH16 RP0 ; main.c:2538      PUSH16 RP0
.org 0x59B8
    LDX R0,[RP0] ; main.c:2539      LDX R0,[RP0]
.org 0x59BA
    LDI R1,0x00 ; main.c:2540      LDI R1,0
.org 0x59BD
    DEC16 RP0 ; main.c:2541      DEC16 RP0
.org 0x59BF
    LDI R1,0x00 ; main.c:2542      LDI R1,0
.org 0x59C2
    POP16 RP1 ; main.c:2543      POP16 RP1
.org 0x59C4
    STX [RP1],R0 ; main.c:2544      STX [RP1],R0
.org 0x59C6
    LD R0,[0x8848] ; main.c:2545      LD R0,[c_616374697665]
.org 0x59CA
    LDI R1,0x00 ; main.c:2546      LDI R1,0
.org 0x59CD
    LDI R1,0x00 ; main.c:2547      LDI R1,0
.org 0x59D0
    PUSH16 RP0 ; main.c:2548      PUSH16 RP0
.org 0x59D2
    CALL 0x442B ; main.c:2549      CALL c_72656672657368
.org 0x59D5
    ADJSP +2 ; main.c:2550      ADJSP +2
.org 0x59D7
    LDI16 RP0,0x0000 ; main.c:2554      LDI16 RP0,0
.org 0x59DB
    LDI16 RP1,0x000C ; main.c:2556      LDI16 RP1,12
.org 0x59DF
    ADD16 RP3,RP1 ; main.c:2557      ADD16 RP3,RP1
.org 0x59E1
    RET ; main.c:2558      RET
.org 0x59E2
    LDI16 RP1,0x0008 ; main.c:2562      LDI16 RP1,8
.org 0x59E6
    SUB16 RP3,RP1 ; main.c:2563      SUB16 RP3,RP1
.org 0x59E8
    LDI16 RP1,0xA000 ; main.c:2564      LDI16 RP1,0xA000
.org 0x59EC
    CMP16 RP3,RP1 ; main.c:2565      CMP16 RP3,RP1
.org 0x59EE
    BHS +3 ; main.c:2566      BHS +3
.org 0x59F0
    JMP 0x62A5 ; main.c:2567      JMP __frame_fault
.org 0x59F3
    LDI16 RP0,0x0000 ; main.c:2569      LDI16 RP0,0x0000
.org 0x59F7
    LDI R1,0x00 ; main.c:2570      LDI R1,0
.org 0x59FA
    PUSH16 RP0 ; main.c:2571      PUSH16 RP0
.org 0x59FC
    CALL 0x6522 ; main.c:2572      CALL c_647261775F70616E656C
.org 0x59FF
    ADJSP +2 ; main.c:2573      ADJSP +2
.org 0x5A01
    LDI16 RP0,0x0001 ; main.c:2574      LDI16 RP0,0x0001
.org 0x5A05
    LDI R1,0x00 ; main.c:2575      LDI R1,0
.org 0x5A08
    PUSH16 RP0 ; main.c:2576      PUSH16 RP0
.org 0x5A0A
    CALL 0x6522 ; main.c:2577      CALL c_647261775F70616E656C
.org 0x5A0D
    ADJSP +2 ; main.c:2578      ADJSP +2
.org 0x5A0F
    CALL 0x64E6 ; main.c:2579      CALL c_647261775F737461747573
.org 0x5A12
    LDI16 RP0,0x0000 ; main.c:2581      LDI16 RP0,0
.org 0x5A16
    LDI16 RP1,0x0008 ; main.c:2583      LDI16 RP1,8
.org 0x5A1A
    ADD16 RP3,RP1 ; main.c:2584      ADD16 RP3,RP1
.org 0x5A1C
    RET ; main.c:2585      RET
.org 0x5A1D
    LDI16 RP1,0x000C ; main.c:2589      LDI16 RP1,12
.org 0x5A21
    SUB16 RP3,RP1 ; main.c:2590      SUB16 RP3,RP1
.org 0x5A23
    LDI16 RP1,0xA000 ; main.c:2591      LDI16 RP1,0xA000
.org 0x5A27
    CMP16 RP3,RP1 ; main.c:2592      CMP16 RP3,RP1
.org 0x5A29
    BHS +3 ; main.c:2593      BHS +3
.org 0x5A2B
    JMP 0x62A5 ; main.c:2594      JMP __frame_fault
.org 0x5A2E
    CALL 0x0F91 ; main.c:2599      CALL c_61686E385F746578745F7265736574
.org 0x5A31
    CALL 0x4FE4 ; main.c:2600      CALL fn_theme_88
.org 0x5A34
    CALL 0x4DD6 ; main.c:2601      CALL c_6368726F6D65
.org 0x5A37
    CALL 0x1BBE ; main.c:2603      CALL c_6469736B5F6D6F756E74
.org 0x5A3A
    ST16 [0x8ADE],RP0 ; main.c:2604      ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
.org 0x5A3E
    LD16 RP0,[0x8ADE] ; main.c:2606      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x5A42
    OR R0,R1 ; main.c:2607      OR R0,R1
.org 0x5A44
    LDI16 RP0,0x0000 ; main.c:2608      LDI16 RP0,0
.org 0x5A48
    BNE +2 ; main.c:2609      BNE +2
.org 0x5A4A
    INC16 RP0 ; main.c:2610      INC16 RP0
.org 0x5A4C
    OR R0,R1 ; main.c:2611      OR R0,R1
.org 0x5A4E
    BEQ +31 ; main.c:2612      BEQ L_262
.org 0x5A50
    CALL 0x0F8B ; main.c:2614      CALL c_61686E385F62616E6B5F636F756E74
.org 0x5A53
    LDI16 RP1,0x0078 ; main.c:2615      LDI16 RP1,0x0078
.org 0x5A57
    CMP16 RP0,RP1 ; main.c:2616      CMP16 RP0,RP1
.org 0x5A59
    LDI16 RP0,0x0001 ; main.c:2617      LDI16 RP0,1
.org 0x5A5D
    BLO +4 ; main.c:2618      BLO +4
.org 0x5A5F
    LDI16 RP0,0x0000 ; main.c:2619      LDI16 RP0,0
.org 0x5A63
    OR R0,R1 ; main.c:2620      OR R0,R1
.org 0x5A65
    LDI16 RP0,0x0000 ; main.c:2621      LDI16 RP0,0
.org 0x5A69
    BEQ +2 ; main.c:2622      BEQ +2
.org 0x5A6B
    INC16 RP0 ; main.c:2623      INC16 RP0
.org 0x5A6D
    JR +4 ; main.c:2624      JR L_263
.org 0x5A6F
    LDI16 RP0,0x0000 ; main.c:2626      LDI16 RP0,0
.org 0x5A73
    OR R0,R1 ; main.c:2628      OR R0,R1
.org 0x5A75
    BEQ +8 ; main.c:2629      BEQ L_260
.org 0x5A77
    LDI16 RP0,0x7209 ; main.c:2631      LDI16 RP0,0x7209
.org 0x5A7B
    ST16 [0x8ADE],RP0 ; main.c:2632      ST16 [c_636F6D6D616E6465725F6D6F756E745F726573756C74+0],RP0
.org 0x5A7F
    LD16 RP0,[0x8ADE] ; main.c:2635      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x5A83
    OR R0,R1 ; main.c:2636      OR R0,R1
.org 0x5A85
    BEQ +19 ; main.c:2637      BEQ L_264
.org 0x5A87
    LDI16 RP0,0x6423 ; main.c:2639      LDI16 RP0,str_7
.org 0x5A8B
    PUSH16 RP0 ; main.c:2640      PUSH16 RP0
.org 0x5A8D
    LD16 RP0,[0x8ADE] ; main.c:2641      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x5A91
    PUSH16 RP0 ; main.c:2642      PUSH16 RP0
.org 0x5A93
    CALL 0x4C92 ; main.c:2643      CALL c_7365745F737461747573
.org 0x5A96
    ADJSP +4 ; main.c:2644      ADJSP +4
.org 0x5A98
    JR +117 ; main.c:2646      JR L_265
.org 0x5A9A
    LDI16 RP0,0x888D ; main.c:2649      LDI16 RP0,c_7061746873
.org 0x5A9E
    PUSH16 RP0 ; main.c:2650      PUSH16 RP0
.org 0x5AA0
    LDI16 RP0,0x0002 ; main.c:2651      LDI16 RP0,0x0002
.org 0x5AA4
    MOV16 RP2,RP0 ; main.c:2652      MOV16 RP2,RP0
.org 0x5AA6
    LDI16 RP0,0x0008 ; main.c:2653      LDI16 RP0,8
.org 0x5AAA
    ADD16 RP0,RP3 ; main.c:2654      ADD16 RP0,RP3
.org 0x5AAC
    STX16 [RP0],RP2 ; main.c:2655      STX16 [RP0],RP2
.org 0x5AAE
    LDI16 RP1,0x0000 ; main.c:2656      LDI16 RP1,0
.org 0x5AB2
    TEST R5,R5 ; main.c:2657      TEST R5,R5
.org 0x5AB4
    BPL +4 ; main.c:2658      BPL +4
.org 0x5AB6
    LDI16 RP1,0xFFFF ; main.c:2659      LDI16 RP1,65535
.org 0x5ABA
    STXI16 [RP0+2],RP1 ; main.c:2660      STXI16 [RP0+2],RP1
.org 0x5ABD
    POP16 RP1 ; main.c:2661      POP16 RP1
.org 0x5ABF
    CALL 0x631E ; main.c:2662      CALL __os_copy4
.org 0x5AC2
    LDI16 RP0,0x888D ; main.c:2663      LDI16 RP0,c_7061746873
.org 0x5AC6
    LDI16 RP1,0x0040 ; main.c:2664      LDI16 RP1,0x0040
.org 0x5ACA
    ADD16 RP0,RP1 ; main.c:2665      ADD16 RP0,RP1
.org 0x5ACC
    PUSH16 RP0 ; main.c:2666      PUSH16 RP0
.org 0x5ACE
    LDI16 RP0,0x0002 ; main.c:2667      LDI16 RP0,0x0002
.org 0x5AD2
    MOV16 RP2,RP0 ; main.c:2668      MOV16 RP2,RP0
.org 0x5AD4
    LDI16 RP0,0x0008 ; main.c:2669      LDI16 RP0,8
.org 0x5AD8
    ADD16 RP0,RP3 ; main.c:2670      ADD16 RP0,RP3
.org 0x5ADA
    STX16 [RP0],RP2 ; main.c:2671      STX16 [RP0],RP2
.org 0x5ADC
    LDI16 RP1,0x0000 ; main.c:2672      LDI16 RP1,0
.org 0x5AE0
    TEST R5,R5 ; main.c:2673      TEST R5,R5
.org 0x5AE2
    BPL +4 ; main.c:2674      BPL +4
.org 0x5AE4
    LDI16 RP1,0xFFFF ; main.c:2675      LDI16 RP1,65535
.org 0x5AE8
    STXI16 [RP0+2],RP1 ; main.c:2676      STXI16 [RP0+2],RP1
.org 0x5AEB
    POP16 RP1 ; main.c:2677      POP16 RP1
.org 0x5AED
    CALL 0x631E ; main.c:2678      CALL __os_copy4
.org 0x5AF0
    LDI16 RP0,0x0000 ; main.c:2679      LDI16 RP0,0x0000
.org 0x5AF4
    LDI R1,0x00 ; main.c:2680      LDI R1,0
.org 0x5AF7
    PUSH16 RP0 ; main.c:2681      PUSH16 RP0
.org 0x5AF9
    CALL 0x442B ; main.c:2682      CALL c_72656672657368
.org 0x5AFC
    ADJSP +2 ; main.c:2683      ADJSP +2
.org 0x5AFE
    LDI16 RP0,0x0001 ; main.c:2684      LDI16 RP0,0x0001
.org 0x5B02
    LDI R1,0x00 ; main.c:2685      LDI R1,0
.org 0x5B05
    PUSH16 RP0 ; main.c:2686      PUSH16 RP0
.org 0x5B07
    CALL 0x442B ; main.c:2687      CALL c_72656672657368
.org 0x5B0A
    ADJSP +2 ; main.c:2688      ADJSP +2
.org 0x5B0C
    CALL 0x59E2 ; main.c:2689      CALL fn_draw_92
.org 0x5B0F
    LDI16 RP0,0x0001 ; main.c:2694      LDI16 RP0,0x0001
.org 0x5B13
    OR R0,R1 ; main.c:2695      OR R0,R1
.org 0x5B15
    BNE +3 ; main.c:2696      BNE +3
.org 0x5B17
    JMP 0x6294 ; main.c:2697      JMP L_271
.org 0x5B1A
    CALL 0x4936 ; main.c:2699      CALL c_6B65795F77616974
.org 0x5B1D
    STXI16 [RP3+0],RP0 ; main.c:2700      STXI16 [RP3+0],RP0
.org 0x5B20
    LDI16 RP0,0x0001 ; main.c:2701      LDI16 RP0,0x0001
.org 0x5B24
    LDI R1,0x00 ; main.c:2702      LDI R1,0
.org 0x5B27
    STXI [RP3+2],R0 ; main.c:2703      STXI [RP3+2],R0
.org 0x5B2A
    LDXI16 RP0,[RP3+0] ; main.c:2705      LDXI16 RP0,[RP3+0]
.org 0x5B2D
    LDI16 RP1,0x0009 ; main.c:2706      LDI16 RP1,0x0009
.org 0x5B31
    CMP16 RP0,RP1 ; main.c:2707      CMP16 RP0,RP1
.org 0x5B33
    BEQ +31 ; main.c:2708      BEQ L_275
.org 0x5B35
    LDXI16 RP0,[RP3+0] ; main.c:2710      LDXI16 RP0,[RP3+0]
.org 0x5B38
    LDI16 RP1,0x0076 ; main.c:2711      LDI16 RP1,0x0076
.org 0x5B3C
    CMP16 RP0,RP1 ; main.c:2712      CMP16 RP0,RP1
.org 0x5B3E
    LDI16 RP0,0x0001 ; main.c:2713      LDI16 RP0,1
.org 0x5B42
    BEQ +4 ; main.c:2714      BEQ +4
.org 0x5B44
    LDI16 RP0,0x0000 ; main.c:2715      LDI16 RP0,0
.org 0x5B48
    OR R0,R1 ; main.c:2716      OR R0,R1
.org 0x5B4A
    LDI16 RP0,0x0000 ; main.c:2717      LDI16 RP0,0
.org 0x5B4E
    BEQ +2 ; main.c:2718      BEQ +2
.org 0x5B50
    INC16 RP0 ; main.c:2719      INC16 RP0
.org 0x5B52
    JR +4 ; main.c:2720      JR L_276
.org 0x5B54
    LDI16 RP0,0x0001 ; main.c:2722      LDI16 RP0,1
.org 0x5B58
    OR R0,R1 ; main.c:2724      OR R0,R1
.org 0x5B5A
    BEQ +10 ; main.c:2725      BEQ L_273
.org 0x5B5C
    CALL 0x0F91 ; main.c:2727      CALL c_61686E385F746578745F7265736574
.org 0x5B5F
    LDI16 RP0,0x0000 ; main.c:2728      LDI16 RP0,0x0000
.org 0x5B63
    JMP 0x629E ; main.c:2729      JMP L_255
.org 0x5B66
    LD16 RP0,[0x8ADE] ; main.c:2733      LD16 RP0,[c_636F6D6D616E6465725F6D6F756E745F726573756C74]
.org 0x5B6A
    OR R0,R1 ; main.c:2734      OR R0,R1
.org 0x5B6C
    BEQ +3 ; main.c:2735      BEQ L_278
.org 0x5B6E
    JMP 0x6291 ; main.c:2737      JMP L_270
.org 0x5B71
    LDXI16 RP0,[RP3+0] ; main.c:2740      LDXI16 RP0,[RP3+0]
.org 0x5B74
    LDI16 RP1,0x000D ; main.c:2741      LDI16 RP1,0x000D
.org 0x5B78
    CMP16 RP0,RP1 ; main.c:2742      CMP16 RP0,RP1
.org 0x5B7A
    BNE +23 ; main.c:2743      BNE L_280
.org 0x5B7C
    LDI16 RP0,0x0001 ; main.c:2745      LDI16 RP0,0x0001
.org 0x5B80
    LD R2,[0x8848] ; main.c:2746      LD R2,[c_616374697665]
.org 0x5B84
    LDI R3,0x00 ; main.c:2747      LDI R3,0
.org 0x5B87
    SUB16 RP0,RP1 ; main.c:2748      SUB16 RP0,RP1
.org 0x5B89
    LDI R1,0x00 ; main.c:2749      LDI R1,0
.org 0x5B8C
    ST [0x8848],R0 ; main.c:2750      ST [c_616374697665+0],R0
.org 0x5B90
    JMP 0x61D4 ; main.c:2751      JMP L_281
.org 0x5B93
    LDXI16 RP0,[RP3+0] ; main.c:2754      LDXI16 RP0,[RP3+0]
.org 0x5B96
    LDI16 RP1,0x0175 ; main.c:2755      LDI16 RP1,0x0175
.org 0x5B9A
    CMP16 RP0,RP1 ; main.c:2756      CMP16 RP0,RP1
.org 0x5B9C
    BNE +29 ; main.c:2757      BNE L_284
.org 0x5B9E
    LDI16 RP0,0x8836 ; main.c:2759      LDI16 RP0,c_637572736F72
.org 0x5BA2
    LD R2,[0x8848] ; main.c:2760      LD R2,[c_616374697665]
.org 0x5BA6
    LDI R3,0x00 ; main.c:2761      LDI R3,0
.org 0x5BA9
    ADD16 RP1,RP1 ; main.c:2762      ADD16 RP1,RP1
.org 0x5BAB
    ADD16 RP0,RP1 ; main.c:2763      ADD16 RP0,RP1
.org 0x5BAD
    LDX16 RP0,[RP0] ; main.c:2764      LDX16 RP0,[RP0]
.org 0x5BAF
    OR R0,R1 ; main.c:2765      OR R0,R1
.org 0x5BB1
    LDI16 RP0,0x0000 ; main.c:2766      LDI16 RP0,0
.org 0x5BB5
    BEQ +2 ; main.c:2767      BEQ +2
.org 0x5BB7
    INC16 RP0 ; main.c:2768      INC16 RP0
.org 0x5BB9
    JR +4 ; main.c:2769      JR L_285
.org 0x5BBB
    LDI16 RP0,0x0000 ; main.c:2771      LDI16 RP0,0
.org 0x5BBF
    OR R0,R1 ; main.c:2773      OR R0,R1
.org 0x5BC1
    BEQ +28 ; main.c:2774      BEQ L_282
.org 0x5BC3
    LDI16 RP0,0x8836 ; main.c:2776      LDI16 RP0,c_637572736F72
.org 0x5BC7
    LD R2,[0x8848] ; main.c:2777      LD R2,[c_616374697665]
.org 0x5BCB
    LDI R3,0x00 ; main.c:2778      LDI R3,0
.org 0x5BCE
    ADD16 RP1,RP1 ; main.c:2779      ADD16 RP1,RP1
.org 0x5BD0
    ADD16 RP0,RP1 ; main.c:2780      ADD16 RP0,RP1
.org 0x5BD2
    PUSH16 RP0 ; main.c:2781      PUSH16 RP0
.org 0x5BD4
    LDX16 RP0,[RP0] ; main.c:2782      LDX16 RP0,[RP0]
.org 0x5BD6
    DEC16 RP0 ; main.c:2783      DEC16 RP0
.org 0x5BD8
    POP16 RP1 ; main.c:2784      POP16 RP1
.org 0x5BDA
    STX16 [RP1],RP0 ; main.c:2785      STX16 [RP1],RP0
.org 0x5BDC
    JMP 0x61D4 ; main.c:2786      JMP L_283
.org 0x5BDF
    LDXI16 RP0,[RP3+0] ; main.c:2789      LDXI16 RP0,[RP3+0]
.org 0x5BE2
    LDI16 RP1,0x0172 ; main.c:2790      LDI16 RP1,0x0172
.org 0x5BE6
    CMP16 RP0,RP1 ; main.c:2791      CMP16 RP0,RP1
.org 0x5BE8
    BNE +66 ; main.c:2792      BNE L_288
.org 0x5BEA
    LDI16 RP0,0x8836 ; main.c:2794      LDI16 RP0,c_637572736F72
.org 0x5BEE
    LD R2,[0x8848] ; main.c:2795      LD R2,[c_616374697665]
.org 0x5BF2
    LDI R3,0x00 ; main.c:2796      LDI R3,0
.org 0x5BF5
    ADD16 RP1,RP1 ; main.c:2797      ADD16 RP1,RP1
.org 0x5BF7
    ADD16 RP0,RP1 ; main.c:2798      ADD16 RP0,RP1
.org 0x5BF9
    LDX16 RP0,[RP0] ; main.c:2799      LDX16 RP0,[RP0]
.org 0x5BFB
    INC16 RP0 ; main.c:2800      INC16 RP0
.org 0x5BFD
    PUSH16 RP0 ; main.c:2801      PUSH16 RP0
.org 0x5BFF
    LDI16 RP0,0x8832 ; main.c:2802      LDI16 RP0,c_636F756E7473
.org 0x5C03
    LD R2,[0x8848] ; main.c:2803      LD R2,[c_616374697665]
.org 0x5C07
    LDI R3,0x00 ; main.c:2804      LDI R3,0
.org 0x5C0A
    ADD16 RP1,RP1 ; main.c:2805      ADD16 RP1,RP1
.org 0x5C0C
    ADD16 RP0,RP1 ; main.c:2806      ADD16 RP0,RP1
.org 0x5C0E
    LDX16 RP0,[RP0] ; main.c:2807      LDX16 RP0,[RP0]
.org 0x5C10
    MOV16 RP1,RP0 ; main.c:2808      MOV16 RP1,RP0
.org 0x5C12
    POP16 RP0 ; main.c:2809      POP16 RP0
.org 0x5C14
    CMP16 RP0,RP1 ; main.c:2810      CMP16 RP0,RP1
.org 0x5C16
    LDI16 RP0,0x0001 ; main.c:2811      LDI16 RP0,1
.org 0x5C1A
    BLO +4 ; main.c:2812      BLO +4
.org 0x5C1C
    LDI16 RP0,0x0000 ; main.c:2813      LDI16 RP0,0
.org 0x5C20
    OR R0,R1 ; main.c:2814      OR R0,R1
.org 0x5C22
    LDI16 RP0,0x0000 ; main.c:2815      LDI16 RP0,0
.org 0x5C26
    BEQ +2 ; main.c:2816      BEQ +2
.org 0x5C28
    INC16 RP0 ; main.c:2817      INC16 RP0
.org 0x5C2A
    JR +4 ; main.c:2818      JR L_289
.org 0x5C2C
    LDI16 RP0,0x0000 ; main.c:2820      LDI16 RP0,0
.org 0x5C30
    OR R0,R1 ; main.c:2822      OR R0,R1
.org 0x5C32
    BEQ +28 ; main.c:2823      BEQ L_286
.org 0x5C34
    LDI16 RP0,0x8836 ; main.c:2825      LDI16 RP0,c_637572736F72
.org 0x5C38
    LD R2,[0x8848] ; main.c:2826      LD R2,[c_616374697665]
.org 0x5C3C
    LDI R3,0x00 ; main.c:2827      LDI R3,0
.org 0x5C3F
    ADD16 RP1,RP1 ; main.c:2828      ADD16 RP1,RP1
.org 0x5C41
    ADD16 RP0,RP1 ; main.c:2829      ADD16 RP0,RP1
.org 0x5C43
    PUSH16 RP0 ; main.c:2830      PUSH16 RP0
.org 0x5C45
    LDX16 RP0,[RP0] ; main.c:2831      LDX16 RP0,[RP0]
.org 0x5C47
    INC16 RP0 ; main.c:2832      INC16 RP0
.org 0x5C49
    POP16 RP1 ; main.c:2833      POP16 RP1
.org 0x5C4B
    STX16 [RP1],RP0 ; main.c:2834      STX16 [RP1],RP0
.org 0x5C4D
    JMP 0x61D4 ; main.c:2835      JMP L_287
.org 0x5C50
    LDXI16 RP0,[RP3+0] ; main.c:2838      LDXI16 RP0,[RP3+0]
.org 0x5C53
    LDI16 RP1,0x017D ; main.c:2839      LDI16 RP1,0x017D
.org 0x5C57
    CMP16 RP0,RP1 ; main.c:2840      CMP16 RP0,RP1
.org 0x5C59
    BNE +84 ; main.c:2841      BNE L_290
.org 0x5C5B
    LDI16 RP0,0x8836 ; main.c:2843      LDI16 RP0,c_637572736F72
.org 0x5C5F
    LD R2,[0x8848] ; main.c:2844      LD R2,[c_616374697665]
.org 0x5C63
    LDI R3,0x00 ; main.c:2845      LDI R3,0
.org 0x5C66
    ADD16 RP1,RP1 ; main.c:2846      ADD16 RP1,RP1
.org 0x5C68
    ADD16 RP0,RP1 ; main.c:2847      ADD16 RP0,RP1
.org 0x5C6A
    LDX16 RP0,[RP0] ; main.c:2848      LDX16 RP0,[RP0]
.org 0x5C6C
    LDI16 RP1,0x0014 ; main.c:2849      LDI16 RP1,0x0014
.org 0x5C70
    CMP16 RP0,RP1 ; main.c:2850      CMP16 RP0,RP1
.org 0x5C72
    BLS +31 ; main.c:2851      BLS L_293
.org 0x5C74
    LDI16 RP0,0x8836 ; main.c:2853      LDI16 RP0,c_637572736F72
.org 0x5C78
    LD R2,[0x8848] ; main.c:2854      LD R2,[c_616374697665]
.org 0x5C7C
    LDI R3,0x00 ; main.c:2855      LDI R3,0
.org 0x5C7F
    ADD16 RP1,RP1 ; main.c:2856      ADD16 RP1,RP1
.org 0x5C81
    ADD16 RP0,RP1 ; main.c:2857      ADD16 RP0,RP1
.org 0x5C83
    PUSH16 RP0 ; main.c:2858      PUSH16 RP0
.org 0x5C85
    LDX16 RP0,[RP0] ; main.c:2859      LDX16 RP0,[RP0]
.org 0x5C87
    LDI16 RP1,0x0014 ; main.c:2860      LDI16 RP1,0x0014
.org 0x5C8B
    SUB16 RP0,RP1 ; main.c:2861      SUB16 RP0,RP1
.org 0x5C8D
    POP16 RP1 ; main.c:2862      POP16 RP1
.org 0x5C8F
    STX16 [RP1],RP0 ; main.c:2863      STX16 [RP1],RP0
.org 0x5C91
    JR +25 ; main.c:2864      JR L_294
.org 0x5C93
    LDI16 RP0,0x8836 ; main.c:2866      LDI16 RP0,c_637572736F72
.org 0x5C97
    LD R2,[0x8848] ; main.c:2867      LD R2,[c_616374697665]
.org 0x5C9B
    LDI R3,0x00 ; main.c:2868      LDI R3,0
.org 0x5C9E
    ADD16 RP1,RP1 ; main.c:2869      ADD16 RP1,RP1
.org 0x5CA0
    ADD16 RP0,RP1 ; main.c:2870      ADD16 RP0,RP1
.org 0x5CA2
    PUSH16 RP0 ; main.c:2871      PUSH16 RP0
.org 0x5CA4
    LDI16 RP0,0x0000 ; main.c:2872      LDI16 RP0,0x0000
.org 0x5CA8
    POP16 RP1 ; main.c:2873      POP16 RP1
.org 0x5CAA
    STX16 [RP1],RP0 ; main.c:2874      STX16 [RP1],RP0
.org 0x5CAC
    JMP 0x61D4 ; main.c:2877      JMP L_291
.org 0x5CAF
    LDXI16 RP0,[RP3+0] ; main.c:2880      LDXI16 RP0,[RP3+0]
.org 0x5CB2
    LDI16 RP1,0x017A ; main.c:2881      LDI16 RP1,0x017A
.org 0x5CB6
    CMP16 RP0,RP1 ; main.c:2882      CMP16 RP0,RP1
.org 0x5CB8
    BNE +29 ; main.c:2883      BNE L_297
.org 0x5CBA
    LDI16 RP0,0x8832 ; main.c:2885      LDI16 RP0,c_636F756E7473
.org 0x5CBE
    LD R2,[0x8848] ; main.c:2886      LD R2,[c_616374697665]
.org 0x5CC2
    LDI R3,0x00 ; main.c:2887      LDI R3,0
.org 0x5CC5
    ADD16 RP1,RP1 ; main.c:2888      ADD16 RP1,RP1
.org 0x5CC7
    ADD16 RP0,RP1 ; main.c:2889      ADD16 RP0,RP1
.org 0x5CC9
    LDX16 RP0,[RP0] ; main.c:2890      LDX16 RP0,[RP0]
.org 0x5CCB
    OR R0,R1 ; main.c:2891      OR R0,R1
.org 0x5CCD
    LDI16 RP0,0x0000 ; main.c:2892      LDI16 RP0,0
.org 0x5CD1
    BEQ +2 ; main.c:2893      BEQ +2
.org 0x5CD3
    INC16 RP0 ; main.c:2894      INC16 RP0
.org 0x5CD5
    JR +4 ; main.c:2895      JR L_298
.org 0x5CD7
    LDI16 RP0,0x0000 ; main.c:2897      LDI16 RP0,0
.org 0x5CDB
    OR R0,R1 ; main.c:2899      OR R0,R1
.org 0x5CDD
    BEQ +116 ; main.c:2900      BEQ L_295
.org 0x5CDF
    LDI16 RP0,0x8836 ; main.c:2902      LDI16 RP0,c_637572736F72
.org 0x5CE3
    LD R2,[0x8848] ; main.c:2903      LD R2,[c_616374697665]
.org 0x5CE7
    LDI R3,0x00 ; main.c:2904      LDI R3,0
.org 0x5CEA
    ADD16 RP1,RP1 ; main.c:2905      ADD16 RP1,RP1
.org 0x5CEC
    ADD16 RP0,RP1 ; main.c:2906      ADD16 RP0,RP1
.org 0x5CEE
    PUSH16 RP0 ; main.c:2907      PUSH16 RP0
.org 0x5CF0
    LDX16 RP0,[RP0] ; main.c:2908      LDX16 RP0,[RP0]
.org 0x5CF2
    LDI16 RP1,0x0014 ; main.c:2909      LDI16 RP1,0x0014
.org 0x5CF6
    ADD16 RP0,RP1 ; main.c:2910      ADD16 RP0,RP1
.org 0x5CF8
    POP16 RP1 ; main.c:2911      POP16 RP1
.org 0x5CFA
    STX16 [RP1],RP0 ; main.c:2912      STX16 [RP1],RP0
.org 0x5CFC
    LDI16 RP0,0x8836 ; main.c:2913      LDI16 RP0,c_637572736F72
.org 0x5D00
    LD R2,[0x8848] ; main.c:2914      LD R2,[c_616374697665]
.org 0x5D04
    LDI R3,0x00 ; main.c:2915      LDI R3,0
.org 0x5D07
    ADD16 RP1,RP1 ; main.c:2916      ADD16 RP1,RP1
.org 0x5D09
    ADD16 RP0,RP1 ; main.c:2917      ADD16 RP0,RP1
.org 0x5D0B
    LDX16 RP0,[RP0] ; main.c:2918      LDX16 RP0,[RP0]
.org 0x5D0D
    PUSH16 RP0 ; main.c:2919      PUSH16 RP0
.org 0x5D0F
    LDI16 RP0,0x8832 ; main.c:2920      LDI16 RP0,c_636F756E7473
.org 0x5D13
    LD R2,[0x8848] ; main.c:2921      LD R2,[c_616374697665]
.org 0x5D17
    LDI R3,0x00 ; main.c:2922      LDI R3,0
.org 0x5D1A
    ADD16 RP1,RP1 ; main.c:2923      ADD16 RP1,RP1
.org 0x5D1C
    ADD16 RP0,RP1 ; main.c:2924      ADD16 RP0,RP1
.org 0x5D1E
    LDX16 RP0,[RP0] ; main.c:2925      LDX16 RP0,[RP0]
.org 0x5D20
    MOV16 RP1,RP0 ; main.c:2926      MOV16 RP1,RP0
.org 0x5D22
    POP16 RP0 ; main.c:2927      POP16 RP0
.org 0x5D24
    CMP16 RP0,RP1 ; main.c:2928      CMP16 RP0,RP1
.org 0x5D26
    BLO +40 ; main.c:2929      BLO L_300
.org 0x5D28
    LDI16 RP0,0x8836 ; main.c:2931      LDI16 RP0,c_637572736F72
.org 0x5D2C
    LD R2,[0x8848] ; main.c:2932      LD R2,[c_616374697665]
.org 0x5D30
    LDI R3,0x00 ; main.c:2933      LDI R3,0
.org 0x5D33
    ADD16 RP1,RP1 ; main.c:2934      ADD16 RP1,RP1
.org 0x5D35
    ADD16 RP0,RP1 ; main.c:2935      ADD16 RP0,RP1
.org 0x5D37
    PUSH16 RP0 ; main.c:2936      PUSH16 RP0
.org 0x5D39
    LDI16 RP0,0x8832 ; main.c:2937      LDI16 RP0,c_636F756E7473
.org 0x5D3D
    LD R2,[0x8848] ; main.c:2938      LD R2,[c_616374697665]
.org 0x5D41
    LDI R3,0x00 ; main.c:2939      LDI R3,0
.org 0x5D44
    ADD16 RP1,RP1 ; main.c:2940      ADD16 RP1,RP1
.org 0x5D46
    ADD16 RP0,RP1 ; main.c:2941      ADD16 RP0,RP1
.org 0x5D48
    LDX16 RP0,[RP0] ; main.c:2942      LDX16 RP0,[RP0]
.org 0x5D4A
    DEC16 RP0 ; main.c:2943      DEC16 RP0
.org 0x5D4C
    POP16 RP1 ; main.c:2944      POP16 RP1
.org 0x5D4E
    STX16 [RP1],RP0 ; main.c:2945      STX16 [RP1],RP0
.org 0x5D50
    JMP 0x61D4 ; main.c:2948      JMP L_296
.org 0x5D53
    LDXI16 RP0,[RP3+0] ; main.c:2951      LDXI16 RP0,[RP3+0]
.org 0x5D56
    LDI16 RP1,0x016C ; main.c:2952      LDI16 RP1,0x016C
.org 0x5D5A
    CMP16 RP0,RP1 ; main.c:2953      CMP16 RP0,RP1
.org 0x5D5C
    BNE +28 ; main.c:2954      BNE L_302
.org 0x5D5E
    LDI16 RP0,0x8836 ; main.c:2956      LDI16 RP0,c_637572736F72
.org 0x5D62
    LD R2,[0x8848] ; main.c:2957      LD R2,[c_616374697665]
.org 0x5D66
    LDI R3,0x00 ; main.c:2958      LDI R3,0
.org 0x5D69
    ADD16 RP1,RP1 ; main.c:2959      ADD16 RP1,RP1
.org 0x5D6B
    ADD16 RP0,RP1 ; main.c:2960      ADD16 RP0,RP1
.org 0x5D6D
    PUSH16 RP0 ; main.c:2961      PUSH16 RP0
.org 0x5D6F
    LDI16 RP0,0x0000 ; main.c:2962      LDI16 RP0,0x0000
.org 0x5D73
    POP16 RP1 ; main.c:2963      POP16 RP1
.org 0x5D75
    STX16 [RP1],RP0 ; main.c:2964      STX16 [RP1],RP0
.org 0x5D77
    JMP 0x61D4 ; main.c:2965      JMP L_303
.org 0x5D7A
    LDXI16 RP0,[RP3+0] ; main.c:2968      LDXI16 RP0,[RP3+0]
.org 0x5D7D
    LDI16 RP1,0x0169 ; main.c:2969      LDI16 RP1,0x0169
.org 0x5D81
    CMP16 RP0,RP1 ; main.c:2970      CMP16 RP0,RP1
.org 0x5D83
    BNE +29 ; main.c:2971      BNE L_306
.org 0x5D85
    LDI16 RP0,0x8832 ; main.c:2973      LDI16 RP0,c_636F756E7473
.org 0x5D89
    LD R2,[0x8848] ; main.c:2974      LD R2,[c_616374697665]
.org 0x5D8D
    LDI R3,0x00 ; main.c:2975      LDI R3,0
.org 0x5D90
    ADD16 RP1,RP1 ; main.c:2976      ADD16 RP1,RP1
.org 0x5D92
    ADD16 RP0,RP1 ; main.c:2977      ADD16 RP0,RP1
.org 0x5D94
    LDX16 RP0,[RP0] ; main.c:2978      LDX16 RP0,[RP0]
.org 0x5D96
    OR R0,R1 ; main.c:2979      OR R0,R1
.org 0x5D98
    LDI16 RP0,0x0000 ; main.c:2980      LDI16 RP0,0
.org 0x5D9C
    BEQ +2 ; main.c:2981      BEQ +2
.org 0x5D9E
    INC16 RP0 ; main.c:2982      INC16 RP0
.org 0x5DA0
    JR +4 ; main.c:2983      JR L_307
.org 0x5DA2
    LDI16 RP0,0x0000 ; main.c:2985      LDI16 RP0,0
.org 0x5DA6
    OR R0,R1 ; main.c:2987      OR R0,R1
.org 0x5DA8
    BEQ +43 ; main.c:2988      BEQ L_304
.org 0x5DAA
    LDI16 RP0,0x8836 ; main.c:2990      LDI16 RP0,c_637572736F72
.org 0x5DAE
    LD R2,[0x8848] ; main.c:2991      LD R2,[c_616374697665]
.org 0x5DB2
    LDI R3,0x00 ; main.c:2992      LDI R3,0
.org 0x5DB5
    ADD16 RP1,RP1 ; main.c:2993      ADD16 RP1,RP1
.org 0x5DB7
    ADD16 RP0,RP1 ; main.c:2994      ADD16 RP0,RP1
.org 0x5DB9
    PUSH16 RP0 ; main.c:2995      PUSH16 RP0
.org 0x5DBB
    LDI16 RP0,0x8832 ; main.c:2996      LDI16 RP0,c_636F756E7473
.org 0x5DBF
    LD R2,[0x8848] ; main.c:2997      LD R2,[c_616374697665]
.org 0x5DC3
    LDI R3,0x00 ; main.c:2998      LDI R3,0
.org 0x5DC6
    ADD16 RP1,RP1 ; main.c:2999      ADD16 RP1,RP1
.org 0x5DC8
    ADD16 RP0,RP1 ; main.c:3000      ADD16 RP0,RP1
.org 0x5DCA
    LDX16 RP0,[RP0] ; main.c:3001      LDX16 RP0,[RP0]
.org 0x5DCC
    DEC16 RP0 ; main.c:3002      DEC16 RP0
.org 0x5DCE
    POP16 RP1 ; main.c:3003      POP16 RP1
.org 0x5DD0
    STX16 [RP1],RP0 ; main.c:3004      STX16 [RP1],RP0
.org 0x5DD2
    JMP 0x61D4 ; main.c:3005      JMP L_305
.org 0x5DD5
    LDXI16 RP0,[RP3+0] ; main.c:3008      LDXI16 RP0,[RP3+0]
.org 0x5DD8
    LDI16 RP1,0x005A ; main.c:3009      LDI16 RP1,0x005A
.org 0x5DDC
    CMP16 RP0,RP1 ; main.c:3010      CMP16 RP0,RP1
.org 0x5DDE
    BNE +6 ; main.c:3011      BNE L_308
.org 0x5DE0
    CALL 0x5692 ; main.c:3013      CALL fn_enter_90
.org 0x5DE3
    JMP 0x61D4 ; main.c:3014      JMP L_309
.org 0x5DE6
    LDXI16 RP0,[RP3+0] ; main.c:3017      LDXI16 RP0,[RP3+0]
.org 0x5DE9
    LDI16 RP1,0x0066 ; main.c:3018      LDI16 RP1,0x0066
.org 0x5DED
    CMP16 RP0,RP1 ; main.c:3019      CMP16 RP0,RP1
.org 0x5DEF
    BNE +6 ; main.c:3020      BNE L_310
.org 0x5DF1
    CALL 0x591F ; main.c:3022      CALL fn_updir_91
.org 0x5DF4
    JMP 0x61D4 ; main.c:3023      JMP L_311
.org 0x5DF7
    LDXI16 RP0,[RP3+0] ; main.c:3026      LDXI16 RP0,[RP3+0]
.org 0x5DFA
    LDI16 RP1,0x022D ; main.c:3027      LDI16 RP1,0x022D
.org 0x5DFE
    CMP16 RP0,RP1 ; main.c:3028      CMP16 RP0,RP1
.org 0x5E00
    BNE +20 ; main.c:3029      BNE L_312
.org 0x5E02
    LD R0,[0x8848] ; main.c:3031      LD R0,[c_616374697665]
.org 0x5E06
    LDI R1,0x00 ; main.c:3032      LDI R1,0
.org 0x5E09
    LDI R1,0x00 ; main.c:3033      LDI R1,0
.org 0x5E0C
    PUSH16 RP0 ; main.c:3034      PUSH16 RP0
.org 0x5E0E
    CALL 0x442B ; main.c:3035      CALL c_72656672657368
.org 0x5E11
    ADJSP +2 ; main.c:3036      ADJSP +2
.org 0x5E13
    JMP 0x61D4 ; main.c:3037      JMP L_313
.org 0x5E16
    LDXI16 RP0,[RP3+0] ; main.c:3040      LDXI16 RP0,[RP3+0]
.org 0x5E19
    LDI16 RP1,0x0170 ; main.c:3041      LDI16 RP1,0x0170
.org 0x5E1D
    CMP16 RP0,RP1 ; main.c:3042      CMP16 RP0,RP1
.org 0x5E1F
    BNE +29 ; main.c:3043      BNE L_316
.org 0x5E21
    LDI16 RP0,0x8832 ; main.c:3045      LDI16 RP0,c_636F756E7473
.org 0x5E25
    LD R2,[0x8848] ; main.c:3046      LD R2,[c_616374697665]
.org 0x5E29
    LDI R3,0x00 ; main.c:3047      LDI R3,0
.org 0x5E2C
    ADD16 RP1,RP1 ; main.c:3048      ADD16 RP1,RP1
.org 0x5E2E
    ADD16 RP0,RP1 ; main.c:3049      ADD16 RP0,RP1
.org 0x5E30
    LDX16 RP0,[RP0] ; main.c:3050      LDX16 RP0,[RP0]
.org 0x5E32
    OR R0,R1 ; main.c:3051      OR R0,R1
.org 0x5E34
    LDI16 RP0,0x0000 ; main.c:3052      LDI16 RP0,0
.org 0x5E38
    BEQ +2 ; main.c:3053      BEQ +2
.org 0x5E3A
    INC16 RP0 ; main.c:3054      INC16 RP0
.org 0x5E3C
    JR +4 ; main.c:3055      JR L_317
.org 0x5E3E
    LDI16 RP0,0x0000 ; main.c:3057      LDI16 RP0,0
.org 0x5E42
    OR R0,R1 ; main.c:3059      OR R0,R1
.org 0x5E44
    BEQ +110 ; main.c:3060      BEQ L_314
.org 0x5E46
    LD R0,[0x8848] ; main.c:3062      LD R0,[c_616374697665]
.org 0x5E4A
    LDI R1,0x00 ; main.c:3063      LDI R1,0
.org 0x5E4D
    LDI R1,0x00 ; main.c:3064      LDI R1,0
.org 0x5E50
    PUSH16 RP0 ; main.c:3065      PUSH16 RP0
.org 0x5E52
    LDI16 RP0,0x8836 ; main.c:3066      LDI16 RP0,c_637572736F72
.org 0x5E56
    LD R2,[0x8848] ; main.c:3067      LD R2,[c_616374697665]
.org 0x5E5A
    LDI R3,0x00 ; main.c:3068      LDI R3,0
.org 0x5E5D
    ADD16 RP1,RP1 ; main.c:3069      ADD16 RP1,RP1
.org 0x5E5F
    ADD16 RP0,RP1 ; main.c:3070      ADD16 RP0,RP1
.org 0x5E61
    LDX16 RP0,[RP0] ; main.c:3071      LDX16 RP0,[RP0]
.org 0x5E63
    PUSH16 RP0 ; main.c:3072      PUSH16 RP0
.org 0x5E65
    CALL 0x648C ; main.c:3073      CALL c_6D61726B5F746F67676C65
.org 0x5E68
    ADJSP +4 ; main.c:3074      ADJSP +4
.org 0x5E6A
    LDI16 RP0,0x8836 ; main.c:3075      LDI16 RP0,c_637572736F72
.org 0x5E6E
    LD R2,[0x8848] ; main.c:3076      LD R2,[c_616374697665]
.org 0x5E72
    LDI R3,0x00 ; main.c:3077      LDI R3,0
.org 0x5E75
    ADD16 RP1,RP1 ; main.c:3078      ADD16 RP1,RP1
.org 0x5E77
    ADD16 RP0,RP1 ; main.c:3079      ADD16 RP0,RP1
.org 0x5E79
    LDX16 RP0,[RP0] ; main.c:3080      LDX16 RP0,[RP0]
.org 0x5E7B
    INC16 RP0 ; main.c:3081      INC16 RP0
.org 0x5E7D
    PUSH16 RP0 ; main.c:3082      PUSH16 RP0
.org 0x5E7F
    LDI16 RP0,0x8832 ; main.c:3083      LDI16 RP0,c_636F756E7473
.org 0x5E83
    LD R2,[0x8848] ; main.c:3084      LD R2,[c_616374697665]
.org 0x5E87
    LDI R3,0x00 ; main.c:3085      LDI R3,0
.org 0x5E8A
    ADD16 RP1,RP1 ; main.c:3086      ADD16 RP1,RP1
.org 0x5E8C
    ADD16 RP0,RP1 ; main.c:3087      ADD16 RP0,RP1
.org 0x5E8E
    LDX16 RP0,[RP0] ; main.c:3088      LDX16 RP0,[RP0]
.org 0x5E90
    MOV16 RP1,RP0 ; main.c:3089      MOV16 RP1,RP0
.org 0x5E92
    POP16 RP0 ; main.c:3090      POP16 RP0
.org 0x5E94
    CMP16 RP0,RP1 ; main.c:3091      CMP16 RP0,RP1
.org 0x5E96
    BHS +25 ; main.c:3092      BHS L_319
.org 0x5E98
    LDI16 RP0,0x8836 ; main.c:3094      LDI16 RP0,c_637572736F72
.org 0x5E9C
    LD R2,[0x8848] ; main.c:3095      LD R2,[c_616374697665]
.org 0x5EA0
    LDI R3,0x00 ; main.c:3096      LDI R3,0
.org 0x5EA3
    ADD16 RP1,RP1 ; main.c:3097      ADD16 RP1,RP1
.org 0x5EA5
    ADD16 RP0,RP1 ; main.c:3098      ADD16 RP0,RP1
.org 0x5EA7
    PUSH16 RP0 ; main.c:3099      PUSH16 RP0
.org 0x5EA9
    LDX16 RP0,[RP0] ; main.c:3100      LDX16 RP0,[RP0]
.org 0x5EAB
    INC16 RP0 ; main.c:3101      INC16 RP0
.org 0x5EAD
    POP16 RP1 ; main.c:3102      POP16 RP1
.org 0x5EAF
    STX16 [RP1],RP0 ; main.c:3103      STX16 [RP1],RP0
.org 0x5EB1
    JMP 0x61D4 ; main.c:3106      JMP L_315
.org 0x5EB4
    LDXI16 RP0,[RP3+0] ; main.c:3109      LDXI16 RP0,[RP3+0]
.org 0x5EB7
    LDI16 RP1,0x021C ; main.c:3110      LDI16 RP1,0x021C
.org 0x5EBB
    CMP16 RP0,RP1 ; main.c:3111      CMP16 RP0,RP1
.org 0x5EBD
    BNE +20 ; main.c:3112      BNE L_321
.org 0x5EBF
    LD R0,[0x8848] ; main.c:3114      LD R0,[c_616374697665]
.org 0x5EC3
    LDI R1,0x00 ; main.c:3115      LDI R1,0
.org 0x5EC6
    LDI R1,0x00 ; main.c:3116      LDI R1,0
.org 0x5EC9
    PUSH16 RP0 ; main.c:3117      PUSH16 RP0
.org 0x5ECB
    CALL 0x6496 ; main.c:3118      CALL c_6D61726B5F616C6C
.org 0x5ECE
    ADJSP +2 ; main.c:3119      ADJSP +2
.org 0x5ED0
    JMP 0x61D4 ; main.c:3120      JMP L_322
.org 0x5ED3
    LDXI16 RP0,[RP3+0] ; main.c:3123      LDXI16 RP0,[RP3+0]
.org 0x5ED6
    LDI16 RP1,0x0006 ; main.c:3124      LDI16 RP1,0x0006
.org 0x5EDA
    CMP16 RP0,RP1 ; main.c:3125      CMP16 RP0,RP1
.org 0x5EDC
    BEQ +3 ; main.c:3126      BEQ +3
.org 0x5EDE
    JMP 0x6000 ; main.c:3127      JMP L_323
.org 0x5EE1
    LDI16 RP0,0x884B ; main.c:3128      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5EE5
    LD R2,[0x8848] ; main.c:3129      LD R2,[c_616374697665]
.org 0x5EE9
    LDI R3,0x00 ; main.c:3130      LDI R3,0
.org 0x5EEC
    ADD16 RP0,RP1 ; main.c:3131      ADD16 RP0,RP1
.org 0x5EEE
    PUSH16 RP0 ; main.c:3132      PUSH16 RP0
.org 0x5EF0
    LDI16 RP0,0x884B ; main.c:3133      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5EF4
    LD R2,[0x8848] ; main.c:3134      LD R2,[c_616374697665]
.org 0x5EF8
    LDI R3,0x00 ; main.c:3135      LDI R3,0
.org 0x5EFB
    ADD16 RP0,RP1 ; main.c:3136      ADD16 RP0,RP1
.org 0x5EFD
    LDX R0,[RP0] ; main.c:3137      LDX R0,[RP0]
.org 0x5EFF
    LDI R1,0x00 ; main.c:3138      LDI R1,0
.org 0x5F02
    INC16 RP0 ; main.c:3139      INC16 RP0
.org 0x5F04
    ANDI R0,0x03 ; main.c:3140      ANDI R0,3
.org 0x5F07
    LDI R1,0x00 ; main.c:3141      LDI R1,0
.org 0x5F0A
    LDI R1,0x00 ; main.c:3142      LDI R1,0
.org 0x5F0D
    POP16 RP1 ; main.c:3143      POP16 RP1
.org 0x5F0F
    STX [RP1],R0 ; main.c:3144      STX [RP1],R0
.org 0x5F11
    LDI16 RP0,0x883E ; main.c:3145      LDI16 RP0,c_6469725F726573756C74
.org 0x5F15
    LD R2,[0x8848] ; main.c:3146      LD R2,[c_616374697665]
.org 0x5F19
    LDI R3,0x00 ; main.c:3147      LDI R3,0
.org 0x5F1C
    ADD16 RP1,RP1 ; main.c:3148      ADD16 RP1,RP1
.org 0x5F1E
    ADD16 RP0,RP1 ; main.c:3149      ADD16 RP0,RP1
.org 0x5F20
    PUSH16 RP0 ; main.c:3150      PUSH16 RP0
.org 0x5F22
    LD R0,[0x8848] ; main.c:3151      LD R0,[c_616374697665]
.org 0x5F26
    LDI R1,0x00 ; main.c:3152      LDI R1,0
.org 0x5F29
    LDI R1,0x00 ; main.c:3153      LDI R1,0
.org 0x5F2C
    PUSH16 RP0 ; main.c:3154      PUSH16 RP0
.org 0x5F2E
    CALL 0x6482 ; main.c:3155      CALL c_736F72745F70616E656C
.org 0x5F31
    ADJSP +2 ; main.c:3156      ADJSP +2
.org 0x5F33
    POP16 RP1 ; main.c:3157      POP16 RP1
.org 0x5F35
    STX16 [RP1],RP0 ; main.c:3158      STX16 [RP1],RP0
.org 0x5F37
    LDI16 RP0,0x8836 ; main.c:3159      LDI16 RP0,c_637572736F72
.org 0x5F3B
    LD R2,[0x8848] ; main.c:3160      LD R2,[c_616374697665]
.org 0x5F3F
    LDI R3,0x00 ; main.c:3161      LDI R3,0
.org 0x5F42
    ADD16 RP1,RP1 ; main.c:3162      ADD16 RP1,RP1
.org 0x5F44
    ADD16 RP0,RP1 ; main.c:3163      ADD16 RP0,RP1
.org 0x5F46
    PUSH16 RP0 ; main.c:3164      PUSH16 RP0
.org 0x5F48
    LDI16 RP0,0x0000 ; main.c:3165      LDI16 RP0,0x0000
.org 0x5F4C
    POP16 RP1 ; main.c:3166      POP16 RP1
.org 0x5F4E
    STX16 [RP1],RP0 ; main.c:3167      STX16 [RP1],RP0
.org 0x5F50
    LDI16 RP0,0x883A ; main.c:3168      LDI16 RP0,c_746F70
.org 0x5F54
    LD R2,[0x8848] ; main.c:3169      LD R2,[c_616374697665]
.org 0x5F58
    LDI R3,0x00 ; main.c:3170      LDI R3,0
.org 0x5F5B
    ADD16 RP1,RP1 ; main.c:3171      ADD16 RP1,RP1
.org 0x5F5D
    ADD16 RP0,RP1 ; main.c:3172      ADD16 RP0,RP1
.org 0x5F5F
    PUSH16 RP0 ; main.c:3173      PUSH16 RP0
.org 0x5F61
    LDI16 RP0,0x0000 ; main.c:3174      LDI16 RP0,0x0000
.org 0x5F65
    POP16 RP1 ; main.c:3175      POP16 RP1
.org 0x5F67
    STX16 [RP1],RP0 ; main.c:3176      STX16 [RP1],RP0
.org 0x5F69
    LDI16 RP0,0x884B ; main.c:3178      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5F6D
    LD R2,[0x8848] ; main.c:3179      LD R2,[c_616374697665]
.org 0x5F71
    LDI R3,0x00 ; main.c:3180      LDI R3,0
.org 0x5F74
    ADD16 RP0,RP1 ; main.c:3181      ADD16 RP0,RP1
.org 0x5F76
    LDX R0,[RP0] ; main.c:3182      LDX R0,[RP0]
.org 0x5F78
    LDI R1,0x00 ; main.c:3183      LDI R1,0
.org 0x5F7B
    OR R0,R1 ; main.c:3184      OR R0,R1
.org 0x5F7D
    BNE +19 ; main.c:3185      BNE L_326
.org 0x5F7F
    LDI16 RP0,0x643A ; main.c:3187      LDI16 RP0,str_8
.org 0x5F83
    PUSH16 RP0 ; main.c:3188      PUSH16 RP0
.org 0x5F85
    LDI16 RP0,0x0000 ; main.c:3189      LDI16 RP0,0x0000
.org 0x5F89
    PUSH16 RP0 ; main.c:3190      PUSH16 RP0
.org 0x5F8B
    CALL 0x4C92 ; main.c:3191      CALL c_7365745F737461747573
.org 0x5F8E
    ADJSP +4 ; main.c:3192      ADJSP +4
.org 0x5F90
    JR +107 ; main.c:3193      JR L_327
.org 0x5F92
    LDI16 RP0,0x884B ; main.c:3195      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5F96
    LD R2,[0x8848] ; main.c:3196      LD R2,[c_616374697665]
.org 0x5F9A
    LDI R3,0x00 ; main.c:3197      LDI R3,0
.org 0x5F9D
    ADD16 RP0,RP1 ; main.c:3198      ADD16 RP0,RP1
.org 0x5F9F
    LDX R0,[RP0] ; main.c:3199      LDX R0,[RP0]
.org 0x5FA1
    LDI R1,0x00 ; main.c:3200      LDI R1,0
.org 0x5FA4
    LDI16 RP1,0x0001 ; main.c:3201      LDI16 RP1,0x0001
.org 0x5FA8
    CMP16 RP0,RP1 ; main.c:3202      CMP16 RP0,RP1
.org 0x5FAA
    BNE +19 ; main.c:3203      BNE L_328
.org 0x5FAC
    LDI16 RP0,0x6445 ; main.c:3205      LDI16 RP0,str_9
.org 0x5FB0
    PUSH16 RP0 ; main.c:3206      PUSH16 RP0
.org 0x5FB2
    LDI16 RP0,0x0000 ; main.c:3207      LDI16 RP0,0x0000
.org 0x5FB6
    PUSH16 RP0 ; main.c:3208      PUSH16 RP0
.org 0x5FB8
    CALL 0x4C92 ; main.c:3209      CALL c_7365745F737461747573
.org 0x5FBB
    ADJSP +4 ; main.c:3210      ADJSP +4
.org 0x5FBD
    JR +62 ; main.c:3211      JR L_329
.org 0x5FBF
    LDI16 RP0,0x884B ; main.c:3213      LDI16 RP0,c_736F72745F6D6F6465
.org 0x5FC3
    LD R2,[0x8848] ; main.c:3214      LD R2,[c_616374697665]
.org 0x5FC7
    LDI R3,0x00 ; main.c:3215      LDI R3,0
.org 0x5FCA
    ADD16 RP0,RP1 ; main.c:3216      ADD16 RP0,RP1
.org 0x5FCC
    LDX R0,[RP0] ; main.c:3217      LDX R0,[RP0]
.org 0x5FCE
    LDI R1,0x00 ; main.c:3218      LDI R1,0
.org 0x5FD1
    LDI16 RP1,0x0002 ; main.c:3219      LDI16 RP1,0x0002
.org 0x5FD5
    CMP16 RP0,RP1 ; main.c:3220      CMP16 RP0,RP1
.org 0x5FD7
    BNE +19 ; main.c:3221      BNE L_330
.org 0x5FD9
    LDI16 RP0,0x6455 ; main.c:3223      LDI16 RP0,str_10
.org 0x5FDD
    PUSH16 RP0 ; main.c:3224      PUSH16 RP0
.org 0x5FDF
    LDI16 RP0,0x0000 ; main.c:3225      LDI16 RP0,0x0000
.org 0x5FE3
    PUSH16 RP0 ; main.c:3226      PUSH16 RP0
.org 0x5FE5
    CALL 0x4C92 ; main.c:3227      CALL c_7365745F737461747573
.org 0x5FE8
    ADJSP +4 ; main.c:3228      ADJSP +4
.org 0x5FEA
    JR +17 ; main.c:3229      JR L_331
.org 0x5FEC
    LDI16 RP0,0x6460 ; main.c:3231      LDI16 RP0,str_11
.org 0x5FF0
    PUSH16 RP0 ; main.c:3232      PUSH16 RP0
.org 0x5FF2
    LDI16 RP0,0x0000 ; main.c:3233      LDI16 RP0,0x0000
.org 0x5FF6
    PUSH16 RP0 ; main.c:3234      PUSH16 RP0
.org 0x5FF8
    CALL 0x4C92 ; main.c:3235      CALL c_7365745F737461747573
.org 0x5FFB
    ADJSP +4 ; main.c:3236      ADJSP +4
.org 0x5FFD
    JMP 0x61D4 ; main.c:3241      JMP L_324
.org 0x6000
    LDXI16 RP0,[RP3+0] ; main.c:3244      LDXI16 RP0,[RP3+0]
.org 0x6003
    LDI16 RP1,0x0003 ; main.c:3245      LDI16 RP1,0x0003
.org 0x6007
    CMP16 RP0,RP1 ; main.c:3246      CMP16 RP0,RP1
.org 0x6009
    BEQ +31 ; main.c:3247      BEQ L_338
.org 0x600B
    LDXI16 RP0,[RP3+0] ; main.c:3249      LDXI16 RP0,[RP3+0]
.org 0x600E
    LDI16 RP1,0x000B ; main.c:3250      LDI16 RP1,0x000B
.org 0x6012
    CMP16 RP0,RP1 ; main.c:3251      CMP16 RP0,RP1
.org 0x6014
    LDI16 RP0,0x0001 ; main.c:3252      LDI16 RP0,1
.org 0x6018
    BEQ +4 ; main.c:3253      BEQ +4
.org 0x601A
    LDI16 RP0,0x0000 ; main.c:3254      LDI16 RP0,0
.org 0x601E
    OR R0,R1 ; main.c:3255      OR R0,R1
.org 0x6020
    LDI16 RP0,0x0000 ; main.c:3256      LDI16 RP0,0
.org 0x6024
    BEQ +2 ; main.c:3257      BEQ +2
.org 0x6026
    INC16 RP0 ; main.c:3258      INC16 RP0
.org 0x6028
    JR +4 ; main.c:3259      JR L_339
.org 0x602A
    LDI16 RP0,0x0001 ; main.c:3261      LDI16 RP0,1
.org 0x602E
    OR R0,R1 ; main.c:3263      OR R0,R1
.org 0x6030
    BNE +31 ; main.c:3264      BNE L_336
.org 0x6032
    LDXI16 RP0,[RP3+0] ; main.c:3266      LDXI16 RP0,[RP3+0]
.org 0x6035
    LDI16 RP1,0x0083 ; main.c:3267      LDI16 RP1,0x0083
.org 0x6039
    CMP16 RP0,RP1 ; main.c:3268      CMP16 RP0,RP1
.org 0x603B
    LDI16 RP0,0x0001 ; main.c:3269      LDI16 RP0,1
.org 0x603F
    BEQ +4 ; main.c:3270      BEQ +4
.org 0x6041
    LDI16 RP0,0x0000 ; main.c:3271      LDI16 RP0,0
.org 0x6045
    OR R0,R1 ; main.c:3272      OR R0,R1
.org 0x6047
    LDI16 RP0,0x0000 ; main.c:3273      LDI16 RP0,0
.org 0x604B
    BEQ +2 ; main.c:3274      BEQ +2
.org 0x604D
    INC16 RP0 ; main.c:3275      INC16 RP0
.org 0x604F
    JR +4 ; main.c:3276      JR L_337
.org 0x6051
    LDI16 RP0,0x0001 ; main.c:3278      LDI16 RP0,1
.org 0x6055
    OR R0,R1 ; main.c:3280      OR R0,R1
.org 0x6057
    BNE +31 ; main.c:3281      BNE L_334
.org 0x6059
    LDXI16 RP0,[RP3+0] ; main.c:3283      LDXI16 RP0,[RP3+0]
.org 0x605C
    LDI16 RP1,0x000A ; main.c:3284      LDI16 RP1,0x000A
.org 0x6060
    CMP16 RP0,RP1 ; main.c:3285      CMP16 RP0,RP1
.org 0x6062
    LDI16 RP0,0x0001 ; main.c:3286      LDI16 RP0,1
.org 0x6066
    BEQ +4 ; main.c:3287      BEQ +4
.org 0x6068
    LDI16 RP0,0x0000 ; main.c:3288      LDI16 RP0,0
.org 0x606C
    OR R0,R1 ; main.c:3289      OR R0,R1
.org 0x606E
    LDI16 RP0,0x0000 ; main.c:3290      LDI16 RP0,0
.org 0x6072
    BEQ +2 ; main.c:3291      BEQ +2
.org 0x6074
    INC16 RP0 ; main.c:3292      INC16 RP0
.org 0x6076
    JR +4 ; main.c:3293      JR L_335
.org 0x6078
    LDI16 RP0,0x0001 ; main.c:3295      LDI16 RP0,1
.org 0x607C
    OR R0,R1 ; main.c:3297      OR R0,R1
.org 0x607E
    BEQ +109 ; main.c:3298      BEQ L_332
.org 0x6080
    LDI16 RP0,0x883E ; main.c:3301      LDI16 RP0,c_6469725F726573756C74
.org 0x6084
    LD R2,[0x8848] ; main.c:3302      LD R2,[c_616374697665]
.org 0x6088
    LDI R3,0x00 ; main.c:3303      LDI R3,0
.org 0x608B
    ADD16 RP1,RP1 ; main.c:3304      ADD16 RP1,RP1
.org 0x608D
    ADD16 RP0,RP1 ; main.c:3305      ADD16 RP0,RP1
.org 0x608F
    LDX16 RP0,[RP0] ; main.c:3306      LDX16 RP0,[RP0]
.org 0x6091
    OR R0,R1 ; main.c:3307      OR R0,R1
.org 0x6093
    LDI16 RP0,0x0000 ; main.c:3308      LDI16 RP0,0
.org 0x6097
    BNE +2 ; main.c:3309      BNE +2
.org 0x6099
    INC16 RP0 ; main.c:3310      INC16 RP0
.org 0x609B
    OR R0,R1 ; main.c:3311      OR R0,R1
.org 0x609D
    BEQ +51 ; main.c:3312      BEQ L_343
.org 0x609F
    LDI16 RP0,0x883E ; main.c:3314      LDI16 RP0,c_6469725F726573756C74
.org 0x60A3
    PUSH16 RP0 ; main.c:3315      PUSH16 RP0
.org 0x60A5
    LDI16 RP0,0x0001 ; main.c:3316      LDI16 RP0,0x0001
.org 0x60A9
    LD R2,[0x8848] ; main.c:3317      LD R2,[c_616374697665]
.org 0x60AD
    LDI R3,0x00 ; main.c:3318      LDI R3,0
.org 0x60B0
    SUB16 RP0,RP1 ; main.c:3319      SUB16 RP0,RP1
.org 0x60B2
    MOV16 RP1,RP0 ; main.c:3320      MOV16 RP1,RP0
.org 0x60B4
    POP16 RP0 ; main.c:3321      POP16 RP0
.org 0x60B6
    ADD16 RP1,RP1 ; main.c:3322      ADD16 RP1,RP1
.org 0x60B8
    ADD16 RP0,RP1 ; main.c:3323      ADD16 RP0,RP1
.org 0x60BA
    LDX16 RP0,[RP0] ; main.c:3324      LDX16 RP0,[RP0]
.org 0x60BC
    OR R0,R1 ; main.c:3325      OR R0,R1
.org 0x60BE
    LDI16 RP0,0x0000 ; main.c:3326      LDI16 RP0,0
.org 0x60C2
    BNE +2 ; main.c:3327      BNE +2
.org 0x60C4
    INC16 RP0 ; main.c:3328      INC16 RP0
.org 0x60C6
    OR R0,R1 ; main.c:3329      OR R0,R1
.org 0x60C8
    LDI16 RP0,0x0000 ; main.c:3330      LDI16 RP0,0
.org 0x60CC
    BEQ +2 ; main.c:3331      BEQ +2
.org 0x60CE
    INC16 RP0 ; main.c:3332      INC16 RP0
.org 0x60D0
    JR +4 ; main.c:3333      JR L_344
.org 0x60D2
    LDI16 RP0,0x0000 ; main.c:3335      LDI16 RP0,0
.org 0x60D6
    OR R0,R1 ; main.c:3337      OR R0,R1
.org 0x60D8
    BEQ +16 ; main.c:3338      BEQ L_341
.org 0x60DA
    LDXI16 RP0,[RP3+0] ; main.c:3340      LDXI16 RP0,[RP3+0]
.org 0x60DD
    LDI R1,0x00 ; main.c:3341      LDI R1,0
.org 0x60E0
    PUSH16 RP0 ; main.c:3342      PUSH16 RP0
.org 0x60E2
    CALL 0x6536 ; main.c:3343      CALL c_6F7065726174696F6E
.org 0x60E5
    ADJSP +2 ; main.c:3344      ADJSP +2
.org 0x60E7
    CALL 0x4DD6 ; main.c:3345      CALL c_6368726F6D65
.org 0x60EA
    JMP 0x61D4 ; main.c:3349      JMP L_333
.org 0x60ED
    LDXI16 RP0,[RP3+0] ; main.c:3352      LDXI16 RP0,[RP3+0]
.org 0x60F0
    LDI16 RP1,0x0004 ; main.c:3353      LDI16 RP1,0x0004
.org 0x60F4
    CMP16 RP0,RP1 ; main.c:3354      CMP16 RP0,RP1
.org 0x60F6
    BNE +39 ; main.c:3355      BNE L_350
.org 0x60F8
    LDI16 RP0,0x883E ; main.c:3357      LDI16 RP0,c_6469725F726573756C74
.org 0x60FC
    LD R2,[0x8848] ; main.c:3358      LD R2,[c_616374697665]
.org 0x6100
    LDI R3,0x00 ; main.c:3359      LDI R3,0
.org 0x6103
    ADD16 RP1,RP1 ; main.c:3360      ADD16 RP1,RP1
.org 0x6105
    ADD16 RP0,RP1 ; main.c:3361      ADD16 RP0,RP1
.org 0x6107
    LDX16 RP0,[RP0] ; main.c:3362      LDX16 RP0,[RP0]
.org 0x6109
    OR R0,R1 ; main.c:3363      OR R0,R1
.org 0x610B
    LDI16 RP0,0x0000 ; main.c:3364      LDI16 RP0,0
.org 0x610F
    BNE +2 ; main.c:3365      BNE +2
.org 0x6111
    INC16 RP0 ; main.c:3366      INC16 RP0
.org 0x6113
    OR R0,R1 ; main.c:3367      OR R0,R1
.org 0x6115
    LDI16 RP0,0x0000 ; main.c:3368      LDI16 RP0,0
.org 0x6119
    BEQ +2 ; main.c:3369      BEQ +2
.org 0x611B
    INC16 RP0 ; main.c:3370      INC16 RP0
.org 0x611D
    JR +4 ; main.c:3371      JR L_351
.org 0x611F
    LDI16 RP0,0x0000 ; main.c:3373      LDI16 RP0,0
.org 0x6123
    OR R0,R1 ; main.c:3375      OR R0,R1
.org 0x6125
    BEQ +29 ; main.c:3376      BEQ L_348
.org 0x6127
    LDI16 RP0,0x8832 ; main.c:3378      LDI16 RP0,c_636F756E7473
.org 0x612B
    LD R2,[0x8848] ; main.c:3379      LD R2,[c_616374697665]
.org 0x612F
    LDI R3,0x00 ; main.c:3380      LDI R3,0
.org 0x6132
    ADD16 RP1,RP1 ; main.c:3381      ADD16 RP1,RP1
.org 0x6134
    ADD16 RP0,RP1 ; main.c:3382      ADD16 RP0,RP1
.org 0x6136
    LDX16 RP0,[RP0] ; main.c:3383      LDX16 RP0,[RP0]
.org 0x6138
    OR R0,R1 ; main.c:3384      OR R0,R1
.org 0x613A
    LDI16 RP0,0x0000 ; main.c:3385      LDI16 RP0,0
.org 0x613E
    BEQ +2 ; main.c:3386      BEQ +2
.org 0x6140
    INC16 RP0 ; main.c:3387      INC16 RP0
.org 0x6142
    JR +4 ; main.c:3388      JR L_349
.org 0x6144
    LDI16 RP0,0x0000 ; main.c:3390      LDI16 RP0,0
.org 0x6148
    OR R0,R1 ; main.c:3392      OR R0,R1
.org 0x614A
    BNE +3 ; main.c:3393      BNE +3
.org 0x614C
    JMP 0x61CA ; main.c:3394      JMP L_346
.org 0x614F
    LD R0,[0x8848] ; main.c:3396      LD R0,[c_616374697665]
.org 0x6153
    LDI R1,0x00 ; main.c:3397      LDI R1,0
.org 0x6156
    LDI R1,0x00 ; main.c:3398      LDI R1,0
.org 0x6159
    PUSH16 RP0 ; main.c:3399      PUSH16 RP0
.org 0x615B
    LDI16 RP0,0x8836 ; main.c:3400      LDI16 RP0,c_637572736F72
.org 0x615F
    LD R2,[0x8848] ; main.c:3401      LD R2,[c_616374697665]
.org 0x6163
    LDI R3,0x00 ; main.c:3402      LDI R3,0
.org 0x6166
    ADD16 RP1,RP1 ; main.c:3403      ADD16 RP1,RP1
.org 0x6168
    ADD16 RP0,RP1 ; main.c:3404      ADD16 RP0,RP1
.org 0x616A
    LDX16 RP0,[RP0] ; main.c:3405      LDX16 RP0,[RP0]
.org 0x616C
    PUSH16 RP0 ; main.c:3406      PUSH16 RP0
.org 0x616E
    LDI16 RP0,0x884D ; main.c:3407      LDI16 RP0,c_656E747279
.org 0x6172
    PUSH16 RP0 ; main.c:3408      PUSH16 RP0
.org 0x6174
    CALL 0x3D0E ; main.c:3409      CALL c_63616368655F72656164
.org 0x6177
    ADJSP +6 ; main.c:3410      ADJSP +6
.org 0x6179
    OR R0,R1 ; main.c:3411      OR R0,R1
.org 0x617B
    LDI16 RP0,0x0000 ; main.c:3412      LDI16 RP0,0
.org 0x617F
    BNE +2 ; main.c:3413      BNE +2
.org 0x6181
    INC16 RP0 ; main.c:3414      INC16 RP0
.org 0x6183
    OR R0,R1 ; main.c:3415      OR R0,R1
.org 0x6185
    BEQ +43 ; main.c:3416      BEQ L_355
.org 0x6187
    LDI16 RP0,0x884D ; main.c:3418      LDI16 RP0,c_656E747279
.org 0x618B
    LDI16 RP1,0x000B ; main.c:3419      LDI16 RP1,0x000B
.org 0x618F
    ADD16 RP0,RP1 ; main.c:3420      ADD16 RP0,RP1
.org 0x6191
    LDX R0,[RP0] ; main.c:3421      LDX R0,[RP0]
.org 0x6193
    LDI R1,0x00 ; main.c:3422      LDI R1,0
.org 0x6196
    ANDI R0,0x10 ; main.c:3423      ANDI R0,16
.org 0x6199
    LDI R1,0x00 ; main.c:3424      LDI R1,0
.org 0x619C
    OR R0,R1 ; main.c:3425      OR R0,R1
.org 0x619E
    LDI16 RP0,0x0000 ; main.c:3426      LDI16 RP0,0
.org 0x61A2
    BNE +2 ; main.c:3427      BNE +2
.org 0x61A4
    INC16 RP0 ; main.c:3428      INC16 RP0
.org 0x61A6
    OR R0,R1 ; main.c:3429      OR R0,R1
.org 0x61A8
    LDI16 RP0,0x0000 ; main.c:3430      LDI16 RP0,0
.org 0x61AC
    BEQ +2 ; main.c:3431      BEQ +2
.org 0x61AE
    INC16 RP0 ; main.c:3432      INC16 RP0
.org 0x61B0
    JR +4 ; main.c:3433      JR L_356
.org 0x61B2
    LDI16 RP0,0x0000 ; main.c:3435      LDI16 RP0,0
.org 0x61B6
    OR R0,R1 ; main.c:3437      OR R0,R1
.org 0x61B8
    BEQ +14 ; main.c:3438      BEQ L_353
.org 0x61BA
    LDI16 RP0,0x884D ; main.c:3440      LDI16 RP0,c_656E747279
.org 0x61BE
    PUSH16 RP0 ; main.c:3441      PUSH16 RP0
.org 0x61C0
    CALL 0x6518 ; main.c:3442      CALL c_7669657765725F6F70656E
.org 0x61C3
    ADJSP +2 ; main.c:3443      ADJSP +2
.org 0x61C5
    CALL 0x4DD6 ; main.c:3444      CALL c_6368726F6D65
.org 0x61C8
    JR +10 ; main.c:3448      JR L_347
.org 0x61CA
    LDI16 RP0,0x0000 ; main.c:3451      LDI16 RP0,0x0000
.org 0x61CE
    LDI R1,0x00 ; main.c:3452      LDI R1,0
.org 0x61D1
    STXI [RP3+2],R0 ; main.c:3453      STXI [RP3+2],R0
.org 0x61D4
    LDI16 RP0,0x8836 ; main.c:3470      LDI16 RP0,c_637572736F72
.org 0x61D8
    LD R2,[0x8848] ; main.c:3471      LD R2,[c_616374697665]
.org 0x61DC
    LDI R3,0x00 ; main.c:3472      LDI R3,0
.org 0x61DF
    ADD16 RP1,RP1 ; main.c:3473      ADD16 RP1,RP1
.org 0x61E1
    ADD16 RP0,RP1 ; main.c:3474      ADD16 RP0,RP1
.org 0x61E3
    LDX16 RP0,[RP0] ; main.c:3475      LDX16 RP0,[RP0]
.org 0x61E5
    PUSH16 RP0 ; main.c:3476      PUSH16 RP0
.org 0x61E7
    LDI16 RP0,0x883A ; main.c:3477      LDI16 RP0,c_746F70
.org 0x61EB
    LD R2,[0x8848] ; main.c:3478      LD R2,[c_616374697665]
.org 0x61EF
    LDI R3,0x00 ; main.c:3479      LDI R3,0
.org 0x61F2
    ADD16 RP1,RP1 ; main.c:3480      ADD16 RP1,RP1
.org 0x61F4
    ADD16 RP0,RP1 ; main.c:3481      ADD16 RP0,RP1
.org 0x61F6
    LDX16 RP0,[RP0] ; main.c:3482      LDX16 RP0,[RP0]
.org 0x61F8
    MOV16 RP1,RP0 ; main.c:3483      MOV16 RP1,RP0
.org 0x61FA
    POP16 RP0 ; main.c:3484      POP16 RP0
.org 0x61FC
    CMP16 RP0,RP1 ; main.c:3485      CMP16 RP0,RP1
.org 0x61FE
    BHS +38 ; main.c:3486      BHS L_358
.org 0x6200
    LDI16 RP0,0x883A ; main.c:3488      LDI16 RP0,c_746F70
.org 0x6204
    LD R2,[0x8848] ; main.c:3489      LD R2,[c_616374697665]
.org 0x6208
    LDI R3,0x00 ; main.c:3490      LDI R3,0
.org 0x620B
    ADD16 RP1,RP1 ; main.c:3491      ADD16 RP1,RP1
.org 0x620D
    ADD16 RP0,RP1 ; main.c:3492      ADD16 RP0,RP1
.org 0x620F
    PUSH16 RP0 ; main.c:3493      PUSH16 RP0
.org 0x6211
    LDI16 RP0,0x8836 ; main.c:3494      LDI16 RP0,c_637572736F72
.org 0x6215
    LD R2,[0x8848] ; main.c:3495      LD R2,[c_616374697665]
.org 0x6219
    LDI R3,0x00 ; main.c:3496      LDI R3,0
.org 0x621C
    ADD16 RP1,RP1 ; main.c:3497      ADD16 RP1,RP1
.org 0x621E
    ADD16 RP0,RP1 ; main.c:3498      ADD16 RP0,RP1
.org 0x6220
    LDX16 RP0,[RP0] ; main.c:3499      LDX16 RP0,[RP0]
.org 0x6222
    POP16 RP1 ; main.c:3500      POP16 RP1
.org 0x6224
    STX16 [RP1],RP0 ; main.c:3501      STX16 [RP1],RP0
.org 0x6226
    LDI16 RP0,0x8836 ; main.c:3504      LDI16 RP0,c_637572736F72
.org 0x622A
    LD R2,[0x8848] ; main.c:3505      LD R2,[c_616374697665]
.org 0x622E
    LDI R3,0x00 ; main.c:3506      LDI R3,0
.org 0x6231
    ADD16 RP1,RP1 ; main.c:3507      ADD16 RP1,RP1
.org 0x6233
    ADD16 RP0,RP1 ; main.c:3508      ADD16 RP0,RP1
.org 0x6235
    LDX16 RP0,[RP0] ; main.c:3509      LDX16 RP0,[RP0]
.org 0x6237
    PUSH16 RP0 ; main.c:3510      PUSH16 RP0
.org 0x6239
    LDI16 RP0,0x883A ; main.c:3511      LDI16 RP0,c_746F70
.org 0x623D
    LD R2,[0x8848] ; main.c:3512      LD R2,[c_616374697665]
.org 0x6241
    LDI R3,0x00 ; main.c:3513      LDI R3,0
.org 0x6244
    ADD16 RP1,RP1 ; main.c:3514      ADD16 RP1,RP1
.org 0x6246
    ADD16 RP0,RP1 ; main.c:3515      ADD16 RP0,RP1
.org 0x6248
    LDX16 RP0,[RP0] ; main.c:3516      LDX16 RP0,[RP0]
.org 0x624A
    LDI16 RP1,0x0014 ; main.c:3517      LDI16 RP1,0x0014
.org 0x624E
    ADD16 RP0,RP1 ; main.c:3518      ADD16 RP0,RP1
.org 0x6250
    MOV16 RP1,RP0 ; main.c:3519      MOV16 RP1,RP0
.org 0x6252
    POP16 RP0 ; main.c:3520      POP16 RP0
.org 0x6254
    CMP16 RP0,RP1 ; main.c:3521      CMP16 RP0,RP1
.org 0x6256
    BLO +44 ; main.c:3522      BLO L_360
.org 0x6258
    LDI16 RP0,0x883A ; main.c:3524      LDI16 RP0,c_746F70
.org 0x625C
    LD R2,[0x8848] ; main.c:3525      LD R2,[c_616374697665]
.org 0x6260
    LDI R3,0x00 ; main.c:3526      LDI R3,0
.org 0x6263
    ADD16 RP1,RP1 ; main.c:3527      ADD16 RP1,RP1
.org 0x6265
    ADD16 RP0,RP1 ; main.c:3528      ADD16 RP0,RP1
.org 0x6267
    PUSH16 RP0 ; main.c:3529      PUSH16 RP0
.org 0x6269
    LDI16 RP0,0x8836 ; main.c:3530      LDI16 RP0,c_637572736F72
.org 0x626D
    LD R2,[0x8848] ; main.c:3531      LD R2,[c_616374697665]
.org 0x6271
    LDI R3,0x00 ; main.c:3532      LDI R3,0
.org 0x6274
    ADD16 RP1,RP1 ; main.c:3533      ADD16 RP1,RP1
.org 0x6276
    ADD16 RP0,RP1 ; main.c:3534      ADD16 RP0,RP1
.org 0x6278
    LDX16 RP0,[RP0] ; main.c:3535      LDX16 RP0,[RP0]
.org 0x627A
    LDI16 RP1,0x0013 ; main.c:3536      LDI16 RP1,0x0013
.org 0x627E
    SUB16 RP0,RP1 ; main.c:3537      SUB16 RP0,RP1
.org 0x6280
    POP16 RP1 ; main.c:3538      POP16 RP1
.org 0x6282
    STX16 [RP1],RP0 ; main.c:3539      STX16 [RP1],RP0
.org 0x6284
    LDXI R0,[RP3+2] ; main.c:3542      LDXI R0,[RP3+2]
.org 0x6287
    LDI R1,0x00 ; main.c:3543      LDI R1,0
.org 0x628A
    OR R0,R1 ; main.c:3544      OR R0,R1
.org 0x628C
    BEQ +3 ; main.c:3545      BEQ L_362
.org 0x628E
    CALL 0x59E2 ; main.c:3547      CALL fn_draw_92
.org 0x6291
    JMP 0x5B0F ; main.c:3552      JMP L_269
.org 0x6294
    LDI16 RP0,0x0000 ; main.c:3556      LDI16 RP0,0x0000
.org 0x6298
    JR +4 ; main.c:3557      JR L_255
.org 0x629A
    LDI16 RP0,0x0000 ; main.c:3559      LDI16 RP0,0
.org 0x629E
    LDI16 RP1,0x000C ; main.c:3561      LDI16 RP1,12
.org 0x62A2
    ADD16 RP3,RP1 ; main.c:3562      ADD16 RP3,RP1
.org 0x62A4
    RET ; main.c:3563      RET
.org 0x62A5
    HALT ; main.c:3565      HALT
.org 0x62A6
    JR -3 ; main.c:3566      JR __frame_fault
.org 0x62A8
    LDI16 RP2,0x0000 ; main.c:3569      LDI16 RP2,0
.org 0x62AC
    SHR R3 ; main.c:3571      SHR R3
.org 0x62AE
    RCR R2 ; main.c:3572      RCR R2
.org 0x62B0
    BCC +2 ; main.c:3573      BCC __mul_next
.org 0x62B2
    ADD16 RP2,RP0 ; main.c:3574      ADD16 RP2,RP0
.org 0x62B4
    ADD16 RP0,RP0 ; main.c:3576      ADD16 RP0,RP0
.org 0x62B6
    TEST R3,R3 ; main.c:3577      TEST R3,R3
.org 0x62B8
    BNE -14 ; main.c:3578      BNE __mul_loop
.org 0x62BA
    TEST R2,R2 ; main.c:3579      TEST R2,R2
.org 0x62BC
    BNE -18 ; main.c:3580      BNE __mul_loop
.org 0x62BE
    MOV16 RP0,RP2 ; main.c:3581      MOV16 RP0,RP2
.org 0x62C0
    RET ; main.c:3582      RET
.org 0x62C1
    PUSH16 RP3 ; main.c:3587      PUSH16 RP3
.org 0x62C3
    LDI R7,0x00 ; main.c:3588      LDI R7,0
.org 0x62C6
    TEST R1,R1 ; main.c:3589      TEST R1,R1
.org 0x62C8
    BPL +9 ; main.c:3590      BPL __div_rhs
.org 0x62CA
    NOT R0 ; main.c:3591      NOT R0
.org 0x62CC
    NOT R1 ; main.c:3592      NOT R1
.org 0x62CE
    INC16 RP0 ; main.c:3593      INC16 RP0
.org 0x62D0
    LDI R7,0x03 ; main.c:3594      LDI R7,3
.org 0x62D3
    TEST R3,R3 ; main.c:3596      TEST R3,R3
.org 0x62D5
    BPL +16 ; main.c:3597      BPL __div_run
.org 0x62D7
    NOT R2 ; main.c:3598      NOT R2
.org 0x62D9
    NOT R3 ; main.c:3599      NOT R3
.org 0x62DB
    INC16 RP1 ; main.c:3600      INC16 RP1
.org 0x62DD
    XORI R7,0x01 ; main.c:3601      XORI R7,1
.org 0x62E0
    JR +5 ; main.c:3602      JR __div_run
.org 0x62E2
    PUSH16 RP3 ; main.c:3604      PUSH16 RP3
.org 0x62E4
    LDI R7,0x00 ; main.c:3605      LDI R7,0
.org 0x62E7
    MOV R6,R2 ; main.c:3607      MOV R6,R2
.org 0x62E9
    OR R6,R3 ; main.c:3608      OR R6,R3
.org 0x62EB
    BEQ +46 ; main.c:3609      BEQ __div_zero
.org 0x62ED
    LDI R6,0x10 ; main.c:3610      LDI R6,16
.org 0x62F0
    LDI16 RP2,0x0000 ; main.c:3611      LDI16 RP2,0
.org 0x62F4
    ADD16 RP0,RP0 ; main.c:3613      ADD16 RP0,RP0
.org 0x62F6
    ADC16 RP2,RP2 ; main.c:3614      ADC16 RP2,RP2
.org 0x62F8
    CMP16 RP2,RP1 ; main.c:3615      CMP16 RP2,RP1
.org 0x62FA
    BLO +4 ; main.c:3616      BLO __div_next
.org 0x62FC
    SUB16 RP2,RP1 ; main.c:3617      SUB16 RP2,RP1
.org 0x62FE
    INC16 RP0 ; main.c:3618      INC16 RP0
.org 0x6300
    DEC R6 ; main.c:3620      DEC R6
.org 0x6302
    BNE -16 ; main.c:3621      BNE __div_loop
.org 0x6304
    SHR R7 ; main.c:3622      SHR R7
.org 0x6306
    BCC +6 ; main.c:3623      BCC __div_sign_r
.org 0x6308
    NOT R0 ; main.c:3624      NOT R0
.org 0x630A
    NOT R1 ; main.c:3625      NOT R1
.org 0x630C
    INC16 RP0 ; main.c:3626      INC16 RP0
.org 0x630E
    SHR R7 ; main.c:3628      SHR R7
.org 0x6310
    BCC +6 ; main.c:3629      BCC __div_done
.org 0x6312
    NOT R4 ; main.c:3630      NOT R4
.org 0x6314
    NOT R5 ; main.c:3631      NOT R5
.org 0x6316
    INC16 RP2 ; main.c:3632      INC16 RP2
.org 0x6318
    POP16 RP3 ; main.c:3634      POP16 RP3
.org 0x631A
    RET ; main.c:3635      RET
.org 0x631B
    HALT ; main.c:3637      HALT
.org 0x631C
    JR -3 ; main.c:3638      JR __div_zero
.org 0x631E
    LDXI16 RP2,[RP0+0] ; main.c:3640      LDXI16 RP2,[RP0+0]
.org 0x6321
    STXI16 [RP1+0],RP2 ; main.c:3641      STXI16 [RP1+0],RP2
.org 0x6324
    LDXI16 RP2,[RP0+2] ; main.c:3642      LDXI16 RP2,[RP0+2]
.org 0x6327
    STXI16 [RP1+2],RP2 ; main.c:3643      STXI16 [RP1+2],RP2
.org 0x632A
    RET ; main.c:3644      RET
.org 0x632B
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x633B
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x634B
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x6354
    .byte 0x43,0x4F,0x50,0x59,0x3A,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6364
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x6374
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x637D
    .byte 0x2F,0x00
.org 0x637F
    .byte 0x45,0x53,0x43,0x20,0x43,0x41,0x4E,0x43,0x45,0x4C,0x20,0x28,0x43,0x55,0x52,0x52
.org 0x638F
    .byte 0x45,0x4E,0x54,0x20,0x46,0x49,0x4C,0x45,0x29,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x639F
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x63A8
    .byte 0x20,0x41,0x48,0x4E,0x20,0x43,0x4F,0x4D,0x4D,0x41,0x4E,0x44,0x45,0x52,0x20,0x30
.org 0x63B8
    .byte 0x2E,0x36,0x2E,0x30,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x46,0x49
.org 0x63C8
    .byte 0x4C,0x45,0x53,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x63D1
    .byte 0x46,0x32,0x20,0x53,0x4F,0x52,0x54,0x20,0x20,0x49,0x4E,0x53,0x20,0x54,0x41,0x47
.org 0x63E1
    .byte 0x20,0x43,0x54,0x52,0x4C,0x2B,0x41,0x20,0x41,0x4C,0x4C,0x20,0x43,0x54,0x52,0x4C
.org 0x63F1
    .byte 0x2B,0x52,0x20,0x52,0x45,0x46,0x20,0x20,0x00
.org 0x63FA
    .byte 0x46,0x33,0x20,0x56,0x49,0x45,0x57,0x20,0x46,0x35,0x20,0x43,0x50,0x59,0x20,0x46
.org 0x640A
    .byte 0x36,0x20,0x52,0x45,0x4E,0x20,0x46,0x37,0x20,0x4D,0x4B,0x20,0x46,0x38,0x20,0x44
.org 0x641A
    .byte 0x45,0x4C,0x20,0x46,0x31,0x30,0x20,0x58,0x00
.org 0x6423
    .byte 0x44,0x49,0x53,0x4B,0x2F,0x42,0x41,0x4E,0x4B,0x20,0x4D,0x4F,0x55,0x4E,0x54,0x20
.org 0x6433
    .byte 0x46,0x41,0x49,0x4C,0x45,0x44,0x00
.org 0x643A
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x4E,0x41,0x4D,0x45,0x00
.org 0x6445
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x45,0x58,0x54,0x45,0x4E,0x53,0x49,0x4F,0x4E,0x00
.org 0x6455
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x53,0x49,0x5A,0x45,0x00
.org 0x6460
    .byte 0x53,0x4F,0x52,0x54,0x3A,0x20,0x4D,0x4F,0x44,0x49,0x46,0x49,0x43,0x41,0x54,0x49
.org 0x6470
    .byte 0x4F,0x4E,0x20,0x44,0x41,0x54,0x45,0x00
.org 0x6478
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:4   LDI16 RP0,57368
.org 0x647C
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x647F
    JMP 0x6540 ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x6482
    LDI16 RP0,0xE42F ; __overlay_dispatch.asm:9   LDI16 RP0,58415
.org 0x6486
    LDI R4,0x70 ; __overlay_dispatch.asm:10   LDI R4,112
.org 0x6489
    JMP 0x6540 ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x648C
    LDI16 RP0,0xE5C9 ; __overlay_dispatch.asm:14   LDI16 RP0,58825
.org 0x6490
    LDI R4,0x70 ; __overlay_dispatch.asm:15   LDI R4,112
.org 0x6493
    JMP 0x6540 ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x6496
    LDI16 RP0,0xE78B ; __overlay_dispatch.asm:19   LDI16 RP0,59275
.org 0x649A
    LDI R4,0x70 ; __overlay_dispatch.asm:20   LDI R4,112
.org 0x649D
    JMP 0x6540 ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x64A0
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:24   LDI16 RP0,57368
.org 0x64A4
    LDI R4,0x71 ; __overlay_dispatch.asm:25   LDI R4,113
.org 0x64A7
    JMP 0x6540 ; __overlay_dispatch.asm:26   JMP __ovl_enter
.org 0x64AA
    LDI16 RP0,0xE3FD ; __overlay_dispatch.asm:29   LDI16 RP0,58365
.org 0x64AE
    LDI R4,0x71 ; __overlay_dispatch.asm:30   LDI R4,113
.org 0x64B1
    JMP 0x6540 ; __overlay_dispatch.asm:31   JMP __ovl_enter
.org 0x64B4
    LDI16 RP0,0xEAE7 ; __overlay_dispatch.asm:34   LDI16 RP0,60135
.org 0x64B8
    LDI R4,0x71 ; __overlay_dispatch.asm:35   LDI R4,113
.org 0x64BB
    JMP 0x6540 ; __overlay_dispatch.asm:36   JMP __ovl_enter
.org 0x64BE
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:39   LDI16 RP0,57368
.org 0x64C2
    LDI R4,0x72 ; __overlay_dispatch.asm:40   LDI R4,114
.org 0x64C5
    JMP 0x6540 ; __overlay_dispatch.asm:41   JMP __ovl_enter
.org 0x64C8
    LDI16 RP0,0xE40A ; __overlay_dispatch.asm:44   LDI16 RP0,58378
.org 0x64CC
    LDI R4,0x72 ; __overlay_dispatch.asm:45   LDI R4,114
.org 0x64CF
    JMP 0x6540 ; __overlay_dispatch.asm:46   JMP __ovl_enter
.org 0x64D2
    LDI16 RP0,0xE64C ; __overlay_dispatch.asm:49   LDI16 RP0,58956
.org 0x64D6
    LDI R4,0x72 ; __overlay_dispatch.asm:50   LDI R4,114
.org 0x64D9
    JMP 0x6540 ; __overlay_dispatch.asm:51   JMP __ovl_enter
.org 0x64DC
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:54   LDI16 RP0,57368
.org 0x64E0
    LDI R4,0x73 ; __overlay_dispatch.asm:55   LDI R4,115
.org 0x64E3
    JMP 0x6540 ; __overlay_dispatch.asm:56   JMP __ovl_enter
.org 0x64E6
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:59   LDI16 RP0,57368
.org 0x64EA
    LDI R4,0x74 ; __overlay_dispatch.asm:60   LDI R4,116
.org 0x64ED
    JMP 0x6540 ; __overlay_dispatch.asm:61   JMP __ovl_enter
.org 0x64F0
    LDI16 RP0,0xE7EB ; __overlay_dispatch.asm:64   LDI16 RP0,59371
.org 0x64F4
    LDI R4,0x74 ; __overlay_dispatch.asm:65   LDI R4,116
.org 0x64F7
    JMP 0x6540 ; __overlay_dispatch.asm:66   JMP __ovl_enter
.org 0x64FA
    LDI16 RP0,0xE83D ; __overlay_dispatch.asm:69   LDI16 RP0,59453
.org 0x64FE
    LDI R4,0x74 ; __overlay_dispatch.asm:70   LDI R4,116
.org 0x6501
    JMP 0x6540 ; __overlay_dispatch.asm:71   JMP __ovl_enter
.org 0x6504
    LDI16 RP0,0xE8DA ; __overlay_dispatch.asm:74   LDI16 RP0,59610
.org 0x6508
    LDI R4,0x74 ; __overlay_dispatch.asm:75   LDI R4,116
.org 0x650B
    JMP 0x6540 ; __overlay_dispatch.asm:76   JMP __ovl_enter
.org 0x650E
    LDI16 RP0,0xE9BC ; __overlay_dispatch.asm:79   LDI16 RP0,59836
.org 0x6512
    LDI R4,0x74 ; __overlay_dispatch.asm:80   LDI R4,116
.org 0x6515
    JMP 0x6540 ; __overlay_dispatch.asm:81   JMP __ovl_enter
.org 0x6518
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:84   LDI16 RP0,57368
.org 0x651C
    LDI R4,0x75 ; __overlay_dispatch.asm:85   LDI R4,117
.org 0x651F
    JMP 0x6540 ; __overlay_dispatch.asm:86   JMP __ovl_enter
.org 0x6522
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:89   LDI16 RP0,57368
.org 0x6526
    LDI R4,0x76 ; __overlay_dispatch.asm:90   LDI R4,118
.org 0x6529
    JMP 0x6540 ; __overlay_dispatch.asm:91   JMP __ovl_enter
.org 0x652C
    LDI16 RP0,0xE018 ; __overlay_dispatch.asm:94   LDI16 RP0,57368
.org 0x6530
    LDI R4,0x77 ; __overlay_dispatch.asm:95   LDI R4,119
.org 0x6533
    JMP 0x6540 ; __overlay_dispatch.asm:96   JMP __ovl_enter
.org 0x6536
    LDI16 RP0,0xE475 ; __overlay_dispatch.asm:99   LDI16 RP0,58485
.org 0x653A
    LDI R4,0x77 ; __overlay_dispatch.asm:100   LDI R4,119
.org 0x653D
    JMP 0x6540 ; __overlay_dispatch.asm:101   JMP __ovl_enter
.org 0x6540
    POP16 RP1 ; __overlay_dispatch.asm:107      POP16 RP1
.org 0x6542
    PUSH16 RP0 ; __overlay_dispatch.asm:108      PUSH16 RP0
.org 0x6544
    PUSH16 RP2 ; __overlay_dispatch.asm:109      PUSH16 RP2
.org 0x6546
    LD R0,[0x8AE7] ; __overlay_dispatch.asm:110      LD R0,[__ovl_depth]
.org 0x654A
    LDI R1,0x10 ; __overlay_dispatch.asm:111      LDI R1,16
.org 0x654D
    CMP R0,R1 ; __overlay_dispatch.asm:112      CMP R0,R1
.org 0x654F
    BLO +3 ; __overlay_dispatch.asm:113      BLO __ovl_room
.org 0x6551
    JMP 0x65B2 ; __overlay_dispatch.asm:114      JMP __ovl_fault
.org 0x6554
    LDI R1,0x00 ; __overlay_dispatch.asm:116      LDI R1,0
.org 0x6557
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:117      ADD16 RP0,RP0
.org 0x6559
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:118      ADD16 RP0,RP0
.org 0x655B
    LDI16 RP2,0x8AE8 ; __overlay_dispatch.asm:119      LDI16 RP2,__ovl_records
.org 0x655F
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:120      ADD16 RP0,RP2
.org 0x6561
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:121      STX16 [RP0],RP1
.org 0x6563
    INC16 RP0 ; __overlay_dispatch.asm:122      INC16 RP0
.org 0x6565
    INC16 RP0 ; __overlay_dispatch.asm:123      INC16 RP0
.org 0x6567
    LD R4,[0xF000] ; __overlay_dispatch.asm:124      LD R4,[0xF000]
.org 0x656B
    STX [RP0],R4 ; __overlay_dispatch.asm:125      STX [RP0],R4
.org 0x656D
    LD R0,[0x8AE7] ; __overlay_dispatch.asm:126      LD R0,[__ovl_depth]
.org 0x6571
    INC R0 ; __overlay_dispatch.asm:127      INC R0
.org 0x6573
    ST [0x8AE7],R0 ; __overlay_dispatch.asm:128      ST [__ovl_depth],R0
.org 0x6577
    POP16 RP2 ; __overlay_dispatch.asm:129      POP16 RP2
.org 0x6579
    ST [0xF000],R4 ; __overlay_dispatch.asm:130      ST [0xF000],R4
.org 0x657D
    POP16 RP0 ; __overlay_dispatch.asm:131      POP16 RP0
.org 0x657F
    LDI16 RP1,0x6588 ; __overlay_dispatch.asm:132      LDI16 RP1,__ovl_return
.org 0x6583
    PUSH16 RP1 ; __overlay_dispatch.asm:133      PUSH16 RP1
.org 0x6585
    PUSH16 RP0 ; __overlay_dispatch.asm:134      PUSH16 RP0
.org 0x6587
    RET ; __overlay_dispatch.asm:135      RET
.org 0x6588
    PUSH16 RP0 ; __overlay_dispatch.asm:137      PUSH16 RP0
.org 0x658A
    LD R0,[0x8AE7] ; __overlay_dispatch.asm:138      LD R0,[__ovl_depth]
.org 0x658E
    DEC R0 ; __overlay_dispatch.asm:139      DEC R0
.org 0x6590
    ST [0x8AE7],R0 ; __overlay_dispatch.asm:140      ST [__ovl_depth],R0
.org 0x6594
    LDI R1,0x00 ; __overlay_dispatch.asm:141      LDI R1,0
.org 0x6597
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:142      ADD16 RP0,RP0
.org 0x6599
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:143      ADD16 RP0,RP0
.org 0x659B
    LDI16 RP2,0x8AE8 ; __overlay_dispatch.asm:144      LDI16 RP2,__ovl_records
.org 0x659F
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:145      ADD16 RP0,RP2
.org 0x65A1
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:146      LDX16 RP1,[RP0]
.org 0x65A3
    INC16 RP0 ; __overlay_dispatch.asm:147      INC16 RP0
.org 0x65A5
    INC16 RP0 ; __overlay_dispatch.asm:148      INC16 RP0
.org 0x65A7
    LDX R4,[RP0] ; __overlay_dispatch.asm:149      LDX R4,[RP0]
.org 0x65A9
    ST [0xF000],R4 ; __overlay_dispatch.asm:150      ST [0xF000],R4
.org 0x65AD
    POP16 RP0 ; __overlay_dispatch.asm:151      POP16 RP0
.org 0x65AF
    PUSH16 RP1 ; __overlay_dispatch.asm:152      PUSH16 RP1
.org 0x65B1
    RET ; __overlay_dispatch.asm:153      RET
.org 0x65B2
    DI ; __overlay_dispatch.asm:155      DI
.org 0x65B3
    HALT ; __overlay_dispatch.asm:156      HALT
.org 0x65B4
    JR -4 ; __overlay_dispatch.asm:157      JR __ovl_fault
.org 0x65B6
    PUSH16 RP3 ; ahn8_fs_copy.asm:4      PUSH16 RP3
.org 0x65B8
    LDS16 RP0,[SP+8] ; ahn8_fs_copy.asm:5      LDS16 RP0,[SP+8]
.org 0x65BB
    LDS16 RP1,[SP+6] ; ahn8_fs_copy.asm:6      LDS16 RP1,[SP+6]
.org 0x65BE
    LDS16 RP2,[SP+4] ; ahn8_fs_copy.asm:7      LDS16 RP2,[SP+4]
.org 0x65C1
    LDI16 RP3,0x0000 ; ahn8_fs_copy.asm:8      LDI16 RP3,0
.org 0x65C5
    CMP16 RP2,RP3 ; ahn8_fs_copy.asm:9      CMP16 RP2,RP3
.org 0x65C7
    BEQ +12 ; ahn8_fs_copy.asm:10      BEQ copy_done
.org 0x65C9
    LDX R6,[RP0] ; ahn8_fs_copy.asm:12      LDX R6,[RP0]
.org 0x65CB
    STX [RP1],R6 ; ahn8_fs_copy.asm:13      STX [RP1],R6
.org 0x65CD
    INC16 RP0 ; ahn8_fs_copy.asm:14      INC16 RP0
.org 0x65CF
    INC16 RP1 ; ahn8_fs_copy.asm:15      INC16 RP1
.org 0x65D1
    DEC16 RP2 ; ahn8_fs_copy.asm:16      DEC16 RP2
.org 0x65D3
    BNE -12 ; ahn8_fs_copy.asm:17      BNE copy_loop
.org 0x65D5
    POP16 RP3 ; ahn8_fs_copy.asm:19      POP16 RP3
.org 0x65D7
    RET ; ahn8_fs_copy.asm:20      RET
.org 0x65D8
    RET ; ahn8_wmul.c:6      RET
.org 0x65D9
    LDI16 RP1,0x0018 ; ahn8_wmul.c:10      LDI16 RP1,24
.org 0x65DD
    SUB16 RP3,RP1 ; ahn8_wmul.c:11      SUB16 RP3,RP1
.org 0x65DF
    LDI16 RP1,0xA000 ; ahn8_wmul.c:12      LDI16 RP1,0xA000
.org 0x65E3
    CMP16 RP3,RP1 ; ahn8_wmul.c:13      CMP16 RP3,RP1
.org 0x65E5
    BHS +3 ; ahn8_wmul.c:14      BHS +3
.org 0x65E7
    JMP 0x6730 ; ahn8_wmul.c:15      JMP __frame_fault
.org 0x65EA
    LDS16 RP0,[SP+6] ; ahn8_wmul.c:16      LDS16 RP0,[SP+6]
.org 0x65ED
    STXI16 [RP3+0],RP0 ; ahn8_wmul.c:17      STXI16 [RP3+0],RP0
.org 0x65F0
    LDS16 RP0,[SP+4] ; ahn8_wmul.c:18      LDS16 RP0,[SP+4]
.org 0x65F3
    STXI16 [RP3+2],RP0 ; ahn8_wmul.c:19      STXI16 [RP3+2],RP0
.org 0x65F6
    LDS16 RP0,[SP+2] ; ahn8_wmul.c:20      LDS16 RP0,[SP+2]
.org 0x65F9
    STXI16 [RP3+4],RP0 ; ahn8_wmul.c:21      STXI16 [RP3+4],RP0
.org 0x65FC
    LDI16 RP0,0x0006 ; ahn8_wmul.c:24      LDI16 RP0,6
.org 0x6600
    ADD16 RP0,RP3 ; ahn8_wmul.c:25      ADD16 RP0,RP3
.org 0x6602
    LDI16 RP1,0x674C ; ahn8_wmul.c:26      LDI16 RP1,init_0
.org 0x6606
    LDI16 RP2,0x0008 ; ahn8_wmul.c:27      LDI16 RP2,8
.org 0x660A
    PUSH16 RP3 ; ahn8_wmul.c:28      PUSH16 RP3
.org 0x660C
    LDX R6,[RP1] ; ahn8_wmul.c:30      LDX R6,[RP1]
.org 0x660E
    STX [RP0],R6 ; ahn8_wmul.c:31      STX [RP0],R6
.org 0x6610
    INC16 RP0 ; ahn8_wmul.c:32      INC16 RP0
.org 0x6612
    INC16 RP1 ; ahn8_wmul.c:33      INC16 RP1
.org 0x6614
    DEC16 RP2 ; ahn8_wmul.c:34      DEC16 RP2
.org 0x6616
    BNE -12 ; ahn8_wmul.c:35      BNE L_4
.org 0x6618
    POP16 RP3 ; ahn8_wmul.c:36      POP16 RP3
.org 0x661A
    LDI16 RP0,0x0000 ; ahn8_wmul.c:44      LDI16 RP0,0x0000
.org 0x661E
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:45      STXI16 [RP3+14],RP0
.org 0x6621
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:47      LDXI16 RP0,[RP3+14]
.org 0x6624
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:48      LDXI16 RP1,[RP3+4]
.org 0x6627
    CMP16 RP0,RP1 ; ahn8_wmul.c:49      CMP16 RP0,RP1
.org 0x6629
    BLO +3 ; ahn8_wmul.c:50      BLO +3
.org 0x662B
    JMP 0x66E5 ; ahn8_wmul.c:51      JMP L_14
.org 0x662E
    LDI16 RP0,0x0000 ; ahn8_wmul.c:53      LDI16 RP0,0x0000
.org 0x6632
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:54      STXI16 [RP3+20],RP0
.org 0x6635
    LDI16 RP0,0x0000 ; ahn8_wmul.c:56      LDI16 RP0,0x0000
.org 0x6639
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:57      STXI16 [RP3+16],RP0
.org 0x663C
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:59      LDXI16 RP0,[RP3+16]
.org 0x663F
    PUSH16 RP0 ; ahn8_wmul.c:60      PUSH16 RP0
.org 0x6641
    LDXI16 RP0,[RP3+4] ; ahn8_wmul.c:61      LDXI16 RP0,[RP3+4]
.org 0x6644
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:62      LDXI16 RP1,[RP3+14]
.org 0x6647
    SUB16 RP0,RP1 ; ahn8_wmul.c:63      SUB16 RP0,RP1
.org 0x6649
    MOV16 RP1,RP0 ; ahn8_wmul.c:64      MOV16 RP1,RP0
.org 0x664B
    POP16 RP0 ; ahn8_wmul.c:65      POP16 RP0
.org 0x664D
    CMP16 RP0,RP1 ; ahn8_wmul.c:66      CMP16 RP0,RP1
.org 0x664F
    BLO +3 ; ahn8_wmul.c:67      BLO +3
.org 0x6651
    JMP 0x66D6 ; ahn8_wmul.c:68      JMP L_19
.org 0x6654
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:70      LDXI16 RP0,[RP3+14]
.org 0x6657
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:71      LDXI16 RP1,[RP3+16]
.org 0x665A
    ADD16 RP0,RP1 ; ahn8_wmul.c:72      ADD16 RP0,RP1
.org 0x665C
    STXI16 [RP3+18],RP0 ; ahn8_wmul.c:73      STXI16 [RP3+18],RP0
.org 0x665F
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:75      LDXI16 RP0,[RP3+0]
.org 0x6662
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:76      LDXI16 RP1,[RP3+14]
.org 0x6665
    ADD16 RP0,RP1 ; ahn8_wmul.c:77      ADD16 RP0,RP1
.org 0x6667
    LDX R0,[RP0] ; ahn8_wmul.c:78      LDX R0,[RP0]
.org 0x6669
    LDI R1,0x00 ; ahn8_wmul.c:79      LDI R1,0
.org 0x666C
    PUSH16 RP0 ; ahn8_wmul.c:80      PUSH16 RP0
.org 0x666E
    LDXI16 RP0,[RP3+2] ; ahn8_wmul.c:81      LDXI16 RP0,[RP3+2]
.org 0x6671
    LDXI16 RP1,[RP3+16] ; ahn8_wmul.c:82      LDXI16 RP1,[RP3+16]
.org 0x6674
    ADD16 RP0,RP1 ; ahn8_wmul.c:83      ADD16 RP0,RP1
.org 0x6676
    LDX R0,[RP0] ; ahn8_wmul.c:84      LDX R0,[RP0]
.org 0x6678
    LDI R1,0x00 ; ahn8_wmul.c:85      LDI R1,0
.org 0x667B
    MOV16 RP1,RP0 ; ahn8_wmul.c:86      MOV16 RP1,RP0
.org 0x667D
    POP16 RP0 ; ahn8_wmul.c:87      POP16 RP0
.org 0x667F
    CALL 0x6733 ; ahn8_wmul.c:88      CALL __mul
.org 0x6682
    PUSH16 RP0 ; ahn8_wmul.c:89      PUSH16 RP0
.org 0x6684
    LDI16 RP0,0x0006 ; ahn8_wmul.c:90      LDI16 RP0,6
.org 0x6688
    ADD16 RP0,RP3 ; ahn8_wmul.c:91      ADD16 RP0,RP3
.org 0x668A
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:92      LDXI16 RP1,[RP3+18]
.org 0x668D
    ADD16 RP0,RP1 ; ahn8_wmul.c:93      ADD16 RP0,RP1
.org 0x668F
    LDX R0,[RP0] ; ahn8_wmul.c:94      LDX R0,[RP0]
.org 0x6691
    LDI R1,0x00 ; ahn8_wmul.c:95      LDI R1,0
.org 0x6694
    MOV16 RP1,RP0 ; ahn8_wmul.c:96      MOV16 RP1,RP0
.org 0x6696
    POP16 RP0 ; ahn8_wmul.c:97      POP16 RP0
.org 0x6698
    ADD16 RP0,RP1 ; ahn8_wmul.c:98      ADD16 RP0,RP1
.org 0x669A
    LDXI16 RP1,[RP3+20] ; ahn8_wmul.c:99      LDXI16 RP1,[RP3+20]
.org 0x669D
    ADD16 RP0,RP1 ; ahn8_wmul.c:100      ADD16 RP0,RP1
.org 0x669F
    STXI16 [RP3+22],RP0 ; ahn8_wmul.c:101      STXI16 [RP3+22],RP0
.org 0x66A2
    LDI16 RP0,0x0006 ; ahn8_wmul.c:103      LDI16 RP0,6
.org 0x66A6
    ADD16 RP0,RP3 ; ahn8_wmul.c:104      ADD16 RP0,RP3
.org 0x66A8
    LDXI16 RP1,[RP3+18] ; ahn8_wmul.c:105      LDXI16 RP1,[RP3+18]
.org 0x66AB
    ADD16 RP0,RP1 ; ahn8_wmul.c:106      ADD16 RP0,RP1
.org 0x66AD
    PUSH16 RP0 ; ahn8_wmul.c:107      PUSH16 RP0
.org 0x66AF
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:108      LDXI16 RP0,[RP3+22]
.org 0x66B2
    LDI R1,0x00 ; ahn8_wmul.c:109      LDI R1,0
.org 0x66B5
    LDI R1,0x00 ; ahn8_wmul.c:110      LDI R1,0
.org 0x66B8
    POP16 RP1 ; ahn8_wmul.c:111      POP16 RP1
.org 0x66BA
    STX [RP1],R0 ; ahn8_wmul.c:112      STX [RP1],R0
.org 0x66BC
    LDXI16 RP0,[RP3+22] ; ahn8_wmul.c:114      LDXI16 RP0,[RP3+22]
.org 0x66BF
    MOV R0,R1 ; ahn8_wmul.c:115      MOV R0,R1
.org 0x66C1
    LDI R1,0x00 ; ahn8_wmul.c:116      LDI R1,0
.org 0x66C4
    STXI16 [RP3+20],RP0 ; ahn8_wmul.c:117      STXI16 [RP3+20],RP0
.org 0x66C7
    LDXI16 RP0,[RP3+16] ; ahn8_wmul.c:121      LDXI16 RP0,[RP3+16]
.org 0x66CA
    MOV16 RP2,RP0 ; ahn8_wmul.c:122      MOV16 RP2,RP0
.org 0x66CC
    INC16 RP0 ; ahn8_wmul.c:123      INC16 RP0
.org 0x66CE
    STXI16 [RP3+16],RP0 ; ahn8_wmul.c:124      STXI16 [RP3+16],RP0
.org 0x66D1
    MOV16 RP0,RP2 ; ahn8_wmul.c:125      MOV16 RP0,RP2
.org 0x66D3
    JMP 0x663C ; ahn8_wmul.c:126      JMP L_17
.org 0x66D6
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:132      LDXI16 RP0,[RP3+14]
.org 0x66D9
    MOV16 RP2,RP0 ; ahn8_wmul.c:133      MOV16 RP2,RP0
.org 0x66DB
    INC16 RP0 ; ahn8_wmul.c:134      INC16 RP0
.org 0x66DD
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:135      STXI16 [RP3+14],RP0
.org 0x66E0
    MOV16 RP0,RP2 ; ahn8_wmul.c:136      MOV16 RP0,RP2
.org 0x66E2
    JMP 0x6621 ; ahn8_wmul.c:137      JMP L_12
.org 0x66E5
    LDI16 RP0,0x0000 ; ahn8_wmul.c:141      LDI16 RP0,0x0000
.org 0x66E9
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:142      STXI16 [RP3+14],RP0
.org 0x66EC
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:144      LDXI16 RP0,[RP3+14]
.org 0x66EF
    LDXI16 RP1,[RP3+4] ; ahn8_wmul.c:145      LDXI16 RP1,[RP3+4]
.org 0x66F2
    CMP16 RP0,RP1 ; ahn8_wmul.c:146      CMP16 RP0,RP1
.org 0x66F4
    BHS +47 ; ahn8_wmul.c:147      BHS L_24
.org 0x66F6
    LDXI16 RP0,[RP3+0] ; ahn8_wmul.c:149      LDXI16 RP0,[RP3+0]
.org 0x66F9
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:150      LDXI16 RP1,[RP3+14]
.org 0x66FC
    ADD16 RP0,RP1 ; ahn8_wmul.c:151      ADD16 RP0,RP1
.org 0x66FE
    PUSH16 RP0 ; ahn8_wmul.c:152      PUSH16 RP0
.org 0x6700
    LDI16 RP0,0x0006 ; ahn8_wmul.c:153      LDI16 RP0,6
.org 0x6704
    ADD16 RP0,RP3 ; ahn8_wmul.c:154      ADD16 RP0,RP3
.org 0x6706
    LDXI16 RP1,[RP3+14] ; ahn8_wmul.c:155      LDXI16 RP1,[RP3+14]
.org 0x6709
    ADD16 RP0,RP1 ; ahn8_wmul.c:156      ADD16 RP0,RP1
.org 0x670B
    LDX R0,[RP0] ; ahn8_wmul.c:157      LDX R0,[RP0]
.org 0x670D
    LDI R1,0x00 ; ahn8_wmul.c:158      LDI R1,0
.org 0x6710
    LDI R1,0x00 ; ahn8_wmul.c:159      LDI R1,0
.org 0x6713
    POP16 RP1 ; ahn8_wmul.c:160      POP16 RP1
.org 0x6715
    STX [RP1],R0 ; ahn8_wmul.c:161      STX [RP1],R0
.org 0x6717
    LDXI16 RP0,[RP3+14] ; ahn8_wmul.c:163      LDXI16 RP0,[RP3+14]
.org 0x671A
    MOV16 RP2,RP0 ; ahn8_wmul.c:164      MOV16 RP2,RP0
.org 0x671C
    INC16 RP0 ; ahn8_wmul.c:165      INC16 RP0
.org 0x671E
    STXI16 [RP3+14],RP0 ; ahn8_wmul.c:166      STXI16 [RP3+14],RP0
.org 0x6721
    MOV16 RP0,RP2 ; ahn8_wmul.c:167      MOV16 RP0,RP2
.org 0x6723
    JR -57 ; ahn8_wmul.c:168      JR L_22
.org 0x6725
    LDI16 RP0,0x0000 ; ahn8_wmul.c:172      LDI16 RP0,0
.org 0x6729
    LDI16 RP1,0x0018 ; ahn8_wmul.c:174      LDI16 RP1,24
.org 0x672D
    ADD16 RP3,RP1 ; ahn8_wmul.c:175      ADD16 RP3,RP1
.org 0x672F
    RET ; ahn8_wmul.c:176      RET
.org 0x6730
    HALT ; ahn8_wmul.c:178      HALT
.org 0x6731
    JR -3 ; ahn8_wmul.c:179      JR __frame_fault
.org 0x6733
    LDI16 RP2,0x0000 ; ahn8_wmul.c:182      LDI16 RP2,0
.org 0x6737
    SHR R3 ; ahn8_wmul.c:184      SHR R3
.org 0x6739
    RCR R2 ; ahn8_wmul.c:185      RCR R2
.org 0x673B
    BCC +2 ; ahn8_wmul.c:186      BCC __mul_next
.org 0x673D
    ADD16 RP2,RP0 ; ahn8_wmul.c:187      ADD16 RP2,RP0
.org 0x673F
    ADD16 RP0,RP0 ; ahn8_wmul.c:189      ADD16 RP0,RP0
.org 0x6741
    TEST R3,R3 ; ahn8_wmul.c:190      TEST R3,R3
.org 0x6743
    BNE -14 ; ahn8_wmul.c:191      BNE __mul_loop
.org 0x6745
    TEST R2,R2 ; ahn8_wmul.c:192      TEST R2,R2
.org 0x6747
    BNE -18 ; ahn8_wmul.c:193      BNE __mul_loop
.org 0x6749
    MOV16 RP0,RP2 ; ahn8_wmul.c:194      MOV16 RP0,RP2
.org 0x674B
    RET ; ahn8_wmul.c:195      RET
.org 0x674C
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x6754
    RET ; ahn8_wdiv.c:6      RET
.org 0x6755
    LDI16 RP1,0x000A ; ahn8_wdiv.c:10      LDI16 RP1,10
.org 0x6759
    SUB16 RP3,RP1 ; ahn8_wdiv.c:11      SUB16 RP3,RP1
.org 0x675B
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:12      LDI16 RP1,0xA000
.org 0x675F
    CMP16 RP3,RP1 ; ahn8_wdiv.c:13      CMP16 RP3,RP1
.org 0x6761
    BHS +3 ; ahn8_wdiv.c:14      BHS +3
.org 0x6763
    JMP 0x6C15 ; ahn8_wdiv.c:15      JMP __frame_fault
.org 0x6766
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:16      LDS16 RP0,[SP+4]
.org 0x6769
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:17      STXI16 [RP3+0],RP0
.org 0x676C
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:18      LDS16 RP0,[SP+2]
.org 0x676F
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:19      STXI16 [RP3+2],RP0
.org 0x6772
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:23      LDI16 RP0,0x0001
.org 0x6776
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:24      STXI16 [RP3+6],RP0
.org 0x6779
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:28      LDI16 RP0,0x0000
.org 0x677D
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:29      STXI16 [RP3+4],RP0
.org 0x6780
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:31      LDXI16 RP0,[RP3+4]
.org 0x6783
    LDXI16 RP1,[RP3+2] ; ahn8_wdiv.c:32      LDXI16 RP1,[RP3+2]
.org 0x6786
    CMP16 RP0,RP1 ; ahn8_wdiv.c:33      CMP16 RP0,RP1
.org 0x6788
    BHS +81 ; ahn8_wdiv.c:34      BHS L_10
.org 0x678A
    LDI16 RP0,0x00FF ; ahn8_wdiv.c:36      LDI16 RP0,0x00FF
.org 0x678E
    PUSH16 RP0 ; ahn8_wdiv.c:37      PUSH16 RP0
.org 0x6790
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:38      LDXI16 RP0,[RP3+0]
.org 0x6793
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:39      LDXI16 RP1,[RP3+4]
.org 0x6796
    ADD16 RP0,RP1 ; ahn8_wdiv.c:40      ADD16 RP0,RP1
.org 0x6798
    LDX R0,[RP0] ; ahn8_wdiv.c:41      LDX R0,[RP0]
.org 0x679A
    LDI R1,0x00 ; ahn8_wdiv.c:42      LDI R1,0
.org 0x679D
    MOV16 RP1,RP0 ; ahn8_wdiv.c:43      MOV16 RP1,RP0
.org 0x679F
    POP16 RP0 ; ahn8_wdiv.c:44      POP16 RP0
.org 0x67A1
    SUB16 RP0,RP1 ; ahn8_wdiv.c:45      SUB16 RP0,RP1
.org 0x67A3
    LDXI16 RP1,[RP3+6] ; ahn8_wdiv.c:46      LDXI16 RP1,[RP3+6]
.org 0x67A6
    ADD16 RP0,RP1 ; ahn8_wdiv.c:47      ADD16 RP0,RP1
.org 0x67A8
    STXI16 [RP3+8],RP0 ; ahn8_wdiv.c:48      STXI16 [RP3+8],RP0
.org 0x67AB
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:49      LDXI16 RP0,[RP3+0]
.org 0x67AE
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:50      LDXI16 RP1,[RP3+4]
.org 0x67B1
    ADD16 RP0,RP1 ; ahn8_wdiv.c:51      ADD16 RP0,RP1
.org 0x67B3
    PUSH16 RP0 ; ahn8_wdiv.c:52      PUSH16 RP0
.org 0x67B5
    LDXI16 RP0,[RP3+8] ; ahn8_wdiv.c:53      LDXI16 RP0,[RP3+8]
.org 0x67B8
    LDI R1,0x00 ; ahn8_wdiv.c:54      LDI R1,0
.org 0x67BB
    LDI R1,0x00 ; ahn8_wdiv.c:55      LDI R1,0
.org 0x67BE
    POP16 RP1 ; ahn8_wdiv.c:56      POP16 RP1
.org 0x67C0
    STX [RP1],R0 ; ahn8_wdiv.c:57      STX [RP1],R0
.org 0x67C2
    LDXI16 RP0,[RP3+8] ; ahn8_wdiv.c:58      LDXI16 RP0,[RP3+8]
.org 0x67C5
    MOV R0,R1 ; ahn8_wdiv.c:59      MOV R0,R1
.org 0x67C7
    LDI R1,0x00 ; ahn8_wdiv.c:60      LDI R1,0
.org 0x67CA
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:61      STXI16 [RP3+6],RP0
.org 0x67CD
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:64      LDXI16 RP0,[RP3+4]
.org 0x67D0
    MOV16 RP2,RP0 ; ahn8_wdiv.c:65      MOV16 RP2,RP0
.org 0x67D2
    INC16 RP0 ; ahn8_wdiv.c:66      INC16 RP0
.org 0x67D4
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:67      STXI16 [RP3+4],RP0
.org 0x67D7
    MOV16 RP0,RP2 ; ahn8_wdiv.c:68      MOV16 RP0,RP2
.org 0x67D9
    JR -91 ; ahn8_wdiv.c:69      JR L_8
.org 0x67DB
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:73      LDI16 RP0,0
.org 0x67DF
    LDI16 RP1,0x000A ; ahn8_wdiv.c:75      LDI16 RP1,10
.org 0x67E3
    ADD16 RP3,RP1 ; ahn8_wdiv.c:76      ADD16 RP3,RP1
.org 0x67E5
    RET ; ahn8_wdiv.c:77      RET
.org 0x67E6
    LDI16 RP1,0x0008 ; ahn8_wdiv.c:81      LDI16 RP1,8
.org 0x67EA
    SUB16 RP3,RP1 ; ahn8_wdiv.c:82      SUB16 RP3,RP1
.org 0x67EC
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:83      LDI16 RP1,0xA000
.org 0x67F0
    CMP16 RP3,RP1 ; ahn8_wdiv.c:84      CMP16 RP3,RP1
.org 0x67F2
    BHS +3 ; ahn8_wdiv.c:85      BHS +3
.org 0x67F4
    JMP 0x6C15 ; ahn8_wdiv.c:86      JMP __frame_fault
.org 0x67F7
    LDS16 RP0,[SP+6] ; ahn8_wdiv.c:87      LDS16 RP0,[SP+6]
.org 0x67FA
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:88      STXI16 [RP3+0],RP0
.org 0x67FD
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:89      LDS16 RP0,[SP+4]
.org 0x6800
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:90      STXI16 [RP3+2],RP0
.org 0x6803
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:91      LDS16 RP0,[SP+2]
.org 0x6806
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:92      STXI16 [RP3+4],RP0
.org 0x6809
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:96      LDXI16 RP0,[RP3+4]
.org 0x680C
    OR R0,R1 ; ahn8_wdiv.c:97      OR R0,R1
.org 0x680E
    BEQ +96 ; ahn8_wdiv.c:98      BEQ L_18
.org 0x6810
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:100      LDXI16 RP0,[RP3+4]
.org 0x6813
    MOV16 RP2,RP0 ; ahn8_wdiv.c:101      MOV16 RP2,RP0
.org 0x6815
    DEC16 RP0 ; ahn8_wdiv.c:102      DEC16 RP0
.org 0x6817
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:103      STXI16 [RP3+4],RP0
.org 0x681A
    MOV16 RP0,RP2 ; ahn8_wdiv.c:104      MOV16 RP0,RP2
.org 0x681C
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:105      LDXI16 RP0,[RP3+0]
.org 0x681F
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:106      LDXI16 RP1,[RP3+4]
.org 0x6822
    ADD16 RP0,RP1 ; ahn8_wdiv.c:107      ADD16 RP0,RP1
.org 0x6824
    LDX R0,[RP0] ; ahn8_wdiv.c:108      LDX R0,[RP0]
.org 0x6826
    LDI R1,0x00 ; ahn8_wdiv.c:109      LDI R1,0
.org 0x6829
    PUSH16 RP0 ; ahn8_wdiv.c:110      PUSH16 RP0
.org 0x682B
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:111      LDXI16 RP0,[RP3+2]
.org 0x682E
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:112      LDXI16 RP1,[RP3+4]
.org 0x6831
    ADD16 RP0,RP1 ; ahn8_wdiv.c:113      ADD16 RP0,RP1
.org 0x6833
    LDX R0,[RP0] ; ahn8_wdiv.c:114      LDX R0,[RP0]
.org 0x6835
    LDI R1,0x00 ; ahn8_wdiv.c:115      LDI R1,0
.org 0x6838
    MOV16 RP1,RP0 ; ahn8_wdiv.c:116      MOV16 RP1,RP0
.org 0x683A
    POP16 RP0 ; ahn8_wdiv.c:117      POP16 RP0
.org 0x683C
    CMP16 RP0,RP1 ; ahn8_wdiv.c:118      CMP16 RP0,RP1
.org 0x683E
    BEQ +46 ; ahn8_wdiv.c:119      BEQ L_20
.org 0x6840
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:121      LDXI16 RP0,[RP3+0]
.org 0x6843
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:122      LDXI16 RP1,[RP3+4]
.org 0x6846
    ADD16 RP0,RP1 ; ahn8_wdiv.c:123      ADD16 RP0,RP1
.org 0x6848
    LDX R0,[RP0] ; ahn8_wdiv.c:124      LDX R0,[RP0]
.org 0x684A
    LDI R1,0x00 ; ahn8_wdiv.c:125      LDI R1,0
.org 0x684D
    PUSH16 RP0 ; ahn8_wdiv.c:126      PUSH16 RP0
.org 0x684F
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:127      LDXI16 RP0,[RP3+2]
.org 0x6852
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:128      LDXI16 RP1,[RP3+4]
.org 0x6855
    ADD16 RP0,RP1 ; ahn8_wdiv.c:129      ADD16 RP0,RP1
.org 0x6857
    LDX R0,[RP0] ; ahn8_wdiv.c:130      LDX R0,[RP0]
.org 0x6859
    LDI R1,0x00 ; ahn8_wdiv.c:131      LDI R1,0
.org 0x685C
    MOV16 RP1,RP0 ; ahn8_wdiv.c:132      MOV16 RP1,RP0
.org 0x685E
    POP16 RP0 ; ahn8_wdiv.c:133      POP16 RP0
.org 0x6860
    CMP16 RP0,RP1 ; ahn8_wdiv.c:134      CMP16 RP0,RP1
.org 0x6862
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:135      LDI16 RP0,1
.org 0x6866
    BGT +4 ; ahn8_wdiv.c:136      BGT +4
.org 0x6868
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:137      LDI16 RP0,0
.org 0x686C
    JR +12 ; ahn8_wdiv.c:138      JR L_12
.org 0x686E
    JR -103 ; ahn8_wdiv.c:142      JR L_16
.org 0x6870
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:146      LDI16 RP0,0x0001
.org 0x6874
    JR +4 ; ahn8_wdiv.c:147      JR L_12
.org 0x6876
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:149      LDI16 RP0,0
.org 0x687A
    LDI16 RP1,0x0008 ; ahn8_wdiv.c:151      LDI16 RP1,8
.org 0x687E
    ADD16 RP3,RP1 ; ahn8_wdiv.c:152      ADD16 RP3,RP1
.org 0x6880
    RET ; ahn8_wdiv.c:153      RET
.org 0x6881
    LDI16 RP1,0x0020 ; ahn8_wdiv.c:157      LDI16 RP1,32
.org 0x6885
    SUB16 RP3,RP1 ; ahn8_wdiv.c:158      SUB16 RP3,RP1
.org 0x6887
    LDI16 RP1,0xA000 ; ahn8_wdiv.c:159      LDI16 RP1,0xA000
.org 0x688B
    CMP16 RP3,RP1 ; ahn8_wdiv.c:160      CMP16 RP3,RP1
.org 0x688D
    BHS +3 ; ahn8_wdiv.c:161      BHS +3
.org 0x688F
    JMP 0x6C15 ; ahn8_wdiv.c:162      JMP __frame_fault
.org 0x6892
    LDS16 RP0,[SP+8] ; ahn8_wdiv.c:163      LDS16 RP0,[SP+8]
.org 0x6895
    STXI16 [RP3+0],RP0 ; ahn8_wdiv.c:164      STXI16 [RP3+0],RP0
.org 0x6898
    LDS16 RP0,[SP+6] ; ahn8_wdiv.c:165      LDS16 RP0,[SP+6]
.org 0x689B
    STXI16 [RP3+2],RP0 ; ahn8_wdiv.c:166      STXI16 [RP3+2],RP0
.org 0x689E
    LDS16 RP0,[SP+4] ; ahn8_wdiv.c:167      LDS16 RP0,[SP+4]
.org 0x68A1
    STXI16 [RP3+4],RP0 ; ahn8_wdiv.c:168      STXI16 [RP3+4],RP0
.org 0x68A4
    LDS16 RP0,[SP+2] ; ahn8_wdiv.c:169      LDS16 RP0,[SP+2]
.org 0x68A7
    STXI16 [RP3+6],RP0 ; ahn8_wdiv.c:170      STXI16 [RP3+6],RP0
.org 0x68AA
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:173      LDI16 RP0,8
.org 0x68AE
    ADD16 RP0,RP3 ; ahn8_wdiv.c:174      ADD16 RP0,RP3
.org 0x68B0
    LDI16 RP1,0x6C18 ; ahn8_wdiv.c:175      LDI16 RP1,init_0
.org 0x68B4
    LDI16 RP2,0x0008 ; ahn8_wdiv.c:176      LDI16 RP2,8
.org 0x68B8
    PUSH16 RP3 ; ahn8_wdiv.c:177      PUSH16 RP3
.org 0x68BA
    LDX R6,[RP1] ; ahn8_wdiv.c:179      LDX R6,[RP1]
.org 0x68BC
    STX [RP0],R6 ; ahn8_wdiv.c:180      STX [RP0],R6
.org 0x68BE
    INC16 RP0 ; ahn8_wdiv.c:181      INC16 RP0
.org 0x68C0
    INC16 RP1 ; ahn8_wdiv.c:182      INC16 RP1
.org 0x68C2
    DEC16 RP2 ; ahn8_wdiv.c:183      DEC16 RP2
.org 0x68C4
    BNE -12 ; ahn8_wdiv.c:184      BNE L_25
.org 0x68C6
    POP16 RP3 ; ahn8_wdiv.c:185      POP16 RP3
.org 0x68C8
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:193      LDI16 RP0,0x0000
.org 0x68CC
    STXI16 [RP3+26],RP0 ; ahn8_wdiv.c:194      STXI16 [RP3+26],RP0
.org 0x68CF
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:196      LDI16 RP0,0x0000
.org 0x68D3
    STXI16 [RP3+28],RP0 ; ahn8_wdiv.c:197      STXI16 [RP3+28],RP0
.org 0x68D6
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:199      LDI16 RP0,0x0000
.org 0x68DA
    STXI16 [RP3+30],RP0 ; ahn8_wdiv.c:200      STXI16 [RP3+30],RP0
.org 0x68DD
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:203      LDI16 RP0,0x0000
.org 0x68E1
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:204      STXI16 [RP3+16],RP0
.org 0x68E4
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:206      LDXI16 RP0,[RP3+16]
.org 0x68E7
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:207      LDXI16 RP1,[RP3+4]
.org 0x68EA
    CMP16 RP0,RP1 ; ahn8_wdiv.c:208      CMP16 RP0,RP1
.org 0x68EC
    BHS +43 ; ahn8_wdiv.c:209      BHS L_38
.org 0x68EE
    LDXI16 RP0,[RP3+30] ; ahn8_wdiv.c:211      LDXI16 RP0,[RP3+30]
.org 0x68F1
    PUSH16 RP0 ; ahn8_wdiv.c:212      PUSH16 RP0
.org 0x68F3
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:213      LDXI16 RP0,[RP3+2]
.org 0x68F6
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:214      LDXI16 RP1,[RP3+16]
.org 0x68F9
    ADD16 RP0,RP1 ; ahn8_wdiv.c:215      ADD16 RP0,RP1
.org 0x68FB
    LDX R0,[RP0] ; ahn8_wdiv.c:216      LDX R0,[RP0]
.org 0x68FD
    LDI R1,0x00 ; ahn8_wdiv.c:217      LDI R1,0
.org 0x6900
    MOV16 RP1,RP0 ; ahn8_wdiv.c:218      MOV16 RP1,RP0
.org 0x6902
    POP16 RP0 ; ahn8_wdiv.c:219      POP16 RP0
.org 0x6904
    OR R0,R2 ; ahn8_wdiv.c:220      OR R0,R2
.org 0x6906
    OR R1,R3 ; ahn8_wdiv.c:221      OR R1,R3
.org 0x6908
    STXI16 [RP3+30],RP0 ; ahn8_wdiv.c:222      STXI16 [RP3+30],RP0
.org 0x690B
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:224      LDXI16 RP0,[RP3+16]
.org 0x690E
    MOV16 RP2,RP0 ; ahn8_wdiv.c:225      MOV16 RP2,RP0
.org 0x6910
    INC16 RP0 ; ahn8_wdiv.c:226      INC16 RP0
.org 0x6912
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:227      STXI16 [RP3+16],RP0
.org 0x6915
    MOV16 RP0,RP2 ; ahn8_wdiv.c:228      MOV16 RP0,RP2
.org 0x6917
    JR -53 ; ahn8_wdiv.c:229      JR L_36
.org 0x6919
    LDXI16 RP0,[RP3+30] ; ahn8_wdiv.c:233      LDXI16 RP0,[RP3+30]
.org 0x691C
    OR R0,R1 ; ahn8_wdiv.c:234      OR R0,R1
.org 0x691E
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:235      LDI16 RP0,0
.org 0x6922
    BNE +2 ; ahn8_wdiv.c:236      BNE +2
.org 0x6924
    INC16 RP0 ; ahn8_wdiv.c:237      INC16 RP0
.org 0x6926
    OR R0,R1 ; ahn8_wdiv.c:238      OR R0,R1
.org 0x6928
    BEQ +7 ; ahn8_wdiv.c:239      BEQ L_39
.org 0x692A
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:241      LDI16 RP0,0x0001
.org 0x692E
    JMP 0x6C0E ; ahn8_wdiv.c:242      JMP L_22
.org 0x6931
    LDXI16 RP0,[RP3+6] ; ahn8_wdiv.c:245      LDXI16 RP0,[RP3+6]
.org 0x6934
    ANDI R0,0x01 ; ahn8_wdiv.c:246      ANDI R0,1
.org 0x6937
    LDI R1,0x00 ; ahn8_wdiv.c:247      LDI R1,0
.org 0x693A
    OR R0,R1 ; ahn8_wdiv.c:248      OR R0,R1
.org 0x693C
    BNE +3 ; ahn8_wdiv.c:249      BNE +3
.org 0x693E
    JMP 0x69C9 ; ahn8_wdiv.c:250      JMP L_41
.org 0x6941
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:252      LDXI16 RP0,[RP3+0]
.org 0x6944
    PUSH16 RP0 ; ahn8_wdiv.c:253      PUSH16 RP0
.org 0x6946
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:254      LDXI16 RP0,[RP3+4]
.org 0x6949
    DEC16 RP0 ; ahn8_wdiv.c:255      DEC16 RP0
.org 0x694B
    MOV16 RP1,RP0 ; ahn8_wdiv.c:256      MOV16 RP1,RP0
.org 0x694D
    POP16 RP0 ; ahn8_wdiv.c:257      POP16 RP0
.org 0x694F
    ADD16 RP0,RP1 ; ahn8_wdiv.c:258      ADD16 RP0,RP1
.org 0x6951
    LDX R0,[RP0] ; ahn8_wdiv.c:259      LDX R0,[RP0]
.org 0x6953
    LDI R1,0x00 ; ahn8_wdiv.c:260      LDI R1,0
.org 0x6956
    ANDI R0,0x80 ; ahn8_wdiv.c:261      ANDI R0,128
.org 0x6959
    LDI R1,0x00 ; ahn8_wdiv.c:262      LDI R1,0
.org 0x695C
    LDI16 RP1,0x0000 ; ahn8_wdiv.c:263      LDI16 RP1,0x0000
.org 0x6960
    CMP16 RP0,RP1 ; ahn8_wdiv.c:264      CMP16 RP0,RP1
.org 0x6962
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:265      LDI16 RP0,1
.org 0x6966
    BNE +4 ; ahn8_wdiv.c:266      BNE +4
.org 0x6968
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:267      LDI16 RP0,0
.org 0x696C
    STXI16 [RP3+26],RP0 ; ahn8_wdiv.c:268      STXI16 [RP3+26],RP0
.org 0x696F
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:269      LDXI16 RP0,[RP3+2]
.org 0x6972
    PUSH16 RP0 ; ahn8_wdiv.c:270      PUSH16 RP0
.org 0x6974
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:271      LDXI16 RP0,[RP3+4]
.org 0x6977
    DEC16 RP0 ; ahn8_wdiv.c:272      DEC16 RP0
.org 0x6979
    MOV16 RP1,RP0 ; ahn8_wdiv.c:273      MOV16 RP1,RP0
.org 0x697B
    POP16 RP0 ; ahn8_wdiv.c:274      POP16 RP0
.org 0x697D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:275      ADD16 RP0,RP1
.org 0x697F
    LDX R0,[RP0] ; ahn8_wdiv.c:276      LDX R0,[RP0]
.org 0x6981
    LDI R1,0x00 ; ahn8_wdiv.c:277      LDI R1,0
.org 0x6984
    ANDI R0,0x80 ; ahn8_wdiv.c:278      ANDI R0,128
.org 0x6987
    LDI R1,0x00 ; ahn8_wdiv.c:279      LDI R1,0
.org 0x698A
    LDI16 RP1,0x0000 ; ahn8_wdiv.c:280      LDI16 RP1,0x0000
.org 0x698E
    CMP16 RP0,RP1 ; ahn8_wdiv.c:281      CMP16 RP0,RP1
.org 0x6990
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:282      LDI16 RP0,1
.org 0x6994
    BNE +4 ; ahn8_wdiv.c:283      BNE +4
.org 0x6996
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:284      LDI16 RP0,0
.org 0x699A
    STXI16 [RP3+28],RP0 ; ahn8_wdiv.c:285      STXI16 [RP3+28],RP0
.org 0x699D
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:287      LDXI16 RP0,[RP3+26]
.org 0x69A0
    OR R0,R1 ; ahn8_wdiv.c:288      OR R0,R1
.org 0x69A2
    BEQ +15 ; ahn8_wdiv.c:289      BEQ L_44
.org 0x69A4
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:291      LDXI16 RP0,[RP3+0]
.org 0x69A7
    PUSH16 RP0 ; ahn8_wdiv.c:292      PUSH16 RP0
.org 0x69A9
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:293      LDXI16 RP0,[RP3+4]
.org 0x69AC
    PUSH16 RP0 ; ahn8_wdiv.c:294      PUSH16 RP0
.org 0x69AE
    CALL 0x6755 ; ahn8_wdiv.c:295      CALL fn_negate_0
.org 0x69B1
    ADJSP +4 ; ahn8_wdiv.c:296      ADJSP +4
.org 0x69B3
    LDXI16 RP0,[RP3+28] ; ahn8_wdiv.c:298      LDXI16 RP0,[RP3+28]
.org 0x69B6
    OR R0,R1 ; ahn8_wdiv.c:299      OR R0,R1
.org 0x69B8
    BEQ +15 ; ahn8_wdiv.c:300      BEQ L_46
.org 0x69BA
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:302      LDXI16 RP0,[RP3+2]
.org 0x69BD
    PUSH16 RP0 ; ahn8_wdiv.c:303      PUSH16 RP0
.org 0x69BF
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:304      LDXI16 RP0,[RP3+4]
.org 0x69C2
    PUSH16 RP0 ; ahn8_wdiv.c:305      PUSH16 RP0
.org 0x69C4
    CALL 0x6755 ; ahn8_wdiv.c:306      CALL fn_negate_0
.org 0x69C7
    ADJSP +4 ; ahn8_wdiv.c:307      ADJSP +4
.org 0x69C9
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:312      LDI16 RP0,0x0000
.org 0x69CD
    STXI16 [RP3+18],RP0 ; ahn8_wdiv.c:313      STXI16 [RP3+18],RP0
.org 0x69D0
    LDXI16 RP0,[RP3+18] ; ahn8_wdiv.c:315      LDXI16 RP0,[RP3+18]
.org 0x69D3
    PUSH16 RP0 ; ahn8_wdiv.c:316      PUSH16 RP0
.org 0x69D5
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:317      LDXI16 RP0,[RP3+4]
.org 0x69D8
    SHL R0 ; ahn8_wdiv.c:318      SHL R0
.org 0x69DA
    RCL R1 ; ahn8_wdiv.c:319      RCL R1
.org 0x69DC
    SHL R0 ; ahn8_wdiv.c:320      SHL R0
.org 0x69DE
    RCL R1 ; ahn8_wdiv.c:321      RCL R1
.org 0x69E0
    SHL R0 ; ahn8_wdiv.c:322      SHL R0
.org 0x69E2
    RCL R1 ; ahn8_wdiv.c:323      RCL R1
.org 0x69E4
    MOV16 RP1,RP0 ; ahn8_wdiv.c:324      MOV16 RP1,RP0
.org 0x69E6
    POP16 RP0 ; ahn8_wdiv.c:325      POP16 RP0
.org 0x69E8
    CMP16 RP0,RP1 ; ahn8_wdiv.c:326      CMP16 RP0,RP1
.org 0x69EA
    BLO +3 ; ahn8_wdiv.c:327      BLO +3
.org 0x69EC
    JMP 0x6B86 ; ahn8_wdiv.c:328      JMP L_51
.org 0x69EF
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:330      LDI16 RP0,0x0000
.org 0x69F3
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:331      STXI16 [RP3+22],RP0
.org 0x69F6
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:333      LDI16 RP0,0x0000
.org 0x69FA
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:334      STXI16 [RP3+16],RP0
.org 0x69FD
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:336      LDXI16 RP0,[RP3+16]
.org 0x6A00
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:337      LDXI16 RP1,[RP3+4]
.org 0x6A03
    CMP16 RP0,RP1 ; ahn8_wdiv.c:338      CMP16 RP0,RP1
.org 0x6A05
    BHS +73 ; ahn8_wdiv.c:339      BHS L_56
.org 0x6A07
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:341      LDXI16 RP0,[RP3+0]
.org 0x6A0A
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:342      LDXI16 RP1,[RP3+16]
.org 0x6A0D
    ADD16 RP0,RP1 ; ahn8_wdiv.c:343      ADD16 RP0,RP1
.org 0x6A0F
    LDX R0,[RP0] ; ahn8_wdiv.c:344      LDX R0,[RP0]
.org 0x6A11
    LDI R1,0x00 ; ahn8_wdiv.c:345      LDI R1,0
.org 0x6A14
    SHL R0 ; ahn8_wdiv.c:346      SHL R0
.org 0x6A16
    RCL R1 ; ahn8_wdiv.c:347      RCL R1
.org 0x6A18
    LDXI16 RP1,[RP3+22] ; ahn8_wdiv.c:348      LDXI16 RP1,[RP3+22]
.org 0x6A1B
    ADD16 RP0,RP1 ; ahn8_wdiv.c:349      ADD16 RP0,RP1
.org 0x6A1D
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:350      STXI16 [RP3+20],RP0
.org 0x6A20
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:351      LDXI16 RP0,[RP3+0]
.org 0x6A23
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:352      LDXI16 RP1,[RP3+16]
.org 0x6A26
    ADD16 RP0,RP1 ; ahn8_wdiv.c:353      ADD16 RP0,RP1
.org 0x6A28
    PUSH16 RP0 ; ahn8_wdiv.c:354      PUSH16 RP0
.org 0x6A2A
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:355      LDXI16 RP0,[RP3+20]
.org 0x6A2D
    LDI R1,0x00 ; ahn8_wdiv.c:356      LDI R1,0
.org 0x6A30
    LDI R1,0x00 ; ahn8_wdiv.c:357      LDI R1,0
.org 0x6A33
    POP16 RP1 ; ahn8_wdiv.c:358      POP16 RP1
.org 0x6A35
    STX [RP1],R0 ; ahn8_wdiv.c:359      STX [RP1],R0
.org 0x6A37
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:360      LDXI16 RP0,[RP3+20]
.org 0x6A3A
    MOV R0,R1 ; ahn8_wdiv.c:361      MOV R0,R1
.org 0x6A3C
    LDI R1,0x00 ; ahn8_wdiv.c:362      LDI R1,0
.org 0x6A3F
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:363      STXI16 [RP3+22],RP0
.org 0x6A42
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:366      LDXI16 RP0,[RP3+16]
.org 0x6A45
    MOV16 RP2,RP0 ; ahn8_wdiv.c:367      MOV16 RP2,RP0
.org 0x6A47
    INC16 RP0 ; ahn8_wdiv.c:368      INC16 RP0
.org 0x6A49
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:369      STXI16 [RP3+16],RP0
.org 0x6A4C
    MOV16 RP0,RP2 ; ahn8_wdiv.c:370      MOV16 RP0,RP2
.org 0x6A4E
    JR -83 ; ahn8_wdiv.c:371      JR L_54
.org 0x6A50
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:375      LDI16 RP0,0x0000
.org 0x6A54
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:376      STXI16 [RP3+16],RP0
.org 0x6A57
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:378      LDXI16 RP0,[RP3+16]
.org 0x6A5A
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:379      LDXI16 RP1,[RP3+4]
.org 0x6A5D
    CMP16 RP0,RP1 ; ahn8_wdiv.c:380      CMP16 RP0,RP1
.org 0x6A5F
    BHS +79 ; ahn8_wdiv.c:381      BHS L_61
.org 0x6A61
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:383      LDI16 RP0,8
.org 0x6A65
    ADD16 RP0,RP3 ; ahn8_wdiv.c:384      ADD16 RP0,RP3
.org 0x6A67
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:385      LDXI16 RP1,[RP3+16]
.org 0x6A6A
    ADD16 RP0,RP1 ; ahn8_wdiv.c:386      ADD16 RP0,RP1
.org 0x6A6C
    LDX R0,[RP0] ; ahn8_wdiv.c:387      LDX R0,[RP0]
.org 0x6A6E
    LDI R1,0x00 ; ahn8_wdiv.c:388      LDI R1,0
.org 0x6A71
    SHL R0 ; ahn8_wdiv.c:389      SHL R0
.org 0x6A73
    RCL R1 ; ahn8_wdiv.c:390      RCL R1
.org 0x6A75
    LDXI16 RP1,[RP3+22] ; ahn8_wdiv.c:391      LDXI16 RP1,[RP3+22]
.org 0x6A78
    ADD16 RP0,RP1 ; ahn8_wdiv.c:392      ADD16 RP0,RP1
.org 0x6A7A
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:393      STXI16 [RP3+20],RP0
.org 0x6A7D
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:394      LDI16 RP0,8
.org 0x6A81
    ADD16 RP0,RP3 ; ahn8_wdiv.c:395      ADD16 RP0,RP3
.org 0x6A83
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:396      LDXI16 RP1,[RP3+16]
.org 0x6A86
    ADD16 RP0,RP1 ; ahn8_wdiv.c:397      ADD16 RP0,RP1
.org 0x6A88
    PUSH16 RP0 ; ahn8_wdiv.c:398      PUSH16 RP0
.org 0x6A8A
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:399      LDXI16 RP0,[RP3+20]
.org 0x6A8D
    LDI R1,0x00 ; ahn8_wdiv.c:400      LDI R1,0
.org 0x6A90
    LDI R1,0x00 ; ahn8_wdiv.c:401      LDI R1,0
.org 0x6A93
    POP16 RP1 ; ahn8_wdiv.c:402      POP16 RP1
.org 0x6A95
    STX [RP1],R0 ; ahn8_wdiv.c:403      STX [RP1],R0
.org 0x6A97
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:404      LDXI16 RP0,[RP3+20]
.org 0x6A9A
    MOV R0,R1 ; ahn8_wdiv.c:405      MOV R0,R1
.org 0x6A9C
    LDI R1,0x00 ; ahn8_wdiv.c:406      LDI R1,0
.org 0x6A9F
    STXI16 [RP3+22],RP0 ; ahn8_wdiv.c:407      STXI16 [RP3+22],RP0
.org 0x6AA2
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:410      LDXI16 RP0,[RP3+16]
.org 0x6AA5
    MOV16 RP2,RP0 ; ahn8_wdiv.c:411      MOV16 RP2,RP0
.org 0x6AA7
    INC16 RP0 ; ahn8_wdiv.c:412      INC16 RP0
.org 0x6AA9
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:413      STXI16 [RP3+16],RP0
.org 0x6AAC
    MOV16 RP0,RP2 ; ahn8_wdiv.c:414      MOV16 RP0,RP2
.org 0x6AAE
    JR -89 ; ahn8_wdiv.c:415      JR L_59
.org 0x6AB0
    LDXI16 RP0,[RP3+22] ; ahn8_wdiv.c:419      LDXI16 RP0,[RP3+22]
.org 0x6AB3
    OR R0,R1 ; ahn8_wdiv.c:420      OR R0,R1
.org 0x6AB5
    BNE +35 ; ahn8_wdiv.c:421      BNE L_65
.org 0x6AB7
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:423      LDI16 RP0,8
.org 0x6ABB
    ADD16 RP0,RP3 ; ahn8_wdiv.c:424      ADD16 RP0,RP3
.org 0x6ABD
    PUSH16 RP0 ; ahn8_wdiv.c:425      PUSH16 RP0
.org 0x6ABF
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:426      LDXI16 RP0,[RP3+2]
.org 0x6AC2
    PUSH16 RP0 ; ahn8_wdiv.c:427      PUSH16 RP0
.org 0x6AC4
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:428      LDXI16 RP0,[RP3+4]
.org 0x6AC7
    PUSH16 RP0 ; ahn8_wdiv.c:429      PUSH16 RP0
.org 0x6AC9
    CALL 0x67E6 ; ahn8_wdiv.c:430      CALL fn_ge_1
.org 0x6ACC
    ADJSP +6 ; ahn8_wdiv.c:431      ADJSP +6
.org 0x6ACE
    OR R0,R1 ; ahn8_wdiv.c:432      OR R0,R1
.org 0x6AD0
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:433      LDI16 RP0,0
.org 0x6AD4
    BEQ +2 ; ahn8_wdiv.c:434      BEQ +2
.org 0x6AD6
    INC16 RP0 ; ahn8_wdiv.c:435      INC16 RP0
.org 0x6AD8
    JR +4 ; ahn8_wdiv.c:436      JR L_66
.org 0x6ADA
    LDI16 RP0,0x0001 ; ahn8_wdiv.c:438      LDI16 RP0,1
.org 0x6ADE
    OR R0,R1 ; ahn8_wdiv.c:440      OR R0,R1
.org 0x6AE0
    BNE +3 ; ahn8_wdiv.c:441      BNE +3
.org 0x6AE2
    JMP 0x6B77 ; ahn8_wdiv.c:442      JMP L_63
.org 0x6AE5
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:444      LDI16 RP0,0x0000
.org 0x6AE9
    STXI16 [RP3+24],RP0 ; ahn8_wdiv.c:445      STXI16 [RP3+24],RP0
.org 0x6AEC
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:447      LDI16 RP0,0x0000
.org 0x6AF0
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:448      STXI16 [RP3+16],RP0
.org 0x6AF3
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:450      LDXI16 RP0,[RP3+16]
.org 0x6AF6
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:451      LDXI16 RP1,[RP3+4]
.org 0x6AF9
    CMP16 RP0,RP1 ; ahn8_wdiv.c:452      CMP16 RP0,RP1
.org 0x6AFB
    BHS +102 ; ahn8_wdiv.c:453      BHS L_71
.org 0x6AFD
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:456      LDI16 RP0,8
.org 0x6B01
    ADD16 RP0,RP3 ; ahn8_wdiv.c:457      ADD16 RP0,RP3
.org 0x6B03
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:458      LDXI16 RP1,[RP3+16]
.org 0x6B06
    ADD16 RP0,RP1 ; ahn8_wdiv.c:459      ADD16 RP0,RP1
.org 0x6B08
    LDX R0,[RP0] ; ahn8_wdiv.c:460      LDX R0,[RP0]
.org 0x6B0A
    LDI R1,0x00 ; ahn8_wdiv.c:461      LDI R1,0
.org 0x6B0D
    PUSH16 RP0 ; ahn8_wdiv.c:462      PUSH16 RP0
.org 0x6B0F
    LDXI16 RP0,[RP3+2] ; ahn8_wdiv.c:463      LDXI16 RP0,[RP3+2]
.org 0x6B12
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:464      LDXI16 RP1,[RP3+16]
.org 0x6B15
    ADD16 RP0,RP1 ; ahn8_wdiv.c:465      ADD16 RP0,RP1
.org 0x6B17
    LDX R0,[RP0] ; ahn8_wdiv.c:466      LDX R0,[RP0]
.org 0x6B19
    LDI R1,0x00 ; ahn8_wdiv.c:467      LDI R1,0
.org 0x6B1C
    MOV16 RP1,RP0 ; ahn8_wdiv.c:468      MOV16 RP1,RP0
.org 0x6B1E
    POP16 RP0 ; ahn8_wdiv.c:469      POP16 RP0
.org 0x6B20
    SUB16 RP0,RP1 ; ahn8_wdiv.c:470      SUB16 RP0,RP1
.org 0x6B22
    LDXI16 RP1,[RP3+24] ; ahn8_wdiv.c:471      LDXI16 RP1,[RP3+24]
.org 0x6B25
    SUB16 RP0,RP1 ; ahn8_wdiv.c:472      SUB16 RP0,RP1
.org 0x6B27
    STXI16 [RP3+20],RP0 ; ahn8_wdiv.c:473      STXI16 [RP3+20],RP0
.org 0x6B2A
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:475      LDI16 RP0,8
.org 0x6B2E
    ADD16 RP0,RP3 ; ahn8_wdiv.c:476      ADD16 RP0,RP3
.org 0x6B30
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:477      LDXI16 RP1,[RP3+16]
.org 0x6B33
    ADD16 RP0,RP1 ; ahn8_wdiv.c:478      ADD16 RP0,RP1
.org 0x6B35
    PUSH16 RP0 ; ahn8_wdiv.c:479      PUSH16 RP0
.org 0x6B37
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:480      LDXI16 RP0,[RP3+20]
.org 0x6B3A
    LDI R1,0x00 ; ahn8_wdiv.c:481      LDI R1,0
.org 0x6B3D
    LDI R1,0x00 ; ahn8_wdiv.c:482      LDI R1,0
.org 0x6B40
    POP16 RP1 ; ahn8_wdiv.c:483      POP16 RP1
.org 0x6B42
    STX [RP1],R0 ; ahn8_wdiv.c:484      STX [RP1],R0
.org 0x6B44
    LDXI16 RP0,[RP3+20] ; ahn8_wdiv.c:485      LDXI16 RP0,[RP3+20]
.org 0x6B47
    MOV R0,R1 ; ahn8_wdiv.c:486      MOV R0,R1
.org 0x6B49
    LDI R1,0x00 ; ahn8_wdiv.c:487      LDI R1,0
.org 0x6B4C
    ANDI R0,0x01 ; ahn8_wdiv.c:488      ANDI R0,1
.org 0x6B4F
    LDI R1,0x00 ; ahn8_wdiv.c:489      LDI R1,0
.org 0x6B52
    STXI16 [RP3+24],RP0 ; ahn8_wdiv.c:490      STXI16 [RP3+24],RP0
.org 0x6B55
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:494      LDXI16 RP0,[RP3+16]
.org 0x6B58
    MOV16 RP2,RP0 ; ahn8_wdiv.c:495      MOV16 RP2,RP0
.org 0x6B5A
    INC16 RP0 ; ahn8_wdiv.c:496      INC16 RP0
.org 0x6B5C
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:497      STXI16 [RP3+16],RP0
.org 0x6B5F
    MOV16 RP0,RP2 ; ahn8_wdiv.c:498      MOV16 RP0,RP2
.org 0x6B61
    JR -112 ; ahn8_wdiv.c:499      JR L_69
.org 0x6B63
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:503      LDXI16 RP0,[RP3+0]
.org 0x6B66
    PUSH16 RP0 ; ahn8_wdiv.c:504      PUSH16 RP0
.org 0x6B68
    LDX R0,[RP0] ; ahn8_wdiv.c:505      LDX R0,[RP0]
.org 0x6B6A
    LDI R1,0x00 ; ahn8_wdiv.c:506      LDI R1,0
.org 0x6B6D
    ORI R0,0x01 ; ahn8_wdiv.c:507      ORI R0,1
.org 0x6B70
    LDI R1,0x00 ; ahn8_wdiv.c:508      LDI R1,0
.org 0x6B73
    POP16 RP1 ; ahn8_wdiv.c:509      POP16 RP1
.org 0x6B75
    STX [RP1],R0 ; ahn8_wdiv.c:510      STX [RP1],R0
.org 0x6B77
    LDXI16 RP0,[RP3+18] ; ahn8_wdiv.c:516      LDXI16 RP0,[RP3+18]
.org 0x6B7A
    MOV16 RP2,RP0 ; ahn8_wdiv.c:517      MOV16 RP2,RP0
.org 0x6B7C
    INC16 RP0 ; ahn8_wdiv.c:518      INC16 RP0
.org 0x6B7E
    STXI16 [RP3+18],RP0 ; ahn8_wdiv.c:519      STXI16 [RP3+18],RP0
.org 0x6B81
    MOV16 RP0,RP2 ; ahn8_wdiv.c:520      MOV16 RP0,RP2
.org 0x6B83
    JMP 0x69D0 ; ahn8_wdiv.c:521      JMP L_49
.org 0x6B86
    LDXI16 RP0,[RP3+6] ; ahn8_wdiv.c:525      LDXI16 RP0,[RP3+6]
.org 0x6B89
    ANDI R0,0x02 ; ahn8_wdiv.c:526      ANDI R0,2
.org 0x6B8C
    LDI R1,0x00 ; ahn8_wdiv.c:527      LDI R1,0
.org 0x6B8F
    OR R0,R1 ; ahn8_wdiv.c:528      OR R0,R1
.org 0x6B91
    BEQ +88 ; ahn8_wdiv.c:529      BEQ L_73
.org 0x6B93
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:532      LDI16 RP0,0x0000
.org 0x6B97
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:533      STXI16 [RP3+16],RP0
.org 0x6B9A
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:535      LDXI16 RP0,[RP3+16]
.org 0x6B9D
    LDXI16 RP1,[RP3+4] ; ahn8_wdiv.c:536      LDXI16 RP1,[RP3+4]
.org 0x6BA0
    CMP16 RP0,RP1 ; ahn8_wdiv.c:537      CMP16 RP0,RP1
.org 0x6BA2
    BHS +47 ; ahn8_wdiv.c:538      BHS L_79
.org 0x6BA4
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:540      LDXI16 RP0,[RP3+0]
.org 0x6BA7
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:541      LDXI16 RP1,[RP3+16]
.org 0x6BAA
    ADD16 RP0,RP1 ; ahn8_wdiv.c:542      ADD16 RP0,RP1
.org 0x6BAC
    PUSH16 RP0 ; ahn8_wdiv.c:543      PUSH16 RP0
.org 0x6BAE
    LDI16 RP0,0x0008 ; ahn8_wdiv.c:544      LDI16 RP0,8
.org 0x6BB2
    ADD16 RP0,RP3 ; ahn8_wdiv.c:545      ADD16 RP0,RP3
.org 0x6BB4
    LDXI16 RP1,[RP3+16] ; ahn8_wdiv.c:546      LDXI16 RP1,[RP3+16]
.org 0x6BB7
    ADD16 RP0,RP1 ; ahn8_wdiv.c:547      ADD16 RP0,RP1
.org 0x6BB9
    LDX R0,[RP0] ; ahn8_wdiv.c:548      LDX R0,[RP0]
.org 0x6BBB
    LDI R1,0x00 ; ahn8_wdiv.c:549      LDI R1,0
.org 0x6BBE
    LDI R1,0x00 ; ahn8_wdiv.c:550      LDI R1,0
.org 0x6BC1
    POP16 RP1 ; ahn8_wdiv.c:551      POP16 RP1
.org 0x6BC3
    STX [RP1],R0 ; ahn8_wdiv.c:552      STX [RP1],R0
.org 0x6BC5
    LDXI16 RP0,[RP3+16] ; ahn8_wdiv.c:554      LDXI16 RP0,[RP3+16]
.org 0x6BC8
    MOV16 RP2,RP0 ; ahn8_wdiv.c:555      MOV16 RP2,RP0
.org 0x6BCA
    INC16 RP0 ; ahn8_wdiv.c:556      INC16 RP0
.org 0x6BCC
    STXI16 [RP3+16],RP0 ; ahn8_wdiv.c:557      STXI16 [RP3+16],RP0
.org 0x6BCF
    MOV16 RP0,RP2 ; ahn8_wdiv.c:558      MOV16 RP0,RP2
.org 0x6BD1
    JR -57 ; ahn8_wdiv.c:559      JR L_77
.org 0x6BD3
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:563      LDXI16 RP0,[RP3+26]
.org 0x6BD6
    OR R0,R1 ; ahn8_wdiv.c:564      OR R0,R1
.org 0x6BD8
    BEQ +15 ; ahn8_wdiv.c:565      BEQ L_80
.org 0x6BDA
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:567      LDXI16 RP0,[RP3+0]
.org 0x6BDD
    PUSH16 RP0 ; ahn8_wdiv.c:568      PUSH16 RP0
.org 0x6BDF
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:569      LDXI16 RP0,[RP3+4]
.org 0x6BE2
    PUSH16 RP0 ; ahn8_wdiv.c:570      PUSH16 RP0
.org 0x6BE4
    CALL 0x6755 ; ahn8_wdiv.c:571      CALL fn_negate_0
.org 0x6BE7
    ADJSP +4 ; ahn8_wdiv.c:572      ADJSP +4
.org 0x6BE9
    JR +25 ; ahn8_wdiv.c:575      JR L_74
.org 0x6BEB
    LDXI16 RP0,[RP3+26] ; ahn8_wdiv.c:578      LDXI16 RP0,[RP3+26]
.org 0x6BEE
    LDXI16 RP1,[RP3+28] ; ahn8_wdiv.c:579      LDXI16 RP1,[RP3+28]
.org 0x6BF1
    CMP16 RP0,RP1 ; ahn8_wdiv.c:580      CMP16 RP0,RP1
.org 0x6BF3
    BEQ +15 ; ahn8_wdiv.c:581      BEQ L_82
.org 0x6BF5
    LDXI16 RP0,[RP3+0] ; ahn8_wdiv.c:583      LDXI16 RP0,[RP3+0]
.org 0x6BF8
    PUSH16 RP0 ; ahn8_wdiv.c:584      PUSH16 RP0
.org 0x6BFA
    LDXI16 RP0,[RP3+4] ; ahn8_wdiv.c:585      LDXI16 RP0,[RP3+4]
.org 0x6BFD
    PUSH16 RP0 ; ahn8_wdiv.c:586      PUSH16 RP0
.org 0x6BFF
    CALL 0x6755 ; ahn8_wdiv.c:587      CALL fn_negate_0
.org 0x6C02
    ADJSP +4 ; ahn8_wdiv.c:588      ADJSP +4
.org 0x6C04
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:592      LDI16 RP0,0x0000
.org 0x6C08
    JR +4 ; ahn8_wdiv.c:593      JR L_22
.org 0x6C0A
    LDI16 RP0,0x0000 ; ahn8_wdiv.c:595      LDI16 RP0,0
.org 0x6C0E
    LDI16 RP1,0x0020 ; ahn8_wdiv.c:597      LDI16 RP1,32
.org 0x6C12
    ADD16 RP3,RP1 ; ahn8_wdiv.c:598      ADD16 RP3,RP1
.org 0x6C14
    RET ; ahn8_wdiv.c:599      RET
.org 0x6C15
    HALT ; ahn8_wdiv.c:601      HALT
.org 0x6C16
    JR -3 ; ahn8_wdiv.c:602      JR __frame_fault
.org 0x6C18
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x6C20
    RET ; ahn8_bank.c:11      RET
.org 0x6C21
    LDI16 RP1,0x000E ; ahn8_bank.c:15      LDI16 RP1,14
.org 0x6C25
    SUB16 RP3,RP1 ; ahn8_bank.c:16      SUB16 RP3,RP1
.org 0x6C27
    LDI16 RP1,0xA000 ; ahn8_bank.c:17      LDI16 RP1,0xA000
.org 0x6C2B
    CMP16 RP3,RP1 ; ahn8_bank.c:18      CMP16 RP3,RP1
.org 0x6C2D
    BHS +3 ; ahn8_bank.c:19      BHS +3
.org 0x6C2F
    JMP 0x6F85 ; ahn8_bank.c:20      JMP __frame_fault
.org 0x6C32
    LDS16 RP0,[SP+8] ; ahn8_bank.c:21      LDS16 RP0,[SP+8]
.org 0x6C35
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:22      STXI16 [RP3+0],RP0
.org 0x6C38
    LDS16 RP0,[SP+6] ; ahn8_bank.c:23      LDS16 RP0,[SP+6]
.org 0x6C3B
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:24      STXI16 [RP3+2],RP0
.org 0x6C3E
    LDS16 RP0,[SP+4] ; ahn8_bank.c:25      LDS16 RP0,[SP+4]
.org 0x6C41
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:26      STXI16 [RP3+4],RP0
.org 0x6C44
    LDS16 RP0,[SP+2] ; ahn8_bank.c:27      LDS16 RP0,[SP+2]
.org 0x6C47
    STXI16 [RP3+6],RP0 ; ahn8_bank.c:28      STXI16 [RP3+6],RP0
.org 0x6C4A
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:33      LDXI16 RP0,[RP3+4]
.org 0x6C4D
    STXI16 [RP3+12],RP0 ; ahn8_bank.c:34      STXI16 [RP3+12],RP0
.org 0x6C50
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:37      LDXI16 RP0,[RP3+0]
.org 0x6C53
    PUSH16 RP0 ; ahn8_bank.c:38      PUSH16 RP0
.org 0x6C55
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:39      LDXI16 RP0,[RP3+2]
.org 0x6C58
    PUSH16 RP0 ; ahn8_bank.c:40      PUSH16 RP0
.org 0x6C5A
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:41      LDXI16 RP0,[RP3+6]
.org 0x6C5D
    PUSH16 RP0 ; ahn8_bank.c:42      PUSH16 RP0
.org 0x6C5F
    CALL 0x6E9D ; ahn8_bank.c:43      CALL fn_allowed_39
.org 0x6C62
    ADJSP +6 ; ahn8_bank.c:44      ADJSP +6
.org 0x6C64
    OR R0,R1 ; ahn8_bank.c:45      OR R0,R1
.org 0x6C66
    LDI16 RP0,0x0000 ; ahn8_bank.c:46      LDI16 RP0,0
.org 0x6C6A
    BNE +2 ; ahn8_bank.c:47      BNE +2
.org 0x6C6C
    INC16 RP0 ; ahn8_bank.c:48      INC16 RP0
.org 0x6C6E
    OR R0,R1 ; ahn8_bank.c:49      OR R0,R1
.org 0x6C70
    BNE +31 ; ahn8_bank.c:50      BNE L_13
.org 0x6C72
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:52      LDXI16 RP0,[RP3+12]
.org 0x6C75
    LDI16 RP1,0x8010 ; ahn8_bank.c:53      LDI16 RP1,0x8010
.org 0x6C79
    CMP16 RP0,RP1 ; ahn8_bank.c:54      CMP16 RP0,RP1
.org 0x6C7B
    LDI16 RP0,0x0001 ; ahn8_bank.c:55      LDI16 RP0,1
.org 0x6C7F
    BLO +4 ; ahn8_bank.c:56      BLO +4
.org 0x6C81
    LDI16 RP0,0x0000 ; ahn8_bank.c:57      LDI16 RP0,0
.org 0x6C85
    OR R0,R1 ; ahn8_bank.c:58      OR R0,R1
.org 0x6C87
    LDI16 RP0,0x0000 ; ahn8_bank.c:59      LDI16 RP0,0
.org 0x6C8B
    BEQ +2 ; ahn8_bank.c:60      BEQ +2
.org 0x6C8D
    INC16 RP0 ; ahn8_bank.c:61      INC16 RP0
.org 0x6C8F
    JR +4 ; ahn8_bank.c:62      JR L_14
.org 0x6C91
    LDI16 RP0,0x0001 ; ahn8_bank.c:64      LDI16 RP0,1
.org 0x6C95
    OR R0,R1 ; ahn8_bank.c:66      OR R0,R1
.org 0x6C97
    BNE +31 ; ahn8_bank.c:67      BNE L_11
.org 0x6C99
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:69      LDXI16 RP0,[RP3+12]
.org 0x6C9C
    LDI16 RP1,0xE000 ; ahn8_bank.c:70      LDI16 RP1,0xE000
.org 0x6CA0
    CMP16 RP0,RP1 ; ahn8_bank.c:71      CMP16 RP0,RP1
.org 0x6CA2
    LDI16 RP0,0x0001 ; ahn8_bank.c:72      LDI16 RP0,1
.org 0x6CA6
    BHS +4 ; ahn8_bank.c:73      BHS +4
.org 0x6CA8
    LDI16 RP0,0x0000 ; ahn8_bank.c:74      LDI16 RP0,0
.org 0x6CAC
    OR R0,R1 ; ahn8_bank.c:75      OR R0,R1
.org 0x6CAE
    LDI16 RP0,0x0000 ; ahn8_bank.c:76      LDI16 RP0,0
.org 0x6CB2
    BEQ +2 ; ahn8_bank.c:77      BEQ +2
.org 0x6CB4
    INC16 RP0 ; ahn8_bank.c:78      INC16 RP0
.org 0x6CB6
    JR +4 ; ahn8_bank.c:79      JR L_12
.org 0x6CB8
    LDI16 RP0,0x0001 ; ahn8_bank.c:81      LDI16 RP0,1
.org 0x6CBC
    OR R0,R1 ; ahn8_bank.c:83      OR R0,R1
.org 0x6CBE
    BNE +42 ; ahn8_bank.c:84      BNE L_9
.org 0x6CC0
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:86      LDXI16 RP0,[RP3+6]
.org 0x6CC3
    PUSH16 RP0 ; ahn8_bank.c:87      PUSH16 RP0
.org 0x6CC5
    LDI16 RP0,0xE000 ; ahn8_bank.c:88      LDI16 RP0,0xE000
.org 0x6CC9
    LDXI16 RP1,[RP3+12] ; ahn8_bank.c:89      LDXI16 RP1,[RP3+12]
.org 0x6CCC
    SUB16 RP0,RP1 ; ahn8_bank.c:90      SUB16 RP0,RP1
.org 0x6CCE
    MOV16 RP1,RP0 ; ahn8_bank.c:91      MOV16 RP1,RP0
.org 0x6CD0
    POP16 RP0 ; ahn8_bank.c:92      POP16 RP0
.org 0x6CD2
    CMP16 RP0,RP1 ; ahn8_bank.c:93      CMP16 RP0,RP1
.org 0x6CD4
    LDI16 RP0,0x0001 ; ahn8_bank.c:94      LDI16 RP0,1
.org 0x6CD8
    BHI +4 ; ahn8_bank.c:95      BHI +4
.org 0x6CDA
    LDI16 RP0,0x0000 ; ahn8_bank.c:96      LDI16 RP0,0
.org 0x6CDE
    OR R0,R1 ; ahn8_bank.c:97      OR R0,R1
.org 0x6CE0
    LDI16 RP0,0x0000 ; ahn8_bank.c:98      LDI16 RP0,0
.org 0x6CE4
    BEQ +2 ; ahn8_bank.c:99      BEQ +2
.org 0x6CE6
    INC16 RP0 ; ahn8_bank.c:100      INC16 RP0
.org 0x6CE8
    JR +4 ; ahn8_bank.c:101      JR L_10
.org 0x6CEA
    LDI16 RP0,0x0001 ; ahn8_bank.c:103      LDI16 RP0,1
.org 0x6CEE
    OR R0,R1 ; ahn8_bank.c:105      OR R0,R1
.org 0x6CF0
    BEQ +6 ; ahn8_bank.c:106      BEQ L_7
.org 0x6CF2
    LDI16 RP0,0x0082 ; ahn8_bank.c:108      LDI16 RP0,0x0082
.org 0x6CF6
    JR +96 ; ahn8_bank.c:109      JR L_1
.org 0x6CF8
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:112      LDXI16 RP0,[RP3+6]
.org 0x6CFB
    OR R0,R1 ; ahn8_bank.c:113      OR R0,R1
.org 0x6CFD
    LDI16 RP0,0x0000 ; ahn8_bank.c:114      LDI16 RP0,0
.org 0x6D01
    BNE +2 ; ahn8_bank.c:115      BNE +2
.org 0x6D03
    INC16 RP0 ; ahn8_bank.c:116      INC16 RP0
.org 0x6D05
    OR R0,R1 ; ahn8_bank.c:117      OR R0,R1
.org 0x6D07
    BEQ +6 ; ahn8_bank.c:118      BEQ L_15
.org 0x6D09
    LDI16 RP0,0x0000 ; ahn8_bank.c:120      LDI16 RP0,0x0000
.org 0x6D0D
    JR +73 ; ahn8_bank.c:121      JR L_1
.org 0x6D0F
    CALL 0x0FB2 ; ahn8_bank.c:124      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x6D12
    STXI16 [RP3+8],RP0 ; ahn8_bank.c:125      STXI16 [RP3+8],RP0
.org 0x6D15
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:126      LDXI16 RP0,[RP3+0]
.org 0x6D18
    PUSH16 RP0 ; ahn8_bank.c:127      PUSH16 RP0
.org 0x6D1A
    CALL 0x0F8E ; ahn8_bank.c:128      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6D1D
    ADJSP +2 ; ahn8_bank.c:129      ADJSP +2
.org 0x6D1F
    STXI16 [RP3+10],RP0 ; ahn8_bank.c:130      STXI16 [RP3+10],RP0
.org 0x6D22
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:131      LDXI16 RP0,[RP3+10]
.org 0x6D25
    OR R0,R1 ; ahn8_bank.c:132      OR R0,R1
.org 0x6D27
    BEQ +5 ; ahn8_bank.c:133      BEQ L_17
.org 0x6D29
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:135      LDXI16 RP0,[RP3+10]
.org 0x6D2C
    JR +42 ; ahn8_bank.c:136      JR L_1
.org 0x6D2E
    LDI16 RP0,0xE000 ; ahn8_bank.c:139      LDI16 RP0,0xE000
.org 0x6D32
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:140      LDXI16 RP1,[RP3+2]
.org 0x6D35
    ADD16 RP0,RP1 ; ahn8_bank.c:141      ADD16 RP0,RP1
.org 0x6D37
    PUSH16 RP0 ; ahn8_bank.c:142      PUSH16 RP0
.org 0x6D39
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:143      LDXI16 RP0,[RP3+4]
.org 0x6D3C
    PUSH16 RP0 ; ahn8_bank.c:144      PUSH16 RP0
.org 0x6D3E
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:145      LDXI16 RP0,[RP3+6]
.org 0x6D41
    PUSH16 RP0 ; ahn8_bank.c:146      PUSH16 RP0
.org 0x6D43
    CALL 0x65B6 ; ahn8_bank.c:147      CALL c_61686E385F66735F636F7079
.org 0x6D46
    ADJSP +6 ; ahn8_bank.c:148      ADJSP +6
.org 0x6D48
    LDXI16 RP0,[RP3+8] ; ahn8_bank.c:150      LDXI16 RP0,[RP3+8]
.org 0x6D4B
    PUSH16 RP0 ; ahn8_bank.c:151      PUSH16 RP0
.org 0x6D4D
    CALL 0x0F8E ; ahn8_bank.c:152      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6D50
    ADJSP +2 ; ahn8_bank.c:153      ADJSP +2
.org 0x6D52
    JR +4 ; ahn8_bank.c:154      JR L_1
.org 0x6D54
    LDI16 RP0,0x0000 ; ahn8_bank.c:156      LDI16 RP0,0
.org 0x6D58
    LDI16 RP1,0x000E ; ahn8_bank.c:158      LDI16 RP1,14
.org 0x6D5C
    ADD16 RP3,RP1 ; ahn8_bank.c:159      ADD16 RP3,RP1
.org 0x6D5E
    RET ; ahn8_bank.c:160      RET
.org 0x6D5F
    LDI16 RP1,0x000E ; ahn8_bank.c:164      LDI16 RP1,14
.org 0x6D63
    SUB16 RP3,RP1 ; ahn8_bank.c:165      SUB16 RP3,RP1
.org 0x6D65
    LDI16 RP1,0xA000 ; ahn8_bank.c:166      LDI16 RP1,0xA000
.org 0x6D69
    CMP16 RP3,RP1 ; ahn8_bank.c:167      CMP16 RP3,RP1
.org 0x6D6B
    BHS +3 ; ahn8_bank.c:168      BHS +3
.org 0x6D6D
    JMP 0x6F85 ; ahn8_bank.c:169      JMP __frame_fault
.org 0x6D70
    LDS16 RP0,[SP+8] ; ahn8_bank.c:170      LDS16 RP0,[SP+8]
.org 0x6D73
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:171      STXI16 [RP3+0],RP0
.org 0x6D76
    LDS16 RP0,[SP+6] ; ahn8_bank.c:172      LDS16 RP0,[SP+6]
.org 0x6D79
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:173      STXI16 [RP3+2],RP0
.org 0x6D7C
    LDS16 RP0,[SP+4] ; ahn8_bank.c:174      LDS16 RP0,[SP+4]
.org 0x6D7F
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:175      STXI16 [RP3+4],RP0
.org 0x6D82
    LDS16 RP0,[SP+2] ; ahn8_bank.c:176      LDS16 RP0,[SP+2]
.org 0x6D85
    STXI16 [RP3+6],RP0 ; ahn8_bank.c:177      STXI16 [RP3+6],RP0
.org 0x6D88
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:182      LDXI16 RP0,[RP3+4]
.org 0x6D8B
    STXI16 [RP3+12],RP0 ; ahn8_bank.c:183      STXI16 [RP3+12],RP0
.org 0x6D8E
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:186      LDXI16 RP0,[RP3+0]
.org 0x6D91
    PUSH16 RP0 ; ahn8_bank.c:187      PUSH16 RP0
.org 0x6D93
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:188      LDXI16 RP0,[RP3+2]
.org 0x6D96
    PUSH16 RP0 ; ahn8_bank.c:189      PUSH16 RP0
.org 0x6D98
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:190      LDXI16 RP0,[RP3+6]
.org 0x6D9B
    PUSH16 RP0 ; ahn8_bank.c:191      PUSH16 RP0
.org 0x6D9D
    CALL 0x6E9D ; ahn8_bank.c:192      CALL fn_allowed_39
.org 0x6DA0
    ADJSP +6 ; ahn8_bank.c:193      ADJSP +6
.org 0x6DA2
    OR R0,R1 ; ahn8_bank.c:194      OR R0,R1
.org 0x6DA4
    LDI16 RP0,0x0000 ; ahn8_bank.c:195      LDI16 RP0,0
.org 0x6DA8
    BNE +2 ; ahn8_bank.c:196      BNE +2
.org 0x6DAA
    INC16 RP0 ; ahn8_bank.c:197      INC16 RP0
.org 0x6DAC
    OR R0,R1 ; ahn8_bank.c:198      OR R0,R1
.org 0x6DAE
    BNE +31 ; ahn8_bank.c:199      BNE L_31
.org 0x6DB0
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:201      LDXI16 RP0,[RP3+12]
.org 0x6DB3
    LDI16 RP1,0x1000 ; ahn8_bank.c:202      LDI16 RP1,0x1000
.org 0x6DB7
    CMP16 RP0,RP1 ; ahn8_bank.c:203      CMP16 RP0,RP1
.org 0x6DB9
    LDI16 RP0,0x0001 ; ahn8_bank.c:204      LDI16 RP0,1
.org 0x6DBD
    BLO +4 ; ahn8_bank.c:205      BLO +4
.org 0x6DBF
    LDI16 RP0,0x0000 ; ahn8_bank.c:206      LDI16 RP0,0
.org 0x6DC3
    OR R0,R1 ; ahn8_bank.c:207      OR R0,R1
.org 0x6DC5
    LDI16 RP0,0x0000 ; ahn8_bank.c:208      LDI16 RP0,0
.org 0x6DC9
    BEQ +2 ; ahn8_bank.c:209      BEQ +2
.org 0x6DCB
    INC16 RP0 ; ahn8_bank.c:210      INC16 RP0
.org 0x6DCD
    JR +4 ; ahn8_bank.c:211      JR L_32
.org 0x6DCF
    LDI16 RP0,0x0001 ; ahn8_bank.c:213      LDI16 RP0,1
.org 0x6DD3
    OR R0,R1 ; ahn8_bank.c:215      OR R0,R1
.org 0x6DD5
    BNE +31 ; ahn8_bank.c:216      BNE L_29
.org 0x6DD7
    LDXI16 RP0,[RP3+12] ; ahn8_bank.c:218      LDXI16 RP0,[RP3+12]
.org 0x6DDA
    LDI16 RP1,0xE000 ; ahn8_bank.c:219      LDI16 RP1,0xE000
.org 0x6DDE
    CMP16 RP0,RP1 ; ahn8_bank.c:220      CMP16 RP0,RP1
.org 0x6DE0
    LDI16 RP0,0x0001 ; ahn8_bank.c:221      LDI16 RP0,1
.org 0x6DE4
    BHS +4 ; ahn8_bank.c:222      BHS +4
.org 0x6DE6
    LDI16 RP0,0x0000 ; ahn8_bank.c:223      LDI16 RP0,0
.org 0x6DEA
    OR R0,R1 ; ahn8_bank.c:224      OR R0,R1
.org 0x6DEC
    LDI16 RP0,0x0000 ; ahn8_bank.c:225      LDI16 RP0,0
.org 0x6DF0
    BEQ +2 ; ahn8_bank.c:226      BEQ +2
.org 0x6DF2
    INC16 RP0 ; ahn8_bank.c:227      INC16 RP0
.org 0x6DF4
    JR +4 ; ahn8_bank.c:228      JR L_30
.org 0x6DF6
    LDI16 RP0,0x0001 ; ahn8_bank.c:230      LDI16 RP0,1
.org 0x6DFA
    OR R0,R1 ; ahn8_bank.c:232      OR R0,R1
.org 0x6DFC
    BNE +42 ; ahn8_bank.c:233      BNE L_27
.org 0x6DFE
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:235      LDXI16 RP0,[RP3+6]
.org 0x6E01
    PUSH16 RP0 ; ahn8_bank.c:236      PUSH16 RP0
.org 0x6E03
    LDI16 RP0,0xE000 ; ahn8_bank.c:237      LDI16 RP0,0xE000
.org 0x6E07
    LDXI16 RP1,[RP3+12] ; ahn8_bank.c:238      LDXI16 RP1,[RP3+12]
.org 0x6E0A
    SUB16 RP0,RP1 ; ahn8_bank.c:239      SUB16 RP0,RP1
.org 0x6E0C
    MOV16 RP1,RP0 ; ahn8_bank.c:240      MOV16 RP1,RP0
.org 0x6E0E
    POP16 RP0 ; ahn8_bank.c:241      POP16 RP0
.org 0x6E10
    CMP16 RP0,RP1 ; ahn8_bank.c:242      CMP16 RP0,RP1
.org 0x6E12
    LDI16 RP0,0x0001 ; ahn8_bank.c:243      LDI16 RP0,1
.org 0x6E16
    BHI +4 ; ahn8_bank.c:244      BHI +4
.org 0x6E18
    LDI16 RP0,0x0000 ; ahn8_bank.c:245      LDI16 RP0,0
.org 0x6E1C
    OR R0,R1 ; ahn8_bank.c:246      OR R0,R1
.org 0x6E1E
    LDI16 RP0,0x0000 ; ahn8_bank.c:247      LDI16 RP0,0
.org 0x6E22
    BEQ +2 ; ahn8_bank.c:248      BEQ +2
.org 0x6E24
    INC16 RP0 ; ahn8_bank.c:249      INC16 RP0
.org 0x6E26
    JR +4 ; ahn8_bank.c:250      JR L_28
.org 0x6E28
    LDI16 RP0,0x0001 ; ahn8_bank.c:252      LDI16 RP0,1
.org 0x6E2C
    OR R0,R1 ; ahn8_bank.c:254      OR R0,R1
.org 0x6E2E
    BEQ +6 ; ahn8_bank.c:255      BEQ L_25
.org 0x6E30
    LDI16 RP0,0x0082 ; ahn8_bank.c:257      LDI16 RP0,0x0082
.org 0x6E34
    JR +96 ; ahn8_bank.c:258      JR L_19
.org 0x6E36
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:261      LDXI16 RP0,[RP3+6]
.org 0x6E39
    OR R0,R1 ; ahn8_bank.c:262      OR R0,R1
.org 0x6E3B
    LDI16 RP0,0x0000 ; ahn8_bank.c:263      LDI16 RP0,0
.org 0x6E3F
    BNE +2 ; ahn8_bank.c:264      BNE +2
.org 0x6E41
    INC16 RP0 ; ahn8_bank.c:265      INC16 RP0
.org 0x6E43
    OR R0,R1 ; ahn8_bank.c:266      OR R0,R1
.org 0x6E45
    BEQ +6 ; ahn8_bank.c:267      BEQ L_33
.org 0x6E47
    LDI16 RP0,0x0000 ; ahn8_bank.c:269      LDI16 RP0,0x0000
.org 0x6E4B
    JR +73 ; ahn8_bank.c:270      JR L_19
.org 0x6E4D
    CALL 0x0FB2 ; ahn8_bank.c:273      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x6E50
    STXI16 [RP3+8],RP0 ; ahn8_bank.c:274      STXI16 [RP3+8],RP0
.org 0x6E53
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:275      LDXI16 RP0,[RP3+0]
.org 0x6E56
    PUSH16 RP0 ; ahn8_bank.c:276      PUSH16 RP0
.org 0x6E58
    CALL 0x0F8E ; ahn8_bank.c:277      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6E5B
    ADJSP +2 ; ahn8_bank.c:278      ADJSP +2
.org 0x6E5D
    STXI16 [RP3+10],RP0 ; ahn8_bank.c:279      STXI16 [RP3+10],RP0
.org 0x6E60
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:280      LDXI16 RP0,[RP3+10]
.org 0x6E63
    OR R0,R1 ; ahn8_bank.c:281      OR R0,R1
.org 0x6E65
    BEQ +5 ; ahn8_bank.c:282      BEQ L_35
.org 0x6E67
    LDXI16 RP0,[RP3+10] ; ahn8_bank.c:284      LDXI16 RP0,[RP3+10]
.org 0x6E6A
    JR +42 ; ahn8_bank.c:285      JR L_19
.org 0x6E6C
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:288      LDXI16 RP0,[RP3+4]
.org 0x6E6F
    PUSH16 RP0 ; ahn8_bank.c:289      PUSH16 RP0
.org 0x6E71
    LDI16 RP0,0xE000 ; ahn8_bank.c:290      LDI16 RP0,0xE000
.org 0x6E75
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:291      LDXI16 RP1,[RP3+2]
.org 0x6E78
    ADD16 RP0,RP1 ; ahn8_bank.c:292      ADD16 RP0,RP1
.org 0x6E7A
    PUSH16 RP0 ; ahn8_bank.c:293      PUSH16 RP0
.org 0x6E7C
    LDXI16 RP0,[RP3+6] ; ahn8_bank.c:294      LDXI16 RP0,[RP3+6]
.org 0x6E7F
    PUSH16 RP0 ; ahn8_bank.c:295      PUSH16 RP0
.org 0x6E81
    CALL 0x65B6 ; ahn8_bank.c:296      CALL c_61686E385F66735F636F7079
.org 0x6E84
    ADJSP +6 ; ahn8_bank.c:297      ADJSP +6
.org 0x6E86
    LDXI16 RP0,[RP3+8] ; ahn8_bank.c:299      LDXI16 RP0,[RP3+8]
.org 0x6E89
    PUSH16 RP0 ; ahn8_bank.c:300      PUSH16 RP0
.org 0x6E8B
    CALL 0x0F8E ; ahn8_bank.c:301      CALL c_61686E385F62616E6B5F73656C656374
.org 0x6E8E
    ADJSP +2 ; ahn8_bank.c:302      ADJSP +2
.org 0x6E90
    JR +4 ; ahn8_bank.c:303      JR L_19
.org 0x6E92
    LDI16 RP0,0x0000 ; ahn8_bank.c:305      LDI16 RP0,0
.org 0x6E96
    LDI16 RP1,0x000E ; ahn8_bank.c:307      LDI16 RP1,14
.org 0x6E9A
    ADD16 RP3,RP1 ; ahn8_bank.c:308      ADD16 RP3,RP1
.org 0x6E9C
    RET ; ahn8_bank.c:309      RET
.org 0x6E9D
    LDI16 RP1,0x0008 ; ahn8_bank.c:313      LDI16 RP1,8
.org 0x6EA1
    SUB16 RP3,RP1 ; ahn8_bank.c:314      SUB16 RP3,RP1
.org 0x6EA3
    LDI16 RP1,0xA000 ; ahn8_bank.c:315      LDI16 RP1,0xA000
.org 0x6EA7
    CMP16 RP3,RP1 ; ahn8_bank.c:316      CMP16 RP3,RP1
.org 0x6EA9
    BHS +3 ; ahn8_bank.c:317      BHS +3
.org 0x6EAB
    JMP 0x6F85 ; ahn8_bank.c:318      JMP __frame_fault
.org 0x6EAE
    LDS16 RP0,[SP+6] ; ahn8_bank.c:319      LDS16 RP0,[SP+6]
.org 0x6EB1
    STXI16 [RP3+0],RP0 ; ahn8_bank.c:320      STXI16 [RP3+0],RP0
.org 0x6EB4
    LDS16 RP0,[SP+4] ; ahn8_bank.c:321      LDS16 RP0,[SP+4]
.org 0x6EB7
    STXI16 [RP3+2],RP0 ; ahn8_bank.c:322      STXI16 [RP3+2],RP0
.org 0x6EBA
    LDS16 RP0,[SP+2] ; ahn8_bank.c:323      LDS16 RP0,[SP+2]
.org 0x6EBD
    STXI16 [RP3+4],RP0 ; ahn8_bank.c:324      STXI16 [RP3+4],RP0
.org 0x6EC0
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:327      LDXI16 RP0,[RP3+0]
.org 0x6EC3
    LDI16 RP1,0x0010 ; ahn8_bank.c:328      LDI16 RP1,0x0010
.org 0x6EC7
    CMP16 RP0,RP1 ; ahn8_bank.c:329      CMP16 RP0,RP1
.org 0x6EC9
    BLO +58 ; ahn8_bank.c:330      BLO L_44
.org 0x6ECB
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:332      LDXI16 RP0,[RP3+0]
.org 0x6ECE
    LDI16 RP1,0x0070 ; ahn8_bank.c:333      LDI16 RP1,0x0070
.org 0x6ED2
    CMP16 RP0,RP1 ; ahn8_bank.c:334      CMP16 RP0,RP1
.org 0x6ED4
    BLO +31 ; ahn8_bank.c:335      BLO L_46
.org 0x6ED6
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:337      LDXI16 RP0,[RP3+0]
.org 0x6ED9
    LDI16 RP1,0x0078 ; ahn8_bank.c:338      LDI16 RP1,0x0078
.org 0x6EDD
    CMP16 RP0,RP1 ; ahn8_bank.c:339      CMP16 RP0,RP1
.org 0x6EDF
    LDI16 RP0,0x0001 ; ahn8_bank.c:340      LDI16 RP0,1
.org 0x6EE3
    BLO +4 ; ahn8_bank.c:341      BLO +4
.org 0x6EE5
    LDI16 RP0,0x0000 ; ahn8_bank.c:342      LDI16 RP0,0
.org 0x6EE9
    OR R0,R1 ; ahn8_bank.c:343      OR R0,R1
.org 0x6EEB
    LDI16 RP0,0x0000 ; ahn8_bank.c:344      LDI16 RP0,0
.org 0x6EEF
    BEQ +2 ; ahn8_bank.c:345      BEQ +2
.org 0x6EF1
    INC16 RP0 ; ahn8_bank.c:346      INC16 RP0
.org 0x6EF3
    JR +4 ; ahn8_bank.c:347      JR L_47
.org 0x6EF5
    LDI16 RP0,0x0000 ; ahn8_bank.c:349      LDI16 RP0,0
.org 0x6EF9
    OR R0,R1 ; ahn8_bank.c:351      OR R0,R1
.org 0x6EFB
    LDI16 RP0,0x0000 ; ahn8_bank.c:352      LDI16 RP0,0
.org 0x6EFF
    BEQ +2 ; ahn8_bank.c:353      BEQ +2
.org 0x6F01
    INC16 RP0 ; ahn8_bank.c:354      INC16 RP0
.org 0x6F03
    JR +4 ; ahn8_bank.c:355      JR L_45
.org 0x6F05
    LDI16 RP0,0x0001 ; ahn8_bank.c:357      LDI16 RP0,1
.org 0x6F09
    OR R0,R1 ; ahn8_bank.c:359      OR R0,R1
.org 0x6F0B
    BNE +36 ; ahn8_bank.c:360      BNE L_42
.org 0x6F0D
    LDXI16 RP0,[RP3+0] ; ahn8_bank.c:362      LDXI16 RP0,[RP3+0]
.org 0x6F10
    PUSH16 RP0 ; ahn8_bank.c:363      PUSH16 RP0
.org 0x6F12
    CALL 0x0F8B ; ahn8_bank.c:364      CALL c_61686E385F62616E6B5F636F756E74
.org 0x6F15
    MOV16 RP1,RP0 ; ahn8_bank.c:365      MOV16 RP1,RP0
.org 0x6F17
    POP16 RP0 ; ahn8_bank.c:366      POP16 RP0
.org 0x6F19
    CMP16 RP0,RP1 ; ahn8_bank.c:367      CMP16 RP0,RP1
.org 0x6F1B
    LDI16 RP0,0x0001 ; ahn8_bank.c:368      LDI16 RP0,1
.org 0x6F1F
    BHS +4 ; ahn8_bank.c:369      BHS +4
.org 0x6F21
    LDI16 RP0,0x0000 ; ahn8_bank.c:370      LDI16 RP0,0
.org 0x6F25
    OR R0,R1 ; ahn8_bank.c:371      OR R0,R1
.org 0x6F27
    LDI16 RP0,0x0000 ; ahn8_bank.c:372      LDI16 RP0,0
.org 0x6F2B
    BEQ +2 ; ahn8_bank.c:373      BEQ +2
.org 0x6F2D
    INC16 RP0 ; ahn8_bank.c:374      INC16 RP0
.org 0x6F2F
    JR +4 ; ahn8_bank.c:375      JR L_43
.org 0x6F31
    LDI16 RP0,0x0001 ; ahn8_bank.c:377      LDI16 RP0,1
.org 0x6F35
    OR R0,R1 ; ahn8_bank.c:379      OR R0,R1
.org 0x6F37
    BEQ +6 ; ahn8_bank.c:380      BEQ L_40
.org 0x6F39
    LDI16 RP0,0x0000 ; ahn8_bank.c:382      LDI16 RP0,0x0000
.org 0x6F3D
    JR +63 ; ahn8_bank.c:383      JR L_37
.org 0x6F3F
    LDXI16 RP0,[RP3+2] ; ahn8_bank.c:386      LDXI16 RP0,[RP3+2]
.org 0x6F42
    LDI16 RP1,0x1000 ; ahn8_bank.c:387      LDI16 RP1,0x1000
.org 0x6F46
    CMP16 RP0,RP1 ; ahn8_bank.c:388      CMP16 RP0,RP1
.org 0x6F48
    BHI +42 ; ahn8_bank.c:389      BHI L_48
.org 0x6F4A
    LDXI16 RP0,[RP3+4] ; ahn8_bank.c:391      LDXI16 RP0,[RP3+4]
.org 0x6F4D
    PUSH16 RP0 ; ahn8_bank.c:392      PUSH16 RP0
.org 0x6F4F
    LDI16 RP0,0x1000 ; ahn8_bank.c:393      LDI16 RP0,0x1000
.org 0x6F53
    LDXI16 RP1,[RP3+2] ; ahn8_bank.c:394      LDXI16 RP1,[RP3+2]
.org 0x6F56
    SUB16 RP0,RP1 ; ahn8_bank.c:395      SUB16 RP0,RP1
.org 0x6F58
    MOV16 RP1,RP0 ; ahn8_bank.c:396      MOV16 RP1,RP0
.org 0x6F5A
    POP16 RP0 ; ahn8_bank.c:397      POP16 RP0
.org 0x6F5C
    CMP16 RP0,RP1 ; ahn8_bank.c:398      CMP16 RP0,RP1
.org 0x6F5E
    LDI16 RP0,0x0001 ; ahn8_bank.c:399      LDI16 RP0,1
.org 0x6F62
    BLS +4 ; ahn8_bank.c:400      BLS +4
.org 0x6F64
    LDI16 RP0,0x0000 ; ahn8_bank.c:401      LDI16 RP0,0
.org 0x6F68
    OR R0,R1 ; ahn8_bank.c:402      OR R0,R1
.org 0x6F6A
    LDI16 RP0,0x0000 ; ahn8_bank.c:403      LDI16 RP0,0
.org 0x6F6E
    BEQ +2 ; ahn8_bank.c:404      BEQ +2
.org 0x6F70
    INC16 RP0 ; ahn8_bank.c:405      INC16 RP0
.org 0x6F72
    JR +4 ; ahn8_bank.c:406      JR L_49
.org 0x6F74
    LDI16 RP0,0x0000 ; ahn8_bank.c:408      LDI16 RP0,0
.org 0x6F78
    JR +4 ; ahn8_bank.c:410      JR L_37
.org 0x6F7A
    LDI16 RP0,0x0000 ; ahn8_bank.c:412      LDI16 RP0,0
.org 0x6F7E
    LDI16 RP1,0x0008 ; ahn8_bank.c:414      LDI16 RP1,8
.org 0x6F82
    ADD16 RP3,RP1 ; ahn8_bank.c:415      ADD16 RP3,RP1
.org 0x6F84
    RET ; ahn8_bank.c:416      RET
.org 0x6F85
    HALT ; ahn8_bank.c:418      HALT
.org 0x6F86
    JR -3 ; ahn8_bank.c:419      JR __frame_fault
