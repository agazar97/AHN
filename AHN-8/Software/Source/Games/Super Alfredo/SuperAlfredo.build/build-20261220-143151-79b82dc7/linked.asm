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
    LDI16 RP2,0x1C5C ; LDI16 RP2,7260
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
    CALL 0x2C1D ; CALL 11293
.org 0x1063
    CALL 0x2D39 ; CALL 11577
.org 0x1066
    CALL 0x44B6 ; CALL 17590
.org 0x1069
    CALL 0x557B ; CALL 21883
.org 0x106C
    CALL 0x613B ; CALL 24891
.org 0x106F
    CALL 0x6B6F ; CALL 27503
.org 0x1072
    CALL 0x6DA4 ; CALL 28068
.org 0x1075
    CALL 0x70EF ; CALL 28911
.org 0x1078
    CALL 0x4EA2 ; CALL 20130
.org 0x107B
    JMP 0x0208 ; JMP 0x0208
.org 0x107E
    RET ; audio.c:39      RET
.org 0x107F
    LDI16 RP1,0x0010 ; audio.c:43      LDI16 RP1,16
.org 0x1083
    SUB16 RP3,RP1 ; audio.c:44      SUB16 RP3,RP1
.org 0x1085
    LDI16 RP1,0xA000 ; audio.c:45      LDI16 RP1,0xA000
.org 0x1089
    CMP16 RP3,RP1 ; audio.c:46      CMP16 RP3,RP1
.org 0x108B
    BHS +3 ; audio.c:47      BHS +3
.org 0x108D
    JMP 0x13E8 ; audio.c:48      JMP __frame_fault
.org 0x1090
    CALL 0x6DA0 ; audio.c:51      CALL c_61686E385F6972715F64697361626C65
.org 0x1093
    LDI16 RP0,0x0000 ; audio.c:52      LDI16 RP0,0x0000
.org 0x1097
    PUSH16 RP0 ; audio.c:53      PUSH16 RP0
.org 0x1099
    CALL 0x6EC1 ; audio.c:54      CALL c_61686E385F6972715F6D61736B
.org 0x109C
    ADJSP +2 ; audio.c:55      ADJSP +2
.org 0x109E
    LDI16 RP0,0xF200 ; audio.c:56      LDI16 RP0,0xF200
.org 0x10A2
    PUSH16 RP0 ; audio.c:57      PUSH16 RP0
.org 0x10A4
    LDI16 RP0,0x0001 ; audio.c:58      LDI16 RP0,0x0001
.org 0x10A8
    LDI R1,0x00 ; audio.c:59      LDI R1,0
.org 0x10AB
    POP16 RP1 ; audio.c:60      POP16 RP1
.org 0x10AD
    STX [RP1],R0 ; audio.c:61      STX [RP1],R0
.org 0x10AF
    LDI16 RP0,0x0000 ; audio.c:62      LDI16 RP0,0x0000
.org 0x10B3
    LDI R1,0x00 ; audio.c:63      LDI R1,0
.org 0x10B6
    PUSH16 RP0 ; audio.c:64      PUSH16 RP0
.org 0x10B8
    LDI16 RP0,0x0069 ; audio.c:65      LDI16 RP0,0x0069
.org 0x10BC
    LDI R1,0x00 ; audio.c:66      LDI R1,0
.org 0x10BF
    PUSH16 RP0 ; audio.c:67      PUSH16 RP0
.org 0x10C1
    LDI16 RP0,0x0080 ; audio.c:68      LDI16 RP0,0x0080
.org 0x10C5
    LDI R1,0x00 ; audio.c:69      LDI R1,0
.org 0x10C8
    PUSH16 RP0 ; audio.c:70      PUSH16 RP0
.org 0x10CA
    LDI16 RP0,0x0002 ; audio.c:71      LDI16 RP0,0x0002
.org 0x10CE
    LDI R1,0x00 ; audio.c:72      LDI R1,0
.org 0x10D1
    PUSH16 RP0 ; audio.c:73      PUSH16 RP0
.org 0x10D3
    LDI16 RP0,0x002A ; audio.c:74      LDI16 RP0,0x002A
.org 0x10D7
    LDI R1,0x00 ; audio.c:75      LDI R1,0
.org 0x10DA
    PUSH16 RP0 ; audio.c:76      PUSH16 RP0
.org 0x10DC
    CALL 0x1294 ; audio.c:77      CALL c_766F696365
.org 0x10DF
    ADJSP +10 ; audio.c:78      ADJSP +10
.org 0x10E1
    LDI16 RP0,0x0001 ; audio.c:79      LDI16 RP0,0x0001
.org 0x10E5
    LDI R1,0x00 ; audio.c:80      LDI R1,0
.org 0x10E8
    PUSH16 RP0 ; audio.c:81      PUSH16 RP0
.org 0x10EA
    LDI16 RP0,0x004E ; audio.c:82      LDI16 RP0,0x004E
.org 0x10EE
    LDI R1,0x00 ; audio.c:83      LDI R1,0
.org 0x10F1
    PUSH16 RP0 ; audio.c:84      PUSH16 RP0
.org 0x10F3
    LDI16 RP0,0x0080 ; audio.c:85      LDI16 RP0,0x0080
.org 0x10F7
    LDI R1,0x00 ; audio.c:86      LDI R1,0
.org 0x10FA
    PUSH16 RP0 ; audio.c:87      PUSH16 RP0
.org 0x10FC
    LDI16 RP0,0x0001 ; audio.c:88      LDI16 RP0,0x0001
.org 0x1100
    LDI R1,0x00 ; audio.c:89      LDI R1,0
.org 0x1103
    PUSH16 RP0 ; audio.c:90      PUSH16 RP0
.org 0x1105
    LDI16 RP0,0x0014 ; audio.c:91      LDI16 RP0,0x0014
.org 0x1109
    LDI R1,0x00 ; audio.c:92      LDI R1,0
.org 0x110C
    PUSH16 RP0 ; audio.c:93      PUSH16 RP0
.org 0x110E
    CALL 0x1294 ; audio.c:94      CALL c_766F696365
.org 0x1111
    ADJSP +10 ; audio.c:95      ADJSP +10
.org 0x1113
    LDI16 RP0,0x0002 ; audio.c:96      LDI16 RP0,0x0002
.org 0x1117
    LDI R1,0x00 ; audio.c:97      LDI R1,0
.org 0x111A
    PUSH16 RP0 ; audio.c:98      PUSH16 RP0
.org 0x111C
    LDI16 RP0,0x005A ; audio.c:99      LDI16 RP0,0x005A
.org 0x1120
    LDI R1,0x00 ; audio.c:100      LDI R1,0
.org 0x1123
    PUSH16 RP0 ; audio.c:101      PUSH16 RP0
.org 0x1125
    LDI16 RP0,0x0080 ; audio.c:102      LDI16 RP0,0x0080
.org 0x1129
    LDI R1,0x00 ; audio.c:103      LDI R1,0
.org 0x112C
    PUSH16 RP0 ; audio.c:104      PUSH16 RP0
.org 0x112E
    LDI16 RP0,0x0003 ; audio.c:105      LDI16 RP0,0x0003
.org 0x1132
    LDI R1,0x00 ; audio.c:106      LDI R1,0
.org 0x1135
    PUSH16 RP0 ; audio.c:107      PUSH16 RP0
.org 0x1137
    LDI16 RP0,0x0046 ; audio.c:108      LDI16 RP0,0x0046
.org 0x113B
    LDI R1,0x00 ; audio.c:109      LDI R1,0
.org 0x113E
    PUSH16 RP0 ; audio.c:110      PUSH16 RP0
.org 0x1140
    CALL 0x1294 ; audio.c:111      CALL c_766F696365
.org 0x1143
    ADJSP +10 ; audio.c:112      ADJSP +10
.org 0x1145
    LDI16 RP0,0x003B ; audio.c:113      LDI16 RP0,0x003B
.org 0x1149
    LDI R1,0x00 ; audio.c:114      LDI R1,0
.org 0x114C
    ST [0x8013],R0 ; audio.c:115      ST [c_6972715F696E646578+0],R0
.org 0x1150
    LDI16 RP0,0x8017 ; audio.c:116      LDI16 RP0,c_68616E646C657273
.org 0x1154
    LDI16 RP1,0x0004 ; audio.c:117      LDI16 RP1,0x0004
.org 0x1158
    ADD16 RP0,RP1 ; audio.c:118      ADD16 RP0,RP1
.org 0x115A
    PUSH16 RP0 ; audio.c:119      PUSH16 RP0
.org 0x115C
    CALL 0x13EB ; audio.c:120      CALL c_617564696F5F68616E646C65725F61646472657373
.org 0x115F
    POP16 RP1 ; audio.c:121      POP16 RP1
.org 0x1161
    STX16 [RP1],RP0 ; audio.c:122      STX16 [RP1],RP0
.org 0x1163
    LDI16 RP0,0x8017 ; audio.c:123      LDI16 RP0,c_68616E646C657273
.org 0x1167
    PUSH16 RP0 ; audio.c:124      PUSH16 RP0
.org 0x1169
    CALL 0x6DA5 ; audio.c:125      CALL c_61686E385F6972715F696E7374616C6C
.org 0x116C
    ADJSP +2 ; audio.c:126      ADJSP +2
.org 0x116E
    OR R0,R1 ; audio.c:127      OR R0,R1
.org 0x1170
    BEQ +6 ; audio.c:128      BEQ L_4
.org 0x1172
    LDI16 RP0,0x0000 ; audio.c:130      LDI16 RP0,0
.org 0x1176
    JR +120 ; audio.c:131      JR L_1
.org 0x1178
    LDI16 RP0,0xF310 ; audio.c:133      LDI16 RP0,0xF310
.org 0x117C
    PUSH16 RP0 ; audio.c:134      PUSH16 RP0
.org 0x117E
    LDI16 RP0,0x0000 ; audio.c:135      LDI16 RP0,0x0000
.org 0x1182
    LDI R1,0x00 ; audio.c:136      LDI R1,0
.org 0x1185
    POP16 RP1 ; audio.c:137      POP16 RP1
.org 0x1187
    STX [RP1],R0 ; audio.c:138      STX [RP1],R0
.org 0x1189
    LDI16 RP0,0xF316 ; audio.c:139      LDI16 RP0,0xF316
.org 0x118D
    PUSH16 RP0 ; audio.c:140      PUSH16 RP0
.org 0x118F
    LDI16 RP0,0x0001 ; audio.c:141      LDI16 RP0,0x0001
.org 0x1193
    LDI R1,0x00 ; audio.c:142      LDI R1,0
.org 0x1196
    POP16 RP1 ; audio.c:143      POP16 RP1
.org 0x1198
    STX [RP1],R0 ; audio.c:144      STX [RP1],R0
.org 0x119A
    LDI16 RP0,0xF311 ; audio.c:145      LDI16 RP0,0xF311
.org 0x119E
    PUSH16 RP0 ; audio.c:146      PUSH16 RP0
.org 0x11A0
    LDI16 RP0,0x0002 ; audio.c:147      LDI16 RP0,0x0002
.org 0x11A4
    LDI R1,0x00 ; audio.c:148      LDI R1,0
.org 0x11A7
    POP16 RP1 ; audio.c:149      POP16 RP1
.org 0x11A9
    STX [RP1],R0 ; audio.c:150      STX [RP1],R0
.org 0x11AB
    LDI16 RP0,0xF312 ; audio.c:151      LDI16 RP0,0xF312
.org 0x11AF
    PUSH16 RP0 ; audio.c:152      PUSH16 RP0
.org 0x11B1
    LDI16 RP0,0x00F9 ; audio.c:153      LDI16 RP0,0x00F9
.org 0x11B5
    LDI R1,0x00 ; audio.c:154      LDI R1,0
.org 0x11B8
    POP16 RP1 ; audio.c:155      POP16 RP1
.org 0x11BA
    STX [RP1],R0 ; audio.c:156      STX [RP1],R0
.org 0x11BC
    LDI16 RP0,0xF313 ; audio.c:157      LDI16 RP0,0xF313
.org 0x11C0
    PUSH16 RP0 ; audio.c:158      PUSH16 RP0
.org 0x11C2
    LDI16 RP0,0x0000 ; audio.c:159      LDI16 RP0,0x0000
.org 0x11C6
    LDI R1,0x00 ; audio.c:160      LDI R1,0
.org 0x11C9
    POP16 RP1 ; audio.c:161      POP16 RP1
.org 0x11CB
    STX [RP1],R0 ; audio.c:162      STX [RP1],R0
.org 0x11CD
    LDI16 RP0,0xF310 ; audio.c:163      LDI16 RP0,0xF310
.org 0x11D1
    PUSH16 RP0 ; audio.c:164      PUSH16 RP0
.org 0x11D3
    LDI16 RP0,0x0007 ; audio.c:165      LDI16 RP0,0x0007
.org 0x11D7
    LDI R1,0x00 ; audio.c:166      LDI R1,0
.org 0x11DA
    POP16 RP1 ; audio.c:167      POP16 RP1
.org 0x11DC
    STX [RP1],R0 ; audio.c:168      STX [RP1],R0
.org 0x11DE
    LDI16 RP0,0x0004 ; audio.c:169      LDI16 RP0,0x0004
.org 0x11E2
    PUSH16 RP0 ; audio.c:170      PUSH16 RP0
.org 0x11E4
    CALL 0x6EC1 ; audio.c:171      CALL c_61686E385F6972715F6D61736B
.org 0x11E7
    ADJSP +2 ; audio.c:172      ADJSP +2
.org 0x11E9
    CALL 0x6DA2 ; audio.c:173      CALL c_61686E385F6972715F656E61626C65
.org 0x11EC
    LDI16 RP0,0x0000 ; audio.c:175      LDI16 RP0,0
.org 0x11F0
    LDI16 RP1,0x0010 ; audio.c:177      LDI16 RP1,16
.org 0x11F4
    ADD16 RP3,RP1 ; audio.c:178      ADD16 RP3,RP1
.org 0x11F6
    RET ; audio.c:179      RET
.org 0x11F7
    LDI16 RP1,0x0008 ; audio.c:183      LDI16 RP1,8
.org 0x11FB
    SUB16 RP3,RP1 ; audio.c:184      SUB16 RP3,RP1
.org 0x11FD
    LDI16 RP1,0xA000 ; audio.c:185      LDI16 RP1,0xA000
.org 0x1201
    CMP16 RP3,RP1 ; audio.c:186      CMP16 RP3,RP1
.org 0x1203
    BHS +3 ; audio.c:187      BHS +3
.org 0x1205
    JMP 0x13E8 ; audio.c:188      JMP __frame_fault
.org 0x1208
    CALL 0x6DA0 ; audio.c:191      CALL c_61686E385F6972715F64697361626C65
.org 0x120B
    LDI16 RP0,0x0000 ; audio.c:192      LDI16 RP0,0x0000
.org 0x120F
    PUSH16 RP0 ; audio.c:193      PUSH16 RP0
.org 0x1211
    CALL 0x6EC1 ; audio.c:194      CALL c_61686E385F6972715F6D61736B
.org 0x1214
    ADJSP +2 ; audio.c:195      ADJSP +2
.org 0x1216
    LDI16 RP0,0xF310 ; audio.c:196      LDI16 RP0,0xF310
.org 0x121A
    PUSH16 RP0 ; audio.c:197      PUSH16 RP0
.org 0x121C
    LDI16 RP0,0x0000 ; audio.c:198      LDI16 RP0,0x0000
.org 0x1220
    LDI R1,0x00 ; audio.c:199      LDI R1,0
.org 0x1223
    POP16 RP1 ; audio.c:200      POP16 RP1
.org 0x1225
    STX [RP1],R0 ; audio.c:201      STX [RP1],R0
.org 0x1227
    LDI16 RP0,0xF316 ; audio.c:202      LDI16 RP0,0xF316
.org 0x122B
    PUSH16 RP0 ; audio.c:203      PUSH16 RP0
.org 0x122D
    LDI16 RP0,0x0001 ; audio.c:204      LDI16 RP0,0x0001
.org 0x1231
    LDI R1,0x00 ; audio.c:205      LDI R1,0
.org 0x1234
    POP16 RP1 ; audio.c:206      POP16 RP1
.org 0x1236
    STX [RP1],R0 ; audio.c:207      STX [RP1],R0
.org 0x1238
    LDI16 RP0,0x0000 ; audio.c:208      LDI16 RP0,0x0000
.org 0x123C
    PUSH16 RP0 ; audio.c:209      PUSH16 RP0
.org 0x123E
    CALL 0x6DA5 ; audio.c:210      CALL c_61686E385F6972715F696E7374616C6C
.org 0x1241
    ADJSP +2 ; audio.c:211      ADJSP +2
.org 0x1243
    CALL 0x0FA0 ; audio.c:212      CALL c_61686E385F617564696F5F73746F70
.org 0x1246
    LDI16 RP0,0x0000 ; audio.c:214      LDI16 RP0,0
.org 0x124A
    LDI16 RP1,0x0008 ; audio.c:216      LDI16 RP1,8
.org 0x124E
    ADD16 RP3,RP1 ; audio.c:217      ADD16 RP3,RP1
.org 0x1250
    RET ; audio.c:218      RET
.org 0x1251
    LDI16 RP1,0x0008 ; audio.c:222      LDI16 RP1,8
.org 0x1255
    SUB16 RP3,RP1 ; audio.c:223      SUB16 RP3,RP1
.org 0x1257
    LDI16 RP1,0xA000 ; audio.c:224      LDI16 RP1,0xA000
.org 0x125B
    CMP16 RP3,RP1 ; audio.c:225      CMP16 RP3,RP1
.org 0x125D
    BHS +3 ; audio.c:226      BHS +3
.org 0x125F
    JMP 0x13E8 ; audio.c:227      JMP __frame_fault
.org 0x1262
    LDS16 RP0,[SP+4] ; audio.c:228      LDS16 RP0,[SP+4]
.org 0x1265
    STXI [RP3+0],R0 ; audio.c:229      STXI [RP3+0],R0
.org 0x1268
    LDS16 RP0,[SP+2] ; audio.c:230      LDS16 RP0,[SP+2]
.org 0x126B
    STXI [RP3+1],R0 ; audio.c:231      STXI [RP3+1],R0
.org 0x126E
    LDXI R0,[RP3+0] ; audio.c:234      LDXI R0,[RP3+0]
.org 0x1271
    LDI R1,0x00 ; audio.c:235      LDI R1,0
.org 0x1274
    LDI16 RP1,0x0002 ; audio.c:236      LDI16 RP1,0x0002
.org 0x1278
    CMP16 RP0,RP1 ; audio.c:237      CMP16 RP0,RP1
.org 0x127A
    BNE +13 ; audio.c:238      BNE L_12
.org 0x127C
    LDXI R0,[RP3+1] ; audio.c:240      LDXI R0,[RP3+1]
.org 0x127F
    LDI R1,0x00 ; audio.c:241      LDI R1,0
.org 0x1282
    LDI R1,0x00 ; audio.c:242      LDI R1,0
.org 0x1285
    ST [0x8010],R0 ; audio.c:243      ST [c_66785F70656E64696E67+0],R0
.org 0x1289
    LDI16 RP0,0x0000 ; audio.c:246      LDI16 RP0,0
.org 0x128D
    LDI16 RP1,0x0008 ; audio.c:248      LDI16 RP1,8
.org 0x1291
    ADD16 RP3,RP1 ; audio.c:249      ADD16 RP3,RP1
.org 0x1293
    RET ; audio.c:250      RET
.org 0x1294
    LDI16 RP1,0x0008 ; audio.c:254      LDI16 RP1,8
.org 0x1298
    SUB16 RP3,RP1 ; audio.c:255      SUB16 RP3,RP1
.org 0x129A
    LDI16 RP1,0xA000 ; audio.c:256      LDI16 RP1,0xA000
.org 0x129E
    CMP16 RP3,RP1 ; audio.c:257      CMP16 RP3,RP1
.org 0x12A0
    BHS +3 ; audio.c:258      BHS +3
.org 0x12A2
    JMP 0x13E8 ; audio.c:259      JMP __frame_fault
.org 0x12A5
    LDS16 RP0,[SP+10] ; audio.c:260      LDS16 RP0,[SP+10]
.org 0x12A8
    STXI [RP3+0],R0 ; audio.c:261      STXI [RP3+0],R0
.org 0x12AB
    LDS16 RP0,[SP+8] ; audio.c:262      LDS16 RP0,[SP+8]
.org 0x12AE
    STXI [RP3+1],R0 ; audio.c:263      STXI [RP3+1],R0
.org 0x12B1
    LDS16 RP0,[SP+6] ; audio.c:264      LDS16 RP0,[SP+6]
.org 0x12B4
    STXI [RP3+2],R0 ; audio.c:265      STXI [RP3+2],R0
.org 0x12B7
    LDS16 RP0,[SP+4] ; audio.c:266      LDS16 RP0,[SP+4]
.org 0x12BA
    STXI [RP3+3],R0 ; audio.c:267      STXI [RP3+3],R0
.org 0x12BD
    LDS16 RP0,[SP+2] ; audio.c:268      LDS16 RP0,[SP+2]
.org 0x12C0
    STXI [RP3+4],R0 ; audio.c:269      STXI [RP3+4],R0
.org 0x12C3
    LDI16 RP0,0xF202 ; audio.c:272      LDI16 RP0,0xF202
.org 0x12C7
    PUSH16 RP0 ; audio.c:273      PUSH16 RP0
.org 0x12C9
    LDXI R0,[RP3+0] ; audio.c:274      LDXI R0,[RP3+0]
.org 0x12CC
    LDI R1,0x00 ; audio.c:275      LDI R1,0
.org 0x12CF
    LDI R1,0x00 ; audio.c:276      LDI R1,0
.org 0x12D2
    POP16 RP1 ; audio.c:277      POP16 RP1
.org 0x12D4
    STX [RP1],R0 ; audio.c:278      STX [RP1],R0
.org 0x12D6
    LDI16 RP0,0xF214 ; audio.c:279      LDI16 RP0,0xF214
.org 0x12DA
    PUSH16 RP0 ; audio.c:280      PUSH16 RP0
.org 0x12DC
    LDI16 RP0,0x0000 ; audio.c:281      LDI16 RP0,0x0000
.org 0x12E0
    LDI R1,0x00 ; audio.c:282      LDI R1,0
.org 0x12E3
    POP16 RP1 ; audio.c:283      POP16 RP1
.org 0x12E5
    STX [RP1],R0 ; audio.c:284      STX [RP1],R0
.org 0x12E7
    LDI16 RP0,0xF215 ; audio.c:285      LDI16 RP0,0xF215
.org 0x12EB
    PUSH16 RP0 ; audio.c:286      PUSH16 RP0
.org 0x12ED
    LDXI R0,[RP3+1] ; audio.c:287      LDXI R0,[RP3+1]
.org 0x12F0
    LDI R1,0x00 ; audio.c:288      LDI R1,0
.org 0x12F3
    LDI R1,0x00 ; audio.c:289      LDI R1,0
.org 0x12F6
    POP16 RP1 ; audio.c:290      POP16 RP1
.org 0x12F8
    STX [RP1],R0 ; audio.c:291      STX [RP1],R0
.org 0x12FA
    LDI16 RP0,0xF216 ; audio.c:292      LDI16 RP0,0xF216
.org 0x12FE
    PUSH16 RP0 ; audio.c:293      PUSH16 RP0
.org 0x1300
    LDXI R0,[RP3+2] ; audio.c:294      LDXI R0,[RP3+2]
.org 0x1303
    LDI R1,0x00 ; audio.c:295      LDI R1,0
.org 0x1306
    LDI R1,0x00 ; audio.c:296      LDI R1,0
.org 0x1309
    POP16 RP1 ; audio.c:297      POP16 RP1
.org 0x130B
    STX [RP1],R0 ; audio.c:298      STX [RP1],R0
.org 0x130D
    LDI16 RP0,0xF217 ; audio.c:300      LDI16 RP0,0xF217
.org 0x1311
    PUSH16 RP0 ; audio.c:301      PUSH16 RP0
.org 0x1313
    LDXI R0,[RP3+3] ; audio.c:302      LDXI R0,[RP3+3]
.org 0x1316
    LDI R1,0x00 ; audio.c:303      LDI R1,0
.org 0x1319
    LDI R1,0x00 ; audio.c:304      LDI R1,0
.org 0x131C
    POP16 RP1 ; audio.c:305      POP16 RP1
.org 0x131E
    STX [RP1],R0 ; audio.c:306      STX [RP1],R0
.org 0x1320
    LDI16 RP0,0xF218 ; audio.c:307      LDI16 RP0,0xF218
.org 0x1324
    PUSH16 RP0 ; audio.c:308      PUSH16 RP0
.org 0x1326
    LDXI R0,[RP3+4] ; audio.c:309      LDXI R0,[RP3+4]
.org 0x1329
    LDI R1,0x00 ; audio.c:310      LDI R1,0
.org 0x132C
    LDI R1,0x00 ; audio.c:311      LDI R1,0
.org 0x132F
    POP16 RP1 ; audio.c:312      POP16 RP1
.org 0x1331
    STX [RP1],R0 ; audio.c:313      STX [RP1],R0
.org 0x1333
    LDI16 RP0,0xF219 ; audio.c:314      LDI16 RP0,0xF219
.org 0x1337
    PUSH16 RP0 ; audio.c:315      PUSH16 RP0
.org 0x1339
    LDI16 RP0,0x00A0 ; audio.c:316      LDI16 RP0,0x00A0
.org 0x133D
    LDI R1,0x00 ; audio.c:317      LDI R1,0
.org 0x1340
    POP16 RP1 ; audio.c:318      POP16 RP1
.org 0x1342
    STX [RP1],R0 ; audio.c:319      STX [RP1],R0
.org 0x1344
    LDI16 RP0,0xF21A ; audio.c:321      LDI16 RP0,0xF21A
.org 0x1348
    PUSH16 RP0 ; audio.c:322      PUSH16 RP0
.org 0x134A
    LDI16 RP0,0x0000 ; audio.c:323      LDI16 RP0,0x0000
.org 0x134E
    LDI R1,0x00 ; audio.c:324      LDI R1,0
.org 0x1351
    POP16 RP1 ; audio.c:325      POP16 RP1
.org 0x1353
    STX [RP1],R0 ; audio.c:326      STX [RP1],R0
.org 0x1355
    LDI16 RP0,0xF21B ; audio.c:327      LDI16 RP0,0xF21B
.org 0x1359
    PUSH16 RP0 ; audio.c:328      PUSH16 RP0
.org 0x135B
    LDI16 RP0,0x000C ; audio.c:329      LDI16 RP0,0x000C
.org 0x135F
    LDI R1,0x00 ; audio.c:330      LDI R1,0
.org 0x1362
    POP16 RP1 ; audio.c:331      POP16 RP1
.org 0x1364
    STX [RP1],R0 ; audio.c:332      STX [RP1],R0
.org 0x1366
    LDI16 RP0,0xF21C ; audio.c:333      LDI16 RP0,0xF21C
.org 0x136A
    PUSH16 RP0 ; audio.c:334      PUSH16 RP0
.org 0x136C
    LDI16 RP0,0x001E ; audio.c:335      LDI16 RP0,0x001E
.org 0x1370
    LDI R1,0x00 ; audio.c:336      LDI R1,0
.org 0x1373
    POP16 RP1 ; audio.c:337      POP16 RP1
.org 0x1375
    STX [RP1],R0 ; audio.c:338      STX [RP1],R0
.org 0x1377
    LDI16 RP0,0xF21D ; audio.c:339      LDI16 RP0,0xF21D
.org 0x137B
    PUSH16 RP0 ; audio.c:340      PUSH16 RP0
.org 0x137D
    LDI16 RP0,0x0004 ; audio.c:341      LDI16 RP0,0x0004
.org 0x1381
    LDI R1,0x00 ; audio.c:342      LDI R1,0
.org 0x1384
    POP16 RP1 ; audio.c:343      POP16 RP1
.org 0x1386
    STX [RP1],R0 ; audio.c:344      STX [RP1],R0
.org 0x1388
    LDI16 RP0,0xF21E ; audio.c:346      LDI16 RP0,0xF21E
.org 0x138C
    PUSH16 RP0 ; audio.c:347      PUSH16 RP0
.org 0x138E
    LDI16 RP0,0x00FF ; audio.c:348      LDI16 RP0,0x00FF
.org 0x1392
    LDI R1,0x00 ; audio.c:349      LDI R1,0
.org 0x1395
    POP16 RP1 ; audio.c:350      POP16 RP1
.org 0x1397
    STX [RP1],R0 ; audio.c:351      STX [RP1],R0
.org 0x1399
    LDI16 RP0,0xF21F ; audio.c:352      LDI16 RP0,0xF21F
.org 0x139D
    PUSH16 RP0 ; audio.c:353      PUSH16 RP0
.org 0x139F
    LDI16 RP0,0x0001 ; audio.c:354      LDI16 RP0,0x0001
.org 0x13A3
    LDI R1,0x00 ; audio.c:355      LDI R1,0
.org 0x13A6
    POP16 RP1 ; audio.c:356      POP16 RP1
.org 0x13A8
    STX [RP1],R0 ; audio.c:357      STX [RP1],R0
.org 0x13AA
    LDI16 RP0,0xF220 ; audio.c:358      LDI16 RP0,0xF220
.org 0x13AE
    PUSH16 RP0 ; audio.c:359      PUSH16 RP0
.org 0x13B0
    LDI16 RP0,0x0012 ; audio.c:360      LDI16 RP0,0x0012
.org 0x13B4
    LDI R1,0x00 ; audio.c:361      LDI R1,0
.org 0x13B7
    POP16 RP1 ; audio.c:362      POP16 RP1
.org 0x13B9
    STX [RP1],R0 ; audio.c:363      STX [RP1],R0
.org 0x13BB
    LDI16 RP0,0xF221 ; audio.c:364      LDI16 RP0,0xF221
.org 0x13BF
    PUSH16 RP0 ; audio.c:365      PUSH16 RP0
.org 0x13C1
    LDI16 RP0,0x0078 ; audio.c:366      LDI16 RP0,0x0078
.org 0x13C5
    LDI R1,0x00 ; audio.c:367      LDI R1,0
.org 0x13C8
    POP16 RP1 ; audio.c:368      POP16 RP1
.org 0x13CA
    STX [RP1],R0 ; audio.c:369      STX [RP1],R0
.org 0x13CC
    LDI16 RP0,0xF222 ; audio.c:370      LDI16 RP0,0xF222
.org 0x13D0
    PUSH16 RP0 ; audio.c:371      PUSH16 RP0
.org 0x13D2
    LDI16 RP0,0x0005 ; audio.c:372      LDI16 RP0,0x0005
.org 0x13D6
    LDI R1,0x00 ; audio.c:373      LDI R1,0
.org 0x13D9
    POP16 RP1 ; audio.c:374      POP16 RP1
.org 0x13DB
    STX [RP1],R0 ; audio.c:375      STX [RP1],R0
.org 0x13DD
    LDI16 RP0,0x0000 ; audio.c:377      LDI16 RP0,0
.org 0x13E1
    LDI16 RP1,0x0008 ; audio.c:379      LDI16 RP1,8
.org 0x13E5
    ADD16 RP3,RP1 ; audio.c:380      ADD16 RP3,RP1
.org 0x13E7
    RET ; audio.c:381      RET
.org 0x13E8
    HALT ; audio.c:383      HALT
.org 0x13E9
    JR -3 ; audio.c:384      JR __frame_fault
.org 0x13EB
    LDI16 RP0,0x13F0 ; audio_irq.asm:11      LDI16 RP0,audio_irq
.org 0x13EF
    RET ; audio_irq.asm:12      RET
.org 0x13F0
    LDI R0,0x01 ; audio_irq.asm:14      LDI R0,1
.org 0x13F3
    ST [0xF316],R0 ; audio_irq.asm:15      ST [0xF316],R0
.org 0x13F7
    LD R0,[0x8016] ; audio_irq.asm:16      LD R0,[c_6972715F6761746532]
.org 0x13FB
    TEST R0,R0 ; audio_irq.asm:17      TEST R0,R0
.org 0x13FD
    BEQ +22 ; audio_irq.asm:18      BEQ fx_check
.org 0x13FF
    DEC R0 ; audio_irq.asm:19      DEC R0
.org 0x1401
    ST [0x8016],R0 ; audio_irq.asm:20      ST [c_6972715F6761746532],R0
.org 0x1405
    BNE +14 ; audio_irq.asm:21      BNE fx_check
.org 0x1407
    LDI R0,0x02 ; audio_irq.asm:22      LDI R0,2
.org 0x140A
    ST [0xF202],R0 ; audio_irq.asm:23      ST [0xF202],R0
.org 0x140E
    LDI R0,0x04 ; audio_irq.asm:24      LDI R0,4
.org 0x1411
    ST [0xF213],R0 ; audio_irq.asm:25      ST [0xF213],R0
.org 0x1415
    LD R2,[0x8010] ; audio_irq.asm:27      LD R2,[c_66785F70656E64696E67]
.org 0x1419
    TEST R2,R2 ; audio_irq.asm:28      TEST R2,R2
.org 0x141B
    BEQ +24 ; audio_irq.asm:29      BEQ music_div
.org 0x141D
    LDI R0,0x00 ; audio_irq.asm:30      LDI R0,0
.org 0x1420
    ST [0x8010],R0 ; audio_irq.asm:31      ST [c_66785F70656E64696E67],R0
.org 0x1424
    LDI R0,0x02 ; audio_irq.asm:32      LDI R0,2
.org 0x1427
    ST [0xF202],R0 ; audio_irq.asm:33      ST [0xF202],R0
.org 0x142B
    LDI R0,0x09 ; audio_irq.asm:34      LDI R0,9
.org 0x142E
    ST [0x8016],R0 ; audio_irq.asm:35      ST [c_6972715F6761746532],R0
.org 0x1432
    CALL 0x29F1 ; audio_irq.asm:36      CALL play_note
.org 0x1435
    LD R0,[0x8011] ; audio_irq.asm:38      LD R0,[c_6972715F646976]
.org 0x1439
    INC R0 ; audio_irq.asm:39      INC R0
.org 0x143B
    LDI R1,0x03 ; audio_irq.asm:40      LDI R1,3
.org 0x143E
    CMP R0,R1 ; audio_irq.asm:41      CMP R0,R1
.org 0x1440
    BEQ +5 ; audio_irq.asm:42      BEQ music_tick
.org 0x1442
    ST [0x8011],R0 ; audio_irq.asm:43      ST [c_6972715F646976],R0
.org 0x1446
    RET ; audio_irq.asm:44      RET
.org 0x1447
    LDI R0,0x00 ; audio_irq.asm:46      LDI R0,0
.org 0x144A
    ST [0x8011],R0 ; audio_irq.asm:47      ST [c_6972715F646976],R0
.org 0x144E
    LD R0,[0x8014] ; audio_irq.asm:48      LD R0,[c_6972715F6761746530]
.org 0x1452
    TEST R0,R0 ; audio_irq.asm:49      TEST R0,R0
.org 0x1454
    BEQ +22 ; audio_irq.asm:50      BEQ gate_done0
.org 0x1456
    DEC R0 ; audio_irq.asm:51      DEC R0
.org 0x1458
    ST [0x8014],R0 ; audio_irq.asm:52      ST [c_6972715F6761746530],R0
.org 0x145C
    BNE +14 ; audio_irq.asm:53      BNE gate_done0
.org 0x145E
    LDI R0,0x00 ; audio_irq.asm:54      LDI R0,0
.org 0x1461
    ST [0xF202],R0 ; audio_irq.asm:55      ST [0xF202],R0
.org 0x1465
    LDI R0,0x04 ; audio_irq.asm:56      LDI R0,4
.org 0x1468
    ST [0xF213],R0 ; audio_irq.asm:57      ST [0xF213],R0
.org 0x146C
    LD R0,[0x8015] ; audio_irq.asm:59      LD R0,[c_6972715F6761746531]
.org 0x1470
    TEST R0,R0 ; audio_irq.asm:60      TEST R0,R0
.org 0x1472
    BEQ +22 ; audio_irq.asm:61      BEQ gate_done1
.org 0x1474
    DEC R0 ; audio_irq.asm:62      DEC R0
.org 0x1476
    ST [0x8015],R0 ; audio_irq.asm:63      ST [c_6972715F6761746531],R0
.org 0x147A
    BNE +14 ; audio_irq.asm:64      BNE gate_done1
.org 0x147C
    LDI R0,0x01 ; audio_irq.asm:65      LDI R0,1
.org 0x147F
    ST [0xF202],R0 ; audio_irq.asm:66      ST [0xF202],R0
.org 0x1483
    LDI R0,0x04 ; audio_irq.asm:67      LDI R0,4
.org 0x1486
    ST [0xF213],R0 ; audio_irq.asm:68      ST [0xF213],R0
.org 0x148A
    LD R0,[0x8012] ; audio_irq.asm:70      LD R0,[c_6972715F62656174]
.org 0x148E
    TEST R0,R0 ; audio_irq.asm:71      TEST R0,R0
.org 0x1490
    BEQ +7 ; audio_irq.asm:72      BEQ new_beat
.org 0x1492
    DEC R0 ; audio_irq.asm:73      DEC R0
.org 0x1494
    ST [0x8012],R0 ; audio_irq.asm:74      ST [c_6972715F62656174],R0
.org 0x1498
    RET ; audio_irq.asm:75      RET
.org 0x1499
    LDI R0,0x03 ; audio_irq.asm:77      LDI R0,3
.org 0x149C
    ST [0x8012],R0 ; audio_irq.asm:78      ST [c_6972715F62656174],R0
.org 0x14A0
    LD R3,[0x8013] ; audio_irq.asm:79      LD R3,[c_6972715F696E646578]
.org 0x14A4
    INC R3 ; audio_irq.asm:80      INC R3
.org 0x14A6
    LDI R1,0x3C ; audio_irq.asm:81      LDI R1,60
.org 0x14A9
    CMP R3,R1 ; audio_irq.asm:82      CMP R3,R1
.org 0x14AB
    BNE +3 ; audio_irq.asm:83      BNE index_ok
.org 0x14AD
    LDI R3,0x00 ; audio_irq.asm:84      LDI R3,0
.org 0x14B0
    ST [0x8013],R3 ; audio_irq.asm:86      ST [c_6972715F696E646578],R3
.org 0x14B4
    LDI R1,0x00 ; audio_irq.asm:87      LDI R1,0
.org 0x14B7
    CMP R3,R1 ; audio_irq.asm:88      CMP R3,R1
.org 0x14B9
    BNE +85 ; audio_irq.asm:89      BNE newnext0
.org 0x14BB
    LDI R0,0x00 ; audio_irq.asm:90      LDI R0,0
.org 0x14BE
    ST [0xF202],R0 ; audio_irq.asm:91      ST [0xF202],R0
.org 0x14C2
    LDI R0,0x03 ; audio_irq.asm:92      LDI R0,3
.org 0x14C5
    ST [0x8014],R0 ; audio_irq.asm:93      ST [c_6972715F6761746530],R0
.org 0x14C9
    LDI R0,0x1A ; audio_irq.asm:94      LDI R0,26
.org 0x14CC
    ST [0xF210],R0 ; audio_irq.asm:95      ST [0xF210],R0
.org 0x14D0
    LDI R0,0x84 ; audio_irq.asm:96      LDI R0,132
.org 0x14D3
    ST [0xF211],R0 ; audio_irq.asm:97      ST [0xF211],R0
.org 0x14D7
    LDI R0,0x03 ; audio_irq.asm:98      LDI R0,3
.org 0x14DA
    ST [0xF212],R0 ; audio_irq.asm:99      ST [0xF212],R0
.org 0x14DE
    LDI R0,0x03 ; audio_irq.asm:100      LDI R0,3
.org 0x14E1
    ST [0xF213],R0 ; audio_irq.asm:101      ST [0xF213],R0
.org 0x14E5
    LDI R0,0x01 ; audio_irq.asm:102      LDI R0,1
.org 0x14E8
    ST [0xF202],R0 ; audio_irq.asm:103      ST [0xF202],R0
.org 0x14EC
    LDI R0,0x02 ; audio_irq.asm:104      LDI R0,2
.org 0x14EF
    ST [0x8015],R0 ; audio_irq.asm:105      ST [c_6972715F6761746531],R0
.org 0x14F3
    LDI R0,0x9A ; audio_irq.asm:106      LDI R0,154
.org 0x14F6
    ST [0xF210],R0 ; audio_irq.asm:107      ST [0xF210],R0
.org 0x14FA
    LDI R0,0xB2 ; audio_irq.asm:108      LDI R0,178
.org 0x14FD
    ST [0xF211],R0 ; audio_irq.asm:109      ST [0xF211],R0
.org 0x1501
    LDI R0,0x00 ; audio_irq.asm:110      LDI R0,0
.org 0x1504
    ST [0xF212],R0 ; audio_irq.asm:111      ST [0xF212],R0
.org 0x1508
    LDI R0,0x03 ; audio_irq.asm:112      LDI R0,3
.org 0x150B
    ST [0xF213],R0 ; audio_irq.asm:113      ST [0xF213],R0
.org 0x150F
    RET ; audio_irq.asm:114      RET
.org 0x1510
    LDI R1,0x01 ; audio_irq.asm:116      LDI R1,1
.org 0x1513
    CMP R3,R1 ; audio_irq.asm:117      CMP R3,R1
.org 0x1515
    BNE +85 ; audio_irq.asm:118      BNE newnext1
.org 0x1517
    LDI R0,0x00 ; audio_irq.asm:119      LDI R0,0
.org 0x151A
    ST [0xF202],R0 ; audio_irq.asm:120      ST [0xF202],R0
.org 0x151E
    LDI R0,0x03 ; audio_irq.asm:121      LDI R0,3
.org 0x1521
    ST [0x8014],R0 ; audio_irq.asm:122      ST [c_6972715F6761746530],R0
.org 0x1525
    LDI R0,0x69 ; audio_irq.asm:123      LDI R0,105
.org 0x1528
    ST [0xF210],R0 ; audio_irq.asm:124      ST [0xF210],R0
.org 0x152C
    LDI R0,0x2E ; audio_irq.asm:125      LDI R0,46
.org 0x152F
    ST [0xF211],R0 ; audio_irq.asm:126      ST [0xF211],R0
.org 0x1533
    LDI R0,0x04 ; audio_irq.asm:127      LDI R0,4
.org 0x1536
    ST [0xF212],R0 ; audio_irq.asm:128      ST [0xF212],R0
.org 0x153A
    LDI R0,0x03 ; audio_irq.asm:129      LDI R0,3
.org 0x153D
    ST [0xF213],R0 ; audio_irq.asm:130      ST [0xF213],R0
.org 0x1541
    LDI R0,0x01 ; audio_irq.asm:131      LDI R0,1
.org 0x1544
    ST [0xF202],R0 ; audio_irq.asm:132      ST [0xF202],R0
.org 0x1548
    LDI R0,0x02 ; audio_irq.asm:133      LDI R0,2
.org 0x154B
    ST [0x8015],R0 ; audio_irq.asm:134      ST [c_6972715F6761746531],R0
.org 0x154F
    LDI R0,0x9A ; audio_irq.asm:135      LDI R0,154
.org 0x1552
    ST [0xF210],R0 ; audio_irq.asm:136      ST [0xF210],R0
.org 0x1556
    LDI R0,0x0B ; audio_irq.asm:137      LDI R0,11
.org 0x1559
    ST [0xF211],R0 ; audio_irq.asm:138      ST [0xF211],R0
.org 0x155D
    LDI R0,0x01 ; audio_irq.asm:139      LDI R0,1
.org 0x1560
    ST [0xF212],R0 ; audio_irq.asm:140      ST [0xF212],R0
.org 0x1564
    LDI R0,0x03 ; audio_irq.asm:141      LDI R0,3
.org 0x1567
    ST [0xF213],R0 ; audio_irq.asm:142      ST [0xF213],R0
.org 0x156B
    RET ; audio_irq.asm:143      RET
.org 0x156C
    LDI R1,0x02 ; audio_irq.asm:145      LDI R1,2
.org 0x156F
    CMP R3,R1 ; audio_irq.asm:146      CMP R3,R1
.org 0x1571
    BNE +85 ; audio_irq.asm:147      BNE newnext2
.org 0x1573
    LDI R0,0x00 ; audio_irq.asm:148      LDI R0,0
.org 0x1576
    ST [0xF202],R0 ; audio_irq.asm:149      ST [0xF202],R0
.org 0x157A
    LDI R0,0x03 ; audio_irq.asm:150      LDI R0,3
.org 0x157D
    ST [0x8014],R0 ; audio_irq.asm:151      ST [c_6972715F6761746530],R0
.org 0x1581
    LDI R0,0xD3 ; audio_irq.asm:152      LDI R0,211
.org 0x1584
    ST [0xF210],R0 ; audio_irq.asm:153      ST [0xF210],R0
.org 0x1588
    LDI R0,0x94 ; audio_irq.asm:154      LDI R0,148
.org 0x158B
    ST [0xF211],R0 ; audio_irq.asm:155      ST [0xF211],R0
.org 0x158F
    LDI R0,0x05 ; audio_irq.asm:156      LDI R0,5
.org 0x1592
    ST [0xF212],R0 ; audio_irq.asm:157      ST [0xF212],R0
.org 0x1596
    LDI R0,0x03 ; audio_irq.asm:158      LDI R0,3
.org 0x1599
    ST [0xF213],R0 ; audio_irq.asm:159      ST [0xF213],R0
.org 0x159D
    LDI R0,0x01 ; audio_irq.asm:160      LDI R0,1
.org 0x15A0
    ST [0xF202],R0 ; audio_irq.asm:161      ST [0xF202],R0
.org 0x15A4
    LDI R0,0x02 ; audio_irq.asm:162      LDI R0,2
.org 0x15A7
    ST [0x8015],R0 ; audio_irq.asm:163      ST [c_6972715F6761746531],R0
.org 0x15AB
    LDI R0,0x9A ; audio_irq.asm:164      LDI R0,154
.org 0x15AE
    ST [0xF210],R0 ; audio_irq.asm:165      ST [0xF210],R0
.org 0x15B2
    LDI R0,0xB2 ; audio_irq.asm:166      LDI R0,178
.org 0x15B5
    ST [0xF211],R0 ; audio_irq.asm:167      ST [0xF211],R0
.org 0x15B9
    LDI R0,0x00 ; audio_irq.asm:168      LDI R0,0
.org 0x15BC
    ST [0xF212],R0 ; audio_irq.asm:169      ST [0xF212],R0
.org 0x15C0
    LDI R0,0x03 ; audio_irq.asm:170      LDI R0,3
.org 0x15C3
    ST [0xF213],R0 ; audio_irq.asm:171      ST [0xF213],R0
.org 0x15C7
    RET ; audio_irq.asm:172      RET
.org 0x15C8
    LDI R1,0x03 ; audio_irq.asm:174      LDI R1,3
.org 0x15CB
    CMP R3,R1 ; audio_irq.asm:175      CMP R3,R1
.org 0x15CD
    BNE +85 ; audio_irq.asm:176      BNE newnext3
.org 0x15CF
    LDI R0,0x00 ; audio_irq.asm:177      LDI R0,0
.org 0x15D2
    ST [0xF202],R0 ; audio_irq.asm:178      ST [0xF202],R0
.org 0x15D6
    LDI R0,0x03 ; audio_irq.asm:179      LDI R0,3
.org 0x15D9
    ST [0x8014],R0 ; audio_irq.asm:180      ST [c_6972715F6761746530],R0
.org 0x15DD
    LDI R0,0x69 ; audio_irq.asm:181      LDI R0,105
.org 0x15E0
    ST [0xF210],R0 ; audio_irq.asm:182      ST [0xF210],R0
.org 0x15E4
    LDI R0,0x2E ; audio_irq.asm:183      LDI R0,46
.org 0x15E7
    ST [0xF211],R0 ; audio_irq.asm:184      ST [0xF211],R0
.org 0x15EB
    LDI R0,0x04 ; audio_irq.asm:185      LDI R0,4
.org 0x15EE
    ST [0xF212],R0 ; audio_irq.asm:186      ST [0xF212],R0
.org 0x15F2
    LDI R0,0x03 ; audio_irq.asm:187      LDI R0,3
.org 0x15F5
    ST [0xF213],R0 ; audio_irq.asm:188      ST [0xF213],R0
.org 0x15F9
    LDI R0,0x01 ; audio_irq.asm:189      LDI R0,1
.org 0x15FC
    ST [0xF202],R0 ; audio_irq.asm:190      ST [0xF202],R0
.org 0x1600
    LDI R0,0x02 ; audio_irq.asm:191      LDI R0,2
.org 0x1603
    ST [0x8015],R0 ; audio_irq.asm:192      ST [c_6972715F6761746531],R0
.org 0x1607
    LDI R0,0x9A ; audio_irq.asm:193      LDI R0,154
.org 0x160A
    ST [0xF210],R0 ; audio_irq.asm:194      ST [0xF210],R0
.org 0x160E
    LDI R0,0x0B ; audio_irq.asm:195      LDI R0,11
.org 0x1611
    ST [0xF211],R0 ; audio_irq.asm:196      ST [0xF211],R0
.org 0x1615
    LDI R0,0x01 ; audio_irq.asm:197      LDI R0,1
.org 0x1618
    ST [0xF212],R0 ; audio_irq.asm:198      ST [0xF212],R0
.org 0x161C
    LDI R0,0x03 ; audio_irq.asm:199      LDI R0,3
.org 0x161F
    ST [0xF213],R0 ; audio_irq.asm:200      ST [0xF213],R0
.org 0x1623
    RET ; audio_irq.asm:201      RET
.org 0x1624
    LDI R1,0x04 ; audio_irq.asm:203      LDI R1,4
.org 0x1627
    CMP R3,R1 ; audio_irq.asm:204      CMP R3,R1
.org 0x1629
    BNE +85 ; audio_irq.asm:205      BNE newnext4
.org 0x162B
    LDI R0,0x00 ; audio_irq.asm:206      LDI R0,0
.org 0x162E
    ST [0xF202],R0 ; audio_irq.asm:207      ST [0xF202],R0
.org 0x1632
    LDI R0,0x03 ; audio_irq.asm:208      LDI R0,3
.org 0x1635
    ST [0x8014],R0 ; audio_irq.asm:209      ST [c_6972715F6761746530],R0
.org 0x1639
    LDI R0,0x1A ; audio_irq.asm:210      LDI R0,26
.org 0x163C
    ST [0xF210],R0 ; audio_irq.asm:211      ST [0xF210],R0
.org 0x1640
    LDI R0,0x84 ; audio_irq.asm:212      LDI R0,132
.org 0x1643
    ST [0xF211],R0 ; audio_irq.asm:213      ST [0xF211],R0
.org 0x1647
    LDI R0,0x03 ; audio_irq.asm:214      LDI R0,3
.org 0x164A
    ST [0xF212],R0 ; audio_irq.asm:215      ST [0xF212],R0
.org 0x164E
    LDI R0,0x03 ; audio_irq.asm:216      LDI R0,3
.org 0x1651
    ST [0xF213],R0 ; audio_irq.asm:217      ST [0xF213],R0
.org 0x1655
    LDI R0,0x01 ; audio_irq.asm:218      LDI R0,1
.org 0x1658
    ST [0xF202],R0 ; audio_irq.asm:219      ST [0xF202],R0
.org 0x165C
    LDI R0,0x02 ; audio_irq.asm:220      LDI R0,2
.org 0x165F
    ST [0x8015],R0 ; audio_irq.asm:221      ST [c_6972715F6761746531],R0
.org 0x1663
    LDI R0,0x9A ; audio_irq.asm:222      LDI R0,154
.org 0x1666
    ST [0xF210],R0 ; audio_irq.asm:223      ST [0xF210],R0
.org 0x166A
    LDI R0,0xB2 ; audio_irq.asm:224      LDI R0,178
.org 0x166D
    ST [0xF211],R0 ; audio_irq.asm:225      ST [0xF211],R0
.org 0x1671
    LDI R0,0x00 ; audio_irq.asm:226      LDI R0,0
.org 0x1674
    ST [0xF212],R0 ; audio_irq.asm:227      ST [0xF212],R0
.org 0x1678
    LDI R0,0x03 ; audio_irq.asm:228      LDI R0,3
.org 0x167B
    ST [0xF213],R0 ; audio_irq.asm:229      ST [0xF213],R0
.org 0x167F
    RET ; audio_irq.asm:230      RET
.org 0x1680
    LDI R1,0x05 ; audio_irq.asm:232      LDI R1,5
.org 0x1683
    CMP R3,R1 ; audio_irq.asm:233      CMP R3,R1
.org 0x1685
    BNE +85 ; audio_irq.asm:234      BNE newnext5
.org 0x1687
    LDI R0,0x00 ; audio_irq.asm:235      LDI R0,0
.org 0x168A
    ST [0xF202],R0 ; audio_irq.asm:236      ST [0xF202],R0
.org 0x168E
    LDI R0,0x03 ; audio_irq.asm:237      LDI R0,3
.org 0x1691
    ST [0x8014],R0 ; audio_irq.asm:238      ST [c_6972715F6761746530],R0
.org 0x1695
    LDI R0,0x69 ; audio_irq.asm:239      LDI R0,105
.org 0x1698
    ST [0xF210],R0 ; audio_irq.asm:240      ST [0xF210],R0
.org 0x169C
    LDI R0,0x2E ; audio_irq.asm:241      LDI R0,46
.org 0x169F
    ST [0xF211],R0 ; audio_irq.asm:242      ST [0xF211],R0
.org 0x16A3
    LDI R0,0x04 ; audio_irq.asm:243      LDI R0,4
.org 0x16A6
    ST [0xF212],R0 ; audio_irq.asm:244      ST [0xF212],R0
.org 0x16AA
    LDI R0,0x03 ; audio_irq.asm:245      LDI R0,3
.org 0x16AD
    ST [0xF213],R0 ; audio_irq.asm:246      ST [0xF213],R0
.org 0x16B1
    LDI R0,0x01 ; audio_irq.asm:247      LDI R0,1
.org 0x16B4
    ST [0xF202],R0 ; audio_irq.asm:248      ST [0xF202],R0
.org 0x16B8
    LDI R0,0x02 ; audio_irq.asm:249      LDI R0,2
.org 0x16BB
    ST [0x8015],R0 ; audio_irq.asm:250      ST [c_6972715F6761746531],R0
.org 0x16BF
    LDI R0,0x9A ; audio_irq.asm:251      LDI R0,154
.org 0x16C2
    ST [0xF210],R0 ; audio_irq.asm:252      ST [0xF210],R0
.org 0x16C6
    LDI R0,0x0B ; audio_irq.asm:253      LDI R0,11
.org 0x16C9
    ST [0xF211],R0 ; audio_irq.asm:254      ST [0xF211],R0
.org 0x16CD
    LDI R0,0x01 ; audio_irq.asm:255      LDI R0,1
.org 0x16D0
    ST [0xF212],R0 ; audio_irq.asm:256      ST [0xF212],R0
.org 0x16D4
    LDI R0,0x03 ; audio_irq.asm:257      LDI R0,3
.org 0x16D7
    ST [0xF213],R0 ; audio_irq.asm:258      ST [0xF213],R0
.org 0x16DB
    RET ; audio_irq.asm:259      RET
.org 0x16DC
    LDI R1,0x06 ; audio_irq.asm:261      LDI R1,6
.org 0x16DF
    CMP R3,R1 ; audio_irq.asm:262      CMP R3,R1
.org 0x16E1
    BNE +85 ; audio_irq.asm:263      BNE newnext6
.org 0x16E3
    LDI R0,0x00 ; audio_irq.asm:264      LDI R0,0
.org 0x16E6
    ST [0xF202],R0 ; audio_irq.asm:265      ST [0xF202],R0
.org 0x16EA
    LDI R0,0x03 ; audio_irq.asm:266      LDI R0,3
.org 0x16ED
    ST [0x8014],R0 ; audio_irq.asm:267      ST [c_6972715F6761746530],R0
.org 0x16F1
    LDI R0,0xA0 ; audio_irq.asm:268      LDI R0,160
.org 0x16F4
    ST [0xF210],R0 ; audio_irq.asm:269      ST [0xF210],R0
.org 0x16F8
    LDI R0,0xB9 ; audio_irq.asm:270      LDI R0,185
.org 0x16FB
    ST [0xF211],R0 ; audio_irq.asm:271      ST [0xF211],R0
.org 0x16FF
    LDI R0,0x03 ; audio_irq.asm:272      LDI R0,3
.org 0x1702
    ST [0xF212],R0 ; audio_irq.asm:273      ST [0xF212],R0
.org 0x1706
    LDI R0,0x03 ; audio_irq.asm:274      LDI R0,3
.org 0x1709
    ST [0xF213],R0 ; audio_irq.asm:275      ST [0xF213],R0
.org 0x170D
    LDI R0,0x01 ; audio_irq.asm:276      LDI R0,1
.org 0x1710
    ST [0xF202],R0 ; audio_irq.asm:277      ST [0xF202],R0
.org 0x1714
    LDI R0,0x02 ; audio_irq.asm:278      LDI R0,2
.org 0x1717
    ST [0x8015],R0 ; audio_irq.asm:279      ST [c_6972715F6761746531],R0
.org 0x171B
    LDI R0,0x68 ; audio_irq.asm:280      LDI R0,104
.org 0x171E
    ST [0xF210],R0 ; audio_irq.asm:281      ST [0xF210],R0
.org 0x1722
    LDI R0,0xEE ; audio_irq.asm:282      LDI R0,238
.org 0x1725
    ST [0xF211],R0 ; audio_irq.asm:283      ST [0xF211],R0
.org 0x1729
    LDI R0,0x00 ; audio_irq.asm:284      LDI R0,0
.org 0x172C
    ST [0xF212],R0 ; audio_irq.asm:285      ST [0xF212],R0
.org 0x1730
    LDI R0,0x03 ; audio_irq.asm:286      LDI R0,3
.org 0x1733
    ST [0xF213],R0 ; audio_irq.asm:287      ST [0xF213],R0
.org 0x1737
    RET ; audio_irq.asm:288      RET
.org 0x1738
    LDI R1,0x07 ; audio_irq.asm:290      LDI R1,7
.org 0x173B
    CMP R3,R1 ; audio_irq.asm:291      CMP R3,R1
.org 0x173D
    BNE +85 ; audio_irq.asm:292      BNE newnext7
.org 0x173F
    LDI R0,0x00 ; audio_irq.asm:293      LDI R0,0
.org 0x1742
    ST [0xF202],R0 ; audio_irq.asm:294      ST [0xF202],R0
.org 0x1746
    LDI R0,0x03 ; audio_irq.asm:295      LDI R0,3
.org 0x1749
    ST [0x8014],R0 ; audio_irq.asm:296      ST [c_6972715F6761746530],R0
.org 0x174D
    LDI R0,0x7E ; audio_irq.asm:297      LDI R0,126
.org 0x1750
    ST [0xF210],R0 ; audio_irq.asm:298      ST [0xF210],R0
.org 0x1754
    LDI R0,0xB1 ; audio_irq.asm:299      LDI R0,177
.org 0x1757
    ST [0xF211],R0 ; audio_irq.asm:300      ST [0xF211],R0
.org 0x175B
    LDI R0,0x04 ; audio_irq.asm:301      LDI R0,4
.org 0x175E
    ST [0xF212],R0 ; audio_irq.asm:302      ST [0xF212],R0
.org 0x1762
    LDI R0,0x03 ; audio_irq.asm:303      LDI R0,3
.org 0x1765
    ST [0xF213],R0 ; audio_irq.asm:304      ST [0xF213],R0
.org 0x1769
    LDI R0,0x01 ; audio_irq.asm:305      LDI R0,1
.org 0x176C
    ST [0xF202],R0 ; audio_irq.asm:306      ST [0xF202],R0
.org 0x1770
    LDI R0,0x02 ; audio_irq.asm:307      LDI R0,2
.org 0x1773
    ST [0x8015],R0 ; audio_irq.asm:308      ST [c_6972715F6761746531],R0
.org 0x1777
    LDI R0,0x35 ; audio_irq.asm:309      LDI R0,53
.org 0x177A
    ST [0xF210],R0 ; audio_irq.asm:310      ST [0xF210],R0
.org 0x177E
    LDI R0,0x65 ; audio_irq.asm:311      LDI R0,101
.org 0x1781
    ST [0xF211],R0 ; audio_irq.asm:312      ST [0xF211],R0
.org 0x1785
    LDI R0,0x01 ; audio_irq.asm:313      LDI R0,1
.org 0x1788
    ST [0xF212],R0 ; audio_irq.asm:314      ST [0xF212],R0
.org 0x178C
    LDI R0,0x03 ; audio_irq.asm:315      LDI R0,3
.org 0x178F
    ST [0xF213],R0 ; audio_irq.asm:316      ST [0xF213],R0
.org 0x1793
    RET ; audio_irq.asm:317      RET
.org 0x1794
    LDI R1,0x08 ; audio_irq.asm:319      LDI R1,8
.org 0x1797
    CMP R3,R1 ; audio_irq.asm:320      CMP R3,R1
.org 0x1799
    BNE +85 ; audio_irq.asm:321      BNE newnext8
.org 0x179B
    LDI R0,0x00 ; audio_irq.asm:322      LDI R0,0
.org 0x179E
    ST [0xF202],R0 ; audio_irq.asm:323      ST [0xF202],R0
.org 0x17A2
    LDI R0,0x03 ; audio_irq.asm:324      LDI R0,3
.org 0x17A5
    ST [0x8014],R0 ; audio_irq.asm:325      ST [c_6972715F6761746530],R0
.org 0x17A9
    LDI R0,0xD3 ; audio_irq.asm:326      LDI R0,211
.org 0x17AC
    ST [0xF210],R0 ; audio_irq.asm:327      ST [0xF210],R0
.org 0x17B0
    LDI R0,0x94 ; audio_irq.asm:328      LDI R0,148
.org 0x17B3
    ST [0xF211],R0 ; audio_irq.asm:329      ST [0xF211],R0
.org 0x17B7
    LDI R0,0x05 ; audio_irq.asm:330      LDI R0,5
.org 0x17BA
    ST [0xF212],R0 ; audio_irq.asm:331      ST [0xF212],R0
.org 0x17BE
    LDI R0,0x03 ; audio_irq.asm:332      LDI R0,3
.org 0x17C1
    ST [0xF213],R0 ; audio_irq.asm:333      ST [0xF213],R0
.org 0x17C5
    LDI R0,0x01 ; audio_irq.asm:334      LDI R0,1
.org 0x17C8
    ST [0xF202],R0 ; audio_irq.asm:335      ST [0xF202],R0
.org 0x17CC
    LDI R0,0x02 ; audio_irq.asm:336      LDI R0,2
.org 0x17CF
    ST [0x8015],R0 ; audio_irq.asm:337      ST [c_6972715F6761746531],R0
.org 0x17D3
    LDI R0,0x68 ; audio_irq.asm:338      LDI R0,104
.org 0x17D6
    ST [0xF210],R0 ; audio_irq.asm:339      ST [0xF210],R0
.org 0x17DA
    LDI R0,0xEE ; audio_irq.asm:340      LDI R0,238
.org 0x17DD
    ST [0xF211],R0 ; audio_irq.asm:341      ST [0xF211],R0
.org 0x17E1
    LDI R0,0x00 ; audio_irq.asm:342      LDI R0,0
.org 0x17E4
    ST [0xF212],R0 ; audio_irq.asm:343      ST [0xF212],R0
.org 0x17E8
    LDI R0,0x03 ; audio_irq.asm:344      LDI R0,3
.org 0x17EB
    ST [0xF213],R0 ; audio_irq.asm:345      ST [0xF213],R0
.org 0x17EF
    RET ; audio_irq.asm:346      RET
.org 0x17F0
    LDI R1,0x09 ; audio_irq.asm:348      LDI R1,9
.org 0x17F3
    CMP R3,R1 ; audio_irq.asm:349      CMP R3,R1
.org 0x17F5
    BNE +85 ; audio_irq.asm:350      BNE newnext9
.org 0x17F7
    LDI R0,0x00 ; audio_irq.asm:351      LDI R0,0
.org 0x17FA
    ST [0xF202],R0 ; audio_irq.asm:352      ST [0xF202],R0
.org 0x17FE
    LDI R0,0x03 ; audio_irq.asm:353      LDI R0,3
.org 0x1801
    ST [0x8014],R0 ; audio_irq.asm:354      ST [c_6972715F6761746530],R0
.org 0x1805
    LDI R0,0x7E ; audio_irq.asm:355      LDI R0,126
.org 0x1808
    ST [0xF210],R0 ; audio_irq.asm:356      ST [0xF210],R0
.org 0x180C
    LDI R0,0xB1 ; audio_irq.asm:357      LDI R0,177
.org 0x180F
    ST [0xF211],R0 ; audio_irq.asm:358      ST [0xF211],R0
.org 0x1813
    LDI R0,0x04 ; audio_irq.asm:359      LDI R0,4
.org 0x1816
    ST [0xF212],R0 ; audio_irq.asm:360      ST [0xF212],R0
.org 0x181A
    LDI R0,0x03 ; audio_irq.asm:361      LDI R0,3
.org 0x181D
    ST [0xF213],R0 ; audio_irq.asm:362      ST [0xF213],R0
.org 0x1821
    LDI R0,0x01 ; audio_irq.asm:363      LDI R0,1
.org 0x1824
    ST [0xF202],R0 ; audio_irq.asm:364      ST [0xF202],R0
.org 0x1828
    LDI R0,0x02 ; audio_irq.asm:365      LDI R0,2
.org 0x182B
    ST [0x8015],R0 ; audio_irq.asm:366      ST [c_6972715F6761746531],R0
.org 0x182F
    LDI R0,0x35 ; audio_irq.asm:367      LDI R0,53
.org 0x1832
    ST [0xF210],R0 ; audio_irq.asm:368      ST [0xF210],R0
.org 0x1836
    LDI R0,0x65 ; audio_irq.asm:369      LDI R0,101
.org 0x1839
    ST [0xF211],R0 ; audio_irq.asm:370      ST [0xF211],R0
.org 0x183D
    LDI R0,0x01 ; audio_irq.asm:371      LDI R0,1
.org 0x1840
    ST [0xF212],R0 ; audio_irq.asm:372      ST [0xF212],R0
.org 0x1844
    LDI R0,0x03 ; audio_irq.asm:373      LDI R0,3
.org 0x1847
    ST [0xF213],R0 ; audio_irq.asm:374      ST [0xF213],R0
.org 0x184B
    RET ; audio_irq.asm:375      RET
.org 0x184C
    LDI R1,0x0A ; audio_irq.asm:377      LDI R1,10
.org 0x184F
    CMP R3,R1 ; audio_irq.asm:378      CMP R3,R1
.org 0x1851
    BNE +85 ; audio_irq.asm:379      BNE newnext10
.org 0x1853
    LDI R0,0x00 ; audio_irq.asm:380      LDI R0,0
.org 0x1856
    ST [0xF202],R0 ; audio_irq.asm:381      ST [0xF202],R0
.org 0x185A
    LDI R0,0x03 ; audio_irq.asm:382      LDI R0,3
.org 0x185D
    ST [0x8014],R0 ; audio_irq.asm:383      ST [c_6972715F6761746530],R0
.org 0x1861
    LDI R0,0xA0 ; audio_irq.asm:384      LDI R0,160
.org 0x1864
    ST [0xF210],R0 ; audio_irq.asm:385      ST [0xF210],R0
.org 0x1868
    LDI R0,0xB9 ; audio_irq.asm:386      LDI R0,185
.org 0x186B
    ST [0xF211],R0 ; audio_irq.asm:387      ST [0xF211],R0
.org 0x186F
    LDI R0,0x03 ; audio_irq.asm:388      LDI R0,3
.org 0x1872
    ST [0xF212],R0 ; audio_irq.asm:389      ST [0xF212],R0
.org 0x1876
    LDI R0,0x03 ; audio_irq.asm:390      LDI R0,3
.org 0x1879
    ST [0xF213],R0 ; audio_irq.asm:391      ST [0xF213],R0
.org 0x187D
    LDI R0,0x01 ; audio_irq.asm:392      LDI R0,1
.org 0x1880
    ST [0xF202],R0 ; audio_irq.asm:393      ST [0xF202],R0
.org 0x1884
    LDI R0,0x02 ; audio_irq.asm:394      LDI R0,2
.org 0x1887
    ST [0x8015],R0 ; audio_irq.asm:395      ST [c_6972715F6761746531],R0
.org 0x188B
    LDI R0,0x68 ; audio_irq.asm:396      LDI R0,104
.org 0x188E
    ST [0xF210],R0 ; audio_irq.asm:397      ST [0xF210],R0
.org 0x1892
    LDI R0,0xEE ; audio_irq.asm:398      LDI R0,238
.org 0x1895
    ST [0xF211],R0 ; audio_irq.asm:399      ST [0xF211],R0
.org 0x1899
    LDI R0,0x00 ; audio_irq.asm:400      LDI R0,0
.org 0x189C
    ST [0xF212],R0 ; audio_irq.asm:401      ST [0xF212],R0
.org 0x18A0
    LDI R0,0x03 ; audio_irq.asm:402      LDI R0,3
.org 0x18A3
    ST [0xF213],R0 ; audio_irq.asm:403      ST [0xF213],R0
.org 0x18A7
    RET ; audio_irq.asm:404      RET
.org 0x18A8
    LDI R1,0x0B ; audio_irq.asm:406      LDI R1,11
.org 0x18AB
    CMP R3,R1 ; audio_irq.asm:407      CMP R3,R1
.org 0x18AD
    BNE +85 ; audio_irq.asm:408      BNE newnext11
.org 0x18AF
    LDI R0,0x00 ; audio_irq.asm:409      LDI R0,0
.org 0x18B2
    ST [0xF202],R0 ; audio_irq.asm:410      ST [0xF202],R0
.org 0x18B6
    LDI R0,0x03 ; audio_irq.asm:411      LDI R0,3
.org 0x18B9
    ST [0x8014],R0 ; audio_irq.asm:412      ST [c_6972715F6761746530],R0
.org 0x18BD
    LDI R0,0x7E ; audio_irq.asm:413      LDI R0,126
.org 0x18C0
    ST [0xF210],R0 ; audio_irq.asm:414      ST [0xF210],R0
.org 0x18C4
    LDI R0,0xB1 ; audio_irq.asm:415      LDI R0,177
.org 0x18C7
    ST [0xF211],R0 ; audio_irq.asm:416      ST [0xF211],R0
.org 0x18CB
    LDI R0,0x04 ; audio_irq.asm:417      LDI R0,4
.org 0x18CE
    ST [0xF212],R0 ; audio_irq.asm:418      ST [0xF212],R0
.org 0x18D2
    LDI R0,0x03 ; audio_irq.asm:419      LDI R0,3
.org 0x18D5
    ST [0xF213],R0 ; audio_irq.asm:420      ST [0xF213],R0
.org 0x18D9
    LDI R0,0x01 ; audio_irq.asm:421      LDI R0,1
.org 0x18DC
    ST [0xF202],R0 ; audio_irq.asm:422      ST [0xF202],R0
.org 0x18E0
    LDI R0,0x02 ; audio_irq.asm:423      LDI R0,2
.org 0x18E3
    ST [0x8015],R0 ; audio_irq.asm:424      ST [c_6972715F6761746531],R0
.org 0x18E7
    LDI R0,0x28 ; audio_irq.asm:425      LDI R0,40
.org 0x18EA
    ST [0xF210],R0 ; audio_irq.asm:426      ST [0xF210],R0
.org 0x18EE
    LDI R0,0x51 ; audio_irq.asm:427      LDI R0,81
.org 0x18F1
    ST [0xF211],R0 ; audio_irq.asm:428      ST [0xF211],R0
.org 0x18F5
    LDI R0,0x01 ; audio_irq.asm:429      LDI R0,1
.org 0x18F8
    ST [0xF212],R0 ; audio_irq.asm:430      ST [0xF212],R0
.org 0x18FC
    LDI R0,0x03 ; audio_irq.asm:431      LDI R0,3
.org 0x18FF
    ST [0xF213],R0 ; audio_irq.asm:432      ST [0xF213],R0
.org 0x1903
    RET ; audio_irq.asm:433      RET
.org 0x1904
    LDI R1,0x0C ; audio_irq.asm:435      LDI R1,12
.org 0x1907
    CMP R3,R1 ; audio_irq.asm:436      CMP R3,R1
.org 0x1909
    BNE +85 ; audio_irq.asm:437      BNE newnext12
.org 0x190B
    LDI R0,0x00 ; audio_irq.asm:438      LDI R0,0
.org 0x190E
    ST [0xF202],R0 ; audio_irq.asm:439      ST [0xF202],R0
.org 0x1912
    LDI R0,0x03 ; audio_irq.asm:440      LDI R0,3
.org 0x1915
    ST [0x8014],R0 ; audio_irq.asm:441      ST [c_6972715F6761746530],R0
.org 0x1919
    LDI R0,0x1A ; audio_irq.asm:442      LDI R0,26
.org 0x191C
    ST [0xF210],R0 ; audio_irq.asm:443      ST [0xF210],R0
.org 0x1920
    LDI R0,0x84 ; audio_irq.asm:444      LDI R0,132
.org 0x1923
    ST [0xF211],R0 ; audio_irq.asm:445      ST [0xF211],R0
.org 0x1927
    LDI R0,0x03 ; audio_irq.asm:446      LDI R0,3
.org 0x192A
    ST [0xF212],R0 ; audio_irq.asm:447      ST [0xF212],R0
.org 0x192E
    LDI R0,0x03 ; audio_irq.asm:448      LDI R0,3
.org 0x1931
    ST [0xF213],R0 ; audio_irq.asm:449      ST [0xF213],R0
.org 0x1935
    LDI R0,0x01 ; audio_irq.asm:450      LDI R0,1
.org 0x1938
    ST [0xF202],R0 ; audio_irq.asm:451      ST [0xF202],R0
.org 0x193C
    LDI R0,0x02 ; audio_irq.asm:452      LDI R0,2
.org 0x193F
    ST [0x8015],R0 ; audio_irq.asm:453      ST [c_6972715F6761746531],R0
.org 0x1943
    LDI R0,0x9A ; audio_irq.asm:454      LDI R0,154
.org 0x1946
    ST [0xF210],R0 ; audio_irq.asm:455      ST [0xF210],R0
.org 0x194A
    LDI R0,0x0B ; audio_irq.asm:456      LDI R0,11
.org 0x194D
    ST [0xF211],R0 ; audio_irq.asm:457      ST [0xF211],R0
.org 0x1951
    LDI R0,0x01 ; audio_irq.asm:458      LDI R0,1
.org 0x1954
    ST [0xF212],R0 ; audio_irq.asm:459      ST [0xF212],R0
.org 0x1958
    LDI R0,0x03 ; audio_irq.asm:460      LDI R0,3
.org 0x195B
    ST [0xF213],R0 ; audio_irq.asm:461      ST [0xF213],R0
.org 0x195F
    RET ; audio_irq.asm:462      RET
.org 0x1960
    LDI R1,0x0D ; audio_irq.asm:464      LDI R1,13
.org 0x1963
    CMP R3,R1 ; audio_irq.asm:465      CMP R3,R1
.org 0x1965
    BNE +85 ; audio_irq.asm:466      BNE newnext13
.org 0x1967
    LDI R0,0x00 ; audio_irq.asm:467      LDI R0,0
.org 0x196A
    ST [0xF202],R0 ; audio_irq.asm:468      ST [0xF202],R0
.org 0x196E
    LDI R0,0x03 ; audio_irq.asm:469      LDI R0,3
.org 0x1971
    ST [0x8014],R0 ; audio_irq.asm:470      ST [c_6972715F6761746530],R0
.org 0x1975
    LDI R0,0x69 ; audio_irq.asm:471      LDI R0,105
.org 0x1978
    ST [0xF210],R0 ; audio_irq.asm:472      ST [0xF210],R0
.org 0x197C
    LDI R0,0x2E ; audio_irq.asm:473      LDI R0,46
.org 0x197F
    ST [0xF211],R0 ; audio_irq.asm:474      ST [0xF211],R0
.org 0x1983
    LDI R0,0x04 ; audio_irq.asm:475      LDI R0,4
.org 0x1986
    ST [0xF212],R0 ; audio_irq.asm:476      ST [0xF212],R0
.org 0x198A
    LDI R0,0x03 ; audio_irq.asm:477      LDI R0,3
.org 0x198D
    ST [0xF213],R0 ; audio_irq.asm:478      ST [0xF213],R0
.org 0x1991
    LDI R0,0x01 ; audio_irq.asm:479      LDI R0,1
.org 0x1994
    ST [0xF202],R0 ; audio_irq.asm:480      ST [0xF202],R0
.org 0x1998
    LDI R0,0x02 ; audio_irq.asm:481      LDI R0,2
.org 0x199B
    ST [0x8015],R0 ; audio_irq.asm:482      ST [c_6972715F6761746531],R0
.org 0x199F
    LDI R0,0x35 ; audio_irq.asm:483      LDI R0,53
.org 0x19A2
    ST [0xF210],R0 ; audio_irq.asm:484      ST [0xF210],R0
.org 0x19A6
    LDI R0,0x65 ; audio_irq.asm:485      LDI R0,101
.org 0x19A9
    ST [0xF211],R0 ; audio_irq.asm:486      ST [0xF211],R0
.org 0x19AD
    LDI R0,0x01 ; audio_irq.asm:487      LDI R0,1
.org 0x19B0
    ST [0xF212],R0 ; audio_irq.asm:488      ST [0xF212],R0
.org 0x19B4
    LDI R0,0x03 ; audio_irq.asm:489      LDI R0,3
.org 0x19B7
    ST [0xF213],R0 ; audio_irq.asm:490      ST [0xF213],R0
.org 0x19BB
    RET ; audio_irq.asm:491      RET
.org 0x19BC
    LDI R1,0x0E ; audio_irq.asm:493      LDI R1,14
.org 0x19BF
    CMP R3,R1 ; audio_irq.asm:494      CMP R3,R1
.org 0x19C1
    BNE +85 ; audio_irq.asm:495      BNE newnext14
.org 0x19C3
    LDI R0,0x00 ; audio_irq.asm:496      LDI R0,0
.org 0x19C6
    ST [0xF202],R0 ; audio_irq.asm:497      ST [0xF202],R0
.org 0x19CA
    LDI R0,0x03 ; audio_irq.asm:498      LDI R0,3
.org 0x19CD
    ST [0x8014],R0 ; audio_irq.asm:499      ST [c_6972715F6761746530],R0
.org 0x19D1
    LDI R0,0xD3 ; audio_irq.asm:500      LDI R0,211
.org 0x19D4
    ST [0xF210],R0 ; audio_irq.asm:501      ST [0xF210],R0
.org 0x19D8
    LDI R0,0x94 ; audio_irq.asm:502      LDI R0,148
.org 0x19DB
    ST [0xF211],R0 ; audio_irq.asm:503      ST [0xF211],R0
.org 0x19DF
    LDI R0,0x05 ; audio_irq.asm:504      LDI R0,5
.org 0x19E2
    ST [0xF212],R0 ; audio_irq.asm:505      ST [0xF212],R0
.org 0x19E6
    LDI R0,0x03 ; audio_irq.asm:506      LDI R0,3
.org 0x19E9
    ST [0xF213],R0 ; audio_irq.asm:507      ST [0xF213],R0
.org 0x19ED
    LDI R0,0x01 ; audio_irq.asm:508      LDI R0,1
.org 0x19F0
    ST [0xF202],R0 ; audio_irq.asm:509      ST [0xF202],R0
.org 0x19F4
    LDI R0,0x02 ; audio_irq.asm:510      LDI R0,2
.org 0x19F7
    ST [0x8015],R0 ; audio_irq.asm:511      ST [c_6972715F6761746531],R0
.org 0x19FB
    LDI R0,0x9A ; audio_irq.asm:512      LDI R0,154
.org 0x19FE
    ST [0xF210],R0 ; audio_irq.asm:513      ST [0xF210],R0
.org 0x1A02
    LDI R0,0x0B ; audio_irq.asm:514      LDI R0,11
.org 0x1A05
    ST [0xF211],R0 ; audio_irq.asm:515      ST [0xF211],R0
.org 0x1A09
    LDI R0,0x01 ; audio_irq.asm:516      LDI R0,1
.org 0x1A0C
    ST [0xF212],R0 ; audio_irq.asm:517      ST [0xF212],R0
.org 0x1A10
    LDI R0,0x03 ; audio_irq.asm:518      LDI R0,3
.org 0x1A13
    ST [0xF213],R0 ; audio_irq.asm:519      ST [0xF213],R0
.org 0x1A17
    RET ; audio_irq.asm:520      RET
.org 0x1A18
    LDI R1,0x0F ; audio_irq.asm:522      LDI R1,15
.org 0x1A1B
    CMP R3,R1 ; audio_irq.asm:523      CMP R3,R1
.org 0x1A1D
    BNE +85 ; audio_irq.asm:524      BNE newnext15
.org 0x1A1F
    LDI R0,0x00 ; audio_irq.asm:525      LDI R0,0
.org 0x1A22
    ST [0xF202],R0 ; audio_irq.asm:526      ST [0xF202],R0
.org 0x1A26
    LDI R0,0x03 ; audio_irq.asm:527      LDI R0,3
.org 0x1A29
    ST [0x8014],R0 ; audio_irq.asm:528      ST [c_6972715F6761746530],R0
.org 0x1A2D
    LDI R0,0xA1 ; audio_irq.asm:529      LDI R0,161
.org 0x1A30
    ST [0xF210],R0 ; audio_irq.asm:530      ST [0xF210],R0
.org 0x1A34
    LDI R0,0x44 ; audio_irq.asm:531      LDI R0,68
.org 0x1A37
    ST [0xF211],R0 ; audio_irq.asm:532      ST [0xF211],R0
.org 0x1A3B
    LDI R0,0x05 ; audio_irq.asm:533      LDI R0,5
.org 0x1A3E
    ST [0xF212],R0 ; audio_irq.asm:534      ST [0xF212],R0
.org 0x1A42
    LDI R0,0x03 ; audio_irq.asm:535      LDI R0,3
.org 0x1A45
    ST [0xF213],R0 ; audio_irq.asm:536      ST [0xF213],R0
.org 0x1A49
    LDI R0,0x01 ; audio_irq.asm:537      LDI R0,1
.org 0x1A4C
    ST [0xF202],R0 ; audio_irq.asm:538      ST [0xF202],R0
.org 0x1A50
    LDI R0,0x02 ; audio_irq.asm:539      LDI R0,2
.org 0x1A53
    ST [0x8015],R0 ; audio_irq.asm:540      ST [c_6972715F6761746531],R0
.org 0x1A57
    LDI R0,0x35 ; audio_irq.asm:541      LDI R0,53
.org 0x1A5A
    ST [0xF210],R0 ; audio_irq.asm:542      ST [0xF210],R0
.org 0x1A5E
    LDI R0,0x65 ; audio_irq.asm:543      LDI R0,101
.org 0x1A61
    ST [0xF211],R0 ; audio_irq.asm:544      ST [0xF211],R0
.org 0x1A65
    LDI R0,0x01 ; audio_irq.asm:545      LDI R0,1
.org 0x1A68
    ST [0xF212],R0 ; audio_irq.asm:546      ST [0xF212],R0
.org 0x1A6C
    LDI R0,0x03 ; audio_irq.asm:547      LDI R0,3
.org 0x1A6F
    ST [0xF213],R0 ; audio_irq.asm:548      ST [0xF213],R0
.org 0x1A73
    RET ; audio_irq.asm:549      RET
.org 0x1A74
    LDI R1,0x10 ; audio_irq.asm:551      LDI R1,16
.org 0x1A77
    CMP R3,R1 ; audio_irq.asm:552      CMP R3,R1
.org 0x1A79
    BNE +85 ; audio_irq.asm:553      BNE newnext16
.org 0x1A7B
    LDI R0,0x00 ; audio_irq.asm:554      LDI R0,0
.org 0x1A7E
    ST [0xF202],R0 ; audio_irq.asm:555      ST [0xF202],R0
.org 0x1A82
    LDI R0,0x03 ; audio_irq.asm:556      LDI R0,3
.org 0x1A85
    ST [0x8014],R0 ; audio_irq.asm:557      ST [c_6972715F6761746530],R0
.org 0x1A89
    LDI R0,0x69 ; audio_irq.asm:558      LDI R0,105
.org 0x1A8C
    ST [0xF210],R0 ; audio_irq.asm:559      ST [0xF210],R0
.org 0x1A90
    LDI R0,0x2E ; audio_irq.asm:560      LDI R0,46
.org 0x1A93
    ST [0xF211],R0 ; audio_irq.asm:561      ST [0xF211],R0
.org 0x1A97
    LDI R0,0x04 ; audio_irq.asm:562      LDI R0,4
.org 0x1A9A
    ST [0xF212],R0 ; audio_irq.asm:563      ST [0xF212],R0
.org 0x1A9E
    LDI R0,0x03 ; audio_irq.asm:564      LDI R0,3
.org 0x1AA1
    ST [0xF213],R0 ; audio_irq.asm:565      ST [0xF213],R0
.org 0x1AA5
    LDI R0,0x01 ; audio_irq.asm:566      LDI R0,1
.org 0x1AA8
    ST [0xF202],R0 ; audio_irq.asm:567      ST [0xF202],R0
.org 0x1AAC
    LDI R0,0x02 ; audio_irq.asm:568      LDI R0,2
.org 0x1AAF
    ST [0x8015],R0 ; audio_irq.asm:569      ST [c_6972715F6761746531],R0
.org 0x1AB3
    LDI R0,0x9A ; audio_irq.asm:570      LDI R0,154
.org 0x1AB6
    ST [0xF210],R0 ; audio_irq.asm:571      ST [0xF210],R0
.org 0x1ABA
    LDI R0,0x0B ; audio_irq.asm:572      LDI R0,11
.org 0x1ABD
    ST [0xF211],R0 ; audio_irq.asm:573      ST [0xF211],R0
.org 0x1AC1
    LDI R0,0x01 ; audio_irq.asm:574      LDI R0,1
.org 0x1AC4
    ST [0xF212],R0 ; audio_irq.asm:575      ST [0xF212],R0
.org 0x1AC8
    LDI R0,0x03 ; audio_irq.asm:576      LDI R0,3
.org 0x1ACB
    ST [0xF213],R0 ; audio_irq.asm:577      ST [0xF213],R0
.org 0x1ACF
    RET ; audio_irq.asm:578      RET
.org 0x1AD0
    LDI R1,0x11 ; audio_irq.asm:580      LDI R1,17
.org 0x1AD3
    CMP R3,R1 ; audio_irq.asm:581      CMP R3,R1
.org 0x1AD5
    BNE +85 ; audio_irq.asm:582      BNE newnext17
.org 0x1AD7
    LDI R0,0x00 ; audio_irq.asm:583      LDI R0,0
.org 0x1ADA
    ST [0xF202],R0 ; audio_irq.asm:584      ST [0xF202],R0
.org 0x1ADE
    LDI R0,0x03 ; audio_irq.asm:585      LDI R0,3
.org 0x1AE1
    ST [0x8014],R0 ; audio_irq.asm:586      ST [c_6972715F6761746530],R0
.org 0x1AE5
    LDI R0,0x1A ; audio_irq.asm:587      LDI R0,26
.org 0x1AE8
    ST [0xF210],R0 ; audio_irq.asm:588      ST [0xF210],R0
.org 0x1AEC
    LDI R0,0x84 ; audio_irq.asm:589      LDI R0,132
.org 0x1AEF
    ST [0xF211],R0 ; audio_irq.asm:590      ST [0xF211],R0
.org 0x1AF3
    LDI R0,0x03 ; audio_irq.asm:591      LDI R0,3
.org 0x1AF6
    ST [0xF212],R0 ; audio_irq.asm:592      ST [0xF212],R0
.org 0x1AFA
    LDI R0,0x03 ; audio_irq.asm:593      LDI R0,3
.org 0x1AFD
    ST [0xF213],R0 ; audio_irq.asm:594      ST [0xF213],R0
.org 0x1B01
    LDI R0,0x01 ; audio_irq.asm:595      LDI R0,1
.org 0x1B04
    ST [0xF202],R0 ; audio_irq.asm:596      ST [0xF202],R0
.org 0x1B08
    LDI R0,0x02 ; audio_irq.asm:597      LDI R0,2
.org 0x1B0B
    ST [0x8015],R0 ; audio_irq.asm:598      ST [c_6972715F6761746531],R0
.org 0x1B0F
    LDI R0,0x28 ; audio_irq.asm:599      LDI R0,40
.org 0x1B12
    ST [0xF210],R0 ; audio_irq.asm:600      ST [0xF210],R0
.org 0x1B16
    LDI R0,0x51 ; audio_irq.asm:601      LDI R0,81
.org 0x1B19
    ST [0xF211],R0 ; audio_irq.asm:602      ST [0xF211],R0
.org 0x1B1D
    LDI R0,0x01 ; audio_irq.asm:603      LDI R0,1
.org 0x1B20
    ST [0xF212],R0 ; audio_irq.asm:604      ST [0xF212],R0
.org 0x1B24
    LDI R0,0x03 ; audio_irq.asm:605      LDI R0,3
.org 0x1B27
    ST [0xF213],R0 ; audio_irq.asm:606      ST [0xF213],R0
.org 0x1B2B
    RET ; audio_irq.asm:607      RET
.org 0x1B2C
    LDI R1,0x12 ; audio_irq.asm:609      LDI R1,18
.org 0x1B2F
    CMP R3,R1 ; audio_irq.asm:610      CMP R3,R1
.org 0x1B31
    BNE +85 ; audio_irq.asm:611      BNE newnext18
.org 0x1B33
    LDI R0,0x00 ; audio_irq.asm:612      LDI R0,0
.org 0x1B36
    ST [0xF202],R0 ; audio_irq.asm:613      ST [0xF202],R0
.org 0x1B3A
    LDI R0,0x03 ; audio_irq.asm:614      LDI R0,3
.org 0x1B3D
    ST [0x8014],R0 ; audio_irq.asm:615      ST [c_6972715F6761746530],R0
.org 0x1B41
    LDI R0,0xE7 ; audio_irq.asm:616      LDI R0,231
.org 0x1B44
    ST [0xF210],R0 ; audio_irq.asm:617      ST [0xF210],R0
.org 0x1B48
    LDI R0,0x21 ; audio_irq.asm:618      LDI R0,33
.org 0x1B4B
    ST [0xF211],R0 ; audio_irq.asm:619      ST [0xF211],R0
.org 0x1B4F
    LDI R0,0x03 ; audio_irq.asm:620      LDI R0,3
.org 0x1B52
    ST [0xF212],R0 ; audio_irq.asm:621      ST [0xF212],R0
.org 0x1B56
    LDI R0,0x03 ; audio_irq.asm:622      LDI R0,3
.org 0x1B59
    ST [0xF213],R0 ; audio_irq.asm:623      ST [0xF213],R0
.org 0x1B5D
    LDI R0,0x01 ; audio_irq.asm:624      LDI R0,1
.org 0x1B60
    ST [0xF202],R0 ; audio_irq.asm:625      ST [0xF202],R0
.org 0x1B64
    LDI R0,0x02 ; audio_irq.asm:626      LDI R0,2
.org 0x1B67
    ST [0x8015],R0 ; audio_irq.asm:627      ST [c_6972715F6761746531],R0
.org 0x1B6B
    LDI R0,0x9A ; audio_irq.asm:628      LDI R0,154
.org 0x1B6E
    ST [0xF210],R0 ; audio_irq.asm:629      ST [0xF210],R0
.org 0x1B72
    LDI R0,0x0B ; audio_irq.asm:630      LDI R0,11
.org 0x1B75
    ST [0xF211],R0 ; audio_irq.asm:631      ST [0xF211],R0
.org 0x1B79
    LDI R0,0x01 ; audio_irq.asm:632      LDI R0,1
.org 0x1B7C
    ST [0xF212],R0 ; audio_irq.asm:633      ST [0xF212],R0
.org 0x1B80
    LDI R0,0x03 ; audio_irq.asm:634      LDI R0,3
.org 0x1B83
    ST [0xF213],R0 ; audio_irq.asm:635      ST [0xF213],R0
.org 0x1B87
    RET ; audio_irq.asm:636      RET
.org 0x1B88
    LDI R1,0x13 ; audio_irq.asm:638      LDI R1,19
.org 0x1B8B
    CMP R3,R1 ; audio_irq.asm:639      CMP R3,R1
.org 0x1B8D
    BNE +85 ; audio_irq.asm:640      BNE newnext19
.org 0x1B8F
    LDI R0,0x00 ; audio_irq.asm:641      LDI R0,0
.org 0x1B92
    ST [0xF202],R0 ; audio_irq.asm:642      ST [0xF202],R0
.org 0x1B96
    LDI R0,0x03 ; audio_irq.asm:643      LDI R0,3
.org 0x1B99
    ST [0x8014],R0 ; audio_irq.asm:644      ST [c_6972715F6761746530],R0
.org 0x1B9D
    LDI R0,0xA0 ; audio_irq.asm:645      LDI R0,160
.org 0x1BA0
    ST [0xF210],R0 ; audio_irq.asm:646      ST [0xF210],R0
.org 0x1BA4
    LDI R0,0xB9 ; audio_irq.asm:647      LDI R0,185
.org 0x1BA7
    ST [0xF211],R0 ; audio_irq.asm:648      ST [0xF211],R0
.org 0x1BAB
    LDI R0,0x03 ; audio_irq.asm:649      LDI R0,3
.org 0x1BAE
    ST [0xF212],R0 ; audio_irq.asm:650      ST [0xF212],R0
.org 0x1BB2
    LDI R0,0x03 ; audio_irq.asm:651      LDI R0,3
.org 0x1BB5
    ST [0xF213],R0 ; audio_irq.asm:652      ST [0xF213],R0
.org 0x1BB9
    LDI R0,0x01 ; audio_irq.asm:653      LDI R0,1
.org 0x1BBC
    ST [0xF202],R0 ; audio_irq.asm:654      ST [0xF202],R0
.org 0x1BC0
    LDI R0,0x02 ; audio_irq.asm:655      LDI R0,2
.org 0x1BC3
    ST [0x8015],R0 ; audio_irq.asm:656      ST [c_6972715F6761746531],R0
.org 0x1BC7
    LDI R0,0x35 ; audio_irq.asm:657      LDI R0,53
.org 0x1BCA
    ST [0xF210],R0 ; audio_irq.asm:658      ST [0xF210],R0
.org 0x1BCE
    LDI R0,0x65 ; audio_irq.asm:659      LDI R0,101
.org 0x1BD1
    ST [0xF211],R0 ; audio_irq.asm:660      ST [0xF211],R0
.org 0x1BD5
    LDI R0,0x01 ; audio_irq.asm:661      LDI R0,1
.org 0x1BD8
    ST [0xF212],R0 ; audio_irq.asm:662      ST [0xF212],R0
.org 0x1BDC
    LDI R0,0x03 ; audio_irq.asm:663      LDI R0,3
.org 0x1BDF
    ST [0xF213],R0 ; audio_irq.asm:664      ST [0xF213],R0
.org 0x1BE3
    RET ; audio_irq.asm:665      RET
.org 0x1BE4
    LDI R1,0x14 ; audio_irq.asm:667      LDI R1,20
.org 0x1BE7
    CMP R3,R1 ; audio_irq.asm:668      CMP R3,R1
.org 0x1BE9
    BNE +85 ; audio_irq.asm:669      BNE newnext20
.org 0x1BEB
    LDI R0,0x00 ; audio_irq.asm:670      LDI R0,0
.org 0x1BEE
    ST [0xF202],R0 ; audio_irq.asm:671      ST [0xF202],R0
.org 0x1BF2
    LDI R0,0x03 ; audio_irq.asm:672      LDI R0,3
.org 0x1BF5
    ST [0x8014],R0 ; audio_irq.asm:673      ST [c_6972715F6761746530],R0
.org 0x1BF9
    LDI R0,0xA1 ; audio_irq.asm:674      LDI R0,161
.org 0x1BFC
    ST [0xF210],R0 ; audio_irq.asm:675      ST [0xF210],R0
.org 0x1C00
    LDI R0,0x44 ; audio_irq.asm:676      LDI R0,68
.org 0x1C03
    ST [0xF211],R0 ; audio_irq.asm:677      ST [0xF211],R0
.org 0x1C07
    LDI R0,0x05 ; audio_irq.asm:678      LDI R0,5
.org 0x1C0A
    ST [0xF212],R0 ; audio_irq.asm:679      ST [0xF212],R0
.org 0x1C0E
    LDI R0,0x03 ; audio_irq.asm:680      LDI R0,3
.org 0x1C11
    ST [0xF213],R0 ; audio_irq.asm:681      ST [0xF213],R0
.org 0x1C15
    LDI R0,0x01 ; audio_irq.asm:682      LDI R0,1
.org 0x1C18
    ST [0xF202],R0 ; audio_irq.asm:683      ST [0xF202],R0
.org 0x1C1C
    LDI R0,0x02 ; audio_irq.asm:684      LDI R0,2
.org 0x1C1F
    ST [0x8015],R0 ; audio_irq.asm:685      ST [c_6972715F6761746531],R0
.org 0x1C23
    LDI R0,0x9A ; audio_irq.asm:686      LDI R0,154
.org 0x1C26
    ST [0xF210],R0 ; audio_irq.asm:687      ST [0xF210],R0
.org 0x1C2A
    LDI R0,0x0B ; audio_irq.asm:688      LDI R0,11
.org 0x1C2D
    ST [0xF211],R0 ; audio_irq.asm:689      ST [0xF211],R0
.org 0x1C31
    LDI R0,0x01 ; audio_irq.asm:690      LDI R0,1
.org 0x1C34
    ST [0xF212],R0 ; audio_irq.asm:691      ST [0xF212],R0
.org 0x1C38
    LDI R0,0x03 ; audio_irq.asm:692      LDI R0,3
.org 0x1C3B
    ST [0xF213],R0 ; audio_irq.asm:693      ST [0xF213],R0
.org 0x1C3F
    RET ; audio_irq.asm:694      RET
.org 0x1C40
    LDI R1,0x15 ; audio_irq.asm:696      LDI R1,21
.org 0x1C43
    CMP R3,R1 ; audio_irq.asm:697      CMP R3,R1
.org 0x1C45
    BNE +85 ; audio_irq.asm:698      BNE newnext21
.org 0x1C47
    LDI R0,0x00 ; audio_irq.asm:699      LDI R0,0
.org 0x1C4A
    ST [0xF202],R0 ; audio_irq.asm:700      ST [0xF202],R0
.org 0x1C4E
    LDI R0,0x03 ; audio_irq.asm:701      LDI R0,3
.org 0x1C51
    ST [0x8014],R0 ; audio_irq.asm:702      ST [c_6972715F6761746530],R0
.org 0x1C55
    LDI R0,0x7E ; audio_irq.asm:703      LDI R0,126
.org 0x1C58
    ST [0xF210],R0 ; audio_irq.asm:704      ST [0xF210],R0
.org 0x1C5C
    LDI R0,0xB1 ; audio_irq.asm:705      LDI R0,177
.org 0x1C5F
    ST [0xF211],R0 ; audio_irq.asm:706      ST [0xF211],R0
.org 0x1C63
    LDI R0,0x04 ; audio_irq.asm:707      LDI R0,4
.org 0x1C66
    ST [0xF212],R0 ; audio_irq.asm:708      ST [0xF212],R0
.org 0x1C6A
    LDI R0,0x03 ; audio_irq.asm:709      LDI R0,3
.org 0x1C6D
    ST [0xF213],R0 ; audio_irq.asm:710      ST [0xF213],R0
.org 0x1C71
    LDI R0,0x01 ; audio_irq.asm:711      LDI R0,1
.org 0x1C74
    ST [0xF202],R0 ; audio_irq.asm:712      ST [0xF202],R0
.org 0x1C78
    LDI R0,0x02 ; audio_irq.asm:713      LDI R0,2
.org 0x1C7B
    ST [0x8015],R0 ; audio_irq.asm:714      ST [c_6972715F6761746531],R0
.org 0x1C7F
    LDI R0,0x35 ; audio_irq.asm:715      LDI R0,53
.org 0x1C82
    ST [0xF210],R0 ; audio_irq.asm:716      ST [0xF210],R0
.org 0x1C86
    LDI R0,0x65 ; audio_irq.asm:717      LDI R0,101
.org 0x1C89
    ST [0xF211],R0 ; audio_irq.asm:718      ST [0xF211],R0
.org 0x1C8D
    LDI R0,0x01 ; audio_irq.asm:719      LDI R0,1
.org 0x1C90
    ST [0xF212],R0 ; audio_irq.asm:720      ST [0xF212],R0
.org 0x1C94
    LDI R0,0x03 ; audio_irq.asm:721      LDI R0,3
.org 0x1C97
    ST [0xF213],R0 ; audio_irq.asm:722      ST [0xF213],R0
.org 0x1C9B
    RET ; audio_irq.asm:723      RET
.org 0x1C9C
    LDI R1,0x16 ; audio_irq.asm:725      LDI R1,22
.org 0x1C9F
    CMP R3,R1 ; audio_irq.asm:726      CMP R3,R1
.org 0x1CA1
    BNE +85 ; audio_irq.asm:727      BNE newnext22
.org 0x1CA3
    LDI R0,0x00 ; audio_irq.asm:728      LDI R0,0
.org 0x1CA6
    ST [0xF202],R0 ; audio_irq.asm:729      ST [0xF202],R0
.org 0x1CAA
    LDI R0,0x03 ; audio_irq.asm:730      LDI R0,3
.org 0x1CAD
    ST [0x8014],R0 ; audio_irq.asm:731      ST [c_6972715F6761746530],R0
.org 0x1CB1
    LDI R0,0x69 ; audio_irq.asm:732      LDI R0,105
.org 0x1CB4
    ST [0xF210],R0 ; audio_irq.asm:733      ST [0xF210],R0
.org 0x1CB8
    LDI R0,0x2E ; audio_irq.asm:734      LDI R0,46
.org 0x1CBB
    ST [0xF211],R0 ; audio_irq.asm:735      ST [0xF211],R0
.org 0x1CBF
    LDI R0,0x04 ; audio_irq.asm:736      LDI R0,4
.org 0x1CC2
    ST [0xF212],R0 ; audio_irq.asm:737      ST [0xF212],R0
.org 0x1CC6
    LDI R0,0x03 ; audio_irq.asm:738      LDI R0,3
.org 0x1CC9
    ST [0xF213],R0 ; audio_irq.asm:739      ST [0xF213],R0
.org 0x1CCD
    LDI R0,0x01 ; audio_irq.asm:740      LDI R0,1
.org 0x1CD0
    ST [0xF202],R0 ; audio_irq.asm:741      ST [0xF202],R0
.org 0x1CD4
    LDI R0,0x02 ; audio_irq.asm:742      LDI R0,2
.org 0x1CD7
    ST [0x8015],R0 ; audio_irq.asm:743      ST [c_6972715F6761746531],R0
.org 0x1CDB
    LDI R0,0x9A ; audio_irq.asm:744      LDI R0,154
.org 0x1CDE
    ST [0xF210],R0 ; audio_irq.asm:745      ST [0xF210],R0
.org 0x1CE2
    LDI R0,0x0B ; audio_irq.asm:746      LDI R0,11
.org 0x1CE5
    ST [0xF211],R0 ; audio_irq.asm:747      ST [0xF211],R0
.org 0x1CE9
    LDI R0,0x01 ; audio_irq.asm:748      LDI R0,1
.org 0x1CEC
    ST [0xF212],R0 ; audio_irq.asm:749      ST [0xF212],R0
.org 0x1CF0
    LDI R0,0x03 ; audio_irq.asm:750      LDI R0,3
.org 0x1CF3
    ST [0xF213],R0 ; audio_irq.asm:751      ST [0xF213],R0
.org 0x1CF7
    RET ; audio_irq.asm:752      RET
.org 0x1CF8
    LDI R1,0x17 ; audio_irq.asm:754      LDI R1,23
.org 0x1CFB
    CMP R3,R1 ; audio_irq.asm:755      CMP R3,R1
.org 0x1CFD
    BNE +43 ; audio_irq.asm:756      BNE newnext23
.org 0x1CFF
    LDI R0,0x01 ; audio_irq.asm:757      LDI R0,1
.org 0x1D02
    ST [0xF202],R0 ; audio_irq.asm:758      ST [0xF202],R0
.org 0x1D06
    LDI R0,0x02 ; audio_irq.asm:759      LDI R0,2
.org 0x1D09
    ST [0x8015],R0 ; audio_irq.asm:760      ST [c_6972715F6761746531],R0
.org 0x1D0D
    LDI R0,0x28 ; audio_irq.asm:761      LDI R0,40
.org 0x1D10
    ST [0xF210],R0 ; audio_irq.asm:762      ST [0xF210],R0
.org 0x1D14
    LDI R0,0x51 ; audio_irq.asm:763      LDI R0,81
.org 0x1D17
    ST [0xF211],R0 ; audio_irq.asm:764      ST [0xF211],R0
.org 0x1D1B
    LDI R0,0x01 ; audio_irq.asm:765      LDI R0,1
.org 0x1D1E
    ST [0xF212],R0 ; audio_irq.asm:766      ST [0xF212],R0
.org 0x1D22
    LDI R0,0x03 ; audio_irq.asm:767      LDI R0,3
.org 0x1D25
    ST [0xF213],R0 ; audio_irq.asm:768      ST [0xF213],R0
.org 0x1D29
    RET ; audio_irq.asm:769      RET
.org 0x1D2A
    LDI R1,0x18 ; audio_irq.asm:771      LDI R1,24
.org 0x1D2D
    CMP R3,R1 ; audio_irq.asm:772      CMP R3,R1
.org 0x1D2F
    BNE +85 ; audio_irq.asm:773      BNE newnext24
.org 0x1D31
    LDI R0,0x00 ; audio_irq.asm:774      LDI R0,0
.org 0x1D34
    ST [0xF202],R0 ; audio_irq.asm:775      ST [0xF202],R0
.org 0x1D38
    LDI R0,0x03 ; audio_irq.asm:776      LDI R0,3
.org 0x1D3B
    ST [0x8014],R0 ; audio_irq.asm:777      ST [c_6972715F6761746530],R0
.org 0x1D3F
    LDI R0,0x1A ; audio_irq.asm:778      LDI R0,26
.org 0x1D42
    ST [0xF210],R0 ; audio_irq.asm:779      ST [0xF210],R0
.org 0x1D46
    LDI R0,0x84 ; audio_irq.asm:780      LDI R0,132
.org 0x1D49
    ST [0xF211],R0 ; audio_irq.asm:781      ST [0xF211],R0
.org 0x1D4D
    LDI R0,0x03 ; audio_irq.asm:782      LDI R0,3
.org 0x1D50
    ST [0xF212],R0 ; audio_irq.asm:783      ST [0xF212],R0
.org 0x1D54
    LDI R0,0x03 ; audio_irq.asm:784      LDI R0,3
.org 0x1D57
    ST [0xF213],R0 ; audio_irq.asm:785      ST [0xF213],R0
.org 0x1D5B
    LDI R0,0x01 ; audio_irq.asm:786      LDI R0,1
.org 0x1D5E
    ST [0xF202],R0 ; audio_irq.asm:787      ST [0xF202],R0
.org 0x1D62
    LDI R0,0x02 ; audio_irq.asm:788      LDI R0,2
.org 0x1D65
    ST [0x8015],R0 ; audio_irq.asm:789      ST [c_6972715F6761746531],R0
.org 0x1D69
    LDI R0,0x9A ; audio_irq.asm:790      LDI R0,154
.org 0x1D6C
    ST [0xF210],R0 ; audio_irq.asm:791      ST [0xF210],R0
.org 0x1D70
    LDI R0,0xB2 ; audio_irq.asm:792      LDI R0,178
.org 0x1D73
    ST [0xF211],R0 ; audio_irq.asm:793      ST [0xF211],R0
.org 0x1D77
    LDI R0,0x00 ; audio_irq.asm:794      LDI R0,0
.org 0x1D7A
    ST [0xF212],R0 ; audio_irq.asm:795      ST [0xF212],R0
.org 0x1D7E
    LDI R0,0x03 ; audio_irq.asm:796      LDI R0,3
.org 0x1D81
    ST [0xF213],R0 ; audio_irq.asm:797      ST [0xF213],R0
.org 0x1D85
    RET ; audio_irq.asm:798      RET
.org 0x1D86
    LDI R1,0x19 ; audio_irq.asm:800      LDI R1,25
.org 0x1D89
    CMP R3,R1 ; audio_irq.asm:801      CMP R3,R1
.org 0x1D8B
    BNE +85 ; audio_irq.asm:802      BNE newnext25
.org 0x1D8D
    LDI R0,0x00 ; audio_irq.asm:803      LDI R0,0
.org 0x1D90
    ST [0xF202],R0 ; audio_irq.asm:804      ST [0xF202],R0
.org 0x1D94
    LDI R0,0x03 ; audio_irq.asm:805      LDI R0,3
.org 0x1D97
    ST [0x8014],R0 ; audio_irq.asm:806      ST [c_6972715F6761746530],R0
.org 0x1D9B
    LDI R0,0x69 ; audio_irq.asm:807      LDI R0,105
.org 0x1D9E
    ST [0xF210],R0 ; audio_irq.asm:808      ST [0xF210],R0
.org 0x1DA2
    LDI R0,0x2E ; audio_irq.asm:809      LDI R0,46
.org 0x1DA5
    ST [0xF211],R0 ; audio_irq.asm:810      ST [0xF211],R0
.org 0x1DA9
    LDI R0,0x04 ; audio_irq.asm:811      LDI R0,4
.org 0x1DAC
    ST [0xF212],R0 ; audio_irq.asm:812      ST [0xF212],R0
.org 0x1DB0
    LDI R0,0x03 ; audio_irq.asm:813      LDI R0,3
.org 0x1DB3
    ST [0xF213],R0 ; audio_irq.asm:814      ST [0xF213],R0
.org 0x1DB7
    LDI R0,0x01 ; audio_irq.asm:815      LDI R0,1
.org 0x1DBA
    ST [0xF202],R0 ; audio_irq.asm:816      ST [0xF202],R0
.org 0x1DBE
    LDI R0,0x02 ; audio_irq.asm:817      LDI R0,2
.org 0x1DC1
    ST [0x8015],R0 ; audio_irq.asm:818      ST [c_6972715F6761746531],R0
.org 0x1DC5
    LDI R0,0x9A ; audio_irq.asm:819      LDI R0,154
.org 0x1DC8
    ST [0xF210],R0 ; audio_irq.asm:820      ST [0xF210],R0
.org 0x1DCC
    LDI R0,0x0B ; audio_irq.asm:821      LDI R0,11
.org 0x1DCF
    ST [0xF211],R0 ; audio_irq.asm:822      ST [0xF211],R0
.org 0x1DD3
    LDI R0,0x01 ; audio_irq.asm:823      LDI R0,1
.org 0x1DD6
    ST [0xF212],R0 ; audio_irq.asm:824      ST [0xF212],R0
.org 0x1DDA
    LDI R0,0x03 ; audio_irq.asm:825      LDI R0,3
.org 0x1DDD
    ST [0xF213],R0 ; audio_irq.asm:826      ST [0xF213],R0
.org 0x1DE1
    RET ; audio_irq.asm:827      RET
.org 0x1DE2
    LDI R1,0x1A ; audio_irq.asm:829      LDI R1,26
.org 0x1DE5
    CMP R3,R1 ; audio_irq.asm:830      CMP R3,R1
.org 0x1DE7
    BNE +85 ; audio_irq.asm:831      BNE newnext26
.org 0x1DE9
    LDI R0,0x00 ; audio_irq.asm:832      LDI R0,0
.org 0x1DEC
    ST [0xF202],R0 ; audio_irq.asm:833      ST [0xF202],R0
.org 0x1DF0
    LDI R0,0x03 ; audio_irq.asm:834      LDI R0,3
.org 0x1DF3
    ST [0x8014],R0 ; audio_irq.asm:835      ST [c_6972715F6761746530],R0
.org 0x1DF7
    LDI R0,0xD3 ; audio_irq.asm:836      LDI R0,211
.org 0x1DFA
    ST [0xF210],R0 ; audio_irq.asm:837      ST [0xF210],R0
.org 0x1DFE
    LDI R0,0x94 ; audio_irq.asm:838      LDI R0,148
.org 0x1E01
    ST [0xF211],R0 ; audio_irq.asm:839      ST [0xF211],R0
.org 0x1E05
    LDI R0,0x05 ; audio_irq.asm:840      LDI R0,5
.org 0x1E08
    ST [0xF212],R0 ; audio_irq.asm:841      ST [0xF212],R0
.org 0x1E0C
    LDI R0,0x03 ; audio_irq.asm:842      LDI R0,3
.org 0x1E0F
    ST [0xF213],R0 ; audio_irq.asm:843      ST [0xF213],R0
.org 0x1E13
    LDI R0,0x01 ; audio_irq.asm:844      LDI R0,1
.org 0x1E16
    ST [0xF202],R0 ; audio_irq.asm:845      ST [0xF202],R0
.org 0x1E1A
    LDI R0,0x02 ; audio_irq.asm:846      LDI R0,2
.org 0x1E1D
    ST [0x8015],R0 ; audio_irq.asm:847      ST [c_6972715F6761746531],R0
.org 0x1E21
    LDI R0,0x9A ; audio_irq.asm:848      LDI R0,154
.org 0x1E24
    ST [0xF210],R0 ; audio_irq.asm:849      ST [0xF210],R0
.org 0x1E28
    LDI R0,0xB2 ; audio_irq.asm:850      LDI R0,178
.org 0x1E2B
    ST [0xF211],R0 ; audio_irq.asm:851      ST [0xF211],R0
.org 0x1E2F
    LDI R0,0x00 ; audio_irq.asm:852      LDI R0,0
.org 0x1E32
    ST [0xF212],R0 ; audio_irq.asm:853      ST [0xF212],R0
.org 0x1E36
    LDI R0,0x03 ; audio_irq.asm:854      LDI R0,3
.org 0x1E39
    ST [0xF213],R0 ; audio_irq.asm:855      ST [0xF213],R0
.org 0x1E3D
    RET ; audio_irq.asm:856      RET
.org 0x1E3E
    LDI R1,0x1B ; audio_irq.asm:858      LDI R1,27
.org 0x1E41
    CMP R3,R1 ; audio_irq.asm:859      CMP R3,R1
.org 0x1E43
    BNE +85 ; audio_irq.asm:860      BNE newnext27
.org 0x1E45
    LDI R0,0x00 ; audio_irq.asm:861      LDI R0,0
.org 0x1E48
    ST [0xF202],R0 ; audio_irq.asm:862      ST [0xF202],R0
.org 0x1E4C
    LDI R0,0x03 ; audio_irq.asm:863      LDI R0,3
.org 0x1E4F
    ST [0x8014],R0 ; audio_irq.asm:864      ST [c_6972715F6761746530],R0
.org 0x1E53
    LDI R0,0x69 ; audio_irq.asm:865      LDI R0,105
.org 0x1E56
    ST [0xF210],R0 ; audio_irq.asm:866      ST [0xF210],R0
.org 0x1E5A
    LDI R0,0x2E ; audio_irq.asm:867      LDI R0,46
.org 0x1E5D
    ST [0xF211],R0 ; audio_irq.asm:868      ST [0xF211],R0
.org 0x1E61
    LDI R0,0x04 ; audio_irq.asm:869      LDI R0,4
.org 0x1E64
    ST [0xF212],R0 ; audio_irq.asm:870      ST [0xF212],R0
.org 0x1E68
    LDI R0,0x03 ; audio_irq.asm:871      LDI R0,3
.org 0x1E6B
    ST [0xF213],R0 ; audio_irq.asm:872      ST [0xF213],R0
.org 0x1E6F
    LDI R0,0x01 ; audio_irq.asm:873      LDI R0,1
.org 0x1E72
    ST [0xF202],R0 ; audio_irq.asm:874      ST [0xF202],R0
.org 0x1E76
    LDI R0,0x02 ; audio_irq.asm:875      LDI R0,2
.org 0x1E79
    ST [0x8015],R0 ; audio_irq.asm:876      ST [c_6972715F6761746531],R0
.org 0x1E7D
    LDI R0,0x9A ; audio_irq.asm:877      LDI R0,154
.org 0x1E80
    ST [0xF210],R0 ; audio_irq.asm:878      ST [0xF210],R0
.org 0x1E84
    LDI R0,0x0B ; audio_irq.asm:879      LDI R0,11
.org 0x1E87
    ST [0xF211],R0 ; audio_irq.asm:880      ST [0xF211],R0
.org 0x1E8B
    LDI R0,0x01 ; audio_irq.asm:881      LDI R0,1
.org 0x1E8E
    ST [0xF212],R0 ; audio_irq.asm:882      ST [0xF212],R0
.org 0x1E92
    LDI R0,0x03 ; audio_irq.asm:883      LDI R0,3
.org 0x1E95
    ST [0xF213],R0 ; audio_irq.asm:884      ST [0xF213],R0
.org 0x1E99
    RET ; audio_irq.asm:885      RET
.org 0x1E9A
    LDI R1,0x1C ; audio_irq.asm:887      LDI R1,28
.org 0x1E9D
    CMP R3,R1 ; audio_irq.asm:888      CMP R3,R1
.org 0x1E9F
    BNE +85 ; audio_irq.asm:889      BNE newnext28
.org 0x1EA1
    LDI R0,0x00 ; audio_irq.asm:890      LDI R0,0
.org 0x1EA4
    ST [0xF202],R0 ; audio_irq.asm:891      ST [0xF202],R0
.org 0x1EA8
    LDI R0,0x03 ; audio_irq.asm:892      LDI R0,3
.org 0x1EAB
    ST [0x8014],R0 ; audio_irq.asm:893      ST [c_6972715F6761746530],R0
.org 0x1EAF
    LDI R0,0x1A ; audio_irq.asm:894      LDI R0,26
.org 0x1EB2
    ST [0xF210],R0 ; audio_irq.asm:895      ST [0xF210],R0
.org 0x1EB6
    LDI R0,0x84 ; audio_irq.asm:896      LDI R0,132
.org 0x1EB9
    ST [0xF211],R0 ; audio_irq.asm:897      ST [0xF211],R0
.org 0x1EBD
    LDI R0,0x03 ; audio_irq.asm:898      LDI R0,3
.org 0x1EC0
    ST [0xF212],R0 ; audio_irq.asm:899      ST [0xF212],R0
.org 0x1EC4
    LDI R0,0x03 ; audio_irq.asm:900      LDI R0,3
.org 0x1EC7
    ST [0xF213],R0 ; audio_irq.asm:901      ST [0xF213],R0
.org 0x1ECB
    LDI R0,0x01 ; audio_irq.asm:902      LDI R0,1
.org 0x1ECE
    ST [0xF202],R0 ; audio_irq.asm:903      ST [0xF202],R0
.org 0x1ED2
    LDI R0,0x02 ; audio_irq.asm:904      LDI R0,2
.org 0x1ED5
    ST [0x8015],R0 ; audio_irq.asm:905      ST [c_6972715F6761746531],R0
.org 0x1ED9
    LDI R0,0x9A ; audio_irq.asm:906      LDI R0,154
.org 0x1EDC
    ST [0xF210],R0 ; audio_irq.asm:907      ST [0xF210],R0
.org 0x1EE0
    LDI R0,0xB2 ; audio_irq.asm:908      LDI R0,178
.org 0x1EE3
    ST [0xF211],R0 ; audio_irq.asm:909      ST [0xF211],R0
.org 0x1EE7
    LDI R0,0x00 ; audio_irq.asm:910      LDI R0,0
.org 0x1EEA
    ST [0xF212],R0 ; audio_irq.asm:911      ST [0xF212],R0
.org 0x1EEE
    LDI R0,0x03 ; audio_irq.asm:912      LDI R0,3
.org 0x1EF1
    ST [0xF213],R0 ; audio_irq.asm:913      ST [0xF213],R0
.org 0x1EF5
    RET ; audio_irq.asm:914      RET
.org 0x1EF6
    LDI R1,0x1D ; audio_irq.asm:916      LDI R1,29
.org 0x1EF9
    CMP R3,R1 ; audio_irq.asm:917      CMP R3,R1
.org 0x1EFB
    BNE +85 ; audio_irq.asm:918      BNE newnext29
.org 0x1EFD
    LDI R0,0x00 ; audio_irq.asm:919      LDI R0,0
.org 0x1F00
    ST [0xF202],R0 ; audio_irq.asm:920      ST [0xF202],R0
.org 0x1F04
    LDI R0,0x03 ; audio_irq.asm:921      LDI R0,3
.org 0x1F07
    ST [0x8014],R0 ; audio_irq.asm:922      ST [c_6972715F6761746530],R0
.org 0x1F0B
    LDI R0,0x6A ; audio_irq.asm:923      LDI R0,106
.org 0x1F0E
    ST [0xF210],R0 ; audio_irq.asm:924      ST [0xF210],R0
.org 0x1F12
    LDI R0,0xCA ; audio_irq.asm:925      LDI R0,202
.org 0x1F15
    ST [0xF211],R0 ; audio_irq.asm:926      ST [0xF211],R0
.org 0x1F19
    LDI R0,0x02 ; audio_irq.asm:927      LDI R0,2
.org 0x1F1C
    ST [0xF212],R0 ; audio_irq.asm:928      ST [0xF212],R0
.org 0x1F20
    LDI R0,0x03 ; audio_irq.asm:929      LDI R0,3
.org 0x1F23
    ST [0xF213],R0 ; audio_irq.asm:930      ST [0xF213],R0
.org 0x1F27
    LDI R0,0x01 ; audio_irq.asm:931      LDI R0,1
.org 0x1F2A
    ST [0xF202],R0 ; audio_irq.asm:932      ST [0xF202],R0
.org 0x1F2E
    LDI R0,0x02 ; audio_irq.asm:933      LDI R0,2
.org 0x1F31
    ST [0x8015],R0 ; audio_irq.asm:934      ST [c_6972715F6761746531],R0
.org 0x1F35
    LDI R0,0x9A ; audio_irq.asm:935      LDI R0,154
.org 0x1F38
    ST [0xF210],R0 ; audio_irq.asm:936      ST [0xF210],R0
.org 0x1F3C
    LDI R0,0x0B ; audio_irq.asm:937      LDI R0,11
.org 0x1F3F
    ST [0xF211],R0 ; audio_irq.asm:938      ST [0xF211],R0
.org 0x1F43
    LDI R0,0x01 ; audio_irq.asm:939      LDI R0,1
.org 0x1F46
    ST [0xF212],R0 ; audio_irq.asm:940      ST [0xF212],R0
.org 0x1F4A
    LDI R0,0x03 ; audio_irq.asm:941      LDI R0,3
.org 0x1F4D
    ST [0xF213],R0 ; audio_irq.asm:942      ST [0xF213],R0
.org 0x1F51
    RET ; audio_irq.asm:943      RET
.org 0x1F52
    LDI R1,0x1E ; audio_irq.asm:945      LDI R1,30
.org 0x1F55
    CMP R3,R1 ; audio_irq.asm:946      CMP R3,R1
.org 0x1F57
    BNE +85 ; audio_irq.asm:947      BNE newnext30
.org 0x1F59
    LDI R0,0x00 ; audio_irq.asm:948      LDI R0,0
.org 0x1F5C
    ST [0xF202],R0 ; audio_irq.asm:949      ST [0xF202],R0
.org 0x1F60
    LDI R0,0x03 ; audio_irq.asm:950      LDI R0,3
.org 0x1F63
    ST [0x8014],R0 ; audio_irq.asm:951      ST [c_6972715F6761746530],R0
.org 0x1F67
    LDI R0,0xE7 ; audio_irq.asm:952      LDI R0,231
.org 0x1F6A
    ST [0xF210],R0 ; audio_irq.asm:953      ST [0xF210],R0
.org 0x1F6E
    LDI R0,0x21 ; audio_irq.asm:954      LDI R0,33
.org 0x1F71
    ST [0xF211],R0 ; audio_irq.asm:955      ST [0xF211],R0
.org 0x1F75
    LDI R0,0x03 ; audio_irq.asm:956      LDI R0,3
.org 0x1F78
    ST [0xF212],R0 ; audio_irq.asm:957      ST [0xF212],R0
.org 0x1F7C
    LDI R0,0x03 ; audio_irq.asm:958      LDI R0,3
.org 0x1F7F
    ST [0xF213],R0 ; audio_irq.asm:959      ST [0xF213],R0
.org 0x1F83
    LDI R0,0x01 ; audio_irq.asm:960      LDI R0,1
.org 0x1F86
    ST [0xF202],R0 ; audio_irq.asm:961      ST [0xF202],R0
.org 0x1F8A
    LDI R0,0x02 ; audio_irq.asm:962      LDI R0,2
.org 0x1F8D
    ST [0x8015],R0 ; audio_irq.asm:963      ST [c_6972715F6761746531],R0
.org 0x1F91
    LDI R0,0x9A ; audio_irq.asm:964      LDI R0,154
.org 0x1F94
    ST [0xF210],R0 ; audio_irq.asm:965      ST [0xF210],R0
.org 0x1F98
    LDI R0,0x0B ; audio_irq.asm:966      LDI R0,11
.org 0x1F9B
    ST [0xF211],R0 ; audio_irq.asm:967      ST [0xF211],R0
.org 0x1F9F
    LDI R0,0x01 ; audio_irq.asm:968      LDI R0,1
.org 0x1FA2
    ST [0xF212],R0 ; audio_irq.asm:969      ST [0xF212],R0
.org 0x1FA6
    LDI R0,0x03 ; audio_irq.asm:970      LDI R0,3
.org 0x1FA9
    ST [0xF213],R0 ; audio_irq.asm:971      ST [0xF213],R0
.org 0x1FAD
    RET ; audio_irq.asm:972      RET
.org 0x1FAE
    LDI R1,0x1F ; audio_irq.asm:974      LDI R1,31
.org 0x1FB1
    CMP R3,R1 ; audio_irq.asm:975      CMP R3,R1
.org 0x1FB3
    BNE +85 ; audio_irq.asm:976      BNE newnext31
.org 0x1FB5
    LDI R0,0x00 ; audio_irq.asm:977      LDI R0,0
.org 0x1FB8
    ST [0xF202],R0 ; audio_irq.asm:978      ST [0xF202],R0
.org 0x1FBC
    LDI R0,0x03 ; audio_irq.asm:979      LDI R0,3
.org 0x1FBF
    ST [0x8014],R0 ; audio_irq.asm:980      ST [c_6972715F6761746530],R0
.org 0x1FC3
    LDI R0,0xA0 ; audio_irq.asm:981      LDI R0,160
.org 0x1FC6
    ST [0xF210],R0 ; audio_irq.asm:982      ST [0xF210],R0
.org 0x1FCA
    LDI R0,0xB9 ; audio_irq.asm:983      LDI R0,185
.org 0x1FCD
    ST [0xF211],R0 ; audio_irq.asm:984      ST [0xF211],R0
.org 0x1FD1
    LDI R0,0x03 ; audio_irq.asm:985      LDI R0,3
.org 0x1FD4
    ST [0xF212],R0 ; audio_irq.asm:986      ST [0xF212],R0
.org 0x1FD8
    LDI R0,0x03 ; audio_irq.asm:987      LDI R0,3
.org 0x1FDB
    ST [0xF213],R0 ; audio_irq.asm:988      ST [0xF213],R0
.org 0x1FDF
    LDI R0,0x01 ; audio_irq.asm:989      LDI R0,1
.org 0x1FE2
    ST [0xF202],R0 ; audio_irq.asm:990      ST [0xF202],R0
.org 0x1FE6
    LDI R0,0x02 ; audio_irq.asm:991      LDI R0,2
.org 0x1FE9
    ST [0x8015],R0 ; audio_irq.asm:992      ST [c_6972715F6761746531],R0
.org 0x1FED
    LDI R0,0x35 ; audio_irq.asm:993      LDI R0,53
.org 0x1FF0
    ST [0xF210],R0 ; audio_irq.asm:994      ST [0xF210],R0
.org 0x1FF4
    LDI R0,0x65 ; audio_irq.asm:995      LDI R0,101
.org 0x1FF7
    ST [0xF211],R0 ; audio_irq.asm:996      ST [0xF211],R0
.org 0x1FFB
    LDI R0,0x01 ; audio_irq.asm:997      LDI R0,1
.org 0x1FFE
    ST [0xF212],R0 ; audio_irq.asm:998      ST [0xF212],R0
.org 0x2002
    LDI R0,0x03 ; audio_irq.asm:999      LDI R0,3
.org 0x2005
    ST [0xF213],R0 ; audio_irq.asm:1000      ST [0xF213],R0
.org 0x2009
    RET ; audio_irq.asm:1001      RET
.org 0x200A
    LDI R1,0x20 ; audio_irq.asm:1003      LDI R1,32
.org 0x200D
    CMP R3,R1 ; audio_irq.asm:1004      CMP R3,R1
.org 0x200F
    BNE +85 ; audio_irq.asm:1005      BNE newnext32
.org 0x2011
    LDI R0,0x00 ; audio_irq.asm:1006      LDI R0,0
.org 0x2014
    ST [0xF202],R0 ; audio_irq.asm:1007      ST [0xF202],R0
.org 0x2018
    LDI R0,0x03 ; audio_irq.asm:1008      LDI R0,3
.org 0x201B
    ST [0x8014],R0 ; audio_irq.asm:1009      ST [c_6972715F6761746530],R0
.org 0x201F
    LDI R0,0x7E ; audio_irq.asm:1010      LDI R0,126
.org 0x2022
    ST [0xF210],R0 ; audio_irq.asm:1011      ST [0xF210],R0
.org 0x2026
    LDI R0,0xB1 ; audio_irq.asm:1012      LDI R0,177
.org 0x2029
    ST [0xF211],R0 ; audio_irq.asm:1013      ST [0xF211],R0
.org 0x202D
    LDI R0,0x04 ; audio_irq.asm:1014      LDI R0,4
.org 0x2030
    ST [0xF212],R0 ; audio_irq.asm:1015      ST [0xF212],R0
.org 0x2034
    LDI R0,0x03 ; audio_irq.asm:1016      LDI R0,3
.org 0x2037
    ST [0xF213],R0 ; audio_irq.asm:1017      ST [0xF213],R0
.org 0x203B
    LDI R0,0x01 ; audio_irq.asm:1018      LDI R0,1
.org 0x203E
    ST [0xF202],R0 ; audio_irq.asm:1019      ST [0xF202],R0
.org 0x2042
    LDI R0,0x02 ; audio_irq.asm:1020      LDI R0,2
.org 0x2045
    ST [0x8015],R0 ; audio_irq.asm:1021      ST [c_6972715F6761746531],R0
.org 0x2049
    LDI R0,0x9A ; audio_irq.asm:1022      LDI R0,154
.org 0x204C
    ST [0xF210],R0 ; audio_irq.asm:1023      ST [0xF210],R0
.org 0x2050
    LDI R0,0x0B ; audio_irq.asm:1024      LDI R0,11
.org 0x2053
    ST [0xF211],R0 ; audio_irq.asm:1025      ST [0xF211],R0
.org 0x2057
    LDI R0,0x01 ; audio_irq.asm:1026      LDI R0,1
.org 0x205A
    ST [0xF212],R0 ; audio_irq.asm:1027      ST [0xF212],R0
.org 0x205E
    LDI R0,0x03 ; audio_irq.asm:1028      LDI R0,3
.org 0x2061
    ST [0xF213],R0 ; audio_irq.asm:1029      ST [0xF213],R0
.org 0x2065
    RET ; audio_irq.asm:1030      RET
.org 0x2066
    LDI R1,0x21 ; audio_irq.asm:1032      LDI R1,33
.org 0x2069
    CMP R3,R1 ; audio_irq.asm:1033      CMP R3,R1
.org 0x206B
    BNE +85 ; audio_irq.asm:1034      BNE newnext33
.org 0x206D
    LDI R0,0x00 ; audio_irq.asm:1035      LDI R0,0
.org 0x2070
    ST [0xF202],R0 ; audio_irq.asm:1036      ST [0xF202],R0
.org 0x2074
    LDI R0,0x03 ; audio_irq.asm:1037      LDI R0,3
.org 0x2077
    ST [0x8014],R0 ; audio_irq.asm:1038      ST [c_6972715F6761746530],R0
.org 0x207B
    LDI R0,0xA0 ; audio_irq.asm:1039      LDI R0,160
.org 0x207E
    ST [0xF210],R0 ; audio_irq.asm:1040      ST [0xF210],R0
.org 0x2082
    LDI R0,0xB9 ; audio_irq.asm:1041      LDI R0,185
.org 0x2085
    ST [0xF211],R0 ; audio_irq.asm:1042      ST [0xF211],R0
.org 0x2089
    LDI R0,0x03 ; audio_irq.asm:1043      LDI R0,3
.org 0x208C
    ST [0xF212],R0 ; audio_irq.asm:1044      ST [0xF212],R0
.org 0x2090
    LDI R0,0x03 ; audio_irq.asm:1045      LDI R0,3
.org 0x2093
    ST [0xF213],R0 ; audio_irq.asm:1046      ST [0xF213],R0
.org 0x2097
    LDI R0,0x01 ; audio_irq.asm:1047      LDI R0,1
.org 0x209A
    ST [0xF202],R0 ; audio_irq.asm:1048      ST [0xF202],R0
.org 0x209E
    LDI R0,0x02 ; audio_irq.asm:1049      LDI R0,2
.org 0x20A1
    ST [0x8015],R0 ; audio_irq.asm:1050      ST [c_6972715F6761746531],R0
.org 0x20A5
    LDI R0,0x35 ; audio_irq.asm:1051      LDI R0,53
.org 0x20A8
    ST [0xF210],R0 ; audio_irq.asm:1052      ST [0xF210],R0
.org 0x20AC
    LDI R0,0x65 ; audio_irq.asm:1053      LDI R0,101
.org 0x20AF
    ST [0xF211],R0 ; audio_irq.asm:1054      ST [0xF211],R0
.org 0x20B3
    LDI R0,0x01 ; audio_irq.asm:1055      LDI R0,1
.org 0x20B6
    ST [0xF212],R0 ; audio_irq.asm:1056      ST [0xF212],R0
.org 0x20BA
    LDI R0,0x03 ; audio_irq.asm:1057      LDI R0,3
.org 0x20BD
    ST [0xF213],R0 ; audio_irq.asm:1058      ST [0xF213],R0
.org 0x20C1
    RET ; audio_irq.asm:1059      RET
.org 0x20C2
    LDI R1,0x22 ; audio_irq.asm:1061      LDI R1,34
.org 0x20C5
    CMP R3,R1 ; audio_irq.asm:1062      CMP R3,R1
.org 0x20C7
    BNE +85 ; audio_irq.asm:1063      BNE newnext34
.org 0x20C9
    LDI R0,0x00 ; audio_irq.asm:1064      LDI R0,0
.org 0x20CC
    ST [0xF202],R0 ; audio_irq.asm:1065      ST [0xF202],R0
.org 0x20D0
    LDI R0,0x03 ; audio_irq.asm:1066      LDI R0,3
.org 0x20D3
    ST [0x8014],R0 ; audio_irq.asm:1067      ST [c_6972715F6761746530],R0
.org 0x20D7
    LDI R0,0xE7 ; audio_irq.asm:1068      LDI R0,231
.org 0x20DA
    ST [0xF210],R0 ; audio_irq.asm:1069      ST [0xF210],R0
.org 0x20DE
    LDI R0,0x21 ; audio_irq.asm:1070      LDI R0,33
.org 0x20E1
    ST [0xF211],R0 ; audio_irq.asm:1071      ST [0xF211],R0
.org 0x20E5
    LDI R0,0x03 ; audio_irq.asm:1072      LDI R0,3
.org 0x20E8
    ST [0xF212],R0 ; audio_irq.asm:1073      ST [0xF212],R0
.org 0x20EC
    LDI R0,0x03 ; audio_irq.asm:1074      LDI R0,3
.org 0x20EF
    ST [0xF213],R0 ; audio_irq.asm:1075      ST [0xF213],R0
.org 0x20F3
    LDI R0,0x01 ; audio_irq.asm:1076      LDI R0,1
.org 0x20F6
    ST [0xF202],R0 ; audio_irq.asm:1077      ST [0xF202],R0
.org 0x20FA
    LDI R0,0x02 ; audio_irq.asm:1078      LDI R0,2
.org 0x20FD
    ST [0x8015],R0 ; audio_irq.asm:1079      ST [c_6972715F6761746531],R0
.org 0x2101
    LDI R0,0x9A ; audio_irq.asm:1080      LDI R0,154
.org 0x2104
    ST [0xF210],R0 ; audio_irq.asm:1081      ST [0xF210],R0
.org 0x2108
    LDI R0,0x0B ; audio_irq.asm:1082      LDI R0,11
.org 0x210B
    ST [0xF211],R0 ; audio_irq.asm:1083      ST [0xF211],R0
.org 0x210F
    LDI R0,0x01 ; audio_irq.asm:1084      LDI R0,1
.org 0x2112
    ST [0xF212],R0 ; audio_irq.asm:1085      ST [0xF212],R0
.org 0x2116
    LDI R0,0x03 ; audio_irq.asm:1086      LDI R0,3
.org 0x2119
    ST [0xF213],R0 ; audio_irq.asm:1087      ST [0xF213],R0
.org 0x211D
    RET ; audio_irq.asm:1088      RET
.org 0x211E
    LDI R1,0x23 ; audio_irq.asm:1090      LDI R1,35
.org 0x2121
    CMP R3,R1 ; audio_irq.asm:1091      CMP R3,R1
.org 0x2123
    BNE +85 ; audio_irq.asm:1092      BNE newnext35
.org 0x2125
    LDI R0,0x00 ; audio_irq.asm:1093      LDI R0,0
.org 0x2128
    ST [0xF202],R0 ; audio_irq.asm:1094      ST [0xF202],R0
.org 0x212C
    LDI R0,0x03 ; audio_irq.asm:1095      LDI R0,3
.org 0x212F
    ST [0x8014],R0 ; audio_irq.asm:1096      ST [c_6972715F6761746530],R0
.org 0x2133
    LDI R0,0x51 ; audio_irq.asm:1097      LDI R0,81
.org 0x2136
    ST [0xF210],R0 ; audio_irq.asm:1098      ST [0xF210],R0
.org 0x213A
    LDI R0,0xA2 ; audio_irq.asm:1099      LDI R0,162
.org 0x213D
    ST [0xF211],R0 ; audio_irq.asm:1100      ST [0xF211],R0
.org 0x2141
    LDI R0,0x02 ; audio_irq.asm:1101      LDI R0,2
.org 0x2144
    ST [0xF212],R0 ; audio_irq.asm:1102      ST [0xF212],R0
.org 0x2148
    LDI R0,0x03 ; audio_irq.asm:1103      LDI R0,3
.org 0x214B
    ST [0xF213],R0 ; audio_irq.asm:1104      ST [0xF213],R0
.org 0x214F
    LDI R0,0x01 ; audio_irq.asm:1105      LDI R0,1
.org 0x2152
    ST [0xF202],R0 ; audio_irq.asm:1106      ST [0xF202],R0
.org 0x2156
    LDI R0,0x02 ; audio_irq.asm:1107      LDI R0,2
.org 0x2159
    ST [0x8015],R0 ; audio_irq.asm:1108      ST [c_6972715F6761746531],R0
.org 0x215D
    LDI R0,0x28 ; audio_irq.asm:1109      LDI R0,40
.org 0x2160
    ST [0xF210],R0 ; audio_irq.asm:1110      ST [0xF210],R0
.org 0x2164
    LDI R0,0x51 ; audio_irq.asm:1111      LDI R0,81
.org 0x2167
    ST [0xF211],R0 ; audio_irq.asm:1112      ST [0xF211],R0
.org 0x216B
    LDI R0,0x01 ; audio_irq.asm:1113      LDI R0,1
.org 0x216E
    ST [0xF212],R0 ; audio_irq.asm:1114      ST [0xF212],R0
.org 0x2172
    LDI R0,0x03 ; audio_irq.asm:1115      LDI R0,3
.org 0x2175
    ST [0xF213],R0 ; audio_irq.asm:1116      ST [0xF213],R0
.org 0x2179
    RET ; audio_irq.asm:1117      RET
.org 0x217A
    LDI R1,0x24 ; audio_irq.asm:1119      LDI R1,36
.org 0x217D
    CMP R3,R1 ; audio_irq.asm:1120      CMP R3,R1
.org 0x217F
    BNE +85 ; audio_irq.asm:1121      BNE newnext36
.org 0x2181
    LDI R0,0x00 ; audio_irq.asm:1122      LDI R0,0
.org 0x2184
    ST [0xF202],R0 ; audio_irq.asm:1123      ST [0xF202],R0
.org 0x2188
    LDI R0,0x03 ; audio_irq.asm:1124      LDI R0,3
.org 0x218B
    ST [0x8014],R0 ; audio_irq.asm:1125      ST [c_6972715F6761746530],R0
.org 0x218F
    LDI R0,0x6A ; audio_irq.asm:1126      LDI R0,106
.org 0x2192
    ST [0xF210],R0 ; audio_irq.asm:1127      ST [0xF210],R0
.org 0x2196
    LDI R0,0xCA ; audio_irq.asm:1128      LDI R0,202
.org 0x2199
    ST [0xF211],R0 ; audio_irq.asm:1129      ST [0xF211],R0
.org 0x219D
    LDI R0,0x02 ; audio_irq.asm:1130      LDI R0,2
.org 0x21A0
    ST [0xF212],R0 ; audio_irq.asm:1131      ST [0xF212],R0
.org 0x21A4
    LDI R0,0x03 ; audio_irq.asm:1132      LDI R0,3
.org 0x21A7
    ST [0xF213],R0 ; audio_irq.asm:1133      ST [0xF213],R0
.org 0x21AB
    LDI R0,0x01 ; audio_irq.asm:1134      LDI R0,1
.org 0x21AE
    ST [0xF202],R0 ; audio_irq.asm:1135      ST [0xF202],R0
.org 0x21B2
    LDI R0,0x02 ; audio_irq.asm:1136      LDI R0,2
.org 0x21B5
    ST [0x8015],R0 ; audio_irq.asm:1137      ST [c_6972715F6761746531],R0
.org 0x21B9
    LDI R0,0x9A ; audio_irq.asm:1138      LDI R0,154
.org 0x21BC
    ST [0xF210],R0 ; audio_irq.asm:1139      ST [0xF210],R0
.org 0x21C0
    LDI R0,0xB2 ; audio_irq.asm:1140      LDI R0,178
.org 0x21C3
    ST [0xF211],R0 ; audio_irq.asm:1141      ST [0xF211],R0
.org 0x21C7
    LDI R0,0x00 ; audio_irq.asm:1142      LDI R0,0
.org 0x21CA
    ST [0xF212],R0 ; audio_irq.asm:1143      ST [0xF212],R0
.org 0x21CE
    LDI R0,0x03 ; audio_irq.asm:1144      LDI R0,3
.org 0x21D1
    ST [0xF213],R0 ; audio_irq.asm:1145      ST [0xF213],R0
.org 0x21D5
    RET ; audio_irq.asm:1146      RET
.org 0x21D6
    LDI R1,0x25 ; audio_irq.asm:1148      LDI R1,37
.org 0x21D9
    CMP R3,R1 ; audio_irq.asm:1149      CMP R3,R1
.org 0x21DB
    BNE +85 ; audio_irq.asm:1150      BNE newnext37
.org 0x21DD
    LDI R0,0x00 ; audio_irq.asm:1151      LDI R0,0
.org 0x21E0
    ST [0xF202],R0 ; audio_irq.asm:1152      ST [0xF202],R0
.org 0x21E4
    LDI R0,0x03 ; audio_irq.asm:1153      LDI R0,3
.org 0x21E7
    ST [0x8014],R0 ; audio_irq.asm:1154      ST [c_6972715F6761746530],R0
.org 0x21EB
    LDI R0,0x1A ; audio_irq.asm:1155      LDI R0,26
.org 0x21EE
    ST [0xF210],R0 ; audio_irq.asm:1156      ST [0xF210],R0
.org 0x21F2
    LDI R0,0x84 ; audio_irq.asm:1157      LDI R0,132
.org 0x21F5
    ST [0xF211],R0 ; audio_irq.asm:1158      ST [0xF211],R0
.org 0x21F9
    LDI R0,0x03 ; audio_irq.asm:1159      LDI R0,3
.org 0x21FC
    ST [0xF212],R0 ; audio_irq.asm:1160      ST [0xF212],R0
.org 0x2200
    LDI R0,0x03 ; audio_irq.asm:1161      LDI R0,3
.org 0x2203
    ST [0xF213],R0 ; audio_irq.asm:1162      ST [0xF213],R0
.org 0x2207
    LDI R0,0x01 ; audio_irq.asm:1163      LDI R0,1
.org 0x220A
    ST [0xF202],R0 ; audio_irq.asm:1164      ST [0xF202],R0
.org 0x220E
    LDI R0,0x02 ; audio_irq.asm:1165      LDI R0,2
.org 0x2211
    ST [0x8015],R0 ; audio_irq.asm:1166      ST [c_6972715F6761746531],R0
.org 0x2215
    LDI R0,0x9A ; audio_irq.asm:1167      LDI R0,154
.org 0x2218
    ST [0xF210],R0 ; audio_irq.asm:1168      ST [0xF210],R0
.org 0x221C
    LDI R0,0x0B ; audio_irq.asm:1169      LDI R0,11
.org 0x221F
    ST [0xF211],R0 ; audio_irq.asm:1170      ST [0xF211],R0
.org 0x2223
    LDI R0,0x01 ; audio_irq.asm:1171      LDI R0,1
.org 0x2226
    ST [0xF212],R0 ; audio_irq.asm:1172      ST [0xF212],R0
.org 0x222A
    LDI R0,0x03 ; audio_irq.asm:1173      LDI R0,3
.org 0x222D
    ST [0xF213],R0 ; audio_irq.asm:1174      ST [0xF213],R0
.org 0x2231
    RET ; audio_irq.asm:1175      RET
.org 0x2232
    LDI R1,0x26 ; audio_irq.asm:1177      LDI R1,38
.org 0x2235
    CMP R3,R1 ; audio_irq.asm:1178      CMP R3,R1
.org 0x2237
    BNE +85 ; audio_irq.asm:1179      BNE newnext38
.org 0x2239
    LDI R0,0x00 ; audio_irq.asm:1180      LDI R0,0
.org 0x223C
    ST [0xF202],R0 ; audio_irq.asm:1181      ST [0xF202],R0
.org 0x2240
    LDI R0,0x03 ; audio_irq.asm:1182      LDI R0,3
.org 0x2243
    ST [0x8014],R0 ; audio_irq.asm:1183      ST [c_6972715F6761746530],R0
.org 0x2247
    LDI R0,0x69 ; audio_irq.asm:1184      LDI R0,105
.org 0x224A
    ST [0xF210],R0 ; audio_irq.asm:1185      ST [0xF210],R0
.org 0x224E
    LDI R0,0x2E ; audio_irq.asm:1186      LDI R0,46
.org 0x2251
    ST [0xF211],R0 ; audio_irq.asm:1187      ST [0xF211],R0
.org 0x2255
    LDI R0,0x04 ; audio_irq.asm:1188      LDI R0,4
.org 0x2258
    ST [0xF212],R0 ; audio_irq.asm:1189      ST [0xF212],R0
.org 0x225C
    LDI R0,0x03 ; audio_irq.asm:1190      LDI R0,3
.org 0x225F
    ST [0xF213],R0 ; audio_irq.asm:1191      ST [0xF213],R0
.org 0x2263
    LDI R0,0x01 ; audio_irq.asm:1192      LDI R0,1
.org 0x2266
    ST [0xF202],R0 ; audio_irq.asm:1193      ST [0xF202],R0
.org 0x226A
    LDI R0,0x02 ; audio_irq.asm:1194      LDI R0,2
.org 0x226D
    ST [0x8015],R0 ; audio_irq.asm:1195      ST [c_6972715F6761746531],R0
.org 0x2271
    LDI R0,0x9A ; audio_irq.asm:1196      LDI R0,154
.org 0x2274
    ST [0xF210],R0 ; audio_irq.asm:1197      ST [0xF210],R0
.org 0x2278
    LDI R0,0xB2 ; audio_irq.asm:1198      LDI R0,178
.org 0x227B
    ST [0xF211],R0 ; audio_irq.asm:1199      ST [0xF211],R0
.org 0x227F
    LDI R0,0x00 ; audio_irq.asm:1200      LDI R0,0
.org 0x2282
    ST [0xF212],R0 ; audio_irq.asm:1201      ST [0xF212],R0
.org 0x2286
    LDI R0,0x03 ; audio_irq.asm:1202      LDI R0,3
.org 0x2289
    ST [0xF213],R0 ; audio_irq.asm:1203      ST [0xF213],R0
.org 0x228D
    RET ; audio_irq.asm:1204      RET
.org 0x228E
    LDI R1,0x27 ; audio_irq.asm:1206      LDI R1,39
.org 0x2291
    CMP R3,R1 ; audio_irq.asm:1207      CMP R3,R1
.org 0x2293
    BNE +85 ; audio_irq.asm:1208      BNE newnext39
.org 0x2295
    LDI R0,0x00 ; audio_irq.asm:1209      LDI R0,0
.org 0x2298
    ST [0xF202],R0 ; audio_irq.asm:1210      ST [0xF202],R0
.org 0x229C
    LDI R0,0x03 ; audio_irq.asm:1211      LDI R0,3
.org 0x229F
    ST [0x8014],R0 ; audio_irq.asm:1212      ST [c_6972715F6761746530],R0
.org 0x22A3
    LDI R0,0xD3 ; audio_irq.asm:1213      LDI R0,211
.org 0x22A6
    ST [0xF210],R0 ; audio_irq.asm:1214      ST [0xF210],R0
.org 0x22AA
    LDI R0,0x94 ; audio_irq.asm:1215      LDI R0,148
.org 0x22AD
    ST [0xF211],R0 ; audio_irq.asm:1216      ST [0xF211],R0
.org 0x22B1
    LDI R0,0x05 ; audio_irq.asm:1217      LDI R0,5
.org 0x22B4
    ST [0xF212],R0 ; audio_irq.asm:1218      ST [0xF212],R0
.org 0x22B8
    LDI R0,0x03 ; audio_irq.asm:1219      LDI R0,3
.org 0x22BB
    ST [0xF213],R0 ; audio_irq.asm:1220      ST [0xF213],R0
.org 0x22BF
    LDI R0,0x01 ; audio_irq.asm:1221      LDI R0,1
.org 0x22C2
    ST [0xF202],R0 ; audio_irq.asm:1222      ST [0xF202],R0
.org 0x22C6
    LDI R0,0x02 ; audio_irq.asm:1223      LDI R0,2
.org 0x22C9
    ST [0x8015],R0 ; audio_irq.asm:1224      ST [c_6972715F6761746531],R0
.org 0x22CD
    LDI R0,0x9A ; audio_irq.asm:1225      LDI R0,154
.org 0x22D0
    ST [0xF210],R0 ; audio_irq.asm:1226      ST [0xF210],R0
.org 0x22D4
    LDI R0,0x0B ; audio_irq.asm:1227      LDI R0,11
.org 0x22D7
    ST [0xF211],R0 ; audio_irq.asm:1228      ST [0xF211],R0
.org 0x22DB
    LDI R0,0x01 ; audio_irq.asm:1229      LDI R0,1
.org 0x22DE
    ST [0xF212],R0 ; audio_irq.asm:1230      ST [0xF212],R0
.org 0x22E2
    LDI R0,0x03 ; audio_irq.asm:1231      LDI R0,3
.org 0x22E5
    ST [0xF213],R0 ; audio_irq.asm:1232      ST [0xF213],R0
.org 0x22E9
    RET ; audio_irq.asm:1233      RET
.org 0x22EA
    LDI R1,0x28 ; audio_irq.asm:1235      LDI R1,40
.org 0x22ED
    CMP R3,R1 ; audio_irq.asm:1236      CMP R3,R1
.org 0x22EF
    BNE +85 ; audio_irq.asm:1237      BNE newnext40
.org 0x22F1
    LDI R0,0x00 ; audio_irq.asm:1238      LDI R0,0
.org 0x22F4
    ST [0xF202],R0 ; audio_irq.asm:1239      ST [0xF202],R0
.org 0x22F8
    LDI R0,0x03 ; audio_irq.asm:1240      LDI R0,3
.org 0x22FB
    ST [0x8014],R0 ; audio_irq.asm:1241      ST [c_6972715F6761746530],R0
.org 0x22FF
    LDI R0,0xA1 ; audio_irq.asm:1242      LDI R0,161
.org 0x2302
    ST [0xF210],R0 ; audio_irq.asm:1243      ST [0xF210],R0
.org 0x2306
    LDI R0,0x44 ; audio_irq.asm:1244      LDI R0,68
.org 0x2309
    ST [0xF211],R0 ; audio_irq.asm:1245      ST [0xF211],R0
.org 0x230D
    LDI R0,0x05 ; audio_irq.asm:1246      LDI R0,5
.org 0x2310
    ST [0xF212],R0 ; audio_irq.asm:1247      ST [0xF212],R0
.org 0x2314
    LDI R0,0x03 ; audio_irq.asm:1248      LDI R0,3
.org 0x2317
    ST [0xF213],R0 ; audio_irq.asm:1249      ST [0xF213],R0
.org 0x231B
    LDI R0,0x01 ; audio_irq.asm:1250      LDI R0,1
.org 0x231E
    ST [0xF202],R0 ; audio_irq.asm:1251      ST [0xF202],R0
.org 0x2322
    LDI R0,0x02 ; audio_irq.asm:1252      LDI R0,2
.org 0x2325
    ST [0x8015],R0 ; audio_irq.asm:1253      ST [c_6972715F6761746531],R0
.org 0x2329
    LDI R0,0x9A ; audio_irq.asm:1254      LDI R0,154
.org 0x232C
    ST [0xF210],R0 ; audio_irq.asm:1255      ST [0xF210],R0
.org 0x2330
    LDI R0,0xB2 ; audio_irq.asm:1256      LDI R0,178
.org 0x2333
    ST [0xF211],R0 ; audio_irq.asm:1257      ST [0xF211],R0
.org 0x2337
    LDI R0,0x00 ; audio_irq.asm:1258      LDI R0,0
.org 0x233A
    ST [0xF212],R0 ; audio_irq.asm:1259      ST [0xF212],R0
.org 0x233E
    LDI R0,0x03 ; audio_irq.asm:1260      LDI R0,3
.org 0x2341
    ST [0xF213],R0 ; audio_irq.asm:1261      ST [0xF213],R0
.org 0x2345
    RET ; audio_irq.asm:1262      RET
.org 0x2346
    LDI R1,0x29 ; audio_irq.asm:1264      LDI R1,41
.org 0x2349
    CMP R3,R1 ; audio_irq.asm:1265      CMP R3,R1
.org 0x234B
    BNE +85 ; audio_irq.asm:1266      BNE newnext41
.org 0x234D
    LDI R0,0x00 ; audio_irq.asm:1267      LDI R0,0
.org 0x2350
    ST [0xF202],R0 ; audio_irq.asm:1268      ST [0xF202],R0
.org 0x2354
    LDI R0,0x03 ; audio_irq.asm:1269      LDI R0,3
.org 0x2357
    ST [0x8014],R0 ; audio_irq.asm:1270      ST [c_6972715F6761746530],R0
.org 0x235B
    LDI R0,0x69 ; audio_irq.asm:1271      LDI R0,105
.org 0x235E
    ST [0xF210],R0 ; audio_irq.asm:1272      ST [0xF210],R0
.org 0x2362
    LDI R0,0x2E ; audio_irq.asm:1273      LDI R0,46
.org 0x2365
    ST [0xF211],R0 ; audio_irq.asm:1274      ST [0xF211],R0
.org 0x2369
    LDI R0,0x04 ; audio_irq.asm:1275      LDI R0,4
.org 0x236C
    ST [0xF212],R0 ; audio_irq.asm:1276      ST [0xF212],R0
.org 0x2370
    LDI R0,0x03 ; audio_irq.asm:1277      LDI R0,3
.org 0x2373
    ST [0xF213],R0 ; audio_irq.asm:1278      ST [0xF213],R0
.org 0x2377
    LDI R0,0x01 ; audio_irq.asm:1279      LDI R0,1
.org 0x237A
    ST [0xF202],R0 ; audio_irq.asm:1280      ST [0xF202],R0
.org 0x237E
    LDI R0,0x02 ; audio_irq.asm:1281      LDI R0,2
.org 0x2381
    ST [0x8015],R0 ; audio_irq.asm:1282      ST [c_6972715F6761746531],R0
.org 0x2385
    LDI R0,0x9A ; audio_irq.asm:1283      LDI R0,154
.org 0x2388
    ST [0xF210],R0 ; audio_irq.asm:1284      ST [0xF210],R0
.org 0x238C
    LDI R0,0x0B ; audio_irq.asm:1285      LDI R0,11
.org 0x238F
    ST [0xF211],R0 ; audio_irq.asm:1286      ST [0xF211],R0
.org 0x2393
    LDI R0,0x01 ; audio_irq.asm:1287      LDI R0,1
.org 0x2396
    ST [0xF212],R0 ; audio_irq.asm:1288      ST [0xF212],R0
.org 0x239A
    LDI R0,0x03 ; audio_irq.asm:1289      LDI R0,3
.org 0x239D
    ST [0xF213],R0 ; audio_irq.asm:1290      ST [0xF213],R0
.org 0x23A1
    RET ; audio_irq.asm:1291      RET
.org 0x23A2
    LDI R1,0x2A ; audio_irq.asm:1293      LDI R1,42
.org 0x23A5
    CMP R3,R1 ; audio_irq.asm:1294      CMP R3,R1
.org 0x23A7
    BNE +85 ; audio_irq.asm:1295      BNE newnext42
.org 0x23A9
    LDI R0,0x00 ; audio_irq.asm:1296      LDI R0,0
.org 0x23AC
    ST [0xF202],R0 ; audio_irq.asm:1297      ST [0xF202],R0
.org 0x23B0
    LDI R0,0x03 ; audio_irq.asm:1298      LDI R0,3
.org 0x23B3
    ST [0x8014],R0 ; audio_irq.asm:1299      ST [c_6972715F6761746530],R0
.org 0x23B7
    LDI R0,0x7E ; audio_irq.asm:1300      LDI R0,126
.org 0x23BA
    ST [0xF210],R0 ; audio_irq.asm:1301      ST [0xF210],R0
.org 0x23BE
    LDI R0,0xB1 ; audio_irq.asm:1302      LDI R0,177
.org 0x23C1
    ST [0xF211],R0 ; audio_irq.asm:1303      ST [0xF211],R0
.org 0x23C5
    LDI R0,0x04 ; audio_irq.asm:1304      LDI R0,4
.org 0x23C8
    ST [0xF212],R0 ; audio_irq.asm:1305      ST [0xF212],R0
.org 0x23CC
    LDI R0,0x03 ; audio_irq.asm:1306      LDI R0,3
.org 0x23CF
    ST [0xF213],R0 ; audio_irq.asm:1307      ST [0xF213],R0
.org 0x23D3
    LDI R0,0x01 ; audio_irq.asm:1308      LDI R0,1
.org 0x23D6
    ST [0xF202],R0 ; audio_irq.asm:1309      ST [0xF202],R0
.org 0x23DA
    LDI R0,0x02 ; audio_irq.asm:1310      LDI R0,2
.org 0x23DD
    ST [0x8015],R0 ; audio_irq.asm:1311      ST [c_6972715F6761746531],R0
.org 0x23E1
    LDI R0,0x68 ; audio_irq.asm:1312      LDI R0,104
.org 0x23E4
    ST [0xF210],R0 ; audio_irq.asm:1313      ST [0xF210],R0
.org 0x23E8
    LDI R0,0xEE ; audio_irq.asm:1314      LDI R0,238
.org 0x23EB
    ST [0xF211],R0 ; audio_irq.asm:1315      ST [0xF211],R0
.org 0x23EF
    LDI R0,0x00 ; audio_irq.asm:1316      LDI R0,0
.org 0x23F2
    ST [0xF212],R0 ; audio_irq.asm:1317      ST [0xF212],R0
.org 0x23F6
    LDI R0,0x03 ; audio_irq.asm:1318      LDI R0,3
.org 0x23F9
    ST [0xF213],R0 ; audio_irq.asm:1319      ST [0xF213],R0
.org 0x23FD
    RET ; audio_irq.asm:1320      RET
.org 0x23FE
    LDI R1,0x2B ; audio_irq.asm:1322      LDI R1,43
.org 0x2401
    CMP R3,R1 ; audio_irq.asm:1323      CMP R3,R1
.org 0x2403
    BNE +85 ; audio_irq.asm:1324      BNE newnext43
.org 0x2405
    LDI R0,0x00 ; audio_irq.asm:1325      LDI R0,0
.org 0x2408
    ST [0xF202],R0 ; audio_irq.asm:1326      ST [0xF202],R0
.org 0x240C
    LDI R0,0x03 ; audio_irq.asm:1327      LDI R0,3
.org 0x240F
    ST [0x8014],R0 ; audio_irq.asm:1328      ST [c_6972715F6761746530],R0
.org 0x2413
    LDI R0,0x69 ; audio_irq.asm:1329      LDI R0,105
.org 0x2416
    ST [0xF210],R0 ; audio_irq.asm:1330      ST [0xF210],R0
.org 0x241A
    LDI R0,0x2E ; audio_irq.asm:1331      LDI R0,46
.org 0x241D
    ST [0xF211],R0 ; audio_irq.asm:1332      ST [0xF211],R0
.org 0x2421
    LDI R0,0x04 ; audio_irq.asm:1333      LDI R0,4
.org 0x2424
    ST [0xF212],R0 ; audio_irq.asm:1334      ST [0xF212],R0
.org 0x2428
    LDI R0,0x03 ; audio_irq.asm:1335      LDI R0,3
.org 0x242B
    ST [0xF213],R0 ; audio_irq.asm:1336      ST [0xF213],R0
.org 0x242F
    LDI R0,0x01 ; audio_irq.asm:1337      LDI R0,1
.org 0x2432
    ST [0xF202],R0 ; audio_irq.asm:1338      ST [0xF202],R0
.org 0x2436
    LDI R0,0x02 ; audio_irq.asm:1339      LDI R0,2
.org 0x2439
    ST [0x8015],R0 ; audio_irq.asm:1340      ST [c_6972715F6761746531],R0
.org 0x243D
    LDI R0,0x35 ; audio_irq.asm:1341      LDI R0,53
.org 0x2440
    ST [0xF210],R0 ; audio_irq.asm:1342      ST [0xF210],R0
.org 0x2444
    LDI R0,0x65 ; audio_irq.asm:1343      LDI R0,101
.org 0x2447
    ST [0xF211],R0 ; audio_irq.asm:1344      ST [0xF211],R0
.org 0x244B
    LDI R0,0x01 ; audio_irq.asm:1345      LDI R0,1
.org 0x244E
    ST [0xF212],R0 ; audio_irq.asm:1346      ST [0xF212],R0
.org 0x2452
    LDI R0,0x03 ; audio_irq.asm:1347      LDI R0,3
.org 0x2455
    ST [0xF213],R0 ; audio_irq.asm:1348      ST [0xF213],R0
.org 0x2459
    RET ; audio_irq.asm:1349      RET
.org 0x245A
    LDI R1,0x2C ; audio_irq.asm:1351      LDI R1,44
.org 0x245D
    CMP R3,R1 ; audio_irq.asm:1352      CMP R3,R1
.org 0x245F
    BNE +85 ; audio_irq.asm:1353      BNE newnext44
.org 0x2461
    LDI R0,0x00 ; audio_irq.asm:1354      LDI R0,0
.org 0x2464
    ST [0xF202],R0 ; audio_irq.asm:1355      ST [0xF202],R0
.org 0x2468
    LDI R0,0x03 ; audio_irq.asm:1356      LDI R0,3
.org 0x246B
    ST [0x8014],R0 ; audio_irq.asm:1357      ST [c_6972715F6761746530],R0
.org 0x246F
    LDI R0,0xA0 ; audio_irq.asm:1358      LDI R0,160
.org 0x2472
    ST [0xF210],R0 ; audio_irq.asm:1359      ST [0xF210],R0
.org 0x2476
    LDI R0,0xB9 ; audio_irq.asm:1360      LDI R0,185
.org 0x2479
    ST [0xF211],R0 ; audio_irq.asm:1361      ST [0xF211],R0
.org 0x247D
    LDI R0,0x03 ; audio_irq.asm:1362      LDI R0,3
.org 0x2480
    ST [0xF212],R0 ; audio_irq.asm:1363      ST [0xF212],R0
.org 0x2484
    LDI R0,0x03 ; audio_irq.asm:1364      LDI R0,3
.org 0x2487
    ST [0xF213],R0 ; audio_irq.asm:1365      ST [0xF213],R0
.org 0x248B
    LDI R0,0x01 ; audio_irq.asm:1366      LDI R0,1
.org 0x248E
    ST [0xF202],R0 ; audio_irq.asm:1367      ST [0xF202],R0
.org 0x2492
    LDI R0,0x02 ; audio_irq.asm:1368      LDI R0,2
.org 0x2495
    ST [0x8015],R0 ; audio_irq.asm:1369      ST [c_6972715F6761746531],R0
.org 0x2499
    LDI R0,0x68 ; audio_irq.asm:1370      LDI R0,104
.org 0x249C
    ST [0xF210],R0 ; audio_irq.asm:1371      ST [0xF210],R0
.org 0x24A0
    LDI R0,0xEE ; audio_irq.asm:1372      LDI R0,238
.org 0x24A3
    ST [0xF211],R0 ; audio_irq.asm:1373      ST [0xF211],R0
.org 0x24A7
    LDI R0,0x00 ; audio_irq.asm:1374      LDI R0,0
.org 0x24AA
    ST [0xF212],R0 ; audio_irq.asm:1375      ST [0xF212],R0
.org 0x24AE
    LDI R0,0x03 ; audio_irq.asm:1376      LDI R0,3
.org 0x24B1
    ST [0xF213],R0 ; audio_irq.asm:1377      ST [0xF213],R0
.org 0x24B5
    RET ; audio_irq.asm:1378      RET
.org 0x24B6
    LDI R1,0x2D ; audio_irq.asm:1380      LDI R1,45
.org 0x24B9
    CMP R3,R1 ; audio_irq.asm:1381      CMP R3,R1
.org 0x24BB
    BNE +85 ; audio_irq.asm:1382      BNE newnext45
.org 0x24BD
    LDI R0,0x00 ; audio_irq.asm:1383      LDI R0,0
.org 0x24C0
    ST [0xF202],R0 ; audio_irq.asm:1384      ST [0xF202],R0
.org 0x24C4
    LDI R0,0x03 ; audio_irq.asm:1385      LDI R0,3
.org 0x24C7
    ST [0x8014],R0 ; audio_irq.asm:1386      ST [c_6972715F6761746530],R0
.org 0x24CB
    LDI R0,0x1A ; audio_irq.asm:1387      LDI R0,26
.org 0x24CE
    ST [0xF210],R0 ; audio_irq.asm:1388      ST [0xF210],R0
.org 0x24D2
    LDI R0,0x84 ; audio_irq.asm:1389      LDI R0,132
.org 0x24D5
    ST [0xF211],R0 ; audio_irq.asm:1390      ST [0xF211],R0
.org 0x24D9
    LDI R0,0x03 ; audio_irq.asm:1391      LDI R0,3
.org 0x24DC
    ST [0xF212],R0 ; audio_irq.asm:1392      ST [0xF212],R0
.org 0x24E0
    LDI R0,0x03 ; audio_irq.asm:1393      LDI R0,3
.org 0x24E3
    ST [0xF213],R0 ; audio_irq.asm:1394      ST [0xF213],R0
.org 0x24E7
    LDI R0,0x01 ; audio_irq.asm:1395      LDI R0,1
.org 0x24EA
    ST [0xF202],R0 ; audio_irq.asm:1396      ST [0xF202],R0
.org 0x24EE
    LDI R0,0x02 ; audio_irq.asm:1397      LDI R0,2
.org 0x24F1
    ST [0x8015],R0 ; audio_irq.asm:1398      ST [c_6972715F6761746531],R0
.org 0x24F5
    LDI R0,0x35 ; audio_irq.asm:1399      LDI R0,53
.org 0x24F8
    ST [0xF210],R0 ; audio_irq.asm:1400      ST [0xF210],R0
.org 0x24FC
    LDI R0,0x65 ; audio_irq.asm:1401      LDI R0,101
.org 0x24FF
    ST [0xF211],R0 ; audio_irq.asm:1402      ST [0xF211],R0
.org 0x2503
    LDI R0,0x01 ; audio_irq.asm:1403      LDI R0,1
.org 0x2506
    ST [0xF212],R0 ; audio_irq.asm:1404      ST [0xF212],R0
.org 0x250A
    LDI R0,0x03 ; audio_irq.asm:1405      LDI R0,3
.org 0x250D
    ST [0xF213],R0 ; audio_irq.asm:1406      ST [0xF213],R0
.org 0x2511
    RET ; audio_irq.asm:1407      RET
.org 0x2512
    LDI R1,0x2E ; audio_irq.asm:1409      LDI R1,46
.org 0x2515
    CMP R3,R1 ; audio_irq.asm:1410      CMP R3,R1
.org 0x2517
    BNE +85 ; audio_irq.asm:1411      BNE newnext46
.org 0x2519
    LDI R0,0x00 ; audio_irq.asm:1412      LDI R0,0
.org 0x251C
    ST [0xF202],R0 ; audio_irq.asm:1413      ST [0xF202],R0
.org 0x2520
    LDI R0,0x03 ; audio_irq.asm:1414      LDI R0,3
.org 0x2523
    ST [0x8014],R0 ; audio_irq.asm:1415      ST [c_6972715F6761746530],R0
.org 0x2527
    LDI R0,0xE7 ; audio_irq.asm:1416      LDI R0,231
.org 0x252A
    ST [0xF210],R0 ; audio_irq.asm:1417      ST [0xF210],R0
.org 0x252E
    LDI R0,0x21 ; audio_irq.asm:1418      LDI R0,33
.org 0x2531
    ST [0xF211],R0 ; audio_irq.asm:1419      ST [0xF211],R0
.org 0x2535
    LDI R0,0x03 ; audio_irq.asm:1420      LDI R0,3
.org 0x2538
    ST [0xF212],R0 ; audio_irq.asm:1421      ST [0xF212],R0
.org 0x253C
    LDI R0,0x03 ; audio_irq.asm:1422      LDI R0,3
.org 0x253F
    ST [0xF213],R0 ; audio_irq.asm:1423      ST [0xF213],R0
.org 0x2543
    LDI R0,0x01 ; audio_irq.asm:1424      LDI R0,1
.org 0x2546
    ST [0xF202],R0 ; audio_irq.asm:1425      ST [0xF202],R0
.org 0x254A
    LDI R0,0x02 ; audio_irq.asm:1426      LDI R0,2
.org 0x254D
    ST [0x8015],R0 ; audio_irq.asm:1427      ST [c_6972715F6761746531],R0
.org 0x2551
    LDI R0,0x68 ; audio_irq.asm:1428      LDI R0,104
.org 0x2554
    ST [0xF210],R0 ; audio_irq.asm:1429      ST [0xF210],R0
.org 0x2558
    LDI R0,0xEE ; audio_irq.asm:1430      LDI R0,238
.org 0x255B
    ST [0xF211],R0 ; audio_irq.asm:1431      ST [0xF211],R0
.org 0x255F
    LDI R0,0x00 ; audio_irq.asm:1432      LDI R0,0
.org 0x2562
    ST [0xF212],R0 ; audio_irq.asm:1433      ST [0xF212],R0
.org 0x2566
    LDI R0,0x03 ; audio_irq.asm:1434      LDI R0,3
.org 0x2569
    ST [0xF213],R0 ; audio_irq.asm:1435      ST [0xF213],R0
.org 0x256D
    RET ; audio_irq.asm:1436      RET
.org 0x256E
    LDI R1,0x2F ; audio_irq.asm:1438      LDI R1,47
.org 0x2571
    CMP R3,R1 ; audio_irq.asm:1439      CMP R3,R1
.org 0x2573
    BNE +43 ; audio_irq.asm:1440      BNE newnext47
.org 0x2575
    LDI R0,0x01 ; audio_irq.asm:1441      LDI R0,1
.org 0x2578
    ST [0xF202],R0 ; audio_irq.asm:1442      ST [0xF202],R0
.org 0x257C
    LDI R0,0x02 ; audio_irq.asm:1443      LDI R0,2
.org 0x257F
    ST [0x8015],R0 ; audio_irq.asm:1444      ST [c_6972715F6761746531],R0
.org 0x2583
    LDI R0,0x28 ; audio_irq.asm:1445      LDI R0,40
.org 0x2586
    ST [0xF210],R0 ; audio_irq.asm:1446      ST [0xF210],R0
.org 0x258A
    LDI R0,0x51 ; audio_irq.asm:1447      LDI R0,81
.org 0x258D
    ST [0xF211],R0 ; audio_irq.asm:1448      ST [0xF211],R0
.org 0x2591
    LDI R0,0x01 ; audio_irq.asm:1449      LDI R0,1
.org 0x2594
    ST [0xF212],R0 ; audio_irq.asm:1450      ST [0xF212],R0
.org 0x2598
    LDI R0,0x03 ; audio_irq.asm:1451      LDI R0,3
.org 0x259B
    ST [0xF213],R0 ; audio_irq.asm:1452      ST [0xF213],R0
.org 0x259F
    RET ; audio_irq.asm:1453      RET
.org 0x25A0
    LDI R1,0x30 ; audio_irq.asm:1455      LDI R1,48
.org 0x25A3
    CMP R3,R1 ; audio_irq.asm:1456      CMP R3,R1
.org 0x25A5
    BNE +85 ; audio_irq.asm:1457      BNE newnext48
.org 0x25A7
    LDI R0,0x00 ; audio_irq.asm:1458      LDI R0,0
.org 0x25AA
    ST [0xF202],R0 ; audio_irq.asm:1459      ST [0xF202],R0
.org 0x25AE
    LDI R0,0x03 ; audio_irq.asm:1460      LDI R0,3
.org 0x25B1
    ST [0x8014],R0 ; audio_irq.asm:1461      ST [c_6972715F6761746530],R0
.org 0x25B5
    LDI R0,0x69 ; audio_irq.asm:1462      LDI R0,105
.org 0x25B8
    ST [0xF210],R0 ; audio_irq.asm:1463      ST [0xF210],R0
.org 0x25BC
    LDI R0,0x2E ; audio_irq.asm:1464      LDI R0,46
.org 0x25BF
    ST [0xF211],R0 ; audio_irq.asm:1465      ST [0xF211],R0
.org 0x25C3
    LDI R0,0x04 ; audio_irq.asm:1466      LDI R0,4
.org 0x25C6
    ST [0xF212],R0 ; audio_irq.asm:1467      ST [0xF212],R0
.org 0x25CA
    LDI R0,0x03 ; audio_irq.asm:1468      LDI R0,3
.org 0x25CD
    ST [0xF213],R0 ; audio_irq.asm:1469      ST [0xF213],R0
.org 0x25D1
    LDI R0,0x01 ; audio_irq.asm:1470      LDI R0,1
.org 0x25D4
    ST [0xF202],R0 ; audio_irq.asm:1471      ST [0xF202],R0
.org 0x25D8
    LDI R0,0x02 ; audio_irq.asm:1472      LDI R0,2
.org 0x25DB
    ST [0x8015],R0 ; audio_irq.asm:1473      ST [c_6972715F6761746531],R0
.org 0x25DF
    LDI R0,0x9A ; audio_irq.asm:1474      LDI R0,154
.org 0x25E2
    ST [0xF210],R0 ; audio_irq.asm:1475      ST [0xF210],R0
.org 0x25E6
    LDI R0,0xB2 ; audio_irq.asm:1476      LDI R0,178
.org 0x25E9
    ST [0xF211],R0 ; audio_irq.asm:1477      ST [0xF211],R0
.org 0x25ED
    LDI R0,0x00 ; audio_irq.asm:1478      LDI R0,0
.org 0x25F0
    ST [0xF212],R0 ; audio_irq.asm:1479      ST [0xF212],R0
.org 0x25F4
    LDI R0,0x03 ; audio_irq.asm:1480      LDI R0,3
.org 0x25F7
    ST [0xF213],R0 ; audio_irq.asm:1481      ST [0xF213],R0
.org 0x25FB
    RET ; audio_irq.asm:1482      RET
.org 0x25FC
    LDI R1,0x31 ; audio_irq.asm:1484      LDI R1,49
.org 0x25FF
    CMP R3,R1 ; audio_irq.asm:1485      CMP R3,R1
.org 0x2601
    BNE +85 ; audio_irq.asm:1486      BNE newnext49
.org 0x2603
    LDI R0,0x00 ; audio_irq.asm:1487      LDI R0,0
.org 0x2606
    ST [0xF202],R0 ; audio_irq.asm:1488      ST [0xF202],R0
.org 0x260A
    LDI R0,0x03 ; audio_irq.asm:1489      LDI R0,3
.org 0x260D
    ST [0x8014],R0 ; audio_irq.asm:1490      ST [c_6972715F6761746530],R0
.org 0x2611
    LDI R0,0xD3 ; audio_irq.asm:1491      LDI R0,211
.org 0x2614
    ST [0xF210],R0 ; audio_irq.asm:1492      ST [0xF210],R0
.org 0x2618
    LDI R0,0x94 ; audio_irq.asm:1493      LDI R0,148
.org 0x261B
    ST [0xF211],R0 ; audio_irq.asm:1494      ST [0xF211],R0
.org 0x261F
    LDI R0,0x05 ; audio_irq.asm:1495      LDI R0,5
.org 0x2622
    ST [0xF212],R0 ; audio_irq.asm:1496      ST [0xF212],R0
.org 0x2626
    LDI R0,0x03 ; audio_irq.asm:1497      LDI R0,3
.org 0x2629
    ST [0xF213],R0 ; audio_irq.asm:1498      ST [0xF213],R0
.org 0x262D
    LDI R0,0x01 ; audio_irq.asm:1499      LDI R0,1
.org 0x2630
    ST [0xF202],R0 ; audio_irq.asm:1500      ST [0xF202],R0
.org 0x2634
    LDI R0,0x02 ; audio_irq.asm:1501      LDI R0,2
.org 0x2637
    ST [0x8015],R0 ; audio_irq.asm:1502      ST [c_6972715F6761746531],R0
.org 0x263B
    LDI R0,0x9A ; audio_irq.asm:1503      LDI R0,154
.org 0x263E
    ST [0xF210],R0 ; audio_irq.asm:1504      ST [0xF210],R0
.org 0x2642
    LDI R0,0x0B ; audio_irq.asm:1505      LDI R0,11
.org 0x2645
    ST [0xF211],R0 ; audio_irq.asm:1506      ST [0xF211],R0
.org 0x2649
    LDI R0,0x01 ; audio_irq.asm:1507      LDI R0,1
.org 0x264C
    ST [0xF212],R0 ; audio_irq.asm:1508      ST [0xF212],R0
.org 0x2650
    LDI R0,0x03 ; audio_irq.asm:1509      LDI R0,3
.org 0x2653
    ST [0xF213],R0 ; audio_irq.asm:1510      ST [0xF213],R0
.org 0x2657
    RET ; audio_irq.asm:1511      RET
.org 0x2658
    LDI R1,0x32 ; audio_irq.asm:1513      LDI R1,50
.org 0x265B
    CMP R3,R1 ; audio_irq.asm:1514      CMP R3,R1
.org 0x265D
    BNE +85 ; audio_irq.asm:1515      BNE newnext50
.org 0x265F
    LDI R0,0x00 ; audio_irq.asm:1516      LDI R0,0
.org 0x2662
    ST [0xF202],R0 ; audio_irq.asm:1517      ST [0xF202],R0
.org 0x2666
    LDI R0,0x03 ; audio_irq.asm:1518      LDI R0,3
.org 0x2669
    ST [0x8014],R0 ; audio_irq.asm:1519      ST [c_6972715F6761746530],R0
.org 0x266D
    LDI R0,0x35 ; audio_irq.asm:1520      LDI R0,53
.org 0x2670
    ST [0xF210],R0 ; audio_irq.asm:1521      ST [0xF210],R0
.org 0x2674
    LDI R0,0x08 ; audio_irq.asm:1522      LDI R0,8
.org 0x2677
    ST [0xF211],R0 ; audio_irq.asm:1523      ST [0xF211],R0
.org 0x267B
    LDI R0,0x07 ; audio_irq.asm:1524      LDI R0,7
.org 0x267E
    ST [0xF212],R0 ; audio_irq.asm:1525      ST [0xF212],R0
.org 0x2682
    LDI R0,0x03 ; audio_irq.asm:1526      LDI R0,3
.org 0x2685
    ST [0xF213],R0 ; audio_irq.asm:1527      ST [0xF213],R0
.org 0x2689
    LDI R0,0x01 ; audio_irq.asm:1528      LDI R0,1
.org 0x268C
    ST [0xF202],R0 ; audio_irq.asm:1529      ST [0xF202],R0
.org 0x2690
    LDI R0,0x02 ; audio_irq.asm:1530      LDI R0,2
.org 0x2693
    ST [0x8015],R0 ; audio_irq.asm:1531      ST [c_6972715F6761746531],R0
.org 0x2697
    LDI R0,0x9A ; audio_irq.asm:1532      LDI R0,154
.org 0x269A
    ST [0xF210],R0 ; audio_irq.asm:1533      ST [0xF210],R0
.org 0x269E
    LDI R0,0xB2 ; audio_irq.asm:1534      LDI R0,178
.org 0x26A1
    ST [0xF211],R0 ; audio_irq.asm:1535      ST [0xF211],R0
.org 0x26A5
    LDI R0,0x00 ; audio_irq.asm:1536      LDI R0,0
.org 0x26A8
    ST [0xF212],R0 ; audio_irq.asm:1537      ST [0xF212],R0
.org 0x26AC
    LDI R0,0x03 ; audio_irq.asm:1538      LDI R0,3
.org 0x26AF
    ST [0xF213],R0 ; audio_irq.asm:1539      ST [0xF213],R0
.org 0x26B3
    RET ; audio_irq.asm:1540      RET
.org 0x26B4
    LDI R1,0x33 ; audio_irq.asm:1542      LDI R1,51
.org 0x26B7
    CMP R3,R1 ; audio_irq.asm:1543      CMP R3,R1
.org 0x26B9
    BNE +85 ; audio_irq.asm:1544      BNE newnext51
.org 0x26BB
    LDI R0,0x00 ; audio_irq.asm:1545      LDI R0,0
.org 0x26BE
    ST [0xF202],R0 ; audio_irq.asm:1546      ST [0xF202],R0
.org 0x26C2
    LDI R0,0x03 ; audio_irq.asm:1547      LDI R0,3
.org 0x26C5
    ST [0x8014],R0 ; audio_irq.asm:1548      ST [c_6972715F6761746530],R0
.org 0x26C9
    LDI R0,0xCD ; audio_irq.asm:1549      LDI R0,205
.org 0x26CC
    ST [0xF210],R0 ; audio_irq.asm:1550      ST [0xF210],R0
.org 0x26D0
    LDI R0,0x43 ; audio_irq.asm:1551      LDI R0,67
.org 0x26D3
    ST [0xF211],R0 ; audio_irq.asm:1552      ST [0xF211],R0
.org 0x26D7
    LDI R0,0x06 ; audio_irq.asm:1553      LDI R0,6
.org 0x26DA
    ST [0xF212],R0 ; audio_irq.asm:1554      ST [0xF212],R0
.org 0x26DE
    LDI R0,0x03 ; audio_irq.asm:1555      LDI R0,3
.org 0x26E1
    ST [0xF213],R0 ; audio_irq.asm:1556      ST [0xF213],R0
.org 0x26E5
    LDI R0,0x01 ; audio_irq.asm:1557      LDI R0,1
.org 0x26E8
    ST [0xF202],R0 ; audio_irq.asm:1558      ST [0xF202],R0
.org 0x26EC
    LDI R0,0x02 ; audio_irq.asm:1559      LDI R0,2
.org 0x26EF
    ST [0x8015],R0 ; audio_irq.asm:1560      ST [c_6972715F6761746531],R0
.org 0x26F3
    LDI R0,0x9A ; audio_irq.asm:1561      LDI R0,154
.org 0x26F6
    ST [0xF210],R0 ; audio_irq.asm:1562      ST [0xF210],R0
.org 0x26FA
    LDI R0,0x0B ; audio_irq.asm:1563      LDI R0,11
.org 0x26FD
    ST [0xF211],R0 ; audio_irq.asm:1564      ST [0xF211],R0
.org 0x2701
    LDI R0,0x01 ; audio_irq.asm:1565      LDI R0,1
.org 0x2704
    ST [0xF212],R0 ; audio_irq.asm:1566      ST [0xF212],R0
.org 0x2708
    LDI R0,0x03 ; audio_irq.asm:1567      LDI R0,3
.org 0x270B
    ST [0xF213],R0 ; audio_irq.asm:1568      ST [0xF213],R0
.org 0x270F
    RET ; audio_irq.asm:1569      RET
.org 0x2710
    LDI R1,0x34 ; audio_irq.asm:1571      LDI R1,52
.org 0x2713
    CMP R3,R1 ; audio_irq.asm:1572      CMP R3,R1
.org 0x2715
    BNE +85 ; audio_irq.asm:1573      BNE newnext52
.org 0x2717
    LDI R0,0x00 ; audio_irq.asm:1574      LDI R0,0
.org 0x271A
    ST [0xF202],R0 ; audio_irq.asm:1575      ST [0xF202],R0
.org 0x271E
    LDI R0,0x03 ; audio_irq.asm:1576      LDI R0,3
.org 0x2721
    ST [0x8014],R0 ; audio_irq.asm:1577      ST [c_6972715F6761746530],R0
.org 0x2725
    LDI R0,0xD3 ; audio_irq.asm:1578      LDI R0,211
.org 0x2728
    ST [0xF210],R0 ; audio_irq.asm:1579      ST [0xF210],R0
.org 0x272C
    LDI R0,0x94 ; audio_irq.asm:1580      LDI R0,148
.org 0x272F
    ST [0xF211],R0 ; audio_irq.asm:1581      ST [0xF211],R0
.org 0x2733
    LDI R0,0x05 ; audio_irq.asm:1582      LDI R0,5
.org 0x2736
    ST [0xF212],R0 ; audio_irq.asm:1583      ST [0xF212],R0
.org 0x273A
    LDI R0,0x03 ; audio_irq.asm:1584      LDI R0,3
.org 0x273D
    ST [0xF213],R0 ; audio_irq.asm:1585      ST [0xF213],R0
.org 0x2741
    LDI R0,0x01 ; audio_irq.asm:1586      LDI R0,1
.org 0x2744
    ST [0xF202],R0 ; audio_irq.asm:1587      ST [0xF202],R0
.org 0x2748
    LDI R0,0x02 ; audio_irq.asm:1588      LDI R0,2
.org 0x274B
    ST [0x8015],R0 ; audio_irq.asm:1589      ST [c_6972715F6761746531],R0
.org 0x274F
    LDI R0,0x9A ; audio_irq.asm:1590      LDI R0,154
.org 0x2752
    ST [0xF210],R0 ; audio_irq.asm:1591      ST [0xF210],R0
.org 0x2756
    LDI R0,0xB2 ; audio_irq.asm:1592      LDI R0,178
.org 0x2759
    ST [0xF211],R0 ; audio_irq.asm:1593      ST [0xF211],R0
.org 0x275D
    LDI R0,0x00 ; audio_irq.asm:1594      LDI R0,0
.org 0x2760
    ST [0xF212],R0 ; audio_irq.asm:1595      ST [0xF212],R0
.org 0x2764
    LDI R0,0x03 ; audio_irq.asm:1596      LDI R0,3
.org 0x2767
    ST [0xF213],R0 ; audio_irq.asm:1597      ST [0xF213],R0
.org 0x276B
    RET ; audio_irq.asm:1598      RET
.org 0x276C
    LDI R1,0x35 ; audio_irq.asm:1600      LDI R1,53
.org 0x276F
    CMP R3,R1 ; audio_irq.asm:1601      CMP R3,R1
.org 0x2771
    BNE +85 ; audio_irq.asm:1602      BNE newnext53
.org 0x2773
    LDI R0,0x00 ; audio_irq.asm:1603      LDI R0,0
.org 0x2776
    ST [0xF202],R0 ; audio_irq.asm:1604      ST [0xF202],R0
.org 0x277A
    LDI R0,0x03 ; audio_irq.asm:1605      LDI R0,3
.org 0x277D
    ST [0x8014],R0 ; audio_irq.asm:1606      ST [c_6972715F6761746530],R0
.org 0x2781
    LDI R0,0x69 ; audio_irq.asm:1607      LDI R0,105
.org 0x2784
    ST [0xF210],R0 ; audio_irq.asm:1608      ST [0xF210],R0
.org 0x2788
    LDI R0,0x2E ; audio_irq.asm:1609      LDI R0,46
.org 0x278B
    ST [0xF211],R0 ; audio_irq.asm:1610      ST [0xF211],R0
.org 0x278F
    LDI R0,0x04 ; audio_irq.asm:1611      LDI R0,4
.org 0x2792
    ST [0xF212],R0 ; audio_irq.asm:1612      ST [0xF212],R0
.org 0x2796
    LDI R0,0x03 ; audio_irq.asm:1613      LDI R0,3
.org 0x2799
    ST [0xF213],R0 ; audio_irq.asm:1614      ST [0xF213],R0
.org 0x279D
    LDI R0,0x01 ; audio_irq.asm:1615      LDI R0,1
.org 0x27A0
    ST [0xF202],R0 ; audio_irq.asm:1616      ST [0xF202],R0
.org 0x27A4
    LDI R0,0x02 ; audio_irq.asm:1617      LDI R0,2
.org 0x27A7
    ST [0x8015],R0 ; audio_irq.asm:1618      ST [c_6972715F6761746531],R0
.org 0x27AB
    LDI R0,0x9A ; audio_irq.asm:1619      LDI R0,154
.org 0x27AE
    ST [0xF210],R0 ; audio_irq.asm:1620      ST [0xF210],R0
.org 0x27B2
    LDI R0,0x0B ; audio_irq.asm:1621      LDI R0,11
.org 0x27B5
    ST [0xF211],R0 ; audio_irq.asm:1622      ST [0xF211],R0
.org 0x27B9
    LDI R0,0x01 ; audio_irq.asm:1623      LDI R0,1
.org 0x27BC
    ST [0xF212],R0 ; audio_irq.asm:1624      ST [0xF212],R0
.org 0x27C0
    LDI R0,0x03 ; audio_irq.asm:1625      LDI R0,3
.org 0x27C3
    ST [0xF213],R0 ; audio_irq.asm:1626      ST [0xF213],R0
.org 0x27C7
    RET ; audio_irq.asm:1627      RET
.org 0x27C8
    LDI R1,0x36 ; audio_irq.asm:1629      LDI R1,54
.org 0x27CB
    CMP R3,R1 ; audio_irq.asm:1630      CMP R3,R1
.org 0x27CD
    BNE +85 ; audio_irq.asm:1631      BNE newnext54
.org 0x27CF
    LDI R0,0x00 ; audio_irq.asm:1632      LDI R0,0
.org 0x27D2
    ST [0xF202],R0 ; audio_irq.asm:1633      ST [0xF202],R0
.org 0x27D6
    LDI R0,0x03 ; audio_irq.asm:1634      LDI R0,3
.org 0x27D9
    ST [0x8014],R0 ; audio_irq.asm:1635      ST [c_6972715F6761746530],R0
.org 0x27DD
    LDI R0,0xA0 ; audio_irq.asm:1636      LDI R0,160
.org 0x27E0
    ST [0xF210],R0 ; audio_irq.asm:1637      ST [0xF210],R0
.org 0x27E4
    LDI R0,0xB9 ; audio_irq.asm:1638      LDI R0,185
.org 0x27E7
    ST [0xF211],R0 ; audio_irq.asm:1639      ST [0xF211],R0
.org 0x27EB
    LDI R0,0x03 ; audio_irq.asm:1640      LDI R0,3
.org 0x27EE
    ST [0xF212],R0 ; audio_irq.asm:1641      ST [0xF212],R0
.org 0x27F2
    LDI R0,0x03 ; audio_irq.asm:1642      LDI R0,3
.org 0x27F5
    ST [0xF213],R0 ; audio_irq.asm:1643      ST [0xF213],R0
.org 0x27F9
    LDI R0,0x01 ; audio_irq.asm:1644      LDI R0,1
.org 0x27FC
    ST [0xF202],R0 ; audio_irq.asm:1645      ST [0xF202],R0
.org 0x2800
    LDI R0,0x02 ; audio_irq.asm:1646      LDI R0,2
.org 0x2803
    ST [0x8015],R0 ; audio_irq.asm:1647      ST [c_6972715F6761746531],R0
.org 0x2807
    LDI R0,0x68 ; audio_irq.asm:1648      LDI R0,104
.org 0x280A
    ST [0xF210],R0 ; audio_irq.asm:1649      ST [0xF210],R0
.org 0x280E
    LDI R0,0xEE ; audio_irq.asm:1650      LDI R0,238
.org 0x2811
    ST [0xF211],R0 ; audio_irq.asm:1651      ST [0xF211],R0
.org 0x2815
    LDI R0,0x00 ; audio_irq.asm:1652      LDI R0,0
.org 0x2818
    ST [0xF212],R0 ; audio_irq.asm:1653      ST [0xF212],R0
.org 0x281C
    LDI R0,0x03 ; audio_irq.asm:1654      LDI R0,3
.org 0x281F
    ST [0xF213],R0 ; audio_irq.asm:1655      ST [0xF213],R0
.org 0x2823
    RET ; audio_irq.asm:1656      RET
.org 0x2824
    LDI R1,0x37 ; audio_irq.asm:1658      LDI R1,55
.org 0x2827
    CMP R3,R1 ; audio_irq.asm:1659      CMP R3,R1
.org 0x2829
    BNE +85 ; audio_irq.asm:1660      BNE newnext55
.org 0x282B
    LDI R0,0x00 ; audio_irq.asm:1661      LDI R0,0
.org 0x282E
    ST [0xF202],R0 ; audio_irq.asm:1662      ST [0xF202],R0
.org 0x2832
    LDI R0,0x03 ; audio_irq.asm:1663      LDI R0,3
.org 0x2835
    ST [0x8014],R0 ; audio_irq.asm:1664      ST [c_6972715F6761746530],R0
.org 0x2839
    LDI R0,0x7E ; audio_irq.asm:1665      LDI R0,126
.org 0x283C
    ST [0xF210],R0 ; audio_irq.asm:1666      ST [0xF210],R0
.org 0x2840
    LDI R0,0xB1 ; audio_irq.asm:1667      LDI R0,177
.org 0x2843
    ST [0xF211],R0 ; audio_irq.asm:1668      ST [0xF211],R0
.org 0x2847
    LDI R0,0x04 ; audio_irq.asm:1669      LDI R0,4
.org 0x284A
    ST [0xF212],R0 ; audio_irq.asm:1670      ST [0xF212],R0
.org 0x284E
    LDI R0,0x03 ; audio_irq.asm:1671      LDI R0,3
.org 0x2851
    ST [0xF213],R0 ; audio_irq.asm:1672      ST [0xF213],R0
.org 0x2855
    LDI R0,0x01 ; audio_irq.asm:1673      LDI R0,1
.org 0x2858
    ST [0xF202],R0 ; audio_irq.asm:1674      ST [0xF202],R0
.org 0x285C
    LDI R0,0x02 ; audio_irq.asm:1675      LDI R0,2
.org 0x285F
    ST [0x8015],R0 ; audio_irq.asm:1676      ST [c_6972715F6761746531],R0
.org 0x2863
    LDI R0,0x35 ; audio_irq.asm:1677      LDI R0,53
.org 0x2866
    ST [0xF210],R0 ; audio_irq.asm:1678      ST [0xF210],R0
.org 0x286A
    LDI R0,0x65 ; audio_irq.asm:1679      LDI R0,101
.org 0x286D
    ST [0xF211],R0 ; audio_irq.asm:1680      ST [0xF211],R0
.org 0x2871
    LDI R0,0x01 ; audio_irq.asm:1681      LDI R0,1
.org 0x2874
    ST [0xF212],R0 ; audio_irq.asm:1682      ST [0xF212],R0
.org 0x2878
    LDI R0,0x03 ; audio_irq.asm:1683      LDI R0,3
.org 0x287B
    ST [0xF213],R0 ; audio_irq.asm:1684      ST [0xF213],R0
.org 0x287F
    RET ; audio_irq.asm:1685      RET
.org 0x2880
    LDI R1,0x38 ; audio_irq.asm:1687      LDI R1,56
.org 0x2883
    CMP R3,R1 ; audio_irq.asm:1688      CMP R3,R1
.org 0x2885
    BNE +85 ; audio_irq.asm:1689      BNE newnext56
.org 0x2887
    LDI R0,0x00 ; audio_irq.asm:1690      LDI R0,0
.org 0x288A
    ST [0xF202],R0 ; audio_irq.asm:1691      ST [0xF202],R0
.org 0x288E
    LDI R0,0x03 ; audio_irq.asm:1692      LDI R0,3
.org 0x2891
    ST [0x8014],R0 ; audio_irq.asm:1693      ST [c_6972715F6761746530],R0
.org 0x2895
    LDI R0,0xCD ; audio_irq.asm:1694      LDI R0,205
.org 0x2898
    ST [0xF210],R0 ; audio_irq.asm:1695      ST [0xF210],R0
.org 0x289C
    LDI R0,0x43 ; audio_irq.asm:1696      LDI R0,67
.org 0x289F
    ST [0xF211],R0 ; audio_irq.asm:1697      ST [0xF211],R0
.org 0x28A3
    LDI R0,0x06 ; audio_irq.asm:1698      LDI R0,6
.org 0x28A6
    ST [0xF212],R0 ; audio_irq.asm:1699      ST [0xF212],R0
.org 0x28AA
    LDI R0,0x03 ; audio_irq.asm:1700      LDI R0,3
.org 0x28AD
    ST [0xF213],R0 ; audio_irq.asm:1701      ST [0xF213],R0
.org 0x28B1
    LDI R0,0x01 ; audio_irq.asm:1702      LDI R0,1
.org 0x28B4
    ST [0xF202],R0 ; audio_irq.asm:1703      ST [0xF202],R0
.org 0x28B8
    LDI R0,0x02 ; audio_irq.asm:1704      LDI R0,2
.org 0x28BB
    ST [0x8015],R0 ; audio_irq.asm:1705      ST [c_6972715F6761746531],R0
.org 0x28BF
    LDI R0,0x68 ; audio_irq.asm:1706      LDI R0,104
.org 0x28C2
    ST [0xF210],R0 ; audio_irq.asm:1707      ST [0xF210],R0
.org 0x28C6
    LDI R0,0xEE ; audio_irq.asm:1708      LDI R0,238
.org 0x28C9
    ST [0xF211],R0 ; audio_irq.asm:1709      ST [0xF211],R0
.org 0x28CD
    LDI R0,0x00 ; audio_irq.asm:1710      LDI R0,0
.org 0x28D0
    ST [0xF212],R0 ; audio_irq.asm:1711      ST [0xF212],R0
.org 0x28D4
    LDI R0,0x03 ; audio_irq.asm:1712      LDI R0,3
.org 0x28D7
    ST [0xF213],R0 ; audio_irq.asm:1713      ST [0xF213],R0
.org 0x28DB
    RET ; audio_irq.asm:1714      RET
.org 0x28DC
    LDI R1,0x39 ; audio_irq.asm:1716      LDI R1,57
.org 0x28DF
    CMP R3,R1 ; audio_irq.asm:1717      CMP R3,R1
.org 0x28E1
    BNE +85 ; audio_irq.asm:1718      BNE newnext57
.org 0x28E3
    LDI R0,0x00 ; audio_irq.asm:1719      LDI R0,0
.org 0x28E6
    ST [0xF202],R0 ; audio_irq.asm:1720      ST [0xF202],R0
.org 0x28EA
    LDI R0,0x03 ; audio_irq.asm:1721      LDI R0,3
.org 0x28ED
    ST [0x8014],R0 ; audio_irq.asm:1722      ST [c_6972715F6761746530],R0
.org 0x28F1
    LDI R0,0xD3 ; audio_irq.asm:1723      LDI R0,211
.org 0x28F4
    ST [0xF210],R0 ; audio_irq.asm:1724      ST [0xF210],R0
.org 0x28F8
    LDI R0,0x94 ; audio_irq.asm:1725      LDI R0,148
.org 0x28FB
    ST [0xF211],R0 ; audio_irq.asm:1726      ST [0xF211],R0
.org 0x28FF
    LDI R0,0x05 ; audio_irq.asm:1727      LDI R0,5
.org 0x2902
    ST [0xF212],R0 ; audio_irq.asm:1728      ST [0xF212],R0
.org 0x2906
    LDI R0,0x03 ; audio_irq.asm:1729      LDI R0,3
.org 0x2909
    ST [0xF213],R0 ; audio_irq.asm:1730      ST [0xF213],R0
.org 0x290D
    LDI R0,0x01 ; audio_irq.asm:1731      LDI R0,1
.org 0x2910
    ST [0xF202],R0 ; audio_irq.asm:1732      ST [0xF202],R0
.org 0x2914
    LDI R0,0x02 ; audio_irq.asm:1733      LDI R0,2
.org 0x2917
    ST [0x8015],R0 ; audio_irq.asm:1734      ST [c_6972715F6761746531],R0
.org 0x291B
    LDI R0,0x35 ; audio_irq.asm:1735      LDI R0,53
.org 0x291E
    ST [0xF210],R0 ; audio_irq.asm:1736      ST [0xF210],R0
.org 0x2922
    LDI R0,0x65 ; audio_irq.asm:1737      LDI R0,101
.org 0x2925
    ST [0xF211],R0 ; audio_irq.asm:1738      ST [0xF211],R0
.org 0x2929
    LDI R0,0x01 ; audio_irq.asm:1739      LDI R0,1
.org 0x292C
    ST [0xF212],R0 ; audio_irq.asm:1740      ST [0xF212],R0
.org 0x2930
    LDI R0,0x03 ; audio_irq.asm:1741      LDI R0,3
.org 0x2933
    ST [0xF213],R0 ; audio_irq.asm:1742      ST [0xF213],R0
.org 0x2937
    RET ; audio_irq.asm:1743      RET
.org 0x2938
    LDI R1,0x3A ; audio_irq.asm:1745      LDI R1,58
.org 0x293B
    CMP R3,R1 ; audio_irq.asm:1746      CMP R3,R1
.org 0x293D
    BNE +85 ; audio_irq.asm:1747      BNE newnext58
.org 0x293F
    LDI R0,0x00 ; audio_irq.asm:1748      LDI R0,0
.org 0x2942
    ST [0xF202],R0 ; audio_irq.asm:1749      ST [0xF202],R0
.org 0x2946
    LDI R0,0x03 ; audio_irq.asm:1750      LDI R0,3
.org 0x2949
    ST [0x8014],R0 ; audio_irq.asm:1751      ST [c_6972715F6761746530],R0
.org 0x294D
    LDI R0,0x7E ; audio_irq.asm:1752      LDI R0,126
.org 0x2950
    ST [0xF210],R0 ; audio_irq.asm:1753      ST [0xF210],R0
.org 0x2954
    LDI R0,0xB1 ; audio_irq.asm:1754      LDI R0,177
.org 0x2957
    ST [0xF211],R0 ; audio_irq.asm:1755      ST [0xF211],R0
.org 0x295B
    LDI R0,0x04 ; audio_irq.asm:1756      LDI R0,4
.org 0x295E
    ST [0xF212],R0 ; audio_irq.asm:1757      ST [0xF212],R0
.org 0x2962
    LDI R0,0x03 ; audio_irq.asm:1758      LDI R0,3
.org 0x2965
    ST [0xF213],R0 ; audio_irq.asm:1759      ST [0xF213],R0
.org 0x2969
    LDI R0,0x01 ; audio_irq.asm:1760      LDI R0,1
.org 0x296C
    ST [0xF202],R0 ; audio_irq.asm:1761      ST [0xF202],R0
.org 0x2970
    LDI R0,0x02 ; audio_irq.asm:1762      LDI R0,2
.org 0x2973
    ST [0x8015],R0 ; audio_irq.asm:1763      ST [c_6972715F6761746531],R0
.org 0x2977
    LDI R0,0x68 ; audio_irq.asm:1764      LDI R0,104
.org 0x297A
    ST [0xF210],R0 ; audio_irq.asm:1765      ST [0xF210],R0
.org 0x297E
    LDI R0,0xEE ; audio_irq.asm:1766      LDI R0,238
.org 0x2981
    ST [0xF211],R0 ; audio_irq.asm:1767      ST [0xF211],R0
.org 0x2985
    LDI R0,0x00 ; audio_irq.asm:1768      LDI R0,0
.org 0x2988
    ST [0xF212],R0 ; audio_irq.asm:1769      ST [0xF212],R0
.org 0x298C
    LDI R0,0x03 ; audio_irq.asm:1770      LDI R0,3
.org 0x298F
    ST [0xF213],R0 ; audio_irq.asm:1771      ST [0xF213],R0
.org 0x2993
    RET ; audio_irq.asm:1772      RET
.org 0x2994
    LDI R1,0x3B ; audio_irq.asm:1774      LDI R1,59
.org 0x2997
    CMP R3,R1 ; audio_irq.asm:1775      CMP R3,R1
.org 0x2999
    BNE +85 ; audio_irq.asm:1776      BNE newnext59
.org 0x299B
    LDI R0,0x00 ; audio_irq.asm:1777      LDI R0,0
.org 0x299E
    ST [0xF202],R0 ; audio_irq.asm:1778      ST [0xF202],R0
.org 0x29A2
    LDI R0,0x03 ; audio_irq.asm:1779      LDI R0,3
.org 0x29A5
    ST [0x8014],R0 ; audio_irq.asm:1780      ST [c_6972715F6761746530],R0
.org 0x29A9
    LDI R0,0xA0 ; audio_irq.asm:1781      LDI R0,160
.org 0x29AC
    ST [0xF210],R0 ; audio_irq.asm:1782      ST [0xF210],R0
.org 0x29B0
    LDI R0,0xB9 ; audio_irq.asm:1783      LDI R0,185
.org 0x29B3
    ST [0xF211],R0 ; audio_irq.asm:1784      ST [0xF211],R0
.org 0x29B7
    LDI R0,0x03 ; audio_irq.asm:1785      LDI R0,3
.org 0x29BA
    ST [0xF212],R0 ; audio_irq.asm:1786      ST [0xF212],R0
.org 0x29BE
    LDI R0,0x03 ; audio_irq.asm:1787      LDI R0,3
.org 0x29C1
    ST [0xF213],R0 ; audio_irq.asm:1788      ST [0xF213],R0
.org 0x29C5
    LDI R0,0x01 ; audio_irq.asm:1789      LDI R0,1
.org 0x29C8
    ST [0xF202],R0 ; audio_irq.asm:1790      ST [0xF202],R0
.org 0x29CC
    LDI R0,0x02 ; audio_irq.asm:1791      LDI R0,2
.org 0x29CF
    ST [0x8015],R0 ; audio_irq.asm:1792      ST [c_6972715F6761746531],R0
.org 0x29D3
    LDI R0,0x28 ; audio_irq.asm:1793      LDI R0,40
.org 0x29D6
    ST [0xF210],R0 ; audio_irq.asm:1794      ST [0xF210],R0
.org 0x29DA
    LDI R0,0x51 ; audio_irq.asm:1795      LDI R0,81
.org 0x29DD
    ST [0xF211],R0 ; audio_irq.asm:1796      ST [0xF211],R0
.org 0x29E1
    LDI R0,0x01 ; audio_irq.asm:1797      LDI R0,1
.org 0x29E4
    ST [0xF212],R0 ; audio_irq.asm:1798      ST [0xF212],R0
.org 0x29E8
    LDI R0,0x03 ; audio_irq.asm:1799      LDI R0,3
.org 0x29EB
    ST [0xF213],R0 ; audio_irq.asm:1800      ST [0xF213],R0
.org 0x29EF
    RET ; audio_irq.asm:1801      RET
.org 0x29F0
    RET ; audio_irq.asm:1803      RET
.org 0x29F1
    LDI R1,0x00 ; audio_irq.asm:1805      LDI R1,0
.org 0x29F4
    CMP R2,R1 ; audio_irq.asm:1806      CMP R2,R1
.org 0x29F6
    BNE +8 ; audio_irq.asm:1807      BNE note_next0
.org 0x29F8
    LDI R0,0x04 ; audio_irq.asm:1808      LDI R0,4
.org 0x29FB
    ST [0xF213],R0 ; audio_irq.asm:1809      ST [0xF213],R0
.org 0x29FF
    RET ; audio_irq.asm:1810      RET
.org 0x2A00
    LDI R1,0x01 ; audio_irq.asm:1812      LDI R1,1
.org 0x2A03
    CMP R2,R1 ; audio_irq.asm:1813      CMP R2,R1
.org 0x2A05
    BNE +29 ; audio_irq.asm:1814      BNE note_next1
.org 0x2A07
    LDI R0,0x9A ; audio_irq.asm:1815      LDI R0,154
.org 0x2A0A
    ST [0xF210],R0 ; audio_irq.asm:1816      ST [0xf210],R0
.org 0x2A0E
    LDI R0,0xB2 ; audio_irq.asm:1817      LDI R0,178
.org 0x2A11
    ST [0xF211],R0 ; audio_irq.asm:1818      ST [0xf211],R0
.org 0x2A15
    LDI R0,0x00 ; audio_irq.asm:1819      LDI R0,0
.org 0x2A18
    ST [0xF212],R0 ; audio_irq.asm:1820      ST [0xf212],R0
.org 0x2A1C
    LDI R0,0x03 ; audio_irq.asm:1821      LDI R0,3
.org 0x2A1F
    ST [0xF213],R0 ; audio_irq.asm:1822      ST [0xF213],R0
.org 0x2A23
    RET ; audio_irq.asm:1823      RET
.org 0x2A24
    LDI R1,0x02 ; audio_irq.asm:1825      LDI R1,2
.org 0x2A27
    CMP R2,R1 ; audio_irq.asm:1826      CMP R2,R1
.org 0x2A29
    BNE +29 ; audio_irq.asm:1827      BNE note_next2
.org 0x2A2B
    LDI R0,0x7A ; audio_irq.asm:1828      LDI R0,122
.org 0x2A2E
    ST [0xF210],R0 ; audio_irq.asm:1829      ST [0xf210],R0
.org 0x2A32
    LDI R0,0xC8 ; audio_irq.asm:1830      LDI R0,200
.org 0x2A35
    ST [0xF211],R0 ; audio_irq.asm:1831      ST [0xf211],R0
.org 0x2A39
    LDI R0,0x00 ; audio_irq.asm:1832      LDI R0,0
.org 0x2A3C
    ST [0xF212],R0 ; audio_irq.asm:1833      ST [0xf212],R0
.org 0x2A40
    LDI R0,0x03 ; audio_irq.asm:1834      LDI R0,3
.org 0x2A43
    ST [0xF213],R0 ; audio_irq.asm:1835      ST [0xF213],R0
.org 0x2A47
    RET ; audio_irq.asm:1836      RET
.org 0x2A48
    LDI R1,0x03 ; audio_irq.asm:1838      LDI R1,3
.org 0x2A4B
    CMP R2,R1 ; audio_irq.asm:1839      CMP R2,R1
.org 0x2A4D
    BNE +29 ; audio_irq.asm:1840      BNE note_next3
.org 0x2A4F
    LDI R0,0x07 ; audio_irq.asm:1841      LDI R0,7
.org 0x2A52
    ST [0xF210],R0 ; audio_irq.asm:1842      ST [0xf210],R0
.org 0x2A56
    LDI R0,0xE1 ; audio_irq.asm:1843      LDI R0,225
.org 0x2A59
    ST [0xF211],R0 ; audio_irq.asm:1844      ST [0xf211],R0
.org 0x2A5D
    LDI R0,0x00 ; audio_irq.asm:1845      LDI R0,0
.org 0x2A60
    ST [0xF212],R0 ; audio_irq.asm:1846      ST [0xf212],R0
.org 0x2A64
    LDI R0,0x03 ; audio_irq.asm:1847      LDI R0,3
.org 0x2A67
    ST [0xF213],R0 ; audio_irq.asm:1848      ST [0xF213],R0
.org 0x2A6B
    RET ; audio_irq.asm:1849      RET
.org 0x2A6C
    LDI R1,0x04 ; audio_irq.asm:1851      LDI R1,4
.org 0x2A6F
    CMP R2,R1 ; audio_irq.asm:1852      CMP R2,R1
.org 0x2A71
    BNE +29 ; audio_irq.asm:1853      BNE note_next4
.org 0x2A73
    LDI R0,0x9A ; audio_irq.asm:1854      LDI R0,154
.org 0x2A76
    ST [0xF210],R0 ; audio_irq.asm:1855      ST [0xf210],R0
.org 0x2A7A
    LDI R0,0x0B ; audio_irq.asm:1856      LDI R0,11
.org 0x2A7D
    ST [0xF211],R0 ; audio_irq.asm:1857      ST [0xf211],R0
.org 0x2A81
    LDI R0,0x01 ; audio_irq.asm:1858      LDI R0,1
.org 0x2A84
    ST [0xF212],R0 ; audio_irq.asm:1859      ST [0xf212],R0
.org 0x2A88
    LDI R0,0x03 ; audio_irq.asm:1860      LDI R0,3
.org 0x2A8B
    ST [0xF213],R0 ; audio_irq.asm:1861      ST [0xF213],R0
.org 0x2A8F
    RET ; audio_irq.asm:1862      RET
.org 0x2A90
    LDI R1,0x05 ; audio_irq.asm:1864      LDI R1,5
.org 0x2A93
    CMP R2,R1 ; audio_irq.asm:1865      CMP R2,R1
.org 0x2A95
    BNE +29 ; audio_irq.asm:1866      BNE note_next5
.org 0x2A97
    LDI R0,0x35 ; audio_irq.asm:1867      LDI R0,53
.org 0x2A9A
    ST [0xF210],R0 ; audio_irq.asm:1868      ST [0xf210],R0
.org 0x2A9E
    LDI R0,0x65 ; audio_irq.asm:1869      LDI R0,101
.org 0x2AA1
    ST [0xF211],R0 ; audio_irq.asm:1870      ST [0xf211],R0
.org 0x2AA5
    LDI R0,0x01 ; audio_irq.asm:1871      LDI R0,1
.org 0x2AA8
    ST [0xF212],R0 ; audio_irq.asm:1872      ST [0xf212],R0
.org 0x2AAC
    LDI R0,0x03 ; audio_irq.asm:1873      LDI R0,3
.org 0x2AAF
    ST [0xF213],R0 ; audio_irq.asm:1874      ST [0xF213],R0
.org 0x2AB3
    RET ; audio_irq.asm:1875      RET
.org 0x2AB4
    LDI R1,0x06 ; audio_irq.asm:1877      LDI R1,6
.org 0x2AB7
    CMP R2,R1 ; audio_irq.asm:1878      CMP R2,R1
.org 0x2AB9
    BNE +29 ; audio_irq.asm:1879      BNE note_next6
.org 0x2ABB
    LDI R0,0x34 ; audio_irq.asm:1880      LDI R0,52
.org 0x2ABE
    ST [0xF210],R0 ; audio_irq.asm:1881      ST [0xf210],R0
.org 0x2AC2
    LDI R0,0x17 ; audio_irq.asm:1882      LDI R0,23
.org 0x2AC5
    ST [0xF211],R0 ; audio_irq.asm:1883      ST [0xf211],R0
.org 0x2AC9
    LDI R0,0x02 ; audio_irq.asm:1884      LDI R0,2
.org 0x2ACC
    ST [0xF212],R0 ; audio_irq.asm:1885      ST [0xf212],R0
.org 0x2AD0
    LDI R0,0x03 ; audio_irq.asm:1886      LDI R0,3
.org 0x2AD3
    ST [0xF213],R0 ; audio_irq.asm:1887      ST [0xF213],R0
.org 0x2AD7
    RET ; audio_irq.asm:1888      RET
.org 0x2AD8
    LDI R1,0x07 ; audio_irq.asm:1890      LDI R1,7
.org 0x2ADB
    CMP R2,R1 ; audio_irq.asm:1891      CMP R2,R1
.org 0x2ADD
    BNE +29 ; audio_irq.asm:1892      BNE note_next7
.org 0x2ADF
    LDI R0,0x51 ; audio_irq.asm:1893      LDI R0,81
.org 0x2AE2
    ST [0xF210],R0 ; audio_irq.asm:1894      ST [0xf210],R0
.org 0x2AE6
    LDI R0,0xA2 ; audio_irq.asm:1895      LDI R0,162
.org 0x2AE9
    ST [0xF211],R0 ; audio_irq.asm:1896      ST [0xf211],R0
.org 0x2AED
    LDI R0,0x02 ; audio_irq.asm:1897      LDI R0,2
.org 0x2AF0
    ST [0xF212],R0 ; audio_irq.asm:1898      ST [0xf212],R0
.org 0x2AF4
    LDI R0,0x03 ; audio_irq.asm:1899      LDI R0,3
.org 0x2AF7
    ST [0xF213],R0 ; audio_irq.asm:1900      ST [0xF213],R0
.org 0x2AFB
    RET ; audio_irq.asm:1901      RET
.org 0x2AFC
    LDI R1,0x08 ; audio_irq.asm:1903      LDI R1,8
.org 0x2AFF
    CMP R2,R1 ; audio_irq.asm:1904      CMP R2,R1
.org 0x2B01
    BNE +29 ; audio_irq.asm:1905      BNE note_next8
.org 0x2B03
    LDI R0,0x6A ; audio_irq.asm:1906      LDI R0,106
.org 0x2B06
    ST [0xF210],R0 ; audio_irq.asm:1907      ST [0xf210],R0
.org 0x2B0A
    LDI R0,0xCA ; audio_irq.asm:1908      LDI R0,202
.org 0x2B0D
    ST [0xF211],R0 ; audio_irq.asm:1909      ST [0xf211],R0
.org 0x2B11
    LDI R0,0x02 ; audio_irq.asm:1910      LDI R0,2
.org 0x2B14
    ST [0xF212],R0 ; audio_irq.asm:1911      ST [0xf212],R0
.org 0x2B18
    LDI R0,0x03 ; audio_irq.asm:1912      LDI R0,3
.org 0x2B1B
    ST [0xF213],R0 ; audio_irq.asm:1913      ST [0xF213],R0
.org 0x2B1F
    RET ; audio_irq.asm:1914      RET
.org 0x2B20
    LDI R1,0x09 ; audio_irq.asm:1916      LDI R1,9
.org 0x2B23
    CMP R2,R1 ; audio_irq.asm:1917      CMP R2,R1
.org 0x2B25
    BNE +29 ; audio_irq.asm:1918      BNE note_next9
.org 0x2B27
    LDI R0,0xE7 ; audio_irq.asm:1919      LDI R0,231
.org 0x2B2A
    ST [0xF210],R0 ; audio_irq.asm:1920      ST [0xf210],R0
.org 0x2B2E
    LDI R0,0x21 ; audio_irq.asm:1921      LDI R0,33
.org 0x2B31
    ST [0xF211],R0 ; audio_irq.asm:1922      ST [0xf211],R0
.org 0x2B35
    LDI R0,0x03 ; audio_irq.asm:1923      LDI R0,3
.org 0x2B38
    ST [0xF212],R0 ; audio_irq.asm:1924      ST [0xf212],R0
.org 0x2B3C
    LDI R0,0x03 ; audio_irq.asm:1925      LDI R0,3
.org 0x2B3F
    ST [0xF213],R0 ; audio_irq.asm:1926      ST [0xF213],R0
.org 0x2B43
    RET ; audio_irq.asm:1927      RET
.org 0x2B44
    LDI R1,0x0A ; audio_irq.asm:1929      LDI R1,10
.org 0x2B47
    CMP R2,R1 ; audio_irq.asm:1930      CMP R2,R1
.org 0x2B49
    BNE +29 ; audio_irq.asm:1931      BNE note_next10
.org 0x2B4B
    LDI R0,0x1A ; audio_irq.asm:1932      LDI R0,26
.org 0x2B4E
    ST [0xF210],R0 ; audio_irq.asm:1933      ST [0xf210],R0
.org 0x2B52
    LDI R0,0x84 ; audio_irq.asm:1934      LDI R0,132
.org 0x2B55
    ST [0xF211],R0 ; audio_irq.asm:1935      ST [0xf211],R0
.org 0x2B59
    LDI R0,0x03 ; audio_irq.asm:1936      LDI R0,3
.org 0x2B5C
    ST [0xF212],R0 ; audio_irq.asm:1937      ST [0xf212],R0
.org 0x2B60
    LDI R0,0x03 ; audio_irq.asm:1938      LDI R0,3
.org 0x2B63
    ST [0xF213],R0 ; audio_irq.asm:1939      ST [0xF213],R0
.org 0x2B67
    RET ; audio_irq.asm:1940      RET
.org 0x2B68
    LDI R1,0x0B ; audio_irq.asm:1942      LDI R1,11
.org 0x2B6B
    CMP R2,R1 ; audio_irq.asm:1943      CMP R2,R1
.org 0x2B6D
    BNE +29 ; audio_irq.asm:1944      BNE note_next11
.org 0x2B6F
    LDI R0,0xA0 ; audio_irq.asm:1945      LDI R0,160
.org 0x2B72
    ST [0xF210],R0 ; audio_irq.asm:1946      ST [0xf210],R0
.org 0x2B76
    LDI R0,0xB9 ; audio_irq.asm:1947      LDI R0,185
.org 0x2B79
    ST [0xF211],R0 ; audio_irq.asm:1948      ST [0xf211],R0
.org 0x2B7D
    LDI R0,0x03 ; audio_irq.asm:1949      LDI R0,3
.org 0x2B80
    ST [0xF212],R0 ; audio_irq.asm:1950      ST [0xf212],R0
.org 0x2B84
    LDI R0,0x03 ; audio_irq.asm:1951      LDI R0,3
.org 0x2B87
    ST [0xF213],R0 ; audio_irq.asm:1952      ST [0xF213],R0
.org 0x2B8B
    RET ; audio_irq.asm:1953      RET
.org 0x2B8C
    LDI R1,0x0C ; audio_irq.asm:1955      LDI R1,12
.org 0x2B8F
    CMP R2,R1 ; audio_irq.asm:1956      CMP R2,R1
.org 0x2B91
    BNE +29 ; audio_irq.asm:1957      BNE note_next12
.org 0x2B93
    LDI R0,0x69 ; audio_irq.asm:1958      LDI R0,105
.org 0x2B96
    ST [0xF210],R0 ; audio_irq.asm:1959      ST [0xf210],R0
.org 0x2B9A
    LDI R0,0x2E ; audio_irq.asm:1960      LDI R0,46
.org 0x2B9D
    ST [0xF211],R0 ; audio_irq.asm:1961      ST [0xf211],R0
.org 0x2BA1
    LDI R0,0x04 ; audio_irq.asm:1962      LDI R0,4
.org 0x2BA4
    ST [0xF212],R0 ; audio_irq.asm:1963      ST [0xf212],R0
.org 0x2BA8
    LDI R0,0x03 ; audio_irq.asm:1964      LDI R0,3
.org 0x2BAB
    ST [0xF213],R0 ; audio_irq.asm:1965      ST [0xF213],R0
.org 0x2BAF
    RET ; audio_irq.asm:1966      RET
.org 0x2BB0
    LDI R1,0x0D ; audio_irq.asm:1968      LDI R1,13
.org 0x2BB3
    CMP R2,R1 ; audio_irq.asm:1969      CMP R2,R1
.org 0x2BB5
    BNE +29 ; audio_irq.asm:1970      BNE note_next13
.org 0x2BB7
    LDI R0,0x7E ; audio_irq.asm:1971      LDI R0,126
.org 0x2BBA
    ST [0xF210],R0 ; audio_irq.asm:1972      ST [0xf210],R0
.org 0x2BBE
    LDI R0,0xB1 ; audio_irq.asm:1973      LDI R0,177
.org 0x2BC1
    ST [0xF211],R0 ; audio_irq.asm:1974      ST [0xf211],R0
.org 0x2BC5
    LDI R0,0x04 ; audio_irq.asm:1975      LDI R0,4
.org 0x2BC8
    ST [0xF212],R0 ; audio_irq.asm:1976      ST [0xf212],R0
.org 0x2BCC
    LDI R0,0x03 ; audio_irq.asm:1977      LDI R0,3
.org 0x2BCF
    ST [0xF213],R0 ; audio_irq.asm:1978      ST [0xF213],R0
.org 0x2BD3
    RET ; audio_irq.asm:1979      RET
.org 0x2BD4
    LDI R1,0x0E ; audio_irq.asm:1981      LDI R1,14
.org 0x2BD7
    CMP R2,R1 ; audio_irq.asm:1982      CMP R2,R1
.org 0x2BD9
    BNE +29 ; audio_irq.asm:1983      BNE note_next14
.org 0x2BDB
    LDI R0,0xA1 ; audio_irq.asm:1984      LDI R0,161
.org 0x2BDE
    ST [0xF210],R0 ; audio_irq.asm:1985      ST [0xf210],R0
.org 0x2BE2
    LDI R0,0x44 ; audio_irq.asm:1986      LDI R0,68
.org 0x2BE5
    ST [0xF211],R0 ; audio_irq.asm:1987      ST [0xf211],R0
.org 0x2BE9
    LDI R0,0x05 ; audio_irq.asm:1988      LDI R0,5
.org 0x2BEC
    ST [0xF212],R0 ; audio_irq.asm:1989      ST [0xf212],R0
.org 0x2BF0
    LDI R0,0x03 ; audio_irq.asm:1990      LDI R0,3
.org 0x2BF3
    ST [0xF213],R0 ; audio_irq.asm:1991      ST [0xF213],R0
.org 0x2BF7
    RET ; audio_irq.asm:1992      RET
.org 0x2BF8
    LDI R1,0x0F ; audio_irq.asm:1994      LDI R1,15
.org 0x2BFB
    CMP R2,R1 ; audio_irq.asm:1995      CMP R2,R1
.org 0x2BFD
    BNE +29 ; audio_irq.asm:1996      BNE note_next15
.org 0x2BFF
    LDI R0,0xD3 ; audio_irq.asm:1997      LDI R0,211
.org 0x2C02
    ST [0xF210],R0 ; audio_irq.asm:1998      ST [0xf210],R0
.org 0x2C06
    LDI R0,0x94 ; audio_irq.asm:1999      LDI R0,148
.org 0x2C09
    ST [0xF211],R0 ; audio_irq.asm:2000      ST [0xf211],R0
.org 0x2C0D
    LDI R0,0x05 ; audio_irq.asm:2001      LDI R0,5
.org 0x2C10
    ST [0xF212],R0 ; audio_irq.asm:2002      ST [0xf212],R0
.org 0x2C14
    LDI R0,0x03 ; audio_irq.asm:2003      LDI R0,3
.org 0x2C17
    ST [0xF213],R0 ; audio_irq.asm:2004      ST [0xF213],R0
.org 0x2C1B
    RET ; audio_irq.asm:2005      RET
.org 0x2C1C
    RET ; audio_irq.asm:2007      RET
.org 0x2C1D
    LDI16 RP0,0x8027 ; font.c:9      LDI16 RP0,c_666F6E745F726F7773
.org 0x2C21
    LDI16 RP1,0x2C3D ; font.c:10      LDI16 RP1,init_0
.org 0x2C25
    LDI16 RP2,0x00FC ; font.c:11      LDI16 RP2,252
.org 0x2C29
    PUSH16 RP3 ; font.c:12      PUSH16 RP3
.org 0x2C2B
    LDX R6,[RP1] ; font.c:14      LDX R6,[RP1]
.org 0x2C2D
    STX [RP0],R6 ; font.c:15      STX [RP0],R6
.org 0x2C2F
    INC16 RP0 ; font.c:16      INC16 RP0
.org 0x2C31
    INC16 RP1 ; font.c:17      INC16 RP1
.org 0x2C33
    DEC16 RP2 ; font.c:18      DEC16 RP2
.org 0x2C35
    BNE -12 ; font.c:19      BNE L_1
.org 0x2C37
    POP16 RP3 ; font.c:20      POP16 RP3
.org 0x2C39
    RET ; font.c:21      RET
.org 0x2C3A
    HALT ; font.c:23      HALT
.org 0x2C3B
    JR -3 ; font.c:24      JR __frame_fault
.org 0x2C3D
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x2C4D
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x2C5D
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x2C6D
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x2C7D
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x2C8D
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x2C9D
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x2CAD
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x2CBD
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x2CCD
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x2CDD
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x2CED
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x2CFD
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x2D0D
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x2D1D
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x2D2D
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x2D39
    LDI16 RP0,0x8123 ; landscape.c:16      LDI16 RP0,c_6C616E6473636170655F617274
.org 0x2D3D
    LDI16 RP1,0x2F90 ; landscape.c:17      LDI16 RP1,init_0
.org 0x2D41
    LDI16 RP2,0x1056 ; landscape.c:18      LDI16 RP2,4182
.org 0x2D45
    PUSH16 RP3 ; landscape.c:19      PUSH16 RP3
.org 0x2D47
    LDX R6,[RP1] ; landscape.c:21      LDX R6,[RP1]
.org 0x2D49
    STX [RP0],R6 ; landscape.c:22      STX [RP0],R6
.org 0x2D4B
    INC16 RP0 ; landscape.c:23      INC16 RP0
.org 0x2D4D
    INC16 RP1 ; landscape.c:24      INC16 RP1
.org 0x2D4F
    DEC16 RP2 ; landscape.c:25      DEC16 RP2
.org 0x2D51
    BNE -12 ; landscape.c:26      BNE L_1
.org 0x2D53
    POP16 RP3 ; landscape.c:27      POP16 RP3
.org 0x2D55
    LDI16 RP0,0x9179 ; landscape.c:29      LDI16 RP0,c_6C616E6473636170655F6D6170
.org 0x2D59
    LDI16 RP1,0x3FE6 ; landscape.c:30      LDI16 RP1,init_1
.org 0x2D5D
    LDI16 RP2,0x04B0 ; landscape.c:31      LDI16 RP2,1200
.org 0x2D61
    PUSH16 RP3 ; landscape.c:32      PUSH16 RP3
.org 0x2D63
    LDX R6,[RP1] ; landscape.c:34      LDX R6,[RP1]
.org 0x2D65
    STX [RP0],R6 ; landscape.c:35      STX [RP0],R6
.org 0x2D67
    INC16 RP0 ; landscape.c:36      INC16 RP0
.org 0x2D69
    INC16 RP1 ; landscape.c:37      INC16 RP1
.org 0x2D6B
    DEC16 RP2 ; landscape.c:38      DEC16 RP2
.org 0x2D6D
    BNE -12 ; landscape.c:39      BNE L_2
.org 0x2D6F
    POP16 RP3 ; landscape.c:40      POP16 RP3
.org 0x2D71
    RET ; landscape.c:41      RET
.org 0x2D72
    LDI16 RP1,0x000C ; landscape.c:45      LDI16 RP1,12
.org 0x2D76
    SUB16 RP3,RP1 ; landscape.c:46      SUB16 RP3,RP1
.org 0x2D78
    LDI16 RP1,0xA000 ; landscape.c:47      LDI16 RP1,0xA000
.org 0x2D7C
    CMP16 RP3,RP1 ; landscape.c:48      CMP16 RP3,RP1
.org 0x2D7E
    BHS +3 ; landscape.c:49      BHS +3
.org 0x2D80
    JMP 0x2F17 ; landscape.c:50      JMP __frame_fault
.org 0x2D83
    LDS16 RP0,[SP+4] ; landscape.c:51      LDS16 RP0,[SP+4]
.org 0x2D86
    STXI16 [RP3+0],RP0 ; landscape.c:52      STXI16 [RP3+0],RP0
.org 0x2D89
    LDS16 RP0,[SP+2] ; landscape.c:53      LDS16 RP0,[SP+2]
.org 0x2D8C
    STXI [RP3+2],R0 ; landscape.c:54      STXI [RP3+2],R0
.org 0x2D8F
    LDI16 RP0,0x005E ; landscape.c:58      LDI16 RP0,0x005E
.org 0x2D93
    PUSH16 RP0 ; landscape.c:59      PUSH16 RP0
.org 0x2D95
    LDI16 RP0,0x9179 ; landscape.c:60      LDI16 RP0,c_6C616E6473636170655F6D6170
.org 0x2D99
    PUSH16 RP0 ; landscape.c:61      PUSH16 RP0
.org 0x2D9B
    LDXI R0,[RP3+2] ; landscape.c:62      LDXI R0,[RP3+2]
.org 0x2D9E
    LDI R1,0x00 ; landscape.c:63      LDI R1,0
.org 0x2DA1
    LDI16 RP1,0x0028 ; landscape.c:64      LDI16 RP1,0x0028
.org 0x2DA5
    CALL 0x2F1A ; landscape.c:65      CALL __mul
.org 0x2DA8
    PUSH16 RP0 ; landscape.c:66      PUSH16 RP0
.org 0x2DAA
    LDXI16 RP0,[RP3+0] ; landscape.c:67      LDXI16 RP0,[RP3+0]
.org 0x2DAD
    LDI16 RP1,0x0028 ; landscape.c:68      LDI16 RP1,0x0028
.org 0x2DB1
    CALL 0x2F54 ; landscape.c:69      CALL __udiv
.org 0x2DB4
    MOV16 RP0,RP2 ; landscape.c:70      MOV16 RP0,RP2
.org 0x2DB6
    MOV16 RP1,RP0 ; landscape.c:71      MOV16 RP1,RP0
.org 0x2DB8
    POP16 RP0 ; landscape.c:72      POP16 RP0
.org 0x2DBA
    ADD16 RP0,RP1 ; landscape.c:73      ADD16 RP0,RP1
.org 0x2DBC
    MOV16 RP1,RP0 ; landscape.c:74      MOV16 RP1,RP0
.org 0x2DBE
    POP16 RP0 ; landscape.c:75      POP16 RP0
.org 0x2DC0
    ADD16 RP0,RP1 ; landscape.c:76      ADD16 RP0,RP1
.org 0x2DC2
    LDX R0,[RP0] ; landscape.c:77      LDX R0,[RP0]
.org 0x2DC4
    LDI R1,0x00 ; landscape.c:78      LDI R1,0
.org 0x2DC7
    MOV16 RP1,RP0 ; landscape.c:79      MOV16 RP1,RP0
.org 0x2DC9
    POP16 RP0 ; landscape.c:80      POP16 RP0
.org 0x2DCB
    ADD16 RP0,RP1 ; landscape.c:81      ADD16 RP0,RP1
.org 0x2DCD
    STXI16 [RP3+3],RP0 ; landscape.c:82      STXI16 [RP3+3],RP0
.org 0x2DD0
    LDI16 RP0,0xF106 ; landscape.c:83      LDI16 RP0,0xF106
.org 0x2DD4
    PUSH16 RP0 ; landscape.c:84      PUSH16 RP0
.org 0x2DD6
    LDXI16 RP0,[RP3+3] ; landscape.c:85      LDXI16 RP0,[RP3+3]
.org 0x2DD9
    LDI R1,0x00 ; landscape.c:86      LDI R1,0
.org 0x2DDC
    LDI R1,0x00 ; landscape.c:87      LDI R1,0
.org 0x2DDF
    POP16 RP1 ; landscape.c:88      POP16 RP1
.org 0x2DE1
    STX [RP1],R0 ; landscape.c:89      STX [RP1],R0
.org 0x2DE3
    LDI16 RP0,0xF106 ; landscape.c:90      LDI16 RP0,0xF106
.org 0x2DE7
    PUSH16 RP0 ; landscape.c:91      PUSH16 RP0
.org 0x2DE9
    LDI16 RP0,0x0002 ; landscape.c:92      LDI16 RP0,0x0002
.org 0x2DED
    PUSH16 RP0 ; landscape.c:93      PUSH16 RP0
.org 0x2DEF
    LDXI16 RP0,[RP3+3] ; landscape.c:94      LDXI16 RP0,[RP3+3]
.org 0x2DF2
    MOV R0,R1 ; landscape.c:95      MOV R0,R1
.org 0x2DF4
    LDI R1,0x00 ; landscape.c:96      LDI R1,0
.org 0x2DF7
    LDI R1,0x00 ; landscape.c:97      LDI R1,0
.org 0x2DFA
    MOV16 RP1,RP0 ; landscape.c:98      MOV16 RP1,RP0
.org 0x2DFC
    POP16 RP0 ; landscape.c:99      POP16 RP0
.org 0x2DFE
    ADD16 RP0,RP1 ; landscape.c:100      ADD16 RP0,RP1
.org 0x2E00
    LDI R1,0x00 ; landscape.c:101      LDI R1,0
.org 0x2E03
    POP16 RP1 ; landscape.c:102      POP16 RP1
.org 0x2E05
    STX [RP1],R0 ; landscape.c:103      STX [RP1],R0
.org 0x2E07
    LDI16 RP0,0x0000 ; landscape.c:105      LDI16 RP0,0
.org 0x2E0B
    LDI16 RP1,0x000C ; landscape.c:107      LDI16 RP1,12
.org 0x2E0F
    ADD16 RP3,RP1 ; landscape.c:108      ADD16 RP3,RP1
.org 0x2E11
    RET ; landscape.c:109      RET
.org 0x2E12
    LDI16 RP1,0x0024 ; landscape.c:113      LDI16 RP1,36
.org 0x2E16
    SUB16 RP3,RP1 ; landscape.c:114      SUB16 RP3,RP1
.org 0x2E18
    LDI16 RP1,0xA000 ; landscape.c:115      LDI16 RP1,0xA000
.org 0x2E1C
    CMP16 RP3,RP1 ; landscape.c:116      CMP16 RP3,RP1
.org 0x2E1E
    BHS +3 ; landscape.c:117      BHS +3
.org 0x2E20
    JMP 0x2F17 ; landscape.c:118      JMP __frame_fault
.org 0x2E23
    LDI16 RP0,0x0004 ; landscape.c:123      LDI16 RP0,4
.org 0x2E27
    ADD16 RP0,RP3 ; landscape.c:124      ADD16 RP0,RP3
.org 0x2E29
    LDI16 RP1,0x4496 ; landscape.c:125      LDI16 RP1,init_2
.org 0x2E2D
    LDI16 RP2,0x0020 ; landscape.c:126      LDI16 RP2,32
.org 0x2E31
    PUSH16 RP3 ; landscape.c:127      PUSH16 RP3
.org 0x2E33
    LDX R6,[RP1] ; landscape.c:129      LDX R6,[RP1]
.org 0x2E35
    STX [RP0],R6 ; landscape.c:130      STX [RP0],R6
.org 0x2E37
    INC16 RP0 ; landscape.c:131      INC16 RP0
.org 0x2E39
    INC16 RP1 ; landscape.c:132      INC16 RP1
.org 0x2E3B
    DEC16 RP2 ; landscape.c:133      DEC16 RP2
.org 0x2E3D
    BNE -12 ; landscape.c:134      BNE L_13
.org 0x2E3F
    POP16 RP3 ; landscape.c:135      POP16 RP3
.org 0x2E41
    LDI16 RP0,0x0000 ; landscape.c:137      LDI16 RP0,0x0000
.org 0x2E45
    STXI16 [RP3+0],RP0 ; landscape.c:138      STXI16 [RP3+0],RP0
.org 0x2E48
    LDXI16 RP0,[RP3+0] ; landscape.c:140      LDXI16 RP0,[RP3+0]
.org 0x2E4B
    LDI16 RP1,0x0010 ; landscape.c:141      LDI16 RP1,0x0010
.org 0x2E4F
    CMP16 RP0,RP1 ; landscape.c:142      CMP16 RP0,RP1
.org 0x2E51
    BHS +47 ; landscape.c:143      BHS L_18
.org 0x2E53
    LDI16 RP0,0x0010 ; landscape.c:145      LDI16 RP0,0x0010
.org 0x2E57
    LDXI16 RP1,[RP3+0] ; landscape.c:146      LDXI16 RP1,[RP3+0]
.org 0x2E5A
    ADD16 RP0,RP1 ; landscape.c:147      ADD16 RP0,RP1
.org 0x2E5C
    PUSH16 RP0 ; landscape.c:148      PUSH16 RP0
.org 0x2E5E
    LDI16 RP0,0x0004 ; landscape.c:149      LDI16 RP0,4
.org 0x2E62
    ADD16 RP0,RP3 ; landscape.c:150      ADD16 RP0,RP3
.org 0x2E64
    LDXI16 RP1,[RP3+0] ; landscape.c:151      LDXI16 RP1,[RP3+0]
.org 0x2E67
    ADD16 RP1,RP1 ; landscape.c:152      ADD16 RP1,RP1
.org 0x2E69
    ADD16 RP0,RP1 ; landscape.c:153      ADD16 RP0,RP1
.org 0x2E6B
    LDX16 RP0,[RP0] ; landscape.c:154      LDX16 RP0,[RP0]
.org 0x2E6D
    PUSH16 RP0 ; landscape.c:155      PUSH16 RP0
.org 0x2E6F
    CALL 0x6F6A ; landscape.c:156      CALL c_61686E385F70616C657474655F736574
.org 0x2E72
    ADJSP +4 ; landscape.c:157      ADJSP +4
.org 0x2E74
    LDXI16 RP0,[RP3+0] ; landscape.c:159      LDXI16 RP0,[RP3+0]
.org 0x2E77
    MOV16 RP2,RP0 ; landscape.c:160      MOV16 RP2,RP0
.org 0x2E79
    INC16 RP0 ; landscape.c:161      INC16 RP0
.org 0x2E7B
    STXI16 [RP3+0],RP0 ; landscape.c:162      STXI16 [RP3+0],RP0
.org 0x2E7E
    MOV16 RP0,RP2 ; landscape.c:163      MOV16 RP0,RP2
.org 0x2E80
    JR -58 ; landscape.c:164      JR L_16
.org 0x2E82
    LDI16 RP0,0xA1C0 ; landscape.c:167      LDI16 RP0,0xA1C0
.org 0x2E86
    PUSH16 RP0 ; landscape.c:168      PUSH16 RP0
.org 0x2E88
    CALL 0x6384 ; landscape.c:169      CALL c_61646472657373
.org 0x2E8B
    ADJSP +2 ; landscape.c:170      ADJSP +2
.org 0x2E8D
    LDI16 RP0,0x0000 ; landscape.c:171      LDI16 RP0,0x0000
.org 0x2E91
    STXI16 [RP3+0],RP0 ; landscape.c:172      STXI16 [RP3+0],RP0
.org 0x2E94
    LDXI16 RP0,[RP3+0] ; landscape.c:174      LDXI16 RP0,[RP3+0]
.org 0x2E97
    LDI16 RP1,0x1056 ; landscape.c:175      LDI16 RP1,0x1056
.org 0x2E9B
    CMP16 RP0,RP1 ; landscape.c:176      CMP16 RP0,RP1
.org 0x2E9D
    BHS +109 ; landscape.c:177      BHS L_22
.org 0x2E9F
    LDI16 RP0,0x8123 ; landscape.c:179      LDI16 RP0,c_6C616E6473636170655F617274
.org 0x2EA3
    LDXI16 RP1,[RP3+0] ; landscape.c:180      LDXI16 RP1,[RP3+0]
.org 0x2EA6
    ADD16 RP0,RP1 ; landscape.c:181      ADD16 RP0,RP1
.org 0x2EA8
    LDX R0,[RP0] ; landscape.c:182      LDX R0,[RP0]
.org 0x2EAA
    LDI R1,0x00 ; landscape.c:183      LDI R1,0
.org 0x2EAD
    LDI R1,0x00 ; landscape.c:184      LDI R1,0
.org 0x2EB0
    STXI [RP3+2],R0 ; landscape.c:185      STXI [RP3+2],R0
.org 0x2EB3
    LDI16 RP0,0x8123 ; landscape.c:186      LDI16 RP0,c_6C616E6473636170655F617274
.org 0x2EB7
    PUSH16 RP0 ; landscape.c:187      PUSH16 RP0
.org 0x2EB9
    LDXI16 RP0,[RP3+0] ; landscape.c:188      LDXI16 RP0,[RP3+0]
.org 0x2EBC
    INC16 RP0 ; landscape.c:189      INC16 RP0
.org 0x2EBE
    MOV16 RP1,RP0 ; landscape.c:190      MOV16 RP1,RP0
.org 0x2EC0
    POP16 RP0 ; landscape.c:191      POP16 RP0
.org 0x2EC2
    ADD16 RP0,RP1 ; landscape.c:192      ADD16 RP0,RP1
.org 0x2EC4
    LDX R0,[RP0] ; landscape.c:193      LDX R0,[RP0]
.org 0x2EC6
    LDI R1,0x00 ; landscape.c:194      LDI R1,0
.org 0x2EC9
    LDI R1,0x00 ; landscape.c:195      LDI R1,0
.org 0x2ECC
    STXI [RP3+3],R0 ; landscape.c:196      STXI [RP3+3],R0
.org 0x2ECF
    LDXI R0,[RP3+2] ; landscape.c:198      LDXI R0,[RP3+2]
.org 0x2ED2
    LDI R1,0x00 ; landscape.c:199      LDI R1,0
.org 0x2ED5
    OR R0,R1 ; landscape.c:200      OR R0,R1
.org 0x2ED7
    BEQ +39 ; landscape.c:201      BEQ L_27
.org 0x2ED9
    LDI16 RP0,0xF106 ; landscape.c:203      LDI16 RP0,0xF106
.org 0x2EDD
    PUSH16 RP0 ; landscape.c:204      PUSH16 RP0
.org 0x2EDF
    LDXI R0,[RP3+3] ; landscape.c:205      LDXI R0,[RP3+3]
.org 0x2EE2
    LDI R1,0x00 ; landscape.c:206      LDI R1,0
.org 0x2EE5
    LDI R1,0x00 ; landscape.c:207      LDI R1,0
.org 0x2EE8
    POP16 RP1 ; landscape.c:208      POP16 RP1
.org 0x2EEA
    STX [RP1],R0 ; landscape.c:209      STX [RP1],R0
.org 0x2EEC
    LDXI R0,[RP3+2] ; landscape.c:210      LDXI R0,[RP3+2]
.org 0x2EEF
    LDI R1,0x00 ; landscape.c:211      LDI R1,0
.org 0x2EF2
    MOV16 RP2,RP0 ; landscape.c:212      MOV16 RP2,RP0
.org 0x2EF4
    DEC16 RP0 ; landscape.c:213      DEC16 RP0
.org 0x2EF6
    LDI R1,0x00 ; landscape.c:214      LDI R1,0
.org 0x2EF9
    STXI [RP3+2],R0 ; landscape.c:215      STXI [RP3+2],R0
.org 0x2EFC
    MOV16 RP0,RP2 ; landscape.c:216      MOV16 RP0,RP2
.org 0x2EFE
    JR -49 ; landscape.c:219      JR L_25
.org 0x2F00
    LDXI16 RP0,[RP3+0] ; landscape.c:224      LDXI16 RP0,[RP3+0]
.org 0x2F03
    INC16 RP0 ; landscape.c:225      INC16 RP0
.org 0x2F05
    INC16 RP0 ; landscape.c:226      INC16 RP0
.org 0x2F07
    STXI16 [RP3+0],RP0 ; landscape.c:227      STXI16 [RP3+0],RP0
.org 0x2F0A
    JR -120 ; landscape.c:228      JR L_20
.org 0x2F0C
    LDI16 RP0,0x0000 ; landscape.c:232      LDI16 RP0,0
.org 0x2F10
    LDI16 RP1,0x0024 ; landscape.c:234      LDI16 RP1,36
.org 0x2F14
    ADD16 RP3,RP1 ; landscape.c:235      ADD16 RP3,RP1
.org 0x2F16
    RET ; landscape.c:236      RET
.org 0x2F17
    HALT ; landscape.c:238      HALT
.org 0x2F18
    JR -3 ; landscape.c:239      JR __frame_fault
.org 0x2F1A
    LDI16 RP2,0x0000 ; landscape.c:242      LDI16 RP2,0
.org 0x2F1E
    SHR R3 ; landscape.c:244      SHR R3
.org 0x2F20
    RCR R2 ; landscape.c:245      RCR R2
.org 0x2F22
    BCC +2 ; landscape.c:246      BCC __mul_next
.org 0x2F24
    ADD16 RP2,RP0 ; landscape.c:247      ADD16 RP2,RP0
.org 0x2F26
    ADD16 RP0,RP0 ; landscape.c:249      ADD16 RP0,RP0
.org 0x2F28
    TEST R3,R3 ; landscape.c:250      TEST R3,R3
.org 0x2F2A
    BNE -14 ; landscape.c:251      BNE __mul_loop
.org 0x2F2C
    TEST R2,R2 ; landscape.c:252      TEST R2,R2
.org 0x2F2E
    BNE -18 ; landscape.c:253      BNE __mul_loop
.org 0x2F30
    MOV16 RP0,RP2 ; landscape.c:254      MOV16 RP0,RP2
.org 0x2F32
    RET ; landscape.c:255      RET
.org 0x2F33
    PUSH16 RP3 ; landscape.c:260      PUSH16 RP3
.org 0x2F35
    LDI R7,0x00 ; landscape.c:261      LDI R7,0
.org 0x2F38
    TEST R1,R1 ; landscape.c:262      TEST R1,R1
.org 0x2F3A
    BPL +9 ; landscape.c:263      BPL __div_rhs
.org 0x2F3C
    NOT R0 ; landscape.c:264      NOT R0
.org 0x2F3E
    NOT R1 ; landscape.c:265      NOT R1
.org 0x2F40
    INC16 RP0 ; landscape.c:266      INC16 RP0
.org 0x2F42
    LDI R7,0x03 ; landscape.c:267      LDI R7,3
.org 0x2F45
    TEST R3,R3 ; landscape.c:269      TEST R3,R3
.org 0x2F47
    BPL +16 ; landscape.c:270      BPL __div_run
.org 0x2F49
    NOT R2 ; landscape.c:271      NOT R2
.org 0x2F4B
    NOT R3 ; landscape.c:272      NOT R3
.org 0x2F4D
    INC16 RP1 ; landscape.c:273      INC16 RP1
.org 0x2F4F
    XORI R7,0x01 ; landscape.c:274      XORI R7,1
.org 0x2F52
    JR +5 ; landscape.c:275      JR __div_run
.org 0x2F54
    PUSH16 RP3 ; landscape.c:277      PUSH16 RP3
.org 0x2F56
    LDI R7,0x00 ; landscape.c:278      LDI R7,0
.org 0x2F59
    MOV R6,R2 ; landscape.c:280      MOV R6,R2
.org 0x2F5B
    OR R6,R3 ; landscape.c:281      OR R6,R3
.org 0x2F5D
    BEQ +46 ; landscape.c:282      BEQ __div_zero
.org 0x2F5F
    LDI R6,0x10 ; landscape.c:283      LDI R6,16
.org 0x2F62
    LDI16 RP2,0x0000 ; landscape.c:284      LDI16 RP2,0
.org 0x2F66
    ADD16 RP0,RP0 ; landscape.c:286      ADD16 RP0,RP0
.org 0x2F68
    ADC16 RP2,RP2 ; landscape.c:287      ADC16 RP2,RP2
.org 0x2F6A
    CMP16 RP2,RP1 ; landscape.c:288      CMP16 RP2,RP1
.org 0x2F6C
    BLO +4 ; landscape.c:289      BLO __div_next
.org 0x2F6E
    SUB16 RP2,RP1 ; landscape.c:290      SUB16 RP2,RP1
.org 0x2F70
    INC16 RP0 ; landscape.c:291      INC16 RP0
.org 0x2F72
    DEC R6 ; landscape.c:293      DEC R6
.org 0x2F74
    BNE -16 ; landscape.c:294      BNE __div_loop
.org 0x2F76
    SHR R7 ; landscape.c:295      SHR R7
.org 0x2F78
    BCC +6 ; landscape.c:296      BCC __div_sign_r
.org 0x2F7A
    NOT R0 ; landscape.c:297      NOT R0
.org 0x2F7C
    NOT R1 ; landscape.c:298      NOT R1
.org 0x2F7E
    INC16 RP0 ; landscape.c:299      INC16 RP0
.org 0x2F80
    SHR R7 ; landscape.c:301      SHR R7
.org 0x2F82
    BCC +6 ; landscape.c:302      BCC __div_done
.org 0x2F84
    NOT R4 ; landscape.c:303      NOT R4
.org 0x2F86
    NOT R5 ; landscape.c:304      NOT R5
.org 0x2F88
    INC16 RP2 ; landscape.c:305      INC16 RP2
.org 0x2F8A
    POP16 RP3 ; landscape.c:307      POP16 RP3
.org 0x2F8C
    RET ; landscape.c:308      RET
.org 0x2F8D
    HALT ; landscape.c:310      HALT
.org 0x2F8E
    JR -3 ; landscape.c:311      JR __div_zero
.org 0x2F90
    .byte 0x20,0x99,0x20,0x00,0x20,0x22,0x20,0x66,0x20,0x33,0x20,0x11,0x20,0x88,0x20,0x77
.org 0x2FA0
    .byte 0x0C,0x22,0x14,0x33,0x08,0x11,0x18,0x22,0x04,0x00,0x1C,0x11,0x10,0x33,0x30,0x44
.org 0x2FB0
    .byte 0x20,0x55,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x17,0x99,0x10,0x55
.org 0x2FC0
    .byte 0x10,0x11,0x1D,0x88,0x01,0xA8,0x03,0x88,0x01,0xA8,0x02,0x88,0x01,0x8A,0x01,0xAA
.org 0x2FD0
    .byte 0x02,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8,0x01,0x88,0x01,0x8A,0x03,0xAA,0x01,0x88
.org 0x2FE0
    .byte 0x03,0xAA,0x01,0x88,0x03,0xAA,0x02,0x88,0x02,0xAA,0x03,0x88,0x01,0xAA,0x01,0x88
.org 0x2FF0
    .byte 0x01,0x8A,0x01,0xAA,0x01,0xA9,0x01,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA9,0x01,0x88
.org 0x3000
    .byte 0x03,0xAA,0x01,0x8A,0x0A,0xAA,0x01,0xA9,0x03,0xAA,0x01,0xA9,0x02,0xAA,0x01,0xA9
.org 0x3010
    .byte 0x01,0x99,0x01,0x88,0x01,0xAA,0x01,0xA9,0x01,0x99,0x01,0x88,0x01,0x8A,0x01,0xAA
.org 0x3020
    .byte 0x01,0xA9,0x01,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA9,0x01,0x88,0x03,0xAA,0x01,0x8A
.org 0x3030
    .byte 0x0A,0xAA,0x01,0xA9,0x03,0xAA,0x01,0xA9,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88
.org 0x3040
    .byte 0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88
.org 0x3050
    .byte 0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x03,0x99,0x01,0xAA,0x1C,0x99,0x01,0xAA
.org 0x3060
    .byte 0x01,0xA9,0x02,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99
.org 0x3070
    .byte 0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99
.org 0x3080
    .byte 0x02,0xAA,0x01,0xA9,0x01,0x99,0x01,0xAA,0x01,0xA9,0x02,0x99,0x01,0xFF,0x03,0x99
.org 0x3090
    .byte 0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99
.org 0x30A0
    .byte 0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x1B,0x99,0x08,0x55,0x18,0x11
.org 0x30B0
    .byte 0x1F,0x77,0x01,0x7E,0x02,0xDD,0x02,0xCC,0x02,0xDD,0x02,0xCC,0x02,0xDD,0x02,0xCC
.org 0x30C0
    .byte 0x02,0xDD,0x02,0xCC,0x02,0xDD,0x02,0xCC,0x02,0xDD,0x02,0xCC,0x02,0xDD,0x02,0xCC
.org 0x30D0
    .byte 0x02,0xDD,0x10,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC
.org 0x30E0
    .byte 0x02,0xFF,0x02,0xCC,0x02,0xFF,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD
.org 0x30F0
    .byte 0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xFC,0x01,0xCD,0x02,0xDD,0x01,0xFC
.org 0x3100
    .byte 0x01,0xCD,0x02,0xDD,0x01,0xFC,0x01,0xCD,0x02,0xDD,0x01,0xFC,0x01,0xCD,0x02,0xDD
.org 0x3110
    .byte 0x01,0xFC,0x01,0xCD,0x02,0xDD,0x1C,0x77,0x18,0x88,0x01,0x8A,0x01,0xA8,0x03,0x88
.org 0x3120
    .byte 0x01,0xAA,0x01,0xA8,0x02,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8,0x1E,0x99,0x01,0x98
.org 0x3130
    .byte 0x01,0x88,0x1C,0x99,0x01,0x8A,0x01,0xA9,0x02,0x99,0x11,0x88,0x01,0xA8,0x03,0x88
.org 0x3140
    .byte 0x01,0xA8,0x02,0x88,0x01,0x8A,0x01,0xAA,0x02,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8
.org 0x3150
    .byte 0x09,0x88,0x01,0x8A,0x01,0xA8,0x03,0x88,0x01,0xAA,0x01,0xA8,0x02,0x88,0x01,0x8A
.org 0x3160
    .byte 0x01,0xAA,0x01,0xA8,0x01,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8,0x01,0x88,0x03,0xAA
.org 0x3170
    .byte 0x01,0x8A,0x03,0xAA,0x01,0x8A,0x01,0xA8,0x03,0x88,0x01,0xAA,0x01,0xA8,0x02,0x88
.org 0x3180
    .byte 0x01,0x8A,0x01,0xAA,0x01,0xA8,0x01,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8,0x01,0x88
.org 0x3190
    .byte 0x03,0xAA,0x01,0x8A,0x0A,0xAA,0x01,0xA8,0x01,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8
.org 0x31A0
    .byte 0x01,0x88,0x03,0xAA,0x01,0x8A,0x0A,0xAA,0x01,0xA8,0x03,0xAA,0x01,0xA8,0x02,0xAA
.org 0x31B0
    .byte 0x01,0xA8,0x01,0x88,0x01,0xAA,0x01,0xA8,0x03,0x88,0x03,0xAA,0x01,0x8A,0x0A,0xAA
.org 0x31C0
    .byte 0x01,0xA9,0x03,0xAA,0x01,0xA9,0x02,0xAA,0x01,0xA9,0x01,0x99,0x01,0xAA,0x01,0xA9
.org 0x31D0
    .byte 0x02,0x99,0x01,0xFF,0x04,0x99,0x01,0xA8,0x02,0x88,0x01,0x99,0x01,0xA8,0x02,0x88
.org 0x31E0
    .byte 0x01,0x9A,0x01,0xAA,0x02,0x88,0x01,0x9A,0x01,0xAA,0x01,0xA8,0x01,0x88,0x01,0x9A
.org 0x31F0
    .byte 0x03,0xAA,0x01,0x99,0x03,0xAA,0x01,0x99,0x03,0xAA,0x02,0x99,0x02,0xAA,0x02,0x99
.org 0x3200
    .byte 0x02,0x88,0x01,0x99,0x01,0xA8,0x02,0x88,0x01,0x99,0x01,0xA8,0x02,0x88,0x01,0x9A
.org 0x3210
    .byte 0x01,0xAA,0x02,0x88,0x01,0x9A,0x01,0xAA,0x01,0xA8,0x01,0x88,0x01,0x9A,0x03,0xAA
.org 0x3220
    .byte 0x01,0x99,0x03,0xAA,0x01,0x99,0x06,0xAA,0x01,0xA8,0x02,0xAA,0x01,0xA8,0x01,0x88
.org 0x3230
    .byte 0x01,0xAA,0x01,0xA8,0x02,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF
.org 0x3240
    .byte 0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xAA,0x01,0xA8,0x02,0x88
.org 0x3250
    .byte 0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88
.org 0x3260
    .byte 0x01,0xFF,0x03,0x88,0x01,0xFF,0x03,0x88,0x01,0xFF,0x08,0x88,0x01,0xA8,0x03,0x88
.org 0x3270
    .byte 0x01,0xA8,0x02,0x88,0x01,0x8A,0x01,0xAA,0x02,0x88,0x01,0x8A,0x01,0xAA,0x01,0xA8
.org 0x3280
    .byte 0x01,0x88,0x01,0x8A,0x03,0xAA,0x01,0x88,0x03,0xAA,0x01,0x88,0x03,0xAA,0x01,0xFF
.org 0x3290
    .byte 0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF
.org 0x32A0
    .byte 0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x03,0x99,0x01,0xFF,0x05,0x99,0x02,0xAA
.org 0x32B0
    .byte 0x03,0x99,0x01,0xAA,0x1A,0x99,0x01,0x9A,0x01,0xA9,0x1C,0x99,0x04,0x88,0x01,0x99
.org 0x32C0
    .byte 0x01,0x98,0x02,0x88,0x08,0x99,0x01,0xA9,0x03,0x99,0x01,0x9A,0x02,0xA9,0x03,0x99
.org 0x32D0
    .byte 0x01,0x9A,0x01,0xA9,0x04,0x99,0x1E,0x00,0x02,0x55,0x1C,0x00,0x01,0x55,0x07,0x00
.org 0x32E0
    .byte 0x12,0x11,0x01,0x15,0x01,0x55,0x01,0x11,0x03,0x55,0x01,0x15,0x03,0x55,0x04,0x00
.org 0x32F0
    .byte 0x10,0x11,0x01,0x55,0x01,0x51,0x02,0x11,0x03,0x55,0x01,0x11,0x03,0x55,0x01,0x51
.org 0x3300
    .byte 0x04,0x00,0x1B,0x11,0x01,0x55,0x04,0x00,0x07,0x11,0x01,0x15,0x03,0x11,0x01,0x15
.org 0x3310
    .byte 0x03,0x11,0x01,0x55,0x01,0x11,0x0B,0x55,0x01,0x05,0x21,0x55,0x01,0x50,0x01,0x00
.org 0x3320
    .byte 0x03,0x55,0x01,0x11,0x03,0x55,0x01,0x51,0x03,0x55,0x01,0x51,0x10,0x55,0x04,0x00
.org 0x3330
    .byte 0x05,0x11,0x01,0x15,0x16,0x55,0x04,0x00,0x04,0x11,0x02,0x55,0x02,0x11,0x03,0x55
.org 0x3340
    .byte 0x01,0x51,0x10,0x55,0x04,0x00,0x10,0x11,0x01,0x51,0x03,0x11,0x01,0x55,0x03,0x11
.org 0x3350
    .byte 0x01,0x55,0x1A,0x11,0x01,0x15,0x03,0x11,0x01,0x15,0x0F,0x11,0x01,0x15,0x01,0x11
.org 0x3360
    .byte 0x01,0x15,0x02,0x55,0x01,0x15,0x0B,0x55,0x01,0x15,0x03,0x55,0x02,0x11,0x02,0x55
.org 0x3370
    .byte 0x01,0x15,0x1D,0x55,0x01,0x51,0x01,0x11,0x1C,0x55,0x08,0x11,0x01,0x51,0x03,0x11
.org 0x3380
    .byte 0x01,0x55,0x03,0x11,0x01,0x55,0x01,0x51,0x02,0x11,0x01,0x55,0x01,0x51,0x02,0x11
.org 0x3390
    .byte 0x01,0x55,0x03,0x11,0x01,0x51,0x06,0x11,0x01,0x55,0x1C,0x11,0x08,0x55,0x01,0x11
.org 0x33A0
    .byte 0x03,0x55,0x14,0x11,0x0B,0x55,0x01,0x51,0x02,0x55,0x12,0x11,0x01,0x51,0x20,0x11
.org 0x33B0
    .byte 0x01,0x15,0x02,0x55,0x1C,0x11,0x04,0x55,0x01,0x15,0x03,0x55,0x18,0x11,0x06,0x55
.org 0x33C0
    .byte 0x01,0x51,0x2B,0x11,0x01,0x15,0x01,0x55,0x02,0x11,0x02,0x55,0x01,0x11,0x01,0x15
.org 0x33D0
    .byte 0x02,0x55,0x01,0x11,0x01,0x15,0x02,0x55,0x0C,0x11,0x03,0x55,0x01,0x11,0x10,0x55
.org 0x33E0
    .byte 0x10,0x11,0x01,0x51,0x03,0x11,0x01,0x55,0x03,0x11,0x01,0x55,0x01,0x51,0x01,0x11
.org 0x33F0
    .byte 0x01,0x15,0x01,0x55,0x01,0x51,0x02,0x55,0x18,0x11,0x08,0x55,0x1C,0x11,0x01,0x55
.org 0x3400
    .byte 0x01,0x51,0x09,0x11,0x01,0x55,0x02,0x22,0x02,0x55,0x01,0x22,0x03,0x55,0x01,0x22
.org 0x3410
    .byte 0x03,0x55,0x02,0x22,0x02,0x55,0x03,0x22,0x01,0x55,0x04,0x22,0x01,0x11,0x1B,0x55
.org 0x3420
    .byte 0x02,0x22,0x04,0x55,0x02,0x11,0x02,0x55,0x01,0x51,0x01,0x11,0x03,0x55,0x01,0x22
.org 0x3430
    .byte 0x03,0x55,0x01,0x22,0x02,0x55,0x01,0x52,0x01,0x22,0x02,0x55,0x02,0x22,0x01,0x55
.org 0x3440
    .byte 0x01,0x52,0x12,0x22,0x12,0x33,0x02,0x66,0x0C,0x22,0x0D,0x33,0x01,0x36,0x06,0x66
.org 0x3450
    .byte 0x0C,0x22,0x0C,0x33,0x02,0x66,0x02,0x33,0x04,0x66,0x0C,0x22,0x10,0x33,0x01,0x66
.org 0x3460
    .byte 0x01,0x63,0x1D,0x33,0x01,0x66,0x01,0x33,0x01,0x36,0x02,0x66,0x0F,0x33,0x01,0x66
.org 0x3470
    .byte 0x01,0x33,0x01,0x36,0x0E,0x66,0x03,0x33,0x01,0x36,0x02,0x33,0x02,0x66,0x01,0x36
.org 0x3480
    .byte 0x1A,0x66,0x01,0x33,0x1C,0x66,0x04,0x33,0x01,0x66,0x03,0x33,0x02,0x66,0x02,0x33
.org 0x3490
    .byte 0x03,0x66,0x01,0x63,0x10,0x66,0x10,0x33,0x01,0x63,0x03,0x33,0x01,0x66,0x01,0x63
.org 0x34A0
    .byte 0x02,0x33,0x02,0x66,0x01,0x63,0x01,0x33,0x03,0x66,0x20,0x33,0x01,0x36,0x13,0x33
.org 0x34B0
    .byte 0x01,0x36,0x02,0x33,0x01,0x36,0x01,0x66,0x01,0x33,0x07,0x66,0x07,0x33,0x01,0x66
.org 0x34C0
    .byte 0x02,0x33,0x02,0x66,0x01,0x33,0x13,0x66,0x01,0x36,0x1F,0x66,0x04,0x33,0x01,0x66
.org 0x34D0
    .byte 0x03,0x33,0x01,0x66,0x01,0x63,0x02,0x33,0x02,0x66,0x01,0x63,0x01,0x33,0x03,0x66
.org 0x34E0
    .byte 0x01,0x33,0x0C,0x66,0x18,0x33,0x01,0x63,0x03,0x33,0x01,0x66,0x13,0x33,0x0D,0x44
.org 0x34F0
    .byte 0x01,0x46,0x02,0x66,0x10,0x33,0x06,0x44,0x0A,0x66,0x0B,0x33,0x01,0x36,0x02,0x33
.org 0x3500
    .byte 0x12,0x66,0x02,0x33,0x01,0x36,0x01,0x66,0x01,0x33,0x1D,0x66,0x02,0x33,0x02,0x66
.org 0x3510
    .byte 0x01,0x63,0x01,0x33,0x03,0x66,0x01,0x33,0x14,0x66,0x10,0x33,0x01,0x64,0x03,0x44
.org 0x3520
    .byte 0x01,0x66,0x03,0x44,0x01,0x66,0x01,0x64,0x02,0x44,0x02,0x66,0x01,0x64,0x0D,0x44
.org 0x3530
    .byte 0x01,0x66,0x03,0x44,0x01,0x66,0x01,0x64,0x02,0x44,0x02,0x66,0x02,0x44,0x03,0x66
.org 0x3540
    .byte 0x01,0x44,0x03,0x66,0x01,0x64,0x13,0x44,0x01,0xE4,0x02,0x44,0x01,0x4E,0x01,0xEE
.org 0x3550
    .byte 0x01,0x44,0x01,0x4E,0x02,0xEE,0x01,0x44,0x03,0xEE,0x18,0x44,0x01,0xEE,0x03,0x44
.org 0x3560
    .byte 0x01,0xEE,0x01,0xE4,0x20,0x44,0x01,0x46,0x01,0x66,0x17,0x44,0x01,0x66,0x01,0x46
.org 0x3570
    .byte 0x07,0x66,0x11,0x44,0x01,0x46,0x0E,0x66,0x0D,0x44,0x13,0x66,0x07,0x44,0x02,0x46
.org 0x3580
    .byte 0x17,0x66,0x03,0x44,0x3B,0x66,0x02,0x77,0x1A,0x66,0x01,0x67,0x05,0x77,0x18,0x66
.org 0x3590
    .byte 0x02,0x77,0x01,0x76,0x01,0x66,0x04,0x77,0x1C,0x66,0x02,0x77,0x01,0x76,0x04,0x66
.org 0x35A0
    .byte 0x01,0x44,0x03,0x66,0x01,0x64,0x18,0x66,0x04,0x44,0x01,0x64,0x03,0x44,0x01,0x66
.org 0x35B0
    .byte 0x01,0x64,0x02,0x44,0x02,0x66,0x02,0x44,0x02,0x66,0x01,0x64,0x01,0x44,0x03,0x66
.org 0x35C0
    .byte 0x01,0x64,0x08,0x66,0x1C,0x44,0x01,0x64,0x1A,0x44,0x01,0x4E,0x02,0x44,0x01,0x4E
.org 0x35D0
    .byte 0x01,0xEE,0x02,0x44,0x02,0xEE,0x10,0x44,0x01,0xE4,0x03,0x44,0x01,0xEE,0x03,0x44
.org 0x35E0
    .byte 0x02,0xEE,0x02,0x44,0x02,0xEE,0x01,0xE4,0x0C,0x44,0x01,0xEE,0x02,0x44,0x01,0x4E
.org 0x35F0
    .byte 0x01,0xEE,0x02,0x44,0x02,0xEE,0x01,0x44,0x03,0xEE,0x01,0x4E,0x03,0xDD,0x02,0x44
.org 0x3600
    .byte 0x02,0xCC,0x01,0x4E,0x17,0xEE,0x04,0xDD,0x04,0xCC,0x02,0xEE,0x02,0x44,0x02,0xEE
.org 0x3610
    .byte 0x01,0xE4,0x01,0x44,0x03,0xEE,0x01,0xE4,0x0C,0xEE,0x04,0xDD,0x01,0xCC,0x01,0xCD
.org 0x3620
    .byte 0x02,0xDD,0x10,0x44,0x01,0xE4,0x03,0x44,0x01,0xEE,0x01,0xE4,0x02,0x44,0x01,0xDD
.org 0x3630
    .byte 0x01,0xDE,0x02,0x44,0x01,0xD4,0x1E,0x44,0x01,0x46,0x02,0x44,0x02,0x66,0x0F,0x44
.org 0x3640
    .byte 0x01,0x46,0x02,0x44,0x02,0x66,0x01,0x44,0x0B,0x66,0x06,0x44,0x01,0x46,0x01,0x66
.org 0x3650
    .byte 0x01,0x44,0x17,0x66,0x01,0x46,0x3C,0x66,0x03,0x77,0x17,0x66,0x01,0x77,0x01,0x67
.org 0x3660
    .byte 0x07,0x77,0x11,0x66,0x01,0x67,0x0E,0x77,0x0A,0x66,0x01,0x67,0x15,0x77,0x03,0x66
.org 0x3670
    .byte 0x01,0x77,0x01,0x67,0x1B,0x77,0x01,0x76,0x03,0x66,0x02,0x77,0x02,0x66,0x03,0x77
.org 0x3680
    .byte 0x01,0x76,0x14,0x77,0x0C,0x66,0x01,0x77,0x03,0x66,0x02,0x77,0x02,0x66,0x03,0x77
.org 0x3690
    .byte 0x01,0x66,0x08,0x77,0x1C,0x66,0x01,0x76,0x04,0x66,0x01,0x64,0x02,0x44,0x02,0x66
.org 0x36A0
    .byte 0x02,0x44,0x03,0x66,0x01,0x44,0x03,0x66,0x01,0x64,0x10,0x66,0x10,0x44,0x01,0x64
.org 0x36B0
    .byte 0x03,0x44,0x01,0x66,0x01,0x64,0x02,0x44,0x02,0x66,0x02,0x44,0x03,0x66,0x10,0x44
.org 0x36C0
    .byte 0x01,0xEE,0x02,0x44,0x01,0x4E,0x01,0xEE,0x01,0x44,0x01,0x4E,0x02,0xEE,0x01,0x44
.org 0x36D0
    .byte 0x01,0xED,0x02,0xDD,0x02,0x44,0x01,0x4C,0x01,0xCC,0x01,0x44,0x03,0xEE,0x01,0x4E
.org 0x36E0
    .byte 0x13,0xEE,0x04,0xDD,0x04,0xCC,0x03,0xEE,0x01,0xE4,0x14,0xEE,0x04,0xDD,0x03,0xCC
.org 0x36F0
    .byte 0x01,0xDD,0x02,0x44,0x02,0xCC,0x02,0x44,0x02,0xCC,0x01,0xE4,0x01,0x44,0x02,0xCC
.org 0x3700
    .byte 0x01,0xEE,0x01,0xE4,0x02,0xCC,0x02,0xEE,0x02,0xCC,0x02,0xEE,0x02,0xCC,0x02,0xDD
.org 0x3710
    .byte 0x02,0xCC,0x02,0xDD,0x0E,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF
.org 0x3720
    .byte 0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x03,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC
.org 0x3730
    .byte 0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x02,0xFF,0x02,0xDD,0x02,0xFF
.org 0x3740
    .byte 0x02,0xDD,0x02,0xFF,0x02,0xDD,0x02,0xFF,0x02,0xDD,0x02,0xFF,0x02,0xDD,0x01,0xD4
.org 0x3750
    .byte 0x03,0x44,0x01,0xD4,0x03,0x44,0x01,0xD4,0x03,0x44,0x01,0xD4,0x03,0x44,0x01,0xD4
.org 0x3760
    .byte 0x03,0x44,0x01,0xD4,0x02,0x44,0x01,0x6E,0x01,0xD4,0x01,0x46,0x01,0x6E,0x01,0xEE
.org 0x3770
    .byte 0x01,0xD6,0x01,0x66,0x02,0xEE,0x03,0x44,0x01,0xE4,0x02,0x44,0x01,0x4E,0x01,0xEE
.org 0x3780
    .byte 0x01,0x44,0x01,0x4E,0x02,0xEE,0x01,0x44,0x13,0xEE,0x01,0x44,0x07,0x66,0x01,0xEE
.org 0x3790
    .byte 0x03,0x66,0x01,0xEE,0x01,0xE6,0x02,0x66,0x02,0xEE,0x01,0xE6,0x01,0x66,0x03,0xEE
.org 0x37A0
    .byte 0x01,0x66,0x08,0xEE,0x17,0x66,0x01,0x77,0x01,0x66,0x03,0x77,0x01,0xE7,0x03,0x77
.org 0x37B0
    .byte 0x11,0x66,0x0F,0x77,0x0C,0x66,0x14,0x77,0x08,0x66,0x18,0x77,0x06,0x66,0x01,0x67
.org 0x37C0
    .byte 0x19,0x77,0x04,0x66,0x1C,0x77,0x01,0x66,0x26,0x77,0x01,0xE7,0x02,0x77,0x01,0x7E
.org 0x37D0
    .byte 0x01,0xEE,0x02,0x77,0x02,0xEE,0x01,0x77,0x03,0xEE,0x01,0x7E,0x0B,0xEE,0x0C,0x77
.org 0x37E0
    .byte 0x01,0xEE,0x03,0x77,0x01,0xEE,0x01,0xE7,0x02,0x77,0x02,0xEE,0x02,0x77,0x02,0xEE
.org 0x37F0
    .byte 0x01,0xE7,0x01,0x77,0x03,0xEE,0x01,0xE7,0x01,0x77,0x01,0x76,0x02,0x66,0x02,0x77
.org 0x3800
    .byte 0x01,0x76,0x01,0x66,0x03,0x77,0x01,0x66,0x14,0x77,0x10,0x66,0x01,0x76,0x03,0x66
.org 0x3810
    .byte 0x01,0x77,0x03,0x66,0x02,0x77,0x02,0x66,0x02,0x77,0x01,0x76,0x01,0x66,0x04,0x44
.org 0x3820
    .byte 0x01,0x66,0x03,0x44,0x02,0x66,0x01,0x64,0x01,0x44,0x03,0x66,0x01,0x64,0x10,0x66
.org 0x3830
    .byte 0x02,0x44,0x01,0x4C,0x01,0xCC,0x02,0x44,0x01,0x4C,0x01,0xCC,0x02,0x44,0x01,0x4C
.org 0x3840
    .byte 0x01,0xCC,0x02,0x44,0x01,0x4C,0x01,0xCC,0x01,0x66,0x01,0x64,0x01,0x4C,0x01,0xCC
.org 0x3850
    .byte 0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C
.org 0x3860
    .byte 0x0D,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC
.org 0x3870
    .byte 0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC
.org 0x3880
    .byte 0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x04,0xCC,0x01,0xDD,0x03,0xCC,0x01,0xDD
.org 0x3890
    .byte 0x03,0xCC,0x01,0xDD,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xDD,0x01,0xCF,0x01,0xFF
.org 0x38A0
    .byte 0x01,0xFC,0x01,0xDD,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xDD,0x01,0xCF,0x01,0xFF
.org 0x38B0
    .byte 0x01,0xFC,0x01,0xDD,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xDD,0x02,0xFF,0x1E,0xCC
.org 0x38C0
    .byte 0x02,0xFF,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x01,0xDD
.org 0x38D0
    .byte 0x01,0xDE,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC
.org 0x38E0
    .byte 0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD
.org 0x38F0
    .byte 0x01,0xD6,0x03,0xEE,0x01,0xDE,0x03,0xEE,0x04,0xDD,0x01,0xD6,0x03,0xCC,0x01,0xD6
.org 0x3900
    .byte 0x03,0xCC,0x01,0xD6,0x03,0xCC,0x01,0xD6,0x03,0xCC,0x01,0xD6,0x02,0xCC,0x01,0xFF
.org 0x3910
    .byte 0x08,0xEE,0x04,0xDD,0x10,0xCC,0x01,0xFF,0x02,0xCC,0x01,0xFF,0x08,0xEE,0x04,0xDD
.org 0x3920
    .byte 0x02,0xCC,0x01,0xCD,0x01,0xDD,0x02,0xCC,0x01,0xCD,0x01,0xDD,0x02,0xCC,0x01,0xCD
.org 0x3930
    .byte 0x01,0xDD,0x02,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFF,0x01,0xCC,0x01,0xCD,0x01,0xDD
.org 0x3940
    .byte 0x01,0xEE,0x01,0xE7,0x02,0x77,0x02,0xEE,0x02,0x77,0x02,0xDD,0x01,0xDE,0x01,0x77
.org 0x3950
    .byte 0x01,0xDD,0x01,0xD7,0x01,0x77,0x01,0xB7,0x01,0xDD,0x01,0xD7,0x01,0x77,0x01,0xB7
.org 0x3960
    .byte 0x01,0xDD,0x01,0xD7,0x01,0x7B,0x01,0xBB,0x01,0xDD,0x01,0xD7,0x01,0x7B,0x01,0xBB
.org 0x3970
    .byte 0x01,0xDD,0x01,0xD7,0x02,0xBB,0x0B,0x77,0x01,0x7E,0x02,0x77,0x01,0x7E,0x01,0xEE
.org 0x3980
    .byte 0x02,0x77,0x02,0xEE,0x01,0x77,0x03,0xEE,0x01,0x7E,0x07,0xEE,0x0C,0x77,0x01,0xEE
.org 0x3990
    .byte 0x03,0x77,0x01,0xEE,0x01,0xE7,0x02,0x77,0x02,0xEE,0x01,0xE7,0x01,0x77,0x03,0xEE
.org 0x39A0
    .byte 0x01,0x77,0x04,0xEE,0x03,0x77,0x01,0xEE,0x02,0x77,0x02,0xEE,0x01,0x77,0x01,0x7E
.org 0x39B0
    .byte 0x02,0xEE,0x01,0x77,0x01,0xED,0x02,0xDD,0x02,0x77,0x01,0x7C,0x01,0xCC,0x02,0x77
.org 0x39C0
    .byte 0x01,0x7C,0x01,0xCC,0x02,0x77,0x01,0x7C,0x01,0xCC,0x02,0x77,0x01,0x7C,0x01,0xCC
.org 0x39D0
    .byte 0x0C,0xEE,0x04,0xDD,0x10,0xCC,0x0C,0xEE,0x04,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD
.org 0x39E0
    .byte 0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD
.org 0x39F0
    .byte 0x02,0xDD,0x04,0x77,0x01,0xE7,0x03,0x77,0x01,0xEE,0x01,0xE7,0x02,0x77,0x01,0xDD
.org 0x3A00
    .byte 0x01,0xDE,0x02,0x77,0x01,0xD7,0x03,0x77,0x01,0xD7,0x03,0x77,0x01,0xD7,0x03,0x77
.org 0x3A10
    .byte 0x01,0xD7,0x06,0x77,0x01,0x66,0x1B,0x77,0x01,0x7E,0x08,0x66,0x01,0x76,0x03,0x66
.org 0x3A20
    .byte 0x01,0x77,0x03,0x66,0x01,0x77,0x01,0x76,0x02,0x66,0x02,0x77,0x02,0x66,0x02,0x77
.org 0x3A30
    .byte 0x01,0x76,0x01,0x66,0x03,0x77,0x01,0x76,0x0A,0x66,0x01,0xB6,0x03,0x66,0x01,0xB6
.org 0x3A40
    .byte 0x02,0x66,0x01,0x6B,0x01,0xBB,0x02,0x66,0x01,0x6B,0x01,0xBB,0x02,0x66,0x02,0xBB
.org 0x3A50
    .byte 0x02,0x66,0x02,0xBB,0x01,0xB6,0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C
.org 0x3A60
    .byte 0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66
.org 0x3A70
    .byte 0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC
.org 0x3A80
    .byte 0x02,0x66,0x01,0x6C,0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x10,0xCC,0x01,0xFF
.org 0x3A90
    .byte 0x03,0xCC,0x01,0xFF,0x03,0xCC,0x01,0xFF,0x03,0xCC,0x01,0xFF,0x01,0xCF,0x01,0xFF
.org 0x3AA0
    .byte 0x01,0xFC,0x01,0xDD,0x03,0xCC,0x01,0xDD,0x03,0xCC,0x01,0xDD,0x03,0xCC,0x01,0xDD
.org 0x3AB0
    .byte 0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD
.org 0x3AC0
    .byte 0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD
.org 0x3AD0
    .byte 0x01,0xD6,0x02,0xCC,0x01,0xFF,0x01,0xD6,0x02,0xCC,0x01,0xFF,0x01,0xD7,0x02,0xCC
.org 0x3AE0
    .byte 0x01,0xFF,0x01,0xD7,0x02,0xCC,0x01,0xFF,0x01,0xD7,0x02,0xCC,0x01,0xFF,0x01,0xD7
.org 0x3AF0
    .byte 0x03,0xCC,0x01,0xD7,0x03,0xCC,0x01,0xD7,0x03,0xCC,0x01,0xFF,0x02,0xCC,0x02,0xFF
.org 0x3B00
    .byte 0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x01,0xFF
.org 0x3B10
    .byte 0x0A,0xCC,0x03,0xFF,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFF,0x01,0xCC,0x01,0xCD
.org 0x3B20
    .byte 0x01,0xDD,0x01,0xFF,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFF,0x01,0xCC,0x01,0xCD
.org 0x3B30
    .byte 0x01,0xDD,0x01,0xFF,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x02,0xCC,0x01,0xCD,0x01,0xDD
.org 0x3B40
    .byte 0x02,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xD7
.org 0x3B50
    .byte 0x02,0xBB,0x01,0xDD,0x01,0xD7,0x02,0xBB,0x01,0xDD,0x01,0xDB,0x02,0xBB,0x01,0xDD
.org 0x3B60
    .byte 0x01,0xDB,0x02,0xBB,0x01,0xDD,0x01,0xBB,0x01,0xAA,0x01,0xBB,0x01,0xDD,0x01,0xBB
.org 0x3B70
    .byte 0x01,0xAA,0x01,0xBB,0x01,0xDD,0x01,0xBB,0x01,0xAA,0x01,0xBB,0x01,0xDD,0x01,0xBB
.org 0x3B80
    .byte 0x01,0xAA,0x01,0xBB,0x01,0xB7,0x03,0x77,0x01,0xB7,0x03,0x77,0x01,0xBB,0x03,0x77
.org 0x3B90
    .byte 0x01,0xBB,0x03,0x77,0x01,0xBB,0x03,0x77,0x01,0xBB,0x03,0x77,0x01,0xBB,0x01,0xB7
.org 0x3BA0
    .byte 0x02,0x77,0x01,0xBB,0x01,0xB7,0x15,0x77,0x01,0x7E,0x0E,0x77,0x01,0x7E,0x01,0xEE
.org 0x3BB0
    .byte 0x02,0x77,0x02,0xEE,0x01,0x77,0x03,0xEE,0x01,0x7E,0x03,0xEE,0x04,0xDD,0x01,0x77
.org 0x3BC0
    .byte 0x03,0xCC,0x01,0x77,0x03,0xCC,0x01,0x77,0x03,0xCC,0x10,0xEE,0x04,0xDD,0x0C,0xCC
.org 0x3BD0
    .byte 0x10,0xEE,0x04,0xDD,0x03,0xCC,0x01,0xCD,0x03,0xCC,0x01,0xCD,0x03,0xCC,0x01,0xCD
.org 0x3BE0
    .byte 0x01,0xEE,0x01,0x77,0x01,0x7C,0x01,0xCC,0x01,0xEE,0x01,0xE7,0x01,0x7C,0x01,0xCC
.org 0x3BF0
    .byte 0x02,0xEE,0x01,0xEC,0x01,0xCC,0x02,0xEE,0x01,0xEC,0x01,0xCC,0x02,0xDD,0x01,0xDC
.org 0x3C00
    .byte 0x01,0xCC,0x02,0xDD,0x01,0xDC,0x01,0xCC,0x02,0xDD,0x01,0xDC,0x01,0xCC,0x02,0xDD
.org 0x3C10
    .byte 0x01,0xDC,0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF
.org 0x3C20
    .byte 0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF
.org 0x3C30
    .byte 0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xCF,0x01,0xFF
.org 0x3C40
    .byte 0x01,0xFC,0x09,0xCC,0x01,0xCF,0x01,0xFF,0x01,0xFD,0x01,0xDD,0x01,0xCF,0x01,0xFF
.org 0x3C50
    .byte 0x01,0xFD,0x01,0xDD,0x01,0xCF,0x01,0xFF,0x01,0xFD,0x01,0xDD,0x01,0xCF,0x01,0xFF
.org 0x3C60
    .byte 0x01,0xFD,0x01,0xDD,0x01,0xCF,0x01,0xFF,0x01,0xFD,0x01,0xDD,0x01,0xCF,0x01,0xFF
.org 0x3C70
    .byte 0x01,0xFD,0x01,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD
.org 0x3C80
    .byte 0x01,0xD7,0x03,0x77,0x01,0xD7,0x03,0x77,0x01,0xD7,0x03,0x77,0x01,0xD7,0x03,0x77
.org 0x3C90
    .byte 0x01,0xD7,0x03,0x77,0x01,0xD7,0x02,0x77,0x01,0xEE,0x01,0xD7,0x01,0x77,0x01,0x7E
.org 0x3CA0
    .byte 0x01,0xEE,0x01,0xD7,0x01,0x7E,0x02,0xEE,0x03,0x77,0x01,0xEE,0x02,0x77,0x02,0xEE
.org 0x3CB0
    .byte 0x01,0x77,0x01,0x7E,0x02,0xEE,0x01,0x7E,0x14,0xEE,0x03,0x77,0x01,0xEE,0x01,0xE7
.org 0x3CC0
    .byte 0x02,0x77,0x02,0xEE,0x01,0xE7,0x01,0x77,0x03,0xEE,0x01,0x77,0x10,0xEE,0x04,0x66
.org 0x3CD0
    .byte 0x01,0x76,0x03,0x66,0x01,0x77,0x03,0x66,0x01,0x77,0x01,0x76,0x02,0x66,0x02,0x77
.org 0x3CE0
    .byte 0x02,0x66,0x01,0xEE,0x01,0x77,0x01,0x76,0x01,0x66,0x01,0xEE,0x01,0xE7,0x01,0x77
.org 0x3CF0
    .byte 0x01,0x66,0x02,0xEE,0x01,0xE7,0x01,0x76,0x01,0x66,0x02,0xBB,0x01,0xB6,0x01,0x6B
.org 0x3D00
    .byte 0x03,0xBB,0x01,0x6B,0x04,0xBB,0x01,0xAA,0x03,0xBB,0x01,0xAA,0x03,0xBB,0x01,0xAA
.org 0x3D10
    .byte 0x03,0xBB,0x01,0xAA,0x03,0xBB,0x01,0xAA,0x02,0xBB,0x14,0x66,0x01,0xB6,0x03,0x66
.org 0x3D20
    .byte 0x01,0xB6,0x03,0x66,0x01,0xB6,0x20,0x66,0x01,0xB6,0x04,0x66,0x01,0x6C,0x01,0xCC
.org 0x3D30
    .byte 0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC,0x02,0x66,0x01,0x6C
.org 0x3D40
    .byte 0x01,0xCC,0x02,0x66,0x01,0x6C,0x01,0xCC,0x0C,0x66,0x03,0xCC,0x01,0xFF,0x03,0xCC
.org 0x3D50
    .byte 0x01,0xFF,0x03,0xCC,0x01,0xFF,0x03,0xCC,0x01,0xFF,0x03,0xCC,0x01,0xFF,0x0C,0x66
.org 0x3D60
    .byte 0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD
.org 0x3D70
    .byte 0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD,0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD
.org 0x3D80
    .byte 0x01,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xDD,0x0C,0x66,0x02,0xDD,0x02,0xCC,0x02,0xDD
.org 0x3D90
    .byte 0x02,0xCC,0x02,0xDD,0x02,0xCC,0x02,0xDD,0x02,0xCC,0x02,0xDD,0x09,0x66,0x01,0x67
.org 0x3DA0
    .byte 0x03,0x66,0x01,0x88,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF
.org 0x3DB0
    .byte 0x02,0xCC,0x02,0xFF,0x01,0x66,0x02,0x77,0x01,0x88,0x01,0x77,0x01,0x78,0x0A,0x88
.org 0x3DC0
    .byte 0x01,0xFC,0x01,0xCD,0x02,0xDD,0x01,0xFC,0x01,0xCD,0x02,0xDD,0x01,0xFC,0x01,0xCD
.org 0x3DD0
    .byte 0x02,0xDD,0x01,0xFC,0x01,0xCD,0x02,0xDD,0x0A,0x88,0x01,0x98,0x01,0x88,0x01,0x98
.org 0x3DE0
    .byte 0x01,0x88,0x01,0x89,0x01,0x98,0x01,0xD7,0x03,0xCC,0x01,0xD7,0x03,0xCC,0x01,0xD8
.org 0x3DF0
    .byte 0x03,0xCC,0x01,0xD8,0x03,0xCC,0x01,0x88,0x03,0xCC,0x01,0x88,0x03,0xCC,0x01,0x88
.org 0x3E00
    .byte 0x03,0xCC,0x01,0x88,0x05,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF
.org 0x3E10
    .byte 0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF
.org 0x3E20
    .byte 0x02,0xCC,0x02,0xFF,0x01,0xFC,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC
.org 0x3E30
    .byte 0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC
.org 0x3E40
    .byte 0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC
.org 0x3E50
    .byte 0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC,0x01,0xCD,0x01,0xDD,0x01,0xFC,0x01,0xCC
.org 0x3E60
    .byte 0x01,0xCD,0x02,0xDD,0x01,0xBB,0x01,0xAA,0x01,0xBB,0x01,0xDD,0x01,0xBB,0x01,0xAA
.org 0x3E70
    .byte 0x01,0xBB,0x01,0xDB,0x01,0xBB,0x01,0xAA,0x01,0xBB,0x01,0xDB,0x01,0xBB,0x01,0xAA
.org 0x3E80
    .byte 0x01,0xBB,0x01,0xDB,0x01,0xBB,0x01,0xAA,0x01,0xBB,0x01,0xDB,0x01,0xBB,0x01,0xAA
.org 0x3E90
    .byte 0x01,0xBB,0x01,0xDB,0x01,0xBB,0x01,0xAA,0x01,0xBB,0x01,0xDB,0x01,0xBA,0x01,0xAB
.org 0x3EA0
    .byte 0x02,0xBB,0x01,0xB7,0x02,0x77,0x01,0xBB,0x01,0xB7,0x02,0x77,0x01,0xBB,0x01,0xB7
.org 0x3EB0
    .byte 0x02,0x77,0x01,0xBB,0x01,0xB8,0x02,0x88,0x02,0xBB,0x02,0x88,0x02,0xBB,0x02,0x88
.org 0x3EC0
    .byte 0x02,0xBB,0x02,0x88,0x02,0xBB,0x02,0x88,0x0C,0x77,0x01,0x87,0x03,0x77,0x03,0x88
.org 0x3ED0
    .byte 0x01,0x8B,0x03,0x88,0x01,0x8B,0x01,0x98,0x02,0x88,0x01,0xBB,0x01,0x89,0x01,0x98
.org 0x3EE0
    .byte 0x01,0x88,0x01,0xBB,0x08,0x77,0x01,0xB7,0x03,0x77,0x01,0xB7,0x03,0x77,0x01,0xBB
.org 0x3EF0
    .byte 0x03,0x77,0x01,0xBB,0x03,0x88,0x01,0xBB,0x03,0x88,0x01,0xBB,0x01,0xB8,0x02,0x88
.org 0x3F00
    .byte 0x18,0x77,0x08,0x88,0x18,0x77,0x01,0x88,0x03,0x77,0x04,0x88,0x19,0x77,0x01,0xB7
.org 0x3F10
    .byte 0x03,0x77,0x01,0xB7,0x03,0x77,0x03,0xCC,0x01,0x77,0x02,0xCC,0x01,0xFF,0x01,0x77
.org 0x3F20
    .byte 0x02,0xCC,0x01,0xFF,0x01,0x77,0x02,0xCC,0x01,0xFF,0x01,0x77,0x02,0xCC,0x01,0xFF
.org 0x3F30
    .byte 0x01,0x77,0x02,0xCC,0x01,0xFF,0x01,0x77,0x02,0xCC,0x01,0xFF,0x01,0x77,0x07,0xCC
.org 0x3F40
    .byte 0x01,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC
.org 0x3F50
    .byte 0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x01,0xFF,0x07,0xCC,0x01,0xCD,0x01,0xFF
.org 0x3F60
    .byte 0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF,0x02,0xCC,0x02,0xFF
.org 0x3F70
    .byte 0x02,0xCC,0x02,0xFF,0x02,0xCC,0x01,0xFF,0x03,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xDC
.org 0x3F80
    .byte 0x01,0xCC,0x01,0xFF,0x01,0xDD,0x01,0xDC,0x01,0xCC,0x01,0xFF,0x01,0xDD,0x01,0xDC
.org 0x3F90
    .byte 0x01,0xCC,0x01,0xFF,0x01,0xDD,0x01,0xDC,0x01,0xCC,0x01,0xFF,0x01,0xDD,0x01,0xDC
.org 0x3FA0
    .byte 0x01,0xCC,0x01,0xFF,0x01,0xDD,0x01,0xDC,0x01,0xCC,0x01,0xFF,0x01,0xDD,0x01,0xDC
.org 0x3FB0
    .byte 0x01,0xCC,0x02,0xDD,0x01,0xDC,0x22,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD
.org 0x3FC0
    .byte 0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC
.org 0x3FD0
    .byte 0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD,0x01,0xCC,0x01,0xCD,0x02,0xDD
.org 0x3FE0
    .byte 0x01,0xCC,0x01,0xCD,0x02,0xDD
.org 0x3FE6
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x3FF6
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x4006
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x4016
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x4026
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x4036
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01
.org 0x4046
    .byte 0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x30
.org 0x4056
    .byte 0x31,0x01,0x01,0x01,0x01,0x01,0x01,0x01,0x0A,0x0A,0x0A,0x32,0x33,0x0A,0x0A,0x0A
.org 0x4066
    .byte 0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A,0x0A
.org 0x4076
    .byte 0x0A,0x0A,0x0A,0x0A,0x0A,0x34,0x35,0x36,0x37,0x38,0x39,0x3A,0x0A,0x0A,0x0A,0x0A
.org 0x4086
    .byte 0x05,0x3B,0x3C,0x0D,0x0D,0x3D,0x3E,0x3F,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05
.org 0x4096
    .byte 0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x40,0x41,0x0F
.org 0x40A6
    .byte 0x0F,0x0F,0x42,0x43,0x05,0x05,0x05,0x05,0x05,0x05,0x44,0x45,0x19,0x19,0x46,0x05
.org 0x40B6
    .byte 0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x47,0x48,0x49,0x4A,0x4B,0x05,0x05,0x05
.org 0x40C6
    .byte 0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05,0x05
.org 0x40D6
    .byte 0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x4C
.org 0x40E6
    .byte 0x4D,0x0D,0x0D,0x0D,0x4E,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09
.org 0x40F6
    .byte 0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x09,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
.org 0x4106
    .byte 0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
.org 0x4116
    .byte 0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
.org 0x4126
    .byte 0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
.org 0x4136
    .byte 0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02
.org 0x4146
    .byte 0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x02,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08
.org 0x4156
    .byte 0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x08
.org 0x4166
    .byte 0x08,0x08,0x08,0x08,0x08,0x08,0x08,0x4F,0x50,0x51,0x52,0x08,0x08,0x08,0x08,0x08
.org 0x4176
    .byte 0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04
.org 0x4186
    .byte 0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x53,0x54,0x55,0x03
.org 0x4196
    .byte 0x03,0x03,0x56,0x57,0x58,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04
.org 0x41A6
    .byte 0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04,0x04
.org 0x41B6
    .byte 0x04,0x59,0x5A,0x5B,0x5C,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x5D,0x5E,0x04
.org 0x41C6
    .byte 0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x0B
.org 0x41D6
    .byte 0x0B,0x0B,0x0B,0x0B,0x0B,0x0B,0x5F,0x60,0x61,0x62,0x03,0x03,0x03,0x03,0x03,0x03
.org 0x41E6
    .byte 0x03,0x03,0x03,0x03,0x03,0x03,0x63,0x64,0x65,0x0C,0x0C,0x0C,0x0C,0x0C,0x0C,0x0C
.org 0x41F6
    .byte 0x0C,0x66,0x67,0x0C,0x0C,0x0C,0x0C,0x0C,0x68,0x69,0x6A,0x6B,0x6C,0x6D,0x03,0x03
.org 0x4206
    .byte 0x03,0x03,0x6E,0x6F,0x70,0x71,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x72
.org 0x4216
    .byte 0x03,0x73,0x74,0x0C,0x0C,0x0C,0x75,0x76,0x77,0x78,0x79,0x7A,0x0C,0x7B,0x7C,0x7D
.org 0x4226
    .byte 0x7E,0x03,0x03,0x03,0x03,0x7F,0x80,0x81,0x82,0x83,0x07,0x07,0x07,0x07,0x84,0x85
.org 0x4236
    .byte 0x86,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x03,0x87,0x88,0x0C,0x89,0x8A,0x8B
.org 0x4246
    .byte 0x8C,0x8D,0x8E,0x8F,0x90,0x91,0x92,0x93,0x94,0x95,0x96,0x97,0x98,0x07,0x07,0x07
.org 0x4256
    .byte 0x07,0x07,0x07,0x07,0x07,0x1A,0x99,0x9A,0x9B,0x9C,0x03,0x03,0x03,0x03,0x03,0x03
.org 0x4266
    .byte 0x03,0x03,0x03,0x03,0x9D,0x9E,0x9F,0xA0,0x1B,0xA1,0xA2,0xA3,0xA4,0xA5,0xA6,0x07
.org 0x4276
    .byte 0x07,0x07,0x07,0x07,0x07,0x07,0x07,0x07,0x07,0x07,0x1A,0xA7,0xA8,0xA9,0xAA,0xAB
.org 0x4286
    .byte 0xAC,0xAD,0xAE,0x03,0x03,0x03,0x03,0x03,0x03,0xAF,0x03,0x03,0x03,0xB0,0xB1,0xB2
.org 0x4296
    .byte 0x1B,0x1C,0x1D,0xB3,0xB4,0xB5,0xB6,0xB7,0x07,0x07,0x07,0x07,0x07,0x07,0x07,0x07
.org 0x42A6
    .byte 0x07,0xB8,0xB9,0xBA,0xBB,0xBC,0xBD,0xBE,0xBF,0xC0,0xC1,0xC2,0x03,0x03,0x03,0x03
.org 0x42B6
    .byte 0x03,0xC3,0xC4,0x03,0xC5,0xC6,0xC7,0xC8,0xC9,0xCA,0xCB,0xCC,0xCD,0xCE,0xCF,0xD0
.org 0x42C6
    .byte 0xD1,0xD2,0xD3,0xD4,0x1E,0x1E,0x07,0xD5,0x07,0x07,0xD6,0xD7,0xD8,0xD9,0xDA,0xDB
.org 0x42D6
    .byte 0xA3,0xA4,0xA4,0x14,0xAF,0x03,0x6E,0x03,0x6E,0xC3,0xB7,0x6E,0xD0,0x03,0x03,0x81
.org 0x42E6
    .byte 0x06,0x06,0x06,0x06,0x06,0x06,0xC3,0xD0,0x2D,0xD0,0x06,0x06,0x06,0x06,0x06,0x28
.org 0x42F6
    .byte 0x06,0xD2,0xCC,0xB1,0xDA,0xD9,0x1C,0x1D,0xCC,0xB5,0xCC,0x14,0xC3,0xC4,0x13,0xD2
.org 0x4306
    .byte 0x03,0xC3,0xB7,0xD1,0xC3,0xC4,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x12,0xD0
.org 0x4316
    .byte 0x13,0x26,0x06,0x06,0x06,0x06,0x2D,0x12,0x15,0xD0,0xCC,0xC7,0xC8,0xC9,0xCA,0xCB
.org 0x4326
    .byte 0xC6,0xC7,0xC8,0xAC,0xC3,0xB7,0xCF,0xD0,0xD3,0x2D,0x1F,0x12,0xC3,0x06,0x06,0x06
.org 0x4336
    .byte 0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x2D,0x17,0x06,0x06,0x06,0x06,0x2D,0xC3
.org 0x4346
    .byte 0x13,0xC3,0x06,0x06,0x06,0x06,0x06,0xD3,0x07,0x07,0x07,0x06,0xC3,0xD0,0x26,0xD0
.org 0x4356
    .byte 0x00,0x00,0x00,0x15,0x2D,0x00,0x00,0x2F,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06
.org 0x4366
    .byte 0x06,0x06,0x10,0x10,0x1F,0x10,0x13,0x26,0x12,0x26,0x06,0x06,0x06,0x06,0x06,0x06
.org 0x4376
    .byte 0x06,0xD4,0x07,0x07,0x26,0x06,0x2D,0x2F,0x23,0x20,0x00,0x20,0x00,0x20,0x21,0x20
.org 0x4386
    .byte 0x21,0x20,0x22,0x10,0x1F,0x22,0x23,0x2B,0x24,0x27,0x12,0x11,0x25,0x11,0x25,0x27
.org 0x4396
    .byte 0x12,0x28,0x24,0x22,0x23,0x10,0x1F,0x06,0x10,0x06,0x10,0xD4,0xD3,0x2F,0x00,0x00
.org 0x43A6
    .byte 0x17,0x00,0x26,0x27,0x12,0x28,0x13,0x28,0x13,0x27,0x12,0x00,0x26,0x2D,0x17,0x2D
.org 0x43B6
    .byte 0x29,0x06,0x2A,0x06,0x14,0x06,0x14,0x06,0x2A,0x06,0x29,0x2D,0x29,0x11,0x25,0x2B
.org 0x43C6
    .byte 0x13,0x2B,0x13,0x28,0x13,0x27,0x12,0x00,0x2C,0x00,0x2C,0x15,0x16,0x2D,0x17,0x2D
.org 0x43D6
    .byte 0x17,0x15,0x16,0x00,0x2C,0x2E,0x2C,0x00,0x0E,0x00,0x18,0x2F,0x2F,0x2F,0x21,0x06
.org 0x43E6
    .byte 0x18,0x06,0x06,0x06,0x14,0x06,0x14,0x06,0x17,0x2D,0x17,0x2D,0x17,0x15,0x16,0x00
.org 0x43F6
    .byte 0x00,0x00,0x00,0x00,0x18,0x00,0x0E,0x00,0x0E,0x00,0x18,0x00,0x00,0x00,0x00,0x00
.org 0x4406
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x2E,0x00,0x00,0x00,0x00,0x2F,0x2F,0x00,0x00,0x00
.org 0x4416
    .byte 0x0E,0x00,0x0E,0x00,0x0E,0x00,0x18,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4426
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4436
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4446
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4456
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4466
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4476
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4486
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x4496
    .byte 0x9B,0x07,0xAC,0x08,0xBD,0x09,0xCD,0x0A,0xDE,0x0C,0xED,0x0E,0x89,0x07,0x98,0x06
.org 0x44A6
    .byte 0x87,0x05,0x76,0x04,0x65,0x03,0x53,0x02,0xB8,0x0C,0x65,0x0A,0x43,0x08,0x54,0x06
.org 0x44B6
    RET ; main.c:100      RET
.org 0x44B7
    LDI16 RP1,0x000A ; main.c:104      LDI16 RP1,10
.org 0x44BB
    SUB16 RP3,RP1 ; main.c:105      SUB16 RP3,RP1
.org 0x44BD
    LDI16 RP1,0xA000 ; main.c:106      LDI16 RP1,0xA000
.org 0x44C1
    CMP16 RP3,RP1 ; main.c:107      CMP16 RP3,RP1
.org 0x44C3
    BHS +3 ; main.c:108      BHS +3
.org 0x44C5
    JMP 0x54F7 ; main.c:109      JMP __frame_fault
.org 0x44C8
    LDS16 RP0,[SP+4] ; main.c:110      LDS16 RP0,[SP+4]
.org 0x44CB
    STXI16 [RP3+0],RP0 ; main.c:111      STXI16 [RP3+0],RP0
.org 0x44CE
    LDS16 RP0,[SP+2] ; main.c:112      LDS16 RP0,[SP+2]
.org 0x44D1
    STXI16 [RP3+2],RP0 ; main.c:113      STXI16 [RP3+2],RP0
.org 0x44D4
    LDXI16 RP0,[RP3+0] ; main.c:116      LDXI16 RP0,[RP3+0]
.org 0x44D7
    LDI16 RP1,0x0000 ; main.c:117      LDI16 RP1,0x0000
.org 0x44DB
    CMP16 RP0,RP1 ; main.c:118      CMP16 RP0,RP1
.org 0x44DD
    BGE +10 ; main.c:119      BGE L_5
.org 0x44DF
    LDI16 RP0,0x0001 ; main.c:121      LDI16 RP0,0x0001
.org 0x44E3
    LDI R1,0x00 ; main.c:122      LDI R1,0
.org 0x44E6
    JMP 0x45BC ; main.c:123      JMP L_1
.org 0x44E9
    LDXI16 RP0,[RP3+2] ; main.c:125      LDXI16 RP0,[RP3+2]
.org 0x44EC
    LDI16 RP1,0x0000 ; main.c:126      LDI16 RP1,0x0000
.org 0x44F0
    CMP16 RP0,RP1 ; main.c:127      CMP16 RP0,RP1
.org 0x44F2
    BLT +31 ; main.c:128      BLT L_9
.org 0x44F4
    LDXI16 RP0,[RP3+2] ; main.c:130      LDXI16 RP0,[RP3+2]
.org 0x44F7
    LDI16 RP1,0x00F0 ; main.c:131      LDI16 RP1,0x00F0
.org 0x44FB
    CMP16 RP0,RP1 ; main.c:132      CMP16 RP0,RP1
.org 0x44FD
    LDI16 RP0,0x0001 ; main.c:133      LDI16 RP0,1
.org 0x4501
    BGE +4 ; main.c:134      BGE +4
.org 0x4503
    LDI16 RP0,0x0000 ; main.c:135      LDI16 RP0,0
.org 0x4507
    OR R0,R1 ; main.c:136      OR R0,R1
.org 0x4509
    LDI16 RP0,0x0000 ; main.c:137      LDI16 RP0,0
.org 0x450D
    BEQ +2 ; main.c:138      BEQ +2
.org 0x450F
    INC16 RP0 ; main.c:139      INC16 RP0
.org 0x4511
    JR +4 ; main.c:140      JR L_10
.org 0x4513
    LDI16 RP0,0x0001 ; main.c:142      LDI16 RP0,1
.org 0x4517
    OR R0,R1 ; main.c:144      OR R0,R1
.org 0x4519
    BEQ +10 ; main.c:145      BEQ L_7
.org 0x451B
    LDI16 RP0,0x0000 ; main.c:147      LDI16 RP0,0x0000
.org 0x451F
    LDI R1,0x00 ; main.c:148      LDI R1,0
.org 0x4522
    JMP 0x45BC ; main.c:149      JMP L_1
.org 0x4525
    LDXI16 RP0,[RP3+0] ; main.c:151      LDXI16 RP0,[RP3+0]
.org 0x4528
    SAR R1 ; main.c:152      SAR R1
.org 0x452A
    RCR R0 ; main.c:153      RCR R0
.org 0x452C
    SAR R1 ; main.c:154      SAR R1
.org 0x452E
    RCR R0 ; main.c:155      RCR R0
.org 0x4530
    SAR R1 ; main.c:156      SAR R1
.org 0x4532
    RCR R0 ; main.c:157      RCR R0
.org 0x4534
    PUSH16 RP0 ; main.c:158      PUSH16 RP0
.org 0x4536
    LDXI16 RP0,[RP3+2] ; main.c:159      LDXI16 RP0,[RP3+2]
.org 0x4539
    SAR R1 ; main.c:160      SAR R1
.org 0x453B
    RCR R0 ; main.c:161      RCR R0
.org 0x453D
    SAR R1 ; main.c:162      SAR R1
.org 0x453F
    RCR R0 ; main.c:163      RCR R0
.org 0x4541
    SAR R1 ; main.c:164      SAR R1
.org 0x4543
    RCR R0 ; main.c:165      RCR R0
.org 0x4545
    LDI R1,0x00 ; main.c:166      LDI R1,0
.org 0x4548
    PUSH16 RP0 ; main.c:167      PUSH16 RP0
.org 0x454A
    CALL 0x5DA8 ; main.c:168      CALL c_7465727261696E
.org 0x454D
    ADJSP +4 ; main.c:169      ADJSP +4
.org 0x454F
    LDI R1,0x00 ; main.c:170      LDI R1,0
.org 0x4552
    STXI [RP3+4],R0 ; main.c:171      STXI [RP3+4],R0
.org 0x4555
    LDXI R0,[RP3+4] ; main.c:172      LDXI R0,[RP3+4]
.org 0x4558
    LDI R1,0x00 ; main.c:173      LDI R1,0
.org 0x455B
    LDI16 RP1,0x0001 ; main.c:174      LDI16 RP1,0x0001
.org 0x455F
    CMP16 RP0,RP1 ; main.c:175      CMP16 RP0,RP1
.org 0x4561
    BEQ +34 ; main.c:176      BEQ L_13
.org 0x4563
    LDXI R0,[RP3+4] ; main.c:178      LDXI R0,[RP3+4]
.org 0x4566
    LDI R1,0x00 ; main.c:179      LDI R1,0
.org 0x4569
    LDI16 RP1,0x0002 ; main.c:180      LDI16 RP1,0x0002
.org 0x456D
    CMP16 RP0,RP1 ; main.c:181      CMP16 RP0,RP1
.org 0x456F
    LDI16 RP0,0x0001 ; main.c:182      LDI16 RP0,1
.org 0x4573
    BEQ +4 ; main.c:183      BEQ +4
.org 0x4575
    LDI16 RP0,0x0000 ; main.c:184      LDI16 RP0,0
.org 0x4579
    OR R0,R1 ; main.c:185      OR R0,R1
.org 0x457B
    LDI16 RP0,0x0000 ; main.c:186      LDI16 RP0,0
.org 0x457F
    BEQ +2 ; main.c:187      BEQ +2
.org 0x4581
    INC16 RP0 ; main.c:188      INC16 RP0
.org 0x4583
    JR +4 ; main.c:189      JR L_14
.org 0x4585
    LDI16 RP0,0x0001 ; main.c:191      LDI16 RP0,1
.org 0x4589
    OR R0,R1 ; main.c:193      OR R0,R1
.org 0x458B
    BNE +34 ; main.c:194      BNE L_11
.org 0x458D
    LDXI R0,[RP3+4] ; main.c:196      LDXI R0,[RP3+4]
.org 0x4590
    LDI R1,0x00 ; main.c:197      LDI R1,0
.org 0x4593
    LDI16 RP1,0x0007 ; main.c:198      LDI16 RP1,0x0007
.org 0x4597
    CMP16 RP0,RP1 ; main.c:199      CMP16 RP0,RP1
.org 0x4599
    LDI16 RP0,0x0001 ; main.c:200      LDI16 RP0,1
.org 0x459D
    BEQ +4 ; main.c:201      BEQ +4
.org 0x459F
    LDI16 RP0,0x0000 ; main.c:202      LDI16 RP0,0
.org 0x45A3
    OR R0,R1 ; main.c:203      OR R0,R1
.org 0x45A5
    LDI16 RP0,0x0000 ; main.c:204      LDI16 RP0,0
.org 0x45A9
    BEQ +2 ; main.c:205      BEQ +2
.org 0x45AB
    INC16 RP0 ; main.c:206      INC16 RP0
.org 0x45AD
    JR +4 ; main.c:207      JR L_12
.org 0x45AF
    LDI16 RP0,0x0001 ; main.c:209      LDI16 RP0,1
.org 0x45B3
    LDI R1,0x00 ; main.c:211      LDI R1,0
.org 0x45B6
    JR +4 ; main.c:212      JR L_1
.org 0x45B8
    LDI16 RP0,0x0000 ; main.c:214      LDI16 RP0,0
.org 0x45BC
    LDI16 RP1,0x000A ; main.c:216      LDI16 RP1,10
.org 0x45C0
    ADD16 RP3,RP1 ; main.c:217      ADD16 RP3,RP1
.org 0x45C2
    RET ; main.c:218      RET
.org 0x45C3
    LDI16 RP1,0x0010 ; main.c:222      LDI16 RP1,16
.org 0x45C7
    SUB16 RP3,RP1 ; main.c:223      SUB16 RP3,RP1
.org 0x45C9
    LDI16 RP1,0xA000 ; main.c:224      LDI16 RP1,0xA000
.org 0x45CD
    CMP16 RP3,RP1 ; main.c:225      CMP16 RP3,RP1
.org 0x45CF
    BHS +3 ; main.c:226      BHS +3
.org 0x45D1
    JMP 0x54F7 ; main.c:227      JMP __frame_fault
.org 0x45D4
    LDS16 RP0,[SP+4] ; main.c:228      LDS16 RP0,[SP+4]
.org 0x45D7
    STXI16 [RP3+0],RP0 ; main.c:229      STXI16 [RP3+0],RP0
.org 0x45DA
    LDS16 RP0,[SP+2] ; main.c:230      LDS16 RP0,[SP+2]
.org 0x45DD
    STXI [RP3+2],R0 ; main.c:231      STXI [RP3+2],R0
.org 0x45E0
    LDXI R0,[RP3+2] ; main.c:241      LDXI R0,[RP3+2]
.org 0x45E3
    LDI R1,0x00 ; main.c:242      LDI R1,0
.org 0x45E6
    OR R0,R1 ; main.c:243      OR R0,R1
.org 0x45E8
    BEQ +11 ; main.c:244      BEQ L_26
.org 0x45EA
    LDI16 RP0,0x0004 ; main.c:246      LDI16 RP0,0x0004
.org 0x45EE
    LDI R1,0x00 ; main.c:247      LDI R1,0
.org 0x45F1
    ST [0x9693],R0 ; main.c:248      ST [g_queued_106+0],R0
.org 0x45F5
    LD R0,[0x9638] ; main.c:250      LD R0,[c_67726F756E646564]
.org 0x45F9
    LDI R1,0x00 ; main.c:251      LDI R1,0
.org 0x45FC
    OR R0,R1 ; main.c:252      OR R0,R1
.org 0x45FE
    BEQ +13 ; main.c:253      BEQ L_28
.org 0x4600
    LDI16 RP0,0x0004 ; main.c:255      LDI16 RP0,0x0004
.org 0x4604
    LDI R1,0x00 ; main.c:256      LDI R1,0
.org 0x4607
    ST [0x9692],R0 ; main.c:257      ST [g_grace_105+0],R0
.org 0x460B
    JR +31 ; main.c:258      JR L_29
.org 0x460D
    LD R0,[0x9692] ; main.c:260      LD R0,[g_grace_105]
.org 0x4611
    LDI R1,0x00 ; main.c:261      LDI R1,0
.org 0x4614
    OR R0,R1 ; main.c:262      OR R0,R1
.org 0x4616
    BEQ +20 ; main.c:263      BEQ L_30
.org 0x4618
    LD R0,[0x9692] ; main.c:265      LD R0,[g_grace_105]
.org 0x461C
    LDI R1,0x00 ; main.c:266      LDI R1,0
.org 0x461F
    MOV16 RP2,RP0 ; main.c:267      MOV16 RP2,RP0
.org 0x4621
    DEC16 RP0 ; main.c:268      DEC16 RP0
.org 0x4623
    LDI R1,0x00 ; main.c:269      LDI R1,0
.org 0x4626
    ST [0x9692],R0 ; main.c:270      ST [g_grace_105+0],R0
.org 0x462A
    MOV16 RP0,RP2 ; main.c:271      MOV16 RP0,RP2
.org 0x462C
    LD R0,[0x9693] ; main.c:274      LD R0,[g_queued_106]
.org 0x4630
    LDI R1,0x00 ; main.c:275      LDI R1,0
.org 0x4633
    OR R0,R1 ; main.c:276      OR R0,R1
.org 0x4635
    BEQ +20 ; main.c:277      BEQ L_32
.org 0x4637
    LD R0,[0x9693] ; main.c:279      LD R0,[g_queued_106]
.org 0x463B
    LDI R1,0x00 ; main.c:280      LDI R1,0
.org 0x463E
    MOV16 RP2,RP0 ; main.c:281      MOV16 RP2,RP0
.org 0x4640
    DEC16 RP0 ; main.c:282      DEC16 RP0
.org 0x4642
    LDI R1,0x00 ; main.c:283      LDI R1,0
.org 0x4645
    ST [0x9693],R0 ; main.c:284      ST [g_queued_106+0],R0
.org 0x4649
    MOV16 RP0,RP2 ; main.c:285      MOV16 RP0,RP2
.org 0x464B
    LDXI16 RP0,[RP3+0] ; main.c:287      LDXI16 RP0,[RP3+0]
.org 0x464E
    ANDI R0,0x01 ; main.c:288      ANDI R0,1
.org 0x4651
    LDI R1,0x00 ; main.c:289      LDI R1,0
.org 0x4654
    OR R0,R1 ; main.c:290      OR R0,R1
.org 0x4656
    BEQ +6 ; main.c:291      BEQ L_34
.org 0x4658
    LDI16 RP0,0x0034 ; main.c:293      LDI16 RP0,0x0034
.org 0x465C
    JR +4 ; main.c:294      JR L_35
.org 0x465E
    LDI16 RP0,0x0028 ; main.c:296      LDI16 RP0,0x0028
.org 0x4662
    LDI R1,0x00 ; main.c:298      LDI R1,0
.org 0x4665
    STXI [RP3+15],R0 ; main.c:299      STXI [RP3+15],R0
.org 0x4668
    LDXI16 RP0,[RP3+0] ; main.c:300      LDXI16 RP0,[RP3+0]
.org 0x466B
    ANDI R0,0x40 ; main.c:301      ANDI R0,64
.org 0x466E
    LDI R1,0x00 ; main.c:302      LDI R1,0
.org 0x4671
    OR R0,R1 ; main.c:303      OR R0,R1
.org 0x4673
    BEQ +82 ; main.c:304      BEQ L_36
.org 0x4675
    LD16 RP0,[0x962D] ; main.c:306      LD16 RP0,[c_7678]
.org 0x4679
    LDI16 RP1,0x0000 ; main.c:307      LDI16 RP1,0x0000
.org 0x467D
    CMP16 RP0,RP1 ; main.c:308      CMP16 RP0,RP1
.org 0x467F
    BLE +16 ; main.c:309      BLE L_39
.org 0x4681
    LD16 RP0,[0x962D] ; main.c:311      LD16 RP0,[c_7678]
.org 0x4685
    LDI16 RP1,0x0007 ; main.c:312      LDI16 RP1,0x0007
.org 0x4689
    SUB16 RP0,RP1 ; main.c:313      SUB16 RP0,RP1
.org 0x468B
    ST16 [0x962D],RP0 ; main.c:314      ST16 [c_7678+0],RP0
.org 0x468F
    JR +40 ; main.c:315      JR L_40
.org 0x4691
    LD16 RP0,[0x962D] ; main.c:317      LD16 RP0,[c_7678]
.org 0x4695
    PUSH16 RP0 ; main.c:318      PUSH16 RP0
.org 0x4697
    LDXI R0,[RP3+15] ; main.c:319      LDXI R0,[RP3+15]
.org 0x469A
    LDI R1,0x00 ; main.c:320      LDI R1,0
.org 0x469D
    NOT R0 ; main.c:321      NOT R0
.org 0x469F
    NOT R1 ; main.c:322      NOT R1
.org 0x46A1
    INC16 RP0 ; main.c:323      INC16 RP0
.org 0x46A3
    MOV16 RP1,RP0 ; main.c:324      MOV16 RP1,RP0
.org 0x46A5
    POP16 RP0 ; main.c:325      POP16 RP0
.org 0x46A7
    CMP16 RP0,RP1 ; main.c:326      CMP16 RP0,RP1
.org 0x46A9
    BLE +14 ; main.c:327      BLE L_41
.org 0x46AB
    LD16 RP0,[0x962D] ; main.c:329      LD16 RP0,[c_7678]
.org 0x46AF
    LDI16 RP1,0x0005 ; main.c:330      LDI16 RP1,0x0005
.org 0x46B3
    SUB16 RP0,RP1 ; main.c:331      SUB16 RP0,RP1
.org 0x46B5
    ST16 [0x962D],RP0 ; main.c:332      ST16 [c_7678+0],RP0
.org 0x46B9
    LDI16 RP0,0x0001 ; main.c:335      LDI16 RP0,0x0001
.org 0x46BD
    LDI R1,0x00 ; main.c:336      LDI R1,0
.org 0x46C0
    ST [0x9639],R0 ; main.c:337      ST [c_66616365+0],R0
.org 0x46C4
    JMP 0x4759 ; main.c:339      JMP L_37
.org 0x46C7
    LDXI16 RP0,[RP3+0] ; main.c:341      LDXI16 RP0,[RP3+0]
.org 0x46CA
    ANDI R0,0x80 ; main.c:342      ANDI R0,128
.org 0x46CD
    LDI R1,0x00 ; main.c:343      LDI R1,0
.org 0x46D0
    OR R0,R1 ; main.c:344      OR R0,R1
.org 0x46D2
    BEQ +69 ; main.c:345      BEQ L_43
.org 0x46D4
    LD16 RP0,[0x962D] ; main.c:347      LD16 RP0,[c_7678]
.org 0x46D8
    LDI16 RP1,0x0000 ; main.c:348      LDI16 RP1,0x0000
.org 0x46DC
    CMP16 RP0,RP1 ; main.c:349      CMP16 RP0,RP1
.org 0x46DE
    BGE +16 ; main.c:350      BGE L_46
.org 0x46E0
    LD16 RP0,[0x962D] ; main.c:352      LD16 RP0,[c_7678]
.org 0x46E4
    LDI16 RP1,0x0007 ; main.c:353      LDI16 RP1,0x0007
.org 0x46E8
    ADD16 RP0,RP1 ; main.c:354      ADD16 RP0,RP1
.org 0x46EA
    ST16 [0x962D],RP0 ; main.c:355      ST16 [c_7678+0],RP0
.org 0x46EE
    JR +28 ; main.c:356      JR L_47
.org 0x46F0
    LD16 RP0,[0x962D] ; main.c:358      LD16 RP0,[c_7678]
.org 0x46F4
    LDXI R2,[RP3+15] ; main.c:359      LDXI R2,[RP3+15]
.org 0x46F7
    LDI R3,0x00 ; main.c:360      LDI R3,0
.org 0x46FA
    CMP16 RP0,RP1 ; main.c:361      CMP16 RP0,RP1
.org 0x46FC
    BGE +14 ; main.c:362      BGE L_48
.org 0x46FE
    LD16 RP0,[0x962D] ; main.c:364      LD16 RP0,[c_7678]
.org 0x4702
    LDI16 RP1,0x0005 ; main.c:365      LDI16 RP1,0x0005
.org 0x4706
    ADD16 RP0,RP1 ; main.c:366      ADD16 RP0,RP1
.org 0x4708
    ST16 [0x962D],RP0 ; main.c:367      ST16 [c_7678+0],RP0
.org 0x470C
    LDI16 RP0,0x0000 ; main.c:370      LDI16 RP0,0x0000
.org 0x4710
    LDI R1,0x00 ; main.c:371      LDI R1,0
.org 0x4713
    ST [0x9639],R0 ; main.c:372      ST [c_66616365+0],R0
.org 0x4717
    JR +64 ; main.c:374      JR L_44
.org 0x4719
    LD16 RP0,[0x962D] ; main.c:376      LD16 RP0,[c_7678]
.org 0x471D
    LDI16 RP1,0x0005 ; main.c:377      LDI16 RP1,0x0005
.org 0x4721
    CMP16 RP0,RP1 ; main.c:378      CMP16 RP0,RP1
.org 0x4723
    BLE +16 ; main.c:379      BLE L_51
.org 0x4725
    LD16 RP0,[0x962D] ; main.c:381      LD16 RP0,[c_7678]
.org 0x4729
    LDI16 RP1,0x0005 ; main.c:382      LDI16 RP1,0x0005
.org 0x472D
    SUB16 RP0,RP1 ; main.c:383      SUB16 RP0,RP1
.org 0x472F
    ST16 [0x962D],RP0 ; main.c:384      ST16 [c_7678+0],RP0
.org 0x4733
    JR +36 ; main.c:385      JR L_52
.org 0x4735
    LD16 RP0,[0x962D] ; main.c:387      LD16 RP0,[c_7678]
.org 0x4739
    LDI16 RP1,0xFFFB ; main.c:388      LDI16 RP1,0xFFFB
.org 0x473D
    CMP16 RP0,RP1 ; main.c:389      CMP16 RP0,RP1
.org 0x473F
    BGE +16 ; main.c:390      BGE L_53
.org 0x4741
    LD16 RP0,[0x962D] ; main.c:392      LD16 RP0,[c_7678]
.org 0x4745
    LDI16 RP1,0x0005 ; main.c:393      LDI16 RP1,0x0005
.org 0x4749
    ADD16 RP0,RP1 ; main.c:394      ADD16 RP0,RP1
.org 0x474B
    ST16 [0x962D],RP0 ; main.c:395      ST16 [c_7678+0],RP0
.org 0x474F
    JR +8 ; main.c:396      JR L_54
.org 0x4751
    LDI16 RP0,0x0000 ; main.c:398      LDI16 RP0,0x0000
.org 0x4755
    ST16 [0x962D],RP0 ; main.c:399      ST16 [c_7678+0],RP0
.org 0x4759
    LD16 RP0,[0x962D] ; main.c:405      LD16 RP0,[c_7678]
.org 0x475D
    LDXI R2,[RP3+15] ; main.c:406      LDXI R2,[RP3+15]
.org 0x4760
    LDI R3,0x00 ; main.c:407      LDI R3,0
.org 0x4763
    CMP16 RP0,RP1 ; main.c:408      CMP16 RP0,RP1
.org 0x4765
    BLE +10 ; main.c:409      BLE L_55
.org 0x4767
    LDXI R0,[RP3+15] ; main.c:411      LDXI R0,[RP3+15]
.org 0x476A
    LDI R1,0x00 ; main.c:412      LDI R1,0
.org 0x476D
    ST16 [0x962D],RP0 ; main.c:413      ST16 [c_7678+0],RP0
.org 0x4771
    LD16 RP0,[0x962D] ; main.c:415      LD16 RP0,[c_7678]
.org 0x4775
    PUSH16 RP0 ; main.c:416      PUSH16 RP0
.org 0x4777
    LDXI R0,[RP3+15] ; main.c:417      LDXI R0,[RP3+15]
.org 0x477A
    LDI R1,0x00 ; main.c:418      LDI R1,0
.org 0x477D
    NOT R0 ; main.c:419      NOT R0
.org 0x477F
    NOT R1 ; main.c:420      NOT R1
.org 0x4781
    INC16 RP0 ; main.c:421      INC16 RP0
.org 0x4783
    MOV16 RP1,RP0 ; main.c:422      MOV16 RP1,RP0
.org 0x4785
    POP16 RP0 ; main.c:423      POP16 RP0
.org 0x4787
    CMP16 RP0,RP1 ; main.c:424      CMP16 RP0,RP1
.org 0x4789
    BGE +16 ; main.c:425      BGE L_57
.org 0x478B
    LDXI R0,[RP3+15] ; main.c:427      LDXI R0,[RP3+15]
.org 0x478E
    LDI R1,0x00 ; main.c:428      LDI R1,0
.org 0x4791
    NOT R0 ; main.c:429      NOT R0
.org 0x4793
    NOT R1 ; main.c:430      NOT R1
.org 0x4795
    INC16 RP0 ; main.c:431      INC16 RP0
.org 0x4797
    ST16 [0x962D],RP0 ; main.c:432      ST16 [c_7678+0],RP0
.org 0x479B
    LD R0,[0x9693] ; main.c:434      LD R0,[g_queued_106]
.org 0x479F
    LDI R1,0x00 ; main.c:435      LDI R1,0
.org 0x47A2
    OR R0,R1 ; main.c:436      OR R0,R1
.org 0x47A4
    BEQ +19 ; main.c:437      BEQ L_61
.org 0x47A6
    LD R0,[0x9692] ; main.c:439      LD R0,[g_grace_105]
.org 0x47AA
    LDI R1,0x00 ; main.c:440      LDI R1,0
.org 0x47AD
    OR R0,R1 ; main.c:441      OR R0,R1
.org 0x47AF
    LDI16 RP0,0x0000 ; main.c:442      LDI16 RP0,0
.org 0x47B3
    BEQ +2 ; main.c:443      BEQ +2
.org 0x47B5
    INC16 RP0 ; main.c:444      INC16 RP0
.org 0x47B7
    JR +4 ; main.c:445      JR L_62
.org 0x47B9
    LDI16 RP0,0x0000 ; main.c:447      LDI16 RP0,0
.org 0x47BD
    OR R0,R1 ; main.c:449      OR R0,R1
.org 0x47BF
    BEQ +64 ; main.c:450      BEQ L_59
.org 0x47C1
    LDI16 RP0,0xFF90 ; main.c:452      LDI16 RP0,0xFF90
.org 0x47C5
    ST16 [0x962F],RP0 ; main.c:453      ST16 [c_7679+0],RP0
.org 0x47C9
    LDI16 RP0,0x0000 ; main.c:454      LDI16 RP0,0x0000
.org 0x47CD
    LDI R1,0x00 ; main.c:455      LDI R1,0
.org 0x47D0
    ST [0x9638],R0 ; main.c:456      ST [c_67726F756E646564+0],R0
.org 0x47D4
    LDI16 RP0,0x0000 ; main.c:457      LDI16 RP0,0x0000
.org 0x47D8
    LDI R1,0x00 ; main.c:458      LDI R1,0
.org 0x47DB
    ST [0x9692],R0 ; main.c:459      ST [g_grace_105+0],R0
.org 0x47DF
    LDI16 RP0,0x0000 ; main.c:460      LDI16 RP0,0x0000
.org 0x47E3
    LDI R1,0x00 ; main.c:461      LDI R1,0
.org 0x47E6
    ST [0x9693],R0 ; main.c:462      ST [g_queued_106+0],R0
.org 0x47EA
    LDI16 RP0,0x0002 ; main.c:463      LDI16 RP0,0x0002
.org 0x47EE
    LDI R1,0x00 ; main.c:464      LDI R1,0
.org 0x47F1
    PUSH16 RP0 ; main.c:465      PUSH16 RP0
.org 0x47F3
    LDI16 RP0,0x000A ; main.c:466      LDI16 RP0,0x000A
.org 0x47F7
    LDI R1,0x00 ; main.c:467      LDI R1,0
.org 0x47FA
    PUSH16 RP0 ; main.c:468      PUSH16 RP0
.org 0x47FC
    CALL 0x1251 ; main.c:469      CALL c_736F756E64
.org 0x47FF
    ADJSP +4 ; main.c:470      ADJSP +4
.org 0x4801
    LD16 RP0,[0x962F] ; main.c:473      LD16 RP0,[c_7679]
.org 0x4805
    LDI16 RP1,0xFFBE ; main.c:474      LDI16 RP1,0xFFBE
.org 0x4809
    CMP16 RP0,RP1 ; main.c:475      CMP16 RP0,RP1
.org 0x480B
    BGE +31 ; main.c:476      BGE L_66
.org 0x480D
    LDXI16 RP0,[RP3+0] ; main.c:478      LDXI16 RP0,[RP3+0]
.org 0x4810
    LDI R0,0x00 ; main.c:479      LDI R0,0
.org 0x4813
    ANDI R1,0x01 ; main.c:480      ANDI R1,1
.org 0x4816
    OR R0,R1 ; main.c:481      OR R0,R1
.org 0x4818
    LDI16 RP0,0x0000 ; main.c:482      LDI16 RP0,0
.org 0x481C
    BNE +2 ; main.c:483      BNE +2
.org 0x481E
    INC16 RP0 ; main.c:484      INC16 RP0
.org 0x4820
    OR R0,R1 ; main.c:485      OR R0,R1
.org 0x4822
    LDI16 RP0,0x0000 ; main.c:486      LDI16 RP0,0
.org 0x4826
    BEQ +2 ; main.c:487      BEQ +2
.org 0x4828
    INC16 RP0 ; main.c:488      INC16 RP0
.org 0x482A
    JR +4 ; main.c:489      JR L_67
.org 0x482C
    LDI16 RP0,0x0000 ; main.c:491      LDI16 RP0,0
.org 0x4830
    OR R0,R1 ; main.c:493      OR R0,R1
.org 0x4832
    BEQ +8 ; main.c:494      BEQ L_64
.org 0x4834
    LDI16 RP0,0xFFBE ; main.c:496      LDI16 RP0,0xFFBE
.org 0x4838
    ST16 [0x962F],RP0 ; main.c:497      ST16 [c_7679+0],RP0
.org 0x483C
    LD16 RP0,[0x962F] ; main.c:499      LD16 RP0,[c_7679]
.org 0x4840
    LDI16 RP1,0x0005 ; main.c:500      LDI16 RP1,0x0005
.org 0x4844
    ADD16 RP0,RP1 ; main.c:501      ADD16 RP0,RP1
.org 0x4846
    ST16 [0x962F],RP0 ; main.c:502      ST16 [c_7679+0],RP0
.org 0x484A
    LD16 RP0,[0x962F] ; main.c:503      LD16 RP0,[c_7679]
.org 0x484E
    LDI16 RP1,0x0050 ; main.c:504      LDI16 RP1,0x0050
.org 0x4852
    CMP16 RP0,RP1 ; main.c:505      CMP16 RP0,RP1
.org 0x4854
    BLE +8 ; main.c:506      BLE L_68
.org 0x4856
    LDI16 RP0,0x0050 ; main.c:508      LDI16 RP0,0x0050
.org 0x485A
    ST16 [0x962F],RP0 ; main.c:509      ST16 [c_7679+0],RP0
.org 0x485E
    LD16 RP0,[0x962B] ; main.c:511      LD16 RP0,[c_7079]
.org 0x4862
    ST16 [0x9685],RP0 ; main.c:512      ST16 [c_6F6C647079+0],RP0
.org 0x4866
    LD16 RP0,[0x9629] ; main.c:513      LD16 RP0,[c_7078]
.org 0x486A
    LDI R2,0x04 ; main.c:514      LDI R2,4
.org 0x486D
    SAR R1 ; main.c:516      SAR R1
.org 0x486F
    RCR R0 ; main.c:517      RCR R0
.org 0x4871
    DEC R2 ; main.c:518      DEC R2
.org 0x4873
    BNE -8 ; main.c:519      BNE L_70
.org 0x4875
    STXI16 [RP3+3],RP0 ; main.c:520      STXI16 [RP3+3],RP0
.org 0x4878
    LD16 RP0,[0x962B] ; main.c:521      LD16 RP0,[c_7079]
.org 0x487C
    LDI R2,0x04 ; main.c:522      LDI R2,4
.org 0x487F
    SAR R1 ; main.c:524      SAR R1
.org 0x4881
    RCR R0 ; main.c:525      RCR R0
.org 0x4883
    DEC R2 ; main.c:526      DEC R2
.org 0x4885
    BNE -8 ; main.c:527      BNE L_71
.org 0x4887
    STXI16 [RP3+5],RP0 ; main.c:528      STXI16 [RP3+5],RP0
.org 0x488A
    LD16 RP0,[0x9629] ; main.c:529      LD16 RP0,[c_7078]
.org 0x488E
    LD16 RP1,[0x962D] ; main.c:530      LD16 RP1,[c_7678]
.org 0x4892
    ADD16 RP0,RP1 ; main.c:531      ADD16 RP0,RP1
.org 0x4894
    LDI R2,0x04 ; main.c:532      LDI R2,4
.org 0x4897
    SAR R1 ; main.c:534      SAR R1
.org 0x4899
    RCR R0 ; main.c:535      RCR R0
.org 0x489B
    DEC R2 ; main.c:536      DEC R2
.org 0x489D
    BNE -8 ; main.c:537      BNE L_72
.org 0x489F
    STXI16 [RP3+7],RP0 ; main.c:538      STXI16 [RP3+7],RP0
.org 0x48A2
    LD16 RP0,[0x962D] ; main.c:539      LD16 RP0,[c_7678]
.org 0x48A6
    LDI16 RP1,0x0000 ; main.c:540      LDI16 RP1,0x0000
.org 0x48AA
    CMP16 RP0,RP1 ; main.c:541      CMP16 RP0,RP1
.org 0x48AC
    BLE +84 ; main.c:542      BLE L_75
.org 0x48AE
    LDXI16 RP0,[RP3+7] ; main.c:544      LDXI16 RP0,[RP3+7]
.org 0x48B1
    LDI16 RP1,0x000D ; main.c:545      LDI16 RP1,0x000D
.org 0x48B5
    ADD16 RP0,RP1 ; main.c:546      ADD16 RP0,RP1
.org 0x48B7
    PUSH16 RP0 ; main.c:547      PUSH16 RP0
.org 0x48B9
    LDXI16 RP0,[RP3+5] ; main.c:548      LDXI16 RP0,[RP3+5]
.org 0x48BC
    INC16 RP0 ; main.c:549      INC16 RP0
.org 0x48BE
    INC16 RP0 ; main.c:550      INC16 RP0
.org 0x48C0
    PUSH16 RP0 ; main.c:551      PUSH16 RP0
.org 0x48C2
    CALL 0x44B7 ; main.c:552      CALL c_736F6C6964
.org 0x48C5
    ADJSP +4 ; main.c:553      ADJSP +4
.org 0x48C7
    OR R0,R1 ; main.c:554      OR R0,R1
.org 0x48C9
    BNE +39 ; main.c:555      BNE L_77
.org 0x48CB
    LDXI16 RP0,[RP3+7] ; main.c:557      LDXI16 RP0,[RP3+7]
.org 0x48CE
    LDI16 RP1,0x000D ; main.c:558      LDI16 RP1,0x000D
.org 0x48D2
    ADD16 RP0,RP1 ; main.c:559      ADD16 RP0,RP1
.org 0x48D4
    PUSH16 RP0 ; main.c:560      PUSH16 RP0
.org 0x48D6
    LDXI16 RP0,[RP3+5] ; main.c:561      LDXI16 RP0,[RP3+5]
.org 0x48D9
    LDI16 RP1,0x000E ; main.c:562      LDI16 RP1,0x000E
.org 0x48DD
    ADD16 RP0,RP1 ; main.c:563      ADD16 RP0,RP1
.org 0x48DF
    PUSH16 RP0 ; main.c:564      PUSH16 RP0
.org 0x48E1
    CALL 0x44B7 ; main.c:565      CALL c_736F6C6964
.org 0x48E4
    ADJSP +4 ; main.c:566      ADJSP +4
.org 0x48E6
    OR R0,R1 ; main.c:567      OR R0,R1
.org 0x48E8
    LDI16 RP0,0x0000 ; main.c:568      LDI16 RP0,0
.org 0x48EC
    BEQ +2 ; main.c:569      BEQ +2
.org 0x48EE
    INC16 RP0 ; main.c:570      INC16 RP0
.org 0x48F0
    JR +4 ; main.c:571      JR L_78
.org 0x48F2
    LDI16 RP0,0x0001 ; main.c:573      LDI16 RP0,1
.org 0x48F6
    OR R0,R1 ; main.c:575      OR R0,R1
.org 0x48F8
    LDI16 RP0,0x0000 ; main.c:576      LDI16 RP0,0
.org 0x48FC
    BEQ +2 ; main.c:577      BEQ +2
.org 0x48FE
    INC16 RP0 ; main.c:578      INC16 RP0
.org 0x4900
    JR +4 ; main.c:579      JR L_76
.org 0x4902
    LDI16 RP0,0x0000 ; main.c:581      LDI16 RP0,0
.org 0x4906
    OR R0,R1 ; main.c:583      OR R0,R1
.org 0x4908
    BEQ +8 ; main.c:584      BEQ L_73
.org 0x490A
    LDI16 RP0,0x0000 ; main.c:586      LDI16 RP0,0x0000
.org 0x490E
    ST16 [0x962D],RP0 ; main.c:587      ST16 [c_7678+0],RP0
.org 0x4912
    LD16 RP0,[0x962D] ; main.c:589      LD16 RP0,[c_7678]
.org 0x4916
    LDI16 RP1,0x0000 ; main.c:590      LDI16 RP1,0x0000
.org 0x491A
    CMP16 RP0,RP1 ; main.c:591      CMP16 RP0,RP1
.org 0x491C
    BGE +80 ; main.c:592      BGE L_81
.org 0x491E
    LDXI16 RP0,[RP3+7] ; main.c:594      LDXI16 RP0,[RP3+7]
.org 0x4921
    INC16 RP0 ; main.c:595      INC16 RP0
.org 0x4923
    INC16 RP0 ; main.c:596      INC16 RP0
.org 0x4925
    PUSH16 RP0 ; main.c:597      PUSH16 RP0
.org 0x4927
    LDXI16 RP0,[RP3+5] ; main.c:598      LDXI16 RP0,[RP3+5]
.org 0x492A
    INC16 RP0 ; main.c:599      INC16 RP0
.org 0x492C
    INC16 RP0 ; main.c:600      INC16 RP0
.org 0x492E
    PUSH16 RP0 ; main.c:601      PUSH16 RP0
.org 0x4930
    CALL 0x44B7 ; main.c:602      CALL c_736F6C6964
.org 0x4933
    ADJSP +4 ; main.c:603      ADJSP +4
.org 0x4935
    OR R0,R1 ; main.c:604      OR R0,R1
.org 0x4937
    BNE +37 ; main.c:605      BNE L_83
.org 0x4939
    LDXI16 RP0,[RP3+7] ; main.c:607      LDXI16 RP0,[RP3+7]
.org 0x493C
    INC16 RP0 ; main.c:608      INC16 RP0
.org 0x493E
    INC16 RP0 ; main.c:609      INC16 RP0
.org 0x4940
    PUSH16 RP0 ; main.c:610      PUSH16 RP0
.org 0x4942
    LDXI16 RP0,[RP3+5] ; main.c:611      LDXI16 RP0,[RP3+5]
.org 0x4945
    LDI16 RP1,0x000E ; main.c:612      LDI16 RP1,0x000E
.org 0x4949
    ADD16 RP0,RP1 ; main.c:613      ADD16 RP0,RP1
.org 0x494B
    PUSH16 RP0 ; main.c:614      PUSH16 RP0
.org 0x494D
    CALL 0x44B7 ; main.c:615      CALL c_736F6C6964
.org 0x4950
    ADJSP +4 ; main.c:616      ADJSP +4
.org 0x4952
    OR R0,R1 ; main.c:617      OR R0,R1
.org 0x4954
    LDI16 RP0,0x0000 ; main.c:618      LDI16 RP0,0
.org 0x4958
    BEQ +2 ; main.c:619      BEQ +2
.org 0x495A
    INC16 RP0 ; main.c:620      INC16 RP0
.org 0x495C
    JR +4 ; main.c:621      JR L_84
.org 0x495E
    LDI16 RP0,0x0001 ; main.c:623      LDI16 RP0,1
.org 0x4962
    OR R0,R1 ; main.c:625      OR R0,R1
.org 0x4964
    LDI16 RP0,0x0000 ; main.c:626      LDI16 RP0,0
.org 0x4968
    BEQ +2 ; main.c:627      BEQ +2
.org 0x496A
    INC16 RP0 ; main.c:628      INC16 RP0
.org 0x496C
    JR +4 ; main.c:629      JR L_82
.org 0x496E
    LDI16 RP0,0x0000 ; main.c:631      LDI16 RP0,0
.org 0x4972
    OR R0,R1 ; main.c:633      OR R0,R1
.org 0x4974
    BEQ +8 ; main.c:634      BEQ L_79
.org 0x4976
    LDI16 RP0,0x0000 ; main.c:636      LDI16 RP0,0x0000
.org 0x497A
    ST16 [0x962D],RP0 ; main.c:637      ST16 [c_7678+0],RP0
.org 0x497E
    LD16 RP0,[0x9629] ; main.c:639      LD16 RP0,[c_7078]
.org 0x4982
    LD16 RP1,[0x962D] ; main.c:640      LD16 RP1,[c_7678]
.org 0x4986
    ADD16 RP0,RP1 ; main.c:641      ADD16 RP0,RP1
.org 0x4988
    ST16 [0x9629],RP0 ; main.c:642      ST16 [c_7078+0],RP0
.org 0x498C
    LD16 RP0,[0x9629] ; main.c:643      LD16 RP0,[c_7078]
.org 0x4990
    LDI R2,0x04 ; main.c:644      LDI R2,4
.org 0x4993
    SAR R1 ; main.c:646      SAR R1
.org 0x4995
    RCR R0 ; main.c:647      RCR R0
.org 0x4997
    DEC R2 ; main.c:648      DEC R2
.org 0x4999
    BNE -8 ; main.c:649      BNE L_85
.org 0x499B
    STXI16 [RP3+3],RP0 ; main.c:650      STXI16 [RP3+3],RP0
.org 0x499E
    LD16 RP0,[0x962B] ; main.c:651      LD16 RP0,[c_7079]
.org 0x49A2
    LD16 RP1,[0x962F] ; main.c:652      LD16 RP1,[c_7679]
.org 0x49A6
    ADD16 RP0,RP1 ; main.c:653      ADD16 RP0,RP1
.org 0x49A8
    LDI R2,0x04 ; main.c:654      LDI R2,4
.org 0x49AB
    SAR R1 ; main.c:656      SAR R1
.org 0x49AD
    RCR R0 ; main.c:657      RCR R0
.org 0x49AF
    DEC R2 ; main.c:658      DEC R2
.org 0x49B1
    BNE -8 ; main.c:659      BNE L_86
.org 0x49B3
    STXI16 [RP3+7],RP0 ; main.c:660      STXI16 [RP3+7],RP0
.org 0x49B6
    LDI16 RP0,0x0000 ; main.c:661      LDI16 RP0,0x0000
.org 0x49BA
    LDI R1,0x00 ; main.c:662      LDI R1,0
.org 0x49BD
    ST [0x9638],R0 ; main.c:663      ST [c_67726F756E646564+0],R0
.org 0x49C1
    LD16 RP0,[0x962F] ; main.c:664      LD16 RP0,[c_7679]
.org 0x49C5
    LDI16 RP1,0x0000 ; main.c:665      LDI16 RP1,0x0000
.org 0x49C9
    CMP16 RP0,RP1 ; main.c:666      CMP16 RP0,RP1
.org 0x49CB
    BLT +86 ; main.c:667      BLT L_89
.org 0x49CD
    LDXI16 RP0,[RP3+3] ; main.c:669      LDXI16 RP0,[RP3+3]
.org 0x49D0
    LDI16 RP1,0x0003 ; main.c:670      LDI16 RP1,0x0003
.org 0x49D4
    ADD16 RP0,RP1 ; main.c:671      ADD16 RP0,RP1
.org 0x49D6
    PUSH16 RP0 ; main.c:672      PUSH16 RP0
.org 0x49D8
    LDXI16 RP0,[RP3+7] ; main.c:673      LDXI16 RP0,[RP3+7]
.org 0x49DB
    LDI16 RP1,0x0010 ; main.c:674      LDI16 RP1,0x0010
.org 0x49DF
    ADD16 RP0,RP1 ; main.c:675      ADD16 RP0,RP1
.org 0x49E1
    PUSH16 RP0 ; main.c:676      PUSH16 RP0
.org 0x49E3
    CALL 0x44B7 ; main.c:677      CALL c_736F6C6964
.org 0x49E6
    ADJSP +4 ; main.c:678      ADJSP +4
.org 0x49E8
    OR R0,R1 ; main.c:679      OR R0,R1
.org 0x49EA
    BNE +39 ; main.c:680      BNE L_91
.org 0x49EC
    LDXI16 RP0,[RP3+3] ; main.c:682      LDXI16 RP0,[RP3+3]
.org 0x49EF
    LDI16 RP1,0x000C ; main.c:683      LDI16 RP1,0x000C
.org 0x49F3
    ADD16 RP0,RP1 ; main.c:684      ADD16 RP0,RP1
.org 0x49F5
    PUSH16 RP0 ; main.c:685      PUSH16 RP0
.org 0x49F7
    LDXI16 RP0,[RP3+7] ; main.c:686      LDXI16 RP0,[RP3+7]
.org 0x49FA
    LDI16 RP1,0x0010 ; main.c:687      LDI16 RP1,0x0010
.org 0x49FE
    ADD16 RP0,RP1 ; main.c:688      ADD16 RP0,RP1
.org 0x4A00
    PUSH16 RP0 ; main.c:689      PUSH16 RP0
.org 0x4A02
    CALL 0x44B7 ; main.c:690      CALL c_736F6C6964
.org 0x4A05
    ADJSP +4 ; main.c:691      ADJSP +4
.org 0x4A07
    OR R0,R1 ; main.c:692      OR R0,R1
.org 0x4A09
    LDI16 RP0,0x0000 ; main.c:693      LDI16 RP0,0
.org 0x4A0D
    BEQ +2 ; main.c:694      BEQ +2
.org 0x4A0F
    INC16 RP0 ; main.c:695      INC16 RP0
.org 0x4A11
    JR +4 ; main.c:696      JR L_92
.org 0x4A13
    LDI16 RP0,0x0001 ; main.c:698      LDI16 RP0,1
.org 0x4A17
    OR R0,R1 ; main.c:700      OR R0,R1
.org 0x4A19
    LDI16 RP0,0x0000 ; main.c:701      LDI16 RP0,0
.org 0x4A1D
    BEQ +2 ; main.c:702      BEQ +2
.org 0x4A1F
    INC16 RP0 ; main.c:703      INC16 RP0
.org 0x4A21
    JR +4 ; main.c:704      JR L_90
.org 0x4A23
    LDI16 RP0,0x0000 ; main.c:706      LDI16 RP0,0
.org 0x4A27
    OR R0,R1 ; main.c:708      OR R0,R1
.org 0x4A29
    BEQ +55 ; main.c:709      BEQ L_87
.org 0x4A2B
    LDXI16 RP0,[RP3+7] ; main.c:711      LDXI16 RP0,[RP3+7]
.org 0x4A2E
    LDI16 RP1,0x0010 ; main.c:712      LDI16 RP1,0x0010
.org 0x4A32
    ADD16 RP0,RP1 ; main.c:713      ADD16 RP0,RP1
.org 0x4A34
    ANDI R0,0xF8 ; main.c:714      ANDI R0,248
.org 0x4A37
    LDI R2,0x04 ; main.c:715      LDI R2,4
.org 0x4A3A
    SHL R0 ; main.c:717      SHL R0
.org 0x4A3C
    RCL R1 ; main.c:718      RCL R1
.org 0x4A3E
    DEC R2 ; main.c:719      DEC R2
.org 0x4A40
    BNE -8 ; main.c:720      BNE L_94
.org 0x4A42
    LDI16 RP1,0x0100 ; main.c:721      LDI16 RP1,0x0100
.org 0x4A46
    SUB16 RP0,RP1 ; main.c:722      SUB16 RP0,RP1
.org 0x4A48
    ST16 [0x962B],RP0 ; main.c:723      ST16 [c_7079+0],RP0
.org 0x4A4C
    LDI16 RP0,0x0000 ; main.c:724      LDI16 RP0,0x0000
.org 0x4A50
    ST16 [0x962F],RP0 ; main.c:725      ST16 [c_7679+0],RP0
.org 0x4A54
    LDI16 RP0,0x0001 ; main.c:726      LDI16 RP0,0x0001
.org 0x4A58
    LDI R1,0x00 ; main.c:727      LDI R1,0
.org 0x4A5B
    ST [0x9638],R0 ; main.c:728      ST [c_67726F756E646564+0],R0
.org 0x4A5F
    JMP 0x4BAE ; main.c:730      JMP L_88
.org 0x4A62
    LD16 RP0,[0x962F] ; main.c:732      LD16 RP0,[c_7679]
.org 0x4A66
    LDI16 RP1,0x0000 ; main.c:733      LDI16 RP1,0x0000
.org 0x4A6A
    CMP16 RP0,RP1 ; main.c:734      CMP16 RP0,RP1
.org 0x4A6C
    BGE +74 ; main.c:735      BGE L_97
.org 0x4A6E
    LDXI16 RP0,[RP3+3] ; main.c:737      LDXI16 RP0,[RP3+3]
.org 0x4A71
    LDI16 RP1,0x0003 ; main.c:738      LDI16 RP1,0x0003
.org 0x4A75
    ADD16 RP0,RP1 ; main.c:739      ADD16 RP0,RP1
.org 0x4A77
    PUSH16 RP0 ; main.c:740      PUSH16 RP0
.org 0x4A79
    LDXI16 RP0,[RP3+7] ; main.c:741      LDXI16 RP0,[RP3+7]
.org 0x4A7C
    PUSH16 RP0 ; main.c:742      PUSH16 RP0
.org 0x4A7E
    CALL 0x44B7 ; main.c:743      CALL c_736F6C6964
.org 0x4A81
    ADJSP +4 ; main.c:744      ADJSP +4
.org 0x4A83
    OR R0,R1 ; main.c:745      OR R0,R1
.org 0x4A85
    BNE +33 ; main.c:746      BNE L_99
.org 0x4A87
    LDXI16 RP0,[RP3+3] ; main.c:748      LDXI16 RP0,[RP3+3]
.org 0x4A8A
    LDI16 RP1,0x000C ; main.c:749      LDI16 RP1,0x000C
.org 0x4A8E
    ADD16 RP0,RP1 ; main.c:750      ADD16 RP0,RP1
.org 0x4A90
    PUSH16 RP0 ; main.c:751      PUSH16 RP0
.org 0x4A92
    LDXI16 RP0,[RP3+7] ; main.c:752      LDXI16 RP0,[RP3+7]
.org 0x4A95
    PUSH16 RP0 ; main.c:753      PUSH16 RP0
.org 0x4A97
    CALL 0x44B7 ; main.c:754      CALL c_736F6C6964
.org 0x4A9A
    ADJSP +4 ; main.c:755      ADJSP +4
.org 0x4A9C
    OR R0,R1 ; main.c:756      OR R0,R1
.org 0x4A9E
    LDI16 RP0,0x0000 ; main.c:757      LDI16 RP0,0
.org 0x4AA2
    BEQ +2 ; main.c:758      BEQ +2
.org 0x4AA4
    INC16 RP0 ; main.c:759      INC16 RP0
.org 0x4AA6
    JR +4 ; main.c:760      JR L_100
.org 0x4AA8
    LDI16 RP0,0x0001 ; main.c:762      LDI16 RP0,1
.org 0x4AAC
    OR R0,R1 ; main.c:764      OR R0,R1
.org 0x4AAE
    LDI16 RP0,0x0000 ; main.c:765      LDI16 RP0,0
.org 0x4AB2
    BEQ +2 ; main.c:766      BEQ +2
.org 0x4AB4
    INC16 RP0 ; main.c:767      INC16 RP0
.org 0x4AB6
    JR +4 ; main.c:768      JR L_98
.org 0x4AB8
    LDI16 RP0,0x0000 ; main.c:770      LDI16 RP0,0
.org 0x4ABC
    OR R0,R1 ; main.c:772      OR R0,R1
.org 0x4ABE
    BNE +3 ; main.c:773      BNE +3
.org 0x4AC0
    JMP 0x4BA0 ; main.c:774      JMP L_95
.org 0x4AC3
    LDXI16 RP0,[RP3+3] ; main.c:775      LDXI16 RP0,[RP3+3]
.org 0x4AC6
    LDI16 RP1,0x0008 ; main.c:776      LDI16 RP1,0x0008
.org 0x4ACA
    ADD16 RP0,RP1 ; main.c:777      ADD16 RP0,RP1
.org 0x4ACC
    SAR R1 ; main.c:778      SAR R1
.org 0x4ACE
    RCR R0 ; main.c:779      RCR R0
.org 0x4AD0
    SAR R1 ; main.c:780      SAR R1
.org 0x4AD2
    RCR R0 ; main.c:781      RCR R0
.org 0x4AD4
    SAR R1 ; main.c:782      SAR R1
.org 0x4AD6
    RCR R0 ; main.c:783      RCR R0
.org 0x4AD8
    LDI R1,0x00 ; main.c:784      LDI R1,0
.org 0x4ADB
    STXI [RP3+13],R0 ; main.c:785      STXI [RP3+13],R0
.org 0x4ADE
    LDXI16 RP0,[RP3+7] ; main.c:786      LDXI16 RP0,[RP3+7]
.org 0x4AE1
    SAR R1 ; main.c:787      SAR R1
.org 0x4AE3
    RCR R0 ; main.c:788      RCR R0
.org 0x4AE5
    SAR R1 ; main.c:789      SAR R1
.org 0x4AE7
    RCR R0 ; main.c:790      RCR R0
.org 0x4AE9
    SAR R1 ; main.c:791      SAR R1
.org 0x4AEB
    RCR R0 ; main.c:792      RCR R0
.org 0x4AED
    LDI R1,0x00 ; main.c:793      LDI R1,0
.org 0x4AF0
    STXI [RP3+14],R0 ; main.c:794      STXI [RP3+14],R0
.org 0x4AF3
    LDXI R0,[RP3+13] ; main.c:795      LDXI R0,[RP3+13]
.org 0x4AF6
    LDI R1,0x00 ; main.c:796      LDI R1,0
.org 0x4AF9
    PUSH16 RP0 ; main.c:797      PUSH16 RP0
.org 0x4AFB
    LDXI R0,[RP3+14] ; main.c:798      LDXI R0,[RP3+14]
.org 0x4AFE
    LDI R1,0x00 ; main.c:799      LDI R1,0
.org 0x4B01
    LDI R1,0x00 ; main.c:800      LDI R1,0
.org 0x4B04
    PUSH16 RP0 ; main.c:801      PUSH16 RP0
.org 0x4B06
    CALL 0x5DA8 ; main.c:802      CALL c_7465727261696E
.org 0x4B09
    ADJSP +4 ; main.c:803      ADJSP +4
.org 0x4B0B
    LDI16 RP1,0x0007 ; main.c:804      LDI16 RP1,0x0007
.org 0x4B0F
    CMP16 RP0,RP1 ; main.c:805      CMP16 RP0,RP1
.org 0x4B11
    BEQ +3 ; main.c:806      BEQ +3
.org 0x4B13
    JMP 0x4B96 ; main.c:807      JMP L_102
.org 0x4B16
    LDI16 RP0,0x964D ; main.c:808      LDI16 RP0,c_62726F6B656E
.org 0x4B1A
    PUSH16 RP0 ; main.c:809      PUSH16 RP0
.org 0x4B1C
    LDXI R0,[RP3+13] ; main.c:810      LDXI R0,[RP3+13]
.org 0x4B1F
    LDI R1,0x00 ; main.c:811      LDI R1,0
.org 0x4B22
    TEST R1,R1 ; main.c:812      TEST R1,R1
.org 0x4B24
    BPL +6 ; main.c:813      BPL L_105
.org 0x4B26
    LDI16 RP1,0x0007 ; main.c:814      LDI16 RP1,7
.org 0x4B2A
    ADD16 RP0,RP1 ; main.c:815      ADD16 RP0,RP1
.org 0x4B2C
    SAR R1 ; main.c:817      SAR R1
.org 0x4B2E
    RCR R0 ; main.c:818      RCR R0
.org 0x4B30
    SAR R1 ; main.c:819      SAR R1
.org 0x4B32
    RCR R0 ; main.c:820      RCR R0
.org 0x4B34
    SAR R1 ; main.c:821      SAR R1
.org 0x4B36
    RCR R0 ; main.c:822      RCR R0
.org 0x4B38
    MOV16 RP1,RP0 ; main.c:823      MOV16 RP1,RP0
.org 0x4B3A
    POP16 RP0 ; main.c:824      POP16 RP0
.org 0x4B3C
    ADD16 RP0,RP1 ; main.c:825      ADD16 RP0,RP1
.org 0x4B3E
    PUSH16 RP0 ; main.c:826      PUSH16 RP0
.org 0x4B40
    LDI16 RP0,0x0001 ; main.c:827      LDI16 RP0,0x0001
.org 0x4B44
    LDI R1,0x00 ; main.c:828      LDI R1,0
.org 0x4B47
    POP16 RP1 ; main.c:829      POP16 RP1
.org 0x4B49
    STX [RP1],R0 ; main.c:830      STX [RP1],R0
.org 0x4B4B
    LDXI R0,[RP3+13] ; main.c:831      LDXI R0,[RP3+13]
.org 0x4B4E
    LDI R1,0x00 ; main.c:832      LDI R1,0
.org 0x4B51
    PUSH16 RP0 ; main.c:833      PUSH16 RP0
.org 0x4B53
    CALL 0x6B70 ; main.c:834      CALL c_647261775F636F6C756D6E
.org 0x4B56
    ADJSP +2 ; main.c:835      ADJSP +2
.org 0x4B58
    LD16 RP0,[0x9633] ; main.c:836      LD16 RP0,[c_636F696E73]
.org 0x4B5C
    MOV16 RP2,RP0 ; main.c:837      MOV16 RP2,RP0
.org 0x4B5E
    INC16 RP0 ; main.c:838      INC16 RP0
.org 0x4B60
    ST16 [0x9633],RP0 ; main.c:839      ST16 [c_636F696E73+0],RP0
.org 0x4B64
    MOV16 RP0,RP2 ; main.c:840      MOV16 RP0,RP2
.org 0x4B66
    LD16 RP0,[0x9635] ; main.c:841      LD16 RP0,[c_73636F7265]
.org 0x4B6A
    LDI16 RP1,0x0096 ; main.c:842      LDI16 RP1,0x0096
.org 0x4B6E
    ADD16 RP0,RP1 ; main.c:843      ADD16 RP0,RP1
.org 0x4B70
    ST16 [0x9635],RP0 ; main.c:844      ST16 [c_73636F7265+0],RP0
.org 0x4B74
    LDI16 RP0,0x000C ; main.c:845      LDI16 RP0,0x000C
.org 0x4B78
    LDI R1,0x00 ; main.c:846      LDI R1,0
.org 0x4B7B
    ST [0x9694],R0 ; main.c:847      ST [g_box_chime_107+0],R0
.org 0x4B7F
    LDI16 RP0,0x0002 ; main.c:848      LDI16 RP0,0x0002
.org 0x4B83
    LDI R1,0x00 ; main.c:849      LDI R1,0
.org 0x4B86
    PUSH16 RP0 ; main.c:850      PUSH16 RP0
.org 0x4B88
    LDI16 RP0,0x0009 ; main.c:851      LDI16 RP0,0x0009
.org 0x4B8C
    LDI R1,0x00 ; main.c:852      LDI R1,0
.org 0x4B8F
    PUSH16 RP0 ; main.c:853      PUSH16 RP0
.org 0x4B91
    CALL 0x1251 ; main.c:854      CALL c_736F756E64
.org 0x4B94
    ADJSP +4 ; main.c:855      ADJSP +4
.org 0x4B96
    LDI16 RP0,0x0000 ; main.c:858      LDI16 RP0,0x0000
.org 0x4B9A
    ST16 [0x962F],RP0 ; main.c:859      ST16 [c_7679+0],RP0
.org 0x4B9E
    JR +14 ; main.c:861      JR L_96
.org 0x4BA0
    LD16 RP0,[0x962B] ; main.c:863      LD16 RP0,[c_7079]
.org 0x4BA4
    LD16 RP1,[0x962F] ; main.c:864      LD16 RP1,[c_7679]
.org 0x4BA8
    ADD16 RP0,RP1 ; main.c:865      ADD16 RP0,RP1
.org 0x4BAA
    ST16 [0x962B],RP0 ; main.c:866      ST16 [c_7079+0],RP0
.org 0x4BAE
    LD16 RP0,[0x962B] ; main.c:869      LD16 RP0,[c_7079]
.org 0x4BB2
    LDI16 RP1,0x0F00 ; main.c:870      LDI16 RP1,0x0F00
.org 0x4BB6
    CMP16 RP0,RP1 ; main.c:871      CMP16 RP0,RP1
.org 0x4BB8
    BLE +18 ; main.c:872      BLE L_106
.org 0x4BBA
    LDI16 RP0,0x0002 ; main.c:874      LDI16 RP0,0x0002
.org 0x4BBE
    LDI R1,0x00 ; main.c:875      LDI R1,0
.org 0x4BC1
    ST [0x963B],R0 ; main.c:876      ST [c_646F6E65+0],R0
.org 0x4BC5
    LDI16 RP0,0x0000 ; main.c:877      LDI16 RP0,0
.org 0x4BC9
    JMP 0x4E9B ; main.c:878      JMP L_15
.org 0x4BCC
    LDXI16 RP0,[RP3+3] ; main.c:881      LDXI16 RP0,[RP3+3]
.org 0x4BCF
    LDI16 RP1,0x0008 ; main.c:882      LDI16 RP1,0x0008
.org 0x4BD3
    ADD16 RP0,RP1 ; main.c:883      ADD16 RP0,RP1
.org 0x4BD5
    SAR R1 ; main.c:884      SAR R1
.org 0x4BD7
    RCR R0 ; main.c:885      RCR R0
.org 0x4BD9
    SAR R1 ; main.c:886      SAR R1
.org 0x4BDB
    RCR R0 ; main.c:887      RCR R0
.org 0x4BDD
    SAR R1 ; main.c:888      SAR R1
.org 0x4BDF
    RCR R0 ; main.c:889      RCR R0
.org 0x4BE1
    LDI R1,0x00 ; main.c:890      LDI R1,0
.org 0x4BE4
    STXI [RP3+13],R0 ; main.c:891      STXI [RP3+13],R0
.org 0x4BE7
    LD16 RP0,[0x962B] ; main.c:892      LD16 RP0,[c_7079]
.org 0x4BEB
    TEST R1,R1 ; main.c:893      TEST R1,R1
.org 0x4BED
    BPL +6 ; main.c:894      BPL L_109
.org 0x4BEF
    LDI16 RP1,0x000F ; main.c:895      LDI16 RP1,15
.org 0x4BF3
    ADD16 RP0,RP1 ; main.c:896      ADD16 RP0,RP1
.org 0x4BF5
    LDI R2,0x04 ; main.c:898      LDI R2,4
.org 0x4BF8
    SAR R1 ; main.c:900      SAR R1
.org 0x4BFA
    RCR R0 ; main.c:901      RCR R0
.org 0x4BFC
    DEC R2 ; main.c:902      DEC R2
.org 0x4BFE
    BNE -8 ; main.c:903      BNE L_110
.org 0x4C00
    LDI16 RP1,0x0008 ; main.c:904      LDI16 RP1,0x0008
.org 0x4C04
    ADD16 RP0,RP1 ; main.c:905      ADD16 RP0,RP1
.org 0x4C06
    SAR R1 ; main.c:906      SAR R1
.org 0x4C08
    RCR R0 ; main.c:907      RCR R0
.org 0x4C0A
    SAR R1 ; main.c:908      SAR R1
.org 0x4C0C
    RCR R0 ; main.c:909      RCR R0
.org 0x4C0E
    SAR R1 ; main.c:910      SAR R1
.org 0x4C10
    RCR R0 ; main.c:911      RCR R0
.org 0x4C12
    LDI R1,0x00 ; main.c:912      LDI R1,0
.org 0x4C15
    STXI [RP3+14],R0 ; main.c:913      STXI [RP3+14],R0
.org 0x4C18
    LDXI R0,[RP3+13] ; main.c:914      LDXI R0,[RP3+13]
.org 0x4C1B
    LDI R1,0x00 ; main.c:915      LDI R1,0
.org 0x4C1E
    LDI16 RP1,0x0078 ; main.c:916      LDI16 RP1,0x0078
.org 0x4C22
    CMP16 RP0,RP1 ; main.c:917      CMP16 RP0,RP1
.org 0x4C24
    BGE +36 ; main.c:918      BGE L_113
.org 0x4C26
    LDXI R0,[RP3+13] ; main.c:920      LDXI R0,[RP3+13]
.org 0x4C29
    LDI R1,0x00 ; main.c:921      LDI R1,0
.org 0x4C2C
    PUSH16 RP0 ; main.c:922      PUSH16 RP0
.org 0x4C2E
    LDXI R0,[RP3+14] ; main.c:923      LDXI R0,[RP3+14]
.org 0x4C31
    LDI R1,0x00 ; main.c:924      LDI R1,0
.org 0x4C34
    LDI R1,0x00 ; main.c:925      LDI R1,0
.org 0x4C37
    PUSH16 RP0 ; main.c:926      PUSH16 RP0
.org 0x4C39
    CALL 0x5F9B ; main.c:927      CALL c_636F696E5F74696C65
.org 0x4C3C
    ADJSP +4 ; main.c:928      ADJSP +4
.org 0x4C3E
    OR R0,R1 ; main.c:929      OR R0,R1
.org 0x4C40
    LDI16 RP0,0x0000 ; main.c:930      LDI16 RP0,0
.org 0x4C44
    BEQ +2 ; main.c:931      BEQ +2
.org 0x4C46
    INC16 RP0 ; main.c:932      INC16 RP0
.org 0x4C48
    JR +4 ; main.c:933      JR L_114
.org 0x4C4A
    LDI16 RP0,0x0000 ; main.c:935      LDI16 RP0,0
.org 0x4C4E
    OR R0,R1 ; main.c:937      OR R0,R1
.org 0x4C50
    BNE +3 ; main.c:938      BNE +3
.org 0x4C52
    JMP 0x4D4D ; main.c:939      JMP L_111
.org 0x4C55
    LDI16 RP0,0x963D ; main.c:940      LDI16 RP0,c_636F6C6C6563746564
.org 0x4C59
    PUSH16 RP0 ; main.c:941      PUSH16 RP0
.org 0x4C5B
    LDXI R0,[RP3+13] ; main.c:942      LDXI R0,[RP3+13]
.org 0x4C5E
    LDI R1,0x00 ; main.c:943      LDI R1,0
.org 0x4C61
    TEST R1,R1 ; main.c:944      TEST R1,R1
.org 0x4C63
    BPL +6 ; main.c:945      BPL L_116
.org 0x4C65
    LDI16 RP1,0x0007 ; main.c:946      LDI16 RP1,7
.org 0x4C69
    ADD16 RP0,RP1 ; main.c:947      ADD16 RP0,RP1
.org 0x4C6B
    SAR R1 ; main.c:949      SAR R1
.org 0x4C6D
    RCR R0 ; main.c:950      RCR R0
.org 0x4C6F
    SAR R1 ; main.c:951      SAR R1
.org 0x4C71
    RCR R0 ; main.c:952      RCR R0
.org 0x4C73
    SAR R1 ; main.c:953      SAR R1
.org 0x4C75
    RCR R0 ; main.c:954      RCR R0
.org 0x4C77
    MOV16 RP1,RP0 ; main.c:955      MOV16 RP1,RP0
.org 0x4C79
    POP16 RP0 ; main.c:956      POP16 RP0
.org 0x4C7B
    ADD16 RP0,RP1 ; main.c:957      ADD16 RP0,RP1
.org 0x4C7D
    PUSH16 RP0 ; main.c:958      PUSH16 RP0
.org 0x4C7F
    LDI16 RP0,0x0001 ; main.c:959      LDI16 RP0,0x0001
.org 0x4C83
    LDI R1,0x00 ; main.c:960      LDI R1,0
.org 0x4C86
    POP16 RP1 ; main.c:961      POP16 RP1
.org 0x4C88
    STX [RP1],R0 ; main.c:962      STX [RP1],R0
.org 0x4C8A
    LD16 RP0,[0x9633] ; main.c:963      LD16 RP0,[c_636F696E73]
.org 0x4C8E
    MOV16 RP2,RP0 ; main.c:964      MOV16 RP2,RP0
.org 0x4C90
    INC16 RP0 ; main.c:965      INC16 RP0
.org 0x4C92
    ST16 [0x9633],RP0 ; main.c:966      ST16 [c_636F696E73+0],RP0
.org 0x4C96
    MOV16 RP0,RP2 ; main.c:967      MOV16 RP0,RP2
.org 0x4C98
    LD16 RP0,[0x9635] ; main.c:968      LD16 RP0,[c_73636F7265]
.org 0x4C9C
    LDI16 RP1,0x0064 ; main.c:969      LDI16 RP1,0x0064
.org 0x4CA0
    ADD16 RP0,RP1 ; main.c:970      ADD16 RP0,RP1
.org 0x4CA2
    ST16 [0x9635],RP0 ; main.c:971      ST16 [c_73636F7265+0],RP0
.org 0x4CA6
    LD16 RP0,[0x9633] ; main.c:972      LD16 RP0,[c_636F696E73]
.org 0x4CAA
    LDI16 RP1,0x000A ; main.c:973      LDI16 RP1,0x000A
.org 0x4CAE
    CALL 0x551B ; main.c:974      CALL __udiv
.org 0x4CB1
    MOV16 RP0,RP2 ; main.c:975      MOV16 RP0,RP2
.org 0x4CB3
    OR R0,R1 ; main.c:976      OR R0,R1
.org 0x4CB5
    BNE +34 ; main.c:977      BNE L_117
.org 0x4CB7
    LDI16 RP0,0x0001 ; main.c:979      LDI16 RP0,0x0001
.org 0x4CBB
    LDI R1,0x00 ; main.c:980      LDI R1,0
.org 0x4CBE
    ST [0x9687],R0 ; main.c:981      ST [c_706F7765726564+0],R0
.org 0x4CC2
    LDI16 RP0,0x0002 ; main.c:982      LDI16 RP0,0x0002
.org 0x4CC6
    LDI R1,0x00 ; main.c:983      LDI R1,0
.org 0x4CC9
    PUSH16 RP0 ; main.c:984      PUSH16 RP0
.org 0x4CCB
    LDI16 RP0,0x000F ; main.c:985      LDI16 RP0,0x000F
.org 0x4CCF
    LDI R1,0x00 ; main.c:986      LDI R1,0
.org 0x4CD2
    PUSH16 RP0 ; main.c:987      PUSH16 RP0
.org 0x4CD4
    CALL 0x1251 ; main.c:988      CALL c_736F756E64
.org 0x4CD7
    ADJSP +4 ; main.c:989      ADJSP +4
.org 0x4CD9
    LD16 RP0,[0x9633] ; main.c:992      LD16 RP0,[c_636F696E73]
.org 0x4CDD
    LDI16 RP1,0x0014 ; main.c:993      LDI16 RP1,0x0014
.org 0x4CE1
    CALL 0x551B ; main.c:994      CALL __udiv
.org 0x4CE4
    MOV16 RP0,RP2 ; main.c:995      MOV16 RP0,RP2
.org 0x4CE6
    OR R0,R1 ; main.c:996      OR R0,R1
.org 0x4CE8
    BNE +35 ; main.c:997      BNE L_122
.org 0x4CEA
    LD R0,[0x963C] ; main.c:999      LD R0,[c_6C69766573]
.org 0x4CEE
    LDI R1,0x00 ; main.c:1000      LDI R1,0
.org 0x4CF1
    LDI16 RP1,0x0009 ; main.c:1001      LDI16 RP1,0x0009
.org 0x4CF5
    CMP16 RP0,RP1 ; main.c:1002      CMP16 RP0,RP1
.org 0x4CF7
    LDI16 RP0,0x0001 ; main.c:1003      LDI16 RP0,1
.org 0x4CFB
    BLT +4 ; main.c:1004      BLT +4
.org 0x4CFD
    LDI16 RP0,0x0000 ; main.c:1005      LDI16 RP0,0
.org 0x4D01
    OR R0,R1 ; main.c:1006      OR R0,R1
.org 0x4D03
    LDI16 RP0,0x0000 ; main.c:1007      LDI16 RP0,0
.org 0x4D07
    BEQ +2 ; main.c:1008      BEQ +2
.org 0x4D09
    INC16 RP0 ; main.c:1009      INC16 RP0
.org 0x4D0B
    JR +4 ; main.c:1010      JR L_123
.org 0x4D0D
    LDI16 RP0,0x0000 ; main.c:1012      LDI16 RP0,0
.org 0x4D11
    OR R0,R1 ; main.c:1014      OR R0,R1
.org 0x4D13
    BEQ +20 ; main.c:1015      BEQ L_120
.org 0x4D15
    LD R0,[0x963C] ; main.c:1017      LD R0,[c_6C69766573]
.org 0x4D19
    LDI R1,0x00 ; main.c:1018      LDI R1,0
.org 0x4D1C
    MOV16 RP2,RP0 ; main.c:1019      MOV16 RP2,RP0
.org 0x4D1E
    INC16 RP0 ; main.c:1020      INC16 RP0
.org 0x4D20
    LDI R1,0x00 ; main.c:1021      LDI R1,0
.org 0x4D23
    ST [0x963C],R0 ; main.c:1022      ST [c_6C69766573+0],R0
.org 0x4D27
    MOV16 RP0,RP2 ; main.c:1023      MOV16 RP0,RP2
.org 0x4D29
    LDXI R0,[RP3+13] ; main.c:1025      LDXI R0,[RP3+13]
.org 0x4D2C
    LDI R1,0x00 ; main.c:1026      LDI R1,0
.org 0x4D2F
    PUSH16 RP0 ; main.c:1027      PUSH16 RP0
.org 0x4D31
    CALL 0x6B70 ; main.c:1028      CALL c_647261775F636F6C756D6E
.org 0x4D34
    ADJSP +2 ; main.c:1029      ADJSP +2
.org 0x4D36
    LDI16 RP0,0x0002 ; main.c:1030      LDI16 RP0,0x0002
.org 0x4D3A
    LDI R1,0x00 ; main.c:1031      LDI R1,0
.org 0x4D3D
    PUSH16 RP0 ; main.c:1032      PUSH16 RP0
.org 0x4D3F
    LDI16 RP0,0x000E ; main.c:1033      LDI16 RP0,0x000E
.org 0x4D43
    LDI R1,0x00 ; main.c:1034      LDI R1,0
.org 0x4D46
    PUSH16 RP0 ; main.c:1035      PUSH16 RP0
.org 0x4D48
    CALL 0x1251 ; main.c:1036      CALL c_736F756E64
.org 0x4D4B
    ADJSP +4 ; main.c:1037      ADJSP +4
.org 0x4D4D
    LDXI16 RP0,[RP3+3] ; main.c:1040      LDXI16 RP0,[RP3+3]
.org 0x4D50
    LDI16 RP1,0x01E0 ; main.c:1041      LDI16 RP1,0x01E0
.org 0x4D54
    CMP16 RP0,RP1 ; main.c:1042      CMP16 RP0,RP1
.org 0x4D56
    BLT +19 ; main.c:1043      BLT L_128
.org 0x4D58
    LD R0,[0x9638] ; main.c:1045      LD R0,[c_67726F756E646564]
.org 0x4D5C
    LDI R1,0x00 ; main.c:1046      LDI R1,0
.org 0x4D5F
    OR R0,R1 ; main.c:1047      OR R0,R1
.org 0x4D61
    LDI16 RP0,0x0000 ; main.c:1048      LDI16 RP0,0
.org 0x4D65
    BEQ +2 ; main.c:1049      BEQ +2
.org 0x4D67
    INC16 RP0 ; main.c:1050      INC16 RP0
.org 0x4D69
    JR +4 ; main.c:1051      JR L_129
.org 0x4D6B
    LDI16 RP0,0x0000 ; main.c:1053      LDI16 RP0,0
.org 0x4D6F
    OR R0,R1 ; main.c:1055      OR R0,R1
.org 0x4D71
    BEQ +29 ; main.c:1056      BEQ L_126
.org 0x4D73
    LD R0,[0x9689] ; main.c:1058      LD R0,[c_636865636B706F696E74]
.org 0x4D77
    LDI R1,0x00 ; main.c:1059      LDI R1,0
.org 0x4D7A
    OR R0,R1 ; main.c:1060      OR R0,R1
.org 0x4D7C
    LDI16 RP0,0x0000 ; main.c:1061      LDI16 RP0,0
.org 0x4D80
    BNE +2 ; main.c:1062      BNE +2
.org 0x4D82
    INC16 RP0 ; main.c:1063      INC16 RP0
.org 0x4D84
    OR R0,R1 ; main.c:1064      OR R0,R1
.org 0x4D86
    LDI16 RP0,0x0000 ; main.c:1065      LDI16 RP0,0
.org 0x4D8A
    BEQ +2 ; main.c:1066      BEQ +2
.org 0x4D8C
    INC16 RP0 ; main.c:1067      INC16 RP0
.org 0x4D8E
    JR +4 ; main.c:1068      JR L_127
.org 0x4D90
    LDI16 RP0,0x0000 ; main.c:1070      LDI16 RP0,0
.org 0x4D94
    OR R0,R1 ; main.c:1072      OR R0,R1
.org 0x4D96
    BEQ +34 ; main.c:1073      BEQ L_124
.org 0x4D98
    LDI16 RP0,0x0001 ; main.c:1075      LDI16 RP0,0x0001
.org 0x4D9C
    LDI R1,0x00 ; main.c:1076      LDI R1,0
.org 0x4D9F
    ST [0x9689],R0 ; main.c:1077      ST [c_636865636B706F696E74+0],R0
.org 0x4DA3
    LDI16 RP0,0x0002 ; main.c:1078      LDI16 RP0,0x0002
.org 0x4DA7
    LDI R1,0x00 ; main.c:1079      LDI R1,0
.org 0x4DAA
    PUSH16 RP0 ; main.c:1080      PUSH16 RP0
.org 0x4DAC
    LDI16 RP0,0x000F ; main.c:1081      LDI16 RP0,0x000F
.org 0x4DB0
    LDI R1,0x00 ; main.c:1082      LDI R1,0
.org 0x4DB3
    PUSH16 RP0 ; main.c:1083      PUSH16 RP0
.org 0x4DB5
    CALL 0x1251 ; main.c:1084      CALL c_736F756E64
.org 0x4DB8
    ADJSP +4 ; main.c:1085      ADJSP +4
.org 0x4DBA
    LDXI16 RP0,[RP3+3] ; main.c:1088      LDXI16 RP0,[RP3+3]
.org 0x4DBD
    LDI16 RP1,0x03B0 ; main.c:1089      LDI16 RP1,0x03B0
.org 0x4DC1
    CMP16 RP0,RP1 ; main.c:1090      CMP16 RP0,RP1
.org 0x4DC3
    BLT +18 ; main.c:1091      BLT L_131
.org 0x4DC5
    LDI16 RP0,0x0001 ; main.c:1093      LDI16 RP0,0x0001
.org 0x4DC9
    LDI R1,0x00 ; main.c:1094      LDI R1,0
.org 0x4DCC
    ST [0x963B],R0 ; main.c:1095      ST [c_646F6E65+0],R0
.org 0x4DD0
    LDI16 RP0,0x0000 ; main.c:1096      LDI16 RP0,0
.org 0x4DD4
    JMP 0x4E9B ; main.c:1097      JMP L_15
.org 0x4DD7
    LDI16 RP0,0x0000 ; main.c:1100      LDI16 RP0,0x0000
.org 0x4DDB
    STXI16 [RP3+9],RP0 ; main.c:1101      STXI16 [RP3+9],RP0
.org 0x4DDE
    LDXI16 RP0,[RP3+3] ; main.c:1102      LDXI16 RP0,[RP3+3]
.org 0x4DE1
    LDI16 RP1,0x0078 ; main.c:1103      LDI16 RP1,0x0078
.org 0x4DE5
    CMP16 RP0,RP1 ; main.c:1104      CMP16 RP0,RP1
.org 0x4DE7
    BLE +12 ; main.c:1105      BLE L_134
.org 0x4DE9
    LDXI16 RP0,[RP3+3] ; main.c:1107      LDXI16 RP0,[RP3+3]
.org 0x4DEC
    LDI16 RP1,0x0078 ; main.c:1108      LDI16 RP1,0x0078
.org 0x4DF0
    SUB16 RP0,RP1 ; main.c:1109      SUB16 RP0,RP1
.org 0x4DF2
    STXI16 [RP3+9],RP0 ; main.c:1110      STXI16 [RP3+9],RP0
.org 0x4DF5
    LDXI16 RP0,[RP3+9] ; main.c:1112      LDXI16 RP0,[RP3+9]
.org 0x4DF8
    LDI16 RP1,0x0280 ; main.c:1113      LDI16 RP1,0x0280
.org 0x4DFC
    CMP16 RP0,RP1 ; main.c:1114      CMP16 RP0,RP1
.org 0x4DFE
    BLS +7 ; main.c:1115      BLS L_136
.org 0x4E00
    LDI16 RP0,0x0280 ; main.c:1117      LDI16 RP0,0x0280
.org 0x4E04
    STXI16 [RP3+9],RP0 ; main.c:1118      STXI16 [RP3+9],RP0
.org 0x4E07
    LD16 RP0,[0x9631] ; main.c:1120      LD16 RP0,[c_63616D657261]
.org 0x4E0B
    SHR R1 ; main.c:1121      SHR R1
.org 0x4E0D
    RCR R0 ; main.c:1122      RCR R0
.org 0x4E0F
    SHR R1 ; main.c:1123      SHR R1
.org 0x4E11
    RCR R0 ; main.c:1124      RCR R0
.org 0x4E13
    SHR R1 ; main.c:1125      SHR R1
.org 0x4E15
    RCR R0 ; main.c:1126      RCR R0
.org 0x4E17
    STXI16 [RP3+11],RP0 ; main.c:1127      STXI16 [RP3+11],RP0
.org 0x4E1A
    LDXI16 RP0,[RP3+9] ; main.c:1128      LDXI16 RP0,[RP3+9]
.org 0x4E1D
    ST16 [0x9631],RP0 ; main.c:1129      ST16 [c_63616D657261+0],RP0
.org 0x4E21
    LD16 RP0,[0x9631] ; main.c:1130      LD16 RP0,[c_63616D657261]
.org 0x4E25
    SHR R1 ; main.c:1131      SHR R1
.org 0x4E27
    RCR R0 ; main.c:1132      RCR R0
.org 0x4E29
    SHR R1 ; main.c:1133      SHR R1
.org 0x4E2B
    RCR R0 ; main.c:1134      RCR R0
.org 0x4E2D
    SHR R1 ; main.c:1135      SHR R1
.org 0x4E2F
    RCR R0 ; main.c:1136      RCR R0
.org 0x4E31
    LDXI16 RP1,[RP3+11] ; main.c:1137      LDXI16 RP1,[RP3+11]
.org 0x4E34
    CMP16 RP0,RP1 ; main.c:1138      CMP16 RP0,RP1
.org 0x4E36
    BLS +29 ; main.c:1139      BLS L_138
.org 0x4E38
    LD16 RP0,[0x9631] ; main.c:1141      LD16 RP0,[c_63616D657261]
.org 0x4E3C
    SHR R1 ; main.c:1142      SHR R1
.org 0x4E3E
    RCR R0 ; main.c:1143      RCR R0
.org 0x4E40
    SHR R1 ; main.c:1144      SHR R1
.org 0x4E42
    RCR R0 ; main.c:1145      RCR R0
.org 0x4E44
    SHR R1 ; main.c:1146      SHR R1
.org 0x4E46
    RCR R0 ; main.c:1147      RCR R0
.org 0x4E48
    LDI16 RP1,0x0028 ; main.c:1148      LDI16 RP1,0x0028
.org 0x4E4C
    ADD16 RP0,RP1 ; main.c:1149      ADD16 RP0,RP1
.org 0x4E4E
    PUSH16 RP0 ; main.c:1150      PUSH16 RP0
.org 0x4E50
    CALL 0x6B70 ; main.c:1151      CALL c_647261775F636F6C756D6E
.org 0x4E53
    ADJSP +2 ; main.c:1152      ADJSP +2
.org 0x4E55
    LD16 RP0,[0x9631] ; main.c:1154      LD16 RP0,[c_63616D657261]
.org 0x4E59
    SHR R1 ; main.c:1155      SHR R1
.org 0x4E5B
    RCR R0 ; main.c:1156      RCR R0
.org 0x4E5D
    SHR R1 ; main.c:1157      SHR R1
.org 0x4E5F
    RCR R0 ; main.c:1158      RCR R0
.org 0x4E61
    SHR R1 ; main.c:1159      SHR R1
.org 0x4E63
    RCR R0 ; main.c:1160      RCR R0
.org 0x4E65
    LDXI16 RP1,[RP3+11] ; main.c:1161      LDXI16 RP1,[RP3+11]
.org 0x4E68
    CMP16 RP0,RP1 ; main.c:1162      CMP16 RP0,RP1
.org 0x4E6A
    BHS +23 ; main.c:1163      BHS L_140
.org 0x4E6C
    LD16 RP0,[0x9631] ; main.c:1165      LD16 RP0,[c_63616D657261]
.org 0x4E70
    SHR R1 ; main.c:1166      SHR R1
.org 0x4E72
    RCR R0 ; main.c:1167      RCR R0
.org 0x4E74
    SHR R1 ; main.c:1168      SHR R1
.org 0x4E76
    RCR R0 ; main.c:1169      RCR R0
.org 0x4E78
    SHR R1 ; main.c:1170      SHR R1
.org 0x4E7A
    RCR R0 ; main.c:1171      RCR R0
.org 0x4E7C
    PUSH16 RP0 ; main.c:1172      PUSH16 RP0
.org 0x4E7E
    CALL 0x6B70 ; main.c:1173      CALL c_647261775F636F6C756D6E
.org 0x4E81
    ADJSP +2 ; main.c:1174      ADJSP +2
.org 0x4E83
    LD16 RP0,[0x9631] ; main.c:1176      LD16 RP0,[c_63616D657261]
.org 0x4E87
    ANDI R1,0x01 ; main.c:1177      ANDI R1,1
.org 0x4E8A
    PUSH16 RP0 ; main.c:1178      PUSH16 RP0
.org 0x4E8C
    LDI16 RP0,0x0000 ; main.c:1179      LDI16 RP0,0x0000
.org 0x4E90
    PUSH16 RP0 ; main.c:1180      PUSH16 RP0
.org 0x4E92
    CALL 0x7030 ; main.c:1181      CALL c_61686E385F7363726F6C6C
.org 0x4E95
    ADJSP +4 ; main.c:1182      ADJSP +4
.org 0x4E97
    LDI16 RP0,0x0000 ; main.c:1184      LDI16 RP0,0
.org 0x4E9B
    LDI16 RP1,0x0010 ; main.c:1186      LDI16 RP1,16
.org 0x4E9F
    ADD16 RP3,RP1 ; main.c:1187      ADD16 RP3,RP1
.org 0x4EA1
    RET ; main.c:1188      RET
.org 0x4EA2
    LDI16 RP1,0x000F ; main.c:1192      LDI16 RP1,15
.org 0x4EA6
    SUB16 RP3,RP1 ; main.c:1193      SUB16 RP3,RP1
.org 0x4EA8
    LDI16 RP1,0xA000 ; main.c:1194      LDI16 RP1,0xA000
.org 0x4EAC
    CMP16 RP3,RP1 ; main.c:1195      CMP16 RP3,RP1
.org 0x4EAE
    BHS +3 ; main.c:1196      BHS +3
.org 0x4EB0
    JMP 0x54F7 ; main.c:1197      JMP __frame_fault
.org 0x4EB3
    CALL 0x6158 ; main.c:1209      CALL c_6172745F696E6974
.org 0x4EB6
    CALL 0x107F ; main.c:1210      CALL c_617564696F5F696E6974
.org 0x4EB9
    LDI16 RP0,0x0003 ; main.c:1211      LDI16 RP0,0x0003
.org 0x4EBD
    LDI R1,0x00 ; main.c:1212      LDI R1,0
.org 0x4EC0
    ST [0x963C],R0 ; main.c:1213      ST [c_6C69766573+0],R0
.org 0x4EC4
    LDI16 RP0,0x0000 ; main.c:1214      LDI16 RP0,0x0000
.org 0x4EC8
    ST16 [0x9635],RP0 ; main.c:1215      ST16 [c_73636F7265+0],RP0
.org 0x4ECC
    LDI16 RP0,0x0000 ; main.c:1216      LDI16 RP0,0x0000
.org 0x4ED0
    LDI R1,0x00 ; main.c:1217      LDI R1,0
.org 0x4ED3
    ST [0x9637],R0 ; main.c:1218      ST [c_6C6576656C+0],R0
.org 0x4ED7
    CALL 0x6D20 ; main.c:1219      CALL c_7469746C655F73637265656E
.org 0x4EDA
    CALL 0x6D02 ; main.c:1220      CALL c_6C6576656C5F696E6974
.org 0x4EDD
    CALL 0x0F9D ; main.c:1221      CALL c_61686E385F6D696C6C6973
.org 0x4EE0
    STXI16 [RP3+4],RP0 ; main.c:1222      STXI16 [RP3+4],RP0
.org 0x4EE3
    LDI16 RP0,0x0000 ; main.c:1223      LDI16 RP0,0x0000
.org 0x4EE7
    PUSH16 RP0 ; main.c:1224      PUSH16 RP0
.org 0x4EE9
    CALL 0x0F97 ; main.c:1225      CALL c_61686E385F706164
.org 0x4EEC
    ADJSP +2 ; main.c:1226      ADJSP +2
.org 0x4EEE
    STXI16 [RP3+8],RP0 ; main.c:1227      STXI16 [RP3+8],RP0
.org 0x4EF1
    LDXI16 RP0,[RP3+8] ; main.c:1228      LDXI16 RP0,[RP3+8]
.org 0x4EF4
    LDI16 RP1,0xFFFF ; main.c:1229      LDI16 RP1,0xFFFF
.org 0x4EF8
    CMP16 RP0,RP1 ; main.c:1230      CMP16 RP0,RP1
.org 0x4EFA
    BNE +7 ; main.c:1231      BNE L_155
.org 0x4EFC
    LDI16 RP0,0x0000 ; main.c:1233      LDI16 RP0,0x0000
.org 0x4F00
    STXI16 [RP3+8],RP0 ; main.c:1234      STXI16 [RP3+8],RP0
.org 0x4F03
    LDI16 RP0,0x0000 ; main.c:1236      LDI16 RP0,0x0000
.org 0x4F07
    LDI R1,0x00 ; main.c:1237      LDI R1,0
.org 0x4F0A
    STXI [RP3+10],R0 ; main.c:1238      STXI [RP3+10],R0
.org 0x4F0D
    LDI16 RP0,0x0000 ; main.c:1239      LDI16 RP0,0x0000
.org 0x4F11
    LDI R1,0x00 ; main.c:1240      LDI R1,0
.org 0x4F14
    STXI [RP3+11],R0 ; main.c:1241      STXI [RP3+11],R0
.org 0x4F17
    LDI16 RP0,0x0000 ; main.c:1242      LDI16 RP0,0x0000
.org 0x4F1B
    LDI R1,0x00 ; main.c:1243      LDI R1,0
.org 0x4F1E
    STXI [RP3+12],R0 ; main.c:1244      STXI [RP3+12],R0
.org 0x4F21
    LDI16 RP0,0x0000 ; main.c:1245      LDI16 RP0,0x0000
.org 0x4F25
    LDI R1,0x00 ; main.c:1246      LDI R1,0
.org 0x4F28
    STXI [RP3+13],R0 ; main.c:1247      STXI [RP3+13],R0
.org 0x4F2B
    LDI16 RP0,0x0000 ; main.c:1248      LDI16 RP0,0x0000
.org 0x4F2F
    LDI R1,0x00 ; main.c:1249      LDI R1,0
.org 0x4F32
    STXI [RP3+14],R0 ; main.c:1250      STXI [RP3+14],R0
.org 0x4F35
    LDI16 RP0,0x0001 ; main.c:1252      LDI16 RP0,0x0001
.org 0x4F39
    OR R0,R1 ; main.c:1253      OR R0,R1
.org 0x4F3B
    BNE +3 ; main.c:1254      BNE +3
.org 0x4F3D
    JMP 0x54E0 ; main.c:1255      JMP L_160
.org 0x4F40
    CALL 0x7128 ; main.c:1256      CALL c_61686E385F636F6E736F6C65325F6B6579
.org 0x4F43
    STXI16 [RP3+2],RP0 ; main.c:1257      STXI16 [RP3+2],RP0
.org 0x4F46
    LDI16 RP0,0x0000 ; main.c:1258      LDI16 RP0,0x0000
.org 0x4F4A
    PUSH16 RP0 ; main.c:1259      PUSH16 RP0
.org 0x4F4C
    CALL 0x0F97 ; main.c:1260      CALL c_61686E385F706164
.org 0x4F4F
    ADJSP +2 ; main.c:1261      ADJSP +2
.org 0x4F51
    STXI16 [RP3+0],RP0 ; main.c:1262      STXI16 [RP3+0],RP0
.org 0x4F54
    LDXI16 RP0,[RP3+0] ; main.c:1263      LDXI16 RP0,[RP3+0]
.org 0x4F57
    LDI16 RP1,0xFFFF ; main.c:1264      LDI16 RP1,0xFFFF
.org 0x4F5B
    CMP16 RP0,RP1 ; main.c:1265      CMP16 RP0,RP1
.org 0x4F5D
    BNE +7 ; main.c:1266      BNE L_162
.org 0x4F5F
    LDI16 RP0,0x0000 ; main.c:1268      LDI16 RP0,0x0000
.org 0x4F63
    STXI16 [RP3+0],RP0 ; main.c:1269      STXI16 [RP3+0],RP0
.org 0x4F66
    LDXI16 RP0,[RP3+2] ; main.c:1271      LDXI16 RP0,[RP3+2]
.org 0x4F69
    LDI16 RP1,0x001B ; main.c:1272      LDI16 RP1,0x001B
.org 0x4F6D
    CMP16 RP0,RP1 ; main.c:1273      CMP16 RP0,RP1
.org 0x4F6F
    BEQ +21 ; main.c:1274      BEQ L_166
.org 0x4F71
    LDXI16 RP0,[RP3+0] ; main.c:1276      LDXI16 RP0,[RP3+0]
.org 0x4F74
    ANDI R0,0x04 ; main.c:1277      ANDI R0,4
.org 0x4F77
    LDI R1,0x00 ; main.c:1278      LDI R1,0
.org 0x4F7A
    OR R0,R1 ; main.c:1279      OR R0,R1
.org 0x4F7C
    LDI16 RP0,0x0000 ; main.c:1280      LDI16 RP0,0
.org 0x4F80
    BEQ +2 ; main.c:1281      BEQ +2
.org 0x4F82
    INC16 RP0 ; main.c:1282      INC16 RP0
.org 0x4F84
    JR +4 ; main.c:1283      JR L_167
.org 0x4F86
    LDI16 RP0,0x0001 ; main.c:1285      LDI16 RP0,1
.org 0x4F8A
    OR R0,R1 ; main.c:1287      OR R0,R1
.org 0x4F8C
    BEQ +3 ; main.c:1288      BEQ L_164
.org 0x4F8E
    JMP 0x54E0 ; main.c:1290      JMP L_160
.org 0x4F91
    LDXI16 RP0,[RP3+2] ; main.c:1292      LDXI16 RP0,[RP3+2]
.org 0x4F94
    LDI16 RP1,0x0101 ; main.c:1293      LDI16 RP1,0x0101
.org 0x4F98
    CMP16 RP0,RP1 ; main.c:1294      CMP16 RP0,RP1
.org 0x4F9A
    BEQ +31 ; main.c:1295      BEQ L_170
.org 0x4F9C
    LDXI16 RP0,[RP3+2] ; main.c:1297      LDXI16 RP0,[RP3+2]
.org 0x4F9F
    LDI16 RP1,0x0061 ; main.c:1298      LDI16 RP1,0x0061
.org 0x4FA3
    CMP16 RP0,RP1 ; main.c:1299      CMP16 RP0,RP1
.org 0x4FA5
    LDI16 RP0,0x0001 ; main.c:1300      LDI16 RP0,1
.org 0x4FA9
    BEQ +4 ; main.c:1301      BEQ +4
.org 0x4FAB
    LDI16 RP0,0x0000 ; main.c:1302      LDI16 RP0,0
.org 0x4FAF
    OR R0,R1 ; main.c:1303      OR R0,R1
.org 0x4FB1
    LDI16 RP0,0x0000 ; main.c:1304      LDI16 RP0,0
.org 0x4FB5
    BEQ +2 ; main.c:1305      BEQ +2
.org 0x4FB7
    INC16 RP0 ; main.c:1306      INC16 RP0
.org 0x4FB9
    JR +4 ; main.c:1307      JR L_171
.org 0x4FBB
    LDI16 RP0,0x0001 ; main.c:1309      LDI16 RP0,1
.org 0x4FBF
    OR R0,R1 ; main.c:1311      OR R0,R1
.org 0x4FC1
    BEQ +20 ; main.c:1312      BEQ L_168
.org 0x4FC3
    LDI16 RP0,0x0001 ; main.c:1314      LDI16 RP0,0x0001
.org 0x4FC7
    LDI R1,0x00 ; main.c:1315      LDI R1,0
.org 0x4FCA
    STXI [RP3+11],R0 ; main.c:1316      STXI [RP3+11],R0
.org 0x4FCD
    LDI16 RP0,0x0005 ; main.c:1317      LDI16 RP0,0x0005
.org 0x4FD1
    LDI R1,0x00 ; main.c:1318      LDI R1,0
.org 0x4FD4
    STXI [RP3+10],R0 ; main.c:1319      STXI [RP3+10],R0
.org 0x4FD7
    LDXI16 RP0,[RP3+2] ; main.c:1322      LDXI16 RP0,[RP3+2]
.org 0x4FDA
    LDI16 RP1,0x0102 ; main.c:1323      LDI16 RP1,0x0102
.org 0x4FDE
    CMP16 RP0,RP1 ; main.c:1324      CMP16 RP0,RP1
.org 0x4FE0
    BEQ +31 ; main.c:1325      BEQ L_175
.org 0x4FE2
    LDXI16 RP0,[RP3+2] ; main.c:1327      LDXI16 RP0,[RP3+2]
.org 0x4FE5
    LDI16 RP1,0x0064 ; main.c:1328      LDI16 RP1,0x0064
.org 0x4FE9
    CMP16 RP0,RP1 ; main.c:1329      CMP16 RP0,RP1
.org 0x4FEB
    LDI16 RP0,0x0001 ; main.c:1330      LDI16 RP0,1
.org 0x4FEF
    BEQ +4 ; main.c:1331      BEQ +4
.org 0x4FF1
    LDI16 RP0,0x0000 ; main.c:1332      LDI16 RP0,0
.org 0x4FF5
    OR R0,R1 ; main.c:1333      OR R0,R1
.org 0x4FF7
    LDI16 RP0,0x0000 ; main.c:1334      LDI16 RP0,0
.org 0x4FFB
    BEQ +2 ; main.c:1335      BEQ +2
.org 0x4FFD
    INC16 RP0 ; main.c:1336      INC16 RP0
.org 0x4FFF
    JR +4 ; main.c:1337      JR L_176
.org 0x5001
    LDI16 RP0,0x0001 ; main.c:1339      LDI16 RP0,1
.org 0x5005
    OR R0,R1 ; main.c:1341      OR R0,R1
.org 0x5007
    BEQ +20 ; main.c:1342      BEQ L_173
.org 0x5009
    LDI16 RP0,0x0002 ; main.c:1344      LDI16 RP0,0x0002
.org 0x500D
    LDI R1,0x00 ; main.c:1345      LDI R1,0
.org 0x5010
    STXI [RP3+11],R0 ; main.c:1346      STXI [RP3+11],R0
.org 0x5013
    LDI16 RP0,0x0005 ; main.c:1347      LDI16 RP0,0x0005
.org 0x5017
    LDI R1,0x00 ; main.c:1348      LDI R1,0
.org 0x501A
    STXI [RP3+10],R0 ; main.c:1349      STXI [RP3+10],R0
.org 0x501D
    LDXI16 RP0,[RP3+2] ; main.c:1352      LDXI16 RP0,[RP3+2]
.org 0x5020
    LDI16 RP1,0x0020 ; main.c:1353      LDI16 RP1,0x0020
.org 0x5024
    CMP16 RP0,RP1 ; main.c:1354      CMP16 RP0,RP1
.org 0x5026
    BEQ +31 ; main.c:1355      BEQ L_182
.org 0x5028
    LDXI16 RP0,[RP3+2] ; main.c:1357      LDXI16 RP0,[RP3+2]
.org 0x502B
    LDI16 RP1,0x0103 ; main.c:1358      LDI16 RP1,0x0103
.org 0x502F
    CMP16 RP0,RP1 ; main.c:1359      CMP16 RP0,RP1
.org 0x5031
    LDI16 RP0,0x0001 ; main.c:1360      LDI16 RP0,1
.org 0x5035
    BEQ +4 ; main.c:1361      BEQ +4
.org 0x5037
    LDI16 RP0,0x0000 ; main.c:1362      LDI16 RP0,0
.org 0x503B
    OR R0,R1 ; main.c:1363      OR R0,R1
.org 0x503D
    LDI16 RP0,0x0000 ; main.c:1364      LDI16 RP0,0
.org 0x5041
    BEQ +2 ; main.c:1365      BEQ +2
.org 0x5043
    INC16 RP0 ; main.c:1366      INC16 RP0
.org 0x5045
    JR +4 ; main.c:1367      JR L_183
.org 0x5047
    LDI16 RP0,0x0001 ; main.c:1369      LDI16 RP0,1
.org 0x504B
    OR R0,R1 ; main.c:1371      OR R0,R1
.org 0x504D
    BNE +31 ; main.c:1372      BNE L_180
.org 0x504F
    LDXI16 RP0,[RP3+2] ; main.c:1374      LDXI16 RP0,[RP3+2]
.org 0x5052
    LDI16 RP1,0x0077 ; main.c:1375      LDI16 RP1,0x0077
.org 0x5056
    CMP16 RP0,RP1 ; main.c:1376      CMP16 RP0,RP1
.org 0x5058
    LDI16 RP0,0x0001 ; main.c:1377      LDI16 RP0,1
.org 0x505C
    BEQ +4 ; main.c:1378      BEQ +4
.org 0x505E
    LDI16 RP0,0x0000 ; main.c:1379      LDI16 RP0,0
.org 0x5062
    OR R0,R1 ; main.c:1380      OR R0,R1
.org 0x5064
    LDI16 RP0,0x0000 ; main.c:1381      LDI16 RP0,0
.org 0x5068
    BEQ +2 ; main.c:1382      BEQ +2
.org 0x506A
    INC16 RP0 ; main.c:1383      INC16 RP0
.org 0x506C
    JR +4 ; main.c:1384      JR L_181
.org 0x506E
    LDI16 RP0,0x0001 ; main.c:1386      LDI16 RP0,1
.org 0x5072
    OR R0,R1 ; main.c:1388      OR R0,R1
.org 0x5074
    BEQ +10 ; main.c:1389      BEQ L_178
.org 0x5076
    LDI16 RP0,0x0001 ; main.c:1391      LDI16 RP0,0x0001
.org 0x507A
    LDI R1,0x00 ; main.c:1392      LDI R1,0
.org 0x507D
    STXI [RP3+12],R0 ; main.c:1393      STXI [RP3+12],R0
.org 0x5080
    LDXI16 RP0,[RP3+2] ; main.c:1395      LDXI16 RP0,[RP3+2]
.org 0x5083
    LDI16 RP1,0x0078 ; main.c:1396      LDI16 RP1,0x0078
.org 0x5087
    CMP16 RP0,RP1 ; main.c:1397      CMP16 RP0,RP1
.org 0x5089
    BNE +10 ; main.c:1398      BNE L_184
.org 0x508B
    LDI16 RP0,0x0005 ; main.c:1400      LDI16 RP0,0x0005
.org 0x508F
    LDI R1,0x00 ; main.c:1401      LDI R1,0
.org 0x5092
    STXI [RP3+14],R0 ; main.c:1402      STXI [RP3+14],R0
.org 0x5095
    LDXI16 RP0,[RP3+2] ; main.c:1404      LDXI16 RP0,[RP3+2]
.org 0x5098
    LDI16 RP1,0x0070 ; main.c:1405      LDI16 RP1,0x0070
.org 0x509C
    CMP16 RP0,RP1 ; main.c:1406      CMP16 RP0,RP1
.org 0x509E
    BEQ +97 ; main.c:1407      BEQ L_188
.org 0x50A0
    LDXI16 RP0,[RP3+0] ; main.c:1409      LDXI16 RP0,[RP3+0]
.org 0x50A3
    ANDI R0,0x08 ; main.c:1410      ANDI R0,8
.org 0x50A6
    LDI R1,0x00 ; main.c:1411      LDI R1,0
.org 0x50A9
    OR R0,R1 ; main.c:1412      OR R0,R1
.org 0x50AB
    BEQ +31 ; main.c:1413      BEQ L_192
.org 0x50AD
    LDXI16 RP0,[RP3+8] ; main.c:1415      LDXI16 RP0,[RP3+8]
.org 0x50B0
    ANDI R0,0x08 ; main.c:1416      ANDI R0,8
.org 0x50B3
    LDI R1,0x00 ; main.c:1417      LDI R1,0
.org 0x50B6
    OR R0,R1 ; main.c:1418      OR R0,R1
.org 0x50B8
    LDI16 RP0,0x0000 ; main.c:1419      LDI16 RP0,0
.org 0x50BC
    BNE +2 ; main.c:1420      BNE +2
.org 0x50BE
    INC16 RP0 ; main.c:1421      INC16 RP0
.org 0x50C0
    OR R0,R1 ; main.c:1422      OR R0,R1
.org 0x50C2
    LDI16 RP0,0x0000 ; main.c:1423      LDI16 RP0,0
.org 0x50C6
    BEQ +2 ; main.c:1424      BEQ +2
.org 0x50C8
    INC16 RP0 ; main.c:1425      INC16 RP0
.org 0x50CA
    JR +4 ; main.c:1426      JR L_193
.org 0x50CC
    LDI16 RP0,0x0000 ; main.c:1428      LDI16 RP0,0
.org 0x50D0
    OR R0,R1 ; main.c:1430      OR R0,R1
.org 0x50D2
    BEQ +29 ; main.c:1431      BEQ L_190
.org 0x50D4
    LD R0,[0x963B] ; main.c:1433      LD R0,[c_646F6E65]
.org 0x50D8
    LDI R1,0x00 ; main.c:1434      LDI R1,0
.org 0x50DB
    OR R0,R1 ; main.c:1435      OR R0,R1
.org 0x50DD
    LDI16 RP0,0x0000 ; main.c:1436      LDI16 RP0,0
.org 0x50E1
    BNE +2 ; main.c:1437      BNE +2
.org 0x50E3
    INC16 RP0 ; main.c:1438      INC16 RP0
.org 0x50E5
    OR R0,R1 ; main.c:1439      OR R0,R1
.org 0x50E7
    LDI16 RP0,0x0000 ; main.c:1440      LDI16 RP0,0
.org 0x50EB
    BEQ +2 ; main.c:1441      BEQ +2
.org 0x50ED
    INC16 RP0 ; main.c:1442      INC16 RP0
.org 0x50EF
    JR +4 ; main.c:1443      JR L_191
.org 0x50F1
    LDI16 RP0,0x0000 ; main.c:1445      LDI16 RP0,0
.org 0x50F5
    OR R0,R1 ; main.c:1447      OR R0,R1
.org 0x50F7
    LDI16 RP0,0x0000 ; main.c:1448      LDI16 RP0,0
.org 0x50FB
    BEQ +2 ; main.c:1449      BEQ +2
.org 0x50FD
    INC16 RP0 ; main.c:1450      INC16 RP0
.org 0x50FF
    JR +4 ; main.c:1451      JR L_189
.org 0x5101
    LDI16 RP0,0x0001 ; main.c:1453      LDI16 RP0,1
.org 0x5105
    OR R0,R1 ; main.c:1455      OR R0,R1
.org 0x5107
    BEQ +22 ; main.c:1456      BEQ L_186
.org 0x5109
    LDXI R0,[RP3+13] ; main.c:1458      LDXI R0,[RP3+13]
.org 0x510C
    LDI R1,0x00 ; main.c:1459      LDI R1,0
.org 0x510F
    OR R0,R1 ; main.c:1460      OR R0,R1
.org 0x5111
    LDI16 RP0,0x0000 ; main.c:1461      LDI16 RP0,0
.org 0x5115
    BNE +2 ; main.c:1462      BNE +2
.org 0x5117
    INC16 RP0 ; main.c:1463      INC16 RP0
.org 0x5119
    LDI R1,0x00 ; main.c:1464      LDI R1,0
.org 0x511C
    STXI [RP3+13],R0 ; main.c:1465      STXI [RP3+13],R0
.org 0x511F
    CALL 0x0F9D ; main.c:1467      CALL c_61686E385F6D696C6C6973
.org 0x5122
    STXI16 [RP3+6],RP0 ; main.c:1468      STXI16 [RP3+6],RP0
.org 0x5125
    LDXI16 RP0,[RP3+6] ; main.c:1469      LDXI16 RP0,[RP3+6]
.org 0x5128
    LDXI16 RP1,[RP3+4] ; main.c:1470      LDXI16 RP1,[RP3+4]
.org 0x512B
    SUB16 RP0,RP1 ; main.c:1471      SUB16 RP0,RP1
.org 0x512D
    LDI16 RP1,0x0021 ; main.c:1472      LDI16 RP1,0x0021
.org 0x5131
    CMP16 RP0,RP1 ; main.c:1473      CMP16 RP0,RP1
.org 0x5133
    BHS +3 ; main.c:1474      BHS L_194
.org 0x5135
    JMP 0x54DD ; main.c:1476      JMP L_159
.org 0x5138
    LDXI16 RP0,[RP3+6] ; main.c:1478      LDXI16 RP0,[RP3+6]
.org 0x513B
    STXI16 [RP3+4],RP0 ; main.c:1479      STXI16 [RP3+4],RP0
.org 0x513E
    LD R0,[0x963A] ; main.c:1480      LD R0,[c_7469636B]
.org 0x5142
    LDI R1,0x00 ; main.c:1481      LDI R1,0
.org 0x5145
    MOV16 RP2,RP0 ; main.c:1482      MOV16 RP2,RP0
.org 0x5147
    INC16 RP0 ; main.c:1483      INC16 RP0
.org 0x5149
    LDI R1,0x00 ; main.c:1484      LDI R1,0
.org 0x514C
    ST [0x963A],R0 ; main.c:1485      ST [c_7469636B+0],R0
.org 0x5150
    MOV16 RP0,RP2 ; main.c:1486      MOV16 RP0,RP2
.org 0x5152
    LD R0,[0x9694] ; main.c:1487      LD R0,[g_box_chime_107]
.org 0x5156
    LDI R1,0x00 ; main.c:1488      LDI R1,0
.org 0x5159
    OR R0,R1 ; main.c:1489      OR R0,R1
.org 0x515B
    BEQ +28 ; main.c:1490      BEQ L_200
.org 0x515D
    LDXI R0,[RP3+13] ; main.c:1492      LDXI R0,[RP3+13]
.org 0x5160
    LDI R1,0x00 ; main.c:1493      LDI R1,0
.org 0x5163
    OR R0,R1 ; main.c:1494      OR R0,R1
.org 0x5165
    LDI16 RP0,0x0000 ; main.c:1495      LDI16 RP0,0
.org 0x5169
    BNE +2 ; main.c:1496      BNE +2
.org 0x516B
    INC16 RP0 ; main.c:1497      INC16 RP0
.org 0x516D
    OR R0,R1 ; main.c:1498      OR R0,R1
.org 0x516F
    LDI16 RP0,0x0000 ; main.c:1499      LDI16 RP0,0
.org 0x5173
    BEQ +2 ; main.c:1500      BEQ +2
.org 0x5175
    INC16 RP0 ; main.c:1501      INC16 RP0
.org 0x5177
    JR +4 ; main.c:1502      JR L_201
.org 0x5179
    LDI16 RP0,0x0000 ; main.c:1504      LDI16 RP0,0
.org 0x517D
    OR R0,R1 ; main.c:1506      OR R0,R1
.org 0x517F
    BEQ +29 ; main.c:1507      BEQ L_198
.org 0x5181
    LD R0,[0x963B] ; main.c:1509      LD R0,[c_646F6E65]
.org 0x5185
    LDI R1,0x00 ; main.c:1510      LDI R1,0
.org 0x5188
    OR R0,R1 ; main.c:1511      OR R0,R1
.org 0x518A
    LDI16 RP0,0x0000 ; main.c:1512      LDI16 RP0,0
.org 0x518E
    BNE +2 ; main.c:1513      BNE +2
.org 0x5190
    INC16 RP0 ; main.c:1514      INC16 RP0
.org 0x5192
    OR R0,R1 ; main.c:1515      OR R0,R1
.org 0x5194
    LDI16 RP0,0x0000 ; main.c:1516      LDI16 RP0,0
.org 0x5198
    BEQ +2 ; main.c:1517      BEQ +2
.org 0x519A
    INC16 RP0 ; main.c:1518      INC16 RP0
.org 0x519C
    JR +4 ; main.c:1519      JR L_199
.org 0x519E
    LDI16 RP0,0x0000 ; main.c:1521      LDI16 RP0,0
.org 0x51A2
    OR R0,R1 ; main.c:1523      OR R0,R1
.org 0x51A4
    BEQ +96 ; main.c:1524      BEQ L_196
.org 0x51A6
    LD R0,[0x9694] ; main.c:1526      LD R0,[g_box_chime_107]
.org 0x51AA
    LDI R1,0x00 ; main.c:1527      LDI R1,0
.org 0x51AD
    MOV16 RP2,RP0 ; main.c:1528      MOV16 RP2,RP0
.org 0x51AF
    DEC16 RP0 ; main.c:1529      DEC16 RP0
.org 0x51B1
    LDI R1,0x00 ; main.c:1530      LDI R1,0
.org 0x51B4
    ST [0x9694],R0 ; main.c:1531      ST [g_box_chime_107+0],R0
.org 0x51B8
    MOV16 RP0,RP2 ; main.c:1532      MOV16 RP0,RP2
.org 0x51BA
    LD R0,[0x9694] ; main.c:1533      LD R0,[g_box_chime_107]
.org 0x51BE
    LDI R1,0x00 ; main.c:1534      LDI R1,0
.org 0x51C1
    LDI16 RP1,0x0008 ; main.c:1535      LDI16 RP1,0x0008
.org 0x51C5
    CMP16 RP0,RP1 ; main.c:1536      CMP16 RP0,RP1
.org 0x51C7
    BNE +23 ; main.c:1537      BNE L_203
.org 0x51C9
    LDI16 RP0,0x0002 ; main.c:1539      LDI16 RP0,0x0002
.org 0x51CD
    LDI R1,0x00 ; main.c:1540      LDI R1,0
.org 0x51D0
    PUSH16 RP0 ; main.c:1541      PUSH16 RP0
.org 0x51D2
    LDI16 RP0,0x000C ; main.c:1542      LDI16 RP0,0x000C
.org 0x51D6
    LDI R1,0x00 ; main.c:1543      LDI R1,0
.org 0x51D9
    PUSH16 RP0 ; main.c:1544      PUSH16 RP0
.org 0x51DB
    CALL 0x1251 ; main.c:1545      CALL c_736F756E64
.org 0x51DE
    ADJSP +4 ; main.c:1546      ADJSP +4
.org 0x51E0
    LD R0,[0x9694] ; main.c:1548      LD R0,[g_box_chime_107]
.org 0x51E4
    LDI R1,0x00 ; main.c:1549      LDI R1,0
.org 0x51E7
    LDI16 RP1,0x0004 ; main.c:1550      LDI16 RP1,0x0004
.org 0x51EB
    CMP16 RP0,RP1 ; main.c:1551      CMP16 RP0,RP1
.org 0x51ED
    BNE +23 ; main.c:1552      BNE L_205
.org 0x51EF
    LDI16 RP0,0x0002 ; main.c:1554      LDI16 RP0,0x0002
.org 0x51F3
    LDI R1,0x00 ; main.c:1555      LDI R1,0
.org 0x51F6
    PUSH16 RP0 ; main.c:1556      PUSH16 RP0
.org 0x51F8
    LDI16 RP0,0x000F ; main.c:1557      LDI16 RP0,0x000F
.org 0x51FC
    LDI R1,0x00 ; main.c:1558      LDI R1,0
.org 0x51FF
    PUSH16 RP0 ; main.c:1559      PUSH16 RP0
.org 0x5201
    CALL 0x1251 ; main.c:1560      CALL c_736F756E64
.org 0x5204
    ADJSP +4 ; main.c:1561      ADJSP +4
.org 0x5206
    LDXI R0,[RP3+13] ; main.c:1565      LDXI R0,[RP3+13]
.org 0x5209
    LDI R1,0x00 ; main.c:1566      LDI R1,0
.org 0x520C
    OR R0,R1 ; main.c:1567      OR R0,R1
.org 0x520E
    BEQ +9 ; main.c:1568      BEQ L_207
.org 0x5210
    LDXI16 RP0,[RP3+0] ; main.c:1570      LDXI16 RP0,[RP3+0]
.org 0x5213
    STXI16 [RP3+8],RP0 ; main.c:1571      STXI16 [RP3+8],RP0
.org 0x5216
    JMP 0x54DD ; main.c:1572      JMP L_159
.org 0x5219
    LD R0,[0x963B] ; main.c:1575      LD R0,[c_646F6E65]
.org 0x521D
    LDI R1,0x00 ; main.c:1576      LDI R1,0
.org 0x5220
    OR R0,R1 ; main.c:1577      OR R0,R1
.org 0x5222
    BNE +3 ; main.c:1578      BNE +3
.org 0x5224
    JMP 0x53BE ; main.c:1579      JMP L_210
.org 0x5227
    LDXI16 RP0,[RP3+2] ; main.c:1580      LDXI16 RP0,[RP3+2]
.org 0x522A
    LDI16 RP1,0x000A ; main.c:1581      LDI16 RP1,0x000A
.org 0x522E
    CMP16 RP0,RP1 ; main.c:1582      CMP16 RP0,RP1
.org 0x5230
    BEQ +60 ; main.c:1583      BEQ L_215
.org 0x5232
    LDXI16 RP0,[RP3+0] ; main.c:1585      LDXI16 RP0,[RP3+0]
.org 0x5235
    ANDI R0,0x08 ; main.c:1586      ANDI R0,8
.org 0x5238
    LDI R1,0x00 ; main.c:1587      LDI R1,0
.org 0x523B
    OR R0,R1 ; main.c:1588      OR R0,R1
.org 0x523D
    BEQ +31 ; main.c:1589      BEQ L_217
.org 0x523F
    LDXI16 RP0,[RP3+8] ; main.c:1591      LDXI16 RP0,[RP3+8]
.org 0x5242
    ANDI R0,0x08 ; main.c:1592      ANDI R0,8
.org 0x5245
    LDI R1,0x00 ; main.c:1593      LDI R1,0
.org 0x5248
    OR R0,R1 ; main.c:1594      OR R0,R1
.org 0x524A
    LDI16 RP0,0x0000 ; main.c:1595      LDI16 RP0,0
.org 0x524E
    BNE +2 ; main.c:1596      BNE +2
.org 0x5250
    INC16 RP0 ; main.c:1597      INC16 RP0
.org 0x5252
    OR R0,R1 ; main.c:1598      OR R0,R1
.org 0x5254
    LDI16 RP0,0x0000 ; main.c:1599      LDI16 RP0,0
.org 0x5258
    BEQ +2 ; main.c:1600      BEQ +2
.org 0x525A
    INC16 RP0 ; main.c:1601      INC16 RP0
.org 0x525C
    JR +4 ; main.c:1602      JR L_218
.org 0x525E
    LDI16 RP0,0x0000 ; main.c:1604      LDI16 RP0,0
.org 0x5262
    OR R0,R1 ; main.c:1606      OR R0,R1
.org 0x5264
    LDI16 RP0,0x0000 ; main.c:1607      LDI16 RP0,0
.org 0x5268
    BEQ +2 ; main.c:1608      BEQ +2
.org 0x526A
    INC16 RP0 ; main.c:1609      INC16 RP0
.org 0x526C
    JR +4 ; main.c:1610      JR L_216
.org 0x526E
    LDI16 RP0,0x0001 ; main.c:1612      LDI16 RP0,1
.org 0x5272
    OR R0,R1 ; main.c:1614      OR R0,R1
.org 0x5274
    BNE +3 ; main.c:1615      BNE +3
.org 0x5276
    JMP 0x5336 ; main.c:1616      JMP L_213
.org 0x5279
    LD R0,[0x963B] ; main.c:1617      LD R0,[c_646F6E65]
.org 0x527D
    LDI R1,0x00 ; main.c:1618      LDI R1,0
.org 0x5280
    LDI16 RP1,0x0001 ; main.c:1619      LDI16 RP1,0x0001
.org 0x5284
    CMP16 RP0,RP1 ; main.c:1620      CMP16 RP0,RP1
.org 0x5286
    BNE +38 ; main.c:1621      BNE L_220
.org 0x5288
    LD R0,[0x9637] ; main.c:1623      LD R0,[c_6C6576656C]
.org 0x528C
    LDI R1,0x00 ; main.c:1624      LDI R1,0
.org 0x528F
    INC16 RP0 ; main.c:1625      INC16 RP0
.org 0x5291
    LDI16 RP1,0x0006 ; main.c:1626      LDI16 RP1,0x0006
.org 0x5295
    CALL 0x54FA ; main.c:1627      CALL __sdiv
.org 0x5298
    MOV16 RP0,RP2 ; main.c:1628      MOV16 RP0,RP2
.org 0x529A
    LDI R1,0x00 ; main.c:1629      LDI R1,0
.org 0x529D
    ST [0x9637],R0 ; main.c:1630      ST [c_6C6576656C+0],R0
.org 0x52A1
    LDI16 RP0,0x0000 ; main.c:1631      LDI16 RP0,0x0000
.org 0x52A5
    LDI R1,0x00 ; main.c:1632      LDI R1,0
.org 0x52A8
    ST [0x9689],R0 ; main.c:1633      ST [c_636865636B706F696E74+0],R0
.org 0x52AC
    JR +108 ; main.c:1635      JR L_221
.org 0x52AE
    LD R0,[0x963C] ; main.c:1637      LD R0,[c_6C69766573]
.org 0x52B2
    LDI R1,0x00 ; main.c:1638      LDI R1,0
.org 0x52B5
    LDI16 RP1,0x0001 ; main.c:1639      LDI16 RP1,0x0001
.org 0x52B9
    CMP16 RP0,RP1 ; main.c:1640      CMP16 RP0,RP1
.org 0x52BB
    BLE +33 ; main.c:1641      BLE L_223
.org 0x52BD
    LD R0,[0x963C] ; main.c:1643      LD R0,[c_6C69766573]
.org 0x52C1
    LDI R1,0x00 ; main.c:1644      LDI R1,0
.org 0x52C4
    MOV16 RP2,RP0 ; main.c:1645      MOV16 RP2,RP0
.org 0x52C6
    DEC16 RP0 ; main.c:1646      DEC16 RP0
.org 0x52C8
    LDI R1,0x00 ; main.c:1647      LDI R1,0
.org 0x52CB
    ST [0x963C],R0 ; main.c:1648      ST [c_6C69766573+0],R0
.org 0x52CF
    MOV16 RP0,RP2 ; main.c:1649      MOV16 RP0,RP2
.org 0x52D1
    LDI16 RP0,0x0000 ; main.c:1650      LDI16 RP0,0x0000
.org 0x52D5
    LDI R1,0x00 ; main.c:1651      LDI R1,0
.org 0x52D8
    ST [0x9687],R0 ; main.c:1652      ST [c_706F7765726564+0],R0
.org 0x52DC
    JR +60 ; main.c:1654      JR L_224
.org 0x52DE
    LDI16 RP0,0x0003 ; main.c:1656      LDI16 RP0,0x0003
.org 0x52E2
    LDI R1,0x00 ; main.c:1657      LDI R1,0
.org 0x52E5
    ST [0x963C],R0 ; main.c:1658      ST [c_6C69766573+0],R0
.org 0x52E9
    LDI16 RP0,0x0000 ; main.c:1659      LDI16 RP0,0x0000
.org 0x52ED
    ST16 [0x9633],RP0 ; main.c:1660      ST16 [c_636F696E73+0],RP0
.org 0x52F1
    LDI16 RP0,0x0000 ; main.c:1661      LDI16 RP0,0x0000
.org 0x52F5
    ST16 [0x9635],RP0 ; main.c:1662      ST16 [c_73636F7265+0],RP0
.org 0x52F9
    LDI16 RP0,0x0000 ; main.c:1663      LDI16 RP0,0x0000
.org 0x52FD
    LDI R1,0x00 ; main.c:1664      LDI R1,0
.org 0x5300
    ST [0x9637],R0 ; main.c:1665      ST [c_6C6576656C+0],R0
.org 0x5304
    LDI16 RP0,0x0000 ; main.c:1666      LDI16 RP0,0x0000
.org 0x5308
    LDI R1,0x00 ; main.c:1667      LDI R1,0
.org 0x530B
    ST [0x9687],R0 ; main.c:1668      ST [c_706F7765726564+0],R0
.org 0x530F
    LDI16 RP0,0x0000 ; main.c:1669      LDI16 RP0,0x0000
.org 0x5313
    LDI R1,0x00 ; main.c:1670      LDI R1,0
.org 0x5316
    ST [0x9689],R0 ; main.c:1671      ST [c_636865636B706F696E74+0],R0
.org 0x531A
    CALL 0x6D02 ; main.c:1675      CALL c_6C6576656C5F696E6974
.org 0x531D
    LDI16 RP0,0x0000 ; main.c:1676      LDI16 RP0,0x0000
.org 0x5321
    LDI R1,0x00 ; main.c:1677      LDI R1,0
.org 0x5324
    ST [0x9692],R0 ; main.c:1678      ST [g_grace_105+0],R0
.org 0x5328
    LDI16 RP0,0x0000 ; main.c:1679      LDI16 RP0,0x0000
.org 0x532C
    LDI R1,0x00 ; main.c:1680      LDI R1,0
.org 0x532F
    ST [0x9693],R0 ; main.c:1681      ST [g_queued_106+0],R0
.org 0x5333
    JMP 0x53B5 ; main.c:1683      JMP L_214
.org 0x5336
    LD16 RP0,[0x9631] ; main.c:1685      LD16 RP0,[c_63616D657261]
.org 0x533A
    SHR R1 ; main.c:1686      SHR R1
.org 0x533C
    RCR R0 ; main.c:1687      RCR R0
.org 0x533E
    SHR R1 ; main.c:1688      SHR R1
.org 0x5340
    RCR R0 ; main.c:1689      RCR R0
.org 0x5342
    SHR R1 ; main.c:1690      SHR R1
.org 0x5344
    RCR R0 ; main.c:1691      RCR R0
.org 0x5346
    LDI16 RP1,0x000C ; main.c:1692      LDI16 RP1,0x000C
.org 0x534A
    ADD16 RP0,RP1 ; main.c:1693      ADD16 RP0,RP1
.org 0x534C
    ANDI R0,0x3F ; main.c:1694      ANDI R0,63
.org 0x534F
    LDI R1,0x00 ; main.c:1695      LDI R1,0
.org 0x5352
    LDI R1,0x00 ; main.c:1696      LDI R1,0
.org 0x5355
    PUSH16 RP0 ; main.c:1697      PUSH16 RP0
.org 0x5357
    LDI16 RP0,0x000C ; main.c:1698      LDI16 RP0,0x000C
.org 0x535B
    LDI R1,0x00 ; main.c:1699      LDI R1,0
.org 0x535E
    PUSH16 RP0 ; main.c:1700      PUSH16 RP0
.org 0x5360
    LD R0,[0x963B] ; main.c:1701      LD R0,[c_646F6E65]
.org 0x5364
    LDI R1,0x00 ; main.c:1702      LDI R1,0
.org 0x5367
    LDI16 RP1,0x0001 ; main.c:1703      LDI16 RP1,0x0001
.org 0x536B
    CMP16 RP0,RP1 ; main.c:1704      CMP16 RP0,RP1
.org 0x536D
    BNE +6 ; main.c:1705      BNE L_228
.org 0x536F
    LDI16 RP0,0x5557 ; main.c:1707      LDI16 RP0,str_0
.org 0x5373
    JR +4 ; main.c:1708      JR L_229
.org 0x5375
    LDI16 RP0,0x5565 ; main.c:1710      LDI16 RP0,str_1
.org 0x5379
    PUSH16 RP0 ; main.c:1712      PUSH16 RP0
.org 0x537B
    CALL 0x659E ; main.c:1713      CALL c_746578745F6174
.org 0x537E
    ADJSP +6 ; main.c:1714      ADJSP +6
.org 0x5380
    LD16 RP0,[0x9631] ; main.c:1715      LD16 RP0,[c_63616D657261]
.org 0x5384
    SHR R1 ; main.c:1716      SHR R1
.org 0x5386
    RCR R0 ; main.c:1717      RCR R0
.org 0x5388
    SHR R1 ; main.c:1718      SHR R1
.org 0x538A
    RCR R0 ; main.c:1719      RCR R0
.org 0x538C
    SHR R1 ; main.c:1720      SHR R1
.org 0x538E
    RCR R0 ; main.c:1721      RCR R0
.org 0x5390
    LDI16 RP1,0x000C ; main.c:1722      LDI16 RP1,0x000C
.org 0x5394
    ADD16 RP0,RP1 ; main.c:1723      ADD16 RP0,RP1
.org 0x5396
    ANDI R0,0x3F ; main.c:1724      ANDI R0,63
.org 0x5399
    LDI R1,0x00 ; main.c:1725      LDI R1,0
.org 0x539C
    LDI R1,0x00 ; main.c:1726      LDI R1,0
.org 0x539F
    PUSH16 RP0 ; main.c:1727      PUSH16 RP0
.org 0x53A1
    LDI16 RP0,0x000E ; main.c:1728      LDI16 RP0,0x000E
.org 0x53A5
    LDI R1,0x00 ; main.c:1729      LDI R1,0
.org 0x53A8
    PUSH16 RP0 ; main.c:1730      PUSH16 RP0
.org 0x53AA
    LDI16 RP0,0x556F ; main.c:1731      LDI16 RP0,str_2
.org 0x53AE
    PUSH16 RP0 ; main.c:1732      PUSH16 RP0
.org 0x53B0
    CALL 0x659E ; main.c:1733      CALL c_746578745F6174
.org 0x53B3
    ADJSP +6 ; main.c:1734      ADJSP +6
.org 0x53B5
    LDXI16 RP0,[RP3+0] ; main.c:1737      LDXI16 RP0,[RP3+0]
.org 0x53B8
    STXI16 [RP3+8],RP0 ; main.c:1738      STXI16 [RP3+8],RP0
.org 0x53BB
    JMP 0x54DD ; main.c:1739      JMP L_159
.org 0x53BE
    LDXI R0,[RP3+10] ; main.c:1742      LDXI R0,[RP3+10]
.org 0x53C1
    LDI R1,0x00 ; main.c:1743      LDI R1,0
.org 0x53C4
    OR R0,R1 ; main.c:1744      OR R0,R1
.org 0x53C6
    BEQ +58 ; main.c:1745      BEQ L_230
.org 0x53C8
    LDXI R0,[RP3+10] ; main.c:1747      LDXI R0,[RP3+10]
.org 0x53CB
    LDI R1,0x00 ; main.c:1748      LDI R1,0
.org 0x53CE
    MOV16 RP2,RP0 ; main.c:1749      MOV16 RP2,RP0
.org 0x53D0
    DEC16 RP0 ; main.c:1750      DEC16 RP0
.org 0x53D2
    LDI R1,0x00 ; main.c:1751      LDI R1,0
.org 0x53D5
    STXI [RP3+10],R0 ; main.c:1752      STXI [RP3+10],R0
.org 0x53D8
    MOV16 RP0,RP2 ; main.c:1753      MOV16 RP0,RP2
.org 0x53DA
    LDXI16 RP0,[RP3+0] ; main.c:1754      LDXI16 RP0,[RP3+0]
.org 0x53DD
    PUSH16 RP0 ; main.c:1755      PUSH16 RP0
.org 0x53DF
    LDXI R0,[RP3+11] ; main.c:1756      LDXI R0,[RP3+11]
.org 0x53E2
    LDI R1,0x00 ; main.c:1757      LDI R1,0
.org 0x53E5
    LDI16 RP1,0x0001 ; main.c:1758      LDI16 RP1,0x0001
.org 0x53E9
    CMP16 RP0,RP1 ; main.c:1759      CMP16 RP0,RP1
.org 0x53EB
    BNE +6 ; main.c:1760      BNE L_233
.org 0x53ED
    LDI16 RP0,0x0040 ; main.c:1762      LDI16 RP0,0x0040
.org 0x53F1
    JR +4 ; main.c:1763      JR L_234
.org 0x53F3
    LDI16 RP0,0x0080 ; main.c:1765      LDI16 RP0,0x0080
.org 0x53F7
    MOV16 RP1,RP0 ; main.c:1767      MOV16 RP1,RP0
.org 0x53F9
    POP16 RP0 ; main.c:1768      POP16 RP0
.org 0x53FB
    OR R0,R2 ; main.c:1769      OR R0,R2
.org 0x53FD
    OR R1,R3 ; main.c:1770      OR R1,R3
.org 0x53FF
    STXI16 [RP3+0],RP0 ; main.c:1771      STXI16 [RP3+0],RP0
.org 0x5402
    LDXI R0,[RP3+12] ; main.c:1774      LDXI R0,[RP3+12]
.org 0x5405
    LDI R1,0x00 ; main.c:1775      LDI R1,0
.org 0x5408
    OR R0,R1 ; main.c:1776      OR R0,R1
.org 0x540A
    BEQ +9 ; main.c:1777      BEQ L_235
.org 0x540C
    LDXI16 RP0,[RP3+0] ; main.c:1779      LDXI16 RP0,[RP3+0]
.org 0x540F
    ORI R1,0x01 ; main.c:1780      ORI R1,1
.org 0x5412
    STXI16 [RP3+0],RP0 ; main.c:1781      STXI16 [RP3+0],RP0
.org 0x5415
    LDXI R0,[RP3+14] ; main.c:1783      LDXI R0,[RP3+14]
.org 0x5418
    LDI R1,0x00 ; main.c:1784      LDI R1,0
.org 0x541B
    OR R0,R1 ; main.c:1785      OR R0,R1
.org 0x541D
    BEQ +27 ; main.c:1786      BEQ L_237
.org 0x541F
    LDXI16 RP0,[RP3+0] ; main.c:1788      LDXI16 RP0,[RP3+0]
.org 0x5422
    ORI R0,0x01 ; main.c:1789      ORI R0,1
.org 0x5425
    STXI16 [RP3+0],RP0 ; main.c:1790      STXI16 [RP3+0],RP0
.org 0x5428
    LDXI R0,[RP3+14] ; main.c:1791      LDXI R0,[RP3+14]
.org 0x542B
    LDI R1,0x00 ; main.c:1792      LDI R1,0
.org 0x542E
    MOV16 RP2,RP0 ; main.c:1793      MOV16 RP2,RP0
.org 0x5430
    DEC16 RP0 ; main.c:1794      DEC16 RP0
.org 0x5432
    LDI R1,0x00 ; main.c:1795      LDI R1,0
.org 0x5435
    STXI [RP3+14],R0 ; main.c:1796      STXI [RP3+14],R0
.org 0x5438
    MOV16 RP0,RP2 ; main.c:1797      MOV16 RP0,RP2
.org 0x543A
    LDXI16 RP0,[RP3+0] ; main.c:1800      LDXI16 RP0,[RP3+0]
.org 0x543D
    PUSH16 RP0 ; main.c:1801      PUSH16 RP0
.org 0x543F
    LDXI R0,[RP3+12] ; main.c:1802      LDXI R0,[RP3+12]
.org 0x5442
    LDI R1,0x00 ; main.c:1803      LDI R1,0
.org 0x5445
    OR R0,R1 ; main.c:1804      OR R0,R1
.org 0x5447
    BNE +60 ; main.c:1805      BNE L_240
.org 0x5449
    LDXI16 RP0,[RP3+0] ; main.c:1807      LDXI16 RP0,[RP3+0]
.org 0x544C
    LDI R0,0x00 ; main.c:1808      LDI R0,0
.org 0x544F
    ANDI R1,0x01 ; main.c:1809      ANDI R1,1
.org 0x5452
    OR R0,R1 ; main.c:1810      OR R0,R1
.org 0x5454
    BEQ +31 ; main.c:1811      BEQ L_242
.org 0x5456
    LDXI16 RP0,[RP3+8] ; main.c:1813      LDXI16 RP0,[RP3+8]
.org 0x5459
    LDI R0,0x00 ; main.c:1814      LDI R0,0
.org 0x545C
    ANDI R1,0x01 ; main.c:1815      ANDI R1,1
.org 0x545F
    OR R0,R1 ; main.c:1816      OR R0,R1
.org 0x5461
    LDI16 RP0,0x0000 ; main.c:1817      LDI16 RP0,0
.org 0x5465
    BNE +2 ; main.c:1818      BNE +2
.org 0x5467
    INC16 RP0 ; main.c:1819      INC16 RP0
.org 0x5469
    OR R0,R1 ; main.c:1820      OR R0,R1
.org 0x546B
    LDI16 RP0,0x0000 ; main.c:1821      LDI16 RP0,0
.org 0x546F
    BEQ +2 ; main.c:1822      BEQ +2
.org 0x5471
    INC16 RP0 ; main.c:1823      INC16 RP0
.org 0x5473
    JR +4 ; main.c:1824      JR L_243
.org 0x5475
    LDI16 RP0,0x0000 ; main.c:1826      LDI16 RP0,0
.org 0x5479
    OR R0,R1 ; main.c:1828      OR R0,R1
.org 0x547B
    LDI16 RP0,0x0000 ; main.c:1829      LDI16 RP0,0
.org 0x547F
    BEQ +2 ; main.c:1830      BEQ +2
.org 0x5481
    INC16 RP0 ; main.c:1831      INC16 RP0
.org 0x5483
    JR +4 ; main.c:1832      JR L_241
.org 0x5485
    LDI16 RP0,0x0001 ; main.c:1834      LDI16 RP0,1
.org 0x5489
    LDI R1,0x00 ; main.c:1836      LDI R1,0
.org 0x548C
    PUSH16 RP0 ; main.c:1837      PUSH16 RP0
.org 0x548E
    CALL 0x45C3 ; main.c:1838      CALL c_70687973696373
.org 0x5491
    ADJSP +4 ; main.c:1839      ADJSP +4
.org 0x5493
    LDI16 RP0,0x0000 ; main.c:1840      LDI16 RP0,0x0000
.org 0x5497
    LDI R1,0x00 ; main.c:1841      LDI R1,0
.org 0x549A
    STXI [RP3+12],R0 ; main.c:1842      STXI [RP3+12],R0
.org 0x549D
    LDXI16 RP0,[RP3+0] ; main.c:1843      LDXI16 RP0,[RP3+0]
.org 0x54A0
    STXI16 [RP3+8],RP0 ; main.c:1844      STXI16 [RP3+8],RP0
.org 0x54A3
    LD R0,[0x9688] ; main.c:1845      LD R0,[c_696E76756C6E]
.org 0x54A7
    LDI R1,0x00 ; main.c:1846      LDI R1,0
.org 0x54AA
    OR R0,R1 ; main.c:1847      OR R0,R1
.org 0x54AC
    BEQ +20 ; main.c:1848      BEQ L_244
.org 0x54AE
    LD R0,[0x9688] ; main.c:1850      LD R0,[c_696E76756C6E]
.org 0x54B2
    LDI R1,0x00 ; main.c:1851      LDI R1,0
.org 0x54B5
    MOV16 RP2,RP0 ; main.c:1852      MOV16 RP2,RP0
.org 0x54B7
    DEC16 RP0 ; main.c:1853      DEC16 RP0
.org 0x54B9
    LDI R1,0x00 ; main.c:1854      LDI R1,0
.org 0x54BC
    ST [0x9688],R0 ; main.c:1855      ST [c_696E76756C6E+0],R0
.org 0x54C0
    MOV16 RP0,RP2 ; main.c:1856      MOV16 RP0,RP2
.org 0x54C2
    LD R0,[0x963B] ; main.c:1858      LD R0,[c_646F6E65]
.org 0x54C6
    LDI R1,0x00 ; main.c:1859      LDI R1,0
.org 0x54C9
    OR R0,R1 ; main.c:1860      OR R0,R1
.org 0x54CB
    LDI16 RP0,0x0000 ; main.c:1861      LDI16 RP0,0
.org 0x54CF
    BNE +2 ; main.c:1862      BNE +2
.org 0x54D1
    INC16 RP0 ; main.c:1863      INC16 RP0
.org 0x54D3
    OR R0,R1 ; main.c:1864      OR R0,R1
.org 0x54D5
    BEQ +3 ; main.c:1865      BEQ L_246
.org 0x54D7
    CALL 0x6D0C ; main.c:1867      CALL c_656E656D6965735F7469636B
.org 0x54DA
    CALL 0x6D16 ; main.c:1869      CALL c_72656E646572
.org 0x54DD
    JMP 0x4F35 ; main.c:1872      JMP L_158
.org 0x54E0
    CALL 0x11F7 ; main.c:1875      CALL c_617564696F5F73687574646F776E
.org 0x54E3
    CALL 0x0F91 ; main.c:1876      CALL c_61686E385F746578745F7265736574
.org 0x54E6
    LDI16 RP0,0x0000 ; main.c:1877      LDI16 RP0,0x0000
.org 0x54EA
    JR +4 ; main.c:1878      JR L_142
.org 0x54EC
    LDI16 RP0,0x0000 ; main.c:1880      LDI16 RP0,0
.org 0x54F0
    LDI16 RP1,0x000F ; main.c:1882      LDI16 RP1,15
.org 0x54F4
    ADD16 RP3,RP1 ; main.c:1883      ADD16 RP3,RP1
.org 0x54F6
    RET ; main.c:1884      RET
.org 0x54F7
    HALT ; main.c:1886      HALT
.org 0x54F8
    JR -3 ; main.c:1887      JR __frame_fault
.org 0x54FA
    PUSH16 RP3 ; main.c:1892      PUSH16 RP3
.org 0x54FC
    LDI R7,0x00 ; main.c:1893      LDI R7,0
.org 0x54FF
    TEST R1,R1 ; main.c:1894      TEST R1,R1
.org 0x5501
    BPL +9 ; main.c:1895      BPL __div_rhs
.org 0x5503
    NOT R0 ; main.c:1896      NOT R0
.org 0x5505
    NOT R1 ; main.c:1897      NOT R1
.org 0x5507
    INC16 RP0 ; main.c:1898      INC16 RP0
.org 0x5509
    LDI R7,0x03 ; main.c:1899      LDI R7,3
.org 0x550C
    TEST R3,R3 ; main.c:1901      TEST R3,R3
.org 0x550E
    BPL +16 ; main.c:1902      BPL __div_run
.org 0x5510
    NOT R2 ; main.c:1903      NOT R2
.org 0x5512
    NOT R3 ; main.c:1904      NOT R3
.org 0x5514
    INC16 RP1 ; main.c:1905      INC16 RP1
.org 0x5516
    XORI R7,0x01 ; main.c:1906      XORI R7,1
.org 0x5519
    JR +5 ; main.c:1907      JR __div_run
.org 0x551B
    PUSH16 RP3 ; main.c:1909      PUSH16 RP3
.org 0x551D
    LDI R7,0x00 ; main.c:1910      LDI R7,0
.org 0x5520
    MOV R6,R2 ; main.c:1912      MOV R6,R2
.org 0x5522
    OR R6,R3 ; main.c:1913      OR R6,R3
.org 0x5524
    BEQ +46 ; main.c:1914      BEQ __div_zero
.org 0x5526
    LDI R6,0x10 ; main.c:1915      LDI R6,16
.org 0x5529
    LDI16 RP2,0x0000 ; main.c:1916      LDI16 RP2,0
.org 0x552D
    ADD16 RP0,RP0 ; main.c:1918      ADD16 RP0,RP0
.org 0x552F
    ADC16 RP2,RP2 ; main.c:1919      ADC16 RP2,RP2
.org 0x5531
    CMP16 RP2,RP1 ; main.c:1920      CMP16 RP2,RP1
.org 0x5533
    BLO +4 ; main.c:1921      BLO __div_next
.org 0x5535
    SUB16 RP2,RP1 ; main.c:1922      SUB16 RP2,RP1
.org 0x5537
    INC16 RP0 ; main.c:1923      INC16 RP0
.org 0x5539
    DEC R6 ; main.c:1925      DEC R6
.org 0x553B
    BNE -16 ; main.c:1926      BNE __div_loop
.org 0x553D
    SHR R7 ; main.c:1927      SHR R7
.org 0x553F
    BCC +6 ; main.c:1928      BCC __div_sign_r
.org 0x5541
    NOT R0 ; main.c:1929      NOT R0
.org 0x5543
    NOT R1 ; main.c:1930      NOT R1
.org 0x5545
    INC16 RP0 ; main.c:1931      INC16 RP0
.org 0x5547
    SHR R7 ; main.c:1933      SHR R7
.org 0x5549
    BCC +6 ; main.c:1934      BCC __div_done
.org 0x554B
    NOT R4 ; main.c:1935      NOT R4
.org 0x554D
    NOT R5 ; main.c:1936      NOT R5
.org 0x554F
    INC16 RP2 ; main.c:1937      INC16 RP2
.org 0x5551
    POP16 RP3 ; main.c:1939      POP16 RP3
.org 0x5553
    RET ; main.c:1940      RET
.org 0x5554
    HALT ; main.c:1942      HALT
.org 0x5555
    JR -3 ; main.c:1943      JR __div_zero
.org 0x5557
    .byte 0x50,0x41,0x53,0x54,0x41,0x20,0x52,0x45,0x53,0x43,0x55,0x45,0x44,0x00
.org 0x5565
    .byte 0x4D,0x41,0x4D,0x4D,0x41,0x20,0x4D,0x49,0x41,0x00
.org 0x556F
    .byte 0x50,0x52,0x45,0x53,0x53,0x20,0x45,0x4E,0x54,0x45,0x52,0x00
.org 0x557B
    LDI16 RP0,0x0015 ; terrain.c:21      LDI16 RP0,0x0015
.org 0x557F
    LDI R1,0x00 ; terrain.c:23      LDI R1,0
.org 0x5582
    ST [0x9695],R0 ; terrain.c:24      ST [c_70697473+0],R0
.org 0x5586
    LDI16 RP0,0x0016 ; terrain.c:26      LDI16 RP0,0x0016
.org 0x558A
    LDI R1,0x00 ; terrain.c:28      LDI R1,0
.org 0x558D
    ST [0x9696],R0 ; terrain.c:29      ST [c_70697473+1],R0
.org 0x5591
    LDI16 RP0,0x002D ; terrain.c:31      LDI16 RP0,0x002D
.org 0x5595
    LDI R1,0x00 ; terrain.c:33      LDI R1,0
.org 0x5598
    ST [0x9697],R0 ; terrain.c:34      ST [c_70697473+2],R0
.org 0x559C
    LDI16 RP0,0x002E ; terrain.c:36      LDI16 RP0,0x002E
.org 0x55A0
    LDI R1,0x00 ; terrain.c:38      LDI R1,0
.org 0x55A3
    ST [0x9698],R0 ; terrain.c:39      ST [c_70697473+3],R0
.org 0x55A7
    LDI16 RP0,0x004D ; terrain.c:41      LDI16 RP0,0x004D
.org 0x55AB
    LDI R1,0x00 ; terrain.c:43      LDI R1,0
.org 0x55AE
    ST [0x9699],R0 ; terrain.c:44      ST [c_70697473+4],R0
.org 0x55B2
    LDI16 RP0,0x004E ; terrain.c:46      LDI16 RP0,0x004E
.org 0x55B6
    LDI R1,0x00 ; terrain.c:48      LDI R1,0
.org 0x55B9
    ST [0x969A],R0 ; terrain.c:49      ST [c_70697473+5],R0
.org 0x55BD
    LDI16 RP0,0x0011 ; terrain.c:51      LDI16 RP0,0x0011
.org 0x55C1
    LDI R1,0x00 ; terrain.c:53      LDI R1,0
.org 0x55C4
    ST [0x969B],R0 ; terrain.c:54      ST [c_70697473+6],R0
.org 0x55C8
    LDI16 RP0,0x0012 ; terrain.c:56      LDI16 RP0,0x0012
.org 0x55CC
    LDI R1,0x00 ; terrain.c:58      LDI R1,0
.org 0x55CF
    ST [0x969C],R0 ; terrain.c:59      ST [c_70697473+7],R0
.org 0x55D3
    LDI16 RP0,0x0026 ; terrain.c:61      LDI16 RP0,0x0026
.org 0x55D7
    LDI R1,0x00 ; terrain.c:63      LDI R1,0
.org 0x55DA
    ST [0x969D],R0 ; terrain.c:64      ST [c_70697473+8],R0
.org 0x55DE
    LDI16 RP0,0x0027 ; terrain.c:66      LDI16 RP0,0x0027
.org 0x55E2
    LDI R1,0x00 ; terrain.c:68      LDI R1,0
.org 0x55E5
    ST [0x969E],R0 ; terrain.c:69      ST [c_70697473+9],R0
.org 0x55E9
    LDI16 RP0,0x0041 ; terrain.c:71      LDI16 RP0,0x0041
.org 0x55ED
    LDI R1,0x00 ; terrain.c:73      LDI R1,0
.org 0x55F0
    ST [0x969F],R0 ; terrain.c:74      ST [c_70697473+10],R0
.org 0x55F4
    LDI16 RP0,0x0042 ; terrain.c:76      LDI16 RP0,0x0042
.org 0x55F8
    LDI R1,0x00 ; terrain.c:78      LDI R1,0
.org 0x55FB
    ST [0x96A0],R0 ; terrain.c:79      ST [c_70697473+11],R0
.org 0x55FF
    LDI16 RP0,0x0019 ; terrain.c:81      LDI16 RP0,0x0019
.org 0x5603
    LDI R1,0x00 ; terrain.c:83      LDI R1,0
.org 0x5606
    ST [0x96A1],R0 ; terrain.c:84      ST [c_70697473+12],R0
.org 0x560A
    LDI16 RP0,0x001A ; terrain.c:86      LDI16 RP0,0x001A
.org 0x560E
    LDI R1,0x00 ; terrain.c:88      LDI R1,0
.org 0x5611
    ST [0x96A2],R0 ; terrain.c:89      ST [c_70697473+13],R0
.org 0x5615
    LDI16 RP0,0x0034 ; terrain.c:91      LDI16 RP0,0x0034
.org 0x5619
    LDI R1,0x00 ; terrain.c:93      LDI R1,0
.org 0x561C
    ST [0x96A3],R0 ; terrain.c:94      ST [c_70697473+14],R0
.org 0x5620
    LDI16 RP0,0x0035 ; terrain.c:96      LDI16 RP0,0x0035
.org 0x5624
    LDI R1,0x00 ; terrain.c:98      LDI R1,0
.org 0x5627
    ST [0x96A4],R0 ; terrain.c:99      ST [c_70697473+15],R0
.org 0x562B
    LDI16 RP0,0x0058 ; terrain.c:101      LDI16 RP0,0x0058
.org 0x562F
    LDI R1,0x00 ; terrain.c:103      LDI R1,0
.org 0x5632
    ST [0x96A5],R0 ; terrain.c:104      ST [c_70697473+16],R0
.org 0x5636
    LDI16 RP0,0x0059 ; terrain.c:106      LDI16 RP0,0x0059
.org 0x563A
    LDI R1,0x00 ; terrain.c:108      LDI R1,0
.org 0x563D
    ST [0x96A6],R0 ; terrain.c:109      ST [c_70697473+17],R0
.org 0x5641
    LDI16 RP0,0x0013 ; terrain.c:111      LDI16 RP0,0x0013
.org 0x5645
    LDI R1,0x00 ; terrain.c:113      LDI R1,0
.org 0x5648
    ST [0x96A7],R0 ; terrain.c:114      ST [c_70697473+18],R0
.org 0x564C
    LDI16 RP0,0x0014 ; terrain.c:116      LDI16 RP0,0x0014
.org 0x5650
    LDI R1,0x00 ; terrain.c:118      LDI R1,0
.org 0x5653
    ST [0x96A8],R0 ; terrain.c:119      ST [c_70697473+19],R0
.org 0x5657
    LDI16 RP0,0x002F ; terrain.c:121      LDI16 RP0,0x002F
.org 0x565B
    LDI R1,0x00 ; terrain.c:123      LDI R1,0
.org 0x565E
    ST [0x96A9],R0 ; terrain.c:124      ST [c_70697473+20],R0
.org 0x5662
    LDI16 RP0,0x0030 ; terrain.c:126      LDI16 RP0,0x0030
.org 0x5666
    LDI R1,0x00 ; terrain.c:128      LDI R1,0
.org 0x5669
    ST [0x96AA],R0 ; terrain.c:129      ST [c_70697473+21],R0
.org 0x566D
    LDI16 RP0,0x0053 ; terrain.c:131      LDI16 RP0,0x0053
.org 0x5671
    LDI R1,0x00 ; terrain.c:133      LDI R1,0
.org 0x5674
    ST [0x96AB],R0 ; terrain.c:134      ST [c_70697473+22],R0
.org 0x5678
    LDI16 RP0,0x0054 ; terrain.c:136      LDI16 RP0,0x0054
.org 0x567C
    LDI R1,0x00 ; terrain.c:138      LDI R1,0
.org 0x567F
    ST [0x96AC],R0 ; terrain.c:139      ST [c_70697473+23],R0
.org 0x5683
    LDI16 RP0,0x0018 ; terrain.c:141      LDI16 RP0,0x0018
.org 0x5687
    LDI R1,0x00 ; terrain.c:143      LDI R1,0
.org 0x568A
    ST [0x96AD],R0 ; terrain.c:144      ST [c_70697473+24],R0
.org 0x568E
    LDI16 RP0,0x0019 ; terrain.c:146      LDI16 RP0,0x0019
.org 0x5692
    LDI R1,0x00 ; terrain.c:148      LDI R1,0
.org 0x5695
    ST [0x96AE],R0 ; terrain.c:149      ST [c_70697473+25],R0
.org 0x5699
    LDI16 RP0,0x0037 ; terrain.c:151      LDI16 RP0,0x0037
.org 0x569D
    LDI R1,0x00 ; terrain.c:153      LDI R1,0
.org 0x56A0
    ST [0x96AF],R0 ; terrain.c:154      ST [c_70697473+26],R0
.org 0x56A4
    LDI16 RP0,0x0038 ; terrain.c:156      LDI16 RP0,0x0038
.org 0x56A8
    LDI R1,0x00 ; terrain.c:158      LDI R1,0
.org 0x56AB
    ST [0x96B0],R0 ; terrain.c:159      ST [c_70697473+27],R0
.org 0x56AF
    LDI16 RP0,0x005A ; terrain.c:161      LDI16 RP0,0x005A
.org 0x56B3
    LDI R1,0x00 ; terrain.c:163      LDI R1,0
.org 0x56B6
    ST [0x96B1],R0 ; terrain.c:164      ST [c_70697473+28],R0
.org 0x56BA
    LDI16 RP0,0x005B ; terrain.c:166      LDI16 RP0,0x005B
.org 0x56BE
    LDI R1,0x00 ; terrain.c:168      LDI R1,0
.org 0x56C1
    ST [0x96B2],R0 ; terrain.c:169      ST [c_70697473+29],R0
.org 0x56C5
    LDI16 RP0,0x001C ; terrain.c:171      LDI16 RP0,0x001C
.org 0x56C9
    LDI R1,0x00 ; terrain.c:173      LDI R1,0
.org 0x56CC
    ST [0x96B3],R0 ; terrain.c:174      ST [c_70697473+30],R0
.org 0x56D0
    LDI16 RP0,0x001D ; terrain.c:176      LDI16 RP0,0x001D
.org 0x56D4
    LDI R1,0x00 ; terrain.c:178      LDI R1,0
.org 0x56D7
    ST [0x96B4],R0 ; terrain.c:179      ST [c_70697473+31],R0
.org 0x56DB
    LDI16 RP0,0x003C ; terrain.c:181      LDI16 RP0,0x003C
.org 0x56DF
    LDI R1,0x00 ; terrain.c:183      LDI R1,0
.org 0x56E2
    ST [0x96B5],R0 ; terrain.c:184      ST [c_70697473+32],R0
.org 0x56E6
    LDI16 RP0,0x003D ; terrain.c:186      LDI16 RP0,0x003D
.org 0x56EA
    LDI R1,0x00 ; terrain.c:188      LDI R1,0
.org 0x56ED
    ST [0x96B6],R0 ; terrain.c:189      ST [c_70697473+33],R0
.org 0x56F1
    LDI16 RP0,0x0061 ; terrain.c:191      LDI16 RP0,0x0061
.org 0x56F5
    LDI R1,0x00 ; terrain.c:193      LDI R1,0
.org 0x56F8
    ST [0x96B7],R0 ; terrain.c:194      ST [c_70697473+34],R0
.org 0x56FC
    LDI16 RP0,0x0062 ; terrain.c:196      LDI16 RP0,0x0062
.org 0x5700
    LDI R1,0x00 ; terrain.c:198      LDI R1,0
.org 0x5703
    ST [0x96B8],R0 ; terrain.c:199      ST [c_70697473+35],R0
.org 0x5707
    LDI16 RP0,0x0008 ; terrain.c:201      LDI16 RP0,0x0008
.org 0x570B
    LDI R1,0x00 ; terrain.c:203      LDI R1,0
.org 0x570E
    ST [0x96B9],R0 ; terrain.c:204      ST [c_706C6174666F726D73+0],R0
.org 0x5712
    LDI16 RP0,0x0010 ; terrain.c:206      LDI16 RP0,0x0010
.org 0x5716
    LDI R1,0x00 ; terrain.c:208      LDI R1,0
.org 0x5719
    ST [0x96BA],R0 ; terrain.c:209      ST [c_706C6174666F726D73+1],R0
.org 0x571D
    LDI16 RP0,0x0020 ; terrain.c:211      LDI16 RP0,0x0020
.org 0x5721
    LDI R1,0x00 ; terrain.c:213      LDI R1,0
.org 0x5724
    ST [0x96BB],R0 ; terrain.c:214      ST [c_706C6174666F726D73+2],R0
.org 0x5728
    LDI16 RP0,0x0028 ; terrain.c:216      LDI16 RP0,0x0028
.org 0x572C
    LDI R1,0x00 ; terrain.c:218      LDI R1,0
.org 0x572F
    ST [0x96BC],R0 ; terrain.c:219      ST [c_706C6174666F726D73+3],R0
.org 0x5733
    LDI16 RP0,0x0038 ; terrain.c:221      LDI16 RP0,0x0038
.org 0x5737
    LDI R1,0x00 ; terrain.c:223      LDI R1,0
.org 0x573A
    ST [0x96BD],R0 ; terrain.c:224      ST [c_706C6174666F726D73+4],R0
.org 0x573E
    LDI16 RP0,0x0048 ; terrain.c:226      LDI16 RP0,0x0048
.org 0x5742
    LDI R1,0x00 ; terrain.c:228      LDI R1,0
.org 0x5745
    ST [0x96BE],R0 ; terrain.c:229      ST [c_706C6174666F726D73+5],R0
.org 0x5749
    LDI16 RP0,0x0058 ; terrain.c:231      LDI16 RP0,0x0058
.org 0x574D
    LDI R1,0x00 ; terrain.c:233      LDI R1,0
.org 0x5750
    ST [0x96BF],R0 ; terrain.c:234      ST [c_706C6174666F726D73+6],R0
.org 0x5754
    LDI16 RP0,0x0068 ; terrain.c:236      LDI16 RP0,0x0068
.org 0x5758
    LDI R1,0x00 ; terrain.c:238      LDI R1,0
.org 0x575B
    ST [0x96C0],R0 ; terrain.c:239      ST [c_706C6174666F726D73+7],R0
.org 0x575F
    LDI16 RP0,0x0008 ; terrain.c:241      LDI16 RP0,0x0008
.org 0x5763
    LDI R1,0x00 ; terrain.c:243      LDI R1,0
.org 0x5766
    ST [0x96C1],R0 ; terrain.c:244      ST [c_706C6174666F726D73+8],R0
.org 0x576A
    LDI16 RP0,0x0018 ; terrain.c:246      LDI16 RP0,0x0018
.org 0x576E
    LDI R1,0x00 ; terrain.c:248      LDI R1,0
.org 0x5771
    ST [0x96C2],R0 ; terrain.c:249      ST [c_706C6174666F726D73+9],R0
.org 0x5775
    LDI16 RP0,0x0020 ; terrain.c:251      LDI16 RP0,0x0020
.org 0x5779
    LDI R1,0x00 ; terrain.c:253      LDI R1,0
.org 0x577C
    ST [0x96C3],R0 ; terrain.c:254      ST [c_706C6174666F726D73+10],R0
.org 0x5780
    LDI16 RP0,0x0030 ; terrain.c:256      LDI16 RP0,0x0030
.org 0x5784
    LDI R1,0x00 ; terrain.c:258      LDI R1,0
.org 0x5787
    ST [0x96C4],R0 ; terrain.c:259      ST [c_706C6174666F726D73+11],R0
.org 0x578B
    LDI16 RP0,0x0038 ; terrain.c:261      LDI16 RP0,0x0038
.org 0x578F
    LDI R1,0x00 ; terrain.c:263      LDI R1,0
.org 0x5792
    ST [0x96C5],R0 ; terrain.c:264      ST [c_706C6174666F726D73+12],R0
.org 0x5796
    LDI16 RP0,0x0050 ; terrain.c:266      LDI16 RP0,0x0050
.org 0x579A
    LDI R1,0x00 ; terrain.c:268      LDI R1,0
.org 0x579D
    ST [0x96C6],R0 ; terrain.c:269      ST [c_706C6174666F726D73+13],R0
.org 0x57A1
    LDI16 RP0,0x0060 ; terrain.c:271      LDI16 RP0,0x0060
.org 0x57A5
    LDI R1,0x00 ; terrain.c:273      LDI R1,0
.org 0x57A8
    ST [0x96C7],R0 ; terrain.c:274      ST [c_706C6174666F726D73+14],R0
.org 0x57AC
    LDI16 RP0,0x0068 ; terrain.c:276      LDI16 RP0,0x0068
.org 0x57B0
    LDI R1,0x00 ; terrain.c:278      LDI R1,0
.org 0x57B3
    ST [0x96C8],R0 ; terrain.c:279      ST [c_706C6174666F726D73+15],R0
.org 0x57B7
    LDI16 RP0,0x0008 ; terrain.c:281      LDI16 RP0,0x0008
.org 0x57BB
    LDI R1,0x00 ; terrain.c:283      LDI R1,0
.org 0x57BE
    ST [0x96C9],R0 ; terrain.c:284      ST [c_706C6174666F726D73+16],R0
.org 0x57C2
    LDI16 RP0,0x0010 ; terrain.c:286      LDI16 RP0,0x0010
.org 0x57C6
    LDI R1,0x00 ; terrain.c:288      LDI R1,0
.org 0x57C9
    ST [0x96CA],R0 ; terrain.c:289      ST [c_706C6174666F726D73+17],R0
.org 0x57CD
    LDI16 RP0,0x0028 ; terrain.c:291      LDI16 RP0,0x0028
.org 0x57D1
    LDI R1,0x00 ; terrain.c:293      LDI R1,0
.org 0x57D4
    ST [0x96CB],R0 ; terrain.c:294      ST [c_706C6174666F726D73+18],R0
.org 0x57D8
    LDI16 RP0,0x0030 ; terrain.c:296      LDI16 RP0,0x0030
.org 0x57DC
    LDI R1,0x00 ; terrain.c:298      LDI R1,0
.org 0x57DF
    ST [0x96CC],R0 ; terrain.c:299      ST [c_706C6174666F726D73+19],R0
.org 0x57E3
    LDI16 RP0,0x0040 ; terrain.c:301      LDI16 RP0,0x0040
.org 0x57E7
    LDI R1,0x00 ; terrain.c:303      LDI R1,0
.org 0x57EA
    ST [0x96CD],R0 ; terrain.c:304      ST [c_706C6174666F726D73+20],R0
.org 0x57EE
    LDI16 RP0,0x0048 ; terrain.c:306      LDI16 RP0,0x0048
.org 0x57F2
    LDI R1,0x00 ; terrain.c:308      LDI R1,0
.org 0x57F5
    ST [0x96CE],R0 ; terrain.c:309      ST [c_706C6174666F726D73+21],R0
.org 0x57F9
    LDI16 RP0,0x0060 ; terrain.c:311      LDI16 RP0,0x0060
.org 0x57FD
    LDI R1,0x00 ; terrain.c:313      LDI R1,0
.org 0x5800
    ST [0x96CF],R0 ; terrain.c:314      ST [c_706C6174666F726D73+22],R0
.org 0x5804
    LDI16 RP0,0x0068 ; terrain.c:316      LDI16 RP0,0x0068
.org 0x5808
    LDI R1,0x00 ; terrain.c:318      LDI R1,0
.org 0x580B
    ST [0x96D0],R0 ; terrain.c:319      ST [c_706C6174666F726D73+23],R0
.org 0x580F
    LDI16 RP0,0x0008 ; terrain.c:321      LDI16 RP0,0x0008
.org 0x5813
    LDI R1,0x00 ; terrain.c:323      LDI R1,0
.org 0x5816
    ST [0x96D1],R0 ; terrain.c:324      ST [c_706C6174666F726D73+24],R0
.org 0x581A
    LDI16 RP0,0x0010 ; terrain.c:326      LDI16 RP0,0x0010
.org 0x581E
    LDI R1,0x00 ; terrain.c:328      LDI R1,0
.org 0x5821
    ST [0x96D2],R0 ; terrain.c:329      ST [c_706C6174666F726D73+25],R0
.org 0x5825
    LDI16 RP0,0x0020 ; terrain.c:331      LDI16 RP0,0x0020
.org 0x5829
    LDI R1,0x00 ; terrain.c:333      LDI R1,0
.org 0x582C
    ST [0x96D3],R0 ; terrain.c:334      ST [c_706C6174666F726D73+26],R0
.org 0x5830
    LDI16 RP0,0x0030 ; terrain.c:336      LDI16 RP0,0x0030
.org 0x5834
    LDI R1,0x00 ; terrain.c:338      LDI R1,0
.org 0x5837
    ST [0x96D4],R0 ; terrain.c:339      ST [c_706C6174666F726D73+27],R0
.org 0x583B
    LDI16 RP0,0x0040 ; terrain.c:341      LDI16 RP0,0x0040
.org 0x583F
    LDI R1,0x00 ; terrain.c:343      LDI R1,0
.org 0x5842
    ST [0x96D5],R0 ; terrain.c:344      ST [c_706C6174666F726D73+28],R0
.org 0x5846
    LDI16 RP0,0x0050 ; terrain.c:346      LDI16 RP0,0x0050
.org 0x584A
    LDI R1,0x00 ; terrain.c:348      LDI R1,0
.org 0x584D
    ST [0x96D6],R0 ; terrain.c:349      ST [c_706C6174666F726D73+29],R0
.org 0x5851
    LDI16 RP0,0x0060 ; terrain.c:351      LDI16 RP0,0x0060
.org 0x5855
    LDI R1,0x00 ; terrain.c:353      LDI R1,0
.org 0x5858
    ST [0x96D7],R0 ; terrain.c:354      ST [c_706C6174666F726D73+30],R0
.org 0x585C
    LDI16 RP0,0x0068 ; terrain.c:356      LDI16 RP0,0x0068
.org 0x5860
    LDI R1,0x00 ; terrain.c:358      LDI R1,0
.org 0x5863
    ST [0x96D8],R0 ; terrain.c:359      ST [c_706C6174666F726D73+31],R0
.org 0x5867
    LDI16 RP0,0x0008 ; terrain.c:361      LDI16 RP0,0x0008
.org 0x586B
    LDI R1,0x00 ; terrain.c:363      LDI R1,0
.org 0x586E
    ST [0x96D9],R0 ; terrain.c:364      ST [c_706C6174666F726D73+32],R0
.org 0x5872
    LDI16 RP0,0x0010 ; terrain.c:366      LDI16 RP0,0x0010
.org 0x5876
    LDI R1,0x00 ; terrain.c:368      LDI R1,0
.org 0x5879
    ST [0x96DA],R0 ; terrain.c:369      ST [c_706C6174666F726D73+33],R0
.org 0x587D
    LDI16 RP0,0x0020 ; terrain.c:371      LDI16 RP0,0x0020
.org 0x5881
    LDI R1,0x00 ; terrain.c:373      LDI R1,0
.org 0x5884
    ST [0x96DB],R0 ; terrain.c:374      ST [c_706C6174666F726D73+34],R0
.org 0x5888
    LDI16 RP0,0x0028 ; terrain.c:376      LDI16 RP0,0x0028
.org 0x588C
    LDI R1,0x00 ; terrain.c:378      LDI R1,0
.org 0x588F
    ST [0x96DC],R0 ; terrain.c:379      ST [c_706C6174666F726D73+35],R0
.org 0x5893
    LDI16 RP0,0x0040 ; terrain.c:381      LDI16 RP0,0x0040
.org 0x5897
    LDI R1,0x00 ; terrain.c:383      LDI R1,0
.org 0x589A
    ST [0x96DD],R0 ; terrain.c:384      ST [c_706C6174666F726D73+36],R0
.org 0x589E
    LDI16 RP0,0x0048 ; terrain.c:386      LDI16 RP0,0x0048
.org 0x58A2
    LDI R1,0x00 ; terrain.c:388      LDI R1,0
.org 0x58A5
    ST [0x96DE],R0 ; terrain.c:389      ST [c_706C6174666F726D73+37],R0
.org 0x58A9
    LDI16 RP0,0x0060 ; terrain.c:391      LDI16 RP0,0x0060
.org 0x58AD
    LDI R1,0x00 ; terrain.c:393      LDI R1,0
.org 0x58B0
    ST [0x96DF],R0 ; terrain.c:394      ST [c_706C6174666F726D73+38],R0
.org 0x58B4
    LDI16 RP0,0x0068 ; terrain.c:396      LDI16 RP0,0x0068
.org 0x58B8
    LDI R1,0x00 ; terrain.c:398      LDI R1,0
.org 0x58BB
    ST [0x96E0],R0 ; terrain.c:399      ST [c_706C6174666F726D73+39],R0
.org 0x58BF
    LDI16 RP0,0x0008 ; terrain.c:401      LDI16 RP0,0x0008
.org 0x58C3
    LDI R1,0x00 ; terrain.c:403      LDI R1,0
.org 0x58C6
    ST [0x96E1],R0 ; terrain.c:404      ST [c_706C6174666F726D73+40],R0
.org 0x58CA
    LDI16 RP0,0x0010 ; terrain.c:406      LDI16 RP0,0x0010
.org 0x58CE
    LDI R1,0x00 ; terrain.c:408      LDI R1,0
.org 0x58D1
    ST [0x96E2],R0 ; terrain.c:409      ST [c_706C6174666F726D73+41],R0
.org 0x58D5
    LDI16 RP0,0x0020 ; terrain.c:411      LDI16 RP0,0x0020
.org 0x58D9
    LDI R1,0x00 ; terrain.c:413      LDI R1,0
.org 0x58DC
    ST [0x96E3],R0 ; terrain.c:414      ST [c_706C6174666F726D73+42],R0
.org 0x58E0
    LDI16 RP0,0x0028 ; terrain.c:416      LDI16 RP0,0x0028
.org 0x58E4
    LDI R1,0x00 ; terrain.c:418      LDI R1,0
.org 0x58E7
    ST [0x96E4],R0 ; terrain.c:419      ST [c_706C6174666F726D73+43],R0
.org 0x58EB
    LDI16 RP0,0x0038 ; terrain.c:421      LDI16 RP0,0x0038
.org 0x58EF
    LDI R1,0x00 ; terrain.c:423      LDI R1,0
.org 0x58F2
    ST [0x96E5],R0 ; terrain.c:424      ST [c_706C6174666F726D73+44],R0
.org 0x58F6
    LDI16 RP0,0x0048 ; terrain.c:426      LDI16 RP0,0x0048
.org 0x58FA
    LDI R1,0x00 ; terrain.c:428      LDI R1,0
.org 0x58FD
    ST [0x96E6],R0 ; terrain.c:429      ST [c_706C6174666F726D73+45],R0
.org 0x5901
    LDI16 RP0,0x0058 ; terrain.c:431      LDI16 RP0,0x0058
.org 0x5905
    LDI R1,0x00 ; terrain.c:433      LDI R1,0
.org 0x5908
    ST [0x96E7],R0 ; terrain.c:434      ST [c_706C6174666F726D73+46],R0
.org 0x590C
    LDI16 RP0,0x0068 ; terrain.c:436      LDI16 RP0,0x0068
.org 0x5910
    LDI R1,0x00 ; terrain.c:438      LDI R1,0
.org 0x5913
    ST [0x96E8],R0 ; terrain.c:439      ST [c_706C6174666F726D73+47],R0
.org 0x5917
    LDI16 RP0,0x0015 ; terrain.c:441      LDI16 RP0,0x0015
.org 0x591B
    LDI R1,0x00 ; terrain.c:443      LDI R1,0
.org 0x591E
    ST [0x96E9],R0 ; terrain.c:444      ST [c_68656967687473+0],R0
.org 0x5922
    LDI16 RP0,0x0011 ; terrain.c:446      LDI16 RP0,0x0011
.org 0x5926
    LDI R1,0x00 ; terrain.c:448      LDI R1,0
.org 0x5929
    ST [0x96EA],R0 ; terrain.c:449      ST [c_68656967687473+1],R0
.org 0x592D
    LDI16 RP0,0x0013 ; terrain.c:451      LDI16 RP0,0x0013
.org 0x5931
    LDI R1,0x00 ; terrain.c:453      LDI R1,0
.org 0x5934
    ST [0x96EB],R0 ; terrain.c:454      ST [c_68656967687473+2],R0
.org 0x5938
    LDI16 RP0,0x000F ; terrain.c:456      LDI16 RP0,0x000F
.org 0x593C
    LDI R1,0x00 ; terrain.c:458      LDI R1,0
.org 0x593F
    ST [0x96EC],R0 ; terrain.c:459      ST [c_68656967687473+3],R0
.org 0x5943
    LDI16 RP0,0x0014 ; terrain.c:461      LDI16 RP0,0x0014
.org 0x5947
    LDI R1,0x00 ; terrain.c:463      LDI R1,0
.org 0x594A
    ST [0x96ED],R0 ; terrain.c:464      ST [c_68656967687473+4],R0
.org 0x594E
    LDI16 RP0,0x0011 ; terrain.c:466      LDI16 RP0,0x0011
.org 0x5952
    LDI R1,0x00 ; terrain.c:468      LDI R1,0
.org 0x5955
    ST [0x96EE],R0 ; terrain.c:469      ST [c_68656967687473+5],R0
.org 0x5959
    LDI16 RP0,0x000E ; terrain.c:471      LDI16 RP0,0x000E
.org 0x595D
    LDI R1,0x00 ; terrain.c:473      LDI R1,0
.org 0x5960
    ST [0x96EF],R0 ; terrain.c:474      ST [c_68656967687473+6],R0
.org 0x5964
    LDI16 RP0,0x0014 ; terrain.c:476      LDI16 RP0,0x0014
.org 0x5968
    LDI R1,0x00 ; terrain.c:478      LDI R1,0
.org 0x596B
    ST [0x96F0],R0 ; terrain.c:479      ST [c_68656967687473+7],R0
.org 0x596F
    LDI16 RP0,0x0013 ; terrain.c:481      LDI16 RP0,0x0013
.org 0x5973
    LDI R1,0x00 ; terrain.c:483      LDI R1,0
.org 0x5976
    ST [0x96F1],R0 ; terrain.c:484      ST [c_68656967687473+8],R0
.org 0x597A
    LDI16 RP0,0x000F ; terrain.c:486      LDI16 RP0,0x000F
.org 0x597E
    LDI R1,0x00 ; terrain.c:488      LDI R1,0
.org 0x5981
    ST [0x96F2],R0 ; terrain.c:489      ST [c_68656967687473+9],R0
.org 0x5985
    LDI16 RP0,0x0014 ; terrain.c:491      LDI16 RP0,0x0014
.org 0x5989
    LDI R1,0x00 ; terrain.c:493      LDI R1,0
.org 0x598C
    ST [0x96F3],R0 ; terrain.c:494      ST [c_68656967687473+10],R0
.org 0x5990
    LDI16 RP0,0x0011 ; terrain.c:496      LDI16 RP0,0x0011
.org 0x5994
    LDI R1,0x00 ; terrain.c:498      LDI R1,0
.org 0x5997
    ST [0x96F4],R0 ; terrain.c:499      ST [c_68656967687473+11],R0
.org 0x599B
    LDI16 RP0,0x000E ; terrain.c:501      LDI16 RP0,0x000E
.org 0x599F
    LDI R1,0x00 ; terrain.c:503      LDI R1,0
.org 0x59A2
    ST [0x96F5],R0 ; terrain.c:504      ST [c_68656967687473+12],R0
.org 0x59A6
    LDI16 RP0,0x0013 ; terrain.c:506      LDI16 RP0,0x0013
.org 0x59AA
    LDI R1,0x00 ; terrain.c:508      LDI R1,0
.org 0x59AD
    ST [0x96F6],R0 ; terrain.c:509      ST [c_68656967687473+13],R0
.org 0x59B1
    LDI16 RP0,0x0010 ; terrain.c:511      LDI16 RP0,0x0010
.org 0x59B5
    LDI R1,0x00 ; terrain.c:513      LDI R1,0
.org 0x59B8
    ST [0x96F7],R0 ; terrain.c:514      ST [c_68656967687473+14],R0
.org 0x59BC
    LDI16 RP0,0x0015 ; terrain.c:516      LDI16 RP0,0x0015
.org 0x59C0
    LDI R1,0x00 ; terrain.c:518      LDI R1,0
.org 0x59C3
    ST [0x96F8],R0 ; terrain.c:519      ST [c_68656967687473+15],R0
.org 0x59C7
    LDI16 RP0,0x0015 ; terrain.c:521      LDI16 RP0,0x0015
.org 0x59CB
    LDI R1,0x00 ; terrain.c:523      LDI R1,0
.org 0x59CE
    ST [0x96F9],R0 ; terrain.c:524      ST [c_68656967687473+16],R0
.org 0x59D2
    LDI16 RP0,0x0012 ; terrain.c:526      LDI16 RP0,0x0012
.org 0x59D6
    LDI R1,0x00 ; terrain.c:528      LDI R1,0
.org 0x59D9
    ST [0x96FA],R0 ; terrain.c:529      ST [c_68656967687473+17],R0
.org 0x59DD
    LDI16 RP0,0x000E ; terrain.c:531      LDI16 RP0,0x000E
.org 0x59E1
    LDI R1,0x00 ; terrain.c:533      LDI R1,0
.org 0x59E4
    ST [0x96FB],R0 ; terrain.c:534      ST [c_68656967687473+18],R0
.org 0x59E8
    LDI16 RP0,0x0013 ; terrain.c:536      LDI16 RP0,0x0013
.org 0x59EC
    LDI R1,0x00 ; terrain.c:538      LDI R1,0
.org 0x59EF
    ST [0x96FC],R0 ; terrain.c:539      ST [c_68656967687473+19],R0
.org 0x59F3
    LDI16 RP0,0x0010 ; terrain.c:541      LDI16 RP0,0x0010
.org 0x59F7
    LDI R1,0x00 ; terrain.c:543      LDI R1,0
.org 0x59FA
    ST [0x96FD],R0 ; terrain.c:544      ST [c_68656967687473+20],R0
.org 0x59FE
    LDI16 RP0,0x0014 ; terrain.c:546      LDI16 RP0,0x0014
.org 0x5A02
    LDI R1,0x00 ; terrain.c:548      LDI R1,0
.org 0x5A05
    ST [0x96FE],R0 ; terrain.c:549      ST [c_68656967687473+21],R0
.org 0x5A09
    LDI16 RP0,0x000F ; terrain.c:551      LDI16 RP0,0x000F
.org 0x5A0D
    LDI R1,0x00 ; terrain.c:553      LDI R1,0
.org 0x5A10
    ST [0x96FF],R0 ; terrain.c:554      ST [c_68656967687473+22],R0
.org 0x5A14
    LDI16 RP0,0x0012 ; terrain.c:556      LDI16 RP0,0x0012
.org 0x5A18
    LDI R1,0x00 ; terrain.c:558      LDI R1,0
.org 0x5A1B
    ST [0x9700],R0 ; terrain.c:559      ST [c_68656967687473+23],R0
.org 0x5A1F
    LDI16 RP0,0x0015 ; terrain.c:561      LDI16 RP0,0x0015
.org 0x5A23
    LDI R1,0x00 ; terrain.c:563      LDI R1,0
.org 0x5A26
    ST [0x9701],R0 ; terrain.c:564      ST [c_68656967687473+24],R0
.org 0x5A2A
    LDI16 RP0,0x0012 ; terrain.c:566      LDI16 RP0,0x0012
.org 0x5A2E
    LDI R1,0x00 ; terrain.c:568      LDI R1,0
.org 0x5A31
    ST [0x9702],R0 ; terrain.c:569      ST [c_68656967687473+25],R0
.org 0x5A35
    LDI16 RP0,0x0010 ; terrain.c:571      LDI16 RP0,0x0010
.org 0x5A39
    LDI R1,0x00 ; terrain.c:573      LDI R1,0
.org 0x5A3C
    ST [0x9703],R0 ; terrain.c:574      ST [c_68656967687473+26],R0
.org 0x5A40
    LDI16 RP0,0x0014 ; terrain.c:576      LDI16 RP0,0x0014
.org 0x5A44
    LDI R1,0x00 ; terrain.c:578      LDI R1,0
.org 0x5A47
    ST [0x9704],R0 ; terrain.c:579      ST [c_68656967687473+27],R0
.org 0x5A4B
    LDI16 RP0,0x0010 ; terrain.c:581      LDI16 RP0,0x0010
.org 0x5A4F
    LDI R1,0x00 ; terrain.c:583      LDI R1,0
.org 0x5A52
    ST [0x9705],R0 ; terrain.c:584      ST [c_68656967687473+28],R0
.org 0x5A56
    LDI16 RP0,0x0011 ; terrain.c:586      LDI16 RP0,0x0011
.org 0x5A5A
    LDI R1,0x00 ; terrain.c:588      LDI R1,0
.org 0x5A5D
    ST [0x9706],R0 ; terrain.c:589      ST [c_68656967687473+29],R0
.org 0x5A61
    LDI16 RP0,0x000E ; terrain.c:591      LDI16 RP0,0x000E
.org 0x5A65
    LDI R1,0x00 ; terrain.c:593      LDI R1,0
.org 0x5A68
    ST [0x9707],R0 ; terrain.c:594      ST [c_68656967687473+30],R0
.org 0x5A6C
    LDI16 RP0,0x0014 ; terrain.c:596      LDI16 RP0,0x0014
.org 0x5A70
    LDI R1,0x00 ; terrain.c:598      LDI R1,0
.org 0x5A73
    ST [0x9708],R0 ; terrain.c:599      ST [c_68656967687473+31],R0
.org 0x5A77
    LDI16 RP0,0x0014 ; terrain.c:601      LDI16 RP0,0x0014
.org 0x5A7B
    LDI R1,0x00 ; terrain.c:603      LDI R1,0
.org 0x5A7E
    ST [0x9709],R0 ; terrain.c:604      ST [c_68656967687473+32],R0
.org 0x5A82
    LDI16 RP0,0x0011 ; terrain.c:606      LDI16 RP0,0x0011
.org 0x5A86
    LDI R1,0x00 ; terrain.c:608      LDI R1,0
.org 0x5A89
    ST [0x970A],R0 ; terrain.c:609      ST [c_68656967687473+33],R0
.org 0x5A8D
    LDI16 RP0,0x0013 ; terrain.c:611      LDI16 RP0,0x0013
.org 0x5A91
    LDI R1,0x00 ; terrain.c:613      LDI R1,0
.org 0x5A94
    ST [0x970B],R0 ; terrain.c:614      ST [c_68656967687473+34],R0
.org 0x5A98
    LDI16 RP0,0x000F ; terrain.c:616      LDI16 RP0,0x000F
.org 0x5A9C
    LDI R1,0x00 ; terrain.c:618      LDI R1,0
.org 0x5A9F
    ST [0x970C],R0 ; terrain.c:619      ST [c_68656967687473+35],R0
.org 0x5AA3
    LDI16 RP0,0x0014 ; terrain.c:621      LDI16 RP0,0x0014
.org 0x5AA7
    LDI R1,0x00 ; terrain.c:623      LDI R1,0
.org 0x5AAA
    ST [0x970D],R0 ; terrain.c:624      ST [c_68656967687473+36],R0
.org 0x5AAE
    LDI16 RP0,0x0010 ; terrain.c:626      LDI16 RP0,0x0010
.org 0x5AB2
    LDI R1,0x00 ; terrain.c:628      LDI R1,0
.org 0x5AB5
    ST [0x970E],R0 ; terrain.c:629      ST [c_68656967687473+37],R0
.org 0x5AB9
    LDI16 RP0,0x0012 ; terrain.c:631      LDI16 RP0,0x0012
.org 0x5ABD
    LDI R1,0x00 ; terrain.c:633      LDI R1,0
.org 0x5AC0
    ST [0x970F],R0 ; terrain.c:634      ST [c_68656967687473+38],R0
.org 0x5AC4
    LDI16 RP0,0x000F ; terrain.c:636      LDI16 RP0,0x000F
.org 0x5AC8
    LDI R1,0x00 ; terrain.c:638      LDI R1,0
.org 0x5ACB
    ST [0x9710],R0 ; terrain.c:639      ST [c_68656967687473+39],R0
.org 0x5ACF
    LDI16 RP0,0x0012 ; terrain.c:641      LDI16 RP0,0x0012
.org 0x5AD3
    LDI R1,0x00 ; terrain.c:643      LDI R1,0
.org 0x5AD6
    ST [0x9711],R0 ; terrain.c:644      ST [c_68656967687473+40],R0
.org 0x5ADA
    LDI16 RP0,0x000E ; terrain.c:646      LDI16 RP0,0x000E
.org 0x5ADE
    LDI R1,0x00 ; terrain.c:648      LDI R1,0
.org 0x5AE1
    ST [0x9712],R0 ; terrain.c:649      ST [c_68656967687473+41],R0
.org 0x5AE5
    LDI16 RP0,0x0011 ; terrain.c:651      LDI16 RP0,0x0011
.org 0x5AE9
    LDI R1,0x00 ; terrain.c:653      LDI R1,0
.org 0x5AEC
    ST [0x9713],R0 ; terrain.c:654      ST [c_68656967687473+42],R0
.org 0x5AF0
    LDI16 RP0,0x0015 ; terrain.c:656      LDI16 RP0,0x0015
.org 0x5AF4
    LDI R1,0x00 ; terrain.c:658      LDI R1,0
.org 0x5AF7
    ST [0x9714],R0 ; terrain.c:659      ST [c_68656967687473+43],R0
.org 0x5AFB
    LDI16 RP0,0x000F ; terrain.c:661      LDI16 RP0,0x000F
.org 0x5AFF
    LDI R1,0x00 ; terrain.c:663      LDI R1,0
.org 0x5B02
    ST [0x9715],R0 ; terrain.c:664      ST [c_68656967687473+44],R0
.org 0x5B06
    LDI16 RP0,0x0012 ; terrain.c:666      LDI16 RP0,0x0012
.org 0x5B0A
    LDI R1,0x00 ; terrain.c:668      LDI R1,0
.org 0x5B0D
    ST [0x9716],R0 ; terrain.c:669      ST [c_68656967687473+45],R0
.org 0x5B11
    LDI16 RP0,0x000E ; terrain.c:671      LDI16 RP0,0x000E
.org 0x5B15
    LDI R1,0x00 ; terrain.c:673      LDI R1,0
.org 0x5B18
    ST [0x9717],R0 ; terrain.c:674      ST [c_68656967687473+46],R0
.org 0x5B1C
    LDI16 RP0,0x0014 ; terrain.c:676      LDI16 RP0,0x0014
.org 0x5B20
    LDI R1,0x00 ; terrain.c:678      LDI R1,0
.org 0x5B23
    ST [0x9718],R0 ; terrain.c:679      ST [c_68656967687473+47],R0
.org 0x5B27
    RET ; terrain.c:680      RET
.org 0x5B28
    LDI16 RP1,0x000A ; terrain.c:684      LDI16 RP1,10
.org 0x5B2C
    SUB16 RP3,RP1 ; terrain.c:685      SUB16 RP3,RP1
.org 0x5B2E
    LDI16 RP1,0xA000 ; terrain.c:686      LDI16 RP1,0xA000
.org 0x5B32
    CMP16 RP3,RP1 ; terrain.c:687      CMP16 RP3,RP1
.org 0x5B34
    BHS +3 ; terrain.c:688      BHS +3
.org 0x5B36
    JMP 0x60C2 ; terrain.c:689      JMP __frame_fault
.org 0x5B39
    LDS16 RP0,[SP+2] ; terrain.c:690      LDS16 RP0,[SP+2]
.org 0x5B3C
    STXI16 [RP3+0],RP0 ; terrain.c:691      STXI16 [RP3+0],RP0
.org 0x5B3F
    LDXI16 RP0,[RP3+0] ; terrain.c:696      LDXI16 RP0,[RP3+0]
.org 0x5B42
    LDI16 RP1,0x0078 ; terrain.c:697      LDI16 RP1,0x0078
.org 0x5B46
    CMP16 RP0,RP1 ; terrain.c:698      CMP16 RP0,RP1
.org 0x5B48
    BLO +10 ; terrain.c:699      BLO L_6
.org 0x5B4A
    LDI16 RP0,0x001A ; terrain.c:701      LDI16 RP0,0x001A
.org 0x5B4E
    LDI R1,0x00 ; terrain.c:702      LDI R1,0
.org 0x5B51
    JMP 0x5DA1 ; terrain.c:703      JMP L_1
.org 0x5B54
    LDI16 RP0,0x0000 ; terrain.c:705      LDI16 RP0,0x0000
.org 0x5B58
    LDI R1,0x00 ; terrain.c:706      LDI R1,0
.org 0x5B5B
    STXI [RP3+2],R0 ; terrain.c:707      STXI [RP3+2],R0
.org 0x5B5E
    LDXI R0,[RP3+2] ; terrain.c:709      LDXI R0,[RP3+2]
.org 0x5B61
    LDI R1,0x00 ; terrain.c:710      LDI R1,0
.org 0x5B64
    LDI16 RP1,0x0006 ; terrain.c:711      LDI16 RP1,0x0006
.org 0x5B68
    CMP16 RP0,RP1 ; terrain.c:712      CMP16 RP0,RP1
.org 0x5B6A
    BGE +84 ; terrain.c:713      BGE L_11
.org 0x5B6C
    LDXI16 RP0,[RP3+0] ; terrain.c:715      LDXI16 RP0,[RP3+0]
.org 0x5B6F
    PUSH16 RP0 ; terrain.c:716      PUSH16 RP0
.org 0x5B71
    LDI16 RP0,0x9695 ; terrain.c:717      LDI16 RP0,c_70697473
.org 0x5B75
    LD R2,[0x9637] ; terrain.c:718      LD R2,[c_6C6576656C]
.org 0x5B79
    LDI R3,0x00 ; terrain.c:719      LDI R3,0
.org 0x5B7C
    PUSH16 RP0 ; terrain.c:720      PUSH16 RP0
.org 0x5B7E
    MOV16 RP0,RP1 ; terrain.c:721      MOV16 RP0,RP1
.org 0x5B80
    LDI16 RP1,0x0006 ; terrain.c:722      LDI16 RP1,6
.org 0x5B84
    CALL 0x60C5 ; terrain.c:723      CALL __mul
.org 0x5B87
    MOV16 RP1,RP0 ; terrain.c:724      MOV16 RP1,RP0
.org 0x5B89
    POP16 RP0 ; terrain.c:725      POP16 RP0
.org 0x5B8B
    ADD16 RP0,RP1 ; terrain.c:726      ADD16 RP0,RP1
.org 0x5B8D
    LDXI R2,[RP3+2] ; terrain.c:727      LDXI R2,[RP3+2]
.org 0x5B90
    LDI R3,0x00 ; terrain.c:728      LDI R3,0
.org 0x5B93
    ADD16 RP0,RP1 ; terrain.c:729      ADD16 RP0,RP1
.org 0x5B95
    LDX R0,[RP0] ; terrain.c:730      LDX R0,[RP0]
.org 0x5B97
    LDI R1,0x00 ; terrain.c:731      LDI R1,0
.org 0x5B9A
    MOV16 RP1,RP0 ; terrain.c:732      MOV16 RP1,RP0
.org 0x5B9C
    POP16 RP0 ; terrain.c:733      POP16 RP0
.org 0x5B9E
    CMP16 RP0,RP1 ; terrain.c:734      CMP16 RP0,RP1
.org 0x5BA0
    BNE +10 ; terrain.c:735      BNE L_12
.org 0x5BA2
    LDI16 RP0,0x001E ; terrain.c:737      LDI16 RP0,0x001E
.org 0x5BA6
    LDI R1,0x00 ; terrain.c:738      LDI R1,0
.org 0x5BA9
    JMP 0x5DA1 ; terrain.c:739      JMP L_1
.org 0x5BAC
    LDXI R0,[RP3+2] ; terrain.c:742      LDXI R0,[RP3+2]
.org 0x5BAF
    LDI R1,0x00 ; terrain.c:743      LDI R1,0
.org 0x5BB2
    MOV16 RP2,RP0 ; terrain.c:744      MOV16 RP2,RP0
.org 0x5BB4
    INC16 RP0 ; terrain.c:745      INC16 RP0
.org 0x5BB6
    LDI R1,0x00 ; terrain.c:746      LDI R1,0
.org 0x5BB9
    STXI [RP3+2],R0 ; terrain.c:747      STXI [RP3+2],R0
.org 0x5BBC
    MOV16 RP0,RP2 ; terrain.c:748      MOV16 RP0,RP2
.org 0x5BBE
    JR -98 ; terrain.c:749      JR L_9
.org 0x5BC0
    LD R0,[0x9637] ; terrain.c:752      LD R0,[c_6C6576656C]
.org 0x5BC4
    LDI R1,0x00 ; terrain.c:753      LDI R1,0
.org 0x5BC7
    LDI16 RP1,0x0003 ; terrain.c:754      LDI16 RP1,0x0003
.org 0x5BCB
    CALL 0x60DE ; terrain.c:755      CALL __sdiv
.org 0x5BCE
    MOV16 RP0,RP2 ; terrain.c:756      MOV16 RP0,RP2
.org 0x5BD0
    SHL R0 ; terrain.c:757      SHL R0
.org 0x5BD2
    RCL R1 ; terrain.c:758      RCL R1
.org 0x5BD4
    SHL R0 ; terrain.c:759      SHL R0
.org 0x5BD6
    RCL R1 ; terrain.c:760      RCL R1
.org 0x5BD8
    LDI R1,0x00 ; terrain.c:761      LDI R1,0
.org 0x5BDB
    STXI [RP3+3],R0 ; terrain.c:762      STXI [RP3+3],R0
.org 0x5BDE
    LDXI16 RP0,[RP3+0] ; terrain.c:763      LDXI16 RP0,[RP3+0]
.org 0x5BE1
    PUSH16 RP0 ; terrain.c:764      PUSH16 RP0
.org 0x5BE3
    LDI16 RP0,0x001C ; terrain.c:765      LDI16 RP0,0x001C
.org 0x5BE7
    LDXI R2,[RP3+3] ; terrain.c:766      LDXI R2,[RP3+3]
.org 0x5BEA
    LDI R3,0x00 ; terrain.c:767      LDI R3,0
.org 0x5BED
    ADD16 RP0,RP1 ; terrain.c:768      ADD16 RP0,RP1
.org 0x5BEF
    MOV16 RP1,RP0 ; terrain.c:769      MOV16 RP1,RP0
.org 0x5BF1
    POP16 RP0 ; terrain.c:770      POP16 RP0
.org 0x5BF3
    CMP16 RP0,RP1 ; terrain.c:771      CMP16 RP0,RP1
.org 0x5BF5
    BLO +45 ; terrain.c:772      BLO L_16
.org 0x5BF7
    LDXI16 RP0,[RP3+0] ; terrain.c:774      LDXI16 RP0,[RP3+0]
.org 0x5BFA
    PUSH16 RP0 ; terrain.c:775      PUSH16 RP0
.org 0x5BFC
    LDI16 RP0,0x0024 ; terrain.c:776      LDI16 RP0,0x0024
.org 0x5C00
    LDXI R2,[RP3+3] ; terrain.c:777      LDXI R2,[RP3+3]
.org 0x5C03
    LDI R3,0x00 ; terrain.c:778      LDI R3,0
.org 0x5C06
    ADD16 RP0,RP1 ; terrain.c:779      ADD16 RP0,RP1
.org 0x5C08
    MOV16 RP1,RP0 ; terrain.c:780      MOV16 RP1,RP0
.org 0x5C0A
    POP16 RP0 ; terrain.c:781      POP16 RP0
.org 0x5C0C
    CMP16 RP0,RP1 ; terrain.c:782      CMP16 RP0,RP1
.org 0x5C0E
    LDI16 RP0,0x0001 ; terrain.c:783      LDI16 RP0,1
.org 0x5C12
    BLO +4 ; terrain.c:784      BLO +4
.org 0x5C14
    LDI16 RP0,0x0000 ; terrain.c:785      LDI16 RP0,0
.org 0x5C18
    OR R0,R1 ; terrain.c:786      OR R0,R1
.org 0x5C1A
    LDI16 RP0,0x0000 ; terrain.c:787      LDI16 RP0,0
.org 0x5C1E
    BEQ +2 ; terrain.c:788      BEQ +2
.org 0x5C20
    INC16 RP0 ; terrain.c:789      INC16 RP0
.org 0x5C22
    JR +4 ; terrain.c:790      JR L_17
.org 0x5C24
    LDI16 RP0,0x0000 ; terrain.c:792      LDI16 RP0,0
.org 0x5C28
    OR R0,R1 ; terrain.c:794      OR R0,R1
.org 0x5C2A
    BEQ +10 ; terrain.c:795      BEQ L_14
.org 0x5C2C
    LDI16 RP0,0x0017 ; terrain.c:797      LDI16 RP0,0x0017
.org 0x5C30
    LDI R1,0x00 ; terrain.c:798      LDI R1,0
.org 0x5C33
    JMP 0x5DA1 ; terrain.c:799      JMP L_1
.org 0x5C36
    LDXI16 RP0,[RP3+0] ; terrain.c:801      LDXI16 RP0,[RP3+0]
.org 0x5C39
    PUSH16 RP0 ; terrain.c:802      PUSH16 RP0
.org 0x5C3B
    LDI16 RP0,0x0024 ; terrain.c:803      LDI16 RP0,0x0024
.org 0x5C3F
    LDXI R2,[RP3+3] ; terrain.c:804      LDXI R2,[RP3+3]
.org 0x5C42
    LDI R3,0x00 ; terrain.c:805      LDI R3,0
.org 0x5C45
    ADD16 RP0,RP1 ; terrain.c:806      ADD16 RP0,RP1
.org 0x5C47
    MOV16 RP1,RP0 ; terrain.c:807      MOV16 RP1,RP0
.org 0x5C49
    POP16 RP0 ; terrain.c:808      POP16 RP0
.org 0x5C4B
    CMP16 RP0,RP1 ; terrain.c:809      CMP16 RP0,RP1
.org 0x5C4D
    BLO +45 ; terrain.c:810      BLO L_20
.org 0x5C4F
    LDXI16 RP0,[RP3+0] ; terrain.c:812      LDXI16 RP0,[RP3+0]
.org 0x5C52
    PUSH16 RP0 ; terrain.c:813      PUSH16 RP0
.org 0x5C54
    LDI16 RP0,0x0028 ; terrain.c:814      LDI16 RP0,0x0028
.org 0x5C58
    LDXI R2,[RP3+3] ; terrain.c:815      LDXI R2,[RP3+3]
.org 0x5C5B
    LDI R3,0x00 ; terrain.c:816      LDI R3,0
.org 0x5C5E
    ADD16 RP0,RP1 ; terrain.c:817      ADD16 RP0,RP1
.org 0x5C60
    MOV16 RP1,RP0 ; terrain.c:818      MOV16 RP1,RP0
.org 0x5C62
    POP16 RP0 ; terrain.c:819      POP16 RP0
.org 0x5C64
    CMP16 RP0,RP1 ; terrain.c:820      CMP16 RP0,RP1
.org 0x5C66
    LDI16 RP0,0x0001 ; terrain.c:821      LDI16 RP0,1
.org 0x5C6A
    BLO +4 ; terrain.c:822      BLO +4
.org 0x5C6C
    LDI16 RP0,0x0000 ; terrain.c:823      LDI16 RP0,0
.org 0x5C70
    OR R0,R1 ; terrain.c:824      OR R0,R1
.org 0x5C72
    LDI16 RP0,0x0000 ; terrain.c:825      LDI16 RP0,0
.org 0x5C76
    BEQ +2 ; terrain.c:826      BEQ +2
.org 0x5C78
    INC16 RP0 ; terrain.c:827      INC16 RP0
.org 0x5C7A
    JR +4 ; terrain.c:828      JR L_21
.org 0x5C7C
    LDI16 RP0,0x0000 ; terrain.c:830      LDI16 RP0,0
.org 0x5C80
    OR R0,R1 ; terrain.c:832      OR R0,R1
.org 0x5C82
    BEQ +10 ; terrain.c:833      BEQ L_18
.org 0x5C84
    LDI16 RP0,0x0018 ; terrain.c:835      LDI16 RP0,0x0018
.org 0x5C88
    LDI R1,0x00 ; terrain.c:836      LDI R1,0
.org 0x5C8B
    JMP 0x5DA1 ; terrain.c:837      JMP L_1
.org 0x5C8E
    LDXI16 RP0,[RP3+0] ; terrain.c:839      LDXI16 RP0,[RP3+0]
.org 0x5C91
    PUSH16 RP0 ; terrain.c:840      PUSH16 RP0
.org 0x5C93
    LDI16 RP0,0x0032 ; terrain.c:841      LDI16 RP0,0x0032
.org 0x5C97
    LDXI R2,[RP3+3] ; terrain.c:842      LDXI R2,[RP3+3]
.org 0x5C9A
    LDI R3,0x00 ; terrain.c:843      LDI R3,0
.org 0x5C9D
    ADD16 RP0,RP1 ; terrain.c:844      ADD16 RP0,RP1
.org 0x5C9F
    MOV16 RP1,RP0 ; terrain.c:845      MOV16 RP1,RP0
.org 0x5CA1
    POP16 RP0 ; terrain.c:846      POP16 RP0
.org 0x5CA3
    CMP16 RP0,RP1 ; terrain.c:847      CMP16 RP0,RP1
.org 0x5CA5
    BLO +45 ; terrain.c:848      BLO L_24
.org 0x5CA7
    LDXI16 RP0,[RP3+0] ; terrain.c:850      LDXI16 RP0,[RP3+0]
.org 0x5CAA
    PUSH16 RP0 ; terrain.c:851      PUSH16 RP0
.org 0x5CAC
    LDI16 RP0,0x0038 ; terrain.c:852      LDI16 RP0,0x0038
.org 0x5CB0
    LDXI R2,[RP3+3] ; terrain.c:853      LDXI R2,[RP3+3]
.org 0x5CB3
    LDI R3,0x00 ; terrain.c:854      LDI R3,0
.org 0x5CB6
    ADD16 RP0,RP1 ; terrain.c:855      ADD16 RP0,RP1
.org 0x5CB8
    MOV16 RP1,RP0 ; terrain.c:856      MOV16 RP1,RP0
.org 0x5CBA
    POP16 RP0 ; terrain.c:857      POP16 RP0
.org 0x5CBC
    CMP16 RP0,RP1 ; terrain.c:858      CMP16 RP0,RP1
.org 0x5CBE
    LDI16 RP0,0x0001 ; terrain.c:859      LDI16 RP0,1
.org 0x5CC2
    BLO +4 ; terrain.c:860      BLO +4
.org 0x5CC4
    LDI16 RP0,0x0000 ; terrain.c:861      LDI16 RP0,0
.org 0x5CC8
    OR R0,R1 ; terrain.c:862      OR R0,R1
.org 0x5CCA
    LDI16 RP0,0x0000 ; terrain.c:863      LDI16 RP0,0
.org 0x5CCE
    BEQ +2 ; terrain.c:864      BEQ +2
.org 0x5CD0
    INC16 RP0 ; terrain.c:865      INC16 RP0
.org 0x5CD2
    JR +4 ; terrain.c:866      JR L_25
.org 0x5CD4
    LDI16 RP0,0x0000 ; terrain.c:868      LDI16 RP0,0
.org 0x5CD8
    OR R0,R1 ; terrain.c:870      OR R0,R1
.org 0x5CDA
    BEQ +10 ; terrain.c:871      BEQ L_22
.org 0x5CDC
    LDI16 RP0,0x0018 ; terrain.c:873      LDI16 RP0,0x0018
.org 0x5CE0
    LDI R1,0x00 ; terrain.c:874      LDI R1,0
.org 0x5CE3
    JMP 0x5DA1 ; terrain.c:875      JMP L_1
.org 0x5CE6
    LDXI16 RP0,[RP3+0] ; terrain.c:877      LDXI16 RP0,[RP3+0]
.org 0x5CE9
    PUSH16 RP0 ; terrain.c:878      PUSH16 RP0
.org 0x5CEB
    LDI16 RP0,0x0054 ; terrain.c:879      LDI16 RP0,0x0054
.org 0x5CEF
    LDXI R2,[RP3+3] ; terrain.c:880      LDXI R2,[RP3+3]
.org 0x5CF2
    LDI R3,0x00 ; terrain.c:881      LDI R3,0
.org 0x5CF5
    ADD16 RP0,RP1 ; terrain.c:882      ADD16 RP0,RP1
.org 0x5CF7
    MOV16 RP1,RP0 ; terrain.c:883      MOV16 RP1,RP0
.org 0x5CF9
    POP16 RP0 ; terrain.c:884      POP16 RP0
.org 0x5CFB
    CMP16 RP0,RP1 ; terrain.c:885      CMP16 RP0,RP1
.org 0x5CFD
    BLO +45 ; terrain.c:886      BLO L_28
.org 0x5CFF
    LDXI16 RP0,[RP3+0] ; terrain.c:888      LDXI16 RP0,[RP3+0]
.org 0x5D02
    PUSH16 RP0 ; terrain.c:889      PUSH16 RP0
.org 0x5D04
    LDI16 RP0,0x005E ; terrain.c:890      LDI16 RP0,0x005E
.org 0x5D08
    LDXI R2,[RP3+3] ; terrain.c:891      LDXI R2,[RP3+3]
.org 0x5D0B
    LDI R3,0x00 ; terrain.c:892      LDI R3,0
.org 0x5D0E
    ADD16 RP0,RP1 ; terrain.c:893      ADD16 RP0,RP1
.org 0x5D10
    MOV16 RP1,RP0 ; terrain.c:894      MOV16 RP1,RP0
.org 0x5D12
    POP16 RP0 ; terrain.c:895      POP16 RP0
.org 0x5D14
    CMP16 RP0,RP1 ; terrain.c:896      CMP16 RP0,RP1
.org 0x5D16
    LDI16 RP0,0x0001 ; terrain.c:897      LDI16 RP0,1
.org 0x5D1A
    BLO +4 ; terrain.c:898      BLO +4
.org 0x5D1C
    LDI16 RP0,0x0000 ; terrain.c:899      LDI16 RP0,0
.org 0x5D20
    OR R0,R1 ; terrain.c:900      OR R0,R1
.org 0x5D22
    LDI16 RP0,0x0000 ; terrain.c:901      LDI16 RP0,0
.org 0x5D26
    BEQ +2 ; terrain.c:902      BEQ +2
.org 0x5D28
    INC16 RP0 ; terrain.c:903      INC16 RP0
.org 0x5D2A
    JR +4 ; terrain.c:904      JR L_29
.org 0x5D2C
    LDI16 RP0,0x0000 ; terrain.c:906      LDI16 RP0,0
.org 0x5D30
    OR R0,R1 ; terrain.c:908      OR R0,R1
.org 0x5D32
    BEQ +9 ; terrain.c:909      BEQ L_26
.org 0x5D34
    LDI16 RP0,0x0016 ; terrain.c:911      LDI16 RP0,0x0016
.org 0x5D38
    LDI R1,0x00 ; terrain.c:912      LDI R1,0
.org 0x5D3B
    JR +100 ; terrain.c:913      JR L_1
.org 0x5D3D
    LDXI16 RP0,[RP3+0] ; terrain.c:915      LDXI16 RP0,[RP3+0]
.org 0x5D40
    PUSH16 RP0 ; terrain.c:916      PUSH16 RP0
.org 0x5D42
    LDI16 RP0,0x005E ; terrain.c:917      LDI16 RP0,0x005E
.org 0x5D46
    LDXI R2,[RP3+3] ; terrain.c:918      LDXI R2,[RP3+3]
.org 0x5D49
    LDI R3,0x00 ; terrain.c:919      LDI R3,0
.org 0x5D4C
    ADD16 RP0,RP1 ; terrain.c:920      ADD16 RP0,RP1
.org 0x5D4E
    MOV16 RP1,RP0 ; terrain.c:921      MOV16 RP1,RP0
.org 0x5D50
    POP16 RP0 ; terrain.c:922      POP16 RP0
.org 0x5D52
    CMP16 RP0,RP1 ; terrain.c:923      CMP16 RP0,RP1
.org 0x5D54
    BLO +45 ; terrain.c:924      BLO L_32
.org 0x5D56
    LDXI16 RP0,[RP3+0] ; terrain.c:926      LDXI16 RP0,[RP3+0]
.org 0x5D59
    PUSH16 RP0 ; terrain.c:927      PUSH16 RP0
.org 0x5D5B
    LDI16 RP0,0x0064 ; terrain.c:928      LDI16 RP0,0x0064
.org 0x5D5F
    LDXI R2,[RP3+3] ; terrain.c:929      LDXI R2,[RP3+3]
.org 0x5D62
    LDI R3,0x00 ; terrain.c:930      LDI R3,0
.org 0x5D65
    ADD16 RP0,RP1 ; terrain.c:931      ADD16 RP0,RP1
.org 0x5D67
    MOV16 RP1,RP0 ; terrain.c:932      MOV16 RP1,RP0
.org 0x5D69
    POP16 RP0 ; terrain.c:933      POP16 RP0
.org 0x5D6B
    CMP16 RP0,RP1 ; terrain.c:934      CMP16 RP0,RP1
.org 0x5D6D
    LDI16 RP0,0x0001 ; terrain.c:935      LDI16 RP0,1
.org 0x5D71
    BLO +4 ; terrain.c:936      BLO +4
.org 0x5D73
    LDI16 RP0,0x0000 ; terrain.c:937      LDI16 RP0,0
.org 0x5D77
    OR R0,R1 ; terrain.c:938      OR R0,R1
.org 0x5D79
    LDI16 RP0,0x0000 ; terrain.c:939      LDI16 RP0,0
.org 0x5D7D
    BEQ +2 ; terrain.c:940      BEQ +2
.org 0x5D7F
    INC16 RP0 ; terrain.c:941      INC16 RP0
.org 0x5D81
    JR +4 ; terrain.c:942      JR L_33
.org 0x5D83
    LDI16 RP0,0x0000 ; terrain.c:944      LDI16 RP0,0
.org 0x5D87
    OR R0,R1 ; terrain.c:946      OR R0,R1
.org 0x5D89
    BEQ +9 ; terrain.c:947      BEQ L_30
.org 0x5D8B
    LDI16 RP0,0x0018 ; terrain.c:949      LDI16 RP0,0x0018
.org 0x5D8F
    LDI R1,0x00 ; terrain.c:950      LDI R1,0
.org 0x5D92
    JR +13 ; terrain.c:951      JR L_1
.org 0x5D94
    LDI16 RP0,0x001A ; terrain.c:953      LDI16 RP0,0x001A
.org 0x5D98
    LDI R1,0x00 ; terrain.c:954      LDI R1,0
.org 0x5D9B
    JR +4 ; terrain.c:955      JR L_1
.org 0x5D9D
    LDI16 RP0,0x0000 ; terrain.c:957      LDI16 RP0,0
.org 0x5DA1
    LDI16 RP1,0x000A ; terrain.c:959      LDI16 RP1,10
.org 0x5DA5
    ADD16 RP3,RP1 ; terrain.c:960      ADD16 RP3,RP1
.org 0x5DA7
    RET ; terrain.c:961      RET
.org 0x5DA8
    LDI16 RP1,0x000A ; terrain.c:965      LDI16 RP1,10
.org 0x5DAC
    SUB16 RP3,RP1 ; terrain.c:966      SUB16 RP3,RP1
.org 0x5DAE
    LDI16 RP1,0xA000 ; terrain.c:967      LDI16 RP1,0xA000
.org 0x5DB2
    CMP16 RP3,RP1 ; terrain.c:968      CMP16 RP3,RP1
.org 0x5DB4
    BHS +3 ; terrain.c:969      BHS +3
.org 0x5DB6
    JMP 0x60C2 ; terrain.c:970      JMP __frame_fault
.org 0x5DB9
    LDS16 RP0,[SP+4] ; terrain.c:971      LDS16 RP0,[SP+4]
.org 0x5DBC
    STXI16 [RP3+0],RP0 ; terrain.c:972      STXI16 [RP3+0],RP0
.org 0x5DBF
    LDS16 RP0,[SP+2] ; terrain.c:973      LDS16 RP0,[SP+2]
.org 0x5DC2
    STXI [RP3+2],R0 ; terrain.c:974      STXI [RP3+2],R0
.org 0x5DC5
    LDXI R0,[RP3+2] ; terrain.c:980      LDXI R0,[RP3+2]
.org 0x5DC8
    LDI R1,0x00 ; terrain.c:981      LDI R1,0
.org 0x5DCB
    PUSH16 RP0 ; terrain.c:982      PUSH16 RP0
.org 0x5DCD
    LDXI16 RP0,[RP3+0] ; terrain.c:983      LDXI16 RP0,[RP3+0]
.org 0x5DD0
    PUSH16 RP0 ; terrain.c:984      PUSH16 RP0
.org 0x5DD2
    CALL 0x5B28 ; terrain.c:985      CALL c_67726F756E645F726F77
.org 0x5DD5
    ADJSP +2 ; terrain.c:986      ADJSP +2
.org 0x5DD7
    MOV16 RP1,RP0 ; terrain.c:987      MOV16 RP1,RP0
.org 0x5DD9
    POP16 RP0 ; terrain.c:988      POP16 RP0
.org 0x5DDB
    CMP16 RP0,RP1 ; terrain.c:989      CMP16 RP0,RP1
.org 0x5DDD
    BLT +10 ; terrain.c:990      BLT L_40
.org 0x5DDF
    LDI16 RP0,0x0001 ; terrain.c:992      LDI16 RP0,0x0001
.org 0x5DE3
    LDI R1,0x00 ; terrain.c:993      LDI R1,0
.org 0x5DE6
    JMP 0x5F94 ; terrain.c:994      JMP L_34
.org 0x5DE9
    LDI16 RP0,0x0000 ; terrain.c:996      LDI16 RP0,0x0000
.org 0x5DED
    LDI R1,0x00 ; terrain.c:997      LDI R1,0
.org 0x5DF0
    STXI [RP3+3],R0 ; terrain.c:998      STXI [RP3+3],R0
.org 0x5DF3
    LDXI R0,[RP3+3] ; terrain.c:1000      LDXI R0,[RP3+3]
.org 0x5DF6
    LDI R1,0x00 ; terrain.c:1001      LDI R1,0
.org 0x5DF9
    LDI16 RP1,0x0008 ; terrain.c:1002      LDI16 RP1,0x0008
.org 0x5DFD
    CMP16 RP0,RP1 ; terrain.c:1003      CMP16 RP0,RP1
.org 0x5DFF
    BLT +3 ; terrain.c:1004      BLT +3
.org 0x5E01
    JMP 0x5F87 ; terrain.c:1005      JMP L_45
.org 0x5E04
    LDI16 RP0,0x96B9 ; terrain.c:1006      LDI16 RP0,c_706C6174666F726D73
.org 0x5E08
    LD R2,[0x9637] ; terrain.c:1007      LD R2,[c_6C6576656C]
.org 0x5E0C
    LDI R3,0x00 ; terrain.c:1008      LDI R3,0
.org 0x5E0F
    ADD16 RP1,RP1 ; terrain.c:1009      ADD16 RP1,RP1
.org 0x5E11
    ADD16 RP1,RP1 ; terrain.c:1010      ADD16 RP1,RP1
.org 0x5E13
    ADD16 RP1,RP1 ; terrain.c:1011      ADD16 RP1,RP1
.org 0x5E15
    ADD16 RP0,RP1 ; terrain.c:1012      ADD16 RP0,RP1
.org 0x5E17
    LDXI R2,[RP3+3] ; terrain.c:1013      LDXI R2,[RP3+3]
.org 0x5E1A
    LDI R3,0x00 ; terrain.c:1014      LDI R3,0
.org 0x5E1D
    ADD16 RP0,RP1 ; terrain.c:1015      ADD16 RP0,RP1
.org 0x5E1F
    LDX R0,[RP0] ; terrain.c:1016      LDX R0,[RP0]
.org 0x5E21
    LDI R1,0x00 ; terrain.c:1017      LDI R1,0
.org 0x5E24
    LDI R1,0x00 ; terrain.c:1018      LDI R1,0
.org 0x5E27
    STXI [RP3+4],R0 ; terrain.c:1019      STXI [RP3+4],R0
.org 0x5E2A
    LDI16 RP0,0x96E9 ; terrain.c:1020      LDI16 RP0,c_68656967687473
.org 0x5E2E
    LD R2,[0x9637] ; terrain.c:1021      LD R2,[c_6C6576656C]
.org 0x5E32
    LDI R3,0x00 ; terrain.c:1022      LDI R3,0
.org 0x5E35
    ADD16 RP1,RP1 ; terrain.c:1023      ADD16 RP1,RP1
.org 0x5E37
    ADD16 RP1,RP1 ; terrain.c:1024      ADD16 RP1,RP1
.org 0x5E39
    ADD16 RP1,RP1 ; terrain.c:1025      ADD16 RP1,RP1
.org 0x5E3B
    ADD16 RP0,RP1 ; terrain.c:1026      ADD16 RP0,RP1
.org 0x5E3D
    LDXI R2,[RP3+3] ; terrain.c:1027      LDXI R2,[RP3+3]
.org 0x5E40
    LDI R3,0x00 ; terrain.c:1028      LDI R3,0
.org 0x5E43
    ADD16 RP0,RP1 ; terrain.c:1029      ADD16 RP0,RP1
.org 0x5E45
    LDX R0,[RP0] ; terrain.c:1030      LDX R0,[RP0]
.org 0x5E47
    LDI R1,0x00 ; terrain.c:1031      LDI R1,0
.org 0x5E4A
    LDI R1,0x00 ; terrain.c:1032      LDI R1,0
.org 0x5E4D
    STXI [RP3+5],R0 ; terrain.c:1033      STXI [RP3+5],R0
.org 0x5E50
    LDXI R0,[RP3+2] ; terrain.c:1034      LDXI R0,[RP3+2]
.org 0x5E53
    LDI R1,0x00 ; terrain.c:1035      LDI R1,0
.org 0x5E56
    LDXI R2,[RP3+5] ; terrain.c:1036      LDXI R2,[RP3+5]
.org 0x5E59
    LDI R3,0x00 ; terrain.c:1037      LDI R3,0
.org 0x5E5C
    CMP16 RP0,RP1 ; terrain.c:1038      CMP16 RP0,RP1
.org 0x5E5E
    BNE +33 ; terrain.c:1039      BNE L_51
.org 0x5E60
    LDXI16 RP0,[RP3+0] ; terrain.c:1041      LDXI16 RP0,[RP3+0]
.org 0x5E63
    LDXI R2,[RP3+4] ; terrain.c:1042      LDXI R2,[RP3+4]
.org 0x5E66
    LDI R3,0x00 ; terrain.c:1043      LDI R3,0
.org 0x5E69
    CMP16 RP0,RP1 ; terrain.c:1044      CMP16 RP0,RP1
.org 0x5E6B
    LDI16 RP0,0x0001 ; terrain.c:1045      LDI16 RP0,1
.org 0x5E6F
    BHS +4 ; terrain.c:1046      BHS +4
.org 0x5E71
    LDI16 RP0,0x0000 ; terrain.c:1047      LDI16 RP0,0
.org 0x5E75
    OR R0,R1 ; terrain.c:1048      OR R0,R1
.org 0x5E77
    LDI16 RP0,0x0000 ; terrain.c:1049      LDI16 RP0,0
.org 0x5E7B
    BEQ +2 ; terrain.c:1050      BEQ +2
.org 0x5E7D
    INC16 RP0 ; terrain.c:1051      INC16 RP0
.org 0x5E7F
    JR +4 ; terrain.c:1052      JR L_52
.org 0x5E81
    LDI16 RP0,0x0000 ; terrain.c:1054      LDI16 RP0,0
.org 0x5E85
    OR R0,R1 ; terrain.c:1056      OR R0,R1
.org 0x5E87
    BEQ +65 ; terrain.c:1057      BEQ L_49
.org 0x5E89
    LDXI16 RP0,[RP3+0] ; terrain.c:1059      LDXI16 RP0,[RP3+0]
.org 0x5E8C
    PUSH16 RP0 ; terrain.c:1060      PUSH16 RP0
.org 0x5E8E
    LDXI R0,[RP3+4] ; terrain.c:1061      LDXI R0,[RP3+4]
.org 0x5E91
    LDI R1,0x00 ; terrain.c:1062      LDI R1,0
.org 0x5E94
    LDI16 RP1,0x0003 ; terrain.c:1063      LDI16 RP1,0x0003
.org 0x5E98
    ADD16 RP0,RP1 ; terrain.c:1064      ADD16 RP0,RP1
.org 0x5E9A
    PUSH16 RP0 ; terrain.c:1065      PUSH16 RP0
.org 0x5E9C
    LDXI R0,[RP3+3] ; terrain.c:1066      LDXI R0,[RP3+3]
.org 0x5E9F
    LDI R1,0x00 ; terrain.c:1067      LDI R1,0
.org 0x5EA2
    ANDI R0,0x01 ; terrain.c:1068      ANDI R0,1
.org 0x5EA5
    LDI R1,0x00 ; terrain.c:1069      LDI R1,0
.org 0x5EA8
    MOV16 RP1,RP0 ; terrain.c:1070      MOV16 RP1,RP0
.org 0x5EAA
    POP16 RP0 ; terrain.c:1071      POP16 RP0
.org 0x5EAC
    ADD16 RP0,RP1 ; terrain.c:1072      ADD16 RP0,RP1
.org 0x5EAE
    MOV16 RP1,RP0 ; terrain.c:1073      MOV16 RP1,RP0
.org 0x5EB0
    POP16 RP0 ; terrain.c:1074      POP16 RP0
.org 0x5EB2
    CMP16 RP0,RP1 ; terrain.c:1075      CMP16 RP0,RP1
.org 0x5EB4
    LDI16 RP0,0x0001 ; terrain.c:1076      LDI16 RP0,1
.org 0x5EB8
    BLS +4 ; terrain.c:1077      BLS +4
.org 0x5EBA
    LDI16 RP0,0x0000 ; terrain.c:1078      LDI16 RP0,0
.org 0x5EBE
    OR R0,R1 ; terrain.c:1079      OR R0,R1
.org 0x5EC0
    LDI16 RP0,0x0000 ; terrain.c:1080      LDI16 RP0,0
.org 0x5EC4
    BEQ +2 ; terrain.c:1081      BEQ +2
.org 0x5EC6
    INC16 RP0 ; terrain.c:1082      INC16 RP0
.org 0x5EC8
    JR +4 ; terrain.c:1083      JR L_50
.org 0x5ECA
    LDI16 RP0,0x0000 ; terrain.c:1085      LDI16 RP0,0
.org 0x5ECE
    OR R0,R1 ; terrain.c:1087      OR R0,R1
.org 0x5ED0
    BEQ +10 ; terrain.c:1088      BEQ L_47
.org 0x5ED2
    LDI16 RP0,0x0002 ; terrain.c:1090      LDI16 RP0,0x0002
.org 0x5ED6
    LDI R1,0x00 ; terrain.c:1091      LDI R1,0
.org 0x5ED9
    JMP 0x5F94 ; terrain.c:1092      JMP L_34
.org 0x5EDC
    LDXI R0,[RP3+2] ; terrain.c:1094      LDXI R0,[RP3+2]
.org 0x5EDF
    LDI R1,0x00 ; terrain.c:1095      LDI R1,0
.org 0x5EE2
    PUSH16 RP0 ; terrain.c:1096      PUSH16 RP0
.org 0x5EE4
    LDXI R0,[RP3+5] ; terrain.c:1097      LDXI R0,[RP3+5]
.org 0x5EE7
    LDI R1,0x00 ; terrain.c:1098      LDI R1,0
.org 0x5EEA
    LDI16 RP1,0x0003 ; terrain.c:1099      LDI16 RP1,0x0003
.org 0x5EEE
    SUB16 RP0,RP1 ; terrain.c:1100      SUB16 RP0,RP1
.org 0x5EF0
    MOV16 RP1,RP0 ; terrain.c:1101      MOV16 RP1,RP0
.org 0x5EF2
    POP16 RP0 ; terrain.c:1102      POP16 RP0
.org 0x5EF4
    CMP16 RP0,RP1 ; terrain.c:1103      CMP16 RP0,RP1
.org 0x5EF6
    BNE +43 ; terrain.c:1104      BNE L_57
.org 0x5EF8
    LDXI16 RP0,[RP3+0] ; terrain.c:1106      LDXI16 RP0,[RP3+0]
.org 0x5EFB
    PUSH16 RP0 ; terrain.c:1107      PUSH16 RP0
.org 0x5EFD
    LDXI R0,[RP3+4] ; terrain.c:1108      LDXI R0,[RP3+4]
.org 0x5F00
    LDI R1,0x00 ; terrain.c:1109      LDI R1,0
.org 0x5F03
    INC16 RP0 ; terrain.c:1110      INC16 RP0
.org 0x5F05
    INC16 RP0 ; terrain.c:1111      INC16 RP0
.org 0x5F07
    MOV16 RP1,RP0 ; terrain.c:1112      MOV16 RP1,RP0
.org 0x5F09
    POP16 RP0 ; terrain.c:1113      POP16 RP0
.org 0x5F0B
    CMP16 RP0,RP1 ; terrain.c:1114      CMP16 RP0,RP1
.org 0x5F0D
    LDI16 RP0,0x0001 ; terrain.c:1115      LDI16 RP0,1
.org 0x5F11
    BEQ +4 ; terrain.c:1116      BEQ +4
.org 0x5F13
    LDI16 RP0,0x0000 ; terrain.c:1117      LDI16 RP0,0
.org 0x5F17
    OR R0,R1 ; terrain.c:1118      OR R0,R1
.org 0x5F19
    LDI16 RP0,0x0000 ; terrain.c:1119      LDI16 RP0,0
.org 0x5F1D
    BEQ +2 ; terrain.c:1120      BEQ +2
.org 0x5F1F
    INC16 RP0 ; terrain.c:1121      INC16 RP0
.org 0x5F21
    JR +4 ; terrain.c:1122      JR L_58
.org 0x5F23
    LDI16 RP0,0x0000 ; terrain.c:1124      LDI16 RP0,0
.org 0x5F27
    OR R0,R1 ; terrain.c:1126      OR R0,R1
.org 0x5F29
    BEQ +54 ; terrain.c:1127      BEQ L_55
.org 0x5F2B
    LDI16 RP0,0x964D ; terrain.c:1129      LDI16 RP0,c_62726F6B656E
.org 0x5F2F
    PUSH16 RP0 ; terrain.c:1130      PUSH16 RP0
.org 0x5F31
    LDXI16 RP0,[RP3+0] ; terrain.c:1131      LDXI16 RP0,[RP3+0]
.org 0x5F34
    SHR R1 ; terrain.c:1132      SHR R1
.org 0x5F36
    RCR R0 ; terrain.c:1133      RCR R0
.org 0x5F38
    SHR R1 ; terrain.c:1134      SHR R1
.org 0x5F3A
    RCR R0 ; terrain.c:1135      RCR R0
.org 0x5F3C
    SHR R1 ; terrain.c:1136      SHR R1
.org 0x5F3E
    RCR R0 ; terrain.c:1137      RCR R0
.org 0x5F40
    MOV16 RP1,RP0 ; terrain.c:1138      MOV16 RP1,RP0
.org 0x5F42
    POP16 RP0 ; terrain.c:1139      POP16 RP0
.org 0x5F44
    ADD16 RP0,RP1 ; terrain.c:1140      ADD16 RP0,RP1
.org 0x5F46
    LDX R0,[RP0] ; terrain.c:1141      LDX R0,[RP0]
.org 0x5F48
    LDI R1,0x00 ; terrain.c:1142      LDI R1,0
.org 0x5F4B
    OR R0,R1 ; terrain.c:1143      OR R0,R1
.org 0x5F4D
    LDI16 RP0,0x0000 ; terrain.c:1144      LDI16 RP0,0
.org 0x5F51
    BNE +2 ; terrain.c:1145      BNE +2
.org 0x5F53
    INC16 RP0 ; terrain.c:1146      INC16 RP0
.org 0x5F55
    OR R0,R1 ; terrain.c:1147      OR R0,R1
.org 0x5F57
    LDI16 RP0,0x0000 ; terrain.c:1148      LDI16 RP0,0
.org 0x5F5B
    BEQ +2 ; terrain.c:1149      BEQ +2
.org 0x5F5D
    INC16 RP0 ; terrain.c:1150      INC16 RP0
.org 0x5F5F
    JR +4 ; terrain.c:1151      JR L_56
.org 0x5F61
    LDI16 RP0,0x0000 ; terrain.c:1153      LDI16 RP0,0
.org 0x5F65
    OR R0,R1 ; terrain.c:1155      OR R0,R1
.org 0x5F67
    BEQ +9 ; terrain.c:1156      BEQ L_53
.org 0x5F69
    LDI16 RP0,0x0007 ; terrain.c:1158      LDI16 RP0,0x0007
.org 0x5F6D
    LDI R1,0x00 ; terrain.c:1159      LDI R1,0
.org 0x5F70
    JR +34 ; terrain.c:1160      JR L_34
.org 0x5F72
    LDXI R0,[RP3+3] ; terrain.c:1164      LDXI R0,[RP3+3]
.org 0x5F75
    LDI R1,0x00 ; terrain.c:1165      LDI R1,0
.org 0x5F78
    MOV16 RP2,RP0 ; terrain.c:1166      MOV16 RP2,RP0
.org 0x5F7A
    INC16 RP0 ; terrain.c:1167      INC16 RP0
.org 0x5F7C
    LDI R1,0x00 ; terrain.c:1168      LDI R1,0
.org 0x5F7F
    STXI [RP3+3],R0 ; terrain.c:1169      STXI [RP3+3],R0
.org 0x5F82
    MOV16 RP0,RP2 ; terrain.c:1170      MOV16 RP0,RP2
.org 0x5F84
    JMP 0x5DF3 ; terrain.c:1171      JMP L_43
.org 0x5F87
    LDI16 RP0,0x0000 ; terrain.c:1174      LDI16 RP0,0x0000
.org 0x5F8B
    LDI R1,0x00 ; terrain.c:1175      LDI R1,0
.org 0x5F8E
    JR +4 ; terrain.c:1176      JR L_34
.org 0x5F90
    LDI16 RP0,0x0000 ; terrain.c:1178      LDI16 RP0,0
.org 0x5F94
    LDI16 RP1,0x000A ; terrain.c:1180      LDI16 RP1,10
.org 0x5F98
    ADD16 RP3,RP1 ; terrain.c:1181      ADD16 RP3,RP1
.org 0x5F9A
    RET ; terrain.c:1182      RET
.org 0x5F9B
    LDI16 RP1,0x0008 ; terrain.c:1186      LDI16 RP1,8
.org 0x5F9F
    SUB16 RP3,RP1 ; terrain.c:1187      SUB16 RP3,RP1
.org 0x5FA1
    LDI16 RP1,0xA000 ; terrain.c:1188      LDI16 RP1,0xA000
.org 0x5FA5
    CMP16 RP3,RP1 ; terrain.c:1189      CMP16 RP3,RP1
.org 0x5FA7
    BHS +3 ; terrain.c:1190      BHS +3
.org 0x5FA9
    JMP 0x60C2 ; terrain.c:1191      JMP __frame_fault
.org 0x5FAC
    LDS16 RP0,[SP+4] ; terrain.c:1192      LDS16 RP0,[SP+4]
.org 0x5FAF
    STXI16 [RP3+0],RP0 ; terrain.c:1193      STXI16 [RP3+0],RP0
.org 0x5FB2
    LDS16 RP0,[SP+2] ; terrain.c:1194      LDS16 RP0,[SP+2]
.org 0x5FB5
    STXI [RP3+2],R0 ; terrain.c:1195      STXI [RP3+2],R0
.org 0x5FB8
    LDI16 RP0,0x0000 ; terrain.c:1199      LDI16 RP0,0x0000
.org 0x5FBC
    LDI R1,0x00 ; terrain.c:1200      LDI R1,0
.org 0x5FBF
    STXI [RP3+3],R0 ; terrain.c:1201      STXI [RP3+3],R0
.org 0x5FC2
    LDXI R0,[RP3+3] ; terrain.c:1203      LDXI R0,[RP3+3]
.org 0x5FC5
    LDI R1,0x00 ; terrain.c:1204      LDI R1,0
.org 0x5FC8
    LDI16 RP1,0x0008 ; terrain.c:1205      LDI16 RP1,0x0008
.org 0x5FCC
    CMP16 RP0,RP1 ; terrain.c:1206      CMP16 RP0,RP1
.org 0x5FCE
    BLT +3 ; terrain.c:1207      BLT +3
.org 0x5FD0
    JMP 0x60AE ; terrain.c:1208      JMP L_66
.org 0x5FD3
    LDXI16 RP0,[RP3+0] ; terrain.c:1209      LDXI16 RP0,[RP3+0]
.org 0x5FD6
    PUSH16 RP0 ; terrain.c:1210      PUSH16 RP0
.org 0x5FD8
    LDI16 RP0,0x96B9 ; terrain.c:1211      LDI16 RP0,c_706C6174666F726D73
.org 0x5FDC
    LD R2,[0x9637] ; terrain.c:1212      LD R2,[c_6C6576656C]
.org 0x5FE0
    LDI R3,0x00 ; terrain.c:1213      LDI R3,0
.org 0x5FE3
    ADD16 RP1,RP1 ; terrain.c:1214      ADD16 RP1,RP1
.org 0x5FE5
    ADD16 RP1,RP1 ; terrain.c:1215      ADD16 RP1,RP1
.org 0x5FE7
    ADD16 RP1,RP1 ; terrain.c:1216      ADD16 RP1,RP1
.org 0x5FE9
    ADD16 RP0,RP1 ; terrain.c:1217      ADD16 RP0,RP1
.org 0x5FEB
    LDXI R2,[RP3+3] ; terrain.c:1218      LDXI R2,[RP3+3]
.org 0x5FEE
    LDI R3,0x00 ; terrain.c:1219      LDI R3,0
.org 0x5FF1
    ADD16 RP0,RP1 ; terrain.c:1220      ADD16 RP0,RP1
.org 0x5FF3
    LDX R0,[RP0] ; terrain.c:1221      LDX R0,[RP0]
.org 0x5FF5
    LDI R1,0x00 ; terrain.c:1222      LDI R1,0
.org 0x5FF8
    INC16 RP0 ; terrain.c:1223      INC16 RP0
.org 0x5FFA
    INC16 RP0 ; terrain.c:1224      INC16 RP0
.org 0x5FFC
    MOV16 RP1,RP0 ; terrain.c:1225      MOV16 RP1,RP0
.org 0x5FFE
    POP16 RP0 ; terrain.c:1226      POP16 RP0
.org 0x6000
    CMP16 RP0,RP1 ; terrain.c:1227      CMP16 RP0,RP1
.org 0x6002
    BNE +70 ; terrain.c:1228      BNE L_72
.org 0x6004
    LDXI R0,[RP3+2] ; terrain.c:1230      LDXI R0,[RP3+2]
.org 0x6007
    LDI R1,0x00 ; terrain.c:1231      LDI R1,0
.org 0x600A
    PUSH16 RP0 ; terrain.c:1232      PUSH16 RP0
.org 0x600C
    LDI16 RP0,0x96E9 ; terrain.c:1233      LDI16 RP0,c_68656967687473
.org 0x6010
    LD R2,[0x9637] ; terrain.c:1234      LD R2,[c_6C6576656C]
.org 0x6014
    LDI R3,0x00 ; terrain.c:1235      LDI R3,0
.org 0x6017
    ADD16 RP1,RP1 ; terrain.c:1236      ADD16 RP1,RP1
.org 0x6019
    ADD16 RP1,RP1 ; terrain.c:1237      ADD16 RP1,RP1
.org 0x601B
    ADD16 RP1,RP1 ; terrain.c:1238      ADD16 RP1,RP1
.org 0x601D
    ADD16 RP0,RP1 ; terrain.c:1239      ADD16 RP0,RP1
.org 0x601F
    LDXI R2,[RP3+3] ; terrain.c:1240      LDXI R2,[RP3+3]
.org 0x6022
    LDI R3,0x00 ; terrain.c:1241      LDI R3,0
.org 0x6025
    ADD16 RP0,RP1 ; terrain.c:1242      ADD16 RP0,RP1
.org 0x6027
    LDX R0,[RP0] ; terrain.c:1243      LDX R0,[RP0]
.org 0x6029
    LDI R1,0x00 ; terrain.c:1244      LDI R1,0
.org 0x602C
    DEC16 RP0 ; terrain.c:1245      DEC16 RP0
.org 0x602E
    MOV16 RP1,RP0 ; terrain.c:1246      MOV16 RP1,RP0
.org 0x6030
    POP16 RP0 ; terrain.c:1247      POP16 RP0
.org 0x6032
    CMP16 RP0,RP1 ; terrain.c:1248      CMP16 RP0,RP1
.org 0x6034
    LDI16 RP0,0x0001 ; terrain.c:1249      LDI16 RP0,1
.org 0x6038
    BEQ +4 ; terrain.c:1250      BEQ +4
.org 0x603A
    LDI16 RP0,0x0000 ; terrain.c:1251      LDI16 RP0,0
.org 0x603E
    OR R0,R1 ; terrain.c:1252      OR R0,R1
.org 0x6040
    LDI16 RP0,0x0000 ; terrain.c:1253      LDI16 RP0,0
.org 0x6044
    BEQ +2 ; terrain.c:1254      BEQ +2
.org 0x6046
    INC16 RP0 ; terrain.c:1255      INC16 RP0
.org 0x6048
    JR +4 ; terrain.c:1256      JR L_73
.org 0x604A
    LDI16 RP0,0x0000 ; terrain.c:1258      LDI16 RP0,0
.org 0x604E
    OR R0,R1 ; terrain.c:1260      OR R0,R1
.org 0x6050
    BEQ +54 ; terrain.c:1261      BEQ L_70
.org 0x6052
    LDI16 RP0,0x963D ; terrain.c:1263      LDI16 RP0,c_636F6C6C6563746564
.org 0x6056
    PUSH16 RP0 ; terrain.c:1264      PUSH16 RP0
.org 0x6058
    LDXI16 RP0,[RP3+0] ; terrain.c:1265      LDXI16 RP0,[RP3+0]
.org 0x605B
    SHR R1 ; terrain.c:1266      SHR R1
.org 0x605D
    RCR R0 ; terrain.c:1267      RCR R0
.org 0x605F
    SHR R1 ; terrain.c:1268      SHR R1
.org 0x6061
    RCR R0 ; terrain.c:1269      RCR R0
.org 0x6063
    SHR R1 ; terrain.c:1270      SHR R1
.org 0x6065
    RCR R0 ; terrain.c:1271      RCR R0
.org 0x6067
    MOV16 RP1,RP0 ; terrain.c:1272      MOV16 RP1,RP0
.org 0x6069
    POP16 RP0 ; terrain.c:1273      POP16 RP0
.org 0x606B
    ADD16 RP0,RP1 ; terrain.c:1274      ADD16 RP0,RP1
.org 0x606D
    LDX R0,[RP0] ; terrain.c:1275      LDX R0,[RP0]
.org 0x606F
    LDI R1,0x00 ; terrain.c:1276      LDI R1,0
.org 0x6072
    OR R0,R1 ; terrain.c:1277      OR R0,R1
.org 0x6074
    LDI16 RP0,0x0000 ; terrain.c:1278      LDI16 RP0,0
.org 0x6078
    BNE +2 ; terrain.c:1279      BNE +2
.org 0x607A
    INC16 RP0 ; terrain.c:1280      INC16 RP0
.org 0x607C
    OR R0,R1 ; terrain.c:1281      OR R0,R1
.org 0x607E
    LDI16 RP0,0x0000 ; terrain.c:1282      LDI16 RP0,0
.org 0x6082
    BEQ +2 ; terrain.c:1283      BEQ +2
.org 0x6084
    INC16 RP0 ; terrain.c:1284      INC16 RP0
.org 0x6086
    JR +4 ; terrain.c:1285      JR L_71
.org 0x6088
    LDI16 RP0,0x0000 ; terrain.c:1287      LDI16 RP0,0
.org 0x608C
    OR R0,R1 ; terrain.c:1289      OR R0,R1
.org 0x608E
    BEQ +9 ; terrain.c:1290      BEQ L_68
.org 0x6090
    LDI16 RP0,0x0001 ; terrain.c:1292      LDI16 RP0,0x0001
.org 0x6094
    LDI R1,0x00 ; terrain.c:1293      LDI R1,0
.org 0x6097
    JR +34 ; terrain.c:1294      JR L_59
.org 0x6099
    LDXI R0,[RP3+3] ; terrain.c:1298      LDXI R0,[RP3+3]
.org 0x609C
    LDI R1,0x00 ; terrain.c:1299      LDI R1,0
.org 0x609F
    MOV16 RP2,RP0 ; terrain.c:1300      MOV16 RP2,RP0
.org 0x60A1
    INC16 RP0 ; terrain.c:1301      INC16 RP0
.org 0x60A3
    LDI R1,0x00 ; terrain.c:1302      LDI R1,0
.org 0x60A6
    STXI [RP3+3],R0 ; terrain.c:1303      STXI [RP3+3],R0
.org 0x60A9
    MOV16 RP0,RP2 ; terrain.c:1304      MOV16 RP0,RP2
.org 0x60AB
    JMP 0x5FC2 ; terrain.c:1305      JMP L_64
.org 0x60AE
    LDI16 RP0,0x0000 ; terrain.c:1308      LDI16 RP0,0x0000
.org 0x60B2
    LDI R1,0x00 ; terrain.c:1309      LDI R1,0
.org 0x60B5
    JR +4 ; terrain.c:1310      JR L_59
.org 0x60B7
    LDI16 RP0,0x0000 ; terrain.c:1312      LDI16 RP0,0
.org 0x60BB
    LDI16 RP1,0x0008 ; terrain.c:1314      LDI16 RP1,8
.org 0x60BF
    ADD16 RP3,RP1 ; terrain.c:1315      ADD16 RP3,RP1
.org 0x60C1
    RET ; terrain.c:1316      RET
.org 0x60C2
    HALT ; terrain.c:1318      HALT
.org 0x60C3
    JR -3 ; terrain.c:1319      JR __frame_fault
.org 0x60C5
    LDI16 RP2,0x0000 ; terrain.c:1322      LDI16 RP2,0
.org 0x60C9
    SHR R3 ; terrain.c:1324      SHR R3
.org 0x60CB
    RCR R2 ; terrain.c:1325      RCR R2
.org 0x60CD
    BCC +2 ; terrain.c:1326      BCC __mul_next
.org 0x60CF
    ADD16 RP2,RP0 ; terrain.c:1327      ADD16 RP2,RP0
.org 0x60D1
    ADD16 RP0,RP0 ; terrain.c:1329      ADD16 RP0,RP0
.org 0x60D3
    TEST R3,R3 ; terrain.c:1330      TEST R3,R3
.org 0x60D5
    BNE -14 ; terrain.c:1331      BNE __mul_loop
.org 0x60D7
    TEST R2,R2 ; terrain.c:1332      TEST R2,R2
.org 0x60D9
    BNE -18 ; terrain.c:1333      BNE __mul_loop
.org 0x60DB
    MOV16 RP0,RP2 ; terrain.c:1334      MOV16 RP0,RP2
.org 0x60DD
    RET ; terrain.c:1335      RET
.org 0x60DE
    PUSH16 RP3 ; terrain.c:1340      PUSH16 RP3
.org 0x60E0
    LDI R7,0x00 ; terrain.c:1341      LDI R7,0
.org 0x60E3
    TEST R1,R1 ; terrain.c:1342      TEST R1,R1
.org 0x60E5
    BPL +9 ; terrain.c:1343      BPL __div_rhs
.org 0x60E7
    NOT R0 ; terrain.c:1344      NOT R0
.org 0x60E9
    NOT R1 ; terrain.c:1345      NOT R1
.org 0x60EB
    INC16 RP0 ; terrain.c:1346      INC16 RP0
.org 0x60ED
    LDI R7,0x03 ; terrain.c:1347      LDI R7,3
.org 0x60F0
    TEST R3,R3 ; terrain.c:1349      TEST R3,R3
.org 0x60F2
    BPL +16 ; terrain.c:1350      BPL __div_run
.org 0x60F4
    NOT R2 ; terrain.c:1351      NOT R2
.org 0x60F6
    NOT R3 ; terrain.c:1352      NOT R3
.org 0x60F8
    INC16 RP1 ; terrain.c:1353      INC16 RP1
.org 0x60FA
    XORI R7,0x01 ; terrain.c:1354      XORI R7,1
.org 0x60FD
    JR +5 ; terrain.c:1355      JR __div_run
.org 0x60FF
    PUSH16 RP3 ; terrain.c:1357      PUSH16 RP3
.org 0x6101
    LDI R7,0x00 ; terrain.c:1358      LDI R7,0
.org 0x6104
    MOV R6,R2 ; terrain.c:1360      MOV R6,R2
.org 0x6106
    OR R6,R3 ; terrain.c:1361      OR R6,R3
.org 0x6108
    BEQ +46 ; terrain.c:1362      BEQ __div_zero
.org 0x610A
    LDI R6,0x10 ; terrain.c:1363      LDI R6,16
.org 0x610D
    LDI16 RP2,0x0000 ; terrain.c:1364      LDI16 RP2,0
.org 0x6111
    ADD16 RP0,RP0 ; terrain.c:1366      ADD16 RP0,RP0
.org 0x6113
    ADC16 RP2,RP2 ; terrain.c:1367      ADC16 RP2,RP2
.org 0x6115
    CMP16 RP2,RP1 ; terrain.c:1368      CMP16 RP2,RP1
.org 0x6117
    BLO +4 ; terrain.c:1369      BLO __div_next
.org 0x6119
    SUB16 RP2,RP1 ; terrain.c:1370      SUB16 RP2,RP1
.org 0x611B
    INC16 RP0 ; terrain.c:1371      INC16 RP0
.org 0x611D
    DEC R6 ; terrain.c:1373      DEC R6
.org 0x611F
    BNE -16 ; terrain.c:1374      BNE __div_loop
.org 0x6121
    SHR R7 ; terrain.c:1375      SHR R7
.org 0x6123
    BCC +6 ; terrain.c:1376      BCC __div_sign_r
.org 0x6125
    NOT R0 ; terrain.c:1377      NOT R0
.org 0x6127
    NOT R1 ; terrain.c:1378      NOT R1
.org 0x6129
    INC16 RP0 ; terrain.c:1379      INC16 RP0
.org 0x612B
    SHR R7 ; terrain.c:1381      SHR R7
.org 0x612D
    BCC +6 ; terrain.c:1382      BCC __div_done
.org 0x612F
    NOT R4 ; terrain.c:1383      NOT R4
.org 0x6131
    NOT R5 ; terrain.c:1384      NOT R5
.org 0x6133
    INC16 RP2 ; terrain.c:1385      INC16 RP2
.org 0x6135
    POP16 RP3 ; terrain.c:1387      POP16 RP3
.org 0x6137
    RET ; terrain.c:1388      RET
.org 0x6138
    HALT ; terrain.c:1390      HALT
.org 0x6139
    JR -3 ; terrain.c:1391      JR __div_zero
.org 0x613B
    LDI16 RP0,0x9719 ; video.c:21      LDI16 RP0,c_617274
.org 0x613F
    LDI16 RP1,0x674F ; video.c:22      LDI16 RP1,init_0
.org 0x6143
    LDI16 RP2,0x0400 ; video.c:23      LDI16 RP2,1024
.org 0x6147
    PUSH16 RP3 ; video.c:24      PUSH16 RP3
.org 0x6149
    LDX R6,[RP1] ; video.c:26      LDX R6,[RP1]
.org 0x614B
    STX [RP0],R6 ; video.c:27      STX [RP0],R6
.org 0x614D
    INC16 RP0 ; video.c:28      INC16 RP0
.org 0x614F
    INC16 RP1 ; video.c:29      INC16 RP1
.org 0x6151
    DEC16 RP2 ; video.c:30      DEC16 RP2
.org 0x6153
    BNE -12 ; video.c:31      BNE L_1
.org 0x6155
    POP16 RP3 ; video.c:32      POP16 RP3
.org 0x6157
    RET ; video.c:33      RET
.org 0x6158
    LDI16 RP1,0x0027 ; video.c:37      LDI16 RP1,39
.org 0x615C
    SUB16 RP3,RP1 ; video.c:38      SUB16 RP3,RP1
.org 0x615E
    LDI16 RP1,0xA000 ; video.c:39      LDI16 RP1,0xA000
.org 0x6162
    CMP16 RP3,RP1 ; video.c:40      CMP16 RP3,RP1
.org 0x6164
    BHS +3 ; video.c:41      BHS +3
.org 0x6166
    JMP 0x674C ; video.c:42      JMP __frame_fault
.org 0x6169
    LDI16 RP0,0x0007 ; video.c:51      LDI16 RP0,7
.org 0x616D
    ADD16 RP0,RP3 ; video.c:52      ADD16 RP0,RP3
.org 0x616F
    LDI16 RP1,0x6B4F ; video.c:53      LDI16 RP1,init_1
.org 0x6173
    LDI16 RP2,0x0020 ; video.c:54      LDI16 RP2,32
.org 0x6177
    PUSH16 RP3 ; video.c:55      PUSH16 RP3
.org 0x6179
    LDX R6,[RP1] ; video.c:57      LDX R6,[RP1]
.org 0x617B
    STX [RP0],R6 ; video.c:58      STX [RP0],R6
.org 0x617D
    INC16 RP0 ; video.c:59      INC16 RP0
.org 0x617F
    INC16 RP1 ; video.c:60      INC16 RP1
.org 0x6181
    DEC16 RP2 ; video.c:61      DEC16 RP2
.org 0x6183
    BNE -12 ; video.c:62      BNE L_11
.org 0x6185
    POP16 RP3 ; video.c:63      POP16 RP3
.org 0x6187
    LDI16 RP0,0x0000 ; video.c:65      LDI16 RP0,0x0000
.org 0x618B
    PUSH16 RP0 ; video.c:66      PUSH16 RP0
.org 0x618D
    CALL 0x6F1E ; video.c:67      CALL c_61686E385F766964656F5F6D6F6465
.org 0x6190
    ADJSP +2 ; video.c:68      ADJSP +2
.org 0x6192
    LDI16 RP0,0xF107 ; video.c:69      LDI16 RP0,0xF107
.org 0x6196
    PUSH16 RP0 ; video.c:70      PUSH16 RP0
.org 0x6198
    LDI16 RP0,0x0001 ; video.c:71      LDI16 RP0,0x0001
.org 0x619C
    LDI R1,0x00 ; video.c:72      LDI R1,0
.org 0x619F
    POP16 RP1 ; video.c:73      POP16 RP1
.org 0x61A1
    STX [RP1],R0 ; video.c:74      STX [RP1],R0
.org 0x61A3
    LDI16 RP0,0x0000 ; video.c:75      LDI16 RP0,0x0000
.org 0x61A7
    STXI16 [RP3+0],RP0 ; video.c:76      STXI16 [RP3+0],RP0
.org 0x61AA
    LDXI16 RP0,[RP3+0] ; video.c:78      LDXI16 RP0,[RP3+0]
.org 0x61AD
    LDI16 RP1,0x0010 ; video.c:79      LDI16 RP1,0x0010
.org 0x61B1
    CMP16 RP0,RP1 ; video.c:80      CMP16 RP0,RP1
.org 0x61B3
    BHS +41 ; video.c:81      BHS L_16
.org 0x61B5
    LDXI16 RP0,[RP3+0] ; video.c:83      LDXI16 RP0,[RP3+0]
.org 0x61B8
    PUSH16 RP0 ; video.c:84      PUSH16 RP0
.org 0x61BA
    LDI16 RP0,0x0007 ; video.c:85      LDI16 RP0,7
.org 0x61BE
    ADD16 RP0,RP3 ; video.c:86      ADD16 RP0,RP3
.org 0x61C0
    LDXI16 RP1,[RP3+0] ; video.c:87      LDXI16 RP1,[RP3+0]
.org 0x61C3
    ADD16 RP1,RP1 ; video.c:88      ADD16 RP1,RP1
.org 0x61C5
    ADD16 RP0,RP1 ; video.c:89      ADD16 RP0,RP1
.org 0x61C7
    LDX16 RP0,[RP0] ; video.c:90      LDX16 RP0,[RP0]
.org 0x61C9
    PUSH16 RP0 ; video.c:91      PUSH16 RP0
.org 0x61CB
    CALL 0x6F6A ; video.c:92      CALL c_61686E385F70616C657474655F736574
.org 0x61CE
    ADJSP +4 ; video.c:93      ADJSP +4
.org 0x61D0
    LDXI16 RP0,[RP3+0] ; video.c:95      LDXI16 RP0,[RP3+0]
.org 0x61D3
    MOV16 RP2,RP0 ; video.c:96      MOV16 RP2,RP0
.org 0x61D5
    INC16 RP0 ; video.c:97      INC16 RP0
.org 0x61D7
    STXI16 [RP3+0],RP0 ; video.c:98      STXI16 [RP3+0],RP0
.org 0x61DA
    MOV16 RP0,RP2 ; video.c:99      MOV16 RP0,RP2
.org 0x61DC
    JR -52 ; video.c:100      JR L_14
.org 0x61DE
    LDI16 RP0,0x9600 ; video.c:103      LDI16 RP0,0x9600
.org 0x61E2
    PUSH16 RP0 ; video.c:104      PUSH16 RP0
.org 0x61E4
    CALL 0x6384 ; video.c:105      CALL c_61646472657373
.org 0x61E7
    ADJSP +2 ; video.c:106      ADJSP +2
.org 0x61E9
    LDI16 RP0,0x0000 ; video.c:107      LDI16 RP0,0x0000
.org 0x61ED
    STXI16 [RP3+0],RP0 ; video.c:108      STXI16 [RP3+0],RP0
.org 0x61F0
    LDXI16 RP0,[RP3+0] ; video.c:110      LDXI16 RP0,[RP3+0]
.org 0x61F3
    LDI16 RP1,0x0400 ; video.c:111      LDI16 RP1,0x0400
.org 0x61F7
    CMP16 RP0,RP1 ; video.c:112      CMP16 RP0,RP1
.org 0x61F9
    BHS +41 ; video.c:113      BHS L_20
.org 0x61FB
    LDI16 RP0,0xF106 ; video.c:115      LDI16 RP0,0xF106
.org 0x61FF
    PUSH16 RP0 ; video.c:116      PUSH16 RP0
.org 0x6201
    LDI16 RP0,0x9719 ; video.c:117      LDI16 RP0,c_617274
.org 0x6205
    LDXI16 RP1,[RP3+0] ; video.c:118      LDXI16 RP1,[RP3+0]
.org 0x6208
    ADD16 RP0,RP1 ; video.c:119      ADD16 RP0,RP1
.org 0x620A
    LDX R0,[RP0] ; video.c:120      LDX R0,[RP0]
.org 0x620C
    LDI R1,0x00 ; video.c:121      LDI R1,0
.org 0x620F
    LDI R1,0x00 ; video.c:122      LDI R1,0
.org 0x6212
    POP16 RP1 ; video.c:123      POP16 RP1
.org 0x6214
    STX [RP1],R0 ; video.c:124      STX [RP1],R0
.org 0x6216
    LDXI16 RP0,[RP3+0] ; video.c:126      LDXI16 RP0,[RP3+0]
.org 0x6219
    MOV16 RP2,RP0 ; video.c:127      MOV16 RP2,RP0
.org 0x621B
    INC16 RP0 ; video.c:128      INC16 RP0
.org 0x621D
    STXI16 [RP3+0],RP0 ; video.c:129      STXI16 [RP3+0],RP0
.org 0x6220
    MOV16 RP0,RP2 ; video.c:130      MOV16 RP0,RP2
.org 0x6222
    JR -52 ; video.c:131      JR L_18
.org 0x6224
    LDI16 RP0,0x9A00 ; video.c:134      LDI16 RP0,0x9A00
.org 0x6228
    PUSH16 RP0 ; video.c:135      PUSH16 RP0
.org 0x622A
    CALL 0x6384 ; video.c:136      CALL c_61646472657373
.org 0x622D
    ADJSP +2 ; video.c:137      ADJSP +2
.org 0x622F
    LDI16 RP0,0x0000 ; video.c:138      LDI16 RP0,0x0000
.org 0x6233
    STXI16 [RP3+0],RP0 ; video.c:139      STXI16 [RP3+0],RP0
.org 0x6236
    LDI16 RP0,0x0000 ; video.c:140      LDI16 RP0,0x0000
.org 0x623A
    LDI R1,0x00 ; video.c:141      LDI R1,0
.org 0x623D
    STXI [RP3+2],R0 ; video.c:142      STXI [RP3+2],R0
.org 0x6240
    LDXI R0,[RP3+2] ; video.c:144      LDXI R0,[RP3+2]
.org 0x6243
    LDI R1,0x00 ; video.c:145      LDI R1,0
.org 0x6246
    LDI16 RP1,0x0024 ; video.c:146      LDI16 RP1,0x0024
.org 0x624A
    CMP16 RP0,RP1 ; video.c:147      CMP16 RP0,RP1
.org 0x624C
    BLT +3 ; video.c:148      BLT +3
.org 0x624E
    JMP 0x6373 ; video.c:149      JMP L_24
.org 0x6251
    LDI16 RP0,0x0000 ; video.c:150      LDI16 RP0,0x0000
.org 0x6255
    LDI R1,0x00 ; video.c:151      LDI R1,0
.org 0x6258
    STXI [RP3+3],R0 ; video.c:152      STXI [RP3+3],R0
.org 0x625B
    LDXI R0,[RP3+3] ; video.c:154      LDXI R0,[RP3+3]
.org 0x625E
    LDI R1,0x00 ; video.c:155      LDI R1,0
.org 0x6261
    LDI16 RP1,0x0008 ; video.c:156      LDI16 RP1,0x0008
.org 0x6265
    CMP16 RP0,RP1 ; video.c:157      CMP16 RP0,RP1
.org 0x6267
    BLT +3 ; video.c:158      BLT +3
.org 0x6269
    JMP 0x635E ; video.c:159      JMP L_29
.org 0x626C
    LDI16 RP0,0x0000 ; video.c:160      LDI16 RP0,0x0000
.org 0x6270
    LDI R1,0x00 ; video.c:161      LDI R1,0
.org 0x6273
    STXI [RP3+5],R0 ; video.c:162      STXI [RP3+5],R0
.org 0x6276
    LDXI R0,[RP3+3] ; video.c:163      LDXI R0,[RP3+3]
.org 0x6279
    LDI R1,0x00 ; video.c:164      LDI R1,0
.org 0x627C
    LDI16 RP1,0x0007 ; video.c:165      LDI16 RP1,0x0007
.org 0x6280
    CMP16 RP0,RP1 ; video.c:166      CMP16 RP0,RP1
.org 0x6282
    BGE +43 ; video.c:167      BGE L_31
.org 0x6284
    LDI16 RP0,0x8027 ; video.c:169      LDI16 RP0,c_666F6E745F726F7773
.org 0x6288
    PUSH16 RP0 ; video.c:170      PUSH16 RP0
.org 0x628A
    LDXI16 RP0,[RP3+0] ; video.c:171      LDXI16 RP0,[RP3+0]
.org 0x628D
    MOV16 RP2,RP0 ; video.c:172      MOV16 RP2,RP0
.org 0x628F
    INC16 RP0 ; video.c:173      INC16 RP0
.org 0x6291
    STXI16 [RP3+0],RP0 ; video.c:174      STXI16 [RP3+0],RP0
.org 0x6294
    MOV16 RP0,RP2 ; video.c:175      MOV16 RP0,RP2
.org 0x6296
    MOV16 RP1,RP0 ; video.c:176      MOV16 RP1,RP0
.org 0x6298
    POP16 RP0 ; video.c:177      POP16 RP0
.org 0x629A
    ADD16 RP0,RP1 ; video.c:178      ADD16 RP0,RP1
.org 0x629C
    LDX R0,[RP0] ; video.c:179      LDX R0,[RP0]
.org 0x629E
    LDI R1,0x00 ; video.c:180      LDI R1,0
.org 0x62A1
    SHL R0 ; video.c:181      SHL R0
.org 0x62A3
    RCL R1 ; video.c:182      RCL R1
.org 0x62A5
    SHL R0 ; video.c:183      SHL R0
.org 0x62A7
    RCL R1 ; video.c:184      RCL R1
.org 0x62A9
    LDI R1,0x00 ; video.c:185      LDI R1,0
.org 0x62AC
    STXI [RP3+5],R0 ; video.c:186      STXI [RP3+5],R0
.org 0x62AF
    LDI16 RP0,0x0000 ; video.c:188      LDI16 RP0,0x0000
.org 0x62B3
    LDI R1,0x00 ; video.c:189      LDI R1,0
.org 0x62B6
    STXI [RP3+4],R0 ; video.c:190      STXI [RP3+4],R0
.org 0x62B9
    LDXI R0,[RP3+4] ; video.c:192      LDXI R0,[RP3+4]
.org 0x62BC
    LDI R1,0x00 ; video.c:193      LDI R1,0
.org 0x62BF
    LDI16 RP1,0x0004 ; video.c:194      LDI16 RP1,0x0004
.org 0x62C3
    CMP16 RP0,RP1 ; video.c:195      CMP16 RP0,RP1
.org 0x62C5
    BLT +3 ; video.c:196      BLT +3
.org 0x62C7
    JMP 0x6349 ; video.c:197      JMP L_36
.org 0x62CA
    LDI16 RP0,0x0000 ; video.c:198      LDI16 RP0,0x0000
.org 0x62CE
    LDI R1,0x00 ; video.c:199      LDI R1,0
.org 0x62D1
    STXI [RP3+6],R0 ; video.c:200      STXI [RP3+6],R0
.org 0x62D4
    LDXI R0,[RP3+5] ; video.c:201      LDXI R0,[RP3+5]
.org 0x62D7
    LDI R1,0x00 ; video.c:202      LDI R1,0
.org 0x62DA
    ANDI R0,0x80 ; video.c:203      ANDI R0,128
.org 0x62DD
    LDI R1,0x00 ; video.c:204      LDI R1,0
.org 0x62E0
    OR R0,R1 ; video.c:205      OR R0,R1
.org 0x62E2
    BEQ +10 ; video.c:206      BEQ L_38
.org 0x62E4
    LDI16 RP0,0x00F0 ; video.c:208      LDI16 RP0,0x00F0
.org 0x62E8
    LDI R1,0x00 ; video.c:209      LDI R1,0
.org 0x62EB
    STXI [RP3+6],R0 ; video.c:210      STXI [RP3+6],R0
.org 0x62EE
    LDXI R0,[RP3+5] ; video.c:212      LDXI R0,[RP3+5]
.org 0x62F1
    LDI R1,0x00 ; video.c:213      LDI R1,0
.org 0x62F4
    ANDI R0,0x40 ; video.c:214      ANDI R0,64
.org 0x62F7
    LDI R1,0x00 ; video.c:215      LDI R1,0
.org 0x62FA
    OR R0,R1 ; video.c:216      OR R0,R1
.org 0x62FC
    BEQ +15 ; video.c:217      BEQ L_40
.org 0x62FE
    LDXI R0,[RP3+6] ; video.c:219      LDXI R0,[RP3+6]
.org 0x6301
    LDI R1,0x00 ; video.c:220      LDI R1,0
.org 0x6304
    ORI R0,0x0F ; video.c:221      ORI R0,15
.org 0x6307
    LDI R1,0x00 ; video.c:222      LDI R1,0
.org 0x630A
    STXI [RP3+6],R0 ; video.c:223      STXI [RP3+6],R0
.org 0x630D
    LDI16 RP0,0xF106 ; video.c:225      LDI16 RP0,0xF106
.org 0x6311
    PUSH16 RP0 ; video.c:226      PUSH16 RP0
.org 0x6313
    LDXI R0,[RP3+6] ; video.c:227      LDXI R0,[RP3+6]
.org 0x6316
    LDI R1,0x00 ; video.c:228      LDI R1,0
.org 0x6319
    LDI R1,0x00 ; video.c:229      LDI R1,0
.org 0x631C
    POP16 RP1 ; video.c:230      POP16 RP1
.org 0x631E
    STX [RP1],R0 ; video.c:231      STX [RP1],R0
.org 0x6320
    LDXI R0,[RP3+5] ; video.c:232      LDXI R0,[RP3+5]
.org 0x6323
    LDI R1,0x00 ; video.c:233      LDI R1,0
.org 0x6326
    SHL R0 ; video.c:234      SHL R0
.org 0x6328
    RCL R1 ; video.c:235      RCL R1
.org 0x632A
    SHL R0 ; video.c:236      SHL R0
.org 0x632C
    RCL R1 ; video.c:237      RCL R1
.org 0x632E
    LDI R1,0x00 ; video.c:238      LDI R1,0
.org 0x6331
    STXI [RP3+5],R0 ; video.c:239      STXI [RP3+5],R0
.org 0x6334
    LDXI R0,[RP3+4] ; video.c:242      LDXI R0,[RP3+4]
.org 0x6337
    LDI R1,0x00 ; video.c:243      LDI R1,0
.org 0x633A
    MOV16 RP2,RP0 ; video.c:244      MOV16 RP2,RP0
.org 0x633C
    INC16 RP0 ; video.c:245      INC16 RP0
.org 0x633E
    LDI R1,0x00 ; video.c:246      LDI R1,0
.org 0x6341
    STXI [RP3+4],R0 ; video.c:247      STXI [RP3+4],R0
.org 0x6344
    MOV16 RP0,RP2 ; video.c:248      MOV16 RP0,RP2
.org 0x6346
    JMP 0x62B9 ; video.c:249      JMP L_34
.org 0x6349
    LDXI R0,[RP3+3] ; video.c:254      LDXI R0,[RP3+3]
.org 0x634C
    LDI R1,0x00 ; video.c:255      LDI R1,0
.org 0x634F
    MOV16 RP2,RP0 ; video.c:256      MOV16 RP2,RP0
.org 0x6351
    INC16 RP0 ; video.c:257      INC16 RP0
.org 0x6353
    LDI R1,0x00 ; video.c:258      LDI R1,0
.org 0x6356
    STXI [RP3+3],R0 ; video.c:259      STXI [RP3+3],R0
.org 0x6359
    MOV16 RP0,RP2 ; video.c:260      MOV16 RP0,RP2
.org 0x635B
    JMP 0x625B ; video.c:261      JMP L_27
.org 0x635E
    LDXI R0,[RP3+2] ; video.c:266      LDXI R0,[RP3+2]
.org 0x6361
    LDI R1,0x00 ; video.c:267      LDI R1,0
.org 0x6364
    MOV16 RP2,RP0 ; video.c:268      MOV16 RP2,RP0
.org 0x6366
    INC16 RP0 ; video.c:269      INC16 RP0
.org 0x6368
    LDI R1,0x00 ; video.c:270      LDI R1,0
.org 0x636B
    STXI [RP3+2],R0 ; video.c:271      STXI [RP3+2],R0
.org 0x636E
    MOV16 RP0,RP2 ; video.c:272      MOV16 RP0,RP2
.org 0x6370
    JMP 0x6240 ; video.c:273      JMP L_22
.org 0x6373
    CALL 0x2E12 ; video.c:276      CALL c_6C616E6473636170655F696E6974
.org 0x6376
    CALL 0x654A ; video.c:277      CALL c_636C6561725F73707269746573
.org 0x6379
    LDI16 RP0,0x0000 ; video.c:279      LDI16 RP0,0
.org 0x637D
    LDI16 RP1,0x0027 ; video.c:281      LDI16 RP1,39
.org 0x6381
    ADD16 RP3,RP1 ; video.c:282      ADD16 RP3,RP1
.org 0x6383
    RET ; video.c:283      RET
.org 0x6384
    LDI16 RP1,0x0008 ; video.c:287      LDI16 RP1,8
.org 0x6388
    SUB16 RP3,RP1 ; video.c:288      SUB16 RP3,RP1
.org 0x638A
    LDI16 RP1,0xA000 ; video.c:289      LDI16 RP1,0xA000
.org 0x638E
    CMP16 RP3,RP1 ; video.c:290      CMP16 RP3,RP1
.org 0x6390
    BHS +3 ; video.c:291      BHS +3
.org 0x6392
    JMP 0x674C ; video.c:292      JMP __frame_fault
.org 0x6395
    LDS16 RP0,[SP+2] ; video.c:293      LDS16 RP0,[SP+2]
.org 0x6398
    STXI16 [RP3+0],RP0 ; video.c:294      STXI16 [RP3+0],RP0
.org 0x639B
    LDI16 RP0,0xF104 ; video.c:297      LDI16 RP0,0xF104
.org 0x639F
    PUSH16 RP0 ; video.c:298      PUSH16 RP0
.org 0x63A1
    LDXI16 RP0,[RP3+0] ; video.c:299      LDXI16 RP0,[RP3+0]
.org 0x63A4
    LDI R1,0x00 ; video.c:300      LDI R1,0
.org 0x63A7
    LDI R1,0x00 ; video.c:301      LDI R1,0
.org 0x63AA
    POP16 RP1 ; video.c:302      POP16 RP1
.org 0x63AC
    STX [RP1],R0 ; video.c:303      STX [RP1],R0
.org 0x63AE
    LDI16 RP0,0xF105 ; video.c:304      LDI16 RP0,0xF105
.org 0x63B2
    PUSH16 RP0 ; video.c:305      PUSH16 RP0
.org 0x63B4
    LDXI16 RP0,[RP3+0] ; video.c:306      LDXI16 RP0,[RP3+0]
.org 0x63B7
    MOV R0,R1 ; video.c:307      MOV R0,R1
.org 0x63B9
    LDI R1,0x00 ; video.c:308      LDI R1,0
.org 0x63BC
    LDI R1,0x00 ; video.c:309      LDI R1,0
.org 0x63BF
    LDI R1,0x00 ; video.c:310      LDI R1,0
.org 0x63C2
    POP16 RP1 ; video.c:311      POP16 RP1
.org 0x63C4
    STX [RP1],R0 ; video.c:312      STX [RP1],R0
.org 0x63C6
    LDI16 RP0,0x0000 ; video.c:314      LDI16 RP0,0
.org 0x63CA
    LDI16 RP1,0x0008 ; video.c:316      LDI16 RP1,8
.org 0x63CE
    ADD16 RP3,RP1 ; video.c:317      ADD16 RP3,RP1
.org 0x63D0
    RET ; video.c:318      RET
.org 0x63D1
    LDI16 RP1,0x0008 ; video.c:322      LDI16 RP1,8
.org 0x63D5
    SUB16 RP3,RP1 ; video.c:323      SUB16 RP3,RP1
.org 0x63D7
    LDI16 RP1,0xA000 ; video.c:324      LDI16 RP1,0xA000
.org 0x63DB
    CMP16 RP3,RP1 ; video.c:325      CMP16 RP3,RP1
.org 0x63DD
    BHS +3 ; video.c:326      BHS +3
.org 0x63DF
    JMP 0x674C ; video.c:327      JMP __frame_fault
.org 0x63E2
    LDS16 RP0,[SP+6] ; video.c:328      LDS16 RP0,[SP+6]
.org 0x63E5
    STXI [RP3+0],R0 ; video.c:329      STXI [RP3+0],R0
.org 0x63E8
    LDS16 RP0,[SP+4] ; video.c:330      LDS16 RP0,[SP+4]
.org 0x63EB
    STXI [RP3+1],R0 ; video.c:331      STXI [RP3+1],R0
.org 0x63EE
    LDS16 RP0,[SP+2] ; video.c:332      LDS16 RP0,[SP+2]
.org 0x63F1
    STXI [RP3+2],R0 ; video.c:333      STXI [RP3+2],R0
.org 0x63F4
    LDI16 RP0,0xD600 ; video.c:336      LDI16 RP0,0xD600
.org 0x63F8
    PUSH16 RP0 ; video.c:337      PUSH16 RP0
.org 0x63FA
    LDXI R0,[RP3+1] ; video.c:338      LDXI R0,[RP3+1]
.org 0x63FD
    LDI R1,0x00 ; video.c:339      LDI R1,0
.org 0x6400
    LDI R2,0x07 ; video.c:340      LDI R2,7
.org 0x6403
    SHL R0 ; video.c:342      SHL R0
.org 0x6405
    RCL R1 ; video.c:343      RCL R1
.org 0x6407
    DEC R2 ; video.c:344      DEC R2
.org 0x6409
    BNE -8 ; video.c:345      BNE L_48
.org 0x640B
    MOV16 RP1,RP0 ; video.c:346      MOV16 RP1,RP0
.org 0x640D
    POP16 RP0 ; video.c:347      POP16 RP0
.org 0x640F
    ADD16 RP0,RP1 ; video.c:348      ADD16 RP0,RP1
.org 0x6411
    PUSH16 RP0 ; video.c:349      PUSH16 RP0
.org 0x6413
    LDXI R0,[RP3+0] ; video.c:350      LDXI R0,[RP3+0]
.org 0x6416
    LDI R1,0x00 ; video.c:351      LDI R1,0
.org 0x6419
    SHL R0 ; video.c:352      SHL R0
.org 0x641B
    RCL R1 ; video.c:353      RCL R1
.org 0x641D
    MOV16 RP1,RP0 ; video.c:354      MOV16 RP1,RP0
.org 0x641F
    POP16 RP0 ; video.c:355      POP16 RP0
.org 0x6421
    ADD16 RP0,RP1 ; video.c:356      ADD16 RP0,RP1
.org 0x6423
    PUSH16 RP0 ; video.c:357      PUSH16 RP0
.org 0x6425
    CALL 0x6384 ; video.c:358      CALL c_61646472657373
.org 0x6428
    ADJSP +2 ; video.c:359      ADJSP +2
.org 0x642A
    LDXI R0,[RP3+2] ; video.c:360      LDXI R0,[RP3+2]
.org 0x642D
    LDI R1,0x00 ; video.c:361      LDI R1,0
.org 0x6430
    LDI R1,0x00 ; video.c:362      LDI R1,0
.org 0x6433
    PUSH16 RP0 ; video.c:363      PUSH16 RP0
.org 0x6435
    CALL 0x6637 ; video.c:364      CALL c_74696C65
.org 0x6438
    ADJSP +2 ; video.c:365      ADJSP +2
.org 0x643A
    LDI16 RP0,0x0000 ; video.c:367      LDI16 RP0,0
.org 0x643E
    LDI16 RP1,0x0008 ; video.c:369      LDI16 RP1,8
.org 0x6442
    ADD16 RP3,RP1 ; video.c:370      ADD16 RP3,RP1
.org 0x6444
    RET ; video.c:371      RET
.org 0x6445
    LDI16 RP1,0x0008 ; video.c:375      LDI16 RP1,8
.org 0x6449
    SUB16 RP3,RP1 ; video.c:376      SUB16 RP3,RP1
.org 0x644B
    LDI16 RP1,0xA000 ; video.c:377      LDI16 RP1,0xA000
.org 0x644F
    CMP16 RP3,RP1 ; video.c:378      CMP16 RP3,RP1
.org 0x6451
    BHS +3 ; video.c:379      BHS +3
.org 0x6453
    JMP 0x674C ; video.c:380      JMP __frame_fault
.org 0x6456
    LDS16 RP0,[SP+12] ; video.c:381      LDS16 RP0,[SP+12]
.org 0x6459
    STXI [RP3+0],R0 ; video.c:382      STXI [RP3+0],R0
.org 0x645C
    LDS16 RP0,[SP+10] ; video.c:383      LDS16 RP0,[SP+10]
.org 0x645F
    STXI16 [RP3+1],RP0 ; video.c:384      STXI16 [RP3+1],RP0
.org 0x6462
    LDS16 RP0,[SP+8] ; video.c:385      LDS16 RP0,[SP+8]
.org 0x6465
    STXI16 [RP3+3],RP0 ; video.c:386      STXI16 [RP3+3],RP0
.org 0x6468
    LDS16 RP0,[SP+6] ; video.c:387      LDS16 RP0,[SP+6]
.org 0x646B
    STXI [RP3+5],R0 ; video.c:388      STXI [RP3+5],R0
.org 0x646E
    LDS16 RP0,[SP+4] ; video.c:389      LDS16 RP0,[SP+4]
.org 0x6471
    STXI [RP3+6],R0 ; video.c:390      STXI [RP3+6],R0
.org 0x6474
    LDS16 RP0,[SP+2] ; video.c:391      LDS16 RP0,[SP+2]
.org 0x6477
    STXI [RP3+7],R0 ; video.c:392      STXI [RP3+7],R0
.org 0x647A
    LDI16 RP0,0xF600 ; video.c:395      LDI16 RP0,0xF600
.org 0x647E
    PUSH16 RP0 ; video.c:396      PUSH16 RP0
.org 0x6480
    LDXI R0,[RP3+0] ; video.c:397      LDXI R0,[RP3+0]
.org 0x6483
    LDI R1,0x00 ; video.c:398      LDI R1,0
.org 0x6486
    SHL R0 ; video.c:399      SHL R0
.org 0x6488
    RCL R1 ; video.c:400      RCL R1
.org 0x648A
    SHL R0 ; video.c:401      SHL R0
.org 0x648C
    RCL R1 ; video.c:402      RCL R1
.org 0x648E
    SHL R0 ; video.c:403      SHL R0
.org 0x6490
    RCL R1 ; video.c:404      RCL R1
.org 0x6492
    MOV16 RP1,RP0 ; video.c:405      MOV16 RP1,RP0
.org 0x6494
    POP16 RP0 ; video.c:406      POP16 RP0
.org 0x6496
    ADD16 RP0,RP1 ; video.c:407      ADD16 RP0,RP1
.org 0x6498
    PUSH16 RP0 ; video.c:408      PUSH16 RP0
.org 0x649A
    CALL 0x6384 ; video.c:409      CALL c_61646472657373
.org 0x649D
    ADJSP +2 ; video.c:410      ADJSP +2
.org 0x649F
    LDI16 RP0,0xF106 ; video.c:412      LDI16 RP0,0xF106
.org 0x64A3
    PUSH16 RP0 ; video.c:413      PUSH16 RP0
.org 0x64A5
    LDXI16 RP0,[RP3+1] ; video.c:414      LDXI16 RP0,[RP3+1]
.org 0x64A8
    LDI R1,0x00 ; video.c:415      LDI R1,0
.org 0x64AB
    LDI R1,0x00 ; video.c:416      LDI R1,0
.org 0x64AE
    POP16 RP1 ; video.c:417      POP16 RP1
.org 0x64B0
    STX [RP1],R0 ; video.c:418      STX [RP1],R0
.org 0x64B2
    LDI16 RP0,0xF106 ; video.c:419      LDI16 RP0,0xF106
.org 0x64B6
    PUSH16 RP0 ; video.c:420      PUSH16 RP0
.org 0x64B8
    LDXI16 RP0,[RP3+1] ; video.c:421      LDXI16 RP0,[RP3+1]
.org 0x64BB
    MOV R0,R1 ; video.c:422      MOV R0,R1
.org 0x64BD
    LDI R1,0x00 ; video.c:423      LDI R1,0
.org 0x64C0
    LDI R1,0x00 ; video.c:424      LDI R1,0
.org 0x64C3
    LDI R1,0x00 ; video.c:425      LDI R1,0
.org 0x64C6
    POP16 RP1 ; video.c:426      POP16 RP1
.org 0x64C8
    STX [RP1],R0 ; video.c:427      STX [RP1],R0
.org 0x64CA
    LDI16 RP0,0xF106 ; video.c:429      LDI16 RP0,0xF106
.org 0x64CE
    PUSH16 RP0 ; video.c:430      PUSH16 RP0
.org 0x64D0
    LDXI16 RP0,[RP3+3] ; video.c:431      LDXI16 RP0,[RP3+3]
.org 0x64D3
    LDI R1,0x00 ; video.c:432      LDI R1,0
.org 0x64D6
    LDI R1,0x00 ; video.c:433      LDI R1,0
.org 0x64D9
    POP16 RP1 ; video.c:434      POP16 RP1
.org 0x64DB
    STX [RP1],R0 ; video.c:435      STX [RP1],R0
.org 0x64DD
    LDI16 RP0,0xF106 ; video.c:436      LDI16 RP0,0xF106
.org 0x64E1
    PUSH16 RP0 ; video.c:437      PUSH16 RP0
.org 0x64E3
    LDXI16 RP0,[RP3+3] ; video.c:438      LDXI16 RP0,[RP3+3]
.org 0x64E6
    MOV R0,R1 ; video.c:439      MOV R0,R1
.org 0x64E8
    LDI R1,0x00 ; video.c:440      LDI R1,0
.org 0x64EB
    LDI R1,0x00 ; video.c:441      LDI R1,0
.org 0x64EE
    LDI R1,0x00 ; video.c:442      LDI R1,0
.org 0x64F1
    POP16 RP1 ; video.c:443      POP16 RP1
.org 0x64F3
    STX [RP1],R0 ; video.c:444      STX [RP1],R0
.org 0x64F5
    LDI16 RP0,0xF106 ; video.c:446      LDI16 RP0,0xF106
.org 0x64F9
    PUSH16 RP0 ; video.c:447      PUSH16 RP0
.org 0x64FB
    LDXI R0,[RP3+5] ; video.c:448      LDXI R0,[RP3+5]
.org 0x64FE
    LDI R1,0x00 ; video.c:449      LDI R1,0
.org 0x6501
    LDI R1,0x00 ; video.c:450      LDI R1,0
.org 0x6504
    POP16 RP1 ; video.c:451      POP16 RP1
.org 0x6506
    STX [RP1],R0 ; video.c:452      STX [RP1],R0
.org 0x6508
    LDI16 RP0,0xF106 ; video.c:453      LDI16 RP0,0xF106
.org 0x650C
    PUSH16 RP0 ; video.c:454      PUSH16 RP0
.org 0x650E
    LDXI R0,[RP3+7] ; video.c:455      LDXI R0,[RP3+7]
.org 0x6511
    LDI R1,0x00 ; video.c:456      LDI R1,0
.org 0x6514
    LDI R1,0x00 ; video.c:457      LDI R1,0
.org 0x6517
    POP16 RP1 ; video.c:458      POP16 RP1
.org 0x6519
    STX [RP1],R0 ; video.c:459      STX [RP1],R0
.org 0x651B
    LDI16 RP0,0xF106 ; video.c:460      LDI16 RP0,0xF106
.org 0x651F
    PUSH16 RP0 ; video.c:461      PUSH16 RP0
.org 0x6521
    LDXI R0,[RP3+6] ; video.c:462      LDXI R0,[RP3+6]
.org 0x6524
    LDI R1,0x00 ; video.c:463      LDI R1,0
.org 0x6527
    LDI R1,0x00 ; video.c:464      LDI R1,0
.org 0x652A
    POP16 RP1 ; video.c:465      POP16 RP1
.org 0x652C
    STX [RP1],R0 ; video.c:466      STX [RP1],R0
.org 0x652E
    LDI16 RP0,0xF106 ; video.c:467      LDI16 RP0,0xF106
.org 0x6532
    PUSH16 RP0 ; video.c:468      PUSH16 RP0
.org 0x6534
    LDI16 RP0,0x0000 ; video.c:469      LDI16 RP0,0x0000
.org 0x6538
    LDI R1,0x00 ; video.c:470      LDI R1,0
.org 0x653B
    POP16 RP1 ; video.c:471      POP16 RP1
.org 0x653D
    STX [RP1],R0 ; video.c:472      STX [RP1],R0
.org 0x653F
    LDI16 RP0,0x0000 ; video.c:474      LDI16 RP0,0
.org 0x6543
    LDI16 RP1,0x0008 ; video.c:476      LDI16 RP1,8
.org 0x6547
    ADD16 RP3,RP1 ; video.c:477      ADD16 RP3,RP1
.org 0x6549
    RET ; video.c:478      RET
.org 0x654A
    LDI16 RP1,0x0008 ; video.c:482      LDI16 RP1,8
.org 0x654E
    SUB16 RP3,RP1 ; video.c:483      SUB16 RP3,RP1
.org 0x6550
    LDI16 RP1,0xA000 ; video.c:484      LDI16 RP1,0xA000
.org 0x6554
    CMP16 RP3,RP1 ; video.c:485      CMP16 RP3,RP1
.org 0x6556
    BHS +3 ; video.c:486      BHS +3
.org 0x6558
    JMP 0x674C ; video.c:487      JMP __frame_fault
.org 0x655B
    LDI16 RP0,0xF600 ; video.c:491      LDI16 RP0,0xF600
.org 0x655F
    PUSH16 RP0 ; video.c:492      PUSH16 RP0
.org 0x6561
    CALL 0x6384 ; video.c:493      CALL c_61646472657373
.org 0x6564
    ADJSP +2 ; video.c:494      ADJSP +2
.org 0x6566
    LDI16 RP0,0x0000 ; video.c:496      LDI16 RP0,0x0000
.org 0x656A
    STXI16 [RP3+0],RP0 ; video.c:497      STXI16 [RP3+0],RP0
.org 0x656D
    LDXI16 RP0,[RP3+0] ; video.c:499      LDXI16 RP0,[RP3+0]
.org 0x6570
    LDI16 RP1,0x0200 ; video.c:500      LDI16 RP1,0x0200
.org 0x6574
    CMP16 RP0,RP1 ; video.c:501      CMP16 RP0,RP1
.org 0x6576
    BHS +27 ; video.c:502      BHS L_59
.org 0x6578
    LDI16 RP0,0xF106 ; video.c:504      LDI16 RP0,0xF106
.org 0x657C
    PUSH16 RP0 ; video.c:505      PUSH16 RP0
.org 0x657E
    LDI16 RP0,0x0000 ; video.c:506      LDI16 RP0,0x0000
.org 0x6582
    LDI R1,0x00 ; video.c:507      LDI R1,0
.org 0x6585
    POP16 RP1 ; video.c:508      POP16 RP1
.org 0x6587
    STX [RP1],R0 ; video.c:509      STX [RP1],R0
.org 0x6589
    LDXI16 RP0,[RP3+0] ; video.c:511      LDXI16 RP0,[RP3+0]
.org 0x658C
    INC16 RP0 ; video.c:512      INC16 RP0
.org 0x658E
    STXI16 [RP3+0],RP0 ; video.c:513      STXI16 [RP3+0],RP0
.org 0x6591
    JR -38 ; video.c:514      JR L_57
.org 0x6593
    LDI16 RP0,0x0000 ; video.c:518      LDI16 RP0,0
.org 0x6597
    LDI16 RP1,0x0008 ; video.c:520      LDI16 RP1,8
.org 0x659B
    ADD16 RP3,RP1 ; video.c:521      ADD16 RP3,RP1
.org 0x659D
    RET ; video.c:522      RET
.org 0x659E
    LDI16 RP1,0x0008 ; video.c:526      LDI16 RP1,8
.org 0x65A2
    SUB16 RP3,RP1 ; video.c:527      SUB16 RP3,RP1
.org 0x65A4
    LDI16 RP1,0xA000 ; video.c:528      LDI16 RP1,0xA000
.org 0x65A8
    CMP16 RP3,RP1 ; video.c:529      CMP16 RP3,RP1
.org 0x65AA
    BHS +3 ; video.c:530      BHS +3
.org 0x65AC
    JMP 0x674C ; video.c:531      JMP __frame_fault
.org 0x65AF
    LDS16 RP0,[SP+6] ; video.c:532      LDS16 RP0,[SP+6]
.org 0x65B2
    STXI [RP3+0],R0 ; video.c:533      STXI [RP3+0],R0
.org 0x65B5
    LDS16 RP0,[SP+4] ; video.c:534      LDS16 RP0,[SP+4]
.org 0x65B8
    STXI [RP3+1],R0 ; video.c:535      STXI [RP3+1],R0
.org 0x65BB
    LDS16 RP0,[SP+2] ; video.c:536      LDS16 RP0,[SP+2]
.org 0x65BE
    STXI16 [RP3+2],RP0 ; video.c:537      STXI16 [RP3+2],RP0
.org 0x65C1
    LDI16 RP0,0xD600 ; video.c:540      LDI16 RP0,0xD600
.org 0x65C5
    PUSH16 RP0 ; video.c:541      PUSH16 RP0
.org 0x65C7
    LDXI R0,[RP3+1] ; video.c:542      LDXI R0,[RP3+1]
.org 0x65CA
    LDI R1,0x00 ; video.c:543      LDI R1,0
.org 0x65CD
    LDI R2,0x07 ; video.c:544      LDI R2,7
.org 0x65D0
    SHL R0 ; video.c:546      SHL R0
.org 0x65D2
    RCL R1 ; video.c:547      RCL R1
.org 0x65D4
    DEC R2 ; video.c:548      DEC R2
.org 0x65D6
    BNE -8 ; video.c:549      BNE L_63
.org 0x65D8
    MOV16 RP1,RP0 ; video.c:550      MOV16 RP1,RP0
.org 0x65DA
    POP16 RP0 ; video.c:551      POP16 RP0
.org 0x65DC
    ADD16 RP0,RP1 ; video.c:552      ADD16 RP0,RP1
.org 0x65DE
    PUSH16 RP0 ; video.c:553      PUSH16 RP0
.org 0x65E0
    LDXI R0,[RP3+0] ; video.c:554      LDXI R0,[RP3+0]
.org 0x65E3
    LDI R1,0x00 ; video.c:555      LDI R1,0
.org 0x65E6
    SHL R0 ; video.c:556      SHL R0
.org 0x65E8
    RCL R1 ; video.c:557      RCL R1
.org 0x65EA
    MOV16 RP1,RP0 ; video.c:558      MOV16 RP1,RP0
.org 0x65EC
    POP16 RP0 ; video.c:559      POP16 RP0
.org 0x65EE
    ADD16 RP0,RP1 ; video.c:560      ADD16 RP0,RP1
.org 0x65F0
    PUSH16 RP0 ; video.c:561      PUSH16 RP0
.org 0x65F2
    CALL 0x6384 ; video.c:562      CALL c_61646472657373
.org 0x65F5
    ADJSP +2 ; video.c:563      ADJSP +2
.org 0x65F7
    LDXI16 RP0,[RP3+2] ; video.c:566      LDXI16 RP0,[RP3+2]
.org 0x65FA
    LDX R0,[RP0] ; video.c:567      LDX R0,[RP0]
.org 0x65FC
    LDI R1,0x00 ; video.c:568      LDI R1,0
.org 0x65FF
    OR R0,R1 ; video.c:569      OR R0,R1
.org 0x6601
    BEQ +41 ; video.c:570      BEQ L_67
.org 0x6603
    LDXI16 RP0,[RP3+2] ; video.c:572      LDXI16 RP0,[RP3+2]
.org 0x6606
    LDX R0,[RP0] ; video.c:573      LDX R0,[RP0]
.org 0x6608
    LDI R1,0x00 ; video.c:574      LDI R1,0
.org 0x660B
    LDI R1,0x00 ; video.c:575      LDI R1,0
.org 0x660E
    LDI R1,0x00 ; video.c:576      LDI R1,0
.org 0x6611
    PUSH16 RP0 ; video.c:577      PUSH16 RP0
.org 0x6613
    CALL 0x667D ; video.c:578      CALL c_676C797068
.org 0x6616
    ADJSP +2 ; video.c:579      ADJSP +2
.org 0x6618
    LDI R1,0x00 ; video.c:580      LDI R1,0
.org 0x661B
    PUSH16 RP0 ; video.c:581      PUSH16 RP0
.org 0x661D
    CALL 0x6637 ; video.c:582      CALL c_74696C65
.org 0x6620
    ADJSP +2 ; video.c:583      ADJSP +2
.org 0x6622
    LDXI16 RP0,[RP3+2] ; video.c:584      LDXI16 RP0,[RP3+2]
.org 0x6625
    INC16 RP0 ; video.c:585      INC16 RP0
.org 0x6627
    STXI16 [RP3+2],RP0 ; video.c:586      STXI16 [RP3+2],RP0
.org 0x662A
    JR -53 ; video.c:589      JR L_65
.org 0x662C
    LDI16 RP0,0x0000 ; video.c:593      LDI16 RP0,0
.org 0x6630
    LDI16 RP1,0x0008 ; video.c:595      LDI16 RP1,8
.org 0x6634
    ADD16 RP3,RP1 ; video.c:596      ADD16 RP3,RP1
.org 0x6636
    RET ; video.c:597      RET
.org 0x6637
    LDI16 RP1,0x0008 ; video.c:601      LDI16 RP1,8
.org 0x663B
    SUB16 RP3,RP1 ; video.c:602      SUB16 RP3,RP1
.org 0x663D
    LDI16 RP1,0xA000 ; video.c:603      LDI16 RP1,0xA000
.org 0x6641
    CMP16 RP3,RP1 ; video.c:604      CMP16 RP3,RP1
.org 0x6643
    BHS +3 ; video.c:605      BHS +3
.org 0x6645
    JMP 0x674C ; video.c:606      JMP __frame_fault
.org 0x6648
    LDS16 RP0,[SP+2] ; video.c:607      LDS16 RP0,[SP+2]
.org 0x664B
    STXI [RP3+0],R0 ; video.c:608      STXI [RP3+0],R0
.org 0x664E
    LDI16 RP0,0xF106 ; video.c:610      LDI16 RP0,0xF106
.org 0x6652
    PUSH16 RP0 ; video.c:611      PUSH16 RP0
.org 0x6654
    LDXI R0,[RP3+0] ; video.c:612      LDXI R0,[RP3+0]
.org 0x6657
    LDI R1,0x00 ; video.c:613      LDI R1,0
.org 0x665A
    LDI R1,0x00 ; video.c:614      LDI R1,0
.org 0x665D
    POP16 RP1 ; video.c:615      POP16 RP1
.org 0x665F
    STX [RP1],R0 ; video.c:616      STX [RP1],R0
.org 0x6661
    LDI16 RP0,0xF106 ; video.c:617      LDI16 RP0,0xF106
.org 0x6665
    PUSH16 RP0 ; video.c:618      PUSH16 RP0
.org 0x6667
    LDI16 RP0,0x0000 ; video.c:619      LDI16 RP0,0x0000
.org 0x666B
    LDI R1,0x00 ; video.c:620      LDI R1,0
.org 0x666E
    POP16 RP1 ; video.c:621      POP16 RP1
.org 0x6670
    STX [RP1],R0 ; video.c:622      STX [RP1],R0
.org 0x6672
    LDI16 RP0,0x0000 ; video.c:624      LDI16 RP0,0
.org 0x6676
    LDI16 RP1,0x0008 ; video.c:626      LDI16 RP1,8
.org 0x667A
    ADD16 RP3,RP1 ; video.c:627      ADD16 RP3,RP1
.org 0x667C
    RET ; video.c:628      RET
.org 0x667D
    LDI16 RP1,0x0008 ; video.c:632      LDI16 RP1,8
.org 0x6681
    SUB16 RP3,RP1 ; video.c:633      SUB16 RP3,RP1
.org 0x6683
    LDI16 RP1,0xA000 ; video.c:634      LDI16 RP1,0xA000
.org 0x6687
    CMP16 RP3,RP1 ; video.c:635      CMP16 RP3,RP1
.org 0x6689
    BHS +3 ; video.c:636      BHS +3
.org 0x668B
    JMP 0x674C ; video.c:637      JMP __frame_fault
.org 0x668E
    LDS16 RP0,[SP+2] ; video.c:638      LDS16 RP0,[SP+2]
.org 0x6691
    STXI [RP3+0],R0 ; video.c:639      STXI [RP3+0],R0
.org 0x6694
    LDXI R0,[RP3+0] ; video.c:642      LDXI R0,[RP3+0]
.org 0x6697
    LDI R1,0x00 ; video.c:643      LDI R1,0
.org 0x669A
    LDI16 RP1,0x0041 ; video.c:644      LDI16 RP1,0x0041
.org 0x669E
    CMP16 RP0,RP1 ; video.c:645      CMP16 RP0,RP1
.org 0x66A0
    BLT +34 ; video.c:646      BLT L_77
.org 0x66A2
    LDXI R0,[RP3+0] ; video.c:648      LDXI R0,[RP3+0]
.org 0x66A5
    LDI R1,0x00 ; video.c:649      LDI R1,0
.org 0x66A8
    LDI16 RP1,0x005A ; video.c:650      LDI16 RP1,0x005A
.org 0x66AC
    CMP16 RP0,RP1 ; video.c:651      CMP16 RP0,RP1
.org 0x66AE
    LDI16 RP0,0x0001 ; video.c:652      LDI16 RP0,1
.org 0x66B2
    BLE +4 ; video.c:653      BLE +4
.org 0x66B4
    LDI16 RP0,0x0000 ; video.c:654      LDI16 RP0,0
.org 0x66B8
    OR R0,R1 ; video.c:655      OR R0,R1
.org 0x66BA
    LDI16 RP0,0x0000 ; video.c:656      LDI16 RP0,0
.org 0x66BE
    BEQ +2 ; video.c:657      BEQ +2
.org 0x66C0
    INC16 RP0 ; video.c:658      INC16 RP0
.org 0x66C2
    JR +4 ; video.c:659      JR L_78
.org 0x66C4
    LDI16 RP0,0x0000 ; video.c:661      LDI16 RP0,0
.org 0x66C8
    OR R0,R1 ; video.c:663      OR R0,R1
.org 0x66CA
    BEQ +26 ; video.c:664      BEQ L_75
.org 0x66CC
    LDI16 RP0,0x0020 ; video.c:666      LDI16 RP0,0x0020
.org 0x66D0
    LDXI R2,[RP3+0] ; video.c:667      LDXI R2,[RP3+0]
.org 0x66D3
    LDI R3,0x00 ; video.c:668      LDI R3,0
.org 0x66D6
    ADD16 RP0,RP1 ; video.c:669      ADD16 RP0,RP1
.org 0x66D8
    LDI16 RP1,0x0041 ; video.c:670      LDI16 RP1,0x0041
.org 0x66DC
    SUB16 RP0,RP1 ; video.c:671      SUB16 RP0,RP1
.org 0x66DE
    LDI R1,0x00 ; video.c:672      LDI R1,0
.org 0x66E1
    LDI R1,0x00 ; video.c:673      LDI R1,0
.org 0x66E4
    JR +95 ; video.c:674      JR L_72
.org 0x66E6
    LDXI R0,[RP3+0] ; video.c:677      LDXI R0,[RP3+0]
.org 0x66E9
    LDI R1,0x00 ; video.c:678      LDI R1,0
.org 0x66EC
    LDI16 RP1,0x0030 ; video.c:679      LDI16 RP1,0x0030
.org 0x66F0
    CMP16 RP0,RP1 ; video.c:680      CMP16 RP0,RP1
.org 0x66F2
    BLT +34 ; video.c:681      BLT L_81
.org 0x66F4
    LDXI R0,[RP3+0] ; video.c:683      LDXI R0,[RP3+0]
.org 0x66F7
    LDI R1,0x00 ; video.c:684      LDI R1,0
.org 0x66FA
    LDI16 RP1,0x0039 ; video.c:685      LDI16 RP1,0x0039
.org 0x66FE
    CMP16 RP0,RP1 ; video.c:686      CMP16 RP0,RP1
.org 0x6700
    LDI16 RP0,0x0001 ; video.c:687      LDI16 RP0,1
.org 0x6704
    BLE +4 ; video.c:688      BLE +4
.org 0x6706
    LDI16 RP0,0x0000 ; video.c:689      LDI16 RP0,0
.org 0x670A
    OR R0,R1 ; video.c:690      OR R0,R1
.org 0x670C
    LDI16 RP0,0x0000 ; video.c:691      LDI16 RP0,0
.org 0x6710
    BEQ +2 ; video.c:692      BEQ +2
.org 0x6712
    INC16 RP0 ; video.c:693      INC16 RP0
.org 0x6714
    JR +4 ; video.c:694      JR L_82
.org 0x6716
    LDI16 RP0,0x0000 ; video.c:696      LDI16 RP0,0
.org 0x671A
    OR R0,R1 ; video.c:698      OR R0,R1
.org 0x671C
    BEQ +26 ; video.c:699      BEQ L_79
.org 0x671E
    LDI16 RP0,0x003A ; video.c:701      LDI16 RP0,0x003A
.org 0x6722
    LDXI R2,[RP3+0] ; video.c:702      LDXI R2,[RP3+0]
.org 0x6725
    LDI R3,0x00 ; video.c:703      LDI R3,0
.org 0x6728
    ADD16 RP0,RP1 ; video.c:704      ADD16 RP0,RP1
.org 0x672A
    LDI16 RP1,0x0030 ; video.c:705      LDI16 RP1,0x0030
.org 0x672E
    SUB16 RP0,RP1 ; video.c:706      SUB16 RP0,RP1
.org 0x6730
    LDI R1,0x00 ; video.c:707      LDI R1,0
.org 0x6733
    LDI R1,0x00 ; video.c:708      LDI R1,0
.org 0x6736
    JR +13 ; video.c:709      JR L_72
.org 0x6738
    LDI16 RP0,0x0000 ; video.c:712      LDI16 RP0,0x0000
.org 0x673C
    LDI R1,0x00 ; video.c:713      LDI R1,0
.org 0x673F
    JR +4 ; video.c:714      JR L_72
.org 0x6741
    LDI16 RP0,0x0000 ; video.c:716      LDI16 RP0,0
.org 0x6745
    LDI16 RP1,0x0008 ; video.c:718      LDI16 RP1,8
.org 0x6749
    ADD16 RP3,RP1 ; video.c:719      ADD16 RP3,RP1
.org 0x674B
    RET ; video.c:720      RET
.org 0x674C
    HALT ; video.c:722      HALT
.org 0x674D
    JR -3 ; video.c:723      JR __frame_fault
.org 0x674F
    .byte 0x88,0x88,0x88,0x88,0x89,0x99,0x99,0x98,0x89,0x9F,0xF9,0x98,0x89,0x99,0xF9,0x98
.org 0x675F
    .byte 0x89,0x9F,0xF9,0x98,0x89,0x99,0x99,0x98,0x89,0x9F,0xF9,0x98,0x88,0x88,0x88,0x88
.org 0x676F
    .byte 0x11,0x14,0x41,0x11,0x11,0x44,0x41,0x11,0x13,0xFF,0xFF,0x31,0x3F,0xFF,0xFF,0x33
.org 0x677F
    .byte 0x3F,0xFF,0xFF,0x33,0x13,0xFF,0xFF,0x31,0x11,0x33,0x31,0x11,0x11,0x14,0x41,0x11
.org 0x678F
    .byte 0x67,0x77,0x77,0x77,0x68,0x88,0x88,0x88,0x68,0x88,0x88,0x88,0x68,0x88,0x88,0x88
.org 0x679F
    .byte 0x77,0x77,0x67,0x77,0x88,0x88,0x68,0x88,0x88,0x88,0x68,0x88,0x66,0x66,0x66,0x66
.org 0x67AF
    .byte 0x11,0x14,0x41,0x11,0x11,0x44,0x41,0x11,0x13,0x33,0x33,0x11,0x33,0x33,0x33,0x31
.org 0x67BF
    .byte 0x33,0x33,0x33,0x31,0x13,0x33,0x33,0x11,0x11,0x33,0x31,0x11,0x11,0x11,0x11,0x11
.org 0x67CF
    .byte 0x00,0x00,0xFF,0xFF,0x00,0x0F,0xFF,0xFF,0x00,0xFF,0xFF,0xFF,0x00,0xFF,0xF8,0x88
.org 0x67DF
    .byte 0x00,0x0F,0xFF,0xFF,0x00,0x02,0x22,0x22,0x00,0x0A,0xAA,0xAA,0x00,0x0A,0x8A,0x88
.org 0x67EF
    .byte 0xFF,0xF0,0x00,0x00,0xFF,0xFF,0x00,0x00,0xFF,0xFF,0x00,0x00,0x8F,0xFF,0x00,0x00
.org 0x67FF
    .byte 0xFF,0xF0,0x00,0x00,0x22,0x20,0x00,0x00,0xAA,0xA0,0x00,0x00,0xA8,0xA0,0x00,0x00
.org 0x680F
    .byte 0x00,0x0A,0xAA,0xAA,0x00,0x0A,0xA8,0xAA,0x00,0x00,0xAA,0xAA,0x00,0x00,0x33,0x33
.org 0x681F
    .byte 0x00,0x03,0x33,0xF3,0x00,0x03,0x33,0x33,0x00,0xBB,0x00,0x00,0x0B,0xB0,0x00,0x00
.org 0x682F
    .byte 0xAA,0xA0,0x00,0x00,0x8A,0xA0,0x00,0x00,0xAA,0x00,0x00,0x00,0x33,0x30,0x00,0x00
.org 0x683F
    .byte 0x33,0x33,0x00,0x00,0x33,0x33,0x00,0x00,0x00,0xBB,0x00,0x00,0x00,0x0B,0xB0,0x00
.org 0x684F
    .byte 0x00,0x00,0xFF,0xFF,0x00,0x0F,0xFF,0xFF,0x00,0xFF,0xFF,0xFF,0x00,0xFF,0xF8,0x88
.org 0x685F
    .byte 0x00,0x0F,0xFF,0xFF,0x00,0x02,0x22,0x22,0x00,0x0A,0xAA,0xAA,0x00,0x0A,0x8A,0x88
.org 0x686F
    .byte 0xFF,0xF0,0x00,0x00,0xFF,0xFF,0x00,0x00,0xFF,0xFF,0x00,0x00,0x8F,0xFF,0x00,0x00
.org 0x687F
    .byte 0xFF,0xF0,0x00,0x00,0x22,0x20,0x00,0x00,0xAA,0xA0,0x00,0x00,0xA8,0xA0,0x00,0x00
.org 0x688F
    .byte 0x00,0x0A,0xAA,0xAA,0x00,0x0A,0xA8,0xAA,0x00,0x00,0xAA,0xAA,0x00,0x00,0x33,0x33
.org 0x689F
    .byte 0x00,0x03,0x33,0xF3,0x00,0x03,0x33,0x33,0x00,0x0B,0xB0,0x00,0x00,0xBB,0xB0,0x00
.org 0x68AF
    .byte 0xAA,0xA0,0x00,0x00,0x8A,0xA0,0x00,0x00,0xAA,0x00,0x00,0x00,0x33,0x30,0x00,0x00
.org 0x68BF
    .byte 0x33,0x33,0x00,0x00,0x33,0x33,0x00,0x00,0x0B,0xB0,0x00,0x00,0x0B,0xBB,0x00,0x00
.org 0x68CF
    .byte 0x00,0x00,0xFF,0xFF,0x00,0x0F,0xFF,0xFF,0x00,0xFF,0xFF,0xFF,0x00,0xFF,0xF8,0x88
.org 0x68DF
    .byte 0x00,0x0F,0xFF,0xFF,0x00,0x02,0x22,0x22,0x00,0x0A,0xAA,0xAA,0x00,0x0A,0x8A,0x88
.org 0x68EF
    .byte 0xFF,0xF0,0x00,0x00,0xFF,0xFF,0x00,0x00,0xFF,0xFF,0x00,0x00,0x8F,0xFF,0x00,0x00
.org 0x68FF
    .byte 0xFF,0xF0,0x00,0x00,0x22,0x20,0x00,0x00,0xAA,0xA0,0x00,0x00,0xA8,0xA0,0x00,0x00
.org 0x690F
    .byte 0x00,0x0A,0xAA,0xAA,0x00,0x0A,0xA8,0xAA,0x00,0x00,0xAA,0xAA,0x00,0x00,0x33,0x33
.org 0x691F
    .byte 0x00,0x03,0x33,0xF3,0x00,0x03,0x33,0x33,0x00,0x00,0xBB,0x00,0x00,0x0B,0xBB,0x00
.org 0x692F
    .byte 0xAA,0xA0,0x00,0x00,0x8A,0xA0,0x00,0x00,0xAA,0x00,0x00,0x00,0x33,0x30,0x00,0x00
.org 0x693F
    .byte 0x33,0x33,0x00,0x00,0x33,0x33,0x00,0x00,0xBB,0x00,0x00,0x00,0xBB,0xB0,0x00,0x00
.org 0x694F
    .byte 0x00,0x00,0xFF,0xFF,0x00,0x0F,0xFF,0xFF,0x00,0xFF,0xFF,0xFF,0x00,0xFF,0xF8,0x88
.org 0x695F
    .byte 0x00,0x0F,0xFF,0xFF,0x00,0x02,0x22,0x22,0x00,0x0A,0xAA,0xAA,0x00,0x0A,0x8A,0x88
.org 0x696F
    .byte 0xFF,0xF0,0x00,0x00,0xFF,0xFF,0x00,0x00,0xFF,0xFF,0x00,0x00,0x8F,0xFF,0x00,0x00
.org 0x697F
    .byte 0xFF,0xF0,0x00,0x00,0x22,0x20,0x00,0x00,0xAA,0xA0,0x00,0x00,0xA8,0xA0,0x00,0x00
.org 0x698F
    .byte 0x00,0x0A,0xAA,0xAA,0x00,0x0A,0xA8,0xAA,0x00,0x00,0xAA,0xAA,0x00,0x00,0x33,0x33
.org 0x699F
    .byte 0x00,0x03,0x33,0xF3,0x00,0x03,0x33,0x33,0x00,0x0B,0xB0,0x00,0x00,0xBB,0x00,0x00
.org 0x69AF
    .byte 0xAA,0xA0,0x00,0x00,0x8A,0xA0,0x00,0x00,0xAA,0x00,0x00,0x00,0x33,0x30,0x00,0x00
.org 0x69BF
    .byte 0x33,0x33,0x00,0x00,0x33,0x33,0x00,0x00,0x0B,0xB0,0x00,0x00,0x00,0xBB,0x00,0x00
.org 0x69CF
    .byte 0x00,0x02,0x20,0x00,0x00,0x23,0x32,0x00,0x03,0x33,0x33,0x30,0x33,0x83,0x38,0x33
.org 0x69DF
    .byte 0x33,0x3D,0x33,0x33,0x03,0x33,0x33,0x30,0x00,0x60,0x06,0x00,0x06,0x60,0x06,0x60
.org 0x69EF
    .byte 0x00,0x00,0x00,0x00,0x00,0xFF,0xFF,0x00,0x0F,0xFF,0xFF,0xF0,0x0F,0x8F,0xF8,0xF0
.org 0x69FF
    .byte 0x0F,0xFF,0xFF,0xF0,0x00,0xEE,0xEE,0x00,0x00,0x60,0x06,0x00,0x06,0x60,0x06,0x60
.org 0x6A0F
    .byte 0x00,0x04,0x40,0x00,0x00,0x33,0x33,0x00,0x03,0x33,0x33,0x30,0x03,0x33,0x33,0x30
.org 0x6A1F
    .byte 0x03,0x33,0x33,0x30,0x00,0x33,0x33,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x6A2F
    .byte 0x00,0x0F,0x00,0x00,0x00,0x0F,0xF0,0x00,0x00,0x0F,0xFF,0x00,0x00,0x0F,0xFF,0xF0
.org 0x6A3F
    .byte 0x00,0x0F,0xFF,0x00,0x00,0x0F,0xF0,0x00,0x00,0x0F,0x00,0x00,0x00,0x0F,0x00,0x00
.org 0x6A4F
    .byte 0xEE,0xEE,0xEE,0xEE,0x44,0x44,0x44,0x44,0x44,0x44,0x44,0x44,0x45,0x54,0x55,0x45
.org 0x6A5F
    .byte 0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55
.org 0x6A6F
    .byte 0x55,0x65,0x55,0x55,0x55,0x55,0x56,0x65,0x58,0x55,0x65,0x65,0x65,0x55,0x56,0x55
.org 0x6A7F
    .byte 0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x55,0x65,0x55,0x55,0x55,0x55
.org 0x6A8F
    .byte 0x00,0x00,0x00,0x00,0x00,0xED,0xEE,0x00,0x0E,0xEE,0xEE,0xE0,0xE8,0xE8,0xEE,0xE8
.org 0x6A9F
    .byte 0xEE,0xEE,0xEE,0xEE,0x0E,0xDD,0xDD,0xDE,0x00,0xE0,0x0E,0x00,0x0E,0xE0,0x0E,0xE0
.org 0x6AAF
    .byte 0x00,0x00,0x00,0x00,0x00,0xED,0xEE,0x00,0x0E,0xEE,0xEE,0xE0,0xEE,0xEE,0x8E,0x8E
.org 0x6ABF
    .byte 0xEE,0xEE,0xEE,0xEE,0x0E,0xDD,0xDD,0xDE,0x00,0x0E,0x0E,0x00,0x00,0xEE,0x00,0xEE
.org 0x6ACF
    .byte 0x88,0x88,0x88,0x88,0x89,0x99,0x99,0x98,0x89,0x9F,0xF9,0x98,0x89,0x99,0xF9,0x98
.org 0x6ADF
    .byte 0x89,0x9F,0x99,0x98,0x89,0x99,0x99,0x98,0x89,0x9F,0x99,0x98,0x88,0x88,0x88,0x88
.org 0x6AEF
    .byte 0x00,0x02,0x20,0x00,0x00,0x23,0x32,0x00,0x03,0x33,0x33,0x30,0x33,0x83,0x38,0x33
.org 0x6AFF
    .byte 0x33,0x3D,0x33,0x33,0x03,0x33,0x33,0x30,0x00,0x60,0x06,0x00,0x06,0x00,0x00,0x60
.org 0x6B0F
    .byte 0x00,0x00,0x00,0x00,0x00,0xFF,0xFF,0x00,0x0F,0xFF,0xFF,0xF0,0x0F,0x8F,0xF8,0xF0
.org 0x6B1F
    .byte 0x0F,0xFF,0xFF,0xF0,0x00,0xEE,0xEE,0x00,0x00,0x60,0x06,0x00,0x06,0x00,0x00,0x60
.org 0x6B2F
    .byte 0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88
.org 0x6B3F
    .byte 0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88,0x88
.org 0x6B4F
    .byte 0x00,0x00,0xCE,0x08,0x82,0x0F,0x43,0x0D,0xA3,0x05,0x74,0x0A,0x54,0x07,0xBA,0x0E
.org 0x6B5F
    .byte 0x63,0x09,0xD4,0x0F,0xC9,0x0F,0x47,0x03,0x57,0x06,0xAB,0x0A,0xC5,0x09,0xFF,0x0F
.org 0x6B6F
    RET ; world_draw.c:12      RET
.org 0x6B70
    LDI16 RP1,0x000C ; world_draw.c:16      LDI16 RP1,12
.org 0x6B74
    SUB16 RP3,RP1 ; world_draw.c:17      SUB16 RP3,RP1
.org 0x6B76
    LDI16 RP1,0xA000 ; world_draw.c:18      LDI16 RP1,0xA000
.org 0x6B7A
    CMP16 RP3,RP1 ; world_draw.c:19      CMP16 RP3,RP1
.org 0x6B7C
    BHS +3 ; world_draw.c:20      BHS +3
.org 0x6B7E
    JMP 0x6CFF ; world_draw.c:21      JMP __frame_fault
.org 0x6B81
    LDS16 RP0,[SP+2] ; world_draw.c:22      LDS16 RP0,[SP+2]
.org 0x6B84
    STXI16 [RP3+0],RP0 ; world_draw.c:23      STXI16 [RP3+0],RP0
.org 0x6B87
    LDXI16 RP0,[RP3+0] ; world_draw.c:29      LDXI16 RP0,[RP3+0]
.org 0x6B8A
    PUSH16 RP0 ; world_draw.c:30      PUSH16 RP0
.org 0x6B8C
    CALL 0x5B28 ; world_draw.c:31      CALL c_67726F756E645F726F77
.org 0x6B8F
    ADJSP +2 ; world_draw.c:32      ADJSP +2
.org 0x6B91
    LDI R1,0x00 ; world_draw.c:33      LDI R1,0
.org 0x6B94
    STXI [RP3+4],R0 ; world_draw.c:34      STXI [RP3+4],R0
.org 0x6B97
    LDI16 RP0,0x0000 ; world_draw.c:35      LDI16 RP0,0x0000
.org 0x6B9B
    LDI R1,0x00 ; world_draw.c:36      LDI R1,0
.org 0x6B9E
    STXI [RP3+2],R0 ; world_draw.c:37      STXI [RP3+2],R0
.org 0x6BA1
    LDXI R0,[RP3+2] ; world_draw.c:39      LDXI R0,[RP3+2]
.org 0x6BA4
    LDI R1,0x00 ; world_draw.c:40      LDI R1,0
.org 0x6BA7
    LDI16 RP1,0x001E ; world_draw.c:41      LDI16 RP1,0x001E
.org 0x6BAB
    CMP16 RP0,RP1 ; world_draw.c:42      CMP16 RP0,RP1
.org 0x6BAD
    BLT +3 ; world_draw.c:43      BLT +3
.org 0x6BAF
    JMP 0x6CF4 ; world_draw.c:44      JMP L_10
.org 0x6BB2
    LDXI16 RP0,[RP3+0] ; world_draw.c:45      LDXI16 RP0,[RP3+0]
.org 0x6BB5
    PUSH16 RP0 ; world_draw.c:46      PUSH16 RP0
.org 0x6BB7
    LDXI R0,[RP3+2] ; world_draw.c:47      LDXI R0,[RP3+2]
.org 0x6BBA
    LDI R1,0x00 ; world_draw.c:48      LDI R1,0
.org 0x6BBD
    LDI R1,0x00 ; world_draw.c:49      LDI R1,0
.org 0x6BC0
    PUSH16 RP0 ; world_draw.c:50      PUSH16 RP0
.org 0x6BC2
    CALL 0x5DA8 ; world_draw.c:51      CALL c_7465727261696E
.org 0x6BC5
    ADJSP +4 ; world_draw.c:52      ADJSP +4
.org 0x6BC7
    LDI R1,0x00 ; world_draw.c:53      LDI R1,0
.org 0x6BCA
    STXI [RP3+3],R0 ; world_draw.c:54      STXI [RP3+3],R0
.org 0x6BCD
    LDXI R0,[RP3+3] ; world_draw.c:55      LDXI R0,[RP3+3]
.org 0x6BD0
    LDI R1,0x00 ; world_draw.c:56      LDI R1,0
.org 0x6BD3
    LDI16 RP1,0x0001 ; world_draw.c:57      LDI16 RP1,0x0001
.org 0x6BD7
    CMP16 RP0,RP1 ; world_draw.c:58      CMP16 RP0,RP1
.org 0x6BD9
    BNE +34 ; world_draw.c:59      BNE L_12
.org 0x6BDB
    LDXI R0,[RP3+2] ; world_draw.c:61      LDXI R0,[RP3+2]
.org 0x6BDE
    LDI R1,0x00 ; world_draw.c:62      LDI R1,0
.org 0x6BE1
    LDXI R2,[RP3+4] ; world_draw.c:63      LDXI R2,[RP3+4]
.org 0x6BE4
    LDI R3,0x00 ; world_draw.c:64      LDI R3,0
.org 0x6BE7
    CMP16 RP0,RP1 ; world_draw.c:65      CMP16 RP0,RP1
.org 0x6BE9
    BNE +6 ; world_draw.c:66      BNE L_14
.org 0x6BEB
    LDI16 RP0,0x0018 ; world_draw.c:68      LDI16 RP0,0x0018
.org 0x6BEF
    JR +4 ; world_draw.c:69      JR L_15
.org 0x6BF1
    LDI16 RP0,0x0019 ; world_draw.c:71      LDI16 RP0,0x0019
.org 0x6BF5
    LDI R1,0x00 ; world_draw.c:73      LDI R1,0
.org 0x6BF8
    STXI [RP3+3],R0 ; world_draw.c:74      STXI [RP3+3],R0
.org 0x6BFB
    JR +24 ; world_draw.c:75      JR L_13
.org 0x6BFD
    LDXI R0,[RP3+3] ; world_draw.c:77      LDXI R0,[RP3+3]
.org 0x6C00
    LDI R1,0x00 ; world_draw.c:78      LDI R1,0
.org 0x6C03
    LDI16 RP1,0x0007 ; world_draw.c:79      LDI16 RP1,0x0007
.org 0x6C07
    CMP16 RP0,RP1 ; world_draw.c:80      CMP16 RP0,RP1
.org 0x6C09
    BNE +10 ; world_draw.c:81      BNE L_16
.org 0x6C0B
    LDI16 RP0,0x001C ; world_draw.c:83      LDI16 RP0,0x001C
.org 0x6C0F
    LDI R1,0x00 ; world_draw.c:84      LDI R1,0
.org 0x6C12
    STXI [RP3+3],R0 ; world_draw.c:85      STXI [RP3+3],R0
.org 0x6C15
    LDXI R0,[RP3+3] ; world_draw.c:88      LDXI R0,[RP3+3]
.org 0x6C18
    LDI R1,0x00 ; world_draw.c:89      LDI R1,0
.org 0x6C1B
    OR R0,R1 ; world_draw.c:90      OR R0,R1
.org 0x6C1D
    LDI16 RP0,0x0000 ; world_draw.c:91      LDI16 RP0,0
.org 0x6C21
    BNE +2 ; world_draw.c:92      BNE +2
.org 0x6C23
    INC16 RP0 ; world_draw.c:93      INC16 RP0
.org 0x6C25
    OR R0,R1 ; world_draw.c:94      OR R0,R1
.org 0x6C27
    BEQ +33 ; world_draw.c:95      BEQ L_20
.org 0x6C29
    LDXI16 RP0,[RP3+0] ; world_draw.c:97      LDXI16 RP0,[RP3+0]
.org 0x6C2C
    PUSH16 RP0 ; world_draw.c:98      PUSH16 RP0
.org 0x6C2E
    LDXI R0,[RP3+2] ; world_draw.c:99      LDXI R0,[RP3+2]
.org 0x6C31
    LDI R1,0x00 ; world_draw.c:100      LDI R1,0
.org 0x6C34
    LDI R1,0x00 ; world_draw.c:101      LDI R1,0
.org 0x6C37
    PUSH16 RP0 ; world_draw.c:102      PUSH16 RP0
.org 0x6C39
    CALL 0x5F9B ; world_draw.c:103      CALL c_636F696E5F74696C65
.org 0x6C3C
    ADJSP +4 ; world_draw.c:104      ADJSP +4
.org 0x6C3E
    OR R0,R1 ; world_draw.c:105      OR R0,R1
.org 0x6C40
    LDI16 RP0,0x0000 ; world_draw.c:106      LDI16 RP0,0
.org 0x6C44
    BEQ +2 ; world_draw.c:107      BEQ +2
.org 0x6C46
    INC16 RP0 ; world_draw.c:108      INC16 RP0
.org 0x6C48
    JR +4 ; world_draw.c:109      JR L_21
.org 0x6C4A
    LDI16 RP0,0x0000 ; world_draw.c:111      LDI16 RP0,0
.org 0x6C4E
    OR R0,R1 ; world_draw.c:113      OR R0,R1
.org 0x6C50
    BEQ +10 ; world_draw.c:114      BEQ L_18
.org 0x6C52
    LDI16 RP0,0x0003 ; world_draw.c:116      LDI16 RP0,0x0003
.org 0x6C56
    LDI R1,0x00 ; world_draw.c:117      LDI R1,0
.org 0x6C59
    STXI [RP3+3],R0 ; world_draw.c:118      STXI [RP3+3],R0
.org 0x6C5C
    LDXI R0,[RP3+3] ; world_draw.c:120      LDXI R0,[RP3+3]
.org 0x6C5F
    LDI R1,0x00 ; world_draw.c:121      LDI R1,0
.org 0x6C62
    OR R0,R1 ; world_draw.c:122      OR R0,R1
.org 0x6C64
    BEQ +43 ; world_draw.c:123      BEQ L_22
.org 0x6C66
    LDXI16 RP0,[RP3+0] ; world_draw.c:125      LDXI16 RP0,[RP3+0]
.org 0x6C69
    ANDI R0,0x3F ; world_draw.c:126      ANDI R0,63
.org 0x6C6C
    LDI R1,0x00 ; world_draw.c:127      LDI R1,0
.org 0x6C6F
    LDI R1,0x00 ; world_draw.c:128      LDI R1,0
.org 0x6C72
    PUSH16 RP0 ; world_draw.c:129      PUSH16 RP0
.org 0x6C74
    LDXI R0,[RP3+2] ; world_draw.c:130      LDXI R0,[RP3+2]
.org 0x6C77
    LDI R1,0x00 ; world_draw.c:131      LDI R1,0
.org 0x6C7A
    LDI R1,0x00 ; world_draw.c:132      LDI R1,0
.org 0x6C7D
    PUSH16 RP0 ; world_draw.c:133      PUSH16 RP0
.org 0x6C7F
    LDXI R0,[RP3+3] ; world_draw.c:134      LDXI R0,[RP3+3]
.org 0x6C82
    LDI R1,0x00 ; world_draw.c:135      LDI R1,0
.org 0x6C85
    LDI R1,0x00 ; world_draw.c:136      LDI R1,0
.org 0x6C88
    PUSH16 RP0 ; world_draw.c:137      PUSH16 RP0
.org 0x6C8A
    CALL 0x63D1 ; world_draw.c:138      CALL c_74696C655F6174
.org 0x6C8D
    ADJSP +6 ; world_draw.c:139      ADJSP +6
.org 0x6C8F
    JR +78 ; world_draw.c:140      JR L_23
.org 0x6C91
    LDI16 RP0,0xD600 ; world_draw.c:142      LDI16 RP0,0xD600
.org 0x6C95
    PUSH16 RP0 ; world_draw.c:143      PUSH16 RP0
.org 0x6C97
    LDXI R0,[RP3+2] ; world_draw.c:144      LDXI R0,[RP3+2]
.org 0x6C9A
    LDI R1,0x00 ; world_draw.c:145      LDI R1,0
.org 0x6C9D
    LDI R2,0x07 ; world_draw.c:146      LDI R2,7
.org 0x6CA0
    SHL R0 ; world_draw.c:148      SHL R0
.org 0x6CA2
    RCL R1 ; world_draw.c:149      RCL R1
.org 0x6CA4
    DEC R2 ; world_draw.c:150      DEC R2
.org 0x6CA6
    BNE -8 ; world_draw.c:151      BNE L_25
.org 0x6CA8
    MOV16 RP1,RP0 ; world_draw.c:152      MOV16 RP1,RP0
.org 0x6CAA
    POP16 RP0 ; world_draw.c:153      POP16 RP0
.org 0x6CAC
    ADD16 RP0,RP1 ; world_draw.c:154      ADD16 RP0,RP1
.org 0x6CAE
    PUSH16 RP0 ; world_draw.c:155      PUSH16 RP0
.org 0x6CB0
    LDXI16 RP0,[RP3+0] ; world_draw.c:156      LDXI16 RP0,[RP3+0]
.org 0x6CB3
    ANDI R0,0x3F ; world_draw.c:157      ANDI R0,63
.org 0x6CB6
    LDI R1,0x00 ; world_draw.c:158      LDI R1,0
.org 0x6CB9
    SHL R0 ; world_draw.c:159      SHL R0
.org 0x6CBB
    RCL R1 ; world_draw.c:160      RCL R1
.org 0x6CBD
    MOV16 RP1,RP0 ; world_draw.c:161      MOV16 RP1,RP0
.org 0x6CBF
    POP16 RP0 ; world_draw.c:162      POP16 RP0
.org 0x6CC1
    ADD16 RP0,RP1 ; world_draw.c:163      ADD16 RP0,RP1
.org 0x6CC3
    PUSH16 RP0 ; world_draw.c:164      PUSH16 RP0
.org 0x6CC5
    CALL 0x6384 ; world_draw.c:165      CALL c_61646472657373
.org 0x6CC8
    ADJSP +2 ; world_draw.c:166      ADJSP +2
.org 0x6CCA
    LDXI16 RP0,[RP3+0] ; world_draw.c:167      LDXI16 RP0,[RP3+0]
.org 0x6CCD
    PUSH16 RP0 ; world_draw.c:168      PUSH16 RP0
.org 0x6CCF
    LDXI R0,[RP3+2] ; world_draw.c:169      LDXI R0,[RP3+2]
.org 0x6CD2
    LDI R1,0x00 ; world_draw.c:170      LDI R1,0
.org 0x6CD5
    LDI R1,0x00 ; world_draw.c:171      LDI R1,0
.org 0x6CD8
    PUSH16 RP0 ; world_draw.c:172      PUSH16 RP0
.org 0x6CDA
    CALL 0x2D72 ; world_draw.c:173      CALL c_6C616E6473636170655F74696C65
.org 0x6CDD
    ADJSP +4 ; world_draw.c:174      ADJSP +4
.org 0x6CDF
    LDXI R0,[RP3+2] ; world_draw.c:179      LDXI R0,[RP3+2]
.org 0x6CE2
    LDI R1,0x00 ; world_draw.c:180      LDI R1,0
.org 0x6CE5
    MOV16 RP2,RP0 ; world_draw.c:181      MOV16 RP2,RP0
.org 0x6CE7
    INC16 RP0 ; world_draw.c:182      INC16 RP0
.org 0x6CE9
    LDI R1,0x00 ; world_draw.c:183      LDI R1,0
.org 0x6CEC
    STXI [RP3+2],R0 ; world_draw.c:184      STXI [RP3+2],R0
.org 0x6CEF
    MOV16 RP0,RP2 ; world_draw.c:185      MOV16 RP0,RP2
.org 0x6CF1
    JMP 0x6BA1 ; world_draw.c:186      JMP L_8
.org 0x6CF4
    LDI16 RP0,0x0000 ; world_draw.c:190      LDI16 RP0,0
.org 0x6CF8
    LDI16 RP1,0x000C ; world_draw.c:192      LDI16 RP1,12
.org 0x6CFC
    ADD16 RP3,RP1 ; world_draw.c:193      ADD16 RP3,RP1
.org 0x6CFE
    RET ; world_draw.c:194      RET
.org 0x6CFF
    HALT ; world_draw.c:196      HALT
.org 0x6D00
    JR -3 ; world_draw.c:197      JR __frame_fault
.org 0x6D02
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:4   LDI16 RP0,57345
.org 0x6D06
    LDI R4,0x70 ; __overlay_dispatch.asm:5   LDI R4,112
.org 0x6D09
    JMP 0x6D2A ; __overlay_dispatch.asm:6   JMP __ovl_enter
.org 0x6D0C
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:9   LDI16 RP0,57345
.org 0x6D10
    LDI R4,0x71 ; __overlay_dispatch.asm:10   LDI R4,113
.org 0x6D13
    JMP 0x6D2A ; __overlay_dispatch.asm:11   JMP __ovl_enter
.org 0x6D16
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:14   LDI16 RP0,57345
.org 0x6D1A
    LDI R4,0x72 ; __overlay_dispatch.asm:15   LDI R4,114
.org 0x6D1D
    JMP 0x6D2A ; __overlay_dispatch.asm:16   JMP __ovl_enter
.org 0x6D20
    LDI16 RP0,0xE001 ; __overlay_dispatch.asm:19   LDI16 RP0,57345
.org 0x6D24
    LDI R4,0x73 ; __overlay_dispatch.asm:20   LDI R4,115
.org 0x6D27
    JMP 0x6D2A ; __overlay_dispatch.asm:21   JMP __ovl_enter
.org 0x6D2A
    POP16 RP1 ; __overlay_dispatch.asm:28      POP16 RP1
.org 0x6D2C
    PUSH16 RP0 ; __overlay_dispatch.asm:29      PUSH16 RP0
.org 0x6D2E
    PUSH16 RP2 ; __overlay_dispatch.asm:30      PUSH16 RP2
.org 0x6D30
    LD R0,[0x9B19] ; __overlay_dispatch.asm:31      LD R0,[__ovl_depth]
.org 0x6D34
    LDI R1,0x10 ; __overlay_dispatch.asm:32      LDI R1,16
.org 0x6D37
    CMP R0,R1 ; __overlay_dispatch.asm:33      CMP R0,R1
.org 0x6D39
    BLO +3 ; __overlay_dispatch.asm:34      BLO __ovl_room
.org 0x6D3B
    JMP 0x6D9C ; __overlay_dispatch.asm:35      JMP __ovl_fault
.org 0x6D3E
    LDI R1,0x00 ; __overlay_dispatch.asm:37      LDI R1,0
.org 0x6D41
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:38      ADD16 RP0,RP0
.org 0x6D43
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:39      ADD16 RP0,RP0
.org 0x6D45
    LDI16 RP2,0x9B1A ; __overlay_dispatch.asm:40      LDI16 RP2,__ovl_records
.org 0x6D49
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:41      ADD16 RP0,RP2
.org 0x6D4B
    STX16 [RP0],RP1 ; __overlay_dispatch.asm:42      STX16 [RP0],RP1
.org 0x6D4D
    INC16 RP0 ; __overlay_dispatch.asm:43      INC16 RP0
.org 0x6D4F
    INC16 RP0 ; __overlay_dispatch.asm:44      INC16 RP0
.org 0x6D51
    LD R4,[0xF000] ; __overlay_dispatch.asm:45      LD R4,[0xF000]
.org 0x6D55
    STX [RP0],R4 ; __overlay_dispatch.asm:46      STX [RP0],R4
.org 0x6D57
    LD R0,[0x9B19] ; __overlay_dispatch.asm:47      LD R0,[__ovl_depth]
.org 0x6D5B
    INC R0 ; __overlay_dispatch.asm:48      INC R0
.org 0x6D5D
    ST [0x9B19],R0 ; __overlay_dispatch.asm:49      ST [__ovl_depth],R0
.org 0x6D61
    POP16 RP2 ; __overlay_dispatch.asm:50      POP16 RP2
.org 0x6D63
    ST [0xF000],R4 ; __overlay_dispatch.asm:51      ST [0xF000],R4
.org 0x6D67
    POP16 RP0 ; __overlay_dispatch.asm:52      POP16 RP0
.org 0x6D69
    LDI16 RP1,0x6D72 ; __overlay_dispatch.asm:53      LDI16 RP1,__ovl_return
.org 0x6D6D
    PUSH16 RP1 ; __overlay_dispatch.asm:54      PUSH16 RP1
.org 0x6D6F
    PUSH16 RP0 ; __overlay_dispatch.asm:55      PUSH16 RP0
.org 0x6D71
    RET ; __overlay_dispatch.asm:56      RET
.org 0x6D72
    PUSH16 RP0 ; __overlay_dispatch.asm:58      PUSH16 RP0
.org 0x6D74
    LD R0,[0x9B19] ; __overlay_dispatch.asm:59      LD R0,[__ovl_depth]
.org 0x6D78
    DEC R0 ; __overlay_dispatch.asm:60      DEC R0
.org 0x6D7A
    ST [0x9B19],R0 ; __overlay_dispatch.asm:61      ST [__ovl_depth],R0
.org 0x6D7E
    LDI R1,0x00 ; __overlay_dispatch.asm:62      LDI R1,0
.org 0x6D81
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:63      ADD16 RP0,RP0
.org 0x6D83
    ADD16 RP0,RP0 ; __overlay_dispatch.asm:64      ADD16 RP0,RP0
.org 0x6D85
    LDI16 RP2,0x9B1A ; __overlay_dispatch.asm:65      LDI16 RP2,__ovl_records
.org 0x6D89
    ADD16 RP0,RP2 ; __overlay_dispatch.asm:66      ADD16 RP0,RP2
.org 0x6D8B
    LDX16 RP1,[RP0] ; __overlay_dispatch.asm:67      LDX16 RP1,[RP0]
.org 0x6D8D
    INC16 RP0 ; __overlay_dispatch.asm:68      INC16 RP0
.org 0x6D8F
    INC16 RP0 ; __overlay_dispatch.asm:69      INC16 RP0
.org 0x6D91
    LDX R4,[RP0] ; __overlay_dispatch.asm:70      LDX R4,[RP0]
.org 0x6D93
    ST [0xF000],R4 ; __overlay_dispatch.asm:71      ST [0xF000],R4
.org 0x6D97
    POP16 RP0 ; __overlay_dispatch.asm:72      POP16 RP0
.org 0x6D99
    PUSH16 RP1 ; __overlay_dispatch.asm:73      PUSH16 RP1
.org 0x6D9B
    RET ; __overlay_dispatch.asm:74      RET
.org 0x6D9C
    DI ; __overlay_dispatch.asm:76      DI
.org 0x6D9D
    HALT ; __overlay_dispatch.asm:77      HALT
.org 0x6D9E
    JR -4 ; __overlay_dispatch.asm:78      JR __ovl_fault
.org 0x6DA0
    DI ; ahn8_irq.asm:5      DI
.org 0x6DA1
    RET ; ahn8_irq.asm:6      RET
.org 0x6DA2
    EI ; ahn8_irq.asm:9      EI
.org 0x6DA3
    RET ; ahn8_irq.asm:10      RET
.org 0x6DA4
    RET ; ahn8_hal.c:11      RET
.org 0x6DA5
    LDI16 RP1,0x0008 ; ahn8_hal.c:15      LDI16 RP1,8
.org 0x6DA9
    SUB16 RP3,RP1 ; ahn8_hal.c:16      SUB16 RP3,RP1
.org 0x6DAB
    LDI16 RP1,0xA000 ; ahn8_hal.c:17      LDI16 RP1,0xA000
.org 0x6DAF
    CMP16 RP3,RP1 ; ahn8_hal.c:18      CMP16 RP3,RP1
.org 0x6DB1
    BHS +3 ; ahn8_hal.c:19      BHS +3
.org 0x6DB3
    JMP 0x70EC ; ahn8_hal.c:20      JMP __frame_fault
.org 0x6DB6
    LDS16 RP0,[SP+2] ; ahn8_hal.c:21      LDS16 RP0,[SP+2]
.org 0x6DB9
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:22      STXI16 [RP3+0],RP0
.org 0x6DBC
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:25      LDXI16 RP0,[RP3+0]
.org 0x6DBF
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:26      STXI16 [RP3+2],RP0
.org 0x6DC2
    CALL 0x0F88 ; ahn8_hal.c:31      CALL c_61686E385F62696F735F76657273696F6E
.org 0x6DC5
    LDI16 RP1,0x0103 ; ahn8_hal.c:32      LDI16 RP1,0x0103
.org 0x6DC9
    CMP16 RP0,RP1 ; ahn8_hal.c:33      CMP16 RP0,RP1
.org 0x6DCB
    BHS +7 ; ahn8_hal.c:34      BHS L_7
.org 0x6DCD
    LDI16 RP0,0x0082 ; ahn8_hal.c:36      LDI16 RP0,0x0082
.org 0x6DD1
    JMP 0x6EBA ; ahn8_hal.c:37      JMP L_1
.org 0x6DD4
    LDI16 RP0,0xF382 ; ahn8_hal.c:40      LDI16 RP0,0xF382
.org 0x6DD8
    LDX16 RP0,[RP0] ; ahn8_hal.c:41      LDX16 RP0,[RP0]
.org 0x6DDA
    OR R0,R1 ; ahn8_hal.c:42      OR R0,R1
.org 0x6DDC
    BEQ +7 ; ahn8_hal.c:43      BEQ L_9
.org 0x6DDE
    LDI16 RP0,0x0083 ; ahn8_hal.c:45      LDI16 RP0,0x0083
.org 0x6DE2
    JMP 0x6EBA ; ahn8_hal.c:46      JMP L_1
.org 0x6DE5
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:49      LDXI16 RP0,[RP3+2]
.org 0x6DE8
    OR R0,R1 ; ahn8_hal.c:50      OR R0,R1
.org 0x6DEA
    BNE +3 ; ahn8_hal.c:51      BNE +3
.org 0x6DEC
    JMP 0x6EA3 ; ahn8_hal.c:52      JMP L_11
.org 0x6DEF
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:54      LDXI16 RP0,[RP3+2]
.org 0x6DF2
    LDI16 RP1,0x8010 ; ahn8_hal.c:55      LDI16 RP1,0x8010
.org 0x6DF6
    CMP16 RP0,RP1 ; ahn8_hal.c:56      CMP16 RP0,RP1
.org 0x6DF8
    BLO +31 ; ahn8_hal.c:57      BLO L_16
.org 0x6DFA
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:59      LDXI16 RP0,[RP3+2]
.org 0x6DFD
    LDI16 RP1,0x9FF0 ; ahn8_hal.c:60      LDI16 RP1,0x9FF0
.org 0x6E01
    CMP16 RP0,RP1 ; ahn8_hal.c:61      CMP16 RP0,RP1
.org 0x6E03
    LDI16 RP0,0x0001 ; ahn8_hal.c:62      LDI16 RP0,1
.org 0x6E07
    BHI +4 ; ahn8_hal.c:63      BHI +4
.org 0x6E09
    LDI16 RP0,0x0000 ; ahn8_hal.c:64      LDI16 RP0,0
.org 0x6E0D
    OR R0,R1 ; ahn8_hal.c:65      OR R0,R1
.org 0x6E0F
    LDI16 RP0,0x0000 ; ahn8_hal.c:66      LDI16 RP0,0
.org 0x6E13
    BEQ +2 ; ahn8_hal.c:67      BEQ +2
.org 0x6E15
    INC16 RP0 ; ahn8_hal.c:68      INC16 RP0
.org 0x6E17
    JR +4 ; ahn8_hal.c:69      JR L_17
.org 0x6E19
    LDI16 RP0,0x0001 ; ahn8_hal.c:71      LDI16 RP0,1
.org 0x6E1D
    OR R0,R1 ; ahn8_hal.c:73      OR R0,R1
.org 0x6E1F
    BEQ +7 ; ahn8_hal.c:74      BEQ L_14
.org 0x6E21
    LDI16 RP0,0x0082 ; ahn8_hal.c:76      LDI16 RP0,0x0082
.org 0x6E25
    JMP 0x6EBA ; ahn8_hal.c:77      JMP L_1
.org 0x6E28
    LDI16 RP0,0x0000 ; ahn8_hal.c:80      LDI16 RP0,0x0000
.org 0x6E2C
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:81      STXI16 [RP3+4],RP0
.org 0x6E2F
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:83      LDXI16 RP0,[RP3+4]
.org 0x6E32
    LDI16 RP1,0x0008 ; ahn8_hal.c:84      LDI16 RP1,0x0008
.org 0x6E36
    CMP16 RP0,RP1 ; ahn8_hal.c:85      CMP16 RP0,RP1
.org 0x6E38
    BHS +105 ; ahn8_hal.c:86      BHS L_21
.org 0x6E3A
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:89      LDXI16 RP0,[RP3+0]
.org 0x6E3D
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:90      LDXI16 RP1,[RP3+4]
.org 0x6E40
    ADD16 RP1,RP1 ; ahn8_hal.c:91      ADD16 RP1,RP1
.org 0x6E42
    ADD16 RP0,RP1 ; ahn8_hal.c:92      ADD16 RP0,RP1
.org 0x6E44
    LDX16 RP0,[RP0] ; ahn8_hal.c:93      LDX16 RP0,[RP0]
.org 0x6E46
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:94      STXI16 [RP3+6],RP0
.org 0x6E49
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:96      LDXI16 RP0,[RP3+6]
.org 0x6E4C
    OR R0,R1 ; ahn8_hal.c:97      OR R0,R1
.org 0x6E4E
    BEQ +58 ; ahn8_hal.c:98      BEQ L_25
.org 0x6E50
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:100      LDXI16 RP0,[RP3+6]
.org 0x6E53
    LDI16 RP1,0x1000 ; ahn8_hal.c:101      LDI16 RP1,0x1000
.org 0x6E57
    CMP16 RP0,RP1 ; ahn8_hal.c:102      CMP16 RP0,RP1
.org 0x6E59
    BLO +31 ; ahn8_hal.c:103      BLO L_27
.org 0x6E5B
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:105      LDXI16 RP0,[RP3+6]
.org 0x6E5E
    LDI16 RP1,0x8000 ; ahn8_hal.c:106      LDI16 RP1,0x8000
.org 0x6E62
    CMP16 RP0,RP1 ; ahn8_hal.c:107      CMP16 RP0,RP1
.org 0x6E64
    LDI16 RP0,0x0001 ; ahn8_hal.c:108      LDI16 RP0,1
.org 0x6E68
    BHS +4 ; ahn8_hal.c:109      BHS +4
.org 0x6E6A
    LDI16 RP0,0x0000 ; ahn8_hal.c:110      LDI16 RP0,0
.org 0x6E6E
    OR R0,R1 ; ahn8_hal.c:111      OR R0,R1
.org 0x6E70
    LDI16 RP0,0x0000 ; ahn8_hal.c:112      LDI16 RP0,0
.org 0x6E74
    BEQ +2 ; ahn8_hal.c:113      BEQ +2
.org 0x6E76
    INC16 RP0 ; ahn8_hal.c:114      INC16 RP0
.org 0x6E78
    JR +4 ; ahn8_hal.c:115      JR L_28
.org 0x6E7A
    LDI16 RP0,0x0001 ; ahn8_hal.c:117      LDI16 RP0,1
.org 0x6E7E
    OR R0,R1 ; ahn8_hal.c:119      OR R0,R1
.org 0x6E80
    LDI16 RP0,0x0000 ; ahn8_hal.c:120      LDI16 RP0,0
.org 0x6E84
    BEQ +2 ; ahn8_hal.c:121      BEQ +2
.org 0x6E86
    INC16 RP0 ; ahn8_hal.c:122      INC16 RP0
.org 0x6E88
    JR +4 ; ahn8_hal.c:123      JR L_26
.org 0x6E8A
    LDI16 RP0,0x0000 ; ahn8_hal.c:125      LDI16 RP0,0
.org 0x6E8E
    OR R0,R1 ; ahn8_hal.c:127      OR R0,R1
.org 0x6E90
    BEQ +6 ; ahn8_hal.c:128      BEQ L_23
.org 0x6E92
    LDI16 RP0,0x0082 ; ahn8_hal.c:130      LDI16 RP0,0x0082
.org 0x6E96
    JR +34 ; ahn8_hal.c:131      JR L_1
.org 0x6E98
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:136      LDXI16 RP0,[RP3+4]
.org 0x6E9B
    INC16 RP0 ; ahn8_hal.c:137      INC16 RP0
.org 0x6E9D
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:138      STXI16 [RP3+4],RP0
.org 0x6EA0
    JMP 0x6E2F ; ahn8_hal.c:139      JMP L_19
.org 0x6EA3
    LDI16 RP0,0x800E ; ahn8_hal.c:145      LDI16 RP0,0x800E
.org 0x6EA7
    PUSH16 RP0 ; ahn8_hal.c:146      PUSH16 RP0
.org 0x6EA9
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:147      LDXI16 RP0,[RP3+2]
.org 0x6EAC
    POP16 RP1 ; ahn8_hal.c:148      POP16 RP1
.org 0x6EAE
    STX16 [RP1],RP0 ; ahn8_hal.c:149      STX16 [RP1],RP0
.org 0x6EB0
    LDI16 RP0,0x0000 ; ahn8_hal.c:151      LDI16 RP0,0x0000
.org 0x6EB4
    JR +4 ; ahn8_hal.c:152      JR L_1
.org 0x6EB6
    LDI16 RP0,0x0000 ; ahn8_hal.c:154      LDI16 RP0,0
.org 0x6EBA
    LDI16 RP1,0x0008 ; ahn8_hal.c:156      LDI16 RP1,8
.org 0x6EBE
    ADD16 RP3,RP1 ; ahn8_hal.c:157      ADD16 RP3,RP1
.org 0x6EC0
    RET ; ahn8_hal.c:158      RET
.org 0x6EC1
    LDI16 RP1,0x0008 ; ahn8_hal.c:162      LDI16 RP1,8
.org 0x6EC5
    SUB16 RP3,RP1 ; ahn8_hal.c:163      SUB16 RP3,RP1
.org 0x6EC7
    LDI16 RP1,0xA000 ; ahn8_hal.c:164      LDI16 RP1,0xA000
.org 0x6ECB
    CMP16 RP3,RP1 ; ahn8_hal.c:165      CMP16 RP3,RP1
.org 0x6ECD
    BHS +3 ; ahn8_hal.c:166      BHS +3
.org 0x6ECF
    JMP 0x70EC ; ahn8_hal.c:167      JMP __frame_fault
.org 0x6ED2
    LDS16 RP0,[SP+2] ; ahn8_hal.c:168      LDS16 RP0,[SP+2]
.org 0x6ED5
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:169      STXI16 [RP3+0],RP0
.org 0x6ED8
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:172      LDXI16 RP0,[RP3+0]
.org 0x6EDB
    LDI16 RP1,0x00FF ; ahn8_hal.c:173      LDI16 RP1,0x00FF
.org 0x6EDF
    CMP16 RP0,RP1 ; ahn8_hal.c:174      CMP16 RP0,RP1
.org 0x6EE1
    BLS +6 ; ahn8_hal.c:175      BLS L_32
.org 0x6EE3
    LDI16 RP0,0x0082 ; ahn8_hal.c:177      LDI16 RP0,0x0082
.org 0x6EE7
    JR +46 ; ahn8_hal.c:178      JR L_29
.org 0x6EE9
    LDI16 RP0,0xF383 ; ahn8_hal.c:181      LDI16 RP0,0xF383
.org 0x6EED
    PUSH16 RP0 ; ahn8_hal.c:182      PUSH16 RP0
.org 0x6EEF
    LDI16 RP0,0x0000 ; ahn8_hal.c:183      LDI16 RP0,0x0000
.org 0x6EF3
    LDI R1,0x00 ; ahn8_hal.c:184      LDI R1,0
.org 0x6EF6
    POP16 RP1 ; ahn8_hal.c:185      POP16 RP1
.org 0x6EF8
    STX [RP1],R0 ; ahn8_hal.c:186      STX [RP1],R0
.org 0x6EFA
    LDI16 RP0,0xF382 ; ahn8_hal.c:188      LDI16 RP0,0xF382
.org 0x6EFE
    PUSH16 RP0 ; ahn8_hal.c:189      PUSH16 RP0
.org 0x6F00
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:190      LDXI16 RP0,[RP3+0]
.org 0x6F03
    LDI R1,0x00 ; ahn8_hal.c:191      LDI R1,0
.org 0x6F06
    LDI R1,0x00 ; ahn8_hal.c:192      LDI R1,0
.org 0x6F09
    POP16 RP1 ; ahn8_hal.c:193      POP16 RP1
.org 0x6F0B
    STX [RP1],R0 ; ahn8_hal.c:194      STX [RP1],R0
.org 0x6F0D
    LDI16 RP0,0x0000 ; ahn8_hal.c:196      LDI16 RP0,0x0000
.org 0x6F11
    JR +4 ; ahn8_hal.c:197      JR L_29
.org 0x6F13
    LDI16 RP0,0x0000 ; ahn8_hal.c:199      LDI16 RP0,0
.org 0x6F17
    LDI16 RP1,0x0008 ; ahn8_hal.c:201      LDI16 RP1,8
.org 0x6F1B
    ADD16 RP3,RP1 ; ahn8_hal.c:202      ADD16 RP3,RP1
.org 0x6F1D
    RET ; ahn8_hal.c:203      RET
.org 0x6F1E
    LDI16 RP1,0x0008 ; ahn8_hal.c:207      LDI16 RP1,8
.org 0x6F22
    SUB16 RP3,RP1 ; ahn8_hal.c:208      SUB16 RP3,RP1
.org 0x6F24
    LDI16 RP1,0xA000 ; ahn8_hal.c:209      LDI16 RP1,0xA000
.org 0x6F28
    CMP16 RP3,RP1 ; ahn8_hal.c:210      CMP16 RP3,RP1
.org 0x6F2A
    BHS +3 ; ahn8_hal.c:211      BHS +3
.org 0x6F2C
    JMP 0x70EC ; ahn8_hal.c:212      JMP __frame_fault
.org 0x6F2F
    LDS16 RP0,[SP+2] ; ahn8_hal.c:213      LDS16 RP0,[SP+2]
.org 0x6F32
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:214      STXI16 [RP3+0],RP0
.org 0x6F35
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:217      LDXI16 RP0,[RP3+0]
.org 0x6F38
    LDI16 RP1,0x0007 ; ahn8_hal.c:218      LDI16 RP1,0x0007
.org 0x6F3C
    CMP16 RP0,RP1 ; ahn8_hal.c:219      CMP16 RP0,RP1
.org 0x6F3E
    BLS +6 ; ahn8_hal.c:220      BLS L_37
.org 0x6F40
    LDI16 RP0,0x0082 ; ahn8_hal.c:222      LDI16 RP0,0x0082
.org 0x6F44
    JR +29 ; ahn8_hal.c:223      JR L_34
.org 0x6F46
    LDI16 RP0,0xF100 ; ahn8_hal.c:226      LDI16 RP0,0xF100
.org 0x6F4A
    PUSH16 RP0 ; ahn8_hal.c:227      PUSH16 RP0
.org 0x6F4C
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:228      LDXI16 RP0,[RP3+0]
.org 0x6F4F
    LDI R1,0x00 ; ahn8_hal.c:229      LDI R1,0
.org 0x6F52
    LDI R1,0x00 ; ahn8_hal.c:230      LDI R1,0
.org 0x6F55
    POP16 RP1 ; ahn8_hal.c:231      POP16 RP1
.org 0x6F57
    STX [RP1],R0 ; ahn8_hal.c:232      STX [RP1],R0
.org 0x6F59
    LDI16 RP0,0x0000 ; ahn8_hal.c:233      LDI16 RP0,0x0000
.org 0x6F5D
    JR +4 ; ahn8_hal.c:234      JR L_34
.org 0x6F5F
    LDI16 RP0,0x0000 ; ahn8_hal.c:236      LDI16 RP0,0
.org 0x6F63
    LDI16 RP1,0x0008 ; ahn8_hal.c:238      LDI16 RP1,8
.org 0x6F67
    ADD16 RP3,RP1 ; ahn8_hal.c:239      ADD16 RP3,RP1
.org 0x6F69
    RET ; ahn8_hal.c:240      RET
.org 0x6F6A
    LDI16 RP1,0x0008 ; ahn8_hal.c:244      LDI16 RP1,8
.org 0x6F6E
    SUB16 RP3,RP1 ; ahn8_hal.c:245      SUB16 RP3,RP1
.org 0x6F70
    LDI16 RP1,0xA000 ; ahn8_hal.c:246      LDI16 RP1,0xA000
.org 0x6F74
    CMP16 RP3,RP1 ; ahn8_hal.c:247      CMP16 RP3,RP1
.org 0x6F76
    BHS +3 ; ahn8_hal.c:248      BHS +3
.org 0x6F78
    JMP 0x70EC ; ahn8_hal.c:249      JMP __frame_fault
.org 0x6F7B
    LDS16 RP0,[SP+4] ; ahn8_hal.c:250      LDS16 RP0,[SP+4]
.org 0x6F7E
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:251      STXI16 [RP3+0],RP0
.org 0x6F81
    LDS16 RP0,[SP+2] ; ahn8_hal.c:252      LDS16 RP0,[SP+2]
.org 0x6F84
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:253      STXI16 [RP3+2],RP0
.org 0x6F87
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:256      LDXI16 RP0,[RP3+0]
.org 0x6F8A
    LDI16 RP1,0x00FF ; ahn8_hal.c:257      LDI16 RP1,0x00FF
.org 0x6F8E
    CMP16 RP0,RP1 ; ahn8_hal.c:258      CMP16 RP0,RP1
.org 0x6F90
    BHI +31 ; ahn8_hal.c:259      BHI L_44
.org 0x6F92
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:261      LDXI16 RP0,[RP3+2]
.org 0x6F95
    LDI16 RP1,0x0FFF ; ahn8_hal.c:262      LDI16 RP1,0x0FFF
.org 0x6F99
    CMP16 RP0,RP1 ; ahn8_hal.c:263      CMP16 RP0,RP1
.org 0x6F9B
    LDI16 RP0,0x0001 ; ahn8_hal.c:264      LDI16 RP0,1
.org 0x6F9F
    BHI +4 ; ahn8_hal.c:265      BHI +4
.org 0x6FA1
    LDI16 RP0,0x0000 ; ahn8_hal.c:266      LDI16 RP0,0
.org 0x6FA5
    OR R0,R1 ; ahn8_hal.c:267      OR R0,R1
.org 0x6FA7
    LDI16 RP0,0x0000 ; ahn8_hal.c:268      LDI16 RP0,0
.org 0x6FAB
    BEQ +2 ; ahn8_hal.c:269      BEQ +2
.org 0x6FAD
    INC16 RP0 ; ahn8_hal.c:270      INC16 RP0
.org 0x6FAF
    JR +4 ; ahn8_hal.c:271      JR L_45
.org 0x6FB1
    LDI16 RP0,0x0001 ; ahn8_hal.c:273      LDI16 RP0,1
.org 0x6FB5
    OR R0,R1 ; ahn8_hal.c:275      OR R0,R1
.org 0x6FB7
    BEQ +6 ; ahn8_hal.c:276      BEQ L_42
.org 0x6FB9
    LDI16 RP0,0x0082 ; ahn8_hal.c:278      LDI16 RP0,0x0082
.org 0x6FBD
    JR +106 ; ahn8_hal.c:279      JR L_39
.org 0x6FBF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:282      LDXI16 RP0,[RP3+0]
.org 0x6FC2
    SHL R0 ; ahn8_hal.c:283      SHL R0
.org 0x6FC4
    RCL R1 ; ahn8_hal.c:284      RCL R1
.org 0x6FC6
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:285      STXI16 [RP3+0],RP0
.org 0x6FC9
    LDI16 RP0,0xF110 ; ahn8_hal.c:287      LDI16 RP0,0xF110
.org 0x6FCD
    PUSH16 RP0 ; ahn8_hal.c:288      PUSH16 RP0
.org 0x6FCF
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:289      LDXI16 RP0,[RP3+0]
.org 0x6FD2
    LDI R1,0x00 ; ahn8_hal.c:290      LDI R1,0
.org 0x6FD5
    LDI R1,0x00 ; ahn8_hal.c:291      LDI R1,0
.org 0x6FD8
    POP16 RP1 ; ahn8_hal.c:292      POP16 RP1
.org 0x6FDA
    STX [RP1],R0 ; ahn8_hal.c:293      STX [RP1],R0
.org 0x6FDC
    LDI16 RP0,0xF111 ; ahn8_hal.c:295      LDI16 RP0,0xF111
.org 0x6FE0
    PUSH16 RP0 ; ahn8_hal.c:296      PUSH16 RP0
.org 0x6FE2
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:297      LDXI16 RP0,[RP3+0]
.org 0x6FE5
    MOV R0,R1 ; ahn8_hal.c:298      MOV R0,R1
.org 0x6FE7
    LDI R1,0x00 ; ahn8_hal.c:299      LDI R1,0
.org 0x6FEA
    LDI R1,0x00 ; ahn8_hal.c:300      LDI R1,0
.org 0x6FED
    LDI R1,0x00 ; ahn8_hal.c:301      LDI R1,0
.org 0x6FF0
    POP16 RP1 ; ahn8_hal.c:302      POP16 RP1
.org 0x6FF2
    STX [RP1],R0 ; ahn8_hal.c:303      STX [RP1],R0
.org 0x6FF4
    LDI16 RP0,0xF112 ; ahn8_hal.c:305      LDI16 RP0,0xF112
.org 0x6FF8
    PUSH16 RP0 ; ahn8_hal.c:306      PUSH16 RP0
.org 0x6FFA
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:307      LDXI16 RP0,[RP3+2]
.org 0x6FFD
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x7000
    LDI R1,0x00 ; ahn8_hal.c:309      LDI R1,0
.org 0x7003
    POP16 RP1 ; ahn8_hal.c:310      POP16 RP1
.org 0x7005
    STX [RP1],R0 ; ahn8_hal.c:311      STX [RP1],R0
.org 0x7007
    LDI16 RP0,0xF112 ; ahn8_hal.c:313      LDI16 RP0,0xF112
.org 0x700B
    PUSH16 RP0 ; ahn8_hal.c:314      PUSH16 RP0
.org 0x700D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:315      LDXI16 RP0,[RP3+2]
.org 0x7010
    MOV R0,R1 ; ahn8_hal.c:316      MOV R0,R1
.org 0x7012
    LDI R1,0x00 ; ahn8_hal.c:317      LDI R1,0
.org 0x7015
    LDI R1,0x00 ; ahn8_hal.c:318      LDI R1,0
.org 0x7018
    LDI R1,0x00 ; ahn8_hal.c:319      LDI R1,0
.org 0x701B
    POP16 RP1 ; ahn8_hal.c:320      POP16 RP1
.org 0x701D
    STX [RP1],R0 ; ahn8_hal.c:321      STX [RP1],R0
.org 0x701F
    LDI16 RP0,0x0000 ; ahn8_hal.c:323      LDI16 RP0,0x0000
.org 0x7023
    JR +4 ; ahn8_hal.c:324      JR L_39
.org 0x7025
    LDI16 RP0,0x0000 ; ahn8_hal.c:326      LDI16 RP0,0
.org 0x7029
    LDI16 RP1,0x0008 ; ahn8_hal.c:328      LDI16 RP1,8
.org 0x702D
    ADD16 RP3,RP1 ; ahn8_hal.c:329      ADD16 RP3,RP1
.org 0x702F
    RET ; ahn8_hal.c:330      RET
.org 0x7030
    LDI16 RP1,0x0008 ; ahn8_hal.c:334      LDI16 RP1,8
.org 0x7034
    SUB16 RP3,RP1 ; ahn8_hal.c:335      SUB16 RP3,RP1
.org 0x7036
    LDI16 RP1,0xA000 ; ahn8_hal.c:336      LDI16 RP1,0xA000
.org 0x703A
    CMP16 RP3,RP1 ; ahn8_hal.c:337      CMP16 RP3,RP1
.org 0x703C
    BHS +3 ; ahn8_hal.c:338      BHS +3
.org 0x703E
    JMP 0x70EC ; ahn8_hal.c:339      JMP __frame_fault
.org 0x7041
    LDS16 RP0,[SP+4] ; ahn8_hal.c:340      LDS16 RP0,[SP+4]
.org 0x7044
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:341      STXI16 [RP3+0],RP0
.org 0x7047
    LDS16 RP0,[SP+2] ; ahn8_hal.c:342      LDS16 RP0,[SP+2]
.org 0x704A
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:343      STXI16 [RP3+2],RP0
.org 0x704D
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:346      LDXI16 RP0,[RP3+0]
.org 0x7050
    LDI16 RP1,0x0200 ; ahn8_hal.c:347      LDI16 RP1,0x0200
.org 0x7054
    CMP16 RP0,RP1 ; ahn8_hal.c:348      CMP16 RP0,RP1
.org 0x7056
    BHS +31 ; ahn8_hal.c:349      BHS L_51
.org 0x7058
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:351      LDXI16 RP0,[RP3+2]
.org 0x705B
    LDI16 RP1,0x0200 ; ahn8_hal.c:352      LDI16 RP1,0x0200
.org 0x705F
    CMP16 RP0,RP1 ; ahn8_hal.c:353      CMP16 RP0,RP1
.org 0x7061
    LDI16 RP0,0x0001 ; ahn8_hal.c:354      LDI16 RP0,1
.org 0x7065
    BHS +4 ; ahn8_hal.c:355      BHS +4
.org 0x7067
    LDI16 RP0,0x0000 ; ahn8_hal.c:356      LDI16 RP0,0
.org 0x706B
    OR R0,R1 ; ahn8_hal.c:357      OR R0,R1
.org 0x706D
    LDI16 RP0,0x0000 ; ahn8_hal.c:358      LDI16 RP0,0
.org 0x7071
    BEQ +2 ; ahn8_hal.c:359      BEQ +2
.org 0x7073
    INC16 RP0 ; ahn8_hal.c:360      INC16 RP0
.org 0x7075
    JR +4 ; ahn8_hal.c:361      JR L_52
.org 0x7077
    LDI16 RP0,0x0001 ; ahn8_hal.c:363      LDI16 RP0,1
.org 0x707B
    OR R0,R1 ; ahn8_hal.c:365      OR R0,R1
.org 0x707D
    BEQ +6 ; ahn8_hal.c:366      BEQ L_49
.org 0x707F
    LDI16 RP0,0x0082 ; ahn8_hal.c:368      LDI16 RP0,0x0082
.org 0x7083
    JR +96 ; ahn8_hal.c:369      JR L_46
.org 0x7085
    LDI16 RP0,0xF108 ; ahn8_hal.c:372      LDI16 RP0,0xF108
.org 0x7089
    PUSH16 RP0 ; ahn8_hal.c:373      PUSH16 RP0
.org 0x708B
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:374      LDXI16 RP0,[RP3+0]
.org 0x708E
    LDI R1,0x00 ; ahn8_hal.c:375      LDI R1,0
.org 0x7091
    LDI R1,0x00 ; ahn8_hal.c:376      LDI R1,0
.org 0x7094
    POP16 RP1 ; ahn8_hal.c:377      POP16 RP1
.org 0x7096
    STX [RP1],R0 ; ahn8_hal.c:378      STX [RP1],R0
.org 0x7098
    LDI16 RP0,0xF109 ; ahn8_hal.c:380      LDI16 RP0,0xF109
.org 0x709C
    PUSH16 RP0 ; ahn8_hal.c:381      PUSH16 RP0
.org 0x709E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:382      LDXI16 RP0,[RP3+0]
.org 0x70A1
    MOV R0,R1 ; ahn8_hal.c:383      MOV R0,R1
.org 0x70A3
    LDI R1,0x00 ; ahn8_hal.c:384      LDI R1,0
.org 0x70A6
    LDI R1,0x00 ; ahn8_hal.c:385      LDI R1,0
.org 0x70A9
    LDI R1,0x00 ; ahn8_hal.c:386      LDI R1,0
.org 0x70AC
    POP16 RP1 ; ahn8_hal.c:387      POP16 RP1
.org 0x70AE
    STX [RP1],R0 ; ahn8_hal.c:388      STX [RP1],R0
.org 0x70B0
    LDI16 RP0,0xF10A ; ahn8_hal.c:390      LDI16 RP0,0xF10A
.org 0x70B4
    PUSH16 RP0 ; ahn8_hal.c:391      PUSH16 RP0
.org 0x70B6
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:392      LDXI16 RP0,[RP3+2]
.org 0x70B9
    LDI R1,0x00 ; ahn8_hal.c:393      LDI R1,0
.org 0x70BC
    LDI R1,0x00 ; ahn8_hal.c:394      LDI R1,0
.org 0x70BF
    POP16 RP1 ; ahn8_hal.c:395      POP16 RP1
.org 0x70C1
    STX [RP1],R0 ; ahn8_hal.c:396      STX [RP1],R0
.org 0x70C3
    LDI16 RP0,0xF10B ; ahn8_hal.c:398      LDI16 RP0,0xF10B
.org 0x70C7
    PUSH16 RP0 ; ahn8_hal.c:399      PUSH16 RP0
.org 0x70C9
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:400      LDXI16 RP0,[RP3+2]
.org 0x70CC
    MOV R0,R1 ; ahn8_hal.c:401      MOV R0,R1
.org 0x70CE
    LDI R1,0x00 ; ahn8_hal.c:402      LDI R1,0
.org 0x70D1
    LDI R1,0x00 ; ahn8_hal.c:403      LDI R1,0
.org 0x70D4
    LDI R1,0x00 ; ahn8_hal.c:404      LDI R1,0
.org 0x70D7
    POP16 RP1 ; ahn8_hal.c:405      POP16 RP1
.org 0x70D9
    STX [RP1],R0 ; ahn8_hal.c:406      STX [RP1],R0
.org 0x70DB
    LDI16 RP0,0x0000 ; ahn8_hal.c:408      LDI16 RP0,0x0000
.org 0x70DF
    JR +4 ; ahn8_hal.c:409      JR L_46
.org 0x70E1
    LDI16 RP0,0x0000 ; ahn8_hal.c:411      LDI16 RP0,0
.org 0x70E5
    LDI16 RP1,0x0008 ; ahn8_hal.c:413      LDI16 RP1,8
.org 0x70E9
    ADD16 RP3,RP1 ; ahn8_hal.c:414      ADD16 RP3,RP1
.org 0x70EB
    RET ; ahn8_hal.c:415      RET
.org 0x70EC
    HALT ; ahn8_hal.c:417      HALT
.org 0x70ED
    JR -3 ; ahn8_hal.c:418      JR __frame_fault
.org 0x70EF
    LDI16 RP0,0x9B6C ; ahn8_input2.c:30      LDI16 RP0,g_normal_18
.org 0x70F3
    LDI16 RP1,0x7DFB ; ahn8_input2.c:31      LDI16 RP1,init_0
.org 0x70F7
    LDI16 RP2,0x0080 ; ahn8_input2.c:32      LDI16 RP2,128
.org 0x70FB
    PUSH16 RP3 ; ahn8_input2.c:33      PUSH16 RP3
.org 0x70FD
    LDX R6,[RP1] ; ahn8_input2.c:35      LDX R6,[RP1]
.org 0x70FF
    STX [RP0],R6 ; ahn8_input2.c:36      STX [RP0],R6
.org 0x7101
    INC16 RP0 ; ahn8_input2.c:37      INC16 RP0
.org 0x7103
    INC16 RP1 ; ahn8_input2.c:38      INC16 RP1
.org 0x7105
    DEC16 RP2 ; ahn8_input2.c:39      DEC16 RP2
.org 0x7107
    BNE -12 ; ahn8_input2.c:40      BNE L_1
.org 0x7109
    POP16 RP3 ; ahn8_input2.c:41      POP16 RP3
.org 0x710B
    LDI16 RP0,0x9BEC ; ahn8_input2.c:43      LDI16 RP0,g_upper_146
.org 0x710F
    LDI16 RP1,0x7E7B ; ahn8_input2.c:44      LDI16 RP1,init_1
.org 0x7113
    LDI16 RP2,0x0080 ; ahn8_input2.c:45      LDI16 RP2,128
.org 0x7117
    PUSH16 RP3 ; ahn8_input2.c:46      PUSH16 RP3
.org 0x7119
    LDX R6,[RP1] ; ahn8_input2.c:48      LDX R6,[RP1]
.org 0x711B
    STX [RP0],R6 ; ahn8_input2.c:49      STX [RP0],R6
.org 0x711D
    INC16 RP0 ; ahn8_input2.c:50      INC16 RP0
.org 0x711F
    INC16 RP1 ; ahn8_input2.c:51      INC16 RP1
.org 0x7121
    DEC16 RP2 ; ahn8_input2.c:52      DEC16 RP2
.org 0x7123
    BNE -12 ; ahn8_input2.c:53      BNE L_2
.org 0x7125
    POP16 RP3 ; ahn8_input2.c:54      POP16 RP3
.org 0x7127
    RET ; ahn8_input2.c:55      RET
.org 0x7128
    LDI16 RP1,0x000A ; ahn8_input2.c:59      LDI16 RP1,10
.org 0x712C
    SUB16 RP3,RP1 ; ahn8_input2.c:60      SUB16 RP3,RP1
.org 0x712E
    LDI16 RP1,0xA000 ; ahn8_input2.c:61      LDI16 RP1,0xA000
.org 0x7132
    CMP16 RP3,RP1 ; ahn8_input2.c:62      CMP16 RP3,RP1
.org 0x7134
    BHS +3 ; ahn8_input2.c:63      BHS +3
.org 0x7136
    JMP 0x7DF8 ; ahn8_input2.c:64      JMP __frame_fault
.org 0x7139
    LD16 RP0,[0x9B6A] ; ahn8_input2.c:70      LD16 RP0,[g_queued_16]
.org 0x713D
    OR R0,R1 ; ahn8_input2.c:71      OR R0,R1
.org 0x713F
    BEQ +21 ; ahn8_input2.c:72      BEQ L_9
.org 0x7141
    LD16 RP0,[0x9B6A] ; ahn8_input2.c:74      LD16 RP0,[g_queued_16]
.org 0x7145
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:75      STXI16 [RP3+2],RP0
.org 0x7148
    LDI16 RP0,0x0000 ; ahn8_input2.c:76      LDI16 RP0,0x0000
.org 0x714C
    ST16 [0x9B6A],RP0 ; ahn8_input2.c:77      ST16 [g_queued_16+0],RP0
.org 0x7150
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:78      LDXI16 RP0,[RP3+2]
.org 0x7153
    JMP 0x7DF1 ; ahn8_input2.c:79      JMP L_3
.org 0x7156
    CALL 0x0F9A ; ahn8_input2.c:84      CALL c_61686E385F6B6579
.org 0x7159
    STXI16 [RP3+0],RP0 ; ahn8_input2.c:85      STXI16 [RP3+0],RP0
.org 0x715C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:86      LDXI16 RP0,[RP3+0]
.org 0x715F
    LDI16 RP1,0xFFFF ; ahn8_input2.c:87      LDI16 RP1,0xFFFF
.org 0x7163
    CMP16 RP0,RP1 ; ahn8_input2.c:88      CMP16 RP0,RP1
.org 0x7165
    BNE +7 ; ahn8_input2.c:89      BNE L_17
.org 0x7167
    LDI16 RP0,0x0000 ; ahn8_input2.c:91      LDI16 RP0,0x0000
.org 0x716B
    JMP 0x7DF1 ; ahn8_input2.c:92      JMP L_3
.org 0x716E
    LD16 RP0,[0x9B62] ; ahn8_input2.c:95      LD16 RP0,[g_pause_bytes_8]
.org 0x7172
    OR R0,R1 ; ahn8_input2.c:96      OR R0,R1
.org 0x7174
    BEQ +17 ; ahn8_input2.c:97      BEQ L_19
.org 0x7176
    LD16 RP0,[0x9B62] ; ahn8_input2.c:99      LD16 RP0,[g_pause_bytes_8]
.org 0x717A
    MOV16 RP2,RP0 ; ahn8_input2.c:100      MOV16 RP2,RP0
.org 0x717C
    DEC16 RP0 ; ahn8_input2.c:101      DEC16 RP0
.org 0x717E
    ST16 [0x9B62],RP0 ; ahn8_input2.c:102      ST16 [g_pause_bytes_8+0],RP0
.org 0x7182
    MOV16 RP0,RP2 ; ahn8_input2.c:103      MOV16 RP0,RP2
.org 0x7184
    JMP 0x7DEA ; ahn8_input2.c:104      JMP L_14
.org 0x7187
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:108      LDXI16 RP0,[RP3+0]
.org 0x718A
    LDI16 RP1,0x00E1 ; ahn8_input2.c:109      LDI16 RP1,0x00E1
.org 0x718E
    CMP16 RP0,RP1 ; ahn8_input2.c:110      CMP16 RP0,RP1
.org 0x7190
    BNE +27 ; ahn8_input2.c:111      BNE L_22
.org 0x7192
    LDI16 RP0,0x0007 ; ahn8_input2.c:113      LDI16 RP0,0x0007
.org 0x7196
    ST16 [0x9B62],RP0 ; ahn8_input2.c:114      ST16 [g_pause_bytes_8+0],RP0
.org 0x719A
    LDI16 RP0,0x0000 ; ahn8_input2.c:115      LDI16 RP0,0x0000
.org 0x719E
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:116      ST16 [g_release_2+0],RP0
.org 0x71A2
    LDI16 RP0,0x0000 ; ahn8_input2.c:117      LDI16 RP0,0x0000
.org 0x71A6
    ST16 [0x9B5E],RP0 ; ahn8_input2.c:118      ST16 [g_extended_4+0],RP0
.org 0x71AA
    JMP 0x7DEA ; ahn8_input2.c:119      JMP L_14
.org 0x71AD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:123      LDXI16 RP0,[RP3+0]
.org 0x71B0
    LDI16 RP1,0x00E0 ; ahn8_input2.c:124      LDI16 RP1,0x00E0
.org 0x71B4
    CMP16 RP0,RP1 ; ahn8_input2.c:125      CMP16 RP0,RP1
.org 0x71B6
    BNE +11 ; ahn8_input2.c:126      BNE L_25
.org 0x71B8
    LDI16 RP0,0x0001 ; ahn8_input2.c:128      LDI16 RP0,0x0001
.org 0x71BC
    ST16 [0x9B5E],RP0 ; ahn8_input2.c:129      ST16 [g_extended_4+0],RP0
.org 0x71C0
    JMP 0x7DEA ; ahn8_input2.c:130      JMP L_14
.org 0x71C3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:134      LDXI16 RP0,[RP3+0]
.org 0x71C6
    LDI16 RP1,0x00F0 ; ahn8_input2.c:135      LDI16 RP1,0x00F0
.org 0x71CA
    CMP16 RP0,RP1 ; ahn8_input2.c:136      CMP16 RP0,RP1
.org 0x71CC
    BNE +11 ; ahn8_input2.c:137      BNE L_28
.org 0x71CE
    LDI16 RP0,0x0001 ; ahn8_input2.c:139      LDI16 RP0,0x0001
.org 0x71D2
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:140      ST16 [g_release_2+0],RP0
.org 0x71D6
    JMP 0x7DEA ; ahn8_input2.c:141      JMP L_14
.org 0x71D9
    LD16 RP0,[0x9B5E] ; ahn8_input2.c:145      LD16 RP0,[g_extended_4]
.org 0x71DD
    OR R0,R1 ; ahn8_input2.c:146      OR R0,R1
.org 0x71DF
    BNE +3 ; ahn8_input2.c:147      BNE +3
.org 0x71E1
    JMP 0x7334 ; ahn8_input2.c:148      JMP L_31
.org 0x71E4
    LDI16 RP0,0x0000 ; ahn8_input2.c:150      LDI16 RP0,0x0000
.org 0x71E8
    ST16 [0x9B5E],RP0 ; ahn8_input2.c:151      ST16 [g_extended_4+0],RP0
.org 0x71EC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:153      LDXI16 RP0,[RP3+0]
.org 0x71EF
    LDI16 RP1,0x0011 ; ahn8_input2.c:154      LDI16 RP1,0x0011
.org 0x71F3
    CMP16 RP0,RP1 ; ahn8_input2.c:155      CMP16 RP0,RP1
.org 0x71F5
    BNE +43 ; ahn8_input2.c:156      BNE L_34
.org 0x71F7
    LD16 RP0,[0x9B5C] ; ahn8_input2.c:158      LD16 RP0,[g_release_2]
.org 0x71FB
    OR R0,R1 ; ahn8_input2.c:159      OR R0,R1
.org 0x71FD
    BEQ +13 ; ahn8_input2.c:160      BEQ L_37
.org 0x71FF
    LD16 RP0,[0x9B66] ; ahn8_input2.c:162      LD16 RP0,[g_mods_12]
.org 0x7203
    ANDI R0,0xEF ; ahn8_input2.c:163      ANDI R0,239
.org 0x7206
    ST16 [0x9B66],RP0 ; ahn8_input2.c:164      ST16 [g_mods_12+0],RP0
.org 0x720A
    JR +11 ; ahn8_input2.c:165      JR L_38
.org 0x720C
    LD16 RP0,[0x9B66] ; ahn8_input2.c:167      LD16 RP0,[g_mods_12]
.org 0x7210
    ORI R0,0x10 ; ahn8_input2.c:168      ORI R0,16
.org 0x7213
    ST16 [0x9B66],RP0 ; ahn8_input2.c:169      ST16 [g_mods_12+0],RP0
.org 0x7217
    LDI16 RP0,0x0000 ; ahn8_input2.c:171      LDI16 RP0,0x0000
.org 0x721B
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:172      ST16 [g_release_2+0],RP0
.org 0x721F
    JMP 0x7DEA ; ahn8_input2.c:173      JMP L_14
.org 0x7222
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:177      LDXI16 RP0,[RP3+0]
.org 0x7225
    LDI16 RP1,0x0014 ; ahn8_input2.c:178      LDI16 RP1,0x0014
.org 0x7229
    CMP16 RP0,RP1 ; ahn8_input2.c:179      CMP16 RP0,RP1
.org 0x722B
    BNE +43 ; ahn8_input2.c:180      BNE L_39
.org 0x722D
    LD16 RP0,[0x9B5C] ; ahn8_input2.c:182      LD16 RP0,[g_release_2]
.org 0x7231
    OR R0,R1 ; ahn8_input2.c:183      OR R0,R1
.org 0x7233
    BEQ +13 ; ahn8_input2.c:184      BEQ L_42
.org 0x7235
    LD16 RP0,[0x9B66] ; ahn8_input2.c:186      LD16 RP0,[g_mods_12]
.org 0x7239
    ANDI R0,0xFB ; ahn8_input2.c:187      ANDI R0,251
.org 0x723C
    ST16 [0x9B66],RP0 ; ahn8_input2.c:188      ST16 [g_mods_12+0],RP0
.org 0x7240
    JR +11 ; ahn8_input2.c:189      JR L_43
.org 0x7242
    LD16 RP0,[0x9B66] ; ahn8_input2.c:191      LD16 RP0,[g_mods_12]
.org 0x7246
    ORI R0,0x04 ; ahn8_input2.c:192      ORI R0,4
.org 0x7249
    ST16 [0x9B66],RP0 ; ahn8_input2.c:193      ST16 [g_mods_12+0],RP0
.org 0x724D
    LDI16 RP0,0x0000 ; ahn8_input2.c:195      LDI16 RP0,0x0000
.org 0x7251
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:196      ST16 [g_release_2+0],RP0
.org 0x7255
    JMP 0x7DEA ; ahn8_input2.c:197      JMP L_14
.org 0x7258
    LD16 RP0,[0x9B5C] ; ahn8_input2.c:201      LD16 RP0,[g_release_2]
.org 0x725C
    OR R0,R1 ; ahn8_input2.c:202      OR R0,R1
.org 0x725E
    BEQ +11 ; ahn8_input2.c:203      BEQ L_44
.org 0x7260
    LDI16 RP0,0x0000 ; ahn8_input2.c:205      LDI16 RP0,0x0000
.org 0x7264
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:206      ST16 [g_release_2+0],RP0
.org 0x7268
    JMP 0x7DEA ; ahn8_input2.c:207      JMP L_14
.org 0x726B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:211      LDXI16 RP0,[RP3+0]
.org 0x726E
    LDI16 RP1,0x006B ; ahn8_input2.c:212      LDI16 RP1,0x006B
.org 0x7272
    CMP16 RP0,RP1 ; ahn8_input2.c:213      CMP16 RP0,RP1
.org 0x7274
    BNE +7 ; ahn8_input2.c:214      BNE L_47
.org 0x7276
    LDI16 RP0,0x0101 ; ahn8_input2.c:216      LDI16 RP0,0x0101
.org 0x727A
    JMP 0x7DF1 ; ahn8_input2.c:217      JMP L_3
.org 0x727D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:219      LDXI16 RP0,[RP3+0]
.org 0x7280
    LDI16 RP1,0x0074 ; ahn8_input2.c:220      LDI16 RP1,0x0074
.org 0x7284
    CMP16 RP0,RP1 ; ahn8_input2.c:221      CMP16 RP0,RP1
.org 0x7286
    BNE +7 ; ahn8_input2.c:222      BNE L_49
.org 0x7288
    LDI16 RP0,0x0102 ; ahn8_input2.c:224      LDI16 RP0,0x0102
.org 0x728C
    JMP 0x7DF1 ; ahn8_input2.c:225      JMP L_3
.org 0x728F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:228      LDXI16 RP0,[RP3+0]
.org 0x7292
    LDI16 RP1,0x0075 ; ahn8_input2.c:229      LDI16 RP1,0x0075
.org 0x7296
    CMP16 RP0,RP1 ; ahn8_input2.c:230      CMP16 RP0,RP1
.org 0x7298
    BNE +7 ; ahn8_input2.c:231      BNE L_51
.org 0x729A
    LDI16 RP0,0x0103 ; ahn8_input2.c:233      LDI16 RP0,0x0103
.org 0x729E
    JMP 0x7DF1 ; ahn8_input2.c:234      JMP L_3
.org 0x72A1
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:236      LDXI16 RP0,[RP3+0]
.org 0x72A4
    LDI16 RP1,0x0072 ; ahn8_input2.c:237      LDI16 RP1,0x0072
.org 0x72A8
    CMP16 RP0,RP1 ; ahn8_input2.c:238      CMP16 RP0,RP1
.org 0x72AA
    BNE +7 ; ahn8_input2.c:239      BNE L_53
.org 0x72AC
    LDI16 RP0,0x0104 ; ahn8_input2.c:241      LDI16 RP0,0x0104
.org 0x72B0
    JMP 0x7DF1 ; ahn8_input2.c:242      JMP L_3
.org 0x72B3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:245      LDXI16 RP0,[RP3+0]
.org 0x72B6
    LDI16 RP1,0x006C ; ahn8_input2.c:246      LDI16 RP1,0x006C
.org 0x72BA
    CMP16 RP0,RP1 ; ahn8_input2.c:247      CMP16 RP0,RP1
.org 0x72BC
    BNE +7 ; ahn8_input2.c:248      BNE L_55
.org 0x72BE
    LDI16 RP0,0x0105 ; ahn8_input2.c:250      LDI16 RP0,0x0105
.org 0x72C2
    JMP 0x7DF1 ; ahn8_input2.c:251      JMP L_3
.org 0x72C5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:253      LDXI16 RP0,[RP3+0]
.org 0x72C8
    LDI16 RP1,0x0069 ; ahn8_input2.c:254      LDI16 RP1,0x0069
.org 0x72CC
    CMP16 RP0,RP1 ; ahn8_input2.c:255      CMP16 RP0,RP1
.org 0x72CE
    BNE +7 ; ahn8_input2.c:256      BNE L_57
.org 0x72D0
    LDI16 RP0,0x0106 ; ahn8_input2.c:258      LDI16 RP0,0x0106
.org 0x72D4
    JMP 0x7DF1 ; ahn8_input2.c:259      JMP L_3
.org 0x72D7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:262      LDXI16 RP0,[RP3+0]
.org 0x72DA
    LDI16 RP1,0x0070 ; ahn8_input2.c:263      LDI16 RP1,0x0070
.org 0x72DE
    CMP16 RP0,RP1 ; ahn8_input2.c:264      CMP16 RP0,RP1
.org 0x72E0
    BNE +7 ; ahn8_input2.c:265      BNE L_59
.org 0x72E2
    LDI16 RP0,0x010B ; ahn8_input2.c:267      LDI16 RP0,0x010B
.org 0x72E6
    JMP 0x7DF1 ; ahn8_input2.c:268      JMP L_3
.org 0x72E9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:270      LDXI16 RP0,[RP3+0]
.org 0x72EC
    LDI16 RP1,0x007D ; ahn8_input2.c:271      LDI16 RP1,0x007D
.org 0x72F0
    CMP16 RP0,RP1 ; ahn8_input2.c:272      CMP16 RP0,RP1
.org 0x72F2
    BNE +7 ; ahn8_input2.c:273      BNE L_61
.org 0x72F4
    LDI16 RP0,0x010C ; ahn8_input2.c:275      LDI16 RP0,0x010C
.org 0x72F8
    JMP 0x7DF1 ; ahn8_input2.c:276      JMP L_3
.org 0x72FB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:278      LDXI16 RP0,[RP3+0]
.org 0x72FE
    LDI16 RP1,0x007A ; ahn8_input2.c:279      LDI16 RP1,0x007A
.org 0x7302
    CMP16 RP0,RP1 ; ahn8_input2.c:280      CMP16 RP0,RP1
.org 0x7304
    BNE +7 ; ahn8_input2.c:281      BNE L_63
.org 0x7306
    LDI16 RP0,0x010D ; ahn8_input2.c:283      LDI16 RP0,0x010D
.org 0x730A
    JMP 0x7DF1 ; ahn8_input2.c:284      JMP L_3
.org 0x730D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:287      LDXI16 RP0,[RP3+0]
.org 0x7310
    LDI16 RP1,0x0071 ; ahn8_input2.c:288      LDI16 RP1,0x0071
.org 0x7314
    CMP16 RP0,RP1 ; ahn8_input2.c:289      CMP16 RP0,RP1
.org 0x7316
    BNE +7 ; ahn8_input2.c:290      BNE L_65
.org 0x7318
    LDI16 RP0,0x0107 ; ahn8_input2.c:292      LDI16 RP0,0x0107
.org 0x731C
    JMP 0x7DF1 ; ahn8_input2.c:293      JMP L_3
.org 0x731F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:295      LDXI16 RP0,[RP3+0]
.org 0x7322
    LDI16 RP1,0x005A ; ahn8_input2.c:296      LDI16 RP1,0x005A
.org 0x7326
    CMP16 RP0,RP1 ; ahn8_input2.c:297      CMP16 RP0,RP1
.org 0x7328
    BNE +7 ; ahn8_input2.c:298      BNE L_67
.org 0x732A
    LDI16 RP0,0x000A ; ahn8_input2.c:300      LDI16 RP0,0x000A
.org 0x732E
    JMP 0x7DF1 ; ahn8_input2.c:301      JMP L_3
.org 0x7331
    JMP 0x7DEA ; ahn8_input2.c:304      JMP L_14
.org 0x7334
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:308      LDXI16 RP0,[RP3+0]
.org 0x7337
    LDI16 RP1,0x0012 ; ahn8_input2.c:309      LDI16 RP1,0x0012
.org 0x733B
    CMP16 RP0,RP1 ; ahn8_input2.c:310      CMP16 RP0,RP1
.org 0x733D
    BEQ +31 ; ahn8_input2.c:311      BEQ L_71
.org 0x733F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:313      LDXI16 RP0,[RP3+0]
.org 0x7342
    LDI16 RP1,0x0059 ; ahn8_input2.c:314      LDI16 RP1,0x0059
.org 0x7346
    CMP16 RP0,RP1 ; ahn8_input2.c:315      CMP16 RP0,RP1
.org 0x7348
    LDI16 RP0,0x0001 ; ahn8_input2.c:316      LDI16 RP0,1
.org 0x734C
    BEQ +4 ; ahn8_input2.c:317      BEQ +4
.org 0x734E
    LDI16 RP0,0x0000 ; ahn8_input2.c:318      LDI16 RP0,0
.org 0x7352
    OR R0,R1 ; ahn8_input2.c:319      OR R0,R1
.org 0x7354
    LDI16 RP0,0x0000 ; ahn8_input2.c:320      LDI16 RP0,0
.org 0x7358
    BEQ +2 ; ahn8_input2.c:321      BEQ +2
.org 0x735A
    INC16 RP0 ; ahn8_input2.c:322      INC16 RP0
.org 0x735C
    JR +4 ; ahn8_input2.c:323      JR L_72
.org 0x735E
    LDI16 RP0,0x0001 ; ahn8_input2.c:325      LDI16 RP0,1
.org 0x7362
    OR R0,R1 ; ahn8_input2.c:327      OR R0,R1
.org 0x7364
    BEQ +85 ; ahn8_input2.c:328      BEQ L_69
.org 0x7366
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:331      LDXI16 RP0,[RP3+0]
.org 0x7369
    LDI16 RP1,0x0012 ; ahn8_input2.c:332      LDI16 RP1,0x0012
.org 0x736D
    CMP16 RP0,RP1 ; ahn8_input2.c:333      CMP16 RP0,RP1
.org 0x736F
    BNE +6 ; ahn8_input2.c:334      BNE L_74
.org 0x7371
    LDI16 RP0,0x0001 ; ahn8_input2.c:336      LDI16 RP0,0x0001
.org 0x7375
    JR +4 ; ahn8_input2.c:337      JR L_75
.org 0x7377
    LDI16 RP0,0x0002 ; ahn8_input2.c:339      LDI16 RP0,0x0002
.org 0x737B
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:341      STXI16 [RP3+2],RP0
.org 0x737E
    LD16 RP0,[0x9B5C] ; ahn8_input2.c:342      LD16 RP0,[g_release_2]
.org 0x7382
    OR R0,R1 ; ahn8_input2.c:343      OR R0,R1
.org 0x7384
    BEQ +27 ; ahn8_input2.c:344      BEQ L_76
.org 0x7386
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:346      LD16 RP0,[g_shift_0]
.org 0x738A
    PUSH16 RP0 ; ahn8_input2.c:347      PUSH16 RP0
.org 0x738C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:348      LDXI16 RP0,[RP3+2]
.org 0x738F
    NOT R0 ; ahn8_input2.c:349      NOT R0
.org 0x7391
    NOT R1 ; ahn8_input2.c:350      NOT R1
.org 0x7393
    MOV16 RP1,RP0 ; ahn8_input2.c:351      MOV16 RP1,RP0
.org 0x7395
    POP16 RP0 ; ahn8_input2.c:352      POP16 RP0
.org 0x7397
    AND R0,R2 ; ahn8_input2.c:353      AND R0,R2
.org 0x7399
    AND R1,R3 ; ahn8_input2.c:354      AND R1,R3
.org 0x739B
    ST16 [0x9B5A],RP0 ; ahn8_input2.c:355      ST16 [g_shift_0+0],RP0
.org 0x739F
    JR +15 ; ahn8_input2.c:356      JR L_77
.org 0x73A1
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:358      LD16 RP0,[g_shift_0]
.org 0x73A5
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:359      LDXI16 RP1,[RP3+2]
.org 0x73A8
    OR R0,R2 ; ahn8_input2.c:360      OR R0,R2
.org 0x73AA
    OR R1,R3 ; ahn8_input2.c:361      OR R1,R3
.org 0x73AC
    ST16 [0x9B5A],RP0 ; ahn8_input2.c:362      ST16 [g_shift_0+0],RP0
.org 0x73B0
    LDI16 RP0,0x0000 ; ahn8_input2.c:365      LDI16 RP0,0x0000
.org 0x73B4
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:366      ST16 [g_release_2+0],RP0
.org 0x73B8
    JMP 0x7DEA ; ahn8_input2.c:367      JMP L_14
.org 0x73BB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:371      LDXI16 RP0,[RP3+0]
.org 0x73BE
    LDI16 RP1,0x0014 ; ahn8_input2.c:372      LDI16 RP1,0x0014
.org 0x73C2
    CMP16 RP0,RP1 ; ahn8_input2.c:373      CMP16 RP0,RP1
.org 0x73C4
    BEQ +31 ; ahn8_input2.c:374      BEQ L_80
.org 0x73C6
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:376      LDXI16 RP0,[RP3+0]
.org 0x73C9
    LDI16 RP1,0x0011 ; ahn8_input2.c:377      LDI16 RP1,0x0011
.org 0x73CD
    CMP16 RP0,RP1 ; ahn8_input2.c:378      CMP16 RP0,RP1
.org 0x73CF
    LDI16 RP0,0x0001 ; ahn8_input2.c:379      LDI16 RP0,1
.org 0x73D3
    BEQ +4 ; ahn8_input2.c:380      BEQ +4
.org 0x73D5
    LDI16 RP0,0x0000 ; ahn8_input2.c:381      LDI16 RP0,0
.org 0x73D9
    OR R0,R1 ; ahn8_input2.c:382      OR R0,R1
.org 0x73DB
    LDI16 RP0,0x0000 ; ahn8_input2.c:383      LDI16 RP0,0
.org 0x73DF
    BEQ +2 ; ahn8_input2.c:384      BEQ +2
.org 0x73E1
    INC16 RP0 ; ahn8_input2.c:385      INC16 RP0
.org 0x73E3
    JR +4 ; ahn8_input2.c:386      JR L_81
.org 0x73E5
    LDI16 RP0,0x0001 ; ahn8_input2.c:388      LDI16 RP0,1
.org 0x73E9
    OR R0,R1 ; ahn8_input2.c:390      OR R0,R1
.org 0x73EB
    BEQ +85 ; ahn8_input2.c:391      BEQ L_78
.org 0x73ED
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:393      LDXI16 RP0,[RP3+0]
.org 0x73F0
    LDI16 RP1,0x0014 ; ahn8_input2.c:394      LDI16 RP1,0x0014
.org 0x73F4
    CMP16 RP0,RP1 ; ahn8_input2.c:395      CMP16 RP0,RP1
.org 0x73F6
    BNE +6 ; ahn8_input2.c:396      BNE L_83
.org 0x73F8
    LDI16 RP0,0x0004 ; ahn8_input2.c:398      LDI16 RP0,0x0004
.org 0x73FC
    JR +4 ; ahn8_input2.c:399      JR L_84
.org 0x73FE
    LDI16 RP0,0x0008 ; ahn8_input2.c:401      LDI16 RP0,0x0008
.org 0x7402
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:403      STXI16 [RP3+2],RP0
.org 0x7405
    LD16 RP0,[0x9B5C] ; ahn8_input2.c:404      LD16 RP0,[g_release_2]
.org 0x7409
    OR R0,R1 ; ahn8_input2.c:405      OR R0,R1
.org 0x740B
    BEQ +27 ; ahn8_input2.c:406      BEQ L_85
.org 0x740D
    LD16 RP0,[0x9B66] ; ahn8_input2.c:408      LD16 RP0,[g_mods_12]
.org 0x7411
    PUSH16 RP0 ; ahn8_input2.c:409      PUSH16 RP0
.org 0x7413
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:410      LDXI16 RP0,[RP3+2]
.org 0x7416
    NOT R0 ; ahn8_input2.c:411      NOT R0
.org 0x7418
    NOT R1 ; ahn8_input2.c:412      NOT R1
.org 0x741A
    MOV16 RP1,RP0 ; ahn8_input2.c:413      MOV16 RP1,RP0
.org 0x741C
    POP16 RP0 ; ahn8_input2.c:414      POP16 RP0
.org 0x741E
    AND R0,R2 ; ahn8_input2.c:415      AND R0,R2
.org 0x7420
    AND R1,R3 ; ahn8_input2.c:416      AND R1,R3
.org 0x7422
    ST16 [0x9B66],RP0 ; ahn8_input2.c:417      ST16 [g_mods_12+0],RP0
.org 0x7426
    JR +15 ; ahn8_input2.c:418      JR L_86
.org 0x7428
    LD16 RP0,[0x9B66] ; ahn8_input2.c:420      LD16 RP0,[g_mods_12]
.org 0x742C
    LDXI16 RP1,[RP3+2] ; ahn8_input2.c:421      LDXI16 RP1,[RP3+2]
.org 0x742F
    OR R0,R2 ; ahn8_input2.c:422      OR R0,R2
.org 0x7431
    OR R1,R3 ; ahn8_input2.c:423      OR R1,R3
.org 0x7433
    ST16 [0x9B66],RP0 ; ahn8_input2.c:424      ST16 [g_mods_12+0],RP0
.org 0x7437
    LDI16 RP0,0x0000 ; ahn8_input2.c:426      LDI16 RP0,0x0000
.org 0x743B
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:427      ST16 [g_release_2+0],RP0
.org 0x743F
    JMP 0x7DEA ; ahn8_input2.c:428      JMP L_14
.org 0x7442
    LD16 RP0,[0x9B5C] ; ahn8_input2.c:432      LD16 RP0,[g_release_2]
.org 0x7446
    OR R0,R1 ; ahn8_input2.c:433      OR R0,R1
.org 0x7448
    BEQ +11 ; ahn8_input2.c:434      BEQ L_87
.org 0x744A
    LDI16 RP0,0x0000 ; ahn8_input2.c:436      LDI16 RP0,0x0000
.org 0x744E
    ST16 [0x9B5C],RP0 ; ahn8_input2.c:437      ST16 [g_release_2+0],RP0
.org 0x7452
    JMP 0x7DEA ; ahn8_input2.c:438      JMP L_14
.org 0x7455
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:442      LDXI16 RP0,[RP3+0]
.org 0x7458
    LDI16 RP1,0x0058 ; ahn8_input2.c:443      LDI16 RP1,0x0058
.org 0x745C
    CMP16 RP0,RP1 ; ahn8_input2.c:444      CMP16 RP0,RP1
.org 0x745E
    BNE +21 ; ahn8_input2.c:445      BNE L_90
.org 0x7460
    LD16 RP0,[0x9B60] ; ahn8_input2.c:447      LD16 RP0,[g_caps_6]
.org 0x7464
    OR R0,R1 ; ahn8_input2.c:448      OR R0,R1
.org 0x7466
    LDI16 RP0,0x0000 ; ahn8_input2.c:449      LDI16 RP0,0
.org 0x746A
    BNE +2 ; ahn8_input2.c:450      BNE +2
.org 0x746C
    INC16 RP0 ; ahn8_input2.c:451      INC16 RP0
.org 0x746E
    ST16 [0x9B60],RP0 ; ahn8_input2.c:452      ST16 [g_caps_6+0],RP0
.org 0x7472
    JMP 0x7DEA ; ahn8_input2.c:453      JMP L_14
.org 0x7475
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:457      LDXI16 RP0,[RP3+0]
.org 0x7478
    LDI16 RP1,0x0005 ; ahn8_input2.c:458      LDI16 RP1,0x0005
.org 0x747C
    CMP16 RP0,RP1 ; ahn8_input2.c:459      CMP16 RP0,RP1
.org 0x747E
    BNE +7 ; ahn8_input2.c:460      BNE L_93
.org 0x7480
    LDI16 RP0,0x0109 ; ahn8_input2.c:462      LDI16 RP0,0x0109
.org 0x7484
    JMP 0x7DF1 ; ahn8_input2.c:463      JMP L_3
.org 0x7487
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:465      LDXI16 RP0,[RP3+0]
.org 0x748A
    LDI16 RP1,0x0004 ; ahn8_input2.c:466      LDI16 RP1,0x0004
.org 0x748E
    CMP16 RP0,RP1 ; ahn8_input2.c:467      CMP16 RP0,RP1
.org 0x7490
    BNE +7 ; ahn8_input2.c:468      BNE L_95
.org 0x7492
    LDI16 RP0,0x010A ; ahn8_input2.c:470      LDI16 RP0,0x010A
.org 0x7496
    JMP 0x7DF1 ; ahn8_input2.c:471      JMP L_3
.org 0x7499
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:474      LDXI16 RP0,[RP3+0]
.org 0x749C
    LDI16 RP1,0x0006 ; ahn8_input2.c:475      LDI16 RP1,0x0006
.org 0x74A0
    CMP16 RP0,RP1 ; ahn8_input2.c:476      CMP16 RP0,RP1
.org 0x74A2
    BNE +7 ; ahn8_input2.c:477      BNE L_97
.org 0x74A4
    LDI16 RP0,0x0108 ; ahn8_input2.c:479      LDI16 RP0,0x0108
.org 0x74A8
    JMP 0x7DF1 ; ahn8_input2.c:480      JMP L_3
.org 0x74AB
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:483      LDXI16 RP0,[RP3+0]
.org 0x74AE
    LDI16 RP1,0x000D ; ahn8_input2.c:484      LDI16 RP1,0x000D
.org 0x74B2
    CMP16 RP0,RP1 ; ahn8_input2.c:485      CMP16 RP0,RP1
.org 0x74B4
    BNE +7 ; ahn8_input2.c:486      BNE L_99
.org 0x74B6
    LDI16 RP0,0x0009 ; ahn8_input2.c:488      LDI16 RP0,0x0009
.org 0x74BA
    JMP 0x7DF1 ; ahn8_input2.c:489      JMP L_3
.org 0x74BD
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:492      LDXI16 RP0,[RP3+0]
.org 0x74C0
    LDI16 RP1,0x005A ; ahn8_input2.c:493      LDI16 RP1,0x005A
.org 0x74C4
    CMP16 RP0,RP1 ; ahn8_input2.c:494      CMP16 RP0,RP1
.org 0x74C6
    BNE +7 ; ahn8_input2.c:495      BNE L_101
.org 0x74C8
    LDI16 RP0,0x000A ; ahn8_input2.c:497      LDI16 RP0,0x000A
.org 0x74CC
    JMP 0x7DF1 ; ahn8_input2.c:498      JMP L_3
.org 0x74CF
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:501      LDXI16 RP0,[RP3+0]
.org 0x74D2
    LDI16 RP1,0x0066 ; ahn8_input2.c:502      LDI16 RP1,0x0066
.org 0x74D6
    CMP16 RP0,RP1 ; ahn8_input2.c:503      CMP16 RP0,RP1
.org 0x74D8
    BNE +7 ; ahn8_input2.c:504      BNE L_103
.org 0x74DA
    LDI16 RP0,0x0008 ; ahn8_input2.c:506      LDI16 RP0,0x0008
.org 0x74DE
    JMP 0x7DF1 ; ahn8_input2.c:507      JMP L_3
.org 0x74E1
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:510      LDXI16 RP0,[RP3+0]
.org 0x74E4
    LDI16 RP1,0x0076 ; ahn8_input2.c:511      LDI16 RP1,0x0076
.org 0x74E8
    CMP16 RP0,RP1 ; ahn8_input2.c:512      CMP16 RP0,RP1
.org 0x74EA
    BNE +7 ; ahn8_input2.c:513      BNE L_105
.org 0x74EC
    LDI16 RP0,0x001B ; ahn8_input2.c:515      LDI16 RP0,0x001B
.org 0x74F0
    JMP 0x7DF1 ; ahn8_input2.c:516      JMP L_3
.org 0x74F3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:519      LDXI16 RP0,[RP3+0]
.org 0x74F6
    LDI16 RP1,0x0080 ; ahn8_input2.c:520      LDI16 RP1,0x0080
.org 0x74FA
    CMP16 RP0,RP1 ; ahn8_input2.c:521      CMP16 RP0,RP1
.org 0x74FC
    BLO +3 ; ahn8_input2.c:522      BLO L_107
.org 0x74FE
    JMP 0x7DEA ; ahn8_input2.c:524      JMP L_14
.org 0x7501
    LDI16 RP0,0x9B6C ; ahn8_input2.c:527      LDI16 RP0,g_normal_18
.org 0x7505
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:528      LDXI16 RP1,[RP3+0]
.org 0x7508
    ADD16 RP0,RP1 ; ahn8_input2.c:529      ADD16 RP0,RP1
.org 0x750A
    LDX R0,[RP0] ; ahn8_input2.c:530      LDX R0,[RP0]
.org 0x750C
    LDI R1,0x00 ; ahn8_input2.c:531      LDI R1,0
.org 0x750F
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:532      STXI16 [RP3+2],RP0
.org 0x7512
    LD16 RP0,[0x9B64] ; ahn8_input2.c:534      LD16 RP0,[g_layout_10]
.org 0x7516
    LDI16 RP1,0x0002 ; ahn8_input2.c:535      LDI16 RP1,0x0002
.org 0x751A
    CMP16 RP0,RP1 ; ahn8_input2.c:536      CMP16 RP0,RP1
.org 0x751C
    BNE +58 ; ahn8_input2.c:537      BNE L_111
.org 0x751E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:539      LDXI16 RP0,[RP3+0]
.org 0x7521
    LDI16 RP1,0x001A ; ahn8_input2.c:540      LDI16 RP1,0x001A
.org 0x7525
    CMP16 RP0,RP1 ; ahn8_input2.c:541      CMP16 RP0,RP1
.org 0x7527
    BEQ +31 ; ahn8_input2.c:542      BEQ L_113
.org 0x7529
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:544      LDXI16 RP0,[RP3+0]
.org 0x752C
    LDI16 RP1,0x0035 ; ahn8_input2.c:545      LDI16 RP1,0x0035
.org 0x7530
    CMP16 RP0,RP1 ; ahn8_input2.c:546      CMP16 RP0,RP1
.org 0x7532
    LDI16 RP0,0x0001 ; ahn8_input2.c:547      LDI16 RP0,1
.org 0x7536
    BEQ +4 ; ahn8_input2.c:548      BEQ +4
.org 0x7538
    LDI16 RP0,0x0000 ; ahn8_input2.c:549      LDI16 RP0,0
.org 0x753C
    OR R0,R1 ; ahn8_input2.c:550      OR R0,R1
.org 0x753E
    LDI16 RP0,0x0000 ; ahn8_input2.c:551      LDI16 RP0,0
.org 0x7542
    BEQ +2 ; ahn8_input2.c:552      BEQ +2
.org 0x7544
    INC16 RP0 ; ahn8_input2.c:553      INC16 RP0
.org 0x7546
    JR +4 ; ahn8_input2.c:554      JR L_114
.org 0x7548
    LDI16 RP0,0x0001 ; ahn8_input2.c:556      LDI16 RP0,1
.org 0x754C
    OR R0,R1 ; ahn8_input2.c:558      OR R0,R1
.org 0x754E
    LDI16 RP0,0x0000 ; ahn8_input2.c:559      LDI16 RP0,0
.org 0x7552
    BEQ +2 ; ahn8_input2.c:560      BEQ +2
.org 0x7554
    INC16 RP0 ; ahn8_input2.c:561      INC16 RP0
.org 0x7556
    JR +4 ; ahn8_input2.c:562      JR L_112
.org 0x7558
    LDI16 RP0,0x0000 ; ahn8_input2.c:564      LDI16 RP0,0
.org 0x755C
    OR R0,R1 ; ahn8_input2.c:566      OR R0,R1
.org 0x755E
    BEQ +24 ; ahn8_input2.c:567      BEQ L_109
.org 0x7560
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:569      LDXI16 RP0,[RP3+0]
.org 0x7563
    LDI16 RP1,0x001A ; ahn8_input2.c:570      LDI16 RP1,0x001A
.org 0x7567
    CMP16 RP0,RP1 ; ahn8_input2.c:571      CMP16 RP0,RP1
.org 0x7569
    BNE +6 ; ahn8_input2.c:572      BNE L_115
.org 0x756B
    LDI16 RP0,0x0079 ; ahn8_input2.c:574      LDI16 RP0,0x0079
.org 0x756F
    JR +4 ; ahn8_input2.c:575      JR L_116
.org 0x7571
    LDI16 RP0,0x007A ; ahn8_input2.c:577      LDI16 RP0,0x007A
.org 0x7575
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:579      STXI16 [RP3+2],RP0
.org 0x7578
    LD16 RP0,[0x9B64] ; ahn8_input2.c:582      LD16 RP0,[g_layout_10]
.org 0x757C
    LDI16 RP1,0x0001 ; ahn8_input2.c:583      LDI16 RP1,0x0001
.org 0x7580
    CMP16 RP0,RP1 ; ahn8_input2.c:584      CMP16 RP0,RP1
.org 0x7582
    BEQ +3 ; ahn8_input2.c:585      BEQ +3
.org 0x7584
    JMP 0x7861 ; ahn8_input2.c:586      JMP L_117
.org 0x7587
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:588      LDXI16 RP0,[RP3+0]
.org 0x758A
    LDI16 RP1,0x004C ; ahn8_input2.c:589      LDI16 RP1,0x004C
.org 0x758E
    CMP16 RP0,RP1 ; ahn8_input2.c:590      CMP16 RP0,RP1
.org 0x7590
    BNE +41 ; ahn8_input2.c:591      BNE L_120
.org 0x7592
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:593      LD16 RP0,[g_shift_0]
.org 0x7596
    LDI16 RP1,0x0000 ; ahn8_input2.c:594      LDI16 RP1,0x0000
.org 0x759A
    CMP16 RP0,RP1 ; ahn8_input2.c:595      CMP16 RP0,RP1
.org 0x759C
    LDI16 RP0,0x0001 ; ahn8_input2.c:596      LDI16 RP0,1
.org 0x75A0
    BNE +4 ; ahn8_input2.c:597      BNE +4
.org 0x75A2
    LDI16 RP0,0x0000 ; ahn8_input2.c:598      LDI16 RP0,0
.org 0x75A6
    LD16 RP1,[0x9B60] ; ahn8_input2.c:599      LD16 RP1,[g_caps_6]
.org 0x75AA
    CMP16 RP0,RP1 ; ahn8_input2.c:600      CMP16 RP0,RP1
.org 0x75AC
    BEQ +6 ; ahn8_input2.c:601      BEQ L_122
.org 0x75AE
    LDI16 RP0,0x00D1 ; ahn8_input2.c:603      LDI16 RP0,0x00D1
.org 0x75B2
    JR +4 ; ahn8_input2.c:604      JR L_123
.org 0x75B4
    LDI16 RP0,0x00F1 ; ahn8_input2.c:606      LDI16 RP0,0x00F1
.org 0x75B8
    JMP 0x7DF1 ; ahn8_input2.c:608      JMP L_3
.org 0x75BB
    LD16 RP0,[0x9B66] ; ahn8_input2.c:611      LD16 RP0,[g_mods_12]
.org 0x75BF
    ANDI R0,0x10 ; ahn8_input2.c:612      ANDI R0,16
.org 0x75C2
    LDI R1,0x00 ; ahn8_input2.c:613      LDI R1,0
.org 0x75C5
    OR R0,R1 ; ahn8_input2.c:614      OR R0,R1
.org 0x75C7
    BNE +3 ; ahn8_input2.c:615      BNE +3
.org 0x75C9
    JMP 0x765C ; ahn8_input2.c:616      JMP L_124
.org 0x75CC
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:618      LDXI16 RP0,[RP3+0]
.org 0x75CF
    LDI16 RP1,0x001E ; ahn8_input2.c:619      LDI16 RP1,0x001E
.org 0x75D3
    CMP16 RP0,RP1 ; ahn8_input2.c:620      CMP16 RP0,RP1
.org 0x75D5
    BNE +7 ; ahn8_input2.c:621      BNE L_127
.org 0x75D7
    LDI16 RP0,0x0040 ; ahn8_input2.c:623      LDI16 RP0,0x0040
.org 0x75DB
    JMP 0x7DF1 ; ahn8_input2.c:624      JMP L_3
.org 0x75DE
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:626      LDXI16 RP0,[RP3+0]
.org 0x75E1
    LDI16 RP1,0x0026 ; ahn8_input2.c:627      LDI16 RP1,0x0026
.org 0x75E5
    CMP16 RP0,RP1 ; ahn8_input2.c:628      CMP16 RP0,RP1
.org 0x75E7
    BNE +7 ; ahn8_input2.c:629      BNE L_129
.org 0x75E9
    LDI16 RP0,0x0023 ; ahn8_input2.c:631      LDI16 RP0,0x0023
.org 0x75ED
    JMP 0x7DF1 ; ahn8_input2.c:632      JMP L_3
.org 0x75F0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:634      LDXI16 RP0,[RP3+0]
.org 0x75F3
    LDI16 RP1,0x0025 ; ahn8_input2.c:635      LDI16 RP1,0x0025
.org 0x75F7
    CMP16 RP0,RP1 ; ahn8_input2.c:636      CMP16 RP0,RP1
.org 0x75F9
    BNE +7 ; ahn8_input2.c:637      BNE L_131
.org 0x75FB
    LDI16 RP0,0x007E ; ahn8_input2.c:639      LDI16 RP0,0x007E
.org 0x75FF
    JMP 0x7DF1 ; ahn8_input2.c:640      JMP L_3
.org 0x7602
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:643      LDXI16 RP0,[RP3+0]
.org 0x7605
    LDI16 RP1,0x000E ; ahn8_input2.c:644      LDI16 RP1,0x000E
.org 0x7609
    CMP16 RP0,RP1 ; ahn8_input2.c:645      CMP16 RP0,RP1
.org 0x760B
    BNE +7 ; ahn8_input2.c:646      BNE L_133
.org 0x760D
    LDI16 RP0,0x005C ; ahn8_input2.c:648      LDI16 RP0,0x005C
.org 0x7611
    JMP 0x7DF1 ; ahn8_input2.c:649      JMP L_3
.org 0x7614
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:651      LDXI16 RP0,[RP3+0]
.org 0x7617
    LDI16 RP1,0x0054 ; ahn8_input2.c:652      LDI16 RP1,0x0054
.org 0x761B
    CMP16 RP0,RP1 ; ahn8_input2.c:653      CMP16 RP0,RP1
.org 0x761D
    BNE +7 ; ahn8_input2.c:654      BNE L_135
.org 0x761F
    LDI16 RP0,0x005B ; ahn8_input2.c:656      LDI16 RP0,0x005B
.org 0x7623
    JMP 0x7DF1 ; ahn8_input2.c:657      JMP L_3
.org 0x7626
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:659      LDXI16 RP0,[RP3+0]
.org 0x7629
    LDI16 RP1,0x005B ; ahn8_input2.c:660      LDI16 RP1,0x005B
.org 0x762D
    CMP16 RP0,RP1 ; ahn8_input2.c:661      CMP16 RP0,RP1
.org 0x762F
    BNE +7 ; ahn8_input2.c:662      BNE L_137
.org 0x7631
    LDI16 RP0,0x005D ; ahn8_input2.c:664      LDI16 RP0,0x005D
.org 0x7635
    JMP 0x7DF1 ; ahn8_input2.c:665      JMP L_3
.org 0x7638
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:667      LDXI16 RP0,[RP3+0]
.org 0x763B
    LDI16 RP1,0x0052 ; ahn8_input2.c:668      LDI16 RP1,0x0052
.org 0x763F
    CMP16 RP0,RP1 ; ahn8_input2.c:669      CMP16 RP0,RP1
.org 0x7641
    BNE +7 ; ahn8_input2.c:670      BNE L_139
.org 0x7643
    LDI16 RP0,0x007B ; ahn8_input2.c:672      LDI16 RP0,0x007B
.org 0x7647
    JMP 0x7DF1 ; ahn8_input2.c:673      JMP L_3
.org 0x764A
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:675      LDXI16 RP0,[RP3+0]
.org 0x764D
    LDI16 RP1,0x005D ; ahn8_input2.c:676      LDI16 RP1,0x005D
.org 0x7651
    CMP16 RP0,RP1 ; ahn8_input2.c:677      CMP16 RP0,RP1
.org 0x7653
    BNE +7 ; ahn8_input2.c:678      BNE L_141
.org 0x7655
    LDI16 RP0,0x007D ; ahn8_input2.c:680      LDI16 RP0,0x007D
.org 0x7659
    JMP 0x7DF1 ; ahn8_input2.c:681      JMP L_3
.org 0x765C
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:686      LDXI16 RP0,[RP3+0]
.org 0x765F
    LDI16 RP1,0x0052 ; ahn8_input2.c:687      LDI16 RP1,0x0052
.org 0x7663
    CMP16 RP0,RP1 ; ahn8_input2.c:688      CMP16 RP0,RP1
.org 0x7665
    BNE +25 ; ahn8_input2.c:689      BNE L_143
.org 0x7667
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:691      LD16 RP0,[g_shift_0]
.org 0x766B
    OR R0,R1 ; ahn8_input2.c:692      OR R0,R1
.org 0x766D
    BEQ +6 ; ahn8_input2.c:693      BEQ L_146
.org 0x766F
    LDI16 RP0,0x0002 ; ahn8_input2.c:695      LDI16 RP0,0x0002
.org 0x7673
    JR +4 ; ahn8_input2.c:696      JR L_147
.org 0x7675
    LDI16 RP0,0x0001 ; ahn8_input2.c:698      LDI16 RP0,0x0001
.org 0x7679
    ST16 [0x9B68],RP0 ; ahn8_input2.c:700      ST16 [g_dead_14+0],RP0
.org 0x767D
    JMP 0x7DEA ; ahn8_input2.c:701      JMP L_14
.org 0x7680
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:705      LDXI16 RP0,[RP3+0]
.org 0x7683
    LDI16 RP1,0x0054 ; ahn8_input2.c:706      LDI16 RP1,0x0054
.org 0x7687
    CMP16 RP0,RP1 ; ahn8_input2.c:707      CMP16 RP0,RP1
.org 0x7689
    BNE +25 ; ahn8_input2.c:708      BNE L_148
.org 0x768B
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:710      LD16 RP0,[g_shift_0]
.org 0x768F
    OR R0,R1 ; ahn8_input2.c:711      OR R0,R1
.org 0x7691
    BEQ +6 ; ahn8_input2.c:712      BEQ L_151
.org 0x7693
    LDI16 RP0,0x0003 ; ahn8_input2.c:714      LDI16 RP0,0x0003
.org 0x7697
    JR +4 ; ahn8_input2.c:715      JR L_152
.org 0x7699
    LDI16 RP0,0x0004 ; ahn8_input2.c:717      LDI16 RP0,0x0004
.org 0x769D
    ST16 [0x9B68],RP0 ; ahn8_input2.c:719      ST16 [g_dead_14+0],RP0
.org 0x76A1
    JMP 0x7DEA ; ahn8_input2.c:720      JMP L_14
.org 0x76A4
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:724      LDXI16 RP0,[RP3+0]
.org 0x76A7
    LDI16 RP1,0x005D ; ahn8_input2.c:725      LDI16 RP1,0x005D
.org 0x76AB
    CMP16 RP0,RP1 ; ahn8_input2.c:726      CMP16 RP0,RP1
.org 0x76AD
    BNE +41 ; ahn8_input2.c:727      BNE L_153
.org 0x76AF
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:729      LD16 RP0,[g_shift_0]
.org 0x76B3
    LDI16 RP1,0x0000 ; ahn8_input2.c:730      LDI16 RP1,0x0000
.org 0x76B7
    CMP16 RP0,RP1 ; ahn8_input2.c:731      CMP16 RP0,RP1
.org 0x76B9
    LDI16 RP0,0x0001 ; ahn8_input2.c:732      LDI16 RP0,1
.org 0x76BD
    BNE +4 ; ahn8_input2.c:733      BNE +4
.org 0x76BF
    LDI16 RP0,0x0000 ; ahn8_input2.c:734      LDI16 RP0,0
.org 0x76C3
    LD16 RP1,[0x9B60] ; ahn8_input2.c:735      LD16 RP1,[g_caps_6]
.org 0x76C7
    CMP16 RP0,RP1 ; ahn8_input2.c:736      CMP16 RP0,RP1
.org 0x76C9
    BEQ +6 ; ahn8_input2.c:737      BEQ L_155
.org 0x76CB
    LDI16 RP0,0x00C7 ; ahn8_input2.c:739      LDI16 RP0,0x00C7
.org 0x76CF
    JR +4 ; ahn8_input2.c:740      JR L_156
.org 0x76D1
    LDI16 RP0,0x00E7 ; ahn8_input2.c:742      LDI16 RP0,0x00E7
.org 0x76D5
    JMP 0x7DF1 ; ahn8_input2.c:744      JMP L_3
.org 0x76D8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:747      LDXI16 RP0,[RP3+0]
.org 0x76DB
    LDI16 RP1,0x000E ; ahn8_input2.c:748      LDI16 RP1,0x000E
.org 0x76DF
    CMP16 RP0,RP1 ; ahn8_input2.c:749      CMP16 RP0,RP1
.org 0x76E1
    BNE +21 ; ahn8_input2.c:750      BNE L_157
.org 0x76E3
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:752      LD16 RP0,[g_shift_0]
.org 0x76E7
    OR R0,R1 ; ahn8_input2.c:753      OR R0,R1
.org 0x76E9
    BEQ +6 ; ahn8_input2.c:754      BEQ L_159
.org 0x76EB
    LDI16 RP0,0x00AA ; ahn8_input2.c:756      LDI16 RP0,0x00AA
.org 0x76EF
    JR +4 ; ahn8_input2.c:757      JR L_160
.org 0x76F1
    LDI16 RP0,0x00BA ; ahn8_input2.c:759      LDI16 RP0,0x00BA
.org 0x76F5
    JMP 0x7DF1 ; ahn8_input2.c:761      JMP L_3
.org 0x76F8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:764      LDXI16 RP0,[RP3+0]
.org 0x76FB
    LDI16 RP1,0x004E ; ahn8_input2.c:765      LDI16 RP1,0x004E
.org 0x76FF
    CMP16 RP0,RP1 ; ahn8_input2.c:766      CMP16 RP0,RP1
.org 0x7701
    BNE +21 ; ahn8_input2.c:767      BNE L_161
.org 0x7703
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:769      LD16 RP0,[g_shift_0]
.org 0x7707
    OR R0,R1 ; ahn8_input2.c:770      OR R0,R1
.org 0x7709
    BEQ +6 ; ahn8_input2.c:771      BEQ L_163
.org 0x770B
    LDI16 RP0,0x003F ; ahn8_input2.c:773      LDI16 RP0,0x003F
.org 0x770F
    JR +4 ; ahn8_input2.c:774      JR L_164
.org 0x7711
    LDI16 RP0,0x0027 ; ahn8_input2.c:776      LDI16 RP0,0x0027
.org 0x7715
    JMP 0x7DF1 ; ahn8_input2.c:778      JMP L_3
.org 0x7718
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:781      LDXI16 RP0,[RP3+0]
.org 0x771B
    LDI16 RP1,0x0055 ; ahn8_input2.c:782      LDI16 RP1,0x0055
.org 0x771F
    CMP16 RP0,RP1 ; ahn8_input2.c:783      CMP16 RP0,RP1
.org 0x7721
    BNE +21 ; ahn8_input2.c:784      BNE L_165
.org 0x7723
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:786      LD16 RP0,[g_shift_0]
.org 0x7727
    OR R0,R1 ; ahn8_input2.c:787      OR R0,R1
.org 0x7729
    BEQ +6 ; ahn8_input2.c:788      BEQ L_167
.org 0x772B
    LDI16 RP0,0x00BF ; ahn8_input2.c:790      LDI16 RP0,0x00BF
.org 0x772F
    JR +4 ; ahn8_input2.c:791      JR L_168
.org 0x7731
    LDI16 RP0,0x00A1 ; ahn8_input2.c:793      LDI16 RP0,0x00A1
.org 0x7735
    JMP 0x7DF1 ; ahn8_input2.c:795      JMP L_3
.org 0x7738
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:798      LDXI16 RP0,[RP3+0]
.org 0x773B
    LDI16 RP1,0x005B ; ahn8_input2.c:799      LDI16 RP1,0x005B
.org 0x773F
    CMP16 RP0,RP1 ; ahn8_input2.c:800      CMP16 RP0,RP1
.org 0x7741
    BNE +21 ; ahn8_input2.c:801      BNE L_169
.org 0x7743
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:803      LD16 RP0,[g_shift_0]
.org 0x7747
    OR R0,R1 ; ahn8_input2.c:804      OR R0,R1
.org 0x7749
    BEQ +6 ; ahn8_input2.c:805      BEQ L_171
.org 0x774B
    LDI16 RP0,0x002A ; ahn8_input2.c:807      LDI16 RP0,0x002A
.org 0x774F
    JR +4 ; ahn8_input2.c:808      JR L_172
.org 0x7751
    LDI16 RP0,0x002B ; ahn8_input2.c:810      LDI16 RP0,0x002B
.org 0x7755
    JMP 0x7DF1 ; ahn8_input2.c:812      JMP L_3
.org 0x7758
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:815      LDXI16 RP0,[RP3+0]
.org 0x775B
    LDI16 RP1,0x0041 ; ahn8_input2.c:816      LDI16 RP1,0x0041
.org 0x775F
    CMP16 RP0,RP1 ; ahn8_input2.c:817      CMP16 RP0,RP1
.org 0x7761
    BNE +21 ; ahn8_input2.c:818      BNE L_173
.org 0x7763
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:820      LD16 RP0,[g_shift_0]
.org 0x7767
    OR R0,R1 ; ahn8_input2.c:821      OR R0,R1
.org 0x7769
    BEQ +6 ; ahn8_input2.c:822      BEQ L_175
.org 0x776B
    LDI16 RP0,0x003B ; ahn8_input2.c:824      LDI16 RP0,0x003B
.org 0x776F
    JR +4 ; ahn8_input2.c:825      JR L_176
.org 0x7771
    LDI16 RP0,0x002C ; ahn8_input2.c:827      LDI16 RP0,0x002C
.org 0x7775
    JMP 0x7DF1 ; ahn8_input2.c:829      JMP L_3
.org 0x7778
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:832      LDXI16 RP0,[RP3+0]
.org 0x777B
    LDI16 RP1,0x0049 ; ahn8_input2.c:833      LDI16 RP1,0x0049
.org 0x777F
    CMP16 RP0,RP1 ; ahn8_input2.c:834      CMP16 RP0,RP1
.org 0x7781
    BNE +21 ; ahn8_input2.c:835      BNE L_177
.org 0x7783
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:837      LD16 RP0,[g_shift_0]
.org 0x7787
    OR R0,R1 ; ahn8_input2.c:838      OR R0,R1
.org 0x7789
    BEQ +6 ; ahn8_input2.c:839      BEQ L_179
.org 0x778B
    LDI16 RP0,0x003A ; ahn8_input2.c:841      LDI16 RP0,0x003A
.org 0x778F
    JR +4 ; ahn8_input2.c:842      JR L_180
.org 0x7791
    LDI16 RP0,0x002E ; ahn8_input2.c:844      LDI16 RP0,0x002E
.org 0x7795
    JMP 0x7DF1 ; ahn8_input2.c:846      JMP L_3
.org 0x7798
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:849      LDXI16 RP0,[RP3+0]
.org 0x779B
    LDI16 RP1,0x004A ; ahn8_input2.c:850      LDI16 RP1,0x004A
.org 0x779F
    CMP16 RP0,RP1 ; ahn8_input2.c:851      CMP16 RP0,RP1
.org 0x77A1
    BNE +21 ; ahn8_input2.c:852      BNE L_181
.org 0x77A3
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:854      LD16 RP0,[g_shift_0]
.org 0x77A7
    OR R0,R1 ; ahn8_input2.c:855      OR R0,R1
.org 0x77A9
    BEQ +6 ; ahn8_input2.c:856      BEQ L_183
.org 0x77AB
    LDI16 RP0,0x005F ; ahn8_input2.c:858      LDI16 RP0,0x005F
.org 0x77AF
    JR +4 ; ahn8_input2.c:859      JR L_184
.org 0x77B1
    LDI16 RP0,0x002D ; ahn8_input2.c:861      LDI16 RP0,0x002D
.org 0x77B5
    JMP 0x7DF1 ; ahn8_input2.c:863      JMP L_3
.org 0x77B8
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:866      LDXI16 RP0,[RP3+0]
.org 0x77BB
    LDI16 RP1,0x0061 ; ahn8_input2.c:867      LDI16 RP1,0x0061
.org 0x77BF
    CMP16 RP0,RP1 ; ahn8_input2.c:868      CMP16 RP0,RP1
.org 0x77C1
    BNE +21 ; ahn8_input2.c:869      BNE L_185
.org 0x77C3
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:871      LD16 RP0,[g_shift_0]
.org 0x77C7
    OR R0,R1 ; ahn8_input2.c:872      OR R0,R1
.org 0x77C9
    BEQ +6 ; ahn8_input2.c:873      BEQ L_187
.org 0x77CB
    LDI16 RP0,0x003E ; ahn8_input2.c:875      LDI16 RP0,0x003E
.org 0x77CF
    JR +4 ; ahn8_input2.c:876      JR L_188
.org 0x77D1
    LDI16 RP0,0x003C ; ahn8_input2.c:878      LDI16 RP0,0x003C
.org 0x77D5
    JMP 0x7DF1 ; ahn8_input2.c:880      JMP L_3
.org 0x77D8
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:883      LD16 RP0,[g_shift_0]
.org 0x77DC
    OR R0,R1 ; ahn8_input2.c:884      OR R0,R1
.org 0x77DE
    BNE +3 ; ahn8_input2.c:885      BNE +3
.org 0x77E0
    JMP 0x7861 ; ahn8_input2.c:886      JMP L_189
.org 0x77E3
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:888      LDXI16 RP0,[RP3+0]
.org 0x77E6
    LDI16 RP1,0x001E ; ahn8_input2.c:889      LDI16 RP1,0x001E
.org 0x77EA
    CMP16 RP0,RP1 ; ahn8_input2.c:890      CMP16 RP0,RP1
.org 0x77EC
    BNE +7 ; ahn8_input2.c:891      BNE L_192
.org 0x77EE
    LDI16 RP0,0x0022 ; ahn8_input2.c:893      LDI16 RP0,0x0022
.org 0x77F2
    JMP 0x7DF1 ; ahn8_input2.c:894      JMP L_3
.org 0x77F5
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:896      LDXI16 RP0,[RP3+0]
.org 0x77F8
    LDI16 RP1,0x0026 ; ahn8_input2.c:897      LDI16 RP1,0x0026
.org 0x77FC
    CMP16 RP0,RP1 ; ahn8_input2.c:898      CMP16 RP0,RP1
.org 0x77FE
    BNE +7 ; ahn8_input2.c:899      BNE L_194
.org 0x7800
    LDI16 RP0,0x00B7 ; ahn8_input2.c:901      LDI16 RP0,0x00B7
.org 0x7804
    JMP 0x7DF1 ; ahn8_input2.c:902      JMP L_3
.org 0x7807
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:905      LDXI16 RP0,[RP3+0]
.org 0x780A
    LDI16 RP1,0x0036 ; ahn8_input2.c:906      LDI16 RP1,0x0036
.org 0x780E
    CMP16 RP0,RP1 ; ahn8_input2.c:907      CMP16 RP0,RP1
.org 0x7810
    BNE +7 ; ahn8_input2.c:908      BNE L_196
.org 0x7812
    LDI16 RP0,0x0026 ; ahn8_input2.c:910      LDI16 RP0,0x0026
.org 0x7816
    JMP 0x7DF1 ; ahn8_input2.c:911      JMP L_3
.org 0x7819
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:913      LDXI16 RP0,[RP3+0]
.org 0x781C
    LDI16 RP1,0x003D ; ahn8_input2.c:914      LDI16 RP1,0x003D
.org 0x7820
    CMP16 RP0,RP1 ; ahn8_input2.c:915      CMP16 RP0,RP1
.org 0x7822
    BNE +7 ; ahn8_input2.c:916      BNE L_198
.org 0x7824
    LDI16 RP0,0x002F ; ahn8_input2.c:918      LDI16 RP0,0x002F
.org 0x7828
    JMP 0x7DF1 ; ahn8_input2.c:919      JMP L_3
.org 0x782B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:921      LDXI16 RP0,[RP3+0]
.org 0x782E
    LDI16 RP1,0x003E ; ahn8_input2.c:922      LDI16 RP1,0x003E
.org 0x7832
    CMP16 RP0,RP1 ; ahn8_input2.c:923      CMP16 RP0,RP1
.org 0x7834
    BNE +7 ; ahn8_input2.c:924      BNE L_200
.org 0x7836
    LDI16 RP0,0x0028 ; ahn8_input2.c:926      LDI16 RP0,0x0028
.org 0x783A
    JMP 0x7DF1 ; ahn8_input2.c:927      JMP L_3
.org 0x783D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:930      LDXI16 RP0,[RP3+0]
.org 0x7840
    LDI16 RP1,0x0046 ; ahn8_input2.c:931      LDI16 RP1,0x0046
.org 0x7844
    CMP16 RP0,RP1 ; ahn8_input2.c:932      CMP16 RP0,RP1
.org 0x7846
    BNE +7 ; ahn8_input2.c:933      BNE L_202
.org 0x7848
    LDI16 RP0,0x0029 ; ahn8_input2.c:935      LDI16 RP0,0x0029
.org 0x784C
    JMP 0x7DF1 ; ahn8_input2.c:936      JMP L_3
.org 0x784F
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:938      LDXI16 RP0,[RP3+0]
.org 0x7852
    LDI16 RP1,0x0045 ; ahn8_input2.c:939      LDI16 RP1,0x0045
.org 0x7856
    CMP16 RP0,RP1 ; ahn8_input2.c:940      CMP16 RP0,RP1
.org 0x7858
    BNE +7 ; ahn8_input2.c:941      BNE L_204
.org 0x785A
    LDI16 RP0,0x003D ; ahn8_input2.c:943      LDI16 RP0,0x003D
.org 0x785E
    JMP 0x7DF1 ; ahn8_input2.c:944      JMP L_3
.org 0x7861
    LD16 RP0,[0x9B64] ; ahn8_input2.c:951      LD16 RP0,[g_layout_10]
.org 0x7865
    LDI16 RP1,0x0002 ; ahn8_input2.c:952      LDI16 RP1,0x0002
.org 0x7869
    CMP16 RP0,RP1 ; ahn8_input2.c:953      CMP16 RP0,RP1
.org 0x786B
    BEQ +3 ; ahn8_input2.c:954      BEQ +3
.org 0x786D
    JMP 0x79AD ; ahn8_input2.c:955      JMP L_206
.org 0x7870
    LDI16 RP0,0x0000 ; ahn8_input2.c:957      LDI16 RP0,0x0000
.org 0x7874
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:958      STXI16 [RP3+6],RP0
.org 0x7877
    LDI16 RP0,0x0000 ; ahn8_input2.c:960      LDI16 RP0,0x0000
.org 0x787B
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:961      STXI16 [RP3+8],RP0
.org 0x787E
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:964      LDXI16 RP0,[RP3+0]
.org 0x7881
    LDI16 RP1,0x0061 ; ahn8_input2.c:965      LDI16 RP1,0x0061
.org 0x7885
    CMP16 RP0,RP1 ; ahn8_input2.c:966      CMP16 RP0,RP1
.org 0x7887
    BNE +14 ; ahn8_input2.c:967      BNE L_211
.org 0x7889
    LDI16 RP0,0x00ED ; ahn8_input2.c:969      LDI16 RP0,0x00ED
.org 0x788D
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:970      STXI16 [RP3+6],RP0
.org 0x7890
    LDI16 RP0,0x00CD ; ahn8_input2.c:971      LDI16 RP0,0x00CD
.org 0x7894
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:972      STXI16 [RP3+8],RP0
.org 0x7897
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:976      LDXI16 RP0,[RP3+0]
.org 0x789A
    LDI16 RP1,0x000E ; ahn8_input2.c:977      LDI16 RP1,0x000E
.org 0x789E
    CMP16 RP0,RP1 ; ahn8_input2.c:978      CMP16 RP0,RP1
.org 0x78A0
    BNE +21 ; ahn8_input2.c:979      BNE L_214
.org 0x78A2
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:981      LD16 RP0,[g_shift_0]
.org 0x78A6
    OR R0,R1 ; ahn8_input2.c:982      OR R0,R1
.org 0x78A8
    BEQ +6 ; ahn8_input2.c:983      BEQ L_216
.org 0x78AA
    LDI16 RP0,0x00A7 ; ahn8_input2.c:985      LDI16 RP0,0x00A7
.org 0x78AE
    JR +4 ; ahn8_input2.c:986      JR L_217
.org 0x78B0
    LDI16 RP0,0x0030 ; ahn8_input2.c:988      LDI16 RP0,0x0030
.org 0x78B4
    JMP 0x7DF1 ; ahn8_input2.c:990      JMP L_3
.org 0x78B7
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:993      LDXI16 RP0,[RP3+0]
.org 0x78BA
    LDI16 RP1,0x0045 ; ahn8_input2.c:994      LDI16 RP1,0x0045
.org 0x78BE
    CMP16 RP0,RP1 ; ahn8_input2.c:995      CMP16 RP0,RP1
.org 0x78C0
    BNE +14 ; ahn8_input2.c:996      BNE L_218
.org 0x78C2
    LDI16 RP0,0x00F6 ; ahn8_input2.c:998      LDI16 RP0,0x00F6
.org 0x78C6
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:999      STXI16 [RP3+6],RP0
.org 0x78C9
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1000      LDI16 RP0,0x00D6
.org 0x78CD
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1001      STXI16 [RP3+8],RP0
.org 0x78D0
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1005      LDXI16 RP0,[RP3+0]
.org 0x78D3
    LDI16 RP1,0x004E ; ahn8_input2.c:1006      LDI16 RP1,0x004E
.org 0x78D7
    CMP16 RP0,RP1 ; ahn8_input2.c:1007      CMP16 RP0,RP1
.org 0x78D9
    BNE +14 ; ahn8_input2.c:1008      BNE L_221
.org 0x78DB
    LDI16 RP0,0x00FC ; ahn8_input2.c:1010      LDI16 RP0,0x00FC
.org 0x78DF
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1011      STXI16 [RP3+6],RP0
.org 0x78E2
    LDI16 RP0,0x00DC ; ahn8_input2.c:1012      LDI16 RP0,0x00DC
.org 0x78E6
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1013      STXI16 [RP3+8],RP0
.org 0x78E9
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1017      LDXI16 RP0,[RP3+0]
.org 0x78EC
    LDI16 RP1,0x0055 ; ahn8_input2.c:1018      LDI16 RP1,0x0055
.org 0x78F0
    CMP16 RP0,RP1 ; ahn8_input2.c:1019      CMP16 RP0,RP1
.org 0x78F2
    BNE +14 ; ahn8_input2.c:1020      BNE L_224
.org 0x78F4
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1022      LDI16 RP0,0x00F3
.org 0x78F8
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1023      STXI16 [RP3+6],RP0
.org 0x78FB
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1024      LDI16 RP0,0x00D3
.org 0x78FF
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1025      STXI16 [RP3+8],RP0
.org 0x7902
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1029      LDXI16 RP0,[RP3+0]
.org 0x7905
    LDI16 RP1,0x0054 ; ahn8_input2.c:1030      LDI16 RP1,0x0054
.org 0x7909
    CMP16 RP0,RP1 ; ahn8_input2.c:1031      CMP16 RP0,RP1
.org 0x790B
    BNE +14 ; ahn8_input2.c:1032      BNE L_227
.org 0x790D
    LDI16 RP0,0x0081 ; ahn8_input2.c:1034      LDI16 RP0,0x0081
.org 0x7911
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1035      STXI16 [RP3+6],RP0
.org 0x7914
    LDI16 RP0,0x0080 ; ahn8_input2.c:1036      LDI16 RP0,0x0080
.org 0x7918
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1037      STXI16 [RP3+8],RP0
.org 0x791B
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1041      LDXI16 RP0,[RP3+0]
.org 0x791E
    LDI16 RP1,0x005B ; ahn8_input2.c:1042      LDI16 RP1,0x005B
.org 0x7922
    CMP16 RP0,RP1 ; ahn8_input2.c:1043      CMP16 RP0,RP1
.org 0x7924
    BNE +14 ; ahn8_input2.c:1044      BNE L_230
.org 0x7926
    LDI16 RP0,0x00FA ; ahn8_input2.c:1046      LDI16 RP0,0x00FA
.org 0x792A
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1047      STXI16 [RP3+6],RP0
.org 0x792D
    LDI16 RP0,0x00DA ; ahn8_input2.c:1048      LDI16 RP0,0x00DA
.org 0x7931
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1049      STXI16 [RP3+8],RP0
.org 0x7934
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1053      LDXI16 RP0,[RP3+0]
.org 0x7937
    LDI16 RP1,0x004C ; ahn8_input2.c:1054      LDI16 RP1,0x004C
.org 0x793B
    CMP16 RP0,RP1 ; ahn8_input2.c:1055      CMP16 RP0,RP1
.org 0x793D
    BNE +14 ; ahn8_input2.c:1056      BNE L_233
.org 0x793F
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1058      LDI16 RP0,0x00E9
.org 0x7943
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1059      STXI16 [RP3+6],RP0
.org 0x7946
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1060      LDI16 RP0,0x00C9
.org 0x794A
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1061      STXI16 [RP3+8],RP0
.org 0x794D
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1065      LDXI16 RP0,[RP3+0]
.org 0x7950
    LDI16 RP1,0x0052 ; ahn8_input2.c:1066      LDI16 RP1,0x0052
.org 0x7954
    CMP16 RP0,RP1 ; ahn8_input2.c:1067      CMP16 RP0,RP1
.org 0x7956
    BNE +14 ; ahn8_input2.c:1068      BNE L_236
.org 0x7958
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1070      LDI16 RP0,0x00E1
.org 0x795C
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1071      STXI16 [RP3+6],RP0
.org 0x795F
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1072      LDI16 RP0,0x00C1
.org 0x7963
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1073      STXI16 [RP3+8],RP0
.org 0x7966
    LDXI16 RP0,[RP3+0] ; ahn8_input2.c:1077      LDXI16 RP0,[RP3+0]
.org 0x7969
    LDI16 RP1,0x005D ; ahn8_input2.c:1078      LDI16 RP1,0x005D
.org 0x796D
    CMP16 RP0,RP1 ; ahn8_input2.c:1079      CMP16 RP0,RP1
.org 0x796F
    BNE +14 ; ahn8_input2.c:1080      BNE L_239
.org 0x7971
    LDI16 RP0,0x0083 ; ahn8_input2.c:1082      LDI16 RP0,0x0083
.org 0x7975
    STXI16 [RP3+6],RP0 ; ahn8_input2.c:1083      STXI16 [RP3+6],RP0
.org 0x7978
    LDI16 RP0,0x0082 ; ahn8_input2.c:1084      LDI16 RP0,0x0082
.org 0x797C
    STXI16 [RP3+8],RP0 ; ahn8_input2.c:1085      STXI16 [RP3+8],RP0
.org 0x797F
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1089      LDXI16 RP0,[RP3+6]
.org 0x7982
    OR R0,R1 ; ahn8_input2.c:1090      OR R0,R1
.org 0x7984
    BEQ +39 ; ahn8_input2.c:1091      BEQ L_242
.org 0x7986
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:1093      LD16 RP0,[g_shift_0]
.org 0x798A
    LDI16 RP1,0x0000 ; ahn8_input2.c:1094      LDI16 RP1,0x0000
.org 0x798E
    CMP16 RP0,RP1 ; ahn8_input2.c:1095      CMP16 RP0,RP1
.org 0x7990
    LDI16 RP0,0x0001 ; ahn8_input2.c:1096      LDI16 RP0,1
.org 0x7994
    BNE +4 ; ahn8_input2.c:1097      BNE +4
.org 0x7996
    LDI16 RP0,0x0000 ; ahn8_input2.c:1098      LDI16 RP0,0
.org 0x799A
    LD16 RP1,[0x9B60] ; ahn8_input2.c:1099      LD16 RP1,[g_caps_6]
.org 0x799E
    CMP16 RP0,RP1 ; ahn8_input2.c:1100      CMP16 RP0,RP1
.org 0x79A0
    BEQ +5 ; ahn8_input2.c:1101      BEQ L_244
.org 0x79A2
    LDXI16 RP0,[RP3+8] ; ahn8_input2.c:1103      LDXI16 RP0,[RP3+8]
.org 0x79A5
    JR +3 ; ahn8_input2.c:1104      JR L_245
.org 0x79A7
    LDXI16 RP0,[RP3+6] ; ahn8_input2.c:1106      LDXI16 RP0,[RP3+6]
.org 0x79AA
    JMP 0x7DF1 ; ahn8_input2.c:1108      JMP L_3
.org 0x79AD
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1113      LDXI16 RP0,[RP3+2]
.org 0x79B0
    LDI16 RP1,0x0061 ; ahn8_input2.c:1114      LDI16 RP1,0x0061
.org 0x79B4
    CMP16 RP0,RP1 ; ahn8_input2.c:1115      CMP16 RP0,RP1
.org 0x79B6
    BLO +31 ; ahn8_input2.c:1116      BLO L_248
.org 0x79B8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1118      LDXI16 RP0,[RP3+2]
.org 0x79BB
    LDI16 RP1,0x007A ; ahn8_input2.c:1119      LDI16 RP1,0x007A
.org 0x79BF
    CMP16 RP0,RP1 ; ahn8_input2.c:1120      CMP16 RP0,RP1
.org 0x79C1
    LDI16 RP0,0x0001 ; ahn8_input2.c:1121      LDI16 RP0,1
.org 0x79C5
    BLS +4 ; ahn8_input2.c:1122      BLS +4
.org 0x79C7
    LDI16 RP0,0x0000 ; ahn8_input2.c:1123      LDI16 RP0,0
.org 0x79CB
    OR R0,R1 ; ahn8_input2.c:1124      OR R0,R1
.org 0x79CD
    LDI16 RP0,0x0000 ; ahn8_input2.c:1125      LDI16 RP0,0
.org 0x79D1
    BEQ +2 ; ahn8_input2.c:1126      BEQ +2
.org 0x79D3
    INC16 RP0 ; ahn8_input2.c:1127      INC16 RP0
.org 0x79D5
    JR +4 ; ahn8_input2.c:1128      JR L_249
.org 0x79D7
    LDI16 RP0,0x0000 ; ahn8_input2.c:1130      LDI16 RP0,0
.org 0x79DB
    OR R0,R1 ; ahn8_input2.c:1132      OR R0,R1
.org 0x79DD
    BEQ +42 ; ahn8_input2.c:1133      BEQ L_246
.org 0x79DF
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:1135      LD16 RP0,[g_shift_0]
.org 0x79E3
    LDI16 RP1,0x0000 ; ahn8_input2.c:1136      LDI16 RP1,0x0000
.org 0x79E7
    CMP16 RP0,RP1 ; ahn8_input2.c:1137      CMP16 RP0,RP1
.org 0x79E9
    LDI16 RP0,0x0001 ; ahn8_input2.c:1138      LDI16 RP0,1
.org 0x79ED
    BNE +4 ; ahn8_input2.c:1139      BNE +4
.org 0x79EF
    LDI16 RP0,0x0000 ; ahn8_input2.c:1140      LDI16 RP0,0
.org 0x79F3
    LD16 RP1,[0x9B60] ; ahn8_input2.c:1141      LD16 RP1,[g_caps_6]
.org 0x79F7
    CMP16 RP0,RP1 ; ahn8_input2.c:1142      CMP16 RP0,RP1
.org 0x79F9
    BEQ +12 ; ahn8_input2.c:1143      BEQ L_251
.org 0x79FB
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1145      LDXI16 RP0,[RP3+2]
.org 0x79FE
    LDI16 RP1,0x0020 ; ahn8_input2.c:1146      LDI16 RP1,0x0020
.org 0x7A02
    SUB16 RP0,RP1 ; ahn8_input2.c:1147      SUB16 RP0,RP1
.org 0x7A04
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1148      STXI16 [RP3+2],RP0
.org 0x7A07
    JR +25 ; ahn8_input2.c:1151      JR L_247
.org 0x7A09
    LD16 RP0,[0x9B5A] ; ahn8_input2.c:1154      LD16 RP0,[g_shift_0]
.org 0x7A0D
    OR R0,R1 ; ahn8_input2.c:1155      OR R0,R1
.org 0x7A0F
    BEQ +17 ; ahn8_input2.c:1156      BEQ L_253
.org 0x7A11
    LDI16 RP0,0x9BEC ; ahn8_input2.c:1158      LDI16 RP0,g_upper_146
.org 0x7A15
    LDXI16 RP1,[RP3+0] ; ahn8_input2.c:1159      LDXI16 RP1,[RP3+0]
.org 0x7A18
    ADD16 RP0,RP1 ; ahn8_input2.c:1160      ADD16 RP0,RP1
.org 0x7A1A
    LDX R0,[RP0] ; ahn8_input2.c:1161      LDX R0,[RP0]
.org 0x7A1C
    LDI R1,0x00 ; ahn8_input2.c:1162      LDI R1,0
.org 0x7A1F
    STXI16 [RP3+2],RP0 ; ahn8_input2.c:1163      STXI16 [RP3+2],RP0
.org 0x7A22
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1167      LDXI16 RP0,[RP3+2]
.org 0x7A25
    OR R0,R1 ; ahn8_input2.c:1168      OR R0,R1
.org 0x7A27
    BEQ +16 ; ahn8_input2.c:1169      BEQ L_257
.org 0x7A29
    LD16 RP0,[0x9B68] ; ahn8_input2.c:1171      LD16 RP0,[g_dead_14]
.org 0x7A2D
    OR R0,R1 ; ahn8_input2.c:1172      OR R0,R1
.org 0x7A2F
    LDI16 RP0,0x0000 ; ahn8_input2.c:1173      LDI16 RP0,0
.org 0x7A33
    BEQ +2 ; ahn8_input2.c:1174      BEQ +2
.org 0x7A35
    INC16 RP0 ; ahn8_input2.c:1175      INC16 RP0
.org 0x7A37
    JR +4 ; ahn8_input2.c:1176      JR L_258
.org 0x7A39
    LDI16 RP0,0x0000 ; ahn8_input2.c:1178      LDI16 RP0,0
.org 0x7A3D
    OR R0,R1 ; ahn8_input2.c:1180      OR R0,R1
.org 0x7A3F
    BNE +3 ; ahn8_input2.c:1181      BNE +3
.org 0x7A41
    JMP 0x7DDE ; ahn8_input2.c:1182      JMP L_255
.org 0x7A44
    LD16 RP0,[0x9B68] ; ahn8_input2.c:1184      LD16 RP0,[g_dead_14]
.org 0x7A48
    STXI16 [RP3+4],RP0 ; ahn8_input2.c:1185      STXI16 [RP3+4],RP0
.org 0x7A4B
    LDI16 RP0,0x0000 ; ahn8_input2.c:1186      LDI16 RP0,0x0000
.org 0x7A4F
    ST16 [0x9B68],RP0 ; ahn8_input2.c:1187      ST16 [g_dead_14+0],RP0
.org 0x7A53
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1189      LDXI16 RP0,[RP3+2]
.org 0x7A56
    LDI16 RP1,0x0020 ; ahn8_input2.c:1190      LDI16 RP1,0x0020
.org 0x7A5A
    CMP16 RP0,RP1 ; ahn8_input2.c:1191      CMP16 RP0,RP1
.org 0x7A5C
    BNE +58 ; ahn8_input2.c:1192      BNE L_260
.org 0x7A5E
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1194      LDXI16 RP0,[RP3+4]
.org 0x7A61
    LDI16 RP1,0x0001 ; ahn8_input2.c:1195      LDI16 RP1,0x0001
.org 0x7A65
    CMP16 RP0,RP1 ; ahn8_input2.c:1196      CMP16 RP0,RP1
.org 0x7A67
    BNE +6 ; ahn8_input2.c:1197      BNE L_262
.org 0x7A69
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1199      LDI16 RP0,0x00B4
.org 0x7A6D
    JR +38 ; ahn8_input2.c:1200      JR L_263
.org 0x7A6F
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1202      LDXI16 RP0,[RP3+4]
.org 0x7A72
    LDI16 RP1,0x0002 ; ahn8_input2.c:1203      LDI16 RP1,0x0002
.org 0x7A76
    CMP16 RP0,RP1 ; ahn8_input2.c:1204      CMP16 RP0,RP1
.org 0x7A78
    BNE +6 ; ahn8_input2.c:1205      BNE L_264
.org 0x7A7A
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1207      LDI16 RP0,0x00A8
.org 0x7A7E
    JR +21 ; ahn8_input2.c:1208      JR L_265
.org 0x7A80
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1210      LDXI16 RP0,[RP3+4]
.org 0x7A83
    LDI16 RP1,0x0003 ; ahn8_input2.c:1211      LDI16 RP1,0x0003
.org 0x7A87
    CMP16 RP0,RP1 ; ahn8_input2.c:1212      CMP16 RP0,RP1
.org 0x7A89
    BNE +6 ; ahn8_input2.c:1213      BNE L_266
.org 0x7A8B
    LDI16 RP0,0x005E ; ahn8_input2.c:1215      LDI16 RP0,0x005E
.org 0x7A8F
    JR +4 ; ahn8_input2.c:1216      JR L_267
.org 0x7A91
    LDI16 RP0,0x0060 ; ahn8_input2.c:1218      LDI16 RP0,0x0060
.org 0x7A95
    JMP 0x7DF1 ; ahn8_input2.c:1222      JMP L_3
.org 0x7A98
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1225      LDXI16 RP0,[RP3+4]
.org 0x7A9B
    LDI16 RP1,0x0001 ; ahn8_input2.c:1226      LDI16 RP1,0x0001
.org 0x7A9F
    CMP16 RP0,RP1 ; ahn8_input2.c:1227      CMP16 RP0,RP1
.org 0x7AA1
    BEQ +3 ; ahn8_input2.c:1228      BEQ +3
.org 0x7AA3
    JMP 0x7B5A ; ahn8_input2.c:1229      JMP L_268
.org 0x7AA6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1231      LDXI16 RP0,[RP3+2]
.org 0x7AA9
    LDI16 RP1,0x0061 ; ahn8_input2.c:1232      LDI16 RP1,0x0061
.org 0x7AAD
    CMP16 RP0,RP1 ; ahn8_input2.c:1233      CMP16 RP0,RP1
.org 0x7AAF
    BNE +7 ; ahn8_input2.c:1234      BNE L_271
.org 0x7AB1
    LDI16 RP0,0x00E1 ; ahn8_input2.c:1236      LDI16 RP0,0x00E1
.org 0x7AB5
    JMP 0x7DF1 ; ahn8_input2.c:1237      JMP L_3
.org 0x7AB8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1239      LDXI16 RP0,[RP3+2]
.org 0x7ABB
    LDI16 RP1,0x0065 ; ahn8_input2.c:1240      LDI16 RP1,0x0065
.org 0x7ABF
    CMP16 RP0,RP1 ; ahn8_input2.c:1241      CMP16 RP0,RP1
.org 0x7AC1
    BNE +7 ; ahn8_input2.c:1242      BNE L_273
.org 0x7AC3
    LDI16 RP0,0x00E9 ; ahn8_input2.c:1244      LDI16 RP0,0x00E9
.org 0x7AC7
    JMP 0x7DF1 ; ahn8_input2.c:1245      JMP L_3
.org 0x7ACA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1247      LDXI16 RP0,[RP3+2]
.org 0x7ACD
    LDI16 RP1,0x0069 ; ahn8_input2.c:1248      LDI16 RP1,0x0069
.org 0x7AD1
    CMP16 RP0,RP1 ; ahn8_input2.c:1249      CMP16 RP0,RP1
.org 0x7AD3
    BNE +7 ; ahn8_input2.c:1250      BNE L_275
.org 0x7AD5
    LDI16 RP0,0x00ED ; ahn8_input2.c:1252      LDI16 RP0,0x00ED
.org 0x7AD9
    JMP 0x7DF1 ; ahn8_input2.c:1253      JMP L_3
.org 0x7ADC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1255      LDXI16 RP0,[RP3+2]
.org 0x7ADF
    LDI16 RP1,0x006F ; ahn8_input2.c:1256      LDI16 RP1,0x006F
.org 0x7AE3
    CMP16 RP0,RP1 ; ahn8_input2.c:1257      CMP16 RP0,RP1
.org 0x7AE5
    BNE +7 ; ahn8_input2.c:1258      BNE L_277
.org 0x7AE7
    LDI16 RP0,0x00F3 ; ahn8_input2.c:1260      LDI16 RP0,0x00F3
.org 0x7AEB
    JMP 0x7DF1 ; ahn8_input2.c:1261      JMP L_3
.org 0x7AEE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1263      LDXI16 RP0,[RP3+2]
.org 0x7AF1
    LDI16 RP1,0x0075 ; ahn8_input2.c:1264      LDI16 RP1,0x0075
.org 0x7AF5
    CMP16 RP0,RP1 ; ahn8_input2.c:1265      CMP16 RP0,RP1
.org 0x7AF7
    BNE +7 ; ahn8_input2.c:1266      BNE L_279
.org 0x7AF9
    LDI16 RP0,0x00FA ; ahn8_input2.c:1268      LDI16 RP0,0x00FA
.org 0x7AFD
    JMP 0x7DF1 ; ahn8_input2.c:1269      JMP L_3
.org 0x7B00
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1272      LDXI16 RP0,[RP3+2]
.org 0x7B03
    LDI16 RP1,0x0041 ; ahn8_input2.c:1273      LDI16 RP1,0x0041
.org 0x7B07
    CMP16 RP0,RP1 ; ahn8_input2.c:1274      CMP16 RP0,RP1
.org 0x7B09
    BNE +7 ; ahn8_input2.c:1275      BNE L_281
.org 0x7B0B
    LDI16 RP0,0x00C1 ; ahn8_input2.c:1277      LDI16 RP0,0x00C1
.org 0x7B0F
    JMP 0x7DF1 ; ahn8_input2.c:1278      JMP L_3
.org 0x7B12
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1280      LDXI16 RP0,[RP3+2]
.org 0x7B15
    LDI16 RP1,0x0045 ; ahn8_input2.c:1281      LDI16 RP1,0x0045
.org 0x7B19
    CMP16 RP0,RP1 ; ahn8_input2.c:1282      CMP16 RP0,RP1
.org 0x7B1B
    BNE +7 ; ahn8_input2.c:1283      BNE L_283
.org 0x7B1D
    LDI16 RP0,0x00C9 ; ahn8_input2.c:1285      LDI16 RP0,0x00C9
.org 0x7B21
    JMP 0x7DF1 ; ahn8_input2.c:1286      JMP L_3
.org 0x7B24
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1288      LDXI16 RP0,[RP3+2]
.org 0x7B27
    LDI16 RP1,0x0049 ; ahn8_input2.c:1289      LDI16 RP1,0x0049
.org 0x7B2B
    CMP16 RP0,RP1 ; ahn8_input2.c:1290      CMP16 RP0,RP1
.org 0x7B2D
    BNE +7 ; ahn8_input2.c:1291      BNE L_285
.org 0x7B2F
    LDI16 RP0,0x00CD ; ahn8_input2.c:1293      LDI16 RP0,0x00CD
.org 0x7B33
    JMP 0x7DF1 ; ahn8_input2.c:1294      JMP L_3
.org 0x7B36
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1296      LDXI16 RP0,[RP3+2]
.org 0x7B39
    LDI16 RP1,0x004F ; ahn8_input2.c:1297      LDI16 RP1,0x004F
.org 0x7B3D
    CMP16 RP0,RP1 ; ahn8_input2.c:1298      CMP16 RP0,RP1
.org 0x7B3F
    BNE +7 ; ahn8_input2.c:1299      BNE L_287
.org 0x7B41
    LDI16 RP0,0x00D3 ; ahn8_input2.c:1301      LDI16 RP0,0x00D3
.org 0x7B45
    JMP 0x7DF1 ; ahn8_input2.c:1302      JMP L_3
.org 0x7B48
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1304      LDXI16 RP0,[RP3+2]
.org 0x7B4B
    LDI16 RP1,0x0055 ; ahn8_input2.c:1305      LDI16 RP1,0x0055
.org 0x7B4F
    CMP16 RP0,RP1 ; ahn8_input2.c:1306      CMP16 RP0,RP1
.org 0x7B51
    BNE +7 ; ahn8_input2.c:1307      BNE L_289
.org 0x7B53
    LDI16 RP0,0x00DA ; ahn8_input2.c:1309      LDI16 RP0,0x00DA
.org 0x7B57
    JMP 0x7DF1 ; ahn8_input2.c:1310      JMP L_3
.org 0x7B5A
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1315      LDXI16 RP0,[RP3+4]
.org 0x7B5D
    LDI16 RP1,0x0002 ; ahn8_input2.c:1316      LDI16 RP1,0x0002
.org 0x7B61
    CMP16 RP0,RP1 ; ahn8_input2.c:1317      CMP16 RP0,RP1
.org 0x7B63
    BEQ +3 ; ahn8_input2.c:1318      BEQ +3
.org 0x7B65
    JMP 0x7C1C ; ahn8_input2.c:1319      JMP L_291
.org 0x7B68
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1321      LDXI16 RP0,[RP3+2]
.org 0x7B6B
    LDI16 RP1,0x0061 ; ahn8_input2.c:1322      LDI16 RP1,0x0061
.org 0x7B6F
    CMP16 RP0,RP1 ; ahn8_input2.c:1323      CMP16 RP0,RP1
.org 0x7B71
    BNE +7 ; ahn8_input2.c:1324      BNE L_294
.org 0x7B73
    LDI16 RP0,0x00E4 ; ahn8_input2.c:1326      LDI16 RP0,0x00E4
.org 0x7B77
    JMP 0x7DF1 ; ahn8_input2.c:1327      JMP L_3
.org 0x7B7A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1329      LDXI16 RP0,[RP3+2]
.org 0x7B7D
    LDI16 RP1,0x0065 ; ahn8_input2.c:1330      LDI16 RP1,0x0065
.org 0x7B81
    CMP16 RP0,RP1 ; ahn8_input2.c:1331      CMP16 RP0,RP1
.org 0x7B83
    BNE +7 ; ahn8_input2.c:1332      BNE L_296
.org 0x7B85
    LDI16 RP0,0x00EB ; ahn8_input2.c:1334      LDI16 RP0,0x00EB
.org 0x7B89
    JMP 0x7DF1 ; ahn8_input2.c:1335      JMP L_3
.org 0x7B8C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1337      LDXI16 RP0,[RP3+2]
.org 0x7B8F
    LDI16 RP1,0x0069 ; ahn8_input2.c:1338      LDI16 RP1,0x0069
.org 0x7B93
    CMP16 RP0,RP1 ; ahn8_input2.c:1339      CMP16 RP0,RP1
.org 0x7B95
    BNE +7 ; ahn8_input2.c:1340      BNE L_298
.org 0x7B97
    LDI16 RP0,0x00EF ; ahn8_input2.c:1342      LDI16 RP0,0x00EF
.org 0x7B9B
    JMP 0x7DF1 ; ahn8_input2.c:1343      JMP L_3
.org 0x7B9E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1345      LDXI16 RP0,[RP3+2]
.org 0x7BA1
    LDI16 RP1,0x006F ; ahn8_input2.c:1346      LDI16 RP1,0x006F
.org 0x7BA5
    CMP16 RP0,RP1 ; ahn8_input2.c:1347      CMP16 RP0,RP1
.org 0x7BA7
    BNE +7 ; ahn8_input2.c:1348      BNE L_300
.org 0x7BA9
    LDI16 RP0,0x00F6 ; ahn8_input2.c:1350      LDI16 RP0,0x00F6
.org 0x7BAD
    JMP 0x7DF1 ; ahn8_input2.c:1351      JMP L_3
.org 0x7BB0
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1353      LDXI16 RP0,[RP3+2]
.org 0x7BB3
    LDI16 RP1,0x0075 ; ahn8_input2.c:1354      LDI16 RP1,0x0075
.org 0x7BB7
    CMP16 RP0,RP1 ; ahn8_input2.c:1355      CMP16 RP0,RP1
.org 0x7BB9
    BNE +7 ; ahn8_input2.c:1356      BNE L_302
.org 0x7BBB
    LDI16 RP0,0x00FC ; ahn8_input2.c:1358      LDI16 RP0,0x00FC
.org 0x7BBF
    JMP 0x7DF1 ; ahn8_input2.c:1359      JMP L_3
.org 0x7BC2
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1362      LDXI16 RP0,[RP3+2]
.org 0x7BC5
    LDI16 RP1,0x0041 ; ahn8_input2.c:1363      LDI16 RP1,0x0041
.org 0x7BC9
    CMP16 RP0,RP1 ; ahn8_input2.c:1364      CMP16 RP0,RP1
.org 0x7BCB
    BNE +7 ; ahn8_input2.c:1365      BNE L_304
.org 0x7BCD
    LDI16 RP0,0x00C4 ; ahn8_input2.c:1367      LDI16 RP0,0x00C4
.org 0x7BD1
    JMP 0x7DF1 ; ahn8_input2.c:1368      JMP L_3
.org 0x7BD4
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1370      LDXI16 RP0,[RP3+2]
.org 0x7BD7
    LDI16 RP1,0x0045 ; ahn8_input2.c:1371      LDI16 RP1,0x0045
.org 0x7BDB
    CMP16 RP0,RP1 ; ahn8_input2.c:1372      CMP16 RP0,RP1
.org 0x7BDD
    BNE +7 ; ahn8_input2.c:1373      BNE L_306
.org 0x7BDF
    LDI16 RP0,0x00CB ; ahn8_input2.c:1375      LDI16 RP0,0x00CB
.org 0x7BE3
    JMP 0x7DF1 ; ahn8_input2.c:1376      JMP L_3
.org 0x7BE6
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1378      LDXI16 RP0,[RP3+2]
.org 0x7BE9
    LDI16 RP1,0x0049 ; ahn8_input2.c:1379      LDI16 RP1,0x0049
.org 0x7BED
    CMP16 RP0,RP1 ; ahn8_input2.c:1380      CMP16 RP0,RP1
.org 0x7BEF
    BNE +7 ; ahn8_input2.c:1381      BNE L_308
.org 0x7BF1
    LDI16 RP0,0x00CF ; ahn8_input2.c:1383      LDI16 RP0,0x00CF
.org 0x7BF5
    JMP 0x7DF1 ; ahn8_input2.c:1384      JMP L_3
.org 0x7BF8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1386      LDXI16 RP0,[RP3+2]
.org 0x7BFB
    LDI16 RP1,0x004F ; ahn8_input2.c:1387      LDI16 RP1,0x004F
.org 0x7BFF
    CMP16 RP0,RP1 ; ahn8_input2.c:1388      CMP16 RP0,RP1
.org 0x7C01
    BNE +7 ; ahn8_input2.c:1389      BNE L_310
.org 0x7C03
    LDI16 RP0,0x00D6 ; ahn8_input2.c:1391      LDI16 RP0,0x00D6
.org 0x7C07
    JMP 0x7DF1 ; ahn8_input2.c:1392      JMP L_3
.org 0x7C0A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1394      LDXI16 RP0,[RP3+2]
.org 0x7C0D
    LDI16 RP1,0x0055 ; ahn8_input2.c:1395      LDI16 RP1,0x0055
.org 0x7C11
    CMP16 RP0,RP1 ; ahn8_input2.c:1396      CMP16 RP0,RP1
.org 0x7C13
    BNE +7 ; ahn8_input2.c:1397      BNE L_312
.org 0x7C15
    LDI16 RP0,0x00DC ; ahn8_input2.c:1399      LDI16 RP0,0x00DC
.org 0x7C19
    JMP 0x7DF1 ; ahn8_input2.c:1400      JMP L_3
.org 0x7C1C
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1405      LDXI16 RP0,[RP3+4]
.org 0x7C1F
    LDI16 RP1,0x0004 ; ahn8_input2.c:1406      LDI16 RP1,0x0004
.org 0x7C23
    CMP16 RP0,RP1 ; ahn8_input2.c:1407      CMP16 RP0,RP1
.org 0x7C25
    BEQ +3 ; ahn8_input2.c:1408      BEQ +3
.org 0x7C27
    JMP 0x7CDE ; ahn8_input2.c:1409      JMP L_314
.org 0x7C2A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1411      LDXI16 RP0,[RP3+2]
.org 0x7C2D
    LDI16 RP1,0x0061 ; ahn8_input2.c:1412      LDI16 RP1,0x0061
.org 0x7C31
    CMP16 RP0,RP1 ; ahn8_input2.c:1413      CMP16 RP0,RP1
.org 0x7C33
    BNE +7 ; ahn8_input2.c:1414      BNE L_317
.org 0x7C35
    LDI16 RP0,0x00E0 ; ahn8_input2.c:1416      LDI16 RP0,0x00E0
.org 0x7C39
    JMP 0x7DF1 ; ahn8_input2.c:1417      JMP L_3
.org 0x7C3C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1419      LDXI16 RP0,[RP3+2]
.org 0x7C3F
    LDI16 RP1,0x0065 ; ahn8_input2.c:1420      LDI16 RP1,0x0065
.org 0x7C43
    CMP16 RP0,RP1 ; ahn8_input2.c:1421      CMP16 RP0,RP1
.org 0x7C45
    BNE +7 ; ahn8_input2.c:1422      BNE L_319
.org 0x7C47
    LDI16 RP0,0x00E8 ; ahn8_input2.c:1424      LDI16 RP0,0x00E8
.org 0x7C4B
    JMP 0x7DF1 ; ahn8_input2.c:1425      JMP L_3
.org 0x7C4E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1427      LDXI16 RP0,[RP3+2]
.org 0x7C51
    LDI16 RP1,0x0069 ; ahn8_input2.c:1428      LDI16 RP1,0x0069
.org 0x7C55
    CMP16 RP0,RP1 ; ahn8_input2.c:1429      CMP16 RP0,RP1
.org 0x7C57
    BNE +7 ; ahn8_input2.c:1430      BNE L_321
.org 0x7C59
    LDI16 RP0,0x00EC ; ahn8_input2.c:1432      LDI16 RP0,0x00EC
.org 0x7C5D
    JMP 0x7DF1 ; ahn8_input2.c:1433      JMP L_3
.org 0x7C60
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1435      LDXI16 RP0,[RP3+2]
.org 0x7C63
    LDI16 RP1,0x006F ; ahn8_input2.c:1436      LDI16 RP1,0x006F
.org 0x7C67
    CMP16 RP0,RP1 ; ahn8_input2.c:1437      CMP16 RP0,RP1
.org 0x7C69
    BNE +7 ; ahn8_input2.c:1438      BNE L_323
.org 0x7C6B
    LDI16 RP0,0x00F2 ; ahn8_input2.c:1440      LDI16 RP0,0x00F2
.org 0x7C6F
    JMP 0x7DF1 ; ahn8_input2.c:1441      JMP L_3
.org 0x7C72
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1443      LDXI16 RP0,[RP3+2]
.org 0x7C75
    LDI16 RP1,0x0075 ; ahn8_input2.c:1444      LDI16 RP1,0x0075
.org 0x7C79
    CMP16 RP0,RP1 ; ahn8_input2.c:1445      CMP16 RP0,RP1
.org 0x7C7B
    BNE +7 ; ahn8_input2.c:1446      BNE L_325
.org 0x7C7D
    LDI16 RP0,0x00F9 ; ahn8_input2.c:1448      LDI16 RP0,0x00F9
.org 0x7C81
    JMP 0x7DF1 ; ahn8_input2.c:1449      JMP L_3
.org 0x7C84
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1452      LDXI16 RP0,[RP3+2]
.org 0x7C87
    LDI16 RP1,0x0041 ; ahn8_input2.c:1453      LDI16 RP1,0x0041
.org 0x7C8B
    CMP16 RP0,RP1 ; ahn8_input2.c:1454      CMP16 RP0,RP1
.org 0x7C8D
    BNE +7 ; ahn8_input2.c:1455      BNE L_327
.org 0x7C8F
    LDI16 RP0,0x00C0 ; ahn8_input2.c:1457      LDI16 RP0,0x00C0
.org 0x7C93
    JMP 0x7DF1 ; ahn8_input2.c:1458      JMP L_3
.org 0x7C96
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1460      LDXI16 RP0,[RP3+2]
.org 0x7C99
    LDI16 RP1,0x0045 ; ahn8_input2.c:1461      LDI16 RP1,0x0045
.org 0x7C9D
    CMP16 RP0,RP1 ; ahn8_input2.c:1462      CMP16 RP0,RP1
.org 0x7C9F
    BNE +7 ; ahn8_input2.c:1463      BNE L_329
.org 0x7CA1
    LDI16 RP0,0x00C8 ; ahn8_input2.c:1465      LDI16 RP0,0x00C8
.org 0x7CA5
    JMP 0x7DF1 ; ahn8_input2.c:1466      JMP L_3
.org 0x7CA8
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1468      LDXI16 RP0,[RP3+2]
.org 0x7CAB
    LDI16 RP1,0x0049 ; ahn8_input2.c:1469      LDI16 RP1,0x0049
.org 0x7CAF
    CMP16 RP0,RP1 ; ahn8_input2.c:1470      CMP16 RP0,RP1
.org 0x7CB1
    BNE +7 ; ahn8_input2.c:1471      BNE L_331
.org 0x7CB3
    LDI16 RP0,0x00CC ; ahn8_input2.c:1473      LDI16 RP0,0x00CC
.org 0x7CB7
    JMP 0x7DF1 ; ahn8_input2.c:1474      JMP L_3
.org 0x7CBA
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1476      LDXI16 RP0,[RP3+2]
.org 0x7CBD
    LDI16 RP1,0x004F ; ahn8_input2.c:1477      LDI16 RP1,0x004F
.org 0x7CC1
    CMP16 RP0,RP1 ; ahn8_input2.c:1478      CMP16 RP0,RP1
.org 0x7CC3
    BNE +7 ; ahn8_input2.c:1479      BNE L_333
.org 0x7CC5
    LDI16 RP0,0x00D2 ; ahn8_input2.c:1481      LDI16 RP0,0x00D2
.org 0x7CC9
    JMP 0x7DF1 ; ahn8_input2.c:1482      JMP L_3
.org 0x7CCC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1484      LDXI16 RP0,[RP3+2]
.org 0x7CCF
    LDI16 RP1,0x0055 ; ahn8_input2.c:1485      LDI16 RP1,0x0055
.org 0x7CD3
    CMP16 RP0,RP1 ; ahn8_input2.c:1486      CMP16 RP0,RP1
.org 0x7CD5
    BNE +7 ; ahn8_input2.c:1487      BNE L_335
.org 0x7CD7
    LDI16 RP0,0x00D9 ; ahn8_input2.c:1489      LDI16 RP0,0x00D9
.org 0x7CDB
    JMP 0x7DF1 ; ahn8_input2.c:1490      JMP L_3
.org 0x7CDE
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1495      LDXI16 RP0,[RP3+4]
.org 0x7CE1
    LDI16 RP1,0x0003 ; ahn8_input2.c:1496      LDI16 RP1,0x0003
.org 0x7CE5
    CMP16 RP0,RP1 ; ahn8_input2.c:1497      CMP16 RP0,RP1
.org 0x7CE7
    BEQ +3 ; ahn8_input2.c:1498      BEQ +3
.org 0x7CE9
    JMP 0x7D9E ; ahn8_input2.c:1499      JMP L_337
.org 0x7CEC
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1501      LDXI16 RP0,[RP3+2]
.org 0x7CEF
    LDI16 RP1,0x0061 ; ahn8_input2.c:1502      LDI16 RP1,0x0061
.org 0x7CF3
    CMP16 RP0,RP1 ; ahn8_input2.c:1503      CMP16 RP0,RP1
.org 0x7CF5
    BNE +7 ; ahn8_input2.c:1504      BNE L_340
.org 0x7CF7
    LDI16 RP0,0x00E2 ; ahn8_input2.c:1506      LDI16 RP0,0x00E2
.org 0x7CFB
    JMP 0x7DF1 ; ahn8_input2.c:1507      JMP L_3
.org 0x7CFE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1509      LDXI16 RP0,[RP3+2]
.org 0x7D01
    LDI16 RP1,0x0065 ; ahn8_input2.c:1510      LDI16 RP1,0x0065
.org 0x7D05
    CMP16 RP0,RP1 ; ahn8_input2.c:1511      CMP16 RP0,RP1
.org 0x7D07
    BNE +7 ; ahn8_input2.c:1512      BNE L_342
.org 0x7D09
    LDI16 RP0,0x00EA ; ahn8_input2.c:1514      LDI16 RP0,0x00EA
.org 0x7D0D
    JMP 0x7DF1 ; ahn8_input2.c:1515      JMP L_3
.org 0x7D10
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1517      LDXI16 RP0,[RP3+2]
.org 0x7D13
    LDI16 RP1,0x0069 ; ahn8_input2.c:1518      LDI16 RP1,0x0069
.org 0x7D17
    CMP16 RP0,RP1 ; ahn8_input2.c:1519      CMP16 RP0,RP1
.org 0x7D19
    BNE +7 ; ahn8_input2.c:1520      BNE L_344
.org 0x7D1B
    LDI16 RP0,0x00EE ; ahn8_input2.c:1522      LDI16 RP0,0x00EE
.org 0x7D1F
    JMP 0x7DF1 ; ahn8_input2.c:1523      JMP L_3
.org 0x7D22
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1525      LDXI16 RP0,[RP3+2]
.org 0x7D25
    LDI16 RP1,0x006F ; ahn8_input2.c:1526      LDI16 RP1,0x006F
.org 0x7D29
    CMP16 RP0,RP1 ; ahn8_input2.c:1527      CMP16 RP0,RP1
.org 0x7D2B
    BNE +7 ; ahn8_input2.c:1528      BNE L_346
.org 0x7D2D
    LDI16 RP0,0x00F4 ; ahn8_input2.c:1530      LDI16 RP0,0x00F4
.org 0x7D31
    JMP 0x7DF1 ; ahn8_input2.c:1531      JMP L_3
.org 0x7D34
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1533      LDXI16 RP0,[RP3+2]
.org 0x7D37
    LDI16 RP1,0x0075 ; ahn8_input2.c:1534      LDI16 RP1,0x0075
.org 0x7D3B
    CMP16 RP0,RP1 ; ahn8_input2.c:1535      CMP16 RP0,RP1
.org 0x7D3D
    BNE +7 ; ahn8_input2.c:1536      BNE L_348
.org 0x7D3F
    LDI16 RP0,0x00FB ; ahn8_input2.c:1538      LDI16 RP0,0x00FB
.org 0x7D43
    JMP 0x7DF1 ; ahn8_input2.c:1539      JMP L_3
.org 0x7D46
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1542      LDXI16 RP0,[RP3+2]
.org 0x7D49
    LDI16 RP1,0x0041 ; ahn8_input2.c:1543      LDI16 RP1,0x0041
.org 0x7D4D
    CMP16 RP0,RP1 ; ahn8_input2.c:1544      CMP16 RP0,RP1
.org 0x7D4F
    BNE +7 ; ahn8_input2.c:1545      BNE L_350
.org 0x7D51
    LDI16 RP0,0x00C2 ; ahn8_input2.c:1547      LDI16 RP0,0x00C2
.org 0x7D55
    JMP 0x7DF1 ; ahn8_input2.c:1548      JMP L_3
.org 0x7D58
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1550      LDXI16 RP0,[RP3+2]
.org 0x7D5B
    LDI16 RP1,0x0045 ; ahn8_input2.c:1551      LDI16 RP1,0x0045
.org 0x7D5F
    CMP16 RP0,RP1 ; ahn8_input2.c:1552      CMP16 RP0,RP1
.org 0x7D61
    BNE +7 ; ahn8_input2.c:1553      BNE L_352
.org 0x7D63
    LDI16 RP0,0x00CA ; ahn8_input2.c:1555      LDI16 RP0,0x00CA
.org 0x7D67
    JMP 0x7DF1 ; ahn8_input2.c:1556      JMP L_3
.org 0x7D6A
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1558      LDXI16 RP0,[RP3+2]
.org 0x7D6D
    LDI16 RP1,0x0049 ; ahn8_input2.c:1559      LDI16 RP1,0x0049
.org 0x7D71
    CMP16 RP0,RP1 ; ahn8_input2.c:1560      CMP16 RP0,RP1
.org 0x7D73
    BNE +7 ; ahn8_input2.c:1561      BNE L_354
.org 0x7D75
    LDI16 RP0,0x00CE ; ahn8_input2.c:1563      LDI16 RP0,0x00CE
.org 0x7D79
    JMP 0x7DF1 ; ahn8_input2.c:1564      JMP L_3
.org 0x7D7C
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1566      LDXI16 RP0,[RP3+2]
.org 0x7D7F
    LDI16 RP1,0x004F ; ahn8_input2.c:1567      LDI16 RP1,0x004F
.org 0x7D83
    CMP16 RP0,RP1 ; ahn8_input2.c:1568      CMP16 RP0,RP1
.org 0x7D85
    BNE +6 ; ahn8_input2.c:1569      BNE L_356
.org 0x7D87
    LDI16 RP0,0x00D4 ; ahn8_input2.c:1571      LDI16 RP0,0x00D4
.org 0x7D8B
    JR +100 ; ahn8_input2.c:1572      JR L_3
.org 0x7D8D
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1574      LDXI16 RP0,[RP3+2]
.org 0x7D90
    LDI16 RP1,0x0055 ; ahn8_input2.c:1575      LDI16 RP1,0x0055
.org 0x7D94
    CMP16 RP0,RP1 ; ahn8_input2.c:1576      CMP16 RP0,RP1
.org 0x7D96
    BNE +6 ; ahn8_input2.c:1577      BNE L_358
.org 0x7D98
    LDI16 RP0,0x00DB ; ahn8_input2.c:1579      LDI16 RP0,0x00DB
.org 0x7D9C
    JR +83 ; ahn8_input2.c:1580      JR L_3
.org 0x7D9E
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1585      LDXI16 RP0,[RP3+2]
.org 0x7DA1
    ST16 [0x9B6A],RP0 ; ahn8_input2.c:1586      ST16 [g_queued_16+0],RP0
.org 0x7DA5
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1587      LDXI16 RP0,[RP3+4]
.org 0x7DA8
    LDI16 RP1,0x0001 ; ahn8_input2.c:1588      LDI16 RP1,0x0001
.org 0x7DAC
    CMP16 RP0,RP1 ; ahn8_input2.c:1589      CMP16 RP0,RP1
.org 0x7DAE
    BNE +6 ; ahn8_input2.c:1590      BNE L_360
.org 0x7DB0
    LDI16 RP0,0x00B4 ; ahn8_input2.c:1592      LDI16 RP0,0x00B4
.org 0x7DB4
    JR +38 ; ahn8_input2.c:1593      JR L_361
.org 0x7DB6
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1595      LDXI16 RP0,[RP3+4]
.org 0x7DB9
    LDI16 RP1,0x0002 ; ahn8_input2.c:1596      LDI16 RP1,0x0002
.org 0x7DBD
    CMP16 RP0,RP1 ; ahn8_input2.c:1597      CMP16 RP0,RP1
.org 0x7DBF
    BNE +6 ; ahn8_input2.c:1598      BNE L_362
.org 0x7DC1
    LDI16 RP0,0x00A8 ; ahn8_input2.c:1600      LDI16 RP0,0x00A8
.org 0x7DC5
    JR +21 ; ahn8_input2.c:1601      JR L_363
.org 0x7DC7
    LDXI16 RP0,[RP3+4] ; ahn8_input2.c:1603      LDXI16 RP0,[RP3+4]
.org 0x7DCA
    LDI16 RP1,0x0003 ; ahn8_input2.c:1604      LDI16 RP1,0x0003
.org 0x7DCE
    CMP16 RP0,RP1 ; ahn8_input2.c:1605      CMP16 RP0,RP1
.org 0x7DD0
    BNE +6 ; ahn8_input2.c:1606      BNE L_364
.org 0x7DD2
    LDI16 RP0,0x005E ; ahn8_input2.c:1608      LDI16 RP0,0x005E
.org 0x7DD6
    JR +4 ; ahn8_input2.c:1609      JR L_365
.org 0x7DD8
    LDI16 RP0,0x0060 ; ahn8_input2.c:1611      LDI16 RP0,0x0060
.org 0x7DDC
    JR +19 ; ahn8_input2.c:1615      JR L_3
.org 0x7DDE
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1619      LDXI16 RP0,[RP3+2]
.org 0x7DE1
    OR R0,R1 ; ahn8_input2.c:1620      OR R0,R1
.org 0x7DE3
    BEQ +5 ; ahn8_input2.c:1621      BEQ L_366
.org 0x7DE5
    LDXI16 RP0,[RP3+2] ; ahn8_input2.c:1623      LDXI16 RP0,[RP3+2]
.org 0x7DE8
    JR +7 ; ahn8_input2.c:1624      JR L_3
.org 0x7DEA
    JMP 0x7156 ; ahn8_input2.c:1629      JMP L_13
.org 0x7DED
    LDI16 RP0,0x0000 ; ahn8_input2.c:1633      LDI16 RP0,0
.org 0x7DF1
    LDI16 RP1,0x000A ; ahn8_input2.c:1635      LDI16 RP1,10
.org 0x7DF5
    ADD16 RP3,RP1 ; ahn8_input2.c:1636      ADD16 RP3,RP1
.org 0x7DF7
    RET ; ahn8_input2.c:1637      RET
.org 0x7DF8
    HALT ; ahn8_input2.c:1639      HALT
.org 0x7DF9
    JR -3 ; ahn8_input2.c:1640      JR __frame_fault
.org 0x7DFB
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x60,0x00
.org 0x7E0B
    .byte 0x00,0x00,0x00,0x00,0x00,0x71,0x31,0x00,0x00,0x00,0x7A,0x73,0x61,0x77,0x32,0x00
.org 0x7E1B
    .byte 0x00,0x63,0x78,0x64,0x65,0x34,0x33,0x00,0x00,0x20,0x76,0x66,0x74,0x72,0x35,0x00
.org 0x7E2B
    .byte 0x00,0x6E,0x62,0x68,0x67,0x79,0x36,0x00,0x00,0x00,0x6D,0x6A,0x75,0x37,0x38,0x00
.org 0x7E3B
    .byte 0x00,0x2C,0x6B,0x69,0x6F,0x30,0x39,0x00,0x00,0x2E,0x2F,0x6C,0x3B,0x70,0x2D,0x00
.org 0x7E4B
    .byte 0x00,0x00,0x27,0x00,0x5B,0x3D,0x00,0x00,0x00,0x00,0x00,0x5D,0x00,0x5C,0x00,0x00
.org 0x7E5B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7E6B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7E7B
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x7E,0x00
.org 0x7E8B
    .byte 0x00,0x00,0x00,0x00,0x00,0x51,0x21,0x00,0x00,0x00,0x5A,0x53,0x41,0x57,0x40,0x00
.org 0x7E9B
    .byte 0x00,0x43,0x58,0x44,0x45,0x24,0x23,0x00,0x00,0x20,0x56,0x46,0x54,0x52,0x25,0x00
.org 0x7EAB
    .byte 0x00,0x4E,0x42,0x48,0x47,0x59,0x5E,0x00,0x00,0x00,0x4D,0x4A,0x55,0x26,0x2A,0x00
.org 0x7EBB
    .byte 0x00,0x3C,0x4B,0x49,0x4F,0x29,0x28,0x00,0x00,0x3E,0x3F,0x4C,0x3A,0x50,0x5F,0x00
.org 0x7ECB
    .byte 0x00,0x00,0x22,0x00,0x7B,0x2B,0x00,0x00,0x00,0x00,0x00,0x7D,0x00,0x7C,0x00,0x00
.org 0x7EDB
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
.org 0x7EEB
    .byte 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
