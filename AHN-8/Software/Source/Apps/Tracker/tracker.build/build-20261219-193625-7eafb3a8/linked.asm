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
    LDI16 RP2,0x0522 ; LDI16 RP2,1314
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x108A ; CALL 4234
.org 0x1060
    CALL 0x1A1D ; CALL 6685
.org 0x1063
    CALL 0x25C2 ; CALL 9666
.org 0x1066
    CALL 0x2824 ; CALL 10276
.org 0x1069
    CALL 0x2E57 ; CALL 11863
.org 0x106C
    CALL 0x32CA ; CALL 13002
.org 0x106F
    CALL 0x3961 ; CALL 14689
.org 0x1072
    CALL 0x44A0 ; CALL 17568
.org 0x1075
    CALL 0x51B7 ; CALL 20919
.org 0x1078
    CALL 0x5920 ; CALL 22816
.org 0x107B
    CALL 0x60F8 ; CALL 24824
.org 0x107E
    CALL 0x6C96 ; CALL 27798
.org 0x1081
    CALL 0x6EA3 ; CALL 28323
.org 0x1084
    CALL 0x1D9B ; CALL 7579
.org 0x1087
    JMP 0x0208 ; JMP 0x0208
.org 0x108A
    LDI16 RP0,0x8092 ; instrument.c:28      LDI16 RP0,c_64656661756C7473
.org 0x108E
    LDI16 RP1,0x1A0D ; instrument.c:29      LDI16 RP1,init_0
.org 0x1092
    LDI16 RP2,0x0010 ; instrument.c:30      LDI16 RP2,16
.org 0x1096
    PUSH16 RP3 ; instrument.c:31      PUSH16 RP3
.org 0x1098
    LDX R6,[RP1] ; instrument.c:33      LDX R6,[RP1]
.org 0x109A
    STX [RP0],R6 ; instrument.c:34      STX [RP0],R6
.org 0x109C
    INC16 RP0 ; instrument.c:35      INC16 RP0
.org 0x109E
    INC16 RP1 ; instrument.c:36      INC16 RP1
.org 0x10A0
    DEC16 RP2 ; instrument.c:37      DEC16 RP2
.org 0x10A2
    BNE -12 ; instrument.c:38      BNE L_1
.org 0x10A4
    POP16 RP3 ; instrument.c:39      POP16 RP3
.org 0x10A6
    RET ; instrument.c:40      RET
.org 0x10A7
    LDI16 RP1,0x000A ; instrument.c:44      LDI16 RP1,10
.org 0x10AB
    SUB16 RP3,RP1 ; instrument.c:45      SUB16 RP3,RP1
.org 0x10AD
    LDI16 RP1,0xA000 ; instrument.c:46      LDI16 RP1,0xA000
.org 0x10B1
    CMP16 RP3,RP1 ; instrument.c:47      CMP16 RP3,RP1
.org 0x10B3
    BHS +3 ; instrument.c:48      BHS +3
.org 0x10B5
    JMP 0x18F8 ; instrument.c:49      JMP __frame_fault
.org 0x10B8
    LDI16 RP0,0x0000 ; instrument.c:54      LDI16 RP0,0x0000
.org 0x10BC
    LDI R1,0x00 ; instrument.c:55      LDI R1,0
.org 0x10BF
    STXI [RP3+0],R0 ; instrument.c:56      STXI [RP3+0],R0
.org 0x10C2
    JMP 0x11E1 ; instrument.c:57      JMP L_11
.org 0x10C5
    LDI16 RP0,0x0000 ; instrument.c:59      LDI16 RP0,0x0000
.org 0x10C9
    LDI R1,0x00 ; instrument.c:60      LDI R1,0
.org 0x10CC
    STXI [RP3+1],R0 ; instrument.c:61      STXI [RP3+1],R0
.org 0x10CF
    JR +82 ; instrument.c:62      JR L_17
.org 0x10D1
    LDI16 RP0,0x8012 ; instrument.c:64      LDI16 RP0,c_696E737472756D656E7473
.org 0x10D5
    PUSH16 RP0 ; instrument.c:65      PUSH16 RP0
.org 0x10D7
    LDXI R0,[RP3+0] ; instrument.c:66      LDXI R0,[RP3+0]
.org 0x10DA
    LDI R1,0x00 ; instrument.c:67      LDI R1,0
.org 0x10DD
    SHL R0 ; instrument.c:68      SHL R0
.org 0x10DF
    RCL R1 ; instrument.c:69      RCL R1
.org 0x10E1
    SHL R0 ; instrument.c:70      SHL R0
.org 0x10E3
    RCL R1 ; instrument.c:71      RCL R1
.org 0x10E5
    SHL R0 ; instrument.c:72      SHL R0
.org 0x10E7
    RCL R1 ; instrument.c:73      RCL R1
.org 0x10E9
    SHL R0 ; instrument.c:74      SHL R0
.org 0x10EB
    RCL R1 ; instrument.c:75      RCL R1
.org 0x10ED
    LDXI R2,[RP3+1] ; instrument.c:76      LDXI R2,[RP3+1]
.org 0x10F0
    LDI R3,0x00 ; instrument.c:77      LDI R3,0
.org 0x10F3
    ADD16 RP0,RP1 ; instrument.c:78      ADD16 RP0,RP1
.org 0x10F5
    MOV16 RP1,RP0 ; instrument.c:79      MOV16 RP1,RP0
.org 0x10F7
    POP16 RP0 ; instrument.c:80      POP16 RP0
.org 0x10F9
    ADD16 RP0,RP1 ; instrument.c:81      ADD16 RP0,RP1
.org 0x10FB
    PUSH16 RP0 ; instrument.c:82      PUSH16 RP0
.org 0x10FD
    LDI16 RP0,0x8092 ; instrument.c:83      LDI16 RP0,c_64656661756C7473
.org 0x1101
    LDXI R2,[RP3+1] ; instrument.c:84      LDXI R2,[RP3+1]
.org 0x1104
    LDI R3,0x00 ; instrument.c:85      LDI R3,0
.org 0x1107
    ADD16 RP0,RP1 ; instrument.c:86      ADD16 RP0,RP1
.org 0x1109
    LDX R0,[RP0] ; instrument.c:87      LDX R0,[RP0]
.org 0x110B
    LDI R1,0x00 ; instrument.c:88      LDI R1,0
.org 0x110E
    LDI R1,0x00 ; instrument.c:89      LDI R1,0
.org 0x1111
    POP16 RP1 ; instrument.c:90      POP16 RP1
.org 0x1113
    STX [RP1],R0 ; instrument.c:91      STX [RP1],R0
.org 0x1115
    LDXI R0,[RP3+1] ; instrument.c:93      LDXI R0,[RP3+1]
.org 0x1118
    LDI R1,0x00 ; instrument.c:94      LDI R1,0
.org 0x111B
    INC16 RP0 ; instrument.c:95      INC16 RP0
.org 0x111D
    LDI R1,0x00 ; instrument.c:96      LDI R1,0
.org 0x1120
    STXI [RP3+1],R0 ; instrument.c:97      STXI [RP3+1],R0
.org 0x1123
    LDXI R0,[RP3+1] ; instrument.c:99      LDXI R0,[RP3+1]
.org 0x1126
    LDI R1,0x00 ; instrument.c:100      LDI R1,0
.org 0x1129
    LDI16 RP1,0x0010 ; instrument.c:101      LDI16 RP1,0x0010
.org 0x112D
    CMP16 RP0,RP1 ; instrument.c:102      CMP16 RP0,RP1
.org 0x112F
    BLT -96 ; instrument.c:103      BLT L_14
.org 0x1131
    LDI16 RP0,0x8012 ; instrument.c:107      LDI16 RP0,c_696E737472756D656E7473
.org 0x1135
    PUSH16 RP0 ; instrument.c:108      PUSH16 RP0
.org 0x1137
    LDXI R0,[RP3+0] ; instrument.c:109      LDXI R0,[RP3+0]
.org 0x113A
    LDI R1,0x00 ; instrument.c:110      LDI R1,0
.org 0x113D
    SHL R0 ; instrument.c:111      SHL R0
.org 0x113F
    RCL R1 ; instrument.c:112      RCL R1
.org 0x1141
    SHL R0 ; instrument.c:113      SHL R0
.org 0x1143
    RCL R1 ; instrument.c:114      RCL R1
.org 0x1145
    SHL R0 ; instrument.c:115      SHL R0
.org 0x1147
    RCL R1 ; instrument.c:116      RCL R1
.org 0x1149
    SHL R0 ; instrument.c:117      SHL R0
.org 0x114B
    RCL R1 ; instrument.c:118      RCL R1
.org 0x114D
    INC16 RP0 ; instrument.c:119      INC16 RP0
.org 0x114F
    INC16 RP0 ; instrument.c:120      INC16 RP0
.org 0x1151
    MOV16 RP1,RP0 ; instrument.c:121      MOV16 RP1,RP0
.org 0x1153
    POP16 RP0 ; instrument.c:122      POP16 RP0
.org 0x1155
    ADD16 RP0,RP1 ; instrument.c:123      ADD16 RP0,RP1
.org 0x1157
    PUSH16 RP0 ; instrument.c:124      PUSH16 RP0
.org 0x1159
    LDI16 RP0,0x0028 ; instrument.c:125      LDI16 RP0,0x0028
.org 0x115D
    PUSH16 RP0 ; instrument.c:126      PUSH16 RP0
.org 0x115F
    LDXI R0,[RP3+0] ; instrument.c:127      LDXI R0,[RP3+0]
.org 0x1162
    LDI R1,0x00 ; instrument.c:128      LDI R1,0
.org 0x1165
    LDI16 RP1,0x0019 ; instrument.c:129      LDI16 RP1,0x0019
.org 0x1169
    CALL 0x18FB ; instrument.c:130      CALL __mul
.org 0x116C
    MOV16 RP1,RP0 ; instrument.c:131      MOV16 RP1,RP0
.org 0x116E
    POP16 RP0 ; instrument.c:132      POP16 RP0
.org 0x1170
    ADD16 RP0,RP1 ; instrument.c:133      ADD16 RP0,RP1
.org 0x1172
    LDI R1,0x00 ; instrument.c:134      LDI R1,0
.org 0x1175
    POP16 RP1 ; instrument.c:135      POP16 RP1
.org 0x1177
    STX [RP1],R0 ; instrument.c:136      STX [RP1],R0
.org 0x1179
    LDI16 RP0,0x8012 ; instrument.c:137      LDI16 RP0,c_696E737472756D656E7473
.org 0x117D
    PUSH16 RP0 ; instrument.c:138      PUSH16 RP0
.org 0x117F
    LDXI R0,[RP3+0] ; instrument.c:139      LDXI R0,[RP3+0]
.org 0x1182
    LDI R1,0x00 ; instrument.c:140      LDI R1,0
.org 0x1185
    SHL R0 ; instrument.c:141      SHL R0
.org 0x1187
    RCL R1 ; instrument.c:142      RCL R1
.org 0x1189
    SHL R0 ; instrument.c:143      SHL R0
.org 0x118B
    RCL R1 ; instrument.c:144      RCL R1
.org 0x118D
    SHL R0 ; instrument.c:145      SHL R0
.org 0x118F
    RCL R1 ; instrument.c:146      RCL R1
.org 0x1191
    SHL R0 ; instrument.c:147      SHL R0
.org 0x1193
    RCL R1 ; instrument.c:148      RCL R1
.org 0x1195
    LDI16 RP1,0x0004 ; instrument.c:149      LDI16 RP1,0x0004
.org 0x1199
    ADD16 RP0,RP1 ; instrument.c:150      ADD16 RP0,RP1
.org 0x119B
    MOV16 RP1,RP0 ; instrument.c:151      MOV16 RP1,RP0
.org 0x119D
    POP16 RP0 ; instrument.c:152      POP16 RP0
.org 0x119F
    ADD16 RP0,RP1 ; instrument.c:153      ADD16 RP0,RP1
.org 0x11A1
    PUSH16 RP0 ; instrument.c:154      PUSH16 RP0
.org 0x11A3
    LDI16 RP0,0x003C ; instrument.c:155      LDI16 RP0,0x003C
.org 0x11A7
    PUSH16 RP0 ; instrument.c:156      PUSH16 RP0
.org 0x11A9
    LDXI R0,[RP3+0] ; instrument.c:157      LDXI R0,[RP3+0]
.org 0x11AC
    LDI R1,0x00 ; instrument.c:158      LDI R1,0
.org 0x11AF
    LDI16 RP1,0x000A ; instrument.c:159      LDI16 RP1,0x000A
.org 0x11B3
    CALL 0x18FB ; instrument.c:160      CALL __mul
.org 0x11B6
    MOV16 RP1,RP0 ; instrument.c:161      MOV16 RP1,RP0
.org 0x11B8
    POP16 RP0 ; instrument.c:162      POP16 RP0
.org 0x11BA
    ADD16 RP0,RP1 ; instrument.c:163      ADD16 RP0,RP1
.org 0x11BC
    LDI R1,0x00 ; instrument.c:164      LDI R1,0
.org 0x11BF
    POP16 RP1 ; instrument.c:165      POP16 RP1
.org 0x11C1
    STX [RP1],R0 ; instrument.c:166      STX [RP1],R0
.org 0x11C3
    LDXI R0,[RP3+0] ; instrument.c:167      LDXI R0,[RP3+0]
.org 0x11C6
    LDI R1,0x00 ; instrument.c:168      LDI R1,0
.org 0x11C9
    LDI R1,0x00 ; instrument.c:169      LDI R1,0
.org 0x11CC
    PUSH16 RP0 ; instrument.c:170      PUSH16 RP0
.org 0x11CE
    CALL 0x11FD ; instrument.c:171      CALL c_696E737472756D656E745F6170706C79
.org 0x11D1
    ADJSP +2 ; instrument.c:172      ADJSP +2
.org 0x11D3
    LDXI R0,[RP3+0] ; instrument.c:175      LDXI R0,[RP3+0]
.org 0x11D6
    LDI R1,0x00 ; instrument.c:176      LDI R1,0
.org 0x11D9
    INC16 RP0 ; instrument.c:177      INC16 RP0
.org 0x11DB
    LDI R1,0x00 ; instrument.c:178      LDI R1,0
.org 0x11DE
    STXI [RP3+0],R0 ; instrument.c:179      STXI [RP3+0],R0
.org 0x11E1
    LDXI R0,[RP3+0] ; instrument.c:181      LDXI R0,[RP3+0]
.org 0x11E4
    LDI R1,0x00 ; instrument.c:182      LDI R1,0
.org 0x11E7
    LDI16 RP1,0x0008 ; instrument.c:183      LDI16 RP1,0x0008
.org 0x11EB
    CMP16 RP0,RP1 ; instrument.c:184      CMP16 RP0,RP1
.org 0x11ED
    BGE +3 ; instrument.c:185      BGE +3
.org 0x11EF
    JMP 0x10C5 ; instrument.c:186      JMP L_8
.org 0x11F2
    LDI16 RP0,0x0000 ; instrument.c:190      LDI16 RP0,0
.org 0x11F6
    LDI16 RP1,0x000A ; instrument.c:192      LDI16 RP1,10
.org 0x11FA
    ADD16 RP3,RP1 ; instrument.c:193      ADD16 RP3,RP1
.org 0x11FC
    RET ; instrument.c:194      RET
.org 0x11FD
    LDI16 RP1,0x000A ; instrument.c:198      LDI16 RP1,10
.org 0x1201
    SUB16 RP3,RP1 ; instrument.c:199      SUB16 RP3,RP1
.org 0x1203
    LDI16 RP1,0xA000 ; instrument.c:200      LDI16 RP1,0xA000
.org 0x1207
    CMP16 RP3,RP1 ; instrument.c:201      CMP16 RP3,RP1
.org 0x1209
    BHS +3 ; instrument.c:202      BHS +3
.org 0x120B
    JMP 0x18F8 ; instrument.c:203      JMP __frame_fault
.org 0x120E
    LDS16 RP0,[SP+2] ; instrument.c:204      LDS16 RP0,[SP+2]
.org 0x1211
    STXI [RP3+0],R0 ; instrument.c:205      STXI [RP3+0],R0
.org 0x1214
    LDI16 RP0,0xF214 ; instrument.c:209      LDI16 RP0,0xF214
.org 0x1218
    STXI16 [RP3+2],RP0 ; instrument.c:210      STXI16 [RP3+2],RP0
.org 0x121B
    LDI16 RP0,0xF202 ; instrument.c:212      LDI16 RP0,0xF202
.org 0x121F
    PUSH16 RP0 ; instrument.c:213      PUSH16 RP0
.org 0x1221
    LDXI R0,[RP3+0] ; instrument.c:214      LDXI R0,[RP3+0]
.org 0x1224
    LDI R1,0x00 ; instrument.c:215      LDI R1,0
.org 0x1227
    LDI R1,0x00 ; instrument.c:216      LDI R1,0
.org 0x122A
    POP16 RP1 ; instrument.c:217      POP16 RP1
.org 0x122C
    STX [RP1],R0 ; instrument.c:218      STX [RP1],R0
.org 0x122E
    LDI16 RP0,0x0000 ; instrument.c:219      LDI16 RP0,0x0000
.org 0x1232
    LDI R1,0x00 ; instrument.c:220      LDI R1,0
.org 0x1235
    STXI [RP3+1],R0 ; instrument.c:221      STXI [RP3+1],R0
.org 0x1238
    JR +81 ; instrument.c:222      JR L_27
.org 0x123A
    LDXI16 RP0,[RP3+2] ; instrument.c:224      LDXI16 RP0,[RP3+2]
.org 0x123D
    LDXI R2,[RP3+1] ; instrument.c:225      LDXI R2,[RP3+1]
.org 0x1240
    LDI R3,0x00 ; instrument.c:226      LDI R3,0
.org 0x1243
    ADD16 RP0,RP1 ; instrument.c:227      ADD16 RP0,RP1
.org 0x1245
    PUSH16 RP0 ; instrument.c:228      PUSH16 RP0
.org 0x1247
    LDI16 RP0,0x8012 ; instrument.c:229      LDI16 RP0,c_696E737472756D656E7473
.org 0x124B
    PUSH16 RP0 ; instrument.c:230      PUSH16 RP0
.org 0x124D
    LDXI R0,[RP3+0] ; instrument.c:231      LDXI R0,[RP3+0]
.org 0x1250
    LDI R1,0x00 ; instrument.c:232      LDI R1,0
.org 0x1253
    SHL R0 ; instrument.c:233      SHL R0
.org 0x1255
    RCL R1 ; instrument.c:234      RCL R1
.org 0x1257
    SHL R0 ; instrument.c:235      SHL R0
.org 0x1259
    RCL R1 ; instrument.c:236      RCL R1
.org 0x125B
    SHL R0 ; instrument.c:237      SHL R0
.org 0x125D
    RCL R1 ; instrument.c:238      RCL R1
.org 0x125F
    SHL R0 ; instrument.c:239      SHL R0
.org 0x1261
    RCL R1 ; instrument.c:240      RCL R1
.org 0x1263
    LDXI R2,[RP3+1] ; instrument.c:241      LDXI R2,[RP3+1]
.org 0x1266
    LDI R3,0x00 ; instrument.c:242      LDI R3,0
.org 0x1269
    ADD16 RP0,RP1 ; instrument.c:243      ADD16 RP0,RP1
.org 0x126B
    MOV16 RP1,RP0 ; instrument.c:244      MOV16 RP1,RP0
.org 0x126D
    POP16 RP0 ; instrument.c:245      POP16 RP0
.org 0x126F
    ADD16 RP0,RP1 ; instrument.c:246      ADD16 RP0,RP1
.org 0x1271
    LDX R0,[RP0] ; instrument.c:247      LDX R0,[RP0]
.org 0x1273
    LDI R1,0x00 ; instrument.c:248      LDI R1,0
.org 0x1276
    LDI R1,0x00 ; instrument.c:249      LDI R1,0
.org 0x1279
    POP16 RP1 ; instrument.c:250      POP16 RP1
.org 0x127B
    STX [RP1],R0 ; instrument.c:251      STX [RP1],R0
.org 0x127D
    LDXI R0,[RP3+1] ; instrument.c:253      LDXI R0,[RP3+1]
.org 0x1280
    LDI R1,0x00 ; instrument.c:254      LDI R1,0
.org 0x1283
    INC16 RP0 ; instrument.c:255      INC16 RP0
.org 0x1285
    LDI R1,0x00 ; instrument.c:256      LDI R1,0
.org 0x1288
    STXI [RP3+1],R0 ; instrument.c:257      STXI [RP3+1],R0
.org 0x128B
    LDXI R0,[RP3+1] ; instrument.c:259      LDXI R0,[RP3+1]
.org 0x128E
    LDI R1,0x00 ; instrument.c:260      LDI R1,0
.org 0x1291
    LDI16 RP1,0x000F ; instrument.c:261      LDI16 RP1,0x000F
.org 0x1295
    CMP16 RP0,RP1 ; instrument.c:262      CMP16 RP0,RP1
.org 0x1297
    BLT -95 ; instrument.c:263      BLT L_24
.org 0x1299
    LDI16 RP0,0x0000 ; instrument.c:268      LDI16 RP0,0
.org 0x129D
    LDI16 RP1,0x000A ; instrument.c:270      LDI16 RP1,10
.org 0x12A1
    ADD16 RP3,RP1 ; instrument.c:271      ADD16 RP3,RP1
.org 0x12A3
    RET ; instrument.c:272      RET
.org 0x12A4
    LDI16 RP1,0x000A ; instrument.c:276      LDI16 RP1,10
.org 0x12A8
    SUB16 RP3,RP1 ; instrument.c:277      SUB16 RP3,RP1
.org 0x12AA
    LDI16 RP1,0xA000 ; instrument.c:278      LDI16 RP1,0xA000
.org 0x12AE
    CMP16 RP3,RP1 ; instrument.c:279      CMP16 RP3,RP1
.org 0x12B0
    BHS +3 ; instrument.c:280      BHS +3
.org 0x12B2
    JMP 0x18F8 ; instrument.c:281      JMP __frame_fault
.org 0x12B5
    LDS16 RP0,[SP+4] ; instrument.c:282      LDS16 RP0,[SP+4]
.org 0x12B8
    STXI [RP3+0],R0 ; instrument.c:283      STXI [RP3+0],R0
.org 0x12BB
    LDS16 RP0,[SP+2] ; instrument.c:284      LDS16 RP0,[SP+2]
.org 0x12BE
    STXI [RP3+1],R0 ; instrument.c:285      STXI [RP3+1],R0
.org 0x12C1
    LDXI R0,[RP3+1] ; instrument.c:290      LDXI R0,[RP3+1]
.org 0x12C4
    LDI R1,0x00 ; instrument.c:291      LDI R1,0
.org 0x12C7
    OR R0,R1 ; instrument.c:292      OR R0,R1
.org 0x12C9
    BNE +3 ; instrument.c:293      BNE +3
.org 0x12CB
    JMP 0x1473 ; instrument.c:294      JMP L_33
.org 0x12CE
    LDXI R0,[RP3+0] ; instrument.c:295      LDXI R0,[RP3+0]
.org 0x12D1
    LDI R1,0x00 ; instrument.c:296      LDI R1,0
.org 0x12D4
    LDI16 RP1,0x0075 ; instrument.c:297      LDI16 RP1,0x0075
.org 0x12D8
    CMP16 RP0,RP1 ; instrument.c:298      CMP16 RP0,RP1
.org 0x12DA
    BNE +19 ; instrument.c:299      BNE L_38
.org 0x12DC
    LD R0,[0x8011] ; instrument.c:301      LD R0,[c_706172616D65746572]
.org 0x12E0
    LDI R1,0x00 ; instrument.c:302      LDI R1,0
.org 0x12E3
    OR R0,R1 ; instrument.c:303      OR R0,R1
.org 0x12E5
    LDI16 RP0,0x0000 ; instrument.c:304      LDI16 RP0,0
.org 0x12E9
    BEQ +2 ; instrument.c:305      BEQ +2
.org 0x12EB
    INC16 RP0 ; instrument.c:306      INC16 RP0
.org 0x12ED
    JR +4 ; instrument.c:307      JR L_39
.org 0x12EF
    LDI16 RP0,0x0000 ; instrument.c:309      LDI16 RP0,0
.org 0x12F3
    OR R0,R1 ; instrument.c:311      OR R0,R1
.org 0x12F5
    BEQ +16 ; instrument.c:312      BEQ L_36
.org 0x12F7
    LD R0,[0x8011] ; instrument.c:314      LD R0,[c_706172616D65746572]
.org 0x12FB
    LDI R1,0x00 ; instrument.c:315      LDI R1,0
.org 0x12FE
    DEC16 RP0 ; instrument.c:316      DEC16 RP0
.org 0x1300
    LDI R1,0x00 ; instrument.c:317      LDI R1,0
.org 0x1303
    ST [0x8011],R0 ; instrument.c:318      ST [c_706172616D65746572+0],R0
.org 0x1307
    LDXI R0,[RP3+0] ; instrument.c:320      LDXI R0,[RP3+0]
.org 0x130A
    LDI R1,0x00 ; instrument.c:321      LDI R1,0
.org 0x130D
    LDI16 RP1,0x0072 ; instrument.c:322      LDI16 RP1,0x0072
.org 0x1311
    CMP16 RP0,RP1 ; instrument.c:323      CMP16 RP0,RP1
.org 0x1313
    BNE +35 ; instrument.c:324      BNE L_42
.org 0x1315
    LD R0,[0x8011] ; instrument.c:326      LD R0,[c_706172616D65746572]
.org 0x1319
    LDI R1,0x00 ; instrument.c:327      LDI R1,0
.org 0x131C
    LDI16 RP1,0x000E ; instrument.c:328      LDI16 RP1,0x000E
.org 0x1320
    CMP16 RP0,RP1 ; instrument.c:329      CMP16 RP0,RP1
.org 0x1322
    LDI16 RP0,0x0001 ; instrument.c:330      LDI16 RP0,1
.org 0x1326
    BLT +4 ; instrument.c:331      BLT +4
.org 0x1328
    LDI16 RP0,0x0000 ; instrument.c:332      LDI16 RP0,0
.org 0x132C
    OR R0,R1 ; instrument.c:333      OR R0,R1
.org 0x132E
    LDI16 RP0,0x0000 ; instrument.c:334      LDI16 RP0,0
.org 0x1332
    BEQ +2 ; instrument.c:335      BEQ +2
.org 0x1334
    INC16 RP0 ; instrument.c:336      INC16 RP0
.org 0x1336
    JR +4 ; instrument.c:337      JR L_43
.org 0x1338
    LDI16 RP0,0x0000 ; instrument.c:339      LDI16 RP0,0
.org 0x133C
    OR R0,R1 ; instrument.c:341      OR R0,R1
.org 0x133E
    BEQ +16 ; instrument.c:342      BEQ L_40
.org 0x1340
    LD R0,[0x8011] ; instrument.c:344      LD R0,[c_706172616D65746572]
.org 0x1344
    LDI R1,0x00 ; instrument.c:345      LDI R1,0
.org 0x1347
    INC16 RP0 ; instrument.c:346      INC16 RP0
.org 0x1349
    LDI R1,0x00 ; instrument.c:347      LDI R1,0
.org 0x134C
    ST [0x8011],R0 ; instrument.c:348      ST [c_706172616D65746572+0],R0
.org 0x1350
    LDXI R0,[RP3+0] ; instrument.c:350      LDXI R0,[RP3+0]
.org 0x1353
    LDI R1,0x00 ; instrument.c:351      LDI R1,0
.org 0x1356
    LDI16 RP1,0x006B ; instrument.c:352      LDI16 RP1,0x006B
.org 0x135A
    CMP16 RP0,RP1 ; instrument.c:353      CMP16 RP0,RP1
.org 0x135C
    BEQ +34 ; instrument.c:354      BEQ L_46
.org 0x135E
    LDXI R0,[RP3+0] ; instrument.c:356      LDXI R0,[RP3+0]
.org 0x1361
    LDI R1,0x00 ; instrument.c:357      LDI R1,0
.org 0x1364
    LDI16 RP1,0x0074 ; instrument.c:358      LDI16 RP1,0x0074
.org 0x1368
    CMP16 RP0,RP1 ; instrument.c:359      CMP16 RP0,RP1
.org 0x136A
    LDI16 RP0,0x0001 ; instrument.c:360      LDI16 RP0,1
.org 0x136E
    BEQ +4 ; instrument.c:361      BEQ +4
.org 0x1370
    LDI16 RP0,0x0000 ; instrument.c:362      LDI16 RP0,0
.org 0x1374
    OR R0,R1 ; instrument.c:363      OR R0,R1
.org 0x1376
    LDI16 RP0,0x0000 ; instrument.c:364      LDI16 RP0,0
.org 0x137A
    BEQ +2 ; instrument.c:365      BEQ +2
.org 0x137C
    INC16 RP0 ; instrument.c:366      INC16 RP0
.org 0x137E
    JR +4 ; instrument.c:367      JR L_47
.org 0x1380
    LDI16 RP0,0x0001 ; instrument.c:369      LDI16 RP0,1
.org 0x1384
    OR R0,R1 ; instrument.c:371      OR R0,R1
.org 0x1386
    BNE +3 ; instrument.c:372      BNE +3
.org 0x1388
    JMP 0x1470 ; instrument.c:373      JMP L_44
.org 0x138B
    LD R0,[0x8196] ; instrument.c:374      LD R0,[c_6368616E6E656C]
.org 0x138F
    LDI R1,0x00 ; instrument.c:375      LDI R1,0
.org 0x1392
    SHL R0 ; instrument.c:376      SHL R0
.org 0x1394
    RCL R1 ; instrument.c:377      RCL R1
.org 0x1396
    SHL R0 ; instrument.c:378      SHL R0
.org 0x1398
    RCL R1 ; instrument.c:379      RCL R1
.org 0x139A
    SHL R0 ; instrument.c:380      SHL R0
.org 0x139C
    RCL R1 ; instrument.c:381      RCL R1
.org 0x139E
    SHL R0 ; instrument.c:382      SHL R0
.org 0x13A0
    RCL R1 ; instrument.c:383      RCL R1
.org 0x13A2
    LD R2,[0x8011] ; instrument.c:384      LD R2,[c_706172616D65746572]
.org 0x13A6
    LDI R3,0x00 ; instrument.c:385      LDI R3,0
.org 0x13A9
    ADD16 RP0,RP1 ; instrument.c:386      ADD16 RP0,RP1
.org 0x13AB
    LDI R1,0x00 ; instrument.c:387      LDI R1,0
.org 0x13AE
    STXI [RP3+2],R0 ; instrument.c:388      STXI [RP3+2],R0
.org 0x13B1
    LDI16 RP0,0x8012 ; instrument.c:389      LDI16 RP0,c_696E737472756D656E7473
.org 0x13B5
    LDXI R2,[RP3+2] ; instrument.c:390      LDXI R2,[RP3+2]
.org 0x13B8
    LDI R3,0x00 ; instrument.c:391      LDI R3,0
.org 0x13BB
    ADD16 RP0,RP1 ; instrument.c:392      ADD16 RP0,RP1
.org 0x13BD
    LDX R0,[RP0] ; instrument.c:393      LDX R0,[RP0]
.org 0x13BF
    LDI R1,0x00 ; instrument.c:394      LDI R1,0
.org 0x13C2
    LDI R1,0x00 ; instrument.c:395      LDI R1,0
.org 0x13C5
    STXI [RP3+3],R0 ; instrument.c:396      STXI [RP3+3],R0
.org 0x13C8
    LDXI R0,[RP3+0] ; instrument.c:397      LDXI R0,[RP3+0]
.org 0x13CB
    LDI R1,0x00 ; instrument.c:398      LDI R1,0
.org 0x13CE
    LDI16 RP1,0x006B ; instrument.c:399      LDI16 RP1,0x006B
.org 0x13D2
    CMP16 RP0,RP1 ; instrument.c:400      CMP16 RP0,RP1
.org 0x13D4
    BNE +18 ; instrument.c:401      BNE L_51
.org 0x13D6
    LDXI R0,[RP3+3] ; instrument.c:403      LDXI R0,[RP3+3]
.org 0x13D9
    LDI R1,0x00 ; instrument.c:404      LDI R1,0
.org 0x13DC
    OR R0,R1 ; instrument.c:405      OR R0,R1
.org 0x13DE
    LDI16 RP0,0x0000 ; instrument.c:406      LDI16 RP0,0
.org 0x13E2
    BEQ +2 ; instrument.c:407      BEQ +2
.org 0x13E4
    INC16 RP0 ; instrument.c:408      INC16 RP0
.org 0x13E6
    JR +4 ; instrument.c:409      JR L_52
.org 0x13E8
    LDI16 RP0,0x0000 ; instrument.c:411      LDI16 RP0,0
.org 0x13EC
    OR R0,R1 ; instrument.c:413      OR R0,R1
.org 0x13EE
    BEQ +14 ; instrument.c:414      BEQ L_49
.org 0x13F0
    LDXI R0,[RP3+3] ; instrument.c:416      LDXI R0,[RP3+3]
.org 0x13F3
    LDI R1,0x00 ; instrument.c:417      LDI R1,0
.org 0x13F6
    DEC16 RP0 ; instrument.c:418      DEC16 RP0
.org 0x13F8
    LDI R1,0x00 ; instrument.c:419      LDI R1,0
.org 0x13FB
    STXI [RP3+3],R0 ; instrument.c:420      STXI [RP3+3],R0
.org 0x13FE
    LDXI R0,[RP3+0] ; instrument.c:422      LDXI R0,[RP3+0]
.org 0x1401
    LDI R1,0x00 ; instrument.c:423      LDI R1,0
.org 0x1404
    LDI16 RP1,0x0074 ; instrument.c:424      LDI16 RP1,0x0074
.org 0x1408
    CMP16 RP0,RP1 ; instrument.c:425      CMP16 RP0,RP1
.org 0x140A
    BNE +34 ; instrument.c:426      BNE L_55
.org 0x140C
    LDXI R0,[RP3+3] ; instrument.c:428      LDXI R0,[RP3+3]
.org 0x140F
    LDI R1,0x00 ; instrument.c:429      LDI R1,0
.org 0x1412
    LDI16 RP1,0x00FF ; instrument.c:430      LDI16 RP1,0x00FF
.org 0x1416
    CMP16 RP0,RP1 ; instrument.c:431      CMP16 RP0,RP1
.org 0x1418
    LDI16 RP0,0x0001 ; instrument.c:432      LDI16 RP0,1
.org 0x141C
    BLT +4 ; instrument.c:433      BLT +4
.org 0x141E
    LDI16 RP0,0x0000 ; instrument.c:434      LDI16 RP0,0
.org 0x1422
    OR R0,R1 ; instrument.c:435      OR R0,R1
.org 0x1424
    LDI16 RP0,0x0000 ; instrument.c:436      LDI16 RP0,0
.org 0x1428
    BEQ +2 ; instrument.c:437      BEQ +2
.org 0x142A
    INC16 RP0 ; instrument.c:438      INC16 RP0
.org 0x142C
    JR +4 ; instrument.c:439      JR L_56
.org 0x142E
    LDI16 RP0,0x0000 ; instrument.c:441      LDI16 RP0,0
.org 0x1432
    OR R0,R1 ; instrument.c:443      OR R0,R1
.org 0x1434
    BEQ +14 ; instrument.c:444      BEQ L_53
.org 0x1436
    LDXI R0,[RP3+3] ; instrument.c:446      LDXI R0,[RP3+3]
.org 0x1439
    LDI R1,0x00 ; instrument.c:447      LDI R1,0
.org 0x143C
    INC16 RP0 ; instrument.c:448      INC16 RP0
.org 0x143E
    LDI R1,0x00 ; instrument.c:449      LDI R1,0
.org 0x1441
    STXI [RP3+3],R0 ; instrument.c:450      STXI [RP3+3],R0
.org 0x1444
    LDI16 RP0,0x8012 ; instrument.c:452      LDI16 RP0,c_696E737472756D656E7473
.org 0x1448
    LDXI R2,[RP3+2] ; instrument.c:453      LDXI R2,[RP3+2]
.org 0x144B
    LDI R3,0x00 ; instrument.c:454      LDI R3,0
.org 0x144E
    ADD16 RP0,RP1 ; instrument.c:455      ADD16 RP0,RP1
.org 0x1450
    PUSH16 RP0 ; instrument.c:456      PUSH16 RP0
.org 0x1452
    LDXI R0,[RP3+3] ; instrument.c:457      LDXI R0,[RP3+3]
.org 0x1455
    LDI R1,0x00 ; instrument.c:458      LDI R1,0
.org 0x1458
    LDI R1,0x00 ; instrument.c:459      LDI R1,0
.org 0x145B
    POP16 RP1 ; instrument.c:460      POP16 RP1
.org 0x145D
    STX [RP1],R0 ; instrument.c:461      STX [RP1],R0
.org 0x145F
    LD R0,[0x8196] ; instrument.c:462      LD R0,[c_6368616E6E656C]
.org 0x1463
    LDI R1,0x00 ; instrument.c:463      LDI R1,0
.org 0x1466
    LDI R1,0x00 ; instrument.c:464      LDI R1,0
.org 0x1469
    PUSH16 RP0 ; instrument.c:465      PUSH16 RP0
.org 0x146B
    CALL 0x11FD ; instrument.c:466      CALL c_696E737472756D656E745F6170706C79
.org 0x146E
    ADJSP +2 ; instrument.c:467      ADJSP +2
.org 0x1470
    JMP 0x1576 ; instrument.c:471      JMP L_34
.org 0x1473
    LDXI R0,[RP3+0] ; instrument.c:473      LDXI R0,[RP3+0]
.org 0x1476
    LDI R1,0x00 ; instrument.c:474      LDI R1,0
.org 0x1479
    LDI16 RP1,0x000D ; instrument.c:475      LDI16 RP1,0x000D
.org 0x147D
    CMP16 RP0,RP1 ; instrument.c:476      CMP16 RP0,RP1
.org 0x147F
    BNE +42 ; instrument.c:477      BNE L_57
.org 0x1481
    LD R0,[0x8196] ; instrument.c:479      LD R0,[c_6368616E6E656C]
.org 0x1485
    LDI R1,0x00 ; instrument.c:480      LDI R1,0
.org 0x1488
    LDI R1,0x00 ; instrument.c:481      LDI R1,0
.org 0x148B
    PUSH16 RP0 ; instrument.c:482      PUSH16 RP0
.org 0x148D
    CALL 0x302A ; instrument.c:483      CALL c_6B696C6C5F766F696365
.org 0x1490
    ADJSP +2 ; instrument.c:484      ADJSP +2
.org 0x1492
    LD R0,[0x8196] ; instrument.c:485      LD R0,[c_6368616E6E656C]
.org 0x1496
    LDI R1,0x00 ; instrument.c:486      LDI R1,0
.org 0x1499
    INC16 RP0 ; instrument.c:487      INC16 RP0
.org 0x149B
    ANDI R0,0x07 ; instrument.c:488      ANDI R0,7
.org 0x149E
    LDI R1,0x00 ; instrument.c:489      LDI R1,0
.org 0x14A1
    LDI R1,0x00 ; instrument.c:490      LDI R1,0
.org 0x14A4
    ST [0x8196],R0 ; instrument.c:491      ST [c_6368616E6E656C+0],R0
.org 0x14A8
    JMP 0x1576 ; instrument.c:493      JMP L_58
.org 0x14AB
    LDXI R0,[RP3+0] ; instrument.c:495      LDXI R0,[RP3+0]
.org 0x14AE
    LDI R1,0x00 ; instrument.c:496      LDI R1,0
.org 0x14B1
    LDI16 RP1,0x0029 ; instrument.c:497      LDI16 RP1,0x0029
.org 0x14B5
    CMP16 RP0,RP1 ; instrument.c:498      CMP16 RP0,RP1
.org 0x14B7
    BNE +46 ; instrument.c:499      BNE L_60
.org 0x14B9
    LD R0,[0x8196] ; instrument.c:501      LD R0,[c_6368616E6E656C]
.org 0x14BD
    LDI R1,0x00 ; instrument.c:502      LDI R1,0
.org 0x14C0
    LDI R1,0x00 ; instrument.c:503      LDI R1,0
.org 0x14C3
    PUSH16 RP0 ; instrument.c:504      PUSH16 RP0
.org 0x14C5
    CALL 0x302A ; instrument.c:505      CALL c_6B696C6C5F766F696365
.org 0x14C8
    ADJSP +2 ; instrument.c:506      ADJSP +2
.org 0x14CA
    LD R0,[0x8196] ; instrument.c:507      LD R0,[c_6368616E6E656C]
.org 0x14CE
    LDI R1,0x00 ; instrument.c:508      LDI R1,0
.org 0x14D1
    LDI R1,0x00 ; instrument.c:509      LDI R1,0
.org 0x14D4
    PUSH16 RP0 ; instrument.c:510      PUSH16 RP0
.org 0x14D6
    LDI16 RP0,0x0019 ; instrument.c:511      LDI16 RP0,0x0019
.org 0x14DA
    LDI R1,0x00 ; instrument.c:512      LDI R1,0
.org 0x14DD
    PUSH16 RP0 ; instrument.c:513      PUSH16 RP0
.org 0x14DF
    CALL 0x2F41 ; instrument.c:514      CALL c_7468656D655F6E6F7465
.org 0x14E2
    ADJSP +4 ; instrument.c:515      ADJSP +4
.org 0x14E4
    JMP 0x1576 ; instrument.c:517      JMP L_61
.org 0x14E7
    LDXI R0,[RP3+0] ; instrument.c:519      LDXI R0,[RP3+0]
.org 0x14EA
    LDI R1,0x00 ; instrument.c:520      LDI R1,0
.org 0x14ED
    LDI16 RP1,0x0066 ; instrument.c:521      LDI16 RP1,0x0066
.org 0x14F1
    CMP16 RP0,RP1 ; instrument.c:522      CMP16 RP0,RP1
.org 0x14F3
    BEQ +3 ; instrument.c:523      BEQ +3
.org 0x14F5
    JMP 0x1576 ; instrument.c:524      JMP L_63
.org 0x14F8
    LDI16 RP0,0x0000 ; instrument.c:525      LDI16 RP0,0x0000
.org 0x14FC
    LDI R1,0x00 ; instrument.c:526      LDI R1,0
.org 0x14FF
    STXI [RP3+2],R0 ; instrument.c:527      STXI [RP3+2],R0
.org 0x1502
    JR +83 ; instrument.c:528      JR L_70
.org 0x1504
    LDI16 RP0,0x8012 ; instrument.c:530      LDI16 RP0,c_696E737472756D656E7473
.org 0x1508
    PUSH16 RP0 ; instrument.c:531      PUSH16 RP0
.org 0x150A
    LD R0,[0x8196] ; instrument.c:532      LD R0,[c_6368616E6E656C]
.org 0x150E
    LDI R1,0x00 ; instrument.c:533      LDI R1,0
.org 0x1511
    SHL R0 ; instrument.c:534      SHL R0
.org 0x1513
    RCL R1 ; instrument.c:535      RCL R1
.org 0x1515
    SHL R0 ; instrument.c:536      SHL R0
.org 0x1517
    RCL R1 ; instrument.c:537      RCL R1
.org 0x1519
    SHL R0 ; instrument.c:538      SHL R0
.org 0x151B
    RCL R1 ; instrument.c:539      RCL R1
.org 0x151D
    SHL R0 ; instrument.c:540      SHL R0
.org 0x151F
    RCL R1 ; instrument.c:541      RCL R1
.org 0x1521
    LDXI R2,[RP3+2] ; instrument.c:542      LDXI R2,[RP3+2]
.org 0x1524
    LDI R3,0x00 ; instrument.c:543      LDI R3,0
.org 0x1527
    ADD16 RP0,RP1 ; instrument.c:544      ADD16 RP0,RP1
.org 0x1529
    MOV16 RP1,RP0 ; instrument.c:545      MOV16 RP1,RP0
.org 0x152B
    POP16 RP0 ; instrument.c:546      POP16 RP0
.org 0x152D
    ADD16 RP0,RP1 ; instrument.c:547      ADD16 RP0,RP1
.org 0x152F
    PUSH16 RP0 ; instrument.c:548      PUSH16 RP0
.org 0x1531
    LDI16 RP0,0x8092 ; instrument.c:549      LDI16 RP0,c_64656661756C7473
.org 0x1535
    LDXI R2,[RP3+2] ; instrument.c:550      LDXI R2,[RP3+2]
.org 0x1538
    LDI R3,0x00 ; instrument.c:551      LDI R3,0
.org 0x153B
    ADD16 RP0,RP1 ; instrument.c:552      ADD16 RP0,RP1
.org 0x153D
    LDX R0,[RP0] ; instrument.c:553      LDX R0,[RP0]
.org 0x153F
    LDI R1,0x00 ; instrument.c:554      LDI R1,0
.org 0x1542
    LDI R1,0x00 ; instrument.c:555      LDI R1,0
.org 0x1545
    POP16 RP1 ; instrument.c:556      POP16 RP1
.org 0x1547
    STX [RP1],R0 ; instrument.c:557      STX [RP1],R0
.org 0x1549
    LDXI R0,[RP3+2] ; instrument.c:559      LDXI R0,[RP3+2]
.org 0x154C
    LDI R1,0x00 ; instrument.c:560      LDI R1,0
.org 0x154F
    INC16 RP0 ; instrument.c:561      INC16 RP0
.org 0x1551
    LDI R1,0x00 ; instrument.c:562      LDI R1,0
.org 0x1554
    STXI [RP3+2],R0 ; instrument.c:563      STXI [RP3+2],R0
.org 0x1557
    LDXI R0,[RP3+2] ; instrument.c:565      LDXI R0,[RP3+2]
.org 0x155A
    LDI R1,0x00 ; instrument.c:566      LDI R1,0
.org 0x155D
    LDI16 RP1,0x000F ; instrument.c:567      LDI16 RP1,0x000F
.org 0x1561
    CMP16 RP0,RP1 ; instrument.c:568      CMP16 RP0,RP1
.org 0x1563
    BLT -97 ; instrument.c:569      BLT L_67
.org 0x1565
    LD R0,[0x8196] ; instrument.c:573      LD R0,[c_6368616E6E656C]
.org 0x1569
    LDI R1,0x00 ; instrument.c:574      LDI R1,0
.org 0x156C
    LDI R1,0x00 ; instrument.c:575      LDI R1,0
.org 0x156F
    PUSH16 RP0 ; instrument.c:576      PUSH16 RP0
.org 0x1571
    CALL 0x11FD ; instrument.c:577      CALL c_696E737472756D656E745F6170706C79
.org 0x1574
    ADJSP +2 ; instrument.c:578      ADJSP +2
.org 0x1576
    LDI16 RP0,0x0000 ; instrument.c:585      LDI16 RP0,0
.org 0x157A
    LDI16 RP1,0x000A ; instrument.c:587      LDI16 RP1,10
.org 0x157E
    ADD16 RP3,RP1 ; instrument.c:588      ADD16 RP3,RP1
.org 0x1580
    RET ; instrument.c:589      RET
.org 0x1581
    LDI16 RP1,0x000C ; instrument.c:593      LDI16 RP1,12
.org 0x1585
    SUB16 RP3,RP1 ; instrument.c:594      SUB16 RP3,RP1
.org 0x1587
    LDI16 RP1,0xA000 ; instrument.c:595      LDI16 RP1,0xA000
.org 0x158B
    CMP16 RP3,RP1 ; instrument.c:596      CMP16 RP3,RP1
.org 0x158D
    BHS +3 ; instrument.c:597      BHS +3
.org 0x158F
    JMP 0x18F8 ; instrument.c:598      JMP __frame_fault
.org 0x1592
    LDI16 RP0,0x0001 ; instrument.c:605      LDI16 RP0,0x0001
.org 0x1596
    LDI R1,0x00 ; instrument.c:606      LDI R1,0
.org 0x1599
    PUSH16 RP0 ; instrument.c:607      PUSH16 RP0
.org 0x159B
    LDI16 RP0,0x0000 ; instrument.c:608      LDI16 RP0,0x0000
.org 0x159F
    LDI R1,0x00 ; instrument.c:609      LDI R1,0
.org 0x15A2
    PUSH16 RP0 ; instrument.c:610      PUSH16 RP0
.org 0x15A4
    LDI16 RP0,0x1914 ; instrument.c:611      LDI16 RP0,str_0
.org 0x15A8
    PUSH16 RP0 ; instrument.c:612      PUSH16 RP0
.org 0x15AA
    CALL 0x45E1 ; instrument.c:613      CALL c_746578745F6174
.org 0x15AD
    ADJSP +6 ; instrument.c:614      ADJSP +6
.org 0x15AF
    LDI16 RP0,0x0001 ; instrument.c:615      LDI16 RP0,0x0001
.org 0x15B3
    LDI R1,0x00 ; instrument.c:616      LDI R1,0
.org 0x15B6
    PUSH16 RP0 ; instrument.c:617      PUSH16 RP0
.org 0x15B8
    LDI16 RP0,0x0002 ; instrument.c:618      LDI16 RP0,0x0002
.org 0x15BC
    LDI R1,0x00 ; instrument.c:619      LDI R1,0
.org 0x15BF
    PUSH16 RP0 ; instrument.c:620      PUSH16 RP0
.org 0x15C1
    LDI16 RP0,0x1931 ; instrument.c:621      LDI16 RP0,str_1
.org 0x15C5
    PUSH16 RP0 ; instrument.c:622      PUSH16 RP0
.org 0x15C7
    CALL 0x45E1 ; instrument.c:623      CALL c_746578745F6174
.org 0x15CA
    ADJSP +6 ; instrument.c:624      ADJSP +6
.org 0x15CC
    LDI16 RP0,0x000A ; instrument.c:625      LDI16 RP0,0x000A
.org 0x15D0
    LDI R1,0x00 ; instrument.c:626      LDI R1,0
.org 0x15D3
    PUSH16 RP0 ; instrument.c:627      PUSH16 RP0
.org 0x15D5
    LDI16 RP0,0x0002 ; instrument.c:628      LDI16 RP0,0x0002
.org 0x15D9
    LDI R1,0x00 ; instrument.c:629      LDI R1,0
.org 0x15DC
    PUSH16 RP0 ; instrument.c:630      PUSH16 RP0
.org 0x15DE
    LDI16 RP0,0x003A ; instrument.c:631      LDI16 RP0,0x003A
.org 0x15E2
    LD R2,[0x8196] ; instrument.c:632      LD R2,[c_6368616E6E656C]
.org 0x15E6
    LDI R3,0x00 ; instrument.c:633      LDI R3,0
.org 0x15E9
    ADD16 RP0,RP1 ; instrument.c:634      ADD16 RP0,RP1
.org 0x15EB
    INC16 RP0 ; instrument.c:635      INC16 RP0
.org 0x15ED
    LDI R1,0x00 ; instrument.c:636      LDI R1,0
.org 0x15F0
    PUSH16 RP0 ; instrument.c:637      PUSH16 RP0
.org 0x15F2
    CALL 0x468B ; instrument.c:638      CALL c_707574
.org 0x15F5
    ADJSP +6 ; instrument.c:639      ADJSP +6
.org 0x15F7
    LDI16 RP0,0x0000 ; instrument.c:640      LDI16 RP0,0x0000
.org 0x15FB
    LDI R1,0x00 ; instrument.c:641      LDI R1,0
.org 0x15FE
    STXI [RP3+0],R0 ; instrument.c:642      STXI [RP3+0],R0
.org 0x1601
    JMP 0x1885 ; instrument.c:643      JMP L_82
.org 0x1604
    LDXI R0,[RP3+0] ; instrument.c:645      LDXI R0,[RP3+0]
.org 0x1607
    LDI R1,0x00 ; instrument.c:646      LDI R1,0
.org 0x160A
    LDI16 RP1,0x0000 ; instrument.c:647      LDI16 RP1,0x0000
.org 0x160E
    CMP16 RP0,RP1 ; instrument.c:648      CMP16 RP0,RP1
.org 0x1610
    BNE +3 ; instrument.c:649      BNE +3
.org 0x1612
    JMP 0x16A7 ; instrument.c:650      JMP L_85
.org 0x1615
    LDI16 RP1,0x0001 ; instrument.c:651      LDI16 RP1,0x0001
.org 0x1619
    CMP16 RP0,RP1 ; instrument.c:652      CMP16 RP0,RP1
.org 0x161B
    BNE +3 ; instrument.c:653      BNE +3
.org 0x161D
    JMP 0x16B1 ; instrument.c:654      JMP L_86
.org 0x1620
    LDI16 RP1,0x0002 ; instrument.c:655      LDI16 RP1,0x0002
.org 0x1624
    CMP16 RP0,RP1 ; instrument.c:656      CMP16 RP0,RP1
.org 0x1626
    BNE +3 ; instrument.c:657      BNE +3
.org 0x1628
    JMP 0x16BB ; instrument.c:658      JMP L_87
.org 0x162B
    LDI16 RP1,0x0003 ; instrument.c:659      LDI16 RP1,0x0003
.org 0x162F
    CMP16 RP0,RP1 ; instrument.c:660      CMP16 RP0,RP1
.org 0x1631
    BNE +3 ; instrument.c:661      BNE +3
.org 0x1633
    JMP 0x16C4 ; instrument.c:662      JMP L_88
.org 0x1636
    LDI16 RP1,0x0004 ; instrument.c:663      LDI16 RP1,0x0004
.org 0x163A
    CMP16 RP0,RP1 ; instrument.c:664      CMP16 RP0,RP1
.org 0x163C
    BNE +3 ; instrument.c:665      BNE +3
.org 0x163E
    JMP 0x16CD ; instrument.c:666      JMP L_89
.org 0x1641
    LDI16 RP1,0x0005 ; instrument.c:667      LDI16 RP1,0x0005
.org 0x1645
    CMP16 RP0,RP1 ; instrument.c:668      CMP16 RP0,RP1
.org 0x1647
    BNE +3 ; instrument.c:669      BNE +3
.org 0x1649
    JMP 0x16D6 ; instrument.c:670      JMP L_90
.org 0x164C
    LDI16 RP1,0x0006 ; instrument.c:671      LDI16 RP1,0x0006
.org 0x1650
    CMP16 RP0,RP1 ; instrument.c:672      CMP16 RP0,RP1
.org 0x1652
    BNE +3 ; instrument.c:673      BNE +3
.org 0x1654
    JMP 0x16DF ; instrument.c:674      JMP L_91
.org 0x1657
    LDI16 RP1,0x0007 ; instrument.c:675      LDI16 RP1,0x0007
.org 0x165B
    CMP16 RP0,RP1 ; instrument.c:676      CMP16 RP0,RP1
.org 0x165D
    BNE +3 ; instrument.c:677      BNE +3
.org 0x165F
    JMP 0x16E8 ; instrument.c:678      JMP L_92
.org 0x1662
    LDI16 RP1,0x0008 ; instrument.c:679      LDI16 RP1,0x0008
.org 0x1666
    CMP16 RP0,RP1 ; instrument.c:680      CMP16 RP0,RP1
.org 0x1668
    BNE +3 ; instrument.c:681      BNE +3
.org 0x166A
    JMP 0x16F1 ; instrument.c:682      JMP L_93
.org 0x166D
    LDI16 RP1,0x0009 ; instrument.c:683      LDI16 RP1,0x0009
.org 0x1671
    CMP16 RP0,RP1 ; instrument.c:684      CMP16 RP0,RP1
.org 0x1673
    BNE +3 ; instrument.c:685      BNE +3
.org 0x1675
    JMP 0x16FA ; instrument.c:686      JMP L_94
.org 0x1678
    LDI16 RP1,0x000A ; instrument.c:687      LDI16 RP1,0x000A
.org 0x167C
    CMP16 RP0,RP1 ; instrument.c:688      CMP16 RP0,RP1
.org 0x167E
    BNE +3 ; instrument.c:689      BNE +3
.org 0x1680
    JMP 0x1703 ; instrument.c:690      JMP L_95
.org 0x1683
    LDI16 RP1,0x000B ; instrument.c:691      LDI16 RP1,0x000B
.org 0x1687
    CMP16 RP0,RP1 ; instrument.c:692      CMP16 RP0,RP1
.org 0x1689
    BNE +3 ; instrument.c:693      BNE +3
.org 0x168B
    JMP 0x170C ; instrument.c:694      JMP L_96
.org 0x168E
    LDI16 RP1,0x000C ; instrument.c:695      LDI16 RP1,0x000C
.org 0x1692
    CMP16 RP0,RP1 ; instrument.c:696      CMP16 RP0,RP1
.org 0x1694
    BNE +3 ; instrument.c:697      BNE +3
.org 0x1696
    JMP 0x1715 ; instrument.c:698      JMP L_97
.org 0x1699
    LDI16 RP1,0x000D ; instrument.c:699      LDI16 RP1,0x000D
.org 0x169D
    CMP16 RP0,RP1 ; instrument.c:700      CMP16 RP0,RP1
.org 0x169F
    BNE +3 ; instrument.c:701      BNE +3
.org 0x16A1
    JMP 0x171E ; instrument.c:702      JMP L_98
.org 0x16A4
    JMP 0x1727 ; instrument.c:703      JMP L_99
.org 0x16A7
    LDI16 RP0,0x1939 ; instrument.c:705      LDI16 RP0,str_2
.org 0x16AB
    STXI16 [RP3+3],RP0 ; instrument.c:706      STXI16 [RP3+3],RP0
.org 0x16AE
    JMP 0x1730 ; instrument.c:707      JMP L_84
.org 0x16B1
    LDI16 RP0,0x193F ; instrument.c:709      LDI16 RP0,str_3
.org 0x16B5
    STXI16 [RP3+3],RP0 ; instrument.c:710      STXI16 [RP3+3],RP0
.org 0x16B8
    JMP 0x1730 ; instrument.c:711      JMP L_84
.org 0x16BB
    LDI16 RP0,0x1946 ; instrument.c:713      LDI16 RP0,str_4
.org 0x16BF
    STXI16 [RP3+3],RP0 ; instrument.c:714      STXI16 [RP3+3],RP0
.org 0x16C2
    JR +108 ; instrument.c:715      JR L_84
.org 0x16C4
    LDI16 RP0,0x194A ; instrument.c:717      LDI16 RP0,str_5
.org 0x16C8
    STXI16 [RP3+3],RP0 ; instrument.c:718      STXI16 [RP3+3],RP0
.org 0x16CB
    JR +99 ; instrument.c:719      JR L_84
.org 0x16CD
    LDI16 RP0,0x1950 ; instrument.c:721      LDI16 RP0,str_6
.org 0x16D1
    STXI16 [RP3+3],RP0 ; instrument.c:722      STXI16 [RP3+3],RP0
.org 0x16D4
    JR +90 ; instrument.c:723      JR L_84
.org 0x16D6
    LDI16 RP0,0x1959 ; instrument.c:725      LDI16 RP0,str_7
.org 0x16DA
    STXI16 [RP3+3],RP0 ; instrument.c:726      STXI16 [RP3+3],RP0
.org 0x16DD
    JR +81 ; instrument.c:727      JR L_84
.org 0x16DF
    LDI16 RP0,0x1963 ; instrument.c:729      LDI16 RP0,str_8
.org 0x16E3
    STXI16 [RP3+3],RP0 ; instrument.c:730      STXI16 [RP3+3],RP0
.org 0x16E6
    JR +72 ; instrument.c:731      JR L_84
.org 0x16E8
    LDI16 RP0,0x196C ; instrument.c:733      LDI16 RP0,str_9
.org 0x16EC
    STXI16 [RP3+3],RP0 ; instrument.c:734      STXI16 [RP3+3],RP0
.org 0x16EF
    JR +63 ; instrument.c:735      JR L_84
.org 0x16F1
    LDI16 RP0,0x1974 ; instrument.c:737      LDI16 RP0,str_10
.org 0x16F5
    STXI16 [RP3+3],RP0 ; instrument.c:738      STXI16 [RP3+3],RP0
.org 0x16F8
    JR +54 ; instrument.c:739      JR L_84
.org 0x16FA
    LDI16 RP0,0x197E ; instrument.c:741      LDI16 RP0,str_11
.org 0x16FE
    STXI16 [RP3+3],RP0 ; instrument.c:742      STXI16 [RP3+3],RP0
.org 0x1701
    JR +45 ; instrument.c:743      JR L_84
.org 0x1703
    LDI16 RP0,0x1988 ; instrument.c:745      LDI16 RP0,str_12
.org 0x1707
    STXI16 [RP3+3],RP0 ; instrument.c:746      STXI16 [RP3+3],RP0
.org 0x170A
    JR +36 ; instrument.c:747      JR L_84
.org 0x170C
    LDI16 RP0,0x1990 ; instrument.c:749      LDI16 RP0,str_13
.org 0x1710
    STXI16 [RP3+3],RP0 ; instrument.c:750      STXI16 [RP3+3],RP0
.org 0x1713
    JR +27 ; instrument.c:751      JR L_84
.org 0x1715
    LDI16 RP0,0x1999 ; instrument.c:753      LDI16 RP0,str_14
.org 0x1719
    STXI16 [RP3+3],RP0 ; instrument.c:754      STXI16 [RP3+3],RP0
.org 0x171C
    JR +18 ; instrument.c:755      JR L_84
.org 0x171E
    LDI16 RP0,0x19A1 ; instrument.c:757      LDI16 RP0,str_15
.org 0x1722
    STXI16 [RP3+3],RP0 ; instrument.c:758      STXI16 [RP3+3],RP0
.org 0x1725
    JR +9 ; instrument.c:759      JR L_84
.org 0x1727
    LDI16 RP0,0x19AB ; instrument.c:761      LDI16 RP0,str_16
.org 0x172B
    STXI16 [RP3+3],RP0 ; instrument.c:762      STXI16 [RP3+3],RP0
.org 0x172E
    JR +0 ; instrument.c:763      JR L_84
.org 0x1730
    LDI16 RP0,0x8012 ; instrument.c:765      LDI16 RP0,c_696E737472756D656E7473
.org 0x1734
    PUSH16 RP0 ; instrument.c:766      PUSH16 RP0
.org 0x1736
    LD R0,[0x8196] ; instrument.c:767      LD R0,[c_6368616E6E656C]
.org 0x173A
    LDI R1,0x00 ; instrument.c:768      LDI R1,0
.org 0x173D
    SHL R0 ; instrument.c:769      SHL R0
.org 0x173F
    RCL R1 ; instrument.c:770      RCL R1
.org 0x1741
    SHL R0 ; instrument.c:771      SHL R0
.org 0x1743
    RCL R1 ; instrument.c:772      RCL R1
.org 0x1745
    SHL R0 ; instrument.c:773      SHL R0
.org 0x1747
    RCL R1 ; instrument.c:774      RCL R1
.org 0x1749
    SHL R0 ; instrument.c:775      SHL R0
.org 0x174B
    RCL R1 ; instrument.c:776      RCL R1
.org 0x174D
    LDXI R2,[RP3+0] ; instrument.c:777      LDXI R2,[RP3+0]
.org 0x1750
    LDI R3,0x00 ; instrument.c:778      LDI R3,0
.org 0x1753
    ADD16 RP0,RP1 ; instrument.c:779      ADD16 RP0,RP1
.org 0x1755
    MOV16 RP1,RP0 ; instrument.c:780      MOV16 RP1,RP0
.org 0x1757
    POP16 RP0 ; instrument.c:781      POP16 RP0
.org 0x1759
    ADD16 RP0,RP1 ; instrument.c:782      ADD16 RP0,RP1
.org 0x175B
    LDX R0,[RP0] ; instrument.c:783      LDX R0,[RP0]
.org 0x175D
    LDI R1,0x00 ; instrument.c:784      LDI R1,0
.org 0x1760
    LDI R1,0x00 ; instrument.c:785      LDI R1,0
.org 0x1763
    STXI [RP3+2],R0 ; instrument.c:786      STXI [RP3+2],R0
.org 0x1766
    LDI16 RP0,0x0001 ; instrument.c:787      LDI16 RP0,0x0001
.org 0x176A
    LDI R1,0x00 ; instrument.c:788      LDI R1,0
.org 0x176D
    PUSH16 RP0 ; instrument.c:789      PUSH16 RP0
.org 0x176F
    LDI16 RP0,0x0005 ; instrument.c:790      LDI16 RP0,0x0005
.org 0x1773
    LDXI R2,[RP3+0] ; instrument.c:791      LDXI R2,[RP3+0]
.org 0x1776
    LDI R3,0x00 ; instrument.c:792      LDI R3,0
.org 0x1779
    ADD16 RP0,RP1 ; instrument.c:793      ADD16 RP0,RP1
.org 0x177B
    LDI R1,0x00 ; instrument.c:794      LDI R1,0
.org 0x177E
    PUSH16 RP0 ; instrument.c:795      PUSH16 RP0
.org 0x1780
    LDXI R0,[RP3+0] ; instrument.c:796      LDXI R0,[RP3+0]
.org 0x1783
    LDI R1,0x00 ; instrument.c:797      LDI R1,0
.org 0x1786
    LD R2,[0x8011] ; instrument.c:798      LD R2,[c_706172616D65746572]
.org 0x178A
    LDI R3,0x00 ; instrument.c:799      LDI R3,0
.org 0x178D
    CMP16 RP0,RP1 ; instrument.c:800      CMP16 RP0,RP1
.org 0x178F
    BNE +6 ; instrument.c:801      BNE L_100
.org 0x1791
    LDI16 RP0,0x0009 ; instrument.c:803      LDI16 RP0,0x0009
.org 0x1795
    JR +4 ; instrument.c:804      JR L_101
.org 0x1797
    LDI16 RP0,0x0000 ; instrument.c:806      LDI16 RP0,0x0000
.org 0x179B
    LDI R1,0x00 ; instrument.c:808      LDI R1,0
.org 0x179E
    PUSH16 RP0 ; instrument.c:809      PUSH16 RP0
.org 0x17A0
    CALL 0x468B ; instrument.c:810      CALL c_707574
.org 0x17A3
    ADJSP +6 ; instrument.c:811      ADJSP +6
.org 0x17A5
    LDI16 RP0,0x0003 ; instrument.c:812      LDI16 RP0,0x0003
.org 0x17A9
    LDI R1,0x00 ; instrument.c:813      LDI R1,0
.org 0x17AC
    PUSH16 RP0 ; instrument.c:814      PUSH16 RP0
.org 0x17AE
    LDI16 RP0,0x0005 ; instrument.c:815      LDI16 RP0,0x0005
.org 0x17B2
    LDXI R2,[RP3+0] ; instrument.c:816      LDXI R2,[RP3+0]
.org 0x17B5
    LDI R3,0x00 ; instrument.c:817      LDI R3,0
.org 0x17B8
    ADD16 RP0,RP1 ; instrument.c:818      ADD16 RP0,RP1
.org 0x17BA
    LDI R1,0x00 ; instrument.c:819      LDI R1,0
.org 0x17BD
    PUSH16 RP0 ; instrument.c:820      PUSH16 RP0
.org 0x17BF
    LDXI16 RP0,[RP3+3] ; instrument.c:821      LDXI16 RP0,[RP3+3]
.org 0x17C2
    PUSH16 RP0 ; instrument.c:822      PUSH16 RP0
.org 0x17C4
    CALL 0x45E1 ; instrument.c:823      CALL c_746578745F6174
.org 0x17C7
    ADJSP +6 ; instrument.c:824      ADJSP +6
.org 0x17C9
    LDI16 RP0,0x000F ; instrument.c:825      LDI16 RP0,0x000F
.org 0x17CD
    LDI R1,0x00 ; instrument.c:826      LDI R1,0
.org 0x17D0
    PUSH16 RP0 ; instrument.c:827      PUSH16 RP0
.org 0x17D2
    LDI16 RP0,0x0005 ; instrument.c:828      LDI16 RP0,0x0005
.org 0x17D6
    LDXI R2,[RP3+0] ; instrument.c:829      LDXI R2,[RP3+0]
.org 0x17D9
    LDI R3,0x00 ; instrument.c:830      LDI R3,0
.org 0x17DC
    ADD16 RP0,RP1 ; instrument.c:831      ADD16 RP0,RP1
.org 0x17DE
    LDI R1,0x00 ; instrument.c:832      LDI R1,0
.org 0x17E1
    PUSH16 RP0 ; instrument.c:833      PUSH16 RP0
.org 0x17E3
    LDXI R0,[RP3+2] ; instrument.c:834      LDXI R0,[RP3+2]
.org 0x17E6
    LDI R1,0x00 ; instrument.c:835      LDI R1,0
.org 0x17E9
    LDI R1,0x00 ; instrument.c:836      LDI R1,0
.org 0x17EC
    PUSH16 RP0 ; instrument.c:837      PUSH16 RP0
.org 0x17EE
    CALL 0x4030 ; instrument.c:838      CALL c_646967697473
.org 0x17F1
    ADJSP +6 ; instrument.c:839      ADJSP +6
.org 0x17F3
    LDI16 RP0,0x0000 ; instrument.c:840      LDI16 RP0,0x0000
.org 0x17F7
    LDI R1,0x00 ; instrument.c:841      LDI R1,0
.org 0x17FA
    STXI [RP3+1],R0 ; instrument.c:842      STXI [RP3+1],R0
.org 0x17FD
    JR +106 ; instrument.c:843      JR L_106
.org 0x17FF
    LDI16 RP0,0x0014 ; instrument.c:845      LDI16 RP0,0x0014
.org 0x1803
    LDXI R2,[RP3+1] ; instrument.c:846      LDXI R2,[RP3+1]
.org 0x1806
    LDI R3,0x00 ; instrument.c:847      LDI R3,0
.org 0x1809
    ADD16 RP0,RP1 ; instrument.c:848      ADD16 RP0,RP1
.org 0x180B
    LDI R1,0x00 ; instrument.c:849      LDI R1,0
.org 0x180E
    PUSH16 RP0 ; instrument.c:850      PUSH16 RP0
.org 0x1810
    LDI16 RP0,0x0005 ; instrument.c:851      LDI16 RP0,0x0005
.org 0x1814
    LDXI R2,[RP3+0] ; instrument.c:852      LDXI R2,[RP3+0]
.org 0x1817
    LDI R3,0x00 ; instrument.c:853      LDI R3,0
.org 0x181A
    ADD16 RP0,RP1 ; instrument.c:854      ADD16 RP0,RP1
.org 0x181C
    LDI R1,0x00 ; instrument.c:855      LDI R1,0
.org 0x181F
    PUSH16 RP0 ; instrument.c:856      PUSH16 RP0
.org 0x1821
    LDXI R0,[RP3+1] ; instrument.c:857      LDXI R0,[RP3+1]
.org 0x1824
    LDI R1,0x00 ; instrument.c:858      LDI R1,0
.org 0x1827
    PUSH16 RP0 ; instrument.c:859      PUSH16 RP0
.org 0x1829
    LDXI R0,[RP3+2] ; instrument.c:860      LDXI R0,[RP3+2]
.org 0x182C
    LDI R1,0x00 ; instrument.c:861      LDI R1,0
.org 0x182F
    SAR R1 ; instrument.c:862      SAR R1
.org 0x1831
    RCR R0 ; instrument.c:863      RCR R0
.org 0x1833
    SAR R1 ; instrument.c:864      SAR R1
.org 0x1835
    RCR R0 ; instrument.c:865      RCR R0
.org 0x1837
    SAR R1 ; instrument.c:866      SAR R1
.org 0x1839
    RCR R0 ; instrument.c:867      RCR R0
.org 0x183B
    SAR R1 ; instrument.c:868      SAR R1
.org 0x183D
    RCR R0 ; instrument.c:869      RCR R0
.org 0x183F
    MOV16 RP1,RP0 ; instrument.c:870      MOV16 RP1,RP0
.org 0x1841
    POP16 RP0 ; instrument.c:871      POP16 RP0
.org 0x1843
    CMP16 RP0,RP1 ; instrument.c:872      CMP16 RP0,RP1
.org 0x1845
    BGE +6 ; instrument.c:873      BGE L_107
.org 0x1847
    LDI16 RP0,0x0003 ; instrument.c:875      LDI16 RP0,0x0003
.org 0x184B
    JR +4 ; instrument.c:876      JR L_108
.org 0x184D
    LDI16 RP0,0x0001 ; instrument.c:878      LDI16 RP0,0x0001
.org 0x1851
    LDI R1,0x00 ; instrument.c:880      LDI R1,0
.org 0x1854
    PUSH16 RP0 ; instrument.c:881      PUSH16 RP0
.org 0x1856
    CALL 0x468B ; instrument.c:882      CALL c_707574
.org 0x1859
    ADJSP +6 ; instrument.c:883      ADJSP +6
.org 0x185B
    LDXI R0,[RP3+1] ; instrument.c:885      LDXI R0,[RP3+1]
.org 0x185E
    LDI R1,0x00 ; instrument.c:886      LDI R1,0
.org 0x1861
    INC16 RP0 ; instrument.c:887      INC16 RP0
.org 0x1863
    LDI R1,0x00 ; instrument.c:888      LDI R1,0
.org 0x1866
    STXI [RP3+1],R0 ; instrument.c:889      STXI [RP3+1],R0
.org 0x1869
    LDXI R0,[RP3+1] ; instrument.c:891      LDXI R0,[RP3+1]
.org 0x186C
    LDI R1,0x00 ; instrument.c:892      LDI R1,0
.org 0x186F
    LDI16 RP1,0x0010 ; instrument.c:893      LDI16 RP1,0x0010
.org 0x1873
    CMP16 RP0,RP1 ; instrument.c:894      CMP16 RP0,RP1
.org 0x1875
    BLT -120 ; instrument.c:895      BLT L_103
.org 0x1877
    LDXI R0,[RP3+0] ; instrument.c:901      LDXI R0,[RP3+0]
.org 0x187A
    LDI R1,0x00 ; instrument.c:902      LDI R1,0
.org 0x187D
    INC16 RP0 ; instrument.c:903      INC16 RP0
.org 0x187F
    LDI R1,0x00 ; instrument.c:904      LDI R1,0
.org 0x1882
    STXI [RP3+0],R0 ; instrument.c:905      STXI [RP3+0],R0
.org 0x1885
    LDXI R0,[RP3+0] ; instrument.c:907      LDXI R0,[RP3+0]
.org 0x1888
    LDI R1,0x00 ; instrument.c:908      LDI R1,0
.org 0x188B
    LDI16 RP1,0x000F ; instrument.c:909      LDI16 RP1,0x000F
.org 0x188F
    CMP16 RP0,RP1 ; instrument.c:910      CMP16 RP0,RP1
.org 0x1891
    BGE +3 ; instrument.c:911      BGE +3
.org 0x1893
    JMP 0x1604 ; instrument.c:912      JMP L_79
.org 0x1896
    LDI16 RP0,0x0001 ; instrument.c:915      LDI16 RP0,0x0001
.org 0x189A
    LDI R1,0x00 ; instrument.c:916      LDI R1,0
.org 0x189D
    PUSH16 RP0 ; instrument.c:917      PUSH16 RP0
.org 0x189F
    LDI16 RP0,0x0017 ; instrument.c:918      LDI16 RP0,0x0017
.org 0x18A3
    LDI R1,0x00 ; instrument.c:919      LDI R1,0
.org 0x18A6
    PUSH16 RP0 ; instrument.c:920      PUSH16 RP0
.org 0x18A8
    LDI16 RP0,0x19B5 ; instrument.c:921      LDI16 RP0,str_17
.org 0x18AC
    PUSH16 RP0 ; instrument.c:922      PUSH16 RP0
.org 0x18AE
    CALL 0x45E1 ; instrument.c:923      CALL c_746578745F6174
.org 0x18B1
    ADJSP +6 ; instrument.c:924      ADJSP +6
.org 0x18B3
    LDI16 RP0,0x0001 ; instrument.c:925      LDI16 RP0,0x0001
.org 0x18B7
    LDI R1,0x00 ; instrument.c:926      LDI R1,0
.org 0x18BA
    PUSH16 RP0 ; instrument.c:927      PUSH16 RP0
.org 0x18BC
    LDI16 RP0,0x0018 ; instrument.c:928      LDI16 RP0,0x0018
.org 0x18C0
    LDI R1,0x00 ; instrument.c:929      LDI R1,0
.org 0x18C3
    PUSH16 RP0 ; instrument.c:930      PUSH16 RP0
.org 0x18C5
    LDI16 RP0,0x19D5 ; instrument.c:931      LDI16 RP0,str_18
.org 0x18C9
    PUSH16 RP0 ; instrument.c:932      PUSH16 RP0
.org 0x18CB
    CALL 0x45E1 ; instrument.c:933      CALL c_746578745F6174
.org 0x18CE
    ADJSP +6 ; instrument.c:934      ADJSP +6
.org 0x18D0
    LDI16 RP0,0x0001 ; instrument.c:935      LDI16 RP0,0x0001
.org 0x18D4
    LDI R1,0x00 ; instrument.c:936      LDI R1,0
.org 0x18D7
    PUSH16 RP0 ; instrument.c:937      PUSH16 RP0
.org 0x18D9
    LDI16 RP0,0x0019 ; instrument.c:938      LDI16 RP0,0x0019
.org 0x18DD
    LDI R1,0x00 ; instrument.c:939      LDI R1,0
.org 0x18E0
    PUSH16 RP0 ; instrument.c:940      PUSH16 RP0
.org 0x18E2
    LDI16 RP0,0x19F1 ; instrument.c:941      LDI16 RP0,str_19
.org 0x18E6
    PUSH16 RP0 ; instrument.c:942      PUSH16 RP0
.org 0x18E8
    CALL 0x45E1 ; instrument.c:943      CALL c_746578745F6174
.org 0x18EB
    ADJSP +6 ; instrument.c:944      ADJSP +6
.org 0x18ED
    LDI16 RP0,0x0000 ; instrument.c:946      LDI16 RP0,0
.org 0x18F1
    LDI16 RP1,0x000C ; instrument.c:948      LDI16 RP1,12
.org 0x18F5
    ADD16 RP3,RP1 ; instrument.c:949      ADD16 RP3,RP1
.org 0x18F7
    RET ; instrument.c:950      RET
.org 0x18F8
    HALT ; instrument.c:952      HALT
.org 0x18F9
    JR -3 ; instrument.c:953      JR __frame_fault
.org 0x18FB
    LDI16 RP2,0x0000 ; instrument.c:956      LDI16 RP2,0
.org 0x18FF
    SHR R3 ; instrument.c:958      SHR R3
.org 0x1901
    RCR R2 ; instrument.c:959      RCR R2
.org 0x1903
    BCC +2 ; instrument.c:960      BCC __mul_next
.org 0x1905
    ADD16 RP2,RP0 ; instrument.c:961      ADD16 RP2,RP0
.org 0x1907
    ADD16 RP0,RP0 ; instrument.c:963      ADD16 RP0,RP0
.org 0x1909
    TEST R3,R3 ; instrument.c:964      TEST R3,R3
.org 0x190B
    BNE -14 ; instrument.c:965      BNE __mul_loop
.org 0x190D
    TEST R2,R2 ; instrument.c:966      TEST R2,R2
.org 0x190F
    BNE -18 ; instrument.c:967      BNE __mul_loop
.org 0x1911
    MOV16 RP0,RP2 ; instrument.c:968      MOV16 RP0,RP2
.org 0x1913
    RET ; instrument.c:969      RET
.org 0x1914
    .byte 0x41,0x48,0x4E,0x20,0x54,0x52,0x41,0x43,0x4B,0x45,0x52,0x20,0x20,0x56,0x30,0x33
.org 0x1924
    .byte 0x31,0x20,0x20,0x46,0x4D,0x20,0x45,0x44,0x49,0x54,0x4F,0x52,0x00
.org 0x1931
    .byte 0x43,0x48,0x41,0x4E,0x4E,0x45,0x4C,0x00
.org 0x1939
    .byte 0x46,0x4C,0x41,0x47,0x53,0x00
.org 0x193F
    .byte 0x56,0x4F,0x4C,0x55,0x4D,0x45,0x00
.org 0x1946
    .byte 0x50,0x41,0x4E,0x00
.org 0x194A
    .byte 0x52,0x41,0x54,0x49,0x4F,0x00
.org 0x1950
    .byte 0x46,0x4D,0x20,0x49,0x4E,0x44,0x45,0x58,0x00
.org 0x1959
    .byte 0x4D,0x4F,0x44,0x20,0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x1963
    .byte 0x43,0x20,0x41,0x54,0x54,0x41,0x43,0x4B,0x00
.org 0x196C
    .byte 0x43,0x20,0x44,0x45,0x43,0x41,0x59,0x00
.org 0x1974
    .byte 0x43,0x20,0x53,0x55,0x53,0x54,0x41,0x49,0x4E,0x00
.org 0x197E
    .byte 0x43,0x20,0x52,0x45,0x4C,0x45,0x41,0x53,0x45,0x00
.org 0x1988
    .byte 0x43,0x20,0x4C,0x45,0x56,0x45,0x4C,0x00
.org 0x1990
    .byte 0x4D,0x20,0x41,0x54,0x54,0x41,0x43,0x4B,0x00
.org 0x1999
    .byte 0x4D,0x20,0x44,0x45,0x43,0x41,0x59,0x00
.org 0x19A1
    .byte 0x4D,0x20,0x53,0x55,0x53,0x54,0x41,0x49,0x4E,0x00
.org 0x19AB
    .byte 0x4D,0x20,0x52,0x45,0x4C,0x45,0x41,0x53,0x45,0x00
.org 0x19B5
    .byte 0x55,0x50,0x20,0x44,0x4F,0x57,0x4E,0x20,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x20
.org 0x19C5
    .byte 0x4C,0x45,0x46,0x54,0x20,0x52,0x49,0x47,0x48,0x54,0x20,0x45,0x44,0x49,0x54,0x00
.org 0x19D5
    .byte 0x54,0x41,0x42,0x20,0x43,0x48,0x41,0x4E,0x4E,0x45,0x4C,0x20,0x20,0x53,0x50,0x41
.org 0x19E5
    .byte 0x43,0x45,0x20,0x41,0x55,0x44,0x49,0x54,0x49,0x4F,0x4E,0x00
.org 0x19F1
    .byte 0x42,0x41,0x43,0x4B,0x53,0x50,0x41,0x43,0x45,0x20,0x52,0x45,0x53,0x45,0x54,0x20
.org 0x1A01
    .byte 0x20,0x46,0x35,0x20,0x50,0x41,0x54,0x54,0x45,0x52,0x4E,0x00
.org 0x1A0D
    .byte 0x00,0x4B,0x80,0x10,0x3C,0xA0,0x00,0x0C,0x1E,0x04,0xFF,0x01,0x12,0x78,0x05,0x00
.org 0x1A1D
    LDI16 RP0,0x80A2 ; main.c:63      LDI16 RP0,g_plan_name_0
.org 0x1A21
    LDI16 RP1,0x25B7 ; main.c:64      LDI16 RP1,init_0
.org 0x1A25
    LDI16 RP2,0x000B ; main.c:65      LDI16 RP2,11
.org 0x1A29
    PUSH16 RP3 ; main.c:66      PUSH16 RP3
.org 0x1A2B
    LDX R6,[RP1] ; main.c:68      LDX R6,[RP1]
.org 0x1A2D
    STX [RP0],R6 ; main.c:69      STX [RP0],R6
.org 0x1A2F
    INC16 RP0 ; main.c:70      INC16 RP0
.org 0x1A31
    INC16 RP1 ; main.c:71      INC16 RP1
.org 0x1A33
    DEC16 RP2 ; main.c:72      DEC16 RP2
.org 0x1A35
    BNE -12 ; main.c:73      BNE L_1
.org 0x1A37
    POP16 RP3 ; main.c:74      POP16 RP3
.org 0x1A39
    RET ; main.c:75      RET
.org 0x1A3A
    LDI16 RP1,0x000C ; main.c:79      LDI16 RP1,12
.org 0x1A3E
    SUB16 RP3,RP1 ; main.c:80      SUB16 RP3,RP1
.org 0x1A40
    LDI16 RP1,0xA000 ; main.c:81      LDI16 RP1,0xA000
.org 0x1A44
    CMP16 RP3,RP1 ; main.c:82      CMP16 RP3,RP1
.org 0x1A46
    BHS +3 ; main.c:83      BHS +3
.org 0x1A48
    JMP 0x246A ; main.c:84      JMP __frame_fault
.org 0x1A4B
    CALL 0x3070 ; main.c:87      CALL c_73696C656E6365
.org 0x1A4E
    LDI16 RP0,0x80A2 ; main.c:88      LDI16 RP0,g_plan_name_0
.org 0x1A52
    PUSH16 RP0 ; main.c:89      PUSH16 RP0
.org 0x1A54
    CALL 0x6EA4 ; main.c:90      CALL c_66735F6372656174655F61686D
.org 0x1A57
    ADJSP +2 ; main.c:91      ADJSP +2
.org 0x1A59
    ST16 [0x8528],RP0 ; main.c:92      ST16 [c_66735F77726974655F726573756C74+0],RP0
.org 0x1A5D
    LDI16 RP0,0x0000 ; main.c:93      LDI16 RP0,0x0000
.org 0x1A61
    LDI R1,0x00 ; main.c:94      LDI R1,0
.org 0x1A64
    ST [0x8505],R0 ; main.c:95      ST [c_66735F7265706C616365+0],R0
.org 0x1A68
    LD16 RP0,[0x8528] ; main.c:97      LD16 RP0,[c_66735F77726974655F726573756C74]
.org 0x1A6C
    LDI16 RP1,0x7401 ; main.c:98      LDI16 RP1,0x7401
.org 0x1A70
    CMP16 RP0,RP1 ; main.c:99      CMP16 RP0,RP1
.org 0x1A72
    BNE +42 ; main.c:100      BNE L_5
.org 0x1A74
    LDI16 RP0,0x0001 ; main.c:102      LDI16 RP0,0x0001
.org 0x1A78
    LDI R1,0x00 ; main.c:103      LDI R1,0
.org 0x1A7B
    ST [0x80B4],R0 ; main.c:104      ST [g_pending_18+0],R0
.org 0x1A7F
    LDI16 RP0,0x0001 ; main.c:105      LDI16 RP0,0x0001
.org 0x1A83
    LDI R1,0x00 ; main.c:106      LDI R1,0
.org 0x1A86
    PUSH16 RP0 ; main.c:107      PUSH16 RP0
.org 0x1A88
    LDI16 RP0,0x001C ; main.c:108      LDI16 RP0,0x001C
.org 0x1A8C
    LDI R1,0x00 ; main.c:109      LDI R1,0
.org 0x1A8F
    PUSH16 RP0 ; main.c:110      PUSH16 RP0
.org 0x1A91
    LDI16 RP0,0x24CA ; main.c:111      LDI16 RP0,str_0
.org 0x1A95
    PUSH16 RP0 ; main.c:112      PUSH16 RP0
.org 0x1A97
    CALL 0x45E1 ; main.c:113      CALL c_746578745F6174
.org 0x1A9A
    ADJSP +6 ; main.c:114      ADJSP +6
.org 0x1A9C
    JR +61 ; main.c:116      JR L_6
.org 0x1A9E
    LDI16 RP0,0x0001 ; main.c:119      LDI16 RP0,0x0001
.org 0x1AA2
    LDI R1,0x00 ; main.c:120      LDI R1,0
.org 0x1AA5
    PUSH16 RP0 ; main.c:121      PUSH16 RP0
.org 0x1AA7
    LDI16 RP0,0x001C ; main.c:122      LDI16 RP0,0x001C
.org 0x1AAB
    LDI R1,0x00 ; main.c:123      LDI R1,0
.org 0x1AAE
    PUSH16 RP0 ; main.c:124      PUSH16 RP0
.org 0x1AB0
    LD16 RP0,[0x8528] ; main.c:125      LD16 RP0,[c_66735F77726974655F726573756C74]
.org 0x1AB4
    LDI16 RP1,0x7704 ; main.c:126      LDI16 RP1,0x7704
.org 0x1AB8
    CMP16 RP0,RP1 ; main.c:127      CMP16 RP0,RP1
.org 0x1ABA
    BNE +6 ; main.c:128      BNE L_8
.org 0x1ABC
    LDI16 RP0,0x24E2 ; main.c:130      LDI16 RP0,str_1
.org 0x1AC0
    JR +18 ; main.c:131      JR L_9
.org 0x1AC2
    LD16 RP0,[0x8528] ; main.c:133      LD16 RP0,[c_66735F77726974655F726573756C74]
.org 0x1AC6
    OR R0,R1 ; main.c:134      OR R0,R1
.org 0x1AC8
    BEQ +6 ; main.c:135      BEQ L_10
.org 0x1ACA
    LDI16 RP0,0x24FA ; main.c:137      LDI16 RP0,str_2
.org 0x1ACE
    JR +4 ; main.c:138      JR L_11
.org 0x1AD0
    LDI16 RP0,0x2512 ; main.c:140      LDI16 RP0,str_3
.org 0x1AD4
    PUSH16 RP0 ; main.c:143      PUSH16 RP0
.org 0x1AD6
    CALL 0x45E1 ; main.c:144      CALL c_746578745F6174
.org 0x1AD9
    ADJSP +6 ; main.c:145      ADJSP +6
.org 0x1ADB
    LDI16 RP0,0x0000 ; main.c:148      LDI16 RP0,0
.org 0x1ADF
    LDI16 RP1,0x000C ; main.c:150      LDI16 RP1,12
.org 0x1AE3
    ADD16 RP3,RP1 ; main.c:151      ADD16 RP3,RP1
.org 0x1AE5
    RET ; main.c:152      RET
.org 0x1AE6
    LDI16 RP1,0x000C ; main.c:156      LDI16 RP1,12
.org 0x1AEA
    SUB16 RP3,RP1 ; main.c:157      SUB16 RP3,RP1
.org 0x1AEC
    LDI16 RP1,0xA000 ; main.c:158      LDI16 RP1,0xA000
.org 0x1AF0
    CMP16 RP3,RP1 ; main.c:159      CMP16 RP3,RP1
.org 0x1AF2
    BHS +3 ; main.c:160      BHS +3
.org 0x1AF4
    JMP 0x246A ; main.c:161      JMP __frame_fault
.org 0x1AF7
    LDI16 RP0,0x0001 ; main.c:163      LDI16 RP0,0x0001
.org 0x1AFB
    LDI R1,0x00 ; main.c:164      LDI R1,0
.org 0x1AFE
    PUSH16 RP0 ; main.c:165      PUSH16 RP0
.org 0x1B00
    LDI16 RP0,0x0001 ; main.c:166      LDI16 RP0,0x0001
.org 0x1B04
    LDI R1,0x00 ; main.c:167      LDI R1,0
.org 0x1B07
    PUSH16 RP0 ; main.c:168      PUSH16 RP0
.org 0x1B09
    LDI16 RP0,0x252A ; main.c:169      LDI16 RP0,str_4
.org 0x1B0D
    PUSH16 RP0 ; main.c:170      PUSH16 RP0
.org 0x1B0F
    CALL 0x45E1 ; main.c:171      CALL c_746578745F6174
.org 0x1B12
    ADJSP +6 ; main.c:172      ADJSP +6
.org 0x1B14
    LD R0,[0x80B3] ; main.c:173      LD R0,[g_slot_17]
.org 0x1B18
    LDI R1,0x00 ; main.c:174      LDI R1,0
.org 0x1B1B
    OR R0,R1 ; main.c:175      OR R0,R1
.org 0x1B1D
    LDI16 RP0,0x0000 ; main.c:176      LDI16 RP0,0
.org 0x1B21
    BNE +2 ; main.c:177      BNE +2
.org 0x1B23
    INC16 RP0 ; main.c:178      INC16 RP0
.org 0x1B25
    OR R0,R1 ; main.c:179      OR R0,R1
.org 0x1B27
    BEQ +31 ; main.c:180      BEQ L_15
.org 0x1B29
    LDI16 RP0,0x0006 ; main.c:182      LDI16 RP0,0x0006
.org 0x1B2D
    LDI R1,0x00 ; main.c:183      LDI R1,0
.org 0x1B30
    PUSH16 RP0 ; main.c:184      PUSH16 RP0
.org 0x1B32
    LDI16 RP0,0x0001 ; main.c:185      LDI16 RP0,0x0001
.org 0x1B36
    LDI R1,0x00 ; main.c:186      LDI R1,0
.org 0x1B39
    PUSH16 RP0 ; main.c:187      PUSH16 RP0
.org 0x1B3B
    LDI16 RP0,0x2530 ; main.c:188      LDI16 RP0,str_5
.org 0x1B3F
    PUSH16 RP0 ; main.c:189      PUSH16 RP0
.org 0x1B41
    CALL 0x45E1 ; main.c:190      CALL c_746578745F6174
.org 0x1B44
    ADJSP +6 ; main.c:191      ADJSP +6
.org 0x1B46
    JR +70 ; main.c:192      JR L_16
.org 0x1B48
    LDI16 RP0,0x0006 ; main.c:194      LDI16 RP0,0x0006
.org 0x1B4C
    LDI R1,0x00 ; main.c:195      LDI R1,0
.org 0x1B4F
    PUSH16 RP0 ; main.c:196      PUSH16 RP0
.org 0x1B51
    LDI16 RP0,0x0001 ; main.c:197      LDI16 RP0,0x0001
.org 0x1B55
    LDI R1,0x00 ; main.c:198      LDI R1,0
.org 0x1B58
    PUSH16 RP0 ; main.c:199      PUSH16 RP0
.org 0x1B5A
    LDI16 RP0,0x253A ; main.c:200      LDI16 RP0,str_6
.org 0x1B5E
    PUSH16 RP0 ; main.c:201      PUSH16 RP0
.org 0x1B60
    CALL 0x45E1 ; main.c:202      CALL c_746578745F6174
.org 0x1B63
    ADJSP +6 ; main.c:203      ADJSP +6
.org 0x1B65
    LDI16 RP0,0x000A ; main.c:204      LDI16 RP0,0x000A
.org 0x1B69
    LDI R1,0x00 ; main.c:205      LDI R1,0
.org 0x1B6C
    PUSH16 RP0 ; main.c:206      PUSH16 RP0
.org 0x1B6E
    LDI16 RP0,0x0001 ; main.c:207      LDI16 RP0,0x0001
.org 0x1B72
    LDI R1,0x00 ; main.c:208      LDI R1,0
.org 0x1B75
    PUSH16 RP0 ; main.c:209      PUSH16 RP0
.org 0x1B77
    LDI16 RP0,0x0030 ; main.c:210      LDI16 RP0,0x0030
.org 0x1B7B
    LD R2,[0x80B3] ; main.c:211      LD R2,[g_slot_17]
.org 0x1B7F
    LDI R3,0x00 ; main.c:212      LDI R3,0
.org 0x1B82
    ADD16 RP0,RP1 ; main.c:213      ADD16 RP0,RP1
.org 0x1B84
    LDI R1,0x00 ; main.c:214      LDI R1,0
.org 0x1B87
    PUSH16 RP0 ; main.c:215      PUSH16 RP0
.org 0x1B89
    CALL 0x468B ; main.c:216      CALL c_707574
.org 0x1B8C
    ADJSP +6 ; main.c:217      ADJSP +6
.org 0x1B8E
    LDI16 RP0,0x0000 ; main.c:221      LDI16 RP0,0
.org 0x1B92
    LDI16 RP1,0x000C ; main.c:223      LDI16 RP1,12
.org 0x1B96
    ADD16 RP3,RP1 ; main.c:224      ADD16 RP3,RP1
.org 0x1B98
    RET ; main.c:225      RET
.org 0x1B99
    LDI16 RP1,0x0008 ; main.c:229      LDI16 RP1,8
.org 0x1B9D
    SUB16 RP3,RP1 ; main.c:230      SUB16 RP3,RP1
.org 0x1B9F
    LDI16 RP1,0xA000 ; main.c:231      LDI16 RP1,0xA000
.org 0x1BA3
    CMP16 RP3,RP1 ; main.c:232      CMP16 RP3,RP1
.org 0x1BA5
    BHS +3 ; main.c:233      BHS +3
.org 0x1BA7
    JMP 0x246A ; main.c:234      JMP __frame_fault
.org 0x1BAA
    LD R0,[0x80B3] ; main.c:236      LD R0,[g_slot_17]
.org 0x1BAE
    LDI R1,0x00 ; main.c:237      LDI R1,0
.org 0x1BB1
    INC16 RP0 ; main.c:238      INC16 RP0
.org 0x1BB3
    LDI16 RP1,0x000A ; main.c:239      LDI16 RP1,0x000A
.org 0x1BB7
    CALL 0x246D ; main.c:240      CALL __sdiv
.org 0x1BBA
    MOV16 RP0,RP2 ; main.c:241      MOV16 RP0,RP2
.org 0x1BBC
    LDI R1,0x00 ; main.c:242      LDI R1,0
.org 0x1BBF
    ST [0x80B3],R0 ; main.c:243      ST [g_slot_17+0],R0
.org 0x1BC3
    LD R0,[0x80B3] ; main.c:244      LD R0,[g_slot_17]
.org 0x1BC7
    LDI R1,0x00 ; main.c:245      LDI R1,0
.org 0x1BCA
    OR R0,R1 ; main.c:246      OR R0,R1
.org 0x1BCC
    BEQ +114 ; main.c:247      BEQ L_21
.org 0x1BCE
    LDI16 RP0,0x80A2 ; main.c:249      LDI16 RP0,g_plan_name_0
.org 0x1BD2
    PUSH16 RP0 ; main.c:250      PUSH16 RP0
.org 0x1BD4
    LDI16 RP0,0x0053 ; main.c:251      LDI16 RP0,0x0053
.org 0x1BD8
    LDI R1,0x00 ; main.c:252      LDI R1,0
.org 0x1BDB
    POP16 RP1 ; main.c:253      POP16 RP1
.org 0x1BDD
    STX [RP1],R0 ; main.c:254      STX [RP1],R0
.org 0x1BDF
    LDI16 RP0,0x80A2 ; main.c:255      LDI16 RP0,g_plan_name_0
.org 0x1BE3
    INC16 RP0 ; main.c:256      INC16 RP0
.org 0x1BE5
    PUSH16 RP0 ; main.c:257      PUSH16 RP0
.org 0x1BE7
    LDI16 RP0,0x004F ; main.c:258      LDI16 RP0,0x004F
.org 0x1BEB
    LDI R1,0x00 ; main.c:259      LDI R1,0
.org 0x1BEE
    POP16 RP1 ; main.c:260      POP16 RP1
.org 0x1BF0
    STX [RP1],R0 ; main.c:261      STX [RP1],R0
.org 0x1BF2
    LDI16 RP0,0x80A2 ; main.c:262      LDI16 RP0,g_plan_name_0
.org 0x1BF6
    INC16 RP0 ; main.c:263      INC16 RP0
.org 0x1BF8
    INC16 RP0 ; main.c:264      INC16 RP0
.org 0x1BFA
    PUSH16 RP0 ; main.c:265      PUSH16 RP0
.org 0x1BFC
    LDI16 RP0,0x004E ; main.c:266      LDI16 RP0,0x004E
.org 0x1C00
    LDI R1,0x00 ; main.c:267      LDI R1,0
.org 0x1C03
    POP16 RP1 ; main.c:268      POP16 RP1
.org 0x1C05
    STX [RP1],R0 ; main.c:269      STX [RP1],R0
.org 0x1C07
    LDI16 RP0,0x80A2 ; main.c:270      LDI16 RP0,g_plan_name_0
.org 0x1C0B
    LDI16 RP1,0x0003 ; main.c:271      LDI16 RP1,0x0003
.org 0x1C0F
    ADD16 RP0,RP1 ; main.c:272      ADD16 RP0,RP1
.org 0x1C11
    PUSH16 RP0 ; main.c:273      PUSH16 RP0
.org 0x1C13
    LDI16 RP0,0x0047 ; main.c:274      LDI16 RP0,0x0047
.org 0x1C17
    LDI R1,0x00 ; main.c:275      LDI R1,0
.org 0x1C1A
    POP16 RP1 ; main.c:276      POP16 RP1
.org 0x1C1C
    STX [RP1],R0 ; main.c:277      STX [RP1],R0
.org 0x1C1E
    LDI16 RP0,0x80A2 ; main.c:278      LDI16 RP0,g_plan_name_0
.org 0x1C22
    LDI16 RP1,0x0004 ; main.c:279      LDI16 RP1,0x0004
.org 0x1C26
    ADD16 RP0,RP1 ; main.c:280      ADD16 RP0,RP1
.org 0x1C28
    PUSH16 RP0 ; main.c:281      PUSH16 RP0
.org 0x1C2A
    LDI16 RP0,0x0030 ; main.c:282      LDI16 RP0,0x0030
.org 0x1C2E
    LD R2,[0x80B3] ; main.c:283      LD R2,[g_slot_17]
.org 0x1C32
    LDI R3,0x00 ; main.c:284      LDI R3,0
.org 0x1C35
    ADD16 RP0,RP1 ; main.c:285      ADD16 RP0,RP1
.org 0x1C37
    LDI R1,0x00 ; main.c:286      LDI R1,0
.org 0x1C3A
    POP16 RP1 ; main.c:287      POP16 RP1
.org 0x1C3C
    STX [RP1],R0 ; main.c:288      STX [RP1],R0
.org 0x1C3E
    JR +103 ; main.c:290      JR L_22
.org 0x1C40
    LDI16 RP0,0x80A2 ; main.c:292      LDI16 RP0,g_plan_name_0
.org 0x1C44
    PUSH16 RP0 ; main.c:293      PUSH16 RP0
.org 0x1C46
    LDI16 RP0,0x0054 ; main.c:294      LDI16 RP0,0x0054
.org 0x1C4A
    LDI R1,0x00 ; main.c:295      LDI R1,0
.org 0x1C4D
    POP16 RP1 ; main.c:296      POP16 RP1
.org 0x1C4F
    STX [RP1],R0 ; main.c:297      STX [RP1],R0
.org 0x1C51
    LDI16 RP0,0x80A2 ; main.c:298      LDI16 RP0,g_plan_name_0
.org 0x1C55
    INC16 RP0 ; main.c:299      INC16 RP0
.org 0x1C57
    PUSH16 RP0 ; main.c:300      PUSH16 RP0
.org 0x1C59
    LDI16 RP0,0x0045 ; main.c:301      LDI16 RP0,0x0045
.org 0x1C5D
    LDI R1,0x00 ; main.c:302      LDI R1,0
.org 0x1C60
    POP16 RP1 ; main.c:303      POP16 RP1
.org 0x1C62
    STX [RP1],R0 ; main.c:304      STX [RP1],R0
.org 0x1C64
    LDI16 RP0,0x80A2 ; main.c:305      LDI16 RP0,g_plan_name_0
.org 0x1C68
    INC16 RP0 ; main.c:306      INC16 RP0
.org 0x1C6A
    INC16 RP0 ; main.c:307      INC16 RP0
.org 0x1C6C
    PUSH16 RP0 ; main.c:308      PUSH16 RP0
.org 0x1C6E
    LDI16 RP0,0x0053 ; main.c:309      LDI16 RP0,0x0053
.org 0x1C72
    LDI R1,0x00 ; main.c:310      LDI R1,0
.org 0x1C75
    POP16 RP1 ; main.c:311      POP16 RP1
.org 0x1C77
    STX [RP1],R0 ; main.c:312      STX [RP1],R0
.org 0x1C79
    LDI16 RP0,0x80A2 ; main.c:313      LDI16 RP0,g_plan_name_0
.org 0x1C7D
    LDI16 RP1,0x0003 ; main.c:314      LDI16 RP1,0x0003
.org 0x1C81
    ADD16 RP0,RP1 ; main.c:315      ADD16 RP0,RP1
.org 0x1C83
    PUSH16 RP0 ; main.c:316      PUSH16 RP0
.org 0x1C85
    LDI16 RP0,0x0054 ; main.c:317      LDI16 RP0,0x0054
.org 0x1C89
    LDI R1,0x00 ; main.c:318      LDI R1,0
.org 0x1C8C
    POP16 RP1 ; main.c:319      POP16 RP1
.org 0x1C8E
    STX [RP1],R0 ; main.c:320      STX [RP1],R0
.org 0x1C90
    LDI16 RP0,0x80A2 ; main.c:321      LDI16 RP0,g_plan_name_0
.org 0x1C94
    LDI16 RP1,0x0004 ; main.c:322      LDI16 RP1,0x0004
.org 0x1C98
    ADD16 RP0,RP1 ; main.c:323      ADD16 RP0,RP1
.org 0x1C9A
    PUSH16 RP0 ; main.c:324      PUSH16 RP0
.org 0x1C9C
    LDI16 RP0,0x0020 ; main.c:325      LDI16 RP0,0x0020
.org 0x1CA0
    LDI R1,0x00 ; main.c:326      LDI R1,0
.org 0x1CA3
    POP16 RP1 ; main.c:327      POP16 RP1
.org 0x1CA5
    STX [RP1],R0 ; main.c:328      STX [RP1],R0
.org 0x1CA7
    CALL 0x1AE6 ; main.c:331      CALL fn_slot_draw_68
.org 0x1CAA
    LDI16 RP0,0x0000 ; main.c:333      LDI16 RP0,0
.org 0x1CAE
    LDI16 RP1,0x0008 ; main.c:335      LDI16 RP1,8
.org 0x1CB2
    ADD16 RP3,RP1 ; main.c:336      ADD16 RP3,RP1
.org 0x1CB4
    RET ; main.c:337      RET
.org 0x1CB5
    LDI16 RP1,0x000C ; main.c:341      LDI16 RP1,12
.org 0x1CB9
    SUB16 RP3,RP1 ; main.c:342      SUB16 RP3,RP1
.org 0x1CBB
    LDI16 RP1,0xA000 ; main.c:343      LDI16 RP1,0xA000
.org 0x1CBF
    CMP16 RP3,RP1 ; main.c:344      CMP16 RP3,RP1
.org 0x1CC1
    BHS +3 ; main.c:345      BHS +3
.org 0x1CC3
    JMP 0x246A ; main.c:346      JMP __frame_fault
.org 0x1CC6
    CALL 0x3070 ; main.c:349      CALL c_73696C656E6365
.org 0x1CC9
    LDI16 RP0,0x80A2 ; main.c:350      LDI16 RP0,g_plan_name_0
.org 0x1CCD
    PUSH16 RP0 ; main.c:351      PUSH16 RP0
.org 0x1CCF
    CALL 0x5288 ; main.c:352      CALL c_66735F6C6F61645F61686D
.org 0x1CD2
    ADJSP +2 ; main.c:353      ADJSP +2
.org 0x1CD4
    ST16 [0x80AD],RP0 ; main.c:354      ST16 [c_66735F6C6F61645F726573756C74+0],RP0
.org 0x1CD8
    LD16 RP0,[0x80AD] ; main.c:356      LD16 RP0,[c_66735F6C6F61645F726573756C74]
.org 0x1CDC
    LDI16 RP1,0x7801 ; main.c:357      LDI16 RP1,0x7801
.org 0x1CE0
    CMP16 RP0,RP1 ; main.c:358      CMP16 RP0,RP1
.org 0x1CE2
    BNE +105 ; main.c:359      BNE L_28
.org 0x1CE4
    CALL 0x2830 ; main.c:361      CALL c_736F6E675F696E6974
.org 0x1CE7
    CALL 0x10A7 ; main.c:362      CALL c_696E737472756D656E745F696E6974
.org 0x1CEA
    LDI16 RP0,0x0078 ; main.c:363      LDI16 RP0,0x0078
.org 0x1CEE
    LDI R1,0x00 ; main.c:364      LDI R1,0
.org 0x1CF1
    ST [0x8198],R0 ; main.c:365      ST [c_62706D+0],R0
.org 0x1CF5
    LDI16 RP0,0x0001 ; main.c:366      LDI16 RP0,0x0001
.org 0x1CF9
    LDI R1,0x00 ; main.c:367      LDI R1,0
.org 0x1CFC
    ST [0x80F9],R0 ; main.c:368      ST [c_6F726465725F636F756E74+0],R0
.org 0x1D00
    LDI16 RP0,0x0000 ; main.c:369      LDI16 RP0,0x0000
.org 0x1D04
    LDI R1,0x00 ; main.c:370      LDI R1,0
.org 0x1D07
    ST [0x8195],R0 ; main.c:371      ST [c_726F77+0],R0
.org 0x1D0B
    LDI16 RP0,0x0000 ; main.c:372      LDI16 RP0,0x0000
.org 0x1D0F
    LDI R1,0x00 ; main.c:373      LDI R1,0
.org 0x1D12
    ST [0x8196],R0 ; main.c:374      ST [c_6368616E6E656C+0],R0
.org 0x1D16
    LDI16 RP0,0x0000 ; main.c:375      LDI16 RP0,0x0000
.org 0x1D1A
    LDI R1,0x00 ; main.c:376      LDI R1,0
.org 0x1D1D
    ST [0x80FA],R0 ; main.c:377      ST [c_6F726465725F706F73+0],R0
.org 0x1D21
    LDI16 RP0,0x0000 ; main.c:378      LDI16 RP0,0x0000
.org 0x1D25
    LDI R1,0x00 ; main.c:379      LDI R1,0
.org 0x1D28
    ST [0x80FB],R0 ; main.c:380      ST [c_656469745F7061747465726E+0],R0
.org 0x1D2C
    LDI16 RP0,0x0000 ; main.c:381      LDI16 RP0,0x0000
.org 0x1D30
    LDI R1,0x00 ; main.c:382      LDI R1,0
.org 0x1D33
    ST [0x80FC],R0 ; main.c:383      ST [c_706C61795F7061747465726E+0],R0
.org 0x1D37
    LDI16 RP0,0x0000 ; main.c:384      LDI16 RP0,0x0000
.org 0x1D3B
    LDI R1,0x00 ; main.c:385      LDI R1,0
.org 0x1D3E
    ST [0x819A],R0 ; main.c:386      ST [c_706C6179726F77+0],R0
.org 0x1D42
    LDI16 RP0,0x0000 ; main.c:387      LDI16 RP0,0x0000
.org 0x1D46
    LDI R1,0x00 ; main.c:388      LDI R1,0
.org 0x1D49
    ST [0x80FD],R0 ; main.c:389      ST [c_736F6E675F6D6F6465+0],R0
.org 0x1D4D
    CALL 0x39CB ; main.c:393      CALL c_75695F64726177
.org 0x1D50
    CALL 0x1AE6 ; main.c:394      CALL fn_slot_draw_68
.org 0x1D53
    LDI16 RP0,0x0001 ; main.c:396      LDI16 RP0,0x0001
.org 0x1D57
    LDI R1,0x00 ; main.c:397      LDI R1,0
.org 0x1D5A
    PUSH16 RP0 ; main.c:398      PUSH16 RP0
.org 0x1D5C
    LDI16 RP0,0x001C ; main.c:399      LDI16 RP0,0x001C
.org 0x1D60
    LDI R1,0x00 ; main.c:400      LDI R1,0
.org 0x1D63
    PUSH16 RP0 ; main.c:401      PUSH16 RP0
.org 0x1D65
    LD16 RP0,[0x80AD] ; main.c:402      LD16 RP0,[c_66735F6C6F61645F726573756C74]
.org 0x1D69
    LDI16 RP1,0x7801 ; main.c:403      LDI16 RP1,0x7801
.org 0x1D6D
    CMP16 RP0,RP1 ; main.c:404      CMP16 RP0,RP1
.org 0x1D6F
    BNE +6 ; main.c:405      BNE L_31
.org 0x1D71
    LDI16 RP0,0x2544 ; main.c:407      LDI16 RP0,str_7
.org 0x1D75
    JR +18 ; main.c:408      JR L_32
.org 0x1D77
    LD16 RP0,[0x80AD] ; main.c:410      LD16 RP0,[c_66735F6C6F61645F726573756C74]
.org 0x1D7B
    OR R0,R1 ; main.c:411      OR R0,R1
.org 0x1D7D
    BEQ +6 ; main.c:412      BEQ L_33
.org 0x1D7F
    LDI16 RP0,0x255C ; main.c:414      LDI16 RP0,str_8
.org 0x1D83
    JR +4 ; main.c:415      JR L_34
.org 0x1D85
    LDI16 RP0,0x2574 ; main.c:417      LDI16 RP0,str_9
.org 0x1D89
    PUSH16 RP0 ; main.c:420      PUSH16 RP0
.org 0x1D8B
    CALL 0x45E1 ; main.c:421      CALL c_746578745F6174
.org 0x1D8E
    ADJSP +6 ; main.c:422      ADJSP +6
.org 0x1D90
    LDI16 RP0,0x0000 ; main.c:424      LDI16 RP0,0
.org 0x1D94
    LDI16 RP1,0x000C ; main.c:426      LDI16 RP1,12
.org 0x1D98
    ADD16 RP3,RP1 ; main.c:427      ADD16 RP3,RP1
.org 0x1D9A
    RET ; main.c:428      RET
.org 0x1D9B
    LDI16 RP1,0x000E ; main.c:432      LDI16 RP1,14
.org 0x1D9F
    SUB16 RP3,RP1 ; main.c:433      SUB16 RP3,RP1
.org 0x1DA1
    LDI16 RP1,0xA000 ; main.c:434      LDI16 RP1,0xA000
.org 0x1DA5
    CMP16 RP3,RP1 ; main.c:435      CMP16 RP3,RP1
.org 0x1DA7
    BHS +3 ; main.c:436      BHS +3
.org 0x1DA9
    JMP 0x246A ; main.c:437      JMP __frame_fault
.org 0x1DAC
    LDI16 RP0,0x0000 ; main.c:441      LDI16 RP0,0x0000
.org 0x1DB0
    LDI R1,0x00 ; main.c:442      LDI R1,0
.org 0x1DB3
    STXI [RP3+3],R0 ; main.c:443      STXI [RP3+3],R0
.org 0x1DB6
    LDI16 RP0,0x0000 ; main.c:445      LDI16 RP0,0x0000
.org 0x1DBA
    LDI R1,0x00 ; main.c:446      LDI R1,0
.org 0x1DBD
    STXI [RP3+4],R0 ; main.c:447      STXI [RP3+4],R0
.org 0x1DC0
    CALL 0x0FB2 ; main.c:449      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x1DC3
    ST16 [0x80AF],RP0 ; main.c:450      ST16 [c_747261636B65725F62616E6B5F6F726967696E616C+0],RP0
.org 0x1DC7
    LDI16 RP0,0x0018 ; main.c:451      LDI16 RP0,0x0018
.org 0x1DCB
    PUSH16 RP0 ; main.c:452      PUSH16 RP0
.org 0x1DCD
    CALL 0x0F8E ; main.c:453      CALL c_61686E385F62616E6B5F73656C656374
.org 0x1DD0
    ADJSP +2 ; main.c:454      ADJSP +2
.org 0x1DD2
    ST16 [0x80B1],RP0 ; main.c:455      ST16 [c_747261636B65725F62616E6B5F726573756C74+0],RP0
.org 0x1DD6
    LD16 RP0,[0x80B1] ; main.c:456      LD16 RP0,[c_747261636B65725F62616E6B5F726573756C74]
.org 0x1DDA
    OR R0,R1 ; main.c:457      OR R0,R1
.org 0x1DDC
    BEQ +39 ; main.c:458      BEQ L_42
.org 0x1DDE
    CALL 0x0F91 ; main.c:460      CALL c_61686E385F746578745F7265736574
.org 0x1DE1
    LDI16 RP0,0x0001 ; main.c:461      LDI16 RP0,0x0001
.org 0x1DE5
    PUSH16 RP0 ; main.c:462      PUSH16 RP0
.org 0x1DE7
    LDI16 RP0,0x0002 ; main.c:463      LDI16 RP0,0x0002
.org 0x1DEB
    PUSH16 RP0 ; main.c:464      PUSH16 RP0
.org 0x1DED
    LDI16 RP0,0x0002 ; main.c:465      LDI16 RP0,0x0002
.org 0x1DF1
    PUSH16 RP0 ; main.c:466      PUSH16 RP0
.org 0x1DF3
    LDI16 RP0,0x258C ; main.c:467      LDI16 RP0,str_10
.org 0x1DF7
    PUSH16 RP0 ; main.c:468      PUSH16 RP0
.org 0x1DF9
    CALL 0x0F94 ; main.c:469      CALL c_61686E385F746578745F7772697465
.org 0x1DFC
    ADJSP +8 ; main.c:470      ADJSP +8
.org 0x1DFE
    LDI16 RP0,0x0001 ; main.c:471      LDI16 RP0,0x0001
.org 0x1E02
    JMP 0x2463 ; main.c:472      JMP L_35
.org 0x1E05
    CALL 0x51C8 ; main.c:475      CALL c_66735F6D6F756E74
.org 0x1E08
    CALL 0x32E1 ; main.c:476      CALL c_747261636B65725F696E6974
.org 0x1E0B
    CALL 0x44D9 ; main.c:477      CALL c_766964656F5F696E6974
.org 0x1E0E
    CALL 0x2E74 ; main.c:478      CALL c_73796E74685F696E6974
.org 0x1E11
    CALL 0x10A7 ; main.c:479      CALL c_696E737472756D656E745F696E6974
.org 0x1E14
    CALL 0x39CB ; main.c:480      CALL c_75695F64726177
.org 0x1E17
    CALL 0x1AE6 ; main.c:481      CALL fn_slot_draw_68
.org 0x1E1A
    CALL 0x3C14 ; main.c:482      CALL c_75695F757064617465
.org 0x1E1D
    JMP 0x244E ; main.c:483      JMP L_49
.org 0x1E20
    CALL 0x4710 ; main.c:485      CALL c_6672616D655F77616974
.org 0x1E23
    CALL 0x25C3 ; main.c:486      CALL c_73657175656E6365725F7469636B
.org 0x1E26
    LDI16 RP0,0x0000 ; main.c:487      LDI16 RP0,0x0000
.org 0x1E2A
    LDI R1,0x00 ; main.c:488      LDI R1,0
.org 0x1E2D
    STXI [RP3+2],R0 ; main.c:489      STXI [RP3+2],R0
.org 0x1E30
    JMP 0x2400 ; main.c:490      JMP L_55
.org 0x1E33
    CALL 0x0F9A ; main.c:492      CALL c_61686E385F6B6579
.org 0x1E36
    STXI16 [RP3+0],RP0 ; main.c:493      STXI16 [RP3+0],RP0
.org 0x1E39
    LDXI16 RP0,[RP3+0] ; main.c:494      LDXI16 RP0,[RP3+0]
.org 0x1E3C
    LDI16 RP1,0xFFFF ; main.c:495      LDI16 RP1,0xFFFF
.org 0x1E40
    CMP16 RP0,RP1 ; main.c:496      CMP16 RP0,RP1
.org 0x1E42
    BNE +3 ; main.c:497      BNE L_57
.org 0x1E44
    JMP 0x2411 ; main.c:499      JMP L_54
.org 0x1E47
    LDXI16 RP0,[RP3+0] ; main.c:501      LDXI16 RP0,[RP3+0]
.org 0x1E4A
    LDI16 RP1,0x00E0 ; main.c:502      LDI16 RP1,0x00E0
.org 0x1E4E
    CMP16 RP0,RP1 ; main.c:503      CMP16 RP0,RP1
.org 0x1E50
    BNE +13 ; main.c:504      BNE L_59
.org 0x1E52
    LDI16 RP0,0x0001 ; main.c:506      LDI16 RP0,0x0001
.org 0x1E56
    LDI R1,0x00 ; main.c:507      LDI R1,0
.org 0x1E59
    STXI [RP3+4],R0 ; main.c:508      STXI [RP3+4],R0
.org 0x1E5C
    JMP 0x23F2 ; main.c:509      JMP L_60
.org 0x1E5F
    LDXI16 RP0,[RP3+0] ; main.c:511      LDXI16 RP0,[RP3+0]
.org 0x1E62
    LDI16 RP1,0x00F0 ; main.c:512      LDI16 RP1,0x00F0
.org 0x1E66
    CMP16 RP0,RP1 ; main.c:513      CMP16 RP0,RP1
.org 0x1E68
    BNE +13 ; main.c:514      BNE L_61
.org 0x1E6A
    LDI16 RP0,0x0001 ; main.c:516      LDI16 RP0,0x0001
.org 0x1E6E
    LDI R1,0x00 ; main.c:517      LDI R1,0
.org 0x1E71
    STXI [RP3+3],R0 ; main.c:518      STXI [RP3+3],R0
.org 0x1E74
    JMP 0x23F2 ; main.c:519      JMP L_62
.org 0x1E77
    LDXI R0,[RP3+3] ; main.c:521      LDXI R0,[RP3+3]
.org 0x1E7A
    LDI R1,0x00 ; main.c:522      LDI R1,0
.org 0x1E7D
    OR R0,R1 ; main.c:523      OR R0,R1
.org 0x1E7F
    LDI16 RP0,0x0000 ; main.c:524      LDI16 RP0,0
.org 0x1E83
    BNE +2 ; main.c:525      BNE +2
.org 0x1E85
    INC16 RP0 ; main.c:526      INC16 RP0
.org 0x1E87
    OR R0,R1 ; main.c:527      OR R0,R1
.org 0x1E89
    BNE +3 ; main.c:528      BNE +3
.org 0x1E8B
    JMP 0x23DE ; main.c:529      JMP L_64
.org 0x1E8E
    LD R0,[0x80B4] ; main.c:530      LD R0,[g_pending_18]
.org 0x1E92
    LDI R1,0x00 ; main.c:531      LDI R1,0
.org 0x1E95
    OR R0,R1 ; main.c:532      OR R0,R1
.org 0x1E97
    BNE +3 ; main.c:533      BNE +3
.org 0x1E99
    JMP 0x1F74 ; main.c:534      JMP L_67
.org 0x1E9C
    LDXI R0,[RP3+4] ; main.c:535      LDXI R0,[RP3+4]
.org 0x1E9F
    LDI R1,0x00 ; main.c:536      LDI R1,0
.org 0x1EA2
    OR R0,R1 ; main.c:537      OR R0,R1
.org 0x1EA4
    LDI16 RP0,0x0000 ; main.c:538      LDI16 RP0,0
.org 0x1EA8
    BNE +2 ; main.c:539      BNE +2
.org 0x1EAA
    INC16 RP0 ; main.c:540      INC16 RP0
.org 0x1EAC
    OR R0,R1 ; main.c:541      OR R0,R1
.org 0x1EAE
    BEQ +31 ; main.c:542      BEQ L_72
.org 0x1EB0
    LDXI16 RP0,[RP3+0] ; main.c:544      LDXI16 RP0,[RP3+0]
.org 0x1EB3
    LDI16 RP1,0x0035 ; main.c:545      LDI16 RP1,0x0035
.org 0x1EB7
    CMP16 RP0,RP1 ; main.c:546      CMP16 RP0,RP1
.org 0x1EB9
    LDI16 RP0,0x0001 ; main.c:547      LDI16 RP0,1
.org 0x1EBD
    BEQ +4 ; main.c:548      BEQ +4
.org 0x1EBF
    LDI16 RP0,0x0000 ; main.c:549      LDI16 RP0,0
.org 0x1EC3
    OR R0,R1 ; main.c:550      OR R0,R1
.org 0x1EC5
    LDI16 RP0,0x0000 ; main.c:551      LDI16 RP0,0
.org 0x1EC9
    BEQ +2 ; main.c:552      BEQ +2
.org 0x1ECB
    INC16 RP0 ; main.c:553      INC16 RP0
.org 0x1ECD
    JR +4 ; main.c:554      JR L_73
.org 0x1ECF
    LDI16 RP0,0x0000 ; main.c:556      LDI16 RP0,0
.org 0x1ED3
    OR R0,R1 ; main.c:558      OR R0,R1
.org 0x1ED5
    BEQ +28 ; main.c:559      BEQ L_70
.org 0x1ED7
    LDI16 RP0,0x0000 ; main.c:561      LDI16 RP0,0x0000
.org 0x1EDB
    LDI R1,0x00 ; main.c:562      LDI R1,0
.org 0x1EDE
    ST [0x80B4],R0 ; main.c:563      ST [g_pending_18+0],R0
.org 0x1EE2
    LDI16 RP0,0x0001 ; main.c:564      LDI16 RP0,0x0001
.org 0x1EE6
    LDI R1,0x00 ; main.c:565      LDI R1,0
.org 0x1EE9
    ST [0x8505],R0 ; main.c:566      ST [c_66735F7265706C616365+0],R0
.org 0x1EED
    CALL 0x1A3A ; main.c:567      CALL fn_save_project_67
.org 0x1EF0
    JMP 0x1F71 ; main.c:569      JMP L_71
.org 0x1EF3
    LDXI R0,[RP3+4] ; main.c:571      LDXI R0,[RP3+4]
.org 0x1EF6
    LDI R1,0x00 ; main.c:572      LDI R1,0
.org 0x1EF9
    OR R0,R1 ; main.c:573      OR R0,R1
.org 0x1EFB
    LDI16 RP0,0x0000 ; main.c:574      LDI16 RP0,0
.org 0x1EFF
    BNE +2 ; main.c:575      BNE +2
.org 0x1F01
    INC16 RP0 ; main.c:576      INC16 RP0
.org 0x1F03
    OR R0,R1 ; main.c:577      OR R0,R1
.org 0x1F05
    BEQ +58 ; main.c:578      BEQ L_77
.org 0x1F07
    LDXI16 RP0,[RP3+0] ; main.c:580      LDXI16 RP0,[RP3+0]
.org 0x1F0A
    LDI16 RP1,0x0031 ; main.c:581      LDI16 RP1,0x0031
.org 0x1F0E
    CMP16 RP0,RP1 ; main.c:582      CMP16 RP0,RP1
.org 0x1F10
    BEQ +31 ; main.c:583      BEQ L_79
.org 0x1F12
    LDXI16 RP0,[RP3+0] ; main.c:585      LDXI16 RP0,[RP3+0]
.org 0x1F15
    LDI16 RP1,0x0076 ; main.c:586      LDI16 RP1,0x0076
.org 0x1F19
    CMP16 RP0,RP1 ; main.c:587      CMP16 RP0,RP1
.org 0x1F1B
    LDI16 RP0,0x0001 ; main.c:588      LDI16 RP0,1
.org 0x1F1F
    BEQ +4 ; main.c:589      BEQ +4
.org 0x1F21
    LDI16 RP0,0x0000 ; main.c:590      LDI16 RP0,0
.org 0x1F25
    OR R0,R1 ; main.c:591      OR R0,R1
.org 0x1F27
    LDI16 RP0,0x0000 ; main.c:592      LDI16 RP0,0
.org 0x1F2B
    BEQ +2 ; main.c:593      BEQ +2
.org 0x1F2D
    INC16 RP0 ; main.c:594      INC16 RP0
.org 0x1F2F
    JR +4 ; main.c:595      JR L_80
.org 0x1F31
    LDI16 RP0,0x0001 ; main.c:597      LDI16 RP0,1
.org 0x1F35
    OR R0,R1 ; main.c:599      OR R0,R1
.org 0x1F37
    LDI16 RP0,0x0000 ; main.c:600      LDI16 RP0,0
.org 0x1F3B
    BEQ +2 ; main.c:601      BEQ +2
.org 0x1F3D
    INC16 RP0 ; main.c:602      INC16 RP0
.org 0x1F3F
    JR +4 ; main.c:603      JR L_78
.org 0x1F41
    LDI16 RP0,0x0000 ; main.c:605      LDI16 RP0,0
.org 0x1F45
    OR R0,R1 ; main.c:607      OR R0,R1
.org 0x1F47
    BEQ +40 ; main.c:608      BEQ L_75
.org 0x1F49
    LDI16 RP0,0x0000 ; main.c:610      LDI16 RP0,0x0000
.org 0x1F4D
    LDI R1,0x00 ; main.c:611      LDI R1,0
.org 0x1F50
    ST [0x80B4],R0 ; main.c:612      ST [g_pending_18+0],R0
.org 0x1F54
    LDI16 RP0,0x0001 ; main.c:613      LDI16 RP0,0x0001
.org 0x1F58
    LDI R1,0x00 ; main.c:614      LDI R1,0
.org 0x1F5B
    PUSH16 RP0 ; main.c:615      PUSH16 RP0
.org 0x1F5D
    LDI16 RP0,0x001C ; main.c:616      LDI16 RP0,0x001C
.org 0x1F61
    LDI R1,0x00 ; main.c:617      LDI R1,0
.org 0x1F64
    PUSH16 RP0 ; main.c:618      PUSH16 RP0
.org 0x1F66
    LDI16 RP0,0x259F ; main.c:619      LDI16 RP0,str_11
.org 0x1F6A
    PUSH16 RP0 ; main.c:620      PUSH16 RP0
.org 0x1F6C
    CALL 0x45E1 ; main.c:621      CALL c_746578745F6174
.org 0x1F6F
    ADJSP +6 ; main.c:622      ADJSP +6
.org 0x1F71
    JMP 0x23DE ; main.c:627      JMP L_68
.org 0x1F74
    LDXI16 RP0,[RP3+0] ; main.c:629      LDXI16 RP0,[RP3+0]
.org 0x1F77
    LDI16 RP1,0x0076 ; main.c:630      LDI16 RP1,0x0076
.org 0x1F7B
    CMP16 RP0,RP1 ; main.c:631      CMP16 RP0,RP1
.org 0x1F7D
    BNE +28 ; main.c:632      BNE L_85
.org 0x1F7F
    LDXI R0,[RP3+4] ; main.c:634      LDXI R0,[RP3+4]
.org 0x1F82
    LDI R1,0x00 ; main.c:635      LDI R1,0
.org 0x1F85
    OR R0,R1 ; main.c:636      OR R0,R1
.org 0x1F87
    LDI16 RP0,0x0000 ; main.c:637      LDI16 RP0,0
.org 0x1F8B
    BNE +2 ; main.c:638      BNE +2
.org 0x1F8D
    INC16 RP0 ; main.c:639      INC16 RP0
.org 0x1F8F
    OR R0,R1 ; main.c:640      OR R0,R1
.org 0x1F91
    LDI16 RP0,0x0000 ; main.c:641      LDI16 RP0,0
.org 0x1F95
    BEQ +2 ; main.c:642      BEQ +2
.org 0x1F97
    INC16 RP0 ; main.c:643      INC16 RP0
.org 0x1F99
    JR +4 ; main.c:644      JR L_86
.org 0x1F9B
    LDI16 RP0,0x0000 ; main.c:646      LDI16 RP0,0
.org 0x1F9F
    OR R0,R1 ; main.c:648      OR R0,R1
.org 0x1FA1
    BEQ +38 ; main.c:649      BEQ L_83
.org 0x1FA3
    CALL 0x3070 ; main.c:651      CALL c_73696C656E6365
.org 0x1FA6
    LDI16 RP0,0xF200 ; main.c:652      LDI16 RP0,0xF200
.org 0x1FAA
    PUSH16 RP0 ; main.c:653      PUSH16 RP0
.org 0x1FAC
    LDI16 RP0,0x0000 ; main.c:654      LDI16 RP0,0x0000
.org 0x1FB0
    LDI R1,0x00 ; main.c:655      LDI R1,0
.org 0x1FB3
    POP16 RP1 ; main.c:656      POP16 RP1
.org 0x1FB5
    STX [RP1],R0 ; main.c:657      STX [RP1],R0
.org 0x1FB7
    LD16 RP0,[0x80AF] ; main.c:658      LD16 RP0,[c_747261636B65725F62616E6B5F6F726967696E616C]
.org 0x1FBB
    PUSH16 RP0 ; main.c:659      PUSH16 RP0
.org 0x1FBD
    CALL 0x0F8E ; main.c:660      CALL c_61686E385F62616E6B5F73656C656374
.org 0x1FC0
    ADJSP +2 ; main.c:661      ADJSP +2
.org 0x1FC2
    LDI16 RP0,0x0000 ; main.c:662      LDI16 RP0,0x0000
.org 0x1FC6
    JMP 0x2463 ; main.c:663      JMP L_35
.org 0x1FC9
    LDXI R0,[RP3+4] ; main.c:666      LDXI R0,[RP3+4]
.org 0x1FCC
    LDI R1,0x00 ; main.c:667      LDI R1,0
.org 0x1FCF
    OR R0,R1 ; main.c:668      OR R0,R1
.org 0x1FD1
    LDI16 RP0,0x0000 ; main.c:669      LDI16 RP0,0
.org 0x1FD5
    BNE +2 ; main.c:670      BNE +2
.org 0x1FD7
    INC16 RP0 ; main.c:671      INC16 RP0
.org 0x1FD9
    OR R0,R1 ; main.c:672      OR R0,R1
.org 0x1FDB
    BEQ +31 ; main.c:673      BEQ L_96
.org 0x1FDD
    LDXI16 RP0,[RP3+0] ; main.c:675      LDXI16 RP0,[RP3+0]
.org 0x1FE0
    LDI16 RP1,0x0009 ; main.c:676      LDI16 RP1,0x0009
.org 0x1FE4
    CMP16 RP0,RP1 ; main.c:677      CMP16 RP0,RP1
.org 0x1FE6
    LDI16 RP0,0x0001 ; main.c:678      LDI16 RP0,1
.org 0x1FEA
    BEQ +4 ; main.c:679      BEQ +4
.org 0x1FEC
    LDI16 RP0,0x0000 ; main.c:680      LDI16 RP0,0
.org 0x1FF0
    OR R0,R1 ; main.c:681      OR R0,R1
.org 0x1FF2
    LDI16 RP0,0x0000 ; main.c:682      LDI16 RP0,0
.org 0x1FF6
    BEQ +2 ; main.c:683      BEQ +2
.org 0x1FF8
    INC16 RP0 ; main.c:684      INC16 RP0
.org 0x1FFA
    JR +4 ; main.c:685      JR L_97
.org 0x1FFC
    LDI16 RP0,0x0000 ; main.c:687      LDI16 RP0,0
.org 0x2000
    OR R0,R1 ; main.c:689      OR R0,R1
.org 0x2002
    BEQ +29 ; main.c:690      BEQ L_94
.org 0x2004
    LD R0,[0x8010] ; main.c:692      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x2008
    LDI R1,0x00 ; main.c:693      LDI R1,0
.org 0x200B
    OR R0,R1 ; main.c:694      OR R0,R1
.org 0x200D
    LDI16 RP0,0x0000 ; main.c:695      LDI16 RP0,0
.org 0x2011
    BNE +2 ; main.c:696      BNE +2
.org 0x2013
    INC16 RP0 ; main.c:697      INC16 RP0
.org 0x2015
    OR R0,R1 ; main.c:698      OR R0,R1
.org 0x2017
    LDI16 RP0,0x0000 ; main.c:699      LDI16 RP0,0
.org 0x201B
    BEQ +2 ; main.c:700      BEQ +2
.org 0x201D
    INC16 RP0 ; main.c:701      INC16 RP0
.org 0x201F
    JR +4 ; main.c:702      JR L_95
.org 0x2021
    LDI16 RP0,0x0000 ; main.c:704      LDI16 RP0,0
.org 0x2025
    OR R0,R1 ; main.c:706      OR R0,R1
.org 0x2027
    BEQ +29 ; main.c:707      BEQ L_92
.org 0x2029
    LD R0,[0x80FE] ; main.c:709      LD R0,[c_736F6E675F76696577]
.org 0x202D
    LDI R1,0x00 ; main.c:710      LDI R1,0
.org 0x2030
    OR R0,R1 ; main.c:711      OR R0,R1
.org 0x2032
    LDI16 RP0,0x0000 ; main.c:712      LDI16 RP0,0
.org 0x2036
    BNE +2 ; main.c:713      BNE +2
.org 0x2038
    INC16 RP0 ; main.c:714      INC16 RP0
.org 0x203A
    OR R0,R1 ; main.c:715      OR R0,R1
.org 0x203C
    LDI16 RP0,0x0000 ; main.c:716      LDI16 RP0,0
.org 0x2040
    BEQ +2 ; main.c:717      BEQ +2
.org 0x2042
    INC16 RP0 ; main.c:718      INC16 RP0
.org 0x2044
    JR +4 ; main.c:719      JR L_93
.org 0x2046
    LDI16 RP0,0x0000 ; main.c:721      LDI16 RP0,0
.org 0x204A
    OR R0,R1 ; main.c:723      OR R0,R1
.org 0x204C
    BEQ +29 ; main.c:724      BEQ L_90
.org 0x204E
    LD R0,[0x8199] ; main.c:726      LD R0,[c_706C6179696E67]
.org 0x2052
    LDI R1,0x00 ; main.c:727      LDI R1,0
.org 0x2055
    OR R0,R1 ; main.c:728      OR R0,R1
.org 0x2057
    LDI16 RP0,0x0000 ; main.c:729      LDI16 RP0,0
.org 0x205B
    BNE +2 ; main.c:730      BNE +2
.org 0x205D
    INC16 RP0 ; main.c:731      INC16 RP0
.org 0x205F
    OR R0,R1 ; main.c:732      OR R0,R1
.org 0x2061
    LDI16 RP0,0x0000 ; main.c:733      LDI16 RP0,0
.org 0x2065
    BEQ +2 ; main.c:734      BEQ +2
.org 0x2067
    INC16 RP0 ; main.c:735      INC16 RP0
.org 0x2069
    JR +4 ; main.c:736      JR L_91
.org 0x206B
    LDI16 RP0,0x0000 ; main.c:738      LDI16 RP0,0
.org 0x206F
    OR R0,R1 ; main.c:740      OR R0,R1
.org 0x2071
    BEQ +6 ; main.c:741      BEQ L_88
.org 0x2073
    CALL 0x1A3A ; main.c:743      CALL fn_save_project_67
.org 0x2076
    JMP 0x23DE ; main.c:745      JMP L_89
.org 0x2079
    LDXI R0,[RP3+4] ; main.c:747      LDXI R0,[RP3+4]
.org 0x207C
    LDI R1,0x00 ; main.c:748      LDI R1,0
.org 0x207F
    OR R0,R1 ; main.c:749      OR R0,R1
.org 0x2081
    LDI16 RP0,0x0000 ; main.c:750      LDI16 RP0,0
.org 0x2085
    BNE +2 ; main.c:751      BNE +2
.org 0x2087
    INC16 RP0 ; main.c:752      INC16 RP0
.org 0x2089
    OR R0,R1 ; main.c:753      OR R0,R1
.org 0x208B
    BEQ +31 ; main.c:754      BEQ L_107
.org 0x208D
    LDXI16 RP0,[RP3+0] ; main.c:756      LDXI16 RP0,[RP3+0]
.org 0x2090
    LDI16 RP1,0x0078 ; main.c:757      LDI16 RP1,0x0078
.org 0x2094
    CMP16 RP0,RP1 ; main.c:758      CMP16 RP0,RP1
.org 0x2096
    LDI16 RP0,0x0001 ; main.c:759      LDI16 RP0,1
.org 0x209A
    BEQ +4 ; main.c:760      BEQ +4
.org 0x209C
    LDI16 RP0,0x0000 ; main.c:761      LDI16 RP0,0
.org 0x20A0
    OR R0,R1 ; main.c:762      OR R0,R1
.org 0x20A2
    LDI16 RP0,0x0000 ; main.c:763      LDI16 RP0,0
.org 0x20A6
    BEQ +2 ; main.c:764      BEQ +2
.org 0x20A8
    INC16 RP0 ; main.c:765      INC16 RP0
.org 0x20AA
    JR +4 ; main.c:766      JR L_108
.org 0x20AC
    LDI16 RP0,0x0000 ; main.c:768      LDI16 RP0,0
.org 0x20B0
    OR R0,R1 ; main.c:770      OR R0,R1
.org 0x20B2
    BEQ +29 ; main.c:771      BEQ L_105
.org 0x20B4
    LD R0,[0x8010] ; main.c:773      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x20B8
    LDI R1,0x00 ; main.c:774      LDI R1,0
.org 0x20BB
    OR R0,R1 ; main.c:775      OR R0,R1
.org 0x20BD
    LDI16 RP0,0x0000 ; main.c:776      LDI16 RP0,0
.org 0x20C1
    BNE +2 ; main.c:777      BNE +2
.org 0x20C3
    INC16 RP0 ; main.c:778      INC16 RP0
.org 0x20C5
    OR R0,R1 ; main.c:779      OR R0,R1
.org 0x20C7
    LDI16 RP0,0x0000 ; main.c:780      LDI16 RP0,0
.org 0x20CB
    BEQ +2 ; main.c:781      BEQ +2
.org 0x20CD
    INC16 RP0 ; main.c:782      INC16 RP0
.org 0x20CF
    JR +4 ; main.c:783      JR L_106
.org 0x20D1
    LDI16 RP0,0x0000 ; main.c:785      LDI16 RP0,0
.org 0x20D5
    OR R0,R1 ; main.c:787      OR R0,R1
.org 0x20D7
    BEQ +29 ; main.c:788      BEQ L_103
.org 0x20D9
    LD R0,[0x80FE] ; main.c:790      LD R0,[c_736F6E675F76696577]
.org 0x20DD
    LDI R1,0x00 ; main.c:791      LDI R1,0
.org 0x20E0
    OR R0,R1 ; main.c:792      OR R0,R1
.org 0x20E2
    LDI16 RP0,0x0000 ; main.c:793      LDI16 RP0,0
.org 0x20E6
    BNE +2 ; main.c:794      BNE +2
.org 0x20E8
    INC16 RP0 ; main.c:795      INC16 RP0
.org 0x20EA
    OR R0,R1 ; main.c:796      OR R0,R1
.org 0x20EC
    LDI16 RP0,0x0000 ; main.c:797      LDI16 RP0,0
.org 0x20F0
    BEQ +2 ; main.c:798      BEQ +2
.org 0x20F2
    INC16 RP0 ; main.c:799      INC16 RP0
.org 0x20F4
    JR +4 ; main.c:800      JR L_104
.org 0x20F6
    LDI16 RP0,0x0000 ; main.c:802      LDI16 RP0,0
.org 0x20FA
    OR R0,R1 ; main.c:804      OR R0,R1
.org 0x20FC
    BEQ +29 ; main.c:805      BEQ L_101
.org 0x20FE
    LD R0,[0x8199] ; main.c:807      LD R0,[c_706C6179696E67]
.org 0x2102
    LDI R1,0x00 ; main.c:808      LDI R1,0
.org 0x2105
    OR R0,R1 ; main.c:809      OR R0,R1
.org 0x2107
    LDI16 RP0,0x0000 ; main.c:810      LDI16 RP0,0
.org 0x210B
    BNE +2 ; main.c:811      BNE +2
.org 0x210D
    INC16 RP0 ; main.c:812      INC16 RP0
.org 0x210F
    OR R0,R1 ; main.c:813      OR R0,R1
.org 0x2111
    LDI16 RP0,0x0000 ; main.c:814      LDI16 RP0,0
.org 0x2115
    BEQ +2 ; main.c:815      BEQ +2
.org 0x2117
    INC16 RP0 ; main.c:816      INC16 RP0
.org 0x2119
    JR +4 ; main.c:817      JR L_102
.org 0x211B
    LDI16 RP0,0x0000 ; main.c:819      LDI16 RP0,0
.org 0x211F
    OR R0,R1 ; main.c:821      OR R0,R1
.org 0x2121
    BEQ +6 ; main.c:822      BEQ L_99
.org 0x2123
    CALL 0x1CB5 ; main.c:824      CALL fn_load_project_70
.org 0x2126
    JMP 0x23DE ; main.c:826      JMP L_100
.org 0x2129
    LDXI R0,[RP3+4] ; main.c:828      LDXI R0,[RP3+4]
.org 0x212C
    LDI R1,0x00 ; main.c:829      LDI R1,0
.org 0x212F
    OR R0,R1 ; main.c:830      OR R0,R1
.org 0x2131
    LDI16 RP0,0x0000 ; main.c:831      LDI16 RP0,0
.org 0x2135
    BNE +2 ; main.c:832      BNE +2
.org 0x2137
    INC16 RP0 ; main.c:833      INC16 RP0
.org 0x2139
    OR R0,R1 ; main.c:834      OR R0,R1
.org 0x213B
    BEQ +31 ; main.c:835      BEQ L_118
.org 0x213D
    LDXI16 RP0,[RP3+0] ; main.c:837      LDXI16 RP0,[RP3+0]
.org 0x2140
    LDI16 RP1,0x0007 ; main.c:838      LDI16 RP1,0x0007
.org 0x2144
    CMP16 RP0,RP1 ; main.c:839      CMP16 RP0,RP1
.org 0x2146
    LDI16 RP0,0x0001 ; main.c:840      LDI16 RP0,1
.org 0x214A
    BEQ +4 ; main.c:841      BEQ +4
.org 0x214C
    LDI16 RP0,0x0000 ; main.c:842      LDI16 RP0,0
.org 0x2150
    OR R0,R1 ; main.c:843      OR R0,R1
.org 0x2152
    LDI16 RP0,0x0000 ; main.c:844      LDI16 RP0,0
.org 0x2156
    BEQ +2 ; main.c:845      BEQ +2
.org 0x2158
    INC16 RP0 ; main.c:846      INC16 RP0
.org 0x215A
    JR +4 ; main.c:847      JR L_119
.org 0x215C
    LDI16 RP0,0x0000 ; main.c:849      LDI16 RP0,0
.org 0x2160
    OR R0,R1 ; main.c:851      OR R0,R1
.org 0x2162
    BEQ +29 ; main.c:852      BEQ L_116
.org 0x2164
    LD R0,[0x8010] ; main.c:854      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x2168
    LDI R1,0x00 ; main.c:855      LDI R1,0
.org 0x216B
    OR R0,R1 ; main.c:856      OR R0,R1
.org 0x216D
    LDI16 RP0,0x0000 ; main.c:857      LDI16 RP0,0
.org 0x2171
    BNE +2 ; main.c:858      BNE +2
.org 0x2173
    INC16 RP0 ; main.c:859      INC16 RP0
.org 0x2175
    OR R0,R1 ; main.c:860      OR R0,R1
.org 0x2177
    LDI16 RP0,0x0000 ; main.c:861      LDI16 RP0,0
.org 0x217B
    BEQ +2 ; main.c:862      BEQ +2
.org 0x217D
    INC16 RP0 ; main.c:863      INC16 RP0
.org 0x217F
    JR +4 ; main.c:864      JR L_117
.org 0x2181
    LDI16 RP0,0x0000 ; main.c:866      LDI16 RP0,0
.org 0x2185
    OR R0,R1 ; main.c:868      OR R0,R1
.org 0x2187
    BEQ +29 ; main.c:869      BEQ L_114
.org 0x2189
    LD R0,[0x80FE] ; main.c:871      LD R0,[c_736F6E675F76696577]
.org 0x218D
    LDI R1,0x00 ; main.c:872      LDI R1,0
.org 0x2190
    OR R0,R1 ; main.c:873      OR R0,R1
.org 0x2192
    LDI16 RP0,0x0000 ; main.c:874      LDI16 RP0,0
.org 0x2196
    BNE +2 ; main.c:875      BNE +2
.org 0x2198
    INC16 RP0 ; main.c:876      INC16 RP0
.org 0x219A
    OR R0,R1 ; main.c:877      OR R0,R1
.org 0x219C
    LDI16 RP0,0x0000 ; main.c:878      LDI16 RP0,0
.org 0x21A0
    BEQ +2 ; main.c:879      BEQ +2
.org 0x21A2
    INC16 RP0 ; main.c:880      INC16 RP0
.org 0x21A4
    JR +4 ; main.c:881      JR L_115
.org 0x21A6
    LDI16 RP0,0x0000 ; main.c:883      LDI16 RP0,0
.org 0x21AA
    OR R0,R1 ; main.c:885      OR R0,R1
.org 0x21AC
    BEQ +29 ; main.c:886      BEQ L_112
.org 0x21AE
    LD R0,[0x8199] ; main.c:888      LD R0,[c_706C6179696E67]
.org 0x21B2
    LDI R1,0x00 ; main.c:889      LDI R1,0
.org 0x21B5
    OR R0,R1 ; main.c:890      OR R0,R1
.org 0x21B7
    LDI16 RP0,0x0000 ; main.c:891      LDI16 RP0,0
.org 0x21BB
    BNE +2 ; main.c:892      BNE +2
.org 0x21BD
    INC16 RP0 ; main.c:893      INC16 RP0
.org 0x21BF
    OR R0,R1 ; main.c:894      OR R0,R1
.org 0x21C1
    LDI16 RP0,0x0000 ; main.c:895      LDI16 RP0,0
.org 0x21C5
    BEQ +2 ; main.c:896      BEQ +2
.org 0x21C7
    INC16 RP0 ; main.c:897      INC16 RP0
.org 0x21C9
    JR +4 ; main.c:898      JR L_113
.org 0x21CB
    LDI16 RP0,0x0000 ; main.c:900      LDI16 RP0,0
.org 0x21CF
    OR R0,R1 ; main.c:902      OR R0,R1
.org 0x21D1
    BEQ +6 ; main.c:903      BEQ L_110
.org 0x21D3
    CALL 0x1B99 ; main.c:905      CALL fn_slot_next_69
.org 0x21D6
    JMP 0x23DE ; main.c:907      JMP L_111
.org 0x21D9
    LDXI R0,[RP3+4] ; main.c:909      LDXI R0,[RP3+4]
.org 0x21DC
    LDI R1,0x00 ; main.c:910      LDI R1,0
.org 0x21DF
    OR R0,R1 ; main.c:911      OR R0,R1
.org 0x21E1
    LDI16 RP0,0x0000 ; main.c:912      LDI16 RP0,0
.org 0x21E5
    BNE +2 ; main.c:913      BNE +2
.org 0x21E7
    INC16 RP0 ; main.c:914      INC16 RP0
.org 0x21E9
    OR R0,R1 ; main.c:915      OR R0,R1
.org 0x21EB
    BEQ +58 ; main.c:916      BEQ L_123
.org 0x21ED
    LDXI16 RP0,[RP3+0] ; main.c:918      LDXI16 RP0,[RP3+0]
.org 0x21F0
    LDI16 RP1,0x0003 ; main.c:919      LDI16 RP1,0x0003
.org 0x21F4
    CMP16 RP0,RP1 ; main.c:920      CMP16 RP0,RP1
.org 0x21F6
    BEQ +31 ; main.c:921      BEQ L_125
.org 0x21F8
    LDXI16 RP0,[RP3+0] ; main.c:923      LDXI16 RP0,[RP3+0]
.org 0x21FB
    LDI16 RP1,0x000B ; main.c:924      LDI16 RP1,0x000B
.org 0x21FF
    CMP16 RP0,RP1 ; main.c:925      CMP16 RP0,RP1
.org 0x2201
    LDI16 RP0,0x0001 ; main.c:926      LDI16 RP0,1
.org 0x2205
    BEQ +4 ; main.c:927      BEQ +4
.org 0x2207
    LDI16 RP0,0x0000 ; main.c:928      LDI16 RP0,0
.org 0x220B
    OR R0,R1 ; main.c:929      OR R0,R1
.org 0x220D
    LDI16 RP0,0x0000 ; main.c:930      LDI16 RP0,0
.org 0x2211
    BEQ +2 ; main.c:931      BEQ +2
.org 0x2213
    INC16 RP0 ; main.c:932      INC16 RP0
.org 0x2215
    JR +4 ; main.c:933      JR L_126
.org 0x2217
    LDI16 RP0,0x0001 ; main.c:935      LDI16 RP0,1
.org 0x221B
    OR R0,R1 ; main.c:937      OR R0,R1
.org 0x221D
    LDI16 RP0,0x0000 ; main.c:938      LDI16 RP0,0
.org 0x2221
    BEQ +2 ; main.c:939      BEQ +2
.org 0x2223
    INC16 RP0 ; main.c:940      INC16 RP0
.org 0x2225
    JR +4 ; main.c:941      JR L_124
.org 0x2227
    LDI16 RP0,0x0000 ; main.c:943      LDI16 RP0,0
.org 0x222B
    OR R0,R1 ; main.c:945      OR R0,R1
.org 0x222D
    BNE +3 ; main.c:946      BNE +3
.org 0x222F
    JMP 0x22C2 ; main.c:947      JMP L_121
.org 0x2232
    LD R0,[0x8199] ; main.c:948      LD R0,[c_706C6179696E67]
.org 0x2236
    LDI R1,0x00 ; main.c:949      LDI R1,0
.org 0x2239
    OR R0,R1 ; main.c:950      OR R0,R1
.org 0x223B
    BEQ +3 ; main.c:951      BEQ L_128
.org 0x223D
    CALL 0x27A0 ; main.c:953      CALL c_73657175656E6365725F746F67676C65
.org 0x2240
    CALL 0x3070 ; main.c:955      CALL c_73696C656E6365
.org 0x2243
    LDXI16 RP0,[RP3+0] ; main.c:956      LDXI16 RP0,[RP3+0]
.org 0x2246
    LDI16 RP1,0x0003 ; main.c:957      LDI16 RP1,0x0003
.org 0x224A
    CMP16 RP0,RP1 ; main.c:958      CMP16 RP0,RP1
.org 0x224C
    BNE +37 ; main.c:959      BNE L_130
.org 0x224E
    LD R0,[0x8010] ; main.c:961      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x2252
    LDI R1,0x00 ; main.c:962      LDI R1,0
.org 0x2255
    OR R0,R1 ; main.c:963      OR R0,R1
.org 0x2257
    LDI16 RP0,0x0000 ; main.c:964      LDI16 RP0,0
.org 0x225B
    BNE +2 ; main.c:965      BNE +2
.org 0x225D
    INC16 RP0 ; main.c:966      INC16 RP0
.org 0x225F
    LDI R1,0x00 ; main.c:967      LDI R1,0
.org 0x2262
    ST [0x8010],R0 ; main.c:968      ST [c_696E737472756D656E745F6D6F6465+0],R0
.org 0x2266
    LDI16 RP0,0x0000 ; main.c:969      LDI16 RP0,0x0000
.org 0x226A
    LDI R1,0x00 ; main.c:970      LDI R1,0
.org 0x226D
    ST [0x80FE],R0 ; main.c:971      ST [c_736F6E675F76696577+0],R0
.org 0x2271
    JR +35 ; main.c:973      JR L_131
.org 0x2273
    LD R0,[0x80FE] ; main.c:975      LD R0,[c_736F6E675F76696577]
.org 0x2277
    LDI R1,0x00 ; main.c:976      LDI R1,0
.org 0x227A
    OR R0,R1 ; main.c:977      OR R0,R1
.org 0x227C
    LDI16 RP0,0x0000 ; main.c:978      LDI16 RP0,0
.org 0x2280
    BNE +2 ; main.c:979      BNE +2
.org 0x2282
    INC16 RP0 ; main.c:980      INC16 RP0
.org 0x2284
    LDI R1,0x00 ; main.c:981      LDI R1,0
.org 0x2287
    ST [0x80FE],R0 ; main.c:982      ST [c_736F6E675F76696577+0],R0
.org 0x228B
    LDI16 RP0,0x0000 ; main.c:983      LDI16 RP0,0x0000
.org 0x228F
    LDI R1,0x00 ; main.c:984      LDI R1,0
.org 0x2292
    ST [0x8010],R0 ; main.c:985      ST [c_696E737472756D656E745F6D6F6465+0],R0
.org 0x2296
    CALL 0x48C0 ; main.c:988      CALL c_636C6561725F73637265656E
.org 0x2299
    LD R0,[0x8010] ; main.c:989      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x229D
    LDI R1,0x00 ; main.c:990      LDI R1,0
.org 0x22A0
    OR R0,R1 ; main.c:991      OR R0,R1
.org 0x22A2
    BEQ +5 ; main.c:992      BEQ L_134
.org 0x22A4
    CALL 0x1581 ; main.c:994      CALL c_696E737472756D656E745F64726177
.org 0x22A7
    JR +22 ; main.c:995      JR L_135
.org 0x22A9
    LD R0,[0x80FE] ; main.c:997      LD R0,[c_736F6E675F76696577]
.org 0x22AD
    LDI R1,0x00 ; main.c:998      LDI R1,0
.org 0x22B0
    OR R0,R1 ; main.c:999      OR R0,R1
.org 0x22B2
    BEQ +5 ; main.c:1000      BEQ L_136
.org 0x22B4
    CALL 0x2AFD ; main.c:1002      CALL c_736F6E675F64726177
.org 0x22B7
    JR +6 ; main.c:1003      JR L_137
.org 0x22B9
    CALL 0x39CB ; main.c:1005      CALL c_75695F64726177
.org 0x22BC
    CALL 0x1AE6 ; main.c:1006      CALL fn_slot_draw_68
.org 0x22BF
    JMP 0x23DE ; main.c:1011      JMP L_122
.org 0x22C2
    LDXI R0,[RP3+4] ; main.c:1013      LDXI R0,[RP3+4]
.org 0x22C5
    LDI R1,0x00 ; main.c:1014      LDI R1,0
.org 0x22C8
    OR R0,R1 ; main.c:1015      OR R0,R1
.org 0x22CA
    LDI16 RP0,0x0000 ; main.c:1016      LDI16 RP0,0
.org 0x22CE
    BNE +2 ; main.c:1017      BNE +2
.org 0x22D0
    INC16 RP0 ; main.c:1018      INC16 RP0
.org 0x22D2
    OR R0,R1 ; main.c:1019      OR R0,R1
.org 0x22D4
    BEQ +31 ; main.c:1020      BEQ L_141
.org 0x22D6
    LDXI16 RP0,[RP3+0] ; main.c:1022      LDXI16 RP0,[RP3+0]
.org 0x22D9
    LDI16 RP1,0x000A ; main.c:1023      LDI16 RP1,0x000A
.org 0x22DD
    CMP16 RP0,RP1 ; main.c:1024      CMP16 RP0,RP1
.org 0x22DF
    LDI16 RP0,0x0001 ; main.c:1025      LDI16 RP0,1
.org 0x22E3
    BEQ +4 ; main.c:1026      BEQ +4
.org 0x22E5
    LDI16 RP0,0x0000 ; main.c:1027      LDI16 RP0,0
.org 0x22E9
    OR R0,R1 ; main.c:1028      OR R0,R1
.org 0x22EB
    LDI16 RP0,0x0000 ; main.c:1029      LDI16 RP0,0
.org 0x22EF
    BEQ +2 ; main.c:1030      BEQ +2
.org 0x22F1
    INC16 RP0 ; main.c:1031      INC16 RP0
.org 0x22F3
    JR +4 ; main.c:1032      JR L_142
.org 0x22F5
    LDI16 RP0,0x0000 ; main.c:1034      LDI16 RP0,0
.org 0x22F9
    OR R0,R1 ; main.c:1036      OR R0,R1
.org 0x22FB
    BEQ +17 ; main.c:1037      BEQ L_139
.org 0x22FD
    LD R0,[0x8199] ; main.c:1039      LD R0,[c_706C6179696E67]
.org 0x2301
    LDI R1,0x00 ; main.c:1040      LDI R1,0
.org 0x2304
    OR R0,R1 ; main.c:1041      OR R0,R1
.org 0x2306
    BEQ +3 ; main.c:1042      BEQ L_144
.org 0x2308
    CALL 0x27A0 ; main.c:1044      CALL c_73657175656E6365725F746F67676C65
.org 0x230B
    JMP 0x23DE ; main.c:1047      JMP L_140
.org 0x230E
    LD R0,[0x8010] ; main.c:1049      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x2312
    LDI R1,0x00 ; main.c:1050      LDI R1,0
.org 0x2315
    OR R0,R1 ; main.c:1051      OR R0,R1
.org 0x2317
    BEQ +33 ; main.c:1052      BEQ L_146
.org 0x2319
    LDXI16 RP0,[RP3+0] ; main.c:1054      LDXI16 RP0,[RP3+0]
.org 0x231C
    LDI R1,0x00 ; main.c:1055      LDI R1,0
.org 0x231F
    LDI R1,0x00 ; main.c:1056      LDI R1,0
.org 0x2322
    PUSH16 RP0 ; main.c:1057      PUSH16 RP0
.org 0x2324
    LDXI R0,[RP3+4] ; main.c:1058      LDXI R0,[RP3+4]
.org 0x2327
    LDI R1,0x00 ; main.c:1059      LDI R1,0
.org 0x232A
    LDI R1,0x00 ; main.c:1060      LDI R1,0
.org 0x232D
    PUSH16 RP0 ; main.c:1061      PUSH16 RP0
.org 0x232F
    CALL 0x12A4 ; main.c:1062      CALL c_696E737472756D656E745F6B6579
.org 0x2332
    ADJSP +4 ; main.c:1063      ADJSP +4
.org 0x2334
    CALL 0x1581 ; main.c:1064      CALL c_696E737472756D656E745F64726177
.org 0x2337
    JMP 0x23DE ; main.c:1066      JMP L_147
.org 0x233A
    LD R0,[0x80FE] ; main.c:1068      LD R0,[c_736F6E675F76696577]
.org 0x233E
    LDI R1,0x00 ; main.c:1069      LDI R1,0
.org 0x2341
    OR R0,R1 ; main.c:1070      OR R0,R1
.org 0x2343
    BNE +3 ; main.c:1071      BNE +3
.org 0x2345
    JMP 0x23C3 ; main.c:1072      JMP L_149
.org 0x2348
    LDXI R0,[RP3+4] ; main.c:1073      LDXI R0,[RP3+4]
.org 0x234B
    LDI R1,0x00 ; main.c:1074      LDI R1,0
.org 0x234E
    OR R0,R1 ; main.c:1075      OR R0,R1
.org 0x2350
    LDI16 RP0,0x0000 ; main.c:1076      LDI16 RP0,0
.org 0x2354
    BNE +2 ; main.c:1077      BNE +2
.org 0x2356
    INC16 RP0 ; main.c:1078      INC16 RP0
.org 0x2358
    OR R0,R1 ; main.c:1079      OR R0,R1
.org 0x235A
    BEQ +31 ; main.c:1080      BEQ L_156
.org 0x235C
    LDXI16 RP0,[RP3+0] ; main.c:1082      LDXI16 RP0,[RP3+0]
.org 0x235F
    LDI16 RP1,0x0029 ; main.c:1083      LDI16 RP1,0x0029
.org 0x2363
    CMP16 RP0,RP1 ; main.c:1084      CMP16 RP0,RP1
.org 0x2365
    LDI16 RP0,0x0001 ; main.c:1085      LDI16 RP0,1
.org 0x2369
    BEQ +4 ; main.c:1086      BEQ +4
.org 0x236B
    LDI16 RP0,0x0000 ; main.c:1087      LDI16 RP0,0
.org 0x236F
    OR R0,R1 ; main.c:1088      OR R0,R1
.org 0x2371
    LDI16 RP0,0x0000 ; main.c:1089      LDI16 RP0,0
.org 0x2375
    BEQ +2 ; main.c:1090      BEQ +2
.org 0x2377
    INC16 RP0 ; main.c:1091      INC16 RP0
.org 0x2379
    JR +4 ; main.c:1092      JR L_157
.org 0x237B
    LDI16 RP0,0x0000 ; main.c:1094      LDI16 RP0,0
.org 0x237F
    OR R0,R1 ; main.c:1096      OR R0,R1
.org 0x2381
    BEQ +19 ; main.c:1097      BEQ L_154
.org 0x2383
    LD R0,[0x8199] ; main.c:1099      LD R0,[c_706C6179696E67]
.org 0x2387
    LDI R1,0x00 ; main.c:1100      LDI R1,0
.org 0x238A
    OR R0,R1 ; main.c:1101      OR R0,R1
.org 0x238C
    LDI16 RP0,0x0000 ; main.c:1102      LDI16 RP0,0
.org 0x2390
    BEQ +2 ; main.c:1103      BEQ +2
.org 0x2392
    INC16 RP0 ; main.c:1104      INC16 RP0
.org 0x2394
    JR +4 ; main.c:1105      JR L_155
.org 0x2396
    LDI16 RP0,0x0000 ; main.c:1107      LDI16 RP0,0
.org 0x239A
    OR R0,R1 ; main.c:1109      OR R0,R1
.org 0x239C
    BEQ +5 ; main.c:1110      BEQ L_152
.org 0x239E
    CALL 0x27A0 ; main.c:1112      CALL c_73657175656E6365725F746F67676C65
.org 0x23A1
    JR +27 ; main.c:1113      JR L_153
.org 0x23A3
    LDXI16 RP0,[RP3+0] ; main.c:1115      LDXI16 RP0,[RP3+0]
.org 0x23A6
    LDI R1,0x00 ; main.c:1116      LDI R1,0
.org 0x23A9
    LDI R1,0x00 ; main.c:1117      LDI R1,0
.org 0x23AC
    PUSH16 RP0 ; main.c:1118      PUSH16 RP0
.org 0x23AE
    LDXI R0,[RP3+4] ; main.c:1119      LDXI R0,[RP3+4]
.org 0x23B1
    LDI R1,0x00 ; main.c:1120      LDI R1,0
.org 0x23B4
    LDI R1,0x00 ; main.c:1121      LDI R1,0
.org 0x23B7
    PUSH16 RP0 ; main.c:1122      PUSH16 RP0
.org 0x23B9
    CALL 0x28B0 ; main.c:1123      CALL c_736F6E675F6B6579
.org 0x23BC
    ADJSP +4 ; main.c:1124      ADJSP +4
.org 0x23BE
    CALL 0x2AFD ; main.c:1126      CALL c_736F6E675F64726177
.org 0x23C1
    JR +27 ; main.c:1128      JR L_150
.org 0x23C3
    LDXI16 RP0,[RP3+0] ; main.c:1130      LDXI16 RP0,[RP3+0]
.org 0x23C6
    LDI R1,0x00 ; main.c:1131      LDI R1,0
.org 0x23C9
    LDI R1,0x00 ; main.c:1132      LDI R1,0
.org 0x23CC
    PUSH16 RP0 ; main.c:1133      PUSH16 RP0
.org 0x23CE
    LDXI R0,[RP3+4] ; main.c:1134      LDXI R0,[RP3+4]
.org 0x23D1
    LDI R1,0x00 ; main.c:1135      LDI R1,0
.org 0x23D4
    LDI R1,0x00 ; main.c:1136      LDI R1,0
.org 0x23D7
    PUSH16 RP0 ; main.c:1137      PUSH16 RP0
.org 0x23D9
    CALL 0x3300 ; main.c:1138      CALL c_747261636B65725F6B6579
.org 0x23DC
    ADJSP +4 ; main.c:1139      ADJSP +4
.org 0x23DE
    LDI16 RP0,0x0000 ; main.c:1151      LDI16 RP0,0x0000
.org 0x23E2
    LDI R1,0x00 ; main.c:1152      LDI R1,0
.org 0x23E5
    STXI [RP3+3],R0 ; main.c:1153      STXI [RP3+3],R0
.org 0x23E8
    LDI16 RP0,0x0000 ; main.c:1154      LDI16 RP0,0x0000
.org 0x23EC
    LDI R1,0x00 ; main.c:1155      LDI R1,0
.org 0x23EF
    STXI [RP3+4],R0 ; main.c:1156      STXI [RP3+4],R0
.org 0x23F2
    LDXI R0,[RP3+2] ; main.c:1162      LDXI R0,[RP3+2]
.org 0x23F5
    LDI R1,0x00 ; main.c:1163      LDI R1,0
.org 0x23F8
    INC16 RP0 ; main.c:1164      INC16 RP0
.org 0x23FA
    LDI R1,0x00 ; main.c:1165      LDI R1,0
.org 0x23FD
    STXI [RP3+2],R0 ; main.c:1166      STXI [RP3+2],R0
.org 0x2400
    LDXI R0,[RP3+2] ; main.c:1168      LDXI R0,[RP3+2]
.org 0x2403
    LDI R1,0x00 ; main.c:1169      LDI R1,0
.org 0x2406
    LDI16 RP1,0x0008 ; main.c:1170      LDI16 RP1,0x0008
.org 0x240A
    CMP16 RP0,RP1 ; main.c:1171      CMP16 RP0,RP1
.org 0x240C
    BGE +3 ; main.c:1172      BGE +3
.org 0x240E
    JMP 0x1E33 ; main.c:1173      JMP L_52
.org 0x2411
    LD R0,[0x8010] ; main.c:1176      LD R0,[c_696E737472756D656E745F6D6F6465]
.org 0x2415
    LDI R1,0x00 ; main.c:1177      LDI R1,0
.org 0x2418
    OR R0,R1 ; main.c:1178      OR R0,R1
.org 0x241A
    LDI16 RP0,0x0000 ; main.c:1179      LDI16 RP0,0
.org 0x241E
    BNE +2 ; main.c:1180      BNE +2
.org 0x2420
    INC16 RP0 ; main.c:1181      INC16 RP0
.org 0x2422
    OR R0,R1 ; main.c:1182      OR R0,R1
.org 0x2424
    BEQ +29 ; main.c:1183      BEQ L_160
.org 0x2426
    LD R0,[0x80FE] ; main.c:1185      LD R0,[c_736F6E675F76696577]
.org 0x242A
    LDI R1,0x00 ; main.c:1186      LDI R1,0
.org 0x242D
    OR R0,R1 ; main.c:1187      OR R0,R1
.org 0x242F
    LDI16 RP0,0x0000 ; main.c:1188      LDI16 RP0,0
.org 0x2433
    BNE +2 ; main.c:1189      BNE +2
.org 0x2435
    INC16 RP0 ; main.c:1190      INC16 RP0
.org 0x2437
    OR R0,R1 ; main.c:1191      OR R0,R1
.org 0x2439
    LDI16 RP0,0x0000 ; main.c:1192      LDI16 RP0,0
.org 0x243D
    BEQ +2 ; main.c:1193      BEQ +2
.org 0x243F
    INC16 RP0 ; main.c:1194      INC16 RP0
.org 0x2441
    JR +4 ; main.c:1195      JR L_161
.org 0x2443
    LDI16 RP0,0x0000 ; main.c:1197      LDI16 RP0,0
.org 0x2447
    OR R0,R1 ; main.c:1199      OR R0,R1
.org 0x2449
    BEQ +3 ; main.c:1200      BEQ L_158
.org 0x244B
    CALL 0x3C14 ; main.c:1202      CALL c_75695F757064617465
.org 0x244E
    LDI16 RP0,0x0001 ; main.c:1207      LDI16 RP0,0x0001
.org 0x2452
    OR R0,R1 ; main.c:1208      OR R0,R1
.org 0x2454
    BEQ +3 ; main.c:1209      BEQ +3
.org 0x2456
    JMP 0x1E20 ; main.c:1210      JMP L_46
.org 0x2459
    LDI16 RP0,0x0000 ; main.c:1213      LDI16 RP0,0x0000
.org 0x245D
    JR +4 ; main.c:1214      JR L_35
.org 0x245F
    LDI16 RP0,0x0000 ; main.c:1216      LDI16 RP0,0
.org 0x2463
    LDI16 RP1,0x000E ; main.c:1218      LDI16 RP1,14
.org 0x2467
    ADD16 RP3,RP1 ; main.c:1219      ADD16 RP3,RP1
.org 0x2469
    RET ; main.c:1220      RET
.org 0x246A
    HALT ; main.c:1222      HALT
.org 0x246B
    JR -3 ; main.c:1223      JR __frame_fault
.org 0x246D
    PUSH16 RP3 ; main.c:1228      PUSH16 RP3
.org 0x246F
    LDI R7,0x00 ; main.c:1229      LDI R7,0
.org 0x2472
    TEST R1,R1 ; main.c:1230      TEST R1,R1
.org 0x2474
    BPL +9 ; main.c:1231      BPL __div_rhs
.org 0x2476
    NOT R0 ; main.c:1232      NOT R0
.org 0x2478
    NOT R1 ; main.c:1233      NOT R1
.org 0x247A
    INC16 RP0 ; main.c:1234      INC16 RP0
.org 0x247C
    LDI R7,0x03 ; main.c:1235      LDI R7,3
.org 0x247F
    TEST R3,R3 ; main.c:1237      TEST R3,R3
.org 0x2481
    BPL +16 ; main.c:1238      BPL __div_run
.org 0x2483
    NOT R2 ; main.c:1239      NOT R2
.org 0x2485
    NOT R3 ; main.c:1240      NOT R3
.org 0x2487
    INC16 RP1 ; main.c:1241      INC16 RP1
.org 0x2489
    XORI R7,0x01 ; main.c:1242      XORI R7,1
.org 0x248C
    JR +5 ; main.c:1243      JR __div_run
.org 0x248E
    PUSH16 RP3 ; main.c:1245      PUSH16 RP3
.org 0x2490
    LDI R7,0x00 ; main.c:1246      LDI R7,0
.org 0x2493
    MOV R6,R2 ; main.c:1248      MOV R6,R2
.org 0x2495
    OR R6,R3 ; main.c:1249      OR R6,R3
.org 0x2497
    BEQ +46 ; main.c:1250      BEQ __div_zero
.org 0x2499
    LDI R6,0x10 ; main.c:1251      LDI R6,16
.org 0x249C
    LDI16 RP2,0x0000 ; main.c:1252      LDI16 RP2,0
.org 0x24A0
    ADD16 RP0,RP0 ; main.c:1254      ADD16 RP0,RP0
.org 0x24A2
    ADC16 RP2,RP2 ; main.c:1255      ADC16 RP2,RP2
.org 0x24A4
    CMP16 RP2,RP1 ; main.c:1256      CMP16 RP2,RP1
.org 0x24A6
    BLO +4 ; main.c:1257      BLO __div_next
.org 0x24A8
    SUB16 RP2,RP1 ; main.c:1258      SUB16 RP2,RP1
.org 0x24AA
    INC16 RP0 ; main.c:1259      INC16 RP0
.org 0x24AC
    DEC R6 ; main.c:1261      DEC R6
.org 0x24AE
    BNE -16 ; main.c:1262      BNE __div_loop
.org 0x24B0
    SHR R7 ; main.c:1263      SHR R7
.org 0x24B2
    BCC +6 ; main.c:1264      BCC __div_sign_r
.org 0x24B4
    NOT R0 ; main.c:1265      NOT R0
.org 0x24B6
    NOT R1 ; main.c:1266      NOT R1
.org 0x24B8
    INC16 RP0 ; main.c:1267      INC16 RP0
.org 0x24BA
    SHR R7 ; main.c:1269      SHR R7
.org 0x24BC
    BCC +6 ; main.c:1270      BCC __div_done
.org 0x24BE
    NOT R4 ; main.c:1271      NOT R4
.org 0x24C0
    NOT R5 ; main.c:1272      NOT R5
.org 0x24C2
    INC16 RP2 ; main.c:1273      INC16 RP2
.org 0x24C4
    POP16 RP3 ; main.c:1275      POP16 RP3
.org 0x24C6
    RET ; main.c:1276      RET
.org 0x24C7
    HALT ; main.c:1278      HALT
.org 0x24C8
    JR -3 ; main.c:1279      JR __div_zero
.org 0x24CA
    .byte 0x4F,0x56,0x45,0x52,0x57,0x52,0x49,0x54,0x45,0x3F,0x20,0x59,0x2F,0x4E,0x20,0x20
.org 0x24DA
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x24E2
    .byte 0x53,0x41,0x56,0x45,0x44,0x20,0x2D,0x20,0x43,0x4C,0x45,0x41,0x4E,0x55,0x50,0x20
.org 0x24F2
    .byte 0x45,0x52,0x52,0x4F,0x52,0x20,0x20,0x00
.org 0x24FA
    .byte 0x53,0x41,0x56,0x45,0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x20,0x20,0x20,0x20,0x20
.org 0x250A
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x2512
    .byte 0x53,0x41,0x56,0x45,0x20,0x4F,0x4B,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x2522
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x252A
    .byte 0x46,0x49,0x4C,0x45,0x20,0x00
.org 0x2530
    .byte 0x54,0x45,0x53,0x54,0x2E,0x41,0x48,0x4D,0x20,0x00
.org 0x253A
    .byte 0x53,0x4F,0x4E,0x47,0x30,0x2E,0x41,0x48,0x4D,0x00
.org 0x2544
    .byte 0x4C,0x4F,0x41,0x44,0x20,0x45,0x52,0x52,0x4F,0x52,0x20,0x2D,0x20,0x53,0x4F,0x4E
.org 0x2554
    .byte 0x47,0x20,0x52,0x45,0x53,0x45,0x54,0x00
.org 0x255C
    .byte 0x4C,0x4F,0x41,0x44,0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x20,0x20,0x20,0x20,0x20
.org 0x256C
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x2574
    .byte 0x4C,0x4F,0x41,0x44,0x20,0x4F,0x4B,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20
.org 0x2584
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x258C
    .byte 0x42,0x41,0x4E,0x4B,0x20,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x46,0x41,0x49,0x4C
.org 0x259C
    .byte 0x45,0x44,0x00
.org 0x259F
    .byte 0x53,0x41,0x56,0x45,0x20,0x43,0x41,0x4E,0x43,0x45,0x4C,0x4C,0x45,0x44,0x20,0x20
.org 0x25AF
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x25B7
    .byte 0x54,0x45,0x53,0x54,0x20,0x20,0x20,0x20,0x41,0x48,0x4D
.org 0x25C2
    RET ; sequencer.c:27      RET
.org 0x25C3
    LDI16 RP1,0x000A ; sequencer.c:31      LDI16 RP1,10
.org 0x25C7
    SUB16 RP3,RP1 ; sequencer.c:32      SUB16 RP3,RP1
.org 0x25C9
    LDI16 RP1,0xA000 ; sequencer.c:33      LDI16 RP1,0xA000
.org 0x25CD
    CMP16 RP3,RP1 ; sequencer.c:34      CMP16 RP3,RP1
.org 0x25CF
    BHS +3 ; sequencer.c:35      BHS +3
.org 0x25D1
    JMP 0x2821 ; sequencer.c:36      JMP __frame_fault
.org 0x25D4
    LD R0,[0x8199] ; sequencer.c:42      LD R0,[c_706C6179696E67]
.org 0x25D8
    LDI R1,0x00 ; sequencer.c:43      LDI R1,0
.org 0x25DB
    OR R0,R1 ; sequencer.c:44      OR R0,R1
.org 0x25DD
    LDI16 RP0,0x0000 ; sequencer.c:45      LDI16 RP0,0
.org 0x25E1
    BNE +2 ; sequencer.c:46      BNE +2
.org 0x25E3
    INC16 RP0 ; sequencer.c:47      INC16 RP0
.org 0x25E5
    OR R0,R1 ; sequencer.c:48      OR R0,R1
.org 0x25E7
    BEQ +45 ; sequencer.c:49      BEQ L_7
.org 0x25E9
    LD R0,[0x80B7] ; sequencer.c:51      LD R0,[c_6175646974696F6E]
.org 0x25ED
    LDI R1,0x00 ; sequencer.c:52      LDI R1,0
.org 0x25F0
    INC16 RP0 ; sequencer.c:53      INC16 RP0
.org 0x25F2
    LDI R1,0x00 ; sequencer.c:54      LDI R1,0
.org 0x25F5
    ST [0x80B7],R0 ; sequencer.c:55      ST [c_6175646974696F6E+0],R0
.org 0x25F9
    LDI16 RP1,0x000C ; sequencer.c:56      LDI16 RP1,0x000C
.org 0x25FD
    CMP16 RP0,RP1 ; sequencer.c:57      CMP16 RP0,RP1
.org 0x25FF
    BLT +14 ; sequencer.c:58      BLT L_10
.org 0x2601
    LDI16 RP0,0x0000 ; sequencer.c:60      LDI16 RP0,0x0000
.org 0x2605
    LDI R1,0x00 ; sequencer.c:61      LDI R1,0
.org 0x2608
    ST [0x80B7],R0 ; sequencer.c:62      ST [c_6175646974696F6E+0],R0
.org 0x260C
    CALL 0x3070 ; sequencer.c:63      CALL c_73696C656E6365
.org 0x260F
    LDI16 RP0,0x0000 ; sequencer.c:66      LDI16 RP0,0
.org 0x2613
    JMP 0x2799 ; sequencer.c:67      JMP L_1
.org 0x2616
    LD16 RP0,[0x80B5] ; sequencer.c:70      LD16 RP0,[c_7068617365]
.org 0x261A
    LD R2,[0x8198] ; sequencer.c:71      LD R2,[c_62706D]
.org 0x261E
    LDI R3,0x00 ; sequencer.c:72      LDI R3,0
.org 0x2621
    ADD16 RP0,RP1 ; sequencer.c:73      ADD16 RP0,RP1
.org 0x2623
    ST16 [0x80B5],RP0 ; sequencer.c:74      ST16 [c_7068617365+0],RP0
.org 0x2627
    LD16 RP0,[0x80B5] ; sequencer.c:75      LD16 RP0,[c_7068617365]
.org 0x262B
    LDI16 RP1,0x0384 ; sequencer.c:76      LDI16 RP1,0x0384
.org 0x262F
    CMP16 RP0,RP1 ; sequencer.c:77      CMP16 RP0,RP1
.org 0x2631
    BHS +7 ; sequencer.c:78      BHS L_13
.org 0x2633
    LDI16 RP0,0x0000 ; sequencer.c:80      LDI16 RP0,0
.org 0x2637
    JMP 0x2799 ; sequencer.c:81      JMP L_1
.org 0x263A
    LD16 RP0,[0x80B5] ; sequencer.c:83      LD16 RP0,[c_7068617365]
.org 0x263E
    LDI16 RP1,0x0384 ; sequencer.c:84      LDI16 RP1,0x0384
.org 0x2642
    SUB16 RP0,RP1 ; sequencer.c:85      SUB16 RP0,RP1
.org 0x2644
    ST16 [0x80B5],RP0 ; sequencer.c:86      ST16 [c_7068617365+0],RP0
.org 0x2648
    LD R0,[0x80FC] ; sequencer.c:87      LD R0,[c_706C61795F7061747465726E]
.org 0x264C
    LDI R1,0x00 ; sequencer.c:88      LDI R1,0
.org 0x264F
    MOV R1,R0 ; sequencer.c:89      MOV R1,R0
.org 0x2651
    LDI R0,0x00 ; sequencer.c:90      LDI R0,0
.org 0x2654
    SHL R0 ; sequencer.c:91      SHL R0
.org 0x2656
    RCL R1 ; sequencer.c:92      RCL R1
.org 0x2658
    PUSH16 RP0 ; sequencer.c:93      PUSH16 RP0
.org 0x265A
    LD R0,[0x819A] ; sequencer.c:94      LD R0,[c_706C6179726F77]
.org 0x265E
    LDI R1,0x00 ; sequencer.c:95      LDI R1,0
.org 0x2661
    SHL R0 ; sequencer.c:96      SHL R0
.org 0x2663
    RCL R1 ; sequencer.c:97      RCL R1
.org 0x2665
    SHL R0 ; sequencer.c:98      SHL R0
.org 0x2667
    RCL R1 ; sequencer.c:99      RCL R1
.org 0x2669
    SHL R0 ; sequencer.c:100      SHL R0
.org 0x266B
    RCL R1 ; sequencer.c:101      RCL R1
.org 0x266D
    MOV16 RP1,RP0 ; sequencer.c:102      MOV16 RP1,RP0
.org 0x266F
    POP16 RP0 ; sequencer.c:103      POP16 RP0
.org 0x2671
    ADD16 RP0,RP1 ; sequencer.c:104      ADD16 RP0,RP1
.org 0x2673
    STXI16 [RP3+2],RP0 ; sequencer.c:105      STXI16 [RP3+2],RP0
.org 0x2676
    LDI16 RP0,0x0000 ; sequencer.c:106      LDI16 RP0,0x0000
.org 0x267A
    LDI R1,0x00 ; sequencer.c:107      LDI R1,0
.org 0x267D
    STXI [RP3+0],R0 ; sequencer.c:108      STXI [RP3+0],R0
.org 0x2680
    JR +118 ; sequencer.c:109      JR L_19
.org 0x2682
    LDI16 RP0,0xE000 ; sequencer.c:111      LDI16 RP0,0xE000
.org 0x2686
    PUSH16 RP0 ; sequencer.c:112      PUSH16 RP0
.org 0x2688
    LDXI16 RP0,[RP3+2] ; sequencer.c:113      LDXI16 RP0,[RP3+2]
.org 0x268B
    MOV16 RP2,RP0 ; sequencer.c:114      MOV16 RP2,RP0
.org 0x268D
    INC16 RP0 ; sequencer.c:115      INC16 RP0
.org 0x268F
    STXI16 [RP3+2],RP0 ; sequencer.c:116      STXI16 [RP3+2],RP0
.org 0x2692
    MOV16 RP0,RP2 ; sequencer.c:117      MOV16 RP0,RP2
.org 0x2694
    MOV16 RP1,RP0 ; sequencer.c:118      MOV16 RP1,RP0
.org 0x2696
    POP16 RP0 ; sequencer.c:119      POP16 RP0
.org 0x2698
    ADD16 RP0,RP1 ; sequencer.c:120      ADD16 RP0,RP1
.org 0x269A
    LDX R0,[RP0] ; sequencer.c:121      LDX R0,[RP0]
.org 0x269C
    LDI R1,0x00 ; sequencer.c:122      LDI R1,0
.org 0x269F
    LDI R1,0x00 ; sequencer.c:123      LDI R1,0
.org 0x26A2
    STXI [RP3+1],R0 ; sequencer.c:124      STXI [RP3+1],R0
.org 0x26A5
    LDXI R0,[RP3+1] ; sequencer.c:125      LDXI R0,[RP3+1]
.org 0x26A8
    LDI R1,0x00 ; sequencer.c:126      LDI R1,0
.org 0x26AB
    LDI16 RP1,0x00FF ; sequencer.c:127      LDI16 RP1,0x00FF
.org 0x26AF
    CMP16 RP0,RP1 ; sequencer.c:128      CMP16 RP0,RP1
.org 0x26B1
    BNE +18 ; sequencer.c:129      BNE L_21
.org 0x26B3
    LDXI R0,[RP3+0] ; sequencer.c:131      LDXI R0,[RP3+0]
.org 0x26B6
    LDI R1,0x00 ; sequencer.c:132      LDI R1,0
.org 0x26B9
    LDI R1,0x00 ; sequencer.c:133      LDI R1,0
.org 0x26BC
    PUSH16 RP0 ; sequencer.c:134      PUSH16 RP0
.org 0x26BE
    CALL 0x302A ; sequencer.c:135      CALL c_6B696C6C5F766F696365
.org 0x26C1
    ADJSP +2 ; sequencer.c:136      ADJSP +2
.org 0x26C3
    JR +37 ; sequencer.c:137      JR L_22
.org 0x26C5
    LDXI R0,[RP3+1] ; sequencer.c:139      LDXI R0,[RP3+1]
.org 0x26C8
    LDI R1,0x00 ; sequencer.c:140      LDI R1,0
.org 0x26CB
    OR R0,R1 ; sequencer.c:141      OR R0,R1
.org 0x26CD
    BEQ +27 ; sequencer.c:142      BEQ L_23
.org 0x26CF
    LDXI R0,[RP3+0] ; sequencer.c:144      LDXI R0,[RP3+0]
.org 0x26D2
    LDI R1,0x00 ; sequencer.c:145      LDI R1,0
.org 0x26D5
    LDI R1,0x00 ; sequencer.c:146      LDI R1,0
.org 0x26D8
    PUSH16 RP0 ; sequencer.c:147      PUSH16 RP0
.org 0x26DA
    LDXI R0,[RP3+1] ; sequencer.c:148      LDXI R0,[RP3+1]
.org 0x26DD
    LDI R1,0x00 ; sequencer.c:149      LDI R1,0
.org 0x26E0
    LDI R1,0x00 ; sequencer.c:150      LDI R1,0
.org 0x26E3
    PUSH16 RP0 ; sequencer.c:151      PUSH16 RP0
.org 0x26E5
    CALL 0x2F41 ; sequencer.c:152      CALL c_7468656D655F6E6F7465
.org 0x26E8
    ADJSP +4 ; sequencer.c:153      ADJSP +4
.org 0x26EA
    LDXI R0,[RP3+0] ; sequencer.c:158      LDXI R0,[RP3+0]
.org 0x26ED
    LDI R1,0x00 ; sequencer.c:159      LDI R1,0
.org 0x26F0
    INC16 RP0 ; sequencer.c:160      INC16 RP0
.org 0x26F2
    LDI R1,0x00 ; sequencer.c:161      LDI R1,0
.org 0x26F5
    STXI [RP3+0],R0 ; sequencer.c:162      STXI [RP3+0],R0
.org 0x26F8
    LDXI R0,[RP3+0] ; sequencer.c:164      LDXI R0,[RP3+0]
.org 0x26FB
    LDI R1,0x00 ; sequencer.c:165      LDI R1,0
.org 0x26FE
    LDI16 RP1,0x0008 ; sequencer.c:166      LDI16 RP1,0x0008
.org 0x2702
    CMP16 RP0,RP1 ; sequencer.c:167      CMP16 RP0,RP1
.org 0x2704
    BGE +3 ; sequencer.c:168      BGE +3
.org 0x2706
    JMP 0x2682 ; sequencer.c:169      JMP L_16
.org 0x2709
    LD R0,[0x819A] ; sequencer.c:172      LD R0,[c_706C6179726F77]
.org 0x270D
    LDI R1,0x00 ; sequencer.c:173      LDI R1,0
.org 0x2710
    INC16 RP0 ; sequencer.c:174      INC16 RP0
.org 0x2712
    ANDI R0,0x3F ; sequencer.c:175      ANDI R0,63
.org 0x2715
    LDI R1,0x00 ; sequencer.c:176      LDI R1,0
.org 0x2718
    LDI R1,0x00 ; sequencer.c:177      LDI R1,0
.org 0x271B
    ST [0x819A],R0 ; sequencer.c:178      ST [c_706C6179726F77+0],R0
.org 0x271F
    LD R0,[0x819A] ; sequencer.c:179      LD R0,[c_706C6179726F77]
.org 0x2723
    LDI R1,0x00 ; sequencer.c:180      LDI R1,0
.org 0x2726
    OR R0,R1 ; sequencer.c:181      OR R0,R1
.org 0x2728
    LDI16 RP0,0x0000 ; sequencer.c:182      LDI16 RP0,0
.org 0x272C
    BNE +2 ; sequencer.c:183      BNE +2
.org 0x272E
    INC16 RP0 ; sequencer.c:184      INC16 RP0
.org 0x2730
    OR R0,R1 ; sequencer.c:185      OR R0,R1
.org 0x2732
    BEQ +19 ; sequencer.c:186      BEQ L_27
.org 0x2734
    LD R0,[0x80FD] ; sequencer.c:188      LD R0,[c_736F6E675F6D6F6465]
.org 0x2738
    LDI R1,0x00 ; sequencer.c:189      LDI R1,0
.org 0x273B
    OR R0,R1 ; sequencer.c:190      OR R0,R1
.org 0x273D
    LDI16 RP0,0x0000 ; sequencer.c:191      LDI16 RP0,0
.org 0x2741
    BEQ +2 ; sequencer.c:192      BEQ +2
.org 0x2743
    INC16 RP0 ; sequencer.c:193      INC16 RP0
.org 0x2745
    JR +4 ; sequencer.c:194      JR L_28
.org 0x2747
    LDI16 RP0,0x0000 ; sequencer.c:196      LDI16 RP0,0
.org 0x274B
    OR R0,R1 ; sequencer.c:198      OR R0,R1
.org 0x274D
    BEQ +70 ; sequencer.c:199      BEQ L_25
.org 0x274F
    LD R0,[0x80B8] ; sequencer.c:201      LD R0,[c_706C61795F6F72646572]
.org 0x2753
    LDI R1,0x00 ; sequencer.c:202      LDI R1,0
.org 0x2756
    INC16 RP0 ; sequencer.c:203      INC16 RP0
.org 0x2758
    LDI R1,0x00 ; sequencer.c:204      LDI R1,0
.org 0x275B
    ST [0x80B8],R0 ; sequencer.c:205      ST [c_706C61795F6F72646572+0],R0
.org 0x275F
    LD R0,[0x80B8] ; sequencer.c:206      LD R0,[c_706C61795F6F72646572]
.org 0x2763
    LDI R1,0x00 ; sequencer.c:207      LDI R1,0
.org 0x2766
    LD R2,[0x80F9] ; sequencer.c:208      LD R2,[c_6F726465725F636F756E74]
.org 0x276A
    LDI R3,0x00 ; sequencer.c:209      LDI R3,0
.org 0x276D
    CMP16 RP0,RP1 ; sequencer.c:210      CMP16 RP0,RP1
.org 0x276F
    BLT +11 ; sequencer.c:211      BLT L_30
.org 0x2771
    LDI16 RP0,0x0000 ; sequencer.c:213      LDI16 RP0,0x0000
.org 0x2775
    LDI R1,0x00 ; sequencer.c:214      LDI R1,0
.org 0x2778
    ST [0x80B8],R0 ; sequencer.c:215      ST [c_706C61795F6F72646572+0],R0
.org 0x277C
    LDI16 RP0,0x80B9 ; sequencer.c:217      LDI16 RP0,c_6F72646572
.org 0x2780
    LD R2,[0x80B8] ; sequencer.c:218      LD R2,[c_706C61795F6F72646572]
.org 0x2784
    LDI R3,0x00 ; sequencer.c:219      LDI R3,0
.org 0x2787
    ADD16 RP0,RP1 ; sequencer.c:220      ADD16 RP0,RP1
.org 0x2789
    LDX R0,[RP0] ; sequencer.c:221      LDX R0,[RP0]
.org 0x278B
    LDI R1,0x00 ; sequencer.c:222      LDI R1,0
.org 0x278E
    LDI R1,0x00 ; sequencer.c:223      LDI R1,0
.org 0x2791
    ST [0x80FC],R0 ; sequencer.c:224      ST [c_706C61795F7061747465726E+0],R0
.org 0x2795
    LDI16 RP0,0x0000 ; sequencer.c:228      LDI16 RP0,0
.org 0x2799
    LDI16 RP1,0x000A ; sequencer.c:230      LDI16 RP1,10
.org 0x279D
    ADD16 RP3,RP1 ; sequencer.c:231      ADD16 RP3,RP1
.org 0x279F
    RET ; sequencer.c:232      RET
.org 0x27A0
    LDI16 RP1,0x0008 ; sequencer.c:236      LDI16 RP1,8
.org 0x27A4
    SUB16 RP3,RP1 ; sequencer.c:237      SUB16 RP3,RP1
.org 0x27A6
    LDI16 RP1,0xA000 ; sequencer.c:238      LDI16 RP1,0xA000
.org 0x27AA
    CMP16 RP3,RP1 ; sequencer.c:239      CMP16 RP3,RP1
.org 0x27AC
    BLO +115 ; sequencer.c:240      BLO __frame_fault
.org 0x27AE
    CALL 0x3070 ; sequencer.c:244      CALL c_73696C656E6365
.org 0x27B1
    LD R0,[0x8199] ; sequencer.c:245      LD R0,[c_706C6179696E67]
.org 0x27B5
    LDI R1,0x00 ; sequencer.c:246      LDI R1,0
.org 0x27B8
    OR R0,R1 ; sequencer.c:247      OR R0,R1
.org 0x27BA
    LDI16 RP0,0x0000 ; sequencer.c:248      LDI16 RP0,0
.org 0x27BE
    BNE +2 ; sequencer.c:249      BNE +2
.org 0x27C0
    INC16 RP0 ; sequencer.c:250      INC16 RP0
.org 0x27C2
    LDI R1,0x00 ; sequencer.c:251      LDI R1,0
.org 0x27C5
    ST [0x8199],R0 ; sequencer.c:252      ST [c_706C6179696E67+0],R0
.org 0x27C9
    LDI16 RP0,0x0000 ; sequencer.c:253      LDI16 RP0,0x0000
.org 0x27CD
    LDI R1,0x00 ; sequencer.c:254      LDI R1,0
.org 0x27D0
    ST [0x819A],R0 ; sequencer.c:255      ST [c_706C6179726F77+0],R0
.org 0x27D4
    LDI16 RP0,0x0384 ; sequencer.c:256      LDI16 RP0,0x0384
.org 0x27D8
    ST16 [0x80B5],RP0 ; sequencer.c:257      ST16 [c_7068617365+0],RP0
.org 0x27DC
    LDI16 RP0,0x0000 ; sequencer.c:258      LDI16 RP0,0x0000
.org 0x27E0
    LDI R1,0x00 ; sequencer.c:259      LDI R1,0
.org 0x27E3
    ST [0x80B7],R0 ; sequencer.c:260      ST [c_6175646974696F6E+0],R0
.org 0x27E7
    LDI16 RP0,0x0000 ; sequencer.c:261      LDI16 RP0,0x0000
.org 0x27EB
    LDI R1,0x00 ; sequencer.c:262      LDI R1,0
.org 0x27EE
    ST [0x80B8],R0 ; sequencer.c:263      ST [c_706C61795F6F72646572+0],R0
.org 0x27F2
    LD R0,[0x80FD] ; sequencer.c:264      LD R0,[c_736F6E675F6D6F6465]
.org 0x27F6
    LDI R1,0x00 ; sequencer.c:265      LDI R1,0
.org 0x27F9
    OR R0,R1 ; sequencer.c:266      OR R0,R1
.org 0x27FB
    BEQ +11 ; sequencer.c:267      BEQ L_35
.org 0x27FD
    LDI16 RP0,0x80B9 ; sequencer.c:269      LDI16 RP0,c_6F72646572
.org 0x2801
    LDX R0,[RP0] ; sequencer.c:270      LDX R0,[RP0]
.org 0x2803
    LDI R1,0x00 ; sequencer.c:271      LDI R1,0
.org 0x2806
    JR +7 ; sequencer.c:272      JR L_36
.org 0x2808
    LD R0,[0x80FB] ; sequencer.c:274      LD R0,[c_656469745F7061747465726E]
.org 0x280C
    LDI R1,0x00 ; sequencer.c:275      LDI R1,0
.org 0x280F
    LDI R1,0x00 ; sequencer.c:277      LDI R1,0
.org 0x2812
    ST [0x80FC],R0 ; sequencer.c:278      ST [c_706C61795F7061747465726E+0],R0
.org 0x2816
    LDI16 RP0,0x0000 ; sequencer.c:280      LDI16 RP0,0
.org 0x281A
    LDI16 RP1,0x0008 ; sequencer.c:282      LDI16 RP1,8
.org 0x281E
    ADD16 RP3,RP1 ; sequencer.c:283      ADD16 RP3,RP1
.org 0x2820
    RET ; sequencer.c:284      RET
.org 0x2821
    HALT ; sequencer.c:286      HALT
.org 0x2822
    JR -3 ; sequencer.c:287      JR __frame_fault
.org 0x2824
    LDI16 RP0,0x0001 ; song.c:37      LDI16 RP0,0x0001
.org 0x2828
    LDI R1,0x00 ; song.c:38      LDI R1,0
.org 0x282B
    ST [0x80F9],R0 ; song.c:39      ST [c_6F726465725F636F756E74+0],R0
.org 0x282F
    RET ; song.c:40      RET
.org 0x2830
    LDI16 RP1,0x0008 ; song.c:44      LDI16 RP1,8
.org 0x2834
    SUB16 RP3,RP1 ; song.c:45      SUB16 RP3,RP1
.org 0x2836
    LDI16 RP1,0xA000 ; song.c:46      LDI16 RP1,0xA000
.org 0x283A
    CMP16 RP3,RP1 ; song.c:47      CMP16 RP3,RP1
.org 0x283C
    BHS +3 ; song.c:48      BHS +3
.org 0x283E
    JMP 0x2D93 ; song.c:49      JMP __frame_fault
.org 0x2841
    LDI16 RP0,0x0000 ; song.c:53      LDI16 RP0,0x0000
.org 0x2845
    STXI16 [RP3+0],RP0 ; song.c:54      STXI16 [RP3+0],RP0
.org 0x2848
    JR +30 ; song.c:55      JR L_9
.org 0x284A
    LDI16 RP0,0xE000 ; song.c:57      LDI16 RP0,0xE000
.org 0x284E
    LDXI16 RP1,[RP3+0] ; song.c:58      LDXI16 RP1,[RP3+0]
.org 0x2851
    ADD16 RP0,RP1 ; song.c:59      ADD16 RP0,RP1
.org 0x2853
    PUSH16 RP0 ; song.c:60      PUSH16 RP0
.org 0x2855
    LDI16 RP0,0x0000 ; song.c:61      LDI16 RP0,0x0000
.org 0x2859
    LDI R1,0x00 ; song.c:62      LDI R1,0
.org 0x285C
    POP16 RP1 ; song.c:63      POP16 RP1
.org 0x285E
    STX [RP1],R0 ; song.c:64      STX [RP1],R0
.org 0x2860
    LDXI16 RP0,[RP3+0] ; song.c:66      LDXI16 RP0,[RP3+0]
.org 0x2863
    INC16 RP0 ; song.c:67      INC16 RP0
.org 0x2865
    STXI16 [RP3+0],RP0 ; song.c:68      STXI16 [RP3+0],RP0
.org 0x2868
    LDXI16 RP0,[RP3+0] ; song.c:70      LDXI16 RP0,[RP3+0]
.org 0x286B
    LDI16 RP1,0x1000 ; song.c:71      LDI16 RP1,0x1000
.org 0x286F
    CMP16 RP0,RP1 ; song.c:72      CMP16 RP0,RP1
.org 0x2871
    BLO -41 ; song.c:73      BLO L_6
.org 0x2873
    LDI16 RP0,0x0000 ; song.c:77      LDI16 RP0,0x0000
.org 0x2877
    STXI16 [RP3+0],RP0 ; song.c:78      STXI16 [RP3+0],RP0
.org 0x287A
    JR +30 ; song.c:79      JR L_14
.org 0x287C
    LDI16 RP0,0x80B9 ; song.c:81      LDI16 RP0,c_6F72646572
.org 0x2880
    LDXI16 RP1,[RP3+0] ; song.c:82      LDXI16 RP1,[RP3+0]
.org 0x2883
    ADD16 RP0,RP1 ; song.c:83      ADD16 RP0,RP1
.org 0x2885
    PUSH16 RP0 ; song.c:84      PUSH16 RP0
.org 0x2887
    LDI16 RP0,0x0000 ; song.c:85      LDI16 RP0,0x0000
.org 0x288B
    LDI R1,0x00 ; song.c:86      LDI R1,0
.org 0x288E
    POP16 RP1 ; song.c:87      POP16 RP1
.org 0x2890
    STX [RP1],R0 ; song.c:88      STX [RP1],R0
.org 0x2892
    LDXI16 RP0,[RP3+0] ; song.c:90      LDXI16 RP0,[RP3+0]
.org 0x2895
    INC16 RP0 ; song.c:91      INC16 RP0
.org 0x2897
    STXI16 [RP3+0],RP0 ; song.c:92      STXI16 [RP3+0],RP0
.org 0x289A
    LDXI16 RP0,[RP3+0] ; song.c:94      LDXI16 RP0,[RP3+0]
.org 0x289D
    LDI16 RP1,0x0040 ; song.c:95      LDI16 RP1,0x0040
.org 0x28A1
    CMP16 RP0,RP1 ; song.c:96      CMP16 RP0,RP1
.org 0x28A3
    BLO -41 ; song.c:97      BLO L_11
.org 0x28A5
    LDI16 RP0,0x0000 ; song.c:102      LDI16 RP0,0
.org 0x28A9
    LDI16 RP1,0x0008 ; song.c:104      LDI16 RP1,8
.org 0x28AD
    ADD16 RP3,RP1 ; song.c:105      ADD16 RP3,RP1
.org 0x28AF
    RET ; song.c:106      RET
.org 0x28B0
    LDI16 RP1,0x0008 ; song.c:110      LDI16 RP1,8
.org 0x28B4
    SUB16 RP3,RP1 ; song.c:111      SUB16 RP3,RP1
.org 0x28B6
    LDI16 RP1,0xA000 ; song.c:112      LDI16 RP1,0xA000
.org 0x28BA
    CMP16 RP3,RP1 ; song.c:113      CMP16 RP3,RP1
.org 0x28BC
    BHS +3 ; song.c:114      BHS +3
.org 0x28BE
    JMP 0x2D93 ; song.c:115      JMP __frame_fault
.org 0x28C1
    LDS16 RP0,[SP+4] ; song.c:116      LDS16 RP0,[SP+4]
.org 0x28C4
    STXI [RP3+0],R0 ; song.c:117      STXI [RP3+0],R0
.org 0x28C7
    LDS16 RP0,[SP+2] ; song.c:118      LDS16 RP0,[SP+2]
.org 0x28CA
    STXI [RP3+1],R0 ; song.c:119      STXI [RP3+1],R0
.org 0x28CD
    LD R0,[0x8199] ; song.c:122      LD R0,[c_706C6179696E67]
.org 0x28D1
    LDI R1,0x00 ; song.c:123      LDI R1,0
.org 0x28D4
    OR R0,R1 ; song.c:124      OR R0,R1
.org 0x28D6
    BEQ +7 ; song.c:125      BEQ L_18
.org 0x28D8
    LDI16 RP0,0x0000 ; song.c:127      LDI16 RP0,0
.org 0x28DC
    JMP 0x2AF6 ; song.c:128      JMP L_15
.org 0x28DF
    LDXI R0,[RP3+1] ; song.c:130      LDXI R0,[RP3+1]
.org 0x28E2
    LDI R1,0x00 ; song.c:131      LDI R1,0
.org 0x28E5
    OR R0,R1 ; song.c:132      OR R0,R1
.org 0x28E7
    BNE +3 ; song.c:133      BNE +3
.org 0x28E9
    JMP 0x29F6 ; song.c:134      JMP L_20
.org 0x28EC
    LDXI R0,[RP3+0] ; song.c:135      LDXI R0,[RP3+0]
.org 0x28EF
    LDI R1,0x00 ; song.c:136      LDI R1,0
.org 0x28F2
    LDI16 RP1,0x0075 ; song.c:137      LDI16 RP1,0x0075
.org 0x28F6
    CMP16 RP0,RP1 ; song.c:138      CMP16 RP0,RP1
.org 0x28F8
    BNE +19 ; song.c:139      BNE L_25
.org 0x28FA
    LD R0,[0x80FA] ; song.c:141      LD R0,[c_6F726465725F706F73]
.org 0x28FE
    LDI R1,0x00 ; song.c:142      LDI R1,0
.org 0x2901
    OR R0,R1 ; song.c:143      OR R0,R1
.org 0x2903
    LDI16 RP0,0x0000 ; song.c:144      LDI16 RP0,0
.org 0x2907
    BEQ +2 ; song.c:145      BEQ +2
.org 0x2909
    INC16 RP0 ; song.c:146      INC16 RP0
.org 0x290B
    JR +4 ; song.c:147      JR L_26
.org 0x290D
    LDI16 RP0,0x0000 ; song.c:149      LDI16 RP0,0
.org 0x2911
    OR R0,R1 ; song.c:151      OR R0,R1
.org 0x2913
    BEQ +16 ; song.c:152      BEQ L_23
.org 0x2915
    LD R0,[0x80FA] ; song.c:154      LD R0,[c_6F726465725F706F73]
.org 0x2919
    LDI R1,0x00 ; song.c:155      LDI R1,0
.org 0x291C
    DEC16 RP0 ; song.c:156      DEC16 RP0
.org 0x291E
    LDI R1,0x00 ; song.c:157      LDI R1,0
.org 0x2921
    ST [0x80FA],R0 ; song.c:158      ST [c_6F726465725F706F73+0],R0
.org 0x2925
    LDXI R0,[RP3+0] ; song.c:160      LDXI R0,[RP3+0]
.org 0x2928
    LDI R1,0x00 ; song.c:161      LDI R1,0
.org 0x292B
    LDI16 RP1,0x0072 ; song.c:162      LDI16 RP1,0x0072
.org 0x292F
    CMP16 RP0,RP1 ; song.c:163      CMP16 RP0,RP1
.org 0x2931
    BNE +40 ; song.c:164      BNE L_29
.org 0x2933
    LD R0,[0x80FA] ; song.c:166      LD R0,[c_6F726465725F706F73]
.org 0x2937
    LDI R1,0x00 ; song.c:167      LDI R1,0
.org 0x293A
    INC16 RP0 ; song.c:168      INC16 RP0
.org 0x293C
    LD R2,[0x80F9] ; song.c:169      LD R2,[c_6F726465725F636F756E74]
.org 0x2940
    LDI R3,0x00 ; song.c:170      LDI R3,0
.org 0x2943
    CMP16 RP0,RP1 ; song.c:171      CMP16 RP0,RP1
.org 0x2945
    LDI16 RP0,0x0001 ; song.c:172      LDI16 RP0,1
.org 0x2949
    BLT +4 ; song.c:173      BLT +4
.org 0x294B
    LDI16 RP0,0x0000 ; song.c:174      LDI16 RP0,0
.org 0x294F
    OR R0,R1 ; song.c:175      OR R0,R1
.org 0x2951
    LDI16 RP0,0x0000 ; song.c:176      LDI16 RP0,0
.org 0x2955
    BEQ +2 ; song.c:177      BEQ +2
.org 0x2957
    INC16 RP0 ; song.c:178      INC16 RP0
.org 0x2959
    JR +4 ; song.c:179      JR L_30
.org 0x295B
    LDI16 RP0,0x0000 ; song.c:181      LDI16 RP0,0
.org 0x295F
    OR R0,R1 ; song.c:183      OR R0,R1
.org 0x2961
    BEQ +16 ; song.c:184      BEQ L_27
.org 0x2963
    LD R0,[0x80FA] ; song.c:186      LD R0,[c_6F726465725F706F73]
.org 0x2967
    LDI R1,0x00 ; song.c:187      LDI R1,0
.org 0x296A
    INC16 RP0 ; song.c:188      INC16 RP0
.org 0x296C
    LDI R1,0x00 ; song.c:189      LDI R1,0
.org 0x296F
    ST [0x80FA],R0 ; song.c:190      ST [c_6F726465725F706F73+0],R0
.org 0x2973
    LDXI R0,[RP3+0] ; song.c:192      LDXI R0,[RP3+0]
.org 0x2976
    LDI R1,0x00 ; song.c:193      LDI R1,0
.org 0x2979
    LDI16 RP1,0x006B ; song.c:194      LDI16 RP1,0x006B
.org 0x297D
    CMP16 RP0,RP1 ; song.c:195      CMP16 RP0,RP1
.org 0x297F
    BNE +52 ; song.c:196      BNE L_31
.org 0x2981
    LDI16 RP0,0x80B9 ; song.c:198      LDI16 RP0,c_6F72646572
.org 0x2985
    LD R2,[0x80FA] ; song.c:199      LD R2,[c_6F726465725F706F73]
.org 0x2989
    LDI R3,0x00 ; song.c:200      LDI R3,0
.org 0x298C
    ADD16 RP0,RP1 ; song.c:201      ADD16 RP0,RP1
.org 0x298E
    PUSH16 RP0 ; song.c:202      PUSH16 RP0
.org 0x2990
    LDI16 RP0,0x80B9 ; song.c:203      LDI16 RP0,c_6F72646572
.org 0x2994
    LD R2,[0x80FA] ; song.c:204      LD R2,[c_6F726465725F706F73]
.org 0x2998
    LDI R3,0x00 ; song.c:205      LDI R3,0
.org 0x299B
    ADD16 RP0,RP1 ; song.c:206      ADD16 RP0,RP1
.org 0x299D
    LDX R0,[RP0] ; song.c:207      LDX R0,[RP0]
.org 0x299F
    LDI R1,0x00 ; song.c:208      LDI R1,0
.org 0x29A2
    LDI16 RP1,0x0007 ; song.c:209      LDI16 RP1,0x0007
.org 0x29A6
    ADD16 RP0,RP1 ; song.c:210      ADD16 RP0,RP1
.org 0x29A8
    ANDI R0,0x07 ; song.c:211      ANDI R0,7
.org 0x29AB
    LDI R1,0x00 ; song.c:212      LDI R1,0
.org 0x29AE
    LDI R1,0x00 ; song.c:213      LDI R1,0
.org 0x29B1
    POP16 RP1 ; song.c:214      POP16 RP1
.org 0x29B3
    STX [RP1],R0 ; song.c:215      STX [RP1],R0
.org 0x29B5
    LDXI R0,[RP3+0] ; song.c:217      LDXI R0,[RP3+0]
.org 0x29B8
    LDI R1,0x00 ; song.c:218      LDI R1,0
.org 0x29BB
    LDI16 RP1,0x0074 ; song.c:219      LDI16 RP1,0x0074
.org 0x29BF
    CMP16 RP0,RP1 ; song.c:220      CMP16 RP0,RP1
.org 0x29C1
    BNE +48 ; song.c:221      BNE L_33
.org 0x29C3
    LDI16 RP0,0x80B9 ; song.c:223      LDI16 RP0,c_6F72646572
.org 0x29C7
    LD R2,[0x80FA] ; song.c:224      LD R2,[c_6F726465725F706F73]
.org 0x29CB
    LDI R3,0x00 ; song.c:225      LDI R3,0
.org 0x29CE
    ADD16 RP0,RP1 ; song.c:226      ADD16 RP0,RP1
.org 0x29D0
    PUSH16 RP0 ; song.c:227      PUSH16 RP0
.org 0x29D2
    LDI16 RP0,0x80B9 ; song.c:228      LDI16 RP0,c_6F72646572
.org 0x29D6
    LD R2,[0x80FA] ; song.c:229      LD R2,[c_6F726465725F706F73]
.org 0x29DA
    LDI R3,0x00 ; song.c:230      LDI R3,0
.org 0x29DD
    ADD16 RP0,RP1 ; song.c:231      ADD16 RP0,RP1
.org 0x29DF
    LDX R0,[RP0] ; song.c:232      LDX R0,[RP0]
.org 0x29E1
    LDI R1,0x00 ; song.c:233      LDI R1,0
.org 0x29E4
    INC16 RP0 ; song.c:234      INC16 RP0
.org 0x29E6
    ANDI R0,0x07 ; song.c:235      ANDI R0,7
.org 0x29E9
    LDI R1,0x00 ; song.c:236      LDI R1,0
.org 0x29EC
    LDI R1,0x00 ; song.c:237      LDI R1,0
.org 0x29EF
    POP16 RP1 ; song.c:238      POP16 RP1
.org 0x29F1
    STX [RP1],R0 ; song.c:239      STX [RP1],R0
.org 0x29F3
    JMP 0x2AF2 ; song.c:242      JMP L_21
.org 0x29F6
    LDXI R0,[RP3+0] ; song.c:244      LDXI R0,[RP3+0]
.org 0x29F9
    LDI R1,0x00 ; song.c:245      LDI R1,0
.org 0x29FC
    LDI16 RP1,0x000D ; song.c:246      LDI16 RP1,0x000D
.org 0x2A00
    CMP16 RP0,RP1 ; song.c:247      CMP16 RP0,RP1
.org 0x2A02
    BNE +85 ; song.c:248      BNE L_35
.org 0x2A04
    LD R0,[0x80F9] ; song.c:250      LD R0,[c_6F726465725F636F756E74]
.org 0x2A08
    LDI R1,0x00 ; song.c:251      LDI R1,0
.org 0x2A0B
    LDI16 RP1,0x0040 ; song.c:252      LDI16 RP1,0x0040
.org 0x2A0F
    CMP16 RP0,RP1 ; song.c:253      CMP16 RP0,RP1
.org 0x2A11
    BGE +67 ; song.c:254      BGE L_38
.org 0x2A13
    LDI16 RP0,0x80B9 ; song.c:256      LDI16 RP0,c_6F72646572
.org 0x2A17
    LD R2,[0x80F9] ; song.c:257      LD R2,[c_6F726465725F636F756E74]
.org 0x2A1B
    LDI R3,0x00 ; song.c:258      LDI R3,0
.org 0x2A1E
    ADD16 RP0,RP1 ; song.c:259      ADD16 RP0,RP1
.org 0x2A20
    PUSH16 RP0 ; song.c:260      PUSH16 RP0
.org 0x2A22
    LDI16 RP0,0x80B9 ; song.c:261      LDI16 RP0,c_6F72646572
.org 0x2A26
    LD R2,[0x80FA] ; song.c:262      LD R2,[c_6F726465725F706F73]
.org 0x2A2A
    LDI R3,0x00 ; song.c:263      LDI R3,0
.org 0x2A2D
    ADD16 RP0,RP1 ; song.c:264      ADD16 RP0,RP1
.org 0x2A2F
    LDX R0,[RP0] ; song.c:265      LDX R0,[RP0]
.org 0x2A31
    LDI R1,0x00 ; song.c:266      LDI R1,0
.org 0x2A34
    LDI R1,0x00 ; song.c:267      LDI R1,0
.org 0x2A37
    POP16 RP1 ; song.c:268      POP16 RP1
.org 0x2A39
    STX [RP1],R0 ; song.c:269      STX [RP1],R0
.org 0x2A3B
    LD R0,[0x80F9] ; song.c:270      LD R0,[c_6F726465725F636F756E74]
.org 0x2A3F
    LDI R1,0x00 ; song.c:271      LDI R1,0
.org 0x2A42
    MOV16 RP2,RP0 ; song.c:272      MOV16 RP2,RP0
.org 0x2A44
    INC16 RP0 ; song.c:273      INC16 RP0
.org 0x2A46
    LDI R1,0x00 ; song.c:274      LDI R1,0
.org 0x2A49
    ST [0x80F9],R0 ; song.c:275      ST [c_6F726465725F636F756E74+0],R0
.org 0x2A4D
    MOV16 RP0,RP2 ; song.c:276      MOV16 RP0,RP2
.org 0x2A4F
    LDI R1,0x00 ; song.c:277      LDI R1,0
.org 0x2A52
    ST [0x80FA],R0 ; song.c:278      ST [c_6F726465725F706F73+0],R0
.org 0x2A56
    JMP 0x2AF2 ; song.c:282      JMP L_36
.org 0x2A59
    LDXI R0,[RP3+0] ; song.c:284      LDXI R0,[RP3+0]
.org 0x2A5C
    LDI R1,0x00 ; song.c:285      LDI R1,0
.org 0x2A5F
    LDI16 RP1,0x0066 ; song.c:286      LDI16 RP1,0x0066
.org 0x2A63
    CMP16 RP0,RP1 ; song.c:287      CMP16 RP0,RP1
.org 0x2A65
    BNE +67 ; song.c:288      BNE L_41
.org 0x2A67
    LD R0,[0x80F9] ; song.c:290      LD R0,[c_6F726465725F636F756E74]
.org 0x2A6B
    LDI R1,0x00 ; song.c:291      LDI R1,0
.org 0x2A6E
    LDI16 RP1,0x0001 ; song.c:292      LDI16 RP1,0x0001
.org 0x2A72
    CMP16 RP0,RP1 ; song.c:293      CMP16 RP0,RP1
.org 0x2A74
    BLE +50 ; song.c:294      BLE L_44
.org 0x2A76
    LD R0,[0x80F9] ; song.c:296      LD R0,[c_6F726465725F636F756E74]
.org 0x2A7A
    LDI R1,0x00 ; song.c:297      LDI R1,0
.org 0x2A7D
    DEC16 RP0 ; song.c:298      DEC16 RP0
.org 0x2A7F
    LDI R1,0x00 ; song.c:299      LDI R1,0
.org 0x2A82
    ST [0x80F9],R0 ; song.c:300      ST [c_6F726465725F636F756E74+0],R0
.org 0x2A86
    LD R0,[0x80FA] ; song.c:301      LD R0,[c_6F726465725F706F73]
.org 0x2A8A
    LDI R1,0x00 ; song.c:302      LDI R1,0
.org 0x2A8D
    LD R2,[0x80F9] ; song.c:303      LD R2,[c_6F726465725F636F756E74]
.org 0x2A91
    LDI R3,0x00 ; song.c:304      LDI R3,0
.org 0x2A94
    CMP16 RP0,RP1 ; song.c:305      CMP16 RP0,RP1
.org 0x2A96
    BLT +16 ; song.c:306      BLT L_47
.org 0x2A98
    LD R0,[0x80F9] ; song.c:308      LD R0,[c_6F726465725F636F756E74]
.org 0x2A9C
    LDI R1,0x00 ; song.c:309      LDI R1,0
.org 0x2A9F
    DEC16 RP0 ; song.c:310      DEC16 RP0
.org 0x2AA1
    LDI R1,0x00 ; song.c:311      LDI R1,0
.org 0x2AA4
    ST [0x80FA],R0 ; song.c:312      ST [c_6F726465725F706F73+0],R0
.org 0x2AA8
    JR +72 ; song.c:317      JR L_42
.org 0x2AAA
    LDXI R0,[RP3+0] ; song.c:319      LDXI R0,[RP3+0]
.org 0x2AAD
    LDI R1,0x00 ; song.c:320      LDI R1,0
.org 0x2AB0
    LDI16 RP1,0x005A ; song.c:321      LDI16 RP1,0x005A
.org 0x2AB4
    CMP16 RP0,RP1 ; song.c:322      CMP16 RP0,RP1
.org 0x2AB6
    BNE +30 ; song.c:323      BNE L_49
.org 0x2AB8
    LDI16 RP0,0x80B9 ; song.c:325      LDI16 RP0,c_6F72646572
.org 0x2ABC
    LD R2,[0x80FA] ; song.c:326      LD R2,[c_6F726465725F706F73]
.org 0x2AC0
    LDI R3,0x00 ; song.c:327      LDI R3,0
.org 0x2AC3
    ADD16 RP0,RP1 ; song.c:328      ADD16 RP0,RP1
.org 0x2AC5
    LDX R0,[RP0] ; song.c:329      LDX R0,[RP0]
.org 0x2AC7
    LDI R1,0x00 ; song.c:330      LDI R1,0
.org 0x2ACA
    LDI R1,0x00 ; song.c:331      LDI R1,0
.org 0x2ACD
    PUSH16 RP0 ; song.c:332      PUSH16 RP0
.org 0x2ACF
    CALL 0x2D61 ; song.c:333      CALL c_736F6E675F73656C656374
.org 0x2AD2
    ADJSP +2 ; song.c:334      ADJSP +2
.org 0x2AD4
    JR +28 ; song.c:335      JR L_50
.org 0x2AD6
    LDXI R0,[RP3+0] ; song.c:337      LDXI R0,[RP3+0]
.org 0x2AD9
    LDI R1,0x00 ; song.c:338      LDI R1,0
.org 0x2ADC
    LDI16 RP1,0x0029 ; song.c:339      LDI16 RP1,0x0029
.org 0x2AE0
    CMP16 RP0,RP1 ; song.c:340      CMP16 RP0,RP1
.org 0x2AE2
    BNE +14 ; song.c:341      BNE L_51
.org 0x2AE4
    LDI16 RP0,0x0001 ; song.c:343      LDI16 RP0,0x0001
.org 0x2AE8
    LDI R1,0x00 ; song.c:344      LDI R1,0
.org 0x2AEB
    ST [0x80FD],R0 ; song.c:345      ST [c_736F6E675F6D6F6465+0],R0
.org 0x2AEF
    CALL 0x27A0 ; song.c:346      CALL c_73657175656E6365725F746F67676C65
.org 0x2AF2
    LDI16 RP0,0x0000 ; song.c:354      LDI16 RP0,0
.org 0x2AF6
    LDI16 RP1,0x0008 ; song.c:356      LDI16 RP1,8
.org 0x2AFA
    ADD16 RP3,RP1 ; song.c:357      ADD16 RP3,RP1
.org 0x2AFC
    RET ; song.c:358      RET
.org 0x2AFD
    LDI16 RP1,0x000E ; song.c:362      LDI16 RP1,14
.org 0x2B01
    SUB16 RP3,RP1 ; song.c:363      SUB16 RP3,RP1
.org 0x2B03
    LDI16 RP1,0xA000 ; song.c:364      LDI16 RP1,0xA000
.org 0x2B07
    CMP16 RP3,RP1 ; song.c:365      CMP16 RP3,RP1
.org 0x2B09
    BHS +3 ; song.c:366      BHS +3
.org 0x2B0B
    JMP 0x2D93 ; song.c:367      JMP __frame_fault
.org 0x2B0E
    LD R0,[0x80FA] ; song.c:371      LD R0,[c_6F726465725F706F73]
.org 0x2B12
    LDI R1,0x00 ; song.c:372      LDI R1,0
.org 0x2B15
    ANDI R0,0x0F ; song.c:373      ANDI R0,15
.org 0x2B18
    LDI R1,0x00 ; song.c:374      LDI R1,0
.org 0x2B1B
    LDI R1,0x00 ; song.c:375      LDI R1,0
.org 0x2B1E
    STXI [RP3+1],R0 ; song.c:376      STXI [RP3+1],R0
.org 0x2B21
    LD R0,[0x80FA] ; song.c:378      LD R0,[c_6F726465725F706F73]
.org 0x2B25
    LDI R1,0x00 ; song.c:379      LDI R1,0
.org 0x2B28
    LDXI R2,[RP3+1] ; song.c:380      LDXI R2,[RP3+1]
.org 0x2B2B
    LDI R3,0x00 ; song.c:381      LDI R3,0
.org 0x2B2E
    SUB16 RP0,RP1 ; song.c:382      SUB16 RP0,RP1
.org 0x2B30
    LDI R1,0x00 ; song.c:383      LDI R1,0
.org 0x2B33
    STXI [RP3+1],R0 ; song.c:384      STXI [RP3+1],R0
.org 0x2B36
    LDI16 RP0,0x0001 ; song.c:385      LDI16 RP0,0x0001
.org 0x2B3A
    LDI R1,0x00 ; song.c:386      LDI R1,0
.org 0x2B3D
    PUSH16 RP0 ; song.c:387      PUSH16 RP0
.org 0x2B3F
    LDI16 RP0,0x0000 ; song.c:388      LDI16 RP0,0x0000
.org 0x2B43
    LDI R1,0x00 ; song.c:389      LDI R1,0
.org 0x2B46
    PUSH16 RP0 ; song.c:390      PUSH16 RP0
.org 0x2B48
    LDI16 RP0,0x2D96 ; song.c:391      LDI16 RP0,str_0
.org 0x2B4C
    PUSH16 RP0 ; song.c:392      PUSH16 RP0
.org 0x2B4E
    CALL 0x45E1 ; song.c:393      CALL c_746578745F6174
.org 0x2B51
    ADJSP +6 ; song.c:394      ADJSP +6
.org 0x2B53
    LDI16 RP0,0x0001 ; song.c:395      LDI16 RP0,0x0001
.org 0x2B57
    LDI R1,0x00 ; song.c:396      LDI R1,0
.org 0x2B5A
    PUSH16 RP0 ; song.c:397      PUSH16 RP0
.org 0x2B5C
    LDI16 RP0,0x0002 ; song.c:398      LDI16 RP0,0x0002
.org 0x2B60
    LDI R1,0x00 ; song.c:399      LDI R1,0
.org 0x2B63
    PUSH16 RP0 ; song.c:400      PUSH16 RP0
.org 0x2B65
    LDI16 RP0,0x2DB5 ; song.c:401      LDI16 RP0,str_1
.org 0x2B69
    PUSH16 RP0 ; song.c:402      PUSH16 RP0
.org 0x2B6B
    CALL 0x45E1 ; song.c:403      CALL c_746578745F6174
.org 0x2B6E
    ADJSP +6 ; song.c:404      ADJSP +6
.org 0x2B70
    LDI16 RP0,0x001E ; song.c:405      LDI16 RP0,0x001E
.org 0x2B74
    LDI R1,0x00 ; song.c:406      LDI R1,0
.org 0x2B77
    PUSH16 RP0 ; song.c:407      PUSH16 RP0
.org 0x2B79
    LDI16 RP0,0x0002 ; song.c:408      LDI16 RP0,0x0002
.org 0x2B7D
    LDI R1,0x00 ; song.c:409      LDI R1,0
.org 0x2B80
    PUSH16 RP0 ; song.c:410      PUSH16 RP0
.org 0x2B82
    LD R0,[0x80F9] ; song.c:411      LD R0,[c_6F726465725F636F756E74]
.org 0x2B86
    LDI R1,0x00 ; song.c:412      LDI R1,0
.org 0x2B89
    LDI R1,0x00 ; song.c:413      LDI R1,0
.org 0x2B8C
    PUSH16 RP0 ; song.c:414      PUSH16 RP0
.org 0x2B8E
    CALL 0x4030 ; song.c:415      CALL c_646967697473
.org 0x2B91
    ADJSP +6 ; song.c:416      ADJSP +6
.org 0x2B93
    LDI16 RP0,0x0000 ; song.c:417      LDI16 RP0,0x0000
.org 0x2B97
    LDI R1,0x00 ; song.c:418      LDI R1,0
.org 0x2B9A
    PUSH16 RP0 ; song.c:419      PUSH16 RP0
.org 0x2B9C
    LDI16 RP0,0x0003 ; song.c:420      LDI16 RP0,0x0003
.org 0x2BA0
    LDI R1,0x00 ; song.c:421      LDI R1,0
.org 0x2BA3
    PUSH16 RP0 ; song.c:422      PUSH16 RP0
.org 0x2BA5
    LDI16 RP0,0x0028 ; song.c:423      LDI16 RP0,0x0028
.org 0x2BA9
    LDI R1,0x00 ; song.c:424      LDI R1,0
.org 0x2BAC
    PUSH16 RP0 ; song.c:425      PUSH16 RP0
.org 0x2BAE
    LDI16 RP0,0x0014 ; song.c:426      LDI16 RP0,0x0014
.org 0x2BB2
    LDI R1,0x00 ; song.c:427      LDI R1,0
.org 0x2BB5
    PUSH16 RP0 ; song.c:428      PUSH16 RP0
.org 0x2BB7
    CALL 0x4760 ; song.c:429      CALL c_70616E656C
.org 0x2BBA
    ADJSP +8 ; song.c:430      ADJSP +8
.org 0x2BBC
    LDI16 RP0,0x0000 ; song.c:431      LDI16 RP0,0x0000
.org 0x2BC0
    LDI R1,0x00 ; song.c:432      LDI R1,0
.org 0x2BC3
    STXI [RP3+0],R0 ; song.c:433      STXI [RP3+0],R0
.org 0x2BC6
    JMP 0x2CD1 ; song.c:434      JMP L_63
.org 0x2BC9
    LDI16 RP0,0x0002 ; song.c:436      LDI16 RP0,0x0002
.org 0x2BCD
    LDI R1,0x00 ; song.c:437      LDI R1,0
.org 0x2BD0
    PUSH16 RP0 ; song.c:438      PUSH16 RP0
.org 0x2BD2
    LDI16 RP0,0x0005 ; song.c:439      LDI16 RP0,0x0005
.org 0x2BD6
    LDXI R2,[RP3+0] ; song.c:440      LDXI R2,[RP3+0]
.org 0x2BD9
    LDI R3,0x00 ; song.c:441      LDI R3,0
.org 0x2BDC
    ADD16 RP0,RP1 ; song.c:442      ADD16 RP0,RP1
.org 0x2BDE
    LDI R1,0x00 ; song.c:443      LDI R1,0
.org 0x2BE1
    PUSH16 RP0 ; song.c:444      PUSH16 RP0
.org 0x2BE3
    LDI16 RP0,0x2DD2 ; song.c:445      LDI16 RP0,str_2
.org 0x2BE7
    PUSH16 RP0 ; song.c:446      PUSH16 RP0
.org 0x2BE9
    CALL 0x45E1 ; song.c:447      CALL c_746578745F6174
.org 0x2BEC
    ADJSP +6 ; song.c:448      ADJSP +6
.org 0x2BEE
    LDI16 RP0,0x0001 ; song.c:449      LDI16 RP0,0x0001
.org 0x2BF2
    LDI R1,0x00 ; song.c:450      LDI R1,0
.org 0x2BF5
    PUSH16 RP0 ; song.c:451      PUSH16 RP0
.org 0x2BF7
    LDI16 RP0,0x0005 ; song.c:452      LDI16 RP0,0x0005
.org 0x2BFB
    LDXI R2,[RP3+0] ; song.c:453      LDXI R2,[RP3+0]
.org 0x2BFE
    LDI R3,0x00 ; song.c:454      LDI R3,0
.org 0x2C01
    ADD16 RP0,RP1 ; song.c:455      ADD16 RP0,RP1
.org 0x2C03
    LDI R1,0x00 ; song.c:456      LDI R1,0
.org 0x2C06
    PUSH16 RP0 ; song.c:457      PUSH16 RP0
.org 0x2C08
    LDXI R0,[RP3+1] ; song.c:458      LDXI R0,[RP3+1]
.org 0x2C0B
    LDI R1,0x00 ; song.c:459      LDI R1,0
.org 0x2C0E
    LDXI R2,[RP3+0] ; song.c:460      LDXI R2,[RP3+0]
.org 0x2C11
    LDI R3,0x00 ; song.c:461      LDI R3,0
.org 0x2C14
    ADD16 RP0,RP1 ; song.c:462      ADD16 RP0,RP1
.org 0x2C16
    LD R2,[0x80FA] ; song.c:463      LD R2,[c_6F726465725F706F73]
.org 0x2C1A
    LDI R3,0x00 ; song.c:464      LDI R3,0
.org 0x2C1D
    CMP16 RP0,RP1 ; song.c:465      CMP16 RP0,RP1
.org 0x2C1F
    BNE +6 ; song.c:466      BNE L_65
.org 0x2C21
    LDI16 RP0,0x0009 ; song.c:468      LDI16 RP0,0x0009
.org 0x2C25
    JR +4 ; song.c:469      JR L_66
.org 0x2C27
    LDI16 RP0,0x0000 ; song.c:471      LDI16 RP0,0x0000
.org 0x2C2B
    LDI R1,0x00 ; song.c:473      LDI R1,0
.org 0x2C2E
    PUSH16 RP0 ; song.c:474      PUSH16 RP0
.org 0x2C30
    CALL 0x468B ; song.c:475      CALL c_707574
.org 0x2C33
    ADJSP +6 ; song.c:476      ADJSP +6
.org 0x2C35
    LDXI R0,[RP3+1] ; song.c:477      LDXI R0,[RP3+1]
.org 0x2C38
    LDI R1,0x00 ; song.c:478      LDI R1,0
.org 0x2C3B
    LDXI R2,[RP3+0] ; song.c:479      LDXI R2,[RP3+0]
.org 0x2C3E
    LDI R3,0x00 ; song.c:480      LDI R3,0
.org 0x2C41
    ADD16 RP0,RP1 ; song.c:481      ADD16 RP0,RP1
.org 0x2C43
    LD R2,[0x80F9] ; song.c:482      LD R2,[c_6F726465725F636F756E74]
.org 0x2C47
    LDI R3,0x00 ; song.c:483      LDI R3,0
.org 0x2C4A
    CMP16 RP0,RP1 ; song.c:484      CMP16 RP0,RP1
.org 0x2C4C
    BGE +117 ; song.c:485      BGE L_67
.org 0x2C4E
    LDI16 RP0,0x0002 ; song.c:487      LDI16 RP0,0x0002
.org 0x2C52
    LDI R1,0x00 ; song.c:488      LDI R1,0
.org 0x2C55
    PUSH16 RP0 ; song.c:489      PUSH16 RP0
.org 0x2C57
    LDI16 RP0,0x0005 ; song.c:490      LDI16 RP0,0x0005
.org 0x2C5B
    LDXI R2,[RP3+0] ; song.c:491      LDXI R2,[RP3+0]
.org 0x2C5E
    LDI R3,0x00 ; song.c:492      LDI R3,0
.org 0x2C61
    ADD16 RP0,RP1 ; song.c:493      ADD16 RP0,RP1
.org 0x2C63
    LDI R1,0x00 ; song.c:494      LDI R1,0
.org 0x2C66
    PUSH16 RP0 ; song.c:495      PUSH16 RP0
.org 0x2C68
    LDXI R0,[RP3+1] ; song.c:496      LDXI R0,[RP3+1]
.org 0x2C6B
    LDI R1,0x00 ; song.c:497      LDI R1,0
.org 0x2C6E
    LDXI R2,[RP3+0] ; song.c:498      LDXI R2,[RP3+0]
.org 0x2C71
    LDI R3,0x00 ; song.c:499      LDI R3,0
.org 0x2C74
    ADD16 RP0,RP1 ; song.c:500      ADD16 RP0,RP1
.org 0x2C76
    LDI R1,0x00 ; song.c:501      LDI R1,0
.org 0x2C79
    PUSH16 RP0 ; song.c:502      PUSH16 RP0
.org 0x2C7B
    CALL 0x4030 ; song.c:503      CALL c_646967697473
.org 0x2C7E
    ADJSP +6 ; song.c:504      ADJSP +6
.org 0x2C80
    LDI16 RP0,0x000A ; song.c:505      LDI16 RP0,0x000A
.org 0x2C84
    LDI R1,0x00 ; song.c:506      LDI R1,0
.org 0x2C87
    PUSH16 RP0 ; song.c:507      PUSH16 RP0
.org 0x2C89
    LDI16 RP0,0x0005 ; song.c:508      LDI16 RP0,0x0005
.org 0x2C8D
    LDXI R2,[RP3+0] ; song.c:509      LDXI R2,[RP3+0]
.org 0x2C90
    LDI R3,0x00 ; song.c:510      LDI R3,0
.org 0x2C93
    ADD16 RP0,RP1 ; song.c:511      ADD16 RP0,RP1
.org 0x2C95
    LDI R1,0x00 ; song.c:512      LDI R1,0
.org 0x2C98
    PUSH16 RP0 ; song.c:513      PUSH16 RP0
.org 0x2C9A
    LDI16 RP0,0x80B9 ; song.c:514      LDI16 RP0,c_6F72646572
.org 0x2C9E
    PUSH16 RP0 ; song.c:515      PUSH16 RP0
.org 0x2CA0
    LDXI R0,[RP3+1] ; song.c:516      LDXI R0,[RP3+1]
.org 0x2CA3
    LDI R1,0x00 ; song.c:517      LDI R1,0
.org 0x2CA6
    LDXI R2,[RP3+0] ; song.c:518      LDXI R2,[RP3+0]
.org 0x2CA9
    LDI R3,0x00 ; song.c:519      LDI R3,0
.org 0x2CAC
    ADD16 RP0,RP1 ; song.c:520      ADD16 RP0,RP1
.org 0x2CAE
    MOV16 RP1,RP0 ; song.c:521      MOV16 RP1,RP0
.org 0x2CB0
    POP16 RP0 ; song.c:522      POP16 RP0
.org 0x2CB2
    ADD16 RP0,RP1 ; song.c:523      ADD16 RP0,RP1
.org 0x2CB4
    LDX R0,[RP0] ; song.c:524      LDX R0,[RP0]
.org 0x2CB6
    LDI R1,0x00 ; song.c:525      LDI R1,0
.org 0x2CB9
    LDI R1,0x00 ; song.c:526      LDI R1,0
.org 0x2CBC
    PUSH16 RP0 ; song.c:527      PUSH16 RP0
.org 0x2CBE
    CALL 0x4030 ; song.c:528      CALL c_646967697473
.org 0x2CC1
    ADJSP +6 ; song.c:529      ADJSP +6
.org 0x2CC3
    LDXI R0,[RP3+0] ; song.c:534      LDXI R0,[RP3+0]
.org 0x2CC6
    LDI R1,0x00 ; song.c:535      LDI R1,0
.org 0x2CC9
    INC16 RP0 ; song.c:536      INC16 RP0
.org 0x2CCB
    LDI R1,0x00 ; song.c:537      LDI R1,0
.org 0x2CCE
    STXI [RP3+0],R0 ; song.c:538      STXI [RP3+0],R0
.org 0x2CD1
    LDXI R0,[RP3+0] ; song.c:540      LDXI R0,[RP3+0]
.org 0x2CD4
    LDI R1,0x00 ; song.c:541      LDI R1,0
.org 0x2CD7
    LDI16 RP1,0x0010 ; song.c:542      LDI16 RP1,0x0010
.org 0x2CDB
    CMP16 RP0,RP1 ; song.c:543      CMP16 RP0,RP1
.org 0x2CDD
    BGE +3 ; song.c:544      BGE +3
.org 0x2CDF
    JMP 0x2BC9 ; song.c:545      JMP L_60
.org 0x2CE2
    LDI16 RP0,0x0001 ; song.c:548      LDI16 RP0,0x0001
.org 0x2CE6
    LDI R1,0x00 ; song.c:549      LDI R1,0
.org 0x2CE9
    PUSH16 RP0 ; song.c:550      PUSH16 RP0
.org 0x2CEB
    LDI16 RP0,0x0018 ; song.c:551      LDI16 RP0,0x0018
.org 0x2CEF
    LDI R1,0x00 ; song.c:552      LDI R1,0
.org 0x2CF2
    PUSH16 RP0 ; song.c:553      PUSH16 RP0
.org 0x2CF4
    LDI16 RP0,0x2DE0 ; song.c:554      LDI16 RP0,str_3
.org 0x2CF8
    PUSH16 RP0 ; song.c:555      PUSH16 RP0
.org 0x2CFA
    CALL 0x45E1 ; song.c:556      CALL c_746578745F6174
.org 0x2CFD
    ADJSP +6 ; song.c:557      ADJSP +6
.org 0x2CFF
    LDI16 RP0,0x0001 ; song.c:558      LDI16 RP0,0x0001
.org 0x2D03
    LDI R1,0x00 ; song.c:559      LDI R1,0
.org 0x2D06
    PUSH16 RP0 ; song.c:560      PUSH16 RP0
.org 0x2D08
    LDI16 RP0,0x0019 ; song.c:561      LDI16 RP0,0x0019
.org 0x2D0C
    LDI R1,0x00 ; song.c:562      LDI R1,0
.org 0x2D0F
    PUSH16 RP0 ; song.c:563      PUSH16 RP0
.org 0x2D11
    LDI16 RP0,0x2E02 ; song.c:564      LDI16 RP0,str_4
.org 0x2D15
    PUSH16 RP0 ; song.c:565      PUSH16 RP0
.org 0x2D17
    CALL 0x45E1 ; song.c:566      CALL c_746578745F6174
.org 0x2D1A
    ADJSP +6 ; song.c:567      ADJSP +6
.org 0x2D1C
    LDI16 RP0,0x0001 ; song.c:568      LDI16 RP0,0x0001
.org 0x2D20
    LDI R1,0x00 ; song.c:569      LDI R1,0
.org 0x2D23
    PUSH16 RP0 ; song.c:570      PUSH16 RP0
.org 0x2D25
    LDI16 RP0,0x001A ; song.c:571      LDI16 RP0,0x001A
.org 0x2D29
    LDI R1,0x00 ; song.c:572      LDI R1,0
.org 0x2D2C
    PUSH16 RP0 ; song.c:573      PUSH16 RP0
.org 0x2D2E
    LDI16 RP0,0x2E22 ; song.c:574      LDI16 RP0,str_5
.org 0x2D32
    PUSH16 RP0 ; song.c:575      PUSH16 RP0
.org 0x2D34
    CALL 0x45E1 ; song.c:576      CALL c_746578745F6174
.org 0x2D37
    ADJSP +6 ; song.c:577      ADJSP +6
.org 0x2D39
    LDI16 RP0,0x0001 ; song.c:578      LDI16 RP0,0x0001
.org 0x2D3D
    LDI R1,0x00 ; song.c:579      LDI R1,0
.org 0x2D40
    PUSH16 RP0 ; song.c:580      PUSH16 RP0
.org 0x2D42
    LDI16 RP0,0x001B ; song.c:581      LDI16 RP0,0x001B
.org 0x2D46
    LDI R1,0x00 ; song.c:582      LDI R1,0
.org 0x2D49
    PUSH16 RP0 ; song.c:583      PUSH16 RP0
.org 0x2D4B
    LDI16 RP0,0x2E43 ; song.c:584      LDI16 RP0,str_6
.org 0x2D4F
    PUSH16 RP0 ; song.c:585      PUSH16 RP0
.org 0x2D51
    CALL 0x45E1 ; song.c:586      CALL c_746578745F6174
.org 0x2D54
    ADJSP +6 ; song.c:587      ADJSP +6
.org 0x2D56
    LDI16 RP0,0x0000 ; song.c:589      LDI16 RP0,0
.org 0x2D5A
    LDI16 RP1,0x000E ; song.c:591      LDI16 RP1,14
.org 0x2D5E
    ADD16 RP3,RP1 ; song.c:592      ADD16 RP3,RP1
.org 0x2D60
    RET ; song.c:593      RET
.org 0x2D61
    LDI16 RP1,0x0008 ; song.c:597      LDI16 RP1,8
.org 0x2D65
    SUB16 RP3,RP1 ; song.c:598      SUB16 RP3,RP1
.org 0x2D67
    LDI16 RP1,0xA000 ; song.c:599      LDI16 RP1,0xA000
.org 0x2D6B
    CMP16 RP3,RP1 ; song.c:600      CMP16 RP3,RP1
.org 0x2D6D
    BLO +36 ; song.c:601      BLO __frame_fault
.org 0x2D6F
    LDS16 RP0,[SP+2] ; song.c:603      LDS16 RP0,[SP+2]
.org 0x2D72
    STXI [RP3+0],R0 ; song.c:604      STXI [RP3+0],R0
.org 0x2D75
    LDXI R0,[RP3+0] ; song.c:607      LDXI R0,[RP3+0]
.org 0x2D78
    LDI R1,0x00 ; song.c:608      LDI R1,0
.org 0x2D7B
    ANDI R0,0x07 ; song.c:609      ANDI R0,7
.org 0x2D7E
    LDI R1,0x00 ; song.c:610      LDI R1,0
.org 0x2D81
    LDI R1,0x00 ; song.c:611      LDI R1,0
.org 0x2D84
    ST [0x80FB],R0 ; song.c:612      ST [c_656469745F7061747465726E+0],R0
.org 0x2D88
    LDI16 RP0,0x0000 ; song.c:614      LDI16 RP0,0
.org 0x2D8C
    LDI16 RP1,0x0008 ; song.c:616      LDI16 RP1,8
.org 0x2D90
    ADD16 RP3,RP1 ; song.c:617      ADD16 RP3,RP1
.org 0x2D92
    RET ; song.c:618      RET
.org 0x2D93
    HALT ; song.c:620      HALT
.org 0x2D94
    JR -3 ; song.c:621      JR __frame_fault
.org 0x2D96
    .byte 0x41,0x48,0x4E,0x20,0x54,0x52,0x41,0x43,0x4B,0x45,0x52,0x20,0x56,0x30,0x33,0x31
.org 0x2DA6
    .byte 0x20,0x53,0x4F,0x4E,0x47,0x20,0x41,0x52,0x52,0x41,0x4E,0x47,0x45,0x52,0x00
.org 0x2DB5
    .byte 0x4F,0x52,0x44,0x45,0x52,0x20,0x20,0x20,0x50,0x41,0x54,0x54,0x45,0x52,0x4E,0x20
.org 0x2DC5
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x4C,0x45,0x4E,0x47,0x54,0x48,0x00
.org 0x2DD2
    .byte 0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x20,0x00
.org 0x2DE0
    .byte 0x55,0x50,0x20,0x44,0x4F,0x57,0x4E,0x20,0x4F,0x52,0x44,0x45,0x52,0x20,0x20,0x4C
.org 0x2DF0
    .byte 0x45,0x46,0x54,0x20,0x52,0x49,0x47,0x48,0x54,0x20,0x50,0x41,0x54,0x54,0x45,0x52
.org 0x2E00
    .byte 0x4E,0x00
.org 0x2E02
    .byte 0x54,0x41,0x42,0x20,0x41,0x50,0x50,0x45,0x4E,0x44,0x20,0x20,0x42,0x41,0x43,0x4B
.org 0x2E12
    .byte 0x53,0x50,0x41,0x43,0x45,0x20,0x54,0x52,0x49,0x4D,0x20,0x4C,0x41,0x53,0x54,0x00
.org 0x2E22
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x50,0x41,0x54
.org 0x2E32
    .byte 0x54,0x45,0x52,0x4E,0x20,0x20,0x53,0x50,0x41,0x43,0x45,0x20,0x50,0x4C,0x41,0x59
.org 0x2E42
    .byte 0x00
.org 0x2E43
    .byte 0x46,0x36,0x20,0x50,0x41,0x54,0x54,0x45,0x52,0x4E,0x20,0x20,0x46,0x38,0x20,0x53
.org 0x2E53
    .byte 0x54,0x4F,0x50,0x00
.org 0x2E57
    LDI16 RP0,0x80FF ; synth.c:14      LDI16 RP0,c_7468656D655F7069746368
.org 0x2E5B
    LDI16 RP1,0x3234 ; synth.c:15      LDI16 RP1,init_0
.org 0x2E5F
    LDI16 RP2,0x0096 ; synth.c:16      LDI16 RP2,150
.org 0x2E63
    PUSH16 RP3 ; synth.c:17      PUSH16 RP3
.org 0x2E65
    LDX R6,[RP1] ; synth.c:19      LDX R6,[RP1]
.org 0x2E67
    STX [RP0],R6 ; synth.c:20      STX [RP0],R6
.org 0x2E69
    INC16 RP0 ; synth.c:21      INC16 RP0
.org 0x2E6B
    INC16 RP1 ; synth.c:22      INC16 RP1
.org 0x2E6D
    DEC16 RP2 ; synth.c:23      DEC16 RP2
.org 0x2E6F
    BNE -12 ; synth.c:24      BNE L_1
.org 0x2E71
    POP16 RP3 ; synth.c:25      POP16 RP3
.org 0x2E73
    RET ; synth.c:26      RET
.org 0x2E74
    LDI16 RP1,0x0010 ; synth.c:30      LDI16 RP1,16
.org 0x2E78
    SUB16 RP3,RP1 ; synth.c:31      SUB16 RP3,RP1
.org 0x2E7A
    LDI16 RP1,0xA000 ; synth.c:32      LDI16 RP1,0xA000
.org 0x2E7E
    CMP16 RP3,RP1 ; synth.c:33      CMP16 RP3,RP1
.org 0x2E80
    BHS +3 ; synth.c:34      BHS +3
.org 0x2E82
    JMP 0x3218 ; synth.c:35      JMP __frame_fault
.org 0x2E85
    LDI16 RP0,0xF200 ; synth.c:39      LDI16 RP0,0xF200
.org 0x2E89
    PUSH16 RP0 ; synth.c:40      PUSH16 RP0
.org 0x2E8B
    LDI16 RP0,0x0001 ; synth.c:41      LDI16 RP0,0x0001
.org 0x2E8F
    LDI R1,0x00 ; synth.c:42      LDI R1,0
.org 0x2E92
    POP16 RP1 ; synth.c:43      POP16 RP1
.org 0x2E94
    STX [RP1],R0 ; synth.c:44      STX [RP1],R0
.org 0x2E96
    LDI16 RP0,0xF201 ; synth.c:45      LDI16 RP0,0xF201
.org 0x2E9A
    PUSH16 RP0 ; synth.c:46      PUSH16 RP0
.org 0x2E9C
    LDI16 RP0,0x00B4 ; synth.c:47      LDI16 RP0,0x00B4
.org 0x2EA0
    LDI R1,0x00 ; synth.c:48      LDI R1,0
.org 0x2EA3
    POP16 RP1 ; synth.c:49      POP16 RP1
.org 0x2EA5
    STX [RP1],R0 ; synth.c:50      STX [RP1],R0
.org 0x2EA7
    LDI16 RP0,0x0000 ; synth.c:51      LDI16 RP0,0x0000
.org 0x2EAB
    LDI R1,0x00 ; synth.c:52      LDI R1,0
.org 0x2EAE
    STXI [RP3+0],R0 ; synth.c:53      STXI [RP3+0],R0
.org 0x2EB1
    JR +114 ; synth.c:54      JR L_10
.org 0x2EB3
    LDXI R0,[RP3+0] ; synth.c:56      LDXI R0,[RP3+0]
.org 0x2EB6
    LDI R1,0x00 ; synth.c:57      LDI R1,0
.org 0x2EB9
    LDI R1,0x00 ; synth.c:58      LDI R1,0
.org 0x2EBC
    PUSH16 RP0 ; synth.c:59      PUSH16 RP0
.org 0x2EBE
    LDI16 RP0,0x004B ; synth.c:60      LDI16 RP0,0x004B
.org 0x2EC2
    LDI R1,0x00 ; synth.c:61      LDI R1,0
.org 0x2EC5
    PUSH16 RP0 ; synth.c:62      PUSH16 RP0
.org 0x2EC7
    LDI16 RP0,0x0028 ; synth.c:63      LDI16 RP0,0x0028
.org 0x2ECB
    PUSH16 RP0 ; synth.c:64      PUSH16 RP0
.org 0x2ECD
    LDXI R0,[RP3+0] ; synth.c:65      LDXI R0,[RP3+0]
.org 0x2ED0
    LDI R1,0x00 ; synth.c:66      LDI R1,0
.org 0x2ED3
    LDI16 RP1,0x0019 ; synth.c:67      LDI16 RP1,0x0019
.org 0x2ED7
    CALL 0x321B ; synth.c:68      CALL __mul
.org 0x2EDA
    MOV16 RP1,RP0 ; synth.c:69      MOV16 RP1,RP0
.org 0x2EDC
    POP16 RP0 ; synth.c:70      POP16 RP0
.org 0x2EDE
    ADD16 RP0,RP1 ; synth.c:71      ADD16 RP0,RP1
.org 0x2EE0
    LDI R1,0x00 ; synth.c:72      LDI R1,0
.org 0x2EE3
    LDI R1,0x00 ; synth.c:73      LDI R1,0
.org 0x2EE6
    PUSH16 RP0 ; synth.c:74      PUSH16 RP0
.org 0x2EE8
    LDI16 RP0,0x0010 ; synth.c:75      LDI16 RP0,0x0010
.org 0x2EEC
    LDI R1,0x00 ; synth.c:76      LDI R1,0
.org 0x2EEF
    PUSH16 RP0 ; synth.c:77      PUSH16 RP0
.org 0x2EF1
    LDI16 RP0,0x003C ; synth.c:78      LDI16 RP0,0x003C
.org 0x2EF5
    PUSH16 RP0 ; synth.c:79      PUSH16 RP0
.org 0x2EF7
    LDXI R0,[RP3+0] ; synth.c:80      LDXI R0,[RP3+0]
.org 0x2EFA
    LDI R1,0x00 ; synth.c:81      LDI R1,0
.org 0x2EFD
    LDI16 RP1,0x000A ; synth.c:82      LDI16 RP1,0x000A
.org 0x2F01
    CALL 0x321B ; synth.c:83      CALL __mul
.org 0x2F04
    MOV16 RP1,RP0 ; synth.c:84      MOV16 RP1,RP0
.org 0x2F06
    POP16 RP0 ; synth.c:85      POP16 RP0
.org 0x2F08
    ADD16 RP0,RP1 ; synth.c:86      ADD16 RP0,RP1
.org 0x2F0A
    LDI R1,0x00 ; synth.c:87      LDI R1,0
.org 0x2F0D
    LDI R1,0x00 ; synth.c:88      LDI R1,0
.org 0x2F10
    PUSH16 RP0 ; synth.c:89      PUSH16 RP0
.org 0x2F12
    CALL 0x30C4 ; synth.c:90      CALL c_766F696365
.org 0x2F15
    ADJSP +10 ; synth.c:91      ADJSP +10
.org 0x2F17
    LDXI R0,[RP3+0] ; synth.c:93      LDXI R0,[RP3+0]
.org 0x2F1A
    LDI R1,0x00 ; synth.c:94      LDI R1,0
.org 0x2F1D
    INC16 RP0 ; synth.c:95      INC16 RP0
.org 0x2F1F
    LDI R1,0x00 ; synth.c:96      LDI R1,0
.org 0x2F22
    STXI [RP3+0],R0 ; synth.c:97      STXI [RP3+0],R0
.org 0x2F25
    LDXI R0,[RP3+0] ; synth.c:99      LDXI R0,[RP3+0]
.org 0x2F28
    LDI R1,0x00 ; synth.c:100      LDI R1,0
.org 0x2F2B
    LDI16 RP1,0x0008 ; synth.c:101      LDI16 RP1,0x0008
.org 0x2F2F
    CMP16 RP0,RP1 ; synth.c:102      CMP16 RP0,RP1
.org 0x2F31
    BLT -128 ; synth.c:103      BLT L_7
.org 0x2F33
    CALL 0x3070 ; synth.c:107      CALL c_73696C656E6365
.org 0x2F36
    LDI16 RP0,0x0000 ; synth.c:109      LDI16 RP0,0
.org 0x2F3A
    LDI16 RP1,0x0010 ; synth.c:111      LDI16 RP1,16
.org 0x2F3E
    ADD16 RP3,RP1 ; synth.c:112      ADD16 RP3,RP1
.org 0x2F40
    RET ; synth.c:113      RET
.org 0x2F41
    LDI16 RP1,0x000A ; synth.c:117      LDI16 RP1,10
.org 0x2F45
    SUB16 RP3,RP1 ; synth.c:118      SUB16 RP3,RP1
.org 0x2F47
    LDI16 RP1,0xA000 ; synth.c:119      LDI16 RP1,0xA000
.org 0x2F4B
    CMP16 RP3,RP1 ; synth.c:120      CMP16 RP3,RP1
.org 0x2F4D
    BHS +3 ; synth.c:121      BHS +3
.org 0x2F4F
    JMP 0x3218 ; synth.c:122      JMP __frame_fault
.org 0x2F52
    LDS16 RP0,[SP+4] ; synth.c:123      LDS16 RP0,[SP+4]
.org 0x2F55
    STXI [RP3+0],R0 ; synth.c:124      STXI [RP3+0],R0
.org 0x2F58
    LDS16 RP0,[SP+2] ; synth.c:125      LDS16 RP0,[SP+2]
.org 0x2F5B
    STXI [RP3+1],R0 ; synth.c:126      STXI [RP3+1],R0
.org 0x2F5E
    LDXI R0,[RP3+1] ; synth.c:130      LDXI R0,[RP3+1]
.org 0x2F61
    LDI R1,0x00 ; synth.c:131      LDI R1,0
.org 0x2F64
    OR R0,R1 ; synth.c:132      OR R0,R1
.org 0x2F66
    LDI16 RP0,0x0000 ; synth.c:133      LDI16 RP0,0
.org 0x2F6A
    BNE +2 ; synth.c:134      BNE +2
.org 0x2F6C
    INC16 RP0 ; synth.c:135      INC16 RP0
.org 0x2F6E
    OR R0,R1 ; synth.c:136      OR R0,R1
.org 0x2F70
    BEQ +23 ; synth.c:137      BEQ L_15
.org 0x2F72
    LDXI R0,[RP3+0] ; synth.c:139      LDXI R0,[RP3+0]
.org 0x2F75
    LDI R1,0x00 ; synth.c:140      LDI R1,0
.org 0x2F78
    LDI R1,0x00 ; synth.c:141      LDI R1,0
.org 0x2F7B
    PUSH16 RP0 ; synth.c:142      PUSH16 RP0
.org 0x2F7D
    CALL 0x302A ; synth.c:143      CALL c_6B696C6C5F766F696365
.org 0x2F80
    ADJSP +2 ; synth.c:144      ADJSP +2
.org 0x2F82
    LDI16 RP0,0x0000 ; synth.c:145      LDI16 RP0,0
.org 0x2F86
    JMP 0x3023 ; synth.c:146      JMP L_11
.org 0x2F89
    LDXI R0,[RP3+1] ; synth.c:149      LDXI R0,[RP3+1]
.org 0x2F8C
    LDI R1,0x00 ; synth.c:150      LDI R1,0
.org 0x2F8F
    MOV16 RP1,RP0 ; synth.c:151      MOV16 RP1,RP0
.org 0x2F91
    ADD16 RP0,RP0 ; synth.c:152      ADD16 RP0,RP0
.org 0x2F93
    ADD16 RP0,RP1 ; synth.c:153      ADD16 RP0,RP1
.org 0x2F95
    STXI16 [RP3+2],RP0 ; synth.c:154      STXI16 [RP3+2],RP0
.org 0x2F98
    LDI16 RP0,0xF202 ; synth.c:155      LDI16 RP0,0xF202
.org 0x2F9C
    PUSH16 RP0 ; synth.c:156      PUSH16 RP0
.org 0x2F9E
    LDXI R0,[RP3+0] ; synth.c:157      LDXI R0,[RP3+0]
.org 0x2FA1
    LDI R1,0x00 ; synth.c:158      LDI R1,0
.org 0x2FA4
    LDI R1,0x00 ; synth.c:159      LDI R1,0
.org 0x2FA7
    POP16 RP1 ; synth.c:160      POP16 RP1
.org 0x2FA9
    STX [RP1],R0 ; synth.c:161      STX [RP1],R0
.org 0x2FAB
    LDI16 RP0,0xF210 ; synth.c:162      LDI16 RP0,0xF210
.org 0x2FAF
    PUSH16 RP0 ; synth.c:163      PUSH16 RP0
.org 0x2FB1
    LDI16 RP0,0x80FF ; synth.c:164      LDI16 RP0,c_7468656D655F7069746368
.org 0x2FB5
    LDXI16 RP1,[RP3+2] ; synth.c:165      LDXI16 RP1,[RP3+2]
.org 0x2FB8
    ADD16 RP0,RP1 ; synth.c:166      ADD16 RP0,RP1
.org 0x2FBA
    LDX R0,[RP0] ; synth.c:167      LDX R0,[RP0]
.org 0x2FBC
    LDI R1,0x00 ; synth.c:168      LDI R1,0
.org 0x2FBF
    LDI R1,0x00 ; synth.c:169      LDI R1,0
.org 0x2FC2
    POP16 RP1 ; synth.c:170      POP16 RP1
.org 0x2FC4
    STX [RP1],R0 ; synth.c:171      STX [RP1],R0
.org 0x2FC6
    LDI16 RP0,0xF211 ; synth.c:172      LDI16 RP0,0xF211
.org 0x2FCA
    PUSH16 RP0 ; synth.c:173      PUSH16 RP0
.org 0x2FCC
    LDI16 RP0,0x80FF ; synth.c:174      LDI16 RP0,c_7468656D655F7069746368
.org 0x2FD0
    PUSH16 RP0 ; synth.c:175      PUSH16 RP0
.org 0x2FD2
    LDXI16 RP0,[RP3+2] ; synth.c:176      LDXI16 RP0,[RP3+2]
.org 0x2FD5
    INC16 RP0 ; synth.c:177      INC16 RP0
.org 0x2FD7
    MOV16 RP1,RP0 ; synth.c:178      MOV16 RP1,RP0
.org 0x2FD9
    POP16 RP0 ; synth.c:179      POP16 RP0
.org 0x2FDB
    ADD16 RP0,RP1 ; synth.c:180      ADD16 RP0,RP1
.org 0x2FDD
    LDX R0,[RP0] ; synth.c:181      LDX R0,[RP0]
.org 0x2FDF
    LDI R1,0x00 ; synth.c:182      LDI R1,0
.org 0x2FE2
    LDI R1,0x00 ; synth.c:183      LDI R1,0
.org 0x2FE5
    POP16 RP1 ; synth.c:184      POP16 RP1
.org 0x2FE7
    STX [RP1],R0 ; synth.c:185      STX [RP1],R0
.org 0x2FE9
    LDI16 RP0,0xF212 ; synth.c:186      LDI16 RP0,0xF212
.org 0x2FED
    PUSH16 RP0 ; synth.c:187      PUSH16 RP0
.org 0x2FEF
    LDI16 RP0,0x80FF ; synth.c:188      LDI16 RP0,c_7468656D655F7069746368
.org 0x2FF3
    PUSH16 RP0 ; synth.c:189      PUSH16 RP0
.org 0x2FF5
    LDXI16 RP0,[RP3+2] ; synth.c:190      LDXI16 RP0,[RP3+2]
.org 0x2FF8
    INC16 RP0 ; synth.c:191      INC16 RP0
.org 0x2FFA
    INC16 RP0 ; synth.c:192      INC16 RP0
.org 0x2FFC
    MOV16 RP1,RP0 ; synth.c:193      MOV16 RP1,RP0
.org 0x2FFE
    POP16 RP0 ; synth.c:194      POP16 RP0
.org 0x3000
    ADD16 RP0,RP1 ; synth.c:195      ADD16 RP0,RP1
.org 0x3002
    LDX R0,[RP0] ; synth.c:196      LDX R0,[RP0]
.org 0x3004
    LDI R1,0x00 ; synth.c:197      LDI R1,0
.org 0x3007
    LDI R1,0x00 ; synth.c:198      LDI R1,0
.org 0x300A
    POP16 RP1 ; synth.c:199      POP16 RP1
.org 0x300C
    STX [RP1],R0 ; synth.c:200      STX [RP1],R0
.org 0x300E
    LDI16 RP0,0xF213 ; synth.c:201      LDI16 RP0,0xF213
.org 0x3012
    PUSH16 RP0 ; synth.c:202      PUSH16 RP0
.org 0x3014
    LDI16 RP0,0x0003 ; synth.c:203      LDI16 RP0,0x0003
.org 0x3018
    LDI R1,0x00 ; synth.c:204      LDI R1,0
.org 0x301B
    POP16 RP1 ; synth.c:205      POP16 RP1
.org 0x301D
    STX [RP1],R0 ; synth.c:206      STX [RP1],R0
.org 0x301F
    LDI16 RP0,0x0000 ; synth.c:208      LDI16 RP0,0
.org 0x3023
    LDI16 RP1,0x000A ; synth.c:210      LDI16 RP1,10
.org 0x3027
    ADD16 RP3,RP1 ; synth.c:211      ADD16 RP3,RP1
.org 0x3029
    RET ; synth.c:212      RET
.org 0x302A
    LDI16 RP1,0x0008 ; synth.c:216      LDI16 RP1,8
.org 0x302E
    SUB16 RP3,RP1 ; synth.c:217      SUB16 RP3,RP1
.org 0x3030
    LDI16 RP1,0xA000 ; synth.c:218      LDI16 RP1,0xA000
.org 0x3034
    CMP16 RP3,RP1 ; synth.c:219      CMP16 RP3,RP1
.org 0x3036
    BHS +3 ; synth.c:220      BHS +3
.org 0x3038
    JMP 0x3218 ; synth.c:221      JMP __frame_fault
.org 0x303B
    LDS16 RP0,[SP+2] ; synth.c:222      LDS16 RP0,[SP+2]
.org 0x303E
    STXI [RP3+0],R0 ; synth.c:223      STXI [RP3+0],R0
.org 0x3041
    LDI16 RP0,0xF202 ; synth.c:226      LDI16 RP0,0xF202
.org 0x3045
    PUSH16 RP0 ; synth.c:227      PUSH16 RP0
.org 0x3047
    LDXI R0,[RP3+0] ; synth.c:228      LDXI R0,[RP3+0]
.org 0x304A
    LDI R1,0x00 ; synth.c:229      LDI R1,0
.org 0x304D
    LDI R1,0x00 ; synth.c:230      LDI R1,0
.org 0x3050
    POP16 RP1 ; synth.c:231      POP16 RP1
.org 0x3052
    STX [RP1],R0 ; synth.c:232      STX [RP1],R0
.org 0x3054
    LDI16 RP0,0xF213 ; synth.c:233      LDI16 RP0,0xF213
.org 0x3058
    PUSH16 RP0 ; synth.c:234      PUSH16 RP0
.org 0x305A
    LDI16 RP0,0x0008 ; synth.c:235      LDI16 RP0,0x0008
.org 0x305E
    LDI R1,0x00 ; synth.c:236      LDI R1,0
.org 0x3061
    POP16 RP1 ; synth.c:237      POP16 RP1
.org 0x3063
    STX [RP1],R0 ; synth.c:238      STX [RP1],R0
.org 0x3065
    LDI16 RP0,0x0000 ; synth.c:240      LDI16 RP0,0
.org 0x3069
    LDI16 RP1,0x0008 ; synth.c:242      LDI16 RP1,8
.org 0x306D
    ADD16 RP3,RP1 ; synth.c:243      ADD16 RP3,RP1
.org 0x306F
    RET ; synth.c:244      RET
.org 0x3070
    LDI16 RP1,0x0008 ; synth.c:248      LDI16 RP1,8
.org 0x3074
    SUB16 RP3,RP1 ; synth.c:249      SUB16 RP3,RP1
.org 0x3076
    LDI16 RP1,0xA000 ; synth.c:250      LDI16 RP1,0xA000
.org 0x307A
    CMP16 RP3,RP1 ; synth.c:251      CMP16 RP3,RP1
.org 0x307C
    BHS +3 ; synth.c:252      BHS +3
.org 0x307E
    JMP 0x3218 ; synth.c:253      JMP __frame_fault
.org 0x3081
    LDI16 RP0,0x0000 ; synth.c:257      LDI16 RP0,0x0000
.org 0x3085
    LDI R1,0x00 ; synth.c:258      LDI R1,0
.org 0x3088
    STXI [RP3+0],R0 ; synth.c:259      STXI [RP3+0],R0
.org 0x308B
    JR +30 ; synth.c:260      JR L_29
.org 0x308D
    LDXI R0,[RP3+0] ; synth.c:262      LDXI R0,[RP3+0]
.org 0x3090
    LDI R1,0x00 ; synth.c:263      LDI R1,0
.org 0x3093
    LDI R1,0x00 ; synth.c:264      LDI R1,0
.org 0x3096
    PUSH16 RP0 ; synth.c:265      PUSH16 RP0
.org 0x3098
    CALL 0x302A ; synth.c:266      CALL c_6B696C6C5F766F696365
.org 0x309B
    ADJSP +2 ; synth.c:267      ADJSP +2
.org 0x309D
    LDXI R0,[RP3+0] ; synth.c:269      LDXI R0,[RP3+0]
.org 0x30A0
    LDI R1,0x00 ; synth.c:270      LDI R1,0
.org 0x30A3
    INC16 RP0 ; synth.c:271      INC16 RP0
.org 0x30A5
    LDI R1,0x00 ; synth.c:272      LDI R1,0
.org 0x30A8
    STXI [RP3+0],R0 ; synth.c:273      STXI [RP3+0],R0
.org 0x30AB
    LDXI R0,[RP3+0] ; synth.c:275      LDXI R0,[RP3+0]
.org 0x30AE
    LDI R1,0x00 ; synth.c:276      LDI R1,0
.org 0x30B1
    LDI16 RP1,0x0008 ; synth.c:277      LDI16 RP1,0x0008
.org 0x30B5
    CMP16 RP0,RP1 ; synth.c:278      CMP16 RP0,RP1
.org 0x30B7
    BLT -44 ; synth.c:279      BLT L_26
.org 0x30B9
    LDI16 RP0,0x0000 ; synth.c:284      LDI16 RP0,0
.org 0x30BD
    LDI16 RP1,0x0008 ; synth.c:286      LDI16 RP1,8
.org 0x30C1
    ADD16 RP3,RP1 ; synth.c:287      ADD16 RP3,RP1
.org 0x30C3
    RET ; synth.c:288      RET
.org 0x30C4
    LDI16 RP1,0x0008 ; synth.c:292      LDI16 RP1,8
.org 0x30C8
    SUB16 RP3,RP1 ; synth.c:293      SUB16 RP3,RP1
.org 0x30CA
    LDI16 RP1,0xA000 ; synth.c:294      LDI16 RP1,0xA000
.org 0x30CE
    CMP16 RP3,RP1 ; synth.c:295      CMP16 RP3,RP1
.org 0x30D0
    BHS +3 ; synth.c:296      BHS +3
.org 0x30D2
    JMP 0x3218 ; synth.c:297      JMP __frame_fault
.org 0x30D5
    LDS16 RP0,[SP+10] ; synth.c:298      LDS16 RP0,[SP+10]
.org 0x30D8
    STXI [RP3+0],R0 ; synth.c:299      STXI [RP3+0],R0
.org 0x30DB
    LDS16 RP0,[SP+8] ; synth.c:300      LDS16 RP0,[SP+8]
.org 0x30DE
    STXI [RP3+1],R0 ; synth.c:301      STXI [RP3+1],R0
.org 0x30E1
    LDS16 RP0,[SP+6] ; synth.c:302      LDS16 RP0,[SP+6]
.org 0x30E4
    STXI [RP3+2],R0 ; synth.c:303      STXI [RP3+2],R0
.org 0x30E7
    LDS16 RP0,[SP+4] ; synth.c:304      LDS16 RP0,[SP+4]
.org 0x30EA
    STXI [RP3+3],R0 ; synth.c:305      STXI [RP3+3],R0
.org 0x30ED
    LDS16 RP0,[SP+2] ; synth.c:306      LDS16 RP0,[SP+2]
.org 0x30F0
    STXI [RP3+4],R0 ; synth.c:307      STXI [RP3+4],R0
.org 0x30F3
    LDI16 RP0,0xF202 ; synth.c:310      LDI16 RP0,0xF202
.org 0x30F7
    PUSH16 RP0 ; synth.c:311      PUSH16 RP0
.org 0x30F9
    LDXI R0,[RP3+0] ; synth.c:312      LDXI R0,[RP3+0]
.org 0x30FC
    LDI R1,0x00 ; synth.c:313      LDI R1,0
.org 0x30FF
    LDI R1,0x00 ; synth.c:314      LDI R1,0
.org 0x3102
    POP16 RP1 ; synth.c:315      POP16 RP1
.org 0x3104
    STX [RP1],R0 ; synth.c:316      STX [RP1],R0
.org 0x3106
    LDI16 RP0,0xF214 ; synth.c:317      LDI16 RP0,0xF214
.org 0x310A
    PUSH16 RP0 ; synth.c:318      PUSH16 RP0
.org 0x310C
    LDI16 RP0,0x0000 ; synth.c:319      LDI16 RP0,0x0000
.org 0x3110
    LDI R1,0x00 ; synth.c:320      LDI R1,0
.org 0x3113
    POP16 RP1 ; synth.c:321      POP16 RP1
.org 0x3115
    STX [RP1],R0 ; synth.c:322      STX [RP1],R0
.org 0x3117
    LDI16 RP0,0xF215 ; synth.c:323      LDI16 RP0,0xF215
.org 0x311B
    PUSH16 RP0 ; synth.c:324      PUSH16 RP0
.org 0x311D
    LDXI R0,[RP3+1] ; synth.c:325      LDXI R0,[RP3+1]
.org 0x3120
    LDI R1,0x00 ; synth.c:326      LDI R1,0
.org 0x3123
    LDI R1,0x00 ; synth.c:327      LDI R1,0
.org 0x3126
    POP16 RP1 ; synth.c:328      POP16 RP1
.org 0x3128
    STX [RP1],R0 ; synth.c:329      STX [RP1],R0
.org 0x312A
    LDI16 RP0,0xF216 ; synth.c:330      LDI16 RP0,0xF216
.org 0x312E
    PUSH16 RP0 ; synth.c:331      PUSH16 RP0
.org 0x3130
    LDXI R0,[RP3+2] ; synth.c:332      LDXI R0,[RP3+2]
.org 0x3133
    LDI R1,0x00 ; synth.c:333      LDI R1,0
.org 0x3136
    LDI R1,0x00 ; synth.c:334      LDI R1,0
.org 0x3139
    POP16 RP1 ; synth.c:335      POP16 RP1
.org 0x313B
    STX [RP1],R0 ; synth.c:336      STX [RP1],R0
.org 0x313D
    LDI16 RP0,0xF217 ; synth.c:338      LDI16 RP0,0xF217
.org 0x3141
    PUSH16 RP0 ; synth.c:339      PUSH16 RP0
.org 0x3143
    LDXI R0,[RP3+3] ; synth.c:340      LDXI R0,[RP3+3]
.org 0x3146
    LDI R1,0x00 ; synth.c:341      LDI R1,0
.org 0x3149
    LDI R1,0x00 ; synth.c:342      LDI R1,0
.org 0x314C
    POP16 RP1 ; synth.c:343      POP16 RP1
.org 0x314E
    STX [RP1],R0 ; synth.c:344      STX [RP1],R0
.org 0x3150
    LDI16 RP0,0xF218 ; synth.c:345      LDI16 RP0,0xF218
.org 0x3154
    PUSH16 RP0 ; synth.c:346      PUSH16 RP0
.org 0x3156
    LDXI R0,[RP3+4] ; synth.c:347      LDXI R0,[RP3+4]
.org 0x3159
    LDI R1,0x00 ; synth.c:348      LDI R1,0
.org 0x315C
    LDI R1,0x00 ; synth.c:349      LDI R1,0
.org 0x315F
    POP16 RP1 ; synth.c:350      POP16 RP1
.org 0x3161
    STX [RP1],R0 ; synth.c:351      STX [RP1],R0
.org 0x3163
    LDI16 RP0,0xF219 ; synth.c:352      LDI16 RP0,0xF219
.org 0x3167
    PUSH16 RP0 ; synth.c:353      PUSH16 RP0
.org 0x3169
    LDI16 RP0,0x00A0 ; synth.c:354      LDI16 RP0,0x00A0
.org 0x316D
    LDI R1,0x00 ; synth.c:355      LDI R1,0
.org 0x3170
    POP16 RP1 ; synth.c:356      POP16 RP1
.org 0x3172
    STX [RP1],R0 ; synth.c:357      STX [RP1],R0
.org 0x3174
    LDI16 RP0,0xF21A ; synth.c:359      LDI16 RP0,0xF21A
.org 0x3178
    PUSH16 RP0 ; synth.c:360      PUSH16 RP0
.org 0x317A
    LDI16 RP0,0x0000 ; synth.c:361      LDI16 RP0,0x0000
.org 0x317E
    LDI R1,0x00 ; synth.c:362      LDI R1,0
.org 0x3181
    POP16 RP1 ; synth.c:363      POP16 RP1
.org 0x3183
    STX [RP1],R0 ; synth.c:364      STX [RP1],R0
.org 0x3185
    LDI16 RP0,0xF21B ; synth.c:365      LDI16 RP0,0xF21B
.org 0x3189
    PUSH16 RP0 ; synth.c:366      PUSH16 RP0
.org 0x318B
    LDI16 RP0,0x000C ; synth.c:367      LDI16 RP0,0x000C
.org 0x318F
    LDI R1,0x00 ; synth.c:368      LDI R1,0
.org 0x3192
    POP16 RP1 ; synth.c:369      POP16 RP1
.org 0x3194
    STX [RP1],R0 ; synth.c:370      STX [RP1],R0
.org 0x3196
    LDI16 RP0,0xF21C ; synth.c:371      LDI16 RP0,0xF21C
.org 0x319A
    PUSH16 RP0 ; synth.c:372      PUSH16 RP0
.org 0x319C
    LDI16 RP0,0x001E ; synth.c:373      LDI16 RP0,0x001E
.org 0x31A0
    LDI R1,0x00 ; synth.c:374      LDI R1,0
.org 0x31A3
    POP16 RP1 ; synth.c:375      POP16 RP1
.org 0x31A5
    STX [RP1],R0 ; synth.c:376      STX [RP1],R0
.org 0x31A7
    LDI16 RP0,0xF21D ; synth.c:377      LDI16 RP0,0xF21D
.org 0x31AB
    PUSH16 RP0 ; synth.c:378      PUSH16 RP0
.org 0x31AD
    LDI16 RP0,0x0004 ; synth.c:379      LDI16 RP0,0x0004
.org 0x31B1
    LDI R1,0x00 ; synth.c:380      LDI R1,0
.org 0x31B4
    POP16 RP1 ; synth.c:381      POP16 RP1
.org 0x31B6
    STX [RP1],R0 ; synth.c:382      STX [RP1],R0
.org 0x31B8
    LDI16 RP0,0xF21E ; synth.c:384      LDI16 RP0,0xF21E
.org 0x31BC
    PUSH16 RP0 ; synth.c:385      PUSH16 RP0
.org 0x31BE
    LDI16 RP0,0x00FF ; synth.c:386      LDI16 RP0,0x00FF
.org 0x31C2
    LDI R1,0x00 ; synth.c:387      LDI R1,0
.org 0x31C5
    POP16 RP1 ; synth.c:388      POP16 RP1
.org 0x31C7
    STX [RP1],R0 ; synth.c:389      STX [RP1],R0
.org 0x31C9
    LDI16 RP0,0xF21F ; synth.c:390      LDI16 RP0,0xF21F
.org 0x31CD
    PUSH16 RP0 ; synth.c:391      PUSH16 RP0
.org 0x31CF
    LDI16 RP0,0x0001 ; synth.c:392      LDI16 RP0,0x0001
.org 0x31D3
    LDI R1,0x00 ; synth.c:393      LDI R1,0
.org 0x31D6
    POP16 RP1 ; synth.c:394      POP16 RP1
.org 0x31D8
    STX [RP1],R0 ; synth.c:395      STX [RP1],R0
.org 0x31DA
    LDI16 RP0,0xF220 ; synth.c:396      LDI16 RP0,0xF220
.org 0x31DE
    PUSH16 RP0 ; synth.c:397      PUSH16 RP0
.org 0x31E0
    LDI16 RP0,0x0012 ; synth.c:398      LDI16 RP0,0x0012
.org 0x31E4
    LDI R1,0x00 ; synth.c:399      LDI R1,0
.org 0x31E7
    POP16 RP1 ; synth.c:400      POP16 RP1
.org 0x31E9
    STX [RP1],R0 ; synth.c:401      STX [RP1],R0
.org 0x31EB
    LDI16 RP0,0xF221 ; synth.c:402      LDI16 RP0,0xF221
.org 0x31EF
    PUSH16 RP0 ; synth.c:403      PUSH16 RP0
.org 0x31F1
    LDI16 RP0,0x0078 ; synth.c:404      LDI16 RP0,0x0078
.org 0x31F5
    LDI R1,0x00 ; synth.c:405      LDI R1,0
.org 0x31F8
    POP16 RP1 ; synth.c:406      POP16 RP1
.org 0x31FA
    STX [RP1],R0 ; synth.c:407      STX [RP1],R0
.org 0x31FC
    LDI16 RP0,0xF222 ; synth.c:408      LDI16 RP0,0xF222
.org 0x3200
    PUSH16 RP0 ; synth.c:409      PUSH16 RP0
.org 0x3202
    LDI16 RP0,0x0005 ; synth.c:410      LDI16 RP0,0x0005
.org 0x3206
    LDI R1,0x00 ; synth.c:411      LDI R1,0
.org 0x3209
    POP16 RP1 ; synth.c:412      POP16 RP1
.org 0x320B
    STX [RP1],R0 ; synth.c:413      STX [RP1],R0
.org 0x320D
    LDI16 RP0,0x0000 ; synth.c:415      LDI16 RP0,0
.org 0x3211
    LDI16 RP1,0x0008 ; synth.c:417      LDI16 RP1,8
.org 0x3215
    ADD16 RP3,RP1 ; synth.c:418      ADD16 RP3,RP1
.org 0x3217
    RET ; synth.c:419      RET
.org 0x3218
    HALT ; synth.c:421      HALT
.org 0x3219
    JR -3 ; synth.c:422      JR __frame_fault
.org 0x321B
    LDI16 RP2,0x0000 ; synth.c:425      LDI16 RP2,0
.org 0x321F
    SHR R3 ; synth.c:427      SHR R3
.org 0x3221
    RCR R2 ; synth.c:428      RCR R2
.org 0x3223
    BCC +2 ; synth.c:429      BCC __mul_next
.org 0x3225
    ADD16 RP2,RP0 ; synth.c:430      ADD16 RP2,RP0
.org 0x3227
    ADD16 RP0,RP0 ; synth.c:432      ADD16 RP0,RP0
.org 0x3229
    TEST R3,R3 ; synth.c:433      TEST R3,R3
.org 0x322B
    BNE -14 ; synth.c:434      BNE __mul_loop
.org 0x322D
    TEST R2,R2 ; synth.c:435      TEST R2,R2
.org 0x322F
    BNE -18 ; synth.c:436      BNE __mul_loop
.org 0x3231
    MOV16 RP0,RP2 ; synth.c:437      MOV16 RP0,RP2
.org 0x3233
    RET ; synth.c:438      RET
.org 0x3234
    .byte 0x00,0x00,0x00,0x4D,0x59,0x00,0x9D,0x5E,0x00,0x3D,0x64,0x00,0x33,0x6A,0x00,0x83
.org 0x3244
    .byte 0x70,0x00,0x34,0x77,0x00,0x4B,0x7E,0x00,0xCD,0x85,0x00,0xC2,0x8D,0x00,0x30,0x96
.org 0x3254
    .byte 0x00,0x1E,0x9F,0x00,0x94,0xA8,0x00,0x9A,0xB2,0x00,0x39,0xBD,0x00,0x7A,0xC8,0x00
.org 0x3264
    .byte 0x65,0xD4,0x00,0x07,0xE1,0x00,0x68,0xEE,0x00,0x95,0xFC,0x00,0x9A,0x0B,0x01,0x84
.org 0x3274
    .byte 0x1B,0x01,0x60,0x2C,0x01,0x3C,0x3E,0x01,0x28,0x51,0x01,0x35,0x65,0x01,0x72,0x7A
.org 0x3284
    .byte 0x01,0xF3,0x90,0x01,0xCB,0xA8,0x01,0x0D,0xC2,0x01,0xD0,0xDC,0x01,0x2A,0xF9,0x01
.org 0x3294
    .byte 0x34,0x17,0x02,0x08,0x37,0x02,0xBF,0x58,0x02,0x78,0x7C,0x02,0x51,0xA2,0x02,0x6A
.org 0x32A4
    .byte 0xCA,0x02,0xE5,0xF4,0x02,0xE7,0x21,0x03,0x96,0x51,0x03,0x1A,0x84,0x03,0xA0,0xB9
.org 0x32B4
    .byte 0x03,0x55,0xF2,0x03,0x69,0x2E,0x04,0x0F,0x6E,0x04,0x7E,0xB1,0x04,0xF0,0xF8,0x04
.org 0x32C4
    .byte 0xA1,0x44,0x05,0xD3,0x94,0x05
.org 0x32CA
    LDI16 RP0,0x0002 ; tracker.c:33      LDI16 RP0,0x0002
.org 0x32CE
    LDI R1,0x00 ; tracker.c:34      LDI R1,0
.org 0x32D1
    ST [0x8197],R0 ; tracker.c:35      ST [c_6F6374617665+0],R0
.org 0x32D5
    LDI16 RP0,0x0078 ; tracker.c:36      LDI16 RP0,0x0078
.org 0x32D9
    LDI R1,0x00 ; tracker.c:37      LDI R1,0
.org 0x32DC
    ST [0x8198],R0 ; tracker.c:38      ST [c_62706D+0],R0
.org 0x32E0
    RET ; tracker.c:39      RET
.org 0x32E1
    LDI16 RP1,0x0008 ; tracker.c:43      LDI16 RP1,8
.org 0x32E5
    SUB16 RP3,RP1 ; tracker.c:44      SUB16 RP3,RP1
.org 0x32E7
    LDI16 RP1,0xA000 ; tracker.c:45      LDI16 RP1,0xA000
.org 0x32EB
    CMP16 RP3,RP1 ; tracker.c:46      CMP16 RP3,RP1
.org 0x32ED
    BHS +3 ; tracker.c:47      BHS +3
.org 0x32EF
    JMP 0x3945 ; tracker.c:48      JMP __frame_fault
.org 0x32F2
    CALL 0x2830 ; tracker.c:51      CALL c_736F6E675F696E6974
.org 0x32F5
    LDI16 RP0,0x0000 ; tracker.c:53      LDI16 RP0,0
.org 0x32F9
    LDI16 RP1,0x0008 ; tracker.c:55      LDI16 RP1,8
.org 0x32FD
    ADD16 RP3,RP1 ; tracker.c:56      ADD16 RP3,RP1
.org 0x32FF
    RET ; tracker.c:57      RET
.org 0x3300
    LDI16 RP1,0x000A ; tracker.c:61      LDI16 RP1,10
.org 0x3304
    SUB16 RP3,RP1 ; tracker.c:62      SUB16 RP3,RP1
.org 0x3306
    LDI16 RP1,0xA000 ; tracker.c:63      LDI16 RP1,0xA000
.org 0x330A
    CMP16 RP3,RP1 ; tracker.c:64      CMP16 RP3,RP1
.org 0x330C
    BHS +3 ; tracker.c:65      BHS +3
.org 0x330E
    JMP 0x3945 ; tracker.c:66      JMP __frame_fault
.org 0x3311
    LDS16 RP0,[SP+4] ; tracker.c:67      LDS16 RP0,[SP+4]
.org 0x3314
    STXI [RP3+0],R0 ; tracker.c:68      STXI [RP3+0],R0
.org 0x3317
    LDS16 RP0,[SP+2] ; tracker.c:69      LDS16 RP0,[SP+2]
.org 0x331A
    STXI [RP3+1],R0 ; tracker.c:70      STXI [RP3+1],R0
.org 0x331D
    LDXI R0,[RP3+1] ; tracker.c:75      LDXI R0,[RP3+1]
.org 0x3320
    LDI R1,0x00 ; tracker.c:76      LDI R1,0
.org 0x3323
    OR R0,R1 ; tracker.c:77      OR R0,R1
.org 0x3325
    BNE +3 ; tracker.c:78      BNE +3
.org 0x3327
    JMP 0x3447 ; tracker.c:79      JMP L_9
.org 0x332A
    LDXI R0,[RP3+0] ; tracker.c:80      LDXI R0,[RP3+0]
.org 0x332D
    LDI R1,0x00 ; tracker.c:81      LDI R1,0
.org 0x3330
    LDI16 RP1,0x0071 ; tracker.c:82      LDI16 RP1,0x0071
.org 0x3334
    CMP16 RP0,RP1 ; tracker.c:83      CMP16 RP0,RP1
.org 0x3336
    BNE +116 ; tracker.c:84      BNE L_12
.org 0x3338
    LDI16 RP0,0xE000 ; tracker.c:86      LDI16 RP0,0xE000
.org 0x333C
    PUSH16 RP0 ; tracker.c:87      PUSH16 RP0
.org 0x333E
    LD R0,[0x80FB] ; tracker.c:88      LD R0,[c_656469745F7061747465726E]
.org 0x3342
    LDI R1,0x00 ; tracker.c:89      LDI R1,0
.org 0x3345
    MOV R1,R0 ; tracker.c:90      MOV R1,R0
.org 0x3347
    LDI R0,0x00 ; tracker.c:91      LDI R0,0
.org 0x334A
    SHL R0 ; tracker.c:92      SHL R0
.org 0x334C
    RCL R1 ; tracker.c:93      RCL R1
.org 0x334E
    MOV16 RP1,RP0 ; tracker.c:94      MOV16 RP1,RP0
.org 0x3350
    POP16 RP0 ; tracker.c:95      POP16 RP0
.org 0x3352
    ADD16 RP0,RP1 ; tracker.c:96      ADD16 RP0,RP1
.org 0x3354
    PUSH16 RP0 ; tracker.c:97      PUSH16 RP0
.org 0x3356
    LD R0,[0x8195] ; tracker.c:98      LD R0,[c_726F77]
.org 0x335A
    LDI R1,0x00 ; tracker.c:99      LDI R1,0
.org 0x335D
    SHL R0 ; tracker.c:100      SHL R0
.org 0x335F
    RCL R1 ; tracker.c:101      RCL R1
.org 0x3361
    SHL R0 ; tracker.c:102      SHL R0
.org 0x3363
    RCL R1 ; tracker.c:103      RCL R1
.org 0x3365
    SHL R0 ; tracker.c:104      SHL R0
.org 0x3367
    RCL R1 ; tracker.c:105      RCL R1
.org 0x3369
    LD R2,[0x8196] ; tracker.c:106      LD R2,[c_6368616E6E656C]
.org 0x336D
    LDI R3,0x00 ; tracker.c:107      LDI R3,0
.org 0x3370
    ADD16 RP0,RP1 ; tracker.c:108      ADD16 RP0,RP1
.org 0x3372
    MOV16 RP1,RP0 ; tracker.c:109      MOV16 RP1,RP0
.org 0x3374
    POP16 RP0 ; tracker.c:110      POP16 RP0
.org 0x3376
    ADD16 RP0,RP1 ; tracker.c:111      ADD16 RP0,RP1
.org 0x3378
    PUSH16 RP0 ; tracker.c:112      PUSH16 RP0
.org 0x337A
    LDI16 RP0,0x00FF ; tracker.c:113      LDI16 RP0,0x00FF
.org 0x337E
    LDI R1,0x00 ; tracker.c:114      LDI R1,0
.org 0x3381
    POP16 RP1 ; tracker.c:115      POP16 RP1
.org 0x3383
    STX [RP1],R0 ; tracker.c:116      STX [RP1],R0
.org 0x3385
    LD R0,[0x8196] ; tracker.c:117      LD R0,[c_6368616E6E656C]
.org 0x3389
    LDI R1,0x00 ; tracker.c:118      LDI R1,0
.org 0x338C
    LDI R1,0x00 ; tracker.c:119      LDI R1,0
.org 0x338F
    PUSH16 RP0 ; tracker.c:120      PUSH16 RP0
.org 0x3391
    CALL 0x302A ; tracker.c:121      CALL c_6B696C6C5F766F696365
.org 0x3394
    ADJSP +2 ; tracker.c:122      ADJSP +2
.org 0x3396
    LD R0,[0x8195] ; tracker.c:123      LD R0,[c_726F77]
.org 0x339A
    LDI R1,0x00 ; tracker.c:124      LDI R1,0
.org 0x339D
    INC16 RP0 ; tracker.c:125      INC16 RP0
.org 0x339F
    ANDI R0,0x3F ; tracker.c:126      ANDI R0,63
.org 0x33A2
    LDI R1,0x00 ; tracker.c:127      LDI R1,0
.org 0x33A5
    LDI R1,0x00 ; tracker.c:128      LDI R1,0
.org 0x33A8
    ST [0x8195],R0 ; tracker.c:129      ST [c_726F77+0],R0
.org 0x33AC
    LDXI R0,[RP3+0] ; tracker.c:132      LDXI R0,[RP3+0]
.org 0x33AF
    LDI R1,0x00 ; tracker.c:133      LDI R1,0
.org 0x33B2
    LDI16 RP1,0x0075 ; tracker.c:134      LDI16 RP1,0x0075
.org 0x33B6
    CMP16 RP0,RP1 ; tracker.c:135      CMP16 RP0,RP1
.org 0x33B8
    BNE +26 ; tracker.c:136      BNE L_15
.org 0x33BA
    LD R0,[0x8195] ; tracker.c:138      LD R0,[c_726F77]
.org 0x33BE
    LDI R1,0x00 ; tracker.c:139      LDI R1,0
.org 0x33C1
    LDI16 RP1,0x003F ; tracker.c:140      LDI16 RP1,0x003F
.org 0x33C5
    ADD16 RP0,RP1 ; tracker.c:141      ADD16 RP0,RP1
.org 0x33C7
    ANDI R0,0x3F ; tracker.c:142      ANDI R0,63
.org 0x33CA
    LDI R1,0x00 ; tracker.c:143      LDI R1,0
.org 0x33CD
    LDI R1,0x00 ; tracker.c:144      LDI R1,0
.org 0x33D0
    ST [0x8195],R0 ; tracker.c:145      ST [c_726F77+0],R0
.org 0x33D4
    LDXI R0,[RP3+0] ; tracker.c:147      LDXI R0,[RP3+0]
.org 0x33D7
    LDI R1,0x00 ; tracker.c:148      LDI R1,0
.org 0x33DA
    LDI16 RP1,0x0072 ; tracker.c:149      LDI16 RP1,0x0072
.org 0x33DE
    CMP16 RP0,RP1 ; tracker.c:150      CMP16 RP0,RP1
.org 0x33E0
    BNE +22 ; tracker.c:151      BNE L_17
.org 0x33E2
    LD R0,[0x8195] ; tracker.c:153      LD R0,[c_726F77]
.org 0x33E6
    LDI R1,0x00 ; tracker.c:154      LDI R1,0
.org 0x33E9
    INC16 RP0 ; tracker.c:155      INC16 RP0
.org 0x33EB
    ANDI R0,0x3F ; tracker.c:156      ANDI R0,63
.org 0x33EE
    LDI R1,0x00 ; tracker.c:157      LDI R1,0
.org 0x33F1
    LDI R1,0x00 ; tracker.c:158      LDI R1,0
.org 0x33F4
    ST [0x8195],R0 ; tracker.c:159      ST [c_726F77+0],R0
.org 0x33F8
    LDXI R0,[RP3+0] ; tracker.c:161      LDXI R0,[RP3+0]
.org 0x33FB
    LDI R1,0x00 ; tracker.c:162      LDI R1,0
.org 0x33FE
    LDI16 RP1,0x006B ; tracker.c:163      LDI16 RP1,0x006B
.org 0x3402
    CMP16 RP0,RP1 ; tracker.c:164      CMP16 RP0,RP1
.org 0x3404
    BNE +26 ; tracker.c:165      BNE L_19
.org 0x3406
    LD R0,[0x8196] ; tracker.c:167      LD R0,[c_6368616E6E656C]
.org 0x340A
    LDI R1,0x00 ; tracker.c:168      LDI R1,0
.org 0x340D
    LDI16 RP1,0x0007 ; tracker.c:169      LDI16 RP1,0x0007
.org 0x3411
    ADD16 RP0,RP1 ; tracker.c:170      ADD16 RP0,RP1
.org 0x3413
    ANDI R0,0x07 ; tracker.c:171      ANDI R0,7
.org 0x3416
    LDI R1,0x00 ; tracker.c:172      LDI R1,0
.org 0x3419
    LDI R1,0x00 ; tracker.c:173      LDI R1,0
.org 0x341C
    ST [0x8196],R0 ; tracker.c:174      ST [c_6368616E6E656C+0],R0
.org 0x3420
    LDXI R0,[RP3+0] ; tracker.c:176      LDXI R0,[RP3+0]
.org 0x3423
    LDI R1,0x00 ; tracker.c:177      LDI R1,0
.org 0x3426
    LDI16 RP1,0x0074 ; tracker.c:178      LDI16 RP1,0x0074
.org 0x342A
    CMP16 RP0,RP1 ; tracker.c:179      CMP16 RP0,RP1
.org 0x342C
    BNE +22 ; tracker.c:180      BNE L_21
.org 0x342E
    LD R0,[0x8196] ; tracker.c:182      LD R0,[c_6368616E6E656C]
.org 0x3432
    LDI R1,0x00 ; tracker.c:183      LDI R1,0
.org 0x3435
    INC16 RP0 ; tracker.c:184      INC16 RP0
.org 0x3437
    ANDI R0,0x07 ; tracker.c:185      ANDI R0,7
.org 0x343A
    LDI R1,0x00 ; tracker.c:186      LDI R1,0
.org 0x343D
    LDI R1,0x00 ; tracker.c:187      LDI R1,0
.org 0x3440
    ST [0x8196],R0 ; tracker.c:188      ST [c_6368616E6E656C+0],R0
.org 0x3444
    JMP 0x393A ; tracker.c:191      JMP L_10
.org 0x3447
    LDXI R0,[RP3+0] ; tracker.c:193      LDXI R0,[RP3+0]
.org 0x344A
    LDI R1,0x00 ; tracker.c:194      LDI R1,0
.org 0x344D
    LDI16 RP1,0x0029 ; tracker.c:195      LDI16 RP1,0x0029
.org 0x3451
    CMP16 RP0,RP1 ; tracker.c:196      CMP16 RP0,RP1
.org 0x3453
    BNE +17 ; tracker.c:197      BNE L_23
.org 0x3455
    LDI16 RP0,0x0000 ; tracker.c:199      LDI16 RP0,0x0000
.org 0x3459
    LDI R1,0x00 ; tracker.c:200      LDI R1,0
.org 0x345C
    ST [0x80FD],R0 ; tracker.c:201      ST [c_736F6E675F6D6F6465+0],R0
.org 0x3460
    CALL 0x27A0 ; tracker.c:202      CALL c_73657175656E6365725F746F67676C65
.org 0x3463
    JMP 0x393A ; tracker.c:204      JMP L_24
.org 0x3466
    LDXI R0,[RP3+0] ; tracker.c:206      LDXI R0,[RP3+0]
.org 0x3469
    LDI R1,0x00 ; tracker.c:207      LDI R1,0
.org 0x346C
    LDI16 RP1,0x0001 ; tracker.c:208      LDI16 RP1,0x0001
.org 0x3470
    CMP16 RP0,RP1 ; tracker.c:209      CMP16 RP0,RP1
.org 0x3472
    BNE +29 ; tracker.c:210      BNE L_28
.org 0x3474
    LD R0,[0x8199] ; tracker.c:212      LD R0,[c_706C6179696E67]
.org 0x3478
    LDI R1,0x00 ; tracker.c:213      LDI R1,0
.org 0x347B
    OR R0,R1 ; tracker.c:214      OR R0,R1
.org 0x347D
    LDI16 RP0,0x0000 ; tracker.c:215      LDI16 RP0,0
.org 0x3481
    BNE +2 ; tracker.c:216      BNE +2
.org 0x3483
    INC16 RP0 ; tracker.c:217      INC16 RP0
.org 0x3485
    OR R0,R1 ; tracker.c:218      OR R0,R1
.org 0x3487
    LDI16 RP0,0x0000 ; tracker.c:219      LDI16 RP0,0
.org 0x348B
    BEQ +2 ; tracker.c:220      BEQ +2
.org 0x348D
    INC16 RP0 ; tracker.c:221      INC16 RP0
.org 0x348F
    JR +4 ; tracker.c:222      JR L_29
.org 0x3491
    LDI16 RP0,0x0000 ; tracker.c:224      LDI16 RP0,0
.org 0x3495
    OR R0,R1 ; tracker.c:226      OR R0,R1
.org 0x3497
    BEQ +22 ; tracker.c:227      BEQ L_26
.org 0x3499
    LD R0,[0x80FB] ; tracker.c:229      LD R0,[c_656469745F7061747465726E]
.org 0x349D
    LDI R1,0x00 ; tracker.c:230      LDI R1,0
.org 0x34A0
    INC16 RP0 ; tracker.c:231      INC16 RP0
.org 0x34A2
    LDI R1,0x00 ; tracker.c:232      LDI R1,0
.org 0x34A5
    PUSH16 RP0 ; tracker.c:233      PUSH16 RP0
.org 0x34A7
    CALL 0x2D61 ; tracker.c:234      CALL c_736F6E675F73656C656374
.org 0x34AA
    ADJSP +2 ; tracker.c:235      ADJSP +2
.org 0x34AC
    JMP 0x393A ; tracker.c:236      JMP L_27
.org 0x34AF
    LDXI R0,[RP3+0] ; tracker.c:238      LDXI R0,[RP3+0]
.org 0x34B2
    LDI R1,0x00 ; tracker.c:239      LDI R1,0
.org 0x34B5
    LDI16 RP1,0x0083 ; tracker.c:240      LDI16 RP1,0x0083
.org 0x34B9
    CMP16 RP0,RP1 ; tracker.c:241      CMP16 RP0,RP1
.org 0x34BB
    BNE +29 ; tracker.c:242      BNE L_32
.org 0x34BD
    LD R0,[0x8199] ; tracker.c:244      LD R0,[c_706C6179696E67]
.org 0x34C1
    LDI R1,0x00 ; tracker.c:245      LDI R1,0
.org 0x34C4
    OR R0,R1 ; tracker.c:246      OR R0,R1
.org 0x34C6
    LDI16 RP0,0x0000 ; tracker.c:247      LDI16 RP0,0
.org 0x34CA
    BNE +2 ; tracker.c:248      BNE +2
.org 0x34CC
    INC16 RP0 ; tracker.c:249      INC16 RP0
.org 0x34CE
    OR R0,R1 ; tracker.c:250      OR R0,R1
.org 0x34D0
    LDI16 RP0,0x0000 ; tracker.c:251      LDI16 RP0,0
.org 0x34D4
    BEQ +2 ; tracker.c:252      BEQ +2
.org 0x34D6
    INC16 RP0 ; tracker.c:253      INC16 RP0
.org 0x34D8
    JR +4 ; tracker.c:254      JR L_33
.org 0x34DA
    LDI16 RP0,0x0000 ; tracker.c:256      LDI16 RP0,0
.org 0x34DE
    OR R0,R1 ; tracker.c:258      OR R0,R1
.org 0x34E0
    BEQ +26 ; tracker.c:259      BEQ L_30
.org 0x34E2
    LD R0,[0x80FB] ; tracker.c:261      LD R0,[c_656469745F7061747465726E]
.org 0x34E6
    LDI R1,0x00 ; tracker.c:262      LDI R1,0
.org 0x34E9
    LDI16 RP1,0x0007 ; tracker.c:263      LDI16 RP1,0x0007
.org 0x34ED
    ADD16 RP0,RP1 ; tracker.c:264      ADD16 RP0,RP1
.org 0x34EF
    LDI R1,0x00 ; tracker.c:265      LDI R1,0
.org 0x34F2
    PUSH16 RP0 ; tracker.c:266      PUSH16 RP0
.org 0x34F4
    CALL 0x2D61 ; tracker.c:267      CALL c_736F6E675F73656C656374
.org 0x34F7
    ADJSP +2 ; tracker.c:268      ADJSP +2
.org 0x34F9
    JMP 0x393A ; tracker.c:269      JMP L_31
.org 0x34FC
    LDXI R0,[RP3+0] ; tracker.c:271      LDXI R0,[RP3+0]
.org 0x34FF
    LDI R1,0x00 ; tracker.c:272      LDI R1,0
.org 0x3502
    LDI16 RP1,0x0071 ; tracker.c:273      LDI16 RP1,0x0071
.org 0x3506
    CMP16 RP0,RP1 ; tracker.c:274      CMP16 RP0,RP1
.org 0x3508
    BNE +119 ; tracker.c:275      BNE L_34
.org 0x350A
    LDI16 RP0,0xE000 ; tracker.c:277      LDI16 RP0,0xE000
.org 0x350E
    PUSH16 RP0 ; tracker.c:278      PUSH16 RP0
.org 0x3510
    LD R0,[0x80FB] ; tracker.c:279      LD R0,[c_656469745F7061747465726E]
.org 0x3514
    LDI R1,0x00 ; tracker.c:280      LDI R1,0
.org 0x3517
    MOV R1,R0 ; tracker.c:281      MOV R1,R0
.org 0x3519
    LDI R0,0x00 ; tracker.c:282      LDI R0,0
.org 0x351C
    SHL R0 ; tracker.c:283      SHL R0
.org 0x351E
    RCL R1 ; tracker.c:284      RCL R1
.org 0x3520
    MOV16 RP1,RP0 ; tracker.c:285      MOV16 RP1,RP0
.org 0x3522
    POP16 RP0 ; tracker.c:286      POP16 RP0
.org 0x3524
    ADD16 RP0,RP1 ; tracker.c:287      ADD16 RP0,RP1
.org 0x3526
    PUSH16 RP0 ; tracker.c:288      PUSH16 RP0
.org 0x3528
    LD R0,[0x8195] ; tracker.c:289      LD R0,[c_726F77]
.org 0x352C
    LDI R1,0x00 ; tracker.c:290      LDI R1,0
.org 0x352F
    SHL R0 ; tracker.c:291      SHL R0
.org 0x3531
    RCL R1 ; tracker.c:292      RCL R1
.org 0x3533
    SHL R0 ; tracker.c:293      SHL R0
.org 0x3535
    RCL R1 ; tracker.c:294      RCL R1
.org 0x3537
    SHL R0 ; tracker.c:295      SHL R0
.org 0x3539
    RCL R1 ; tracker.c:296      RCL R1
.org 0x353B
    LD R2,[0x8196] ; tracker.c:297      LD R2,[c_6368616E6E656C]
.org 0x353F
    LDI R3,0x00 ; tracker.c:298      LDI R3,0
.org 0x3542
    ADD16 RP0,RP1 ; tracker.c:299      ADD16 RP0,RP1
.org 0x3544
    MOV16 RP1,RP0 ; tracker.c:300      MOV16 RP1,RP0
.org 0x3546
    POP16 RP0 ; tracker.c:301      POP16 RP0
.org 0x3548
    ADD16 RP0,RP1 ; tracker.c:302      ADD16 RP0,RP1
.org 0x354A
    PUSH16 RP0 ; tracker.c:303      PUSH16 RP0
.org 0x354C
    LDI16 RP0,0x00FF ; tracker.c:304      LDI16 RP0,0x00FF
.org 0x3550
    LDI R1,0x00 ; tracker.c:305      LDI R1,0
.org 0x3553
    POP16 RP1 ; tracker.c:306      POP16 RP1
.org 0x3555
    STX [RP1],R0 ; tracker.c:307      STX [RP1],R0
.org 0x3557
    LD R0,[0x8196] ; tracker.c:308      LD R0,[c_6368616E6E656C]
.org 0x355B
    LDI R1,0x00 ; tracker.c:309      LDI R1,0
.org 0x355E
    LDI R1,0x00 ; tracker.c:310      LDI R1,0
.org 0x3561
    PUSH16 RP0 ; tracker.c:311      PUSH16 RP0
.org 0x3563
    CALL 0x302A ; tracker.c:312      CALL c_6B696C6C5F766F696365
.org 0x3566
    ADJSP +2 ; tracker.c:313      ADJSP +2
.org 0x3568
    LD R0,[0x8195] ; tracker.c:314      LD R0,[c_726F77]
.org 0x356C
    LDI R1,0x00 ; tracker.c:315      LDI R1,0
.org 0x356F
    INC16 RP0 ; tracker.c:316      INC16 RP0
.org 0x3571
    ANDI R0,0x3F ; tracker.c:317      ANDI R0,63
.org 0x3574
    LDI R1,0x00 ; tracker.c:318      LDI R1,0
.org 0x3577
    LDI R1,0x00 ; tracker.c:319      LDI R1,0
.org 0x357A
    ST [0x8195],R0 ; tracker.c:320      ST [c_726F77+0],R0
.org 0x357E
    JMP 0x393A ; tracker.c:322      JMP L_35
.org 0x3581
    LDXI R0,[RP3+0] ; tracker.c:324      LDXI R0,[RP3+0]
.org 0x3584
    LDI R1,0x00 ; tracker.c:325      LDI R1,0
.org 0x3587
    LDI16 RP1,0x0005 ; tracker.c:326      LDI16 RP1,0x0005
.org 0x358B
    CMP16 RP0,RP1 ; tracker.c:327      CMP16 RP0,RP1
.org 0x358D
    BNE +35 ; tracker.c:328      BNE L_39
.org 0x358F
    LD R0,[0x8197] ; tracker.c:330      LD R0,[c_6F6374617665]
.org 0x3593
    LDI R1,0x00 ; tracker.c:331      LDI R1,0
.org 0x3596
    LDI16 RP1,0x0000 ; tracker.c:332      LDI16 RP1,0x0000
.org 0x359A
    CMP16 RP0,RP1 ; tracker.c:333      CMP16 RP0,RP1
.org 0x359C
    LDI16 RP0,0x0001 ; tracker.c:334      LDI16 RP0,1
.org 0x35A0
    BGT +4 ; tracker.c:335      BGT +4
.org 0x35A2
    LDI16 RP0,0x0000 ; tracker.c:336      LDI16 RP0,0
.org 0x35A6
    OR R0,R1 ; tracker.c:337      OR R0,R1
.org 0x35A8
    LDI16 RP0,0x0000 ; tracker.c:338      LDI16 RP0,0
.org 0x35AC
    BEQ +2 ; tracker.c:339      BEQ +2
.org 0x35AE
    INC16 RP0 ; tracker.c:340      INC16 RP0
.org 0x35B0
    JR +4 ; tracker.c:341      JR L_40
.org 0x35B2
    LDI16 RP0,0x0000 ; tracker.c:343      LDI16 RP0,0
.org 0x35B6
    OR R0,R1 ; tracker.c:345      OR R0,R1
.org 0x35B8
    BEQ +19 ; tracker.c:346      BEQ L_37
.org 0x35BA
    LD R0,[0x8197] ; tracker.c:348      LD R0,[c_6F6374617665]
.org 0x35BE
    LDI R1,0x00 ; tracker.c:349      LDI R1,0
.org 0x35C1
    DEC16 RP0 ; tracker.c:350      DEC16 RP0
.org 0x35C3
    LDI R1,0x00 ; tracker.c:351      LDI R1,0
.org 0x35C6
    ST [0x8197],R0 ; tracker.c:352      ST [c_6F6374617665+0],R0
.org 0x35CA
    JMP 0x393A ; tracker.c:353      JMP L_38
.org 0x35CD
    LDXI R0,[RP3+0] ; tracker.c:355      LDXI R0,[RP3+0]
.org 0x35D0
    LDI R1,0x00 ; tracker.c:356      LDI R1,0
.org 0x35D3
    LDI16 RP1,0x0006 ; tracker.c:357      LDI16 RP1,0x0006
.org 0x35D7
    CMP16 RP0,RP1 ; tracker.c:358      CMP16 RP0,RP1
.org 0x35D9
    BNE +35 ; tracker.c:359      BNE L_43
.org 0x35DB
    LD R0,[0x8197] ; tracker.c:361      LD R0,[c_6F6374617665]
.org 0x35DF
    LDI R1,0x00 ; tracker.c:362      LDI R1,0
.org 0x35E2
    LDI16 RP1,0x0003 ; tracker.c:363      LDI16 RP1,0x0003
.org 0x35E6
    CMP16 RP0,RP1 ; tracker.c:364      CMP16 RP0,RP1
.org 0x35E8
    LDI16 RP0,0x0001 ; tracker.c:365      LDI16 RP0,1
.org 0x35EC
    BLT +4 ; tracker.c:366      BLT +4
.org 0x35EE
    LDI16 RP0,0x0000 ; tracker.c:367      LDI16 RP0,0
.org 0x35F2
    OR R0,R1 ; tracker.c:368      OR R0,R1
.org 0x35F4
    LDI16 RP0,0x0000 ; tracker.c:369      LDI16 RP0,0
.org 0x35F8
    BEQ +2 ; tracker.c:370      BEQ +2
.org 0x35FA
    INC16 RP0 ; tracker.c:371      INC16 RP0
.org 0x35FC
    JR +4 ; tracker.c:372      JR L_44
.org 0x35FE
    LDI16 RP0,0x0000 ; tracker.c:374      LDI16 RP0,0
.org 0x3602
    OR R0,R1 ; tracker.c:376      OR R0,R1
.org 0x3604
    BEQ +19 ; tracker.c:377      BEQ L_41
.org 0x3606
    LD R0,[0x8197] ; tracker.c:379      LD R0,[c_6F6374617665]
.org 0x360A
    LDI R1,0x00 ; tracker.c:380      LDI R1,0
.org 0x360D
    INC16 RP0 ; tracker.c:381      INC16 RP0
.org 0x360F
    LDI R1,0x00 ; tracker.c:382      LDI R1,0
.org 0x3612
    ST [0x8197],R0 ; tracker.c:383      ST [c_6F6374617665+0],R0
.org 0x3616
    JMP 0x393A ; tracker.c:384      JMP L_42
.org 0x3619
    LDXI R0,[RP3+0] ; tracker.c:386      LDXI R0,[RP3+0]
.org 0x361C
    LDI R1,0x00 ; tracker.c:387      LDI R1,0
.org 0x361F
    LDI16 RP1,0x0004 ; tracker.c:388      LDI16 RP1,0x0004
.org 0x3623
    CMP16 RP0,RP1 ; tracker.c:389      CMP16 RP0,RP1
.org 0x3625
    BNE +35 ; tracker.c:390      BNE L_47
.org 0x3627
    LD R0,[0x8198] ; tracker.c:392      LD R0,[c_62706D]
.org 0x362B
    LDI R1,0x00 ; tracker.c:393      LDI R1,0
.org 0x362E
    LDI16 RP1,0x0028 ; tracker.c:394      LDI16 RP1,0x0028
.org 0x3632
    CMP16 RP0,RP1 ; tracker.c:395      CMP16 RP0,RP1
.org 0x3634
    LDI16 RP0,0x0001 ; tracker.c:396      LDI16 RP0,1
.org 0x3638
    BGT +4 ; tracker.c:397      BGT +4
.org 0x363A
    LDI16 RP0,0x0000 ; tracker.c:398      LDI16 RP0,0
.org 0x363E
    OR R0,R1 ; tracker.c:399      OR R0,R1
.org 0x3640
    LDI16 RP0,0x0000 ; tracker.c:400      LDI16 RP0,0
.org 0x3644
    BEQ +2 ; tracker.c:401      BEQ +2
.org 0x3646
    INC16 RP0 ; tracker.c:402      INC16 RP0
.org 0x3648
    JR +4 ; tracker.c:403      JR L_48
.org 0x364A
    LDI16 RP0,0x0000 ; tracker.c:405      LDI16 RP0,0
.org 0x364E
    OR R0,R1 ; tracker.c:407      OR R0,R1
.org 0x3650
    BEQ +23 ; tracker.c:408      BEQ L_45
.org 0x3652
    LD R0,[0x8198] ; tracker.c:410      LD R0,[c_62706D]
.org 0x3656
    LDI R1,0x00 ; tracker.c:411      LDI R1,0
.org 0x3659
    LDI16 RP1,0x0005 ; tracker.c:412      LDI16 RP1,0x0005
.org 0x365D
    SUB16 RP0,RP1 ; tracker.c:413      SUB16 RP0,RP1
.org 0x365F
    LDI R1,0x00 ; tracker.c:414      LDI R1,0
.org 0x3662
    ST [0x8198],R0 ; tracker.c:415      ST [c_62706D+0],R0
.org 0x3666
    JMP 0x393A ; tracker.c:416      JMP L_46
.org 0x3669
    LDXI R0,[RP3+0] ; tracker.c:418      LDXI R0,[RP3+0]
.org 0x366C
    LDI R1,0x00 ; tracker.c:419      LDI R1,0
.org 0x366F
    LDI16 RP1,0x000C ; tracker.c:420      LDI16 RP1,0x000C
.org 0x3673
    CMP16 RP0,RP1 ; tracker.c:421      CMP16 RP0,RP1
.org 0x3675
    BNE +35 ; tracker.c:422      BNE L_51
.org 0x3677
    LD R0,[0x8198] ; tracker.c:424      LD R0,[c_62706D]
.org 0x367B
    LDI R1,0x00 ; tracker.c:425      LDI R1,0
.org 0x367E
    LDI16 RP1,0x00F0 ; tracker.c:426      LDI16 RP1,0x00F0
.org 0x3682
    CMP16 RP0,RP1 ; tracker.c:427      CMP16 RP0,RP1
.org 0x3684
    LDI16 RP0,0x0001 ; tracker.c:428      LDI16 RP0,1
.org 0x3688
    BLT +4 ; tracker.c:429      BLT +4
.org 0x368A
    LDI16 RP0,0x0000 ; tracker.c:430      LDI16 RP0,0
.org 0x368E
    OR R0,R1 ; tracker.c:431      OR R0,R1
.org 0x3690
    LDI16 RP0,0x0000 ; tracker.c:432      LDI16 RP0,0
.org 0x3694
    BEQ +2 ; tracker.c:433      BEQ +2
.org 0x3696
    INC16 RP0 ; tracker.c:434      INC16 RP0
.org 0x3698
    JR +4 ; tracker.c:435      JR L_52
.org 0x369A
    LDI16 RP0,0x0000 ; tracker.c:437      LDI16 RP0,0
.org 0x369E
    OR R0,R1 ; tracker.c:439      OR R0,R1
.org 0x36A0
    BEQ +23 ; tracker.c:440      BEQ L_49
.org 0x36A2
    LD R0,[0x8198] ; tracker.c:442      LD R0,[c_62706D]
.org 0x36A6
    LDI R1,0x00 ; tracker.c:443      LDI R1,0
.org 0x36A9
    LDI16 RP1,0x0005 ; tracker.c:444      LDI16 RP1,0x0005
.org 0x36AD
    ADD16 RP0,RP1 ; tracker.c:445      ADD16 RP0,RP1
.org 0x36AF
    LDI R1,0x00 ; tracker.c:446      LDI R1,0
.org 0x36B2
    ST [0x8198],R0 ; tracker.c:447      ST [c_62706D+0],R0
.org 0x36B6
    JMP 0x393A ; tracker.c:448      JMP L_50
.org 0x36B9
    LDXI R0,[RP3+0] ; tracker.c:450      LDXI R0,[RP3+0]
.org 0x36BC
    LDI R1,0x00 ; tracker.c:451      LDI R1,0
.org 0x36BF
    LDI16 RP1,0x0066 ; tracker.c:452      LDI16 RP1,0x0066
.org 0x36C3
    CMP16 RP0,RP1 ; tracker.c:453      CMP16 RP0,RP1
.org 0x36C5
    BNE +119 ; tracker.c:454      BNE L_53
.org 0x36C7
    LDI16 RP0,0xE000 ; tracker.c:456      LDI16 RP0,0xE000
.org 0x36CB
    PUSH16 RP0 ; tracker.c:457      PUSH16 RP0
.org 0x36CD
    LD R0,[0x80FB] ; tracker.c:458      LD R0,[c_656469745F7061747465726E]
.org 0x36D1
    LDI R1,0x00 ; tracker.c:459      LDI R1,0
.org 0x36D4
    MOV R1,R0 ; tracker.c:460      MOV R1,R0
.org 0x36D6
    LDI R0,0x00 ; tracker.c:461      LDI R0,0
.org 0x36D9
    SHL R0 ; tracker.c:462      SHL R0
.org 0x36DB
    RCL R1 ; tracker.c:463      RCL R1
.org 0x36DD
    MOV16 RP1,RP0 ; tracker.c:464      MOV16 RP1,RP0
.org 0x36DF
    POP16 RP0 ; tracker.c:465      POP16 RP0
.org 0x36E1
    ADD16 RP0,RP1 ; tracker.c:466      ADD16 RP0,RP1
.org 0x36E3
    PUSH16 RP0 ; tracker.c:467      PUSH16 RP0
.org 0x36E5
    LD R0,[0x8195] ; tracker.c:468      LD R0,[c_726F77]
.org 0x36E9
    LDI R1,0x00 ; tracker.c:469      LDI R1,0
.org 0x36EC
    SHL R0 ; tracker.c:470      SHL R0
.org 0x36EE
    RCL R1 ; tracker.c:471      RCL R1
.org 0x36F0
    SHL R0 ; tracker.c:472      SHL R0
.org 0x36F2
    RCL R1 ; tracker.c:473      RCL R1
.org 0x36F4
    SHL R0 ; tracker.c:474      SHL R0
.org 0x36F6
    RCL R1 ; tracker.c:475      RCL R1
.org 0x36F8
    LD R2,[0x8196] ; tracker.c:476      LD R2,[c_6368616E6E656C]
.org 0x36FC
    LDI R3,0x00 ; tracker.c:477      LDI R3,0
.org 0x36FF
    ADD16 RP0,RP1 ; tracker.c:478      ADD16 RP0,RP1
.org 0x3701
    MOV16 RP1,RP0 ; tracker.c:479      MOV16 RP1,RP0
.org 0x3703
    POP16 RP0 ; tracker.c:480      POP16 RP0
.org 0x3705
    ADD16 RP0,RP1 ; tracker.c:481      ADD16 RP0,RP1
.org 0x3707
    PUSH16 RP0 ; tracker.c:482      PUSH16 RP0
.org 0x3709
    LDI16 RP0,0x0000 ; tracker.c:483      LDI16 RP0,0x0000
.org 0x370D
    LDI R1,0x00 ; tracker.c:484      LDI R1,0
.org 0x3710
    POP16 RP1 ; tracker.c:485      POP16 RP1
.org 0x3712
    STX [RP1],R0 ; tracker.c:486      STX [RP1],R0
.org 0x3714
    LD R0,[0x8196] ; tracker.c:487      LD R0,[c_6368616E6E656C]
.org 0x3718
    LDI R1,0x00 ; tracker.c:488      LDI R1,0
.org 0x371B
    LDI R1,0x00 ; tracker.c:489      LDI R1,0
.org 0x371E
    PUSH16 RP0 ; tracker.c:490      PUSH16 RP0
.org 0x3720
    CALL 0x302A ; tracker.c:491      CALL c_6B696C6C5F766F696365
.org 0x3723
    ADJSP +2 ; tracker.c:492      ADJSP +2
.org 0x3725
    LD R0,[0x8195] ; tracker.c:493      LD R0,[c_726F77]
.org 0x3729
    LDI R1,0x00 ; tracker.c:494      LDI R1,0
.org 0x372C
    INC16 RP0 ; tracker.c:495      INC16 RP0
.org 0x372E
    ANDI R0,0x3F ; tracker.c:496      ANDI R0,63
.org 0x3731
    LDI R1,0x00 ; tracker.c:497      LDI R1,0
.org 0x3734
    LDI R1,0x00 ; tracker.c:498      LDI R1,0
.org 0x3737
    ST [0x8195],R0 ; tracker.c:499      ST [c_726F77+0],R0
.org 0x373B
    JMP 0x393A ; tracker.c:501      JMP L_54
.org 0x373E
    LDI16 RP0,0x00FF ; tracker.c:503      LDI16 RP0,0x00FF
.org 0x3742
    LDI R1,0x00 ; tracker.c:504      LDI R1,0
.org 0x3745
    STXI [RP3+2],R0 ; tracker.c:505      STXI [RP3+2],R0
.org 0x3748
    LDXI R0,[RP3+0] ; tracker.c:506      LDXI R0,[RP3+0]
.org 0x374B
    LDI R1,0x00 ; tracker.c:507      LDI R1,0
.org 0x374E
    LDI16 RP1,0x001A ; tracker.c:508      LDI16 RP1,0x001A
.org 0x3752
    CMP16 RP0,RP1 ; tracker.c:509      CMP16 RP0,RP1
.org 0x3754
    BNE +10 ; tracker.c:510      BNE L_57
.org 0x3756
    LDI16 RP0,0x0000 ; tracker.c:512      LDI16 RP0,0x0000
.org 0x375A
    LDI R1,0x00 ; tracker.c:513      LDI R1,0
.org 0x375D
    STXI [RP3+2],R0 ; tracker.c:514      STXI [RP3+2],R0
.org 0x3760
    LDXI R0,[RP3+0] ; tracker.c:516      LDXI R0,[RP3+0]
.org 0x3763
    LDI R1,0x00 ; tracker.c:517      LDI R1,0
.org 0x3766
    LDI16 RP1,0x001B ; tracker.c:518      LDI16 RP1,0x001B
.org 0x376A
    CMP16 RP0,RP1 ; tracker.c:519      CMP16 RP0,RP1
.org 0x376C
    BNE +10 ; tracker.c:520      BNE L_59
.org 0x376E
    LDI16 RP0,0x0001 ; tracker.c:522      LDI16 RP0,0x0001
.org 0x3772
    LDI R1,0x00 ; tracker.c:523      LDI R1,0
.org 0x3775
    STXI [RP3+2],R0 ; tracker.c:524      STXI [RP3+2],R0
.org 0x3778
    LDXI R0,[RP3+0] ; tracker.c:526      LDXI R0,[RP3+0]
.org 0x377B
    LDI R1,0x00 ; tracker.c:527      LDI R1,0
.org 0x377E
    LDI16 RP1,0x0022 ; tracker.c:528      LDI16 RP1,0x0022
.org 0x3782
    CMP16 RP0,RP1 ; tracker.c:529      CMP16 RP0,RP1
.org 0x3784
    BNE +10 ; tracker.c:530      BNE L_61
.org 0x3786
    LDI16 RP0,0x0002 ; tracker.c:532      LDI16 RP0,0x0002
.org 0x378A
    LDI R1,0x00 ; tracker.c:533      LDI R1,0
.org 0x378D
    STXI [RP3+2],R0 ; tracker.c:534      STXI [RP3+2],R0
.org 0x3790
    LDXI R0,[RP3+0] ; tracker.c:536      LDXI R0,[RP3+0]
.org 0x3793
    LDI R1,0x00 ; tracker.c:537      LDI R1,0
.org 0x3796
    LDI16 RP1,0x0023 ; tracker.c:538      LDI16 RP1,0x0023
.org 0x379A
    CMP16 RP0,RP1 ; tracker.c:539      CMP16 RP0,RP1
.org 0x379C
    BNE +10 ; tracker.c:540      BNE L_63
.org 0x379E
    LDI16 RP0,0x0003 ; tracker.c:542      LDI16 RP0,0x0003
.org 0x37A2
    LDI R1,0x00 ; tracker.c:543      LDI R1,0
.org 0x37A5
    STXI [RP3+2],R0 ; tracker.c:544      STXI [RP3+2],R0
.org 0x37A8
    LDXI R0,[RP3+0] ; tracker.c:546      LDXI R0,[RP3+0]
.org 0x37AB
    LDI R1,0x00 ; tracker.c:547      LDI R1,0
.org 0x37AE
    LDI16 RP1,0x0021 ; tracker.c:548      LDI16 RP1,0x0021
.org 0x37B2
    CMP16 RP0,RP1 ; tracker.c:549      CMP16 RP0,RP1
.org 0x37B4
    BNE +10 ; tracker.c:550      BNE L_65
.org 0x37B6
    LDI16 RP0,0x0004 ; tracker.c:552      LDI16 RP0,0x0004
.org 0x37BA
    LDI R1,0x00 ; tracker.c:553      LDI R1,0
.org 0x37BD
    STXI [RP3+2],R0 ; tracker.c:554      STXI [RP3+2],R0
.org 0x37C0
    LDXI R0,[RP3+0] ; tracker.c:556      LDXI R0,[RP3+0]
.org 0x37C3
    LDI R1,0x00 ; tracker.c:557      LDI R1,0
.org 0x37C6
    LDI16 RP1,0x002A ; tracker.c:558      LDI16 RP1,0x002A
.org 0x37CA
    CMP16 RP0,RP1 ; tracker.c:559      CMP16 RP0,RP1
.org 0x37CC
    BNE +10 ; tracker.c:560      BNE L_67
.org 0x37CE
    LDI16 RP0,0x0005 ; tracker.c:562      LDI16 RP0,0x0005
.org 0x37D2
    LDI R1,0x00 ; tracker.c:563      LDI R1,0
.org 0x37D5
    STXI [RP3+2],R0 ; tracker.c:564      STXI [RP3+2],R0
.org 0x37D8
    LDXI R0,[RP3+0] ; tracker.c:566      LDXI R0,[RP3+0]
.org 0x37DB
    LDI R1,0x00 ; tracker.c:567      LDI R1,0
.org 0x37DE
    LDI16 RP1,0x0034 ; tracker.c:568      LDI16 RP1,0x0034
.org 0x37E2
    CMP16 RP0,RP1 ; tracker.c:569      CMP16 RP0,RP1
.org 0x37E4
    BNE +10 ; tracker.c:570      BNE L_69
.org 0x37E6
    LDI16 RP0,0x0006 ; tracker.c:572      LDI16 RP0,0x0006
.org 0x37EA
    LDI R1,0x00 ; tracker.c:573      LDI R1,0
.org 0x37ED
    STXI [RP3+2],R0 ; tracker.c:574      STXI [RP3+2],R0
.org 0x37F0
    LDXI R0,[RP3+0] ; tracker.c:576      LDXI R0,[RP3+0]
.org 0x37F3
    LDI R1,0x00 ; tracker.c:577      LDI R1,0
.org 0x37F6
    LDI16 RP1,0x0032 ; tracker.c:578      LDI16 RP1,0x0032
.org 0x37FA
    CMP16 RP0,RP1 ; tracker.c:579      CMP16 RP0,RP1
.org 0x37FC
    BNE +10 ; tracker.c:580      BNE L_71
.org 0x37FE
    LDI16 RP0,0x0007 ; tracker.c:582      LDI16 RP0,0x0007
.org 0x3802
    LDI R1,0x00 ; tracker.c:583      LDI R1,0
.org 0x3805
    STXI [RP3+2],R0 ; tracker.c:584      STXI [RP3+2],R0
.org 0x3808
    LDXI R0,[RP3+0] ; tracker.c:586      LDXI R0,[RP3+0]
.org 0x380B
    LDI R1,0x00 ; tracker.c:587      LDI R1,0
.org 0x380E
    LDI16 RP1,0x0033 ; tracker.c:588      LDI16 RP1,0x0033
.org 0x3812
    CMP16 RP0,RP1 ; tracker.c:589      CMP16 RP0,RP1
.org 0x3814
    BNE +10 ; tracker.c:590      BNE L_73
.org 0x3816
    LDI16 RP0,0x0008 ; tracker.c:592      LDI16 RP0,0x0008
.org 0x381A
    LDI R1,0x00 ; tracker.c:593      LDI R1,0
.org 0x381D
    STXI [RP3+2],R0 ; tracker.c:594      STXI [RP3+2],R0
.org 0x3820
    LDXI R0,[RP3+0] ; tracker.c:596      LDXI R0,[RP3+0]
.org 0x3823
    LDI R1,0x00 ; tracker.c:597      LDI R1,0
.org 0x3826
    LDI16 RP1,0x0031 ; tracker.c:598      LDI16 RP1,0x0031
.org 0x382A
    CMP16 RP0,RP1 ; tracker.c:599      CMP16 RP0,RP1
.org 0x382C
    BNE +10 ; tracker.c:600      BNE L_75
.org 0x382E
    LDI16 RP0,0x0009 ; tracker.c:602      LDI16 RP0,0x0009
.org 0x3832
    LDI R1,0x00 ; tracker.c:603      LDI R1,0
.org 0x3835
    STXI [RP3+2],R0 ; tracker.c:604      STXI [RP3+2],R0
.org 0x3838
    LDXI R0,[RP3+0] ; tracker.c:606      LDXI R0,[RP3+0]
.org 0x383B
    LDI R1,0x00 ; tracker.c:607      LDI R1,0
.org 0x383E
    LDI16 RP1,0x003B ; tracker.c:608      LDI16 RP1,0x003B
.org 0x3842
    CMP16 RP0,RP1 ; tracker.c:609      CMP16 RP0,RP1
.org 0x3844
    BNE +10 ; tracker.c:610      BNE L_77
.org 0x3846
    LDI16 RP0,0x000A ; tracker.c:612      LDI16 RP0,0x000A
.org 0x384A
    LDI R1,0x00 ; tracker.c:613      LDI R1,0
.org 0x384D
    STXI [RP3+2],R0 ; tracker.c:614      STXI [RP3+2],R0
.org 0x3850
    LDXI R0,[RP3+0] ; tracker.c:616      LDXI R0,[RP3+0]
.org 0x3853
    LDI R1,0x00 ; tracker.c:617      LDI R1,0
.org 0x3856
    LDI16 RP1,0x003A ; tracker.c:618      LDI16 RP1,0x003A
.org 0x385A
    CMP16 RP0,RP1 ; tracker.c:619      CMP16 RP0,RP1
.org 0x385C
    BNE +10 ; tracker.c:620      BNE L_79
.org 0x385E
    LDI16 RP0,0x000B ; tracker.c:622      LDI16 RP0,0x000B
.org 0x3862
    LDI R1,0x00 ; tracker.c:623      LDI R1,0
.org 0x3865
    STXI [RP3+2],R0 ; tracker.c:624      STXI [RP3+2],R0
.org 0x3868
    LDXI R0,[RP3+2] ; tracker.c:626      LDXI R0,[RP3+2]
.org 0x386B
    LDI R1,0x00 ; tracker.c:627      LDI R1,0
.org 0x386E
    LDI16 RP1,0x00FF ; tracker.c:628      LDI16 RP1,0x00FF
.org 0x3872
    CMP16 RP0,RP1 ; tracker.c:629      CMP16 RP0,RP1
.org 0x3874
    BNE +3 ; tracker.c:630      BNE +3
.org 0x3876
    JMP 0x393A ; tracker.c:631      JMP L_81
.org 0x3879
    LDI16 RP0,0x0001 ; tracker.c:632      LDI16 RP0,0x0001
.org 0x387D
    PUSH16 RP0 ; tracker.c:633      PUSH16 RP0
.org 0x387F
    LD R0,[0x8197] ; tracker.c:634      LD R0,[c_6F6374617665]
.org 0x3883
    LDI R1,0x00 ; tracker.c:635      LDI R1,0
.org 0x3886
    LDI16 RP1,0x000C ; tracker.c:636      LDI16 RP1,0x000C
.org 0x388A
    CALL 0x3948 ; tracker.c:637      CALL __mul
.org 0x388D
    MOV16 RP1,RP0 ; tracker.c:638      MOV16 RP1,RP0
.org 0x388F
    POP16 RP0 ; tracker.c:639      POP16 RP0
.org 0x3891
    ADD16 RP0,RP1 ; tracker.c:640      ADD16 RP0,RP1
.org 0x3893
    LDXI R2,[RP3+2] ; tracker.c:641      LDXI R2,[RP3+2]
.org 0x3896
    LDI R3,0x00 ; tracker.c:642      LDI R3,0
.org 0x3899
    ADD16 RP0,RP1 ; tracker.c:643      ADD16 RP0,RP1
.org 0x389B
    LDI R1,0x00 ; tracker.c:644      LDI R1,0
.org 0x389E
    LDI R1,0x00 ; tracker.c:645      LDI R1,0
.org 0x38A1
    STXI [RP3+2],R0 ; tracker.c:646      STXI [RP3+2],R0
.org 0x38A4
    LD R0,[0x8195] ; tracker.c:647      LD R0,[c_726F77]
.org 0x38A8
    LDI R1,0x00 ; tracker.c:648      LDI R1,0
.org 0x38AB
    SHL R0 ; tracker.c:649      SHL R0
.org 0x38AD
    RCL R1 ; tracker.c:650      RCL R1
.org 0x38AF
    SHL R0 ; tracker.c:651      SHL R0
.org 0x38B1
    RCL R1 ; tracker.c:652      RCL R1
.org 0x38B3
    SHL R0 ; tracker.c:653      SHL R0
.org 0x38B5
    RCL R1 ; tracker.c:654      RCL R1
.org 0x38B7
    LD R2,[0x8196] ; tracker.c:655      LD R2,[c_6368616E6E656C]
.org 0x38BB
    LDI R3,0x00 ; tracker.c:656      LDI R3,0
.org 0x38BE
    ADD16 RP0,RP1 ; tracker.c:657      ADD16 RP0,RP1
.org 0x38C0
    STXI16 [RP3+3],RP0 ; tracker.c:658      STXI16 [RP3+3],RP0
.org 0x38C3
    LDI16 RP0,0xE000 ; tracker.c:659      LDI16 RP0,0xE000
.org 0x38C7
    PUSH16 RP0 ; tracker.c:660      PUSH16 RP0
.org 0x38C9
    LD R0,[0x80FB] ; tracker.c:661      LD R0,[c_656469745F7061747465726E]
.org 0x38CD
    LDI R1,0x00 ; tracker.c:662      LDI R1,0
.org 0x38D0
    MOV R1,R0 ; tracker.c:663      MOV R1,R0
.org 0x38D2
    LDI R0,0x00 ; tracker.c:664      LDI R0,0
.org 0x38D5
    SHL R0 ; tracker.c:665      SHL R0
.org 0x38D7
    RCL R1 ; tracker.c:666      RCL R1
.org 0x38D9
    MOV16 RP1,RP0 ; tracker.c:667      MOV16 RP1,RP0
.org 0x38DB
    POP16 RP0 ; tracker.c:668      POP16 RP0
.org 0x38DD
    ADD16 RP0,RP1 ; tracker.c:669      ADD16 RP0,RP1
.org 0x38DF
    LDXI16 RP1,[RP3+3] ; tracker.c:670      LDXI16 RP1,[RP3+3]
.org 0x38E2
    ADD16 RP0,RP1 ; tracker.c:671      ADD16 RP0,RP1
.org 0x38E4
    PUSH16 RP0 ; tracker.c:672      PUSH16 RP0
.org 0x38E6
    LDXI R0,[RP3+2] ; tracker.c:673      LDXI R0,[RP3+2]
.org 0x38E9
    LDI R1,0x00 ; tracker.c:674      LDI R1,0
.org 0x38EC
    LDI R1,0x00 ; tracker.c:675      LDI R1,0
.org 0x38EF
    POP16 RP1 ; tracker.c:676      POP16 RP1
.org 0x38F1
    STX [RP1],R0 ; tracker.c:677      STX [RP1],R0
.org 0x38F3
    LD R0,[0x8199] ; tracker.c:678      LD R0,[c_706C6179696E67]
.org 0x38F7
    LDI R1,0x00 ; tracker.c:679      LDI R1,0
.org 0x38FA
    OR R0,R1 ; tracker.c:680      OR R0,R1
.org 0x38FC
    LDI16 RP0,0x0000 ; tracker.c:681      LDI16 RP0,0
.org 0x3900
    BNE +2 ; tracker.c:682      BNE +2
.org 0x3902
    INC16 RP0 ; tracker.c:683      INC16 RP0
.org 0x3904
    OR R0,R1 ; tracker.c:684      OR R0,R1
.org 0x3906
    BEQ +28 ; tracker.c:685      BEQ L_84
.org 0x3908
    LD R0,[0x8196] ; tracker.c:687      LD R0,[c_6368616E6E656C]
.org 0x390C
    LDI R1,0x00 ; tracker.c:688      LDI R1,0
.org 0x390F
    LDI R1,0x00 ; tracker.c:689      LDI R1,0
.org 0x3912
    PUSH16 RP0 ; tracker.c:690      PUSH16 RP0
.org 0x3914
    LDXI R0,[RP3+2] ; tracker.c:691      LDXI R0,[RP3+2]
.org 0x3917
    LDI R1,0x00 ; tracker.c:692      LDI R1,0
.org 0x391A
    LDI R1,0x00 ; tracker.c:693      LDI R1,0
.org 0x391D
    PUSH16 RP0 ; tracker.c:694      PUSH16 RP0
.org 0x391F
    CALL 0x2F41 ; tracker.c:695      CALL c_7468656D655F6E6F7465
.org 0x3922
    ADJSP +4 ; tracker.c:696      ADJSP +4
.org 0x3924
    LD R0,[0x8195] ; tracker.c:698      LD R0,[c_726F77]
.org 0x3928
    LDI R1,0x00 ; tracker.c:699      LDI R1,0
.org 0x392B
    INC16 RP0 ; tracker.c:700      INC16 RP0
.org 0x392D
    ANDI R0,0x3F ; tracker.c:701      ANDI R0,63
.org 0x3930
    LDI R1,0x00 ; tracker.c:702      LDI R1,0
.org 0x3933
    LDI R1,0x00 ; tracker.c:703      LDI R1,0
.org 0x3936
    ST [0x8195],R0 ; tracker.c:704      ST [c_726F77+0],R0
.org 0x393A
    LDI16 RP0,0x0000 ; tracker.c:719      LDI16 RP0,0
.org 0x393E
    LDI16 RP1,0x000A ; tracker.c:721      LDI16 RP1,10
.org 0x3942
    ADD16 RP3,RP1 ; tracker.c:722      ADD16 RP3,RP1
.org 0x3944
    RET ; tracker.c:723      RET
.org 0x3945
    HALT ; tracker.c:725      HALT
.org 0x3946
    JR -3 ; tracker.c:726      JR __frame_fault
.org 0x3948
    LDI16 RP2,0x0000 ; tracker.c:729      LDI16 RP2,0
.org 0x394C
    SHR R3 ; tracker.c:731      SHR R3
.org 0x394E
    RCR R2 ; tracker.c:732      RCR R2
.org 0x3950
    BCC +2 ; tracker.c:733      BCC __mul_next
.org 0x3952
    ADD16 RP2,RP0 ; tracker.c:734      ADD16 RP2,RP0
.org 0x3954
    ADD16 RP0,RP0 ; tracker.c:736      ADD16 RP0,RP0
.org 0x3956
    TEST R3,R3 ; tracker.c:737      TEST R3,R3
.org 0x3958
    BNE -14 ; tracker.c:738      BNE __mul_loop
.org 0x395A
    TEST R2,R2 ; tracker.c:739      TEST R2,R2
.org 0x395C
    BNE -18 ; tracker.c:740      BNE __mul_loop
.org 0x395E
    MOV16 RP0,RP2 ; tracker.c:741      MOV16 RP0,RP2
.org 0x3960
    RET ; tracker.c:742      RET
.org 0x3961
    LDI16 RP0,0x00FF ; ui.c:44      LDI16 RP0,0x00FF
.org 0x3965
    LDI R1,0x00 ; ui.c:45      LDI R1,0
.org 0x3968
    ST [0x819B],R0 ; ui.c:46      ST [c_6C6173747061747465726E+0],R0
.org 0x396C
    LDI16 RP0,0x00FF ; ui.c:47      LDI16 RP0,0x00FF
.org 0x3970
    LDI R1,0x00 ; ui.c:48      LDI R1,0
.org 0x3973
    ST [0x819C],R0 ; ui.c:49      ST [c_6C617374726F77+0],R0
.org 0x3977
    LDI16 RP0,0x00FF ; ui.c:50      LDI16 RP0,0x00FF
.org 0x397B
    LDI R1,0x00 ; ui.c:51      LDI R1,0
.org 0x397E
    ST [0x819D],R0 ; ui.c:52      ST [c_6C6173746368616E6E656C+0],R0
.org 0x3982
    LDI16 RP0,0x00FF ; ui.c:53      LDI16 RP0,0x00FF
.org 0x3986
    LDI R1,0x00 ; ui.c:54      LDI R1,0
.org 0x3989
    ST [0x819E],R0 ; ui.c:55      ST [c_6C617374706C6179+0],R0
.org 0x398D
    LDI16 RP0,0x00FF ; ui.c:56      LDI16 RP0,0x00FF
.org 0x3991
    LDI R1,0x00 ; ui.c:57      LDI R1,0
.org 0x3994
    ST [0x819F],R0 ; ui.c:58      ST [c_6C617374706C6179696E67+0],R0
.org 0x3998
    LDI16 RP0,0x00FF ; ui.c:59      LDI16 RP0,0x00FF
.org 0x399C
    LDI R1,0x00 ; ui.c:60      LDI R1,0
.org 0x399F
    ST [0x81A0],R0 ; ui.c:61      ST [c_6C6173746F6374+0],R0
.org 0x39A3
    LDI16 RP0,0x00FF ; ui.c:62      LDI16 RP0,0x00FF
.org 0x39A7
    LDI R1,0x00 ; ui.c:63      LDI R1,0
.org 0x39AA
    ST [0x81A1],R0 ; ui.c:64      ST [c_6C61737462706D+0],R0
.org 0x39AE
    LDI16 RP0,0x81A2 ; ui.c:66      LDI16 RP0,c_6E616D6573
.org 0x39B2
    LDI16 RP1,0x4488 ; ui.c:67      LDI16 RP1,init_0
.org 0x39B6
    LDI16 RP2,0x0018 ; ui.c:68      LDI16 RP2,24
.org 0x39BA
    PUSH16 RP3 ; ui.c:69      PUSH16 RP3
.org 0x39BC
    LDX R6,[RP1] ; ui.c:71      LDX R6,[RP1]
.org 0x39BE
    STX [RP0],R6 ; ui.c:72      STX [RP0],R6
.org 0x39C0
    INC16 RP0 ; ui.c:73      INC16 RP0
.org 0x39C2
    INC16 RP1 ; ui.c:74      INC16 RP1
.org 0x39C4
    DEC16 RP2 ; ui.c:75      DEC16 RP2
.org 0x39C6
    BNE -12 ; ui.c:76      BNE L_1
.org 0x39C8
    POP16 RP3 ; ui.c:77      POP16 RP3
.org 0x39CA
    RET ; ui.c:78      RET
.org 0x39CB
    LDI16 RP1,0x000E ; ui.c:82      LDI16 RP1,14
.org 0x39CF
    SUB16 RP3,RP1 ; ui.c:83      SUB16 RP3,RP1
.org 0x39D1
    LDI16 RP1,0xA000 ; ui.c:84      LDI16 RP1,0xA000
.org 0x39D5
    CMP16 RP3,RP1 ; ui.c:85      CMP16 RP3,RP1
.org 0x39D7
    BHS +3 ; ui.c:86      BHS +3
.org 0x39D9
    JMP 0x4370 ; ui.c:87      JMP __frame_fault
.org 0x39DC
    LDI16 RP0,0x0001 ; ui.c:91      LDI16 RP0,0x0001
.org 0x39E0
    LDI R1,0x00 ; ui.c:92      LDI R1,0
.org 0x39E3
    PUSH16 RP0 ; ui.c:93      PUSH16 RP0
.org 0x39E5
    LDI16 RP0,0x0000 ; ui.c:94      LDI16 RP0,0x0000
.org 0x39E9
    LDI R1,0x00 ; ui.c:95      LDI R1,0
.org 0x39EC
    PUSH16 RP0 ; ui.c:96      PUSH16 RP0
.org 0x39EE
    LDI16 RP0,0x43D0 ; ui.c:97      LDI16 RP0,str_0
.org 0x39F2
    PUSH16 RP0 ; ui.c:98      PUSH16 RP0
.org 0x39F4
    CALL 0x45E1 ; ui.c:99      CALL c_746578745F6174
.org 0x39F7
    ADJSP +6 ; ui.c:100      ADJSP +6
.org 0x39F9
    LDI16 RP0,0x0001 ; ui.c:101      LDI16 RP0,0x0001
.org 0x39FD
    LDI R1,0x00 ; ui.c:102      LDI R1,0
.org 0x3A00
    PUSH16 RP0 ; ui.c:103      PUSH16 RP0
.org 0x3A02
    LDI16 RP0,0x0002 ; ui.c:104      LDI16 RP0,0x0002
.org 0x3A06
    LDI R1,0x00 ; ui.c:105      LDI R1,0
.org 0x3A09
    PUSH16 RP0 ; ui.c:106      PUSH16 RP0
.org 0x3A0B
    LDI16 RP0,0x43E2 ; ui.c:107      LDI16 RP0,str_1
.org 0x3A0F
    PUSH16 RP0 ; ui.c:108      PUSH16 RP0
.org 0x3A11
    CALL 0x45E1 ; ui.c:109      CALL c_746578745F6174
.org 0x3A14
    ADJSP +6 ; ui.c:110      ADJSP +6
.org 0x3A16
    LDI16 RP0,0x000A ; ui.c:111      LDI16 RP0,0x000A
.org 0x3A1A
    LDI R1,0x00 ; ui.c:112      LDI R1,0
.org 0x3A1D
    PUSH16 RP0 ; ui.c:113      PUSH16 RP0
.org 0x3A1F
    LDI16 RP0,0x0002 ; ui.c:114      LDI16 RP0,0x0002
.org 0x3A23
    LDI R1,0x00 ; ui.c:115      LDI R1,0
.org 0x3A26
    PUSH16 RP0 ; ui.c:116      PUSH16 RP0
.org 0x3A28
    LDI16 RP0,0x43E6 ; ui.c:117      LDI16 RP0,str_2
.org 0x3A2C
    PUSH16 RP0 ; ui.c:118      PUSH16 RP0
.org 0x3A2E
    CALL 0x45E1 ; ui.c:119      CALL c_746578745F6174
.org 0x3A31
    ADJSP +6 ; ui.c:120      ADJSP +6
.org 0x3A33
    LDI16 RP0,0x0001 ; ui.c:121      LDI16 RP0,0x0001
.org 0x3A37
    LDI R1,0x00 ; ui.c:122      LDI R1,0
.org 0x3A3A
    PUSH16 RP0 ; ui.c:123      PUSH16 RP0
.org 0x3A3C
    LDI16 RP0,0x0004 ; ui.c:124      LDI16 RP0,0x0004
.org 0x3A40
    LDI R1,0x00 ; ui.c:125      LDI R1,0
.org 0x3A43
    PUSH16 RP0 ; ui.c:126      PUSH16 RP0
.org 0x3A45
    LDI16 RP0,0x43EA ; ui.c:127      LDI16 RP0,str_3
.org 0x3A49
    PUSH16 RP0 ; ui.c:128      PUSH16 RP0
.org 0x3A4B
    CALL 0x45E1 ; ui.c:129      CALL c_746578745F6174
.org 0x3A4E
    ADJSP +6 ; ui.c:130      ADJSP +6
.org 0x3A50
    LDI16 RP0,0x0000 ; ui.c:131      LDI16 RP0,0x0000
.org 0x3A54
    LDI R1,0x00 ; ui.c:132      LDI R1,0
.org 0x3A57
    STXI [RP3+0],R0 ; ui.c:133      STXI [RP3+0],R0
.org 0x3A5A
    JR +82 ; ui.c:134      JR L_10
.org 0x3A5C
    LDI16 RP0,0x0005 ; ui.c:136      LDI16 RP0,0x0005
.org 0x3A60
    PUSH16 RP0 ; ui.c:137      PUSH16 RP0
.org 0x3A62
    LDXI R0,[RP3+0] ; ui.c:138      LDXI R0,[RP3+0]
.org 0x3A65
    LDI R1,0x00 ; ui.c:139      LDI R1,0
.org 0x3A68
    SHL R0 ; ui.c:140      SHL R0
.org 0x3A6A
    RCL R1 ; ui.c:141      RCL R1
.org 0x3A6C
    SHL R0 ; ui.c:142      SHL R0
.org 0x3A6E
    RCL R1 ; ui.c:143      RCL R1
.org 0x3A70
    MOV16 RP1,RP0 ; ui.c:144      MOV16 RP1,RP0
.org 0x3A72
    POP16 RP0 ; ui.c:145      POP16 RP0
.org 0x3A74
    ADD16 RP0,RP1 ; ui.c:146      ADD16 RP0,RP1
.org 0x3A76
    LDI R1,0x00 ; ui.c:147      LDI R1,0
.org 0x3A79
    LDI R1,0x00 ; ui.c:148      LDI R1,0
.org 0x3A7C
    PUSH16 RP0 ; ui.c:149      PUSH16 RP0
.org 0x3A7E
    LDI16 RP0,0x0004 ; ui.c:150      LDI16 RP0,0x0004
.org 0x3A82
    LDI R1,0x00 ; ui.c:151      LDI R1,0
.org 0x3A85
    PUSH16 RP0 ; ui.c:152      PUSH16 RP0
.org 0x3A87
    LDI16 RP0,0x003B ; ui.c:153      LDI16 RP0,0x003B
.org 0x3A8B
    LDXI R2,[RP3+0] ; ui.c:154      LDXI R2,[RP3+0]
.org 0x3A8E
    LDI R3,0x00 ; ui.c:155      LDI R3,0
.org 0x3A91
    ADD16 RP0,RP1 ; ui.c:156      ADD16 RP0,RP1
.org 0x3A93
    LDI R1,0x00 ; ui.c:157      LDI R1,0
.org 0x3A96
    LDI R1,0x00 ; ui.c:158      LDI R1,0
.org 0x3A99
    PUSH16 RP0 ; ui.c:159      PUSH16 RP0
.org 0x3A9B
    CALL 0x468B ; ui.c:160      CALL c_707574
.org 0x3A9E
    ADJSP +6 ; ui.c:161      ADJSP +6
.org 0x3AA0
    LDXI R0,[RP3+0] ; ui.c:163      LDXI R0,[RP3+0]
.org 0x3AA3
    LDI R1,0x00 ; ui.c:164      LDI R1,0
.org 0x3AA6
    INC16 RP0 ; ui.c:165      INC16 RP0
.org 0x3AA8
    LDI R1,0x00 ; ui.c:166      LDI R1,0
.org 0x3AAB
    STXI [RP3+0],R0 ; ui.c:167      STXI [RP3+0],R0
.org 0x3AAE
    LDXI R0,[RP3+0] ; ui.c:169      LDXI R0,[RP3+0]
.org 0x3AB1
    LDI R1,0x00 ; ui.c:170      LDI R1,0
.org 0x3AB4
    LDI16 RP1,0x0008 ; ui.c:171      LDI16 RP1,0x0008
.org 0x3AB8
    CMP16 RP0,RP1 ; ui.c:172      CMP16 RP0,RP1
.org 0x3ABA
    BLT -96 ; ui.c:173      BLT L_7
.org 0x3ABC
    LDI16 RP0,0x0001 ; ui.c:177      LDI16 RP0,0x0001
.org 0x3AC0
    LDI R1,0x00 ; ui.c:178      LDI R1,0
.org 0x3AC3
    PUSH16 RP0 ; ui.c:179      PUSH16 RP0
.org 0x3AC5
    LDI16 RP0,0x0018 ; ui.c:180      LDI16 RP0,0x0018
.org 0x3AC9
    LDI R1,0x00 ; ui.c:181      LDI R1,0
.org 0x3ACC
    PUSH16 RP0 ; ui.c:182      PUSH16 RP0
.org 0x3ACE
    LDI16 RP0,0x43EE ; ui.c:183      LDI16 RP0,str_4
.org 0x3AD2
    PUSH16 RP0 ; ui.c:184      PUSH16 RP0
.org 0x3AD4
    CALL 0x45E1 ; ui.c:185      CALL c_746578745F6174
.org 0x3AD7
    ADJSP +6 ; ui.c:186      ADJSP +6
.org 0x3AD9
    LDI16 RP0,0x0001 ; ui.c:187      LDI16 RP0,0x0001
.org 0x3ADD
    LDI R1,0x00 ; ui.c:188      LDI R1,0
.org 0x3AE0
    PUSH16 RP0 ; ui.c:189      PUSH16 RP0
.org 0x3AE2
    LDI16 RP0,0x0019 ; ui.c:190      LDI16 RP0,0x0019
.org 0x3AE6
    LDI R1,0x00 ; ui.c:191      LDI R1,0
.org 0x3AE9
    PUSH16 RP0 ; ui.c:192      PUSH16 RP0
.org 0x3AEB
    LDI16 RP0,0x440B ; ui.c:193      LDI16 RP0,str_5
.org 0x3AEF
    PUSH16 RP0 ; ui.c:194      PUSH16 RP0
.org 0x3AF1
    CALL 0x45E1 ; ui.c:195      CALL c_746578745F6174
.org 0x3AF4
    ADJSP +6 ; ui.c:196      ADJSP +6
.org 0x3AF6
    LDI16 RP0,0x0001 ; ui.c:197      LDI16 RP0,0x0001
.org 0x3AFA
    LDI R1,0x00 ; ui.c:198      LDI R1,0
.org 0x3AFD
    PUSH16 RP0 ; ui.c:199      PUSH16 RP0
.org 0x3AFF
    LDI16 RP0,0x001A ; ui.c:200      LDI16 RP0,0x001A
.org 0x3B03
    LDI R1,0x00 ; ui.c:201      LDI R1,0
.org 0x3B06
    PUSH16 RP0 ; ui.c:202      PUSH16 RP0
.org 0x3B08
    LDI16 RP0,0x4429 ; ui.c:203      LDI16 RP0,str_6
.org 0x3B0C
    PUSH16 RP0 ; ui.c:204      PUSH16 RP0
.org 0x3B0E
    CALL 0x45E1 ; ui.c:205      CALL c_746578745F6174
.org 0x3B11
    ADJSP +6 ; ui.c:206      ADJSP +6
.org 0x3B13
    LDI16 RP0,0x0001 ; ui.c:207      LDI16 RP0,0x0001
.org 0x3B17
    LDI R1,0x00 ; ui.c:208      LDI R1,0
.org 0x3B1A
    PUSH16 RP0 ; ui.c:209      PUSH16 RP0
.org 0x3B1C
    LDI16 RP0,0x001B ; ui.c:210      LDI16 RP0,0x001B
.org 0x3B20
    LDI R1,0x00 ; ui.c:211      LDI R1,0
.org 0x3B23
    PUSH16 RP0 ; ui.c:212      PUSH16 RP0
.org 0x3B25
    LDI16 RP0,0x4443 ; ui.c:213      LDI16 RP0,str_7
.org 0x3B29
    PUSH16 RP0 ; ui.c:214      PUSH16 RP0
.org 0x3B2B
    CALL 0x45E1 ; ui.c:215      CALL c_746578745F6174
.org 0x3B2E
    ADJSP +6 ; ui.c:216      ADJSP +6
.org 0x3B30
    LDI16 RP0,0x0012 ; ui.c:217      LDI16 RP0,0x0012
.org 0x3B34
    LDI R1,0x00 ; ui.c:218      LDI R1,0
.org 0x3B37
    PUSH16 RP0 ; ui.c:219      PUSH16 RP0
.org 0x3B39
    LDI16 RP0,0x0000 ; ui.c:220      LDI16 RP0,0x0000
.org 0x3B3D
    LDI R1,0x00 ; ui.c:221      LDI R1,0
.org 0x3B40
    PUSH16 RP0 ; ui.c:222      PUSH16 RP0
.org 0x3B42
    LDI16 RP0,0x445F ; ui.c:223      LDI16 RP0,str_8
.org 0x3B46
    PUSH16 RP0 ; ui.c:224      PUSH16 RP0
.org 0x3B48
    CALL 0x45E1 ; ui.c:225      CALL c_746578745F6174
.org 0x3B4B
    ADJSP +6 ; ui.c:226      ADJSP +6
.org 0x3B4D
    LDI16 RP0,0x0000 ; ui.c:227      LDI16 RP0,0x0000
.org 0x3B51
    LDI R1,0x00 ; ui.c:228      LDI R1,0
.org 0x3B54
    PUSH16 RP0 ; ui.c:229      PUSH16 RP0
.org 0x3B56
    LDI16 RP0,0x0003 ; ui.c:230      LDI16 RP0,0x0003
.org 0x3B5A
    LDI R1,0x00 ; ui.c:231      LDI R1,0
.org 0x3B5D
    PUSH16 RP0 ; ui.c:232      PUSH16 RP0
.org 0x3B5F
    LDI16 RP0,0x0028 ; ui.c:233      LDI16 RP0,0x0028
.org 0x3B63
    LDI R1,0x00 ; ui.c:234      LDI R1,0
.org 0x3B66
    PUSH16 RP0 ; ui.c:235      PUSH16 RP0
.org 0x3B68
    LDI16 RP0,0x0014 ; ui.c:236      LDI16 RP0,0x0014
.org 0x3B6C
    LDI R1,0x00 ; ui.c:237      LDI R1,0
.org 0x3B6F
    PUSH16 RP0 ; ui.c:238      PUSH16 RP0
.org 0x3B71
    CALL 0x4760 ; ui.c:239      CALL c_70616E656C
.org 0x3B74
    ADJSP +8 ; ui.c:240      ADJSP +8
.org 0x3B76
    LDI16 RP0,0x0000 ; ui.c:241      LDI16 RP0,0x0000
.org 0x3B7A
    LDI R1,0x00 ; ui.c:242      LDI R1,0
.org 0x3B7D
    PUSH16 RP0 ; ui.c:243      PUSH16 RP0
.org 0x3B7F
    LDI16 RP0,0x0017 ; ui.c:244      LDI16 RP0,0x0017
.org 0x3B83
    LDI R1,0x00 ; ui.c:245      LDI R1,0
.org 0x3B86
    PUSH16 RP0 ; ui.c:246      PUSH16 RP0
.org 0x3B88
    LDI16 RP0,0x0028 ; ui.c:247      LDI16 RP0,0x0028
.org 0x3B8C
    LDI R1,0x00 ; ui.c:248      LDI R1,0
.org 0x3B8F
    PUSH16 RP0 ; ui.c:249      PUSH16 RP0
.org 0x3B91
    LDI16 RP0,0x0006 ; ui.c:250      LDI16 RP0,0x0006
.org 0x3B95
    LDI R1,0x00 ; ui.c:251      LDI R1,0
.org 0x3B98
    PUSH16 RP0 ; ui.c:252      PUSH16 RP0
.org 0x3B9A
    CALL 0x4760 ; ui.c:253      CALL c_70616E656C
.org 0x3B9D
    ADJSP +8 ; ui.c:254      ADJSP +8
.org 0x3B9F
    LDI16 RP0,0x0001 ; ui.c:255      LDI16 RP0,0x0001
.org 0x3BA3
    LDI R1,0x00 ; ui.c:256      LDI R1,0
.org 0x3BA6
    PUSH16 RP0 ; ui.c:257      PUSH16 RP0
.org 0x3BA8
    LDI16 RP0,0x001C ; ui.c:258      LDI16 RP0,0x001C
.org 0x3BAC
    LDI R1,0x00 ; ui.c:259      LDI R1,0
.org 0x3BAF
    PUSH16 RP0 ; ui.c:260      PUSH16 RP0
.org 0x3BB1
    LDI16 RP0,0x4463 ; ui.c:261      LDI16 RP0,str_9
.org 0x3BB5
    PUSH16 RP0 ; ui.c:262      PUSH16 RP0
.org 0x3BB7
    CALL 0x45E1 ; ui.c:263      CALL c_746578745F6174
.org 0x3BBA
    ADJSP +6 ; ui.c:264      ADJSP +6
.org 0x3BBC
    LDI16 RP0,0x00FF ; ui.c:265      LDI16 RP0,0x00FF
.org 0x3BC0
    LDI R1,0x00 ; ui.c:266      LDI R1,0
.org 0x3BC3
    ST [0x819B],R0 ; ui.c:267      ST [c_6C6173747061747465726E+0],R0
.org 0x3BC7
    LDI16 RP0,0x00FF ; ui.c:268      LDI16 RP0,0x00FF
.org 0x3BCB
    LDI R1,0x00 ; ui.c:269      LDI R1,0
.org 0x3BCE
    ST [0x819C],R0 ; ui.c:270      ST [c_6C617374726F77+0],R0
.org 0x3BD2
    LDI16 RP0,0x00FF ; ui.c:271      LDI16 RP0,0x00FF
.org 0x3BD6
    LDI R1,0x00 ; ui.c:272      LDI R1,0
.org 0x3BD9
    ST [0x819D],R0 ; ui.c:273      ST [c_6C6173746368616E6E656C+0],R0
.org 0x3BDD
    LDI16 RP0,0x00FF ; ui.c:274      LDI16 RP0,0x00FF
.org 0x3BE1
    LDI R1,0x00 ; ui.c:275      LDI R1,0
.org 0x3BE4
    ST [0x819E],R0 ; ui.c:276      ST [c_6C617374706C6179+0],R0
.org 0x3BE8
    LDI16 RP0,0x00FF ; ui.c:277      LDI16 RP0,0x00FF
.org 0x3BEC
    LDI R1,0x00 ; ui.c:278      LDI R1,0
.org 0x3BEF
    ST [0x819F],R0 ; ui.c:279      ST [c_6C617374706C6179696E67+0],R0
.org 0x3BF3
    LDI16 RP0,0x00FF ; ui.c:280      LDI16 RP0,0x00FF
.org 0x3BF7
    LDI R1,0x00 ; ui.c:281      LDI R1,0
.org 0x3BFA
    ST [0x81A0],R0 ; ui.c:282      ST [c_6C6173746F6374+0],R0
.org 0x3BFE
    LDI16 RP0,0x00FF ; ui.c:283      LDI16 RP0,0x00FF
.org 0x3C02
    LDI R1,0x00 ; ui.c:284      LDI R1,0
.org 0x3C05
    ST [0x81A1],R0 ; ui.c:285      ST [c_6C61737462706D+0],R0
.org 0x3C09
    LDI16 RP0,0x0000 ; ui.c:287      LDI16 RP0,0
.org 0x3C0D
    LDI16 RP1,0x000E ; ui.c:289      LDI16 RP1,14
.org 0x3C11
    ADD16 RP3,RP1 ; ui.c:290      ADD16 RP3,RP1
.org 0x3C13
    RET ; ui.c:291      RET
.org 0x3C14
    LDI16 RP1,0x000C ; ui.c:295      LDI16 RP1,12
.org 0x3C18
    SUB16 RP3,RP1 ; ui.c:296      SUB16 RP3,RP1
.org 0x3C1A
    LDI16 RP1,0xA000 ; ui.c:297      LDI16 RP1,0xA000
.org 0x3C1E
    CMP16 RP3,RP1 ; ui.c:298      CMP16 RP3,RP1
.org 0x3C20
    BHS +3 ; ui.c:299      BHS +3
.org 0x3C22
    JMP 0x4370 ; ui.c:300      JMP __frame_fault
.org 0x3C25
    LD R0,[0x80FB] ; ui.c:305      LD R0,[c_656469745F7061747465726E]
.org 0x3C29
    LDI R1,0x00 ; ui.c:306      LDI R1,0
.org 0x3C2C
    LD R2,[0x819B] ; ui.c:307      LD R2,[c_6C6173747061747465726E]
.org 0x3C30
    LDI R3,0x00 ; ui.c:308      LDI R3,0
.org 0x3C33
    CMP16 RP0,RP1 ; ui.c:309      CMP16 RP0,RP1
.org 0x3C35
    BEQ +60 ; ui.c:310      BEQ L_16
.org 0x3C37
    LDI16 RP0,0x00FF ; ui.c:312      LDI16 RP0,0x00FF
.org 0x3C3B
    LDI R1,0x00 ; ui.c:313      LDI R1,0
.org 0x3C3E
    ST [0x819C],R0 ; ui.c:314      ST [c_6C617374726F77+0],R0
.org 0x3C42
    LD R0,[0x80FB] ; ui.c:315      LD R0,[c_656469745F7061747465726E]
.org 0x3C46
    LDI R1,0x00 ; ui.c:316      LDI R1,0
.org 0x3C49
    LDI R1,0x00 ; ui.c:317      LDI R1,0
.org 0x3C4C
    ST [0x819B],R0 ; ui.c:318      ST [c_6C6173747061747465726E+0],R0
.org 0x3C50
    LDI16 RP0,0x0016 ; ui.c:319      LDI16 RP0,0x0016
.org 0x3C54
    LDI R1,0x00 ; ui.c:320      LDI R1,0
.org 0x3C57
    PUSH16 RP0 ; ui.c:321      PUSH16 RP0
.org 0x3C59
    LDI16 RP0,0x0000 ; ui.c:322      LDI16 RP0,0x0000
.org 0x3C5D
    LDI R1,0x00 ; ui.c:323      LDI R1,0
.org 0x3C60
    PUSH16 RP0 ; ui.c:324      PUSH16 RP0
.org 0x3C62
    LD R0,[0x80FB] ; ui.c:325      LD R0,[c_656469745F7061747465726E]
.org 0x3C66
    LDI R1,0x00 ; ui.c:326      LDI R1,0
.org 0x3C69
    LDI R1,0x00 ; ui.c:327      LDI R1,0
.org 0x3C6C
    PUSH16 RP0 ; ui.c:328      PUSH16 RP0
.org 0x3C6E
    CALL 0x4030 ; ui.c:329      CALL c_646967697473
.org 0x3C71
    ADJSP +6 ; ui.c:330      ADJSP +6
.org 0x3C73
    LD R0,[0x8195] ; ui.c:333      LD R0,[c_726F77]
.org 0x3C77
    LDI R1,0x00 ; ui.c:334      LDI R1,0
.org 0x3C7A
    LD R2,[0x819C] ; ui.c:335      LD R2,[c_6C617374726F77]
.org 0x3C7E
    LDI R3,0x00 ; ui.c:336      LDI R3,0
.org 0x3C81
    CMP16 RP0,RP1 ; ui.c:337      CMP16 RP0,RP1
.org 0x3C83
    BNE +38 ; ui.c:338      BNE L_21
.org 0x3C85
    LD R0,[0x8196] ; ui.c:340      LD R0,[c_6368616E6E656C]
.org 0x3C89
    LDI R1,0x00 ; ui.c:341      LDI R1,0
.org 0x3C8C
    LD R2,[0x819D] ; ui.c:342      LD R2,[c_6C6173746368616E6E656C]
.org 0x3C90
    LDI R3,0x00 ; ui.c:343      LDI R3,0
.org 0x3C93
    CMP16 RP0,RP1 ; ui.c:344      CMP16 RP0,RP1
.org 0x3C95
    LDI16 RP0,0x0001 ; ui.c:345      LDI16 RP0,1
.org 0x3C99
    BNE +4 ; ui.c:346      BNE +4
.org 0x3C9B
    LDI16 RP0,0x0000 ; ui.c:347      LDI16 RP0,0
.org 0x3C9F
    OR R0,R1 ; ui.c:348      OR R0,R1
.org 0x3CA1
    LDI16 RP0,0x0000 ; ui.c:349      LDI16 RP0,0
.org 0x3CA5
    BEQ +2 ; ui.c:350      BEQ +2
.org 0x3CA7
    INC16 RP0 ; ui.c:351      INC16 RP0
.org 0x3CA9
    JR +4 ; ui.c:352      JR L_22
.org 0x3CAB
    LDI16 RP0,0x0001 ; ui.c:354      LDI16 RP0,1
.org 0x3CAF
    OR R0,R1 ; ui.c:356      OR R0,R1
.org 0x3CB1
    BNE +3 ; ui.c:357      BNE +3
.org 0x3CB3
    JMP 0x3EF2 ; ui.c:358      JMP L_19
.org 0x3CB6
    LD R0,[0x8195] ; ui.c:359      LD R0,[c_726F77]
.org 0x3CBA
    LDI R1,0x00 ; ui.c:360      LDI R1,0
.org 0x3CBD
    ANDI R0,0x30 ; ui.c:361      ANDI R0,48
.org 0x3CC0
    LDI R1,0x00 ; ui.c:362      LDI R1,0
.org 0x3CC3
    LDI R1,0x00 ; ui.c:363      LDI R1,0
.org 0x3CC6
    STXI [RP3+1],R0 ; ui.c:364      STXI [RP3+1],R0
.org 0x3CC9
    LD R0,[0x819C] ; ui.c:365      LD R0,[c_6C617374726F77]
.org 0x3CCD
    LDI R1,0x00 ; ui.c:366      LDI R1,0
.org 0x3CD0
    LDI16 RP1,0x00FF ; ui.c:367      LDI16 RP1,0x00FF
.org 0x3CD4
    CMP16 RP0,RP1 ; ui.c:368      CMP16 RP0,RP1
.org 0x3CD6
    BEQ +43 ; ui.c:369      BEQ L_26
.org 0x3CD8
    LD R0,[0x819C] ; ui.c:371      LD R0,[c_6C617374726F77]
.org 0x3CDC
    LDI R1,0x00 ; ui.c:372      LDI R1,0
.org 0x3CDF
    ANDI R0,0x30 ; ui.c:373      ANDI R0,48
.org 0x3CE2
    LDI R1,0x00 ; ui.c:374      LDI R1,0
.org 0x3CE5
    LDXI R2,[RP3+1] ; ui.c:375      LDXI R2,[RP3+1]
.org 0x3CE8
    LDI R3,0x00 ; ui.c:376      LDI R3,0
.org 0x3CEB
    CMP16 RP0,RP1 ; ui.c:377      CMP16 RP0,RP1
.org 0x3CED
    LDI16 RP0,0x0001 ; ui.c:378      LDI16 RP0,1
.org 0x3CF1
    BNE +4 ; ui.c:379      BNE +4
.org 0x3CF3
    LDI16 RP0,0x0000 ; ui.c:380      LDI16 RP0,0
.org 0x3CF7
    OR R0,R1 ; ui.c:381      OR R0,R1
.org 0x3CF9
    LDI16 RP0,0x0000 ; ui.c:382      LDI16 RP0,0
.org 0x3CFD
    BEQ +2 ; ui.c:383      BEQ +2
.org 0x3CFF
    INC16 RP0 ; ui.c:384      INC16 RP0
.org 0x3D01
    JR +4 ; ui.c:385      JR L_27
.org 0x3D03
    LDI16 RP0,0x0001 ; ui.c:387      LDI16 RP0,1
.org 0x3D07
    OR R0,R1 ; ui.c:389      OR R0,R1
.org 0x3D09
    BEQ +83 ; ui.c:390      BEQ L_24
.org 0x3D0B
    LDI16 RP0,0x0000 ; ui.c:392      LDI16 RP0,0x0000
.org 0x3D0F
    LDI R1,0x00 ; ui.c:393      LDI R1,0
.org 0x3D12
    STXI [RP3+0],R0 ; ui.c:394      STXI [RP3+0],R0
.org 0x3D15
    JR +55 ; ui.c:395      JR L_33
.org 0x3D17
    LDXI R0,[RP3+1] ; ui.c:397      LDXI R0,[RP3+1]
.org 0x3D1A
    LDI R1,0x00 ; ui.c:398      LDI R1,0
.org 0x3D1D
    LDXI R2,[RP3+0] ; ui.c:399      LDXI R2,[RP3+0]
.org 0x3D20
    LDI R3,0x00 ; ui.c:400      LDI R3,0
.org 0x3D23
    ADD16 RP0,RP1 ; ui.c:401      ADD16 RP0,RP1
.org 0x3D25
    LDI R1,0x00 ; ui.c:402      LDI R1,0
.org 0x3D28
    PUSH16 RP0 ; ui.c:403      PUSH16 RP0
.org 0x3D2A
    LDI16 RP0,0x0006 ; ui.c:404      LDI16 RP0,0x0006
.org 0x3D2E
    LDXI R2,[RP3+0] ; ui.c:405      LDXI R2,[RP3+0]
.org 0x3D31
    LDI R3,0x00 ; ui.c:406      LDI R3,0
.org 0x3D34
    ADD16 RP0,RP1 ; ui.c:407      ADD16 RP0,RP1
.org 0x3D36
    LDI R1,0x00 ; ui.c:408      LDI R1,0
.org 0x3D39
    PUSH16 RP0 ; ui.c:409      PUSH16 RP0
.org 0x3D3B
    CALL 0x4123 ; ui.c:410      CALL c_647261775F726F77
.org 0x3D3E
    ADJSP +4 ; ui.c:411      ADJSP +4
.org 0x3D40
    LDXI R0,[RP3+0] ; ui.c:413      LDXI R0,[RP3+0]
.org 0x3D43
    LDI R1,0x00 ; ui.c:414      LDI R1,0
.org 0x3D46
    INC16 RP0 ; ui.c:415      INC16 RP0
.org 0x3D48
    LDI R1,0x00 ; ui.c:416      LDI R1,0
.org 0x3D4B
    STXI [RP3+0],R0 ; ui.c:417      STXI [RP3+0],R0
.org 0x3D4E
    LDXI R0,[RP3+0] ; ui.c:419      LDXI R0,[RP3+0]
.org 0x3D51
    LDI R1,0x00 ; ui.c:420      LDI R1,0
.org 0x3D54
    LDI16 RP1,0x0010 ; ui.c:421      LDI16 RP1,0x0010
.org 0x3D58
    CMP16 RP0,RP1 ; ui.c:422      CMP16 RP0,RP1
.org 0x3D5A
    BLT -69 ; ui.c:423      BLT L_30
.org 0x3D5C
    JR +94 ; ui.c:428      JR L_25
.org 0x3D5E
    LD R0,[0x819C] ; ui.c:430      LD R0,[c_6C617374726F77]
.org 0x3D62
    LDI R1,0x00 ; ui.c:431      LDI R1,0
.org 0x3D65
    LDI R1,0x00 ; ui.c:432      LDI R1,0
.org 0x3D68
    PUSH16 RP0 ; ui.c:433      PUSH16 RP0
.org 0x3D6A
    LDI16 RP0,0x0006 ; ui.c:434      LDI16 RP0,0x0006
.org 0x3D6E
    PUSH16 RP0 ; ui.c:435      PUSH16 RP0
.org 0x3D70
    LD R0,[0x819C] ; ui.c:436      LD R0,[c_6C617374726F77]
.org 0x3D74
    LDI R1,0x00 ; ui.c:437      LDI R1,0
.org 0x3D77
    ANDI R0,0x0F ; ui.c:438      ANDI R0,15
.org 0x3D7A
    LDI R1,0x00 ; ui.c:439      LDI R1,0
.org 0x3D7D
    MOV16 RP1,RP0 ; ui.c:440      MOV16 RP1,RP0
.org 0x3D7F
    POP16 RP0 ; ui.c:441      POP16 RP0
.org 0x3D81
    ADD16 RP0,RP1 ; ui.c:442      ADD16 RP0,RP1
.org 0x3D83
    LDI R1,0x00 ; ui.c:443      LDI R1,0
.org 0x3D86
    PUSH16 RP0 ; ui.c:444      PUSH16 RP0
.org 0x3D88
    CALL 0x4123 ; ui.c:445      CALL c_647261775F726F77
.org 0x3D8B
    ADJSP +4 ; ui.c:446      ADJSP +4
.org 0x3D8D
    LD R0,[0x8195] ; ui.c:447      LD R0,[c_726F77]
.org 0x3D91
    LDI R1,0x00 ; ui.c:448      LDI R1,0
.org 0x3D94
    LDI R1,0x00 ; ui.c:449      LDI R1,0
.org 0x3D97
    PUSH16 RP0 ; ui.c:450      PUSH16 RP0
.org 0x3D99
    LDI16 RP0,0x0006 ; ui.c:451      LDI16 RP0,0x0006
.org 0x3D9D
    PUSH16 RP0 ; ui.c:452      PUSH16 RP0
.org 0x3D9F
    LD R0,[0x8195] ; ui.c:453      LD R0,[c_726F77]
.org 0x3DA3
    LDI R1,0x00 ; ui.c:454      LDI R1,0
.org 0x3DA6
    ANDI R0,0x0F ; ui.c:455      ANDI R0,15
.org 0x3DA9
    LDI R1,0x00 ; ui.c:456      LDI R1,0
.org 0x3DAC
    MOV16 RP1,RP0 ; ui.c:457      MOV16 RP1,RP0
.org 0x3DAE
    POP16 RP0 ; ui.c:458      POP16 RP0
.org 0x3DB0
    ADD16 RP0,RP1 ; ui.c:459      ADD16 RP0,RP1
.org 0x3DB2
    LDI R1,0x00 ; ui.c:460      LDI R1,0
.org 0x3DB5
    PUSH16 RP0 ; ui.c:461      PUSH16 RP0
.org 0x3DB7
    CALL 0x4123 ; ui.c:462      CALL c_647261775F726F77
.org 0x3DBA
    ADJSP +4 ; ui.c:463      ADJSP +4
.org 0x3DBC
    LDI16 RP0,0x0000 ; ui.c:466      LDI16 RP0,0x0000
.org 0x3DC0
    LDI R1,0x00 ; ui.c:467      LDI R1,0
.org 0x3DC3
    STXI [RP3+0],R0 ; ui.c:468      STXI [RP3+0],R0
.org 0x3DC6
    JR +54 ; ui.c:469      JR L_39
.org 0x3DC8
    LDI16 RP0,0x0000 ; ui.c:471      LDI16 RP0,0x0000
.org 0x3DCC
    LDI R1,0x00 ; ui.c:472      LDI R1,0
.org 0x3DCF
    PUSH16 RP0 ; ui.c:473      PUSH16 RP0
.org 0x3DD1
    LDI16 RP0,0x0006 ; ui.c:474      LDI16 RP0,0x0006
.org 0x3DD5
    LDXI R2,[RP3+0] ; ui.c:475      LDXI R2,[RP3+0]
.org 0x3DD8
    LDI R3,0x00 ; ui.c:476      LDI R3,0
.org 0x3DDB
    ADD16 RP0,RP1 ; ui.c:477      ADD16 RP0,RP1
.org 0x3DDD
    LDI R1,0x00 ; ui.c:478      LDI R1,0
.org 0x3DE0
    PUSH16 RP0 ; ui.c:479      PUSH16 RP0
.org 0x3DE2
    LDI16 RP0,0x0001 ; ui.c:480      LDI16 RP0,0x0001
.org 0x3DE6
    LDI R1,0x00 ; ui.c:481      LDI R1,0
.org 0x3DE9
    PUSH16 RP0 ; ui.c:482      PUSH16 RP0
.org 0x3DEB
    CALL 0x468B ; ui.c:483      CALL c_707574
.org 0x3DEE
    ADJSP +6 ; ui.c:484      ADJSP +6
.org 0x3DF0
    LDXI R0,[RP3+0] ; ui.c:486      LDXI R0,[RP3+0]
.org 0x3DF3
    LDI R1,0x00 ; ui.c:487      LDI R1,0
.org 0x3DF6
    INC16 RP0 ; ui.c:488      INC16 RP0
.org 0x3DF8
    LDI R1,0x00 ; ui.c:489      LDI R1,0
.org 0x3DFB
    STXI [RP3+0],R0 ; ui.c:490      STXI [RP3+0],R0
.org 0x3DFE
    LDXI R0,[RP3+0] ; ui.c:492      LDXI R0,[RP3+0]
.org 0x3E01
    LDI R1,0x00 ; ui.c:493      LDI R1,0
.org 0x3E04
    LDI16 RP1,0x0010 ; ui.c:494      LDI16 RP1,0x0010
.org 0x3E08
    CMP16 RP0,RP1 ; ui.c:495      CMP16 RP0,RP1
.org 0x3E0A
    BLT -68 ; ui.c:496      BLT L_36
.org 0x3E0C
    LDI16 RP0,0x0000 ; ui.c:500      LDI16 RP0,0x0000
.org 0x3E10
    LDI R1,0x00 ; ui.c:501      LDI R1,0
.org 0x3E13
    PUSH16 RP0 ; ui.c:502      PUSH16 RP0
.org 0x3E15
    LDI16 RP0,0x0006 ; ui.c:503      LDI16 RP0,0x0006
.org 0x3E19
    PUSH16 RP0 ; ui.c:504      PUSH16 RP0
.org 0x3E1B
    LD R0,[0x8195] ; ui.c:505      LD R0,[c_726F77]
.org 0x3E1F
    LDI R1,0x00 ; ui.c:506      LDI R1,0
.org 0x3E22
    ANDI R0,0x0F ; ui.c:507      ANDI R0,15
.org 0x3E25
    LDI R1,0x00 ; ui.c:508      LDI R1,0
.org 0x3E28
    MOV16 RP1,RP0 ; ui.c:509      MOV16 RP1,RP0
.org 0x3E2A
    POP16 RP0 ; ui.c:510      POP16 RP0
.org 0x3E2C
    ADD16 RP0,RP1 ; ui.c:511      ADD16 RP0,RP1
.org 0x3E2E
    LDI R1,0x00 ; ui.c:512      LDI R1,0
.org 0x3E31
    PUSH16 RP0 ; ui.c:513      PUSH16 RP0
.org 0x3E33
    LDI16 RP0,0x0009 ; ui.c:514      LDI16 RP0,0x0009
.org 0x3E37
    LDI R1,0x00 ; ui.c:515      LDI R1,0
.org 0x3E3A
    PUSH16 RP0 ; ui.c:516      PUSH16 RP0
.org 0x3E3C
    CALL 0x468B ; ui.c:517      CALL c_707574
.org 0x3E3F
    ADJSP +6 ; ui.c:518      ADJSP +6
.org 0x3E41
    LDI16 RP0,0x0000 ; ui.c:519      LDI16 RP0,0x0000
.org 0x3E45
    LDI R1,0x00 ; ui.c:520      LDI R1,0
.org 0x3E48
    STXI [RP3+0],R0 ; ui.c:521      STXI [RP3+0],R0
.org 0x3E4B
    JR +68 ; ui.c:522      JR L_44
.org 0x3E4D
    LDI16 RP0,0x0005 ; ui.c:524      LDI16 RP0,0x0005
.org 0x3E51
    PUSH16 RP0 ; ui.c:525      PUSH16 RP0
.org 0x3E53
    LDXI R0,[RP3+0] ; ui.c:526      LDXI R0,[RP3+0]
.org 0x3E56
    LDI R1,0x00 ; ui.c:527      LDI R1,0
.org 0x3E59
    SHL R0 ; ui.c:528      SHL R0
.org 0x3E5B
    RCL R1 ; ui.c:529      RCL R1
.org 0x3E5D
    SHL R0 ; ui.c:530      SHL R0
.org 0x3E5F
    RCL R1 ; ui.c:531      RCL R1
.org 0x3E61
    MOV16 RP1,RP0 ; ui.c:532      MOV16 RP1,RP0
.org 0x3E63
    POP16 RP0 ; ui.c:533      POP16 RP0
.org 0x3E65
    ADD16 RP0,RP1 ; ui.c:534      ADD16 RP0,RP1
.org 0x3E67
    LDI R1,0x00 ; ui.c:535      LDI R1,0
.org 0x3E6A
    PUSH16 RP0 ; ui.c:536      PUSH16 RP0
.org 0x3E6C
    LDI16 RP0,0x0005 ; ui.c:537      LDI16 RP0,0x0005
.org 0x3E70
    LDI R1,0x00 ; ui.c:538      LDI R1,0
.org 0x3E73
    PUSH16 RP0 ; ui.c:539      PUSH16 RP0
.org 0x3E75
    LDI16 RP0,0x0000 ; ui.c:540      LDI16 RP0,0x0000
.org 0x3E79
    LDI R1,0x00 ; ui.c:541      LDI R1,0
.org 0x3E7C
    PUSH16 RP0 ; ui.c:542      PUSH16 RP0
.org 0x3E7E
    CALL 0x468B ; ui.c:543      CALL c_707574
.org 0x3E81
    ADJSP +6 ; ui.c:544      ADJSP +6
.org 0x3E83
    LDXI R0,[RP3+0] ; ui.c:546      LDXI R0,[RP3+0]
.org 0x3E86
    LDI R1,0x00 ; ui.c:547      LDI R1,0
.org 0x3E89
    INC16 RP0 ; ui.c:548      INC16 RP0
.org 0x3E8B
    LDI R1,0x00 ; ui.c:549      LDI R1,0
.org 0x3E8E
    STXI [RP3+0],R0 ; ui.c:550      STXI [RP3+0],R0
.org 0x3E91
    LDXI R0,[RP3+0] ; ui.c:552      LDXI R0,[RP3+0]
.org 0x3E94
    LDI R1,0x00 ; ui.c:553      LDI R1,0
.org 0x3E97
    LDI16 RP1,0x0008 ; ui.c:554      LDI16 RP1,0x0008
.org 0x3E9B
    CMP16 RP0,RP1 ; ui.c:555      CMP16 RP0,RP1
.org 0x3E9D
    BLT -82 ; ui.c:556      BLT L_41
.org 0x3E9F
    LDI16 RP0,0x0005 ; ui.c:560      LDI16 RP0,0x0005
.org 0x3EA3
    PUSH16 RP0 ; ui.c:561      PUSH16 RP0
.org 0x3EA5
    LD R0,[0x8196] ; ui.c:562      LD R0,[c_6368616E6E656C]
.org 0x3EA9
    LDI R1,0x00 ; ui.c:563      LDI R1,0
.org 0x3EAC
    SHL R0 ; ui.c:564      SHL R0
.org 0x3EAE
    RCL R1 ; ui.c:565      RCL R1
.org 0x3EB0
    SHL R0 ; ui.c:566      SHL R0
.org 0x3EB2
    RCL R1 ; ui.c:567      RCL R1
.org 0x3EB4
    MOV16 RP1,RP0 ; ui.c:568      MOV16 RP1,RP0
.org 0x3EB6
    POP16 RP0 ; ui.c:569      POP16 RP0
.org 0x3EB8
    ADD16 RP0,RP1 ; ui.c:570      ADD16 RP0,RP1
.org 0x3EBA
    LDI R1,0x00 ; ui.c:571      LDI R1,0
.org 0x3EBD
    PUSH16 RP0 ; ui.c:572      PUSH16 RP0
.org 0x3EBF
    LDI16 RP0,0x0005 ; ui.c:573      LDI16 RP0,0x0005
.org 0x3EC3
    LDI R1,0x00 ; ui.c:574      LDI R1,0
.org 0x3EC6
    PUSH16 RP0 ; ui.c:575      PUSH16 RP0
.org 0x3EC8
    LDI16 RP0,0x0009 ; ui.c:576      LDI16 RP0,0x0009
.org 0x3ECC
    LDI R1,0x00 ; ui.c:577      LDI R1,0
.org 0x3ECF
    PUSH16 RP0 ; ui.c:578      PUSH16 RP0
.org 0x3ED1
    CALL 0x468B ; ui.c:579      CALL c_707574
.org 0x3ED4
    ADJSP +6 ; ui.c:580      ADJSP +6
.org 0x3ED6
    LD R0,[0x8195] ; ui.c:581      LD R0,[c_726F77]
.org 0x3EDA
    LDI R1,0x00 ; ui.c:582      LDI R1,0
.org 0x3EDD
    LDI R1,0x00 ; ui.c:583      LDI R1,0
.org 0x3EE0
    ST [0x819C],R0 ; ui.c:584      ST [c_6C617374726F77+0],R0
.org 0x3EE4
    LD R0,[0x8196] ; ui.c:585      LD R0,[c_6368616E6E656C]
.org 0x3EE8
    LDI R1,0x00 ; ui.c:586      LDI R1,0
.org 0x3EEB
    LDI R1,0x00 ; ui.c:587      LDI R1,0
.org 0x3EEE
    ST [0x819D],R0 ; ui.c:588      ST [c_6C6173746368616E6E656C+0],R0
.org 0x3EF2
    LD R0,[0x819E] ; ui.c:591      LD R0,[c_6C617374706C6179]
.org 0x3EF6
    LDI R1,0x00 ; ui.c:592      LDI R1,0
.org 0x3EF9
    LD R2,[0x819A] ; ui.c:593      LD R2,[c_706C6179726F77]
.org 0x3EFD
    LDI R3,0x00 ; ui.c:594      LDI R3,0
.org 0x3F00
    CMP16 RP0,RP1 ; ui.c:595      CMP16 RP0,RP1
.org 0x3F02
    BNE +38 ; ui.c:596      BNE L_47
.org 0x3F04
    LD R0,[0x819F] ; ui.c:598      LD R0,[c_6C617374706C6179696E67]
.org 0x3F08
    LDI R1,0x00 ; ui.c:599      LDI R1,0
.org 0x3F0B
    LD R2,[0x8199] ; ui.c:600      LD R2,[c_706C6179696E67]
.org 0x3F0F
    LDI R3,0x00 ; ui.c:601      LDI R3,0
.org 0x3F12
    CMP16 RP0,RP1 ; ui.c:602      CMP16 RP0,RP1
.org 0x3F14
    LDI16 RP0,0x0001 ; ui.c:603      LDI16 RP0,1
.org 0x3F18
    BNE +4 ; ui.c:604      BNE +4
.org 0x3F1A
    LDI16 RP0,0x0000 ; ui.c:605      LDI16 RP0,0
.org 0x3F1E
    OR R0,R1 ; ui.c:606      OR R0,R1
.org 0x3F20
    LDI16 RP0,0x0000 ; ui.c:607      LDI16 RP0,0
.org 0x3F24
    BEQ +2 ; ui.c:608      BEQ +2
.org 0x3F26
    INC16 RP0 ; ui.c:609      INC16 RP0
.org 0x3F28
    JR +4 ; ui.c:610      JR L_48
.org 0x3F2A
    LDI16 RP0,0x0001 ; ui.c:612      LDI16 RP0,1
.org 0x3F2E
    OR R0,R1 ; ui.c:614      OR R0,R1
.org 0x3F30
    BEQ +109 ; ui.c:615      BEQ L_45
.org 0x3F32
    LDI16 RP0,0x0019 ; ui.c:617      LDI16 RP0,0x0019
.org 0x3F36
    LDI R1,0x00 ; ui.c:618      LDI R1,0
.org 0x3F39
    PUSH16 RP0 ; ui.c:619      PUSH16 RP0
.org 0x3F3B
    LDI16 RP0,0x0002 ; ui.c:620      LDI16 RP0,0x0002
.org 0x3F3F
    LDI R1,0x00 ; ui.c:621      LDI R1,0
.org 0x3F42
    PUSH16 RP0 ; ui.c:622      PUSH16 RP0
.org 0x3F44
    LD R0,[0x819A] ; ui.c:623      LD R0,[c_706C6179726F77]
.org 0x3F48
    LDI R1,0x00 ; ui.c:624      LDI R1,0
.org 0x3F4B
    LDI R1,0x00 ; ui.c:625      LDI R1,0
.org 0x3F4E
    PUSH16 RP0 ; ui.c:626      PUSH16 RP0
.org 0x3F50
    CALL 0x4030 ; ui.c:627      CALL c_646967697473
.org 0x3F53
    ADJSP +6 ; ui.c:628      ADJSP +6
.org 0x3F55
    LDI16 RP0,0x001E ; ui.c:629      LDI16 RP0,0x001E
.org 0x3F59
    LDI R1,0x00 ; ui.c:630      LDI R1,0
.org 0x3F5C
    PUSH16 RP0 ; ui.c:631      PUSH16 RP0
.org 0x3F5E
    LDI16 RP0,0x0002 ; ui.c:632      LDI16 RP0,0x0002
.org 0x3F62
    LDI R1,0x00 ; ui.c:633      LDI R1,0
.org 0x3F65
    PUSH16 RP0 ; ui.c:634      PUSH16 RP0
.org 0x3F67
    LD R0,[0x8199] ; ui.c:635      LD R0,[c_706C6179696E67]
.org 0x3F6B
    LDI R1,0x00 ; ui.c:636      LDI R1,0
.org 0x3F6E
    OR R0,R1 ; ui.c:637      OR R0,R1
.org 0x3F70
    BEQ +6 ; ui.c:638      BEQ L_50
.org 0x3F72
    LDI16 RP0,0x447E ; ui.c:640      LDI16 RP0,str_10
.org 0x3F76
    JR +4 ; ui.c:641      JR L_51
.org 0x3F78
    LDI16 RP0,0x4483 ; ui.c:643      LDI16 RP0,str_11
.org 0x3F7C
    PUSH16 RP0 ; ui.c:645      PUSH16 RP0
.org 0x3F7E
    CALL 0x45E1 ; ui.c:646      CALL c_746578745F6174
.org 0x3F81
    ADJSP +6 ; ui.c:647      ADJSP +6
.org 0x3F83
    LD R0,[0x819A] ; ui.c:648      LD R0,[c_706C6179726F77]
.org 0x3F87
    LDI R1,0x00 ; ui.c:649      LDI R1,0
.org 0x3F8A
    LDI R1,0x00 ; ui.c:650      LDI R1,0
.org 0x3F8D
    ST [0x819E],R0 ; ui.c:651      ST [c_6C617374706C6179+0],R0
.org 0x3F91
    LD R0,[0x8199] ; ui.c:652      LD R0,[c_706C6179696E67]
.org 0x3F95
    LDI R1,0x00 ; ui.c:653      LDI R1,0
.org 0x3F98
    LDI R1,0x00 ; ui.c:654      LDI R1,0
.org 0x3F9B
    ST [0x819F],R0 ; ui.c:655      ST [c_6C617374706C6179696E67+0],R0
.org 0x3F9F
    LD R0,[0x81A0] ; ui.c:658      LD R0,[c_6C6173746F6374]
.org 0x3FA3
    LDI R1,0x00 ; ui.c:659      LDI R1,0
.org 0x3FA6
    LD R2,[0x8197] ; ui.c:660      LD R2,[c_6F6374617665]
.org 0x3FAA
    LDI R3,0x00 ; ui.c:661      LDI R3,0
.org 0x3FAD
    CMP16 RP0,RP1 ; ui.c:662      CMP16 RP0,RP1
.org 0x3FAF
    BEQ +49 ; ui.c:663      BEQ L_52
.org 0x3FB1
    LDI16 RP0,0x000E ; ui.c:665      LDI16 RP0,0x000E
.org 0x3FB5
    LDI R1,0x00 ; ui.c:666      LDI R1,0
.org 0x3FB8
    PUSH16 RP0 ; ui.c:667      PUSH16 RP0
.org 0x3FBA
    LDI16 RP0,0x0002 ; ui.c:668      LDI16 RP0,0x0002
.org 0x3FBE
    LDI R1,0x00 ; ui.c:669      LDI R1,0
.org 0x3FC1
    PUSH16 RP0 ; ui.c:670      PUSH16 RP0
.org 0x3FC3
    LD R0,[0x8197] ; ui.c:671      LD R0,[c_6F6374617665]
.org 0x3FC7
    LDI R1,0x00 ; ui.c:672      LDI R1,0
.org 0x3FCA
    LDI R1,0x00 ; ui.c:673      LDI R1,0
.org 0x3FCD
    PUSH16 RP0 ; ui.c:674      PUSH16 RP0
.org 0x3FCF
    CALL 0x4030 ; ui.c:675      CALL c_646967697473
.org 0x3FD2
    ADJSP +6 ; ui.c:676      ADJSP +6
.org 0x3FD4
    LD R0,[0x8197] ; ui.c:677      LD R0,[c_6F6374617665]
.org 0x3FD8
    LDI R1,0x00 ; ui.c:678      LDI R1,0
.org 0x3FDB
    LDI R1,0x00 ; ui.c:679      LDI R1,0
.org 0x3FDE
    ST [0x81A0],R0 ; ui.c:680      ST [c_6C6173746F6374+0],R0
.org 0x3FE2
    LD R0,[0x81A1] ; ui.c:683      LD R0,[c_6C61737462706D]
.org 0x3FE6
    LDI R1,0x00 ; ui.c:684      LDI R1,0
.org 0x3FE9
    LD R2,[0x8198] ; ui.c:685      LD R2,[c_62706D]
.org 0x3FED
    LDI R3,0x00 ; ui.c:686      LDI R3,0
.org 0x3FF0
    CMP16 RP0,RP1 ; ui.c:687      CMP16 RP0,RP1
.org 0x3FF2
    BEQ +49 ; ui.c:688      BEQ L_55
.org 0x3FF4
    LDI16 RP0,0x0005 ; ui.c:690      LDI16 RP0,0x0005
.org 0x3FF8
    LDI R1,0x00 ; ui.c:691      LDI R1,0
.org 0x3FFB
    PUSH16 RP0 ; ui.c:692      PUSH16 RP0
.org 0x3FFD
    LDI16 RP0,0x0002 ; ui.c:693      LDI16 RP0,0x0002
.org 0x4001
    LDI R1,0x00 ; ui.c:694      LDI R1,0
.org 0x4004
    PUSH16 RP0 ; ui.c:695      PUSH16 RP0
.org 0x4006
    LD R0,[0x8198] ; ui.c:696      LD R0,[c_62706D]
.org 0x400A
    LDI R1,0x00 ; ui.c:697      LDI R1,0
.org 0x400D
    LDI R1,0x00 ; ui.c:698      LDI R1,0
.org 0x4010
    PUSH16 RP0 ; ui.c:699      PUSH16 RP0
.org 0x4012
    CALL 0x4030 ; ui.c:700      CALL c_646967697473
.org 0x4015
    ADJSP +6 ; ui.c:701      ADJSP +6
.org 0x4017
    LD R0,[0x8198] ; ui.c:702      LD R0,[c_62706D]
.org 0x401B
    LDI R1,0x00 ; ui.c:703      LDI R1,0
.org 0x401E
    LDI R1,0x00 ; ui.c:704      LDI R1,0
.org 0x4021
    ST [0x81A1],R0 ; ui.c:705      ST [c_6C61737462706D+0],R0
.org 0x4025
    LDI16 RP0,0x0000 ; ui.c:709      LDI16 RP0,0
.org 0x4029
    LDI16 RP1,0x000C ; ui.c:711      LDI16 RP1,12
.org 0x402D
    ADD16 RP3,RP1 ; ui.c:712      ADD16 RP3,RP1
.org 0x402F
    RET ; ui.c:713      RET
.org 0x4030
    LDI16 RP1,0x000C ; ui.c:717      LDI16 RP1,12
.org 0x4034
    SUB16 RP3,RP1 ; ui.c:718      SUB16 RP3,RP1
.org 0x4036
    LDI16 RP1,0xA000 ; ui.c:719      LDI16 RP1,0xA000
.org 0x403A
    CMP16 RP3,RP1 ; ui.c:720      CMP16 RP3,RP1
.org 0x403C
    BHS +3 ; ui.c:721      BHS +3
.org 0x403E
    JMP 0x4370 ; ui.c:722      JMP __frame_fault
.org 0x4041
    LDS16 RP0,[SP+6] ; ui.c:723      LDS16 RP0,[SP+6]
.org 0x4044
    STXI [RP3+0],R0 ; ui.c:724      STXI [RP3+0],R0
.org 0x4047
    LDS16 RP0,[SP+4] ; ui.c:725      LDS16 RP0,[SP+4]
.org 0x404A
    STXI [RP3+1],R0 ; ui.c:726      STXI [RP3+1],R0
.org 0x404D
    LDS16 RP0,[SP+2] ; ui.c:727      LDS16 RP0,[SP+2]
.org 0x4050
    STXI [RP3+2],R0 ; ui.c:728      STXI [RP3+2],R0
.org 0x4053
    LDI16 RP0,0x0003 ; ui.c:732      LDI16 RP0,3
.org 0x4057
    ADD16 RP0,RP3 ; ui.c:733      ADD16 RP0,RP3
.org 0x4059
    PUSH16 RP0 ; ui.c:734      PUSH16 RP0
.org 0x405B
    LDI16 RP0,0x0030 ; ui.c:735      LDI16 RP0,0x0030
.org 0x405F
    PUSH16 RP0 ; ui.c:736      PUSH16 RP0
.org 0x4061
    LDXI R0,[RP3+2] ; ui.c:737      LDXI R0,[RP3+2]
.org 0x4064
    LDI R1,0x00 ; ui.c:738      LDI R1,0
.org 0x4067
    LDI16 RP1,0x0064 ; ui.c:739      LDI16 RP1,0x0064
.org 0x406B
    CALL 0x4373 ; ui.c:740      CALL __sdiv
.org 0x406E
    MOV16 RP1,RP0 ; ui.c:741      MOV16 RP1,RP0
.org 0x4070
    POP16 RP0 ; ui.c:742      POP16 RP0
.org 0x4072
    ADD16 RP0,RP1 ; ui.c:743      ADD16 RP0,RP1
.org 0x4074
    LDI R1,0x00 ; ui.c:744      LDI R1,0
.org 0x4077
    POP16 RP1 ; ui.c:745      POP16 RP1
.org 0x4079
    STX [RP1],R0 ; ui.c:746      STX [RP1],R0
.org 0x407B
    LDI16 RP0,0x0003 ; ui.c:747      LDI16 RP0,3
.org 0x407F
    ADD16 RP0,RP3 ; ui.c:748      ADD16 RP0,RP3
.org 0x4081
    INC16 RP0 ; ui.c:749      INC16 RP0
.org 0x4083
    PUSH16 RP0 ; ui.c:750      PUSH16 RP0
.org 0x4085
    LDI16 RP0,0x0030 ; ui.c:751      LDI16 RP0,0x0030
.org 0x4089
    PUSH16 RP0 ; ui.c:752      PUSH16 RP0
.org 0x408B
    LDXI R0,[RP3+2] ; ui.c:753      LDXI R0,[RP3+2]
.org 0x408E
    LDI R1,0x00 ; ui.c:754      LDI R1,0
.org 0x4091
    LDI16 RP1,0x000A ; ui.c:755      LDI16 RP1,0x000A
.org 0x4095
    CALL 0x4373 ; ui.c:756      CALL __sdiv
.org 0x4098
    LDI16 RP1,0x000A ; ui.c:757      LDI16 RP1,0x000A
.org 0x409C
    CALL 0x4373 ; ui.c:758      CALL __sdiv
.org 0x409F
    MOV16 RP0,RP2 ; ui.c:759      MOV16 RP0,RP2
.org 0x40A1
    MOV16 RP1,RP0 ; ui.c:760      MOV16 RP1,RP0
.org 0x40A3
    POP16 RP0 ; ui.c:761      POP16 RP0
.org 0x40A5
    ADD16 RP0,RP1 ; ui.c:762      ADD16 RP0,RP1
.org 0x40A7
    LDI R1,0x00 ; ui.c:763      LDI R1,0
.org 0x40AA
    POP16 RP1 ; ui.c:764      POP16 RP1
.org 0x40AC
    STX [RP1],R0 ; ui.c:765      STX [RP1],R0
.org 0x40AE
    LDI16 RP0,0x0003 ; ui.c:766      LDI16 RP0,3
.org 0x40B2
    ADD16 RP0,RP3 ; ui.c:767      ADD16 RP0,RP3
.org 0x40B4
    INC16 RP0 ; ui.c:768      INC16 RP0
.org 0x40B6
    INC16 RP0 ; ui.c:769      INC16 RP0
.org 0x40B8
    PUSH16 RP0 ; ui.c:770      PUSH16 RP0
.org 0x40BA
    LDI16 RP0,0x0030 ; ui.c:771      LDI16 RP0,0x0030
.org 0x40BE
    PUSH16 RP0 ; ui.c:772      PUSH16 RP0
.org 0x40C0
    LDXI R0,[RP3+2] ; ui.c:773      LDXI R0,[RP3+2]
.org 0x40C3
    LDI R1,0x00 ; ui.c:774      LDI R1,0
.org 0x40C6
    LDI16 RP1,0x000A ; ui.c:775      LDI16 RP1,0x000A
.org 0x40CA
    CALL 0x4373 ; ui.c:776      CALL __sdiv
.org 0x40CD
    MOV16 RP0,RP2 ; ui.c:777      MOV16 RP0,RP2
.org 0x40CF
    MOV16 RP1,RP0 ; ui.c:778      MOV16 RP1,RP0
.org 0x40D1
    POP16 RP0 ; ui.c:779      POP16 RP0
.org 0x40D3
    ADD16 RP0,RP1 ; ui.c:780      ADD16 RP0,RP1
.org 0x40D5
    LDI R1,0x00 ; ui.c:781      LDI R1,0
.org 0x40D8
    POP16 RP1 ; ui.c:782      POP16 RP1
.org 0x40DA
    STX [RP1],R0 ; ui.c:783      STX [RP1],R0
.org 0x40DC
    LDI16 RP0,0x0003 ; ui.c:784      LDI16 RP0,3
.org 0x40E0
    ADD16 RP0,RP3 ; ui.c:785      ADD16 RP0,RP3
.org 0x40E2
    LDI16 RP1,0x0003 ; ui.c:786      LDI16 RP1,0x0003
.org 0x40E6
    ADD16 RP0,RP1 ; ui.c:787      ADD16 RP0,RP1
.org 0x40E8
    PUSH16 RP0 ; ui.c:788      PUSH16 RP0
.org 0x40EA
    LDI16 RP0,0x0000 ; ui.c:789      LDI16 RP0,0x0000
.org 0x40EE
    LDI R1,0x00 ; ui.c:790      LDI R1,0
.org 0x40F1
    POP16 RP1 ; ui.c:791      POP16 RP1
.org 0x40F3
    STX [RP1],R0 ; ui.c:792      STX [RP1],R0
.org 0x40F5
    LDXI R0,[RP3+0] ; ui.c:793      LDXI R0,[RP3+0]
.org 0x40F8
    LDI R1,0x00 ; ui.c:794      LDI R1,0
.org 0x40FB
    LDI R1,0x00 ; ui.c:795      LDI R1,0
.org 0x40FE
    PUSH16 RP0 ; ui.c:796      PUSH16 RP0
.org 0x4100
    LDXI R0,[RP3+1] ; ui.c:797      LDXI R0,[RP3+1]
.org 0x4103
    LDI R1,0x00 ; ui.c:798      LDI R1,0
.org 0x4106
    LDI R1,0x00 ; ui.c:799      LDI R1,0
.org 0x4109
    PUSH16 RP0 ; ui.c:800      PUSH16 RP0
.org 0x410B
    LDI16 RP0,0x0003 ; ui.c:801      LDI16 RP0,3
.org 0x410F
    ADD16 RP0,RP3 ; ui.c:802      ADD16 RP0,RP3
.org 0x4111
    PUSH16 RP0 ; ui.c:803      PUSH16 RP0
.org 0x4113
    CALL 0x45E1 ; ui.c:804      CALL c_746578745F6174
.org 0x4116
    ADJSP +6 ; ui.c:805      ADJSP +6
.org 0x4118
    LDI16 RP0,0x0000 ; ui.c:807      LDI16 RP0,0
.org 0x411C
    LDI16 RP1,0x000C ; ui.c:809      LDI16 RP1,12
.org 0x4120
    ADD16 RP3,RP1 ; ui.c:810      ADD16 RP3,RP1
.org 0x4122
    RET ; ui.c:811      RET
.org 0x4123
    LDI16 RP1,0x000C ; ui.c:815      LDI16 RP1,12
.org 0x4127
    SUB16 RP3,RP1 ; ui.c:816      SUB16 RP3,RP1
.org 0x4129
    LDI16 RP1,0xA000 ; ui.c:817      LDI16 RP1,0xA000
.org 0x412D
    CMP16 RP3,RP1 ; ui.c:818      CMP16 RP3,RP1
.org 0x412F
    BHS +3 ; ui.c:819      BHS +3
.org 0x4131
    JMP 0x4370 ; ui.c:820      JMP __frame_fault
.org 0x4134
    LDS16 RP0,[SP+4] ; ui.c:821      LDS16 RP0,[SP+4]
.org 0x4137
    STXI [RP3+0],R0 ; ui.c:822      STXI [RP3+0],R0
.org 0x413A
    LDS16 RP0,[SP+2] ; ui.c:823      LDS16 RP0,[SP+2]
.org 0x413D
    STXI [RP3+1],R0 ; ui.c:824      STXI [RP3+1],R0
.org 0x4140
    LDI16 RP0,0x0001 ; ui.c:830      LDI16 RP0,0x0001
.org 0x4144
    LDI R1,0x00 ; ui.c:831      LDI R1,0
.org 0x4147
    PUSH16 RP0 ; ui.c:832      PUSH16 RP0
.org 0x4149
    LDXI R0,[RP3+1] ; ui.c:833      LDXI R0,[RP3+1]
.org 0x414C
    LDI R1,0x00 ; ui.c:834      LDI R1,0
.org 0x414F
    LDI R1,0x00 ; ui.c:835      LDI R1,0
.org 0x4152
    PUSH16 RP0 ; ui.c:836      PUSH16 RP0
.org 0x4154
    LDXI R0,[RP3+0] ; ui.c:837      LDXI R0,[RP3+0]
.org 0x4157
    LDI R1,0x00 ; ui.c:838      LDI R1,0
.org 0x415A
    LDI R1,0x00 ; ui.c:839      LDI R1,0
.org 0x415D
    PUSH16 RP0 ; ui.c:840      PUSH16 RP0
.org 0x415F
    CALL 0x4030 ; ui.c:841      CALL c_646967697473
.org 0x4162
    ADJSP +6 ; ui.c:842      ADJSP +6
.org 0x4164
    LDI16 RP0,0x0000 ; ui.c:843      LDI16 RP0,0x0000
.org 0x4168
    LDI R1,0x00 ; ui.c:844      LDI R1,0
.org 0x416B
    STXI [RP3+2],R0 ; ui.c:845      STXI [RP3+2],R0
.org 0x416E
    JMP 0x4354 ; ui.c:846      JMP L_73
.org 0x4171
    LDI16 RP0,0xE000 ; ui.c:848      LDI16 RP0,0xE000
.org 0x4175
    PUSH16 RP0 ; ui.c:849      PUSH16 RP0
.org 0x4177
    LD R0,[0x80FB] ; ui.c:850      LD R0,[c_656469745F7061747465726E]
.org 0x417B
    LDI R1,0x00 ; ui.c:851      LDI R1,0
.org 0x417E
    MOV R1,R0 ; ui.c:852      MOV R1,R0
.org 0x4180
    LDI R0,0x00 ; ui.c:853      LDI R0,0
.org 0x4183
    SHL R0 ; ui.c:854      SHL R0
.org 0x4185
    RCL R1 ; ui.c:855      RCL R1
.org 0x4187
    MOV16 RP1,RP0 ; ui.c:856      MOV16 RP1,RP0
.org 0x4189
    POP16 RP0 ; ui.c:857      POP16 RP0
.org 0x418B
    ADD16 RP0,RP1 ; ui.c:858      ADD16 RP0,RP1
.org 0x418D
    PUSH16 RP0 ; ui.c:859      PUSH16 RP0
.org 0x418F
    LDXI R0,[RP3+0] ; ui.c:860      LDXI R0,[RP3+0]
.org 0x4192
    LDI R1,0x00 ; ui.c:861      LDI R1,0
.org 0x4195
    SHL R0 ; ui.c:862      SHL R0
.org 0x4197
    RCL R1 ; ui.c:863      RCL R1
.org 0x4199
    SHL R0 ; ui.c:864      SHL R0
.org 0x419B
    RCL R1 ; ui.c:865      RCL R1
.org 0x419D
    SHL R0 ; ui.c:866      SHL R0
.org 0x419F
    RCL R1 ; ui.c:867      RCL R1
.org 0x41A1
    LDXI R2,[RP3+2] ; ui.c:868      LDXI R2,[RP3+2]
.org 0x41A4
    LDI R3,0x00 ; ui.c:869      LDI R3,0
.org 0x41A7
    ADD16 RP0,RP1 ; ui.c:870      ADD16 RP0,RP1
.org 0x41A9
    MOV16 RP1,RP0 ; ui.c:871      MOV16 RP1,RP0
.org 0x41AB
    POP16 RP0 ; ui.c:872      POP16 RP0
.org 0x41AD
    ADD16 RP0,RP1 ; ui.c:873      ADD16 RP0,RP1
.org 0x41AF
    LDX R0,[RP0] ; ui.c:874      LDX R0,[RP0]
.org 0x41B1
    LDI R1,0x00 ; ui.c:875      LDI R1,0
.org 0x41B4
    LDI R1,0x00 ; ui.c:876      LDI R1,0
.org 0x41B7
    STXI [RP3+3],R0 ; ui.c:877      STXI [RP3+3],R0
.org 0x41BA
    LDI16 RP0,0x0005 ; ui.c:878      LDI16 RP0,5
.org 0x41BE
    ADD16 RP0,RP3 ; ui.c:879      ADD16 RP0,RP3
.org 0x41C0
    PUSH16 RP0 ; ui.c:880      PUSH16 RP0
.org 0x41C2
    LDI16 RP0,0x0020 ; ui.c:881      LDI16 RP0,0x0020
.org 0x41C6
    LDI R1,0x00 ; ui.c:882      LDI R1,0
.org 0x41C9
    POP16 RP1 ; ui.c:883      POP16 RP1
.org 0x41CB
    STX [RP1],R0 ; ui.c:884      STX [RP1],R0
.org 0x41CD
    LDI16 RP0,0x0005 ; ui.c:885      LDI16 RP0,5
.org 0x41D1
    ADD16 RP0,RP3 ; ui.c:886      ADD16 RP0,RP3
.org 0x41D3
    INC16 RP0 ; ui.c:887      INC16 RP0
.org 0x41D5
    PUSH16 RP0 ; ui.c:888      PUSH16 RP0
.org 0x41D7
    LDI16 RP0,0x0020 ; ui.c:889      LDI16 RP0,0x0020
.org 0x41DB
    LDI R1,0x00 ; ui.c:890      LDI R1,0
.org 0x41DE
    POP16 RP1 ; ui.c:891      POP16 RP1
.org 0x41E0
    STX [RP1],R0 ; ui.c:892      STX [RP1],R0
.org 0x41E2
    LDI16 RP0,0x0005 ; ui.c:893      LDI16 RP0,5
.org 0x41E6
    ADD16 RP0,RP3 ; ui.c:894      ADD16 RP0,RP3
.org 0x41E8
    INC16 RP0 ; ui.c:895      INC16 RP0
.org 0x41EA
    INC16 RP0 ; ui.c:896      INC16 RP0
.org 0x41EC
    PUSH16 RP0 ; ui.c:897      PUSH16 RP0
.org 0x41EE
    LDI16 RP0,0x0020 ; ui.c:898      LDI16 RP0,0x0020
.org 0x41F2
    LDI R1,0x00 ; ui.c:899      LDI R1,0
.org 0x41F5
    POP16 RP1 ; ui.c:900      POP16 RP1
.org 0x41F7
    STX [RP1],R0 ; ui.c:901      STX [RP1],R0
.org 0x41F9
    LDI16 RP0,0x0005 ; ui.c:902      LDI16 RP0,5
.org 0x41FD
    ADD16 RP0,RP3 ; ui.c:903      ADD16 RP0,RP3
.org 0x41FF
    LDI16 RP1,0x0003 ; ui.c:904      LDI16 RP1,0x0003
.org 0x4203
    ADD16 RP0,RP1 ; ui.c:905      ADD16 RP0,RP1
.org 0x4205
    PUSH16 RP0 ; ui.c:906      PUSH16 RP0
.org 0x4207
    LDI16 RP0,0x0000 ; ui.c:907      LDI16 RP0,0x0000
.org 0x420B
    LDI R1,0x00 ; ui.c:908      LDI R1,0
.org 0x420E
    POP16 RP1 ; ui.c:909      POP16 RP1
.org 0x4210
    STX [RP1],R0 ; ui.c:910      STX [RP1],R0
.org 0x4212
    LDXI R0,[RP3+3] ; ui.c:911      LDXI R0,[RP3+3]
.org 0x4215
    LDI R1,0x00 ; ui.c:912      LDI R1,0
.org 0x4218
    LDI16 RP1,0x00FF ; ui.c:913      LDI16 RP1,0x00FF
.org 0x421C
    CMP16 RP0,RP1 ; ui.c:914      CMP16 RP0,RP1
.org 0x421E
    BNE +66 ; ui.c:915      BNE L_75
.org 0x4220
    LDI16 RP0,0x0005 ; ui.c:917      LDI16 RP0,5
.org 0x4224
    ADD16 RP0,RP3 ; ui.c:918      ADD16 RP0,RP3
.org 0x4226
    PUSH16 RP0 ; ui.c:919      PUSH16 RP0
.org 0x4228
    LDI16 RP0,0x004F ; ui.c:920      LDI16 RP0,0x004F
.org 0x422C
    LDI R1,0x00 ; ui.c:921      LDI R1,0
.org 0x422F
    POP16 RP1 ; ui.c:922      POP16 RP1
.org 0x4231
    STX [RP1],R0 ; ui.c:923      STX [RP1],R0
.org 0x4233
    LDI16 RP0,0x0005 ; ui.c:924      LDI16 RP0,5
.org 0x4237
    ADD16 RP0,RP3 ; ui.c:925      ADD16 RP0,RP3
.org 0x4239
    INC16 RP0 ; ui.c:926      INC16 RP0
.org 0x423B
    PUSH16 RP0 ; ui.c:927      PUSH16 RP0
.org 0x423D
    LDI16 RP0,0x0046 ; ui.c:928      LDI16 RP0,0x0046
.org 0x4241
    LDI R1,0x00 ; ui.c:929      LDI R1,0
.org 0x4244
    POP16 RP1 ; ui.c:930      POP16 RP1
.org 0x4246
    STX [RP1],R0 ; ui.c:931      STX [RP1],R0
.org 0x4248
    LDI16 RP0,0x0005 ; ui.c:932      LDI16 RP0,5
.org 0x424C
    ADD16 RP0,RP3 ; ui.c:933      ADD16 RP0,RP3
.org 0x424E
    INC16 RP0 ; ui.c:934      INC16 RP0
.org 0x4250
    INC16 RP0 ; ui.c:935      INC16 RP0
.org 0x4252
    PUSH16 RP0 ; ui.c:936      PUSH16 RP0
.org 0x4254
    LDI16 RP0,0x0046 ; ui.c:937      LDI16 RP0,0x0046
.org 0x4258
    LDI R1,0x00 ; ui.c:938      LDI R1,0
.org 0x425B
    POP16 RP1 ; ui.c:939      POP16 RP1
.org 0x425D
    STX [RP1],R0 ; ui.c:940      STX [RP1],R0
.org 0x425F
    JMP 0x430C ; ui.c:942      JMP L_76
.org 0x4262
    LDXI R0,[RP3+3] ; ui.c:944      LDXI R0,[RP3+3]
.org 0x4265
    LDI R1,0x00 ; ui.c:945      LDI R1,0
.org 0x4268
    OR R0,R1 ; ui.c:946      OR R0,R1
.org 0x426A
    BNE +3 ; ui.c:947      BNE +3
.org 0x426C
    JMP 0x430C ; ui.c:948      JMP L_78
.org 0x426F
    LDXI R0,[RP3+3] ; ui.c:949      LDXI R0,[RP3+3]
.org 0x4272
    LDI R1,0x00 ; ui.c:950      LDI R1,0
.org 0x4275
    DEC16 RP0 ; ui.c:951      DEC16 RP0
.org 0x4277
    LDI R1,0x00 ; ui.c:952      LDI R1,0
.org 0x427A
    STXI [RP3+3],R0 ; ui.c:953      STXI [RP3+3],R0
.org 0x427D
    LDXI R0,[RP3+3] ; ui.c:954      LDXI R0,[RP3+3]
.org 0x4280
    LDI R1,0x00 ; ui.c:955      LDI R1,0
.org 0x4283
    LDI16 RP1,0x000C ; ui.c:956      LDI16 RP1,0x000C
.org 0x4287
    CALL 0x4373 ; ui.c:957      CALL __sdiv
.org 0x428A
    MOV16 RP0,RP2 ; ui.c:958      MOV16 RP0,RP2
.org 0x428C
    SHL R0 ; ui.c:959      SHL R0
.org 0x428E
    RCL R1 ; ui.c:960      RCL R1
.org 0x4290
    LDI R1,0x00 ; ui.c:961      LDI R1,0
.org 0x4293
    STXI [RP3+4],R0 ; ui.c:962      STXI [RP3+4],R0
.org 0x4296
    LDI16 RP0,0x0005 ; ui.c:963      LDI16 RP0,5
.org 0x429A
    ADD16 RP0,RP3 ; ui.c:964      ADD16 RP0,RP3
.org 0x429C
    PUSH16 RP0 ; ui.c:965      PUSH16 RP0
.org 0x429E
    LDI16 RP0,0x81A2 ; ui.c:966      LDI16 RP0,c_6E616D6573
.org 0x42A2
    LDXI R2,[RP3+4] ; ui.c:967      LDXI R2,[RP3+4]
.org 0x42A5
    LDI R3,0x00 ; ui.c:968      LDI R3,0
.org 0x42A8
    ADD16 RP0,RP1 ; ui.c:969      ADD16 RP0,RP1
.org 0x42AA
    LDX R0,[RP0] ; ui.c:970      LDX R0,[RP0]
.org 0x42AC
    LDI R1,0x00 ; ui.c:971      LDI R1,0
.org 0x42AF
    LDI R1,0x00 ; ui.c:972      LDI R1,0
.org 0x42B2
    POP16 RP1 ; ui.c:973      POP16 RP1
.org 0x42B4
    STX [RP1],R0 ; ui.c:974      STX [RP1],R0
.org 0x42B6
    LDI16 RP0,0x0005 ; ui.c:975      LDI16 RP0,5
.org 0x42BA
    ADD16 RP0,RP3 ; ui.c:976      ADD16 RP0,RP3
.org 0x42BC
    INC16 RP0 ; ui.c:977      INC16 RP0
.org 0x42BE
    PUSH16 RP0 ; ui.c:978      PUSH16 RP0
.org 0x42C0
    LDI16 RP0,0x81A2 ; ui.c:979      LDI16 RP0,c_6E616D6573
.org 0x42C4
    PUSH16 RP0 ; ui.c:980      PUSH16 RP0
.org 0x42C6
    LDXI R0,[RP3+4] ; ui.c:981      LDXI R0,[RP3+4]
.org 0x42C9
    LDI R1,0x00 ; ui.c:982      LDI R1,0
.org 0x42CC
    INC16 RP0 ; ui.c:983      INC16 RP0
.org 0x42CE
    MOV16 RP1,RP0 ; ui.c:984      MOV16 RP1,RP0
.org 0x42D0
    POP16 RP0 ; ui.c:985      POP16 RP0
.org 0x42D2
    ADD16 RP0,RP1 ; ui.c:986      ADD16 RP0,RP1
.org 0x42D4
    LDX R0,[RP0] ; ui.c:987      LDX R0,[RP0]
.org 0x42D6
    LDI R1,0x00 ; ui.c:988      LDI R1,0
.org 0x42D9
    LDI R1,0x00 ; ui.c:989      LDI R1,0
.org 0x42DC
    POP16 RP1 ; ui.c:990      POP16 RP1
.org 0x42DE
    STX [RP1],R0 ; ui.c:991      STX [RP1],R0
.org 0x42E0
    LDI16 RP0,0x0005 ; ui.c:992      LDI16 RP0,5
.org 0x42E4
    ADD16 RP0,RP3 ; ui.c:993      ADD16 RP0,RP3
.org 0x42E6
    INC16 RP0 ; ui.c:994      INC16 RP0
.org 0x42E8
    INC16 RP0 ; ui.c:995      INC16 RP0
.org 0x42EA
    PUSH16 RP0 ; ui.c:996      PUSH16 RP0
.org 0x42EC
    LDI16 RP0,0x0030 ; ui.c:997      LDI16 RP0,0x0030
.org 0x42F0
    PUSH16 RP0 ; ui.c:998      PUSH16 RP0
.org 0x42F2
    LDXI R0,[RP3+3] ; ui.c:999      LDXI R0,[RP3+3]
.org 0x42F5
    LDI R1,0x00 ; ui.c:1000      LDI R1,0
.org 0x42F8
    LDI16 RP1,0x000C ; ui.c:1001      LDI16 RP1,0x000C
.org 0x42FC
    CALL 0x4373 ; ui.c:1002      CALL __sdiv
.org 0x42FF
    MOV16 RP1,RP0 ; ui.c:1003      MOV16 RP1,RP0
.org 0x4301
    POP16 RP0 ; ui.c:1004      POP16 RP0
.org 0x4303
    ADD16 RP0,RP1 ; ui.c:1005      ADD16 RP0,RP1
.org 0x4305
    LDI R1,0x00 ; ui.c:1006      LDI R1,0
.org 0x4308
    POP16 RP1 ; ui.c:1007      POP16 RP1
.org 0x430A
    STX [RP1],R0 ; ui.c:1008      STX [RP1],R0
.org 0x430C
    LDI16 RP0,0x0005 ; ui.c:1012      LDI16 RP0,0x0005
.org 0x4310
    PUSH16 RP0 ; ui.c:1013      PUSH16 RP0
.org 0x4312
    LDXI R0,[RP3+2] ; ui.c:1014      LDXI R0,[RP3+2]
.org 0x4315
    LDI R1,0x00 ; ui.c:1015      LDI R1,0
.org 0x4318
    SHL R0 ; ui.c:1016      SHL R0
.org 0x431A
    RCL R1 ; ui.c:1017      RCL R1
.org 0x431C
    SHL R0 ; ui.c:1018      SHL R0
.org 0x431E
    RCL R1 ; ui.c:1019      RCL R1
.org 0x4320
    MOV16 RP1,RP0 ; ui.c:1020      MOV16 RP1,RP0
.org 0x4322
    POP16 RP0 ; ui.c:1021      POP16 RP0
.org 0x4324
    ADD16 RP0,RP1 ; ui.c:1022      ADD16 RP0,RP1
.org 0x4326
    LDI R1,0x00 ; ui.c:1023      LDI R1,0
.org 0x4329
    LDI R1,0x00 ; ui.c:1024      LDI R1,0
.org 0x432C
    PUSH16 RP0 ; ui.c:1025      PUSH16 RP0
.org 0x432E
    LDXI R0,[RP3+1] ; ui.c:1026      LDXI R0,[RP3+1]
.org 0x4331
    LDI R1,0x00 ; ui.c:1027      LDI R1,0
.org 0x4334
    LDI R1,0x00 ; ui.c:1028      LDI R1,0
.org 0x4337
    PUSH16 RP0 ; ui.c:1029      PUSH16 RP0
.org 0x4339
    LDI16 RP0,0x0005 ; ui.c:1030      LDI16 RP0,5
.org 0x433D
    ADD16 RP0,RP3 ; ui.c:1031      ADD16 RP0,RP3
.org 0x433F
    PUSH16 RP0 ; ui.c:1032      PUSH16 RP0
.org 0x4341
    CALL 0x45E1 ; ui.c:1033      CALL c_746578745F6174
.org 0x4344
    ADJSP +6 ; ui.c:1034      ADJSP +6
.org 0x4346
    LDXI R0,[RP3+2] ; ui.c:1037      LDXI R0,[RP3+2]
.org 0x4349
    LDI R1,0x00 ; ui.c:1038      LDI R1,0
.org 0x434C
    INC16 RP0 ; ui.c:1039      INC16 RP0
.org 0x434E
    LDI R1,0x00 ; ui.c:1040      LDI R1,0
.org 0x4351
    STXI [RP3+2],R0 ; ui.c:1041      STXI [RP3+2],R0
.org 0x4354
    LDXI R0,[RP3+2] ; ui.c:1043      LDXI R0,[RP3+2]
.org 0x4357
    LDI R1,0x00 ; ui.c:1044      LDI R1,0
.org 0x435A
    LDI16 RP1,0x0008 ; ui.c:1045      LDI16 RP1,0x0008
.org 0x435E
    CMP16 RP0,RP1 ; ui.c:1046      CMP16 RP0,RP1
.org 0x4360
    BGE +3 ; ui.c:1047      BGE +3
.org 0x4362
    JMP 0x4171 ; ui.c:1048      JMP L_70
.org 0x4365
    LDI16 RP0,0x0000 ; ui.c:1052      LDI16 RP0,0
.org 0x4369
    LDI16 RP1,0x000C ; ui.c:1054      LDI16 RP1,12
.org 0x436D
    ADD16 RP3,RP1 ; ui.c:1055      ADD16 RP3,RP1
.org 0x436F
    RET ; ui.c:1056      RET
.org 0x4370
    HALT ; ui.c:1058      HALT
.org 0x4371
    JR -3 ; ui.c:1059      JR __frame_fault
.org 0x4373
    PUSH16 RP3 ; ui.c:1064      PUSH16 RP3
.org 0x4375
    LDI R7,0x00 ; ui.c:1065      LDI R7,0
.org 0x4378
    TEST R1,R1 ; ui.c:1066      TEST R1,R1
.org 0x437A
    BPL +9 ; ui.c:1067      BPL __div_rhs
.org 0x437C
    NOT R0 ; ui.c:1068      NOT R0
.org 0x437E
    NOT R1 ; ui.c:1069      NOT R1
.org 0x4380
    INC16 RP0 ; ui.c:1070      INC16 RP0
.org 0x4382
    LDI R7,0x03 ; ui.c:1071      LDI R7,3
.org 0x4385
    TEST R3,R3 ; ui.c:1073      TEST R3,R3
.org 0x4387
    BPL +16 ; ui.c:1074      BPL __div_run
.org 0x4389
    NOT R2 ; ui.c:1075      NOT R2
.org 0x438B
    NOT R3 ; ui.c:1076      NOT R3
.org 0x438D
    INC16 RP1 ; ui.c:1077      INC16 RP1
.org 0x438F
    XORI R7,0x01 ; ui.c:1078      XORI R7,1
.org 0x4392
    JR +5 ; ui.c:1079      JR __div_run
.org 0x4394
    PUSH16 RP3 ; ui.c:1081      PUSH16 RP3
.org 0x4396
    LDI R7,0x00 ; ui.c:1082      LDI R7,0
.org 0x4399
    MOV R6,R2 ; ui.c:1084      MOV R6,R2
.org 0x439B
    OR R6,R3 ; ui.c:1085      OR R6,R3
.org 0x439D
    BEQ +46 ; ui.c:1086      BEQ __div_zero
.org 0x439F
    LDI R6,0x10 ; ui.c:1087      LDI R6,16
.org 0x43A2
    LDI16 RP2,0x0000 ; ui.c:1088      LDI16 RP2,0
.org 0x43A6
    ADD16 RP0,RP0 ; ui.c:1090      ADD16 RP0,RP0
.org 0x43A8
    ADC16 RP2,RP2 ; ui.c:1091      ADC16 RP2,RP2
.org 0x43AA
    CMP16 RP2,RP1 ; ui.c:1092      CMP16 RP2,RP1
.org 0x43AC
    BLO +4 ; ui.c:1093      BLO __div_next
.org 0x43AE
    SUB16 RP2,RP1 ; ui.c:1094      SUB16 RP2,RP1
.org 0x43B0
    INC16 RP0 ; ui.c:1095      INC16 RP0
.org 0x43B2
    DEC R6 ; ui.c:1097      DEC R6
.org 0x43B4
    BNE -16 ; ui.c:1098      BNE __div_loop
.org 0x43B6
    SHR R7 ; ui.c:1099      SHR R7
.org 0x43B8
    BCC +6 ; ui.c:1100      BCC __div_sign_r
.org 0x43BA
    NOT R0 ; ui.c:1101      NOT R0
.org 0x43BC
    NOT R1 ; ui.c:1102      NOT R1
.org 0x43BE
    INC16 RP0 ; ui.c:1103      INC16 RP0
.org 0x43C0
    SHR R7 ; ui.c:1105      SHR R7
.org 0x43C2
    BCC +6 ; ui.c:1106      BCC __div_done
.org 0x43C4
    NOT R4 ; ui.c:1107      NOT R4
.org 0x43C6
    NOT R5 ; ui.c:1108      NOT R5
.org 0x43C8
    INC16 RP2 ; ui.c:1109      INC16 RP2
.org 0x43CA
    POP16 RP3 ; ui.c:1111      POP16 RP3
.org 0x43CC
    RET ; ui.c:1112      RET
.org 0x43CD
    HALT ; ui.c:1114      HALT
.org 0x43CE
    JR -3 ; ui.c:1115      JR __div_zero
.org 0x43D0
    .byte 0x41,0x48,0x4E,0x20,0x54,0x52,0x41,0x43,0x4B,0x45,0x52,0x20,0x56,0x30,0x35,0x32
.org 0x43E0
    .byte 0x42,0x00
.org 0x43E2
    .byte 0x42,0x50,0x4D,0x00
.org 0x43E6
    .byte 0x4F,0x43,0x54,0x00
.org 0x43EA
    .byte 0x52,0x4F,0x57,0x00
.org 0x43EE
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x53,0x50,0x41
.org 0x43FE
    .byte 0x43,0x45,0x20,0x50,0x4C,0x41,0x59,0x20,0x53,0x54,0x4F,0x50,0x00
.org 0x440B
    .byte 0x5A,0x20,0x53,0x20,0x58,0x20,0x44,0x20,0x43,0x20,0x56,0x20,0x47,0x20,0x42,0x20
.org 0x441B
    .byte 0x48,0x20,0x4E,0x20,0x4A,0x20,0x4D,0x20,0x4E,0x4F,0x54,0x45,0x53,0x00
.org 0x4429
    .byte 0x46,0x31,0x20,0x46,0x32,0x20,0x4F,0x43,0x54,0x41,0x56,0x45,0x20,0x20,0x46,0x33
.org 0x4439
    .byte 0x20,0x46,0x34,0x20,0x54,0x45,0x4D,0x50,0x4F,0x00
.org 0x4443
    .byte 0x46,0x35,0x20,0x46,0x4D,0x20,0x46,0x36,0x20,0x53,0x4F,0x4E,0x47,0x20,0x46,0x37
.org 0x4453
    .byte 0x20,0x46,0x39,0x20,0x50,0x41,0x54,0x54,0x45,0x52,0x4E,0x00
.org 0x445F
    .byte 0x50,0x41,0x54,0x00
.org 0x4463
    .byte 0x46,0x31,0x30,0x20,0x53,0x41,0x56,0x45,0x20,0x46,0x31,0x31,0x20,0x4C,0x4F,0x41
.org 0x4473
    .byte 0x44,0x20,0x46,0x31,0x32,0x20,0x53,0x4C,0x4F,0x54,0x00
.org 0x447E
    .byte 0x50,0x4C,0x41,0x59,0x00
.org 0x4483
    .byte 0x53,0x54,0x4F,0x50,0x00
.org 0x4488
    .byte 0x43,0x20,0x43,0x53,0x44,0x20,0x44,0x53,0x45,0x20,0x46,0x20,0x46,0x53,0x47,0x20
.org 0x4498
    .byte 0x47,0x53,0x41,0x20,0x41,0x53,0x42,0x20
.org 0x44A0
    LDI16 RP0,0x81BA ; video.c:23      LDI16 RP0,c_666F6E745F726F7773
.org 0x44A4
    LDI16 RP1,0x4D90 ; video.c:24      LDI16 RP1,init_0
.org 0x44A8
    LDI16 RP2,0x00FC ; video.c:25      LDI16 RP2,252
.org 0x44AC
    PUSH16 RP3 ; video.c:26      PUSH16 RP3
.org 0x44AE
    LDX R6,[RP1] ; video.c:28      LDX R6,[RP1]
.org 0x44B0
    STX [RP0],R6 ; video.c:29      STX [RP0],R6
.org 0x44B2
    INC16 RP0 ; video.c:30      INC16 RP0
.org 0x44B4
    INC16 RP1 ; video.c:31      INC16 RP1
.org 0x44B6
    DEC16 RP2 ; video.c:32      DEC16 RP2
.org 0x44B8
    BNE -12 ; video.c:33      BNE L_1
.org 0x44BA
    POP16 RP3 ; video.c:34      POP16 RP3
.org 0x44BC
    LDI16 RP0,0x82B6 ; video.c:36      LDI16 RP0,c_636F6C6F7273
.org 0x44C0
    LDI16 RP1,0x4E8C ; video.c:37      LDI16 RP1,init_1
.org 0x44C4
    LDI16 RP2,0x0020 ; video.c:38      LDI16 RP2,32
.org 0x44C8
    PUSH16 RP3 ; video.c:39      PUSH16 RP3
.org 0x44CA
    LDX R6,[RP1] ; video.c:41      LDX R6,[RP1]
.org 0x44CC
    STX [RP0],R6 ; video.c:42      STX [RP0],R6
.org 0x44CE
    INC16 RP0 ; video.c:43      INC16 RP0
.org 0x44D0
    INC16 RP1 ; video.c:44      INC16 RP1
.org 0x44D2
    DEC16 RP2 ; video.c:45      DEC16 RP2
.org 0x44D4
    BNE -12 ; video.c:46      BNE L_2
.org 0x44D6
    POP16 RP3 ; video.c:47      POP16 RP3
.org 0x44D8
    RET ; video.c:48      RET
.org 0x44D9
    LDI16 RP1,0x0008 ; video.c:52      LDI16 RP1,8
.org 0x44DD
    SUB16 RP3,RP1 ; video.c:53      SUB16 RP3,RP1
.org 0x44DF
    LDI16 RP1,0xA000 ; video.c:54      LDI16 RP1,0xA000
.org 0x44E3
    CMP16 RP3,RP1 ; video.c:55      CMP16 RP3,RP1
.org 0x44E5
    BHS +3 ; video.c:56      BHS +3
.org 0x44E7
    JMP 0x4D8D ; video.c:57      JMP __frame_fault
.org 0x44EA
    LDI16 RP0,0xF100 ; video.c:61      LDI16 RP0,0xF100
.org 0x44EE
    PUSH16 RP0 ; video.c:62      PUSH16 RP0
.org 0x44F0
    LDI16 RP0,0x0000 ; video.c:63      LDI16 RP0,0x0000
.org 0x44F4
    LDI R1,0x00 ; video.c:64      LDI R1,0
.org 0x44F7
    POP16 RP1 ; video.c:65      POP16 RP1
.org 0x44F9
    STX [RP1],R0 ; video.c:66      STX [RP1],R0
.org 0x44FB
    LDI16 RP0,0xF107 ; video.c:67      LDI16 RP0,0xF107
.org 0x44FF
    PUSH16 RP0 ; video.c:68      PUSH16 RP0
.org 0x4501
    LDI16 RP0,0x0001 ; video.c:69      LDI16 RP0,0x0001
.org 0x4505
    LDI R1,0x00 ; video.c:70      LDI R1,0
.org 0x4508
    POP16 RP1 ; video.c:71      POP16 RP1
.org 0x450A
    STX [RP1],R0 ; video.c:72      STX [RP1],R0
.org 0x450C
    LDI16 RP0,0xF108 ; video.c:73      LDI16 RP0,0xF108
.org 0x4510
    PUSH16 RP0 ; video.c:74      PUSH16 RP0
.org 0x4512
    LDI16 RP0,0x0000 ; video.c:75      LDI16 RP0,0x0000
.org 0x4516
    LDI R1,0x00 ; video.c:76      LDI R1,0
.org 0x4519
    POP16 RP1 ; video.c:77      POP16 RP1
.org 0x451B
    STX [RP1],R0 ; video.c:78      STX [RP1],R0
.org 0x451D
    LDI16 RP0,0xF109 ; video.c:79      LDI16 RP0,0xF109
.org 0x4521
    PUSH16 RP0 ; video.c:80      PUSH16 RP0
.org 0x4523
    LDI16 RP0,0x0000 ; video.c:81      LDI16 RP0,0x0000
.org 0x4527
    LDI R1,0x00 ; video.c:82      LDI R1,0
.org 0x452A
    POP16 RP1 ; video.c:83      POP16 RP1
.org 0x452C
    STX [RP1],R0 ; video.c:84      STX [RP1],R0
.org 0x452E
    LDI16 RP0,0xF600 ; video.c:85      LDI16 RP0,0xF600
.org 0x4532
    PUSH16 RP0 ; video.c:86      PUSH16 RP0
.org 0x4534
    CALL 0x48F0 ; video.c:87      CALL c_61646472657373
.org 0x4537
    ADJSP +2 ; video.c:88      ADJSP +2
.org 0x4539
    LDI16 RP0,0x0000 ; video.c:89      LDI16 RP0,0x0000
.org 0x453D
    STXI16 [RP3+0],RP0 ; video.c:90      STXI16 [RP3+0],RP0
.org 0x4540
    JR +25 ; video.c:91      JR L_11
.org 0x4542
    LDI16 RP0,0xF106 ; video.c:93      LDI16 RP0,0xF106
.org 0x4546
    PUSH16 RP0 ; video.c:94      PUSH16 RP0
.org 0x4548
    LDI16 RP0,0x0000 ; video.c:95      LDI16 RP0,0x0000
.org 0x454C
    LDI R1,0x00 ; video.c:96      LDI R1,0
.org 0x454F
    POP16 RP1 ; video.c:97      POP16 RP1
.org 0x4551
    STX [RP1],R0 ; video.c:98      STX [RP1],R0
.org 0x4553
    LDXI16 RP0,[RP3+0] ; video.c:100      LDXI16 RP0,[RP3+0]
.org 0x4556
    INC16 RP0 ; video.c:101      INC16 RP0
.org 0x4558
    STXI16 [RP3+0],RP0 ; video.c:102      STXI16 [RP3+0],RP0
.org 0x455B
    LDXI16 RP0,[RP3+0] ; video.c:104      LDXI16 RP0,[RP3+0]
.org 0x455E
    LDI16 RP1,0x0200 ; video.c:105      LDI16 RP1,0x0200
.org 0x4562
    CMP16 RP0,RP1 ; video.c:106      CMP16 RP0,RP1
.org 0x4564
    BLO -36 ; video.c:107      BLO L_8
.org 0x4566
    CALL 0x4AB4 ; video.c:111      CALL c_617274
.org 0x4569
    LDI16 RP0,0xF110 ; video.c:112      LDI16 RP0,0xF110
.org 0x456D
    PUSH16 RP0 ; video.c:113      PUSH16 RP0
.org 0x456F
    LDI16 RP0,0x0000 ; video.c:114      LDI16 RP0,0x0000
.org 0x4573
    LDI R1,0x00 ; video.c:115      LDI R1,0
.org 0x4576
    POP16 RP1 ; video.c:116      POP16 RP1
.org 0x4578
    STX [RP1],R0 ; video.c:117      STX [RP1],R0
.org 0x457A
    LDI16 RP0,0xF111 ; video.c:118      LDI16 RP0,0xF111
.org 0x457E
    PUSH16 RP0 ; video.c:119      PUSH16 RP0
.org 0x4580
    LDI16 RP0,0x0000 ; video.c:120      LDI16 RP0,0x0000
.org 0x4584
    LDI R1,0x00 ; video.c:121      LDI R1,0
.org 0x4587
    POP16 RP1 ; video.c:122      POP16 RP1
.org 0x4589
    STX [RP1],R0 ; video.c:123      STX [RP1],R0
.org 0x458B
    LDI16 RP0,0x0000 ; video.c:124      LDI16 RP0,0x0000
.org 0x458F
    STXI16 [RP3+0],RP0 ; video.c:125      STXI16 [RP3+0],RP0
.org 0x4592
    JR +35 ; video.c:126      JR L_16
.org 0x4594
    LDI16 RP0,0xF112 ; video.c:128      LDI16 RP0,0xF112
.org 0x4598
    PUSH16 RP0 ; video.c:129      PUSH16 RP0
.org 0x459A
    LDI16 RP0,0x82B6 ; video.c:130      LDI16 RP0,c_636F6C6F7273
.org 0x459E
    LDXI16 RP1,[RP3+0] ; video.c:131      LDXI16 RP1,[RP3+0]
.org 0x45A1
    ADD16 RP0,RP1 ; video.c:132      ADD16 RP0,RP1
.org 0x45A3
    LDX R0,[RP0] ; video.c:133      LDX R0,[RP0]
.org 0x45A5
    LDI R1,0x00 ; video.c:134      LDI R1,0
.org 0x45A8
    LDI R1,0x00 ; video.c:135      LDI R1,0
.org 0x45AB
    POP16 RP1 ; video.c:136      POP16 RP1
.org 0x45AD
    STX [RP1],R0 ; video.c:137      STX [RP1],R0
.org 0x45AF
    LDXI16 RP0,[RP3+0] ; video.c:139      LDXI16 RP0,[RP3+0]
.org 0x45B2
    INC16 RP0 ; video.c:140      INC16 RP0
.org 0x45B4
    STXI16 [RP3+0],RP0 ; video.c:141      STXI16 [RP3+0],RP0
.org 0x45B7
    LDXI16 RP0,[RP3+0] ; video.c:143      LDXI16 RP0,[RP3+0]
.org 0x45BA
    LDI16 RP1,0x0020 ; video.c:144      LDI16 RP1,0x0020
.org 0x45BE
    CMP16 RP0,RP1 ; video.c:145      CMP16 RP0,RP1
.org 0x45C0
    BLO -46 ; video.c:146      BLO L_13
.org 0x45C2
    CALL 0x4A52 ; video.c:150      CALL c_626C616E6B
.org 0x45C5
    LDI16 RP0,0xF100 ; video.c:151      LDI16 RP0,0xF100
.org 0x45C9
    PUSH16 RP0 ; video.c:152      PUSH16 RP0
.org 0x45CB
    LDI16 RP0,0x0005 ; video.c:153      LDI16 RP0,0x0005
.org 0x45CF
    LDI R1,0x00 ; video.c:154      LDI R1,0
.org 0x45D2
    POP16 RP1 ; video.c:155      POP16 RP1
.org 0x45D4
    STX [RP1],R0 ; video.c:156      STX [RP1],R0
.org 0x45D6
    LDI16 RP0,0x0000 ; video.c:158      LDI16 RP0,0
.org 0x45DA
    LDI16 RP1,0x0008 ; video.c:160      LDI16 RP1,8
.org 0x45DE
    ADD16 RP3,RP1 ; video.c:161      ADD16 RP3,RP1
.org 0x45E0
    RET ; video.c:162      RET
.org 0x45E1
    LDI16 RP1,0x0008 ; video.c:166      LDI16 RP1,8
.org 0x45E5
    SUB16 RP3,RP1 ; video.c:167      SUB16 RP3,RP1
.org 0x45E7
    LDI16 RP1,0xA000 ; video.c:168      LDI16 RP1,0xA000
.org 0x45EB
    CMP16 RP3,RP1 ; video.c:169      CMP16 RP3,RP1
.org 0x45ED
    BHS +3 ; video.c:170      BHS +3
.org 0x45EF
    JMP 0x4D8D ; video.c:171      JMP __frame_fault
.org 0x45F2
    LDS16 RP0,[SP+6] ; video.c:172      LDS16 RP0,[SP+6]
.org 0x45F5
    STXI [RP3+0],R0 ; video.c:173      STXI [RP3+0],R0
.org 0x45F8
    LDS16 RP0,[SP+4] ; video.c:174      LDS16 RP0,[SP+4]
.org 0x45FB
    STXI [RP3+1],R0 ; video.c:175      STXI [RP3+1],R0
.org 0x45FE
    LDS16 RP0,[SP+2] ; video.c:176      LDS16 RP0,[SP+2]
.org 0x4601
    STXI16 [RP3+2],RP0 ; video.c:177      STXI16 [RP3+2],RP0
.org 0x4604
    LDI16 RP0,0xD600 ; video.c:180      LDI16 RP0,0xD600
.org 0x4608
    PUSH16 RP0 ; video.c:181      PUSH16 RP0
.org 0x460A
    LDXI R0,[RP3+1] ; video.c:182      LDXI R0,[RP3+1]
.org 0x460D
    LDI R1,0x00 ; video.c:183      LDI R1,0
.org 0x4610
    SHL R0 ; video.c:184      SHL R0
.org 0x4612
    RCL R1 ; video.c:185      RCL R1
.org 0x4614
    SHL R0 ; video.c:186      SHL R0
.org 0x4616
    RCL R1 ; video.c:187      RCL R1
.org 0x4618
    SHL R0 ; video.c:188      SHL R0
.org 0x461A
    RCL R1 ; video.c:189      RCL R1
.org 0x461C
    SHL R0 ; video.c:190      SHL R0
.org 0x461E
    RCL R1 ; video.c:191      RCL R1
.org 0x4620
    SHL R0 ; video.c:192      SHL R0
.org 0x4622
    RCL R1 ; video.c:193      RCL R1
.org 0x4624
    SHL R0 ; video.c:194      SHL R0
.org 0x4626
    RCL R1 ; video.c:195      RCL R1
.org 0x4628
    SHL R0 ; video.c:196      SHL R0
.org 0x462A
    RCL R1 ; video.c:197      RCL R1
.org 0x462C
    MOV16 RP1,RP0 ; video.c:198      MOV16 RP1,RP0
.org 0x462E
    POP16 RP0 ; video.c:199      POP16 RP0
.org 0x4630
    ADD16 RP0,RP1 ; video.c:200      ADD16 RP0,RP1
.org 0x4632
    PUSH16 RP0 ; video.c:201      PUSH16 RP0
.org 0x4634
    LDXI R0,[RP3+0] ; video.c:202      LDXI R0,[RP3+0]
.org 0x4637
    LDI R1,0x00 ; video.c:203      LDI R1,0
.org 0x463A
    SHL R0 ; video.c:204      SHL R0
.org 0x463C
    RCL R1 ; video.c:205      RCL R1
.org 0x463E
    MOV16 RP1,RP0 ; video.c:206      MOV16 RP1,RP0
.org 0x4640
    POP16 RP0 ; video.c:207      POP16 RP0
.org 0x4642
    ADD16 RP0,RP1 ; video.c:208      ADD16 RP0,RP1
.org 0x4644
    PUSH16 RP0 ; video.c:209      PUSH16 RP0
.org 0x4646
    CALL 0x48F0 ; video.c:210      CALL c_61646472657373
.org 0x4649
    ADJSP +2 ; video.c:211      ADJSP +2
.org 0x464B
    JR +39 ; video.c:212      JR L_24
.org 0x464D
    LDXI16 RP0,[RP3+2] ; video.c:214      LDXI16 RP0,[RP3+2]
.org 0x4650
    LDX R0,[RP0] ; video.c:215      LDX R0,[RP0]
.org 0x4652
    LDI R1,0x00 ; video.c:216      LDI R1,0
.org 0x4655
    LDI R1,0x00 ; video.c:217      LDI R1,0
.org 0x4658
    LDI R1,0x00 ; video.c:218      LDI R1,0
.org 0x465B
    PUSH16 RP0 ; video.c:219      PUSH16 RP0
.org 0x465D
    CALL 0x4983 ; video.c:220      CALL c_676C797068
.org 0x4660
    ADJSP +2 ; video.c:221      ADJSP +2
.org 0x4662
    LDI R1,0x00 ; video.c:222      LDI R1,0
.org 0x4665
    PUSH16 RP0 ; video.c:223      PUSH16 RP0
.org 0x4667
    CALL 0x493D ; video.c:224      CALL c_74696C65
.org 0x466A
    ADJSP +2 ; video.c:225      ADJSP +2
.org 0x466C
    LDXI16 RP0,[RP3+2] ; video.c:226      LDXI16 RP0,[RP3+2]
.org 0x466F
    INC16 RP0 ; video.c:227      INC16 RP0
.org 0x4671
    STXI16 [RP3+2],RP0 ; video.c:228      STXI16 [RP3+2],RP0
.org 0x4674
    LDXI16 RP0,[RP3+2] ; video.c:232      LDXI16 RP0,[RP3+2]
.org 0x4677
    LDX R0,[RP0] ; video.c:233      LDX R0,[RP0]
.org 0x4679
    LDI R1,0x00 ; video.c:234      LDI R1,0
.org 0x467C
    OR R0,R1 ; video.c:235      OR R0,R1
.org 0x467E
    BNE -51 ; video.c:236      BNE L_21
.org 0x4680
    LDI16 RP0,0x0000 ; video.c:241      LDI16 RP0,0
.org 0x4684
    LDI16 RP1,0x0008 ; video.c:243      LDI16 RP1,8
.org 0x4688
    ADD16 RP3,RP1 ; video.c:244      ADD16 RP3,RP1
.org 0x468A
    RET ; video.c:245      RET
.org 0x468B
    LDI16 RP1,0x0008 ; video.c:249      LDI16 RP1,8
.org 0x468F
    SUB16 RP3,RP1 ; video.c:250      SUB16 RP3,RP1
.org 0x4691
    LDI16 RP1,0xA000 ; video.c:251      LDI16 RP1,0xA000
.org 0x4695
    CMP16 RP3,RP1 ; video.c:252      CMP16 RP3,RP1
.org 0x4697
    BHS +3 ; video.c:253      BHS +3
.org 0x4699
    JMP 0x4D8D ; video.c:254      JMP __frame_fault
.org 0x469C
    LDS16 RP0,[SP+6] ; video.c:255      LDS16 RP0,[SP+6]
.org 0x469F
    STXI [RP3+0],R0 ; video.c:256      STXI [RP3+0],R0
.org 0x46A2
    LDS16 RP0,[SP+4] ; video.c:257      LDS16 RP0,[SP+4]
.org 0x46A5
    STXI [RP3+1],R0 ; video.c:258      STXI [RP3+1],R0
.org 0x46A8
    LDS16 RP0,[SP+2] ; video.c:259      LDS16 RP0,[SP+2]
.org 0x46AB
    STXI [RP3+2],R0 ; video.c:260      STXI [RP3+2],R0
.org 0x46AE
    LDI16 RP0,0xD600 ; video.c:263      LDI16 RP0,0xD600
.org 0x46B2
    PUSH16 RP0 ; video.c:264      PUSH16 RP0
.org 0x46B4
    LDXI R0,[RP3+1] ; video.c:265      LDXI R0,[RP3+1]
.org 0x46B7
    LDI R1,0x00 ; video.c:266      LDI R1,0
.org 0x46BA
    SHL R0 ; video.c:267      SHL R0
.org 0x46BC
    RCL R1 ; video.c:268      RCL R1
.org 0x46BE
    SHL R0 ; video.c:269      SHL R0
.org 0x46C0
    RCL R1 ; video.c:270      RCL R1
.org 0x46C2
    SHL R0 ; video.c:271      SHL R0
.org 0x46C4
    RCL R1 ; video.c:272      RCL R1
.org 0x46C6
    SHL R0 ; video.c:273      SHL R0
.org 0x46C8
    RCL R1 ; video.c:274      RCL R1
.org 0x46CA
    SHL R0 ; video.c:275      SHL R0
.org 0x46CC
    RCL R1 ; video.c:276      RCL R1
.org 0x46CE
    SHL R0 ; video.c:277      SHL R0
.org 0x46D0
    RCL R1 ; video.c:278      RCL R1
.org 0x46D2
    SHL R0 ; video.c:279      SHL R0
.org 0x46D4
    RCL R1 ; video.c:280      RCL R1
.org 0x46D6
    MOV16 RP1,RP0 ; video.c:281      MOV16 RP1,RP0
.org 0x46D8
    POP16 RP0 ; video.c:282      POP16 RP0
.org 0x46DA
    ADD16 RP0,RP1 ; video.c:283      ADD16 RP0,RP1
.org 0x46DC
    PUSH16 RP0 ; video.c:284      PUSH16 RP0
.org 0x46DE
    LDXI R0,[RP3+0] ; video.c:285      LDXI R0,[RP3+0]
.org 0x46E1
    LDI R1,0x00 ; video.c:286      LDI R1,0
.org 0x46E4
    SHL R0 ; video.c:287      SHL R0
.org 0x46E6
    RCL R1 ; video.c:288      RCL R1
.org 0x46E8
    MOV16 RP1,RP0 ; video.c:289      MOV16 RP1,RP0
.org 0x46EA
    POP16 RP0 ; video.c:290      POP16 RP0
.org 0x46EC
    ADD16 RP0,RP1 ; video.c:291      ADD16 RP0,RP1
.org 0x46EE
    PUSH16 RP0 ; video.c:292      PUSH16 RP0
.org 0x46F0
    CALL 0x48F0 ; video.c:293      CALL c_61646472657373
.org 0x46F3
    ADJSP +2 ; video.c:294      ADJSP +2
.org 0x46F5
    LDXI R0,[RP3+2] ; video.c:295      LDXI R0,[RP3+2]
.org 0x46F8
    LDI R1,0x00 ; video.c:296      LDI R1,0
.org 0x46FB
    LDI R1,0x00 ; video.c:297      LDI R1,0
.org 0x46FE
    PUSH16 RP0 ; video.c:298      PUSH16 RP0
.org 0x4700
    CALL 0x493D ; video.c:299      CALL c_74696C65
.org 0x4703
    ADJSP +2 ; video.c:300      ADJSP +2
.org 0x4705
    LDI16 RP0,0x0000 ; video.c:302      LDI16 RP0,0
.org 0x4709
    LDI16 RP1,0x0008 ; video.c:304      LDI16 RP1,8
.org 0x470D
    ADD16 RP3,RP1 ; video.c:305      ADD16 RP3,RP1
.org 0x470F
    RET ; video.c:306      RET
.org 0x4710
    LDI16 RP1,0x0008 ; video.c:310      LDI16 RP1,8
.org 0x4714
    SUB16 RP3,RP1 ; video.c:311      SUB16 RP3,RP1
.org 0x4716
    LDI16 RP1,0xA000 ; video.c:312      LDI16 RP1,0xA000
.org 0x471A
    CMP16 RP3,RP1 ; video.c:313      CMP16 RP3,RP1
.org 0x471C
    BHS +3 ; video.c:314      BHS +3
.org 0x471E
    JMP 0x4D8D ; video.c:315      JMP __frame_fault
.org 0x4721
    JR +0 ; video.c:318      JR L_36
.org 0x4723
    LDI16 RP0,0xF101 ; video.c:323      LDI16 RP0,0xF101
.org 0x4727
    LDX R0,[RP0] ; video.c:324      LDX R0,[RP0]
.org 0x4729
    LDI R1,0x00 ; video.c:325      LDI R1,0
.org 0x472C
    ANDI R0,0x01 ; video.c:326      ANDI R0,1
.org 0x472F
    LDI R1,0x00 ; video.c:327      LDI R1,0
.org 0x4732
    OR R0,R1 ; video.c:328      OR R0,R1
.org 0x4734
    BNE -19 ; video.c:329      BNE L_33
.org 0x4736
    JR +0 ; video.c:333      JR L_42
.org 0x4738
    LDI16 RP0,0xF101 ; video.c:338      LDI16 RP0,0xF101
.org 0x473C
    LDX R0,[RP0] ; video.c:339      LDX R0,[RP0]
.org 0x473E
    LDI R1,0x00 ; video.c:340      LDI R1,0
.org 0x4741
    ANDI R0,0x01 ; video.c:341      ANDI R0,1
.org 0x4744
    LDI R1,0x00 ; video.c:342      LDI R1,0
.org 0x4747
    OR R0,R1 ; video.c:343      OR R0,R1
.org 0x4749
    LDI16 RP0,0x0000 ; video.c:344      LDI16 RP0,0
.org 0x474D
    BNE +2 ; video.c:345      BNE +2
.org 0x474F
    INC16 RP0 ; video.c:346      INC16 RP0
.org 0x4751
    OR R0,R1 ; video.c:347      OR R0,R1
.org 0x4753
    BNE -29 ; video.c:348      BNE L_39
.org 0x4755
    LDI16 RP0,0x0000 ; video.c:353      LDI16 RP0,0
.org 0x4759
    LDI16 RP1,0x0008 ; video.c:355      LDI16 RP1,8
.org 0x475D
    ADD16 RP3,RP1 ; video.c:356      ADD16 RP3,RP1
.org 0x475F
    RET ; video.c:357      RET
.org 0x4760
    LDI16 RP1,0x000C ; video.c:361      LDI16 RP1,12
.org 0x4764
    SUB16 RP3,RP1 ; video.c:362      SUB16 RP3,RP1
.org 0x4766
    LDI16 RP1,0xA000 ; video.c:363      LDI16 RP1,0xA000
.org 0x476A
    CMP16 RP3,RP1 ; video.c:364      CMP16 RP3,RP1
.org 0x476C
    BHS +3 ; video.c:365      BHS +3
.org 0x476E
    JMP 0x4D8D ; video.c:366      JMP __frame_fault
.org 0x4771
    LDS16 RP0,[SP+8] ; video.c:367      LDS16 RP0,[SP+8]
.org 0x4774
    STXI [RP3+0],R0 ; video.c:368      STXI [RP3+0],R0
.org 0x4777
    LDS16 RP0,[SP+6] ; video.c:369      LDS16 RP0,[SP+6]
.org 0x477A
    STXI [RP3+1],R0 ; video.c:370      STXI [RP3+1],R0
.org 0x477D
    LDS16 RP0,[SP+4] ; video.c:371      LDS16 RP0,[SP+4]
.org 0x4780
    STXI [RP3+2],R0 ; video.c:372      STXI [RP3+2],R0
.org 0x4783
    LDS16 RP0,[SP+2] ; video.c:373      LDS16 RP0,[SP+2]
.org 0x4786
    STXI [RP3+3],R0 ; video.c:374      STXI [RP3+3],R0
.org 0x4789
    LDI16 RP0,0x0000 ; video.c:379      LDI16 RP0,0x0000
.org 0x478D
    LDI R1,0x00 ; video.c:380      LDI R1,0
.org 0x4790
    STXI [RP3+4],R0 ; video.c:381      STXI [RP3+4],R0
.org 0x4793
    JMP 0x48A2 ; video.c:382      JMP L_53
.org 0x4796
    LDI16 RP0,0x0000 ; video.c:384      LDI16 RP0,0x0000
.org 0x479A
    LDI R1,0x00 ; video.c:385      LDI R1,0
.org 0x479D
    STXI [RP3+5],R0 ; video.c:386      STXI [RP3+5],R0
.org 0x47A0
    JMP 0x4881 ; video.c:387      JMP L_58
.org 0x47A3
    LDXI R0,[RP3+4] ; video.c:389      LDXI R0,[RP3+4]
.org 0x47A6
    LDI R1,0x00 ; video.c:390      LDI R1,0
.org 0x47A9
    OR R0,R1 ; video.c:391      OR R0,R1
.org 0x47AB
    BEQ +44 ; video.c:392      BEQ L_65
.org 0x47AD
    LDXI R0,[RP3+4] ; video.c:394      LDXI R0,[RP3+4]
.org 0x47B0
    LDI R1,0x00 ; video.c:395      LDI R1,0
.org 0x47B3
    PUSH16 RP0 ; video.c:396      PUSH16 RP0
.org 0x47B5
    LDXI R0,[RP3+3] ; video.c:397      LDXI R0,[RP3+3]
.org 0x47B8
    LDI R1,0x00 ; video.c:398      LDI R1,0
.org 0x47BB
    DEC16 RP0 ; video.c:399      DEC16 RP0
.org 0x47BD
    MOV16 RP1,RP0 ; video.c:400      MOV16 RP1,RP0
.org 0x47BF
    POP16 RP0 ; video.c:401      POP16 RP0
.org 0x47C1
    CMP16 RP0,RP1 ; video.c:402      CMP16 RP0,RP1
.org 0x47C3
    LDI16 RP0,0x0001 ; video.c:403      LDI16 RP0,1
.org 0x47C7
    BEQ +4 ; video.c:404      BEQ +4
.org 0x47C9
    LDI16 RP0,0x0000 ; video.c:405      LDI16 RP0,0
.org 0x47CD
    OR R0,R1 ; video.c:406      OR R0,R1
.org 0x47CF
    LDI16 RP0,0x0000 ; video.c:407      LDI16 RP0,0
.org 0x47D3
    BEQ +2 ; video.c:408      BEQ +2
.org 0x47D5
    INC16 RP0 ; video.c:409      INC16 RP0
.org 0x47D7
    JR +4 ; video.c:410      JR L_66
.org 0x47D9
    LDI16 RP0,0x0001 ; video.c:412      LDI16 RP0,1
.org 0x47DD
    OR R0,R1 ; video.c:414      OR R0,R1
.org 0x47DF
    BNE +34 ; video.c:415      BNE L_63
.org 0x47E1
    LDXI R0,[RP3+5] ; video.c:417      LDXI R0,[RP3+5]
.org 0x47E4
    LDI R1,0x00 ; video.c:418      LDI R1,0
.org 0x47E7
    LDI16 RP1,0x0000 ; video.c:419      LDI16 RP1,0x0000
.org 0x47EB
    CMP16 RP0,RP1 ; video.c:420      CMP16 RP0,RP1
.org 0x47ED
    LDI16 RP0,0x0001 ; video.c:421      LDI16 RP0,1
.org 0x47F1
    BEQ +4 ; video.c:422      BEQ +4
.org 0x47F3
    LDI16 RP0,0x0000 ; video.c:423      LDI16 RP0,0
.org 0x47F7
    OR R0,R1 ; video.c:424      OR R0,R1
.org 0x47F9
    LDI16 RP0,0x0000 ; video.c:425      LDI16 RP0,0
.org 0x47FD
    BEQ +2 ; video.c:426      BEQ +2
.org 0x47FF
    INC16 RP0 ; video.c:427      INC16 RP0
.org 0x4801
    JR +4 ; video.c:428      JR L_64
.org 0x4803
    LDI16 RP0,0x0001 ; video.c:430      LDI16 RP0,1
.org 0x4807
    OR R0,R1 ; video.c:432      OR R0,R1
.org 0x4809
    BNE +44 ; video.c:433      BNE L_61
.org 0x480B
    LDXI R0,[RP3+5] ; video.c:435      LDXI R0,[RP3+5]
.org 0x480E
    LDI R1,0x00 ; video.c:436      LDI R1,0
.org 0x4811
    PUSH16 RP0 ; video.c:437      PUSH16 RP0
.org 0x4813
    LDXI R0,[RP3+2] ; video.c:438      LDXI R0,[RP3+2]
.org 0x4816
    LDI R1,0x00 ; video.c:439      LDI R1,0
.org 0x4819
    DEC16 RP0 ; video.c:440      DEC16 RP0
.org 0x481B
    MOV16 RP1,RP0 ; video.c:441      MOV16 RP1,RP0
.org 0x481D
    POP16 RP0 ; video.c:442      POP16 RP0
.org 0x481F
    CMP16 RP0,RP1 ; video.c:443      CMP16 RP0,RP1
.org 0x4821
    LDI16 RP0,0x0001 ; video.c:444      LDI16 RP0,1
.org 0x4825
    BEQ +4 ; video.c:445      BEQ +4
.org 0x4827
    LDI16 RP0,0x0000 ; video.c:446      LDI16 RP0,0
.org 0x482B
    OR R0,R1 ; video.c:447      OR R0,R1
.org 0x482D
    LDI16 RP0,0x0000 ; video.c:448      LDI16 RP0,0
.org 0x4831
    BEQ +2 ; video.c:449      BEQ +2
.org 0x4833
    INC16 RP0 ; video.c:450      INC16 RP0
.org 0x4835
    JR +4 ; video.c:451      JR L_62
.org 0x4837
    LDI16 RP0,0x0001 ; video.c:453      LDI16 RP0,1
.org 0x483B
    OR R0,R1 ; video.c:455      OR R0,R1
.org 0x483D
    BEQ +52 ; video.c:456      BEQ L_59
.org 0x483F
    LDXI R0,[RP3+0] ; video.c:458      LDXI R0,[RP3+0]
.org 0x4842
    LDI R1,0x00 ; video.c:459      LDI R1,0
.org 0x4845
    LDXI R2,[RP3+5] ; video.c:460      LDXI R2,[RP3+5]
.org 0x4848
    LDI R3,0x00 ; video.c:461      LDI R3,0
.org 0x484B
    ADD16 RP0,RP1 ; video.c:462      ADD16 RP0,RP1
.org 0x484D
    LDI R1,0x00 ; video.c:463      LDI R1,0
.org 0x4850
    PUSH16 RP0 ; video.c:464      PUSH16 RP0
.org 0x4852
    LDXI R0,[RP3+1] ; video.c:465      LDXI R0,[RP3+1]
.org 0x4855
    LDI R1,0x00 ; video.c:466      LDI R1,0
.org 0x4858
    LDXI R2,[RP3+4] ; video.c:467      LDXI R2,[RP3+4]
.org 0x485B
    LDI R3,0x00 ; video.c:468      LDI R3,0
.org 0x485E
    ADD16 RP0,RP1 ; video.c:469      ADD16 RP0,RP1
.org 0x4860
    LDI R1,0x00 ; video.c:470      LDI R1,0
.org 0x4863
    PUSH16 RP0 ; video.c:471      PUSH16 RP0
.org 0x4865
    LDI16 RP0,0x0001 ; video.c:472      LDI16 RP0,0x0001
.org 0x4869
    LDI R1,0x00 ; video.c:473      LDI R1,0
.org 0x486C
    PUSH16 RP0 ; video.c:474      PUSH16 RP0
.org 0x486E
    CALL 0x468B ; video.c:475      CALL c_707574
.org 0x4871
    ADJSP +6 ; video.c:476      ADJSP +6
.org 0x4873
    LDXI R0,[RP3+5] ; video.c:479      LDXI R0,[RP3+5]
.org 0x4876
    LDI R1,0x00 ; video.c:480      LDI R1,0
.org 0x4879
    INC16 RP0 ; video.c:481      INC16 RP0
.org 0x487B
    LDI R1,0x00 ; video.c:482      LDI R1,0
.org 0x487E
    STXI [RP3+5],R0 ; video.c:483      STXI [RP3+5],R0
.org 0x4881
    LDXI R0,[RP3+5] ; video.c:485      LDXI R0,[RP3+5]
.org 0x4884
    LDI R1,0x00 ; video.c:486      LDI R1,0
.org 0x4887
    LDXI R2,[RP3+2] ; video.c:487      LDXI R2,[RP3+2]
.org 0x488A
    LDI R3,0x00 ; video.c:488      LDI R3,0
.org 0x488D
    CMP16 RP0,RP1 ; video.c:489      CMP16 RP0,RP1
.org 0x488F
    BGE +3 ; video.c:490      BGE +3
.org 0x4891
    JMP 0x47A3 ; video.c:491      JMP L_55
.org 0x4894
    LDXI R0,[RP3+4] ; video.c:495      LDXI R0,[RP3+4]
.org 0x4897
    LDI R1,0x00 ; video.c:496      LDI R1,0
.org 0x489A
    INC16 RP0 ; video.c:497      INC16 RP0
.org 0x489C
    LDI R1,0x00 ; video.c:498      LDI R1,0
.org 0x489F
    STXI [RP3+4],R0 ; video.c:499      STXI [RP3+4],R0
.org 0x48A2
    LDXI R0,[RP3+4] ; video.c:501      LDXI R0,[RP3+4]
.org 0x48A5
    LDI R1,0x00 ; video.c:502      LDI R1,0
.org 0x48A8
    LDXI R2,[RP3+3] ; video.c:503      LDXI R2,[RP3+3]
.org 0x48AB
    LDI R3,0x00 ; video.c:504      LDI R3,0
.org 0x48AE
    CMP16 RP0,RP1 ; video.c:505      CMP16 RP0,RP1
.org 0x48B0
    BGE +3 ; video.c:506      BGE +3
.org 0x48B2
    JMP 0x4796 ; video.c:507      JMP L_50
.org 0x48B5
    LDI16 RP0,0x0000 ; video.c:511      LDI16 RP0,0
.org 0x48B9
    LDI16 RP1,0x000C ; video.c:513      LDI16 RP1,12
.org 0x48BD
    ADD16 RP3,RP1 ; video.c:514      ADD16 RP3,RP1
.org 0x48BF
    RET ; video.c:515      RET
.org 0x48C0
    LDI16 RP1,0x0008 ; video.c:519      LDI16 RP1,8
.org 0x48C4
    SUB16 RP3,RP1 ; video.c:520      SUB16 RP3,RP1
.org 0x48C6
    LDI16 RP1,0xA000 ; video.c:521      LDI16 RP1,0xA000
.org 0x48CA
    CMP16 RP3,RP1 ; video.c:522      CMP16 RP3,RP1
.org 0x48CC
    BHS +3 ; video.c:523      BHS +3
.org 0x48CE
    JMP 0x4D8D ; video.c:524      JMP __frame_fault
.org 0x48D1
    CALL 0x4A52 ; video.c:527      CALL c_626C616E6B
.org 0x48D4
    LDI16 RP0,0xF100 ; video.c:528      LDI16 RP0,0xF100
.org 0x48D8
    PUSH16 RP0 ; video.c:529      PUSH16 RP0
.org 0x48DA
    LDI16 RP0,0x0005 ; video.c:530      LDI16 RP0,0x0005
.org 0x48DE
    LDI R1,0x00 ; video.c:531      LDI R1,0
.org 0x48E1
    POP16 RP1 ; video.c:532      POP16 RP1
.org 0x48E3
    STX [RP1],R0 ; video.c:533      STX [RP1],R0
.org 0x48E5
    LDI16 RP0,0x0000 ; video.c:535      LDI16 RP0,0
.org 0x48E9
    LDI16 RP1,0x0008 ; video.c:537      LDI16 RP1,8
.org 0x48ED
    ADD16 RP3,RP1 ; video.c:538      ADD16 RP3,RP1
.org 0x48EF
    RET ; video.c:539      RET
.org 0x48F0
    LDI16 RP1,0x0008 ; video.c:543      LDI16 RP1,8
.org 0x48F4
    SUB16 RP3,RP1 ; video.c:544      SUB16 RP3,RP1
.org 0x48F6
    LDI16 RP1,0xA000 ; video.c:545      LDI16 RP1,0xA000
.org 0x48FA
    CMP16 RP3,RP1 ; video.c:546      CMP16 RP3,RP1
.org 0x48FC
    BHS +3 ; video.c:547      BHS +3
.org 0x48FE
    JMP 0x4D8D ; video.c:548      JMP __frame_fault
.org 0x4901
    LDS16 RP0,[SP+2] ; video.c:549      LDS16 RP0,[SP+2]
.org 0x4904
    STXI16 [RP3+0],RP0 ; video.c:550      STXI16 [RP3+0],RP0
.org 0x4907
    LDI16 RP0,0xF104 ; video.c:552      LDI16 RP0,0xF104
.org 0x490B
    PUSH16 RP0 ; video.c:553      PUSH16 RP0
.org 0x490D
    LDXI16 RP0,[RP3+0] ; video.c:554      LDXI16 RP0,[RP3+0]
.org 0x4910
    LDI R1,0x00 ; video.c:555      LDI R1,0
.org 0x4913
    LDI R1,0x00 ; video.c:556      LDI R1,0
.org 0x4916
    POP16 RP1 ; video.c:557      POP16 RP1
.org 0x4918
    STX [RP1],R0 ; video.c:558      STX [RP1],R0
.org 0x491A
    LDI16 RP0,0xF105 ; video.c:559      LDI16 RP0,0xF105
.org 0x491E
    PUSH16 RP0 ; video.c:560      PUSH16 RP0
.org 0x4920
    LDXI16 RP0,[RP3+0] ; video.c:561      LDXI16 RP0,[RP3+0]
.org 0x4923
    MOV R0,R1 ; video.c:562      MOV R0,R1
.org 0x4925
    LDI R1,0x00 ; video.c:563      LDI R1,0
.org 0x4928
    LDI R1,0x00 ; video.c:564      LDI R1,0
.org 0x492B
    LDI R1,0x00 ; video.c:565      LDI R1,0
.org 0x492E
    POP16 RP1 ; video.c:566      POP16 RP1
.org 0x4930
    STX [RP1],R0 ; video.c:567      STX [RP1],R0
.org 0x4932
    LDI16 RP0,0x0000 ; video.c:569      LDI16 RP0,0
.org 0x4936
    LDI16 RP1,0x0008 ; video.c:571      LDI16 RP1,8
.org 0x493A
    ADD16 RP3,RP1 ; video.c:572      ADD16 RP3,RP1
.org 0x493C
    RET ; video.c:573      RET
.org 0x493D
    LDI16 RP1,0x0008 ; video.c:577      LDI16 RP1,8
.org 0x4941
    SUB16 RP3,RP1 ; video.c:578      SUB16 RP3,RP1
.org 0x4943
    LDI16 RP1,0xA000 ; video.c:579      LDI16 RP1,0xA000
.org 0x4947
    CMP16 RP3,RP1 ; video.c:580      CMP16 RP3,RP1
.org 0x4949
    BHS +3 ; video.c:581      BHS +3
.org 0x494B
    JMP 0x4D8D ; video.c:582      JMP __frame_fault
.org 0x494E
    LDS16 RP0,[SP+2] ; video.c:583      LDS16 RP0,[SP+2]
.org 0x4951
    STXI [RP3+0],R0 ; video.c:584      STXI [RP3+0],R0
.org 0x4954
    LDI16 RP0,0xF106 ; video.c:586      LDI16 RP0,0xF106
.org 0x4958
    PUSH16 RP0 ; video.c:587      PUSH16 RP0
.org 0x495A
    LDXI R0,[RP3+0] ; video.c:588      LDXI R0,[RP3+0]
.org 0x495D
    LDI R1,0x00 ; video.c:589      LDI R1,0
.org 0x4960
    LDI R1,0x00 ; video.c:590      LDI R1,0
.org 0x4963
    POP16 RP1 ; video.c:591      POP16 RP1
.org 0x4965
    STX [RP1],R0 ; video.c:592      STX [RP1],R0
.org 0x4967
    LDI16 RP0,0xF106 ; video.c:593      LDI16 RP0,0xF106
.org 0x496B
    PUSH16 RP0 ; video.c:594      PUSH16 RP0
.org 0x496D
    LDI16 RP0,0x0000 ; video.c:595      LDI16 RP0,0x0000
.org 0x4971
    LDI R1,0x00 ; video.c:596      LDI R1,0
.org 0x4974
    POP16 RP1 ; video.c:597      POP16 RP1
.org 0x4976
    STX [RP1],R0 ; video.c:598      STX [RP1],R0
.org 0x4978
    LDI16 RP0,0x0000 ; video.c:600      LDI16 RP0,0
.org 0x497C
    LDI16 RP1,0x0008 ; video.c:602      LDI16 RP1,8
.org 0x4980
    ADD16 RP3,RP1 ; video.c:603      ADD16 RP3,RP1
.org 0x4982
    RET ; video.c:604      RET
.org 0x4983
    LDI16 RP1,0x0008 ; video.c:608      LDI16 RP1,8
.org 0x4987
    SUB16 RP3,RP1 ; video.c:609      SUB16 RP3,RP1
.org 0x4989
    LDI16 RP1,0xA000 ; video.c:610      LDI16 RP1,0xA000
.org 0x498D
    CMP16 RP3,RP1 ; video.c:611      CMP16 RP3,RP1
.org 0x498F
    BHS +3 ; video.c:612      BHS +3
.org 0x4991
    JMP 0x4D8D ; video.c:613      JMP __frame_fault
.org 0x4994
    LDS16 RP0,[SP+2] ; video.c:614      LDS16 RP0,[SP+2]
.org 0x4997
    STXI [RP3+0],R0 ; video.c:615      STXI [RP3+0],R0
.org 0x499A
    LDXI R0,[RP3+0] ; video.c:617      LDXI R0,[RP3+0]
.org 0x499D
    LDI R1,0x00 ; video.c:618      LDI R1,0
.org 0x49A0
    LDI16 RP1,0x0041 ; video.c:619      LDI16 RP1,0x0041
.org 0x49A4
    CMP16 RP0,RP1 ; video.c:620      CMP16 RP0,RP1
.org 0x49A6
    BLT +34 ; video.c:621      BLT L_81
.org 0x49A8
    LDXI R0,[RP3+0] ; video.c:623      LDXI R0,[RP3+0]
.org 0x49AB
    LDI R1,0x00 ; video.c:624      LDI R1,0
.org 0x49AE
    LDI16 RP1,0x005A ; video.c:625      LDI16 RP1,0x005A
.org 0x49B2
    CMP16 RP0,RP1 ; video.c:626      CMP16 RP0,RP1
.org 0x49B4
    LDI16 RP0,0x0001 ; video.c:627      LDI16 RP0,1
.org 0x49B8
    BLE +4 ; video.c:628      BLE +4
.org 0x49BA
    LDI16 RP0,0x0000 ; video.c:629      LDI16 RP0,0
.org 0x49BE
    OR R0,R1 ; video.c:630      OR R0,R1
.org 0x49C0
    LDI16 RP0,0x0000 ; video.c:631      LDI16 RP0,0
.org 0x49C4
    BEQ +2 ; video.c:632      BEQ +2
.org 0x49C6
    INC16 RP0 ; video.c:633      INC16 RP0
.org 0x49C8
    JR +4 ; video.c:634      JR L_82
.org 0x49CA
    LDI16 RP0,0x0000 ; video.c:636      LDI16 RP0,0
.org 0x49CE
    OR R0,R1 ; video.c:638      OR R0,R1
.org 0x49D0
    BEQ +26 ; video.c:639      BEQ L_79
.org 0x49D2
    LDI16 RP0,0x0020 ; video.c:641      LDI16 RP0,0x0020
.org 0x49D6
    LDXI R2,[RP3+0] ; video.c:642      LDXI R2,[RP3+0]
.org 0x49D9
    LDI R3,0x00 ; video.c:643      LDI R3,0
.org 0x49DC
    ADD16 RP0,RP1 ; video.c:644      ADD16 RP0,RP1
.org 0x49DE
    LDI16 RP1,0x0041 ; video.c:645      LDI16 RP1,0x0041
.org 0x49E2
    SUB16 RP0,RP1 ; video.c:646      SUB16 RP0,RP1
.org 0x49E4
    LDI R1,0x00 ; video.c:647      LDI R1,0
.org 0x49E7
    LDI R1,0x00 ; video.c:648      LDI R1,0
.org 0x49EA
    JR +95 ; video.c:649      JR L_76
.org 0x49EC
    LDXI R0,[RP3+0] ; video.c:651      LDXI R0,[RP3+0]
.org 0x49EF
    LDI R1,0x00 ; video.c:652      LDI R1,0
.org 0x49F2
    LDI16 RP1,0x0030 ; video.c:653      LDI16 RP1,0x0030
.org 0x49F6
    CMP16 RP0,RP1 ; video.c:654      CMP16 RP0,RP1
.org 0x49F8
    BLT +34 ; video.c:655      BLT L_85
.org 0x49FA
    LDXI R0,[RP3+0] ; video.c:657      LDXI R0,[RP3+0]
.org 0x49FD
    LDI R1,0x00 ; video.c:658      LDI R1,0
.org 0x4A00
    LDI16 RP1,0x0039 ; video.c:659      LDI16 RP1,0x0039
.org 0x4A04
    CMP16 RP0,RP1 ; video.c:660      CMP16 RP0,RP1
.org 0x4A06
    LDI16 RP0,0x0001 ; video.c:661      LDI16 RP0,1
.org 0x4A0A
    BLE +4 ; video.c:662      BLE +4
.org 0x4A0C
    LDI16 RP0,0x0000 ; video.c:663      LDI16 RP0,0
.org 0x4A10
    OR R0,R1 ; video.c:664      OR R0,R1
.org 0x4A12
    LDI16 RP0,0x0000 ; video.c:665      LDI16 RP0,0
.org 0x4A16
    BEQ +2 ; video.c:666      BEQ +2
.org 0x4A18
    INC16 RP0 ; video.c:667      INC16 RP0
.org 0x4A1A
    JR +4 ; video.c:668      JR L_86
.org 0x4A1C
    LDI16 RP0,0x0000 ; video.c:670      LDI16 RP0,0
.org 0x4A20
    OR R0,R1 ; video.c:672      OR R0,R1
.org 0x4A22
    BEQ +26 ; video.c:673      BEQ L_83
.org 0x4A24
    LDI16 RP0,0x003A ; video.c:675      LDI16 RP0,0x003A
.org 0x4A28
    LDXI R2,[RP3+0] ; video.c:676      LDXI R2,[RP3+0]
.org 0x4A2B
    LDI R3,0x00 ; video.c:677      LDI R3,0
.org 0x4A2E
    ADD16 RP0,RP1 ; video.c:678      ADD16 RP0,RP1
.org 0x4A30
    LDI16 RP1,0x0030 ; video.c:679      LDI16 RP1,0x0030
.org 0x4A34
    SUB16 RP0,RP1 ; video.c:680      SUB16 RP0,RP1
.org 0x4A36
    LDI R1,0x00 ; video.c:681      LDI R1,0
.org 0x4A39
    LDI R1,0x00 ; video.c:682      LDI R1,0
.org 0x4A3C
    JR +13 ; video.c:683      JR L_76
.org 0x4A3E
    LDI16 RP0,0x0000 ; video.c:685      LDI16 RP0,0x0000
.org 0x4A42
    LDI R1,0x00 ; video.c:686      LDI R1,0
.org 0x4A45
    JR +4 ; video.c:687      JR L_76
.org 0x4A47
    LDI16 RP0,0x0000 ; video.c:689      LDI16 RP0,0
.org 0x4A4B
    LDI16 RP1,0x0008 ; video.c:691      LDI16 RP1,8
.org 0x4A4F
    ADD16 RP3,RP1 ; video.c:692      ADD16 RP3,RP1
.org 0x4A51
    RET ; video.c:693      RET
.org 0x4A52
    LDI16 RP1,0x0008 ; video.c:697      LDI16 RP1,8
.org 0x4A56
    SUB16 RP3,RP1 ; video.c:698      SUB16 RP3,RP1
.org 0x4A58
    LDI16 RP1,0xA000 ; video.c:699      LDI16 RP1,0xA000
.org 0x4A5C
    CMP16 RP3,RP1 ; video.c:700      CMP16 RP3,RP1
.org 0x4A5E
    BHS +3 ; video.c:701      BHS +3
.org 0x4A60
    JMP 0x4D8D ; video.c:702      JMP __frame_fault
.org 0x4A63
    LDI16 RP0,0xF100 ; video.c:705      LDI16 RP0,0xF100
.org 0x4A67
    PUSH16 RP0 ; video.c:706      PUSH16 RP0
.org 0x4A69
    LDI16 RP0,0x0000 ; video.c:707      LDI16 RP0,0x0000
.org 0x4A6D
    LDI R1,0x00 ; video.c:708      LDI R1,0
.org 0x4A70
    POP16 RP1 ; video.c:709      POP16 RP1
.org 0x4A72
    STX [RP1],R0 ; video.c:710      STX [RP1],R0
.org 0x4A74
    LDI16 RP0,0xD600 ; video.c:711      LDI16 RP0,0xD600
.org 0x4A78
    PUSH16 RP0 ; video.c:712      PUSH16 RP0
.org 0x4A7A
    CALL 0x48F0 ; video.c:713      CALL c_61646472657373
.org 0x4A7D
    ADJSP +2 ; video.c:714      ADJSP +2
.org 0x4A7F
    LDI16 RP0,0x0000 ; video.c:715      LDI16 RP0,0x0000
.org 0x4A83
    STXI16 [RP3+0],RP0 ; video.c:716      STXI16 [RP3+0],RP0
.org 0x4A86
    JR +22 ; video.c:717      JR L_95
.org 0x4A88
    LDI16 RP0,0x0000 ; video.c:719      LDI16 RP0,0x0000
.org 0x4A8C
    LDI R1,0x00 ; video.c:720      LDI R1,0
.org 0x4A8F
    PUSH16 RP0 ; video.c:721      PUSH16 RP0
.org 0x4A91
    CALL 0x493D ; video.c:722      CALL c_74696C65
.org 0x4A94
    ADJSP +2 ; video.c:723      ADJSP +2
.org 0x4A96
    LDXI16 RP0,[RP3+0] ; video.c:725      LDXI16 RP0,[RP3+0]
.org 0x4A99
    INC16 RP0 ; video.c:726      INC16 RP0
.org 0x4A9B
    STXI16 [RP3+0],RP0 ; video.c:727      STXI16 [RP3+0],RP0
.org 0x4A9E
    LDXI16 RP0,[RP3+0] ; video.c:729      LDXI16 RP0,[RP3+0]
.org 0x4AA1
    LDI16 RP1,0x0780 ; video.c:730      LDI16 RP1,0x0780
.org 0x4AA5
    CMP16 RP0,RP1 ; video.c:731      CMP16 RP0,RP1
.org 0x4AA7
    BLO -33 ; video.c:732      BLO L_92
.org 0x4AA9
    LDI16 RP0,0x0000 ; video.c:737      LDI16 RP0,0
.org 0x4AAD
    LDI16 RP1,0x0008 ; video.c:739      LDI16 RP1,8
.org 0x4AB1
    ADD16 RP3,RP1 ; video.c:740      ADD16 RP3,RP1
.org 0x4AB3
    RET ; video.c:741      RET
.org 0x4AB4
    LDI16 RP1,0x0009 ; video.c:745      LDI16 RP1,9
.org 0x4AB8
    SUB16 RP3,RP1 ; video.c:746      SUB16 RP3,RP1
.org 0x4ABA
    LDI16 RP1,0xA000 ; video.c:747      LDI16 RP1,0xA000
.org 0x4ABE
    CMP16 RP3,RP1 ; video.c:748      CMP16 RP3,RP1
.org 0x4AC0
    BHS +3 ; video.c:749      BHS +3
.org 0x4AC2
    JMP 0x4D8D ; video.c:750      JMP __frame_fault
.org 0x4AC5
    LDI16 RP0,0x9600 ; video.c:760      LDI16 RP0,0x9600
.org 0x4AC9
    PUSH16 RP0 ; video.c:761      PUSH16 RP0
.org 0x4ACB
    CALL 0x48F0 ; video.c:762      CALL c_61646472657373
.org 0x4ACE
    ADJSP +2 ; video.c:763      ADJSP +2
.org 0x4AD0
    LDI16 RP0,0x0000 ; video.c:764      LDI16 RP0,0x0000
.org 0x4AD4
    LDI R1,0x00 ; video.c:765      LDI R1,0
.org 0x4AD7
    STXI [RP3+0],R0 ; video.c:766      STXI [RP3+0],R0
.org 0x4ADA
    JMP 0x4C1C ; video.c:767      JMP L_111
.org 0x4ADD
    LDI16 RP0,0x0000 ; video.c:769      LDI16 RP0,0x0000
.org 0x4AE1
    LDI R1,0x00 ; video.c:770      LDI R1,0
.org 0x4AE4
    STXI [RP3+2],R0 ; video.c:771      STXI [RP3+2],R0
.org 0x4AE7
    JMP 0x4BFD ; video.c:772      JMP L_116
.org 0x4AEA
    LDI16 RP0,0x0000 ; video.c:774      LDI16 RP0,0x0000
.org 0x4AEE
    LDI R1,0x00 ; video.c:775      LDI R1,0
.org 0x4AF1
    STXI [RP3+1],R0 ; video.c:776      STXI [RP3+1],R0
.org 0x4AF4
    JMP 0x4BDE ; video.c:777      JMP L_121
.org 0x4AF7
    LDI16 RP0,0x0000 ; video.c:779      LDI16 RP0,0x0000
.org 0x4AFB
    LDI R1,0x00 ; video.c:780      LDI R1,0
.org 0x4AFE
    STXI [RP3+5],R0 ; video.c:781      STXI [RP3+5],R0
.org 0x4B01
    LDI16 RP0,0x0000 ; video.c:782      LDI16 RP0,0x0000
.org 0x4B05
    LDI R1,0x00 ; video.c:783      LDI R1,0
.org 0x4B08
    STXI [RP3+6],R0 ; video.c:784      STXI [RP3+6],R0
.org 0x4B0B
    LDXI R0,[RP3+0] ; video.c:785      LDXI R0,[RP3+0]
.org 0x4B0E
    LDI R1,0x00 ; video.c:786      LDI R1,0
.org 0x4B11
    OR R0,R1 ; video.c:787      OR R0,R1
.org 0x4B13
    BNE +3 ; video.c:788      BNE +3
.org 0x4B15
    JMP 0x4BA0 ; video.c:789      JMP L_123
.org 0x4B18
    LDXI R0,[RP3+0] ; video.c:790      LDXI R0,[RP3+0]
.org 0x4B1B
    LDI R1,0x00 ; video.c:791      LDI R1,0
.org 0x4B1E
    LDI R1,0x00 ; video.c:792      LDI R1,0
.org 0x4B21
    STXI [RP3+5],R0 ; video.c:793      STXI [RP3+5],R0
.org 0x4B24
    LDXI R0,[RP3+0] ; video.c:794      LDXI R0,[RP3+0]
.org 0x4B27
    LDI R1,0x00 ; video.c:795      LDI R1,0
.org 0x4B2A
    LDI R1,0x00 ; video.c:796      LDI R1,0
.org 0x4B2D
    STXI [RP3+6],R0 ; video.c:797      STXI [RP3+6],R0
.org 0x4B30
    LDXI R0,[RP3+2] ; video.c:798      LDXI R0,[RP3+2]
.org 0x4B33
    LDI R1,0x00 ; video.c:799      LDI R1,0
.org 0x4B36
    OR R0,R1 ; video.c:800      OR R0,R1
.org 0x4B38
    BNE +22 ; video.c:801      BNE L_126
.org 0x4B3A
    LDI16 RP0,0x000F ; video.c:803      LDI16 RP0,0x000F
.org 0x4B3E
    LDI R1,0x00 ; video.c:804      LDI R1,0
.org 0x4B41
    STXI [RP3+5],R0 ; video.c:805      STXI [RP3+5],R0
.org 0x4B44
    LDI16 RP0,0x000F ; video.c:806      LDI16 RP0,0x000F
.org 0x4B48
    LDI R1,0x00 ; video.c:807      LDI R1,0
.org 0x4B4B
    STXI [RP3+6],R0 ; video.c:808      STXI [RP3+6],R0
.org 0x4B4E
    JR +80 ; video.c:810      JR L_127
.org 0x4B50
    LDXI R0,[RP3+2] ; video.c:812      LDXI R0,[RP3+2]
.org 0x4B53
    LDI R1,0x00 ; video.c:813      LDI R1,0
.org 0x4B56
    LDI16 RP1,0x0007 ; video.c:814      LDI16 RP1,0x0007
.org 0x4B5A
    CMP16 RP0,RP1 ; video.c:815      CMP16 RP0,RP1
.org 0x4B5C
    BNE +22 ; video.c:816      BNE L_129
.org 0x4B5E
    LDI16 RP0,0x0001 ; video.c:818      LDI16 RP0,0x0001
.org 0x4B62
    LDI R1,0x00 ; video.c:819      LDI R1,0
.org 0x4B65
    STXI [RP3+5],R0 ; video.c:820      STXI [RP3+5],R0
.org 0x4B68
    LDI16 RP0,0x0001 ; video.c:821      LDI16 RP0,0x0001
.org 0x4B6C
    LDI R1,0x00 ; video.c:822      LDI R1,0
.org 0x4B6F
    STXI [RP3+6],R0 ; video.c:823      STXI [RP3+6],R0
.org 0x4B72
    JR +44 ; video.c:825      JR L_130
.org 0x4B74
    LDXI R0,[RP3+1] ; video.c:827      LDXI R0,[RP3+1]
.org 0x4B77
    LDI R1,0x00 ; video.c:828      LDI R1,0
.org 0x4B7A
    OR R0,R1 ; video.c:829      OR R0,R1
.org 0x4B7C
    BNE +10 ; video.c:830      BNE L_133
.org 0x4B7E
    LDI16 RP0,0x000F ; video.c:832      LDI16 RP0,0x000F
.org 0x4B82
    LDI R1,0x00 ; video.c:833      LDI R1,0
.org 0x4B85
    STXI [RP3+5],R0 ; video.c:834      STXI [RP3+5],R0
.org 0x4B88
    LDXI R0,[RP3+1] ; video.c:836      LDXI R0,[RP3+1]
.org 0x4B8B
    LDI R1,0x00 ; video.c:837      LDI R1,0
.org 0x4B8E
    LDI16 RP1,0x0003 ; video.c:838      LDI16 RP1,0x0003
.org 0x4B92
    CMP16 RP0,RP1 ; video.c:839      CMP16 RP0,RP1
.org 0x4B94
    BNE +10 ; video.c:840      BNE L_135
.org 0x4B96
    LDI16 RP0,0x0001 ; video.c:842      LDI16 RP0,0x0001
.org 0x4B9A
    LDI R1,0x00 ; video.c:843      LDI R1,0
.org 0x4B9D
    STXI [RP3+6],R0 ; video.c:844      STXI [RP3+6],R0
.org 0x4BA0
    LDI16 RP0,0xF106 ; video.c:851      LDI16 RP0,0xF106
.org 0x4BA4
    PUSH16 RP0 ; video.c:852      PUSH16 RP0
.org 0x4BA6
    LDXI R0,[RP3+5] ; video.c:853      LDXI R0,[RP3+5]
.org 0x4BA9
    LDI R1,0x00 ; video.c:854      LDI R1,0
.org 0x4BAC
    SHL R0 ; video.c:855      SHL R0
.org 0x4BAE
    RCL R1 ; video.c:856      RCL R1
.org 0x4BB0
    SHL R0 ; video.c:857      SHL R0
.org 0x4BB2
    RCL R1 ; video.c:858      RCL R1
.org 0x4BB4
    SHL R0 ; video.c:859      SHL R0
.org 0x4BB6
    RCL R1 ; video.c:860      RCL R1
.org 0x4BB8
    SHL R0 ; video.c:861      SHL R0
.org 0x4BBA
    RCL R1 ; video.c:862      RCL R1
.org 0x4BBC
    LDXI R2,[RP3+6] ; video.c:863      LDXI R2,[RP3+6]
.org 0x4BBF
    LDI R3,0x00 ; video.c:864      LDI R3,0
.org 0x4BC2
    OR R0,R2 ; video.c:865      OR R0,R2
.org 0x4BC4
    OR R1,R3 ; video.c:866      OR R1,R3
.org 0x4BC6
    LDI R1,0x00 ; video.c:867      LDI R1,0
.org 0x4BC9
    LDI R1,0x00 ; video.c:868      LDI R1,0
.org 0x4BCC
    POP16 RP1 ; video.c:869      POP16 RP1
.org 0x4BCE
    STX [RP1],R0 ; video.c:870      STX [RP1],R0
.org 0x4BD0
    LDXI R0,[RP3+1] ; video.c:873      LDXI R0,[RP3+1]
.org 0x4BD3
    LDI R1,0x00 ; video.c:874      LDI R1,0
.org 0x4BD6
    INC16 RP0 ; video.c:875      INC16 RP0
.org 0x4BD8
    LDI R1,0x00 ; video.c:876      LDI R1,0
.org 0x4BDB
    STXI [RP3+1],R0 ; video.c:877      STXI [RP3+1],R0
.org 0x4BDE
    LDXI R0,[RP3+1] ; video.c:879      LDXI R0,[RP3+1]
.org 0x4BE1
    LDI R1,0x00 ; video.c:880      LDI R1,0
.org 0x4BE4
    LDI16 RP1,0x0004 ; video.c:881      LDI16 RP1,0x0004
.org 0x4BE8
    CMP16 RP0,RP1 ; video.c:882      CMP16 RP0,RP1
.org 0x4BEA
    BGE +3 ; video.c:883      BGE +3
.org 0x4BEC
    JMP 0x4AF7 ; video.c:884      JMP L_118
.org 0x4BEF
    LDXI R0,[RP3+2] ; video.c:888      LDXI R0,[RP3+2]
.org 0x4BF2
    LDI R1,0x00 ; video.c:889      LDI R1,0
.org 0x4BF5
    INC16 RP0 ; video.c:890      INC16 RP0
.org 0x4BF7
    LDI R1,0x00 ; video.c:891      LDI R1,0
.org 0x4BFA
    STXI [RP3+2],R0 ; video.c:892      STXI [RP3+2],R0
.org 0x4BFD
    LDXI R0,[RP3+2] ; video.c:894      LDXI R0,[RP3+2]
.org 0x4C00
    LDI R1,0x00 ; video.c:895      LDI R1,0
.org 0x4C03
    LDI16 RP1,0x0008 ; video.c:896      LDI16 RP1,0x0008
.org 0x4C07
    CMP16 RP0,RP1 ; video.c:897      CMP16 RP0,RP1
.org 0x4C09
    BGE +3 ; video.c:898      BGE +3
.org 0x4C0B
    JMP 0x4AEA ; video.c:899      JMP L_113
.org 0x4C0E
    LDXI R0,[RP3+0] ; video.c:903      LDXI R0,[RP3+0]
.org 0x4C11
    LDI R1,0x00 ; video.c:904      LDI R1,0
.org 0x4C14
    INC16 RP0 ; video.c:905      INC16 RP0
.org 0x4C16
    LDI R1,0x00 ; video.c:906      LDI R1,0
.org 0x4C19
    STXI [RP3+0],R0 ; video.c:907      STXI [RP3+0],R0
.org 0x4C1C
    LDXI R0,[RP3+0] ; video.c:909      LDXI R0,[RP3+0]
.org 0x4C1F
    LDI R1,0x00 ; video.c:910      LDI R1,0
.org 0x4C22
    LDI16 RP1,0x000A ; video.c:911      LDI16 RP1,0x000A
.org 0x4C26
    CMP16 RP0,RP1 ; video.c:912      CMP16 RP0,RP1
.org 0x4C28
    BGE +3 ; video.c:913      BGE +3
.org 0x4C2A
    JMP 0x4ADD ; video.c:914      JMP L_108
.org 0x4C2D
    LDI16 RP0,0x9A00 ; video.c:917      LDI16 RP0,0x9A00
.org 0x4C31
    PUSH16 RP0 ; video.c:918      PUSH16 RP0
.org 0x4C33
    CALL 0x48F0 ; video.c:919      CALL c_61646472657373
.org 0x4C36
    ADJSP +2 ; video.c:920      ADJSP +2
.org 0x4C38
    LDI16 RP0,0x0000 ; video.c:921      LDI16 RP0,0x0000
.org 0x4C3C
    STXI16 [RP3+7],RP0 ; video.c:922      STXI16 [RP3+7],RP0
.org 0x4C3F
    LDI16 RP0,0x0000 ; video.c:923      LDI16 RP0,0x0000
.org 0x4C43
    LDI R1,0x00 ; video.c:924      LDI R1,0
.org 0x4C46
    STXI [RP3+0],R0 ; video.c:925      STXI [RP3+0],R0
.org 0x4C49
    JMP 0x4D71 ; video.c:926      JMP L_141
.org 0x4C4C
    LDI16 RP0,0x0000 ; video.c:928      LDI16 RP0,0x0000
.org 0x4C50
    LDI R1,0x00 ; video.c:929      LDI R1,0
.org 0x4C53
    STXI [RP3+2],R0 ; video.c:930      STXI [RP3+2],R0
.org 0x4C56
    JMP 0x4D52 ; video.c:931      JMP L_146
.org 0x4C59
    LDI16 RP0,0x0000 ; video.c:933      LDI16 RP0,0x0000
.org 0x4C5D
    LDI R1,0x00 ; video.c:934      LDI R1,0
.org 0x4C60
    STXI [RP3+4],R0 ; video.c:935      STXI [RP3+4],R0
.org 0x4C63
    LDXI R0,[RP3+2] ; video.c:936      LDXI R0,[RP3+2]
.org 0x4C66
    LDI R1,0x00 ; video.c:937      LDI R1,0
.org 0x4C69
    LDI16 RP1,0x0007 ; video.c:938      LDI16 RP1,0x0007
.org 0x4C6D
    CMP16 RP0,RP1 ; video.c:939      CMP16 RP0,RP1
.org 0x4C6F
    BGE +35 ; video.c:940      BGE L_148
.org 0x4C71
    LDI16 RP0,0x81BA ; video.c:942      LDI16 RP0,c_666F6E745F726F7773
.org 0x4C75
    PUSH16 RP0 ; video.c:943      PUSH16 RP0
.org 0x4C77
    LDXI16 RP0,[RP3+7] ; video.c:944      LDXI16 RP0,[RP3+7]
.org 0x4C7A
    MOV16 RP2,RP0 ; video.c:945      MOV16 RP2,RP0
.org 0x4C7C
    INC16 RP0 ; video.c:946      INC16 RP0
.org 0x4C7E
    STXI16 [RP3+7],RP0 ; video.c:947      STXI16 [RP3+7],RP0
.org 0x4C81
    MOV16 RP0,RP2 ; video.c:948      MOV16 RP0,RP2
.org 0x4C83
    MOV16 RP1,RP0 ; video.c:949      MOV16 RP1,RP0
.org 0x4C85
    POP16 RP0 ; video.c:950      POP16 RP0
.org 0x4C87
    ADD16 RP0,RP1 ; video.c:951      ADD16 RP0,RP1
.org 0x4C89
    LDX R0,[RP0] ; video.c:952      LDX R0,[RP0]
.org 0x4C8B
    LDI R1,0x00 ; video.c:953      LDI R1,0
.org 0x4C8E
    LDI R1,0x00 ; video.c:954      LDI R1,0
.org 0x4C91
    STXI [RP3+4],R0 ; video.c:955      STXI [RP3+4],R0
.org 0x4C94
    LDXI R0,[RP3+4] ; video.c:957      LDXI R0,[RP3+4]
.org 0x4C97
    LDI R1,0x00 ; video.c:958      LDI R1,0
.org 0x4C9A
    SHL R0 ; video.c:959      SHL R0
.org 0x4C9C
    RCL R1 ; video.c:960      RCL R1
.org 0x4C9E
    SHL R0 ; video.c:961      SHL R0
.org 0x4CA0
    RCL R1 ; video.c:962      RCL R1
.org 0x4CA2
    LDI R1,0x00 ; video.c:963      LDI R1,0
.org 0x4CA5
    LDI R1,0x00 ; video.c:964      LDI R1,0
.org 0x4CA8
    STXI [RP3+4],R0 ; video.c:965      STXI [RP3+4],R0
.org 0x4CAB
    LDI16 RP0,0x0000 ; video.c:966      LDI16 RP0,0x0000
.org 0x4CAF
    LDI R1,0x00 ; video.c:967      LDI R1,0
.org 0x4CB2
    STXI [RP3+3],R0 ; video.c:968      STXI [RP3+3],R0
.org 0x4CB5
    JMP 0x4D33 ; video.c:969      JMP L_154
.org 0x4CB8
    LDI16 RP0,0x0000 ; video.c:971      LDI16 RP0,0x0000
.org 0x4CBC
    LDI R1,0x00 ; video.c:972      LDI R1,0
.org 0x4CBF
    STXI [RP3+5],R0 ; video.c:973      STXI [RP3+5],R0
.org 0x4CC2
    LDXI R0,[RP3+4] ; video.c:974      LDXI R0,[RP3+4]
.org 0x4CC5
    LDI R1,0x00 ; video.c:975      LDI R1,0
.org 0x4CC8
    ANDI R0,0x80 ; video.c:976      ANDI R0,128
.org 0x4CCB
    LDI R1,0x00 ; video.c:977      LDI R1,0
.org 0x4CCE
    OR R0,R1 ; video.c:978      OR R0,R1
.org 0x4CD0
    BEQ +10 ; video.c:979      BEQ L_156
.org 0x4CD2
    LDI16 RP0,0x00F0 ; video.c:981      LDI16 RP0,0x00F0
.org 0x4CD6
    LDI R1,0x00 ; video.c:982      LDI R1,0
.org 0x4CD9
    STXI [RP3+5],R0 ; video.c:983      STXI [RP3+5],R0
.org 0x4CDC
    LDXI R0,[RP3+4] ; video.c:985      LDXI R0,[RP3+4]
.org 0x4CDF
    LDI R1,0x00 ; video.c:986      LDI R1,0
.org 0x4CE2
    ANDI R0,0x40 ; video.c:987      ANDI R0,64
.org 0x4CE5
    LDI R1,0x00 ; video.c:988      LDI R1,0
.org 0x4CE8
    OR R0,R1 ; video.c:989      OR R0,R1
.org 0x4CEA
    BEQ +15 ; video.c:990      BEQ L_158
.org 0x4CEC
    LDXI R0,[RP3+5] ; video.c:992      LDXI R0,[RP3+5]
.org 0x4CEF
    LDI R1,0x00 ; video.c:993      LDI R1,0
.org 0x4CF2
    ORI R0,0x0F ; video.c:994      ORI R0,15
.org 0x4CF5
    LDI R1,0x00 ; video.c:995      LDI R1,0
.org 0x4CF8
    STXI [RP3+5],R0 ; video.c:996      STXI [RP3+5],R0
.org 0x4CFB
    LDI16 RP0,0xF106 ; video.c:998      LDI16 RP0,0xF106
.org 0x4CFF
    PUSH16 RP0 ; video.c:999      PUSH16 RP0
.org 0x4D01
    LDXI R0,[RP3+5] ; video.c:1000      LDXI R0,[RP3+5]
.org 0x4D04
    LDI R1,0x00 ; video.c:1001      LDI R1,0
.org 0x4D07
    LDI R1,0x00 ; video.c:1002      LDI R1,0
.org 0x4D0A
    POP16 RP1 ; video.c:1003      POP16 RP1
.org 0x4D0C
    STX [RP1],R0 ; video.c:1004      STX [RP1],R0
.org 0x4D0E
    LDXI R0,[RP3+4] ; video.c:1005      LDXI R0,[RP3+4]
.org 0x4D11
    LDI R1,0x00 ; video.c:1006      LDI R1,0
.org 0x4D14
    SHL R0 ; video.c:1007      SHL R0
.org 0x4D16
    RCL R1 ; video.c:1008      RCL R1
.org 0x4D18
    SHL R0 ; video.c:1009      SHL R0
.org 0x4D1A
    RCL R1 ; video.c:1010      RCL R1
.org 0x4D1C
    LDI R1,0x00 ; video.c:1011      LDI R1,0
.org 0x4D1F
    LDI R1,0x00 ; video.c:1012      LDI R1,0
.org 0x4D22
    STXI [RP3+4],R0 ; video.c:1013      STXI [RP3+4],R0
.org 0x4D25
    LDXI R0,[RP3+3] ; video.c:1016      LDXI R0,[RP3+3]
.org 0x4D28
    LDI R1,0x00 ; video.c:1017      LDI R1,0
.org 0x4D2B
    INC16 RP0 ; video.c:1018      INC16 RP0
.org 0x4D2D
    LDI R1,0x00 ; video.c:1019      LDI R1,0
.org 0x4D30
    STXI [RP3+3],R0 ; video.c:1020      STXI [RP3+3],R0
.org 0x4D33
    LDXI R0,[RP3+3] ; video.c:1022      LDXI R0,[RP3+3]
.org 0x4D36
    LDI R1,0x00 ; video.c:1023      LDI R1,0
.org 0x4D39
    LDI16 RP1,0x0004 ; video.c:1024      LDI16 RP1,0x0004
.org 0x4D3D
    CMP16 RP0,RP1 ; video.c:1025      CMP16 RP0,RP1
.org 0x4D3F
    BGE +3 ; video.c:1026      BGE +3
.org 0x4D41
    JMP 0x4CB8 ; video.c:1027      JMP L_151
.org 0x4D44
    LDXI R0,[RP3+2] ; video.c:1032      LDXI R0,[RP3+2]
.org 0x4D47
    LDI R1,0x00 ; video.c:1033      LDI R1,0
.org 0x4D4A
    INC16 RP0 ; video.c:1034      INC16 RP0
.org 0x4D4C
    LDI R1,0x00 ; video.c:1035      LDI R1,0
.org 0x4D4F
    STXI [RP3+2],R0 ; video.c:1036      STXI [RP3+2],R0
.org 0x4D52
    LDXI R0,[RP3+2] ; video.c:1038      LDXI R0,[RP3+2]
.org 0x4D55
    LDI R1,0x00 ; video.c:1039      LDI R1,0
.org 0x4D58
    LDI16 RP1,0x0008 ; video.c:1040      LDI16 RP1,0x0008
.org 0x4D5C
    CMP16 RP0,RP1 ; video.c:1041      CMP16 RP0,RP1
.org 0x4D5E
    BGE +3 ; video.c:1042      BGE +3
.org 0x4D60
    JMP 0x4C59 ; video.c:1043      JMP L_143
.org 0x4D63
    LDXI R0,[RP3+0] ; video.c:1047      LDXI R0,[RP3+0]
.org 0x4D66
    LDI R1,0x00 ; video.c:1048      LDI R1,0
.org 0x4D69
    INC16 RP0 ; video.c:1049      INC16 RP0
.org 0x4D6B
    LDI R1,0x00 ; video.c:1050      LDI R1,0
.org 0x4D6E
    STXI [RP3+0],R0 ; video.c:1051      STXI [RP3+0],R0
.org 0x4D71
    LDXI R0,[RP3+0] ; video.c:1053      LDXI R0,[RP3+0]
.org 0x4D74
    LDI R1,0x00 ; video.c:1054      LDI R1,0
.org 0x4D77
    LDI16 RP1,0x0024 ; video.c:1055      LDI16 RP1,0x0024
.org 0x4D7B
    CMP16 RP0,RP1 ; video.c:1056      CMP16 RP0,RP1
.org 0x4D7D
    BGE +3 ; video.c:1057      BGE +3
.org 0x4D7F
    JMP 0x4C4C ; video.c:1058      JMP L_138
.org 0x4D82
    LDI16 RP0,0x0000 ; video.c:1062      LDI16 RP0,0
.org 0x4D86
    LDI16 RP1,0x0009 ; video.c:1064      LDI16 RP1,9
.org 0x4D8A
    ADD16 RP3,RP1 ; video.c:1065      ADD16 RP3,RP1
.org 0x4D8C
    RET ; video.c:1066      RET
.org 0x4D8D
    HALT ; video.c:1068      HALT
.org 0x4D8E
    JR -3 ; video.c:1069      JR __frame_fault
.org 0x4D90
    .byte 0x0E,0x11,0x11,0x1F,0x11,0x11,0x11,0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E,0x0E,0x11
.org 0x4DA0
    .byte 0x10,0x10,0x10,0x11,0x0E,0x1E,0x11,0x11,0x11,0x11,0x11,0x1E,0x1F,0x10,0x10,0x1E
.org 0x4DB0
    .byte 0x10,0x10,0x1F,0x1F,0x10,0x10,0x1E,0x10,0x10,0x10,0x0E,0x11,0x10,0x17,0x11,0x11
.org 0x4DC0
    .byte 0x0F,0x11,0x11,0x11,0x1F,0x11,0x11,0x11,0x0E,0x04,0x04,0x04,0x04,0x04,0x0E,0x07
.org 0x4DD0
    .byte 0x02,0x02,0x02,0x12,0x12,0x0C,0x11,0x12,0x14,0x18,0x14,0x12,0x11,0x10,0x10,0x10
.org 0x4DE0
    .byte 0x10,0x10,0x10,0x1F,0x11,0x1B,0x15,0x15,0x11,0x11,0x11,0x11,0x19,0x15,0x13,0x11
.org 0x4DF0
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0E,0x1E,0x11,0x11,0x1E,0x10,0x10,0x10
.org 0x4E00
    .byte 0x0E,0x11,0x11,0x11,0x15,0x12,0x0D,0x1E,0x11,0x11,0x1E,0x14,0x12,0x11,0x0F,0x10
.org 0x4E10
    .byte 0x10,0x0E,0x01,0x01,0x1E,0x1F,0x04,0x04,0x04,0x04,0x04,0x04,0x11,0x11,0x11,0x11
.org 0x4E20
    .byte 0x11,0x11,0x0E,0x11,0x11,0x11,0x11,0x11,0x0A,0x04,0x11,0x11,0x11,0x15,0x15,0x1B
.org 0x4E30
    .byte 0x11,0x11,0x11,0x0A,0x04,0x0A,0x11,0x11,0x11,0x11,0x0A,0x04,0x04,0x04,0x04,0x1F
.org 0x4E40
    .byte 0x01,0x02,0x04,0x08,0x10,0x1F,0x0E,0x11,0x13,0x15,0x19,0x11,0x0E,0x04,0x0C,0x04
.org 0x4E50
    .byte 0x04,0x04,0x04,0x0E,0x0E,0x11,0x01,0x02,0x04,0x08,0x1F,0x1E,0x01,0x01,0x0E,0x01
.org 0x4E60
    .byte 0x01,0x1E,0x02,0x06,0x0A,0x12,0x1F,0x02,0x02,0x1F,0x10,0x10,0x1E,0x01,0x01,0x1E
.org 0x4E70
    .byte 0x0E,0x10,0x10,0x1E,0x11,0x11,0x0E,0x1F,0x01,0x02,0x04,0x08,0x08,0x08,0x0E,0x11
.org 0x4E80
    .byte 0x11,0x0E,0x11,0x11,0x0E,0x0E,0x11,0x11,0x0F,0x01,0x01,0x0E
.org 0x4E8C
    .byte 0x00,0x00,0x12,0x01,0xFF,0x05,0xFF,0x0E,0xCF,0x08,0x5F,0x02,0x3F,0x0F,0x9F,0x04
.org 0x4E9C
    .byte 0xF0,0x0F,0xFF,0x0F,0x44,0x04,0x77,0x07,0xAA,0x0A,0xCC,0x0C,0xEE,0x0E,0xFF,0x0F
.org 0x4EAC
    PUSH16 RP3 ; fs_primitives.asm:5      PUSH16 RP3
.org 0x4EAE
    LDS16 RP0,[SP+8] ; fs_primitives.asm:6      LDS16 RP0,[SP+8]
.org 0x4EB1
    LDS16 RP1,[SP+6] ; fs_primitives.asm:7      LDS16 RP1,[SP+6]
.org 0x4EB4
    LDS16 RP2,[SP+4] ; fs_primitives.asm:8      LDS16 RP2,[SP+4]
.org 0x4EB7
    LDI16 RP3,0x0000 ; fs_primitives.asm:9      LDI16 RP3,0
.org 0x4EBB
    CMP16 RP2,RP3 ; fs_primitives.asm:10      CMP16 RP2,RP3
.org 0x4EBD
    BEQ +12 ; fs_primitives.asm:11      BEQ copy_done
.org 0x4EBF
    LDX R6,[RP0] ; fs_primitives.asm:13      LDX R6,[RP0]
.org 0x4EC1
    STX [RP1],R6 ; fs_primitives.asm:14      STX [RP1],R6
.org 0x4EC3
    INC16 RP0 ; fs_primitives.asm:15      INC16 RP0
.org 0x4EC5
    INC16 RP1 ; fs_primitives.asm:16      INC16 RP1
.org 0x4EC7
    DEC16 RP2 ; fs_primitives.asm:17      DEC16 RP2
.org 0x4EC9
    BNE -12 ; fs_primitives.asm:18      BNE copy_loop
.org 0x4ECB
    POP16 RP3 ; fs_primitives.asm:20      POP16 RP3
.org 0x4ECD
    RET ; fs_primitives.asm:21      RET
.org 0x4ECE
    LDS16 RP0,[SP+6] ; fs_primitives.asm:23      LDS16 RP0,[SP+6]
.org 0x4ED1
    LDS16 RP1,[SP+4] ; fs_primitives.asm:24      LDS16 RP1,[SP+4]
.org 0x4ED4
    LDS16 RP2,[SP+2] ; fs_primitives.asm:25      LDS16 RP2,[SP+2]
.org 0x4ED7
    PUSH16 RP0 ; fs_primitives.asm:26      PUSH16 RP0
.org 0x4ED9
    PUSH16 RP1 ; fs_primitives.asm:27      PUSH16 RP1
.org 0x4EDB
    PUSH16 RP2 ; fs_primitives.asm:28      PUSH16 RP2
.org 0x4EDD
    CALL 0x0FA6 ; fs_primitives.asm:29      CALL 0x0FA6
.org 0x4EE0
    ADJSP +6 ; fs_primitives.asm:30      ADJSP 6
.org 0x4EE2
    RET ; fs_primitives.asm:31      RET
.org 0x4EE3
    PUSH16 RP3 ; fs_primitives.asm:37      PUSH16 RP3
.org 0x4EE5
    LDS16 RP3,[SP+4] ; fs_primitives.asm:38      LDS16 RP3,[SP+4]
.org 0x4EE8
    CALL 0x0FA3 ; fs_primitives.asm:39      CALL 0x0FA3
.org 0x4EEB
    LDI16 RP1,0x0000 ; fs_primitives.asm:40      LDI16 RP1,0
.org 0x4EEF
    CMP16 RP0,RP1 ; fs_primitives.asm:41      CMP16 RP0,RP1
.org 0x4EF1
    BNE +101 ; fs_primitives.asm:42      BNE mbr_done
.org 0x4EF3
    PUSH16 RP1 ; fs_primitives.asm:43      PUSH16 RP1
.org 0x4EF5
    PUSH16 RP1 ; fs_primitives.asm:44      PUSH16 RP1
.org 0x4EF7
    PUSH16 RP3 ; fs_primitives.asm:45      PUSH16 RP3
.org 0x4EF9
    CALL 0x0FA6 ; fs_primitives.asm:46      CALL 0x0FA6
.org 0x4EFC
    ADJSP +6 ; fs_primitives.asm:47      ADJSP 6
.org 0x4EFE
    LDI16 RP1,0x0000 ; fs_primitives.asm:48      LDI16 RP1,0
.org 0x4F02
    CMP16 RP0,RP1 ; fs_primitives.asm:49      CMP16 RP0,RP1
.org 0x4F04
    BNE +82 ; fs_primitives.asm:50      BNE mbr_done
.org 0x4F06
    MOV16 RP1,RP3 ; fs_primitives.asm:51      MOV16 RP1,RP3
.org 0x4F08
    LDI16 RP2,0x01FE ; fs_primitives.asm:52      LDI16 RP2,510
.org 0x4F0C
    ADD16 RP1,RP2 ; fs_primitives.asm:53      ADD16 RP1,RP2
.org 0x4F0E
    LDX16 RP0,[RP1] ; fs_primitives.asm:54      LDX16 RP0,[RP1]
.org 0x4F10
    LDI16 RP2,0xAA55 ; fs_primitives.asm:55      LDI16 RP2,0xAA55
.org 0x4F14
    CMP16 RP0,RP2 ; fs_primitives.asm:56      CMP16 RP0,RP2
.org 0x4F16
    BNE +48 ; fs_primitives.asm:57      BNE mbr_bad_sig
.org 0x4F18
    MOV16 RP1,RP3 ; fs_primitives.asm:58      MOV16 RP1,RP3
.org 0x4F1A
    LDI16 RP2,0x01C2 ; fs_primitives.asm:59      LDI16 RP2,450
.org 0x4F1E
    ADD16 RP1,RP2 ; fs_primitives.asm:60      ADD16 RP1,RP2
.org 0x4F20
    LDX R0,[RP1] ; fs_primitives.asm:61      LDX R0,[RP1]
.org 0x4F22
    LDI R1,0x0B ; fs_primitives.asm:62      LDI R1,0x0B
.org 0x4F25
    CMP R0,R1 ; fs_primitives.asm:63      CMP R0,R1
.org 0x4F27
    BEQ +7 ; fs_primitives.asm:64      BEQ mbr_type_ok
.org 0x4F29
    LDI R1,0x0C ; fs_primitives.asm:65      LDI R1,0x0C
.org 0x4F2C
    CMP R0,R1 ; fs_primitives.asm:66      CMP R0,R1
.org 0x4F2E
    BNE +30 ; fs_primitives.asm:67      BNE mbr_bad_type
.org 0x4F30
    LDXI16 RP0,[RP1+4] ; fs_primitives.asm:69      LDXI16 RP0,[RP1+4]
.org 0x4F33
    LDXI16 RP2,[RP1+6] ; fs_primitives.asm:70      LDXI16 RP2,[RP1+6]
.org 0x4F36
    OR R4,R5 ; fs_primitives.asm:71      OR R4,R5
.org 0x4F38
    BNE +8 ; fs_primitives.asm:72      BNE mbr_ok
.org 0x4F3A
    LDI16 RP2,0x0040 ; fs_primitives.asm:73      LDI16 RP2,64
.org 0x4F3E
    CMP16 RP0,RP2 ; fs_primitives.asm:74      CMP16 RP0,RP2
.org 0x4F40
    BLO +18 ; fs_primitives.asm:75      BLO mbr_bad_start
.org 0x4F42
    LDI16 RP0,0x0000 ; fs_primitives.asm:77      LDI16 RP0,0
.org 0x4F46
    JR +16 ; fs_primitives.asm:78      JR mbr_done
.org 0x4F48
    LDI16 RP0,0x7101 ; fs_primitives.asm:80      LDI16 RP0,0x7101
.org 0x4F4C
    JR +10 ; fs_primitives.asm:81      JR mbr_done
.org 0x4F4E
    LDI16 RP0,0x7102 ; fs_primitives.asm:83      LDI16 RP0,0x7102
.org 0x4F52
    JR +4 ; fs_primitives.asm:84      JR mbr_done
.org 0x4F54
    LDI16 RP0,0x7103 ; fs_primitives.asm:86      LDI16 RP0,0x7103
.org 0x4F58
    POP16 RP3 ; fs_primitives.asm:88      POP16 RP3
.org 0x4F5A
    RET ; fs_primitives.asm:89      RET
.org 0x4F5B
    LDS16 RP1,[SP+2] ; fs_primitives.asm:93      LDS16 RP1,[SP+2]
.org 0x4F5E
    LDI16 RP2,0x000B ; fs_primitives.asm:94      LDI16 RP2,11
.org 0x4F62
    LDS16 RP1,[SP+2] ; fs_primitives.asm:95      LDS16 RP1,[SP+2]
.org 0x4F65
    ADD16 RP1,RP2 ; fs_primitives.asm:96      ADD16 RP1,RP2
.org 0x4F67
    LDX16 RP0,[RP1] ; fs_primitives.asm:97      LDX16 RP0, [RP1]
.org 0x4F69
    LDI16 RP2,0x0200 ; fs_primitives.asm:98      LDI16 RP2,512
.org 0x4F6D
    CMP16 RP0,RP2 ; fs_primitives.asm:99      CMP16 RP0,RP2
.org 0x4F6F
    BEQ +5 ; fs_primitives.asm:100      BEQ bpb_ok_0
.org 0x4F71
    LDI16 RP0,0x7201 ; fs_primitives.asm:101      LDI16 RP0,0x7201
.org 0x4F75
    RET ; fs_primitives.asm:102      RET
.org 0x4F76
    LDI16 RP2,0x000D ; fs_primitives.asm:104      LDI16 RP2,13
.org 0x4F7A
    LDS16 RP1,[SP+2] ; fs_primitives.asm:105      LDS16 RP1,[SP+2]
.org 0x4F7D
    ADD16 RP1,RP2 ; fs_primitives.asm:106      ADD16 RP1,RP2
.org 0x4F7F
    LDX R0,[RP1] ; fs_primitives.asm:107      LDX R0, [RP1]
.org 0x4F81
    LDI R4,0x01 ; fs_primitives.asm:108      LDI R4,1
.org 0x4F84
    CMP R0,R4 ; fs_primitives.asm:109      CMP R0,R4
.org 0x4F86
    BEQ +5 ; fs_primitives.asm:110      BEQ bpb_ok_1
.org 0x4F88
    LDI16 RP0,0x7201 ; fs_primitives.asm:111      LDI16 RP0,0x7201
.org 0x4F8C
    RET ; fs_primitives.asm:112      RET
.org 0x4F8D
    LDI16 RP2,0x000E ; fs_primitives.asm:114      LDI16 RP2,14
.org 0x4F91
    LDS16 RP1,[SP+2] ; fs_primitives.asm:115      LDS16 RP1,[SP+2]
.org 0x4F94
    ADD16 RP1,RP2 ; fs_primitives.asm:116      ADD16 RP1,RP2
.org 0x4F96
    LDX16 RP0,[RP1] ; fs_primitives.asm:117      LDX16 RP0, [RP1]
.org 0x4F98
    LDI16 RP2,0x0020 ; fs_primitives.asm:118      LDI16 RP2,32
.org 0x4F9C
    CMP16 RP0,RP2 ; fs_primitives.asm:119      CMP16 RP0,RP2
.org 0x4F9E
    BEQ +5 ; fs_primitives.asm:120      BEQ bpb_ok_2
.org 0x4FA0
    LDI16 RP0,0x7201 ; fs_primitives.asm:121      LDI16 RP0,0x7201
.org 0x4FA4
    RET ; fs_primitives.asm:122      RET
.org 0x4FA5
    LDI16 RP2,0x0010 ; fs_primitives.asm:124      LDI16 RP2,16
.org 0x4FA9
    LDS16 RP1,[SP+2] ; fs_primitives.asm:125      LDS16 RP1,[SP+2]
.org 0x4FAC
    ADD16 RP1,RP2 ; fs_primitives.asm:126      ADD16 RP1,RP2
.org 0x4FAE
    LDX R0,[RP1] ; fs_primitives.asm:127      LDX R0, [RP1]
.org 0x4FB0
    LDI R4,0x02 ; fs_primitives.asm:128      LDI R4,2
.org 0x4FB3
    CMP R0,R4 ; fs_primitives.asm:129      CMP R0,R4
.org 0x4FB5
    BEQ +5 ; fs_primitives.asm:130      BEQ bpb_ok_3
.org 0x4FB7
    LDI16 RP0,0x7201 ; fs_primitives.asm:131      LDI16 RP0,0x7201
.org 0x4FBB
    RET ; fs_primitives.asm:132      RET
.org 0x4FBC
    LDI16 RP2,0x0011 ; fs_primitives.asm:134      LDI16 RP2,17
.org 0x4FC0
    LDS16 RP1,[SP+2] ; fs_primitives.asm:135      LDS16 RP1,[SP+2]
.org 0x4FC3
    ADD16 RP1,RP2 ; fs_primitives.asm:136      ADD16 RP1,RP2
.org 0x4FC5
    LDX16 RP0,[RP1] ; fs_primitives.asm:137      LDX16 RP0, [RP1]
.org 0x4FC7
    LDI16 RP2,0x0000 ; fs_primitives.asm:138      LDI16 RP2,0
.org 0x4FCB
    CMP16 RP0,RP2 ; fs_primitives.asm:139      CMP16 RP0,RP2
.org 0x4FCD
    BEQ +5 ; fs_primitives.asm:140      BEQ bpb_ok_4
.org 0x4FCF
    LDI16 RP0,0x7201 ; fs_primitives.asm:141      LDI16 RP0,0x7201
.org 0x4FD3
    RET ; fs_primitives.asm:142      RET
.org 0x4FD4
    LDI16 RP2,0x0013 ; fs_primitives.asm:144      LDI16 RP2,19
.org 0x4FD8
    LDS16 RP1,[SP+2] ; fs_primitives.asm:145      LDS16 RP1,[SP+2]
.org 0x4FDB
    ADD16 RP1,RP2 ; fs_primitives.asm:146      ADD16 RP1,RP2
.org 0x4FDD
    LDX16 RP0,[RP1] ; fs_primitives.asm:147      LDX16 RP0, [RP1]
.org 0x4FDF
    LDI16 RP2,0x0000 ; fs_primitives.asm:148      LDI16 RP2,0
.org 0x4FE3
    CMP16 RP0,RP2 ; fs_primitives.asm:149      CMP16 RP0,RP2
.org 0x4FE5
    BEQ +5 ; fs_primitives.asm:150      BEQ bpb_ok_5
.org 0x4FE7
    LDI16 RP0,0x7201 ; fs_primitives.asm:151      LDI16 RP0,0x7201
.org 0x4FEB
    RET ; fs_primitives.asm:152      RET
.org 0x4FEC
    LDI16 RP2,0x0016 ; fs_primitives.asm:154      LDI16 RP2,22
.org 0x4FF0
    LDS16 RP1,[SP+2] ; fs_primitives.asm:155      LDS16 RP1,[SP+2]
.org 0x4FF3
    ADD16 RP1,RP2 ; fs_primitives.asm:156      ADD16 RP1,RP2
.org 0x4FF5
    LDX16 RP0,[RP1] ; fs_primitives.asm:157      LDX16 RP0, [RP1]
.org 0x4FF7
    LDI16 RP2,0x0000 ; fs_primitives.asm:158      LDI16 RP2,0
.org 0x4FFB
    CMP16 RP0,RP2 ; fs_primitives.asm:159      CMP16 RP0,RP2
.org 0x4FFD
    BEQ +5 ; fs_primitives.asm:160      BEQ bpb_ok_6
.org 0x4FFF
    LDI16 RP0,0x7201 ; fs_primitives.asm:161      LDI16 RP0,0x7201
.org 0x5003
    RET ; fs_primitives.asm:162      RET
.org 0x5004
    LDI16 RP2,0x0020 ; fs_primitives.asm:164      LDI16 RP2,32
.org 0x5008
    LDS16 RP1,[SP+2] ; fs_primitives.asm:165      LDS16 RP1,[SP+2]
.org 0x500B
    ADD16 RP1,RP2 ; fs_primitives.asm:166      ADD16 RP1,RP2
.org 0x500D
    LDX16 RP0,[RP1] ; fs_primitives.asm:167      LDX16 RP0, [RP1]
.org 0x500F
    LDI16 RP2,0x0422 ; fs_primitives.asm:168      LDI16 RP2,1058
.org 0x5013
    CMP16 RP0,RP2 ; fs_primitives.asm:169      CMP16 RP0,RP2
.org 0x5015
    BEQ +5 ; fs_primitives.asm:170      BEQ bpb_ok_7
.org 0x5017
    LDI16 RP0,0x7201 ; fs_primitives.asm:171      LDI16 RP0,0x7201
.org 0x501B
    RET ; fs_primitives.asm:172      RET
.org 0x501C
    LDI16 RP2,0x0022 ; fs_primitives.asm:174      LDI16 RP2,34
.org 0x5020
    LDS16 RP1,[SP+2] ; fs_primitives.asm:175      LDS16 RP1,[SP+2]
.org 0x5023
    ADD16 RP1,RP2 ; fs_primitives.asm:176      ADD16 RP1,RP2
.org 0x5025
    LDX16 RP0,[RP1] ; fs_primitives.asm:177      LDX16 RP0, [RP1]
.org 0x5027
    LDI16 RP2,0x0001 ; fs_primitives.asm:178      LDI16 RP2,1
.org 0x502B
    CMP16 RP0,RP2 ; fs_primitives.asm:179      CMP16 RP0,RP2
.org 0x502D
    BEQ +5 ; fs_primitives.asm:180      BEQ bpb_ok_8
.org 0x502F
    LDI16 RP0,0x7201 ; fs_primitives.asm:181      LDI16 RP0,0x7201
.org 0x5033
    RET ; fs_primitives.asm:182      RET
.org 0x5034
    LDI16 RP2,0x0024 ; fs_primitives.asm:184      LDI16 RP2,36
.org 0x5038
    LDS16 RP1,[SP+2] ; fs_primitives.asm:185      LDS16 RP1,[SP+2]
.org 0x503B
    ADD16 RP1,RP2 ; fs_primitives.asm:186      ADD16 RP1,RP2
.org 0x503D
    LDX16 RP0,[RP1] ; fs_primitives.asm:187      LDX16 RP0, [RP1]
.org 0x503F
    LDI16 RP2,0x0201 ; fs_primitives.asm:188      LDI16 RP2,513
.org 0x5043
    CMP16 RP0,RP2 ; fs_primitives.asm:189      CMP16 RP0,RP2
.org 0x5045
    BEQ +5 ; fs_primitives.asm:190      BEQ bpb_ok_9
.org 0x5047
    LDI16 RP0,0x7201 ; fs_primitives.asm:191      LDI16 RP0,0x7201
.org 0x504B
    RET ; fs_primitives.asm:192      RET
.org 0x504C
    LDI16 RP2,0x0026 ; fs_primitives.asm:194      LDI16 RP2,38
.org 0x5050
    LDS16 RP1,[SP+2] ; fs_primitives.asm:195      LDS16 RP1,[SP+2]
.org 0x5053
    ADD16 RP1,RP2 ; fs_primitives.asm:196      ADD16 RP1,RP2
.org 0x5055
    LDX16 RP0,[RP1] ; fs_primitives.asm:197      LDX16 RP0, [RP1]
.org 0x5057
    LDI16 RP2,0x0000 ; fs_primitives.asm:198      LDI16 RP2,0
.org 0x505B
    CMP16 RP0,RP2 ; fs_primitives.asm:199      CMP16 RP0,RP2
.org 0x505D
    BEQ +5 ; fs_primitives.asm:200      BEQ bpb_ok_10
.org 0x505F
    LDI16 RP0,0x7201 ; fs_primitives.asm:201      LDI16 RP0,0x7201
.org 0x5063
    RET ; fs_primitives.asm:202      RET
.org 0x5064
    LDI16 RP2,0x002C ; fs_primitives.asm:204      LDI16 RP2,44
.org 0x5068
    LDS16 RP1,[SP+2] ; fs_primitives.asm:205      LDS16 RP1,[SP+2]
.org 0x506B
    ADD16 RP1,RP2 ; fs_primitives.asm:206      ADD16 RP1,RP2
.org 0x506D
    LDX16 RP0,[RP1] ; fs_primitives.asm:207      LDX16 RP0, [RP1]
.org 0x506F
    LDI16 RP2,0x0002 ; fs_primitives.asm:208      LDI16 RP2,2
.org 0x5073
    CMP16 RP0,RP2 ; fs_primitives.asm:209      CMP16 RP0,RP2
.org 0x5075
    BEQ +5 ; fs_primitives.asm:210      BEQ bpb_ok_11
.org 0x5077
    LDI16 RP0,0x7201 ; fs_primitives.asm:211      LDI16 RP0,0x7201
.org 0x507B
    RET ; fs_primitives.asm:212      RET
.org 0x507C
    LDI16 RP2,0x002E ; fs_primitives.asm:214      LDI16 RP2,46
.org 0x5080
    LDS16 RP1,[SP+2] ; fs_primitives.asm:215      LDS16 RP1,[SP+2]
.org 0x5083
    ADD16 RP1,RP2 ; fs_primitives.asm:216      ADD16 RP1,RP2
.org 0x5085
    LDX16 RP0,[RP1] ; fs_primitives.asm:217      LDX16 RP0, [RP1]
.org 0x5087
    LDI16 RP2,0x0000 ; fs_primitives.asm:218      LDI16 RP2,0
.org 0x508B
    CMP16 RP0,RP2 ; fs_primitives.asm:219      CMP16 RP0,RP2
.org 0x508D
    BEQ +5 ; fs_primitives.asm:220      BEQ bpb_ok_12
.org 0x508F
    LDI16 RP0,0x7201 ; fs_primitives.asm:221      LDI16 RP0,0x7201
.org 0x5093
    RET ; fs_primitives.asm:222      RET
.org 0x5094
    LDI16 RP2,0x0030 ; fs_primitives.asm:224      LDI16 RP2,48
.org 0x5098
    LDS16 RP1,[SP+2] ; fs_primitives.asm:225      LDS16 RP1,[SP+2]
.org 0x509B
    ADD16 RP1,RP2 ; fs_primitives.asm:226      ADD16 RP1,RP2
.org 0x509D
    LDX16 RP0,[RP1] ; fs_primitives.asm:227      LDX16 RP0, [RP1]
.org 0x509F
    LDI16 RP2,0x0001 ; fs_primitives.asm:228      LDI16 RP2,1
.org 0x50A3
    CMP16 RP0,RP2 ; fs_primitives.asm:229      CMP16 RP0,RP2
.org 0x50A5
    BEQ +5 ; fs_primitives.asm:230      BEQ bpb_ok_13
.org 0x50A7
    LDI16 RP0,0x7201 ; fs_primitives.asm:231      LDI16 RP0,0x7201
.org 0x50AB
    RET ; fs_primitives.asm:232      RET
.org 0x50AC
    LDI16 RP2,0x0032 ; fs_primitives.asm:234      LDI16 RP2,50
.org 0x50B0
    LDS16 RP1,[SP+2] ; fs_primitives.asm:235      LDS16 RP1,[SP+2]
.org 0x50B3
    ADD16 RP1,RP2 ; fs_primitives.asm:236      ADD16 RP1,RP2
.org 0x50B5
    LDX16 RP0,[RP1] ; fs_primitives.asm:237      LDX16 RP0, [RP1]
.org 0x50B7
    LDI16 RP2,0x0006 ; fs_primitives.asm:238      LDI16 RP2,6
.org 0x50BB
    CMP16 RP0,RP2 ; fs_primitives.asm:239      CMP16 RP0,RP2
.org 0x50BD
    BEQ +5 ; fs_primitives.asm:240      BEQ bpb_ok_14
.org 0x50BF
    LDI16 RP0,0x7201 ; fs_primitives.asm:241      LDI16 RP0,0x7201
.org 0x50C3
    RET ; fs_primitives.asm:242      RET
.org 0x50C4
    LDI16 RP2,0x01FE ; fs_primitives.asm:244      LDI16 RP2,510
.org 0x50C8
    LDS16 RP1,[SP+2] ; fs_primitives.asm:245      LDS16 RP1,[SP+2]
.org 0x50CB
    ADD16 RP1,RP2 ; fs_primitives.asm:246      ADD16 RP1,RP2
.org 0x50CD
    LDX16 RP0,[RP1] ; fs_primitives.asm:247      LDX16 RP0, [RP1]
.org 0x50CF
    LDI16 RP2,0xAA55 ; fs_primitives.asm:248      LDI16 RP2,43605
.org 0x50D3
    CMP16 RP0,RP2 ; fs_primitives.asm:249      CMP16 RP0,RP2
.org 0x50D5
    BEQ +5 ; fs_primitives.asm:250      BEQ bpb_ok_15
.org 0x50D7
    LDI16 RP0,0x7201 ; fs_primitives.asm:251      LDI16 RP0,0x7201
.org 0x50DB
    RET ; fs_primitives.asm:252      RET
.org 0x50DC
    LDI16 RP0,0x0000 ; fs_primitives.asm:254      LDI16 RP0,0
.org 0x50E0
    RET ; fs_primitives.asm:255      RET
.org 0x50E1
    PUSH16 RP3 ; fs_primitives.asm:259      PUSH16 RP3
.org 0x50E3
    LDS16 RP3,[SP+6] ; fs_primitives.asm:260      LDS16 RP3,[SP+6]
.org 0x50E6
    LDI16 RP2,0x0000 ; fs_primitives.asm:261      LDI16 RP2,0
.org 0x50EA
    LDX R0,[RP3] ; fs_primitives.asm:263      LDX R0,[RP3]
.org 0x50EC
    LDI R1,0x00 ; fs_primitives.asm:264      LDI R1,0
.org 0x50EF
    CMP R0,R1 ; fs_primitives.asm:265      CMP R0,R1
.org 0x50F1
    BEQ +77 ; fs_primitives.asm:266      BEQ scan_end
.org 0x50F3
    LDI R1,0xE5 ; fs_primitives.asm:267      LDI R1,229
.org 0x50F6
    CMP R0,R1 ; fs_primitives.asm:268      CMP R0,R1
.org 0x50F8
    BEQ +48 ; fs_primitives.asm:269      BEQ scan_next
.org 0x50FA
    LDXI R0,[RP3+11] ; fs_primitives.asm:270      LDXI R0,[RP3+11]
.org 0x50FD
    LDI R1,0x18 ; fs_primitives.asm:271      LDI R1,24
.org 0x5100
    AND R0,R1 ; fs_primitives.asm:272      AND R0,R1
.org 0x5102
    BNE +38 ; fs_primitives.asm:273      BNE scan_next
.org 0x5104
    PUSH16 RP2 ; fs_primitives.asm:274      PUSH16 RP2
.org 0x5106
    PUSH16 RP3 ; fs_primitives.asm:275      PUSH16 RP3
.org 0x5108
    LDS16 RP1,[SP+8] ; fs_primitives.asm:276      LDS16 RP1,[SP+8]
.org 0x510B
    LDI R4,0x0B ; fs_primitives.asm:277      LDI R4,11
.org 0x510E
    LDX R0,[RP3] ; fs_primitives.asm:279      LDX R0,[RP3]
.org 0x5110
    LDX R1,[RP1] ; fs_primitives.asm:280      LDX R1,[RP1]
.org 0x5112
    CMP R0,R1 ; fs_primitives.asm:281      CMP R0,R1
.org 0x5114
    BNE +16 ; fs_primitives.asm:282      BNE scan_mismatch
.org 0x5116
    INC16 RP3 ; fs_primitives.asm:283      INC16 RP3
.org 0x5118
    INC16 RP1 ; fs_primitives.asm:284      INC16 RP1
.org 0x511A
    DEC R4 ; fs_primitives.asm:285      DEC R4
.org 0x511C
    BNE -16 ; fs_primitives.asm:286      BNE scan_compare
.org 0x511E
    POP16 RP3 ; fs_primitives.asm:287      POP16 RP3
.org 0x5120
    POP16 RP2 ; fs_primitives.asm:288      POP16 RP2
.org 0x5122
    MOV16 RP0,RP2 ; fs_primitives.asm:289      MOV16 RP0,RP2
.org 0x5124
    JR +30 ; fs_primitives.asm:290      JR scan_done
.org 0x5126
    POP16 RP3 ; fs_primitives.asm:292      POP16 RP3
.org 0x5128
    POP16 RP2 ; fs_primitives.asm:293      POP16 RP2
.org 0x512A
    LDI16 RP0,0x0020 ; fs_primitives.asm:295      LDI16 RP0,32
.org 0x512E
    ADD16 RP3,RP0 ; fs_primitives.asm:296      ADD16 RP3,RP0
.org 0x5130
    ADD16 RP2,RP0 ; fs_primitives.asm:297      ADD16 RP2,RP0
.org 0x5132
    LDI16 RP0,0x0200 ; fs_primitives.asm:298      LDI16 RP0,512
.org 0x5136
    CMP16 RP2,RP0 ; fs_primitives.asm:299      CMP16 RP2,RP0
.org 0x5138
    BNE -80 ; fs_primitives.asm:300      BNE scan_entry
.org 0x513A
    LDI16 RP0,0xFFFE ; fs_primitives.asm:301      LDI16 RP0,0xFFFE
.org 0x513E
    JR +4 ; fs_primitives.asm:302      JR scan_done
.org 0x5140
    LDI16 RP0,0xFFFF ; fs_primitives.asm:304      LDI16 RP0,0xFFFF
.org 0x5144
    POP16 RP3 ; fs_primitives.asm:306      POP16 RP3
.org 0x5146
    RET ; fs_primitives.asm:307      RET
.org 0x5147
    LDS16 RP0,[SP+10] ; fs_primitives.asm:311      LDS16 RP0,[SP+10]
.org 0x514A
    LDS16 RP1,[SP+6] ; fs_primitives.asm:312      LDS16 RP1,[SP+6]
.org 0x514D
    CMP16 RP0,RP1 ; fs_primitives.asm:313      CMP16 RP0,RP1
.org 0x514F
    BNE +76 ; fs_primitives.asm:314      BNE fat_decode_bad
.org 0x5151
    LDS16 RP1,[SP+8] ; fs_primitives.asm:315      LDS16 RP1,[SP+8]
.org 0x5154
    LDS16 RP2,[SP+4] ; fs_primitives.asm:316      LDS16 RP2,[SP+4]
.org 0x5157
    PUSH16 RP3 ; fs_primitives.asm:317      PUSH16 RP3
.org 0x5159
    LDI R6,0x0F ; fs_primitives.asm:318      LDI R6,0x0F
.org 0x515C
    AND R3,R6 ; fs_primitives.asm:319      AND R3,R6
.org 0x515E
    AND R5,R6 ; fs_primitives.asm:320      AND R5,R6
.org 0x5160
    POP16 RP3 ; fs_primitives.asm:321      POP16 RP3
.org 0x5162
    CMP16 RP1,RP2 ; fs_primitives.asm:322      CMP16 RP1,RP2
.org 0x5164
    BNE +55 ; fs_primitives.asm:323      BNE fat_decode_bad
.org 0x5166
    LDI16 RP2,0x0FFF ; fs_primitives.asm:324      LDI16 RP2,0x0FFF
.org 0x516A
    CMP16 RP1,RP2 ; fs_primitives.asm:325      CMP16 RP1,RP2
.org 0x516C
    BNE +13 ; fs_primitives.asm:326      BNE fat_decode_normal
.org 0x516E
    LDI16 RP2,0xFFF8 ; fs_primitives.asm:327      LDI16 RP2,0xFFF8
.org 0x5172
    CMP16 RP0,RP2 ; fs_primitives.asm:328      CMP16 RP0,RP2
.org 0x5174
    BLO +39 ; fs_primitives.asm:329      BLO fat_decode_bad
.org 0x5176
    LDI16 RP0,0xFFFF ; fs_primitives.asm:330      LDI16 RP0,0xFFFF
.org 0x517A
    RET ; fs_primitives.asm:331      RET
.org 0x517B
    LDI16 RP2,0x0000 ; fs_primitives.asm:333      LDI16 RP2,0
.org 0x517F
    CMP16 RP1,RP2 ; fs_primitives.asm:334      CMP16 RP1,RP2
.org 0x5181
    BNE +26 ; fs_primitives.asm:335      BNE fat_decode_bad
.org 0x5183
    LDI16 RP2,0x0002 ; fs_primitives.asm:336      LDI16 RP2,2
.org 0x5187
    CMP16 RP0,RP2 ; fs_primitives.asm:337      CMP16 RP0,RP2
.org 0x5189
    BLO +18 ; fs_primitives.asm:338      BLO fat_decode_bad
.org 0x518B
    LDI16 RP2,0x1000 ; fs_primitives.asm:339      LDI16 RP2,4096
.org 0x518F
    CMP16 RP0,RP2 ; fs_primitives.asm:340      CMP16 RP0,RP2
.org 0x5191
    BLO +2 ; fs_primitives.asm:341      BLO fat_decode_range_ok
.org 0x5193
    JR +8 ; fs_primitives.asm:342      JR fat_decode_bad
.org 0x5195
    LDS16 RP2,[SP+2] ; fs_primitives.asm:344      LDS16 RP2,[SP+2]
.org 0x5198
    CMP16 RP0,RP2 ; fs_primitives.asm:345      CMP16 RP0,RP2
.org 0x519A
    BEQ +1 ; fs_primitives.asm:346      BEQ fat_decode_bad
.org 0x519C
    RET ; fs_primitives.asm:347      RET
.org 0x519D
    LDI16 RP0,0x0000 ; fs_primitives.asm:349      LDI16 RP0,0
.org 0x51A1
    RET ; fs_primitives.asm:350      RET
.org 0x51A2
    LDS16 RP0,[SP+6] ; fs_primitives.asm:354      LDS16 RP0,[SP+6]
.org 0x51A5
    LDS16 RP1,[SP+4] ; fs_primitives.asm:355      LDS16 RP1,[SP+4]
.org 0x51A8
    LDS16 RP2,[SP+2] ; fs_primitives.asm:356      LDS16 RP2,[SP+2]
.org 0x51AB
    PUSH16 RP0 ; fs_primitives.asm:357      PUSH16 RP0
.org 0x51AD
    PUSH16 RP1 ; fs_primitives.asm:358      PUSH16 RP1
.org 0x51AF
    PUSH16 RP2 ; fs_primitives.asm:359      PUSH16 RP2
.org 0x51B1
    CALL 0x0FA9 ; fs_primitives.asm:360      CALL 0x0FA9
.org 0x51B4
    ADJSP +6 ; fs_primitives.asm:361      ADJSP 6
.org 0x51B6
    RET ; fs_primitives.asm:362      RET
.org 0x51B7
    LDI16 RP0,0x72FF ; filesystem.c:42      LDI16 RP0,0x72FF
.org 0x51BB
    ST16 [0x84DA],RP0 ; filesystem.c:43      ST16 [c_66735F6D6F756E745F726573756C74+0],RP0
.org 0x51BF
    LDI16 RP0,0x72FF ; filesystem.c:44      LDI16 RP0,0x72FF
.org 0x51C3
    ST16 [0x84DC],RP0 ; filesystem.c:45      ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
.org 0x51C7
    RET ; filesystem.c:46      RET
.org 0x51C8
    LDI16 RP1,0x0008 ; filesystem.c:50      LDI16 RP1,8
.org 0x51CC
    SUB16 RP3,RP1 ; filesystem.c:51      SUB16 RP3,RP1
.org 0x51CE
    LDI16 RP1,0xA000 ; filesystem.c:52      LDI16 RP1,0xA000
.org 0x51D2
    CMP16 RP3,RP1 ; filesystem.c:53      CMP16 RP3,RP1
.org 0x51D4
    BHS +3 ; filesystem.c:54      BHS +3
.org 0x51D6
    JMP 0x591D ; filesystem.c:55      JMP __frame_fault
.org 0x51D9
    LDI16 RP0,0x72FF ; filesystem.c:58      LDI16 RP0,0x72FF
.org 0x51DD
    ST16 [0x84DC],RP0 ; filesystem.c:59      ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
.org 0x51E1
    LDI16 RP0,0x0000 ; filesystem.c:61      LDI16 RP0,0x0000
.org 0x51E5
    ST16 [0x84DE],RP0 ; filesystem.c:62      ST16 [c_66735F666F756E645F636C7573746572+0],RP0
.org 0x51E9
    LDI16 RP0,0x0000 ; filesystem.c:63      LDI16 RP0,0x0000
.org 0x51ED
    ST16 [0x84E0],RP0 ; filesystem.c:64      ST16 [c_66735F666F756E645F73697A655F6C6F+0],RP0
.org 0x51F1
    LDI16 RP0,0x0000 ; filesystem.c:65      LDI16 RP0,0x0000
.org 0x51F5
    ST16 [0x84E2],RP0 ; filesystem.c:66      ST16 [c_66735F666F756E645F73697A655F6869+0],RP0
.org 0x51F9
    LDI16 RP0,0x0000 ; filesystem.c:68      LDI16 RP0,0x0000
.org 0x51FD
    ST16 [0x84D8],RP0 ; filesystem.c:69      ST16 [c_66735F726561645F6279746573+0],RP0
.org 0x5201
    CALL 0x534E ; filesystem.c:71      CALL c_66735F6469736B5F70726F6265
.org 0x5204
    CALL 0x53D0 ; filesystem.c:73      CALL fn_mount_profile_17
.org 0x5207
    ST16 [0x84DA],RP0 ; filesystem.c:74      ST16 [c_66735F6D6F756E745F726573756C74+0],RP0
.org 0x520B
    LD16 RP0,[0x84DA] ; filesystem.c:76      LD16 RP0,[c_66735F6D6F756E745F726573756C74]
.org 0x520F
    JR +4 ; filesystem.c:77      JR L_1
.org 0x5211
    LDI16 RP0,0x0000 ; filesystem.c:79      LDI16 RP0,0
.org 0x5215
    LDI16 RP1,0x0008 ; filesystem.c:81      LDI16 RP1,8
.org 0x5219
    ADD16 RP3,RP1 ; filesystem.c:82      ADD16 RP3,RP1
.org 0x521B
    RET ; filesystem.c:83      RET
.org 0x521C
    LDI16 RP1,0x0008 ; filesystem.c:87      LDI16 RP1,8
.org 0x5220
    SUB16 RP3,RP1 ; filesystem.c:88      SUB16 RP3,RP1
.org 0x5222
    LDI16 RP1,0xA000 ; filesystem.c:89      LDI16 RP1,0xA000
.org 0x5226
    CMP16 RP3,RP1 ; filesystem.c:90      CMP16 RP3,RP1
.org 0x5228
    BHS +3 ; filesystem.c:91      BHS +3
.org 0x522A
    JMP 0x591D ; filesystem.c:92      JMP __frame_fault
.org 0x522D
    LDS16 RP0,[SP+2] ; filesystem.c:93      LDS16 RP0,[SP+2]
.org 0x5230
    STXI16 [RP3+0],RP0 ; filesystem.c:94      STXI16 [RP3+0],RP0
.org 0x5233
    LDI16 RP0,0x0000 ; filesystem.c:97      LDI16 RP0,0x0000
.org 0x5237
    ST16 [0x84DE],RP0 ; filesystem.c:98      ST16 [c_66735F666F756E645F636C7573746572+0],RP0
.org 0x523B
    LDI16 RP0,0x0000 ; filesystem.c:99      LDI16 RP0,0x0000
.org 0x523F
    ST16 [0x84E0],RP0 ; filesystem.c:100      ST16 [c_66735F666F756E645F73697A655F6C6F+0],RP0
.org 0x5243
    LDI16 RP0,0x0000 ; filesystem.c:101      LDI16 RP0,0x0000
.org 0x5247
    ST16 [0x84E2],RP0 ; filesystem.c:102      ST16 [c_66735F666F756E645F73697A655F6869+0],RP0
.org 0x524B
    LDI16 RP0,0x0000 ; filesystem.c:104      LDI16 RP0,0x0000
.org 0x524F
    ST16 [0x84D8],RP0 ; filesystem.c:105      ST16 [c_66735F726561645F6279746573+0],RP0
.org 0x5253
    LDI16 RP0,0x72FF ; filesystem.c:107      LDI16 RP0,0x72FF
.org 0x5257
    ST16 [0x84DC],RP0 ; filesystem.c:108      ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
.org 0x525B
    LD16 RP0,[0x84DA] ; filesystem.c:110      LD16 RP0,[c_66735F6D6F756E745F726573756C74]
.org 0x525F
    OR R0,R1 ; filesystem.c:111      OR R0,R1
.org 0x5261
    BEQ +6 ; filesystem.c:112      BEQ L_7
.org 0x5263
    LD16 RP0,[0x84DC] ; filesystem.c:114      LD16 RP0,[c_66735F6C6F6F6B75705F726573756C74]
.org 0x5267
    JR +24 ; filesystem.c:115      JR L_4
.org 0x5269
    LDXI16 RP0,[RP3+0] ; filesystem.c:118      LDXI16 RP0,[RP3+0]
.org 0x526C
    PUSH16 RP0 ; filesystem.c:119      PUSH16 RP0
.org 0x526E
    CALL 0x566E ; filesystem.c:120      CALL fn_lookup_19
.org 0x5271
    ADJSP +2 ; filesystem.c:121      ADJSP +2
.org 0x5273
    ST16 [0x84DC],RP0 ; filesystem.c:122      ST16 [c_66735F6C6F6F6B75705F726573756C74+0],RP0
.org 0x5277
    LD16 RP0,[0x84DC] ; filesystem.c:124      LD16 RP0,[c_66735F6C6F6F6B75705F726573756C74]
.org 0x527B
    JR +4 ; filesystem.c:125      JR L_4
.org 0x527D
    LDI16 RP0,0x0000 ; filesystem.c:127      LDI16 RP0,0
.org 0x5281
    LDI16 RP1,0x0008 ; filesystem.c:129      LDI16 RP1,8
.org 0x5285
    ADD16 RP3,RP1 ; filesystem.c:130      ADD16 RP3,RP1
.org 0x5287
    RET ; filesystem.c:131      RET
.org 0x5288
    LDI16 RP1,0x0008 ; filesystem.c:135      LDI16 RP1,8
.org 0x528C
    SUB16 RP3,RP1 ; filesystem.c:136      SUB16 RP3,RP1
.org 0x528E
    LDI16 RP1,0xA000 ; filesystem.c:137      LDI16 RP1,0xA000
.org 0x5292
    CMP16 RP3,RP1 ; filesystem.c:138      CMP16 RP3,RP1
.org 0x5294
    BHS +3 ; filesystem.c:139      BHS +3
.org 0x5296
    JMP 0x591D ; filesystem.c:140      JMP __frame_fault
.org 0x5299
    LDS16 RP0,[SP+2] ; filesystem.c:141      LDS16 RP0,[SP+2]
.org 0x529C
    STXI16 [RP3+0],RP0 ; filesystem.c:142      STXI16 [RP3+0],RP0
.org 0x529F
    CALL 0x51C8 ; filesystem.c:146      CALL c_66735F6D6F756E74
.org 0x52A2
    STXI16 [RP3+2],RP0 ; filesystem.c:147      STXI16 [RP3+2],RP0
.org 0x52A5
    LDXI16 RP0,[RP3+2] ; filesystem.c:148      LDXI16 RP0,[RP3+2]
.org 0x52A8
    OR R0,R1 ; filesystem.c:149      OR R0,R1
.org 0x52AA
    BEQ +6 ; filesystem.c:150      BEQ L_13
.org 0x52AC
    LDXI16 RP0,[RP3+2] ; filesystem.c:152      LDXI16 RP0,[RP3+2]
.org 0x52AF
    JMP 0x5347 ; filesystem.c:153      JMP L_9
.org 0x52B2
    LDXI16 RP0,[RP3+0] ; filesystem.c:156      LDXI16 RP0,[RP3+0]
.org 0x52B5
    PUSH16 RP0 ; filesystem.c:157      PUSH16 RP0
.org 0x52B7
    CALL 0x521C ; filesystem.c:158      CALL c_66735F6C6F6F6B7570
.org 0x52BA
    ADJSP +2 ; filesystem.c:159      ADJSP +2
.org 0x52BC
    STXI16 [RP3+2],RP0 ; filesystem.c:160      STXI16 [RP3+2],RP0
.org 0x52BF
    LDXI16 RP0,[RP3+2] ; filesystem.c:161      LDXI16 RP0,[RP3+2]
.org 0x52C2
    OR R0,R1 ; filesystem.c:162      OR R0,R1
.org 0x52C4
    BEQ +6 ; filesystem.c:163      BEQ L_15
.org 0x52C6
    LDXI16 RP0,[RP3+2] ; filesystem.c:165      LDXI16 RP0,[RP3+2]
.org 0x52C9
    JMP 0x5347 ; filesystem.c:166      JMP L_9
.org 0x52CC
    LD16 RP0,[0x84E2] ; filesystem.c:169      LD16 RP0,[c_66735F666F756E645F73697A655F6869]
.org 0x52D0
    OR R0,R1 ; filesystem.c:170      OR R0,R1
.org 0x52D2
    BNE +32 ; filesystem.c:171      BNE L_19
.org 0x52D4
    LD16 RP0,[0x84E0] ; filesystem.c:173      LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
.org 0x52D8
    LDI16 RP1,0x10F0 ; filesystem.c:174      LDI16 RP1,0x10F0
.org 0x52DC
    CMP16 RP0,RP1 ; filesystem.c:175      CMP16 RP0,RP1
.org 0x52DE
    LDI16 RP0,0x0001 ; filesystem.c:176      LDI16 RP0,1
.org 0x52E2
    BNE +4 ; filesystem.c:177      BNE +4
.org 0x52E4
    LDI16 RP0,0x0000 ; filesystem.c:178      LDI16 RP0,0
.org 0x52E8
    OR R0,R1 ; filesystem.c:179      OR R0,R1
.org 0x52EA
    LDI16 RP0,0x0000 ; filesystem.c:180      LDI16 RP0,0
.org 0x52EE
    BEQ +2 ; filesystem.c:181      BEQ +2
.org 0x52F0
    INC16 RP0 ; filesystem.c:182      INC16 RP0
.org 0x52F2
    JR +4 ; filesystem.c:183      JR L_20
.org 0x52F4
    LDI16 RP0,0x0001 ; filesystem.c:185      LDI16 RP0,1
.org 0x52F8
    OR R0,R1 ; filesystem.c:187      OR R0,R1
.org 0x52FA
    BEQ +6 ; filesystem.c:188      BEQ L_17
.org 0x52FC
    LDI16 RP0,0x7301 ; filesystem.c:190      LDI16 RP0,0x7301
.org 0x5300
    JR +69 ; filesystem.c:191      JR L_9
.org 0x5302
    LDI16 RP0,0x0000 ; filesystem.c:194      LDI16 RP0,0x0000
.org 0x5306
    LDI R1,0x00 ; filesystem.c:195      LDI R1,0
.org 0x5309
    PUSH16 RP0 ; filesystem.c:196      PUSH16 RP0
.org 0x530B
    CALL 0x57AE ; filesystem.c:197      CALL fn_feed_found_20
.org 0x530E
    ADJSP +2 ; filesystem.c:198      ADJSP +2
.org 0x5310
    STXI16 [RP3+2],RP0 ; filesystem.c:199      STXI16 [RP3+2],RP0
.org 0x5313
    LDXI16 RP0,[RP3+2] ; filesystem.c:200      LDXI16 RP0,[RP3+2]
.org 0x5316
    OR R0,R1 ; filesystem.c:201      OR R0,R1
.org 0x5318
    BEQ +5 ; filesystem.c:202      BEQ L_21
.org 0x531A
    LDXI16 RP0,[RP3+2] ; filesystem.c:204      LDXI16 RP0,[RP3+2]
.org 0x531D
    JR +40 ; filesystem.c:205      JR L_9
.org 0x531F
    LDI16 RP0,0x0001 ; filesystem.c:208      LDI16 RP0,0x0001
.org 0x5323
    LDI R1,0x00 ; filesystem.c:209      LDI R1,0
.org 0x5326
    PUSH16 RP0 ; filesystem.c:210      PUSH16 RP0
.org 0x5328
    CALL 0x57AE ; filesystem.c:211      CALL fn_feed_found_20
.org 0x532B
    ADJSP +2 ; filesystem.c:212      ADJSP +2
.org 0x532D
    STXI16 [RP3+2],RP0 ; filesystem.c:213      STXI16 [RP3+2],RP0
.org 0x5330
    LDXI16 RP0,[RP3+2] ; filesystem.c:214      LDXI16 RP0,[RP3+2]
.org 0x5333
    OR R0,R1 ; filesystem.c:215      OR R0,R1
.org 0x5335
    BEQ +6 ; filesystem.c:216      BEQ L_23
.org 0x5337
    LDI16 RP0,0x7801 ; filesystem.c:218      LDI16 RP0,0x7801
.org 0x533B
    JR +10 ; filesystem.c:219      JR L_9
.org 0x533D
    LDI16 RP0,0x0000 ; filesystem.c:222      LDI16 RP0,0x0000
.org 0x5341
    JR +4 ; filesystem.c:223      JR L_9
.org 0x5343
    LDI16 RP0,0x0000 ; filesystem.c:225      LDI16 RP0,0
.org 0x5347
    LDI16 RP1,0x0008 ; filesystem.c:227      LDI16 RP1,8
.org 0x534B
    ADD16 RP3,RP1 ; filesystem.c:228      ADD16 RP3,RP1
.org 0x534D
    RET ; filesystem.c:229      RET
.org 0x534E
    LDI16 RP1,0x0008 ; filesystem.c:233      LDI16 RP1,8
.org 0x5352
    SUB16 RP3,RP1 ; filesystem.c:234      SUB16 RP3,RP1
.org 0x5354
    LDI16 RP1,0xA000 ; filesystem.c:235      LDI16 RP1,0xA000
.org 0x5358
    CMP16 RP3,RP1 ; filesystem.c:236      CMP16 RP3,RP1
.org 0x535A
    BHS +3 ; filesystem.c:237      BHS +3
.org 0x535C
    JMP 0x591D ; filesystem.c:238      JMP __frame_fault
.org 0x535F
    LDI16 RP0,0x82D6 ; filesystem.c:241      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x5363
    PUSH16 RP0 ; filesystem.c:242      PUSH16 RP0
.org 0x5365
    CALL 0x4EE3 ; filesystem.c:243      CALL c_66735F6D62725F70726F6265
.org 0x5368
    ADJSP +2 ; filesystem.c:244      ADJSP +2
.org 0x536A
    ST16 [0x84D6],RP0 ; filesystem.c:245      ST16 [c_66735F6469736B5F726573756C74+0],RP0
.org 0x536E
    LDI16 RP0,0x0000 ; filesystem.c:247      LDI16 RP0,0
.org 0x5372
    LDI16 RP1,0x0008 ; filesystem.c:249      LDI16 RP1,8
.org 0x5376
    ADD16 RP3,RP1 ; filesystem.c:250      ADD16 RP3,RP1
.org 0x5378
    RET ; filesystem.c:251      RET
.org 0x5379
    LDI16 RP1,0x000A ; filesystem.c:255      LDI16 RP1,10
.org 0x537D
    SUB16 RP3,RP1 ; filesystem.c:256      SUB16 RP3,RP1
.org 0x537F
    LDI16 RP1,0xA000 ; filesystem.c:257      LDI16 RP1,0xA000
.org 0x5383
    CMP16 RP3,RP1 ; filesystem.c:258      CMP16 RP3,RP1
.org 0x5385
    BHS +3 ; filesystem.c:259      BHS +3
.org 0x5387
    JMP 0x591D ; filesystem.c:260      JMP __frame_fault
.org 0x538A
    LDS16 RP0,[SP+2] ; filesystem.c:261      LDS16 RP0,[SP+2]
.org 0x538D
    STXI16 [RP3+0],RP0 ; filesystem.c:262      STXI16 [RP3+0],RP0
.org 0x5390
    LDI16 RP0,0x82D6 ; filesystem.c:264      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x5394
    LDXI16 RP1,[RP3+0] ; filesystem.c:265      LDXI16 RP1,[RP3+0]
.org 0x5397
    ADD16 RP0,RP1 ; filesystem.c:266      ADD16 RP0,RP1
.org 0x5399
    LDX R0,[RP0] ; filesystem.c:267      LDX R0,[RP0]
.org 0x539B
    LDI R1,0x00 ; filesystem.c:268      LDI R1,0
.org 0x539E
    PUSH16 RP0 ; filesystem.c:269      PUSH16 RP0
.org 0x53A0
    LDI16 RP0,0x82D6 ; filesystem.c:270      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x53A4
    PUSH16 RP0 ; filesystem.c:271      PUSH16 RP0
.org 0x53A6
    LDXI16 RP0,[RP3+0] ; filesystem.c:272      LDXI16 RP0,[RP3+0]
.org 0x53A9
    INC16 RP0 ; filesystem.c:273      INC16 RP0
.org 0x53AB
    MOV16 RP1,RP0 ; filesystem.c:274      MOV16 RP1,RP0
.org 0x53AD
    POP16 RP0 ; filesystem.c:275      POP16 RP0
.org 0x53AF
    ADD16 RP0,RP1 ; filesystem.c:276      ADD16 RP0,RP1
.org 0x53B1
    LDX R0,[RP0] ; filesystem.c:277      LDX R0,[RP0]
.org 0x53B3
    LDI R1,0x00 ; filesystem.c:278      LDI R1,0
.org 0x53B6
    MOV R1,R0 ; filesystem.c:279      MOV R1,R0
.org 0x53B8
    LDI R0,0x00 ; filesystem.c:280      LDI R0,0
.org 0x53BB
    MOV16 RP1,RP0 ; filesystem.c:281      MOV16 RP1,RP0
.org 0x53BD
    POP16 RP0 ; filesystem.c:282      POP16 RP0
.org 0x53BF
    OR R0,R2 ; filesystem.c:283      OR R0,R2
.org 0x53C1
    OR R1,R3 ; filesystem.c:284      OR R1,R3
.org 0x53C3
    JR +4 ; filesystem.c:285      JR L_28
.org 0x53C5
    LDI16 RP0,0x0000 ; filesystem.c:287      LDI16 RP0,0
.org 0x53C9
    LDI16 RP1,0x000A ; filesystem.c:289      LDI16 RP1,10
.org 0x53CD
    ADD16 RP3,RP1 ; filesystem.c:290      ADD16 RP3,RP1
.org 0x53CF
    RET ; filesystem.c:291      RET
.org 0x53D0
    LDI16 RP1,0x000C ; filesystem.c:295      LDI16 RP1,12
.org 0x53D4
    SUB16 RP3,RP1 ; filesystem.c:296      SUB16 RP3,RP1
.org 0x53D6
    LDI16 RP1,0xA000 ; filesystem.c:297      LDI16 RP1,0xA000
.org 0x53DA
    CMP16 RP3,RP1 ; filesystem.c:298      CMP16 RP3,RP1
.org 0x53DC
    BHS +3 ; filesystem.c:299      BHS +3
.org 0x53DE
    JMP 0x591D ; filesystem.c:300      JMP __frame_fault
.org 0x53E1
    LD16 RP0,[0x84D6] ; filesystem.c:304      LD16 RP0,[c_66735F6469736B5F726573756C74]
.org 0x53E5
    OR R0,R1 ; filesystem.c:305      OR R0,R1
.org 0x53E7
    BEQ +7 ; filesystem.c:306      BEQ L_35
.org 0x53E9
    LD16 RP0,[0x84D6] ; filesystem.c:308      LD16 RP0,[c_66735F6469736B5F726573756C74]
.org 0x53ED
    JMP 0x54CD ; filesystem.c:309      JMP L_31
.org 0x53F0
    LDI16 RP0,0x01C6 ; filesystem.c:312      LDI16 RP0,0x01C6
.org 0x53F4
    PUSH16 RP0 ; filesystem.c:313      PUSH16 RP0
.org 0x53F6
    CALL 0x5379 ; filesystem.c:314      CALL fn_word_16
.org 0x53F9
    ADJSP +2 ; filesystem.c:315      ADJSP +2
.org 0x53FB
    LDI16 RP1,0x0040 ; filesystem.c:316      LDI16 RP1,0x0040
.org 0x53FF
    CMP16 RP0,RP1 ; filesystem.c:317      CMP16 RP0,RP1
.org 0x5401
    BNE +39 ; filesystem.c:318      BNE L_43
.org 0x5403
    LDI16 RP0,0x01C8 ; filesystem.c:320      LDI16 RP0,0x01C8
.org 0x5407
    PUSH16 RP0 ; filesystem.c:321      PUSH16 RP0
.org 0x5409
    CALL 0x5379 ; filesystem.c:322      CALL fn_word_16
.org 0x540C
    ADJSP +2 ; filesystem.c:323      ADJSP +2
.org 0x540E
    LDI16 RP1,0x0000 ; filesystem.c:324      LDI16 RP1,0x0000
.org 0x5412
    CMP16 RP0,RP1 ; filesystem.c:325      CMP16 RP0,RP1
.org 0x5414
    LDI16 RP0,0x0001 ; filesystem.c:326      LDI16 RP0,1
.org 0x5418
    BNE +4 ; filesystem.c:327      BNE +4
.org 0x541A
    LDI16 RP0,0x0000 ; filesystem.c:328      LDI16 RP0,0
.org 0x541E
    OR R0,R1 ; filesystem.c:329      OR R0,R1
.org 0x5420
    LDI16 RP0,0x0000 ; filesystem.c:330      LDI16 RP0,0
.org 0x5424
    BEQ +2 ; filesystem.c:331      BEQ +2
.org 0x5426
    INC16 RP0 ; filesystem.c:332      INC16 RP0
.org 0x5428
    JR +4 ; filesystem.c:333      JR L_44
.org 0x542A
    LDI16 RP0,0x0001 ; filesystem.c:335      LDI16 RP0,1
.org 0x542E
    OR R0,R1 ; filesystem.c:337      OR R0,R1
.org 0x5430
    BNE +39 ; filesystem.c:338      BNE L_41
.org 0x5432
    LDI16 RP0,0x01CA ; filesystem.c:340      LDI16 RP0,0x01CA
.org 0x5436
    PUSH16 RP0 ; filesystem.c:341      PUSH16 RP0
.org 0x5438
    CALL 0x5379 ; filesystem.c:342      CALL fn_word_16
.org 0x543B
    ADJSP +2 ; filesystem.c:343      ADJSP +2
.org 0x543D
    LDI16 RP1,0x0422 ; filesystem.c:344      LDI16 RP1,0x0422
.org 0x5441
    CMP16 RP0,RP1 ; filesystem.c:345      CMP16 RP0,RP1
.org 0x5443
    LDI16 RP0,0x0001 ; filesystem.c:346      LDI16 RP0,1
.org 0x5447
    BNE +4 ; filesystem.c:347      BNE +4
.org 0x5449
    LDI16 RP0,0x0000 ; filesystem.c:348      LDI16 RP0,0
.org 0x544D
    OR R0,R1 ; filesystem.c:349      OR R0,R1
.org 0x544F
    LDI16 RP0,0x0000 ; filesystem.c:350      LDI16 RP0,0
.org 0x5453
    BEQ +2 ; filesystem.c:351      BEQ +2
.org 0x5455
    INC16 RP0 ; filesystem.c:352      INC16 RP0
.org 0x5457
    JR +4 ; filesystem.c:353      JR L_42
.org 0x5459
    LDI16 RP0,0x0001 ; filesystem.c:355      LDI16 RP0,1
.org 0x545D
    OR R0,R1 ; filesystem.c:357      OR R0,R1
.org 0x545F
    BNE +39 ; filesystem.c:358      BNE L_39
.org 0x5461
    LDI16 RP0,0x01CC ; filesystem.c:360      LDI16 RP0,0x01CC
.org 0x5465
    PUSH16 RP0 ; filesystem.c:361      PUSH16 RP0
.org 0x5467
    CALL 0x5379 ; filesystem.c:362      CALL fn_word_16
.org 0x546A
    ADJSP +2 ; filesystem.c:363      ADJSP +2
.org 0x546C
    LDI16 RP1,0x0001 ; filesystem.c:364      LDI16 RP1,0x0001
.org 0x5470
    CMP16 RP0,RP1 ; filesystem.c:365      CMP16 RP0,RP1
.org 0x5472
    LDI16 RP0,0x0001 ; filesystem.c:366      LDI16 RP0,1
.org 0x5476
    BNE +4 ; filesystem.c:367      BNE +4
.org 0x5478
    LDI16 RP0,0x0000 ; filesystem.c:368      LDI16 RP0,0
.org 0x547C
    OR R0,R1 ; filesystem.c:369      OR R0,R1
.org 0x547E
    LDI16 RP0,0x0000 ; filesystem.c:370      LDI16 RP0,0
.org 0x5482
    BEQ +2 ; filesystem.c:371      BEQ +2
.org 0x5484
    INC16 RP0 ; filesystem.c:372      INC16 RP0
.org 0x5486
    JR +4 ; filesystem.c:373      JR L_40
.org 0x5488
    LDI16 RP0,0x0001 ; filesystem.c:375      LDI16 RP0,1
.org 0x548C
    OR R0,R1 ; filesystem.c:377      OR R0,R1
.org 0x548E
    BEQ +6 ; filesystem.c:378      BEQ L_37
.org 0x5490
    LDI16 RP0,0x7202 ; filesystem.c:380      LDI16 RP0,0x7202
.org 0x5494
    JR +55 ; filesystem.c:381      JR L_31
.org 0x5496
    LDI16 RP0,0x0040 ; filesystem.c:384      LDI16 RP0,0x0040
.org 0x549A
    PUSH16 RP0 ; filesystem.c:385      PUSH16 RP0
.org 0x549C
    LDI16 RP0,0x0000 ; filesystem.c:386      LDI16 RP0,0x0000
.org 0x54A0
    PUSH16 RP0 ; filesystem.c:387      PUSH16 RP0
.org 0x54A2
    LDI16 RP0,0x82D6 ; filesystem.c:388      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x54A6
    PUSH16 RP0 ; filesystem.c:389      PUSH16 RP0
.org 0x54A8
    CALL 0x4ECE ; filesystem.c:390      CALL c_66735F73645F72656164
.org 0x54AB
    ADJSP +6 ; filesystem.c:391      ADJSP +6
.org 0x54AD
    STXI16 [RP3+0],RP0 ; filesystem.c:392      STXI16 [RP3+0],RP0
.org 0x54B0
    LDXI16 RP0,[RP3+0] ; filesystem.c:393      LDXI16 RP0,[RP3+0]
.org 0x54B3
    OR R0,R1 ; filesystem.c:394      OR R0,R1
.org 0x54B5
    BEQ +5 ; filesystem.c:395      BEQ L_45
.org 0x54B7
    LDXI16 RP0,[RP3+0] ; filesystem.c:397      LDXI16 RP0,[RP3+0]
.org 0x54BA
    JR +17 ; filesystem.c:398      JR L_31
.org 0x54BC
    LDI16 RP0,0x82D6 ; filesystem.c:401      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x54C0
    PUSH16 RP0 ; filesystem.c:402      PUSH16 RP0
.org 0x54C2
    CALL 0x4F5B ; filesystem.c:403      CALL c_66735F6270625F636865636B
.org 0x54C5
    ADJSP +2 ; filesystem.c:404      ADJSP +2
.org 0x54C7
    JR +4 ; filesystem.c:405      JR L_31
.org 0x54C9
    LDI16 RP0,0x0000 ; filesystem.c:407      LDI16 RP0,0
.org 0x54CD
    LDI16 RP1,0x000C ; filesystem.c:409      LDI16 RP1,12
.org 0x54D1
    ADD16 RP3,RP1 ; filesystem.c:410      ADD16 RP3,RP1
.org 0x54D3
    RET ; filesystem.c:411      RET
.org 0x54D4
    LDI16 RP1,0x0012 ; filesystem.c:415      LDI16 RP1,18
.org 0x54D8
    SUB16 RP3,RP1 ; filesystem.c:416      SUB16 RP3,RP1
.org 0x54DA
    LDI16 RP1,0xA000 ; filesystem.c:417      LDI16 RP1,0xA000
.org 0x54DE
    CMP16 RP3,RP1 ; filesystem.c:418      CMP16 RP3,RP1
.org 0x54E0
    BHS +3 ; filesystem.c:419      BHS +3
.org 0x54E2
    JMP 0x591D ; filesystem.c:420      JMP __frame_fault
.org 0x54E5
    LDS16 RP0,[SP+4] ; filesystem.c:421      LDS16 RP0,[SP+4]
.org 0x54E8
    STXI16 [RP3+0],RP0 ; filesystem.c:422      STXI16 [RP3+0],RP0
.org 0x54EB
    LDS16 RP0,[SP+2] ; filesystem.c:423      LDS16 RP0,[SP+2]
.org 0x54EE
    STXI16 [RP3+2],RP0 ; filesystem.c:424      STXI16 [RP3+2],RP0
.org 0x54F1
    LDXI16 RP0,[RP3+0] ; filesystem.c:432      LDXI16 RP0,[RP3+0]
.org 0x54F4
    LDI16 RP1,0x0002 ; filesystem.c:433      LDI16 RP1,0x0002
.org 0x54F8
    CMP16 RP0,RP1 ; filesystem.c:434      CMP16 RP0,RP1
.org 0x54FA
    BLO +31 ; filesystem.c:435      BLO L_57
.org 0x54FC
    LDXI16 RP0,[RP3+0] ; filesystem.c:437      LDXI16 RP0,[RP3+0]
.org 0x54FF
    LDI16 RP1,0x1000 ; filesystem.c:438      LDI16 RP1,0x1000
.org 0x5503
    CMP16 RP0,RP1 ; filesystem.c:439      CMP16 RP0,RP1
.org 0x5505
    LDI16 RP0,0x0001 ; filesystem.c:440      LDI16 RP0,1
.org 0x5509
    BHS +4 ; filesystem.c:441      BHS +4
.org 0x550B
    LDI16 RP0,0x0000 ; filesystem.c:442      LDI16 RP0,0
.org 0x550F
    OR R0,R1 ; filesystem.c:443      OR R0,R1
.org 0x5511
    LDI16 RP0,0x0000 ; filesystem.c:444      LDI16 RP0,0
.org 0x5515
    BEQ +2 ; filesystem.c:445      BEQ +2
.org 0x5517
    INC16 RP0 ; filesystem.c:446      INC16 RP0
.org 0x5519
    JR +4 ; filesystem.c:447      JR L_58
.org 0x551B
    LDI16 RP0,0x0001 ; filesystem.c:449      LDI16 RP0,1
.org 0x551F
    OR R0,R1 ; filesystem.c:451      OR R0,R1
.org 0x5521
    BEQ +7 ; filesystem.c:452      BEQ L_55
.org 0x5523
    LDI16 RP0,0x7204 ; filesystem.c:454      LDI16 RP0,0x7204
.org 0x5527
    JMP 0x5667 ; filesystem.c:455      JMP L_47
.org 0x552A
    LDI16 RP0,0x0060 ; filesystem.c:458      LDI16 RP0,0x0060
.org 0x552E
    PUSH16 RP0 ; filesystem.c:459      PUSH16 RP0
.org 0x5530
    LDXI16 RP0,[RP3+0] ; filesystem.c:460      LDXI16 RP0,[RP3+0]
.org 0x5533
    SHR R1 ; filesystem.c:461      SHR R1
.org 0x5535
    RCR R0 ; filesystem.c:462      RCR R0
.org 0x5537
    SHR R1 ; filesystem.c:463      SHR R1
.org 0x5539
    RCR R0 ; filesystem.c:464      RCR R0
.org 0x553B
    SHR R1 ; filesystem.c:465      SHR R1
.org 0x553D
    RCR R0 ; filesystem.c:466      RCR R0
.org 0x553F
    SHR R1 ; filesystem.c:467      SHR R1
.org 0x5541
    RCR R0 ; filesystem.c:468      RCR R0
.org 0x5543
    SHR R1 ; filesystem.c:469      SHR R1
.org 0x5545
    RCR R0 ; filesystem.c:470      RCR R0
.org 0x5547
    SHR R1 ; filesystem.c:471      SHR R1
.org 0x5549
    RCR R0 ; filesystem.c:472      RCR R0
.org 0x554B
    SHR R1 ; filesystem.c:473      SHR R1
.org 0x554D
    RCR R0 ; filesystem.c:474      RCR R0
.org 0x554F
    MOV16 RP1,RP0 ; filesystem.c:475      MOV16 RP1,RP0
.org 0x5551
    POP16 RP0 ; filesystem.c:476      POP16 RP0
.org 0x5553
    ADD16 RP0,RP1 ; filesystem.c:477      ADD16 RP0,RP1
.org 0x5555
    STXI16 [RP3+12],RP0 ; filesystem.c:478      STXI16 [RP3+12],RP0
.org 0x5558
    LDXI16 RP0,[RP3+0] ; filesystem.c:479      LDXI16 RP0,[RP3+0]
.org 0x555B
    ANDI R0,0x7F ; filesystem.c:480      ANDI R0,127
.org 0x555E
    LDI R1,0x00 ; filesystem.c:481      LDI R1,0
.org 0x5561
    SHL R0 ; filesystem.c:482      SHL R0
.org 0x5563
    RCL R1 ; filesystem.c:483      RCL R1
.org 0x5565
    SHL R0 ; filesystem.c:484      SHL R0
.org 0x5567
    RCL R1 ; filesystem.c:485      RCL R1
.org 0x5569
    STXI16 [RP3+10],RP0 ; filesystem.c:486      STXI16 [RP3+10],RP0
.org 0x556C
    LDXI16 RP0,[RP3+12] ; filesystem.c:488      LDXI16 RP0,[RP3+12]
.org 0x556F
    PUSH16 RP0 ; filesystem.c:489      PUSH16 RP0
.org 0x5571
    LDI16 RP0,0x0000 ; filesystem.c:490      LDI16 RP0,0x0000
.org 0x5575
    PUSH16 RP0 ; filesystem.c:491      PUSH16 RP0
.org 0x5577
    LDI16 RP0,0x82D6 ; filesystem.c:492      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x557B
    PUSH16 RP0 ; filesystem.c:493      PUSH16 RP0
.org 0x557D
    CALL 0x4ECE ; filesystem.c:494      CALL c_66735F73645F72656164
.org 0x5580
    ADJSP +6 ; filesystem.c:495      ADJSP +6
.org 0x5582
    STXI16 [RP3+4],RP0 ; filesystem.c:496      STXI16 [RP3+4],RP0
.org 0x5585
    LDXI16 RP0,[RP3+4] ; filesystem.c:497      LDXI16 RP0,[RP3+4]
.org 0x5588
    OR R0,R1 ; filesystem.c:498      OR R0,R1
.org 0x558A
    BEQ +6 ; filesystem.c:499      BEQ L_59
.org 0x558C
    LDXI16 RP0,[RP3+4] ; filesystem.c:501      LDXI16 RP0,[RP3+4]
.org 0x558F
    JMP 0x5667 ; filesystem.c:502      JMP L_47
.org 0x5592
    LDXI16 RP0,[RP3+10] ; filesystem.c:505      LDXI16 RP0,[RP3+10]
.org 0x5595
    PUSH16 RP0 ; filesystem.c:506      PUSH16 RP0
.org 0x5597
    CALL 0x5379 ; filesystem.c:507      CALL fn_word_16
.org 0x559A
    ADJSP +2 ; filesystem.c:508      ADJSP +2
.org 0x559C
    STXI16 [RP3+6],RP0 ; filesystem.c:509      STXI16 [RP3+6],RP0
.org 0x559F
    LDXI16 RP0,[RP3+10] ; filesystem.c:510      LDXI16 RP0,[RP3+10]
.org 0x55A2
    INC16 RP0 ; filesystem.c:511      INC16 RP0
.org 0x55A4
    INC16 RP0 ; filesystem.c:512      INC16 RP0
.org 0x55A6
    PUSH16 RP0 ; filesystem.c:513      PUSH16 RP0
.org 0x55A8
    CALL 0x5379 ; filesystem.c:514      CALL fn_word_16
.org 0x55AB
    ADJSP +2 ; filesystem.c:515      ADJSP +2
.org 0x55AD
    ANDI R1,0x0F ; filesystem.c:516      ANDI R1,15
.org 0x55B0
    STXI16 [RP3+8],RP0 ; filesystem.c:517      STXI16 [RP3+8],RP0
.org 0x55B3
    LDXI16 RP0,[RP3+12] ; filesystem.c:519      LDXI16 RP0,[RP3+12]
.org 0x55B6
    LDI16 RP1,0x0201 ; filesystem.c:520      LDI16 RP1,0x0201
.org 0x55BA
    ADD16 RP0,RP1 ; filesystem.c:521      ADD16 RP0,RP1
.org 0x55BC
    PUSH16 RP0 ; filesystem.c:522      PUSH16 RP0
.org 0x55BE
    LDI16 RP0,0x0000 ; filesystem.c:523      LDI16 RP0,0x0000
.org 0x55C2
    PUSH16 RP0 ; filesystem.c:524      PUSH16 RP0
.org 0x55C4
    LDI16 RP0,0x82D6 ; filesystem.c:525      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x55C8
    PUSH16 RP0 ; filesystem.c:526      PUSH16 RP0
.org 0x55CA
    CALL 0x4ECE ; filesystem.c:527      CALL c_66735F73645F72656164
.org 0x55CD
    ADJSP +6 ; filesystem.c:528      ADJSP +6
.org 0x55CF
    STXI16 [RP3+4],RP0 ; filesystem.c:529      STXI16 [RP3+4],RP0
.org 0x55D2
    LDXI16 RP0,[RP3+4] ; filesystem.c:530      LDXI16 RP0,[RP3+4]
.org 0x55D5
    OR R0,R1 ; filesystem.c:531      OR R0,R1
.org 0x55D7
    BEQ +6 ; filesystem.c:532      BEQ L_61
.org 0x55D9
    LDXI16 RP0,[RP3+4] ; filesystem.c:534      LDXI16 RP0,[RP3+4]
.org 0x55DC
    JMP 0x5667 ; filesystem.c:535      JMP L_47
.org 0x55DF
    LDXI16 RP0,[RP3+2] ; filesystem.c:538      LDXI16 RP0,[RP3+2]
.org 0x55E2
    PUSH16 RP0 ; filesystem.c:539      PUSH16 RP0
.org 0x55E4
    LDXI16 RP0,[RP3+6] ; filesystem.c:540      LDXI16 RP0,[RP3+6]
.org 0x55E7
    PUSH16 RP0 ; filesystem.c:541      PUSH16 RP0
.org 0x55E9
    LDXI16 RP0,[RP3+8] ; filesystem.c:542      LDXI16 RP0,[RP3+8]
.org 0x55EC
    PUSH16 RP0 ; filesystem.c:543      PUSH16 RP0
.org 0x55EE
    LDXI16 RP0,[RP3+10] ; filesystem.c:544      LDXI16 RP0,[RP3+10]
.org 0x55F1
    PUSH16 RP0 ; filesystem.c:545      PUSH16 RP0
.org 0x55F3
    CALL 0x5379 ; filesystem.c:546      CALL fn_word_16
.org 0x55F6
    ADJSP +2 ; filesystem.c:547      ADJSP +2
.org 0x55F8
    PUSH16 RP0 ; filesystem.c:548      PUSH16 RP0
.org 0x55FA
    LDXI16 RP0,[RP3+10] ; filesystem.c:549      LDXI16 RP0,[RP3+10]
.org 0x55FD
    INC16 RP0 ; filesystem.c:550      INC16 RP0
.org 0x55FF
    INC16 RP0 ; filesystem.c:551      INC16 RP0
.org 0x5601
    PUSH16 RP0 ; filesystem.c:552      PUSH16 RP0
.org 0x5603
    CALL 0x5379 ; filesystem.c:553      CALL fn_word_16
.org 0x5606
    ADJSP +2 ; filesystem.c:554      ADJSP +2
.org 0x5608
    ANDI R1,0x0F ; filesystem.c:555      ANDI R1,15
.org 0x560B
    PUSH16 RP0 ; filesystem.c:556      PUSH16 RP0
.org 0x560D
    LDXI16 RP0,[RP3+0] ; filesystem.c:557      LDXI16 RP0,[RP3+0]
.org 0x5610
    PUSH16 RP0 ; filesystem.c:558      PUSH16 RP0
.org 0x5612
    CALL 0x5147 ; filesystem.c:559      CALL c_66735F6661745F6465636F6465
.org 0x5615
    ADJSP +10 ; filesystem.c:560      ADJSP +10
.org 0x5617
    POP16 RP1 ; filesystem.c:561      POP16 RP1
.org 0x5619
    STX16 [RP1],RP0 ; filesystem.c:562      STX16 [RP1],RP0
.org 0x561B
    LDXI16 RP0,[RP3+2] ; filesystem.c:564      LDXI16 RP0,[RP3+2]
.org 0x561E
    LDX16 RP0,[RP0] ; filesystem.c:565      LDX16 RP0,[RP0]
.org 0x5620
    OR R0,R1 ; filesystem.c:566      OR R0,R1
.org 0x5622
    LDI16 RP0,0x0000 ; filesystem.c:567      LDI16 RP0,0
.org 0x5626
    BNE +2 ; filesystem.c:568      BNE +2
.org 0x5628
    INC16 RP0 ; filesystem.c:569      INC16 RP0
.org 0x562A
    OR R0,R1 ; filesystem.c:570      OR R0,R1
.org 0x562C
    BNE +33 ; filesystem.c:571      BNE L_65
.org 0x562E
    LDXI16 RP0,[RP3+2] ; filesystem.c:573      LDXI16 RP0,[RP3+2]
.org 0x5631
    LDX16 RP0,[RP0] ; filesystem.c:574      LDX16 RP0,[RP0]
.org 0x5633
    LDI16 RP1,0x0002 ; filesystem.c:575      LDI16 RP1,0x0002
.org 0x5637
    CMP16 RP0,RP1 ; filesystem.c:576      CMP16 RP0,RP1
.org 0x5639
    LDI16 RP0,0x0001 ; filesystem.c:577      LDI16 RP0,1
.org 0x563D
    BEQ +4 ; filesystem.c:578      BEQ +4
.org 0x563F
    LDI16 RP0,0x0000 ; filesystem.c:579      LDI16 RP0,0
.org 0x5643
    OR R0,R1 ; filesystem.c:580      OR R0,R1
.org 0x5645
    LDI16 RP0,0x0000 ; filesystem.c:581      LDI16 RP0,0
.org 0x5649
    BEQ +2 ; filesystem.c:582      BEQ +2
.org 0x564B
    INC16 RP0 ; filesystem.c:583      INC16 RP0
.org 0x564D
    JR +4 ; filesystem.c:584      JR L_66
.org 0x564F
    LDI16 RP0,0x0001 ; filesystem.c:586      LDI16 RP0,1
.org 0x5653
    OR R0,R1 ; filesystem.c:588      OR R0,R1
.org 0x5655
    BEQ +6 ; filesystem.c:589      BEQ L_63
.org 0x5657
    LDI16 RP0,0x7204 ; filesystem.c:591      LDI16 RP0,0x7204
.org 0x565B
    JR +10 ; filesystem.c:592      JR L_47
.org 0x565D
    LDI16 RP0,0x0000 ; filesystem.c:595      LDI16 RP0,0x0000
.org 0x5661
    JR +4 ; filesystem.c:596      JR L_47
.org 0x5663
    LDI16 RP0,0x0000 ; filesystem.c:598      LDI16 RP0,0
.org 0x5667
    LDI16 RP1,0x0012 ; filesystem.c:600      LDI16 RP1,18
.org 0x566B
    ADD16 RP3,RP1 ; filesystem.c:601      ADD16 RP3,RP1
.org 0x566D
    RET ; filesystem.c:602      RET
.org 0x566E
    LDI16 RP1,0x000C ; filesystem.c:606      LDI16 RP1,12
.org 0x5672
    SUB16 RP3,RP1 ; filesystem.c:607      SUB16 RP3,RP1
.org 0x5674
    LDI16 RP1,0xA000 ; filesystem.c:608      LDI16 RP1,0xA000
.org 0x5678
    CMP16 RP3,RP1 ; filesystem.c:609      CMP16 RP3,RP1
.org 0x567A
    BHS +3 ; filesystem.c:610      BHS +3
.org 0x567C
    JMP 0x591D ; filesystem.c:611      JMP __frame_fault
.org 0x567F
    LDS16 RP0,[SP+2] ; filesystem.c:612      LDS16 RP0,[SP+2]
.org 0x5682
    STXI16 [RP3+0],RP0 ; filesystem.c:613      STXI16 [RP3+0],RP0
.org 0x5685
    LDI16 RP0,0x0002 ; filesystem.c:616      LDI16 RP0,0x0002
.org 0x5689
    STXI16 [RP3+2],RP0 ; filesystem.c:617      STXI16 [RP3+2],RP0
.org 0x568C
    LDI16 RP0,0x0000 ; filesystem.c:624      LDI16 RP0,0x0000
.org 0x5690
    STXI16 [RP3+4],RP0 ; filesystem.c:625      STXI16 [RP3+4],RP0
.org 0x5693
    JMP 0x578F ; filesystem.c:626      JMP L_79
.org 0x5696
    LDI16 RP0,0x0460 ; filesystem.c:629      LDI16 RP0,0x0460
.org 0x569A
    LDXI16 RP1,[RP3+2] ; filesystem.c:630      LDXI16 RP1,[RP3+2]
.org 0x569D
    ADD16 RP0,RP1 ; filesystem.c:631      ADD16 RP0,RP1
.org 0x569F
    PUSH16 RP0 ; filesystem.c:632      PUSH16 RP0
.org 0x56A1
    LDI16 RP0,0x0000 ; filesystem.c:633      LDI16 RP0,0x0000
.org 0x56A5
    PUSH16 RP0 ; filesystem.c:634      PUSH16 RP0
.org 0x56A7
    LDI16 RP0,0x82D6 ; filesystem.c:635      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x56AB
    PUSH16 RP0 ; filesystem.c:636      PUSH16 RP0
.org 0x56AD
    CALL 0x4ECE ; filesystem.c:637      CALL c_66735F73645F72656164
.org 0x56B0
    ADJSP +6 ; filesystem.c:638      ADJSP +6
.org 0x56B2
    STXI16 [RP3+6],RP0 ; filesystem.c:639      STXI16 [RP3+6],RP0
.org 0x56B5
    LDXI16 RP0,[RP3+6] ; filesystem.c:640      LDXI16 RP0,[RP3+6]
.org 0x56B8
    OR R0,R1 ; filesystem.c:641      OR R0,R1
.org 0x56BA
    BEQ +6 ; filesystem.c:642      BEQ L_81
.org 0x56BC
    LDXI16 RP0,[RP3+6] ; filesystem.c:644      LDXI16 RP0,[RP3+6]
.org 0x56BF
    JMP 0x57A7 ; filesystem.c:645      JMP L_67
.org 0x56C2
    LDI16 RP0,0x82D6 ; filesystem.c:648      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x56C6
    PUSH16 RP0 ; filesystem.c:649      PUSH16 RP0
.org 0x56C8
    LDXI16 RP0,[RP3+0] ; filesystem.c:650      LDXI16 RP0,[RP3+0]
.org 0x56CB
    PUSH16 RP0 ; filesystem.c:651      PUSH16 RP0
.org 0x56CD
    CALL 0x50E1 ; filesystem.c:652      CALL c_66735F6469725F7363616E
.org 0x56D0
    ADJSP +4 ; filesystem.c:653      ADJSP +4
.org 0x56D2
    STXI16 [RP3+8],RP0 ; filesystem.c:654      STXI16 [RP3+8],RP0
.org 0x56D5
    LDXI16 RP0,[RP3+8] ; filesystem.c:656      LDXI16 RP0,[RP3+8]
.org 0x56D8
    LDI16 RP1,0xFFFF ; filesystem.c:657      LDI16 RP1,0xFFFF
.org 0x56DC
    CMP16 RP0,RP1 ; filesystem.c:658      CMP16 RP0,RP1
.org 0x56DE
    BNE +7 ; filesystem.c:659      BNE L_83
.org 0x56E0
    LDI16 RP0,0x7203 ; filesystem.c:661      LDI16 RP0,0x7203
.org 0x56E4
    JMP 0x57A7 ; filesystem.c:662      JMP L_67
.org 0x56E7
    LDXI16 RP0,[RP3+8] ; filesystem.c:665      LDXI16 RP0,[RP3+8]
.org 0x56EA
    LDI16 RP1,0xFFFE ; filesystem.c:666      LDI16 RP1,0xFFFE
.org 0x56EE
    CMP16 RP0,RP1 ; filesystem.c:667      CMP16 RP0,RP1
.org 0x56F0
    BEQ +93 ; filesystem.c:668      BEQ L_85
.org 0x56F2
    LDXI16 RP0,[RP3+8] ; filesystem.c:671      LDXI16 RP0,[RP3+8]
.org 0x56F5
    LDI16 RP1,0x0014 ; filesystem.c:672      LDI16 RP1,0x0014
.org 0x56F9
    ADD16 RP0,RP1 ; filesystem.c:673      ADD16 RP0,RP1
.org 0x56FB
    PUSH16 RP0 ; filesystem.c:674      PUSH16 RP0
.org 0x56FD
    CALL 0x5379 ; filesystem.c:675      CALL fn_word_16
.org 0x5700
    ADJSP +2 ; filesystem.c:676      ADJSP +2
.org 0x5702
    OR R0,R1 ; filesystem.c:677      OR R0,R1
.org 0x5704
    BEQ +7 ; filesystem.c:678      BEQ L_88
.org 0x5706
    LDI16 RP0,0x7204 ; filesystem.c:680      LDI16 RP0,0x7204
.org 0x570A
    JMP 0x57A7 ; filesystem.c:681      JMP L_67
.org 0x570D
    LDXI16 RP0,[RP3+8] ; filesystem.c:684      LDXI16 RP0,[RP3+8]
.org 0x5710
    LDI16 RP1,0x001A ; filesystem.c:685      LDI16 RP1,0x001A
.org 0x5714
    ADD16 RP0,RP1 ; filesystem.c:686      ADD16 RP0,RP1
.org 0x5716
    PUSH16 RP0 ; filesystem.c:687      PUSH16 RP0
.org 0x5718
    CALL 0x5379 ; filesystem.c:688      CALL fn_word_16
.org 0x571B
    ADJSP +2 ; filesystem.c:689      ADJSP +2
.org 0x571D
    ST16 [0x84DE],RP0 ; filesystem.c:690      ST16 [c_66735F666F756E645F636C7573746572+0],RP0
.org 0x5721
    LDXI16 RP0,[RP3+8] ; filesystem.c:691      LDXI16 RP0,[RP3+8]
.org 0x5724
    LDI16 RP1,0x001C ; filesystem.c:692      LDI16 RP1,0x001C
.org 0x5728
    ADD16 RP0,RP1 ; filesystem.c:693      ADD16 RP0,RP1
.org 0x572A
    PUSH16 RP0 ; filesystem.c:694      PUSH16 RP0
.org 0x572C
    CALL 0x5379 ; filesystem.c:695      CALL fn_word_16
.org 0x572F
    ADJSP +2 ; filesystem.c:696      ADJSP +2
.org 0x5731
    ST16 [0x84E0],RP0 ; filesystem.c:697      ST16 [c_66735F666F756E645F73697A655F6C6F+0],RP0
.org 0x5735
    LDXI16 RP0,[RP3+8] ; filesystem.c:698      LDXI16 RP0,[RP3+8]
.org 0x5738
    LDI16 RP1,0x001E ; filesystem.c:699      LDI16 RP1,0x001E
.org 0x573C
    ADD16 RP0,RP1 ; filesystem.c:700      ADD16 RP0,RP1
.org 0x573E
    PUSH16 RP0 ; filesystem.c:701      PUSH16 RP0
.org 0x5740
    CALL 0x5379 ; filesystem.c:702      CALL fn_word_16
.org 0x5743
    ADJSP +2 ; filesystem.c:703      ADJSP +2
.org 0x5745
    ST16 [0x84E2],RP0 ; filesystem.c:704      ST16 [c_66735F666F756E645F73697A655F6869+0],RP0
.org 0x5749
    LDI16 RP0,0x0000 ; filesystem.c:706      LDI16 RP0,0x0000
.org 0x574D
    JR +88 ; filesystem.c:707      JR L_67
.org 0x574F
    LDXI16 RP0,[RP3+2] ; filesystem.c:711      LDXI16 RP0,[RP3+2]
.org 0x5752
    PUSH16 RP0 ; filesystem.c:712      PUSH16 RP0
.org 0x5754
    LDI16 RP0,0x000A ; filesystem.c:713      LDI16 RP0,10
.org 0x5758
    ADD16 RP0,RP3 ; filesystem.c:714      ADD16 RP0,RP3
.org 0x575A
    PUSH16 RP0 ; filesystem.c:715      PUSH16 RP0
.org 0x575C
    CALL 0x54D4 ; filesystem.c:716      CALL fn_fat_next_18
.org 0x575F
    ADJSP +4 ; filesystem.c:717      ADJSP +4
.org 0x5761
    STXI16 [RP3+6],RP0 ; filesystem.c:718      STXI16 [RP3+6],RP0
.org 0x5764
    LDXI16 RP0,[RP3+6] ; filesystem.c:719      LDXI16 RP0,[RP3+6]
.org 0x5767
    OR R0,R1 ; filesystem.c:720      OR R0,R1
.org 0x5769
    BEQ +5 ; filesystem.c:721      BEQ L_90
.org 0x576B
    LDXI16 RP0,[RP3+6] ; filesystem.c:723      LDXI16 RP0,[RP3+6]
.org 0x576E
    JR +55 ; filesystem.c:724      JR L_67
.org 0x5770
    LDXI16 RP0,[RP3+10] ; filesystem.c:727      LDXI16 RP0,[RP3+10]
.org 0x5773
    LDI16 RP1,0xFFFF ; filesystem.c:728      LDI16 RP1,0xFFFF
.org 0x5777
    CMP16 RP0,RP1 ; filesystem.c:729      CMP16 RP0,RP1
.org 0x5779
    BNE +6 ; filesystem.c:730      BNE L_92
.org 0x577B
    LDI16 RP0,0x7203 ; filesystem.c:732      LDI16 RP0,0x7203
.org 0x577F
    JR +38 ; filesystem.c:733      JR L_67
.org 0x5781
    LDXI16 RP0,[RP3+10] ; filesystem.c:736      LDXI16 RP0,[RP3+10]
.org 0x5784
    STXI16 [RP3+2],RP0 ; filesystem.c:737      STXI16 [RP3+2],RP0
.org 0x5787
    LDXI16 RP0,[RP3+4] ; filesystem.c:741      LDXI16 RP0,[RP3+4]
.org 0x578A
    INC16 RP0 ; filesystem.c:742      INC16 RP0
.org 0x578C
    STXI16 [RP3+4],RP0 ; filesystem.c:743      STXI16 [RP3+4],RP0
.org 0x578F
    LDXI16 RP0,[RP3+4] ; filesystem.c:745      LDXI16 RP0,[RP3+4]
.org 0x5792
    LDI16 RP1,0x0008 ; filesystem.c:746      LDI16 RP1,0x0008
.org 0x5796
    CMP16 RP0,RP1 ; filesystem.c:747      CMP16 RP0,RP1
.org 0x5798
    BHS +3 ; filesystem.c:748      BHS +3
.org 0x579A
    JMP 0x5696 ; filesystem.c:749      JMP L_76
.org 0x579D
    LDI16 RP0,0x7205 ; filesystem.c:753      LDI16 RP0,0x7205
.org 0x57A1
    JR +4 ; filesystem.c:754      JR L_67
.org 0x57A3
    LDI16 RP0,0x0000 ; filesystem.c:756      LDI16 RP0,0
.org 0x57A7
    LDI16 RP1,0x000C ; filesystem.c:758      LDI16 RP1,12
.org 0x57AB
    ADD16 RP3,RP1 ; filesystem.c:759      ADD16 RP3,RP1
.org 0x57AD
    RET ; filesystem.c:760      RET
.org 0x57AE
    LDI16 RP1,0x000D ; filesystem.c:764      LDI16 RP1,13
.org 0x57B2
    SUB16 RP3,RP1 ; filesystem.c:765      SUB16 RP3,RP1
.org 0x57B4
    LDI16 RP1,0xA000 ; filesystem.c:766      LDI16 RP1,0xA000
.org 0x57B8
    CMP16 RP3,RP1 ; filesystem.c:767      CMP16 RP3,RP1
.org 0x57BA
    BHS +3 ; filesystem.c:768      BHS +3
.org 0x57BC
    JMP 0x591D ; filesystem.c:769      JMP __frame_fault
.org 0x57BF
    LDS16 RP0,[SP+2] ; filesystem.c:770      LDS16 RP0,[SP+2]
.org 0x57C2
    STXI [RP3+0],R0 ; filesystem.c:771      STXI [RP3+0],R0
.org 0x57C5
    LD16 RP0,[0x84DE] ; filesystem.c:774      LD16 RP0,[c_66735F666F756E645F636C7573746572]
.org 0x57C9
    STXI16 [RP3+1],RP0 ; filesystem.c:775      STXI16 [RP3+1],RP0
.org 0x57CC
    LDI16 RP0,0x10F0 ; filesystem.c:777      LDI16 RP0,0x10F0
.org 0x57D0
    STXI16 [RP3+3],RP0 ; filesystem.c:778      STXI16 [RP3+3],RP0
.org 0x57D3
    LDI16 RP0,0x0000 ; filesystem.c:785      LDI16 RP0,0x0000
.org 0x57D7
    ST16 [0x84D8],RP0 ; filesystem.c:786      ST16 [c_66735F726561645F6279746573+0],RP0
.org 0x57DB
    LDXI R0,[RP3+0] ; filesystem.c:788      LDXI R0,[RP3+0]
.org 0x57DE
    LDI R1,0x00 ; filesystem.c:789      LDI R1,0
.org 0x57E1
    LDI R1,0x00 ; filesystem.c:790      LDI R1,0
.org 0x57E4
    PUSH16 RP0 ; filesystem.c:791      PUSH16 RP0
.org 0x57E6
    CALL 0x5A54 ; filesystem.c:792      CALL c_61686D5F626567696E
.org 0x57E9
    ADJSP +2 ; filesystem.c:793      ADJSP +2
.org 0x57EB
    JMP 0x5903 ; filesystem.c:795      JMP L_107
.org 0x57EE
    LDXI16 RP0,[RP3+1] ; filesystem.c:798      LDXI16 RP0,[RP3+1]
.org 0x57F1
    LDI16 RP1,0x0003 ; filesystem.c:799      LDI16 RP1,0x0003
.org 0x57F5
    CMP16 RP0,RP1 ; filesystem.c:800      CMP16 RP0,RP1
.org 0x57F7
    BLO +31 ; filesystem.c:801      BLO L_111
.org 0x57F9
    LDXI16 RP0,[RP3+1] ; filesystem.c:803      LDXI16 RP0,[RP3+1]
.org 0x57FC
    LDI16 RP1,0x1000 ; filesystem.c:804      LDI16 RP1,0x1000
.org 0x5800
    CMP16 RP0,RP1 ; filesystem.c:805      CMP16 RP0,RP1
.org 0x5802
    LDI16 RP0,0x0001 ; filesystem.c:806      LDI16 RP0,1
.org 0x5806
    BHS +4 ; filesystem.c:807      BHS +4
.org 0x5808
    LDI16 RP0,0x0000 ; filesystem.c:808      LDI16 RP0,0
.org 0x580C
    OR R0,R1 ; filesystem.c:809      OR R0,R1
.org 0x580E
    LDI16 RP0,0x0000 ; filesystem.c:810      LDI16 RP0,0
.org 0x5812
    BEQ +2 ; filesystem.c:811      BEQ +2
.org 0x5814
    INC16 RP0 ; filesystem.c:812      INC16 RP0
.org 0x5816
    JR +4 ; filesystem.c:813      JR L_112
.org 0x5818
    LDI16 RP0,0x0001 ; filesystem.c:815      LDI16 RP0,1
.org 0x581C
    OR R0,R1 ; filesystem.c:817      OR R0,R1
.org 0x581E
    BEQ +7 ; filesystem.c:818      BEQ L_109
.org 0x5820
    LDI16 RP0,0x7204 ; filesystem.c:820      LDI16 RP0,0x7204
.org 0x5824
    JMP 0x5916 ; filesystem.c:821      JMP L_94
.org 0x5827
    LDXI16 RP0,[RP3+1] ; filesystem.c:824      LDXI16 RP0,[RP3+1]
.org 0x582A
    PUSH16 RP0 ; filesystem.c:825      PUSH16 RP0
.org 0x582C
    LDI16 RP0,0x0009 ; filesystem.c:826      LDI16 RP0,9
.org 0x5830
    ADD16 RP0,RP3 ; filesystem.c:827      ADD16 RP0,RP3
.org 0x5832
    PUSH16 RP0 ; filesystem.c:828      PUSH16 RP0
.org 0x5834
    CALL 0x54D4 ; filesystem.c:829      CALL fn_fat_next_18
.org 0x5837
    ADJSP +4 ; filesystem.c:830      ADJSP +4
.org 0x5839
    STXI16 [RP3+7],RP0 ; filesystem.c:831      STXI16 [RP3+7],RP0
.org 0x583C
    LDXI16 RP0,[RP3+7] ; filesystem.c:832      LDXI16 RP0,[RP3+7]
.org 0x583F
    OR R0,R1 ; filesystem.c:833      OR R0,R1
.org 0x5841
    BEQ +6 ; filesystem.c:834      BEQ L_113
.org 0x5843
    LDXI16 RP0,[RP3+7] ; filesystem.c:836      LDXI16 RP0,[RP3+7]
.org 0x5846
    JMP 0x5916 ; filesystem.c:837      JMP L_94
.org 0x5849
    LDXI16 RP0,[RP3+3] ; filesystem.c:840      LDXI16 RP0,[RP3+3]
.org 0x584C
    LDI16 RP1,0x0200 ; filesystem.c:841      LDI16 RP1,0x0200
.org 0x5850
    CMP16 RP0,RP1 ; filesystem.c:842      CMP16 RP0,RP1
.org 0x5852
    BLS +27 ; filesystem.c:843      BLS L_115
.org 0x5854
    LDXI16 RP0,[RP3+9] ; filesystem.c:845      LDXI16 RP0,[RP3+9]
.org 0x5857
    LDI16 RP1,0xFFFF ; filesystem.c:846      LDI16 RP1,0xFFFF
.org 0x585B
    CMP16 RP0,RP1 ; filesystem.c:847      CMP16 RP0,RP1
.org 0x585D
    BNE +7 ; filesystem.c:848      BNE L_118
.org 0x585F
    LDI16 RP0,0x7204 ; filesystem.c:850      LDI16 RP0,0x7204
.org 0x5863
    JMP 0x5916 ; filesystem.c:851      JMP L_94
.org 0x5866
    LDI16 RP0,0x0200 ; filesystem.c:853      LDI16 RP0,0x0200
.org 0x586A
    STXI16 [RP3+5],RP0 ; filesystem.c:854      STXI16 [RP3+5],RP0
.org 0x586D
    JR +24 ; filesystem.c:856      JR L_116
.org 0x586F
    LDXI16 RP0,[RP3+9] ; filesystem.c:859      LDXI16 RP0,[RP3+9]
.org 0x5872
    LDI16 RP1,0xFFFF ; filesystem.c:860      LDI16 RP1,0xFFFF
.org 0x5876
    CMP16 RP0,RP1 ; filesystem.c:861      CMP16 RP0,RP1
.org 0x5878
    BEQ +7 ; filesystem.c:862      BEQ L_121
.org 0x587A
    LDI16 RP0,0x7204 ; filesystem.c:864      LDI16 RP0,0x7204
.org 0x587E
    JMP 0x5916 ; filesystem.c:865      JMP L_94
.org 0x5881
    LDXI16 RP0,[RP3+3] ; filesystem.c:867      LDXI16 RP0,[RP3+3]
.org 0x5884
    STXI16 [RP3+5],RP0 ; filesystem.c:868      STXI16 [RP3+5],RP0
.org 0x5887
    LDI16 RP0,0x0460 ; filesystem.c:872      LDI16 RP0,0x0460
.org 0x588B
    LDXI16 RP1,[RP3+1] ; filesystem.c:873      LDXI16 RP1,[RP3+1]
.org 0x588E
    ADD16 RP0,RP1 ; filesystem.c:874      ADD16 RP0,RP1
.org 0x5890
    PUSH16 RP0 ; filesystem.c:875      PUSH16 RP0
.org 0x5892
    LDI16 RP0,0x0000 ; filesystem.c:876      LDI16 RP0,0x0000
.org 0x5896
    PUSH16 RP0 ; filesystem.c:877      PUSH16 RP0
.org 0x5898
    LDI16 RP0,0x82D6 ; filesystem.c:878      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x589C
    PUSH16 RP0 ; filesystem.c:879      PUSH16 RP0
.org 0x589E
    CALL 0x4ECE ; filesystem.c:880      CALL c_66735F73645F72656164
.org 0x58A1
    ADJSP +6 ; filesystem.c:881      ADJSP +6
.org 0x58A3
    STXI16 [RP3+7],RP0 ; filesystem.c:882      STXI16 [RP3+7],RP0
.org 0x58A6
    LDXI16 RP0,[RP3+7] ; filesystem.c:883      LDXI16 RP0,[RP3+7]
.org 0x58A9
    OR R0,R1 ; filesystem.c:884      OR R0,R1
.org 0x58AB
    BEQ +5 ; filesystem.c:885      BEQ L_123
.org 0x58AD
    LDXI16 RP0,[RP3+7] ; filesystem.c:887      LDXI16 RP0,[RP3+7]
.org 0x58B0
    JR +100 ; filesystem.c:888      JR L_94
.org 0x58B2
    LDI16 RP0,0x0000 ; filesystem.c:891      LDI16 RP0,0x0000
.org 0x58B6
    STXI16 [RP3+11],RP0 ; filesystem.c:892      STXI16 [RP3+11],RP0
.org 0x58B9
    JR +32 ; filesystem.c:893      JR L_129
.org 0x58BB
    LDI16 RP0,0x82D6 ; filesystem.c:895      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x58BF
    LDXI16 RP1,[RP3+11] ; filesystem.c:896      LDXI16 RP1,[RP3+11]
.org 0x58C2
    ADD16 RP0,RP1 ; filesystem.c:897      ADD16 RP0,RP1
.org 0x58C4
    LDX R0,[RP0] ; filesystem.c:898      LDX R0,[RP0]
.org 0x58C6
    LDI R1,0x00 ; filesystem.c:899      LDI R1,0
.org 0x58C9
    LDI R1,0x00 ; filesystem.c:900      LDI R1,0
.org 0x58CC
    PUSH16 RP0 ; filesystem.c:901      PUSH16 RP0
.org 0x58CE
    CALL 0x5B01 ; filesystem.c:902      CALL c_61686D5F66656564
.org 0x58D1
    ADJSP +2 ; filesystem.c:903      ADJSP +2
.org 0x58D3
    LDXI16 RP0,[RP3+11] ; filesystem.c:905      LDXI16 RP0,[RP3+11]
.org 0x58D6
    INC16 RP0 ; filesystem.c:906      INC16 RP0
.org 0x58D8
    STXI16 [RP3+11],RP0 ; filesystem.c:907      STXI16 [RP3+11],RP0
.org 0x58DB
    LDXI16 RP0,[RP3+11] ; filesystem.c:909      LDXI16 RP0,[RP3+11]
.org 0x58DE
    LDXI16 RP1,[RP3+5] ; filesystem.c:910      LDXI16 RP1,[RP3+5]
.org 0x58E1
    CMP16 RP0,RP1 ; filesystem.c:911      CMP16 RP0,RP1
.org 0x58E3
    BLO -42 ; filesystem.c:912      BLO L_126
.org 0x58E5
    LDXI16 RP0,[RP3+3] ; filesystem.c:917      LDXI16 RP0,[RP3+3]
.org 0x58E8
    LDXI16 RP1,[RP3+5] ; filesystem.c:918      LDXI16 RP1,[RP3+5]
.org 0x58EB
    SUB16 RP0,RP1 ; filesystem.c:919      SUB16 RP0,RP1
.org 0x58ED
    STXI16 [RP3+3],RP0 ; filesystem.c:920      STXI16 [RP3+3],RP0
.org 0x58F0
    LD16 RP0,[0x84D8] ; filesystem.c:921      LD16 RP0,[c_66735F726561645F6279746573]
.org 0x58F4
    LDXI16 RP1,[RP3+5] ; filesystem.c:922      LDXI16 RP1,[RP3+5]
.org 0x58F7
    ADD16 RP0,RP1 ; filesystem.c:923      ADD16 RP0,RP1
.org 0x58F9
    ST16 [0x84D8],RP0 ; filesystem.c:924      ST16 [c_66735F726561645F6279746573+0],RP0
.org 0x58FD
    LDXI16 RP0,[RP3+9] ; filesystem.c:925      LDXI16 RP0,[RP3+9]
.org 0x5900
    STXI16 [RP3+1],RP0 ; filesystem.c:926      STXI16 [RP3+1],RP0
.org 0x5903
    LDXI16 RP0,[RP3+3] ; filesystem.c:931      LDXI16 RP0,[RP3+3]
.org 0x5906
    OR R0,R1 ; filesystem.c:932      OR R0,R1
.org 0x5908
    BEQ +3 ; filesystem.c:933      BEQ +3
.org 0x590A
    JMP 0x57EE ; filesystem.c:934      JMP L_104
.org 0x590D
    CALL 0x5D00 ; filesystem.c:938      CALL c_61686D5F656E64
.org 0x5910
    JR +4 ; filesystem.c:939      JR L_94
.org 0x5912
    LDI16 RP0,0x0000 ; filesystem.c:941      LDI16 RP0,0
.org 0x5916
    LDI16 RP1,0x000D ; filesystem.c:943      LDI16 RP1,13
.org 0x591A
    ADD16 RP3,RP1 ; filesystem.c:944      ADD16 RP3,RP1
.org 0x591C
    RET ; filesystem.c:945      RET
.org 0x591D
    HALT ; filesystem.c:947      HALT
.org 0x591E
    JR -3 ; filesystem.c:948      JR __frame_fault
.org 0x5920
    RET ; project.c:38      RET
.org 0x5921
    LDI16 RP1,0x000A ; project.c:42      LDI16 RP1,10
.org 0x5925
    SUB16 RP3,RP1 ; project.c:43      SUB16 RP3,RP1
.org 0x5927
    LDI16 RP1,0xA000 ; project.c:44      LDI16 RP1,0xA000
.org 0x592B
    CMP16 RP3,RP1 ; project.c:45      CMP16 RP3,RP1
.org 0x592D
    BHS +3 ; project.c:46      BHS +3
.org 0x592F
    JMP 0x60F5 ; project.c:47      JMP __frame_fault
.org 0x5932
    LD R0,[0x8199] ; project.c:52      LD R0,[c_706C6179696E67]
.org 0x5936
    LDI R1,0x00 ; project.c:53      LDI R1,0
.org 0x5939
    OR R0,R1 ; project.c:54      OR R0,R1
.org 0x593B
    BEQ +7 ; project.c:55      BEQ L_6
.org 0x593D
    LDI16 RP0,0x0003 ; project.c:57      LDI16 RP0,0x0003
.org 0x5941
    JMP 0x59BB ; project.c:58      JMP L_1
.org 0x5944
    LDI16 RP0,0x0000 ; project.c:61      LDI16 RP0,0x0000
.org 0x5948
    ST16 [0x84E4],RP0 ; project.c:62      ST16 [g_export_sum_0+0],RP0
.org 0x594C
    LDI16 RP0,0x0010 ; project.c:64      LDI16 RP0,0x0010
.org 0x5950
    STXI16 [RP3+0],RP0 ; project.c:65      STXI16 [RP3+0],RP0
.org 0x5953
    JR +81 ; project.c:66      JR L_12
.org 0x5955
    LDXI16 RP0,[RP3+0] ; project.c:69      LDXI16 RP0,[RP3+0]
.org 0x5958
    PUSH16 RP0 ; project.c:70      PUSH16 RP0
.org 0x595A
    CALL 0x5ECF ; project.c:71      CALL fn_payload_24
.org 0x595D
    ADJSP +2 ; project.c:72      ADJSP +2
.org 0x595F
    LDI R1,0x00 ; project.c:73      LDI R1,0
.org 0x5962
    STXI [RP3+2],R0 ; project.c:74      STXI [RP3+2],R0
.org 0x5965
    LDXI16 RP0,[RP3+0] ; project.c:75      LDXI16 RP0,[RP3+0]
.org 0x5968
    PUSH16 RP0 ; project.c:76      PUSH16 RP0
.org 0x596A
    LDXI R0,[RP3+2] ; project.c:77      LDXI R0,[RP3+2]
.org 0x596D
    LDI R1,0x00 ; project.c:78      LDI R1,0
.org 0x5970
    LDI R1,0x00 ; project.c:79      LDI R1,0
.org 0x5973
    PUSH16 RP0 ; project.c:80      PUSH16 RP0
.org 0x5975
    CALL 0x5FA9 ; project.c:81      CALL fn_valid_25
.org 0x5978
    ADJSP +4 ; project.c:82      ADJSP +4
.org 0x597A
    OR R0,R1 ; project.c:83      OR R0,R1
.org 0x597C
    LDI16 RP0,0x0000 ; project.c:84      LDI16 RP0,0
.org 0x5980
    BNE +2 ; project.c:85      BNE +2
.org 0x5982
    INC16 RP0 ; project.c:86      INC16 RP0
.org 0x5984
    OR R0,R1 ; project.c:87      OR R0,R1
.org 0x5986
    BEQ +6 ; project.c:88      BEQ L_14
.org 0x5988
    LDI16 RP0,0x0001 ; project.c:90      LDI16 RP0,0x0001
.org 0x598C
    JR +45 ; project.c:91      JR L_1
.org 0x598E
    LD16 RP0,[0x84E4] ; project.c:94      LD16 RP0,[g_export_sum_0]
.org 0x5992
    LDXI R2,[RP3+2] ; project.c:95      LDXI R2,[RP3+2]
.org 0x5995
    LDI R3,0x00 ; project.c:96      LDI R3,0
.org 0x5998
    ADD16 RP0,RP1 ; project.c:97      ADD16 RP0,RP1
.org 0x599A
    ST16 [0x84E4],RP0 ; project.c:98      ST16 [g_export_sum_0+0],RP0
.org 0x599E
    LDXI16 RP0,[RP3+0] ; project.c:102      LDXI16 RP0,[RP3+0]
.org 0x59A1
    INC16 RP0 ; project.c:103      INC16 RP0
.org 0x59A3
    STXI16 [RP3+0],RP0 ; project.c:104      STXI16 [RP3+0],RP0
.org 0x59A6
    LDXI16 RP0,[RP3+0] ; project.c:106      LDXI16 RP0,[RP3+0]
.org 0x59A9
    LDI16 RP1,0x10F0 ; project.c:107      LDI16 RP1,0x10F0
.org 0x59AD
    CMP16 RP0,RP1 ; project.c:108      CMP16 RP0,RP1
.org 0x59AF
    BLO -92 ; project.c:109      BLO L_9
.org 0x59B1
    LDI16 RP0,0x0000 ; project.c:114      LDI16 RP0,0x0000
.org 0x59B5
    JR +4 ; project.c:115      JR L_1
.org 0x59B7
    LDI16 RP0,0x0000 ; project.c:117      LDI16 RP0,0
.org 0x59BB
    LDI16 RP1,0x000A ; project.c:119      LDI16 RP1,10
.org 0x59BF
    ADD16 RP3,RP1 ; project.c:120      ADD16 RP3,RP1
.org 0x59C1
    RET ; project.c:121      RET
.org 0x59C2
    LDI16 RP1,0x0008 ; project.c:125      LDI16 RP1,8
.org 0x59C6
    SUB16 RP3,RP1 ; project.c:126      SUB16 RP3,RP1
.org 0x59C8
    LDI16 RP1,0xA000 ; project.c:127      LDI16 RP1,0xA000
.org 0x59CC
    CMP16 RP3,RP1 ; project.c:128      CMP16 RP3,RP1
.org 0x59CE
    BHS +3 ; project.c:129      BHS +3
.org 0x59D0
    JMP 0x60F5 ; project.c:130      JMP __frame_fault
.org 0x59D3
    LDS16 RP0,[SP+2] ; project.c:131      LDS16 RP0,[SP+2]
.org 0x59D6
    STXI16 [RP3+0],RP0 ; project.c:132      STXI16 [RP3+0],RP0
.org 0x59D9
    LDXI16 RP0,[RP3+0] ; project.c:135      LDXI16 RP0,[RP3+0]
.org 0x59DC
    LDI16 RP1,0x10F0 ; project.c:136      LDI16 RP1,0x10F0
.org 0x59E0
    CMP16 RP0,RP1 ; project.c:137      CMP16 RP0,RP1
.org 0x59E2
    BLO +9 ; project.c:138      BLO L_19
.org 0x59E4
    LDI16 RP0,0x0000 ; project.c:140      LDI16 RP0,0x0000
.org 0x59E8
    LDI R1,0x00 ; project.c:141      LDI R1,0
.org 0x59EB
    JR +96 ; project.c:142      JR L_16
.org 0x59ED
    LDXI16 RP0,[RP3+0] ; project.c:145      LDXI16 RP0,[RP3+0]
.org 0x59F0
    LDI16 RP1,0x0008 ; project.c:146      LDI16 RP1,0x0008
.org 0x59F4
    CMP16 RP0,RP1 ; project.c:147      CMP16 RP0,RP1
.org 0x59F6
    BNE +12 ; project.c:148      BNE L_21
.org 0x59F8
    LD16 RP0,[0x84E4] ; project.c:150      LD16 RP0,[g_export_sum_0]
.org 0x59FC
    LDI R1,0x00 ; project.c:151      LDI R1,0
.org 0x59FF
    LDI R1,0x00 ; project.c:152      LDI R1,0
.org 0x5A02
    JR +73 ; project.c:153      JR L_16
.org 0x5A04
    LDXI16 RP0,[RP3+0] ; project.c:156      LDXI16 RP0,[RP3+0]
.org 0x5A07
    LDI16 RP1,0x0009 ; project.c:157      LDI16 RP1,0x0009
.org 0x5A0B
    CMP16 RP0,RP1 ; project.c:158      CMP16 RP0,RP1
.org 0x5A0D
    BNE +17 ; project.c:159      BNE L_23
.org 0x5A0F
    LD16 RP0,[0x84E4] ; project.c:161      LD16 RP0,[g_export_sum_0]
.org 0x5A13
    MOV R0,R1 ; project.c:162      MOV R0,R1
.org 0x5A15
    LDI R1,0x00 ; project.c:163      LDI R1,0
.org 0x5A18
    LDI R1,0x00 ; project.c:164      LDI R1,0
.org 0x5A1B
    LDI R1,0x00 ; project.c:165      LDI R1,0
.org 0x5A1E
    JR +45 ; project.c:166      JR L_16
.org 0x5A20
    LDXI16 RP0,[RP3+0] ; project.c:169      LDXI16 RP0,[RP3+0]
.org 0x5A23
    LDI16 RP1,0x0010 ; project.c:170      LDI16 RP1,0x0010
.org 0x5A27
    CMP16 RP0,RP1 ; project.c:171      CMP16 RP0,RP1
.org 0x5A29
    BHS +15 ; project.c:172      BHS L_25
.org 0x5A2B
    LDXI16 RP0,[RP3+0] ; project.c:174      LDXI16 RP0,[RP3+0]
.org 0x5A2E
    PUSH16 RP0 ; project.c:175      PUSH16 RP0
.org 0x5A30
    CALL 0x5E1A ; project.c:176      CALL fn_header_23
.org 0x5A33
    ADJSP +2 ; project.c:177      ADJSP +2
.org 0x5A35
    LDI R1,0x00 ; project.c:178      LDI R1,0
.org 0x5A38
    JR +19 ; project.c:179      JR L_16
.org 0x5A3A
    LDXI16 RP0,[RP3+0] ; project.c:182      LDXI16 RP0,[RP3+0]
.org 0x5A3D
    PUSH16 RP0 ; project.c:183      PUSH16 RP0
.org 0x5A3F
    CALL 0x5ECF ; project.c:184      CALL fn_payload_24
.org 0x5A42
    ADJSP +2 ; project.c:185      ADJSP +2
.org 0x5A44
    LDI R1,0x00 ; project.c:186      LDI R1,0
.org 0x5A47
    JR +4 ; project.c:187      JR L_16
.org 0x5A49
    LDI16 RP0,0x0000 ; project.c:189      LDI16 RP0,0
.org 0x5A4D
    LDI16 RP1,0x0008 ; project.c:191      LDI16 RP1,8
.org 0x5A51
    ADD16 RP3,RP1 ; project.c:192      ADD16 RP3,RP1
.org 0x5A53
    RET ; project.c:193      RET
.org 0x5A54
    LDI16 RP1,0x0008 ; project.c:197      LDI16 RP1,8
.org 0x5A58
    SUB16 RP3,RP1 ; project.c:198      SUB16 RP3,RP1
.org 0x5A5A
    LDI16 RP1,0xA000 ; project.c:199      LDI16 RP1,0xA000
.org 0x5A5E
    CMP16 RP3,RP1 ; project.c:200      CMP16 RP3,RP1
.org 0x5A60
    BHS +3 ; project.c:201      BHS +3
.org 0x5A62
    JMP 0x60F5 ; project.c:202      JMP __frame_fault
.org 0x5A65
    LDS16 RP0,[SP+2] ; project.c:203      LDS16 RP0,[SP+2]
.org 0x5A68
    STXI [RP3+0],R0 ; project.c:204      STXI [RP3+0],R0
.org 0x5A6B
    LDI16 RP0,0x0000 ; project.c:207      LDI16 RP0,0x0000
.org 0x5A6F
    ST16 [0x84E6],RP0 ; project.c:208      ST16 [g_pos_2+0],RP0
.org 0x5A73
    LDI16 RP0,0x0000 ; project.c:209      LDI16 RP0,0x0000
.org 0x5A77
    ST16 [0x84E8],RP0 ; project.c:210      ST16 [g_sum_4+0],RP0
.org 0x5A7B
    LDI16 RP0,0x0000 ; project.c:211      LDI16 RP0,0x0000
.org 0x5A7F
    ST16 [0x84EA],RP0 ; project.c:212      ST16 [g_expected_6+0],RP0
.org 0x5A83
    LDI16 RP0,0x0000 ; project.c:213      LDI16 RP0,0x0000
.org 0x5A87
    LDI R1,0x00 ; project.c:214      LDI R1,0
.org 0x5A8A
    ST [0x84EC],R0 ; project.c:215      ST [g_bad_8+0],R0
.org 0x5A8E
    LDI16 RP0,0x0000 ; project.c:216      LDI16 RP0,0x0000
.org 0x5A92
    LDI R1,0x00 ; project.c:217      LDI R1,0
.org 0x5A95
    ST [0x84ED],R0 ; project.c:218      ST [g_apply_mode_9+0],R0
.org 0x5A99
    LDXI R0,[RP3+0] ; project.c:220      LDXI R0,[RP3+0]
.org 0x5A9C
    LDI R1,0x00 ; project.c:221      LDI R1,0
.org 0x5A9F
    OR R0,R1 ; project.c:222      OR R0,R1
.org 0x5AA1
    BEQ +72 ; project.c:223      BEQ L_30
.org 0x5AA3
    LD R0,[0x84EE] ; project.c:225      LD R0,[g_verified_10]
.org 0x5AA7
    LDI R1,0x00 ; project.c:226      LDI R1,0
.org 0x5AAA
    OR R0,R1 ; project.c:227      OR R0,R1
.org 0x5AAC
    LDI16 RP0,0x0000 ; project.c:228      LDI16 RP0,0
.org 0x5AB0
    BNE +2 ; project.c:229      BNE +2
.org 0x5AB2
    INC16 RP0 ; project.c:230      INC16 RP0
.org 0x5AB4
    OR R0,R1 ; project.c:231      OR R0,R1
.org 0x5AB6
    BNE +19 ; project.c:232      BNE L_35
.org 0x5AB8
    LD R0,[0x8199] ; project.c:234      LD R0,[c_706C6179696E67]
.org 0x5ABC
    LDI R1,0x00 ; project.c:235      LDI R1,0
.org 0x5ABF
    OR R0,R1 ; project.c:236      OR R0,R1
.org 0x5AC1
    LDI16 RP0,0x0000 ; project.c:237      LDI16 RP0,0
.org 0x5AC5
    BEQ +2 ; project.c:238      BEQ +2
.org 0x5AC7
    INC16 RP0 ; project.c:239      INC16 RP0
.org 0x5AC9
    JR +4 ; project.c:240      JR L_36
.org 0x5ACB
    LDI16 RP0,0x0001 ; project.c:242      LDI16 RP0,1
.org 0x5ACF
    OR R0,R1 ; project.c:244      OR R0,R1
.org 0x5AD1
    BEQ +13 ; project.c:245      BEQ L_33
.org 0x5AD3
    LDI16 RP0,0x0001 ; project.c:247      LDI16 RP0,0x0001
.org 0x5AD7
    LDI R1,0x00 ; project.c:248      LDI R1,0
.org 0x5ADA
    ST [0x84EC],R0 ; project.c:249      ST [g_bad_8+0],R0
.org 0x5ADE
    JR +11 ; project.c:250      JR L_34
.org 0x5AE0
    LDI16 RP0,0x0001 ; project.c:252      LDI16 RP0,0x0001
.org 0x5AE4
    LDI R1,0x00 ; project.c:253      LDI R1,0
.org 0x5AE7
    ST [0x84ED],R0 ; project.c:254      ST [g_apply_mode_9+0],R0
.org 0x5AEB
    LDI16 RP0,0x0000 ; project.c:259      LDI16 RP0,0x0000
.org 0x5AEF
    LDI R1,0x00 ; project.c:260      LDI R1,0
.org 0x5AF2
    ST [0x84EE],R0 ; project.c:261      ST [g_verified_10+0],R0
.org 0x5AF6
    LDI16 RP0,0x0000 ; project.c:263      LDI16 RP0,0
.org 0x5AFA
    LDI16 RP1,0x0008 ; project.c:265      LDI16 RP1,8
.org 0x5AFE
    ADD16 RP3,RP1 ; project.c:266      ADD16 RP3,RP1
.org 0x5B00
    RET ; project.c:267      RET
.org 0x5B01
    LDI16 RP1,0x000A ; project.c:271      LDI16 RP1,10
.org 0x5B05
    SUB16 RP3,RP1 ; project.c:272      SUB16 RP3,RP1
.org 0x5B07
    LDI16 RP1,0xA000 ; project.c:273      LDI16 RP1,0xA000
.org 0x5B0B
    CMP16 RP3,RP1 ; project.c:274      CMP16 RP3,RP1
.org 0x5B0D
    BHS +3 ; project.c:275      BHS +3
.org 0x5B0F
    JMP 0x60F5 ; project.c:276      JMP __frame_fault
.org 0x5B12
    LDS16 RP0,[SP+2] ; project.c:277      LDS16 RP0,[SP+2]
.org 0x5B15
    STXI [RP3+0],R0 ; project.c:278      STXI [RP3+0],R0
.org 0x5B18
    LD16 RP0,[0x84E6] ; project.c:282      LD16 RP0,[g_pos_2]
.org 0x5B1C
    LDI16 RP1,0x10F0 ; project.c:283      LDI16 RP1,0x10F0
.org 0x5B20
    CMP16 RP0,RP1 ; project.c:284      CMP16 RP0,RP1
.org 0x5B22
    BLO +18 ; project.c:285      BLO L_41
.org 0x5B24
    LDI16 RP0,0x0001 ; project.c:287      LDI16 RP0,0x0001
.org 0x5B28
    LDI R1,0x00 ; project.c:288      LDI R1,0
.org 0x5B2B
    ST [0x84EC],R0 ; project.c:289      ST [g_bad_8+0],R0
.org 0x5B2F
    LDI16 RP0,0x0000 ; project.c:290      LDI16 RP0,0
.org 0x5B33
    JMP 0x5CF9 ; project.c:291      JMP L_37
.org 0x5B36
    LD16 RP0,[0x84E6] ; project.c:295      LD16 RP0,[g_pos_2]
.org 0x5B3A
    MOV16 RP2,RP0 ; project.c:296      MOV16 RP2,RP0
.org 0x5B3C
    INC16 RP0 ; project.c:297      INC16 RP0
.org 0x5B3E
    ST16 [0x84E6],RP0 ; project.c:298      ST16 [g_pos_2+0],RP0
.org 0x5B42
    MOV16 RP0,RP2 ; project.c:299      MOV16 RP0,RP2
.org 0x5B44
    STXI16 [RP3+1],RP0 ; project.c:300      STXI16 [RP3+1],RP0
.org 0x5B47
    LDXI16 RP0,[RP3+1] ; project.c:302      LDXI16 RP0,[RP3+1]
.org 0x5B4A
    LDI16 RP1,0x0008 ; project.c:303      LDI16 RP1,0x0008
.org 0x5B4E
    CMP16 RP0,RP1 ; project.c:304      CMP16 RP0,RP1
.org 0x5B50
    BNE +13 ; project.c:305      BNE L_44
.org 0x5B52
    LDXI R0,[RP3+0] ; project.c:307      LDXI R0,[RP3+0]
.org 0x5B55
    LDI R1,0x00 ; project.c:308      LDI R1,0
.org 0x5B58
    ST16 [0x84EA],RP0 ; project.c:309      ST16 [g_expected_6+0],RP0
.org 0x5B5C
    JMP 0x5CF5 ; project.c:310      JMP L_45
.org 0x5B5F
    LDXI16 RP0,[RP3+1] ; project.c:313      LDXI16 RP0,[RP3+1]
.org 0x5B62
    LDI16 RP1,0x0009 ; project.c:314      LDI16 RP1,0x0009
.org 0x5B66
    CMP16 RP0,RP1 ; project.c:315      CMP16 RP0,RP1
.org 0x5B68
    BNE +32 ; project.c:316      BNE L_46
.org 0x5B6A
    LD16 RP0,[0x84EA] ; project.c:318      LD16 RP0,[g_expected_6]
.org 0x5B6E
    PUSH16 RP0 ; project.c:319      PUSH16 RP0
.org 0x5B70
    LDXI R0,[RP3+0] ; project.c:320      LDXI R0,[RP3+0]
.org 0x5B73
    LDI R1,0x00 ; project.c:321      LDI R1,0
.org 0x5B76
    MOV R1,R0 ; project.c:322      MOV R1,R0
.org 0x5B78
    LDI R0,0x00 ; project.c:323      LDI R0,0
.org 0x5B7B
    MOV16 RP1,RP0 ; project.c:324      MOV16 RP1,RP0
.org 0x5B7D
    POP16 RP0 ; project.c:325      POP16 RP0
.org 0x5B7F
    OR R0,R2 ; project.c:326      OR R0,R2
.org 0x5B81
    OR R1,R3 ; project.c:327      OR R1,R3
.org 0x5B83
    ST16 [0x84EA],RP0 ; project.c:328      ST16 [g_expected_6+0],RP0
.org 0x5B87
    JMP 0x5CF5 ; project.c:329      JMP L_47
.org 0x5B8A
    LDXI16 RP0,[RP3+1] ; project.c:332      LDXI16 RP0,[RP3+1]
.org 0x5B8D
    LDI16 RP1,0x0010 ; project.c:333      LDI16 RP1,0x0010
.org 0x5B91
    CMP16 RP0,RP1 ; project.c:334      CMP16 RP0,RP1
.org 0x5B93
    BHS +40 ; project.c:335      BHS L_48
.org 0x5B95
    LDXI R0,[RP3+0] ; project.c:337      LDXI R0,[RP3+0]
.org 0x5B98
    LDI R1,0x00 ; project.c:338      LDI R1,0
.org 0x5B9B
    PUSH16 RP0 ; project.c:339      PUSH16 RP0
.org 0x5B9D
    LDXI16 RP0,[RP3+1] ; project.c:340      LDXI16 RP0,[RP3+1]
.org 0x5BA0
    PUSH16 RP0 ; project.c:341      PUSH16 RP0
.org 0x5BA2
    CALL 0x5E1A ; project.c:342      CALL fn_header_23
.org 0x5BA5
    ADJSP +2 ; project.c:343      ADJSP +2
.org 0x5BA7
    MOV16 RP1,RP0 ; project.c:344      MOV16 RP1,RP0
.org 0x5BA9
    POP16 RP0 ; project.c:345      POP16 RP0
.org 0x5BAB
    CMP16 RP0,RP1 ; project.c:346      CMP16 RP0,RP1
.org 0x5BAD
    BEQ +11 ; project.c:347      BEQ L_51
.org 0x5BAF
    LDI16 RP0,0x0001 ; project.c:349      LDI16 RP0,0x0001
.org 0x5BB3
    LDI R1,0x00 ; project.c:350      LDI R1,0
.org 0x5BB6
    ST [0x84EC],R0 ; project.c:351      ST [g_bad_8+0],R0
.org 0x5BBA
    JMP 0x5CF5 ; project.c:354      JMP L_49
.org 0x5BBD
    LD16 RP0,[0x84E8] ; project.c:357      LD16 RP0,[g_sum_4]
.org 0x5BC1
    LDXI R2,[RP3+0] ; project.c:358      LDXI R2,[RP3+0]
.org 0x5BC4
    LDI R3,0x00 ; project.c:359      LDI R3,0
.org 0x5BC7
    ADD16 RP0,RP1 ; project.c:360      ADD16 RP0,RP1
.org 0x5BC9
    ST16 [0x84E8],RP0 ; project.c:361      ST16 [g_sum_4+0],RP0
.org 0x5BCD
    LDXI16 RP0,[RP3+1] ; project.c:363      LDXI16 RP0,[RP3+1]
.org 0x5BD0
    PUSH16 RP0 ; project.c:364      PUSH16 RP0
.org 0x5BD2
    LDXI R0,[RP3+0] ; project.c:365      LDXI R0,[RP3+0]
.org 0x5BD5
    LDI R1,0x00 ; project.c:366      LDI R1,0
.org 0x5BD8
    LDI R1,0x00 ; project.c:367      LDI R1,0
.org 0x5BDB
    PUSH16 RP0 ; project.c:368      PUSH16 RP0
.org 0x5BDD
    CALL 0x5FA9 ; project.c:369      CALL fn_valid_25
.org 0x5BE0
    ADJSP +4 ; project.c:370      ADJSP +4
.org 0x5BE2
    OR R0,R1 ; project.c:371      OR R0,R1
.org 0x5BE4
    LDI16 RP0,0x0000 ; project.c:372      LDI16 RP0,0
.org 0x5BE8
    BNE +2 ; project.c:373      BNE +2
.org 0x5BEA
    INC16 RP0 ; project.c:374      INC16 RP0
.org 0x5BEC
    OR R0,R1 ; project.c:375      OR R0,R1
.org 0x5BEE
    BEQ +11 ; project.c:376      BEQ L_54
.org 0x5BF0
    LDI16 RP0,0x0001 ; project.c:378      LDI16 RP0,0x0001
.org 0x5BF4
    LDI R1,0x00 ; project.c:379      LDI R1,0
.org 0x5BF7
    ST [0x84EC],R0 ; project.c:380      ST [g_bad_8+0],R0
.org 0x5BFB
    LD R0,[0x84ED] ; project.c:383      LD R0,[g_apply_mode_9]
.org 0x5BFF
    LDI R1,0x00 ; project.c:384      LDI R1,0
.org 0x5C02
    OR R0,R1 ; project.c:385      OR R0,R1
.org 0x5C04
    BEQ +29 ; project.c:386      BEQ L_58
.org 0x5C06
    LD R0,[0x84EC] ; project.c:388      LD R0,[g_bad_8]
.org 0x5C0A
    LDI R1,0x00 ; project.c:389      LDI R1,0
.org 0x5C0D
    OR R0,R1 ; project.c:390      OR R0,R1
.org 0x5C0F
    LDI16 RP0,0x0000 ; project.c:391      LDI16 RP0,0
.org 0x5C13
    BNE +2 ; project.c:392      BNE +2
.org 0x5C15
    INC16 RP0 ; project.c:393      INC16 RP0
.org 0x5C17
    OR R0,R1 ; project.c:394      OR R0,R1
.org 0x5C19
    LDI16 RP0,0x0000 ; project.c:395      LDI16 RP0,0
.org 0x5C1D
    BEQ +2 ; project.c:396      BEQ +2
.org 0x5C1F
    INC16 RP0 ; project.c:397      INC16 RP0
.org 0x5C21
    JR +4 ; project.c:398      JR L_59
.org 0x5C23
    LDI16 RP0,0x0000 ; project.c:400      LDI16 RP0,0
.org 0x5C27
    OR R0,R1 ; project.c:402      OR R0,R1
.org 0x5C29
    BNE +3 ; project.c:403      BNE +3
.org 0x5C2B
    JMP 0x5CF5 ; project.c:404      JMP L_56
.org 0x5C2E
    LDXI16 RP0,[RP3+1] ; project.c:406      LDXI16 RP0,[RP3+1]
.org 0x5C31
    LDI16 RP1,0x0010 ; project.c:407      LDI16 RP1,0x0010
.org 0x5C35
    CMP16 RP0,RP1 ; project.c:408      CMP16 RP0,RP1
.org 0x5C37
    BNE +16 ; project.c:409      BNE L_61
.org 0x5C39
    LDXI R0,[RP3+0] ; project.c:411      LDXI R0,[RP3+0]
.org 0x5C3C
    LDI R1,0x00 ; project.c:412      LDI R1,0
.org 0x5C3F
    LDI R1,0x00 ; project.c:413      LDI R1,0
.org 0x5C42
    ST [0x8198],R0 ; project.c:414      ST [c_62706D+0],R0
.org 0x5C46
    JMP 0x5CF5 ; project.c:415      JMP L_62
.org 0x5C49
    LDXI16 RP0,[RP3+1] ; project.c:418      LDXI16 RP0,[RP3+1]
.org 0x5C4C
    LDI16 RP1,0x0011 ; project.c:419      LDI16 RP1,0x0011
.org 0x5C50
    CMP16 RP0,RP1 ; project.c:420      CMP16 RP0,RP1
.org 0x5C52
    BNE +16 ; project.c:421      BNE L_63
.org 0x5C54
    LDXI R0,[RP3+0] ; project.c:423      LDXI R0,[RP3+0]
.org 0x5C57
    LDI R1,0x00 ; project.c:424      LDI R1,0
.org 0x5C5A
    LDI R1,0x00 ; project.c:425      LDI R1,0
.org 0x5C5D
    ST [0x80F9],R0 ; project.c:426      ST [c_6F726465725F636F756E74+0],R0
.org 0x5C61
    JMP 0x5CF5 ; project.c:427      JMP L_64
.org 0x5C64
    LDXI16 RP0,[RP3+1] ; project.c:430      LDXI16 RP0,[RP3+1]
.org 0x5C67
    LDI16 RP1,0x1070 ; project.c:431      LDI16 RP1,0x1070
.org 0x5C6B
    CMP16 RP0,RP1 ; project.c:432      CMP16 RP0,RP1
.org 0x5C6D
    BLO +38 ; project.c:433      BLO L_65
.org 0x5C6F
    LDI16 RP0,0x8012 ; project.c:435      LDI16 RP0,c_696E737472756D656E7473
.org 0x5C73
    PUSH16 RP0 ; project.c:436      PUSH16 RP0
.org 0x5C75
    LDXI16 RP0,[RP3+1] ; project.c:437      LDXI16 RP0,[RP3+1]
.org 0x5C78
    LDI16 RP1,0x1070 ; project.c:438      LDI16 RP1,0x1070
.org 0x5C7C
    SUB16 RP0,RP1 ; project.c:439      SUB16 RP0,RP1
.org 0x5C7E
    MOV16 RP1,RP0 ; project.c:440      MOV16 RP1,RP0
.org 0x5C80
    POP16 RP0 ; project.c:441      POP16 RP0
.org 0x5C82
    ADD16 RP0,RP1 ; project.c:442      ADD16 RP0,RP1
.org 0x5C84
    PUSH16 RP0 ; project.c:443      PUSH16 RP0
.org 0x5C86
    LDXI R0,[RP3+0] ; project.c:444      LDXI R0,[RP3+0]
.org 0x5C89
    LDI R1,0x00 ; project.c:445      LDI R1,0
.org 0x5C8C
    LDI R1,0x00 ; project.c:446      LDI R1,0
.org 0x5C8F
    POP16 RP1 ; project.c:447      POP16 RP1
.org 0x5C91
    STX [RP1],R0 ; project.c:448      STX [RP1],R0
.org 0x5C93
    JR +96 ; project.c:449      JR L_66
.org 0x5C95
    LDXI16 RP0,[RP3+1] ; project.c:452      LDXI16 RP0,[RP3+1]
.org 0x5C98
    LDI16 RP1,0x1030 ; project.c:453      LDI16 RP1,0x1030
.org 0x5C9C
    CMP16 RP0,RP1 ; project.c:454      CMP16 RP0,RP1
.org 0x5C9E
    BLO +38 ; project.c:455      BLO L_67
.org 0x5CA0
    LDI16 RP0,0x80B9 ; project.c:457      LDI16 RP0,c_6F72646572
.org 0x5CA4
    PUSH16 RP0 ; project.c:458      PUSH16 RP0
.org 0x5CA6
    LDXI16 RP0,[RP3+1] ; project.c:459      LDXI16 RP0,[RP3+1]
.org 0x5CA9
    LDI16 RP1,0x1030 ; project.c:460      LDI16 RP1,0x1030
.org 0x5CAD
    SUB16 RP0,RP1 ; project.c:461      SUB16 RP0,RP1
.org 0x5CAF
    MOV16 RP1,RP0 ; project.c:462      MOV16 RP1,RP0
.org 0x5CB1
    POP16 RP0 ; project.c:463      POP16 RP0
.org 0x5CB3
    ADD16 RP0,RP1 ; project.c:464      ADD16 RP0,RP1
.org 0x5CB5
    PUSH16 RP0 ; project.c:465      PUSH16 RP0
.org 0x5CB7
    LDXI R0,[RP3+0] ; project.c:466      LDXI R0,[RP3+0]
.org 0x5CBA
    LDI R1,0x00 ; project.c:467      LDI R1,0
.org 0x5CBD
    LDI R1,0x00 ; project.c:468      LDI R1,0
.org 0x5CC0
    POP16 RP1 ; project.c:469      POP16 RP1
.org 0x5CC2
    STX [RP1],R0 ; project.c:470      STX [RP1],R0
.org 0x5CC4
    JR +47 ; project.c:471      JR L_68
.org 0x5CC6
    LDXI16 RP0,[RP3+1] ; project.c:474      LDXI16 RP0,[RP3+1]
.org 0x5CC9
    LDI16 RP1,0x0030 ; project.c:475      LDI16 RP1,0x0030
.org 0x5CCD
    CMP16 RP0,RP1 ; project.c:476      CMP16 RP0,RP1
.org 0x5CCF
    BLO +36 ; project.c:477      BLO L_69
.org 0x5CD1
    LDI16 RP0,0xE000 ; project.c:479      LDI16 RP0,0xE000
.org 0x5CD5
    PUSH16 RP0 ; project.c:480      PUSH16 RP0
.org 0x5CD7
    LDXI16 RP0,[RP3+1] ; project.c:481      LDXI16 RP0,[RP3+1]
.org 0x5CDA
    LDI16 RP1,0x0030 ; project.c:482      LDI16 RP1,0x0030
.org 0x5CDE
    SUB16 RP0,RP1 ; project.c:483      SUB16 RP0,RP1
.org 0x5CE0
    MOV16 RP1,RP0 ; project.c:484      MOV16 RP1,RP0
.org 0x5CE2
    POP16 RP0 ; project.c:485      POP16 RP0
.org 0x5CE4
    ADD16 RP0,RP1 ; project.c:486      ADD16 RP0,RP1
.org 0x5CE6
    PUSH16 RP0 ; project.c:487      PUSH16 RP0
.org 0x5CE8
    LDXI R0,[RP3+0] ; project.c:488      LDXI R0,[RP3+0]
.org 0x5CEB
    LDI R1,0x00 ; project.c:489      LDI R1,0
.org 0x5CEE
    LDI R1,0x00 ; project.c:490      LDI R1,0
.org 0x5CF1
    POP16 RP1 ; project.c:491      POP16 RP1
.org 0x5CF3
    STX [RP1],R0 ; project.c:492      STX [RP1],R0
.org 0x5CF5
    LDI16 RP0,0x0000 ; project.c:505      LDI16 RP0,0
.org 0x5CF9
    LDI16 RP1,0x000A ; project.c:507      LDI16 RP1,10
.org 0x5CFD
    ADD16 RP3,RP1 ; project.c:508      ADD16 RP3,RP1
.org 0x5CFF
    RET ; project.c:509      RET
.org 0x5D00
    LDI16 RP1,0x0008 ; project.c:513      LDI16 RP1,8
.org 0x5D04
    SUB16 RP3,RP1 ; project.c:514      SUB16 RP3,RP1
.org 0x5D06
    LDI16 RP1,0xA000 ; project.c:515      LDI16 RP1,0xA000
.org 0x5D0A
    CMP16 RP3,RP1 ; project.c:516      CMP16 RP3,RP1
.org 0x5D0C
    BHS +3 ; project.c:517      BHS +3
.org 0x5D0E
    JMP 0x60F5 ; project.c:518      JMP __frame_fault
.org 0x5D11
    LD R0,[0x84EC] ; project.c:522      LD R0,[g_bad_8]
.org 0x5D15
    LDI R1,0x00 ; project.c:523      LDI R1,0
.org 0x5D18
    OR R0,R1 ; project.c:524      OR R0,R1
.org 0x5D1A
    BNE +32 ; project.c:525      BNE L_77
.org 0x5D1C
    LD16 RP0,[0x84E6] ; project.c:527      LD16 RP0,[g_pos_2]
.org 0x5D20
    LDI16 RP1,0x10F0 ; project.c:528      LDI16 RP1,0x10F0
.org 0x5D24
    CMP16 RP0,RP1 ; project.c:529      CMP16 RP0,RP1
.org 0x5D26
    LDI16 RP0,0x0001 ; project.c:530      LDI16 RP0,1
.org 0x5D2A
    BNE +4 ; project.c:531      BNE +4
.org 0x5D2C
    LDI16 RP0,0x0000 ; project.c:532      LDI16 RP0,0
.org 0x5D30
    OR R0,R1 ; project.c:533      OR R0,R1
.org 0x5D32
    LDI16 RP0,0x0000 ; project.c:534      LDI16 RP0,0
.org 0x5D36
    BEQ +2 ; project.c:535      BEQ +2
.org 0x5D38
    INC16 RP0 ; project.c:536      INC16 RP0
.org 0x5D3A
    JR +4 ; project.c:537      JR L_78
.org 0x5D3C
    LDI16 RP0,0x0001 ; project.c:539      LDI16 RP0,1
.org 0x5D40
    OR R0,R1 ; project.c:541      OR R0,R1
.org 0x5D42
    BEQ +7 ; project.c:542      BEQ L_75
.org 0x5D44
    LDI16 RP0,0x0001 ; project.c:544      LDI16 RP0,0x0001
.org 0x5D48
    JMP 0x5E13 ; project.c:545      JMP L_71
.org 0x5D4B
    LD16 RP0,[0x84E8] ; project.c:548      LD16 RP0,[g_sum_4]
.org 0x5D4F
    LD16 RP1,[0x84EA] ; project.c:549      LD16 RP1,[g_expected_6]
.org 0x5D53
    CMP16 RP0,RP1 ; project.c:550      CMP16 RP0,RP1
.org 0x5D55
    BEQ +7 ; project.c:551      BEQ L_79
.org 0x5D57
    LDI16 RP0,0x0002 ; project.c:553      LDI16 RP0,0x0002
.org 0x5D5B
    JMP 0x5E13 ; project.c:554      JMP L_71
.org 0x5D5E
    LD R0,[0x84ED] ; project.c:557      LD R0,[g_apply_mode_9]
.org 0x5D62
    LDI R1,0x00 ; project.c:558      LDI R1,0
.org 0x5D65
    OR R0,R1 ; project.c:559      OR R0,R1
.org 0x5D67
    LDI16 RP0,0x0000 ; project.c:560      LDI16 RP0,0
.org 0x5D6B
    BNE +2 ; project.c:561      BNE +2
.org 0x5D6D
    INC16 RP0 ; project.c:562      INC16 RP0
.org 0x5D6F
    OR R0,R1 ; project.c:563      OR R0,R1
.org 0x5D71
    BEQ +14 ; project.c:564      BEQ L_81
.org 0x5D73
    LDI16 RP0,0x0001 ; project.c:566      LDI16 RP0,0x0001
.org 0x5D77
    LDI R1,0x00 ; project.c:567      LDI R1,0
.org 0x5D7A
    ST [0x84EE],R0 ; project.c:568      ST [g_verified_10+0],R0
.org 0x5D7E
    JMP 0x5E09 ; project.c:569      JMP L_82
.org 0x5D81
    CALL 0x3070 ; project.c:572      CALL c_73696C656E6365
.org 0x5D84
    LDI16 RP0,0x0000 ; project.c:573      LDI16 RP0,0x0000
.org 0x5D88
    LDI R1,0x00 ; project.c:574      LDI R1,0
.org 0x5D8B
    ST [0x8195],R0 ; project.c:575      ST [c_726F77+0],R0
.org 0x5D8F
    LDI16 RP0,0x0000 ; project.c:576      LDI16 RP0,0x0000
.org 0x5D93
    LDI R1,0x00 ; project.c:577      LDI R1,0
.org 0x5D96
    ST [0x8196],R0 ; project.c:578      ST [c_6368616E6E656C+0],R0
.org 0x5D9A
    LDI16 RP0,0x0000 ; project.c:579      LDI16 RP0,0x0000
.org 0x5D9E
    LDI R1,0x00 ; project.c:580      LDI R1,0
.org 0x5DA1
    ST [0x80FA],R0 ; project.c:581      ST [c_6F726465725F706F73+0],R0
.org 0x5DA5
    LDI16 RP0,0x0000 ; project.c:582      LDI16 RP0,0x0000
.org 0x5DA9
    LDI R1,0x00 ; project.c:583      LDI R1,0
.org 0x5DAC
    ST [0x80FB],R0 ; project.c:584      ST [c_656469745F7061747465726E+0],R0
.org 0x5DB0
    LDI16 RP0,0x0000 ; project.c:586      LDI16 RP0,0x0000
.org 0x5DB4
    LDI R1,0x00 ; project.c:587      LDI R1,0
.org 0x5DB7
    ST [0x80FC],R0 ; project.c:588      ST [c_706C61795F7061747465726E+0],R0
.org 0x5DBB
    LDI16 RP0,0x0000 ; project.c:589      LDI16 RP0,0x0000
.org 0x5DBF
    LDI R1,0x00 ; project.c:590      LDI R1,0
.org 0x5DC2
    ST [0x819A],R0 ; project.c:591      ST [c_706C6179726F77+0],R0
.org 0x5DC6
    LDI16 RP0,0x0000 ; project.c:592      LDI16 RP0,0x0000
.org 0x5DCA
    LDI R1,0x00 ; project.c:593      LDI R1,0
.org 0x5DCD
    ST [0x80FD],R0 ; project.c:594      ST [c_736F6E675F6D6F6465+0],R0
.org 0x5DD1
    LDI16 RP0,0x0000 ; project.c:596      LDI16 RP0,0x0000
.org 0x5DD5
    LDI R1,0x00 ; project.c:597      LDI R1,0
.org 0x5DD8
    STXI [RP3+0],R0 ; project.c:598      STXI [RP3+0],R0
.org 0x5DDB
    JR +30 ; project.c:599      JR L_88
.org 0x5DDD
    LDXI R0,[RP3+0] ; project.c:601      LDXI R0,[RP3+0]
.org 0x5DE0
    LDI R1,0x00 ; project.c:602      LDI R1,0
.org 0x5DE3
    LDI R1,0x00 ; project.c:603      LDI R1,0
.org 0x5DE6
    PUSH16 RP0 ; project.c:604      PUSH16 RP0
.org 0x5DE8
    CALL 0x11FD ; project.c:605      CALL c_696E737472756D656E745F6170706C79
.org 0x5DEB
    ADJSP +2 ; project.c:606      ADJSP +2
.org 0x5DED
    LDXI R0,[RP3+0] ; project.c:608      LDXI R0,[RP3+0]
.org 0x5DF0
    LDI R1,0x00 ; project.c:609      LDI R1,0
.org 0x5DF3
    INC16 RP0 ; project.c:610      INC16 RP0
.org 0x5DF5
    LDI R1,0x00 ; project.c:611      LDI R1,0
.org 0x5DF8
    STXI [RP3+0],R0 ; project.c:612      STXI [RP3+0],R0
.org 0x5DFB
    LDXI R0,[RP3+0] ; project.c:614      LDXI R0,[RP3+0]
.org 0x5DFE
    LDI R1,0x00 ; project.c:615      LDI R1,0
.org 0x5E01
    LDI16 RP1,0x0008 ; project.c:616      LDI16 RP1,0x0008
.org 0x5E05
    CMP16 RP0,RP1 ; project.c:617      CMP16 RP0,RP1
.org 0x5E07
    BLT -44 ; project.c:618      BLT L_85
.org 0x5E09
    LDI16 RP0,0x0000 ; project.c:625      LDI16 RP0,0x0000
.org 0x5E0D
    JR +4 ; project.c:626      JR L_71
.org 0x5E0F
    LDI16 RP0,0x0000 ; project.c:628      LDI16 RP0,0
.org 0x5E13
    LDI16 RP1,0x0008 ; project.c:630      LDI16 RP1,8
.org 0x5E17
    ADD16 RP3,RP1 ; project.c:631      ADD16 RP3,RP1
.org 0x5E19
    RET ; project.c:632      RET
.org 0x5E1A
    LDI16 RP1,0x0008 ; project.c:636      LDI16 RP1,8
.org 0x5E1E
    SUB16 RP3,RP1 ; project.c:637      SUB16 RP3,RP1
.org 0x5E20
    LDI16 RP1,0xA000 ; project.c:638      LDI16 RP1,0xA000
.org 0x5E24
    CMP16 RP3,RP1 ; project.c:639      CMP16 RP3,RP1
.org 0x5E26
    BHS +3 ; project.c:640      BHS +3
.org 0x5E28
    JMP 0x60F5 ; project.c:641      JMP __frame_fault
.org 0x5E2B
    LDS16 RP0,[SP+2] ; project.c:642      LDS16 RP0,[SP+2]
.org 0x5E2E
    STXI16 [RP3+0],RP0 ; project.c:643      STXI16 [RP3+0],RP0
.org 0x5E31
    LDXI16 RP0,[RP3+0] ; project.c:646      LDXI16 RP0,[RP3+0]
.org 0x5E34
    OR R0,R1 ; project.c:647      OR R0,R1
.org 0x5E36
    BNE +10 ; project.c:648      BNE L_92
.org 0x5E38
    LDI16 RP0,0x0041 ; project.c:650      LDI16 RP0,0x0041
.org 0x5E3C
    LDI R1,0x00 ; project.c:651      LDI R1,0
.org 0x5E3F
    JMP 0x5EC8 ; project.c:652      JMP L_89
.org 0x5E42
    LDXI16 RP0,[RP3+0] ; project.c:655      LDXI16 RP0,[RP3+0]
.org 0x5E45
    LDI16 RP1,0x0001 ; project.c:656      LDI16 RP1,0x0001
.org 0x5E49
    CMP16 RP0,RP1 ; project.c:657      CMP16 RP0,RP1
.org 0x5E4B
    BNE +10 ; project.c:658      BNE L_94
.org 0x5E4D
    LDI16 RP0,0x0048 ; project.c:660      LDI16 RP0,0x0048
.org 0x5E51
    LDI R1,0x00 ; project.c:661      LDI R1,0
.org 0x5E54
    JMP 0x5EC8 ; project.c:662      JMP L_89
.org 0x5E57
    LDXI16 RP0,[RP3+0] ; project.c:665      LDXI16 RP0,[RP3+0]
.org 0x5E5A
    LDI16 RP1,0x0002 ; project.c:666      LDI16 RP1,0x0002
.org 0x5E5E
    CMP16 RP0,RP1 ; project.c:667      CMP16 RP0,RP1
.org 0x5E60
    BNE +9 ; project.c:668      BNE L_96
.org 0x5E62
    LDI16 RP0,0x004D ; project.c:670      LDI16 RP0,0x004D
.org 0x5E66
    LDI R1,0x00 ; project.c:671      LDI R1,0
.org 0x5E69
    JR +93 ; project.c:672      JR L_89
.org 0x5E6B
    LDXI16 RP0,[RP3+0] ; project.c:675      LDXI16 RP0,[RP3+0]
.org 0x5E6E
    LDI16 RP1,0x0003 ; project.c:676      LDI16 RP1,0x0003
.org 0x5E72
    CMP16 RP0,RP1 ; project.c:677      CMP16 RP0,RP1
.org 0x5E74
    BNE +9 ; project.c:678      BNE L_98
.org 0x5E76
    LDI16 RP0,0x0031 ; project.c:680      LDI16 RP0,0x0031
.org 0x5E7A
    LDI R1,0x00 ; project.c:681      LDI R1,0
.org 0x5E7D
    JR +73 ; project.c:682      JR L_89
.org 0x5E7F
    LDXI16 RP0,[RP3+0] ; project.c:685      LDXI16 RP0,[RP3+0]
.org 0x5E82
    LDI16 RP1,0x0004 ; project.c:686      LDI16 RP1,0x0004
.org 0x5E86
    CMP16 RP0,RP1 ; project.c:687      CMP16 RP0,RP1
.org 0x5E88
    BNE +9 ; project.c:688      BNE L_100
.org 0x5E8A
    LDI16 RP0,0x0001 ; project.c:690      LDI16 RP0,0x0001
.org 0x5E8E
    LDI R1,0x00 ; project.c:691      LDI R1,0
.org 0x5E91
    JR +53 ; project.c:692      JR L_89
.org 0x5E93
    LDXI16 RP0,[RP3+0] ; project.c:695      LDXI16 RP0,[RP3+0]
.org 0x5E96
    LDI16 RP1,0x0006 ; project.c:696      LDI16 RP1,0x0006
.org 0x5E9A
    CMP16 RP0,RP1 ; project.c:697      CMP16 RP0,RP1
.org 0x5E9C
    BNE +9 ; project.c:698      BNE L_102
.org 0x5E9E
    LDI16 RP0,0x00F0 ; project.c:700      LDI16 RP0,0x00F0
.org 0x5EA2
    LDI R1,0x00 ; project.c:701      LDI R1,0
.org 0x5EA5
    JR +33 ; project.c:702      JR L_89
.org 0x5EA7
    LDXI16 RP0,[RP3+0] ; project.c:705      LDXI16 RP0,[RP3+0]
.org 0x5EAA
    LDI16 RP1,0x0007 ; project.c:706      LDI16 RP1,0x0007
.org 0x5EAE
    CMP16 RP0,RP1 ; project.c:707      CMP16 RP0,RP1
.org 0x5EB0
    BNE +9 ; project.c:708      BNE L_104
.org 0x5EB2
    LDI16 RP0,0x0010 ; project.c:710      LDI16 RP0,0x0010
.org 0x5EB6
    LDI R1,0x00 ; project.c:711      LDI R1,0
.org 0x5EB9
    JR +13 ; project.c:712      JR L_89
.org 0x5EBB
    LDI16 RP0,0x0000 ; project.c:715      LDI16 RP0,0x0000
.org 0x5EBF
    LDI R1,0x00 ; project.c:716      LDI R1,0
.org 0x5EC2
    JR +4 ; project.c:717      JR L_89
.org 0x5EC4
    LDI16 RP0,0x0000 ; project.c:719      LDI16 RP0,0
.org 0x5EC8
    LDI16 RP1,0x0008 ; project.c:721      LDI16 RP1,8
.org 0x5ECC
    ADD16 RP3,RP1 ; project.c:722      ADD16 RP3,RP1
.org 0x5ECE
    RET ; project.c:723      RET
.org 0x5ECF
    LDI16 RP1,0x0008 ; project.c:727      LDI16 RP1,8
.org 0x5ED3
    SUB16 RP3,RP1 ; project.c:728      SUB16 RP3,RP1
.org 0x5ED5
    LDI16 RP1,0xA000 ; project.c:729      LDI16 RP1,0xA000
.org 0x5ED9
    CMP16 RP3,RP1 ; project.c:730      CMP16 RP3,RP1
.org 0x5EDB
    BHS +3 ; project.c:731      BHS +3
.org 0x5EDD
    JMP 0x60F5 ; project.c:732      JMP __frame_fault
.org 0x5EE0
    LDS16 RP0,[SP+2] ; project.c:733      LDS16 RP0,[SP+2]
.org 0x5EE3
    STXI16 [RP3+0],RP0 ; project.c:734      STXI16 [RP3+0],RP0
.org 0x5EE6
    LDXI16 RP0,[RP3+0] ; project.c:737      LDXI16 RP0,[RP3+0]
.org 0x5EE9
    LDI16 RP1,0x0010 ; project.c:738      LDI16 RP1,0x0010
.org 0x5EED
    CMP16 RP0,RP1 ; project.c:739      CMP16 RP0,RP1
.org 0x5EEF
    BNE +13 ; project.c:740      BNE L_109
.org 0x5EF1
    LD R0,[0x8198] ; project.c:742      LD R0,[c_62706D]
.org 0x5EF5
    LDI R1,0x00 ; project.c:743      LDI R1,0
.org 0x5EF8
    LDI R1,0x00 ; project.c:744      LDI R1,0
.org 0x5EFB
    JMP 0x5FA2 ; project.c:745      JMP L_106
.org 0x5EFE
    LDXI16 RP0,[RP3+0] ; project.c:748      LDXI16 RP0,[RP3+0]
.org 0x5F01
    LDI16 RP1,0x0011 ; project.c:749      LDI16 RP1,0x0011
.org 0x5F05
    CMP16 RP0,RP1 ; project.c:750      CMP16 RP0,RP1
.org 0x5F07
    BNE +13 ; project.c:751      BNE L_111
.org 0x5F09
    LD R0,[0x80F9] ; project.c:753      LD R0,[c_6F726465725F636F756E74]
.org 0x5F0D
    LDI R1,0x00 ; project.c:754      LDI R1,0
.org 0x5F10
    LDI R1,0x00 ; project.c:755      LDI R1,0
.org 0x5F13
    JMP 0x5FA2 ; project.c:756      JMP L_106
.org 0x5F16
    LDXI16 RP0,[RP3+0] ; project.c:759      LDXI16 RP0,[RP3+0]
.org 0x5F19
    LDI16 RP1,0x0030 ; project.c:760      LDI16 RP1,0x0030
.org 0x5F1D
    CMP16 RP0,RP1 ; project.c:761      CMP16 RP0,RP1
.org 0x5F1F
    BHS +10 ; project.c:762      BHS L_113
.org 0x5F21
    LDI16 RP0,0x0000 ; project.c:764      LDI16 RP0,0x0000
.org 0x5F25
    LDI R1,0x00 ; project.c:765      LDI R1,0
.org 0x5F28
    JMP 0x5FA2 ; project.c:766      JMP L_106
.org 0x5F2B
    LDXI16 RP0,[RP3+0] ; project.c:769      LDXI16 RP0,[RP3+0]
.org 0x5F2E
    LDI16 RP1,0x1030 ; project.c:770      LDI16 RP1,0x1030
.org 0x5F32
    CMP16 RP0,RP1 ; project.c:771      CMP16 RP0,RP1
.org 0x5F34
    BHS +31 ; project.c:772      BHS L_115
.org 0x5F36
    LDI16 RP0,0xE000 ; project.c:774      LDI16 RP0,0xE000
.org 0x5F3A
    PUSH16 RP0 ; project.c:775      PUSH16 RP0
.org 0x5F3C
    LDXI16 RP0,[RP3+0] ; project.c:776      LDXI16 RP0,[RP3+0]
.org 0x5F3F
    LDI16 RP1,0x0030 ; project.c:777      LDI16 RP1,0x0030
.org 0x5F43
    SUB16 RP0,RP1 ; project.c:778      SUB16 RP0,RP1
.org 0x5F45
    MOV16 RP1,RP0 ; project.c:779      MOV16 RP1,RP0
.org 0x5F47
    POP16 RP0 ; project.c:780      POP16 RP0
.org 0x5F49
    ADD16 RP0,RP1 ; project.c:781      ADD16 RP0,RP1
.org 0x5F4B
    LDX R0,[RP0] ; project.c:782      LDX R0,[RP0]
.org 0x5F4D
    LDI R1,0x00 ; project.c:783      LDI R1,0
.org 0x5F50
    LDI R1,0x00 ; project.c:784      LDI R1,0
.org 0x5F53
    JR +77 ; project.c:785      JR L_106
.org 0x5F55
    LDXI16 RP0,[RP3+0] ; project.c:788      LDXI16 RP0,[RP3+0]
.org 0x5F58
    LDI16 RP1,0x1070 ; project.c:789      LDI16 RP1,0x1070
.org 0x5F5C
    CMP16 RP0,RP1 ; project.c:790      CMP16 RP0,RP1
.org 0x5F5E
    BHS +31 ; project.c:791      BHS L_117
.org 0x5F60
    LDI16 RP0,0x80B9 ; project.c:793      LDI16 RP0,c_6F72646572
.org 0x5F64
    PUSH16 RP0 ; project.c:794      PUSH16 RP0
.org 0x5F66
    LDXI16 RP0,[RP3+0] ; project.c:795      LDXI16 RP0,[RP3+0]
.org 0x5F69
    LDI16 RP1,0x1030 ; project.c:796      LDI16 RP1,0x1030
.org 0x5F6D
    SUB16 RP0,RP1 ; project.c:797      SUB16 RP0,RP1
.org 0x5F6F
    MOV16 RP1,RP0 ; project.c:798      MOV16 RP1,RP0
.org 0x5F71
    POP16 RP0 ; project.c:799      POP16 RP0
.org 0x5F73
    ADD16 RP0,RP1 ; project.c:800      ADD16 RP0,RP1
.org 0x5F75
    LDX R0,[RP0] ; project.c:801      LDX R0,[RP0]
.org 0x5F77
    LDI R1,0x00 ; project.c:802      LDI R1,0
.org 0x5F7A
    LDI R1,0x00 ; project.c:803      LDI R1,0
.org 0x5F7D
    JR +35 ; project.c:804      JR L_106
.org 0x5F7F
    LDI16 RP0,0x8012 ; project.c:807      LDI16 RP0,c_696E737472756D656E7473
.org 0x5F83
    PUSH16 RP0 ; project.c:808      PUSH16 RP0
.org 0x5F85
    LDXI16 RP0,[RP3+0] ; project.c:809      LDXI16 RP0,[RP3+0]
.org 0x5F88
    LDI16 RP1,0x1070 ; project.c:810      LDI16 RP1,0x1070
.org 0x5F8C
    SUB16 RP0,RP1 ; project.c:811      SUB16 RP0,RP1
.org 0x5F8E
    MOV16 RP1,RP0 ; project.c:812      MOV16 RP1,RP0
.org 0x5F90
    POP16 RP0 ; project.c:813      POP16 RP0
.org 0x5F92
    ADD16 RP0,RP1 ; project.c:814      ADD16 RP0,RP1
.org 0x5F94
    LDX R0,[RP0] ; project.c:815      LDX R0,[RP0]
.org 0x5F96
    LDI R1,0x00 ; project.c:816      LDI R1,0
.org 0x5F99
    LDI R1,0x00 ; project.c:817      LDI R1,0
.org 0x5F9C
    JR +4 ; project.c:818      JR L_106
.org 0x5F9E
    LDI16 RP0,0x0000 ; project.c:820      LDI16 RP0,0
.org 0x5FA2
    LDI16 RP1,0x0008 ; project.c:822      LDI16 RP1,8
.org 0x5FA6
    ADD16 RP3,RP1 ; project.c:823      ADD16 RP3,RP1
.org 0x5FA8
    RET ; project.c:824      RET
.org 0x5FA9
    LDI16 RP1,0x0008 ; project.c:828      LDI16 RP1,8
.org 0x5FAD
    SUB16 RP3,RP1 ; project.c:829      SUB16 RP3,RP1
.org 0x5FAF
    LDI16 RP1,0xA000 ; project.c:830      LDI16 RP1,0xA000
.org 0x5FB3
    CMP16 RP3,RP1 ; project.c:831      CMP16 RP3,RP1
.org 0x5FB5
    BHS +3 ; project.c:832      BHS +3
.org 0x5FB7
    JMP 0x60F5 ; project.c:833      JMP __frame_fault
.org 0x5FBA
    LDS16 RP0,[SP+4] ; project.c:834      LDS16 RP0,[SP+4]
.org 0x5FBD
    STXI16 [RP3+0],RP0 ; project.c:835      STXI16 [RP3+0],RP0
.org 0x5FC0
    LDS16 RP0,[SP+2] ; project.c:836      LDS16 RP0,[SP+2]
.org 0x5FC3
    STXI [RP3+2],R0 ; project.c:837      STXI [RP3+2],R0
.org 0x5FC6
    LDXI16 RP0,[RP3+0] ; project.c:840      LDXI16 RP0,[RP3+0]
.org 0x5FC9
    LDI16 RP1,0x0010 ; project.c:841      LDI16 RP1,0x0010
.org 0x5FCD
    CMP16 RP0,RP1 ; project.c:842      CMP16 RP0,RP1
.org 0x5FCF
    BNE +58 ; project.c:843      BNE L_122
.org 0x5FD1
    LDXI R0,[RP3+2] ; project.c:845      LDXI R0,[RP3+2]
.org 0x5FD4
    LDI R1,0x00 ; project.c:846      LDI R1,0
.org 0x5FD7
    LDI16 RP1,0x0028 ; project.c:847      LDI16 RP1,0x0028
.org 0x5FDB
    CMP16 RP0,RP1 ; project.c:848      CMP16 RP0,RP1
.org 0x5FDD
    BLT +34 ; project.c:849      BLT L_124
.org 0x5FDF
    LDXI R0,[RP3+2] ; project.c:851      LDXI R0,[RP3+2]
.org 0x5FE2
    LDI R1,0x00 ; project.c:852      LDI R1,0
.org 0x5FE5
    LDI16 RP1,0x00F0 ; project.c:853      LDI16 RP1,0x00F0
.org 0x5FE9
    CMP16 RP0,RP1 ; project.c:854      CMP16 RP0,RP1
.org 0x5FEB
    LDI16 RP0,0x0001 ; project.c:855      LDI16 RP0,1
.org 0x5FEF
    BLE +4 ; project.c:856      BLE +4
.org 0x5FF1
    LDI16 RP0,0x0000 ; project.c:857      LDI16 RP0,0
.org 0x5FF5
    OR R0,R1 ; project.c:858      OR R0,R1
.org 0x5FF7
    LDI16 RP0,0x0000 ; project.c:859      LDI16 RP0,0
.org 0x5FFB
    BEQ +2 ; project.c:860      BEQ +2
.org 0x5FFD
    INC16 RP0 ; project.c:861      INC16 RP0
.org 0x5FFF
    JR +4 ; project.c:862      JR L_125
.org 0x6001
    LDI16 RP0,0x0000 ; project.c:864      LDI16 RP0,0
.org 0x6005
    LDI R1,0x00 ; project.c:866      LDI R1,0
.org 0x6008
    JMP 0x60EE ; project.c:867      JMP L_119
.org 0x600B
    LDXI16 RP0,[RP3+0] ; project.c:870      LDXI16 RP0,[RP3+0]
.org 0x600E
    LDI16 RP1,0x0011 ; project.c:871      LDI16 RP1,0x0011
.org 0x6012
    CMP16 RP0,RP1 ; project.c:872      CMP16 RP0,RP1
.org 0x6014
    BNE +58 ; project.c:873      BNE L_126
.org 0x6016
    LDXI R0,[RP3+2] ; project.c:875      LDXI R0,[RP3+2]
.org 0x6019
    LDI R1,0x00 ; project.c:876      LDI R1,0
.org 0x601C
    LDI16 RP1,0x0001 ; project.c:877      LDI16 RP1,0x0001
.org 0x6020
    CMP16 RP0,RP1 ; project.c:878      CMP16 RP0,RP1
.org 0x6022
    BLT +34 ; project.c:879      BLT L_128
.org 0x6024
    LDXI R0,[RP3+2] ; project.c:881      LDXI R0,[RP3+2]
.org 0x6027
    LDI R1,0x00 ; project.c:882      LDI R1,0
.org 0x602A
    LDI16 RP1,0x0040 ; project.c:883      LDI16 RP1,0x0040
.org 0x602E
    CMP16 RP0,RP1 ; project.c:884      CMP16 RP0,RP1
.org 0x6030
    LDI16 RP0,0x0001 ; project.c:885      LDI16 RP0,1
.org 0x6034
    BLE +4 ; project.c:886      BLE +4
.org 0x6036
    LDI16 RP0,0x0000 ; project.c:887      LDI16 RP0,0
.org 0x603A
    OR R0,R1 ; project.c:888      OR R0,R1
.org 0x603C
    LDI16 RP0,0x0000 ; project.c:889      LDI16 RP0,0
.org 0x6040
    BEQ +2 ; project.c:890      BEQ +2
.org 0x6042
    INC16 RP0 ; project.c:891      INC16 RP0
.org 0x6044
    JR +4 ; project.c:892      JR L_129
.org 0x6046
    LDI16 RP0,0x0000 ; project.c:894      LDI16 RP0,0
.org 0x604A
    LDI R1,0x00 ; project.c:896      LDI R1,0
.org 0x604D
    JMP 0x60EE ; project.c:897      JMP L_119
.org 0x6050
    LDXI16 RP0,[RP3+0] ; project.c:900      LDXI16 RP0,[RP3+0]
.org 0x6053
    LDI16 RP1,0x0030 ; project.c:901      LDI16 RP1,0x0030
.org 0x6057
    CMP16 RP0,RP1 ; project.c:902      CMP16 RP0,RP1
.org 0x6059
    BHS +28 ; project.c:903      BHS L_130
.org 0x605B
    LDXI R0,[RP3+2] ; project.c:905      LDXI R0,[RP3+2]
.org 0x605E
    LDI R1,0x00 ; project.c:906      LDI R1,0
.org 0x6061
    LDI16 RP1,0x0000 ; project.c:907      LDI16 RP1,0x0000
.org 0x6065
    CMP16 RP0,RP1 ; project.c:908      CMP16 RP0,RP1
.org 0x6067
    LDI16 RP0,0x0001 ; project.c:909      LDI16 RP0,1
.org 0x606B
    BEQ +4 ; project.c:910      BEQ +4
.org 0x606D
    LDI16 RP0,0x0000 ; project.c:911      LDI16 RP0,0
.org 0x6071
    LDI R1,0x00 ; project.c:912      LDI R1,0
.org 0x6074
    JMP 0x60EE ; project.c:913      JMP L_119
.org 0x6077
    LDXI16 RP0,[RP3+0] ; project.c:916      LDXI16 RP0,[RP3+0]
.org 0x607A
    LDI16 RP1,0x1030 ; project.c:917      LDI16 RP1,0x1030
.org 0x607E
    CMP16 RP0,RP1 ; project.c:918      CMP16 RP0,RP1
.org 0x6080
    BHS +57 ; project.c:919      BHS L_132
.org 0x6082
    LDXI R0,[RP3+2] ; project.c:921      LDXI R0,[RP3+2]
.org 0x6085
    LDI R1,0x00 ; project.c:922      LDI R1,0
.org 0x6088
    LDI16 RP1,0x0030 ; project.c:923      LDI16 RP1,0x0030
.org 0x608C
    CMP16 RP0,RP1 ; project.c:924      CMP16 RP0,RP1
.org 0x608E
    BLE +34 ; project.c:925      BLE L_134
.org 0x6090
    LDXI R0,[RP3+2] ; project.c:927      LDXI R0,[RP3+2]
.org 0x6093
    LDI R1,0x00 ; project.c:928      LDI R1,0
.org 0x6096
    LDI16 RP1,0x00FF ; project.c:929      LDI16 RP1,0x00FF
.org 0x609A
    CMP16 RP0,RP1 ; project.c:930      CMP16 RP0,RP1
.org 0x609C
    LDI16 RP0,0x0001 ; project.c:931      LDI16 RP0,1
.org 0x60A0
    BEQ +4 ; project.c:932      BEQ +4
.org 0x60A2
    LDI16 RP0,0x0000 ; project.c:933      LDI16 RP0,0
.org 0x60A6
    OR R0,R1 ; project.c:934      OR R0,R1
.org 0x60A8
    LDI16 RP0,0x0000 ; project.c:935      LDI16 RP0,0
.org 0x60AC
    BEQ +2 ; project.c:936      BEQ +2
.org 0x60AE
    INC16 RP0 ; project.c:937      INC16 RP0
.org 0x60B0
    JR +4 ; project.c:938      JR L_135
.org 0x60B2
    LDI16 RP0,0x0001 ; project.c:940      LDI16 RP0,1
.org 0x60B6
    LDI R1,0x00 ; project.c:942      LDI R1,0
.org 0x60B9
    JR +51 ; project.c:943      JR L_119
.org 0x60BB
    LDXI16 RP0,[RP3+0] ; project.c:946      LDXI16 RP0,[RP3+0]
.org 0x60BE
    LDI16 RP1,0x1070 ; project.c:947      LDI16 RP1,0x1070
.org 0x60C2
    CMP16 RP0,RP1 ; project.c:948      CMP16 RP0,RP1
.org 0x60C4
    BHS +27 ; project.c:949      BHS L_136
.org 0x60C6
    LDXI R0,[RP3+2] ; project.c:951      LDXI R0,[RP3+2]
.org 0x60C9
    LDI R1,0x00 ; project.c:952      LDI R1,0
.org 0x60CC
    LDI16 RP1,0x0008 ; project.c:953      LDI16 RP1,0x0008
.org 0x60D0
    CMP16 RP0,RP1 ; project.c:954      CMP16 RP0,RP1
.org 0x60D2
    LDI16 RP0,0x0001 ; project.c:955      LDI16 RP0,1
.org 0x60D6
    BLT +4 ; project.c:956      BLT +4
.org 0x60D8
    LDI16 RP0,0x0000 ; project.c:957      LDI16 RP0,0
.org 0x60DC
    LDI R1,0x00 ; project.c:958      LDI R1,0
.org 0x60DF
    JR +13 ; project.c:959      JR L_119
.org 0x60E1
    LDI16 RP0,0x0001 ; project.c:962      LDI16 RP0,0x0001
.org 0x60E5
    LDI R1,0x00 ; project.c:963      LDI R1,0
.org 0x60E8
    JR +4 ; project.c:964      JR L_119
.org 0x60EA
    LDI16 RP0,0x0000 ; project.c:966      LDI16 RP0,0
.org 0x60EE
    LDI16 RP1,0x0008 ; project.c:968      LDI16 RP1,8
.org 0x60F2
    ADD16 RP3,RP1 ; project.c:969      ADD16 RP3,RP1
.org 0x60F4
    RET ; project.c:970      RET
.org 0x60F5
    HALT ; project.c:972      HALT
.org 0x60F6
    JR -3 ; project.c:973      JR __frame_fault
.org 0x60F8
    LDI16 RP0,0x7405 ; write_plan.c:33      LDI16 RP0,0x7405
.org 0x60FC
    ST16 [0x8503],RP0 ; write_plan.c:34      ST16 [c_66735F706C616E5F726573756C74+0],RP0
.org 0x6100
    RET ; write_plan.c:35      RET
.org 0x6101
    LDI16 RP1,0x0008 ; write_plan.c:39      LDI16 RP1,8
.org 0x6105
    SUB16 RP3,RP1 ; write_plan.c:40      SUB16 RP3,RP1
.org 0x6107
    LDI16 RP1,0xA000 ; write_plan.c:41      LDI16 RP1,0xA000
.org 0x610B
    CMP16 RP3,RP1 ; write_plan.c:42      CMP16 RP3,RP1
.org 0x610D
    BHS +3 ; write_plan.c:43      BHS +3
.org 0x610F
    JMP 0x6C93 ; write_plan.c:44      JMP __frame_fault
.org 0x6112
    LDS16 RP0,[SP+2] ; write_plan.c:45      LDS16 RP0,[SP+2]
.org 0x6115
    STXI16 [RP3+0],RP0 ; write_plan.c:46      STXI16 [RP3+0],RP0
.org 0x6118
    LDI16 RP0,0xFFFF ; write_plan.c:50      LDI16 RP0,0xFFFF
.org 0x611C
    ST16 [0x8501],RP0 ; write_plan.c:51      ST16 [c_66735F706C616E5F6469725F6F6666736574+0],RP0
.org 0x6120
    LDI16 RP0,0x0000 ; write_plan.c:53      LDI16 RP0,0x0000
.org 0x6124
    STXI16 [RP3+2],RP0 ; write_plan.c:54      STXI16 [RP3+2],RP0
.org 0x6127
    JR +29 ; write_plan.c:55      JR L_9
.org 0x6129
    LDI16 RP0,0x84EF ; write_plan.c:57      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x612D
    LDXI16 RP1,[RP3+2] ; write_plan.c:58      LDXI16 RP1,[RP3+2]
.org 0x6130
    ADD16 RP1,RP1 ; write_plan.c:59      ADD16 RP1,RP1
.org 0x6132
    ADD16 RP0,RP1 ; write_plan.c:60      ADD16 RP0,RP1
.org 0x6134
    PUSH16 RP0 ; write_plan.c:61      PUSH16 RP0
.org 0x6136
    LDI16 RP0,0x0000 ; write_plan.c:62      LDI16 RP0,0x0000
.org 0x613A
    POP16 RP1 ; write_plan.c:63      POP16 RP1
.org 0x613C
    STX16 [RP1],RP0 ; write_plan.c:64      STX16 [RP1],RP0
.org 0x613E
    LDXI16 RP0,[RP3+2] ; write_plan.c:66      LDXI16 RP0,[RP3+2]
.org 0x6141
    INC16 RP0 ; write_plan.c:67      INC16 RP0
.org 0x6143
    STXI16 [RP3+2],RP0 ; write_plan.c:68      STXI16 [RP3+2],RP0
.org 0x6146
    LDXI16 RP0,[RP3+2] ; write_plan.c:70      LDXI16 RP0,[RP3+2]
.org 0x6149
    LDI16 RP1,0x0009 ; write_plan.c:71      LDI16 RP1,0x0009
.org 0x614D
    CMP16 RP0,RP1 ; write_plan.c:72      CMP16 RP0,RP1
.org 0x614F
    BLO -40 ; write_plan.c:73      BLO L_6
.org 0x6151
    LDXI16 RP0,[RP3+0] ; write_plan.c:78      LDXI16 RP0,[RP3+0]
.org 0x6154
    PUSH16 RP0 ; write_plan.c:79      PUSH16 RP0
.org 0x6156
    CALL 0x635D ; write_plan.c:80      CALL fn_plan_18
.org 0x6159
    ADJSP +2 ; write_plan.c:81      ADJSP +2
.org 0x615B
    ST16 [0x8503],RP0 ; write_plan.c:82      ST16 [c_66735F706C616E5F726573756C74+0],RP0
.org 0x615F
    LD16 RP0,[0x8503] ; write_plan.c:84      LD16 RP0,[c_66735F706C616E5F726573756C74]
.org 0x6163
    OR R0,R1 ; write_plan.c:85      OR R0,R1
.org 0x6165
    BEQ +49 ; write_plan.c:86      BEQ L_10
.org 0x6167
    LDI16 RP0,0x0000 ; write_plan.c:88      LDI16 RP0,0x0000
.org 0x616B
    STXI16 [RP3+2],RP0 ; write_plan.c:89      STXI16 [RP3+2],RP0
.org 0x616E
    JR +29 ; write_plan.c:90      JR L_16
.org 0x6170
    LDI16 RP0,0x84EF ; write_plan.c:92      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x6174
    LDXI16 RP1,[RP3+2] ; write_plan.c:93      LDXI16 RP1,[RP3+2]
.org 0x6177
    ADD16 RP1,RP1 ; write_plan.c:94      ADD16 RP1,RP1
.org 0x6179
    ADD16 RP0,RP1 ; write_plan.c:95      ADD16 RP0,RP1
.org 0x617B
    PUSH16 RP0 ; write_plan.c:96      PUSH16 RP0
.org 0x617D
    LDI16 RP0,0x0000 ; write_plan.c:97      LDI16 RP0,0x0000
.org 0x6181
    POP16 RP1 ; write_plan.c:98      POP16 RP1
.org 0x6183
    STX16 [RP1],RP0 ; write_plan.c:99      STX16 [RP1],RP0
.org 0x6185
    LDXI16 RP0,[RP3+2] ; write_plan.c:101      LDXI16 RP0,[RP3+2]
.org 0x6188
    INC16 RP0 ; write_plan.c:102      INC16 RP0
.org 0x618A
    STXI16 [RP3+2],RP0 ; write_plan.c:103      STXI16 [RP3+2],RP0
.org 0x618D
    LDXI16 RP0,[RP3+2] ; write_plan.c:105      LDXI16 RP0,[RP3+2]
.org 0x6190
    LDI16 RP1,0x0009 ; write_plan.c:106      LDI16 RP1,0x0009
.org 0x6194
    CMP16 RP0,RP1 ; write_plan.c:107      CMP16 RP0,RP1
.org 0x6196
    BLO -40 ; write_plan.c:108      BLO L_13
.org 0x6198
    LD16 RP0,[0x8503] ; write_plan.c:114      LD16 RP0,[c_66735F706C616E5F726573756C74]
.org 0x619C
    JR +4 ; write_plan.c:115      JR L_1
.org 0x619E
    LDI16 RP0,0x0000 ; write_plan.c:117      LDI16 RP0,0
.org 0x61A2
    LDI16 RP1,0x0008 ; write_plan.c:119      LDI16 RP1,8
.org 0x61A6
    ADD16 RP3,RP1 ; write_plan.c:120      ADD16 RP3,RP1
.org 0x61A8
    RET ; write_plan.c:121      RET
.org 0x61A9
    LDI16 RP1,0x000A ; write_plan.c:125      LDI16 RP1,10
.org 0x61AD
    SUB16 RP3,RP1 ; write_plan.c:126      SUB16 RP3,RP1
.org 0x61AF
    LDI16 RP1,0xA000 ; write_plan.c:127      LDI16 RP1,0xA000
.org 0x61B3
    CMP16 RP3,RP1 ; write_plan.c:128      CMP16 RP3,RP1
.org 0x61B5
    BHS +3 ; write_plan.c:129      BHS +3
.org 0x61B7
    JMP 0x6C93 ; write_plan.c:130      JMP __frame_fault
.org 0x61BA
    LDS16 RP0,[SP+2] ; write_plan.c:131      LDS16 RP0,[SP+2]
.org 0x61BD
    STXI16 [RP3+0],RP0 ; write_plan.c:132      STXI16 [RP3+0],RP0
.org 0x61C0
    LD16 RP0,[0x8503] ; write_plan.c:137      LD16 RP0,[c_66735F706C616E5F726573756C74]
.org 0x61C4
    OR R0,R1 ; write_plan.c:138      OR R0,R1
.org 0x61C6
    BNE +31 ; write_plan.c:139      BNE L_24
.org 0x61C8
    LDXI16 RP0,[RP3+0] ; write_plan.c:141      LDXI16 RP0,[RP3+0]
.org 0x61CB
    LDI16 RP1,0x0009 ; write_plan.c:142      LDI16 RP1,0x0009
.org 0x61CF
    CMP16 RP0,RP1 ; write_plan.c:143      CMP16 RP0,RP1
.org 0x61D1
    LDI16 RP0,0x0001 ; write_plan.c:144      LDI16 RP0,1
.org 0x61D5
    BHS +4 ; write_plan.c:145      BHS +4
.org 0x61D7
    LDI16 RP0,0x0000 ; write_plan.c:146      LDI16 RP0,0
.org 0x61DB
    OR R0,R1 ; write_plan.c:147      OR R0,R1
.org 0x61DD
    LDI16 RP0,0x0000 ; write_plan.c:148      LDI16 RP0,0
.org 0x61E1
    BEQ +2 ; write_plan.c:149      BEQ +2
.org 0x61E3
    INC16 RP0 ; write_plan.c:150      INC16 RP0
.org 0x61E5
    JR +4 ; write_plan.c:151      JR L_25
.org 0x61E7
    LDI16 RP0,0x0001 ; write_plan.c:153      LDI16 RP0,1
.org 0x61EB
    OR R0,R1 ; write_plan.c:155      OR R0,R1
.org 0x61ED
    BEQ +7 ; write_plan.c:156      BEQ L_22
.org 0x61EF
    LDI16 RP0,0x7405 ; write_plan.c:158      LDI16 RP0,0x7405
.org 0x61F3
    JMP 0x6272 ; write_plan.c:159      JMP L_17
.org 0x61F6
    LDXI16 RP0,[RP3+0] ; write_plan.c:162      LDXI16 RP0,[RP3+0]
.org 0x61F9
    MOV R1,R0 ; write_plan.c:163      MOV R1,R0
.org 0x61FB
    LDI R0,0x00 ; write_plan.c:164      LDI R0,0
.org 0x61FE
    SHL R0 ; write_plan.c:165      SHL R0
.org 0x6200
    RCL R1 ; write_plan.c:166      RCL R1
.org 0x6202
    STXI16 [RP3+4],RP0 ; write_plan.c:167      STXI16 [RP3+4],RP0
.org 0x6205
    LDI16 RP0,0x0000 ; write_plan.c:169      LDI16 RP0,0x0000
.org 0x6209
    STXI16 [RP3+2],RP0 ; write_plan.c:170      STXI16 [RP3+2],RP0
.org 0x620C
    JR +79 ; write_plan.c:171      JR L_30
.org 0x620E
    LDXI16 RP0,[RP3+4] ; write_plan.c:174      LDXI16 RP0,[RP3+4]
.org 0x6211
    LDI16 RP1,0x10F0 ; write_plan.c:175      LDI16 RP1,0x10F0
.org 0x6215
    CMP16 RP0,RP1 ; write_plan.c:176      CMP16 RP0,RP1
.org 0x6217
    BHS +30 ; write_plan.c:177      BHS L_32
.org 0x6219
    LDI16 RP0,0x82D6 ; write_plan.c:179      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x621D
    LDXI16 RP1,[RP3+2] ; write_plan.c:180      LDXI16 RP1,[RP3+2]
.org 0x6220
    ADD16 RP0,RP1 ; write_plan.c:181      ADD16 RP0,RP1
.org 0x6222
    PUSH16 RP0 ; write_plan.c:182      PUSH16 RP0
.org 0x6224
    LDXI16 RP0,[RP3+4] ; write_plan.c:183      LDXI16 RP0,[RP3+4]
.org 0x6227
    PUSH16 RP0 ; write_plan.c:184      PUSH16 RP0
.org 0x6229
    CALL 0x59C2 ; write_plan.c:185      CALL c_61686D5F62797465
.org 0x622C
    ADJSP +2 ; write_plan.c:186      ADJSP +2
.org 0x622E
    LDI R1,0x00 ; write_plan.c:187      LDI R1,0
.org 0x6231
    POP16 RP1 ; write_plan.c:188      POP16 RP1
.org 0x6233
    STX [RP1],R0 ; write_plan.c:189      STX [RP1],R0
.org 0x6235
    JR +22 ; write_plan.c:190      JR L_33
.org 0x6237
    LDI16 RP0,0x82D6 ; write_plan.c:193      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x623B
    LDXI16 RP1,[RP3+2] ; write_plan.c:194      LDXI16 RP1,[RP3+2]
.org 0x623E
    ADD16 RP0,RP1 ; write_plan.c:195      ADD16 RP0,RP1
.org 0x6240
    PUSH16 RP0 ; write_plan.c:196      PUSH16 RP0
.org 0x6242
    LDI16 RP0,0x0000 ; write_plan.c:197      LDI16 RP0,0x0000
.org 0x6246
    LDI R1,0x00 ; write_plan.c:198      LDI R1,0
.org 0x6249
    POP16 RP1 ; write_plan.c:199      POP16 RP1
.org 0x624B
    STX [RP1],R0 ; write_plan.c:200      STX [RP1],R0
.org 0x624D
    LDXI16 RP0,[RP3+4] ; write_plan.c:203      LDXI16 RP0,[RP3+4]
.org 0x6250
    INC16 RP0 ; write_plan.c:204      INC16 RP0
.org 0x6252
    STXI16 [RP3+4],RP0 ; write_plan.c:205      STXI16 [RP3+4],RP0
.org 0x6255
    LDXI16 RP0,[RP3+2] ; write_plan.c:209      LDXI16 RP0,[RP3+2]
.org 0x6258
    INC16 RP0 ; write_plan.c:210      INC16 RP0
.org 0x625A
    STXI16 [RP3+2],RP0 ; write_plan.c:211      STXI16 [RP3+2],RP0
.org 0x625D
    LDXI16 RP0,[RP3+2] ; write_plan.c:213      LDXI16 RP0,[RP3+2]
.org 0x6260
    LDI16 RP1,0x0200 ; write_plan.c:214      LDI16 RP1,0x0200
.org 0x6264
    CMP16 RP0,RP1 ; write_plan.c:215      CMP16 RP0,RP1
.org 0x6266
    BLO -90 ; write_plan.c:216      BLO L_27
.org 0x6268
    LDI16 RP0,0x0000 ; write_plan.c:221      LDI16 RP0,0x0000
.org 0x626C
    JR +4 ; write_plan.c:222      JR L_17
.org 0x626E
    LDI16 RP0,0x0000 ; write_plan.c:224      LDI16 RP0,0
.org 0x6272
    LDI16 RP1,0x000A ; write_plan.c:226      LDI16 RP1,10
.org 0x6276
    ADD16 RP3,RP1 ; write_plan.c:227      ADD16 RP3,RP1
.org 0x6278
    RET ; write_plan.c:228      RET
.org 0x6279
    LDI16 RP1,0x0008 ; write_plan.c:232      LDI16 RP1,8
.org 0x627D
    SUB16 RP3,RP1 ; write_plan.c:233      SUB16 RP3,RP1
.org 0x627F
    LDI16 RP1,0xA000 ; write_plan.c:234      LDI16 RP1,0xA000
.org 0x6283
    CMP16 RP3,RP1 ; write_plan.c:235      CMP16 RP3,RP1
.org 0x6285
    BHS +3 ; write_plan.c:236      BHS +3
.org 0x6287
    JMP 0x6C93 ; write_plan.c:237      JMP __frame_fault
.org 0x628A
    LDS16 RP0,[SP+2] ; write_plan.c:238      LDS16 RP0,[SP+2]
.org 0x628D
    STXI16 [RP3+0],RP0 ; write_plan.c:239      STXI16 [RP3+0],RP0
.org 0x6290
    LDI16 RP0,0x82D6 ; write_plan.c:242      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6294
    LDXI16 RP1,[RP3+0] ; write_plan.c:243      LDXI16 RP1,[RP3+0]
.org 0x6297
    ADD16 RP0,RP1 ; write_plan.c:244      ADD16 RP0,RP1
.org 0x6299
    LDX R0,[RP0] ; write_plan.c:245      LDX R0,[RP0]
.org 0x629B
    LDI R1,0x00 ; write_plan.c:246      LDI R1,0
.org 0x629E
    OR R0,R1 ; write_plan.c:247      OR R0,R1
.org 0x62A0
    LDI16 RP0,0x0000 ; write_plan.c:248      LDI16 RP0,0
.org 0x62A4
    BNE +2 ; write_plan.c:249      BNE +2
.org 0x62A6
    INC16 RP0 ; write_plan.c:250      INC16 RP0
.org 0x62A8
    OR R0,R1 ; write_plan.c:251      OR R0,R1
.org 0x62AA
    BEQ +44 ; write_plan.c:252      BEQ L_41
.org 0x62AC
    LDI16 RP0,0x82D6 ; write_plan.c:254      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x62B0
    PUSH16 RP0 ; write_plan.c:255      PUSH16 RP0
.org 0x62B2
    LDXI16 RP0,[RP3+0] ; write_plan.c:256      LDXI16 RP0,[RP3+0]
.org 0x62B5
    INC16 RP0 ; write_plan.c:257      INC16 RP0
.org 0x62B7
    MOV16 RP1,RP0 ; write_plan.c:258      MOV16 RP1,RP0
.org 0x62B9
    POP16 RP0 ; write_plan.c:259      POP16 RP0
.org 0x62BB
    ADD16 RP0,RP1 ; write_plan.c:260      ADD16 RP0,RP1
.org 0x62BD
    LDX R0,[RP0] ; write_plan.c:261      LDX R0,[RP0]
.org 0x62BF
    LDI R1,0x00 ; write_plan.c:262      LDI R1,0
.org 0x62C2
    OR R0,R1 ; write_plan.c:263      OR R0,R1
.org 0x62C4
    LDI16 RP0,0x0000 ; write_plan.c:264      LDI16 RP0,0
.org 0x62C8
    BNE +2 ; write_plan.c:265      BNE +2
.org 0x62CA
    INC16 RP0 ; write_plan.c:266      INC16 RP0
.org 0x62CC
    OR R0,R1 ; write_plan.c:267      OR R0,R1
.org 0x62CE
    LDI16 RP0,0x0000 ; write_plan.c:268      LDI16 RP0,0
.org 0x62D2
    BEQ +2 ; write_plan.c:269      BEQ +2
.org 0x62D4
    INC16 RP0 ; write_plan.c:270      INC16 RP0
.org 0x62D6
    JR +4 ; write_plan.c:271      JR L_42
.org 0x62D8
    LDI16 RP0,0x0000 ; write_plan.c:273      LDI16 RP0,0
.org 0x62DC
    OR R0,R1 ; write_plan.c:275      OR R0,R1
.org 0x62DE
    BEQ +46 ; write_plan.c:276      BEQ L_39
.org 0x62E0
    LDI16 RP0,0x82D6 ; write_plan.c:278      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x62E4
    PUSH16 RP0 ; write_plan.c:279      PUSH16 RP0
.org 0x62E6
    LDXI16 RP0,[RP3+0] ; write_plan.c:280      LDXI16 RP0,[RP3+0]
.org 0x62E9
    INC16 RP0 ; write_plan.c:281      INC16 RP0
.org 0x62EB
    INC16 RP0 ; write_plan.c:282      INC16 RP0
.org 0x62ED
    MOV16 RP1,RP0 ; write_plan.c:283      MOV16 RP1,RP0
.org 0x62EF
    POP16 RP0 ; write_plan.c:284      POP16 RP0
.org 0x62F1
    ADD16 RP0,RP1 ; write_plan.c:285      ADD16 RP0,RP1
.org 0x62F3
    LDX R0,[RP0] ; write_plan.c:286      LDX R0,[RP0]
.org 0x62F5
    LDI R1,0x00 ; write_plan.c:287      LDI R1,0
.org 0x62F8
    OR R0,R1 ; write_plan.c:288      OR R0,R1
.org 0x62FA
    LDI16 RP0,0x0000 ; write_plan.c:289      LDI16 RP0,0
.org 0x62FE
    BNE +2 ; write_plan.c:290      BNE +2
.org 0x6300
    INC16 RP0 ; write_plan.c:291      INC16 RP0
.org 0x6302
    OR R0,R1 ; write_plan.c:292      OR R0,R1
.org 0x6304
    LDI16 RP0,0x0000 ; write_plan.c:293      LDI16 RP0,0
.org 0x6308
    BEQ +2 ; write_plan.c:294      BEQ +2
.org 0x630A
    INC16 RP0 ; write_plan.c:295      INC16 RP0
.org 0x630C
    JR +4 ; write_plan.c:296      JR L_40
.org 0x630E
    LDI16 RP0,0x0000 ; write_plan.c:298      LDI16 RP0,0
.org 0x6312
    OR R0,R1 ; write_plan.c:300      OR R0,R1
.org 0x6314
    BEQ +54 ; write_plan.c:301      BEQ L_37
.org 0x6316
    LDI16 RP0,0x82D6 ; write_plan.c:303      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x631A
    PUSH16 RP0 ; write_plan.c:304      PUSH16 RP0
.org 0x631C
    LDXI16 RP0,[RP3+0] ; write_plan.c:305      LDXI16 RP0,[RP3+0]
.org 0x631F
    LDI16 RP1,0x0003 ; write_plan.c:306      LDI16 RP1,0x0003
.org 0x6323
    ADD16 RP0,RP1 ; write_plan.c:307      ADD16 RP0,RP1
.org 0x6325
    MOV16 RP1,RP0 ; write_plan.c:308      MOV16 RP1,RP0
.org 0x6327
    POP16 RP0 ; write_plan.c:309      POP16 RP0
.org 0x6329
    ADD16 RP0,RP1 ; write_plan.c:310      ADD16 RP0,RP1
.org 0x632B
    LDX R0,[RP0] ; write_plan.c:311      LDX R0,[RP0]
.org 0x632D
    LDI R1,0x00 ; write_plan.c:312      LDI R1,0
.org 0x6330
    ANDI R0,0x0F ; write_plan.c:313      ANDI R0,15
.org 0x6333
    LDI R1,0x00 ; write_plan.c:314      LDI R1,0
.org 0x6336
    OR R0,R1 ; write_plan.c:315      OR R0,R1
.org 0x6338
    LDI16 RP0,0x0000 ; write_plan.c:316      LDI16 RP0,0
.org 0x633C
    BNE +2 ; write_plan.c:317      BNE +2
.org 0x633E
    INC16 RP0 ; write_plan.c:318      INC16 RP0
.org 0x6340
    OR R0,R1 ; write_plan.c:319      OR R0,R1
.org 0x6342
    LDI16 RP0,0x0000 ; write_plan.c:320      LDI16 RP0,0
.org 0x6346
    BEQ +2 ; write_plan.c:321      BEQ +2
.org 0x6348
    INC16 RP0 ; write_plan.c:322      INC16 RP0
.org 0x634A
    JR +4 ; write_plan.c:323      JR L_38
.org 0x634C
    LDI16 RP0,0x0000 ; write_plan.c:325      LDI16 RP0,0
.org 0x6350
    JR +4 ; write_plan.c:327      JR L_34
.org 0x6352
    LDI16 RP0,0x0000 ; write_plan.c:329      LDI16 RP0,0
.org 0x6356
    LDI16 RP1,0x0008 ; write_plan.c:331      LDI16 RP1,8
.org 0x635A
    ADD16 RP3,RP1 ; write_plan.c:332      ADD16 RP3,RP1
.org 0x635C
    RET ; write_plan.c:333      RET
.org 0x635D
    LDI16 RP1,0x0010 ; write_plan.c:337      LDI16 RP1,16
.org 0x6361
    SUB16 RP3,RP1 ; write_plan.c:338      SUB16 RP3,RP1
.org 0x6363
    LDI16 RP1,0xA000 ; write_plan.c:339      LDI16 RP1,0xA000
.org 0x6367
    CMP16 RP3,RP1 ; write_plan.c:340      CMP16 RP3,RP1
.org 0x6369
    BHS +3 ; write_plan.c:341      BHS +3
.org 0x636B
    JMP 0x6C93 ; write_plan.c:342      JMP __frame_fault
.org 0x636E
    LDS16 RP0,[SP+2] ; write_plan.c:343      LDS16 RP0,[SP+2]
.org 0x6371
    STXI16 [RP3+0],RP0 ; write_plan.c:344      STXI16 [RP3+0],RP0
.org 0x6374
    LDI16 RP0,0x0000 ; write_plan.c:351      LDI16 RP0,0x0000
.org 0x6378
    STXI16 [RP3+10],RP0 ; write_plan.c:352      STXI16 [RP3+10],RP0
.org 0x637B
    LDI16 RP0,0xFFFF ; write_plan.c:355      LDI16 RP0,0xFFFF
.org 0x637F
    STXI16 [RP3+14],RP0 ; write_plan.c:356      STXI16 [RP3+14],RP0
.org 0x6382
    LD16 RP0,[0x84DA] ; write_plan.c:359      LD16 RP0,[c_66735F6D6F756E745F726573756C74]
.org 0x6386
    OR R0,R1 ; write_plan.c:360      OR R0,R1
.org 0x6388
    BEQ +7 ; write_plan.c:361      BEQ L_53
.org 0x638A
    LDI16 RP0,0x72FF ; write_plan.c:363      LDI16 RP0,0x72FF
.org 0x638E
    JMP 0x6C8C ; write_plan.c:364      JMP L_43
.org 0x6391
    LDI16 RP0,0x0000 ; write_plan.c:367      LDI16 RP0,0x0000
.org 0x6395
    STXI16 [RP3+2],RP0 ; write_plan.c:368      STXI16 [RP3+2],RP0
.org 0x6398
    JMP 0x6486 ; write_plan.c:369      JMP L_59
.org 0x639B
    LDXI16 RP0,[RP3+0] ; write_plan.c:372      LDXI16 RP0,[RP3+0]
.org 0x639E
    LDXI16 RP1,[RP3+2] ; write_plan.c:373      LDXI16 RP1,[RP3+2]
.org 0x63A1
    ADD16 RP0,RP1 ; write_plan.c:374      ADD16 RP0,RP1
.org 0x63A3
    LDX R0,[RP0] ; write_plan.c:375      LDX R0,[RP0]
.org 0x63A5
    LDI R1,0x00 ; write_plan.c:376      LDI R1,0
.org 0x63A8
    STXI16 [RP3+4],RP0 ; write_plan.c:377      STXI16 [RP3+4],RP0
.org 0x63AB
    LDXI16 RP0,[RP3+4] ; write_plan.c:379      LDXI16 RP0,[RP3+4]
.org 0x63AE
    LDI16 RP1,0x0041 ; write_plan.c:380      LDI16 RP1,0x0041
.org 0x63B2
    CMP16 RP0,RP1 ; write_plan.c:381      CMP16 RP0,RP1
.org 0x63B4
    BLO +31 ; write_plan.c:382      BLO L_69
.org 0x63B6
    LDXI16 RP0,[RP3+4] ; write_plan.c:384      LDXI16 RP0,[RP3+4]
.org 0x63B9
    LDI16 RP1,0x005A ; write_plan.c:385      LDI16 RP1,0x005A
.org 0x63BD
    CMP16 RP0,RP1 ; write_plan.c:386      CMP16 RP0,RP1
.org 0x63BF
    LDI16 RP0,0x0001 ; write_plan.c:387      LDI16 RP0,1
.org 0x63C3
    BLS +4 ; write_plan.c:388      BLS +4
.org 0x63C5
    LDI16 RP0,0x0000 ; write_plan.c:389      LDI16 RP0,0
.org 0x63C9
    OR R0,R1 ; write_plan.c:390      OR R0,R1
.org 0x63CB
    LDI16 RP0,0x0000 ; write_plan.c:391      LDI16 RP0,0
.org 0x63CF
    BEQ +2 ; write_plan.c:392      BEQ +2
.org 0x63D1
    INC16 RP0 ; write_plan.c:393      INC16 RP0
.org 0x63D3
    JR +4 ; write_plan.c:394      JR L_70
.org 0x63D5
    LDI16 RP0,0x0000 ; write_plan.c:396      LDI16 RP0,0
.org 0x63D9
    OR R0,R1 ; write_plan.c:398      OR R0,R1
.org 0x63DB
    BNE +58 ; write_plan.c:399      BNE L_67
.org 0x63DD
    LDXI16 RP0,[RP3+4] ; write_plan.c:401      LDXI16 RP0,[RP3+4]
.org 0x63E0
    LDI16 RP1,0x0030 ; write_plan.c:402      LDI16 RP1,0x0030
.org 0x63E4
    CMP16 RP0,RP1 ; write_plan.c:403      CMP16 RP0,RP1
.org 0x63E6
    BLO +31 ; write_plan.c:404      BLO L_71
.org 0x63E8
    LDXI16 RP0,[RP3+4] ; write_plan.c:406      LDXI16 RP0,[RP3+4]
.org 0x63EB
    LDI16 RP1,0x0039 ; write_plan.c:407      LDI16 RP1,0x0039
.org 0x63EF
    CMP16 RP0,RP1 ; write_plan.c:408      CMP16 RP0,RP1
.org 0x63F1
    LDI16 RP0,0x0001 ; write_plan.c:409      LDI16 RP0,1
.org 0x63F5
    BLS +4 ; write_plan.c:410      BLS +4
.org 0x63F7
    LDI16 RP0,0x0000 ; write_plan.c:411      LDI16 RP0,0
.org 0x63FB
    OR R0,R1 ; write_plan.c:412      OR R0,R1
.org 0x63FD
    LDI16 RP0,0x0000 ; write_plan.c:413      LDI16 RP0,0
.org 0x6401
    BEQ +2 ; write_plan.c:414      BEQ +2
.org 0x6403
    INC16 RP0 ; write_plan.c:415      INC16 RP0
.org 0x6405
    JR +4 ; write_plan.c:416      JR L_72
.org 0x6407
    LDI16 RP0,0x0000 ; write_plan.c:418      LDI16 RP0,0
.org 0x640B
    OR R0,R1 ; write_plan.c:420      OR R0,R1
.org 0x640D
    LDI16 RP0,0x0000 ; write_plan.c:421      LDI16 RP0,0
.org 0x6411
    BEQ +2 ; write_plan.c:422      BEQ +2
.org 0x6413
    INC16 RP0 ; write_plan.c:423      INC16 RP0
.org 0x6415
    JR +4 ; write_plan.c:424      JR L_68
.org 0x6417
    LDI16 RP0,0x0001 ; write_plan.c:426      LDI16 RP0,1
.org 0x641B
    OR R0,R1 ; write_plan.c:428      OR R0,R1
.org 0x641D
    BNE +31 ; write_plan.c:429      BNE L_65
.org 0x641F
    LDXI16 RP0,[RP3+4] ; write_plan.c:431      LDXI16 RP0,[RP3+4]
.org 0x6422
    LDI16 RP1,0x0020 ; write_plan.c:432      LDI16 RP1,0x0020
.org 0x6426
    CMP16 RP0,RP1 ; write_plan.c:433      CMP16 RP0,RP1
.org 0x6428
    LDI16 RP0,0x0001 ; write_plan.c:434      LDI16 RP0,1
.org 0x642C
    BEQ +4 ; write_plan.c:435      BEQ +4
.org 0x642E
    LDI16 RP0,0x0000 ; write_plan.c:436      LDI16 RP0,0
.org 0x6432
    OR R0,R1 ; write_plan.c:437      OR R0,R1
.org 0x6434
    LDI16 RP0,0x0000 ; write_plan.c:438      LDI16 RP0,0
.org 0x6438
    BEQ +2 ; write_plan.c:439      BEQ +2
.org 0x643A
    INC16 RP0 ; write_plan.c:440      INC16 RP0
.org 0x643C
    JR +4 ; write_plan.c:441      JR L_66
.org 0x643E
    LDI16 RP0,0x0001 ; write_plan.c:443      LDI16 RP0,1
.org 0x6442
    OR R0,R1 ; write_plan.c:445      OR R0,R1
.org 0x6444
    BNE +31 ; write_plan.c:446      BNE L_63
.org 0x6446
    LDXI16 RP0,[RP3+4] ; write_plan.c:448      LDXI16 RP0,[RP3+4]
.org 0x6449
    LDI16 RP1,0x005F ; write_plan.c:449      LDI16 RP1,0x005F
.org 0x644D
    CMP16 RP0,RP1 ; write_plan.c:450      CMP16 RP0,RP1
.org 0x644F
    LDI16 RP0,0x0001 ; write_plan.c:451      LDI16 RP0,1
.org 0x6453
    BEQ +4 ; write_plan.c:452      BEQ +4
.org 0x6455
    LDI16 RP0,0x0000 ; write_plan.c:453      LDI16 RP0,0
.org 0x6459
    OR R0,R1 ; write_plan.c:454      OR R0,R1
.org 0x645B
    LDI16 RP0,0x0000 ; write_plan.c:455      LDI16 RP0,0
.org 0x645F
    BEQ +2 ; write_plan.c:456      BEQ +2
.org 0x6461
    INC16 RP0 ; write_plan.c:457      INC16 RP0
.org 0x6463
    JR +4 ; write_plan.c:458      JR L_64
.org 0x6465
    LDI16 RP0,0x0001 ; write_plan.c:460      LDI16 RP0,1
.org 0x6469
    OR R0,R1 ; write_plan.c:462      OR R0,R1
.org 0x646B
    LDI16 RP0,0x0000 ; write_plan.c:463      LDI16 RP0,0
.org 0x646F
    BNE +2 ; write_plan.c:464      BNE +2
.org 0x6471
    INC16 RP0 ; write_plan.c:465      INC16 RP0
.org 0x6473
    OR R0,R1 ; write_plan.c:466      OR R0,R1
.org 0x6475
    BEQ +7 ; write_plan.c:467      BEQ L_61
.org 0x6477
    LDI16 RP0,0x7404 ; write_plan.c:469      LDI16 RP0,0x7404
.org 0x647B
    JMP 0x6C8C ; write_plan.c:470      JMP L_43
.org 0x647E
    LDXI16 RP0,[RP3+2] ; write_plan.c:475      LDXI16 RP0,[RP3+2]
.org 0x6481
    INC16 RP0 ; write_plan.c:476      INC16 RP0
.org 0x6483
    STXI16 [RP3+2],RP0 ; write_plan.c:477      STXI16 [RP3+2],RP0
.org 0x6486
    LDXI16 RP0,[RP3+2] ; write_plan.c:479      LDXI16 RP0,[RP3+2]
.org 0x6489
    LDI16 RP1,0x000B ; write_plan.c:480      LDI16 RP1,0x000B
.org 0x648D
    CMP16 RP0,RP1 ; write_plan.c:481      CMP16 RP0,RP1
.org 0x648F
    BHS +3 ; write_plan.c:482      BHS +3
.org 0x6491
    JMP 0x639B ; write_plan.c:483      JMP L_56
.org 0x6494
    LDXI16 RP0,[RP3+0] ; write_plan.c:487      LDXI16 RP0,[RP3+0]
.org 0x6497
    LDX R0,[RP0] ; write_plan.c:488      LDX R0,[RP0]
.org 0x6499
    LDI R1,0x00 ; write_plan.c:489      LDI R1,0
.org 0x649C
    LDI16 RP1,0x0020 ; write_plan.c:490      LDI16 RP1,0x0020
.org 0x64A0
    CMP16 RP0,RP1 ; write_plan.c:491      CMP16 RP0,RP1
.org 0x64A2
    BEQ +42 ; write_plan.c:492      BEQ L_79
.org 0x64A4
    LDXI16 RP0,[RP3+0] ; write_plan.c:494      LDXI16 RP0,[RP3+0]
.org 0x64A7
    LDI16 RP1,0x0008 ; write_plan.c:495      LDI16 RP1,0x0008
.org 0x64AB
    ADD16 RP0,RP1 ; write_plan.c:496      ADD16 RP0,RP1
.org 0x64AD
    LDX R0,[RP0] ; write_plan.c:497      LDX R0,[RP0]
.org 0x64AF
    LDI R1,0x00 ; write_plan.c:498      LDI R1,0
.org 0x64B2
    LDI16 RP1,0x0041 ; write_plan.c:499      LDI16 RP1,0x0041
.org 0x64B6
    CMP16 RP0,RP1 ; write_plan.c:500      CMP16 RP0,RP1
.org 0x64B8
    LDI16 RP0,0x0001 ; write_plan.c:501      LDI16 RP0,1
.org 0x64BC
    BNE +4 ; write_plan.c:502      BNE +4
.org 0x64BE
    LDI16 RP0,0x0000 ; write_plan.c:503      LDI16 RP0,0
.org 0x64C2
    OR R0,R1 ; write_plan.c:504      OR R0,R1
.org 0x64C4
    LDI16 RP0,0x0000 ; write_plan.c:505      LDI16 RP0,0
.org 0x64C8
    BEQ +2 ; write_plan.c:506      BEQ +2
.org 0x64CA
    INC16 RP0 ; write_plan.c:507      INC16 RP0
.org 0x64CC
    JR +4 ; write_plan.c:508      JR L_80
.org 0x64CE
    LDI16 RP0,0x0001 ; write_plan.c:510      LDI16 RP0,1
.org 0x64D2
    OR R0,R1 ; write_plan.c:512      OR R0,R1
.org 0x64D4
    BNE +42 ; write_plan.c:513      BNE L_77
.org 0x64D6
    LDXI16 RP0,[RP3+0] ; write_plan.c:515      LDXI16 RP0,[RP3+0]
.org 0x64D9
    LDI16 RP1,0x0009 ; write_plan.c:516      LDI16 RP1,0x0009
.org 0x64DD
    ADD16 RP0,RP1 ; write_plan.c:517      ADD16 RP0,RP1
.org 0x64DF
    LDX R0,[RP0] ; write_plan.c:518      LDX R0,[RP0]
.org 0x64E1
    LDI R1,0x00 ; write_plan.c:519      LDI R1,0
.org 0x64E4
    LDI16 RP1,0x0048 ; write_plan.c:520      LDI16 RP1,0x0048
.org 0x64E8
    CMP16 RP0,RP1 ; write_plan.c:521      CMP16 RP0,RP1
.org 0x64EA
    LDI16 RP0,0x0001 ; write_plan.c:522      LDI16 RP0,1
.org 0x64EE
    BNE +4 ; write_plan.c:523      BNE +4
.org 0x64F0
    LDI16 RP0,0x0000 ; write_plan.c:524      LDI16 RP0,0
.org 0x64F4
    OR R0,R1 ; write_plan.c:525      OR R0,R1
.org 0x64F6
    LDI16 RP0,0x0000 ; write_plan.c:526      LDI16 RP0,0
.org 0x64FA
    BEQ +2 ; write_plan.c:527      BEQ +2
.org 0x64FC
    INC16 RP0 ; write_plan.c:528      INC16 RP0
.org 0x64FE
    JR +4 ; write_plan.c:529      JR L_78
.org 0x6500
    LDI16 RP0,0x0001 ; write_plan.c:531      LDI16 RP0,1
.org 0x6504
    OR R0,R1 ; write_plan.c:533      OR R0,R1
.org 0x6506
    BNE +42 ; write_plan.c:534      BNE L_75
.org 0x6508
    LDXI16 RP0,[RP3+0] ; write_plan.c:536      LDXI16 RP0,[RP3+0]
.org 0x650B
    LDI16 RP1,0x000A ; write_plan.c:537      LDI16 RP1,0x000A
.org 0x650F
    ADD16 RP0,RP1 ; write_plan.c:538      ADD16 RP0,RP1
.org 0x6511
    LDX R0,[RP0] ; write_plan.c:539      LDX R0,[RP0]
.org 0x6513
    LDI R1,0x00 ; write_plan.c:540      LDI R1,0
.org 0x6516
    LDI16 RP1,0x004D ; write_plan.c:541      LDI16 RP1,0x004D
.org 0x651A
    CMP16 RP0,RP1 ; write_plan.c:542      CMP16 RP0,RP1
.org 0x651C
    LDI16 RP0,0x0001 ; write_plan.c:543      LDI16 RP0,1
.org 0x6520
    BNE +4 ; write_plan.c:544      BNE +4
.org 0x6522
    LDI16 RP0,0x0000 ; write_plan.c:545      LDI16 RP0,0
.org 0x6526
    OR R0,R1 ; write_plan.c:546      OR R0,R1
.org 0x6528
    LDI16 RP0,0x0000 ; write_plan.c:547      LDI16 RP0,0
.org 0x652C
    BEQ +2 ; write_plan.c:548      BEQ +2
.org 0x652E
    INC16 RP0 ; write_plan.c:549      INC16 RP0
.org 0x6530
    JR +4 ; write_plan.c:550      JR L_76
.org 0x6532
    LDI16 RP0,0x0001 ; write_plan.c:552      LDI16 RP0,1
.org 0x6536
    OR R0,R1 ; write_plan.c:554      OR R0,R1
.org 0x6538
    BEQ +7 ; write_plan.c:555      BEQ L_73
.org 0x653A
    LDI16 RP0,0x7404 ; write_plan.c:557      LDI16 RP0,0x7404
.org 0x653E
    JMP 0x6C8C ; write_plan.c:558      JMP L_43
.org 0x6541
    LDXI16 RP0,[RP3+0] ; write_plan.c:561      LDXI16 RP0,[RP3+0]
.org 0x6544
    PUSH16 RP0 ; write_plan.c:562      PUSH16 RP0
.org 0x6546
    CALL 0x521C ; write_plan.c:563      CALL c_66735F6C6F6F6B7570
.org 0x6549
    ADJSP +2 ; write_plan.c:564      ADJSP +2
.org 0x654B
    STXI16 [RP3+8],RP0 ; write_plan.c:565      STXI16 [RP3+8],RP0
.org 0x654E
    LDXI16 RP0,[RP3+8] ; write_plan.c:567      LDXI16 RP0,[RP3+8]
.org 0x6551
    OR R0,R1 ; write_plan.c:568      OR R0,R1
.org 0x6553
    LDI16 RP0,0x0000 ; write_plan.c:569      LDI16 RP0,0
.org 0x6557
    BNE +2 ; write_plan.c:570      BNE +2
.org 0x6559
    INC16 RP0 ; write_plan.c:571      INC16 RP0
.org 0x655B
    OR R0,R1 ; write_plan.c:572      OR R0,R1
.org 0x655D
    BEQ +29 ; write_plan.c:573      BEQ L_83
.org 0x655F
    LD R0,[0x8505] ; write_plan.c:575      LD R0,[c_66735F7265706C616365]
.org 0x6563
    LDI R1,0x00 ; write_plan.c:576      LDI R1,0
.org 0x6566
    OR R0,R1 ; write_plan.c:577      OR R0,R1
.org 0x6568
    LDI16 RP0,0x0000 ; write_plan.c:578      LDI16 RP0,0
.org 0x656C
    BNE +2 ; write_plan.c:579      BNE +2
.org 0x656E
    INC16 RP0 ; write_plan.c:580      INC16 RP0
.org 0x6570
    OR R0,R1 ; write_plan.c:581      OR R0,R1
.org 0x6572
    LDI16 RP0,0x0000 ; write_plan.c:582      LDI16 RP0,0
.org 0x6576
    BEQ +2 ; write_plan.c:583      BEQ +2
.org 0x6578
    INC16 RP0 ; write_plan.c:584      INC16 RP0
.org 0x657A
    JR +4 ; write_plan.c:585      JR L_84
.org 0x657C
    LDI16 RP0,0x0000 ; write_plan.c:587      LDI16 RP0,0
.org 0x6580
    OR R0,R1 ; write_plan.c:589      OR R0,R1
.org 0x6582
    BEQ +7 ; write_plan.c:590      BEQ L_81
.org 0x6584
    LDI16 RP0,0x7401 ; write_plan.c:592      LDI16 RP0,0x7401
.org 0x6588
    JMP 0x6C8C ; write_plan.c:593      JMP L_43
.org 0x658B
    LD R0,[0x8505] ; write_plan.c:596      LD R0,[c_66735F7265706C616365]
.org 0x658F
    LDI R1,0x00 ; write_plan.c:597      LDI R1,0
.org 0x6592
    OR R0,R1 ; write_plan.c:598      OR R0,R1
.org 0x6594
    BEQ +70 ; write_plan.c:599      BEQ L_85
.org 0x6596
    LDXI16 RP0,[RP3+8] ; write_plan.c:602      LDXI16 RP0,[RP3+8]
.org 0x6599
    OR R0,R1 ; write_plan.c:603      OR R0,R1
.org 0x659B
    BEQ +6 ; write_plan.c:604      BEQ L_88
.org 0x659D
    LDXI16 RP0,[RP3+8] ; write_plan.c:606      LDXI16 RP0,[RP3+8]
.org 0x65A0
    JMP 0x6C8C ; write_plan.c:607      JMP L_43
.org 0x65A3
    LD16 RP0,[0x84E2] ; write_plan.c:610      LD16 RP0,[c_66735F666F756E645F73697A655F6869]
.org 0x65A7
    OR R0,R1 ; write_plan.c:611      OR R0,R1
.org 0x65A9
    BNE +32 ; write_plan.c:612      BNE L_92
.org 0x65AB
    LD16 RP0,[0x84E0] ; write_plan.c:614      LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
.org 0x65AF
    LDI16 RP1,0x10F0 ; write_plan.c:615      LDI16 RP1,0x10F0
.org 0x65B3
    CMP16 RP0,RP1 ; write_plan.c:616      CMP16 RP0,RP1
.org 0x65B5
    LDI16 RP0,0x0001 ; write_plan.c:617      LDI16 RP0,1
.org 0x65B9
    BNE +4 ; write_plan.c:618      BNE +4
.org 0x65BB
    LDI16 RP0,0x0000 ; write_plan.c:619      LDI16 RP0,0
.org 0x65BF
    OR R0,R1 ; write_plan.c:620      OR R0,R1
.org 0x65C1
    LDI16 RP0,0x0000 ; write_plan.c:621      LDI16 RP0,0
.org 0x65C5
    BEQ +2 ; write_plan.c:622      BEQ +2
.org 0x65C7
    INC16 RP0 ; write_plan.c:623      INC16 RP0
.org 0x65C9
    JR +4 ; write_plan.c:624      JR L_93
.org 0x65CB
    LDI16 RP0,0x0001 ; write_plan.c:626      LDI16 RP0,1
.org 0x65CF
    OR R0,R1 ; write_plan.c:628      OR R0,R1
.org 0x65D1
    BEQ +7 ; write_plan.c:629      BEQ L_90
.org 0x65D3
    LDI16 RP0,0x7405 ; write_plan.c:631      LDI16 RP0,0x7405
.org 0x65D7
    JMP 0x6C8C ; write_plan.c:632      JMP L_43
.org 0x65DA
    JR +17 ; write_plan.c:635      JR L_86
.org 0x65DC
    LDXI16 RP0,[RP3+8] ; write_plan.c:638      LDXI16 RP0,[RP3+8]
.org 0x65DF
    LDI16 RP1,0x7203 ; write_plan.c:639      LDI16 RP1,0x7203
.org 0x65E3
    CMP16 RP0,RP1 ; write_plan.c:640      CMP16 RP0,RP1
.org 0x65E5
    BEQ +6 ; write_plan.c:641      BEQ L_94
.org 0x65E7
    LDXI16 RP0,[RP3+8] ; write_plan.c:643      LDXI16 RP0,[RP3+8]
.org 0x65EA
    JMP 0x6C8C ; write_plan.c:644      JMP L_43
.org 0x65ED
    LDI16 RP0,0x0462 ; write_plan.c:648      LDI16 RP0,0x0462
.org 0x65F1
    PUSH16 RP0 ; write_plan.c:649      PUSH16 RP0
.org 0x65F3
    LDI16 RP0,0x0000 ; write_plan.c:650      LDI16 RP0,0x0000
.org 0x65F7
    PUSH16 RP0 ; write_plan.c:651      PUSH16 RP0
.org 0x65F9
    LDI16 RP0,0x82D6 ; write_plan.c:652      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x65FD
    PUSH16 RP0 ; write_plan.c:653      PUSH16 RP0
.org 0x65FF
    CALL 0x4ECE ; write_plan.c:654      CALL c_66735F73645F72656164
.org 0x6602
    ADJSP +6 ; write_plan.c:655      ADJSP +6
.org 0x6604
    STXI16 [RP3+8],RP0 ; write_plan.c:656      STXI16 [RP3+8],RP0
.org 0x6607
    LDXI16 RP0,[RP3+8] ; write_plan.c:657      LDXI16 RP0,[RP3+8]
.org 0x660A
    OR R0,R1 ; write_plan.c:658      OR R0,R1
.org 0x660C
    BEQ +6 ; write_plan.c:659      BEQ L_96
.org 0x660E
    LDXI16 RP0,[RP3+8] ; write_plan.c:661      LDXI16 RP0,[RP3+8]
.org 0x6611
    JMP 0x6C8C ; write_plan.c:662      JMP L_43
.org 0x6614
    LD R0,[0x8505] ; write_plan.c:665      LD R0,[c_66735F7265706C616365]
.org 0x6618
    LDI R1,0x00 ; write_plan.c:666      LDI R1,0
.org 0x661B
    OR R0,R1 ; write_plan.c:667      OR R0,R1
.org 0x661D
    BNE +3 ; write_plan.c:668      BNE +3
.org 0x661F
    JMP 0x6712 ; write_plan.c:669      JMP L_98
.org 0x6622
    LDI16 RP0,0x82D6 ; write_plan.c:671      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6626
    PUSH16 RP0 ; write_plan.c:672      PUSH16 RP0
.org 0x6628
    LDXI16 RP0,[RP3+0] ; write_plan.c:673      LDXI16 RP0,[RP3+0]
.org 0x662B
    PUSH16 RP0 ; write_plan.c:674      PUSH16 RP0
.org 0x662D
    CALL 0x50E1 ; write_plan.c:675      CALL c_66735F6469725F7363616E
.org 0x6630
    ADJSP +4 ; write_plan.c:676      ADJSP +4
.org 0x6632
    STXI16 [RP3+14],RP0 ; write_plan.c:677      STXI16 [RP3+14],RP0
.org 0x6635
    LDXI16 RP0,[RP3+14] ; write_plan.c:679      LDXI16 RP0,[RP3+14]
.org 0x6638
    LDI16 RP1,0x0200 ; write_plan.c:680      LDI16 RP1,0x0200
.org 0x663C
    CMP16 RP0,RP1 ; write_plan.c:681      CMP16 RP0,RP1
.org 0x663E
    BHS +54 ; write_plan.c:682      BHS L_103
.org 0x6640
    LDI16 RP0,0x82D6 ; write_plan.c:684      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6644
    PUSH16 RP0 ; write_plan.c:685      PUSH16 RP0
.org 0x6646
    LDXI16 RP0,[RP3+14] ; write_plan.c:686      LDXI16 RP0,[RP3+14]
.org 0x6649
    LDI16 RP1,0x000B ; write_plan.c:687      LDI16 RP1,0x000B
.org 0x664D
    ADD16 RP0,RP1 ; write_plan.c:688      ADD16 RP0,RP1
.org 0x664F
    MOV16 RP1,RP0 ; write_plan.c:689      MOV16 RP1,RP0
.org 0x6651
    POP16 RP0 ; write_plan.c:690      POP16 RP0
.org 0x6653
    ADD16 RP0,RP1 ; write_plan.c:691      ADD16 RP0,RP1
.org 0x6655
    LDX R0,[RP0] ; write_plan.c:692      LDX R0,[RP0]
.org 0x6657
    LDI R1,0x00 ; write_plan.c:693      LDI R1,0
.org 0x665A
    LDI16 RP1,0x0020 ; write_plan.c:694      LDI16 RP1,0x0020
.org 0x665E
    CMP16 RP0,RP1 ; write_plan.c:695      CMP16 RP0,RP1
.org 0x6660
    LDI16 RP0,0x0001 ; write_plan.c:696      LDI16 RP0,1
.org 0x6664
    BNE +4 ; write_plan.c:697      BNE +4
.org 0x6666
    LDI16 RP0,0x0000 ; write_plan.c:698      LDI16 RP0,0
.org 0x666A
    OR R0,R1 ; write_plan.c:699      OR R0,R1
.org 0x666C
    LDI16 RP0,0x0000 ; write_plan.c:700      LDI16 RP0,0
.org 0x6670
    BEQ +2 ; write_plan.c:701      BEQ +2
.org 0x6672
    INC16 RP0 ; write_plan.c:702      INC16 RP0
.org 0x6674
    JR +4 ; write_plan.c:703      JR L_104
.org 0x6676
    LDI16 RP0,0x0001 ; write_plan.c:705      LDI16 RP0,1
.org 0x667A
    OR R0,R1 ; write_plan.c:707      OR R0,R1
.org 0x667C
    BEQ +7 ; write_plan.c:708      BEQ L_101
.org 0x667E
    LDI16 RP0,0x7405 ; write_plan.c:710      LDI16 RP0,0x7405
.org 0x6682
    JMP 0x6C8C ; write_plan.c:711      JMP L_43
.org 0x6685
    LDXI16 RP0,[RP3+14] ; write_plan.c:714      LDXI16 RP0,[RP3+14]
.org 0x6688
    OR R0,R1 ; write_plan.c:715      OR R0,R1
.org 0x668A
    BEQ +54 ; write_plan.c:716      BEQ L_109
.org 0x668C
    LDI16 RP0,0x82D6 ; write_plan.c:718      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6690
    PUSH16 RP0 ; write_plan.c:719      PUSH16 RP0
.org 0x6692
    LDXI16 RP0,[RP3+14] ; write_plan.c:720      LDXI16 RP0,[RP3+14]
.org 0x6695
    LDI16 RP1,0x0020 ; write_plan.c:721      LDI16 RP1,0x0020
.org 0x6699
    SUB16 RP0,RP1 ; write_plan.c:722      SUB16 RP0,RP1
.org 0x669B
    MOV16 RP1,RP0 ; write_plan.c:723      MOV16 RP1,RP0
.org 0x669D
    POP16 RP0 ; write_plan.c:724      POP16 RP0
.org 0x669F
    ADD16 RP0,RP1 ; write_plan.c:725      ADD16 RP0,RP1
.org 0x66A1
    LDX R0,[RP0] ; write_plan.c:726      LDX R0,[RP0]
.org 0x66A3
    LDI R1,0x00 ; write_plan.c:727      LDI R1,0
.org 0x66A6
    LDI16 RP1,0x00E5 ; write_plan.c:728      LDI16 RP1,0x00E5
.org 0x66AA
    CMP16 RP0,RP1 ; write_plan.c:729      CMP16 RP0,RP1
.org 0x66AC
    LDI16 RP0,0x0001 ; write_plan.c:730      LDI16 RP0,1
.org 0x66B0
    BNE +4 ; write_plan.c:731      BNE +4
.org 0x66B2
    LDI16 RP0,0x0000 ; write_plan.c:732      LDI16 RP0,0
.org 0x66B6
    OR R0,R1 ; write_plan.c:733      OR R0,R1
.org 0x66B8
    LDI16 RP0,0x0000 ; write_plan.c:734      LDI16 RP0,0
.org 0x66BC
    BEQ +2 ; write_plan.c:735      BEQ +2
.org 0x66BE
    INC16 RP0 ; write_plan.c:736      INC16 RP0
.org 0x66C0
    JR +4 ; write_plan.c:737      JR L_110
.org 0x66C2
    LDI16 RP0,0x0000 ; write_plan.c:739      LDI16 RP0,0
.org 0x66C6
    OR R0,R1 ; write_plan.c:741      OR R0,R1
.org 0x66C8
    BEQ +54 ; write_plan.c:742      BEQ L_107
.org 0x66CA
    LDI16 RP0,0x82D6 ; write_plan.c:744      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x66CE
    PUSH16 RP0 ; write_plan.c:745      PUSH16 RP0
.org 0x66D0
    LDXI16 RP0,[RP3+14] ; write_plan.c:746      LDXI16 RP0,[RP3+14]
.org 0x66D3
    LDI16 RP1,0x0015 ; write_plan.c:747      LDI16 RP1,0x0015
.org 0x66D7
    SUB16 RP0,RP1 ; write_plan.c:748      SUB16 RP0,RP1
.org 0x66D9
    MOV16 RP1,RP0 ; write_plan.c:749      MOV16 RP1,RP0
.org 0x66DB
    POP16 RP0 ; write_plan.c:750      POP16 RP0
.org 0x66DD
    ADD16 RP0,RP1 ; write_plan.c:751      ADD16 RP0,RP1
.org 0x66DF
    LDX R0,[RP0] ; write_plan.c:752      LDX R0,[RP0]
.org 0x66E1
    LDI R1,0x00 ; write_plan.c:753      LDI R1,0
.org 0x66E4
    LDI16 RP1,0x000F ; write_plan.c:754      LDI16 RP1,0x000F
.org 0x66E8
    CMP16 RP0,RP1 ; write_plan.c:755      CMP16 RP0,RP1
.org 0x66EA
    LDI16 RP0,0x0001 ; write_plan.c:756      LDI16 RP0,1
.org 0x66EE
    BEQ +4 ; write_plan.c:757      BEQ +4
.org 0x66F0
    LDI16 RP0,0x0000 ; write_plan.c:758      LDI16 RP0,0
.org 0x66F4
    OR R0,R1 ; write_plan.c:759      OR R0,R1
.org 0x66F6
    LDI16 RP0,0x0000 ; write_plan.c:760      LDI16 RP0,0
.org 0x66FA
    BEQ +2 ; write_plan.c:761      BEQ +2
.org 0x66FC
    INC16 RP0 ; write_plan.c:762      INC16 RP0
.org 0x66FE
    JR +4 ; write_plan.c:763      JR L_108
.org 0x6700
    LDI16 RP0,0x0000 ; write_plan.c:765      LDI16 RP0,0
.org 0x6704
    OR R0,R1 ; write_plan.c:767      OR R0,R1
.org 0x6706
    BEQ +7 ; write_plan.c:768      BEQ L_105
.org 0x6708
    LDI16 RP0,0x7405 ; write_plan.c:770      LDI16 RP0,0x7405
.org 0x670C
    JMP 0x6C8C ; write_plan.c:771      JMP L_43
.org 0x670F
    JMP 0x69FF ; write_plan.c:774      JMP L_99
.org 0x6712
    LDI16 RP0,0x0000 ; write_plan.c:777      LDI16 RP0,0x0000
.org 0x6716
    STXI16 [RP3+6],RP0 ; write_plan.c:778      STXI16 [RP3+6],RP0
.org 0x6719
    JMP 0x69F1 ; write_plan.c:779      JMP L_115
.org 0x671C
    LDI16 RP0,0x82D6 ; write_plan.c:782      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6720
    LDXI16 RP1,[RP3+6] ; write_plan.c:783      LDXI16 RP1,[RP3+6]
.org 0x6723
    ADD16 RP0,RP1 ; write_plan.c:784      ADD16 RP0,RP1
.org 0x6725
    LDX R0,[RP0] ; write_plan.c:785      LDX R0,[RP0]
.org 0x6727
    LDI R1,0x00 ; write_plan.c:786      LDI R1,0
.org 0x672A
    LDI16 RP1,0x00E5 ; write_plan.c:787      LDI16 RP1,0x00E5
.org 0x672E
    CMP16 RP0,RP1 ; write_plan.c:788      CMP16 RP0,RP1
.org 0x6730
    BNE +31 ; write_plan.c:789      BNE L_121
.org 0x6732
    LDXI16 RP0,[RP3+14] ; write_plan.c:791      LDXI16 RP0,[RP3+14]
.org 0x6735
    LDI16 RP1,0xFFFF ; write_plan.c:792      LDI16 RP1,0xFFFF
.org 0x6739
    CMP16 RP0,RP1 ; write_plan.c:793      CMP16 RP0,RP1
.org 0x673B
    LDI16 RP0,0x0001 ; write_plan.c:794      LDI16 RP0,1
.org 0x673F
    BEQ +4 ; write_plan.c:795      BEQ +4
.org 0x6741
    LDI16 RP0,0x0000 ; write_plan.c:796      LDI16 RP0,0
.org 0x6745
    OR R0,R1 ; write_plan.c:797      OR R0,R1
.org 0x6747
    LDI16 RP0,0x0000 ; write_plan.c:798      LDI16 RP0,0
.org 0x674B
    BEQ +2 ; write_plan.c:799      BEQ +2
.org 0x674D
    INC16 RP0 ; write_plan.c:800      INC16 RP0
.org 0x674F
    JR +4 ; write_plan.c:801      JR L_122
.org 0x6751
    LDI16 RP0,0x0000 ; write_plan.c:803      LDI16 RP0,0
.org 0x6755
    OR R0,R1 ; write_plan.c:805      OR R0,R1
.org 0x6757
    BNE +3 ; write_plan.c:806      BNE +3
.org 0x6759
    JMP 0x67F1 ; write_plan.c:807      JMP L_119
.org 0x675C
    LDXI16 RP0,[RP3+6] ; write_plan.c:808      LDXI16 RP0,[RP3+6]
.org 0x675F
    OR R0,R1 ; write_plan.c:809      OR R0,R1
.org 0x6761
    LDI16 RP0,0x0000 ; write_plan.c:810      LDI16 RP0,0
.org 0x6765
    BNE +2 ; write_plan.c:811      BNE +2
.org 0x6767
    INC16 RP0 ; write_plan.c:812      INC16 RP0
.org 0x6769
    OR R0,R1 ; write_plan.c:813      OR R0,R1
.org 0x676B
    BNE +54 ; write_plan.c:814      BNE L_125
.org 0x676D
    LDI16 RP0,0x82D6 ; write_plan.c:816      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6771
    PUSH16 RP0 ; write_plan.c:817      PUSH16 RP0
.org 0x6773
    LDXI16 RP0,[RP3+6] ; write_plan.c:818      LDXI16 RP0,[RP3+6]
.org 0x6776
    LDI16 RP1,0x0020 ; write_plan.c:819      LDI16 RP1,0x0020
.org 0x677A
    SUB16 RP0,RP1 ; write_plan.c:820      SUB16 RP0,RP1
.org 0x677C
    MOV16 RP1,RP0 ; write_plan.c:821      MOV16 RP1,RP0
.org 0x677E
    POP16 RP0 ; write_plan.c:822      POP16 RP0
.org 0x6780
    ADD16 RP0,RP1 ; write_plan.c:823      ADD16 RP0,RP1
.org 0x6782
    LDX R0,[RP0] ; write_plan.c:824      LDX R0,[RP0]
.org 0x6784
    LDI R1,0x00 ; write_plan.c:825      LDI R1,0
.org 0x6787
    LDI16 RP1,0x00E5 ; write_plan.c:826      LDI16 RP1,0x00E5
.org 0x678B
    CMP16 RP0,RP1 ; write_plan.c:827      CMP16 RP0,RP1
.org 0x678D
    LDI16 RP0,0x0001 ; write_plan.c:828      LDI16 RP0,1
.org 0x6791
    BEQ +4 ; write_plan.c:829      BEQ +4
.org 0x6793
    LDI16 RP0,0x0000 ; write_plan.c:830      LDI16 RP0,0
.org 0x6797
    OR R0,R1 ; write_plan.c:831      OR R0,R1
.org 0x6799
    LDI16 RP0,0x0000 ; write_plan.c:832      LDI16 RP0,0
.org 0x679D
    BEQ +2 ; write_plan.c:833      BEQ +2
.org 0x679F
    INC16 RP0 ; write_plan.c:834      INC16 RP0
.org 0x67A1
    JR +4 ; write_plan.c:835      JR L_126
.org 0x67A3
    LDI16 RP0,0x0001 ; write_plan.c:837      LDI16 RP0,1
.org 0x67A7
    OR R0,R1 ; write_plan.c:839      OR R0,R1
.org 0x67A9
    BNE +54 ; write_plan.c:840      BNE L_123
.org 0x67AB
    LDI16 RP0,0x82D6 ; write_plan.c:842      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x67AF
    PUSH16 RP0 ; write_plan.c:843      PUSH16 RP0
.org 0x67B1
    LDXI16 RP0,[RP3+6] ; write_plan.c:844      LDXI16 RP0,[RP3+6]
.org 0x67B4
    LDI16 RP1,0x0015 ; write_plan.c:845      LDI16 RP1,0x0015
.org 0x67B8
    SUB16 RP0,RP1 ; write_plan.c:846      SUB16 RP0,RP1
.org 0x67BA
    MOV16 RP1,RP0 ; write_plan.c:847      MOV16 RP1,RP0
.org 0x67BC
    POP16 RP0 ; write_plan.c:848      POP16 RP0
.org 0x67BE
    ADD16 RP0,RP1 ; write_plan.c:849      ADD16 RP0,RP1
.org 0x67C0
    LDX R0,[RP0] ; write_plan.c:850      LDX R0,[RP0]
.org 0x67C2
    LDI R1,0x00 ; write_plan.c:851      LDI R1,0
.org 0x67C5
    LDI16 RP1,0x000F ; write_plan.c:852      LDI16 RP1,0x000F
.org 0x67C9
    CMP16 RP0,RP1 ; write_plan.c:853      CMP16 RP0,RP1
.org 0x67CB
    LDI16 RP0,0x0001 ; write_plan.c:854      LDI16 RP0,1
.org 0x67CF
    BNE +4 ; write_plan.c:855      BNE +4
.org 0x67D1
    LDI16 RP0,0x0000 ; write_plan.c:856      LDI16 RP0,0
.org 0x67D5
    OR R0,R1 ; write_plan.c:857      OR R0,R1
.org 0x67D7
    LDI16 RP0,0x0000 ; write_plan.c:858      LDI16 RP0,0
.org 0x67DB
    BEQ +2 ; write_plan.c:859      BEQ +2
.org 0x67DD
    INC16 RP0 ; write_plan.c:860      INC16 RP0
.org 0x67DF
    JR +4 ; write_plan.c:861      JR L_124
.org 0x67E1
    LDI16 RP0,0x0001 ; write_plan.c:863      LDI16 RP0,1
.org 0x67E5
    OR R0,R1 ; write_plan.c:865      OR R0,R1
.org 0x67E7
    LDI16 RP0,0x0000 ; write_plan.c:866      LDI16 RP0,0
.org 0x67EB
    BEQ +2 ; write_plan.c:867      BEQ +2
.org 0x67ED
    INC16 RP0 ; write_plan.c:868      INC16 RP0
.org 0x67EF
    JR +4 ; write_plan.c:869      JR L_120
.org 0x67F1
    LDI16 RP0,0x0000 ; write_plan.c:871      LDI16 RP0,0
.org 0x67F5
    OR R0,R1 ; write_plan.c:873      OR R0,R1
.org 0x67F7
    BEQ +6 ; write_plan.c:874      BEQ L_117
.org 0x67F9
    LDXI16 RP0,[RP3+6] ; write_plan.c:876      LDXI16 RP0,[RP3+6]
.org 0x67FC
    STXI16 [RP3+14],RP0 ; write_plan.c:877      STXI16 [RP3+14],RP0
.org 0x67FF
    LDI16 RP0,0x82D6 ; write_plan.c:880      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6803
    LDXI16 RP1,[RP3+6] ; write_plan.c:881      LDXI16 RP1,[RP3+6]
.org 0x6806
    ADD16 RP0,RP1 ; write_plan.c:882      ADD16 RP0,RP1
.org 0x6808
    LDX R0,[RP0] ; write_plan.c:883      LDX R0,[RP0]
.org 0x680A
    LDI R1,0x00 ; write_plan.c:884      LDI R1,0
.org 0x680D
    OR R0,R1 ; write_plan.c:885      OR R0,R1
.org 0x680F
    LDI16 RP0,0x0000 ; write_plan.c:886      LDI16 RP0,0
.org 0x6813
    BNE +2 ; write_plan.c:887      BNE +2
.org 0x6815
    INC16 RP0 ; write_plan.c:888      INC16 RP0
.org 0x6817
    OR R0,R1 ; write_plan.c:889      OR R0,R1
.org 0x6819
    BNE +3 ; write_plan.c:890      BNE +3
.org 0x681B
    JMP 0x6931 ; write_plan.c:891      JMP L_127
.org 0x681E
    LDXI16 RP0,[RP3+14] ; write_plan.c:893      LDXI16 RP0,[RP3+14]
.org 0x6821
    LDI16 RP1,0xFFFF ; write_plan.c:894      LDI16 RP1,0xFFFF
.org 0x6825
    CMP16 RP0,RP1 ; write_plan.c:895      CMP16 RP0,RP1
.org 0x6827
    BNE +31 ; write_plan.c:896      BNE L_136
.org 0x6829
    LDXI16 RP0,[RP3+6] ; write_plan.c:898      LDXI16 RP0,[RP3+6]
.org 0x682C
    LDI16 RP1,0x01E0 ; write_plan.c:899      LDI16 RP1,0x01E0
.org 0x6830
    CMP16 RP0,RP1 ; write_plan.c:900      CMP16 RP0,RP1
.org 0x6832
    LDI16 RP0,0x0001 ; write_plan.c:901      LDI16 RP0,1
.org 0x6836
    BLO +4 ; write_plan.c:902      BLO +4
.org 0x6838
    LDI16 RP0,0x0000 ; write_plan.c:903      LDI16 RP0,0
.org 0x683C
    OR R0,R1 ; write_plan.c:904      OR R0,R1
.org 0x683E
    LDI16 RP0,0x0000 ; write_plan.c:905      LDI16 RP0,0
.org 0x6842
    BEQ +2 ; write_plan.c:906      BEQ +2
.org 0x6844
    INC16 RP0 ; write_plan.c:907      INC16 RP0
.org 0x6846
    JR +4 ; write_plan.c:908      JR L_137
.org 0x6848
    LDI16 RP0,0x0000 ; write_plan.c:910      LDI16 RP0,0
.org 0x684C
    OR R0,R1 ; write_plan.c:912      OR R0,R1
.org 0x684E
    BEQ +48 ; write_plan.c:913      BEQ L_134
.org 0x6850
    LDI16 RP0,0x82D6 ; write_plan.c:915      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6854
    PUSH16 RP0 ; write_plan.c:916      PUSH16 RP0
.org 0x6856
    LDXI16 RP0,[RP3+6] ; write_plan.c:917      LDXI16 RP0,[RP3+6]
.org 0x6859
    LDI16 RP1,0x0020 ; write_plan.c:918      LDI16 RP1,0x0020
.org 0x685D
    ADD16 RP0,RP1 ; write_plan.c:919      ADD16 RP0,RP1
.org 0x685F
    MOV16 RP1,RP0 ; write_plan.c:920      MOV16 RP1,RP0
.org 0x6861
    POP16 RP0 ; write_plan.c:921      POP16 RP0
.org 0x6863
    ADD16 RP0,RP1 ; write_plan.c:922      ADD16 RP0,RP1
.org 0x6865
    LDX R0,[RP0] ; write_plan.c:923      LDX R0,[RP0]
.org 0x6867
    LDI R1,0x00 ; write_plan.c:924      LDI R1,0
.org 0x686A
    OR R0,R1 ; write_plan.c:925      OR R0,R1
.org 0x686C
    LDI16 RP0,0x0000 ; write_plan.c:926      LDI16 RP0,0
.org 0x6870
    BNE +2 ; write_plan.c:927      BNE +2
.org 0x6872
    INC16 RP0 ; write_plan.c:928      INC16 RP0
.org 0x6874
    OR R0,R1 ; write_plan.c:929      OR R0,R1
.org 0x6876
    LDI16 RP0,0x0000 ; write_plan.c:930      LDI16 RP0,0
.org 0x687A
    BEQ +2 ; write_plan.c:931      BEQ +2
.org 0x687C
    INC16 RP0 ; write_plan.c:932      INC16 RP0
.org 0x687E
    JR +4 ; write_plan.c:933      JR L_135
.org 0x6880
    LDI16 RP0,0x0000 ; write_plan.c:935      LDI16 RP0,0
.org 0x6884
    OR R0,R1 ; write_plan.c:937      OR R0,R1
.org 0x6886
    BNE +3 ; write_plan.c:938      BNE +3
.org 0x6888
    JMP 0x6920 ; write_plan.c:939      JMP L_132
.org 0x688B
    LDXI16 RP0,[RP3+6] ; write_plan.c:940      LDXI16 RP0,[RP3+6]
.org 0x688E
    OR R0,R1 ; write_plan.c:941      OR R0,R1
.org 0x6890
    LDI16 RP0,0x0000 ; write_plan.c:942      LDI16 RP0,0
.org 0x6894
    BNE +2 ; write_plan.c:943      BNE +2
.org 0x6896
    INC16 RP0 ; write_plan.c:944      INC16 RP0
.org 0x6898
    OR R0,R1 ; write_plan.c:945      OR R0,R1
.org 0x689A
    BNE +54 ; write_plan.c:946      BNE L_140
.org 0x689C
    LDI16 RP0,0x82D6 ; write_plan.c:948      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x68A0
    PUSH16 RP0 ; write_plan.c:949      PUSH16 RP0
.org 0x68A2
    LDXI16 RP0,[RP3+6] ; write_plan.c:950      LDXI16 RP0,[RP3+6]
.org 0x68A5
    LDI16 RP1,0x0020 ; write_plan.c:951      LDI16 RP1,0x0020
.org 0x68A9
    SUB16 RP0,RP1 ; write_plan.c:952      SUB16 RP0,RP1
.org 0x68AB
    MOV16 RP1,RP0 ; write_plan.c:953      MOV16 RP1,RP0
.org 0x68AD
    POP16 RP0 ; write_plan.c:954      POP16 RP0
.org 0x68AF
    ADD16 RP0,RP1 ; write_plan.c:955      ADD16 RP0,RP1
.org 0x68B1
    LDX R0,[RP0] ; write_plan.c:956      LDX R0,[RP0]
.org 0x68B3
    LDI R1,0x00 ; write_plan.c:957      LDI R1,0
.org 0x68B6
    LDI16 RP1,0x00E5 ; write_plan.c:958      LDI16 RP1,0x00E5
.org 0x68BA
    CMP16 RP0,RP1 ; write_plan.c:959      CMP16 RP0,RP1
.org 0x68BC
    LDI16 RP0,0x0001 ; write_plan.c:960      LDI16 RP0,1
.org 0x68C0
    BEQ +4 ; write_plan.c:961      BEQ +4
.org 0x68C2
    LDI16 RP0,0x0000 ; write_plan.c:962      LDI16 RP0,0
.org 0x68C6
    OR R0,R1 ; write_plan.c:963      OR R0,R1
.org 0x68C8
    LDI16 RP0,0x0000 ; write_plan.c:964      LDI16 RP0,0
.org 0x68CC
    BEQ +2 ; write_plan.c:965      BEQ +2
.org 0x68CE
    INC16 RP0 ; write_plan.c:966      INC16 RP0
.org 0x68D0
    JR +4 ; write_plan.c:967      JR L_141
.org 0x68D2
    LDI16 RP0,0x0001 ; write_plan.c:969      LDI16 RP0,1
.org 0x68D6
    OR R0,R1 ; write_plan.c:971      OR R0,R1
.org 0x68D8
    BNE +54 ; write_plan.c:972      BNE L_138
.org 0x68DA
    LDI16 RP0,0x82D6 ; write_plan.c:974      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x68DE
    PUSH16 RP0 ; write_plan.c:975      PUSH16 RP0
.org 0x68E0
    LDXI16 RP0,[RP3+6] ; write_plan.c:976      LDXI16 RP0,[RP3+6]
.org 0x68E3
    LDI16 RP1,0x0015 ; write_plan.c:977      LDI16 RP1,0x0015
.org 0x68E7
    SUB16 RP0,RP1 ; write_plan.c:978      SUB16 RP0,RP1
.org 0x68E9
    MOV16 RP1,RP0 ; write_plan.c:979      MOV16 RP1,RP0
.org 0x68EB
    POP16 RP0 ; write_plan.c:980      POP16 RP0
.org 0x68ED
    ADD16 RP0,RP1 ; write_plan.c:981      ADD16 RP0,RP1
.org 0x68EF
    LDX R0,[RP0] ; write_plan.c:982      LDX R0,[RP0]
.org 0x68F1
    LDI R1,0x00 ; write_plan.c:983      LDI R1,0
.org 0x68F4
    LDI16 RP1,0x000F ; write_plan.c:984      LDI16 RP1,0x000F
.org 0x68F8
    CMP16 RP0,RP1 ; write_plan.c:985      CMP16 RP0,RP1
.org 0x68FA
    LDI16 RP0,0x0001 ; write_plan.c:986      LDI16 RP0,1
.org 0x68FE
    BNE +4 ; write_plan.c:987      BNE +4
.org 0x6900
    LDI16 RP0,0x0000 ; write_plan.c:988      LDI16 RP0,0
.org 0x6904
    OR R0,R1 ; write_plan.c:989      OR R0,R1
.org 0x6906
    LDI16 RP0,0x0000 ; write_plan.c:990      LDI16 RP0,0
.org 0x690A
    BEQ +2 ; write_plan.c:991      BEQ +2
.org 0x690C
    INC16 RP0 ; write_plan.c:992      INC16 RP0
.org 0x690E
    JR +4 ; write_plan.c:993      JR L_139
.org 0x6910
    LDI16 RP0,0x0001 ; write_plan.c:995      LDI16 RP0,1
.org 0x6914
    OR R0,R1 ; write_plan.c:997      OR R0,R1
.org 0x6916
    LDI16 RP0,0x0000 ; write_plan.c:998      LDI16 RP0,0
.org 0x691A
    BEQ +2 ; write_plan.c:999      BEQ +2
.org 0x691C
    INC16 RP0 ; write_plan.c:1000      INC16 RP0
.org 0x691E
    JR +4 ; write_plan.c:1001      JR L_133
.org 0x6920
    LDI16 RP0,0x0000 ; write_plan.c:1003      LDI16 RP0,0
.org 0x6924
    OR R0,R1 ; write_plan.c:1005      OR R0,R1
.org 0x6926
    BEQ +6 ; write_plan.c:1006      BEQ L_130
.org 0x6928
    LDXI16 RP0,[RP3+6] ; write_plan.c:1008      LDXI16 RP0,[RP3+6]
.org 0x692B
    STXI16 [RP3+14],RP0 ; write_plan.c:1009      STXI16 [RP3+14],RP0
.org 0x692E
    JMP 0x69FF ; write_plan.c:1012      JMP L_114
.org 0x6931
    LDI16 RP0,0x82D6 ; write_plan.c:1016      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6935
    LDXI16 RP1,[RP3+6] ; write_plan.c:1017      LDXI16 RP1,[RP3+6]
.org 0x6938
    ADD16 RP0,RP1 ; write_plan.c:1018      ADD16 RP0,RP1
.org 0x693A
    LDX R0,[RP0] ; write_plan.c:1019      LDX R0,[RP0]
.org 0x693C
    LDI R1,0x00 ; write_plan.c:1020      LDI R1,0
.org 0x693F
    LDI16 RP1,0x00E5 ; write_plan.c:1021      LDI16 RP1,0x00E5
.org 0x6943
    CMP16 RP0,RP1 ; write_plan.c:1022      CMP16 RP0,RP1
.org 0x6945
    BEQ +54 ; write_plan.c:1023      BEQ L_144
.org 0x6947
    LDI16 RP0,0x82D6 ; write_plan.c:1025      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x694B
    PUSH16 RP0 ; write_plan.c:1026      PUSH16 RP0
.org 0x694D
    LDXI16 RP0,[RP3+6] ; write_plan.c:1027      LDXI16 RP0,[RP3+6]
.org 0x6950
    LDI16 RP1,0x000B ; write_plan.c:1028      LDI16 RP1,0x000B
.org 0x6954
    ADD16 RP0,RP1 ; write_plan.c:1029      ADD16 RP0,RP1
.org 0x6956
    MOV16 RP1,RP0 ; write_plan.c:1030      MOV16 RP1,RP0
.org 0x6958
    POP16 RP0 ; write_plan.c:1031      POP16 RP0
.org 0x695A
    ADD16 RP0,RP1 ; write_plan.c:1032      ADD16 RP0,RP1
.org 0x695C
    LDX R0,[RP0] ; write_plan.c:1033      LDX R0,[RP0]
.org 0x695E
    LDI R1,0x00 ; write_plan.c:1034      LDI R1,0
.org 0x6961
    LDI16 RP1,0x000F ; write_plan.c:1035      LDI16 RP1,0x000F
.org 0x6965
    CMP16 RP0,RP1 ; write_plan.c:1036      CMP16 RP0,RP1
.org 0x6967
    LDI16 RP0,0x0001 ; write_plan.c:1037      LDI16 RP0,1
.org 0x696B
    BNE +4 ; write_plan.c:1038      BNE +4
.org 0x696D
    LDI16 RP0,0x0000 ; write_plan.c:1039      LDI16 RP0,0
.org 0x6971
    OR R0,R1 ; write_plan.c:1040      OR R0,R1
.org 0x6973
    LDI16 RP0,0x0000 ; write_plan.c:1041      LDI16 RP0,0
.org 0x6977
    BEQ +2 ; write_plan.c:1042      BEQ +2
.org 0x6979
    INC16 RP0 ; write_plan.c:1043      INC16 RP0
.org 0x697B
    JR +4 ; write_plan.c:1044      JR L_145
.org 0x697D
    LDI16 RP0,0x0000 ; write_plan.c:1046      LDI16 RP0,0
.org 0x6981
    OR R0,R1 ; write_plan.c:1048      OR R0,R1
.org 0x6983
    BEQ +96 ; write_plan.c:1049      BEQ L_142
.org 0x6985
    LDI16 RP0,0x0000 ; write_plan.c:1052      LDI16 RP0,0x0000
.org 0x6989
    STXI16 [RP3+4],RP0 ; write_plan.c:1053      STXI16 [RP3+4],RP0
.org 0x698C
    JR +58 ; write_plan.c:1054      JR L_151
.org 0x698E
    LDI16 RP0,0x82D6 ; write_plan.c:1056      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6992
    PUSH16 RP0 ; write_plan.c:1057      PUSH16 RP0
.org 0x6994
    LDXI16 RP0,[RP3+6] ; write_plan.c:1058      LDXI16 RP0,[RP3+6]
.org 0x6997
    LDXI16 RP1,[RP3+4] ; write_plan.c:1059      LDXI16 RP1,[RP3+4]
.org 0x699A
    ADD16 RP0,RP1 ; write_plan.c:1060      ADD16 RP0,RP1
.org 0x699C
    MOV16 RP1,RP0 ; write_plan.c:1061      MOV16 RP1,RP0
.org 0x699E
    POP16 RP0 ; write_plan.c:1062      POP16 RP0
.org 0x69A0
    ADD16 RP0,RP1 ; write_plan.c:1063      ADD16 RP0,RP1
.org 0x69A2
    LDX R0,[RP0] ; write_plan.c:1064      LDX R0,[RP0]
.org 0x69A4
    LDI R1,0x00 ; write_plan.c:1065      LDI R1,0
.org 0x69A7
    PUSH16 RP0 ; write_plan.c:1066      PUSH16 RP0
.org 0x69A9
    LDXI16 RP0,[RP3+0] ; write_plan.c:1067      LDXI16 RP0,[RP3+0]
.org 0x69AC
    LDXI16 RP1,[RP3+4] ; write_plan.c:1068      LDXI16 RP1,[RP3+4]
.org 0x69AF
    ADD16 RP0,RP1 ; write_plan.c:1069      ADD16 RP0,RP1
.org 0x69B1
    LDX R0,[RP0] ; write_plan.c:1070      LDX R0,[RP0]
.org 0x69B3
    LDI R1,0x00 ; write_plan.c:1071      LDI R1,0
.org 0x69B6
    MOV16 RP1,RP0 ; write_plan.c:1072      MOV16 RP1,RP0
.org 0x69B8
    POP16 RP0 ; write_plan.c:1073      POP16 RP0
.org 0x69BA
    CMP16 RP0,RP1 ; write_plan.c:1074      CMP16 RP0,RP1
.org 0x69BC
    BEQ +2 ; write_plan.c:1075      BEQ L_152
.org 0x69BE
    JR +19 ; write_plan.c:1077      JR L_150
.org 0x69C0
    LDXI16 RP0,[RP3+4] ; write_plan.c:1080      LDXI16 RP0,[RP3+4]
.org 0x69C3
    INC16 RP0 ; write_plan.c:1081      INC16 RP0
.org 0x69C5
    STXI16 [RP3+4],RP0 ; write_plan.c:1082      STXI16 [RP3+4],RP0
.org 0x69C8
    LDXI16 RP0,[RP3+4] ; write_plan.c:1084      LDXI16 RP0,[RP3+4]
.org 0x69CB
    LDI16 RP1,0x000B ; write_plan.c:1085      LDI16 RP1,0x000B
.org 0x69CF
    CMP16 RP0,RP1 ; write_plan.c:1086      CMP16 RP0,RP1
.org 0x69D1
    BLO -69 ; write_plan.c:1087      BLO L_148
.org 0x69D3
    LDXI16 RP0,[RP3+4] ; write_plan.c:1092      LDXI16 RP0,[RP3+4]
.org 0x69D6
    LDI16 RP1,0x000B ; write_plan.c:1093      LDI16 RP1,0x000B
.org 0x69DA
    CMP16 RP0,RP1 ; write_plan.c:1094      CMP16 RP0,RP1
.org 0x69DC
    BNE +7 ; write_plan.c:1095      BNE L_154
.org 0x69DE
    LDI16 RP0,0x7401 ; write_plan.c:1097      LDI16 RP0,0x7401
.org 0x69E2
    JMP 0x6C8C ; write_plan.c:1098      JMP L_43
.org 0x69E5
    LDXI16 RP0,[RP3+6] ; write_plan.c:1105      LDXI16 RP0,[RP3+6]
.org 0x69E8
    LDI16 RP1,0x0020 ; write_plan.c:1106      LDI16 RP1,0x0020
.org 0x69EC
    ADD16 RP0,RP1 ; write_plan.c:1107      ADD16 RP0,RP1
.org 0x69EE
    STXI16 [RP3+6],RP0 ; write_plan.c:1108      STXI16 [RP3+6],RP0
.org 0x69F1
    LDXI16 RP0,[RP3+6] ; write_plan.c:1110      LDXI16 RP0,[RP3+6]
.org 0x69F4
    LDI16 RP1,0x0200 ; write_plan.c:1111      LDI16 RP1,0x0200
.org 0x69F8
    CMP16 RP0,RP1 ; write_plan.c:1112      CMP16 RP0,RP1
.org 0x69FA
    BHS +3 ; write_plan.c:1113      BHS +3
.org 0x69FC
    JMP 0x671C ; write_plan.c:1114      JMP L_112
.org 0x69FF
    LDXI16 RP0,[RP3+14] ; write_plan.c:1119      LDXI16 RP0,[RP3+14]
.org 0x6A02
    LDI16 RP1,0xFFFF ; write_plan.c:1120      LDI16 RP1,0xFFFF
.org 0x6A06
    CMP16 RP0,RP1 ; write_plan.c:1121      CMP16 RP0,RP1
.org 0x6A08
    BNE +7 ; write_plan.c:1122      BNE L_156
.org 0x6A0A
    LDI16 RP0,0x7402 ; write_plan.c:1124      LDI16 RP0,0x7402
.org 0x6A0E
    JMP 0x6C8C ; write_plan.c:1125      JMP L_43
.org 0x6A11
    LDI16 RP0,0x0000 ; write_plan.c:1128      LDI16 RP0,0x0000
.org 0x6A15
    STXI16 [RP3+12],RP0 ; write_plan.c:1129      STXI16 [RP3+12],RP0
.org 0x6A18
    JMP 0x6C74 ; write_plan.c:1130      JMP L_162
.org 0x6A1B
    LDI16 RP0,0x0060 ; write_plan.c:1133      LDI16 RP0,0x0060
.org 0x6A1F
    LDXI16 RP1,[RP3+12] ; write_plan.c:1134      LDXI16 RP1,[RP3+12]
.org 0x6A22
    ADD16 RP0,RP1 ; write_plan.c:1135      ADD16 RP0,RP1
.org 0x6A24
    PUSH16 RP0 ; write_plan.c:1136      PUSH16 RP0
.org 0x6A26
    LDI16 RP0,0x0000 ; write_plan.c:1137      LDI16 RP0,0x0000
.org 0x6A2A
    PUSH16 RP0 ; write_plan.c:1138      PUSH16 RP0
.org 0x6A2C
    LDI16 RP0,0x82D6 ; write_plan.c:1139      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6A30
    PUSH16 RP0 ; write_plan.c:1140      PUSH16 RP0
.org 0x6A32
    CALL 0x4ECE ; write_plan.c:1141      CALL c_66735F73645F72656164
.org 0x6A35
    ADJSP +6 ; write_plan.c:1142      ADJSP +6
.org 0x6A37
    STXI16 [RP3+8],RP0 ; write_plan.c:1143      STXI16 [RP3+8],RP0
.org 0x6A3A
    LDXI16 RP0,[RP3+8] ; write_plan.c:1144      LDXI16 RP0,[RP3+8]
.org 0x6A3D
    OR R0,R1 ; write_plan.c:1145      OR R0,R1
.org 0x6A3F
    BEQ +6 ; write_plan.c:1146      BEQ L_164
.org 0x6A41
    LDXI16 RP0,[RP3+8] ; write_plan.c:1148      LDXI16 RP0,[RP3+8]
.org 0x6A44
    JMP 0x6C8C ; write_plan.c:1149      JMP L_43
.org 0x6A47
    LDI16 RP0,0x0000 ; write_plan.c:1152      LDI16 RP0,0x0000
.org 0x6A4B
    STXI16 [RP3+2],RP0 ; write_plan.c:1153      STXI16 [RP3+2],RP0
.org 0x6A4E
    JR +30 ; write_plan.c:1154      JR L_170
.org 0x6A50
    LDI16 RP0,0x8518 ; write_plan.c:1156      LDI16 RP0,g_free_map_41
.org 0x6A54
    LDXI16 RP1,[RP3+2] ; write_plan.c:1157      LDXI16 RP1,[RP3+2]
.org 0x6A57
    ADD16 RP0,RP1 ; write_plan.c:1158      ADD16 RP0,RP1
.org 0x6A59
    PUSH16 RP0 ; write_plan.c:1159      PUSH16 RP0
.org 0x6A5B
    LDI16 RP0,0x0000 ; write_plan.c:1160      LDI16 RP0,0x0000
.org 0x6A5F
    LDI R1,0x00 ; write_plan.c:1161      LDI R1,0
.org 0x6A62
    POP16 RP1 ; write_plan.c:1162      POP16 RP1
.org 0x6A64
    STX [RP1],R0 ; write_plan.c:1163      STX [RP1],R0
.org 0x6A66
    LDXI16 RP0,[RP3+2] ; write_plan.c:1165      LDXI16 RP0,[RP3+2]
.org 0x6A69
    INC16 RP0 ; write_plan.c:1166      INC16 RP0
.org 0x6A6B
    STXI16 [RP3+2],RP0 ; write_plan.c:1167      STXI16 [RP3+2],RP0
.org 0x6A6E
    LDXI16 RP0,[RP3+2] ; write_plan.c:1169      LDXI16 RP0,[RP3+2]
.org 0x6A71
    LDI16 RP1,0x0010 ; write_plan.c:1170      LDI16 RP1,0x0010
.org 0x6A75
    CMP16 RP0,RP1 ; write_plan.c:1171      CMP16 RP0,RP1
.org 0x6A77
    BLO -41 ; write_plan.c:1172      BLO L_167
.org 0x6A79
    LDI16 RP0,0x0000 ; write_plan.c:1177      LDI16 RP0,0x0000
.org 0x6A7D
    STXI16 [RP3+2],RP0 ; write_plan.c:1178      STXI16 [RP3+2],RP0
.org 0x6A80
    JR +113 ; write_plan.c:1179      JR L_175
.org 0x6A82
    LDXI16 RP0,[RP3+2] ; write_plan.c:1181      LDXI16 RP0,[RP3+2]
.org 0x6A85
    SHL R0 ; write_plan.c:1182      SHL R0
.org 0x6A87
    RCL R1 ; write_plan.c:1183      RCL R1
.org 0x6A89
    SHL R0 ; write_plan.c:1184      SHL R0
.org 0x6A8B
    RCL R1 ; write_plan.c:1185      RCL R1
.org 0x6A8D
    PUSH16 RP0 ; write_plan.c:1186      PUSH16 RP0
.org 0x6A8F
    CALL 0x6279 ; write_plan.c:1187      CALL fn_is_free_17
.org 0x6A92
    ADJSP +2 ; write_plan.c:1188      ADJSP +2
.org 0x6A94
    OR R0,R1 ; write_plan.c:1189      OR R0,R1
.org 0x6A96
    BEQ +83 ; write_plan.c:1190      BEQ L_176
.org 0x6A98
    LDI16 RP0,0x8518 ; write_plan.c:1192      LDI16 RP0,g_free_map_41
.org 0x6A9C
    PUSH16 RP0 ; write_plan.c:1193      PUSH16 RP0
.org 0x6A9E
    LDXI16 RP0,[RP3+2] ; write_plan.c:1194      LDXI16 RP0,[RP3+2]
.org 0x6AA1
    SHR R1 ; write_plan.c:1195      SHR R1
.org 0x6AA3
    RCR R0 ; write_plan.c:1196      RCR R0
.org 0x6AA5
    SHR R1 ; write_plan.c:1197      SHR R1
.org 0x6AA7
    RCR R0 ; write_plan.c:1198      RCR R0
.org 0x6AA9
    SHR R1 ; write_plan.c:1199      SHR R1
.org 0x6AAB
    RCR R0 ; write_plan.c:1200      RCR R0
.org 0x6AAD
    MOV16 RP1,RP0 ; write_plan.c:1201      MOV16 RP1,RP0
.org 0x6AAF
    POP16 RP0 ; write_plan.c:1202      POP16 RP0
.org 0x6AB1
    ADD16 RP0,RP1 ; write_plan.c:1203      ADD16 RP0,RP1
.org 0x6AB3
    PUSH16 RP0 ; write_plan.c:1204      PUSH16 RP0
.org 0x6AB5
    LDX R0,[RP0] ; write_plan.c:1205      LDX R0,[RP0]
.org 0x6AB7
    LDI R1,0x00 ; write_plan.c:1206      LDI R1,0
.org 0x6ABA
    PUSH16 RP0 ; write_plan.c:1207      PUSH16 RP0
.org 0x6ABC
    LDI16 RP0,0x0001 ; write_plan.c:1208      LDI16 RP0,0x0001
.org 0x6AC0
    PUSH16 RP0 ; write_plan.c:1209      PUSH16 RP0
.org 0x6AC2
    LDXI16 RP0,[RP3+2] ; write_plan.c:1210      LDXI16 RP0,[RP3+2]
.org 0x6AC5
    ANDI R0,0x07 ; write_plan.c:1211      ANDI R0,7
.org 0x6AC8
    LDI R1,0x00 ; write_plan.c:1212      LDI R1,0
.org 0x6ACB
    MOV16 RP1,RP0 ; write_plan.c:1213      MOV16 RP1,RP0
.org 0x6ACD
    POP16 RP0 ; write_plan.c:1214      POP16 RP0
.org 0x6ACF
    ANDI R2,0x0F ; write_plan.c:1215      ANDI R2,15
.org 0x6AD2
    BEQ +8 ; write_plan.c:1216      BEQ L_179
.org 0x6AD4
    SHL R0 ; write_plan.c:1218      SHL R0
.org 0x6AD6
    RCL R1 ; write_plan.c:1219      RCL R1
.org 0x6AD8
    DEC R2 ; write_plan.c:1220      DEC R2
.org 0x6ADA
    BNE -8 ; write_plan.c:1221      BNE L_178
.org 0x6ADC
    MOV16 RP1,RP0 ; write_plan.c:1223      MOV16 RP1,RP0
.org 0x6ADE
    POP16 RP0 ; write_plan.c:1224      POP16 RP0
.org 0x6AE0
    OR R0,R2 ; write_plan.c:1225      OR R0,R2
.org 0x6AE2
    OR R1,R3 ; write_plan.c:1226      OR R1,R3
.org 0x6AE4
    LDI R1,0x00 ; write_plan.c:1227      LDI R1,0
.org 0x6AE7
    POP16 RP1 ; write_plan.c:1228      POP16 RP1
.org 0x6AE9
    STX [RP1],R0 ; write_plan.c:1229      STX [RP1],R0
.org 0x6AEB
    LDXI16 RP0,[RP3+2] ; write_plan.c:1232      LDXI16 RP0,[RP3+2]
.org 0x6AEE
    INC16 RP0 ; write_plan.c:1233      INC16 RP0
.org 0x6AF0
    STXI16 [RP3+2],RP0 ; write_plan.c:1234      STXI16 [RP3+2],RP0
.org 0x6AF3
    LDXI16 RP0,[RP3+2] ; write_plan.c:1236      LDXI16 RP0,[RP3+2]
.org 0x6AF6
    LDI16 RP1,0x0080 ; write_plan.c:1237      LDI16 RP1,0x0080
.org 0x6AFA
    CMP16 RP0,RP1 ; write_plan.c:1238      CMP16 RP0,RP1
.org 0x6AFC
    BLO -124 ; write_plan.c:1239      BLO L_172
.org 0x6AFE
    LDI16 RP0,0x0261 ; write_plan.c:1244      LDI16 RP0,0x0261
.org 0x6B02
    LDXI16 RP1,[RP3+12] ; write_plan.c:1245      LDXI16 RP1,[RP3+12]
.org 0x6B05
    ADD16 RP0,RP1 ; write_plan.c:1246      ADD16 RP0,RP1
.org 0x6B07
    PUSH16 RP0 ; write_plan.c:1247      PUSH16 RP0
.org 0x6B09
    LDI16 RP0,0x0000 ; write_plan.c:1248      LDI16 RP0,0x0000
.org 0x6B0D
    PUSH16 RP0 ; write_plan.c:1249      PUSH16 RP0
.org 0x6B0F
    LDI16 RP0,0x82D6 ; write_plan.c:1250      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6B13
    PUSH16 RP0 ; write_plan.c:1251      PUSH16 RP0
.org 0x6B15
    CALL 0x4ECE ; write_plan.c:1252      CALL c_66735F73645F72656164
.org 0x6B18
    ADJSP +6 ; write_plan.c:1253      ADJSP +6
.org 0x6B1A
    STXI16 [RP3+8],RP0 ; write_plan.c:1254      STXI16 [RP3+8],RP0
.org 0x6B1D
    LDXI16 RP0,[RP3+8] ; write_plan.c:1255      LDXI16 RP0,[RP3+8]
.org 0x6B20
    OR R0,R1 ; write_plan.c:1256      OR R0,R1
.org 0x6B22
    BEQ +6 ; write_plan.c:1257      BEQ L_180
.org 0x6B24
    LDXI16 RP0,[RP3+8] ; write_plan.c:1259      LDXI16 RP0,[RP3+8]
.org 0x6B27
    JMP 0x6C8C ; write_plan.c:1260      JMP L_43
.org 0x6B2A
    LDI16 RP0,0x0000 ; write_plan.c:1263      LDI16 RP0,0x0000
.org 0x6B2E
    STXI16 [RP3+2],RP0 ; write_plan.c:1264      STXI16 [RP3+2],RP0
.org 0x6B31
    JMP 0x6C46 ; write_plan.c:1265      JMP L_186
.org 0x6B34
    LDI16 RP0,0x8518 ; write_plan.c:1268      LDI16 RP0,g_free_map_41
.org 0x6B38
    PUSH16 RP0 ; write_plan.c:1269      PUSH16 RP0
.org 0x6B3A
    LDXI16 RP0,[RP3+2] ; write_plan.c:1270      LDXI16 RP0,[RP3+2]
.org 0x6B3D
    SHR R1 ; write_plan.c:1271      SHR R1
.org 0x6B3F
    RCR R0 ; write_plan.c:1272      RCR R0
.org 0x6B41
    SHR R1 ; write_plan.c:1273      SHR R1
.org 0x6B43
    RCR R0 ; write_plan.c:1274      RCR R0
.org 0x6B45
    SHR R1 ; write_plan.c:1275      SHR R1
.org 0x6B47
    RCR R0 ; write_plan.c:1276      RCR R0
.org 0x6B49
    MOV16 RP1,RP0 ; write_plan.c:1277      MOV16 RP1,RP0
.org 0x6B4B
    POP16 RP0 ; write_plan.c:1278      POP16 RP0
.org 0x6B4D
    ADD16 RP0,RP1 ; write_plan.c:1279      ADD16 RP0,RP1
.org 0x6B4F
    LDX R0,[RP0] ; write_plan.c:1280      LDX R0,[RP0]
.org 0x6B51
    LDI R1,0x00 ; write_plan.c:1281      LDI R1,0
.org 0x6B54
    PUSH16 RP0 ; write_plan.c:1282      PUSH16 RP0
.org 0x6B56
    LDXI16 RP0,[RP3+2] ; write_plan.c:1283      LDXI16 RP0,[RP3+2]
.org 0x6B59
    ANDI R0,0x07 ; write_plan.c:1284      ANDI R0,7
.org 0x6B5C
    LDI R1,0x00 ; write_plan.c:1285      LDI R1,0
.org 0x6B5F
    MOV16 RP1,RP0 ; write_plan.c:1286      MOV16 RP1,RP0
.org 0x6B61
    POP16 RP0 ; write_plan.c:1287      POP16 RP0
.org 0x6B63
    ANDI R2,0x0F ; write_plan.c:1288      ANDI R2,15
.org 0x6B66
    BEQ +8 ; write_plan.c:1289      BEQ L_189
.org 0x6B68
    SAR R1 ; write_plan.c:1291      SAR R1
.org 0x6B6A
    RCR R0 ; write_plan.c:1292      RCR R0
.org 0x6B6C
    DEC R2 ; write_plan.c:1293      DEC R2
.org 0x6B6E
    BNE -8 ; write_plan.c:1294      BNE L_188
.org 0x6B70
    ANDI R0,0x01 ; write_plan.c:1296      ANDI R0,1
.org 0x6B73
    LDI R1,0x00 ; write_plan.c:1297      LDI R1,0
.org 0x6B76
    STXI16 [RP3+4],RP0 ; write_plan.c:1298      STXI16 [RP3+4],RP0
.org 0x6B79
    LDXI16 RP0,[RP3+4] ; write_plan.c:1300      LDXI16 RP0,[RP3+4]
.org 0x6B7C
    PUSH16 RP0 ; write_plan.c:1301      PUSH16 RP0
.org 0x6B7E
    LDXI16 RP0,[RP3+2] ; write_plan.c:1302      LDXI16 RP0,[RP3+2]
.org 0x6B81
    SHL R0 ; write_plan.c:1303      SHL R0
.org 0x6B83
    RCL R1 ; write_plan.c:1304      RCL R1
.org 0x6B85
    SHL R0 ; write_plan.c:1305      SHL R0
.org 0x6B87
    RCL R1 ; write_plan.c:1306      RCL R1
.org 0x6B89
    PUSH16 RP0 ; write_plan.c:1307      PUSH16 RP0
.org 0x6B8B
    CALL 0x6279 ; write_plan.c:1308      CALL fn_is_free_17
.org 0x6B8E
    ADJSP +2 ; write_plan.c:1309      ADJSP +2
.org 0x6B90
    MOV16 RP1,RP0 ; write_plan.c:1310      MOV16 RP1,RP0
.org 0x6B92
    POP16 RP0 ; write_plan.c:1311      POP16 RP0
.org 0x6B94
    CMP16 RP0,RP1 ; write_plan.c:1312      CMP16 RP0,RP1
.org 0x6B96
    BEQ +7 ; write_plan.c:1313      BEQ L_190
.org 0x6B98
    LDI16 RP0,0x7403 ; write_plan.c:1315      LDI16 RP0,0x7403
.org 0x6B9C
    JMP 0x6C8C ; write_plan.c:1316      JMP L_43
.org 0x6B9F
    LDXI16 RP0,[RP3+12] ; write_plan.c:1319      LDXI16 RP0,[RP3+12]
.org 0x6BA2
    SHL R0 ; write_plan.c:1320      SHL R0
.org 0x6BA4
    RCL R1 ; write_plan.c:1321      RCL R1
.org 0x6BA6
    SHL R0 ; write_plan.c:1322      SHL R0
.org 0x6BA8
    RCL R1 ; write_plan.c:1323      RCL R1
.org 0x6BAA
    SHL R0 ; write_plan.c:1324      SHL R0
.org 0x6BAC
    RCL R1 ; write_plan.c:1325      RCL R1
.org 0x6BAE
    SHL R0 ; write_plan.c:1326      SHL R0
.org 0x6BB0
    RCL R1 ; write_plan.c:1327      RCL R1
.org 0x6BB2
    SHL R0 ; write_plan.c:1328      SHL R0
.org 0x6BB4
    RCL R1 ; write_plan.c:1329      RCL R1
.org 0x6BB6
    SHL R0 ; write_plan.c:1330      SHL R0
.org 0x6BB8
    RCL R1 ; write_plan.c:1331      RCL R1
.org 0x6BBA
    SHL R0 ; write_plan.c:1332      SHL R0
.org 0x6BBC
    RCL R1 ; write_plan.c:1333      RCL R1
.org 0x6BBE
    LDXI16 RP1,[RP3+2] ; write_plan.c:1334      LDXI16 RP1,[RP3+2]
.org 0x6BC1
    ADD16 RP0,RP1 ; write_plan.c:1335      ADD16 RP0,RP1
.org 0x6BC3
    STXI16 [RP3+6],RP0 ; write_plan.c:1336      STXI16 [RP3+6],RP0
.org 0x6BC6
    LDXI16 RP0,[RP3+4] ; write_plan.c:1338      LDXI16 RP0,[RP3+4]
.org 0x6BC9
    OR R0,R1 ; write_plan.c:1339      OR R0,R1
.org 0x6BCB
    BEQ +31 ; write_plan.c:1340      BEQ L_196
.org 0x6BCD
    LDXI16 RP0,[RP3+6] ; write_plan.c:1342      LDXI16 RP0,[RP3+6]
.org 0x6BD0
    LDI16 RP1,0x0003 ; write_plan.c:1343      LDI16 RP1,0x0003
.org 0x6BD4
    CMP16 RP0,RP1 ; write_plan.c:1344      CMP16 RP0,RP1
.org 0x6BD6
    LDI16 RP0,0x0001 ; write_plan.c:1345      LDI16 RP0,1
.org 0x6BDA
    BHS +4 ; write_plan.c:1346      BHS +4
.org 0x6BDC
    LDI16 RP0,0x0000 ; write_plan.c:1347      LDI16 RP0,0
.org 0x6BE0
    OR R0,R1 ; write_plan.c:1348      OR R0,R1
.org 0x6BE2
    LDI16 RP0,0x0000 ; write_plan.c:1349      LDI16 RP0,0
.org 0x6BE6
    BEQ +2 ; write_plan.c:1350      BEQ +2
.org 0x6BE8
    INC16 RP0 ; write_plan.c:1351      INC16 RP0
.org 0x6BEA
    JR +4 ; write_plan.c:1352      JR L_197
.org 0x6BEC
    LDI16 RP0,0x0000 ; write_plan.c:1354      LDI16 RP0,0
.org 0x6BF0
    OR R0,R1 ; write_plan.c:1356      OR R0,R1
.org 0x6BF2
    BEQ +31 ; write_plan.c:1357      BEQ L_194
.org 0x6BF4
    LDXI16 RP0,[RP3+10] ; write_plan.c:1359      LDXI16 RP0,[RP3+10]
.org 0x6BF7
    LDI16 RP1,0x0009 ; write_plan.c:1360      LDI16 RP1,0x0009
.org 0x6BFB
    CMP16 RP0,RP1 ; write_plan.c:1361      CMP16 RP0,RP1
.org 0x6BFD
    LDI16 RP0,0x0001 ; write_plan.c:1362      LDI16 RP0,1
.org 0x6C01
    BLO +4 ; write_plan.c:1363      BLO +4
.org 0x6C03
    LDI16 RP0,0x0000 ; write_plan.c:1364      LDI16 RP0,0
.org 0x6C07
    OR R0,R1 ; write_plan.c:1365      OR R0,R1
.org 0x6C09
    LDI16 RP0,0x0000 ; write_plan.c:1366      LDI16 RP0,0
.org 0x6C0D
    BEQ +2 ; write_plan.c:1367      BEQ +2
.org 0x6C0F
    INC16 RP0 ; write_plan.c:1368      INC16 RP0
.org 0x6C11
    JR +4 ; write_plan.c:1369      JR L_195
.org 0x6C13
    LDI16 RP0,0x0000 ; write_plan.c:1371      LDI16 RP0,0
.org 0x6C17
    OR R0,R1 ; write_plan.c:1373      OR R0,R1
.org 0x6C19
    BEQ +35 ; write_plan.c:1374      BEQ L_192
.org 0x6C1B
    LDI16 RP0,0x84EF ; write_plan.c:1376      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x6C1F
    PUSH16 RP0 ; write_plan.c:1377      PUSH16 RP0
.org 0x6C21
    LDXI16 RP0,[RP3+10] ; write_plan.c:1378      LDXI16 RP0,[RP3+10]
.org 0x6C24
    MOV16 RP2,RP0 ; write_plan.c:1379      MOV16 RP2,RP0
.org 0x6C26
    INC16 RP0 ; write_plan.c:1380      INC16 RP0
.org 0x6C28
    STXI16 [RP3+10],RP0 ; write_plan.c:1381      STXI16 [RP3+10],RP0
.org 0x6C2B
    MOV16 RP0,RP2 ; write_plan.c:1382      MOV16 RP0,RP2
.org 0x6C2D
    MOV16 RP1,RP0 ; write_plan.c:1383      MOV16 RP1,RP0
.org 0x6C2F
    POP16 RP0 ; write_plan.c:1384      POP16 RP0
.org 0x6C31
    ADD16 RP1,RP1 ; write_plan.c:1385      ADD16 RP1,RP1
.org 0x6C33
    ADD16 RP0,RP1 ; write_plan.c:1386      ADD16 RP0,RP1
.org 0x6C35
    PUSH16 RP0 ; write_plan.c:1387      PUSH16 RP0
.org 0x6C37
    LDXI16 RP0,[RP3+6] ; write_plan.c:1388      LDXI16 RP0,[RP3+6]
.org 0x6C3A
    POP16 RP1 ; write_plan.c:1389      POP16 RP1
.org 0x6C3C
    STX16 [RP1],RP0 ; write_plan.c:1390      STX16 [RP1],RP0
.org 0x6C3E
    LDXI16 RP0,[RP3+2] ; write_plan.c:1395      LDXI16 RP0,[RP3+2]
.org 0x6C41
    INC16 RP0 ; write_plan.c:1396      INC16 RP0
.org 0x6C43
    STXI16 [RP3+2],RP0 ; write_plan.c:1397      STXI16 [RP3+2],RP0
.org 0x6C46
    LDXI16 RP0,[RP3+2] ; write_plan.c:1399      LDXI16 RP0,[RP3+2]
.org 0x6C49
    LDI16 RP1,0x0080 ; write_plan.c:1400      LDI16 RP1,0x0080
.org 0x6C4D
    CMP16 RP0,RP1 ; write_plan.c:1401      CMP16 RP0,RP1
.org 0x6C4F
    BHS +3 ; write_plan.c:1402      BHS +3
.org 0x6C51
    JMP 0x6B34 ; write_plan.c:1403      JMP L_183
.org 0x6C54
    LDXI16 RP0,[RP3+10] ; write_plan.c:1407      LDXI16 RP0,[RP3+10]
.org 0x6C57
    LDI16 RP1,0x0009 ; write_plan.c:1408      LDI16 RP1,0x0009
.org 0x6C5B
    CMP16 RP0,RP1 ; write_plan.c:1409      CMP16 RP0,RP1
.org 0x6C5D
    BNE +13 ; write_plan.c:1410      BNE L_198
.org 0x6C5F
    LDXI16 RP0,[RP3+14] ; write_plan.c:1412      LDXI16 RP0,[RP3+14]
.org 0x6C62
    ST16 [0x8501],RP0 ; write_plan.c:1413      ST16 [c_66735F706C616E5F6469725F6F6666736574+0],RP0
.org 0x6C66
    LDI16 RP0,0x0000 ; write_plan.c:1414      LDI16 RP0,0x0000
.org 0x6C6A
    JR +32 ; write_plan.c:1415      JR L_43
.org 0x6C6C
    LDXI16 RP0,[RP3+12] ; write_plan.c:1421      LDXI16 RP0,[RP3+12]
.org 0x6C6F
    INC16 RP0 ; write_plan.c:1422      INC16 RP0
.org 0x6C71
    STXI16 [RP3+12],RP0 ; write_plan.c:1423      STXI16 [RP3+12],RP0
.org 0x6C74
    LDXI16 RP0,[RP3+12] ; write_plan.c:1425      LDXI16 RP0,[RP3+12]
.org 0x6C77
    LDI16 RP1,0x0020 ; write_plan.c:1426      LDI16 RP1,0x0020
.org 0x6C7B
    CMP16 RP0,RP1 ; write_plan.c:1427      CMP16 RP0,RP1
.org 0x6C7D
    BHS +3 ; write_plan.c:1428      BHS +3
.org 0x6C7F
    JMP 0x6A1B ; write_plan.c:1429      JMP L_159
.org 0x6C82
    LDI16 RP0,0x7402 ; write_plan.c:1433      LDI16 RP0,0x7402
.org 0x6C86
    JR +4 ; write_plan.c:1434      JR L_43
.org 0x6C88
    LDI16 RP0,0x0000 ; write_plan.c:1436      LDI16 RP0,0
.org 0x6C8C
    LDI16 RP1,0x0010 ; write_plan.c:1438      LDI16 RP1,16
.org 0x6C90
    ADD16 RP3,RP1 ; write_plan.c:1439      ADD16 RP3,RP1
.org 0x6C92
    RET ; write_plan.c:1440      RET
.org 0x6C93
    HALT ; write_plan.c:1442      HALT
.org 0x6C94
    JR -3 ; write_plan.c:1443      JR __frame_fault
.org 0x6C96
    LDI16 RP0,0x72FF ; write_test.c:22      LDI16 RP0,0x72FF
.org 0x6C9A
    ST16 [0x8528],RP0 ; write_test.c:23      ST16 [c_66735F77726974655F726573756C74+0],RP0
.org 0x6C9E
    RET ; write_test.c:24      RET
.org 0x6C9F
    LDI16 RP1,0x0008 ; write_test.c:28      LDI16 RP1,8
.org 0x6CA3
    SUB16 RP3,RP1 ; write_test.c:29      SUB16 RP3,RP1
.org 0x6CA5
    LDI16 RP1,0xA000 ; write_test.c:30      LDI16 RP1,0xA000
.org 0x6CA9
    CMP16 RP3,RP1 ; write_test.c:31      CMP16 RP3,RP1
.org 0x6CAB
    BHS +3 ; write_test.c:32      BHS +3
.org 0x6CAD
    JMP 0x6EA0 ; write_test.c:33      JMP __frame_fault
.org 0x6CB0
    LDS16 RP0,[SP+2] ; write_test.c:34      LDS16 RP0,[SP+2]
.org 0x6CB3
    STXI16 [RP3+0],RP0 ; write_test.c:35      STXI16 [RP3+0],RP0
.org 0x6CB6
    LDI16 RP0,0x0000 ; write_test.c:38      LDI16 RP0,0x0000
.org 0x6CBA
    ST16 [0x852A],RP0 ; write_test.c:39      ST16 [c_66735F77726974655F7665726966696564+0],RP0
.org 0x6CBE
    LDXI16 RP0,[RP3+0] ; write_test.c:41      LDXI16 RP0,[RP3+0]
.org 0x6CC1
    PUSH16 RP0 ; write_test.c:42      PUSH16 RP0
.org 0x6CC3
    CALL 0x6CDD ; write_test.c:43      CALL fn_test_18
.org 0x6CC6
    ADJSP +2 ; write_test.c:44      ADJSP +2
.org 0x6CC8
    ST16 [0x8528],RP0 ; write_test.c:45      ST16 [c_66735F77726974655F726573756C74+0],RP0
.org 0x6CCC
    LD16 RP0,[0x8528] ; write_test.c:47      LD16 RP0,[c_66735F77726974655F726573756C74]
.org 0x6CD0
    JR +4 ; write_test.c:48      JR L_1
.org 0x6CD2
    LDI16 RP0,0x0000 ; write_test.c:50      LDI16 RP0,0
.org 0x6CD6
    LDI16 RP1,0x0008 ; write_test.c:52      LDI16 RP1,8
.org 0x6CDA
    ADD16 RP3,RP1 ; write_test.c:53      ADD16 RP3,RP1
.org 0x6CDC
    RET ; write_test.c:54      RET
.org 0x6CDD
    LDI16 RP1,0x000D ; write_test.c:58      LDI16 RP1,13
.org 0x6CE1
    SUB16 RP3,RP1 ; write_test.c:59      SUB16 RP3,RP1
.org 0x6CE3
    LDI16 RP1,0xA000 ; write_test.c:60      LDI16 RP1,0xA000
.org 0x6CE7
    CMP16 RP3,RP1 ; write_test.c:61      CMP16 RP3,RP1
.org 0x6CE9
    BHS +3 ; write_test.c:62      BHS +3
.org 0x6CEB
    JMP 0x6EA0 ; write_test.c:63      JMP __frame_fault
.org 0x6CEE
    LDS16 RP0,[SP+2] ; write_test.c:64      LDS16 RP0,[SP+2]
.org 0x6CF1
    STXI16 [RP3+0],RP0 ; write_test.c:65      STXI16 [RP3+0],RP0
.org 0x6CF4
    CALL 0x5921 ; write_test.c:74      CALL c_61686D5F70726570617265
.org 0x6CF7
    STXI16 [RP3+2],RP0 ; write_test.c:75      STXI16 [RP3+2],RP0
.org 0x6CFA
    LDXI16 RP0,[RP3+2] ; write_test.c:76      LDXI16 RP0,[RP3+2]
.org 0x6CFD
    OR R0,R1 ; write_test.c:77      OR R0,R1
.org 0x6CFF
    BEQ +6 ; write_test.c:78      BEQ L_13
.org 0x6D01
    LDXI16 RP0,[RP3+2] ; write_test.c:80      LDXI16 RP0,[RP3+2]
.org 0x6D04
    JMP 0x6E99 ; write_test.c:81      JMP L_4
.org 0x6D07
    CALL 0x51C8 ; write_test.c:84      CALL c_66735F6D6F756E74
.org 0x6D0A
    STXI16 [RP3+2],RP0 ; write_test.c:85      STXI16 [RP3+2],RP0
.org 0x6D0D
    LDXI16 RP0,[RP3+2] ; write_test.c:86      LDXI16 RP0,[RP3+2]
.org 0x6D10
    OR R0,R1 ; write_test.c:87      OR R0,R1
.org 0x6D12
    BEQ +6 ; write_test.c:88      BEQ L_15
.org 0x6D14
    LDXI16 RP0,[RP3+2] ; write_test.c:90      LDXI16 RP0,[RP3+2]
.org 0x6D17
    JMP 0x6E99 ; write_test.c:91      JMP L_4
.org 0x6D1A
    LDXI16 RP0,[RP3+0] ; write_test.c:94      LDXI16 RP0,[RP3+0]
.org 0x6D1D
    PUSH16 RP0 ; write_test.c:95      PUSH16 RP0
.org 0x6D1F
    CALL 0x6101 ; write_test.c:96      CALL c_66735F706C616E5F6E6577
.org 0x6D22
    ADJSP +2 ; write_test.c:97      ADJSP +2
.org 0x6D24
    STXI16 [RP3+2],RP0 ; write_test.c:98      STXI16 [RP3+2],RP0
.org 0x6D27
    LDXI16 RP0,[RP3+2] ; write_test.c:99      LDXI16 RP0,[RP3+2]
.org 0x6D2A
    OR R0,R1 ; write_test.c:100      OR R0,R1
.org 0x6D2C
    BEQ +6 ; write_test.c:101      BEQ L_17
.org 0x6D2E
    LDXI16 RP0,[RP3+2] ; write_test.c:103      LDXI16 RP0,[RP3+2]
.org 0x6D31
    JMP 0x6E99 ; write_test.c:104      JMP L_4
.org 0x6D34
    LDI16 RP0,0x0000 ; write_test.c:107      LDI16 RP0,0x0000
.org 0x6D38
    STXI16 [RP3+4],RP0 ; write_test.c:108      STXI16 [RP3+4],RP0
.org 0x6D3B
    JMP 0x6E81 ; write_test.c:109      JMP L_23
.org 0x6D3E
    LDI16 RP0,0x84EF ; write_test.c:112      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x6D42
    LDXI16 RP1,[RP3+4] ; write_test.c:113      LDXI16 RP1,[RP3+4]
.org 0x6D45
    ADD16 RP1,RP1 ; write_test.c:114      ADD16 RP1,RP1
.org 0x6D47
    ADD16 RP0,RP1 ; write_test.c:115      ADD16 RP0,RP1
.org 0x6D49
    LDX16 RP0,[RP0] ; write_test.c:116      LDX16 RP0,[RP0]
.org 0x6D4B
    STXI16 [RP3+10],RP0 ; write_test.c:117      STXI16 [RP3+10],RP0
.org 0x6D4E
    LDXI16 RP0,[RP3+10] ; write_test.c:119      LDXI16 RP0,[RP3+10]
.org 0x6D51
    LDI16 RP1,0x0003 ; write_test.c:120      LDI16 RP1,0x0003
.org 0x6D55
    CMP16 RP0,RP1 ; write_test.c:121      CMP16 RP0,RP1
.org 0x6D57
    BLO +31 ; write_test.c:122      BLO L_27
.org 0x6D59
    LDXI16 RP0,[RP3+10] ; write_test.c:124      LDXI16 RP0,[RP3+10]
.org 0x6D5C
    LDI16 RP1,0x1000 ; write_test.c:125      LDI16 RP1,0x1000
.org 0x6D60
    CMP16 RP0,RP1 ; write_test.c:126      CMP16 RP0,RP1
.org 0x6D62
    LDI16 RP0,0x0001 ; write_test.c:127      LDI16 RP0,1
.org 0x6D66
    BHS +4 ; write_test.c:128      BHS +4
.org 0x6D68
    LDI16 RP0,0x0000 ; write_test.c:129      LDI16 RP0,0
.org 0x6D6C
    OR R0,R1 ; write_test.c:130      OR R0,R1
.org 0x6D6E
    LDI16 RP0,0x0000 ; write_test.c:131      LDI16 RP0,0
.org 0x6D72
    BEQ +2 ; write_test.c:132      BEQ +2
.org 0x6D74
    INC16 RP0 ; write_test.c:133      INC16 RP0
.org 0x6D76
    JR +4 ; write_test.c:134      JR L_28
.org 0x6D78
    LDI16 RP0,0x0001 ; write_test.c:136      LDI16 RP0,1
.org 0x6D7C
    OR R0,R1 ; write_test.c:138      OR R0,R1
.org 0x6D7E
    BEQ +7 ; write_test.c:139      BEQ L_25
.org 0x6D80
    LDI16 RP0,0x7405 ; write_test.c:141      LDI16 RP0,0x7405
.org 0x6D84
    JMP 0x6E99 ; write_test.c:142      JMP L_4
.org 0x6D87
    LDXI16 RP0,[RP3+4] ; write_test.c:145      LDXI16 RP0,[RP3+4]
.org 0x6D8A
    PUSH16 RP0 ; write_test.c:146      PUSH16 RP0
.org 0x6D8C
    CALL 0x61A9 ; write_test.c:147      CALL c_66735F706C616E5F64617461
.org 0x6D8F
    ADJSP +2 ; write_test.c:148      ADJSP +2
.org 0x6D91
    STXI16 [RP3+2],RP0 ; write_test.c:149      STXI16 [RP3+2],RP0
.org 0x6D94
    LDXI16 RP0,[RP3+2] ; write_test.c:150      LDXI16 RP0,[RP3+2]
.org 0x6D97
    OR R0,R1 ; write_test.c:151      OR R0,R1
.org 0x6D99
    BEQ +6 ; write_test.c:152      BEQ L_29
.org 0x6D9B
    LDXI16 RP0,[RP3+2] ; write_test.c:154      LDXI16 RP0,[RP3+2]
.org 0x6D9E
    JMP 0x6E99 ; write_test.c:155      JMP L_4
.org 0x6DA1
    LDI16 RP0,0x0460 ; write_test.c:158      LDI16 RP0,0x0460
.org 0x6DA5
    LDXI16 RP1,[RP3+10] ; write_test.c:159      LDXI16 RP1,[RP3+10]
.org 0x6DA8
    ADD16 RP0,RP1 ; write_test.c:160      ADD16 RP0,RP1
.org 0x6DAA
    PUSH16 RP0 ; write_test.c:161      PUSH16 RP0
.org 0x6DAC
    LDI16 RP0,0x0000 ; write_test.c:162      LDI16 RP0,0x0000
.org 0x6DB0
    PUSH16 RP0 ; write_test.c:163      PUSH16 RP0
.org 0x6DB2
    LDI16 RP0,0x82D6 ; write_test.c:164      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6DB6
    PUSH16 RP0 ; write_test.c:165      PUSH16 RP0
.org 0x6DB8
    CALL 0x51A2 ; write_test.c:166      CALL c_66735F73645F7772697465
.org 0x6DBB
    ADJSP +6 ; write_test.c:167      ADJSP +6
.org 0x6DBD
    STXI16 [RP3+2],RP0 ; write_test.c:168      STXI16 [RP3+2],RP0
.org 0x6DC0
    LDXI16 RP0,[RP3+2] ; write_test.c:169      LDXI16 RP0,[RP3+2]
.org 0x6DC3
    OR R0,R1 ; write_test.c:170      OR R0,R1
.org 0x6DC5
    BEQ +6 ; write_test.c:171      BEQ L_31
.org 0x6DC7
    LDXI16 RP0,[RP3+2] ; write_test.c:173      LDXI16 RP0,[RP3+2]
.org 0x6DCA
    JMP 0x6E99 ; write_test.c:174      JMP L_4
.org 0x6DCD
    LDI16 RP0,0x0460 ; write_test.c:177      LDI16 RP0,0x0460
.org 0x6DD1
    LDXI16 RP1,[RP3+10] ; write_test.c:178      LDXI16 RP1,[RP3+10]
.org 0x6DD4
    ADD16 RP0,RP1 ; write_test.c:179      ADD16 RP0,RP1
.org 0x6DD6
    PUSH16 RP0 ; write_test.c:180      PUSH16 RP0
.org 0x6DD8
    LDI16 RP0,0x0000 ; write_test.c:181      LDI16 RP0,0x0000
.org 0x6DDC
    PUSH16 RP0 ; write_test.c:182      PUSH16 RP0
.org 0x6DDE
    LDI16 RP0,0x82D6 ; write_test.c:183      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6DE2
    PUSH16 RP0 ; write_test.c:184      PUSH16 RP0
.org 0x6DE4
    CALL 0x4ECE ; write_test.c:185      CALL c_66735F73645F72656164
.org 0x6DE7
    ADJSP +6 ; write_test.c:186      ADJSP +6
.org 0x6DE9
    STXI16 [RP3+2],RP0 ; write_test.c:187      STXI16 [RP3+2],RP0
.org 0x6DEC
    LDXI16 RP0,[RP3+2] ; write_test.c:188      LDXI16 RP0,[RP3+2]
.org 0x6DEF
    OR R0,R1 ; write_test.c:189      OR R0,R1
.org 0x6DF1
    BEQ +6 ; write_test.c:190      BEQ L_33
.org 0x6DF3
    LDXI16 RP0,[RP3+2] ; write_test.c:192      LDXI16 RP0,[RP3+2]
.org 0x6DF6
    JMP 0x6E99 ; write_test.c:193      JMP L_4
.org 0x6DF9
    LDXI16 RP0,[RP3+4] ; write_test.c:196      LDXI16 RP0,[RP3+4]
.org 0x6DFC
    MOV R1,R0 ; write_test.c:197      MOV R1,R0
.org 0x6DFE
    LDI R0,0x00 ; write_test.c:198      LDI R0,0
.org 0x6E01
    SHL R0 ; write_test.c:199      SHL R0
.org 0x6E03
    RCL R1 ; write_test.c:200      RCL R1
.org 0x6E05
    STXI16 [RP3+8],RP0 ; write_test.c:201      STXI16 [RP3+8],RP0
.org 0x6E08
    LDI16 RP0,0x0000 ; write_test.c:203      LDI16 RP0,0x0000
.org 0x6E0C
    STXI16 [RP3+6],RP0 ; write_test.c:204      STXI16 [RP3+6],RP0
.org 0x6E0F
    JR +83 ; write_test.c:205      JR L_39
.org 0x6E11
    LDI16 RP0,0x0000 ; write_test.c:208      LDI16 RP0,0x0000
.org 0x6E15
    LDI R1,0x00 ; write_test.c:209      LDI R1,0
.org 0x6E18
    STXI [RP3+12],R0 ; write_test.c:210      STXI [RP3+12],R0
.org 0x6E1B
    LDXI16 RP0,[RP3+8] ; write_test.c:212      LDXI16 RP0,[RP3+8]
.org 0x6E1E
    LDI16 RP1,0x10F0 ; write_test.c:213      LDI16 RP1,0x10F0
.org 0x6E22
    CMP16 RP0,RP1 ; write_test.c:214      CMP16 RP0,RP1
.org 0x6E24
    BHS +16 ; write_test.c:215      BHS L_41
.org 0x6E26
    LDXI16 RP0,[RP3+8] ; write_test.c:217      LDXI16 RP0,[RP3+8]
.org 0x6E29
    PUSH16 RP0 ; write_test.c:218      PUSH16 RP0
.org 0x6E2B
    CALL 0x59C2 ; write_test.c:219      CALL c_61686D5F62797465
.org 0x6E2E
    ADJSP +2 ; write_test.c:220      ADJSP +2
.org 0x6E30
    LDI R1,0x00 ; write_test.c:221      LDI R1,0
.org 0x6E33
    STXI [RP3+12],R0 ; write_test.c:222      STXI [RP3+12],R0
.org 0x6E36
    LDI16 RP0,0x82D6 ; write_test.c:225      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6E3A
    LDXI16 RP1,[RP3+6] ; write_test.c:226      LDXI16 RP1,[RP3+6]
.org 0x6E3D
    ADD16 RP0,RP1 ; write_test.c:227      ADD16 RP0,RP1
.org 0x6E3F
    LDX R0,[RP0] ; write_test.c:228      LDX R0,[RP0]
.org 0x6E41
    LDI R1,0x00 ; write_test.c:229      LDI R1,0
.org 0x6E44
    LDXI R2,[RP3+12] ; write_test.c:230      LDXI R2,[RP3+12]
.org 0x6E47
    LDI R3,0x00 ; write_test.c:231      LDI R3,0
.org 0x6E4A
    CMP16 RP0,RP1 ; write_test.c:232      CMP16 RP0,RP1
.org 0x6E4C
    BEQ +6 ; write_test.c:233      BEQ L_43
.org 0x6E4E
    LDI16 RP0,0x7501 ; write_test.c:235      LDI16 RP0,0x7501
.org 0x6E52
    JR +69 ; write_test.c:236      JR L_4
.org 0x6E54
    LDXI16 RP0,[RP3+8] ; write_test.c:239      LDXI16 RP0,[RP3+8]
.org 0x6E57
    INC16 RP0 ; write_test.c:240      INC16 RP0
.org 0x6E59
    STXI16 [RP3+8],RP0 ; write_test.c:241      STXI16 [RP3+8],RP0
.org 0x6E5C
    LDXI16 RP0,[RP3+6] ; write_test.c:245      LDXI16 RP0,[RP3+6]
.org 0x6E5F
    INC16 RP0 ; write_test.c:246      INC16 RP0
.org 0x6E61
    STXI16 [RP3+6],RP0 ; write_test.c:247      STXI16 [RP3+6],RP0
.org 0x6E64
    LDXI16 RP0,[RP3+6] ; write_test.c:249      LDXI16 RP0,[RP3+6]
.org 0x6E67
    LDI16 RP1,0x0200 ; write_test.c:250      LDI16 RP1,0x0200
.org 0x6E6B
    CMP16 RP0,RP1 ; write_test.c:251      CMP16 RP0,RP1
.org 0x6E6D
    BLO -94 ; write_test.c:252      BLO L_36
.org 0x6E6F
    LD16 RP0,[0x852A] ; write_test.c:257      LD16 RP0,[c_66735F77726974655F7665726966696564]
.org 0x6E73
    INC16 RP0 ; write_test.c:258      INC16 RP0
.org 0x6E75
    ST16 [0x852A],RP0 ; write_test.c:259      ST16 [c_66735F77726974655F7665726966696564+0],RP0
.org 0x6E79
    LDXI16 RP0,[RP3+4] ; write_test.c:263      LDXI16 RP0,[RP3+4]
.org 0x6E7C
    INC16 RP0 ; write_test.c:264      INC16 RP0
.org 0x6E7E
    STXI16 [RP3+4],RP0 ; write_test.c:265      STXI16 [RP3+4],RP0
.org 0x6E81
    LDXI16 RP0,[RP3+4] ; write_test.c:267      LDXI16 RP0,[RP3+4]
.org 0x6E84
    LDI16 RP1,0x0009 ; write_test.c:268      LDI16 RP1,0x0009
.org 0x6E88
    CMP16 RP0,RP1 ; write_test.c:269      CMP16 RP0,RP1
.org 0x6E8A
    BHS +3 ; write_test.c:270      BHS +3
.org 0x6E8C
    JMP 0x6D3E ; write_test.c:271      JMP L_20
.org 0x6E8F
    LDI16 RP0,0x0000 ; write_test.c:275      LDI16 RP0,0x0000
.org 0x6E93
    JR +4 ; write_test.c:276      JR L_4
.org 0x6E95
    LDI16 RP0,0x0000 ; write_test.c:278      LDI16 RP0,0
.org 0x6E99
    LDI16 RP1,0x000D ; write_test.c:280      LDI16 RP1,13
.org 0x6E9D
    ADD16 RP3,RP1 ; write_test.c:281      ADD16 RP3,RP1
.org 0x6E9F
    RET ; write_test.c:282      RET
.org 0x6EA0
    HALT ; write_test.c:284      HALT
.org 0x6EA1
    JR -3 ; write_test.c:285      JR __frame_fault
.org 0x6EA3
    RET ; fat_commit.c:29      RET
.org 0x6EA4
    LDI16 RP1,0x000E ; fat_commit.c:33      LDI16 RP1,14
.org 0x6EA8
    SUB16 RP3,RP1 ; fat_commit.c:34      SUB16 RP3,RP1
.org 0x6EAA
    LDI16 RP1,0xA000 ; fat_commit.c:35      LDI16 RP1,0xA000
.org 0x6EAE
    CMP16 RP3,RP1 ; fat_commit.c:36      CMP16 RP3,RP1
.org 0x6EB0
    BHS +3 ; fat_commit.c:37      BHS +3
.org 0x6EB2
    JMP 0x7F14 ; fat_commit.c:38      JMP __frame_fault
.org 0x6EB5
    LDS16 RP0,[SP+2] ; fat_commit.c:39      LDS16 RP0,[SP+2]
.org 0x6EB8
    STXI16 [RP3+0],RP0 ; fat_commit.c:40      STXI16 [RP3+0],RP0
.org 0x6EBB
    LDI16 RP0,0x0000 ; fat_commit.c:46      LDI16 RP0,0x0000
.org 0x6EBF
    ST16 [0x852C],RP0 ; fat_commit.c:47      ST16 [c_66735F6661745F636F6D6D6974746564+0],RP0
.org 0x6EC3
    LDI16 RP0,0x0000 ; fat_commit.c:48      LDI16 RP0,0x0000
.org 0x6EC7
    ST16 [0x852E],RP0 ; fat_commit.c:49      ST16 [c_66735F6661745F72656C6561736564+0],RP0
.org 0x6ECB
    LDI16 RP0,0x0001 ; fat_commit.c:50      LDI16 RP0,0x0001
.org 0x6ECF
    ST16 [0x8530],RP0 ; fat_commit.c:51      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x6ED3
    LD R0,[0x8505] ; fat_commit.c:53      LD R0,[c_66735F7265706C616365]
.org 0x6ED7
    LDI R1,0x00 ; fat_commit.c:54      LDI R1,0
.org 0x6EDA
    OR R0,R1 ; fat_commit.c:55      OR R0,R1
.org 0x6EDC
    BNE +3 ; fat_commit.c:56      BNE +3
.org 0x6EDE
    JMP 0x6F58 ; fat_commit.c:57      JMP L_7
.org 0x6EE1
    CALL 0x51C8 ; fat_commit.c:59      CALL c_66735F6D6F756E74
.org 0x6EE4
    STXI16 [RP3+2],RP0 ; fat_commit.c:60      STXI16 [RP3+2],RP0
.org 0x6EE7
    LDXI16 RP0,[RP3+2] ; fat_commit.c:61      LDXI16 RP0,[RP3+2]
.org 0x6EEA
    OR R0,R1 ; fat_commit.c:62      OR R0,R1
.org 0x6EEC
    BEQ +6 ; fat_commit.c:63      BEQ L_10
.org 0x6EEE
    LDXI16 RP0,[RP3+2] ; fat_commit.c:65      LDXI16 RP0,[RP3+2]
.org 0x6EF1
    JMP 0x77D8 ; fat_commit.c:66      JMP L_1
.org 0x6EF4
    LDXI16 RP0,[RP3+0] ; fat_commit.c:69      LDXI16 RP0,[RP3+0]
.org 0x6EF7
    PUSH16 RP0 ; fat_commit.c:70      PUSH16 RP0
.org 0x6EF9
    CALL 0x521C ; fat_commit.c:71      CALL c_66735F6C6F6F6B7570
.org 0x6EFC
    ADJSP +2 ; fat_commit.c:72      ADJSP +2
.org 0x6EFE
    STXI16 [RP3+2],RP0 ; fat_commit.c:73      STXI16 [RP3+2],RP0
.org 0x6F01
    LDXI16 RP0,[RP3+2] ; fat_commit.c:74      LDXI16 RP0,[RP3+2]
.org 0x6F04
    OR R0,R1 ; fat_commit.c:75      OR R0,R1
.org 0x6F06
    BEQ +6 ; fat_commit.c:76      BEQ L_12
.org 0x6F08
    LDXI16 RP0,[RP3+2] ; fat_commit.c:78      LDXI16 RP0,[RP3+2]
.org 0x6F0B
    JMP 0x77D8 ; fat_commit.c:79      JMP L_1
.org 0x6F0E
    LD16 RP0,[0x84E2] ; fat_commit.c:82      LD16 RP0,[c_66735F666F756E645F73697A655F6869]
.org 0x6F12
    OR R0,R1 ; fat_commit.c:83      OR R0,R1
.org 0x6F14
    BNE +32 ; fat_commit.c:84      BNE L_16
.org 0x6F16
    LD16 RP0,[0x84E0] ; fat_commit.c:86      LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
.org 0x6F1A
    LDI16 RP1,0x10F0 ; fat_commit.c:87      LDI16 RP1,0x10F0
.org 0x6F1E
    CMP16 RP0,RP1 ; fat_commit.c:88      CMP16 RP0,RP1
.org 0x6F20
    LDI16 RP0,0x0001 ; fat_commit.c:89      LDI16 RP0,1
.org 0x6F24
    BNE +4 ; fat_commit.c:90      BNE +4
.org 0x6F26
    LDI16 RP0,0x0000 ; fat_commit.c:91      LDI16 RP0,0
.org 0x6F2A
    OR R0,R1 ; fat_commit.c:92      OR R0,R1
.org 0x6F2C
    LDI16 RP0,0x0000 ; fat_commit.c:93      LDI16 RP0,0
.org 0x6F30
    BEQ +2 ; fat_commit.c:94      BEQ +2
.org 0x6F32
    INC16 RP0 ; fat_commit.c:95      INC16 RP0
.org 0x6F34
    JR +4 ; fat_commit.c:96      JR L_17
.org 0x6F36
    LDI16 RP0,0x0001 ; fat_commit.c:98      LDI16 RP0,1
.org 0x6F3A
    OR R0,R1 ; fat_commit.c:100      OR R0,R1
.org 0x6F3C
    BEQ +7 ; fat_commit.c:101      BEQ L_14
.org 0x6F3E
    LDI16 RP0,0x7405 ; fat_commit.c:103      LDI16 RP0,0x7405
.org 0x6F42
    JMP 0x77D8 ; fat_commit.c:104      JMP L_1
.org 0x6F45
    CALL 0x7D53 ; fat_commit.c:107      CALL fn_old_chain_23
.org 0x6F48
    STXI16 [RP3+2],RP0 ; fat_commit.c:108      STXI16 [RP3+2],RP0
.org 0x6F4B
    LDXI16 RP0,[RP3+2] ; fat_commit.c:109      LDXI16 RP0,[RP3+2]
.org 0x6F4E
    OR R0,R1 ; fat_commit.c:110      OR R0,R1
.org 0x6F50
    BEQ +6 ; fat_commit.c:111      BEQ L_18
.org 0x6F52
    LDXI16 RP0,[RP3+2] ; fat_commit.c:113      LDXI16 RP0,[RP3+2]
.org 0x6F55
    JMP 0x77D8 ; fat_commit.c:114      JMP L_1
.org 0x6F58
    LDXI16 RP0,[RP3+0] ; fat_commit.c:119      LDXI16 RP0,[RP3+0]
.org 0x6F5B
    PUSH16 RP0 ; fat_commit.c:120      PUSH16 RP0
.org 0x6F5D
    CALL 0x6C9F ; fat_commit.c:121      CALL c_66735F746573745F64617461
.org 0x6F60
    ADJSP +2 ; fat_commit.c:122      ADJSP +2
.org 0x6F62
    STXI16 [RP3+2],RP0 ; fat_commit.c:123      STXI16 [RP3+2],RP0
.org 0x6F65
    LDXI16 RP0,[RP3+2] ; fat_commit.c:124      LDXI16 RP0,[RP3+2]
.org 0x6F68
    OR R0,R1 ; fat_commit.c:125      OR R0,R1
.org 0x6F6A
    BEQ +6 ; fat_commit.c:126      BEQ L_20
.org 0x6F6C
    LDXI16 RP0,[RP3+2] ; fat_commit.c:128      LDXI16 RP0,[RP3+2]
.org 0x6F6F
    JMP 0x77D8 ; fat_commit.c:129      JMP L_1
.org 0x6F72
    LDI16 RP0,0x0040 ; fat_commit.c:132      LDI16 RP0,0x0040
.org 0x6F76
    PUSH16 RP0 ; fat_commit.c:133      PUSH16 RP0
.org 0x6F78
    LDI16 RP0,0x0000 ; fat_commit.c:134      LDI16 RP0,0x0000
.org 0x6F7C
    PUSH16 RP0 ; fat_commit.c:135      PUSH16 RP0
.org 0x6F7E
    LDI16 RP0,0x82D6 ; fat_commit.c:136      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x6F82
    PUSH16 RP0 ; fat_commit.c:137      PUSH16 RP0
.org 0x6F84
    CALL 0x4ECE ; fat_commit.c:138      CALL c_66735F73645F72656164
.org 0x6F87
    ADJSP +6 ; fat_commit.c:139      ADJSP +6
.org 0x6F89
    STXI16 [RP3+2],RP0 ; fat_commit.c:140      STXI16 [RP3+2],RP0
.org 0x6F8C
    LDXI16 RP0,[RP3+2] ; fat_commit.c:141      LDXI16 RP0,[RP3+2]
.org 0x6F8F
    OR R0,R1 ; fat_commit.c:142      OR R0,R1
.org 0x6F91
    BEQ +6 ; fat_commit.c:143      BEQ L_22
.org 0x6F93
    LDXI16 RP0,[RP3+2] ; fat_commit.c:145      LDXI16 RP0,[RP3+2]
.org 0x6F96
    JMP 0x77D8 ; fat_commit.c:146      JMP L_1
.org 0x6F99
    LDI16 RP0,0x0030 ; fat_commit.c:149      LDI16 RP0,0x0030
.org 0x6F9D
    PUSH16 RP0 ; fat_commit.c:150      PUSH16 RP0
.org 0x6F9F
    CALL 0x77DF ; fat_commit.c:151      CALL fn_word_19
.org 0x6FA2
    ADJSP +2 ; fat_commit.c:152      ADJSP +2
.org 0x6FA4
    LDI16 RP1,0x0001 ; fat_commit.c:153      LDI16 RP1,0x0001
.org 0x6FA8
    CMP16 RP0,RP1 ; fat_commit.c:154      CMP16 RP0,RP1
.org 0x6FAA
    BNE +39 ; fat_commit.c:155      BNE L_28
.org 0x6FAC
    LDI16 RP0,0x0032 ; fat_commit.c:157      LDI16 RP0,0x0032
.org 0x6FB0
    PUSH16 RP0 ; fat_commit.c:158      PUSH16 RP0
.org 0x6FB2
    CALL 0x77DF ; fat_commit.c:159      CALL fn_word_19
.org 0x6FB5
    ADJSP +2 ; fat_commit.c:160      ADJSP +2
.org 0x6FB7
    LDI16 RP1,0x0006 ; fat_commit.c:161      LDI16 RP1,0x0006
.org 0x6FBB
    CMP16 RP0,RP1 ; fat_commit.c:162      CMP16 RP0,RP1
.org 0x6FBD
    LDI16 RP0,0x0001 ; fat_commit.c:163      LDI16 RP0,1
.org 0x6FC1
    BNE +4 ; fat_commit.c:164      BNE +4
.org 0x6FC3
    LDI16 RP0,0x0000 ; fat_commit.c:165      LDI16 RP0,0
.org 0x6FC7
    OR R0,R1 ; fat_commit.c:166      OR R0,R1
.org 0x6FC9
    LDI16 RP0,0x0000 ; fat_commit.c:167      LDI16 RP0,0
.org 0x6FCD
    BEQ +2 ; fat_commit.c:168      BEQ +2
.org 0x6FCF
    INC16 RP0 ; fat_commit.c:169      INC16 RP0
.org 0x6FD1
    JR +4 ; fat_commit.c:170      JR L_29
.org 0x6FD3
    LDI16 RP0,0x0001 ; fat_commit.c:172      LDI16 RP0,1
.org 0x6FD7
    OR R0,R1 ; fat_commit.c:174      OR R0,R1
.org 0x6FD9
    BNE +29 ; fat_commit.c:175      BNE L_26
.org 0x6FDB
    LDI16 RP0,0x0028 ; fat_commit.c:177      LDI16 RP0,0x0028
.org 0x6FDF
    PUSH16 RP0 ; fat_commit.c:178      PUSH16 RP0
.org 0x6FE1
    CALL 0x77DF ; fat_commit.c:179      CALL fn_word_19
.org 0x6FE4
    ADJSP +2 ; fat_commit.c:180      ADJSP +2
.org 0x6FE6
    ANDI R0,0x80 ; fat_commit.c:181      ANDI R0,128
.org 0x6FE9
    LDI R1,0x00 ; fat_commit.c:182      LDI R1,0
.org 0x6FEC
    OR R0,R1 ; fat_commit.c:183      OR R0,R1
.org 0x6FEE
    LDI16 RP0,0x0000 ; fat_commit.c:184      LDI16 RP0,0
.org 0x6FF2
    BEQ +2 ; fat_commit.c:185      BEQ +2
.org 0x6FF4
    INC16 RP0 ; fat_commit.c:186      INC16 RP0
.org 0x6FF6
    JR +4 ; fat_commit.c:187      JR L_27
.org 0x6FF8
    LDI16 RP0,0x0001 ; fat_commit.c:189      LDI16 RP0,1
.org 0x6FFC
    OR R0,R1 ; fat_commit.c:191      OR R0,R1
.org 0x6FFE
    BEQ +7 ; fat_commit.c:192      BEQ L_24
.org 0x7000
    LDI16 RP0,0x7601 ; fat_commit.c:194      LDI16 RP0,0x7601
.org 0x7004
    JMP 0x77D8 ; fat_commit.c:195      JMP L_1
.org 0x7007
    LDI16 RP0,0x0041 ; fat_commit.c:198      LDI16 RP0,0x0041
.org 0x700B
    PUSH16 RP0 ; fat_commit.c:199      PUSH16 RP0
.org 0x700D
    LDI16 RP0,0x0000 ; fat_commit.c:200      LDI16 RP0,0x0000
.org 0x7011
    PUSH16 RP0 ; fat_commit.c:201      PUSH16 RP0
.org 0x7013
    CALL 0x789B ; fat_commit.c:202      CALL fn_info_21
.org 0x7016
    ADJSP +4 ; fat_commit.c:203      ADJSP +4
.org 0x7018
    STXI16 [RP3+2],RP0 ; fat_commit.c:204      STXI16 [RP3+2],RP0
.org 0x701B
    LDXI16 RP0,[RP3+2] ; fat_commit.c:205      LDXI16 RP0,[RP3+2]
.org 0x701E
    OR R0,R1 ; fat_commit.c:206      OR R0,R1
.org 0x7020
    BEQ +6 ; fat_commit.c:207      BEQ L_30
.org 0x7022
    LDXI16 RP0,[RP3+2] ; fat_commit.c:209      LDXI16 RP0,[RP3+2]
.org 0x7025
    JMP 0x77D8 ; fat_commit.c:210      JMP L_1
.org 0x7028
    LDI16 RP0,0x0047 ; fat_commit.c:212      LDI16 RP0,0x0047
.org 0x702C
    PUSH16 RP0 ; fat_commit.c:213      PUSH16 RP0
.org 0x702E
    LDI16 RP0,0x0000 ; fat_commit.c:214      LDI16 RP0,0x0000
.org 0x7032
    PUSH16 RP0 ; fat_commit.c:215      PUSH16 RP0
.org 0x7034
    CALL 0x789B ; fat_commit.c:216      CALL fn_info_21
.org 0x7037
    ADJSP +4 ; fat_commit.c:217      ADJSP +4
.org 0x7039
    STXI16 [RP3+2],RP0 ; fat_commit.c:218      STXI16 [RP3+2],RP0
.org 0x703C
    LDXI16 RP0,[RP3+2] ; fat_commit.c:219      LDXI16 RP0,[RP3+2]
.org 0x703F
    OR R0,R1 ; fat_commit.c:220      OR R0,R1
.org 0x7041
    BEQ +6 ; fat_commit.c:221      BEQ L_32
.org 0x7043
    LDXI16 RP0,[RP3+2] ; fat_commit.c:223      LDXI16 RP0,[RP3+2]
.org 0x7046
    JMP 0x77D8 ; fat_commit.c:224      JMP L_1
.org 0x7049
    LDI16 RP0,0x0000 ; fat_commit.c:227      LDI16 RP0,0x0000
.org 0x704D
    STXI16 [RP3+4],RP0 ; fat_commit.c:228      STXI16 [RP3+4],RP0
.org 0x7050
    JR +62 ; fat_commit.c:229      JR L_38
.org 0x7052
    LDI16 RP0,0x84EF ; fat_commit.c:231      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x7056
    LDXI16 RP1,[RP3+4] ; fat_commit.c:232      LDXI16 RP1,[RP3+4]
.org 0x7059
    ADD16 RP1,RP1 ; fat_commit.c:233      ADD16 RP1,RP1
.org 0x705B
    ADD16 RP0,RP1 ; fat_commit.c:234      ADD16 RP0,RP1
.org 0x705D
    LDX16 RP0,[RP0] ; fat_commit.c:235      LDX16 RP0,[RP0]
.org 0x705F
    PUSH16 RP0 ; fat_commit.c:236      PUSH16 RP0
.org 0x7061
    LDI16 RP0,0x0000 ; fat_commit.c:237      LDI16 RP0,0x0000
.org 0x7065
    PUSH16 RP0 ; fat_commit.c:238      PUSH16 RP0
.org 0x7067
    LDI16 RP0,0x0000 ; fat_commit.c:239      LDI16 RP0,0x0000
.org 0x706B
    PUSH16 RP0 ; fat_commit.c:240      PUSH16 RP0
.org 0x706D
    LDI16 RP0,0x0000 ; fat_commit.c:241      LDI16 RP0,0x0000
.org 0x7071
    PUSH16 RP0 ; fat_commit.c:242      PUSH16 RP0
.org 0x7073
    CALL 0x7AC0 ; fat_commit.c:243      CALL fn_entry_22
.org 0x7076
    ADJSP +8 ; fat_commit.c:244      ADJSP +8
.org 0x7078
    STXI16 [RP3+2],RP0 ; fat_commit.c:245      STXI16 [RP3+2],RP0
.org 0x707B
    LDXI16 RP0,[RP3+2] ; fat_commit.c:246      LDXI16 RP0,[RP3+2]
.org 0x707E
    OR R0,R1 ; fat_commit.c:247      OR R0,R1
.org 0x7080
    BEQ +6 ; fat_commit.c:248      BEQ L_40
.org 0x7082
    LDXI16 RP0,[RP3+2] ; fat_commit.c:250      LDXI16 RP0,[RP3+2]
.org 0x7085
    JMP 0x77D8 ; fat_commit.c:251      JMP L_1
.org 0x7088
    LDXI16 RP0,[RP3+4] ; fat_commit.c:255      LDXI16 RP0,[RP3+4]
.org 0x708B
    INC16 RP0 ; fat_commit.c:256      INC16 RP0
.org 0x708D
    STXI16 [RP3+4],RP0 ; fat_commit.c:257      STXI16 [RP3+4],RP0
.org 0x7090
    LDXI16 RP0,[RP3+4] ; fat_commit.c:259      LDXI16 RP0,[RP3+4]
.org 0x7093
    LDI16 RP1,0x0009 ; fat_commit.c:260      LDI16 RP1,0x0009
.org 0x7097
    CMP16 RP0,RP1 ; fat_commit.c:261      CMP16 RP0,RP1
.org 0x7099
    BLO -73 ; fat_commit.c:262      BLO L_35
.org 0x709B
    LDI16 RP0,0x0002 ; fat_commit.c:267      LDI16 RP0,0x0002
.org 0x709F
    ST16 [0x8530],RP0 ; fat_commit.c:268      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x70A3
    LDI16 RP0,0x0041 ; fat_commit.c:270      LDI16 RP0,0x0041
.org 0x70A7
    PUSH16 RP0 ; fat_commit.c:271      PUSH16 RP0
.org 0x70A9
    LDI16 RP0,0x0001 ; fat_commit.c:272      LDI16 RP0,0x0001
.org 0x70AD
    PUSH16 RP0 ; fat_commit.c:273      PUSH16 RP0
.org 0x70AF
    CALL 0x789B ; fat_commit.c:274      CALL fn_info_21
.org 0x70B2
    ADJSP +4 ; fat_commit.c:275      ADJSP +4
.org 0x70B4
    STXI16 [RP3+2],RP0 ; fat_commit.c:276      STXI16 [RP3+2],RP0
.org 0x70B7
    LDXI16 RP0,[RP3+2] ; fat_commit.c:277      LDXI16 RP0,[RP3+2]
.org 0x70BA
    OR R0,R1 ; fat_commit.c:278      OR R0,R1
.org 0x70BC
    BEQ +6 ; fat_commit.c:279      BEQ L_42
.org 0x70BE
    LDXI16 RP0,[RP3+2] ; fat_commit.c:281      LDXI16 RP0,[RP3+2]
.org 0x70C1
    JMP 0x77D8 ; fat_commit.c:282      JMP L_1
.org 0x70C4
    LDI16 RP0,0x0047 ; fat_commit.c:284      LDI16 RP0,0x0047
.org 0x70C8
    PUSH16 RP0 ; fat_commit.c:285      PUSH16 RP0
.org 0x70CA
    LDI16 RP0,0x0001 ; fat_commit.c:286      LDI16 RP0,0x0001
.org 0x70CE
    PUSH16 RP0 ; fat_commit.c:287      PUSH16 RP0
.org 0x70D0
    CALL 0x789B ; fat_commit.c:288      CALL fn_info_21
.org 0x70D3
    ADJSP +4 ; fat_commit.c:289      ADJSP +4
.org 0x70D5
    STXI16 [RP3+2],RP0 ; fat_commit.c:290      STXI16 [RP3+2],RP0
.org 0x70D8
    LDXI16 RP0,[RP3+2] ; fat_commit.c:291      LDXI16 RP0,[RP3+2]
.org 0x70DB
    OR R0,R1 ; fat_commit.c:292      OR R0,R1
.org 0x70DD
    BEQ +6 ; fat_commit.c:293      BEQ L_44
.org 0x70DF
    LDXI16 RP0,[RP3+2] ; fat_commit.c:295      LDXI16 RP0,[RP3+2]
.org 0x70E2
    JMP 0x77D8 ; fat_commit.c:296      JMP L_1
.org 0x70E5
    LDI16 RP0,0x0003 ; fat_commit.c:299      LDI16 RP0,0x0003
.org 0x70E9
    ST16 [0x8530],RP0 ; fat_commit.c:300      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x70ED
    LDI16 RP0,0x0000 ; fat_commit.c:302      LDI16 RP0,0x0000
.org 0x70F1
    STXI16 [RP3+4],RP0 ; fat_commit.c:303      STXI16 [RP3+4],RP0
.org 0x70F4
    JR +113 ; fat_commit.c:304      JR L_50
.org 0x70F6
    LDI16 RP0,0xFFFF ; fat_commit.c:307      LDI16 RP0,0xFFFF
.org 0x70FA
    STXI16 [RP3+6],RP0 ; fat_commit.c:308      STXI16 [RP3+6],RP0
.org 0x70FD
    LDXI16 RP0,[RP3+4] ; fat_commit.c:309      LDXI16 RP0,[RP3+4]
.org 0x7100
    LDI16 RP1,0x0008 ; fat_commit.c:310      LDI16 RP1,0x0008
.org 0x7104
    CMP16 RP0,RP1 ; fat_commit.c:311      CMP16 RP0,RP1
.org 0x7106
    BHS +24 ; fat_commit.c:312      BHS L_52
.org 0x7108
    LDI16 RP0,0x84EF ; fat_commit.c:314      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x710C
    PUSH16 RP0 ; fat_commit.c:315      PUSH16 RP0
.org 0x710E
    LDXI16 RP0,[RP3+4] ; fat_commit.c:316      LDXI16 RP0,[RP3+4]
.org 0x7111
    INC16 RP0 ; fat_commit.c:317      INC16 RP0
.org 0x7113
    MOV16 RP1,RP0 ; fat_commit.c:318      MOV16 RP1,RP0
.org 0x7115
    POP16 RP0 ; fat_commit.c:319      POP16 RP0
.org 0x7117
    ADD16 RP1,RP1 ; fat_commit.c:320      ADD16 RP1,RP1
.org 0x7119
    ADD16 RP0,RP1 ; fat_commit.c:321      ADD16 RP0,RP1
.org 0x711B
    LDX16 RP0,[RP0] ; fat_commit.c:322      LDX16 RP0,[RP0]
.org 0x711D
    STXI16 [RP3+6],RP0 ; fat_commit.c:323      STXI16 [RP3+6],RP0
.org 0x7120
    LDI16 RP0,0x84EF ; fat_commit.c:326      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x7124
    LDXI16 RP1,[RP3+4] ; fat_commit.c:327      LDXI16 RP1,[RP3+4]
.org 0x7127
    ADD16 RP1,RP1 ; fat_commit.c:328      ADD16 RP1,RP1
.org 0x7129
    ADD16 RP0,RP1 ; fat_commit.c:329      ADD16 RP0,RP1
.org 0x712B
    LDX16 RP0,[RP0] ; fat_commit.c:330      LDX16 RP0,[RP0]
.org 0x712D
    PUSH16 RP0 ; fat_commit.c:331      PUSH16 RP0
.org 0x712F
    LDI16 RP0,0x0000 ; fat_commit.c:332      LDI16 RP0,0x0000
.org 0x7133
    PUSH16 RP0 ; fat_commit.c:333      PUSH16 RP0
.org 0x7135
    LDXI16 RP0,[RP3+6] ; fat_commit.c:334      LDXI16 RP0,[RP3+6]
.org 0x7138
    PUSH16 RP0 ; fat_commit.c:335      PUSH16 RP0
.org 0x713A
    LDI16 RP0,0x0001 ; fat_commit.c:336      LDI16 RP0,0x0001
.org 0x713E
    PUSH16 RP0 ; fat_commit.c:337      PUSH16 RP0
.org 0x7140
    CALL 0x7AC0 ; fat_commit.c:338      CALL fn_entry_22
.org 0x7143
    ADJSP +8 ; fat_commit.c:339      ADJSP +8
.org 0x7145
    STXI16 [RP3+2],RP0 ; fat_commit.c:340      STXI16 [RP3+2],RP0
.org 0x7148
    LDXI16 RP0,[RP3+2] ; fat_commit.c:341      LDXI16 RP0,[RP3+2]
.org 0x714B
    OR R0,R1 ; fat_commit.c:342      OR R0,R1
.org 0x714D
    BEQ +6 ; fat_commit.c:343      BEQ L_54
.org 0x714F
    LDXI16 RP0,[RP3+2] ; fat_commit.c:345      LDXI16 RP0,[RP3+2]
.org 0x7152
    JMP 0x77D8 ; fat_commit.c:346      JMP L_1
.org 0x7155
    LD16 RP0,[0x852C] ; fat_commit.c:349      LD16 RP0,[c_66735F6661745F636F6D6D6974746564]
.org 0x7159
    INC16 RP0 ; fat_commit.c:350      INC16 RP0
.org 0x715B
    ST16 [0x852C],RP0 ; fat_commit.c:351      ST16 [c_66735F6661745F636F6D6D6974746564+0],RP0
.org 0x715F
    LDXI16 RP0,[RP3+4] ; fat_commit.c:355      LDXI16 RP0,[RP3+4]
.org 0x7162
    INC16 RP0 ; fat_commit.c:356      INC16 RP0
.org 0x7164
    STXI16 [RP3+4],RP0 ; fat_commit.c:357      STXI16 [RP3+4],RP0
.org 0x7167
    LDXI16 RP0,[RP3+4] ; fat_commit.c:359      LDXI16 RP0,[RP3+4]
.org 0x716A
    LDI16 RP1,0x0009 ; fat_commit.c:360      LDI16 RP1,0x0009
.org 0x716E
    CMP16 RP0,RP1 ; fat_commit.c:361      CMP16 RP0,RP1
.org 0x7170
    BHS +3 ; fat_commit.c:362      BHS +3
.org 0x7172
    JMP 0x70F6 ; fat_commit.c:363      JMP L_47
.org 0x7175
    LDI16 RP0,0x0004 ; fat_commit.c:367      LDI16 RP0,0x0004
.org 0x7179
    ST16 [0x8530],RP0 ; fat_commit.c:368      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x717D
    LDI16 RP0,0x0000 ; fat_commit.c:370      LDI16 RP0,0x0000
.org 0x7181
    STXI16 [RP3+4],RP0 ; fat_commit.c:371      STXI16 [RP3+4],RP0
.org 0x7184
    JR +102 ; fat_commit.c:372      JR L_60
.org 0x7186
    LDI16 RP0,0xFFFF ; fat_commit.c:375      LDI16 RP0,0xFFFF
.org 0x718A
    STXI16 [RP3+6],RP0 ; fat_commit.c:376      STXI16 [RP3+6],RP0
.org 0x718D
    LDXI16 RP0,[RP3+4] ; fat_commit.c:377      LDXI16 RP0,[RP3+4]
.org 0x7190
    LDI16 RP1,0x0008 ; fat_commit.c:378      LDI16 RP1,0x0008
.org 0x7194
    CMP16 RP0,RP1 ; fat_commit.c:379      CMP16 RP0,RP1
.org 0x7196
    BHS +24 ; fat_commit.c:380      BHS L_62
.org 0x7198
    LDI16 RP0,0x84EF ; fat_commit.c:382      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x719C
    PUSH16 RP0 ; fat_commit.c:383      PUSH16 RP0
.org 0x719E
    LDXI16 RP0,[RP3+4] ; fat_commit.c:384      LDXI16 RP0,[RP3+4]
.org 0x71A1
    INC16 RP0 ; fat_commit.c:385      INC16 RP0
.org 0x71A3
    MOV16 RP1,RP0 ; fat_commit.c:386      MOV16 RP1,RP0
.org 0x71A5
    POP16 RP0 ; fat_commit.c:387      POP16 RP0
.org 0x71A7
    ADD16 RP1,RP1 ; fat_commit.c:388      ADD16 RP1,RP1
.org 0x71A9
    ADD16 RP0,RP1 ; fat_commit.c:389      ADD16 RP0,RP1
.org 0x71AB
    LDX16 RP0,[RP0] ; fat_commit.c:390      LDX16 RP0,[RP0]
.org 0x71AD
    STXI16 [RP3+6],RP0 ; fat_commit.c:391      STXI16 [RP3+6],RP0
.org 0x71B0
    LDI16 RP0,0x84EF ; fat_commit.c:394      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x71B4
    LDXI16 RP1,[RP3+4] ; fat_commit.c:395      LDXI16 RP1,[RP3+4]
.org 0x71B7
    ADD16 RP1,RP1 ; fat_commit.c:396      ADD16 RP1,RP1
.org 0x71B9
    ADD16 RP0,RP1 ; fat_commit.c:397      ADD16 RP0,RP1
.org 0x71BB
    LDX16 RP0,[RP0] ; fat_commit.c:398      LDX16 RP0,[RP0]
.org 0x71BD
    PUSH16 RP0 ; fat_commit.c:399      PUSH16 RP0
.org 0x71BF
    LDXI16 RP0,[RP3+6] ; fat_commit.c:400      LDXI16 RP0,[RP3+6]
.org 0x71C2
    PUSH16 RP0 ; fat_commit.c:401      PUSH16 RP0
.org 0x71C4
    LDXI16 RP0,[RP3+6] ; fat_commit.c:402      LDXI16 RP0,[RP3+6]
.org 0x71C7
    PUSH16 RP0 ; fat_commit.c:403      PUSH16 RP0
.org 0x71C9
    LDI16 RP0,0x0000 ; fat_commit.c:404      LDI16 RP0,0x0000
.org 0x71CD
    PUSH16 RP0 ; fat_commit.c:405      PUSH16 RP0
.org 0x71CF
    CALL 0x7AC0 ; fat_commit.c:406      CALL fn_entry_22
.org 0x71D2
    ADJSP +8 ; fat_commit.c:407      ADJSP +8
.org 0x71D4
    STXI16 [RP3+2],RP0 ; fat_commit.c:408      STXI16 [RP3+2],RP0
.org 0x71D7
    LDXI16 RP0,[RP3+2] ; fat_commit.c:409      LDXI16 RP0,[RP3+2]
.org 0x71DA
    OR R0,R1 ; fat_commit.c:410      OR R0,R1
.org 0x71DC
    BEQ +6 ; fat_commit.c:411      BEQ L_64
.org 0x71DE
    LDXI16 RP0,[RP3+2] ; fat_commit.c:413      LDXI16 RP0,[RP3+2]
.org 0x71E1
    JMP 0x77D8 ; fat_commit.c:414      JMP L_1
.org 0x71E4
    LDXI16 RP0,[RP3+4] ; fat_commit.c:419      LDXI16 RP0,[RP3+4]
.org 0x71E7
    INC16 RP0 ; fat_commit.c:420      INC16 RP0
.org 0x71E9
    STXI16 [RP3+4],RP0 ; fat_commit.c:421      STXI16 [RP3+4],RP0
.org 0x71EC
    LDXI16 RP0,[RP3+4] ; fat_commit.c:423      LDXI16 RP0,[RP3+4]
.org 0x71EF
    LDI16 RP1,0x0009 ; fat_commit.c:424      LDI16 RP1,0x0009
.org 0x71F3
    CMP16 RP0,RP1 ; fat_commit.c:425      CMP16 RP0,RP1
.org 0x71F5
    BLO -113 ; fat_commit.c:426      BLO L_57
.org 0x71F7
    LDI16 RP0,0x0005 ; fat_commit.c:431      LDI16 RP0,0x0005
.org 0x71FB
    ST16 [0x8530],RP0 ; fat_commit.c:432      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x71FF
    LDXI16 RP0,[RP3+0] ; fat_commit.c:434      LDXI16 RP0,[RP3+0]
.org 0x7202
    PUSH16 RP0 ; fat_commit.c:435      PUSH16 RP0
.org 0x7204
    CALL 0x521C ; fat_commit.c:436      CALL c_66735F6C6F6F6B7570
.org 0x7207
    ADJSP +2 ; fat_commit.c:437      ADJSP +2
.org 0x7209
    STXI16 [RP3+2],RP0 ; fat_commit.c:438      STXI16 [RP3+2],RP0
.org 0x720C
    LD R0,[0x8505] ; fat_commit.c:440      LD R0,[c_66735F7265706C616365]
.org 0x7210
    LDI R1,0x00 ; fat_commit.c:441      LDI R1,0
.org 0x7213
    OR R0,R1 ; fat_commit.c:442      OR R0,R1
.org 0x7215
    BNE +3 ; fat_commit.c:443      BNE +3
.org 0x7217
    JMP 0x729A ; fat_commit.c:444      JMP L_66
.org 0x721A
    LDXI16 RP0,[RP3+2] ; fat_commit.c:446      LDXI16 RP0,[RP3+2]
.org 0x721D
    OR R0,R1 ; fat_commit.c:447      OR R0,R1
.org 0x721F
    BNE +40 ; fat_commit.c:448      BNE L_75
.org 0x7221
    LD16 RP0,[0x84DE] ; fat_commit.c:450      LD16 RP0,[c_66735F666F756E645F636C7573746572]
.org 0x7225
    PUSH16 RP0 ; fat_commit.c:451      PUSH16 RP0
.org 0x7227
    LDI16 RP0,0x8506 ; fat_commit.c:452      LDI16 RP0,c_66735F6F6C645F636C757374657273
.org 0x722B
    LDX16 RP0,[RP0] ; fat_commit.c:453      LDX16 RP0,[RP0]
.org 0x722D
    MOV16 RP1,RP0 ; fat_commit.c:454      MOV16 RP1,RP0
.org 0x722F
    POP16 RP0 ; fat_commit.c:455      POP16 RP0
.org 0x7231
    CMP16 RP0,RP1 ; fat_commit.c:456      CMP16 RP0,RP1
.org 0x7233
    LDI16 RP0,0x0001 ; fat_commit.c:457      LDI16 RP0,1
.org 0x7237
    BNE +4 ; fat_commit.c:458      BNE +4
.org 0x7239
    LDI16 RP0,0x0000 ; fat_commit.c:459      LDI16 RP0,0
.org 0x723D
    OR R0,R1 ; fat_commit.c:460      OR R0,R1
.org 0x723F
    LDI16 RP0,0x0000 ; fat_commit.c:461      LDI16 RP0,0
.org 0x7243
    BEQ +2 ; fat_commit.c:462      BEQ +2
.org 0x7245
    INC16 RP0 ; fat_commit.c:463      INC16 RP0
.org 0x7247
    JR +4 ; fat_commit.c:464      JR L_76
.org 0x7249
    LDI16 RP0,0x0001 ; fat_commit.c:466      LDI16 RP0,1
.org 0x724D
    OR R0,R1 ; fat_commit.c:468      OR R0,R1
.org 0x724F
    BNE +32 ; fat_commit.c:469      BNE L_73
.org 0x7251
    LD16 RP0,[0x84E0] ; fat_commit.c:471      LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
.org 0x7255
    LDI16 RP1,0x10F0 ; fat_commit.c:472      LDI16 RP1,0x10F0
.org 0x7259
    CMP16 RP0,RP1 ; fat_commit.c:473      CMP16 RP0,RP1
.org 0x725B
    LDI16 RP0,0x0001 ; fat_commit.c:474      LDI16 RP0,1
.org 0x725F
    BNE +4 ; fat_commit.c:475      BNE +4
.org 0x7261
    LDI16 RP0,0x0000 ; fat_commit.c:476      LDI16 RP0,0
.org 0x7265
    OR R0,R1 ; fat_commit.c:477      OR R0,R1
.org 0x7267
    LDI16 RP0,0x0000 ; fat_commit.c:478      LDI16 RP0,0
.org 0x726B
    BEQ +2 ; fat_commit.c:479      BEQ +2
.org 0x726D
    INC16 RP0 ; fat_commit.c:480      INC16 RP0
.org 0x726F
    JR +4 ; fat_commit.c:481      JR L_74
.org 0x7271
    LDI16 RP0,0x0001 ; fat_commit.c:483      LDI16 RP0,1
.org 0x7275
    OR R0,R1 ; fat_commit.c:485      OR R0,R1
.org 0x7277
    BNE +16 ; fat_commit.c:486      BNE L_71
.org 0x7279
    LD16 RP0,[0x84E2] ; fat_commit.c:488      LD16 RP0,[c_66735F666F756E645F73697A655F6869]
.org 0x727D
    OR R0,R1 ; fat_commit.c:489      OR R0,R1
.org 0x727F
    LDI16 RP0,0x0000 ; fat_commit.c:490      LDI16 RP0,0
.org 0x7283
    BEQ +2 ; fat_commit.c:491      BEQ +2
.org 0x7285
    INC16 RP0 ; fat_commit.c:492      INC16 RP0
.org 0x7287
    JR +4 ; fat_commit.c:493      JR L_72
.org 0x7289
    LDI16 RP0,0x0001 ; fat_commit.c:495      LDI16 RP0,1
.org 0x728D
    OR R0,R1 ; fat_commit.c:497      OR R0,R1
.org 0x728F
    BEQ +7 ; fat_commit.c:498      BEQ L_69
.org 0x7291
    LDI16 RP0,0x7701 ; fat_commit.c:500      LDI16 RP0,0x7701
.org 0x7295
    JMP 0x77D8 ; fat_commit.c:501      JMP L_1
.org 0x7298
    JR +18 ; fat_commit.c:504      JR L_67
.org 0x729A
    LDXI16 RP0,[RP3+2] ; fat_commit.c:507      LDXI16 RP0,[RP3+2]
.org 0x729D
    LDI16 RP1,0x7203 ; fat_commit.c:508      LDI16 RP1,0x7203
.org 0x72A1
    CMP16 RP0,RP1 ; fat_commit.c:509      CMP16 RP0,RP1
.org 0x72A3
    BEQ +7 ; fat_commit.c:510      BEQ L_77
.org 0x72A5
    LDI16 RP0,0x7701 ; fat_commit.c:512      LDI16 RP0,0x7701
.org 0x72A9
    JMP 0x77D8 ; fat_commit.c:513      JMP L_1
.org 0x72AC
    LDI16 RP0,0x0462 ; fat_commit.c:517      LDI16 RP0,0x0462
.org 0x72B0
    PUSH16 RP0 ; fat_commit.c:518      PUSH16 RP0
.org 0x72B2
    LDI16 RP0,0x0000 ; fat_commit.c:519      LDI16 RP0,0x0000
.org 0x72B6
    PUSH16 RP0 ; fat_commit.c:520      PUSH16 RP0
.org 0x72B8
    LDI16 RP0,0x82D6 ; fat_commit.c:521      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x72BC
    PUSH16 RP0 ; fat_commit.c:522      PUSH16 RP0
.org 0x72BE
    CALL 0x4ECE ; fat_commit.c:523      CALL c_66735F73645F72656164
.org 0x72C1
    ADJSP +6 ; fat_commit.c:524      ADJSP +6
.org 0x72C3
    STXI16 [RP3+2],RP0 ; fat_commit.c:525      STXI16 [RP3+2],RP0
.org 0x72C6
    LDXI16 RP0,[RP3+2] ; fat_commit.c:526      LDXI16 RP0,[RP3+2]
.org 0x72C9
    OR R0,R1 ; fat_commit.c:527      OR R0,R1
.org 0x72CB
    BEQ +6 ; fat_commit.c:528      BEQ L_79
.org 0x72CD
    LDXI16 RP0,[RP3+2] ; fat_commit.c:530      LDXI16 RP0,[RP3+2]
.org 0x72D0
    JMP 0x77D8 ; fat_commit.c:531      JMP L_1
.org 0x72D3
    LD16 RP0,[0x8501] ; fat_commit.c:534      LD16 RP0,[c_66735F706C616E5F6469725F6F6666736574]
.org 0x72D7
    STXI16 [RP3+6],RP0 ; fat_commit.c:535      STXI16 [RP3+6],RP0
.org 0x72DA
    LDXI16 RP0,[RP3+6] ; fat_commit.c:537      LDXI16 RP0,[RP3+6]
.org 0x72DD
    LDI16 RP1,0x0200 ; fat_commit.c:538      LDI16 RP1,0x0200
.org 0x72E1
    CMP16 RP0,RP1 ; fat_commit.c:539      CMP16 RP0,RP1
.org 0x72E3
    BHS +21 ; fat_commit.c:540      BHS L_83
.org 0x72E5
    LDXI16 RP0,[RP3+6] ; fat_commit.c:542      LDXI16 RP0,[RP3+6]
.org 0x72E8
    ANDI R0,0x1F ; fat_commit.c:543      ANDI R0,31
.org 0x72EB
    LDI R1,0x00 ; fat_commit.c:544      LDI R1,0
.org 0x72EE
    OR R0,R1 ; fat_commit.c:545      OR R0,R1
.org 0x72F0
    LDI16 RP0,0x0000 ; fat_commit.c:546      LDI16 RP0,0
.org 0x72F4
    BEQ +2 ; fat_commit.c:547      BEQ +2
.org 0x72F6
    INC16 RP0 ; fat_commit.c:548      INC16 RP0
.org 0x72F8
    JR +4 ; fat_commit.c:549      JR L_84
.org 0x72FA
    LDI16 RP0,0x0001 ; fat_commit.c:551      LDI16 RP0,1
.org 0x72FE
    OR R0,R1 ; fat_commit.c:553      OR R0,R1
.org 0x7300
    BEQ +7 ; fat_commit.c:554      BEQ L_81
.org 0x7302
    LDI16 RP0,0x7702 ; fat_commit.c:556      LDI16 RP0,0x7702
.org 0x7306
    JMP 0x77D8 ; fat_commit.c:557      JMP L_1
.org 0x7309
    LD R0,[0x8505] ; fat_commit.c:560      LD R0,[c_66735F7265706C616365]
.org 0x730D
    LDI R1,0x00 ; fat_commit.c:561      LDI R1,0
.org 0x7310
    OR R0,R1 ; fat_commit.c:562      OR R0,R1
.org 0x7312
    BNE +3 ; fat_commit.c:563      BNE +3
.org 0x7314
    JMP 0x742E ; fat_commit.c:564      JMP L_85
.org 0x7317
    LDI16 RP0,0x82D6 ; fat_commit.c:566      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x731B
    PUSH16 RP0 ; fat_commit.c:567      PUSH16 RP0
.org 0x731D
    LDXI16 RP0,[RP3+0] ; fat_commit.c:568      LDXI16 RP0,[RP3+0]
.org 0x7320
    PUSH16 RP0 ; fat_commit.c:569      PUSH16 RP0
.org 0x7322
    CALL 0x50E1 ; fat_commit.c:570      CALL c_66735F6469725F7363616E
.org 0x7325
    ADJSP +4 ; fat_commit.c:571      ADJSP +4
.org 0x7327
    LDXI16 RP1,[RP3+6] ; fat_commit.c:572      LDXI16 RP1,[RP3+6]
.org 0x732A
    CMP16 RP0,RP1 ; fat_commit.c:573      CMP16 RP0,RP1
.org 0x732C
    BNE +54 ; fat_commit.c:574      BNE L_98
.org 0x732E
    LDI16 RP0,0x82D6 ; fat_commit.c:576      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7332
    PUSH16 RP0 ; fat_commit.c:577      PUSH16 RP0
.org 0x7334
    LDXI16 RP0,[RP3+6] ; fat_commit.c:578      LDXI16 RP0,[RP3+6]
.org 0x7337
    LDI16 RP1,0x000B ; fat_commit.c:579      LDI16 RP1,0x000B
.org 0x733B
    ADD16 RP0,RP1 ; fat_commit.c:580      ADD16 RP0,RP1
.org 0x733D
    MOV16 RP1,RP0 ; fat_commit.c:581      MOV16 RP1,RP0
.org 0x733F
    POP16 RP0 ; fat_commit.c:582      POP16 RP0
.org 0x7341
    ADD16 RP0,RP1 ; fat_commit.c:583      ADD16 RP0,RP1
.org 0x7343
    LDX R0,[RP0] ; fat_commit.c:584      LDX R0,[RP0]
.org 0x7345
    LDI R1,0x00 ; fat_commit.c:585      LDI R1,0
.org 0x7348
    LDI16 RP1,0x0020 ; fat_commit.c:586      LDI16 RP1,0x0020
.org 0x734C
    CMP16 RP0,RP1 ; fat_commit.c:587      CMP16 RP0,RP1
.org 0x734E
    LDI16 RP0,0x0001 ; fat_commit.c:588      LDI16 RP0,1
.org 0x7352
    BNE +4 ; fat_commit.c:589      BNE +4
.org 0x7354
    LDI16 RP0,0x0000 ; fat_commit.c:590      LDI16 RP0,0
.org 0x7358
    OR R0,R1 ; fat_commit.c:591      OR R0,R1
.org 0x735A
    LDI16 RP0,0x0000 ; fat_commit.c:592      LDI16 RP0,0
.org 0x735E
    BEQ +2 ; fat_commit.c:593      BEQ +2
.org 0x7360
    INC16 RP0 ; fat_commit.c:594      INC16 RP0
.org 0x7362
    JR +4 ; fat_commit.c:595      JR L_99
.org 0x7364
    LDI16 RP0,0x0001 ; fat_commit.c:597      LDI16 RP0,1
.org 0x7368
    OR R0,R1 ; fat_commit.c:599      OR R0,R1
.org 0x736A
    BNE +52 ; fat_commit.c:600      BNE L_96
.org 0x736C
    LDXI16 RP0,[RP3+6] ; fat_commit.c:602      LDXI16 RP0,[RP3+6]
.org 0x736F
    LDI16 RP1,0x001A ; fat_commit.c:603      LDI16 RP1,0x001A
.org 0x7373
    ADD16 RP0,RP1 ; fat_commit.c:604      ADD16 RP0,RP1
.org 0x7375
    PUSH16 RP0 ; fat_commit.c:605      PUSH16 RP0
.org 0x7377
    CALL 0x77DF ; fat_commit.c:606      CALL fn_word_19
.org 0x737A
    ADJSP +2 ; fat_commit.c:607      ADJSP +2
.org 0x737C
    PUSH16 RP0 ; fat_commit.c:608      PUSH16 RP0
.org 0x737E
    LDI16 RP0,0x8506 ; fat_commit.c:609      LDI16 RP0,c_66735F6F6C645F636C757374657273
.org 0x7382
    LDX16 RP0,[RP0] ; fat_commit.c:610      LDX16 RP0,[RP0]
.org 0x7384
    MOV16 RP1,RP0 ; fat_commit.c:611      MOV16 RP1,RP0
.org 0x7386
    POP16 RP0 ; fat_commit.c:612      POP16 RP0
.org 0x7388
    CMP16 RP0,RP1 ; fat_commit.c:613      CMP16 RP0,RP1
.org 0x738A
    LDI16 RP0,0x0001 ; fat_commit.c:614      LDI16 RP0,1
.org 0x738E
    BNE +4 ; fat_commit.c:615      BNE +4
.org 0x7390
    LDI16 RP0,0x0000 ; fat_commit.c:616      LDI16 RP0,0
.org 0x7394
    OR R0,R1 ; fat_commit.c:617      OR R0,R1
.org 0x7396
    LDI16 RP0,0x0000 ; fat_commit.c:618      LDI16 RP0,0
.org 0x739A
    BEQ +2 ; fat_commit.c:619      BEQ +2
.org 0x739C
    INC16 RP0 ; fat_commit.c:620      INC16 RP0
.org 0x739E
    JR +4 ; fat_commit.c:621      JR L_97
.org 0x73A0
    LDI16 RP0,0x0001 ; fat_commit.c:623      LDI16 RP0,1
.org 0x73A4
    OR R0,R1 ; fat_commit.c:625      OR R0,R1
.org 0x73A6
    BNE +28 ; fat_commit.c:626      BNE L_94
.org 0x73A8
    LDXI16 RP0,[RP3+6] ; fat_commit.c:628      LDXI16 RP0,[RP3+6]
.org 0x73AB
    LDI16 RP1,0x0014 ; fat_commit.c:629      LDI16 RP1,0x0014
.org 0x73AF
    ADD16 RP0,RP1 ; fat_commit.c:630      ADD16 RP0,RP1
.org 0x73B1
    PUSH16 RP0 ; fat_commit.c:631      PUSH16 RP0
.org 0x73B3
    CALL 0x77DF ; fat_commit.c:632      CALL fn_word_19
.org 0x73B6
    ADJSP +2 ; fat_commit.c:633      ADJSP +2
.org 0x73B8
    OR R0,R1 ; fat_commit.c:634      OR R0,R1
.org 0x73BA
    LDI16 RP0,0x0000 ; fat_commit.c:635      LDI16 RP0,0
.org 0x73BE
    BEQ +2 ; fat_commit.c:636      BEQ +2
.org 0x73C0
    INC16 RP0 ; fat_commit.c:637      INC16 RP0
.org 0x73C2
    JR +4 ; fat_commit.c:638      JR L_95
.org 0x73C4
    LDI16 RP0,0x0001 ; fat_commit.c:640      LDI16 RP0,1
.org 0x73C8
    OR R0,R1 ; fat_commit.c:642      OR R0,R1
.org 0x73CA
    BNE +44 ; fat_commit.c:643      BNE L_92
.org 0x73CC
    LDXI16 RP0,[RP3+6] ; fat_commit.c:645      LDXI16 RP0,[RP3+6]
.org 0x73CF
    LDI16 RP1,0x001C ; fat_commit.c:646      LDI16 RP1,0x001C
.org 0x73D3
    ADD16 RP0,RP1 ; fat_commit.c:647      ADD16 RP0,RP1
.org 0x73D5
    PUSH16 RP0 ; fat_commit.c:648      PUSH16 RP0
.org 0x73D7
    CALL 0x77DF ; fat_commit.c:649      CALL fn_word_19
.org 0x73DA
    ADJSP +2 ; fat_commit.c:650      ADJSP +2
.org 0x73DC
    LDI16 RP1,0x10F0 ; fat_commit.c:651      LDI16 RP1,0x10F0
.org 0x73E0
    CMP16 RP0,RP1 ; fat_commit.c:652      CMP16 RP0,RP1
.org 0x73E2
    LDI16 RP0,0x0001 ; fat_commit.c:653      LDI16 RP0,1
.org 0x73E6
    BNE +4 ; fat_commit.c:654      BNE +4
.org 0x73E8
    LDI16 RP0,0x0000 ; fat_commit.c:655      LDI16 RP0,0
.org 0x73EC
    OR R0,R1 ; fat_commit.c:656      OR R0,R1
.org 0x73EE
    LDI16 RP0,0x0000 ; fat_commit.c:657      LDI16 RP0,0
.org 0x73F2
    BEQ +2 ; fat_commit.c:658      BEQ +2
.org 0x73F4
    INC16 RP0 ; fat_commit.c:659      INC16 RP0
.org 0x73F6
    JR +4 ; fat_commit.c:660      JR L_93
.org 0x73F8
    LDI16 RP0,0x0001 ; fat_commit.c:662      LDI16 RP0,1
.org 0x73FC
    OR R0,R1 ; fat_commit.c:664      OR R0,R1
.org 0x73FE
    BNE +28 ; fat_commit.c:665      BNE L_90
.org 0x7400
    LDXI16 RP0,[RP3+6] ; fat_commit.c:667      LDXI16 RP0,[RP3+6]
.org 0x7403
    LDI16 RP1,0x001E ; fat_commit.c:668      LDI16 RP1,0x001E
.org 0x7407
    ADD16 RP0,RP1 ; fat_commit.c:669      ADD16 RP0,RP1
.org 0x7409
    PUSH16 RP0 ; fat_commit.c:670      PUSH16 RP0
.org 0x740B
    CALL 0x77DF ; fat_commit.c:671      CALL fn_word_19
.org 0x740E
    ADJSP +2 ; fat_commit.c:672      ADJSP +2
.org 0x7410
    OR R0,R1 ; fat_commit.c:673      OR R0,R1
.org 0x7412
    LDI16 RP0,0x0000 ; fat_commit.c:674      LDI16 RP0,0
.org 0x7416
    BEQ +2 ; fat_commit.c:675      BEQ +2
.org 0x7418
    INC16 RP0 ; fat_commit.c:676      INC16 RP0
.org 0x741A
    JR +4 ; fat_commit.c:677      JR L_91
.org 0x741C
    LDI16 RP0,0x0001 ; fat_commit.c:679      LDI16 RP0,1
.org 0x7420
    OR R0,R1 ; fat_commit.c:681      OR R0,R1
.org 0x7422
    BEQ +7 ; fat_commit.c:682      BEQ L_88
.org 0x7424
    LDI16 RP0,0x7702 ; fat_commit.c:684      LDI16 RP0,0x7702
.org 0x7428
    JMP 0x77D8 ; fat_commit.c:685      JMP L_1
.org 0x742B
    JMP 0x7656 ; fat_commit.c:688      JMP L_86
.org 0x742E
    LDI16 RP0,0x82D6 ; fat_commit.c:691      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7432
    LDXI16 RP1,[RP3+6] ; fat_commit.c:692      LDXI16 RP1,[RP3+6]
.org 0x7435
    ADD16 RP0,RP1 ; fat_commit.c:693      ADD16 RP0,RP1
.org 0x7437
    LDX R0,[RP0] ; fat_commit.c:694      LDX R0,[RP0]
.org 0x7439
    LDI R1,0x00 ; fat_commit.c:695      LDI R1,0
.org 0x743C
    OR R0,R1 ; fat_commit.c:696      OR R0,R1
.org 0x743E
    BEQ +42 ; fat_commit.c:697      BEQ L_103
.org 0x7440
    LDI16 RP0,0x82D6 ; fat_commit.c:699      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7444
    LDXI16 RP1,[RP3+6] ; fat_commit.c:700      LDXI16 RP1,[RP3+6]
.org 0x7447
    ADD16 RP0,RP1 ; fat_commit.c:701      ADD16 RP0,RP1
.org 0x7449
    LDX R0,[RP0] ; fat_commit.c:702      LDX R0,[RP0]
.org 0x744B
    LDI R1,0x00 ; fat_commit.c:703      LDI R1,0
.org 0x744E
    LDI16 RP1,0x00E5 ; fat_commit.c:704      LDI16 RP1,0x00E5
.org 0x7452
    CMP16 RP0,RP1 ; fat_commit.c:705      CMP16 RP0,RP1
.org 0x7454
    LDI16 RP0,0x0001 ; fat_commit.c:706      LDI16 RP0,1
.org 0x7458
    BNE +4 ; fat_commit.c:707      BNE +4
.org 0x745A
    LDI16 RP0,0x0000 ; fat_commit.c:708      LDI16 RP0,0
.org 0x745E
    OR R0,R1 ; fat_commit.c:709      OR R0,R1
.org 0x7460
    LDI16 RP0,0x0000 ; fat_commit.c:710      LDI16 RP0,0
.org 0x7464
    BEQ +2 ; fat_commit.c:711      BEQ +2
.org 0x7466
    INC16 RP0 ; fat_commit.c:712      INC16 RP0
.org 0x7468
    JR +4 ; fat_commit.c:713      JR L_104
.org 0x746A
    LDI16 RP0,0x0000 ; fat_commit.c:715      LDI16 RP0,0
.org 0x746E
    OR R0,R1 ; fat_commit.c:717      OR R0,R1
.org 0x7470
    BEQ +7 ; fat_commit.c:718      BEQ L_101
.org 0x7472
    LDI16 RP0,0x7702 ; fat_commit.c:720      LDI16 RP0,0x7702
.org 0x7476
    JMP 0x77D8 ; fat_commit.c:721      JMP L_1
.org 0x7479
    LDI16 RP0,0x82D6 ; fat_commit.c:724      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x747D
    LDXI16 RP1,[RP3+6] ; fat_commit.c:725      LDXI16 RP1,[RP3+6]
.org 0x7480
    ADD16 RP0,RP1 ; fat_commit.c:726      ADD16 RP0,RP1
.org 0x7482
    LDX R0,[RP0] ; fat_commit.c:727      LDX R0,[RP0]
.org 0x7484
    LDI R1,0x00 ; fat_commit.c:728      LDI R1,0
.org 0x7487
    OR R0,R1 ; fat_commit.c:729      OR R0,R1
.org 0x7489
    LDI16 RP0,0x0000 ; fat_commit.c:730      LDI16 RP0,0
.org 0x748D
    BNE +2 ; fat_commit.c:731      BNE +2
.org 0x748F
    INC16 RP0 ; fat_commit.c:732      INC16 RP0
.org 0x7491
    OR R0,R1 ; fat_commit.c:733      OR R0,R1
.org 0x7493
    BEQ +65 ; fat_commit.c:734      BEQ L_107
.org 0x7495
    LDXI16 RP0,[RP3+6] ; fat_commit.c:736      LDXI16 RP0,[RP3+6]
.org 0x7498
    LDI16 RP1,0x01E0 ; fat_commit.c:737      LDI16 RP1,0x01E0
.org 0x749C
    CMP16 RP0,RP1 ; fat_commit.c:738      CMP16 RP0,RP1
.org 0x749E
    BHS +38 ; fat_commit.c:739      BHS L_109
.org 0x74A0
    LDI16 RP0,0x82D6 ; fat_commit.c:741      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x74A4
    PUSH16 RP0 ; fat_commit.c:742      PUSH16 RP0
.org 0x74A6
    LDXI16 RP0,[RP3+6] ; fat_commit.c:743      LDXI16 RP0,[RP3+6]
.org 0x74A9
    LDI16 RP1,0x0020 ; fat_commit.c:744      LDI16 RP1,0x0020
.org 0x74AD
    ADD16 RP0,RP1 ; fat_commit.c:745      ADD16 RP0,RP1
.org 0x74AF
    MOV16 RP1,RP0 ; fat_commit.c:746      MOV16 RP1,RP0
.org 0x74B1
    POP16 RP0 ; fat_commit.c:747      POP16 RP0
.org 0x74B3
    ADD16 RP0,RP1 ; fat_commit.c:748      ADD16 RP0,RP1
.org 0x74B5
    LDX R0,[RP0] ; fat_commit.c:749      LDX R0,[RP0]
.org 0x74B7
    LDI R1,0x00 ; fat_commit.c:750      LDI R1,0
.org 0x74BA
    OR R0,R1 ; fat_commit.c:751      OR R0,R1
.org 0x74BC
    LDI16 RP0,0x0000 ; fat_commit.c:752      LDI16 RP0,0
.org 0x74C0
    BEQ +2 ; fat_commit.c:753      BEQ +2
.org 0x74C2
    INC16 RP0 ; fat_commit.c:754      INC16 RP0
.org 0x74C4
    JR +4 ; fat_commit.c:755      JR L_110
.org 0x74C6
    LDI16 RP0,0x0001 ; fat_commit.c:757      LDI16 RP0,1
.org 0x74CA
    OR R0,R1 ; fat_commit.c:759      OR R0,R1
.org 0x74CC
    LDI16 RP0,0x0000 ; fat_commit.c:760      LDI16 RP0,0
.org 0x74D0
    BEQ +2 ; fat_commit.c:761      BEQ +2
.org 0x74D2
    INC16 RP0 ; fat_commit.c:762      INC16 RP0
.org 0x74D4
    JR +4 ; fat_commit.c:763      JR L_108
.org 0x74D6
    LDI16 RP0,0x0000 ; fat_commit.c:765      LDI16 RP0,0
.org 0x74DA
    OR R0,R1 ; fat_commit.c:767      OR R0,R1
.org 0x74DC
    BEQ +7 ; fat_commit.c:768      BEQ L_105
.org 0x74DE
    LDI16 RP0,0x7702 ; fat_commit.c:770      LDI16 RP0,0x7702
.org 0x74E2
    JMP 0x77D8 ; fat_commit.c:771      JMP L_1
.org 0x74E5
    LDXI16 RP0,[RP3+6] ; fat_commit.c:774      LDXI16 RP0,[RP3+6]
.org 0x74E8
    OR R0,R1 ; fat_commit.c:775      OR R0,R1
.org 0x74EA
    BEQ +54 ; fat_commit.c:776      BEQ L_115
.org 0x74EC
    LDI16 RP0,0x82D6 ; fat_commit.c:778      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x74F0
    PUSH16 RP0 ; fat_commit.c:779      PUSH16 RP0
.org 0x74F2
    LDXI16 RP0,[RP3+6] ; fat_commit.c:780      LDXI16 RP0,[RP3+6]
.org 0x74F5
    LDI16 RP1,0x0020 ; fat_commit.c:781      LDI16 RP1,0x0020
.org 0x74F9
    SUB16 RP0,RP1 ; fat_commit.c:782      SUB16 RP0,RP1
.org 0x74FB
    MOV16 RP1,RP0 ; fat_commit.c:783      MOV16 RP1,RP0
.org 0x74FD
    POP16 RP0 ; fat_commit.c:784      POP16 RP0
.org 0x74FF
    ADD16 RP0,RP1 ; fat_commit.c:785      ADD16 RP0,RP1
.org 0x7501
    LDX R0,[RP0] ; fat_commit.c:786      LDX R0,[RP0]
.org 0x7503
    LDI R1,0x00 ; fat_commit.c:787      LDI R1,0
.org 0x7506
    LDI16 RP1,0x00E5 ; fat_commit.c:788      LDI16 RP1,0x00E5
.org 0x750A
    CMP16 RP0,RP1 ; fat_commit.c:789      CMP16 RP0,RP1
.org 0x750C
    LDI16 RP0,0x0001 ; fat_commit.c:790      LDI16 RP0,1
.org 0x7510
    BNE +4 ; fat_commit.c:791      BNE +4
.org 0x7512
    LDI16 RP0,0x0000 ; fat_commit.c:792      LDI16 RP0,0
.org 0x7516
    OR R0,R1 ; fat_commit.c:793      OR R0,R1
.org 0x7518
    LDI16 RP0,0x0000 ; fat_commit.c:794      LDI16 RP0,0
.org 0x751C
    BEQ +2 ; fat_commit.c:795      BEQ +2
.org 0x751E
    INC16 RP0 ; fat_commit.c:796      INC16 RP0
.org 0x7520
    JR +4 ; fat_commit.c:797      JR L_116
.org 0x7522
    LDI16 RP0,0x0000 ; fat_commit.c:799      LDI16 RP0,0
.org 0x7526
    OR R0,R1 ; fat_commit.c:801      OR R0,R1
.org 0x7528
    BEQ +54 ; fat_commit.c:802      BEQ L_113
.org 0x752A
    LDI16 RP0,0x82D6 ; fat_commit.c:804      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x752E
    PUSH16 RP0 ; fat_commit.c:805      PUSH16 RP0
.org 0x7530
    LDXI16 RP0,[RP3+6] ; fat_commit.c:806      LDXI16 RP0,[RP3+6]
.org 0x7533
    LDI16 RP1,0x0015 ; fat_commit.c:807      LDI16 RP1,0x0015
.org 0x7537
    SUB16 RP0,RP1 ; fat_commit.c:808      SUB16 RP0,RP1
.org 0x7539
    MOV16 RP1,RP0 ; fat_commit.c:809      MOV16 RP1,RP0
.org 0x753B
    POP16 RP0 ; fat_commit.c:810      POP16 RP0
.org 0x753D
    ADD16 RP0,RP1 ; fat_commit.c:811      ADD16 RP0,RP1
.org 0x753F
    LDX R0,[RP0] ; fat_commit.c:812      LDX R0,[RP0]
.org 0x7541
    LDI R1,0x00 ; fat_commit.c:813      LDI R1,0
.org 0x7544
    LDI16 RP1,0x000F ; fat_commit.c:814      LDI16 RP1,0x000F
.org 0x7548
    CMP16 RP0,RP1 ; fat_commit.c:815      CMP16 RP0,RP1
.org 0x754A
    LDI16 RP0,0x0001 ; fat_commit.c:816      LDI16 RP0,1
.org 0x754E
    BEQ +4 ; fat_commit.c:817      BEQ +4
.org 0x7550
    LDI16 RP0,0x0000 ; fat_commit.c:818      LDI16 RP0,0
.org 0x7554
    OR R0,R1 ; fat_commit.c:819      OR R0,R1
.org 0x7556
    LDI16 RP0,0x0000 ; fat_commit.c:820      LDI16 RP0,0
.org 0x755A
    BEQ +2 ; fat_commit.c:821      BEQ +2
.org 0x755C
    INC16 RP0 ; fat_commit.c:822      INC16 RP0
.org 0x755E
    JR +4 ; fat_commit.c:823      JR L_114
.org 0x7560
    LDI16 RP0,0x0000 ; fat_commit.c:825      LDI16 RP0,0
.org 0x7564
    OR R0,R1 ; fat_commit.c:827      OR R0,R1
.org 0x7566
    BEQ +7 ; fat_commit.c:828      BEQ L_111
.org 0x7568
    LDI16 RP0,0x7702 ; fat_commit.c:830      LDI16 RP0,0x7702
.org 0x756C
    JMP 0x77D8 ; fat_commit.c:831      JMP L_1
.org 0x756F
    LDI16 RP0,0x0000 ; fat_commit.c:834      LDI16 RP0,0x0000
.org 0x7573
    STXI16 [RP3+4],RP0 ; fat_commit.c:835      STXI16 [RP3+4],RP0
.org 0x7576
    JR +41 ; fat_commit.c:836      JR L_121
.org 0x7578
    LDI16 RP0,0x82D6 ; fat_commit.c:838      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x757C
    PUSH16 RP0 ; fat_commit.c:839      PUSH16 RP0
.org 0x757E
    LDXI16 RP0,[RP3+6] ; fat_commit.c:840      LDXI16 RP0,[RP3+6]
.org 0x7581
    LDXI16 RP1,[RP3+4] ; fat_commit.c:841      LDXI16 RP1,[RP3+4]
.org 0x7584
    ADD16 RP0,RP1 ; fat_commit.c:842      ADD16 RP0,RP1
.org 0x7586
    MOV16 RP1,RP0 ; fat_commit.c:843      MOV16 RP1,RP0
.org 0x7588
    POP16 RP0 ; fat_commit.c:844      POP16 RP0
.org 0x758A
    ADD16 RP0,RP1 ; fat_commit.c:845      ADD16 RP0,RP1
.org 0x758C
    PUSH16 RP0 ; fat_commit.c:846      PUSH16 RP0
.org 0x758E
    LDI16 RP0,0x0000 ; fat_commit.c:847      LDI16 RP0,0x0000
.org 0x7592
    LDI R1,0x00 ; fat_commit.c:848      LDI R1,0
.org 0x7595
    POP16 RP1 ; fat_commit.c:849      POP16 RP1
.org 0x7597
    STX [RP1],R0 ; fat_commit.c:850      STX [RP1],R0
.org 0x7599
    LDXI16 RP0,[RP3+4] ; fat_commit.c:852      LDXI16 RP0,[RP3+4]
.org 0x759C
    INC16 RP0 ; fat_commit.c:853      INC16 RP0
.org 0x759E
    STXI16 [RP3+4],RP0 ; fat_commit.c:854      STXI16 [RP3+4],RP0
.org 0x75A1
    LDXI16 RP0,[RP3+4] ; fat_commit.c:856      LDXI16 RP0,[RP3+4]
.org 0x75A4
    LDI16 RP1,0x0020 ; fat_commit.c:857      LDI16 RP1,0x0020
.org 0x75A8
    CMP16 RP0,RP1 ; fat_commit.c:858      CMP16 RP0,RP1
.org 0x75AA
    BLO -52 ; fat_commit.c:859      BLO L_118
.org 0x75AC
    LDI16 RP0,0x0000 ; fat_commit.c:864      LDI16 RP0,0x0000
.org 0x75B0
    STXI16 [RP3+4],RP0 ; fat_commit.c:865      STXI16 [RP3+4],RP0
.org 0x75B3
    JR +50 ; fat_commit.c:866      JR L_126
.org 0x75B5
    LDI16 RP0,0x82D6 ; fat_commit.c:868      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x75B9
    PUSH16 RP0 ; fat_commit.c:869      PUSH16 RP0
.org 0x75BB
    LDXI16 RP0,[RP3+6] ; fat_commit.c:870      LDXI16 RP0,[RP3+6]
.org 0x75BE
    LDXI16 RP1,[RP3+4] ; fat_commit.c:871      LDXI16 RP1,[RP3+4]
.org 0x75C1
    ADD16 RP0,RP1 ; fat_commit.c:872      ADD16 RP0,RP1
.org 0x75C3
    MOV16 RP1,RP0 ; fat_commit.c:873      MOV16 RP1,RP0
.org 0x75C5
    POP16 RP0 ; fat_commit.c:874      POP16 RP0
.org 0x75C7
    ADD16 RP0,RP1 ; fat_commit.c:875      ADD16 RP0,RP1
.org 0x75C9
    PUSH16 RP0 ; fat_commit.c:876      PUSH16 RP0
.org 0x75CB
    LDXI16 RP0,[RP3+0] ; fat_commit.c:877      LDXI16 RP0,[RP3+0]
.org 0x75CE
    LDXI16 RP1,[RP3+4] ; fat_commit.c:878      LDXI16 RP1,[RP3+4]
.org 0x75D1
    ADD16 RP0,RP1 ; fat_commit.c:879      ADD16 RP0,RP1
.org 0x75D3
    LDX R0,[RP0] ; fat_commit.c:880      LDX R0,[RP0]
.org 0x75D5
    LDI R1,0x00 ; fat_commit.c:881      LDI R1,0
.org 0x75D8
    LDI R1,0x00 ; fat_commit.c:882      LDI R1,0
.org 0x75DB
    POP16 RP1 ; fat_commit.c:883      POP16 RP1
.org 0x75DD
    STX [RP1],R0 ; fat_commit.c:884      STX [RP1],R0
.org 0x75DF
    LDXI16 RP0,[RP3+4] ; fat_commit.c:886      LDXI16 RP0,[RP3+4]
.org 0x75E2
    INC16 RP0 ; fat_commit.c:887      INC16 RP0
.org 0x75E4
    STXI16 [RP3+4],RP0 ; fat_commit.c:888      STXI16 [RP3+4],RP0
.org 0x75E7
    LDXI16 RP0,[RP3+4] ; fat_commit.c:890      LDXI16 RP0,[RP3+4]
.org 0x75EA
    LDI16 RP1,0x000B ; fat_commit.c:891      LDI16 RP1,0x000B
.org 0x75EE
    CMP16 RP0,RP1 ; fat_commit.c:892      CMP16 RP0,RP1
.org 0x75F0
    BLO -61 ; fat_commit.c:893      BLO L_123
.org 0x75F2
    LDI16 RP0,0x82D6 ; fat_commit.c:898      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x75F6
    PUSH16 RP0 ; fat_commit.c:899      PUSH16 RP0
.org 0x75F8
    LDXI16 RP0,[RP3+6] ; fat_commit.c:900      LDXI16 RP0,[RP3+6]
.org 0x75FB
    LDI16 RP1,0x000B ; fat_commit.c:901      LDI16 RP1,0x000B
.org 0x75FF
    ADD16 RP0,RP1 ; fat_commit.c:902      ADD16 RP0,RP1
.org 0x7601
    MOV16 RP1,RP0 ; fat_commit.c:903      MOV16 RP1,RP0
.org 0x7603
    POP16 RP0 ; fat_commit.c:904      POP16 RP0
.org 0x7605
    ADD16 RP0,RP1 ; fat_commit.c:905      ADD16 RP0,RP1
.org 0x7607
    PUSH16 RP0 ; fat_commit.c:906      PUSH16 RP0
.org 0x7609
    LDI16 RP0,0x0020 ; fat_commit.c:907      LDI16 RP0,0x0020
.org 0x760D
    LDI R1,0x00 ; fat_commit.c:908      LDI R1,0
.org 0x7610
    POP16 RP1 ; fat_commit.c:909      POP16 RP1
.org 0x7612
    STX [RP1],R0 ; fat_commit.c:910      STX [RP1],R0
.org 0x7614
    LDXI16 RP0,[RP3+6] ; fat_commit.c:912      LDXI16 RP0,[RP3+6]
.org 0x7617
    LDI16 RP1,0x0010 ; fat_commit.c:913      LDI16 RP1,0x0010
.org 0x761B
    ADD16 RP0,RP1 ; fat_commit.c:914      ADD16 RP0,RP1
.org 0x761D
    PUSH16 RP0 ; fat_commit.c:915      PUSH16 RP0
.org 0x761F
    LDI16 RP0,0x5D91 ; fat_commit.c:916      LDI16 RP0,0x5D91
.org 0x7623
    PUSH16 RP0 ; fat_commit.c:917      PUSH16 RP0
.org 0x7625
    CALL 0x7836 ; fat_commit.c:918      CALL fn_put_20
.org 0x7628
    ADJSP +4 ; fat_commit.c:919      ADJSP +4
.org 0x762A
    LDXI16 RP0,[RP3+6] ; fat_commit.c:920      LDXI16 RP0,[RP3+6]
.org 0x762D
    LDI16 RP1,0x0012 ; fat_commit.c:921      LDI16 RP1,0x0012
.org 0x7631
    ADD16 RP0,RP1 ; fat_commit.c:922      ADD16 RP0,RP1
.org 0x7633
    PUSH16 RP0 ; fat_commit.c:923      PUSH16 RP0
.org 0x7635
    LDI16 RP0,0x5D91 ; fat_commit.c:924      LDI16 RP0,0x5D91
.org 0x7639
    PUSH16 RP0 ; fat_commit.c:925      PUSH16 RP0
.org 0x763B
    CALL 0x7836 ; fat_commit.c:926      CALL fn_put_20
.org 0x763E
    ADJSP +4 ; fat_commit.c:927      ADJSP +4
.org 0x7640
    LDXI16 RP0,[RP3+6] ; fat_commit.c:928      LDXI16 RP0,[RP3+6]
.org 0x7643
    LDI16 RP1,0x0018 ; fat_commit.c:929      LDI16 RP1,0x0018
.org 0x7647
    ADD16 RP0,RP1 ; fat_commit.c:930      ADD16 RP0,RP1
.org 0x7649
    PUSH16 RP0 ; fat_commit.c:931      PUSH16 RP0
.org 0x764B
    LDI16 RP0,0x5D91 ; fat_commit.c:932      LDI16 RP0,0x5D91
.org 0x764F
    PUSH16 RP0 ; fat_commit.c:933      PUSH16 RP0
.org 0x7651
    CALL 0x7836 ; fat_commit.c:934      CALL fn_put_20
.org 0x7654
    ADJSP +4 ; fat_commit.c:935      ADJSP +4
.org 0x7656
    LDXI16 RP0,[RP3+6] ; fat_commit.c:939      LDXI16 RP0,[RP3+6]
.org 0x7659
    LDI16 RP1,0x001A ; fat_commit.c:940      LDI16 RP1,0x001A
.org 0x765D
    ADD16 RP0,RP1 ; fat_commit.c:941      ADD16 RP0,RP1
.org 0x765F
    PUSH16 RP0 ; fat_commit.c:942      PUSH16 RP0
.org 0x7661
    LDI16 RP0,0x84EF ; fat_commit.c:943      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x7665
    LDX16 RP0,[RP0] ; fat_commit.c:944      LDX16 RP0,[RP0]
.org 0x7667
    PUSH16 RP0 ; fat_commit.c:945      PUSH16 RP0
.org 0x7669
    CALL 0x7836 ; fat_commit.c:946      CALL fn_put_20
.org 0x766C
    ADJSP +4 ; fat_commit.c:947      ADJSP +4
.org 0x766E
    LDXI16 RP0,[RP3+6] ; fat_commit.c:948      LDXI16 RP0,[RP3+6]
.org 0x7671
    LDI16 RP1,0x001C ; fat_commit.c:949      LDI16 RP1,0x001C
.org 0x7675
    ADD16 RP0,RP1 ; fat_commit.c:950      ADD16 RP0,RP1
.org 0x7677
    PUSH16 RP0 ; fat_commit.c:951      PUSH16 RP0
.org 0x7679
    LDI16 RP0,0x10F0 ; fat_commit.c:952      LDI16 RP0,0x10F0
.org 0x767D
    PUSH16 RP0 ; fat_commit.c:953      PUSH16 RP0
.org 0x767F
    CALL 0x7836 ; fat_commit.c:954      CALL fn_put_20
.org 0x7682
    ADJSP +4 ; fat_commit.c:955      ADJSP +4
.org 0x7684
    LDI16 RP0,0x0462 ; fat_commit.c:957      LDI16 RP0,0x0462
.org 0x7688
    PUSH16 RP0 ; fat_commit.c:958      PUSH16 RP0
.org 0x768A
    LDI16 RP0,0x0000 ; fat_commit.c:959      LDI16 RP0,0x0000
.org 0x768E
    PUSH16 RP0 ; fat_commit.c:960      PUSH16 RP0
.org 0x7690
    LDI16 RP0,0x82D6 ; fat_commit.c:961      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7694
    PUSH16 RP0 ; fat_commit.c:962      PUSH16 RP0
.org 0x7696
    CALL 0x51A2 ; fat_commit.c:963      CALL c_66735F73645F7772697465
.org 0x7699
    ADJSP +6 ; fat_commit.c:964      ADJSP +6
.org 0x769B
    STXI16 [RP3+2],RP0 ; fat_commit.c:965      STXI16 [RP3+2],RP0
.org 0x769E
    LDXI16 RP0,[RP3+2] ; fat_commit.c:966      LDXI16 RP0,[RP3+2]
.org 0x76A1
    OR R0,R1 ; fat_commit.c:967      OR R0,R1
.org 0x76A3
    BEQ +6 ; fat_commit.c:968      BEQ L_127
.org 0x76A5
    LDXI16 RP0,[RP3+2] ; fat_commit.c:970      LDXI16 RP0,[RP3+2]
.org 0x76A8
    JMP 0x77D8 ; fat_commit.c:971      JMP L_1
.org 0x76AB
    LDI16 RP0,0x0006 ; fat_commit.c:974      LDI16 RP0,0x0006
.org 0x76AF
    ST16 [0x8530],RP0 ; fat_commit.c:975      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x76B3
    LDXI16 RP0,[RP3+0] ; fat_commit.c:977      LDXI16 RP0,[RP3+0]
.org 0x76B6
    PUSH16 RP0 ; fat_commit.c:978      PUSH16 RP0
.org 0x76B8
    CALL 0x521C ; fat_commit.c:979      CALL c_66735F6C6F6F6B7570
.org 0x76BB
    ADJSP +2 ; fat_commit.c:980      ADJSP +2
.org 0x76BD
    STXI16 [RP3+2],RP0 ; fat_commit.c:981      STXI16 [RP3+2],RP0
.org 0x76C0
    LDXI16 RP0,[RP3+2] ; fat_commit.c:982      LDXI16 RP0,[RP3+2]
.org 0x76C3
    OR R0,R1 ; fat_commit.c:983      OR R0,R1
.org 0x76C5
    BEQ +6 ; fat_commit.c:984      BEQ L_129
.org 0x76C7
    LDXI16 RP0,[RP3+2] ; fat_commit.c:986      LDXI16 RP0,[RP3+2]
.org 0x76CA
    JMP 0x77D8 ; fat_commit.c:987      JMP L_1
.org 0x76CD
    LD16 RP0,[0x84DE] ; fat_commit.c:990      LD16 RP0,[c_66735F666F756E645F636C7573746572]
.org 0x76D1
    PUSH16 RP0 ; fat_commit.c:991      PUSH16 RP0
.org 0x76D3
    LDI16 RP0,0x84EF ; fat_commit.c:992      LDI16 RP0,c_66735F706C616E5F636C757374657273
.org 0x76D7
    LDX16 RP0,[RP0] ; fat_commit.c:993      LDX16 RP0,[RP0]
.org 0x76D9
    MOV16 RP1,RP0 ; fat_commit.c:994      MOV16 RP1,RP0
.org 0x76DB
    POP16 RP0 ; fat_commit.c:995      POP16 RP0
.org 0x76DD
    CMP16 RP0,RP1 ; fat_commit.c:996      CMP16 RP0,RP1
.org 0x76DF
    BNE +32 ; fat_commit.c:997      BNE L_135
.org 0x76E1
    LD16 RP0,[0x84E0] ; fat_commit.c:999      LD16 RP0,[c_66735F666F756E645F73697A655F6C6F]
.org 0x76E5
    LDI16 RP1,0x10F0 ; fat_commit.c:1000      LDI16 RP1,0x10F0
.org 0x76E9
    CMP16 RP0,RP1 ; fat_commit.c:1001      CMP16 RP0,RP1
.org 0x76EB
    LDI16 RP0,0x0001 ; fat_commit.c:1002      LDI16 RP0,1
.org 0x76EF
    BNE +4 ; fat_commit.c:1003      BNE +4
.org 0x76F1
    LDI16 RP0,0x0000 ; fat_commit.c:1004      LDI16 RP0,0
.org 0x76F5
    OR R0,R1 ; fat_commit.c:1005      OR R0,R1
.org 0x76F7
    LDI16 RP0,0x0000 ; fat_commit.c:1006      LDI16 RP0,0
.org 0x76FB
    BEQ +2 ; fat_commit.c:1007      BEQ +2
.org 0x76FD
    INC16 RP0 ; fat_commit.c:1008      INC16 RP0
.org 0x76FF
    JR +4 ; fat_commit.c:1009      JR L_136
.org 0x7701
    LDI16 RP0,0x0001 ; fat_commit.c:1011      LDI16 RP0,1
.org 0x7705
    OR R0,R1 ; fat_commit.c:1013      OR R0,R1
.org 0x7707
    BNE +16 ; fat_commit.c:1014      BNE L_133
.org 0x7709
    LD16 RP0,[0x84E2] ; fat_commit.c:1016      LD16 RP0,[c_66735F666F756E645F73697A655F6869]
.org 0x770D
    OR R0,R1 ; fat_commit.c:1017      OR R0,R1
.org 0x770F
    LDI16 RP0,0x0000 ; fat_commit.c:1018      LDI16 RP0,0
.org 0x7713
    BEQ +2 ; fat_commit.c:1019      BEQ +2
.org 0x7715
    INC16 RP0 ; fat_commit.c:1020      INC16 RP0
.org 0x7717
    JR +4 ; fat_commit.c:1021      JR L_134
.org 0x7719
    LDI16 RP0,0x0001 ; fat_commit.c:1023      LDI16 RP0,1
.org 0x771D
    OR R0,R1 ; fat_commit.c:1025      OR R0,R1
.org 0x771F
    BEQ +7 ; fat_commit.c:1026      BEQ L_131
.org 0x7721
    LDI16 RP0,0x7703 ; fat_commit.c:1028      LDI16 RP0,0x7703
.org 0x7725
    JMP 0x77D8 ; fat_commit.c:1029      JMP L_1
.org 0x7728
    LDI16 RP0,0x0007 ; fat_commit.c:1032      LDI16 RP0,0x0007
.org 0x772C
    ST16 [0x8530],RP0 ; fat_commit.c:1033      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x7730
    LD R0,[0x8505] ; fat_commit.c:1035      LD R0,[c_66735F7265706C616365]
.org 0x7734
    LDI R1,0x00 ; fat_commit.c:1036      LDI R1,0
.org 0x7737
    OR R0,R1 ; fat_commit.c:1037      OR R0,R1
.org 0x7739
    BNE +3 ; fat_commit.c:1038      BNE +3
.org 0x773B
    JMP 0x77C6 ; fat_commit.c:1039      JMP L_137
.org 0x773E
    LDI16 RP0,0x0000 ; fat_commit.c:1041      LDI16 RP0,0x0000
.org 0x7742
    STXI16 [RP3+4],RP0 ; fat_commit.c:1042      STXI16 [RP3+4],RP0
.org 0x7745
    JR +113 ; fat_commit.c:1043      JR L_144
.org 0x7747
    LDI16 RP0,0xFFFF ; fat_commit.c:1046      LDI16 RP0,0xFFFF
.org 0x774B
    STXI16 [RP3+6],RP0 ; fat_commit.c:1047      STXI16 [RP3+6],RP0
.org 0x774E
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1048      LDXI16 RP0,[RP3+4]
.org 0x7751
    LDI16 RP1,0x0008 ; fat_commit.c:1049      LDI16 RP1,0x0008
.org 0x7755
    CMP16 RP0,RP1 ; fat_commit.c:1050      CMP16 RP0,RP1
.org 0x7757
    BHS +24 ; fat_commit.c:1051      BHS L_146
.org 0x7759
    LDI16 RP0,0x8506 ; fat_commit.c:1053      LDI16 RP0,c_66735F6F6C645F636C757374657273
.org 0x775D
    PUSH16 RP0 ; fat_commit.c:1054      PUSH16 RP0
.org 0x775F
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1055      LDXI16 RP0,[RP3+4]
.org 0x7762
    INC16 RP0 ; fat_commit.c:1056      INC16 RP0
.org 0x7764
    MOV16 RP1,RP0 ; fat_commit.c:1057      MOV16 RP1,RP0
.org 0x7766
    POP16 RP0 ; fat_commit.c:1058      POP16 RP0
.org 0x7768
    ADD16 RP1,RP1 ; fat_commit.c:1059      ADD16 RP1,RP1
.org 0x776A
    ADD16 RP0,RP1 ; fat_commit.c:1060      ADD16 RP0,RP1
.org 0x776C
    LDX16 RP0,[RP0] ; fat_commit.c:1061      LDX16 RP0,[RP0]
.org 0x776E
    STXI16 [RP3+6],RP0 ; fat_commit.c:1062      STXI16 [RP3+6],RP0
.org 0x7771
    LDI16 RP0,0x8506 ; fat_commit.c:1065      LDI16 RP0,c_66735F6F6C645F636C757374657273
.org 0x7775
    LDXI16 RP1,[RP3+4] ; fat_commit.c:1066      LDXI16 RP1,[RP3+4]
.org 0x7778
    ADD16 RP1,RP1 ; fat_commit.c:1067      ADD16 RP1,RP1
.org 0x777A
    ADD16 RP0,RP1 ; fat_commit.c:1068      ADD16 RP0,RP1
.org 0x777C
    LDX16 RP0,[RP0] ; fat_commit.c:1069      LDX16 RP0,[RP0]
.org 0x777E
    PUSH16 RP0 ; fat_commit.c:1070      PUSH16 RP0
.org 0x7780
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1071      LDXI16 RP0,[RP3+6]
.org 0x7783
    PUSH16 RP0 ; fat_commit.c:1072      PUSH16 RP0
.org 0x7785
    LDI16 RP0,0x0000 ; fat_commit.c:1073      LDI16 RP0,0x0000
.org 0x7789
    PUSH16 RP0 ; fat_commit.c:1074      PUSH16 RP0
.org 0x778B
    LDI16 RP0,0x0001 ; fat_commit.c:1075      LDI16 RP0,0x0001
.org 0x778F
    PUSH16 RP0 ; fat_commit.c:1076      PUSH16 RP0
.org 0x7791
    CALL 0x7AC0 ; fat_commit.c:1077      CALL fn_entry_22
.org 0x7794
    ADJSP +8 ; fat_commit.c:1078      ADJSP +8
.org 0x7796
    STXI16 [RP3+2],RP0 ; fat_commit.c:1079      STXI16 [RP3+2],RP0
.org 0x7799
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1080      LDXI16 RP0,[RP3+2]
.org 0x779C
    OR R0,R1 ; fat_commit.c:1081      OR R0,R1
.org 0x779E
    BEQ +6 ; fat_commit.c:1082      BEQ L_148
.org 0x77A0
    LDI16 RP0,0x7704 ; fat_commit.c:1084      LDI16 RP0,0x7704
.org 0x77A4
    JR +50 ; fat_commit.c:1085      JR L_1
.org 0x77A6
    LD16 RP0,[0x852E] ; fat_commit.c:1088      LD16 RP0,[c_66735F6661745F72656C6561736564]
.org 0x77AA
    INC16 RP0 ; fat_commit.c:1089      INC16 RP0
.org 0x77AC
    ST16 [0x852E],RP0 ; fat_commit.c:1090      ST16 [c_66735F6661745F72656C6561736564+0],RP0
.org 0x77B0
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1094      LDXI16 RP0,[RP3+4]
.org 0x77B3
    INC16 RP0 ; fat_commit.c:1095      INC16 RP0
.org 0x77B5
    STXI16 [RP3+4],RP0 ; fat_commit.c:1096      STXI16 [RP3+4],RP0
.org 0x77B8
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1098      LDXI16 RP0,[RP3+4]
.org 0x77BB
    LDI16 RP1,0x0009 ; fat_commit.c:1099      LDI16 RP1,0x0009
.org 0x77BF
    CMP16 RP0,RP1 ; fat_commit.c:1100      CMP16 RP0,RP1
.org 0x77C1
    BHS +3 ; fat_commit.c:1101      BHS +3
.org 0x77C3
    JMP 0x7747 ; fat_commit.c:1102      JMP L_141
.org 0x77C6
    LDI16 RP0,0x0008 ; fat_commit.c:1108      LDI16 RP0,0x0008
.org 0x77CA
    ST16 [0x8530],RP0 ; fat_commit.c:1109      ST16 [c_66735F6661745F7068617365+0],RP0
.org 0x77CE
    LDI16 RP0,0x0000 ; fat_commit.c:1111      LDI16 RP0,0x0000
.org 0x77D2
    JR +4 ; fat_commit.c:1112      JR L_1
.org 0x77D4
    LDI16 RP0,0x0000 ; fat_commit.c:1114      LDI16 RP0,0
.org 0x77D8
    LDI16 RP1,0x000E ; fat_commit.c:1116      LDI16 RP1,14
.org 0x77DC
    ADD16 RP3,RP1 ; fat_commit.c:1117      ADD16 RP3,RP1
.org 0x77DE
    RET ; fat_commit.c:1118      RET
.org 0x77DF
    LDI16 RP1,0x000A ; fat_commit.c:1122      LDI16 RP1,10
.org 0x77E3
    SUB16 RP3,RP1 ; fat_commit.c:1123      SUB16 RP3,RP1
.org 0x77E5
    LDI16 RP1,0xA000 ; fat_commit.c:1124      LDI16 RP1,0xA000
.org 0x77E9
    CMP16 RP3,RP1 ; fat_commit.c:1125      CMP16 RP3,RP1
.org 0x77EB
    BHS +3 ; fat_commit.c:1126      BHS +3
.org 0x77ED
    JMP 0x7F14 ; fat_commit.c:1127      JMP __frame_fault
.org 0x77F0
    LDS16 RP0,[SP+2] ; fat_commit.c:1128      LDS16 RP0,[SP+2]
.org 0x77F3
    STXI16 [RP3+0],RP0 ; fat_commit.c:1129      STXI16 [RP3+0],RP0
.org 0x77F6
    LDI16 RP0,0x82D6 ; fat_commit.c:1131      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x77FA
    LDXI16 RP1,[RP3+0] ; fat_commit.c:1132      LDXI16 RP1,[RP3+0]
.org 0x77FD
    ADD16 RP0,RP1 ; fat_commit.c:1133      ADD16 RP0,RP1
.org 0x77FF
    LDX R0,[RP0] ; fat_commit.c:1134      LDX R0,[RP0]
.org 0x7801
    LDI R1,0x00 ; fat_commit.c:1135      LDI R1,0
.org 0x7804
    PUSH16 RP0 ; fat_commit.c:1136      PUSH16 RP0
.org 0x7806
    LDI16 RP0,0x82D6 ; fat_commit.c:1137      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x780A
    PUSH16 RP0 ; fat_commit.c:1138      PUSH16 RP0
.org 0x780C
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1139      LDXI16 RP0,[RP3+0]
.org 0x780F
    INC16 RP0 ; fat_commit.c:1140      INC16 RP0
.org 0x7811
    MOV16 RP1,RP0 ; fat_commit.c:1141      MOV16 RP1,RP0
.org 0x7813
    POP16 RP0 ; fat_commit.c:1142      POP16 RP0
.org 0x7815
    ADD16 RP0,RP1 ; fat_commit.c:1143      ADD16 RP0,RP1
.org 0x7817
    LDX R0,[RP0] ; fat_commit.c:1144      LDX R0,[RP0]
.org 0x7819
    LDI R1,0x00 ; fat_commit.c:1145      LDI R1,0
.org 0x781C
    MOV R1,R0 ; fat_commit.c:1146      MOV R1,R0
.org 0x781E
    LDI R0,0x00 ; fat_commit.c:1147      LDI R0,0
.org 0x7821
    MOV16 RP1,RP0 ; fat_commit.c:1148      MOV16 RP1,RP0
.org 0x7823
    POP16 RP0 ; fat_commit.c:1149      POP16 RP0
.org 0x7825
    OR R0,R2 ; fat_commit.c:1150      OR R0,R2
.org 0x7827
    OR R1,R3 ; fat_commit.c:1151      OR R1,R3
.org 0x7829
    JR +4 ; fat_commit.c:1152      JR L_150
.org 0x782B
    LDI16 RP0,0x0000 ; fat_commit.c:1154      LDI16 RP0,0
.org 0x782F
    LDI16 RP1,0x000A ; fat_commit.c:1156      LDI16 RP1,10
.org 0x7833
    ADD16 RP3,RP1 ; fat_commit.c:1157      ADD16 RP3,RP1
.org 0x7835
    RET ; fat_commit.c:1158      RET
.org 0x7836
    LDI16 RP1,0x0008 ; fat_commit.c:1162      LDI16 RP1,8
.org 0x783A
    SUB16 RP3,RP1 ; fat_commit.c:1163      SUB16 RP3,RP1
.org 0x783C
    LDI16 RP1,0xA000 ; fat_commit.c:1164      LDI16 RP1,0xA000
.org 0x7840
    CMP16 RP3,RP1 ; fat_commit.c:1165      CMP16 RP3,RP1
.org 0x7842
    BHS +3 ; fat_commit.c:1166      BHS +3
.org 0x7844
    JMP 0x7F14 ; fat_commit.c:1167      JMP __frame_fault
.org 0x7847
    LDS16 RP0,[SP+4] ; fat_commit.c:1168      LDS16 RP0,[SP+4]
.org 0x784A
    STXI16 [RP3+0],RP0 ; fat_commit.c:1169      STXI16 [RP3+0],RP0
.org 0x784D
    LDS16 RP0,[SP+2] ; fat_commit.c:1170      LDS16 RP0,[SP+2]
.org 0x7850
    STXI16 [RP3+2],RP0 ; fat_commit.c:1171      STXI16 [RP3+2],RP0
.org 0x7853
    LDI16 RP0,0x82D6 ; fat_commit.c:1173      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7857
    LDXI16 RP1,[RP3+0] ; fat_commit.c:1174      LDXI16 RP1,[RP3+0]
.org 0x785A
    ADD16 RP0,RP1 ; fat_commit.c:1175      ADD16 RP0,RP1
.org 0x785C
    PUSH16 RP0 ; fat_commit.c:1176      PUSH16 RP0
.org 0x785E
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1177      LDXI16 RP0,[RP3+2]
.org 0x7861
    LDI R1,0x00 ; fat_commit.c:1178      LDI R1,0
.org 0x7864
    LDI R1,0x00 ; fat_commit.c:1179      LDI R1,0
.org 0x7867
    POP16 RP1 ; fat_commit.c:1180      POP16 RP1
.org 0x7869
    STX [RP1],R0 ; fat_commit.c:1181      STX [RP1],R0
.org 0x786B
    LDI16 RP0,0x82D6 ; fat_commit.c:1182      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x786F
    PUSH16 RP0 ; fat_commit.c:1183      PUSH16 RP0
.org 0x7871
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1184      LDXI16 RP0,[RP3+0]
.org 0x7874
    INC16 RP0 ; fat_commit.c:1185      INC16 RP0
.org 0x7876
    MOV16 RP1,RP0 ; fat_commit.c:1186      MOV16 RP1,RP0
.org 0x7878
    POP16 RP0 ; fat_commit.c:1187      POP16 RP0
.org 0x787A
    ADD16 RP0,RP1 ; fat_commit.c:1188      ADD16 RP0,RP1
.org 0x787C
    PUSH16 RP0 ; fat_commit.c:1189      PUSH16 RP0
.org 0x787E
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1190      LDXI16 RP0,[RP3+2]
.org 0x7881
    MOV R0,R1 ; fat_commit.c:1191      MOV R0,R1
.org 0x7883
    LDI R1,0x00 ; fat_commit.c:1192      LDI R1,0
.org 0x7886
    LDI R1,0x00 ; fat_commit.c:1193      LDI R1,0
.org 0x7889
    LDI R1,0x00 ; fat_commit.c:1194      LDI R1,0
.org 0x788C
    POP16 RP1 ; fat_commit.c:1195      POP16 RP1
.org 0x788E
    STX [RP1],R0 ; fat_commit.c:1196      STX [RP1],R0
.org 0x7890
    LDI16 RP0,0x0000 ; fat_commit.c:1198      LDI16 RP0,0
.org 0x7894
    LDI16 RP1,0x0008 ; fat_commit.c:1200      LDI16 RP1,8
.org 0x7898
    ADD16 RP3,RP1 ; fat_commit.c:1201      ADD16 RP3,RP1
.org 0x789A
    RET ; fat_commit.c:1202      RET
.org 0x789B
    LDI16 RP1,0x000C ; fat_commit.c:1206      LDI16 RP1,12
.org 0x789F
    SUB16 RP3,RP1 ; fat_commit.c:1207      SUB16 RP3,RP1
.org 0x78A1
    LDI16 RP1,0xA000 ; fat_commit.c:1208      LDI16 RP1,0xA000
.org 0x78A5
    CMP16 RP3,RP1 ; fat_commit.c:1209      CMP16 RP3,RP1
.org 0x78A7
    BHS +3 ; fat_commit.c:1210      BHS +3
.org 0x78A9
    JMP 0x7F14 ; fat_commit.c:1211      JMP __frame_fault
.org 0x78AC
    LDS16 RP0,[SP+4] ; fat_commit.c:1212      LDS16 RP0,[SP+4]
.org 0x78AF
    STXI16 [RP3+0],RP0 ; fat_commit.c:1213      STXI16 [RP3+0],RP0
.org 0x78B2
    LDS16 RP0,[SP+2] ; fat_commit.c:1214      LDS16 RP0,[SP+2]
.org 0x78B5
    STXI16 [RP3+2],RP0 ; fat_commit.c:1215      STXI16 [RP3+2],RP0
.org 0x78B8
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1220      LDXI16 RP0,[RP3+0]
.org 0x78BB
    PUSH16 RP0 ; fat_commit.c:1221      PUSH16 RP0
.org 0x78BD
    LDI16 RP0,0x0000 ; fat_commit.c:1222      LDI16 RP0,0x0000
.org 0x78C1
    PUSH16 RP0 ; fat_commit.c:1223      PUSH16 RP0
.org 0x78C3
    LDI16 RP0,0x82D6 ; fat_commit.c:1224      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x78C7
    PUSH16 RP0 ; fat_commit.c:1225      PUSH16 RP0
.org 0x78C9
    CALL 0x4ECE ; fat_commit.c:1226      CALL c_66735F73645F72656164
.org 0x78CC
    ADJSP +6 ; fat_commit.c:1227      ADJSP +6
.org 0x78CE
    STXI16 [RP3+4],RP0 ; fat_commit.c:1228      STXI16 [RP3+4],RP0
.org 0x78D1
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1229      LDXI16 RP0,[RP3+4]
.org 0x78D4
    OR R0,R1 ; fat_commit.c:1230      OR R0,R1
.org 0x78D6
    BEQ +6 ; fat_commit.c:1231      BEQ L_161
.org 0x78D8
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1233      LDXI16 RP0,[RP3+4]
.org 0x78DB
    JMP 0x7AB9 ; fat_commit.c:1234      JMP L_156
.org 0x78DE
    LDI16 RP0,0x0000 ; fat_commit.c:1237      LDI16 RP0,0x0000
.org 0x78E2
    PUSH16 RP0 ; fat_commit.c:1238      PUSH16 RP0
.org 0x78E4
    CALL 0x77DF ; fat_commit.c:1239      CALL fn_word_19
.org 0x78E7
    ADJSP +2 ; fat_commit.c:1240      ADJSP +2
.org 0x78E9
    LDI16 RP1,0x5252 ; fat_commit.c:1241      LDI16 RP1,0x5252
.org 0x78ED
    CMP16 RP0,RP1 ; fat_commit.c:1242      CMP16 RP0,RP1
.org 0x78EF
    BNE +39 ; fat_commit.c:1243      BNE L_173
.org 0x78F1
    LDI16 RP0,0x0002 ; fat_commit.c:1245      LDI16 RP0,0x0002
.org 0x78F5
    PUSH16 RP0 ; fat_commit.c:1246      PUSH16 RP0
.org 0x78F7
    CALL 0x77DF ; fat_commit.c:1247      CALL fn_word_19
.org 0x78FA
    ADJSP +2 ; fat_commit.c:1248      ADJSP +2
.org 0x78FC
    LDI16 RP1,0x4161 ; fat_commit.c:1249      LDI16 RP1,0x4161
.org 0x7900
    CMP16 RP0,RP1 ; fat_commit.c:1250      CMP16 RP0,RP1
.org 0x7902
    LDI16 RP0,0x0001 ; fat_commit.c:1251      LDI16 RP0,1
.org 0x7906
    BNE +4 ; fat_commit.c:1252      BNE +4
.org 0x7908
    LDI16 RP0,0x0000 ; fat_commit.c:1253      LDI16 RP0,0
.org 0x790C
    OR R0,R1 ; fat_commit.c:1254      OR R0,R1
.org 0x790E
    LDI16 RP0,0x0000 ; fat_commit.c:1255      LDI16 RP0,0
.org 0x7912
    BEQ +2 ; fat_commit.c:1256      BEQ +2
.org 0x7914
    INC16 RP0 ; fat_commit.c:1257      INC16 RP0
.org 0x7916
    JR +4 ; fat_commit.c:1258      JR L_174
.org 0x7918
    LDI16 RP0,0x0001 ; fat_commit.c:1260      LDI16 RP0,1
.org 0x791C
    OR R0,R1 ; fat_commit.c:1262      OR R0,R1
.org 0x791E
    BNE +39 ; fat_commit.c:1263      BNE L_171
.org 0x7920
    LDI16 RP0,0x01E4 ; fat_commit.c:1265      LDI16 RP0,0x01E4
.org 0x7924
    PUSH16 RP0 ; fat_commit.c:1266      PUSH16 RP0
.org 0x7926
    CALL 0x77DF ; fat_commit.c:1267      CALL fn_word_19
.org 0x7929
    ADJSP +2 ; fat_commit.c:1268      ADJSP +2
.org 0x792B
    LDI16 RP1,0x7272 ; fat_commit.c:1269      LDI16 RP1,0x7272
.org 0x792F
    CMP16 RP0,RP1 ; fat_commit.c:1270      CMP16 RP0,RP1
.org 0x7931
    LDI16 RP0,0x0001 ; fat_commit.c:1271      LDI16 RP0,1
.org 0x7935
    BNE +4 ; fat_commit.c:1272      BNE +4
.org 0x7937
    LDI16 RP0,0x0000 ; fat_commit.c:1273      LDI16 RP0,0
.org 0x793B
    OR R0,R1 ; fat_commit.c:1274      OR R0,R1
.org 0x793D
    LDI16 RP0,0x0000 ; fat_commit.c:1275      LDI16 RP0,0
.org 0x7941
    BEQ +2 ; fat_commit.c:1276      BEQ +2
.org 0x7943
    INC16 RP0 ; fat_commit.c:1277      INC16 RP0
.org 0x7945
    JR +4 ; fat_commit.c:1278      JR L_172
.org 0x7947
    LDI16 RP0,0x0001 ; fat_commit.c:1280      LDI16 RP0,1
.org 0x794B
    OR R0,R1 ; fat_commit.c:1282      OR R0,R1
.org 0x794D
    BNE +39 ; fat_commit.c:1283      BNE L_169
.org 0x794F
    LDI16 RP0,0x01E6 ; fat_commit.c:1285      LDI16 RP0,0x01E6
.org 0x7953
    PUSH16 RP0 ; fat_commit.c:1286      PUSH16 RP0
.org 0x7955
    CALL 0x77DF ; fat_commit.c:1287      CALL fn_word_19
.org 0x7958
    ADJSP +2 ; fat_commit.c:1288      ADJSP +2
.org 0x795A
    LDI16 RP1,0x6141 ; fat_commit.c:1289      LDI16 RP1,0x6141
.org 0x795E
    CMP16 RP0,RP1 ; fat_commit.c:1290      CMP16 RP0,RP1
.org 0x7960
    LDI16 RP0,0x0001 ; fat_commit.c:1291      LDI16 RP0,1
.org 0x7964
    BNE +4 ; fat_commit.c:1292      BNE +4
.org 0x7966
    LDI16 RP0,0x0000 ; fat_commit.c:1293      LDI16 RP0,0
.org 0x796A
    OR R0,R1 ; fat_commit.c:1294      OR R0,R1
.org 0x796C
    LDI16 RP0,0x0000 ; fat_commit.c:1295      LDI16 RP0,0
.org 0x7970
    BEQ +2 ; fat_commit.c:1296      BEQ +2
.org 0x7972
    INC16 RP0 ; fat_commit.c:1297      INC16 RP0
.org 0x7974
    JR +4 ; fat_commit.c:1298      JR L_170
.org 0x7976
    LDI16 RP0,0x0001 ; fat_commit.c:1300      LDI16 RP0,1
.org 0x797A
    OR R0,R1 ; fat_commit.c:1302      OR R0,R1
.org 0x797C
    BNE +39 ; fat_commit.c:1303      BNE L_167
.org 0x797E
    LDI16 RP0,0x01FC ; fat_commit.c:1305      LDI16 RP0,0x01FC
.org 0x7982
    PUSH16 RP0 ; fat_commit.c:1306      PUSH16 RP0
.org 0x7984
    CALL 0x77DF ; fat_commit.c:1307      CALL fn_word_19
.org 0x7987
    ADJSP +2 ; fat_commit.c:1308      ADJSP +2
.org 0x7989
    LDI16 RP1,0x0000 ; fat_commit.c:1309      LDI16 RP1,0x0000
.org 0x798D
    CMP16 RP0,RP1 ; fat_commit.c:1310      CMP16 RP0,RP1
.org 0x798F
    LDI16 RP0,0x0001 ; fat_commit.c:1311      LDI16 RP0,1
.org 0x7993
    BNE +4 ; fat_commit.c:1312      BNE +4
.org 0x7995
    LDI16 RP0,0x0000 ; fat_commit.c:1313      LDI16 RP0,0
.org 0x7999
    OR R0,R1 ; fat_commit.c:1314      OR R0,R1
.org 0x799B
    LDI16 RP0,0x0000 ; fat_commit.c:1315      LDI16 RP0,0
.org 0x799F
    BEQ +2 ; fat_commit.c:1316      BEQ +2
.org 0x79A1
    INC16 RP0 ; fat_commit.c:1317      INC16 RP0
.org 0x79A3
    JR +4 ; fat_commit.c:1318      JR L_168
.org 0x79A5
    LDI16 RP0,0x0001 ; fat_commit.c:1320      LDI16 RP0,1
.org 0x79A9
    OR R0,R1 ; fat_commit.c:1322      OR R0,R1
.org 0x79AB
    BNE +39 ; fat_commit.c:1323      BNE L_165
.org 0x79AD
    LDI16 RP0,0x01FE ; fat_commit.c:1325      LDI16 RP0,0x01FE
.org 0x79B1
    PUSH16 RP0 ; fat_commit.c:1326      PUSH16 RP0
.org 0x79B3
    CALL 0x77DF ; fat_commit.c:1327      CALL fn_word_19
.org 0x79B6
    ADJSP +2 ; fat_commit.c:1328      ADJSP +2
.org 0x79B8
    LDI16 RP1,0xAA55 ; fat_commit.c:1329      LDI16 RP1,0xAA55
.org 0x79BC
    CMP16 RP0,RP1 ; fat_commit.c:1330      CMP16 RP0,RP1
.org 0x79BE
    LDI16 RP0,0x0001 ; fat_commit.c:1331      LDI16 RP0,1
.org 0x79C2
    BNE +4 ; fat_commit.c:1332      BNE +4
.org 0x79C4
    LDI16 RP0,0x0000 ; fat_commit.c:1333      LDI16 RP0,0
.org 0x79C8
    OR R0,R1 ; fat_commit.c:1334      OR R0,R1
.org 0x79CA
    LDI16 RP0,0x0000 ; fat_commit.c:1335      LDI16 RP0,0
.org 0x79CE
    BEQ +2 ; fat_commit.c:1336      BEQ +2
.org 0x79D0
    INC16 RP0 ; fat_commit.c:1337      INC16 RP0
.org 0x79D2
    JR +4 ; fat_commit.c:1338      JR L_166
.org 0x79D4
    LDI16 RP0,0x0001 ; fat_commit.c:1340      LDI16 RP0,1
.org 0x79D8
    OR R0,R1 ; fat_commit.c:1342      OR R0,R1
.org 0x79DA
    BEQ +7 ; fat_commit.c:1343      BEQ L_163
.org 0x79DC
    LDI16 RP0,0x7601 ; fat_commit.c:1345      LDI16 RP0,0x7601
.org 0x79E0
    JMP 0x7AB9 ; fat_commit.c:1346      JMP L_156
.org 0x79E3
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1349      LDXI16 RP0,[RP3+2]
.org 0x79E6
    OR R0,R1 ; fat_commit.c:1350      OR R0,R1
.org 0x79E8
    LDI16 RP0,0x0000 ; fat_commit.c:1351      LDI16 RP0,0
.org 0x79EC
    BNE +2 ; fat_commit.c:1352      BNE +2
.org 0x79EE
    INC16 RP0 ; fat_commit.c:1353      INC16 RP0
.org 0x79F0
    OR R0,R1 ; fat_commit.c:1354      OR R0,R1
.org 0x79F2
    BEQ +7 ; fat_commit.c:1355      BEQ L_175
.org 0x79F4
    LDI16 RP0,0x0000 ; fat_commit.c:1357      LDI16 RP0,0x0000
.org 0x79F8
    JMP 0x7AB9 ; fat_commit.c:1358      JMP L_156
.org 0x79FB
    LDI16 RP0,0x01E8 ; fat_commit.c:1361      LDI16 RP0,0x01E8
.org 0x79FF
    STXI16 [RP3+6],RP0 ; fat_commit.c:1362      STXI16 [RP3+6],RP0
.org 0x7A02
    JR +30 ; fat_commit.c:1363      JR L_181
.org 0x7A04
    LDI16 RP0,0x82D6 ; fat_commit.c:1365      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7A08
    LDXI16 RP1,[RP3+6] ; fat_commit.c:1366      LDXI16 RP1,[RP3+6]
.org 0x7A0B
    ADD16 RP0,RP1 ; fat_commit.c:1367      ADD16 RP0,RP1
.org 0x7A0D
    PUSH16 RP0 ; fat_commit.c:1368      PUSH16 RP0
.org 0x7A0F
    LDI16 RP0,0x00FF ; fat_commit.c:1369      LDI16 RP0,0x00FF
.org 0x7A13
    LDI R1,0x00 ; fat_commit.c:1370      LDI R1,0
.org 0x7A16
    POP16 RP1 ; fat_commit.c:1371      POP16 RP1
.org 0x7A18
    STX [RP1],R0 ; fat_commit.c:1372      STX [RP1],R0
.org 0x7A1A
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1374      LDXI16 RP0,[RP3+6]
.org 0x7A1D
    INC16 RP0 ; fat_commit.c:1375      INC16 RP0
.org 0x7A1F
    STXI16 [RP3+6],RP0 ; fat_commit.c:1376      STXI16 [RP3+6],RP0
.org 0x7A22
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1378      LDXI16 RP0,[RP3+6]
.org 0x7A25
    LDI16 RP1,0x01F0 ; fat_commit.c:1379      LDI16 RP1,0x01F0
.org 0x7A29
    CMP16 RP0,RP1 ; fat_commit.c:1380      CMP16 RP0,RP1
.org 0x7A2B
    BLO -41 ; fat_commit.c:1381      BLO L_178
.org 0x7A2D
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1386      LDXI16 RP0,[RP3+0]
.org 0x7A30
    PUSH16 RP0 ; fat_commit.c:1387      PUSH16 RP0
.org 0x7A32
    LDI16 RP0,0x0000 ; fat_commit.c:1388      LDI16 RP0,0x0000
.org 0x7A36
    PUSH16 RP0 ; fat_commit.c:1389      PUSH16 RP0
.org 0x7A38
    LDI16 RP0,0x82D6 ; fat_commit.c:1390      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7A3C
    PUSH16 RP0 ; fat_commit.c:1391      PUSH16 RP0
.org 0x7A3E
    CALL 0x51A2 ; fat_commit.c:1392      CALL c_66735F73645F7772697465
.org 0x7A41
    ADJSP +6 ; fat_commit.c:1393      ADJSP +6
.org 0x7A43
    STXI16 [RP3+4],RP0 ; fat_commit.c:1394      STXI16 [RP3+4],RP0
.org 0x7A46
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1395      LDXI16 RP0,[RP3+4]
.org 0x7A49
    OR R0,R1 ; fat_commit.c:1396      OR R0,R1
.org 0x7A4B
    BEQ +5 ; fat_commit.c:1397      BEQ L_182
.org 0x7A4D
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1399      LDXI16 RP0,[RP3+4]
.org 0x7A50
    JR +103 ; fat_commit.c:1400      JR L_156
.org 0x7A52
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1403      LDXI16 RP0,[RP3+0]
.org 0x7A55
    PUSH16 RP0 ; fat_commit.c:1404      PUSH16 RP0
.org 0x7A57
    LDI16 RP0,0x0000 ; fat_commit.c:1405      LDI16 RP0,0x0000
.org 0x7A5B
    PUSH16 RP0 ; fat_commit.c:1406      PUSH16 RP0
.org 0x7A5D
    LDI16 RP0,0x82D6 ; fat_commit.c:1407      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7A61
    PUSH16 RP0 ; fat_commit.c:1408      PUSH16 RP0
.org 0x7A63
    CALL 0x4ECE ; fat_commit.c:1409      CALL c_66735F73645F72656164
.org 0x7A66
    ADJSP +6 ; fat_commit.c:1410      ADJSP +6
.org 0x7A68
    STXI16 [RP3+4],RP0 ; fat_commit.c:1411      STXI16 [RP3+4],RP0
.org 0x7A6B
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1412      LDXI16 RP0,[RP3+4]
.org 0x7A6E
    OR R0,R1 ; fat_commit.c:1413      OR R0,R1
.org 0x7A70
    BEQ +5 ; fat_commit.c:1414      BEQ L_184
.org 0x7A72
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1416      LDXI16 RP0,[RP3+4]
.org 0x7A75
    JR +66 ; fat_commit.c:1417      JR L_156
.org 0x7A77
    LDI16 RP0,0x01E8 ; fat_commit.c:1420      LDI16 RP0,0x01E8
.org 0x7A7B
    STXI16 [RP3+6],RP0 ; fat_commit.c:1421      STXI16 [RP3+6],RP0
.org 0x7A7E
    JR +36 ; fat_commit.c:1422      JR L_190
.org 0x7A80
    LDI16 RP0,0x82D6 ; fat_commit.c:1424      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7A84
    LDXI16 RP1,[RP3+6] ; fat_commit.c:1425      LDXI16 RP1,[RP3+6]
.org 0x7A87
    ADD16 RP0,RP1 ; fat_commit.c:1426      ADD16 RP0,RP1
.org 0x7A89
    LDX R0,[RP0] ; fat_commit.c:1427      LDX R0,[RP0]
.org 0x7A8B
    LDI R1,0x00 ; fat_commit.c:1428      LDI R1,0
.org 0x7A8E
    LDI16 RP1,0x00FF ; fat_commit.c:1429      LDI16 RP1,0x00FF
.org 0x7A92
    CMP16 RP0,RP1 ; fat_commit.c:1430      CMP16 RP0,RP1
.org 0x7A94
    BEQ +6 ; fat_commit.c:1431      BEQ L_191
.org 0x7A96
    LDI16 RP0,0x7602 ; fat_commit.c:1433      LDI16 RP0,0x7602
.org 0x7A9A
    JR +29 ; fat_commit.c:1434      JR L_156
.org 0x7A9C
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1437      LDXI16 RP0,[RP3+6]
.org 0x7A9F
    INC16 RP0 ; fat_commit.c:1438      INC16 RP0
.org 0x7AA1
    STXI16 [RP3+6],RP0 ; fat_commit.c:1439      STXI16 [RP3+6],RP0
.org 0x7AA4
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1441      LDXI16 RP0,[RP3+6]
.org 0x7AA7
    LDI16 RP1,0x01F0 ; fat_commit.c:1442      LDI16 RP1,0x01F0
.org 0x7AAB
    CMP16 RP0,RP1 ; fat_commit.c:1443      CMP16 RP0,RP1
.org 0x7AAD
    BLO -47 ; fat_commit.c:1444      BLO L_187
.org 0x7AAF
    LDI16 RP0,0x0000 ; fat_commit.c:1449      LDI16 RP0,0x0000
.org 0x7AB3
    JR +4 ; fat_commit.c:1450      JR L_156
.org 0x7AB5
    LDI16 RP0,0x0000 ; fat_commit.c:1452      LDI16 RP0,0
.org 0x7AB9
    LDI16 RP1,0x000C ; fat_commit.c:1454      LDI16 RP1,12
.org 0x7ABD
    ADD16 RP3,RP1 ; fat_commit.c:1455      ADD16 RP3,RP1
.org 0x7ABF
    RET ; fat_commit.c:1456      RET
.org 0x7AC0
    LDI16 RP1,0x0016 ; fat_commit.c:1460      LDI16 RP1,22
.org 0x7AC4
    SUB16 RP3,RP1 ; fat_commit.c:1461      SUB16 RP3,RP1
.org 0x7AC6
    LDI16 RP1,0xA000 ; fat_commit.c:1462      LDI16 RP1,0xA000
.org 0x7ACA
    CMP16 RP3,RP1 ; fat_commit.c:1463      CMP16 RP3,RP1
.org 0x7ACC
    BHS +3 ; fat_commit.c:1464      BHS +3
.org 0x7ACE
    JMP 0x7F14 ; fat_commit.c:1465      JMP __frame_fault
.org 0x7AD1
    LDS16 RP0,[SP+8] ; fat_commit.c:1466      LDS16 RP0,[SP+8]
.org 0x7AD4
    STXI16 [RP3+0],RP0 ; fat_commit.c:1467      STXI16 [RP3+0],RP0
.org 0x7AD7
    LDS16 RP0,[SP+6] ; fat_commit.c:1468      LDS16 RP0,[SP+6]
.org 0x7ADA
    STXI16 [RP3+2],RP0 ; fat_commit.c:1469      STXI16 [RP3+2],RP0
.org 0x7ADD
    LDS16 RP0,[SP+4] ; fat_commit.c:1470      LDS16 RP0,[SP+4]
.org 0x7AE0
    STXI16 [RP3+4],RP0 ; fat_commit.c:1471      STXI16 [RP3+4],RP0
.org 0x7AE3
    LDS16 RP0,[SP+2] ; fat_commit.c:1472      LDS16 RP0,[SP+2]
.org 0x7AE6
    STXI16 [RP3+6],RP0 ; fat_commit.c:1473      STXI16 [RP3+6],RP0
.org 0x7AE9
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1483      LDXI16 RP0,[RP3+0]
.org 0x7AEC
    LDI16 RP1,0x0003 ; fat_commit.c:1484      LDI16 RP1,0x0003
.org 0x7AF0
    CMP16 RP0,RP1 ; fat_commit.c:1485      CMP16 RP0,RP1
.org 0x7AF2
    BLO +31 ; fat_commit.c:1486      BLO L_205
.org 0x7AF4
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1488      LDXI16 RP0,[RP3+0]
.org 0x7AF7
    LDI16 RP1,0x1000 ; fat_commit.c:1489      LDI16 RP1,0x1000
.org 0x7AFB
    CMP16 RP0,RP1 ; fat_commit.c:1490      CMP16 RP0,RP1
.org 0x7AFD
    LDI16 RP0,0x0001 ; fat_commit.c:1491      LDI16 RP0,1
.org 0x7B01
    BHS +4 ; fat_commit.c:1492      BHS +4
.org 0x7B03
    LDI16 RP0,0x0000 ; fat_commit.c:1493      LDI16 RP0,0
.org 0x7B07
    OR R0,R1 ; fat_commit.c:1494      OR R0,R1
.org 0x7B09
    LDI16 RP0,0x0000 ; fat_commit.c:1495      LDI16 RP0,0
.org 0x7B0D
    BEQ +2 ; fat_commit.c:1496      BEQ +2
.org 0x7B0F
    INC16 RP0 ; fat_commit.c:1497      INC16 RP0
.org 0x7B11
    JR +4 ; fat_commit.c:1498      JR L_206
.org 0x7B13
    LDI16 RP0,0x0001 ; fat_commit.c:1500      LDI16 RP0,1
.org 0x7B17
    OR R0,R1 ; fat_commit.c:1502      OR R0,R1
.org 0x7B19
    BEQ +7 ; fat_commit.c:1503      BEQ L_203
.org 0x7B1B
    LDI16 RP0,0x7603 ; fat_commit.c:1505      LDI16 RP0,0x7603
.org 0x7B1F
    JMP 0x7D4C ; fat_commit.c:1506      JMP L_193
.org 0x7B22
    LDI16 RP0,0x0060 ; fat_commit.c:1509      LDI16 RP0,0x0060
.org 0x7B26
    PUSH16 RP0 ; fat_commit.c:1510      PUSH16 RP0
.org 0x7B28
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1511      LDXI16 RP0,[RP3+0]
.org 0x7B2B
    SHR R1 ; fat_commit.c:1512      SHR R1
.org 0x7B2D
    RCR R0 ; fat_commit.c:1513      RCR R0
.org 0x7B2F
    SHR R1 ; fat_commit.c:1514      SHR R1
.org 0x7B31
    RCR R0 ; fat_commit.c:1515      RCR R0
.org 0x7B33
    SHR R1 ; fat_commit.c:1516      SHR R1
.org 0x7B35
    RCR R0 ; fat_commit.c:1517      RCR R0
.org 0x7B37
    SHR R1 ; fat_commit.c:1518      SHR R1
.org 0x7B39
    RCR R0 ; fat_commit.c:1519      RCR R0
.org 0x7B3B
    SHR R1 ; fat_commit.c:1520      SHR R1
.org 0x7B3D
    RCR R0 ; fat_commit.c:1521      RCR R0
.org 0x7B3F
    SHR R1 ; fat_commit.c:1522      SHR R1
.org 0x7B41
    RCR R0 ; fat_commit.c:1523      RCR R0
.org 0x7B43
    SHR R1 ; fat_commit.c:1524      SHR R1
.org 0x7B45
    RCR R0 ; fat_commit.c:1525      RCR R0
.org 0x7B47
    MOV16 RP1,RP0 ; fat_commit.c:1526      MOV16 RP1,RP0
.org 0x7B49
    POP16 RP0 ; fat_commit.c:1527      POP16 RP0
.org 0x7B4B
    ADD16 RP0,RP1 ; fat_commit.c:1528      ADD16 RP0,RP1
.org 0x7B4D
    STXI16 [RP3+8],RP0 ; fat_commit.c:1529      STXI16 [RP3+8],RP0
.org 0x7B50
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1530      LDXI16 RP0,[RP3+0]
.org 0x7B53
    ANDI R0,0x7F ; fat_commit.c:1531      ANDI R0,127
.org 0x7B56
    LDI R1,0x00 ; fat_commit.c:1532      LDI R1,0
.org 0x7B59
    SHL R0 ; fat_commit.c:1533      SHL R0
.org 0x7B5B
    RCL R1 ; fat_commit.c:1534      RCL R1
.org 0x7B5D
    SHL R0 ; fat_commit.c:1535      SHL R0
.org 0x7B5F
    RCL R1 ; fat_commit.c:1536      RCL R1
.org 0x7B61
    STXI16 [RP3+10],RP0 ; fat_commit.c:1537      STXI16 [RP3+10],RP0
.org 0x7B64
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1539      LDXI16 RP0,[RP3+2]
.org 0x7B67
    LDI16 RP1,0xFFFF ; fat_commit.c:1540      LDI16 RP1,0xFFFF
.org 0x7B6B
    CMP16 RP0,RP1 ; fat_commit.c:1541      CMP16 RP0,RP1
.org 0x7B6D
    BNE +6 ; fat_commit.c:1542      BNE L_207
.org 0x7B6F
    LDI16 RP0,0x0FFF ; fat_commit.c:1544      LDI16 RP0,0x0FFF
.org 0x7B73
    JR +4 ; fat_commit.c:1545      JR L_208
.org 0x7B75
    LDI16 RP0,0x0000 ; fat_commit.c:1547      LDI16 RP0,0x0000
.org 0x7B79
    STXI16 [RP3+18],RP0 ; fat_commit.c:1549      STXI16 [RP3+18],RP0
.org 0x7B7C
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1550      LDXI16 RP0,[RP3+4]
.org 0x7B7F
    LDI16 RP1,0xFFFF ; fat_commit.c:1551      LDI16 RP1,0xFFFF
.org 0x7B83
    CMP16 RP0,RP1 ; fat_commit.c:1552      CMP16 RP0,RP1
.org 0x7B85
    BNE +6 ; fat_commit.c:1553      BNE L_209
.org 0x7B87
    LDI16 RP0,0x0FFF ; fat_commit.c:1555      LDI16 RP0,0x0FFF
.org 0x7B8B
    JR +4 ; fat_commit.c:1556      JR L_210
.org 0x7B8D
    LDI16 RP0,0x0000 ; fat_commit.c:1558      LDI16 RP0,0x0000
.org 0x7B91
    STXI16 [RP3+20],RP0 ; fat_commit.c:1560      STXI16 [RP3+20],RP0
.org 0x7B94
    LDI16 RP0,0x0000 ; fat_commit.c:1562      LDI16 RP0,0x0000
.org 0x7B98
    STXI16 [RP3+14],RP0 ; fat_commit.c:1563      STXI16 [RP3+14],RP0
.org 0x7B9B
    JMP 0x7D34 ; fat_commit.c:1564      JMP L_215
.org 0x7B9E
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1567      LDXI16 RP0,[RP3+8]
.org 0x7BA1
    PUSH16 RP0 ; fat_commit.c:1568      PUSH16 RP0
.org 0x7BA3
    LDXI16 RP0,[RP3+14] ; fat_commit.c:1569      LDXI16 RP0,[RP3+14]
.org 0x7BA6
    LDI16 RP1,0x0201 ; fat_commit.c:1570      LDI16 RP1,0x0201
.org 0x7BAA
    CALL 0x7F17 ; fat_commit.c:1571      CALL __mul
.org 0x7BAD
    MOV16 RP1,RP0 ; fat_commit.c:1572      MOV16 RP1,RP0
.org 0x7BAF
    POP16 RP0 ; fat_commit.c:1573      POP16 RP0
.org 0x7BB1
    ADD16 RP0,RP1 ; fat_commit.c:1574      ADD16 RP0,RP1
.org 0x7BB3
    PUSH16 RP0 ; fat_commit.c:1575      PUSH16 RP0
.org 0x7BB5
    LDI16 RP0,0x0000 ; fat_commit.c:1576      LDI16 RP0,0x0000
.org 0x7BB9
    PUSH16 RP0 ; fat_commit.c:1577      PUSH16 RP0
.org 0x7BBB
    LDI16 RP0,0x82D6 ; fat_commit.c:1578      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7BBF
    PUSH16 RP0 ; fat_commit.c:1579      PUSH16 RP0
.org 0x7BC1
    CALL 0x4ECE ; fat_commit.c:1580      CALL c_66735F73645F72656164
.org 0x7BC4
    ADJSP +6 ; fat_commit.c:1581      ADJSP +6
.org 0x7BC6
    STXI16 [RP3+12],RP0 ; fat_commit.c:1582      STXI16 [RP3+12],RP0
.org 0x7BC9
    LDXI16 RP0,[RP3+12] ; fat_commit.c:1583      LDXI16 RP0,[RP3+12]
.org 0x7BCC
    OR R0,R1 ; fat_commit.c:1584      OR R0,R1
.org 0x7BCE
    BEQ +6 ; fat_commit.c:1585      BEQ L_217
.org 0x7BD0
    LDXI16 RP0,[RP3+12] ; fat_commit.c:1587      LDXI16 RP0,[RP3+12]
.org 0x7BD3
    JMP 0x7D4C ; fat_commit.c:1588      JMP L_193
.org 0x7BD6
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1591      LDXI16 RP0,[RP3+10]
.org 0x7BD9
    INC16 RP0 ; fat_commit.c:1592      INC16 RP0
.org 0x7BDB
    INC16 RP0 ; fat_commit.c:1593      INC16 RP0
.org 0x7BDD
    PUSH16 RP0 ; fat_commit.c:1594      PUSH16 RP0
.org 0x7BDF
    CALL 0x77DF ; fat_commit.c:1595      CALL fn_word_19
.org 0x7BE2
    ADJSP +2 ; fat_commit.c:1596      ADJSP +2
.org 0x7BE4
    STXI16 [RP3+16],RP0 ; fat_commit.c:1597      STXI16 [RP3+16],RP0
.org 0x7BE7
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1599      LDXI16 RP0,[RP3+10]
.org 0x7BEA
    PUSH16 RP0 ; fat_commit.c:1600      PUSH16 RP0
.org 0x7BEC
    CALL 0x77DF ; fat_commit.c:1601      CALL fn_word_19
.org 0x7BEF
    ADJSP +2 ; fat_commit.c:1602      ADJSP +2
.org 0x7BF1
    LDXI16 RP1,[RP3+2] ; fat_commit.c:1603      LDXI16 RP1,[RP3+2]
.org 0x7BF4
    CMP16 RP0,RP1 ; fat_commit.c:1604      CMP16 RP0,RP1
.org 0x7BF6
    BNE +33 ; fat_commit.c:1605      BNE L_221
.org 0x7BF8
    LDXI16 RP0,[RP3+16] ; fat_commit.c:1607      LDXI16 RP0,[RP3+16]
.org 0x7BFB
    ANDI R1,0x0F ; fat_commit.c:1608      ANDI R1,15
.org 0x7BFE
    LDXI16 RP1,[RP3+18] ; fat_commit.c:1609      LDXI16 RP1,[RP3+18]
.org 0x7C01
    CMP16 RP0,RP1 ; fat_commit.c:1610      CMP16 RP0,RP1
.org 0x7C03
    LDI16 RP0,0x0001 ; fat_commit.c:1611      LDI16 RP0,1
.org 0x7C07
    BNE +4 ; fat_commit.c:1612      BNE +4
.org 0x7C09
    LDI16 RP0,0x0000 ; fat_commit.c:1613      LDI16 RP0,0
.org 0x7C0D
    OR R0,R1 ; fat_commit.c:1614      OR R0,R1
.org 0x7C0F
    LDI16 RP0,0x0000 ; fat_commit.c:1615      LDI16 RP0,0
.org 0x7C13
    BEQ +2 ; fat_commit.c:1616      BEQ +2
.org 0x7C15
    INC16 RP0 ; fat_commit.c:1617      INC16 RP0
.org 0x7C17
    JR +4 ; fat_commit.c:1618      JR L_222
.org 0x7C19
    LDI16 RP0,0x0001 ; fat_commit.c:1620      LDI16 RP0,1
.org 0x7C1D
    OR R0,R1 ; fat_commit.c:1622      OR R0,R1
.org 0x7C1F
    BEQ +7 ; fat_commit.c:1623      BEQ L_219
.org 0x7C21
    LDI16 RP0,0x7603 ; fat_commit.c:1625      LDI16 RP0,0x7603
.org 0x7C25
    JMP 0x7D4C ; fat_commit.c:1626      JMP L_193
.org 0x7C28
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1629      LDXI16 RP0,[RP3+6]
.org 0x7C2B
    OR R0,R1 ; fat_commit.c:1630      OR R0,R1
.org 0x7C2D
    BNE +3 ; fat_commit.c:1631      BNE +3
.org 0x7C2F
    JMP 0x7D2C ; fat_commit.c:1632      JMP L_223
.org 0x7C32
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1634      LDXI16 RP0,[RP3+10]
.org 0x7C35
    PUSH16 RP0 ; fat_commit.c:1635      PUSH16 RP0
.org 0x7C37
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1636      LDXI16 RP0,[RP3+4]
.org 0x7C3A
    PUSH16 RP0 ; fat_commit.c:1637      PUSH16 RP0
.org 0x7C3C
    CALL 0x7836 ; fat_commit.c:1638      CALL fn_put_20
.org 0x7C3F
    ADJSP +4 ; fat_commit.c:1639      ADJSP +4
.org 0x7C41
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1640      LDXI16 RP0,[RP3+10]
.org 0x7C44
    INC16 RP0 ; fat_commit.c:1641      INC16 RP0
.org 0x7C46
    INC16 RP0 ; fat_commit.c:1642      INC16 RP0
.org 0x7C48
    PUSH16 RP0 ; fat_commit.c:1643      PUSH16 RP0
.org 0x7C4A
    LDXI16 RP0,[RP3+16] ; fat_commit.c:1644      LDXI16 RP0,[RP3+16]
.org 0x7C4D
    LDI R0,0x00 ; fat_commit.c:1645      LDI R0,0
.org 0x7C50
    ANDI R1,0xF0 ; fat_commit.c:1646      ANDI R1,240
.org 0x7C53
    LDXI16 RP1,[RP3+20] ; fat_commit.c:1647      LDXI16 RP1,[RP3+20]
.org 0x7C56
    OR R0,R2 ; fat_commit.c:1648      OR R0,R2
.org 0x7C58
    OR R1,R3 ; fat_commit.c:1649      OR R1,R3
.org 0x7C5A
    PUSH16 RP0 ; fat_commit.c:1650      PUSH16 RP0
.org 0x7C5C
    CALL 0x7836 ; fat_commit.c:1651      CALL fn_put_20
.org 0x7C5F
    ADJSP +4 ; fat_commit.c:1652      ADJSP +4
.org 0x7C61
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1654      LDXI16 RP0,[RP3+8]
.org 0x7C64
    PUSH16 RP0 ; fat_commit.c:1655      PUSH16 RP0
.org 0x7C66
    LDXI16 RP0,[RP3+14] ; fat_commit.c:1656      LDXI16 RP0,[RP3+14]
.org 0x7C69
    LDI16 RP1,0x0201 ; fat_commit.c:1657      LDI16 RP1,0x0201
.org 0x7C6D
    CALL 0x7F17 ; fat_commit.c:1658      CALL __mul
.org 0x7C70
    MOV16 RP1,RP0 ; fat_commit.c:1659      MOV16 RP1,RP0
.org 0x7C72
    POP16 RP0 ; fat_commit.c:1660      POP16 RP0
.org 0x7C74
    ADD16 RP0,RP1 ; fat_commit.c:1661      ADD16 RP0,RP1
.org 0x7C76
    PUSH16 RP0 ; fat_commit.c:1662      PUSH16 RP0
.org 0x7C78
    LDI16 RP0,0x0000 ; fat_commit.c:1663      LDI16 RP0,0x0000
.org 0x7C7C
    PUSH16 RP0 ; fat_commit.c:1664      PUSH16 RP0
.org 0x7C7E
    LDI16 RP0,0x82D6 ; fat_commit.c:1665      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7C82
    PUSH16 RP0 ; fat_commit.c:1666      PUSH16 RP0
.org 0x7C84
    CALL 0x51A2 ; fat_commit.c:1667      CALL c_66735F73645F7772697465
.org 0x7C87
    ADJSP +6 ; fat_commit.c:1668      ADJSP +6
.org 0x7C89
    STXI16 [RP3+12],RP0 ; fat_commit.c:1669      STXI16 [RP3+12],RP0
.org 0x7C8C
    LDXI16 RP0,[RP3+12] ; fat_commit.c:1670      LDXI16 RP0,[RP3+12]
.org 0x7C8F
    OR R0,R1 ; fat_commit.c:1671      OR R0,R1
.org 0x7C91
    BEQ +6 ; fat_commit.c:1672      BEQ L_226
.org 0x7C93
    LDXI16 RP0,[RP3+12] ; fat_commit.c:1674      LDXI16 RP0,[RP3+12]
.org 0x7C96
    JMP 0x7D4C ; fat_commit.c:1675      JMP L_193
.org 0x7C99
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1678      LDXI16 RP0,[RP3+8]
.org 0x7C9C
    PUSH16 RP0 ; fat_commit.c:1679      PUSH16 RP0
.org 0x7C9E
    LDXI16 RP0,[RP3+14] ; fat_commit.c:1680      LDXI16 RP0,[RP3+14]
.org 0x7CA1
    LDI16 RP1,0x0201 ; fat_commit.c:1681      LDI16 RP1,0x0201
.org 0x7CA5
    CALL 0x7F17 ; fat_commit.c:1682      CALL __mul
.org 0x7CA8
    MOV16 RP1,RP0 ; fat_commit.c:1683      MOV16 RP1,RP0
.org 0x7CAA
    POP16 RP0 ; fat_commit.c:1684      POP16 RP0
.org 0x7CAC
    ADD16 RP0,RP1 ; fat_commit.c:1685      ADD16 RP0,RP1
.org 0x7CAE
    PUSH16 RP0 ; fat_commit.c:1686      PUSH16 RP0
.org 0x7CB0
    LDI16 RP0,0x0000 ; fat_commit.c:1687      LDI16 RP0,0x0000
.org 0x7CB4
    PUSH16 RP0 ; fat_commit.c:1688      PUSH16 RP0
.org 0x7CB6
    LDI16 RP0,0x82D6 ; fat_commit.c:1689      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7CBA
    PUSH16 RP0 ; fat_commit.c:1690      PUSH16 RP0
.org 0x7CBC
    CALL 0x4ECE ; fat_commit.c:1691      CALL c_66735F73645F72656164
.org 0x7CBF
    ADJSP +6 ; fat_commit.c:1692      ADJSP +6
.org 0x7CC1
    STXI16 [RP3+12],RP0 ; fat_commit.c:1693      STXI16 [RP3+12],RP0
.org 0x7CC4
    LDXI16 RP0,[RP3+12] ; fat_commit.c:1694      LDXI16 RP0,[RP3+12]
.org 0x7CC7
    OR R0,R1 ; fat_commit.c:1695      OR R0,R1
.org 0x7CC9
    BEQ +6 ; fat_commit.c:1696      BEQ L_228
.org 0x7CCB
    LDXI16 RP0,[RP3+12] ; fat_commit.c:1698      LDXI16 RP0,[RP3+12]
.org 0x7CCE
    JMP 0x7D4C ; fat_commit.c:1699      JMP L_193
.org 0x7CD1
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1702      LDXI16 RP0,[RP3+10]
.org 0x7CD4
    PUSH16 RP0 ; fat_commit.c:1703      PUSH16 RP0
.org 0x7CD6
    CALL 0x77DF ; fat_commit.c:1704      CALL fn_word_19
.org 0x7CD9
    ADJSP +2 ; fat_commit.c:1705      ADJSP +2
.org 0x7CDB
    LDXI16 RP1,[RP3+4] ; fat_commit.c:1706      LDXI16 RP1,[RP3+4]
.org 0x7CDE
    CMP16 RP0,RP1 ; fat_commit.c:1707      CMP16 RP0,RP1
.org 0x7CE0
    BNE +60 ; fat_commit.c:1708      BNE L_232
.org 0x7CE2
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1710      LDXI16 RP0,[RP3+10]
.org 0x7CE5
    INC16 RP0 ; fat_commit.c:1711      INC16 RP0
.org 0x7CE7
    INC16 RP0 ; fat_commit.c:1712      INC16 RP0
.org 0x7CE9
    PUSH16 RP0 ; fat_commit.c:1713      PUSH16 RP0
.org 0x7CEB
    CALL 0x77DF ; fat_commit.c:1714      CALL fn_word_19
.org 0x7CEE
    ADJSP +2 ; fat_commit.c:1715      ADJSP +2
.org 0x7CF0
    PUSH16 RP0 ; fat_commit.c:1716      PUSH16 RP0
.org 0x7CF2
    LDXI16 RP0,[RP3+16] ; fat_commit.c:1717      LDXI16 RP0,[RP3+16]
.org 0x7CF5
    LDI R0,0x00 ; fat_commit.c:1718      LDI R0,0
.org 0x7CF8
    ANDI R1,0xF0 ; fat_commit.c:1719      ANDI R1,240
.org 0x7CFB
    LDXI16 RP1,[RP3+20] ; fat_commit.c:1720      LDXI16 RP1,[RP3+20]
.org 0x7CFE
    OR R0,R2 ; fat_commit.c:1721      OR R0,R2
.org 0x7D00
    OR R1,R3 ; fat_commit.c:1722      OR R1,R3
.org 0x7D02
    MOV16 RP1,RP0 ; fat_commit.c:1723      MOV16 RP1,RP0
.org 0x7D04
    POP16 RP0 ; fat_commit.c:1724      POP16 RP0
.org 0x7D06
    CMP16 RP0,RP1 ; fat_commit.c:1725      CMP16 RP0,RP1
.org 0x7D08
    LDI16 RP0,0x0001 ; fat_commit.c:1726      LDI16 RP0,1
.org 0x7D0C
    BNE +4 ; fat_commit.c:1727      BNE +4
.org 0x7D0E
    LDI16 RP0,0x0000 ; fat_commit.c:1728      LDI16 RP0,0
.org 0x7D12
    OR R0,R1 ; fat_commit.c:1729      OR R0,R1
.org 0x7D14
    LDI16 RP0,0x0000 ; fat_commit.c:1730      LDI16 RP0,0
.org 0x7D18
    BEQ +2 ; fat_commit.c:1731      BEQ +2
.org 0x7D1A
    INC16 RP0 ; fat_commit.c:1732      INC16 RP0
.org 0x7D1C
    JR +4 ; fat_commit.c:1733      JR L_233
.org 0x7D1E
    LDI16 RP0,0x0001 ; fat_commit.c:1735      LDI16 RP0,1
.org 0x7D22
    OR R0,R1 ; fat_commit.c:1737      OR R0,R1
.org 0x7D24
    BEQ +6 ; fat_commit.c:1738      BEQ L_230
.org 0x7D26
    LDI16 RP0,0x7604 ; fat_commit.c:1740      LDI16 RP0,0x7604
.org 0x7D2A
    JR +32 ; fat_commit.c:1741      JR L_193
.org 0x7D2C
    LDXI16 RP0,[RP3+14] ; fat_commit.c:1748      LDXI16 RP0,[RP3+14]
.org 0x7D2F
    INC16 RP0 ; fat_commit.c:1749      INC16 RP0
.org 0x7D31
    STXI16 [RP3+14],RP0 ; fat_commit.c:1750      STXI16 [RP3+14],RP0
.org 0x7D34
    LDXI16 RP0,[RP3+14] ; fat_commit.c:1752      LDXI16 RP0,[RP3+14]
.org 0x7D37
    LDI16 RP1,0x0002 ; fat_commit.c:1753      LDI16 RP1,0x0002
.org 0x7D3B
    CMP16 RP0,RP1 ; fat_commit.c:1754      CMP16 RP0,RP1
.org 0x7D3D
    BHS +3 ; fat_commit.c:1755      BHS +3
.org 0x7D3F
    JMP 0x7B9E ; fat_commit.c:1756      JMP L_212
.org 0x7D42
    LDI16 RP0,0x0000 ; fat_commit.c:1760      LDI16 RP0,0x0000
.org 0x7D46
    JR +4 ; fat_commit.c:1761      JR L_193
.org 0x7D48
    LDI16 RP0,0x0000 ; fat_commit.c:1763      LDI16 RP0,0
.org 0x7D4C
    LDI16 RP1,0x0016 ; fat_commit.c:1765      LDI16 RP1,22
.org 0x7D50
    ADD16 RP3,RP1 ; fat_commit.c:1766      ADD16 RP3,RP1
.org 0x7D52
    RET ; fat_commit.c:1767      RET
.org 0x7D53
    LDI16 RP1,0x000E ; fat_commit.c:1771      LDI16 RP1,14
.org 0x7D57
    SUB16 RP3,RP1 ; fat_commit.c:1772      SUB16 RP3,RP1
.org 0x7D59
    LDI16 RP1,0xA000 ; fat_commit.c:1773      LDI16 RP1,0xA000
.org 0x7D5D
    CMP16 RP3,RP1 ; fat_commit.c:1774      CMP16 RP3,RP1
.org 0x7D5F
    BHS +3 ; fat_commit.c:1775      BHS +3
.org 0x7D61
    JMP 0x7F14 ; fat_commit.c:1776      JMP __frame_fault
.org 0x7D64
    LD16 RP0,[0x84DE] ; fat_commit.c:1785      LD16 RP0,[c_66735F666F756E645F636C7573746572]
.org 0x7D68
    STXI16 [RP3+6],RP0 ; fat_commit.c:1786      STXI16 [RP3+6],RP0
.org 0x7D6B
    LDI16 RP0,0x0000 ; fat_commit.c:1788      LDI16 RP0,0x0000
.org 0x7D6F
    STXI16 [RP3+0],RP0 ; fat_commit.c:1789      STXI16 [RP3+0],RP0
.org 0x7D72
    JMP 0x7EF5 ; fat_commit.c:1790      JMP L_247
.org 0x7D75
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1793      LDXI16 RP0,[RP3+6]
.org 0x7D78
    LDI16 RP1,0x0003 ; fat_commit.c:1794      LDI16 RP1,0x0003
.org 0x7D7C
    CMP16 RP0,RP1 ; fat_commit.c:1795      CMP16 RP0,RP1
.org 0x7D7E
    BLO +31 ; fat_commit.c:1796      BLO L_251
.org 0x7D80
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1798      LDXI16 RP0,[RP3+6]
.org 0x7D83
    LDI16 RP1,0x1000 ; fat_commit.c:1799      LDI16 RP1,0x1000
.org 0x7D87
    CMP16 RP0,RP1 ; fat_commit.c:1800      CMP16 RP0,RP1
.org 0x7D89
    LDI16 RP0,0x0001 ; fat_commit.c:1801      LDI16 RP0,1
.org 0x7D8D
    BHS +4 ; fat_commit.c:1802      BHS +4
.org 0x7D8F
    LDI16 RP0,0x0000 ; fat_commit.c:1803      LDI16 RP0,0
.org 0x7D93
    OR R0,R1 ; fat_commit.c:1804      OR R0,R1
.org 0x7D95
    LDI16 RP0,0x0000 ; fat_commit.c:1805      LDI16 RP0,0
.org 0x7D99
    BEQ +2 ; fat_commit.c:1806      BEQ +2
.org 0x7D9B
    INC16 RP0 ; fat_commit.c:1807      INC16 RP0
.org 0x7D9D
    JR +4 ; fat_commit.c:1808      JR L_252
.org 0x7D9F
    LDI16 RP0,0x0001 ; fat_commit.c:1810      LDI16 RP0,1
.org 0x7DA3
    OR R0,R1 ; fat_commit.c:1812      OR R0,R1
.org 0x7DA5
    BEQ +7 ; fat_commit.c:1813      BEQ L_249
.org 0x7DA7
    LDI16 RP0,0x7204 ; fat_commit.c:1815      LDI16 RP0,0x7204
.org 0x7DAB
    JMP 0x7F0D ; fat_commit.c:1816      JMP L_234
.org 0x7DAE
    LDI16 RP0,0x0000 ; fat_commit.c:1819      LDI16 RP0,0x0000
.org 0x7DB2
    STXI16 [RP3+2],RP0 ; fat_commit.c:1820      STXI16 [RP3+2],RP0
.org 0x7DB5
    JR +35 ; fat_commit.c:1821      JR L_257
.org 0x7DB7
    LDI16 RP0,0x8506 ; fat_commit.c:1823      LDI16 RP0,c_66735F6F6C645F636C757374657273
.org 0x7DBB
    LDXI16 RP1,[RP3+2] ; fat_commit.c:1824      LDXI16 RP1,[RP3+2]
.org 0x7DBE
    ADD16 RP1,RP1 ; fat_commit.c:1825      ADD16 RP1,RP1
.org 0x7DC0
    ADD16 RP0,RP1 ; fat_commit.c:1826      ADD16 RP0,RP1
.org 0x7DC2
    LDX16 RP0,[RP0] ; fat_commit.c:1827      LDX16 RP0,[RP0]
.org 0x7DC4
    LDXI16 RP1,[RP3+6] ; fat_commit.c:1828      LDXI16 RP1,[RP3+6]
.org 0x7DC7
    CMP16 RP0,RP1 ; fat_commit.c:1829      CMP16 RP0,RP1
.org 0x7DC9
    BNE +7 ; fat_commit.c:1830      BNE L_258
.org 0x7DCB
    LDI16 RP0,0x7204 ; fat_commit.c:1832      LDI16 RP0,0x7204
.org 0x7DCF
    JMP 0x7F0D ; fat_commit.c:1833      JMP L_234
.org 0x7DD2
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1836      LDXI16 RP0,[RP3+2]
.org 0x7DD5
    INC16 RP0 ; fat_commit.c:1837      INC16 RP0
.org 0x7DD7
    STXI16 [RP3+2],RP0 ; fat_commit.c:1838      STXI16 [RP3+2],RP0
.org 0x7DDA
    LDXI16 RP0,[RP3+2] ; fat_commit.c:1840      LDXI16 RP0,[RP3+2]
.org 0x7DDD
    LDXI16 RP1,[RP3+0] ; fat_commit.c:1841      LDXI16 RP1,[RP3+0]
.org 0x7DE0
    CMP16 RP0,RP1 ; fat_commit.c:1842      CMP16 RP0,RP1
.org 0x7DE2
    BLO -45 ; fat_commit.c:1843      BLO L_254
.org 0x7DE4
    LDI16 RP0,0x8506 ; fat_commit.c:1848      LDI16 RP0,c_66735F6F6C645F636C757374657273
.org 0x7DE8
    LDXI16 RP1,[RP3+0] ; fat_commit.c:1849      LDXI16 RP1,[RP3+0]
.org 0x7DEB
    ADD16 RP1,RP1 ; fat_commit.c:1850      ADD16 RP1,RP1
.org 0x7DED
    ADD16 RP0,RP1 ; fat_commit.c:1851      ADD16 RP0,RP1
.org 0x7DEF
    PUSH16 RP0 ; fat_commit.c:1852      PUSH16 RP0
.org 0x7DF1
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1853      LDXI16 RP0,[RP3+6]
.org 0x7DF4
    POP16 RP1 ; fat_commit.c:1854      POP16 RP1
.org 0x7DF6
    STX16 [RP1],RP0 ; fat_commit.c:1855      STX16 [RP1],RP0
.org 0x7DF8
    LDI16 RP0,0x0060 ; fat_commit.c:1857      LDI16 RP0,0x0060
.org 0x7DFC
    PUSH16 RP0 ; fat_commit.c:1858      PUSH16 RP0
.org 0x7DFE
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1859      LDXI16 RP0,[RP3+6]
.org 0x7E01
    SHR R1 ; fat_commit.c:1860      SHR R1
.org 0x7E03
    RCR R0 ; fat_commit.c:1861      RCR R0
.org 0x7E05
    SHR R1 ; fat_commit.c:1862      SHR R1
.org 0x7E07
    RCR R0 ; fat_commit.c:1863      RCR R0
.org 0x7E09
    SHR R1 ; fat_commit.c:1864      SHR R1
.org 0x7E0B
    RCR R0 ; fat_commit.c:1865      RCR R0
.org 0x7E0D
    SHR R1 ; fat_commit.c:1866      SHR R1
.org 0x7E0F
    RCR R0 ; fat_commit.c:1867      RCR R0
.org 0x7E11
    SHR R1 ; fat_commit.c:1868      SHR R1
.org 0x7E13
    RCR R0 ; fat_commit.c:1869      RCR R0
.org 0x7E15
    SHR R1 ; fat_commit.c:1870      SHR R1
.org 0x7E17
    RCR R0 ; fat_commit.c:1871      RCR R0
.org 0x7E19
    SHR R1 ; fat_commit.c:1872      SHR R1
.org 0x7E1B
    RCR R0 ; fat_commit.c:1873      RCR R0
.org 0x7E1D
    MOV16 RP1,RP0 ; fat_commit.c:1874      MOV16 RP1,RP0
.org 0x7E1F
    POP16 RP0 ; fat_commit.c:1875      POP16 RP0
.org 0x7E21
    ADD16 RP0,RP1 ; fat_commit.c:1876      ADD16 RP0,RP1
.org 0x7E23
    PUSH16 RP0 ; fat_commit.c:1877      PUSH16 RP0
.org 0x7E25
    LDI16 RP0,0x0000 ; fat_commit.c:1878      LDI16 RP0,0x0000
.org 0x7E29
    PUSH16 RP0 ; fat_commit.c:1879      PUSH16 RP0
.org 0x7E2B
    LDI16 RP0,0x82D6 ; fat_commit.c:1880      LDI16 RP0,c_66735F6D62725F736563746F72
.org 0x7E2F
    PUSH16 RP0 ; fat_commit.c:1881      PUSH16 RP0
.org 0x7E31
    CALL 0x4ECE ; fat_commit.c:1882      CALL c_66735F73645F72656164
.org 0x7E34
    ADJSP +6 ; fat_commit.c:1883      ADJSP +6
.org 0x7E36
    STXI16 [RP3+4],RP0 ; fat_commit.c:1884      STXI16 [RP3+4],RP0
.org 0x7E39
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1885      LDXI16 RP0,[RP3+4]
.org 0x7E3C
    OR R0,R1 ; fat_commit.c:1886      OR R0,R1
.org 0x7E3E
    BEQ +6 ; fat_commit.c:1887      BEQ L_260
.org 0x7E40
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1889      LDXI16 RP0,[RP3+4]
.org 0x7E43
    JMP 0x7F0D ; fat_commit.c:1890      JMP L_234
.org 0x7E46
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1893      LDXI16 RP0,[RP3+6]
.org 0x7E49
    ANDI R0,0x7F ; fat_commit.c:1894      ANDI R0,127
.org 0x7E4C
    LDI R1,0x00 ; fat_commit.c:1895      LDI R1,0
.org 0x7E4F
    SHL R0 ; fat_commit.c:1896      SHL R0
.org 0x7E51
    RCL R1 ; fat_commit.c:1897      RCL R1
.org 0x7E53
    SHL R0 ; fat_commit.c:1898      SHL R0
.org 0x7E55
    RCL R1 ; fat_commit.c:1899      RCL R1
.org 0x7E57
    STXI16 [RP3+10],RP0 ; fat_commit.c:1900      STXI16 [RP3+10],RP0
.org 0x7E5A
    LDXI16 RP0,[RP3+10] ; fat_commit.c:1901      LDXI16 RP0,[RP3+10]
.org 0x7E5D
    PUSH16 RP0 ; fat_commit.c:1902      PUSH16 RP0
.org 0x7E5F
    CALL 0x77DF ; fat_commit.c:1903      CALL fn_word_19
.org 0x7E62
    ADJSP +2 ; fat_commit.c:1904      ADJSP +2
.org 0x7E64
    STXI16 [RP3+8],RP0 ; fat_commit.c:1905      STXI16 [RP3+8],RP0
.org 0x7E67
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1907      LDXI16 RP0,[RP3+0]
.org 0x7E6A
    LDI16 RP1,0x0008 ; fat_commit.c:1908      LDI16 RP1,0x0008
.org 0x7E6E
    CMP16 RP0,RP1 ; fat_commit.c:1909      CMP16 RP0,RP1
.org 0x7E70
    BNE +20 ; fat_commit.c:1910      BNE L_262
.org 0x7E72
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1912      LDXI16 RP0,[RP3+8]
.org 0x7E75
    LDI16 RP1,0xFFFF ; fat_commit.c:1913      LDI16 RP1,0xFFFF
.org 0x7E79
    CMP16 RP0,RP1 ; fat_commit.c:1914      CMP16 RP0,RP1
.org 0x7E7B
    BEQ +7 ; fat_commit.c:1915      BEQ L_265
.org 0x7E7D
    LDI16 RP0,0x7204 ; fat_commit.c:1917      LDI16 RP0,0x7204
.org 0x7E81
    JMP 0x7F0D ; fat_commit.c:1918      JMP L_234
.org 0x7E84
    JR +56 ; fat_commit.c:1921      JR L_263
.org 0x7E86
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1924      LDXI16 RP0,[RP3+8]
.org 0x7E89
    LDI16 RP1,0x0003 ; fat_commit.c:1925      LDI16 RP1,0x0003
.org 0x7E8D
    CMP16 RP0,RP1 ; fat_commit.c:1926      CMP16 RP0,RP1
.org 0x7E8F
    BLO +31 ; fat_commit.c:1927      BLO L_269
.org 0x7E91
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1929      LDXI16 RP0,[RP3+8]
.org 0x7E94
    LDI16 RP1,0x1000 ; fat_commit.c:1930      LDI16 RP1,0x1000
.org 0x7E98
    CMP16 RP0,RP1 ; fat_commit.c:1931      CMP16 RP0,RP1
.org 0x7E9A
    LDI16 RP0,0x0001 ; fat_commit.c:1932      LDI16 RP0,1
.org 0x7E9E
    BHS +4 ; fat_commit.c:1933      BHS +4
.org 0x7EA0
    LDI16 RP0,0x0000 ; fat_commit.c:1934      LDI16 RP0,0
.org 0x7EA4
    OR R0,R1 ; fat_commit.c:1935      OR R0,R1
.org 0x7EA6
    LDI16 RP0,0x0000 ; fat_commit.c:1936      LDI16 RP0,0
.org 0x7EAA
    BEQ +2 ; fat_commit.c:1937      BEQ +2
.org 0x7EAC
    INC16 RP0 ; fat_commit.c:1938      INC16 RP0
.org 0x7EAE
    JR +4 ; fat_commit.c:1939      JR L_270
.org 0x7EB0
    LDI16 RP0,0x0001 ; fat_commit.c:1941      LDI16 RP0,1
.org 0x7EB4
    OR R0,R1 ; fat_commit.c:1943      OR R0,R1
.org 0x7EB6
    BEQ +6 ; fat_commit.c:1944      BEQ L_267
.org 0x7EB8
    LDI16 RP0,0x7204 ; fat_commit.c:1946      LDI16 RP0,0x7204
.org 0x7EBC
    JR +79 ; fat_commit.c:1947      JR L_234
.org 0x7EBE
    LDXI16 RP0,[RP3+6] ; fat_commit.c:1951      LDXI16 RP0,[RP3+6]
.org 0x7EC1
    PUSH16 RP0 ; fat_commit.c:1952      PUSH16 RP0
.org 0x7EC3
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1953      LDXI16 RP0,[RP3+8]
.org 0x7EC6
    PUSH16 RP0 ; fat_commit.c:1954      PUSH16 RP0
.org 0x7EC8
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1955      LDXI16 RP0,[RP3+8]
.org 0x7ECB
    PUSH16 RP0 ; fat_commit.c:1956      PUSH16 RP0
.org 0x7ECD
    LDI16 RP0,0x0000 ; fat_commit.c:1957      LDI16 RP0,0x0000
.org 0x7ED1
    PUSH16 RP0 ; fat_commit.c:1958      PUSH16 RP0
.org 0x7ED3
    CALL 0x7AC0 ; fat_commit.c:1959      CALL fn_entry_22
.org 0x7ED6
    ADJSP +8 ; fat_commit.c:1960      ADJSP +8
.org 0x7ED8
    STXI16 [RP3+4],RP0 ; fat_commit.c:1961      STXI16 [RP3+4],RP0
.org 0x7EDB
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1962      LDXI16 RP0,[RP3+4]
.org 0x7EDE
    OR R0,R1 ; fat_commit.c:1963      OR R0,R1
.org 0x7EE0
    BEQ +5 ; fat_commit.c:1964      BEQ L_271
.org 0x7EE2
    LDXI16 RP0,[RP3+4] ; fat_commit.c:1966      LDXI16 RP0,[RP3+4]
.org 0x7EE5
    JR +38 ; fat_commit.c:1967      JR L_234
.org 0x7EE7
    LDXI16 RP0,[RP3+8] ; fat_commit.c:1970      LDXI16 RP0,[RP3+8]
.org 0x7EEA
    STXI16 [RP3+6],RP0 ; fat_commit.c:1971      STXI16 [RP3+6],RP0
.org 0x7EED
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1975      LDXI16 RP0,[RP3+0]
.org 0x7EF0
    INC16 RP0 ; fat_commit.c:1976      INC16 RP0
.org 0x7EF2
    STXI16 [RP3+0],RP0 ; fat_commit.c:1977      STXI16 [RP3+0],RP0
.org 0x7EF5
    LDXI16 RP0,[RP3+0] ; fat_commit.c:1979      LDXI16 RP0,[RP3+0]
.org 0x7EF8
    LDI16 RP1,0x0009 ; fat_commit.c:1980      LDI16 RP1,0x0009
.org 0x7EFC
    CMP16 RP0,RP1 ; fat_commit.c:1981      CMP16 RP0,RP1
.org 0x7EFE
    BHS +3 ; fat_commit.c:1982      BHS +3
.org 0x7F00
    JMP 0x7D75 ; fat_commit.c:1983      JMP L_244
.org 0x7F03
    LDI16 RP0,0x0000 ; fat_commit.c:1987      LDI16 RP0,0x0000
.org 0x7F07
    JR +4 ; fat_commit.c:1988      JR L_234
.org 0x7F09
    LDI16 RP0,0x0000 ; fat_commit.c:1990      LDI16 RP0,0
.org 0x7F0D
    LDI16 RP1,0x000E ; fat_commit.c:1992      LDI16 RP1,14
.org 0x7F11
    ADD16 RP3,RP1 ; fat_commit.c:1993      ADD16 RP3,RP1
.org 0x7F13
    RET ; fat_commit.c:1994      RET
.org 0x7F14
    HALT ; fat_commit.c:1996      HALT
.org 0x7F15
    JR -3 ; fat_commit.c:1997      JR __frame_fault
.org 0x7F17
    LDI16 RP2,0x0000 ; fat_commit.c:2000      LDI16 RP2,0
.org 0x7F1B
    SHR R3 ; fat_commit.c:2002      SHR R3
.org 0x7F1D
    RCR R2 ; fat_commit.c:2003      RCR R2
.org 0x7F1F
    BCC +2 ; fat_commit.c:2004      BCC __mul_next
.org 0x7F21
    ADD16 RP2,RP0 ; fat_commit.c:2005      ADD16 RP2,RP0
.org 0x7F23
    ADD16 RP0,RP0 ; fat_commit.c:2007      ADD16 RP0,RP0
.org 0x7F25
    TEST R3,R3 ; fat_commit.c:2008      TEST R3,R3
.org 0x7F27
    BNE -14 ; fat_commit.c:2009      BNE __mul_loop
.org 0x7F29
    TEST R2,R2 ; fat_commit.c:2010      TEST R2,R2
.org 0x7F2B
    BNE -18 ; fat_commit.c:2011      BNE __mul_loop
.org 0x7F2D
    MOV16 RP0,RP2 ; fat_commit.c:2012      MOV16 RP0,RP2
.org 0x7F2F
    RET ; fat_commit.c:2013      RET
