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
    LDI16 RP2,0x0220 ; LDI16 RP2,544
.org 0x1055
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1057
    INC16 RP0 ; INC16 RP0
.org 0x1059
    DEC16 RP2 ; DEC16 RP2
.org 0x105B
    BNE -8 ; BNE __clear
.org 0x105D
    CALL 0x1069 ; CALL 4201
.org 0x1060
    CALL 0x1BA0 ; CALL 7072
.org 0x1063
    CALL 0x117E ; CALL 4478
.org 0x1066
    HALT ; HALT
.org 0x1067
    JR -3 ; JR __stop
.org 0x1069
    LDI16 RP0,0x8210 ; bios-dashboard.c:34      LDI16 RP0,g_ship_512
.org 0x106D
    LDI16 RP1,0x1B80 ; bios-dashboard.c:35      LDI16 RP1,init_0
.org 0x1071
    LDI16 RP2,0x0020 ; bios-dashboard.c:36      LDI16 RP2,32
.org 0x1075
    PUSH16 RP3 ; bios-dashboard.c:37      PUSH16 RP3
.org 0x1077
    LDX R6,[RP1] ; bios-dashboard.c:39      LDX R6,[RP1]
.org 0x1079
    STX [RP0],R6 ; bios-dashboard.c:40      STX [RP0],R6
.org 0x107B
    INC16 RP0 ; bios-dashboard.c:41      INC16 RP0
.org 0x107D
    INC16 RP1 ; bios-dashboard.c:42      INC16 RP1
.org 0x107F
    DEC16 RP2 ; bios-dashboard.c:43      DEC16 RP2
.org 0x1081
    BNE -12 ; bios-dashboard.c:44      BNE L_1
.org 0x1083
    POP16 RP3 ; bios-dashboard.c:45      POP16 RP3
.org 0x1085
    RET ; bios-dashboard.c:46      RET
.org 0x1086
    LDI16 RP1,0x000F ; bios-dashboard.c:50      LDI16 RP1,15
.org 0x108A
    SUB16 RP3,RP1 ; bios-dashboard.c:51      SUB16 RP3,RP1
.org 0x108C
    LDI16 RP1,0xA000 ; bios-dashboard.c:52      LDI16 RP1,0xA000
.org 0x1090
    CMP16 RP3,RP1 ; bios-dashboard.c:53      CMP16 RP3,RP1
.org 0x1092
    BHS +3 ; bios-dashboard.c:54      BHS +3
.org 0x1094
    JMP 0x1A1B ; bios-dashboard.c:55      JMP __frame_fault
.org 0x1097
    LDS16 RP0,[SP+6] ; bios-dashboard.c:56      LDS16 RP0,[SP+6]
.org 0x109A
    STXI16 [RP3+0],RP0 ; bios-dashboard.c:57      STXI16 [RP3+0],RP0
.org 0x109D
    LDS16 RP0,[SP+4] ; bios-dashboard.c:58      LDS16 RP0,[SP+4]
.org 0x10A0
    STXI16 [RP3+2],RP0 ; bios-dashboard.c:59      STXI16 [RP3+2],RP0
.org 0x10A3
    LDS16 RP0,[SP+2] ; bios-dashboard.c:60      LDS16 RP0,[SP+2]
.org 0x10A6
    STXI16 [RP3+4],RP0 ; bios-dashboard.c:61      STXI16 [RP3+4],RP0
.org 0x10A9
    LDI16 RP0,0x0000 ; bios-dashboard.c:67      LDI16 RP0,0x0000
.org 0x10AD
    STXI16 [RP3+11],RP0 ; bios-dashboard.c:68      STXI16 [RP3+11],RP0
.org 0x10B0
    LDXI16 RP0,[RP3+11] ; bios-dashboard.c:70      LDXI16 RP0,[RP3+11]
.org 0x10B3
    LDI16 RP1,0x0004 ; bios-dashboard.c:71      LDI16 RP1,0x0004
.org 0x10B7
    CMP16 RP0,RP1 ; bios-dashboard.c:72      CMP16 RP0,RP1
.org 0x10B9
    BLO +3 ; bios-dashboard.c:73      BLO +3
.org 0x10BB
    JMP 0x113D ; bios-dashboard.c:74      JMP L_11
.org 0x10BE
    LDXI16 RP0,[RP3+4] ; bios-dashboard.c:75      LDXI16 RP0,[RP3+4]
.org 0x10C1
    LDI16 RP1,0x000C ; bios-dashboard.c:76      LDI16 RP1,0x000C
.org 0x10C5
    ANDI R2,0x0F ; bios-dashboard.c:77      ANDI R2,15
.org 0x10C8
    BEQ +8 ; bios-dashboard.c:78      BEQ L_14
.org 0x10CA
    SHR R1 ; bios-dashboard.c:80      SHR R1
.org 0x10CC
    RCR R0 ; bios-dashboard.c:81      RCR R0
.org 0x10CE
    DEC R2 ; bios-dashboard.c:82      DEC R2
.org 0x10D0
    BNE -8 ; bios-dashboard.c:83      BNE L_13
.org 0x10D2
    LDI16 RP1,0x000F ; bios-dashboard.c:85      LDI16 RP1,0x000F
.org 0x10D6
    AND R0,R2 ; bios-dashboard.c:86      AND R0,R2
.org 0x10D8
    AND R1,R3 ; bios-dashboard.c:87      AND R1,R3
.org 0x10DA
    STXI16 [RP3+13],RP0 ; bios-dashboard.c:88      STXI16 [RP3+13],RP0
.org 0x10DD
    LDI16 RP0,0x0006 ; bios-dashboard.c:89      LDI16 RP0,6
.org 0x10E1
    ADD16 RP0,RP3 ; bios-dashboard.c:90      ADD16 RP0,RP3
.org 0x10E3
    LDXI16 RP1,[RP3+11] ; bios-dashboard.c:91      LDXI16 RP1,[RP3+11]
.org 0x10E6
    ADD16 RP0,RP1 ; bios-dashboard.c:92      ADD16 RP0,RP1
.org 0x10E8
    PUSH16 RP0 ; bios-dashboard.c:93      PUSH16 RP0
.org 0x10EA
    LDXI16 RP0,[RP3+13] ; bios-dashboard.c:94      LDXI16 RP0,[RP3+13]
.org 0x10ED
    LDI16 RP1,0x000A ; bios-dashboard.c:95      LDI16 RP1,0x000A
.org 0x10F1
    CMP16 RP0,RP1 ; bios-dashboard.c:96      CMP16 RP0,RP1
.org 0x10F3
    BLO +3 ; bios-dashboard.c:97      BLO +3
.org 0x10F5
    JMP 0x1104 ; bios-dashboard.c:98      JMP L_15
.org 0x10F8
    LDI16 RP0,0x0030 ; bios-dashboard.c:99      LDI16 RP0,0x0030
.org 0x10FC
    LDXI16 RP1,[RP3+13] ; bios-dashboard.c:100      LDXI16 RP1,[RP3+13]
.org 0x10FF
    ADD16 RP0,RP1 ; bios-dashboard.c:101      ADD16 RP0,RP1
.org 0x1101
    JMP 0x110D ; bios-dashboard.c:102      JMP L_16
.org 0x1104
    LDI16 RP0,0x0037 ; bios-dashboard.c:104      LDI16 RP0,0x0037
.org 0x1108
    LDXI16 RP1,[RP3+13] ; bios-dashboard.c:105      LDXI16 RP1,[RP3+13]
.org 0x110B
    ADD16 RP0,RP1 ; bios-dashboard.c:106      ADD16 RP0,RP1
.org 0x110D
    LDI R1,0x00 ; bios-dashboard.c:108      LDI R1,0
.org 0x1110
    LDI R1,0x00 ; bios-dashboard.c:109      LDI R1,0
.org 0x1113
    POP16 RP1 ; bios-dashboard.c:110      POP16 RP1
.org 0x1115
    STX [RP1],R0 ; bios-dashboard.c:111      STX [RP1],R0
.org 0x1117
    LDXI16 RP0,[RP3+4] ; bios-dashboard.c:112      LDXI16 RP0,[RP3+4]
.org 0x111A
    LDI16 RP1,0x0004 ; bios-dashboard.c:113      LDI16 RP1,0x0004
.org 0x111E
    ANDI R2,0x0F ; bios-dashboard.c:114      ANDI R2,15
.org 0x1121
    BEQ +8 ; bios-dashboard.c:115      BEQ L_18
.org 0x1123
    SHL R0 ; bios-dashboard.c:117      SHL R0
.org 0x1125
    RCL R1 ; bios-dashboard.c:118      RCL R1
.org 0x1127
    DEC R2 ; bios-dashboard.c:119      DEC R2
.org 0x1129
    BNE -8 ; bios-dashboard.c:120      BNE L_17
.org 0x112B
    STXI16 [RP3+4],RP0 ; bios-dashboard.c:122      STXI16 [RP3+4],RP0
.org 0x112E
    LDXI16 RP0,[RP3+11] ; bios-dashboard.c:125      LDXI16 RP0,[RP3+11]
.org 0x1131
    MOV16 RP2,RP0 ; bios-dashboard.c:126      MOV16 RP2,RP0
.org 0x1133
    INC16 RP0 ; bios-dashboard.c:127      INC16 RP0
.org 0x1135
    STXI16 [RP3+11],RP0 ; bios-dashboard.c:128      STXI16 [RP3+11],RP0
.org 0x1138
    MOV16 RP0,RP2 ; bios-dashboard.c:129      MOV16 RP0,RP2
.org 0x113A
    JMP 0x10B0 ; bios-dashboard.c:130      JMP L_9
.org 0x113D
    LDI16 RP0,0x0006 ; bios-dashboard.c:134      LDI16 RP0,6
.org 0x1141
    ADD16 RP0,RP3 ; bios-dashboard.c:135      ADD16 RP0,RP3
.org 0x1143
    LDI16 RP1,0x0004 ; bios-dashboard.c:136      LDI16 RP1,0x0004
.org 0x1147
    ADD16 RP0,RP1 ; bios-dashboard.c:137      ADD16 RP0,RP1
.org 0x1149
    PUSH16 RP0 ; bios-dashboard.c:138      PUSH16 RP0
.org 0x114B
    LDI16 RP0,0x0000 ; bios-dashboard.c:139      LDI16 RP0,0x0000
.org 0x114F
    LDI R1,0x00 ; bios-dashboard.c:140      LDI R1,0
.org 0x1152
    POP16 RP1 ; bios-dashboard.c:141      POP16 RP1
.org 0x1154
    STX [RP1],R0 ; bios-dashboard.c:142      STX [RP1],R0
.org 0x1156
    LDXI16 RP0,[RP3+0] ; bios-dashboard.c:143      LDXI16 RP0,[RP3+0]
.org 0x1159
    PUSH16 RP0 ; bios-dashboard.c:144      PUSH16 RP0
.org 0x115B
    LDXI16 RP0,[RP3+2] ; bios-dashboard.c:145      LDXI16 RP0,[RP3+2]
.org 0x115E
    PUSH16 RP0 ; bios-dashboard.c:146      PUSH16 RP0
.org 0x1160
    LDI16 RP0,0x0001 ; bios-dashboard.c:147      LDI16 RP0,0x0001
.org 0x1164
    PUSH16 RP0 ; bios-dashboard.c:148      PUSH16 RP0
.org 0x1166
    LDI16 RP0,0x0006 ; bios-dashboard.c:149      LDI16 RP0,6
.org 0x116A
    ADD16 RP0,RP3 ; bios-dashboard.c:150      ADD16 RP0,RP3
.org 0x116C
    PUSH16 RP0 ; bios-dashboard.c:151      PUSH16 RP0
.org 0x116E
    CALL 0x0F94 ; bios-dashboard.c:152      CALL c_61686E385F746578745F7772697465
.org 0x1171
    ADJSP +8 ; bios-dashboard.c:153      ADJSP +8
.org 0x1173
    LDI16 RP0,0x0000 ; bios-dashboard.c:155      LDI16 RP0,0
.org 0x1177
    LDI16 RP1,0x000F ; bios-dashboard.c:157      LDI16 RP1,15
.org 0x117B
    ADD16 RP3,RP1 ; bios-dashboard.c:158      ADD16 RP3,RP1
.org 0x117D
    RET ; bios-dashboard.c:159      RET
.org 0x117E
    LDI16 RP1,0x0015 ; bios-dashboard.c:163      LDI16 RP1,21
.org 0x1182
    SUB16 RP3,RP1 ; bios-dashboard.c:164      SUB16 RP3,RP1
.org 0x1184
    LDI16 RP1,0xA000 ; bios-dashboard.c:165      LDI16 RP1,0xA000
.org 0x1188
    CMP16 RP3,RP1 ; bios-dashboard.c:166      CMP16 RP3,RP1
.org 0x118A
    BHS +3 ; bios-dashboard.c:167      BHS +3
.org 0x118C
    JMP 0x1A1B ; bios-dashboard.c:168      JMP __frame_fault
.org 0x118F
    LDI16 RP0,0x0000 ; bios-dashboard.c:175      LDI16 RP0,0x0000
.org 0x1193
    STXI16 [RP3+8],RP0 ; bios-dashboard.c:176      STXI16 [RP3+8],RP0
.org 0x1196
    LDI16 RP0,0x0000 ; bios-dashboard.c:179      LDI16 RP0,0x0000
.org 0x119A
    STXI16 [RP3+12],RP0 ; bios-dashboard.c:180      STXI16 [RP3+12],RP0
.org 0x119D
    LDI16 RP0,0x009C ; bios-dashboard.c:182      LDI16 RP0,0x009C
.org 0x11A1
    STXI16 [RP3+14],RP0 ; bios-dashboard.c:183      STXI16 [RP3+14],RP0
.org 0x11A4
    LDI16 RP0,0x00AC ; bios-dashboard.c:185      LDI16 RP0,0x00AC
.org 0x11A8
    STXI16 [RP3+16],RP0 ; bios-dashboard.c:186      STXI16 [RP3+16],RP0
.org 0x11AB
    LDI16 RP0,0x0000 ; bios-dashboard.c:188      LDI16 RP0,0x0000
.org 0x11AF
    STXI16 [RP3+18],RP0 ; bios-dashboard.c:189      STXI16 [RP3+18],RP0
.org 0x11B2
    LDI16 RP0,0x8000 ; bios-dashboard.c:193      LDI16 RP0,0x8000
.org 0x11B6
    PUSH16 RP0 ; bios-dashboard.c:194      PUSH16 RP0
.org 0x11B8
    LDI16 RP0,0x0005 ; bios-dashboard.c:195      LDI16 RP0,0x0005
.org 0x11BC
    LDI R1,0x00 ; bios-dashboard.c:196      LDI R1,0
.org 0x11BF
    POP16 RP1 ; bios-dashboard.c:197      POP16 RP1
.org 0x11C1
    STX [RP1],R0 ; bios-dashboard.c:198      STX [RP1],R0
.org 0x11C3
    CALL 0x0F91 ; bios-dashboard.c:200      CALL c_61686E385F746578745F7265736574
.org 0x11C6
    LDI16 RP0,0x0003 ; bios-dashboard.c:202      LDI16 RP0,0x0003
.org 0x11CA
    PUSH16 RP0 ; bios-dashboard.c:203      PUSH16 RP0
.org 0x11CC
    LDI16 RP0,0x0002 ; bios-dashboard.c:204      LDI16 RP0,0x0002
.org 0x11D0
    PUSH16 RP0 ; bios-dashboard.c:205      PUSH16 RP0
.org 0x11D2
    LDI16 RP0,0x0001 ; bios-dashboard.c:206      LDI16 RP0,0x0001
.org 0x11D6
    PUSH16 RP0 ; bios-dashboard.c:207      PUSH16 RP0
.org 0x11D8
    LDI16 RP0,0x1A1E ; bios-dashboard.c:208      LDI16 RP0,str_0
.org 0x11DC
    PUSH16 RP0 ; bios-dashboard.c:209      PUSH16 RP0
.org 0x11DE
    CALL 0x0F94 ; bios-dashboard.c:210      CALL c_61686E385F746578745F7772697465
.org 0x11E1
    ADJSP +8 ; bios-dashboard.c:211      ADJSP +8
.org 0x11E3
    LDI16 RP0,0x0003 ; bios-dashboard.c:213      LDI16 RP0,0x0003
.org 0x11E7
    PUSH16 RP0 ; bios-dashboard.c:214      PUSH16 RP0
.org 0x11E9
    LDI16 RP0,0x0004 ; bios-dashboard.c:215      LDI16 RP0,0x0004
.org 0x11ED
    PUSH16 RP0 ; bios-dashboard.c:216      PUSH16 RP0
.org 0x11EF
    LDI16 RP0,0x0000 ; bios-dashboard.c:217      LDI16 RP0,0x0000
.org 0x11F3
    PUSH16 RP0 ; bios-dashboard.c:218      PUSH16 RP0
.org 0x11F5
    LDI16 RP0,0x1A36 ; bios-dashboard.c:219      LDI16 RP0,str_1
.org 0x11F9
    PUSH16 RP0 ; bios-dashboard.c:220      PUSH16 RP0
.org 0x11FB
    CALL 0x0F94 ; bios-dashboard.c:221      CALL c_61686E385F746578745F7772697465
.org 0x11FE
    ADJSP +8 ; bios-dashboard.c:222      ADJSP +8
.org 0x1200
    LDI16 RP0,0x0003 ; bios-dashboard.c:224      LDI16 RP0,0x0003
.org 0x1204
    PUSH16 RP0 ; bios-dashboard.c:225      PUSH16 RP0
.org 0x1206
    LDI16 RP0,0x0005 ; bios-dashboard.c:226      LDI16 RP0,0x0005
.org 0x120A
    PUSH16 RP0 ; bios-dashboard.c:227      PUSH16 RP0
.org 0x120C
    LDI16 RP0,0x0001 ; bios-dashboard.c:228      LDI16 RP0,0x0001
.org 0x1210
    PUSH16 RP0 ; bios-dashboard.c:229      PUSH16 RP0
.org 0x1212
    LDI16 RP0,0x1A51 ; bios-dashboard.c:230      LDI16 RP0,str_2
.org 0x1216
    PUSH16 RP0 ; bios-dashboard.c:231      PUSH16 RP0
.org 0x1218
    CALL 0x0F94 ; bios-dashboard.c:232      CALL c_61686E385F746578745F7772697465
.org 0x121B
    ADJSP +8 ; bios-dashboard.c:233      ADJSP +8
.org 0x121D
    LDI16 RP0,0x0003 ; bios-dashboard.c:235      LDI16 RP0,0x0003
.org 0x1221
    PUSH16 RP0 ; bios-dashboard.c:236      PUSH16 RP0
.org 0x1223
    LDI16 RP0,0x0007 ; bios-dashboard.c:237      LDI16 RP0,0x0007
.org 0x1227
    PUSH16 RP0 ; bios-dashboard.c:238      PUSH16 RP0
.org 0x1229
    LDI16 RP0,0x0000 ; bios-dashboard.c:239      LDI16 RP0,0x0000
.org 0x122D
    PUSH16 RP0 ; bios-dashboard.c:240      PUSH16 RP0
.org 0x122F
    LDI16 RP0,0x1A74 ; bios-dashboard.c:241      LDI16 RP0,str_3
.org 0x1233
    PUSH16 RP0 ; bios-dashboard.c:242      PUSH16 RP0
.org 0x1235
    CALL 0x0F94 ; bios-dashboard.c:243      CALL c_61686E385F746578745F7772697465
.org 0x1238
    ADJSP +8 ; bios-dashboard.c:244      ADJSP +8
.org 0x123A
    LDI16 RP0,0x0016 ; bios-dashboard.c:246      LDI16 RP0,0x0016
.org 0x123E
    PUSH16 RP0 ; bios-dashboard.c:247      PUSH16 RP0
.org 0x1240
    LDI16 RP0,0x0007 ; bios-dashboard.c:248      LDI16 RP0,0x0007
.org 0x1244
    PUSH16 RP0 ; bios-dashboard.c:249      PUSH16 RP0
.org 0x1246
    CALL 0x0F88 ; bios-dashboard.c:250      CALL c_61686E385F62696F735F76657273696F6E
.org 0x1249
    PUSH16 RP0 ; bios-dashboard.c:251      PUSH16 RP0
.org 0x124B
    CALL 0x1086 ; bios-dashboard.c:252      CALL fn_hex_at_29
.org 0x124E
    ADJSP +6 ; bios-dashboard.c:253      ADJSP +6
.org 0x1250
    CALL 0x0F8B ; bios-dashboard.c:255      CALL c_61686E385F62616E6B5F636F756E74
.org 0x1253
    STXI16 [RP3+0],RP0 ; bios-dashboard.c:256      STXI16 [RP3+0],RP0
.org 0x1256
    LDI16 RP0,0x0003 ; bios-dashboard.c:258      LDI16 RP0,0x0003
.org 0x125A
    PUSH16 RP0 ; bios-dashboard.c:259      PUSH16 RP0
.org 0x125C
    LDI16 RP0,0x0008 ; bios-dashboard.c:260      LDI16 RP0,0x0008
.org 0x1260
    PUSH16 RP0 ; bios-dashboard.c:261      PUSH16 RP0
.org 0x1262
    LDI16 RP0,0x0000 ; bios-dashboard.c:262      LDI16 RP0,0x0000
.org 0x1266
    PUSH16 RP0 ; bios-dashboard.c:263      PUSH16 RP0
.org 0x1268
    LDI16 RP0,0x1A85 ; bios-dashboard.c:264      LDI16 RP0,str_4
.org 0x126C
    PUSH16 RP0 ; bios-dashboard.c:265      PUSH16 RP0
.org 0x126E
    CALL 0x0F94 ; bios-dashboard.c:266      CALL c_61686E385F746578745F7772697465
.org 0x1271
    ADJSP +8 ; bios-dashboard.c:267      ADJSP +8
.org 0x1273
    LDXI16 RP0,[RP3+0] ; bios-dashboard.c:269      LDXI16 RP0,[RP3+0]
.org 0x1276
    LDI16 RP1,0x0080 ; bios-dashboard.c:270      LDI16 RP1,0x0080
.org 0x127A
    CMP16 RP0,RP1 ; bios-dashboard.c:271      CMP16 RP0,RP1
.org 0x127C
    BEQ +3 ; bios-dashboard.c:272      BEQ +3
.org 0x127E
    JMP 0x12A1 ; bios-dashboard.c:273      JMP L_33
.org 0x1281
    LDI16 RP0,0x0016 ; bios-dashboard.c:274      LDI16 RP0,0x0016
.org 0x1285
    PUSH16 RP0 ; bios-dashboard.c:275      PUSH16 RP0
.org 0x1287
    LDI16 RP0,0x0008 ; bios-dashboard.c:276      LDI16 RP0,0x0008
.org 0x128B
    PUSH16 RP0 ; bios-dashboard.c:277      PUSH16 RP0
.org 0x128D
    LDI16 RP0,0x0001 ; bios-dashboard.c:278      LDI16 RP0,0x0001
.org 0x1291
    PUSH16 RP0 ; bios-dashboard.c:279      PUSH16 RP0
.org 0x1293
    LDI16 RP0,0x1A8F ; bios-dashboard.c:280      LDI16 RP0,str_5
.org 0x1297
    PUSH16 RP0 ; bios-dashboard.c:281      PUSH16 RP0
.org 0x1299
    CALL 0x0F94 ; bios-dashboard.c:282      CALL c_61686E385F746578745F7772697465
.org 0x129C
    ADJSP +8 ; bios-dashboard.c:283      ADJSP +8
.org 0x129E
    JMP 0x12BE ; bios-dashboard.c:284      JMP L_34
.org 0x12A1
    LDI16 RP0,0x0016 ; bios-dashboard.c:287      LDI16 RP0,0x0016
.org 0x12A5
    PUSH16 RP0 ; bios-dashboard.c:288      PUSH16 RP0
.org 0x12A7
    LDI16 RP0,0x0008 ; bios-dashboard.c:289      LDI16 RP0,0x0008
.org 0x12AB
    PUSH16 RP0 ; bios-dashboard.c:290      PUSH16 RP0
.org 0x12AD
    LDI16 RP0,0x0001 ; bios-dashboard.c:291      LDI16 RP0,0x0001
.org 0x12B1
    PUSH16 RP0 ; bios-dashboard.c:292      PUSH16 RP0
.org 0x12B3
    LDI16 RP0,0x1A97 ; bios-dashboard.c:293      LDI16 RP0,str_6
.org 0x12B7
    PUSH16 RP0 ; bios-dashboard.c:294      PUSH16 RP0
.org 0x12B9
    CALL 0x0F94 ; bios-dashboard.c:295      CALL c_61686E385F746578745F7772697465
.org 0x12BC
    ADJSP +8 ; bios-dashboard.c:296      ADJSP +8
.org 0x12BE
    CALL 0x0FB2 ; bios-dashboard.c:299      CALL c_61686E385F62616E6B5F63757272656E74
.org 0x12C1
    STXI16 [RP3+2],RP0 ; bios-dashboard.c:300      STXI16 [RP3+2],RP0
.org 0x12C4
    LDXI16 RP0,[RP3+0] ; bios-dashboard.c:301      LDXI16 RP0,[RP3+0]
.org 0x12C7
    DEC16 RP0 ; bios-dashboard.c:302      DEC16 RP0
.org 0x12C9
    PUSH16 RP0 ; bios-dashboard.c:303      PUSH16 RP0
.org 0x12CB
    CALL 0x0F8E ; bios-dashboard.c:304      CALL c_61686E385F62616E6B5F73656C656374
.org 0x12CE
    ADJSP +2 ; bios-dashboard.c:305      ADJSP +2
.org 0x12D0
    STXI16 [RP3+4],RP0 ; bios-dashboard.c:306      STXI16 [RP3+4],RP0
.org 0x12D3
    LDI16 RP0,0xE000 ; bios-dashboard.c:308      LDI16 RP0,0xE000
.org 0x12D7
    LDX R0,[RP0] ; bios-dashboard.c:309      LDX R0,[RP0]
.org 0x12D9
    LDI R1,0x00 ; bios-dashboard.c:310      LDI R1,0
.org 0x12DC
    LDI R1,0x00 ; bios-dashboard.c:311      LDI R1,0
.org 0x12DF
    STXI [RP3+20],R0 ; bios-dashboard.c:312      STXI [RP3+20],R0
.org 0x12E2
    LDI16 RP0,0xE000 ; bios-dashboard.c:314      LDI16 RP0,0xE000
.org 0x12E6
    PUSH16 RP0 ; bios-dashboard.c:315      PUSH16 RP0
.org 0x12E8
    LDI16 RP0,0x005A ; bios-dashboard.c:316      LDI16 RP0,0x005A
.org 0x12EC
    LDI R1,0x00 ; bios-dashboard.c:317      LDI R1,0
.org 0x12EF
    POP16 RP1 ; bios-dashboard.c:318      POP16 RP1
.org 0x12F1
    STX [RP1],R0 ; bios-dashboard.c:319      STX [RP1],R0
.org 0x12F3
    LDXI16 RP0,[RP3+4] ; bios-dashboard.c:321      LDXI16 RP0,[RP3+4]
.org 0x12F6
    LDI16 RP1,0x0000 ; bios-dashboard.c:322      LDI16 RP1,0x0000
.org 0x12FA
    CMP16 RP0,RP1 ; bios-dashboard.c:323      CMP16 RP0,RP1
.org 0x12FC
    BEQ +3 ; bios-dashboard.c:324      BEQ +3
.org 0x12FE
    JMP 0x1327 ; bios-dashboard.c:325      JMP L_37
.org 0x1301
    LDI16 RP0,0xE000 ; bios-dashboard.c:326      LDI16 RP0,0xE000
.org 0x1305
    LDX R0,[RP0] ; bios-dashboard.c:327      LDX R0,[RP0]
.org 0x1307
    LDI R1,0x00 ; bios-dashboard.c:328      LDI R1,0
.org 0x130A
    LDI16 RP1,0x005A ; bios-dashboard.c:329      LDI16 RP1,0x005A
.org 0x130E
    CMP16 RP0,RP1 ; bios-dashboard.c:330      CMP16 RP0,RP1
.org 0x1310
    LDI16 RP0,0x0001 ; bios-dashboard.c:331      LDI16 RP0,1
.org 0x1314
    BEQ +4 ; bios-dashboard.c:332      BEQ +4
.org 0x1316
    LDI16 RP0,0x0000 ; bios-dashboard.c:333      LDI16 RP0,0
.org 0x131A
    OR R0,R1 ; bios-dashboard.c:334      OR R0,R1
.org 0x131C
    LDI16 RP0,0x0000 ; bios-dashboard.c:335      LDI16 RP0,0
.org 0x1320
    BEQ +2 ; bios-dashboard.c:336      BEQ +2
.org 0x1322
    INC16 RP0 ; bios-dashboard.c:337      INC16 RP0
.org 0x1324
    JMP 0x132B ; bios-dashboard.c:338      JMP L_38
.org 0x1327
    LDI16 RP0,0x0000 ; bios-dashboard.c:340      LDI16 RP0,0
.org 0x132B
    OR R0,R1 ; bios-dashboard.c:342      OR R0,R1
.org 0x132D
    BNE +3 ; bios-dashboard.c:343      BNE +3
.org 0x132F
    JMP 0x1352 ; bios-dashboard.c:344      JMP L_35
.org 0x1332
    LDI16 RP0,0x0003 ; bios-dashboard.c:345      LDI16 RP0,0x0003
.org 0x1336
    PUSH16 RP0 ; bios-dashboard.c:346      PUSH16 RP0
.org 0x1338
    LDI16 RP0,0x0009 ; bios-dashboard.c:347      LDI16 RP0,0x0009
.org 0x133C
    PUSH16 RP0 ; bios-dashboard.c:348      PUSH16 RP0
.org 0x133E
    LDI16 RP0,0x0001 ; bios-dashboard.c:349      LDI16 RP0,0x0001
.org 0x1342
    PUSH16 RP0 ; bios-dashboard.c:350      PUSH16 RP0
.org 0x1344
    LDI16 RP0,0x1A9D ; bios-dashboard.c:351      LDI16 RP0,str_7
.org 0x1348
    PUSH16 RP0 ; bios-dashboard.c:352      PUSH16 RP0
.org 0x134A
    CALL 0x0F94 ; bios-dashboard.c:353      CALL c_61686E385F746578745F7772697465
.org 0x134D
    ADJSP +8 ; bios-dashboard.c:354      ADJSP +8
.org 0x134F
    JMP 0x136F ; bios-dashboard.c:355      JMP L_36
.org 0x1352
    LDI16 RP0,0x0003 ; bios-dashboard.c:358      LDI16 RP0,0x0003
.org 0x1356
    PUSH16 RP0 ; bios-dashboard.c:359      PUSH16 RP0
.org 0x1358
    LDI16 RP0,0x0009 ; bios-dashboard.c:360      LDI16 RP0,0x0009
.org 0x135C
    PUSH16 RP0 ; bios-dashboard.c:361      PUSH16 RP0
.org 0x135E
    LDI16 RP0,0x0002 ; bios-dashboard.c:362      LDI16 RP0,0x0002
.org 0x1362
    PUSH16 RP0 ; bios-dashboard.c:363      PUSH16 RP0
.org 0x1364
    LDI16 RP0,0x1AB7 ; bios-dashboard.c:364      LDI16 RP0,str_8
.org 0x1368
    PUSH16 RP0 ; bios-dashboard.c:365      PUSH16 RP0
.org 0x136A
    CALL 0x0F94 ; bios-dashboard.c:366      CALL c_61686E385F746578745F7772697465
.org 0x136D
    ADJSP +8 ; bios-dashboard.c:367      ADJSP +8
.org 0x136F
    LDI16 RP0,0xE000 ; bios-dashboard.c:370      LDI16 RP0,0xE000
.org 0x1373
    PUSH16 RP0 ; bios-dashboard.c:371      PUSH16 RP0
.org 0x1375
    LDXI R0,[RP3+20] ; bios-dashboard.c:372      LDXI R0,[RP3+20]
.org 0x1378
    LDI R1,0x00 ; bios-dashboard.c:373      LDI R1,0
.org 0x137B
    LDI R1,0x00 ; bios-dashboard.c:374      LDI R1,0
.org 0x137E
    POP16 RP1 ; bios-dashboard.c:375      POP16 RP1
.org 0x1380
    STX [RP1],R0 ; bios-dashboard.c:376      STX [RP1],R0
.org 0x1382
    LDXI16 RP0,[RP3+2] ; bios-dashboard.c:377      LDXI16 RP0,[RP3+2]
.org 0x1385
    PUSH16 RP0 ; bios-dashboard.c:378      PUSH16 RP0
.org 0x1387
    CALL 0x0F8E ; bios-dashboard.c:379      CALL c_61686E385F62616E6B5F73656C656374
.org 0x138A
    ADJSP +2 ; bios-dashboard.c:380      ADJSP +2
.org 0x138C
    LDI16 RP0,0x0001 ; bios-dashboard.c:382      LDI16 RP0,0x0001
.org 0x1390
    PUSH16 RP0 ; bios-dashboard.c:383      PUSH16 RP0
.org 0x1392
    LDI16 RP0,0x0000 ; bios-dashboard.c:384      LDI16 RP0,0x0000
.org 0x1396
    PUSH16 RP0 ; bios-dashboard.c:385      PUSH16 RP0
.org 0x1398
    LDI16 RP0,0x8010 ; bios-dashboard.c:386      LDI16 RP0,g_sector_0
.org 0x139C
    PUSH16 RP0 ; bios-dashboard.c:387      PUSH16 RP0
.org 0x139E
    CALL 0x0FA6 ; bios-dashboard.c:388      CALL c_61686E385F73645F72656164
.org 0x13A1
    ADJSP +6 ; bios-dashboard.c:389      ADJSP +6
.org 0x13A3
    STXI16 [RP3+4],RP0 ; bios-dashboard.c:390      STXI16 [RP3+4],RP0
.org 0x13A6
    LDXI16 RP0,[RP3+4] ; bios-dashboard.c:392      LDXI16 RP0,[RP3+4]
.org 0x13A9
    LDI16 RP1,0x0000 ; bios-dashboard.c:393      LDI16 RP1,0x0000
.org 0x13AD
    CMP16 RP0,RP1 ; bios-dashboard.c:394      CMP16 RP0,RP1
.org 0x13AF
    BEQ +3 ; bios-dashboard.c:395      BEQ +3
.org 0x13B1
    JMP 0x13DA ; bios-dashboard.c:396      JMP L_47
.org 0x13B4
    LDI16 RP0,0x8010 ; bios-dashboard.c:397      LDI16 RP0,g_sector_0
.org 0x13B8
    LDX R0,[RP0] ; bios-dashboard.c:398      LDX R0,[RP0]
.org 0x13BA
    LDI R1,0x00 ; bios-dashboard.c:399      LDI R1,0
.org 0x13BD
    LDI16 RP1,0x0041 ; bios-dashboard.c:400      LDI16 RP1,0x0041
.org 0x13C1
    CMP16 RP0,RP1 ; bios-dashboard.c:401      CMP16 RP0,RP1
.org 0x13C3
    LDI16 RP0,0x0001 ; bios-dashboard.c:402      LDI16 RP0,1
.org 0x13C7
    BEQ +4 ; bios-dashboard.c:403      BEQ +4
.org 0x13C9
    LDI16 RP0,0x0000 ; bios-dashboard.c:404      LDI16 RP0,0
.org 0x13CD
    OR R0,R1 ; bios-dashboard.c:405      OR R0,R1
.org 0x13CF
    LDI16 RP0,0x0000 ; bios-dashboard.c:406      LDI16 RP0,0
.org 0x13D3
    BEQ +2 ; bios-dashboard.c:407      BEQ +2
.org 0x13D5
    INC16 RP0 ; bios-dashboard.c:408      INC16 RP0
.org 0x13D7
    JMP 0x13DE ; bios-dashboard.c:409      JMP L_48
.org 0x13DA
    LDI16 RP0,0x0000 ; bios-dashboard.c:411      LDI16 RP0,0
.org 0x13DE
    OR R0,R1 ; bios-dashboard.c:413      OR R0,R1
.org 0x13E0
    BNE +3 ; bios-dashboard.c:414      BNE +3
.org 0x13E2
    JMP 0x140D ; bios-dashboard.c:415      JMP L_45
.org 0x13E5
    LDI16 RP0,0x8010 ; bios-dashboard.c:416      LDI16 RP0,g_sector_0
.org 0x13E9
    INC16 RP0 ; bios-dashboard.c:417      INC16 RP0
.org 0x13EB
    LDX R0,[RP0] ; bios-dashboard.c:418      LDX R0,[RP0]
.org 0x13ED
    LDI R1,0x00 ; bios-dashboard.c:419      LDI R1,0
.org 0x13F0
    LDI16 RP1,0x0038 ; bios-dashboard.c:420      LDI16 RP1,0x0038
.org 0x13F4
    CMP16 RP0,RP1 ; bios-dashboard.c:421      CMP16 RP0,RP1
.org 0x13F6
    LDI16 RP0,0x0001 ; bios-dashboard.c:422      LDI16 RP0,1
.org 0x13FA
    BEQ +4 ; bios-dashboard.c:423      BEQ +4
.org 0x13FC
    LDI16 RP0,0x0000 ; bios-dashboard.c:424      LDI16 RP0,0
.org 0x1400
    OR R0,R1 ; bios-dashboard.c:425      OR R0,R1
.org 0x1402
    LDI16 RP0,0x0000 ; bios-dashboard.c:426      LDI16 RP0,0
.org 0x1406
    BEQ +2 ; bios-dashboard.c:427      BEQ +2
.org 0x1408
    INC16 RP0 ; bios-dashboard.c:428      INC16 RP0
.org 0x140A
    JMP 0x1411 ; bios-dashboard.c:429      JMP L_46
.org 0x140D
    LDI16 RP0,0x0000 ; bios-dashboard.c:431      LDI16 RP0,0
.org 0x1411
    OR R0,R1 ; bios-dashboard.c:433      OR R0,R1
.org 0x1413
    BNE +3 ; bios-dashboard.c:434      BNE +3
.org 0x1415
    JMP 0x1442 ; bios-dashboard.c:435      JMP L_43
.org 0x1418
    LDI16 RP0,0x8010 ; bios-dashboard.c:436      LDI16 RP0,g_sector_0
.org 0x141C
    INC16 RP0 ; bios-dashboard.c:437      INC16 RP0
.org 0x141E
    INC16 RP0 ; bios-dashboard.c:438      INC16 RP0
.org 0x1420
    LDX R0,[RP0] ; bios-dashboard.c:439      LDX R0,[RP0]
.org 0x1422
    LDI R1,0x00 ; bios-dashboard.c:440      LDI R1,0
.org 0x1425
    LDI16 RP1,0x0042 ; bios-dashboard.c:441      LDI16 RP1,0x0042
.org 0x1429
    CMP16 RP0,RP1 ; bios-dashboard.c:442      CMP16 RP0,RP1
.org 0x142B
    LDI16 RP0,0x0001 ; bios-dashboard.c:443      LDI16 RP0,1
.org 0x142F
    BEQ +4 ; bios-dashboard.c:444      BEQ +4
.org 0x1431
    LDI16 RP0,0x0000 ; bios-dashboard.c:445      LDI16 RP0,0
.org 0x1435
    OR R0,R1 ; bios-dashboard.c:446      OR R0,R1
.org 0x1437
    LDI16 RP0,0x0000 ; bios-dashboard.c:447      LDI16 RP0,0
.org 0x143B
    BEQ +2 ; bios-dashboard.c:448      BEQ +2
.org 0x143D
    INC16 RP0 ; bios-dashboard.c:449      INC16 RP0
.org 0x143F
    JMP 0x1446 ; bios-dashboard.c:450      JMP L_44
.org 0x1442
    LDI16 RP0,0x0000 ; bios-dashboard.c:452      LDI16 RP0,0
.org 0x1446
    OR R0,R1 ; bios-dashboard.c:454      OR R0,R1
.org 0x1448
    BNE +3 ; bios-dashboard.c:455      BNE +3
.org 0x144A
    JMP 0x1479 ; bios-dashboard.c:456      JMP L_41
.org 0x144D
    LDI16 RP0,0x8010 ; bios-dashboard.c:457      LDI16 RP0,g_sector_0
.org 0x1451
    LDI16 RP1,0x0003 ; bios-dashboard.c:458      LDI16 RP1,0x0003
.org 0x1455
    ADD16 RP0,RP1 ; bios-dashboard.c:459      ADD16 RP0,RP1
.org 0x1457
    LDX R0,[RP0] ; bios-dashboard.c:460      LDX R0,[RP0]
.org 0x1459
    LDI R1,0x00 ; bios-dashboard.c:461      LDI R1,0
.org 0x145C
    LDI16 RP1,0x0031 ; bios-dashboard.c:462      LDI16 RP1,0x0031
.org 0x1460
    CMP16 RP0,RP1 ; bios-dashboard.c:463      CMP16 RP0,RP1
.org 0x1462
    LDI16 RP0,0x0001 ; bios-dashboard.c:464      LDI16 RP0,1
.org 0x1466
    BEQ +4 ; bios-dashboard.c:465      BEQ +4
.org 0x1468
    LDI16 RP0,0x0000 ; bios-dashboard.c:466      LDI16 RP0,0
.org 0x146C
    OR R0,R1 ; bios-dashboard.c:467      OR R0,R1
.org 0x146E
    LDI16 RP0,0x0000 ; bios-dashboard.c:468      LDI16 RP0,0
.org 0x1472
    BEQ +2 ; bios-dashboard.c:469      BEQ +2
.org 0x1474
    INC16 RP0 ; bios-dashboard.c:470      INC16 RP0
.org 0x1476
    JMP 0x147D ; bios-dashboard.c:471      JMP L_42
.org 0x1479
    LDI16 RP0,0x0000 ; bios-dashboard.c:473      LDI16 RP0,0
.org 0x147D
    OR R0,R1 ; bios-dashboard.c:475      OR R0,R1
.org 0x147F
    BNE +3 ; bios-dashboard.c:476      BNE +3
.org 0x1481
    JMP 0x14A4 ; bios-dashboard.c:477      JMP L_39
.org 0x1484
    LDI16 RP0,0x0003 ; bios-dashboard.c:479      LDI16 RP0,0x0003
.org 0x1488
    PUSH16 RP0 ; bios-dashboard.c:480      PUSH16 RP0
.org 0x148A
    LDI16 RP0,0x000B ; bios-dashboard.c:481      LDI16 RP0,0x000B
.org 0x148E
    PUSH16 RP0 ; bios-dashboard.c:482      PUSH16 RP0
.org 0x1490
    LDI16 RP0,0x0001 ; bios-dashboard.c:483      LDI16 RP0,0x0001
.org 0x1494
    PUSH16 RP0 ; bios-dashboard.c:484      PUSH16 RP0
.org 0x1496
    LDI16 RP0,0x1AC8 ; bios-dashboard.c:485      LDI16 RP0,str_9
.org 0x149A
    PUSH16 RP0 ; bios-dashboard.c:486      PUSH16 RP0
.org 0x149C
    CALL 0x0F94 ; bios-dashboard.c:487      CALL c_61686E385F746578745F7772697465
.org 0x149F
    ADJSP +8 ; bios-dashboard.c:488      ADJSP +8
.org 0x14A1
    JMP 0x14C1 ; bios-dashboard.c:489      JMP L_40
.org 0x14A4
    LDI16 RP0,0x0003 ; bios-dashboard.c:492      LDI16 RP0,0x0003
.org 0x14A8
    PUSH16 RP0 ; bios-dashboard.c:493      PUSH16 RP0
.org 0x14AA
    LDI16 RP0,0x000B ; bios-dashboard.c:494      LDI16 RP0,0x000B
.org 0x14AE
    PUSH16 RP0 ; bios-dashboard.c:495      PUSH16 RP0
.org 0x14B0
    LDI16 RP0,0x0002 ; bios-dashboard.c:496      LDI16 RP0,0x0002
.org 0x14B4
    PUSH16 RP0 ; bios-dashboard.c:497      PUSH16 RP0
.org 0x14B6
    LDI16 RP0,0x1ADC ; bios-dashboard.c:498      LDI16 RP0,str_10
.org 0x14BA
    PUSH16 RP0 ; bios-dashboard.c:499      PUSH16 RP0
.org 0x14BC
    CALL 0x0F94 ; bios-dashboard.c:500      CALL c_61686E385F746578745F7772697465
.org 0x14BF
    ADJSP +8 ; bios-dashboard.c:501      ADJSP +8
.org 0x14C1
    LDI16 RP0,0x0003 ; bios-dashboard.c:504      LDI16 RP0,0x0003
.org 0x14C5
    PUSH16 RP0 ; bios-dashboard.c:505      PUSH16 RP0
.org 0x14C7
    LDI16 RP0,0x000C ; bios-dashboard.c:506      LDI16 RP0,0x000C
.org 0x14CB
    PUSH16 RP0 ; bios-dashboard.c:507      PUSH16 RP0
.org 0x14CD
    LDI16 RP0,0x0000 ; bios-dashboard.c:508      LDI16 RP0,0x0000
.org 0x14D1
    PUSH16 RP0 ; bios-dashboard.c:509      PUSH16 RP0
.org 0x14D3
    LDI16 RP0,0x1AEB ; bios-dashboard.c:510      LDI16 RP0,str_11
.org 0x14D7
    PUSH16 RP0 ; bios-dashboard.c:511      PUSH16 RP0
.org 0x14D9
    CALL 0x0F94 ; bios-dashboard.c:512      CALL c_61686E385F746578745F7772697465
.org 0x14DC
    ADJSP +8 ; bios-dashboard.c:513      ADJSP +8
.org 0x14DE
    LDI16 RP0,0x0016 ; bios-dashboard.c:515      LDI16 RP0,0x0016
.org 0x14E2
    PUSH16 RP0 ; bios-dashboard.c:516      PUSH16 RP0
.org 0x14E4
    LDI16 RP0,0x000C ; bios-dashboard.c:517      LDI16 RP0,0x000C
.org 0x14E8
    PUSH16 RP0 ; bios-dashboard.c:518      PUSH16 RP0
.org 0x14EA
    LDI16 RP0,0x0000 ; bios-dashboard.c:519      LDI16 RP0,0x0000
.org 0x14EE
    PUSH16 RP0 ; bios-dashboard.c:520      PUSH16 RP0
.org 0x14F0
    CALL 0x0FAC ; bios-dashboard.c:521      CALL c_61686E385F73645F6361706163697479
.org 0x14F3
    ADJSP +2 ; bios-dashboard.c:522      ADJSP +2
.org 0x14F5
    PUSH16 RP0 ; bios-dashboard.c:523      PUSH16 RP0
.org 0x14F7
    CALL 0x1086 ; bios-dashboard.c:524      CALL fn_hex_at_29
.org 0x14FA
    ADJSP +6 ; bios-dashboard.c:525      ADJSP +6
.org 0x14FC
    LDI16 RP0,0x0003 ; bios-dashboard.c:527      LDI16 RP0,0x0003
.org 0x1500
    PUSH16 RP0 ; bios-dashboard.c:528      PUSH16 RP0
.org 0x1502
    LDI16 RP0,0x000E ; bios-dashboard.c:529      LDI16 RP0,0x000E
.org 0x1506
    PUSH16 RP0 ; bios-dashboard.c:530      PUSH16 RP0
.org 0x1508
    LDI16 RP0,0x0000 ; bios-dashboard.c:531      LDI16 RP0,0x0000
.org 0x150C
    PUSH16 RP0 ; bios-dashboard.c:532      PUSH16 RP0
.org 0x150E
    LDI16 RP0,0x1AFC ; bios-dashboard.c:533      LDI16 RP0,str_12
.org 0x1512
    PUSH16 RP0 ; bios-dashboard.c:534      PUSH16 RP0
.org 0x1514
    CALL 0x0F94 ; bios-dashboard.c:535      CALL c_61686E385F746578745F7772697465
.org 0x1517
    ADJSP +8 ; bios-dashboard.c:536      ADJSP +8
.org 0x1519
    LDI16 RP0,0x0003 ; bios-dashboard.c:538      LDI16 RP0,0x0003
.org 0x151D
    PUSH16 RP0 ; bios-dashboard.c:539      PUSH16 RP0
.org 0x151F
    LDI16 RP0,0x000F ; bios-dashboard.c:540      LDI16 RP0,0x000F
.org 0x1523
    PUSH16 RP0 ; bios-dashboard.c:541      PUSH16 RP0
.org 0x1525
    LDI16 RP0,0x0000 ; bios-dashboard.c:542      LDI16 RP0,0x0000
.org 0x1529
    PUSH16 RP0 ; bios-dashboard.c:543      PUSH16 RP0
.org 0x152B
    LDI16 RP0,0x1B07 ; bios-dashboard.c:544      LDI16 RP0,str_13
.org 0x152F
    PUSH16 RP0 ; bios-dashboard.c:545      PUSH16 RP0
.org 0x1531
    CALL 0x0F94 ; bios-dashboard.c:546      CALL c_61686E385F746578745F7772697465
.org 0x1534
    ADJSP +8 ; bios-dashboard.c:547      ADJSP +8
.org 0x1536
    LDI16 RP0,0x0003 ; bios-dashboard.c:549      LDI16 RP0,0x0003
.org 0x153A
    PUSH16 RP0 ; bios-dashboard.c:550      PUSH16 RP0
.org 0x153C
    LDI16 RP0,0x0010 ; bios-dashboard.c:551      LDI16 RP0,0x0010
.org 0x1540
    PUSH16 RP0 ; bios-dashboard.c:552      PUSH16 RP0
.org 0x1542
    LDI16 RP0,0x0000 ; bios-dashboard.c:553      LDI16 RP0,0x0000
.org 0x1546
    PUSH16 RP0 ; bios-dashboard.c:554      PUSH16 RP0
.org 0x1548
    LDI16 RP0,0x1B15 ; bios-dashboard.c:555      LDI16 RP0,str_14
.org 0x154C
    PUSH16 RP0 ; bios-dashboard.c:556      PUSH16 RP0
.org 0x154E
    CALL 0x0F94 ; bios-dashboard.c:557      CALL c_61686E385F746578745F7772697465
.org 0x1551
    ADJSP +8 ; bios-dashboard.c:558      ADJSP +8
.org 0x1553
    LDI16 RP0,0x0003 ; bios-dashboard.c:560      LDI16 RP0,0x0003
.org 0x1557
    PUSH16 RP0 ; bios-dashboard.c:561      PUSH16 RP0
.org 0x1559
    LDI16 RP0,0x0011 ; bios-dashboard.c:562      LDI16 RP0,0x0011
.org 0x155D
    PUSH16 RP0 ; bios-dashboard.c:563      PUSH16 RP0
.org 0x155F
    LDI16 RP0,0x0000 ; bios-dashboard.c:564      LDI16 RP0,0x0000
.org 0x1563
    PUSH16 RP0 ; bios-dashboard.c:565      PUSH16 RP0
.org 0x1565
    LDI16 RP0,0x1B22 ; bios-dashboard.c:566      LDI16 RP0,str_15
.org 0x1569
    PUSH16 RP0 ; bios-dashboard.c:567      PUSH16 RP0
.org 0x156B
    CALL 0x0F94 ; bios-dashboard.c:568      CALL c_61686E385F746578745F7772697465
.org 0x156E
    ADJSP +8 ; bios-dashboard.c:569      ADJSP +8
.org 0x1570
    LDI16 RP0,0x0003 ; bios-dashboard.c:571      LDI16 RP0,0x0003
.org 0x1574
    PUSH16 RP0 ; bios-dashboard.c:572      PUSH16 RP0
.org 0x1576
    LDI16 RP0,0x0018 ; bios-dashboard.c:573      LDI16 RP0,0x0018
.org 0x157A
    PUSH16 RP0 ; bios-dashboard.c:574      PUSH16 RP0
.org 0x157C
    LDI16 RP0,0x0001 ; bios-dashboard.c:575      LDI16 RP0,0x0001
.org 0x1580
    PUSH16 RP0 ; bios-dashboard.c:576      PUSH16 RP0
.org 0x1582
    LDI16 RP0,0x1B2F ; bios-dashboard.c:577      LDI16 RP0,str_16
.org 0x1586
    PUSH16 RP0 ; bios-dashboard.c:578      PUSH16 RP0
.org 0x1588
    CALL 0x0F94 ; bios-dashboard.c:579      CALL c_61686E385F746578745F7772697465
.org 0x158B
    ADJSP +8 ; bios-dashboard.c:580      ADJSP +8
.org 0x158D
    LDI16 RP0,0x0003 ; bios-dashboard.c:582      LDI16 RP0,0x0003
.org 0x1591
    PUSH16 RP0 ; bios-dashboard.c:583      PUSH16 RP0
.org 0x1593
    LDI16 RP0,0x0019 ; bios-dashboard.c:584      LDI16 RP0,0x0019
.org 0x1597
    PUSH16 RP0 ; bios-dashboard.c:585      PUSH16 RP0
.org 0x1599
    LDI16 RP0,0x0000 ; bios-dashboard.c:586      LDI16 RP0,0x0000
.org 0x159D
    PUSH16 RP0 ; bios-dashboard.c:587      PUSH16 RP0
.org 0x159F
    LDI16 RP0,0x1B4D ; bios-dashboard.c:588      LDI16 RP0,str_17
.org 0x15A3
    PUSH16 RP0 ; bios-dashboard.c:589      PUSH16 RP0
.org 0x15A5
    CALL 0x0F94 ; bios-dashboard.c:590      CALL c_61686E385F746578745F7772697465
.org 0x15A8
    ADJSP +8 ; bios-dashboard.c:591      ADJSP +8
.org 0x15AA
    LDI16 RP0,0x0003 ; bios-dashboard.c:593      LDI16 RP0,0x0003
.org 0x15AE
    PUSH16 RP0 ; bios-dashboard.c:594      PUSH16 RP0
.org 0x15B0
    LDI16 RP0,0x001B ; bios-dashboard.c:595      LDI16 RP0,0x001B
.org 0x15B4
    PUSH16 RP0 ; bios-dashboard.c:596      PUSH16 RP0
.org 0x15B6
    LDI16 RP0,0x0001 ; bios-dashboard.c:597      LDI16 RP0,0x0001
.org 0x15BA
    PUSH16 RP0 ; bios-dashboard.c:598      PUSH16 RP0
.org 0x15BC
    LDI16 RP0,0x1B66 ; bios-dashboard.c:599      LDI16 RP0,str_18
.org 0x15C0
    PUSH16 RP0 ; bios-dashboard.c:600      PUSH16 RP0
.org 0x15C2
    CALL 0x0F94 ; bios-dashboard.c:601      CALL c_61686E385F746578745F7772697465
.org 0x15C5
    ADJSP +8 ; bios-dashboard.c:602      ADJSP +8
.org 0x15C7
    LDI16 RP0,0x000F ; bios-dashboard.c:604      LDI16 RP0,0x000F
.org 0x15CB
    LDI R1,0x00 ; bios-dashboard.c:605      LDI R1,0
.org 0x15CE
    PUSH16 RP0 ; bios-dashboard.c:606      PUSH16 RP0
.org 0x15D0
    LDI16 RP0,0x0000 ; bios-dashboard.c:607      LDI16 RP0,0x0000
.org 0x15D4
    LDI R1,0x00 ; bios-dashboard.c:608      LDI R1,0
.org 0x15D7
    PUSH16 RP0 ; bios-dashboard.c:609      PUSH16 RP0
.org 0x15D9
    CALL 0x2472 ; bios-dashboard.c:610      CALL c_61686E385F6770696F5F636F6E666967
.org 0x15DC
    ADJSP +4 ; bios-dashboard.c:611      ADJSP +4
.org 0x15DE
    LDI16 RP0,0x0016 ; bios-dashboard.c:613      LDI16 RP0,0x0016
.org 0x15E2
    PUSH16 RP0 ; bios-dashboard.c:614      PUSH16 RP0
.org 0x15E4
    LDI16 RP0,0x000E ; bios-dashboard.c:615      LDI16 RP0,0x000E
.org 0x15E8
    PUSH16 RP0 ; bios-dashboard.c:616      PUSH16 RP0
.org 0x15EA
    CALL 0x0F9D ; bios-dashboard.c:617      CALL c_61686E385F6D696C6C6973
.org 0x15ED
    PUSH16 RP0 ; bios-dashboard.c:618      PUSH16 RP0
.org 0x15EF
    CALL 0x1086 ; bios-dashboard.c:619      CALL fn_hex_at_29
.org 0x15F2
    ADJSP +6 ; bios-dashboard.c:620      ADJSP +6
.org 0x15F4
    LDI16 RP0,0x0016 ; bios-dashboard.c:621      LDI16 RP0,0x0016
.org 0x15F8
    PUSH16 RP0 ; bios-dashboard.c:622      PUSH16 RP0
.org 0x15FA
    LDI16 RP0,0x000F ; bios-dashboard.c:623      LDI16 RP0,0x000F
.org 0x15FE
    PUSH16 RP0 ; bios-dashboard.c:624      PUSH16 RP0
.org 0x1600
    LDI16 RP0,0x0000 ; bios-dashboard.c:625      LDI16 RP0,0x0000
.org 0x1604
    PUSH16 RP0 ; bios-dashboard.c:626      PUSH16 RP0
.org 0x1606
    CALL 0x0F97 ; bios-dashboard.c:627      CALL c_61686E385F706164
.org 0x1609
    ADJSP +2 ; bios-dashboard.c:628      ADJSP +2
.org 0x160B
    PUSH16 RP0 ; bios-dashboard.c:629      PUSH16 RP0
.org 0x160D
    CALL 0x1086 ; bios-dashboard.c:630      CALL fn_hex_at_29
.org 0x1610
    ADJSP +6 ; bios-dashboard.c:631      ADJSP +6
.org 0x1612
    LDI16 RP0,0x0016 ; bios-dashboard.c:633      LDI16 RP0,0x0016
.org 0x1616
    PUSH16 RP0 ; bios-dashboard.c:634      PUSH16 RP0
.org 0x1618
    LDI16 RP0,0x0010 ; bios-dashboard.c:635      LDI16 RP0,0x0010
.org 0x161C
    PUSH16 RP0 ; bios-dashboard.c:636      PUSH16 RP0
.org 0x161E
    LDI16 RP0,0x0001 ; bios-dashboard.c:637      LDI16 RP0,0x0001
.org 0x1622
    PUSH16 RP0 ; bios-dashboard.c:638      PUSH16 RP0
.org 0x1624
    LDI16 RP0,0x1B7B ; bios-dashboard.c:639      LDI16 RP0,str_19
.org 0x1628
    PUSH16 RP0 ; bios-dashboard.c:640      PUSH16 RP0
.org 0x162A
    CALL 0x0F94 ; bios-dashboard.c:641      CALL c_61686E385F746578745F7772697465
.org 0x162D
    ADJSP +8 ; bios-dashboard.c:642      ADJSP +8
.org 0x162F
    LDI16 RP0,0x0016 ; bios-dashboard.c:643      LDI16 RP0,0x0016
.org 0x1633
    PUSH16 RP0 ; bios-dashboard.c:644      PUSH16 RP0
.org 0x1635
    LDI16 RP0,0x0011 ; bios-dashboard.c:645      LDI16 RP0,0x0011
.org 0x1639
    PUSH16 RP0 ; bios-dashboard.c:646      PUSH16 RP0
.org 0x163B
    LDI16 RP0,0x0000 ; bios-dashboard.c:647      LDI16 RP0,0x0000
.org 0x163F
    PUSH16 RP0 ; bios-dashboard.c:648      PUSH16 RP0
.org 0x1641
    CALL 0x1086 ; bios-dashboard.c:649      CALL fn_hex_at_29
.org 0x1644
    ADJSP +6 ; bios-dashboard.c:650      ADJSP +6
.org 0x1646
    LDI16 RP0,0x0031 ; bios-dashboard.c:652      LDI16 RP0,0x0031
.org 0x164A
    PUSH16 RP0 ; bios-dashboard.c:653      PUSH16 RP0
.org 0x164C
    LDI16 RP0,0x05FD ; bios-dashboard.c:654      LDI16 RP0,0x05FD
.org 0x1650
    PUSH16 RP0 ; bios-dashboard.c:655      PUSH16 RP0
.org 0x1652
    CALL 0x1D74 ; bios-dashboard.c:656      CALL c_61686E385F70616C657474655F736574
.org 0x1655
    ADJSP +4 ; bios-dashboard.c:657      ADJSP +4
.org 0x1657
    LDI16 RP0,0x0032 ; bios-dashboard.c:659      LDI16 RP0,0x0032
.org 0x165B
    PUSH16 RP0 ; bios-dashboard.c:660      PUSH16 RP0
.org 0x165D
    LDI16 RP0,0x0F85 ; bios-dashboard.c:661      LDI16 RP0,0x0F85
.org 0x1661
    PUSH16 RP0 ; bios-dashboard.c:662      PUSH16 RP0
.org 0x1663
    CALL 0x1D74 ; bios-dashboard.c:663      CALL c_61686E385F70616C657474655F736574
.org 0x1666
    ADJSP +4 ; bios-dashboard.c:664      ADJSP +4
.org 0x1668
    LDI16 RP0,0xA600 ; bios-dashboard.c:666      LDI16 RP0,0xA600
.org 0x166C
    PUSH16 RP0 ; bios-dashboard.c:667      PUSH16 RP0
.org 0x166E
    LDI16 RP0,0x8210 ; bios-dashboard.c:668      LDI16 RP0,g_ship_512
.org 0x1672
    PUSH16 RP0 ; bios-dashboard.c:669      PUSH16 RP0
.org 0x1674
    LDI16 RP0,0x0020 ; bios-dashboard.c:670      LDI16 RP0,0x0020
.org 0x1678
    PUSH16 RP0 ; bios-dashboard.c:671      PUSH16 RP0
.org 0x167A
    CALL 0x1BF2 ; bios-dashboard.c:672      CALL c_61686E385F7672616D5F7772697465
.org 0x167D
    ADJSP +6 ; bios-dashboard.c:673      ADJSP +6
.org 0x167F
    LDI16 RP0,0x0000 ; bios-dashboard.c:675      LDI16 RP0,0x0000
.org 0x1683
    PUSH16 RP0 ; bios-dashboard.c:676      PUSH16 RP0
.org 0x1685
    LDXI16 RP0,[RP3+14] ; bios-dashboard.c:677      LDXI16 RP0,[RP3+14]
.org 0x1688
    PUSH16 RP0 ; bios-dashboard.c:678      PUSH16 RP0
.org 0x168A
    LDXI16 RP0,[RP3+16] ; bios-dashboard.c:679      LDXI16 RP0,[RP3+16]
.org 0x168D
    PUSH16 RP0 ; bios-dashboard.c:680      PUSH16 RP0
.org 0x168F
    LDI16 RP0,0x0680 ; bios-dashboard.c:681      LDI16 RP0,0x0680
.org 0x1693
    PUSH16 RP0 ; bios-dashboard.c:682      PUSH16 RP0
.org 0x1695
    LDI16 RP0,0x0001 ; bios-dashboard.c:683      LDI16 RP0,0x0001
.org 0x1699
    PUSH16 RP0 ; bios-dashboard.c:684      PUSH16 RP0
.org 0x169B
    CALL 0x1F10 ; bios-dashboard.c:685      CALL c_61686E385F7370726974655F736574
.org 0x169E
    ADJSP +10 ; bios-dashboard.c:686      ADJSP +10
.org 0x16A0
    LDI16 RP0,0x0005 ; bios-dashboard.c:688      LDI16 RP0,0x0005
.org 0x16A4
    PUSH16 RP0 ; bios-dashboard.c:689      PUSH16 RP0
.org 0x16A6
    CALL 0x1BA1 ; bios-dashboard.c:690      CALL c_61686E385F766964656F5F6D6F6465
.org 0x16A9
    ADJSP +2 ; bios-dashboard.c:691      ADJSP +2
.org 0x16AB
    LDI16 RP0,0x0000 ; bios-dashboard.c:693      LDI16 RP0,0x0000
.org 0x16AF
    PUSH16 RP0 ; bios-dashboard.c:694      PUSH16 RP0
.org 0x16B1
    LDI16 RP0,0x58BF ; bios-dashboard.c:695      LDI16 RP0,0x58BF
.org 0x16B5
    PUSH16 RP0 ; bios-dashboard.c:696      PUSH16 RP0
.org 0x16B7
    LDI16 RP0,0x0002 ; bios-dashboard.c:697      LDI16 RP0,0x0002
.org 0x16BB
    PUSH16 RP0 ; bios-dashboard.c:698      PUSH16 RP0
.org 0x16BD
    LDI16 RP0,0x0040 ; bios-dashboard.c:699      LDI16 RP0,0x0040
.org 0x16C1
    PUSH16 RP0 ; bios-dashboard.c:700      PUSH16 RP0
.org 0x16C3
    CALL 0x21C8 ; bios-dashboard.c:701      CALL c_61686E385F746F6E65
.org 0x16C6
    ADJSP +8 ; bios-dashboard.c:702      ADJSP +8
.org 0x16C8
    LDI16 RP0,0x005A ; bios-dashboard.c:703      LDI16 RP0,0x005A
.org 0x16CC
    PUSH16 RP0 ; bios-dashboard.c:704      PUSH16 RP0
.org 0x16CE
    CALL 0x20D2 ; bios-dashboard.c:705      CALL c_61686E385F64656C61795F6D73
.org 0x16D1
    ADJSP +2 ; bios-dashboard.c:706      ADJSP +2
.org 0x16D3
    LDI16 RP0,0x0000 ; bios-dashboard.c:708      LDI16 RP0,0x0000
.org 0x16D7
    PUSH16 RP0 ; bios-dashboard.c:709      PUSH16 RP0
.org 0x16D9
    LDI16 RP0,0xD4FF ; bios-dashboard.c:710      LDI16 RP0,0xD4FF
.org 0x16DD
    PUSH16 RP0 ; bios-dashboard.c:711      PUSH16 RP0
.org 0x16DF
    LDI16 RP0,0x0002 ; bios-dashboard.c:712      LDI16 RP0,0x0002
.org 0x16E3
    PUSH16 RP0 ; bios-dashboard.c:713      PUSH16 RP0
.org 0x16E5
    LDI16 RP0,0x0040 ; bios-dashboard.c:714      LDI16 RP0,0x0040
.org 0x16E9
    PUSH16 RP0 ; bios-dashboard.c:715      PUSH16 RP0
.org 0x16EB
    CALL 0x21C8 ; bios-dashboard.c:716      CALL c_61686E385F746F6E65
.org 0x16EE
    ADJSP +8 ; bios-dashboard.c:717      ADJSP +8
.org 0x16F0
    LDI16 RP0,0x005A ; bios-dashboard.c:718      LDI16 RP0,0x005A
.org 0x16F4
    PUSH16 RP0 ; bios-dashboard.c:719      PUSH16 RP0
.org 0x16F6
    CALL 0x20D2 ; bios-dashboard.c:720      CALL c_61686E385F64656C61795F6D73
.org 0x16F9
    ADJSP +2 ; bios-dashboard.c:721      ADJSP +2
.org 0x16FB
    LDI16 RP0,0x0000 ; bios-dashboard.c:723      LDI16 RP0,0x0000
.org 0x16FF
    PUSH16 RP0 ; bios-dashboard.c:724      PUSH16 RP0
.org 0x1701
    LDI16 RP0,0x83C0 ; bios-dashboard.c:725      LDI16 RP0,0x83C0
.org 0x1705
    PUSH16 RP0 ; bios-dashboard.c:726      PUSH16 RP0
.org 0x1707
    LDI16 RP0,0x0003 ; bios-dashboard.c:727      LDI16 RP0,0x0003
.org 0x170B
    PUSH16 RP0 ; bios-dashboard.c:728      PUSH16 RP0
.org 0x170D
    LDI16 RP0,0x0040 ; bios-dashboard.c:729      LDI16 RP0,0x0040
.org 0x1711
    PUSH16 RP0 ; bios-dashboard.c:730      PUSH16 RP0
.org 0x1713
    CALL 0x21C8 ; bios-dashboard.c:731      CALL c_61686E385F746F6E65
.org 0x1716
    ADJSP +8 ; bios-dashboard.c:732      ADJSP +8
.org 0x1718
    LDI16 RP0,0x008C ; bios-dashboard.c:733      LDI16 RP0,0x008C
.org 0x171C
    PUSH16 RP0 ; bios-dashboard.c:734      PUSH16 RP0
.org 0x171E
    CALL 0x20D2 ; bios-dashboard.c:735      CALL c_61686E385F64656C61795F6D73
.org 0x1721
    ADJSP +2 ; bios-dashboard.c:736      ADJSP +2
.org 0x1723
    CALL 0x0FA0 ; bios-dashboard.c:737      CALL c_61686E385F617564696F5F73746F70
.org 0x1726
    LDI16 RP0,0x8000 ; bios-dashboard.c:739      LDI16 RP0,0x8000
.org 0x172A
    PUSH16 RP0 ; bios-dashboard.c:740      PUSH16 RP0
.org 0x172C
    LDI16 RP0,0x0006 ; bios-dashboard.c:741      LDI16 RP0,0x0006
.org 0x1730
    LDI R1,0x00 ; bios-dashboard.c:742      LDI R1,0
.org 0x1733
    POP16 RP1 ; bios-dashboard.c:743      POP16 RP1
.org 0x1735
    STX [RP1],R0 ; bios-dashboard.c:744      STX [RP1],R0
.org 0x1737
    LDI16 RP0,0x0000 ; bios-dashboard.c:747      LDI16 RP0,0x0000
.org 0x173B
    PUSH16 RP0 ; bios-dashboard.c:748      PUSH16 RP0
.org 0x173D
    CALL 0x0F97 ; bios-dashboard.c:749      CALL c_61686E385F706164
.org 0x1740
    ADJSP +2 ; bios-dashboard.c:750      ADJSP +2
.org 0x1742
    LDI16 RP1,0x0008 ; bios-dashboard.c:751      LDI16 RP1,0x0008
.org 0x1746
    AND R0,R2 ; bios-dashboard.c:752      AND R0,R2
.org 0x1748
    AND R1,R3 ; bios-dashboard.c:753      AND R1,R3
.org 0x174A
    OR R0,R1 ; bios-dashboard.c:754      OR R0,R1
.org 0x174C
    BNE +3 ; bios-dashboard.c:755      BNE +3
.org 0x174E
    JMP 0x1754 ; bios-dashboard.c:756      JMP L_52
.org 0x1751
    JMP 0x1737 ; bios-dashboard.c:759      JMP L_50
.org 0x1754
    CALL 0x212B ; bios-dashboard.c:764      CALL c_61686E385F776169745F76626C616E6B
.org 0x1757
    LDI16 RP0,0x0000 ; bios-dashboard.c:766      LDI16 RP0,0x0000
.org 0x175B
    PUSH16 RP0 ; bios-dashboard.c:767      PUSH16 RP0
.org 0x175D
    CALL 0x0F97 ; bios-dashboard.c:768      CALL c_61686E385F706164
.org 0x1760
    ADJSP +2 ; bios-dashboard.c:769      ADJSP +2
.org 0x1762
    STXI16 [RP3+6],RP0 ; bios-dashboard.c:770      STXI16 [RP3+6],RP0
.org 0x1765
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:772      LDXI16 RP0,[RP3+6]
.org 0x1768
    LDI16 RP1,0x0008 ; bios-dashboard.c:773      LDI16 RP1,0x0008
.org 0x176C
    AND R0,R2 ; bios-dashboard.c:774      AND R0,R2
.org 0x176E
    AND R1,R3 ; bios-dashboard.c:775      AND R1,R3
.org 0x1770
    OR R0,R1 ; bios-dashboard.c:776      OR R0,R1
.org 0x1772
    BNE +3 ; bios-dashboard.c:777      BNE +3
.org 0x1774
    JMP 0x177A ; bios-dashboard.c:778      JMP L_59
.org 0x1777
    CALL 0x0FAF ; bios-dashboard.c:779      CALL c_61686E385F7265626F6F74
.org 0x177A
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:782      LDXI16 RP0,[RP3+6]
.org 0x177D
    LDI16 RP1,0x0040 ; bios-dashboard.c:783      LDI16 RP1,0x0040
.org 0x1781
    AND R0,R2 ; bios-dashboard.c:784      AND R0,R2
.org 0x1783
    AND R1,R3 ; bios-dashboard.c:785      AND R1,R3
.org 0x1785
    OR R0,R1 ; bios-dashboard.c:786      OR R0,R1
.org 0x1787
    BNE +3 ; bios-dashboard.c:787      BNE +3
.org 0x1789
    JMP 0x17AC ; bios-dashboard.c:788      JMP L_63
.org 0x178C
    LDXI16 RP0,[RP3+14] ; bios-dashboard.c:789      LDXI16 RP0,[RP3+14]
.org 0x178F
    LDI16 RP1,0x0018 ; bios-dashboard.c:790      LDI16 RP1,0x0018
.org 0x1793
    CMP16 RP0,RP1 ; bios-dashboard.c:791      CMP16 RP0,RP1
.org 0x1795
    LDI16 RP0,0x0001 ; bios-dashboard.c:792      LDI16 RP0,1
.org 0x1799
    BHI +4 ; bios-dashboard.c:793      BHI +4
.org 0x179B
    LDI16 RP0,0x0000 ; bios-dashboard.c:794      LDI16 RP0,0
.org 0x179F
    OR R0,R1 ; bios-dashboard.c:795      OR R0,R1
.org 0x17A1
    LDI16 RP0,0x0000 ; bios-dashboard.c:796      LDI16 RP0,0
.org 0x17A5
    BEQ +2 ; bios-dashboard.c:797      BEQ +2
.org 0x17A7
    INC16 RP0 ; bios-dashboard.c:798      INC16 RP0
.org 0x17A9
    JMP 0x17B0 ; bios-dashboard.c:799      JMP L_64
.org 0x17AC
    LDI16 RP0,0x0000 ; bios-dashboard.c:801      LDI16 RP0,0
.org 0x17B0
    OR R0,R1 ; bios-dashboard.c:803      OR R0,R1
.org 0x17B2
    BNE +3 ; bios-dashboard.c:804      BNE +3
.org 0x17B4
    JMP 0x17C1 ; bios-dashboard.c:805      JMP L_61
.org 0x17B7
    LDXI16 RP0,[RP3+14] ; bios-dashboard.c:806      LDXI16 RP0,[RP3+14]
.org 0x17BA
    DEC16 RP0 ; bios-dashboard.c:807      DEC16 RP0
.org 0x17BC
    DEC16 RP0 ; bios-dashboard.c:808      DEC16 RP0
.org 0x17BE
    STXI16 [RP3+14],RP0 ; bios-dashboard.c:809      STXI16 [RP3+14],RP0
.org 0x17C1
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:812      LDXI16 RP0,[RP3+6]
.org 0x17C4
    LDI16 RP1,0x0080 ; bios-dashboard.c:813      LDI16 RP1,0x0080
.org 0x17C8
    AND R0,R2 ; bios-dashboard.c:814      AND R0,R2
.org 0x17CA
    AND R1,R3 ; bios-dashboard.c:815      AND R1,R3
.org 0x17CC
    OR R0,R1 ; bios-dashboard.c:816      OR R0,R1
.org 0x17CE
    BNE +3 ; bios-dashboard.c:817      BNE +3
.org 0x17D0
    JMP 0x17F3 ; bios-dashboard.c:818      JMP L_67
.org 0x17D3
    LDXI16 RP0,[RP3+14] ; bios-dashboard.c:819      LDXI16 RP0,[RP3+14]
.org 0x17D6
    LDI16 RP1,0x0120 ; bios-dashboard.c:820      LDI16 RP1,0x0120
.org 0x17DA
    CMP16 RP0,RP1 ; bios-dashboard.c:821      CMP16 RP0,RP1
.org 0x17DC
    LDI16 RP0,0x0001 ; bios-dashboard.c:822      LDI16 RP0,1
.org 0x17E0
    BLO +4 ; bios-dashboard.c:823      BLO +4
.org 0x17E2
    LDI16 RP0,0x0000 ; bios-dashboard.c:824      LDI16 RP0,0
.org 0x17E6
    OR R0,R1 ; bios-dashboard.c:825      OR R0,R1
.org 0x17E8
    LDI16 RP0,0x0000 ; bios-dashboard.c:826      LDI16 RP0,0
.org 0x17EC
    BEQ +2 ; bios-dashboard.c:827      BEQ +2
.org 0x17EE
    INC16 RP0 ; bios-dashboard.c:828      INC16 RP0
.org 0x17F0
    JMP 0x17F7 ; bios-dashboard.c:829      JMP L_68
.org 0x17F3
    LDI16 RP0,0x0000 ; bios-dashboard.c:831      LDI16 RP0,0
.org 0x17F7
    OR R0,R1 ; bios-dashboard.c:833      OR R0,R1
.org 0x17F9
    BNE +3 ; bios-dashboard.c:834      BNE +3
.org 0x17FB
    JMP 0x1808 ; bios-dashboard.c:835      JMP L_65
.org 0x17FE
    LDXI16 RP0,[RP3+14] ; bios-dashboard.c:836      LDXI16 RP0,[RP3+14]
.org 0x1801
    INC16 RP0 ; bios-dashboard.c:837      INC16 RP0
.org 0x1803
    INC16 RP0 ; bios-dashboard.c:838      INC16 RP0
.org 0x1805
    STXI16 [RP3+14],RP0 ; bios-dashboard.c:839      STXI16 [RP3+14],RP0
.org 0x1808
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:842      LDXI16 RP0,[RP3+6]
.org 0x180B
    LDI16 RP1,0x0010 ; bios-dashboard.c:843      LDI16 RP1,0x0010
.org 0x180F
    AND R0,R2 ; bios-dashboard.c:844      AND R0,R2
.org 0x1811
    AND R1,R3 ; bios-dashboard.c:845      AND R1,R3
.org 0x1813
    OR R0,R1 ; bios-dashboard.c:846      OR R0,R1
.org 0x1815
    BNE +3 ; bios-dashboard.c:847      BNE +3
.org 0x1817
    JMP 0x183A ; bios-dashboard.c:848      JMP L_71
.org 0x181A
    LDXI16 RP0,[RP3+16] ; bios-dashboard.c:849      LDXI16 RP0,[RP3+16]
.org 0x181D
    LDI16 RP1,0x0098 ; bios-dashboard.c:850      LDI16 RP1,0x0098
.org 0x1821
    CMP16 RP0,RP1 ; bios-dashboard.c:851      CMP16 RP0,RP1
.org 0x1823
    LDI16 RP0,0x0001 ; bios-dashboard.c:852      LDI16 RP0,1
.org 0x1827
    BHI +4 ; bios-dashboard.c:853      BHI +4
.org 0x1829
    LDI16 RP0,0x0000 ; bios-dashboard.c:854      LDI16 RP0,0
.org 0x182D
    OR R0,R1 ; bios-dashboard.c:855      OR R0,R1
.org 0x182F
    LDI16 RP0,0x0000 ; bios-dashboard.c:856      LDI16 RP0,0
.org 0x1833
    BEQ +2 ; bios-dashboard.c:857      BEQ +2
.org 0x1835
    INC16 RP0 ; bios-dashboard.c:858      INC16 RP0
.org 0x1837
    JMP 0x183E ; bios-dashboard.c:859      JMP L_72
.org 0x183A
    LDI16 RP0,0x0000 ; bios-dashboard.c:861      LDI16 RP0,0
.org 0x183E
    OR R0,R1 ; bios-dashboard.c:863      OR R0,R1
.org 0x1840
    BNE +3 ; bios-dashboard.c:864      BNE +3
.org 0x1842
    JMP 0x184F ; bios-dashboard.c:865      JMP L_69
.org 0x1845
    LDXI16 RP0,[RP3+16] ; bios-dashboard.c:866      LDXI16 RP0,[RP3+16]
.org 0x1848
    DEC16 RP0 ; bios-dashboard.c:867      DEC16 RP0
.org 0x184A
    DEC16 RP0 ; bios-dashboard.c:868      DEC16 RP0
.org 0x184C
    STXI16 [RP3+16],RP0 ; bios-dashboard.c:869      STXI16 [RP3+16],RP0
.org 0x184F
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:872      LDXI16 RP0,[RP3+6]
.org 0x1852
    LDI16 RP1,0x0020 ; bios-dashboard.c:873      LDI16 RP1,0x0020
.org 0x1856
    AND R0,R2 ; bios-dashboard.c:874      AND R0,R2
.org 0x1858
    AND R1,R3 ; bios-dashboard.c:875      AND R1,R3
.org 0x185A
    OR R0,R1 ; bios-dashboard.c:876      OR R0,R1
.org 0x185C
    BNE +3 ; bios-dashboard.c:877      BNE +3
.org 0x185E
    JMP 0x1881 ; bios-dashboard.c:878      JMP L_75
.org 0x1861
    LDXI16 RP0,[RP3+16] ; bios-dashboard.c:879      LDXI16 RP0,[RP3+16]
.org 0x1864
    LDI16 RP1,0x00B5 ; bios-dashboard.c:880      LDI16 RP1,0x00B5
.org 0x1868
    CMP16 RP0,RP1 ; bios-dashboard.c:881      CMP16 RP0,RP1
.org 0x186A
    LDI16 RP0,0x0001 ; bios-dashboard.c:882      LDI16 RP0,1
.org 0x186E
    BLO +4 ; bios-dashboard.c:883      BLO +4
.org 0x1870
    LDI16 RP0,0x0000 ; bios-dashboard.c:884      LDI16 RP0,0
.org 0x1874
    OR R0,R1 ; bios-dashboard.c:885      OR R0,R1
.org 0x1876
    LDI16 RP0,0x0000 ; bios-dashboard.c:886      LDI16 RP0,0
.org 0x187A
    BEQ +2 ; bios-dashboard.c:887      BEQ +2
.org 0x187C
    INC16 RP0 ; bios-dashboard.c:888      INC16 RP0
.org 0x187E
    JMP 0x1885 ; bios-dashboard.c:889      JMP L_76
.org 0x1881
    LDI16 RP0,0x0000 ; bios-dashboard.c:891      LDI16 RP0,0
.org 0x1885
    OR R0,R1 ; bios-dashboard.c:893      OR R0,R1
.org 0x1887
    BNE +3 ; bios-dashboard.c:894      BNE +3
.org 0x1889
    JMP 0x1896 ; bios-dashboard.c:895      JMP L_73
.org 0x188C
    LDXI16 RP0,[RP3+16] ; bios-dashboard.c:896      LDXI16 RP0,[RP3+16]
.org 0x188F
    INC16 RP0 ; bios-dashboard.c:897      INC16 RP0
.org 0x1891
    INC16 RP0 ; bios-dashboard.c:898      INC16 RP0
.org 0x1893
    STXI16 [RP3+16],RP0 ; bios-dashboard.c:899      STXI16 [RP3+16],RP0
.org 0x1896
    LDI16 RP0,0x0000 ; bios-dashboard.c:902      LDI16 RP0,0x0000
.org 0x189A
    PUSH16 RP0 ; bios-dashboard.c:903      PUSH16 RP0
.org 0x189C
    LDXI16 RP0,[RP3+14] ; bios-dashboard.c:904      LDXI16 RP0,[RP3+14]
.org 0x189F
    PUSH16 RP0 ; bios-dashboard.c:905      PUSH16 RP0
.org 0x18A1
    LDXI16 RP0,[RP3+16] ; bios-dashboard.c:906      LDXI16 RP0,[RP3+16]
.org 0x18A4
    PUSH16 RP0 ; bios-dashboard.c:907      PUSH16 RP0
.org 0x18A6
    LDI16 RP0,0x0680 ; bios-dashboard.c:908      LDI16 RP0,0x0680
.org 0x18AA
    PUSH16 RP0 ; bios-dashboard.c:909      PUSH16 RP0
.org 0x18AC
    LDI16 RP0,0x0001 ; bios-dashboard.c:910      LDI16 RP0,0x0001
.org 0x18B0
    PUSH16 RP0 ; bios-dashboard.c:911      PUSH16 RP0
.org 0x18B2
    CALL 0x1F10 ; bios-dashboard.c:912      CALL c_61686E385F7370726974655F736574
.org 0x18B5
    ADJSP +10 ; bios-dashboard.c:913      ADJSP +10
.org 0x18B7
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:915      LDXI16 RP0,[RP3+6]
.org 0x18BA
    LDI16 RP1,0x0100 ; bios-dashboard.c:916      LDI16 RP1,0x0100
.org 0x18BE
    AND R0,R2 ; bios-dashboard.c:917      AND R0,R2
.org 0x18C0
    AND R1,R3 ; bios-dashboard.c:918      AND R1,R3
.org 0x18C2
    OR R0,R1 ; bios-dashboard.c:919      OR R0,R1
.org 0x18C4
    BNE +3 ; bios-dashboard.c:920      BNE +3
.org 0x18C6
    JMP 0x18EB ; bios-dashboard.c:921      JMP L_79
.org 0x18C9
    LDXI16 RP0,[RP3+8] ; bios-dashboard.c:922      LDXI16 RP0,[RP3+8]
.org 0x18CC
    LDI16 RP1,0x0100 ; bios-dashboard.c:923      LDI16 RP1,0x0100
.org 0x18D0
    AND R0,R2 ; bios-dashboard.c:924      AND R0,R2
.org 0x18D2
    AND R1,R3 ; bios-dashboard.c:925      AND R1,R3
.org 0x18D4
    OR R0,R1 ; bios-dashboard.c:926      OR R0,R1
.org 0x18D6
    LDI16 RP0,0x0000 ; bios-dashboard.c:927      LDI16 RP0,0
.org 0x18DA
    BNE +2 ; bios-dashboard.c:928      BNE +2
.org 0x18DC
    INC16 RP0 ; bios-dashboard.c:929      INC16 RP0
.org 0x18DE
    OR R0,R1 ; bios-dashboard.c:930      OR R0,R1
.org 0x18E0
    LDI16 RP0,0x0000 ; bios-dashboard.c:931      LDI16 RP0,0
.org 0x18E4
    BEQ +2 ; bios-dashboard.c:932      BEQ +2
.org 0x18E6
    INC16 RP0 ; bios-dashboard.c:933      INC16 RP0
.org 0x18E8
    JMP 0x18EF ; bios-dashboard.c:934      JMP L_80
.org 0x18EB
    LDI16 RP0,0x0000 ; bios-dashboard.c:936      LDI16 RP0,0
.org 0x18EF
    OR R0,R1 ; bios-dashboard.c:938      OR R0,R1
.org 0x18F1
    BNE +3 ; bios-dashboard.c:939      BNE +3
.org 0x18F3
    JMP 0x1933 ; bios-dashboard.c:940      JMP L_77
.org 0x18F6
    LDXI16 RP0,[RP3+18] ; bios-dashboard.c:942      LDXI16 RP0,[RP3+18]
.org 0x18F9
    INC16 RP0 ; bios-dashboard.c:943      INC16 RP0
.org 0x18FB
    LDI16 RP1,0x000F ; bios-dashboard.c:944      LDI16 RP1,0x000F
.org 0x18FF
    AND R0,R2 ; bios-dashboard.c:945      AND R0,R2
.org 0x1901
    AND R1,R3 ; bios-dashboard.c:946      AND R1,R3
.org 0x1903
    STXI16 [RP3+18],RP0 ; bios-dashboard.c:947      STXI16 [RP3+18],RP0
.org 0x1906
    LDXI16 RP0,[RP3+18] ; bios-dashboard.c:948      LDXI16 RP0,[RP3+18]
.org 0x1909
    LDI R1,0x00 ; bios-dashboard.c:949      LDI R1,0
.org 0x190C
    LDI R1,0x00 ; bios-dashboard.c:950      LDI R1,0
.org 0x190F
    PUSH16 RP0 ; bios-dashboard.c:951      PUSH16 RP0
.org 0x1911
    CALL 0x24EB ; bios-dashboard.c:952      CALL c_61686E385F6770696F5F7772697465
.org 0x1914
    ADJSP +2 ; bios-dashboard.c:953      ADJSP +2
.org 0x1916
    LDI16 RP0,0x0000 ; bios-dashboard.c:955      LDI16 RP0,0x0000
.org 0x191A
    PUSH16 RP0 ; bios-dashboard.c:956      PUSH16 RP0
.org 0x191C
    LDI16 RP0,0x58BF ; bios-dashboard.c:957      LDI16 RP0,0x58BF
.org 0x1920
    PUSH16 RP0 ; bios-dashboard.c:958      PUSH16 RP0
.org 0x1922
    LDI16 RP0,0x0002 ; bios-dashboard.c:959      LDI16 RP0,0x0002
.org 0x1926
    PUSH16 RP0 ; bios-dashboard.c:960      PUSH16 RP0
.org 0x1928
    LDI16 RP0,0x0050 ; bios-dashboard.c:961      LDI16 RP0,0x0050
.org 0x192C
    PUSH16 RP0 ; bios-dashboard.c:962      PUSH16 RP0
.org 0x192E
    CALL 0x21C8 ; bios-dashboard.c:963      CALL c_61686E385F746F6E65
.org 0x1931
    ADJSP +8 ; bios-dashboard.c:964      ADJSP +8
.org 0x1933
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:968      LDXI16 RP0,[RP3+6]
.org 0x1936
    LDI16 RP1,0x0100 ; bios-dashboard.c:969      LDI16 RP1,0x0100
.org 0x193A
    AND R0,R2 ; bios-dashboard.c:970      AND R0,R2
.org 0x193C
    AND R1,R3 ; bios-dashboard.c:971      AND R1,R3
.org 0x193E
    OR R0,R1 ; bios-dashboard.c:972      OR R0,R1
.org 0x1940
    LDI16 RP0,0x0000 ; bios-dashboard.c:973      LDI16 RP0,0
.org 0x1944
    BNE +2 ; bios-dashboard.c:974      BNE +2
.org 0x1946
    INC16 RP0 ; bios-dashboard.c:975      INC16 RP0
.org 0x1948
    OR R0,R1 ; bios-dashboard.c:976      OR R0,R1
.org 0x194A
    BNE +3 ; bios-dashboard.c:977      BNE +3
.org 0x194C
    JMP 0x1967 ; bios-dashboard.c:978      JMP L_84
.org 0x194F
    LDXI16 RP0,[RP3+8] ; bios-dashboard.c:979      LDXI16 RP0,[RP3+8]
.org 0x1952
    LDI16 RP1,0x0100 ; bios-dashboard.c:980      LDI16 RP1,0x0100
.org 0x1956
    AND R0,R2 ; bios-dashboard.c:981      AND R0,R2
.org 0x1958
    AND R1,R3 ; bios-dashboard.c:982      AND R1,R3
.org 0x195A
    OR R0,R1 ; bios-dashboard.c:983      OR R0,R1
.org 0x195C
    LDI16 RP0,0x0000 ; bios-dashboard.c:984      LDI16 RP0,0
.org 0x1960
    BEQ +2 ; bios-dashboard.c:985      BEQ +2
.org 0x1962
    INC16 RP0 ; bios-dashboard.c:986      INC16 RP0
.org 0x1964
    JMP 0x196B ; bios-dashboard.c:987      JMP L_85
.org 0x1967
    LDI16 RP0,0x0000 ; bios-dashboard.c:989      LDI16 RP0,0
.org 0x196B
    OR R0,R1 ; bios-dashboard.c:991      OR R0,R1
.org 0x196D
    BNE +3 ; bios-dashboard.c:992      BNE +3
.org 0x196F
    JMP 0x197D ; bios-dashboard.c:993      JMP L_82
.org 0x1972
    LDI16 RP0,0x0000 ; bios-dashboard.c:994      LDI16 RP0,0x0000
.org 0x1976
    PUSH16 RP0 ; bios-dashboard.c:995      PUSH16 RP0
.org 0x1978
    CALL 0x2410 ; bios-dashboard.c:996      CALL c_61686E385F6E6F74655F6F6666
.org 0x197B
    ADJSP +2 ; bios-dashboard.c:997      ADJSP +2
.org 0x197D
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:1000      LDXI16 RP0,[RP3+6]
.org 0x1980
    STXI16 [RP3+8],RP0 ; bios-dashboard.c:1001      STXI16 [RP3+8],RP0
.org 0x1983
    CALL 0x0F9A ; bios-dashboard.c:1003      CALL c_61686E385F6B6579
.org 0x1986
    STXI16 [RP3+10],RP0 ; bios-dashboard.c:1004      STXI16 [RP3+10],RP0
.org 0x1989
    LDXI16 RP0,[RP3+10] ; bios-dashboard.c:1006      LDXI16 RP0,[RP3+10]
.org 0x198C
    LDI16 RP1,0xFFFF ; bios-dashboard.c:1007      LDI16 RP1,0xFFFF
.org 0x1990
    CMP16 RP0,RP1 ; bios-dashboard.c:1008      CMP16 RP0,RP1
.org 0x1992
    BNE +3 ; bios-dashboard.c:1009      BNE +3
.org 0x1994
    JMP 0x19AD ; bios-dashboard.c:1010      JMP L_86
.org 0x1997
    LDI16 RP0,0x0016 ; bios-dashboard.c:1011      LDI16 RP0,0x0016
.org 0x199B
    PUSH16 RP0 ; bios-dashboard.c:1012      PUSH16 RP0
.org 0x199D
    LDI16 RP0,0x0010 ; bios-dashboard.c:1013      LDI16 RP0,0x0010
.org 0x19A1
    PUSH16 RP0 ; bios-dashboard.c:1014      PUSH16 RP0
.org 0x19A3
    LDXI16 RP0,[RP3+10] ; bios-dashboard.c:1015      LDXI16 RP0,[RP3+10]
.org 0x19A6
    PUSH16 RP0 ; bios-dashboard.c:1016      PUSH16 RP0
.org 0x19A8
    CALL 0x1086 ; bios-dashboard.c:1017      CALL fn_hex_at_29
.org 0x19AB
    ADJSP +6 ; bios-dashboard.c:1018      ADJSP +6
.org 0x19AD
    LDXI16 RP0,[RP3+12] ; bios-dashboard.c:1021      LDXI16 RP0,[RP3+12]
.org 0x19B0
    INC16 RP0 ; bios-dashboard.c:1022      INC16 RP0
.org 0x19B2
    STXI16 [RP3+12],RP0 ; bios-dashboard.c:1023      STXI16 [RP3+12],RP0
.org 0x19B5
    LDXI16 RP0,[RP3+12] ; bios-dashboard.c:1025      LDXI16 RP0,[RP3+12]
.org 0x19B8
    LDI16 RP1,0x0003 ; bios-dashboard.c:1026      LDI16 RP1,0x0003
.org 0x19BC
    AND R0,R2 ; bios-dashboard.c:1027      AND R0,R2
.org 0x19BE
    AND R1,R3 ; bios-dashboard.c:1028      AND R1,R3
.org 0x19C0
    LDI16 RP1,0x0000 ; bios-dashboard.c:1029      LDI16 RP1,0x0000
.org 0x19C4
    CMP16 RP0,RP1 ; bios-dashboard.c:1030      CMP16 RP0,RP1
.org 0x19C6
    BEQ +3 ; bios-dashboard.c:1031      BEQ +3
.org 0x19C8
    JMP 0x1A0D ; bios-dashboard.c:1032      JMP L_88
.org 0x19CB
    LDI16 RP0,0x0016 ; bios-dashboard.c:1034      LDI16 RP0,0x0016
.org 0x19CF
    PUSH16 RP0 ; bios-dashboard.c:1035      PUSH16 RP0
.org 0x19D1
    LDI16 RP0,0x000E ; bios-dashboard.c:1036      LDI16 RP0,0x000E
.org 0x19D5
    PUSH16 RP0 ; bios-dashboard.c:1037      PUSH16 RP0
.org 0x19D7
    CALL 0x0F9D ; bios-dashboard.c:1038      CALL c_61686E385F6D696C6C6973
.org 0x19DA
    PUSH16 RP0 ; bios-dashboard.c:1039      PUSH16 RP0
.org 0x19DC
    CALL 0x1086 ; bios-dashboard.c:1040      CALL fn_hex_at_29
.org 0x19DF
    ADJSP +6 ; bios-dashboard.c:1041      ADJSP +6
.org 0x19E1
    LDI16 RP0,0x0016 ; bios-dashboard.c:1043      LDI16 RP0,0x0016
.org 0x19E5
    PUSH16 RP0 ; bios-dashboard.c:1044      PUSH16 RP0
.org 0x19E7
    LDI16 RP0,0x000F ; bios-dashboard.c:1045      LDI16 RP0,0x000F
.org 0x19EB
    PUSH16 RP0 ; bios-dashboard.c:1046      PUSH16 RP0
.org 0x19ED
    LDXI16 RP0,[RP3+6] ; bios-dashboard.c:1047      LDXI16 RP0,[RP3+6]
.org 0x19F0
    PUSH16 RP0 ; bios-dashboard.c:1048      PUSH16 RP0
.org 0x19F2
    CALL 0x1086 ; bios-dashboard.c:1049      CALL fn_hex_at_29
.org 0x19F5
    ADJSP +6 ; bios-dashboard.c:1050      ADJSP +6
.org 0x19F7
    LDI16 RP0,0x0016 ; bios-dashboard.c:1052      LDI16 RP0,0x0016
.org 0x19FB
    PUSH16 RP0 ; bios-dashboard.c:1053      PUSH16 RP0
.org 0x19FD
    LDI16 RP0,0x0011 ; bios-dashboard.c:1054      LDI16 RP0,0x0011
.org 0x1A01
    PUSH16 RP0 ; bios-dashboard.c:1055      PUSH16 RP0
.org 0x1A03
    LDXI16 RP0,[RP3+18] ; bios-dashboard.c:1056      LDXI16 RP0,[RP3+18]
.org 0x1A06
    PUSH16 RP0 ; bios-dashboard.c:1057      PUSH16 RP0
.org 0x1A08
    CALL 0x1086 ; bios-dashboard.c:1058      CALL fn_hex_at_29
.org 0x1A0B
    ADJSP +6 ; bios-dashboard.c:1059      ADJSP +6
.org 0x1A0D
    JMP 0x1754 ; bios-dashboard.c:1065      JMP L_55
.org 0x1A10
    LDI16 RP0,0x0000 ; bios-dashboard.c:1069      LDI16 RP0,0
.org 0x1A14
    LDI16 RP1,0x0015 ; bios-dashboard.c:1071      LDI16 RP1,21
.org 0x1A18
    ADD16 RP3,RP1 ; bios-dashboard.c:1072      ADD16 RP3,RP1
.org 0x1A1A
    RET ; bios-dashboard.c:1073      RET
.org 0x1A1B
    HALT ; bios-dashboard.c:1075      HALT
.org 0x1A1C
    JR -3 ; bios-dashboard.c:1076      JR __frame_fault
.org 0x1A1E
    .byte 0x41,0x20,0x48,0x20,0x4E,0x20,0x2D,0x20,0x38,0x20,0x20,0x20,0x2F,0x20,0x20,0x20
.org 0x1A2E
    .byte 0x42,0x20,0x49,0x20,0x4F,0x20,0x53,0x00
.org 0x1A36
    .byte 0x4E,0x41,0x54,0x49,0x56,0x45,0x20,0x43,0x20,0x53,0x44,0x4B,0x20,0x31,0x2E,0x30
.org 0x1A46
    .byte 0x20,0x20,0x2F,0x20,0x20,0x4D,0x38,0x43,0x2E,0x32,0x00
.org 0x1A51
    .byte 0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D
.org 0x1A61
    .byte 0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D,0x2D
.org 0x1A71
    .byte 0x2D,0x2D,0x00
.org 0x1A74
    .byte 0x42,0x49,0x4F,0x53,0x20,0x41,0x42,0x49,0x20,0x20,0x20,0x20,0x20,0x48,0x45,0x58
.org 0x1A84
    .byte 0x00
.org 0x1A85
    .byte 0x45,0x58,0x50,0x41,0x4E,0x53,0x49,0x4F,0x4E,0x00
.org 0x1A8F
    .byte 0x35,0x31,0x32,0x20,0x4B,0x49,0x42,0x00
.org 0x1A97
    .byte 0x31,0x20,0x4D,0x49,0x42,0x00
.org 0x1A9D
    .byte 0x42,0x41,0x4E,0x4B,0x20,0x53,0x45,0x4C,0x45,0x43,0x54,0x20,0x2F,0x20,0x52,0x45
.org 0x1AAD
    .byte 0x41,0x44,0x42,0x41,0x43,0x4B,0x20,0x4F,0x4B,0x00
.org 0x1AB7
    .byte 0x42,0x41,0x4E,0x4B,0x20,0x54,0x45,0x53,0x54,0x20,0x46,0x41,0x49,0x4C,0x45,0x44
.org 0x1AC7
    .byte 0x00
.org 0x1AC8
    .byte 0x53,0x44,0x20,0x52,0x45,0x41,0x44,0x20,0x2F,0x20,0x48,0x45,0x41,0x44,0x45,0x52
.org 0x1AD8
    .byte 0x20,0x4F,0x4B,0x00
.org 0x1ADC
    .byte 0x53,0x44,0x20,0x52,0x45,0x41,0x44,0x20,0x46,0x41,0x49,0x4C,0x45,0x44,0x00
.org 0x1AEB
    .byte 0x53,0x45,0x43,0x54,0x4F,0x52,0x20,0x43,0x4F,0x55,0x4E,0x54,0x20,0x48,0x45,0x58
.org 0x1AFB
    .byte 0x00
.org 0x1AFC
    .byte 0x55,0x50,0x54,0x49,0x4D,0x45,0x20,0x48,0x45,0x58,0x00
.org 0x1B07
    .byte 0x50,0x41,0x44,0x20,0x53,0x54,0x41,0x54,0x45,0x20,0x48,0x45,0x58,0x00
.org 0x1B15
    .byte 0x4B,0x45,0x59,0x20,0x53,0x43,0x41,0x4E,0x20,0x48,0x45,0x58,0x00
.org 0x1B22
    .byte 0x47,0x50,0x49,0x4F,0x20,0x4F,0x55,0x54,0x20,0x48,0x45,0x58,0x00
.org 0x1B2F
    .byte 0x41,0x52,0x52,0x4F,0x57,0x53,0x20,0x4D,0x4F,0x56,0x45,0x20,0x20,0x2F,0x20,0x20
.org 0x1B3F
    .byte 0x5A,0x20,0x54,0x4F,0x4E,0x45,0x20,0x2B,0x20,0x47,0x50,0x49,0x4F,0x00
.org 0x1B4D
    .byte 0x45,0x4E,0x54,0x45,0x52,0x20,0x4F,0x52,0x20,0x53,0x54,0x41,0x52,0x54,0x20,0x54
.org 0x1B5D
    .byte 0x4F,0x20,0x52,0x45,0x42,0x4F,0x4F,0x54,0x00
.org 0x1B66
    .byte 0x43,0x20,0x41,0x50,0x50,0x4C,0x49,0x43,0x41,0x54,0x49,0x4F,0x4E,0x20,0x4F,0x4E
.org 0x1B76
    .byte 0x4C,0x49,0x4E,0x45,0x00
.org 0x1B7B
    .byte 0x2D,0x2D,0x2D,0x2D,0x00
.org 0x1B80
    .byte 0x00,0x01,0x10,0x00,0x00,0x12,0x21,0x00,0x01,0x22,0x22,0x10,0x12,0x21,0x12,0x21
.org 0x1B90
    .byte 0x11,0x11,0x11,0x11,0x10,0x01,0x10,0x01,0x00,0x10,0x01,0x00,0x00,0x20,0x02,0x00
.org 0x1BA0
    RET ; ahn8_hal.c:20      RET
.org 0x1BA1
    LDI16 RP1,0x0008 ; ahn8_hal.c:24      LDI16 RP1,8
.org 0x1BA5
    SUB16 RP3,RP1 ; ahn8_hal.c:25      SUB16 RP3,RP1
.org 0x1BA7
    LDI16 RP1,0xA000 ; ahn8_hal.c:26      LDI16 RP1,0xA000
.org 0x1BAB
    CMP16 RP3,RP1 ; ahn8_hal.c:27      CMP16 RP3,RP1
.org 0x1BAD
    BHS +3 ; ahn8_hal.c:28      BHS +3
.org 0x1BAF
    JMP 0x25E3 ; ahn8_hal.c:29      JMP __frame_fault
.org 0x1BB2
    LDS16 RP0,[SP+2] ; ahn8_hal.c:30      LDS16 RP0,[SP+2]
.org 0x1BB5
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:31      STXI16 [RP3+0],RP0
.org 0x1BB8
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:34      LDXI16 RP0,[RP3+0]
.org 0x1BBB
    LDI16 RP1,0x0007 ; ahn8_hal.c:35      LDI16 RP1,0x0007
.org 0x1BBF
    CMP16 RP0,RP1 ; ahn8_hal.c:36      CMP16 RP0,RP1
.org 0x1BC1
    BHI +3 ; ahn8_hal.c:37      BHI +3
.org 0x1BC3
    JMP 0x1BCD ; ahn8_hal.c:38      JMP L_4
.org 0x1BC6
    LDI16 RP0,0x0082 ; ahn8_hal.c:39      LDI16 RP0,0x0082
.org 0x1BCA
    JMP 0x1BEB ; ahn8_hal.c:40      JMP L_1
.org 0x1BCD
    LDI16 RP0,0xF100 ; ahn8_hal.c:43      LDI16 RP0,0xF100
.org 0x1BD1
    PUSH16 RP0 ; ahn8_hal.c:44      PUSH16 RP0
.org 0x1BD3
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:45      LDXI16 RP0,[RP3+0]
.org 0x1BD6
    LDI R1,0x00 ; ahn8_hal.c:46      LDI R1,0
.org 0x1BD9
    LDI R1,0x00 ; ahn8_hal.c:47      LDI R1,0
.org 0x1BDC
    POP16 RP1 ; ahn8_hal.c:48      POP16 RP1
.org 0x1BDE
    STX [RP1],R0 ; ahn8_hal.c:49      STX [RP1],R0
.org 0x1BE0
    LDI16 RP0,0x0000 ; ahn8_hal.c:50      LDI16 RP0,0x0000
.org 0x1BE4
    JMP 0x1BEB ; ahn8_hal.c:51      JMP L_1
.org 0x1BE7
    LDI16 RP0,0x0000 ; ahn8_hal.c:53      LDI16 RP0,0
.org 0x1BEB
    LDI16 RP1,0x0008 ; ahn8_hal.c:55      LDI16 RP1,8
.org 0x1BEF
    ADD16 RP3,RP1 ; ahn8_hal.c:56      ADD16 RP3,RP1
.org 0x1BF1
    RET ; ahn8_hal.c:57      RET
.org 0x1BF2
    LDI16 RP1,0x0008 ; ahn8_hal.c:61      LDI16 RP1,8
.org 0x1BF6
    SUB16 RP3,RP1 ; ahn8_hal.c:62      SUB16 RP3,RP1
.org 0x1BF8
    LDI16 RP1,0xA000 ; ahn8_hal.c:63      LDI16 RP1,0xA000
.org 0x1BFC
    CMP16 RP3,RP1 ; ahn8_hal.c:64      CMP16 RP3,RP1
.org 0x1BFE
    BHS +3 ; ahn8_hal.c:65      BHS +3
.org 0x1C00
    JMP 0x25E3 ; ahn8_hal.c:66      JMP __frame_fault
.org 0x1C03
    LDS16 RP0,[SP+6] ; ahn8_hal.c:67      LDS16 RP0,[SP+6]
.org 0x1C06
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:68      STXI16 [RP3+0],RP0
.org 0x1C09
    LDS16 RP0,[SP+4] ; ahn8_hal.c:69      LDS16 RP0,[SP+4]
.org 0x1C0C
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:70      STXI16 [RP3+2],RP0
.org 0x1C0F
    LDS16 RP0,[SP+2] ; ahn8_hal.c:71      LDS16 RP0,[SP+2]
.org 0x1C12
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:72      STXI16 [RP3+4],RP0
.org 0x1C15
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:76      LDXI16 RP0,[RP3+4]
.org 0x1C18
    OR R0,R1 ; ahn8_hal.c:77      OR R0,R1
.org 0x1C1A
    BNE +3 ; ahn8_hal.c:78      BNE +3
.org 0x1C1C
    JMP 0x1C4C ; ahn8_hal.c:79      JMP L_12
.org 0x1C1F
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:80      LDXI16 RP0,[RP3+4]
.org 0x1C22
    DEC16 RP0 ; ahn8_hal.c:81      DEC16 RP0
.org 0x1C24
    PUSH16 RP0 ; ahn8_hal.c:82      PUSH16 RP0
.org 0x1C26
    LDI16 RP0,0xFFFF ; ahn8_hal.c:83      LDI16 RP0,0xFFFF
.org 0x1C2A
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:84      LDXI16 RP1,[RP3+0]
.org 0x1C2D
    SUB16 RP0,RP1 ; ahn8_hal.c:85      SUB16 RP0,RP1
.org 0x1C2F
    MOV16 RP1,RP0 ; ahn8_hal.c:86      MOV16 RP1,RP0
.org 0x1C31
    POP16 RP0 ; ahn8_hal.c:87      POP16 RP0
.org 0x1C33
    CMP16 RP0,RP1 ; ahn8_hal.c:88      CMP16 RP0,RP1
.org 0x1C35
    LDI16 RP0,0x0001 ; ahn8_hal.c:89      LDI16 RP0,1
.org 0x1C39
    BHI +4 ; ahn8_hal.c:90      BHI +4
.org 0x1C3B
    LDI16 RP0,0x0000 ; ahn8_hal.c:91      LDI16 RP0,0
.org 0x1C3F
    OR R0,R1 ; ahn8_hal.c:92      OR R0,R1
.org 0x1C41
    LDI16 RP0,0x0000 ; ahn8_hal.c:93      LDI16 RP0,0
.org 0x1C45
    BEQ +2 ; ahn8_hal.c:94      BEQ +2
.org 0x1C47
    INC16 RP0 ; ahn8_hal.c:95      INC16 RP0
.org 0x1C49
    JMP 0x1C50 ; ahn8_hal.c:96      JMP L_13
.org 0x1C4C
    LDI16 RP0,0x0000 ; ahn8_hal.c:98      LDI16 RP0,0
.org 0x1C50
    OR R0,R1 ; ahn8_hal.c:100      OR R0,R1
.org 0x1C52
    BNE +3 ; ahn8_hal.c:101      BNE +3
.org 0x1C54
    JMP 0x1C5E ; ahn8_hal.c:102      JMP L_10
.org 0x1C57
    LDI16 RP0,0x0082 ; ahn8_hal.c:103      LDI16 RP0,0x0082
.org 0x1C5B
    JMP 0x1CAC ; ahn8_hal.c:104      JMP L_6
.org 0x1C5E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:107      LDXI16 RP0,[RP3+0]
.org 0x1C61
    PUSH16 RP0 ; ahn8_hal.c:108      PUSH16 RP0
.org 0x1C63
    CALL 0x2520 ; ahn8_hal.c:109      CALL fn_vaddr_29
.org 0x1C66
    ADJSP +2 ; ahn8_hal.c:110      ADJSP +2
.org 0x1C68
    LDI16 RP0,0x0000 ; ahn8_hal.c:112      LDI16 RP0,0x0000
.org 0x1C6C
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:113      STXI16 [RP3+6],RP0
.org 0x1C6F
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:115      LDXI16 RP0,[RP3+6]
.org 0x1C72
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:116      LDXI16 RP1,[RP3+4]
.org 0x1C75
    CMP16 RP0,RP1 ; ahn8_hal.c:117      CMP16 RP0,RP1
.org 0x1C77
    BLO +3 ; ahn8_hal.c:118      BLO +3
.org 0x1C79
    JMP 0x1CA1 ; ahn8_hal.c:119      JMP L_17
.org 0x1C7C
    LDI16 RP0,0xF106 ; ahn8_hal.c:120      LDI16 RP0,0xF106
.org 0x1C80
    PUSH16 RP0 ; ahn8_hal.c:121      PUSH16 RP0
.org 0x1C82
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:122      LDXI16 RP0,[RP3+2]
.org 0x1C85
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:123      LDXI16 RP1,[RP3+6]
.org 0x1C88
    ADD16 RP0,RP1 ; ahn8_hal.c:124      ADD16 RP0,RP1
.org 0x1C8A
    LDX R0,[RP0] ; ahn8_hal.c:125      LDX R0,[RP0]
.org 0x1C8C
    LDI R1,0x00 ; ahn8_hal.c:126      LDI R1,0
.org 0x1C8F
    LDI R1,0x00 ; ahn8_hal.c:127      LDI R1,0
.org 0x1C92
    POP16 RP1 ; ahn8_hal.c:128      POP16 RP1
.org 0x1C94
    STX [RP1],R0 ; ahn8_hal.c:129      STX [RP1],R0
.org 0x1C96
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:131      LDXI16 RP0,[RP3+6]
.org 0x1C99
    INC16 RP0 ; ahn8_hal.c:132      INC16 RP0
.org 0x1C9B
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:133      STXI16 [RP3+6],RP0
.org 0x1C9E
    JMP 0x1C6F ; ahn8_hal.c:134      JMP L_15
.org 0x1CA1
    LDI16 RP0,0x0000 ; ahn8_hal.c:138      LDI16 RP0,0x0000
.org 0x1CA5
    JMP 0x1CAC ; ahn8_hal.c:139      JMP L_6
.org 0x1CA8
    LDI16 RP0,0x0000 ; ahn8_hal.c:141      LDI16 RP0,0
.org 0x1CAC
    LDI16 RP1,0x0008 ; ahn8_hal.c:143      LDI16 RP1,8
.org 0x1CB0
    ADD16 RP3,RP1 ; ahn8_hal.c:144      ADD16 RP3,RP1
.org 0x1CB2
    RET ; ahn8_hal.c:145      RET
.org 0x1CB3
    LDI16 RP1,0x0008 ; ahn8_hal.c:149      LDI16 RP1,8
.org 0x1CB7
    SUB16 RP3,RP1 ; ahn8_hal.c:150      SUB16 RP3,RP1
.org 0x1CB9
    LDI16 RP1,0xA000 ; ahn8_hal.c:151      LDI16 RP1,0xA000
.org 0x1CBD
    CMP16 RP3,RP1 ; ahn8_hal.c:152      CMP16 RP3,RP1
.org 0x1CBF
    BHS +3 ; ahn8_hal.c:153      BHS +3
.org 0x1CC1
    JMP 0x25E3 ; ahn8_hal.c:154      JMP __frame_fault
.org 0x1CC4
    LDS16 RP0,[SP+6] ; ahn8_hal.c:155      LDS16 RP0,[SP+6]
.org 0x1CC7
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:156      STXI16 [RP3+0],RP0
.org 0x1CCA
    LDS16 RP0,[SP+4] ; ahn8_hal.c:157      LDS16 RP0,[SP+4]
.org 0x1CCD
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:158      STXI16 [RP3+2],RP0
.org 0x1CD0
    LDS16 RP0,[SP+2] ; ahn8_hal.c:159      LDS16 RP0,[SP+2]
.org 0x1CD3
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:160      STXI16 [RP3+4],RP0
.org 0x1CD6
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:164      LDXI16 RP0,[RP3+4]
.org 0x1CD9
    OR R0,R1 ; ahn8_hal.c:165      OR R0,R1
.org 0x1CDB
    BNE +3 ; ahn8_hal.c:166      BNE +3
.org 0x1CDD
    JMP 0x1D0D ; ahn8_hal.c:167      JMP L_24
.org 0x1CE0
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:168      LDXI16 RP0,[RP3+4]
.org 0x1CE3
    DEC16 RP0 ; ahn8_hal.c:169      DEC16 RP0
.org 0x1CE5
    PUSH16 RP0 ; ahn8_hal.c:170      PUSH16 RP0
.org 0x1CE7
    LDI16 RP0,0xFFFF ; ahn8_hal.c:171      LDI16 RP0,0xFFFF
.org 0x1CEB
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:172      LDXI16 RP1,[RP3+0]
.org 0x1CEE
    SUB16 RP0,RP1 ; ahn8_hal.c:173      SUB16 RP0,RP1
.org 0x1CF0
    MOV16 RP1,RP0 ; ahn8_hal.c:174      MOV16 RP1,RP0
.org 0x1CF2
    POP16 RP0 ; ahn8_hal.c:175      POP16 RP0
.org 0x1CF4
    CMP16 RP0,RP1 ; ahn8_hal.c:176      CMP16 RP0,RP1
.org 0x1CF6
    LDI16 RP0,0x0001 ; ahn8_hal.c:177      LDI16 RP0,1
.org 0x1CFA
    BHI +4 ; ahn8_hal.c:178      BHI +4
.org 0x1CFC
    LDI16 RP0,0x0000 ; ahn8_hal.c:179      LDI16 RP0,0
.org 0x1D00
    OR R0,R1 ; ahn8_hal.c:180      OR R0,R1
.org 0x1D02
    LDI16 RP0,0x0000 ; ahn8_hal.c:181      LDI16 RP0,0
.org 0x1D06
    BEQ +2 ; ahn8_hal.c:182      BEQ +2
.org 0x1D08
    INC16 RP0 ; ahn8_hal.c:183      INC16 RP0
.org 0x1D0A
    JMP 0x1D11 ; ahn8_hal.c:184      JMP L_25
.org 0x1D0D
    LDI16 RP0,0x0000 ; ahn8_hal.c:186      LDI16 RP0,0
.org 0x1D11
    OR R0,R1 ; ahn8_hal.c:188      OR R0,R1
.org 0x1D13
    BNE +3 ; ahn8_hal.c:189      BNE +3
.org 0x1D15
    JMP 0x1D1F ; ahn8_hal.c:190      JMP L_22
.org 0x1D18
    LDI16 RP0,0x0082 ; ahn8_hal.c:191      LDI16 RP0,0x0082
.org 0x1D1C
    JMP 0x1D6D ; ahn8_hal.c:192      JMP L_18
.org 0x1D1F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:195      LDXI16 RP0,[RP3+0]
.org 0x1D22
    PUSH16 RP0 ; ahn8_hal.c:196      PUSH16 RP0
.org 0x1D24
    CALL 0x2520 ; ahn8_hal.c:197      CALL fn_vaddr_29
.org 0x1D27
    ADJSP +2 ; ahn8_hal.c:198      ADJSP +2
.org 0x1D29
    LDI16 RP0,0x0000 ; ahn8_hal.c:200      LDI16 RP0,0x0000
.org 0x1D2D
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:201      STXI16 [RP3+6],RP0
.org 0x1D30
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:203      LDXI16 RP0,[RP3+6]
.org 0x1D33
    LDXI16 RP1,[RP3+4] ; ahn8_hal.c:204      LDXI16 RP1,[RP3+4]
.org 0x1D36
    CMP16 RP0,RP1 ; ahn8_hal.c:205      CMP16 RP0,RP1
.org 0x1D38
    BLO +3 ; ahn8_hal.c:206      BLO +3
.org 0x1D3A
    JMP 0x1D62 ; ahn8_hal.c:207      JMP L_29
.org 0x1D3D
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:208      LDXI16 RP0,[RP3+2]
.org 0x1D40
    LDXI16 RP1,[RP3+6] ; ahn8_hal.c:209      LDXI16 RP1,[RP3+6]
.org 0x1D43
    ADD16 RP0,RP1 ; ahn8_hal.c:210      ADD16 RP0,RP1
.org 0x1D45
    PUSH16 RP0 ; ahn8_hal.c:211      PUSH16 RP0
.org 0x1D47
    LDI16 RP0,0xF106 ; ahn8_hal.c:212      LDI16 RP0,0xF106
.org 0x1D4B
    LDX R0,[RP0] ; ahn8_hal.c:213      LDX R0,[RP0]
.org 0x1D4D
    LDI R1,0x00 ; ahn8_hal.c:214      LDI R1,0
.org 0x1D50
    LDI R1,0x00 ; ahn8_hal.c:215      LDI R1,0
.org 0x1D53
    POP16 RP1 ; ahn8_hal.c:216      POP16 RP1
.org 0x1D55
    STX [RP1],R0 ; ahn8_hal.c:217      STX [RP1],R0
.org 0x1D57
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:219      LDXI16 RP0,[RP3+6]
.org 0x1D5A
    INC16 RP0 ; ahn8_hal.c:220      INC16 RP0
.org 0x1D5C
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:221      STXI16 [RP3+6],RP0
.org 0x1D5F
    JMP 0x1D30 ; ahn8_hal.c:222      JMP L_27
.org 0x1D62
    LDI16 RP0,0x0000 ; ahn8_hal.c:226      LDI16 RP0,0x0000
.org 0x1D66
    JMP 0x1D6D ; ahn8_hal.c:227      JMP L_18
.org 0x1D69
    LDI16 RP0,0x0000 ; ahn8_hal.c:229      LDI16 RP0,0
.org 0x1D6D
    LDI16 RP1,0x0008 ; ahn8_hal.c:231      LDI16 RP1,8
.org 0x1D71
    ADD16 RP3,RP1 ; ahn8_hal.c:232      ADD16 RP3,RP1
.org 0x1D73
    RET ; ahn8_hal.c:233      RET
.org 0x1D74
    LDI16 RP1,0x0008 ; ahn8_hal.c:237      LDI16 RP1,8
.org 0x1D78
    SUB16 RP3,RP1 ; ahn8_hal.c:238      SUB16 RP3,RP1
.org 0x1D7A
    LDI16 RP1,0xA000 ; ahn8_hal.c:239      LDI16 RP1,0xA000
.org 0x1D7E
    CMP16 RP3,RP1 ; ahn8_hal.c:240      CMP16 RP3,RP1
.org 0x1D80
    BHS +3 ; ahn8_hal.c:241      BHS +3
.org 0x1D82
    JMP 0x25E3 ; ahn8_hal.c:242      JMP __frame_fault
.org 0x1D85
    LDS16 RP0,[SP+4] ; ahn8_hal.c:243      LDS16 RP0,[SP+4]
.org 0x1D88
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:244      STXI16 [RP3+0],RP0
.org 0x1D8B
    LDS16 RP0,[SP+2] ; ahn8_hal.c:245      LDS16 RP0,[SP+2]
.org 0x1D8E
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:246      STXI16 [RP3+2],RP0
.org 0x1D91
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:249      LDXI16 RP0,[RP3+0]
.org 0x1D94
    LDI16 RP1,0x00FF ; ahn8_hal.c:250      LDI16 RP1,0x00FF
.org 0x1D98
    CMP16 RP0,RP1 ; ahn8_hal.c:251      CMP16 RP0,RP1
.org 0x1D9A
    BLS +3 ; ahn8_hal.c:252      BLS +3
.org 0x1D9C
    JMP 0x1DBF ; ahn8_hal.c:253      JMP L_35
.org 0x1D9F
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:254      LDXI16 RP0,[RP3+2]
.org 0x1DA2
    LDI16 RP1,0x0FFF ; ahn8_hal.c:255      LDI16 RP1,0x0FFF
.org 0x1DA6
    CMP16 RP0,RP1 ; ahn8_hal.c:256      CMP16 RP0,RP1
.org 0x1DA8
    LDI16 RP0,0x0001 ; ahn8_hal.c:257      LDI16 RP0,1
.org 0x1DAC
    BHI +4 ; ahn8_hal.c:258      BHI +4
.org 0x1DAE
    LDI16 RP0,0x0000 ; ahn8_hal.c:259      LDI16 RP0,0
.org 0x1DB2
    OR R0,R1 ; ahn8_hal.c:260      OR R0,R1
.org 0x1DB4
    LDI16 RP0,0x0000 ; ahn8_hal.c:261      LDI16 RP0,0
.org 0x1DB8
    BEQ +2 ; ahn8_hal.c:262      BEQ +2
.org 0x1DBA
    INC16 RP0 ; ahn8_hal.c:263      INC16 RP0
.org 0x1DBC
    JMP 0x1DC3 ; ahn8_hal.c:264      JMP L_36
.org 0x1DBF
    LDI16 RP0,0x0001 ; ahn8_hal.c:266      LDI16 RP0,1
.org 0x1DC3
    OR R0,R1 ; ahn8_hal.c:268      OR R0,R1
.org 0x1DC5
    BNE +3 ; ahn8_hal.c:269      BNE +3
.org 0x1DC7
    JMP 0x1DD1 ; ahn8_hal.c:270      JMP L_33
.org 0x1DCA
    LDI16 RP0,0x0082 ; ahn8_hal.c:271      LDI16 RP0,0x0082
.org 0x1DCE
    JMP 0x1E54 ; ahn8_hal.c:272      JMP L_30
.org 0x1DD1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:275      LDXI16 RP0,[RP3+0]
.org 0x1DD4
    SHL R0 ; ahn8_hal.c:276      SHL R0
.org 0x1DD6
    RCL R1 ; ahn8_hal.c:277      RCL R1
.org 0x1DD8
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:278      STXI16 [RP3+0],RP0
.org 0x1DDB
    LDI16 RP0,0xF110 ; ahn8_hal.c:280      LDI16 RP0,0xF110
.org 0x1DDF
    PUSH16 RP0 ; ahn8_hal.c:281      PUSH16 RP0
.org 0x1DE1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:282      LDXI16 RP0,[RP3+0]
.org 0x1DE4
    LDI R1,0x00 ; ahn8_hal.c:283      LDI R1,0
.org 0x1DE7
    LDI R1,0x00 ; ahn8_hal.c:284      LDI R1,0
.org 0x1DEA
    POP16 RP1 ; ahn8_hal.c:285      POP16 RP1
.org 0x1DEC
    STX [RP1],R0 ; ahn8_hal.c:286      STX [RP1],R0
.org 0x1DEE
    LDI16 RP0,0xF111 ; ahn8_hal.c:288      LDI16 RP0,0xF111
.org 0x1DF2
    PUSH16 RP0 ; ahn8_hal.c:289      PUSH16 RP0
.org 0x1DF4
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:290      LDXI16 RP0,[RP3+0]
.org 0x1DF7
    LDI16 RP1,0x0008 ; ahn8_hal.c:291      LDI16 RP1,0x0008
.org 0x1DFB
    ANDI R2,0x0F ; ahn8_hal.c:292      ANDI R2,15
.org 0x1DFE
    BEQ +8 ; ahn8_hal.c:293      BEQ L_38
.org 0x1E00
    SHR R1 ; ahn8_hal.c:295      SHR R1
.org 0x1E02
    RCR R0 ; ahn8_hal.c:296      RCR R0
.org 0x1E04
    DEC R2 ; ahn8_hal.c:297      DEC R2
.org 0x1E06
    BNE -8 ; ahn8_hal.c:298      BNE L_37
.org 0x1E08
    LDI R1,0x00 ; ahn8_hal.c:300      LDI R1,0
.org 0x1E0B
    LDI R1,0x00 ; ahn8_hal.c:301      LDI R1,0
.org 0x1E0E
    POP16 RP1 ; ahn8_hal.c:302      POP16 RP1
.org 0x1E10
    STX [RP1],R0 ; ahn8_hal.c:303      STX [RP1],R0
.org 0x1E12
    LDI16 RP0,0xF112 ; ahn8_hal.c:305      LDI16 RP0,0xF112
.org 0x1E16
    PUSH16 RP0 ; ahn8_hal.c:306      PUSH16 RP0
.org 0x1E18
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:307      LDXI16 RP0,[RP3+2]
.org 0x1E1B
    LDI R1,0x00 ; ahn8_hal.c:308      LDI R1,0
.org 0x1E1E
    LDI R1,0x00 ; ahn8_hal.c:309      LDI R1,0
.org 0x1E21
    POP16 RP1 ; ahn8_hal.c:310      POP16 RP1
.org 0x1E23
    STX [RP1],R0 ; ahn8_hal.c:311      STX [RP1],R0
.org 0x1E25
    LDI16 RP0,0xF112 ; ahn8_hal.c:313      LDI16 RP0,0xF112
.org 0x1E29
    PUSH16 RP0 ; ahn8_hal.c:314      PUSH16 RP0
.org 0x1E2B
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:315      LDXI16 RP0,[RP3+2]
.org 0x1E2E
    LDI16 RP1,0x0008 ; ahn8_hal.c:316      LDI16 RP1,0x0008
.org 0x1E32
    ANDI R2,0x0F ; ahn8_hal.c:317      ANDI R2,15
.org 0x1E35
    BEQ +8 ; ahn8_hal.c:318      BEQ L_40
.org 0x1E37
    SHR R1 ; ahn8_hal.c:320      SHR R1
.org 0x1E39
    RCR R0 ; ahn8_hal.c:321      RCR R0
.org 0x1E3B
    DEC R2 ; ahn8_hal.c:322      DEC R2
.org 0x1E3D
    BNE -8 ; ahn8_hal.c:323      BNE L_39
.org 0x1E3F
    LDI R1,0x00 ; ahn8_hal.c:325      LDI R1,0
.org 0x1E42
    LDI R1,0x00 ; ahn8_hal.c:326      LDI R1,0
.org 0x1E45
    POP16 RP1 ; ahn8_hal.c:327      POP16 RP1
.org 0x1E47
    STX [RP1],R0 ; ahn8_hal.c:328      STX [RP1],R0
.org 0x1E49
    LDI16 RP0,0x0000 ; ahn8_hal.c:330      LDI16 RP0,0x0000
.org 0x1E4D
    JMP 0x1E54 ; ahn8_hal.c:331      JMP L_30
.org 0x1E50
    LDI16 RP0,0x0000 ; ahn8_hal.c:333      LDI16 RP0,0
.org 0x1E54
    LDI16 RP1,0x0008 ; ahn8_hal.c:335      LDI16 RP1,8
.org 0x1E58
    ADD16 RP3,RP1 ; ahn8_hal.c:336      ADD16 RP3,RP1
.org 0x1E5A
    RET ; ahn8_hal.c:337      RET
.org 0x1E5B
    LDI16 RP1,0x0008 ; ahn8_hal.c:341      LDI16 RP1,8
.org 0x1E5F
    SUB16 RP3,RP1 ; ahn8_hal.c:342      SUB16 RP3,RP1
.org 0x1E61
    LDI16 RP1,0xA000 ; ahn8_hal.c:343      LDI16 RP1,0xA000
.org 0x1E65
    CMP16 RP3,RP1 ; ahn8_hal.c:344      CMP16 RP3,RP1
.org 0x1E67
    BHS +3 ; ahn8_hal.c:345      BHS +3
.org 0x1E69
    JMP 0x25E3 ; ahn8_hal.c:346      JMP __frame_fault
.org 0x1E6C
    LDS16 RP0,[SP+6] ; ahn8_hal.c:347      LDS16 RP0,[SP+6]
.org 0x1E6F
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:348      STXI16 [RP3+0],RP0
.org 0x1E72
    LDS16 RP0,[SP+4] ; ahn8_hal.c:349      LDS16 RP0,[SP+4]
.org 0x1E75
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:350      STXI16 [RP3+2],RP0
.org 0x1E78
    LDS16 RP0,[SP+2] ; ahn8_hal.c:351      LDS16 RP0,[SP+2]
.org 0x1E7B
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:352      STXI16 [RP3+4],RP0
.org 0x1E7E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:355      LDXI16 RP0,[RP3+0]
.org 0x1E81
    LDI16 RP1,0x0040 ; ahn8_hal.c:356      LDI16 RP1,0x0040
.org 0x1E85
    CMP16 RP0,RP1 ; ahn8_hal.c:357      CMP16 RP0,RP1
.org 0x1E87
    BLO +3 ; ahn8_hal.c:358      BLO +3
.org 0x1E89
    JMP 0x1EAC ; ahn8_hal.c:359      JMP L_46
.org 0x1E8C
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:360      LDXI16 RP0,[RP3+2]
.org 0x1E8F
    LDI16 RP1,0x0040 ; ahn8_hal.c:361      LDI16 RP1,0x0040
.org 0x1E93
    CMP16 RP0,RP1 ; ahn8_hal.c:362      CMP16 RP0,RP1
.org 0x1E95
    LDI16 RP0,0x0001 ; ahn8_hal.c:363      LDI16 RP0,1
.org 0x1E99
    BHS +4 ; ahn8_hal.c:364      BHS +4
.org 0x1E9B
    LDI16 RP0,0x0000 ; ahn8_hal.c:365      LDI16 RP0,0
.org 0x1E9F
    OR R0,R1 ; ahn8_hal.c:366      OR R0,R1
.org 0x1EA1
    LDI16 RP0,0x0000 ; ahn8_hal.c:367      LDI16 RP0,0
.org 0x1EA5
    BEQ +2 ; ahn8_hal.c:368      BEQ +2
.org 0x1EA7
    INC16 RP0 ; ahn8_hal.c:369      INC16 RP0
.org 0x1EA9
    JMP 0x1EB0 ; ahn8_hal.c:370      JMP L_47
.org 0x1EAC
    LDI16 RP0,0x0001 ; ahn8_hal.c:372      LDI16 RP0,1
.org 0x1EB0
    OR R0,R1 ; ahn8_hal.c:374      OR R0,R1
.org 0x1EB2
    BNE +3 ; ahn8_hal.c:375      BNE +3
.org 0x1EB4
    JMP 0x1EBE ; ahn8_hal.c:376      JMP L_44
.org 0x1EB7
    LDI16 RP0,0x0082 ; ahn8_hal.c:377      LDI16 RP0,0x0082
.org 0x1EBB
    JMP 0x1F09 ; ahn8_hal.c:378      JMP L_41
.org 0x1EBE
    LDI16 RP0,0xD600 ; ahn8_hal.c:381      LDI16 RP0,0xD600
.org 0x1EC2
    PUSH16 RP0 ; ahn8_hal.c:382      PUSH16 RP0
.org 0x1EC4
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:383      LDXI16 RP0,[RP3+2]
.org 0x1EC7
    LDI16 RP1,0x0007 ; ahn8_hal.c:384      LDI16 RP1,0x0007
.org 0x1ECB
    ANDI R2,0x0F ; ahn8_hal.c:385      ANDI R2,15
.org 0x1ECE
    BEQ +8 ; ahn8_hal.c:386      BEQ L_49
.org 0x1ED0
    SHL R0 ; ahn8_hal.c:388      SHL R0
.org 0x1ED2
    RCL R1 ; ahn8_hal.c:389      RCL R1
.org 0x1ED4
    DEC R2 ; ahn8_hal.c:390      DEC R2
.org 0x1ED6
    BNE -8 ; ahn8_hal.c:391      BNE L_48
.org 0x1ED8
    MOV16 RP1,RP0 ; ahn8_hal.c:393      MOV16 RP1,RP0
.org 0x1EDA
    POP16 RP0 ; ahn8_hal.c:394      POP16 RP0
.org 0x1EDC
    ADD16 RP0,RP1 ; ahn8_hal.c:395      ADD16 RP0,RP1
.org 0x1EDE
    PUSH16 RP0 ; ahn8_hal.c:396      PUSH16 RP0
.org 0x1EE0
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:397      LDXI16 RP0,[RP3+0]
.org 0x1EE3
    SHL R0 ; ahn8_hal.c:398      SHL R0
.org 0x1EE5
    RCL R1 ; ahn8_hal.c:399      RCL R1
.org 0x1EE7
    MOV16 RP1,RP0 ; ahn8_hal.c:400      MOV16 RP1,RP0
.org 0x1EE9
    POP16 RP0 ; ahn8_hal.c:401      POP16 RP0
.org 0x1EEB
    ADD16 RP0,RP1 ; ahn8_hal.c:402      ADD16 RP0,RP1
.org 0x1EED
    PUSH16 RP0 ; ahn8_hal.c:403      PUSH16 RP0
.org 0x1EEF
    CALL 0x2520 ; ahn8_hal.c:404      CALL fn_vaddr_29
.org 0x1EF2
    ADJSP +2 ; ahn8_hal.c:405      ADJSP +2
.org 0x1EF4
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:407      LDXI16 RP0,[RP3+4]
.org 0x1EF7
    PUSH16 RP0 ; ahn8_hal.c:408      PUSH16 RP0
.org 0x1EF9
    CALL 0x258A ; ahn8_hal.c:409      CALL fn_vword_30
.org 0x1EFC
    ADJSP +2 ; ahn8_hal.c:410      ADJSP +2
.org 0x1EFE
    LDI16 RP0,0x0000 ; ahn8_hal.c:411      LDI16 RP0,0x0000
.org 0x1F02
    JMP 0x1F09 ; ahn8_hal.c:412      JMP L_41
.org 0x1F05
    LDI16 RP0,0x0000 ; ahn8_hal.c:414      LDI16 RP0,0
.org 0x1F09
    LDI16 RP1,0x0008 ; ahn8_hal.c:416      LDI16 RP1,8
.org 0x1F0D
    ADD16 RP3,RP1 ; ahn8_hal.c:417      ADD16 RP3,RP1
.org 0x1F0F
    RET ; ahn8_hal.c:418      RET
.org 0x1F10
    LDI16 RP1,0x000A ; ahn8_hal.c:422      LDI16 RP1,10
.org 0x1F14
    SUB16 RP3,RP1 ; ahn8_hal.c:423      SUB16 RP3,RP1
.org 0x1F16
    LDI16 RP1,0xA000 ; ahn8_hal.c:424      LDI16 RP1,0xA000
.org 0x1F1A
    CMP16 RP3,RP1 ; ahn8_hal.c:425      CMP16 RP3,RP1
.org 0x1F1C
    BHS +3 ; ahn8_hal.c:426      BHS +3
.org 0x1F1E
    JMP 0x25E3 ; ahn8_hal.c:427      JMP __frame_fault
.org 0x1F21
    LDS16 RP0,[SP+10] ; ahn8_hal.c:428      LDS16 RP0,[SP+10]
.org 0x1F24
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:429      STXI16 [RP3+0],RP0
.org 0x1F27
    LDS16 RP0,[SP+8] ; ahn8_hal.c:430      LDS16 RP0,[SP+8]
.org 0x1F2A
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:431      STXI16 [RP3+2],RP0
.org 0x1F2D
    LDS16 RP0,[SP+6] ; ahn8_hal.c:432      LDS16 RP0,[SP+6]
.org 0x1F30
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:433      STXI16 [RP3+4],RP0
.org 0x1F33
    LDS16 RP0,[SP+4] ; ahn8_hal.c:434      LDS16 RP0,[SP+4]
.org 0x1F36
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:435      STXI16 [RP3+6],RP0
.org 0x1F39
    LDS16 RP0,[SP+2] ; ahn8_hal.c:436      LDS16 RP0,[SP+2]
.org 0x1F3C
    STXI16 [RP3+8],RP0 ; ahn8_hal.c:437      STXI16 [RP3+8],RP0
.org 0x1F3F
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:440      LDXI16 RP0,[RP3+0]
.org 0x1F42
    LDI16 RP1,0x0040 ; ahn8_hal.c:441      LDI16 RP1,0x0040
.org 0x1F46
    CMP16 RP0,RP1 ; ahn8_hal.c:442      CMP16 RP0,RP1
.org 0x1F48
    BLO +3 ; ahn8_hal.c:443      BLO +3
.org 0x1F4A
    JMP 0x1F6D ; ahn8_hal.c:444      JMP L_55
.org 0x1F4D
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:445      LDXI16 RP0,[RP3+8]
.org 0x1F50
    LDI16 RP1,0x0003 ; ahn8_hal.c:446      LDI16 RP1,0x0003
.org 0x1F54
    CMP16 RP0,RP1 ; ahn8_hal.c:447      CMP16 RP0,RP1
.org 0x1F56
    LDI16 RP0,0x0001 ; ahn8_hal.c:448      LDI16 RP0,1
.org 0x1F5A
    BHI +4 ; ahn8_hal.c:449      BHI +4
.org 0x1F5C
    LDI16 RP0,0x0000 ; ahn8_hal.c:450      LDI16 RP0,0
.org 0x1F60
    OR R0,R1 ; ahn8_hal.c:451      OR R0,R1
.org 0x1F62
    LDI16 RP0,0x0000 ; ahn8_hal.c:452      LDI16 RP0,0
.org 0x1F66
    BEQ +2 ; ahn8_hal.c:453      BEQ +2
.org 0x1F68
    INC16 RP0 ; ahn8_hal.c:454      INC16 RP0
.org 0x1F6A
    JMP 0x1F71 ; ahn8_hal.c:455      JMP L_56
.org 0x1F6D
    LDI16 RP0,0x0001 ; ahn8_hal.c:457      LDI16 RP0,1
.org 0x1F71
    OR R0,R1 ; ahn8_hal.c:459      OR R0,R1
.org 0x1F73
    BNE +3 ; ahn8_hal.c:460      BNE +3
.org 0x1F75
    JMP 0x1F7F ; ahn8_hal.c:461      JMP L_53
.org 0x1F78
    LDI16 RP0,0x0082 ; ahn8_hal.c:462      LDI16 RP0,0x0082
.org 0x1F7C
    JMP 0x1FEE ; ahn8_hal.c:463      JMP L_50
.org 0x1F7F
    LDI16 RP0,0xF600 ; ahn8_hal.c:466      LDI16 RP0,0xF600
.org 0x1F83
    PUSH16 RP0 ; ahn8_hal.c:467      PUSH16 RP0
.org 0x1F85
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:468      LDXI16 RP0,[RP3+0]
.org 0x1F88
    SHL R0 ; ahn8_hal.c:469      SHL R0
.org 0x1F8A
    RCL R1 ; ahn8_hal.c:470      RCL R1
.org 0x1F8C
    SHL R0 ; ahn8_hal.c:471      SHL R0
.org 0x1F8E
    RCL R1 ; ahn8_hal.c:472      RCL R1
.org 0x1F90
    SHL R0 ; ahn8_hal.c:473      SHL R0
.org 0x1F92
    RCL R1 ; ahn8_hal.c:474      RCL R1
.org 0x1F94
    MOV16 RP1,RP0 ; ahn8_hal.c:475      MOV16 RP1,RP0
.org 0x1F96
    POP16 RP0 ; ahn8_hal.c:476      POP16 RP0
.org 0x1F98
    ADD16 RP0,RP1 ; ahn8_hal.c:477      ADD16 RP0,RP1
.org 0x1F9A
    PUSH16 RP0 ; ahn8_hal.c:478      PUSH16 RP0
.org 0x1F9C
    CALL 0x2520 ; ahn8_hal.c:479      CALL fn_vaddr_29
.org 0x1F9F
    ADJSP +2 ; ahn8_hal.c:480      ADJSP +2
.org 0x1FA1
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:481      LDXI16 RP0,[RP3+2]
.org 0x1FA4
    PUSH16 RP0 ; ahn8_hal.c:482      PUSH16 RP0
.org 0x1FA6
    CALL 0x258A ; ahn8_hal.c:483      CALL fn_vword_30
.org 0x1FA9
    ADJSP +2 ; ahn8_hal.c:484      ADJSP +2
.org 0x1FAB
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:485      LDXI16 RP0,[RP3+4]
.org 0x1FAE
    PUSH16 RP0 ; ahn8_hal.c:486      PUSH16 RP0
.org 0x1FB0
    CALL 0x258A ; ahn8_hal.c:487      CALL fn_vword_30
.org 0x1FB3
    ADJSP +2 ; ahn8_hal.c:488      ADJSP +2
.org 0x1FB5
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:490      LDXI16 RP0,[RP3+6]
.org 0x1FB8
    PUSH16 RP0 ; ahn8_hal.c:491      PUSH16 RP0
.org 0x1FBA
    CALL 0x258A ; ahn8_hal.c:492      CALL fn_vword_30
.org 0x1FBD
    ADJSP +2 ; ahn8_hal.c:493      ADJSP +2
.org 0x1FBF
    LDI16 RP0,0xF106 ; ahn8_hal.c:494      LDI16 RP0,0xF106
.org 0x1FC3
    PUSH16 RP0 ; ahn8_hal.c:495      PUSH16 RP0
.org 0x1FC5
    LDXI16 RP0,[RP3+8] ; ahn8_hal.c:496      LDXI16 RP0,[RP3+8]
.org 0x1FC8
    LDI R1,0x00 ; ahn8_hal.c:497      LDI R1,0
.org 0x1FCB
    LDI R1,0x00 ; ahn8_hal.c:498      LDI R1,0
.org 0x1FCE
    POP16 RP1 ; ahn8_hal.c:499      POP16 RP1
.org 0x1FD0
    STX [RP1],R0 ; ahn8_hal.c:500      STX [RP1],R0
.org 0x1FD2
    LDI16 RP0,0xF106 ; ahn8_hal.c:501      LDI16 RP0,0xF106
.org 0x1FD6
    PUSH16 RP0 ; ahn8_hal.c:502      PUSH16 RP0
.org 0x1FD8
    LDI16 RP0,0x0000 ; ahn8_hal.c:503      LDI16 RP0,0x0000
.org 0x1FDC
    LDI R1,0x00 ; ahn8_hal.c:504      LDI R1,0
.org 0x1FDF
    POP16 RP1 ; ahn8_hal.c:505      POP16 RP1
.org 0x1FE1
    STX [RP1],R0 ; ahn8_hal.c:506      STX [RP1],R0
.org 0x1FE3
    LDI16 RP0,0x0000 ; ahn8_hal.c:508      LDI16 RP0,0x0000
.org 0x1FE7
    JMP 0x1FEE ; ahn8_hal.c:509      JMP L_50
.org 0x1FEA
    LDI16 RP0,0x0000 ; ahn8_hal.c:511      LDI16 RP0,0
.org 0x1FEE
    LDI16 RP1,0x000A ; ahn8_hal.c:513      LDI16 RP1,10
.org 0x1FF2
    ADD16 RP3,RP1 ; ahn8_hal.c:514      ADD16 RP3,RP1
.org 0x1FF4
    RET ; ahn8_hal.c:515      RET
.org 0x1FF5
    LDI16 RP1,0x0008 ; ahn8_hal.c:519      LDI16 RP1,8
.org 0x1FF9
    SUB16 RP3,RP1 ; ahn8_hal.c:520      SUB16 RP3,RP1
.org 0x1FFB
    LDI16 RP1,0xA000 ; ahn8_hal.c:521      LDI16 RP1,0xA000
.org 0x1FFF
    CMP16 RP3,RP1 ; ahn8_hal.c:522      CMP16 RP3,RP1
.org 0x2001
    BHS +3 ; ahn8_hal.c:523      BHS +3
.org 0x2003
    JMP 0x25E3 ; ahn8_hal.c:524      JMP __frame_fault
.org 0x2006
    LDS16 RP0,[SP+4] ; ahn8_hal.c:525      LDS16 RP0,[SP+4]
.org 0x2009
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:526      STXI16 [RP3+0],RP0
.org 0x200C
    LDS16 RP0,[SP+2] ; ahn8_hal.c:527      LDS16 RP0,[SP+2]
.org 0x200F
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:528      STXI16 [RP3+2],RP0
.org 0x2012
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:531      LDXI16 RP0,[RP3+0]
.org 0x2015
    LDI16 RP1,0x0200 ; ahn8_hal.c:532      LDI16 RP1,0x0200
.org 0x2019
    CMP16 RP0,RP1 ; ahn8_hal.c:533      CMP16 RP0,RP1
.org 0x201B
    BLO +3 ; ahn8_hal.c:534      BLO +3
.org 0x201D
    JMP 0x2040 ; ahn8_hal.c:535      JMP L_62
.org 0x2020
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:536      LDXI16 RP0,[RP3+2]
.org 0x2023
    LDI16 RP1,0x0200 ; ahn8_hal.c:537      LDI16 RP1,0x0200
.org 0x2027
    CMP16 RP0,RP1 ; ahn8_hal.c:538      CMP16 RP0,RP1
.org 0x2029
    LDI16 RP0,0x0001 ; ahn8_hal.c:539      LDI16 RP0,1
.org 0x202D
    BHS +4 ; ahn8_hal.c:540      BHS +4
.org 0x202F
    LDI16 RP0,0x0000 ; ahn8_hal.c:541      LDI16 RP0,0
.org 0x2033
    OR R0,R1 ; ahn8_hal.c:542      OR R0,R1
.org 0x2035
    LDI16 RP0,0x0000 ; ahn8_hal.c:543      LDI16 RP0,0
.org 0x2039
    BEQ +2 ; ahn8_hal.c:544      BEQ +2
.org 0x203B
    INC16 RP0 ; ahn8_hal.c:545      INC16 RP0
.org 0x203D
    JMP 0x2044 ; ahn8_hal.c:546      JMP L_63
.org 0x2040
    LDI16 RP0,0x0001 ; ahn8_hal.c:548      LDI16 RP0,1
.org 0x2044
    OR R0,R1 ; ahn8_hal.c:550      OR R0,R1
.org 0x2046
    BNE +3 ; ahn8_hal.c:551      BNE +3
.org 0x2048
    JMP 0x2052 ; ahn8_hal.c:552      JMP L_60
.org 0x204B
    LDI16 RP0,0x0082 ; ahn8_hal.c:553      LDI16 RP0,0x0082
.org 0x204F
    JMP 0x20CB ; ahn8_hal.c:554      JMP L_57
.org 0x2052
    LDI16 RP0,0xF108 ; ahn8_hal.c:557      LDI16 RP0,0xF108
.org 0x2056
    PUSH16 RP0 ; ahn8_hal.c:558      PUSH16 RP0
.org 0x2058
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:559      LDXI16 RP0,[RP3+0]
.org 0x205B
    LDI R1,0x00 ; ahn8_hal.c:560      LDI R1,0
.org 0x205E
    LDI R1,0x00 ; ahn8_hal.c:561      LDI R1,0
.org 0x2061
    POP16 RP1 ; ahn8_hal.c:562      POP16 RP1
.org 0x2063
    STX [RP1],R0 ; ahn8_hal.c:563      STX [RP1],R0
.org 0x2065
    LDI16 RP0,0xF109 ; ahn8_hal.c:565      LDI16 RP0,0xF109
.org 0x2069
    PUSH16 RP0 ; ahn8_hal.c:566      PUSH16 RP0
.org 0x206B
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:567      LDXI16 RP0,[RP3+0]
.org 0x206E
    LDI16 RP1,0x0008 ; ahn8_hal.c:568      LDI16 RP1,0x0008
.org 0x2072
    ANDI R2,0x0F ; ahn8_hal.c:569      ANDI R2,15
.org 0x2075
    BEQ +8 ; ahn8_hal.c:570      BEQ L_65
.org 0x2077
    SHR R1 ; ahn8_hal.c:572      SHR R1
.org 0x2079
    RCR R0 ; ahn8_hal.c:573      RCR R0
.org 0x207B
    DEC R2 ; ahn8_hal.c:574      DEC R2
.org 0x207D
    BNE -8 ; ahn8_hal.c:575      BNE L_64
.org 0x207F
    LDI R1,0x00 ; ahn8_hal.c:577      LDI R1,0
.org 0x2082
    LDI R1,0x00 ; ahn8_hal.c:578      LDI R1,0
.org 0x2085
    POP16 RP1 ; ahn8_hal.c:579      POP16 RP1
.org 0x2087
    STX [RP1],R0 ; ahn8_hal.c:580      STX [RP1],R0
.org 0x2089
    LDI16 RP0,0xF10A ; ahn8_hal.c:582      LDI16 RP0,0xF10A
.org 0x208D
    PUSH16 RP0 ; ahn8_hal.c:583      PUSH16 RP0
.org 0x208F
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:584      LDXI16 RP0,[RP3+2]
.org 0x2092
    LDI R1,0x00 ; ahn8_hal.c:585      LDI R1,0
.org 0x2095
    LDI R1,0x00 ; ahn8_hal.c:586      LDI R1,0
.org 0x2098
    POP16 RP1 ; ahn8_hal.c:587      POP16 RP1
.org 0x209A
    STX [RP1],R0 ; ahn8_hal.c:588      STX [RP1],R0
.org 0x209C
    LDI16 RP0,0xF10B ; ahn8_hal.c:590      LDI16 RP0,0xF10B
.org 0x20A0
    PUSH16 RP0 ; ahn8_hal.c:591      PUSH16 RP0
.org 0x20A2
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:592      LDXI16 RP0,[RP3+2]
.org 0x20A5
    LDI16 RP1,0x0008 ; ahn8_hal.c:593      LDI16 RP1,0x0008
.org 0x20A9
    ANDI R2,0x0F ; ahn8_hal.c:594      ANDI R2,15
.org 0x20AC
    BEQ +8 ; ahn8_hal.c:595      BEQ L_67
.org 0x20AE
    SHR R1 ; ahn8_hal.c:597      SHR R1
.org 0x20B0
    RCR R0 ; ahn8_hal.c:598      RCR R0
.org 0x20B2
    DEC R2 ; ahn8_hal.c:599      DEC R2
.org 0x20B4
    BNE -8 ; ahn8_hal.c:600      BNE L_66
.org 0x20B6
    LDI R1,0x00 ; ahn8_hal.c:602      LDI R1,0
.org 0x20B9
    LDI R1,0x00 ; ahn8_hal.c:603      LDI R1,0
.org 0x20BC
    POP16 RP1 ; ahn8_hal.c:604      POP16 RP1
.org 0x20BE
    STX [RP1],R0 ; ahn8_hal.c:605      STX [RP1],R0
.org 0x20C0
    LDI16 RP0,0x0000 ; ahn8_hal.c:607      LDI16 RP0,0x0000
.org 0x20C4
    JMP 0x20CB ; ahn8_hal.c:608      JMP L_57
.org 0x20C7
    LDI16 RP0,0x0000 ; ahn8_hal.c:610      LDI16 RP0,0
.org 0x20CB
    LDI16 RP1,0x0008 ; ahn8_hal.c:612      LDI16 RP1,8
.org 0x20CF
    ADD16 RP3,RP1 ; ahn8_hal.c:613      ADD16 RP3,RP1
.org 0x20D1
    RET ; ahn8_hal.c:614      RET
.org 0x20D2
    LDI16 RP1,0x0008 ; ahn8_hal.c:618      LDI16 RP1,8
.org 0x20D6
    SUB16 RP3,RP1 ; ahn8_hal.c:619      SUB16 RP3,RP1
.org 0x20D8
    LDI16 RP1,0xA000 ; ahn8_hal.c:620      LDI16 RP1,0xA000
.org 0x20DC
    CMP16 RP3,RP1 ; ahn8_hal.c:621      CMP16 RP3,RP1
.org 0x20DE
    BHS +3 ; ahn8_hal.c:622      BHS +3
.org 0x20E0
    JMP 0x25E3 ; ahn8_hal.c:623      JMP __frame_fault
.org 0x20E3
    LDS16 RP0,[SP+2] ; ahn8_hal.c:624      LDS16 RP0,[SP+2]
.org 0x20E6
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:625      STXI16 [RP3+0],RP0
.org 0x20E9
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:629      LDXI16 RP0,[RP3+0]
.org 0x20EC
    LDI16 RP1,0x7FFF ; ahn8_hal.c:630      LDI16 RP1,0x7FFF
.org 0x20F0
    CMP16 RP0,RP1 ; ahn8_hal.c:631      CMP16 RP0,RP1
.org 0x20F2
    BHI +3 ; ahn8_hal.c:632      BHI +3
.org 0x20F4
    JMP 0x20FE ; ahn8_hal.c:633      JMP L_72
.org 0x20F7
    LDI16 RP0,0x0082 ; ahn8_hal.c:634      LDI16 RP0,0x0082
.org 0x20FB
    JMP 0x2124 ; ahn8_hal.c:635      JMP L_68
.org 0x20FE
    CALL 0x0F9D ; ahn8_hal.c:638      CALL c_61686E385F6D696C6C6973
.org 0x2101
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:639      STXI16 [RP3+2],RP0
.org 0x2104
    CALL 0x0F9D ; ahn8_hal.c:642      CALL c_61686E385F6D696C6C6973
.org 0x2107
    LDXI16 RP1,[RP3+2] ; ahn8_hal.c:643      LDXI16 RP1,[RP3+2]
.org 0x210A
    SUB16 RP0,RP1 ; ahn8_hal.c:644      SUB16 RP0,RP1
.org 0x210C
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:645      LDXI16 RP1,[RP3+0]
.org 0x210F
    CMP16 RP0,RP1 ; ahn8_hal.c:646      CMP16 RP0,RP1
.org 0x2111
    BLO +3 ; ahn8_hal.c:647      BLO +3
.org 0x2113
    JMP 0x2119 ; ahn8_hal.c:648      JMP L_77
.org 0x2116
    JMP 0x2104 ; ahn8_hal.c:651      JMP L_75
.org 0x2119
    LDI16 RP0,0x0000 ; ahn8_hal.c:655      LDI16 RP0,0x0000
.org 0x211D
    JMP 0x2124 ; ahn8_hal.c:656      JMP L_68
.org 0x2120
    LDI16 RP0,0x0000 ; ahn8_hal.c:658      LDI16 RP0,0
.org 0x2124
    LDI16 RP1,0x0008 ; ahn8_hal.c:660      LDI16 RP1,8
.org 0x2128
    ADD16 RP3,RP1 ; ahn8_hal.c:661      ADD16 RP3,RP1
.org 0x212A
    RET ; ahn8_hal.c:662      RET
.org 0x212B
    LDI16 RP1,0x0008 ; ahn8_hal.c:666      LDI16 RP1,8
.org 0x212F
    SUB16 RP3,RP1 ; ahn8_hal.c:667      SUB16 RP3,RP1
.org 0x2131
    LDI16 RP1,0xA000 ; ahn8_hal.c:668      LDI16 RP1,0xA000
.org 0x2135
    CMP16 RP3,RP1 ; ahn8_hal.c:669      CMP16 RP3,RP1
.org 0x2137
    BHS +3 ; ahn8_hal.c:670      BHS +3
.org 0x2139
    JMP 0x25E3 ; ahn8_hal.c:671      JMP __frame_fault
.org 0x213C
    CALL 0x0F9D ; ahn8_hal.c:674      CALL c_61686E385F6D696C6C6973
.org 0x213F
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:675      STXI16 [RP3+0],RP0
.org 0x2142
    LDI16 RP0,0xF101 ; ahn8_hal.c:679      LDI16 RP0,0xF101
.org 0x2146
    LDX R0,[RP0] ; ahn8_hal.c:680      LDX R0,[RP0]
.org 0x2148
    LDI R1,0x00 ; ahn8_hal.c:681      LDI R1,0
.org 0x214B
    LDI16 RP1,0x0001 ; ahn8_hal.c:682      LDI16 RP1,0x0001
.org 0x214F
    AND R0,R2 ; ahn8_hal.c:683      AND R0,R2
.org 0x2151
    AND R1,R3 ; ahn8_hal.c:684      AND R1,R3
.org 0x2153
    OR R0,R1 ; ahn8_hal.c:685      OR R0,R1
.org 0x2155
    BNE +3 ; ahn8_hal.c:686      BNE +3
.org 0x2157
    JMP 0x2177 ; ahn8_hal.c:687      JMP L_86
.org 0x215A
    CALL 0x0F9D ; ahn8_hal.c:689      CALL c_61686E385F6D696C6C6973
.org 0x215D
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:690      LDXI16 RP1,[RP3+0]
.org 0x2160
    SUB16 RP0,RP1 ; ahn8_hal.c:691      SUB16 RP0,RP1
.org 0x2162
    LDI16 RP1,0x0064 ; ahn8_hal.c:692      LDI16 RP1,0x0064
.org 0x2166
    CMP16 RP0,RP1 ; ahn8_hal.c:693      CMP16 RP0,RP1
.org 0x2168
    BHS +3 ; ahn8_hal.c:694      BHS +3
.org 0x216A
    JMP 0x2174 ; ahn8_hal.c:695      JMP L_87
.org 0x216D
    LDI16 RP0,0x0080 ; ahn8_hal.c:696      LDI16 RP0,0x0080
.org 0x2171
    JMP 0x21C1 ; ahn8_hal.c:697      JMP L_79
.org 0x2174
    JMP 0x2142 ; ahn8_hal.c:701      JMP L_84
.org 0x2177
    LDI16 RP0,0xF101 ; ahn8_hal.c:706      LDI16 RP0,0xF101
.org 0x217B
    LDX R0,[RP0] ; ahn8_hal.c:707      LDX R0,[RP0]
.org 0x217D
    LDI R1,0x00 ; ahn8_hal.c:708      LDI R1,0
.org 0x2180
    LDI16 RP1,0x0001 ; ahn8_hal.c:709      LDI16 RP1,0x0001
.org 0x2184
    AND R0,R2 ; ahn8_hal.c:710      AND R0,R2
.org 0x2186
    AND R1,R3 ; ahn8_hal.c:711      AND R1,R3
.org 0x2188
    OR R0,R1 ; ahn8_hal.c:712      OR R0,R1
.org 0x218A
    LDI16 RP0,0x0000 ; ahn8_hal.c:713      LDI16 RP0,0
.org 0x218E
    BNE +2 ; ahn8_hal.c:714      BNE +2
.org 0x2190
    INC16 RP0 ; ahn8_hal.c:715      INC16 RP0
.org 0x2192
    OR R0,R1 ; ahn8_hal.c:716      OR R0,R1
.org 0x2194
    BNE +3 ; ahn8_hal.c:717      BNE +3
.org 0x2196
    JMP 0x21B6 ; ahn8_hal.c:718      JMP L_92
.org 0x2199
    CALL 0x0F9D ; ahn8_hal.c:720      CALL c_61686E385F6D696C6C6973
.org 0x219C
    LDXI16 RP1,[RP3+0] ; ahn8_hal.c:721      LDXI16 RP1,[RP3+0]
.org 0x219F
    SUB16 RP0,RP1 ; ahn8_hal.c:722      SUB16 RP0,RP1
.org 0x21A1
    LDI16 RP1,0x0064 ; ahn8_hal.c:723      LDI16 RP1,0x0064
.org 0x21A5
    CMP16 RP0,RP1 ; ahn8_hal.c:724      CMP16 RP0,RP1
.org 0x21A7
    BHS +3 ; ahn8_hal.c:725      BHS +3
.org 0x21A9
    JMP 0x21B3 ; ahn8_hal.c:726      JMP L_93
.org 0x21AC
    LDI16 RP0,0x0080 ; ahn8_hal.c:727      LDI16 RP0,0x0080
.org 0x21B0
    JMP 0x21C1 ; ahn8_hal.c:728      JMP L_79
.org 0x21B3
    JMP 0x2177 ; ahn8_hal.c:732      JMP L_90
.org 0x21B6
    LDI16 RP0,0x0000 ; ahn8_hal.c:736      LDI16 RP0,0x0000
.org 0x21BA
    JMP 0x21C1 ; ahn8_hal.c:737      JMP L_79
.org 0x21BD
    LDI16 RP0,0x0000 ; ahn8_hal.c:739      LDI16 RP0,0
.org 0x21C1
    LDI16 RP1,0x0008 ; ahn8_hal.c:741      LDI16 RP1,8
.org 0x21C5
    ADD16 RP3,RP1 ; ahn8_hal.c:742      ADD16 RP3,RP1
.org 0x21C7
    RET ; ahn8_hal.c:743      RET
.org 0x21C8
    LDI16 RP1,0x0008 ; ahn8_hal.c:747      LDI16 RP1,8
.org 0x21CC
    SUB16 RP3,RP1 ; ahn8_hal.c:748      SUB16 RP3,RP1
.org 0x21CE
    LDI16 RP1,0xA000 ; ahn8_hal.c:749      LDI16 RP1,0xA000
.org 0x21D2
    CMP16 RP3,RP1 ; ahn8_hal.c:750      CMP16 RP3,RP1
.org 0x21D4
    BHS +3 ; ahn8_hal.c:751      BHS +3
.org 0x21D6
    JMP 0x25E3 ; ahn8_hal.c:752      JMP __frame_fault
.org 0x21D9
    LDS16 RP0,[SP+8] ; ahn8_hal.c:753      LDS16 RP0,[SP+8]
.org 0x21DC
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:754      STXI16 [RP3+0],RP0
.org 0x21DF
    LDS16 RP0,[SP+6] ; ahn8_hal.c:755      LDS16 RP0,[SP+6]
.org 0x21E2
    STXI16 [RP3+2],RP0 ; ahn8_hal.c:756      STXI16 [RP3+2],RP0
.org 0x21E5
    LDS16 RP0,[SP+4] ; ahn8_hal.c:757      LDS16 RP0,[SP+4]
.org 0x21E8
    STXI16 [RP3+4],RP0 ; ahn8_hal.c:758      STXI16 [RP3+4],RP0
.org 0x21EB
    LDS16 RP0,[SP+2] ; ahn8_hal.c:759      LDS16 RP0,[SP+2]
.org 0x21EE
    STXI16 [RP3+6],RP0 ; ahn8_hal.c:760      STXI16 [RP3+6],RP0
.org 0x21F1
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:763      LDXI16 RP0,[RP3+0]
.org 0x21F4
    LDI16 RP1,0x0008 ; ahn8_hal.c:764      LDI16 RP1,0x0008
.org 0x21F8
    CMP16 RP0,RP1 ; ahn8_hal.c:765      CMP16 RP0,RP1
.org 0x21FA
    BLO +3 ; ahn8_hal.c:766      BLO +3
.org 0x21FC
    JMP 0x221F ; ahn8_hal.c:767      JMP L_102
.org 0x21FF
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:768      LDXI16 RP0,[RP3+4]
.org 0x2202
    LDI16 RP1,0x007F ; ahn8_hal.c:769      LDI16 RP1,0x007F
.org 0x2206
    CMP16 RP0,RP1 ; ahn8_hal.c:770      CMP16 RP0,RP1
.org 0x2208
    LDI16 RP0,0x0001 ; ahn8_hal.c:771      LDI16 RP0,1
.org 0x220C
    BHI +4 ; ahn8_hal.c:772      BHI +4
.org 0x220E
    LDI16 RP0,0x0000 ; ahn8_hal.c:773      LDI16 RP0,0
.org 0x2212
    OR R0,R1 ; ahn8_hal.c:774      OR R0,R1
.org 0x2214
    LDI16 RP0,0x0000 ; ahn8_hal.c:775      LDI16 RP0,0
.org 0x2218
    BEQ +2 ; ahn8_hal.c:776      BEQ +2
.org 0x221A
    INC16 RP0 ; ahn8_hal.c:777      INC16 RP0
.org 0x221C
    JMP 0x2223 ; ahn8_hal.c:778      JMP L_103
.org 0x221F
    LDI16 RP0,0x0001 ; ahn8_hal.c:780      LDI16 RP0,1
.org 0x2223
    OR R0,R1 ; ahn8_hal.c:782      OR R0,R1
.org 0x2225
    BEQ +3 ; ahn8_hal.c:783      BEQ +3
.org 0x2227
    JMP 0x224A ; ahn8_hal.c:784      JMP L_100
.org 0x222A
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:785      LDXI16 RP0,[RP3+6]
.org 0x222D
    LDI16 RP1,0x00FF ; ahn8_hal.c:786      LDI16 RP1,0x00FF
.org 0x2231
    CMP16 RP0,RP1 ; ahn8_hal.c:787      CMP16 RP0,RP1
.org 0x2233
    LDI16 RP0,0x0001 ; ahn8_hal.c:788      LDI16 RP0,1
.org 0x2237
    BHI +4 ; ahn8_hal.c:789      BHI +4
.org 0x2239
    LDI16 RP0,0x0000 ; ahn8_hal.c:790      LDI16 RP0,0
.org 0x223D
    OR R0,R1 ; ahn8_hal.c:791      OR R0,R1
.org 0x223F
    LDI16 RP0,0x0000 ; ahn8_hal.c:792      LDI16 RP0,0
.org 0x2243
    BEQ +2 ; ahn8_hal.c:793      BEQ +2
.org 0x2245
    INC16 RP0 ; ahn8_hal.c:794      INC16 RP0
.org 0x2247
    JMP 0x224E ; ahn8_hal.c:795      JMP L_101
.org 0x224A
    LDI16 RP0,0x0001 ; ahn8_hal.c:797      LDI16 RP0,1
.org 0x224E
    OR R0,R1 ; ahn8_hal.c:799      OR R0,R1
.org 0x2250
    BNE +3 ; ahn8_hal.c:800      BNE +3
.org 0x2252
    JMP 0x225C ; ahn8_hal.c:801      JMP L_98
.org 0x2255
    LDI16 RP0,0x0082 ; ahn8_hal.c:802      LDI16 RP0,0x0082
.org 0x2259
    JMP 0x2409 ; ahn8_hal.c:803      JMP L_95
.org 0x225C
    LDI16 RP0,0xF202 ; ahn8_hal.c:806      LDI16 RP0,0xF202
.org 0x2260
    PUSH16 RP0 ; ahn8_hal.c:807      PUSH16 RP0
.org 0x2262
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:808      LDXI16 RP0,[RP3+0]
.org 0x2265
    LDI R1,0x00 ; ahn8_hal.c:809      LDI R1,0
.org 0x2268
    LDI R1,0x00 ; ahn8_hal.c:810      LDI R1,0
.org 0x226B
    POP16 RP1 ; ahn8_hal.c:811      POP16 RP1
.org 0x226D
    STX [RP1],R0 ; ahn8_hal.c:812      STX [RP1],R0
.org 0x226F
    LDI16 RP0,0xF213 ; ahn8_hal.c:814      LDI16 RP0,0xF213
.org 0x2273
    PUSH16 RP0 ; ahn8_hal.c:815      PUSH16 RP0
.org 0x2275
    LDI16 RP0,0x0008 ; ahn8_hal.c:816      LDI16 RP0,0x0008
.org 0x2279
    LDI R1,0x00 ; ahn8_hal.c:817      LDI R1,0
.org 0x227C
    POP16 RP1 ; ahn8_hal.c:818      POP16 RP1
.org 0x227E
    STX [RP1],R0 ; ahn8_hal.c:819      STX [RP1],R0
.org 0x2280
    LDI16 RP0,0xF200 ; ahn8_hal.c:821      LDI16 RP0,0xF200
.org 0x2284
    PUSH16 RP0 ; ahn8_hal.c:822      PUSH16 RP0
.org 0x2286
    LDI16 RP0,0x0001 ; ahn8_hal.c:823      LDI16 RP0,0x0001
.org 0x228A
    LDI R1,0x00 ; ahn8_hal.c:824      LDI R1,0
.org 0x228D
    POP16 RP1 ; ahn8_hal.c:825      POP16 RP1
.org 0x228F
    STX [RP1],R0 ; ahn8_hal.c:826      STX [RP1],R0
.org 0x2291
    LDI16 RP0,0xF201 ; ahn8_hal.c:828      LDI16 RP0,0xF201
.org 0x2295
    PUSH16 RP0 ; ahn8_hal.c:829      PUSH16 RP0
.org 0x2297
    LDI16 RP0,0x00FF ; ahn8_hal.c:830      LDI16 RP0,0x00FF
.org 0x229B
    LDI R1,0x00 ; ahn8_hal.c:831      LDI R1,0
.org 0x229E
    POP16 RP1 ; ahn8_hal.c:832      POP16 RP1
.org 0x22A0
    STX [RP1],R0 ; ahn8_hal.c:833      STX [RP1],R0
.org 0x22A2
    LDI16 RP0,0xF210 ; ahn8_hal.c:835      LDI16 RP0,0xF210
.org 0x22A6
    PUSH16 RP0 ; ahn8_hal.c:836      PUSH16 RP0
.org 0x22A8
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:837      LDXI16 RP0,[RP3+2]
.org 0x22AB
    LDI R1,0x00 ; ahn8_hal.c:838      LDI R1,0
.org 0x22AE
    LDI R1,0x00 ; ahn8_hal.c:839      LDI R1,0
.org 0x22B1
    POP16 RP1 ; ahn8_hal.c:840      POP16 RP1
.org 0x22B3
    STX [RP1],R0 ; ahn8_hal.c:841      STX [RP1],R0
.org 0x22B5
    LDI16 RP0,0xF211 ; ahn8_hal.c:843      LDI16 RP0,0xF211
.org 0x22B9
    PUSH16 RP0 ; ahn8_hal.c:844      PUSH16 RP0
.org 0x22BB
    LDXI16 RP0,[RP3+2] ; ahn8_hal.c:845      LDXI16 RP0,[RP3+2]
.org 0x22BE
    LDI16 RP1,0x0008 ; ahn8_hal.c:846      LDI16 RP1,0x0008
.org 0x22C2
    ANDI R2,0x0F ; ahn8_hal.c:847      ANDI R2,15
.org 0x22C5
    BEQ +8 ; ahn8_hal.c:848      BEQ L_105
.org 0x22C7
    SHR R1 ; ahn8_hal.c:850      SHR R1
.org 0x22C9
    RCR R0 ; ahn8_hal.c:851      RCR R0
.org 0x22CB
    DEC R2 ; ahn8_hal.c:852      DEC R2
.org 0x22CD
    BNE -8 ; ahn8_hal.c:853      BNE L_104
.org 0x22CF
    LDI R1,0x00 ; ahn8_hal.c:855      LDI R1,0
.org 0x22D2
    LDI R1,0x00 ; ahn8_hal.c:856      LDI R1,0
.org 0x22D5
    POP16 RP1 ; ahn8_hal.c:857      POP16 RP1
.org 0x22D7
    STX [RP1],R0 ; ahn8_hal.c:858      STX [RP1],R0
.org 0x22D9
    LDI16 RP0,0xF212 ; ahn8_hal.c:860      LDI16 RP0,0xF212
.org 0x22DD
    PUSH16 RP0 ; ahn8_hal.c:861      PUSH16 RP0
.org 0x22DF
    LDXI16 RP0,[RP3+4] ; ahn8_hal.c:862      LDXI16 RP0,[RP3+4]
.org 0x22E2
    LDI R1,0x00 ; ahn8_hal.c:863      LDI R1,0
.org 0x22E5
    LDI R1,0x00 ; ahn8_hal.c:864      LDI R1,0
.org 0x22E8
    POP16 RP1 ; ahn8_hal.c:865      POP16 RP1
.org 0x22EA
    STX [RP1],R0 ; ahn8_hal.c:866      STX [RP1],R0
.org 0x22EC
    LDI16 RP0,0xF214 ; ahn8_hal.c:868      LDI16 RP0,0xF214
.org 0x22F0
    PUSH16 RP0 ; ahn8_hal.c:869      PUSH16 RP0
.org 0x22F2
    LDI16 RP0,0x0000 ; ahn8_hal.c:870      LDI16 RP0,0x0000
.org 0x22F6
    LDI R1,0x00 ; ahn8_hal.c:871      LDI R1,0
.org 0x22F9
    POP16 RP1 ; ahn8_hal.c:872      POP16 RP1
.org 0x22FB
    STX [RP1],R0 ; ahn8_hal.c:873      STX [RP1],R0
.org 0x22FD
    LDI16 RP0,0xF215 ; ahn8_hal.c:875      LDI16 RP0,0xF215
.org 0x2301
    PUSH16 RP0 ; ahn8_hal.c:876      PUSH16 RP0
.org 0x2303
    LDXI16 RP0,[RP3+6] ; ahn8_hal.c:877      LDXI16 RP0,[RP3+6]
.org 0x2306
    LDI R1,0x00 ; ahn8_hal.c:878      LDI R1,0
.org 0x2309
    LDI R1,0x00 ; ahn8_hal.c:879      LDI R1,0
.org 0x230C
    POP16 RP1 ; ahn8_hal.c:880      POP16 RP1
.org 0x230E
    STX [RP1],R0 ; ahn8_hal.c:881      STX [RP1],R0
.org 0x2310
    LDI16 RP0,0xF216 ; ahn8_hal.c:883      LDI16 RP0,0xF216
.org 0x2314
    PUSH16 RP0 ; ahn8_hal.c:884      PUSH16 RP0
.org 0x2316
    LDI16 RP0,0x0080 ; ahn8_hal.c:885      LDI16 RP0,0x0080
.org 0x231A
    LDI R1,0x00 ; ahn8_hal.c:886      LDI R1,0
.org 0x231D
    POP16 RP1 ; ahn8_hal.c:887      POP16 RP1
.org 0x231F
    STX [RP1],R0 ; ahn8_hal.c:888      STX [RP1],R0
.org 0x2321
    LDI16 RP0,0xF217 ; ahn8_hal.c:890      LDI16 RP0,0xF217
.org 0x2325
    PUSH16 RP0 ; ahn8_hal.c:891      PUSH16 RP0
.org 0x2327
    LDI16 RP0,0x0010 ; ahn8_hal.c:892      LDI16 RP0,0x0010
.org 0x232B
    LDI R1,0x00 ; ahn8_hal.c:893      LDI R1,0
.org 0x232E
    POP16 RP1 ; ahn8_hal.c:894      POP16 RP1
.org 0x2330
    STX [RP1],R0 ; ahn8_hal.c:895      STX [RP1],R0
.org 0x2332
    LDI16 RP0,0xF218 ; ahn8_hal.c:897      LDI16 RP0,0xF218
.org 0x2336
    PUSH16 RP0 ; ahn8_hal.c:898      PUSH16 RP0
.org 0x2338
    LDI16 RP0,0x0000 ; ahn8_hal.c:899      LDI16 RP0,0x0000
.org 0x233C
    LDI R1,0x00 ; ahn8_hal.c:900      LDI R1,0
.org 0x233F
    POP16 RP1 ; ahn8_hal.c:901      POP16 RP1
.org 0x2341
    STX [RP1],R0 ; ahn8_hal.c:902      STX [RP1],R0
.org 0x2343
    LDI16 RP0,0xF219 ; ahn8_hal.c:904      LDI16 RP0,0xF219
.org 0x2347
    PUSH16 RP0 ; ahn8_hal.c:905      PUSH16 RP0
.org 0x2349
    LDI16 RP0,0x0000 ; ahn8_hal.c:906      LDI16 RP0,0x0000
.org 0x234D
    LDI R1,0x00 ; ahn8_hal.c:907      LDI R1,0
.org 0x2350
    POP16 RP1 ; ahn8_hal.c:908      POP16 RP1
.org 0x2352
    STX [RP1],R0 ; ahn8_hal.c:909      STX [RP1],R0
.org 0x2354
    LDI16 RP0,0xF21A ; ahn8_hal.c:911      LDI16 RP0,0xF21A
.org 0x2358
    PUSH16 RP0 ; ahn8_hal.c:912      PUSH16 RP0
.org 0x235A
    LDI16 RP0,0x0000 ; ahn8_hal.c:913      LDI16 RP0,0x0000
.org 0x235E
    LDI R1,0x00 ; ahn8_hal.c:914      LDI R1,0
.org 0x2361
    POP16 RP1 ; ahn8_hal.c:915      POP16 RP1
.org 0x2363
    STX [RP1],R0 ; ahn8_hal.c:916      STX [RP1],R0
.org 0x2365
    LDI16 RP0,0xF21B ; ahn8_hal.c:918      LDI16 RP0,0xF21B
.org 0x2369
    PUSH16 RP0 ; ahn8_hal.c:919      PUSH16 RP0
.org 0x236B
    LDI16 RP0,0x0000 ; ahn8_hal.c:920      LDI16 RP0,0x0000
.org 0x236F
    LDI R1,0x00 ; ahn8_hal.c:921      LDI R1,0
.org 0x2372
    POP16 RP1 ; ahn8_hal.c:922      POP16 RP1
.org 0x2374
    STX [RP1],R0 ; ahn8_hal.c:923      STX [RP1],R0
.org 0x2376
    LDI16 RP0,0xF21C ; ahn8_hal.c:925      LDI16 RP0,0xF21C
.org 0x237A
    PUSH16 RP0 ; ahn8_hal.c:926      PUSH16 RP0
.org 0x237C
    LDI16 RP0,0x0000 ; ahn8_hal.c:927      LDI16 RP0,0x0000
.org 0x2380
    LDI R1,0x00 ; ahn8_hal.c:928      LDI R1,0
.org 0x2383
    POP16 RP1 ; ahn8_hal.c:929      POP16 RP1
.org 0x2385
    STX [RP1],R0 ; ahn8_hal.c:930      STX [RP1],R0
.org 0x2387
    LDI16 RP0,0xF21D ; ahn8_hal.c:932      LDI16 RP0,0xF21D
.org 0x238B
    PUSH16 RP0 ; ahn8_hal.c:933      PUSH16 RP0
.org 0x238D
    LDI16 RP0,0x0000 ; ahn8_hal.c:934      LDI16 RP0,0x0000
.org 0x2391
    LDI R1,0x00 ; ahn8_hal.c:935      LDI R1,0
.org 0x2394
    POP16 RP1 ; ahn8_hal.c:936      POP16 RP1
.org 0x2396
    STX [RP1],R0 ; ahn8_hal.c:937      STX [RP1],R0
.org 0x2398
    LDI16 RP0,0xF21E ; ahn8_hal.c:939      LDI16 RP0,0xF21E
.org 0x239C
    PUSH16 RP0 ; ahn8_hal.c:940      PUSH16 RP0
.org 0x239E
    LDI16 RP0,0x00FF ; ahn8_hal.c:941      LDI16 RP0,0x00FF
.org 0x23A2
    LDI R1,0x00 ; ahn8_hal.c:942      LDI R1,0
.org 0x23A5
    POP16 RP1 ; ahn8_hal.c:943      POP16 RP1
.org 0x23A7
    STX [RP1],R0 ; ahn8_hal.c:944      STX [RP1],R0
.org 0x23A9
    LDI16 RP0,0xF21F ; ahn8_hal.c:946      LDI16 RP0,0xF21F
.org 0x23AD
    PUSH16 RP0 ; ahn8_hal.c:947      PUSH16 RP0
.org 0x23AF
    LDI16 RP0,0x0001 ; ahn8_hal.c:948      LDI16 RP0,0x0001
.org 0x23B3
    LDI R1,0x00 ; ahn8_hal.c:949      LDI R1,0
.org 0x23B6
    POP16 RP1 ; ahn8_hal.c:950      POP16 RP1
.org 0x23B8
    STX [RP1],R0 ; ahn8_hal.c:951      STX [RP1],R0
.org 0x23BA
    LDI16 RP0,0xF220 ; ahn8_hal.c:953      LDI16 RP0,0xF220
.org 0x23BE
    PUSH16 RP0 ; ahn8_hal.c:954      PUSH16 RP0
.org 0x23C0
    LDI16 RP0,0x0000 ; ahn8_hal.c:955      LDI16 RP0,0x0000
.org 0x23C4
    LDI R1,0x00 ; ahn8_hal.c:956      LDI R1,0
.org 0x23C7
    POP16 RP1 ; ahn8_hal.c:957      POP16 RP1
.org 0x23C9
    STX [RP1],R0 ; ahn8_hal.c:958      STX [RP1],R0
.org 0x23CB
    LDI16 RP0,0xF221 ; ahn8_hal.c:960      LDI16 RP0,0xF221
.org 0x23CF
    PUSH16 RP0 ; ahn8_hal.c:961      PUSH16 RP0
.org 0x23D1
    LDI16 RP0,0x00FF ; ahn8_hal.c:962      LDI16 RP0,0x00FF
.org 0x23D5
    LDI R1,0x00 ; ahn8_hal.c:963      LDI R1,0
.org 0x23D8
    POP16 RP1 ; ahn8_hal.c:964      POP16 RP1
.org 0x23DA
    STX [RP1],R0 ; ahn8_hal.c:965      STX [RP1],R0
.org 0x23DC
    LDI16 RP0,0xF222 ; ahn8_hal.c:967      LDI16 RP0,0xF222
.org 0x23E0
    PUSH16 RP0 ; ahn8_hal.c:968      PUSH16 RP0
.org 0x23E2
    LDI16 RP0,0x0002 ; ahn8_hal.c:969      LDI16 RP0,0x0002
.org 0x23E6
    LDI R1,0x00 ; ahn8_hal.c:970      LDI R1,0
.org 0x23E9
    POP16 RP1 ; ahn8_hal.c:971      POP16 RP1
.org 0x23EB
    STX [RP1],R0 ; ahn8_hal.c:972      STX [RP1],R0
.org 0x23ED
    LDI16 RP0,0xF213 ; ahn8_hal.c:974      LDI16 RP0,0xF213
.org 0x23F1
    PUSH16 RP0 ; ahn8_hal.c:975      PUSH16 RP0
.org 0x23F3
    LDI16 RP0,0x0003 ; ahn8_hal.c:976      LDI16 RP0,0x0003
.org 0x23F7
    LDI R1,0x00 ; ahn8_hal.c:977      LDI R1,0
.org 0x23FA
    POP16 RP1 ; ahn8_hal.c:978      POP16 RP1
.org 0x23FC
    STX [RP1],R0 ; ahn8_hal.c:979      STX [RP1],R0
.org 0x23FE
    LDI16 RP0,0x0000 ; ahn8_hal.c:981      LDI16 RP0,0x0000
.org 0x2402
    JMP 0x2409 ; ahn8_hal.c:982      JMP L_95
.org 0x2405
    LDI16 RP0,0x0000 ; ahn8_hal.c:984      LDI16 RP0,0
.org 0x2409
    LDI16 RP1,0x0008 ; ahn8_hal.c:986      LDI16 RP1,8
.org 0x240D
    ADD16 RP3,RP1 ; ahn8_hal.c:987      ADD16 RP3,RP1
.org 0x240F
    RET ; ahn8_hal.c:988      RET
.org 0x2410
    LDI16 RP1,0x0008 ; ahn8_hal.c:992      LDI16 RP1,8
.org 0x2414
    SUB16 RP3,RP1 ; ahn8_hal.c:993      SUB16 RP3,RP1
.org 0x2416
    LDI16 RP1,0xA000 ; ahn8_hal.c:994      LDI16 RP1,0xA000
.org 0x241A
    CMP16 RP3,RP1 ; ahn8_hal.c:995      CMP16 RP3,RP1
.org 0x241C
    BHS +3 ; ahn8_hal.c:996      BHS +3
.org 0x241E
    JMP 0x25E3 ; ahn8_hal.c:997      JMP __frame_fault
.org 0x2421
    LDS16 RP0,[SP+2] ; ahn8_hal.c:998      LDS16 RP0,[SP+2]
.org 0x2424
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:999      STXI16 [RP3+0],RP0
.org 0x2427
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1002      LDXI16 RP0,[RP3+0]
.org 0x242A
    LDI16 RP1,0x0008 ; ahn8_hal.c:1003      LDI16 RP1,0x0008
.org 0x242E
    CMP16 RP0,RP1 ; ahn8_hal.c:1004      CMP16 RP0,RP1
.org 0x2430
    BHS +3 ; ahn8_hal.c:1005      BHS +3
.org 0x2432
    JMP 0x243C ; ahn8_hal.c:1006      JMP L_109
.org 0x2435
    LDI16 RP0,0x0082 ; ahn8_hal.c:1007      LDI16 RP0,0x0082
.org 0x2439
    JMP 0x246B ; ahn8_hal.c:1008      JMP L_106
.org 0x243C
    LDI16 RP0,0xF202 ; ahn8_hal.c:1011      LDI16 RP0,0xF202
.org 0x2440
    PUSH16 RP0 ; ahn8_hal.c:1012      PUSH16 RP0
.org 0x2442
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1013      LDXI16 RP0,[RP3+0]
.org 0x2445
    LDI R1,0x00 ; ahn8_hal.c:1014      LDI R1,0
.org 0x2448
    LDI R1,0x00 ; ahn8_hal.c:1015      LDI R1,0
.org 0x244B
    POP16 RP1 ; ahn8_hal.c:1016      POP16 RP1
.org 0x244D
    STX [RP1],R0 ; ahn8_hal.c:1017      STX [RP1],R0
.org 0x244F
    LDI16 RP0,0xF213 ; ahn8_hal.c:1019      LDI16 RP0,0xF213
.org 0x2453
    PUSH16 RP0 ; ahn8_hal.c:1020      PUSH16 RP0
.org 0x2455
    LDI16 RP0,0x0004 ; ahn8_hal.c:1021      LDI16 RP0,0x0004
.org 0x2459
    LDI R1,0x00 ; ahn8_hal.c:1022      LDI R1,0
.org 0x245C
    POP16 RP1 ; ahn8_hal.c:1023      POP16 RP1
.org 0x245E
    STX [RP1],R0 ; ahn8_hal.c:1024      STX [RP1],R0
.org 0x2460
    LDI16 RP0,0x0000 ; ahn8_hal.c:1026      LDI16 RP0,0x0000
.org 0x2464
    JMP 0x246B ; ahn8_hal.c:1027      JMP L_106
.org 0x2467
    LDI16 RP0,0x0000 ; ahn8_hal.c:1029      LDI16 RP0,0
.org 0x246B
    LDI16 RP1,0x0008 ; ahn8_hal.c:1031      LDI16 RP1,8
.org 0x246F
    ADD16 RP3,RP1 ; ahn8_hal.c:1032      ADD16 RP3,RP1
.org 0x2471
    RET ; ahn8_hal.c:1033      RET
.org 0x2472
    LDI16 RP1,0x0008 ; ahn8_hal.c:1037      LDI16 RP1,8
.org 0x2476
    SUB16 RP3,RP1 ; ahn8_hal.c:1038      SUB16 RP3,RP1
.org 0x2478
    LDI16 RP1,0xA000 ; ahn8_hal.c:1039      LDI16 RP1,0xA000
.org 0x247C
    CMP16 RP3,RP1 ; ahn8_hal.c:1040      CMP16 RP3,RP1
.org 0x247E
    BHS +3 ; ahn8_hal.c:1041      BHS +3
.org 0x2480
    JMP 0x25E3 ; ahn8_hal.c:1042      JMP __frame_fault
.org 0x2483
    LDS16 RP0,[SP+4] ; ahn8_hal.c:1043      LDS16 RP0,[SP+4]
.org 0x2486
    STXI [RP3+0],R0 ; ahn8_hal.c:1044      STXI [RP3+0],R0
.org 0x2489
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1045      LDS16 RP0,[SP+2]
.org 0x248C
    STXI [RP3+1],R0 ; ahn8_hal.c:1046      STXI [RP3+1],R0
.org 0x248F
    LDI16 RP0,0xF801 ; ahn8_hal.c:1049      LDI16 RP0,0xF801
.org 0x2493
    PUSH16 RP0 ; ahn8_hal.c:1050      PUSH16 RP0
.org 0x2495
    LDXI R0,[RP3+1] ; ahn8_hal.c:1051      LDXI R0,[RP3+1]
.org 0x2498
    LDI R1,0x00 ; ahn8_hal.c:1052      LDI R1,0
.org 0x249B
    LDI R1,0x00 ; ahn8_hal.c:1053      LDI R1,0
.org 0x249E
    POP16 RP1 ; ahn8_hal.c:1054      POP16 RP1
.org 0x24A0
    STX [RP1],R0 ; ahn8_hal.c:1055      STX [RP1],R0
.org 0x24A2
    LDI16 RP0,0xF802 ; ahn8_hal.c:1057      LDI16 RP0,0xF802
.org 0x24A6
    PUSH16 RP0 ; ahn8_hal.c:1058      PUSH16 RP0
.org 0x24A8
    LDXI R0,[RP3+0] ; ahn8_hal.c:1059      LDXI R0,[RP3+0]
.org 0x24AB
    LDI R1,0x00 ; ahn8_hal.c:1060      LDI R1,0
.org 0x24AE
    LDI R1,0x00 ; ahn8_hal.c:1061      LDI R1,0
.org 0x24B1
    POP16 RP1 ; ahn8_hal.c:1062      POP16 RP1
.org 0x24B3
    STX [RP1],R0 ; ahn8_hal.c:1063      STX [RP1],R0
.org 0x24B5
    LDI16 RP0,0x0000 ; ahn8_hal.c:1065      LDI16 RP0,0
.org 0x24B9
    LDI16 RP1,0x0008 ; ahn8_hal.c:1067      LDI16 RP1,8
.org 0x24BD
    ADD16 RP3,RP1 ; ahn8_hal.c:1068      ADD16 RP3,RP1
.org 0x24BF
    RET ; ahn8_hal.c:1069      RET
.org 0x24C0
    LDI16 RP1,0x0008 ; ahn8_hal.c:1073      LDI16 RP1,8
.org 0x24C4
    SUB16 RP3,RP1 ; ahn8_hal.c:1074      SUB16 RP3,RP1
.org 0x24C6
    LDI16 RP1,0xA000 ; ahn8_hal.c:1075      LDI16 RP1,0xA000
.org 0x24CA
    CMP16 RP3,RP1 ; ahn8_hal.c:1076      CMP16 RP3,RP1
.org 0x24CC
    BHS +3 ; ahn8_hal.c:1077      BHS +3
.org 0x24CE
    JMP 0x25E3 ; ahn8_hal.c:1078      JMP __frame_fault
.org 0x24D1
    LDI16 RP0,0xF800 ; ahn8_hal.c:1081      LDI16 RP0,0xF800
.org 0x24D5
    LDX R0,[RP0] ; ahn8_hal.c:1082      LDX R0,[RP0]
.org 0x24D7
    LDI R1,0x00 ; ahn8_hal.c:1083      LDI R1,0
.org 0x24DA
    LDI R1,0x00 ; ahn8_hal.c:1084      LDI R1,0
.org 0x24DD
    JMP 0x24E4 ; ahn8_hal.c:1085      JMP L_114
.org 0x24E0
    LDI16 RP0,0x0000 ; ahn8_hal.c:1087      LDI16 RP0,0
.org 0x24E4
    LDI16 RP1,0x0008 ; ahn8_hal.c:1089      LDI16 RP1,8
.org 0x24E8
    ADD16 RP3,RP1 ; ahn8_hal.c:1090      ADD16 RP3,RP1
.org 0x24EA
    RET ; ahn8_hal.c:1091      RET
.org 0x24EB
    LDI16 RP1,0x0008 ; ahn8_hal.c:1095      LDI16 RP1,8
.org 0x24EF
    SUB16 RP3,RP1 ; ahn8_hal.c:1096      SUB16 RP3,RP1
.org 0x24F1
    LDI16 RP1,0xA000 ; ahn8_hal.c:1097      LDI16 RP1,0xA000
.org 0x24F5
    CMP16 RP3,RP1 ; ahn8_hal.c:1098      CMP16 RP3,RP1
.org 0x24F7
    BHS +3 ; ahn8_hal.c:1099      BHS +3
.org 0x24F9
    JMP 0x25E3 ; ahn8_hal.c:1100      JMP __frame_fault
.org 0x24FC
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1101      LDS16 RP0,[SP+2]
.org 0x24FF
    STXI [RP3+0],R0 ; ahn8_hal.c:1102      STXI [RP3+0],R0
.org 0x2502
    LDI16 RP0,0xF801 ; ahn8_hal.c:1105      LDI16 RP0,0xF801
.org 0x2506
    PUSH16 RP0 ; ahn8_hal.c:1106      PUSH16 RP0
.org 0x2508
    LDXI R0,[RP3+0] ; ahn8_hal.c:1107      LDXI R0,[RP3+0]
.org 0x250B
    LDI R1,0x00 ; ahn8_hal.c:1108      LDI R1,0
.org 0x250E
    LDI R1,0x00 ; ahn8_hal.c:1109      LDI R1,0
.org 0x2511
    POP16 RP1 ; ahn8_hal.c:1110      POP16 RP1
.org 0x2513
    STX [RP1],R0 ; ahn8_hal.c:1111      STX [RP1],R0
.org 0x2515
    LDI16 RP0,0x0000 ; ahn8_hal.c:1113      LDI16 RP0,0
.org 0x2519
    LDI16 RP1,0x0008 ; ahn8_hal.c:1115      LDI16 RP1,8
.org 0x251D
    ADD16 RP3,RP1 ; ahn8_hal.c:1116      ADD16 RP3,RP1
.org 0x251F
    RET ; ahn8_hal.c:1117      RET
.org 0x2520
    LDI16 RP1,0x0008 ; ahn8_hal.c:1121      LDI16 RP1,8
.org 0x2524
    SUB16 RP3,RP1 ; ahn8_hal.c:1122      SUB16 RP3,RP1
.org 0x2526
    LDI16 RP1,0xA000 ; ahn8_hal.c:1123      LDI16 RP1,0xA000
.org 0x252A
    CMP16 RP3,RP1 ; ahn8_hal.c:1124      CMP16 RP3,RP1
.org 0x252C
    BHS +3 ; ahn8_hal.c:1125      BHS +3
.org 0x252E
    JMP 0x25E3 ; ahn8_hal.c:1126      JMP __frame_fault
.org 0x2531
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1127      LDS16 RP0,[SP+2]
.org 0x2534
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:1128      STXI16 [RP3+0],RP0
.org 0x2537
    LDI16 RP0,0xF107 ; ahn8_hal.c:1131      LDI16 RP0,0xF107
.org 0x253B
    PUSH16 RP0 ; ahn8_hal.c:1132      PUSH16 RP0
.org 0x253D
    LDI16 RP0,0x0001 ; ahn8_hal.c:1133      LDI16 RP0,0x0001
.org 0x2541
    LDI R1,0x00 ; ahn8_hal.c:1134      LDI R1,0
.org 0x2544
    POP16 RP1 ; ahn8_hal.c:1135      POP16 RP1
.org 0x2546
    STX [RP1],R0 ; ahn8_hal.c:1136      STX [RP1],R0
.org 0x2548
    LDI16 RP0,0xF104 ; ahn8_hal.c:1137      LDI16 RP0,0xF104
.org 0x254C
    PUSH16 RP0 ; ahn8_hal.c:1138      PUSH16 RP0
.org 0x254E
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1139      LDXI16 RP0,[RP3+0]
.org 0x2551
    LDI R1,0x00 ; ahn8_hal.c:1140      LDI R1,0
.org 0x2554
    LDI R1,0x00 ; ahn8_hal.c:1141      LDI R1,0
.org 0x2557
    POP16 RP1 ; ahn8_hal.c:1142      POP16 RP1
.org 0x2559
    STX [RP1],R0 ; ahn8_hal.c:1143      STX [RP1],R0
.org 0x255B
    LDI16 RP0,0xF105 ; ahn8_hal.c:1144      LDI16 RP0,0xF105
.org 0x255F
    PUSH16 RP0 ; ahn8_hal.c:1145      PUSH16 RP0
.org 0x2561
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1146      LDXI16 RP0,[RP3+0]
.org 0x2564
    LDI16 RP1,0x0008 ; ahn8_hal.c:1147      LDI16 RP1,0x0008
.org 0x2568
    ANDI R2,0x0F ; ahn8_hal.c:1148      ANDI R2,15
.org 0x256B
    BEQ +8 ; ahn8_hal.c:1149      BEQ L_124
.org 0x256D
    SHR R1 ; ahn8_hal.c:1151      SHR R1
.org 0x256F
    RCR R0 ; ahn8_hal.c:1152      RCR R0
.org 0x2571
    DEC R2 ; ahn8_hal.c:1153      DEC R2
.org 0x2573
    BNE -8 ; ahn8_hal.c:1154      BNE L_123
.org 0x2575
    LDI R1,0x00 ; ahn8_hal.c:1156      LDI R1,0
.org 0x2578
    LDI R1,0x00 ; ahn8_hal.c:1157      LDI R1,0
.org 0x257B
    POP16 RP1 ; ahn8_hal.c:1158      POP16 RP1
.org 0x257D
    STX [RP1],R0 ; ahn8_hal.c:1159      STX [RP1],R0
.org 0x257F
    LDI16 RP0,0x0000 ; ahn8_hal.c:1161      LDI16 RP0,0
.org 0x2583
    LDI16 RP1,0x0008 ; ahn8_hal.c:1163      LDI16 RP1,8
.org 0x2587
    ADD16 RP3,RP1 ; ahn8_hal.c:1164      ADD16 RP3,RP1
.org 0x2589
    RET ; ahn8_hal.c:1165      RET
.org 0x258A
    LDI16 RP1,0x0008 ; ahn8_hal.c:1169      LDI16 RP1,8
.org 0x258E
    SUB16 RP3,RP1 ; ahn8_hal.c:1170      SUB16 RP3,RP1
.org 0x2590
    LDI16 RP1,0xA000 ; ahn8_hal.c:1171      LDI16 RP1,0xA000
.org 0x2594
    CMP16 RP3,RP1 ; ahn8_hal.c:1172      CMP16 RP3,RP1
.org 0x2596
    BHS +3 ; ahn8_hal.c:1173      BHS +3
.org 0x2598
    JMP 0x25E3 ; ahn8_hal.c:1174      JMP __frame_fault
.org 0x259B
    LDS16 RP0,[SP+2] ; ahn8_hal.c:1175      LDS16 RP0,[SP+2]
.org 0x259E
    STXI16 [RP3+0],RP0 ; ahn8_hal.c:1176      STXI16 [RP3+0],RP0
.org 0x25A1
    LDI16 RP0,0xF106 ; ahn8_hal.c:1179      LDI16 RP0,0xF106
.org 0x25A5
    PUSH16 RP0 ; ahn8_hal.c:1180      PUSH16 RP0
.org 0x25A7
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1181      LDXI16 RP0,[RP3+0]
.org 0x25AA
    LDI R1,0x00 ; ahn8_hal.c:1182      LDI R1,0
.org 0x25AD
    LDI R1,0x00 ; ahn8_hal.c:1183      LDI R1,0
.org 0x25B0
    POP16 RP1 ; ahn8_hal.c:1184      POP16 RP1
.org 0x25B2
    STX [RP1],R0 ; ahn8_hal.c:1185      STX [RP1],R0
.org 0x25B4
    LDI16 RP0,0xF106 ; ahn8_hal.c:1186      LDI16 RP0,0xF106
.org 0x25B8
    PUSH16 RP0 ; ahn8_hal.c:1187      PUSH16 RP0
.org 0x25BA
    LDXI16 RP0,[RP3+0] ; ahn8_hal.c:1188      LDXI16 RP0,[RP3+0]
.org 0x25BD
    LDI16 RP1,0x0008 ; ahn8_hal.c:1189      LDI16 RP1,0x0008
.org 0x25C1
    ANDI R2,0x0F ; ahn8_hal.c:1190      ANDI R2,15
.org 0x25C4
    BEQ +8 ; ahn8_hal.c:1191      BEQ L_129
.org 0x25C6
    SHR R1 ; ahn8_hal.c:1193      SHR R1
.org 0x25C8
    RCR R0 ; ahn8_hal.c:1194      RCR R0
.org 0x25CA
    DEC R2 ; ahn8_hal.c:1195      DEC R2
.org 0x25CC
    BNE -8 ; ahn8_hal.c:1196      BNE L_128
.org 0x25CE
    LDI R1,0x00 ; ahn8_hal.c:1198      LDI R1,0
.org 0x25D1
    LDI R1,0x00 ; ahn8_hal.c:1199      LDI R1,0
.org 0x25D4
    POP16 RP1 ; ahn8_hal.c:1200      POP16 RP1
.org 0x25D6
    STX [RP1],R0 ; ahn8_hal.c:1201      STX [RP1],R0
.org 0x25D8
    LDI16 RP0,0x0000 ; ahn8_hal.c:1203      LDI16 RP0,0
.org 0x25DC
    LDI16 RP1,0x0008 ; ahn8_hal.c:1205      LDI16 RP1,8
.org 0x25E0
    ADD16 RP3,RP1 ; ahn8_hal.c:1206      ADD16 RP3,RP1
.org 0x25E2
    RET ; ahn8_hal.c:1207      RET
.org 0x25E3
    HALT ; ahn8_hal.c:1209      HALT
.org 0x25E4
    JR -3 ; ahn8_hal.c:1210      JR __frame_fault
