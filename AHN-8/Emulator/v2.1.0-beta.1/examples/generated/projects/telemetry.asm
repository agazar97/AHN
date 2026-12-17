; Linked AHN-8 image / ISA 1.0
.org 0x0000
    .byte 0x00,0x10
.org 0x1000
    LDI16 RP3,0xC000 ; LDI16 RP3,0xC000
.org 0x1004
    LDI16 RP0,0x8000 ; LDI16 RP0,0x8000
.org 0x1008
    LDI R2,0x00 ; LDI R2,0
.org 0x100B
    LDI16 RP2,0x0019 ; LDI16 RP2,25
.org 0x100F
    STX [RP0],R2 ; STX [RP0],R2
.org 0x1011
    INC16 RP0 ; INC16 RP0
.org 0x1013
    DEC16 RP2 ; DEC16 RP2
.org 0x1015
    BNE -8 ; BNE __clear
.org 0x1017
    CALL 0x1020 ; CALL 4128
.org 0x101A
    CALL 0x116A ; CALL 4458
.org 0x101D
    HALT ; HALT
.org 0x101E
    JR -3 ; JR __stop
.org 0x1020
    LDI16 RP0,0x0000 ; telemetry.c:17      LDI16 RP0,0x0000
.org 0x1024
    LDI R1,0x00 ; telemetry.c:18      LDI R1,0
.org 0x1027
    ST [0x8000],R0 ; telemetry.c:19      ST [c_73616D706C6573+0],R0
.org 0x102B
    LDI16 RP0,0x000C ; telemetry.c:20      LDI16 RP0,0x000C
.org 0x102F
    ST16 [0x8001],RP0 ; telemetry.c:21      ST16 [c_73616D706C6573+1],RP0
.org 0x1033
    LDI16 RP0,0x0001 ; telemetry.c:22      LDI16 RP0,0x0001
.org 0x1037
    LDI R1,0x00 ; telemetry.c:23      LDI R1,0
.org 0x103A
    ST [0x8003],R0 ; telemetry.c:24      ST [c_73616D706C6573+3],R0
.org 0x103E
    LDI16 RP0,0xFFFD ; telemetry.c:25      LDI16 RP0,0xFFFD
.org 0x1042
    ST16 [0x8004],RP0 ; telemetry.c:26      ST16 [c_73616D706C6573+4],RP0
.org 0x1046
    LDI16 RP0,0x0000 ; telemetry.c:27      LDI16 RP0,0x0000
.org 0x104A
    LDI R1,0x00 ; telemetry.c:28      LDI R1,0
.org 0x104D
    ST [0x8006],R0 ; telemetry.c:29      ST [c_73616D706C6573+6],R0
.org 0x1051
    LDI16 RP0,0x0014 ; telemetry.c:30      LDI16 RP0,0x0014
.org 0x1055
    ST16 [0x8007],RP0 ; telemetry.c:31      ST16 [c_73616D706C6573+7],RP0
.org 0x1059
    LDI16 RP0,0x0001 ; telemetry.c:33      LDI16 RP0,0x0001
.org 0x105D
    ST16 [0x8009],RP0 ; telemetry.c:34      ST16 [c_686973746F7279+0],RP0
.org 0x1061
    LDI16 RP0,0x0002 ; telemetry.c:35      LDI16 RP0,0x0002
.org 0x1065
    ST16 [0x800B],RP0 ; telemetry.c:36      ST16 [c_686973746F7279+2],RP0
.org 0x1069
    LDI16 RP0,0x0003 ; telemetry.c:37      LDI16 RP0,0x0003
.org 0x106D
    ST16 [0x800D],RP0 ; telemetry.c:38      ST16 [c_686973746F7279+4],RP0
.org 0x1071
    LDI16 RP0,0x0004 ; telemetry.c:39      LDI16 RP0,0x0004
.org 0x1075
    ST16 [0x800F],RP0 ; telemetry.c:40      ST16 [c_686973746F7279+6],RP0
.org 0x1079
    LDI16 RP0,0x0005 ; telemetry.c:41      LDI16 RP0,0x0005
.org 0x107D
    ST16 [0x8011],RP0 ; telemetry.c:42      ST16 [c_686973746F7279+8],RP0
.org 0x1081
    LDI16 RP0,0x0006 ; telemetry.c:43      LDI16 RP0,0x0006
.org 0x1085
    ST16 [0x8013],RP0 ; telemetry.c:44      ST16 [c_686973746F7279+10],RP0
.org 0x1089
    RET ; telemetry.c:45      RET
.org 0x108A
    LDI16 RP1,0x000A ; telemetry.c:49      LDI16 RP1,10
.org 0x108E
    SUB16 RP3,RP1 ; telemetry.c:50      SUB16 RP3,RP1
.org 0x1090
    LDI16 RP1,0xA000 ; telemetry.c:51      LDI16 RP1,0xA000
.org 0x1094
    CMP16 RP3,RP1 ; telemetry.c:52      CMP16 RP3,RP1
.org 0x1096
    BHS +3 ; telemetry.c:53      BHS +3
.org 0x1098
    JMP 0x124C ; telemetry.c:54      JMP __frame_fault
.org 0x109B
    LDS16 RP0,[SP+4] ; telemetry.c:55      LDS16 RP0,[SP+4]
.org 0x109E
    STXI16 [RP3+0],RP0 ; telemetry.c:56      STXI16 [RP3+0],RP0
.org 0x10A1
    LDS16 RP0,[SP+2] ; telemetry.c:57      LDS16 RP0,[SP+2]
.org 0x10A4
    STXI16 [RP3+2],RP0 ; telemetry.c:58      STXI16 [RP3+2],RP0
.org 0x10A7
    LDXI16 RP0,[RP3+0] ; telemetry.c:61      LDXI16 RP0,[RP3+0]
.org 0x10AA
    LDI16 RP1,0x0001 ; telemetry.c:62      LDI16 RP1,0x0001
.org 0x10AE
    CMP16 RP0,RP1 ; telemetry.c:63      CMP16 RP0,RP1
.org 0x10B0
    BNE +3 ; telemetry.c:64      BNE +3
.org 0x10B2
    JMP 0x10CE ; telemetry.c:65      JMP L_5
.org 0x10B5
    LDI16 RP1,0x0002 ; telemetry.c:66      LDI16 RP1,0x0002
.org 0x10B9
    CMP16 RP0,RP1 ; telemetry.c:67      CMP16 RP0,RP1
.org 0x10BB
    BNE +3 ; telemetry.c:68      BNE +3
.org 0x10BD
    JMP 0x1105 ; telemetry.c:69      JMP L_6
.org 0x10C0
    LDI16 RP1,0x0003 ; telemetry.c:70      LDI16 RP1,0x0003
.org 0x10C4
    CMP16 RP0,RP1 ; telemetry.c:71      CMP16 RP0,RP1
.org 0x10C6
    BNE +3 ; telemetry.c:72      BNE +3
.org 0x10C8
    JMP 0x1139 ; telemetry.c:73      JMP L_7
.org 0x10CB
    JMP 0x115C ; telemetry.c:74      JMP L_8
.org 0x10CE
    LDI16 RP0,0x8009 ; telemetry.c:77      LDI16 RP0,c_686973746F7279
.org 0x10D2
    PUSH16 RP0 ; telemetry.c:78      PUSH16 RP0
.org 0x10D4
    LDXI16 RP0,[RP3+2] ; telemetry.c:79      LDXI16 RP0,[RP3+2]
.org 0x10D7
    LDX R0,[RP0] ; telemetry.c:80      LDX R0,[RP0]
.org 0x10D9
    LDI R1,0x00 ; telemetry.c:81      LDI R1,0
.org 0x10DC
    MOV16 RP1,RP0 ; telemetry.c:82      MOV16 RP1,RP0
.org 0x10DE
    POP16 RP0 ; telemetry.c:83      POP16 RP0
.org 0x10E0
    PUSH16 RP0 ; telemetry.c:84      PUSH16 RP0
.org 0x10E2
    MOV16 RP0,RP1 ; telemetry.c:85      MOV16 RP0,RP1
.org 0x10E4
    LDI16 RP1,0x0006 ; telemetry.c:86      LDI16 RP1,6
.org 0x10E8
    CALL 0x124F ; telemetry.c:87      CALL __mul
.org 0x10EB
    MOV16 RP1,RP0 ; telemetry.c:88      MOV16 RP1,RP0
.org 0x10ED
    POP16 RP0 ; telemetry.c:89      POP16 RP0
.org 0x10EF
    ADD16 RP0,RP1 ; telemetry.c:90      ADD16 RP0,RP1
.org 0x10F1
    PUSH16 RP0 ; telemetry.c:91      PUSH16 RP0
.org 0x10F3
    LDXI16 RP0,[RP3+2] ; telemetry.c:92      LDXI16 RP0,[RP3+2]
.org 0x10F6
    LDI16 RP1,0x0001 ; telemetry.c:93      LDI16 RP1,1
.org 0x10FA
    ADD16 RP0,RP1 ; telemetry.c:94      ADD16 RP0,RP1
.org 0x10FC
    LDX16 RP0,[RP0] ; telemetry.c:95      LDX16 RP0,[RP0]
.org 0x10FE
    POP16 RP1 ; telemetry.c:96      POP16 RP1
.org 0x1100
    STX16 [RP1],RP0 ; telemetry.c:97      STX16 [RP1],RP0
.org 0x1102
    JMP 0x115F ; telemetry.c:99      JMP L_4
.org 0x1105
    LDI16 RP0,0x8015 ; telemetry.c:102      LDI16 RP0,c_746F74616C73
.org 0x1109
    PUSH16 RP0 ; telemetry.c:103      PUSH16 RP0
.org 0x110B
    LDXI16 RP0,[RP3+2] ; telemetry.c:104      LDXI16 RP0,[RP3+2]
.org 0x110E
    LDX R0,[RP0] ; telemetry.c:105      LDX R0,[RP0]
.org 0x1110
    LDI R1,0x00 ; telemetry.c:106      LDI R1,0
.org 0x1113
    MOV16 RP1,RP0 ; telemetry.c:107      MOV16 RP1,RP0
.org 0x1115
    POP16 RP0 ; telemetry.c:108      POP16 RP0
.org 0x1117
    ADD16 RP1,RP1 ; telemetry.c:109      ADD16 RP1,RP1
.org 0x1119
    ADD16 RP0,RP1 ; telemetry.c:110      ADD16 RP0,RP1
.org 0x111B
    PUSH16 RP0 ; telemetry.c:111      PUSH16 RP0
.org 0x111D
    LDX16 RP0,[RP0] ; telemetry.c:112      LDX16 RP0,[RP0]
.org 0x111F
    PUSH16 RP0 ; telemetry.c:113      PUSH16 RP0
.org 0x1121
    LDXI16 RP0,[RP3+2] ; telemetry.c:114      LDXI16 RP0,[RP3+2]
.org 0x1124
    LDI16 RP1,0x0001 ; telemetry.c:115      LDI16 RP1,1
.org 0x1128
    ADD16 RP0,RP1 ; telemetry.c:116      ADD16 RP0,RP1
.org 0x112A
    LDX16 RP0,[RP0] ; telemetry.c:117      LDX16 RP0,[RP0]
.org 0x112C
    MOV16 RP1,RP0 ; telemetry.c:118      MOV16 RP1,RP0
.org 0x112E
    POP16 RP0 ; telemetry.c:119      POP16 RP0
.org 0x1130
    ADD16 RP0,RP1 ; telemetry.c:120      ADD16 RP0,RP1
.org 0x1132
    POP16 RP1 ; telemetry.c:121      POP16 RP1
.org 0x1134
    STX16 [RP1],RP0 ; telemetry.c:122      STX16 [RP1],RP0
.org 0x1136
    JMP 0x115F ; telemetry.c:124      JMP L_4
.org 0x1139
    LDI16 RP0,0x8015 ; telemetry.c:127      LDI16 RP0,c_746F74616C73
.org 0x113D
    PUSH16 RP0 ; telemetry.c:128      PUSH16 RP0
.org 0x113F
    LDXI16 RP0,[RP3+2] ; telemetry.c:129      LDXI16 RP0,[RP3+2]
.org 0x1142
    LDX R0,[RP0] ; telemetry.c:130      LDX R0,[RP0]
.org 0x1144
    LDI R1,0x00 ; telemetry.c:131      LDI R1,0
.org 0x1147
    MOV16 RP1,RP0 ; telemetry.c:132      MOV16 RP1,RP0
.org 0x1149
    POP16 RP0 ; telemetry.c:133      POP16 RP0
.org 0x114B
    ADD16 RP1,RP1 ; telemetry.c:134      ADD16 RP1,RP1
.org 0x114D
    ADD16 RP0,RP1 ; telemetry.c:135      ADD16 RP0,RP1
.org 0x114F
    PUSH16 RP0 ; telemetry.c:136      PUSH16 RP0
.org 0x1151
    LDI16 RP0,0x0000 ; telemetry.c:137      LDI16 RP0,0x0000
.org 0x1155
    POP16 RP1 ; telemetry.c:138      POP16 RP1
.org 0x1157
    STX16 [RP1],RP0 ; telemetry.c:139      STX16 [RP1],RP0
.org 0x1159
    JMP 0x115F ; telemetry.c:141      JMP L_4
.org 0x115C
    JMP 0x115F ; telemetry.c:144      JMP L_4
.org 0x115F
    LDI16 RP0,0x0000 ; telemetry.c:147      LDI16 RP0,0
.org 0x1163
    LDI16 RP1,0x000A ; telemetry.c:149      LDI16 RP1,10
.org 0x1167
    ADD16 RP3,RP1 ; telemetry.c:150      ADD16 RP3,RP1
.org 0x1169
    RET ; telemetry.c:151      RET
.org 0x116A
    LDI16 RP1,0x000A ; telemetry.c:155      LDI16 RP1,10
.org 0x116E
    SUB16 RP3,RP1 ; telemetry.c:156      SUB16 RP3,RP1
.org 0x1170
    LDI16 RP1,0xA000 ; telemetry.c:157      LDI16 RP1,0xA000
.org 0x1174
    CMP16 RP3,RP1 ; telemetry.c:158      CMP16 RP3,RP1
.org 0x1176
    BHS +3 ; telemetry.c:159      BHS +3
.org 0x1178
    JMP 0x124C ; telemetry.c:160      JMP __frame_fault
.org 0x117B
    LDI16 RP0,0x8000 ; telemetry.c:163      LDI16 RP0,c_73616D706C6573
.org 0x117F
    STXI16 [RP3+0],RP0 ; telemetry.c:164      STXI16 [RP3+0],RP0
.org 0x1182
    LDXI16 RP0,[RP3+0] ; telemetry.c:167      LDXI16 RP0,[RP3+0]
.org 0x1185
    PUSH16 RP0 ; telemetry.c:168      PUSH16 RP0
.org 0x1187
    LDI16 RP0,0x8000 ; telemetry.c:169      LDI16 RP0,c_73616D706C6573
.org 0x118B
    LDI16 RP1,0x0009 ; telemetry.c:170      LDI16 RP1,0x0009
.org 0x118F
    ADD16 RP0,RP1 ; telemetry.c:171      ADD16 RP0,RP1
.org 0x1191
    MOV16 RP1,RP0 ; telemetry.c:172      MOV16 RP1,RP0
.org 0x1193
    POP16 RP0 ; telemetry.c:173      POP16 RP0
.org 0x1195
    CMP16 RP0,RP1 ; telemetry.c:174      CMP16 RP0,RP1
.org 0x1197
    BNE +3 ; telemetry.c:175      BNE +3
.org 0x1199
    JMP 0x11CD ; telemetry.c:176      JMP L_16
.org 0x119C
    LDI16 RP0,0x0001 ; telemetry.c:178      LDI16 RP0,0x0001
.org 0x11A0
    PUSH16 RP0 ; telemetry.c:179      PUSH16 RP0
.org 0x11A2
    LDXI16 RP0,[RP3+0] ; telemetry.c:180      LDXI16 RP0,[RP3+0]
.org 0x11A5
    PUSH16 RP0 ; telemetry.c:181      PUSH16 RP0
.org 0x11A7
    CALL 0x108A ; telemetry.c:182      CALL c_6469737061746368
.org 0x11AA
    ADJSP +4 ; telemetry.c:183      ADJSP +4
.org 0x11AC
    LDI16 RP0,0x0002 ; telemetry.c:185      LDI16 RP0,0x0002
.org 0x11B0
    PUSH16 RP0 ; telemetry.c:186      PUSH16 RP0
.org 0x11B2
    LDXI16 RP0,[RP3+0] ; telemetry.c:187      LDXI16 RP0,[RP3+0]
.org 0x11B5
    PUSH16 RP0 ; telemetry.c:188      PUSH16 RP0
.org 0x11B7
    CALL 0x108A ; telemetry.c:189      CALL c_6469737061746368
.org 0x11BA
    ADJSP +4 ; telemetry.c:190      ADJSP +4
.org 0x11BC
    LDXI16 RP0,[RP3+0] ; telemetry.c:194      LDXI16 RP0,[RP3+0]
.org 0x11BF
    INC16 RP0 ; telemetry.c:195      INC16 RP0
.org 0x11C1
    LDI16 RP1,0x0002 ; telemetry.c:196      LDI16 RP1,2
.org 0x11C5
    ADD16 RP0,RP1 ; telemetry.c:197      ADD16 RP0,RP1
.org 0x11C7
    STXI16 [RP3+0],RP0 ; telemetry.c:198      STXI16 [RP3+0],RP0
.org 0x11CA
    JMP 0x1182 ; telemetry.c:199      JMP L_14
.org 0x11CD
    LDI16 RP0,0x0002 ; telemetry.c:203      LDI16 RP0,2
.org 0x11D1
    ADD16 RP0,RP3 ; telemetry.c:204      ADD16 RP0,RP3
.org 0x11D3
    LDI R2,0x00 ; telemetry.c:205      LDI R2,0
.org 0x11D6
    LDI16 RP2,0x0003 ; telemetry.c:206      LDI16 RP2,3
.org 0x11DA
    STX [RP0],R2 ; telemetry.c:208      STX [RP0],R2
.org 0x11DC
    INC16 RP0 ; telemetry.c:209      INC16 RP0
.org 0x11DE
    DEC16 RP2 ; telemetry.c:210      DEC16 RP2
.org 0x11E0
    BNE -8 ; telemetry.c:211      BNE L_18
.org 0x11E2
    LDI16 RP0,0x0002 ; telemetry.c:212      LDI16 RP0,2
.org 0x11E6
    ADD16 RP0,RP3 ; telemetry.c:213      ADD16 RP0,RP3
.org 0x11E8
    PUSH16 RP0 ; telemetry.c:214      PUSH16 RP0
.org 0x11EA
    LDI16 RP0,0x8000 ; telemetry.c:215      LDI16 RP0,c_73616D706C6573
.org 0x11EE
    LDI16 RP1,0x0006 ; telemetry.c:216      LDI16 RP1,0x0006
.org 0x11F2
    ADD16 RP0,RP1 ; telemetry.c:217      ADD16 RP0,RP1
.org 0x11F4
    MOV16 RP1,RP0 ; telemetry.c:218      MOV16 RP1,RP0
.org 0x11F6
    POP16 RP0 ; telemetry.c:219      POP16 RP0
.org 0x11F8
    PUSH16 RP0 ; telemetry.c:220      PUSH16 RP0
.org 0x11FA
    PUSH16 RP3 ; telemetry.c:221      PUSH16 RP3
.org 0x11FC
    LDI16 RP2,0x0003 ; telemetry.c:222      LDI16 RP2,3
.org 0x1200
    LDX R6,[RP1] ; telemetry.c:224      LDX R6,[RP1]
.org 0x1202
    STX [RP0],R6 ; telemetry.c:225      STX [RP0],R6
.org 0x1204
    INC16 RP0 ; telemetry.c:226      INC16 RP0
.org 0x1206
    INC16 RP1 ; telemetry.c:227      INC16 RP1
.org 0x1208
    DEC16 RP2 ; telemetry.c:228      DEC16 RP2
.org 0x120A
    BNE -12 ; telemetry.c:229      BNE L_19
.org 0x120C
    POP16 RP3 ; telemetry.c:230      POP16 RP3
.org 0x120E
    POP16 RP0 ; telemetry.c:231      POP16 RP0
.org 0x1210
    LDI16 RP0,0x8015 ; telemetry.c:234      LDI16 RP0,c_746F74616C73
.org 0x1214
    LDX16 RP0,[RP0] ; telemetry.c:235      LDX16 RP0,[RP0]
.org 0x1216
    PUSH16 RP0 ; telemetry.c:236      PUSH16 RP0
.org 0x1218
    LDI16 RP0,0x8015 ; telemetry.c:237      LDI16 RP0,c_746F74616C73
.org 0x121C
    INC16 RP0 ; telemetry.c:238      INC16 RP0
.org 0x121E
    INC16 RP0 ; telemetry.c:239      INC16 RP0
.org 0x1220
    LDX16 RP0,[RP0] ; telemetry.c:240      LDX16 RP0,[RP0]
.org 0x1222
    MOV16 RP1,RP0 ; telemetry.c:241      MOV16 RP1,RP0
.org 0x1224
    POP16 RP0 ; telemetry.c:242      POP16 RP0
.org 0x1226
    ADD16 RP0,RP1 ; telemetry.c:243      ADD16 RP0,RP1
.org 0x1228
    PUSH16 RP0 ; telemetry.c:244      PUSH16 RP0
.org 0x122A
    LDI16 RP0,0x0002 ; telemetry.c:245      LDI16 RP0,2
.org 0x122E
    ADD16 RP0,RP3 ; telemetry.c:246      ADD16 RP0,RP3
.org 0x1230
    LDI16 RP1,0x0001 ; telemetry.c:247      LDI16 RP1,1
.org 0x1234
    ADD16 RP0,RP1 ; telemetry.c:248      ADD16 RP0,RP1
.org 0x1236
    LDX16 RP0,[RP0] ; telemetry.c:249      LDX16 RP0,[RP0]
.org 0x1238
    MOV16 RP1,RP0 ; telemetry.c:250      MOV16 RP1,RP0
.org 0x123A
    POP16 RP0 ; telemetry.c:251      POP16 RP0
.org 0x123C
    ADD16 RP0,RP1 ; telemetry.c:252      ADD16 RP0,RP1
.org 0x123E
    JMP 0x1245 ; telemetry.c:253      JMP L_9
.org 0x1241
    LDI16 RP0,0x0000 ; telemetry.c:255      LDI16 RP0,0
.org 0x1245
    LDI16 RP1,0x000A ; telemetry.c:257      LDI16 RP1,10
.org 0x1249
    ADD16 RP3,RP1 ; telemetry.c:258      ADD16 RP3,RP1
.org 0x124B
    RET ; telemetry.c:259      RET
.org 0x124C
    HALT ; telemetry.c:261      HALT
.org 0x124D
    JR -3 ; telemetry.c:262      JR __frame_fault
.org 0x124F
    LDI16 RP2,0x0000 ; telemetry.c:265      LDI16 RP2,0
.org 0x1253
    SHR R3 ; telemetry.c:267      SHR R3
.org 0x1255
    RCR R2 ; telemetry.c:268      RCR R2
.org 0x1257
    BCC +2 ; telemetry.c:269      BCC __mul_next
.org 0x1259
    ADD16 RP2,RP0 ; telemetry.c:270      ADD16 RP2,RP0
.org 0x125B
    ADD16 RP0,RP0 ; telemetry.c:272      ADD16 RP0,RP0
.org 0x125D
    TEST R3,R3 ; telemetry.c:273      TEST R3,R3
.org 0x125F
    BNE -14 ; telemetry.c:274      BNE __mul_loop
.org 0x1261
    TEST R2,R2 ; telemetry.c:275      TEST R2,R2
.org 0x1263
    BNE -18 ; telemetry.c:276      BNE __mul_loop
.org 0x1265
    MOV16 RP0,RP2 ; telemetry.c:277      MOV16 RP0,RP2
.org 0x1267
    RET ; telemetry.c:278      RET
